#version 300 es
// Mann Co. TF2 — 1960s Badlands warm gouache halftone sheen
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.92, 0.54, 0.24);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.86, 0.62);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float warm = sin((v_texcoord.x + v_texcoord.y) * 900.0) * 0.008;
    float vig = smoothstep(0.42, 0.92, length(uv));
    col = mix(col * vec3(1.03, 1.00, 0.95) + warm, col * 0.84 + SOBERANO_ACCENT * 0.05, vig * 0.62);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
