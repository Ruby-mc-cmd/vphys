function ruby.vphys:api/explode {power:1.5,r_obj:7.0,r_player:5.0}
particle minecraft:explosion_emitter ~ ~ ~
playsound minecraft:entity.generic.explode block @a ~ ~ ~ 4 1
execute as @e[type=!#ruby.vphys:no_contact,distance=..4] run damage @s 8 minecraft:explosion
execute as @a[distance=..4,gamemode=!creative,gamemode=!spectator] run damage @s 8 minecraft:explosion
function ruby.vphys:api/remove
