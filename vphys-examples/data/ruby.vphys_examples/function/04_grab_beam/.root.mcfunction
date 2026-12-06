data modify storage ruby.vphys:w gge set value {e:"ruby.vphys_examples:04_grab_beam/toggle"}
scoreboard players set #gge ruby.vphys 0
execute store success score #gge ruby.vphys run function ruby.vphys_examples:04_grab_beam/beam/give_ench with storage ruby.vphys:w gge
execute if score #gge ruby.vphys matches 0 run function ruby.vphys_examples:04_grab_beam/beam/give_plain
