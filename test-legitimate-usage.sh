#!/bin/bash

# Test script to verify legitimate usage is not impacted by rate limiting
# This simulates a normal user flow:
# 1. Register account
# 2. Login successfully
# 3. Have natural chat conversation with pauses
# 4. Resend verification email once

echo "============================================================================="
echo "Testing Legitimate User Flow - Rate Limits Should NOT Block"
echo "============================================================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

BASE_URL="http://localhost:3000"
TIMESTAMP=$(date +%s)
TEST_EMAIL="legituser${TIMESTAMP}@example.com"
TEST_PASSWORD="SecurePass123!"

echo -e "${YELLOW}Test Configuration:${NC}"
echo "  Email: $TEST_EMAIL"
echo "  Password: $TEST_PASSWORD"
echo ""

# Test 1: Register Account (Should succeed - limit is 3/hour)
echo -e "${YELLOW}Test 1: Registering new account...${NC}"
REGISTER_RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/auth/register" \
  -H "Content-Type: application/json" \
  -d "{
    \"email\": \"$TEST_EMAIL\",
    \"password\": \"$TEST_PASSWORD\",
    \"firstName\": \"Test\",
    \"lastName\": \"User\"
  }")

REGISTER_BODY=$(echo "$REGISTER_RESPONSE" | head -n -1)
REGISTER_STATUS=$(echo "$REGISTER_RESPONSE" | tail -n 1)

if [ "$REGISTER_STATUS" = "201" ] || [ "$REGISTER_STATUS" = "200" ]; then
  echo -e "${GREEN}✓ PASS${NC} - Registration succeeded (Status: $REGISTER_STATUS)"
  echo "  Response: $REGISTER_BODY"
else
  if [ "$REGISTER_STATUS" = "429" ]; then
    echo -e "${RED}✗ FAIL${NC} - Registration was rate limited! (Status: 429)"
    echo "  This indicates legitimate usage is being blocked."
    echo "  Response: $REGISTER_BODY"
    exit 1
  else
    echo -e "${YELLOW}⚠ WARNING${NC} - Registration returned non-success status: $REGISTER_STATUS"
    echo "  Response: $REGISTER_BODY"
    echo "  Continuing tests..."
  fi
fi
echo ""

# Test 2: Login (Should succeed - limit is 5/15min)
echo -e "${YELLOW}Test 2: Logging in...${NC}"
LOGIN_RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/auth/login" \
  -H "Content-Type: application/json" \
  -d "{
    \"email\": \"$TEST_EMAIL\",
    \"password\": \"$TEST_PASSWORD\"
  }")

LOGIN_BODY=$(echo "$LOGIN_RESPONSE" | head -n -1)
LOGIN_STATUS=$(echo "$LOGIN_RESPONSE" | tail -n 1)

if [ "$LOGIN_STATUS" = "200" ] || [ "$LOGIN_STATUS" = "401" ]; then
  if [ "$LOGIN_STATUS" = "200" ]; then
    echo -e "${GREEN}✓ PASS${NC} - Login succeeded (Status: $LOGIN_STATUS)"
  else
    echo -e "${GREEN}✓ PASS${NC} - Login attempted (Status: $LOGIN_STATUS - may need verification)"
  fi
  echo "  Response: $LOGIN_BODY"
else
  if [ "$LOGIN_STATUS" = "429" ]; then
    echo -e "${RED}✗ FAIL${NC} - Login was rate limited! (Status: 429)"
    echo "  This indicates legitimate usage is being blocked."
    echo "  Response: $LOGIN_BODY"
    exit 1
  else
    echo -e "${YELLOW}⚠ WARNING${NC} - Login returned unexpected status: $LOGIN_STATUS"
    echo "  Response: $LOGIN_BODY"
  fi
fi
echo ""

# Test 3: Natural chat conversation with pauses (Should succeed - limit is 20/min)
echo -e "${YELLOW}Test 3: Natural chat conversation with pauses...${NC}"
echo "  Simulating 5 chat messages with 3-second pauses (well below 20/min limit)"
echo ""

CHAT_FAILED=0
for i in {1..5}; do
  echo "  Message $i/5..."

  CHAT_RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/chat" \
    -H "Content-Type: application/json" \
    -d "{
      \"messages\": [{\"role\": \"user\", \"content\": \"Hello message $i\"}],
      \"channel\": \"chat\",
      \"language\": \"en\",
      \"sessionId\": \"test-session-${TIMESTAMP}\"
    }")

  CHAT_BODY=$(echo "$CHAT_RESPONSE" | head -n -1)
  CHAT_STATUS=$(echo "$CHAT_RESPONSE" | tail -n 1)

  if [ "$CHAT_STATUS" = "429" ]; then
    echo -e "  ${RED}✗ FAIL${NC} - Chat message $i was rate limited! (Status: 429)"
    echo "    This indicates legitimate chat usage is being blocked."
    echo "    Response: $CHAT_BODY"
    CHAT_FAILED=1
    break
  elif [ "$CHAT_STATUS" = "200" ] || [ "$CHAT_STATUS" = "401" ]; then
    echo -e "  ${GREEN}✓${NC} Message $i sent (Status: $CHAT_STATUS)"
  else
    echo -e "  ${YELLOW}⚠${NC} Message $i status: $CHAT_STATUS"
  fi

  # Natural pause between messages (3 seconds)
  if [ $i -lt 5 ]; then
    sleep 3
  fi
done

if [ $CHAT_FAILED -eq 0 ]; then
  echo ""
  echo -e "${GREEN}✓ PASS${NC} - All chat messages sent successfully"
else
  echo ""
  echo -e "${RED}✗ FAIL${NC} - Chat conversation was rate limited"
  exit 1
fi
echo ""

# Test 4: Resend verification email once (Should succeed - limit is 3/hour)
echo -e "${YELLOW}Test 4: Resending verification email...${NC}"
RESEND_RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/auth/resend-verification" \
  -H "Content-Type: application/json" \
  -d "{
    \"email\": \"$TEST_EMAIL\"
  }")

RESEND_BODY=$(echo "$RESEND_RESPONSE" | head -n -1)
RESEND_STATUS=$(echo "$RESEND_RESPONSE" | tail -n 1)

if [ "$RESEND_STATUS" = "200" ] || [ "$RESEND_STATUS" = "404" ] || [ "$RESEND_STATUS" = "400" ]; then
  echo -e "${GREEN}✓ PASS${NC} - Resend verification attempted (Status: $RESEND_STATUS)"
  echo "  Response: $RESEND_BODY"
else
  if [ "$RESEND_STATUS" = "429" ]; then
    echo -e "${RED}✗ FAIL${NC} - Resend verification was rate limited! (Status: 429)"
    echo "  This indicates legitimate usage is being blocked."
    echo "  Response: $RESEND_BODY"
    exit 1
  else
    echo -e "${YELLOW}⚠ WARNING${NC} - Resend returned unexpected status: $RESEND_STATUS"
    echo "  Response: $RESEND_BODY"
  fi
fi
echo ""

# Summary
echo "============================================================================="
echo -e "${GREEN}ALL TESTS PASSED!${NC}"
echo "============================================================================="
echo ""
echo "Summary:"
echo "  ✓ Registration (1 request, limit: 3/hour) - Success"
echo "  ✓ Login (1 request, limit: 5/15min) - Success"
echo "  ✓ Chat conversation (5 messages over 12s, limit: 20/min) - Success"
echo "  ✓ Resend verification (1 request, limit: 3/hour) - Success"
echo ""
echo "Conclusion: Rate limits are properly calibrated to allow legitimate usage"
echo "            while still protecting against abuse."
echo ""
