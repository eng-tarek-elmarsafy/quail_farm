import 'package:farm_pulse/screens/model/generated_data.dart';
import 'package:farm_pulse/screens/widget/chart.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Chart(
              data: [...GeneratedData().temperatureData],
              primaryXAxis: DateTimeAxis(
                intervalType: DateTimeIntervalType.auto,
              ),
              title: '(°C) درجة الحرارة',
              color: Color(0xffff5252),
            ),
            const SizedBox(height: 20),
            Chart(
              data: [...GeneratedData().humidityData],
              primaryXAxis: DateTimeAxis(
                intervalType: DateTimeIntervalType.auto,
              ),
              title: '(%) نسبة الرطوبة',
              color: Color(0xff4caf50),
            ),
            const SizedBox(height: 20),
            Chart(
              data: [...GeneratedData().waterUsageData],
              primaryXAxis: DateTimeAxis(
                intervalType: DateTimeIntervalType.auto,
              ),
              title: 'استهلاك الماء (لتر)',
              color: Color(0xff2196f3),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}