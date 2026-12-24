import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:expense_tracker/view/screens/main_screen/Monthly_budget.dart';
import 'package:flutter/material.dart';

import '../manage_categories.dart';


class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
bool light = true;
  @override
  Widget build(BuildContext context) {
    dynamic screenHeight =MediaQuery.of(context).size.height;
    dynamic screenWidth=MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Settings", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28,color: AppColors.BlackColor),),
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  width: double.infinity,
                  height:screenHeight*0.2,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
                  color: AppColors.PureWhiteColor, border: Border.all(color: AppColors.whiteColor, width: 1)),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 10,
                        children: [
                        Container(
                          width:52,
                          height: 52,
                          margin: EdgeInsets.all(5),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.LightSeaGreen
                          ),
                          child: Center(
                            child: Text("H",style: TextStyle(fontSize: 18,
                                fontWeight: FontWeight.bold, color: AppColors.greenColor),),
                          ),
                        ),
                        Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Hiba", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.BlackColor),),
                            Text("Data saved on this device", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.greyColor),)
                          ],
                        ),

                      ],),
                      Text("Edit",style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.greenColor))

                    ],
                  ),
                ),
                SizedBox(height: 10,),
                Text("Preferences",style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.greyColor),),
                SizedBox(height: 10,),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.PureWhiteColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.whiteColor, width: 1)
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 20,
                            children: [
                              SizedBox(
                                width: 70,
                                child: Text(
                                  "Currency",
                                  style: TextStyle(
                                    color: AppColors.BlackColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              Row(
                                spacing: 10,
                                children: [

                                  Text(
                                    "Pakistani Rupee (RS)",
                                    style: TextStyle(
                                      // color: AppColors.greyColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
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
                      Divider(color: AppColors.whiteColor),
                      SizedBox(
                        height: 50,

                        child: InkWell(
                          onTap: () {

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
                                      "Monthly Budget",
                                      style: TextStyle(
                                        color: AppColors.BlackColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    // "Today, 2 Oct 2026",
                                    "Rs 60000",
                                    style: TextStyle(
                                      // color: AppColors.greyColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 20),
                              InkWell(
                                onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>MonthlyBudget()));},
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  size: 20,
                                  color: AppColors.greyColor,
                                ),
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
                            SizedBox(
                              width: 100,
                              child: Text(
                                "Categories",
                                style: TextStyle(
                                  color: AppColors.BlackColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SizedBox(
                                  width: 90,
                                  child: Text(
                                    // "Today, 2 Oct 2026",
                                    "6",
                                    style: TextStyle(
                                      // color: AppColors.greyColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 18),

                              ],
                            ),
                            SizedBox(width: 20),
                            InkWell(
                              onTap: (){Navigator.push(context, MaterialPageRoute(builder: (build)=>ManageCategories()));},
                              child: Icon(
                                Icons.arrow_forward_ios,
                                size: 20,
                                color: AppColors.greyColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(color: AppColors.whiteColor),
                      SizedBox(
                        height: 50,
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          spacing: 20,
                          children: [
                            SizedBox(
                              width: 90,
                              child: Text(
                                "Dark Mode",
                                style: TextStyle(
                                  color: AppColors.BlackColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ),

                            SizedBox(width: 10),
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
                      Divider(color: AppColors.whiteColor),
                      SizedBox(
                        height: 50,
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          spacing: 20,
                          children: [
                            SizedBox(
                              //width:150,
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Daily Reminder",
                                    style: TextStyle(
                                      color: AppColors.BlackColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Text("Everyday at 9:00 PM",
                                    style: TextStyle(
                                      color: AppColors.greyColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 13,
                                    ),)
                                ],
                              ),
                            ),
                            SizedBox(width: 50,),
                            Switch(
                              // This bool value toggles the switch.
                              value: light,
                              activeThumbColor: AppColors.greenColor,
                              onChanged: (bool value) {
                                // This is called when the user toggles the switch.
                                setState(() {
                                  light = value;
                                });
                              },
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                Text("Your Data",style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.greyColor),),
                SizedBox(height: 10,),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.PureWhiteColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.whiteColor, width: 1)
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 50,
                        child: InkWell(
                          onTap: () {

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
                                      "Export as CSV",
                                      style: TextStyle(
                                        color: AppColors.BlackColor,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                              SizedBox(width: 20),
                              Icon(
                                Icons.download,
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
                                      "Log Out",
                                      style: TextStyle(
                                        color: AppColors.BlackColor,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                              SizedBox(width: 20),
                              Icon(
                                Icons.logout,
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
                                    "Delete all Data",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),

                                SizedBox(width: 10),
                              ],
                            ),

                            Icon(
                              Icons.delete,
                              size: 20,
                              color: Colors.red,
                            ),

                          ],

                        ),
                      ),

                    ],
                  ),
                ),
                SizedBox(height: 10,),
                Center(child: Text("kharcha 1.0", style: TextStyle(fontWeight: FontWeight(500), fontSize: 12, color: AppColors.greyColor),))
              ],
            ),
          ),
        ),
      )
    );
  }
}
