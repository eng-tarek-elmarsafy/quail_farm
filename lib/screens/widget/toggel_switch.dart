import 'package:flutter/material.dart';

class ToggelSwitch extends StatefulWidget {
  const ToggelSwitch({super.key, required this.value});
  final bool value;
  @override
  State<ToggelSwitch> createState() => _ToggelSwitchState();
}

class _ToggelSwitchState extends State<ToggelSwitch> {
  bool value = false;
  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 1,
      child: Switch(
        value: value,
        onChanged: (nweValue) {
          setState(() {
            value = nweValue;
          });
        },
      ),
    );
  }
}