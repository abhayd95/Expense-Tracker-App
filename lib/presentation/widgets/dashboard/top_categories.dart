import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_strings.dart';

class TopCategories extends StatelessWidget {
  final DateTime selectedMonth;

  const TopCategories({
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
            Text(
              'Top Categories',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: Row(
                children: [
                  // Pie chart
                  Expanded(
                    flex: 2,
                    child: PieChart(
                      PieChartData(
                        sections: _buildPieChartSections(),
                        centerSpaceRadius: 40,
                        sectionsSpace: 2,
                      ),
                    ),
                  ),
                  // Legend
                  Expanded(
                    flex: 1,
                    child: _buildLegend(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections() {
    final categories = [
      _CategoryData('Food', 1200, Colors.orange),
      _CategoryData('Transport', 800, Colors.blue),
      _CategoryData('Shopping', 600, Colors.pink),
      _CategoryData('Bills', 400, Colors.purple),
      _CategoryData('Other', 300, Colors.grey),
    ];

    final total = categories.fold<double>(0, (sum, category) => sum + category.amount);

    return categories.map((category) {
      return PieChartSectionData(
        color: category.color,
        value: category.amount,
        title: '${((category.amount / total) * 100).toInt()}%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  Widget _buildLegend() {
    final categories = [
      _CategoryData('Food', 1200, Colors.orange),
      _CategoryData('Transport', 800, Colors.blue),
      _CategoryData('Shopping', 600, Colors.pink),
      _CategoryData('Bills', 400, Colors.purple),
      _CategoryData('Other', 300, Colors.grey),
    ];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: categories.map((category) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: category.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  category.name,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _CategoryData {
  final String name;
  final double amount;
  final Color color;

  const _CategoryData(this.name, this.amount, this.color);
}
