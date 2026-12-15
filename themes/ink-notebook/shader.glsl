#version 300 es
// Ink Notebook — Warm cotton paper fiber weave & vignette
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.25, 0.38, 0.56);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.94, 0.88, 0.78);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float fib = (fract(sin(dot(px * 0.5, vec2(27.1, 61.7))) * 19432.1) - 0.5) * 0.018;
    float vig = smoothstep(0.46, 0.96, length(uv));
    col = mix(col + fib, col * 0.92 - vec3(0.03), vig * 0.45);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
