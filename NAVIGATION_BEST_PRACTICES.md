# Flutter Navigation & Routing Best Practices

This document outlines best practices for navigation and routing in Flutter applications, covering Navigator push/pop, passing data between screens, and named routes.

---

## Table of Contents

1. [Navigator Push/Pop](#1-navigator-pushpop)
2. [Passing Data Between Screens](#2-passing-data-between-screens)
3. [Named Routes](#3-named-routes)

---

## 1. Navigator Push/Pop

### Overview
The `Navigator` class manages a stack of routes (screens) in Flutter. `push` adds a new route to the stack, while `pop` removes the current route.

### Best Practices

#### ✅ DO: Use `Navigator.push()` for Forward Navigation

```dart
// Basic push
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondScreen()),
);

// With await to handle return values
final result = await Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondScreen()),
);
```

#### ✅ DO: Use `Navigator.pop()` with Return Values

```dart
// In the destination screen, return data when popping
Navigator.pop(context, 'Returned data');

// In the source screen, handle the returned value
final result = await Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SecondScreen()),
);
if (result != null) {
  print('Received: $result');
}
```

#### ✅ DO: Use `Navigator.popUntil()` for Deep Navigation

```dart
// Pop until reaching a specific route
Navigator.popUntil(context, (route) => route.isFirst);

// Pop until a named route
Navigator.popUntil(context, ModalRoute.withName('/home'));
```

#### ✅ DO: Use `Navigator.pushReplacement()` When You Don't Want Back Navigation

```dart
// Replace current route (user can't go back)
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => NewScreen()),
);
```

#### ✅ DO: Use `Navigator.pushAndRemoveUntil()` for Login/Logout Flows

```dart
// Clear entire stack and navigate to new screen
Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (context) => HomeScreen()),
  (route) => false, // Remove all previous routes
);
```

#### ❌ DON'T: Pop Without Checking if Context is Still Valid

```dart
// BAD: May cause errors if widget is disposed
Navigator.pop(context);

// GOOD: Check if context is still mounted
if (context.mounted) {
  Navigator.pop(context);
}
```

#### ❌ DON'T: Use `pop()` Multiple Times Manually

```dart
// BAD: Multiple pops can cause issues
Navigator.pop(context);
Navigator.pop(context);

// GOOD: Use popUntil instead
Navigator.popUntil(context, (route) => route.isFirst);
```

### Common Patterns

#### Pattern 1: Simple Navigation
```dart
ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen()),
    );
  },
  child: Text('Go to Details'),
)
```

#### Pattern 2: Navigation with Result
```dart
ElevatedButton(
  onPressed: () async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditScreen()),
    );
    if (result != null && context.mounted) {
      setState(() {
        // Update UI with result
      });
    }
  },
  child: Text('Edit'),
)
```

---

## 2. Passing Data Between Screens

### Overview
There are several ways to pass data between screens in Flutter. Choose the method that best fits your use case.

### Best Practices

#### ✅ Method 1: Constructor Parameters (Recommended for Simple Data)

**Best for:** Simple data types, required parameters, compile-time safety

```dart
// Source Screen
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(
      title: 'Product Details',
      id: 123,
      price: 29.99,
    ),
  ),
);

// Destination Screen
class DetailScreen extends StatelessWidget {
  final String title;
  final int id;
  final double price;

  const DetailScreen({
    super.key,
    required this.title,
    required this.id,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Text('ID: $id, Price: \$$price'),
    );
  }
}
```

**Advantages:**
- Type-safe
- Clear dependencies
- Easy to test
- IDE autocomplete support

#### ✅ Method 2: Using Arguments with Named Routes

**Best for:** Complex objects, optional data, deep linking

```dart
// Define route with arguments
Navigator.pushNamed(
  context,
  '/details',
  arguments: {
    'title': 'Product Details',
    'id': 123,
    'price': 29.99,
  },
);

// In MaterialApp routes
MaterialApp(
  routes: {
    '/details': (context) {
      final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      return DetailScreen(
        title: args['title'],
        id: args['id'],
        price: args['price'],
      );
    },
  },
);
```

#### ✅ Method 3: Using Return Values (Pop with Data)

**Best for:** Getting results from screens (forms, selections, confirmations)

```dart
// Source Screen - Push and await result
final result = await Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SelectionScreen(items: items),
  ),
);

if (result != null) {
  print('Selected: $result');
}

// Destination Screen - Return data when popping
ElevatedButton(
  onPressed: () {
    Navigator.pop(context, selectedItem);
  },
  child: Text('Select'),
)
```

#### ✅ Method 4: Using Callbacks

**Best for:** Real-time updates, event-driven communication

```dart
// Source Screen
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => EditScreen(
      initialValue: currentValue,
      onSave: (newValue) {
        setState(() {
          currentValue = newValue;
        });
      },
    ),
  ),
);

// Destination Screen
class EditScreen extends StatelessWidget {
  final String initialValue;
  final Function(String) onSave;

  const EditScreen({
    super.key,
    required this.initialValue,
    required this.onSave,
  });

  // Call onSave when needed
  void _handleSave() {
    onSave(newValue);
    Navigator.pop(context);
  }
}
```

#### ✅ Method 5: Using State Management (Provider, Riverpod, Bloc, etc.)

**Best for:** Shared state across multiple screens, complex app state

```dart
// Using Provider example
class UserProvider extends ChangeNotifier {
  User? _user;
  User? get user => _user;
  
  void updateUser(User user) {
    _user = user;
    notifyListeners();
  }
}

// Access from any screen
final user = Provider.of<UserProvider>(context).user;
```

#### ✅ Method 6: Using InheritedWidget or Context Extensions

**Best for:** App-wide configuration, theme data

```dart
// Custom extension
extension AppContext on BuildContext {
  AppConfig get config => AppConfig.of(this);
}

// Usage
final config = context.config;
```

### Data Passing Comparison

| Method | Use Case | Type Safety | Complexity | Performance |
|--------|----------|-------------|------------|-------------|
| Constructor | Simple data, required params | ✅ High | ⭐ Low | ✅ Excellent |
| Arguments | Named routes, optional data | ⚠️ Medium | ⭐⭐ Medium | ✅ Good |
| Return Values | Getting results | ✅ High | ⭐ Low | ✅ Excellent |
| Callbacks | Real-time updates | ✅ High | ⭐⭐ Medium | ✅ Good |
| State Management | Shared state | ✅ High | ⭐⭐⭐ High | ⚠️ Varies |

### Best Practices Summary

1. **Use constructor parameters** for simple, required data
2. **Use return values** when you need a result from a screen
3. **Use state management** for shared state across multiple screens
4. **Avoid passing large objects** through constructors; use IDs and fetch data
5. **Validate data** before using it, especially from route arguments
6. **Use type-safe approaches** when possible (constructors over Map arguments)

---

## 3. Named Routes

### Overview
Named routes provide a declarative way to define navigation paths in your app, making navigation more maintainable and enabling deep linking.

### Best Practices

#### ✅ DO: Define Routes in a Centralized Location

```dart
// lib/routes/app_routes.dart
class AppRoutes {
  static const String home = '/';
  static const String details = '/details';
  static const String profile = '/profile';
  static const String settings = '/settings';
  
  // Prevent instantiation
  AppRoutes._();
}
```

#### ✅ DO: Use Route Generator for Complex Navigation Logic

```dart
// lib/routes/route_generator.dart
class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      
      case AppRoutes.details:
        if (args is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder: (_) => DetailScreen(
              id: args['id'] as int,
              title: args['title'] as String,
            ),
          );
        }
        return _errorRoute();
      
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text('Error')),
        body: Center(child: Text('Route not found')),
      ),
    );
  }
}
```

#### ✅ DO: Configure Routes in MaterialApp

```dart
MaterialApp(
  title: 'My App',
  initialRoute: AppRoutes.home,
  onGenerateRoute: RouteGenerator.generateRoute,
  // Optional: Define simple routes directly
  routes: {
    AppRoutes.home: (context) => HomeScreen(),
    AppRoutes.settings: (context) => SettingsScreen(),
  },
)
```

#### ✅ DO: Use Type-Safe Route Arguments

```dart
// Define argument classes
class DetailScreenArguments {
  final int id;
  final String title;
  
  DetailScreenArguments({
    required this.id,
    required this.title,
  });
}

// In route generator
case AppRoutes.details:
  if (args is DetailScreenArguments) {
    return MaterialPageRoute(
      builder: (_) => DetailScreen(
        id: args.id,
        title: args.title,
      ),
    );
  }
  return _errorRoute();
```

#### ✅ DO: Handle Deep Links and Unknown Routes

```dart
MaterialApp(
  onGenerateRoute: RouteGenerator.generateRoute,
  onUnknownRoute: (settings) {
    return MaterialPageRoute(
      builder: (_) => NotFoundScreen(route: settings.name ?? 'unknown'),
    );
  },
)
```

#### ✅ DO: Use Named Routes for Navigation

```dart
// Simple navigation
Navigator.pushNamed(context, AppRoutes.details);

// With arguments
Navigator.pushNamed(
  context,
  AppRoutes.details,
  arguments: DetailScreenArguments(
    id: 123,
    title: 'Product',
  ),
);

// Replace route
Navigator.pushReplacementNamed(context, AppRoutes.home);

// Pop until route
Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home));
```

#### ❌ DON'T: Use String Literals Directly

```dart
// BAD: String literals are error-prone
Navigator.pushNamed(context, '/details');

// GOOD: Use constants
Navigator.pushNamed(context, AppRoutes.details);
```

#### ❌ DON'T: Mix Named Routes and Direct Navigation

```dart
// BAD: Inconsistent approach
Navigator.pushNamed(context, '/home');
Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen()));

// GOOD: Consistent use of named routes
Navigator.pushNamed(context, AppRoutes.home);
Navigator.pushNamed(context, AppRoutes.details, arguments: args);
```

### Advanced Patterns

#### Pattern 1: Route Guards (Authentication)

```dart
class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.profile:
        // Check authentication
        if (!AuthService.isAuthenticated) {
          return MaterialPageRoute(
            builder: (_) => LoginScreen(),
          );
        }
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      
      default:
        return MaterialPageRoute(builder: (_) => HomeScreen());
    }
  }
}
```

#### Pattern 2: Animated Routes

```dart
class SlideRoute extends PageRouteBuilder {
  final Widget page;
  
  SlideRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            );
          },
        );
}

// Usage in route generator
case AppRoutes.details:
  return SlideRoute(page: DetailScreen());
```

#### Pattern 3: Route Parameters (Path Parameters)

```dart
// For routes like /user/123
class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? '/');
    
    if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'user') {
      final userId = uri.pathSegments[1];
      return MaterialPageRoute(
        builder: (_) => UserProfileScreen(userId: userId),
      );
    }
    
    // Handle other routes...
  }
}
```

### Best Practices Summary

1. **Centralize route definitions** in constants or enums
2. **Use route generators** for complex navigation logic
3. **Validate route arguments** before using them
4. **Handle unknown routes** gracefully
5. **Use type-safe arguments** (classes instead of Maps)
6. **Implement route guards** for protected screens
7. **Support deep linking** for better UX
8. **Document route requirements** (required arguments, etc.)

---

## Additional Tips

### Performance Considerations

1. **Lazy Loading**: Use `builder` instead of creating widgets directly in route definitions
2. **Route Caching**: Be mindful of route caching in complex navigation stacks
3. **Memory Management**: Pop routes when no longer needed

### Testing Navigation

```dart
// Test navigation
testWidgets('navigates to details screen', (tester) async {
  await tester.pumpWidget(MyApp());
  await tester.tap(find.text('Details'));
  await tester.pumpAndSettle();
  
  expect(find.byType(DetailScreen), findsOneWidget);
});
```

### Debugging Navigation

```dart
// Enable navigation observer for debugging
class NavigationObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    print('Pushed: ${route.settings.name}');
  }
  
  @override
  void didPop(Route route, Route? previousRoute) {
    print('Popped: ${route.settings.name}');
  }
}

// Add to MaterialApp
MaterialApp(
  navigatorObservers: [NavigationObserver()],
  // ...
)
```

---

## Conclusion

Following these best practices will help you create maintainable, scalable, and user-friendly navigation in your Flutter applications. Choose the approach that best fits your specific use case and project requirements.

