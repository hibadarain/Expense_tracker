import 'package:expense_tracker/Utils/app_assets.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:expense_tracker/view/components/Custom_icon_container.dart';
import 'package:flutter/material.dart';

import '../../../Utils/app_colors.dart';

class ManageCategories extends StatefulWidget {
  const ManageCategories({super.key});

  @override
  State<ManageCategories> createState() => _ManageCategoriesState();
}

class _ManageCategoriesState extends State<ManageCategories> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
            child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    Text("Categories",style: TextStyle(fontSize: 17, fontWeight: FontWeight(700),color: AppColors.BlackColor))
                  ],),
                Container(padding: EdgeInsets.all(15),
                  //height: 159,
                  width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: AppColors.PureWhiteColor,
                    border: Border.all(color: AppColors.whiteColor,width: 1)
                  ),
                  child: Column(children: [
                    SizedBox(height: 60,
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing:10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.CreamColor,IconPath: AppAssets.FoodIcon,),
                              Text("Food",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(height: 60,
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing:10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.lightBlue,IconPath: AppAssets.TransportIcon,),
                              Text("Transport",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(height: 60,
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing: 10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.lightPurple,IconPath: AppAssets.Bill_icon,),
                              Text("Bills",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(height: 60,
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing: 10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.lightPink,IconPath: AppAssets.ShoppingIcon,),
                              Text("Shopping",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(height: 60,
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing: 10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.lightred,IconPath: AppAssets.HealthIcon,),
                              Text("Health",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(height: 60,
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing: 10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.seagreen,IconPath: AppAssets.fun_icon,),
                              Text("Fun",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(height: 60,
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing: 10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.lightgreen,IconPath: AppAssets.educationIcon,),
                              Text("Education",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),
                    Divider(color: AppColors.whiteColor),
                    SizedBox(height: 60,
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.start, spacing: 10,
                            children: [
                              CustomIconContainer(iconColor: AppColors.whiteColor,IconPath: AppAssets.settingIcon,),
                              Text("Other",style: TextStyle(fontSize: 15, fontWeight: FontWeight(700),color: AppColors.BlackColor)),
                            ],
                          ),
                          Icon(Icons.drag_handle)
                        ],),),


                  ],),
                ),
                Container(
                  margin: EdgeInsets.only(top: 15,bottom: 15),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(color: AppColors.lightmintgreen, borderRadius: BorderRadius.circular(16)),
                  child: Text("Tap a category to rename it or change its color and icon. Drag the handle to reorder.", style: TextStyle(fontSize: 14, fontWeight: FontWeight(500),color: AppColors.greenColor),),
                ),

                Custombutton(buttonText: "+ Add Category", buttonColor: AppColors.greenColor, TextColor: AppColors.PureWhiteColor)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
