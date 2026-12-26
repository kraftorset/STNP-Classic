"""Validate the preparation manifest or resolve exported selection IDs offline."""
import csv
import re
import sys
from pathlib import Path


def unique(records, field):
    values = [row[field] for row in records]
    if len(set(values)) != len(values):
        raise ValueError(f"Duplicate {field}")


def main():
    with Path(__file__).with_name("candidates.csv").open(encoding="utf-8") as stream:
        rows = list(csv.DictReader(stream))
    unique(rows, "id")
    unique(rows, "donor_type")
    clothes = [r for r in rows if r["slot"] != "chrome"]
    unique(clothes, "three_view_sha256")
    for row in rows:
        is_clothing = row["slot"] != "chrome"
        expected = "W" if is_clothing else "C"
        if not re.fullmatch(expected + r"\d{2}", row["id"]):
            raise ValueError(row["id"])
        if not re.fullmatch(r"https://github.com/[^/]+/[^/]+/blob/[a-f0-9]{40}/.+\.dm#L[1-9]\d*", row["source_url"]):
            raise ValueError(row["source_url"])
        if is_clothing and not (re.fullmatch("[0-9a-f]{40}", row["git_blob_sha1"])
                                and re.fullmatch("[0-9a-f]{64}", row["three_view_sha256"])):
            raise ValueError(row["id"])
    print(f"Wardrobe: {len(clothes)} | Cyberware: {len(rows)-len(clothes)}")
    if len(sys.argv) > 1:
        by_id = {r["id"]: r for r in rows}
        chosen = Path(sys.argv[1]).read_text(encoding="utf-8-sig").split()
        if not chosen or len(set(chosen)) != len(chosen) or set(chosen) - by_id.keys():
            raise ValueError("Empty, duplicate or unknown IDs")
        for key in chosen:
            print(key, by_id[key]["name"], by_id[key]["source_url"])


if __name__ == "__main__":
    main()
