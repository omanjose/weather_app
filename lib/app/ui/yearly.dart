import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/weather_controller.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class YearlyScreen extends StatelessWidget {
  const YearlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<WeatherController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Yearly Overview')),
      body: Obx(() {
        final data = c.readings;
        if (c.isLoading.value) return const Center(child: CircularProgressIndicator());
        if (data.isEmpty) return const Center(child: Text('No data to display'));
        // aggregate by month of current year
        final now = DateTime.now();
        final monthlyTemp = List<double>.filled(12, 0.0);
        final monthlyCount = List<int>.filled(12, 0);
        final monthlyRain = List<double>.filled(12, 0.0);
        for (var r in data) {
          if (r.timestamp.year != now.year) continue;
          final m = r.timestamp.month - 1;
          monthlyTemp[m] += r.temperature;
          monthlyRain[m] += r.rainfall;
          monthlyCount[m] += 1;
        }
        final avgTemp = List<double>.generate(12, (i) => monthlyCount[i] > 0 ? monthlyTemp[i]/monthlyCount[i] : 0.0);
        final totalRain = monthlyRain;

        return Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [
            const SizedBox(height: 8),
            Text('Average Monthly Temperature (°C)', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, meta) {
                      final idx = v.toInt();
                      if (idx < 0 || idx > 11) return const SizedBox.shrink();
                      return Text(DateFormat.MMM().format(DateTime(0, idx + 1)));
                    })),
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                  ),
                  lineBarsData: [
                    LineChartBarData(spots: List.generate(12, (i) => FlSpot(i.toDouble(), avgTemp[i])), isCurved: true)
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text('Monthly Rainfall (mm)', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SizedBox(
              height: 180,
              child: BarChart(BarChartData(
                barGroups: List.generate(12, (i) => BarChartGroupData(x: i, barRods: [BarChartRodData(toY: totalRain[i])])).toList(),
                titlesData: FlTitlesData(show: false),
              )),
            )
          ]),
        );
      }),
    );
  }
}
