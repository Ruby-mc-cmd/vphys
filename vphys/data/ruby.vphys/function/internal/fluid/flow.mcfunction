function ruby.vphys:internal/fluid/height
scoreboard players operation #fc ruby.vphys = #fh ruby.vphys
execute if score #fc ruby.vphys matches 9 run scoreboard players set #fd ruby.vphys 1
execute if score #fc ruby.vphys matches 9 run scoreboard players set #fc ruby.vphys 8
execute positioned ~1 ~ ~0 run function ruby.vphys:internal/fluid/height
execute if score #fh ruby.vphys matches 9 run scoreboard players set #fh ruby.vphys 8
scoreboard players operation #fn ruby.vphys = #fc ruby.vphys
scoreboard players operation #fn ruby.vphys -= #fh ruby.vphys
execute if score #fh ruby.vphys matches 0.. run scoreboard players operation #fx ruby.vphys += #fn ruby.vphys
execute positioned ~-1 ~ ~0 run function ruby.vphys:internal/fluid/height
execute if score #fh ruby.vphys matches 9 run scoreboard players set #fh ruby.vphys 8
scoreboard players operation #fn ruby.vphys = #fc ruby.vphys
scoreboard players operation #fn ruby.vphys -= #fh ruby.vphys
execute if score #fh ruby.vphys matches 0.. run scoreboard players operation #fx ruby.vphys -= #fn ruby.vphys
execute positioned ~0 ~ ~1 run function ruby.vphys:internal/fluid/height
execute if score #fh ruby.vphys matches 9 run scoreboard players set #fh ruby.vphys 8
scoreboard players operation #fn ruby.vphys = #fc ruby.vphys
scoreboard players operation #fn ruby.vphys -= #fh ruby.vphys
execute if score #fh ruby.vphys matches 0.. run scoreboard players operation #fz ruby.vphys += #fn ruby.vphys
execute positioned ~0 ~ ~-1 run function ruby.vphys:internal/fluid/height
execute if score #fh ruby.vphys matches 9 run scoreboard players set #fh ruby.vphys 8
scoreboard players operation #fn ruby.vphys = #fc ruby.vphys
scoreboard players operation #fn ruby.vphys -= #fh ruby.vphys
execute if score #fh ruby.vphys matches 0.. run scoreboard players operation #fz ruby.vphys -= #fn ruby.vphys
