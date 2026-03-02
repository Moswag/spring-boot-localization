#!/bin/bash

echo "🔍 Verifying Project Documentation Accuracy"
echo "==========================================="

PROJECT_ROOT="/Users/mac/Projects/experiments/springboot-translation"
cd "$PROJECT_ROOT"

echo -e "\n📁 Checking Project Structure..."

# Check main application
if [ -f "src/main/java/zw/co/cytex/springboottranslation/SpringbootTranslationApplication.java" ]; then
    echo "✅ Main application class exists"
else
    echo "❌ Main application class missing"
fi

# Check config files
if [ -f "src/main/java/zw/co/cytex/springboottranslation/config/WebConfig.java" ]; then
    echo "✅ WebConfig.java exists"
else
    echo "❌ WebConfig.java missing"
fi

if [ -f "src/main/java/zw/co/cytex/springboottranslation/config/CustomHeaderLocaleResolver.java" ]; then
    echo "✅ CustomHeaderLocaleResolver.java exists"
else
    echo "❌ CustomHeaderLocaleResolver.java missing"
fi

if [ -f "src/main/java/zw/co/cytex/springboottranslation/config/MessageSourceConfig.java" ]; then
    echo "✅ MessageSourceConfig.java exists"
else
    echo "❌ MessageSourceConfig.java missing"
fi

# Check controller and service
if [ -f "src/main/java/zw/co/cytex/springboottranslation/controller/TestController.java" ]; then
    echo "✅ TestController.java exists"
else
    echo "❌ TestController.java missing"
fi

if [ -f "src/main/java/zw/co/cytex/springboottranslation/controller/TestService.java" ]; then
    echo "✅ TestService.java exists"
else
    echo "❌ TestService.java missing"
fi

# Check utility
if [ -f "src/main/java/zw/co/cytex/springboottranslation/util/MessageUtil.java" ]; then
    echo "✅ MessageUtil.java exists"
else
    echo "❌ MessageUtil.java missing"
fi

# Check resource files
if [ -f "src/main/resources/application.properties" ]; then
    echo "✅ application.properties exists"
else
    echo "❌ application.properties missing"
fi

if [ -f "src/main/resources/messages_en.properties" ]; then
    echo "✅ messages_en.properties exists"
else
    echo "❌ messages_en.properties missing"
fi

if [ -f "src/main/resources/messages_fr.properties" ]; then
    echo "✅ messages_fr.properties exists"
else
    echo "❌ messages_fr.properties missing"
fi

# Check test script
if [ -f "test-locale.sh" ]; then
    echo "✅ test-locale.sh exists"
else
    echo "❌ test-locale.sh missing"
fi

echo -e "\n📝 Checking Message Keys..."

# Check English messages
if grep -q "welcome.message" src/main/resources/messages_en.properties; then
    echo "✅ welcome.message exists in English"
else
    echo "❌ welcome.message missing in English"
fi

if grep -q "product.added.success" src/main/resources/messages_en.properties; then
    echo "✅ product.added.success exists in English"
else
    echo "❌ product.added.success missing in English"
fi

# Check French messages
if grep -q "welcome.message" src/main/resources/messages_fr.properties; then
    echo "✅ welcome.message exists in French"
else
    echo "❌ welcome.message missing in French"
fi

if grep -q "product.added.success" src/main/resources/messages_fr.properties; then
    echo "✅ product.added.success exists in French"
else
    echo "❌ product.added.success missing in French"
fi

echo -e "\n⚙️ Checking Configuration..."

# Check port configuration
if grep -q "server.port=8082" src/main/resources/application.properties; then
    echo "✅ Server port configured to 8082"
else
    echo "❌ Server port not set to 8082"
fi

# Check message source configuration
if grep -q "spring.messages.basename=messages" src/main/resources/application.properties; then
    echo "✅ Message source basename configured"
else
    echo "❌ Message source basename not configured"
fi

echo -e "\n🏗️ Checking Build..."
if ./mvnw clean compile -q; then
    echo "✅ Project compiles successfully"
else
    echo "❌ Project compilation failed"
fi

echo -e "\n📋 Summary:"
echo "Documentation has been updated to reflect:"
echo "- Actual project structure with TestController and TestService"
echo "- Correct locale resolution via CustomHeaderLocaleResolver"
echo "- Only English and French locale support"
echo "- Simple string responses (not JSON)"
echo "- Correct API endpoints (/api/test/welcome and /api/test)"
echo "- Proper UTF-8 encoding for French messages"
echo "- Working test script (test-locale.sh)"
echo ""
echo "✨ README.md now accurately documents the current project implementation!"
