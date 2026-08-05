#!/bin/bash

# Rate Limit Integration Test Script
# Tests all endpoints to verify rate limiting enforcement

echo "======================================"
echo "Rate Limit Integration Test"
echo "======================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

BASE_URL="http://localhost:3000"
PASSED=0
FAILED=0

# Function to test endpoint rate limiting
test_endpoint() {
    local endpoint=$1
    local max_requests=$2
    local expected_status=$3
    local body=$4
    local name=$5

    echo -e "${YELLOW}Testing ${name}...${NC}"
    echo "Endpoint: ${endpoint}"
    echo "Max requests: ${max_requests}, Expected to fail on request: $((max_requests + 1))"

    # Make requests up to the limit
    for i in $(seq 1 $((max_requests + 1))); do
        if [ -n "$body" ]; then
            response=$(curl -s -w "\n%{http_code}" -X POST \
                -H "Content-Type: application/json" \
                -d "$body" \
                "${BASE_URL}${endpoint}")
        else
            response=$(curl -s -w "\n%{http_code}" -X POST \
                -H "Content-Type: application/json" \
                "${BASE_URL}${endpoint}")
        fi

        status=$(echo "$response" | tail -n1)
        body_response=$(echo "$response" | sed '$d')

        if [ $i -le $max_requests ]; then
            # Should succeed (or fail with business logic, but not 429)
            if [ "$status" = "429" ]; then
                echo -e "${RED}✗ Request $i: FAILED - Got 429 too early${NC}"
                FAILED=$((FAILED + 1))
                return 1
            else
                echo -e "${GREEN}✓ Request $i: Allowed (status: $status)${NC}"
            fi
        else
            # Should be rate limited
            if [ "$status" = "$expected_status" ]; then
                echo -e "${GREEN}✓ Request $i: Correctly rate limited (status: $status)${NC}"

                # Check for Retry-After header
                retry_after=$(echo "$body_response" | grep -o '"retryAfter":[0-9]*' | grep -o '[0-9]*')
                if [ -n "$retry_after" ]; then
                    echo -e "${GREEN}✓ Retry-After header present: ${retry_after}s${NC}"
                else
                    echo -e "${YELLOW}⚠ Retry-After header missing in response${NC}"
                fi

                PASSED=$((PASSED + 1))
                return 0
            else
                echo -e "${RED}✗ Request $i: FAILED - Expected status $expected_status, got $status${NC}"
                echo "Response: $body_response"
                FAILED=$((FAILED + 1))
                return 1
            fi
        fi

        # Small delay between requests
        sleep 0.1
    done
}

# Test 1: Login endpoint (5 requests per 15 minutes)
echo ""
echo "======================================"
echo "Test 1: Login Endpoint"
echo "======================================"
test_endpoint "/api/auth/login" 5 429 '{"email":"test@example.com","password":"test"}' "Login Rate Limit"
login_result=$?

# Wait a bit between tests
sleep 1

# Test 2: Register endpoint (3 requests per hour)
echo ""
echo "======================================"
echo "Test 2: Register Endpoint"
echo "======================================"
test_endpoint "/api/auth/register" 3 429 '{"email":"newuser@example.com","password":"test123","firstName":"Test","lastName":"User"}' "Register Rate Limit"
register_result=$?

# Wait a bit between tests
sleep 1

# Test 3: Chat endpoint (20 requests per minute)
echo ""
echo "======================================"
echo "Test 3: Chat Endpoint"
echo "======================================"
test_endpoint "/api/chat" 20 429 '{"messages":[{"role":"user","content":"test"}],"channel":"chat","language":"en","sessionId":"test-session"}' "Chat Rate Limit"
chat_result=$?

# Summary
echo ""
echo "======================================"
echo "Test Summary"
echo "======================================"
echo -e "Passed: ${GREEN}${PASSED}${NC}"
echo -e "Failed: ${RED}${FAILED}${NC}"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}✓ All rate limit tests passed!${NC}"
    exit 0
else
    echo -e "${RED}✗ Some tests failed. Review output above.${NC}"
    exit 1
fi
