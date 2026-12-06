execute unless score @s ruby.vphys.qn matches 1.. run return run function ruby.vphys:internal/player_contact/block_mode/pend_zero
scoreboard players remove @s ruby.vphys.qn 1
scoreboard players operation #r ruby.vphys = #pvx ruby.vphys
scoreboard players operation #r ruby.vphys -= @s ruby.vphys.ex
execute unless score @s ruby.vphys.q4x matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm4x
execute unless score @s ruby.vphys.q3x matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm3x
execute unless score @s ruby.vphys.q2x matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm2x
execute unless score @s ruby.vphys.q1x matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm1x
scoreboard players operation #r ruby.vphys = #pvz ruby.vphys
scoreboard players operation #r ruby.vphys -= @s ruby.vphys.ez
execute unless score @s ruby.vphys.q4z matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm4z
execute unless score @s ruby.vphys.q3z matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm3z
execute unless score @s ruby.vphys.q2z matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm2z
execute unless score @s ruby.vphys.q1z matches 0 run function ruby.vphys:internal/player_contact/block_mode/pm1z
execute if score @s ruby.vphys.md matches 2 run function ruby.vphys:internal/player_contact/block_mode/pend_y
execute unless score @s ruby.vphys.md matches 2 run function ruby.vphys:internal/player_contact/block_mode/pend_y0
scoreboard players operation @s ruby.vphys.q4x = @s ruby.vphys.q3x
scoreboard players operation @s ruby.vphys.q3x = @s ruby.vphys.q2x
scoreboard players operation @s ruby.vphys.q2x = @s ruby.vphys.q1x
scoreboard players set @s ruby.vphys.q1x 0
scoreboard players operation #qx ruby.vphys = @s ruby.vphys.q2x
scoreboard players operation #qx ruby.vphys += @s ruby.vphys.q3x
scoreboard players operation #qx ruby.vphys += @s ruby.vphys.q4x
scoreboard players operation @s ruby.vphys.q4y = @s ruby.vphys.q3y
scoreboard players operation @s ruby.vphys.q3y = @s ruby.vphys.q2y
scoreboard players operation @s ruby.vphys.q2y = @s ruby.vphys.q1y
scoreboard players set @s ruby.vphys.q1y 0
scoreboard players operation #qy ruby.vphys = @s ruby.vphys.q2y
scoreboard players operation #qy ruby.vphys += @s ruby.vphys.q3y
scoreboard players operation #qy ruby.vphys += @s ruby.vphys.q4y
scoreboard players operation @s ruby.vphys.q4z = @s ruby.vphys.q3z
scoreboard players operation @s ruby.vphys.q3z = @s ruby.vphys.q2z
scoreboard players operation @s ruby.vphys.q2z = @s ruby.vphys.q1z
scoreboard players set @s ruby.vphys.q1z 0
scoreboard players operation #qz ruby.vphys = @s ruby.vphys.q2z
scoreboard players operation #qz ruby.vphys += @s ruby.vphys.q3z
scoreboard players operation #qz ruby.vphys += @s ruby.vphys.q4z
