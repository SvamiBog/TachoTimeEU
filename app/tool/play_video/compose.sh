#!/usr/bin/env bash
# Собирает видео для Google Play из частей, записанных record.sh: кадр
# 1080 px в ширину, над экраном — полоса с подписью из captions.txt (цвета —
# фирменный комплект docs/brand/, шрифт — Onest из приложения), части — одна
# за другой. Подпись включается командой `caption <id>` сценария и держится
# до следующей.
#
#   tool/play_video/compose.sh [каталог]   # по умолчанию build/play_video
#
# Итог — <каталог>/tachogo-fgs-location.mp4 и кадр на каждую подпись в
# <каталог>/stills/. Нужны ffmpeg и ffprobe.

set -euo pipefail

cd "$(dirname "$0")/../.."

dir=${1:-build/play_video}
captions=tool/play_video/captions.txt
font=assets/fonts/Onest-Medium.ttf
out=$dir/tachogo-fgs-location.mp4
timeline=$dir/timeline.txt
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

band=300      # высота полосы подписи, px
size=42       # кегль подписи
navy=0x0F1E33 # Navy, docs/brand/README.md

# Строка подписи — в файл: drawtext берёт текст из файла без экранирования
line_of() { awk -F'|' -v id="$1" -v n="$2" '$1 == id { print $(n + 1) }' \
  "$captions"; }

# Фильтр drawtext для подписи [id] с [from] по [to] секунд
caption_filter() {
  local id=$1 from=$2 to=$3 l1 l2 y1 y2
  l1=$(line_of "$id" 1)
  l2=$(line_of "$id" 2)
  if [ -z "$l1" ]; then
    echo "Нет подписи $id в $captions" >&2
    exit 1
  fi
  printf '%s' "$l1" >"$work/$id.1.txt"
  printf '%s' "$l2" >"$work/$id.2.txt"
  if [ -n "$l2" ]; then
    y1=$((band / 2 - size - 8))
    y2=$((band / 2 + 8))
  else
    y1=$((band / 2 - size / 2))
  fi
  local common="fontfile=$font:fontsize=$size:fontcolor=white"
  local when="enable='between(t,$from,$to)'"
  printf ',drawtext=%s:textfile=%s:x=(w-text_w)/2:y=%s:%s' \
    "$common" "$work/$id.1.txt" "$y1" "$when"
  if [ -n "$l2" ]; then
    printf ',drawtext=%s:textfile=%s:x=(w-text_w)/2:y=%s:%s' \
      "$common" "$work/$id.2.txt" "$y2" "$when"
  fi
}

parts=$(awk '$2 == "rec" && $3 == "start" { print $4 }' "$timeline")
if [ -z "$parts" ]; then
  echo "В $timeline нет записей" >&2
  exit 1
fi

: >"$work/list.txt"
: >"$work/stills.txt"
offset=0
for part in $parts; do
  raw=$dir/$part.mp4
  start=$(awk -v p="$part" '$2 == "rec" && $3 == "start" && $4 == p { print $1 }' \
    "$timeline")
  length=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$raw")
  # Подписи части: (с какой секунды, по какую, id); последняя — до конца
  filters=$(awk -v s="$start" -v len="$length" '
    BEGIN { n = 0 }
    $2 == "caption" { t[n] = ($1 - s) / 1000; id[n] = $3; n++ }
    END {
      for (i = 0; i < n; i++) {
        from = t[i]; to = (i + 1 < n) ? t[i + 1] : len
        if (from < 0) from = 0
        if (to > len) to = len
        # Подпись с прошлой части, которую сразу сменила новая, — не мелькает
        if (to < from + 0.5 || from >= len) continue
        printf "%s %.2f %.2f\n", id[i], from, to
      }
    }' "$timeline")
  chain="fps=30,scale=1080:-2:flags=lanczos,pad=iw:ih+$band:0:$band:color=$navy"
  while read -r id from to; do
    [ -n "$id" ] || continue
    chain+=$(caption_filter "$id" "$from" "$to")
  done <<<"$filters"
  ffmpeg -v error -y -i "$raw" -vf "$chain" -an \
    -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -r 30 \
    "$work/$part.mp4"
  echo "file '$work/$part.mp4'" >>"$work/list.txt"
  # Середина каждой подписи в итоговом ролике — кадр для проверки
  awk -v o="$offset" '{ printf "%.2f %s\n", o + ($2 + $3) / 2, $1 }' \
    <<<"$filters" >>"$work/stills.txt"
  offset=$(awk -v o="$offset" -v l="$length" 'BEGIN { print o + l }')
  echo "$part: $length с, подписи: $(echo "$filters" | awk '{ print $1 }' |
    paste -sd ' ')"
done

ffmpeg -v error -y -f concat -safe 0 -i "$work/list.txt" -c copy \
  -movflags +faststart "$out"
# Кадры: <каталог>/stills/NN-<id>.jpg — посмотреть ролик, не скачивая его
rm -rf "$dir/stills"
mkdir -p "$dir/stills"
n=0
while read -r at id; do
  n=$((n + 1))
  ffmpeg -nostdin -v error -y -ss "$at" -i "$out" -frames:v 1 -vf scale=540:-2 \
    "$dir/stills/$(printf '%02d' "$n")-$id.jpg"
done <"$work/stills.txt"

echo "Готово: $out ($(du -h "$out" | cut -f1), \
$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$out") с)"
