scoreboard players set #surf ruby.vphys 0
execute if score #i ruby.vphys matches 0 run scoreboard players set #surf ruby.vphys 1
execute if score #i ruby.vphys = #nxm ruby.vphys run scoreboard players set #surf ruby.vphys 1
execute if score #j ruby.vphys matches 0 run scoreboard players set #surf ruby.vphys 1
execute if score #j ruby.vphys = #nym ruby.vphys run scoreboard players set #surf ruby.vphys 1
execute if score #k ruby.vphys matches 0 run scoreboard players set #surf ruby.vphys 1
execute if score #k ruby.vphys = #nzm ruby.vphys run scoreboard players set #surf ruby.vphys 1
execute if score #surf ruby.vphys matches 1 run function ruby.vphys:internal/object/points/gen/add
scoreboard players add #k ruby.vphys 1
execute if score #k ruby.vphys < #nz ruby.vphys run function ruby.vphys:internal/object/points/k
