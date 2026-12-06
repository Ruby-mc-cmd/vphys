scoreboard players set #sup ruby.vphys 1
scoreboard players operation #nsi ruby.vphys = #oid ruby.vphys
scoreboard players operation #nsa ruby.vphys = #pc ruby.vphys
execute if score #own ruby.vphys matches 1 run return 0
scoreboard players set #stmp ruby.vphys 0
execute if score #sp ruby.vphys matches 0 run function ruby.vphys:internal/player_contact/block_mode/stomp
execute if score #stmp ruby.vphys matches 2 run return 0
execute if entity @s[tag=ruby.vphys.sleep] unless score #sp ruby.vphys matches 0 unless score #pmov ruby.vphys matches 1 run return 0
execute if entity @s[tag=ruby.vphys.sleep] run function ruby.vphys:internal/player_contact/block_mode/gen/heavy_sup
execute if entity @s[tag=ruby.vphys.sleep] if score #t ruby.vphys matches 1.. if score #stmp ruby.vphys matches 1 run function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
execute if entity @s[tag=ruby.vphys.sleep] if score #t ruby.vphys matches 1.. run return 0
function ruby.vphys:internal/player_contact/block_mode/gen/weight
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
function ruby.vphys:internal/object/wake
