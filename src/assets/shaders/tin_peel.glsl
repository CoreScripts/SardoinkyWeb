extern number peel;
extern vec2   screen_size;
extern number seed;
extern number jitter_amp;
extern number direction;

float cellHash(vec2 cell) {
    float foldA = fract(cell.x * 0.1213 + cell.y * 0.4719 + 0.137);
    float foldB = fract(cell.y * 0.1937 + cell.x * 0.3271 + 0.611);
    float mixed = fract(foldA * (foldB * 53.9 + 17.3));
    return fract(mixed * (foldA + 3.71) * 29.3 + foldB);
}

float valueNoise(vec2 point) {
    vec2 cell  = floor(point);
    vec2 blend = fract(point);
    blend = blend * blend * (3.0 - 2.0 * blend);
    float corner00 = cellHash(cell);
    float corner10 = cellHash(cell + vec2(1.0, 0.0));
    float corner01 = cellHash(cell + vec2(0.0, 1.0));
    float corner11 = cellHash(cell + vec2(1.0, 1.0));
    return mix(mix(corner00, corner10, blend.x), mix(corner01, corner11, blend.x), blend.y);
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos) {
    float sweepX = (direction > 0.0) ? screenPos.x : (screen_size.x - screenPos.x);

    float tearX       = peel * screen_size.x;
    vec2  jitterPoint = vec2(seed * 17.0, screenPos.y * 0.018);
    tearX += (valueNoise(jitterPoint) - 0.5) * jitter_amp;

    if (sweepX < tearX) {
        return vec4(0.0);
    }
    return Texel(image, uv) * color;
}
