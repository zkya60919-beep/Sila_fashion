import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class AdminRevenueScreen extends ConsumerWidget {
  const AdminRevenueScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final mock = ref.read(mockDataProvider);
    final orders = mock.allOrders;
    final totalRevenue = mock.totalRevenue;
    final totalOrders = orders.length;
    final avgOrder = totalOrders > 0 ? totalRevenue / totalOrders : 0.0;

    final delivered = orders.where((o) => o.status == 'Delivered').length;
    final pending = orders.where((o) => o.status == 'Pending').length;
    final cancelled = orders.where((o) => o.status == 'Cancelled').length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Revenue Report'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text('Total Revenue', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('\$${totalRevenue.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                _miniStat('Orders', '$totalOrders', AppColors.primary),
                const SizedBox(width: 12),
                _miniStat('Avg Order', '\$${avgOrder.toStringAsFixed(0)}', AppColors.secondary),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _miniStat('Delivered', '$delivered', AppColors.success),
                const SizedBox(width: 12),
                _miniStat('Pending', '$pending', AppColors.warning),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _miniStat('Cancelled', '$cancelled', AppColors.error),
                const SizedBox(width: 12),
                _miniStat('Products', '${mock.getProducts().length}', AppColors.info),
              ],
            ),
            const SizedBox(height: 24),
            Text('Recent Orders', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            if (orders.isEmpty)
              const Center(child: Text('No orders yet'))
            else
              ...orders.take(5).map((o) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text('Order #${o.id}'),
                  subtitle: Text('${o.items.length} items'),
                  trailing: Text('\$${o.total.toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              )),
          ],
        ),
      ),
    );
  }

  Widget _miniStat(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
