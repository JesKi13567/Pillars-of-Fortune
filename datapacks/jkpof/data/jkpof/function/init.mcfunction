scoreboard players set #loaded jkpof.int 1
execute unless score #ctrl_lang jkpof.int matches -1.. run scoreboard players set #ctrl_lang jkpof.int -1
execute if score #ctrl_lang jkpof.int matches 0.. run tellraw @a [{storage: "jk:pof", interpret: true, nbt: "txt.POF.show", color: "yellow"}, {storage: "jk:pof", interpret: true, nbt: "txt.datapack.updated", color: "green"}]

# bossbar
bossbar add jkpof:progress ""
bossbar set jkpof:progress color blue

# storage
data modify storage jk:pof data.enchantments set value ["aqua_affinity", "bane_of_arthropods", "binding_curse", "blast_protection", "breach", "channeling", "density", "depth_strider", "efficiency", "feather_falling", "fire_aspect", "fire_protection", "flame", "fortune", "frost_walker", "impaling", "infinity", "knockback", "looting", "loyalty", "luck_of_the_sea", "lunge", "lure", "mending", "multishot", "piercing", "power", "projectile_protection", "protection", "punch", "quick_charge", "respiration", "riptide", "sharpness", "silk_touch", "smite", "soul_speed", "sweeping_edge", "swift_sneak", "thorns", "unbreaking", "vanishing_curse", "wind_burst"]

# 游戏规则
gamerule advance_time false
gamerule advance_weather false
gamerule allow_entering_nether_using_portals false
gamerule block_drops true
gamerule block_explosion_drop_decay true
gamerule command_block_output false
gamerule command_blocks_work false
gamerule drowning_damage true
gamerule elytra_movement_check false
gamerule ender_pearls_vanish_on_death true
gamerule entity_drops true
gamerule fall_damage false
gamerule fire_damage false
gamerule fire_spread_radius_around_player 128
gamerule forgive_dead_players true
gamerule freeze_damage true
gamerule global_sound_events true
gamerule immediate_respawn true
gamerule keep_inventory false
gamerule lava_source_conversion false
gamerule limited_crafting false
gamerule locator_bar false
gamerule log_admin_commands true
gamerule max_block_modifications 1000000
gamerule max_command_forks 1000000
gamerule max_command_sequence_length 1000000
gamerule max_entity_cramming 24
gamerule max_snow_accumulation_height 1
gamerule mob_drops true
gamerule mob_explosion_drop_decay true
gamerule mob_griefing true
gamerule natural_health_regeneration true
gamerule player_movement_check false
gamerule players_nether_portal_creative_delay 100000
gamerule players_nether_portal_default_delay 100000
gamerule players_sleeping_percentage 100
gamerule projectiles_can_break_blocks true
gamerule pvp false
gamerule raids true
gamerule random_tick_speed 0
gamerule reduced_debug_info false
gamerule respawn_radius 0
gamerule send_command_feedback false
gamerule show_advancement_messages false
gamerule show_death_messages false
gamerule spawn_mobs false
gamerule spawn_monsters false
gamerule spawn_patrols false
gamerule spawn_phantoms false
gamerule spawn_wandering_traders false
gamerule spawn_wardens false
gamerule spawner_blocks_work true
gamerule spectators_generate_chunks false
gamerule spread_vines false
gamerule tnt_explodes true
gamerule tnt_explosion_drop_decay false
gamerule universal_anger false
gamerule water_source_conversion true

# 队伍
team add jkpof.red {text: "红队", color: "red"}
team modify jkpof.red color red
team modify jkpof.red collisionRule never
team modify jkpof.red friendlyFire false

team add jkpof.blue {text: "蓝队", color: "blue"}
team modify jkpof.blue color blue
team modify jkpof.blue collisionRule never
team modify jkpof.blue friendlyFire false

team add jkpof.green {text: "绿队", color: "dark_green"}
team modify jkpof.green color dark_green
team modify jkpof.green collisionRule never
team modify jkpof.green friendlyFire false

team add jkpof.yellow {text: "黄队", color: "yellow"}
team modify jkpof.yellow color yellow
team modify jkpof.yellow collisionRule never
team modify jkpof.yellow friendlyFire false

team add jkpof.cyan {text: "青队", color: "aqua"}
team modify jkpof.cyan color aqua
team modify jkpof.cyan collisionRule never
team modify jkpof.cyan friendlyFire false

team add jkpof.white {text: "白队", color: "white"}
team modify jkpof.white color white
team modify jkpof.white collisionRule never
team modify jkpof.white friendlyFire false

team add jkpof.pink {text: "粉队", color: "light_purple"}
team modify jkpof.pink color light_purple
team modify jkpof.pink collisionRule never
team modify jkpof.pink friendlyFire false

team add jkpof.gray {text: "灰队", color: "dark_gray"}
team modify jkpof.gray color dark_gray
team modify jkpof.gray collisionRule never
team modify jkpof.gray friendlyFire false

team add jkpof.gold {text: "橙队", color: "gold"}
team modify jkpof.gold color gold
team modify jkpof.gold collisionRule never
team modify jkpof.gold friendlyFire false

team add jkpof.lime {text: "黄绿队", color: "green"}
team modify jkpof.lime color green
team modify jkpof.lime collisionRule never
team modify jkpof.lime friendlyFire false

team add jkpof.purple {text: "紫队", color: "dark_purple"}
team modify jkpof.purple color dark_purple
team modify jkpof.purple collisionRule never
team modify jkpof.purple friendlyFire false

team add jkpof.light_gray {text: "淡灰队", color: "gray"}
team modify jkpof.light_gray color gray
team modify jkpof.light_gray collisionRule never
team modify jkpof.light_gray friendlyFire false

team add jkpof.traitor {text: "叛徒", color: "red"}
team modify jkpof.traitor collisionRule never
team modify jkpof.traitor friendlyFire false

team add jkpof.allies {text: "同盟", color: "green"}
team modify jkpof.allies color green
team modify jkpof.allies collisionRule never
team modify jkpof.allies friendlyFire false

team add jkpof.spec "旁观者"
team modify jkpof.spec prefix {text: "[s] ", color: "gray"}
team modify jkpof.spec color white
team modify jkpof.spec collisionRule never
team modify jkpof.spec friendlyFire false

# 记分板
scoreboard objectives add jkpof.state dummy "玩家状态"
scoreboard objectives add jkpof.id dummy "玩家id"
scoreboard objectives add jkpof.team dummy "玩家队伍"
scoreboard objectives add jkpof.vote trigger "旁观者投票事件"

scoreboard objectives add jkpof.fishing used:fishing_rod "检查使用钓鱼竿"
scoreboard objectives add jkpof.death deathCount "玩家死亡接口"
scoreboard objectives add jkpof.leavegame custom:leave_game "玩家离开游戏"
scoreboard objectives add jkpof.kills dummy "本局击杀数"
scoreboard objectives add jkpof.lives dummy "本局存活次数"
scoreboard objectives add jkpof.tp dummy "死亡传送标记"

scoreboard objectives add jkpof.cd dummy "玩家冷却（刻）"
scoreboard objectives add jkpof.ray dummy "玩家射线距离"
scoreboard objectives add jkpof.void_charm.last dummy "虚空护符-持续"
scoreboard objectives add jkpof.void_charm.hold dummy "虚空护符-持有"
scoreboard objectives add jkpof.use.apple used:apple "苹果-食用"
scoreboard objectives add jkpof.use.golden_apple used:golden_apple "金苹果-食用"
scoreboard objectives add jkpof.use.enchanted_golden_apple used:enchanted_golden_apple "附魔金苹果-食用"
scoreboard objectives add jkpof.death_note.chance dummy "死亡笔记-概率"
scoreboard objectives add jkpof.death_note.cd dummy "死亡笔记-死亡倒计时"
scoreboard objectives add jkpof.death_note.source dummy "死亡笔记-来源"
scoreboard objectives add jkpof.super_star dummy "无敌星-持续"
scoreboard objectives add jkpof.gravity dummy "重力方向"
scoreboard objectives add jkpof.creative dummy "当个创世神-持续时间（刻）"
scoreboard objectives add jkpof.betrayal dummy "全员敌对玩家标记"
scoreboard objectives add jkpof.bh.hp dummy "五谷丰登-当前生命值"
scoreboard objectives add jkpof.bh.max dummy "五谷丰登-最大生命值"
scoreboard objectives add jkpof.cs.id dummy "连锁换位-id"
scoreboard objectives add jkpof.freeze dummy "生物冻结倒计时"

scoreboard objectives add jkpof.item.order dummy "物品标号"
scoreboard objectives add jkpof.item.count dummy "物品个数"
scoreboard objectives add jkpof.item.is_prop dummy "物品必为道具次数"
scoreboard objectives add jkpof.item.extra.enchanted_book dummy "额外-附魔书"
scoreboard objectives add jkpof.item.extra.potion dummy "额外-药水"

scoreboard objectives add jkpof.X dummy "实体X坐标"
scoreboard objectives add jkpof.Y dummy "实体Y坐标"
scoreboard objectives add jkpof.Z dummy "实体Z坐标"

scoreboard objectives add jkpof.damage.source.last dummy "玩家受伤-来源-最终"
scoreboard objectives add jkpof.damage.source.now dummy "玩家受伤-来源-当前"
scoreboard objectives add jkpof.damage.source.real dummy "玩家受伤-来源-追踪"
scoreboard objectives add jkpof.damage.type.last dummy "玩家受伤-类型-最终"
scoreboard objectives add jkpof.damage.type.now dummy "玩家受伤-类型-当前"
scoreboard objectives add jkpof.damage.type.real dummy "玩家受伤-类型-追踪"
scoreboard objectives add jkpof.damage.forgive dummy "玩家受伤-仇恨计时"
scoreboard objectives add jkpof.damage.temp dummy "玩家受伤-暂时值"

scoreboard objectives add jkpof.stats.round dummy "统计-次数-游玩"
scoreboard objectives add jkpof.stats.win dummy "统计-次数-获胜"
scoreboard objectives add jkpof.stats.kill dummy "统计-次数-击杀"
scoreboard objectives add jkpof.stats.kill.1st dummy "统计-次数-击杀-首次"
scoreboard objectives add jkpof.stats.death.all dummy "统计-次数-死亡-所有"
scoreboard objectives add jkpof.stats.death.suicide dummy "统计-次数-死亡-自杀"
scoreboard objectives add jkpof.stats.death.1st dummy "统计-次数-死亡-首次"
scoreboard objectives add jkpof.stats.respawn dummy "统计-次数-复活"
scoreboard objectives add jkpof.stats.king.kill dummy "统计-次数-击杀王"
scoreboard objectives add jkpof.stats.king.live dummy "统计-次数-耐活王"

scoreboard objectives add jkpof.spawn_egg.ender_dragon used:ender_dragon_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.wither used:wither_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.warden used:warden_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.elder_guardian used:elder_guardian_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.ghast used:ghast_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.blaze used:blaze_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.breeze used:breeze_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.vex used:vex_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.evoker used:evoker_spawn_egg ""

scoreboard objectives add jkpof.spawn_egg.wolf used:wolf_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.cat used:cat_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.parrot used:parrot_spawn_egg ""

scoreboard objectives add jkpof.spawn_egg.villager used:villager_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.rabbit used:rabbit_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.vindicator used:vindicator_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.pillager used:pillager_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.sheep used:sheep_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.fox used:fox_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.zombie used:zombie_spawn_egg ""

scoreboard objectives add jkpof.spawn_egg.chicken used:chicken_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.cow used:cow_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.pig used:pig_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.frog used:frog_spawn_egg ""

scoreboard objectives add jkpof.spawn_egg.bat used:bat_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.tadpole used:tadpole_spawn_egg ""

scoreboard objectives add jkpof.spawn_egg.bee used:bee_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.bogged used:bogged_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.cave_spider used:cave_spider_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.creaking used:creaking_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.creeper used:creeper_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.dolphin used:dolphin_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.drowned used:drowned_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.enderman used:enderman_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.endermite used:endermite_spawn_egg ""
function jkpof:state/frostbite/score_new
scoreboard objectives add jkpof.spawn_egg.goat used:goat_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.guardian used:guardian_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.hoglin used:hoglin_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.husk used:husk_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.iron_golem used:iron_golem_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.llama used:llama_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.magma_cube used:magma_cube_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.nautilus used:nautilus_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.panda used:panda_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.parched used:parched_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.phantom used:phantom_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.piglin used:piglin_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.piglin_brute used:piglin_brute_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.polar_bear used:polar_bear_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.pufferfish used:pufferfish_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.ravager used:ravager_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.shulker used:shulker_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.silverfish used:silverfish_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.skeleton used:skeleton_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.slime used:slime_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.spider used:spider_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.stray used:stray_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.trader_llama used:trader_llama_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.witch used:witch_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.wither_skeleton used:wither_skeleton_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.zoglin used:zoglin_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.zombie_nautilus used:zombie_nautilus_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.zombie_villager used:zombie_villager_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.zombified_piglin used:zombified_piglin_spawn_egg ""
scoreboard objectives add jkpof.spawn_egg.pufferfish_bucket used:pufferfish_bucket ""

scoreboard objectives add jkpof.hp health "♥"

scoreboard players set #2 jkpof.int 2
scoreboard players set #20 jkpof.int 20
scoreboard players set #60 jkpof.int 60

worldborder center 0 0
worldborder warning distance 0
worldborder damage amount 0.5
worldborder damage buffer 1

kill @e[type=!player]

# 解析storage文本用
summon text_display 0 0 0 {Tags: ["jkpof", "jkpof_display_text"], view_range: 0}

#- 游戏
summon text_display 0 70 -90 {Tags: ["jkpof", "jkpof_lobby_const_top_play"], brightness: {block: 15, sky: 15}, billboard: "center", transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [6f, 6f, 6f], translation: [0f, 0f, 0f]}}
summon text_display 0 70 -100 {Tags: ["jkpof", "jkpof_lobby_const_top_lore"], brightness: {block: 15, sky: 15}, billboard: "center", transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [2f, 2f, 2f], translation: [0f, 0f, 0f]}, background: -2030043136, line_width: 1000}
summon text_display 0 67.25 -83.1 {Tags: ["jkpof", "jkpof_display_players"], brightness: {block: 15, sky: 15}, line_width: 1000, background: 0, Rotation: [180f, 0f]}
summon text_display 0 66.75 -83.1 {Tags: ["jkpof", "jkpof_display_players_count"], brightness: {block: 15, sky: 15}, line_width: 1000, background: 0, Rotation: [180f, 0f]}

# 队伍模式
summon interaction 0 65.5 -82.8 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_team"], response: true, width: .5, height: .5}
summon text_display 0 65.75 -83.1 {Tags: ["jkpof", "jkpof_display_ctrl_team"], brightness: {block: 15, sky: 15}, background: 0, Rotation: [180f, 0f]}
summon text_display 0 65.5 -83.1 {Tags: ["jkpof", "jkpof_display_show_ctrl_team"], brightness: {block: 15, sky: 15}, background: 0, Rotation: [180f, 0f]}

# 柱子数
summon interaction 0 64.5 -82.8 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_pillar_count"], response: true, width: .5, height: .5}
summon text_display 0 64.75 -83.1 {Tags: ["jkpof", "jkpof_display_ctrl_pillar_count"], brightness: {block: 15, sky: 15}, background: 0, Rotation: [180f, 0f]}
summon text_display 0 64.5 -83.1 {Tags: ["jkpof", "jkpof_display_show_ctrl_pillar_count"], brightness: {block: 15, sky: 15}, background: 0, Rotation: [180f, 0f]}

#- 道具
scoreboard players set #lobby_item jkpof.int 0

summon text_display -10 70 -100 {Tags: ["jkpof", "jkpof_lobby_const_top_items"], brightness: {block: 15, sky: 15}, billboard: "center", transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [6f, 6f, 6f], translation: [0f, 0f, 0f]}}

summon item_display -10 68.25 -100 {Tags: ["jkpof", "jkpof_display_lobby_item", "-1"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [1f, 1f, 1f], translation: [0f, 0f, 0f]}, Rotation: [90f, 0f]}
summon text_display -10 66.25 -100 {Tags: ["jkpof", "jkpof_display_lobby_item", "-1"], brightness: {block: 15, sky: 15}, Rotation: [-90f, 0f], line_width: 1000}

summon interaction -10 65.5 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "0"], response: true, width: .5, height: .5}
summon interaction -10 65.5 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "1"], response: true, width: .5, height: .5}
summon interaction -10 65.5 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "2"], response: true, width: .5, height: .5}
summon interaction -10 65.5 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "3"], response: true, width: .5, height: .5}
summon interaction -10 65.5 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "4"], response: true, width: .5, height: .5}
summon interaction -10 65.5 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "5"], response: true, width: .5, height: .5}
summon interaction -10 65.5 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "6"], response: true, width: .5, height: .5}
summon interaction -10 65.0 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "7"], response: true, width: .5, height: .5}
summon interaction -10 65.0 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "8"], response: true, width: .5, height: .5}
summon interaction -10 65.0 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "9"], response: true, width: .5, height: .5}
summon interaction -10 65.0 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "10"], response: true, width: .5, height: .5}
summon interaction -10 65.0 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "11"], response: true, width: .5, height: .5}
summon interaction -10 65.0 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "12"], response: true, width: .5, height: .5}
summon interaction -10 65.0 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "13"], response: true, width: .5, height: .5}
summon interaction -10 64.5 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "14"], response: true, width: .5, height: .5}
summon interaction -10 64.5 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "15"], response: true, width: .5, height: .5}
summon interaction -10 64.5 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "16"], response: true, width: .5, height: .5}
summon interaction -10 64.5 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "17"], response: true, width: .5, height: .5}
summon interaction -10 64.5 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "18"], response: true, width: .5, height: .5}
summon interaction -10 64.5 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "19"], response: true, width: .5, height: .5}
summon interaction -10 64.5 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "20"], response: true, width: .5, height: .5}
summon interaction -10 64.0 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "21"], response: true, width: .5, height: .5}
summon interaction -10 64.0 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "22"], response: true, width: .5, height: .5}
summon interaction -10 64.0 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "23"], response: true, width: .5, height: .5}
summon interaction -10 64.0 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "24"], response: true, width: .5, height: .5}
summon interaction -10 64.0 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "25"], response: true, width: .5, height: .5}
summon interaction -10 64.0 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "26"], response: true, width: .5, height: .5}
summon interaction -10 64.0 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "27"], response: true, width: .5, height: .5}

summon item_display -10 65.75 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "0"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "totem_of_undying"}, Rotation: [90f, 0f]}
summon item_display -10 65.75 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "1"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "netherite_ingot"}, Rotation: [90f, 0f]}
summon item_display -10 65.75 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "2"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "creeper_spawn_egg"}, Rotation: [90f, 0f]}
summon item_display -10 65.75 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "3"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "player_head", components: {profile: "JK137"}}, Rotation: [90f, 0f]}
summon item_display -10 65.75 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "4"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "enchanted_book"}, Rotation: [90f, 0f]}
summon item_display -10 65.75 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "5"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "clock", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 65.75 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "6"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "shears", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 65.25 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "7"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "stick", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 65.25 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "8"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "blaze_rod"}, Rotation: [90f, 0f]}
summon item_display -10 65.25 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "9"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "ender_eye"}, Rotation: [90f, 0f]}
summon item_display -10 65.25 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "10"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "elytra"}, Rotation: [90f, 0f]}
summon item_display -10 65.25 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "11"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "writable_book", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 65.25 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "12"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "nether_star"}, Rotation: [90f, 0f]}
summon item_display -10 65.25 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "13"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "end_crystal"}, Rotation: [90f, 0f]}
summon item_display -10 64.75 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "14"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "golden_axe", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 64.75 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "15"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "paper", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 64.75 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "16"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "fire_charge"}, Rotation: [90f, 0f]}
summon item_display -10 64.75 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "17"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "dragon_breath"}, Rotation: [90f, 0f]}
summon item_display -10 64.75 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "18"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "structure_void", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 64.75 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "19"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "dead_bush", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 64.75 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "20"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "beacon"}, Rotation: [90f, 0f]}
summon item_display -10 64.25 -98.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "21"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "chest"}, Rotation: [90f, 0f]}
summon item_display -10 64.25 -98.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "22"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "barrel"}, Rotation: [90f, 0f]}
summon item_display -10 64.25 -99.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "23"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "tnt"}, Rotation: [90f, 0f]}
summon item_display -10 64.25 -99.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "24"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "glass", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 64.25 -100.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "25"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "bedrock", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 64.25 -100.5 {Tags: ["jkpof", "jkpof_display_lobby_item", "26"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "magenta_glazed_terracotta", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}
summon item_display -10 64.25 -101.0 {Tags: ["jkpof", "jkpof_display_lobby_item", "27"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, item: {id: "command_block", components: {enchantment_glint_override: true}}, Rotation: [90f, 0f]}

# 禁用刷怪蛋
scoreboard players set #ctrl_ban.spawn_egg.ender_dragon jkpof.int 0
scoreboard players set #ctrl_ban.spawn_egg.warden jkpof.int 0
scoreboard players set #ctrl_ban.spawn_egg.wither jkpof.int 0

summon text_display -8.0 64.65 -99.5 {Tags: ["jkpof", "jkpof_display_ctrl_ban_spawn_egg", "global"], brightness: {block: 15, sky: 15}, billboard: "center", view_range: 0}

summon interaction -8.0 64.0 -99.0 {Tags: ["jkpof", "jkpof_ctrl_ban_spawn_egg", "ender_dragon"], response: true, width: .5, height: .5}
summon interaction -8.0 64.0 -99.5 {Tags: ["jkpof", "jkpof_ctrl_ban_spawn_egg", "warden"], response: true, width: .5, height: .5}
summon interaction -8.0 64.0 -100.0 {Tags: ["jkpof", "jkpof_ctrl_ban_spawn_egg", "wither"], response: true, width: .5, height: .5}

summon item_display -8.0 64.25 -99.0 {Tags: ["jkpof", "jkpof_display_ctrl_ban_spawn_egg", "ender_dragon"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "ender_dragon_spawn_egg"}, view_range: 0, Rotation: [90f, 0f]}
summon item_display -8.0 64.25 -99.5 {Tags: ["jkpof", "jkpof_display_ctrl_ban_spawn_egg", "warden"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "warden_spawn_egg"}, view_range: 0, Rotation: [90f, 0f]}
summon item_display -8.0 64.25 -100.0 {Tags: ["jkpof", "jkpof_display_ctrl_ban_spawn_egg", "wither"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "wither_spawn_egg"}, view_range: 0, Rotation: [90f, 0f]}

# 禁用死亡笔记
scoreboard players set #ctrl_ban.death_note jkpof.int 0

summon interaction -8.0 64.0 -98.0 {Tags: ["jkpof", "jkpof_ctrl_ban_death_note"], response: true, width: .5, height: .5}
summon text_display -8.0 64.0 -98.0 {Tags: ["jkpof", "jkpof_display_ctrl_ban_death_note"], brightness: {block: 15, sky: 15}, billboard: "center", view_range: 0}

# 禁用创世神
scoreboard players set #ctrl_ban.creative jkpof.int 0

summon interaction -8.0 64.0 -101.0 {Tags: ["jkpof", "jkpof_ctrl_ban_creative"], response: true, width: .5, height: .5}
summon text_display -8.0 64.0 -101.0 {Tags: ["jkpof", "jkpof_display_ctrl_ban_creative"], brightness: {block: 15, sky: 15}, billboard: "center", view_range: 0}

#- 事件
scoreboard players set #event_order jkpof.int 0

summon text_display 10 70 -100 {Tags: ["jkpof", "jkpof_lobby_const_top_events"], brightness: {block: 15, sky: 15}, billboard: "center", transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [6f, 6f, 6f], translation: [0f, 0f, 0f]}}

summon item_display 10 68.25 -100 {Tags: ["jkpof", "jkpof_display_event_order", "-99"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [1f, 1f, 1f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon text_display 10 66.25 -100 {Tags: ["jkpof", "jkpof_display_event_order", "-99"], brightness: {block: 15, sky: 15}, Rotation: [90f, 0f], line_width: 1000}

summon interaction 10 65.5 -99 {Tags: ["jkpof", "jkpof_display_event_switch"], response: true, width: .5, height: .5}
summon text_display 10 65.625 -99 {Tags: ["jkpof", "jkpof_display_event_switch"], brightness: {block: 15, sky: 15}, Rotation: [90f, 0f]}

summon interaction 10 65.5 -101 {Tags: ["jkpof", "jkpof_display_event_ctrl"], response: true, width: .5, height: .5}
summon text_display 10 65.625 -101 {Tags: ["jkpof", "jkpof_display_event_ctrl"], brightness: {block: 15, sky: 15}, Rotation: [90f, 0f]}

summon interaction 11.0 65.5 -100 {Tags: ["jkpof", "jkpof_display_event_num"], response: true, width: .5, height: .5}
summon text_display 11.0 65.625 -100 {Tags: ["jkpof", "jkpof_display_event_num"], brightness: {block: 15, sky: 15}, view_range: 0, Rotation: [90f, 0f]}

# 事件的修改文本
scoreboard players set #event_border.t jkpof.int 2
scoreboard players set #event_nuke.t jkpof.int 1
scoreboard players set #event_lightning.t jkpof.int 3
scoreboard players set #event_touch_change.block_type jkpof.int 0
summon marker 0 0 0 {Tags: ["jkpof", "jkpof_marker_text", "jkpof_touch_text"]}

# 列表
summon interaction 10.5 65.0 -101.0 {Tags: ["jkpof", "jkpof_display_event_order", "-3"], response: true, width: .5, height: .5}
summon interaction 10.5 65.0 -100.5 {Tags: ["jkpof", "jkpof_display_event_order", "-2"], response: true, width: .5, height: .5}
summon interaction 10.5 65.0 -100.0 {Tags: ["jkpof", "jkpof_display_event_order", "-1"], response: true, width: .5, height: .5}
summon interaction 10.5 65.0 -99.5 {Tags: ["jkpof", "jkpof_display_event_order", "0"], response: true, width: .5, height: .5}
summon interaction 10.5 65.0 -99.0 {Tags: ["jkpof", "jkpof_display_event_order", "1"], response: true, width: .5, height: .5}
summon interaction 10.5 65.0 -98.5 {Tags: ["jkpof", "jkpof_display_event_order", "2"], response: true, width: .5, height: .5}
summon interaction 10.5 65.0 -98.0 {Tags: ["jkpof", "jkpof_display_event_order", "3"], response: true, width: .5, height: .5}
summon interaction 10.5 64.5 -101.0 {Tags: ["jkpof", "jkpof_display_event_order", "4"], response: true, width: .5, height: .5}
summon interaction 10.5 64.5 -100.5 {Tags: ["jkpof", "jkpof_display_event_order", "5"], response: true, width: .5, height: .5}
summon interaction 10.5 64.5 -100.0 {Tags: ["jkpof", "jkpof_display_event_order", "6"], response: true, width: .5, height: .5}
summon interaction 10.5 64.5 -99.5 {Tags: ["jkpof", "jkpof_display_event_order", "7"], response: true, width: .5, height: .5}
summon interaction 10.5 64.5 -99.0 {Tags: ["jkpof", "jkpof_display_event_order", "8"], response: true, width: .5, height: .5}
summon interaction 10.5 64.5 -98.5 {Tags: ["jkpof", "jkpof_display_event_order", "9"], response: true, width: .5, height: .5}
summon interaction 10.5 64.5 -98.0 {Tags: ["jkpof", "jkpof_display_event_order", "10"], response: true, width: .5, height: .5}
summon interaction 10.5 64.0 -101.0 {Tags: ["jkpof", "jkpof_display_event_order", "11"], response: true, width: .5, height: .5}
summon interaction 10.5 64.0 -100.5 {Tags: ["jkpof", "jkpof_display_event_order", "12"], response: true, width: .5, height: .5}
summon interaction 10.5 64.0 -100.0 {Tags: ["jkpof", "jkpof_display_event_order", "13"], response: true, width: .5, height: .5}
summon interaction 10.5 64.0 -99.5 {Tags: ["jkpof", "jkpof_display_event_order", "14"], response: true, width: .5, height: .5}
summon interaction 10.5 64.0 -99.0 {Tags: ["jkpof", "jkpof_display_event_order", "15"], response: true, width: .5, height: .5}
summon interaction 10.5 64.0 -98.5 {Tags: ["jkpof", "jkpof_display_event_order", "16"], response: true, width: .5, height: .5}
summon interaction 10.5 64.0 -98.0 {Tags: ["jkpof", "jkpof_display_event_order", "17"], response: true, width: .5, height: .5}

summon item_display 10.5 65.25 -101.0 {Tags: ["jkpof", "jkpof_display_event_order", "-3"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 65.25 -100.5 {Tags: ["jkpof", "jkpof_display_event_order", "-2"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 65.25 -100.0 {Tags: ["jkpof", "jkpof_display_event_order", "-1"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 65.25 -99.5 {Tags: ["jkpof", "jkpof_display_event_order", "0"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 65.25 -99.0 {Tags: ["jkpof", "jkpof_display_event_order", "1"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 65.25 -98.5 {Tags: ["jkpof", "jkpof_display_event_order", "2"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 65.25 -98.0 {Tags: ["jkpof", "jkpof_display_event_order", "3"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.75 -101.0 {Tags: ["jkpof", "jkpof_display_event_order", "4"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.75 -100.5 {Tags: ["jkpof", "jkpof_display_event_order", "5"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.75 -100.0 {Tags: ["jkpof", "jkpof_display_event_order", "6"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.75 -99.5 {Tags: ["jkpof", "jkpof_display_event_order", "7"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.75 -99.0 {Tags: ["jkpof", "jkpof_display_event_order", "8"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.75 -98.5 {Tags: ["jkpof", "jkpof_display_event_order", "9"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.75 -98.0 {Tags: ["jkpof", "jkpof_display_event_order", "10"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.25 -101.0 {Tags: ["jkpof", "jkpof_display_event_order", "11"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.25 -100.5 {Tags: ["jkpof", "jkpof_display_event_order", "12"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.25 -100.0 {Tags: ["jkpof", "jkpof_display_event_order", "13"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.25 -99.5 {Tags: ["jkpof", "jkpof_display_event_order", "14"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.25 -99.0 {Tags: ["jkpof", "jkpof_display_event_order", "15"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.25 -98.5 {Tags: ["jkpof", "jkpof_display_event_order", "16"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
summon item_display 10.5 64.25 -98.0 {Tags: ["jkpof", "jkpof_display_event_order", "17"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}

summon item_display 10.2 65.25 -99.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "1"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 65.25 -98.5 {Tags: ["jkpof", "jkpof_display_event_order_mini", "2"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 65.25 -98.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "3"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.75 -101.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "4"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.75 -100.5 {Tags: ["jkpof", "jkpof_display_event_order_mini", "5"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.75 -100.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "6"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.75 -99.5 {Tags: ["jkpof", "jkpof_display_event_order_mini", "7"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.75 -99.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "8"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.75 -98.5 {Tags: ["jkpof", "jkpof_display_event_order_mini", "9"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.75 -98.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "10"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.25 -101.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "11"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.25 -100.5 {Tags: ["jkpof", "jkpof_display_event_order_mini", "12"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.25 -100.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "13"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.25 -99.5 {Tags: ["jkpof", "jkpof_display_event_order_mini", "14"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.25 -99.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "15"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.25 -98.5 {Tags: ["jkpof", "jkpof_display_event_order_mini", "16"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}
summon item_display 10.2 64.25 -98.0 {Tags: ["jkpof", "jkpof_display_event_order_mini", "17"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.35f, .35f, .35f], translation: [0f, 0f, 0f]}, view_range: 0, Rotation: [-90f, 0f]}

# 预设
summon interaction 10.5 64.25 -103 {Tags: ["jkpof", "jkpof_ctrl_event_preset"], response: true, width: .5, height: .5}
summon text_display 10.5 65.05 -103 {Tags: ["jkpof", "jkpof_display_ctrl_event_preset"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 10.5 64.5 -103 {Tags: ["jkpof", "jkpof_display_ctrl_event_preset"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-90f, 0f]}
scoreboard players set #event_preset jkpof.int -1
function jkpof:state/0/interaction/lobby/event/preset/global

#- 设置
summon text_display 0 70 -110 {Tags: ["jkpof", "jkpof_lobby_const_top_settings"], brightness: {block: 15, sky: 15}, billboard: "center", transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [6f, 6f, 6f], translation: [0f, 0f, 0f]}}

## 游戏模式
summon interaction 0 66.75 -100 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_game_mode"], response: true, width: .5, height: .5}
summon text_display 0 67.55 -100 {Tags: ["jkpof", "jkpof_display_ctrl_game_mode"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display 0 67.0 -100 {Tags: ["jkpof", "jkpof_display_show_ctrl_game_mode"], brightness: {block: 15, sky: 15}, billboard: "center"}

## 随机物品给予
summon text_display -2 68.5 -110 {Tags: ["jkpof", "jkpof_display_ctrl_item_show"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 分配模式
summon interaction -2 64.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_item_mode"], response: true, width: .5, height: .5}
summon text_display -2 65.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_item_mode"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display -2 64.5 -110 {Tags: ["jkpof", "jkpof_display_ctrl_item_mode"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 数量
summon interaction -2 65.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_item_count"], response: true, width: .5, height: .5}
summon text_display -2 66.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_item_count"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display -2 65.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_item_count"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 间隔秒数
summon interaction -2 66.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_item_time"], response: true, width: .5, height: .5}
summon text_display -2 67.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_item_time"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display -2 66.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_item_time"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 道具概率
summon interaction -2 67.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_item_prop_chance"], response: true, width: .5, height: .5}
summon text_display -2 68.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_item_prop_chance"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display -2 67.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_item_prop_chance"], brightness: {block: 15, sky: 15}, billboard: "center"}

## 柱子
summon text_display 0 68.5 -110 {Tags: ["jkpof", "jkpof_display_ctrl_pillar_show"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 种类
summon interaction 0 64.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_pillar_type"], response: true, width: .5, height: .5}
summon text_display 0 65.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_pillar_type"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 0 64.5 -110 {Tags: ["jkpof", "jkpof_display_ctrl_pillar_type"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 高度
summon interaction 0 65.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_pillar_height"], response: true, width: .5, height: .5}
summon text_display 0 66.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_pillar_height"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display 0 65.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_pillar_height"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 间距
summon interaction 0 66.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_pillar_distance"], response: true, width: .5, height: .5}
summon text_display 0 67.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_pillar_distance"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display 0 66.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_pillar_distance"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 中心柱子
summon interaction 0 67.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_pillar_center"], response: true, width: .5, height: .5}
summon text_display 0 68.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_pillar_center"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display 0 67.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_pillar_center"], brightness: {block: 15, sky: 15}, billboard: "center"}

## 地面
summon text_display 2 68.5 -110 {Tags: ["jkpof", "jkpof_display_ctrl_ground_show"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 种类
summon interaction 2 64.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_ground_type"], response: true, width: .5, height: .5}
summon text_display 2 65.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_ground_type"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 2 64.5 -110 {Tags: ["jkpof", "jkpof_display_ctrl_ground_type"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 半径
summon interaction 2 65.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_ground_radius"], response: true, width: .5, height: .5}
summon text_display 2 66.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_ground_radius"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display 2 65.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_ground_radius"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 层数
summon interaction 2 66.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_ground_floor"], response: true, width: .5, height: .5}
summon text_display 2 67.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_ground_floor"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display 2 66.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_ground_floor"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 形状
summon interaction 2 67.25 -110 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_ground_shape"], response: true, width: .5, height: .5}
summon text_display 2 68.05 -110 {Tags: ["jkpof", "jkpof_display_ctrl_ground_shape"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon text_display 2 67.5 -110 {Tags: ["jkpof", "jkpof_display_show_ctrl_ground_shape"], brightness: {block: 15, sky: 15}, billboard: "center"}

## 杂项
summon text_display 0 66.75 -116 {Tags: ["jkpof", "jkpof_display_ctrl_others_show"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 彩蛋
summon interaction -15.75 64.0 -103.75 {Tags: ["jkpof", "jkpof_egg", "jkpof_silent"], response: true, width: .5, height: .5}
summon item_display -15.87 64.15 -103.87 {Tags: ["jkpof", "jkpof_egg"], transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.45f, .45f, .45f], translation: [0f, 0f, 0f]}, Rotation: [135f, 45f]}

# 统计信息
summon interaction 0 64.01 -96.0 {Tags: ["jkpof", "jkpof_stats", "jkpof_silent"], response: true, width: 2, height: .1}
summon text_display 0 64.01 -96.2 {Tags: ["jkpof", "jkpof_display_stats"], brightness: {block: 15, sky: 15}, background: 0, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [1.8f, 1.8f, 1.8f], translation: [0f, 0f, 0f]}, Rotation: [180f, -90f]}

# 语言
summon interaction 0 64.01 -101.5 {Tags: ["jkpof", "jkpof_ctrl_lang"], response: true, width: 1, height: .1}
summon text_display 0 64.01 -101.7 {Tags: ["jkpof", "jkpof_display_ctrl_lang"], brightness: {block: 15, sky: 15}, text: {text: "Lang", color: "green"}, background: 0, Rotation: [0f, -90f]}
summon text_display 0 64.01 -101.2 {Tags: ["jkpof", "jkpof_display_show_ctrl_lang"], brightness: {block: 15, sky: 15}, text: {text: "???", color: "yellow"}, background: 0, Rotation: [0f, -90f]}
summon text_display 0 64.01 -102.4 {Tags: ["jkpof", "jkpof_lobby_const_short_text_explain"], brightness: {block: 15, sky: 15}, text: [{text: "POF = Pillars of Fortune", color: "yellow"}, "\n", {text: "VOF = Votes of Fortune", color: "aqua"}, "\n", {text: "BOF = Brooms of Fortune", color: "green"}, "\n", {text: "EOF = Eggs of Fortune", color: "gold"}, "\n", {text: "DOF = Death of Fortune", color: "red"}, "\n", {text: "FOF = Fishing of Fortune", color: "light_purple"}], background: 0, Rotation: [0f, -90f], view_range: 0}
summon text_display 0 65.0 -101.5 {Tags: ["jkpof", "jkpof_lobby_const_set_lang_1st"], brightness: {block: 15, sky: 15}, text: [{text: "请先设置语言！\n請先設定語言！\nSet your language first!", color: "green"}, {text: "\n↓↓↓", color: "yellow"}], billboard: "center", line_width: 1000}

# 时间
summon interaction 0 64.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_time"], response: true, width: .5, height: .5}
summon text_display 0 65.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_time"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 0 64.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_time"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "clock"}, Glowing: true, Rotation: [-180f, 0f]}

# 夜视
summon interaction 2 64.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_night_vision"], response: true, width: .5, height: .5}
summon text_display 2 65.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_night_vision"], brightness: {block: 15, sky: 15}, billboard: "center", text: {translate: "effect.minecraft.night_vision", color: "green"}}
summon item_display 2 64.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_night_vision"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 自然回血
summon interaction -2 64.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_natural_regen"], response: true, width: .5, height: .5}
summon text_display -2 65.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_natural_regen"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display -2 64.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_natural_regen"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 进度展示
summon interaction -2 65.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_advancement"], response: true, width: .5, height: .5}
summon text_display -2 66.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_advancement"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display -2 65.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_advancement"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 定位栏
summon interaction 2 65.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_locator_bar"], response: true, width: .5, height: .5}
summon text_display 2 66.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_locator_bar"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 2 65.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_locator_bar"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 动作栏倒计时
summon interaction -2 66.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_actionbar"], response: true, width: .5, height: .5}
summon text_display -2 67.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_actionbar"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display -2 66.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_actionbar"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 事件进度条
summon interaction 2 66.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_bossbar"], response: true, width: .5, height: .5}
summon text_display 2 67.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_bossbar"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 2 66.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_bossbar"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

# 列表生命值
summon interaction 0 65.25 -116 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_player_list"], response: true, width: .5, height: .5}
summon text_display 0 66.05 -116 {Tags: ["jkpof", "jkpof_display_ctrl_player_list"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 0 65.5 -116 {Tags: ["jkpof", "jkpof_display_ctrl_player_list"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-180f, 0f]}

## 特殊规则
summon text_display 10.5 64.5 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_special_rules_show"], brightness: {block: 15, sky: 15}, billboard: "center"}

# 颠倒模式
summon interaction 10.5 64.25 -111.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_upside_down"], response: true, width: .5, height: .5}
summon text_display 10.5 65.05 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_upside_down"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 10.5 64.5 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_upside_down"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-135f, 0f]}

# 初始工具
summon interaction 10.5 65.25 -111.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_init_tool"], response: true, width: .5, height: .5}
summon text_display 10.5 66.05 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_init_tool"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 10.5 65.5 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_init_tool"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-135f, 0f]}

# 双倍生命值
summon interaction 12.5 64.25 -109.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_double_health"], response: true, width: .5, height: .5}
summon text_display 12.5 65.05 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_double_health"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 12.5 64.5 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_double_health"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-135f, 0f]}

# 奖励箱
summon interaction 12.5 65.25 -109.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_bonus_chest"], response: true, width: .5, height: .5}
summon text_display 12.5 66.05 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_bonus_chest"], brightness: {block: 15, sky: 15}, billboard: "center", text: [{translate: "selectWorld.bonusItems", color: "green"}]}
summon item_display 12.5 65.5 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_bonus_chest"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-135f, 0f]}

# 出生点保护
summon interaction 12.5 66.25 -109.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_spawn_protect"], response: true, width: .5, height: .5}
summon text_display 12.5 67.05 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_spawn_protect"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 12.5 66.5 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_spawn_protect"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-135f, 0f]}

# 零摩擦弹性碰撞试验场
summon interaction 10.5 66.25 -111.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_zero_friction"], response: true, width: .5, height: .5}
summon text_display 10.5 67.05 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_zero_friction"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 10.5 66.5 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_zero_friction"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, Rotation: [-135f, 0f]}

## 地图
summon text_display -10.5 66.5 -110.5 {Tags: ["jkpof", "jkpof_display_ctrl_map"], brightness: {block: 15, sky: 15}, billboard: "center"}

summon interaction -12.0 64.5 -109.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "0"], response: true, width: .5, height: .5}
summon interaction -11.5 64.5 -109.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "-1"], response: true, width: .5, height: .5}
summon interaction -12.0 65.5 -109.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "1"], response: true, width: .5, height: .5}
summon interaction -11.5 65.5 -109.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "2"], response: true, width: .5, height: .5}
summon interaction -11.0 65.5 -110.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "3"], response: true, width: .5, height: .5}
summon interaction -10.5 65.5 -110.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "4"], response: true, width: .5, height: .5}
summon interaction -10.0 65.5 -111.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "5"], response: true, width: .5, height: .5}
summon interaction -9.5 65.5 -111.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "6"], response: true, width: .5, height: .5}
summon interaction -9.0 65.5 -112.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "7"], response: true, width: .5, height: .5}
summon interaction -12.0 65.0 -109.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "8"], response: true, width: .5, height: .5}
summon interaction -11.5 65.0 -109.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "9"], response: true, width: .5, height: .5}
summon interaction -11.0 65.0 -110.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "10"], response: true, width: .5, height: .5}
summon interaction -10.5 65.0 -110.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "11"], response: true, width: .5, height: .5}
summon interaction -10.0 65.0 -111.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "12"], response: true, width: .5, height: .5}
summon interaction -9.5 65.0 -111.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "13"], response: true, width: .5, height: .5}
summon interaction -9.0 65.0 -112.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "14"], response: true, width: .5, height: .5}
summon interaction -10.0 64.5 -111.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "15"], response: true, width: .5, height: .5}
summon interaction -9.5 64.5 -111.5 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "16"], response: true, width: .5, height: .5}
summon interaction -9.0 64.5 -112.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map", "17"], response: true, width: .5, height: .5}
summon interaction -10.0 64.25 -109.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map_custom", "b1", "1st_2"], response: true, width: .5, height: .5}
summon interaction -9.0 64.25 -110.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map_custom", "b2", "1st_2"], response: true, width: .5, height: .5}
summon interaction -9.0 64.25 -108.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map_custom", "b3"], response: true, width: .5, height: .5}
summon interaction -8.0 64.25 -109.0 {Tags: ["jkpof", "jkpof_ctrl", "jkpof_ctrl_map_custom", "b4"], response: true, width: .5, height: .5}

summon item_display -12.0 64.75 -109.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "0"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "barrier"}, Rotation: [135f, 0f]}
summon item_display -11.5 64.75 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "-1"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "map"}, Rotation: [135f, 0f]}
summon item_display -12.0 65.75 -109.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "1"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "cobweb"}, Rotation: [135f, 0f]}
summon item_display -11.5 65.75 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "2"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "honey_block"}, Rotation: [135f, 0f]}
summon item_display -11.0 65.75 -110.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "3"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "snow_block"}, Rotation: [135f, 0f]}
summon item_display -10.5 65.75 -110.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "4"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "gold_block"}, Rotation: [135f, 0f]}
summon item_display -10.0 65.75 -111.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "5"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "decorated_pot"}, Rotation: [135f, 0f]}
summon item_display -9.5 65.75 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "6"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "end_stone"}, Rotation: [135f, 0f]}
summon item_display -9.0 65.75 -112.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "7"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "ladder"}, Rotation: [135f, 0f]}
summon item_display -12.0 65.25 -109.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "8"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "big_dripleaf"}, Rotation: [135f, 0f]}
summon item_display -11.5 65.25 -109.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "9"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "cauldron"}, Rotation: [135f, 0f]}
summon item_display -11.0 65.25 -110.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "10"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "tnt"}, Rotation: [135f, 0f]}
summon item_display -10.5 65.25 -110.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "11"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "soul_sand"}, Rotation: [135f, 0f]}
summon item_display -10.0 65.25 -111.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "12"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "hay_block"}, Rotation: [135f, 0f]}
summon item_display -9.5 65.25 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "13"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "oak_log"}, Rotation: [135f, 0f]}
summon item_display -9.0 65.25 -112.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "14"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "pink_stained_glass"}, Rotation: [135f, 0f]}
summon item_display -10.0 64.75 -111.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "15"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "loom"}, Rotation: [135f, 0f]}
summon item_display -9.5 64.75 -111.5 {Tags: ["jkpof", "jkpof_display_ctrl_map", "16"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "cartography_table"}, Rotation: [135f, 0f]}
summon item_display -9.0 64.75 -112.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "17"], brightness: {block: 15, sky: 15}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "smooth_stone"}, Rotation: [135f, 0f]}
summon item_display -10.0 64.5 -109.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "jkpof_ctrl_map_custom", "b1", "1st_2"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "glass"}, Rotation: [135f, 0f], view_range: 0}
summon item_display -9.0 64.5 -110.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "jkpof_ctrl_map_custom", "b2", "1st_2"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "glass"}, Rotation: [135f, 0f], view_range: 0}
summon item_display -9.0 64.5 -108.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "jkpof_ctrl_map_custom", "b3"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "glass"}, Rotation: [135f, 0f], view_range: 0}
summon item_display -8.0 64.5 -109.0 {Tags: ["jkpof", "jkpof_display_ctrl_map", "jkpof_ctrl_map_custom", "b4"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item: {id: "glass"}, Rotation: [135f, 0f], view_range: 0}

## 预设
summon interaction 0 64.25 -113 {Tags: ["jkpof", "jkpof_ctrl_preset"], response: true, width: .5, height: .5}
summon text_display 0 65.05 -113 {Tags: ["jkpof", "jkpof_display_ctrl_preset"], brightness: {block: 15, sky: 15}, billboard: "center"}
summon item_display 0 64.5 -113 {Tags: ["jkpof", "jkpof_display_ctrl_preset"], brightness: {block: 15, sky: 15}, CustomNameVisible: true, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.4f, .4f, .4f], translation: [0f, 0f, 0f]}, item_display: "gui", Rotation: [-180f, 0f]}

scoreboard players set #ctrl_preset jkpof.int -1
function jkpof:state/0/interaction/ctrl/preset/global

## 重置
function jkpof:state/0/enter
