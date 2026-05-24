shader_type canvas_item;

uniform float visibility_threshold : hint_range(0.0, 1.0) = 0.3;
void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    // COLOR.rgb here is the light color hitting the sprite
    float brightness = (COLOR.r + COLOR.g + COLOR.b) / 3.0;
    
    // apply texture color but control alpha based on light level
    COLOR = tex;
    COLOR.a = tex.a * smoothstep(0.0, visibility_threshold, brightness);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
