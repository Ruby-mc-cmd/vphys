scoreboard players set #ly ruby.vphys 294
execute if function ruby.vphys:internal/terrain_scan/rowf run data modify storage ruby.vphys:w colbuf."294" set from storage ruby.vphys:w row
scoreboard players remove #budget ruby.vphys 9
execute if score #lye ruby.vphys matches 295.. if score #budget ruby.vphys matches 1.. positioned ~ ~1 ~ run function ruby.vphys:internal/terrain_scan/by_height/295
