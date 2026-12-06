scoreboard players set #gn0 ruby.vphys 0
scoreboard players set #gn1 ruby.vphys 0
scoreboard players set #gn2 ruby.vphys 0
scoreboard players set #gn3 ruby.vphys 0
scoreboard players set #gn4 ruby.vphys 0
scoreboard players set #gn5 ruby.vphys 0
data modify storage ruby.vphys:w cl set from storage ruby.vphys:w contacts
function ruby.vphys:internal/terrain_collision/acc_loop
scoreboard players set #iter ruby.vphys 0
execute if score #gn0 ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_collision/gen/group/f0
execute if score #gn1 ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_collision/gen/group/f1
execute if score #gn2 ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_collision/gen/group/f2
execute if score #gn3 ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_collision/gen/group/f3
execute if score #gn4 ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_collision/gen/group/f4
execute if score #gn5 ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_collision/gen/group/f5
data modify storage ruby.vphys:w cl set from storage ruby.vphys:w contacts
function ruby.vphys:internal/terrain_collision/resolve_loop
execute store result storage ruby.vphys:w cor.x float 0.0001 run scoreboard players operation #c1 ruby.vphys -= #c0 ruby.vphys
execute store result storage ruby.vphys:w cor.y float 0.0001 run scoreboard players operation #c3 ruby.vphys -= #c2 ruby.vphys
execute store result storage ruby.vphys:w cor.z float 0.0001 run scoreboard players operation #c5 ruby.vphys -= #c4 ruby.vphys
execute unless data storage ruby.vphys:w o{pp:1b} run function ruby.vphys:internal/terrain_collision/gen/correct
execute if data storage ruby.vphys:w o{pp:1b} run function ruby.vphys:internal/terrain_collision/gen/correct_full
