#version 300 es
// Zenith Xen — Iridescent crystal dispersion & void bloom
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.24, 0.88, 0.78);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.78, 0.28);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float edge = smoothstep(0.35, 0.85, length(uv));
    col += SOBERANO_HIGHLIGHT * edge * 0.032;
    col = mix(col, col * 0.88 + SOBERANO_ACCENT * 0.05, edge * 0.62);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
