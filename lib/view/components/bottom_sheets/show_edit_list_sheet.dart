
import 'package:expense_tracker/Model/expense_model.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:expense_tracker/view/components/bottom_sheets/show_category_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../../Utils/app_assets.dart';
import '../../../Utils/app_colors.dart';
import '../../screens/main_screen/expense_detail.dart';
import '../Custom_text_field.dart';

class ShowEditListSheet extends StatefulWidget {
  final ExpenseModel ExpenseModalForEdit;
  final List<ExpenseModel>listOfExpenses;
  const ShowEditListSheet({super.key, required this.ExpenseModalForEdit, required this.listOfExpenses});


  @override
  State<ShowEditListSheet> createState() => _ShowEditListSheetState();
}

class _ShowEditListSheetState extends State<ShowEditListSheet> {
  DateTime selectedDate=DateTime.now();
  String formattedDate= "Select Date";
  late ExpenseCategory newCategory;
  late DateTime newDate;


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

  Future<void> _pickDateTime() async {
    // Pick Date
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: newDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (pickedDate == null) return;

    // Pick Time
    if (!mounted) return;
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(newDate),
    );

    if (pickedTime == null) return;

    // Combine Date and Time into a single DateTime object
    setState(() {
      newDate = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );

      formattedDate = DateFormat('EEE, d MMM yyyy').format(newDate);
    });
  }
  Widget iconContainer(ExpenseCategory expenseCategory){
    return Container(padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: expenseCategory.color,
      ),
      child: SvgPicture.asset(expenseCategory.icon),);}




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
      newCategory = result;
      selectedCategory = result;
    });
  }
  final TextEditingController amountController = TextEditingController();
  final TextEditingController NameController = TextEditingController();
  final TextEditingController NoteController=TextEditingController();

  void SaveEditExpenses() {
    final newExpense = ExpenseModel(
      expenseID: widget.ExpenseModalForEdit.expenseID,
      name: NameController.text,
      category: newCategory,
      createdAt: newDate,
      expValue: double.tryParse(amountController.text) ?? 0.0,
      Note: NoteController.text,

    );

    Navigator.pop(context, newExpense);
  }
  @override
  void dispose() {
    amountController.dispose();
    NameController.dispose();
    NoteController.dispose();
    super.dispose();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    NameController.text=widget.ExpenseModalForEdit.name;
    amountController.text=widget.ExpenseModalForEdit.expValue.toString();
    NoteController.text=widget.ExpenseModalForEdit.Note;
    newCategory = widget.ExpenseModalForEdit.category;
    selectedCategory = newCategory;
    newDate = widget.ExpenseModalForEdit.createdAt;
    formattedDate = DateFormat('EEE, d MMM yyyy').format(newDate);
  }
  @override
  Widget build(BuildContext context) {
    return  SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
            height:500,
            width: double.infinity,
            decoration: BoxDecoration(color: AppColors.PureWhiteColor, borderRadius: BorderRadius.circular(28)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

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
                          'Edit Expense',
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

                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 30),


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
                                  width: 200,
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
                            _pickDateTime();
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
                                  width: 200,
                                  child: CustomTextField(
                                    Controller: NoteController,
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


                const Spacer(),
                Custombutton(buttonText: "Save Expense", buttonColor:AppColors.greenColor, TextColor: AppColors.PureWhiteColor, onButtonTap: (){SaveEditExpenses();},),
              ],
            ),
          ),
      ),
    );

  }
}
