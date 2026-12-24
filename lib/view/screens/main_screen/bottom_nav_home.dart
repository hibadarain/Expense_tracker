import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:expense_tracker/view/screens/main_screen/add_expense.dart';
import 'package:expense_tracker/view/screens/main_screen/bottom_nav_screens/expense_page.dart';
import 'package:expense_tracker/view/screens/main_screen/bottom_nav_screens/home_page.dart';
import 'package:expense_tracker/view/screens/main_screen/bottom_nav_screens/summary_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../Utils/app_assets.dart';
import 'bottom_nav_screens/setting_page.dart';

class BottomNavHome extends StatefulWidget {
  const BottomNavHome({super.key});

  @override
  State<BottomNavHome> createState() => _BottomNavHomeState();
}

class _BottomNavHomeState extends State<BottomNavHome> {
  int _selectedIndex=0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List ListOfScreens=[
    HomePage(),
    ExpensePage(),
    SummaryPage(),
    SettingPage(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: InkWell(
        onTap: ()async{
          await Navigator.push(context, MaterialPageRoute(builder: (context)=>AddExpense(),));
        setState(() {

        });
          },

        child: Container(
          padding: EdgeInsets.all(15),
          height: 46.h,
          width: 46.w,
          decoration: BoxDecoration(color: AppColors.greenColor,
          shape: BoxShape.circle),
            child:  Align(alignment: AlignmentGeometry.center,child: Icon(Icons.add, size: 30, color: AppColors.PureWhiteColor,))
        ),
      ),
      body: ListOfScreens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items:  <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: SvgPicture.asset(AppAssets.homeIcon, color: AppColors.greenColor,), label: 'Home'),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppAssets.expenseIcon, color: AppColors.greenColor,),
            label: 'Expenses',
          ),

          BottomNavigationBarItem(icon: SvgPicture.asset(AppAssets.summaryIcon, color: AppColors.greenColor,), label: 'Summary'),
          BottomNavigationBarItem(icon: SvgPicture.asset(AppAssets.settingIcon, color: AppColors.greenColor,), label: 'Settings'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.greenColor,
        unselectedItemColor: AppColors.greyColor,
        onTap: _onItemTapped,
      ),
    );
  }
}
