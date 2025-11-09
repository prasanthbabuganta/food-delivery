# System Architecture

## Overview
The Food Delivery Platform is built using microservices architecture with Spring Boot for backend services, React Native for mobile applications, and React for the admin dashboard.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                         Clients                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌───────────────────────┐ │
│  │  Customer    │  │  Delivery    │  │  Admin Dashboard      │ │
│  │  Mobile App  │  │  Partner App │  │  (React Web)          │ │
│  └──────────────┘  └──────────────┘  └───────────────────────┘ │
└────────────┬──────────────┬──────────────────┬──────────────────┘
             │              │                  │
             └──────────────┼──────────────────┘
                            │
                    ┌───────▼────────┐
                    │  API Gateway   │ (Port 8080)
                    │  Rate Limiting │
                    │  Load Balancer │
                    └───────┬────────┘
                            │
            ┌───────────────┼───────────────┐
            │               │               │
    ┌───────▼───────┐   ┌──▼──────┐   ┌───▼────────┐
    │ Service       │   │ Config  │   │  Eureka    │
    │ Discovery     │◄──┤ Server  │   │  Server    │
    │ (Eureka)      │   │         │   │            │
    └───────────────┘   └─────────┘   └────────────┘
                            │
            ┌───────────────┼───────────────┐
            │               │               │
    ┌───────▼────┐  ┌──────▼─────┐  ┌─────▼──────┐
    │   User     │  │Restaurant  │  │   Order    │
    │  Service   │  │  Service   │  │  Service   │
    │ (Port 8081)│  │(Port 8082) │  │(Port 8083) │
    └───────┬────┘  └──────┬─────┘  └─────┬──────┘
            │              │               │
    ┌───────▼────┐  ┌──────▼─────┐  ┌─────▼──────┐
    │  Payment   │  │ Delivery   │  │Notification│
    │  Service   │  │  Service   │  │  Service   │
    │(Port 8084) │  │(Port 8085) │  │(Port 8086) │
    └───────┬────┘  └──────┬─────┘  └─────┬──────┘
            │              │               │
    ┌───────▼────┐  ┌──────▼─────┐        │
    │  Search    │  │ Analytics  │        │
    │  Service   │  │  Service   │        │
    │(Port 8087) │  │(Port 8088) │        │
    └────────────┘  └────────────┘        │
                                          │
        ┌──────────────────────────────────┘
        │
┌───────▼───────────────────────────────────────────┐
│              Infrastructure Layer                  │
│  ┌──────────┐ ┌────────┐ ┌─────────┐ ┌─────────┐│
│  │PostgreSQL│ │ Redis  │ │ MongoDB │ │RabbitMQ ││
│  └──────────┘ └────────┘ └─────────┘ └─────────┘│
│  ┌──────────────┐  ┌─────────────────────────┐  │
│  │Elasticsearch │  │  AWS S3 / MinIO         │  │
│  └──────────────┘  └─────────────────────────┘  │
└───────────────────────────────────────────────────┘
```

## Service Descriptions

### 1. Eureka Server (Port 8761)
- Service discovery and registration
- Health monitoring of all microservices
- Load balancing support

### 2. Config Server (Port 8888)
- Centralized configuration management
- Environment-specific configurations
- Dynamic configuration updates

### 3. API Gateway (Port 8080)
- Single entry point for all client requests
- Request routing to appropriate microservices
- Rate limiting and throttling
- Authentication and authorization
- Circuit breaker implementation

### 4. User Service (Port 8081)
**Database**: PostgreSQL (fooddelivery_users)

**Responsibilities**:
- User registration and authentication
- JWT token generation and validation
- OAuth2 social login (Google, Facebook)
- Phone/Email OTP verification
- User profile management
- Address management
- Role-based access control

**Key Endpoints**:
- POST /api/auth/signup - Register new user
- POST /api/auth/login - User login
- POST /api/auth/refresh - Refresh access token
- GET /api/users/profile - Get user profile
- PUT /api/users/profile - Update profile
- POST /api/users/addresses - Add address
- GET /api/users/addresses - Get all addresses

### 5. Restaurant Service (Port 8082)
**Database**: PostgreSQL (fooddelivery_restaurants)

**Responsibilities**:
- Restaurant onboarding and management
- Menu management (items, categories, customizations)
- Restaurant search and filtering
- Operating hours management
- Restaurant ratings and reviews
- Cuisine management

**Key Endpoints**:
- POST /api/restaurants - Create restaurant
- GET /api/restaurants - List restaurants
- GET /api/restaurants/{id} - Get restaurant details
- POST /api/restaurants/{id}/menu - Add menu item
- GET /api/restaurants/{id}/menu - Get menu
- PUT /api/restaurants/{id}/menu/{itemId} - Update menu item

### 6. Order Service (Port 8083)
**Database**: PostgreSQL (fooddelivery_orders)
**Cache**: Redis
**Message Queue**: RabbitMQ

**Responsibilities**:
- Cart management
- Order placement and validation
- Order status tracking
- Order history
- Scheduled orders
- Promo code application

**Key Endpoints**:
- POST /api/cart/add - Add item to cart
- GET /api/cart - Get cart
- POST /api/orders - Place order
- GET /api/orders - Get order history
- GET /api/orders/{id} - Get order details
- PUT /api/orders/{id}/status - Update order status

### 7. Payment Service (Port 8084)
**Database**: PostgreSQL (fooddelivery_payments)

**Responsibilities**:
- Payment processing
- Payment gateway integration (Razorpay/Stripe)
- Wallet management
- Transaction history
- Refund processing
- Payment method management

**Key Endpoints**:
- POST /api/payments/process - Process payment
- POST /api/wallet/add-money - Add money to wallet
- GET /api/wallet/balance - Get wallet balance
- GET /api/payments/history - Get transaction history
- POST /api/payments/refund - Process refund

### 8. Delivery Service (Port 8085)
**Database**: PostgreSQL (fooddelivery_delivery)

**Responsibilities**:
- Delivery partner management
- Order assignment to delivery partners
- Real-time location tracking
- Delivery route optimization
- Earnings calculation
- Delivery proof (OTP/Photo)

**Key Endpoints**:
- POST /api/delivery/assign - Assign delivery partner
- PUT /api/delivery/{id}/accept - Accept delivery
- PUT /api/delivery/{id}/location - Update location
- POST /api/delivery/{id}/complete - Complete delivery
- GET /api/delivery/earnings - Get earnings

### 9. Notification Service (Port 8086)
**Database**: PostgreSQL (fooddelivery_notifications)

**Responsibilities**:
- Push notifications (FCM)
- SMS notifications (Twilio)
- Email notifications (SendGrid)
- In-app notifications
- Notification preferences

**Key Endpoints**:
- POST /api/notifications/send - Send notification
- GET /api/notifications - Get user notifications
- PUT /api/notifications/{id}/read - Mark as read
- POST /api/notifications/preferences - Update preferences

### 10. Search Service (Port 8087)
**Database**: Elasticsearch

**Responsibilities**:
- Restaurant search
- Dish search
- Autocomplete suggestions
- Trending searches
- Search analytics

**Key Endpoints**:
- GET /api/search/restaurants - Search restaurants
- GET /api/search/dishes - Search dishes
- GET /api/search/autocomplete - Autocomplete
- GET /api/search/trending - Trending searches

### 11. Analytics Service (Port 8088)
**Database**: MongoDB

**Responsibilities**:
- Order analytics
- Revenue tracking
- User behavior analytics
- Restaurant performance metrics
- Delivery analytics

**Key Endpoints**:
- GET /api/analytics/orders - Order analytics
- GET /api/analytics/revenue - Revenue analytics
- GET /api/analytics/users - User analytics
- GET /api/analytics/restaurants - Restaurant analytics

## Data Flow

### Order Placement Flow
1. Customer adds items to cart (Order Service + Redis)
2. Customer proceeds to checkout
3. Payment is processed (Payment Service)
4. Order is placed (Order Service → RabbitMQ)
5. Restaurant receives order notification (Notification Service)
6. Restaurant confirms order
7. Delivery partner is assigned (Delivery Service)
8. Real-time tracking begins (WebSocket)
9. Order is delivered
10. Analytics updated (Analytics Service)

## Security

### Authentication Flow
1. User logs in with credentials
2. User Service validates and generates JWT + Refresh Token
3. JWT stored in client (mobile/web)
4. All API requests include JWT in Authorization header
5. API Gateway validates JWT
6. Request forwarded to appropriate microservice

### Security Features
- JWT-based authentication
- Refresh token rotation
- API rate limiting
- Input validation and sanitization
- SQL injection prevention
- XSS protection
- CORS configuration
- Data encryption (at rest and in transit)

## Scaling Strategy

### Horizontal Scaling
- Each microservice can be scaled independently
- Load balancing via Eureka and API Gateway
- Database read replicas for high read operations

### Caching Strategy
- Redis for session management
- Redis for frequently accessed data (menu items, restaurant details)
- Application-level caching with TTL

### Message Queue
- RabbitMQ for asynchronous order processing
- Decouples services
- Ensures reliable message delivery
- Retry mechanism for failed operations

## Monitoring and Logging

### Health Checks
- Spring Boot Actuator endpoints
- Eureka health monitoring
- Custom health indicators

### Logging
- Centralized logging with ELK stack
- Log correlation with trace IDs
- Structured logging (JSON format)

### Metrics
- Prometheus for metrics collection
- Grafana for visualization
- Custom business metrics

## Deployment

### Containerization
- Docker for each microservice
- Docker Compose for local development
- Kubernetes for production

### CI/CD
- GitHub Actions for automated builds
- Automated testing
- Blue-green deployment
- Rollback capability

## Technology Stack Summary

| Component | Technology |
|-----------|------------|
| Backend Framework | Spring Boot 3.x |
| Service Discovery | Netflix Eureka |
| API Gateway | Spring Cloud Gateway |
| Configuration | Spring Cloud Config |
| Database | PostgreSQL |
| Cache | Redis |
| Analytics DB | MongoDB |
| Search | Elasticsearch |
| Message Queue | RabbitMQ |
| Authentication | JWT + OAuth2 |
| Mobile App | React Native |
| Admin Dashboard | React 18 |
| Containerization | Docker |
| Orchestration | Kubernetes |
| Monitoring | Prometheus + Grafana |
| Logging | ELK Stack |

## Best Practices

1. **Microservices Communication**: Use REST APIs for synchronous communication, RabbitMQ for asynchronous
2. **Database**: Each service has its own database (database per service pattern)
3. **Configuration**: Externalized configuration via Config Server
4. **Resilience**: Circuit breaker pattern, retry logic, timeouts
5. **Testing**: Unit tests, integration tests, contract tests
6. **Documentation**: OpenAPI/Swagger for all APIs
7. **Code Quality**: SonarQube for code analysis
8. **Security**: Regular security audits, dependency updates
