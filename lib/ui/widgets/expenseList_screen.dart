import 'package:flutter/material.dart';
import '../../models/expense_model.dart';
import 'expenseCard_widget.dart';

class ExpenseList extends StatelessWidget {
  final List<Expense> expenses;
  final void Function(Expense expense, BuildContext context) onRemoveExpense;

  const ExpenseList({
    super.key,
    required this.expenses,
    required this.onRemoveExpense,
  });

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.inbox, size: 36, color: Colors.black54),
            SizedBox(height: 8),
            Text('No expenses yet. Add your first one!'),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[index];
        return Dismissible(
          key: ValueKey(
            '${expense.title}-${expense.date.toIso8601String()}-${expense.amount}',
          ),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: Colors.red.shade400,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) => onRemoveExpense(expense, context),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ExpenseCard(expense: expense),
          ),
        );
      },
    );
  }
}
