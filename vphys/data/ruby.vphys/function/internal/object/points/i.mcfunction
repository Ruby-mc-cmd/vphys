scoreboard players set #j ruby.vphys 0
function ruby.vphys:internal/object/points/j
scoreboard players add #i ruby.vphys 1
execute if score #i ruby.vphys < #nx ruby.vphys run function ruby.vphys:internal/object/points/i
