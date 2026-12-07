import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/app_exception.dart';
import '../core/utils/debouncer.dart';
import '../models/product_list_state.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';
import 'category_viewmodel.dart';

final productSearchQueryProvider =
    NotifierProvider<ProductSearchQuery, String>(
  ProductSearchQuery.new,
);

class ProductSearchQuery extends Notifier<String> {
  @override
  String build() => '';

  void updateQuery(String query) {
    final normalizedQuery = query.trim();

    if (state == normalizedQuery) return;

    state = normalizedQuery;
  }
}

final productListViewModelProvider =
    AsyncNotifierProvider<
        ProductListViewModel,
        ProductListState>(
  ProductListViewModel.new,
  retry: (retryCount, error) => null,
);

class ProductListViewModel
    extends AsyncNotifier<ProductListState> {
  CancelToken? _activeCancelToken;

  String _activeQuery = '';

  String? _activeCategory;

  @override
  Future<ProductListState> build() async {
    final repository = ref.watch(
      productRepositoryProvider,
    );

    final query = ref.watch(
      productSearchQueryProvider,
    );

    final category = ref.watch(
      selectedCategoryProvider,
    );

    final cancelToken = CancelToken();

    _activeCancelToken = cancelToken;
    _activeQuery = query;
    _activeCategory = category;

    final debouncer = Debouncer(
      duration: AppConstants.searchDebounceDuration,
    );

    final debounceCompleter = Completer<void>();

    ref.onDispose(() {
      debouncer.dispose();

      if (!cancelToken.isCancelled) {
        cancelToken.cancel();
      }

      if (!debounceCompleter.isCompleted) {
        debounceCompleter.complete();
      }
    });

    if (query.isNotEmpty) {
      debouncer.run(() {
        if (!debounceCompleter.isCompleted) {
          debounceCompleter.complete();
        }
      });

      await debounceCompleter.future;
    }

    if (cancelToken.isCancelled) {
      throw const AppException(
        'İstek iptal edildi.',
      );
    }

    final response = await repository.getCatalogPage(
      query: query,
      category: category,
      limit: AppConstants.pageSize,
      skip: 0,
      cancelToken: cancelToken,
    );

    final nextSkip =
        response.skip + response.products.length;

    return ProductListState(
      products: List<ProductModel>.unmodifiable(
        response.products,
      ),
      total: response.total,
      nextSkip: nextSkip,
      hasMore: response.products.isNotEmpty &&
          nextSkip < response.total,
    );
  }

  void search(String query) {
    ref
        .read(productSearchQueryProvider.notifier)
        .updateQuery(query);
  }

  void selectCategory(String? category) {
    ref
        .read(selectedCategoryProvider.notifier)
        .selectCategory(category);
  }

  Future<void> refreshProducts() async {
    ref.invalidateSelf();

    try {
      await future;
    } catch (_) {
      // İlk sayfa hatası AsyncError üzerinden gösterilir.
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.hasError) return;

    final currentState = state.asData?.value;

    final cancelToken = _activeCancelToken;

    if (currentState == null ||
        currentState.isLoadingMore ||
        !currentState.hasMore ||
        cancelToken == null ||
        cancelToken.isCancelled) {
      return;
    }

    final query = ref.read(
      productSearchQueryProvider,
    );

    final category = ref.read(
      selectedCategoryProvider,
    );

    // Filtre değişti ancak yeni build henüz başlamadıysa
    // eski liste için yeni istek göndermiyoruz.
    if (query != _activeQuery ||
        category != _activeCategory) {
      return;
    }

    final repository = ref.read(
      productRepositoryProvider,
    );

    state = AsyncData(
      currentState.copyWith(
        isLoadingMore: true,
        clearLoadMoreError: true,
      ),
    );

    try {
      final response =
          await repository.getCatalogPage(
        query: query,
        category: category,
        limit: AppConstants.pageSize,
        skip: currentState.nextSkip,
        cancelToken: cancelToken,
      );

      if (cancelToken.isCancelled ||
          !ref.mounted ||
          !identical(
            _activeCancelToken,
            cancelToken,
          )) {
        return;
      }

      if (query != ref.read(productSearchQueryProvider) ||
          category != ref.read(selectedCategoryProvider)) {
        return;
      }

      final existingIds = currentState.products
          .map((product) => product.id)
          .toSet();

      final newProducts = response.products
          .where(
            (product) => existingIds.add(product.id),
          )
          .toList();

      final updatedProducts = <ProductModel>[
        ...currentState.products,
        ...newProducts,
      ];

      final nextSkip =
          response.skip + response.products.length;

      state = AsyncData(
        currentState.copyWith(
          products: updatedProducts,
          total: response.total,
          nextSkip: nextSkip,
          hasMore: response.products.isNotEmpty &&
              nextSkip > currentState.nextSkip &&
              nextSkip < response.total,
          isLoadingMore: false,
          clearLoadMoreError: true,
        ),
      );
    } catch (error) {
      if (cancelToken.isCancelled ||
          !ref.mounted ||
          !identical(
            _activeCancelToken,
            cancelToken,
          )) {
        return;
      }

      if (query != ref.read(productSearchQueryProvider) ||
          category != ref.read(selectedCategoryProvider)) {
        return;
      }

      state = AsyncData(
        currentState.copyWith(
          isLoadingMore: false,
          loadMoreError: AppException.messageOf(error),
        ),
      );
    }
  }
}