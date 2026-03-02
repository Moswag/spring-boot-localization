# Spring Boot Internationalization (i18n) Demo

A comprehensive Spring Boot application demonstrating multi-language support with automatic locale detection and message translation.

## 🌍 Overview

This project showcases how to implement internationalization (i18n) in Spring Boot applications, supporting multiple languages and automatic locale resolution from HTTP headers. The application provides REST API endpoints that return localized messages based on the client's preferred language.

## 🚀 Features

- **Multi-language Support**: English and French
- **Custom Locale Resolution**: Supports custom `locale` header and query parameters
- **RESTful API**: Clean REST endpoints with string responses
- **Automatic Fallback**: Graceful handling when messages are not found
- **Layered Architecture**: Separation of concerns with Controller, Service, and Utility layers
- **Production Ready**: Proper error handling and configuration

## 📁 Project Structure

```
springboot-translation/
├── src/main/java/zw/co/cytex/springboottranslation/
│   ├── SpringbootTranslationApplication.java    # Main application entry point
│   ├── config/
│   │   ├── WebConfig.java                       # Main web configuration
│   │   ├── CustomHeaderLocaleResolver.java      # Custom locale resolver implementation
│   │   └── MessageSourceConfig.java             # Message source configuration
│   ├── controller/
│   │   ├── TestController.java                  # REST API endpoints
│   │   └── TestService.java                     # Business logic service
│   └── util/
│       └── MessageUtil.java                     # Message resolution utility
├── src/main/resources/
│   ├── application.properties                   # Application configuration
│   ├── messages_en.properties                   # English messages
│   └── messages_fr.properties                   # French messages
├── test-locale.sh                              # Comprehensive test script
└── README.md                                   # This file
```

## 🛠️ How It Works

### Architecture Overview

The application follows a layered architecture:

1. **Controller Layer** (`TestController`): Handles HTTP requests and responses
2. **Service Layer** (`TestService`): Contains business logic for message processing
3. **Utility Layer** (`MessageUtil`): Wraps Spring's MessageSource for easier use
4. **Configuration Layer**: Manages locale resolution and message source configuration

### Locale Resolution Process

The application uses a custom `CustomHeaderLocaleResolver` that determines the user's preferred language through:

1. **Custom `locale` Header**: `curl -H "locale: fr" ...`
2. **Query Parameter**: `?lang=fr` (via LocaleChangeInterceptor)
3. **Default Fallback**: English (`en`) if no preference is specified

**Note**: The current implementation primarily focuses on the custom `locale` header for locale resolution.

### Locale Matching Algorithm

```
Request: "fr" → Match: French
Request: "en" → Match: English
Request: "en-GB" → Match: English (language fallback)
Request: "en-US" → Match: English (language fallback)
Request: "de" → Match: English (default fallback)
```

### Message Resolution

Messages are stored in property files:
- `messages_en.properties` - English messages
- `messages_fr.properties` - French messages

The `MessageSource` automatically selects the appropriate file based on the resolved locale.

### Implementation Details

#### Request Flow
1. **HTTP Request** arrives at `TestController`
2. **Locale Resolution** happens via `CustomHeaderLocaleResolver` (registered in `WebConfig`)
3. **Service Layer** (`TestService`) calls `MessageUtil` to get localized messages
4. **MessageUtil** wraps Spring's `MessageSource` to retrieve messages from property files
5. **Response** is returned as a plain string with the localized message

#### Key Components
- **CustomHeaderLocaleResolver**: Checks `locale` header and falls back to English
- **MessageUtil**: Simplifies MessageSource usage with current locale from `LocaleContextHolder`
- **TestService**: Business logic layer that coordinates message retrieval
- **TestController**: REST endpoints that handle HTTP requests and responses

## 📋 Prerequisites

- **Java 17+** (Application uses Java 17 language features)
- **Maven 3.6+** (For building and running the application)
- **curl** or similar tool (For testing API endpoints)

## 🏃‍♂️ Running the Application

### 1. Clone and Navigate
```bash
cd /path/to/springboot-translation
```

### 2. Compile the Project
```bash
./mvnw clean compile
```

### 3. Start the Application
```bash
./mvnw spring-boot:run
```

The application will start on **http://localhost:8082**

### 4. Verify It's Running
```bash
curl http://localhost:8082/api/test/welcome?name=Test
```

## 🧪 Testing the Application

### Manual Testing

#### Test English (Default)
```bash
curl "http://localhost:8082/api/test/welcome?name=John"
```
**Expected Response:**
```
Welcome, John!
```

#### Test French via Custom Locale Header
```bash
curl -H "locale: fr" "http://localhost:8082/api/test/welcome?name=Jean"
```
**Expected Response:**
```
Bienvenue, Jean!
```

#### Test Product Creation (English)
```bash
curl -X POST "http://localhost:8082/api/test"
```
**Expected Response:**
```
Product added successfully
```

#### Test Product Creation in French
```bash
curl -X POST -H "locale: fr" "http://localhost:8082/api/test"
```
**Expected Response:**
```
Produit ajouté avec succès
```

### Automated Testing

Run the comprehensive test suite:
```bash
chmod +x test-locale.sh
./test-locale.sh
```

This script tests all supported locales and endpoints automatically.

## 📚 API Endpoints

### Test Welcome Message
- **URL**: `GET /api/test/welcome?name={name}`
- **Description**: Returns a personalized welcome message
- **Parameters**: `name` (required)
- **Headers**: `locale` for language preference
- **Example**: `curl -H "locale: fr" "http://localhost:8082/api/test/welcome?name=Jean"`

### Test Product Creation
- **URL**: `POST /api/test`
- **Description**: Simulates product creation with success message
- **Headers**: `locale` for language preference
- **Example**: `curl -X POST -H "locale: fr" "http://localhost:8082/api/test"`

## 🌐 Supported Locales

| Language | Code | Sample Message |
|----------|------|----------------|
| English (Default) | `en` | "Welcome, John!" |
| French | `fr` | "Bienvenue, Jean!" |

## 📝 Message Keys

Current message keys in the system:

| Key | English | French |
|-----|---------|--------|
| `welcome.message` | "Welcome, {0}!" | "Bienvenue, {0}!" |
| `product.added.success` | "Product added successfully" | "Produit ajouté avec succès" |
| `error.not.found` | "Resource not found" | "Ressource non trouvée" |

## ⚙️ Configuration

### Application Properties
```properties
spring.application.name=springboot-translation
spring.messages.basename=messages
spring.messages.encoding=UTF-8
server.port=8082
```

### Adding New Languages

1. **Create Message File**: Add `messages_{locale}.properties`
   ```bash
   # Example: messages_es.properties
   welcome.message=¡Bienvenido, {0}!
   product.added.success=Producto agregado exitosamente
   error.not.found=Recurso no encontrado
   ```

2. **Update CustomHeaderLocaleResolver**: Add the new locale to supported locales in `CustomHeaderLocaleResolver.java`
   ```java
   private static final List<Locale> SUPPORTED_LOCALES = Arrays.asList(
       Locale.ENGLISH,
       Locale.FRENCH,
       new Locale("es") // Add Spanish
   );
   ```

3. **Restart Application**: The new language will be automatically available

### Adding New Message Keys

1. **Update Property Files**: Add the same key to all language files
2. **Use in Code**: Reference the key in your controllers
   ```java
   String message = messageSource.getMessage("your.new.key", null, LocaleContextHolder.getLocale());
   ```

## 🔧 Troubleshooting

### Common Issues

#### Locale Not Changing
- **Check Headers**: Ensure you're sending the correct `locale` header format
- **Verify Locale Support**: Supported locales are `en` (English) and `fr` (French)
- **Test the Header**: Try `curl -H "locale: fr" "http://localhost:8082/api/test/welcome?name=Test"`

#### Message Not Found Errors
- **Check Property Files**: Ensure message keys exist in both `messages_en.properties` and `messages_fr.properties`
- **Verify Compilation**: Run `./mvnw clean compile` to refresh message files
- **Check Encoding**: Ensure property files are saved with UTF-8 encoding (especially important for French accented characters like é, à, è)

#### Port Already in Use
```bash
# Change port in application.properties
server.port=8083
```

#### Application Won't Start
- **Check Java Version**: Ensure Java 17+ is installed
- **Verify Maven**: Ensure Maven is properly installed
- **Check Dependencies**: Run `./mvnw dependency:resolve`

### Debug Commands

```bash
# Check if application is running
curl -s http://localhost:8082/api/test/welcome?name=DebugTest

# Test French locale
curl -s -H "locale: fr" "http://localhost:8082/api/test/welcome?name=TestFR"

# Test with verbose curl output
curl -v -H "locale: fr" "http://localhost:8082/api/test/welcome?name=VerboseTest"
```

## 🎯 Next Steps

### Potential Enhancements
- Add database-driven message management
- Implement message caching for better performance
- Add support for message formatting with dates/numbers
- Create admin interface for message management
- Add support for pluralization rules
- Implement message versioning

### Production Considerations
- Configure proper logging levels
- Add monitoring and metrics
- Implement message validation
- Add security headers
- Configure CORS for cross-origin requests
- Add API documentation with OpenAPI/Swagger

## 📄 License

This project is for demonstration purposes. Feel free to use and modify as needed.

---

**Happy Internationalizing! 🌍** For questions or issues, check the troubleshooting section or examine the debug endpoint output.
