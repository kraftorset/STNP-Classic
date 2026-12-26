<p align="center">
  <img src=".github/images/classic.svg" width="100%" alt="STNP Classic · Space Station 13">
</p>

<p align="center"><a href="README.md">Українська</a> · <strong>English</strong></p>

<h1 align="center">STNP Classic</h1>

<p align="center"><strong>A Ukrainian Space Station 13 codebase for BYOND</strong><br>Social-Troieshchyna National Party</p>

<p align="center">
  <a href="dependencies.sh"><img alt="BYOND 516.1686" src="https://img.shields.io/badge/BYOND-516.1686-245687"></a>
  <a href="https://github.com/kraftorset/STNP-Classic/tree/main"><img alt="Classic test build" src="https://img.shields.io/badge/Classic-test_build-d69c35"></a>
  <a href="LICENSE"><img alt="AGPL v3" src="https://img.shields.io/badge/code-AGPL_v3-416978"></a>
  <a href="https://github.com/kraftorset/STNP-Classic/commits/main/"><img alt="Latest commit" src="https://img.shields.io/github/last-commit/kraftorset/STNP-Classic"></a>
</p>

<p align="center"><a href="https://github.com/kraftorset/STNP-Classic/archive/refs/heads/main.zip"><strong>Source ZIP</strong></a> · <a href="#first-shift">First shift</a> · <a href="#ukrainian-translation">Translation</a> · <a href="#roadmap">Roadmap</a> · <a href="#build">Build</a> · <a href="#community">Community</a></p>

> [!IMPORTANT]
> **Test build · Partial Ukrainian translation.** Menus and many item descriptions are available in Ukrainian. Much of the station itself still uses English. A full multiplayer round remains on the test checklist.

## Two bases, one shuttle

Interdyne miners on Lavaland have a shipment ready. Deep Space 2 is waiting for supplies in orbit. The two crews share a cargo shuttle but have separate budgets. Get on the radio before placing an order and make sure the right account is paying for it.

| | <img src=".github/images/interdyne.svg" width="28" alt=""> <br> [Interdyne Frontier Base](modular_zzplurt/modules/interdyne/README.md) | <img src=".github/images/ds2.svg" width="28" alt=""> <br> [Deep Space 2](modular_zzplurt/modules/ds2/README.md) |
| --- | --- | --- |
| Location | Lavaland surface | Deep space |
| Work | Fulfill contracts, export goods and order equipment | Coordinate the crew, receive cargo and research Cybersun technology |
| Radio | Interdyne channel | Interdyne headsets near the shuttle terminals |

### Gear and character options

- [Qani-Laaca](modular_zzplurt/modules/cyberware/implants.dm) briefly boosts reaction speed. Overdrive increases the effect at the risk of an overdose.
- [Binyat](modular_zzplurt/modules/cyberware/implants.dm) lets you operate nearby machinery remotely. See [how to obtain both implants](modular_zzplurt/modules/cyberware/distribution.dm).
- Choose from [20 additional wardrobe items](modular_zzplurt/modules/wardrobe/SOURCES.md) from Nova Sector and Fluffy Frontier.
- Shadow characters can take the negative quirk Shadow Energy Deficit.

## First shift

1. Install [BYOND](https://www.byond.com/download/) and connect to a Classic server. To host your own, follow the [build instructions](#build).
2. Open **Setup Character** in the lobby, select your job and choose a loadout. Use **EN** for English or **УКР** for Ukrainian.
3. Select **Ready** before round start or **Join Game** to join an ongoing shift.

## Ukrainian translation

Ukrainian is the default. [Your language choice is saved in your profile](modular_zzplurt/code/localization/preferences.dm). Missing menu translations fall back to English.

A translated control panel can still belong to a machine with an English name. Even a [standard wall](code/game/turfs/closed/walls.dm#L1-L3) displays its original English description.

**Source audit · 26 December 2026.** These figures compare explicit fields in the code with the [item](modular_zzplurt/code/localization/loadout.generated.dm) and [object](modular_zzplurt/code/localization/quirks.generated.dm) dictionaries.

| Field | In source | In catalog | Missing | Coverage |
| --- | ---: | ---: | ---: | --- |
| Item names | 13 374 | 9 803 | **3 571** | ![73.3%](.github/images/names.svg) 73.3% |
| Item descriptions | 10 396 | 7 707 | **2 689** | ![74.1%](.github/images/descriptions.svg) 74.1% |
| Wall names | 39 | 0 | **39** | ![0%](.github/images/environment.svg) 0% |
| Floor names | 196 | 0 | **196** | ![0%](.github/images/environment.svg) 0% |
| Airlock names | 78 | 0 | **78** | ![0%](.github/images/environment.svg) 0% |

These figures cover the sampled fields only. Inherited text, dynamic messages and custom examine handlers need separate checks. Overall game translation coverage is unknown.

<details>
<summary>More translation data and verification</summary>

The starting loadout catalog contains names for 1,767 of 1,777 entries and descriptions for 1,748. A total of 892 out of 971 quirk text entries have at least one display binding. The stat panel dictionary contains all 597 distinct command labels found by the scanner.

Catalog completeness excludes missing objects. For example, 97.8% of existing item catalog records have a name, while only 73.3% of the sampled item types in the source have a matching name record. See the [full Ukrainian audit](README.md#стан-українського-перекладу) for furniture, machines, UI catalogs and remaining gaps.

```bash
python3 tools/localization/hud_catalog.py --check
python3 tools/localization/quirks_dm.py --check
python3 tools/localization/statpanel_catalog.py --catalog tools/localization/statpanel_uk.json --check-coverage
```

</details>

## Roadmap

- [x] Separate Classic into its own repository with isolated character saves.
- [x] Add Ukrainian and English language selection and profile tests.
- [ ] Translate station surroundings, starting with walls, floors and airlocks.
- [ ] Check missing item names and descriptions in game.
- [ ] Finish reviewing inherited assets and play a full multiplayer test round.

**History** · [Initial public build](https://github.com/kraftorset/STNP-Classic/commit/a45020c1) · [Translation audit](https://github.com/kraftorset/STNP-Classic/commit/b6693bd3) · [All commits](https://github.com/kraftorset/STNP-Classic/commits/main/)

## Build

Classic is a standalone codebase derived from [SPLURT Station](https://github.com/SPLURT-Station/S.P.L.U.R.T-tg), [Bubberstation](https://github.com/Bubberstation/Bubberstation) and [/tg/station](https://github.com/tgstation/tgstation). The main ERP modules have been removed. The default `tgstation.dme` builds Classic.

[Download the source ZIP](https://github.com/kraftorset/STNP-Classic/archive/refs/heads/main.zip) or clone the repository.

```bash
git clone https://github.com/kraftorset/STNP-Classic.git
cd STNP-Classic
```

See [dependencies.sh](dependencies.sh) for pinned versions.

| Dependency | Version | Purpose |
| --- | --- | --- |
| BYOND | 516.1686 | DreamMaker and DreamDaemon |
| Bun | 1.3.5 | TGUI and build tools |
| [rust-g](https://github.com/tgstation/rust-g) | 6.2.0 | Native server functions |
| [dreamluau](https://github.com/tgstation/dreamluau) | 0.1.2 | Luau support |

**Linux.** Install Git, Python 3.10+, Bun and BYOND. Put DreamMaker on your `PATH` or set `DM_EXE` to its absolute path. The first build downloads dependencies.

```bash
./tools/build/build.sh build
```

**Windows.** Install BYOND and run [BUILD.bat](BUILD.bat) from the repository root. See [build targets](tools/build/README.md).

Keep `tgstation.dmb`, `tgstation.rsc` and `tgui/public/tgui.bundle.js` in the project tree alongside maps, assets and configuration.

## Local play

1. On Linux, place BYOND-compatible `librust_g.so` and `libdreamluau.so` in the project root. Use the corresponding DLLs on Windows.
2. Leave SQL and external integrations disabled. Keep local settings in `config/dev_overrides.txt`.
3. Open `tgstation.dmb` in DreamDaemon on an available port such as `1337`. Restrict access to your own computer for local play.
4. Wait for `Edition: STNP Classic` and `Initializations complete`, then open `byond://127.0.0.1:1337` in BYOND.

Classic profiles live in `data/stnp-classic/player_saves/`. Use a fresh profile for testing.

## Community

**Thank you to the entire STNP community!** To everyone who spent their first shift figuring out how to open an airlock, and everyone who stopped to show them how. To the players, round organizers, testers, translators, artists, developers and friends who make each shift a story worth telling. See you on the station!

[Contribution guide](.github/CONTRIBUTING.md) · [Report an issue](https://github.com/kraftorset/STNP-Classic/issues/new) · [Pull requests](https://github.com/kraftorset/STNP-Classic/pulls)

Include your BYOND version, reproduction steps and expected behavior. Remove personal data and credentials from logs.

<details>
<summary>Run profile and localization tests</summary>

Build a separate test world from a clean copy.

```bash
./tools/build/build.sh build -DUNIT_TESTS -DSTNP_REGRESSION_TESTS
```

Start the test world and check `stnp_edition_boundary` and `stnp_edition_profile` in `data/unit_tests.json`. For normal play, build without test flags.

</details>

[@kraftorset](https://github.com/kraftorset) maintains the codebase and infrastructure.

## Credits and licenses

Thanks to contributors from /tg/station, Skyrat, Bubberstation, SPLURT Station, Fluffy Frontier, Nova Sector and BeeStation. See the [Interdyne](modular_zzplurt/modules/interdyne/README.md), [DS-2](modular_zzplurt/modules/ds2/README.md) and [wardrobe](modular_zzplurt/modules/wardrobe/SOURCES.md) credits.

- Code after the [/tg/station commit of December 31, 2014](https://github.com/tgstation/tgstation/commit/333c566b88108de218d882840e61928a9b759d8f) is under [GNU AGPL v3](LICENSE). Earlier code is under [GNU GPL v3](GPLv3.txt). This also covers tools unless otherwise specified.
- TGS DMAPI uses the [MIT license](code/modules/tgs/LICENSE). See [TGS definitions](code/__DEFINES/tgs.dm).
- Art, sound and other assets are under [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) unless otherwise noted.
