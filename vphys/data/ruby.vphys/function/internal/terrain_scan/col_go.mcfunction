execute store result storage ruby.vphys:w sc.x int 1 run scoreboard players get #cx ruby.vphys
execute store result storage ruby.vphys:w sc.y int 1 run scoreboard players get #cy ruby.vphys
execute store result storage ruby.vphys:w sc.z int 1 run scoreboard players get #cz0 ruby.vphys
scoreboard players operation #t ruby.vphys = #iy2 ruby.vphys
execute store result storage ruby.vphys:w sc.hm int 1 run scoreboard players operation #t ruby.vphys -= #cy ruby.vphys
scoreboard players operation #t ruby.vphys = #cx ruby.vphys
execute store result storage ruby.vphys:w sc.lx int 1 run scoreboard players operation #t ruby.vphys -= #ox ruby.vphys
execute store result storage ruby.vphys:w sc.lc int 1 run scoreboard players get #lc ruby.vphys
execute if score #cy ruby.vphys = #iy1 ruby.vphys run data modify storage ruby.vphys:w colbuf set value {}
scoreboard players operation #ly0 ruby.vphys = #cy ruby.vphys
scoreboard players operation #ly0 ruby.vphys -= #oy ruby.vphys
execute store result storage ruby.vphys:w sc.ly int 1 run scoreboard players get #ly0 ruby.vphys
scoreboard players remove #ly0 ruby.vphys 1
scoreboard players operation #ly ruby.vphys = #ly0 ruby.vphys
scoreboard players remove #budget ruby.vphys 52
function ruby.vphys:internal/terrain_scan/col_at with storage ruby.vphys:w sc
execute if score #pause ruby.vphys matches 1 run return 0
scoreboard players operation #t ruby.vphys = #ly ruby.vphys
scoreboard players operation #t ruby.vphys -= #ly0 ruby.vphys
scoreboard players operation #t ruby.vphys *= #rn ruby.vphys
scoreboard players operation #done ruby.vphys += #t ruby.vphys
scoreboard players operation #cy ruby.vphys = #ly ruby.vphys
scoreboard players operation #cy ruby.vphys += #oy ruby.vphys
scoreboard players add #cy ruby.vphys 1
execute if score #cy ruby.vphys > #iy2 ruby.vphys run function ruby.vphys:internal/terrain_scan/col_end
execute if score #phase ruby.vphys matches 1 if score #budget ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_scan/col_go
