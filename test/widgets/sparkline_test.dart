import 'package:daily_you/widgets/sparkline.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('keeps values below the minimum inside its bounds',
      (tester) async {
    await tester.pumpWidget(const Center(
      child: SizedBox(
        width: 100,
        height: 40,
        child: Sparkline(
          values: [-5, 5],
          color: Colors.blue,
          minimum: 0,
        ),
      ),
    ));

    expect(
      find.byType(CustomPaint),
      paints
        ..path()
        ..something((method, arguments) {
          if (method != #drawPath) return false;
          final bounds = (arguments[0] as Path).getBounds();
          return bounds.top == 0 && bounds.bottom == 40;
        }),
    );
  });
}
