# 《沉渊航路（Sunken Meridian）》40–60 小时全案企划、美术圣经与 Godot 4 工程库

克苏鲁世界观下的太空舰队沙盒 RPG 完整开发资料库（**主会话全四幕剧情/美术圣经 × 战斗分支 V2.0 原创战斗体系/Godot 4 工程现已完成统一合并**）。

仓库包含四大核心模块：
1. **`AGENTS.md`**：多 AI 协同开发最高规则与权威真源索引（Codex / Antigravity / Claude Code / Cursor 通用入口）；
2. **`docs/`**：宇宙宪法、21 星系百科、八大势力圣经、40–60 小时活态全四幕剧本、60h 深层系统与 **V2.0 原创战斗设计圣经 / Godot 4 渲染工程手册**；
3. **`art_bible/`**：全游戏 3A 写实美术指导书、250 项资产生产 JSON 清单与提示词全库；
4. **`godot_battle_backdrop/`**：零外部贴图、纯程序化渲染的 Godot 4 独立可运行动态战斗场景包。

---

## 完整目录结构索引

```text
sunken-meridian/
├── README.md                                            # 本项目总导航索引
├── AGENTS.md                                            # ★ 多 AI 协同开发宪法（必读：真源优先级、V2.0战斗与美术红线）
├── .gitignore                                           # Godot 4 + 通用系统/IDE 忽略配置
│
├── art_bible/                                           # 【全游戏美术生产圣经】（9 份，约 775 KB）
│   ├── README_FOR_CODEX.md                              # ★ 美术生产管线总交接指南与三步流水线手册
│   ├── 00_art_direction_master_and_qa_rules.md          # 总美术指导书、八大势力官方色板/PBR、比例尺与 QA 验收红线
│   ├── 01_ships_topdown_sprites_prompts.md              # 全游戏 43 型正交俯视战舰精灵 + 8 幅 16:9 旗舰鉴赏图 Prompt
│   ├── 02_weapons_drones_and_vfx_prompts.md             # 16 款武器炮塔 + 8 类无人机/自爆艇 + 12 类核心 VFX 与 Shader 参数
│   ├── 03_characters_portraits_prompts.md               # 47 张电影级写实肖像卡 + 结局C Img2Img 批处理管线 + 路人头像模板
│   ├── 04_star_systems_planets_and_megastructures_prompts.md # 7 恒星 + 10 行星双贴图 + 19 空间站/巨构双视角 + 4 无缝背景
│   ├── 05_event_illustrations_and_cutscenes_prompts.md  # 30 张 16:9 剧情过场、奇遇、众生相与四大结局史诗定格 CG Prompt
│   ├── 06_ui_hud_icons_and_unreliable_ui_specs.md       # V2.0 重工业战斗 HUD、66 枚写实图标集与三阶 UI 欺骗 Shader 手册
│   └── 07_codex_production_manifest.json                # ★ 机器可读全量 250 项资产生产清单 JSON（P0:107 / P1:99 / P2:44）
│
├── godot_battle_backdrop/                               # 【Godot 4 独立可运行动态战斗场景包】（纯程序化零贴图）
│   ├── project.godot                                    # Godot 4.3+ (Forward+) 导入按 F5 即可交互漫游预览
│   ├── README_GODOT_INTEGRATION.md                      # 快捷键说明与 3 行代码接入正式战斗主场景手册
│   ├── scenes/battle_backdrop/                          # BattleBackdropDemo.tscn / 可复用 BattleBackdrop.tscn
│   ├── scripts/battle_backdrop/                         # 21星系宪法对齐的三大视觉预设、盲环巨构残骸与微尘层、总控脚本
│   └── shaders/battle_backdrop/                         # 深空星云、日蚀/灯塔/苍白风暴天体、冲击波与认知压力后处理
│
├── docs/                                                # 【世界宪法、全四幕剧本、深层系统与 Godot 4 工程设计】
│   ├── 00_universe_canon_and_40_60h_pacing.md           # ★ 【最高宪法】两百年编年史、21星系名录、8大势力领袖与60h蓝图
│   ├── combat_design_godot.md                           # ★ 【V2.0 原创战斗最高真源】双极锚定天平、战争迷雾、30°跳弹、4舱段与锚定链
│   ├── art_direction_godot.md                           # ★ 【Godot 4 渲染工程手册】2D PBR CanvasTexture、6核心Shader与UI Theme落地
│   ├── story_outline.md                                 # 初版总体大纲与跨媒介参考灵感矩阵
│   ├── main_story_questline_and_scripts.md              # 四幕主线精简总纲
│   ├── faction_tri_helix_corp.md                        # 核心派系：三曜财团深度设定集
│   │
│   ├── galaxy/                                          # 【全星区三大环带 21 星系完整百科】
│   │   ├── 01_inner_ring_atlas.md                       # 内环 7 大星系深化 + 断桥港四层垂直巨城与供需物价矩阵
│   │   ├── 02_mid_ring_rust_belt_atlas.md               # 中环锈蚀外环 8 大星系、建国铁三角与废墟微观切片
│   │   └── 03_outer_abyss_black_tide_atlas.md           # 外环黑潮盲区 6 大禁区星系、五大非欧异变、星图漂移与三密钥解谜
│   │
│   ├── factions/                                        # 【其余七大势力与深渊生态全圣经】
│   │   ├── 01_iron_directorate.md                       # 铁幕统合局完整百科
│   │   ├── 02_order_of_the_wick.md                      # 守灯修会完整百科
│   │   ├── 03_gilded_syndicate.md                       # 自由航商行会完整百科
│   │   ├── 04_echo_institute.md                         # 回声研究院完整百科
│   │   ├── 05_split_pupil_cult.md                       # 裂瞳教派完整百科
│   │   └── 06_abyssal_and_quarantine_entities.md        # 检疫看守者、苍白回波与“无光之瞳”硬核宇宙学
│   │
│   ├── act1/                                            # 【序章 + 第一幕《灯塔之下》｜反跑腿重构版｜10~13h】
│   │   ├── 01_world_map_and_locations.md
│   │   ├── 02_characters_and_officers.md
│   │   ├── 03_prologue_full_script.md                   # 活态拾荒竞争、邮船担保与黑市竞价
│   │   ├── 04_act1_full_script.md                       # 去三点打卡、零同港传话、去木桩堵门、30天动态变体
│   │   ├── 05_act1_side_quests_and_vignettes.md         # 全支线自然发现入口与活世界连锁反应
│   │   ├── 06_mechanics_balance_and_data.md             # 已升级对接 V2.0 原创战斗数值规格
│   │   └── 07_art_audio_and_prompts.md
│   │
│   ├── act2/                                            # 【第二幕《禁忌打捞》｜活态重构版｜12~16h】
│   │   ├── 01_act2_main_questline_and_scripts.md        # 先行建城自动升格、无空气墙提前探索、严谨跨系通讯
│   │   └── 02_act2_side_quests_and_alpha_site_dungeon.md# 全6条中环支线自然入口 + 14~35天拖延演化后果
│   │
│   ├── act3_4/                                          # 【第三与第四幕终局史诗｜活态重构版｜20~29h】
│   │   ├── 01_act3_blind_awakening_script.md            # 45天星港沦陷时钟、三密钥跨维度物理破拆与战线实时联动
│   │   └── 02_act4_meridian_choice_and_endings.md       # 前线集结港实景告别、四大零复用终战与通关后永久沙盒
│   │
│   ├── world_life/                                      # 【人间微观烟火】
│   │   └── 01_daily_life_economy_and_micro_stories.md   # 衣食住行/氧气税/铅盐产业链/18条黑话 + 12篇《沉渊众生相》
│   │
│   └── systems/                                         # 【活宇宙引擎、60小时玩法系统与全局状态机】
│       ├── 01_officers_colonies_and_progression_60h.md  # 16名双向演化军官、殖民地低语经营、24条E-Mod与60h曲线
│       ├── 02_master_state_machine_and_canon_audit.md   # 全73+项全局状态机 YAML 字典与跨分支合并审计报告
│       └── 03_living_sector_simulation_and_anti_fetch_rules.md # 自主演化星区模拟引擎、硬核通讯法则与五大反跑腿宪法
│
└── assets/
    └── concepts/                                        # 早期参考概念图归档
```
