execute if score #pst ruby.vphys matches 0 run return 0
execute if score #jg ruby.vphys matches 1.. if score #pd ruby.vphys matches ..2999 run return 0
function ruby.vphys:internal/player_contact/gen/hov
execute if score #hov ruby.vphys matches ..0 run return 0
execute store result storage ruby.vphys:w pl.o float 0.0001 run scoreboard players get #pd ruby.vphys
function ruby.vphys:internal/player_contact/block_mode/gen/supt
execute if score #st1 ruby.vphys > #tdy ruby.vphys run function ruby.vphys:internal/player_contact/block_mode/sup_best
execute if score #pd ruby.vphys matches -800.. run function ruby.vphys:internal/player_contact/block_mode/sup_on
execute if score #pd ruby.vphys matches -800.. run scoreboard players set #zone ruby.vphys 1
execute if score #pd ruby.vphys matches ..-801 if score #pvy ruby.vphys matches ..200 if score #gapf ruby.vphys matches ..500 run scoreboard players set #zone ruby.vphys 1
