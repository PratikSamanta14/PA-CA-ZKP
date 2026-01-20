pragma circom 2.0.0;

template PolicyAdaptive() {
    signal input identity;
    signal input device;
    signal input time;
    signal input region;
    signal input policy; // 1, 2, or 3

    signal output access;

    // Intermediate signals
    signal id_dev;
    signal id_dev_time;

    signal low;
    signal medium;
    signal high;

    id_dev <== identity * device;
    id_dev_time <== id_dev * time;

    low <== id_dev;
    medium <== id_dev_time;
    high <== id_dev_time * region;

    // Policy selectors
    signal p1;
    signal p2;
    signal p3;

    p1 <== policy - 1;
    p2 <== policy - 2;
    p3 <== policy - 3;

    p1 * p2 === 0;
    p2 * p3 === 0;

    signal s1;
    signal s2;
    signal s3;

    s1 <== 1 - p1;
    s2 <== 1 - p2;
    s3 <== 1 - p3;

    // Split multiplications (VERY IMPORTANT)
    signal a1;
    signal a2;
    signal a3;

    a1 <== s1 * low;
    a2 <== s2 * medium;
    a3 <== s3 * high;

    access <== a1 + a2 + a3;
}

component main = PolicyAdaptive();
