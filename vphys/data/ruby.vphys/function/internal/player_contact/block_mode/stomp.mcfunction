execute store result score #imp ruby.vphys run compute default float {type:"mul",inputs:[{type:"sqrt",input:{type:"mul",inputs:[{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pl.fs"},0.0f]},0.16f]}},{type:"div",left:{type:"storage",storage:"ruby.vphys:w",path:"pmass"},right:{type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pmass"},{type:"storage",storage:"ruby.vphys:w",path:"o.m"}]}},{type:"storage",storage:"ruby.vphys:w",path:"pstomp"}]} 100000
execute unless score #imp ruby.vphys >= #imp_ev ruby.vphys run return 0
scoreboard players set #stmp ruby.vphys 1
scoreboard players operation #isc ruby.vphys = #imp ruby.vphys
scoreboard players operation #isc ruby.vphys /= #50 ruby.vphys
execute as @a[tag=ruby.vphys.pcur,limit=1] run function ruby.vphys:internal/impact/set
scoreboard players set #dead ruby.vphys 0
data modify storage ruby.vphys:event source set value "stomp"
execute at @s run function ruby.vphys:internal/terrain_collision/impact
data remove storage ruby.vphys:event source
execute if score #dead ruby.vphys matches 1 run scoreboard players set #stmp ruby.vphys 2
execute if score #dead ruby.vphys matches 1 at @s run function ruby.vphys:internal/object/die
scoreboard players set #dead ruby.vphys 0
