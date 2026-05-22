import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/weather_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<WeatherController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Obx(()
        => Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Dark mode'),
                value: c.isDarkMode.value,
                onChanged: (_) => c.toggleTheme(),
              ),
              SwitchListTile(
                title: const Text('Auto-refresh & clustering'),
                subtitle: const Text(
                  'Auto recompute clusters & forecast periodically',
                ),
                value: c.autoRefresh.value,
                onChanged: (_) => c.toggleAutoRefresh(),
              ),
              ListTile(
                leading: const Icon(Icons.delete_forever),
                title: const Text('Clear all data'),
                onTap: () async {
                  final ok = await Get.dialog<bool>(
                    AlertDialog(
                      title: const Text('Confirm'),
                      content: const Text('Delete all stored weather data?'),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(result: false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Get.back(result: true),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );
                  if (ok == true) {
                    // await Get.find<WeatherController>()._repo.clear(); // ignore: invalid_use_of_protected_member
                    await Get.find<WeatherController>().manualRefresh();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
