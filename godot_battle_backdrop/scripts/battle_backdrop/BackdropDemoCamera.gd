extends Node2D

## 动态战斗场景独立预览控制器
## 快捷键：
## [1 / 2 / 3] 实时平滑切换三大星系视觉预设（黑礁日蚀 / 铁誓灯塔 / 苍白风暴）
## [WASD / 方向键] 惯性巡航体验多层视差   [鼠标滚轮] 战斗镜头缩放 (0.4x ~ 1.6x)
## [Space / 左键点击] 模拟巨舰殉爆引力冲击波 + 环境炮火闪光 + 镜头微震
## [ [ / ] ] 实时调节认知压力 STRESS (0 ~ 20)
## [G] 开关微弱战场参考网格   [M] 开关自动电影巡航   [H] 隐藏/显示终端 HUD

@onready var backdrop: BattleBackdropController = $BattleBackdrop
@onready var camera: Camera2D = $PreviewCamera

var _velocity: Vector2 = Vector2.ZERO
var _target_zoom: float = 1.0
var _auto_cruise: bool = true
var _cruise_time: float = 0.0
var _stress: float = 2.0
var _trauma: float = 0.0
var _show_grid: bool = true
var _rng := RandomNumberGenerator.new()

# 极简宇航终端 HUD（严格遵循 art_direction_godot.md 色板）
var _hud_layer: CanvasLayer
var _hud_panel: PanelContainer
var _lbl_title: Label
var _lbl_meta: Label
var _lbl_help: Label
var _grid_node: Node2D


func _ready() -> void:
	_rng.randomize()
	backdrop.bind_camera(camera)
	backdrop.set_stress_value(_stress)
	backdrop.preset_changed.connect(_on_preset_changed)

	_build_reference_grid()
	_build_terminal_hud()
	if backdrop.target_preset != null:
		_on_preset_changed(backdrop.target_preset)


func _build_reference_grid() -> void:
	_grid_node = Node2D.new()
	_grid_node.name = "TacticalReferenceGrid"
	_grid_node.z_index = 1
	_grid_node.draw.connect(_draw_tactical_grid)
	add_child(_grid_node)


func _draw_tactical_grid() -> void:
	if not _show_grid:
		return
	var step: float = 400.0
	var half_extent: float = 4000.0
	var grid_col := Color(0.36, 0.56, 0.68, 0.055)
	var axis_col := Color(0.42, 0.72, 0.86, 0.11)

	var x: float = -half_extent
	while x <= half_extent:
		var c := axis_col if is_zero_approx(x) else grid_col
		_grid_node.draw_line(Vector2(x, -half_extent), Vector2(x, half_extent), c, 1.0)
		x += step

	var y: float = -half_extent
	while y <= half_extent:
		var c := axis_col if is_zero_approx(y) else grid_col
		_grid_node.draw_line(Vector2(-half_extent, y), Vector2(half_extent, y), c, 1.0)
		y += step


func _build_terminal_hud() -> void:
	_hud_layer = CanvasLayer.new()
	_hud_layer.name = "PreviewTerminalHUD"
	_hud_layer.layer = 100
	add_child(_hud_layer)

	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_TOP_LEFT)
	margin.offset_left = 20.0
	margin.offset_top = 18.0
	_hud_layer.add_child(margin)

	_hud_panel = PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.039, 0.051, 0.071, 0.88) # #0A0D12
	style.border_color = Color(0.169, 0.208, 0.251, 1.0) # #2B3540
	style.set_border_width_all(1)
	style.content_margin_left = 16.0
	style.content_margin_right = 16.0
	style.content_margin_top = 12.0
	style.content_margin_bottom = 12.0
	_hud_panel.add_theme_stylebox_override("panel", style)
	margin.add_child(_hud_panel)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 6)
	_hud_panel.add_child(vbox)

	_lbl_title = Label.new()
	_lbl_title.add_theme_color_override("font_color", Color(0.847, 0.871, 0.902)) # #D8DEE6
	_lbl_title.add_theme_font_size_override("font_size", 18)
	vbox.add_child(_lbl_title)

	_lbl_meta = Label.new()
	_lbl_meta.add_theme_color_override("font_color", Color(0.361, 0.902, 1.0)) # #5CE6FF
	_lbl_meta.add_theme_font_size_override("font_size", 13)
	vbox.add_child(_lbl_meta)

	_lbl_help = Label.new()
	_lbl_help.add_theme_color_override("font_color", Color(0.494, 0.545, 0.600)) # #7E8B99
	_lbl_help.add_theme_font_size_override("font_size", 12)
	_lbl_help.text = "[1] 黑礁日蚀   [2] 铁誓灯塔   [3] 苍白风暴\n[WASD] 惯性巡航   [滚轮] 缩放   [左键/Space] 模拟巨舰殉爆冲击波\n[ [ / ] ] 调节认知压力 STRESS   [G] 网格   [M] 自动巡航   [H] 隐藏UI"
	vbox.add_child(_lbl_help)


func _on_preset_changed(preset: StarSystemPreset) -> void:
	if _lbl_title != null:
		_lbl_title.text = "SUNKEN MERIDIAN // " + preset.display_name


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1:
				backdrop.set_system_preset(StarSystemPreset.PresetType.BLACK_REEF_ECLIPSE)
			KEY_2:
				backdrop.set_system_preset(StarSystemPreset.PresetType.IRONCLAD_BEACON)
			KEY_3:
				backdrop.set_system_preset(StarSystemPreset.PresetType.PALE_DRIFT_STORM)
			KEY_SPACE:
				_trigger_demo_explosion(camera.global_position + Vector2(_rng.randf_range(-280.0, 280.0), _rng.randf_range(-160.0, 160.0)))
			KEY_BRACKETLEFT:
				_stress = maxf(0.0, _stress - 2.0)
				backdrop.set_stress_value(_stress)
			KEY_BRACKETRIGHT:
				_stress = minf(20.0, _stress + 2.0)
				backdrop.set_stress_value(_stress)
			KEY_G:
				_show_grid = not _show_grid
				_grid_node.queue_redraw()
			KEY_M:
				_auto_cruise = not _auto_cruise
			KEY_H:
				_hud_layer.visible = not _hud_layer.visible

	elif event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_target_zoom = clampf(_target_zoom * 1.12, 0.40, 1.60)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_target_zoom = clampf(_target_zoom / 1.12, 0.40, 1.60)
		elif event.button_index == MOUSE_BUTTON_LEFT:
			_trigger_demo_explosion(get_global_mouse_position())


func _trigger_demo_explosion(world_pos: Vector2) -> void:
	var col := Color(1.0, 0.68, 0.34)
	if backdrop.target_preset != null and backdrop.target_preset.id == StarSystemPreset.PresetType.BLACK_REEF_ECLIPSE:
		col = Color(0.76, 0.54, 1.0)
	elif backdrop.target_preset != null and backdrop.target_preset.id == StarSystemPreset.PresetType.PALE_DRIFT_STORM:
		col = Color(0.56, 0.85, 1.0)

	backdrop.trigger_shockwave_at_world_pos(world_pos, col, 0.036)
	_trauma = minf(1.0, _trauma + 0.65)


func _process(delta: float) -> void:
	var input_dir := Vector2.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		input_dir.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		input_dir.y += 1.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		input_dir.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		input_dir.x += 1.0

	if input_dir.length_squared() > 0.01:
		_auto_cruise = false
		_velocity = _velocity.lerp(input_dir.normalized() * 520.0 / maxf(camera.zoom.x, 0.4), clampf(delta * 4.5, 0.0, 1.0))
	elif _auto_cruise:
		# 默认缓慢优雅的星海巡航，打开场景即呈现鲜活流畅的深空动态纵深
		_cruise_time += delta
		var cruise_vel := Vector2(cos(_cruise_time * 0.17) * 95.0 + 42.0, sin(_cruise_time * 0.13) * 58.0)
		_velocity = _velocity.lerp(cruise_vel, clampf(delta * 2.0, 0.0, 1.0))
	else:
		_velocity = _velocity.lerp(Vector2.ZERO, clampf(delta * 3.0, 0.0, 1.0))

	camera.position += _velocity * delta
	var cur_zoom: float = lerpf(camera.zoom.x, _target_zoom, clampf(delta * 8.0, 0.0, 1.0))
	camera.zoom = Vector2(cur_zoom, cur_zoom)

	# Trauma^2 指数震动反馈
	if _trauma > 0.001:
		_trauma = maxf(0.0, _trauma - delta * 1.8)
		var shake: float = _trauma * _trauma * 18.0
		camera.offset = Vector2(_rng.randf_range(-shake, shake), _rng.randf_range(-shake, shake))
	else:
		camera.offset = Vector2.ZERO

	# 更新终端 HUD 状态
	if _lbl_meta != null and backdrop.target_preset != null:
		var mode_str := "AUTO-CRUISE" if _auto_cruise else "MANUAL"
		_lbl_meta.text = "%s  |  POS:(%d, %d)  ZOOM:%.2fx  STRESS:%d/20  [%s]" % [
			backdrop.target_preset.sector_code,
			int(camera.position.x),
			int(camera.position.y),
			cur_zoom,
			int(round(_stress)),
			mode_str,
		]
