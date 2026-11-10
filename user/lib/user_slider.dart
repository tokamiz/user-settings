import 'package:flutter/material.dart';

class UserSlider extends StatelessWidget {
  const UserSlider({
    super.key,
    required this.currentValue,
    required this.divisionsSize,
    required this.minValue,
    required this.maxValue,
    required this.onChanged,
  });

  final double currentValue;
  final int divisionsSize;
  final double minValue;
  final double maxValue;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: currentValue,
      min: minValue,
      max: maxValue,
      divisions: divisionsSize,
      onChanged: onChanged,
      label: currentValue.round().toString(),
    );
  }
}
