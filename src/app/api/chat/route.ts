import { NextRequest, NextResponse } from 'next/server';
import Anthropic from '@anthropic-ai/sdk';
import { getChannelAdaptedPrompt } from '@/lib/anthropic/system-prompt';
import { PHARMACY_TOOLS, ToolName } from '@/lib/anthropic/tools';
import { executeToolCall } from '@/lib/anthropic/tool-executor';
import prisma from '@/lib/db/prisma';
import { Channel } from '@prisma/client';
import { rateLimit, createRateLimitResponse } from '@/lib/rate-limit';

export const runtime = 'nodejs';
export const preferredRegion = 'fra1';
export const dynamic = 'force-dynamic';
export const maxDuration = 30;

const anthropic = new Anthropic({
  apiKey: process.env.ANTHROPIC_API_KEY,
});

// Use Haiku 4.5 for best latency
const MODEL = 'claude-haiku-4-5-20251001';
const MAX_TOKENS = 256; // Reduced for faster responses - our responses should be short

/**
 * @typedef {Object} ChatMessage
 * @property {'user' | 'assistant'} role - Message sender role
 * @property {string | Object[]} content - Message content (string for user, ContentBlock[] for assistant with tool use)
 */

/**
 * @typedef {Object} ChatRequestBody
 * @property {ChatMessage[]} messages - Array of conversation messages
 * @property {string} [channel='chat'] - Communication channel (e.g., 'chat', 'whatsapp', 'phone')
 * @property {string} [language='en'] - Language code for responses (e.g., 'en', 'de', 'fr')
 * @property {string} [sessionId] - Optional session identifier for conversation logging
 * @property {boolean} [stream=false] - Whether to use Server-Sent Events streaming for real-time responses
 */

/**
 * @typedef {Object} ToolCall
 * @property {string} tool - Name of the pharmacy tool executed (e.g., 'get_medication_info', 'check_interactions')
 * @property {Object} input - Input parameters passed to the tool
 * @property {string} timestamp - ISO 8601 timestamp of when the tool was called
 */

/**
 * @typedef {Object} StreamEventText
 * @property {'text'} type - Event type indicator
 * @property {string} text - Partial text chunk from the AI response
 */

/**
 * @typedef {Object} StreamEventToolCalls
 * @property {'tool_calls'} type - Event type indicator
 * @property {ToolCall[]} toolCalls - Array of tools that were executed during the conversation
 */

/**
 * @typedef {Object} StreamEventDone
 * @property {'done'} type - Event type indicator signaling end of stream
 */

/**
 * @typedef {Object} StreamEventError
 * @property {'error'} type - Event type indicator
 * @property {string} error - Error message
 */

/**
 * @typedef {Object} NonStreamingSuccessResponse
 * @property {string} response - Complete AI response text
 * @property {ToolCall[]} toolCalls - Array of tools that were executed during the conversation
 * @property {string} stopReason - Reason why the conversation stopped (e.g., 'end_turn', 'max_tokens')
 */

/**
 * @typedef {Object} ErrorResponse
 * @property {string} error - Error message
 */

interface ChatMessage {
  role: 'user' | 'assistant';
  content: string | Anthropic.ContentBlock[];
}

/**
 * Logs conversation data to the database for analytics and debugging.
 * This function is non-blocking and errors are caught silently to avoid disrupting the chat flow.
 *
 * @param {string} sessionId - Unique session identifier for the conversation
 * @param {string} channel - Communication channel (e.g., 'chat', 'whatsapp', 'phone')
 * @param {string} language - Language code used in the conversation
 * @param {Object[]} messages - Array of conversation messages exchanged with Claude
 * @param {ToolCall[]} toolCalls - Array of pharmacy tools executed during the conversation
 * @param {string | null} stopReason - Reason why the conversation stopped
 * @returns {Promise<void>}
 */
async function logConversation(
  sessionId: string,
  channel: string,
  language: string,
  messages: Anthropic.MessageParam[],
  toolCalls: Array<{ tool: string; input: Record<string, unknown>; timestamp: string }>,
  stopReason: string | null
) {
  try {
    await prisma.conversationLog.upsert({
      where: { sessionId },
      update: {
        messages: messages as unknown as object[],
        toolCalls: toolCalls as unknown as object[],
        metadata: {
          model: MODEL,
          stop_reason: stopReason,
        },
      },
      create: {
        sessionId,
        channel: channel as Channel,
        language,
        messages: messages as unknown as object[],
        toolCalls: toolCalls as unknown as object[],
        metadata: {
          model: MODEL,
          stop_reason: stopReason,
        },
      },
    });
  } catch (logError) {
    console.error('Failed to log conversation:', logError);
  }
}

/**
 * POST /api/chat
 *
 * Handles AI-powered pharmacy assistant conversations using Claude AI.
 * Supports both streaming (Server-Sent Events) and non-streaming modes.
 * Automatically executes pharmacy tools (medication info, interaction checks, etc.) as needed.
 *
 * @param {NextRequest} request - The incoming request object
 * @returns {Promise<Response | NextResponse<NonStreamingSuccessResponse | ErrorResponse>>}
 *          Server-Sent Events stream (if stream=true) or JSON response with complete conversation
 *
 * @example
 * // Request - Streaming Mode (Recommended)
 * POST /api/chat
 * Content-Type: application/json
 * {
 *   "messages": [
 *     {
 *       "role": "user",
 *       "content": "What are the side effects of ibuprofen?"
 *     }
 *   ],
 *   "channel": "chat",
 *   "language": "en",
 *   "sessionId": "session_abc123",
 *   "stream": true
 * }
 *
 * @example
 * // Response - Streaming Mode (Server-Sent Events)
 * // Event Stream with multiple events:
 * data: {"type":"text","text":"Ibuprofen"}
 *
 * data: {"type":"text","text":" is a common"}
 *
 * data: {"type":"tool_calls","toolCalls":[{"tool":"get_medication_info","input":{"medication":"ibuprofen"},"timestamp":"2024-01-15T10:30:00.000Z"}]}
 *
 * data: {"type":"text","text":" pain reliever..."}
 *
 * data: {"type":"done"}
 *
 * @example
 * // Request - Non-Streaming Mode (Legacy)
 * POST /api/chat
 * Content-Type: application/json
 * {
 *   "messages": [
 *     {
 *       "role": "user",
 *       "content": "Can I take aspirin with ibuprofen?"
 *     }
 *   ],
 *   "channel": "whatsapp",
 *   "language": "de",
 *   "sessionId": "session_xyz789",
 *   "stream": false
 * }
 *
 * @example
 * // Success Response - Non-Streaming Mode (200)
 * {
 *   "response": "I'll check the interaction between aspirin and ibuprofen for you...",
 *   "toolCalls": [
 *     {
 *       "tool": "check_drug_interactions",
 *       "input": {
 *         "medications": ["aspirin", "ibuprofen"]
 *       },
 *       "timestamp": "2024-01-15T10:30:00.000Z"
 *     }
 *   ],
 *   "stopReason": "end_turn"
 * }
 *
 * @example
 * // Error Response - Missing messages (400)
 * {
 *   "error": "Messages array required"
 * }
 *
 * @example
 * // Error Response - Server error (500)
 * {
 *   "error": "Internal server error"
 * }
 *
 * @example
 * // Error Response - Streaming error
 * data: {"type":"error","error":"Streaming failed"}
 *
 * @throws {400} Missing or invalid messages array
 * @throws {500} Server error during chat processing or streaming
 */
export async function POST(request: NextRequest) {
  // Rate limiting (10 requests/min) is applied by middleware before this handler is reached
  try {
    // Apply rate limiting to prevent abuse
    const rateLimitResult = await rateLimit(request, 'chat');
    if (!rateLimitResult.success) {
      return createRateLimitResponse(rateLimitResult);
    }

    const { messages, channel, language, sessionId, stream } = await request.json();

    if (!messages || !Array.isArray(messages)) {
      return NextResponse.json({ error: 'Messages array required' }, { status: 400 });
    }

    const systemPrompt = getChannelAdaptedPrompt(channel || 'chat', language || 'en');
    const toolCalls: Array<{ tool: string; input: Record<string, unknown>; timestamp: string }> = [];

    // Always use streaming for fastest response
    if (stream) {
      const encoder = new TextEncoder();

      const streamResponse = new ReadableStream({
        async start(controller) {
          try {
            const conversationMessages: Anthropic.MessageParam[] = messages.map((m: ChatMessage) => ({
              role: m.role,
              content: m.content,
            }));
            let continueLoop = true;

            while (continueLoop) {
              const streamingResponse = anthropic.messages.stream({
                model: MODEL,
                max_tokens: MAX_TOKENS,
                system: systemPrompt,
                tools: PHARMACY_TOOLS,
                messages: conversationMessages,
              });

              const currentToolUses: Anthropic.ToolUseBlock[] = [];

              for await (const event of streamingResponse) {
                if (event.type === 'content_block_delta') {
                  const delta = event.delta;
                  if ('text' in delta) {
                    // Stream text immediately - no delays!
                    controller.enqueue(
                      encoder.encode(`data: ${JSON.stringify({ type: 'text', text: delta.text })}\n\n`)
                    );
                  }
                } else if (event.type === 'content_block_start') {
                  if (event.content_block.type === 'tool_use') {
                    currentToolUses.push(event.content_block as Anthropic.ToolUseBlock);
                  }
                } else if (event.type === 'content_block_stop') {
                  // Tool use block completed - process it
                }
              }

              // Get the final message to check for tool use
              const finalMessage = await streamingResponse.finalMessage();

              if (finalMessage.stop_reason === 'tool_use') {
                const toolUseBlocks = finalMessage.content.filter(
                  (block): block is Anthropic.ToolUseBlock => block.type === 'tool_use'
                );

                // Execute tools in parallel
                const toolPromises = toolUseBlocks.map(async (toolUse) => {
                  const toolName = toolUse.name as ToolName;
                  const toolInput = toolUse.input as Record<string, unknown>;

                  toolCalls.push({
                    tool: toolName,
                    input: toolInput,
                    timestamp: new Date().toISOString(),
                  });

                  const result = await executeToolCall(toolName, toolInput, language || 'en');

                  return {
                    type: 'tool_result' as const,
                    tool_use_id: toolUse.id,
                    content: JSON.stringify(result),
                  };
                });

                const toolResults = await Promise.all(toolPromises);

                // Send tool calls to client
                controller.enqueue(
                  encoder.encode(`data: ${JSON.stringify({ type: 'tool_calls', toolCalls })}\n\n`)
                );

                // Add to conversation for next iteration
                conversationMessages.push({
                  role: 'assistant',
                  content: finalMessage.content,
                });

                conversationMessages.push({
                  role: 'user',
                  content: toolResults,
                });

                // Continue loop to get final response after tool use
              } else {
                // No more tool use, we're done
                continueLoop = false;
              }
            }

            // Log conversation asynchronously
            logConversation(
              sessionId || `session_${Date.now()}`,
              channel || 'chat',
              language || 'en',
              conversationMessages,
              toolCalls,
              'end_turn'
            );

            controller.enqueue(encoder.encode(`data: ${JSON.stringify({ type: 'done' })}\n\n`));
            controller.close();
          } catch (error) {
            console.error('Streaming error:', error);
            controller.enqueue(
              encoder.encode(`data: ${JSON.stringify({ type: 'error', error: 'Streaming failed' })}\n\n`)
            );
            controller.close();
          }
        },
      });

      return new Response(streamResponse, {
        headers: {
          'Content-Type': 'text/event-stream',
          'Cache-Control': 'no-cache',
          'Connection': 'keep-alive',
        },
      });
    }

    // Non-streaming fallback (legacy)
    const conversationMessages: Anthropic.MessageParam[] = [...messages];

    let response = await anthropic.messages.create({
      model: MODEL,
      max_tokens: MAX_TOKENS,
      system: systemPrompt,
      tools: PHARMACY_TOOLS,
      messages: messages.map((m: ChatMessage) => ({
        role: m.role,
        content: m.content,
      })),
    });

    while (response.stop_reason === 'tool_use') {
      const toolUseBlocks = response.content.filter(
        (block): block is Anthropic.ToolUseBlock => block.type === 'tool_use'
      );

      const toolPromises = toolUseBlocks.map(async (toolUse) => {
        const toolName = toolUse.name as ToolName;
        const toolInput = toolUse.input as Record<string, unknown>;

        toolCalls.push({
          tool: toolName,
          input: toolInput,
          timestamp: new Date().toISOString(),
        });

        const result = await executeToolCall(toolName, toolInput, language || 'en');

        return {
          type: 'tool_result' as const,
          tool_use_id: toolUse.id,
          content: JSON.stringify(result),
        };
      });

      const toolResults = await Promise.all(toolPromises);

      conversationMessages.push({
        role: 'assistant',
        content: response.content,
      });

      conversationMessages.push({
        role: 'user',
        content: toolResults,
      });

      response = await anthropic.messages.create({
        model: MODEL,
        max_tokens: MAX_TOKENS,
        system: systemPrompt,
        tools: PHARMACY_TOOLS,
        messages: conversationMessages,
      });
    }

    const textContent = response.content.find(
      (block): block is Anthropic.TextBlock => block.type === 'text'
    );

    logConversation(
      sessionId || `session_${Date.now()}`,
      channel || 'chat',
      language || 'en',
      conversationMessages,
      toolCalls,
      response.stop_reason
    );

    return NextResponse.json({
      response: textContent?.text || '',
      toolCalls,
      stopReason: response.stop_reason,
    });
  } catch (error) {
    console.error('Chat API Error:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
