scoreboard players set #gfound ruby.vphys 1
execute unless score @s ruby.vphys.gt = #gnow ruby.vphys run scoreboard players set @s ruby.vphys.gw 0
execute unless score @s ruby.vphys.gt = #gnow ruby.vphys run scoreboard players set @s ruby.vphys.gn 0
scoreboard players operation @s ruby.vphys.gt = #gnow ruby.vphys
scoreboard players add @s ruby.vphys.gn 1
scoreboard players operation @s ruby.vphys.gw += #gcap ruby.vphys
