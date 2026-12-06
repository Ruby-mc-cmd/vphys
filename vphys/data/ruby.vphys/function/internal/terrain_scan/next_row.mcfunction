scoreboard players operation #cz ruby.vphys = #kz1 ruby.vphys
scoreboard players add #cy ruby.vphys 1
execute if score #cy ruby.vphys <= #iy2 ruby.vphys run return 0
scoreboard players operation #cy ruby.vphys = #iy1 ruby.vphys
scoreboard players add #cx ruby.vphys 1
execute if score #cx ruby.vphys <= #kx2 ruby.vphys run return 0
scoreboard players set #phase ruby.vphys 2
