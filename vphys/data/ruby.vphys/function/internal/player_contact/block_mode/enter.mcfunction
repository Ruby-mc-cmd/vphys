attribute @s minecraft:air_drag_modifier modifier add ruby.vphys:stand 49 add_value
scoreboard players set @s ruby.vphys.md 1
scoreboard players set @s ruby.vphys.mt 0
execute if score #sup ruby.vphys matches 1 if score @s ruby.vphys.fd matches 1.. run function ruby.vphys:internal/player_contact/block_mode/fall_guard
function ruby.vphys:internal/player_contact/block_mode/gen/enter
