import { PrismaClient } from '@prisma/client';

const BASE_URL = process.env.TEST_URL || 'http://localhost:3001';
const prisma = new PrismaClient({
  datasources: {
    db: {
      url: process.env.DIRECT_URL || process.env.DATABASE_URL,
    },
  },
});

interface TestResult {
  name: string;
  passed: boolean;
  error?: string;
  duration: number;
}

const results: TestResult[] = [];
let sessionCookie = '';

async function test(name: string, fn: () => Promise<void>) {
  const start = Date.now();
  try {
    await fn();
    results.push({ name, passed: true, duration: Date.now() - start });
    console.log(`✅ ${name}`);
  } catch (error) {
    results.push({ name, passed: false, error: String(error), duration: Date.now() - start });
    console.log(`❌ ${name}: ${error}`);
  }
}

function assert(condition: boolean, message: string) {
  if (!condition) throw new Error(message);
}

async function fetchAPI(path: string, options: RequestInit = {}) {
  const headers: Record<string, string> = {
    'Content-Type': 'application/json',
    ...(options.headers as Record<string, string> || {}),
  };

  if (sessionCookie) {
    headers['Cookie'] = sessionCookie;
  }

  const response = await fetch(`${BASE_URL}${path}`, {
    ...options,
    headers,
  });

  // Capture session cookie
  const setCookie = response.headers.get('set-cookie');
  if (setCookie) {
    const match = setCookie.match(/session_token=([^;]+)/);
    if (match) {
      sessionCookie = `session_token=${match[1]}`;
    }
    if (setCookie.includes('session_token=;')) {
      sessionCookie = '';
    }
  }

  return response;
}

async function main() {
  console.log('\n🧪 Starting Automated Application Tests\n');
  console.log('='.repeat(50));

  // ============================================
  // DATABASE TESTS
  // ============================================
  console.log('\n📦 DATABASE TESTS\n');

  await test('DB: Connect to database', async () => {
    await prisma.$connect();
  });

  await test('DB: Query medications', async () => {
    const meds = await prisma.medication.findMany();
    assert(meds.length >= 10, `Expected at least 10 medications, got ${meds.length}`);
  });

  await test('DB: Query symptoms', async () => {
    const symptoms = await prisma.symptom.findMany();
    assert(symptoms.length >= 10, `Expected at least 10 symptoms, got ${symptoms.length}`);
  });

  await test('DB: Query drug interactions', async () => {
    const interactions = await prisma.drugInteraction.findMany();
    assert(interactions.length >= 2, `Expected at least 2 interactions, got ${interactions.length}`);
  });

  // ============================================
  // AUTH TESTS
  // ============================================
  console.log('\n🔐 AUTH TESTS\n');

  const testEmail = `test-${Date.now()}@example.com`;
  const testPassword = 'TestPassword123!';
  let testCustomerId = '';

  await test('AUTH: Session without login returns null', async () => {
    sessionCookie = '';
    const res = await fetchAPI('/api/auth/session');
    const data = await res.json();
    assert(data.customer === null, 'Expected null customer');
  });

  await test('AUTH: Register new user', async () => {
    const res = await fetchAPI('/api/auth/register', {
      method: 'POST',
      body: JSON.stringify({
        email: testEmail,
        password: testPassword,
        firstName: 'Test',
        lastName: 'User',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Registration failed: ${data.error}`);
    assert(data.success === true, 'Expected success true');
    assert(data.customer.email === testEmail, 'Email mismatch');
    testCustomerId = data.customer.id;
  });

  await test('AUTH: Session after register returns customer', async () => {
    const res = await fetchAPI('/api/auth/session');
    const data = await res.json();
    assert(data.customer !== null, 'Expected customer object');
    assert(data.customer.email === testEmail, 'Email mismatch');
  });

  await test('AUTH: Logout', async () => {
    const res = await fetchAPI('/api/auth/logout', { method: 'POST' });
    const data = await res.json();
    assert(data.success === true, 'Expected success true');
  });

  await test('AUTH: Session after logout returns null', async () => {
    const res = await fetchAPI('/api/auth/session');
    const data = await res.json();
    assert(data.customer === null, 'Expected null customer after logout');
  });

  await test('AUTH: Login with credentials', async () => {
    const res = await fetchAPI('/api/auth/login', {
      method: 'POST',
      body: JSON.stringify({
        email: testEmail,
        password: testPassword,
      }),
    });
    const data = await res.json();
    assert(res.ok, `Login failed: ${data.error}`);
    assert(data.success === true, 'Expected success true');
  });

  await test('AUTH: Login with wrong password fails', async () => {
    const res = await fetchAPI('/api/auth/login', {
      method: 'POST',
      body: JSON.stringify({
        email: testEmail,
        password: 'WrongPassword',
      }),
    });
    assert(res.status === 401, 'Expected 401 status');
  });

  await test('AUTH: Register duplicate email fails', async () => {
    const res = await fetchAPI('/api/auth/register', {
      method: 'POST',
      body: JSON.stringify({
        email: testEmail,
        password: testPassword,
      }),
    });
    assert(res.status === 409, 'Expected 409 conflict status');
  });

  await test('AUTH: Update customer profile', async () => {
    const res = await fetchAPI('/api/auth/customer', {
      method: 'PATCH',
      body: JSON.stringify({
        firstName: 'Updated',
        lastName: 'Name',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Update failed: ${data.error}`);
  });

  // ============================================
  // CONVERSATIONS TESTS
  // ============================================
  console.log('\n💬 CONVERSATIONS TESTS\n');

  let conversationId = '';
  const testSessionId = `test-session-${Date.now()}`;

  await test('CONV: Get conversations (empty)', async () => {
    const res = await fetchAPI('/api/conversations?channel=chat');
    const data = await res.json();
    assert(res.ok, 'Failed to get conversations');
    assert(Array.isArray(data.conversations), 'Expected conversations array');
  });

  await test('CONV: Create conversation', async () => {
    const res = await fetchAPI('/api/conversations', {
      method: 'POST',
      body: JSON.stringify({
        sessionId: testSessionId,
        channel: 'chat',
        language: 'de',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Failed to create conversation: ${data.error}`);
    assert(data.conversation.id, 'Expected conversation ID');
    conversationId = data.conversation.id;
  });

  await test('CONV: Get conversations (has one)', async () => {
    const res = await fetchAPI('/api/conversations?channel=chat');
    const data = await res.json();
    assert(data.conversations.length >= 1, 'Expected at least 1 conversation');
  });

  await test('CONV: Add user message', async () => {
    const res = await fetchAPI(`/api/conversations/${conversationId}/messages`, {
      method: 'POST',
      body: JSON.stringify({
        role: 'user',
        content: 'Test message',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Failed to add message: ${data.error}`);
    assert(data.message.role === 'user', 'Expected user role');
  });

  await test('CONV: Add assistant message', async () => {
    const res = await fetchAPI(`/api/conversations/${conversationId}/messages`, {
      method: 'POST',
      body: JSON.stringify({
        role: 'assistant',
        content: 'Test response',
        toolCalls: [{ tool: 'test', input: {} }],
      }),
    });
    const data = await res.json();
    assert(res.ok, `Failed to add message: ${data.error}`);
    assert(data.message.role === 'assistant', 'Expected assistant role');
  });

  await test('CONV: Get messages', async () => {
    const res = await fetchAPI(`/api/conversations/${conversationId}/messages`);
    const data = await res.json();
    assert(res.ok, 'Failed to get messages');
    assert(data.messages.length === 2, `Expected 2 messages, got ${data.messages.length}`);
  });

  await test('CONV: Delete conversation', async () => {
    const res = await fetchAPI(`/api/conversations?id=${conversationId}`, {
      method: 'DELETE',
    });
    const data = await res.json();
    assert(res.ok, `Failed to delete conversation: ${data.error}`);
    assert(data.success === true, 'Expected success true');
  });

  // ============================================
  // CHAT AI TESTS
  // ============================================
  console.log('\n🤖 CHAT AI TESTS\n');

  await test('CHAT: Simple greeting', async () => {
    const res = await fetchAPI('/api/chat', {
      method: 'POST',
      body: JSON.stringify({
        messages: [{ role: 'user', content: 'Hallo' }],
        language: 'de',
        sessionId: 'test-chat-1',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Chat failed: ${data.error}`);
    assert(data.response, 'Expected response');
  });

  await test('CHAT: Medication query (Ibuprofen)', async () => {
    const res = await fetchAPI('/api/chat', {
      method: 'POST',
      body: JSON.stringify({
        messages: [{ role: 'user', content: 'Haben Sie Ibuprofen?' }],
        language: 'de',
        sessionId: 'test-chat-2',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Chat failed: ${data.error}`);
    assert(data.response.toLowerCase().includes('ibuprofen') || data.response.toLowerCase().includes('nurofen'),
      'Expected Ibuprofen in response');
    assert(data.toolCalls?.length > 0, 'Expected tool calls');
  });

  await test('CHAT: Stock check', async () => {
    const res = await fetchAPI('/api/chat', {
      method: 'POST',
      body: JSON.stringify({
        messages: [{ role: 'user', content: 'Ist Paracetamol vorrätig?' }],
        language: 'de',
        sessionId: 'test-chat-3',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Chat failed: ${data.error}`);
    assert(data.toolCalls?.some((tc: { tool: string }) => tc.tool === 'check_stock'), 'Expected check_stock tool call');
  });

  await test('CHAT: Drug interaction query (transfers to pharmacist)', async () => {
    const res = await fetchAPI('/api/chat', {
      method: 'POST',
      body: JSON.stringify({
        messages: [{ role: 'user', content: 'Kann ich Aspirin und Ibuprofen zusammen nehmen?' }],
        language: 'de',
        sessionId: 'test-chat-4',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Chat failed: ${data.error}`);
    // Should either check interactions OR transfer to pharmacist (both are valid)
    const hasInteractionCheck = data.toolCalls?.some((tc: { tool: string }) => tc.tool === 'check_drug_interactions');
    const hasTransfer = data.toolCalls?.some((tc: { tool: string }) => tc.tool === 'transfer_to_pharmacist');
    assert(hasInteractionCheck || hasTransfer, 'Expected check_drug_interactions or transfer_to_pharmacist');
  });

  await test('CHAT: English language', async () => {
    const res = await fetchAPI('/api/chat', {
      method: 'POST',
      body: JSON.stringify({
        messages: [{ role: 'user', content: 'Do you have Aspirin?' }],
        language: 'en',
        sessionId: 'test-chat-5',
      }),
    });
    const data = await res.json();
    assert(res.ok, `Chat failed: ${data.error}`);
    assert(data.response, 'Expected response');
  });

  // ============================================
  // ADMIN TESTS
  // ============================================
  console.log('\n👑 ADMIN TESTS\n');

  await test('ADMIN: Logs without admin fails', async () => {
    const res = await fetchAPI('/api/logs');
    assert(res.status === 403, 'Expected 403 forbidden');
  });

  await test('ADMIN: Customers without admin fails', async () => {
    const res = await fetchAPI('/api/admin/customers');
    assert(res.status === 403, 'Expected 403 forbidden');
  });

  // Make user admin for testing
  await prisma.customer.update({
    where: { id: testCustomerId },
    data: { isAdmin: true },
  });

  // Need to re-login to get updated session
  await fetchAPI('/api/auth/logout', { method: 'POST' });
  await fetchAPI('/api/auth/login', {
    method: 'POST',
    body: JSON.stringify({ email: testEmail, password: testPassword }),
  });

  await test('ADMIN: Logs with admin succeeds', async () => {
    const res = await fetchAPI('/api/logs');
    const data = await res.json();
    assert(res.ok, `Logs failed: ${data.error}`);
    assert(Array.isArray(data.logs), 'Expected logs array');
  });

  await test('ADMIN: Customers with admin succeeds', async () => {
    const res = await fetchAPI('/api/admin/customers');
    const data = await res.json();
    assert(res.ok, `Customers failed: ${data.error}`);
    assert(Array.isArray(data.customers), 'Expected customers array');
    assert(data.customers.length >= 1, 'Expected at least 1 customer');
  });

  // ============================================
  // CLEANUP
  // ============================================
  console.log('\n🧹 CLEANUP\n');

  await test('CLEANUP: Delete test user', async () => {
    await prisma.session.deleteMany({ where: { customerId: testCustomerId } });
    await prisma.conversation.deleteMany({ where: { customerId: testCustomerId } });
    await prisma.customer.delete({ where: { id: testCustomerId } });
  });

  // ============================================
  // SUMMARY
  // ============================================
  console.log('\n' + '='.repeat(50));
  console.log('\n📊 TEST SUMMARY\n');

  const passed = results.filter(r => r.passed).length;
  const failed = results.filter(r => !r.passed).length;
  const totalDuration = results.reduce((sum, r) => sum + r.duration, 0);

  console.log(`Total Tests: ${results.length}`);
  console.log(`Passed: ${passed} ✅`);
  console.log(`Failed: ${failed} ❌`);
  console.log(`Duration: ${(totalDuration / 1000).toFixed(2)}s`);

  if (failed > 0) {
    console.log('\n❌ FAILED TESTS:\n');
    results.filter(r => !r.passed).forEach(r => {
      console.log(`  - ${r.name}: ${r.error}`);
    });
  }

  console.log('\n' + '='.repeat(50));

  await prisma.$disconnect();

  process.exit(failed > 0 ? 1 : 0);
}

main().catch(console.error);
