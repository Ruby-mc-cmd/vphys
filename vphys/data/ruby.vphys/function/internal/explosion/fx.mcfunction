scoreboard players operation #t ruby.vphys = #xro ruby.vphys
scoreboard players operation #t ruby.vphys > #xrp ruby.vphys
execute if score #t ruby.vphys matches 40000.. run particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1
execute unless score #t ruby.vphys matches 40000.. run particle minecraft:explosion ~ ~ ~ 0 0 0 0 1
playsound minecraft:entity.generic.explode block @a ~ ~ ~ 4 0.75
