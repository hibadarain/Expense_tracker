import 'dart:math';

import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:expense_tracker/model/expense_model.dart';
import 'package:expense_tracker/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  //Expenses of today
  List<ExpenseModel> todayExpenses = <ExpenseModel>[
    ExpenseModel(
      expenseID: Random().nextInt(1000000),
      name: "Biryani lunch",
      category: ExpenseCategory(icon: AppAssets.FoodIcon, color: AppColors.CreamColor, labelname: "Food"),
      createdAt: DateTime(2026, 10, 9, 13, 15),
      expValue: 850,
    ),
    ExpenseModel(
      expenseID: Random().nextInt(1000000),
      name: "Careem ride",
      category: ExpenseCategory(icon: AppAssets.TransportIcon, color: AppColors.lightBlue, labelname: "Transport"),
      createdAt: DateTime(2026, 10, 9, 9, 40),
      expValue: 620,
    ),

  ];

  // Expenses of yesterday
  List<ExpenseModel> yesterdayExpenses = <ExpenseModel>[
    ExpenseModel(
      expenseID: Random().nextInt(1000000),
      name: "Pharmacy",
      category: ExpenseCategory(icon: AppAssets.HealthIcon, color: AppColors.lightred, labelname: "Health"),
      createdAt: DateTime(2026, 10, 8, 18, 30),
      expValue: 940,
    ),
    ExpenseModel(
      expenseID: Random().nextInt(1000000),
      name: "Daraz order",
      category: ExpenseCategory(icon: AppAssets.ShoppingIcon, color: AppColors.lightPink, labelname: "Shopping"),
      createdAt: DateTime(2026, 10, 8, 14, 10),
      expValue: 3200,
    ),
  ];

  // Expenses of 28 Sep
  List<ExpenseModel> olderExpenses = <ExpenseModel>[
    ExpenseModel(
      expenseID: Random().nextInt(1000000),
      name: "K-Electric bill",
      category: ExpenseCategory(icon: AppAssets.Bill_icon, color:AppColors.lightPurple, labelname: "Bill"),
      createdAt: DateTime(2026, 9, 28, 11, 0),
      expValue: 7400,
    ),
    ExpenseModel(
      expenseID: Random().nextInt(1000000),
      name: "Cinema tickets",
      category: ExpenseCategory(icon: AppAssets.fun_icon, color: AppColors.LightSeaGreen, labelname: "Fun"),
      createdAt: DateTime(2026, 9, 28, 20, 0),
      expValue: 1600,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundwite,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Text(
                "Expenses",
                style: TextStyle(
                  fontSize: 28,
                  color: AppColors.Navyblue,
                  fontWeight: FontWeight.w800,
                ),
              ),
              // This is the search field
              _searchField(),
              // This is the month row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 6,
                    children: [
                      Icon(Icons.chevron_left, color: AppColors.backgroundwite),
                      Text(
                        "October 2026",
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.backgroundwite,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Icon(Icons.chevron_right, color: AppColors.backgroundwite),
                    ],
                  ),
                  Text(
                    "Total Rs 40,000",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.greenColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              // These are the category chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 8,
                  children: [
                    _chip("All", true),
                    _chip("Food", false),
                    _chip("Transport", false),
                    _chip("Bills", false),
                    _chip("Shopping", false),
                  ],
                ),
              ),
              //These are the expenses grouped by day
              Expanded(
                child: ListView(
                  children: [
                    _daySection("Today", "Rs 1,470", todayExpenses),
                    _daySection("Yesterday", "Rs 4,140", yesterdayExpenses),
                    _daySection("28 Sep", "Rs 9,000", olderExpenses),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _searchField() {
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.PureWhiteColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.Ofwhite),
      ),
      child: Row(
        spacing: 10,
        children: [
          Icon(Icons.search, size: 20, color: AppColors.greyColor),
          Text(
            "Search expenses",
            style: TextStyle(fontSize: 15, color: AppColors.greyColor),
          ),
        ],
      ),
    );
  }

  // This is a single category chip, selected one is dark
  Widget _chip(String label, bool isSelected) {
    return Container(
      height: 38,
      padding: EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.Navyblue : AppColors.PureWhiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isSelected ? AppColors.Navyblue : AppColors.Ofwhite,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          color: isSelected ? AppColors.PureWhiteColor : AppColors.Navyblue,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // This is one day: the title with its total, and a white card of expenses
  Widget _daySection(
      String title,
      String total,
      List<ExpenseModel> expenses,
      ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14),
      child: Column(
        spacing: 6,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.greyColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                total,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.greyColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.PureWhiteColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.Ofwhite),
            ),
            child: ListView.separated(
              itemCount: expenses.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              separatorBuilder: (context, index) =>
                  Divider(height: 1, color: AppColors.newWhite),
              itemBuilder: (context, index) {
                return _expenseCard(expenses[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconContainer(ExpenseCategory expenseCategory) {

    return Container(
      height: 44,
      width: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: expenseCategory.color,
      ),
      child: SvgPicture.asset(expenseCategory.icon),
    );
  }


  // This is the row of a single expense inside the day card
  Widget _expenseCard(ExpenseModel expenseModel) {
    String formattedTime = DateFormat('h:mm a').format(expenseModel.createdAt);

    return SizedBox(
      height: 64,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            spacing: 12,
            children: [
              _iconContainer(expenseModel.category),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    expenseModel.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppColors.Navyblue,
                    ),
                  ),
                  Text(
                   "${(expenseModel.category.labelname)} · $formattedTime",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: AppColors.greyColor,
                    ),
                 ),
                ],
              ),
            ],
          ),
          Text(
            "Rs ${expenseModel.expValue.toStringAsFixed(0)}",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: AppColors.Navyblue,
            ),
          ),
        ],
      ),
    );
  }
}
