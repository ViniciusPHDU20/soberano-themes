#version 300 es
// Black Mesa HEV — Amber hazard resonance cascade visor glow
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.96, 0.56, 0.14);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.84, 0.45);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    vec3 gamma_c = pow(max(col, vec3(0.0)), vec3(0.96));
    float scan = sin(px.y * 0.7) * 0.010;
    float vig = smoothstep(0.40, 0.90, length(uv));
    col = mix(gamma_c + SOBERANO_ACCENT * scan, col * 0.82 + SOBERANO_ACCENT * 0.05, vig * 0.70);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
