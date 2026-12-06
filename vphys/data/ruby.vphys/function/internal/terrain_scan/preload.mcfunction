scoreboard players set #fpre ruby.vphys 0
execute if score #chunks ruby.vphys matches 257.. run return 0
scoreboard players set #fpre ruby.vphys 1
data modify storage ruby.vphys:map sfl set value []
scoreboard players operation #fcx ruby.vphys = #kcx1 ruby.vphys
function ruby.vphys:internal/terrain_scan/preload_x
