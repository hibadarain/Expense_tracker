import 'package:flutter/material.dart';
import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:flutter_svg/svg.dart';

import '../../Utils/app_assets.dart';

class CustomIconContainer extends StatelessWidget {
  final Color? iconColor;
  final String? IconPath;

  const CustomIconContainer({super.key,  this.iconColor, this.IconPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: iconColor,
      ),
      child: SvgPicture.asset(IconPath!),
    );
  }
}
