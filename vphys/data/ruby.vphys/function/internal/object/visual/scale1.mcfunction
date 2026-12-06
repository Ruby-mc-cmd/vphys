execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.scale 10000
execute if score #t ruby.vphys matches ..-1 run scoreboard players set #t ruby.vphys 0
execute if score #t ruby.vphys matches 640001.. run scoreboard players set #t ruby.vphys 640000
execute store result storage ruby.vphys:w o.vs.x float 0.0001 run scoreboard players get #t ruby.vphys
data modify storage ruby.vphys:w o.vs.y set from storage ruby.vphys:w o.vs.x
data modify storage ruby.vphys:w o.vs.z set from storage ruby.vphys:w o.vs.x
