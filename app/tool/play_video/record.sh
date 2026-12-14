#!/usr/bin/env bash
# Записывает видео для декларации foreground service в Google Play на
# запущенном эмуляторе Android (docs/beta/play-console.md, «Декларация
# foreground service: location»). В CI — workflow «Видео для Google Play»;
# локально — эмулятор запущен и виден в `adb devices`, из каталога app/.
#
# Сценарий — integration_test/play_video_test.dart, помощник хоста —
# video_agent.sh. Итог — сырые части и timeline.txt в build/play_video/;
# готовый ролик с подписями собирает compose.sh.

set -euo pipefail

cd "$(dirname "$0")/../.."

export OUT=$PWD/build/play_video
rm -rf "$OUT"
mkdir -p "$OUT"

tool/play_video/video_agent.sh >"$OUT/agent.log" 2>&1 &
agent=$!

finish() {
  local status=$?
  kill "$agent" 2>/dev/null || true
  adb shell pkill -INT screenrecord 2>/dev/null || true
  echo "── помощник хоста ──"
  cat "$OUT/agent.log" || true
  if [ "$status" -ne 0 ]; then
    echo "── timeline ──"
    cat "$OUT/timeline.txt" || true
    echo "── команды теста ──"
    adb logcat -d -v time -s flutter:I | grep TACHOGO_HOST | tail -n 40 || true
    echo "── экран (тексты) ──"
    timeout 20 adb shell uiautomator dump /sdcard/final.xml || true
    adb shell cat /sdcard/final.xml 2>/dev/null |
      grep -o '\(text\|resource-id\)="[^"]\+"' | head -n 60 || true
    adb exec-out screencap -p >"$OUT/debug/final.png" 2>/dev/null || true
  fi
}
trap finish EXIT

adb shell getprop ro.build.version.sdk
# Местное время водителя беты в Польше — на экранах время смены
adb shell cmd time_zone_detector set_auto_detection_enabled false || true
adb shell cmd time_zone_detector suggest_manual_time_zone \
  --zone_id Europe/Warsaw || true

# Системные уведомления эмулятора («Serial console enabled», раскладка
# клавиатуры) — не про TachoGo: откладываем их на 2 ч, чтобы в шторке
# было видно только уведомление сервиса
adb shell cmd notification list 2>/dev/null | tr -d '\r' |
  grep '^0|android|' | while IFS= read -r key; do
  adb shell "cmd notification snooze --for 7200000 '$key'" </dev/null ||
    echo "не отложено: $key"
done

timeout 30m flutter test -r expanded \
  --dart-define-from-file=env/staging.json \
  integration_test/play_video_test.dart
ls -la "$OUT"
