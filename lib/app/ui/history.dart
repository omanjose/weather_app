import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/weather_controller.dart';
import 'widgets/loader.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<WeatherController>();
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: Obx(() {
        if (c.isLoading.value) return const Loader();
        if (c.readings.isEmpty) return const Center(child: Text('No data recorded yet.'));
        return ListView.separated(
          itemCount: c.readings.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, idx) {
            final w = c.readings[idx];
            return ListTile(
              leading: Icon(Icons.thermostat_outlined),
              title: Text('${w.temperature}°C • ${w.humidity}%'),
              subtitle: Text('${w.rainfall} mm • ${w.pressure} hPa'),
              trailing: Text('${w.timestamp.hour}:${w.timestamp.minute.toString().padLeft(2, '0')}'),
            );
          },
        );
      }),
    );
  }
}
