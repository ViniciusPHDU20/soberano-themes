#version 300 es
// Soberano Store — counter-strike-tactical (default_rim)
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.28, 0.68, 0.96);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.86, 0.93, 1.00);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    float dist = min(min(px.x, res.x - px.x), min(px.y, res.y - px.y));
    float rim = (1.0 - smoothstep(0.0, 22.0, dist)) * 0.05;
    vec3 col = mix(src.rgb, src.rgb * 0.96 + SOBERANO_ACCENT * 0.08, rim);
    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
