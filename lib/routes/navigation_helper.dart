import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_router.dart';
import '../models/user_model.dart';

/// Helper class for type-safe navigation
/// 
/// This provides a centralized place for navigation logic
/// and makes it easier to refactor routes later
class NavigationHelper {
  // Prevent instantiation
  NavigationHelper._();

  /// Navigate to home screen
  static void goHome(BuildContext context) {
    context.go(AppRouter.home);
  }

  /// Navigate to details screen with primitive data
  /// Returns the result from the detail screen
  static Future<dynamic> goToDetailsWithPrimitiveData(
    BuildContext context, {
    required int id,
    required String name,
    required String email,
  }) async {
    return await context.push(
      AppRouter.details,
      extra: DetailScreenArgs(
        id: id,
        name: name,
        email: email,
        user: null,
      ),
    );
  }

  /// Navigate to details screen with object data
  /// Returns the result from the detail screen
  static Future<dynamic> goToDetailsWithObject(
    BuildContext context, {
    required UserModel user,
  }) async {
    return await context.push(
      AppRouter.details,
      extra: DetailScreenArgs(
        id: 0,
        name: '',
        email: '',
        user: user,
      ),
    );
  }

  /// Pop current route
  static void pop(BuildContext context, [dynamic result]) {
    context.pop(result);
  }

  /// Check if can pop
  static bool canPop(BuildContext context) {
    return context.canPop();
  }
}

