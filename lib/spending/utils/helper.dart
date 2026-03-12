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
import 'package:flutter/material.dart';

mixin Helper {
  CategoryWiseExpenseModel getSeparatedData(List<ExpenseModel> data) {
    Map<String, List<ExpenseModel>> expenseMap = {};
    Map<String, double> categoryWiseExpense = {};
    double totalExpense = 0;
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
      totalExpense += expense.amount;
    }
    return CategoryWiseExpenseModel(
      expenseMap,
      categoryWiseExpense,
      totalExpense,
    );
  }

  IconData getIconForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.fastfood_rounded;
      case 'transport':
      case 'transportation':
        return Icons.directions_car_rounded;
      case 'utilities':
        return Icons.bolt_rounded;
      case 'entertainment':
        return Icons.movie_creation_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  Color getColorForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Colors.orange;
      case 'transport':
      case 'transportation':
        return Colors.blue;
      case 'utilities':
        return Colors.purple;
      case 'entertainment':
        return Colors.pink;
      case 'shopping':
        return Colors.teal;
      default:
        return Colors.indigo;
    }
  }
}
