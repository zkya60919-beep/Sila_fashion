import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final auth = ref.watch(authNotifierProvider);
    final mock = ref.read(mockDataProvider);

    final totalProducts = mock.getProducts().length;
    final totalUsers = mock.registeredUsers.length;
    final totalOrders = mock.allOrders.length;
    final totalRevenue = mock.totalRevenue;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box),
            tooltip: 'Add Product',
            onPressed: () => context.push('/admin/add-product'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authNotifierProvider.notifier).logout(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome, ${auth.user?.fullName ?? 'Admin'}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Row(
              children: [
                _statCard(context, 'Products', '$totalProducts', Icons.inventory_2, AppColors.primary),
                const SizedBox(width: 12),
                _statCard(context, 'Users', '$totalUsers', Icons.people, AppColors.secondary),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _statCard(context, 'Orders', '$totalOrders', Icons.shopping_bag, AppColors.info),
                const SizedBox(width: 12),
                _statCard(context, 'Revenue', '\$${totalRevenue.toStringAsFixed(0)}', Icons.attach_money, AppColors.success),
              ],
            ),
            const SizedBox(height: 24),
            Text('Quick Actions', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _actionTile(context, Icons.inventory_2, 'Manage Products', () => context.push('/admin/products')),
            _actionTile(context, Icons.people, 'View Users', () => context.push('/admin/users')),
            _actionTile(context, Icons.shopping_bag, 'View Orders', () => context.push('/admin/orders')),
            _actionTile(context, Icons.attach_money, 'Revenue Report', () => context.push('/admin/revenue')),
          ],
        ),
      ),
    );
  }

  Widget _statCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(title, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _actionTile(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: AppColors.primary.withValues(alpha: 0.1), child: Icon(icon, color: AppColors.primary)),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
        onTap: onTap,
      ),
    );
  }
}
