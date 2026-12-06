scoreboard players set #phh ruby.vphys 1800
execute if predicate ruby.vphys:sneaking run scoreboard players set #phh ruby.vphys 1500
execute if predicate ruby.vphys:swimming run scoreboard players set #phh ruby.vphys 600
execute if predicate ruby.vphys:fall_flying run scoreboard players set #phh ruby.vphys 600
scoreboard players operation #phh ruby.vphys *= #psc ruby.vphys
scoreboard players operation #phh ruby.vphys /= #1000 ruby.vphys
scoreboard players set #phw ruby.vphys 300
scoreboard players operation #phw ruby.vphys *= #psc ruby.vphys
scoreboard players operation #phw ruby.vphys /= #1000 ruby.vphys
execute store result storage ruby.vphys:w ph.x float 0.001 run scoreboard players get #phw ruby.vphys
execute store result storage ruby.vphys:w ph.z float 0.001 run scoreboard players get #phw ruby.vphys
execute store result storage ruby.vphys:w ph.y float 0.0005 run scoreboard players get #phh ruby.vphys
execute store result storage ruby.vphys:w pb.x float 0.0001 run scoreboard players get #ppx ruby.vphys
scoreboard players operation #t ruby.vphys = #phh ruby.vphys
scoreboard players operation #t ruby.vphys *= #5 ruby.vphys
scoreboard players operation #t ruby.vphys += #ppy ruby.vphys
execute store result storage ruby.vphys:w pb.y float 0.0001 run scoreboard players get #t ruby.vphys
execute store result storage ruby.vphys:w pb.z float 0.0001 run scoreboard players get #ppz ruby.vphys
execute store result storage ruby.vphys:w pv.x float 0.0001 run scoreboard players get #pvx ruby.vphys
execute store result storage ruby.vphys:w pv.y float 0.0001 run scoreboard players get #pvy ruby.vphys
execute store result storage ruby.vphys:w pv.z float 0.0001 run scoreboard players get #pvz ruby.vphys
scoreboard players operation #t ruby.vphys = #ppush ruby.vphys
execute if predicate ruby.vphys:sprinting run scoreboard players operation #t ruby.vphys *= #3 ruby.vphys
execute if predicate ruby.vphys:sprinting run scoreboard players operation #t ruby.vphys /= #2 ruby.vphys
execute if predicate ruby.vphys:sneaking run scoreboard players operation #t ruby.vphys /= #2 ruby.vphys
execute store result storage ruby.vphys:w pj float 0.0025 run scoreboard players get #t ruby.vphys
