#version 300 es
// Amber Oscilloscope — Cathode ray phosphor grille & corner bloom
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(1.0, 0.72, 0.22);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.92, 0.68);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float scan = sin(px.y * 1.1) * 0.012;
    float vig = smoothstep(0.42, 0.92, length(uv));
    col = mix(col + scan * SOBERANO_ACCENT, col * 0.86 + SOBERANO_ACCENT * 0.04, vig * 0.65);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
