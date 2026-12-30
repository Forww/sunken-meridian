# AGENTS.md — 《沉渊航路（Sunken Meridian）》多 AI 协同开发宪法

> **适用对象**：所有接入本仓库的 AI 编程/策划/美术代理（包括但不限于 Codex、Antigravity、Claude Code、Cursor 等）。  
> **阅读义务**：在对本仓库的任何剧本、数值、Shader、美术清单或 Godot 4 代码作出修改前，**必须先遵守以下真源优先级与工程红线**，严禁私自倒退回早期废弃设定或破坏跨文档一致性。

---

## 一、权威真源优先级（Source of Truth Hierarchy）

当不同历史文档出现微小表述差异时，**严格按以下顺序裁决**：

1. **世界观、21 星系拓扑、纪年（`S.C. 204`）与八大势力领袖**：
   * 唯一最高真源：`docs/00_universe_canon_and_40_60h_pacing.md`
2. **全 40–60 小时剧情变量、73+ Flag 状态机与跨幕逻辑**：
   * 唯一最高真源：`docs/systems/02_master_state_machine_and_canon_audit.md`
   * 活世界演化与反跑腿任务宪法：`docs/systems/03_living_sector_simulation_and_anti_fetch_rules.md`
3. **实时太空舰队战斗系统（核心玩法真源）**：
   * 唯一最高真源：`docs/combat_design_godot.md`（**V2.0 完全原创体系**）
   * **绝对红线**：本项目已**彻底废弃**《远行星号》原版的“软/硬幅能（Flux）、按 V 排散（Vent）、过载罚站、12 方位扇区血条、动能/高爆/能量/破片四弹种”模式。所有战斗代码与新文档必须实现 V2.0 原创体系：
     - `+100 现实稳固 ↔ -100 深渊共鸣` 双极锚定天平 + 反应堆电容（CAP）+ 跌破 `-100`【现实坍缩】；
     - 潜艇级深空战争迷雾 + 主动雷达脉冲（`Q`）+ 静默漂流（`C`）+ 凝视反噬；
     - 物理/场域/认知三元攻防 + **30° 物理倾角跳弹（Angling/Ricochet）** + **四大可视化可拆舱段**（引擎 / 锚定核心 / 传感器 / 主武装库）；
     - **舰队现实锚定链（Anchor Tether）**保链/斩链博弈 + **`0.15x` 共鸣慢动作预测层**（`Space`）。
4. **全游戏美术风格、250 项资产清单与 Godot 4 渲染落地**：
   * 资产制作规范、八大势力色板、分辨率与生图 Prompt 真源：`art_bible/00_art_direction_master_and_qa_rules.md` + `art_bible/07_codex_production_manifest.json`
   * Godot 4 引擎内渲染管线（`CanvasTexture` 2D PBR、动态光照、HDR Bloom、6 核心 Shader、UI Theme）：`docs/art_direction_godot.md`
   * 可运行动态星系战斗背景底座：`godot_battle_backdrop/`

---

## 二、不可违背的四大硬核红线（Hard Redlines）

1. **禁止街机打飞机手感**：
   * 严禁写“无惯性瞬间平移/瞬转 + 无限吐圆点子弹 + 死后直接 `queue_free()`”的玩具战斗代码。所有战舰必须具备质量、转动惯量、跳弹入射角判定与连环殉爆永久残骸。
2. **禁止卡通/漫画/廉价霓虹美术**：
   * 严禁粗黑描边、赛璐璐平涂或粉红软触手克苏鲁套路。全作统一为《EVE Online》《沙丘》《异形》《苍穹浩瀚》《银翼杀手 2049》级冷峻写实硬科幻。
   * 严禁派系视觉串味（三曜必须无缝珍珠白流线+青色相控偏导+自动无人机，禁止铆钉炮塔；铁幕必须野兽派暗灰铅钢无窗堡垒，禁止青色护盾；裂瞳必须干燥苍白骨肋+黑色钢缆肌腱+撕裂旧铅甲）。
3. **2D 精灵朝向与 Godot 引擎适配铁律**：
   * 所有 `assets/sprites/` 俯视舰船/炮塔源图一律保持 **90° 正交垂直朝正上方（12 点钟 / `-Y` 轴）+ 左上 45° 统一冷白光 + 纯黑 `#000000` 背景去背**；
   * 在 Godot 4 的 `BaseShip.tscn` 内部，统一由视觉包装节点 `VisualRoot.rotation = PI / 2` 对齐引擎物理前向 `+X (0 rad)`，**严禁私自改源图朝向规范**。
4. **中文语言与修改同步纪律**：
   * 所有中文企划与游戏内文本默认使用简体中文，技术标识符/路径/API 保留准确英文；
   * 新增任何剧情 Flag、星系或舰船时，必须同步更新 `docs/systems/02_master_state_machine_and_canon_audit.md` 或对应清单 JSON，并在 Commit Message 中清晰标注修改域（例如 `feat(combat): ...`、`docs(act2): ...`、`art(bible): ...`）。

---

## 三、多 AI 分工推荐工作流

* **在 Godot 4 中写代码 / Shader / 场景（如 Codex）**：优先读取 `docs/combat_design_godot.md`、`docs/art_direction_godot.md` 与 `godot_battle_backdrop/README_GODOT_INTEGRATION.md`，在 `godot_game/`（或主 Godot 工程目录）内按模块化组件开发，不要破坏 `docs/` 与 `art_bible/` 的结构。
* **批量出图与资产后处理**：严格解析 `art_bible/07_codex_production_manifest.json`，按 `P0 → P1 → P2` 批次执行，并执行 `art_bible/00` 中的 Flood-Fill 去背与 Lanczos-3 缩放品控。
* **扩写剧情 / 支线 / 数值平衡**：先查 `docs/00_universe_canon_and_40_60h_pacing.md` 与 `docs/systems/03_living_sector_simulation_and_anti_fetch_rules.md`，严禁设计“原地对话传话/三点打卡”类网游跑腿任务。
