import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/category_model.dart';
import '../repositories/product_repository.dart';

final categoryViewModelProvider =
    FutureProvider<List<CategoryModel>>(
  (ref) async {
    final repository = ref.watch(
      productRepositoryProvider,
    );

    final cancelToken = CancelToken();

    ref.onDispose(() {
      if (!cancelToken.isCancelled) {
        cancelToken.cancel();
      }
    });

    return repository.getCategories(
      cancelToken: cancelToken,
    );
  },
  retry: (retryCount, error) => null,
);

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, String?>(
  SelectedCategoryNotifier.new,
);

class SelectedCategoryNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void selectCategory(String? category) {
    if (state == category) return;

    state = category;
  }

  void clearCategory() {
    state = null;
  }
}