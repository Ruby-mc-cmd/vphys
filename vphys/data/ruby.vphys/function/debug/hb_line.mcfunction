execute store result entity @e[type=minecraft:marker,tag=ruby.vphys.hbp,limit=1] Pos[0] double 0.0001 run scoreboard players get #hpx ruby.vphys
execute store result entity @e[type=minecraft:marker,tag=ruby.vphys.hbp,limit=1] Pos[1] double 0.0001 run scoreboard players get #hpy ruby.vphys
execute store result entity @e[type=minecraft:marker,tag=ruby.vphys.hbp,limit=1] Pos[2] double 0.0001 run scoreboard players get #hpz ruby.vphys
execute at @e[type=minecraft:marker,tag=ruby.vphys.hbp,limit=1] run particle minecraft:dust{color:[0.0,1.0,1.0],scale:0.35} ~ ~ ~ 0 0 0 0 1 force
scoreboard players remove #hbn ruby.vphys 1
execute if score #hbn ruby.vphys matches ..0 run return 0
scoreboard players operation #hpx ruby.vphys += #hsx ruby.vphys
scoreboard players operation #hpy ruby.vphys += #hsy ruby.vphys
scoreboard players operation #hpz ruby.vphys += #hsz ruby.vphys
function ruby.vphys:debug/hb_line
