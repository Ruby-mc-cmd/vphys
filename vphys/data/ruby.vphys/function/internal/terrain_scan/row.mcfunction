execute unless loaded ~ ~ ~ run return run scoreboard players set #pause ruby.vphys 1
scoreboard players set #wait ruby.vphys 0
function ruby.vphys:internal/terrain_scan/keys
function ruby.vphys:internal/terrain_scan/erase_own with storage ruby.vphys:w sc
execute unless block ~ ~ ~ #ruby.vphys:shape/empty run function ruby.vphys:internal/terrain_scan/solid_k
scoreboard players remove #budget ruby.vphys 20
scoreboard players add #done ruby.vphys 1
scoreboard players add #cz ruby.vphys 1
execute if score #cz ruby.vphys <= #kz2 ruby.vphys if score #budget ruby.vphys matches 1.. positioned ~ ~ ~1 run function ruby.vphys:internal/terrain_scan/row
