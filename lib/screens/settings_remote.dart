import 'package:farm_pulse/screens/widget/fan_widget.dart';
import 'package:flutter/material.dart';

class SettingsRemote extends StatefulWidget {
  const SettingsRemote({super.key});

  @override
  State<SettingsRemote> createState() => _SettingsRemoteState();
}

class _SettingsRemoteState extends State<SettingsRemote> {
  int value = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(children: [FanWidget(),]),
      ],
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}