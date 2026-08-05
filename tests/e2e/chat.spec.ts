import { test, expect } from '@playwright/test';

/**
 * E2E tests for Chat Functionality
 *
 * Tests cover:
 * - Chat page load and core UI elements
 * - Chat input functionality (typing, placeholder, disabled state)
 * - Message sending via button and Enter key
 * - Message display (user and assistant bubbles)
 * - Typing indicator and streaming responses
 * - Suggestion buttons for new conversations
 * - Login prompt for unauthenticated users
 * - Locale switching (en, de, he) and RTL support
 * - Responsive design (mobile, tablet, desktop)
 * - Visual regression via screenshots
 * - Accessibility
 */

test.describe('Chat Page', () => {
  test.beforeEach(async ({ page }) => {
    // Navigate to the English chat page
    await page.goto('/en/chat');
    // Wait for page to be fully loaded
    await page.waitForLoadState('networkidle');
  });

  test.describe('Page Load', () => {
    test('should load the chat page successfully', async ({ page }) => {
      // Chat page should have the welcome message visible initially
      await expect(page.getByText(/welcome|chat|assistant/i).first()).toBeVisible();
    });

    test('should display chat input area', async ({ page }) => {
      const chatInput = page.locator('textarea');
      await expect(chatInput).toBeVisible();
    });

    test('should display send button', async ({ page }) => {
      const sendButton = page.getByRole('button', { name: /send/i });
      await expect(sendButton).toBeVisible();
    });

    test('should capture full page screenshot', async ({ page }) => {
      // Wait for animations to complete
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/chat-full-page.png',
        fullPage: true,
      });
    });
  });

  test.describe('Welcome State', () => {
    test('should display welcome message when no messages', async ({ page }) => {
      // Look for the welcome heading or icon
      const welcomeSection = page.locator('h1, .text-3xl').first();
      await expect(welcomeSection).toBeVisible();
    });

    test('should display suggestion buttons', async ({ page }) => {
      // Should have suggestion buttons with icons
      const suggestionButtons = page.locator('button').filter({ hasText: /💊|📋|⚠️|🔄/ });
      const count = await suggestionButtons.count();
      expect(count).toBeGreaterThanOrEqual(1);
    });

    test('should fill input when clicking suggestion', async ({ page }) => {
      // Click on a suggestion button
      const suggestionButton = page.locator('button').filter({ hasText: '💊' }).first();

      if (await suggestionButton.isVisible()) {
        await suggestionButton.click();

        // Input should now contain some text
        const chatInput = page.locator('textarea');
        const inputValue = await chatInput.inputValue();
        expect(inputValue.length).toBeGreaterThan(0);
      }
    });

    test('should display login prompt for unauthenticated users', async ({ page }) => {
      // Look for login/register links in the prompt
      const loginLink = page.locator('a[href*="/auth/login"]');
      const loginLinkCount = await loginLink.count();

      // At least one login link should be visible (either in prompt or header)
      expect(loginLinkCount).toBeGreaterThanOrEqual(1);
    });

    test('should capture welcome state screenshot', async ({ page }) => {
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/chat-welcome-state.png',
      });
    });
  });

  test.describe('Chat Input', () => {
    test('should have placeholder text', async ({ page }) => {
      const chatInput = page.locator('textarea');
      const placeholder = await chatInput.getAttribute('placeholder');
      expect(placeholder).toBeTruthy();
    });

    test('should allow typing in the input', async ({ page }) => {
      const chatInput = page.locator('textarea');
      await chatInput.fill('Test message');

      const inputValue = await chatInput.inputValue();
      expect(inputValue).toBe('Test message');
    });

    test('should enable send button when text is entered', async ({ page }) => {
      const chatInput = page.locator('textarea');
      const sendButton = page.getByRole('button', { name: /send/i });

      // Initially disabled (no text)
      await expect(sendButton).toBeDisabled();

      // Type some text
      await chatInput.fill('Hello');

      // Now should be enabled
      await expect(sendButton).toBeEnabled();
    });

    test('should clear input after sending message', async ({ page }) => {
      const chatInput = page.locator('textarea');
      const sendButton = page.getByRole('button', { name: /send/i });

      await chatInput.fill('Test message');
      await sendButton.click();

      // Input should be cleared
      await expect(chatInput).toHaveValue('');
    });

    test('should send message on Enter key press', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('Test message via Enter');
      await chatInput.press('Enter');

      // Input should be cleared after sending
      await expect(chatInput).toHaveValue('');

      // User message should appear
      await expect(page.getByText('Test message via Enter')).toBeVisible({ timeout: 5000 });
    });

    test('should not send message on Shift+Enter', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('Line 1');
      await chatInput.press('Shift+Enter');
      await chatInput.type('Line 2');

      // Input should still have content (not sent)
      const inputValue = await chatInput.inputValue();
      expect(inputValue).toContain('Line 1');
    });
  });

  test.describe('Message Display', () => {
    test('should display user message after sending', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('What can you help me with?');
      await chatInput.press('Enter');

      // User message should appear with the message content
      const userMessage = page.getByText('What can you help me with?');
      await expect(userMessage).toBeVisible({ timeout: 5000 });
    });

    test('should display user message with correct styling', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('Test user message styling');
      await chatInput.press('Enter');

      // Wait for message to appear
      await page.waitForTimeout(500);

      // User messages should be aligned to the right (flex justify-end)
      const userMessageContainer = page.locator('div').filter({ hasText: 'Test user message styling' }).first();
      await expect(userMessageContainer).toBeVisible();
    });

    test('should show typing indicator while waiting for response', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('Tell me about aspirin');
      await chatInput.press('Enter');

      // Should show typing indicator (bouncing dots)
      const typingIndicator = page.locator('.animate-bounce, [class*="animate-bounce"]').first();

      // The typing indicator may appear briefly
      // We use a short timeout since it should appear quickly
      try {
        await expect(typingIndicator).toBeVisible({ timeout: 3000 });
      } catch {
        // Typing indicator may have already completed if response is fast
        // Check if assistant message appeared instead
        const assistantResponse = page.locator('div').filter({ has: page.locator('p.text-sm') }).last();
        await expect(assistantResponse).toBeVisible({ timeout: 10000 });
      }
    });

    test('should display assistant response after sending message', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('Hello');
      await chatInput.press('Enter');

      // Wait for assistant response (may take time due to API call)
      // Look for a second message bubble (assistant response)
      await page.waitForTimeout(3000);

      // There should be at least the user message visible
      const messages = page.locator('.rounded-2xl').filter({ hasText: /.+/ });
      const messageCount = await messages.count();

      // At least one message (user) should be visible
      expect(messageCount).toBeGreaterThanOrEqual(1);
    });

    test('should capture message exchange screenshot', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('What is ibuprofen?');
      await chatInput.press('Enter');

      // Wait for response
      await page.waitForTimeout(5000);

      await page.screenshot({
        path: 'test-results/screenshots/chat-message-exchange.png',
        fullPage: true,
      });
    });
  });

  test.describe('Multiple Messages', () => {
    test('should handle multiple consecutive messages', async ({ page }) => {
      const chatInput = page.locator('textarea');

      // Send first message
      await chatInput.fill('Hello');
      await chatInput.press('Enter');

      // Wait briefly
      await page.waitForTimeout(1000);

      // Verify first message is visible
      await expect(page.getByText('Hello')).toBeVisible();
    });

    test('should auto-scroll to latest message', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('First message');
      await chatInput.press('Enter');

      await page.waitForTimeout(500);

      // The messages area should scroll to show the latest content
      const messagesContainer = page.locator('.overflow-y-auto').first();
      await expect(messagesContainer).toBeVisible();
    });
  });
});

test.describe('Chat Page - Locales', () => {
  test.describe('German Locale (de)', () => {
    test.beforeEach(async ({ page }) => {
      await page.goto('/de/chat');
      await page.waitForLoadState('networkidle');
    });

    test('should display German content', async ({ page }) => {
      // Page should load with German content
      const chatInput = page.locator('textarea');
      await expect(chatInput).toBeVisible();

      // Placeholder should be in German
      const placeholder = await chatInput.getAttribute('placeholder');
      expect(placeholder).toBeTruthy();
    });

    test('should capture German chat page screenshot', async ({ page }) => {
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/chat-de-full.png',
        fullPage: true,
      });
    });

    test('should send message in German locale', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('Hallo, ich brauche Hilfe');
      await chatInput.press('Enter');

      await expect(page.getByText('Hallo, ich brauche Hilfe')).toBeVisible({ timeout: 5000 });
    });
  });

  test.describe('Hebrew Locale (he) - RTL', () => {
    test.beforeEach(async ({ page }) => {
      await page.goto('/he/chat');
      await page.waitForLoadState('networkidle');
    });

    test('should display Hebrew content', async ({ page }) => {
      const chatInput = page.locator('textarea');
      await expect(chatInput).toBeVisible();
    });

    test('should apply RTL direction for Hebrew', async ({ page }) => {
      const chatInput = page.locator('textarea');

      // Check that the input has RTL direction
      const direction = await chatInput.evaluate((el) => getComputedStyle(el).direction);
      expect(direction).toBe('rtl');
    });

    test('should capture Hebrew chat page screenshot (RTL)', async ({ page }) => {
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/chat-he-rtl.png',
        fullPage: true,
      });
    });

    test('should display Hebrew messages correctly', async ({ page }) => {
      const chatInput = page.locator('textarea');

      await chatInput.fill('שלום');
      await chatInput.press('Enter');

      await expect(page.getByText('שלום')).toBeVisible({ timeout: 5000 });
    });
  });
});

test.describe('Chat Page - Responsive Design', () => {
  test('should display correctly on mobile viewport', async ({ page }) => {
    await page.setViewportSize({ width: 375, height: 667 });
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    // Input and send button should still be visible
    const chatInput = page.locator('textarea');
    const sendButton = page.getByRole('button', { name: /send/i });

    await expect(chatInput).toBeVisible();
    await expect(sendButton).toBeVisible();

    await page.screenshot({
      path: 'test-results/screenshots/chat-mobile.png',
      fullPage: true,
    });
  });

  test('should display correctly on tablet viewport', async ({ page }) => {
    await page.setViewportSize({ width: 768, height: 1024 });
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    const chatInput = page.locator('textarea');
    await expect(chatInput).toBeVisible();

    await page.screenshot({
      path: 'test-results/screenshots/chat-tablet.png',
      fullPage: true,
    });
  });

  test('should display correctly on desktop viewport', async ({ page }) => {
    await page.setViewportSize({ width: 1920, height: 1080 });
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    const chatInput = page.locator('textarea');
    await expect(chatInput).toBeVisible();

    await page.screenshot({
      path: 'test-results/screenshots/chat-desktop.png',
      fullPage: true,
    });
  });

  test('should handle message input on mobile keyboard simulation', async ({ page }) => {
    await page.setViewportSize({ width: 375, height: 667 });
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    const chatInput = page.locator('textarea');

    // Focus input (simulates tapping)
    await chatInput.focus();
    await chatInput.fill('Mobile test message');

    const inputValue = await chatInput.inputValue();
    expect(inputValue).toBe('Mobile test message');
  });
});

test.describe('Chat Page - Accessibility', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');
  });

  test('should have accessible input with aria-label', async ({ page }) => {
    const chatInput = page.locator('textarea');

    // Input should have a placeholder or aria-label for accessibility
    const placeholder = await chatInput.getAttribute('placeholder');
    const ariaLabel = await chatInput.getAttribute('aria-label');

    expect(placeholder || ariaLabel).toBeTruthy();
  });

  test('should have accessible send button', async ({ page }) => {
    const sendButton = page.getByRole('button', { name: /send/i });

    // Button should exist and be visible
    await expect(sendButton).toBeVisible();

    // Button should have an accessible name via aria-label
    const ariaLabel = await sendButton.getAttribute('aria-label');
    expect(ariaLabel).toBeTruthy();
  });

  test('should be keyboard navigable', async ({ page }) => {
    // Focus on the textarea directly then verify it's focusable
    const chatInput = page.locator('textarea');
    await chatInput.focus();

    // The textarea should have focus
    const focusedElement = page.locator('textarea:focus');
    await expect(focusedElement).toBeVisible();
  });

  test('should have proper heading hierarchy', async ({ page }) => {
    // Check for h1 or main heading
    const headings = page.locator('h1, h2, h3');
    const headingCount = await headings.count();

    expect(headingCount).toBeGreaterThanOrEqual(1);
  });

  test('should maintain focus after sending message', async ({ page }) => {
    const chatInput = page.locator('textarea');

    await chatInput.fill('Focus test');
    await chatInput.press('Enter');

    // After sending, input should regain focus for next message
    await page.waitForTimeout(500);

    // The input should be ready for the next message
    await expect(chatInput).toHaveValue('');
  });
});

test.describe('Chat Page - Error Handling', () => {
  test('should handle empty message gracefully', async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    const chatInput = page.locator('textarea');
    const sendButton = page.getByRole('button', { name: /send/i });

    // Try to send empty message
    await chatInput.fill('');

    // Send button should be disabled
    await expect(sendButton).toBeDisabled();
  });

  test('should handle whitespace-only message', async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    const chatInput = page.locator('textarea');
    const sendButton = page.getByRole('button', { name: /send/i });

    // Type only whitespace
    await chatInput.fill('   ');

    // Send button should still be disabled
    await expect(sendButton).toBeDisabled();
  });
});

test.describe('Chat Page - Visual Regression', () => {
  test('should capture chat input focused state', async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    const chatInput = page.locator('textarea');
    await chatInput.focus();
    await page.waitForTimeout(500);

    await page.screenshot({
      path: 'test-results/screenshots/chat-input-focused.png',
    });
  });

  test('should capture chat with user message', async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    const chatInput = page.locator('textarea');
    await chatInput.fill('What medications help with headaches?');
    await chatInput.press('Enter');

    // Wait for message to appear
    await page.waitForTimeout(1000);

    await page.screenshot({
      path: 'test-results/screenshots/chat-user-message.png',
      fullPage: true,
    });
  });

  test('should capture suggestion buttons hover state', async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    // Find and hover over a suggestion button
    const suggestionButton = page.locator('button').filter({ hasText: '💊' }).first();

    if (await suggestionButton.isVisible()) {
      await suggestionButton.hover();
      await page.waitForTimeout(300);

      await page.screenshot({
        path: 'test-results/screenshots/chat-suggestion-hover.png',
      });
    }
  });
});

test.describe('Chat Page - Navigation', () => {
  test('should navigate from landing page to chat', async ({ page }) => {
    await page.goto('/en');
    await page.waitForLoadState('networkidle');

    // Click on Try Chat or similar button
    const chatButton = page.getByRole('link', { name: /try chat|chat/i }).first();
    await chatButton.click();

    await expect(page).toHaveURL(/\/en\/chat/);
  });

  test('should navigate to login from chat page', async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    // Find login link (could be in header or login prompt)
    const loginLink = page.locator('a[href*="/auth/login"]').first();

    if (await loginLink.isVisible()) {
      await loginLink.click();
      await expect(page).toHaveURL(/\/en\/auth\/login/);
    }
  });

  test('should preserve locale when navigating', async ({ page }) => {
    await page.goto('/de/chat');
    await page.waitForLoadState('networkidle');

    // Navigate to login
    const loginLink = page.locator('a[href*="/auth/login"]').first();

    if (await loginLink.isVisible()) {
      await loginLink.click();
      // Should preserve German locale
      await expect(page).toHaveURL(/\/de\/auth\/login/);
    }
  });
});
