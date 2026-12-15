import 'package:e_commerce_app_ui/utils/app_textstyles.dart';
import 'package:e_commerce_app_ui/view/my_orders/model/order.dart';
import 'package:e_commerce_app_ui/view/my_orders/repositories/order_repository.dart';
import 'package:e_commerce_app_ui/view/my_orders/widget/order_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrderScreen extends StatelessWidget {
  final OrderRepository _repository = OrderRepository();
  MyOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.arrow_back_ios,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          title: Text(
            'My Order',
            style: AppTextStyles.withColor(
              AppTextStyles.h3,
              isDark ? Colors.white : Colors.black,
            ),
          ),
          bottom: TabBar(
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: isDark ? Colors.grey[400] : Colors.grey[600],
            indicatorColor: Theme.of(context).primaryColor,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Active'),
              Tab(text: 'Completed'),
              Tab(text: 'Canceled'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildOrderTab(context),
            _buildOrderTab(context, OrderStatus.active),
            _buildOrderTab(context, OrderStatus.completed),
            _buildOrderTab(context, OrderStatus.canceled),
          ]
        )
      ),
    );
  }

   Widget _buildOrderTab(BuildContext context, [OrderStatus? status]) {
    final orders = _repository.getOrderByStatus(status);
    if (orders.isEmpty) {
      return Center(
        child: Text(
          'No orders found',
          style: AppTextStyles.withColor(
            AppTextStyles.bodyMedium,
            Theme.of(context).brightness == Brightness.dark
                ? Colors.grey[400]!
                : Colors.grey[600]!,
          ),
        ),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) => OrderCard(
        order: orders[index],
        onViewDetails: () {},
      ),
    );
   }

}
