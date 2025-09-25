import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_utils.dart';

class RecentTransactions extends StatelessWidget {
  final DateTime selectedMonth;

  const RecentTransactions({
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
                  'Recent Transactions',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // Navigate to transactions screen
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTransactionList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionList() {
    // Mock data - will be replaced with actual data from providers
    final transactions = [
      _TransactionData(
        title: 'Food',
        subtitle: 'Restaurant',
        amount: -250.0,
        icon: Icons.restaurant,
        color: Colors.orange,
        date: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      _TransactionData(
        title: 'Salary',
        subtitle: 'Monthly salary',
        amount: 5000.0,
        icon: Icons.work,
        color: Colors.green,
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      _TransactionData(
        title: 'Transport',
        subtitle: 'Uber ride',
        amount: -120.0,
        icon: Icons.directions_car,
        color: Colors.blue,
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
      _TransactionData(
        title: 'Shopping',
        subtitle: 'Online purchase',
        amount: -800.0,
        icon: Icons.shopping_bag,
        color: Colors.pink,
        date: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];

    return Column(
      children: transactions.map((transaction) => _buildTransactionItem(transaction)).toList(),
    );
  }

  Widget _buildTransactionItem(_TransactionData transaction) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: transaction.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              transaction.icon,
              color: transaction.color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  transaction.subtitle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                CurrencyUtils.formatAmount(transaction.amount),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: transaction.amount > 0 
                      ? AppTheme.incomeColor
                      : AppTheme.expenseColor,
                ),
              ),
              Text(
                _formatDate(transaction.date),
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else {
      return 'Just now';
    }
  }
}

class _TransactionData {
  final String title;
  final String subtitle;
  final double amount;
  final IconData icon;
  final Color color;
  final DateTime date;

  const _TransactionData({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    required this.color,
    required this.date,
  });
}
