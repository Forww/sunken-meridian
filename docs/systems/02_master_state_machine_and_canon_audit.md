# 02｜《沉渊航路》全 40–60 小时全局状态机总表（Master Save Schema）与跨文档一致性审计报告

> **用途**：供程序团队作为游戏全局存档（Save State）与剧情触发器（Quest/Dialogue Condition Evaluator）的唯一权威数据字典；同时记录本次全宇宙企划套件的跨模块一致性校准结果。

---

## 一、全周期全局状态机统一架构（YAML Master Schema）

```yaml
# ============================================================
# 《沉渊航路（Sunken Meridian）》40-60h 全周期存档状态机总表
# ============================================================

meta:
  schema_version: "1.0.0"
  start_year: "S.C. 204"             # 大缄默纪年204年，时间闭环指向 S.C. 207
  loop_iteration: 7                  # 第七次时间闭环

player_profile:
  callsign: string                   # 玩家自定义呼号（M0-2/M1-1/M3-4镜像动态替换）
  background: enum                   # "BG_CARTOGRAPHER" | "BG_GUNNER" | "BG_SMUGGLER"
  credits: int                       # 星币（初始负债 45,000 Cr，M0-3清零）
  stress_current: int                # 0..20
  stress_min: int                    # 默认2，最高10
  traits: list                       # 如 ["FIRST_LISTENER_OF_DIRGE"]

# ------------------------------------------------------------
# 1. 派系声望矩阵 (-100 ~ +100)
# ------------------------------------------------------------
faction_reputation:
  REP_IRON: int                      # 铁幕统合局
  REP_TRIHELIX: int                  # 三曜财团
  REP_WICK: int                      # 守灯修会
  REP_SPLIT_PUPIL: int               # 裂瞳教派（默认 -50）
  REP_SYNDICATE: int                 # 自由航商行会
  REP_ECHO: int                      # 回声研究院

# ------------------------------------------------------------
# 2. 序章与第一幕剧情状态（16项）
# ------------------------------------------------------------
prologue_and_act1_flags:
  FLAG_M0_DIRECT_LINK: bool          # M0-2 直连NULL-00黑匣子（解锁共鸣者全线选项）
  FLAG_M0_SEALED_BOX: bool           # M0-2 铅箱谨慎封存
  FLAG_M0_DESTROYED_WRECK: bool      # M0-2 炮毁残骸（触发宿命水痕与院长特殊台词）
  FLAG_LINUS_SANE: bool              # M1-1 莱纳斯保住理智（与TRAUMA互斥）
  FLAG_LINUS_TRAUMA: bool            # M1-1 莱纳斯创伤退居二线
  FLAG_M1_2_APPROACH: enum           # "STEALTH" | "DIPLOMACY_HARLOWE" | "AMBUSH_CONVOY"
  FLAG_EVELYN_PROMISE: bool          # M1-2 承诺查明伊芙琳兄长托马斯下落（M2-5回收）
  FLAG_M1_3_OUTCOME: enum            # "WICK_PURGED" | "CORP_SOLD" | "CONTAINED_LOCALLY"
  FLAG_MARCO_RECRUITED: bool         # M1-3 老矿工马尔科获救入队
  FLAG_KLEIN_ESCAPED: bool           # M1-4 克莱恩逃脱（M2-3触发复仇战）
  FLAG_KLEIN_KILLED: bool            # M1-4 克莱恩击毙（M2-3转裂瞳混战）
  FLAG_SOPHIA_RESCUED: bool          # 第一幕通关标志
  FLAG_S1_1_COFFIN_OPENED: bool      # S1-1 切开铁幕“灰棺七号”
  FLAG_S1_2_BELL_DESTROYED: bool     # S1-2 熔毁失声铜钟（解锁重铅舰桥）
  FLAG_S1_3_SALT_CONTAMINATED: bool  # S1-3 紫金变异铅盐流入黑市（加速M2/S2-6异变）
  FLAG_GREY_ANCHOR_HEART: bool       # S1-4 老副官格雷觉醒【铁锚之心】

# ------------------------------------------------------------
# 3. 第二幕《禁忌打捞》剧情与地牢状态（33项）
# ------------------------------------------------------------
act2_flags:
  FLAG_M2_1_ROUTE: enum              # "ELENA_PACT" | "BLACKMARKET_HEIST"
  FLAG_M2_1_PERFECT_HEIST: bool      # M2-1 黑市潜入无损同步密钥
  FLAG_M2_ELENA_CRACKED: bool        # M2-1 共鸣者识破埃琳娜左眼偏移（解锁S2-5与M4-1对冲密匙）
  FLAG_M2_SOPHIA_WARY: bool          # M2-1 与埃琳娜签约致索菲亚戒备
  FLAG_M2_SOPHIA_TRUST: bool         # M2-1 黑市路线获索菲亚深度信任
  FLAG_M2_COLONY_FOUNDED: bool       # M2-2 建立玩家首座中环殖民地
  FLAG_M2_FIRST_COLONY_SITE: enum    # "FOUNDRY_IX" | "STILLWATER" | "SALT_CAIRN"
  FLAG_M2_COLONY_AI: enum            # "CLEAN_HUMAN" | "RESONANCE_CORE"
  FLAG_M2_3_MINERS_SAVED: bool       # M2-3 抢救“标本十四号”180名幸存矿工
  FLAG_M2_3_MINERS_MERCY: bool       # M2-3 慈悲熄火与修会收容
  FLAG_M2_3_MINERS_HARVESTED: bool   # M2-3 冷血抽取群体共鸣数据
  FLAG_KLEIN_FINALLY_DEAD: bool      # M2-3 彻底击毙复仇克莱恩
  FLAG_M2_3_RESTRAINT_COIL: bool     # M2-3 夺得拘束线圈（削弱M2-6巴别号折隙CD）
  FLAG_M2_THOMAS_FOUND: bool         # M2-5 黑站3号区找到托马斯军籍牌与遗书（回收伊芙琳承诺）
  FLAG_M2_ELENA_SECRET_FOUND: bool   # M2-5 黑站4号区发现埃琳娜失眠日记
  FLAG_M2_5_BABEL_SABOTAGED: bool    # M2-5 提前烧毁巴别号辅电容
  FLAG_M2_5_VAULT_PURGED: bool       # M2-5 黑曜石母矿抛入黑洞
  FLAG_M2_ARCHIVE_OBTAINED: bool     # M2-5 获原初底档 ARCHIVE_OMEGA_BLACK_LEAD
  FLAG_M2_BABEL_OUTCOME: enum        # "CLAIMED_FLAGSHIP" | "DESTROYED_FOR_PURE_TECH" | "SHARED_WITH_ELENA"
  FLAG_TABOO_TECH_UNLOCKED: bool     # M2-6 解锁禁忌科技与E-Mod主动嫁接
  FLAG_TRIHELIX_EMPOWERED_ACT3: bool # M2-6 数据移交增强第三幕财团战力
  FLAG_M2_TWIST1_REVEALED: bool      # M2-7 反转一揭晓（外部断路器）
  FLAG_M2_7_STANCE: enum             # "OPPOSED_MOREAU" | "ALIGNED_MOREAU" | "INDEPENDENT_PRAGMATIST"
  FLAG_S2_1_ARK_OUTCOME: enum        # "COLONY_MIGRATION" | "POWER_TRIAGE" | "MERCY_SLEEP" | "FACTION_HANDOVER_IRON" | "FACTION_HANDOVER_CORP"
  FLAG_S2_2_FROST_OUTCOME: enum      # "ANSWERED_PRIME" | "SEALED" | "SOLD_TO_ECHO"
  FLAG_S2_3_BELL13_OUTCOME: enum     # "RETURNED_TO_WICK" | "KEPT_FOR_SHIP" | "GIVEN_TO_ECHO"
  FLAG_ACT3_KEY1_CLUE_FOUND: bool    # S2-3 拓印第一把原初锚定密钥线索
  FLAG_S2_4_SOPHIA_RESOLVED: enum    # "CLEAN_PURGE" | "MOTHERCOPY_KEPT" | "PERFECT_SEPARATION"（决定M3-3C索菲亚无伤驯服巴别号）
  FLAG_S2_5_ELENA_HUMANITY: bool     # S2-5 唤醒人类埃琳娜（解锁M4-1对冲密匙与素土退隐尾声）
  FLAG_S2_5_ELENA_ASCENSION: bool    # S2-5 推动埃琳娜拥抱视界共鸣
  FLAG_S2_5_ELENA_COLD: bool         # S2-5 勒索致埃琳娜彻底冷血
  FLAG_S2_6_COLONY_CRISIS: enum      # "PURGED_SPIRE" | "EMBRACED_SPIRE" | "DISGUISED_BALANCE"

# ------------------------------------------------------------
# 4. 第三幕《盲眼苏醒》与第四幕《星门抉择》状态（24项）
# ------------------------------------------------------------
act3_and_act4_flags:
  FLAG_M3_CRISIS_ACTIVE: bool        # 全星区大危机沙盒状态开关
  FLAG_M3_1_MOREAU_STATUS: enum      # "SACRIFICED_HEROIC" | "SAVED_CRITICAL" | "ABANDONED_FOR_DATA"
  FLAG_M3_1_BREACH_SPECTRUM: bool    # 是否抢夺零号盲环瞬态裂口全频谱
  FLAG_M3_2_ASH4_REVOLT_CLEARED: bool
  FLAG_M3_2_SUMMIT: enum             # "FRAGILE_ALLIANCE" | "IRON_WICK_PACT" | "CORP_SYNDICATE_PACT" | "FORCE_SUBJUGATION" | "LONE_BANNER"
  FLAG_M3_WAR_ASSET_SCORE: int       # 0..100+ 联军综合战备值
  FLAG_M3_KEY_CHIME: bool            # 密钥一【钟鸣之锚 / 律钟之钥】
  FLAG_M3_3A_CAPTIVES: enum          # "RESCUED" | "MERCY_PURGED"
  FLAG_M3_KEY_IRON: bool             # 密钥二【铁血之锚 / 熄火之钥】
  FLAG_M3_3B_IRON_STANCE: enum       # "TRUST_GRANTED" | "BLOOD_SEIZED"
  FLAG_M3_KEY_TIDE: bool             # 密钥三【潮汐之锚 / 静潮之钥】
  FLAG_M3_3C_SOPHIA_STATE: enum      # "ASCENDED_UNSCATHED" | "SCARRED_BY_TIDE"
  FLAG_M3_4_MIRROR_DEFEATED: bool    # 白骨镜海镜像舰队击败状态
  FLAG_M3_4_BREAK_METHOD: enum       # "TACTICAL" | "ANCHOR_PULSE" | "PARADOX_CALL"
  FLAG_M3_5_TRUTH_REVEALED: bool     # 盲目观测站双重反转揭晓
  FLAG_M3_6_CHOSEN_PATH: enum        # "A" | "B" | "C" | "D"
  FLAG_M4_1_FAREWELLS_COMPLETED: list
  FLAG_M4_1_ELENA_HEDGE_KEY: bool    # 埃琳娜非飞升线赠予反三曜护盾破解密匙
  FLAG_M4_2_PATH_C_PARTNER: enum     # "ELENA_VANCE" | "CASSIUS_VEYL"
  FLAG_M4_2_CORRIDOR_ARKS_JOINED: bool
  FLAG_M4_2_MERC_ARMY_HIRED: int     # 0..3
  FLAG_M4_2_BABEL_SACRIFICED: bool   # 路线A投入巴别号焊死奇点
  FLAG_M4_ENDING: enum               # "A_ETERNAL_JAILER" | "B_PROMETHEUS" | "C_PALE_ASCENSION" | "D_BLIND_TRADE"
  FLAG_M4_POSTGAME_ACTIVE: bool      # 通关后永久沙盒状态开关

# ------------------------------------------------------------
# 5. 深层玩法与微故事记忆联动模块（详参 systems/01）
# ------------------------------------------------------------
deep_systems:
  officers: "OFF_01_GREY .. OFF_16_NOAH (recruited / alive / assignment / tolerance 0..100 / BASE|TRAUMA|EPIPHANY)"
  colonies: "global_crisis_meter 0..600 + per-colony whisper_index 0..100 + FLAG_CRISIS_*_SOLVED"
  emods_and_tech: "24 E-Mods unlocked table + 3 tech tree tiers"
  micro_story_memories:
    FLAG_MET_BLIND_POSTCARD_VENDOR: bool   # 断桥港瞎眼蓝天明信片小贩记忆（结局A/B终章彩蛋）
    FLAG_READ_ARK_BIRTHDAY_LOG: bool       # 回廊方舟百年“已读”祝寿终端记忆
```

---

## 二、全项目跨文档交叉一致性审计报告（Audit Sign-Off）

本次审计覆盖项目 `docs/` 目录下全部核心企划文档（共 27 份核心叙事/设定/系统文档，不含外部 Godot 技术原型文件），重点核验并修复了以下跨模块对齐项：

| 审计维度 | 核验内容 | 审计发现与统一校准结果 | 状态 |
| :--- | :--- | :--- | :---: |
| **1. 地理拓扑与三密钥闭环** | 21 星系编号/英文名/环带分布、三把原初锚定密钥名称及获取路径 | 已将 `galaxy/03` 中三把密钥与第三幕正片 `act3_4/01` 统一为双轨互认称呼（**钟鸣之锚/律钟之钥**、**铁血之锚/熄火之钥**、**潮汐之锚/静潮之钥**），明确第一密钥位于红瞳星系·无睑圣座，检疫之壁·零号焊点密室为第二密钥越权密盒前置门户。 | **PASS** |
| **2. 四大终局统一性** | 宪法、主线大纲、外环地理文档与第四幕终局全案的一致性 | 已修正 `galaxy/03` 末尾对第四结局的早期偏差概括，全项目 100% 统一为四大正统结局：**A.永恒守墓人 / B.破壁普罗米修斯 / C.视界共鸣（苍白飞升） / D.盲目商路**。 | **PASS** |
| **3. 跨幕 Flag 零断链对接** | 序章→第一幕→第二幕→第三幕→第四幕全部 73 项核心 Flag 命名 | 已将 `act3_4` 中引用的 `FLAG_SOPHIA_SISTER_FREED` 与 `FLAG_ELENA_INSIGHT` 精确统一为第二幕实际定义的 `FLAG_S2_4_SOPHIA_RESOLVED` 与 `FLAG_M2_ELENA_CRACKED && FLAG_S2_5_ELENA_HUMANITY`；全部状态机已合拢入本文档。 | **PASS** |
| **4. 人物与任务编号同步** | 8 大势力最高领袖、16 名军官、任务编号扩展一致性 | 已将 `factions/04_echo_institute.md` 中旧简版编号 `M2-4` 统一升级为完整版 `M2-7`；已将 `act3_4/02` 中一处拼写 `CASSIUS_VALE` 修正为宪法标准 `CASSIUS_VEYL`；并在 `M3-1` 文本中精准联动激进派首席 **赫克托·瓦伦丁** 与内鬼 **格雷戈里·索恩**。 | **PASS** |
| **5. 物理、经济与数值锚点** | `S.C. 204` 纪年、`03:17:00` 异常时刻、舰船 DP 与压力数值 | 全项目纪年（`S.C. 0`→`S.C. 204`→`S.C. 207`）、核心舰船基准数值（殉道艇 DP 4 / 哨兵 DP 5 / 警钟 DP 9 / 铁壁 DP 10 / 苍白回波 DP 7）、“镇静铅盐 = 宇宙时空现实结痂层”宇宙学逻辑及 3A 写实视觉规范高度自洽。 | **PASS** |
| **6. 跨分支战斗与工程合并** | 主会话剧情/`art_bible/` × 战斗分支 V2.0 原创体系与 Godot 4 工程 | 已彻底清理全库旧版“幅能/排散/12扇区”遗留口径，统一升级至 `docs/combat_design_godot.md` V2.0 原创战斗体系（双极锚定天平、30° 跳弹、四大可视化舱段、锚定链与战争迷雾）；`docs/art_direction_godot.md` 已 100% 对齐 `art_bible/` 250 项资产朝向（正上 `-Y` + Godot `VisualRoot +90°`）、分辨率与路径标准；`godot_battle_backdrop/` 星系代码已同步 21 星系宪法。 | **PASS** |
