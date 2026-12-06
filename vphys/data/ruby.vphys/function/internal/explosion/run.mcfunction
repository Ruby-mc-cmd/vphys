execute store result score #xex ruby.vphys run data get storage ruby.vphys:w xp.x 10000
scoreboard players operation #xex ruby.vphys -= #ox4 ruby.vphys
execute store result storage ruby.vphys:w xp.e.x float 0.0001 run scoreboard players get #xex ruby.vphys
execute store result score #xey ruby.vphys run data get storage ruby.vphys:w xp.y 10000
scoreboard players operation #xey ruby.vphys -= #oy4 ruby.vphys
execute store result storage ruby.vphys:w xp.e.y float 0.0001 run scoreboard players get #xey ruby.vphys
execute store result score #xez ruby.vphys run data get storage ruby.vphys:w xp.z 10000
scoreboard players operation #xez ruby.vphys -= #oz4 ruby.vphys
execute store result storage ruby.vphys:w xp.e.z float 0.0001 run scoreboard players get #xez ruby.vphys
execute store result storage ruby.vphys:w xp.power float 0.001 run data get storage ruby.vphys:w xp.power 1000
execute store result storage ruby.vphys:w xp.r_obj float 0.001 run data get storage ruby.vphys:w xp.r_obj 1000
execute store result storage ruby.vphys:w xp.r_player float 0.001 run data get storage ruby.vphys:w xp.r_player 1000
execute store result storage ruby.vphys:w xp.impulse float 0.001 run data get storage ruby.vphys:w xp.impulse 1000
execute store result storage ruby.vphys:w xp.knockback float 0.001 run data get storage ruby.vphys:w xp.knockback 1000
execute store result storage ruby.vphys:w xp.damage float 0.001 run data get storage ruby.vphys:w xp.damage 1000
execute store result storage ruby.vphys:w xp.up float 0.001 run data get storage ruby.vphys:w xp.up 1000
execute store result score #xro ruby.vphys run compute default float {type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.r_obj"},0.0f]},64.0f]} 10000
execute store result score #xrp ruby.vphys run compute default float {type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.r_player"},0.0f]},64.0f]} 10000
execute store result score #xlos ruby.vphys run data get storage ruby.vphys:w xp.los
execute store result score #xfx ruby.vphys run data get storage ruby.vphys:w xp.fx
data modify storage ruby.vphys:w xp.J0 set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.impulse"},{type:"storage",storage:"ruby.vphys:w",path:"xp.power"},0.05f]}
data modify storage ruby.vphys:w xp.K0 set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.knockback"},{type:"storage",storage:"ruby.vphys:w",path:"xp.power"},0.05f]}
data modify storage ruby.vphys:w xp.D0 set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.damage"},{type:"storage",storage:"ruby.vphys:w",path:"xp.power"}]}
execute store result storage ruby.vphys:w xp.rmax float 0.001 run scoreboard players get #rmax ruby.vphys
data modify storage ruby.vphys:w xp.rs_o set compute default float {type:"add",inputs:[{type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.r_obj"},0.0f]},64.0f]},{type:"storage",storage:"ruby.vphys:w",path:"xp.rmax"},0.05f]}
data modify storage ruby.vphys:w xp.rs_p set compute default float {type:"add",inputs:[{type:"min",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.r_player"},0.0f]},64.0f]},4.0f]}
data modify storage ruby.vphys:w xr.o.x set from storage ruby.vphys:w xp.e.x
data modify storage ruby.vphys:w xr.o.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xp.e.y"},0.1f]}
data modify storage ruby.vphys:w xr.o.z set from storage ruby.vphys:w xp.e.z
execute if score #xfx ruby.vphys matches 1 run function ruby.vphys:internal/explosion/fx
data modify storage ruby.vphys:event source set value "explosion"
execute if score #xro ruby.vphys matches 1.. run function ruby.vphys:internal/explosion/objs with storage ruby.vphys:w xp
execute if score #xrp ruby.vphys matches 1.. run function ruby.vphys:internal/explosion/players with storage ruby.vphys:w xp
data remove storage ruby.vphys:event source
