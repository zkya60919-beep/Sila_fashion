import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/notification_provider.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final notifications = ref.watch(notificationsProvider);
    final notifier = ref.read(notificationNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (notifications.isNotEmpty)
            TextButton(
              onPressed: () => notifier.markAllAsRead(),
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: notifications.isEmpty
          ? Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.notifications_none, size: 100, color: AppColors.grey.withValues(alpha: 0.5)),
                const SizedBox(height: 24),
                Text('No notifications yet', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text('You\'ll see updates here', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary)),
              ]),
            )
          : ListView.separated(
              itemCount: notifications.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final n = notifications[index];
                final isUnread = !n.isRead;
                return Container(
                  color: isUnread ? AppColors.primary.withValues(alpha: 0.05) : null,
                  child: ListTile(
                    leading: Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: _iconColor(n.type).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(_iconData(n.type), color: _iconColor(n.type)),
                    ),
                    title: Text(n.title, style: TextStyle(fontWeight: isUnread ? FontWeight.bold : FontWeight.normal)),
                    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const SizedBox(height: 4),
                      Text(n.body, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 4),
                      Text(_timeAgo(n.createdAt), style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary)),
                    ]),
                    trailing: isUnread ? Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary)) : null,
                    onTap: () {
                      if (isUnread) notifier.markAsRead(n.id);
                    },
                  ),
                );
              },
            ),
    );
  }

  IconData _iconData(String type) {
    switch (type) {
      case 'order': return Icons.receipt_long;
      case 'offer': return Icons.local_offer;
      case 'delivery': return Icons.local_shipping;
      default: return Icons.notifications;
    }
  }

  Color _iconColor(String type) {
    switch (type) {
      case 'order': return AppColors.primary;
      case 'offer': return AppColors.secondary;
      case 'delivery': return AppColors.success;
      default: return AppColors.info;
    }
  }

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM dd, yyyy').format(dt);
  }
}
