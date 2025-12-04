# go_router Best Practices Guide

This document outlines the latest best practices for navigation in Flutter using **go_router**, the recommended routing solution by the Flutter team.

## Table of Contents

1. [Why go_router?](#why-go_router)
2. [Project Structure](#project-structure)
3. [Router Configuration](#router-configuration)
4. [Navigation Methods](#navigation-methods)
5. [Passing Data](#passing-data)
6. [Type Safety](#type-safety)
7. [Navigation Helpers](#navigation-helpers)
8. [Advanced Features](#advanced-features)

---

## Why go_router?

### ✅ Advantages over Traditional Navigator

- **Recommended by Flutter Team**: Official recommendation for production apps
- **Type-Safe Navigation**: Compile-time checks prevent runtime errors
- **Deep Linking**: Built-in support for URLs and deep links
- **Web Support**: Proper browser navigation (back/forward buttons)
- **Declarative**: Routes defined in one place, easier to maintain
- **Performance**: Optimized for large apps
- **Navigation Observers**: Built-in support for analytics and debugging

### 📊 Comparison

| Feature | Navigator | go_router |
|---------|-----------|-----------|
| Type Safety | ❌ Runtime checks | ✅ Compile-time |
| Deep Linking | ⚠️ Manual setup | ✅ Built-in |
| Web Support | ⚠️ Limited | ✅ Full support |
| Route Guards | ⚠️ Manual | ✅ Built-in |
| Declarative | ❌ Imperative | ✅ Declarative |

---

## Project Structure

```
lib/
├── main.dart
├── models/
│   └── user_model.dart
├── routes/
│   ├── app_router.dart          # Router configuration
│   └── navigation_helper.dart   # Type-safe navigation helpers
└── screens/
    ├── home_screen.dart
    └── detail_screen.dart
```

---

## Router Configuration

### Basic Setup

```dart
// lib/routes/app_router.dart
class AppRouter {
  static const String home = '/';
  static const String details = '/details';
  
  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: details,
        name: 'details',
        builder: (context, state) => DetailScreen(...),
      ),
    ],
  );
}
```

### Using in MaterialApp

```dart
// lib/main.dart
MaterialApp.router(
  routerConfig: AppRouter.router,
  // ... other properties
)
```

---

## Navigation Methods

### 1. `context.push()` - Navigate Forward

```dart
// Navigate to a new screen (adds to stack)
context.push('/details');
```

### 2. `context.go()` - Replace Current Route

```dart
// Navigate and replace current route (clears stack)
context.go('/home');
```

### 3. `context.pop()` - Go Back

```dart
// Return to previous screen
context.pop();

// Return with data
context.pop('returned data');
```

### 4. `context.pushNamed()` - Navigate by Name

```dart
// Navigate using route name (type-safe)
context.pushNamed('details');
```

### 5. `context.canPop()` - Check if Can Pop

```dart
if (context.canPop()) {
  context.pop();
} else {
  context.go('/home');
}
```

---

## Passing Data

### Method 1: Using `extra` Parameter (Recommended)

```dart
// Navigate with data
context.push(
  '/details',
  extra: {
    'id': 123,
    'name': 'Product',
    'price': 99.99,
    'isAvailable': true,
  },
);

// Receive data
GoRoute(
  path: '/details',
  builder: (context, state) {
    final extra = state.extra as Map<String, dynamic>?;
    final id = extra?['id'] as int? ?? 0;
    // ...
  },
)
```

### Method 2: Using Type-Safe Arguments Class

```dart
// Define argument class
class DetailScreenArgs {
  final int id;
  final String name;
  final double price;
  
  DetailScreenArgs({
    required this.id,
    required this.name,
    required this.price,
  });
}

// Navigate
context.push(
  '/details',
  extra: DetailScreenArgs(
    id: 123,
    name: 'Product',
    price: 99.99,
  ),
);

// Receive
GoRoute(
  path: '/details',
  builder: (context, state) {
    final args = state.extra as DetailScreenArgs?;
    return DetailScreen(
      id: args?.id ?? 0,
      name: args?.name ?? '',
      price: args?.price ?? 0.0,
    );
  },
)
```

### Method 3: Path Parameters (for URLs)

```dart
// Define route with parameter
GoRoute(
  path: '/details/:id',
  builder: (context, state) {
    final id = state.pathParameters['id']!;
    return DetailScreen(id: int.parse(id));
  },
)

// Navigate
context.push('/details/123');
```

### Method 4: Query Parameters

```dart
// Define route
GoRoute(
  path: '/details',
  builder: (context, state) {
    final name = state.uri.queryParameters['name'];
    final price = state.uri.queryParameters['price'];
    // ...
  },
)

// Navigate
context.push('/details?name=Product&price=99.99');
```

---

## Type Safety

### ✅ Best Practice: Use Navigation Helpers

```dart
// lib/routes/navigation_helper.dart
class NavigationHelper {
  static void goToDetails(
    BuildContext context, {
    required int id,
    required String name,
    required double price,
  }) {
    context.push(
      AppRouter.details,
      extra: {
        'id': id,
        'name': name,
        'price': price,
      },
    );
  }
}

// Usage
NavigationHelper.goToDetails(
  context,
  id: 123,
  name: 'Product',
  price: 99.99,
);
```

**Benefits:**
- ✅ Type-safe parameters
- ✅ Centralized navigation logic
- ✅ Easy to refactor
- ✅ IDE autocomplete support

---

## Navigation Helpers

### Why Use Navigation Helpers?

1. **Type Safety**: Compile-time checks
2. **Centralization**: All navigation in one place
3. **Refactoring**: Easy to change routes later
4. **Testing**: Easier to mock and test
5. **Documentation**: Self-documenting code

### Example Implementation

```dart
class NavigationHelper {
  // Prevent instantiation
  NavigationHelper._();

  static void goHome(BuildContext context) {
    context.go(AppRouter.home);
  }

  static void goToDetails(
    BuildContext context, {
    required int id,
    required String name,
    required double price,
  }) {
    context.push(
      AppRouter.details,
      extra: {
        'id': id,
        'name': name,
        'price': price,
      },
    );
  }

  static void pop(BuildContext context, [dynamic result]) {
    context.pop(result);
  }
}
```

---

## Advanced Features

### 1. Navigation Observers

```dart
class AppNavigationObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    debugPrint('Navigated to: ${route.settings.name}');
    // Add analytics tracking here
  }
}

// Add to router
GoRouter(
  observers: [AppNavigationObserver()],
  // ...
)
```

### 2. Route Guards (Redirects)

```dart
GoRouter(
  redirect: (context, state) {
    // Check authentication
    if (!isAuthenticated && state.uri.path != '/login') {
      return '/login';
    }
    return null; // No redirect
  },
  // ...
)
```

### 3. Error Handling

```dart
GoRouter(
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: Text('Error')),
    body: Center(
      child: Text('Route not found: ${state.uri}'),
    ),
  ),
  // ...
)
```

### 4. Nested Routes

```dart
GoRoute(
  path: '/products',
  builder: (context, state) => ProductsScreen(),
  routes: [
    GoRoute(
      path: ':id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ProductDetailScreen(id: id);
      },
    ),
  ],
)
```

### 5. Deep Linking

```dart
// Automatically supported!
// URL: myapp://details?id=123&name=Product
// Will navigate to /details with query parameters
```

---

## Best Practices Summary

### ✅ DO

1. **Use go_router** for all new Flutter projects
2. **Centralize routes** in `app_router.dart`
3. **Use navigation helpers** for type-safe navigation
4. **Define route constants** to avoid typos
5. **Use `extra` for complex data**, path/query params for simple data
6. **Add navigation observers** for debugging and analytics
7. **Handle errors** with `errorBuilder`
8. **Use route guards** for authentication

### ❌ DON'T

1. **Don't use Navigator.push()** directly (use context.push())
2. **Don't hardcode route strings** (use constants)
3. **Don't pass large objects** via path/query params (use `extra`)
4. **Don't forget error handling** for unknown routes
5. **Don't mix Navigator and go_router** in the same app

---

## Migration from Navigator

### Before (Navigator)

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(id: 123),
  ),
);
```

### After (go_router)

```dart
context.push(
  '/details',
  extra: {'id': 123},
);
```

### Or with Navigation Helper

```dart
NavigationHelper.goToDetails(context, id: 123);
```

---

## Resources

- [go_router Package](https://pub.dev/packages/go_router)
- [go_router Documentation](https://pub.dev/documentation/go_router/latest/)
- [Flutter Navigation Guide](https://docs.flutter.dev/ui/navigation)
- [Deep Linking Guide](https://docs.flutter.dev/ui/navigation/deep-linking)

---

## Conclusion

go_router is the modern, recommended approach for Flutter navigation. It provides type safety, better deep linking, web support, and a more maintainable codebase. Use it for all new projects and consider migrating existing apps for better maintainability.

