#version 300 es
// Mann Co. TF2 — Badlands brass refinery: warm sepia/rust grade, riveted brass
// frame with hazard stripe, oil grime and a PSI gauge dial in the lower corner.
precision highp float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

const vec3 SOBERANO_ACCENT = vec3(0.90, 0.58, 0.24);
const vec3 SOBERANO_HIGHLIGHT = vec3(1.00, 0.84, 0.56);
const vec3 BRASS = vec3(0.82, 0.60, 0.30);
const vec3 MANNCO_RED = vec3(0.82, 0.20, 0.10);
const vec3 GRIME = vec3(0.10, 0.075, 0.050);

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

    // Sepia/rust Badlands grade + dusty rig vignette
    col = clamp(((col - 0.5) * 1.03) + 0.5, 0.0, 1.0);
    col = mix(col, col * vec3(1.03, 0.986, 0.94) + vec3(0.007, 0.003, 0.0), 0.20);
    vec2 cen = (uv - 0.5) * vec2(1.0, 1.2);
    col *= 1.0 - smoothstep(0.24, 0.94, length(cen)) * 0.08;

    // Grime: fine soot grain + broad oil stains
    col += vec3((hash12(floor(px * 0.5)) - 0.5) * 0.014);
    float stain = 0.5 + 0.5 * sin(px.x * 0.011 + sin(px.y * 0.009) * 2.0) * sin(px.y * 0.013);
    col = mix(col, GRIME, smoothstep(0.62, 0.92, stain) * 0.06);

    float dl = px.x, dr = res.x - px.x, db = px.y, dt = res.y - px.y;
    float edge = min(min(dl, dr), min(db, dt));
    float tb = min(db, dt);

    // Hazard stripe belt along the top (20px)
    float hazard = step(4.0, px.y) * step(px.y, 22.0);
    float stripes = step(0.5, fract((px.x + px.y) / 18.0));
    col = mix(col, GRIME, hazard * 0.16);
    col = mix(col, BRASS, hazard * stripes * 0.15);
    col = mix(col, SOBERANO_HIGHLIGHT, hairline(px.y - 22.0, 2.2) * 0.24);

    // Riveted brass perimeter (12px rail + rivets every 64px)
    float railLine = hairline(tb - 11.0, 2.6) + hairline(min(dl, dr) - 8.0, 2.6);
    col = mix(col, BRASS, railLine * 0.23);
    col += SOBERANO_ACCENT * exp(-edge / 20.0) * 0.04;

    // Rivets: circles r=4.2 every 64px along the four rails
    float along = (min(db, dt) < min(dl, dr)) ? px.x : px.y;
    float across = min(db, dt);
    vec2 rivP = vec2(mod(along + 32.0, 64.0) - 32.0, across - 17.0);
    float rivet = (1.0 - smoothstep(3.2, 5.0, length(rivP))) * step(across, 26.0);
    col = mix(col, SOBERANO_HIGHLIGHT, rivet * 0.20);
    col = mix(col, GRIME, (1.0 - smoothstep(5.0, 7.0, length(rivP))) * step(across, 30.0) * 0.14);

    // PSI pressure gauge dial (lower right, 78px radius)
    vec2 g = vec2(res.x - 106.0 - px.x, res.y - 106.0 - px.y);
    float gr = length(g);
    float gAng = atan(g.y, g.x);
    float dialDisk = 1.0 - smoothstep(70.0, 78.0, gr);
    col = mix(col, GRIME, dialDisk * 0.16);
    float dialRim = hairline(gr - 78.0, 4.0) * 0.72 + hairline(gr - 66.0, 2.0) * 0.50;
    float tickM = hairline(gr - 57.0, 3.0) * step(0.42, fract(gAng * 57.2958 / 24.0)) * 0.56;
    float tickM2 = hairline(gr - 49.0, 2.0) * step(0.18, fract(gAng * 57.2958 / 24.0)) * 0.34;
    // Needle pointing to ~2 o'clock (55 degrees)
    vec2 nDir = vec2(cos(2.45), sin(2.45));
    float needle = hairline(g.x * nDir.y - g.y * nDir.x, 5.0) * step(0.0, g.x * nDir.x + g.y * nDir.y) * step(gr, 60.0) * 0.78;
    vec2 hub = g;
    float hubDot = (1.0 - smoothstep(5.0, 8.0, length(hub))) * 0.72;
    col = mix(col, SOBERANO_HIGHLIGHT, clamp((dialRim + tickM + tickM2) * 0.48, 0.0, 0.40));
    col = mix(col, MANNCO_RED, needle * 0.40);
    col = mix(col, SOBERANO_HIGHLIGHT, hubDot * 0.48);
    // Red danger arc on the upper gauge rim sector
    float dangerArc = hairline(gr - 71.0, 6.0) * step(0.35, fract((gAng + 0.6) * 57.2958 / 80.0)) * step(0.0, gAng) * 0.62;
    col = mix(col, MANNCO_RED, dangerArc * 0.48);

    // Corner angle plates
    vec2 c = vec2(min(dl, dr), min(db, dt));
    float plate = step(c.x, 54.0) * step(c.y, 54.0) * 0.10;
    col = mix(col, GRIME, plate);
    col = mix(col, BRASS, hairline(c.x - 54.0, 2.4) * step(c.y, 58.0) * 0.20 + hairline(c.y - 54.0, 2.4) * step(c.x, 58.0) * 0.20);

    fragColor = vec4(clamp(col, 0.0, 1.0), src.a);
}
