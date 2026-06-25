import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../providers/product_provider.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../wishlist/presentation/providers/wishlist_provider.dart';
import '../../../../shared/models/cart_model.dart';
import '../../../../shared/models/wishlist_model.dart';

class ProductDetailsScreen extends ConsumerStatefulWidget {
  final String productId;
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  ConsumerState<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  String? selectedSize;
  String? selectedColor;
  int quantity = 1;
  int _imgIndex = 0;

  @override
  Widget build(BuildContext context) {
    final product = ref.watch(productDetailProvider(widget.productId));

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Product Details')),
        body: const Center(child: Text('Product not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          Consumer(builder: (context, ref, _) {
            final inWishlist = ref.watch(wishlistProvider).items.any((i) => i.productId == widget.productId);
            return IconButton(
              icon: Icon(inWishlist ? Icons.favorite : Icons.favorite_border, color: inWishlist ? AppColors.secondary : null),
              onPressed: () {
                if (inWishlist) {
                  ref.read(wishlistNotifierProvider).removeFromWishlist(product.id);
                } else {
                  ref.read(wishlistNotifierProvider).addToWishlist(WishlistItem(
                        productId: product.id, productName: product.name, productImage: product.images.isNotEmpty ? product.images.first : '',
                        price: product.discountPrice ?? product.price, addedAt: DateTime.now(),
                      ));
                }
              },
            );
          }),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Column(children: [
              SizedBox(
                height: 350, width: double.infinity,
                child: product.images.isNotEmpty
                    ? PageView.builder(
                        itemCount: product.images.length,
                        onPageChanged: (i) => setState(() => _imgIndex = i),
                        itemBuilder: (_, i) => CachedNetworkImage(
                          imageUrl: product.images[i], fit: BoxFit.cover,
                          placeholder: (_, _) => const Center(child: CircularProgressIndicator()),
                          errorWidget: (_, _, _) => const Center(child: Icon(Icons.image, size: 64)),
                        ),
                      )
                    : const Center(child: Icon(Icons.shopping_bag_outlined, size: 80, color: AppColors.grey)),
              ),
              if (product.images.length > 1)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(
                    product.images.length,
                    (i) => Container(width: 8, height: 8, margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(shape: BoxShape.circle, color: i == _imgIndex ? AppColors.primary : AppColors.greyMedium)),
                  )),
                ),
            ]),

            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (product.brand.isNotEmpty)
                  Text(product.brand.toUpperCase(), style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary, letterSpacing: 1.2)),
                const SizedBox(height: 4),
                Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Row(children: [
                  if (product.discountPrice != null) ...[
                    Text('\$${product.discountPrice!.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Text('\$${product.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.bodyLarge?.copyWith(decoration: TextDecoration.lineThrough, color: AppColors.grey)),
                  ] else
                    Text('\$${product.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  RatingBar.builder(
                    initialRating: product.rating, minRating: 1, direction: Axis.horizontal, allowHalfRating: true,
                    itemCount: 5, itemSize: 20, ignoreGestures: true,
                    itemBuilder: (_, _) => const Icon(Icons.star, color: AppColors.warning),
                    onRatingUpdate: (_) {},
                  ),
                  const SizedBox(width: 8),
                  Text('(${product.reviewCount} reviews)'),
                  const SizedBox(width: 16),
                  Text('${product.soldCount} sold'),
                ]),
                const SizedBox(height: 20),
                Text(product.stockQuantity > 0 ? 'In Stock (${product.stockQuantity})' : 'Out of Stock',
                    style: TextStyle(color: product.stockQuantity > 0 ? AppColors.success : AppColors.error, fontWeight: FontWeight.w600)),
                const SizedBox(height: 20),

                if (product.sizes.isNotEmpty) ...[
                  const Text('Select Size'), const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 8, children: product.sizes.map((s) {
                    final sel = selectedSize == s;
                    return GestureDetector(
                      onTap: () => setState(() => selectedSize = s),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: sel ? AppColors.primary : AppColors.greyLight,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                          border: Border.all(color: sel ? AppColors.primary : AppColors.greyMedium),
                        ),
                        child: Text(s, style: TextStyle(color: sel ? AppColors.white : AppColors.textPrimary)),
                      ),
                    );
                  }).toList()),
                  const SizedBox(height: 20),
                ],

                if (product.colors.isNotEmpty) ...[
                  const Text('Select Color'), const SizedBox(height: 8),
                  Wrap(spacing: 12, children: product.colors.map((c) {
                    final sel = selectedColor == c;
                    return GestureDetector(
                      onTap: () => setState(() => selectedColor = c),
                      child: Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: _getColor(c), shape: BoxShape.circle,
                          border: Border.all(color: sel ? AppColors.primary : Colors.transparent, width: 3),
                        ),
                        child: sel ? const Icon(Icons.check, color: AppColors.white, size: 20) : null,
                      ),
                    );
                  }).toList()),
                  const SizedBox(height: 20),
                ],

                const Text('Quantity'), const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(border: Border.all(color: AppColors.greyMedium), borderRadius: BorderRadius.circular(8)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.remove), onPressed: quantity > 1 ? () => setState(() => quantity--) : null),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text('$quantity', style: Theme.of(context).textTheme.titleMedium)),
                    IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => quantity++)),
                  ]),
                ),
                const SizedBox(height: 24),
                const Text('Description'), const SizedBox(height: 8),
                Text(product.description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary, height: 1.6)),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity, height: 50,
                  child: ElevatedButton(
                    onPressed: product.stockQuantity > 0 ? () {
                      ref.read(cartNotifierProvider).addToCart(CartItem(
                        productId: product.id, productName: product.name,
                        productImage: product.images.isNotEmpty ? product.images.first : '',
                        price: product.discountPrice ?? product.price,
                        quantity: quantity, size: selectedSize ?? 'Default', color: selectedColor ?? 'Default',
                      ));
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
                    } : null,
                    child: const Text('Add to Cart'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity, height: 50,
                  child: OutlinedButton(onPressed: () {
                    try {
                      ref.read(cartNotifierProvider).addToCart(CartItem(
                        productId: product.id, productName: product.name,
                        productImage: product.images.isNotEmpty ? product.images.first : '',
                        price: product.discountPrice ?? product.price,
                        quantity: quantity, size: selectedSize ?? 'Default', color: selectedColor ?? 'Default',
                      ));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('✓ Checkout'), duration: Duration(seconds: 1)),
                      );
                      context.go('/checkout');
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: $e')),
                      );
                    }
                  }, child: const Text('Buy Now')),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColor(String c) {
    switch (c.toLowerCase()) {
      case 'black': return Colors.black;
      case 'white': return Colors.white;
      case 'red': return Colors.red;
      case 'blue': return Colors.blue;
      case 'navy': return const Color(0xFF000080);
      case 'green': return Colors.green;
      case 'pink': return Colors.pink;
      case 'grey': case 'gray': return Colors.grey;
      case 'gold': return const Color(0xFFFFD700);
      case 'silver': return const Color(0xFFC0C0C0);
      case 'rose gold': return const Color(0xFFB76E79);
      case 'champagne': return const Color(0xFFF7E7CE);
      case 'brown': case 'tan': case 'camel': return const Color(0xFF8B4513);
      case 'beige': return const Color(0xFFF5F5DC);
      case 'cream': case 'ivory': return const Color(0xFFFFFDD0);
      case 'sage': return const Color(0xFF87AE73);
      case 'lavender': return const Color(0xFFC4AECF);
      case 'burgundy': return const Color(0xFF800020);
      case 'emerald': return const Color(0xFF50C878);
      case 'olive': return const Color(0xFF808000);
      case 'coral': return const Color(0xFFFF7F50);
      case 'blush': case 'dusty rose': return const Color(0xFFD4918D);
      case 'charcoal': return const Color(0xFF36454F);
      case 'khaki': return const Color(0xFFC3B091);
      default: return Colors.grey;
    }
  }
}
