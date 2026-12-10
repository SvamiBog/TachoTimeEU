// Настройки платформ в исходниках: манифест, иконка и сплэш Android,
// Info.plist iOS. Итоговый манифест с плагинами проверяет CI после сборки
// APK (tool/check_android_manifest.dart). План тестов: CI-06, CI-07, CI-11
// в docs/testing.md.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:tachogo/background/tracking_platform.dart';
import 'package:tachogo/notifications/notification_platform.dart';

import '../../tool/check_android_manifest.dart';
import '../../tool/ios_strings.dart';

void main() {
  group('Android: манифест', () {
    final source = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();

    test('в исходном манифесте всё в порядке', () {
      expect(manifestProblems(source), isEmpty);
    });

    test('проверка ловит фоновую геолокацию, запрос про батарею, '
        'USE_EXACT_ALARM, рекламный ID и ограниченные Play разрешения', () {
      for (final permission in [
        'android.permission.ACCESS_BACKGROUND_LOCATION',
        'android.permission.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS',
        'android.permission.USE_EXACT_ALARM',
        'com.google.android.gms.permission.AD_ID',
        'android.permission.READ_MEDIA_IMAGES',
        'android.permission.READ_MEDIA_VIDEO',
        'android.permission.MANAGE_EXTERNAL_STORAGE',
        'android.permission.QUERY_ALL_PACKAGES',
        'android.permission.READ_CONTACTS',
        'android.permission.READ_SMS',
        'android.permission.READ_CALL_LOG',
      ]) {
        final bad = source.replaceFirst(
          '<application',
          '<uses-permission android:name="$permission" />\n<application',
        );
        expect(manifestProblems(bad), [contains(permission)]);
      }
    });

    test('BG-10: проверка ловит приложение без TachoGoApplication', () {
      final bad = source.replaceFirst(
        'android:name=".TachoGoApplication"',
        r'android:name="${applicationName}"',
      );
      expect(manifestProblems(bad), [contains('TachoGoApplication')]);
    });

    test('проверка ловит сервис без типа location', () {
      final bad = source.replaceFirst(
        'android:foregroundServiceType="location"',
        'android:foregroundServiceType="dataSync"',
      );
      expect(manifestProblems(bad), [contains('location')]);
    });

    test('NTF: уведомления по расписанию — разрешения и ресиверы', () {
      for (final permission in [
        'RECEIVE_BOOT_COMPLETED',
        'SCHEDULE_EXACT_ALARM',
      ]) {
        final bad = source.replaceFirst(
          '<uses-permission android:name="android.permission.$permission" />',
          '',
        );
        expect(manifestProblems(bad), [contains(permission)]);
      }
      for (final receiver in [
        'ScheduledNotificationReceiver',
        'ScheduledNotificationBootReceiver',
      ]) {
        final bad = source.replaceFirst(
          'flutterlocalnotifications.$receiver"',
          'flutterlocalnotifications.Other"',
        );
        expect(manifestProblems(bad), [contains(receiver)]);
      }
      final noBoot = source.replaceFirst(
        '<action android:name="android.intent.action.BOOT_COMPLETED" />',
        '',
      );
      expect(manifestProblems(noBoot), [contains('перезагрузки')]);
    });

    test('BAN-12: проверка ловит манифест без доступа в интернет', () {
      final bad = source.replaceFirst(
        '<uses-permission android:name="android.permission.INTERNET" />',
        '',
      );
      expect(manifestProblems(bad), [contains('INTERNET')]);
    });

    test('проверка ловит автозапуск PostHog', () {
      final bad = source.replaceFirst(
        RegExp('(com.posthog.posthog.AUTO_INIT"[^>]*)android:value="false"'),
        'com.posthog.posthog.AUTO_INIT" android:value="true"',
      );
      expect(manifestProblems(bad), [contains('AUTO_INIT')]);
    });

    test('BT-08: Bluetooth — поиск без геолокации, Bluetooth необязателен', () {
      final withLocation = source.replaceFirst(
        'android:usesPermissionFlags="neverForLocation"',
        '',
      );
      expect(manifestProblems(withLocation), [contains('neverForLocation')]);
      final required = source.replaceFirst(
        '<uses-feature android:name="android.hardware.bluetooth_le" '
            'android:required="false" />',
        '<uses-feature android:name="android.hardware.bluetooth_le" />',
      );
      expect(manifestProblems(required), [contains('bluetooth_le')]);
      final implied = source.replaceAll(
        RegExp('<uses-feature android:name="android.hardware.bluetooth[^>]*>'),
        '',
      );
      expect(manifestProblems(implied), [contains('Bluetooth обязателен')]);
    });

    test('CI-11: проверка ловит уведомления без белого значка', () {
      final bad = source.replaceFirst(
        'android:resource="$notificationIconResource"',
        'android:resource="@mipmap/ic_launcher"',
      );
      expect(manifestProblems(bad), [contains(notificationIconMetaData)]);
    });
  });

  group('BETA-03: тестовая APK из CI — рядом с версией из Google Play', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    final ci = File('../.github/workflows/ci.yml').readAsStringSync();
    const sideBySide = 'TACHOGO_SIDE_BY_SIDE';

    test('свой пакет и имя — только у debug с переменной, у релиза — '
        'eu.tachogo.app', () {
      expect(gradle, contains('applicationId = "eu.tachogo.app"'));
      final debug = RegExp(r'\n        debug \{[\s\S]*?\n        \}')
          .firstMatch(gradle)?[0];
      expect(debug, contains('System.getenv("$sideBySide") == "true"'));
      expect(debug, contains('applicationIdSuffix = ".dev"'));
      expect(
        debug,
        contains('manifestPlaceholders["appLabel"] = "TachoGo Dev"'),
      );
      expect('applicationIdSuffix'.allMatches(gradle), hasLength(1));
      expect(
        gradle,
        contains('manifestPlaceholders["appLabel"] = "TachoGo"\n'),
      );
      expect(
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
        contains(r'android:label="${appLabel}"'),
      );
    });

    test('в CI переменная — только у шага тестовой APK', () {
      final step = RegExp(
        r'\n      - name: Debug APK \(dev\)\n[\s\S]*?(?=\n      [-#])',
      ).firstMatch(ci)?[0];
      expect(step, contains("$sideBySide: 'true'"));
      expect('$sideBySide:'.allMatches(ci), hasLength(1));
    });
  });

  group('CI-11: иконка, значок уведомлений и сплэш Android', () {
    const res = 'android/app/src/main/res';
    String read(String path) => File('$res/$path').readAsStringSync();

    test('иконка — адаптивная: знак на цвете бренда и монохромный слой '
        'для тематических значков Android 13+', () {
      final icon = read('mipmap-anydpi-v26/ic_launcher.xml');
      for (final layer in [
        '<background android:drawable="@color/brand_navy" />',
        '<foreground android:drawable="@drawable/ic_launcher_foreground" />',
        '<monochrome android:drawable="@drawable/ic_launcher_monochrome" />',
      ]) {
        expect(icon, contains(layer));
      }
      for (final drawable in [
        'ic_launcher_foreground',
        'ic_launcher_monochrome',
      ]) {
        expect(File('$res/drawable/$drawable.xml').existsSync(), isTrue);
      }
      expect(
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
        contains('android:icon="@mipmap/ic_launcher"'),
      );
    });

    test('PNG для Android 7 — в каждой плотности своего размера', () {
      const sizes = {
        'mdpi': 48,
        'hdpi': 72,
        'xhdpi': 96,
        'xxhdpi': 144,
        'xxxhdpi': 192,
      };
      for (final MapEntry(key: density, value: size) in sizes.entries) {
        final png = File('$res/mipmap-$density/ic_launcher.png')
            .readAsBytesSync();
        // Ширина и высота — в заголовке IHDR, с 16-го байта
        final header = ByteData.sublistView(png, 16, 24);
        expect(
          (header.getUint32(0), header.getUint32(4)),
          (size, size),
          reason: density,
        );
      }
    });

    test('значок уведомлений — белый знак, один у уведомлений о лимитах '
        'и сервиса', () {
      expect(NotificationPlatform.smallIcon, notificationIconResource);
      expect(
        TrackingPlatform.notificationIcon.metaDataName,
        notificationIconMetaData,
      );
      final icon = read('drawable/ic_stat_tachogo.xml');
      final colors = {
        for (final m in RegExp(
          'android:(?:fill|stroke)Color="([^"]+)"',
        ).allMatches(icon))
          m[1],
      };
      expect(colors, {'#FFFFFF'});
    });

    test('сплэш — знак на цвете иконки до Android 12 и с 12, в светлой и '
        'тёмной теме', () {
      final launch = read('drawable/launch_background.xml');
      expect(launch, contains('@color/brand_navy'));
      expect(launch, contains('@drawable/ic_launcher_foreground'));
      // При minSdk 24 drawable-v21 перекрыл бы общий файл на всех версиях
      expect(
        File('$res/drawable-v21/launch_background.xml').existsSync(),
        isFalse,
      );
      final v31 = read('values-v31/styles.xml');
      for (final (name, value) in [
        ('windowSplashScreenBackground', '@color/brand_navy'),
        ('windowSplashScreenAnimatedIcon', '@drawable/ic_launcher_foreground'),
      ]) {
        expect(v31, contains('<item name="android:$name">$value</item>'));
      }
      // Тема ночи выбирается раньше версии: LaunchTheme в values-night
      // увёл бы тёмную тему Android 12+ от сплэша из values-v31
      expect(
        read('values-night/styles.xml'),
        isNot(contains('name="LaunchTheme"')),
      );
    });
  });

  group('iOS: Info.plist и версия системы', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();

    /// Значение ключа plist — следующий элемент после `<key>`.
    String? valueOf(String key) => RegExp(
      '<key>${RegExp.escape(key)}</key>\\s*(<(\\w+)\\s*/>|<(\\w+)>[\\s\\S]*?</\\3>)',
    ).firstMatch(plist)?[1];

    /// Строка plist в том виде, как её пишет `Info.plist`.
    String plistString(String text) =>
        '<string>${text.replaceAll('&', '&amp;').replaceAll('<', '&lt;')}'
        '</string>';

    test('доступ к геолокации «при использовании» объяснён', () {
      final text = valueOf('NSLocationWhenInUseUsageDescription');
      expect(text, isNotNull);
      expect(text, contains('скорость'));
    });

    test('тексты разрешений в Info.plist — из русского ARB: он же основной '
        'язык, как в l10n.yaml', () {
      final ru = readArb('ru');
      for (final MapEntry(key: arbKey, value: plistKey)
          in iosPermissionTexts.entries) {
        expect(
          valueOf(plistKey),
          plistString(ru[arbKey]! as String),
          reason: plistKey,
        );
      }
    });

    test('Bluetooth объяснён: без текста App Store Connect не примет сборку '
        'с CoreBluetooth (ITMS-90683)', () {
      expect(valueOf('NSBluetoothAlwaysUsageDescription'), isNotNull);
    });

    test('шифрование — только HTTPS и проверка подписи: вопрос об экспорте '
        'не задаётся на каждую сборку', () {
      expect(valueOf('ITSAppUsesNonExemptEncryption'), '<false/>');
    });

    test('языки приложения — языки ARB', () {
      final list = valueOf('CFBundleLocalizations');
      final languages = {
        for (final m in RegExp(
          '<string>([^<]+)</string>',
        ).allMatches(list ?? ''))
          m[1],
      };
      expect(languages, arbLocales().toSet());
    });

    test('геолокации «всегда» не просим', () {
      expect(
        plist,
        isNot(contains('NSLocationAlwaysAndWhenInUseUsageDescription')),
      );
      expect(plist, isNot(contains('NSLocationAlwaysUsageDescription')));
    });

    test('фоновый режим location', () {
      expect(
        valueOf('UIBackgroundModes'),
        contains('<string>location</string>'),
      );
    });

    test('PostHog не стартует до согласия', () {
      expect(valueOf('com.posthog.posthog.AUTO_INIT'), '<false/>');
    });

    test('iOS не ниже 14 (App Attest)', () {
      final project = File('ios/Runner.xcodeproj/project.pbxproj')
          .readAsStringSync();
      final targets = [
        for (final m in RegExp(
          r'IPHONEOS_DEPLOYMENT_TARGET = (\d+)\.',
        ).allMatches(project))
          int.parse(m[1]!),
      ];
      expect(targets, isNotEmpty);
      expect(targets, everyElement(greaterThanOrEqualTo(14)));
    });
  });

  group('iOS: проект, языки, иконка и сплэш', () {
    final project = File('ios/Runner.xcodeproj/project.pbxproj')
        .readAsStringSync();
    const runner = 'ios/Runner';

    test('только iPhone: iPad потребовал бы своих скриншотов и проверки', () {
      final families = [
        for (final m in RegExp(
          'TARGETED_DEVICE_FAMILY = ([^;]+);',
        ).allMatches(project))
          m[1],
      ];
      expect(families, isNotEmpty);
      expect(families, everyElement('1'));
    });

    test('тексты разрешений на каждом языке ARB совпадают с ARB '
        '(tool/ios_strings.dart)', () {
      for (final locale in arbLocales()) {
        final file = File('$runner/${infoPlistStringsPath(locale)}');
        expect(file.existsSync(), isTrue, reason: file.path);
        expect(
          file.readAsStringSync(),
          infoPlistStrings(readArb(locale)),
          reason: '${file.path}: dart tool/ios_strings.dart',
        );
      }
    });

    test('переводы входят в сборку: основной язык — русский, все языки '
        'в проекте', () {
      expect(project, contains('developmentRegion = ru;'));
      final regions = RegExp(r'knownRegions = \(([^)]*)\);')
          .firstMatch(project)?[1];
      for (final locale in arbLocales()) {
        expect(regions, contains('$locale,'), reason: locale);
        expect(
          project,
          contains('path = ${infoPlistStringsPath(locale)};'),
          reason: locale,
        );
      }
      expect(project, contains('/* InfoPlist.strings in Resources */,'));
    });

    test('иконка — фирменная: обычная без прозрачности, тёмная и '
        'тонированная — как в docs/brand', () {
      const set = '$runner/Assets.xcassets/AppIcon.appiconset';
      final contents = jsonDecode(
        File('$set/Contents.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      final images = [
        for (final i in contents['images'] as List<dynamic>)
          i as Map<String, dynamic>,
      ];
      String? appearance(Map<String, dynamic> image) =>
          ((image['appearances'] as List<dynamic>?)?.single
                  as Map<String, dynamic>?)?['value']
              as String?;
      final byAppearance = {
        for (final i in images) appearance(i): i['filename'] as String,
      };
      expect(byAppearance.keys, unorderedEquals([null, 'dark', 'tinted']));
      for (final i in images) {
        expect(i['size'], '1024x1024');
        expect(i['platform'], 'ios');
      }

      Uint8List png(String path) => File(path).readAsBytesSync();
      // Ширина, высота и тип цвета — в заголовке IHDR, с 16-го байта
      (int, int, int) header(Uint8List bytes) {
        final h = ByteData.sublistView(bytes, 16, 26);
        return (h.getUint32(0), h.getUint32(4), h.getUint8(9));
      }

      // App Store не примет иконку с альфа-каналом (ITMS-90717): тип 2 —
      // RGB без прозрачности
      expect(header(png('$set/${byAppearance[null]}')), (1024, 1024, 2));
      const brand = '../docs/brand/icons';
      for (final (kind, file) in [
        ('dark', 'ios-1024-dark.png'),
        ('tinted', 'ios-1024-tinted.png'),
      ]) {
        expect(
          png('$set/${byAppearance[kind]}'),
          png('$brand/$file'),
          reason: kind,
        );
      }
      // Старых PNG шаблона Flutter не осталось
      final files = {
        for (final f in Directory(set).listSync()) f.uri.pathSegments.last,
      };
      expect(files, {'Contents.json', ...byAppearance.values});
    });

    test('сплэш — знак на Navy, как на Android', () {
      final storyboard = File('$runner/Base.lproj/LaunchScreen.storyboard')
          .readAsStringSync();
      // Navy #0F1E33 — docs/brand/README.md
      expect(
        storyboard,
        contains(
          '<color key="backgroundColor" red="0.058823529411764705" '
          'green="0.11764705882352941" blue="0.20000000000000001" '
          'alpha="1" colorSpace="custom" customColorSpace="sRGB"/>',
        ),
      );
      expect(
        storyboard,
        contains('<image name="LaunchImage" width="132" height="132"/>'),
      );
      const set = '$runner/Assets.xcassets/LaunchImage.imageset';
      for (final (file, size) in [
        ('LaunchImage.png', 132),
        ('LaunchImage@2x.png', 264),
        ('LaunchImage@3x.png', 396),
      ]) {
        final h = ByteData.sublistView(
          File('$set/$file').readAsBytesSync(),
          16,
          24,
        );
        expect((h.getUint32(0), h.getUint32(4)), (size, size), reason: file);
      }
    });

    test('сборка iOS в CI — без запроса геолокации «всегда» в бинарнике '
        '(флаг geolocator_apple)', () {
      final ci = File('../.github/workflows/ci.yml').readAsStringSync();
      final job = RegExp(r'\n  build-ios:\n[\s\S]*?(?=\n  [\w-]+:\n|$)')
          .firstMatch(ci)?[0];
      expect(job, contains("BYPASS_PERMISSION_LOCATION_ALWAYS: '1'"));
      expect(job, contains('requestAlwaysAuthorization'));
    });

    test('geolocator_apple в pubspec.lock не старше 2.3.15 — с этой версии '
        'флаг работает и при сборке через Swift Package Manager', () {
      final lock = File('pubspec.lock').readAsStringSync();
      final match = RegExp(
        r'\n  geolocator_apple:\n[\s\S]*?\n    version: "(\d+)\.(\d+)\.(\d+)"',
      ).firstMatch(lock);
      expect(match, isNotNull);
      final version = [for (var i = 1; i <= 3; i++) int.parse(match![i]!)];
      final atLeast =
          version[0] > 2 ||
          (version[0] == 2 &&
              (version[1] > 3 || (version[1] == 3 && version[2] >= 15)));
      expect(atLeast, isTrue, reason: 'версия ${version.join('.')}');
    });
  });
}
