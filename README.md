<p align="center">
  <img src=".github/images/classic.svg" width="100%" alt="STNP Classic · Space Station 13">
</p>

<p align="center"><strong>Українська</strong> · <a href="README.en.md">English</a></p>

<h1 align="center">STNP Classic</h1>

<p align="center"><strong>Українська збірка Space Station 13 на BYOND</strong><br>Social-Troieshchyna National Party</p>

<p align="center">
  <a href="dependencies.sh"><img alt="BYOND 516.1686" src="https://img.shields.io/badge/BYOND-516.1686-245687"></a>
  <a href="https://github.com/kraftorset/STNP-Classic/tree/main"><img alt="Classic test build" src="https://img.shields.io/badge/Classic-test_build-d69c35"></a>
  <a href="LICENSE"><img alt="AGPL v3" src="https://img.shields.io/badge/code-AGPL_v3-416978"></a>
  <a href="https://github.com/kraftorset/STNP-Classic/commits/main/"><img alt="Latest commit" src="https://img.shields.io/github/last-commit/kraftorset/STNP-Classic"></a>
</p>

<p align="center"><a href="https://github.com/kraftorset/STNP-Classic/archive/refs/heads/main.zip"><strong>Завантажити код</strong></a> · <a href="#перша-зміна">Перша зміна</a> · <a href="#стан-українського-перекладу">Переклад</a> · <a href="#план-розвитку">План розвитку</a> · <a href="#збірка">Збірка</a> · <a href="#спільнота">Спільнота</a></p>

> [!IMPORTANT]
> **Тестова версія · Частковий переклад.** Меню й чимало описів доступні українською. Стіни, підлога, шлюзи та інші об’єкти станції досі мають англійські назви. Повний раунд із гравцями ще треба перевірити.

## Дві бази й один шатл

На Лаваленді шахтарі Interdyne готують вантаж. У відкритому космосі екіпаж Deep Space 2 чекає на постачання. Між базами курсує один шатл, тож перш ніж оформити замовлення, узгодьте рейс по радіо й перевірте, з чийого бюджету підуть гроші.

| | <img src=".github/images/interdyne.svg" width="28" alt=""> <br> [Interdyne Frontier Base](modular_zzplurt/modules/interdyne/README.md) | <img src=".github/images/ds2.svg" width="28" alt=""> <br> [Deep Space 2](modular_zzplurt/modules/ds2/README.md) |
| --- | --- | --- |
| Де шукати | На поверхні Лаваленду | У відкритому космосі |
| Чим зайнятися | Виконувати контракти, експортувати товари, замовляти спорядження | Координувати екіпаж, приймати вантажі, розвивати технології Cybersun |
| Як зв’язатися | Через канал Interdyne | Через гарнітури Interdyne біля терміналів шатла |

### Що взяти на зміну

- **[Qani-Laaca](modular_zzplurt/modules/cyberware/implants.dm)** на короткий час прискорює реакцію персонажа. Режим перевантаження дає сильніший ефект із ризиком передозування.
- **[Binyat](modular_zzplurt/modules/cyberware/implants.dm)** дає змогу дистанційно взаємодіяти з механізмами поблизу. [Умови отримання обох імплантів через дослідження, карго та Interdyne](modular_zzplurt/modules/cyberware/distribution.dm).
- **Гардероб** поповнили 20 [предметів одягу з Nova Sector та Fluffy Frontier](modular_zzplurt/modules/wardrobe/SOURCES.md). Їх можна вибрати в меню стартового спорядження персонажа.
- **Дефіцит тіньової енергії** — окрема негативна риса для тіньовиків.

## Перша зміна

1. Встановіть [BYOND](https://www.byond.com/download/) і підключіться до сервера Classic. Для власного сервера перейдіть до [інструкції зі збірки](#збірка).
2. У лобі відкрийте **Setup Character**, виберіть професію та стартове спорядження. У налаштуваннях перемикайте мову кнопками **УКР** і **EN**.
3. Натисніть **Ready**, щоб почати разом з екіпажем, або **Join Game**, щоб приєднатися до поточної зміни.

## Стан українського перекладу

Українська вмикається за замовчуванням. [Вибір мови зберігається у профілі](modular_zzplurt/code/localization/preferences.dm). Якщо перекладу бракує, у меню з’являється англійський оригінал.

**Що ще англійською?** Під час огляду [стіни](code/game/turfs/closed/walls.dm#L1-L3) ви побачите `wall` та опис *A huge chunk of iron used to separate rooms.* Схожа ситуація з вікнами, меблями, автоматами й комп’ютерами. Навіть якщо меню термінала українською, назва самого термінала може залишатися англійською.

**Перевірка від 26 грудня 2026 року.** Ми зіставили назви й описи з коду зі [словником огляду предметів](modular_zzplurt/code/localization/loadout.generated.dm) та [перекладами об’єктів](modular_zzplurt/code/localization/quirks.generated.dm). Нуль означає, що для перевірених назв у цих словниках немає збігів.

| Поле | У коді | У словнику | Бракує | Покриття |
| --- | ---: | ---: | ---: | --- |
| Назви предметів | 13 374 | 9 803 | **3 571** | ![73,3%](.github/images/names.svg) 73,3% |
| Описи предметів | 10 396 | 7 707 | **2 689** | ![74,1%](.github/images/descriptions.svg) 74,1% |
| Назви стін | 39 | 0 | **39** | ![0%](.github/images/environment.svg) 0% |
| Назви підлог | 196 | 0 | **196** | ![0%](.github/images/environment.svg) 0% |
| Назви шлюзів | 78 | 0 | **78** | ![0%](.github/images/environment.svg) 0% |

Враховано лише поля, явно задані в коді. **Загальний відсоток перекладу гри невідомий.**

<details>
<summary><strong>Оточення станції · стіни, підлога, меблі й техніка</strong></summary>

Для наведених нижче типів не знайдено українського відповідника у словниках стандартного огляду. Числа показують кількість типів об’єктів, а не кількість унікальних фраз або об’єктів на конкретній мапі.

| Об’єкти | Без перекладу назви | Без перекладу опису |
| --- | ---: | ---: |
| Стіни | 39 із 39 | 39 із 39 |
| Підлоги | 196 із 196 | 101 з 101 |
| Шлюзи | 78 із 78 | 5 із 5 |
| Вікна | 23 із 23 | 16 із 16 |
| Столи | 17 із 17 | 18 із 18 |
| Стільці та крісла | 30 із 30 | 23 із 23 |
| Торгові автомати | 87 із 87 | 81 із 81 |
| Стаціонарні комп’ютери | 254 із 254 | 185 з 185 |

У файлах DM, підключених через [tgstation.dme](tgstation.dme), рахували типи з прямо заданим однорядковим англійським полем `name` або `desc` без підстановок. Назви й описи рахували окремо, тому кількість типів у двох колонках може відрізнятися. Один тип враховано один раз на поле.

[Стандартний огляд](modular_zzplurt/code/localization/loadout.dm) шукає предмети за точним шляхом типу. Для оточення додатково перевірили [словник полів об’єктів](modular_zzplurt/code/localization/quirks.generated.dm). Успадковані поля, динамічні повідомлення, власні обробники огляду та зміни назв під час раунду потребують окремої перевірки. Статичний аналіз не показує частоту появи тексту в грі.

</details>

<details>
<summary><strong>Заповненість словників · спорядження, карго, риси та команди</strong></summary>

**Відсотки нижче показують заповненість окремих каталогів.** Наприклад, 97,8% у рядку назв предметів означає, що назву мають 12 454 із 12 739 записів, уже доданих до словника. Предмети, які до нього взагалі не потрапили, у цьому розрахунку відсутні.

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

Частина текстів повторюється в різних меню, а деякі повідомлення формуються під час гри. Наявність запису ще не гарантує, що переклад відображається в усіх ситуаціях.

</details>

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

- У стартовому спорядженні бракує 10 назв і 29 описів. Серед уже внесених до каталогу огляду записів бракує 285 назв і 1 140 описів. Для карго відповідні числа — 12 і 13. Треба звірити ці поля з оригіналом, адже опис є не в кожного предмета.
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

Помітили неточність? [Повідомте про помилку перекладу](https://github.com/kraftorset/STNP-Classic/issues/new). Додайте оригінальний текст, назву вікна та дію, після якої з’явилося повідомлення.

## План розвитку

- [x] Відокремити Classic у власний репозиторій і налаштувати окреме збереження персонажів.
- [x] Додати перемикання УКР / EN та перевірки профілів.
- [ ] Перекласти базове оточення станції, починаючи зі стін, підлоги й шлюзів.
- [ ] Перевірити в грі назви та описи предметів, яких бракує в словнику.
- [ ] Завершити перегляд успадкованих ресурсів і провести повний тестовий раунд із гравцями.

**Історія змін** · [Перша публічна збірка](https://github.com/kraftorset/STNP-Classic/commit/a45020c1) · [Аудит перекладу](https://github.com/kraftorset/STNP-Classic/commit/b6693bd3) · [Усі коміти](https://github.com/kraftorset/STNP-Classic/commits/main/)

## Збірка

Спрощена схема походження · [/tg/station](https://github.com/tgstation/tgstation) → [Bubberstation](https://github.com/Bubberstation/Bubberstation) → [SPLURT Station](https://github.com/SPLURT-Station/S.P.L.U.R.T-tg) → **STNP Classic**

Classic збирається як самостійна редакція. Основні модулі ERP вилучено. Файл `tgstation.dme` збирає Classic без додаткових прапорців.

[Завантажте ZIP](https://github.com/kraftorset/STNP-Classic/archive/refs/heads/main.zip) або клонуйте репозиторій.

```bash
git clone https://github.com/kraftorset/STNP-Classic.git
cd STNP-Classic
```

Версії залежностей зафіксовано в [dependencies.sh](dependencies.sh).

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

Профілі Classic зберігаються в `data/stnp-classic/player_saves/`. Для тестування використовуйте новий профіль.

## Спільнота

**Дякуємо всій спільноті СТНП!** І тим, хто на першій зміні шукав, як відчинити шлюз, і тим, хто зупинився й показав. Усім, хто відіграє ролі, організовує зміни, тестує збірку, перекладає, малює, пише код або просто приходить пограти з друзями.

Саме завдяки вам у кожної зміни є своя історія. Побачимось на станції!

### Як долучитися

[Правила внесення змін](.github/CONTRIBUTING.md) · [Повідомити про помилку](https://github.com/kraftorset/STNP-Classic/issues/new) · [Запити на злиття](https://github.com/kraftorset/STNP-Classic/pulls)

<details>
<summary><strong>Як запустити тести персонажа й локалізації</strong></summary>

Для перевірки збереження персонажів, мови інтерфейсу та доступних взаємодій зберіть тестовий світ в окремій копії проєкту.

```bash
./tools/build/build.sh build -DUNIT_TESTS -DSTNP_REGRESSION_TESTS
```

Запустіть тестовий світ і перевірте результати `stnp_edition_boundary` та `stnp_edition_profile` у `data/unit_tests.json`. Для звичайної гри використовуйте збірку без тестових прапорців.

</details>

У звіті вкажіть версію BYOND, кроки відтворення й очікуваний результат. Приберіть із журналів особисті дані та ключі доступу.

[@kraftorset](https://github.com/kraftorset) — розробка збірки та підтримка інфраструктури.

## Авторство й ліцензії

Дякуємо учасникам /tg/station, Skyrat, Bubberstation, SPLURT Station, Fluffy Frontier, Nova Sector і BeeStation. Джерела портів та авторів ресурсів зазначено в документації [Interdyne](modular_zzplurt/modules/interdyne/README.md), [DS-2](modular_zzplurt/modules/ds2/README.md) і [гардероба](modular_zzplurt/modules/wardrobe/SOURCES.md).

- Код після [коміту /tg/station від 31 грудня 2014 року](https://github.com/tgstation/tgstation/commit/333c566b88108de218d882840e61928a9b759d8f) поширюється за [GNU AGPL v3](LICENSE), раніший код — за [GNU GPL v3](GPLv3.txt). Це стосується й інструментів, якщо в їхній документації не зазначено інше.
- Для TGS DMAPI діє [ліцензія MIT](code/modules/tgs/LICENSE). Див. також [визначення TGS](code/__DEFINES/tgs.dm).
- Графіка, звуки та інші ресурси поширюються за [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/), якщо не зазначено інше.
