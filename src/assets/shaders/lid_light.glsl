extern number flash;
extern number sweep;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    float coverAlpha  = Texel(image, uv).a;
    float sweepOffset = uv.x + uv.y * 0.35 - sweep;
    float band        = smoothstep(0.14, 0.0, abs(sweepOffset)) * 0.9;
    float intensity   = clamp(flash + band, 0.0, 1.0);
    return vec4(1.0, 1.0, 1.0, coverAlpha * intensity * color.a);
}
