extern vec3 darkColor;
extern vec3 lightColor;
extern vec2 lumRange;
extern number keepAbove;
extern vec2 texSize;
extern vec3 disc;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    vec4  base      = Texel(image, uv);
    float luminance = dot(base.rgb, vec3(0.299, 0.587, 0.114));
    float tone      = clamp((luminance - lumRange.x) / (lumRange.y - lumRange.x), 0.0, 1.0);

    vec3 labelColor = mix(darkColor, lightColor, tone);
    labelColor = mix(labelColor, vec3(1.0), clamp((luminance - lumRange.y) / (1.0 - lumRange.y), 0.0, 1.0));

    float centerDistance = length(uv * texSize - disc.xy);
    float rim = smoothstep(disc.z - 1.5, disc.z + 1.5, centerDistance);
    labelColor = mix(labelColor, darkColor * mix(0.78, 1.0, tone), rim);

    float keepPainted = smoothstep(keepAbove - 0.04, keepAbove + 0.04, luminance)
                      + (1.0 - smoothstep(0.18, 0.36, luminance));
    return vec4(mix(labelColor, base.rgb, clamp(keepPainted, 0.0, 1.0)), base.a) * color;
}
