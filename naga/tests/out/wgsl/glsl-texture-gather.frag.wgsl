struct FragmentOutput {
    @location(0) color: vec4<f32>,
}

const GREEN: i32 = 1i;

@group(0) @binding(0) 
var tex: texture_2d<f32>;
@group(0) @binding(1) 
var samp: sampler;
var<private> uv_1: vec2<f32>;
var<private> color: vec4<f32>;

fn main_1() {
    let _e4 = uv_1;
    let _e5 = textureGather(0, tex, samp, _e4);
    let _e6 = uv_1;
    let _e7 = textureGather(2, tex, samp, _e6);
    let _e9 = uv_1;
    let _e10 = textureGather(1, tex, samp, _e9);
    let _e12 = uv_1;
    let _e16 = textureGather(0, tex, samp, _e12, vec2<i32>(1i, -1i));
    let _e18 = uv_1;
    let _e22 = textureGather(3, tex, samp, _e18, vec2<i32>(-1i, 0i));
    color = ((((_e5 + _e7) + _e10) + _e16) + _e22);
    return;
}

@fragment 
fn main(@location(0) uv: vec2<f32>) -> FragmentOutput {
    uv_1 = uv;
    main_1();
    let _e3 = color;
    return FragmentOutput(_e3);
}
