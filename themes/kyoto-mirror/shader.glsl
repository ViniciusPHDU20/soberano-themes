#version 300 es
// Kyoto Mirror — Soft twilight washi fiber sheen & tranquil lantern-mist edge bloom.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.75, 0.42, 0.40);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.92, 0.80, 0.72);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;

    // Gentle vertical washi silk weave (sub-1% modulation)
    float weave = sin(px.x * 0.45) * 0.004 + cos(px.y * 0.25) * 0.003;
    col += vec3(weave);

    // Soft twilight vignette anchored on right + bottom L-edges
    vec2 uv = v_texcoord - 0.5;
    float edge = smoothstep(0.46, 0.78, length(uv));
    col = mix(col, col * 0.90 + SOBERANO_ACCENT * 0.06, edge * 0.45);
    float cornerGlow = (1.0 - smoothstep(0.0, 260.0, length(vec2(res.x - px.x, res.y - px.y)))) * 0.05;
    col += SOBERANO_HIGHLIGHT * cornerGlow;

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
