#version 300 es
// Aperture Overgrown — Dusty chamber sunshaft & lens grain
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.52, 0.68, 0.44);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.95, 0.90, 0.72);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float beam = smoothstep(0.30, 0.95, sin(v_texcoord.x * 6.0 - v_texcoord.y * 3.0) * 0.5 + 0.5);
    float vig = smoothstep(0.45, 0.95, length(uv));
    col = mix(col + beam * SOBERANO_HIGHLIGHT * 0.025, col * 0.88 + SOBERANO_ACCENT * 0.03, vig * 0.60);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
