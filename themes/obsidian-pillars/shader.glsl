#version 300 es
// Obsidian Pillars — Dual vertical monolith rim & subtle volcanic basalt grain.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.84, 0.56, 0.34);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.95, 0.78, 0.60);

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;

    // Fine volcanic basalt micro-grain
    col += vec3((hash12(floor(px)) - 0.5) * 0.012);

    // Dual vertical edge hairline framing left & right monitor sides
    float sideDist = min(px.x, res.x - px.x);
    float rim = (1.0 - smoothstep(1.0, 2.6, sideDist)) * 0.42;
    float innerVignette = (1.0 - smoothstep(0.0, 72.0, sideDist)) * 0.06;
    col = mix(col, col * 0.90 + SOBERANO_ACCENT * 0.10, innerVignette);
    col = mix(col, SOBERANO_HIGHLIGHT, rim);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
