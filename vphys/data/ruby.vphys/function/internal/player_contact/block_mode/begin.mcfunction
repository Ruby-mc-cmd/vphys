execute if score @s ruby.vphys.ev matches 1 run function ruby.vphys:internal/player_contact/block_mode/pend
execute unless score @s ruby.vphys.ev matches 1 run function ruby.vphys:internal/player_contact/block_mode/pend_reset
scoreboard players add @s ruby.vphys.mt 1
execute if score @s ruby.vphys.md matches 1 run function ruby.vphys:internal/player_contact/block_mode/mode_check
scoreboard players operation #md ruby.vphys = @s ruby.vphys.md
execute if score @s ruby.vphys.jg matches 1.. run scoreboard players remove @s ruby.vphys.jg 1
execute if score @s ruby.vphys.jc matches 1.. run scoreboard players remove @s ruby.vphys.jc 1
execute if score @s ruby.vphys.hp matches 1.. run scoreboard players remove @s ruby.vphys.hp 1
scoreboard players operation #jg ruby.vphys = @s ruby.vphys.jg
scoreboard players operation #hp ruby.vphys = @s ruby.vphys.hp
scoreboard players operation #sp ruby.vphys = @s ruby.vphys.sp
execute if score #pvy ruby.vphys matches 1.. run scoreboard players set @s ruby.vphys.fs 0
execute if score #sp ruby.vphys matches 1 run scoreboard players set @s ruby.vphys.fs 0
execute if score #onb ruby.vphys matches 1 run scoreboard players set @s ruby.vphys.fs 0
execute if score #pvy ruby.vphys matches ..-1 run scoreboard players operation @s ruby.vphys.fs -= #pvy ruby.vphys
execute store result storage ruby.vphys:w pl.fs float 0.0001 run scoreboard players get @s ruby.vphys.fs
scoreboard players set #si ruby.vphys -1
scoreboard players set #wi ruby.vphys -1
scoreboard players operation #t ruby.vphys = #now ruby.vphys
scoreboard players operation #t ruby.vphys -= @s ruby.vphys.st
execute if score #t ruby.vphys matches ..2 run scoreboard players operation #si ruby.vphys = @s ruby.vphys.si
scoreboard players operation #sa ruby.vphys = @s ruby.vphys.sa
scoreboard players operation #t ruby.vphys = #now ruby.vphys
scoreboard players operation #t ruby.vphys -= @s ruby.vphys.wt
execute if score #t ruby.vphys matches ..2 run scoreboard players operation #wi ruby.vphys = @s ruby.vphys.wi
scoreboard players operation #wa ruby.vphys = @s ruby.vphys.wa
scoreboard players set #nsi ruby.vphys -1
scoreboard players set #nwi ruby.vphys -1
scoreboard players set #inf ruby.vphys 0
scoreboard players set #ins ruby.vphys 0
execute if predicate ruby.vphys:in_forward run scoreboard players add #inf ruby.vphys 1
execute if predicate ruby.vphys:in_backward run scoreboard players remove #inf ruby.vphys 1
execute if predicate ruby.vphys:in_left run scoreboard players add #ins ruby.vphys 1
execute if predicate ruby.vphys:in_right run scoreboard players remove #ins ruby.vphys 1
scoreboard players set #jmp ruby.vphys 0
execute if predicate ruby.vphys:in_jump run scoreboard players set #jmp ruby.vphys 1
scoreboard players set #spr ruby.vphys 0
execute if predicate ruby.vphys:sprinting run scoreboard players set #spr ruby.vphys 1
scoreboard players set #snk ruby.vphys 0
execute if predicate ruby.vphys:sneaking run scoreboard players set #snk ruby.vphys 1
scoreboard players operation #pst ruby.vphys = #pstand ruby.vphys
execute if predicate ruby.vphys:swimming run scoreboard players set #pst ruby.vphys 0
execute if predicate ruby.vphys:fall_flying run scoreboard players set #pst ruby.vphys 0
execute store result storage ruby.vphys:w pl.in.f float 1 run scoreboard players get #inf ruby.vphys
execute store result storage ruby.vphys:w pl.in.s float 1 run scoreboard players get #ins ruby.vphys
execute store result storage ruby.vphys:w pl.f.x float 0.0001 run scoreboard players get #pfx ruby.vphys
execute store result storage ruby.vphys:w pl.f.z float 0.0001 run scoreboard players get #pfz ruby.vphys
data modify storage ruby.vphys:w pl.f.y set value 0.0f
execute store result storage ruby.vphys:w pl.ms float 0.0001 run attribute @s minecraft:movement_speed get 10000
data modify storage ruby.vphys:w pl.aa set value 0.0196f
execute if score #spr ruby.vphys matches 1 run data modify storage ruby.vphys:w pl.aa set value 0.02548f
data modify storage ruby.vphys:w pl.sn set value 1.0f
execute if score #snk ruby.vphys matches 1 run data modify storage ruby.vphys:w pl.sn set value 0.3f
execute store result storage ruby.vphys:w pl.d.x float 0.0001 run scoreboard players get #pvx ruby.vphys
execute store result storage ruby.vphys:w pl.d.y float 0.0001 run scoreboard players get #pvy ruby.vphys
execute store result storage ruby.vphys:w pl.d.z float 0.0001 run scoreboard players get #pvz ruby.vphys
execute store result storage ruby.vphys:w pl.q.x float 0.0001 run scoreboard players get #qx ruby.vphys
execute store result storage ruby.vphys:w pl.q.y float 0.0001 run scoreboard players get #qy ruby.vphys
execute store result storage ruby.vphys:w pl.q.z float 0.0001 run scoreboard players get #qz ruby.vphys
execute store result storage ruby.vphys:w pl.vv float 0.0001 run scoreboard players get @s ruby.vphys.vv
execute store result storage ruby.vphys:w pl.ux float 0.0001 run scoreboard players get @s ruby.vphys.ux
execute store result storage ruby.vphys:w pl.uz float 0.0001 run scoreboard players get @s ruby.vphys.uz
function ruby.vphys:internal/player_contact/block_mode/gen/pred
data modify storage ruby.vphys:w pl.dl set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w pl.ff set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w pl.tdy set value -100.0f
data modify storage ruby.vphys:w pl.uh set value {x:0.0f,z:0.0f}
scoreboard players set #tdy ruby.vphys -1000000
scoreboard players set #sup ruby.vphys 0
scoreboard players set #zone ruby.vphys 0
scoreboard players set #step ruby.vphys -1
execute if score #md ruby.vphys matches 2 if score #sp ruby.vphys matches 1 if score #onb ruby.vphys matches 0 run function ruby.vphys:internal/player_contact/block_mode/gen/emul
scoreboard players set #pmov ruby.vphys 0
execute unless score #pvx ruby.vphys matches -300..300 run scoreboard players set #pmov ruby.vphys 1
execute unless score #pvz ruby.vphys matches -300..300 run scoreboard players set #pmov ruby.vphys 1
scoreboard players operation #steph ruby.vphys = #psc ruby.vphys
scoreboard players operation #steph ruby.vphys *= #6 ruby.vphys
