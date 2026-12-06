scoreboard players set #pml ruby.vphys 0
execute store success score #pml ruby.vphys run scoreboard players add #ruby_vphys_probe hb.Motion 1
scoreboard players set #pme ruby.vphys 0
data modify storage ruby.vphys:w pprobe set value {e:"p_motion:forward_1"}
execute if score #pml ruby.vphys matches 1 store success score #pme ruby.vphys run function ruby.vphys:internal/player_contact/probe_ench with storage ruby.vphys:w pprobe
execute store result score #pblk ruby.vphys run data get storage ruby.vphys:config player_block
execute unless score #pme ruby.vphys matches 1 run scoreboard players set #pblk ruby.vphys 0
execute store result score #pstand ruby.vphys run data get storage ruby.vphys:config player_stand
execute if score #pblk ruby.vphys matches 0 run scoreboard players set #pstand ruby.vphys 0
execute store result storage ruby.vphys:w pmass float 0.01 run data get storage ruby.vphys:config player_mass 100
data modify storage ruby.vphys:w pim set compute default float {type:"div",left:1.0f,right:{type:"storage",storage:"ruby.vphys:w",path:"pmass"}}
data modify storage ruby.vphys:w pkw set value 0.3f
data modify storage ruby.vphys:w pstomp set value 1.0f
data modify storage ruby.vphys:w pstomp set from storage ruby.vphys:config player_stomp
data modify storage ruby.vphys:w pmc set value {f:"#p_motion:xyz"}
