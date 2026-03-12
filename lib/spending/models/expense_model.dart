class ExpenseModel {
  final double amount;
  final String type;
  final String category;

  ExpenseModel({
    required this.amount,
    required this.type,
    required this.category,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      amount: (json['amount'] as num).toDouble(),
      type: json['type'],
      category: json['category'],
    );
  }
}
