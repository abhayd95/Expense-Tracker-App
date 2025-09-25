import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class BudgetOverview extends StatelessWidget {
  final DateTime selectedMonth;

  const BudgetOverview({
    super.key,
    required this.selectedMonth,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Budget Overview',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // Navigate to budgets screen
                  },
                  child: const Text('Manage'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildBudgetItem('Food', 1000, 750, Colors.orange),
            const SizedBox(height: 12),
            _buildBudgetItem('Transport', 800, 600, Colors.blue),
            const SizedBox(height: 12),
            _buildBudgetItem('Shopping', 2000, 1800, Colors.pink),
          ],
        ),
      ),
    );
  }

  Widget _buildBudgetItem(String category, double limit, double spent, Color color) {
    final percentage = spent / limit;
    final isOverBudget = percentage > 1.0;
    final isWarning = percentage > 0.8;
    
    Color progressColor;
    if (isOverBudget) {
      progressColor = Colors.red;
    } else if (isWarning) {
      progressColor = Colors.orange;
    } else {
      progressColor = Colors.green;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              category,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${(percentage * 100).toInt()}%',
              style: TextStyle(
                color: progressColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: percentage.clamp(0.0, 1.0),
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(progressColor),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '₹${spent.toInt()} of ₹${limit.toInt()}',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            if (isOverBudget)
              Text(
                'Over budget',
                style: TextStyle(
                  color: progressColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
