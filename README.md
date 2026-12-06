# SQL Server Academy

[![Flutter CI](https://github.com/KULLANICI_ADIN/REPO_ADIN/actions/workflows/ci.yml/badge.svg)](https://github.com/halukbakircii-creator/sqlacademy/actions)

Android için, W3Schools mantığında hazırlanmış **SQL Server eğitim uygulaması**. Konu anlatımı, uygulamalı SQL editörü, quiz ve ilerleme takibi tek uygulamada.

## Ekran görüntüleri

| Dersler | Try it | Quiz | İlerleme |
|---|---|---|---|


## Özellikler

- **32 ders, 7 bölüm:** Giriş, Temeller, Veri Değiştirme, Birleştirme, Gruplama ve Fonksiyonlar, Tablo Yönetimi, İleri Seviye
- **Try it editörü:** Örnek sorguyu düzenle, çalıştır, sonucu tablo olarak gör
- **Otomatik veritabanı oluşturucu:** Sayısal ve metinsel alan adedini (ve satır sayısını) gir; uygulama içinde örnek veriler olan tabloyu otomatik kurar, Try it'te hemen sorgulayabilirsin (alt menü: *Veritabanı*)
- **7 quiz, 38 soru:** Anında geri bildirim ve açıklama
- **İlerleme takibi:** Ders tamamlama, en iyi quiz skoru, bölüm bazlı ilerleme
- **Ayarlar:** Açık / koyu / sistem teması, ilerlemeyi sıfırlama
- **İnternetsiz çalışır:** Tüm içerik uygulamanın içinde, veri toplanmaz

> **Önemli not:** Try it editörü gerçek SQL Server'a değil, telefondaki SQLite'a bağlanır. `TOP`, `GETDATE()`, `ISNULL`, `LEN`, `IDENTITY` ve `GO` gibi yaygın T-SQL ifadeleri çevrilir. Stored Procedure, Function, Trigger ve Transaction konuları editörde çalıştırılmaz; anlatım ve quiz ile işlenir.

## Teknoloji

Flutter · Dart · Material 3 · Riverpod · sqflite · shared_preferences

## Mimari

Proje **feature-first Clean Architecture** ile yazıldı. Her özellik kendi içinde üç katmana ayrılır ve bağımlılıklar tek yöne akar:

```mermaid
flowchart LR
    P["presentation<br/>Sayfalar + Riverpod"] --> D["domain<br/>Entity, UseCase, Repository arayüzü"]
    DA["data<br/>DataSource, Model, Repository impl."] --> D
```

- `domain`: Flutter'a bağımlı değildir; iş kuralları burada
- `data`: JSON, SharedPreferences ve SQLite ile konuşur
- `presentation`: Ekranlar ve durum yönetimi

```
lib/
├── core/            # tema
├── shared/          # ortak widget'lar
└── features/
    ├── lessons/     # ders listesi ve detay
    ├── tryit/       # SQL editörü + T-SQL çevirici + otomatik veritabanı oluşturucu
    ├── quiz/        # quizler ve skor hesaplama
    ├── progress/    # ilerleme kaydı
    ├── settings/    # tema ve sıfırlama
    └── home/        # alt menü iskeleti
```

Ders ve quiz içerikleri koddan ayrıdır: `assets/lessons/tr/` ve `assets/quizzes/tr/` altındaki JSON dosyalarıdır. **Yeni ders eklemek için kod yazmak gerekmez.**

## Kurulum

```bash
git clone https://github.comhalukbakircii-creator/sqlacademy.git
cd REPO_ADIN
flutter pub get
flutter run
```

## Test

```bash
flutter analyze
flutter test
```

Testler; T-SQL çeviricisini, veritabanı oluşturucuyu, quiz skor hesabını, ilerleme ve ayar kayıtlarını ve ders/quiz JSON içeriğinin tutarlılığını kapsar. Her push ve pull request'te GitHub Actions bunları otomatik çalıştırır.

## Yayın

İmzalı release (AAB) hazırlama ve Google Play adımları için [docs/RELEASE.md](docs/RELEASE.md) dosyasına bak.

## Gizlilik

Uygulama kişisel veri toplamaz. Ayrıntılar: [docs/PRIVACY_POLICY.md](docs/PRIVACY_POLICY.md)

## Lisans

[MIT](LICENSE)
