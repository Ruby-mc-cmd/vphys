execute if entity @s[tag=ruby.vphys.grab] run function ruby.vphys_examples:04_grab_beam/beam/release
execute unless score @s ruby.vphys.pid matches 1.. run function ruby.vphys_examples:04_grab_beam/beam/new_pid
execute at @s anchored eyes positioned ^ ^ ^ anchored feet summon minecraft:marker run function ruby.vphys_examples:04_grab_beam/beam/read_eye
execute store result score #gbi ruby.vphys run data get storage ruby.vphys:w gfo.id
execute store result score #gbt ruby.vphys run data get storage ruby.vphys:w gfo.d 10000
scoreboard players set #gfok ruby.vphys 0
execute at @s as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,distance=..42] if score @s ruby.vphys.id = #gbi ruby.vphys run function ruby.vphys_examples:04_grab_beam/beam/force_obj
execute if score #gfok ruby.vphys matches 0 run return 0
execute at @s run function ruby.vphys_examples:04_grab_beam/beam/start
tag @s add ruby.vphys.gtog
scoreboard players operation @s ruby.vphys.gu = #gnow ruby.vphys
return 1
