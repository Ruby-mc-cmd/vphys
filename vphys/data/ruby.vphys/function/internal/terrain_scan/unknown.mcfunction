function ruby.vphys:internal/terrain_scan/full
scoreboard players add #unknown ruby.vphys 1
execute if score #unknown ruby.vphys matches ..64 run function ruby.vphys:internal/terrain_scan/unknown_pos
