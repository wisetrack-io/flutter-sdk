☀︎ زبان ها: فارسی | [English (انگلیسی) 🇺🇸](https://github.com/wisetrack-io/flutter-sdk/blob/main/README.md)

# پلاگین فلاتر WiseTrack

پلاگین افزونه فلاتر **WiseTrack** یک راهکار چندسکویی برای شتاب‌دهی به رشد اپلیکیشن شما ارائه می‌دهد — ابزاری که به شما کمک می‌کند همزمان تعداد کاربران را افزایش دهید، درآمد را بیشتر کنید و هزینه‌ها را کاهش دهید.

## فهرست مطالب

- [ویژگی ها](#ویژگی-ها)
- [نیازمندی ها](#نیازمندی-ها)
- [نصب](#نصب)
- [بیلد اندروید برای مارکت‌ها (Google Play و بقیه)](#بیلد-اندروید-برای-مارکتها-google-play-و-بقیه)
- [راه اندازی اولیه](#راه-اندازی-اولیه)
- [استفاده پایه](#استفاده-پایه)
  - [فعال/غیرفعال کردن ردیابی](#فعالغیرفعال-کردن-ردیابی)
  - [درخواست مجوز شفافیت ردیابی برنامه (ATT) (iOS)](#درخواست-مجوز-شفافیت-ردیابی-برنامه-att-ios)
  - [شروع/توقف ردیابی](#شروعتوقف-ردیابی)
  - [تشخیص حذف نصب و تنظیم توکن‌ های اعلان پوش](#تشخیص-حذف-نصب-و-تنظیم-توکن‌-های-اعلان-پوش)
  - [تنظیم توکن‌ های اعلان پوش](#تنظیم-توکن-های-اعلان-پوش)
  - [مدیریت Deep Link](#مدیریت-deep-link)
  - [ثبت رویدادهای سفارشی](#ثبت-رویدادهای-سفارشی)
  - [تنظیم سطوح لاگ](#تنظیم-سطوح-لاگ)
  - [بازیابی شناسه های تبلیغاتی](#بازیابی-شناسه-های-تبلیغاتی)
- [استفاده پیشرفته](#استفاده-پیشرفته)
  - [سفارشی سازی رفتار SDK](#سفارشی-سازی-رفتار-sdk)
  - [اتصال به WebView](#اتصال-به-webview)
- [عیب‌یابی با ایجنت‌های کدنویسی هوش مصنوعی](#عیبیابی-با-ایجنتهای-کدنویسی-هوش-مصنوعی)
- [پروژه نمونه](#پروژه-نمونه)
- [تغییرات مهم](#تغییرات-مهم)
- [عیب یابی](#عیب-یابی)
- [مجوز](#مجوز)

## ویژگی‌ ها

- ردیابی چندپلتفرمی برای iOS، اندروید و وب
- پشتیبانی از ثبت رویدادهای سفارشی و درآمدی
- مدیریت توکن اعلان پوش (APNS و FCM)
- پشتیبانی از شفافیت ردیابی برنامه (ATT) برای iOS با رفتار قابل تنظیم
- مدیریت Deep Link و Deferred Deep Link
- سطوح لاگ قابل تنظیم
- بازیابی شناسه تبلیغاتی (IDFA برای iOS، Ad ID برای اندروید)
- پشتیبانی از پلتفرم وب با ادغام JavaScript interop
- کلاس‌های پیکربندی اختصاصی برای اندروید و iOS
- API یکپارچه در همه پلتفرم‌ها (موبایل و وب)

## نیازمندی ها

- فلاتر 3.22.0 یا بالاتر
- دارت 3.4.0 یا بالاتر
- برای بیلد iOS، از iOS 15.0 یا بالاتر، ابزارهای Swift 6 و فلاتر 3.44 یا بالاتر با Swift Package Manager فعال استفاده کنید. پلاگین `WiseTrackLib` را از طریق SwiftPM دریافت می‌کند. هنگام ارتقا، هر وابستگی مستقیم CocoaPods به `WiseTrackLib` را حذف کنید.
- پشتیبانی از Android embedding v2
- اندروید API 21 (لالی‌پاپ) یا بالاتر
- JDK 17 برای بیلد اندروید (Android Gradle Plugin 8 به بالا، از جمله built-in Kotlin در AGP 9)

## نصب

برای ادغام پلاگین فلاتر WiseTrack در پروژه فلاتر خود، مراحل زیر را دنبال کنید:

1. **افزودن وابستگی**:
   پلاگین `wisetrack` را به فایل `pubspec.yaml` خود اضافه کنید:

   ```yaml
   dependencies:
     wisetrack: ^3.2.1 # با آخرین نسخه جایگزین کنید
   ```

2. **نصب بسته**:
   دستور زیر را در دایرکتوری پروژه خود اجرا کنید:

   ```bash
   flutter pub get
   ```

3. **پیکربندی وب** (اگر وب را هدف قرار می‌دهید):
   به‌طور پیش‌فرض کاری لازم نیست. پلاگین نسخه‌ای از SDK جاوااسکریپت WiseTrack را که با آن
   ساخته شده (برای هر نسخه‌ی پلاگین ثابت است) از `cdn.jsdelivr.net` لود می‌کند و اگر لود نشد
   از `unpkg.com` استفاده می‌کند.

   - **میزبانی روی سرور خودتان یا CDN دلخواه**: اسکریپت را خودتان در `web/index.html` و قبل از
     `flutter_bootstrap.js` قرار دهید. اگر SDK از قبل در صفحه باشد، پلاگین از همان استفاده می‌کند و
     نسخه‌ی دیگری لود نمی‌کند:

     ```html
     <script src="js/wisetrack-sdk.bundle.min.js" data-wisetrack-sdk></script>
     <script src="flutter_bootstrap.js" async></script>
     ```

     از همان نسخه‌ای استفاده کنید که پلاگین با آن ساخته شده (`WisetrackPlugin.jsSdkVersion`، مثلاً
     `2.4.0`). اگر اسکریپت را با `async` یا `defer` لود می‌کنید، attribute
     `data-wisetrack-sdk` را نگه دارید تا پلاگین آن را پیدا کند.
   - **Content Security Policy**: در حالت پیش‌فرض این دامنه‌ها را به `script-src` اضافه کنید:
     `https://cdn.jsdelivr.net https://unpkg.com`.

4. **پیکربندی iOS**:
   برای پشتیبانی از شفافیت ردیابی برنامه (ATT) در iOS، کلید زیر را به فایل `ios/Runner/Info.plist` اضافه کنید:

   ```xml
   <key>NSUserTrackingUsageDescription</key>
   <string>ما از این داده‌ها برای ارائه تجربه کاربری بهتر و تبلیغات شخصی‌سازی‌شده استفاده می‌کنیم.</string>
   ```

5. **پیکربندی اندروید**:
   مقادیر قالب Flutter را نگه دارید (`compileSdk = flutter.compileSdkVersion`)؛ پلاگین با
   `compileSdk 36` و JVM target 17 کامپایل می‌شود و `minSdk` باید ۲۱ یا بیشتر باشد:

   ```gradle
   android {
       defaultConfig {
           minSdkVersion 21
       }
   }
   ```

   **مجوزهای اندروید**:
   برای فعال کردن SDK WiseTrack جهت دسترسی به اطلاعات دستگاه و ویژگی‌های شبکه در اندروید، مجوزهای زیر را به فایل `android/app/src/main/AndroidManifest.xml` اضافه کنید:

   ```xml
   <uses-permission android:name="android.permission.INTERNET" />
   <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
   ```

   خود پلاگین مجوزهای `INTERNET`، `ACCESS_NETWORK_STATE` و
   `com.google.android.gms.permission.AD_ID` و همچنین `<queries>` برای اپ‌های Facebook و Instagram
   را تعریف کرده است. اگر اپ شما نباید از شناسه‌ی تبلیغاتی استفاده کند (مثلاً اپ‌های کودکان در
   سیاست Families گوگل‌پلی)، مجوز را در manifest اپ خود حذف کنید:

   ```xml
   <uses-permission android:name="com.google.android.gms.permission.AD_ID"
       tools:node="remove" />
   ```

   در بیلدهای مارکت‌های غیر از Google Play (مانند کافه‌بازار یا مایکت) می‌توانید مجوزهای زیر را هم اضافه کنید. آن‌ها را فقط در manifest همان بیلدها (مثلاً `android/app/src/bazaar/AndroidManifest.xml`) بگذارید، نه در بیلد Google Play:

   ```xml
   <uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
   <uses-permission android:name="android.permission.READ_PHONE_STATE" />
   ```

   **وابستگی‌های خاص ویژگی‌ها (اندروید)**:
   SDK WiseTrack از ویژگی‌های اضافی اندروید پشتیبانی می‌کند که نیازمند وابستگی‌های خاصی هستند. فقط وابستگی‌های مربوط به ویژگی‌هایی که نیاز دارید را در فایل `android/app/build.gradle` اضافه کنید:

   - **شناسه تبلیغاتی گوگل (Ad ID)**: امکان بازیابی شناسه تبلیغاتی گوگل را از طریق `getAdId()` فراهم می‌کند.

     ```gradle
     implementation 'com.google.android.gms:play-services-ads-identifier:18.2.0'
     ```

   - **شناسه تبلیغاتی باز (OAID)**: امکان استفاده از OAID به‌عنوان جایگزینی برای Ad ID در دستگاه‌های بدون Google Play Services (مانند دستگاه‌های چینی) از طریق `WTInitialConfig` با `oaidEnabled: true`. فقط برای بیلدهای خارج از Google Play؛ `core-tools` لازم است (بخش [بیلد اندروید برای مارکت‌ها](#بیلد-اندروید-برای-مارکتها-google-play-و-بقیه)).

     ```gradle
     implementation 'io.wisetrack.sdk:oaid:2.0.0' // با آخرین نسخه جایگزین کنید
     ```

   - **شناسه تبلیغات هواوی**: امکان بازیابی Ad ID در دستگاه‌های هواوی را فراهم می‌کند.
     افزودن مخزن:

     ```gradle
     maven { url 'https://developer.huawei.com/repo/' }
     ```

     و این وابستگی:

     ```gradle
     implementation 'com.huawei.hms:ads-identifier:3.4.62.300'
     ```

   - **ردیابی ارجاع (Referrer Tracking)**: امکان ردیابی ارجاع برای Google Play و کافه‌بازار از طریق `WTInitialConfig` با `referrerEnabled: true`.

     ```gradle
     implementation 'io.wisetrack.sdk:referrer:2.1.0' // با آخرین نسخه جایگزین کنید
     implementation 'com.android.installreferrer:installreferrer:2.2' // ارجاع Google Play
     implementation 'com.github.cafebazaar:ReferrerSDK:1.1.1' // ارجاع کافه‌بازار (نیاز به maven { url 'https://jitpack.io' })
     ```

   - **شناسه نصب فایربیس (FID)**: امکان بازیابی شناسه نصب فایربیس برای شناسایی دستگاه را فراهم می‌کند.

     ```gradle
     implementation 'com.google.firebase:firebase-installations:17.2.0'
     ```

     برای استفاده از سرویس‌های فایربیس، برنامه خود را در کنسول فایربیس ثبت کنید:

     - نام بسته خود را اضافه کنید (مانند `com.example.app`).
     - فایل `google-services.json` را دانلود کرده و در `android/app/` قرار دهید.
     - فایل `android/build.gradle` را به‌روزرسانی کنید:
       ```gradle
       buildscript {
           dependencies {
               classpath 'com.google.gms:google-services:4.4.1' // یا آخرین نسخه
           }
       }
       ```
     - پلاگین Google Services را در `android/app/build.gradle` اعمال کنید:
       ```gradle
       apply plugin: 'com.google.gms.google-services'
       ```

   - **AppSet ID**: شناسایی اضافی دستگاه برای تحلیل‌ها را فراهم می‌کند. فقط برای بیلدهای خارج از Google Play؛ `core-tools` لازم است.
     ```gradle
     implementation 'com.google.android.gms:play-services-appset:16.1.0'
     ```

6. **بازسازی پروژه**:
   پروژه خود را اجرا کنید تا مطمئن شوید همه وابستگی‌ها به درستی ادغام شده‌اند:
   ```bash
   flutter run
   ```

## بیلد اندروید برای مارکت‌ها (Google Play و بقیه)

پلاگین در اندروید از `io.wisetrack.sdk:core` استفاده می‌کند که به‌تنهایی با سیاست‌های Google Play سازگار است.

بیلدهایی که **خارج از Google Play** منتشر می‌شوند (کافه‌بازار، مایکت و …) به `io.wisetrack.sdk:core-tools` هم نیاز دارند. در این بیلدها لازم است تا اطلاعات موردنیاز دستگاه به WiseTrack ارسال شود و قابلیت‌های مهم پنل کار کنند. **آن را به بیلد Google Play اضافه نکنید.** نسخه‌ی آن را ننویسید: Gradle آن را از نسخه‌ی `core` پلاگین می‌گیرد، پس با ارتقای پلاگین در `pubspec.yaml` هر دو ارتقا پیدا می‌کنند.

**فقط یک مارکت** — فایل `android/app/build.gradle`:

```gradle
dependencies {
    // فقط وقتی اپ در Google Play منتشر نمی‌شود
    implementation 'io.wisetrack.sdk:core-tools'
}
```

**چند مارکت با یک کد** (product flavor). `bazaarImplementation` یک وابستگی را فقط به flavor `bazaar` اضافه می‌کند؛ برای هر اسم flavor دیگری هم همین‌طور است:

```gradle
android {
    flavorDimensions = ["store"]
    productFlavors {
        play   { dimension = "store" }
        bazaar { dimension = "store" }
        myket  { dimension = "store" }
    }
}

dependencies {
    bazaarImplementation 'io.wisetrack.sdk:core-tools'
    myketImplementation 'io.wisetrack.sdk:core-tools'
}
```

با `flutter build apk --flavor play` (یا `bazaar` و `myket`) بیلد بگیرید و مارکت هر flavor را در Dart با `appFlavor` مشخص کنید:

```dart
import 'package:flutter/services.dart' show appFlavor;

final store = switch (appFlavor) {
  'play' => WTAndroidStore.playstore,
  'bazaar' => WTAndroidStore.cafebazaar,
  'myket' => WTAndroidStore.myket,
  _ => WTAndroidStore.other,
};
// WTInitialConfig(..., androidConfig: WTAndroidConfig(store: store))
```

اگر مارکت برابر `playstore` نباشد و `core-tools` در بیلد نباشد، SDK در لاگ هشدار می‌دهد. افزونه‌هایی که فقط برای بیلدهای خارج از Google Play هستند (`oaid`، `play-services-appset` و مجوزهای `READ_PHONE_STATE` و `ACCESS_WIFI_STATE`) را هم به همان flavorهای `core-tools` اضافه کنید.

**نکات Google Play:**

- پلاگین مجوز `com.google.android.gms.permission.AD_ID` را دارد. در Play Console به سؤال **Advertising ID** پاسخ «بله» بدهید و **Analytics** را انتخاب کنید (و اگر از WiseTrack برای attribution نصب استفاده می‌کنید، **Attribution** را هم).
- **Data safety:** آنچه SDK در بیلد Google Play می‌فرستد را اعلام کنید: شناسه‌های دستگاه (Advertising ID، شناسه‌ی نصب Firebase اگر از Firebase استفاده می‌کنید، و یک شناسه‌ی نصب مخصوص اپ)، توکن push اگر آن را به SDK بدهید، تعامل با اپ (رویدادها، صفحه‌ها، sessionها)، اطلاعات دستگاه و اپ (مدل، سیستم‌عامل، صفحه‌نمایش، زبان، نسخه‌ی اپ، و داده‌ی سنسورهای حرکتی یک بار هنگام نصب) و اطلاعات referrer نصب. ارسال داده رمزنگاری‌شده (HTTPS) است.
- **اپ‌های کودکان:** SDK از Advertising ID استفاده می‌کند که سیاست Families برای کودکان اجازه نمی‌دهد. از SDK در اپ‌های مخصوص کودکان استفاده نکنید. در اپ‌هایی با مخاطب ترکیبی، `startTrackerAutomatically: false` بگذارید و `startTracking()` را فقط برای کاربرانی که کودک نیستند صدا بزنید.
- **رضایت کاربر:** برای شروع ردیابی بعد از رضایت کاربر، `startTrackerAutomatically: false` بگذارید و بعد از موافقت کاربر `WiseTrack.instance.startTracking()` را صدا بزنید.

## راه اندازی اولیه

برای شروع استفاده از پلاگین فلاتر WiseTrack، آن را با یک شیء پیکربندی در نقطه ورودی برنامه خود (مانند `main.dart`) راه‌اندازی کنید.

### مثال

```dart
import 'package:flutter/foundation.dart'; // kIsWeb
import 'package:flutter/material.dart';
import 'package:wisetrack/wisetrack.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // راه‌اندازی WiseTrack
  final config = WTInitialConfig(
    appToken: 'your-app-token',
    clientSecret: 'your-client-secret', // الزامی برای احراز هویت
    webAppVersion: kIsWeb ? '1.0.0' : null, // برای پلتفرم وب الزامی است
    userEnvironment: WTUserEnvironment.production, // برای تست از .sandbox استفاده کنید
    androidConfig: WTAndroidConfig(
      store: WTAndroidStore.playstore,
      oaidEnabled: false,
    ),
    iOSConfig: WTIOSConfig(
      store: WTIOSStore.appstore,
      attWaitingInterval: 30,
      requestATTAutomatically: true,
    ),
    logLevel: WTLogLevel.warning,
  );

  await WiseTrack.instance.init(config);

  runApp(MyApp());
}
```

**توجه**: مقادیر `'your-app-token'` و `'your-client-secret'` را با اعتبارنامه‌های ارائه‌شده توسط داشبورد WiseTrack جایگزین کنید.

## استفاده پایه

در ادامه، وظایف رایجی که می‌توانید با پلاگین فلاتر WiseTrack انجام دهید آورده شده است.

### فعال/غیرفعال کردن ردیابی

ردیابی را در زمان اجرا فعال یا غیرفعال کنید:

```dart
await WiseTrack.instance.setEnabled(true); // فعال کردن sdk

await WiseTrack.instance.setEnabled(false); // غیرفعال کردن sdk

bool isTrackingEnabled = await WiseTrack.instance.isEnabled(); // بررسی فعال بودن sdk
print('sdk فعال است: $isTrackingEnabled');
```

### درخواست مجوز شفافیت ردیابی برنامه (ATT) (iOS)

برای iOS 14+، از کاربر برای ردیابی مجوز بخواهید:

```dart
bool isAuthorized = await WiseTrack.instance.iOSRequestForATT();
print('ردیابی مجاز است: $isAuthorized');
```

### شروع/توقف ردیابی

ردیابی را به صورت دستی کنترل کنید:

```dart
  await WiseTrack.instance.startTracking(); // شروع ردیابی
  await WiseTrack.instance.stopTracking(); // توقف ردیابی
```

### تشخیص حذف نصب و تنظیم توکن‌ های اعلان پوش

برای فعال‌سازی قابلیت تشخیص حذف اپلیکیشن (Uninstall Detection) در WiseTrack، باید پروژه‌ی خود را برای دریافت پوش نوتیفیکیشن‌ها با استفاده از **Firebase Cloud Messaging (FCM)** پیکربندی کنید.
**نکته:** برای مشاهده‌ی یک پیاده‌سازی عملی، می‌توانید به [پروژه‌ی نمونه](https://github.com/wisetrack-io/flutter-sdk/tree/main/example/lib/firebase_messaging_handler.dart) مراجعه کنید.

#### 1. پیکربندی Firebase Cloud Messaging (FCM)

طبق مستندات رسمی FlutterFire، FCM را در پروژه‌ی خود راه‌اندازی کنید:
👉 [راهنمای راه‌اندازی Firebase Cloud Messaging](https://firebase.flutter.dev/docs/messaging/overview)

اطمینان حاصل کنید که:

- اپلیکیشن شما در **Firebase Console** ثبت شده باشد.
- فایل‌های `google-services.json` (برای Android) یا `GoogleService-Info.plist` (برای iOS) به درستی اضافه شده باشند.
- وابستگی‌های لازم (`firebase_core` و `firebase_messaging`) به پروژه اضافه و مقداردهی اولیه شده باشند.

#### 2. مدیریت توکن‌های نوتیفیکیشن

بعد از پیکربندی FCM، باید توکن‌های **FCM** و **APNS** را دریافت کرده و به WiseTrack ارسال کنید:

```dart
  static _getToken() async {
    final token = await FirebaseMessaging.instance.getToken();
    if (token != null) {
      WiseTrack.instance.setFCMToken(token);
    }

    final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
    if (apnsToken != null) WiseTrack.instance.setAPNSToken(apnsToken);

    FirebaseMessaging.instance.onTokenRefresh.listen((token) {
      WiseTrack.instance.setFCMToken(token);
    });
  }
```

#### 3. مدیریت نوتیفیکیشن‌های دریافتی

در نهایت، داخل متدهای `FirebaseMessaging.onMessage` یا `FirebaseMessaging.onBackgroundMessage` باید از متد کمکی زیر استفاده کنید تا بررسی شود پیام مربوط به WiseTrack است یا خیر:

```dart
  // برای مدیریت نوتیفیکیشن وقتی اپ در حالت foreground است:
  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    if (await WiseTrack.instance.isWiseTrackNotification(message.data)) {
      // این نوتیفیکیشن به صورت داخلی توسط WiseTrack مدیریت می‌شود.
      return;
    }
    // در غیر این صورت نوتیفیکیشن‌های اختصاصی اپلیکیشن خودتان را مدیریت کنید.
  });

  // برای مدیریت نوتیفیکیشن وقتی اپ در حالت background یا بسته (terminated) است:
  @pragma('vm:entry-point')
  Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    if (await WiseTrack.instance.isWiseTrackNotification(message.data)) {
      // این نوتیفیکیشن به صورت داخلی توسط WiseTrack مدیریت می‌شود.
      return;
    }
    // در غیر این صورت نوتیفیکیشن‌های اختصاصی اپلیکیشن خودتان را مدیریت کنید.
  }
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
```

#### 4. فعال‌سازی Background Modes و Background Task Identifier برای اپ iOS

برای افزایش دقت و قابلیت اطمینان در تشخیص uninstall، اپلیکیشن شما باید از **Background Fetch** و **Background Processing** پشتیبانی کند.
می‌توانید این قابلیت‌ها را به دو روش فعال کنید:

- **استفاده از تب Capabilities در Xcode**:
  به **Target** پروژه خود (مثلاً Runner App) بروید → **Signing & Capabilities** → **Background Modes** و گزینه‌های زیر را فعال کنید:

  - _Background fetch_
  - _Background processing_

- **به صورت دستی از طریق `Info.plist`:**:
  کلیدهای زیر را به `Info.plist` اضافه کنید::

  ```xml
  <key>UIBackgroundModes</key>
  <array>
    <string>fetch</string>
    <string>processing</string>
  </array>
  ```

  همچنین شناسه تسک WiseTrack را به `ios/Runner/Info.plist` اضافه کنید:

  ```xml
  <key>BGTaskSchedulerPermittedIdentifiers</key>
  <array>
      <string>io.wisetrack.sdk.bgtask</string>
  </array>
  ```

### مدیریت Deep Link

SDK WiseTrack از مدیریت کامل Deep Link و Deferred Deep Link پشتیبانی می‌کند. این امکان به شما اجازه می‌دهد جذب کاربر از طریق Deep Link را ردیابی کرده و ناوبری مناسب را انجام دهید.

#### فعال‌سازی مدیریت Deep Link

مدیریت Deep Link به صورت پیش‌فرض فعال است. می‌توانید آن را در پیکربندی غیرفعال کنید:

```dart
final config = WTInitialConfig(
  appToken: 'your-app-token',
  clientSecret: 'your-client-secret',
  deeplinkEnabled: false, // غیرفعال کردن مدیریت Deep Link
);
```

#### دریافت Deep Link ها

```dart
// دریافت آخرین Deep Link دریافت‌شده
String? lastDeeplink = await WiseTrack.instance.getLastDeeplink();
print('آخرین Deep Link: ${lastDeeplink ?? "ندارد"}');

// دریافت Deferred Deep Link (برای کاربرانی که اپ را از طریق Deep Link نصب کرده‌اند)
String? deferredDeeplink = await WiseTrack.instance.getDeferredDeeplink();
print('Deferred Deep Link: ${deferredDeeplink ?? "ندارد"}');
```

#### گوش دادن به رویدادهای Deep Link

می‌توانید یک listener برای دریافت رویدادهای Deep Link در لحظه تنظیم کنید. فقط لینک‌های WiseTrack (با
پارامتر `wt_click_id`) و Deferred Deep Link ها به آن می‌رسند؛ بقیه‌ی لینک‌ها را با handler خودتان
مسیریابی کنید. در اندروید پلاگین لینک‌هایی را که اپ را باز می‌کنند یا وقتی اپ باز است می‌رسند هم
مدیریت می‌کند (از 3.1.0؛ تغییری در `MainActivity` لازم نیست):

```dart
WiseTrack.instance.onDeeplinkReceived((String url, bool isDeferred) {
  print('Deep Link دریافت شد: $url');
  print('آیا Deferred است: $isDeferred');

  // مدیریت ناوبری بر اساس Deep Link
  if (url.contains('/product/')) {
    // هدایت به صفحه محصول
  }
});
```

### ثبت رویدادهای سفارشی

رویدادهای سفارشی یا درآمدی را ثبت کنید:

```dart
// ثبت یک رویداد پیش‌فرض
await WiseTrack.instance.trackEvent(WTEvent.defaultEvent(
  name: 'custom_event',
  params: {
    'key-str': WTParam.string('value1'),
    'key-num': WTParam.number(1.1),
    'key-bool': WTParam.boolean(true),
  },
));

// ثبت یک رویداد درآمدی
await WiseTrack.instance.trackEvent(WTEvent.revenueEvent(
  name: 'purchase',
  currency: RevenueCurrency.USD,
  amount: 9.99,
  params: {
    'item': WTParam.string('premium_subscription'),
  },
));
```

**نکته:** نام رویداد و کلید پارامترها حداکثر ۵۰ کاراکتر و مقدار رشته‌ای پارامترها حداکثر ۱۰۰ کاراکتر است.

### تنظیم سطوح لاگ

میزان جزئیات لاگ‌های SDK را کنترل کنید:

```dart
await WiseTrack.instance.setLogLevel(WTLogLevel.warning); // گزینه‌ها: error، warning، info، debug
```

### بازیابی شناسه های تبلیغاتی

شناسه تبلیغاتی (IDFA) در iOS یا شناسه تبلیغاتی (Ad ID) در اندروید را بازیابی کنید:

```dart
String? idfa = await WiseTrack.instance.getIdfa(); // دریافت IDFA (iOS)
print('IDFA: ${idfa ?? "در دسترس نیست"}');

String? adId = await WiseTrack.instance.getAdId(); // دریافت Ad ID (اندروید)
print('Ad ID: ${adId ?? "در دسترس نیست"}');
```

**نکته**: در پلتفرم وب، بازیابی شناسه تبلیغاتی به دلیل محدودیت‌های حریم خصوصی مرورگر پشتیبانی نمی‌شود. این متدها در وب `null` برمی‌گردانند.

## استفاده پیشرفته

### سفارشی سازی رفتار SDK

شما می‌توانید رفتار SDK را از طریق پارامترهای `WTInitialConfig` سفارشی کنید:

**پارامترهای عمومی:**

- `appToken`: توکن یکتای برنامه شما (الزامی).
- `clientSecret`: کلید مخفی برای احراز هویت (الزامی).
- `userEnvironment`: محیط (`.production`, `.sandbox`).
- `trackingWaitingTime`: تاخیر قبل از شروع ردیابی (به ثانیه).
- `startTrackerAutomatically`: آیا ردیابی به صورت خودکار شروع شود.
- `customDeviceId`: یک شناسه دستگاه سفارشی.
- `defaultTracker`: یک ردیاب پیش‌فرض برای تخصیص رویداد.
- `logLevel`: تنظیم سطح لاگ اولیه.
- `deeplinkEnabled`: نشان‌دهنده فعال بودن مدیریت Deep Link (پیش‌فرض: `true`).

**پارامترهای خاص اندروید (WTAndroidConfig):**

- `store`: فروشگاه برنامه اندروید (`WTAndroidStore.playstore`، `.cafebazaar`، `.myket`، `.other` یا `.custom('name')`).
- `oaidEnabled`: نشان‌دهنده فعال بودن شناسه تبلیغاتی باز (OAID).

**پارامترهای خاص iOS (WTIOSConfig):**

- `store`: فروشگاه برنامه iOS (مانند `.appstore`, `.sibche`, `.other`, ..).
- `attWaitingInterval`: حداکثر زمان انتظار برای مجوز ATT (پیش‌فرض: ۳۰ ثانیه). برای غیرفعال کردن انتظار، `null` قرار دهید.
- `requestATTAutomatically`: آیا SDK به صورت خودکار ATT را درخواست کند (پیش‌فرض: `true`).

**پارامترهای خاص وب:**

- `webAppVersion`: نسخه برنامه برای وب (برای پلتفرم وب الزامی است).

**مثال با پیکربندی پیشرفته:**

```dart
final config = WTInitialConfig(
  appToken: 'your-app-token',
  clientSecret: 'your-client-secret',

  // خاص وب (هنگام هدف قرار دادن وب الزامی است)
  webAppVersion: kIsWeb ? '1.0.0' : null,

  userEnvironment: WTUserEnvironment.sandbox,

  // پیکربندی خاص اندروید
  androidConfig: WTAndroidConfig(
    store: WTAndroidStore.playstore,
    oaidEnabled: false,
  ),

  // پیکربندی خاص iOS
  iOSConfig: WTIOSConfig(
    store: WTIOSStore.appstore,
    attWaitingInterval: 30,
    requestATTAutomatically: true,
  ),

  trackingWaitingTime: 5,
  startTrackerAutomatically: true,
  customDeviceId: 'custom-device-123',
  defaultTracker: 'default-tracker',
  deeplinkEnabled: true,
  logLevel: WTLogLevel.debug,
);

await WiseTrack.instance.init(config);
```

### اتصال به WebView

قابلیت **اتصال به WebView** این امکان را فراهم می‌کند تا بین JavaScript درون یک WebView و اپلیکیشن Flutter شما، ارتباط مستقیم برقرار شود. این ارتباط از طریق سیستم `WiseTrackWebBridge` انجام می‌شود.
این ویژگی به‌خصوص زمانی کاربردی است که:

- رابط کاربری تحت وب یا اپ هیبریدی را درون اپلیکیشن Flutter خود نمایش می‌دهید
- نیاز دارید از داخل JavaScript به متدهای بومی (native) مثل `trackEvent`، `initialize`، `getIDFA` و ... دسترسی داشته باشید
- بخواهید پاسخ‌های ناهم‌زمان (asynchronous) را از Flutter/Dart به سمت JavaScript دریافت کنید

پکیج WiseTrack از دو پکیج WebView محبوب Flutter پشتیبانی می‌کند:

- [`webview_flutter`](https://pub.dev/packages/webview_flutter)
- [`flutter_inappwebview`](https://pub.dev/packages/flutter_inappwebview)

#### پیاده سازی با `webview_flutter`

1. ایجاد JSEvaluator:

```dart
class FlutterWebViewJSEvaluator implements WiseTrackJsEvaluator {
  final WebViewController controller;
  FlutterWebViewJSEvaluator(this.controller);

  @override
  void addJSChannelHandler(String name, JSMessageCallback messageCallback) {
    controller.addJavaScriptChannel(
      name,
      onMessageReceived: (message) => messageCallback(message.message),
    );
  }

  @override
  Future<void> evaluateJS(String script) {
    return controller.runJavaScript(script);
  }

  @override
  void removeJSChannelHandler(String name) {
    controller.removeJavaScriptChannel(name);
  }
}
```

2. ساخت و ثبت `WiseTrackWebBridge`:

```dart
final _controller = WebViewController()
  ..setJavaScriptMode(JavaScriptMode.unrestricted);

// راه‌اندازی WebBridge با evaluator مخصوص webview_flutter
final webBridge = WiseTrackWebBridge(
  evaluator: FlutterWebViewJSEvaluator(_controller),
);
webBridge.register();

_controller.loadRequest(...);
```

_نکته:_

حتماً قبل از بارگذاری هر محتوایی در WebView، متد register() را برای `WiseTrackWebBridge` فراخوانی کنید.

**امنیت:** هر صفحه‌ای که در WebView لود شود می‌تواند bridge را صدا بزند (خواندن IDFA/ADID، توقف
ردیابی، init دوباره با توکن دیگر). اگر WebView می‌تواند به صفحاتی خارج از کنترل شما برود، bridge را
به دامنه‌های خودتان محدود کنید:

```dart
final webBridge = WiseTrackWebBridge(
  evaluator: FlutterWebViewJSEvaluator(_controller),
  allowedHosts: {'shop.example.com', '*.example.com'},
  currentUrl: () async {
    final url = await _controller.currentUrl();
    return url == null ? null : Uri.tryParse(url);
  },
);
```

این بررسی بر اساس آدرس صفحه‌ی اصلی انجام می‌شود و پیام‌هایی را که از iframe داخل یک صفحه‌ی مجاز
می‌آیند تشخیص نمی‌دهد.

#### پیاده سازی با `flutter_inappwebview`

1. ایجاد JSEvaluator:

```dart
class InAppWebViewJSEvaluator implements WiseTrackJsEvaluator {
  final InAppWebViewController controller;
  InAppWebViewJSEvaluator(this.controller);

  @override
  void addJSChannelHandler(String name, JSMessageCallback messageCallback) {
    controller.addJavaScriptHandler(
      handlerName: name,
      callback: (messages) => messageCallback(messages.first),
    );
  }

  @override
  Future<void> evaluateJS(String script) {
    return controller.evaluateJavascript(source: script);
  }

  @override
  void removeJSChannelHandler(String name) {
    controller.removeJavaScriptHandler(handlerName: name);
  }
}
```

2. ساخت و ثبت `WiseTrackWebBridge`:

```dart
InAppWebView(
  ...
  onWebViewCreated: (controller) {
    // راه‌اندازی WebBridge با evaluator مخصوص inappwebview
    webBridge = WiseTrackWebBridge(
        evaluator: InAppWebViewJSEvaluator(controller));
    webBridge.register();
  },
  ....
)
```

#### فایل‌های کمکی (JavaScript)

چند فایل JavaScript به‌صورت آماده در اختیار شما قرار گرفته‌اند تا بتوانید صفحات HTML مورد استفاده در WebView را راحت‌تر بسازید و تست کنید. این فایل‌ها می‌توانند به‌عنوان مرجع یا پایه‌ی پیاده‌سازی صفحات درون‌برنامه‌ای مورد استفاده قرار بگیرند.

محل قرارگیری: [`assets`](./example/assets/html/)

- `wisetrack.js`: رابط اصلی برای فراخوانی متدهای پل ارتباطی (Bridge)
- `wt_config.js`: شامل ساختار `WTInitConfig` برای پیکربندی اولیه
- `wt_event.js`: تعریف ساختار `WTEvent` برای ثبت رویدادها
- `test.html`: صفحه‌ی آزمایشی برای تست دستی متدهای SDK (با رابط کاربری یا کنسول مرورگر)

## عیب‌یابی با ایجنت‌های کدنویسی هوش مصنوعی

وقتی یک ایجنت کدنویسی هوش مصنوعی (Claude Code، Codex، Cursor و ...) SDK را اضافه یا عیب‌یابی می‌کند،
`agentDiagnostics: true` را همراه با `userEnvironment: WTUserEnvironment.sandbox` تنظیم کنید:

```dart
final config = WTInitialConfig(
  appToken: 'your-app-token',
  clientSecret: 'your-client-secret',
  userEnvironment: WTUserEnvironment.sandbox,
  agentDiagnostics: true, // قبل از انتشار حذف کنید
);
```

SDK بومی هر پلتفرم برای هر مرحله یک خط `[WT-AGENT] {json}` چاپ می‌کند (init، پاسخ هر `/config` و
`/auth` با `error_code` و `error_details` سرور، درخواست‌های صف‌شده و رویدادهای ردشده)، مستقل از سطح
لاگ: اندروید در Logcat (تگ `WiseTrack-Agent`)، iOS در کنسول Flutter و وب در کنسول مرورگر. این خط‌ها
هیچ‌وقت client secret، توکن‌ها، شناسه‌های دستگاه یا مقدار پارامترها را ندارند. در Production فقط یک خط
`diagnostics_disabled` چاپ می‌شود.

## پروژه نمونه

یک پروژه نمونه که ادغام پلاگین فلاتر WiseTrack را نشان می‌دهد، در [مخزن گیت‌هاب](https://github.com/wisetrack-io/flutter-sdk/tree/main/example) در دسترس است. مخزن را کلون کرده و دستورالعمل‌های راه‌اندازی را دنبال کنید تا پلاگین را در عمل ببینید.

## تغییرات مهم

### نسخه 3.1.0

- iOS از `WiseTrackLib` 2.6.0 و وب از Web SDK 2.4.0 استفاده می‌کند. تغییری در کد لازم نیست.
- اندروید: لینک‌هایی که اپ را باز می‌کنند یا وقتی اپ باز است می‌رسند، بدون کد اضافه به WiseTrack می‌رسند.

### نسخه 3.0.0

- **اندروید: داده‌های حساس به `io.wisetrack.sdk:core-tools` منتقل شدند.** پلاگین حالا از `io.wisetrack.sdk:core:3.0.0` استفاده می‌کند که با Google Play سازگار است.
  - بیلدهای Google Play: کاری لازم نیست. اگر `io.wisetrack.sdk:oaid` را اضافه کرده بودید، آن را از بیلد Google Play حذف کنید.
  - بیلدهای مارکت‌های دیگر: `implementation 'io.wisetrack.sdk:core-tools'` (یا `<flavor>Implementation`) را به `android/app/build.gradle` اضافه کنید. بدون آن، این بیلدها کار می‌کنند، ولی اطلاعات کمتری از دستگاه می‌فرستند و بعضی قابلیت‌های پنل کار نمی‌کنند.
  - بدون `core-tools`، `setPackagesInfo()` و `oaidEnabled` در اندروید اثری ندارند. API دارت تغییری نکرده است.
  - بخش [بیلد اندروید برای مارکت‌ها](#بیلد-اندروید-برای-مارکتها-google-play-و-بقیه) را ببینید.
- iOS و وب: بدون تغییر.

### نسخه 2.3.0

- **تغییر ساختار پیکربندی**: پارامترهای خاص پلتفرم به کلاس‌های پیکربندی اختصاصی منتقل شده‌اند

  ```dart
  // قدیمی (نسخه 2.2.x و قبل از آن)
  final config = WTInitialConfig(
    appToken: 'your-app-token',
    androidStore: WTAndroidStore.playstore,
    iOSStore: WTIOSStore.appstore,
    oaidEnabled: false,
  );

  // جدید (نسخه 2.3.0+)
  final config = WTInitialConfig(
    appToken: 'your-app-token',
    clientSecret: 'your-client-secret', // اکنون الزامی است
    androidConfig: WTAndroidConfig(
      store: WTAndroidStore.playstore,
      oaidEnabled: false,
    ),
    iOSConfig: WTIOSConfig(
      store: WTIOSStore.appstore,
      attWaitingInterval: 30,
      requestATTAutomatically: true,
    ),
  );
  ```

- **پارامتر الزامی جدید**: `clientSecret` اکنون در `WTInitialConfig` الزامی است

- **پیکربندی جدید ATT برای iOS**: رفتار App Tracking Transparency در iOS اکنون از طریق `WTIOSConfig` قابل تنظیم است:
  - `attWaitingInterval`: حداکثر زمان انتظار برای مجوز ATT (پیش‌فرض: ۳۰ ثانیه)
  - `requestATTAutomatically`: آیا SDK به صورت خودکار ATT را درخواست کند (پیش‌فرض: true)

### نسخه 2.2.0

- **تغییر نام متد**: `enableTestMode()` به `clearAndStop()` تغییر نام یافته است

  ```dart
  // قدیمی (نسخه 2.1.x و قبل از آن)
  await WiseTrack.instance.enableTestMode();

  // جدید (نسخه 2.2.0+)
  await WiseTrack.instance.clearAndStop();
  ```

- **تغییر محیط پیش‌فرض**: محیط پیش‌فرض `userEnvironment` از `WTUserEnvironment.sandbox` به `WTUserEnvironment.production` تغییر یافته است

  ```dart
  // اگر به sandbox نیاز دارید، صراحتاً تنظیم کنید
  final config = WTInitialConfig(
    appToken: 'your-app-token',
    clientSecret: 'your-client-secret',
    userEnvironment: WTUserEnvironment.sandbox, // صراحتاً sandbox را تنظیم کنید
  );
  ```

- **نیاز پلتفرم وب**: پارامتر `webAppVersion` اکنون هنگام هدف قرار دادن پلتفرم وب الزامی است
  ```dart
  // webAppVersion را برای build های وب اضافه کنید
  final config = WTInitialConfig(
    appToken: 'your-app-token',
    clientSecret: 'your-client-secret',
    webAppVersion: kIsWeb ? '1.0.0' : null, // برای وب الزامی است
  );
  ```

## عیب یابی

- **SDK راه‌اندازی نمی‌شود**: اطمینان حاصل کنید که `appToken` صحیح است و شبکه در دسترس است.
- **ردیابی کار نمی‌کند**: بررسی کنید که `setEnabled(true)` فراخوانی شده و مجوز ATT اعطا شده است (iOS).
- **لاگ‌ها نمایش داده نمی‌شوند**: سطح لاگ را به `WTLogLevel.debug` تنظیم کنید و مطمئن شوید که یک شنونده لاگ تنظیم شده است:
  ```dart
  WiseTrack.instance.listenOnLogs((message) => print('لاگ SDK: $message'));
  ```
- **IDFA/Ad ID در دسترس نیست**: اطمینان حاصل کنید که مجوز ATT اعطا شده است (iOS) یا Google Play Services گنجانده شده است (اندروید).
- **راه‌اندازی وب ناموفق است**: اطمینان حاصل کنید که `webAppVersion` در `WTInitialConfig` ارائه شده است
- **رویدادهای وب ردیابی نمی‌شوند**: کنسول مرورگر را برای خطاهای JavaScript بررسی کنید و لاگ‌گیری خاص وب را فعال کنید
- **اعلان‌های پوش ردیابی نمی‌شوند**: بررسی کنید که توکن‌های APNS/FCM معتبر تنظیم شده‌اند.

برای کمک بیشتر، با پشتیبانی در [support@wisetrack.io](mailto:support@wisetrack.io) تماس بگیرید.

## مجوز

پلاگین فلاتر WiseTrack تحت توافق‌نامه مجوز SDK WiseTrack منتشر شده است. برای جزئیات، فایل [LICENSE](LICENSE) را ببینید.
