import 'package:flutter/material.dart';
import '../../models/expense_model.dart';
import 'package:intl/intl.dart';

class ExpenseCard extends StatelessWidget {
  final Expense expense;

  const ExpenseCard({super.key, required this.expense});

  Icon get categoryIcon {
    switch (expense.category) {
      case ExpenseCategory.FOOD:
        return Icon(Icons.fastfood);
      case ExpenseCategory.UTILITIES:
        return Icon(Icons.lightbulb);
      case ExpenseCategory.ENTERTAINMENT:
        return Icon(Icons.movie);
      case ExpenseCategory.OTHER:
        return Icon(Icons.miscellaneous_services);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(8),
      child: ListTile(
        title: Text(expense.title),
        subtitle: Text("${expense.amount.toStringAsFixed(0)} USD"),
        trailing: SizedBox(
          width: 120,
          child: Row(
            children: [
              categoryIcon,
              SizedBox(width: 10),
              Text(DateFormat.yMd().format(expense.date)),
            ],
          ),
        ),
      ),
    );
  }
}
