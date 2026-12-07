import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../views/favorites/favorites_view.dart';
import '../../views/home/home_view.dart';

import '../../views/products/product_list_view.dart';
import '../../views/products_detail/product_detail.view.dart';
import '../localization/app_strings.dart';

class AppRoutes {
  AppRoutes._();

  static const String productsPath = '/products';
  static const String favoritesPath = '/favorites';

  static const String productDetailPath = '/products/:id';

  static const String productsName = 'products';
  static const String favoritesName = 'favorites';
  static const String productDetailName = 'productDetail';

  static const String productIdParam = 'id';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>(
    debugLabel: 'root',
  );

  final productsNavigatorKey = GlobalKey<NavigatorState>(
    debugLabel: 'products',
  );

  final favoritesNavigatorKey = GlobalKey<NavigatorState>(
    debugLabel: 'favorites',
  );

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,

    initialLocation: AppRoutes.productsPath,

    routes: [
      GoRoute(
        path: '/',
        redirect: (context, state) {
          return AppRoutes.productsPath;
        },
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return HomeView(
            navigationShell: navigationShell,
          );
        },

        branches: [
          StatefulShellBranch(
            navigatorKey: productsNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.productsPath,
                name: AppRoutes.productsName,
                builder: (context, state) {
                  return const ProductListView();
                },
              ),
            ],
          ),

          StatefulShellBranch(
            navigatorKey: favoritesNavigatorKey,
            routes: [
              GoRoute(
                path: AppRoutes.favoritesPath,
                name: AppRoutes.favoritesName,
                builder: (context, state) {
                  return const FavoritesView();
                },
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: AppRoutes.productDetailPath,
        name: AppRoutes.productDetailName,

        builder: (context, state) {
          final productId = int.tryParse(
            state.pathParameters[
              AppRoutes.productIdParam
            ] ?? '',
          );

          if (productId == null || productId <= 0) {
            return const _RouteErrorView(
              message: AppStrings.invalidProductId,
            );
          }

          return ProductDetailView(
            productId: productId,
          );
        },
      ),
    ],

    errorBuilder: (context, state) {
      return const _RouteErrorView(
        message: AppStrings.pageNotFound,
      );
    },
  );

  ref.onDispose(router.dispose);

  return router;
});

class _RouteErrorView extends StatelessWidget {
  final String message;

  const _RouteErrorView({
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.errorTitle),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),

              const SizedBox(height: 16),

              Text(
                message,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 24),

              FilledButton(
                onPressed: () {
                  context.goNamed(
                    AppRoutes.productsName,
                  );
                },
                child: const Text(
                  AppStrings.backToProducts,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
