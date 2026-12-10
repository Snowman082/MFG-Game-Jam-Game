//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec3 color;
uniform float alpha;

vec4 final_color;

void main()
{
    vec4 tex_color = texture2D(gm_BaseTexture, v_vTexcoord);
    
    final_color = vec4(color, alpha);
    
    gl_FragColor.rgb = mix(tex_color.rgb, final_color.rgb, final_color.a);
    gl_FragColor.a = 1.0;
}
