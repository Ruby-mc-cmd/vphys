scoreboard objectives add ruby.vphys_examples dummy
function ruby.vphys_examples:03_throwable_tnt/load
function ruby.vphys_examples:04_grab_beam/load
function ruby.vphys_examples:16_impact_damage/load
tellraw @a [{text:"[ruby.vphys examples] ",color:"aqua"},{text:"Click here for the menu",color:"yellow",underlined:true,click_event:{action:"run_command",command:"/function ruby.vphys_examples:menu"}}]
