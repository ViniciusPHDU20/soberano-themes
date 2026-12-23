#version 300 es
// Solaris Frame — Anamorphic golden corona sheen & subtle 2.39:1 cinema-scope edge framing.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.92, 0.72, 0.36);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.90, 0.68);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;

    // Gentle anamorphic radial vignette with warm corona rim
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.35);
    float vig = smoothstep(0.45, 0.85, length(uv));
    col = mix(col, col * 0.88 + SOBERANO_ACCENT * 0.04, vig * 0.55);

    // Subtle top & bottom cinema-scope hairline rule
    float tb = min(px.y, res.y - px.y);
    float line = (1.0 - smoothstep(0.6, 1.8, abs(tb - 2.0))) * 0.32;
    col = mix(col, SOBERANO_HIGHLIGHT, line);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
