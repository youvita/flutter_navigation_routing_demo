import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/user_model.dart';

/// Detail screen demonstrating receiving different data types
/// - Primitive data types (int, String, double, bool)
/// - Objects (UserModel)
class DetailScreen extends StatelessWidget {
  // Primitive data types
  final int? id;
  final String? name;
  final String? email;
  
  // Object data
  final UserModel? user;

  const DetailScreen({
    super.key,
    this.id,
    this.name,
    this.email,
    this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Screen'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Object Data Section
            if (user != null)
              Card(
                color: Colors.purple.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.person, color: Colors.purple.shade700),
                          const SizedBox(width: 8),
                          Text(
                            'Object Data (UserModel)',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple.shade700,
                                ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      _buildDataRow('User ID', user?.id.toString() ?? ''),
                      _buildDataRow('Name', user?.name ?? ''),
                      _buildDataRow('Email', user?.email ?? ''),
                    ],
                  ),
                ),
              )
            else
              // Primitive Data Section
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.numbers, color: Colors.blue.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'Primitive Data Types',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700,
                              ),
                        ),
                      ],
                    ),
                     const Divider(height: 24),
                     _buildDataRow('ID (int)', id?.toString() ?? 'N/A'),
                     _buildDataRow('Name (String)', name ?? 'N/A'),
                     _buildDataRow('Email (String)', email ?? 'N/A'),
                  ],
                ),
              ),
            ),
      
          
            const SizedBox(height: 24),
            // Callback Result Section
            Card(
              color: Colors.orange.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.reply, color: Colors.orange.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'Return Result to Home Screen',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.orange.shade700,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tap a button below to return a result:',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                          onPressed: () {
                            final newUser = UserModel(
                                id: 999,
                                name: 'New User',
                                email: 'newuser@example.com',
                          
                              );
                              context.pop(newUser);
                          },
                          label: const Text('Return User Object'),
                          icon: const Icon(Icons.send),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String value, [Color? valueColor]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: valueColor,
                fontWeight: valueColor != null ? FontWeight.w500 : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
