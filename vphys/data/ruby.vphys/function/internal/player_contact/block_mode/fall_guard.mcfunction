scoreboard players operation @s ruby.vphys.fk = @s ruby.vphys.fd
execute store result storage ruby.vphys:w fg.v float 0.0001 run scoreboard players get @s ruby.vphys.fk
attribute @s minecraft:safe_fall_distance modifier remove ruby.vphys:fall
function ruby.vphys:internal/player_contact/block_mode/fall_guard_m with storage ruby.vphys:w fg
