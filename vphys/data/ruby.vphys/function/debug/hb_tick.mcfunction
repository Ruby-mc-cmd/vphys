scoreboard players add #hbt ruby.vphys 1
execute if score #hbt ruby.vphys matches 2.. run scoreboard players set #hbt ruby.vphys 0
execute unless score #hbt ruby.vphys matches 0 run return 0
execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj] at @s run function ruby.vphys:debug/hb_obj
