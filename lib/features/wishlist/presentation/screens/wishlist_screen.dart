import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../providers/wishlist_provider.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final wishlist = ref.watch(wishlistProvider);
    final notifier = ref.read(wishlistNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: wishlist.items.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.favorite_outline, size: 100, color: AppColors.grey.withValues(alpha: 0.5)),
                const SizedBox(height: 24),
                Text('Your wishlist is empty', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text('Save items you love for later', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary)),
                const SizedBox(height: 24),
                ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Discover Items')),
              ]),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: wishlist.items.length,
              itemBuilder: (context, index) {
                final item = wishlist.items[index];
                return GestureDetector(
                  onTap: () => context.push('/product/${item.productId}'),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Expanded(
                        child: Stack(children: [
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(color: AppColors.greyLight, borderRadius: const BorderRadius.vertical(top: Radius.circular(12))),
                            child: item.productImage.isNotEmpty
                                ? ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                    child: CachedNetworkImage(imageUrl: item.productImage, fit: BoxFit.cover,
                                        errorWidget: (_, _, _) => const Center(child: Icon(Icons.image))),
                                  )
                                : const Center(child: Icon(Icons.shopping_bag_outlined, size: 48)),
                          ),
                          Positioned(
                            top: 8, right: 8,
                            child: GestureDetector(
                              onTap: () => notifier.removeFromWishlist(item.productId),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 4)]),
                                child: const Icon(Icons.favorite, color: AppColors.secondary, size: 20),
                              ),
                            ),
                          ),
                        ]),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(item.productName, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyMedium),
                          const SizedBox(height: 4),
                          Text('\$${item.price.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        ]),
                      ),
                    ]),
                  ),
                );
              },
            ),
    );
  }
}
