scoreboard players set #own ruby.vphys 0
execute if score @s ruby.vphys.id = #ggi ruby.vphys run scoreboard players set #own ruby.vphys 1
execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.R run return 0
function ruby.vphys:internal/player_contact/gen/sat
function ruby.vphys:internal/player_contact/gen/minax
execute if score #pd ruby.vphys matches ..-25000 run return 0
scoreboard players operation #oid ruby.vphys = @s ruby.vphys.id
execute if score #oid ruby.vphys = #si ruby.vphys run function ruby.vphys:internal/player_contact/block_mode/sticky_s
execute if score #oid ruby.vphys = #wi ruby.vphys run function ruby.vphys:internal/player_contact/block_mode/sticky_w
function ruby.vphys:internal/player_contact/gen/normal
execute store result score #pny ruby.vphys run data get storage ruby.vphys:w pn.y 1000
execute if score #pny ruby.vphys matches ..-500 run return run function ruby.vphys:internal/player_contact/block_mode/sup
function ruby.vphys:internal/player_contact/block_mode/wall
