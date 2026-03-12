import 'package:easy_key/spending/models/expense_model.dart';

class ApiService {
  final sample = [
    {"amount": 2000, "type": "debit", "category": "Food"},
    {"amount": 5000, "type": "debit", "category": "Shopping"},
    {"amount": 1500, "type": "debit", "category": "Food"},
    {"amount": 60000, "type": "credit", "category": "Salary"},
    {"amount": 800, "type": "debit", "category": "Transport"},
    {"amount": 1000, "type": "debit", "category": "Food"},
    {"amount": 2000, "type": "debit", "category": "Entertainment"},
    {"amount": 4000, "type": "debit", "category": "Transport"},
    {"amount": 5000, "type": "debit", "category": "Shopping"},
    {"amount": 6000, "type": "debit", "category": "Food"},
    {"amount": 7000, "type": "debit", "category": "Transport"},
    {"amount": 8000, "type": "debit", "category": "Shopping"},
    {"amount": 10000, "type": "debit", "category": "Utilities"},
  ];

  Future<List<ExpenseModel>> getExpenses() async {
    await Future.delayed(const Duration(seconds: 1));

    final expenseList = sample.map((e) => ExpenseModel.fromJson(e)).toList();
    return expenseList.where((e) => e.type == 'debit').toList();
  }
}
