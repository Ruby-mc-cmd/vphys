execute unless data storage ruby.vphys:config {scan_gamerule:1} run return 0
execute store result score #t ruby.vphys run data get storage ruby.vphys:config scan_budget
scoreboard players set #k3 ruby.vphys 3
scoreboard players operation #t ruby.vphys *= #k3 ruby.vphys
scoreboard players add #t ruby.vphys 100000
execute store result score #a ruby.vphys run gamerule max_command_sequence_length
execute if score #a ruby.vphys >= #t ruby.vphys run return 0
execute store result storage ruby.vphys:map grs.v int 1 run scoreboard players get #a ruby.vphys
execute store result storage ruby.vphys:w gru.v int 1 run scoreboard players get #t ruby.vphys
function ruby.vphys:internal/terrain_scan/gamerule_set with storage ruby.vphys:w gru
