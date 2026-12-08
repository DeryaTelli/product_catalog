class AppStrings {
  AppStrings._();

  // General
  static const String appName = 'Mini Product Catalog';

  static const String products = 'Ürünler';
  static const String favorites = 'Favoriler';
  static const String productDetail = 'Ürün Detayı';

  static const String loading = 'Yükleniyor...';

  static const String errorTitle = 'Bir hata oluştu';
  static const String operationFailed = 'İşlem Başarısız';

  static const String retry = 'Tekrar dene';

  // Product list
  static const String discoverProducts = 'Beğendiğin ürünleri keşfet.';

  static const String searchHint = 'Ürün ara...';

  static const String clearSearch = 'Aramayı temizle';

  static const String productsLoading = 'Ürünler yükleniyor...';

  static const String productNotFound = 'Ürün bulunamadı';

  static const String emptyProductMessage =
      'Farklı bir arama veya kategori '
      'seçmeyi deneyin.';

  static const String clearFilters = 'Filtreleri temizle';

  static String productCount(int loaded, int total) {
    return '$loaded / $total ürün';
  }

  // Product detail
  static const String productDetailLoading = 'Ürün detayları yükleniyor...';

  static const String productDescription = 'Ürün Açıklaması';

  static const String noDescription = 'Bu ürün için açıklama bulunmuyor.';

  static const String outOfStock = 'Stokta yok';

  static String stockAvailable(int count) {
    return 'Stokta $count adet';
  }

  static String lowStock(int count) {
    return 'Son $count ürün';
  }

  // Favorites
  static const String addToFavorites = 'Favorilere ekle';

  static const String removeFromFavorites = 'Favorilerden çıkar';

  static const String favoriteAdded = 'Ürün favorilere eklendi.';

  static const String favoriteRemoved = 'Ürün favorilerden çıkarıldı.';

  static const String favoriteOperationError =
      'Favori işlemi gerçekleştirilemedi.';

  static const String favoritesLoading = 'Favoriler yükleniyor...';

  static const String favoritesLoadError =
      'Favoriler yüklenemedi. '
      'Lütfen tekrar deneyin.';

  static const String emptyFavoritesTitle = 'Henüz favori ürün yok';

  static const String emptyFavoritesMessage =
      'Beğendiğin ürünleri kalp ikonuna '
      'dokunarak favorilerine ekleyebilirsin.';

  static String favoriteCount(int count) {
    return '$count kayıtlı ürün';
  }

  // Categories
  static const String allCategories = 'Tümü';

  static const String categoriesLoadError = 'Kategoriler yüklenemedi.';

  static const String removeCategoryFilter = 'Filtreyi kaldır';

  static const String retryCategories = 'Kategorileri tekrar yükle';

  // Pagination
  static const String loadingMore = 'Daha fazla ürün yükleniyor...';

  static const String allProductsLoaded = 'Tüm ürünler gösteriliyor.';

  static const String loadMore = 'Daha fazla ürün göster';

  // Theme
  static const String theme = 'Tema';

  static const String systemTheme = 'Sistem teması';

  static const String lightTheme = 'Açık tema';

  static const String darkTheme = 'Koyu tema';

  static const String themeSaveError = 'Tema tercihi kaydedilemedi.';

  static const String themeLoadError = 'Tema tercihi okunamadı.';

  // Routing
  static const String pageNotFound = 'Aradığınız sayfa bulunamadı.';

  static const String invalidProductId = 'Geçersiz ürün numarası.';

  static const String backToProducts = 'Ürünlere dön';
  // Purchase
  static const String buyNow = 'Satın Al';

  static const String purchaseFailed = operationFailed;

  static const String purchaseUnavailable =
      'Satın alma özelliği henüz aktif değil. '
      'Bu özellik uygulamanın sonraki sürümlerinde '
      'kullanıma sunulacaktır.';

  static const String confirm = 'Tamam';

  static const String noProductDescription =
      'Bu ürün için açıklama bulunmuyor.';

  static String remainingStock(int stock) => 'Son $stock ürün';

  static String availableStock(int stock) => 'Stokta $stock adet';

  static String productDiscount(String percentage) => '$percentage indirim';
  // Favorite Result Dialog
  static const String favoriteRemovedTitle = 'Favorilerden Çıkarıldı';

  static const String favoriteRemovedDescription =
      'Ürün favoriler listenizden başarıyla çıkarıldı.';
}
