execute store result score #jt ruby.vphys run data get storage ruby.vphys:w o.jt
scoreboard players add #jt ruby.vphys 1
execute store result storage ruby.vphys:w o.jt int 1 run scoreboard players get #jt ruby.vphys
execute if score #jt ruby.vphys matches ..39 run return 0
data modify storage ruby.vphys:w o.jt set value 0
scoreboard players set #jd ruby.vphys 999999
execute if data storage ruby.vphys:w o.jp run function ruby.vphys:internal/terrain_collision/gen/jitter_test
data modify storage ruby.vphys:w o.jp set from storage ruby.vphys:w o.p
data modify storage ruby.vphys:w o.jq set from storage ruby.vphys:w o.q
execute if score #jd ruby.vphys matches ..50 if score #jr ruby.vphys matches 9962.. run function ruby.vphys:internal/object/sleep
execute if score #jd ruby.vphys matches ..50 if score #jr ruby.vphys matches 9962.. run return 1
return 0
