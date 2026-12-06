data remove storage ruby.vphys:event om
data remove storage ruby.vphys:event ov
data remove storage ruby.vphys:event oe
execute if data storage ruby.vphys:w impom run data modify storage ruby.vphys:event om set from storage ruby.vphys:w impom
execute if data storage ruby.vphys:w impom run data modify storage ruby.vphys:event ov set from storage ruby.vphys:w impov
execute if data storage ruby.vphys:w impom run data modify storage ruby.vphys:event oid set from storage ruby.vphys:w impoi
function ruby.vphys:internal/terrain_collision/impact
data remove storage ruby.vphys:event om
data remove storage ruby.vphys:event ov
data remove storage ruby.vphys:event oid
data remove storage ruby.vphys:event oe
