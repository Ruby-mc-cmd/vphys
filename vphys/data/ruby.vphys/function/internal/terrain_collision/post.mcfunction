data remove storage ruby.vphys:w o.pp
execute store result score #py ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"o.p.y"} 1
execute if score #py ruby.vphys < #killy ruby.vphys run data modify storage ruby.vphys:event cause set value "fall"
execute if score #py ruby.vphys < #killy ruby.vphys run scoreboard players set #dead ruby.vphys 1
execute store result score #vl ruby.vphys run compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.v.x"},{type:"storage",storage:"ruby.vphys:w",path:"o.v.y"},{type:"storage",storage:"ruby.vphys:w",path:"o.v.z"}]} 10000
execute store result score #wl ruby.vphys run compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"o.w.x"},{type:"storage",storage:"ruby.vphys:w",path:"o.w.y"},{type:"storage",storage:"ruby.vphys:w",path:"o.w.z"}]} 10000
scoreboard players operation #touch ruby.vphys = #ocon ruby.vphys
scoreboard players operation #touch ruby.vphys += #ccon ruby.vphys
execute if data storage ruby.vphys:w contacts[0] run scoreboard players set #touch ruby.vphys 1
execute store result storage ruby.vphys:w o.tc int 1 run scoreboard players get #touch ruby.vphys
scoreboard players set #tip ruby.vphys 0
execute if score #ocon ruby.vphys matches 0 if score #touch ruby.vphys matches 1.. if score #vl ruby.vphys matches ..150 if score #wl ruby.vphys matches ..400 run function ruby.vphys:internal/terrain_collision/tip_check
execute if score #tip ruby.vphys matches 0 if score #onc ruby.vphys matches 0 if score #touch ruby.vphys matches 1.. if score #vl ruby.vphys matches ..150 if score #wl ruby.vphys matches ..400 run function ruby.vphys:internal/terrain_collision/gen/rest_damp
execute if score #onc ruby.vphys matches 1 run function ruby.vphys:internal/terrain_collision/gen/rest_damp_plat
scoreboard players set #slow ruby.vphys 0
execute if score #vl ruby.vphys matches ..60 if score #wl ruby.vphys matches ..200 run scoreboard players set #slow ruby.vphys 1
execute if score #slow ruby.vphys matches 0 run data modify storage ruby.vphys:w o.st set value 0
execute if score #touch ruby.vphys matches 0 run return 0
execute if score #flow ruby.vphys matches 1 run return 0
execute if score #feb ruby.vphys matches 1 run return 0
execute if function ruby.vphys:internal/terrain_collision/jitter run return 0
execute if score #slow ruby.vphys matches 0 run return 0
execute store result score #st ruby.vphys run data get storage ruby.vphys:w o.st
scoreboard players add #st ruby.vphys 1
execute store result storage ruby.vphys:w o.st int 1 run scoreboard players get #st ruby.vphys
execute if score #tip ruby.vphys matches 0 if score #st ruby.vphys >= #sleep_ticks ruby.vphys run return run function ruby.vphys:internal/object/sleep
scoreboard players operation #t ruby.vphys = #sleep_ticks ruby.vphys
scoreboard players operation #t ruby.vphys *= #3 ruby.vphys
execute if score #tip ruby.vphys matches 1 if score #st ruby.vphys >= #t ruby.vphys run function ruby.vphys:internal/object/sleep
