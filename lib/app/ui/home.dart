import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/app/ui/widgets/error_widget.dart';
import 'package:weather_app/app/utils/theme.dart';
import '../controllers/weather_controller.dart';
import 'widgets/loader.dart';
import 'widgets/weather_chart.dart';
import 'package:percent_indicator/percent_indicator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<WeatherController>();
    return Scaffold(
      appBar: AppBar(title: const Text('iWeather App'), centerTitle: true),
      body: Obx(() {
        if (c.isLoading.value) return const Loader();
        if (c.hasError.value) return ErrorView(onRetry: c.manualRefresh);

        final latest = c.readings.isNotEmpty ? c.readings.first : null;
        return RefreshIndicator(
          onRefresh: c.manualRefresh,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Latest Forecast',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        c.lastForecast.value ?? 'Not available',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Temperature',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  latest != null
                                      ? '${latest.temperature}°C'
                                      : '--',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Humidity',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 6),
                                CircularPercentIndicator(
                                  radius: 40,
                                  lineWidth: 6,
                                  percent: latest != null
                                      ? (latest.humidity / 100.0).clamp(
                                          0.0,
                                          1.0,
                                        )
                                      : 0.0,
                                  center: Text(
                                    latest != null
                                        ? '${latest.humidity.toStringAsFixed(0)}%'
                                        : '--',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Recent Trends',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () => Get.toNamed('/history'),
                                icon: const Icon(Icons.history),
                              ),
                              IconButton(
                                onPressed: () => Get.toNamed('/yearly'),
                                icon: const Icon(Icons.bar_chart),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      WeatherChart(samples: c.readings),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [

                  ElevatedButton.icon(
                    onPressed: c.manualRefresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Refresh'),
style: ElevatedButton.styleFrom(
  foregroundColor: Colors.white,
  backgroundColor: Colors.lightGreen

),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => Get.toNamed('/settings'),
                    icon: const Icon(Icons.settings),
                    label: const Text('Settings'),
                    style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.lightGreen
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 36),
              Text('Clusters', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (c.clusterLabels.isEmpty) Text('No clusters yet.'),
              ...List.generate(c.clusterLabels.length, (i) {
                final label = c.clusterLabels[i];
                final count = c.clusters.where((x) => x == i).length;
                return ListTile(
                  leading: CircleAvatar(child: Text('${i + 1}')),
                  title: Text(label),
                  subtitle: Text('$count sample(s)'),
                );
              }),
              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }
}
