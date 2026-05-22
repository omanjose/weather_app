import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../data/weather_data.dart';


class WeatherChart extends StatelessWidget {
  final List<WeatherModel> samples; // newest-first
  const WeatherChart({super.key, required this.samples});

  @override
  Widget build(BuildContext context) {
    if (samples.isEmpty) {
      return const SizedBox(height: 200, child: Center(child: Text('No data')));
    }

    // show last 12 samples reversed (old -> new)
    final displayed = samples.take(12).toList().reversed.toList();
    final spots = displayed.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.temperature)).toList();
    final bars = displayed.asMap().entries.map((e) => BarChartGroupData(x: e.key, barRods: [
      BarChartRodData(toY: e.value.rainfall, width: 8)
    ])).toList();

    return SizedBox(
      height: 260,
      child: Column(children: [
        Expanded(
          child: LineChart(LineChartData(
            titlesData: FlTitlesData(show: false),
            gridData: FlGridData(show: true),
            borderData: FlBorderData(show: false),
            lineBarsData: [LineChartBarData(spots: spots, isCurved: true, dotData:  FlDotData(show: false))],
          )),
        ),
        SizedBox(
          height: 90,
          child: BarChart(BarChartData(
            barGroups: bars,
            titlesData: FlTitlesData(show: false),
            borderData: FlBorderData(show: false),
            gridData: FlGridData(show: false),
          )),
        )
      ]),
    );
  }
}
