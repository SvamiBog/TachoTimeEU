/// Writes the iOS permission texts from the ARB files (CI-07 in
/// `docs/testing.md`): `InfoPlist.strings` in `ios/Runner/<language>.lproj/`
/// for every interface language. The Russian text also stands in `Info.plist`
/// itself: Russian is the development language, so iOS shows it when the
/// phone's language has no translation, as the app does (`l10n.yaml`).
///
/// ```sh
/// dart tool/ios_strings.dart
/// ```
///
/// Run from `app/` after changing `iosLocationUsage` or `iosBluetoothUsage`
/// in the ARB files; `test/config/platform_config_test.dart` fails while the
/// files are out of date.
library;

import 'dart:convert';
import 'dart:io';

/// Ключ ARB → ключ Info.plist с текстом системного запроса разрешения.
const iosPermissionTexts = {
  'iosLocationUsage': 'NSLocationWhenInUseUsageDescription',
  'iosBluetoothUsage': 'NSBluetoothAlwaysUsageDescription',
};

const _arbDir = 'lib/l10n';
const _runnerDir = 'ios/Runner';

/// Языки интерфейса — коды из имён ARB-файлов, по алфавиту.
List<String> arbLocales() {
  final name = RegExp(r'^app_(\w+)\.arb$');
  return [
    for (final f in Directory(_arbDir).listSync())
      ?name.firstMatch(f.uri.pathSegments.last)?[1],
  ]..sort();
}

Map<String, Object?> readArb(String locale) =>
    jsonDecode(File('$_arbDir/app_$locale.arb').readAsStringSync())
        as Map<String, Object?>;

/// Путь к файлу переводов языка внутри `ios/Runner` — так же он записан
/// в проекте Xcode.
String infoPlistStringsPath(String locale) => '$locale.lproj/InfoPlist.strings';

/// Содержимое `InfoPlist.strings` для языка из его ARB.
String infoPlistStrings(Map<String, Object?> arb) {
  final out = StringBuffer(
    '/* Создано tool/ios_strings.dart из lib/l10n — не править вручную. */\n',
  );
  for (final MapEntry(key: arbKey, value: plistKey)
      in iosPermissionTexts.entries) {
    final text = arb[arbKey];
    if (text is! String || text.isEmpty) {
      throw FormatException('Нет строки $arbKey в ARB');
    }
    out.writeln('"$plistKey" = "${_escape(text)}";');
  }
  return out.toString();
}

String _escape(String text) =>
    text.replaceAll(r'\', r'\\').replaceAll('"', r'\"').replaceAll('\n', r'\n');

void main() {
  for (final locale in arbLocales()) {
    final file = File('$_runnerDir/${infoPlistStringsPath(locale)}')
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(infoPlistStrings(readArb(locale)));
    stdout.writeln(file.path);
  }
}
