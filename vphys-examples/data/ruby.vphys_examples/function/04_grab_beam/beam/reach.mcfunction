scoreboard players add @s range 0
scoreboard players operation #grr ruby.vphys = @s range
execute if score #grr ruby.vphys matches ..-1 run scoreboard players set #grr ruby.vphys 0
scoreboard players operation #grr ruby.vphys < #grrm ruby.vphys
scoreboard players operation #grr ruby.vphys *= #grrp ruby.vphys
scoreboard players operation #grr ruby.vphys += #grr0 ruby.vphys
execute unless score #grr ruby.vphys matches 15000.. run scoreboard players set #grr ruby.vphys 15000
execute if score #grr ruby.vphys matches 320001.. run scoreboard players set #grr ruby.vphys 320000
