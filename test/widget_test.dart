import 'package:flutter_test/flutter_test.dart';
import 'package:santripay_mobile/main.dart';

void main() {
  testWidgets('Role selection opens the Santri preview', (tester) async {
    await tester.pumpWidget(const ArraudhohSantriPayApp());
    await tester.pumpAndSettle();
    final role = find.text('Santri');
    await tester.ensureVisible(role);
    await tester.tap(role);
    await tester.pumpAndSettle();
    final demo = find.text('Lihat demo tanpa akun');
    await tester.ensureVisible(demo);
    await tester.tap(demo);
    await tester.pumpAndSettle();
    expect(find.text('Assalamu’alaikum'), findsOneWidget);
    expect(find.text('Rp 75.000'), findsOneWidget);
    await tester.tap(find.byTooltip('Sembunyikan saldo'));
    await tester.pumpAndSettle();
    expect(find.text('••••••••'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
