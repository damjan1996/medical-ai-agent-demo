#!/bin/bash
# Test chat endpoint rate limiting (20 requests per minute)

echo "Testing Chat Rate Limit (20 requests allowed, 21st should fail)"
echo "==============================================================="

for i in {1..21}; do
    echo -n "Request $i: "
    response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST \
        -H "Content-Type: application/json" \
        -d '{"messages":[{"role":"user","content":"test"}],"channel":"chat","language":"en","sessionId":"test-session"}' \
        http://localhost:3000/api/chat)

    status=$(echo "$response" | grep HTTP_STATUS | cut -d: -f2)
    body=$(echo "$response" | sed '/HTTP_STATUS/d')

    echo "Status $status"

    if [ $i -eq 21 ] && [ "$status" = "429" ]; then
        echo ""
        echo "✓ SUCCESS: 21st request correctly rate limited!"
        echo "Response: $body"
        # Check for Retry-After in response body
        if echo "$body" | grep -q "retryAfter"; then
            echo "✓ Retry-After present in response"
        fi
    elif [ $i -lt 21 ] && [ "$status" != "429" ]; then
        echo "  ✓ Allowed"
    fi

    sleep 0.1
done
