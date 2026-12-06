execute if score #step ruby.vphys matches 0.. if score #onb ruby.vphys matches 1 if score #hp ruby.vphys matches 0 if score #md ruby.vphys matches 0 run function ruby.vphys:internal/player_contact/block_mode/hop
execute if score #zone ruby.vphys matches 1 run function ruby.vphys:internal/player_contact/block_mode/zone
execute if score #zone ruby.vphys matches 0 if score #md ruby.vphys matches 1.. run function ruby.vphys:internal/player_contact/block_mode/zone_exit
function ruby.vphys:internal/player_contact/block_mode/gen/cap
execute store result score $x hb.Motion run data get storage ruby.vphys:w pl.tot.x 10000
execute store result score $y hb.Motion run data get storage ruby.vphys:w pl.tot.y 10000
execute store result score $z hb.Motion run data get storage ruby.vphys:w pl.tot.z 10000
scoreboard players set #snd ruby.vphys 0
execute unless score $x hb.Motion matches -9..9 run scoreboard players set #snd ruby.vphys 1
execute unless score $y hb.Motion matches -9..9 run scoreboard players set #snd ruby.vphys 1
execute unless score $z hb.Motion matches -9..9 run scoreboard players set #snd ruby.vphys 1
execute if score #snd ruby.vphys matches 1 run function ruby.vphys:internal/player_contact/block_mode/send
execute store result score @s ruby.vphys.ex run data get storage ruby.vphys:w pl.e2.x 10000
execute store result score @s ruby.vphys.ey run data get storage ruby.vphys:w pl.e2.y 10000
execute store result score @s ruby.vphys.ez run data get storage ruby.vphys:w pl.e2.z 10000
scoreboard players set @s ruby.vphys.ev 1
scoreboard players operation @s ruby.vphys.dp = #pvy ruby.vphys
scoreboard players operation @s ruby.vphys.sp = #sup ruby.vphys
execute store result score @s ruby.vphys.ux run data get storage ruby.vphys:w pl.uh.x 10000
execute store result score @s ruby.vphys.uz run data get storage ruby.vphys:w pl.uh.z 10000
execute store result score @s ruby.vphys.vv run data get storage ruby.vphys:w pl.vv 10000
execute if score #nsi ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/block_mode/rec_s
execute if score #nwi ruby.vphys matches 0.. run function ruby.vphys:internal/player_contact/block_mode/rec_w
