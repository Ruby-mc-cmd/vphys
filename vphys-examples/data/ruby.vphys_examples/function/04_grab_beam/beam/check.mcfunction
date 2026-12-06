execute if score @s ruby.vphys.gh matches 1 unless items entity @s weapon.mainhand *[minecraft:custom_data~{ruby_vphys_grab:true}] if items entity @s weapon.offhand *[minecraft:custom_data~{ruby_vphys_grab:true}] at @s run function ruby.vphys_examples:04_grab_beam/beam/fkey
execute if score @s ruby.vphys.gh matches 2 unless items entity @s weapon.offhand *[minecraft:custom_data~{ruby_vphys_grab:true}] if items entity @s weapon.mainhand *[minecraft:custom_data~{ruby_vphys_grab:true}] at @s run function ruby.vphys_examples:04_grab_beam/beam/fkey
execute if entity @s[tag=ruby.vphys.gtog] if items entity @s weapon.offhand *[minecraft:custom_data~{ruby_vphys_hold:1b}] unless items entity @s weapon.mainhand *[minecraft:custom_data~{ruby_vphys_hold:1b}] at @s run function ruby.vphys_examples:04_grab_beam/beam/fkey
execute if score @s ruby.vphys.gf >= #gnow ruby.vphys run scoreboard players operation @s ruby.vphys.gu = #gnow ruby.vphys
execute if entity @s[tag=ruby.vphys.gtog] run scoreboard players operation @s ruby.vphys.gu = #gnow ruby.vphys
execute unless score @s ruby.vphys.gu >= #gprev ruby.vphys run return run function ruby.vphys_examples:04_grab_beam/beam/release
execute if score @s ruby.vphys.gu > #gnow ruby.vphys run return run function ruby.vphys_examples:04_grab_beam/beam/release
execute if entity @s[gamemode=spectator] run return run function ruby.vphys_examples:04_grab_beam/beam/release
scoreboard players set #gcap ruby.vphys 100000
scoreboard players operation @s ruby.vphys.gw = #gcap ruby.vphys
scoreboard players operation #ggi ruby.vphys = @s ruby.vphys.gi
scoreboard players set #gfound ruby.vphys 0
execute at @s as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,distance=..42] if score @s ruby.vphys.id = #ggi ruby.vphys run function ruby.vphys_examples:04_grab_beam/beam/count
execute if score #gfound ruby.vphys matches 0 run function ruby.vphys_examples:04_grab_beam/beam/release
