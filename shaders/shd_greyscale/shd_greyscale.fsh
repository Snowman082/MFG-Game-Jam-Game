//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    vec4 base_color = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
    
    float grey = dot(base_color.rgb, vec3(0.299, 0.587, 0.114));
    
    gl_FragColor = vec4(vec3(grey), base_color.a);
}
