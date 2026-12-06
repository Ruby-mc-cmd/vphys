execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.offset[0] 10000
execute if score #t ruby.vphys matches ..-160001 run scoreboard players set #t ruby.vphys -160000
execute if score #t ruby.vphys matches 160001.. run scoreboard players set #t ruby.vphys 160000
execute store result storage ruby.vphys:w o.vo.x float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.offset[1] 10000
execute if score #t ruby.vphys matches ..-160001 run scoreboard players set #t ruby.vphys -160000
execute if score #t ruby.vphys matches 160001.. run scoreboard players set #t ruby.vphys 160000
execute store result storage ruby.vphys:w o.vo.y float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.offset[2] 10000
execute if score #t ruby.vphys matches ..-160001 run scoreboard players set #t ruby.vphys -160000
execute if score #t ruby.vphys matches 160001.. run scoreboard players set #t ruby.vphys 160000
execute store result storage ruby.vphys:w o.vo.z float 0.0001 run scoreboard players get #t ruby.vphys
