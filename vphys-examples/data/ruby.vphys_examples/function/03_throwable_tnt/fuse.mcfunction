scoreboard players add @s ruby.vphys_examples.fuse 1
particle minecraft:smoke ~ ~0.4 ~ 0 0 0 0.01 1
execute if score @s ruby.vphys_examples.fuse matches 40.. run particle minecraft:flame ~ ~0.4 ~ 0 0 0 0.02 1
execute if score @s ruby.vphys_examples.fuse matches 60.. run function ruby.vphys_examples:03_throwable_tnt/boom
