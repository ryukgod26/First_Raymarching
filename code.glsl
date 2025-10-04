vec3 palette( in float t )
{
    vec3 a = vec3(0.520, 0.608, 0.608);
    vec3 b = vec3(0.219, 0.478, 0.480);
    vec3 c = vec3(0.750, 0.539, -1.929);
    vec3 d = vec3(-1.372, -1.038, -0.705);


    return a + b*cos( 6.283185*(c*t+d) );
}


mat2 rot2D(float angle){
float s = sin(angle);
float c = cos(angle);
return mat2(c,-s,s,c);
}

float smin(float a, float b, float k){
float h = max(k - abs(a-b),0.0)/k;
return min(a,b) - h*h*h*k*(1.0/6.0);
}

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
//float box = sdBox(p*4.,vec3(.75)) / 4.;

vec3 q = p;
if( iTime < 10.0){
q.y *= iTime;
q.z += iTime * .4;
}
else if (iTime < 20.0 ){
q.y /= iTime;
q.z += iTime * .6;
}
else if(iTime <30.){
q.x += iTime;
q.z += iTime * .8;
}
else{
q.x -= iTime;
q.z += iTime * .9;
}
q = fract(q) -0.5;

float box = sdBox(q,vec3(.1));
float ground = p.y + .75;
return min(ground,smin(sphere,box,2.));

}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
   
    vec2 uv = (fragCoord *2.0 -iResolution.xy) / iResolution.y;
    vec2 m = (iMouse.xy *2. - iResolution.xy) / iResolution.y;
    
    //Ray Origin
    vec3 ro = vec3(0,0,-3);
    
    //Ray Direction
    vec3 rd = normalize(vec3(uv,1));
    
    float t = 0.;
    
    //Vertical Camera Rotation
    ro.yz  *= rot2D(-m.y);
    rd.yz *= rot2D(-m.y);
    
    //Horizontal Camera Rotation
    ro.xz *= rot2D(-m.x);
    rd.xz *= rot2D(-m.x);
    
    vec3 col = vec3(0);
    
    for(float i = 0.; i< 80.;i++){
    //Ray Marching
    vec3 p = ro + rd * t; // Position along the Ray.
    
    float d = map(p);
    t += d;
   // col = vec3(i)/80.;
    if(d<0.001 || t >100.) break;
    
    }
    col = palette(t*.04);
   
    // Output to screen
    fragColor = vec4(col,1.0);    
}
