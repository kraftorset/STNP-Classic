"""Compare DreamDaemon startup logs only if their measured map inputs match."""
import argparse
import re
from pathlib import Path


def read_log(path):
    text = path.read_text(errors="replace")
    if re.search(r"Runtime in|runtime error|Infinite loop suspected|Failed to load greyscale config", text, re.I):
        raise ValueError(f"{path} has runtime errors")

    def matches(pattern):
        values = re.findall(pattern, text, re.M)
        if not values:
            raise ValueError(f"{path} is missing {pattern}")
        return values

    signature = {
        "map": matches(r"^Loading MetaStation\.\.\."),
        "ruins": matches(r"^Successfully placed .*"),
        "caves": matches(r"^FIX cave .*"),
        "terrain": matches(r"^FIX grid .*"),
        "objects": matches(r"^FIX items .*"),
        "input": matches(r"^FIX input .*"),
    }
    times = matches(r"^Initialized Atoms subsystem within ([0-9.]+) second")
    if len(times) != 1 or len(signature["input"]) != 1:
        raise ValueError(f"Expected a single startup per log in {path}")
    return signature, float(times[0])


def compare(paths):
    baseline, first = read_log(paths[0])
    print(baseline["input"][0], "ruins=", len(baseline["ruins"]))
    print(f"{paths[0]}  {first:.2f} s")
    for path in paths[1:]:
        other, seconds = read_log(path)
        changed = [key for key in baseline if baseline[key] != other[key]]
        if changed:
            raise ValueError(f"{path} differs in {', '.join(changed)}")
        print(f"{path}  {seconds:.2f} s  {seconds - first:+.2f} s")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("logs", type=Path, nargs="+")
    compare(parser.parse_args().logs)
