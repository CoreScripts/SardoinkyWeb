extern number scroll;
extern vec2 light;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec2  centeredUv    = uv * 2.0 - 1.0;
    float radiusSquared = dot(centeredUv, centeredUv);
    if (radiusSquared > 1.0) discard;
    vec3  normal    = vec3(centeredUv.x, centeredUv.y, sqrt(1.0 - radiusSquared));
    float longitude = atan(normal.x, normal.z);
    float latitude  = asin(clamp(normal.y, -1.0, 1.0));
    vec2  stripUv   = vec2(fract(longitude / 6.2831853 + 0.5 + scroll), latitude / 3.1415927 + 0.5);
    vec4  facet     = Texel(image, stripUv);

    vec3  lightDirection = normalize(vec3(light, 0.9));
    float diffuse        = max(dot(normal, lightDirection), 0.0);
    vec3  reflection     = reflect(-lightDirection, normal);
    float specular       = pow(max(reflection.z, 0.0), 18.0);
    vec3  result         = facet.rgb * (0.30 + 0.80 * diffuse) + vec3(specular) * dot(facet.rgb, vec3(0.333));

    float edgeFade = clamp((1.0 - sqrt(radiusSquared)) * 30.0, 0.0, 1.0);
    return vec4(result, facet.a * edgeFade) * color;
}
