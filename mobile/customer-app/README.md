# Food Delivery Customer App

React Native mobile application for customers to order food.

## Features

- User authentication (Phone OTP, Social Login)
- Location-based restaurant discovery
- Advanced search and filters
- Real-time order tracking
- Multiple payment options
- Order history and reordering
- Ratings and reviews
- Push notifications
- In-app chat with delivery partner

## Setup

### Prerequisites
- Node.js 18+
- React Native CLI
- Android Studio (for Android)
- Xcode (for iOS, macOS only)

### Installation

```bash
npm install

# For iOS
cd ios && pod install && cd ..
```

### Configuration

Create `.env` file:
```
API_BASE_URL=http://localhost:8080
GOOGLE_MAPS_API_KEY=your-google-maps-key
```

### Running

```bash
# Android
npm run android

# iOS
npm run ios
```

## Project Structure

```
src/
├── components/       # Reusable components
├── screens/         # Screen components
├── navigation/      # Navigation configuration
├── redux/          # Redux store and slices
├── services/       # API services
├── utils/          # Utility functions
├── constants/      # Constants and config
├── assets/         # Images, fonts, etc.
└── types/          # TypeScript types
```

## Key Screens

- Authentication (Login, Signup, OTP)
- Home (Restaurant Listing)
- Restaurant Detail
- Cart & Checkout
- Order Tracking
- Profile
- Order History
- Addresses
- Settings

## State Management

Using Redux Toolkit for state management:
- Auth slice
- Cart slice
- Orders slice
- User slice
- Restaurants slice

## API Integration

All API calls go through the API service layer using Axios with interceptors for:
- Request logging
- Authentication headers
- Error handling
- Response transformation

## Push Notifications

Firebase Cloud Messaging (FCM) for:
- Order updates
- Promotional offers
- New restaurant launches

## Real-time Features

Socket.io for:
- Live order tracking
- Delivery partner location updates
- Chat functionality

## Testing

```bash
npm test
```

## Build

```bash
# Android
cd android && ./gradlew assembleRelease

# iOS
cd ios && xcodebuild -workspace FoodDelivery.xcworkspace -scheme FoodDelivery -configuration Release
```
