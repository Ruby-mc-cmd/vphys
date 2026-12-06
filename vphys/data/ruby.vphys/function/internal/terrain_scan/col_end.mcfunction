execute if score #upend ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_scan/col_top
execute store result score #t ruby.vphys run data get storage ruby.vphys:w colbuf
execute if score #t ruby.vphys matches 1.. run function ruby.vphys:internal/terrain_scan/wcol with storage ruby.vphys:w sc
scoreboard players operation #cy ruby.vphys = #iy1 ruby.vphys
scoreboard players add #cx ruby.vphys 1
execute if score #cx ruby.vphys > #kx2 ruby.vphys run scoreboard players set #phase ruby.vphys 2
