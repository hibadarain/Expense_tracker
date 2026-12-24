import 'package:expense_tracker/Utils/app_assets.dart';
import 'package:expense_tracker/Utils/global.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../../../Utils/global.dart';

import '../../../Model/expense_model.dart';
import '../../../Utils/app_colors.dart';
import '../../components/bottom_sheets/show_edit_list_sheet.dart';
class ExpenseDetail extends StatefulWidget {
  final ExpenseModel expenseModel;

  const ExpenseDetail({super.key, required this.expenseModel});

  @override
  State<ExpenseDetail> createState() => _ExpenseDetailState();
}

class _ExpenseDetailState extends State<ExpenseDetail> {
  Future<void> editExpense() async {
    final ExpenseModel? updatedExpense =
    await showModalBottomSheet<ExpenseModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ShowEditListSheet(
          ExpenseModalForEdit: widget.expenseModel,
          listOfExpenses: listOfExpenses,
        );
      },
    );

    if (!mounted || updatedExpense == null) return;

    // Send the updated expense back to HomePage.
    Navigator.pop(context, updatedExpense);
  }

  Future<void> showDeleteConfirmation() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) =>
          Dialog(
            backgroundColor: AppColors.PureWhiteColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.lightred,
                    ),
                    child: SvgPicture.asset(AppAssets.deleteIcon),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Delete this expense?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.BlackColor,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Rs ${widget.expenseModel.expValue} "
                        "${widget.expenseModel.category
                        .labelname} will be removed "
                        "from your ${DateFormat.MMMM().format(
                        widget.expenseModel.createdAt)} "
                        "total. This can't be undone.",
                  ),

                  const SizedBox(height: 16),

                  Custombutton(
                    buttonText: "Cancel",
                    buttonColor: AppColors.PureWhiteColor,
                    TextColor: AppColors.BlackColor,
                    onButtonTap: () {
                      Navigator.pop(dialogContext, false);
                    },
                  ),

                  Custombutton(
                    buttonText: "Delete",
                    buttonColor: AppColors.SharpRed,
                    TextColor: AppColors.PureWhiteColor,
                    onButtonTap: () {
                      Navigator.pop(dialogContext, true);
                    },
                  ),
                ],
              ),
            ),
          ),
    );

    if (confirmed != true || !mounted) return;

    final int index = listOfExpenses.indexWhere(
          (expense) =>
      expense.expenseID == widget.expenseModel.expenseID,
    );

    if (index != -1) {
      listOfExpenses.removeAt(index);
      Navigator.pop(context);
    }
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            spacing:5,mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(onTap: (){Navigator.pop(context);},
                    child: Container(
                      margin: EdgeInsets.all(10),
                      padding: EdgeInsets.all(10),
                      //width: 46,
                      //height: 46,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.PureWhiteColor,
                          border: Border.all(color: AppColors.whiteColor,
                              width: 1)
                      ),
                      child:  Icon(Icons.arrow_back_ios),
                    ),
                  ),
          
                  Text("Expense",style: TextStyle(fontSize: 17, fontWeight: FontWeight(700),color: AppColors.BlackColor),),
                  Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(10),
                    //width: 46,
                    //height: 46,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.PureWhiteColor,
                        border: Border.all(color: AppColors.whiteColor,
                            width: 1)
                    ),
                    child:  Icon(Icons.delete),
                  ),
                ],
          
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 5,
                children: [
                  iconContainer(widget.expenseModel),
                  Text("Rs ${widget.expenseModel.expValue.toString()}",style: TextStyle(fontSize: 44, fontWeight: FontWeight.bold, color: AppColors.BlackColor),),
                  Text(widget.expenseModel.name,style: TextStyle(fontSize: 18, fontWeight: FontWeight(700), color: AppColors.BlackColor),),
                ],
              ),
              Container(padding: EdgeInsets.all(10),
                width: 350,
                height: 276,
                decoration: BoxDecoration(color: AppColors.PureWhiteColor,
                  borderRadius: BorderRadius.circular(20),border: Border.all(color: AppColors.whiteColor, width: 1)),
                child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 30,
                      children: [
                        Text(
                          'Category',
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 16,
                          ),
                        ),
          
                        const SizedBox(width: 10),
                        Text(
                          widget.expenseModel.category.labelname,
                          style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Divider(color: AppColors.whiteColor),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 30,
                      children: [
                        Text(
                          'Date',
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 16,
                          ),
                        ),
          
                        const SizedBox(width: 10),
                        Text(
                          DateFormat('E d MMM, yyyy').format(widget.expenseModel.createdAt),
                          style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
                        ),
          
          
                      ],
                    ),
                    Divider(color: AppColors.whiteColor),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 30,
                      children: [
                        Text(
                          'Time',
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 16,
                          ),
                        ),
          
                        const SizedBox(width: 10),
                        Text(
                          DateFormat('H:mm a').format(widget.expenseModel.createdAt),
                          style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
                        ),
          
          
                      ],
                    ),
                    Divider(color: AppColors.whiteColor),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,spacing: 30,
                      children: [
                        Text(
                          'Paid With',
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 16,
                          ),
                        ),
          
                        const SizedBox(width: 10),
                        Text(
                          widget.expenseModel.Paidwith,
                          style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
                        ),
          
          
                      ],
                    ),
                    Divider(color: AppColors.whiteColor),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,spacing: 30,
                      children: [
                        Text(
                          'Notes',
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 16,
                          ),
                        ),
          
                        const SizedBox(width: 10),
                        Text(
                          widget.expenseModel.Note,
                          style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
                        ),
          
          
                      ],
                    ),
                  ],
          
                ),
          
              ),
          
          
          
          
              const SizedBox(width: 8),
              Custombutton(buttonText: "Edit Expense", buttonColor: AppColors.greenColor, TextColor: AppColors.PureWhiteColor, onButtonTap: (){editExpense();},),
              Custombutton(buttonText: "Delete Expense", buttonColor: AppColors.whiteColor, TextColor: AppColors.BlackColor, onButtonTap:(){showDeleteConfirmation();}
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget iconContainer(ExpenseModel expenseModel){
  return Container(padding: EdgeInsets.all(15),
    width: 72,
    height: 72,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      color: expenseModel.category.color,
    ),
    child: SvgPicture.asset(expenseModel.category.icon),);}