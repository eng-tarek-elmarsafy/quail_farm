import 'dart:math';

import 'package:farm_pulse/screens/model/data_of_chart.dart';

class GeneratedData {
  static final random = Random();

  final List<DataOfChart> temperatureData = List.generate(100, (index) {
    double base = 30 + 5 * sin(index * 0.02); // موجة ناعمة
    double noise = random.nextDouble() * 1.5 - 0.75; // اهتزاز بسيط
    return DataOfChart(
      time: DateTime(2026, 2, 18).add(Duration(minutes: index)),
      value: (base + noise),
    );
  });

  final List<DataOfChart> humidityData = List.generate(100, (index) {
    double base = 65 - 10 * sin(index * 0.02);
    double noise = random.nextDouble() * 2 - 1;
    return DataOfChart(
      time: DateTime(2026, 2, 18).add(Duration(minutes: index)),
      value: (base + noise),
    );
  });

  final List<DataOfChart> waterUsageData = List.generate(100, (index) {
    double base = 10 + 8 * max(0, sin(index * 0.05));
    double noise = random.nextDouble();
    return DataOfChart(
      time: DateTime(2026, 2, 18).add(Duration(minutes: index)),
      value: (base + noise),
    );
  });
}
