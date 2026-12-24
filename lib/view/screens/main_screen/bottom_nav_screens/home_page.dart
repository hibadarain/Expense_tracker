import 'dart:convert';
import 'dart:math';


import 'package:expense_tracker/Model/expense_model.dart';
import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../Utils/app_assets.dart';
import 'package:intl/intl.dart';

import '../../../../Utils/global.dart';
import '../expense_detail.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  Future<void> openExpenseDetail(ExpenseModel expense) async {
    final ExpenseModel? updatedExpense =
    await Navigator.push<ExpenseModel>(
      context,
      MaterialPageRoute(
        builder: (context) => ExpenseDetail(expenseModel: expense),
      ),
    );

    if (!mounted) return;

    if (updatedExpense != null) {
      final index = listOfExpenses.indexWhere(
            (item) => item.expenseID == updatedExpense.expenseID,
      );

      if (index != -1) {
        listOfExpenses[index] = updatedExpense;
      }
    }


    // Refresh the homepage after editing OR deleting.
    setState(() {});
    saveExpenses();
    // setExpenseList();
    // getExpenseList();

  }



  Widget iconContainer(ExpenseCategory expenseCategory){
    return Container(padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: expenseCategory.color,
              ),
              child: SvgPicture.asset(expenseCategory.icon, width: 30.w,height: 30.h,));


    }


  // getExpenseList(){
  //   final box=GetStorage();
  //   final String?jsonString=box.read('listOfExpenses');
  //   final List<dynamic>decodedList=jsonDecode(jsonString??"");
  //   setState(() {
  //     listOfExpenses=decodedList.map((item){
  //       return ExpenseModel.fromJson(Map<String,dynamic>.from(item),);
  //     }).toList();
  //   });
  //
  // }
  //
  // setExpenseList(){
  //   final box=GetStorage();
  //   List<Map<String,dynamic>> completeExpenseList=listOfExpenses.map((element)=>element.toJson()).toList();
  //   //Map<String,dynamic> firstOne=listOfExpenses.first.toJson();
  //   String jsonString = jsonEncode(completeExpenseList);
  //   box.write('listOfExpenses', jsonString);
  // }

  // @override
  // Widget build(BuildContext context) {
  //   // TODO: implement build
  //   throw UnimplementedError();
  // }}

  Widget list_card(ExpenseModel expenseObject, index){
    String formattedDate=DateFormat('MM-dd H:mm a').format(expenseObject.createdAt);
    return InkWell(
      onTap: () => openExpenseDetail(expenseObject),
      child: Container(
        width: 316.w,
        height: 68.h,
        color: AppColors.PureWhiteColor,
        child:
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 10,
                children: [
                  iconContainer(expenseObject.category),

                  Column(crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(expenseObject.name,style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight(600), color: AppColors.BlackColor),textAlign: TextAlign.left,),
                      Row(spacing: 2,
                        children: [
                        Text("${expenseObject.category.labelname}, ",style: TextStyle(fontSize: 13.sp),),
                        Text("${formattedDate}",style: TextStyle(fontSize: 13.sp),),

                      ],),
                    ],
                  ),
                ],
              ),
              Text("Rs ${expenseObject.expValue}",style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight(600), color: AppColors.BlackColor),),
            ],
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    // dynamic screenHeight =MediaQuery.of(context).size.height;
    // dynamic screenWidth=MediaQuery.of(context).size.width;


    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          
                        children: [Column(
                          children: [
                            Text("Good Morning", style: TextStyle(fontSize: 14.sp,
                            fontWeight: FontWeight(500), color: AppColors.greyColor),),
                            Text("Hiba",style: TextStyle(fontSize: 24.sp,
                                fontWeight: FontWeight.bold, color: AppColors.BlackColor),)
                          ],
                        ),
                        Container(
                          margin: EdgeInsets.all(10),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.LightSeaGreen
                          ),
                          child: Text("H",style: TextStyle(fontSize: 18.sp,
                              fontWeight: FontWeight.bold, color: AppColors.greenColor),),
                        )],
                      ),

                Container(
                  padding: EdgeInsets.all(15),
                  height: 180.h,
                  //height: screenHeight*0.3,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.r),
                    color: AppColors.greenColor,
          
                  ),
                  child: Column( crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("October spending",style: TextStyle(fontSize: 14.sp,
                          fontWeight: FontWeight.w600, color: AppColors.PureWhiteColor),),
                      Text("Rs 40,000",style: TextStyle(fontSize: 38.sp,
                          fontWeight: FontWeight.bold, color: AppColors.PureWhiteColor),),
                      LinearProgressIndicator(
                        color: AppColors.PureWhiteColor,
                        backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                        value: 0.3,
                      ),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("67% of Rs 60,000 budget",style: TextStyle(fontSize: 13.sp,
                              fontWeight: FontWeight.w600, color: AppColors.PureWhiteColor),),
                          Text("Rs 20,000 left",style: TextStyle(fontSize: 13.sp,
                              fontWeight: FontWeight.w600, color: AppColors.PureWhiteColor),),
                        ],
                      )
                    ],
                  ),
                ),],
            ),
          ),
                listOfExpenses.isEmpty?SizedBox():
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
          
                      Text("Recent", style: TextStyle(fontSize: 18.sp,
                          fontWeight: FontWeight.bold, color: AppColors.BlackColor),),
                      Text("See all",style: TextStyle(fontSize: 14.sp,
                          fontWeight: FontWeight.bold, color: AppColors.greenColor),),
                    ],),
          
                    ListView.separated(
                      itemCount:listOfExpenses.length ,
                        shrinkWrap: true,
                        separatorBuilder: (context, index)=> 10.verticalSpace,
          
                        itemBuilder: (context,index){
                        return list_card(listOfExpenses[index], index);
                        }),

                  ],
                )
          
              ],
            ),
          ),
        ),
      ),

    );

  }
}

