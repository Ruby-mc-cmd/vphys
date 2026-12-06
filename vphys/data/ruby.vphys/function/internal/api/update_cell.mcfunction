execute unless score #ux ruby.vphys >= #x1 ruby.vphys run return 0
execute unless score #ux ruby.vphys <= #x2 ruby.vphys run return 0
execute unless score #uy ruby.vphys >= #y1 ruby.vphys run return 0
execute unless score #uy ruby.vphys <= #y2 ruby.vphys run return 0
execute unless score #uz ruby.vphys >= #z1 ruby.vphys run return 0
execute unless score #uz ruby.vphys <= #z2 ruby.vphys run return 0
execute store result storage ruby.vphys:w sc.x int 1 run scoreboard players get #ux ruby.vphys
execute store result storage ruby.vphys:w sc.y int 1 run scoreboard players get #uy ruby.vphys
execute store result storage ruby.vphys:w sc.z int 1 run scoreboard players get #uz ruby.vphys
scoreboard players operation #t ruby.vphys = #ux ruby.vphys
execute store result storage ruby.vphys:w sc.lx int 1 run scoreboard players operation #t ruby.vphys -= #ox ruby.vphys
scoreboard players operation #t ruby.vphys = #uy ruby.vphys
execute store result storage ruby.vphys:w sc.ly int 1 run scoreboard players operation #t ruby.vphys -= #oy ruby.vphys
execute store result storage ruby.vphys:w sc.ly1 int 1 run scoreboard players add #t ruby.vphys 1
scoreboard players operation #t ruby.vphys = #uz ruby.vphys
execute store result storage ruby.vphys:w sc.lz int 1 run scoreboard players operation #t ruby.vphys -= #oz ruby.vphys
scoreboard players operation #t2 ruby.vphys = #t ruby.vphys
execute store result storage ruby.vphys:w sc.lc int 1 run scoreboard players operation #t ruby.vphys /= #16 ruby.vphys
execute store result storage ruby.vphys:w sc.lo int 1 run scoreboard players operation #t2 ruby.vphys %= #16 ruby.vphys
function ruby.vphys:internal/terrain_scan/at with storage ruby.vphys:w sc
