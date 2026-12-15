#version 300 es
// Soberano Store — acrylic-studio-clean (light_paper)
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.28, 0.68, 0.96);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.86, 0.93, 1.00);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec2 uv = v_texcoord;
    float vig = 1.0 - smoothstep(0.45, 0.95, length(uv - 0.5)) * 0.035;
    vec3 col = src.rgb * vig;
    col = mix(col, col * vec3(1.005, 1.000, 0.992), 0.30);
    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
