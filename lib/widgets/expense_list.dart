import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../theme/app_theme.dart';
import 'expense_card.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expenses,
    required this.emptyMessage,
    required this.onEdit,
    required this.onDelete,
    this.header,
  });

  final List<Expense> expenses;
  final String emptyMessage;
  final Widget? header;
  final void Function(Expense expense) onEdit;
  final void Function(Expense expense) onDelete;

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty && header == null) {
      return Center(
        child: Text(
          emptyMessage,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: (header != null ? 1 : 0) +
          expenses.length +
          (expenses.isEmpty ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (header != null && index == 0) return header!;

        final offset = header != null ? 1 : 0;

        if (expenses.isEmpty && index == offset) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              emptyMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          );
        }

        final expense = expenses[index - offset];
        return ExpenseCard(
          expense: expense,
          onEdit: () => onEdit(expense),
          onDelete: () => onDelete(expense),
        );
      },
    );
  }
}
