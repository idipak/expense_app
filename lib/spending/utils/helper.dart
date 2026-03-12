// Sample data
/* 
  {
    "amount": 2000,
    "type": "debit",
    "category": "Food"
  },

  */

import 'package:easy_key/spending/models/category_wise_expense_model.dart';
import 'package:easy_key/spending/models/expense_model.dart';

CategoryWiseExpenseModel getSeparatedData(List<ExpenseModel> data) {
  Map<String, List<ExpenseModel>> expenseMap = {};
  Map<String, double> categoryWiseExpense = {};

  for (int i = 0; i < data.length; i++) {
    final expense = data[i];
    final category = expense.category;
    if (expenseMap.containsKey(category)) {
      expenseMap[category] = [...expenseMap[category] ?? [], expense];
      categoryWiseExpense[category] =
          (categoryWiseExpense[category] ?? 0) + expense.amount;
    } else {
      expenseMap[category] = [expense];
      categoryWiseExpense[category] = expense.amount;
    }
  }
  return CategoryWiseExpenseModel(expenseMap, categoryWiseExpense);
}
