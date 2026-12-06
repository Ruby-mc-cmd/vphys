function ruby.vphys:internal/terrain_scan/cleanup
execute if score #scanning ruby.vphys matches 2 run return run function ruby.vphys:internal/terrain_scan/finish_area
scoreboard players set #scanning ruby.vphys 0
data modify storage ruby.vphys:map ready set value 1b
execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj] run function ruby.vphys:internal/object/resync
function ruby.vphys:internal/terrain_scan/report
