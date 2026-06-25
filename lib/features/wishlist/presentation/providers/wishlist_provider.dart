import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/mock_data_service.dart';
import '../../../../shared/models/wishlist_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final wishlistProvider = Provider<WishlistModel>((ref) {
  ref.watch(wishlistRefreshProvider);
  return ref.read(mockDataProvider).getWishlist();
});

final wishlistRefreshProvider = StateProvider<int>((ref) => 0);

class WishlistNotifier {
  final MockDataService _mock;
  final Ref _ref;

  WishlistNotifier(this._mock, this._ref);

  void addToWishlist(WishlistItem item) {
    _mock.addToWishlist(item);
    _ref.read(wishlistRefreshProvider.notifier).state++;
  }

  void removeFromWishlist(String productId) {
    _mock.removeFromWishlist(productId);
    _ref.read(wishlistRefreshProvider.notifier).state++;
  }

  bool isInWishlist(String productId) {
    return _mock.isInWishlist(productId);
  }
}

final wishlistNotifierProvider = Provider<WishlistNotifier>((ref) {
  return WishlistNotifier(ref.read(mockDataProvider), ref);
});
