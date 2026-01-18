shader_type canvas_item;

uniform float time_factor : hint_range(0.0, 10.0) = 1.0;
uniform float size_factor : hint_range(0.1, 3.0) = 1.0;
uniform float fade_factor : hint_range(0.0, 1.0) = 0.2;


void fragment() {
	vec2 movement = vec2(sin(TIME * time_factor * UV.x), cos(TIME * time_factor * UV.y));
	
	movement *= sin(UV.x * 3.14) * cos(UV.y * 3.14);
	
	vec4 particle_color = vec4(1.0, 1.0, 1.0, 1.0 - fade_factor * length(movement));
	
	vec2 final_position = UV + movement * 0.1;
	
	particle_color.a *= smoothstep(0.3, 0.7, length(movement) * size_factor);
	
	COLOR = particle_color;
}

