execute store result score #ppx ruby.vphys run data get entity @s Pos[0] 10000
execute store result score #ppy ruby.vphys run data get entity @s Pos[1] 10000
execute store result score #ppz ruby.vphys run data get entity @s Pos[2] 10000
execute rotated ~ 0 run tp @s ^ ^ ^1
execute store result score #pfx ruby.vphys run data get entity @s Pos[0] 10000
execute store result score #pfz ruby.vphys run data get entity @s Pos[2] 10000
kill @s
scoreboard players operation #pfx ruby.vphys -= #ppx ruby.vphys
scoreboard players operation #pfz ruby.vphys -= #ppz ruby.vphys
scoreboard players operation #ppx ruby.vphys -= #ox4 ruby.vphys
scoreboard players operation #ppy ruby.vphys -= #oy4 ruby.vphys
scoreboard players operation #ppz ruby.vphys -= #oz4 ruby.vphys
