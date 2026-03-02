#!/bin/bash

echo "🌍 Testing Locale Resolution Fix"
echo "================================"

PORT=8082
BASE_URL="http://localhost:$PORT"

# Function to test an endpoint
test_endpoint() {
    local method=$1
    local url=$2
    local headers=$3
    local data=$4
    local description=$5

    echo -e "\n📝 $description"
    echo "   Headers: $headers"

    if [ "$method" = "GET" ]; then
        result=$(curl -s $headers "$url" 2>/dev/null)
    else
        result=$(curl -s -X $method $headers -H "Content-Type: application/json" -d "$data" "$url" 2>/dev/null)
    fi

    if [ -z "$result" ]; then
        echo "   ❌ No response (server might not be running on port $PORT)"
        return 1
    fi

    echo "   Response: $result"

    # Check if locale is in the response
    if echo "$result" | grep -q '"locale"'; then
        locale=$(echo "$result" | grep -o '"locale":"[^"]*"' | cut -d'"' -f4)
        echo "   🌐 Detected locale: $locale"
    fi

    return 0
}

echo "🚀 Starting tests..."

# Test 1: Default English
test_endpoint "GET" "$BASE_URL/api/welcome?name=John" "" "" "Default locale (should be English)"

# Test 2: English via Accept-Language
test_endpoint "GET" "$BASE_URL/api/welcome?name=John" "-H 'Accept-Language: en'" "" "English via Accept-Language header"

# Test 3: French via Accept-Language
test_endpoint "GET" "$BASE_URL/api/welcome?name=Jean" "-H 'Accept-Language: fr'" "" "French via Accept-Language header"

# Test 4: British English via Accept-Language
test_endpoint "GET" "$BASE_URL/api/welcome?name=James" "-H 'Accept-Language: en-GB'" "" "British English via Accept-Language header"

# Test 5: Custom locale header - English
test_endpoint "GET" "$BASE_URL/api/welcome?name=John" "-H 'locale: en'" "" "English via custom locale header"

# Test 6: Custom locale header - French
test_endpoint "GET" "$BASE_URL/api/welcome?name=Jean" "-H 'locale: fr'" "" "French via custom locale header"

# Test 7: Custom locale header - British English
test_endpoint "GET" "$BASE_URL/api/welcome?name=James" "-H 'locale: en-GB'" "" "British English via custom locale header"

# Test 8: Product endpoint with French
test_endpoint "POST" "$BASE_URL/api/products" "-H 'Accept-Language: fr'" '{"name":"Test Product","price":99.99}' "Product creation in French"

# Test 9: Debug endpoint
test_endpoint "GET" "$BASE_URL/api/debug" "-H 'Accept-Language: fr'" "" "Debug endpoint to check message resolution"

echo -e "\n✅ Test Summary:"
echo "1. The WebConfig now includes a CustomHeaderLocaleResolver"
echo "2. It supports both 'Accept-Language' and custom 'locale' headers"
echo "3. Supported locales: English (en), French (fr), British English (en-GB)"
echo "4. Falls back to English if no supported locale is found"

echo -e "\n🔧 If locale is still not changing, check:"
echo "1. Make sure the application is running: ./mvnw spring-boot:run"
echo "2. Verify the correct port: $PORT"
echo "3. Check that WebConfig is being loaded (look for Spring logs)"
echo "4. Ensure message files exist in target/classes/"

echo -e "\n📚 Manual test commands:"
echo "curl -H 'Accept-Language: fr' $BASE_URL/api/welcome?name=Jean"
echo "curl -H 'locale: fr' $BASE_URL/api/welcome?name=Jean"
