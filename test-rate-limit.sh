#!/bin/bash
# Test rate limiting on login endpoint

echo "Testing rate limiting on /api/auth/login"
echo "Sending 6 rapid requests (limit is 5)..."
echo ""

for i in 1 2 3 4 5 6; do
  echo "Request $i:"
  curl -s -w "\nStatus: %{http_code}\n" -X POST http://localhost:3000/api/auth/login \
    -H "Content-Type: application/json" \
    -d '{"email": "test@example.com", "password": "test"}'
  echo "---"
done
