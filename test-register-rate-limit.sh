#!/bin/bash
# Test register endpoint rate limiting (3 requests per hour)

echo "Testing Register Rate Limit (3 requests allowed, 4th should fail)"
echo "=================================================================="

for i in {1..4}; do
    echo ""
    echo "Request $i:"
    response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" -X POST \
        -H "Content-Type: application/json" \
        -d "{\"email\":\"newuser${i}@example.com\",\"password\":\"test123\",\"firstName\":\"Test\",\"lastName\":\"User\"}" \
        http://localhost:3000/api/auth/register)

    status=$(echo "$response" | grep HTTP_STATUS | cut -d: -f2)
    body=$(echo "$response" | sed '/HTTP_STATUS/d')

    echo "Status: $status"
    echo "Body: $body"

    if [ $i -eq 4 ] && [ "$status" = "429" ]; then
        echo "✓ SUCCESS: 4th request correctly rate limited!"
        # Check for Retry-After in response body
        if echo "$body" | grep -q "retryAfter"; then
            echo "✓ Retry-After present in response"
        fi
    elif [ $i -lt 4 ] && [ "$status" != "429" ]; then
        echo "✓ Request $i allowed (as expected)"
    fi

    sleep 0.2
done
