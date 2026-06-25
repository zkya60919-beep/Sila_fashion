import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/product_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = Provider.family<List<ProductModel>, String>((ref, query) {
  if (query.isEmpty) return [];
  final mock = ref.read(mockDataProvider);
  return mock.searchProducts(query);
});
