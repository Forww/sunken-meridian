shader_type canvas_item;
render_mode unshaded;

// 相机视差与视口参数（由 BattleBackdropController 每帧同步）
uniform vec2 camera_offset = vec2(0.0, 0.0);
uniform float camera_zoom = 1.0;
uniform vec2 viewport_size = vec2(1920.0, 1080.0);

// 星系色调参数（线性色彩空间，支持星系预设之间实时丝滑插值）
uniform vec3 bg_base_color = vec3(0.015, 0.018, 0.028);
uniform vec3 nebula_primary_color = vec3(0.11, 0.06, 0.18);
uniform vec3 nebula_secondary_color = vec3(0.03, 0.09, 0.12);
uniform vec3 nebula_highlight_color = vec3(0.28, 0.21, 0.12);
uniform float nebula_density = 0.65;
uniform float nebula_flow_speed = 0.018;
uniform float star_brightness = 1.0;
uniform float pale_mist_mix = 0.0; // 苍白漂流层雾海混合权重

// 旋转矩阵消除网格轴向伪影
const mat2 FBM_ROT = mat2(vec2(0.80, 0.60), vec2(-0.60, 0.80));

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

vec2 hash22(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.xx + p3.yz) * p3.zy);
}

float value_noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);

	float a = hash21(i + vec2(0.0, 0.0));
	float b = hash21(i + vec2(1.0, 0.0));
	float c = hash21(i + vec2(0.0, 1.0));
	float d = hash21(i + vec2(1.0, 1.0));

	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

float fbm(vec2 p) {
	float value = 0.0;
	float amp = 0.5;
	for (int i = 0; i < 5; i++) {
		value += amp * value_noise(p);
		p = FBM_ROT * p * 2.03 + vec2(17.1, 31.7);
		amp *= 0.5;
	}
	return value;
}

// 细胞网格高精度写实星场（克制锐利，带黑体色温）
vec3 star_layer(vec2 uv, float scale, float density_threshold, float seed_offset) {
	vec2 gv = fract(uv * scale) - 0.5;
	vec2 id = floor(uv * scale);
	vec2 rnd = hash22(id + seed_offset);

	if (rnd.x < density_threshold) {
		return vec3(0.0);
	}

	vec2 star_pos = (rnd - 0.5) * 0.72;
	float d = length(gv - star_pos);

	// 极细星核 + 克制光晕
	float core = smoothstep(0.045, 0.004, d);
	float halo = smoothstep(0.16, 0.01, d) * 0.18;

	// 微妙的物理星光闪烁（绝不刺眼）
	float twinkle = 0.82 + 0.18 * sin(TIME * (1.2 + rnd.y * 2.4) + rnd.x * 62.83);
	float size_weight = mix(0.35, 1.35, pow(fract(rnd.x * 19.7), 3.0));

	// 真实恒星色温分布：冷蓝白 / 苍白 / 淡琥珀
	float temp = fract(rnd.y * 13.37);
	vec3 star_col = mix(
		vec3(0.72, 0.84, 1.0),
		mix(vec3(0.95, 0.96, 0.98), vec3(1.0, 0.82, 0.62), smoothstep(0.55, 0.95, temp)),
		smoothstep(0.15, 0.75, temp)
	);

	return star_col * (core + halo) * twinkle * size_weight;
}

void fragment() {
	float aspect = viewport_size.x / max(viewport_size.y, 1.0);
	vec2 centered_uv = (UV - 0.5) * vec2(aspect, 1.0);

	// 轻微响应镜头缩放，让拉远视角时感到宇宙更辽阔
	float zoom_factor = mix(1.0, 1.0 / max(camera_zoom, 0.25), 0.18);
	vec2 world_uv = centered_uv * zoom_factor;

	// 1. 域扭曲深空星云（Domain Warping：丝绒暗尘质感，严格控制低明度不抢战舰视线）
	vec2 neb_uv = world_uv * 1.45 + camera_offset * 0.000018;
	float t = TIME * nebula_flow_speed;

	vec2 warp_q = vec2(
		fbm(neb_uv + vec2(0.0, t * 0.7)),
		fbm(neb_uv + vec2(5.2, -t * 0.5))
	);
	vec2 warp_r = vec2(
		fbm(neb_uv + 2.4 * warp_q + vec2(1.7, 9.2) + t * 0.4),
		fbm(neb_uv + 2.4 * warp_q + vec2(8.3, 2.8) - t * 0.35)
	);
	float n_main = fbm(neb_uv + 1.85 * warp_r);
	float n_dust = fbm(world_uv * 2.8 + camera_offset * 0.000032 - vec2(t * 0.6, t * 0.25));

	vec3 col = bg_base_color;

	// 叠加低饱和深空星云与暗尘通道
	float cloud_mask = smoothstep(0.28, 0.86, n_main) * nebula_density;
	vec3 neb_mix = mix(nebula_primary_color, nebula_secondary_color, clamp(warp_q.x * 1.25, 0.0, 1.0));
	neb_mix = mix(neb_mix, nebula_highlight_color, smoothstep(0.62, 0.92, warp_r.y) * 0.45);
	col += neb_mix * cloud_mask * 0.72;

	// 暗物质吸收尘带（制造电影级宇宙纵深对比）
	float dark_rift = smoothstep(0.45, 0.82, n_dust);
	col *= mix(1.0, 0.48, dark_rift * 0.65);

	// 2. 三层不同视差的深空繁星（苍白风暴模式下被厚重迷雾部分遮蔽）
	float star_vis = star_brightness * mix(1.0, 0.22, pale_mist_mix);
	vec3 stars = vec3(0.0);
	stars += star_layer(world_uv + camera_offset * 0.000007, 16.0, 0.76, 1.3) * 0.55;
	stars += star_layer(world_uv + camera_offset * 0.000014, 28.0, 0.82, 7.9) * 0.85;
	stars += star_layer(world_uv + camera_offset * 0.000024, 46.0, 0.89, 23.1) * 1.15;

	// 星云暗尘微微遮挡远星，增强真实感
	col += stars * star_vis * mix(1.0, 0.45, dark_rift);

	// 3. 苍白漂流层额外雾海层次（仅在苍白风暴预设下显现）
	if (pale_mist_mix > 0.005) {
		vec2 mist_uv = world_uv * 2.1 + camera_offset * 0.000055 + vec2(TIME * 0.035, -TIME * 0.02);
		float mist_a = fbm(mist_uv + warp_r * 1.3);
		float mist_b = fbm(mist_uv * 1.8 - vec2(TIME * 0.05, TIME * 0.025));
		vec3 pale_col = mix(vec3(0.08, 0.095, 0.12), vec3(0.24, 0.27, 0.32), smoothstep(0.30, 0.85, mist_a));
		pale_col += vec3(0.10, 0.08, 0.16) * smoothstep(0.55, 0.90, mist_b) * 0.5;
		col = mix(col, pale_col, pale_mist_mix * 0.82);
	}

	// 4. 极其微弱的径向宇宙边界压暗，聚焦战场中央
	float radial_dim = smoothstep(1.35, 0.25, length(centered_uv));
	col *= mix(0.74, 1.0, radial_dim);

	COLOR = vec4(col, 1.0);
}
