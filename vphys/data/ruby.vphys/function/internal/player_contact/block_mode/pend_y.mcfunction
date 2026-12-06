scoreboard players operation #r ruby.vphys = #pvy ruby.vphys
scoreboard players operation #r ruby.vphys -= @s ruby.vphys.ey
execute unless score @s ruby.vphys.q4y matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm4y
execute unless score @s ruby.vphys.q3y matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm3y
execute unless score @s ruby.vphys.q2y matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm2y
execute unless score @s ruby.vphys.q1y matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm1y
