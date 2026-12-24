import 'package:flutter/material.dart';
import 'package:expense_tracker/Utils/app_colors.dart';
  class CustomTextField extends StatelessWidget {
    final String hintText;
    final IconData? suffixIcon;
    final void Function()? onSuffixTap;
    final bool? isObscure;
    final bool showBorder;
    final bool isNumberInput;
    final TextEditingController ?Controller;
    const CustomTextField({super.key, required this.hintText, this.suffixIcon, this.onSuffixTap, this.isObscure,  this.showBorder=true,  this.isNumberInput=false, this.Controller});

    @override
    Widget build(BuildContext context) {
      return TextField(
        keyboardType: isNumberInput?TextInputType.number:TextInputType.text,
        obscureText: isObscure??false,
        controller: Controller,
        decoration: InputDecoration(
          suffixIcon: InkWell(onTap: onSuffixTap,
              child: Icon(suffixIcon)),
            hintText: hintText,
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: showBorder?AppColors.whiteColor:Colors.transparent, width: 2)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),
                borderSide:  BorderSide(color: showBorder?AppColors.greenColor:Colors.transparent))
        ),);
    }
  }
