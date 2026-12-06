scoreboard players operation #kx1 ruby.vphys = #kcx ruby.vphys
scoreboard players operation #kx1 ruby.vphys *= #16 ruby.vphys
scoreboard players operation #kx2 ruby.vphys = #kx1 ruby.vphys
scoreboard players add #kx2 ruby.vphys 15
scoreboard players operation #kx1 ruby.vphys > #ix1 ruby.vphys
scoreboard players operation #kx2 ruby.vphys < #ix2 ruby.vphys
scoreboard players operation #kz1 ruby.vphys = #kcz ruby.vphys
scoreboard players operation #kz1 ruby.vphys *= #16 ruby.vphys
scoreboard players operation #kz2 ruby.vphys = #kz1 ruby.vphys
scoreboard players add #kz2 ruby.vphys 15
scoreboard players operation #kz1 ruby.vphys > #iz1 ruby.vphys
scoreboard players operation #kz2 ruby.vphys < #iz2 ruby.vphys
scoreboard players operation #cx ruby.vphys = #kx1 ruby.vphys
scoreboard players operation #cy ruby.vphys = #iy1 ruby.vphys
scoreboard players operation #cz ruby.vphys = #kz1 ruby.vphys
scoreboard players operation #cz0 ruby.vphys = #kcz ruby.vphys
scoreboard players operation #cz0 ruby.vphys *= #16 ruby.vphys
scoreboard players operation #zlo ruby.vphys = #kz1 ruby.vphys
scoreboard players operation #zlo ruby.vphys -= #cz0 ruby.vphys
scoreboard players operation #zhi ruby.vphys = #kz2 ruby.vphys
scoreboard players operation #zhi ruby.vphys -= #cz0 ruby.vphys
scoreboard players set #hf0 ruby.vphys 0
scoreboard players set #hf1 ruby.vphys 0
execute if score #zlo ruby.vphys matches 0 if score #zhi ruby.vphys matches 7.. run scoreboard players set #hf0 ruby.vphys 1
execute if score #zlo ruby.vphys matches ..8 if score #zhi ruby.vphys matches 15 run scoreboard players set #hf1 ruby.vphys 1
scoreboard players operation #lc ruby.vphys = #cz0 ruby.vphys
scoreboard players operation #lc ruby.vphys -= #oz ruby.vphys
scoreboard players operation #lc ruby.vphys /= #16 ruby.vphys
scoreboard players set #cchk ruby.vphys 0
function ruby.vphys:internal/terrain_scan/rowu_reset
scoreboard players operation #rn ruby.vphys = #kz2 ruby.vphys
scoreboard players operation #rn ruby.vphys -= #kz1 ruby.vphys
scoreboard players add #rn ruby.vphys 1
execute store result storage ruby.vphys:w ck.x int 1 run scoreboard players get #kx1 ruby.vphys
execute store result storage ruby.vphys:w ck.z int 1 run scoreboard players get #kz1 ruby.vphys
scoreboard players set #phase ruby.vphys 0
scoreboard players set #wait ruby.vphys 0
