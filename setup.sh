#!/bin/bash

# Food Delivery Platform Setup Script

set -e

echo "🍔 Setting up Food Delivery Platform..."
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check prerequisites
echo "📋 Checking prerequisites..."

# Check Java
if ! command -v java &> /dev/null; then
    echo -e "${RED}❌ Java not found. Please install Java 17 or higher${NC}"
    exit 1
else
    JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}' | cut -d'.' -f1)
    if [ "$JAVA_VERSION" -lt 17 ]; then
        echo -e "${RED}❌ Java version must be 17 or higher${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓ Java ${JAVA_VERSION} found${NC}"
fi

# Check Maven
if ! command -v mvn &> /dev/null; then
    echo -e "${YELLOW}⚠ Maven not found. Using Maven wrapper${NC}"
else
    echo -e "${GREEN}✓ Maven found${NC}"
fi

# Check Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js not found. Please install Node.js 18 or higher${NC}"
    exit 1
else
    NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
    if [ "$NODE_VERSION" -lt 18 ]; then
        echo -e "${RED}❌ Node.js version must be 18 or higher${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓ Node.js $(node -v) found${NC}"
fi

# Check Docker
if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker not found. Please install Docker${NC}"
    exit 1
else
    echo -e "${GREEN}✓ Docker found${NC}"
fi

# Check Docker Compose
if ! command -v docker-compose &> /dev/null; then
    echo -e "${YELLOW}⚠ docker-compose not found. Using 'docker compose'${NC}"
    DOCKER_COMPOSE="docker compose"
else
    echo -e "${GREEN}✓ docker-compose found${NC}"
    DOCKER_COMPOSE="docker-compose"
fi

echo ""
echo "🐳 Starting infrastructure services with Docker..."
cd docker
$DOCKER_COMPOSE up -d postgres redis mongodb rabbitmq
echo -e "${GREEN}✓ Infrastructure services started${NC}"
cd ..

# Wait for services to be ready
echo ""
echo "⏳ Waiting for services to be ready..."
sleep 10

# Build backend
echo ""
echo "🏗️  Building backend services..."
cd backend

# Build common module first
echo "Building common module..."
cd common
../mvnw clean install -DskipTests
cd ..

# Build each service
services=("eureka-server" "config-server" "api-gateway" "user-service")

for service in "${services[@]}"; do
    echo "Building $service..."
    cd $service
    if [ -f "mvnw" ]; then
        ./mvnw clean package -DskipTests
    else
        ../mvnw clean package -DskipTests
    fi
    cd ..
done

cd ..

echo -e "${GREEN}✓ Backend services built successfully${NC}"

# Setup mobile app
echo ""
echo "📱 Setting up mobile app..."
cd mobile/customer-app
if [ -f "package.json" ]; then
    npm install
    echo -e "${GREEN}✓ Customer app dependencies installed${NC}"
fi
cd ../..

# Setup admin dashboard
echo ""
echo "💻 Setting up admin dashboard..."
cd admin-dashboard
if [ -f "package.json" ]; then
    npm install
    echo -e "${GREEN}✓ Admin dashboard dependencies installed${NC}"
fi
cd ..

echo ""
echo -e "${GREEN}✅ Setup completed successfully!${NC}"
echo ""
echo "🚀 To start the services:"
echo "  1. Backend services:"
echo "     cd backend/eureka-server && ./mvnw spring-boot:run"
echo "     cd backend/config-server && ./mvnw spring-boot:run"
echo "     cd backend/api-gateway && ./mvnw spring-boot:run"
echo "     cd backend/user-service && ./mvnw spring-boot:run"
echo ""
echo "  2. Mobile app:"
echo "     cd mobile/customer-app"
echo "     npm run android  (or npm run ios for iOS)"
echo ""
echo "  3. Admin dashboard:"
echo "     cd admin-dashboard"
echo "     npm run dev"
echo ""
echo "📚 Documentation:"
echo "  - Architecture: docs/ARCHITECTURE.md"
echo "  - Development Guide: docs/DEVELOPMENT_GUIDE.md"
echo "  - API Documentation: docs/API_DOCUMENTATION.md"
echo ""
echo "🎉 Happy coding!"
