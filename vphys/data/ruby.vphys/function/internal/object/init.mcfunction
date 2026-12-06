tag @s add ruby.vphys.obj
execute if entity @s[type=minecraft:block_display] run data modify entity @s block_state set from storage ruby.vphys:w a.block
data merge entity @s {teleport_duration:1,interpolation_duration:1}
scoreboard players add #next ruby.vphys.id 1
scoreboard players operation @s ruby.vphys.id = #next ruby.vphys.id
scoreboard players operation #par ruby.vphys = #next ruby.vphys.id
scoreboard players set #2 ruby.vphys 2
scoreboard players operation #par ruby.vphys %= #2 ruby.vphys
execute if score #par ruby.vphys matches 0 run tag @s add ruby.vphys.g0
execute if score #par ruby.vphys matches 1 run tag @s add ruby.vphys.g1
data modify storage ruby.vphys:w o set value {v:{x:0.0f,y:0.0f,z:0.0f},w:{x:0.0f,y:0.0f,z:0.0f},st:0,pts:[]}
execute store result storage ruby.vphys:w o.id int 1 run scoreboard players get @s ruby.vphys.id
execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
function ruby.vphys:internal/object/read_pos
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.size[0] 10000
execute if score #t ruby.vphys matches ..499 run scoreboard players set #t ruby.vphys 500
execute if score #t ruby.vphys matches 40001.. run scoreboard players set #t ruby.vphys 40000
execute store result storage ruby.vphys:w o.s.x float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.size[1] 10000
execute if score #t ruby.vphys matches ..499 run scoreboard players set #t ruby.vphys 500
execute if score #t ruby.vphys matches 40001.. run scoreboard players set #t ruby.vphys 40000
execute store result storage ruby.vphys:w o.s.y float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.size[2] 10000
execute if score #t ruby.vphys matches ..499 run scoreboard players set #t ruby.vphys 500
execute if score #t ruby.vphys matches 40001.. run scoreboard players set #t ruby.vphys 40000
execute store result storage ruby.vphys:w o.s.z float 0.0001 run scoreboard players get #t ruby.vphys
execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.mass 10000
execute if score #t ruby.vphys matches ..99 run scoreboard players set #t ruby.vphys 100
execute store result storage ruby.vphys:w o.m float 0.0001 run scoreboard players get #t ruby.vphys
execute store result storage ruby.vphys:w o.grav float 0.0001 run data get storage ruby.vphys:w a.gravity 10000
execute store result storage ruby.vphys:w o.mu float 0.0001 run data get storage ruby.vphys:w a.friction 10000
execute store result storage ruby.vphys:w o.drag float 0.0001 run data get storage ruby.vphys:w a.drag 10000
execute if data storage ruby.vphys:w a.restitution run function ruby.vphys:internal/object/init_e
execute store result storage ruby.vphys:w eu.x float 0.0001 run data get storage ruby.vphys:w a.rot[0] 10000
execute store result storage ruby.vphys:w eu.y float 0.0001 run data get storage ruby.vphys:w a.rot[1] 10000
execute store result storage ruby.vphys:w eu.z float 0.0001 run data get storage ruby.vphys:w a.rot[2] 10000
function ruby.vphys:internal/terrain_collision/gen/init_calc
function ruby.vphys:internal/terrain_collision/gen/rotmat
execute unless data storage ruby.vphys:w a.cb run function ruby.vphys:internal/object/points/start
execute if data storage ruby.vphys:w a.cb run function ruby.vphys:internal/object/compound/init
execute store result score #r ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"o.rad"} 1000
scoreboard players operation #rmax ruby.vphys > #r ruby.vphys
tag @s add ruby.vphys.rk
execute if score #r ruby.vphys matches -999999..250 run tag @s add ruby.vphys.rk1
execute if score #r ruby.vphys matches 251..500 run tag @s add ruby.vphys.rk2
execute if score #r ruby.vphys matches 501..750 run tag @s add ruby.vphys.rk3
execute if score #r ruby.vphys matches 751..1000 run tag @s add ruby.vphys.rk4
execute if score #r ruby.vphys matches 1001..1250 run tag @s add ruby.vphys.rk5
execute if score #r ruby.vphys matches 1251..1500 run tag @s add ruby.vphys.rk6
execute if score #r ruby.vphys matches 1501..1750 run tag @s add ruby.vphys.rk7
execute if score #r ruby.vphys matches 1751..2000 run tag @s add ruby.vphys.rk8
execute if score #r ruby.vphys matches 2001..2250 run tag @s add ruby.vphys.rk9
execute if score #r ruby.vphys matches 2251..2500 run tag @s add ruby.vphys.rk10
execute if score #r ruby.vphys matches 2501..2750 run tag @s add ruby.vphys.rk11
execute if score #r ruby.vphys matches 2751..3000 run tag @s add ruby.vphys.rk12
execute if score #r ruby.vphys matches 3001..3250 run tag @s add ruby.vphys.rk13
execute if score #r ruby.vphys matches 3251..999999 run tag @s add ruby.vphys.rk14
execute if score #sprot ruby.vphys matches 1.. store result storage ruby.vphys:w o.prot int 1 run scoreboard players get #sprot ruby.vphys
execute if data storage ruby.vphys:w o.upr run function ruby.vphys:internal/object/upright_init
execute if entity @s[type=minecraft:item_display] run function ruby.vphys:internal/object/init_item
execute if entity @s[type=minecraft:block_display] if data storage ruby.vphys:w a.bvis run function ruby.vphys:internal/object/init_block
execute if data storage ruby.vphys:w a.vel run function ruby.vphys:internal/object/init_vel
execute if data storage ruby.vphys:w a.spin run function ruby.vphys:internal/object/init_spin
execute if data storage ruby.vphys:w a.tag run function ruby.vphys:internal/object/init_tag with storage ruby.vphys:w a
function ruby.vphys:internal/object/render
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
