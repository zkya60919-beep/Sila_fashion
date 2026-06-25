import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/mock_data_service.dart';
import '../../../../shared/models/order_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final ordersProvider = Provider<List<OrderModel>>((ref) {
  ref.watch(ordersRefreshProvider);
  return ref.read(mockDataProvider).getOrders();
});

final ordersRefreshProvider = StateProvider<int>((ref) => 0);

final orderDetailProvider = Provider.family<OrderModel?, String>(
  (ref, orderId) {
    final orders = ref.read(mockDataProvider).getOrders();
    try {
      return orders.firstWhere((o) => o.id == orderId);
    } catch (_) {
      return null;
    }
  },
);

class OrderNotifier {
  final MockDataService _mock;
  final Ref _ref;

  OrderNotifier(this._mock, this._ref);

  OrderModel createOrder({
    required String paymentMethod,
    required Address shippingAddress,
  }) {
    final order = _mock.createOrder(
      paymentMethod: paymentMethod,
      shippingAddress: shippingAddress,
    );
    _ref.read(ordersRefreshProvider.notifier).state++;
    return order;
  }
}

final orderNotifierProvider = Provider<OrderNotifier>((ref) {
  return OrderNotifier(ref.read(mockDataProvider), ref);
});
