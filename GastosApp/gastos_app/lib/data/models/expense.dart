import 'package:gastos_app/data/models/category.dart';

class ExpenseModel {
  final int id;
  final String title;
  final double balance;
  final String createdAt;
  final CategoryModel category;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.balance,
    required this.createdAt,
    required this.category,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) => ExpenseModel(
    id: json["id"],
    title: json["title"],
    balance: json["balance"],
    createdAt: json["createdAt"],
    category: CategoryModel.fromJson(json["category"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "balance": balance,
    "createdAt": createdAt,
    "category": category.toJson(),
  };

  List<ExpenseModel> expenseListFromJson(Object? json) {
    if (json is List) {
      return json
          .map((item) => ExpenseModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }
}

class ExpenseCreateModel {
  final int id;
  final String title;
  final double balance;
  final int idCategory;

  ExpenseCreateModel({
    required this.id,
    required this.title,
    required this.balance,
    required this.idCategory,
  });

  factory ExpenseCreateModel.fromJson(Map<String, dynamic> json) =>
      ExpenseCreateModel(
        id: json["id"],
        title: json["title"],
        balance: json["balance"],
        idCategory: json["idCategory"],
      );
}
