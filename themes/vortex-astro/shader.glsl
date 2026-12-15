#version 300 es
// Vortex Astro — Deep starlight corona rim bloom
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.86, 0.78, 0.56);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.0, 0.94, 0.80);

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = v_texcoord * res;
    vec2 uv = (v_texcoord - 0.5) * vec2(1.0, 1.32);

    float vig = smoothstep(0.42, 0.92, length(uv));
    col = mix(col, col * 0.86 + SOBERANO_HIGHLIGHT * 0.035, vig * 0.58);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
