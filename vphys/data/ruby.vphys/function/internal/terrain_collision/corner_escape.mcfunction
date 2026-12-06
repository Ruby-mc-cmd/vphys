scoreboard players set #ce ruby.vphys 0
execute store result score #fy ruby.vphys run data get storage ruby.vphys:w f.y 10000
scoreboard players operation #fy ruby.vphys *= #-1 ruby.vphys
scoreboard players add #fy ruby.vphys 10100
execute if score #r0 ruby.vphys matches ..5000 if data storage ruby.vphys:w cell.o{xn:0b} run function ruby.vphys:internal/terrain_collision/cesc0
execute if score #r1 ruby.vphys matches ..5000 if data storage ruby.vphys:w cell.o{xp:0b} run function ruby.vphys:internal/terrain_collision/cesc1
execute if score #r4 ruby.vphys matches ..5000 if data storage ruby.vphys:w cell.o{zn:0b} run function ruby.vphys:internal/terrain_collision/cesc4
execute if score #r5 ruby.vphys matches ..5000 if data storage ruby.vphys:w cell.o{zp:0b} run function ruby.vphys:internal/terrain_collision/cesc5
execute if score #ce ruby.vphys matches 0 run return 0
function ruby.vphys:internal/terrain_collision/pick_face
execute if score #face ruby.vphys matches 0 run scoreboard players operation #depth ruby.vphys = #r0 ruby.vphys
execute if score #face ruby.vphys matches 1 run scoreboard players operation #depth ruby.vphys = #r1 ruby.vphys
execute if score #face ruby.vphys matches 2 run scoreboard players operation #depth ruby.vphys = #r2 ruby.vphys
execute if score #face ruby.vphys matches 3 run scoreboard players operation #depth ruby.vphys = #r3 ruby.vphys
execute if score #face ruby.vphys matches 4 run scoreboard players operation #depth ruby.vphys = #r4 ruby.vphys
execute if score #face ruby.vphys matches 5 run scoreboard players operation #depth ruby.vphys = #r5 ruby.vphys
