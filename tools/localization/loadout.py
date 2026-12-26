"""Inventory and generate Phase 4 localization from the DME's active loadout types."""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path
import re

from batches import batch
from quirks_dm import normalized_literal, string_end

ROOT = Path(__file__).resolve().parents[2]
HEADER = re.compile(r"(?m)^(/(?:atom|obj|datum)(?:/\w+)*)/?[ \t]*(?://[^\n]*)?$")
FIELD = re.compile(
    r"(?m)^[\t ](?:var/(?:[\w/]+/)?)?"
    r"(name|desc|preview_name|new_name|group|item_path|type_to_generate|abstract_type|parent_type|"
    r"category_name|required_holiday|required_season|reskin_datum|allow_all_subtypes_in_loadout)\s*=(?!=)[ \t]*"
)
BODY_END = re.compile(r"(?m)^\S")
ITEM_PROC = re.compile(r"(?m)^(/obj/item(?:/\w+)*)/(?:proc/)?\w+\(")
ATTACHED_SKIN = re.compile(r"AddComponent\(\s*/datum/component/reskinable_item\s*,\s*(/datum/atom_skin(?:/\w+)+)")
BLOCK_SCAN = re.compile(r'/\*|\*/')
LEX = re.compile(r'//|/\*|\{"|"|\'')
TRACK = ("/atom", "/obj", "/datum/loadout_", "/datum/atom_skin", "/datum/sprite_accessory")
NOT_INCLUDE = ("_maps/", "code/modules/unit_tests/")
ESCAPE = re.compile(r'\\(improper\b ?|proper\b ?|n|r|t|["\\\[\]])')
ESCAPES = {"n": "\n", "r": "\r", "t": "\t", '"': '"', "\\": "\\", "[": "[", "]": "]"}

def active_source(source):
    """Mask comments, retaining offsets and strings including embedded DM expressions."""
    masked = list(source)
    position = 0
    while match := LEX.search(source, position):
        start, position = match.span()
        if match[0] == "//":
            end = source.find("\n", position)
            position = len(source) if end < 0 else end
        elif match[0] == "/*":
            depth = 1
            for token in BLOCK_SCAN.finditer(source, position):
                depth += 1 if token[0] == "/*" else -1
                if not depth:
                    position = token.end()
                    break
            else:
                position = len(source)
        else:
            closing = '"}' if match[0] == '{"' else match[0]
            position = string_end(source, position, closing) + len(closing)
            continue
        for index in range(start, position):
            if source[index] != "\n":
                masked[index] = " "
    return "".join(masked)


def literal(source, offset):
    if source.startswith('{"', offset):
        return normalized_literal(source[offset + 2:string_end(source, offset + 2, '"}')])
    if source.startswith('"', offset):
        return normalized_literal(source[offset + 1:string_end(source, offset + 1)])
    return None


def read_fields(root):
    dme = (root / "tgstation.dme").read_text(encoding="utf-8")
    fields = defaultdict(dict)
    for include in re.findall(r'(?m)^#include "([^"]+\.dm)"', dme):
        path = include.replace("\\", "/")
        if path.startswith(NOT_INCLUDE):
            continue
        source = (root / path).read_text(encoding="utf-8", errors="replace")
        if not any(key in source for key in TRACK):
            continue
        try:
            source = active_source(source)
        except ValueError as error:
            raise ValueError(f"{path}: {error}") from error
        if "/datum/component/reskinable_item" in source:
            proc_matches = list(ITEM_PROC.finditer(source))
            for number, proc in enumerate(proc_matches):
                next_proc = proc_matches[number + 1].start() if number + 1 < len(proc_matches) else len(source)
                body_end = BODY_END.search(source, source.find("\n", proc.start()) + 1)
                end = min(next_proc, body_end.start()) if body_end else next_proc
                detected = ATTACHED_SKIN.findall(source[proc.end():end])
                if detected:
                    carried = fields[proc[1]].get("attached_skin", ((), path))[0]
                    fields[proc[1]]["attached_skin"] = (*carried, *detected), path
        for header in HEADER.finditer(source):
            owner = header[1]
            if not owner.startswith(TRACK):
                continue
            body = BODY_END.search(source, header.end() + 1)
            end = body.start() if body else len(source)
            for assignment in FIELD.finditer(source, header.end(), end):
                value = literal(source, assignment.end())
                if value is not None:
                    value = ESCAPE.sub(lambda m: ESCAPES.get(m[1], ""), value)
                else:
                    value = source[assignment.end():end].split("\n", 1)[0].strip()
                    if not re.fullmatch(r"(?:/[\w/]+|[A-Z][A-Z_0-9]*|null|TRUE|FALSE|0|1)", value):
                        value = None
                fields[owner][assignment[1]] = value, path
            fields[owner]
    return fields


def resolve(fields, owner, field):
    visited = set()
    while owner and owner not in visited:
        visited.add(owner)
        own = fields.get(owner, {})
        if field in own:
            return own[field]
        owner = own.get("parent_type", (None,))[0] or owner.rpartition("/")[0]
    return None, ""


def menu_group(category):
    if category in {"Uniform", "Suits", "Underwear", "Undershirts", "Socks"}:
        return "clothing"
    if category in {"Shoes", "Head", "Masks", "Accessory", "Ears", "Glasses", "Neck", "Gloves", "Belts"}:
        return "accessories"
    return "equipment"


def extract(root):
    fields = read_fields(root)
    categories = {
        owner: (resolve(fields, owner, "type_to_generate")[0], resolve(fields, owner, "category_name")[0])
        for owner in fields if owner.startswith("/datum/loadout_category/")
    }
    records, sightings, skin_roots = [], set(), set()

    def add(scope, owner, field, raw, file, category, item_path="", active=True):
        if not raw or not re.search(r"[A-Za-z]", raw) or not file:
            return
        records.append({
            "scope": scope, "owner": owner, "item_path": item_path, "field": field,
            "source": raw, "path": file, "category": category, "active": active,
        })

    for owner, own in sorted(fields.items()):
        if not owner.startswith("/datum/loadout_item/"):
            continue
        item_path, _ = resolve(fields, owner, "item_path")
        abstract, _ = resolve(fields, owner, "abstract_type")
        if not item_path or not item_path.startswith("/obj/item/") or owner == abstract:
            continue
        for category_type, (base_type, category) in categories.items():
            if not base_type or not (owner == base_type or owner.startswith(base_type + "/")):
                continue
            sightings.add((category_type, owner, item_path))
            explicit_skin, _ = resolve(fields, owner, "reskin_datum")
            if explicit_skin and explicit_skin.startswith("/datum/atom_skin/"):
                skin_roots.add(explicit_skin)
            else:
                inherited_skin, _ = resolve(fields, item_path, "attached_skin")
                skin_roots.update(inherited_skin or ())
            name, path = resolve(fields, owner, "name")
            item_name, item_name_path = resolve(fields, item_path, "name")
            description, desc_path = resolve(fields, item_path, "desc")
            group, group_path = resolve(fields, owner, "group")
            if name in (None, "null"):
                name, path = item_name, item_name_path
            add("item", owner, "name", name, path, category, item_path)
            add("item", owner, "desc", description, desc_path, category, item_path)
            add("examine", item_path, "name", item_name, item_name_path, category, item_path)
            if group not in (None, "null"):
                add("label", "group", "group", group, group_path, category)
            break

    for owner, (_, category) in categories.items():
        add("label", "category", "category", category, resolve(fields, owner, "category_name")[1], category)

    for owner, own in sorted(fields.items()):
        if owner.startswith("/datum/atom_skin/"):
            available = any(
                owner.startswith(base + "/") and (
                    owner.count("/") == base.count("/") + 1
                    or resolve(fields, base, "allow_all_subtypes_in_loadout")[0] in {"1", "TRUE"}
                )
                for base in skin_roots
            )
            for field in ("name", "preview_name", "new_name"):
                if field in own and own[field][0] != "null":
                    value, path = own[field]
                    add("skin", owner, field, value, path, "Reskin",
                        active=available and not (value or "").startswith("RESKIN_"))
        if owner.startswith(("/datum/sprite_accessory/underwear/", "/datum/sprite_accessory/undershirt/",
                             "/datum/sprite_accessory/socks/")) and "name" in own:
            category = {"underwear": "Underwear", "undershirt": "Undershirts", "socks": "Socks"}[owner.split("/")[3]]
            add("appearance", category, "name", *own["name"], category)
    return records, sorted(sightings)


def make_batches(records, directory, previous):
    grouped = defaultdict(list)
    for record in records:
        kind = "description" if record["field"] == "desc" else "label"
        source = record["source"]
        grouped[kind, source].append(record)

    rows, reused, index = defaultdict(list), {}, {}
    for (kind, source), occurrences in sorted(grouped.items()):
        first = next((entry for entry in occurrences if entry["scope"] == "item"), occurrences[0])
        category = first["category"]
        context = ("Loadout item description" if kind == "description" else
                   "Loadout color, style or category label" if first["scope"] in {"label", "skin"} else
                   "Loadout clothing or item name")
        row = batch.identify([{
            "source": source, "path": first["path"], "context": context, "type": kind,
            "category": category, "ref": first["item_path"] or first["owner"],
        }])[0]
        index[row["id"]] = {"record": row, "occurrences": occurrences}
        if not any(occurrence["active"] for occurrence in occurrences):
            continue
        if source in previous and previous[source] != source:
            if not batch.issues(source, previous[source], {})[0]:
                reused[row["id"]] = previous[source]
                continue
        group = menu_group(category)
        rows[group, kind].append(row)
    for (group, kind), entries in sorted(rows.items()):
        batch_size = 100 if kind == "label" else 50
        for number, start in enumerate(range(0, len(entries), batch_size), 1):
            batch.write_json(directory / group / "input" / f"{kind}-{number:03}.json", entries[start:start + batch_size])
    batch.write_json(directory / "index.json", index)
    batch.write_json(directory / "reused.json", reused)
    print("unique", len(index), "reused", len(reused), "requested", dict((f"{a}/{b}", len(v)) for (a,b),v in rows.items()))


GENERATED_TGUI = Path("tgui/packages/tgui/interfaces/PreferencesMenu/CharacterPreferences/loadout/loadout.uk.json")
GENERATED_DM = Path("modular_zzplurt/code/localization/loadout.generated.dm")
GLOSSARY = Path("tools/localization/loadout_ui_uk.json")
TRANSLATIONS = Path("tools/localization/loadout_uk.json")

COLOR_STEMS = {
    "black": "чорн", "white": "біл", "brown": "коричнев", "green": "зелен",
    "grey": "сір", "gray": "сір", "orange": "помаранчев", "pink": "рожев",
    "purple": "фіолетов", "red": "червон", "yellow": "жовт",
}
COLOR_ENDINGS = ("ий", "а", "е", "і")
COLOR_NOUNS = {
    "gloves": ("рукавички", 3), "fannypack": ("поясна сумка", 1),
    "cap": ("кепка", 1), "scarf": ("шарф", 0),
    "nail polish": ("лак для нігтів", 0), "armband": ("нарукавна пов’язка", 1),
    "formal suit jacket": ("парадний піджак", 0), "hoodie": ("худі", 2),
    "lipstick": ("помада", 1), "suit": ("костюм", 0), "kimono": ("кімоно", 2),
    "shorts": ("шорти", 3), "trenchcoat": ("тренч", 0), "beret": ("берет", 0),
    "jacket": ("куртка", 1), "fedora": ("федора", 1),
    "scrubs": ("медична уніформа", 1), "tennis ball": ("тенісний м’яч", 0),
    "pencilskirt": ("спідниця-олівець", 1), "laser pointer": ("лазерна указка", 1),
    "leg wraps": ("обмотки на ноги", 3), "christmas boots": ("різдвяні чоботи", 3),
    "poncho": ("пончо", 2), "glasses": ("окуляри", 3), "hardhat": ("каска", 1),
    "dress": ("сукня", 1), "bandana": ("бандана", 1),
    "necktie": ("краватка", 1), "tracksuit": ("спортивний костюм", 0),
    "tie": ("краватка", 1), "suit jacket": ("піджак", 0),
    "bomber jacket": ("бомбер", 0), "coat": ("пальто", 2),
    "boots": ("чоботи", 3), "hat": ("капелюх", 0), "leather jacket": ("шкіряна куртка", 1),
    "skirt": ("спідниця", 1), "shirt": ("сорочка", 1), "t-shirt": ("футболка", 1),
    "sneakers": ("кросівки", 3), "backpack": ("рюкзак", 0), "satchel": ("сумка через плече", 1),
}


def color_variant(source):
    name = source.casefold().strip()
    modifier = ""
    for suffix in (" (colorable)", " (colourable)"):
        if name.endswith(suffix):
            name = name.removesuffix(suffix)
            modifier = " (можна змінювати колір)"
            break
    if parenthetical := re.fullmatch(r"(.+) \(([a-z]+)\)", name):
        noun, color = parenthetical.groups()
    else:
        color, _, noun = name.partition(" ")
    if noun not in COLOR_NOUNS or color not in COLOR_STEMS.keys() | {"blue"}:
        return None
    name, agreement = COLOR_NOUNS[noun]
    if color == "blue":
        adjective = ("синій", "синя", "синє", "сині")[agreement]
    else:
        adjective = COLOR_STEMS[color] + COLOR_ENDINGS[agreement]
    return f"{adjective.capitalize()} {name}{modifier}"


def translation_key(row):
    return row["type"], re.sub(r"\s+", " ", row["source"]).strip().casefold()


COLOR_TERMS = {
    **{color: (stem,) for color, stem in COLOR_STEMS.items()},
    "blue": ("син", "блакит", "голуб", "індиго", "лазур"),
    "cyan": ("блакит", "бірюз", "ціан"),
    "teal": ("синьо-зелен", "бірюз", "морськ"),
    "red": ("червон", "багрян", "бордов", "рудин", "багров", "руд", "малинов", "ель ред"),
    "pink": ("рожев", "фуксі"),
    "purple": ("фіолет", "пурпур", "бузков", "лілов"),
    "brown": ("коричнев", "брунат", "каштан", "бронз", "бур"),
    "orange": ("помаранч", "жовтогаряч", "оранж"),
    "grey": ("сір", "сив", "графіт"),
    "gray": ("сір", "сив", "графіт"),
}


def color_warnings(source, target):
    # Keep this advisory: some colors occur as brand names or in wordplay.
    target = target.casefold()
    return [
        f"color:{color}"
        for color, stems in COLOR_TERMS.items()
        if re.search(rf"(?<![\w]){color}(?![\w])", source, re.IGNORECASE)
        and not any(stem in target for stem in (*stems, color))
    ]


def loadout_issues(source, target):
    if not isinstance(target, str):
        return batch.issues(source, target, {})
    source = re.sub(r"\b(\d+)(?:st|nd|rd|th)\b", r"\1", source)
    # The generic verifier treats a four-digit decade followed by "s" as seconds.
    # Normalize only a decade translated with the same digits and ordinal suffix.
    for decade in re.findall(r"\b([1-2]\d{2}0)s\b", source):
        if re.search(rf"\b{decade}-(?:х|ві|вих)\b", target):
            source = re.sub(rf"\b{decade}s\b", decade, source)
            target = re.sub(rf"\b{decade}-(?:х|ві|вих)\b", decade, target)
    return batch.issues(source, target, {})


def selected_translations(directory, index, ui, authored):
    accepted = {}
    warnings = {}
    failed = {}
    used = Counter()
    vocabulary = {}

    def accept(record_id, target, origin):
        row = index[record_id]["record"]
        errors, flags = loadout_issues(row["source"], target)
        if errors:
            failed[record_id] = errors
            return
        if not re.search(r"[А-Яа-яІіЇїЄєҐґ]", target) and re.search(r"\s", target) and target != row["source"]:
            flags.append("no_ukrainian_letters")
        flags.extend(color_warnings(row["source"], target))
        if flags:
            warnings[record_id] = flags
        if record_id not in accepted:
            accepted[record_id] = target
            used[origin] += 1
            vocabulary.setdefault(translation_key(row), target)
            failed.pop(record_id, None)

    for record_id, target in batch.read_json(directory / "reused.json").items():
        accept(record_id, target, "existing")
    for filename in sorted(directory.glob("*/output/*.json")):
        base = filename.name.replace(".partial.json", ".json")
        input_file = filename.parent.parent / "input" / base
        expected = {entry["id"] for entry in batch.read_json(input_file)}
        answers = batch.read_json(filename)
        if answers.keys() - expected:
            raise ValueError(f"{filename} contains IDs from another batch")
        if not filename.name.endswith(".partial.json") and answers.keys() != expected:
            raise ValueError(f"{filename} is incomplete")
        authored.update(answers)
    stale = authored.keys() - index.keys()
    if stale:
        raise ValueError(f"Translations contain unknown IDs: {sorted(stale)}")
    for record_id, target in sorted(authored.items()):
        accept(record_id, target, "luna")
    for record_id, entry in index.items():
        if record_id in accepted:
            continue
        row = entry["record"]
        if row["type"] == "label" and row["source"] in ui:
            accept(record_id, ui[row["source"]], "ui")
        elif (target := vocabulary.get(translation_key(row))) is not None:
            accept(record_id, target, "case_variant")
        elif row["type"] == "label" and (target := color_variant(row["source"])):
            accept(record_id, target, "color_template")
    return accepted, warnings, failed, used


def dm_string(text):
    return json.dumps(text, ensure_ascii=False).replace("[", r"\[").replace("]", r"\]")


def render_dm(items, adult_item_paths=()):
    entries = sorted(items.items())
    chunks = [entries[start:start + 250] for start in range(0, len(entries), 250)]
    contents = [
        "// Generated by tools/localization/loadout.py from the verified item translations.",
        "GLOBAL_LIST_INIT(stnp_loadout_examine, stnp_build_loadout_examine())",
        "",
        "/proc/stnp_build_loadout_examine()",
        "\tvar/list/catalog = list()",
        *(f"\tstnp_add_loadout_examine_{number}(catalog)" for number in range(1, len(chunks) + 1)),
        "\treturn catalog",
        "",
    ]
    for number, chunk in enumerate(chunks, 1):
        contents.append(f"/proc/stnp_add_loadout_examine_{number}(list/catalog)")
        for path, fields in chunk:
            if not re.fullmatch(r"/obj/item(?:/\w+)+", path):
                raise ValueError(f"Unexpected item path {path}")
            # Debug wands and casings in projectiles/guns/magic/wand.dm only exist in TESTING.
            testing_only = re.fullmatch(r"/obj/item/(?:gun/magic/wand|ammo_casing/magic)/antag(?:/.*)?", path)
            adult_only = path in adult_item_paths or path.startswith("/obj/item/clothing/sextoy/") or path in {
                "/obj/item/clothing/sextoy",
                "/obj/item/condom_pack",
                "/obj/item/storage/box/condoms",
                "/obj/item/food/egg/oviposition",
                "/obj/item/implant/genital_fluid",
                "/obj/item/reagent_containers/venom_milker",
                "/obj/item/vending_refill/lustwish",
            } or path.startswith(("/obj/item/organ/genital/", "/obj/item/disk/nifsoft_uploader/dorms/")) or path in {
                "/obj/item/organ/genital",
                "/obj/item/disk/nifsoft_uploader/dorms",
            } or re.fullmatch(
                r"/obj/item/[\w/]+/(?:bellyriding_harness|portal_fleshlight|portal_panties)(?:/[\w/]+)?", path
            )
            if adult_only:
                continue
            if testing_only:
                contents.append("#ifdef TESTING")
            contents.append(f"\tcatalog[{path}] = list(")
            for field, value in sorted(fields.items()):
                contents.append(f'\t\t"{field}" = {dm_string(value)},')
            contents.append("\t)")
            if testing_only:
                contents.append("#endif")
        contents.append("")
    return "\n".join(contents)


def generate(root, directory, check=False):
    catalog = batch.read_json(directory / "index.json")
    ui = batch.read_json(root / GLOSSARY)
    translation_file = root / TRANSLATIONS
    authored = batch.read_json(translation_file) if translation_file.exists() else {}
    stock = authored.pop("$stock", {})
    accepted, warnings, failed, origins = selected_translations(directory, catalog, ui, authored)
    approved = {key: accepted[key] for key in sorted(authored) if key in accepted and key not in failed}
    locale = {"items": {}, "labels": dict(ui)}
    examine = defaultdict(dict)
    english_names = {}
    for entry in catalog.values():
        for occurrence in entry["occurrences"]:
            if occurrence["scope"] == "item" and occurrence["field"] == "name":
                english_names[occurrence["item_path"]] = occurrence["source"]
    connected = Counter()
    active_ids = set()
    collisions = defaultdict(set)
    for record_id, target in accepted.items():
        if target == catalog[record_id]["record"]["source"]:
            continue
        for row in catalog[record_id]["occurrences"]:
            if not row.get("active", True):
                continue
            scope, item, field = row["scope"], row["item_path"], row["field"]
            if scope in {"label", "skin"}:
                locale["labels"].setdefault(row["source"], target)
            elif scope == "item" and item in english_names:
                locale["items"].setdefault(item, {"en": english_names[item]})[field] = target
                if field == "desc":
                    examine[item][field] = target
                else:
                    collisions[row["category"], target.casefold()].add(row["source"].casefold())
            elif scope == "examine":
                examine[item][field] = target
            else:
                continue
            connected[scope, field] += 1
            active_ids.add(record_id)

    for item, fields in stock.items():
        for field, translation in fields.items():
            if field not in {"name", "desc"} or set(translation) != {"source", "uk"}:
                raise ValueError(f"Invalid stock field: {item} {field}")
            source, target = translation["source"], translation["uk"]
            if not isinstance(source, str) or not source.strip() or not isinstance(target, str) or not target.strip():
                raise ValueError(f"Empty stock text: {item} {field}")
            errors, _ = loadout_issues(source, target)
            if errors:
                raise ValueError(f"Invalid stock translation for {item} {field}: {errors}")
            if field in examine[item]:
                raise ValueError(f"Stock field already translated in Loadout: {item} {field}")
            examine[item][field] = target
            examine[item][f"{field}_source"] = source

    if stock:
        approved["$stock"] = stock

    excluded = set((root / "modular_stnp/classic/loadout-exclusions.txt").read_text().splitlines())
    excluded.update({"/obj/item/condom_pack", "/obj/item/storage/box/condoms", "/obj/item/clothing/sextoy"})
    locale["items"] = {k: v for k, v in locale["items"].items() if k not in excluded and not k.startswith("/obj/item/clothing/sextoy/")}
    localized = len(locale["items"])
    translated_names = sum("name" in row for row in locale["items"].values())
    translated_descriptions = sum("desc" in row for row in locale["items"].values())
    edition_exclusions = root / "modular_stnp/classic/loadout-exclusions.txt"
    adult_item_paths = set(edition_exclusions.read_text(encoding="utf-8").splitlines()) if edition_exclusions.is_file() else set()

    expected = {
        GENERATED_TGUI: json.dumps(locale, ensure_ascii=False, indent=2, sort_keys=True) + "\n",
        GENERATED_DM: render_dm(examine, adult_item_paths),
        TRANSLATIONS: json.dumps(approved, ensure_ascii=False, indent=2) + "\n",
    }
    for path, data in expected.items():
        if check:
            if not (root / path).is_file() or (root / path).read_text(encoding="utf-8") != data:
                raise ValueError(f"Generated translations are stale: {path}")
        else:
            (root / path).write_text(data, encoding="utf-8")

    exposed = {
        key for key, entry in catalog.items()
        if any(row.get("active", True) for row in entry["occurrences"])
    }
    stats = {
        "items": len(english_names), "unique": len(catalog), "exposed": len(exposed),
        "accepted": len(accepted),
        "active_ids": len(active_ids), "origins": origins, "localized_items": localized,
        "localized_names": translated_names, "localized_descriptions": translated_descriptions,
        "occurrences": {"/".join(key): count for key, count in connected.items()},
        "missing": sorted(exposed - accepted.keys()), "out_of_scope": sorted(catalog.keys() - exposed), "invalid": failed,
        "warnings": warnings, "duplicate_names": [
            [category, name, sorted(sources)] for (category, name), sources in sorted(collisions.items())
            if len(sources) > 1
        ],
    }
    batch.write_json(directory / "coverage.json", stats)
    print({key: value for key, value in stats.items() if key not in {"missing", "out_of_scope", "invalid", "warnings", "duplicate_names"}})
    print("Missing", len(stats["missing"]), "invalid", len(failed), "warnings", len(warnings), "name collisions", len(stats["duplicate_names"]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--prepare", action="store_true")
    parser.add_argument("--generate", action="store_true")
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    if args.prepare:
        records, items = extract(ROOT)
        batch.write_json(args.directory / "catalog.json", records)
        batch.write_json(args.directory / "items.json", items)
        print("catalog", len(items), "paths", len({entry[2] for entry in items}), "fields", dict(Counter(r["scope"] for r in records)))
        previous = {}
        for path in (ROOT / "tgui/packages/tgui/interfaces/PreferencesMenu").glob("*.uk.json"):
            previous.update(batch.read_json(path))
        previous.update(batch.read_json(ROOT / "tgui/packages/tgui/interfaces/PreferencesMenu/uk.json"))
        make_batches(records, args.directory, previous)
    if args.generate or args.check:
        generate(ROOT, args.directory, check=args.check)


if __name__ == "__main__":
    main()
