#version 300 es
// Dota Ancients — Mystical twilight rune glow vignette
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.26, 0.85, 0.72);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.98, 0.55, 0.35);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float glow = smoothstep(0.38, 0.88, length(uv));
    col = mix(col, col * 0.85 + SOBERANO_ACCENT * 0.06, glow * 0.68);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
