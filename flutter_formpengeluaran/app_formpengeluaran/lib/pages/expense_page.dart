import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

import '../model/expense.dart';
import '../widgets/expense_form.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  final Box box = Hive.box('expenses');

  // ================= DATA =================
  List<Expense> get expenses {
    return box.values
        .map((e) => Expense.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  void _addExpense(Expense expense) {
    box.add(expense.toMap());
    setState(() {});
  }

  void _deleteExpense(int index) {
    box.deleteAt(index);
    setState(() {});
  }

  // ================= TOTAL MINGGUAN =================
  Map<int, double> get weeklyTotals {
    final Map<int, double> totals = {};
    final now = DateTime.now();
    final startOfWeek =
        now.subtract(Duration(days: now.weekday - 1));

    for (var e in expenses) {
      if (e.date.isAfter(startOfWeek)) {
        totals[e.date.weekday] =
            (totals[e.date.weekday] ?? 0) + e.amount.toDouble();
      }
    }
    return totals;
  }

  double get weeklyTotalAmount =>
      weeklyTotals.values.fold(0, (a, b) => a + b);

  // ================= TOTAL PER KATEGORI =================
  Map<String, double> get categoryTotals {
    final Map<String, double> totals = {};
    for (var e in expenses) {
      totals[e.category] =
          (totals[e.category] ?? 0) + e.amount.toDouble();
    }
    return totals;
  }

  // ================= SUMMARY HEADER =================
  Widget buildSummaryHeader() {
    return Card(
      elevation: 0,
      color: Colors.indigo,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Total Minggu Ini',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 8),
            Text(
              'Rp ${weeklyTotalAmount.toInt()}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= GRAFIK MINGGUAN =================
  Widget buildWeeklyChart() {
    const days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pengeluaran Mingguan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  gridData: FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    leftTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) =>
                            Text(days[value.toInt() - 1]),
                      ),
                    ),
                  ),
                  barGroups: List.generate(7, (index) {
                    final day = index + 1;
                    final total = weeklyTotals[day] ?? 0;

                    return BarChartGroupData(
                      x: day,
                      barRods: [
                        BarChartRodData(
                          toY: total,
                          width: 18,
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.indigo,
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= GRAFIK KATEGORI =================
  Widget buildCategoryChart() {
    if (categoryTotals.isEmpty) return const SizedBox();

    final colors = [
      Colors.indigo,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
    ];

    int i = 0;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pengeluaran per Kategori',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 50,
                  sectionsSpace: 2,
                  sections: categoryTotals.entries.map((e) {
                    final color = colors[i % colors.length];
                    i++;

                    return PieChartSectionData(
                      color: color,
                      value: e.value,
                      title: e.key,
                      radius: 80,
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= LIST ITEM =================
  Widget buildExpenseItem(Expense e, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(
          e.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${e.category} • ${DateFormat('dd MMM yyyy').format(e.date)}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Rp ${e.amount}'),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _deleteExpense(index),
            ),
          ],
        ),
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengeluaran'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: buildSummaryHeader(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: buildWeeklyChart(),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: buildCategoryChart(),
          ),
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Daftar Pengeluaran',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ...expenses.asMap().entries.map(
                (e) => buildExpenseItem(e.value, e.key),
              ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => ExpenseForm(onSubmit: _addExpense),
          );
        },
      ),
    );
  }
}
