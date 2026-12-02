shader_type canvas_item;
render_mode unshaded, blend_add;

uniform float swirl_speed = 0.7;
uniform float swirl_strength = 2.0;
uniform float color_intensity = 1.5;
uniform float radius = 1.0;

void fragment() {
    // Coordinates centred around the light.
    vec2 p = (UV - vec2(0.5)) * 2.0;

    float r = length(p);
    float angle = atan(p.y, p.x);

    // Create a rotating, spiralling colour pattern.
    float phase = angle
        + r * swirl_strength
        - TIME * swirl_speed;

    float t = fract(phase / 6.28318);

    // Three-colour palette.
    vec3 teal   = vec3(0.0, 0.9, 0.75);
    vec3 blue   = vec3(0.05, 0.3, 1.0);
    vec3 purple = vec3(0.65, 0.1, 1.0);

    // Smoothly interpolate between colours.
    vec3 col;

    if (t < 0.333) {
        col = mix(teal, blue, smoothstep(0.0, 0.333, t));
    } else if (t < 0.666) {
        col = mix(blue, purple, smoothstep(0.333, 0.666, t));
    } else {
        col = mix(purple, teal, smoothstep(0.666, 1.0, t));
    }

    // Preserve the radial gradient's transparency.
    float falloff = COLOR.a;

    COLOR = vec4(col * color_intensity, falloff);
}