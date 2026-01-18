pragma circom 2.0.0;

template PolicyAdaptive() {
    signal input identity;
    signal input device;
    signal input time;
    signal input region;
    signal input policy; // 1,2,3

    signal output access;

    signal low;
    signal medium;
    signal high;

    low <== identity * device;
    medium <== identity * device * time;
    high <== identity * device * time * region;

    access <== (policy == 1) * low
             + (policy == 2) * medium
             + (policy == 3) * high;
}

component main = PolicyAdaptive();
