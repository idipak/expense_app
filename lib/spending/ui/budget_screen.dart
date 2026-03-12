import 'package:easy_key/spending/models/expense_model.dart';
import 'package:easy_key/spending/service/api_service.dart';
import 'package:easy_key/spending/ui/widgets/expense_list_tile.dart';
import 'package:easy_key/spending/ui/widgets/total_sumary.dart';
import 'package:easy_key/spending/utils/helper.dart';
import 'package:flutter/material.dart';

class BugetScreen extends StatefulWidget {
  const BugetScreen({super.key});

  @override
  State<BugetScreen> createState() => _BugetScreenState();
}

class _BugetScreenState extends State<BugetScreen> with Helper {
  final service = ApiService();
  late Future<List<ExpenseModel>> _expensesFuture;

  @override
  void initState() {
    super.initState();
    _expensesFuture = service.getExpenses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expenses')),
      body: FutureBuilder<List<ExpenseModel>>(
        future: _expensesFuture,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final expenses = snapshot.data ?? [];
            
            final result = getSeparatedData(expenses);
            final totalSpent = result.totalExpense;
            final allExpenseGrouped = result.groupedExpense;
            final keys = allExpenseGrouped.keys.toList();

            return Column(
              children: [
                // Total Summary
                TotalSumary(totalSpent: totalSpent),
                // Expanded list of categories
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 8.0,
                    ),
                    itemCount: keys.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 24),
                    itemBuilder: (context, index) {
                      final category = keys[index];
                      final categoryExpense = allExpenseGrouped[category] ?? [];
                      final categoryTotal = categoryExpense.fold<double>(
                        0,
                        (sum, expense) => sum + expense.amount,
                      );

                      final catColor = getColorForCategory(category);
                      final catIcon = getIconForCategory(category);

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category Header
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 8.0,
                              right: 8.0,
                              bottom: 12.0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: catColor.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Icon(
                                        catIcon,
                                        color: catColor,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      category,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade800,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '\$${categoryTotal.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Nested List
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.grey.shade200),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.01),
                                  blurRadius: 5,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              itemCount: categoryExpense.length,
                              separatorBuilder: (context, insideIndex) =>
                                  Divider(
                                    color: Colors.grey.shade100,
                                    height: 1,
                                    thickness: 1,
                                  ),
                              itemBuilder: (context, insideIndex) {
                                final singleExpense =
                                    categoryExpense[insideIndex];
                                return ExpenseListTile(expense: singleExpense);
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            );
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Failed to load expenses'));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
