data modify storage ruby.vphys:w cba set from storage ruby.vphys:w o.cb
execute unless data storage ruby.vphys:w o.cb run function ruby.vphys:internal/object_collision/cb_self_a
scoreboard players set #bdead ruby.vphys 0
function ruby.vphys:internal/object_collision/cb_loop_a
