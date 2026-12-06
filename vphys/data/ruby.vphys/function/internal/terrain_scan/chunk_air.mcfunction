scoreboard players operation #t ruby.vphys = #kx2 ruby.vphys
scoreboard players operation #t ruby.vphys -= #kx1 ruby.vphys
scoreboard players add #t ruby.vphys 1
scoreboard players operation #a ruby.vphys = #iy2 ruby.vphys
scoreboard players operation #a ruby.vphys -= #iy1 ruby.vphys
scoreboard players add #a ruby.vphys 1
scoreboard players operation #t ruby.vphys *= #a ruby.vphys
scoreboard players operation #t ruby.vphys *= #rn ruby.vphys
scoreboard players operation #cvol ruby.vphys = #t ruby.vphys
execute if score #cvol ruby.vphys matches 32769.. run return run scoreboard players set #cchk ruby.vphys 1
execute store result storage ruby.vphys:w sca.x1 int 1 run scoreboard players get #kx1 ruby.vphys
execute store result storage ruby.vphys:w sca.y1 int 1 run scoreboard players get #iy1 ruby.vphys
execute store result storage ruby.vphys:w sca.z1 int 1 run scoreboard players get #kz1 ruby.vphys
execute store result storage ruby.vphys:w sca.x2 int 1 run scoreboard players get #kx2 ruby.vphys
execute store result storage ruby.vphys:w sca.y2 int 1 run scoreboard players get #iy2 ruby.vphys
execute store result storage ruby.vphys:w sca.z2 int 1 run scoreboard players get #kz2 ruby.vphys
function ruby.vphys:internal/terrain_scan/chunk_air_m with storage ruby.vphys:w sca
