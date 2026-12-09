#version 300 es
// Aero Cockpit — Orbital helmet visor top/bottom hairline & crisp stratospheric clarity.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.28, 0.68, 0.98);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.75, 0.92, 1.0);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;

    // Subtle visor horizon micro-bevel along top & bottom edges
    float tbDist = min(px.y, res.y - px.y);
    float edgeGlow = (1.0 - smoothstep(0.0, 42.0, tbDist)) * 0.055;
    float reticle = (1.0 - smoothstep(1.0, 2.2, min(px.x, res.x - px.x)))
                  * (1.0 - smoothstep(12.0, 48.0, tbDist)) * 0.45;

    col = mix(col, col + SOBERANO_ACCENT * 0.25, edgeGlow);
    col = mix(col, SOBERANO_HIGHLIGHT, reticle);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
