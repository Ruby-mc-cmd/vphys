execute if score #pd ruby.vphys matches ..-6000 run return 0
function ruby.vphys:internal/player_contact/gen/contact
function ruby.vphys:internal/terrain_collision/gen/inertia
data modify storage ruby.vphys:w pl.own set value 0.0f
execute if score #own ruby.vphys matches 1 run data modify storage ruby.vphys:w pl.own set value 1.0f
function ruby.vphys:internal/player_contact/block_mode/gen/wall_pre
execute if score #own ruby.vphys matches 1 run scoreboard players set #heavy ruby.vphys 1
execute if score #own ruby.vphys matches 1 run scoreboard players set #imm ruby.vphys 1
execute if entity @s[tag=ruby.vphys.sleep] if score #pfr ruby.vphys matches ..0 run scoreboard players set #heavy ruby.vphys 1
execute if entity @s[tag=ruby.vphys.sleep] if score #pfr ruby.vphys matches ..0 run scoreboard players set #imm ruby.vphys 1
execute if score #hp ruby.vphys matches 0 if score #imm ruby.vphys matches 1 if score #pd ruby.vphys matches -500.. if score #vov ruby.vphys matches 1.. if score #vov ruby.vphys <= #steph ruby.vphys unless score #onb ruby.vphys matches 0 unless score #own ruby.vphys matches 1 run return run scoreboard players operation #step ruby.vphys > #vov ruby.vphys
execute if score #hp ruby.vphys matches 0 if score #imm ruby.vphys matches 1 if score #pd ruby.vphys matches -500.. if score #vov ruby.vphys matches 1.. if score #vov ruby.vphys <= #steph ruby.vphys unless score #md ruby.vphys matches 0 unless score #own ruby.vphys matches 1 run return run scoreboard players operation #step ruby.vphys > #vov ruby.vphys
execute if score #hp ruby.vphys matches 1.. run scoreboard players operation #t ruby.vphys = #steph ruby.vphys
execute if score #hp ruby.vphys matches 1.. run scoreboard players add #t ruby.vphys 1000
execute if score #hp ruby.vphys matches 1.. if score #pvy ruby.vphys matches 100.. if score #vov ruby.vphys <= #t ruby.vphys run return 0
execute if score #onb ruby.vphys matches 0 if score #hrem ruby.vphys matches 1.. if score #hrem ruby.vphys >= #vov ruby.vphys run return 0
execute if score #pd ruby.vphys matches ..0 if score #heavy ruby.vphys matches 1 run return run function ruby.vphys:internal/player_contact/block_mode/gen/spec
execute if score #pd ruby.vphys matches ..0 run return 0
execute store result storage ruby.vphys:w pdep float 0.0001 run scoreboard players get #pd ruby.vphys
scoreboard players set #pjv ruby.vphys 0
scoreboard players set #pcv ruby.vphys 0
data modify storage ruby.vphys:w pl.pc set value 0.0f
execute if score #pny ruby.vphys matches 500.. if score #onb ruby.vphys matches 1 run data modify storage ruby.vphys:w pl.pc set value 1.0f
execute unless entity @s[tag=ruby.vphys.sleep] unless score #own ruby.vphys matches 1 run function ruby.vphys:internal/player_contact/block_mode/gen/push
execute if entity @s[tag=ruby.vphys.sleep] if score #pfr ruby.vphys matches 1.. unless score #own ruby.vphys matches 1 run function ruby.vphys:internal/player_contact/block_mode/gen/push
execute if score #pny ruby.vphys matches 500.. if score #onb ruby.vphys matches 1 run return run function ruby.vphys:internal/player_contact/block_mode/wall_save
function ruby.vphys:internal/player_contact/block_mode/gen/wall_post
scoreboard players operation #nwi ruby.vphys = #oid ruby.vphys
scoreboard players operation #nwa ruby.vphys = #pc ruby.vphys
function ruby.vphys:internal/player_contact/block_mode/wall_save
