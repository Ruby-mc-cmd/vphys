scoreboard players operation #lkx ruby.vphys = #skx ruby.vphys
scoreboard players operation #lky ruby.vphys = #sky ruby.vphys
scoreboard players operation #lkz ruby.vphys = #skz ruby.vphys
execute store result storage ruby.vphys:w xk.x int 1 run scoreboard players get #skx ruby.vphys
execute store result storage ruby.vphys:w xk.y int 1 run scoreboard players get #sky ruby.vphys
execute store result storage ruby.vphys:w xk.z int 1 run scoreboard players get #skz ruby.vphys
scoreboard players operation #t ruby.vphys = #skz ruby.vphys
scoreboard players operation #t2 ruby.vphys = #skz ruby.vphys
execute store result storage ruby.vphys:w xk.c int 1 run scoreboard players operation #t ruby.vphys /= #16 ruby.vphys
execute store result storage ruby.vphys:w xk.o int 1 run scoreboard players operation #t2 ruby.vphys %= #16 ruby.vphys
data remove storage ruby.vphys:w xcell
execute store success score #xh ruby.vphys run function ruby.vphys:internal/explosion/map_get with storage ruby.vphys:w xk
execute if score #xh ruby.vphys matches 0 run return 0
execute if data storage ruby.vphys:w xcell{full:1b} run return run scoreboard players set #xlc ruby.vphys 0
execute store result storage ruby.vphys:w xr.kx float 1 run scoreboard players get #skx ruby.vphys
execute store result storage ruby.vphys:w xr.ky float 1 run scoreboard players get #sky ruby.vphys
execute store result storage ruby.vphys:w xr.kz float 1 run scoreboard players get #skz ruby.vphys
data modify storage ruby.vphys:w xbx set value []
data modify storage ruby.vphys:w xbx append from storage ruby.vphys:w xcell.s[]
data modify storage ruby.vphys:w xbx append from storage ruby.vphys:w xcell.u[]
execute if data storage ruby.vphys:w xbx[0] run function ruby.vphys:internal/explosion/ray_box
