import 'package:expense_tracker/Model/expense_model.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../Utils/app_colors.dart';

class ShowCategoryBottomSheet extends StatefulWidget {
  final List<ExpenseCategory>list0fCategory;
  const ShowCategoryBottomSheet({super.key, required this.list0fCategory});

  @override
  State<ShowCategoryBottomSheet> createState() => _ShowCategoryBottomSheetState();
}

class _ShowCategoryBottomSheetState extends State<ShowCategoryBottomSheet> {

  int selectedCategoryIndex=0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height:500,
        width: double.infinity,
        decoration: BoxDecoration(color: AppColors.PureWhiteColor, borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const  EdgeInsets.only(top: 10, left: 15, right: 15, bottom: 15),
          child: Column(
            children: [
              Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Choose Category",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),),
                  GestureDetector(
                    onTap: (){Navigator.pop(context);},
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.whiteColor,
                        ),
                      ),
                      child: const Icon(Icons.close),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Expanded(child: GridView.builder(
                  itemCount: widget.list0fCategory.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing:20,
                    childAspectRatio: 2.5,
                  ),
                  itemBuilder: (context,index){
                    return InkWell(
                      onTap: (){widget.list0fCategory.forEach((element) => element.isSelected=false);
                        widget.list0fCategory[index].isSelected=true;
                        selectedCategoryIndex=index;
                        setState(() {
      
                        });
                        },
                      child: Container(
                        decoration: BoxDecoration(
                          color: widget.list0fCategory[index].isSelected
                              ? AppColors.lightgreen
                              : AppColors.PureWhiteColor,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppColors.whiteColor),
                        ),
                        // child: categoryCard(listOfCategory[index]),
                        child: Stack(
                          children: [
                            widget.list0fCategory[index].isSelected
                                ? Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.greenColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check,
                                  color: AppColors.PureWhiteColor,
                                  size: 18,
                                ),
                              ),
                            )
                                : SizedBox(),
                            Positioned(
                              top: 0,
                              right: 0,
                              left: 0,
                              bottom: 0,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 7,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: widget.list0fCategory[index].color,
                                    ),
                                    child: SvgPicture.asset(
                                      widget.list0fCategory[index].icon,
                                    ),
                                  ),
                                  Text(
                                    widget.list0fCategory[index].labelname,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: AppColors.Navyblue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
      
                  })),
              SizedBox(height: 10,),
              Custombutton(buttonText: "Save", buttonColor: AppColors.greenColor,
                TextColor:AppColors.PureWhiteColor, onButtonTap: (){Navigator.pop(context, widget.list0fCategory[selectedCategoryIndex]);}
                ,)
            ],
          ),
        ),
      ),
    );
  }
}
