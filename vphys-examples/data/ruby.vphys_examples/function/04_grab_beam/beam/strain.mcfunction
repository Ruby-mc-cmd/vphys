execute store result score #t ruby.vphys run data get storage ruby.vphys:w gp.bk
scoreboard players add #t ruby.vphys 1
execute store result storage ruby.vphys:w gp.bk int 1 run scoreboard players get #t ruby.vphys
execute if score #t ruby.vphys matches 20.. run scoreboard players set #grel ruby.vphys 1
