scoreboard players add #xk ruby.vphys 1
execute store result storage ruby.vphys:w xr.k float 1 run scoreboard players get #xk ruby.vphys
data modify storage ruby.vphys:w xr.t set compute default float {type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"xr.k"},right:{type:"storage",storage:"ruby.vphys:w",path:"xr.n1"}}
execute store result score #skx ruby.vphys run compute default float {type:"floor",input:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xr.o.x"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xr.d.x"},{type:"storage",storage:"ruby.vphys:w",path:"xr.t"}]}]}} 1
execute store result score #sky ruby.vphys run compute default float {type:"floor",input:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xr.o.y"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xr.d.y"},{type:"storage",storage:"ruby.vphys:w",path:"xr.t"}]}]}} 1
execute store result score #skz ruby.vphys run compute default float {type:"floor",input:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xr.o.z"},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xr.d.z"},{type:"storage",storage:"ruby.vphys:w",path:"xr.t"}]}]}} 1
scoreboard players set #t ruby.vphys 0
execute unless score #skx ruby.vphys = #lkx ruby.vphys run scoreboard players set #t ruby.vphys 1
execute unless score #sky ruby.vphys = #lky ruby.vphys run scoreboard players set #t ruby.vphys 1
execute unless score #skz ruby.vphys = #lkz ruby.vphys run scoreboard players set #t ruby.vphys 1
execute if score #t ruby.vphys matches 1 run function ruby.vphys:internal/explosion/ray_cell
execute if score #xlc ruby.vphys matches 0 run return 0
execute if score #xk ruby.vphys < #xn ruby.vphys run function ruby.vphys:internal/explosion/ray
