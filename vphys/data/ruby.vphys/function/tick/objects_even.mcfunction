execute if score #scanning ruby.vphys matches 1 run return 0
function #ruby.vphys:pre_tick
execute if score #ppush ruby.vphys matches 1.. run function ruby.vphys:internal/player_contact/tick
execute unless score #ppush ruby.vphys matches 1.. if score #pblk ruby.vphys matches 1.. run function ruby.vphys:internal/player_contact/tick
execute if score #ecol ruby.vphys matches 1 run function ruby.vphys:internal/entity_contact/tick
execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=!ruby.vphys.g1,tag=!ruby.vphys.sleep] at @s run function ruby.vphys:internal/object/tick
execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=ruby.vphys.sleep] run function ruby.vphys:internal/object/sleep_tick
