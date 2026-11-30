shader_type canvas_item;

render_mode unshaded, blend_add;

uniform sampler2D emission_mask : filter_nearest;

uniform vec4 emission_color : source_color =
    vec4(0.1, 0.65, 1.0, 1.0);

uniform float emission_strength = 2.0;

void fragment() {
    float mask = texture(emission_mask, UV).r;

    COLOR = vec4(
        emission_color.rgb * emission_strength,
        mask
    );
}