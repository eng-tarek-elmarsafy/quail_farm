import 'package:farm_pulse/screens/model/data_of_chart.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Chart extends StatelessWidget {
  const Chart({
    required this.data,
    required this.primaryXAxis,
    required this.title,
    this.color = Colors.red,
    super.key,
  });

  final List<DataOfChart> data;
  final Color color;
  final DateTimeAxis primaryXAxis;
  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: SfCartesianChart(
        borderColor: Colors.grey,
        backgroundColor: Colors.grey.shade100,

        title: ChartTitle(
          text: title,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        zoomPanBehavior: ZoomPanBehavior(
          enablePinching: true,
          enablePanning: true,
          enableDoubleTapZooming: true,
          enableMouseWheelZooming: true,
        ),

        tooltipBehavior: TooltipBehavior(
          enable: true,
          header: '',
          format: 'point.x : point.y',
        ),

        trackballBehavior: TrackballBehavior(
          enable: true,
          activationMode: ActivationMode.singleTap,
          tooltipSettings: const InteractiveTooltip(enable: true),
        ),

        primaryXAxis: primaryXAxis,
        primaryYAxis: NumericAxis(
          axisLine: const AxisLine(width: 0),
          majorGridLines: MajorGridLines(width: 1, color: Colors.grey.shade300),
        ),

        series: <LineSeries<DataOfChart, DateTime>>[
          LineSeries<DataOfChart, DateTime>(
            dataSource: data,
            color: color,
            width: 3,
            animationDuration: 800,

            xValueMapper: (data, _) => data.time,
            yValueMapper: (data, _) => data.value,

            markerSettings: const MarkerSettings(
              isVisible: true,
              height: 6,
              width: 6,
            ),

            enableTooltip: true,
          ),
        ],
      ),
    );
  }
}
