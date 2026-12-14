# Google Play: что заполнить до закрытого теста

Порядок настройки с нуля и черновики ответов по тому, что делает код на 2026-09-29. Заполняет владелец аккаунта в Play Console; перед отправкой сверить с текущими формулировками Play Console — они меняются. Окончательная политика конфиденциальности и юридический дисклеймер — Фаза 7.

## С нуля до первой беты

Шаг 1 — сразу: проверка аккаунта Google занимает от нескольких дней, пока она идёт — ключ, защита `main` и тексты для шага 7.

### 1. Аккаунт разработчика

[play.google.com/console/signup](https://play.google.com/console/signup), взнос $25 один раз.

- **Личный аккаунт** — на себя. Google проверяет документ, телефон и что есть настоящий Android-телефон (через приложение Play Console). Выход в продакшн — только после закрытого теста: 12+ тестировщиков 14 дней подряд (`README.md`, «Требование Google Play к новым аккаунтам»).
- **Организация** — нужны юрлицо и номер D-U-N-S (бесплатно, выдают до месяца). Требования 12 × 14 нет.
- Статус трейдера (DSA, ЕС) спросят при регистрации или позже. С Фазы 5 приложение продаёт подписку — значит, трейдер: имя, адрес, телефон и почта будут видны на странице в ЕС. У личного аккаунта это домашний адрес — учесть при выборе типа.

### 2. Ключ загрузки

Google хранит ключ приложения (Play App Signing), мы подписываем сборки ключом загрузки. `keytool` есть в JDK и в Android Studio (`jbr/bin`).

```bash
keytool -genkeypair -v -keystore upload.jks -alias upload \
  -keyalg RSA -keysize 4096 -validity 10000
base64 -w0 upload.jks > upload.jks.b64      # macOS: base64 -i upload.jks -o upload.jks.b64
```

Windows (PowerShell): `[Convert]::ToBase64String([IO.File]::ReadAllBytes("upload.jks")) > upload.jks.b64`.

`upload.jks` и пароли — в менеджер паролей, в git не класть (CI это проверяет). Потерянный ключ загрузки можно заменить через поддержку Play, но это дни ожидания.

Секреты GitHub (Settings → Secrets and variables → Actions → New repository secret): `ANDROID_KEYSTORE_BASE64` — содержимое `upload.jks.b64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` (`upload`), `ANDROID_KEY_PASSWORD`. Заодно `SENTRY_DSN` и `POSTHOG_KEY` — проекты staging (`app/README.md`).

### 3. Приложение в Play Console

«Создать приложение»: название TachoGo, язык по умолчанию — русский, приложение, бесплатное (подписка Premium внутри бесплатного приложения возможна; платным его потом сделать нельзя). Пакет `eu.tachogo.app` (`app/android/app/build.gradle.kts`) закрепится с первой загрузкой — сменить его потом нельзя.

### 4. Первая сборка — вручную

API Google Play не принимает сборку в приложение, куда ещё ничего не загружали.

Перед загрузкой — проверка агентом `play-preflight` (`.claude/agents/play-preflight.md`): в сессии Claude Code попросить «проверь сборку перед загрузкой в Google Play».

1. После секретов шага 2 CI соберёт подписанный AAB, он в артефактах запуска — `android-release-<sha>`. Собирает его push, прошедший полную ступень проверок (CI-13): тег беты (`README.md`, «Как выпустить бету») — всегда; merge в `main` — если со времени последнего успешного запуска CI на `main` менялись `app/`, `packages/` или `ci.yml` (кроме `.md`). Без новых правок кода — «Re-run all jobs» у последнего запуска на `main`, если он шёл полной ступенью (в логе «Ступень проверок» — «Полная проверка»). Ручной запуск («Run workflow») и merge одних документов AAB не собирают: «План выпуска» идёт только на push, выпуск — только после полной ступени. «Выпуск Android» красный с «Artifact storage quota has been hit» — место под артефакты кончилось (21.10.2026): удалить старые артефакты в Actions или дождаться пересчёта квоты (6–12 ч), затем «Re-run jobs». Пока секрета `PLAY_SERVICE_ACCOUNT_JSON` нет, артефакт — единственный путь к AAB; с ним квота выпуск не останавливает — AAB уходит в Play.
2. Play Console → «Тестирование» → «Внутреннее тестирование» → «Тестировщики»: список со своим адресом; ссылку-приглашение открыть на телефоне и принять.
3. «Создать выпуск» → Play App Signing — принять → загрузить AAB из артефакта → «Далее» → «Сохранить и опубликовать». Чего не хватает для выпуска, Play Console покажет сам.

### 5. Сервисный аккаунт — чтобы CI загружал сам

1. [console.cloud.google.com](https://console.cloud.google.com): новый проект (например, `tachogo-ci`) → «APIs & Services» → «Library» → **Google Play Android Developer API** → «Enable».
2. «IAM & Admin» → «Service accounts» → «Create service account»: имя `play-publisher`, роли в Google Cloud не нужны → готово. У аккаунта → «Keys» → «Add key» → «Create new key» → JSON — скачается файл.
3. Play Console → «Пользователи и разрешения» → «Пригласить пользователей»: адрес сервисного аккаунта (`…@….iam.gserviceaccount.com`) → «Разрешения для приложений» → TachoGo: «Просмотр информации о приложении» и «Выпуск в тестовые треки»; для загрузки страницы магазина из CI — ещё «Изменение страницы приложения в Google Play» (`docs/store/listing/README.md`). «Выпуск в рабочую версию» — в Фазе 7.
4. Содержимое JSON целиком — секрет `PLAY_SERVICE_ACCOUNT_JSON`. Файл — в менеджер паролей или удалить.

Разрешения доходят до API не сразу: ошибка «The caller does not have permission» в первые часы (бывает до суток) — подождать, не менять настройки.

### 6. Защита `main`

Включена 05.11.2026: классическое правило ветки (`branches/main/protection`), rulesets пусты. Пока репозиторий был приватным, на GitHub Free защиты веток не было (22.10.2026), с 03.11.2026 он публичный. Барьер перед Play остаётся и с защитой: «Выпуск Android» ждёт полную ступень проверок на `main` после merge (CI-10). У публичного репозитория артефакты запусков — APK и AAB — может скачать любой пользователь GitHub, пока они хранятся.

Что включено. GitHub → Settings → Branches, правило для `main`:

- «Require a pull request before merging», одобрений — 0: владелец работает один и свой PR одобрить не может.
- «Require status checks to pass» — job CI «Ступень проверок», «Движок (tacho_engine)», «Приложение», «Часовой пояс …» (все три), «Поиск секретов», «Сборка Android», «Эмулятор Android», «Обновление поверх прошлой версии» и статус коммита «Полная ступень», который ставит CI (ниже); источник у всех — GitHub Actions. «Веб-прототип» не обязателен. «Require branches to be up to date» выключено: обновление ветки от `main` заново запускало бы полную ступень.
- Force push и удаление `main` запрещены.
- «Do not allow bypassing the above settings» выключено: владелец может слить в обход проверок, отметив это при merge, — без крайней нужды не делать.

Settings → General → Pull Requests — «Allow auto-merge» включено. Проверить настройки: `gh api repos/SvamiBog/TachoTimeEU/branches/main/protection`. С защитой в `main` попадает только проверенное, а в Play — только то, что прошло проверки ещё раз после merge.

Проверки ступенчатые (CI-13, `docs/testing.md`): у черновика PR полные job пропускаются, и защита засчитывает пропущенные как пройденные. «Ready for review» запускает полную проверку на том же коммите, но job нового запуска появляются через минуту и больше, а тяжёлые — «Сборка Android», «Эмулятор Android», «Обновление поверх прошлой версии» — только после «Приложения», минут через 10. До этого GitHub видит пропущенные job черновика, и без статуса «Полная ступень» автомерж или merge вручную слил бы PR сразу. Статус ставит CI у каждого PR: pending — у черновика, у PR не в `main` и пока идёт полная проверка; success — когда она прошла или не нужна (PR только с документами, сайтом или веб-прототипом); failure — когда не прошла. Поэтому автомерж («Enable auto-merge», способ — «Create a merge commit») можно включать сразу после «Ready for review»: PR сольётся, когда все обязательные проверки станут зелёными. Базу PR сменили на `main` (вручную или GitHub сам после merge базовой ветки) — CI заново не запускается, и «Полная ступень» остаётся pending: «Convert to draft», затем «Ready for review». У PR из форка токен запуска только читает, и статуса нет: такой PR владелец сливает в обход защиты, когда полная проверка зелёная, или переносит его ветку в репозиторий и открывает PR из неё.

### 7. Закрытое тестирование

1. «Контент приложения» (App content) — все разделы ниже. Для закрытого теста нужны Data safety и политика конфиденциальности (раздел ниже): у приложения есть геолокация и отправка отчётов о падениях. Внутреннее тестирование (internal) от Data safety освобождено — там можно работать, пока формы на проверке.
2. Страница в магазине: название, краткое и полное описание, значок 512 × 512, картинка 1024 × 500 и 8 скриншотов на 13 языках — артефакт `store-listing` workflow «Страница в Google Play» или его загрузка в Play с галочкой «Загрузить» (`docs/store/listing/README.md`). Категория — «Автомобили и транспорт» (решение 2026-10-13, `docs/store/play-audit.md`, раздел 11), адрес почты для связи.
3. «Тестирование» → «Закрытое тестирование» → трек Alpha (в него CI выпускает теги беты, `PLAY_BETA_TRACK`; свой закрытый трек не заводить — решение 14.12.2026): страны (ЕС и страны ЕСТР, где работают тестировщики); тестировщики — группа Google `tachogo-beta@googlegroups.com` (https://groups.google.com/g/tachogo-beta, с 14.12.2026: водитель вступает сам по ссылке, адреса собирать не нужно; найти и вступить может любой, писать в группу и видеть участников — только администраторы). Play подключает либо списки адресов, либо группы, не то и другое вместе: свои адреса тоже вступают в группу. Канал обратной связи — `support@tachogo.eu`.
4. Первый выпуск в Alpha — тег `v0.2.0-beta.1` (`README.md`, «Как выпустить бету») или «Продвинуть выпуск» из внутреннего теста в Play Console. Первая проверка Google может занять несколько дней.
5. Ссылку-приглашение со вкладки «Тестировщики» — водителям вместе с [инструкцией](tester-guide.md). С этого дня идут 14 дней.

## Контент приложения

| Раздел | Ответ |
|---|---|
| Политика конфиденциальности | `https://tachogo.eu/privacy/` — раздел «Политика конфиденциальности» ниже: что вписать и включить до отправки |
| Условия использования | `https://tachogo.eu/terms/` — `site/terms/index.html`, русский и английский текст на одной странице (17.11.2026). Тот же адрес открывает приложение: «Ещё» → «Условия использования» (`termsOfUsePage` в `app/lib/core/config/app_links.dart`). Не юридический текст — в Фазе 7 его проверяет юрист вместе с политикой |
| Доступ к приложению | Всё доступно без входа — аккаунта нет |
| Реклама | Нет |
| Рекламный идентификатор | Не используется: плагины не добавляют `com.google.android.gms.permission.AD_ID` |
| Возрастной рейтинг | Анкета IARC: утилита / навигация и транспорт, без насилия, без покупок в бете (покупки — Фаза 5, анкету обновить) |
| Целевая аудитория | 18+ (водители), приложение не для детей |
| Новостное приложение | Нет |
| Приложение для здоровья, финансовые функции, государственное | Нет. Правила ЕС и запреты — государственная информация: источник и оговорка «не связано с властями» — в описании и в приложении (`docs/store/play-audit.md`, п. 12) |
| Разрешения на использование активных служб (foreground service) | Тип `location` — раздел ниже: галочка и ссылка на видео |
| Разрешения на доступ к данным о местоположении (`ACCESS_FINE_LOCATION`) | Заполнена 14.12.2026, обязательна с 27.01.2027 (`docs/store/play-audit.md`, п. 7). Видео не просит. Функция — «Отслеживание в реальном времени», обоснование — раздел «Декларация точной геолокации» ниже. Вопрос о фоновом доступе для Android 9 и ниже форма не задаёт: target 36 |
| Точные будильники (`SCHEDULE_EXACT_ALARM`) | Отдельной декларации для `SCHEDULE_EXACT_ALARM` сейчас нет (декларация — для `USE_EXACT_ALARM`, его не используем). Приложение разрешение не запрашивает (2026-10-13). Если Play Console спросит — текст ниже |

## Data safety

Что уходит с телефона и куда — по коду (`app/README.md`, «Отчёты о падениях и аналитика»):

| Данные | Куда | Когда | Обязательно | Зачем |
|---|---|---|---|---|
| Отчёты о падениях: стек ошибки, модель телефона, версия Android и приложения, случайный идентификатор установки (sentry-android пишет его в `user.id`); сведения о сеансах — начат, завершён, был ли сбой | Sentry, регион ЕС | Сведения о сеансе — при каждом запуске, отчёт — при ошибке; только если в сборке есть ключ | Да — выключателя нет | Стабильность приложения |
| Анонимные события использования и случайный идентификатор установки PostHog | PostHog EU Cloud | Только после согласия «Анонимная статистика», по умолчанию выключено | Нет | Аналитика |
| Геолокация | Никуда | Скорость GPS считается на телефоне для автоопределения; координаты не сохраняются и не передаются | — | — |
| Журнал режимов, смены, страны, заметки | Никуда | Хранится на телефоне; водитель сам отправляет отчёт PDF / CSV через «Поделиться» | — | — |
| Отчёт о проблеме (бета) | Туда, куда водитель выберет в «Поделиться» (почта, мессенджер) | Только по нажатию водителя | Нет | Поддержка беты |
| Ничего: приложение скачивает файл с правилами запретов движения, IP-адрес видит хостинг | Railway (сервер в ЕС) | Не чаще раза в сутки | — | — |

Черновые ответы в форме:
- Собирает ли приложение данные: **да**.
- Шифрование при передаче: **да** (HTTPS у Sentry и PostHog).
- Можно ли запросить удаление: данные журнала — на телефоне, удаляются «Очистить все данные» и удалением приложения; у Sentry и PostHog нет привязки к человеку. Способ запроса — адрес поддержки (вопрос 11 PRD).
- Типы данных:
  - «Сведения о приложении и производительности» → «Журналы сбоев», «Диагностика»: собираются, не передаются третьим лицам (Sentry — обработчик), обязательны, цель — «Функциональность приложения».
  - «Действия в приложении» → «Взаимодействие с приложением»: собираются, необязательны (согласие), цель — «Аналитика». Сейчас своих событий нет (OBS-06 ждёт первого события), но включённый SDK отправляет служебные — отметить заранее.
  - «Идентификаторы устройства или другие» — случайный идентификатор установки у Sentry (обязательно, цель та же, что у журналов сбоев) и у PostHog (необязательно, «Аналитика»).
  - «Местоположение» — **не собирается**: обработка только на устройстве в форму не входит.
- Уточнить до отправки: отчёт о проблеме уходит по действию водителя в выбранное им приложение — Google относит такую передачу к действиям пользователя, но раз отчёт получают разработчики, его содержимое (журнал режимов) безопаснее отметить как «Другой пользовательский контент», необязательный, цель — «Функциональность приложения».

## Декларация foreground service: location

Play Console → «Контент приложения» → «Разрешения на использование активных служб». Форма на 14.12.2026 — только галочки и ссылка на видео: в группе «Обновление данных о местоположении в фоновом режиме» отметить «Другое» (передачи геоданных по команде, навигации и геозонирования у нас нет), под ней — ссылка на видео. Текстов ниже форма не спрашивает; они пригодятся, если проверяющий Google задаст вопрос.

**Функция** (англ.):

> TachoGo helps professional truck, bus and van drivers follow EU driving and rest time rules (Regulation (EC) 561/2006). When the driver turns on "Detect driving automatically", a foreground service with a persistent notification reads GPS speed to switch the driver's activity to "Driving" when the vehicle starts moving and to "Other work" after it stops for 3 minutes, as a tachograph does. The notification shows the current activity and the time left until the mandatory break. Location is used only on the device: coordinates are not stored or transmitted. The feature is off by default and can be turned off in Settings.

**Если задачу отложить или прервать:**

> If the service is deferred or stopped, driving is not recorded when the vehicle moves. The driver's timers (time until the mandatory 45-minute break and the end of the working day) become wrong, and the driver may exceed legal limits and be fined at a roadside check. The start of driving must be recorded within seconds, so the work cannot be deferred to a background job.

**Видео** снимает workflow «Видео для Google Play» (`.github/workflows/play-video.yml`, запуск вручную или правка сценария на ветке `claude/**`): эмулятор Android проходит `app/integration_test/play_video_test.dart` — «Настройки» → «Определять вождение по GPS» → системные запросы геолокации («при использовании») и уведомлений → уведомление сервиса → приложение свёрнуто → поездка по GPS 60 км/ч → «Вождение» на главной и в уведомлении (задача сервиса обновляет его раз в минуту — сценарий ждёт обновления) → остановка, через 3 мин «Другая работа» → выключение в «Настройках». Экран пишет и диалоги нажимает `app/tool/play_video/video_agent.sh`, английские подписи — `app/tool/play_video/captions.txt`, ролик с подписями собирает `compose.sh`. Итог — `tachogo-fgs-location.mp4` и кадр на каждую подпись в черновике выпуска GitHub `play-video` (и в артефакте `play-video`; из облачной сессии Claude артефакт не скачать, выпуск — можно): посмотреть кадры, ролик загрузить на YouTube с доступом по ссылке. Первый ролик — 14.12.2026, прогон 49400919222. Поменялся путь включения или уведомление — перезапустить и заменить ссылку в декларации.

## Декларация точной геолокации

Play Console → «Контент приложения» → «Разрешения на доступ к данным о местоположении». Функция — «Отслеживание в реальном времени». Обоснование (заполнено 14.12.2026):

> TachoGo is a working-time logbook for professional truck, bus and van drivers in the EU (Regulation (EC) 561/2006 and the AETR agreement). Its core feature, "Detect driving automatically", switches the driver's activity to "Driving" as soon as the vehicle starts moving and to "Other work" after the vehicle has been stationary for 3 minutes, the same way a tachograph does. The driver turns the feature on; it runs as a foreground service of type location with a persistent notification and can be turned off at any time in Settings.
>
> The detector needs the vehicle's speed and the exact moments it starts and stops, continuously, for the whole working day. ACCESS_COARSE_LOCATION is not enough: approximate location is only accurate to a few kilometres and updates rarely, so it cannot give the speed and cannot tell a moving vehicle from a stopped one (traffic jams, border queues, loading bays). A wrong start or stop time changes the driver's legal driving and break limits, which can lead to fines at roadside checks.
>
> The location button is not suitable either: it gives one-time access for a single user action, while driving has to be detected continuously without the driver touching the phone (drivers must not use the phone while driving).
>
> Location is processed only on the device and only speed is used. Coordinates are not stored, not shown and not sent anywhere.

**Точные будильники (если спросят):**

> Scheduled notifications warn the driver 15/30/60 minutes before the mandatory break and the end of the working day, and one minute after a legal limit is exceeded. A late warning can cause a legal infringement, so the alarm should fire on time, also in Doze. The app does not ask for this access: exact alarms are used where the system grants them (Android 12–13, or when the driver enables "Alarms & reminders" in the phone settings); otherwise the warnings are scheduled as inexact alarms.

## Политика конфиденциальности

Текст — `site/privacy/index.html`, на одной странице русский и английский. Адрес — `https://tachogo.eu/privacy/`: его вписать в Play Console, тот же адрес открывает приложение («Ещё» → «Политика конфиденциальности», `app/lib/core/config/app_links.dart`; русский интерфейс — русский текст, остальные — английский). Публикует workflow «Сайт» (`.github/workflows/site.yml`) на Railway после зелёного CI на `main`, вместе с файлом правил запретов `bans/v1.json` (`docs/domain/driving-bans.md`, «Обновление по сети»). Не юридический текст — в Фазе 7 его проверяет юрист.

До отправки в Play Console:
1. ~~Вписать ответственного за данные и почту для связи~~ — 14.10.2026: Maksim Rubanets, `support@tachogo.eu`, в обеих частях страницы. Заглушек `TODO` в политике быть не должно — проверяет тест (`app/test/config/app_links_test.dart`), workflow «Сайт» ещё и предупреждает. Тот же адрес — почта для связи на странице в Play Console.
2. Sentry → проект → Settings → Security & Privacy → «Prevent Storing of IP Addresses»; PostHog → Project settings → «Discard client IP data». Политика обещает, что IP-адрес не хранится.
3. Сайт на Railway: сервис, секрет `RAILWAY_TOKEN`, домен и DNS — `docs/site/README.md`, «Railway». Затем Actions → «Сайт» → «Run workflow» и проверить, что `https://tachogo.eu/privacy/` открывается без входа. Без сайта нет ни политики, ни файла правил запретов.

Домен — `tachogo.eu` (вопрос 11 PRD закрыт 14.10.2026). Если адрес сменится — новый в `app_links.dart` и Play Console, а старый оставить с переадресацией: установленные версии открывают его. Новая редакция — с датой на странице и вместе с Data safety, если меняется, что собирает приложение: покупки и сервер лицензий (Фаза 5), аккаунт (Фаза 6).
