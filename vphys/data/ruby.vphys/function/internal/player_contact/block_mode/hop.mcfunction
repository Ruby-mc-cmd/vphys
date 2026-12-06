scoreboard players set @s ruby.vphys.hp 8
execute store result storage ruby.vphys:w pl.o float 0.0001 run scoreboard players get #step ruby.vphys
data modify storage ruby.vphys:w pl.dl.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.dl.y"},{type:"min",inputs:[0.42f,{type:"add",inputs:[0.12f,{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.o"},0.5f]}]}]},0.0784f]}
