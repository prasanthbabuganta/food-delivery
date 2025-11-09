# Development Guide

## Prerequisites

### Required Software
- **Java**: JDK 17 or higher
- **Maven**: 3.8+ or use embedded Maven wrapper (./mvnw)
- **Node.js**: 18.x or higher
- **npm**: 9.x or higher
- **Docker**: 20.x or higher
- **Docker Compose**: 2.x or higher
- **PostgreSQL**: 14+ (if running locally without Docker)
- **Redis**: 7+ (if running locally without Docker)
- **Git**: 2.x or higher

### Optional Tools
- **IntelliJ IDEA** or **Eclipse** for Java development
- **Visual Studio Code** for React Native and React development
- **Postman** or **Insomnia** for API testing
- **DBeaver** or **pgAdmin** for database management

## Environment Setup

### 1. Clone the Repository
```bash
git clone <repository-url>
cd food-delivery
```

### 2. Environment Variables

Create `.env` files in respective directories:

#### Backend Services (.env in backend/)
```bash
# Database
DB_HOST=localhost
DB_PORT=5432
DB_USERNAME=postgres
DB_PASSWORD=postgres

# Redis
REDIS_HOST=localhost
REDIS_PORT=6379

# JWT
JWT_SECRET=your-secret-key-change-in-production
JWT_EXPIRATION=86400000
JWT_REFRESH_EXPIRATION=604800000

# Email
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-app-password

# Payment Gateway
RAZORPAY_KEY_ID=your-razorpay-key
RAZORPAY_KEY_SECRET=your-razorpay-secret

# Twilio SMS
TWILIO_ACCOUNT_SID=your-twilio-sid
TWILIO_AUTH_TOKEN=your-twilio-token
TWILIO_PHONE_NUMBER=your-twilio-number

# AWS S3 (or MinIO)
AWS_ACCESS_KEY_ID=your-access-key
AWS_SECRET_ACCESS_KEY=your-secret-key
AWS_REGION=us-east-1
S3_BUCKET_NAME=fooddelivery-images
```

#### Mobile App (.env in mobile/customer-app/)
```bash
API_BASE_URL=http://localhost:8080
GOOGLE_MAPS_API_KEY=your-google-maps-key
FIREBASE_CONFIG=your-firebase-config
```

## Running the Application

### Option 1: Using Docker Compose (Recommended for Full Stack)

```bash
cd docker
docker-compose up -d
```

This will start:
- PostgreSQL (port 5432)
- Redis (port 6379)
- MongoDB (port 27017)
- RabbitMQ (port 5672, Management UI: 15672)
- Elasticsearch (port 9200)
- All microservices

Access services:
- API Gateway: http://localhost:8080
- Eureka Dashboard: http://localhost:8761
- RabbitMQ Management: http://localhost:15672 (admin/admin)

### Option 2: Running Services Individually

#### 1. Start Infrastructure Services
```bash
# Using Docker
docker-compose up -d postgres redis mongodb rabbitmq
```

#### 2. Start Eureka Server
```bash
cd backend/eureka-server
./mvnw spring-boot:run
```

#### 3. Start Config Server
```bash
cd backend/config-server
./mvnw spring-boot:run
```

#### 4. Start API Gateway
```bash
cd backend/api-gateway
./mvnw spring-boot:run
```

#### 5. Start Microservices
```bash
# User Service
cd backend/user-service
./mvnw spring-boot:run

# Restaurant Service
cd backend/restaurant-service
./mvnw spring-boot:run

# Order Service
cd backend/order-service
./mvnw spring-boot:run

# Payment Service
cd backend/payment-service
./mvnw spring-boot:run

# Delivery Service
cd backend/delivery-service
./mvnw spring-boot:run

# Notification Service
cd backend/notification-service
./mvnw spring-boot:run
```

### Running Mobile App

#### Customer App
```bash
cd mobile/customer-app
npm install

# For iOS
npx pod-install
npx react-native run-ios

# For Android
npx react-native run-android
```

#### Delivery Partner App
```bash
cd mobile/delivery-partner-app
npm install

# For iOS
npx pod-install
npx react-native run-ios

# For Android
npx react-native run-android
```

### Running Admin Dashboard
```bash
cd admin-dashboard
npm install
npm start
```

Access at: http://localhost:3000

## Development Workflow

### Creating a New Microservice

1. **Create Module in Parent POM**
```xml
<module>new-service</module>
```

2. **Create Service Structure**
```bash
mkdir -p backend/new-service/src/main/java/com/fooddelivery/newservice/{entity,dto,repository,service,controller,config}
mkdir -p backend/new-service/src/main/resources
```

3. **Create pom.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<project>
    <parent>
        <groupId>com.fooddelivery</groupId>
        <artifactId>food-delivery-parent</artifactId>
        <version>1.0.0</version>
    </parent>

    <artifactId>new-service</artifactId>
    <name>New Service</name>

    <dependencies>
        <!-- Add dependencies -->
    </dependencies>
</project>
```

4. **Create Application Class**
```java
@SpringBootApplication
@EnableDiscoveryClient
public class NewServiceApplication {
    public static void main(String[] args) {
        SpringApplication.run(NewServiceApplication.class, args);
    }
}
```

5. **Create application.yml**
```yaml
server:
  port: 809X

spring:
  application:
    name: new-service

eureka:
  client:
    service-url:
      defaultZone: http://localhost:8761/eureka/
```

### Adding a New API Endpoint

1. **Create Entity**
```java
@Entity
@Table(name = "entities")
public class MyEntity extends BaseEntity {
    // fields
}
```

2. **Create Repository**
```java
@Repository
public interface MyEntityRepository extends JpaRepository<MyEntity, Long> {
    // custom queries
}
```

3. **Create DTO**
```java
@Data
public class MyEntityDTO {
    // fields
}
```

4. **Create Service**
```java
@Service
public class MyEntityService {
    @Autowired
    private MyEntityRepository repository;

    public MyEntityDTO create(MyEntityDTO dto) {
        // implementation
    }
}
```

5. **Create Controller**
```java
@RestController
@RequestMapping("/api/entities")
public class MyEntityController {
    @Autowired
    private MyEntityService service;

    @PostMapping
    public ResponseEntity<ApiResponse<MyEntityDTO>> create(@RequestBody MyEntityDTO dto) {
        return ResponseEntity.ok(ApiResponse.success(service.create(dto)));
    }
}
```

## Testing

### Unit Tests
```bash
cd backend/user-service
./mvnw test
```

### Integration Tests
```bash
./mvnw verify
```

### Running All Tests
```bash
cd backend
./mvnw clean test
```

### Mobile App Tests
```bash
cd mobile/customer-app
npm test
```

## Database Management

### Creating Migrations
We use Flyway for database migrations:

1. Create migration file in `src/main/resources/db/migration/`
```sql
-- V1__create_users_table.sql
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    -- other fields
);
```

### Accessing Database
```bash
# Connect to PostgreSQL
docker exec -it fooddelivery-postgres psql -U postgres -d fooddelivery_users

# List databases
\l

# Connect to database
\c fooddelivery_users

# List tables
\dt

# View table structure
\d users
```

## API Documentation

Access Swagger UI for each service:
- User Service: http://localhost:8081/swagger-ui.html
- Restaurant Service: http://localhost:8082/swagger-ui.html
- Order Service: http://localhost:8083/swagger-ui.html

## Debugging

### Backend Services
1. Add to application.yml:
```yaml
logging:
  level:
    com.fooddelivery: DEBUG
```

2. In IntelliJ IDEA:
   - Set breakpoints
   - Run in Debug mode
   - Use Remote Debug configuration for Docker containers

### Mobile App
```bash
# React Native Debugger
npm install -g react-devtools
react-devtools

# View logs
# iOS
npx react-native log-ios

# Android
npx react-native log-android
```

## Common Issues and Solutions

### 1. Port Already in Use
```bash
# Find process using port
lsof -i :8080

# Kill process
kill -9 <PID>
```

### 2. Database Connection Issues
- Ensure PostgreSQL is running
- Check database credentials
- Verify database exists

### 3. Eureka Registration Issues
- Ensure Eureka Server is running first
- Check network connectivity
- Verify eureka.client.service-url.defaultZone configuration

### 4. Maven Build Failures
```bash
# Clean and rebuild
./mvnw clean install -DskipTests

# Force update dependencies
./mvnw clean install -U
```

### 5. React Native Build Issues
```bash
# Clean cache
npx react-native start --reset-cache

# Rebuild
cd android && ./gradlew clean
cd ios && pod install
```

## Code Style and Standards

### Java
- Follow Google Java Style Guide
- Use Lombok for boilerplate code
- Document public APIs with Javadoc
- Keep methods focused and small

### JavaScript/React
- Use ESLint and Prettier
- Follow Airbnb React Style Guide
- Use functional components with hooks
- Implement proper error handling

### Git Commit Messages
```
type(scope): subject

body

footer
```

Types: feat, fix, docs, style, refactor, test, chore

Example:
```
feat(user-service): add phone OTP verification

- Implement OTP generation
- Add Twilio integration
- Create verification endpoint

Closes #123
```

## Performance Optimization

### Backend
1. Use database indexing
2. Implement caching with Redis
3. Use pagination for large datasets
4. Optimize database queries
5. Use connection pooling

### Mobile
1. Implement lazy loading
2. Use FlatList for long lists
3. Optimize images
4. Implement caching
5. Use memo and useCallback hooks

## Deployment

### Building for Production

#### Backend
```bash
cd backend
./mvnw clean package -Pprod

# Build Docker images
docker build -t fooddelivery/user-service:latest ./user-service
```

#### Mobile
```bash
# Android
cd android
./gradlew assembleRelease

# iOS
cd ios
xcodebuild -workspace FoodDelivery.xcworkspace -scheme FoodDelivery -configuration Release
```

#### Admin Dashboard
```bash
npm run build
```

## Monitoring

### Actuator Endpoints
- Health: /actuator/health
- Metrics: /actuator/metrics
- Info: /actuator/info

### Logs
```bash
# View logs
docker logs -f <container-name>

# All services
docker-compose logs -f
```

## Resources

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Cloud Documentation](https://spring.io/projects/spring-cloud)
- [React Native Documentation](https://reactnative.dev/)
- [React Documentation](https://react.dev/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Docker Documentation](https://docs.docker.com/)

## Support

For issues and questions:
1. Check existing documentation
2. Search GitHub issues
3. Create new issue with detailed description
4. Contact the development team

## License

MIT License - see LICENSE file for details
