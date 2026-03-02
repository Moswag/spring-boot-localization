#!/bin/bash

echo "🌍 Testing Spring Boot Internationalization"
echo "==========================================="

PORT=8082
BASE_URL="http://localhost:$PORT"

# Function to test an endpoint
test_endpoint() {
    local method=$1
    local url=$2
    local headers=$3
    local description=$4

    echo -e "\n📝 $description"

    if [ "$method" = "GET" ]; then
        result=$(curl -s $headers "$url" 2>/dev/null)
    else
        result=$(curl -s -X $method $headers "$url" 2>/dev/null)
    fi

    if [ -z "$result" ]; then
        echo "   ❌ No response (server might not be running on port $PORT)"
        echo "   💡 Start the server with: ./mvnw spring-boot:run"
        return 1
    fi

    echo "   Response: $result"
    return 0
}

echo "🚀 Starting tests on $BASE_URL..."
echo "   Make sure the application is running!"

# Test 1: Default English welcome
test_endpoint "GET" "$BASE_URL/api/test/welcome?name=John" "" "Default English welcome message"

# Test 2: French welcome via locale header
test_endpoint "GET" "$BASE_URL/api/test/welcome?name=Jean" "-H 'locale: fr'" "French welcome via locale header"

# Test 3: Default English product message
test_endpoint "POST" "$BASE_URL/api/test" "" "Default English product message"

# Test 4: French product message via locale header
test_endpoint "POST" "$BASE_URL/api/test" "-H 'locale: fr'" "French product message via locale header"

# Test 5: Test query parameter locale (if supported)
test_endpoint "GET" "$BASE_URL/api/test/welcome?name=Maria&lang=fr" "" "French via query parameter (if supported)"

echo -e "\n✅ Test Summary:"
echo "1. TestController provides two main endpoints:"
echo "   - GET /api/test/welcome?name={name}"
echo "   - POST /api/test"
echo "2. Locale can be specified via 'locale' header"
echo "3. Supported locales: en (English), fr (French)"
echo "4. Application runs on port $PORT"

echo -e "\n🔧 If tests fail:"
echo "1. Start the application: ./mvnw spring-boot:run"
echo "2. Verify port $PORT is available"
echo "3. Check application logs for errors"

echo -e "\n📚 Manual test commands:"
echo "curl \"$BASE_URL/api/test/welcome?name=Test\""
echo "curl -H 'locale: fr' \"$BASE_URL/api/test/welcome?name=Test\""
echo "curl -X POST \"$BASE_URL/api/test\""
echo "curl -X POST -H 'locale: fr' \"$BASE_URL/api/test\""
