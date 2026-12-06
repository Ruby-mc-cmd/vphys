scoreboard players set #ly ruby.vphys 165
execute if function ruby.vphys:internal/terrain_scan/rowf run data modify storage ruby.vphys:w colbuf."165" set from storage ruby.vphys:w row
scoreboard players remove #budget ruby.vphys 9
execute if score #lye ruby.vphys matches 166.. if score #budget ruby.vphys matches 1.. positioned ~ ~1 ~ run function ruby.vphys:internal/terrain_scan/by_height/166
