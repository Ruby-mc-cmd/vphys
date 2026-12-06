scoreboard objectives add ruby.vphys dummy
scoreboard objectives add ruby.vphys.id dummy
scoreboard objectives add ruby.vphys.px dummy
scoreboard objectives add ruby.vphys.py dummy
scoreboard objectives add ruby.vphys.pz dummy
scoreboard objectives add ruby.vphys.pv dummy
scoreboard objectives add ruby.vphys.q1x dummy
scoreboard objectives add ruby.vphys.q1y dummy
scoreboard objectives add ruby.vphys.q1z dummy
scoreboard objectives add ruby.vphys.q2x dummy
scoreboard objectives add ruby.vphys.q2y dummy
scoreboard objectives add ruby.vphys.q2z dummy
scoreboard objectives add ruby.vphys.q3x dummy
scoreboard objectives add ruby.vphys.q3y dummy
scoreboard objectives add ruby.vphys.q3z dummy
scoreboard objectives add ruby.vphys.q4x dummy
scoreboard objectives add ruby.vphys.q4y dummy
scoreboard objectives add ruby.vphys.q4z dummy
scoreboard objectives add ruby.vphys.ex dummy
scoreboard objectives add ruby.vphys.ey dummy
scoreboard objectives add ruby.vphys.ez dummy
scoreboard objectives add ruby.vphys.md dummy
scoreboard objectives add ruby.vphys.impact dummy
scoreboard players set #50 ruby.vphys 50
scoreboard objectives add ruby.vphys.mt dummy
scoreboard objectives add ruby.vphys.vv dummy
scoreboard objectives add ruby.vphys.dp dummy
scoreboard objectives add ruby.vphys.jg dummy
scoreboard objectives add ruby.vphys.jc dummy
scoreboard objectives add ruby.vphys.hp dummy
scoreboard objectives add ruby.vphys.sp dummy
scoreboard objectives add ruby.vphys.ux dummy
scoreboard objectives add ruby.vphys.uz dummy
scoreboard objectives add ruby.vphys.si dummy
scoreboard objectives add ruby.vphys.sa dummy
scoreboard objectives add ruby.vphys.st dummy
scoreboard objectives add ruby.vphys.wi dummy
scoreboard objectives add ruby.vphys.wa dummy
scoreboard objectives add ruby.vphys.wt dummy
scoreboard objectives add ruby.vphys.fd dummy
scoreboard objectives add ruby.vphys.fk dummy
scoreboard objectives add ruby.vphys.ev dummy
scoreboard objectives add ruby.vphys.qn dummy
scoreboard objectives add ruby.vphys.fs dummy
scoreboard players set #-1 ruby.vphys -1
scoreboard players set #3 ruby.vphys 3
scoreboard players set #2 ruby.vphys 2
scoreboard players set #100 ruby.vphys 100
scoreboard players set #1000 ruby.vphys 1000
scoreboard players set #25 ruby.vphys 25
scoreboard players set #sprot ruby.vphys 0
scoreboard players set #10000 ruby.vphys 10000
scoreboard players set #40 ruby.vphys 40
scoreboard players set #4 ruby.vphys 4
scoreboard players set #16 ruby.vphys 16
scoreboard players set #5 ruby.vphys 5
scoreboard players set #10 ruby.vphys 10
scoreboard players set #18 ruby.vphys 18
scoreboard players set #6 ruby.vphys 6
scoreboard players set #7 ruby.vphys 7
scoreboard players set #98 ruby.vphys 98
scoreboard players set #250 ruby.vphys 250
scoreboard players set #zero ruby.vphys 0
execute unless score #rmax ruby.vphys matches 1.. run scoreboard players set #rmax ruby.vphys 870
function ruby.vphys:config
execute store result score #vmax ruby.vphys run data get storage ruby.vphys:config max_speed 10000
execute store result score #wmax ruby.vphys run data get storage ruby.vphys:config max_spin 10000
execute store result score #sleep_ticks ruby.vphys run data get storage ruby.vphys:config sleep_ticks
execute store result score #ppush ruby.vphys run data get storage ruby.vphys:config player_push
execute store result score #ecol ruby.vphys run data get storage ruby.vphys:config entity_collide
execute store result score #t ruby.vphys run data get storage ruby.vphys:config entity_push
execute store result storage ruby.vphys:w ej float 0.0025 run scoreboard players get #t ruby.vphys
execute store result storage ruby.vphys:w emass float 0.01 run data get storage ruby.vphys:config entity_mass 100
data modify storage ruby.vphys:w eim set compute default float {type:"div",left:1.0f,right:{type:"max",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"emass"},0.1f]}}
scoreboard players set #emob ruby.vphys 0
scoreboard objectives add ruby.vphys.gi dummy
scoreboard players set #1024 ruby.vphys 1024
scoreboard objectives add ruby.vphys.ew dummy
scoreboard objectives add ruby.vphys.eh dummy
scoreboard objectives add ruby.vphys.et dummy
scoreboard players set #pblk ruby.vphys 0
scoreboard players set #pstand ruby.vphys 0
schedule function ruby.vphys:internal/player_contact/detect 1t replace
execute unless data storage ruby.vphys:explode queue run data modify storage ruby.vphys:explode queue set value []
execute store result score #imp_ev ruby.vphys run data get storage ruby.vphys:config impact_event 5000
execute if data storage ruby.vphys:state region run function ruby.vphys:api/rescan
execute unless data storage ruby.vphys:state region run tellraw @a [{"text":"[ruby.vphys] ","color":"aqua"},{"text":"No physics region yet. Run ","color":"gray"},{"text":"function ruby.vphys:api/scan {from:\"x y z\",to:\"x y z\"}","color":"white"},{"text":" first.","color":"gray"}]
