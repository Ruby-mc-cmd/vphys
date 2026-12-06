scoreboard players set @s ruby.vphys.fd 0
execute if score @s ruby.vphys.fk matches 1.. run attribute @s minecraft:safe_fall_distance modifier remove ruby.vphys:fall
scoreboard players set @s ruby.vphys.fk 0
