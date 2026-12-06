execute if score #gt0 ruby.vphys matches ..-1 run scoreboard players set #gt0 ruby.vphys 0
execute if score #gcf ruby.vphys matches 1 unless score #gt0 ruby.vphys < #gcb0 ruby.vphys run return 0
scoreboard players set #gcf ruby.vphys 1
scoreboard players operation #gcb0 ruby.vphys = #gt0 ruby.vphys
data modify storage ruby.vphys:w gcbe set from storage ruby.vphys:w gcbx
