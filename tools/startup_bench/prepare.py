"""Build a separate fixed-input startup project without patching the normal game."""
import argparse
from pathlib import Path

BENCH = Path("data/startup_bench")


def substitute(source, original, new):
    if source.count(original) != 1:
        raise ValueError(f"Expected exactly one match for {original!r}")
    return source.replace(original, new)


def generate(seed):
    if not 1 <= seed < 16_000_000:
        raise ValueError("Use a positive seed below 16000000")
    project = Path("tgstation.dme").read_bytes()
    if BENCH.is_symlink():
        raise ValueError("Use a local benchmark directory")
    BENCH.mkdir(parents=True, exist_ok=True)

    def use_copy(path, text):
        nonlocal project
        dest = BENCH / path.name
        original = '"' + str(path).replace("/", "\\") + '"'
        replacement = '"' + str(dest).replace("/", "\\") + '"'
        project = substitute(project, original.encode(), replacement.encode())
        dest.write_text(text)

    master = Path("code/controllers/master.dm")
    code = substitute(master.read_text(), "random_seed = rand(1, 1e9)", f"random_seed = {seed}")
    # Outside the Atoms timer. Capture input before any object can be replaced in Initialize().
    call = "\tvar/result = subsystem.Initialize()"
    code = substitute(code, call, f"""	if(istype(subsystem, /datum/controller/subsystem/atoms))
		benchmark_map_snapshot({seed})
		rand_seed({seed + 100})
		rustg_time_reset(SS_INIT_TIMER_KEY)
{call}""")
    use_copy(master, code)

    mapping = Path("code/controllers/subsystem/mapping.dm")
    code = substitute(mapping.read_text(), "load_map_config(error_if_missing = FALSE)",
                      'load_map_config("metastation")')
    # Don't let random consumption in earlier subsystems shift all subsequent choices.
    stages = ("initialize_biomes", "setup_ruins", "run_map_terrain_generation",
              "setup_rivers", "load_reserved_ruins", "run_map_terrain_population",
              "setup_map_transitions")
    for offset, stage in enumerate(stages, 1):
        call = f"\n\t{stage}()\n"
        code = substitute(code, call, f"\n\trand_seed({seed + offset})" + call)
    use_copy(mapping, code)

    # rust-g's native cave generator has no seed parameter. Key each returned grid
    # by all inputs and invocation number (separate caves may have the same inputs).
    cave = Path("code/datums/mapgen/CaveGenerator.dm")
    code = cave.read_text()
    prefix = "\tvar/string_gen = rustg_cave_system_generator_generate("
    line, = (line for line in code.splitlines() if line.startswith(prefix))
    inputs = line[len(prefix):-1]
    code = substitute(code, line, f"""	var/static/cave_index = 0
	var/inputs = md5(json_encode(list({inputs})))
	var/path = "data/startup_bench/cave-{seed}-[++cave_index]-[inputs].txt"
	var/string_gen
	if(fexists(path))
		string_gen = rustg_file_read(path)
	else
		string_gen = rustg_cave_system_generator_generate({inputs})
		rustg_file_write(string_gen, path)
	if(length(string_gen) != world.maxx * world.maxy)
		CRASH("Bad benchmark cave grid [path]")
	world.log << "FIX cave [inputs] [md5(string_gen)] [length(string_gen)]"
""".rstrip())
    use_copy(cave, code)
    project += b'\n#include "tools\\startup_bench\\snapshot.dm"\n'
    Path("fixed-startup.test.dme").write_bytes(project)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=421337)
    generate(parser.parse_args().seed)
