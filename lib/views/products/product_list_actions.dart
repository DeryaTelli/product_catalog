import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../core/routes/app_navigation.dart';
import '../../models/product_model.dart';
import '../../viewmodels/category_viewmodel.dart';
import '../../viewmodels/product_list_viewmodel.dart';
import '../common/favorite_feedback_actions.dart';

class ProductListActions {
  final WidgetRef ref;
  final TextEditingController searchController;
  final ScrollController scrollController;

  ProductListActions({
    required this.ref,
    required this.searchController,
    required this.scrollController,
  });

  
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

    AppNavigation.openProductDetail(
      context,
      product.id,
    );
  }

  Future<void> toggleFavorite(
    BuildContext context,
    ProductModel product,
  ) {
    return FavoriteFeedbackActions.toggleFavorite(
      context,
      ref,
      product,
    );
  }
}