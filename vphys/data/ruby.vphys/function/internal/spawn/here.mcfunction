execute unless data storage ruby.vphys:state region run return run tellraw @s [{"text":"[ruby.vphys] No physics region yet. Run ","color":"red"},{"text":"function ruby.vphys:api/scan","color":"white"},{"text":" first.","color":"red"}]
execute summon minecraft:marker run function ruby.vphys:internal/spawn/where
scoreboard players set #sout ruby.vphys 0
execute unless score #spx ruby.vphys >= #x1 ruby.vphys run scoreboard players set #sout ruby.vphys 1
execute unless score #spx ruby.vphys <= #x2 ruby.vphys run scoreboard players set #sout ruby.vphys 1
execute unless score #spy ruby.vphys >= #y1 ruby.vphys run scoreboard players set #sout ruby.vphys 1
execute unless score #spy ruby.vphys <= #y2 ruby.vphys run scoreboard players set #sout ruby.vphys 1
execute unless score #spz ruby.vphys >= #z1 ruby.vphys run scoreboard players set #sout ruby.vphys 1
execute unless score #spz ruby.vphys <= #z2 ruby.vphys run scoreboard players set #sout ruby.vphys 1
execute if score #sout ruby.vphys matches 1 run return run tellraw @s {"text":"[ruby.vphys] This area has not been scanned.","color":"red"}
execute if data storage ruby.vphys:w a.bvis run return run execute summon minecraft:block_display run function ruby.vphys:internal/object/init
execute summon minecraft:item_display run function ruby.vphys:internal/object/init
