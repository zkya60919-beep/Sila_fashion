import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/mock_data_service.dart';
import '../../../../shared/models/cart_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final cartProvider = Provider<CartModel>((ref) {
  ref.watch(cartRefreshProvider);
  return ref.read(mockDataProvider).getCart();
});

final cartRefreshProvider = StateProvider<int>((ref) => 0);

class CartNotifier {
  final MockDataService _mock;
  final Ref _ref;

  CartNotifier(this._mock, this._ref);

  void addToCart(CartItem item) {
    _mock.addToCart(item);
    _ref.read(cartRefreshProvider.notifier).state++;
  }

  void removeFromCart(int index) {
    _mock.removeFromCart(index);
    _ref.read(cartRefreshProvider.notifier).state++;
  }

  void updateQuantity(int index, int quantity) {
    _mock.updateCartQuantity(index, quantity);
    _ref.read(cartRefreshProvider.notifier).state++;
  }

  void clearCart() {
    _mock.clearCart();
    _ref.read(cartRefreshProvider.notifier).state++;
  }

  int get itemCount => _mock.getCart().items.length;
}

final cartNotifierProvider = Provider<CartNotifier>((ref) {
  return CartNotifier(ref.read(mockDataProvider), ref);
});
