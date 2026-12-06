data remove storage ruby.vphys:w o.prot
execute if data storage ruby.vphys:w o.pv run data modify storage ruby.vphys:w o.pv set value {x:0.0f,y:0.0f,z:0.0f}
execute if data storage ruby.vphys:w o.pw run data modify storage ruby.vphys:w o.pw set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w o.v set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w o.w set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w o.st set value 0
data modify storage ruby.vphys:w sup set value []
data modify storage ruby.vphys:w sup append from storage ruby.vphys:w contacts[{f:3}]
execute unless data storage ruby.vphys:w sup[0] if score #supid ruby.vphys matches 1.. run data modify storage ruby.vphys:w sup append value {obj:1}
execute if data storage ruby.vphys:w sup[0].obj run execute store result storage ruby.vphys:w sup[0].obj int 1 run scoreboard players get #supid ruby.vphys
execute unless data storage ruby.vphys:w sup[0] run data modify storage ruby.vphys:w sup append from storage ruby.vphys:w contacts[0]
function ruby.vphys:internal/object/storage_io/save_support with storage ruby.vphys:w id
tag @s add ruby.vphys.sleep
