//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float alpha;

void main()
{
    vec4 base_color = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
    base_color.rgb = vec3(1.0);
    if (base_color.a > 0.0) {
        base_color.a = alpha;
    }
    gl_FragColor = base_color;
}
