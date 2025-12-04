import 'package:flutter/material.dart';
import 'routes/app_router.dart';

void main() {
  runApp(const MyApp());
}

/// Main application widget demonstrating passing data between screens
/// 
/// This app showcases:
/// - Passing primitive data types (int, String, double, bool)
/// - Passing objects (UserModel class)
/// - Modern routing with go_router (latest best practice)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Navigation Data Passing Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Latest Best Practice: Use go_router for modern navigation
      routerConfig: AppRouter.router,
    );
  }
}
