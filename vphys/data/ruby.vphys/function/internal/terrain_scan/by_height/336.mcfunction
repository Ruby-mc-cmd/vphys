scoreboard players set #ly ruby.vphys 336
execute if function ruby.vphys:internal/terrain_scan/rowf run data modify storage ruby.vphys:w colbuf."336" set from storage ruby.vphys:w row
scoreboard players remove #budget ruby.vphys 9
execute if score #lye ruby.vphys matches 337.. if score #budget ruby.vphys matches 1.. positioned ~ ~1 ~ run function ruby.vphys:internal/terrain_scan/by_height/337
