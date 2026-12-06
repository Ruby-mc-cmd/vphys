execute if score #sup ruby.vphys matches 1 if score #jmp ruby.vphys matches 1 if score #md ruby.vphys matches 2 unless score @s ruby.vphys.jc matches 1.. run return run function ruby.vphys:internal/player_contact/block_mode/jump
execute if score #md ruby.vphys matches 0 run return run function ruby.vphys:internal/player_contact/block_mode/enter
execute if score #md ruby.vphys matches 2 run function ruby.vphys:internal/player_contact/block_mode/gen/kin
