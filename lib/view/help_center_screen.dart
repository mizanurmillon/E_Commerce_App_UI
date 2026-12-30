import 'package:e_commerce_app_ui/utils/app_textstyles.dart';
import 'package:e_commerce_app_ui/view/widget/contact_support_section.dart';
import 'package:e_commerce_app_ui/view/widget/help_categories_section.dart';
import 'package:e_commerce_app_ui/view/widget/popular_questions_section.dart';
import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text('Help Center',
          style: AppTextStyles.withColor(
            AppTextStyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildScreenBar(context, isDark),
            SizedBox(height: 24),
            PopularQuestionsSection(),
            SizedBox(height: 24),
            HelpCategoriesSection(),
            SizedBox(height: 20),
            ContactSupportSection(),
          ]
        )
      )
    );
  }

  Widget _buildScreenBar(BuildContext context, bool isDark) {
    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          )
        ]
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for help topics',
          hintStyle: AppTextStyles.withColor(
            AppTextStyles.bodyMedium,
            isDark ? Colors.grey[400]! : Colors.grey[600]!,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: isDark ? Colors.grey[400]! : Colors.grey[600]!,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Theme.of(context).cardColor,
        )
      )
    );
  }
}