scoreboard players operation #d ruby.vphys_examples = @s ruby.vphys.impact
scoreboard players operation #d ruby.vphys_examples /= #250 ruby.vphys_examples
execute store result storage ruby.vphys_examples:w hurt.d int 1 run scoreboard players get #d ruby.vphys_examples
function ruby.vphys_examples:16_impact_damage/hurt_m with storage ruby.vphys_examples:w hurt
