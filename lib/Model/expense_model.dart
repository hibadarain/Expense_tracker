



import 'dart:ui';

class ExpenseModel {
  final int expenseID;
  final String name;
  final ExpenseCategory category;
  final DateTime createdAt;
  final double expValue;
  final String Paidwith;
  final String Note;


 const ExpenseModel({required this.expenseID,required this.name,
   required this.category,
   required this.createdAt,
   required this.expValue,  this.Paidwith="cash", this.Note=''});


  Map<String, dynamic>toJson() => {
    'expenseID': expenseID,
    'name':name,
    'category':category.toJson(),
    'createdAt':createdAt.toIso8601String(),
    'expValue':expValue,
    'paidwith':Paidwith,
    'note':Note
  };
  factory ExpenseModel.fromJson(Map<String, dynamic> json) => ExpenseModel(
    expenseID: json['expenseID'] as int,
    name: json['name'] as String,
    category: ExpenseCategory.fromJson(
      Map<String, dynamic>.from(json['category'] as Map),
    ),
    createdAt: DateTime.parse(json['createdAt'] as String),
    expValue: (json['expValue'] as num).toDouble(),
    Paidwith: json['paidWith'] as String? ?? "Cash",
    Note: json['note'] as String? ?? "",
  );

}

class ExpenseCategory{
  final String icon;
  final Color color;
  final String labelname;
   bool isSelected;

  ExpenseCategory({required this.icon, required this.color, required this.labelname,this.isSelected=false
  });

  Map<String, dynamic>toJson()=>{
    'name':labelname,
  'icon':icon,
  'color': color.toARGB32(),
  'isSelected':isSelected
  };

  factory ExpenseCategory.fromJson(Map<String, dynamic> json) =>
      ExpenseCategory(
        labelname: json['name'] as String,
        icon: json['icon'] as String,
        color: Color(json['color'] as int),
      );
}


// enum ExpenseCategory{
//   food,
//   transport,
//   health,
//   shopping,
//   bill,
//   fun
// }