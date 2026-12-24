import 'package:expense_tracker/Utils/app_assets.dart';
import 'package:expense_tracker/view/components/Custom_icon_container.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/Utils/app_colors.dart';

class CustomCategoryContainer extends StatelessWidget {
  final String CategoryText;
  final Color? iconColor;
  final String? IconPath;
  const CustomCategoryContainer({super.key, required this.CategoryText, this.iconColor, this.IconPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 96,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.whiteColor, width:1),
      ),
      child: Column(
        children: [
          CustomIconContainer(iconColor: iconColor, IconPath: IconPath),
          Text(CategoryText, style: TextStyle(fontWeight: FontWeight(700),fontSize: 13,color: AppColors.BlackColor),)
        ],
      ),
    );
  }
}
