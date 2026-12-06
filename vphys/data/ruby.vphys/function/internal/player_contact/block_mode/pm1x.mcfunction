scoreboard players set #lo ruby.vphys 0
scoreboard players operation #lo ruby.vphys < @s ruby.vphys.q1x
scoreboard players set #hi ruby.vphys 0
scoreboard players operation #hi ruby.vphys > @s ruby.vphys.q1x
scoreboard players operation #x ruby.vphys = #r ruby.vphys
scoreboard players operation #x ruby.vphys > #lo ruby.vphys
scoreboard players operation #x ruby.vphys < #hi ruby.vphys
scoreboard players operation @s ruby.vphys.q1x -= #x ruby.vphys
scoreboard players operation #r ruby.vphys -= #x ruby.vphys
