import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/mock_data_service.dart';
import '../../../../shared/models/notification_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final notificationsProvider = Provider<List<NotificationModel>>((ref) {
  ref.watch(notificationsRefreshProvider);
  return ref.read(mockDataProvider).getNotifications();
});

final notificationsRefreshProvider = StateProvider<int>((ref) => 0);

final unreadCountProvider = Provider<int>((ref) {
  ref.watch(notificationsRefreshProvider);
  return ref.read(mockDataProvider).unreadCount;
});

class NotificationNotifier {
  final MockDataService _mock;
  final Ref _ref;

  NotificationNotifier(this._mock, this._ref);

  void markAsRead(String id) {
    _mock.markNotificationRead(id);
    _ref.read(notificationsRefreshProvider.notifier).state++;
  }

  void markAllAsRead() {
    _mock.markAllNotificationsRead();
    _ref.read(notificationsRefreshProvider.notifier).state++;
  }
}

final notificationNotifierProvider = Provider<NotificationNotifier>((ref) {
  return NotificationNotifier(ref.read(mockDataProvider), ref);
});
