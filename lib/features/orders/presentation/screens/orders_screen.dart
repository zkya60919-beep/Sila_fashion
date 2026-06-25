import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/order_provider.dart';

class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends ConsumerState<OrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(ordersProvider);
    final active = orders.where((o) => !['Delivered', 'Cancelled'].contains(o.status)).toList();
    final completed = orders.where((o) => o.status == 'Delivered').toList();
    final cancelled = orders.where((o) => o.status == 'Cancelled').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        bottom: TabBar(controller: _tabController, tabs: const [Tab(text: 'Active'), Tab(text: 'Completed'), Tab(text: 'Cancelled')]),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildList(active, 'No active orders'),
          _buildList(completed, 'No completed orders'),
          _buildList(cancelled, 'No cancelled orders'),
        ],
      ),
    );
  }

  Widget _buildList(List orders, String emptyMsg) {
    if (orders.isEmpty) {
      return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.shopping_bag_outlined, size: 80, color: AppColors.grey.withValues(alpha: 0.5)),
        const SizedBox(height: 16),
        Text(emptyMsg, style: Theme.of(context).textTheme.headlineSmall),
      ]));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        final color = _getStatusColor(order.status);
        return GestureDetector(
          onTap: () => context.push('/order/${order.id}'),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('ORD-${order.id.substring(0, 8).toUpperCase()}', style: const TextStyle(fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                  child: Text(order.status, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
                ),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                const Icon(Icons.calendar_today, size: 16, color: AppColors.grey),
                const SizedBox(width: 4),
                Text('${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(width: 16),
                Text('${order.items.length} item(s)', style: Theme.of(context).textTheme.bodySmall),
              ]),
              const Divider(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Total'),
                Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
              ]),
            ]),
          ),
        );
      },
    );
  }

  Color _getStatusColor(String s) {
    switch (s) {
      case 'Pending': return AppColors.warning;
      case 'Confirmed': case 'Processing': return AppColors.info;
      case 'Shipped': return AppColors.secondary;
      case 'Delivered': return AppColors.success;
      case 'Cancelled': return AppColors.error;
      default: return AppColors.grey;
    }
  }
}
