advancement revoke @s only ruby.vphys_examples:03_throwable_tnt/use
execute if score @s ruby.vphys_examples.cd matches 1.. run return 0
scoreboard players set @s ruby.vphys_examples.cd 8
execute rotated as @s positioned 0.0 0.0 0.0 summon minecraft:marker run function ruby.vphys_examples:03_throwable_tnt/dir
data modify storage ruby.vphys_examples:w args set value {block:"minecraft:tnt",size:0.6,mass:4,friction:0.7,restitution:0.2,pos:"^ ^ ^0.8",tag:"ruby.vphys_examples.tnt"}
data modify storage ruby.vphys_examples:w args.vel set from storage ruby.vphys_examples:w dir
execute at @s anchored eyes positioned ^ ^ ^ run function ruby.vphys:spawn_item with storage ruby.vphys_examples:w
playsound minecraft:entity.tnt.primed player @a ~ ~ ~ 1 1
playsound minecraft:entity.snowball.throw player @a ~ ~ ~ 0.8 0.6
execute unless entity @s[gamemode=creative] run item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:-1,add:true}
