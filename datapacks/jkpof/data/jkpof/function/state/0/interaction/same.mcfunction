execute as @s[tag=!jkpof_silent] run playsound block.note_block.bell block @a
execute as @s[tag=!jkpof_silent] run scoreboard players set #countdown jkpof.int 10

execute as @s[tag=jkpof_ctrl_event_preset] run function jkpof:state/0/interaction/lobby/event/preset/global

execute as @s[tag=jkpof_ctrl_ban_spawn_egg, tag=ender_dragon] run function jkpof:state/0/interaction/lobby/item/ban/spawn_egg {id: 'ender_dragon'}
execute as @s[tag=jkpof_ctrl_ban_spawn_egg, tag=warden] run function jkpof:state/0/interaction/lobby/item/ban/spawn_egg {id: 'warden'}
execute as @s[tag=jkpof_ctrl_ban_spawn_egg, tag=wither] run function jkpof:state/0/interaction/lobby/item/ban/spawn_egg {id: 'wither'}
execute as @s[tag=jkpof_ctrl_ban_death_note] run function jkpof:state/0/interaction/lobby/item/ban/prop {id: 11, name: 'death_note', color: 'dark_red'}
execute as @s[tag=jkpof_ctrl_ban_creative] run function jkpof:state/0/interaction/lobby/item/ban/prop {id: 27, name: 'creative', color: 'gold'}

execute as @s[tag=jkpof_ctrl_game_mode] run function jkpof:state/0/interaction/ctrl/item/game_mode

execute as @s[tag=jkpof_ctrl_team] run function jkpof:state/0/interaction/ctrl/change {id: 'team', op: 'add', step: 1, limit: '3..', reset: 0, show: 'pillar'}

execute as @s[tag=jkpof_ctrl_item_mode] run function jkpof:state/0/interaction/ctrl/change {id: 'item_mode', op: 'add', step: 1, limit: '2..', reset: 0, show: 'item'}
execute as @s[tag=jkpof_ctrl_item_count] run function jkpof:state/0/interaction/ctrl/item/count

execute as @s[tag=jkpof_ctrl_pillar_type] run function jkpof:state/0/interaction/ctrl/change {id: 'pillar_type', op: 'add', step: 1, limit: '4..', reset: 0, show: 'ground'}
execute as @s[tag=jkpof_ctrl_pillar_distance] run function jkpof:state/0/interaction/ctrl/change {id: 'pillar_distance', op: 'add', step: 1, limit: '3..', reset: 0, show: 'pillar'}
execute as @s[tag=jkpof_ctrl_pillar_center] run function jkpof:state/0/interaction/ctrl/change {id: 'pillar_center', op: 'add', step: 1, limit: '3..', reset: 0, show: 'pillar'}

execute as @s[tag=jkpof_ctrl_ground_type] run function jkpof:state/0/interaction/ctrl/change {id: 'ground_type', op: 'add', step: 1, limit: '4..', reset: 0, show: 'ground'}
execute as @s[tag=jkpof_ctrl_ground_shape] run function jkpof:state/0/interaction/ctrl/change {id: 'ground_shape', op: 'add', step: 1, limit: '2..', reset: 0, show: 'ground'}

execute as @s[tag=jkpof_ctrl_natural_regen] run function jkpof:state/0/interaction/ctrl/switcher {id: 'natural_regen', item: 'golden_apple'}
execute as @s[tag=jkpof_ctrl_night_vision] run function jkpof:state/0/interaction/ctrl/switcher {id: 'night_vision', item: 'golden_carrot'}
execute as @s[tag=jkpof_ctrl_advancement] run function jkpof:state/0/interaction/ctrl/switcher {id: 'advancement', item: 'dragon_egg'}
execute as @s[tag=jkpof_ctrl_player_list] run function jkpof:state/0/interaction/ctrl/switcher {id: 'player_list', item: 'oak_sign'}
execute as @s[tag=jkpof_ctrl_locator_bar] run function jkpof:state/0/interaction/ctrl/switcher {id: 'locator_bar', item: 'compass'}
execute as @s[tag=jkpof_ctrl_actionbar] run function jkpof:state/0/interaction/ctrl/switcher {id: 'actionbar', item: 'name_tag'}
execute as @s[tag=jkpof_ctrl_bossbar] run function jkpof:state/0/interaction/ctrl/switcher {id: 'bossbar', item: 'repeater'}

execute as @s[tag=jkpof_ctrl_upside_down] run function jkpof:state/0/interaction/ctrl/switcher {id: 'upside_down', item: 'magenta_glazed_terracotta'}
execute as @s[tag=jkpof_ctrl_upside_down] if score #ctrl_upside_down jkpof.int matches 1 run tellraw @a ["", {storage: "jk:pof", interpret: true, nbt: "txt.POF.show", color: "yellow"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.upside_down.name", color: "green"}, {storage: "jk:pof", interpret: true, nbt: "txt.char.colon"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.global.player_get_on_spawn.p1"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.item.gravity_device.name", color: "light_purple"}, {text: "*2", color: "light_purple"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.global.player_get_on_spawn.p2"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.upside_down.lore"}]
execute as @s[tag=jkpof_ctrl_double_health] run function jkpof:state/0/interaction/ctrl/switcher {id: 'double_health', item: 'cake'}
execute as @s[tag=jkpof_ctrl_init_tool] run function jkpof:state/0/interaction/ctrl/switcher {id: 'init_tool', item: 'shears'}
execute as @s[tag=jkpof_ctrl_init_tool] if score #ctrl_init_tool jkpof.int matches 1 run tellraw @a ["", {storage: "jk:pof", interpret: true, nbt: "txt.POF.show", color: "yellow"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.init_tool.name", color: "green"}, {storage: "jk:pof", interpret: true, nbt: "txt.char.colon"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.global.player_get_on_spawn.p1"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.item.shears.name", color: "aqua"}, {text: "*1", color: "aqua"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.global.player_get_on_spawn.p2"}, {storage: "jk:pof", interpret: true, nbt: "txt.char.dot"}]
execute as @s[tag=jkpof_ctrl_bonus_chest] run function jkpof:state/0/interaction/ctrl/switcher {id: 'bonus_chest', item: 'chest'}
execute as @s[tag=jkpof_ctrl_bonus_chest] if score #ctrl_bonus_chest jkpof.int matches 1 run tellraw @a ["", {storage: "jk:pof", interpret: true, nbt: "txt.POF.show", color: "yellow"}, {translate: "selectWorld.bonusItems", color: "green"}, {storage: "jk:pof", interpret: true, nbt: "txt.char.colon"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.global.player_get_on_spawn.p1"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.item.loot_chest.name", color: "yellow"}, {text: "*1", color: "yellow"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.global.player_get_on_spawn.p2"}, {storage: "jk:pof", interpret: true, nbt: "txt.char.dot"}]
execute as @s[tag=jkpof_ctrl_zero_friction] run function jkpof:state/0/interaction/ctrl/switcher {id: 'zero_friction', item: 'slime_block'}
execute as @s[tag=jkpof_ctrl_zero_friction] if score #ctrl_zero_friction jkpof.int matches 1 run tellraw @a ["", {storage: "jk:pof", interpret: true, nbt: "txt.POF.show", color: "yellow"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.zero_friction.name", color: "green"}, {storage: "jk:pof", interpret: true, nbt: "txt.char.colon"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.zero_friction.lore"}]
execute as @s[tag=jkpof_ctrl_spawn_protect] run function jkpof:state/0/interaction/ctrl/switcher {id: 'spawn_protect', item: 'glass'}
execute as @s[tag=jkpof_ctrl_spawn_protect] if score #ctrl_spawn_protect jkpof.int matches 1 run tellraw @a ["", {storage: "jk:pof", interpret: true, nbt: "txt.POF.show", color: "yellow"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.spawn_protect.name", color: "green"}, {storage: "jk:pof", interpret: true, nbt: "txt.char.colon"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.spawn_protect.lore.p1"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.item.cage.name", color: "yellow"}, {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.spawn_protect.lore.p2"}]

execute as @s[tag=jkpof_ctrl_lang] run function jkpof:state/0/interaction/ctrl/lang/0

execute as @s[tag=jkpof_display_lobby_item] run function jkpof:state/0/interaction/lobby/item/global
execute as @s[tag=jkpof_display_event_order] run function jkpof:state/0/interaction/lobby/event/show/global
execute as @s[tag=jkpof_display_event_switch] run function jkpof:state/0/interaction/lobby/event/switch/global
execute as @s[tag=jkpof_display_event_ctrl] run function jkpof:state/0/interaction/lobby/event/ctrl/global
execute as @s[tag=jkpof_display_event_num] run function jkpof:state/0/interaction/lobby/event/num

execute as @s[tag=jkpof_ctrl_map, tag=-1] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: -1}
execute as @s[tag=jkpof_ctrl_map, tag=0] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 0}
execute as @s[tag=jkpof_ctrl_map, tag=1] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 1}
execute as @s[tag=jkpof_ctrl_map, tag=2] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 2}
execute as @s[tag=jkpof_ctrl_map, tag=3] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 3}
execute as @s[tag=jkpof_ctrl_map, tag=4] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 4}
execute as @s[tag=jkpof_ctrl_map, tag=5] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 5}
execute as @s[tag=jkpof_ctrl_map, tag=6] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 6}
execute as @s[tag=jkpof_ctrl_map, tag=7] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 7}
execute as @s[tag=jkpof_ctrl_map, tag=8] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 8}
execute as @s[tag=jkpof_ctrl_map, tag=9] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 9}
execute as @s[tag=jkpof_ctrl_map, tag=10] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 10}
execute as @s[tag=jkpof_ctrl_map, tag=11] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 11}
execute as @s[tag=jkpof_ctrl_map, tag=12] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 12}
execute as @s[tag=jkpof_ctrl_map, tag=13] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 13}
execute as @s[tag=jkpof_ctrl_map, tag=14] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 14}
execute as @s[tag=jkpof_ctrl_map, tag=15] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 15}
execute as @s[tag=jkpof_ctrl_map, tag=16] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 16}
execute as @s[tag=jkpof_ctrl_map, tag=17] run function jkpof:state/0/interaction/ctrl/ground/map/num {n: 17}

execute as @s[tag=jkpof_ctrl_preset] run function jkpof:state/0/interaction/ctrl/preset/global
execute as @s[tag=jkpof_ctrl] run function jkpof:state/0/interaction/ctrl/preset/custom
