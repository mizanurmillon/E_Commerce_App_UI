import 'package:e_commerce_app_ui/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class CategoryChips extends StatefulWidget {
  const CategoryChips({super.key});

  @override
  State<CategoryChips> createState() => _CategoryChipsState();
}

class _CategoryChipsState extends State<CategoryChips> {
  int selectedCategory = 0;
  final categories = ['All', 'Men', 'Women', 'Kids', 'Shoes', 'Accessories'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: List.generate(
            categories.length,
            (index) => Padding(
              padding: EdgeInsets.only(right: 12),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: ChoiceChip(
                  label: Text(
                    categories[index],
                    style: AppTextStyles.withColor(
                      selectedCategory == index
                          ? AppTextStyles.withWeight(
                              AppTextStyles.bodySmall,
                              FontWeight.w600,
                            )
                          : AppTextStyles.bodySmall,
                      selectedCategory == index
                          ? Colors.white
                          : isDark
                          ? Colors.grey[300]!
                          : Colors.grey[600]!,
                    ),
                  ),
                  selected: selectedCategory == index,
                  selectedColor: Theme.of(context).primaryColor,
                  onSelected: (bool selected) {
                    setState(() {
                      selectedCategory = selected ? index : selectedCategory;
                    });
                  },
                  backgroundColor: isDark
                      ? Colors.grey[800]!
                      : Colors.grey[100]!,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: selectedCategory == index ? 2 : 0,
                  pressElevation: 0,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  labelPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  side: BorderSide(
                    color: selectedCategory == index ?
                        Colors.transparent : isDark ? Colors.grey[700]! : Colors.grey[300]!,
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
