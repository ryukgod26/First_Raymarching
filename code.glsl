float sdSphere(vec3 p , float s){
return length(p) - s;
}

float sdBox(vec3 p , vec3 b){
vec3 q = abs(p) - b;
return length(max(q,0.0)) + min(max(q.x,max(q.y,q.z)),0.0);
}

float map(vec3 p){
vec3 spherePos = vec3(sin(iTime)*3.,0,0);
float sphere = sdSphere(p - spherePos,1.);
float box = sdBox(p,vec3(.75));

return min(sphere,box);

}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
   
    vec2 uv = (fragCoord *2.0 -iResolution.xy) / iResolution.y;
    
    //Ray Origin
    vec3 ro = vec3(0,0,-3);
    
    //Ray Direction
    vec3 rd = normalize(vec3(uv,1));
    
    float t = 0.;
    
    vec3 col = vec3(0);
    
    for(float i = 0.; i< 80.;i++){
    //Ray Marching
    vec3 p = ro + rd * t; // Position along the Ray.
    
    float d = map(p);
    t += d;
   // col = vec3(i)/80.;
    if(d<0.001 || t >100.) break;
    
    }
    col = vec3(t*.2);
    // Output to screen
    fragColor = vec4(col,1.0);    
}
