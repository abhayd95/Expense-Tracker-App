import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class BudgetsScreen extends StatelessWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.budgets),
      ),
      body: const Center(
        child: Text('Budgets Screen - Coming Soon'),
      ),
    );
  }
}