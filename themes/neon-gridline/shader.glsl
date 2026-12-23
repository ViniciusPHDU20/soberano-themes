#version 300 es
// Neon Gridline — Subtle laser-etched corner registration ticks & matte synth-CAD sheen.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.76, 0.42, 0.98);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.45, 0.90, 1.0);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;

    // Corner L-brackets (22px length, 1.4px stroke) inset 10px from screen edges
    float dx = min(px.x, res.x - px.x);
    float dy = min(px.y, res.y - px.y);
    float hBar = (1.0 - smoothstep(0.6, 1.5, abs(dy - 10.0))) * step(10.0, dx) * (1.0 - step(32.0, dx));
    float vBar = (1.0 - smoothstep(0.6, 1.5, abs(dx - 10.0))) * step(10.0, dy) * (1.0 - step(32.0, dy));
    float bracket = max(hBar, vBar) * 0.55;

    // Faint perimeter neon glow along top & bottom edges
    float tb = min(px.y, res.y - px.y);
    float perimeter = (1.0 - smoothstep(0.0, 34.0, tb)) * 0.045;
    col = mix(col, col + SOBERANO_ACCENT * 0.30, perimeter);
    col = mix(col, SOBERANO_HIGHLIGHT, bracket);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
