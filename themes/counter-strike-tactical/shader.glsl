#version 300 es
// CS2 Tactical — Crisp Source-2 contrast sharpen & edge vignette
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.92, 0.62, 0.25);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.88, 0.65);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    vec3 dx = dFdx(col); vec3 dy = dFdy(col);
    col += (dx + dy) * 0.14;
    float vig = smoothstep(0.48, 0.92, length(uv));
    col = mix(col, col * 0.88 + SOBERANO_ACCENT * 0.03, vig * 0.55);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
