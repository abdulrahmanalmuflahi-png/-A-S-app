import 'package:flutter/material.dart';
import 'package:therrdapp/models/expense.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem(this.expense, {super.key});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(expense.title,
             style: Theme.of(context).textTheme.titleLarge,
             ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text('\$${expense.amount.toStringAsFixed(2)}'),
                const Spacer(),
                // هنا كان الخطأ: لا تكرر كلمة children مباشرة، استخدم Row أخرى
                Row(
                  children: [
                   Icon(categoryIcons[expense.category]),
                    const SizedBox(width: 8), // تم تصحيح النقطة هنا
                    Text(expense.formattedDate),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}