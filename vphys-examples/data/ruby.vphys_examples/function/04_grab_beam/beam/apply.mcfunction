scoreboard players set #gok ruby.vphys 1
execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
data remove storage ruby.vphys:w o
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.R run return run scoreboard players set #gok ruby.vphys 0
execute store result score #ghm ruby.vphys run compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.m"},0.5f]} 1
scoreboard players operation #ghw ruby.vphys = @s ruby.vphys.gw
data modify storage ruby.vphys:w gtd.x set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.x"},{type:"storage",storage:"ruby.vphys:w",path:"org.x"}]}
data modify storage ruby.vphys:w gtd.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"},{type:"storage",storage:"ruby.vphys:w",path:"org.y"},{type:"storage",storage:"ruby.vphys:w",path:"o.rad"},0.35f]}
data modify storage ruby.vphys:w gtd.z set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.p.z"},{type:"storage",storage:"ruby.vphys:w",path:"org.z"}]}
execute store result storage ruby.vphys:w gn float 1 run scoreboard players get @s ruby.vphys.gn
execute store result storage ruby.vphys:w gW float 1 run scoreboard players get @s ruby.vphys.gw
data modify storage ruby.vphys:w galim set compute default float {type:"mul",inputs:[{type:"max",inputs:[1.0f,{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"gp.dc"},0.25f]}]},0.12f]}
execute unless data storage ruby.vphys:w o{tc:0} if data storage ruby.vphys:w o.tc run data modify storage ruby.vphys:w galim set value 0.045f
function ruby.vphys_examples:04_grab_beam/beam/gen/tclamp
function ruby.vphys_examples:04_grab_beam/beam/gen/err
execute if score #gst ruby.vphys matches 40000.. run return run scoreboard players set #grel ruby.vphys 1
execute if score #gst ruby.vphys matches 30000.. if score #gcl ruby.vphys matches ..999 run function ruby.vphys_examples:04_grab_beam/beam/strain
execute if score #gst ruby.vphys matches ..29999 run data modify storage ruby.vphys:w gp.bk set value 0
execute if score #gcl ruby.vphys matches 1000.. run data modify storage ruby.vphys:w gp.bk set value 0
execute if score #grel ruby.vphys matches 1 run return 0
execute if score #gpk ruby.vphys matches 1 run function ruby.vphys_examples:04_grab_beam/beam/gen/under
execute if score #gpk ruby.vphys matches 1 if score #gun ruby.vphys matches 1.. run return 0
execute unless score @s ruby.vphys.ga = #gnow ruby.vphys run data modify storage ruby.vphys:w o.gpc set value 0.0f
scoreboard players operation @s ruby.vphys.ga = #gnow ruby.vphys
function ruby.vphys_examples:04_grab_beam/beam/gen/rot
function ruby.vphys:internal/terrain_collision/gen/inertia
function ruby.vphys_examples:04_grab_beam/beam/gen/lin
data modify storage ruby.vphys:w o.st set value 0
data modify storage ruby.vphys:w o.jt set value 0
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
function ruby.vphys:internal/object/wake
