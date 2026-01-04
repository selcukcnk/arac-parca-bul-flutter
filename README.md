# Parça Bul - Flutter

Basit bir "Parça Bul" uygulaması iskeleti.

Özellikler
- Platformlar: Android, iOS
- Firebase Email/Password kimlik doğrulama
- Firestore veri yönetimi (ürünler, siparişler)
- Ürün filtreleri: model, marka, parça
- Sepet ve sipariş verme (Kredi kartı / Kapıda ödeme)
- Durum yönetimi: Riverpod

Kurulum
1. Flutter SDK kurulu olduğundan emin olun.
2. Bu klasörü açın ve terminalde `flutter pub get` çalıştırın.
3. Firebase projesi oluşturun, Android için `google-services.json` ve iOS için `GoogleService-Info.plist` ekleyin.
4. Firebase Authentication'da Email/Password etkinleştirin.
5. Firestore koleksiyonlarını (`products`, `orders`, `users`) oluşturun veya örnek veriler ekleyin.
6. (Opsiyonel) Stripe veya başka ödeme sağlayıcısı için ek yapılandırma yapın.

Notlar
- Örnek ödeme akışı `lib/services/payment_service.dart` içinde stub olarak bulunur. Gerçek entegrasyon ve API anahtarlarını güvenli şekilde saklayın.

---

Geliştirme hedefleri
- UI iyileştirmeleri, hata yönetimi, testler, ve üretim yapılandırması eklenmelidir.