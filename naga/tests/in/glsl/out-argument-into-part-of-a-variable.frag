#version 450

struct S {
    float field;
};

void outCallee(out float a) {
    a = 1.0;
}

void inoutCallee(inout float a) {
    a += 1.0;
}

void forwardOutArgument(out float a) {
    outCallee(a);
}

void main() {
    float array[4];
    int i = 2;
    outCallee(array[0]);
    outCallee(array[i]);
    inoutCallee(array[1]);

    S s;
    outCallee(s.field);

    vec4 v;
    outCallee(v.y);

    float whole;
    forwardOutArgument(whole);
}
