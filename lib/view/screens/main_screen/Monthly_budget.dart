import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../Utils/global.dart';
import '../../../Utils/app_colors.dart';

class MonthlyBudget extends StatefulWidget {
  const MonthlyBudget({super.key});

  @override
  State<MonthlyBudget> createState() => _MonthlyBudgetState();
}

class _MonthlyBudgetState extends State<MonthlyBudget> {
  bool light = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 5,
              children: [
                Row(//mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  SizedBox(width: 50,),
                  Text("Monthly Budget",style: TextStyle(fontSize: 17, fontWeight: FontWeight(700),color: AppColors.BlackColor))
                ],),
                Container(
                  padding: EdgeInsets.all(15),
                  height: 159,
                  width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: AppColors.greenColor,

                  ),
                  child: Column( crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text("Total Budget for ${DateFormat.MMMM().format(DateTime.now())}",style: TextStyle(fontSize: 14,
                          fontWeight: FontWeight.w600, color: AppColors.PureWhiteColor),),
                      Text("Rs 60,000",style: TextStyle(fontSize: 38,
                          fontWeight: FontWeight.bold, color: AppColors.PureWhiteColor),),

                      Text("Rs 51,000 given to categories · Rs 9,000 not assigned",style: TextStyle(fontSize: 13,
                          fontWeight: FontWeight.w600, color: AppColors.PureWhiteColor),)
                    ],
                  ),
                ),
                SizedBox(height: 10,),
                Container(
                  height: 62,
                  width: 350,
                  //margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(color: AppColors.PureWhiteColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.whiteColor, width: 1)),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Text("Warn me at 80%",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                      Text("Get a nudge before you overspend",style: TextStyle(fontSize: 13, fontWeight: FontWeight(400),color: AppColors.greyColor))
                    ],),
                    Switch(
                      // This bool value toggles the switch.
                      value: light,
                      activeThumbColor: AppColors.greenColor,
                      onChanged: (bool value) {
                        // This is called when the user toggles the switch.
                        setState(() {
                          light = value;
                        });
                      },),
                  ],
                ),
                ),
                Text("Limits by category",style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.greyColor),),

                Container(
                    height:350,
                    width: 350,
                    //margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppColors.PureWhiteColor, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.whiteColor, width: 1)),
                  child:  Column(spacing: 5,
                    children: [
                      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children: [Text("Food",style: TextStyle(fontSize: 14, fontWeight: FontWeight(700),color: AppColors.BlackColor)), Text("Rs 11,600/15000",style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.greyColor),)],),
                      LinearProgressIndicator(
                        color: AppColors.greenColor,
                        backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                        value: 0.7,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      Divider(color: AppColors.whiteColor),
                      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children: [Text("Bills",style: TextStyle(fontSize: 14, fontWeight: FontWeight(700),color: AppColors.BlackColor)), Text("Rs 12,800/14000",style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.SharpRed),)],),
                      LinearProgressIndicator(
                        color: AppColors.SharpRed,
                        backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                        value: 0.85,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      Divider(color: AppColors.whiteColor),
                      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children: [Text("Transport",style: TextStyle(fontSize: 14, fontWeight: FontWeight(700),color: AppColors.BlackColor)), Text("Rs 5200/6000",style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.greyColor),)],),
                      LinearProgressIndicator(
                        color: AppColors.DarkOrange,
                        backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                        value: 0.8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      Divider(color: AppColors.whiteColor),
                      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children: [Text("Shopping",style: TextStyle(fontSize: 14, fontWeight: FontWeight(700),color: AppColors.BlackColor)), Text("Rs 4800/8000",style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.greyColor),)],),
                      LinearProgressIndicator(
                        color: AppColors.greenColor,
                        backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                        value: 0.55,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      Divider(color: AppColors.whiteColor),
                      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children: [Text("Health",style: TextStyle(fontSize: 14, fontWeight: FontWeight(700),color: AppColors.BlackColor)), Text("Rs 2400/4000",style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.greyColor),)],),
                      LinearProgressIndicator(
                        color: AppColors.greenColor,
                        backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                        value: 0.55,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      Divider(color: AppColors.whiteColor),
                      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children: [Text("Fun",style: TextStyle(fontSize: 14, fontWeight: FontWeight(700),color: AppColors.BlackColor)), Text("Rs 3200/4000",style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.greyColor),)],),
                      LinearProgressIndicator(
                        color: AppColors.DarkOrange,
                        backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                        value: 0.8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                ),

                Custombutton(buttonText: "Save Budget", buttonColor: AppColors.greenColor, TextColor: AppColors.PureWhiteColor)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
