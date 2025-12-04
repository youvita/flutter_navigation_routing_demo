# Flutter Navigation Demo

A Flutter project demonstrating **latest best practices** for navigation, routing, and passing data between screens using **go_router**.

## 📚 Documentation

**See [NAVIGATION_BEST_PRACTICES.md](NAVIGATION_BEST_PRACTICES.md) for complete documentation on:**
- Navigator push/pop patterns
- Passing data between screens
- Modern routing with go_router

## 🚀 Features

This demo app showcases:

1. **go_router (Latest Best Practice)**
   - ✅ Recommended by Flutter team for modern apps
   - ✅ Type-safe navigation with `context.push()` and `context.pop()`
   - ✅ Declarative routing configuration
   - ✅ Built-in deep linking support
   - ✅ Better web and browser navigation support
   - ✅ Navigation observers for debugging
   - ✅ Error handling for unknown routes
   - ✅ Type-safe navigation helpers

2. **Passing Data Between Screens**
   - **Primitive data types**: `int`, `String`, `double`, `bool`
   - **Objects**: Custom `UserModel` class
   - Data passed via `extra` parameter in go_router
   - Type-safe argument classes (`DetailScreenArgs`)

3. **Two-Screen Demo**
   - Home Screen: Sends different types of data using `NavigationHelper`
   - Detail Screen: Receives and displays the data
   - Console logging for navigation events

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point with go_router
├── models/
│   └── user_model.dart      # Custom object class
├── routes/
│   ├── app_router.dart      # go_router configuration with observers
│   └── navigation_helper.dart # Type-safe navigation helpers
└── screens/
    ├── home_screen.dart      # Screen 1: Sends data via go_router
    └── detail_screen.dart    # Screen 2: Receives and displays data
```

## 🏃 Running the App

```bash
flutter pub get
flutter run
```

## 📖 Getting Started

This project demonstrates:
- **Latest Best Practice**: Using **go_router** for modern navigation
- **Data Passing**: How to pass primitive data types and objects between screens
- **Type Safety**: Using `NavigationHelper` for type-safe navigation
- **Navigation Observers**: Debug logging for navigation events

The app has 3 buttons on the home screen:
1. **Pass Primitive Data** - Demonstrates passing `int`, `String`, `double`, `bool`
2. **Pass Object Data** - Demonstrates passing a `UserModel` object
3. **Pass Both Types** - Demonstrates passing both primitive and object data

**💡 Tip**: Check the console for navigation event logs (🟢 Navigated to, 🔴 Popped from)

## 🎯 Why go_router?

- ✅ **Recommended by Flutter team** for production apps
- ✅ **Type-safe navigation** with compile-time checks
- ✅ **Deep linking** support out of the box
- ✅ **Web-friendly** with proper browser navigation
- ✅ **Declarative** routing configuration
- ✅ **Better performance** than traditional Navigator
- ✅ **Navigation helpers** for centralized, type-safe navigation

## 📚 Documentation

- **[GO_ROUTER_BEST_PRACTICES.md](GO_ROUTER_BEST_PRACTICES.md)** - Complete guide to go_router best practices
- **[NAVIGATION_BEST_PRACTICES.md](NAVIGATION_BEST_PRACTICES.md)** - General navigation patterns

## 🔗 Resources

- [go_router Package](https://pub.dev/packages/go_router)
- [Flutter Navigation Documentation](https://docs.flutter.dev/ui/navigation)
- [go_router Documentation](https://pub.dev/documentation/go_router/latest/)
- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
