class CreateExpenseRequest {
  final String title;
  final double balance;
  final int idCategory;

  CreateExpenseRequest({
    required this.title,
    required this.balance,
    required this.idCategory,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
    "balance": balance,
    "idCategory": idCategory,
  };
}
