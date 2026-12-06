data modify storage ruby.vphys:w lc.x set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a00"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.x"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a10"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a20"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.z"}}]}]}
data modify storage ruby.vphys:w lc.y set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a01"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.x"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a11"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a21"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.z"}}]}]}
data modify storage ruby.vphys:w lc.z set compute default float {type:"add",inputs:[{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a02"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.x"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.x"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a12"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.y"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.y"}}]},{type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.R.a22"},{type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"cw.z"},right:{type:"storage",storage:"ruby.vphys:w",path:"o.p.z"}}]}]}
execute store result score #ce0 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.h.x"},right:{type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"lc.x"}}} 10000
execute store result score #ce1 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.h.y"},right:{type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"lc.y"}}} 10000
execute store result score #ce2 ruby.vphys run compute default float {type:"sub",left:{type:"storage",storage:"ruby.vphys:w",path:"o.h.z"},right:{type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"lc.z"}}} 10000
execute if score #ce0 ruby.vphys matches ..-200 run return 0
execute if score #ce1 ruby.vphys matches ..-200 run return 0
execute if score #ce2 ruby.vphys matches ..-200 run return 0
scoreboard players operation #cr0 ruby.vphys = #ce0 ruby.vphys
scoreboard players operation #cr1 ruby.vphys = #ce1 ruby.vphys
scoreboard players operation #cr2 ruby.vphys = #ce2 ruby.vphys
execute store result score #cv0 ruby.vphys run compute default float {type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a10"}} 1000
execute store result score #cv1 ruby.vphys run compute default float {type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a11"}} 1000
execute store result score #cv2 ruby.vphys run compute default float {type:"abs",input:{type:"storage",storage:"ruby.vphys:w",path:"o.R.a12"}} 1000
scoreboard players set #cva ruby.vphys 0
scoreboard players operation #cvm ruby.vphys = #cv0 ruby.vphys
execute if score #cv1 ruby.vphys > #cvm ruby.vphys run scoreboard players set #cva ruby.vphys 1
scoreboard players operation #cvm ruby.vphys > #cv1 ruby.vphys
execute if score #cv2 ruby.vphys > #cvm ruby.vphys run scoreboard players set #cva ruby.vphys 2
execute if score #cva ruby.vphys matches 0 run scoreboard players remove #ce0 ruby.vphys 500
execute if score #cva ruby.vphys matches 1 run scoreboard players remove #ce1 ruby.vphys 500
execute if score #cva ruby.vphys matches 2 run scoreboard players remove #ce2 ruby.vphys 500
scoreboard players operation #cd ruby.vphys = #ce0 ruby.vphys
scoreboard players set #ca ruby.vphys 0
execute if score #ce1 ruby.vphys < #cd ruby.vphys run scoreboard players set #ca ruby.vphys 1
scoreboard players operation #cd ruby.vphys < #ce1 ruby.vphys
execute if score #ce2 ruby.vphys < #cd ruby.vphys run scoreboard players set #ca ruby.vphys 2
scoreboard players operation #cd ruby.vphys < #ce2 ruby.vphys
execute if score #ca ruby.vphys matches 0 run scoreboard players operation #cd ruby.vphys = #cr0 ruby.vphys
execute if score #ca ruby.vphys matches 1 run scoreboard players operation #cd ruby.vphys = #cr1 ruby.vphys
execute if score #ca ruby.vphys matches 2 run scoreboard players operation #cd ruby.vphys = #cr2 ruby.vphys
execute if score #cd ruby.vphys matches ..-1 run scoreboard players set #cd ruby.vphys 0
execute store result score #cs0 ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"lc.x"} 1000000
execute store result score #cs1 ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"lc.y"} 1000000
execute store result score #cs2 ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"lc.z"} 1000000
execute if score #ca ruby.vphys matches 0 if score #cs0 ruby.vphys matches 0.. run function ruby.vphys:internal/terrain_collision/gen/cn0p
execute if score #ca ruby.vphys matches 0 if score #cs0 ruby.vphys matches ..-1 run function ruby.vphys:internal/terrain_collision/gen/cn0m
execute if score #ca ruby.vphys matches 1 if score #cs1 ruby.vphys matches 0.. run function ruby.vphys:internal/terrain_collision/gen/cn1p
execute if score #ca ruby.vphys matches 1 if score #cs1 ruby.vphys matches ..-1 run function ruby.vphys:internal/terrain_collision/gen/cn1m
execute if score #ca ruby.vphys matches 2 if score #cs2 ruby.vphys matches 0.. run function ruby.vphys:internal/terrain_collision/gen/cn2p
execute if score #ca ruby.vphys matches 2 if score #cs2 ruby.vphys matches ..-1 run function ruby.vphys:internal/terrain_collision/gen/cn2m
scoreboard players add #ccon ruby.vphys 1
execute if score #cd ruby.vphys matches 2001.. run scoreboard players set #cd ruby.vphys 2000
execute store result storage ruby.vphys:w cdep float 0.0001 run scoreboard players get #cd ruby.vphys
function ruby.vphys:internal/terrain_collision/gen/contact_n
