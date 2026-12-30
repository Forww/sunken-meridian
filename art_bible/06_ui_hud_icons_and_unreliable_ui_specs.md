# 06｜《沉渊航路（Sunken Meridian）》UI/HUD 工业界面、全量写实图标集与“UI 欺骗”技术实现手册

> **文档角色**：全项目 UI/UX 美术总监规范、66 枚核心写实图标 Codex 批量生成提示词库、以及三阶“UI 欺骗（Unreliable UI）”与结局 C 主题蜕变的 Godot 4 / 前端程序落地规格书。  
> **基准对齐**：严格遵守 [00_art_direction_master_and_qa_rules.md](./00_art_direction_master_and_qa_rules.md)、[06_mechanics_balance_and_data.md](../docs/act1/06_mechanics_balance_and_data.md)、[01_officers_colonies_and_progression_60h.md](../docs/systems/01_officers_colonies_and_progression_60h.md) 与 [02_act4_meridian_choice_and_endings.md](../docs/act3_4/02_act4_meridian_choice_and_endings.md) 的全部世界观、ID 命名与视觉红线。

---

## 第一部分：全套 UI/HUD 视觉系统规范（冷战重工业终端 × 复古天文黄铜仪器 × 潜艇声呐仪表）

### 1.1 美学核心定位与视觉禁区
《沉渊航路》有超过 50% 的游玩时间停留在**战术 HUD、战略星图、港口贸易与长篇文本事件界面**中。界面本身就是玩家驾驶室里的物理仪表盘——它必须带有**冷战核潜艇指挥舱的厚重工业钢感**、**19 世纪天文台黄铜星盘的克制精密感**，以及**深空声呐示波器的幽闭微光**。

* **三大触感锚点**：
  1. **冷战重工业终端**：拉丝暗钢倒角面板、微弱凹陷铆钉孔、极细 `1px` 蚀刻刻度线、机械开关/指示灯微辉光；
  2. **复古天文黄铜仪器**：星图航道刻度、理性锚定气泡外环与守灯/研究院模块采用氧化暗黄铜精密刻度尺；
  3. **潜艇声呐仪表**：战斗雷达与超空间扫描仪呈现低亮度冷青/暗琥珀余辉（Phosphor Afterglow），目标接触点带微弱距离环与方位角读数。
* **UI 绝对红线（Hard Redlines）**：
  * **严禁扁平卡通风与移动端手游质感**：禁止大圆角糖果按钮、高饱和彩色描边、塑料光晕、Q 版简笔画图标；
  * **严禁高饱和赛博朋克霓虹**：除三曜青色护盾指示与深渊紫金异化点缀外，界面整体保持低饱和、高对比、冷峻克制；
  * **严禁可读性灾难**：正文叙事区底板不透明度必须锁定在 `90% ~ 96%`，保证连续阅读数万字剧情绝不眼疲劳。

---

### 1.2 全局色彩 Token 规范表（Design Tokens — 直接写入 `Theme` 与全局配色常量）

| Token 名称 | Hex 色值 | Alpha / HDR | 工业语义与适用场景 |
| :--- | :---: | :---: | :--- |
| `bg_void_steel` | `#0B0D10` | `0.95` | **背景深钢**：主模态底板、全屏终端底色、图标外框背景 |
| `surface_dark_iron` | `#15191F` | `0.92` | **面板暗铁**：次级卡片、物品槽位、按钮默认底面、表格行底 |
| `surface_elevated` | `#1E242C` | `0.95` | **悬浮抬升钢面**：按钮 Hover、选中行、悬浮 Tooltip 底板 |
| `border_oxidized_steel` | `#3A424D` | `1.00` | **边框拉丝钢**：主 `1px` 结构分割线、九宫格金属外框主色 |
| `border_aged_brass` | `#8F7546` | `0.85` | **边框氧化黄铜**：星图天文刻线、锚定气泡环、历史档案与修会装饰角标 |
| `text_cold_white` | `#DCE3EC` | `1.00` | **正常数据冷白**：正文叙事、常规舰船数据、正常状态数值 |
| `text_muted_slate` | `#7E8B99` | `1.00` | **次要标注灰蓝**：时间戳、货舱吨位、坐标小字、禁用文字 |
| `accent_sonar_amber` | `#E3A23C` | `1.00` | **仪器琥珀金**：关键工业仪表、护甲条、铅盐储量、活跃刻度指针 |
| `accent_telemetry_cyan` | `#5CE6FF` | `1.00` | **遥测电青**：相控偏导场、反应堆电容读数、主动雷达脉冲、三曜/研究院科技焦点 |
| `status_warning_crimson` | `#D63232` | `1.00` (HDR `1.4`) | **警告猩红**：船体危急、舱段损毁、现实坍缩临界、铁幕通缉与危机警报 |
| `status_dread_amber_red` | `#E06A2B` | `1.00` | **贯通与过热橙红**：垂直贯通预警（`>60°`）、炮管过热、凝视反噬警报 |
| `eldritch_abyss_violet` | `#7B42BC` | `1.00` (HDR `1.6`) | **异化深渊紫**：`STRESS` 压力条、二/三阶 E-Mod 词条、UI 欺骗微光 |
| `eldritch_pale_gold` | `#DEC274` | `1.00` (HDR `1.5`) | **病态星环淡金**：共鸣者专属选项、紫金星环眨眼遮罩、结局 C 几何框主色 |
| `terminal_typewriter_bg` | `#080B09` | `0.98` | **打字机纸带终端底色**：索菲亚纯文本反欺骗应急终端底板 |
| `terminal_typewriter_ink` | `#9CE3B2` | `1.00` | **打字机荧光磷绿字**：`M3-3C` 破除 UI 欺骗的真实纯文本读数 |

---

### 1.3 字体排版体系（Typography System — 完整支持简体中文）

| 排版层级 | 推荐字体（开源/可商用） | 基准字号 (1080p) | 行高 / 字距 | 使用范围 |
| :--- | :--- | :---: | :---: | :--- |
| **史诗标题 / 幕次标题** | `Noto Serif SC SemiBold`（思源宋体） | `28px ~ 36px` | 行高 `1.3` / 字距 `+6px` | 章节幕名（如 `第 一 幕 · 灯 塔 之 下`）、星系大标题、终局文学独白 |
| **叙事正文 / 对话流** | `Noto Sans SC Regular`（思源黑体） | `17px ~ 18px` | 行高 `1.65` / 字距 `+0.5px` | 长篇文本事件、军官对话、百科词条（长读极度舒适） |
| **旧文献 / 航海日志残页** | `LXGW WenKai`（霞鹜文楷）或 `Noto Serif SC Regular` | `16px ~ 17px` | 行高 `1.7` / 字距 `+1px` | 纸质日志、方舟遗言、素土/微人物书信、打字机历史卷带 |
| **仪表盘数字 / 坐标 / 时钟** | `JetBrains Mono Medium` / `IBM Plex Mono` | `13px ~ 16px` | 等宽 Tabular Figures | 船体/电容/双极锚定读数（`+100 ↔ -100`）、`STRESS 14/20`、星历 `S.C. 204`、原子钟 `03:17:00`、物价与坐标 |
| **微缩工业铭牌标签** | `JetBrains Mono Bold` + `Noto Sans SC Medium` | `11px ~ 12px` | 全大写英文 + 字距 `+1.5px` | 面板角标（`ANCHOR // SYS-04`、`DECK-B`、`[意志检定]`、`AUTO`） |

---

### 1.4 九宫格金属面板框架（9-Slice Frames）纹理生成提示词库

所有九宫格贴图导出为 `512x512` 透明 PNG，中间预留安全拉伸区（`patch_margin = 36px`），在 Godot 中通过 `NinePatchRect` 或 `StyleBoxTexture` 无损拉伸，保证 1080p~4K 边缘锐利。

> **九宫格通用 Negative Prompt**：
> ```text
> text, letters, numbers, watermark, cartoon, flat vector, glowing neon cyberpunk, rounded candy buttons, blurry, low resolution, cluttered center, busy background
> ```

1. **主工业深钢九宫格框架（`ui_frame_industrial_main`）**
   * **用途**：星港菜单、舰队装配、文本事件主窗体。
   * **Prompt**：
   ```text
   Game UI 9-slice frame asset, ultra-clean photorealistic cold-war heavy industrial dark brushed gunmetal steel panel border (#0B0D10 interior fill, #15191F inner bevel, #3A424D metallic rim). Sharp 45-degree chamfered corners reinforced with tiny recessed hex-bolts and hairline oxidized brass registration ticks (#8F7546), micro-scratched anodized steel texture, subtle top-left 45-degree studio specular highlight, completely clean flat dark empty interior ready for UI text, 1px razor-sharp technical framing, top-down orthographic UI texture, isolated on pure pitch-black background, 8k --ar 1:1
   ```
2. **通讯肖像专用双层仪表框（`ui_frame_portrait_bezel`）**
   * **用途**：对话栏左侧 `512x512` 角色写实肖像外框，内置微弱 CRT 玻璃内倒角。
   * **Prompt**：
   ```text
   Game UI square portrait bezel frame, photorealistic submarine sonar and spacecraft intercom monitor housing made of heavy matte dark iron (#15191F) and brushed oxidized steel (#3A424D), subtle recessed leaded-glass inner chamfer, tiny dormant amber status LED indicator notch at top-right corner, hairline engraved brass alignment crosshairs at midpoints, completely empty pure black square center opening, orthographic front view, Alien (1979) and Blade Runner 2049 hardware aesthetic, isolated on pure black background, 8k --ar 1:1
   ```
3. **警报 / 铁幕审讯 / 危机通告九宫格框（`ui_frame_alert_crimson`）**
   * **用途**：恐慌检定弹窗、铁幕稽查警告、殖民地危机警报。
   * **Prompt**：
   ```text
   Game UI 9-slice alert frame, photorealistic brutalist heavy armored steel military warning panel, dark gunmetal body (#0B0D10) with worn recessed industrial crimson-red metallic corner brackets (#D63232) and subtle weathered diagonal hazard notches only on the extreme outer corners, heavy bolted iron rim, subtle crimson inner edge rim-glow, completely empty dark clean center for text readability, orthographic flat front UI texture, isolated on pure black background, 8k --ar 1:1
   ```
4. **机械打字机纸带应急终端框（`ui_frame_typewriter_tape`）**
   * **用途**：索菲亚专属反 UI 欺骗纯文本终端（`M3-3C` 苍白潮汐解谜核心界面）。
   * **Prompt**：
   ```text
   Game UI 9-slice vintage mechanical teleprinter and analog oscilloscope terminal frame, dark matte cast-iron bezel (#0D110E) with oxidized steel sprocket paper-feed notches along the left and right edges, faint phosphor-green recessed glass inner rim (#9CE3B2), weathered cold-war scientific instrument craftsmanship, clean empty dark center, orthographic front UI asset, isolated on pure black background, 8k --ar 1:1
   ```
5. **结局 C 永久紫金星环几何九宫格框（`ui_frame_ascended_c`）**
   * **用途**：第四幕路线 C【视界共鸣 / 苍白飞升】触发后的永久全局 UI 框（由工业钢水银融化蜕变而成）。
   * **Prompt**：
   ```text
   Game UI 9-slice frame asset, transcendent monumental cosmic-horror luxury geometric border, seamless polished matte obsidian-black stone panel (#09070E) inlaid with ultra-fine hairline pale antique gold (#DEC274) and faint abyssal violet (#7B42BC) astronomical concentric ring arcs at all four corners, impossibly precise non-Euclidean hairline filigree, cold austere sacred geometry like Arrival and Dune, NO tacky fantasy swirls, completely empty clean dark center, orthographic front UI asset, isolated on pure black background, 8k --ar 1:1
   ```

---

### 1.5 战斗 HUD 与战略星图 HUD 布局及纹理生成提示词

#### A. 实时战术战斗 HUD 布局蓝图（V2.0 原创战斗体系，16:9 宽屏极简四角落布局，绝不遮挡中心 72% 战场！）
```text
+---------------------------------------------------------------------------------------------------+
| [左上: 锚定链网络与目标舱段]                                         [右上: 战争迷雾声呐雷达圈]     |
|  FLAGSHIP: 寻星号   TETHER: 2链 (+36%抗失锚)   STRESS: 12/20        , - ~ ~ ~ - ,                  |
|  [SPACE] 0.15x 共鸣慢动作战术叠加层                                , '   +   .   ' ,  热斑: 4      |
|  目标: 折光级 [引擎82% | 锚核45% | 传感100% | 机库60%]            ,  *   /   ▲     ,  SCAN: 静默   |
|                                                                    ,     ●       ,                |
|                                                                     ' - , _ , - '                 |
|                                                                   [外环: 氧化黄铜方位与迷雾边界]  |
|                                                                                                   |
|                                   [ 中央 72% 纯净战场视野 ]                                        |
|                                                                                                   |
| [左下: 旗舰姿态、4舱段与双极锚定仪]                                  [右下: 三元武装与主动战术]    |
|  +----------------------------------+                              +----------------------------+ |
|  |  (4大舱段状态 + 30°跳弹倾角盘)    |  HULL   [██████████░░] 84%   | [1] 物理穿甲炮 READY  MAN  | |
|  |       [传感]    绿弧=<30°跳弹    |  CAP    [████████░░░░] 68%   | [2] 场域谐振束 CD 1.4s     | |
|  |   [武装]▲[武装] 橙弧=>60°贯通    |  ANCHOR [◄紫 -38 | +00 白►]  | [3] 点防拦截网 ACTIVE AUTO | |
|  |   [锚核] [引擎] 红框=舱段损毁    |   (双极天平: +100现实↔-100深渊)| [Q] 主动雷达脉冲  READY    | |
|  +----------------------------------+  [R] 压低锚定  [C] 静默漂流   | [L] 铅盐锚弹     03/04     | |
|  SPEED: 112 u/s [SILENT: OFF]       |  DREAD  [███░░░░░░░░░] 28/100| [撤退: ESC] (高压力易篡改) |
+---------------------------------------------------------------------------------------------------+
```

#### B. 战略星图 HUD 布局蓝图（21 星系三大同心圆 + 苍白漂流层超空间导航）
```text
+===================================================================================================+
| [顶栏 42px 工业状态带] S.C. 204.07.14 | 03:17:00 [原子钟] | CR: 148,500 | 铅盐: 82t | 燃料: 210t |
|                       | 补给: 145t | 船员: 312/340 | STRESS: [14/20 ███████░░░ 幻视期] [!]        |
+===================================================================================================+
| [左侧折叠情报抽屉 280px]             |                                                            |
|  ▸ 当前星系: 灰烬星系 (内环)          |            [ 中央可缩放战略星图 / 超空间雾海 ]              |
|  ▸ 认知信标覆盖: 78% (+0.4/天)       |     • 内环 7 星系：冷白/琥珀稳定轨道圆环                   |
|  ▸ 理性锚定气泡半径: 1.4 AU          |     • 中环 8 星系：氧化黄铜断续虚线航道 + 殖民地低语环标    |
|  ▸ 殖民地警报: 霜渊 [W_INDEX: 42]    |     • 外环 6 星系：无刻线紫黑迷雾 + 坐标缓漂畸变            |
|  ▸ 活跃任务: [M1-3 白塔之梦]         |                                                            |
|                                      |                                                            |
+--------------------------------------+------------------------------------------------------------+
| [底栏快捷模块条 48px] [1 星图] [2 舰队与装配] [3 军官(8)] [4 殖民地(2)] [5 货舱] [6 航海日志] [7 科技] |
+===================================================================================================+
```

#### C. 核心 HUD 纹理与仪表素材生成提示词（4 组核心纹理资产）
1. **潜艇声呐战术雷达盘底图（`ui_hud_sonar_radar_dial`）**
   ```text
   Game UI circular submarine sonar radar dial texture, photorealistic dark cold-war naval oscilloscope instrumentation, recessed deep dark steel disc (#0B0D10) enclosed by an oxidized brass-and-gunmetal graduated 360-degree azimuth bezel (#3A424D and #8F7546), ultra-fine concentric range rings and crosshairs in faint cold teal-white (#5CE6FF at 25% opacity), subtle brushed glass reflection and micro-scratches, NO radar blips or ships inside, strict orthographic front view, isolated on pure black background, 8k --ar 1:1
   ```
2. **双极锚定天平 / 电容 / 压力金属凹槽进度条外壳（`ui_hud_flux_gauge_housing`｜保留原资源 ID 兼容，兼作双极 `+100↔-100` 锚定仪与电容/船体槽位）**
   ```text
   Game UI horizontal industrial meter gauge housing, photorealistic heavy machined dark steel bar casing (#15191F) with recessed glass channel, hairline white and amber graduation tick marks along top edge, prominent center-zero brass calibration notch for bipolar reality-anchor balance (-100 to +100) plus subtle oxidized brass end-caps with micro-screws, segmented divider notches at 25/50/75/100 percent, clean transparent/pitch-black interior bar channel ready for shader fill, cold-war spacecraft cockpit instrument aesthetic, orthographic front view, isolated on pure black background, 8k --ar 4:1
   ```
3. **四大舱段与 30° 跳弹倾角雷达仪表底盘（`ui_hud_armor_ring_chassis`｜保留原资源 ID 兼容，V2.0 升级为跳弹角标尺与 4 舱段插槽）**
   ```text
   Game UI circular spacecraft tactical subsystem and armor-angling protractor dial base, precision technical etched brass-and-steel circular instrument dial featuring crisp 30-degree ricochet angle tick arcs around a dark central ship silhouette socket with four recessed quadrant indicator notches (engines, anchor core, sensor bridge, main ordnance), razor-sharp hairline mechanical ticks, recessed matte gunmetal housing (#0B0D10), ultra-clean orthographic technical readout style of Alien and EVE Online, isolated on pure black background, 8k --ar 1:1
   ```
4. **战略星图复古天文黄铜罗盘星盘覆层（`ui_hud_starmap_astrolabe_ring`）**
   ```text
   Game UI ornamental astronomical astrolabe ring overlay for a dark sci-fi star map, ultra-thin precision machined oxidized antique brass concentric calibration rings (#8F7546) with fine degree markings, vernier caliper ticks, and subtle cold-steel cardinal vernier pointers, vast empty pitch-black center, photorealistic etched metal macro detail, high-contrast clean lines for additive/alpha blending over deep space, orthographic front view, isolated on pure black background, 8k --ar 1:1
   ```

---

## 第二部分：全游戏 `128x128` 写实质感图标集提示词库（共 66 枚核心图标）

### 2.1 全套图标统一生产规范（Codex 批量出图总后缀与底板标准）
为确保 66 枚图标在货舱列表、装配槽、港口行情与角色面板中呈现 **3A 级完全统一的工业博物馆藏品感**，所有图标均按以下规则生成与后处理：
* **源图分辨率**：`512x512`（三把原初锚定密钥为 `1024x1024`），经 Lanczos 锐化缩采样导出 `128x128` PNG（密钥额外保留 `256x256` 高清展示版）。
* **统一底板与构图**：极简深黑拉丝钢微倒角方形圆角底板（背景 `#0C0F14`，四周留白 `12%`，极细 `1px` 凹陷暗钢内框，角部 `4px` 微倒角）；主体物件居中占据约 `72%` 画面，带有**统一左上 45° 冷白色硬质棚拍主光 + 右下极微弱冷蓝环境补光**。
* **质感铁律**：**实物微距摄影（Macro Product Photography）或冷硬金属精密压铸浮雕（Precision Die-Cast Metallic Bas-Relief）**，可清晰看见金属拉丝、氧化铜绿、玻璃折射、矿盐结晶或干燥骨纹——**零扁平图标、零卡通描边、零塑料渐变！**
* **Codex 统一追加后缀（Master Icon Suffix）**：
  ```text
  centered icon composition on a minimal matte dark brushed gunmetal square chamfered plaque (#0C0F14) with hairline recessed steel border, 12% clean outer margin, photorealistic macro studio photography and precision die-cast industrial metal relief, unified top-left 45-degree crisp cold white studio key light and subtle cool blue rim reflection, authentic micro-scratches and material realism, EVE Online and Dead Space UI icon quality, 8k --ar 1:1
  ```
* **Codex 统一负向提示词（Master Icon Negative Prompt）**：
  ```text
  flat vector, minimalist app icon, cartoon, anime, comic outline, thick black lines, plastic 3D toy, mobile game glossy gem, cluttered background, text, letters, numbers, watermark, blurry, off-center, cropped edges
  ```

---

### 2.2 八大势力官方徽章 Logo（8 个｜输出目录 `assets/ui/emblems/`）

> **材质策略**：全部采用**重工业厚金属压铸徽章/军衔章实拍微距质感**，呈现对应派系专属合金与涂装工艺，绝非扁平矢量色块。

| 序号 | Asset ID | 势力名称 | 造型核心隐喻 | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :--- | :--- |
| 01 | `ui_emblem_iron_directorate` | **铁幕统合局** | 封闭八角盲视装甲盾 + 垂直重型实弹刺刀柱 + 褪色暗红帝国双条 | `Heavy brutalist die-cast gunmetal-grey iron military insignia badge (#3A3F44), thick octagonal windowless armored shield bisected by a stark vertical industrial fortress tower and flanked by weathered faded dark crimson-red enamel bars (#7A2828), heavy stamped rivets and battle-scratched matte steel surface, authoritarian totalitarian emblem, [Master Icon Suffix]` |
| 02 | `ui_emblem_tri_helix` | **三曜财团** | 三道无缝互锁珍珠白/镜黑莫比乌斯螺旋棱镜 + 极细电青微光芯 | `Ultra-sleek luxury corporate emblem crafted from seamless matte pearl-white ceramic (#E4E8EC) and mirror-polished dark titanium (#20242A), three razor-sharp interlocking triple-helix geometric blades converging around a recessed cold electric-cyan glowing prism core (#5CE6FF), sterile precision aerospace machining, [Master Icon Suffix]` |
| 03 | `ui_emblem_order_of_the_wick` | **守灯修会** | 厚重实心氧化黄铜垂钟 + 钟内微弱暖琥珀灯焰 + 重铅圆盾外框 | `Weathered monastic industrial metal medallion, solid tarnished oxidized brass sanctuary bell (#9C7B42) forged inside a heavy riveted raw lead circular shield (#55585C), a small austere vertical candle-wick flame inlaid in warm glowing amber enamel (#E89F38) at the bell's heart, hammered rough artisanal metal texture, [Master Icon Suffix]` |
| 04 | `ui_emblem_gilded_syndicate` | **自由航商行会** | 工业赭铜与磨损暗金铸造的机械天平 + 七颗微铆星徽 | `Worn industrial merchant guild crest cast in tarnished bronze-ochre (#7C5A3C) and scratched antique matte gold (#B58D3D), a heavy utilitarian mechanical cargo balance-scale crossbar suspended over a shipping anchor gear, seven tiny stamped brass star rivets along the upper arc, oil-smudged rugged commercial alloy, [Master Icon Suffix]` |
| 05 | `ui_emblem_echo_institute` | **回声研究院** | 同心精密天文陀螺仪圆环 + 垂直金属钟摆针 + 冰蓝光学透镜 | `Precision scientific observatory crest made of machined oxidized silver-titanium (#8C949E) and antique instrument brass (#A38A5C), concentric nested astronomical gyroscope rings crossed by a needle-thin vertical pendulum plumb-line passing through a tiny cool ice-blue optical glass lens (#78B7D0), fine etched degree ticks, [Master Icon Suffix]` |
| 06 | `ui_emblem_split_pupil` | **裂瞳教派** | 被暴力纵裂撬开的锈蚀铅盾 + 中缝惨白骨肋与幽绿竖瞳裂隙 | `Disturbing cold biomechanical faction sigil, an old corroded dark lead circular shield (#3E3C3B) violently split down the vertical center like pried-open eyelids, revealing dry calcified pale ivory bone ribs (#D2CCB8) and black steel-cable tendons framing a narrow vertical slit emitting cold pale bio-phosphorescent green light (#6FE3A6), zero cartoonish gore, [Master Icon Suffix]` |
| 07 | `ui_emblem_quarantine_wardens` | **检疫看守者** | 绝对对称碳黑六边形断头闸门 + 中心贯穿冷白/猩红检疫封条线 | `Cold inhuman automated protocol emblem machined from matte radar-absorbent carbon-black tungsten (#141619) and sharp cold tungsten-steel bevels (#4A525A), an austere symmetrical hexagonal containment bulkhead crossed by a razor-sharp horizontal crimson laser-lock slit (#D62828) and stark white geometric circuit-breaker notch, zero wear or humanity, [Master Icon Suffix]` |
| 08 | `ui_emblem_pale_echoes` | **苍白回波 / 深渊** | 违背透视的镜面黑曜石倒悬双环 + 紫黑微光与病态淡金引力弧 | `Chilling non-Euclidean cosmic anomaly sigil, two impossibly interlocked mirror-black obsidian geometric rings (#0B0910) with fractured mercury-like pale mist reflections (#CBD2D9) hovering around a hollow eclipse void rimmed with subtle deep abyssal violet (#5C2E91) and sickly pale antique gold (#E6C875) gravitational lensing light, austere cold dread, [Master Icon Suffix]` |

---

### 2.3 15 种大宗商品、燃料与违禁品图标（15 个｜输出目录 `assets/ui/commodities/`）

> **材质策略**：真实工业集装箱样品/密封容器/实物微距拍摄风格，强化沉渊星区匮乏、厚重、带生活体温的民生与走私质感。

| 序号 | Asset ID | 商品名称 | 分类 | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :---: | :--- |
| 01 | `ui_comm_calm_salt` | **镇静铅盐** | 硬通货 | `Photorealistic macro object icon of Calm-Salt: a heavy clear leaded-glass industrial specimen canister with bolted steel caps containing dense, matte chalky-white cubic mineral salt crystals laced with dull silver-lead metallic veins, slight white dust clinging inside glass, industrial hazard seal band, [Master Icon Suffix]` |
| 02 | `ui_comm_mutated_salt` | **变异紫金铅盐** | 高危违禁 | `Photorealistic macro object icon of Mutated Violet-Gold Calm-Salt: a cracked thick leaded-glass apothecary vial bound with black insulation tape, filled with unnatural geometric crystalline salt shards emitting an eerie cold internal violet (#6A2C91) and sickly pale gold (#E6C875) refraction shimmer, unsettling crystalline beauty, [Master Icon Suffix]` |
| 03 | `ui_comm_fusion_fuel` | **聚变燃料** | 刚需能源 | `Photorealistic macro object icon of Fusion Antimatter Fuel: a rugged cylindrical magnetic-containment deuterium fuel cell made of brushed dark titanium and copper cooling fins with a narrow armored quartz sight-glass revealing intense controlled electric-cyan plasma glow (#5CE6FF), industrial pressure gauge collar, [Master Icon Suffix]` |
| 04 | `ui_comm_refined_titanium` | **精炼钛合金** | 基础工业 | `Photorealistic macro object icon of Refined Titanium Alloy: three cleanly stacked heavy hexagonal machined aerospace titanium ingots with brushed cold silver-grey metallic grain, crisp chamfered edges, tiny heat-tint blue weld seams, and recessed industrial batch notches, [Master Icon Suffix]` |
| 05 | `ui_comm_silt_wheat_bread` | **素土麦饼** | 奢侈天然粮 | `Photorealistic macro object icon of Silt Natural Wheat Bread: a precious coarse rustic round flatbread baked from dark grey-gold hardy winter wheat, crust dusted with pale flour and lightly charred from an iron oven, resting on folded waxed coarse brown paper tied with twine—a rare warm human comfort inside cold steel space, [Master Icon Suffix]` |
| 06 | `ui_comm_algae_paste` | **合成藻胶** | 底层口粮 | `Photorealistic macro object icon of Synthetic Algae Paste: a dented utilitarian brushed-tin industrial ration vacuum pouch and open cold steel ration tin revealing thick dull olive-grey nutritional protein paste, utilitarian pull-tab lid and condensation droplets, bleak working-class space food realism, [Master Icon Suffix]` |
| 07 | `ui_comm_industrial_parts` | **工业备件** | 维修耗材 | `Photorealistic macro object icon of Industrial Spare Parts: a neatly arranged cluster of precision machined steel planetary gears, braided hydraulic hose fitting, copper-wound relay coil, and heavy hex bolts resting in a dark oiled steel tray, authentic machine grease sheen, [Master Icon Suffix]` |
| 08 | `ui_comm_military_munitions` | **军用实弹** | 军工弹药 | `Photorealistic macro object icon of Military Ballistic Munitions: three massive heavy-caliber depleted-uranium armor-piercing autocannon shells clipped into a matte gunmetal steel ammo belt, dull oxidized brass casings, dark charcoal penetrator tips with faded crimson-red identification bands (#7A2828), [Master Icon Suffix]` |
| 09 | `ui_comm_nanoforge_core` | **原初纳米锻炉芯** | 原初神器 | `Photorealistic macro object icon of a Primal Nanoforge Core: an intricate ancient high-precision cylindrical dominion forge core made of dark satin tungsten and woven gold-titanium microfluidic rings, faint warm molten-amber internal micro-lattice glow (#E89F38) visible through slotted armor shutters, immense industrial density, [Master Icon Suffix]` |
| 10 | `ui_comm_resonance_core` | **共鸣核心（黑曜石八面体）** | 禁忌核心 | `Photorealistic macro object icon of a Resonance Core: a flawlessly sharp suspended matte-and-mirror black obsidian octahedron (#0B0910) caged inside thin floating oxidized titanium restraint arcs, impossibly thin violet-gold non-Euclidean light lines (#7B42BC and #DEC274) glowing from microscopic geometric fault planes inside the stone, [Master Icon Suffix]` |
| 11 | `ui_comm_typewriter_tape` | **打字机纸带** | 科研抗污染 | `Photorealistic macro object icon of Punched Typewriter Paper Tape: a tightly wound vintage heavy cream-ivory cotton paper data reel with crisp rows of tiny mechanical punched holes, threaded through a small weathered cold-steel brass tape guide spool, faint ink smudges, tactile analog craftsmanship, [Master Icon Suffix]` |
| 12 | `ui_comm_lead_goggles` | **防折射铅玻璃护目镜** | 专属护具 | `Photorealistic macro object icon of Anti-Refraction Leaded-Glass Goggles: rugged heavy industrial protective goggles with thick greenish-smoke leaded optical glass lenses housed in bolted blackened brass frames, worn matte black rubber seal and fabric strap patched with black insulation tape, Sophia Chen's signature gear, [Master Icon Suffix]` |
| 13 | `ui_comm_illicit_datachip` | **非法数据片** | 黑市违禁 | `Photorealistic macro object icon of an Illicit Imperial Data-Chip: a scarred old-dominion armored ceramic-and-gold memory wafer wrapped halfway in scratched lead-foil anti-scan shielding with a tiny broken red wax-polymer quarantine seal and exposed micro-gold contact pins, [Master Icon Suffix]` |
| 14 | `ui_comm_cryo_pod_module` | **冷冻休眠舱组件** | 打捞遗物 | `Photorealistic macro object icon of a Cryo-Stasis Pod Module: a miniature frosted titanium cryogenic life-support regulator cylinder covered in thin crisp rime frost, fitted with twin liquid-nitrogen micro-valves, an analog frost-rimmed pressure dial, and a dim pale ice-blue status filament (#78B7D0), [Master Icon Suffix]` |
| 15 | `ui_comm_gravity_sample` | **异常引力样本** | 科研违禁 | `Photorealistic macro object icon of an Anomalous Gravity Sample: a heavy spherical magnetic vacuum containment flask with thick bolted steel flanges; floating dead-center inside the vacuum glass is a tiny pitch-black mercury-like droplet bending faint concentric pale-gold starlight distortion rings around itself, [Master Icon Suffix]` |

---

### 2.4 全周期 24 条三阶 E-Mod 异化改装图标（24 个｜输出目录 `assets/ui/emods/`）

> **视觉阶位区分铁律（让玩家一眼分辨一/二/三阶 E-Mod 稀有度与禁忌程度！）**：
> * **一阶（01~06）**：底板边框为**冷拉丝钢 + 极细琥珀/冷青角标（Tier I）**，造型偏向人类机械改装 + 极轻微异常元件。
> * **二阶（07~15）**：底板边框为**暗钛金属 + 氧化暗金/生物幽绿微光倒角（Tier II）**，造型呈现明显的生物机械融合、引力畸变或重铅封锁。
> * **三阶（16~24）**：底板边框为**镜面黑曜石 + 精细深渊紫金双星环角标（Tier III）**，造型呈现改写物理法则的高维冷峻圣物感（唯独 `24 号 人类末代镇魂锚` 采用**古铜厚铅 + 纯净冷白辉光框**，象征纯粹凡人反禁忌巅峰！）。

#### 【一阶 E-Mod · 第 1 幕（6 条）】

| 编号 | 词条 ID & 名称 | Asset ID | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :--- |
| 01 | `EMOD_ECHO_OPTICS`<br>**回声火控瞄具** | `ui_emod_01_echo_optics` | `Photorealistic Tier-1 industrial spacecraft module icon, subtle amber corner notch: a rugged retrofitted brass-and-steel optical targeting prism housing with stacked leaded glass lenses showing a faint eerie double-ghost cyan reticle reflection inside, exposed copper tuning coil, [Master Icon Suffix]` |
| 02 | `EMOD_PALE_PHASE`<br>**苍白折隙电容** | `ui_emod_02_pale_phase` | `Photorealistic Tier-1 industrial spacecraft module icon, subtle cyan corner notch: a cylindrical matte white-and-titanium high-voltage capacitor bank wrapped with silver cooling ribs, emitting a ghostly pale icy-cyan mist shimmer (#5CE6FF) from a hair-thin glass vacuum core, [Master Icon Suffix]` |
| 03 | `EMOD_LEAD_BRAIN`<br>**铅封阻尼舰桥** | `ui_emod_03_lead_brain` | `Photorealistic Tier-1 industrial spacecraft module icon, subtle bronze corner notch: a heavy windowless riveted raw lead-plate armored cupola helmet-dome bolted down with thick steel clamps and a small oxidized brass resonance bell dampener welded on top, stoic anti-whisper engineering, [Master Icon Suffix]` |
| 04 | `EMOD_CHRONO_CAP`<br>**时滞泄压阀** | `ui_emod_04_chrono_cap` | `Photorealistic Tier-1 industrial spacecraft module icon, subtle amber corner notch: a heavy industrial steel-and-brass thermal relief valve merged with an antique open mechanical clockwork escapement gear whose minute hand casts a faint backward double-exposure metallic ghost, [Master Icon Suffix]` |
| 05 | `EMOD_NEURAL_LINK`<br>**神经突触辅助舱** | `ui_emod_05_neural_link` | `Photorealistic Tier-1 industrial spacecraft module icon, subtle cyan corner notch: a sterile dark titanium neural-interface helmet cradle lined with cold silver braided fiber-optic cables and faint pale-blue optical sensor pins inside a bolted armored housing, clinical unsettling hard sci-fi, [Master Icon Suffix]` |
| 06 | `EMOD_SILENT_HULL`<br>**无影涂装膜** | `ui_emod_06_silent_hull` | `Photorealistic Tier-1 industrial spacecraft module icon, subtle steel corner notch: a curved stealth armor hull plate half-coated in ultra-matte radar-absorbing carbon-black hexagonal nano-film that appears to swallow light and softly fade into shadow along its upper edge, [Master Icon Suffix]` |

#### 【二阶 E-Mod · 第 2 幕中环与巴别号（9 条）】

| 编号 | 词条 ID & 名称 | Asset ID | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :--- |
| 07 | `EMOD_LIVING_OSSUARY_ARMOR`<br>**活体骨殖再生甲** | `ui_emod_07_living_ossuary_armor` | `Photorealistic Tier-2 biomechanical module icon, dark titanium bezel with faint bio-green edge notch: overlapping cracked riveted grey ship armor plates being knitted together from beneath by dry pale calcified ivory bone ribs (#D2CCB8) and taut black steel-cable tendons with faint pale green bioluminescence (#6FE3A6), H.R. Giger and Scorn restrained dry bone aesthetic, [Master Icon Suffix]` |
| 08 | `EMOD_BINARY_GRAV_DRIVE`<br>**双星引力折跃炉** | `ui_emod_08_binary_grav_drive` | `Photorealistic Tier-2 eldritch tech module icon, dark titanium bezel with pale gold corner notch: twin miniature matte-black tungsten gravity spheres orbiting each other inside a precision dark titanium gimbal ring, linked by a taut glowing cyan-violet spatial distortion arc, [Master Icon Suffix]` |
| 09 | `EMOD_DIRGE_AMPLIFIER`<br>**死星颂歌扩音阵列** | `ui_emod_09_dirge_amplifier` | `Photorealistic Tier-2 biomechanical acoustic module icon, dark titanium bezel with bio-green notch: an eerie cold cluster of split oxidized iron acoustic horns and fractured brass tuning forks braced by calcified pale bone struts, emitting subtle concentric dark-violet acoustic ripples, [Master Icon Suffix]` |
| 10 | `EMOD_RETRO_MAGAZINE`<br>**逆熵弹药回溯匣** | `ui_emod_10_retro_magazine` | `Photorealistic Tier-2 temporal industrial module icon, dark titanium bezel with amber-gold notch: an armored naval autoloader missile cassette split cleanly in half—the lower half empty and scorched, the upper half showing a heavy warhead magically reassembling out of pale golden-cyan chrono-dust particles, [Master Icon Suffix]` |
| 11 | `EMOD_FROST_ABYSS_SHIELD`<br>**霜渊高压偏折幕** | `ui_emod_11_frost_abyss_shield` | `Photorealistic Tier-2 deep-abyss tech module icon, dark titanium bezel with ice-blue notch: a multi-faceted geometric dark obsidian-and-titanium pressure dome encrusted in crisp sub-zero crystalline rime frost, surrounded by a razor-sharp curved ice-cyan refraction shield arc (#78B7D0), [Master Icon Suffix]` |
| 12 | `EMOD_VACUUM_FLESH_POD`<br>**真空血肉接舷囊** | `ui_emod_12_vacuum_flesh_pod` | `Photorealistic Tier-2 biomechanical assault module icon, dark titanium bezel with crimson-green notch: a brutalist dark steel drill-nosed boarding torpedo whose split armored petals expose dry ivory bone mandibles and coiled pitch-black muscular steel cables glowing faintly pale green inside, cold horror engineering, [Master Icon Suffix]` |
| 13 | `EMOD_MIRROR_DECOY`<br>**镜海幻影投影仪** | `ui_emod_13_mirror_decoy` | `Photorealistic Tier-2 anomaly tech module icon, dark titanium bezel with silver-violet notch: an intricate silvered multi-prism optical projector emitter made of dark titanium and mirror-obsidian lenses casting two crisp ghostly translucent silver-white ship hologram echoes to left and right, [Master Icon Suffix]` |
| 14 | `EMOD_HIVE_SYNAPSE_DECK`<br>**神经同频火控母巢** | `ui_emod_14_hive_synapse_deck` | `Photorealistic Tier-2 corporate-eldritch module icon, dark titanium bezel with electric-cyan notch: a sleek white-and-obsidian hexagonal drone launch honeycomb rack interlaced with delicate silver synaptic filaments and tiny docked razor-thin white micro-drones glowing faint cyan-violet, [Master Icon Suffix]` |
| 15 | `EMOD_LEAD_SILENCE_CORE`<br>**重铅静默反应堆** | `ui_emod_15_lead_silence_core` | `Photorealistic Tier-2 anti-eldritch industrial icon, heavy riveted lead bezel with warm brass notch: a dense octagonal reactor drum encased in three thick bolted concentric slabs of matte hammered lead (#55585C) bound with heavy tarnished brass bands and sealed wax-lead lock bolts, emitting only a tiny stoic warm amber pilot dot, [Master Icon Suffix]` |

#### 【三阶 E-Mod · 第 3 幕外环黑潮终极禁忌（9 条）】

| 编号 | 词条 ID & 名称 | Asset ID | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :--- |
| 16 | `EMOD_LIGHTLESS_GAZE_CANNON`<br>**无光之瞳观测炮** | `ui_emod_16_lightless_gaze_cannon` | `Photorealistic Tier-3 forbidden cosmic artifact icon, mirror obsidian bezel with hairline violet-gold geometric corner arcs: a sleek black-obsidian spinal cannon muzzle split into concentric floating aperture blades framing a chilling pitch-black singularity pupil ringed with razor-sharp abyssal violet (#5C2E91) and pale gold (#E6C875) eclipse light, [Master Icon Suffix]` |
| 17 | `EMOD_SEVENTH_LOOP_PHANTOM`<br>**第七轮回残影分身** | `ui_emod_17_seventh_loop_phantom` | `Photorealistic Tier-3 forbidden cosmic artifact icon, obsidian bezel with violet-gold arcs: a stark geometric glass-and-obsidian hourglass-ring monument suspended in dark space, inside which a ghostly pale silver warship silhouette repeats seven times in receding infinite mirror reflection, subtle violet-gold rim aura, [Master Icon Suffix]` |
| 18 | `EMOD_BLIND_RING_ZERO_SHIELD`<br>**盲环零点盾发生器** | `ui_emod_18_blind_ring_zero_shield` | `Photorealistic Tier-3 forbidden relic icon, obsidian bezel with violet-gold arcs: a miniature ancient pitch-black weathered star-gate ring forged of dominion dark alloy holding a taut impossibly thin iridescent dark-violet dimensional membrane across its center that reflects bent starlight, [Master Icon Suffix]` |
| 19 | `EMOD_INERTIA_FREEZE_GYRO`<br>**冻时惯性陀螺** | `ui_emod_19_inertia_freeze_gyro` | `Photorealistic Tier-3 cosmic engineering icon, obsidian bezel with violet-gold arcs: three razor-thin non-Euclidean interlocked obsidian and cold titanium gyroscope rings frozen mid-rotation, tiny crystalline droplets of liquid mercury suspended completely motionless in mid-air around the core, [Master Icon Suffix]` |
| 20 | `EMOD_WARDEN_OVERRIDE_CHIP`<br>**检疫协议覆写芯片** | `ui_emod_20_warden_override_chip` | `Photorealistic Tier-3 mechanical relic icon, matte carbon-black tungsten bezel with hairline crimson-white laser ticks: a severe geometric black tungsten logic monolith chip etched with impossibly dense microscopic silver-white circuits and a single glowing clinical crimson circuit-breaker line (#D62828), cold machine perfection, [Master Icon Suffix]` |
| 21 | `EMOD_LIDLESS_OMNISCIENCE`<br>**无睑观测者预警塔** | `ui_emod_21_lidless_omniscience` | `Photorealistic Tier-3 eldritch sensor icon, obsidian bezel with violet-gold arcs: a towering austere black-obsidian and oxidized silver radar spire crowned by a wide unblinking architectural lens aperture made of concentric pale-gold brass irises and dark refracting glass, subtle eerie violet glare, [Master Icon Suffix]` |
| 22 | `EMOD_PALE_TIDE_OVERDRIVE`<br>**苍白潮汐过载阀** | `ui_emod_22_pale_tide_overdrive` | `Photorealistic Tier-3 forbidden propulsion icon, obsidian bezel with violet-gold arcs: a bleached bone-white metallic manifold valve stripped of all paint, its pressure chambers cracked open to vent controlled ribbons of luminous pale silver-violet cosmic tide mist (#CBD2D9 and #7B42BC), volatile austere energy, [Master Icon Suffix]` |
| 23 | `EMOD_STAR_SIPHON_REACTOR`<br>**熄星热能虹吸炉** | `ui_emod_23_star_siphon_reactor` | `Photorealistic Tier-3 cosmic reactor icon, obsidian bezel with violet-gold arcs: a dark skeletal black-titanium magnetic containment cage pulling thin dying streams of dim orange-gold stellar fire inward into a tiny freezing pitch-black void core at the center, haunting stellar decay aesthetic, [Master Icon Suffix]` |
| 24 | `EMOD_HUMANITY_LAST_ANCHOR`<br>**人类末代镇魂锚** | `ui_emod_24_humanity_last_anchor` | `Photorealistic Tier-3 supreme pure-humanity artifact icon, heavy riveted dark steel and antique solid brass bezel with crisp pure cold-white beacon corner glow (NO violet or eldritch corruption): a monumental austere ship anchor forged jointly from thick Iron Directorate gunmetal steel, a solid Order of the Wick antique brass bell-core, and Echo Institute precision titanium stabilizing rings, radiating a stark defiant cold-white lighthouse aura, [Master Icon Suffix]` |

---

### 2.5 6 种压力 / 恐慌创伤与正面特质图标（6 个｜输出目录 `assets/ui/traumas/`）

| 序号 | Asset ID | 特质 / 创伤名 | 性质 | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :---: | :--- |
| 01 | `ui_trait_first_listener` | **初听颂歌** | 中性宿命特质 | `Photorealistic dark metallic symbolic medallion icon: an antique corroded steel tuning fork vibrating beside a tiny hairline crack in a black obsidian disc, emitting faint concentric pale violet-silver acoustic ripples, haunting restrained resonance motif, [Master Icon Suffix]` |
| 02 | `ui_trait_anchor_heart` | **铁锚之心** | 顶级正面特质 | `Photorealistic heavy metallic symbolic medallion icon: a solid battered gunmetal-iron maritime anchor wrapped firmly in a thick tarnished brass ship chain resting over a warm steady amber beacon light slit (#E89F38), rugged unbreakable human resolve, [Master Icon Suffix]` |
| 03 | `ui_trauma_tinnitus_echo` | **耳鸣残响** | 轻度心理创伤 | `Photorealistic dark psychological trauma icon: a stark industrial cast-iron anatomical silhouette of a cracked acoustic brass ear-trumpet and fractured oscilloscope sine-wave glass tube pulsing with a harsh jagged crimson-amber static spike, cold clinical dread, [Master Icon Suffix]` |
| 04 | `ui_trauma_claustrophobia` | **幽闭恐惧** | 轻度心理创伤 | `Photorealistic dark psychological trauma icon: heavy bolted submarine bulkhead steel doors closing tightly inward from both sides leaving only a suffocating razor-thin vertical slit of dim cold light, visible rivets and hydraulic lock bars, oppressive industrial confinement, [Master Icon Suffix]` |
| 05 | `ui_trauma_cognitive_fracture` | **认知裂痕** | 永久重度创伤 | `Photorealistic dark psychological trauma icon: a cold matte-silver neoclassical human profile relief forged in brushed steel, cleanly shattered across the forehead and eye by a sharp jagged black-obsidian geometric fissure glowing faintly deep violet (#7B42BC), austere psychological fracture, [Master Icon Suffix]` |
| 06 | `ui_trait_gazed_into_abyss` | **直视深渊** | 异常顿悟特质 | `Photorealistic cosmic-horror epiphany medallion icon: a stoic brushed-titanium stylized eye-aperture relief whose dark mirror-obsidian pupil contains an impossibly fine rotating pale-gold and abyssal-violet astronomical ring (#DEC274 and #5C2E91), cold transcendent lucidity, [Master Icon Suffix]` |

---

### 2.6 3 把原初锚定密钥专属高精图标（3 个｜输出目录 `assets/ui/keys/`，`256x256` + `128x128`）

| 序号 | Asset ID | 密钥名称 | 设定原形（对齐 M3-3A/B/C） | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :--- | :--- |
| 01 | `ui_key_anchor_chime` | **钟鸣之锚** | 原初重铅声学阻尼锁（断钟/无睑圣座） | `Hero-grade photorealistic macro artifact icon of "The Anchor of the Chime": an ancient heavy cylindrical dominion acoustic dampening lock-key forged from thick weathered hammered lead (#55585C) and richly tarnished solid cast brass (#9C7B42), featuring a slotted harmonic bell-resonator head, heavy toothed interlocking mechanical lock wards, and faint warm amber resonance runes etched into the brass collar, monumental sacred industrial craftsmanship, [Master Icon Suffix]` |
| 02 | `ui_key_anchor_iron_oath` | **铁血之锚** | 帝国军事相位总锁（铁誓初号反应堆） | `Hero-grade photorealistic macro artifact icon of "The Anchor of the Iron Oath": a formidable heavy brutalist old-dominion naval reactor master-lock key machined from scorched gunmetal titanium-steel (#3A3F44) with faded dark crimson military security stripes (#7A2828), twin hardened tungsten locking prongs, recessed armored thumb-guard, and tiny cold-white optical authorization pips, scarred by two centuries of radiation and sacrifice, [Master Icon Suffix]` |
| 03 | `ui_key_anchor_pale_tide` | **潮汐之锚** | 原初星门高维校准棱镜（苍白潮汐观测者七号） | `Hero-grade photorealistic macro artifact icon of "The Anchor of the Pale Tide": an exquisite ancient star-gate dimensional calibration prism key composed of razor-sharp translucent leaded quartz and matte black obsidian (#0B0910) suspended inside precision interlocking antique gold-titanium gimbal prongs (#DEC274), refracting an eerie calm beam of pale silver-violet tidal light (#7B42BC and #CBD2D9) through its flawless geometric heart, [Master Icon Suffix]` |

---

### 2.7 10 种殖民地核心建筑与治理状态图标（10 个｜输出目录 `assets/ui/buildings/`）

| 序号 | Asset ID | 建筑 / 治理状态名 | 类别 | 完整英文生成 Prompt（自动拼入 Master Icon Suffix） |
| :---: | :--- | :--- | :---: | :--- |
| 01 | `ui_bldg_mining_array` | **深层采矿阵** | 核心产业 | `Photorealistic industrial architectural icon: a rugged deep-core asteroid mining derrick tower and heavy rotary tungsten bore-drill frame built from raw gunmetal steel and dusty ochre piping, tiny warm sodium work-lamps glowing at the base of a dark salt-veined rock shaft, isometric-slightly-angled macro model, [Master Icon Suffix]` |
| 02 | `ui_bldg_hydroponics_farm` | **素土水培与冰下农场** | 农业民生 | `Photorealistic industrial architectural icon: a heavy steel-ribbed geodesic agricultural pressure dome housing illuminated warm-amber tiered hydroponic trays of pale winter wheat and hardy green shoots against frosty dark rock, precious warm life under harsh steel, [Master Icon Suffix]` |
| 03 | `ui_bldg_orbital_shipyard` | **重工业轨道船坞** | 军工造船 | `Photorealistic industrial architectural icon: an immense skeletal dark-steel orbital drydock gantry crane frame suspending a half-welded cruiser hull spine, tiny crisp sparks of orange-white arc-welding light glinting off heavy structural trusses, [Master Icon Suffix]` |
| 04 | `ui_bldg_nanoforge` | **原初纳米锻炉** | 神器插件 | `Photorealistic sci-fi industrial relic icon: a colossal multi-tiered circular ancient dominion nanoforge crucible made of dark satin tungsten and gold-alloy induction rings radiating intense controlled molten-amber plasma light from its precision assembly chamber, [Master Icon Suffix]` |
| 05 | `ui_bldg_cognitive_beacon` | **认知信标塔** | 治理核心 | `Photorealistic monumental architectural icon: a tall brutalist steel-and-brass orbital lighthouse spire crowned with concentric titanium stabilizer rings projecting a stark, clean cold-white horizontal stabilizing beam (#EBF5FF) against dark space mist, [Master Icon Suffix]` |
| 06 | `ui_bldg_lead_bell_abbey` | **铅钟修道院** | 治理核心 | `Photorealistic monumental architectural icon: a heavy windowless fortress-monastery bell tower constructed of thick riveted matte lead slabs (#55585C), its open top steel belfry housing a massive weathered solid brass bell (#9C7B42) lit softly from below by warm amber vigil lamps, [Master Icon Suffix]` |
| 07 | `ui_bldg_resonance_core_slot` | **共鸣核心插槽** | 禁忌插槽 | `Photorealistic sci-fi horror engineering icon: a heavy bolted industrial octagonal power socket forced open by dark titanium clamps to cradle a hovering black-obsidian octahedron core pulsing with subtle abyssal violet-gold energy arcs (#7B42BC and #DEC274), [Master Icon Suffix]` |
| 08 | `ui_state_shared_reverie` | **集体多梦状态（低语 26~50）** | 低语阶段二 | `Photorealistic eerie atmospheric colony status icon: a stark metallic architectural relief of an industrial habitat skyline beneath a faintly glowing pale violet-silver crescent wave, tiny synchronized amber windows casting subtly distorted long shadows, quiet uncanny productivity, [Master Icon Suffix]` |
| 09 | `ui_state_black_obelisk` | **黑色方尖碑兴筑（低语 51~75）** | 低语阶段三 | `Photorealistic cosmic-horror colony status icon: an impossibly tall, razor-edged pitch-black obsidian monolith spire erected spontaneously in the center of tiny battered grey human industrial domes, faint hairline violet-gold geometric frost creeping across the surrounding ground, [Master Icon Suffix]` |
| 10 | `ui_state_inhuman_sanctuary` | **非人共鸣圣地（低语 76~100）** | 终极异化态 | `Photorealistic transcendent cosmic-horror colony icon: a colossal silent megastructure cathedral of interlocking mirror-obsidian monoliths and floating concentric pale-gold astronomical halo rings (#DEC274) hovering symmetrically above a dark crystallized planetoid, bathed in serene cold abyssal violet luminescence (#5C2E91), [Master Icon Suffix]` |

---

## 第三部分：三阶“UI 欺骗（Unreliable UI）”Shader 与前端视觉动效实现手册

> **给程序员与 Codex 的铁律**：《沉渊航路》的“UI 欺骗”是**高冷心理恐怖**，不是低级整蛊游戏！  
> 1. **克制与怀疑原则**：95% 的时间界面必须极度可靠清晰，欺骗只在瞬间发生、安静复原，让玩家怀疑“刚才是不是我眼花了？”  
> 2. **UX 零卡死原则**：除了明确策划为剧情机制的关卡（如 `M3-3C` 苍白潮汐解谜或 `EMOD_SEVENTH_LOOP_PHANTOM` 触发后的撤退锁定）外，所有日常 UI 欺骗**绝不吞噬玩家真实点击操作、绝不污染真实存档数据、绝不遮挡战斗弹幕视线**！  
> 3. **机制反制闭环**：当队伍中有 **莱纳斯·维尔（三块倒走秒表）**、**索菲亚·陈（创伤态·防屏妄想）** 或旗舰装备 **`EMOD_HUMANITY_LAST_ANCHOR`（人类末代镇魂锚）** 时，系统可按权限**提前识破或彻底屏蔽** UI 欺骗！

---

### 3.1 全局调度架构：`UnreliableUIManager.gd`（Autoload 单例）

```gdscript
# res://scripts/ui/UnreliableUIManager.gd (核心状态机与反制接口规范)
extends Node

signal glitch_clock_drift(delta_seconds: int, duration: float)
signal glitch_log_phantom_entry(fake_text: String)
signal glitch_starmap_phantom_node(world_pos: Vector2, fake_label: String)
signal glitch_item_text_swap(row_index: int, fake_text: String, duration: float)
signal glitch_portrait_blink_ring(portrait_node: NodePath)
signal glitch_retreat_override(fake_label: String, duration: float)
signal ending_c_theme_morph_started()

enum StressTier { LUCID = 0, CRACK = 1, HALLUCINATION = 2, DISSOLUTION = 3 }

var current_stress: int = 2                # 0..20
var has_linus_detection: bool = false      # 莱纳斯入队：提前 3 秒标灰识破假信号
var has_sophia_anti_screen: bool = false   # 索菲亚防屏妄想：免疫系统欺骗
var has_last_anchor: bool = false          # 人类末代镇魂锚：100% 免疫全部 UI 欺骗
var is_ending_c_ascended: bool = false     # 结局 C 永久紫金几何主题标志

func get_stress_tier() -> StressTier:
    if has_last_anchor or current_stress <= 5:
        return StressTier.LUCID
    elif current_stress <= 10:
        return StressTier.CRACK
    elif current_stress <= 15:
        return StressTier.HALLUCINATION
    return StressTier.DISSOLUTION
```

---

### 3.2 七大核心欺骗与动效技术规格（Shader 参数 + 前端触发逻辑）

#### 效果 1：CRT 细微色差偏移、暗角收窄与微扫描线（`unreliable_ui_stress.gdshader`）
挂载于全局最顶层 `PostProcessLayer (CanvasLayer, Layer=90)` 的全屏 `ColorRect`（`mouse_filter = IGNORE`）。

| 压力区间 (`STRESS`) | `stress_norm` | `chromatic_aberration` (UV偏移) | `vignette_strength` | `scanline_jitter_prob` | `desaturation_edge` | 视觉体检标准 |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **0 ~ 5（清明）** | `0.00` | `0.0000` | `0.08`（电影暗角） | `0.00` | `0.00` | 100% 锐利澄澈，零扰动 |
| **6 ~ 10（一阶）** | `0.15 ~ 0.35` | `0.0006 ~ 0.0012` | `0.16` | 每 `45s` 闪 1 帧极细横纹 | `0.05` | 肉眼几乎察觉不到，仅边缘微冷 |
| **11 ~ 15（二阶）** | `0.40 ~ 0.68` | `0.0014 ~ 0.0024`（仅屏幕外圈 30%） | `0.26` | 每 `18s` 闪 2 帧微抖 | `0.15` | 边缘文字出现轻微光学色散，压迫感上升 |
| **16 ~ 20（三阶）** | `0.75 ~ 1.00` | `0.0028 ~ 0.0042`（呼吸脉冲） | `0.38`（含微弱暗紫边） | 持续低频 `0.3Hz` 呼吸微颤 | `0.28` | 强烈幽闭与现实失焦感，**中心 55% 仍保持清晰可读** |

```glsl
// res://assets/shaders/unreliable_ui_stress.gdshader (Godot 4.3+ CanvasItem)
shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear;
uniform float stress_norm : hint_range(0.0, 1.0) = 0.0;       // (STRESS - 5.0) / 15.0 clamp
uniform float pulse_spike : hint_range(0.0, 1.0) = 0.0;       // 恐慌爆发/欺骗触发瞬间短脉冲(0.25s衰减)
uniform float chromatic_max = 0.0038;
uniform vec4 abyss_tint : source_color = vec4(0.36, 0.18, 0.57, 1.0); // #5C2E91

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

void fragment() {
    vec2 uv = SCREEN_UV;
    vec2 centered = uv - 0.5;
    float dist = length(centered);
    // 保护中心 45% 视野绝对清晰，效果只在边缘径向渐强
    float edge_mask = smoothstep(0.28, 0.78, dist);

    // 极细微水平单行扫描线瞬抖（仅在 pulse_spike 或高压力偶发帧出现）
    float line_id = floor(uv.y * 360.0);
    float glitch_trigger = step(0.992 - stress_norm * 0.015 - pulse_spike * 0.08, hash12(vec2(line_id, floor(TIME * 12.0))));
    float x_jitter = (hash12(vec2(line_id, TIME)) - 0.5) * 0.006 * glitch_trigger * (stress_norm + pulse_spike);
    vec2 sample_uv = vec2(clamp(uv.x + x_jitter, 0.0, 1.0), uv.y);

    // 呼吸式径向色差偏移
    float breath = 0.75 + 0.25 * sin(TIME * 1.88); // ~0.3Hz 呼吸节拍
    float ca_offset = chromatic_max * (stress_norm * breath + pulse_spike * 0.8) * edge_mask;
    vec2 ca_dir = normalize(centered + vec2(0.0001)) * ca_offset;

    float r = texture(screen_texture, sample_uv + ca_dir).r;
    float g = texture(screen_texture, sample_uv).g;
    float b = texture(screen_texture, sample_uv - ca_dir).b;
    vec3 col = vec3(r, g, b);

    // 边缘微弱去色与暗紫幽闭暗角
    float luma = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(col, vec3(luma), stress_norm * 0.28 * edge_mask);
    float vignette = smoothstep(0.32, 0.92, dist) * (0.08 + stress_norm * 0.30);
    col = mix(col, abyss_tint.rgb * 0.08, vignette * stress_norm * 0.65);
    col *= (1.0 - vignette);

    COLOR = vec4(col, 1.0);
}
```

---

#### 效果 2：11 秒舰载原子钟倒跳逻辑（Stage 1 起触发，`STRESS ≥ 6`）
* **触发规则**：游戏内每 `10 ~ 15` 天随机触发 1 次（二/三阶加密至每 `4 ~ 7` 天）；当玩家停留在战略星图或港口界面的顶栏原子钟可见时生效。
* **表现细节**：
  1. 原子钟平时以精确 `1.0s` 步进跳动（等宽字体 `03:17:42`）；
  2. 触发瞬间，秒数**无音效地突然倒跳 `-11` 秒**（或偶发前跳 `+11` 秒，例如 `03:17:42` → `03:17:31`），同时仅在数字图层叠加 `0.09s` 极微弱琥珀→冷白闪烁；
  3. 保持错误偏移运行 **`4.2` 秒**（让敏感玩家刚好反应过来“刚才时间是不是倒走了？”），随后在玩家切换面板或 `4.2s` 结束的下一秒悄无声息恢复正确时间戳；
  4. **音频同步（Stage 1 配套）**：`0.5` 秒极低音量（`-24 dB`）混入单声道逆向机械秒表滴答与一缕“死星颂歌”玻璃琴金属泛音。
* **反制联动**：莱纳斯在队时，秒钟跳变瞬间旁边弹出一个极小淡灰等宽注脚 `[Δt=-11s // 已校准]`。

---

#### 效果 3：航海日志幽灵条目 & 幽灵舰队剪影（Stage 1 ~ Stage 2）
* **航海日志幽灵行（`STRESS ≥ 6`）**：打开航海日志时，随机在最新两条正常记录中间插入一条排版、字体、时间戳 100% 正常的异常记录，例如：
  * `S.C. 204.07.14 03:17 | 向虚空交付补给 0 吨（收货方签名：你自己）`
  * `S.C. 204.07.14 03:17 | 气闸 03 号外侧检测到规律敲击（三短一长），外部无舰船`
  * **清理机制**：关闭航海日志窗口后立刻从临时显示数组中销毁；玩家再次点开核实，该行彻底消失，不留任何痕迹。
* **幽灵护卫舰剪影（`STRESS ≥ 11`）**：打开舰队面板时，列表最底部持续 `3.5s` 出现一艘无名字、呼号为 `NULL-00`、图标呈现纯暗灰噪点的未知护卫舰（点击无效），随后静默淡出。

---

#### 效果 4：星图虚假绿点与噪点消散粒子（Stage 2 起触发，`STRESS ≥ 11`）
* **生成规则**：每 `5 ~ 8` 天在玩家当前所在星系视野边缘（距旗舰 `750 ~ 1,100` 单位）生成一个高价值诱惑假节点——使用完全真实的探索绿点图标与诱人标签（如 `未开发富饶类地行星 [危险度 75%]`、`完好原初纳米锻炉残骸`、`免费高纯铅盐补给站`）。
* **靠近消散机制**：
  1. 当玩家兴冲冲操纵舰队抵近至半径 **`dist < 180px`** 时，不弹任何交互窗口；
  2. 该节点瞬间触发 `phantom_node_dissolve.gdshader` + `GPUParticles2D` 噪点消散动效（持续 **`0.85s`**）：
     * `0.00s ~ 0.15s`：翠绿/电青高亮图标沿水平方向发生 `6px` 静态雪花切片撕裂，色相瞬褪为苍白冷灰 `#CBD2D9`；
     * `0.15s ~ 0.85s`：通过噪声溶解阈值（`dissolve_progress: 0.0 -> 1.0`）崩解为 **120 ~ 180 颗极细 `1~2px` 灰白/淡紫噪点微粒**，无重力缓慢向星图深处飘散并淡出；
     * **音效**：伴随一段极轻、持续 `0.4s` 的白噪声骤停与空洞深空风声，不扣血但额外触发 `STRESS +0.5`（心理落差拉满）。
* **反制联动**：若队伍中有 **莱纳斯·维尔**，在虚假绿点生成的 **3 秒后**，其图标自动从翠绿褪为带删除线的冷灰标签 `[折射幻象 // 莱纳斯已标记]`，免去玩家白跑一趟。

---

#### 效果 5：物品名称 / 资产栏 `0.5s` 替换闪烁（Stage 2 ~ Stage 3，`STRESS ≥ 11`）
* **触发场景**：港口商品交易列表、货舱清单、舰队船员/余额状态栏。
* **替换词池**：
  * 商品名瞬时替换池：`["眼球", "时间", "体温", "未完成的梦", "昨天", "你自己的名字"]`；
  * 顶栏状态瞬时篡改（`STRESS ≥ 16`）：`船员: 312/340` → `船员: -1/340`；`剩余补给: 18 天` → `剩余理智: 7 天`；`CR: 148,500` → `CR: -45,000`。
* **精准时序动效（总时长严格锁定 `0.50s`）**：
  * `t = 0.00s`：原文本零过渡切换为诡异文本，局部 Label 材质触发 `0.05s` 水平 `3px` RGB 错位脉冲，字色由 `#DCE3EC` 微妙偏移为苍白淡金 `#DEC274`；
  * `t = 0.05s ~ 0.45s`：诡异文本完全静止清晰显示（**严禁乱抖乱闪导致看不清字！越清晰冷静越瘆人**）；
  * `t = 0.45s ~ 0.50s`：再次闪过 `0.05s` 水平微错位，彻底恢复为真实商品名/数值，冷却至少 `45` 秒内不再在同一行复发。
* **`M3-3C` 特殊关卡模式**：在苍白潮汐星域进入“机械打字机纯文本纸带终端（`ui_frame_typewriter_tape`）”后，强制绕过所有图形 UI 欺骗管线，直接从底层数据源以等宽荧光绿字渲染 100% 真实数值。

---

#### 效果 6：通讯肖像眨眼紫金星环叠层遮罩（Stage 3，`STRESS ≥ 16`）
如何让一张静态的 `512x512` 电影级写实人物肖像在对话中途产生令人头皮发麻的“眨眼紫金星环”异变？无需为几十位 NPC 逐帧手绘动画，采用 **UV 眼部锚点数据 + `portrait_eldritch_blink.gdshader` 单着色器方案**即可零成本通吃全游戏全部肖像！

* **数据准备（每张肖像在元数据 JSON 中仅需标注 3 个浮点值）**：
  ```json
  { "eye_left_uv": [0.41, 0.34], "eye_right_uv": [0.59, 0.34], "eye_radius_uv": 0.028 }
  ```
* **眨眼 + 星环时序动画曲线（总计 `0.42s`）**：
  1. `0.00s ~ 0.08s`：沿 `eye_left_uv` 与 `eye_right_uv` 的椭圆形眼睑遮罩迅速自上而下闭合压暗（模拟逼真写实微眨眼）；
  2. `0.08s ~ 0.14s`：眼睑重新睁开——在睁开的一刹那，`ring_intensity` 跃升至 **`0.92`**，瞳孔中央叠加一枚极细（`1.2px` 等效线宽）、缓慢顺时针旋转的**双同心紫金色几何星环（内环 `#DEC274` 淡金，外环 `#7B42BC` 深渊紫 + 微弱 HDR `1.4` 辉光）**；
  3. `0.14s ~ 0.34s`：星环清晰停留 `0.20s`；
  4. `0.34s ~ 0.42s`：星环悄然隐退回正常写实瞳孔，NPC 对话语气没有任何变化。
* **核心 Shader 实现参考（`portrait_eldritch_blink.gdshader`）**：
  ```glsl
  shader_type canvas_item;

  uniform vec2 eye_left_uv = vec2(0.41, 0.34);
  uniform vec2 eye_right_uv = vec2(0.59, 0.34);
  uniform float eye_radius = 0.026;
  uniform float blink_close : hint_range(0.0, 1.0) = 0.0;     // 眨眼闭合进度
  uniform float ring_alpha : hint_range(0.0, 1.0) = 0.0;      // 紫金星环显现度
  uniform vec3 gold_col = vec3(0.87, 0.76, 0.45);             // #DEC274
  uniform vec3 violet_col = vec3(0.48, 0.26, 0.74);           // #7B42BC

  float draw_eye_ring(vec2 uv, vec2 center, float r) {
      vec2 d = uv - center;
      float len = length(d);
      float angle = atan(d.y, d.x) + TIME * 2.4;
      // 主细金环 + 4 处极细几何星芒缺口
      float outer_ring = smoothstep(0.0028, 0.0005, abs(len - r * 0.68));
      float inner_ring = smoothstep(0.0022, 0.0004, abs(len - r * 0.36));
      float spokes = smoothstep(0.92, 0.99, abs(cos(angle * 2.0))) * smoothstep(r * 0.72, r * 0.34, len);
      return clamp(outer_ring + inner_ring * 0.85 + spokes * 0.5, 0.0, 1.0);
  }

  void fragment() {
      vec4 base = texture(TEXTURE, UV);
      vec3 col = base.rgb;

      // 1. 极克制的双椭圆眨眼暗化
      for (int i = 0; i < 2; i++) {
          vec2 c = (i == 0) ? eye_left_uv : eye_right_uv;
          vec2 rel = (UV - c) / vec2(eye_radius * 1.45, eye_radius * 0.85);
          float in_eye = 1.0 - smoothstep(0.75, 1.0, length(rel));
          float lid_line = step(rel.y, -1.0 + blink_close * 2.05);
          col = mix(col, col * 0.14, in_eye * lid_line * blink_close);

          // 2. 睁眼瞬间叠加紫金星环
          if (ring_alpha > 0.001) {
              float ring = draw_eye_ring(UV, c, eye_radius);
              vec3 eldritch = mix(violet_col, gold_col, ring) * 1.45;
              col = mix(col, eldritch, ring * ring_alpha * (1.0 - blink_close));
          }
      }
      COLOR = vec4(col, base.a);
  }
  ```
* **`M3-3C` 双格雷无线电危机专属区分**：假格雷头像固定带有持续 `ring_alpha = 0.25` 的静态左眼紫金微反光、对话时不播放背景“咚、咚、咚”敲舱壁音效，细心玩家可凭视觉与习惯一眼识破！

---

#### 效果 7：撤退按钮瞬变“留下来”（Stage 3，`STRESS ≥ 16`）
* **触发点**：战斗 HUD 右下角 `[撤退]` 按钮、港口休整/离港 `[离开]` 按钮、高危探索节点 `[中止并撤回]` 选项。
* **动效规范**：
  1. 当 `STRESS ≥ 16` 且玩家鼠标移入按钮（Hover，概率 `18%`）或按下按钮的瞬间（Press，概率 `35%`）：
  2. 按钮文本瞬间替换为 **`留下来`**（字距拉开至 `+4px`，字色转为病态淡金 `#DEC274`，边框 `StyleBox` 切为 `1px` 深渊紫 `#7B42BC` + 微光脉冲），持续 **`0.28s`**；
  3. **`0.28s` 后自动复原，且玩家原本的撤退点击指令 100% 正常生效**（绝不卡死操作，只在按下那一刻把寒意直刺玩家脊背！）；
  4. **特殊硬机制例外**：若旗舰触发三阶 E-Mod **`EMOD_SEVENTH_LOOP_PHANTOM`（第七轮回残影分身）**，则撤退按钮按机制永久置灰锁定为 **`已完成闭环`** 直到本场战斗分出胜负。

---

### 3.3 结局 C【视界共鸣 / 苍白飞升】永久 UI 紫金几何主题蜕变规范

当玩家在第四幕 `M4-2` 路线 C 控制台拉下第 12 根 `[COGNITIVE DAMPENER OFF]` 总闸时，客户端执行**不可逆的永久全局 UI 主题切换**（同步写入存档 `world_state.ending_c_ui_ascended = true`，进入通关后沙盒永久生效！）。

#### 1. 水银融化全屏 UI 蜕变转场（`ui_mercury_morph.gdshader`，时长 `3.6s`）
* **视觉过程**：
  * `0.0s ~ 1.2s`：所有冷硬工业面板边框（`#3A424D`）与猩红警报灯（`#D63232`）从屏幕中心奇点位置向外泛起液态银紫波纹，锐利直角与铆钉纹理沿噪声等高线像受热的水银般液化流动；
  * `1.2s ~ 2.4s`：水银波前掠过处，全局 Godot `Theme` 原子化切换为 `res://assets/themes/sunken_meridian_ascended_c.tres`，九宫格底板无缝替换为 `ui_frame_ascended_c.png`；
  * `2.4s ~ 3.6s`：星图背景与面板角落浮现极细、缓慢旋转的**紫金色同心天文星环线**，工业警报音完全消融为宏大温暖的非人弦乐和声。

#### 2. 工业主题 vs. 结局 C 紫金几何主题 Color Token 全映射表

| UI 语义槽位 | 原工业主题（Industrial） | 结局 C 飞升主题（Ascended C） | 细节变化说明 |
| :--- | :---: | :---: | :--- |
| **主底板 (`bg_void_steel`)** | `#0B0D10` | `#09070F` | 转为深邃黑曜石镜面微透底 |
| **次级表面 (`surface_dark_iron`)** | `#15191F` | `#141021` | 暗紫黑绒面石质光泽 |
| **主结构框 (`border_oxidized_steel`)** | `#3A424D`（拉丝钢） | `#C9AD66`（极细淡金几何线） | 铆钉消失，四角替换为同心星环弧标 |
| **主强调色 (`accent_sonar_amber`)** | `#E3A23C`（琥珀） | `#E6C875`（星环耀金） | 所有仪表刻度转为精密金线 |
| **护盾/焦点 (`accent_telemetry_cyan`)** | `#5CE6FF`（电青） | `#A270FF`（共鸣浅紫） | 护盾与导航线化作温润紫金光带 |
| **警告/危险 (`status_warning_crimson`)** | `#D63232`（警报猩红） | `#E6C875`（平静苍金） | **全 UI 不再出现任何焦躁红灯**——一切痛苦与恐慌已被“安抚” |
| **压力槽标题 (`STRESS`)** | `认知压力 STRESS 0..20` | `共鸣和谐 HARMONY ∞` | 压力条不再触发恐慌或负面故障，常驻缓缓呼吸的紫金星环刻度 |
| **常规字体风格** | 思源黑体 + JetBrains Mono | 思源宋体（宽字距）+ 细等宽体 | 整体观感从“潜艇求生仪表”升华成“永恒非人星殿铭文” |

---

## 第四部分：Codex 资产生成与 Godot 集成验收清单（UI/Icon 专项 QA）

每批由 Codex 生成并导入 `res://assets/ui/` 的图标与面板，必须通过以下 5 项自动化/人工 QA 检查后方可合入主分支：
1. **分辨率与留白检查**：全部 `66` 枚图标导出精确 `128x128` PNG（3 把密钥另存 `256x256`），四周 `12%` 深黑钢底板边距完整无裁切，视觉重心完全居中。
2. **缩略清晰度盲测**：将图标缩小至实战真实显示尺寸（`48x48` 货舱格与 `36x36` 军官特质栏）检视——轮廓剪影、派系色与 E-Mod 一/二/三阶边角标识必须一眼可辨，无糊成一团的噪点。
3. **九宫格拉伸无变形测试**：5 套 `512x512` 九宫格面板在 Godot 中拉伸至 `300x120` 弹窗、`1280x720` 全屏星港、以及 `280x900` 侧边抽屉时，四角倒角与铆钉/星环绝不发生像素拉丝变形。
4. **UI 欺骗压测**：将 `STRESS` 调试滑条依次拖至 `0 / 8 / 13 / 18 / 20`，连续操作 5 分钟确认：无一例误遮挡文字、无一例吞掉撤退/点击输入、莱纳斯与人类末代镇魂锚反制 Flag 均能精准拦截假信号。
5. **结局 C 主题切换回归测试**：触发 `ending_c_theme_morph_started` 后遍历星图、战斗 HUD、货舱、港口、军官与殖民地全部 7 大界面，确认 100% 控件无缝读取紫金几何主题，无残留刺眼红字或错位黑框。
