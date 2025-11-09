# API Documentation

## Base URL
```
http://localhost:8080/api
```

All requests go through the API Gateway which routes to appropriate microservices.

## Authentication

### Register User
```
POST /auth/signup
```

**Request Body:**
```json
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john@example.com",
  "password": "Password@123",
  "phoneNumber": "9876543210",
  "role": "CUSTOMER",
  "referralCode": "REF123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "accessToken": "eyJhbGciOiJIUzI1NiIs...",
    "refreshToken": "eyJhbGciOiJIUzI1NiIs...",
    "tokenType": "Bearer",
    "user": {
      "id": 1,
      "email": "john@example.com",
      "firstName": "John",
      "lastName": "Doe",
      "role": "CUSTOMER",
      "emailVerified": false,
      "phoneVerified": false
    }
  }
}
```

### Login
```
POST /auth/login
```

**Request Body:**
```json
{
  "emailOrPhone": "john@example.com",
  "password": "Password@123"
}
```

**Response:** Same as signup

### Refresh Token
```
POST /auth/refresh
```

**Request Body:**
```json
{
  "refreshToken": "eyJhbGciOiJIUzI1NiIs..."
}
```

### Verify OTP
```
POST /auth/verify-otp
```

**Request Body:**
```json
{
  "token": "123456",
  "type": "PHONE_VERIFICATION"
}
```

---

## User Management

### Get User Profile
```
GET /users/profile
```

**Headers:**
```
Authorization: Bearer <access_token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "email": "john@example.com",
    "phoneNumber": "9876543210",
    "firstName": "John",
    "lastName": "Doe",
    "profileImageUrl": "https://...",
    "role": "CUSTOMER",
    "emailVerified": true,
    "phoneVerified": true,
    "addresses": []
  }
}
```

### Update Profile
```
PUT /users/profile
```

**Request Body:**
```json
{
  "firstName": "John",
  "lastName": "Doe Updated",
  "profileImageUrl": "https://..."
}
```

### Add Address
```
POST /users/addresses
```

**Request Body:**
```json
{
  "label": "Home",
  "addressLine1": "123 Main St",
  "addressLine2": "Apt 4B",
  "city": "Mumbai",
  "state": "Maharashtra",
  "postalCode": "400001",
  "country": "India",
  "latitude": 19.0760,
  "longitude": 72.8777,
  "isDefault": true,
  "deliveryInstructions": "Ring bell twice"
}
```

---

## Restaurant Management

### List Restaurants
```
GET /restaurants?city=Mumbai&cuisine=Italian&page=0&size=20&sort=rating,desc
```

**Query Parameters:**
- `city` (optional): Filter by city
- `cuisine` (optional): Filter by cuisine type
- `minRating` (optional): Minimum rating
- `maxDeliveryTime` (optional): Maximum delivery time in minutes
- `page` (default: 0): Page number
- `size` (default: 20): Page size
- `sort` (default: rating,desc): Sort field and direction

**Response:**
```json
{
  "success": true,
  "data": {
    "content": [
      {
        "id": 1,
        "name": "Pizza Palace",
        "description": "Best pizzas in town",
        "imageUrl": "https://...",
        "rating": 4.5,
        "totalRatings": 1250,
        "cuisines": ["Italian", "Fast Food"],
        "deliveryTime": "30-40 mins",
        "deliveryFee": 50,
        "minimumOrder": 200,
        "isOpen": true,
        "distance": 2.5
      }
    ],
    "totalElements": 45,
    "totalPages": 3,
    "number": 0
  }
}
```

### Get Restaurant Details
```
GET /restaurants/{id}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "name": "Pizza Palace",
    "description": "Best pizzas in town",
    "imageUrl": "https://...",
    "rating": 4.5,
    "totalRatings": 1250,
    "cuisines": ["Italian"],
    "address": {
      "addressLine1": "456 Food St",
      "city": "Mumbai",
      "state": "Maharashtra"
    },
    "operatingHours": {
      "monday": { "open": "09:00", "close": "23:00" },
      "tuesday": { "open": "09:00", "close": "23:00" }
    },
    "isOpen": true,
    "menu": []
  }
}
```

### Get Restaurant Menu
```
GET /restaurants/{id}/menu
```

**Response:**
```json
{
  "success": true,
  "data": {
    "categories": [
      {
        "id": 1,
        "name": "Pizzas",
        "items": [
          {
            "id": 101,
            "name": "Margherita Pizza",
            "description": "Classic pizza with cheese and tomato",
            "imageUrl": "https://...",
            "price": 299,
            "isVeg": true,
            "isAvailable": true,
            "customizations": [
              {
                "name": "Size",
                "required": true,
                "options": [
                  { "name": "Small", "price": 0 },
                  { "name": "Medium", "price": 100 },
                  { "name": "Large", "price": 200 }
                ]
              }
            ]
          }
        ]
      }
    ]
  }
}
```

---

## Order Management

### Add to Cart
```
POST /cart/add
```

**Request Body:**
```json
{
  "restaurantId": 1,
  "itemId": 101,
  "quantity": 2,
  "customizations": [
    {
      "groupId": 1,
      "optionId": 2
    }
  ],
  "specialInstructions": "Extra cheese"
}
```

### Get Cart
```
GET /cart
```

**Response:**
```json
{
  "success": true,
  "data": {
    "restaurantId": 1,
    "restaurantName": "Pizza Palace",
    "items": [
      {
        "itemId": 101,
        "name": "Margherita Pizza",
        "quantity": 2,
        "price": 299,
        "customizations": [],
        "totalPrice": 598
      }
    ],
    "subtotal": 598,
    "deliveryFee": 50,
    "taxes": 59.8,
    "total": 707.8
  }
}
```

### Place Order
```
POST /orders
```

**Request Body:**
```json
{
  "addressId": 1,
  "paymentMethod": "CARD",
  "deliveryInstructions": "Leave at door",
  "promoCode": "SAVE20",
  "scheduledFor": null,
  "tipAmount": 20
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "orderId": "ORD123456",
    "status": "PLACED",
    "estimatedDeliveryTime": "2024-01-15T14:30:00",
    "total": 707.8,
    "paymentId": "PAY123"
  }
}
```

### Get Order Details
```
GET /orders/{orderId}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "ORD123456",
    "status": "PREPARING",
    "restaurant": {
      "id": 1,
      "name": "Pizza Palace"
    },
    "items": [],
    "deliveryAddress": {},
    "payment": {
      "method": "CARD",
      "status": "SUCCESS",
      "amount": 707.8
    },
    "delivery": {
      "partnerId": 501,
      "partnerName": "Raj Kumar",
      "partnerPhone": "9876543210",
      "currentLocation": {
        "latitude": 19.0760,
        "longitude": 72.8777
      }
    },
    "timeline": [
      { "status": "PLACED", "timestamp": "2024-01-15T13:00:00" },
      { "status": "CONFIRMED", "timestamp": "2024-01-15T13:02:00" },
      { "status": "PREPARING", "timestamp": "2024-01-15T13:10:00" }
    ]
  }
}
```

### Track Order (WebSocket)
```
WS /orders/{orderId}/track
```

Receives real-time updates:
```json
{
  "orderId": "ORD123456",
  "status": "PICKED_UP",
  "deliveryPartnerLocation": {
    "latitude": 19.0760,
    "longitude": 72.8777
  },
  "estimatedDeliveryTime": "2024-01-15T14:25:00"
}
```

---

## Payment Management

### Process Payment
```
POST /payments/process
```

**Request Body:**
```json
{
  "orderId": "ORD123456",
  "amount": 707.8,
  "method": "CARD",
  "paymentDetails": {
    "cardNumber": "4111111111111111",
    "expiryMonth": "12",
    "expiryYear": "2025",
    "cvv": "123"
  }
}
```

### Add Money to Wallet
```
POST /wallet/add-money
```

**Request Body:**
```json
{
  "amount": 1000,
  "method": "UPI",
  "upiId": "user@upi"
}
```

### Get Wallet Balance
```
GET /wallet/balance
```

**Response:**
```json
{
  "success": true,
  "data": {
    "balance": 1500.50,
    "currency": "INR"
  }
}
```

---

## Delivery Partner APIs

### Update Availability
```
PUT /delivery/availability
```

**Request Body:**
```json
{
  "available": true
}
```

### Accept Delivery
```
POST /delivery/{deliveryId}/accept
```

### Update Location
```
PUT /delivery/{deliveryId}/location
```

**Request Body:**
```json
{
  "latitude": 19.0760,
  "longitude": 72.8777
}
```

### Complete Delivery
```
POST /delivery/{deliveryId}/complete
```

**Request Body:**
```json
{
  "otp": "1234",
  "proofImageUrl": "https://..."
}
```

### Get Earnings
```
GET /delivery/earnings?from=2024-01-01&to=2024-01-31
```

---

## Search & Discovery

### Search Restaurants
```
GET /search/restaurants?q=pizza&location=19.0760,72.8777&radius=5
```

### Search Dishes
```
GET /search/dishes?q=biryani
```

### Autocomplete
```
GET /search/autocomplete?q=piz
```

**Response:**
```json
{
  "success": true,
  "data": {
    "suggestions": [
      "Pizza",
      "Pizza Hut",
      "Pizza Palace",
      "Pizzeria"
    ]
  }
}
```

---

## Notifications

### Get Notifications
```
GET /notifications?page=0&size=20
```

### Mark as Read
```
PUT /notifications/{id}/read
```

### Update Preferences
```
POST /notifications/preferences
```

**Request Body:**
```json
{
  "emailNotifications": true,
  "smsNotifications": false,
  "pushNotifications": true,
  "orderUpdates": true,
  "promotions": false
}
```

---

## Admin APIs

### Dashboard Analytics
```
GET /analytics/dashboard?from=2024-01-01&to=2024-01-31
```

**Response:**
```json
{
  "success": true,
  "data": {
    "totalOrders": 15420,
    "totalRevenue": 2345000,
    "activeUsers": 8500,
    "activeRestaurants": 450,
    "avgOrderValue": 520,
    "ordersByStatus": {
      "DELIVERED": 14200,
      "CANCELLED": 1220
    }
  }
}
```

### Approve Restaurant
```
POST /admin/restaurants/{id}/approve
```

### Manage Users
```
GET /admin/users?role=CUSTOMER&status=ACTIVE&page=0&size=50
```

---

## Error Responses

All errors follow this format:

```json
{
  "success": false,
  "message": "Error description",
  "error": {
    "code": "ERROR_CODE",
    "field": "fieldName",
    "rejectedValue": "value"
  },
  "timestamp": "2024-01-15T13:00:00"
}
```

### Common Error Codes

| Code | Description |
|------|-------------|
| 400 | Bad Request - Invalid input |
| 401 | Unauthorized - Invalid or missing token |
| 403 | Forbidden - Insufficient permissions |
| 404 | Not Found - Resource not found |
| 409 | Conflict - Duplicate resource |
| 429 | Too Many Requests - Rate limit exceeded |
| 500 | Internal Server Error |

---

## Rate Limiting

- Default: 100 requests per minute per IP
- Authenticated: 1000 requests per minute per user
- Headers:
  - `X-RateLimit-Limit`: Request limit
  - `X-RateLimit-Remaining`: Remaining requests
  - `X-RateLimit-Reset`: Reset time

---

## Pagination

All list endpoints support pagination:

**Request:**
```
GET /restaurants?page=0&size=20&sort=name,asc
```

**Response:**
```json
{
  "content": [],
  "totalElements": 100,
  "totalPages": 5,
  "number": 0,
  "size": 20,
  "first": true,
  "last": false
}
```

---

## Testing

Use Postman collection: [Download](./postman_collection.json)

Import into Postman and configure environment variables:
- `baseUrl`: http://localhost:8080/api
- `accessToken`: Your JWT token

---

## Webhooks

### Payment Webhook
```
POST /webhooks/payment
```

Razorpay/Stripe will send payment status updates.

### Order Status Webhook
```
POST /webhooks/order-status
```

For third-party integrations.
