import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/calculator_controller.dart';
import '../widgets/calculator_button.dart';
import '../widgets/display_widget.dart';

class CalculatorView extends GetView<CalculatorController> {
  const CalculatorView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final bool isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    final bool isTablet = screenSize.shortestSide > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Get.toNamed('/history'),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Calculate responsive dimensions based on available space
            final double displayHeight = _calculateDisplayHeight(constraints, isTablet, isPortrait);
            final double padding = _calculatePadding(isTablet);
            final double spacing = _calculateSpacing(isTablet);
            final int crossAxisCount = _calculateCrossAxisCount(isTablet, isPortrait);

            return Column(
              children: [
                // Display Widget
                SizedBox(
                  height: displayHeight,
                  child: Obx(
                    () => DisplayWidget(
                      display: controller.display.value,
                    ),
                  ),
                ),
                
                // Buttons Grid
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(padding),
                    child: GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: spacing,
                      crossAxisSpacing: spacing,
                      childAspectRatio: 1.0,
                      children: _buildCalculatorButtons(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  double _calculateDisplayHeight(BoxConstraints constraints, bool isTablet, bool isPortrait) {
    if (isTablet) {
      return constraints.maxHeight * (isPortrait ? 0.18 : 0.15);
    } else {
      return constraints.maxHeight * (isPortrait ? 0.25 : 0.20);
    }
  }

  double _calculatePadding(bool isTablet) {
    return isTablet ? 16.0 : 12.0;
  }

  double _calculateSpacing(bool isTablet) {
    return isTablet ? 16.0 : 12.0;
  }

  int _calculateCrossAxisCount(bool isTablet, bool isPortrait) {
    if (isTablet) {
      return isPortrait ? 5 : 6;
    } else {
      return isPortrait ? 4 : 6;
    }
  }

  List<Widget> _buildCalculatorButtons() {
    return [
      CalculatorButton(
        label: 'C',
        onPressed: controller.clear,
        isPrimary: true,
      ),
      CalculatorButton(
        label: '√',
        onPressed: controller.appendSquareRoot,
      ),
      CalculatorButton(
        label: 'x²',
        onPressed: controller.appendSquare,
      ),
      CalculatorButton(
        label: '÷',
        onPressed: () => controller.appendOperator('÷'),
      ),
      CalculatorButton(
        label: '7',
        onPressed: () => controller.appendNumber('7'),
      ),
      CalculatorButton(
        label: '8',
        onPressed: () => controller.appendNumber('8'),
      ),
      CalculatorButton(
        label: '9',
        onPressed: () => controller.appendNumber('9'),
      ),
      CalculatorButton(
        label: '×',
        onPressed: () => controller.appendOperator('×'),
      ),
      CalculatorButton(
        label: '4',
        onPressed: () => controller.appendNumber('4'),
      ),
      CalculatorButton(
        label: '5',
        onPressed: () => controller.appendNumber('5'),
      ),
      CalculatorButton(
        label: '6',
        onPressed: () => controller.appendNumber('6'),
      ),
      CalculatorButton(
        label: '-',
        onPressed: () => controller.appendOperator('-'),
      ),
      CalculatorButton(
        label: '1',
        onPressed: () => controller.appendNumber('1'),
      ),
      CalculatorButton(
        label: '2',
        onPressed: () => controller.appendNumber('2'),
      ),
      CalculatorButton(
        label: '3',
        onPressed: () => controller.appendNumber('3'),
      ),
      CalculatorButton(
        label: '+',
        onPressed: () => controller.appendOperator('+'),
      ),
      CalculatorButton(
        label: '0',
        onPressed: () => controller.appendNumber('0'),
      ),
      CalculatorButton(
        label: '.',
        onPressed: controller.appendDecimal,
      ),
      CalculatorButton(
        label: '%',
        onPressed: controller.appendPercent,
      ),
      CalculatorButton(
        label: '=',
        onPressed: controller.calculate,
        isEqual: true,
      ),
    ];
  }
}