# STNP Classic

**Українська збірка Space Station 13 для BYOND** · [Збірка](#збірка) · [Локальна гра](#локальна-гра) · [Участь у розробці](.github/CONTRIBUTING.md)

На Лаваленді зміна Interdyne видобуває ресурси й готує вантаж до відправлення. У відкритому космосі екіпаж Deep Space 2 чекає на шатл. Обидві бази мають власні бюджети, а між ними курсує один вантажний корабель. Домовитися про рейс доведеться самим гравцям.

STNP Classic — самостійна редакція **Social-Troieshchyna National Party** з українським інтерфейсом. Проєкт розвиває механіки [SPLURT Station](https://github.com/SPLURT-Station/S.P.L.U.R.T-tg), Bubberstation і [/tg/station](https://github.com/tgstation/tgstation). Основні модулі ERP вилучено. Стандартний проєкт `tgstation.dme` збирає Classic без додаткових прапорців.

> **Статус — тестова версія.** Потрібна перевірка повного раунду з гравцями. Успадковані ресурси й тексти ще проходять перегляд.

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
