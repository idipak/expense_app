import 'package:easy_key/spending/models/expense_model.dart';
import 'package:flutter/material.dart';

class ExpenseListTile extends StatelessWidget {
  final ExpenseModel expense;
  const ExpenseListTile({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 4.0,
      ),
      title: Text(
        expense.type,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          color: Color(0xFF1E293B),
          fontSize: 15,
        ),
      ),
      trailing: Text(
        '-\$${expense.amount.toStringAsFixed(2)}',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade700,
          fontSize: 15,
        ),
      ),
    );
  }
}
