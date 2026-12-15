import 'package:e_commerce_app_ui/view/my_orders/model/order.dart';

class OrderRepository {
  List<Order> getOrders() {
    return [
      Order(
        orderNumber: '123456',
        itemsCount: 3,
        totalAmount: 150.0,
        status: OrderStatus.active,
        orderDate: DateTime.now().subtract(Duration(days: 1)),
        imageUrl: 'assets/images/shoe.jpg',
      ),
      Order(
        orderNumber: '165456',
        itemsCount: 2,
        totalAmount: 100.0,
        status: OrderStatus.completed,
        orderDate: DateTime.now().subtract(Duration(days: 2)),
        imageUrl: 'assets/images/shoe2.jpg',
      ),
      Order(
        orderNumber: '456123',
        itemsCount: 4,
        totalAmount: 550.0,
        status: OrderStatus.active,
        orderDate: DateTime.now().subtract(Duration(days: 3)),
        imageUrl: 'assets/images/shoes2.jpg',
      ),
      Order(
        orderNumber: '523522',
        itemsCount: 1,
        totalAmount: 50.0,
        status: OrderStatus.canceled,
        orderDate: DateTime.now().subtract(Duration(days: 3)),
        imageUrl: 'assets/images/laptop.jpg',
      ),
    ];
  }

  List<Order> getOrdes() => getOrders();

  List<Order> getOrderByStatus(OrderStatus? status) {
    if (status == null) {
      return getOrders();
    }
    return getOrders().where((order) => order.status == status).toList();
  }
}