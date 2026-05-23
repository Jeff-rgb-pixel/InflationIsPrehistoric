shader_type canvas_item;
uniform vec2 shadow_offset = vec2(4.0, 4.0);
uniform vec4 shadow_color = vec4(0.0, 0.0, 0.0, 0.4);

void fragment() {
    vec4 col = texture(TEXTURE, UV);
    vec4 shadow = texture(TEXTURE, UV - shadow_offset * TEXTURE_PIXEL_SIZE);
    shadow.rgb = shadow_color.rgb;
    shadow.a *= shadow_color.a;
    COLOR = mix(shadow, col, col.a);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
