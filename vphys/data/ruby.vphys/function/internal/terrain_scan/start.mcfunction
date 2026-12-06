execute store result score #a ruby.vphys run data get storage ruby.vphys:w req.x1
execute store result score #b ruby.vphys run data get storage ruby.vphys:w req.x2
scoreboard players operation #x1 ruby.vphys = #a ruby.vphys
scoreboard players operation #x1 ruby.vphys < #b ruby.vphys
scoreboard players operation #x2 ruby.vphys = #a ruby.vphys
scoreboard players operation #x2 ruby.vphys > #b ruby.vphys
execute store result score #a ruby.vphys run data get storage ruby.vphys:w req.y1
execute store result score #b ruby.vphys run data get storage ruby.vphys:w req.y2
scoreboard players operation #y1 ruby.vphys = #a ruby.vphys
scoreboard players operation #y1 ruby.vphys < #b ruby.vphys
scoreboard players operation #y2 ruby.vphys = #a ruby.vphys
scoreboard players operation #y2 ruby.vphys > #b ruby.vphys
execute store result score #a ruby.vphys run data get storage ruby.vphys:w req.z1
execute store result score #b ruby.vphys run data get storage ruby.vphys:w req.z2
scoreboard players operation #z1 ruby.vphys = #a ruby.vphys
scoreboard players operation #z1 ruby.vphys < #b ruby.vphys
scoreboard players operation #z2 ruby.vphys = #a ruby.vphys
scoreboard players operation #z2 ruby.vphys > #b ruby.vphys
execute if score #y1 ruby.vphys matches ..-65 run scoreboard players set #y1 ruby.vphys -64
execute if score #y2 ruby.vphys matches 320.. run scoreboard players set #y2 ruby.vphys 319
scoreboard players operation #t ruby.vphys = #y1 ruby.vphys
scoreboard players add #t ruby.vphys 398
execute if score #y2 ruby.vphys > #t ruby.vphys run scoreboard players operation #y2 ruby.vphys = #t ruby.vphys
data modify storage ruby.vphys:state region set from storage ruby.vphys:w req
scoreboard players set #16 ruby.vphys 16
scoreboard players operation #ox ruby.vphys = #x1 ruby.vphys
scoreboard players operation #oy ruby.vphys = #y1 ruby.vphys
scoreboard players operation #oz ruby.vphys = #z1 ruby.vphys
scoreboard players operation #oz ruby.vphys /= #16 ruby.vphys
scoreboard players operation #oz ruby.vphys *= #16 ruby.vphys
scoreboard players set #k ruby.vphys 10000
scoreboard players operation #ox4 ruby.vphys = #ox ruby.vphys
scoreboard players operation #ox4 ruby.vphys *= #k ruby.vphys
scoreboard players operation #oy4 ruby.vphys = #oy ruby.vphys
scoreboard players operation #oy4 ruby.vphys *= #k ruby.vphys
scoreboard players operation #oz4 ruby.vphys = #oz ruby.vphys
scoreboard players operation #oz4 ruby.vphys *= #k ruby.vphys
execute store result score #killy ruby.vphys run data get storage ruby.vphys:config kill_depth
scoreboard players operation #killy ruby.vphys *= #-1 ruby.vphys
data modify storage ruby.vphys:map b set value {}
data modify storage ruby.vphys:map ready set value 0b
execute store result storage ruby.vphys:map origin.x int 1 run scoreboard players get #ox ruby.vphys
execute store result storage ruby.vphys:map origin.y int 1 run scoreboard players get #oy ruby.vphys
execute store result storage ruby.vphys:map origin.z int 1 run scoreboard players get #oz ruby.vphys
scoreboard players operation #ix1 ruby.vphys = #x1 ruby.vphys
scoreboard players operation #ix2 ruby.vphys = #x2 ruby.vphys
scoreboard players operation #iy1 ruby.vphys = #y1 ruby.vphys
scoreboard players operation #iy2 ruby.vphys = #y2 ruby.vphys
scoreboard players operation #iz1 ruby.vphys = #z1 ruby.vphys
scoreboard players operation #iz2 ruby.vphys = #z2 ruby.vphys
function ruby.vphys:internal/terrain_scan/cleanup
function ruby.vphys:internal/terrain_scan/iter_begin
scoreboard players set #scanning ruby.vphys 1
function ruby.vphys:internal/terrain_scan/gamerule_up
function ruby.vphys:internal/terrain_scan/preload
