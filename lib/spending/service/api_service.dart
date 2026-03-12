import 'package:easy_key/spending/models/expense_model.dart';

class ApiService {
  final sample = [
    {"amount": 2000, "type": "debit", "category": "Food"},
    {"amount": 5000, "type": "debit", "category": "Shopping"},
    {"amount": 1500, "type": "debit", "category": "Food"},
    {"amount": 60000, "type": "credit", "category": "Salary"},
    {"amount": 800, "type": "debit", "category": "Transport"},
  ];

  Future<List<ExpenseModel>> getExpenses() async {
    await Future.delayed(const Duration(seconds: 1));

    final expenseList = sample.map((e) => ExpenseModel.fromJson(e)).toList();
    return expenseList.where((e) => e.type == 'debit').toList();
  }
}
