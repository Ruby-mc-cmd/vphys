rotate @s[x_rotation=90] ~ ~-0.001
$execute rotated as @s anchored eyes positioned ^ ^ ^$(d) run summon minecraft:interaction ~ ~-0.015625 ~ {Tags:["ruby.vphys.los"],width:0.03125f,height:0.03125f}
scoreboard players set #glc ruby.vphys 0
execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{looking_at:{"minecraft:entity_type":"minecraft:interaction","minecraft:nbt":{Tags:["ruby.vphys.los"]}}}}} run scoreboard players set #glc ruby.vphys 1
kill @e[type=minecraft:interaction,tag=ruby.vphys.los,distance=..36]
