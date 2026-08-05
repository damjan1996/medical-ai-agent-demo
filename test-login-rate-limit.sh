#!/bin/bash
# Test login endpoint rate limiting (5 requests per 15 minutes)

echo "Testing Login Rate Limit (5 requests allowed, 6th should fail)"
echo "=============================================================="

for i in {1..6}; do
    echo ""
    echo "Request $i:"
    response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST \
        -H "Content-Type: application/json" \
        -d '{"email":"test@example.com","password":"wrongpassword"}' \
        http://localhost:3000/api/auth/login)

    status=$(echo "$response" | grep HTTP_STATUS | cut -d: -f2)
    body=$(echo "$response" | sed '/HTTP_STATUS/d')

    echo "Status: $status"
    echo "Body: $body"

    if [ $i -eq 6 ] && [ "$status" = "429" ]; then
        echo "✓ SUCCESS: 6th request correctly rate limited!"
        # Check for Retry-After in response body
        if echo "$body" | grep -q "retryAfter"; then
            echo "✓ Retry-After present in response"
        fi
    elif [ $i -lt 6 ] && [ "$status" != "429" ]; then
        echo "✓ Request $i allowed (as expected)"
    fi

    sleep 0.2
done
