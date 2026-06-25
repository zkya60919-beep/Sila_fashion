import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class AdminUsersScreen extends ConsumerWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final mock = ref.read(mockDataProvider);
    final users = mock.registeredUsers;

    return Scaffold(
      appBar: AppBar(
        title: Text('Registered Users (${users.length})'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: users.isEmpty
          ? const Center(child: Text('No registered users yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final u = users[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                      child: Text(u.fullName.substring(0, 1).toUpperCase(),
                          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    ),
                    title: Text(u.fullName),
                    subtitle: Text(u.email),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(DateFormat('MMM dd').format(u.createdAt),
                            style: Theme.of(context).textTheme.bodySmall),
                        const SizedBox(height: 4),
                        Text(u.customerLevel, style: TextStyle(
                            color: u.customerLevel == 'Gold' ? AppColors.warning : AppColors.primary,
                            fontSize: 11, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
