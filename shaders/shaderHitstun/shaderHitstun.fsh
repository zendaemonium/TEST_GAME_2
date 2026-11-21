//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
	float tex_alpha = texture2D( gm_BaseTexture, v_vTexcoord ).a;
	if (tex_alpha == 0.0) { 
		discard;
	}

	vec4 color = vec4(1.0, 1.0, 1.0, 1.0);
	gl_FragColor = color;

}