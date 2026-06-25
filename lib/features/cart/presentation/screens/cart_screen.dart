import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../providers/cart_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final cart = ref.watch(cartProvider);
    final notifier = ref.read(cartNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        actions: [
          if (cart.items.isNotEmpty)
            TextButton(onPressed: () => notifier.clearCart(), child: const Text('Clear All')),
        ],
      ),
      body: cart.items.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.shopping_cart_outlined, size: 100, color: AppColors.grey.withValues(alpha: 0.5)),
                const SizedBox(height: 24),
                Text('Your cart is empty', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text('Add items to get started', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary)),
                const SizedBox(height: 24),
                ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Start Shopping')),
              ]),
            )
          : Column(children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
                      ),
                      child: Row(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: 80, height: 80,
                            child: item.productImage.isNotEmpty
                                ? CachedNetworkImage(imageUrl: item.productImage, fit: BoxFit.cover,
                                    errorWidget: (_, _, _) => const Icon(Icons.shopping_bag))
                                : const Icon(Icons.shopping_bag, size: 32),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(item.productName, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text('Size: ${item.size} | Color: ${item.color}', style: Theme.of(context).textTheme.bodySmall),
                            const SizedBox(height: 4),
                            Text('\$${(item.price * item.quantity).toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
                          ]),
                        ),
                        Column(children: [
                          IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20), onPressed: () => notifier.removeFromCart(index)),
                          Container(
                            decoration: BoxDecoration(border: Border.all(color: AppColors.greyMedium), borderRadius: BorderRadius.circular(8)),
                            child: Row(children: [
                              GestureDetector(onTap: () => notifier.updateQuantity(index, item.quantity - 1), child: const Padding(padding: EdgeInsets.all(4), child: Icon(Icons.remove, size: 16))),
                              Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text('${item.quantity}')),
                              GestureDetector(onTap: () => notifier.updateQuantity(index, item.quantity + 1), child: const Padding(padding: EdgeInsets.all(4), child: Icon(Icons.add, size: 16))),
                            ]),
                          ),
                        ]),
                      ]),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -2))],
                ),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Subtotal'), Text('\$${cart.subtotal.toStringAsFixed(2)}')]),
                  const SizedBox(height: 8),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Shipping'), Text(cart.shippingFee == 0 ? 'Free' : '\$${cart.shippingFee.toStringAsFixed(2)}', style: TextStyle(color: cart.shippingFee == 0 ? AppColors.success : null))]),
                  const SizedBox(height: 8),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Tax'), Text('\$${cart.tax.toStringAsFixed(2)}')]),
                  const Divider(height: 24),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Total', style: Theme.of(context).textTheme.titleLarge),
                    Text('\$${cart.total.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 16),
                  SizedBox(width: double.infinity, height: 50, child: ElevatedButton(onPressed: () => context.push('/checkout'), child: const Text('Proceed to Checkout'))),
                ]),
              ),
            ]),
    );
  }
}
