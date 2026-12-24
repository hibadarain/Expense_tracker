import 'dart:convert';
import 'dart:math';

import 'package:expense_tracker/services/local_storage/local_storage_keys.dart';
import'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../Model/expense_model.dart';
import 'app_assets.dart';
import 'app_colors.dart';

// List<ExpenseModel>listOfExpenses=<ExpenseModel>[
//   ExpenseModel(
//     expenseID: Random().nextInt(1000000),
//     name: "Biryani",
//     category: ExpenseCategory(icon: AppAssets.FoodIcon, color: AppColors.CreamColor, labelname: "Food"),
//     createdAt: DateTime.now(),
//     expValue: 10,
//   ), ExpenseModel(expenseID: Random().nextInt(1000000),name: "Careem Ride", category: ExpenseCategory(icon: AppAssets.TransportIcon, color: AppColors.lightBlue, labelname: "Transport"), createdAt: DateTime.now(), expValue: 620),
//   ExpenseModel(expenseID: Random().nextInt(1000000),name: "Pharmacy", category: ExpenseCategory(icon: AppAssets.HealthIcon, color: AppColors.lightred, labelname: "Health"), createdAt: DateTime.now(), expValue: 940),
//   ExpenseModel(expenseID: Random().nextInt(1000000),name: "Daraz order", category: ExpenseCategory(icon: AppAssets.ShoppingIcon, color: AppColors.lightPink, labelname: "Shopping"), createdAt:DateTime.now(), expValue: 1200),
//   ExpenseModel(expenseID: Random().nextInt(1000000),name: "KE bill", category: ExpenseCategory(icon: AppAssets.Bill_icon, color: AppColors.lightPurple, labelname: "Bill"), createdAt: DateTime.now(), expValue: 3200)
// ];

List<ExpenseModel>_sampleExpenses()=><ExpenseModel>[];

List<ExpenseModel>listOfExpenses=_loadExpenses();
List<ExpenseModel>_loadExpenses() {

  final String?saved=GetStorage().read<String>(LocalStorageKeys.expenseListKey);
  if (saved ==null) return _sampleExpenses();
   return (jsonDecode(saved)as List)
     .map((e)=>ExpenseModel.fromJson(Map<String,dynamic>.from(e as Map)))
     .toList();


}

Future<void>saveExpenses(){
  return GetStorage().write(
    LocalStorageKeys.expenseListKey,
    jsonEncode(listOfExpenses.map((e)=>e.toJson()).toList()),
  );
}