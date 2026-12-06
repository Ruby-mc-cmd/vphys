execute store result score #ux ruby.vphys run data get entity @s Pos[0]
execute store result score #uy ruby.vphys run data get entity @s Pos[1]
execute store result score #uz ruby.vphys run data get entity @s Pos[2]
kill @s
function ruby.vphys:internal/api/update_cell
scoreboard players remove #ux ruby.vphys 1
function ruby.vphys:internal/api/update_cell
scoreboard players add #ux ruby.vphys 2
function ruby.vphys:internal/api/update_cell
scoreboard players remove #ux ruby.vphys 1
scoreboard players remove #uy ruby.vphys 1
function ruby.vphys:internal/api/update_cell
scoreboard players add #uy ruby.vphys 2
function ruby.vphys:internal/api/update_cell
scoreboard players remove #uy ruby.vphys 1
scoreboard players remove #uz ruby.vphys 1
function ruby.vphys:internal/api/update_cell
scoreboard players add #uz ruby.vphys 2
function ruby.vphys:internal/api/update_cell
scoreboard players remove #uz ruby.vphys 1
