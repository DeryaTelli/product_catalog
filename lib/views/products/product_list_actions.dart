import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:product_catalog/viewmodels/category_viewmodel.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/app_strings.dart';
import '../../core/routes/app_routers.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../models/product_model.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../viewmodels/product_list_viewmodel.dart';

class ProductListActions {
  ProductListActions({
    required this.ref,
    required this.searchController,
    required this.scrollController,
  });

  final WidgetRef ref;
  final TextEditingController searchController;
  final ScrollController scrollController;

  
  void onScroll() {
    if (!scrollController.hasClients) return;

    final position = scrollController.position;

    if (position.extentAfter >
        AppConstants.paginationThreshold) {
      return;
    }

    final asyncState = ref.read(
      productListViewModelProvider,
    );

    if (asyncState.isLoading || asyncState.hasError) {
      return;
    }

    final currentState = asyncState.asData?.value;

    if (currentState == null ||
        currentState.isLoadingMore ||
        !currentState.hasMore ||
        currentState.loadMoreError != null) {
      return;
    }

    unawaited(loadMore());
  }

  Future<void> loadMore() {
    return ref
        .read(productListViewModelProvider.notifier)
        .loadMore();
  }

  

  void _scrollToTop() {
    if (scrollController.hasClients) {
      scrollController.jumpTo(0);
    }
  }

  

  void search(String value) {
    final oldQuery = ref.read(
      productSearchQueryProvider,
    );

    if (oldQuery == value.trim()) return;

    ref
        .read(productListViewModelProvider.notifier)
        .search(value);

    _scrollToTop();
  }

  void clearSearch() {
    searchController.clear();
    search('');
  }

  
  void selectCategory(
    BuildContext context,
    String? category,
  ) {
    final oldCategory = ref.read(
      selectedCategoryProvider,
    );

    if (oldCategory == category) return;

    FocusScope.of(context).unfocus();

    ref
        .read(productListViewModelProvider.notifier)
        .selectCategory(category);

    _scrollToTop();
  }

  void clearFilters() {
    searchController.clear();

    final notifier = ref.read(
      productListViewModelProvider.notifier,
    );

    notifier.search('');
    notifier.selectCategory(null);

    _scrollToTop();
  }

  

  Future<void> refreshProducts() {
    return ref
        .read(productListViewModelProvider.notifier)
        .refreshProducts();
  }

 

  void openProductDetail(
    BuildContext context,
    ProductModel product,
  ) {
    FocusScope.of(context).unfocus();

    context.pushNamed(
      AppRoutes.productDetailName,
      pathParameters: {
        AppRoutes.productIdParam: product.id.toString(),
      },
    );
  }


  Future<void> toggleFavorite(
    BuildContext context,
    ProductModel product,
  ) async {
    try {
      await ref
          .read(favoriteViewModelProvider.notifier)
          .toggleFavorite(product);
    } catch (_) {
      if (!context.mounted) return;

      SnackBarHelper.show(
        context,
        AppStrings.favoriteOperationError,
      );
    }
  }
}