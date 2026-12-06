execute store result score #stp ruby.vphys run compute default float {type:"sub",left:{type:"add",inputs:[{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b.e"},right:{type:"storage",storage:"ruby.vphys:w",path:"f.y"}},{type:"storage",storage:"ruby.vphys:w",path:"r.y"},{type:"storage",storage:"ruby.vphys:w",path:"o.h.y"}]},right:{type:"storage",storage:"ruby.vphys:w",path:"sth"}} 10000
scoreboard players set #stk ruby.vphys 0
execute if score #stp ruby.vphys matches 501.. run return run function ruby.vphys:internal/terrain_collision/step_no
execute store result score #t ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"sth"} 10000
scoreboard players operation #t ruby.vphys += #stp ruby.vphys
execute if score #t ruby.vphys matches ..500 run scoreboard players operation #stp ruby.vphys -= #t ruby.vphys
data modify storage ruby.vphys:w sk set from storage ruby.vphys:w k
data modify storage ruby.vphys:w scl set from storage ruby.vphys:w cell
data modify storage ruby.vphys:w ste set from storage ruby.vphys:w b.e
scoreboard players set #sti ruby.vphys 0
function ruby.vphys:internal/terrain_collision/step_stack
execute if score #stp ruby.vphys matches 501.. run return run function ruby.vphys:internal/terrain_collision/step_no
scoreboard players set #d3 ruby.vphys -100000
