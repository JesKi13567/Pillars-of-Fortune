$execute unless score #lobby_item jkpof.int matches $(id) run return 0

$scoreboard players add #ctrl_ban.$(name) jkpof.int 1
$execute if score #ctrl_ban.$(name) jkpof.int matches 2.. run scoreboard players set #ctrl_ban.$(name) jkpof.int 0

$function jkpof:state/0/interaction/lobby/item/ban/prop_show {name: $(name), color: $(color)}
