data modify storage ruby.vphys:w tpl set value []
data modify storage ruby.vphys:w tpl append from storage ruby.vphys:w contacts[{f:0}].r
data modify storage ruby.vphys:w tpl append from storage ruby.vphys:w contacts[{f:1}].r
data modify storage ruby.vphys:w tpl append from storage ruby.vphys:w contacts[{f:3}].r
data modify storage ruby.vphys:w tpl append from storage ruby.vphys:w contacts[{f:4}].r
data modify storage ruby.vphys:w tpl append from storage ruby.vphys:w contacts[{f:5}].r
execute if score #ccon ruby.vphys matches 1.. run data modify storage ruby.vphys:w tpl append from storage ruby.vphys:w csp[]
execute unless data storage ruby.vphys:w tpl[0] run return 0
scoreboard players set #bl0 ruby.vphys 999999
scoreboard players set #bh0 ruby.vphys -999999
scoreboard players set #bl1 ruby.vphys 999999
scoreboard players set #bh1 ruby.vphys -999999
scoreboard players set #bl2 ruby.vphys 999999
scoreboard players set #bh2 ruby.vphys -999999
function ruby.vphys:internal/terrain_collision/tip_loop
function ruby.vphys:internal/terrain_collision/gen/tip_axes
execute if score #av0 ruby.vphys matches ..979 if score #bl0 ruby.vphys matches -4.. run scoreboard players set #tip ruby.vphys 1
execute if score #av0 ruby.vphys matches ..979 if score #bh0 ruby.vphys matches ..4 run scoreboard players set #tip ruby.vphys 1
execute if score #av1 ruby.vphys matches ..979 if score #bl1 ruby.vphys matches -4.. run scoreboard players set #tip ruby.vphys 1
execute if score #av1 ruby.vphys matches ..979 if score #bh1 ruby.vphys matches ..4 run scoreboard players set #tip ruby.vphys 1
execute if score #av2 ruby.vphys matches ..979 if score #bl2 ruby.vphys matches -4.. run scoreboard players set #tip ruby.vphys 1
execute if score #av2 ruby.vphys matches ..979 if score #bh2 ruby.vphys matches ..4 run scoreboard players set #tip ruby.vphys 1
