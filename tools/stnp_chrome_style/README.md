# Chrome & Style

У candidates.csv збережено початковий відбір для STNP ad779c38ba3. У гру додано W01–W55, C01 і C02. Решта ідентифікаторів стосується лише відбору.

## Гардероб

У лоадауті є 27 речей Aurora, 23 Paradise, 3 Fluffy та 2 Nova. W03–W05 доступні ролям СБ. Одяг косметичний, без додаткових доступів, броні чи кишень. [Джерела графіки](../../modular_zzplurt/modules/wardrobe/CHROME.md).

Для перевірки three_view_sha256 з'єднайте кадри SOUTH, EAST, NORTH без манекена у смугу RGBA 96×32 та обчисліть SHA-256 сирих пікселів. Назви станів у chrome_mob.dmi та chrome_obj.dmi відповідають ID малими літерами.

## Кібернетика

| Імплант | Вузол R&D | Карго у кратних CARGO_CRATE_VALUE | Інтердайн у кратних CARGO_CRATE_VALUE |
|---|---|---|---|
| C01 Burrower | mining | 10 | 8 |
| C02 Tunneler | mining_adv | 20 | 16 |

Обидва креслення також входять до вузла interdyne. Імплант встановлюється хірургічно в будь-яку руку. Для обох моделей використовується спільне кріплення Nova.

### Mantis Blade

Є чинний шлях Cybernetic Implants → Combat Implants → Mantis Blade Implant. У modular_zubbers/code/modules/research/techweb/all_nodes.dm вузол додає cyberimp_mantis. Дизайн у modular_skyrat/modules/implants/code/medical_designs.dm має MECHFAB, DEPARTMENT_BITFLAG_SECURITY і build_path /obj/item/organ/cyberimp/arm/toolkit/armblade. Імплант називається arm blade implant. Перед дублюванням перевірити доступність на конкретному мехфабрикаторі після дослідження й синхронізації. Фактичний друк не перевіряли.

## Перевірка відбору

Запустити python3 tools/stnp_chrome_style/check.py з кореня репозиторію. Аргументом можна передати текстовий файл ID, експортований із примірки. Перевірка працює без мережі й виявляє повтори або невідомі ID. Шляхи предметів належать донорам.
