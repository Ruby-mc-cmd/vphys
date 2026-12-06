tag @s remove ruby.vphys.grab
tag @s remove ruby.vphys.gtog
scoreboard players operation #tdp ruby.vphys = @s ruby.vphys.pid
execute as @e[type=minecraft:text_display,tag=ruby.vphys.ghtd] if score @s ruby.vphys.pid = #tdp ruby.vphys run kill @s
scoreboard players set @s ruby.vphys.gi -1
execute at @s run playsound minecraft:block.beacon.deactivate player @a ~ ~ ~ 0.2 2.0
