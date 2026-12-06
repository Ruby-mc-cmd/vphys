scoreboard players set #k ruby.vphys 0
function ruby.vphys:internal/object/points/k
scoreboard players add #j ruby.vphys 1
execute if score #j ruby.vphys < #ny ruby.vphys run function ruby.vphys:internal/object/points/j
