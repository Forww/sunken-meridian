# 《沉渊航路》Godot 4 动态战斗背景包 —— 使用与 Codex 集成指南

本目录是一个**零外部贴图依赖、纯程序化渲染**的 Godot 4 独立工程（也可直接将 `scenes/`、`scripts/`、`shaders/` 三个子目录整体拖入你的现有 Godot 4 项目中）。

## 1. 立刻独立预览
1. 将整个 `godot_battle_backdrop/` 文件夹拷贝到装有 Godot 4（推荐 4.3+，Forward+ 渲染器）的电脑上；
2. 在 Godot 项目管理器点击 **导入（Import）** 选中本目录内的 `project.godot`，打开后按 **`F5`** 即可直接运行动态宇宙战斗背景预览！
3. 预览交互快捷键：
   * **`1` / `2` / `3`**：实时平滑渐变切换三大星系风格预设：
     * `1`：**黑礁日蚀 · 盲环前哨**（紫黑奇点吸积盘 + 暗金光子环 + 中景断裂休眠星门）
     * `2`：**铁誓星系 · 一号灯塔防线**（暗面铁矿行星 + 冰白扫描光柱认知灯塔）
     * `3`：**苍白漂流层 · 超空间风暴边缘**（翻涌苍白雾海 + 深雾巨影 + 冷紫远雷 + 理性锚定刻度环）
   * **`WASD` / 方向键**：惯性漫游体验 5 层无限深空视差与太空冰尘速度感（默认开启缓慢自动电影巡航，按 `M` 切换）；
   * **`鼠标滚轮`**：`0.40x ~ 1.60x` 战斗战术无级缩放；
   * **`鼠标左键` / `Space`**：模拟远处巨舰殉爆，触发屏幕空间引力冲击波 + 镜头 Trauma 震动 + 瞬间照亮全屏星门冷边与微尘；
   * **`[` / `]`**：调节认知压力 `STRESS (0 ~ 20)` 实时体验克制级暗角/边缘色散/几何残影后处理；
   * **`G` / `H`**：分别开关参考战术网格与预览 HUD。

## 2. 一行代码集成进你的正式战斗主场景（给另一台电脑的 Codex）
1. 将 `scenes/battle_backdrop/`、`scripts/battle_backdrop/`、`shaders/battle_backdrop/` 复制到你的主 Godot 4 工程的对应路径下；
2. 确认你的主工程项目设置里开启了 **`rendering/viewport/hdr_2d = true`**（否则日蚀光子环和认知灯塔不会触发 HDR 电影辉光）；
3. 将 `res://scenes/battle_backdrop/BattleBackdrop.tscn` 实例化为战斗主场景的子节点，然后通过以下代码对接战斗系统与星系大地图：

```gdscript
@onready var backdrop: BattleBackdropController = $BattleBackdrop

func start_battle(system_preset: StarSystemPreset.PresetType, fleet_stress: float) -> void:
	backdrop.bind_camera($CombatCamera)
	backdrop.set_system_preset(system_preset, true)
	backdrop.set_stress_value(fleet_stress)

# 当巨舰殉爆或三曜折隙舰闪现时调用：
func on_ship_destroyed(world_pos: Vector2) -> void:
	backdrop.trigger_shockwave_at_world_pos(world_pos, Color(1.0, 0.68, 0.34), 0.036)

# 当大口径主炮齐射时调用（让背景星门与太空微尘闪现火光反射）：
func on_heavy_cannon_fired(world_pos: Vector2, muzzle_color: Color) -> void:
	backdrop.trigger_distant_battle_flash(world_pos, muzzle_color, 0.55)
```

## 3. 未来如何扩展更多星系风格（如守灯修会净烛星系 / 灰烬矿带）
只需在 `scripts/battle_backdrop/StarSystemPreset.gd` 的 `PresetType` 枚举中增加新星系条目并填好色彩、星云流速、恒星方向光参数，无需改动任何场景树结构。
