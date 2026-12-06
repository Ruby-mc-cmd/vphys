execute store result score #t ruby.vphys run data get entity @s Pos[0] 10000
scoreboard players operation #t ruby.vphys -= #ox4 ruby.vphys
execute store result storage ruby.vphys:w o.p.x float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get entity @s Pos[1] 10000
scoreboard players operation #t ruby.vphys -= #oy4 ruby.vphys
execute store result storage ruby.vphys:w o.p.y float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get entity @s Pos[2] 10000
scoreboard players operation #t ruby.vphys -= #oz4 ruby.vphys
execute store result storage ruby.vphys:w o.p.z float 0.0001 run scoreboard players get #t ruby.vphys
