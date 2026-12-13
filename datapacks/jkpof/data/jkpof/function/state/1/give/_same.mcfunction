# 个数（随机）
execute if score #ctrl_item_count_order jkpof.int matches 3 store result score #item_count jkpof.int run random value 1..4
execute if score #ctrl_item_count_order jkpof.int matches 4 store result score #item_count jkpof.int run random value 1..8
execute if score #ctrl_item_count_order jkpof.int matches 3..4 run scoreboard players operation @a[scores={jkpof.state=2}] jkpof.item.count = #item_count jkpof.int

# 分数
execute if score #is_prop jkpof.int matches 0 store result score #item_order jkpof.int run function jkpof:state/random/item/order
execute if score #is_prop jkpof.int matches 0 if score #ctrl_item_prop_chance jkpof.int matches 1 if score #item_order jkpof.int matches 24.. if predicate {type: "random_chance", chance: 0.01} run scoreboard players set #is_prop jkpof.int 1
execute if score #is_prop jkpof.int matches 0 if score #ctrl_item_prop_chance jkpof.int matches 2 if score #item_order jkpof.int matches 24.. if predicate {type: "random_chance", chance: 0.02} run scoreboard players set #is_prop jkpof.int 1
execute if score #is_prop jkpof.int matches 0 if score #ctrl_item_prop_chance jkpof.int matches 3 if score #item_order jkpof.int matches 24.. if predicate {type: "random_chance", chance: 0.03} run scoreboard players set #is_prop jkpof.int 1
execute if score #is_prop jkpof.int matches 0 if score #ctrl_item_prop_chance jkpof.int matches 4 if score #item_order jkpof.int matches 24.. if predicate {type: "random_chance", chance: 0.04} run scoreboard players set #is_prop jkpof.int 1
execute if score #is_prop jkpof.int matches 0 if score #ctrl_item_prop_chance jkpof.int matches 5 if score #item_order jkpof.int matches 24.. if predicate {type: "random_chance", chance: 0.05} run scoreboard players set #is_prop jkpof.int 1
execute if score #is_prop jkpof.int matches 1 store result score #item_order jkpof.int run random value 1..23

execute if score #ctrl_ban.death_note jkpof.int matches 1 if score #item_order jkpof.int matches 1 store result score #item_order jkpof.int run random value 3..23
execute if score #ctrl_ban.creative jkpof.int matches 1 if score #item_order jkpof.int matches 2 store result score #item_order jkpof.int run random value 3..23
execute if score #ctrl_ban.spawn_egg.ender_dragon jkpof.int matches 1 if score #item_order jkpof.int matches 24 store result score #item_order jkpof.int run function jkpof:state/random/item/ban_spawn_egg
execute if score #ctrl_ban.spawn_egg.warden jkpof.int matches 1 if score #item_order jkpof.int matches 25 store result score #item_order jkpof.int run function jkpof:state/random/item/ban_spawn_egg
execute if score #ctrl_ban.spawn_egg.wither jkpof.int matches 1 if score #item_order jkpof.int matches 26 store result score #item_order jkpof.int run function jkpof:state/random/item/ban_spawn_egg

scoreboard players operation @a[scores={jkpof.state=2}] jkpof.item.order = #item_order jkpof.int

# 真正
execute if score #event_prop_supply.count.enchanted_book jkpof.int matches 1.. run function jkpof:state/1/give/extra {A: 'r', S: 'a[scores={jkpof.state=2}]', I: 'enchanted_book'}
execute if score #event_prop_supply.count.potion jkpof.int matches 1.. run function jkpof:state/1/give/extra {A: 'r', S: 'a[scores={jkpof.state=2}]', I: 'potion'}
function jkpof:state/1/give/real {A: 'r[', S: 'a[scores={jkpof.state=2}]'}
