import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../providers/product_provider.dart';

class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final category = GoRouterState.of(context).uri.queryParameters['category'];
    final params = <String, dynamic>{};
    if (category != null) params['category'] = category;
    final products = ref.watch(productsProvider(params));

    return Scaffold(
      appBar: AppBar(title: Text(category ?? 'Products')),
      body: products.isEmpty
          ? const Center(child: Text('No products'))
          : GridView.builder(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 12, mainAxisSpacing: 12),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index];
              final hasDiscount = p.discountPrice != null && p.discountPrice! < p.price;
              return GestureDetector(
                onTap: () => context.push('/product/${p.id}'),
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(color: AppColors.greyLight, borderRadius: const BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusM))),
                          child: p.images.isNotEmpty
                              ? ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusM)),
                                  child: CachedNetworkImage(imageUrl: p.images.first, fit: BoxFit.cover, width: double.infinity,
                                    placeholder: (_, _) => const Center(child: CircularProgressIndicator()),
                                    errorWidget: (_, _, _) => const Center(child: Icon(Icons.image)),
                                  ),
                                )
                              : const Center(child: Icon(Icons.shopping_bag_outlined, size: 48)),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyMedium),
                            const SizedBox(height: 4),
                            if (hasDiscount)
                              Row(children: [
                                Text('\$${p.discountPrice!.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                                const SizedBox(width: 4),
                                Text('\$${p.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 12, decoration: TextDecoration.lineThrough, color: AppColors.grey)),
                              ])
                            else
                              Text('\$${p.price.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }
}
