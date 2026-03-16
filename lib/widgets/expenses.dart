import 'package:flutter/material.dart';
import 'package:therrdapp/models/expense.dart';
import 'package:therrdapp/widgets/chart/chart.dart';
import 'package:therrdapp/widgets/expenses_list/expenses_list.dart';
import 'package:therrdapp/widgets/new-exoense.dart';
import 'package:therrdapp/widgets/chart/chart.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> registeredExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 100,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.leisure,
    ),
  ];
  

  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      isScrollControlled: true ,
      context: context,
       builder: (ctx) =>  NewExpense(onAddExpense: _addExpense),
       );
  }

  void _addExpense(Expense expense) {
    setState(() {
      registeredExpenses.add(expense);
    });
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = registeredExpenses.indexOf(expense);
    setState(() {
      registeredExpenses.remove(expense);
    });
  // i have been add this to tray it litter on and foolloing app with course and i will remove it later
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Expense Deleted"),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(label: 'Undo', onPressed: () {
          setState(() {
            registeredExpenses.insert(expenseIndex, expense);
          });
        }),
      ),
     );
  }
  
  @override
  Widget build(BuildContext context) {
  Widget mainContent = const Center(
    child: Text('No expenses found. start adding some!')
    );
      if (registeredExpenses.isNotEmpty) {
        mainContent = ExpensesList(expenses: registeredExpenses, onRemoveExpense: _removeExpense,);
      }
    return Scaffold(
      appBar: AppBar(
        title: const Text('A => S _ Expenses Tracker'),
        actions: [
          IconButton(
            onPressed: _openAddExpenseOverlay,
            icon: const Icon(Icons.add),
            ),
        ],
      ),
      body: Column(
        children:
         [
          Chart(expenses: registeredExpenses,), 
         Expanded (
          child: mainContent,
          ),
          
         ]
         ),
    );
  }
}
