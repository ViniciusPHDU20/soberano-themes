#version 300 es
// Cassette 80s — Warm phosphor halation & analog scanlines
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.95, 0.72, 0.34);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.90, 0.72);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float line = sin(px.y * 1.5) * 0.014;
    float vig = smoothstep(0.40, 0.90, length(uv));
    col = mix(col + line * SOBERANO_HIGHLIGHT, col * 0.84 + SOBERANO_ACCENT * 0.05, vig * 0.64);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
