#!/usr/bin/env bash
# Помощник хоста для видео в Google Play (integration_test/play_video_test.dart).
# Читает logcat эмулятора и выполняет команды сценария — строки
# «TACHOGO_HOST <команда>», которые тест печатает в logcat:
#
#   geo <долгота> <широта> <узлы>   точка GPS со скоростью (adb emu geo fix)
#   rec start <имя> | rec stop      запись экрана (adb shell screenrecord)
#   caption <id>                    подпись из captions.txt с этого момента
#   allow location | notifications  нажать «разрешить» в системном диалоге
#   shade open | shade close        шторка уведомлений
#   home | front                    свернуть приложение | вернуть его
#
# Время команд записи и подписей — в $OUT/timeline.txt (мс от эпохи), по нему
# compose.sh расставляет подписи. Записи — в $OUT/<имя>.mp4. Если диалог не
# нашёлся — снимок экрана и разметка в $OUT/debug/ для разбора.
#
# Запускает record.sh. У каждого adb в цикле stdin — /dev/null: иначе adb
# прочитал бы поток logcat, из которого цикл берёт команды.

set -uo pipefail

PKG=${PKG:-eu.tachogo.app}
OUT=${OUT:?каталог для записей}
timeline=$OUT/timeline.txt
mkdir -p "$OUT/debug"

log() { echo "[video-agent] $*"; }
now_ms() { date +%s%3N; }
mark() { echo "$(now_ms) $*" >>"$timeline"; }

rec_pid=
rec_name=

# Системные уведомления эмулятора («Serial console enabled», раскладка
# клавиатуры) — не про TachoGo: откладываем их на 2 ч перед записью, чтобы в
# шторке было только уведомление сервиса
quiet_system_notifications() {
  local keys key
  keys=$(adb shell cmd notification list </dev/null 2>/dev/null | tr -d '\r' |
    grep '^0|android|' || true)
  for key in $keys; do
    if adb shell "cmd notification snooze --for 7200000 '$key'" </dev/null \
      >/dev/null 2>&1; then
      log "отложено $key"
    else
      log "не отложено $key"
    fi
  done
}

rec_start() {
  rec_name=$1
  quiet_system_notifications
  adb shell rm -f "/sdcard/$rec_name.mp4" </dev/null
  adb shell screenrecord --bit-rate 8000000 --time-limit 180 \
    "/sdcard/$rec_name.mp4" </dev/null &
  rec_pid=$!
  mark "rec start $rec_name"
  log "запись $rec_name"
}

rec_stop() {
  [ -n "$rec_pid" ] || return
  mark "rec stop $rec_name"
  # SIGINT — screenrecord дописывает файл и закрывает его
  adb shell pkill -INT screenrecord </dev/null || true
  wait "$rec_pid" 2>/dev/null || true
  sleep 1
  adb pull "/sdcard/$rec_name.mp4" "$OUT/$rec_name.mp4" </dev/null
  log "запись $rec_name: $(du -h "$OUT/$rec_name.mp4" | cut -f1)"
  rec_pid=
}

# Нажимает кнопку системного диалога по resource-id. Ждёт её до ~2 мин, затем
# даёт зрителю 2,5 с прочитать диалог. Нет кнопки — снимок для разбора.
# uiautomator dump ждёт «тишины» на экране и может зависнуть — поэтому timeout.
tap_id() {
  local id=$1 xml bounds attempt dump_out
  log "ищу $id"
  for attempt in $(seq 1 30); do
    # Старая разметка не должна навести на кнопку прошлого диалога
    adb shell rm -f /sdcard/ui.xml </dev/null
    dump_out=$(timeout 15 adb shell uiautomator dump /sdcard/ui.xml </dev/null 2>&1)
    xml=$(timeout 10 adb shell cat /sdcard/ui.xml </dev/null 2>/dev/null)
    bounds=$(grep -o "resource-id=\"$id\"[^>]*bounds=\"[^\"]*\"" <<<"$xml" |
      grep -o 'bounds="[^"]*"' | head -n 1)
    if [ -n "$bounds" ]; then
      # bounds="[x1,y1][x2,y2]"
      read -r x1 y1 x2 y2 <<<"$(tr -c '0-9' ' ' <<<"$bounds")"
      sleep 2.5
      adb shell input tap $(((x1 + x2) / 2)) $(((y1 + y2) / 2)) </dev/null
      log "нажато $id (попытка $attempt)"
      return 0
    fi
    log "попытка $attempt: ${dump_out//$'\n'/ }"
    sleep 1
  done
  log "кнопки $id нет — снимок в debug/"
  adb exec-out screencap -p </dev/null >"$OUT/debug/$(now_ms).png"
  printf '%s\n' "$xml" >"$OUT/debug/$(now_ms).xml"
  return 1
}

dialog=com.android.permissioncontroller:id
: >"$timeline"
adb logcat -c
log "жду команд в logcat (тег flutter)"
adb logcat -v raw -s flutter:I | while IFS= read -r line; do
  line=${line%$'\r'}
  case "$line" in
    *"TACHOGO_HOST "*) command=${line#*TACHOGO_HOST } ;;
    *) continue ;;
  esac
  # shellcheck disable=SC2086 # команда — слова через пробел
  set -- $command
  case "${1:-} ${2:-}" in
    geo\ *) adb emu geo fix "$2" "$3" 100 12 "$4" </dev/null >/dev/null ;;
    "rec start") rec_start "$3" ;;
    "rec stop") rec_stop ;;
    caption\ *)
      mark "caption $2"
      log "подпись $2"
      ;;
    "allow location") tap_id "$dialog/permission_allow_foreground_only_button" ;;
    "allow notifications") tap_id "$dialog/permission_allow_button" ;;
    "shade open") adb shell cmd statusbar expand-notifications </dev/null ;;
    "shade close") adb shell cmd statusbar collapse </dev/null ;;
    home\ *) adb shell input keyevent KEYCODE_HOME </dev/null ;;
    front\ *)
      # Как касание значка: задача приложения выходит вперёд
      adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 \
        </dev/null >/dev/null 2>&1
      ;;
    *) log "неизвестная команда: $command" ;;
  esac
done
