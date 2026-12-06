execute store result score #t ruby.vphys run compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"a.size[0]"},{type:"storage",storage:"ruby.vphys:w",path:"a.size[1]"},{type:"storage",storage:"ruby.vphys:w",path:"a.size[2]"}]} 500
scoreboard players operation #u ruby.vphys = #t ruby.vphys
scoreboard players add #t ruby.vphys 600
execute store result storage ruby.vphys:w sp.d float 0.001 run scoreboard players get #t ruby.vphys
scoreboard players add #u ruby.vphys 50
execute if score #u ruby.vphys matches ..999 run scoreboard players set #u ruby.vphys 1000
execute store result storage ruby.vphys:w sp.h float 0.001 run scoreboard players get #u ruby.vphys
scoreboard players set #sprot ruby.vphys 200
function ruby.vphys:internal/spawn/front_at with storage ruby.vphys:w sp
scoreboard players set #sprot ruby.vphys 0
