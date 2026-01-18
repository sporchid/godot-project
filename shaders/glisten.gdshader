shader_type canvas_item;

uniform float radius : hint_range(0.0, 500.0) = 200.0;
uniform vec4 light_color : source_color = vec4(1.0, 0.9, 0.7, 1.0);
uniform float glisten_intensity : hint_range(0.0, 1.0) = 0.3;
uniform float glisten_speed : hint_range(0.0, 5.0) = 2.0;
uniform float noise_scale : hint_range(0.0, 10.0) = 5.0;
uniform float opacity : hint_range(0.0, 1.0) = 1.0;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;


void fragment() {
	vec2 light_pos = vec2(0.5);
	vec2 uv = UV - light_pos;
	
	float dist = length(uv) * radius;
	float attenuation = smoothstep(radius, 0.0, dist);
	
	float edge_fade = smoothstep(0.5, 0.2, max(abs(uv.x), abs(uv.y)));
	
	vec4 screen_tex = texture(SCREEN_TEXTURE, SCREEN_UV);
	float shadow = screen_tex.a;
	
	float noise = sin(TIME * glisten_speed + uv.x * noise_scale + uv.y * noise_scale);
	noise = (noise * 0.5) + 0.5;
	
	float glisten = noise * (glisten_intensity * 0.1) * attenuation;
	
	vec4 final_color = light_color * ((attenuation * shadow) + glisten);
	
	final_color.a *= opacity * edge_fade;
	
	COLOR = final_color;
}
