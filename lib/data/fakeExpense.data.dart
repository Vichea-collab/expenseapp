import '../models/expense_model.dart';

final List<Expense> fakeExpenses = [
  Expense(
    title: 'Groceries',
    amount: 54.99,
    date: DateTime.now().subtract(const Duration(days: 1)),
    category: ExpenseCategory.FOOD,
  ),
  Expense(
    title: 'Electricity Bill',
    amount: 75.50,
    date: DateTime.now().subtract(const Duration(days: 3)),
    category: ExpenseCategory.UTILITIES,
  ),
  Expense(
    title: 'Movie Tickets',
    amount: 30.00,
    date: DateTime.now().subtract(const Duration(days: 2)),
    category: ExpenseCategory.ENTERTAINMENT,
  ),
  Expense(
    title: 'Gym Membership',
    amount: 45.00,
    date: DateTime.now().subtract(const Duration(days: 5)),
    category: ExpenseCategory.OTHER,
  ),
  Expense(
    title: 'Dining Out',
    amount: 60.25,
    date: DateTime.now().subtract(const Duration(days: 4)),
    category: ExpenseCategory.FOOD,
  ),
];
