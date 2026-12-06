data modify storage ruby.vphys:w k2 set from storage ruby.vphys:w k
execute store result score #t ruby.vphys run data get storage ruby.vphys:w k2.x
scoreboard players remove #t ruby.vphys 1
execute store result storage ruby.vphys:w k2.x int 1 run scoreboard players get #t ruby.vphys
data remove storage ruby.vphys:w cell2
function ruby.vphys:internal/terrain_lookup/get2 with storage ruby.vphys:w k2
execute unless data storage ruby.vphys:w cell2.s run return 0
execute if data storage ruby.vphys:w cell2.o{yp:0b} run return 0
scoreboard players operation #d0 ruby.vphys = #r0 ruby.vphys
scoreboard players operation #d0 ruby.vphys += #fy ruby.vphys
scoreboard players set #ce ruby.vphys 1
