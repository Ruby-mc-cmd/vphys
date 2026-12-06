$function ruby.vphys:internal/api/read_corners {from:"$(from)",to:"$(to)"}
execute store result storage ruby.vphys:w req.x1 int 1 run scoreboard players get #ra_x ruby.vphys
execute store result storage ruby.vphys:w req.y1 int 1 run scoreboard players get #ra_y ruby.vphys
execute store result storage ruby.vphys:w req.z1 int 1 run scoreboard players get #ra_z ruby.vphys
execute store result storage ruby.vphys:w req.x2 int 1 run scoreboard players get #rb_x ruby.vphys
execute store result storage ruby.vphys:w req.y2 int 1 run scoreboard players get #rb_y ruby.vphys
execute store result storage ruby.vphys:w req.z2 int 1 run scoreboard players get #rb_z ruby.vphys
function ruby.vphys:internal/terrain_scan/start
