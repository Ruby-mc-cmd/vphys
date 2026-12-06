data modify storage ruby.vphys:w ek.y set compute default float {type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"ek.y"},0.0f]}
data modify storage ruby.vphys:w pv.x set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pv.x"},{type:"storage",storage:"ruby.vphys:w",path:"ek.x"}]}
data modify storage ruby.vphys:w pv.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pv.y"},{type:"storage",storage:"ruby.vphys:w",path:"ek.y"}]}
data modify storage ruby.vphys:w pv.z set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"pv.z"},{type:"storage",storage:"ruby.vphys:w",path:"ek.z"}]}
execute store result entity @s Motion[0] double 0.0001 run data get storage ruby.vphys:w pv.x 10000
execute store result entity @s Motion[1] double 0.0001 run data get storage ruby.vphys:w pv.y 10000
execute store result entity @s Motion[2] double 0.0001 run data get storage ruby.vphys:w pv.z 10000
data modify storage ruby.vphys:w ec.y set compute default float {type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"ec.y"},0.0f]}
execute store result score #t ruby.vphys run data get storage ruby.vphys:w ec.x 10000
execute if score #t ruby.vphys matches 1501.. run scoreboard players set #t ruby.vphys 1500
execute if score #t ruby.vphys matches ..-1501 run scoreboard players set #t ruby.vphys -1500
execute unless score #t ruby.vphys matches 0 store result score #u ruby.vphys run data get entity @s Pos[0] 10000
execute unless score #t ruby.vphys matches 0 store result entity @s Pos[0] double 0.0001 run scoreboard players operation #u ruby.vphys += #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w ec.y 10000
execute if score #t ruby.vphys matches 1501.. run scoreboard players set #t ruby.vphys 1500
execute if score #t ruby.vphys matches ..-1501 run scoreboard players set #t ruby.vphys -1500
execute unless score #t ruby.vphys matches 0 store result score #u ruby.vphys run data get entity @s Pos[1] 10000
execute unless score #t ruby.vphys matches 0 store result entity @s Pos[1] double 0.0001 run scoreboard players operation #u ruby.vphys += #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w ec.z 10000
execute if score #t ruby.vphys matches 1501.. run scoreboard players set #t ruby.vphys 1500
execute if score #t ruby.vphys matches ..-1501 run scoreboard players set #t ruby.vphys -1500
execute unless score #t ruby.vphys matches 0 store result score #u ruby.vphys run data get entity @s Pos[2] 10000
execute unless score #t ruby.vphys matches 0 store result entity @s Pos[2] double 0.0001 run scoreboard players operation #u ruby.vphys += #t ruby.vphys
