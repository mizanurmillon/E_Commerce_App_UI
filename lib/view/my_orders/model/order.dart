enum OrderStatus {active, completed, canceled}

class Order {
  final String orderNumber;
  final int itemsCount;
  final double totalAmount;
  final OrderStatus status;
  final DateTime orderDate;
  final String imageUrl;

  Order({
    required this.orderNumber,
    required this.itemsCount,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    required this.imageUrl,
  });

  String get statusString => status.name;
}