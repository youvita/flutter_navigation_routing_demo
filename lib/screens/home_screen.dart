import 'package:flutter/material.dart';
import '../routes/navigation_helper.dart';
import '../models/user_model.dart';

/// Home screen demonstrating passing different data types
/// - Primitive data types (int, String, double, bool)
/// - Objects (UserModel)
/// - Callback results from detail screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Data Passing Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Passing Data Between Screens',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'This demo shows how to pass different types of data:',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 12),
                    _buildBulletPoint('Primitive data types (int, String, double, bool)'),
                    _buildBulletPoint('Objects (UserModel class)'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Using go_router (Latest Best Practice)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Check console for navigation logs',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => _navigateWithPrimitiveData(context),
              icon: const Icon(Icons.numbers),
              label: const Text('Pass Primitive Data'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size(double.infinity, 56),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => _navigateWithObject(context),
              icon: const Icon(Icons.person),
              label: const Text('Pass Object Data'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size(double.infinity, 56),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 4),
      child: Row(
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  /// Navigate with primitive data types using NavigationHelper
  /// and await callback result
  Future<void> _navigateWithPrimitiveData(BuildContext context) async {
    if (!mounted) return;
    
    final messenger = ScaffoldMessenger.of(context);
    final result = await NavigationHelper.goToDetailsWithPrimitiveData(
      context,
      id: 1,
      name: 'John Doe',
      email: 'john@gmail.com',
    );

    if (result != null && mounted) {
      // Show snackbar notification
      messenger.showSnackBar(
        SnackBar(
          content: Text('Received user: ${result.name}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  /// Navigate with object data using NavigationHelper
  /// and await callback result
  Future<void> _navigateWithObject(BuildContext context) async {
    if (!mounted) return;
    
    final messenger = ScaffoldMessenger.of(context);
    final user = UserModel(
      id: 1,
      name: 'John Doe',
      email: 'john@gmail.com',
    );

    final result = await NavigationHelper.goToDetailsWithObject(
      context,
      user: user,
    );

    if (result != null && mounted) {
    
      // Show snackbar notification
      messenger.showSnackBar(
        SnackBar(
          content: Text('Received user: ${result.name}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }


}
