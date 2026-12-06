# Hoca Sunumu Notları (5-7 dakika)

## 1. Proje nedir? (30 sn)
W3Schools mantığında, Android için SQL Server eğitim uygulaması: ders + uygulamalı editör + quiz + ilerleme.

## 2. Canlı demo (2 dk)
1. Dersler: bölüme gir, bir ders aç, **Dersi tamamla**'ya bas.
2. **Try it:** `SELECT TOP 5 * FROM Customers;` çalıştır, sonra bir `JOIN` örneği.
3. Hatalı sorgu veya Stored Procedure dene: anlaşılır uyarı verdiğini göster.
4. Quiz çöz, açıklamayı göster. İlerleme sekmesinde skorun güncellendiğini göster.
5. Ayarlar: koyu tema.

## 3. Mimari (2 dk)
- **Clean Architecture (feature-first):** presentation → domain ← data.
- **Neden?** İş kuralları Flutter'dan bağımsız, test edilebilir, bir katmanı değiştirmek diğerlerini bozmaz.
- **İçerik koddan ayrı:** Ders ve quizler JSON; yeni ders eklemek için kod gerekmez.
- **Riverpod** ile durum yönetimi.

## 4. Zor karar: SQL Server telefonda çalışmaz (1 dk)
- Çözüm: telefondaki SQLite + küçük bir **T-SQL → SQLite çevirici** (`TOP`, `GETDATE`, `ISNULL`, `IDENTITY`, `GO`).
- Desteklenmeyen konuları (Stored Procedure, Trigger, Transaction) sessizce hata vermek yerine **açıkça belirtiyoruz**.
- Bu sınırı README'de ve uygulama içinde yazdık: dürüst ve olgun bir tasarım kararı.

## 5. Kalite (1 dk)
- `flutter analyze` ile sıkı lint kuralları
- Unit testler: çevirici, skor hesabı, ilerleme/ayar kaydı, **içerik bütünlüğü testi**
- GitHub Actions ile her push'ta otomatik analiz ve test
- Gizlilik: veri toplamıyor, internet gerektirmiyor

## Olası sorular
- **Neden Flutter?** Tek kod tabanı, VS Code desteği, hızlı geliştirme. İleride iOS'a taşınabilir.
- **Neden Riverpod?** Test edilebilir, derleme zamanı güvenli, `BuildContext`'ten bağımsız.
- **Gerçek SQL Server'a bağlanmak?** Mobil istemciden doğrudan veritabanı bağlantısı güvenlik açısından doğru değil; bunun için bir API katmanı gerekir. Projenin kapsamı dışında bıraktık.
- **Sonraki adım?** Daha çok ders/quiz, İngilizce dil desteği, sorgu geçmişi.
