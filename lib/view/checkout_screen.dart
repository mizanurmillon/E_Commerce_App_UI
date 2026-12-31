import 'package:e_commerce_app_ui/utils/app_textstyles.dart';
import 'package:e_commerce_app_ui/view/order_confirmation_screen.dart';
import 'package:e_commerce_app_ui/view/widget/address_card.dart';
import 'package:e_commerce_app_ui/view/widget/checkout_button_bar.dart';
import 'package:e_commerce_app_ui/view/widget/order_summary_card.dart';
import 'package:e_commerce_app_ui/view/widget/payment_method_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          'Checkout',
          style: AppTextStyles.withColor(
            AppTextStyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(context, 'Shipping Address'),
            SizedBox(height: 16),
            AddressCard(),
            SizedBox(height: 24),
            _buildSectionTitle(context, 'Payment Method'),
            SizedBox(height: 16),
            PaymentMethodCard(),
            SizedBox(height: 24),
            _buildSectionTitle(context, 'Order Summary'),
            SizedBox(height: 16),
            OrderSummaryCard(),
          ],
        ),
      ),
      bottomNavigationBar: CheckoutButtonBar(
        total: 662.00,
        onPressed: () {
          final orderNumber = 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
          Get.to(() => OrderConfirmationScreen(
              orderNumber: orderNumber,
              total: 662.00
          ));
        },
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: AppTextStyles.withColor(
        AppTextStyles.h3,
        Theme.of(context).textTheme.bodyLarge!.color!,
      ),
    );
  }
}
