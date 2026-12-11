import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'pump_app.dart';

class _ThemeProbe extends StatelessWidget {
  const _ThemeProbe();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Size? elevated = theme.elevatedButtonTheme.style?.minimumSize
        ?.resolve(<WidgetState>{});
    final Size? outlined = theme.outlinedButtonTheme.style?.minimumSize
        ?.resolve(<WidgetState>{});
    return Text(
      'E:${elevated?.width} ${elevated?.height} '
      'O:${outlined?.width} ${outlined?.height}',
    );
  }
}

void main() {
  group('pumpApp theme wiring', () {
    testWidgets('pumps with the app button themes', (tester) async {
      await pumpApp(tester, home: const _ThemeProbe());

      // LegalHubTheme sets minimumSize: Size.fromHeight(48) (infinite width)
      // on both button themes; the framework default is finite (88x36).
      expect(find.textContaining('E:Infinity 48.0'), findsOneWidget);
      expect(find.textContaining('O:Infinity 48.0'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
