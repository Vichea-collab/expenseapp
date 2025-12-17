import 'package:flutter/material.dart';
import '../../data/fakeExpense.data.dart';
import '../../models/expense_model.dart';
import '../widgets/expenseList_screen.dart';
import '../widgets/expense_statistics.dart';
import '../widgets/form.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Expense> _expenses = List.of(fakeExpenses);

  void handleCreateExpense(
    String title,
    double amount,
    DateTime date,
    ExpenseCategory category,
  ) {
    setState(() {
      _expenses.add(
        Expense(
          title: title,
          amount: amount,
          date: date,
          category: category,
        ),
      );
    });
  }

  void _removeExpense(Expense expense, BuildContext context) {
    final expenseIndex = _expenses.indexOf(expense);
    if (expenseIndex == -1) return;

    setState(() {
      _expenses.removeAt(expenseIndex);
    });

    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: const Text('Expense removed'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () {
              setState(() {
                _expenses.insert(expenseIndex, expense);
              });
            },
          ),
        ),
      );
  }

  void openAddExpenseModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return ExpenseForm(onCreateExpense: handleCreateExpense);
      },
    );    
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Expense App"),
          backgroundColor: Colors.blue,
          actions: [
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.add),

                onPressed: () => openAddExpenseModal(context),
              ),
            )
          ],
        ),
        body: Container(
          color: Colors.blue[200],
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 20),
            child: Column(
              children: [
                ExpensesStatistics(expenses: _expenses),
                Expanded(
                  child: ExpenseList(
                    expenses: _expenses,
                    onRemoveExpense: _removeExpense,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
