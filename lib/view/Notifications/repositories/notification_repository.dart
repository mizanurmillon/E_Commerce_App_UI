import 'package:e_commerce_app_ui/view/Notifications/models/notifications_type.dart';

class NotificationRepository {
  List<NotificationItem> getNotifications() {
    return [
      NotificationItem(
        title: 'Order Confirmation',
        message: 'Your order #123456 has been confirmed and is on its way.',
        time: '2 minutes ago',
        isRead: true,
        type: NotificationType.order,
      ),
      NotificationItem(
        title: 'Special Offer',
        message: 'Get 20% off on all products for a limited time.',
        time: '10 minutes ago',
        type: NotificationType.promotion,
      ),
      NotificationItem(
        title: 'Out for Delivery',
        message: 'Your order is out for delivery.',
        time: '2 hours ago',
        isRead: true,
        type: NotificationType.delivery,
      ),
      NotificationItem(
        title: 'Payment Successful',
        message: 'Your payment of \$50.00 has been successful.',
        time: '50 minutes ago',
        type: NotificationType.payment,
      ),
      NotificationItem(
        title: 'Order Received',
        message: 'A new order has been received.',
        time: '1 hour ago',
        isRead: true,
        type: NotificationType.order,
      ),
      NotificationItem(
        title: '10% Discount',
        message: 'Get 10% off on all products for a limited time',
        time: '2 hours ago',
        isRead: true,
        type: NotificationType.promotion,
      ),
    ];
  }
}