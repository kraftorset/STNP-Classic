# STNP Classic

**Українська збірка Space Station 13 для BYOND** · [Стан перекладу](#стан-українського-перекладу) · [Збірка](#збірка) · [Локальна гра](#локальна-гра) · [Участь у розробці](.github/CONTRIBUTING.md)

На Лаваленді зміна Interdyne видобуває ресурси й готує вантаж до відправлення. У відкритому космосі екіпаж Deep Space 2 чекає на шатл. Обидві бази мають власні бюджети, а між ними курсує один вантажний корабель. Домовитися про рейс доведеться самим гравцям.

STNP Classic — самостійна редакція **Social-Troieshchyna National Party** з українським інтерфейсом. Проєкт розвиває механіки [SPLURT Station](https://github.com/SPLURT-Station/S.P.L.U.R.T-tg), Bubberstation і [/tg/station](https://github.com/tgstation/tgstation). Основні модулі ERP вилучено. Стандартний проєкт `tgstation.dme` збирає Classic без додаткових прапорців.

> **Статус — тестова версія.** Потрібна перевірка повного раунду з гравцями. Успадковані ресурси й тексти ще проходять перегляд.

## Стан українського перекладу

Українська вмикається за замовчуванням. У налаштуваннях персонажа виберіть **УКР** або **EN**. [Вибір мови зберігається у профілі](modular_zzplurt/code/localization/preferences.dm). Якщо для фрази в меню немає перекладу, гра показує англійський оригінал.

**Станом на 26 грудня 2026 року** у 1 738 із 1 777 предметів стартового спорядження є і українська назва, і опис (**97,8%**). У словнику панелі команд є всі 597 назв, які вдалося знайти у вихідному коді.

### Покриття за розділами

| Що перевірено | Записів із потрібним полем або прив’язкою | Частка |
| --- | ---: | ---: |
| [Стартове спорядження](tgui/packages/tgui/interfaces/PreferencesMenu/CharacterPreferences/loadout/loadout.uk.json) · назви | 1 767 із 1 777 | 99,4% |
| Стартове спорядження · описи | 1 748 із 1 777 | 98,4% |
| [Огляд предметів](modular_zzplurt/code/localization/loadout.generated.dm) · назви | 12 454 із 12 739 | 97,8% |
| Огляд предметів · описи | 11 599 із 12 739 | 91,1% |
| [Замовлення карго](tools/localization/cargo_uk.json) · назви | 662 із 674 | 98,2% |
| Замовлення карго · описи | 661 із 674 | 98,1% |
| [Тексти рис персонажа](tools/localization/quirks_dm_uk.json) · прив’язка до коду гри | 892 із 971 | 91,9% |
| [Панель команд](tools/localization/statpanel_uk.json) · назви, знайдені сканером | 597 із 597 | 100% |

**Єдиного відсотка для всієї гри поки немає.** Таблиця показує заповненість відомих каталогів Classic. Частина текстів повторюється в різних меню, а деякі повідомлення формуються під час гри. Наявність запису ще не гарантує, що переклад відображається в усіх ситуаціях.

<details>
<summary><strong>Інтерфейс, професії, чат і адміністрування — скільки текстів є у словниках</strong></summary>

Для цих розділів відомий розмір словників. Повну кількість фраз, які бачить гравець, ще не встановлено.

| Розділ | Записи в українських словниках |
| --- | ---: |
| [Налаштування персонажа](tgui/packages/tgui/interfaces/PreferencesMenu/uk.json) | 1 069 |
| [Професії та пов’язані з ними підписи](tgui/packages/tgui/interfaces/PreferencesMenu/jobs.uk.json) | 796 |
| [Вибір рис персонажа](tgui/packages/tgui/interfaces/PreferencesMenu/quirks.uk.json) | 531 |
| [Особистість персонажа](tgui/packages/tgui/interfaces/PreferencesMenu/personality.uk.json) | 137 |
| [Описи ігрових мов](tgui/packages/tgui/interfaces/PreferencesMenu/languageDescriptions.uk.json) | 45 |
| Меню стартового спорядження | 221 підпис |
| [Ігровий інтерфейс і повідомлення HUD](modular_zzplurt/code/localization/hud.generated.dm) | 1 407 |
| [Вікна TGUI](tgui/packages/tgui/) · банкомати, атмосфера, термінали та інші системи | 1 802 різні ключі у чотирьох словниках |
| [Програми NTOS](tgui/packages/tgui/ntosLabels.uk.json) | 118 |
| [Панель чату та її налаштування](tgui/packages/tgui-panel/stnpPhase51.uk.json) | 98 |
| [Вікно введення повідомлень і канали](tgui/packages/tgui-say/stnpPhase51.uk.json) | 20 |
| [Меню Esc](tgui/packages/tgui-escape-menu/stnpPhase51.uk.json) | 27 |
| [Панель стану](tools/localization/statpanel_uk.json) | 29 вкладок, 17 елементів інтерфейсу, 143 записи контролера MC |
| [Адміністрування](tgui/packages/tgui/adminUk.ts) | 404 підписи й 347 описів |

Окремо [редактори опрацювали 175 адміністративних фрагментів](tools/localization/admin_uk.json). Для 122 обрано переклад, 27 залишено без змін, 13 виключено, ще 13 потребують ручної роботи. Це рішення редакторів, тому їх не додаємо до кількості підписів у грі.

</details>

<details>
<summary><strong>Що залишилося перевірити й як відтворити підрахунок</strong></summary>

- У стартовому спорядженні бракує 10 назв і 29 описів. У каталозі огляду предметів незаповнені 285 назв і 1 140 описів. Для карго відповідні числа — 12 і 13. Треба звірити ці поля з оригіналом, адже опис є не в кожного предмета.
- Для 79 записів про риси персонажа скрипт не підтвердив жодного місця показу. Для решти він знайшов щонайменше одне. Меню вибору рис і повідомлення під час гри мають окремі словники.
- У вихідному словнику панелі є 599 назв команд. Сканер знайшов у коді 597 різних назв, і для кожної є запис. У [браузерній копії](html/statbrowser_uk.generated.js) залишилися чотири застарілі підписи. У підрахунок вони не входять.
- Для огляду предметів враховано типи без блоків `TESTING`. Для карго та HUD враховано записи, які потрапляють у [згенерований каталог Classic](modular_zzplurt/code/localization/hud.generated.dm). У TGUI об’єднано ключі файлів `stnpPhase51.uk.json`, `stnpPhase52.uk.json`, `stnpPhase53.uk.json` та `stnpPhase6.uk.json` з каталогу `tgui/packages/tgui/`.

Перевірки з кореня репозиторію виконуються без зовнішнього сервісу перекладу.

```bash
python3 tools/localization/hud_catalog.py --check
python3 tools/localization/quirks_dm.py --check
python3 tools/localization/statpanel_catalog.py --catalog tools/localization/statpanel_uk.json --check-coverage
```

[Інструменти локалізації](tools/localization/README.md) · [Словник термінів SS13](tools/localization/ss13.json) · [Перевірка перекладу адмінпанелі](tools/localization/ADMIN_UK.md)

</details>

**Знайшли помилку?** Відкрийте **Issues** і додайте текст або скриншот, назву вікна та дію, після якої з’явилося повідомлення. Якщо маєте варіант перекладу, запропонуйте його.

## Дві бази й один шатл

| | [Interdyne Frontier Base](modular_zzplurt/modules/interdyne/README.md) | [Deep Space 2](modular_zzplurt/modules/ds2/README.md) |
| --- | --- | --- |
| Де шукати | На поверхні Лаваленду | У відкритому космосі |
| Чим зайнятися | Виконувати контракти, експортувати товари, замовляти спорядження | Координувати екіпаж, приймати вантажі, розвивати технології Cybersun |
| Як зв’язатися | Через канал Interdyne | Через гарнітури Interdyne біля терміналів шатла |

Базу Persistence прибрали з Лаваленду, а екіпаж Синдикату перенесли на DS-2. Вантажний шатл Interdyne курсує між обома базами. Перед замовленням перевірте, з якого рахунку спишуть кошти — бюджети баз окремі.

## Персонаж і спорядження

- **[Qani-Laaca](modular_zzplurt/modules/cyberware/implants.dm)** на короткий час прискорює реакцію персонажа. Режим перевантаження дає сильніший ефект із ризиком передозування.
- **[Binyat](modular_zzplurt/modules/cyberware/implants.dm)** дає змогу дистанційно взаємодіяти з механізмами поблизу. [Умови отримання обох імплантів через дослідження, карго та Interdyne](modular_zzplurt/modules/cyberware/distribution.dm).
- **Гардероб** поповнили 20 [предметів одягу з Nova Sector та Fluffy Frontier](modular_zzplurt/modules/wardrobe/SOURCES.md). Їх можна вибрати в меню стартового спорядження персонажа.
- **Дефіцит тіньової енергії** — окрема негативна риса для тіньовиків.

## Перша зміна

Підключіться до сервера через [BYOND](https://www.byond.com/download/). У лобі відкрийте **Setup Character**, виберіть професію та стартове спорядження. Натисніть **Ready**, щоб почати разом з екіпажем. Якщо зміна вже триває, скористайтеся **Join Game**.

Профілі Classic зберігаються в `data/stnp-classic/player_saves/`. Для тестування використовуйте новий профіль.

## Збірка

Клонуйте репозиторій або розпакуйте архів і відкрийте його кореневу папку. Версії наведено в [dependencies.sh](dependencies.sh).

| Інструмент | Версія | Для чого потрібен |
| --- | --- | --- |
| BYOND | 516.1686 | DreamMaker і DreamDaemon |
| Bun | 1.3.5 | Збірка TGUI та запуск інструментів |
| [rust-g](https://github.com/tgstation/rust-g) | 6.2.0 | Нативні функції сервера |
| [dreamluau](https://github.com/tgstation/dreamluau) | 0.1.2 | Підтримка Luau |

**Linux.** Встановіть Git, Python 3.10+, Bun і BYOND. Додайте каталог з DreamMaker до `PATH` або задайте повний шлях до виконуваного файла в `DM_EXE`. Під час першої збірки потрібен доступ до мережі для завантаження залежностей.

```bash
./tools/build/build.sh build
```

**Windows.** Встановіть BYOND і запустіть [BUILD.bat](BUILD.bat) у корені проєкту. Докладніше про цілі збірки читайте в [документації інструментів](tools/build/README.md).

Після успішної збірки перевірте наявність `tgstation.dmb`, `tgstation.rsc` і `tgui/public/tgui.bundle.js`. Залиште їх у дереві проєкту поруч із мапами, ресурсами та конфігурацією.

## Локальна гра

1. Для Linux розмістіть сумісні з BYOND `librust_g.so` і `libdreamluau.so` у корені проєкту. На Windows використовуйте відповідні DLL.
2. Залиште SQL і зовнішні інтеграції вимкненими. Локальні зміни параметрів зберігайте у `config/dev_overrides.txt`.
3. Відкрийте `tgstation.dmb` у DreamDaemon на вільному порту, наприклад `1337`. Для локальної гри обмежте доступ до порту на своєму комп’ютері.
4. Дочекайтеся повідомлень `Edition: STNP Classic` та `Initializations complete`. У клієнті BYOND відкрийте `byond://127.0.0.1:1337`.

## Перевірка змін

Для перевірки збереження персонажів, мови інтерфейсу та доступних взаємодій зберіть тестовий світ в окремій копії проєкту.

```bash
./tools/build/build.sh build -DUNIT_TESTS -DSTNP_REGRESSION_TESTS
```

Запустіть тестовий світ і перевірте результати `stnp_edition_boundary` та `stnp_edition_profile` у `data/unit_tests.json`. Для звичайної гри використовуйте збірку без тестових прапорців.

Якщо знайшли помилку, відкрийте **Issues**. Додайте версію BYOND, кроки відтворення й очікуваний результат. Приберіть із журналів особисті дані та ключі доступу.

## Контриб’ютори STNP

- [@kraftorset](https://github.com/kraftorset) — розробка збірки та підтримка інфраструктури.

## Авторство й ліцензії

Дякуємо учасникам /tg/station, Skyrat, Bubberstation, SPLURT Station, Fluffy Frontier, Nova Sector і BeeStation. Джерела портів та авторів ресурсів зазначено в документації [Interdyne](modular_zzplurt/modules/interdyne/README.md), [DS-2](modular_zzplurt/modules/ds2/README.md) і [гардероба](modular_zzplurt/modules/wardrobe/SOURCES.md).

- Код після [коміту /tg/station від 31 грудня 2014 року](https://github.com/tgstation/tgstation/commit/333c566b88108de218d882840e61928a9b759d8f) поширюється за [GNU AGPL v3](LICENSE), раніший код — за [GNU GPL v3](GPLv3.txt). Це стосується й інструментів, якщо в їхній документації не зазначено інше.
- Для TGS DMAPI діє [ліцензія MIT](code/modules/tgs/LICENSE). Див. також [визначення TGS](code/__DEFINES/tgs.dm).
- Графіка, звуки та інші ресурси поширюються за [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/), якщо не зазначено інше.
