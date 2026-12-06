data modify storage ruby.vphys:w b3 set from storage ruby.vphys:w bx3[0]
function ruby.vphys:internal/terrain_collision/gen/corner_box
data remove storage ruby.vphys:w bx3[0]
execute if data storage ruby.vphys:w bx3[0] run function ruby.vphys:internal/terrain_collision/corner_box_loop
