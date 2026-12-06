scoreboard players set #pvx ruby.vphys 0
scoreboard players set #pvy ruby.vphys 0
scoreboard players set #pvz ruby.vphys 0
scoreboard players set @s ruby.vphys.ev 0
function ruby.vphys:internal/player_contact/block_mode/pend_reset
execute if score @s ruby.vphys.md matches 1.. run function ruby.vphys:internal/player_contact/mode_off
