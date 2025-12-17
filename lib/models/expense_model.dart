enum ExpenseCategory {
  FOOD,
  UTILITIES,
  ENTERTAINMENT,
  OTHER,
}

class Expense {
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseCategory category;

  const Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });
}
