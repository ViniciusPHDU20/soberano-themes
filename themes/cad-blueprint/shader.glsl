#version 300 es
// Master CAD Schematic — Subpixel cyanotype drafting grid
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.48, 0.80, 1.0);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.85, 0.95, 1.0);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float gx = step(0.985, fract(px.x / 64.0)); float gy = step(0.985, fract(px.y / 64.0));
    col = mix(col, SOBERANO_HIGHLIGHT, max(gx, gy) * 0.07);
    float vig = smoothstep(0.44, 0.94, length(uv));
    col = mix(col, col * 0.86 + SOBERANO_ACCENT * 0.04, vig * 0.58);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
