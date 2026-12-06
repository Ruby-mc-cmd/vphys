attribute @s minecraft:air_drag_modifier modifier remove ruby.vphys:stand
execute unless score @s ruby.vphys.fk matches 1.. run attribute @s minecraft:safe_fall_distance modifier remove ruby.vphys:fall
