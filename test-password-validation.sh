#!/bin/bash

# Password Validation Testing Script
# Tests server-side password validation with various scenarios

BASE_URL="http://localhost:3000/api/auth/register"
CONTENT_TYPE="Content-Type: application/json"

echo "=========================================="
echo "Password Validation Testing"
echo "=========================================="
echo ""

# Helper function to make test requests
test_password() {
    local test_name=$1
    local password=$2
    local expected_status=$3
    local email="test$(date +%s%N)@example.com"  # Unique email for each test

    echo "Test: $test_name"
    echo "Password: '$password'"
    echo "Expected Status: $expected_status"

    response=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL" \
        -H "$CONTENT_TYPE" \
        -d "{\"email\":\"$email\",\"password\":\"$password\",\"firstName\":\"Test\",\"lastName\":\"User\",\"preferredLanguage\":\"en\"}")

    status_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | head -n-1)

    echo "Actual Status: $status_code"
    echo "Response: $body"

    if [ "$status_code" == "$expected_status" ]; then
        echo "✓ PASS"
    else
        echo "✗ FAIL - Expected $expected_status but got $status_code"
    fi

    echo "----------------------------------------"
    echo ""
}

echo "Test 1: Weak password - multiple violations"
test_password "Weak password (test)" "test" "400"

echo "Test 2: Short password - less than 8 characters"
test_password "Short password (Ab1!)" "Ab1!" "400"

echo "Test 3: No uppercase letter"
test_password "No uppercase (abcd1234!)" "abcd1234!" "400"

echo "Test 4: No lowercase letter"
test_password "No lowercase (ABCD1234!)" "ABCD1234!" "400"

echo "Test 5: No number"
test_password "No number (Abcdefgh!)" "Abcdefgh!" "400"

echo "Test 6: No special character"
test_password "No special char (Abcd1234)" "Abcd1234" "400"

echo "Test 7: Strong password - should succeed"
test_password "Strong password (Test1234!)" "Test1234!" "200"

echo "Test 8: Another strong password variant"
test_password "Strong password (MyP@ssw0rd)" "MyP@ssw0rd" "200"

echo "=========================================="
echo "Testing Complete"
echo "=========================================="
