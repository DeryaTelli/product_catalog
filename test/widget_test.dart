import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:product_catalog/core/localization/app_strings.dart';
import 'package:product_catalog/main.dart';
import 'package:product_catalog/models/product_model.dart';
import 'package:product_catalog/models/product_response_model.dart';
import 'package:product_catalog/repositories/product_repository.dart';
import 'package:product_catalog/services/local_storage_service.dart';

class _MockProductRepository extends Mock implements ProductRepository {}

class _MockLocalStorage extends Mock implements LocalStorageService {}

void main() {
  testWidgets('Catalog opens details and switches to Favorites', (
    tester,
  ) async {
    const product = ProductModel(
      id: 1,
      title: 'Test product',
      description: 'Test description',
      price: 12,
      discountPercentage: 0,
      stock: 5,
      category: 'test',
      thumbnail: '',
      images: [],
    );
    final products = _MockProductRepository();
    when(() => products.getCategories(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => []);
    when(
      () => products.getCatalogPage(
        query: any(named: 'query'),
        category: any(named: 'category'),
        limit: any(named: 'limit'),
        skip: any(named: 'skip'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const ProductResponseModel(
        products: [product],
        total: 1,
        skip: 0,
        limit: 20,
      ),
    );
    when(
      () => products.getProductById(1, cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => product);
    final storage = _MockLocalStorage();
    when(() => storage.getString(any())).thenAnswer((_) async => null);
    when(() => storage.setString(any(), any())).thenAnswer((_) async {});

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          productRepositoryProvider.overrideWithValue(products),
          localStorageServiceProvider.overrideWithValue(storage),
        ],
        child: const MiniProductCatalogApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    await tester.tap(find.text(product.title).hitTestable());
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.productDetail), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(
      find.widgetWithText(NavigationDestination, AppStrings.favorites),
    );
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.emptyFavoritesTitle), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.theme));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.darkTheme));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
  });
}
