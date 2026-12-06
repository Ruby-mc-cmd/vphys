execute store result storage ruby.vphys:w org.x float 0.0001 run scoreboard players get #ox4 ruby.vphys
execute store result storage ruby.vphys:w org.y float 0.0001 run scoreboard players get #oy4 ruby.vphys
execute store result storage ruby.vphys:w org.z float 0.0001 run scoreboard players get #oz4 ruby.vphys
scoreboard players operation #gt4 ruby.vphys = #gnow ruby.vphys
scoreboard players operation #gt4 ruby.vphys %= #4 ruby.vphys
execute as @a[tag=ruby.vphys.grab] run function ruby.vphys_examples:04_grab_beam/beam/check
execute as @a[tag=ruby.vphys.grab] at @s run function ruby.vphys_examples:04_grab_beam/beam/held
