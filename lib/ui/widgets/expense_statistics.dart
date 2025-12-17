import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../models/expense_model.dart';

class ExpensesStatistics extends StatelessWidget {
  final List<Expense> expenses;

  const ExpensesStatistics({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.pink.shade100, width: 2),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 12.0;
          final categories = ExpenseCategory.values;
          final columns = categories.length < 4 ? categories.length : 4;
          final computedWidth =
              (constraints.maxWidth - spacing * (columns - 1)) / columns;
          final cardWidth = math.max(60.0, computedWidth);

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: [
              for (final category in categories)
                SizedBox(
                  width: cardWidth,
                  child: CategoryCard(
                    expenses: expenses,
                    category: category,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final List<Expense> expenses;
  final ExpenseCategory category;

  const CategoryCard({
    super.key,
    required this.expenses,
    required this.category,
  });

  double get totalAmount {
    return expenses
        .where((expense) => expense.category == category)
        .fold(0.0, (total, expense) => total + expense.amount);
  }

  IconData get categoryIcon {
    switch (category) {
      case ExpenseCategory.FOOD:
        return Icons.fastfood;
      case ExpenseCategory.ENTERTAINMENT:
        return Icons.movie;
      case ExpenseCategory.UTILITIES:
        return Icons.lightbulb;
      case ExpenseCategory.OTHER:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final amountLabel = totalAmount.toStringAsFixed(0);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.lightBlue.shade200, width: 3),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '\$$amountLabel',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
          ),
          const SizedBox(height: 12),
          Icon(
            categoryIcon,
            size: 28,
            color: Colors.grey.shade700,
          ),
        ],
      ),
    );
  }
}
