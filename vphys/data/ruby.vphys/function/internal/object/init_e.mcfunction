execute store result score #t ruby.vphys run data get storage ruby.vphys:w a.restitution 1000
execute if score #t ruby.vphys matches ..-1 run scoreboard players set #t ruby.vphys 0
execute if score #t ruby.vphys matches 1001.. run scoreboard players set #t ruby.vphys 1000
execute store result storage ruby.vphys:w o.e float 0.001 run scoreboard players get #t ruby.vphys
execute if score #t ruby.vphys matches 1000.. run data modify storage ruby.vphys:w o.el set value 1b
