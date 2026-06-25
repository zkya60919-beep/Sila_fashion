import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class AdminOrdersScreen extends ConsumerWidget {
  const AdminOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final mock = ref.read(mockDataProvider);
    final orders = mock.allOrders;

    return Scaffold(
      appBar: AppBar(
        title: Text('Orders (${orders.length})'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final o = orders[index];
                final color = _getStatusColor(o.status);
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: color.withValues(alpha: 0.1),
                      child: Icon(_getStatusIcon(o.status), color: color, size: 20),
                    ),
                    title: Text('Order #${o.id}'),
                    subtitle: Text('${o.items.length} items | ${DateFormat('MMM dd, yyyy').format(o.createdAt)}'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('\$${o.total.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(o.status, style: TextStyle(color: color, fontSize: 11)),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Color _getStatusColor(String s) {
    switch (s) {
      case 'Pending': return AppColors.warning;
      case 'Processing': return AppColors.info;
      case 'Shipped': return AppColors.secondary;
      case 'Delivered': return AppColors.success;
      case 'Cancelled': return AppColors.error;
      default: return AppColors.grey;
    }
  }

  IconData _getStatusIcon(String s) {
    switch (s) {
      case 'Pending': return Icons.schedule;
      case 'Processing': return Icons.autorenew;
      case 'Shipped': return Icons.local_shipping;
      case 'Delivered': return Icons.check_circle;
      case 'Cancelled': return Icons.cancel;
      default: return Icons.receipt;
    }
  }
}
