execute store result score #t ruby.vphys run data get storage ruby.vphys:w sk.y
execute store result storage ruby.vphys:w sk.y int 1 run scoreboard players add #t ruby.vphys 1
data remove storage ruby.vphys:w cell2
execute store success score #h2 ruby.vphys run function ruby.vphys:internal/terrain_lookup/get2 with storage ruby.vphys:w sk
execute if score #h2 ruby.vphys matches 0 run return 0
data modify storage ruby.vphys:w scl set from storage ruby.vphys:w cell2
data modify storage ruby.vphys:w f2.y set value 0.002f
data modify storage ruby.vphys:w ste set value 0.0f
data modify storage ruby.vphys:w sbx set value []
data modify storage ruby.vphys:w sbx append from storage ruby.vphys:w scl.s[]
data modify storage ruby.vphys:w sbx append from storage ruby.vphys:w scl.u[]
execute if data storage ruby.vphys:w sbx[0] run function ruby.vphys:internal/terrain_collision/step_find
