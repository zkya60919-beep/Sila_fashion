import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../shared/models/order_model.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  String _paymentMethod = 'Credit Card';
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: cart.items.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.shopping_cart_outlined, size: 80, color: AppColors.grey),
                const SizedBox(height: 16),
                const Text('Your cart is empty'),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Continue Shopping')),
              ]),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order Summary', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...cart.items.map((item) => Container(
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
                  const SizedBox(height: 16),

                  const Divider(),
                  _summaryRow('Subtotal', '\$${cart.subtotal.toStringAsFixed(2)}'),
                  _summaryRow('Shipping', cart.shippingFee == 0 ? 'Free' : '\$${cart.shippingFee.toStringAsFixed(2)}'),
                  _summaryRow('Tax', '\$${cart.tax.toStringAsFixed(2)}'),
                  const Divider(),
                  _summaryRow('Total', '\$${cart.total.toStringAsFixed(2)}', bold: true),
                  const SizedBox(height: 24),

                  Text('Payment Method', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  RadioGroup<String>(
                    groupValue: _paymentMethod,
                    onChanged: (String? v) {
                      if (v != null) setState(() => _paymentMethod = v);
                    },
                    child: Column(
                      children: [
                        _paymentOption('Credit Card', Icons.credit_card),
                        _paymentOption('Mobile Wallet', Icons.phone_android),
                        _paymentOption('Cash On Delivery', Icons.money),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity, height: 50,
                    child: ElevatedButton(
                      onPressed: _isProcessing ? null : () => _placeOrder(cartNotifier),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isProcessing
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Place Order', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: bold ? const TextStyle(fontWeight: FontWeight.bold, fontSize: 16) : null),
        Text(value, style: bold ? const TextStyle(fontWeight: FontWeight.bold, fontSize: 16) : null),
      ]),
    );
  }

  Widget _paymentOption(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: RadioListTile<String>(
        title: Row(children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 8),
          Text(title),
        ]),
        value: title,
        activeColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
      ),
    );
  }

  Future<void> _placeOrder(CartNotifier cartNotifier) async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2));

    final mock = ref.read(mockDataProvider);
    mock.createOrder(
      paymentMethod: _paymentMethod,
      shippingAddress: const Address(
        id: 'addr_1',
        fullName: 'Sarah Ahmed',
        phoneNumber: '+20 100 123 4567',
        addressLine1: '123 Main Street',
        city: 'Cairo',
        state: 'Cairo',
        country: 'Egypt',
        zipCode: '11511',
      ),
    );

    setState(() => _isProcessing = false);

    if (mounted) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Order Placed!'),
          content: const Text('Your order has been placed successfully. Thank you for shopping with Sila!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                context.go('/home');
              },
              child: const Text('Continue Shopping'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                context.push('/orders');
              },
              child: const Text('View Orders'),
            ),
          ],
        ),
      );
    }
  }
}
