// 移植自 niri 的 window-open 自定义着色器。
// 开窗时内容从上方 30% 处落下（允许 spring 过冲），同时按钳制后的进度淡入；
// 配合 spring:0.6,600 产生回弹。

vec4 animation(vec2 uv) {
    float p = umbriel_progress;          // niri_progress：保留弹簧过冲
    float a = umbriel_clamped_progress;  // niri_clamped_progress：用于透明度
    vec2 src = vec2(uv.x, uv.y + (1.0 - p) * 0.3);

    if (src.x < 0.0 || src.x > 1.0 || src.y < 0.0 || src.y > 1.0) {
        return vec4(0.0);
    }

    return umbriel_sample(src) * a;
}
