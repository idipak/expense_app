import 'package:easy_key/spending/models/expense_model.dart';

class CategoryWiseExpenseModel {
  Map<String, List<ExpenseModel>> groupedExpense;
  Map<String, double> groupedExpensAmount;

  CategoryWiseExpenseModel(this.groupedExpense, this.groupedExpensAmount);
}
