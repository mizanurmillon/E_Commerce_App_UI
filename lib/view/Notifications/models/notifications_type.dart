enum NotificationType {order, delivery, promotion, payment}

class NotificationItem {
  final String title;
  final String message;
  final String time;
  final bool isRead;
  final NotificationType type;

  NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    this.isRead = false,
    required this.type,
  });
}