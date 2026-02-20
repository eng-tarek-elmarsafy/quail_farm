import 'package:animated_toggle_switch/animated_toggle_switch.dart';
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
        AnimatedToggleSwitch<int>.rolling(
          current: value,
          values: const [0, 1, 2, 3],
          onChanged: (i) => setState(() => value = i),
          iconBuilder: (i, selected) =>
              const Icon(Icons.person, color: Colors.white, size: 20),
        ),
      ],
    );
  }
}
