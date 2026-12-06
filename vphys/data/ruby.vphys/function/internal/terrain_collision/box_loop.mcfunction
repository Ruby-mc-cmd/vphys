data modify storage ruby.vphys:w b set from storage ruby.vphys:w bx[0]
function ruby.vphys:internal/terrain_collision/box_test
execute if score #found ruby.vphys matches 1 run return 0
data remove storage ruby.vphys:w bx[0]
execute if data storage ruby.vphys:w bx[0] run function ruby.vphys:internal/terrain_collision/box_loop
