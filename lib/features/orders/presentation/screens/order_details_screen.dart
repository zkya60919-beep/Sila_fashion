import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/order_provider.dart';

class OrderDetailsScreen extends ConsumerWidget {
  final String orderId;
  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, ref) {
    final order = ref.watch(orderDetailProvider(orderId));

    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: order == null
          ? const Center(child: Text('Order not found'))
          : SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Status Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('ORD-${order.id.substring(0, 8).toUpperCase()}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                      child: Text(order.status, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Text('Total: \$${order.total.toStringAsFixed(2)}', style: TextStyle(color: Colors.white.withValues(alpha: 0.9))),
                ]),
              ),
              const SizedBox(height: 24),

              // Items
              const Text('Order Items', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...order.items.map((item) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
                ),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(item.productName, style: const TextStyle(fontWeight: FontWeight.w500)),
                    Text('Size: ${item.size} | Qty: ${item.quantity}', style: Theme.of(context).textTheme.bodySmall),
                  ])),
                  Text('\$${(item.price * item.quantity).toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                ]),
              )),
              const SizedBox(height: 24),

              // Summary
              const Text('Payment Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(children: [
                  _summaryRow('Subtotal', '\$${order.subtotal.toStringAsFixed(2)}'),
                  _summaryRow('Shipping', order.shippingFee == 0 ? 'Free' : '\$${order.shippingFee.toStringAsFixed(2)}'),
                  _summaryRow('Tax', '\$${order.tax.toStringAsFixed(2)}'),
                  const Divider(height: 24),
                  _summaryRow('Total', '\$${order.total.toStringAsFixed(2)}', bold: true),
                ]),
              ),
            ]),
          ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: bold ? const TextStyle(fontWeight: FontWeight.bold) : null),
        Text(value, style: bold ? const TextStyle(fontWeight: FontWeight.bold) : null),
      ]),
    );
  }
}
