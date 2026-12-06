scoreboard players operation #pc0 ruby.vphys = #pc ruby.vphys
scoreboard players operation #pd0 ruby.vphys = #pd ruby.vphys
scoreboard players operation #pc ruby.vphys = #wa ruby.vphys
function ruby.vphys:internal/player_contact/gen/depth_c
execute unless score #pd ruby.vphys matches 2501..15000 run function ruby.vphys:internal/player_contact/block_mode/sticky_undo
