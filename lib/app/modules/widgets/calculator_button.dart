import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isPrimary;
  final bool isEqual;

  const CalculatorButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isPrimary = false,
    this.isEqual = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color backgroundColor;
    Color foregroundColor;

    if (isEqual) {
      backgroundColor = colorScheme.primary;
      foregroundColor = colorScheme.onPrimary;
    } else if (isPrimary) {
      backgroundColor = colorScheme.error;
      foregroundColor = colorScheme.onError;
    } else if (_isOperator(label)) {
      backgroundColor = colorScheme.secondary;
      foregroundColor = colorScheme.onSecondary;
    } else {
      backgroundColor = colorScheme.surfaceContainerHighest;
      foregroundColor = colorScheme.onSurface;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: foregroundColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool _isOperator(String label) {
    return label == '÷' ||
        label == '×' ||
        label == '-' ||
        label == '+' ||
        label == '%' ||
        label == '√' ||
        label == 'x²';
  }
}