data modify storage ruby.vphys:w c set from storage ruby.vphys:w cl[0]
execute if data storage ruby.vphys:w c{f:0} run function ruby.vphys:internal/terrain_collision/gen/contact/f0
execute if data storage ruby.vphys:w c{f:1} run function ruby.vphys:internal/terrain_collision/gen/contact/f1
execute if data storage ruby.vphys:w c{f:2} run function ruby.vphys:internal/terrain_collision/gen/contact/f2
execute if data storage ruby.vphys:w c{f:3} run function ruby.vphys:internal/terrain_collision/gen/contact/f3
execute if data storage ruby.vphys:w c{f:4} run function ruby.vphys:internal/terrain_collision/gen/contact/f4
execute if data storage ruby.vphys:w c{f:5} run function ruby.vphys:internal/terrain_collision/gen/contact/f5
data remove storage ruby.vphys:w cl[0]
execute if data storage ruby.vphys:w cl[0] run function ruby.vphys:internal/terrain_collision/resolve_loop
