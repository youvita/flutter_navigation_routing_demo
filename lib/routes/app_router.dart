
import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/detail_screen.dart';
import '../models/user_model.dart';

/// Type-safe arguments for DetailScreen
class DetailScreenArgs {
  final int id;
  final String name;
  final String email;
  final UserModel? user;

  DetailScreenArgs({
    required this.id,
    required this.name,
    required this.email,
    this.user,
  });

}

/// Modern routing configuration using go_router
/// 
/// go_router is the recommended routing solution by Flutter team
/// Features:
/// - Type-safe navigation
/// - Deep linking support
/// - Declarative routing
/// - Path and query parameters
/// - Better web support
/// - Navigation observers for debugging
class AppRouter {
  // Route paths
  static const String home = '/';
  static const String details = '/details';
  
  // Route names (for type-safe navigation)
  static const String homeName = 'home';
  static const String detailsName = 'details';

  /// Create the router configuration
  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: home,
    // Add navigation observer for debugging
    routes: [
      GoRoute(
        path: home,
        name: homeName,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: details,
        name: detailsName,
        builder: (context, state) {
          // Extract arguments from extra parameter
          final extra = state.extra;
          
          // Handle DetailScreenArgs object
          if (extra is DetailScreenArgs) {
            return DetailScreen(
              id: extra.id,
              name: extra.name,
              email: extra.email,
              user: extra.user,
            );
          } 
          // No data provided
          else {
            return const DetailScreen();
          }
        },
      ),
    ],
   
  );
}
