import 'package:e_commerce_app_ui/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class CheckoutButtonBar extends StatelessWidget {
  final double total;
  final VoidCallback onPressed;
  const CheckoutButtonBar({super.key, required this.total, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withOpacity(0.05)
                    : Colors.grey.withOpacity(0.1),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                  'Place Order (\$${total.toStringAsFixed(2)})',
                style: AppTextStyles.withColor(
                  AppTextStyles.buttonMedium,
                  Colors.white
                ),
              )
          ),
        )
    );
  }
}