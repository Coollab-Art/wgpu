struct S {
    field: f32,
}

fn outCallee(a: ptr<function, f32>) {
    (*a) = 1f;
    return;
}

fn inoutCallee(a_1: ptr<function, f32>) {
    let _e1 = (*a_1);
    (*a_1) = (_e1 + 1f);
    return;
}

fn forwardOutArgument(a_2: ptr<function, f32>) {
    outCallee(a_2);
    return;
}

fn main_1() {
    var array_: array<f32, 4>;
    var i: i32 = 2i;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var s: S;
    var local_3: f32;
    var v: vec4<f32>;
    var local_4: f32;
    var whole: f32;

    outCallee((&local));
    let _e6 = local;
    array_[0i] = _e6;
    let _e7 = i;
    outCallee((&local_1));
    let _e10 = local_1;
    array_[_e7] = _e10;
    let _e13 = array_[1i];
    local_2 = _e13;
    inoutCallee((&local_2));
    let _e15 = local_2;
    array_[1i] = _e15;
    outCallee((&local_3));
    let _e19 = local_3;
    s.field = _e19;
    outCallee((&local_4));
    let _e23 = local_4;
    v.y = _e23;
    forwardOutArgument((&whole));
    return;
}

@fragment 
fn main() {
    main_1();
    return;
}
