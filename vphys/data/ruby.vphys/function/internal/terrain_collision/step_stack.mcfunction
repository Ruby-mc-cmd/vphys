scoreboard players add #sti ruby.vphys 1
execute if score #sti ruby.vphys matches 4.. run return 0
data modify storage ruby.vphys:w f2.x set from storage ruby.vphys:w f.x
data modify storage ruby.vphys:w f2.z set from storage ruby.vphys:w f.z
execute store result score #ste ruby.vphys run data get storage ruby.vphys:w ste 10000
execute if score #ste ruby.vphys matches 9999.. run return run function ruby.vphys:internal/terrain_collision/step_up_cell
execute store result storage ruby.vphys:w f2.y float 0.0001 run scoreboard players add #ste ruby.vphys 20
data modify storage ruby.vphys:w sbx set value []
data modify storage ruby.vphys:w sbx append from storage ruby.vphys:w scl.s[]
data modify storage ruby.vphys:w sbx append from storage ruby.vphys:w scl.u[]
execute if data storage ruby.vphys:w sbx[0] run function ruby.vphys:internal/terrain_collision/step_find
