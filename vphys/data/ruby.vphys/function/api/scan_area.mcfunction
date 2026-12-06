execute unless data storage ruby.vphys:map {ready:1b} run return 1
$function ruby.vphys:internal/api/read_corners {from:"$(from)",to:"$(to)"}
scoreboard players operation #ix1 ruby.vphys = #ra_x ruby.vphys
scoreboard players operation #ix1 ruby.vphys < #rb_x ruby.vphys
scoreboard players operation #ix2 ruby.vphys = #ra_x ruby.vphys
scoreboard players operation #ix2 ruby.vphys > #rb_x ruby.vphys
scoreboard players operation #iy1 ruby.vphys = #ra_y ruby.vphys
scoreboard players operation #iy1 ruby.vphys < #rb_y ruby.vphys
scoreboard players operation #iy2 ruby.vphys = #ra_y ruby.vphys
scoreboard players operation #iy2 ruby.vphys > #rb_y ruby.vphys
scoreboard players operation #iz1 ruby.vphys = #ra_z ruby.vphys
scoreboard players operation #iz1 ruby.vphys < #rb_z ruby.vphys
scoreboard players operation #iz2 ruby.vphys = #ra_z ruby.vphys
scoreboard players operation #iz2 ruby.vphys > #rb_z ruby.vphys
scoreboard players remove #ix1 ruby.vphys 1
scoreboard players add #ix2 ruby.vphys 1
scoreboard players remove #iy1 ruby.vphys 1
scoreboard players add #iy2 ruby.vphys 1
scoreboard players remove #iz1 ruby.vphys 1
scoreboard players add #iz2 ruby.vphys 1
scoreboard players operation #ix1 ruby.vphys > #x1 ruby.vphys
scoreboard players operation #ix2 ruby.vphys < #x2 ruby.vphys
scoreboard players operation #iy1 ruby.vphys > #y1 ruby.vphys
scoreboard players operation #iy2 ruby.vphys < #y2 ruby.vphys
scoreboard players operation #iz1 ruby.vphys > #z1 ruby.vphys
scoreboard players operation #iz2 ruby.vphys < #z2 ruby.vphys
execute if score #ix1 ruby.vphys > #ix2 ruby.vphys run return 1
execute if score #iy1 ruby.vphys > #iy2 ruby.vphys run return 1
execute if score #iz1 ruby.vphys > #iz2 ruby.vphys run return 1
scoreboard players set #fpre ruby.vphys 0
function ruby.vphys:internal/terrain_scan/iter_begin
scoreboard players set #scanning ruby.vphys 2
