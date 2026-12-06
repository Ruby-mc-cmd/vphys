tag @s add ruby.vphys.grab
scoreboard players operation @s ruby.vphys.gi = #gbi ruby.vphys
scoreboard players set @s ruby.vphys.gh 2
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{ruby_vphys_grab:true}] run scoreboard players set @s ruby.vphys.gh 1
execute if score #gbt ruby.vphys matches ..11999 run scoreboard players set #gbt ruby.vphys 12000
data modify storage ruby.vphys:w gp set value {nr:0,tv:0,bk:0,T:{x:0.0f,y:0.0f,z:0.0f},Hd:{x:0.0f,z:0.0f},dHp:{x:0.0f,z:0.0f}}
execute store result storage ruby.vphys:w gp.d float 0.0001 run scoreboard players get #gbt ruby.vphys
data modify storage ruby.vphys:w gp.dc set from storage ruby.vphys:w gp.d
data modify storage ruby.vphys:w gp.dh set compute default float {type:"mul",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"gp.d"},{type:"length",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"gl.x"},{type:"storage",storage:"ruby.vphys:w",path:"gl.z"}]}]}
data modify storage ruby.vphys:w gp.g set from storage ruby.vphys:w gr.g
data modify storage ruby.vphys:w gp.c set from storage ruby.vphys:w gr.g
data modify storage ruby.vphys:w gp.Rr set from storage ruby.vphys:w gr.Rr
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{ruby_vphys_grab:true,near:1b}] run data modify storage ruby.vphys:w gp.nr set value 1
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{ruby_vphys_grab:true}] if items entity @s weapon.offhand *[minecraft:custom_data~{ruby_vphys_grab:true,near:1b}] run data modify storage ruby.vphys:w gp.nr set value 1
data modify storage ruby.vphys:w gp.f.x set from storage ruby.vphys:w gf.x
data modify storage ruby.vphys:w gp.f.z set from storage ruby.vphys:w gf.z
execute store result storage ruby.vphys:w pid.id int 1 run scoreboard players get @s ruby.vphys.pid
function ruby.vphys_examples:04_grab_beam/beam/io/save with storage ruby.vphys:w pid
playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 0.3 1.8
