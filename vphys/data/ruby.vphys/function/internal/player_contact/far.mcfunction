scoreboard players set @s ruby.vphys.pv 0
scoreboard players set @s ruby.vphys.ev 0
execute if score @s ruby.vphys.fk matches 1.. if predicate ruby.vphys:on_ground run function ruby.vphys:internal/player_contact/landed
