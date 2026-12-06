execute store result storage ruby.vphys:w sc.x int 1 run scoreboard players get #cx ruby.vphys
execute store result storage ruby.vphys:w sc.y int 1 run scoreboard players get #cy ruby.vphys
execute store result storage ruby.vphys:w sc.z int 1 run scoreboard players get #cz ruby.vphys
function ruby.vphys:internal/terrain_scan/row_at with storage ruby.vphys:w sc
execute if score #pause ruby.vphys matches 1 run return 0
execute if score #cz ruby.vphys > #kz2 ruby.vphys run function ruby.vphys:internal/terrain_scan/next_row
execute if score #phase ruby.vphys matches 1 if score #budget ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_scan/chunk_scan_a
