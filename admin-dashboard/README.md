# Food Delivery Admin Dashboard

React-based web application for managing the food delivery platform.

## Features

- Real-time analytics dashboard
- Restaurant management and approval
- Order monitoring and management
- User management
- Delivery partner management
- Marketing tools (promo codes, banners)
- Financial reports
- Content management

## Setup

### Prerequisites
- Node.js 18+
- npm or yarn

### Installation

```bash
npm install
```

### Configuration

Create `.env` file:
```
VITE_API_BASE_URL=http://localhost:8080
```

### Running

```bash
npm run dev
```

Access at: http://localhost:3000

## Project Structure

```
src/
├── components/      # Reusable components
├── pages/          # Page components
├── layouts/        # Layout components
├── redux/          # Redux store and slices
├── services/       # API services
├── utils/          # Utility functions
├── constants/      # Constants
├── types/          # TypeScript types
└── styles/         # Global styles
```

## Key Pages

- Dashboard (Analytics)
- Restaurants (List, Detail, Approval)
- Orders (Live Monitoring, History)
- Users (Customers, Partners, Admins)
- Marketing (Promo Codes, Campaigns)
- Financial (Reports, Payouts)
- Settings

## Tech Stack

- **Framework**: React 18
- **Build Tool**: Vite
- **UI Library**: Material-UI
- **State Management**: Redux Toolkit
- **Charts**: Recharts
- **Forms**: Formik + Yup
- **API Client**: Axios
- **Real-time**: Socket.io

## Build

```bash
npm run build
```

Output in `dist/` directory.

## Deployment

```bash
# Build
npm run build

# Deploy to server
# Copy dist/ contents to web server
```
