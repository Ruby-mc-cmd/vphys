data modify storage ruby.vphys:w cbai set from storage ruby.vphys:w cba[0]
data modify storage ruby.vphys:w cbb set from storage ruby.vphys:w ob.cb
execute unless data storage ruby.vphys:w ob.cb run function ruby.vphys:internal/object_collision/cb_self_b
function ruby.vphys:internal/object_collision/cb_loop_b
execute if score #bdead ruby.vphys matches 1 run return 0
data remove storage ruby.vphys:w cba[0]
execute if data storage ruby.vphys:w cba[0] run function ruby.vphys:internal/object_collision/cb_loop_a
