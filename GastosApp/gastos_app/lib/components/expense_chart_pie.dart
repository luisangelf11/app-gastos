import 'package:fl_chart/fl_chart.dart'
    show
        PieChartSectionData,
        PieChart,
        FlBorderData,
        PieChartData,
        PieTouchData,
        FlTouchEvent;
import 'package:flutter/material.dart';

const List<Color> pieColors = [
  Colors.green,
  Colors.blue,
  Colors.indigoAccent,
  Colors.amber,
  Colors.redAccent,
  Colors.deepOrange,
  Colors.brown,
];

List<PieChartSectionData> getSections(
  Map<String, double> totals,
  double total,
  int touchedIndex,
) {
  int i = 0;
  return totals.entries.map((entry) {
    final isTouched = i == touchedIndex;
    final category = entry.key;
    final balance = entry.value;
    final color = pieColors[i % pieColors.length];
    final porcentaje = (balance / total) * 100;

    final radius = isTouched ? 90.0 : 80.0;
    final titleFontSize = isTouched ? 16.0 : 14.0;

    i++;

    return PieChartSectionData(
      value: balance,
      title: isTouched ? '${porcentaje.toStringAsFixed(1)}%' : '',
      color: color,
      radius: radius,
      titleStyle: TextStyle(
        fontSize: titleFontSize,
        fontWeight: FontWeight.bold,
        color: isTouched ? Colors.black : Colors.white,
      ),
      badgeWidget: isTouched
          ? Text(
              category,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            )
          : null,
      badgePositionPercentageOffset: 1.0,
      showTitle: true,
    );
  }).toList();
}

class ExpenseChartPie extends StatefulWidget {
  final Map<String, double> expenseGroup;
  const ExpenseChartPie({super.key, required this.expenseGroup});

  @override
  State<ExpenseChartPie> createState() => _ExpenseChartPieState();
}

class _ExpenseChartPieState extends State<ExpenseChartPie> {
  int touchedIndex = -1;
  calculateTotal() {
    final x = widget.expenseGroup.values.fold(0.0, (sum, monto) => sum + monto);
    return x;
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.5,
      child: Column(
        children: [
          Expanded(
            child: PieChart(
              PieChartData(
                sections: getSections(
                  widget.expenseGroup,
                  calculateTotal(),
                  touchedIndex,
                ),
                borderData: FlBorderData(show: false),
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                pieTouchData: PieTouchData(
                  touchCallback: (FlTouchEvent event, pieTouchResponse) {
                    setState(() {
                      if (!event.isInterestedForInteractions ||
                          pieTouchResponse == null ||
                          pieTouchResponse.touchedSection == null) {
                        touchedIndex = -1;
                        return;
                      }
                      touchedIndex =
                          pieTouchResponse.touchedSection!.touchedSectionIndex;
                    });
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
