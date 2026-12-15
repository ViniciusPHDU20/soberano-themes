#version 300 es
// Soberano Store — phosphor-matrix (phosphor_p39)
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.28, 0.68, 0.96);
const vec3 SOBERANO_HIGHLIGHT = vec3(0.86, 0.93, 1.00);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec2 res = vec2(textureSize(tex, 0));
    float scan = 1.0 - 0.045 * step(0.5, fract(v_texcoord.y * res.y * 0.5));
    vec3 col = src.rgb * scan;
    col = mix(col, col + SOBERANO_ACCENT * 0.035, 0.4);
    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
