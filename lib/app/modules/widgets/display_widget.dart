import 'package:flutter/material.dart';

class DisplayWidget extends StatelessWidget {
  final String display;
  
  const DisplayWidget({
    Key? key,
    required this.display,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      // color: Colors.grey[100],
      child: Align(
        alignment: Alignment.centerRight,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            display.isEmpty ? '0' : display,
            style: TextStyle(
              fontSize: _calculateFontSize(display.length),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  double _calculateFontSize(int length) {
    if (length <= 8) return 48.0;
    if (length <= 12) return 38.0;
    // if (length <= 16) return 24.0;
    return 36.0;
  }
}