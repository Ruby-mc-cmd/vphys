data modify storage ruby.vphys:w k2 set from storage ruby.vphys:w k
execute store result score #t ruby.vphys run data get storage ruby.vphys:w k2.z
scoreboard players remove #t ruby.vphys 1
execute store result storage ruby.vphys:w k2.z int 1 run scoreboard players get #t ruby.vphys
scoreboard players operation #t2 ruby.vphys = #t ruby.vphys
execute store result storage ruby.vphys:w k2.c int 1 run scoreboard players operation #t ruby.vphys /= #16 ruby.vphys
execute store result storage ruby.vphys:w k2.o int 1 run scoreboard players operation #t2 ruby.vphys %= #16 ruby.vphys
data remove storage ruby.vphys:w cell2
function ruby.vphys:internal/terrain_lookup/get2 with storage ruby.vphys:w k2
execute unless data storage ruby.vphys:w cell2.s run return 0
execute if data storage ruby.vphys:w cell2.o{yp:0b} run return 0
scoreboard players operation #d4 ruby.vphys = #r4 ruby.vphys
scoreboard players operation #d4 ruby.vphys += #fy ruby.vphys
scoreboard players set #ce ruby.vphys 1
