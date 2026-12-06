data modify storage ruby.vphys:w it set value {id:"minecraft:stone",count:1}
execute if data storage ruby.vphys:w a.block run data modify storage ruby.vphys:w it.id set from storage ruby.vphys:w a.block
execute unless data storage ruby.vphys:w a.item.id if data storage ruby.vphys:w a.item run data modify storage ruby.vphys:w it.id set from storage ruby.vphys:w a.item
execute if data storage ruby.vphys:w a.item.id run data modify storage ruby.vphys:w it merge from storage ruby.vphys:w a.item
data modify entity @s item set from storage ruby.vphys:w it
