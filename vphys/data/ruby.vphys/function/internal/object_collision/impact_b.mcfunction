execute if score #prot ruby.vphys matches 1.. run return 0
scoreboard players set #bsave ruby.vphys 1
data modify storage ruby.vphys:w osave set from storage ruby.vphys:w o
data modify storage ruby.vphys:w o set from storage ruby.vphys:w ob
scoreboard players operation #impsave ruby.vphys = #imp ruby.vphys
scoreboard players operation #imp ruby.vphys = #pimp ruby.vphys
scoreboard players operation #deadsave ruby.vphys = #dead ruby.vphys
scoreboard players set #dead ruby.vphys 0
data modify storage ruby.vphys:event om set from storage ruby.vphys:w osave.m
data modify storage ruby.vphys:event ov set from storage ruby.vphys:w pva
data modify storage ruby.vphys:event oid set from storage ruby.vphys:w osave.id
data remove storage ruby.vphys:event oe
execute if data storage ruby.vphys:w osave.en run data modify storage ruby.vphys:event oe set value 1b
execute at @s run function ruby.vphys:internal/terrain_collision/impact
data remove storage ruby.vphys:event om
data remove storage ruby.vphys:event ov
data remove storage ruby.vphys:event oid
data remove storage ruby.vphys:event oe
data modify storage ruby.vphys:w ob set from storage ruby.vphys:w o
data modify storage ruby.vphys:w o set from storage ruby.vphys:w osave
scoreboard players operation #imp ruby.vphys = #impsave ruby.vphys
execute if score #dead ruby.vphys matches 1 run function ruby.vphys:internal/object_collision/kill_b
scoreboard players operation #dead ruby.vphys = #deadsave ruby.vphys
