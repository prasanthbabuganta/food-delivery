# Food Delivery Platform

A comprehensive food delivery platform similar to Swiggy, built with modern microservices architecture.

## 🏗️ Architecture Overview

### Technology Stack

#### Backend
- **Framework**: Spring Boot 3.x with Java 17+
- **Microservices**: Spring Cloud (Eureka, Gateway, Config Server)
- **Databases**: PostgreSQL (primary), Redis (caching), MongoDB (analytics)
- **Message Queue**: RabbitMQ for order processing
- **Real-time**: WebSocket for live tracking
- **Security**: Spring Security with JWT
- **Payment**: Razorpay/Stripe integration
- **Storage**: AWS S3/MinIO for images

#### Mobile Application
- **Framework**: React Native
- **State Management**: Redux Toolkit
- **Navigation**: React Navigation 6
- **Real-time**: Socket.io client

#### Admin Dashboard
- **Framework**: React 18
- **UI Library**: Material-UI
- **State Management**: Redux Toolkit
- **Charts**: Recharts/Chart.js

#### DevOps
- **Containerization**: Docker
- **Orchestration**: Kubernetes
- **CI/CD**: GitHub Actions
- **Monitoring**: ELK Stack
- **Cloud**: AWS/GCP

## 📁 Project Structure

```
food-delivery/
├── backend/
│   ├── api-gateway/          # Spring Cloud Gateway
│   ├── eureka-server/        # Service Discovery
│   ├── config-server/        # Centralized Configuration
│   ├── user-service/         # User Authentication & Management
│   ├── restaurant-service/   # Restaurant & Menu Management
│   ├── order-service/        # Order Processing
│   ├── payment-service/      # Payment Processing
│   ├── delivery-service/     # Delivery Management
│   ├── notification-service/ # Notifications (Push, SMS, Email)
│   ├── search-service/       # Search & Discovery
│   ├── analytics-service/    # Analytics & Reporting
│   └── common/              # Shared libraries and DTOs
├── mobile/
│   ├── customer-app/        # Customer Mobile App
│   └── delivery-partner-app/ # Delivery Partner App
├── admin-dashboard/         # Admin Web Dashboard
├── docker/                  # Docker configurations
└── docs/                    # Documentation

```

## 🚀 Services Overview

### 1. User Service
- User registration and authentication (JWT + OAuth2)
- Profile management with multiple addresses
- Phone/Email verification with OTP
- Role-based access control (CUSTOMER, DELIVERY_PARTNER, RESTAURANT_OWNER, ADMIN)

### 2. Restaurant Service
- Restaurant onboarding and management
- Menu management with customizations
- Operating hours and availability
- Restaurant search with filters
- Bulk menu upload support

### 3. Order Service
- Cart management with Redis
- Order placement and validation
- Order status workflow
- Real-time order tracking
- Promo code application
- Scheduled orders

### 4. Payment Service
- Multiple payment methods (Card, UPI, Wallet, COD)
- Payment gateway integration (Razorpay/Stripe)
- Wallet management
- Transaction history
- Refund processing

### 5. Delivery Service
- Delivery partner assignment algorithm
- Real-time location tracking
- Route optimization
- Earnings and incentive calculation
- Proof of delivery (OTP/Photo)

### 6. Notification Service
- Push notifications (FCM)
- SMS notifications (Twilio)
- Email notifications (SendGrid)
- In-app notifications

### 7. Search Service
- Elasticsearch integration
- Autocomplete suggestions
- Trending searches
- Personalized recommendations

### 8. Analytics Service
- Order analytics
- Revenue tracking
- Performance metrics
- Customer behavior tracking

## 🎯 Key Features

### Customer App
- Phone/Social login
- Location-based restaurant discovery
- Advanced search and filters
- Real-time order tracking
- Multiple payment options
- Order history and reordering
- Ratings and reviews

### Delivery Partner App
- Earnings dashboard
- Order acceptance/rejection
- Navigation to pickup/delivery
- Earnings and incentive tracking
- Performance metrics

### Admin Dashboard
- Real-time analytics
- Restaurant management
- Order monitoring
- User management
- Marketing tools
- Financial reports

## 🔐 Security Features

- JWT authentication with refresh tokens
- API rate limiting
- Input validation and sanitization
- SQL injection prevention
- XSS protection
- CORS configuration
- Data encryption
- PCI DSS compliance for payments

## 🚀 Getting Started

### Prerequisites
- Java 17+
- Node.js 18+
- Docker & Docker Compose
- PostgreSQL 14+
- Redis
- MongoDB

### Backend Setup

1. Start infrastructure services:
```bash
cd docker
docker-compose up -d postgres redis mongodb rabbitmq
```

2. Start Eureka Server:
```bash
cd backend/eureka-server
./mvnw spring-boot:run
```

3. Start Config Server:
```bash
cd backend/config-server
./mvnw spring-boot:run
```

4. Start API Gateway:
```bash
cd backend/api-gateway
./mvnw spring-boot:run
```

5. Start microservices:
```bash
# Each service can be started similarly
cd backend/user-service
./mvnw spring-boot:run
```

### Mobile App Setup

```bash
cd mobile/customer-app
npm install
# For iOS
npx pod-install
npx react-native run-ios

# For Android
npx react-native run-android
```

### Admin Dashboard Setup

```bash
cd admin-dashboard
npm install
npm start
```

## 📊 API Documentation

API documentation is available at:
- Swagger UI: `http://localhost:8080/swagger-ui.html`
- API Docs: `http://localhost:8080/v3/api-docs`

## 🧪 Testing

### Backend Tests
```bash
cd backend/[service-name]
./mvnw test
```

### Mobile Tests
```bash
cd mobile/customer-app
npm test
```

### Admin Dashboard Tests
```bash
cd admin-dashboard
npm test
```

## 📈 Performance Metrics

Target metrics:
- Order completion rate: > 95%
- App crash rate: < 1%
- API response time: < 200ms (95th percentile)
- Customer retention: > 60%
- Delivery accuracy: Within 5 minutes

## 🔄 Development Phases

- ✅ Phase 1: Core Backend (Weeks 1-3)
- ✅ Phase 2: Mobile App Foundation (Weeks 4-5)
- ✅ Phase 3: Order & Payment (Weeks 6-7)
- ✅ Phase 4: Admin Dashboard (Weeks 8-9)
- ✅ Phase 5: Advanced Features (Weeks 10-11)
- ✅ Phase 6: Testing & Deployment (Week 12)

## 📝 License

MIT License

## 👥 Contributing

Please read CONTRIBUTING.md for details on our code of conduct and the process for submitting pull requests.

## 📧 Support

For support, email support@fooddelivery.com or join our Slack channel.

---

**Note**: This is a comprehensive production-ready food delivery platform. Ensure all environment variables and secrets are properly configured before deployment.
