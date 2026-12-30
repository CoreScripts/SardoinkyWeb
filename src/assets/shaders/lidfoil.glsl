uniform vec2  cursor;
uniform float aspect;
uniform float radius;
uniform float inner;
uniform float time;
uniform float sweep;
uniform float cursorK;
uniform float lit;

vec4 effect(vec4 color, Image image, vec2 uv, vec2 screenPos)
{
    vec4 base = Texel(image, uv);

    float cursorDistance = length((uv - cursor) * vec2(aspect, 1.0));
    float visibility = (1.0 - smoothstep(radius * inner, radius, cursorDistance)) * cursorK;
    float sweepDistance = abs(uv.x - sweep) * aspect;
    visibility = max(visibility, 1.0 - smoothstep(radius * inner, radius, sweepDistance));
    visibility = max(visibility, lit);

    float sheen = 0.5 + 0.5 * sin((uv.x * aspect + uv.y) * 9.0 - time * 2.2);
    vec3 result = base.rgb * (0.9 + 0.35 * sheen);
    return vec4(result, base.a * visibility) * color;
}
