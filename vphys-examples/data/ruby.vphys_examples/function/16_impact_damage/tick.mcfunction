execute as @e[tag=ruby.vphys.obj,scores={ruby.vphys.impact=300..}] at @s run particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.1 8
execute if data storage ruby.vphys_examples:cfg {damage:1} as @e[type=!#ruby.vphys:no_contact,scores={ruby.vphys.impact=500..}] run function ruby.vphys_examples:16_impact_damage/hurt
execute if data storage ruby.vphys_examples:cfg {damage:1} as @a[scores={ruby.vphys.impact=500..}] run function ruby.vphys_examples:16_impact_damage/hurt
