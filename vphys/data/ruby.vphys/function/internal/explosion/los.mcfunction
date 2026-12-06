scoreboard players set #xlc ruby.vphys 1
data modify storage ruby.vphys:w xr.d.x set compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"xq.t.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"xr.o.x"}}
data modify storage ruby.vphys:w xr.d.y set compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"xq.t.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"xr.o.y"}}
data modify storage ruby.vphys:w xr.d.z set compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"xq.t.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"xr.o.z"}}
execute store result score #xn ruby.vphys run compute default float {type:"mul",inputs:[{type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xr.d.x"},{type:"storage",storage:"ruby.vphys:w",path:"xr.d.y"},{type:"storage",storage:"ruby.vphys:w",path:"xr.d.z"}]},2.0f]} 1
scoreboard players operation #t ruby.vphys = #xn ruby.vphys
scoreboard players add #t ruby.vphys 1
execute store result storage ruby.vphys:w xr.n1 float 1 run scoreboard players get #t ruby.vphys
execute store result score #lkx ruby.vphys run compute default float {type:"floor",input:{type:"storage",storage:"ruby.vphys:w",path:"xr.o.x"}} 1
execute store result score #lky ruby.vphys run compute default float {type:"floor",input:{type:"storage",storage:"ruby.vphys:w",path:"xr.o.y"}} 1
execute store result score #lkz ruby.vphys run compute default float {type:"floor",input:{type:"storage",storage:"ruby.vphys:w",path:"xr.o.z"}} 1
scoreboard players set #xk ruby.vphys 0
execute if score #xn ruby.vphys matches 1.. run function ruby.vphys:internal/explosion/ray
