import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/models/category_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final categoriesProvider = Provider<List<CategoryModel>>((ref) {
  ref.watch(categoriesRefreshProvider);
  return ref.read(mockDataProvider).getCategories();
});

final categoriesRefreshProvider = StateProvider<int>((ref) => 0);
