shader_type canvas_item;

uniform float sway_intensity : hint_range(0.0, 50.0) = 5.0;
uniform float sway_speed : hint_range(0.0, 10.0) = 1.5;
uniform float sway_radius : hint_range(0.0, 1.0) = 0.4; // normalized radius
uniform vec2 sway_center = vec2(0.5, 0.0); // normalized (UV space)

// IMPORTANT: Use UV, never SCREEN_UV
void fragment() {
    vec2 uv = UV;

    // Distance from center in UV space (0-1)
    float dist = distance(uv, sway_center);

    // Smooth falloff: only sway pixels within radius
    float falloff = smoothstep(sway_radius, 0.0, dist);

    // Horizontal sway
    float sway = sin(TIME * sway_speed + uv.y * 8.0) * (sway_intensity / 100.0);

    // Apply only inside radius
    uv.x += sway * falloff;

    COLOR = texture(TEXTURE, uv);
}
