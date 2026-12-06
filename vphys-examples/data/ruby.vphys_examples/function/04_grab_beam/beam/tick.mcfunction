scoreboard players add #gnow ruby.vphys 1
scoreboard players operation #gprev ruby.vphys = #gnow ruby.vphys
scoreboard players remove #gprev ruby.vphys 2
execute if entity @a[tag=ruby.vphys.grab] run function ruby.vphys_examples:04_grab_beam/beam/hold_all
execute as @a[tag=!ruby.vphys.grab,gamemode=!spectator] if score @s ruby.vphys.gu >= #gprev ruby.vphys if score @s ruby.vphys.gu <= #gnow ruby.vphys at @s run function ruby.vphys_examples:04_grab_beam/beam/try
