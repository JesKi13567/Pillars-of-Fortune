$scoreboard players $(op) #ctrl_$(id) jkpof.int $(step)
$execute if score #ctrl_$(id) jkpof.int matches $(limit) run scoreboard players set #ctrl_$(id) jkpof.int $(reset)

$function jkpof:state/0/interaction/ctrl/$(show)/show
