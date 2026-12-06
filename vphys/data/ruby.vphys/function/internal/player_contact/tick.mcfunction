scoreboard players add #now ruby.vphys 1
execute as @a[gamemode=!spectator] at @s run function ruby.vphys:internal/player_contact/one_tagged
execute if score #now ruby.vphys matches 0.. run scoreboard players operation #t ruby.vphys = #now ruby.vphys
scoreboard players operation #t ruby.vphys %= #100 ruby.vphys
execute if score #t ruby.vphys matches 0 as @a unless score @s ruby.vphys.md matches 1.. run function ruby.vphys:internal/player_contact/clear_mod
