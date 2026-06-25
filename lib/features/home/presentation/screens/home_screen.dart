import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../products/presentation/providers/product_provider.dart';
import '../../../../shared/models/product_model.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).appName, style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () => context.push('/search')),
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () => context.push('/notifications')),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(allProductsProvider);
        },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroBanner(context),
                _buildCategoriesSection(context),
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text('Women\'s Collection', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                ),
                _buildSection(context, ref, title: 'Watches', params: {'category': 'Watches', 'gender': 'women'}),
                _buildSection(context, ref, title: 'Glasses', params: {'category': 'Glasses', 'gender': 'women'}),
                _buildSection(context, ref, title: 'Pants', params: {'category': 'Pants', 'gender': 'women'}),
                _buildSection(context, ref, title: 'Tops', params: {'category': 'Tops', 'gender': 'women'}),
                _buildSection(context, ref, title: 'Dresses', params: {'category': 'Dresses', 'gender': 'women'}),
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text('Men\'s Collection', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                ),
                _buildSection(context, ref, title: 'Men\'s Clothing', params: {'category': 'Men', 'gender': 'men'}),
                const SizedBox(height: 24),
              ],
            ),
          ),
      ),
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      height: 200,
      margin: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(AppDimensions.radiusL)),
      child: Stack(
        children: [
          Positioned(
            right: -30, bottom: -30,
            child: Container(width: 180, height: 180, decoration: BoxDecoration(color: AppColors.secondary.withValues(alpha: 0.15), shape: BoxShape.circle)),
          ),
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('New Collection', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('Discover the latest trends', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.white.withValues(alpha: 0.9))),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.push('/products'),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.white, foregroundColor: AppColors.primary),
                  child: const Text('Shop Now'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection(BuildContext context) {
    final categories = [
      {'name': 'Watches', 'icon': Icons.watch, 'color': AppColors.primary},
      {'name': 'Glasses', 'icon': Icons.remove_red_eye, 'color': AppColors.secondary},
      {'name': 'Pants', 'icon': Icons.accessibility_new, 'color': AppColors.info},
      {'name': 'Tops', 'icon': Icons.woman, 'color': AppColors.warning},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
          child: Text(AppLocalizations.of(context).categories, style: Theme.of(context).textTheme.headlineSmall),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              return GestureDetector(
                onTap: () => context.push('/products?category=${cat['name']}'),
                child: Container(
                  width: 80, margin: const EdgeInsets.only(right: 12),
                  child: Column(
                    children: [
                      Container(
                        width: 60, height: 60,
                        decoration: BoxDecoration(color: (cat['color'] as Color).withValues(alpha: 0.1), shape: BoxShape.circle),
                        child: Icon(cat['icon'] as IconData, color: cat['color'] as Color, size: 28),
                      ),
                      const SizedBox(height: 8),
                      Text(cat['name'] as String, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, WidgetRef ref, {required String title, required Map<String, dynamic> params}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(AppDimensions.paddingM, AppDimensions.paddingL, AppDimensions.paddingM, AppDimensions.paddingS),
          child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
        ),
        SizedBox(
          height: 250,
          child: _buildProductList(context, ref, params),
        ),
      ],
    );
  }

  Widget _buildProductList(BuildContext context, WidgetRef ref, Map<String, dynamic> params) {
    final products = ref.watch(productsProvider(params));
    if (products.isEmpty) return const SizedBox(height: 200, child: Center(child: Text('No products')));
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      itemCount: products.length,
      itemBuilder: (context, index) => _ProductCard(product: products[index]),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductModel product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final hasDiscount = product.discountPrice != null && product.discountPrice! < product.price;

    return GestureDetector(
      onTap: () => context.push('/product/${product.id}'),
      child: Container(
        width: 160, margin: const EdgeInsets.only(right: AppDimensions.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 160,
              decoration: BoxDecoration(color: AppColors.greyLight, borderRadius: BorderRadius.circular(AppDimensions.radiusM)),
              child: product.images.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                      child: CachedNetworkImage(
                        imageUrl: product.images.first, fit: BoxFit.cover, width: double.infinity,
                        placeholder: (_, _) => const Center(child: CircularProgressIndicator()),
                        errorWidget: (_, _, _) => const Center(child: Icon(Icons.shopping_bag_outlined, size: 48)),
                      ),
                    )
                  : const Center(child: Icon(Icons.shopping_bag_outlined, size: 48, color: AppColors.grey)),
            ),
            const SizedBox(height: 8),
            Text(product.name, style: Theme.of(context).textTheme.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            if (hasDiscount)
              Row(children: [
                Text('\$${product.discountPrice!.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                Text('\$${product.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.bodySmall?.copyWith(decoration: TextDecoration.lineThrough, color: AppColors.grey)),
              ])
            else
              Text('\$${product.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.star, size: 14, color: AppColors.warning),
              const SizedBox(width: 2),
              Text(product.rating.toStringAsFixed(1), style: Theme.of(context).textTheme.bodySmall),
            ]),
          ],
        ),
      ),
    );
  }
}
