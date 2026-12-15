#version 300 es
// Quarantine L4D2 — 35mm horror film grain & sodium beam falloff
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.78, 0.88, 0.45);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.82, 0.42);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float grain = (fract(sin(dot(px, vec2(12.9898, 78.233))) * 43758.5453) - 0.5) * 0.028;
    float vig = smoothstep(0.32, 0.86, length(uv));
    col = mix(col + grain, col * 0.72 + SOBERANO_ACCENT * 0.03, vig * 0.75);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
