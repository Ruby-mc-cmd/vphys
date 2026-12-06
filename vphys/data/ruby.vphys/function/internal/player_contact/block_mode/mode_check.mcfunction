scoreboard players operation #t ruby.vphys = @s ruby.vphys.dp
scoreboard players remove #t ruby.vphys 800
scoreboard players operation #t ruby.vphys *= #98 ruby.vphys
scoreboard players operation #t ruby.vphys /= #100 ruby.vphys
scoreboard players set #ok ruby.vphys 0
execute if score #onb ruby.vphys matches 0 if score #pvy ruby.vphys matches -100..100 unless score #t ruby.vphys matches -200..200 run scoreboard players set #ok ruby.vphys 1
execute if score @s ruby.vphys.mt matches 9.. run scoreboard players set #ok ruby.vphys 1
execute if score #ok ruby.vphys matches 0 run return 0
scoreboard players set @s ruby.vphys.md 2
scoreboard players set @s ruby.vphys.mt 0
scoreboard players operation @s ruby.vphys.vv = #t ruby.vphys
execute if score #onb ruby.vphys matches 1 run scoreboard players set @s ruby.vphys.vv 0
function ruby.vphys:internal/player_contact/block_mode/pend_y0
scoreboard players set #qy ruby.vphys 0
