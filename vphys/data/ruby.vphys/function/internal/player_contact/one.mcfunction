execute unless entity @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,distance=..16] unless score @s ruby.vphys.md matches 1.. run return run function ruby.vphys:internal/player_contact/far
scoreboard players set #ggi ruby.vphys -1
execute if entity @s[tag=ruby.vphys.grab] run scoreboard players operation #ggi ruby.vphys = @s ruby.vphys.gi
execute unless score @s ruby.vphys.pv matches 0..1 run function ruby.vphys:internal/player_contact/init
execute summon minecraft:marker run function ruby.vphys:internal/player_contact/read
scoreboard players operation #pvx ruby.vphys = #ppx ruby.vphys
scoreboard players operation #pvx ruby.vphys -= @s ruby.vphys.px
scoreboard players operation #pvy ruby.vphys = #ppy ruby.vphys
scoreboard players operation #pvy ruby.vphys -= @s ruby.vphys.py
scoreboard players operation #pvz ruby.vphys = #ppz ruby.vphys
scoreboard players operation #pvz ruby.vphys -= @s ruby.vphys.pz
scoreboard players set #pok ruby.vphys 1
execute unless score @s ruby.vphys.pv matches 1 run scoreboard players set #pok ruby.vphys 0
execute unless score #pvx ruby.vphys matches -20000..20000 run scoreboard players set #pok ruby.vphys 0
execute unless score #pvy ruby.vphys matches -20000..20000 run scoreboard players set #pok ruby.vphys 0
execute unless score #pvz ruby.vphys matches -20000..20000 run scoreboard players set #pok ruby.vphys 0
execute if score #pok ruby.vphys matches 0 run function ruby.vphys:internal/player_contact/zero_v
scoreboard players operation @s ruby.vphys.px = #ppx ruby.vphys
scoreboard players operation @s ruby.vphys.py = #ppy ruby.vphys
scoreboard players operation @s ruby.vphys.pz = #ppz ruby.vphys
scoreboard players set @s ruby.vphys.pv 1
scoreboard players operation #pbk ruby.vphys = #pblk ruby.vphys
execute if predicate ruby.vphys:flying run scoreboard players set #pbk ruby.vphys 0
execute if predicate ruby.vphys:riding run scoreboard players set #pbk ruby.vphys 0
execute if score #pbk ruby.vphys matches 0 if score @s ruby.vphys.md matches 1.. run function ruby.vphys:internal/player_contact/mode_off
scoreboard players set #onb ruby.vphys 0
execute if predicate ruby.vphys:on_ground run scoreboard players set #onb ruby.vphys 1
execute if score #onb ruby.vphys matches 1 run function ruby.vphys:internal/player_contact/landed
execute if score #onb ruby.vphys matches 0 if score #pvy ruby.vphys matches ..-1 run scoreboard players operation @s ruby.vphys.fd -= #pvy ruby.vphys
execute store result score #psc ruby.vphys run attribute @s minecraft:scale get 1000
scoreboard players operation #t ruby.vphys = #psc ruby.vphys
scoreboard players operation #t ruby.vphys *= #18 ruby.vphys
scoreboard players operation #t ruby.vphys /= #10 ruby.vphys
scoreboard players operation #t ruby.vphys += #rmax ruby.vphys
scoreboard players add #t ruby.vphys 300
execute if score #pbk ruby.vphys matches 1.. run scoreboard players add #t ruby.vphys 2500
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
execute if score #pbk ruby.vphys matches 0 run return run function ruby.vphys:internal/player_contact/near with storage ruby.vphys:w pq
function ruby.vphys:internal/player_contact/near_b with storage ruby.vphys:w pq
