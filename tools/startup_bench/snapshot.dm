/// Only included by the generated benchmark project. Hash each Z separately so
/// changed terrain and moved objects can be distinguished without dumping a map.
/proc/benchmark_map_snapshot(seed)
	var/list/grid = list()
	var/list/content = list()
	var/list/catalog = list()
	var/count = 0
	for(var/z_level in 1 to world.maxz)
		var/list/tiles = list()
		var/list/items = list()
		for(var/turf/t as anything in block(locate(1, 1, z_level), locate(world.maxx, world.maxy, z_level)))
			tiles += t.type
			for(var/atom/movable/item as anything in t.contents)
				items += list(t.x, t.y, item.type)
				catalog[item.type]++
				count++
		grid += md5(tiles.Join("|"))
		content += md5(items.Join("|"))
		CHECK_TICK
	world.log << "FIX grid [grid.Join(",")]"
	world.log << "FIX items [content.Join(",")]"
	world.log << "FIX input objects=[count] kinds=[length(catalog)] seed=[seed]"
