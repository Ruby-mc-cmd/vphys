$execute positioned $(x) $(y) $(z) unless loaded ~ ~ ~ run return run scoreboard players set #pause ruby.vphys 1
scoreboard players set #wait ruby.vphys 0
$execute positioned $(x) $(y) $(z) store result score #xnz ruby.vphys if blocks ~ ~ ~ ~ ~$(hm) ~15 ~ ~ ~ masked
execute if score #xnz ruby.vphys matches 0 if score #upend ruby.vphys matches 0 run return run scoreboard players operation #ly ruby.vphys = #lye ruby.vphys
$execute positioned $(x) $(y) $(z) run function ruby.vphys:internal/terrain_scan/by_height/$(ly)
