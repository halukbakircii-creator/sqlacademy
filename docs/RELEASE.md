# Yayın Rehberi (Android)

Bu rehber, uygulamayı imzalı olarak derlemek ve Google Play'e hazırlamak içindir.

## 0. Hocana göstermek için hızlı yol (Play'i beklemeden)

Play yayını haftalar sürebilir. Sunum için imzasız bir APK yeterlidir:

```bash
flutter build apk --release
```

Çıktı: `build/app/outputs/flutter-apk/app-release.apk`. Telefona kopyalayıp kurabilir veya GitHub'da **Releases** bölümüne yükleyebilirsin.

## 1. Uygulama adını düzelt

`android/app/src/main/AndroidManifest.xml` dosyasında şu satırı bul:

```xml
android:label="sqlacademy"
```

Şuna çevir:

```xml
android:label="SQL Server Academy"
```

## 2. İkon ve açılış ekranı

```bash
flutter pub add --dev flutter_launcher_icons flutter_native_splash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

Ayar dosyaları proje kökündeki `flutter_launcher_icons.yaml` ve `flutter_native_splash.yaml` dosyalarıdır.

## 3. İmza anahtarı (keystore) oluştur

PowerShell'de:

```powershell
keytool -genkey -v -keystore $env:USERPROFILE\upload-keystore.jks -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

`keytool` tanınmıyorsa `flutter doctor -v` çıktısındaki Java yolunun `bin` klasöründen çalıştır.

**ÖNEMLİ:**
- `.jks` dosyasını ve şifreleri **kaybetme**, yedekle.
- **Asla GitHub'a yükleme.** Flutter'ın `android/.gitignore` dosyası `key.properties` ve `*.jks` dosyalarını zaten dışarıda bırakır; yine de `git status` ile kontrol et.

## 4. `android/key.properties` dosyasını oluştur

```properties
storePassword=<keystore şifren>
keyPassword=<anahtar şifren>
keyAlias=upload
storeFile=C:/Users/hp/upload-keystore.jks
```

(Yol için `/` kullan.)

## 5. Gradle'ı imzalamaya hazırla

`android/app/build.gradle.kts` dosyasında (Kotlin DSL):

**a)** Dosyanın en üstüne, `plugins { ... }` bloğundan önce:

```kotlin
import java.util.Properties
import java.io.FileInputStream
```

**b)** `plugins { ... }` bloğundan sonra, `android { ... }` bloğundan önce:

```kotlin
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}
```

**c)** `android { ... }` bloğunun içinde `signingConfigs` ekle ve `buildTypes` içindeki `release` bloğunu güncelle:

```kotlin
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
```

Proje eski şablonla oluştuysa dosya `build.gradle` (Groovy) olabilir; sözdizimi farklıdır. Dosyayı yapıştırırsan uyarlayabilirim.

## 6. Release paketini derle

```bash
flutter build appbundle
```

Çıktı: `build/app/outputs/bundle/release/app-release.aab`

## 7. Google Play Console

1. Geliştirici hesabı aç (tek seferlik kayıt ücreti vardır; güncel tutarı kayıt sayfasında gör).
2. Yeni uygulama oluştur. Uygulama kimliği: `com.halukbakirci.sqlacademy` (**yayından sonra değiştirilemez**).
3. Mağaza girişi için hazırla:
   - Uygulama adı, kısa ve uzun açıklama
   - 512x512 uygulama ikonu
   - 1024x500 öne çıkan görsel
   - En az 2 telefon ekran görüntüsü
   - Gizlilik politikası bağlantısı (`docs/PRIVACY_POLICY.md` dosyasını GitHub'da veya GitHub Pages'te yayımlayıp URL'sini ver)
4. **Data safety** formu: Uygulama veri toplamıyor.
5. İçerik derecelendirme anketi ve hedef kitle bölümlerini doldur.
6. `.aab` dosyasını yükle.

## 8. Yeni kişisel hesaplarda test şartı

2023-11-13 sonrası açılan **kişisel** geliştirici hesaplarında, production'a başvurmadan önce **closed test** çalıştırmak gerekir: en az 12 tester, kesintisiz en az 14 gün. Bu süre için sunum tarihini ona göre planla.

Kolay yol: arkadaşlarını closed test'e davet et, uygulamayı yüklemelerini ve açmalarını iste.

Kaynak: https://support.google.com/googleplay/android-developer/answer/14151465
