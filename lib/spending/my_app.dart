import 'package:flutter/material.dart';
import 'package:easy_key/spending/service/api_service.dart';
import 'package:easy_key/spending/utils/helper.dart';
import 'package:easy_key/spending/models/expense_model.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Budget')),
        body: BugetScreen(),
      ),
    );
  }
}

class BugetScreen extends StatefulWidget {
  const BugetScreen({super.key});

  @override
  State<BugetScreen> createState() => _BugetScreenState();
}

class _BugetScreenState extends State<BugetScreen> {
  final service = ApiService();
  late Future<List<ExpenseModel>> _expensesFuture;

  @override
  void initState() {
    super.initState();
    _expensesFuture = service.getExpenses();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _expensesFuture,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final result = getSeparatedData(snapshot.data ?? []);
          final allExpenseGrouped = result.groupedExpense;
          final keys = allExpenseGrouped.keys.toList();

          return ListView.builder(
            itemCount: keys.length,
            itemBuilder: (context, index) {
              final category = keys[index];
              final categoryExpense = allExpenseGrouped[category] ?? [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      category,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ListView.builder(
                    itemCount: categoryExpense.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, insideIndex) {
                      final singleExpense = categoryExpense[insideIndex];
                      return ListTile(
                        title: Text('\$${singleExpense.amount}'),
                        subtitle: Text(singleExpense.category),
                      );
                    },
                  ),
                ],
              );
            },
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
