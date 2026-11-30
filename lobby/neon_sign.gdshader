shader_type canvas_item;
render_mode unshaded;

void fragment()
{
	vec4 tex = texture(TEXTURE, UV);
	tex.rgb += vec3(0,0,0.1*sin(3.5*TIME)+0.05);
	COLOR = COLOR * tex;
}
