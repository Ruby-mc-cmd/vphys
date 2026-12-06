summon minecraft:item_display ~ ~ ~ {Tags:["ruby.vphys.swp"],view_range:0.0f}
item replace entity @n[type=minecraft:item_display,tag=ruby.vphys.swp] contents from entity @s weapon.mainhand
item replace entity @s weapon.mainhand from entity @s weapon.offhand
item replace entity @s weapon.offhand from entity @n[type=minecraft:item_display,tag=ruby.vphys.swp] contents
kill @e[type=minecraft:item_display,tag=ruby.vphys.swp,distance=..2]
scoreboard players operation @s ruby.vphys.gf = #gnow ruby.vphys
scoreboard players add @s ruby.vphys.gf 20
function ruby.vphys_examples:04_grab_beam/beam/reach
execute store result storage ruby.vphys:w pid.id int 1 run scoreboard players get @s ruby.vphys.pid
function ruby.vphys_examples:04_grab_beam/beam/io/load with storage ruby.vphys:w pid
execute store result score #gd0 ruby.vphys run data get storage ruby.vphys:w gp.dc 10000
scoreboard players operation #gd1 ruby.vphys = #gd0 ruby.vphys
scoreboard players add #gd1 ruby.vphys 10000
scoreboard players operation #gd1 ruby.vphys < #grr ruby.vphys
execute if score #gd1 ruby.vphys <= #gd0 ruby.vphys run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.6 0.7
execute store result storage ruby.vphys:w gp.d float 0.0001 run scoreboard players get #gd1 ruby.vphys
data modify storage ruby.vphys:w gp.nr set value 0
function ruby.vphys_examples:04_grab_beam/beam/io/save with storage ruby.vphys:w pid
playsound minecraft:block.note_block.hat player @s ~ ~ ~ 0.6 1.5
