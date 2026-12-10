#!/usr/bin/env bash
# Отчёт для утренней приёмки ночного прогона (EN01.2,
# docs/backlog/night-run.md): те же команды, что в CI и
# .claude/rules/dart/testing.md, — формат, анализ, тесты движка и приложения
# с покрытием, сценарии без устройства. Печатает блок Markdown «Проверки»
# для описания PR; код выхода не 0, если что-то упало или покрытие ниже
# порога. Выводы и логи — в build/acceptance/.
#
#   tool/acceptance_report.sh           # из любой папки репозитория
#   ACCEPTANCE_BASE=origin/main tool/acceptance_report.sh
#
# ACCEPTANCE_BASE — с чем сравнивать ветку для списка новых ID тестов
# (по умолчанию origin/main, если есть, иначе main); сравниваются только
# закоммиченные изменения.

set -u

root=$(git rev-parse --show-toplevel)
out="$root/build/acceptance"
rm -rf "$out"
mkdir -p "$out"
steps="$out/steps.tsv"
: >"$steps"

# Шаг: название, папка, команда. Вывод — в лог, код выхода — в steps.tsv.
step() {
  local label=$1 dir=$2 log=$3
  shift 3
  echo "▶ $label" >&2
  (cd "$root/$dir" && "$@") >"$out/$log" 2>&1
  printf '%s\t%s\t%s\n' "$label" "$?" "$log" >>"$steps"
}

# Тесты: код выхода не записываем — итог берётся из вывода JSON.
tests() {
  local label=$1 dir=$2 log=$3
  shift 3
  echo "▶ $label" >&2
  (cd "$root/$dir" && "$@") >"$out/$log" 2>&1
}

engine=packages/tacho_engine
step 'Зависимости движка' "$engine" engine-pub.log dart pub get
step 'Формат движка' "$engine" engine-format.log \
  dart format --output=none --set-exit-if-changed .
step 'Анализ движка' "$engine" engine-analyze.log dart analyze --fatal-infos
rm -f "$root/$engine/coverage/lcov.info"
tests 'Тесты движка' "$engine" engine-test.log \
  dart run coverage:test_with_coverage -- \
  --file-reporter "json:$out/engine.json"
[ -f "$root/$engine/coverage/lcov.info" ] &&
  cp "$root/$engine/coverage/lcov.info" "$out/engine.lcov"

step 'Зависимости приложения' app app-pub.log flutter pub get
step 'Формат приложения' app app-format.log \
  dart format --output=none --set-exit-if-changed \
  lib test tool integration_test test_driver
step 'Анализ приложения' app app-analyze.log flutter analyze --fatal-infos
tests 'Сценарии без устройства' app integration-test.log \
  flutter test -d flutter-tester integration_test/all_test.dart \
  --file-reporter "json:$out/integration.json"
rm -f "$root/app/coverage/lcov.info"
tests 'Тесты приложения' app app-test.log \
  flutter test --coverage --file-reporter "json:$out/app.json"
[ -f "$root/app/coverage/lcov.info" ] &&
  cp "$root/app/coverage/lcov.info" "$out/app.lcov"

# С чем сравнивать: origin/main — свежее локального main, если тот давно
# не обновляли
base=${ACCEPTANCE_BASE:-}
if [ -z "$base" ]; then
  if git -C "$root" rev-parse -q --verify origin/main >/dev/null; then
    base=origin/main
  else
    base=main
  fi
fi
# Только код тестов: в записанных выводах (fixtures) ID — не новые тесты.
# Нет базы — файла нет, и отчёт так и скажет
if ! git -C "$root" diff "$base...HEAD" -- "$engine/test/*.dart" \
  'app/test/*.dart' 'app/integration_test/*.dart' >"$out/tests.diff" \
  2>"$out/tests-diff.log"; then
  rm -f "$out/tests.diff"
fi

cd "$root/app" && dart run tool/acceptance/report.dart "$out"
