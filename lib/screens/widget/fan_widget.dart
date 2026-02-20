import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FanWidget extends StatefulWidget {
  const FanWidget({super.key});

  @override
  State<FanWidget> createState() => _FanWidgetState();
}

class _FanWidgetState extends State<FanWidget>
    with SingleTickerProviderStateMixin {
  bool value = false;

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggleFan(bool newValue) {
    setState(() {
      value = newValue;
    });

    if (value) {
      _controller.repeat(); // تلف
    } else {
      _controller.stop(); // تقف
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(height: 20),

        RotationTransition(
          turns: _controller,
          child: SvgPicture.asset(
            'assets/images/mode_fan_24dp_E3E3E3_FILL0_wght400_GRAD0_opsz24.svg',
            color: Colors.black,
            width: 60,
          ),
        ),
        Switch(value: value, onChanged: toggleFan),
        SizedBox(width: 12),
        const Text(
          'تشغيل المروحه',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
