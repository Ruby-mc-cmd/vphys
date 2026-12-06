execute unless data storage ruby.vphys:w a.scale[0] run return run function ruby.vphys:internal/object/visual/scale1
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.scale[0] 10000
execute if score #t ruby.vphys matches ..-1 run scoreboard players set #t ruby.vphys 0
execute if score #t ruby.vphys matches 640001.. run scoreboard players set #t ruby.vphys 640000
execute store result storage ruby.vphys:w o.vs.x float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.scale[1] 10000
execute if score #t ruby.vphys matches ..-1 run scoreboard players set #t ruby.vphys 0
execute if score #t ruby.vphys matches 640001.. run scoreboard players set #t ruby.vphys 640000
execute store result storage ruby.vphys:w o.vs.y float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.scale[2] 10000
execute if score #t ruby.vphys matches ..-1 run scoreboard players set #t ruby.vphys 0
execute if score #t ruby.vphys matches 640001.. run scoreboard players set #t ruby.vphys 640000
execute store result storage ruby.vphys:w o.vs.z float 0.0001 run scoreboard players get #t ruby.vphys
