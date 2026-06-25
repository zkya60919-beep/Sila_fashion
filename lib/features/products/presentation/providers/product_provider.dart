import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/product_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final productsProvider = Provider.family<List<ProductModel>, Map<String, dynamic>>(
  (ref, params) {
    final mock = ref.read(mockDataProvider);
    return mock.getProducts(
      category: params['category'],
      gender: params['gender'],
      isFeatured: params['isFeatured'],
      isNewArrival: params['isNewArrival'],
      isBestSeller: params['isBestSeller'],
      isFlashSale: params['isFlashSale'],
    );
  },
);

final allProductsProvider = Provider<List<ProductModel>>((ref) {
  return ref.read(mockDataProvider).getProducts();
});

final productDetailProvider = Provider.family<ProductModel?, String>((ref, id) {
  final products = ref.read(mockDataProvider).getProducts();
  try {
    return products.firstWhere((p) => p.id == id);
  } catch (_) {
    return null;
  }
});
