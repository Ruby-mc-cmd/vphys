scoreboard players set #ly ruby.vphys 89
execute if function ruby.vphys:internal/terrain_scan/rowf run data modify storage ruby.vphys:w colbuf."89" set from storage ruby.vphys:w row
scoreboard players remove #budget ruby.vphys 9
execute if score #lye ruby.vphys matches 90.. if score #budget ruby.vphys matches 1.. positioned ~ ~1 ~ run function ruby.vphys:internal/terrain_scan/by_height/90
