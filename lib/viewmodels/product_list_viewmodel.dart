import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/app_exception.dart';
import '../core/utils/debouncer.dart';
import '../models/product_response_model.dart';
import '../repositories/product_repository.dart';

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
        ProductResponseModel>(
  ProductListViewModel.new,
  retry: (retryCount, error) => null,
);

class ProductListViewModel
    extends AsyncNotifier<ProductResponseModel> {
  @override
  Future<ProductResponseModel> build() async {
    final repository = ref.watch(
      productRepositoryProvider,
    );

    final query = ref.watch(
      productSearchQueryProvider,
    );

    final cancelToken = CancelToken();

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

    if (query.isEmpty) {
      return repository.getProducts(
        limit: AppConstants.pageSize,
        skip: 0,
        cancelToken: cancelToken,
      );
    }

    debouncer.run(() {
      if (!debounceCompleter.isCompleted) {
        debounceCompleter.complete();
      }
    });

    await debounceCompleter.future;

    if (cancelToken.isCancelled) {
      throw const AppException(
        'Arama isteği iptal edildi.',
      );
    }

    return repository.searchProducts(
      query: query,
      cancelToken: cancelToken,
    );
  }

  void search(String query) {
    ref
        .read(productSearchQueryProvider.notifier)
        .updateQuery(query);
  }

  Future<void> refreshProducts() async {
    ref.invalidateSelf();

    try {
      await future;
    } catch (_) {
      // Hata Riverpod'un AsyncError state'inde
      // ekran tarafından gösterilir.
    }
  }
}