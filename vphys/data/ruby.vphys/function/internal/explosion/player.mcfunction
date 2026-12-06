execute at @s summon minecraft:marker run function ruby.vphys:internal/util/read_feet
execute store result score #psc ruby.vphys run attribute @s minecraft:scale get 1000
scoreboard players set #pvx ruby.vphys 0
scoreboard players set #pvy ruby.vphys 0
scoreboard players set #pvz ruby.vphys 0
function ruby.vphys:internal/player_contact/box
function ruby.vphys:internal/explosion/gen/pnear
execute if score #xd ruby.vphys > #xrp ruby.vphys run return 0
execute if score #xlos ruby.vphys matches 1 run function ruby.vphys:internal/explosion/los_player
execute if score #xlos ruby.vphys matches 1 if score #xlc ruby.vphys matches 0 run return 0
function ruby.vphys:internal/explosion/gen/player
execute store result score #isc ruby.vphys run compute default float {type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xq.m.x"},{type:"storage",storage:"ruby.vphys:w",path:"xq.m.y"},{type:"storage",storage:"ruby.vphys:w",path:"xq.m.z"}]} 2000
function ruby.vphys:internal/impact/set
execute if score #pme ruby.vphys matches 1 if score #xkb ruby.vphys matches 1.. run function ruby.vphys:internal/explosion/kick
execute if score #xdm ruby.vphys matches 1.. run function ruby.vphys:internal/explosion/hurt with storage ruby.vphys:w xq
