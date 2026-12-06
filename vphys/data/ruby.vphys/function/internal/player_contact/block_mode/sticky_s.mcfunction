scoreboard players operation #pc0 ruby.vphys = #pc ruby.vphys
scoreboard players operation #pd0 ruby.vphys = #pd ruby.vphys
scoreboard players operation #pc ruby.vphys = #sa ruby.vphys
function ruby.vphys:internal/player_contact/gen/depth_c
function ruby.vphys:internal/player_contact/gen/hov
execute if score #hov ruby.vphys matches ..0 run return run function ruby.vphys:internal/player_contact/block_mode/sticky_undo
execute if score #pd ruby.vphys matches 15001.. run return run function ruby.vphys:internal/player_contact/block_mode/sticky_undo
