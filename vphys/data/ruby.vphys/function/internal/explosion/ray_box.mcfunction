data modify storage ruby.vphys:w xb set from storage ruby.vphys:w xbx[0]
data remove storage ruby.vphys:w xbx[0]
function ruby.vphys:internal/explosion/gen/slab
execute if score #xbh ruby.vphys matches 1.. run return run scoreboard players set #xlc ruby.vphys 0
execute if data storage ruby.vphys:w xbx[0] run function ruby.vphys:internal/explosion/ray_box
