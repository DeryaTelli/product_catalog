import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'app_routers.dart';

class AppNavigation {
  AppNavigation._();


  static void openProductDetail(
    BuildContext context,
    int productId,
  ) {
    context.pushNamed(
      AppRoutes.productDetailName,

      pathParameters: {
        AppRoutes.productIdParam: productId.toString(),
      },
    );
  }

  static void backToProducts(
    BuildContext context,
  ) {
    context.goNamed(
      AppRoutes.productsName,
    );
  }

 
  static void goToFavorites(
    BuildContext context,
  ) {
    context.goNamed(
      AppRoutes.favoritesName,
    );
  }
}