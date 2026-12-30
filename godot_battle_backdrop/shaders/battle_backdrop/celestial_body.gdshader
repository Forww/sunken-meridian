shader_type canvas_item;
render_mode unshaded;

// 相机同步参数
uniform vec2 camera_offset = vec2(0.0, 0.0);
uniform float camera_zoom = 1.0;
uniform vec2 viewport_size = vec2(1920.0, 1080.0);

// 三大星系风格平滑权重：x=黑礁日蚀, y=铁誓灯塔, z=苍白风暴
uniform vec3 preset_weights = vec3(1.0, 0.0, 0.0);
uniform float beacon_pulse_speed = 1.25;
uniform float anomaly_intensity = 1.0;

const mat2 ROT2 = mat2(vec2(0.80, 0.60), vec2(-0.60, 0.80));

float hash21(vec2 p) {
	p = fract(p * vec2(234.34, 435.345));
	p += dot(p, p + 34.23);
	return fract(p.x * p.y);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);
	return mix(
		mix(hash21(i), hash21(i + vec2(1.0, 0.0)), u.x),
		mix(hash21(i + vec2(0.0, 1.0)), hash21(i + vec2(1.0, 1.0)), u.x),
		u.y
	);
}

float fbm4(vec2 p) {
	float v = 0.0;
	float a = 0.5;
	for (int i = 0; i < 4; i++) {
		v += a * noise(p);
		p = ROT2 * p * 2.05 + vec2(9.1, 14.3);
		a *= 0.5;
	}
	return v;
}

// =========================================================================
// 风格 1：黑礁日蚀 —— 紫黑色垂死奇点、旋转吸积盘与冷冽暗金光子环
// =========================================================================
vec4 render_black_reef_eclipse(vec2 uv) {
	vec2 center = vec2(0.36, -0.14) - camera_offset * 0.000042;
	vec2 p = uv - center;
	float r = length(p);

	vec3 col = vec3(0.0);
	float alpha = 0.0;

	// 倾斜的旋转吸积盘（椭圆透视投影）
	float tilt = -0.34;
	mat2 rot_disk = mat2(vec2(cos(tilt), -sin(tilt)), vec2(sin(tilt), cos(tilt)));
	vec2 dp = rot_disk * p;
	vec2 disk_space = vec2(dp.x, dp.y * 3.85);
	float dr = length(disk_space);
	float angle = atan(disk_space.y, disk_space.x);

	// 螺旋流动等离子吸积环
	float swirl = fbm4(vec2(angle * 2.6 + dr * 9.0 - TIME * 0.42, dr * 7.5 - TIME * 0.12));
	float swirl_fine = fbm4(vec2(angle * 5.0 - TIME * 0.65, dr * 16.0));
	float disk_ring = smoothstep(0.115, 0.17, dr) * smoothstep(0.58, 0.19, dr);
	float disk_band = disk_ring * (0.45 + 0.75 * swirl) * (0.65 + 0.35 * swirl_fine);

	// 吸积盘色彩：内核病态暗金 -> 中段深渊紫 -> 外缘冷靛灰
	vec3 disk_col = mix(vec3(1.15, 0.86, 0.48), vec3(0.54, 0.24, 0.82), smoothstep(0.15, 0.36, dr));
	disk_col = mix(disk_col, vec3(0.14, 0.20, 0.30), smoothstep(0.34, 0.54, dr));

	// 引力透镜上下弯曲光弧（模拟黑洞背部吸积盘被空间弯折）
	float lens_halo = exp(-abs(r - 0.145) * 32.0) * (0.65 + 0.35 * fbm4(vec2(atan(p.y, p.x) * 3.0 + TIME * 0.2, r * 10.0)));
	vec3 photon_ring_col = mix(vec3(1.35, 1.05, 0.62), vec3(0.68, 0.36, 1.05), 0.45);

	// 外层微弱日冕紫雾
	float corona = exp(-r * 3.6) * (0.5 + 0.5 * fbm4(p * 4.5 + vec2(TIME * 0.04, -TIME * 0.03)));
	vec3 corona_col = vec3(0.22, 0.10, 0.36) * corona * 0.85;

	// 吸积盘前半段（遮在黑洞前景）与后半段遮挡逻辑
	float event_horizon = smoothstep(0.132, 0.124, r);
	float front_disk_mask = smoothstep(-0.02, 0.05, dp.y);

	col += corona_col;
	col += disk_col * disk_band * 1.15 * mix(1.0 - event_horizon, 1.0, front_disk_mask);
	col += photon_ring_col * lens_halo * 1.35 * anomaly_intensity;

	// 事件视界内部死黑吞光
	float black_core_alpha = event_horizon * (1.0 - front_disk_mask * disk_band * 0.85);
	col = mix(col, vec3(0.005, 0.004, 0.008), black_core_alpha);

	alpha = clamp(max(black_core_alpha, max(disk_band * 0.9, max(lens_halo * 0.95, corona * 0.7))), 0.0, 1.0);
	return vec4(col, alpha);
}

// =========================================================================
// 风格 2：铁誓灯塔 —— 巨大铁矿行星暗面弧线 + 刺破深雾的一号认知灯塔光柱
// =========================================================================
vec4 render_ironclad_beacon(vec2 uv) {
	vec3 col = vec3(0.0);
	float alpha = 0.0;

	// 1. 左下角巨型暗灰铁矿行星弯弧
	vec2 planet_center = vec2(-0.62, 0.72) - camera_offset * 0.000048;
	float planet_radius = 0.76;
	vec2 pp = uv - planet_center;
	float pr = length(pp);

	if (pr < planet_radius + 0.16) {
		float sphere_mask = smoothstep(planet_radius + 0.004, planet_radius - 0.004, pr);
		vec2 norm_xy = pp / max(planet_radius, 0.001);
		float nz = sqrt(max(0.0, 1.0 - dot(norm_xy, norm_xy)));
		vec3 n = normalize(vec3(norm_xy, nz));
		vec3 light_dir = normalize(vec3(0.72, -0.58, 0.38));

		// 地表矿脉与铁锈地貌缓慢自转
		vec2 surf_uv = norm_xy * 3.8 + vec2(TIME * 0.0035, 0.0);
		float terrain = fbm4(surf_uv);
		float ndotl = max(dot(n, light_dir), 0.0);
		float terminator = smoothstep(0.0, 0.32, ndotl);

		vec3 day_col = mix(vec3(0.11, 0.13, 0.15), vec3(0.28, 0.31, 0.35), terrain);
		vec3 night_col = vec3(0.015, 0.018, 0.024);

		// 暗面极克制的重工业城市/铸造厂暖橘色微灯群
		float city_grid = smoothstep(0.76, 0.90, noise(surf_uv * 11.0)) * smoothstep(0.62, 0.85, terrain);
		vec3 city_lights = vec3(1.0, 0.56, 0.22) * city_grid * (1.0 - terminator) * 0.55;

		// 大气边缘冷蓝白菲涅尔散射
		float rim = pow(1.0 - nz, 3.8) * smoothstep(-0.15, 0.45, dot(n, light_dir));
		vec3 atmo_rim = vec3(0.45, 0.68, 0.92) * rim * 1.15;

		// 球体外侧大气薄辉
		float outer_atmo = exp(-max(pr - planet_radius, 0.0) * 26.0) * smoothstep(-0.2, 0.5, dot(normalize(pp), light_dir.xy));
		vec3 outer_col = vec3(0.32, 0.52, 0.78) * outer_atmo * (1.0 - sphere_mask) * 0.75;

		vec3 planet_col = mix(night_col, day_col, terminator) + city_lights + atmo_rim;
		col += planet_col * sphere_mask + outer_col;
		alpha = max(alpha, max(sphere_mask, outer_atmo * 0.65));
	}

	// 2. 右上方深空“一号认知灯塔”：冰白强光灯塔核心 + 旋转稳定光柱
	vec2 beacon_pos = vec2(0.42, -0.22) - camera_offset * 0.000055;
	vec2 bp = uv - beacon_pos;
	float br = length(bp);

	float pulse = 0.82 + 0.18 * sin(TIME * beacon_pulse_speed);
	float core_glare = exp(-br * 28.0) * 1.65 * pulse;
	float wide_aura = exp(-br * 5.2) * 0.32 * pulse;

	// 十字水平光学衍射拉丝（电影变形镜头质感）
	float anamorphic_flare = exp(-abs(bp.y) * 95.0) * exp(-abs(bp.x) * 3.8) * 0.95 * pulse;

	// 缓慢扫描深空的双锥体积光束
	float beam_angle = sin(TIME * 0.16) * 0.35 - 0.55;
	vec2 b_dir = vec2(cos(beam_angle), sin(beam_angle));
	float proj = dot(bp, b_dir);
	float perp = abs(bp.x * -b_dir.y + bp.y * b_dir.x);
	float cone_width = 0.015 + abs(proj) * 0.22;
	float beam = smoothstep(cone_width, 0.0, perp) * exp(-abs(proj) * 2.4) * 0.36 * pulse;

	vec3 beacon_col = vec3(0.84, 0.93, 1.0) * (core_glare + wide_aura + anamorphic_flare + beam);
	col += beacon_col;
	alpha = clamp(max(alpha, clamp(core_glare + wide_aura + anamorphic_flare * 0.8 + beam, 0.0, 1.0)), 0.0, 1.0);

	return vec4(col, alpha);
}

// =========================================================================
// 风格 3：苍白漂流边缘 —— 翻涌雾海深处的不可名状暗影与冷紫远雷 + 锚定刻度圈
// =========================================================================
vec4 render_pale_drift_storm(vec2 uv) {
	vec3 col = vec3(0.0);
	float alpha = 0.0;

	// 1. 深雾背后极缓游曳的巨大不可名状暗影（隐约环形巨影）
	vec2 shadow_center = vec2(0.18 + sin(TIME * 0.05) * 0.12, -0.08 + cos(TIME * 0.04) * 0.08) - camera_offset * 0.00003;
	vec2 sp = uv - shadow_center;
	float sr = length(sp);
	float dark_ring = exp(-abs(sr - 0.38) * 9.0) * (0.6 + 0.4 * fbm4(sp * 4.0 + TIME * 0.08));
	col = mix(col, vec3(0.02, 0.02, 0.035), dark_ring * 0.65);
	alpha = max(alpha, dark_ring * 0.55);

	// 2. 间歇性深雾内部冷紫雷暴闪光（点亮云团内部，克制不频闪）
	float storm_cycle = fract(TIME * 0.14);
	float flash_env = smoothstep(0.0, 0.02, storm_cycle) * smoothstep(0.11, 0.02, storm_cycle);
	float flash_seed = floor(TIME * 0.14);
	vec2 flash_pos = vec2(hash21(vec2(flash_seed, 1.7)) - 0.5, hash21(vec2(flash_seed, 9.3)) - 0.5) * vec2(1.2, 0.7);
	float f_dist = length(uv - flash_pos);
	float cloud_lit = fbm4((uv - flash_pos) * 5.0 + TIME * 0.12);
	float lightning_glow = exp(-f_dist * 4.2) * flash_env * (0.4 + 0.9 * cloud_lit) * 1.15;

	col += vec3(0.56, 0.42, 0.92) * lightning_glow;
	alpha = max(alpha, clamp(lightning_glow * 0.85, 0.0, 1.0));

	// 3. 视野外围“理性锚定气泡”极其细微的校准圆环（体现靠镇静铅盐维持的现实边界）
	float r_center = length(uv);
	float bubble_edge = exp(-abs(r_center - 0.46) * 140.0);
	float angle_tick = smoothstep(0.92, 0.98, abs(sin(atan(uv.y, uv.x) * 36.0)));
	float anchor_line = bubble_edge * (0.35 + 0.65 * angle_tick) * 0.35;

	col += vec3(0.42, 0.78, 0.90) * anchor_line;
	alpha = clamp(max(alpha, anchor_line), 0.0, 1.0);

	return vec4(col, alpha);
}

void fragment() {
	float aspect = viewport_size.x / max(viewport_size.y, 1.0);
	vec2 centered_uv = (UV - 0.5) * vec2(aspect, 1.0);
	float zoom_factor = mix(1.0, 1.0 / max(camera_zoom, 0.25), 0.12);
	vec2 uv = centered_uv * zoom_factor;

	vec4 out_col = vec4(0.0);

	if (preset_weights.x > 0.005) {
		vec4 c1 = render_black_reef_eclipse(uv);
		out_col += c1 * preset_weights.x;
	}
	if (preset_weights.y > 0.005) {
		vec4 c2 = render_ironclad_beacon(uv);
		out_col += c2 * preset_weights.y;
	}
	if (preset_weights.z > 0.005) {
		vec4 c3 = render_pale_drift_storm(uv);
		out_col += c3 * preset_weights.z;
	}

	COLOR = vec4(out_col.rgb, clamp(out_col.a, 0.0, 1.0));
}
