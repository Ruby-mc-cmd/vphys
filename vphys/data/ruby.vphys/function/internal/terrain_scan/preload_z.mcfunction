scoreboard players operation #t ruby.vphys = #fcx ruby.vphys
execute store result storage ruby.vphys:w fq.x int 1 run scoreboard players operation #t ruby.vphys *= #16 ruby.vphys
scoreboard players operation #t ruby.vphys = #fcz ruby.vphys
execute store result storage ruby.vphys:w fq.z int 1 run scoreboard players operation #t ruby.vphys *= #16 ruby.vphys
function ruby.vphys:internal/terrain_scan/preload_one with storage ruby.vphys:w fq
scoreboard players add #fcz ruby.vphys 1
execute if score #fcz ruby.vphys <= #kcz2 ruby.vphys run function ruby.vphys:internal/terrain_scan/preload_z
