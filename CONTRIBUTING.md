# Contributing to Food Delivery Platform

Thank you for considering contributing to the Food Delivery Platform! This document provides guidelines for contributing to the project.

## Code of Conduct

- Be respectful and inclusive
- Welcome newcomers and help them get started
- Focus on constructive feedback
- Respect different viewpoints and experiences

## How to Contribute

### Reporting Bugs

Before creating a bug report:
1. Check if the bug has already been reported
2. Collect relevant information (OS, versions, logs)
3. Try to reproduce the bug

Create a bug report with:
- Clear, descriptive title
- Steps to reproduce
- Expected vs actual behavior
- Screenshots if applicable
- Environment details

### Suggesting Features

Feature suggestions should include:
- Clear description of the feature
- Use cases and benefits
- Possible implementation approach
- Examples from other applications (if applicable)

### Pull Requests

1. **Fork the repository**
```bash
git clone https://github.com/your-username/food-delivery.git
cd food-delivery
```

2. **Create a branch**
```bash
git checkout -b feature/your-feature-name
# or
git checkout -b fix/bug-description
```

3. **Make your changes**
- Follow the coding standards
- Add tests for new features
- Update documentation
- Ensure all tests pass

4. **Commit your changes**
```bash
git add .
git commit -m "type(scope): description

Detailed description of changes

Closes #issue-number"
```

Commit types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

5. **Push to your fork**
```bash
git push origin feature/your-feature-name
```

6. **Create Pull Request**
- Provide clear description of changes
- Reference related issues
- Add screenshots for UI changes
- Ensure CI checks pass

## Development Setup

See [DEVELOPMENT_GUIDE.md](docs/DEVELOPMENT_GUIDE.md) for detailed setup instructions.

## Coding Standards

### Java/Spring Boot

- Follow Google Java Style Guide
- Use meaningful variable and method names
- Keep methods small and focused
- Write Javadoc for public APIs
- Use Lombok to reduce boilerplate
- Handle exceptions appropriately
- Log important events

Example:
```java
@Service
@Slf4j
public class UserService {

    /**
     * Creates a new user account
     * @param request User registration details
     * @return Created user DTO
     * @throws BadRequestException if email already exists
     */
    public UserDTO createUser(SignUpRequest request) {
        log.info("Creating user with email: {}", request.getEmail());

        if (userRepository.existsByEmail(request.getEmail())) {
            throw new BadRequestException("Email already registered");
        }

        // Implementation
    }
}
```

### JavaScript/React/React Native

- Use ESLint and Prettier
- Follow Airbnb React Style Guide
- Use functional components with hooks
- Implement proper error boundaries
- Use TypeScript for type safety
- Write clear, descriptive component names

Example:
```typescript
import React, { useState, useEffect } from 'react';

interface RestaurantCardProps {
  restaurant: Restaurant;
  onPress: (id: string) => void;
}

export const RestaurantCard: React.FC<RestaurantCardProps> = ({
  restaurant,
  onPress
}) => {
  // Implementation
};
```

### Database

- Use meaningful table and column names
- Create proper indexes
- Use foreign keys for relationships
- Implement soft deletes
- Add audit fields (created_at, updated_at)

### API Design

- Use RESTful conventions
- Version your APIs
- Use proper HTTP status codes
- Provide clear error messages
- Document with OpenAPI/Swagger

### Testing

- Write unit tests for business logic
- Write integration tests for APIs
- Aim for 80% code coverage
- Test edge cases and error scenarios

```java
@Test
public void testCreateUser_WithValidData_ShouldSucceed() {
    // Given
    SignUpRequest request = new SignUpRequest();
    request.setEmail("test@example.com");

    // When
    UserDTO result = userService.createUser(request);

    // Then
    assertNotNull(result);
    assertEquals("test@example.com", result.getEmail());
}
```

## Documentation

- Update README.md for major changes
- Document new features in docs/
- Keep API documentation up-to-date
- Add code comments for complex logic
- Update changelog

## Review Process

1. **Automated Checks**
   - Code builds successfully
   - All tests pass
   - Code coverage meets threshold
   - No linting errors

2. **Manual Review**
   - Code quality and readability
   - Proper error handling
   - Security considerations
   - Performance implications
   - Documentation completeness

3. **Testing**
   - Feature works as expected
   - No regression in existing features
   - Edge cases handled

## Project Structure

### Backend Services
```
backend/
├── common/              # Shared code
├── eureka-server/       # Service discovery
├── api-gateway/         # API gateway
└── [service-name]/      # Individual microservice
    ├── src/
    │   ├── main/
    │   │   ├── java/
    │   │   │   └── com/fooddelivery/[service]/
    │   │   │       ├── entity/
    │   │   │       ├── dto/
    │   │   │       ├── repository/
    │   │   │       ├── service/
    │   │   │       ├── controller/
    │   │   │       └── config/
    │   │   └── resources/
    │   │       └── application.yml
    │   └── test/
    └── pom.xml
```

### Mobile Apps
```
mobile/customer-app/
├── src/
│   ├── components/      # Reusable components
│   ├── screens/        # Screen components
│   ├── navigation/     # Navigation setup
│   ├── redux/          # State management
│   ├── services/       # API services
│   └── utils/          # Utilities
├── package.json
└── README.md
```

## Getting Help

- Check documentation in `docs/` directory
- Review existing code examples
- Ask questions in GitHub Discussions
- Join our community chat

## Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Acknowledged in release notes
- Invited to team discussions

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to the Food Delivery Platform! 🎉
