import 'dart:math';

import 'package:expense_tracker/Model/expense_model.dart';
import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:expense_tracker/Utils/global.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:expense_tracker/view/components/Custom_Category_Container.dart';
import 'package:expense_tracker/view/components/Custom_icon_container.dart';
import 'package:expense_tracker/view/components/Custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../../utils/app_assets.dart';
import '../../components/bottom_sheets/show_category_bottom_sheet.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  DateTime selectedDate=DateTime.now();
  String formattedDate= "Select Date";


  List<ExpenseCategory>listOfCategories = <ExpenseCategory>[
    ExpenseCategory(icon: AppAssets.FoodIcon, color: AppColors.CreamColor, labelname: "Food"),
    ExpenseCategory(icon: AppAssets.TransportIcon, color: AppColors.lightBlue, labelname: "Transport"),
    ExpenseCategory(icon: AppAssets.HealthIcon, color: AppColors.lightred, labelname: "Health"),
    ExpenseCategory(icon: AppAssets.ShoppingIcon, color: AppColors.lightPink, labelname: "Shopping"),
    ExpenseCategory(icon: AppAssets.Bill_icon, color: AppColors.lightPurple, labelname: "Bills"),
    ExpenseCategory(icon: AppAssets.fun_icon, color: AppColors.seagreen, labelname: "Fun"),
    ExpenseCategory(icon: AppAssets.educationIcon, color: AppColors.lightgreen, labelname: "Education"),
  ];

  ExpenseCategory selectedCategory=ExpenseCategory(icon: AppAssets.FoodIcon, color: AppColors.CreamColor, labelname:"Food",isSelected: true);

  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2021, 7, 25),
      firstDate: DateTime(2021),
      lastDate: DateTime(2030),
    );

    if(pickedDate !=null){
    setState(() {
      formattedDate=
      DateFormat('yyyy-MM-dd, HH:mm a',).format(pickedDate ?? DateTime.now());
    });
  }}
Widget iconContainer(ExpenseCategory expenseCategory){
return Container(padding: EdgeInsets.all(12),
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(12),
color: expenseCategory.color,
),
child: SvgPicture.asset(expenseCategory.icon),);}


  final TextEditingController amountController = TextEditingController();
  final TextEditingController NameController = TextEditingController();
  final TextEditingController NoteController=TextEditingController();

  // void showGridViewBottomSheet()async{
  //  final result= await showModalBottomSheet(context: context,
  //       isScrollControlled: true,
  //       //backgroundColor: Colors.transparent,
  //       builder: (BuildContext context){
  //     return ShowCategoryBottomSheet(list0fCategory: listOfCategories);
  //   },);
  //  print("-----Selected Category From Bottom Sheet-----");
  //  print(result.name.toString());
  //   selectedCategory=ExpenseCategory(icon: result.icon, color: result.color, labelname: result.labelname);
  //
  //   setState(() {
  //
  //   });
  // }


  Future<void> showGridViewBottomSheet() async {
    final ExpenseCategory? result =
    await showModalBottomSheet<ExpenseCategory>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return ShowCategoryBottomSheet(
          list0fCategory: listOfCategories,
        );
      },
    );

    if (result == null) return;

    print("-----Selected Category From Bottom Sheet-----");
    print(result.labelname);

    setState(() {
      selectedCategory = result;
    });
  }


  addExpenseToList(){
    listOfExpenses.add(ExpenseModel(expenseID: Random().nextInt(1000000),name: NameController.text, category: selectedCategory,
      createdAt: selectedDate??DateTime.now(), expValue: double.parse(amountController.text), ));
    Navigator.pop(context);
    setState(() {
      
    });
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.greyColor,
                      ),
                    ),
                    child: InkWell(onTap: (){Navigator.pop(context);},
                        child: Icon(Icons.close)),
                  ),
                  const Spacer(),
                  Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                       Text(
                        'Add Expense',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                                             ),
                      const SizedBox(height: 4),
                      Text(
                        'Amount',
                        style: TextStyle(
                          color: AppColors.greyColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 40),
                ],
              ),

              const SizedBox(height: 30),

              // Amount input
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Rs',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: amountController,
                      keyboardType:
                       TextInputType.number,
                      // decoration: InputDecoration(
                      //   // hintText: '0.00',
                      //   border: OutlineInputBorder(
                      //     borderRadius: BorderRadius.circular(10),
                      //   ),
                      //   enabledBorder: OutlineInputBorder(
                      //     borderRadius: BorderRadius.circular(10),
                      //     borderSide: BorderSide(
                      //       color: AppColors.greyColor,
                      //       width: 1,
                      //     ),
                      //   ),
                      //   focusedBorder: OutlineInputBorder(
                      //     borderRadius: BorderRadius.circular(10),
                      //     borderSide: BorderSide(
                      //       color: AppColors.greenColor,
                      //       width: 2,
                      //     ),
                      //   ),
                      // ),
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 30),

              // Category

              // InkWell(onTap: (){showGridViewBottomSheet();},
              //   child: Container(color: AppColors.PureWhiteColor,
              //         child: Row(spacing: 30,
              //           children: [
              //             Text(
              //               'Category',
              //               style: TextStyle(
              //                 color: AppColors.greyColor,
              //                 fontSize: 16,
              //               ),
              //             ),
              //             iconContainer(selectedCategory),
              //             const SizedBox(width: 10),
              //             Text(
              //               selectedCategory.labelname,
              //               style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
              //             ),
              //             const SizedBox(width: 8),
              //             const Icon(Icons.chevron_right),
              //           ],
              //         ),
              //       ),
              // ),

              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.PureWhiteColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 20,
                            children: [
                              SizedBox(
                                width: 70,
                                child: Text(
                                  "Name",
                                  style: TextStyle(
                                    color: AppColors.greyColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 260,
                                child: CustomTextField(
                                  hintText: "Type the name...",
                                  showBorder: false,
                                  isNumberInput: false,
                                  Controller: NameController,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 20),
                        ],
                      ),
                    ),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(
                      height: 50,
                      child: InkWell(
                        onTap: () {
                          showGridViewBottomSheet();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              spacing: 20,
                              children: [
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    "Category",
                                    style: TextStyle(
                                      color: AppColors.greyColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Row(
                                  spacing: 10,
                                  children: [
                                    iconContainer(
                                      selectedCategory,
                                      // ExpenseCategory(
                                      //   name: "Food",
                                      //   icon: AppAssets.foodIcon,
                                      //   color: AppColors.creamColor,
                                      // ),
                                    ),
                                    Text(
                                      selectedCategory.labelname,
                                      style: TextStyle(
                                        // color: AppColors.greyColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(width: 20),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 20,
                              color: AppColors.greyColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(
                      height: 50,

                      child: InkWell(
                        onTap: () {
                          _selectDate();
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              spacing: 20,
                              children: [
                                SizedBox(
                                  width: 70,

                                  child: Text(
                                    "Date",
                                    style: TextStyle(
                                      color: AppColors.greyColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Text(
                                  // "Today, 2 Oct 2026",
                                  formattedDate,
                                  style: TextStyle(
                                    // color: AppColors.greyColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 20),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 20,
                              color: AppColors.greyColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 20,
                            children: [
                              SizedBox(
                                width: 70,
                                child: Text(
                                  "Notes",
                                  style: TextStyle(
                                    color: AppColors.greyColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 260,
                                child: CustomTextField(
                                  hintText: "Lunch with Hasan",
                                  showBorder: false,
                                  isNumberInput: false,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // InkWell(
              //
              //   onTap: (){
              //     _selectDate();
              //   },
              //   child: Container(
              //     color: AppColors.PureWhiteColor,
              //     child: Row(
              //       children: [
              //         Text(
              //           'Date',
              //           style: TextStyle(
              //             color: AppColors.greyColor,
              //             fontSize: 16,
              //           ),
              //         ),
              //         const SizedBox(width: 10),
              //          Text(
              //            formattedDate,
              //           style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
              //         ),
              //         const SizedBox(width: 8),
              //         const Icon(Icons.chevron_right),
              //       ],
              //     ),
              //   ),
              // ),
              // Container(color: AppColors.PureWhiteColor,
              //   child: Row(
              //     children: [
              //       Text(
              //         'Notes',
              //         style: TextStyle(
              //           color: AppColors.greyColor,
              //           fontSize: 16,
              //         ),
              //       ),
              //       const Spacer(),
              //       const SizedBox(width: 10),
              //       Expanded(
              //         child: TextField(
              //           controller: NoteController,
              //           keyboardType:
              //           const TextInputType.numberWithOptions(
              //             decimal: true,
              //           ),
              //           decoration: InputDecoration(
              //             hintText: 'Lunch with Hamza',
              //             border: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(10),
              //             ),
              //             enabledBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(10),
              //               borderSide: BorderSide(
              //                 color: AppColors.greyColor,
              //                 width: 1,
              //               ),
              //             ),
              //             focusedBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(10),
              //               borderSide: BorderSide(
              //                 color: AppColors.greenColor,
              //                 width: 2,
              //               ),
              //             ),
              //           ),
              //         ),
              //       ),
              //       const SizedBox(width: 8),
              //     ],
              //   ),
              // ),
              const Spacer(),
          Custombutton(buttonText: "Save Expense", buttonColor:AppColors.greenColor, TextColor: AppColors.PureWhiteColor, onButtonTap: addExpenseToList,),
        ],
          ),
        ),
      ),
    //   bottomNavigationBar: Padding(
    //     padding: const EdgeInsets.all(15.0),
    //     child: Custombutton(buttonText: "Save Expense", buttonColor:AppColors.greenColor, TextColor: AppColors.PureWhiteColor),
    //   ),
     );
  }
}