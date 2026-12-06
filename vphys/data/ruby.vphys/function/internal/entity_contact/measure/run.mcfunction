scoreboard players set #emh ruby.vphys 0
scoreboard players set #emw ruby.vphys 0
function ruby.vphys:internal/entity_contact/measure/h0
function ruby.vphys:internal/entity_contact/measure/w0
scoreboard players operation @s ruby.vphys.eh = #emh ruby.vphys
scoreboard players operation @s ruby.vphys.ew = #emw ruby.vphys
scoreboard players set @s ruby.vphys.et 20
