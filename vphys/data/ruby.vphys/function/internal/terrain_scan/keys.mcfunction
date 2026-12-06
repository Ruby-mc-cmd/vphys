scoreboard players operation #t ruby.vphys = #cx ruby.vphys
execute store result storage ruby.vphys:w sc.lx int 1 run scoreboard players operation #t ruby.vphys -= #ox ruby.vphys
scoreboard players operation #t ruby.vphys = #cy ruby.vphys
execute store result storage ruby.vphys:w sc.ly int 1 run scoreboard players operation #t ruby.vphys -= #oy ruby.vphys
execute store result storage ruby.vphys:w sc.ly1 int 1 run scoreboard players add #t ruby.vphys 1
scoreboard players operation #t ruby.vphys = #cz ruby.vphys
execute store result storage ruby.vphys:w sc.lz int 1 run scoreboard players operation #t ruby.vphys -= #oz ruby.vphys
scoreboard players operation #t2 ruby.vphys = #t ruby.vphys
execute store result storage ruby.vphys:w sc.lc int 1 run scoreboard players operation #t ruby.vphys /= #16 ruby.vphys
execute store result storage ruby.vphys:w sc.lo int 1 run scoreboard players operation #t2 ruby.vphys %= #16 ruby.vphys
