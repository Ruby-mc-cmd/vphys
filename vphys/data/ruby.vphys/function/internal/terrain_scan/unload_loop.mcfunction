function ruby.vphys:internal/terrain_scan/unload_one with storage ruby.vphys:map sfl[0]
data remove storage ruby.vphys:map sfl[0]
execute if data storage ruby.vphys:map sfl[0] run function ruby.vphys:internal/terrain_scan/unload_loop
