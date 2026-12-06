execute if score #face ruby.vphys matches 0 store result score #sx ruby.vphys run data get storage ruby.vphys:w b2.a 10000
execute if score #face ruby.vphys matches 1 store result score #sx ruby.vphys run data get storage ruby.vphys:w b2.d 10000
execute if score #face ruby.vphys matches 2 store result score #sx ruby.vphys run data get storage ruby.vphys:w b2.b 10000
execute if score #face ruby.vphys matches 3 store result score #sx ruby.vphys run data get storage ruby.vphys:w b2.e 10000
execute if score #face ruby.vphys matches 4 store result score #sx ruby.vphys run data get storage ruby.vphys:w b2.c 10000
execute if score #face ruby.vphys matches 5 store result score #sx ruby.vphys run data get storage ruby.vphys:w b2.f 10000
execute if score #face ruby.vphys matches 0 run scoreboard players operation #sx ruby.vphys *= #-1 ruby.vphys
execute if score #face ruby.vphys matches 2 run scoreboard players operation #sx ruby.vphys *= #-1 ruby.vphys
execute if score #face ruby.vphys matches 4 run scoreboard players operation #sx ruby.vphys *= #-1 ruby.vphys
execute if score #face ruby.vphys matches 0 run scoreboard players add #sx ruby.vphys 10000
execute if score #face ruby.vphys matches 2 run scoreboard players add #sx ruby.vphys 10000
execute if score #face ruby.vphys matches 4 run scoreboard players add #sx ruby.vphys 10000
return 1
