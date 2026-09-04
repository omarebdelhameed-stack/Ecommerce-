# Route E-Commerce App

A Flutter e-commerce mobile application focused on a clean and user-friendly shopping experience.

## Features

- User registration and login
- Product browsing
- Product categories
- Product details
- Search
- Favorites / Wishlist
- Shopping cart
- Add, remove, and update cart quantities
- User profile management
- Update user information
- Change password
- Remote API integration
- Local user/session data handling

## Architecture

The project is organized using **MVVM** and **Clean Architecture** principles.

### Main layers

- **Presentation / Feature**
    - Screens
    - ViewModels
    - Cubit / States
- **Domain**
    - Entities
    - Repository contracts
    - Use cases
- **Data**
    - Models / DTOs
    - Remote data sources
    - Repository implementations
    - API manager
- **Core**
    - Reusable widgets
    - Resources
    - Validation
    - Shared utilities

## Technologies

- Flutter
- Dart
- MVVM
- Clean Architecture
- BLoC / Cubit
- REST APIs
- HTTP / Dio
- GetIt
- Injectable
- Shared Preferences
- JSON
- Git & GitHub

## Project Structure

```text
lib/
└── e_commerce/
    ├── core/
    ├── data/
    ├── di/
    ├── domain/
    └── feature/
        ├── auth/
        ├── cart/
        └── homeScreen/
            ├── category_tab/
            ├── fav_tab/
            ├── home_tab/
            └── profile_tab/