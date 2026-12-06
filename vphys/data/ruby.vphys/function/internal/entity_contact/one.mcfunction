scoreboard players set #ggi ruby.vphys -1
scoreboard players remove @s ruby.vphys.et 1
execute unless score @s ruby.vphys.et matches 1.. run function ruby.vphys:internal/entity_contact/measure/run
scoreboard players operation #ehw ruby.vphys = @s ruby.vphys.ew
scoreboard players operation #ehw ruby.vphys *= #1000 ruby.vphys
scoreboard players operation #ehw ruby.vphys /= #1024 ruby.vphys
scoreboard players operation #ehh ruby.vphys = @s ruby.vphys.eh
scoreboard players operation #ehh ruby.vphys *= #1000 ruby.vphys
scoreboard players operation #ehh ruby.vphys /= #1024 ruby.vphys
execute if score #ehw ruby.vphys matches ..0 run return 0
execute if score #ehh ruby.vphys matches ..0 run return 0
execute store result storage ruby.vphys:w ph.x float 0.001 run scoreboard players get #ehw ruby.vphys
execute store result storage ruby.vphys:w ph.z float 0.001 run scoreboard players get #ehw ruby.vphys
execute store result storage ruby.vphys:w ph.y float 0.0005 run scoreboard players get #ehh ruby.vphys
execute store result score #ppx ruby.vphys run data get entity @s Pos[0] 10000
execute store result score #ppy ruby.vphys run data get entity @s Pos[1] 10000
execute store result score #ppz ruby.vphys run data get entity @s Pos[2] 10000
scoreboard players operation #ppx ruby.vphys -= #ox4 ruby.vphys
scoreboard players operation #ppy ruby.vphys -= #oy4 ruby.vphys
scoreboard players operation #ppz ruby.vphys -= #oz4 ruby.vphys
execute store result storage ruby.vphys:w pb.x float 0.0001 run scoreboard players get #ppx ruby.vphys
scoreboard players operation #t ruby.vphys = #ehh ruby.vphys
scoreboard players operation #t ruby.vphys *= #5 ruby.vphys
scoreboard players operation #t ruby.vphys += #ppy ruby.vphys
execute store result storage ruby.vphys:w pb.y float 0.0001 run scoreboard players get #t ruby.vphys
execute store result storage ruby.vphys:w pb.z float 0.0001 run scoreboard players get #ppz ruby.vphys
data modify storage ruby.vphys:w pv set value {x:0.0f,y:0.0f,z:0.0f}
execute store result storage ruby.vphys:w pv.x float 0.0001 run data get entity @s Motion[0] 10000
execute store result storage ruby.vphys:w pv.y float 0.0001 run data get entity @s Motion[1] 10000
execute store result storage ruby.vphys:w pv.z float 0.0001 run data get entity @s Motion[2] 10000
data modify storage ruby.vphys:w ek set value {x:0.0f,y:0.0f,z:0.0f,n:0}
data modify storage ruby.vphys:w ec set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w pj set from storage ruby.vphys:w ej
scoreboard players set #emob ruby.vphys 1
tag @s add ruby.vphys.pcur
scoreboard players operation #t ruby.vphys = #ehw ruby.vphys
scoreboard players operation #t ruby.vphys += #ehh ruby.vphys
scoreboard players operation #t ruby.vphys += #rmax ruby.vphys
scoreboard players add #t ruby.vphys 300
execute store result storage ruby.vphys:w pq.r float 0.001 run scoreboard players get #t ruby.vphys
scoreboard players operation #t ruby.vphys -= #rmax ruby.vphys
execute store result storage ruby.vphys:w pq.k1 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k2 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k3 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k4 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k5 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k6 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k7 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k8 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k9 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k10 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k11 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k12 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k13 float 0.001 run scoreboard players add #t ruby.vphys 250
execute store result storage ruby.vphys:w pq.k14 float 0.001 run scoreboard players add #t ruby.vphys 250
function ruby.vphys:internal/player_contact/each with storage ruby.vphys:w pq
scoreboard players set #emob ruby.vphys 0
tag @s remove ruby.vphys.pcur
execute if data storage ruby.vphys:w ek{n:1} run function ruby.vphys:internal/entity_contact/kick
