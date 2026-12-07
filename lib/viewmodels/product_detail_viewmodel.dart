import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/product_model.dart';
import '../repositories/product_repository.dart';

final productDetailViewModelProvider =
    FutureProvider.autoDispose.family<ProductModel, int>(
  (ref, productId) async {
    final repository = ref.watch(
      productRepositoryProvider,
    );

    final cancelToken = CancelToken();

    ref.onDispose(() {
      if (!cancelToken.isCancelled) {
        cancelToken.cancel();
      }
    });

    return repository.getProductById(
      productId,
      cancelToken: cancelToken,
    );
  },
  retry: (retryCount, error) => null,
);