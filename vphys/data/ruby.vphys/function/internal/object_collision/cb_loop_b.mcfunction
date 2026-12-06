data modify storage ruby.vphys:w cbbj set from storage ruby.vphys:w cbb[0]
function ruby.vphys:internal/object_collision/gen/cb_geom
execute if score #cbs ruby.vphys matches ..0 run function ruby.vphys:internal/object_collision/cb_pair
execute if score #bdead ruby.vphys matches 1 run return 0
data remove storage ruby.vphys:w cbb[0]
execute if data storage ruby.vphys:w cbb[0] run function ruby.vphys:internal/object_collision/cb_loop_b
