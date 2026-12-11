//
// Simple outline shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_texel_size;
uniform vec4 u_outline_color;

void main()
{
    vec4 color_sample = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord);
    
    vec4 left_pixel = v_vColour * texture2D(    gm_BaseTexture,     v_vTexcoord - vec2(u_texel_size, 0.0));
    vec4 right_pixel = v_vColour * texture2D(   gm_BaseTexture,     v_vTexcoord + vec2(u_texel_size, 0.0));
    vec4 up_pixel = v_vColour * texture2D(      gm_BaseTexture,     v_vTexcoord - vec2(0.0, u_texel_size));
    vec4 down_pixel = v_vColour * texture2D(    gm_BaseTexture,     v_vTexcoord + vec2(0.0, u_texel_size));
    
    if (color_sample.a == 0.0)
    {
        if (left_pixel.a > 0.0)
        {
            color_sample = u_outline_color;
        } 
        if (right_pixel.a > 0.0)
        {
            color_sample = u_outline_color;
        } 
        if (up_pixel.a > 0.0)
        {
            color_sample = u_outline_color;
        } 
        if (down_pixel.a > 0.0)
        {
            color_sample = u_outline_color;
        } 
    }
    
    gl_FragColor = color_sample;
}