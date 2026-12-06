$execute positioned $(x1) $(y1) $(z1) unless loaded ~ ~ ~ run return run scoreboard players set #pause ruby.vphys 1
scoreboard players set #cchk ruby.vphys 1
scoreboard players set #cnz ruby.vphys 1
$execute store result score #cnz ruby.vphys if blocks $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) $(x1) $(y1) $(z1) masked
execute if score #cnz ruby.vphys matches 1.. run return 0
scoreboard players operation #done ruby.vphys += #cvol ruby.vphys
scoreboard players remove #budget ruby.vphys 20
scoreboard players set #phase ruby.vphys 2
