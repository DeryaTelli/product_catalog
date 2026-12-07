import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:product_catalog/main.dart';

void main() {
  testWidgets('Catalog opens and switches to Favorites', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MiniProductCatalogApp()),
    );

    expect(tester.takeException(), isNull);
    expect(
      find.text('Ürünler burada listelenecek').hitTestable(),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(NavigationDestination, 'Favoriler'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.text('Favori ürünler burada listelenecek').hitTestable(),
      findsOneWidget,
    );
  });
}
