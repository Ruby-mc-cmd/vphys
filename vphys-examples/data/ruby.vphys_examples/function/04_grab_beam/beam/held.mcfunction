scoreboard players operation #ggi ruby.vphys = @s ruby.vphys.gi
execute store result storage ruby.vphys:w pid.id int 1 run scoreboard players get @s ruby.vphys.pid
function ruby.vphys_examples:04_grab_beam/beam/io/load with storage ruby.vphys:w pid
execute anchored eyes positioned ^ ^ ^ anchored feet summon minecraft:marker run function ruby.vphys_examples:04_grab_beam/beam/read_eye
execute unless data storage ruby.vphys:w gp.c run data modify storage ruby.vphys:w gp.c set from storage ruby.vphys:w gp.g
execute store result storage ruby.vphys:w gnr float 1 run data get storage ruby.vphys:w gp.nr
execute store result storage ruby.vphys:w gtv float 1 run data get storage ruby.vphys:w gp.tv
execute store result storage ruby.vphys:w gL float 1 run scoreboard players get @s ruby.vphys.gw
function ruby.vphys_examples:04_grab_beam/beam/gen/target
execute summon minecraft:marker run function ruby.vphys_examples:04_grab_beam/beam/read_feet
execute store result score #psc ruby.vphys run attribute @s minecraft:scale get 1000
scoreboard players set #pvx ruby.vphys 0
scoreboard players set #pvy ruby.vphys 0
scoreboard players set #pvz ruby.vphys 0
function ruby.vphys:internal/player_contact/box
scoreboard players set #gpk ruby.vphys 0
execute if score #pstand ruby.vphys matches 1.. run scoreboard players set #gpk ruby.vphys 1
execute if predicate ruby.vphys:flying run scoreboard players set #gpk ruby.vphys 0
execute if predicate ruby.vphys:riding run scoreboard players set #gpk ruby.vphys 0
scoreboard players set #gok ruby.vphys 0
scoreboard players set #grel ruby.vphys 0
execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,distance=..42] if score @s ruby.vphys.id = #ggi ruby.vphys run function ruby.vphys_examples:04_grab_beam/beam/apply
execute if score #gok ruby.vphys matches 0 run return run function ruby.vphys_examples:04_grab_beam/beam/release
execute if score #grel ruby.vphys matches 1 run return run function ruby.vphys_examples:04_grab_beam/beam/release
data modify storage ruby.vphys:w gp.tv set value 1
function ruby.vphys_examples:04_grab_beam/beam/io/save with storage ruby.vphys:w pid
function ruby.vphys_examples:04_grab_beam/beam/gen/beam
function ruby.vphys_examples:04_grab_beam/beam/beam
