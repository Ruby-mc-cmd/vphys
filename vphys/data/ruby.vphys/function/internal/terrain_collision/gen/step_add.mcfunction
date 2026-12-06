execute store result score #t ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"b2.e"},right:{type:"storage",storage:"ruby.vphys:w",path:"ste"}} 10000
scoreboard players operation #stp ruby.vphys += #t ruby.vphys
scoreboard players operation #stk ruby.vphys += #t ruby.vphys
data modify storage ruby.vphys:w ste set from storage ruby.vphys:w b2.e
execute if score #stp ruby.vphys matches ..500 run function ruby.vphys:internal/terrain_collision/step_stack
return 1
