$execute unless entity @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,distance=..$(r)] unless score @s ruby.vphys.md matches 1.. run return run scoreboard players set @s ruby.vphys.ev 0
function ruby.vphys:internal/player_contact/block_mode/begin
function ruby.vphys:internal/player_contact/box
function ruby.vphys:internal/player_contact/block_mode/each with storage ruby.vphys:w pq
function ruby.vphys:internal/player_contact/block_mode/post
