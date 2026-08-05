#!/bin/bash

# Manual Rate Limiting Verification Script
# This script provides interactive guidance for testing rate limiting

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     Rate Limiting Manual Verification Script              ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if dev server is running
echo -e "${YELLOW}Step 1: Checking if dev server is running...${NC}"
if curl -s -o /dev/null -w "%{http_code}" http://localhost:3000 | grep -q "^[23]"; then
    echo -e "${GREEN}✓ Dev server is running${NC}"
else
    echo -e "${RED}✗ Dev server is not running${NC}"
    echo -e "${YELLOW}Please start the dev server with: npm run dev${NC}"
    exit 1
fi

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}Test 1: Login Endpoint Rate Limiting (5 req/min)${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo ""
echo "This test will send 6 requests to /api/auth/login"
echo "Expected: First 5 should process normally, 6th should return 429"
echo ""
read -p "Press Enter to continue..."

success_count=0
rate_limited_count=0

for i in {1..6}; do
    echo -e "\n${YELLOW}Request $i:${NC}"
    response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST http://localhost:3000/api/auth/login \
        -H "Content-Type: application/json" \
        -d '{"email":"test@example.com","password":"password123"}')

    http_code=$(echo "$response" | grep "HTTP_STATUS:" | cut -d: -f2)
    body=$(echo "$response" | sed '/HTTP_STATUS:/d')

    echo "HTTP Status: $http_code"

    if [ "$http_code" == "429" ]; then
        echo -e "${GREEN}✓ Rate limited (expected on request 6)${NC}"
        echo "Response: $body"
        rate_limited_count=$((rate_limited_count + 1))
    elif [ "$http_code" == "401" ] || [ "$http_code" == "400" ]; then
        echo -e "${GREEN}✓ Request processed (auth failed, but not rate limited)${NC}"
        success_count=$((success_count + 1))
    else
        echo "Response: $body"
        success_count=$((success_count + 1))
    fi

    sleep 0.5
done

echo ""
echo "Results: $success_count processed, $rate_limited_count rate limited"

if [ $rate_limited_count -eq 0 ]; then
    echo -e "${RED}✗ FAILED: No requests were rate limited (expected at least 1)${NC}"
else
    echo -e "${GREEN}✓ PASSED: Rate limiting is working${NC}"
fi

echo ""
echo -e "${YELLOW}Waiting 65 seconds for rate limit to reset...${NC}"
for i in {65..1}; do
    echo -ne "\rTime remaining: $i seconds "
    sleep 1
done
echo ""

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}Test 2: Register Endpoint Rate Limiting (5 req/min)${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo ""
read -p "Press Enter to continue..."

success_count=0
rate_limited_count=0

for i in {1..6}; do
    echo -e "\n${YELLOW}Request $i:${NC}"
    response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST http://localhost:3000/api/auth/register \
        -H "Content-Type: application/json" \
        -d "{\"email\":\"user$i@example.com\",\"password\":\"password123\",\"name\":\"Test User $i\"}")

    http_code=$(echo "$response" | grep "HTTP_STATUS:" | cut -d: -f2)
    body=$(echo "$response" | sed '/HTTP_STATUS:/d')

    echo "HTTP Status: $http_code"

    if [ "$http_code" == "429" ]; then
        echo -e "${GREEN}✓ Rate limited (expected on request 6)${NC}"
        echo "Response: $body"
        rate_limited_count=$((rate_limited_count + 1))
    else
        echo -e "${GREEN}✓ Request processed${NC}"
        success_count=$((success_count + 1))
    fi

    sleep 0.5
done

echo ""
echo "Results: $success_count processed, $rate_limited_count rate limited"

if [ $rate_limited_count -eq 0 ]; then
    echo -e "${RED}✗ FAILED: No requests were rate limited (expected at least 1)${NC}"
else
    echo -e "${GREEN}✓ PASSED: Rate limiting is working${NC}"
fi

echo ""
echo -e "${YELLOW}Waiting 65 seconds for rate limit to reset...${NC}"
for i in {65..1}; do
    echo -ne "\rTime remaining: $i seconds "
    sleep 1
done
echo ""

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}Test 3: Chat Endpoint Rate Limiting (10 req/min)${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo ""
read -p "Press Enter to continue..."

success_count=0
rate_limited_count=0

for i in {1..11}; do
    echo -e "\n${YELLOW}Request $i:${NC}"
    response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST http://localhost:3000/api/chat \
        -H "Content-Type: application/json" \
        -d '{"messages":[{"role":"user","content":"Test"}],"channel":"chat","language":"en"}')

    http_code=$(echo "$response" | grep "HTTP_STATUS:" | cut -d: -f2)

    echo "HTTP Status: $http_code"

    if [ "$http_code" == "429" ]; then
        echo -e "${GREEN}✓ Rate limited (expected on request 11)${NC}"
        rate_limited_count=$((rate_limited_count + 1))
    else
        echo -e "${GREEN}✓ Request processed${NC}"
        success_count=$((success_count + 1))
    fi

    sleep 0.5
done

echo ""
echo "Results: $success_count processed, $rate_limited_count rate limited"

if [ $rate_limited_count -eq 0 ]; then
    echo -e "${RED}✗ FAILED: No requests were rate limited (expected at least 1)${NC}"
else
    echo -e "${GREEN}✓ PASSED: Rate limiting is working${NC}"
fi

echo ""
echo -e "${YELLOW}Waiting 65 seconds for rate limit to reset...${NC}"
for i in {65..1}; do
    echo -ne "\rTime remaining: $i seconds "
    sleep 1
done
echo ""

echo ""
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}Test 4: Verify Normal Requests After Reset${NC}"
echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
echo ""
read -p "Press Enter to continue..."

echo -e "\n${YELLOW}Testing login endpoint:${NC}"
response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST http://localhost:3000/api/auth/login \
    -H "Content-Type: application/json" \
    -d '{"email":"test@example.com","password":"password123"}')
http_code=$(echo "$response" | grep "HTTP_STATUS:" | cut -d: -f2)
echo "HTTP Status: $http_code"
if [ "$http_code" != "429" ]; then
    echo -e "${GREEN}✓ PASSED: Not rate limited${NC}"
else
    echo -e "${RED}✗ FAILED: Still rate limited (should have reset)${NC}"
fi

echo -e "\n${YELLOW}Testing register endpoint:${NC}"
response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST http://localhost:3000/api/auth/register \
    -H "Content-Type: application/json" \
    -d '{"email":"final@example.com","password":"password123","name":"Final Test"}')
http_code=$(echo "$response" | grep "HTTP_STATUS:" | cut -d: -f2)
echo "HTTP Status: $http_code"
if [ "$http_code" != "429" ]; then
    echo -e "${GREEN}✓ PASSED: Not rate limited${NC}"
else
    echo -e "${RED}✗ FAILED: Still rate limited (should have reset)${NC}"
fi

echo -e "\n${YELLOW}Testing chat endpoint:${NC}"
response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST http://localhost:3000/api/chat \
    -H "Content-Type: application/json" \
    -d '{"messages":[{"role":"user","content":"Final test"}],"channel":"chat","language":"en"}')
http_code=$(echo "$response" | grep "HTTP_STATUS:" | cut -d: -f2)
echo "HTTP Status: $http_code"
if [ "$http_code" != "429" ]; then
    echo -e "${GREEN}✓ PASSED: Not rate limited${NC}"
else
    echo -e "${RED}✗ FAILED: Still rate limited (should have reset)${NC}"
fi

echo ""
echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║               Manual Verification Complete                 ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "Summary:"
echo "• Login endpoint: 5 requests/min limit"
echo "• Register endpoint: 5 requests/min limit"
echo "• Chat endpoint: 10 requests/min limit"
echo "• Rate limits reset after 60 seconds"
echo ""
echo "Please review the results above to confirm all tests passed."
