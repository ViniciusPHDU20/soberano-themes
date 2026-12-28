#version 300 es
// Soberano Store — seraphim-ophanim (celestial cathedral aureole)
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.92, 0.75, 0.38);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.95, 0.82);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec2 res = vec2(textureSize(tex, 0));
    vec2 uv = v_texcoord;
    vec2 px = uv * res;

    // Razor-clean perimeter gilded aureole rim (zero center blur or distortion)
    float edgeDist = min(min(px.x, res.x - px.x), min(px.y, res.y - px.y));
    float rim = (1.0 - smoothstep(0.0, 26.0, edgeDist)) * 0.065;

    // Gentle cathedral top-center radiance shaft fading smoothly into the vault
    vec2 crown = vec2(uv.x - 0.5, uv.y * 1.65);
    float crownGlow = exp(-dot(crown, crown) * 5.2) * 0.032;

    // Subtle deep cathedral corner vignette framing the central luminous rings
    vec2 centered = (uv - 0.5) * vec2(1.15, 1.0);
    float vig = smoothstep(0.42, 0.92, length(centered)) * 0.085;

    vec3 col = src.rgb * (1.0 - vig);
    col = mix(col, col * 0.95 + SOBERANO_ACCENT * 0.12, rim);
    col += SOBERANO_HIGHLIGHT * crownGlow;

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
