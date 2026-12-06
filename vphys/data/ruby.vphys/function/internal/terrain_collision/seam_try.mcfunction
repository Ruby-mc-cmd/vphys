execute if score #face ruby.vphys matches 3 if score #d3 ruby.vphys matches ..-50000 run return 0
execute if score #face ruby.vphys matches 0 if data storage ruby.vphys:w cell.o{xn:0b} run return 0
execute if score #face ruby.vphys matches 1 if data storage ruby.vphys:w cell.o{xp:0b} run return 0
execute if score #face ruby.vphys matches 2 if data storage ruby.vphys:w cell.o{yn:0b} run return 0
execute if score #face ruby.vphys matches 3 if data storage ruby.vphys:w cell.o{yp:0b} run return 0
execute if score #face ruby.vphys matches 4 if data storage ruby.vphys:w cell.o{zn:0b} run return 0
execute if score #face ruby.vphys matches 5 if data storage ruby.vphys:w cell.o{zp:0b} run return 0
execute if score #face ruby.vphys = #sf1 ruby.vphys run return 0
execute if score #face ruby.vphys = #sf2 ruby.vphys run return 0
execute unless function ruby.vphys:internal/terrain_collision/seam_blocked run return 0
execute if score #face ruby.vphys matches 0 run scoreboard players operation #d0 ruby.vphys += #sx ruby.vphys
execute if score #face ruby.vphys matches 1 run scoreboard players operation #d1 ruby.vphys += #sx ruby.vphys
execute if score #face ruby.vphys matches 2 run scoreboard players operation #d2 ruby.vphys += #sx ruby.vphys
execute if score #face ruby.vphys matches 3 run scoreboard players operation #d3 ruby.vphys += #sx ruby.vphys
execute if score #face ruby.vphys matches 4 run scoreboard players operation #d4 ruby.vphys += #sx ruby.vphys
execute if score #face ruby.vphys matches 5 run scoreboard players operation #d5 ruby.vphys += #sx ruby.vphys
scoreboard players operation #sf2 ruby.vphys = #sf1 ruby.vphys
scoreboard players operation #sf1 ruby.vphys = #face ruby.vphys
function ruby.vphys:internal/terrain_collision/pick_face
scoreboard players add #try ruby.vphys 1
execute if score #try ruby.vphys matches ..2 run function ruby.vphys:internal/terrain_collision/seam_try
