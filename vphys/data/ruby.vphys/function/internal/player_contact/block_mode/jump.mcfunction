scoreboard players set @s ruby.vphys.jg 6
scoreboard players set @s ruby.vphys.jc 10
execute store result storage ruby.vphys:w pl.js float 0.0001 run attribute @s minecraft:jump_strength get 10000
data modify storage ruby.vphys:w pl.spr set value 0.0f
execute if score #spr ruby.vphys matches 1 run data modify storage ruby.vphys:w pl.spr set value 0.2f
function ruby.vphys:internal/player_contact/block_mode/gen/jump
function ruby.vphys:internal/player_contact/mode_off
