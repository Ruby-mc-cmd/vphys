data modify storage ruby.vphys:w pc set from storage ruby.vphys:w it[0]
execute if score #pcar ruby.vphys matches 0 run function ruby.vphys:internal/object_collision/gen/rest_static
execute if score #pcar ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/gen/rest_plat
data remove storage ruby.vphys:w it[0]
execute if data storage ruby.vphys:w it[0] run function ruby.vphys:internal/object_collision/rest_loop
