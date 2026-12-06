summon minecraft:item_display ~ ~ ~ {Tags:["ruby.vphys.tmp"],view_range:0.0f,item:{id:"minecraft:player_head",count:1}}
item modify entity @n[type=minecraft:item_display,tag=ruby.vphys.tmp] contents {type:"minecraft:fill_player_head",entity:"this"}
data modify storage ruby.vphys:w a.item set from entity @n[type=minecraft:item_display,tag=ruby.vphys.tmp] item
kill @e[type=minecraft:item_display,tag=ruby.vphys.tmp]
