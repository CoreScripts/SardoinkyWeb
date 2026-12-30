extern number time;
extern number seed;
extern vec3 wisp;
extern number murk;
extern vec2 flow;
extern number spin;
extern number stir;

float hash(vec2 cell)
{
    cell = fract(cell * vec2(123.34, 456.21));
    cell += dot(cell, cell + 45.32);
    return fract(cell.x * cell.y);
}

float valueNoise(vec2 point)
{
    vec2 cell    = floor(point);
    vec2 cellPos = fract(point);
    cellPos = cellPos * cellPos * (3.0 - 2.0 * cellPos);
    float corner00 = hash(cell);
    float corner10 = hash(cell + vec2(1.0, 0.0));
    float corner01 = hash(cell + vec2(0.0, 1.0));
    float corner11 = hash(cell + vec2(1.0, 1.0));
    return mix(mix(corner00, corner10, cellPos.x), mix(corner01, corner11, cellPos.x), cellPos.y);
}

float fractalNoise(vec2 point)
{
    float total     = 0.0;
    float amplitude = 0.5;
    for (int i = 0; i < 5; i++) {
        total += amplitude * valueNoise(point);
        point = point * 2.03 + vec2(1.7, 9.2);
        amplitude *= 0.5;
    }
    return total;
}

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos)
{
    vec4 base = Texel(image, uv);
    if (base.a <= 0.0) discard;

    vec2 discPos = uv * 2.0 - 1.0;
    float centerDistance = length(discPos);
    vec2 laggedPos = discPos - flow * (1.0 - 0.6 * centerDistance * centerDistance);

    float swirlAngle = time * 0.22 + (1.0 - centerDistance) * (2.4 + stir * 2.6) + spin;
    float swirlCos = cos(swirlAngle);
    float swirlSin = sin(swirlAngle);
    vec2 swirledPos = vec2(swirlCos * laggedPos.x - swirlSin * laggedPos.y,
                           swirlSin * laggedPos.x + swirlCos * laggedPos.y) + seed;

    float warpStrength = 1.9 + stir * 1.6;
    vec2 warpOffset = vec2(fractalNoise(swirledPos * 1.6 + time * 0.07),
                           fractalNoise(swirledPos * 1.6 + vec2(5.2, 1.3) - time * 0.05));
    float smoke = fractalNoise(swirledPos * 2.2 + warpOffset * warpStrength + flow * 1.5 + time * 0.04);
    smoke = smoothstep(0.38 - stir * 0.08, 0.86, smoke);
    smoke *= 1.0 - smoothstep(0.55, 1.0, centerDistance) * 0.6;

    vec3 result = mix(base.rgb * murk, wisp, smoke);
    return vec4(result, base.a) * color;
}
