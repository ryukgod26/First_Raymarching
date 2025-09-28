void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
   
    vec2 uv = (fragCoord *2.0 -iResolution.xy) / iResolution.y;
    
    //Ray Origin
    vec3 ro = vec3(0,0,-3);
    
    //Ray Direction
    vec3 rd = normalize(vec3(uv,1));
    float t = 0.;
    
    //Ray Marching
    
    // Output to screen
    fragColor = vec4(uv,0,1.0);    
}
