execute store result score #gex ruby.vphys run data get entity @s Pos[0] 10000
execute store result score #gey ruby.vphys run data get entity @s Pos[1] 10000
execute store result score #gez ruby.vphys run data get entity @s Pos[2] 10000
tp @s ^ ^ ^1
execute store result score #glx ruby.vphys run data get entity @s Pos[0] 10000
execute store result score #gly ruby.vphys run data get entity @s Pos[1] 10000
execute store result score #glz ruby.vphys run data get entity @s Pos[2] 10000
execute rotated ~ 0 run tp @s ^ ^ ^1
execute store result score #gfx ruby.vphys run data get entity @s Pos[0] 10000
execute store result score #gfz ruby.vphys run data get entity @s Pos[2] 10000
kill @s
scoreboard players operation #glx ruby.vphys -= #gex ruby.vphys
scoreboard players operation #gly ruby.vphys -= #gey ruby.vphys
scoreboard players operation #glz ruby.vphys -= #gez ruby.vphys
scoreboard players operation #gfx ruby.vphys -= #gex ruby.vphys
scoreboard players operation #gfz ruby.vphys -= #gez ruby.vphys
scoreboard players operation #gex ruby.vphys -= #ox4 ruby.vphys
scoreboard players operation #gey ruby.vphys -= #oy4 ruby.vphys
scoreboard players operation #gez ruby.vphys -= #oz4 ruby.vphys
execute store result storage ruby.vphys:w ge.x float 0.0001 run scoreboard players get #gex ruby.vphys
execute store result storage ruby.vphys:w ge.y float 0.0001 run scoreboard players get #gey ruby.vphys
execute store result storage ruby.vphys:w ge.z float 0.0001 run scoreboard players get #gez ruby.vphys
execute store result storage ruby.vphys:w gl.x float 0.0001 run scoreboard players get #glx ruby.vphys
execute store result storage ruby.vphys:w gl.y float 0.0001 run scoreboard players get #gly ruby.vphys
execute store result storage ruby.vphys:w gl.z float 0.0001 run scoreboard players get #glz ruby.vphys
execute store result storage ruby.vphys:w gf.x float 0.0001 run scoreboard players get #gfx ruby.vphys
execute store result storage ruby.vphys:w gf.z float 0.0001 run scoreboard players get #gfz ruby.vphys
