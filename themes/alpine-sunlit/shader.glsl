#version 300 es
// Alpine Sunlit — Swiss alpine granite under warm sunlight: sun wash from the
// upper right, cool granite shadow at lower left, engraved Swiss rules, altitude
// scale ticks, corner compass and tactile granite grain.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.20, 0.52, 0.82);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.95, 0.80);
const vec3 SUN_WARM = vec3(1.00, 0.90, 0.70);

float hairline(float d, float width) {
    return 1.0 - smoothstep(width * 0.5 - 0.5, width * 0.5 + 0.5, abs(d));
}

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

void main() {
    vec4 src = texture(tex, v_texcoord);
    vec3 col = src.rgb;
    vec2 uv = v_texcoord;
    vec2 res = vec2(textureSize(tex, 0));
    vec2 px = uv * res;

    // Warm alpine sunlight entering from upper right
    vec2 sunPos = (uv - vec2(0.86, 0.06)) * vec2(0.78, 1.0);
    float sun = pow(max(0.0, 1.0 - length(sunPos) * 1.12), 1.9);
    col = mix(col, col + SUN_WARM * 1.05, sun * 0.065);
    col += SOBERANO_HIGHLIGHT * sun * 0.024;

    // Cool granite shadow in the lower-left valley
    vec2 shadePos = (uv - vec2(0.02, 0.98)) * vec2(0.70, 1.0);
    float shade = pow(max(0.0, 1.0 - length(shadePos) * 1.15), 2.0);
    col *= 1.0 - shade * 0.085;
    col += SOBERANO_ACCENT * shade * 0.016;

    // Clean warm daylight balance
    col = mix(col, col * vec3(1.007, 1.000, 0.988), 0.18);
    col = clamp(((col - 0.5) * 1.025) + 0.5, 0.0, 1.0);

    // Granite grain
    col += vec3((hash12(floor(px * 0.75)) - 0.5) * 0.014);

    // Swiss drafting frame: outer 2.5px rule + inner hairline + corner L-brackets
    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    float outer = hairline(edge - 8.0, 2.4);
    float inner = hairline(edge - 15.0, 1.0);
    col = mix(col, SOBERANO_ACCENT, outer * 0.26);
    col = mix(col, SOBERANO_ACCENT, inner * 0.12);

    vec2 c = vec2(min(dl, dr), min(db, dt));
    float cornerH = hairline(c.y - 26.0, 2.4) * step(20.0, c.x) * step(c.x, 58.0);
    float cornerV = hairline(c.x - 26.0, 2.4) * step(20.0, c.y) * step(c.y, 58.0);
    col = mix(col, SOBERANO_ACCENT, max(cornerH, cornerV) * 0.27);

    // Altitude scale ticks down both vertical edges (every 72px)
    if (min(dl, dr) >= 15.0 && min(dl, dr) <= 34.0) {
        float m = abs(mod(px.y + 36.0, 72.0) - 36.0);
        col = mix(col, SOBERANO_ACCENT, hairline(m, 2.0) * 0.21);
    }

    // Top-centre compass rose: ring + cardinal ticks
    vec2 mid = res * 0.5;
    vec2 cp = vec2(px.x - mid.x, px.y - 42.0);
    float cr = length(cp);
    float ring = hairline(cr - 18.0, 2.0) * 0.22;
    float crossH = hairline(cp.y, 2.0) * step(abs(cp.x), 26.0) * 0.22;
    float crossV = hairline(cp.x, 2.0) * step(abs(cp.y), 26.0) * 0.22;
    col = mix(col, SOBERANO_ACCENT, clamp(ring + crossH + crossV, 0.0, 0.32));

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
