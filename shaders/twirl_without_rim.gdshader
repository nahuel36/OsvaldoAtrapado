
shader_type canvas_item;

uniform sampler2D screen_texture :
    hint_screen_texture, repeat_disable;

uniform vec2 swirl_centers[3];
uniform int swirl_count = 0;

uniform vec2 viewport_size = vec2(1152.0, 648.0);

uniform float swirl_radius = 300.0;
uniform float twist_strength = 8.0;

uniform float effect_amount :
    hint_range(0.0, 1.0) = 1.0;

vec2 apply_swirl(vec2 pos, vec2 center) {
    vec2 delta = pos - center;
    float dist = length(delta);

    // Si está fuera del radio, no deformamos.
    if (dist >= swirl_radius) {
        return pos;
    }

    float radial_mask = 1.0 - smoothstep(
        0.0, swirl_radius, dist
    );

    float angle = atan(delta.y, delta.x);

    float twist = twist_strength
        * radial_mask
        * effect_amount;

    float distorted_angle = angle + twist;

    return center + vec2(
        cos(distorted_angle),
        sin(distorted_angle)
    ) * dist;
}

void fragment() {
    vec2 screen_pos = SCREEN_UV * viewport_size;
    vec2 distorted_pos = screen_pos;

    // Aplicamos la distorsión de cada portal activo.
    for (int i = 0; i < 3; i++) {
        if (i < swirl_count) {
            vec2 center_pos =
                swirl_centers[i] * viewport_size;

            distorted_pos = apply_swirl(
                distorted_pos,
                center_pos
            );
        }
    }

    vec2 distorted_uv = distorted_pos / viewport_size;

    COLOR = texture(screen_texture, distorted_uv);
}
