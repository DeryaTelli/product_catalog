# Mini Product Catalog

Flutter ile geliştirdiğim bir ürün katalog uygulaması. Ürün listeleme, arama, kategoriye göre filtreleme, sayfalama, ürün detaylarını görüntüleme ve favorilere ekleme/çıkarma özellikleri bulunuyor.

Ayrıca açık ve koyu tema desteği var. Favoriler ve tema tercihi cihazda saklanıyor.

## Projeyi Çalıştırma

Bilgisayarınızda Flutter SDK kurulu olmalı. Repoyu klonladıktan sonra proje klasöründe aşağıdaki komutları çalıştırabilirsiniz:

```bash
flutter pub get
flutter run
```

## Kullanılan Paketler

- **flutter_riverpod:** Ürünlerin, favorilerin ve tema durumunun yönetimi için kullandım.
- **go_router:** Sayfalar arası geçişleri yönetmek için kullandım.
- **dio:** API istekleri ve gerektiğinde istekleri iptal etmek için kullandım.
- **google_fonts:** Yazı tiplerini düzenlemek için kullandım.
- **lottie:** Dialog içerisindeki animasyonlar için kullandım.
- **material_ui:** Material arayüz bileşenlerini kullanmak için tercih ettim.

## Klasör Yapısı

Projede MVVM mimarisini kullandım. Kodların daha düzenli ve yönetilebilir olması için klasörleri sorumluluklarına göre ayırdım.

```text
lib/
├── core/
├── models/
├── services/
├── repositories/
├── viewmodels/
├── views/
├── widgets/
└── main.dart
```

- **core:** Tema, renkler, sabitler, route ve yardımcı metotlar.
- **models:** Veri modelleri.
- **services:** API ve yerel depolama servisleri.
- **repositories:** Veri alma ve kaydetme işlemleri.
- **viewmodels:** State yönetimi ve iş mantığı.
- **views:** Uygulama ekranları ve kullanıcı etkileşimleri.
- **widgets:** Tekrar kullanılabilir arayüz bileşenleri.
- **assets:** Animasyon dosyaları ve diğer kaynaklar.

## Yapay Zeka Kullanımı

Yapay zekadan özellikle tekrar eden kodları azaltmak, ortak widget'lar oluşturmak ve karşılaştığım hataları çözmek için destek aldım. MVVM yapısına uygun kod düzenlemelerinde ve README dosyasını hazırlarken de yararlandım.

