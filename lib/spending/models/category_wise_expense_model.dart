import 'package:easy_key/spending/models/expense_model.dart';

class CategoryWiseExpenseModel {
  Map<String, List<ExpenseModel>> groupedExpense;
  Map<String, double> groupedExpensAmount;
  double totalExpense;
  CategoryWiseExpenseModel(this.groupedExpense, this.groupedExpensAmount, this.totalExpense);
}
