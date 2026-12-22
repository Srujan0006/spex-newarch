module spex_chip (
    ram_cov_rdata,
    pins_hn,
    pins_in,
    ram_rec_rdata,
    mosi,
    sck,
    clear,
    clock,
    cs_n,
    miso,
    irq,
    viol,
    entry,
    dbg,
    pins_out,
    pins_oe,
    ram_rec_addr,
    ram_rec_re,
    ram_rec_we,
    ram_rec_wdata,
    ram_cov_addr,
    ram_cov_re,
    ram_cov_we,
    ram_cov_wdata
);

    input [31:0] ram_cov_rdata;
    input [7:0] pins_hn;
    input [7:0] pins_in;
    input [127:0] ram_rec_rdata;
    input mosi;
    input sck;
    input clear;
    input clock;
    input cs_n;
    output miso;
    output irq;
    output viol;
    output entry;
    output [3:0] dbg;
    output [7:0] pins_out;
    output [7:0] pins_oe;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _466;
    wire [23:0] _469;
    wire [23:0] _470;
    wire [23:0] _1;
    reg [23:0] _467;
    wire [31:0] _1808;
    wire [11:0] _1802;
    wire _1799;
    wire _1800;
    wire [11:0] _1801;
    wire _1803;
    wire [11:0] _1804;
    wire [11:0] _1805;
    wire [11:0] _1791;
    wire [11:0] _1568;
    wire [11:0] _1565;
    wire [12:0] _1562;
    wire [9:0] _1559;
    wire [12:0] _1560;
    wire [12:0] _1561;
    wire [2:0] _1555;
    reg [2:0] _1535;
    wire [2:0] _2;
    reg [2:0] _1556;
    wire [12:0] _1557;
    wire [12:0] _1542;
    wire [12:0] _1541;
    wire [15:0] _1536;
    wire _1540;
    wire [12:0] _1543;
    wire [12:0] _3;
    reg [12:0] _1552;
    wire _1558;
    wire [12:0] _1563;
    wire [12:0] _1549;
    wire _1564;
    wire [11:0] _1567;
    wire _1547;
    wire [15:0] _1544;
    wire _1545;
    wire _4;
    reg _1548;
    wire [11:0] _1569;
    wire [11:0] _5;
    reg [11:0] _1792;
    wire [11:0] _1572;
    reg [1:0] _1538;
    reg [15:0] _1539;
    wire [15:0] _1570;
    wire _1571;
    wire [11:0] _1574;
    wire [11:0] _6;
    reg [11:0] _1789;
    wire _1793;
    wire _1794;
    wire [11:0] _1795;
    wire [11:0] _1786;
    wire _1796;
    wire [11:0] _1797;
    wire [7:0] _1784;
    wire _1785;
    wire [11:0] _1798;
    wire [7:0] _1782;
    wire [7:0] _1781;
    wire [1:0] _1776;
    wire [1:0] _1775;
    wire _1706;
    wire _1701;
    wire _1707;
    wire _7;
    reg _1774;
    wire [1:0] _1777;
    wire [6:0] _1771;
    wire [8:0] _1778;
    wire [7:0] _1769;
    wire [8:0] _1770;
    wire [8:0] _1779;
    wire _1780;
    wire [7:0] _1783;
    wire [31:0] _1806;
    wire [31:0] _1748;
    wire [23:0] _1760;
    wire [31:0] _1761;
    wire [31:0] _1762;
    wire [31:0] _8;
    reg [31:0] _1749;
    wire [31:0] _1807;
    wire [31:0] _1809;
    wire _1825;
    wire _1826;
    wire _1830;
    wire _1823;
    wire _1818;
    wire _1816;
    wire _1814;
    wire _1813;
    wire _1815;
    wire _1817;
    wire _1819;
    wire f_host_cov_we;
    wire _1828;
    wire _1827;
    wire _1829;
    wire _1831;
    wire [7:0] _12;
    reg [7:0] _1856;
    wire [7:0] _13;
    reg [7:0] _1852;
    wire [7:0] _1844;
    wire [7:0] _1845;
    wire [7:0] _1846;
    wire [7:0] _14;
    reg [7:0] _1837;
    wire [7:0] _1847;
    wire [7:0] _1848;
    wire [7:0] _1849;
    wire [7:0] _1853;
    wire [7:0] _1857;
    wire [127:0] _1862;
    wire [119:0] _1864;
    wire [127:0] _1865;
    wire [127:0] _1866;
    wire [127:0] _16;
    reg [127:0] _1863;
    wire [7:0] _2714;
    wire [3:0] _2712;
    wire [3:0] _2711;
    wire _2713;
    wire [7:0] _2715;
    wire [7:0] _2709;
    wire [3:0] _2707;
    wire [3:0] _2706;
    wire _2708;
    wire [7:0] _2710;
    wire [7:0] _2704;
    wire [3:0] _2702;
    wire [3:0] _2701;
    wire _2703;
    wire [7:0] _2705;
    wire [7:0] _2699;
    wire [3:0] _2697;
    wire [3:0] _2696;
    wire _2698;
    wire [7:0] _2700;
    wire [7:0] _2694;
    wire [3:0] _2692;
    wire [3:0] _2691;
    wire _2693;
    wire [7:0] _2695;
    wire [7:0] _2689;
    wire [3:0] _2687;
    wire [3:0] _2686;
    wire _2688;
    wire [7:0] _2690;
    wire [7:0] _2684;
    wire [3:0] _2682;
    wire [3:0] _2681;
    wire _2683;
    wire [7:0] _2685;
    wire [7:0] _2679;
    wire [3:0] _2677;
    wire [3:0] _2676;
    wire _2678;
    wire [7:0] _2680;
    wire [7:0] _2674;
    wire [3:0] _2672;
    wire [3:0] _2671;
    wire _2673;
    wire [7:0] _2675;
    wire [7:0] _2669;
    wire [3:0] _2667;
    wire [3:0] _2666;
    wire _2668;
    wire [7:0] _2670;
    wire [7:0] _2664;
    wire [3:0] _2662;
    wire [3:0] _2661;
    wire _2663;
    wire [7:0] _2665;
    wire [7:0] _2659;
    wire [3:0] _2657;
    wire [3:0] _2656;
    wire _2658;
    wire [7:0] _2660;
    wire [7:0] _2654;
    wire [3:0] _2652;
    wire [3:0] _2651;
    wire _2653;
    wire [7:0] _2655;
    wire [7:0] _2649;
    wire [3:0] _2647;
    wire [3:0] _2646;
    wire _2648;
    wire [7:0] _2650;
    wire [7:0] _2644;
    wire [3:0] _2642;
    wire [3:0] _2641;
    wire _2643;
    wire [7:0] _2645;
    wire [7:0] _1873;
    wire [7:0] _17;
    reg [7:0] _1872;
    wire [7:0] _1900;
    wire [7:0] _18;
    reg [7:0] _1899;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2276;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2624;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2639;
    wire [7:0] _2638;
    wire [3:0] _2636;
    wire [3:0] _2635;
    wire _2637;
    wire [7:0] _2640;
    wire [127:0] _2716;
    wire [127:0] _2717;
    wire _2718;
    wire _2772;
    wire _2783;
    wire _2719;
    wire _2784;
    wire _2799;
    wire [1:0] _2827;
    wire [1:0] _2826;
    wire [1:0] _2828;
    wire [2:0] f_beat;
    wire [1:0] _2830;
    wire [7:0] _2831;
    wire [7:0] _2824;
    wire [7:0] _2806;
    wire [7:0] _2807;
    wire [7:0] _2808;
    wire [7:0] _26;
    reg [7:0] _2802;
    wire [1:0] _2817;
    wire [7:0] _2818;
    wire [7:0] _2816;
    wire [7:0] _2819;
    wire [7:0] _2820;
    wire [7:0] _2825;
    wire [7:0] _2832;
    wire [7:0] _2929;
    wire [7:0] _2930;
    wire [7:0] _2931;
    wire [7:0] _2932;
    wire [7:0] _2933;
    wire [3:0] _2984;
    wire [3:0] _2950;
    wire [1:0] _2936;
    wire [3:0] _2940;
    wire [3:0] _2935;
    wire [1:0] _2934;
    reg [3:0] _2985;
    wire _8562;
    wire _8561;
    wire [7:0] _8563;
    wire [7:0] _3046;
    wire [7:0] _34;
    reg [7:0] _3025;
    wire [7:0] _35;
    wire [7:0] _8556;
    wire [4:0] _3261;
    wire _3262;
    wire _3263;
    reg [7:0] _3264;
    wire [4:0] _3255;
    wire _3256;
    wire _3257;
    reg [7:0] _3258;
    wire [4:0] _3249;
    wire _3250;
    wire _3251;
    reg [7:0] _3252;
    wire [4:0] _3243;
    wire _3244;
    wire _3245;
    reg [7:0] _3246;
    wire [4:0] _3237;
    wire _3238;
    wire _3239;
    reg [7:0] _3240;
    wire [4:0] _3231;
    wire _3232;
    wire _3233;
    reg [7:0] _3234;
    wire [4:0] _3225;
    wire _3226;
    wire _3227;
    reg [7:0] _3228;
    wire [4:0] _3219;
    wire _3220;
    wire _3221;
    reg [7:0] _3222;
    wire [4:0] _3213;
    wire _3214;
    wire _3215;
    reg [7:0] _3216;
    wire [4:0] _3207;
    wire _3208;
    wire _3209;
    reg [7:0] _3210;
    wire [4:0] _3201;
    wire _3202;
    wire _3203;
    reg [7:0] _3204;
    wire [4:0] _3195;
    wire _3196;
    wire _3197;
    reg [7:0] _3198;
    wire [4:0] _3189;
    wire _3190;
    wire _3191;
    reg [7:0] _3192;
    wire [4:0] _3183;
    wire _3184;
    wire _3185;
    reg [7:0] _3186;
    wire [4:0] _3177;
    wire _3178;
    wire _3179;
    reg [7:0] _3180;
    wire [4:0] _3171;
    wire _3172;
    wire _3173;
    reg [7:0] _3174;
    wire [4:0] _3165;
    wire _3166;
    wire _3167;
    reg [7:0] _3168;
    wire [4:0] _3159;
    wire _3160;
    wire _3161;
    reg [7:0] _3162;
    wire [4:0] _3153;
    wire _3154;
    wire _3155;
    reg [7:0] _3156;
    wire [4:0] _3147;
    wire _3148;
    wire _3149;
    reg [7:0] _3150;
    wire [4:0] _3141;
    wire _3142;
    wire _3143;
    reg [7:0] _3144;
    wire [4:0] _3135;
    wire _3136;
    wire _3137;
    reg [7:0] _3138;
    wire [4:0] _3129;
    wire _3130;
    wire _3131;
    reg [7:0] _3132;
    wire [4:0] _3123;
    wire _3124;
    wire _3125;
    reg [7:0] _3126;
    wire [4:0] _3117;
    wire _3118;
    wire _3119;
    reg [7:0] _3120;
    wire [4:0] _3111;
    wire _3112;
    wire _3113;
    reg [7:0] _3114;
    wire [4:0] _3105;
    wire _3106;
    wire _3107;
    reg [7:0] _3108;
    wire [4:0] _3099;
    wire _3100;
    wire _3101;
    reg [7:0] _3102;
    wire [4:0] _3093;
    wire _3094;
    wire _3095;
    reg [7:0] _3096;
    wire [4:0] _3087;
    wire _3088;
    wire _3089;
    reg [7:0] _3090;
    wire [4:0] _3081;
    wire _3082;
    wire _3083;
    reg [7:0] _3084;
    wire [4:0] _3075;
    wire [4:0] _3057;
    wire [4:0] _3058;
    wire [4:0] _3052;
    wire [4:0] _3053;
    wire [4:0] _3059;
    reg [4:0] _3062;
    wire [4:0] _36;
    wire _3076;
    wire _3077;
    reg [7:0] _3078;
    wire [4:0] _3071;
    wire [4:0] _3072;
    wire [4:0] _37;
    reg [4:0] _3056;
    reg [7:0] _3265;
    wire [7:0] _38;
    wire [7:0] _8553;
    wire [7:0] _8547;
    wire [7:0] _8546;
    wire [7:0] _8545;
    wire [7:0] _8544;
    wire [7:0] _8543;
    wire [2:0] _3331;
    wire _3332;
    wire _3333;
    wire [47:0] _3330;
    reg [47:0] _3334;
    wire [2:0] _3325;
    wire _3326;
    wire _3327;
    reg [47:0] _3328;
    wire [2:0] _3319;
    wire _3320;
    wire _3321;
    reg [47:0] _3322;
    wire [2:0] _3313;
    wire _3314;
    wire _3315;
    reg [47:0] _3316;
    wire [2:0] _3307;
    wire _3308;
    wire _3309;
    reg [47:0] _3310;
    wire [2:0] _3301;
    wire _3302;
    wire _3303;
    reg [47:0] _3304;
    wire [2:0] _3295;
    wire _3296;
    wire _3297;
    reg [47:0] _3298;
    wire [2:0] _3274;
    wire [2:0] _3275;
    wire [2:0] _39;
    reg [2:0] _3272;
    wire _3290;
    wire _3291;
    reg [47:0] _3292;
    wire [2:0] _3285;
    wire [2:0] _3286;
    wire [2:0] _40;
    reg [2:0] _3283;
    reg [47:0] _3335;
    wire [47:0] _41;
    wire [7:0] _8542;
    wire [2:0] _8541;
    reg [7:0] _8548;
    wire [7:0] _8550;
    wire [7:0] _8539;
    wire [7:0] _8538;
    wire [7:0] _8537;
    wire [31:0] _43;
    wire _3336;
    wire _3337;
    wire [31:0] _3339;
    wire [31:0] _44;
    wire [7:0] _8536;
    wire [1:0] _8535;
    reg [7:0] _8540;
    wire [5:0] _8528;
    wire _3366;
    wire _3367;
    wire _3368;
    wire _3370;
    wire _45;
    reg _3365;
    wire _46;
    wire _47;
    wire [7:0] _8529;
    wire _3536;
    wire _3537;
    wire _3534;
    wire _3538;
    reg [7:0] _3528;
    wire [7:0] _3519;
    wire [7:0] _3520;
    wire [7:0] _3400;
    wire [7:0] _3399;
    wire [7:0] _3401;
    wire [7:0] _3397;
    wire [7:0] _3396;
    wire [7:0] _3395;
    wire [7:0] _3394;
    reg [7:0] _3398;
    wire [7:0] _3402;
    wire [7:0] _3403;
    wire [7:0] _3392;
    wire [7:0] _3393;
    wire [7:0] _3404;
    wire [7:0] _3454;
    wire [7:0] _3455;
    wire [7:0] _3457;
    wire [7:0] _3459;
    wire [7:0] _48;
    reg [7:0] f_poe;
    wire [7:0] _3521;
    reg [7:0] _3524;
    wire [7:0] _3514;
    wire _2926;
    wire _2925;
    wire _2923;
    wire _2924;
    wire _2922;
    wire _2921;
    wire _2920;
    wire [2:0] _2919;
    reg _2927;
    wire _2917;
    wire _2916;
    wire _2914;
    wire _2915;
    wire _2913;
    wire _2912;
    wire _2911;
    wire [2:0] _2910;
    reg _2918;
    wire _2908;
    wire _2907;
    wire _2905;
    wire _2906;
    wire _2904;
    wire _2903;
    wire _2902;
    wire [2:0] _2901;
    reg _2909;
    wire _2899;
    wire _2898;
    wire _2896;
    wire _2897;
    wire _2895;
    wire _2894;
    wire _2893;
    wire [2:0] _2892;
    reg _2900;
    wire _2890;
    wire _2889;
    wire _2887;
    wire _2888;
    wire _2886;
    wire _2885;
    wire _2884;
    wire [2:0] _2883;
    reg _2891;
    wire _2881;
    wire _2880;
    wire _2878;
    wire _2879;
    wire _2877;
    wire _2876;
    wire _2875;
    wire [2:0] _2874;
    reg _2882;
    wire _2872;
    wire _2871;
    wire _2869;
    wire _2870;
    wire _2868;
    wire _2867;
    wire _2866;
    wire [2:0] _2865;
    reg _2873;
    wire _2863;
    wire _2862;
    wire _2858;
    wire _2859;
    wire _2857;
    wire _2856;
    wire [3:0] _3486;
    wire [7:0] _3488;
    wire [1:0] _3483;
    wire [5:0] _3482;
    wire [7:0] _3484;
    wire [6:0] _3478;
    wire [7:0] _3480;
    wire _3477;
    wire [7:0] _3481;
    wire _3476;
    wire [7:0] _3485;
    wire _3475;
    wire [7:0] _3489;
    wire [7:0] _3490;
    wire [3:0] _3449;
    wire [7:0] _3451;
    wire [5:0] _3445;
    wire [7:0] _3447;
    wire [6:0] _3441;
    wire [7:0] _3443;
    wire [7:0] _3438;
    wire [7:0] _3437;
    wire [7:0] _3436;
    reg [7:0] _3440;
    wire _3420;
    wire [7:0] _3444;
    wire _3419;
    wire [7:0] _3448;
    wire _3418;
    wire [7:0] _3452;
    wire _3405;
    wire f_a_tx_en;
    wire [7:0] _3453;
    wire [7:0] _3473;
    wire [7:0] _3468;
    wire [7:0] _3467;
    wire [7:0] _3469;
    wire [7:0] _3465;
    wire [7:0] _3464;
    wire [7:0] _3463;
    wire [7:0] _3462;
    reg [7:0] _3466;
    wire [7:0] _3470;
    wire [7:0] _3471;
    wire [7:0] _3389;
    wire [7:0] _3388;
    wire [7:0] _3390;
    wire [7:0] _3386;
    wire [7:0] _3385;
    wire [7:0] _3384;
    wire [7:0] _3383;
    reg [7:0] _3387;
    wire [7:0] f_a_mask;
    wire [7:0] _3460;
    wire [7:0] _3461;
    wire [7:0] _3472;
    wire [7:0] _3474;
    wire [7:0] _3491;
    wire _3380;
    wire f_drive;
    wire _3382;
    wire [7:0] _3492;
    wire [7:0] _3494;
    wire [7:0] _49;
    reg [7:0] f_pout;
    wire _2853;
    wire [23:0] _2848;
    wire [2:0] _2849;
    reg _2864;
    wire [7:0] _2928;
    wire [7:0] _50;
    wire [7:0] _3515;
    reg [7:0] _3518;
    wire [7:0] _3525;
    wire [7:0] _3529;
    wire _3531;
    wire _3532;
    wire _3511;
    wire _3512;
    wire [1:0] _3508;
    wire _3509;
    wire _3513;
    wire _3505;
    wire [5:0] _3503;
    wire _3504;
    wire _3506;
    wire _3502;
    wire _3507;
    wire [3:0] f_trip_now;
    wire [3:0] _3540;
    wire [3:0] _3542;
    wire [3:0] _51;
    reg [3:0] _3500;
    wire [3:0] _52;
    wire [7:0] _8527;
    wire [7:0] _8525;
    wire [7:0] _8524;
    wire [7:0] _8523;
    wire [31:0] _4190;
    wire _4188;
    wire [31:0] _4191;
    wire _4180;
    wire [31:0] _4183;
    wire _4172;
    wire [31:0] _4175;
    wire _4164;
    wire [31:0] _4167;
    wire _4156;
    wire [31:0] _4159;
    wire _4148;
    wire [31:0] _4151;
    wire _4140;
    wire [31:0] _4143;
    wire _4132;
    wire [31:0] _4135;
    wire _4124;
    wire [31:0] _4127;
    wire _4116;
    wire [31:0] _4119;
    wire _4108;
    wire [31:0] _4111;
    wire _4100;
    wire [31:0] _4103;
    wire _4092;
    wire [31:0] _4095;
    wire _4084;
    wire [31:0] _4087;
    wire _4076;
    wire [31:0] _4079;
    wire _4068;
    wire [31:0] _4071;
    wire _4060;
    wire [31:0] _4063;
    wire _4052;
    wire [31:0] _4055;
    wire _4044;
    wire [31:0] _4047;
    wire _4036;
    wire [31:0] _4039;
    wire [7:0] _4028;
    wire [2:0] _4011;
    wire [28:0] _3550;
    wire [28:0] _3552;
    wire [28:0] _3553;
    wire [2:0] _3546;
    wire _3548;
    wire [28:0] _3554;
    wire [28:0] _53;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4008;
    wire [2:0] _3572;
    wire _3568;
    wire _3569;
    wire _3566;
    wire _3570;
    wire [2:0] _3573;
    wire _3563;
    wire _3564;
    wire _3561;
    wire _3560;
    wire _3562;
    wire _3565;
    wire [2:0] _3575;
    wire _3556;
    wire [2:0] _3576;
    wire [2:0] _54;
    reg [2:0] _3559;
    wire _3999;
    wire [2:0] _4001;
    wire [2:0] _3593;
    wire _3589;
    wire _3590;
    wire _3587;
    wire _3591;
    wire [2:0] _3594;
    wire _3584;
    wire _3585;
    wire _3582;
    wire _3581;
    wire _3583;
    wire _3586;
    wire [2:0] _3596;
    wire _3577;
    wire [2:0] _3597;
    wire [2:0] _55;
    reg [2:0] _3580;
    wire _3996;
    wire [2:0] _3998;
    wire [2:0] _4002;
    wire [2:0] _3614;
    wire _3610;
    wire _3611;
    wire _3608;
    wire _3612;
    wire [2:0] _3615;
    wire _3605;
    wire _3606;
    wire _3603;
    wire _3602;
    wire _3604;
    wire _3607;
    wire [2:0] _3617;
    wire _3598;
    wire [2:0] _3618;
    wire [2:0] _56;
    reg [2:0] _3601;
    wire _3992;
    wire [2:0] _3994;
    wire [2:0] _3635;
    wire _3631;
    wire _3632;
    wire _3629;
    wire _3633;
    wire [2:0] _3636;
    wire _3626;
    wire _3627;
    wire _3624;
    wire _3623;
    wire _3625;
    wire _3628;
    wire [2:0] _3638;
    wire _3619;
    wire [2:0] _3639;
    wire [2:0] _57;
    reg [2:0] _3622;
    wire _3989;
    wire [2:0] _3991;
    wire [2:0] _3995;
    wire [2:0] _4003;
    wire [2:0] _3656;
    wire _3652;
    wire _3653;
    wire _3650;
    wire _3654;
    wire [2:0] _3657;
    wire _3647;
    wire _3648;
    wire _3645;
    wire _3644;
    wire _3646;
    wire _3649;
    wire [2:0] _3659;
    wire _3640;
    wire [2:0] _3660;
    wire [2:0] _58;
    reg [2:0] _3643;
    wire _3984;
    wire [2:0] _3986;
    wire [2:0] _3677;
    wire _3673;
    wire _3674;
    wire _3671;
    wire _3675;
    wire [2:0] _3678;
    wire _3668;
    wire _3669;
    wire _3666;
    wire _3665;
    wire _3667;
    wire _3670;
    wire [2:0] _3680;
    wire _3661;
    wire [2:0] _3681;
    wire [2:0] _59;
    reg [2:0] _3664;
    wire _3981;
    wire [2:0] _3983;
    wire [2:0] _3987;
    wire [2:0] _3698;
    wire _3694;
    wire _3695;
    wire _3692;
    wire _3696;
    wire [2:0] _3699;
    wire _3689;
    wire _3690;
    wire _3687;
    wire _3686;
    wire _3688;
    wire _3691;
    wire [2:0] _3701;
    wire _3682;
    wire [2:0] _3702;
    wire [2:0] _60;
    reg [2:0] _3685;
    wire _3977;
    wire [2:0] _3979;
    wire [2:0] _3719;
    wire _3715;
    wire _3716;
    wire _3713;
    wire _3717;
    wire [2:0] _3720;
    wire _3710;
    wire _3711;
    wire _3708;
    wire _3707;
    wire _3709;
    wire _3712;
    wire [2:0] _3722;
    wire _3703;
    wire [2:0] _3723;
    wire [2:0] _61;
    reg [2:0] _3706;
    wire _3974;
    wire [2:0] _3976;
    wire [2:0] _3980;
    wire [2:0] _3988;
    wire [2:0] _4004;
    wire _3969;
    wire _3968;
    wire _3970;
    wire _3966;
    wire _3965;
    wire _3967;
    wire _3971;
    wire _3962;
    wire _3961;
    wire _3963;
    wire _3959;
    wire _3958;
    wire _3960;
    wire _3964;
    wire _3972;
    wire [2:0] _4005;
    wire [2:0] _3742;
    wire _3738;
    wire _3739;
    wire _3736;
    wire _3740;
    wire [2:0] _3743;
    wire _3733;
    wire _3734;
    wire _3732;
    wire _3735;
    wire [2:0] _3745;
    wire _3726;
    wire [2:0] _3731;
    wire _3724;
    wire [2:0] _3746;
    wire [2:0] _62;
    reg [2:0] _3729;
    wire _3947;
    wire _3946;
    wire _3948;
    wire [2:0] _3950;
    wire [2:0] _3764;
    wire _3760;
    wire _3761;
    wire _3758;
    wire _3762;
    wire [2:0] _3765;
    wire _3755;
    wire _3756;
    wire _3754;
    wire _3757;
    wire [2:0] _3767;
    wire _3748;
    wire [2:0] _3753;
    wire _3747;
    wire [2:0] _3768;
    wire [2:0] _63;
    reg [2:0] _3751;
    wire _3942;
    wire _3941;
    wire _3943;
    wire [2:0] _3945;
    wire _3951;
    wire [2:0] _3952;
    wire [2:0] _3786;
    wire _3782;
    wire _3783;
    wire _3780;
    wire _3784;
    wire [2:0] _3787;
    wire _3777;
    wire _3778;
    wire _3776;
    wire _3779;
    wire [2:0] _3789;
    wire _3770;
    wire [2:0] _3775;
    wire _3769;
    wire [2:0] _3790;
    wire [2:0] _64;
    reg [2:0] _3773;
    wire _3935;
    wire _3934;
    wire _3936;
    wire [2:0] _3938;
    wire [2:0] _3808;
    wire _3804;
    wire _3805;
    wire _3802;
    wire _3806;
    wire [2:0] _3809;
    wire _3799;
    wire _3800;
    wire _3798;
    wire _3801;
    wire [2:0] _3811;
    wire _3792;
    wire [2:0] _3797;
    wire _3791;
    wire [2:0] _3812;
    wire [2:0] _65;
    reg [2:0] _3795;
    wire _3930;
    wire _3929;
    wire _3931;
    wire [2:0] _3933;
    wire _3939;
    wire [2:0] _3940;
    wire _3953;
    wire [2:0] _3954;
    wire [2:0] _3830;
    wire _3826;
    wire _3827;
    wire _3824;
    wire _3828;
    wire [2:0] _3831;
    wire _3821;
    wire _3822;
    wire _3820;
    wire _3823;
    wire [2:0] _3833;
    wire _3814;
    wire [2:0] _3819;
    wire _3813;
    wire [2:0] _3834;
    wire [2:0] _66;
    reg [2:0] _3817;
    wire _3921;
    wire _3920;
    wire _3922;
    wire [2:0] _3924;
    wire [2:0] _3852;
    wire _3848;
    wire _3849;
    wire _3846;
    wire _3850;
    wire [2:0] _3853;
    wire _3843;
    wire _3844;
    wire _3842;
    wire _3845;
    wire [2:0] _3855;
    wire _3836;
    wire [2:0] _3841;
    wire _3835;
    wire [2:0] _3856;
    wire [2:0] _67;
    reg [2:0] _3839;
    wire _3916;
    wire _3915;
    wire _3917;
    wire [2:0] _3919;
    wire _3925;
    wire [2:0] _3926;
    wire [2:0] _3874;
    wire _3870;
    wire _3871;
    wire _3868;
    wire _3872;
    wire [2:0] _3875;
    wire _3865;
    wire _3866;
    wire _3864;
    wire _3867;
    wire [2:0] _3877;
    wire _3858;
    wire [2:0] _3863;
    wire _3857;
    wire [2:0] _3878;
    wire [2:0] _68;
    reg [2:0] _3861;
    wire _3909;
    wire _3908;
    wire _3910;
    wire [2:0] _3912;
    wire [2:0] _3896;
    wire _3892;
    wire _3893;
    wire _3890;
    wire _3894;
    wire [2:0] _3897;
    wire _3887;
    wire _3888;
    wire _3886;
    wire _3889;
    wire [2:0] _3899;
    wire _3880;
    wire [2:0] _3885;
    wire _3879;
    wire [2:0] _3900;
    wire [2:0] _69;
    reg [2:0] _3883;
    wire _3904;
    wire _3903;
    wire _3905;
    wire [2:0] _3907;
    wire _3913;
    wire [2:0] _3914;
    wire _3927;
    wire [2:0] _3928;
    wire _3955;
    wire [2:0] _3956;
    wire [2:0] _3957;
    wire [2:0] _4006;
    wire [2:0] _3901;
    wire _4007;
    wire [28:0] _4010;
    wire [31:0] _4012;
    wire [47:0] _4013;
    reg [47:0] _4016;
    wire [47:0] _70;
    wire [5:0] _4027;
    wire [1:0] _4025;
    reg [1:0] _2939;
    wire [1:0] _4026;
    wire [1:0] _2972;
    wire [1:0] _2974;
    reg [1:0] _2977;
    wire [19:0] _4029;
    wire [31:0] _4031;
    wire [31:0] _4032;
    wire [30:0] _4033;
    wire [31:0] _4035;
    wire [31:0] _4040;
    wire [30:0] _4041;
    wire [31:0] _4043;
    wire [31:0] _4048;
    wire [30:0] _4049;
    wire [31:0] _4051;
    wire [31:0] _4056;
    wire [30:0] _4057;
    wire [31:0] _4059;
    wire [31:0] _4064;
    wire [30:0] _4065;
    wire [31:0] _4067;
    wire [31:0] _4072;
    wire [30:0] _4073;
    wire [31:0] _4075;
    wire [31:0] _4080;
    wire [30:0] _4081;
    wire [31:0] _4083;
    wire [31:0] _4088;
    wire [30:0] _4089;
    wire [31:0] _4091;
    wire [31:0] _4096;
    wire [30:0] _4097;
    wire [31:0] _4099;
    wire [31:0] _4104;
    wire [30:0] _4105;
    wire [31:0] _4107;
    wire [31:0] _4112;
    wire [30:0] _4113;
    wire [31:0] _4115;
    wire [31:0] _4120;
    wire [30:0] _4121;
    wire [31:0] _4123;
    wire [31:0] _4128;
    wire [30:0] _4129;
    wire [31:0] _4131;
    wire [31:0] _4136;
    wire [30:0] _4137;
    wire [31:0] _4139;
    wire [31:0] _4144;
    wire [30:0] _4145;
    wire [31:0] _4147;
    wire [31:0] _4152;
    wire [30:0] _4153;
    wire [31:0] _4155;
    wire [31:0] _4160;
    wire [30:0] _4161;
    wire [31:0] _4163;
    wire [31:0] _4168;
    wire [30:0] _4169;
    wire [31:0] _4171;
    wire [31:0] _4176;
    wire [30:0] _4177;
    wire [31:0] _4179;
    wire [31:0] _4184;
    wire [30:0] _4185;
    wire [31:0] _4187;
    wire [31:0] _4192;
    reg _2990;
    reg _2943;
    wire _4021;
    wire [31:0] _4193;
    reg _4019;
    wire _4020;
    wire [31:0] _4195;
    wire [31:0] _71;
    reg [31:0] _4024;
    wire [31:0] _72;
    wire [7:0] _8522;
    wire [2:0] _8521;
    reg [7:0] _8531;
    wire [7:0] _8519;
    wire [7:0] _8517;
    wire [7:0] _8515;
    wire [7:0] _8513;
    wire [7:0] _8511;
    wire [7:0] _8509;
    wire [7:0] _8507;
    wire [7:0] _8505;
    wire [2:0] _8503;
    reg [7:0] _8520;
    wire _8502;
    wire [7:0] _8532;
    wire [7:0] _73;
    wire [7:0] _8499;
    wire [7:0] _8498;
    wire [7:0] _8496;
    wire [15:0] _74;
    wire [7:0] _8495;
    wire [7:0] _75;
    wire [3:0] _8493;
    wire [7:0] _8494;
    wire [7:0] _8491;
    wire [3:0] _8489;
    wire [7:0] _8490;
    wire [23:0] _4199;
    wire [23:0] _76;
    wire [7:0] _8487;
    wire [7:0] _8486;
    wire [7:0] _8485;
    wire [7:0] _8484;
    wire [7:0] _8483;
    wire [7:0] _4235;
    wire _4231;
    wire _4232;
    wire _4223;
    wire _4220;
    wire _4221;
    wire _4217;
    wire _4214;
    wire _4215;
    wire _4216;
    wire _4218;
    wire _4222;
    wire _4224;
    wire _4210;
    wire _4225;
    wire _4226;
    wire _4233;
    wire [7:0] _4236;
    wire [7:0] _4238;
    wire [7:0] _77;
    reg [7:0] _4229;
    wire [7:0] _4277;
    wire _4273;
    wire _4274;
    wire _4265;
    wire _4262;
    wire _4263;
    wire _4259;
    wire _4256;
    wire _4257;
    wire _4258;
    wire _4260;
    wire _4264;
    wire _4266;
    wire _4209;
    wire _4251;
    wire _4252;
    wire _4267;
    wire _4268;
    wire _4275;
    wire [7:0] _4278;
    wire [7:0] _4280;
    wire [7:0] _78;
    reg [7:0] _4271;
    wire [7:0] _4323;
    wire _4319;
    wire _4320;
    wire _4313;
    wire _4314;
    wire _4321;
    wire [7:0] _4324;
    wire [7:0] _4326;
    wire [7:0] _79;
    reg [7:0] _4317;
    wire [7:0] _4336;
    wire _4332;
    wire _4333;
    wire _4334;
    wire [7:0] _4337;
    wire [7:0] _4339;
    wire [7:0] _80;
    reg [7:0] _4330;
    wire [7:0] _4372;
    wire _4368;
    wire _4369;
    wire _4363;
    wire _4370;
    wire [7:0] _4373;
    wire _4353;
    wire _4352;
    wire _4354;
    wire _4355;
    wire _81;
    reg _4202;
    wire [7:0] _4375;
    wire [7:0] _82;
    reg [7:0] _4366;
    wire [39:0] _4376;
    wire [39:0] _83;
    wire [7:0] _8482;
    wire [3:0] _8481;
    reg [7:0] _8500;
    wire [7:0] _8478;
    wire [6:0] _84;
    wire [7:0] _8476;
    wire [7:0] _8475;
    wire [4:0] _8472;
    wire _8470;
    wire [7:0] _8473;
    wire [7:0] _8469;
    wire [7:0] _8468;
    wire [7:0] _8467;
    wire [7:0] _8466;
    wire _4409;
    wire _4414;
    wire _4398;
    wire _4403;
    wire _4415;
    wire _4391;
    wire _4392;
    wire _4416;
    wire _4421;
    wire _4423;
    wire _85;
    reg _4419;
    wire _86;
    wire _4424;
    wire _4440;
    wire _4445;
    wire _4447;
    wire _87;
    reg _4443;
    wire _88;
    wire _89;
    wire _90;
    wire [7:0] _8465;
    wire [3:0] _4456;
    wire _4458;
    wire [7:0] _4459;
    wire [7:0] _4460;
    wire [7:0] _91;
    reg [7:0] _2841;
    wire [3:0] _4461;
    wire _4463;
    wire [7:0] _4464;
    wire [7:0] _4465;
    wire [7:0] _92;
    reg [7:0] _2844;
    wire [3:0] _4466;
    wire _4468;
    wire [7:0] _4469;
    wire [7:0] _4470;
    wire [7:0] _93;
    reg [7:0] _2847;
    wire [3:0] _8463;
    reg [7:0] _8479;
    wire [7:0] _8461;
    wire [2:0] _4522;
    wire [2:0] _4492;
    wire [2:0] _4493;
    wire [2:0] _4523;
    wire [2:0] _4525;
    wire [2:0] _4527;
    wire [2:0] _94;
    reg [2:0] _4489;
    wire [7:0] _4586;
    wire [2:0] _4579;
    wire [2:0] _4549;
    wire [2:0] _4550;
    wire [2:0] _4580;
    wire [2:0] _4582;
    wire [2:0] _4584;
    wire [2:0] _95;
    reg [2:0] _4546;
    wire [7:0] _4585;
    wire [15:0] _4587;
    wire [15:0] _96;
    wire [7:0] _8460;
    wire [7:0] _8459;
    wire [7:0] _8458;
    wire [23:0] _4604;
    wire [3:0] _4600;
    wire _4602;
    wire _4598;
    wire _4596;
    wire _4599;
    wire _4603;
    wire [23:0] _4605;
    wire [23:0] _4606;
    wire [23:0] _4607;
    wire [23:0] _97;
    reg [23:0] _4593;
    wire [7:0] _8457;
    wire [31:0] _4608;
    wire [31:0] _4609;
    wire [31:0] _98;
    reg [31:0] ts_reg;
    wire [31:0] _99;
    wire [7:0] _8456;
    wire [5:0] _100;
    wire [7:0] _8455;
    wire [2:0] _4688;
    wire [2:0] _4690;
    wire [2:0] _101;
    reg [2:0] _4687;
    wire [2:0] _102;
    wire _4683;
    wire [2:0] _4673;
    wire [2:0] _4670;
    wire [2:0] _4674;
    wire [2:0] _4666;
    wire [2:0] _4667;
    wire [2:0] _4675;
    wire _4658;
    wire _4651;
    wire _4652;
    wire _4653;
    wire _4654;
    wire _4659;
    wire _4660;
    wire _4644;
    wire _4645;
    wire _4643;
    wire _4646;
    wire _4647;
    wire _4648;
    wire _4640;
    wire _4641;
    wire _4698;
    wire _4700;
    wire [1:0] _4702;
    wire _4695;
    wire _4697;
    wire [1:0] _4704;
    wire [1:0] _4705;
    wire [1:0] _103;
    reg [1:0] _4637;
    wire _4638;
    wire _4639;
    wire _4642;
    wire _4649;
    wire _104;
    reg f_tw_v;
    wire _4631;
    wire _4632;
    wire _105;
    reg _1768;
    wire _4628;
    wire _4627;
    wire _4629;
    wire _4625;
    wire _4622;
    wire _4617;
    wire _4618;
    wire _4619;
    wire _4620;
    wire _4623;
    wire [1:0] _1841;
    wire _1843;
    wire _4708;
    wire _1745;
    wire _1746;
    wire _4709;
    wire _106;
    reg _1812;
    wire _4624;
    wire _4626;
    wire _4630;
    wire _4633;
    wire _4614;
    wire _4613;
    wire _4615;
    wire _4634;
    wire _4650;
    wire _4661;
    wire [2:0] _4676;
    wire _4678;
    wire _4679;
    wire _4684;
    wire _4716;
    wire _4712;
    wire _4711;
    wire _4713;
    wire _4714;
    wire _107;
    reg _3497;
    wire _4718;
    wire _108;
    reg _4682;
    wire _109;
    wire _110;
    wire _4361;
    wire [7:0] _4720;
    wire [7:0] _4721;
    wire [7:0] _4723;
    wire [7:0] _111;
    reg [7:0] _1834;
    wire _4730;
    wire _4732;
    wire _462;
    wire _458;
    wire _463;
    wire [23:0] _451;
    wire [23:0] _4726;
    wire [23:0] _4725;
    wire [23:0] _4727;
    wire [23:0] _4728;
    wire [23:0] _112;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _452;
    wire _447;
    wire _453;
    wire _454;
    wire _464;
    wire _4733;
    wire _4735;
    wire _113;
    reg _457;
    wire [3:0] _4744;
    wire _4746;
    wire _4741;
    wire _4742;
    wire _4739;
    wire _4737;
    wire _4738;
    wire _4740;
    wire _4743;
    wire _4747;
    wire [7:0] _4748;
    wire [7:0] _114;
    reg [7:0] _441;
    wire [7:0] _442;
    wire _444;
    wire _445;
    wire _4750;
    wire _4752;
    wire _115;
    reg f_tr_first;
    wire _427;
    wire _422;
    wire _423;
    wire _428;
    wire _446;
    wire _4360;
    wire _4362;
    wire [7:0] _116;
    reg [7:0] _1705;
    wire [7:0] _1702;
    wire _4357;
    wire _4358;
    wire _4753;
    wire _4754;
    wire _117;
    reg _1700;
    wire _4755;
    wire _118;
    reg f_tr_on;
    wire _1696;
    wire _1695;
    wire _1697;
    wire _4356;
    wire _4359;
    wire _4756;
    wire _4758;
    wire _4760;
    wire _119;
    reg _2983;
    wire _120;
    wire _4327;
    wire _4765;
    wire _4767;
    wire _121;
    reg _4763;
    wire _122;
    wire _4768;
    wire f_pkt_drop1;
    wire _123;
    wire _4770;
    wire f_pkt_drop0;
    wire _124;
    wire _4777;
    wire _4775;
    wire _4311;
    wire _4304;
    wire _4312;
    wire _4249;
    wire _4245;
    wire _4250;
    wire _4772;
    wire _125;
    wire _4773;
    wire _4774;
    wire _4776;
    wire _4778;
    wire _4780;
    wire _4782;
    wire _126;
    reg _2980;
    wire _127;
    wire [7:0] _8453;
    wire _4784;
    wire [7:0] _4785;
    wire [7:0] _4786;
    wire [7:0] _128;
    reg [7:0] _2838;
    wire [7:0] _8452;
    wire [7:0] _8450;
    wire _129;
    wire _130;
    wire _131;
    wire _8447;
    wire _132;
    wire _8446;
    wire _2944;
    wire _2945;
    wire _133;
    wire _4796;
    wire _4795;
    wire _4797;
    wire _4798;
    wire _4800;
    wire _4789;
    wire _4788;
    wire _4790;
    wire _4791;
    wire _134;
    reg _4794;
    wire _4802;
    wire _4804;
    wire _135;
    reg _3018;
    wire [3:0] _4821;
    wire [3:0] _4819;
    wire [3:0] _4822;
    wire _3279;
    wire [2:0] _4810;
    wire _4812;
    wire _4808;
    wire _4809;
    wire _4813;
    wire _4816;
    wire _136;
    reg _3278;
    wire _3280;
    wire _3267;
    wire _3268;
    wire _3269;
    wire _4817;
    wire [3:0] _4823;
    reg [3:0] _4826;
    wire [3:0] _137;
    wire _3012;
    wire _3013;
    wire [4:0] _4830;
    wire [3:0] _4827;
    wire _4829;
    wire [4:0] _4831;
    wire [4:0] _4832;
    wire [4:0] _138;
    reg [4:0] _3005;
    wire [5:0] _3006;
    wire _3007;
    wire _3008;
    wire _3002;
    wire _3009;
    wire [4:0] _4837;
    wire _4836;
    wire [5:0] _4838;
    wire [3:0] _4833;
    wire _4835;
    wire [5:0] _4839;
    wire [5:0] _4840;
    wire [5:0] _139;
    reg [5:0] _2993;
    wire [4:0] _2994;
    wire _2996;
    wire [4:0] _2998;
    wire [5:0] _2999;
    wire _3000;
    wire _3001;
    wire _3010;
    wire _3014;
    wire _3015;
    wire _3019;
    wire _140;
    wire _4845;
    wire _4847;
    wire _4843;
    wire _4849;
    wire _4850;
    wire _4851;
    wire _4841;
    wire _4852;
    wire _4854;
    wire _141;
    reg _2949;
    wire _142;
    wire [1:0] _8376;
    wire [1:0] _8372;
    wire _8363;
    wire [1:0] _8365;
    wire _8362;
    wire [1:0] _8367;
    wire _8361;
    wire [1:0] _8369;
    wire [1:0] _8370;
    wire [7:0] _1685;
    wire _1687;
    wire _1678;
    wire [15:0] _1673;
    wire _1674;
    wire _1675;
    wire _1672;
    wire _1676;
    wire _1679;
    wire [3:0] _1669;
    wire _1671;
    wire _1680;
    wire _1667;
    wire _1663;
    wire _1664;
    wire _1661;
    wire _1665;
    wire _1668;
    wire _1659;
    wire [15:0] _1654;
    wire _1655;
    wire _1652;
    wire _1656;
    wire _1650;
    wire _1657;
    wire _1660;
    wire [1:0] _1649;
    reg _1681;
    wire _1648;
    wire _1682;
    wire [15:0] _1633;
    wire _1635;
    wire [16:0] _1628;
    wire [15:0] _1623;
    wire [15:0] _1621;
    wire [15:0] _1620;
    wire _1618;
    wire _1619;
    wire [15:0] _1622;
    wire [15:0] _1624;
    wire [16:0] _1625;
    wire [16:0] _1626;
    reg [16:0] _1629;
    wire _1630;
    wire _1631;
    wire [15:0] _1613;
    wire _1615;
    wire [13:0] _1605;
    wire [16:0] _1606;
    wire [15:0] _1602;
    wire [15:0] _1600;
    wire [15:0] _1599;
    wire _1597;
    wire _1598;
    wire [15:0] _1601;
    wire [15:0] _1603;
    wire [16:0] _1604;
    wire [16:0] _1607;
    reg [16:0] _1610;
    wire [16:0] _1595;
    wire _1611;
    wire _1612;
    wire _1616;
    wire _1632;
    wire [1:0] _1537;
    reg [15:0] _1592;
    wire _1594;
    wire _1636;
    wire [7:0] _1586;
    wire _1588;
    wire _1589;
    wire _1585;
    wire _1590;
    wire [7:0] _1579;
    wire [7:0] _1577;
    wire [7:0] _1578;
    wire [7:0] _1580;
    wire _1582;
    wire _1583;
    wire _1591;
    wire _1637;
    wire _1647;
    wire _1683;
    wire _1684;
    wire _1688;
    wire f_fire3;
    wire [7:0] _1106;
    wire _1108;
    wire _1094;
    wire _1090;
    wire _1091;
    wire _1088;
    wire _1092;
    wire _1095;
    wire [3:0] _1085;
    wire _1087;
    wire _1096;
    wire _1080;
    wire _1076;
    wire _1077;
    wire _1074;
    wire _1078;
    wire _1081;
    wire _1072;
    wire [15:0] _1067;
    wire _1068;
    wire _1062;
    wire _1069;
    wire _1060;
    wire _1070;
    wire _1073;
    wire [1:0] _1059;
    reg _1097;
    wire _1058;
    wire _1098;
    wire [15:0] _934;
    wire _936;
    wire [15:0] _924;
    wire [15:0] _922;
    wire [15:0] _921;
    wire _919;
    wire _920;
    wire [15:0] _923;
    wire [15:0] _925;
    wire [16:0] _926;
    wire [16:0] _927;
    reg [16:0] _930;
    wire _931;
    wire _932;
    wire [15:0] _914;
    wire _916;
    wire [16:0] _907;
    wire [15:0] _545;
    wire [15:0] _540;
    wire [15:0] _539;
    wire _537;
    wire _538;
    wire [15:0] _541;
    wire [15:0] _546;
    wire [16:0] _547;
    wire [16:0] _908;
    reg [16:0] _911;
    wire [16:0] _527;
    wire _912;
    wire _913;
    wire _917;
    wire _933;
    wire [1:0] _513;
    reg [15:0] _523;
    wire _525;
    wire _937;
    wire [7:0] _507;
    wire _509;
    wire _510;
    wire _497;
    wire _511;
    wire [7:0] _490;
    wire [7:0] _488;
    wire [7:0] _489;
    wire [7:0] _491;
    wire _493;
    wire _8088;
    wire [127:0] _8089;
    wire [2:0] _8080;
    wire [2:0] _8082;
    wire [2:0] _8076;
    wire _8071;
    wire [2:0] _8073;
    wire [7:0] _2967;
    wire _2969;
    wire _2970;
    wire _2965;
    wire _2966;
    wire f_unexp_now;
    wire _4858;
    wire _4859;
    wire _4861;
    wire _4862;
    wire _4857;
    wire _4855;
    wire _4863;
    wire _143;
    reg _2962;
    wire _2963;
    wire [15:0] _8065;
    wire _8061;
    wire [14:0] _8060;
    wire [15:0] _8062;
    wire [15:0] _8057;
    wire [15:0] _8058;
    wire _8054;
    wire _8055;
    wire _8056;
    wire [15:0] _8059;
    wire _8051;
    wire _8052;
    wire [15:0] _8063;
    wire _8049;
    wire _599;
    wire _603;
    wire _597;
    wire _604;
    wire _592;
    wire [5:0] _4912;
    wire [5:0] _144;
    reg [5:0] f_pf_loc;
    wire [5:0] _4904;
    wire [5:0] _4903;
    wire [5:0] _4905;
    wire _4901;
    wire _4900;
    wire _4902;
    wire [5:0] _4906;
    wire [5:0] _4897;
    wire [5:0] _4896;
    wire [5:0] _4898;
    wire _4894;
    wire _4893;
    wire _4895;
    wire [5:0] _4899;
    wire _1641;
    wire _1640;
    wire _1642;
    wire _1643;
    wire _1644;
    wire [3:0] _1638;
    reg _1645;
    wire _1646;
    wire _4891;
    wire _4889;
    wire _4887;
    wire _942;
    wire _941;
    wire _943;
    wire _947;
    wire _948;
    wire [3:0] _939;
    reg _1050;
    wire _1051;
    wire _4886;
    wire _4888;
    wire _4890;
    wire _4892;
    wire [5:0] _4907;
    wire _4908;
    wire _4909;
    wire _4885;
    wire _4910;
    wire _4880;
    wire _4881;
    wire _4882;
    wire _4875;
    wire _4876;
    wire _4877;
    wire _4870;
    wire _4871;
    wire _4872;
    wire [5:0] _4879;
    wire [5:0] _4874;
    wire [5:0] _4869;
    wire [7:0] _1470;
    wire _1472;
    wire _1463;
    wire _1459;
    wire _1460;
    wire _1457;
    wire _1461;
    wire _1464;
    wire [3:0] _1454;
    wire _1456;
    wire _1465;
    wire _1452;
    wire _1448;
    wire _1449;
    wire _1446;
    wire _1450;
    wire _1453;
    wire _1444;
    wire [15:0] _1439;
    wire _1440;
    wire _1434;
    wire _1441;
    wire _1432;
    wire _1442;
    wire _1445;
    wire [1:0] _1431;
    reg _1466;
    wire _1430;
    wire _1467;
    wire _1423;
    wire _1422;
    wire _1424;
    wire _1425;
    wire _1426;
    wire [3:0] _1420;
    reg _1427;
    wire _1428;
    wire [15:0] _1415;
    wire _1417;
    wire [15:0] _1405;
    wire [15:0] _1403;
    wire [15:0] _1402;
    wire _1400;
    wire _1401;
    wire [15:0] _1404;
    wire [15:0] _1406;
    wire [16:0] _1407;
    wire [16:0] _1408;
    reg [16:0] _1411;
    wire _1412;
    wire _1413;
    wire [15:0] _1395;
    wire _1397;
    wire [16:0] _1388;
    wire [15:0] _1338;
    wire [15:0] _1333;
    wire [15:0] _1332;
    wire _1330;
    wire _1331;
    wire [15:0] _1334;
    wire [15:0] _1339;
    wire [16:0] _1340;
    wire [16:0] _1389;
    reg [16:0] _1392;
    wire [16:0] _1328;
    wire _1393;
    wire _1394;
    wire _1398;
    wire _1414;
    wire [1:0] _1324;
    reg [15:0] _1325;
    wire _1327;
    wire _1418;
    wire [7:0] _1318;
    wire _1320;
    wire _1321;
    wire _1317;
    wire _1322;
    wire [7:0] _1311;
    wire [7:0] _1309;
    wire [7:0] _1310;
    wire [7:0] _1312;
    wire _1314;
    wire _1315;
    wire _1323;
    wire _1419;
    wire _1429;
    wire _1468;
    wire _1469;
    wire _1473;
    wire f_fire2;
    wire [1:0] _1477;
    wire _1140;
    wire f_valid3;
    wire [7:0] _1130;
    wire f_valid2;
    wire [7:0] _1124;
    wire [7:0] _1118;
    wire [7:0] _1112;
    wire [7:0] _1113;
    wire [7:0] _1119;
    wire [7:0] _1125;
    wire [7:0] f_relevant;
    wire [7:0] _1132;
    wire _1134;
    wire _1135;
    wire f_amb_now;
    wire _1137;
    wire _1141;
    wire [7:0] _1104;
    wire [7:0] _4917;
    wire [7:0] _4918;
    wire _4914;
    wire [7:0] _4916;
    wire _4913;
    wire [7:0] _4919;
    wire [7:0] _4921;
    wire [7:0] _145;
    reg [7:0] _1103;
    wire [7:0] f_multi_eff;
    wire [7:0] _1304;
    wire _1306;
    wire _1297;
    wire _1293;
    wire _1294;
    wire _1291;
    wire _1295;
    wire _1298;
    wire [15:0] _1082;
    wire _4926;
    wire _4925;
    wire _4927;
    wire _4924;
    wire _4928;
    wire _4923;
    wire _4929;
    wire [14:0] _4922;
    wire [15:0] _4930;
    wire [15:0] _146;
    reg [15:0] _1084;
    wire [3:0] _1288;
    wire _1290;
    wire _1299;
    wire _1286;
    wire _1282;
    wire _1283;
    wire _1280;
    wire _1284;
    wire _1287;
    wire _1278;
    wire [15:0] _1273;
    wire _1274;
    wire _1268;
    wire _1275;
    wire _1266;
    wire _1276;
    wire _1279;
    wire [1:0] _1265;
    reg _1300;
    wire [1:0] _4931;
    wire [1:0] _4932;
    wire [1:0] _147;
    reg [1:0] _1055;
    wire _1057;
    wire _1264;
    wire _1301;
    wire _4936;
    wire _4934;
    wire _4937;
    wire _4939;
    wire _4941;
    wire _148;
    reg _1049;
    wire [7:0] _5445;
    wire _5446;
    wire [7:0] _5411;
    wire [7:0] _5412;
    wire [15:0] _5413;
    wire [15:0] _5407;
    wire [14:0] _5405;
    wire [15:0] _5406;
    wire [15:0] _5408;
    wire [14:0] _5402;
    wire [15:0] _5403;
    wire [14:0] _5395;
    wire [15:0] _5396;
    wire [15:0] _5398;
    wire [14:0] _5392;
    wire [15:0] _5393;
    wire [14:0] _5385;
    wire [15:0] _5386;
    wire [15:0] _5388;
    wire [14:0] _5382;
    wire [15:0] _5383;
    wire [14:0] _5375;
    wire [15:0] _5376;
    wire [15:0] _5378;
    wire [14:0] _5372;
    wire [15:0] _5373;
    wire [14:0] _5365;
    wire [15:0] _5366;
    wire [15:0] _5368;
    wire [14:0] _5362;
    wire [15:0] _5363;
    wire [14:0] _5355;
    wire [15:0] _5356;
    wire [15:0] _5358;
    wire [14:0] _5352;
    wire [15:0] _5353;
    wire [14:0] _5345;
    wire [15:0] _5346;
    wire [15:0] _5348;
    wire [14:0] _5342;
    wire [15:0] _5343;
    wire [14:0] _5335;
    wire [15:0] _5336;
    wire [15:0] _5338;
    wire [14:0] _5332;
    wire [15:0] _5333;
    wire [15:0] _5328;
    wire [15:0] _5329;
    wire _5330;
    wire [15:0] _5339;
    wire _5340;
    wire [15:0] _5349;
    wire _5350;
    wire [15:0] _5359;
    wire _5360;
    wire [15:0] _5369;
    wire _5370;
    wire [15:0] _5379;
    wire _5380;
    wire [15:0] _5389;
    wire _5390;
    wire [15:0] _5399;
    wire _5400;
    wire [15:0] _5409;
    wire [7:0] _5323;
    wire [6:0] _5320;
    wire [7:0] _5322;
    wire [7:0] _5324;
    wire [6:0] _5317;
    wire [7:0] _5319;
    wire [6:0] _5310;
    wire [7:0] _5312;
    wire [7:0] _5314;
    wire [6:0] _5307;
    wire [7:0] _5309;
    wire [6:0] _5300;
    wire [7:0] _5302;
    wire [7:0] _5304;
    wire [6:0] _5297;
    wire [7:0] _5299;
    wire [6:0] _5290;
    wire [7:0] _5292;
    wire [7:0] _5294;
    wire [6:0] _5287;
    wire [7:0] _5289;
    wire [6:0] _5280;
    wire [7:0] _5282;
    wire [7:0] _5284;
    wire [6:0] _5277;
    wire [7:0] _5279;
    wire [6:0] _5270;
    wire [7:0] _5272;
    wire [7:0] _5274;
    wire [6:0] _5267;
    wire [7:0] _5269;
    wire [6:0] _5260;
    wire [7:0] _5262;
    wire [7:0] _5264;
    wire [6:0] _5257;
    wire [7:0] _5259;
    wire [6:0] _5250;
    wire [7:0] _5252;
    wire [7:0] _5254;
    wire [6:0] _5247;
    wire [7:0] _5249;
    reg [7:0] _5243;
    wire _4963;
    wire [7:0] _5244;
    wire [7:0] _4962;
    wire [7:0] _5245;
    wire _5246;
    wire [7:0] _5255;
    wire _5256;
    wire [7:0] _5265;
    wire _5266;
    wire [7:0] _5275;
    wire _5276;
    wire [7:0] _5285;
    wire _5286;
    wire [7:0] _5295;
    wire _5296;
    wire [7:0] _5305;
    wire _5306;
    wire [7:0] _5315;
    wire _5316;
    wire [7:0] _5325;
    wire [15:0] _5326;
    wire _4956;
    wire [15:0] _4959;
    wire _5417;
    wire [15:0] _5419;
    wire [15:0] _5415;
    wire [15:0] _5420;
    wire [15:0] _149;
    reg [15:0] _4198;
    wire _5436;
    wire _5432;
    wire _5430;
    wire _5431;
    wire _5433;
    wire _5428;
    wire _5434;
    wire _5438;
    wire _5440;
    wire _150;
    reg _4954;
    wire [15:0] _4960;
    reg [15:0] _5414;
    wire _5444;
    wire _5442;
    wire _5447;
    wire _4947;
    reg _4950;
    wire _4946;
    wire _4951;
    wire _5448;
    wire [1:0] _4942;
    wire _4944;
    wire _4945;
    wire _5450;
    wire _151;
    reg _1045;
    wire [15:0] _5465;
    wire [15:0] _5473;
    wire _5475;
    wire _5452;
    wire _5476;
    wire _5478;
    wire _5479;
    wire _5480;
    wire _5481;
    wire _5483;
    wire _5485;
    wire _152;
    reg _1042;
    wire [2:0] _5489;
    wire [3:0] _5486;
    wire _5488;
    wire [2:0] _5490;
    wire [2:0] _5491;
    wire [2:0] _153;
    reg [2:0] _1035;
    wire [1:0] _1036;
    wire _1038;
    wire _1039;
    wire _1046;
    wire _5499;
    wire _5500;
    wire [4:0] _5495;
    wire _5497;
    wire _5492;
    wire _5494;
    wire _5498;
    wire _5501;
    wire [7:0] _5502;
    wire [7:0] _5503;
    wire [7:0] _154;
    reg [7:0] _5471;
    wire _5511;
    wire _5512;
    wire [4:0] _5507;
    wire _5509;
    wire _5504;
    wire _5506;
    wire _5510;
    wire _5513;
    wire [7:0] _5514;
    wire [7:0] _5515;
    wire [7:0] _155;
    reg [7:0] _5468;
    wire [15:0] _5472;
    wire _5523;
    wire _5524;
    wire [4:0] _5519;
    wire _5521;
    wire _5516;
    wire _5518;
    wire _5522;
    wire _5525;
    wire [7:0] _5526;
    wire [7:0] _5527;
    wire [7:0] _156;
    reg [7:0] _5463;
    wire _5535;
    wire _5536;
    wire [4:0] _5531;
    wire _5533;
    wire _5528;
    wire _5530;
    wire _5534;
    wire _5537;
    wire [7:0] _5538;
    wire [7:0] _5539;
    wire [7:0] _157;
    reg [7:0] _5460;
    wire [15:0] _5464;
    wire [15:0] _5578;
    wire [15:0] _5579;
    wire [15:0] _5580;
    wire _5582;
    wire _5553;
    wire _5554;
    wire _5556;
    wire _5557;
    wire _5558;
    wire _5559;
    wire _5561;
    wire _158;
    reg g_crc_bad;
    wire _5555;
    wire _5572;
    wire [5:0] _5570;
    wire _5571;
    wire _5573;
    wire _5574;
    wire _5575;
    wire _5576;
    wire _5577;
    wire _5565;
    wire _5563;
    wire _5562;
    wire _5564;
    wire _5566;
    wire _159;
    reg g_resid_chk;
    wire _5583;
    wire _5585;
    wire _5587;
    wire _160;
    reg _1032;
    wire _5591;
    wire _5589;
    wire _5592;
    wire _5594;
    wire _5596;
    wire _161;
    reg _1024;
    wire [15:0] _5611;
    wire [15:0] _5619;
    wire _5621;
    wire _5598;
    wire _5622;
    wire _5624;
    wire _5625;
    wire _5626;
    wire _5627;
    wire _5629;
    wire _5631;
    wire _162;
    reg _1021;
    wire _5639;
    wire _5640;
    wire [4:0] _5635;
    wire _5637;
    wire _5632;
    wire _5634;
    wire _5638;
    wire _5641;
    wire [7:0] _5642;
    wire [7:0] _5643;
    wire [7:0] _163;
    reg [7:0] _5617;
    wire _5651;
    wire _5652;
    wire [4:0] _5647;
    wire _5649;
    wire _5644;
    wire _5646;
    wire _5650;
    wire _5653;
    wire [7:0] _5654;
    wire [7:0] _5655;
    wire [7:0] _164;
    reg [7:0] _5614;
    wire [15:0] _5618;
    wire _5663;
    wire _5664;
    wire [4:0] _5659;
    wire _5661;
    wire _5656;
    wire _5658;
    wire _5662;
    wire _5665;
    wire [7:0] _5666;
    wire [7:0] _5667;
    wire [7:0] _165;
    reg [7:0] _5609;
    wire _5675;
    wire _5676;
    wire [4:0] _5671;
    wire _5673;
    wire _5668;
    wire _5670;
    wire _5674;
    wire _5677;
    wire [7:0] _5678;
    wire [7:0] _5679;
    wire [7:0] _166;
    reg [7:0] _5606;
    wire [15:0] _5610;
    wire [15:0] _5718;
    wire [15:0] _5719;
    wire [15:0] _5720;
    wire _5722;
    wire _5693;
    wire _5694;
    wire _5696;
    wire _5697;
    wire _5698;
    wire _5699;
    wire _5701;
    wire _167;
    reg g_crc_bad_0;
    wire _5695;
    wire _5712;
    wire _5711;
    wire _5713;
    wire _5714;
    wire _5715;
    wire _5716;
    wire _5717;
    wire _5705;
    wire _5703;
    wire _5702;
    wire _5704;
    wire _5706;
    wire _168;
    reg g_resid_chk_0;
    wire _5723;
    wire _5725;
    wire _5727;
    wire _169;
    reg _1018;
    wire _5729;
    wire [7:0] _5730;
    wire [7:0] _5731;
    wire [7:0] _170;
    reg [7:0] _1008;
    wire [6:0] _1009;
    wire [6:0] _1005;
    wire _1010;
    wire _1001;
    wire _999;
    wire _997;
    wire _995;
    wire _993;
    wire _991;
    wire _989;
    wire _5746;
    wire _5744;
    wire _5747;
    wire _5748;
    wire [7:0] _5824;
    wire [7:0] _5826;
    wire [7:0] _171;
    reg [7:0] _987;
    wire _988;
    wire _990;
    wire _992;
    wire _994;
    wire _996;
    wire _998;
    wire _1000;
    wire _1002;
    wire _5738;
    wire _5737;
    wire _5739;
    wire _5734;
    wire _5733;
    wire _5735;
    wire _5740;
    wire _5741;
    wire _5742;
    wire _5828;
    wire _172;
    reg _984;
    wire _1003;
    wire _980;
    wire _978;
    wire _976;
    wire _974;
    wire _972;
    wire _970;
    wire _968;
    wire _967;
    wire _969;
    wire _971;
    wire _973;
    wire _975;
    wire _977;
    wire _979;
    wire _981;
    wire _966;
    wire f_flag6;
    wire [5:0] _5867;
    wire [5:0] _5865;
    wire [5:0] _5868;
    wire [5:0] _5861;
    wire [5:0] _5862;
    wire _5857;
    wire _5850;
    wire _5851;
    wire _5839;
    wire _5838;
    wire _5840;
    wire _5833;
    wire _5834;
    wire _5841;
    wire _5830;
    wire _5829;
    wire _5831;
    wire _5832;
    wire _5843;
    wire _173;
    reg _5837;
    wire _5852;
    wire _5849;
    wire _5853;
    wire _5846;
    wire _5847;
    wire _5423;
    wire _5421;
    wire _5422;
    wire _5424;
    reg _5427;
    wire _5844;
    wire _5845;
    wire _5848;
    wire _5854;
    wire _174;
    wire _5858;
    wire _5856;
    wire _5859;
    wire [5:0] _5870;
    reg [5:0] _5873;
    wire [5:0] f_rx_rc;
    wire _3067;
    wire _3068;
    wire _5875;
    wire _4805;
    wire _4806;
    wire _5876;
    wire _5879;
    wire _176;
    reg _3065;
    wire _3069;
    wire _3049;
    wire _3047;
    wire _5886;
    wire _5882;
    wire _5880;
    wire _5881;
    wire _5883;
    wire _5887;
    wire f_rx_push;
    wire _3048;
    wire _3050;
    wire _5863;
    wire [5:0] _5869;
    wire [5:0] _5888;
    reg [5:0] _5891;
    wire [5:0] f_rx_used;
    wire _965;
    wire _961;
    wire [6:0] _5911;
    wire [7:0] _5912;
    wire [3:0] _5907;
    wire [7:0] _5908;
    wire [5:0] _5904;
    wire [7:0] _5905;
    wire [6:0] _5901;
    wire [7:0] _5902;
    wire [1:0] _3434;
    wire _3427;
    wire [1:0] _3435;
    reg [7:0] _5910;
    wire [7:0] _5913;
    wire _5899;
    wire _5898;
    wire _5897;
    wire _5896;
    wire _5895;
    wire _5894;
    wire _5893;
    wire _5892;
    wire [7:0] _5900;
    wire [7:0] _5240;
    reg [7:0] _5914;
    wire [7:0] _5915;
    wire [7:0] _179;
    reg [7:0] f_tx_sr;
    wire _957;
    wire [7:0] _5916;
    wire _5920;
    wire [7:0] _5921;
    wire [7:0] _5922;
    wire [7:0] _180;
    reg [7:0] _5918;
    wire [7:0] _5943;
    wire _5927;
    wire [7:0] _5928;
    wire [7:0] _5929;
    wire [7:0] _181;
    reg [7:0] _5925;
    wire _5941;
    wire [7:0] _5944;
    wire [7:0] _5940;
    wire [1:0] _5936;
    wire [1:0] _5935;
    wire [1:0] _5937;
    wire [1:0] _5933;
    wire [1:0] _5932;
    wire [1:0] _5931;
    wire [1:0] _5930;
    reg [1:0] _5934;
    wire [1:0] _5938;
    reg [7:0] _5945;
    wire [7:0] _5946;
    wire [7:0] _182;
    reg [7:0] _951;
    wire _953;
    wire f_tx_head_mark;
    wire _5953;
    wire _5955;
    wire _5950;
    wire _5948;
    wire _5951;
    wire _5952;
    wire _5956;
    wire _183;
    reg f_tx_last;
    wire _1257;
    wire _1256;
    wire _1258;
    wire _1259;
    wire _1260;
    wire [3:0] _1254;
    reg _1261;
    wire _1262;
    wire [15:0] _1249;
    wire _1251;
    wire [15:0] _1239;
    wire [15:0] _1237;
    wire [15:0] _1236;
    wire _1234;
    wire _1235;
    wire [15:0] _1238;
    wire [15:0] _1240;
    wire [16:0] _1241;
    wire [16:0] _1242;
    reg [16:0] _1245;
    wire _1246;
    wire _1247;
    wire [15:0] _1229;
    wire _1231;
    wire [16:0] _1222;
    wire [15:0] _1172;
    wire [15:0] _1167;
    wire [15:0] _1166;
    wire _1164;
    wire _1165;
    wire [15:0] _1168;
    wire [15:0] _1173;
    wire [16:0] _1174;
    wire [16:0] _1223;
    reg [16:0] _1226;
    wire [16:0] _1162;
    wire _1227;
    wire _1228;
    wire _1232;
    wire _1248;
    wire [15:0] _5988;
    wire _5981;
    wire [15:0] _5982;
    wire [15:0] _5978;
    wire _5974;
    wire _5975;
    wire _5976;
    wire [15:0] _5979;
    wire _5971;
    wire _5972;
    wire [15:0] _5983;
    wire _5966;
    wire _5967;
    wire [15:0] _5989;
    wire [15:0] _5991;
    wire [15:0] _184;
    reg [15:0] _522;
    wire _1523;
    wire [2:0] _1525;
    wire _1520;
    wire [2:0] _1522;
    wire _1526;
    wire [2:0] _1527;
    wire _1515;
    wire [2:0] _1517;
    wire _1512;
    wire [2:0] _1514;
    wire _1518;
    wire [2:0] _1519;
    wire _1528;
    wire [2:0] _1529;
    wire _1505;
    wire [2:0] _1507;
    wire _1502;
    wire [2:0] _1504;
    wire _1508;
    wire [2:0] _1509;
    wire _1497;
    wire [2:0] _1499;
    wire [1:0] _5992;
    wire _5994;
    wire _5995;
    wire [127:0] _5996;
    wire [127:0] _185;
    reg [127:0] f_shadow3;
    wire [127:0] _1491;
    wire [7:0] _1492;
    wire [7:0] _1486;
    wire [7:0] _1485;
    wire _1483;
    wire _1484;
    wire [7:0] _1487;
    wire [7:0] _1493;
    wire _1494;
    wire [2:0] _1496;
    wire _1500;
    wire [2:0] _1501;
    wire _1510;
    wire [2:0] _1511;
    wire _1530;
    wire [2:0] _1531;
    reg [2:0] f_adjage3;
    wire _1379;
    wire [2:0] _1381;
    wire _1376;
    wire [2:0] _1378;
    wire _1382;
    wire [2:0] _1383;
    wire _1371;
    wire [2:0] _1373;
    wire _1368;
    wire [2:0] _1370;
    wire _1374;
    wire [2:0] _1375;
    wire _1384;
    wire [2:0] _1385;
    wire _1361;
    wire [2:0] _1363;
    wire _1358;
    wire [2:0] _1360;
    wire _1364;
    wire [2:0] _1365;
    wire _1353;
    wire [2:0] _1355;
    wire [7:0] _1348;
    wire [7:0] _1346;
    wire [1:0] _5997;
    wire _5999;
    wire _6000;
    wire [127:0] _6001;
    wire [127:0] _186;
    reg [127:0] f_shadow2;
    wire _6004;
    wire [127:0] _6005;
    wire [127:0] _6006;
    wire _6002;
    wire [127:0] _6007;
    wire [127:0] _187;
    reg [127:0] _478;
    wire [7:0] _1345;
    wire _1343;
    wire _1344;
    wire [7:0] _1347;
    wire [7:0] _1349;
    wire _1350;
    wire [2:0] _1352;
    wire _1356;
    wire [2:0] _1357;
    wire _1366;
    wire [2:0] _1367;
    wire _1386;
    wire [2:0] _1387;
    reg [2:0] f_adjage2;
    wire _1213;
    wire [2:0] _1215;
    wire _1210;
    wire [2:0] _1212;
    wire _1216;
    wire [2:0] _1217;
    wire _1205;
    wire [2:0] _1207;
    wire _1202;
    wire [2:0] _1204;
    wire _1208;
    wire [2:0] _1209;
    wire _1218;
    wire [2:0] _1219;
    wire _1195;
    wire [2:0] _1197;
    wire _1192;
    wire [2:0] _1194;
    wire _1198;
    wire [2:0] _1199;
    wire _1187;
    wire [2:0] _1189;
    wire [7:0] _1182;
    wire [7:0] _1180;
    wire [1:0] _6008;
    wire _6010;
    wire _6011;
    wire [127:0] _6012;
    wire [127:0] _188;
    reg [127:0] f_shadow1;
    wire _6015;
    wire [127:0] _6016;
    wire [127:0] _6017;
    wire _6013;
    wire [127:0] _6018;
    wire [127:0] _189;
    reg [127:0] _481;
    wire [7:0] _1179;
    wire _1177;
    wire _1178;
    wire [7:0] _1181;
    wire [7:0] _1183;
    wire _1184;
    wire [2:0] _1186;
    wire _1190;
    wire [2:0] _1191;
    wire _1200;
    wire [2:0] _1201;
    wire _1220;
    wire [2:0] _1221;
    reg [2:0] f_adjage1;
    wire _896;
    wire [2:0] _897;
    wire [2:0] _893;
    wire [2:0] _890;
    wire _6020;
    wire [2:0] _6022;
    wire _6019;
    wire [2:0] _6023;
    wire [2:0] _190;
    reg [2:0] f_tage0;
    wire _885;
    wire _886;
    wire _880;
    wire _887;
    wire _888;
    wire [2:0] _891;
    wire _877;
    wire _878;
    wire _876;
    wire _879;
    wire [2:0] _894;
    wire _873;
    wire _872;
    wire _874;
    wire _875;
    wire [2:0] _898;
    wire _869;
    wire _870;
    wire [2:0] _899;
    wire _867;
    wire [2:0] _900;
    wire _862;
    wire [2:0] _863;
    wire [2:0] _859;
    wire [2:0] _856;
    wire _6025;
    wire [2:0] _6027;
    wire _6024;
    wire [2:0] _6028;
    wire [2:0] _191;
    reg [2:0] f_tage1;
    wire _851;
    wire _852;
    wire _846;
    wire _853;
    wire _854;
    wire [2:0] _857;
    wire _843;
    wire _844;
    wire _842;
    wire _845;
    wire [2:0] _860;
    wire _839;
    wire _838;
    wire _840;
    wire _841;
    wire [2:0] _864;
    wire _835;
    wire _836;
    wire [2:0] _865;
    wire _833;
    wire [2:0] _866;
    wire _901;
    wire [2:0] _902;
    wire _826;
    wire [2:0] _827;
    wire [2:0] _823;
    wire [2:0] _820;
    wire _6030;
    wire [2:0] _6032;
    wire _6029;
    wire [2:0] _6033;
    wire [2:0] _192;
    reg [2:0] f_tage2;
    wire _815;
    wire _816;
    wire _810;
    wire _817;
    wire _818;
    wire [2:0] _821;
    wire _807;
    wire _808;
    wire _806;
    wire _809;
    wire [2:0] _824;
    wire _803;
    wire _802;
    wire _804;
    wire _805;
    wire [2:0] _828;
    wire _799;
    wire _800;
    wire [2:0] _829;
    wire _797;
    wire [2:0] _830;
    wire _792;
    wire [2:0] _793;
    wire [2:0] _789;
    wire [2:0] _786;
    wire _6035;
    wire [2:0] _6037;
    wire _6034;
    wire [2:0] _6038;
    wire [2:0] _193;
    reg [2:0] f_tage3;
    wire _781;
    wire _782;
    wire _776;
    wire _783;
    wire _784;
    wire [2:0] _787;
    wire _773;
    wire _774;
    wire _772;
    wire _775;
    wire [2:0] _790;
    wire _769;
    wire _768;
    wire _770;
    wire _771;
    wire [2:0] _794;
    wire _765;
    wire _766;
    wire [2:0] _795;
    wire _763;
    wire [2:0] _796;
    wire _831;
    wire [2:0] _832;
    wire _903;
    wire [2:0] _904;
    wire _754;
    wire [2:0] _755;
    wire [2:0] _751;
    wire [2:0] _748;
    wire _6040;
    wire [2:0] _6042;
    wire _6039;
    wire [2:0] _6043;
    wire [2:0] _194;
    reg [2:0] f_tage4;
    wire _743;
    wire _744;
    wire _738;
    wire _745;
    wire _746;
    wire [2:0] _749;
    wire _735;
    wire _736;
    wire _734;
    wire _737;
    wire [2:0] _752;
    wire _731;
    wire _730;
    wire _732;
    wire _733;
    wire [2:0] _756;
    wire _727;
    wire _728;
    wire [2:0] _757;
    wire _725;
    wire [2:0] _758;
    wire _720;
    wire [2:0] _721;
    wire [2:0] _717;
    wire [2:0] _714;
    wire _6045;
    wire [2:0] _6047;
    wire _6044;
    wire [2:0] _6048;
    wire [2:0] _195;
    reg [2:0] f_tage5;
    wire _709;
    wire _710;
    wire _704;
    wire _711;
    wire _712;
    wire [2:0] _715;
    wire _701;
    wire _702;
    wire _700;
    wire _703;
    wire [2:0] _718;
    wire _697;
    wire _696;
    wire _698;
    wire _699;
    wire [2:0] _722;
    wire _693;
    wire _694;
    wire [2:0] _723;
    wire _691;
    wire [2:0] _724;
    wire _759;
    wire [2:0] _760;
    wire _684;
    wire [2:0] _685;
    wire [2:0] _681;
    wire [2:0] _678;
    wire _6050;
    wire [2:0] _6052;
    wire _6049;
    wire [2:0] _6053;
    wire [2:0] _196;
    reg [2:0] f_tage6;
    wire _673;
    wire _674;
    wire _668;
    wire _675;
    wire _676;
    wire [2:0] _679;
    wire _665;
    wire _666;
    wire _664;
    wire _667;
    wire [2:0] _682;
    wire _661;
    wire _660;
    wire _662;
    wire _663;
    wire [2:0] _686;
    wire _657;
    wire _658;
    wire [2:0] _687;
    wire _655;
    wire [2:0] _688;
    wire _650;
    wire [2:0] _651;
    wire [2:0] _647;
    wire [2:0] _644;
    wire _6055;
    wire [2:0] _6057;
    wire _6054;
    wire [2:0] _6058;
    wire [2:0] _197;
    reg [2:0] f_tage7;
    wire _627;
    wire _628;
    wire _622;
    wire _629;
    wire _642;
    wire [2:0] _645;
    wire _619;
    wire _620;
    wire _618;
    wire _621;
    wire [2:0] _648;
    wire _615;
    wire _614;
    wire _616;
    wire _617;
    wire [2:0] _652;
    wire _559;
    wire _560;
    wire [2:0] _653;
    wire [7:0] _555;
    wire [7:0] _553;
    wire [63:0] _6065;
    wire [63:0] _6064;
    wire [63:0] _6066;
    wire [63:0] _6063;
    wire [127:0] _6067;
    wire _6061;
    wire [127:0] _6062;
    wire [127:0] _6068;
    wire _6059;
    wire [127:0] _6069;
    wire [127:0] _198;
    reg [127:0] _484;
    wire [7:0] _552;
    wire _550;
    wire _551;
    wire [7:0] _554;
    wire [7:0] _556;
    wire _557;
    wire [2:0] _654;
    wire _689;
    wire [2:0] _690;
    wire _761;
    wire [2:0] _762;
    wire _905;
    wire [2:0] _906;
    reg [2:0] f_adjage0;
    reg [2:0] _5985;
    wire [2:0] _5987;
    wire [15:0] _8002;
    wire _7998;
    wire [15:0] _7999;
    wire [15:0] _7995;
    wire _7991;
    wire _7992;
    wire [8:0] _639;
    wire _640;
    wire [5:0] _637;
    wire [5:0] _636;
    wire _638;
    wire [8:0] _631;
    wire [8:0] _6070;
    wire [8:0] _6071;
    wire [8:0] _6073;
    wire [8:0] _199;
    reg [8:0] _632;
    wire [2:0] _633;
    wire _635;
    reg f_tick;
    wire _7993;
    wire [15:0] _7996;
    wire [2:0] _6075;
    wire [2:0] _6076;
    wire [2:0] _6078;
    wire [2:0] _200;
    reg [2:0] f_ent_rst;
    wire _7988;
    wire [1:0] _608;
    wire _610;
    wire _611;
    wire _606;
    wire _612;
    wire [1:0] _568;
    wire _570;
    wire _571;
    wire _565;
    wire _562;
    wire _563;
    wire _566;
    wire _572;
    wire f_pre_fix;
    wire _7989;
    wire [15:0] _8000;
    wire [2:0] _6084;
    wire [2:0] _6085;
    wire [2:0] _6087;
    wire [2:0] _6088;
    wire [2:0] _201;
    reg [2:0] f_pf_got;
    wire [1:0] _7981;
    wire _7983;
    wire _7970;
    wire _2796;
    wire _2797;
    wire _2791;
    wire _2788;
    wire _2789;
    wire _2785;
    wire _2786;
    wire _7966;
    wire _7964;
    wire _2739;
    wire _2734;
    wire _6098;
    wire _6100;
    wire _202;
    reg _2727;
    wire _2723;
    wire _2729;
    wire _7941;
    wire _7942;
    wire _7943;
    wire [1:0] _7946;
    wire _7934;
    wire _7935;
    wire _7936;
    wire _7937;
    wire [1:0] _7939;
    wire [2:0] _7920;
    wire [2:0] _7917;
    wire _7913;
    wire _7911;
    wire _7912;
    wire _7914;
    wire [2:0] _7918;
    wire _7909;
    wire [2:0] _7921;
    wire _7922;
    wire [2:0] _7903;
    wire _7899;
    wire _7897;
    wire _7898;
    wire _7900;
    wire [2:0] _7904;
    wire _7895;
    wire [2:0] _7906;
    wire _7907;
    wire _7923;
    wire _7924;
    wire _7925;
    wire _7891;
    wire _7889;
    wire _7892;
    wire [15:0] _7884;
    wire _7885;
    wire _7882;
    wire _7886;
    wire _7880;
    wire _7881;
    wire _7887;
    wire _7893;
    wire _7926;
    wire [1:0] _7928;
    wire [1:0] _7930;
    wire [1:0] _7876;
    wire _7870;
    wire [1:0] _7872;
    wire [1:0] _7874;
    wire [1:0] _7877;
    wire _6132;
    wire _6133;
    wire _203;
    reg _6103;
    wire _6145;
    wire _6143;
    wire _6144;
    reg _6146;
    wire _6147;
    wire _6148;
    wire _6140;
    wire _6137;
    wire _6134;
    wire _6135;
    wire _6138;
    wire _6139;
    wire _6141;
    wire _6149;
    wire _6151;
    wire _6153;
    wire _6155;
    wire _6157;
    wire _204;
    reg f_lane1_out;
    wire _4541;
    wire _4542;
    wire _4537;
    wire _4538;
    wire _4534;
    wire _4532;
    wire _4530;
    wire _4531;
    wire _4533;
    wire _4535;
    wire _4539;
    wire _4540;
    wire _4543;
    wire [1:0] _7879;
    wire _2077;
    wire _2074;
    wire [13:0] _2065;
    wire [15:0] _2066;
    wire [14:0] _2062;
    wire [15:0] _2063;
    wire [15:0] _2067;
    wire [14:0] _2059;
    wire [15:0] _2060;
    wire _2057;
    wire [15:0] _2068;
    reg [15:0] _2071;
    wire _2072;
    wire _2056;
    wire _2073;
    wire _2048;
    wire [17:0] _2025;
    wire [18:0] _2021;
    wire [18:0] _2019;
    reg [18:0] _2022;
    wire _2023;
    wire _2024;
    wire [18:0] _2026;
    wire [17:0] _2017;
    wire _2015;
    wire _2016;
    wire [18:0] _2018;
    wire _2027;
    wire [17:0] _2012;
    wire _2007;
    wire _2006;
    wire _2008;
    wire [16:0] _2002;
    wire _1995;
    wire [1:0] _1996;
    wire [3:0] _1997;
    wire [7:0] _1998;
    wire [15:0] _1999;
    wire [16:0] _2000;
    wire [16:0] _1993;
    wire [16:0] _2001;
    wire _1986;
    wire _7814;
    wire _7811;
    wire _7812;
    wire _7813;
    wire _2051;
    wire _2052;
    wire [15:0] _1992;
    wire [15:0] _7797;
    wire [15:0] _7798;
    wire [15:0] _7799;
    wire [15:0] _7801;
    wire [15:0] _7803;
    wire _6204;
    wire [16:0] _6196;
    reg [16:0] _6199;
    wire [16:0] _6191;
    wire [16:0] _6190;
    wire [16:0] _6192;
    reg [16:0] _6195;
    wire _6168;
    wire _6169;
    wire [4:0] _6164;
    wire _6166;
    wire _6161;
    wire _6163;
    wire _6167;
    wire _6170;
    wire [7:0] _6171;
    wire [7:0] _6172;
    wire [7:0] _205;
    reg [7:0] _6160;
    wire [8:0] _6208;
    wire [7:0] _6210;
    wire [7:0] _6211;
    wire [7:0] _6212;
    wire [7:0] _6214;
    wire [7:0] _206;
    reg [7:0] _6181;
    wire [8:0] _6207;
    wire [8:0] _6209;
    wire _6215;
    wire _6216;
    wire _6217;
    wire _6219;
    wire _207;
    reg g_extra;
    wire [16:0] _6200;
    wire [16:0] _6186;
    wire _6201;
    wire _6184;
    wire _6183;
    wire _6185;
    wire _6202;
    wire _6205;
    wire _6182;
    wire _6206;
    wire [15:0] _7805;
    wire _6177;
    wire _7782;
    wire _7775;
    wire _4433;
    wire _4407;
    wire [2:0] _2113;
    wire [2:0] _7752;
    wire [2:0] _7753;
    wire [2:0] _7748;
    wire _7744;
    wire _7742;
    wire _7743;
    wire _7745;
    wire [2:0] _7749;
    wire _7740;
    wire [2:0] _7754;
    wire [2:0] _7755;
    wire [2:0] _7734;
    wire [2:0] _7735;
    wire [2:0] _7730;
    wire _7726;
    wire _7724;
    wire _7725;
    wire _7727;
    wire [2:0] _7731;
    wire _7722;
    wire [2:0] _7736;
    wire [7:0] _6239;
    wire [7:0] _6240;
    wire [7:0] _208;
    reg [7:0] g_lim;
    wire [15:0] _2135;
    wire _6248;
    wire _6249;
    wire [4:0] _6244;
    wire _6246;
    wire _6241;
    wire _6243;
    wire _6247;
    wire _6250;
    wire [7:0] _6251;
    wire [7:0] _6252;
    wire [7:0] _209;
    reg [7:0] _2129;
    wire _6260;
    wire _6261;
    wire [4:0] _6256;
    wire _6258;
    wire _6253;
    wire _6255;
    wire _6259;
    wire _6262;
    wire [7:0] _6263;
    wire [7:0] _6264;
    wire [7:0] _210;
    reg [7:0] _2126;
    wire [15:0] _2130;
    wire [14:0] _5456;
    wire [15:0] _5457;
    wire [15:0] _6265;
    wire [15:0] _6266;
    wire [15:0] _6267;
    wire [15:0] _6269;
    wire [15:0] _211;
    reg [15:0] g_sr;
    wire [3:0] _6231;
    wire _6277;
    wire _6278;
    wire [4:0] _6273;
    wire _6275;
    wire _6270;
    wire _6272;
    wire _6276;
    wire _6279;
    wire [7:0] _6280;
    wire [7:0] _6281;
    wire [7:0] _212;
    reg [7:0] _6229;
    wire [3:0] _6230;
    wire _6232;
    wire [3:0] _6233;
    wire [7:0] _6235;
    wire [7:0] _6225;
    wire [7:0] _6236;
    wire [15:0] _6237;
    wire _6238;
    wire _6307;
    wire [5:0] _6289;
    wire _6294;
    wire [9:0] _6285;
    wire _6287;
    wire _6283;
    wire _6282;
    wire _6284;
    wire _6288;
    wire _6295;
    wire _6297;
    wire _6298;
    wire _6299;
    wire _6300;
    wire _6301;
    wire _6303;
    wire _6305;
    wire _213;
    reg g_len_cap;
    wire _6308;
    wire _6310;
    wire _214;
    reg g_len_known;
    wire [15:0] _2136;
    wire [15:0] _7714;
    wire [15:0] _7715;
    wire [15:0] _7716;
    wire _7689;
    wire _6128;
    wire _6127;
    wire _6126;
    wire _6125;
    wire _6124;
    wire _6123;
    wire _6122;
    wire _6118;
    wire _6117;
    wire _6116;
    wire _6115;
    wire _6114;
    wire _6113;
    wire _6112;
    wire [7:0] _6314;
    wire [7:0] _215;
    reg [7:0] _6313;
    wire [7:0] _216;
    wire _6105;
    wire _6106;
    wire [7:0] _6107;
    wire _217;
    wire _4412;
    wire [5:0] _7428;
    wire [5:0] _7426;
    wire [5:0] _7429;
    wire _4208;
    wire _5042;
    wire _5039;
    wire _6320;
    wire _218;
    reg _4657;
    wire _5040;
    wire _4203;
    wire _4204;
    wire _2577;
    wire [2:0] _2571;
    wire _2566;
    wire g_tx_bit;
    wire _2567;
    wire _2568;
    wire _2569;
    wire [2:0] _2572;
    wire _2574;
    wire _2575;
    wire _2536;
    wire _2576;
    wire _2578;
    reg _2581;
    wire _2529;
    wire [5:0] _2516;
    wire _2521;
    wire _2522;
    wire [9:0] _2512;
    wire _2514;
    wire _2515;
    wire _2523;
    wire _7415;
    wire _7416;
    wire _7417;
    wire [1:0] _7420;
    wire _7408;
    wire _7409;
    wire _7410;
    wire _7411;
    wire [1:0] _7413;
    wire [2:0] _7394;
    wire [2:0] _7391;
    wire _7387;
    wire _7385;
    wire _7386;
    wire _7388;
    wire [2:0] _7392;
    wire _7383;
    wire [2:0] _7395;
    wire _7396;
    wire [2:0] _7377;
    wire _7373;
    wire _7371;
    wire _7372;
    wire _7374;
    wire [2:0] _7378;
    wire _7369;
    wire [2:0] _7380;
    wire _7381;
    wire _7397;
    wire _7398;
    wire _7399;
    wire _7365;
    wire _7363;
    wire _7366;
    wire [15:0] _7358;
    wire _7359;
    wire _7356;
    wire _7360;
    wire _7354;
    wire _7355;
    wire _7361;
    wire _7367;
    wire _7400;
    wire [1:0] _7402;
    wire [1:0] _7404;
    wire [1:0] _7350;
    wire _7344;
    wire [1:0] _7346;
    wire [1:0] _7348;
    wire [1:0] _7351;
    wire _6352;
    wire _6353;
    wire _219;
    reg _6323;
    wire _6365;
    wire _6363;
    wire _6364;
    reg _6366;
    wire _6367;
    wire _6368;
    wire _6360;
    wire _6357;
    wire _6354;
    wire _6355;
    wire _6358;
    wire _6359;
    wire _6361;
    wire _6369;
    wire _6371;
    wire _6373;
    wire _6375;
    wire _6377;
    wire _220;
    reg f_lane0_out;
    wire _4484;
    wire _4485;
    wire _2450;
    wire _2447;
    wire [13:0] _2438;
    wire [15:0] _2439;
    wire [14:0] _2435;
    wire [15:0] _2436;
    wire [15:0] _2440;
    wire [14:0] _2432;
    wire [15:0] _2433;
    wire _2430;
    wire [15:0] _2441;
    reg [15:0] _2444;
    wire _2445;
    wire _2429;
    wire _2446;
    wire _2421;
    wire [17:0] _2398;
    wire [18:0] _2392;
    reg [18:0] _2395;
    wire _2396;
    wire _2397;
    wire [18:0] _2399;
    wire [17:0] _2390;
    wire _2388;
    wire _2389;
    wire [18:0] _2391;
    wire _2400;
    wire [17:0] _2385;
    wire _2380;
    wire _2379;
    wire _2381;
    wire [16:0] _2375;
    wire _2368;
    wire [1:0] _2369;
    wire [3:0] _2370;
    wire [7:0] _2371;
    wire [15:0] _2372;
    wire [16:0] _2373;
    wire [16:0] _2366;
    wire [16:0] _2374;
    wire _2359;
    wire _7292;
    wire _7289;
    wire _7290;
    wire _7291;
    wire _2424;
    wire _2425;
    wire [15:0] _2365;
    wire [15:0] _7275;
    wire [15:0] _7276;
    wire [15:0] _7277;
    wire [15:0] _7279;
    wire [15:0] _7281;
    wire _6424;
    wire [16:0] _6416;
    reg [16:0] _6419;
    wire [16:0] _6410;
    wire [16:0] _6412;
    reg [16:0] _6415;
    wire _6388;
    wire _6389;
    wire [4:0] _6384;
    wire _6386;
    wire _6381;
    wire _6383;
    wire _6387;
    wire _6390;
    wire [7:0] _6391;
    wire [7:0] _6392;
    wire [7:0] _221;
    reg [7:0] _6380;
    wire [8:0] _6428;
    wire [7:0] _6430;
    wire [7:0] _6431;
    wire [7:0] _6432;
    wire [7:0] _6434;
    wire [7:0] _222;
    reg [7:0] _6401;
    wire [8:0] _6427;
    wire [8:0] _6429;
    wire _6435;
    wire _6436;
    wire _6437;
    wire _6439;
    wire _223;
    reg g_extra_0;
    wire [16:0] _6420;
    wire [16:0] _6406;
    wire _6421;
    wire _6404;
    wire _6403;
    wire _6405;
    wire _6422;
    wire _6425;
    wire _6402;
    wire _6426;
    wire [15:0] _7283;
    wire _6397;
    wire _7272;
    wire _7265;
    wire _4426;
    wire _4396;
    wire [2:0] _2486;
    wire [2:0] _7242;
    wire [2:0] _7243;
    wire [2:0] _7238;
    wire _7234;
    wire _7232;
    wire _7233;
    wire _7235;
    wire [2:0] _7239;
    wire _7230;
    wire [2:0] _7244;
    wire [2:0] _7245;
    wire [2:0] _7224;
    wire [2:0] _7225;
    wire [2:0] _7220;
    wire _7216;
    wire _7214;
    wire _7215;
    wire _7217;
    wire [2:0] _7221;
    wire _7212;
    wire [2:0] _7226;
    wire [7:0] _6459;
    wire [7:0] _6460;
    wire [7:0] _224;
    reg [7:0] g_lim_0;
    wire [15:0] _2508;
    wire _6468;
    wire _6469;
    wire [4:0] _6464;
    wire _6466;
    wire _6461;
    wire _6463;
    wire _6467;
    wire _6470;
    wire [7:0] _6471;
    wire [7:0] _6472;
    wire [7:0] _225;
    reg [7:0] _2502;
    wire _6480;
    wire _6481;
    wire [4:0] _6476;
    wire _6478;
    wire _6473;
    wire _6475;
    wire _6479;
    wire _6482;
    wire [7:0] _6483;
    wire [7:0] _6484;
    wire [7:0] _226;
    reg [7:0] _2499;
    wire [15:0] _2503;
    wire [14:0] _5602;
    wire [15:0] _5603;
    wire [15:0] _6485;
    wire [15:0] _6486;
    wire [15:0] _6487;
    wire [15:0] _6489;
    wire [15:0] _227;
    reg [15:0] g_sr_0;
    wire [3:0] _6451;
    wire _6497;
    wire _6498;
    wire [4:0] _6493;
    wire _6495;
    wire _6490;
    wire _6492;
    wire _6496;
    wire _6499;
    wire [7:0] _6500;
    wire [7:0] _6501;
    wire [7:0] _228;
    reg [7:0] _6449;
    wire [3:0] _6450;
    wire _6452;
    wire [3:0] _6453;
    wire [7:0] _6455;
    wire [5:0] _2520;
    wire [7:0] _6445;
    wire [7:0] _6456;
    wire [15:0] _6457;
    wire _6458;
    wire _6527;
    wire [5:0] _6509;
    wire _6514;
    wire [9:0] _6505;
    wire _6507;
    wire _6503;
    wire _6502;
    wire _6504;
    wire _6508;
    wire _6515;
    wire _6517;
    wire _6518;
    wire _6519;
    wire _6520;
    wire _6521;
    wire _6523;
    wire _6525;
    wire _229;
    reg g_len_cap_0;
    wire _6528;
    wire _6530;
    wire _230;
    reg g_len_known_0;
    wire [15:0] _2509;
    wire [15:0] _7204;
    wire [15:0] _7205;
    wire [15:0] _7206;
    wire _7179;
    wire _6348;
    wire _6347;
    wire _6346;
    wire _6345;
    wire _6344;
    wire _6343;
    wire _6342;
    wire _6338;
    wire _6337;
    wire _6336;
    wire _6335;
    wire _6334;
    wire _6333;
    wire _6332;
    wire [7:0] _3044;
    wire [7:0] _3043;
    wire [7:0] _3042;
    wire [7:0] _3041;
    wire [7:0] _3040;
    wire [7:0] _3039;
    wire [7:0] _3038;
    wire [7:0] _3037;
    wire [7:0] _3036;
    wire [7:0] _3035;
    wire [7:0] _3034;
    wire [7:0] _3033;
    wire [7:0] _3032;
    wire [7:0] _3031;
    wire [7:0] _3030;
    wire [7:0] _3029;
    reg [11:0] _2634;
    wire [11:0] _2812;
    wire [11:0] _6531;
    wire [11:0] _6532;
    wire [11:0] _231;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2813;
    wire [11:0] _2809;
    wire [11:0] _6533;
    wire [11:0] _6534;
    wire [11:0] _232;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2810;
    wire _1895;
    wire [11:0] _6559;
    wire [11:0] _6560;
    wire [11:0] _6561;
    wire [11:0] _6562;
    wire [11:0] _6548;
    wire [11:0] _6549;
    wire [11:0] _6563;
    wire [11:0] _233;
    reg [11:0] _6544;
    wire [11:0] _6567;
    wire [11:0] _6568;
    wire [3:0] _6545;
    wire [11:0] _6546;
    wire [11:0] _6564;
    wire [11:0] _6565;
    wire [11:0] _6566;
    wire [11:0] _6569;
    wire [11:0] _234;
    reg [11:0] _1882;
    wire [12:0] _1883;
    wire _1889;
    wire _1890;
    wire _6573;
    wire _6574;
    wire _235;
    reg _3022;
    wire _6588;
    wire _6589;
    wire _6580;
    wire _6581;
    wire _6576;
    wire _6578;
    wire _6582;
    wire _236;
    reg _1879;
    wire _6583;
    wire _237;
    reg _6572;
    wire _6585;
    wire _2776;
    wire _2777;
    wire _2773;
    wire _2774;
    wire _2775;
    wire _2778;
    wire f_pkt_gh;
    wire _6586;
    wire _6590;
    wire _6592;
    wire _6594;
    wire _6596;
    wire _238;
    reg _2781;
    wire _6597;
    wire _239;
    wire _1891;
    wire _1892;
    wire _1893;
    wire _6601;
    wire _6602;
    wire _6599;
    wire _6603;
    wire _240;
    reg _6556;
    wire _6557;
    wire _6552;
    wire _6550;
    wire _6553;
    wire _6558;
    wire _6610;
    wire _6611;
    wire _1868;
    wire _1869;
    wire _6606;
    wire _6540;
    wire _6536;
    wire _6537;
    wire _6538;
    wire _6541;
    wire _6608;
    wire _6612;
    wire _241;
    reg _1876;
    wire _1894;
    wire _1896;
    wire [11:0] _6613;
    wire [11:0] _242;
    reg [11:0] _2633;
    wire _2768;
    wire _2769;
    wire _2269;
    wire _2270;
    wire [12:0] _2264;
    wire _6621;
    wire _6622;
    wire [4:0] _6617;
    wire _6619;
    wire _6614;
    wire _6616;
    wire _6620;
    wire _6623;
    wire [7:0] _6624;
    wire [7:0] _6625;
    wire [7:0] _243;
    reg [7:0] _2261;
    wire _6633;
    wire _6634;
    wire [4:0] _6629;
    wire _6631;
    wire _6626;
    wire _6628;
    wire _6632;
    wire _6635;
    wire [7:0] _6636;
    wire [7:0] _6637;
    wire [7:0] _244;
    reg [7:0] _2257;
    wire [3:0] _2258;
    wire [11:0] _2262;
    wire [12:0] _2263;
    wire [12:0] f_pkt_addr1;
    wire _2266;
    wire _2267;
    wire _6645;
    wire _6646;
    wire [4:0] _6641;
    wire _6643;
    wire _6638;
    wire _6640;
    wire _6644;
    wire _6647;
    wire [7:0] _6648;
    wire [7:0] _6649;
    wire [7:0] _245;
    reg [7:0] _2252;
    wire [3:0] _2249;
    wire [11:0] _2253;
    wire [11:0] _6663;
    wire [11:0] _6660;
    wire _6658;
    wire [11:0] _6661;
    wire _2242;
    wire f_pkt_wr1;
    wire _6651;
    wire _6653;
    wire _6655;
    wire _246;
    reg f_pkt_wv1;
    wire _2215;
    wire _2244;
    wire _2210;
    wire f_pkt_push1;
    wire _2245;
    wire f_pkt_acc1;
    wire [11:0] _6664;
    wire [11:0] _6666;
    wire [11:0] _247;
    reg [11:0] _2248;
    wire _2254;
    wire _2268;
    wire _2271;
    wire _6673;
    wire _6675;
    wire _6677;
    wire _248;
    reg _2764;
    wire _2765;
    wire _2760;
    wire _6679;
    wire _6681;
    wire _249;
    reg _2753;
    wire _2749;
    wire _2750;
    wire _2754;
    wire _2756;
    wire _2761;
    wire _2766;
    wire f_pkt_tx_req1;
    wire _2770;
    wire _6733;
    wire _2617;
    wire _2618;
    wire [12:0] _2612;
    wire _6689;
    wire _6690;
    wire [4:0] _6685;
    wire _6687;
    wire _6682;
    wire _6684;
    wire _6688;
    wire _6691;
    wire [7:0] _6692;
    wire [7:0] _6693;
    wire [7:0] _250;
    reg [7:0] _2609;
    wire _6701;
    wire _6702;
    wire [4:0] _6697;
    wire _6699;
    wire _6694;
    wire _6696;
    wire _6700;
    wire _6703;
    wire [7:0] _6704;
    wire [7:0] _6705;
    wire [7:0] _251;
    reg [7:0] _2605;
    wire [3:0] _2606;
    wire [11:0] _2610;
    wire [12:0] _2611;
    wire [12:0] f_pkt_addr0;
    wire _2614;
    wire _2615;
    wire _6713;
    wire _6714;
    wire [4:0] _6709;
    wire _6711;
    wire _6706;
    wire _6708;
    wire _6712;
    wire _6715;
    wire [7:0] _6716;
    wire [7:0] _6717;
    wire [7:0] _252;
    reg [7:0] _2600;
    wire [3:0] _2597;
    wire [11:0] _2601;
    wire [11:0] _6723;
    wire [11:0] _6720;
    wire _6718;
    wire [11:0] _6721;
    wire [11:0] _6724;
    wire [11:0] _6726;
    wire [11:0] _253;
    reg [11:0] _2596;
    wire _2602;
    wire _2616;
    wire _2619;
    wire [1:0] _6729;
    wire [1:0] _6731;
    wire [1:0] _254;
    reg [1:0] _2240;
    wire _2590;
    wire f_pkt_wr0;
    wire _2588;
    wire _2592;
    wire _2583;
    wire f_pkt_push0;
    wire _2593;
    wire f_pkt_acc0;
    wire _6735;
    wire _6737;
    wire _255;
    reg f_pkt_wv0;
    wire _2742;
    wire _2743;
    wire _2746;
    wire _2747;
    wire _2748;
    wire f_pkt_g1;
    wire [11:0] _2811;
    wire [11:0] _2814;
    wire _2236;
    wire f_rmw_go;
    wire [11:0] _2815;
    wire [3:0] _6738;
    wire [3:0] _256;
    reg [3:0] _3028;
    reg [7:0] _3045;
    wire _6739;
    wire _6741;
    wire _6743;
    wire _257;
    reg _2738;
    wire [7:0] _6747;
    wire [7:0] _258;
    reg [7:0] _6746;
    wire [7:0] _259;
    wire _5234;
    wire _5235;
    reg [8:0] _5236;
    wire _5228;
    wire _5229;
    reg [8:0] _5230;
    wire _5222;
    wire _5223;
    reg [8:0] _5224;
    wire _5216;
    wire _5217;
    reg [8:0] _5218;
    wire _5210;
    wire _5211;
    reg [8:0] _5212;
    wire _5204;
    wire _5205;
    reg [8:0] _5206;
    wire _5198;
    wire _5199;
    reg [8:0] _5200;
    wire _5192;
    wire _5193;
    reg [8:0] _5194;
    wire _5186;
    wire _5187;
    reg [8:0] _5188;
    wire _5180;
    wire _5181;
    reg [8:0] _5182;
    wire _5174;
    wire _5175;
    reg [8:0] _5176;
    wire _5168;
    wire _5169;
    reg [8:0] _5170;
    wire _5162;
    wire _5163;
    reg [8:0] _5164;
    wire _5156;
    wire _5157;
    reg [8:0] _5158;
    wire _5150;
    wire _5151;
    reg [8:0] _5152;
    wire _5144;
    wire _5145;
    reg [8:0] _5146;
    wire _5138;
    wire _5139;
    reg [8:0] _5140;
    wire _5132;
    wire _5133;
    reg [8:0] _5134;
    wire _5126;
    wire _5127;
    reg [8:0] _5128;
    wire _5120;
    wire _5121;
    reg [8:0] _5122;
    wire _5114;
    wire _5115;
    reg [8:0] _5116;
    wire _5108;
    wire _5109;
    reg [8:0] _5110;
    wire _5102;
    wire _5103;
    reg [8:0] _5104;
    wire _5096;
    wire _5097;
    reg [8:0] _5098;
    wire _5090;
    wire _5091;
    reg [8:0] _5092;
    wire _5084;
    wire _5085;
    reg [8:0] _5086;
    wire _5078;
    wire _5079;
    reg [8:0] _5080;
    wire _5072;
    wire _5073;
    reg [8:0] _5074;
    wire _5066;
    wire _5067;
    reg [8:0] _5068;
    wire _5060;
    wire _5061;
    reg [8:0] _5062;
    wire _5054;
    wire _5055;
    reg [8:0] _5056;
    wire [4:0] _6749;
    wire [4:0] _6750;
    wire [4:0] _260;
    reg [4:0] _5046;
    wire _5048;
    wire _5049;
    wire [7:0] _6758;
    wire [7:0] _6756;
    wire [7:0] _6759;
    wire [7:0] _261;
    reg [7:0] _6755;
    wire [7:0] _6911;
    wire [7:0] _6767;
    wire [7:0] _6765;
    wire [7:0] _6768;
    wire [7:0] _6769;
    wire [7:0] _262;
    reg [7:0] _6764;
    wire _5016;
    wire [7:0] _5018;
    wire _5014;
    wire [7:0] _5015;
    wire [7:0] _5019;
    wire [1:0] _5009;
    wire [7:0] _5011;
    wire [1:0] _5007;
    wire [7:0] _5008;
    wire [7:0] _5012;
    wire [2:0] _5002;
    wire [7:0] _5004;
    wire [2:0] _5000;
    wire [7:0] _5001;
    wire [7:0] _5005;
    wire [3:0] _4995;
    wire [7:0] _4997;
    wire [3:0] _4993;
    wire [7:0] _4994;
    wire [7:0] _4998;
    wire [4:0] _4988;
    wire [7:0] _4990;
    wire [4:0] _4986;
    wire [7:0] _4987;
    wire [7:0] _4991;
    wire [5:0] _4981;
    wire [7:0] _4983;
    wire [5:0] _4979;
    wire [7:0] _4980;
    wire [7:0] _4984;
    wire [6:0] _4974;
    wire [7:0] _4976;
    wire [6:0] _4972;
    wire [7:0] _4973;
    wire [7:0] _4977;
    wire _6773;
    wire _6775;
    wire _6771;
    wire _6777;
    wire _6778;
    wire _263;
    reg f_rx_msb;
    wire [7:0] _4970;
    wire [2:0] _4965;
    wire [2:0] _4966;
    reg [7:0] _5020;
    wire [3:0] _6796;
    wire [3:0] _6795;
    wire [7:0] _6797;
    wire [1:0] _6793;
    wire [5:0] _6792;
    wire [7:0] _6794;
    wire _6790;
    wire [6:0] _6789;
    wire [7:0] _6791;
    reg [7:0] _6798;
    wire [3:0] _6786;
    wire [3:0] _6785;
    wire [7:0] _6787;
    wire [5:0] _6783;
    wire [1:0] _6782;
    wire [7:0] _6784;
    wire [6:0] _6780;
    reg [7:0] _5822;
    wire [3:0] _5802;
    wire [7:0] _5803;
    wire [5:0] _5798;
    wire [7:0] _5799;
    wire [6:0] _5794;
    wire [7:0] _5795;
    wire _5788;
    wire [1:0] _5789;
    wire [3:0] _5790;
    wire [7:0] _5791;
    wire [7:0] _5792;
    wire _5787;
    wire [7:0] _5796;
    wire _5786;
    wire [7:0] _5800;
    wire _5785;
    wire [7:0] _5804;
    wire [7:0] _5823;
    wire _6779;
    wire [7:0] _6781;
    reg [7:0] _6788;
    reg [7:0] _6799;
    wire [7:0] _6800;
    wire [7:0] _264;
    reg [7:0] f_rx_sr;
    wire [7:0] _5021;
    reg [7:0] f_eng_d;
    wire _6766;
    wire _6901;
    wire _6760;
    wire _6761;
    wire _6899;
    wire [3:0] _6888;
    wire [1:0] _5815;
    wire [4:0] _6813;
    wire [3:0] _6809;
    wire _6811;
    wire _6806;
    wire _6807;
    wire _6804;
    wire _6802;
    wire _6803;
    wire _6805;
    wire _6808;
    wire _6812;
    wire [4:0] _6814;
    wire [4:0] _265;
    reg [4:0] _5811;
    wire [2:0] _5812;
    wire [2:0] _5784;
    wire _5813;
    wire [1:0] _5816;
    wire [4:0] _5782;
    wire [4:0] _5781;
    wire [4:0] _5780;
    wire [4:0] _5779;
    wire [4:0] _5778;
    wire [4:0] _5777;
    wire [4:0] _5776;
    wire [4:0] _6828;
    wire [2:0] _6825;
    wire _6827;
    wire [4:0] _6829;
    wire [4:0] _6830;
    wire [4:0] _266;
    reg [4:0] _5773;
    wire [4:0] _6834;
    wire [2:0] _6831;
    wire _6833;
    wire [4:0] _6835;
    wire [4:0] _6836;
    wire [4:0] _267;
    reg [4:0] _5770;
    wire [4:0] _6840;
    wire [2:0] _6837;
    wire _6839;
    wire [4:0] _6841;
    wire [4:0] _6842;
    wire [4:0] _268;
    reg [4:0] _5767;
    wire [4:0] _6846;
    wire [2:0] _6843;
    wire _6845;
    wire [4:0] _6847;
    wire [4:0] _6848;
    wire [4:0] _269;
    reg [4:0] _5764;
    wire [4:0] _6852;
    wire [2:0] _6849;
    wire _6851;
    wire [4:0] _6853;
    wire [4:0] _6854;
    wire [4:0] _270;
    reg [4:0] _5761;
    wire [4:0] _6858;
    wire [2:0] _6855;
    wire _6857;
    wire [4:0] _6859;
    wire [4:0] _6860;
    wire [4:0] _271;
    reg [4:0] _5758;
    wire [4:0] _6864;
    wire [2:0] _6861;
    wire _6863;
    wire [4:0] _6865;
    wire [4:0] _6866;
    wire [4:0] _272;
    reg [4:0] _5755;
    wire [4:0] _6870;
    wire [2:0] _6867;
    wire _6869;
    wire [4:0] _6871;
    wire _6822;
    wire _6823;
    wire _6820;
    wire _6818;
    wire _6816;
    wire _6817;
    wire _6819;
    wire _6821;
    wire _6824;
    wire [4:0] _6872;
    wire [4:0] _273;
    reg [4:0] _5752;
    wire [39:0] _5774;
    wire [4:0] _5775;
    reg [4:0] _5783;
    wire [1:0] _5805;
    wire _5807;
    wire _5808;
    wire [1:0] _5817;
    reg [4:0] _6885;
    wire [4:0] _6880;
    wire [4:0] _6886;
    wire _6887;
    wire [3:0] _6890;
    wire _6876;
    wire [3:0] _6878;
    wire _6874;
    wire [3:0] _6891;
    wire _6873;
    wire [3:0] _6892;
    wire [3:0] _6893;
    wire [3:0] _274;
    reg [3:0] f_rx_n;
    wire _4297;
    wire _4298;
    wire [2:0] _3432;
    wire [2:0] _3431;
    wire [2:0] _3430;
    wire [2:0] _3429;
    reg [2:0] f_w_rx_pin;
    wire _4290;
    wire _4289;
    wire f_partial;
    wire _4292;
    wire _4299;
    wire [1:0] _3424;
    wire [1:0] _3423;
    wire [1:0] _3422;
    wire [1:0] _3421;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _4287;
    wire _4288;
    wire _4300;
    reg f_eng_push;
    wire _4309;
    wire _4306;
    wire _4307;
    wire _4305;
    wire _4308;
    wire _4310;
    wire _6902;
    wire _5855;
    reg _6896;
    wire _275;
    wire _6897;
    wire _276;
    wire _6904;
    wire _277;
    reg f_eng_wait;
    wire [7:0] _6910;
    wire _6757;
    wire _6908;
    wire _4242;
    wire _4243;
    wire _2204;
    wire [2:0] _2198;
    wire _2193;
    wire g_tx_bit_0;
    wire _2194;
    wire _2195;
    wire _2196;
    wire [2:0] _2199;
    wire _2201;
    wire _2202;
    wire _2163;
    wire _2203;
    wire _2205;
    reg _2208;
    wire _2156;
    wire g_rx_push;
    reg g_push_r;
    wire _2209;
    wire _4244;
    wire _6751;
    wire _6752;
    wire _6906;
    wire _6909;
    wire _278;
    reg _4241;
    wire _4247;
    wire _4246;
    wire _4248;
    wire [7:0] _6912;
    wire [7:0] _6913;
    wire [7:0] _279;
    wire [7:0] _280;
    wire [8:0] _5035;
    wire [7:0] _6914;
    wire [7:0] _281;
    reg [7:0] _5033;
    wire _6915;
    wire _6316;
    wire _6317;
    wire _6916;
    wire _282;
    reg _5030;
    wire [8:0] _5034;
    wire [8:0] _5036;
    reg [8:0] _5050;
    wire [4:0] _6922;
    wire _6919;
    wire _4435;
    wire _4436;
    wire _4437;
    wire _4438;
    wire _4428;
    wire _4429;
    wire _4430;
    wire _4431;
    wire _4439;
    wire _4389;
    wire [1:0] _4383;
    wire [1:0] _4382;
    wire [1:0] _4384;
    wire [1:0] _4380;
    wire [1:0] _4379;
    wire [1:0] _4378;
    wire [1:0] _4377;
    reg [1:0] _4381;
    wire [1:0] f_a_tx_op;
    wire _4387;
    wire _4390;
    wire _6917;
    wire _6918;
    wire _283;
    wire _6920;
    wire [4:0] _6923;
    wire [4:0] _284;
    reg [4:0] _5027;
    reg [8:0] _5237;
    wire [7:0] _5238;
    wire _6325;
    wire _6326;
    wire [7:0] _6327;
    wire _285;
    wire _4401;
    wire _4399;
    wire _4400;
    wire _4402;
    wire [7:0] _6329;
    wire [6:0] _6930;
    wire [7:0] _6931;
    wire [6:0] _6928;
    wire [7:0] _6929;
    wire [7:0] _6932;
    wire [7:0] _6933;
    wire [7:0] _6934;
    wire [7:0] _6935;
    wire [7:0] _6936;
    wire [7:0] _6924;
    wire [7:0] _6925;
    wire [7:0] _6926;
    wire [7:0] _6927;
    wire [7:0] _6937;
    wire [7:0] _286;
    reg [7:0] g_byte;
    wire [7:0] _6330;
    wire _6331;
    wire [7:0] _6339;
    wire _6324;
    wire [7:0] _6340;
    wire _6341;
    wire [2:0] _6945;
    wire [2:0] _6946;
    wire [2:0] _6947;
    wire [2:0] _6948;
    wire [2:0] _6949;
    wire [2:0] _6939;
    wire [2:0] _6940;
    wire [2:0] _6941;
    wire [2:0] _6942;
    wire [2:0] _6943;
    wire [2:0] _6950;
    wire [2:0] _6952;
    wire [2:0] _287;
    reg [2:0] g_bitpos;
    reg _6349;
    wire _5691;
    wire _6963;
    wire _6964;
    wire [4:0] _6959;
    wire _6961;
    wire _6956;
    wire _6958;
    wire _6962;
    wire _6965;
    wire [7:0] _6966;
    wire [7:0] _6967;
    wire [7:0] _288;
    reg [7:0] _6955;
    wire _6978;
    wire _6979;
    wire [4:0] _6974;
    wire _6976;
    wire _6971;
    wire _6973;
    wire _6977;
    wire _6980;
    wire [7:0] _6981;
    wire [7:0] _6982;
    wire [7:0] _289;
    reg [7:0] _6970;
    wire _6993;
    wire _6994;
    wire [4:0] _6989;
    wire _6991;
    wire _6986;
    wire _6988;
    wire _6992;
    wire _6995;
    wire [7:0] _6996;
    wire [7:0] _6997;
    wire [7:0] _290;
    reg [7:0] _6985;
    wire _7008;
    wire _7009;
    wire [4:0] _7004;
    wire _7006;
    wire _7001;
    wire _7003;
    wire _7007;
    wire _7010;
    wire [7:0] _7011;
    wire [7:0] _7012;
    wire [7:0] _291;
    reg [7:0] _7000;
    wire [31:0] _7173;
    wire [30:0] _7166;
    wire [31:0] _7168;
    wire _7159;
    wire _7160;
    wire [31:0] _7162;
    wire [30:0] _7156;
    wire [31:0] _7158;
    wire [31:0] _7163;
    wire _7020;
    wire _7021;
    wire [4:0] _7016;
    wire _7018;
    wire _7013;
    wire _7015;
    wire _7019;
    wire _7022;
    wire [7:0] _7023;
    wire [7:0] _7024;
    wire [7:0] _292;
    reg [7:0] _6512;
    wire [5:0] _6513;
    wire [5:0] _7152;
    wire _7153;
    wire _7154;
    wire [9:0] _7147;
    wire _7149;
    wire _7150;
    wire _7032;
    wire _7033;
    wire [4:0] _7028;
    wire _7030;
    wire _7025;
    wire _7027;
    wire _7031;
    wire _7034;
    wire [7:0] _7035;
    wire [7:0] _7036;
    wire [7:0] _293;
    reg [7:0] _2519;
    wire _5597;
    wire _7146;
    wire _7151;
    wire _7155;
    wire [31:0] _7164;
    wire [31:0] _7165;
    wire _7047;
    wire _7048;
    wire [4:0] _7043;
    wire _7045;
    wire _7040;
    wire _7042;
    wire _7046;
    wire _7049;
    wire [7:0] _7050;
    wire [7:0] _7051;
    wire [7:0] _294;
    reg [7:0] _7039;
    wire [5:0] _7066;
    wire [5:0] _7061;
    wire [5:0] _7062;
    wire [5:0] _7063;
    wire [5:0] _7064;
    wire [5:0] _7055;
    wire [5:0] _7056;
    wire [5:0] _7057;
    wire [5:0] _7058;
    wire [5:0] _7059;
    wire [5:0] _7065;
    wire [5:0] _7067;
    wire [5:0] _7069;
    wire [5:0] _295;
    reg [5:0] g_left;
    wire _2562;
    wire _2563;
    wire _5684;
    wire _5683;
    wire _5685;
    wire _5686;
    wire [31:0] _7169;
    wire _2489;
    wire [31:0] _7170;
    wire [31:0] _7171;
    wire _7080;
    wire _7081;
    wire [4:0] _7076;
    wire _7078;
    wire _7073;
    wire _7075;
    wire _7079;
    wire _7082;
    wire [7:0] _7083;
    wire [7:0] _7084;
    wire [7:0] _296;
    reg [7:0] _7072;
    wire _7095;
    wire _7096;
    wire [4:0] _7091;
    wire _7093;
    wire _7088;
    wire _7090;
    wire _7094;
    wire _7097;
    wire [7:0] _7098;
    wire [7:0] _7099;
    wire [7:0] _297;
    reg [7:0] _7087;
    wire _7110;
    wire _7111;
    wire [4:0] _7106;
    wire _7108;
    wire _7103;
    wire _7105;
    wire _7109;
    wire _7112;
    wire [7:0] _7113;
    wire [7:0] _7114;
    wire [7:0] _298;
    reg [7:0] _7102;
    wire _7125;
    wire _7126;
    wire [4:0] _7121;
    wire _7123;
    wire _7118;
    wire _7120;
    wire _7124;
    wire _7127;
    wire [7:0] _7128;
    wire [7:0] _7129;
    wire [7:0] _299;
    reg [7:0] _7117;
    wire [31:0] _7139;
    wire _7136;
    wire _7137;
    wire [31:0] _7140;
    wire [30:0] _7133;
    wire [31:0] _7135;
    wire [31:0] _7141;
    wire [30:0] _7130;
    wire [31:0] _7132;
    wire [31:0] _7142;
    wire [31:0] _7143;
    wire [31:0] _7144;
    wire [31:0] _7145;
    wire [31:0] _7172;
    wire [31:0] _7174;
    wire [31:0] _7176;
    wire [31:0] _300;
    reg [31:0] g_crc;
    wire _5690;
    wire _5692;
    wire _6350;
    wire _6351;
    wire _7177;
    wire _7178;
    wire _7180;
    wire _7182;
    wire _301;
    reg g_last;
    wire _4516;
    wire _4513;
    wire _4517;
    wire _7184;
    wire _7185;
    wire _7186;
    wire _7188;
    wire _302;
    reg g_prev;
    wire _4510;
    wire _7189;
    wire _7190;
    wire _303;
    reg _4506;
    wire _4502;
    wire _7192;
    wire _7194;
    wire _7196;
    wire _304;
    reg _4500;
    wire _4496;
    wire _4497;
    wire _4501;
    wire _4503;
    wire _4507;
    wire _4495;
    wire _4511;
    wire _4518;
    wire _4519;
    wire _4520;
    wire [15:0] _7207;
    wire [15:0] _7198;
    wire [15:0] _7199;
    wire [15:0] _7200;
    wire [15:0] _7201;
    wire [15:0] _7202;
    wire [15:0] _7208;
    wire [15:0] _7210;
    wire [15:0] _305;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2557;
    wire _2564;
    wire [2:0] _7227;
    wire [2:0] _7228;
    wire [2:0] _7246;
    wire [2:0] _7248;
    wire [2:0] _306;
    reg [2:0] g_run;
    wire _2487;
    wire _7256;
    wire _7257;
    wire [4:0] _7252;
    wire _7254;
    wire _7249;
    wire _7251;
    wire _7255;
    wire _7258;
    wire [7:0] _7259;
    wire [7:0] _7260;
    wire [7:0] _307;
    reg [7:0] _2478;
    wire [1:0] _2479;
    wire _2481;
    wire _2482;
    wire _2488;
    wire _4393;
    wire _4394;
    wire _4397;
    wire _2471;
    wire _2472;
    reg _2468;
    wire _2469;
    wire _2461;
    wire _2460;
    wire _2459;
    wire _2458;
    wire _2457;
    wire _2456;
    wire _2455;
    wire _2454;
    wire [2:0] _2453;
    reg _2462;
    reg _2465;
    wire _2470;
    wire _2452;
    wire _2473;
    wire _2552;
    wire _2427;
    wire _2428;
    wire _2549;
    wire _2548;
    wire _2550;
    wire _2553;
    wire _2554;
    wire _2555;
    wire _2546;
    wire _2545;
    wire _2547;
    wire _2556;
    wire _4425;
    wire _4427;
    wire _7261;
    wire _7262;
    wire _7263;
    wire _7267;
    wire _6096;
    wire _7269;
    wire _6092;
    wire _6090;
    wire _6093;
    wire _6094;
    wire _7271;
    wire _308;
    reg _2733;
    wire _7273;
    wire _309;
    wire _2541;
    wire _2542;
    wire _2543;
    wire _2544;
    wire _6394;
    wire _6393;
    wire _6395;
    wire _6396;
    wire _6398;
    wire [15:0] _7284;
    wire [15:0] _7286;
    wire [15:0] _310;
    reg [15:0] g_ph;
    wire _2423;
    wire _2353;
    wire _2352;
    wire _2351;
    wire _2350;
    wire _2349;
    wire _2348;
    wire _2347;
    wire _2346;
    reg _2354;
    reg _2357;
    wire _2358;
    wire _2377;
    wire _2378;
    wire _2426;
    wire [17:0] _2417;
    wire _2415;
    wire _2416;
    wire [18:0] _2418;
    wire [17:0] _2413;
    wire [14:0] _2404;
    wire [15:0] _2405;
    reg [15:0] _2408;
    wire [18:0] _2410;
    wire _2411;
    wire _2412;
    wire [18:0] _2414;
    wire _2419;
    wire _7287;
    wire _7288;
    wire _7293;
    wire _7295;
    wire _311;
    reg g_hoff;
    wire _2360;
    wire [16:0] _2376;
    wire [18:0] _2382;
    wire _2383;
    wire _2384;
    wire [18:0] _2386;
    wire [17:0] _2341;
    wire [18:0] _2334;
    wire _7303;
    wire _7304;
    wire [4:0] _7299;
    wire _7301;
    wire _7296;
    wire _7298;
    wire _7302;
    wire _7305;
    wire [7:0] _7306;
    wire [7:0] _7307;
    wire [7:0] _312;
    reg [7:0] _2328;
    wire _7315;
    wire _7316;
    wire [4:0] _7311;
    wire _7313;
    wire _7308;
    wire _7310;
    wire _7314;
    wire _7317;
    wire [7:0] _7318;
    wire [7:0] _7319;
    wire [7:0] _313;
    reg [7:0] _2325;
    wire [15:0] _2329;
    wire [14:0] _2330;
    wire [18:0] _2332;
    wire [18:0] _2335;
    reg [18:0] _2338;
    wire _2339;
    wire _2340;
    wire [18:0] _2342;
    wire _2387;
    wire _2401;
    wire _1015;
    wire _2320;
    wire _2319;
    wire _2321;
    wire _2402;
    wire _2420;
    wire _2422;
    wire _2448;
    wire _2315;
    wire _2316;
    wire _2312;
    wire _2317;
    wire _2309;
    reg _2306;
    wire _2299;
    wire _2298;
    wire _2297;
    wire _2296;
    wire _2295;
    wire _2294;
    wire _2293;
    wire _2292;
    wire _7327;
    wire _7328;
    wire [4:0] _7323;
    wire _7325;
    wire _7320;
    wire _7322;
    wire _7326;
    wire _7329;
    wire [7:0] _7330;
    wire [7:0] _7331;
    wire [7:0] _314;
    reg [7:0] _2290;
    wire [2:0] _2291;
    reg _2300;
    reg _2303;
    wire _2307;
    wire _2308;
    wire _2310;
    wire _2318;
    wire _2451;
    wire _2474;
    wire [1:0] _2313;
    wire _4480;
    wire _4481;
    wire _2287;
    wire _4477;
    wire _4475;
    wire _7339;
    wire _7340;
    wire [4:0] _7335;
    wire _7337;
    wire _7332;
    wire _7334;
    wire _7338;
    wire _7341;
    wire [7:0] _7342;
    wire [7:0] _7343;
    wire [7:0] _315;
    reg [7:0] _2284;
    wire _2285;
    wire _4473;
    wire _4474;
    wire _4476;
    wire _4478;
    wire _4482;
    wire _4483;
    wire _4486;
    wire [1:0] _7353;
    wire [1:0] _7405;
    wire _2535;
    wire [1:0] _7407;
    wire _7053;
    wire [1:0] _7414;
    wire _4472;
    wire [1:0] _7421;
    wire _4212;
    wire _4213;
    wire [1:0] _7423;
    wire [1:0] _316;
    reg [1:0] g_mode;
    wire _2281;
    wire _2286;
    wire _2475;
    wire _2490;
    wire _2511;
    wire _2524;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2582;
    wire _4205;
    wire _5884;
    wire _4206;
    wire _5885;
    wire _317;
    wire _5041;
    wire _5043;
    wire _7424;
    wire [5:0] _7430;
    reg [5:0] _7433;
    wire [5:0] _318;
    wire f_tx_empty;
    wire _4410;
    wire _4411;
    wire _4413;
    wire [7:0] _6109;
    wire [6:0] _7440;
    wire [7:0] _7441;
    wire [6:0] _7438;
    wire [7:0] _7439;
    wire [7:0] _7442;
    wire [7:0] _7443;
    wire [7:0] _7444;
    wire [7:0] _7445;
    wire [7:0] _7446;
    wire [7:0] _7434;
    wire [7:0] _7435;
    wire [7:0] _7436;
    wire [7:0] _7437;
    wire [7:0] _7447;
    wire [7:0] _319;
    reg [7:0] g_byte_0;
    wire [7:0] _6110;
    wire _6111;
    wire [7:0] _6119;
    wire _6104;
    wire [7:0] _6120;
    wire _6121;
    wire [2:0] _7455;
    wire [5:0] _2147;
    wire [5:0] _2143;
    wire _2148;
    wire _2149;
    wire [9:0] _2139;
    wire _2141;
    wire _2142;
    wire _2150;
    wire _2151;
    wire [2:0] _7456;
    wire [2:0] _7457;
    wire [2:0] _7458;
    wire [2:0] _7459;
    wire [2:0] _7449;
    wire [2:0] _7450;
    wire [2:0] _7451;
    wire [2:0] _7452;
    wire [2:0] _7453;
    wire [2:0] _7460;
    wire [2:0] _7462;
    wire [2:0] _320;
    reg [2:0] g_bitpos_0;
    reg _6129;
    wire _5551;
    wire _7473;
    wire _7474;
    wire [4:0] _7469;
    wire _7471;
    wire _7466;
    wire _7468;
    wire _7472;
    wire _7475;
    wire [7:0] _7476;
    wire [7:0] _7477;
    wire [7:0] _321;
    reg [7:0] _7465;
    wire _7488;
    wire _7489;
    wire [4:0] _7484;
    wire _7486;
    wire _7481;
    wire _7483;
    wire _7487;
    wire _7490;
    wire [7:0] _7491;
    wire [7:0] _7492;
    wire [7:0] _322;
    reg [7:0] _7480;
    wire _7503;
    wire _7504;
    wire [4:0] _7499;
    wire _7501;
    wire _7496;
    wire _7498;
    wire _7502;
    wire _7505;
    wire [7:0] _7506;
    wire [7:0] _7507;
    wire [7:0] _323;
    reg [7:0] _7495;
    wire _7518;
    wire _7519;
    wire [4:0] _7514;
    wire _7516;
    wire _7511;
    wire _7513;
    wire _7517;
    wire _7520;
    wire [7:0] _7521;
    wire [7:0] _7522;
    wire [7:0] _324;
    reg [7:0] _7510;
    wire [31:0] _7683;
    wire [30:0] _7676;
    wire [31:0] _7678;
    wire _7669;
    wire _7670;
    wire [31:0] _7672;
    wire [30:0] _7666;
    wire [31:0] _7668;
    wire [31:0] _7673;
    wire _7530;
    wire _7531;
    wire [4:0] _7526;
    wire _7528;
    wire _7523;
    wire _7525;
    wire _7529;
    wire _7532;
    wire [7:0] _7533;
    wire [7:0] _7534;
    wire [7:0] _325;
    reg [7:0] _6292;
    wire [5:0] _6293;
    wire [5:0] _7662;
    wire _7663;
    wire _7664;
    wire [9:0] _7657;
    wire _7659;
    wire _7660;
    wire _7542;
    wire _7543;
    wire [4:0] _7538;
    wire _7540;
    wire _7535;
    wire _7537;
    wire _7541;
    wire _7544;
    wire [7:0] _7545;
    wire [7:0] _7546;
    wire [7:0] _326;
    reg [7:0] _2146;
    wire _5451;
    wire _7656;
    wire _7661;
    wire _7665;
    wire [31:0] _7674;
    wire _2117;
    wire _2138;
    wire [31:0] _7675;
    wire _7557;
    wire _7558;
    wire [4:0] _7553;
    wire _7555;
    wire _7550;
    wire _7552;
    wire _7556;
    wire _7559;
    wire [7:0] _7560;
    wire [7:0] _7561;
    wire [7:0] _327;
    reg [7:0] _7549;
    wire [5:0] _7576;
    wire [5:0] _7571;
    wire [5:0] _7572;
    wire [5:0] _7573;
    wire [5:0] _7574;
    wire [5:0] _7565;
    wire [5:0] _7566;
    wire [5:0] _7567;
    wire [5:0] _7568;
    wire [5:0] _7569;
    wire [5:0] _7575;
    wire [5:0] _7577;
    wire [5:0] _7579;
    wire [5:0] _328;
    reg [5:0] g_left_0;
    wire _2189;
    wire _2190;
    wire _5544;
    wire _5543;
    wire _5545;
    wire _5546;
    wire [31:0] _7679;
    wire _2116;
    wire [31:0] _7680;
    wire [31:0] _7681;
    wire _7590;
    wire _7591;
    wire [4:0] _7586;
    wire _7588;
    wire _7583;
    wire _7585;
    wire _7589;
    wire _7592;
    wire [7:0] _7593;
    wire [7:0] _7594;
    wire [7:0] _329;
    reg [7:0] _7582;
    wire _7605;
    wire _7606;
    wire [4:0] _7601;
    wire _7603;
    wire _7598;
    wire _7600;
    wire _7604;
    wire _7607;
    wire [7:0] _7608;
    wire [7:0] _7609;
    wire [7:0] _330;
    reg [7:0] _7597;
    wire _7620;
    wire _7621;
    wire [4:0] _7616;
    wire _7618;
    wire _7613;
    wire _7615;
    wire _7619;
    wire _7622;
    wire [7:0] _7623;
    wire [7:0] _7624;
    wire [7:0] _331;
    reg [7:0] _7612;
    wire _7635;
    wire _7636;
    wire [4:0] _7631;
    wire _7633;
    wire _7628;
    wire _7630;
    wire _7634;
    wire _7637;
    wire [7:0] _7638;
    wire [7:0] _7639;
    wire [7:0] _332;
    reg [7:0] _7627;
    wire [31:0] _7649;
    wire _7646;
    wire _7647;
    wire [31:0] _7650;
    wire [30:0] _7643;
    wire [31:0] _7645;
    wire [31:0] _7651;
    wire [30:0] _7640;
    wire [31:0] _7642;
    wire [31:0] _7652;
    wire [31:0] _7653;
    wire [31:0] _7654;
    wire [31:0] _7655;
    wire [31:0] _7682;
    wire [31:0] _7684;
    wire [31:0] _7686;
    wire [31:0] _333;
    reg [31:0] g_crc_0;
    wire _5550;
    wire _5552;
    wire _6130;
    wire _6131;
    wire _7687;
    wire _7688;
    wire _7690;
    wire _7692;
    wire _334;
    reg g_last_0;
    wire _4573;
    wire _4570;
    wire _4574;
    wire _7694;
    wire _7695;
    wire _7696;
    wire _7698;
    wire _335;
    reg g_prev_0;
    wire _4567;
    wire _7699;
    wire _7700;
    wire _336;
    reg _4563;
    wire _4559;
    wire _7702;
    wire _7704;
    wire _7706;
    wire _337;
    reg _4557;
    wire _4553;
    wire _4554;
    wire _4558;
    wire _4560;
    wire _4564;
    wire _4552;
    wire _4568;
    wire _4575;
    wire _4576;
    wire _4577;
    wire [15:0] _7717;
    wire [15:0] _7708;
    wire [15:0] _7709;
    wire [15:0] _7710;
    wire [15:0] _7711;
    wire [15:0] _7712;
    wire [15:0] _7718;
    wire [15:0] _7720;
    wire [15:0] _338;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2184;
    wire _2191;
    wire [2:0] _7737;
    wire [2:0] _7738;
    wire [2:0] _7756;
    wire [2:0] _7758;
    wire [2:0] _339;
    reg [2:0] g_run_0;
    wire _2114;
    wire _7766;
    wire _7767;
    wire [4:0] _7762;
    wire _7764;
    wire _7759;
    wire _7761;
    wire _7765;
    wire _7768;
    wire [7:0] _7769;
    wire [7:0] _7770;
    wire [7:0] _340;
    reg [7:0] _2105;
    wire [1:0] _2106;
    wire _2108;
    wire _2109;
    wire _2115;
    wire _4404;
    wire _4405;
    wire _4408;
    wire _2098;
    wire _2099;
    reg _2095;
    wire _2096;
    wire _2088;
    wire _2087;
    wire _2086;
    wire _2085;
    wire _2084;
    wire _2083;
    wire _2082;
    wire _2081;
    wire [2:0] _2080;
    reg _2089;
    reg _2092;
    wire _2097;
    wire _2079;
    wire _2100;
    wire _2179;
    wire _2054;
    wire _2055;
    wire _2176;
    wire _2175;
    wire _2177;
    wire _2180;
    wire _2181;
    wire _2182;
    wire _2173;
    wire _2172;
    wire _2174;
    wire _2183;
    wire _4432;
    wire _4434;
    wire _7771;
    wire _7772;
    wire _7773;
    wire _7777;
    wire _6657;
    wire _7779;
    wire _6670;
    wire _6668;
    wire _6671;
    wire _6672;
    wire _7781;
    wire _341;
    reg _2759;
    wire _7783;
    wire _342;
    wire _2168;
    wire _7791;
    wire _7792;
    wire [4:0] _7787;
    wire _7789;
    wire _7784;
    wire _7786;
    wire _7790;
    wire _7793;
    wire [7:0] _7794;
    wire [7:0] _7795;
    wire [7:0] _343;
    reg [7:0] _2166;
    wire _2167;
    wire _2169;
    wire _2170;
    wire _2171;
    wire _6174;
    wire _6173;
    wire _6175;
    wire _6176;
    wire _6178;
    wire [15:0] _7806;
    wire [15:0] _7808;
    wire [15:0] _344;
    reg [15:0] g_ph_0;
    wire _2050;
    wire _1980;
    wire _1979;
    wire _1978;
    wire _1977;
    wire _1976;
    wire _1975;
    wire _1974;
    wire [7:0] _346;
    reg [7:0] _1972;
    wire _1973;
    reg _1981;
    reg _1984;
    wire _1985;
    wire _2004;
    wire _2005;
    wire _2053;
    wire [17:0] _2044;
    wire _2042;
    wire _2043;
    wire [18:0] _2045;
    wire [17:0] _2040;
    wire [14:0] _2031;
    wire [15:0] _2032;
    reg [15:0] _2035;
    wire [18:0] _2037;
    wire _2038;
    wire _2039;
    wire [18:0] _2041;
    wire _2046;
    wire _7809;
    wire _7810;
    wire _7815;
    wire _7817;
    wire _347;
    reg g_hoff_0;
    wire _1987;
    wire [16:0] _2003;
    wire [18:0] _2009;
    wire _2010;
    wire _2011;
    wire [18:0] _2013;
    wire [17:0] _1965;
    wire [18:0] _1958;
    wire _7825;
    wire _7826;
    wire [4:0] _7821;
    wire _7823;
    wire _7818;
    wire _7820;
    wire _7824;
    wire _7827;
    wire [7:0] _7828;
    wire [7:0] _7829;
    wire [7:0] _348;
    reg [7:0] _1952;
    wire _7837;
    wire _7838;
    wire [4:0] _7833;
    wire _7835;
    wire _7830;
    wire _7832;
    wire _7836;
    wire _7839;
    wire [7:0] _7840;
    wire [7:0] _7841;
    wire [7:0] _349;
    reg [7:0] _1949;
    wire [15:0] _1953;
    wire [14:0] _1954;
    wire [18:0] _1956;
    wire [18:0] _1959;
    reg [18:0] _1962;
    wire _1963;
    wire _1964;
    wire [18:0] _1966;
    wire _2014;
    wire _2028;
    wire _1029;
    wire _1944;
    wire _1943;
    wire _1945;
    wire _2029;
    wire _2047;
    wire _2049;
    wire _2075;
    wire [1:0] _1937;
    wire _1939;
    wire _1940;
    wire _1941;
    wire _1933;
    reg _1930;
    wire _1923;
    wire _1922;
    wire _1921;
    wire _1920;
    wire _1919;
    wire _1918;
    wire _1917;
    wire _1916;
    wire _7849;
    wire _7850;
    wire [4:0] _7845;
    wire _7847;
    wire _7842;
    wire _7844;
    wire _7848;
    wire _7851;
    wire [7:0] _7852;
    wire [7:0] _7853;
    wire [7:0] _350;
    reg [7:0] _1914;
    wire [2:0] _1915;
    reg _1924;
    reg _1927;
    wire _1931;
    wire _1932;
    wire _1934;
    wire _1942;
    wire _2078;
    wire _1911;
    wire _2101;
    wire _7861;
    wire _7862;
    wire [4:0] _7857;
    wire _7859;
    wire _7854;
    wire _7856;
    wire _7860;
    wire _7863;
    wire [7:0] _7864;
    wire [7:0] _7865;
    wire [7:0] _351;
    reg [7:0] _1908;
    wire _1909;
    wire _1905;
    wire _1910;
    wire _2102;
    wire [1:0] _7931;
    wire _2162;
    wire [1:0] _7933;
    wire _7563;
    wire [1:0] _7940;
    wire _4529;
    wire [1:0] _7947;
    wire [2:0] _3416;
    wire [2:0] _3415;
    wire [2:0] _3414;
    wire [2:0] _3413;
    reg [2:0] f_w_tx_pin;
    wire _3409;
    wire _3408;
    wire _3407;
    wire _3406;
    reg _3410;
    wire _7866;
    wire _7867;
    wire [2:0] _7869;
    wire [2:0] _352;
    wire _4254;
    wire _4255;
    wire [1:0] _7949;
    wire [1:0] _353;
    reg [1:0] g_mode_0;
    wire _1936;
    wire _2755;
    wire [1:0] _7950;
    wire [1:0] _354;
    wire _7958;
    wire _7959;
    wire [4:0] _7954;
    wire _7956;
    wire _7951;
    wire _7953;
    wire _7957;
    wire _7960;
    wire [7:0] _7961;
    wire _4692;
    wire _4693;
    wire [7:0] _7962;
    wire [7:0] _355;
    reg [7:0] _2539;
    wire _2540;
    wire _2724;
    wire _2728;
    wire _2730;
    wire _2735;
    wire _2740;
    wire f_pkt_tx_req0;
    wire _2744;
    wire f_pkt_g0;
    wire _7963;
    wire _7965;
    wire _7967;
    wire _7969;
    wire _356;
    reg _2218;
    wire _2721;
    wire [2:0] _7973;
    wire [2:0] _7974;
    wire [2:0] _7976;
    wire [2:0] _7977;
    wire [2:0] _357;
    reg [2:0] f_pf_n;
    wire _2224;
    wire _2225;
    wire _2220;
    wire _2226;
    wire f_fetch_rd;
    wire _2228;
    wire _2235;
    wire _2720;
    wire _2722;
    wire _2787;
    wire _2790;
    wire _2792;
    wire _2793;
    wire _2794;
    wire _2795;
    wire _2798;
    wire _7971;
    wire _7979;
    wire _7980;
    wire _358;
    reg f_pf_infl;
    wire _7984;
    wire [127:0] _7985;
    wire [127:0] _359;
    reg [127:0] f_shadow0;
    wire [63:0] _607;
    wire [2:0] _5963;
    wire [2:0] _5962;
    wire [2:0] _5964;
    wire [2:0] _5960;
    wire [2:0] _5959;
    wire [2:0] _5958;
    wire [2:0] _5957;
    reg [2:0] _5961;
    wire [2:0] f_a_rst;
    wire _7986;
    wire _7987;
    wire [15:0] _8003;
    wire [15:0] _8005;
    wire [15:0] _360;
    reg [15:0] _519;
    wire [1:0] _1158;
    reg [15:0] _1159;
    wire _1161;
    wire _1252;
    wire [1:0] _502;
    wire [3:0] _503;
    wire [7:0] _504;
    wire [111:0] _1126;
    wire [7:0] f_chgmask3;
    wire [111:0] _1120;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8012;
    wire [7:0] _8013;
    wire [7:0] _8014;
    wire [7:0] f_watch;
    wire [7:0] _8009;
    wire [7:0] _8010;
    wire [7:0] _8015;
    wire _8006;
    wire _8007;
    wire [7:0] _8016;
    reg [7:0] _8019;
    wire [7:0] f_kept;
    wire [7:0] _505;
    reg [7:0] _437;
    wire [7:0] f_chg_now;
    wire _8021;
    wire [7:0] _8023;
    wire _8020;
    wire [7:0] _8024;
    wire [7:0] _8026;
    wire [7:0] _362;
    reg [7:0] f_changed;
    wire [7:0] _501;
    wire [7:0] f_changed_all;
    wire [7:0] _1152;
    wire _1154;
    wire _1155;
    wire [7:0] f_chgmask1;
    wire _1151;
    wire _1156;
    wire [7:0] _1145;
    wire [7:0] _1143;
    wire [7:0] _364;
    reg [7:0] _431;
    reg [7:0] f_pins_s;
    wire [7:0] _1144;
    wire [7:0] _1146;
    wire _1148;
    wire [111:0] _1114;
    wire f_valid1;
    wire _1149;
    wire _1157;
    wire _1253;
    wire _1263;
    wire _1302;
    wire _1303;
    wire _1307;
    wire f_fire1;
    wire [1:0] _1479;
    wire [1:0] f_winner;
    reg [5:0] _8036;
    wire _8037;
    wire _8038;
    wire [5:0] _8039;
    wire [5:0] _8030;
    wire [5:0] _365;
    reg [5:0] _8029;
    wire [1:0] f_policy;
    wire _8033;
    wire [5:0] _8034;
    wire [5:0] _8035;
    wire [5:0] _8040;
    wire _8031;
    wire [5:0] _8041;
    wire [5:0] _8042;
    wire [5:0] _366;
    reg [5:0] _591;
    wire [5:0] _4865;
    wire _4866;
    wire _4867;
    wire _4868;
    wire _4873;
    wire _4878;
    wire _4883;
    wire _4864;
    wire _4884;
    wire _4911;
    wire _8044;
    wire _6080;
    wire _6081;
    wire _6079;
    wire _6082;
    wire _8046;
    wire _367;
    reg f_pf_on;
    wire _8047;
    wire _8048;
    wire _368;
    reg _579;
    wire _576;
    wire _580;
    wire _574;
    wire _575;
    wire _581;
    wire _585;
    wire _593;
    wire _605;
    wire _3375;
    wire _3376;
    wire f_entry_now;
    wire f_act_en;
    wire _8050;
    wire [15:0] _8066;
    wire [15:0] _8068;
    wire [15:0] _369;
    reg [15:0] f_clk0;
    wire [1:0] _2956;
    reg [15:0] _2957;
    wire [15:0] _2955;
    wire _2958;
    wire [63:0] _567;
    wire _2953;
    wire _2951;
    wire _2952;
    wire _2954;
    wire _2959;
    wire _2964;
    wire _2986;
    wire f_viol_now;
    wire [2:0] _8074;
    wire [2:0] _8077;
    wire _8070;
    wire [2:0] _8078;
    wire _8069;
    wire [2:0] _8083;
    wire [2:0] _8085;
    wire [2:0] _370;
    reg [2:0] f_beat_r;
    wire _534;
    wire f_in_fetch;
    wire _535;
    wire [127:0] _8090;
    wire _8086;
    wire [127:0] _8091;
    wire [127:0] _371;
    reg [127:0] _475;
    wire [511:0] f_rec;
    wire [111:0] _486;
    wire f_valid0;
    wire _494;
    wire _512;
    wire _938;
    wire _1052;
    wire _1099;
    wire f_in_eval;
    wire _1100;
    wire _1109;
    wire f_fire0;
    wire _1575;
    wire _1576;
    wire _1690;
    wire [1:0] _8373;
    wire _8358;
    wire [1:0] _8360;
    wire _8356;
    wire [1:0] _8374;
    wire _8355;
    wire [1:0] _8377;
    wire _8094;
    wire _8093;
    wire _8095;
    wire _8096;
    wire _372;
    reg _3373;
    wire [1:0] _8379;
    wire _8098;
    wire [7:0] _8099;
    wire [7:0] _8100;
    wire [7:0] _373;
    reg [7:0] _1693;
    wire _1694;
    wire [6:0] _8113;
    wire [3:0] _8109;
    wire _8111;
    wire _8106;
    wire _8107;
    wire _8104;
    wire _8102;
    wire _8103;
    wire _8105;
    wire _8108;
    wire _8112;
    wire [6:0] _8114;
    wire [6:0] _374;
    reg [6:0] _461;
    wire _3359;
    wire _3360;
    wire _3361;
    wire [5:0] _8117;
    wire _8116;
    wire [5:0] _8118;
    wire [5:0] _8119;
    wire [5:0] _375;
    reg [5:0] _3354;
    wire [6:0] _3355;
    wire _3356;
    wire [5:0] _8122;
    wire _8121;
    wire [5:0] _8123;
    wire [5:0] _8124;
    wire [5:0] _376;
    reg [5:0] _3349;
    wire gnd;
    wire [6:0] _3350;
    wire _3351;
    wire _3357;
    wire [7:0] _8131;
    wire [7:0] _8132;
    wire [7:0] _377;
    reg [7:0] _8127;
    wire [7:0] _8139;
    wire [7:0] _8140;
    wire [7:0] _378;
    reg [7:0] _8135;
    wire [7:0] _8147;
    wire [7:0] _8148;
    wire [7:0] _379;
    reg [7:0] _8143;
    wire [7:0] _8155;
    wire [7:0] _8156;
    wire [7:0] _380;
    reg [7:0] _8151;
    wire [31:0] _8344;
    wire [31:0] _8342;
    wire [31:0] _8271;
    wire [30:0] _8269;
    wire [31:0] _8270;
    wire [31:0] _8272;
    wire [30:0] _8266;
    wire [31:0] _8267;
    wire [30:0] _8259;
    wire [31:0] _8260;
    wire [31:0] _8262;
    wire [30:0] _8256;
    wire [31:0] _8257;
    wire [30:0] _8249;
    wire [31:0] _8250;
    wire [31:0] _8252;
    wire [30:0] _8246;
    wire [31:0] _8247;
    wire [30:0] _8239;
    wire [31:0] _8240;
    wire [31:0] _8242;
    wire [30:0] _8236;
    wire [31:0] _8237;
    wire [30:0] _8229;
    wire [31:0] _8230;
    wire [31:0] _8232;
    wire [30:0] _8226;
    wire [31:0] _8227;
    wire [30:0] _8219;
    wire [31:0] _8220;
    wire [31:0] _8222;
    wire [30:0] _8216;
    wire [31:0] _8217;
    wire [30:0] _8209;
    wire [31:0] _8210;
    wire [31:0] _8212;
    wire [30:0] _8206;
    wire [31:0] _8207;
    wire [30:0] _8199;
    wire [31:0] _8200;
    wire [31:0] _8202;
    wire [30:0] _8196;
    wire [31:0] _8197;
    wire [7:0] _8190;
    wire [7:0] _8189;
    wire [7:0] _8188;
    wire [7:0] _8187;
    wire [7:0] _8186;
    wire [7:0] _8185;
    wire [7:0] _8184;
    wire [7:0] _8183;
    wire [7:0] _8182;
    wire [7:0] _8181;
    wire [7:0] _8180;
    wire [7:0] _8179;
    wire [7:0] _8178;
    wire [7:0] _8177;
    wire [7:0] _8176;
    wire [127:0] _382;
    wire [7:0] _8175;
    wire [3:0] _8172;
    wire [3:0] _8174;
    reg [7:0] _8191;
    wire [31:0] _8192;
    wire _8169;
    wire _8170;
    wire [31:0] _8274;
    wire [31:0] _8167;
    wire [31:0] _8275;
    wire [31:0] _383;
    reg [31:0] _8165;
    wire [31:0] _8193;
    wire _8194;
    wire [31:0] _8203;
    wire _8204;
    wire [31:0] _8213;
    wire _8214;
    wire [31:0] _8223;
    wire _8224;
    wire [31:0] _8233;
    wire _8234;
    wire [31:0] _8243;
    wire _8244;
    wire [31:0] _8253;
    wire _8254;
    wire [31:0] _8263;
    wire _8264;
    wire [31:0] _8273;
    wire [31:0] _8343;
    wire f_sw_match;
    wire _8346;
    wire _8348;
    wire _2233;
    wire _2232;
    wire f_store_we;
    wire _8336;
    wire _8337;
    wire _8339;
    wire _8341;
    wire [6:0] _1884;
    wire _8288;
    wire [6:0] _8282;
    wire [6:0] _8283;
    wire [6:0] _8284;
    wire [6:0] _384;
    reg [6:0] _8278;
    wire _8286;
    wire _8289;
    wire [6:0] _8291;
    wire [6:0] _8292;
    wire [6:0] _385;
    reg [6:0] _1886;
    wire [12:0] _1888;
    wire [12:0] _8295;
    wire [12:0] _8296;
    wire [12:0] _8294;
    wire [12:0] _8297;
    wire [12:0] _386;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8332;
    wire [3:0] _8279;
    wire _8281;
    wire _8300;
    wire _8301;
    wire _387;
    reg _4612;
    wire f_spec_we;
    wire [3:0] _8128;
    wire _8130;
    wire _8304;
    wire [3:0] _8136;
    wire _8138;
    wire _8306;
    wire [3:0] _8144;
    wire _8146;
    wire _8308;
    wire [3:0] _8152;
    wire _8154;
    wire _8310;
    wire _4454;
    wire _4451;
    wire _4452;
    wire _4449;
    wire _4450;
    wire _4453;
    wire _4455;
    wire _8311;
    wire _388;
    reg _8326;
    wire [3:0] _2803;
    wire _2805;
    wire _8314;
    wire _1859;
    wire _1860;
    wire _8315;
    wire _389;
    reg _2231;
    wire _8323;
    wire _8327;
    wire _8328;
    wire _8329;
    wire _8334;
    wire _8161;
    wire _8318;
    wire _8317;
    wire _8319;
    wire _8320;
    wire _390;
    reg _8159;
    wire _8160;
    wire _8162;
    wire _8322;
    wire _8335;
    wire _391;
    reg f_sweeping;
    wire _8349;
    wire _392;
    reg f_image_valid;
    wire _8352;
    wire [3:0] _4350;
    wire _8351;
    wire _8353;
    wire _4346;
    wire _4347;
    wire _4343;
    wire _4344;
    wire _4341;
    wire _1741;
    wire _1736;
    wire _1742;
    wire _4342;
    wire _4345;
    wire _4348;
    wire _8354;
    wire _393;
    reg _3342;
    wire _3346;
    wire _3358;
    wire _3362;
    wire [1:0] _8381;
    wire [1:0] _394;
    reg [1:0] _419;
    wire _421;
    wire _2946;
    wire _395;
    wire [7:0] _8448;
    wire [3:0] _8445;
    reg [7:0] _8462;
    wire _8444;
    wire [7:0] _8480;
    wire _8443;
    wire [7:0] _8501;
    wire _8441;
    wire [12:0] _8400;
    wire [15:0] _8402;
    wire [15:0] _8399;
    wire [2:0] _8394;
    wire _8396;
    wire _8393;
    wire _8397;
    wire [15:0] _8403;
    wire [7:0] _8389;
    wire [15:0] _8390;
    wire [7:0] _8386;
    wire [15:0] _8387;
    wire _8385;
    wire [15:0] _8388;
    wire _8383;
    wire [15:0] _8391;
    wire [15:0] _8404;
    wire [15:0] _8405;
    wire [15:0] _396;
    reg [15:0] _1840;
    wire _8440;
    wire _8442;
    wire [7:0] _8533;
    wire [2:0] _1743;
    reg [7:0] _8557;
    wire _398;
    reg _1755;
    reg _1758;
    wire [6:0] _8406;
    wire [6:0] _8407;
    wire [6:0] _399;
    reg [6:0] _1752;
    wire [7:0] _1759;
    wire _8413;
    wire [7:0] _8414;
    wire [7:0] _8415;
    wire [7:0] _8417;
    wire [7:0] _400;
    reg [7:0] _1739;
    wire _1740;
    wire [1:0] _8422;
    wire _8419;
    wire _8420;
    wire [1:0] _8423;
    wire _1729;
    wire _1730;
    wire [1:0] _8424;
    wire [1:0] _8426;
    wire [1:0] _401;
    reg [1:0] _1733;
    wire _1735;
    wire _8438;
    wire [7:0] _8558;
    wire [6:0] _8435;
    wire [7:0] _8437;
    wire [2:0] _8428;
    wire _1723;
    wire _1719;
    wire _1724;
    wire [2:0] _8429;
    wire [2:0] _8431;
    wire [2:0] _402;
    reg [2:0] _1727;
    wire _4595;
    wire [7:0] _8559;
    reg _1722;
    wire _404;
    reg _1715;
    reg _1718;
    wire _4588;
    wire _4589;
    wire _4590;
    wire [7:0] _8560;
    wire _8410;
    reg _8409;
    wire _8411;
    wire [7:0] _8564;
    wire [7:0] _405;
    reg [7:0] _8434;
    wire _8565;
    wire vdd;
    wire _407;
    wire _409;
    wire _411;
    reg _1709;
    reg _1711;
    wire _1712;
    wire _8566;
    assign _466 = 24'b000000000000000000000000;
    assign _469 = f_tr_first ? _466 : f_tr_gap;
    assign _470 = _464 ? _469 : _467;
    assign _1 = _470;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _467 <= _466;
        else
            _467 <= _1;
    end
    assign _1808 = { _467,
                     _437 };
    assign _1802 = _43[11:0];
    assign _1799 = _1792 < _1789;
    assign _1800 = _1774 & _1799;
    assign _1801 = _1800 ? _1789 : _1792;
    assign _1803 = _1801 < _1802;
    assign _1804 = _1803 ? _1802 : _1801;
    assign _1805 = _1785 ? _1801 : _1804;
    assign _1791 = 12'b000000000000;
    assign _1568 = 12'b111111111111;
    assign _1565 = _1563[11:0];
    assign _1562 = 13'b0000000000000;
    assign _1559 = 10'b0000000000;
    assign _1560 = { _1559,
                     _1556 };
    assign _1561 = _1552 - _1560;
    assign _1555 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1535 = f_adjage0;
        1:
            _1535 = f_adjage1;
        2:
            _1535 = f_adjage2;
        default:
            _1535 = f_adjage3;
        endcase
    end
    assign _2 = _1535;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1556 <= _1555;
        else
            _1556 <= _2;
    end
    assign _1557 = { _1559,
                     _1556 };
    assign _1542 = 13'b1111111111111;
    assign _1541 = _1539[12:0];
    assign _1536 = 16'b0001111111111111;
    assign _1540 = _1536 < _1539;
    assign _1543 = _1540 ? _1542 : _1541;
    assign _3 = _1543;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1552 <= _1562;
        else
            _1552 <= _3;
    end
    assign _1558 = _1552 < _1557;
    assign _1563 = _1558 ? _1562 : _1561;
    assign _1549 = 13'b0111111111111;
    assign _1564 = _1549 < _1563;
    assign _1567 = _1564 ? _1568 : _1565;
    assign _1547 = 1'b0;
    assign _1544 = 16'b1111111111111111;
    assign _1545 = _1539 == _1544;
    assign _4 = _1545;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1548 <= _1547;
        else
            _1548 <= _4;
    end
    assign _1569 = _1548 ? _1568 : _1567;
    assign _5 = _1569;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1792 <= _1791;
        else
            _1792 <= _5;
    end
    assign _1572 = _1539[11:0];
    always @* begin
        case (f_winner)
        0:
            _1538 = _513;
        1:
            _1538 = _1158;
        2:
            _1538 = _1324;
        default:
            _1538 = _1537;
        endcase
    end
    always @* begin
        case (_1538)
        0:
            _1539 = f_clk0;
        1:
            _1539 = _519;
        2:
            _1539 = _522;
        default:
            _1539 = _522;
        endcase
    end
    assign _1570 = 16'b0000111111111111;
    assign _1571 = _1570 < _1539;
    assign _1574 = _1571 ? _1568 : _1572;
    assign _6 = _1574;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1789 <= _1791;
        else
            _1789 <= _6;
    end
    assign _1793 = _1789 < _1792;
    assign _1794 = _1774 & _1793;
    assign _1795 = _1794 ? _1789 : _1792;
    assign _1786 = _43[23:12];
    assign _1796 = _1786 < _1795;
    assign _1797 = _1796 ? _1786 : _1795;
    assign _1784 = 8'b00000000;
    assign _1785 = _1769 == _1784;
    assign _1798 = _1785 ? _1795 : _1797;
    assign _1782 = 8'b11111111;
    assign _1781 = _1779[7:0];
    assign _1776 = 2'b10;
    assign _1775 = 2'b01;
    assign _1706 = _1702 == _1705;
    assign _1701 = _1697 & _1700;
    assign _1707 = _1701 & _1706;
    assign _7 = _1707;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1774 <= _1547;
        else
            _1774 <= _7;
    end
    assign _1777 = _1774 ? _1776 : _1775;
    assign _1771 = 7'b0000000;
    assign _1778 = { _1771,
                     _1777 };
    assign _1769 = _43[31:24];
    assign _1770 = { gnd,
                     _1769 };
    assign _1779 = _1770 + _1778;
    assign _1780 = _1779[8:8];
    assign _1783 = _1780 ? _1782 : _1781;
    assign _1806 = { _1783,
                     _1798,
                     _1805 };
    assign _1748 = 32'b00000000000000000000000000000000;
    assign _1760 = _1749[31:8];
    assign _1761 = { _1759,
                     _1760 };
    assign _1762 = _1746 ? _1761 : _1749;
    assign _8 = _1762;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1749 <= _1748;
        else
            _1749 <= _8;
    end
    assign _1807 = _1768 ? _1806 : _1749;
    assign _1809 = f_tw_v ? _1808 : _1807;
    assign _1825 = _1768 | f_host_cov_we;
    assign _1826 = _1825 | f_tw_v;
    assign _1830 = ~ f_tw_v;
    assign _1823 = ~ f_sweeping;
    assign _1818 = ~ f_tw_v;
    assign _1816 = ~ _1700;
    assign _1814 = ~ _1768;
    assign _1813 = _1812 & _421;
    assign _1815 = _1813 & _1814;
    assign _1817 = _1815 & _1816;
    assign _1819 = _1817 & _1818;
    assign f_host_cov_we = _1819 & _1823;
    assign _1828 = ~ f_host_cov_we;
    assign _1827 = ~ _1768;
    assign _1829 = _1827 & _1828;
    assign _1831 = _1829 & _1830;
    assign _12 = _1834;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1856 <= _1784;
        else
            _1856 <= _12;
    end
    assign _13 = _1705;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1852 <= _1784;
        else
            _1852 <= _13;
    end
    assign _1844 = _1840[9:2];
    assign _1845 = _1843 ? _1844 : _1837;
    assign _1846 = _1746 ? _1845 : _1837;
    assign _14 = _1846;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1837 <= _1784;
        else
            _1837 <= _14;
    end
    assign _1847 = _1840[9:2];
    assign _1848 = _1812 ? _1837 : _1847;
    assign _1849 = _1700 ? _1705 : _1848;
    assign _1853 = _1768 ? _1852 : _1849;
    assign _1857 = f_tw_v ? _1856 : _1853;
    assign _1862 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1864 = _1863[127:8];
    assign _1865 = { _1759,
                     _1864 };
    assign _1866 = _1860 ? _1865 : _1863;
    assign _16 = _1866;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1863 <= _1862;
        else
            _1863 <= _16;
    end
    assign _2714 = _382[7:0];
    assign _2712 = 4'b0000;
    assign _2711 = _2634[3:0];
    assign _2713 = _2711 == _2712;
    assign _2715 = _2713 ? _2639 : _2714;
    assign _2709 = _382[15:8];
    assign _2707 = 4'b0001;
    assign _2706 = _2634[3:0];
    assign _2708 = _2706 == _2707;
    assign _2710 = _2708 ? _2639 : _2709;
    assign _2704 = _382[23:16];
    assign _2702 = 4'b0010;
    assign _2701 = _2634[3:0];
    assign _2703 = _2701 == _2702;
    assign _2705 = _2703 ? _2639 : _2704;
    assign _2699 = _382[31:24];
    assign _2697 = 4'b0011;
    assign _2696 = _2634[3:0];
    assign _2698 = _2696 == _2697;
    assign _2700 = _2698 ? _2639 : _2699;
    assign _2694 = _382[39:32];
    assign _2692 = 4'b0100;
    assign _2691 = _2634[3:0];
    assign _2693 = _2691 == _2692;
    assign _2695 = _2693 ? _2639 : _2694;
    assign _2689 = _382[47:40];
    assign _2687 = 4'b0101;
    assign _2686 = _2634[3:0];
    assign _2688 = _2686 == _2687;
    assign _2690 = _2688 ? _2639 : _2689;
    assign _2684 = _382[55:48];
    assign _2682 = 4'b0110;
    assign _2681 = _2634[3:0];
    assign _2683 = _2681 == _2682;
    assign _2685 = _2683 ? _2639 : _2684;
    assign _2679 = _382[63:56];
    assign _2677 = 4'b0111;
    assign _2676 = _2634[3:0];
    assign _2678 = _2676 == _2677;
    assign _2680 = _2678 ? _2639 : _2679;
    assign _2674 = _382[71:64];
    assign _2672 = 4'b1000;
    assign _2671 = _2634[3:0];
    assign _2673 = _2671 == _2672;
    assign _2675 = _2673 ? _2639 : _2674;
    assign _2669 = _382[79:72];
    assign _2667 = 4'b1001;
    assign _2666 = _2634[3:0];
    assign _2668 = _2666 == _2667;
    assign _2670 = _2668 ? _2639 : _2669;
    assign _2664 = _382[87:80];
    assign _2662 = 4'b1010;
    assign _2661 = _2634[3:0];
    assign _2663 = _2661 == _2662;
    assign _2665 = _2663 ? _2639 : _2664;
    assign _2659 = _382[95:88];
    assign _2657 = 4'b1011;
    assign _2656 = _2634[3:0];
    assign _2658 = _2656 == _2657;
    assign _2660 = _2658 ? _2639 : _2659;
    assign _2654 = _382[103:96];
    assign _2652 = 4'b1100;
    assign _2651 = _2634[3:0];
    assign _2653 = _2651 == _2652;
    assign _2655 = _2653 ? _2639 : _2654;
    assign _2649 = _382[111:104];
    assign _2647 = 4'b1101;
    assign _2646 = _2634[3:0];
    assign _2648 = _2646 == _2647;
    assign _2650 = _2648 ? _2639 : _2649;
    assign _2644 = _382[119:112];
    assign _2642 = 4'b1110;
    assign _2641 = _2634[3:0];
    assign _2643 = _2641 == _2642;
    assign _2645 = _2643 ? _2639 : _2644;
    assign _1873 = _1869 ? _1759 : _1872;
    assign _17 = _1873;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1872 <= _1784;
        else
            _1872 <= _17;
    end
    assign _1900 = _1896 ? _1872 : _1899;
    assign _18 = _1900;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1899 <= _1784;
        else
            _1899 <= _18;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2276 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _20 = _2276;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pkt_wd1 <= _1784;
        else
            f_pkt_wd1 <= _20;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2624 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2624;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pkt_wd0 <= _1784;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_2240)
        0:
            _2639 = f_pkt_wd0;
        1:
            _2639 = f_pkt_wd1;
        2:
            _2639 = _1899;
        default:
            _2639 = _1899;
        endcase
    end
    assign _2638 = _382[127:120];
    assign _2636 = 4'b1111;
    assign _2635 = _2634[3:0];
    assign _2637 = _2635 == _2636;
    assign _2640 = _2637 ? _2639 : _2638;
    assign _2716 = { _2640,
                     _2645,
                     _2650,
                     _2655,
                     _2660,
                     _2665,
                     _2670,
                     _2675,
                     _2680,
                     _2685,
                     _2690,
                     _2695,
                     _2700,
                     _2705,
                     _2710,
                     _2715 };
    assign _2717 = f_store_we ? _1863 : _2716;
    assign _2718 = f_store_we | f_rmw_go;
    assign _2772 = f_pkt_g0 | f_pkt_g1;
    assign _2783 = _2772 | f_pkt_gh;
    assign _2719 = f_fetch_rd | f_sweeping;
    assign _2784 = _2719 | _2783;
    assign _2799 = _2784 | _2798;
    assign _2827 = f_pf_n[1:0];
    assign _2826 = f_beat_r[1:0];
    assign _2828 = _593 ? _2827 : _2826;
    assign f_beat = { gnd,
                      _2828 };
    assign _2830 = f_beat[1:0];
    assign _2831 = { _591,
                     _2830 };
    assign _2824 = f_sw_cnt[11:4];
    assign _2806 = _1840[11:4];
    assign _2807 = _2805 ? _2806 : _2802;
    assign _2808 = _1860 ? _2807 : _2802;
    assign _26 = _2808;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2802 <= _1784;
        else
            _2802 <= _26;
    end
    assign _2817 = f_pf_n[1:0];
    assign _2818 = { f_pf_loc,
                     _2817 };
    assign _2816 = _2815[11:4];
    assign _2819 = _2798 ? _2818 : _2816;
    assign _2820 = f_store_we ? _2802 : _2819;
    assign _2825 = f_sweeping ? _2824 : _2820;
    assign _2832 = f_fetch_rd ? _2831 : _2825;
    assign _2929 = _2838 & _2928;
    assign _2930 = ~ _2929;
    assign _2931 = f_poe & _2930;
    assign _2932 = ~ _2838;
    assign _2933 = _2928 & _2932;
    assign _2984 = { _2977,
                     _2980,
                     _2983 };
    assign _2950 = { _2943,
                     _2945,
                     _2946,
                     _2949 };
    assign _2936 = _591[5:4];
    assign _2940 = { _2936,
                     _2939 };
    assign _2935 = _591[3:0];
    assign _2934 = _1693[5:4];
    always @* begin
        case (_2934)
        0:
            _2985 = _2935;
        1:
            _2985 = _2940;
        2:
            _2985 = _2950;
        default:
            _2985 = _2984;
        endcase
    end
    assign _8562 = ~ _131;
    assign _8561 = ~ _132;
    assign _8563 = { _395,
                     _142,
                     _140,
                     _133,
                     _8561,
                     _8562,
                     _130,
                     _129 };
    assign _3046 = _3022 ? _3045 : _3025;
    assign _34 = _3046;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3025 <= _1784;
        else
            _3025 <= _34;
    end
    assign _35 = _3025;
    assign _8556 = _6556 ? _1784 : _35;
    assign _3261 = 5'b11111;
    assign _3262 = _36 == _3261;
    assign _3263 = _3050 & _3262;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3264 <= _1784;
        else
            if (_3263)
                _3264 <= _279;
    end
    assign _3255 = 5'b11110;
    assign _3256 = _36 == _3255;
    assign _3257 = _3050 & _3256;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3258 <= _1784;
        else
            if (_3257)
                _3258 <= _279;
    end
    assign _3249 = 5'b11101;
    assign _3250 = _36 == _3249;
    assign _3251 = _3050 & _3250;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3252 <= _1784;
        else
            if (_3251)
                _3252 <= _279;
    end
    assign _3243 = 5'b11100;
    assign _3244 = _36 == _3243;
    assign _3245 = _3050 & _3244;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3246 <= _1784;
        else
            if (_3245)
                _3246 <= _279;
    end
    assign _3237 = 5'b11011;
    assign _3238 = _36 == _3237;
    assign _3239 = _3050 & _3238;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3240 <= _1784;
        else
            if (_3239)
                _3240 <= _279;
    end
    assign _3231 = 5'b11010;
    assign _3232 = _36 == _3231;
    assign _3233 = _3050 & _3232;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3234 <= _1784;
        else
            if (_3233)
                _3234 <= _279;
    end
    assign _3225 = 5'b11001;
    assign _3226 = _36 == _3225;
    assign _3227 = _3050 & _3226;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3228 <= _1784;
        else
            if (_3227)
                _3228 <= _279;
    end
    assign _3219 = 5'b11000;
    assign _3220 = _36 == _3219;
    assign _3221 = _3050 & _3220;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3222 <= _1784;
        else
            if (_3221)
                _3222 <= _279;
    end
    assign _3213 = 5'b10111;
    assign _3214 = _36 == _3213;
    assign _3215 = _3050 & _3214;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3216 <= _1784;
        else
            if (_3215)
                _3216 <= _279;
    end
    assign _3207 = 5'b10110;
    assign _3208 = _36 == _3207;
    assign _3209 = _3050 & _3208;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3210 <= _1784;
        else
            if (_3209)
                _3210 <= _279;
    end
    assign _3201 = 5'b10101;
    assign _3202 = _36 == _3201;
    assign _3203 = _3050 & _3202;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3204 <= _1784;
        else
            if (_3203)
                _3204 <= _279;
    end
    assign _3195 = 5'b10100;
    assign _3196 = _36 == _3195;
    assign _3197 = _3050 & _3196;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3198 <= _1784;
        else
            if (_3197)
                _3198 <= _279;
    end
    assign _3189 = 5'b10011;
    assign _3190 = _36 == _3189;
    assign _3191 = _3050 & _3190;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3192 <= _1784;
        else
            if (_3191)
                _3192 <= _279;
    end
    assign _3183 = 5'b10010;
    assign _3184 = _36 == _3183;
    assign _3185 = _3050 & _3184;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3186 <= _1784;
        else
            if (_3185)
                _3186 <= _279;
    end
    assign _3177 = 5'b10001;
    assign _3178 = _36 == _3177;
    assign _3179 = _3050 & _3178;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3180 <= _1784;
        else
            if (_3179)
                _3180 <= _279;
    end
    assign _3171 = 5'b10000;
    assign _3172 = _36 == _3171;
    assign _3173 = _3050 & _3172;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3174 <= _1784;
        else
            if (_3173)
                _3174 <= _279;
    end
    assign _3165 = 5'b01111;
    assign _3166 = _36 == _3165;
    assign _3167 = _3050 & _3166;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3168 <= _1784;
        else
            if (_3167)
                _3168 <= _279;
    end
    assign _3159 = 5'b01110;
    assign _3160 = _36 == _3159;
    assign _3161 = _3050 & _3160;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3162 <= _1784;
        else
            if (_3161)
                _3162 <= _279;
    end
    assign _3153 = 5'b01101;
    assign _3154 = _36 == _3153;
    assign _3155 = _3050 & _3154;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3156 <= _1784;
        else
            if (_3155)
                _3156 <= _279;
    end
    assign _3147 = 5'b01100;
    assign _3148 = _36 == _3147;
    assign _3149 = _3050 & _3148;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3150 <= _1784;
        else
            if (_3149)
                _3150 <= _279;
    end
    assign _3141 = 5'b01011;
    assign _3142 = _36 == _3141;
    assign _3143 = _3050 & _3142;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3144 <= _1784;
        else
            if (_3143)
                _3144 <= _279;
    end
    assign _3135 = 5'b01010;
    assign _3136 = _36 == _3135;
    assign _3137 = _3050 & _3136;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3138 <= _1784;
        else
            if (_3137)
                _3138 <= _279;
    end
    assign _3129 = 5'b01001;
    assign _3130 = _36 == _3129;
    assign _3131 = _3050 & _3130;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3132 <= _1784;
        else
            if (_3131)
                _3132 <= _279;
    end
    assign _3123 = 5'b01000;
    assign _3124 = _36 == _3123;
    assign _3125 = _3050 & _3124;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3126 <= _1784;
        else
            if (_3125)
                _3126 <= _279;
    end
    assign _3117 = 5'b00111;
    assign _3118 = _36 == _3117;
    assign _3119 = _3050 & _3118;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3120 <= _1784;
        else
            if (_3119)
                _3120 <= _279;
    end
    assign _3111 = 5'b00110;
    assign _3112 = _36 == _3111;
    assign _3113 = _3050 & _3112;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3114 <= _1784;
        else
            if (_3113)
                _3114 <= _279;
    end
    assign _3105 = 5'b00101;
    assign _3106 = _36 == _3105;
    assign _3107 = _3050 & _3106;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3108 <= _1784;
        else
            if (_3107)
                _3108 <= _279;
    end
    assign _3099 = 5'b00100;
    assign _3100 = _36 == _3099;
    assign _3101 = _3050 & _3100;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3102 <= _1784;
        else
            if (_3101)
                _3102 <= _279;
    end
    assign _3093 = 5'b00011;
    assign _3094 = _36 == _3093;
    assign _3095 = _3050 & _3094;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3096 <= _1784;
        else
            if (_3095)
                _3096 <= _279;
    end
    assign _3087 = 5'b00010;
    assign _3088 = _36 == _3087;
    assign _3089 = _3050 & _3088;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3090 <= _1784;
        else
            if (_3089)
                _3090 <= _279;
    end
    assign _3081 = 5'b00001;
    assign _3082 = _36 == _3081;
    assign _3083 = _3050 & _3082;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3084 <= _1784;
        else
            if (_3083)
                _3084 <= _279;
    end
    assign _3075 = 5'b00000;
    assign _3057 = f_rx_rc[4:0];
    assign _3058 = _3056 + _3057;
    assign _3052 = _36 + _3081;
    assign _3053 = _3050 ? _3052 : _36;
    assign _3059 = _276 ? _3058 : _3053;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3062 <= _3075;
        else
            _3062 <= _3059;
    end
    assign _36 = _3062;
    assign _3076 = _36 == _3075;
    assign _3077 = _3050 & _3076;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3078 <= _1784;
        else
            if (_3077)
                _3078 <= _279;
    end
    assign _3071 = _3056 + _3081;
    assign _3072 = _3069 ? _3071 : _3056;
    assign _37 = _3072;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3056 <= _3075;
        else
            _3056 <= _37;
    end
    always @* begin
        case (_3056)
        0:
            _3265 = _3078;
        1:
            _3265 = _3084;
        2:
            _3265 = _3090;
        3:
            _3265 = _3096;
        4:
            _3265 = _3102;
        5:
            _3265 = _3108;
        6:
            _3265 = _3114;
        7:
            _3265 = _3120;
        8:
            _3265 = _3126;
        9:
            _3265 = _3132;
        10:
            _3265 = _3138;
        11:
            _3265 = _3144;
        12:
            _3265 = _3150;
        13:
            _3265 = _3156;
        14:
            _3265 = _3162;
        15:
            _3265 = _3168;
        16:
            _3265 = _3174;
        17:
            _3265 = _3180;
        18:
            _3265 = _3186;
        19:
            _3265 = _3192;
        20:
            _3265 = _3198;
        21:
            _3265 = _3204;
        22:
            _3265 = _3210;
        23:
            _3265 = _3216;
        24:
            _3265 = _3222;
        25:
            _3265 = _3228;
        26:
            _3265 = _3234;
        27:
            _3265 = _3240;
        28:
            _3265 = _3246;
        29:
            _3265 = _3252;
        30:
            _3265 = _3258;
        default:
            _3265 = _3264;
        endcase
    end
    assign _38 = _3265;
    assign _8553 = _132 ? _1784 : _38;
    assign _8547 = _41[47:40];
    assign _8546 = _41[39:32];
    assign _8545 = _41[31:24];
    assign _8544 = _41[23:16];
    assign _8543 = _41[15:8];
    assign _3331 = 3'b111;
    assign _3332 = _3272 == _3331;
    assign _3333 = _3269 & _3332;
    assign _3330 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3334 <= _3330;
        else
            if (_3333)
                _3334 <= _70;
    end
    assign _3325 = 3'b110;
    assign _3326 = _3272 == _3325;
    assign _3327 = _3269 & _3326;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3328 <= _3330;
        else
            if (_3327)
                _3328 <= _70;
    end
    assign _3319 = 3'b101;
    assign _3320 = _3272 == _3319;
    assign _3321 = _3269 & _3320;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3322 <= _3330;
        else
            if (_3321)
                _3322 <= _70;
    end
    assign _3313 = 3'b100;
    assign _3314 = _3272 == _3313;
    assign _3315 = _3269 & _3314;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3316 <= _3330;
        else
            if (_3315)
                _3316 <= _70;
    end
    assign _3307 = 3'b011;
    assign _3308 = _3272 == _3307;
    assign _3309 = _3269 & _3308;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3310 <= _3330;
        else
            if (_3309)
                _3310 <= _70;
    end
    assign _3301 = 3'b010;
    assign _3302 = _3272 == _3301;
    assign _3303 = _3269 & _3302;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3304 <= _3330;
        else
            if (_3303)
                _3304 <= _70;
    end
    assign _3295 = 3'b001;
    assign _3296 = _3272 == _3295;
    assign _3297 = _3269 & _3296;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3298 <= _3330;
        else
            if (_3297)
                _3298 <= _70;
    end
    assign _3274 = _3272 + _3295;
    assign _3275 = _3269 ? _3274 : _3272;
    assign _39 = _3275;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3272 <= _1555;
        else
            _3272 <= _39;
    end
    assign _3290 = _3272 == _1555;
    assign _3291 = _3269 & _3290;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3292 <= _3330;
        else
            if (_3291)
                _3292 <= _70;
    end
    assign _3285 = _3283 + _3295;
    assign _3286 = _3280 ? _3285 : _3283;
    assign _40 = _3286;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3283 <= _1555;
        else
            _3283 <= _40;
    end
    always @* begin
        case (_3283)
        0:
            _3335 = _3292;
        1:
            _3335 = _3298;
        2:
            _3335 = _3304;
        3:
            _3335 = _3310;
        4:
            _3335 = _3316;
        5:
            _3335 = _3322;
        6:
            _3335 = _3328;
        default:
            _3335 = _3334;
        endcase
    end
    assign _41 = _3335;
    assign _8542 = _41[7:0];
    assign _8541 = _1840[2:0];
    always @* begin
        case (_8541)
        0:
            _8548 = _8542;
        1:
            _8548 = _8543;
        2:
            _8548 = _8544;
        3:
            _8548 = _8545;
        4:
            _8548 = _8546;
        default:
            _8548 = _8547;
        endcase
    end
    assign _8550 = _131 ? _1784 : _8548;
    assign _8539 = _44[31:24];
    assign _8538 = _44[23:16];
    assign _8537 = _44[15:8];
    assign _43 = ram_cov_rdata;
    assign _3336 = ~ f_sweeping;
    assign _3337 = _421 & _3336;
    assign _3339 = _3337 ? _43 : _1748;
    assign _44 = _3339;
    assign _8536 = _44[7:0];
    assign _8535 = _1840[1:0];
    always @* begin
        case (_8535)
        0:
            _8540 = _8536;
        1:
            _8540 = _8537;
        2:
            _8540 = _8538;
        default:
            _8540 = _8539;
        endcase
    end
    assign _8528 = 6'b000000;
    assign _3366 = 1'b1;
    assign _3367 = _457 ? _3366 : _3365;
    assign _3368 = _464 ? _3367 : _3365;
    assign _3370 = _3362 ? _1547 : _3368;
    assign _45 = _3370;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3365 <= _1547;
        else
            _3365 <= _45;
    end
    assign _46 = _3365;
    assign _47 = _457;
    assign _8529 = { _47,
                     _46,
                     _8528 };
    assign _3536 = f_poe == _1784;
    assign _3537 = ~ _3536;
    assign _3534 = _1055 == _1775;
    assign _3538 = _3534 & _3537;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3528 <= _1784;
        else
            _3528 <= _2838;
    end
    assign _3519 = _2838 & _50;
    assign _3520 = ~ _3519;
    assign _3400 = _607[23:16];
    assign _3399 = _567[23:16];
    assign _3401 = _593 ? _3400 : _3399;
    assign _3397 = _1126[86:79];
    assign _3396 = _1120[86:79];
    assign _3395 = _1114[86:79];
    assign _3394 = _486[86:79];
    always @* begin
        case (f_winner)
        0:
            _3398 = _3394;
        1:
            _3398 = _3395;
        2:
            _3398 = _3396;
        default:
            _3398 = _3397;
        endcase
    end
    assign _3402 = f_entry_now ? _3401 : _3398;
    assign _3403 = _3402 & f_a_mask;
    assign _3392 = ~ f_a_mask;
    assign _3393 = f_poe & _3392;
    assign _3404 = _3393 | _3403;
    assign _3454 = _3404 | _3453;
    assign _3455 = _3382 ? _3454 : f_poe;
    assign _3457 = _3373 ? _1784 : _3455;
    assign _3459 = _3362 ? _1784 : _3457;
    assign _48 = _3459;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_poe <= _1784;
        else
            f_poe <= _48;
    end
    assign _3521 = f_poe & _3520;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3524 <= _1784;
        else
            _3524 <= _3521;
    end
    assign _3514 = ~ _2838;
    assign _2926 = f_lane1_out & _2920;
    assign _2925 = ~ f_lane1_out;
    assign _2923 = ~ f_lane0_out;
    assign _2924 = _2923 & _2920;
    assign _2922 = f_lane0_out & _2920;
    assign _2921 = ~ f_lane0_out;
    assign _2920 = f_pout[0:0];
    assign _2919 = _2848[2:0];
    always @* begin
        case (_2919)
        0:
            _2927 = _2920;
        1:
            _2927 = f_lane0_out;
        2:
            _2927 = _2921;
        3:
            _2927 = _2922;
        4:
            _2927 = _2924;
        5:
            _2927 = f_lane1_out;
        6:
            _2927 = _2925;
        default:
            _2927 = _2926;
        endcase
    end
    assign _2917 = f_lane1_out & _2911;
    assign _2916 = ~ f_lane1_out;
    assign _2914 = ~ f_lane0_out;
    assign _2915 = _2914 & _2911;
    assign _2913 = f_lane0_out & _2911;
    assign _2912 = ~ f_lane0_out;
    assign _2911 = f_pout[1:1];
    assign _2910 = _2848[5:3];
    always @* begin
        case (_2910)
        0:
            _2918 = _2911;
        1:
            _2918 = f_lane0_out;
        2:
            _2918 = _2912;
        3:
            _2918 = _2913;
        4:
            _2918 = _2915;
        5:
            _2918 = f_lane1_out;
        6:
            _2918 = _2916;
        default:
            _2918 = _2917;
        endcase
    end
    assign _2908 = f_lane1_out & _2902;
    assign _2907 = ~ f_lane1_out;
    assign _2905 = ~ f_lane0_out;
    assign _2906 = _2905 & _2902;
    assign _2904 = f_lane0_out & _2902;
    assign _2903 = ~ f_lane0_out;
    assign _2902 = f_pout[2:2];
    assign _2901 = _2848[8:6];
    always @* begin
        case (_2901)
        0:
            _2909 = _2902;
        1:
            _2909 = f_lane0_out;
        2:
            _2909 = _2903;
        3:
            _2909 = _2904;
        4:
            _2909 = _2906;
        5:
            _2909 = f_lane1_out;
        6:
            _2909 = _2907;
        default:
            _2909 = _2908;
        endcase
    end
    assign _2899 = f_lane1_out & _2893;
    assign _2898 = ~ f_lane1_out;
    assign _2896 = ~ f_lane0_out;
    assign _2897 = _2896 & _2893;
    assign _2895 = f_lane0_out & _2893;
    assign _2894 = ~ f_lane0_out;
    assign _2893 = f_pout[3:3];
    assign _2892 = _2848[11:9];
    always @* begin
        case (_2892)
        0:
            _2900 = _2893;
        1:
            _2900 = f_lane0_out;
        2:
            _2900 = _2894;
        3:
            _2900 = _2895;
        4:
            _2900 = _2897;
        5:
            _2900 = f_lane1_out;
        6:
            _2900 = _2898;
        default:
            _2900 = _2899;
        endcase
    end
    assign _2890 = f_lane1_out & _2884;
    assign _2889 = ~ f_lane1_out;
    assign _2887 = ~ f_lane0_out;
    assign _2888 = _2887 & _2884;
    assign _2886 = f_lane0_out & _2884;
    assign _2885 = ~ f_lane0_out;
    assign _2884 = f_pout[4:4];
    assign _2883 = _2848[14:12];
    always @* begin
        case (_2883)
        0:
            _2891 = _2884;
        1:
            _2891 = f_lane0_out;
        2:
            _2891 = _2885;
        3:
            _2891 = _2886;
        4:
            _2891 = _2888;
        5:
            _2891 = f_lane1_out;
        6:
            _2891 = _2889;
        default:
            _2891 = _2890;
        endcase
    end
    assign _2881 = f_lane1_out & _2875;
    assign _2880 = ~ f_lane1_out;
    assign _2878 = ~ f_lane0_out;
    assign _2879 = _2878 & _2875;
    assign _2877 = f_lane0_out & _2875;
    assign _2876 = ~ f_lane0_out;
    assign _2875 = f_pout[5:5];
    assign _2874 = _2848[17:15];
    always @* begin
        case (_2874)
        0:
            _2882 = _2875;
        1:
            _2882 = f_lane0_out;
        2:
            _2882 = _2876;
        3:
            _2882 = _2877;
        4:
            _2882 = _2879;
        5:
            _2882 = f_lane1_out;
        6:
            _2882 = _2880;
        default:
            _2882 = _2881;
        endcase
    end
    assign _2872 = f_lane1_out & _2866;
    assign _2871 = ~ f_lane1_out;
    assign _2869 = ~ f_lane0_out;
    assign _2870 = _2869 & _2866;
    assign _2868 = f_lane0_out & _2866;
    assign _2867 = ~ f_lane0_out;
    assign _2866 = f_pout[6:6];
    assign _2865 = _2848[20:18];
    always @* begin
        case (_2865)
        0:
            _2873 = _2866;
        1:
            _2873 = f_lane0_out;
        2:
            _2873 = _2867;
        3:
            _2873 = _2868;
        4:
            _2873 = _2870;
        5:
            _2873 = f_lane1_out;
        6:
            _2873 = _2871;
        default:
            _2873 = _2872;
        endcase
    end
    assign _2863 = f_lane1_out & _2853;
    assign _2862 = ~ f_lane1_out;
    assign _2858 = ~ f_lane0_out;
    assign _2859 = _2858 & _2853;
    assign _2857 = f_lane0_out & _2853;
    assign _2856 = ~ f_lane0_out;
    assign _3486 = _3485[3:0];
    assign _3488 = { _3486,
                     _2712 };
    assign _3483 = 2'b00;
    assign _3482 = _3481[5:0];
    assign _3484 = { _3482,
                     _3483 };
    assign _3478 = f_tx_sr[6:0];
    assign _3480 = { _3478,
                     _1547 };
    assign _3477 = f_w_tx_pin[0:0];
    assign _3481 = _3477 ? _3480 : f_tx_sr;
    assign _3476 = f_w_tx_pin[1:1];
    assign _3485 = _3476 ? _3484 : _3481;
    assign _3475 = f_w_tx_pin[2:2];
    assign _3489 = _3475 ? _3488 : _3485;
    assign _3490 = _3489 & _3453;
    assign _3449 = _3448[3:0];
    assign _3451 = { _3449,
                     _2712 };
    assign _3445 = _3444[5:0];
    assign _3447 = { _3445,
                     _3483 };
    assign _3441 = _3440[6:0];
    assign _3443 = { _3441,
                     _1547 };
    assign _3438 = 8'b00001111;
    assign _3437 = 8'b00000011;
    assign _3436 = 8'b00000001;
    always @* begin
        case (_3435)
        0:
            _3440 = _3436;
        1:
            _3440 = _3437;
        2:
            _3440 = _3438;
        default:
            _3440 = _1782;
        endcase
    end
    assign _3420 = f_w_tx_pin[0:0];
    assign _3444 = _3420 ? _3443 : _3440;
    assign _3419 = f_w_tx_pin[1:1];
    assign _3448 = _3419 ? _3447 : _3444;
    assign _3418 = f_w_tx_pin[2:2];
    assign _3452 = _3418 ? _3451 : _3448;
    assign _3405 = ~ f_entry_now;
    assign f_a_tx_en = _3405 & _3410;
    assign _3453 = f_a_tx_en ? _3452 : _1784;
    assign _3473 = ~ _3453;
    assign _3468 = _607[15:8];
    assign _3467 = _567[15:8];
    assign _3469 = _593 ? _3468 : _3467;
    assign _3465 = _1126[78:71];
    assign _3464 = _1120[78:71];
    assign _3463 = _1114[78:71];
    assign _3462 = _486[78:71];
    always @* begin
        case (f_winner)
        0:
            _3466 = _3462;
        1:
            _3466 = _3463;
        2:
            _3466 = _3464;
        default:
            _3466 = _3465;
        endcase
    end
    assign _3470 = f_entry_now ? _3469 : _3466;
    assign _3471 = _3470 & f_a_mask;
    assign _3389 = _607[7:0];
    assign _3388 = _567[7:0];
    assign _3390 = _593 ? _3389 : _3388;
    assign _3386 = _1126[70:63];
    assign _3385 = _1120[70:63];
    assign _3384 = _1114[70:63];
    assign _3383 = _486[70:63];
    always @* begin
        case (f_winner)
        0:
            _3387 = _3383;
        1:
            _3387 = _3384;
        2:
            _3387 = _3385;
        default:
            _3387 = _3386;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3390 : _3387;
    assign _3460 = ~ f_a_mask;
    assign _3461 = f_pout & _3460;
    assign _3472 = _3461 | _3471;
    assign _3474 = _3472 & _3473;
    assign _3491 = _3474 | _3490;
    assign _3380 = _1055 == _3483;
    assign f_drive = _3380 | _1057;
    assign _3382 = f_act_en & f_drive;
    assign _3492 = _3382 ? _3491 : f_pout;
    assign _3494 = _3362 ? _1784 : _3492;
    assign _49 = _3494;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pout <= _1784;
        else
            f_pout <= _49;
    end
    assign _2853 = f_pout[7:7];
    assign _2848 = { _2841,
                     _2844,
                     _2847 };
    assign _2849 = _2848[23:21];
    always @* begin
        case (_2849)
        0:
            _2864 = _2853;
        1:
            _2864 = f_lane0_out;
        2:
            _2864 = _2856;
        3:
            _2864 = _2857;
        4:
            _2864 = _2859;
        5:
            _2864 = f_lane1_out;
        6:
            _2864 = _2862;
        default:
            _2864 = _2863;
        endcase
    end
    assign _2928 = { _2864,
                     _2873,
                     _2882,
                     _2891,
                     _2900,
                     _2909,
                     _2918,
                     _2927 };
    assign _50 = _2928;
    assign _3515 = _50 & _3514;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3518 <= _1784;
        else
            _3518 <= _3515;
    end
    assign _3525 = _3518 & _3524;
    assign _3529 = _3525 & _3528;
    assign _3531 = _3529 == _1784;
    assign _3532 = ~ _3531;
    assign _3511 = _3313 < f_beat_r;
    assign _3512 = f_in_fetch & _3511;
    assign _3508 = 2'b11;
    assign _3509 = _419 == _3508;
    assign _3513 = _3509 | _3512;
    assign _3505 = f_rx_used < f_rx_rc;
    assign _3503 = 6'b100000;
    assign _3504 = _3503 < f_rx_used;
    assign _3506 = _3504 | _3505;
    assign _3502 = _3503 < _318;
    assign _3507 = _3502 | _3506;
    assign f_trip_now = { _3507,
                          _3513,
                          _3532,
                          _3538 };
    assign _3540 = _3500 | f_trip_now;
    assign _3542 = _3497 ? _2712 : _3540;
    assign _51 = _3542;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3500 <= _2712;
        else
            _3500 <= _51;
    end
    assign _52 = _3500;
    assign _8527 = { _2712,
                     _52 };
    assign _8525 = _72[31:24];
    assign _8524 = _72[23:16];
    assign _8523 = _72[15:8];
    assign _4190 = 32'b00000000010000000000000000000111;
    assign _4188 = _4184[31:31];
    assign _4191 = _4188 ? _4190 : _1748;
    assign _4180 = _4176[31:31];
    assign _4183 = _4180 ? _4190 : _1748;
    assign _4172 = _4168[31:31];
    assign _4175 = _4172 ? _4190 : _1748;
    assign _4164 = _4160[31:31];
    assign _4167 = _4164 ? _4190 : _1748;
    assign _4156 = _4152[31:31];
    assign _4159 = _4156 ? _4190 : _1748;
    assign _4148 = _4144[31:31];
    assign _4151 = _4148 ? _4190 : _1748;
    assign _4140 = _4136[31:31];
    assign _4143 = _4140 ? _4190 : _1748;
    assign _4132 = _4128[31:31];
    assign _4135 = _4132 ? _4190 : _1748;
    assign _4124 = _4120[31:31];
    assign _4127 = _4124 ? _4190 : _1748;
    assign _4116 = _4112[31:31];
    assign _4119 = _4116 ? _4190 : _1748;
    assign _4108 = _4104[31:31];
    assign _4111 = _4108 ? _4190 : _1748;
    assign _4100 = _4096[31:31];
    assign _4103 = _4100 ? _4190 : _1748;
    assign _4092 = _4088[31:31];
    assign _4095 = _4092 ? _4190 : _1748;
    assign _4084 = _4080[31:31];
    assign _4087 = _4084 ? _4190 : _1748;
    assign _4076 = _4072[31:31];
    assign _4079 = _4076 ? _4190 : _1748;
    assign _4068 = _4064[31:31];
    assign _4071 = _4068 ? _4190 : _1748;
    assign _4060 = _4056[31:31];
    assign _4063 = _4060 ? _4190 : _1748;
    assign _4052 = _4048[31:31];
    assign _4055 = _4052 ? _4190 : _1748;
    assign _4044 = _4040[31:31];
    assign _4047 = _4044 ? _4190 : _1748;
    assign _4036 = _4032[31:31];
    assign _4039 = _4036 ? _4190 : _1748;
    assign _4028 = _70[7:0];
    assign _4011 = _3901 - _4006;
    assign _3550 = 29'b00000000000000000000000000000;
    assign _3552 = 29'b00000000000000000000000000001;
    assign _3553 = ts_hi_m1_n - _3552;
    assign _3546 = ts_reg[2:0];
    assign _3548 = _3546 == _3331;
    assign _3554 = _3548 ? _3553 : ts_hi_m1_n;
    assign _53 = _3554;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            ts_hi_m1_n <= _3550;
        else
            ts_hi_m1_n <= _53;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4008 = ts_reg[31:3];
    assign _3572 = _3559 + _3295;
    assign _3568 = _3559 == _3331;
    assign _3569 = ~ _3568;
    assign _3566 = _1103[0:0];
    assign _3570 = _3566 & _3569;
    assign _3573 = _3570 ? _3572 : _3559;
    assign _3563 = _1103[0:0];
    assign _3564 = ~ _3563;
    assign _3561 = f_changed[0:0];
    assign _3560 = f_chg_now[0:0];
    assign _3562 = _3560 & _3561;
    assign _3565 = _3562 & _3564;
    assign _3575 = _3565 ? _3295 : _3573;
    assign _3556 = _419 == _1775;
    assign _3576 = _3556 ? _3575 : _3559;
    assign _54 = _3576;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3559 <= _1555;
        else
            _3559 <= _54;
    end
    assign _3999 = _1103[0:0];
    assign _4001 = _3999 ? _3559 : _1555;
    assign _3593 = _3580 + _3295;
    assign _3589 = _3580 == _3331;
    assign _3590 = ~ _3589;
    assign _3587 = _1103[1:1];
    assign _3591 = _3587 & _3590;
    assign _3594 = _3591 ? _3593 : _3580;
    assign _3584 = _1103[1:1];
    assign _3585 = ~ _3584;
    assign _3582 = f_changed[1:1];
    assign _3581 = f_chg_now[1:1];
    assign _3583 = _3581 & _3582;
    assign _3586 = _3583 & _3585;
    assign _3596 = _3586 ? _3295 : _3594;
    assign _3577 = _419 == _1775;
    assign _3597 = _3577 ? _3596 : _3580;
    assign _55 = _3597;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3580 <= _1555;
        else
            _3580 <= _55;
    end
    assign _3996 = _1103[1:1];
    assign _3998 = _3996 ? _3580 : _1555;
    assign _4002 = _3958 ? _4001 : _3998;
    assign _3614 = _3601 + _3295;
    assign _3610 = _3601 == _3331;
    assign _3611 = ~ _3610;
    assign _3608 = _1103[2:2];
    assign _3612 = _3608 & _3611;
    assign _3615 = _3612 ? _3614 : _3601;
    assign _3605 = _1103[2:2];
    assign _3606 = ~ _3605;
    assign _3603 = f_changed[2:2];
    assign _3602 = f_chg_now[2:2];
    assign _3604 = _3602 & _3603;
    assign _3607 = _3604 & _3606;
    assign _3617 = _3607 ? _3295 : _3615;
    assign _3598 = _419 == _1775;
    assign _3618 = _3598 ? _3617 : _3601;
    assign _56 = _3618;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3601 <= _1555;
        else
            _3601 <= _56;
    end
    assign _3992 = _1103[2:2];
    assign _3994 = _3992 ? _3601 : _1555;
    assign _3635 = _3622 + _3295;
    assign _3631 = _3622 == _3331;
    assign _3632 = ~ _3631;
    assign _3629 = _1103[3:3];
    assign _3633 = _3629 & _3632;
    assign _3636 = _3633 ? _3635 : _3622;
    assign _3626 = _1103[3:3];
    assign _3627 = ~ _3626;
    assign _3624 = f_changed[3:3];
    assign _3623 = f_chg_now[3:3];
    assign _3625 = _3623 & _3624;
    assign _3628 = _3625 & _3627;
    assign _3638 = _3628 ? _3295 : _3636;
    assign _3619 = _419 == _1775;
    assign _3639 = _3619 ? _3638 : _3622;
    assign _57 = _3639;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3622 <= _1555;
        else
            _3622 <= _57;
    end
    assign _3989 = _1103[3:3];
    assign _3991 = _3989 ? _3622 : _1555;
    assign _3995 = _3961 ? _3994 : _3991;
    assign _4003 = _3960 ? _4002 : _3995;
    assign _3656 = _3643 + _3295;
    assign _3652 = _3643 == _3331;
    assign _3653 = ~ _3652;
    assign _3650 = _1103[4:4];
    assign _3654 = _3650 & _3653;
    assign _3657 = _3654 ? _3656 : _3643;
    assign _3647 = _1103[4:4];
    assign _3648 = ~ _3647;
    assign _3645 = f_changed[4:4];
    assign _3644 = f_chg_now[4:4];
    assign _3646 = _3644 & _3645;
    assign _3649 = _3646 & _3648;
    assign _3659 = _3649 ? _3295 : _3657;
    assign _3640 = _419 == _1775;
    assign _3660 = _3640 ? _3659 : _3643;
    assign _58 = _3660;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3643 <= _1555;
        else
            _3643 <= _58;
    end
    assign _3984 = _1103[4:4];
    assign _3986 = _3984 ? _3643 : _1555;
    assign _3677 = _3664 + _3295;
    assign _3673 = _3664 == _3331;
    assign _3674 = ~ _3673;
    assign _3671 = _1103[5:5];
    assign _3675 = _3671 & _3674;
    assign _3678 = _3675 ? _3677 : _3664;
    assign _3668 = _1103[5:5];
    assign _3669 = ~ _3668;
    assign _3666 = f_changed[5:5];
    assign _3665 = f_chg_now[5:5];
    assign _3667 = _3665 & _3666;
    assign _3670 = _3667 & _3669;
    assign _3680 = _3670 ? _3295 : _3678;
    assign _3661 = _419 == _1775;
    assign _3681 = _3661 ? _3680 : _3664;
    assign _59 = _3681;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3664 <= _1555;
        else
            _3664 <= _59;
    end
    assign _3981 = _1103[5:5];
    assign _3983 = _3981 ? _3664 : _1555;
    assign _3987 = _3965 ? _3986 : _3983;
    assign _3698 = _3685 + _3295;
    assign _3694 = _3685 == _3331;
    assign _3695 = ~ _3694;
    assign _3692 = _1103[6:6];
    assign _3696 = _3692 & _3695;
    assign _3699 = _3696 ? _3698 : _3685;
    assign _3689 = _1103[6:6];
    assign _3690 = ~ _3689;
    assign _3687 = f_changed[6:6];
    assign _3686 = f_chg_now[6:6];
    assign _3688 = _3686 & _3687;
    assign _3691 = _3688 & _3690;
    assign _3701 = _3691 ? _3295 : _3699;
    assign _3682 = _419 == _1775;
    assign _3702 = _3682 ? _3701 : _3685;
    assign _60 = _3702;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3685 <= _1555;
        else
            _3685 <= _60;
    end
    assign _3977 = _1103[6:6];
    assign _3979 = _3977 ? _3685 : _1555;
    assign _3719 = _3706 + _3295;
    assign _3715 = _3706 == _3331;
    assign _3716 = ~ _3715;
    assign _3713 = _1103[7:7];
    assign _3717 = _3713 & _3716;
    assign _3720 = _3717 ? _3719 : _3706;
    assign _3710 = _1103[7:7];
    assign _3711 = ~ _3710;
    assign _3708 = f_changed[7:7];
    assign _3707 = f_chg_now[7:7];
    assign _3709 = _3707 & _3708;
    assign _3712 = _3709 & _3711;
    assign _3722 = _3712 ? _3295 : _3720;
    assign _3703 = _419 == _1775;
    assign _3723 = _3703 ? _3722 : _3706;
    assign _61 = _3723;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3706 <= _1555;
        else
            _3706 <= _61;
    end
    assign _3974 = _1103[7:7];
    assign _3976 = _3974 ? _3706 : _1555;
    assign _3980 = _3968 ? _3979 : _3976;
    assign _3988 = _3967 ? _3987 : _3980;
    assign _4004 = _3964 ? _4003 : _3988;
    assign _3969 = _1132[7:7];
    assign _3968 = _1132[6:6];
    assign _3970 = _3968 | _3969;
    assign _3966 = _1132[5:5];
    assign _3965 = _1132[4:4];
    assign _3967 = _3965 | _3966;
    assign _3971 = _3967 | _3970;
    assign _3962 = _1132[3:3];
    assign _3961 = _1132[2:2];
    assign _3963 = _3961 | _3962;
    assign _3959 = _1132[1:1];
    assign _3958 = _1132[0:0];
    assign _3960 = _3958 | _3959;
    assign _3964 = _3960 | _3963;
    assign _3972 = _3964 | _3971;
    assign _4005 = _3972 ? _4004 : _1555;
    assign _3742 = _3729 + _3295;
    assign _3738 = _3729 == _3331;
    assign _3739 = ~ _3738;
    assign _3736 = f_changed[0:0];
    assign _3740 = _3736 & _3739;
    assign _3743 = _3740 ? _3742 : _3729;
    assign _3733 = f_changed[0:0];
    assign _3734 = ~ _3733;
    assign _3732 = f_chg_now[0:0];
    assign _3735 = _3732 & _3734;
    assign _3745 = _3735 ? _3295 : _3743;
    assign _3726 = _419 == _1776;
    assign _3731 = _3726 ? _1555 : _3729;
    assign _3724 = _419 == _1775;
    assign _3746 = _3724 ? _3745 : _3731;
    assign _62 = _3746;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3729 <= _1555;
        else
            _3729 <= _62;
    end
    assign _3947 = f_watch[0:0];
    assign _3946 = f_changed[0:0];
    assign _3948 = _3946 & _3947;
    assign _3950 = _3948 ? _3729 : _1555;
    assign _3764 = _3751 + _3295;
    assign _3760 = _3751 == _3331;
    assign _3761 = ~ _3760;
    assign _3758 = f_changed[1:1];
    assign _3762 = _3758 & _3761;
    assign _3765 = _3762 ? _3764 : _3751;
    assign _3755 = f_changed[1:1];
    assign _3756 = ~ _3755;
    assign _3754 = f_chg_now[1:1];
    assign _3757 = _3754 & _3756;
    assign _3767 = _3757 ? _3295 : _3765;
    assign _3748 = _419 == _1776;
    assign _3753 = _3748 ? _1555 : _3751;
    assign _3747 = _419 == _1775;
    assign _3768 = _3747 ? _3767 : _3753;
    assign _63 = _3768;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3751 <= _1555;
        else
            _3751 <= _63;
    end
    assign _3942 = f_watch[1:1];
    assign _3941 = f_changed[1:1];
    assign _3943 = _3941 & _3942;
    assign _3945 = _3943 ? _3751 : _1555;
    assign _3951 = _3945 < _3950;
    assign _3952 = _3951 ? _3950 : _3945;
    assign _3786 = _3773 + _3295;
    assign _3782 = _3773 == _3331;
    assign _3783 = ~ _3782;
    assign _3780 = f_changed[2:2];
    assign _3784 = _3780 & _3783;
    assign _3787 = _3784 ? _3786 : _3773;
    assign _3777 = f_changed[2:2];
    assign _3778 = ~ _3777;
    assign _3776 = f_chg_now[2:2];
    assign _3779 = _3776 & _3778;
    assign _3789 = _3779 ? _3295 : _3787;
    assign _3770 = _419 == _1776;
    assign _3775 = _3770 ? _1555 : _3773;
    assign _3769 = _419 == _1775;
    assign _3790 = _3769 ? _3789 : _3775;
    assign _64 = _3790;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3773 <= _1555;
        else
            _3773 <= _64;
    end
    assign _3935 = f_watch[2:2];
    assign _3934 = f_changed[2:2];
    assign _3936 = _3934 & _3935;
    assign _3938 = _3936 ? _3773 : _1555;
    assign _3808 = _3795 + _3295;
    assign _3804 = _3795 == _3331;
    assign _3805 = ~ _3804;
    assign _3802 = f_changed[3:3];
    assign _3806 = _3802 & _3805;
    assign _3809 = _3806 ? _3808 : _3795;
    assign _3799 = f_changed[3:3];
    assign _3800 = ~ _3799;
    assign _3798 = f_chg_now[3:3];
    assign _3801 = _3798 & _3800;
    assign _3811 = _3801 ? _3295 : _3809;
    assign _3792 = _419 == _1776;
    assign _3797 = _3792 ? _1555 : _3795;
    assign _3791 = _419 == _1775;
    assign _3812 = _3791 ? _3811 : _3797;
    assign _65 = _3812;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3795 <= _1555;
        else
            _3795 <= _65;
    end
    assign _3930 = f_watch[3:3];
    assign _3929 = f_changed[3:3];
    assign _3931 = _3929 & _3930;
    assign _3933 = _3931 ? _3795 : _1555;
    assign _3939 = _3933 < _3938;
    assign _3940 = _3939 ? _3938 : _3933;
    assign _3953 = _3940 < _3952;
    assign _3954 = _3953 ? _3952 : _3940;
    assign _3830 = _3817 + _3295;
    assign _3826 = _3817 == _3331;
    assign _3827 = ~ _3826;
    assign _3824 = f_changed[4:4];
    assign _3828 = _3824 & _3827;
    assign _3831 = _3828 ? _3830 : _3817;
    assign _3821 = f_changed[4:4];
    assign _3822 = ~ _3821;
    assign _3820 = f_chg_now[4:4];
    assign _3823 = _3820 & _3822;
    assign _3833 = _3823 ? _3295 : _3831;
    assign _3814 = _419 == _1776;
    assign _3819 = _3814 ? _1555 : _3817;
    assign _3813 = _419 == _1775;
    assign _3834 = _3813 ? _3833 : _3819;
    assign _66 = _3834;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3817 <= _1555;
        else
            _3817 <= _66;
    end
    assign _3921 = f_watch[4:4];
    assign _3920 = f_changed[4:4];
    assign _3922 = _3920 & _3921;
    assign _3924 = _3922 ? _3817 : _1555;
    assign _3852 = _3839 + _3295;
    assign _3848 = _3839 == _3331;
    assign _3849 = ~ _3848;
    assign _3846 = f_changed[5:5];
    assign _3850 = _3846 & _3849;
    assign _3853 = _3850 ? _3852 : _3839;
    assign _3843 = f_changed[5:5];
    assign _3844 = ~ _3843;
    assign _3842 = f_chg_now[5:5];
    assign _3845 = _3842 & _3844;
    assign _3855 = _3845 ? _3295 : _3853;
    assign _3836 = _419 == _1776;
    assign _3841 = _3836 ? _1555 : _3839;
    assign _3835 = _419 == _1775;
    assign _3856 = _3835 ? _3855 : _3841;
    assign _67 = _3856;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3839 <= _1555;
        else
            _3839 <= _67;
    end
    assign _3916 = f_watch[5:5];
    assign _3915 = f_changed[5:5];
    assign _3917 = _3915 & _3916;
    assign _3919 = _3917 ? _3839 : _1555;
    assign _3925 = _3919 < _3924;
    assign _3926 = _3925 ? _3924 : _3919;
    assign _3874 = _3861 + _3295;
    assign _3870 = _3861 == _3331;
    assign _3871 = ~ _3870;
    assign _3868 = f_changed[6:6];
    assign _3872 = _3868 & _3871;
    assign _3875 = _3872 ? _3874 : _3861;
    assign _3865 = f_changed[6:6];
    assign _3866 = ~ _3865;
    assign _3864 = f_chg_now[6:6];
    assign _3867 = _3864 & _3866;
    assign _3877 = _3867 ? _3295 : _3875;
    assign _3858 = _419 == _1776;
    assign _3863 = _3858 ? _1555 : _3861;
    assign _3857 = _419 == _1775;
    assign _3878 = _3857 ? _3877 : _3863;
    assign _68 = _3878;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3861 <= _1555;
        else
            _3861 <= _68;
    end
    assign _3909 = f_watch[6:6];
    assign _3908 = f_changed[6:6];
    assign _3910 = _3908 & _3909;
    assign _3912 = _3910 ? _3861 : _1555;
    assign _3896 = _3883 + _3295;
    assign _3892 = _3883 == _3331;
    assign _3893 = ~ _3892;
    assign _3890 = f_changed[7:7];
    assign _3894 = _3890 & _3893;
    assign _3897 = _3894 ? _3896 : _3883;
    assign _3887 = f_changed[7:7];
    assign _3888 = ~ _3887;
    assign _3886 = f_chg_now[7:7];
    assign _3889 = _3886 & _3888;
    assign _3899 = _3889 ? _3295 : _3897;
    assign _3880 = _419 == _1776;
    assign _3885 = _3880 ? _1555 : _3883;
    assign _3879 = _419 == _1775;
    assign _3900 = _3879 ? _3899 : _3885;
    assign _69 = _3900;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3883 <= _1555;
        else
            _3883 <= _69;
    end
    assign _3904 = f_watch[7:7];
    assign _3903 = f_changed[7:7];
    assign _3905 = _3903 & _3904;
    assign _3907 = _3905 ? _3883 : _1555;
    assign _3913 = _3907 < _3912;
    assign _3914 = _3913 ? _3912 : _3907;
    assign _3927 = _3914 < _3926;
    assign _3928 = _3927 ? _3926 : _3914;
    assign _3955 = _3928 < _3954;
    assign _3956 = _3955 ? _3954 : _3928;
    assign _3957 = f_unexp_now ? _3956 : _1555;
    assign _4006 = f_amb_now ? _4005 : _3957;
    assign _3901 = ts_reg[2:0];
    assign _4007 = _3901 < _4006;
    assign _4010 = _4007 ? ts_hi_m1 : _4008;
    assign _4012 = { _4010,
                     _4011 };
    assign _4013 = { _4012,
                     _591,
                     _2974,
                     f_pins_s };
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4016 <= _3330;
        else
            _4016 <= _4013;
    end
    assign _70 = _4016;
    assign _4027 = _70[15:10];
    assign _4025 = { _2943,
                     _2943 };
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2939 <= _3483;
        else
            _2939 <= f_winner;
    end
    assign _4026 = _2939 & _4025;
    assign _2972 = { _2964,
                     f_unexp_now };
    assign _2974 = f_amb_now ? _3483 : _2972;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2977 <= _3483;
        else
            _2977 <= _2974;
    end
    assign _4029 = { _2943,
                     _2990,
                     _2977,
                     _4026,
                     _4027,
                     _4028 };
    assign _4031 = { _4029,
                     _1791 };
    assign _4032 = _4024 ^ _4031;
    assign _4033 = _4032[30:0];
    assign _4035 = { _4033,
                     _1547 };
    assign _4040 = _4035 ^ _4039;
    assign _4041 = _4040[30:0];
    assign _4043 = { _4041,
                     _1547 };
    assign _4048 = _4043 ^ _4047;
    assign _4049 = _4048[30:0];
    assign _4051 = { _4049,
                     _1547 };
    assign _4056 = _4051 ^ _4055;
    assign _4057 = _4056[30:0];
    assign _4059 = { _4057,
                     _1547 };
    assign _4064 = _4059 ^ _4063;
    assign _4065 = _4064[30:0];
    assign _4067 = { _4065,
                     _1547 };
    assign _4072 = _4067 ^ _4071;
    assign _4073 = _4072[30:0];
    assign _4075 = { _4073,
                     _1547 };
    assign _4080 = _4075 ^ _4079;
    assign _4081 = _4080[30:0];
    assign _4083 = { _4081,
                     _1547 };
    assign _4088 = _4083 ^ _4087;
    assign _4089 = _4088[30:0];
    assign _4091 = { _4089,
                     _1547 };
    assign _4096 = _4091 ^ _4095;
    assign _4097 = _4096[30:0];
    assign _4099 = { _4097,
                     _1547 };
    assign _4104 = _4099 ^ _4103;
    assign _4105 = _4104[30:0];
    assign _4107 = { _4105,
                     _1547 };
    assign _4112 = _4107 ^ _4111;
    assign _4113 = _4112[30:0];
    assign _4115 = { _4113,
                     _1547 };
    assign _4120 = _4115 ^ _4119;
    assign _4121 = _4120[30:0];
    assign _4123 = { _4121,
                     _1547 };
    assign _4128 = _4123 ^ _4127;
    assign _4129 = _4128[30:0];
    assign _4131 = { _4129,
                     _1547 };
    assign _4136 = _4131 ^ _4135;
    assign _4137 = _4136[30:0];
    assign _4139 = { _4137,
                     _1547 };
    assign _4144 = _4139 ^ _4143;
    assign _4145 = _4144[30:0];
    assign _4147 = { _4145,
                     _1547 };
    assign _4152 = _4147 ^ _4151;
    assign _4153 = _4152[30:0];
    assign _4155 = { _4153,
                     _1547 };
    assign _4160 = _4155 ^ _4159;
    assign _4161 = _4160[30:0];
    assign _4163 = { _4161,
                     _1547 };
    assign _4168 = _4163 ^ _4167;
    assign _4169 = _4168[30:0];
    assign _4171 = { _4169,
                     _1547 };
    assign _4176 = _4171 ^ _4175;
    assign _4177 = _4176[30:0];
    assign _4179 = { _4177,
                     _1547 };
    assign _4184 = _4179 ^ _4183;
    assign _4185 = _4184[30:0];
    assign _4187 = { _4185,
                     _1547 };
    assign _4192 = _4187 ^ _4191;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2990 <= _1547;
        else
            _2990 <= f_viol_now;
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2943 <= _1547;
        else
            _2943 <= _1690;
    end
    assign _4021 = _2943 | _2990;
    assign _4193 = _4021 ? _4192 : _4024;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4019 <= _1547;
        else
            _4019 <= _3362;
    end
    assign _4020 = _3362 | _4019;
    assign _4195 = _4020 ? _1748 : _4193;
    assign _71 = _4195;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4024 <= _1748;
        else
            _4024 <= _71;
    end
    assign _72 = _4024;
    assign _8522 = _72[7:0];
    assign _8521 = _1840[2:0];
    always @* begin
        case (_8521)
        0:
            _8531 = _8522;
        1:
            _8531 = _8523;
        2:
            _8531 = _8524;
        3:
            _8531 = _8525;
        4:
            _8531 = _8527;
        5:
            _8531 = _8529;
        default:
            _8531 = _1784;
        endcase
    end
    assign _8519 = { _1555,
                     _5752 };
    assign _8517 = { _1555,
                     _5755 };
    assign _8515 = { _1555,
                     _5758 };
    assign _8513 = { _1555,
                     _5761 };
    assign _8511 = { _1555,
                     _5764 };
    assign _8509 = { _1555,
                     _5767 };
    assign _8507 = { _1555,
                     _5770 };
    assign _8505 = { _1555,
                     _5773 };
    assign _8503 = _1840[2:0];
    always @* begin
        case (_8503)
        0:
            _8520 = _8505;
        1:
            _8520 = _8507;
        2:
            _8520 = _8509;
        3:
            _8520 = _8511;
        4:
            _8520 = _8513;
        5:
            _8520 = _8515;
        6:
            _8520 = _8517;
        default:
            _8520 = _8519;
        endcase
    end
    assign _8502 = _1840[3:3];
    assign _8532 = _8502 ? _8531 : _8520;
    assign _73 = _1834;
    assign _8499 = { gnd,
                     _461 };
    assign _8498 = { _1555,
                     _5811 };
    assign _8496 = _74[15:8];
    assign _74 = _4198;
    assign _8495 = _74[7:0];
    assign _75 = _951;
    assign _8493 = _76[23:20];
    assign _8494 = { _2712,
                     _8493 };
    assign _8491 = _76[19:12];
    assign _8489 = _76[11:8];
    assign _8490 = { _2712,
                     _8489 };
    assign _4199 = { _2248,
                     _2596 };
    assign _76 = _4199;
    assign _8487 = _76[7:0];
    assign _8486 = _83[39:32];
    assign _8485 = _83[31:24];
    assign _8484 = _83[23:16];
    assign _8483 = _83[15:8];
    assign _4235 = _4229 + _3436;
    assign _4231 = _4229 == _1782;
    assign _4232 = ~ _4231;
    assign _4223 = ~ g_rx_push_0;
    assign _4220 = _2572 == _1555;
    assign _4221 = ~ _4220;
    assign _4217 = _2281 | _1015;
    assign _4214 = ~ _2535;
    assign _4215 = _4213 & _4214;
    assign _4216 = _4215 & _2285;
    assign _4218 = _4216 & _4217;
    assign _4222 = _4218 & _4221;
    assign _4224 = _4222 & _4223;
    assign _4210 = _4205 & _4209;
    assign _4225 = _4210 | _4224;
    assign _4226 = _4225 | _124;
    assign _4233 = _4226 & _4232;
    assign _4236 = _4233 ? _4235 : _4229;
    assign _4238 = _4202 ? _1784 : _4236;
    assign _77 = _4238;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4229 <= _1784;
        else
            _4229 <= _77;
    end
    assign _4277 = _4271 + _3436;
    assign _4273 = _4271 == _1782;
    assign _4274 = ~ _4273;
    assign _4265 = ~ g_rx_push;
    assign _4262 = _2199 == _1555;
    assign _4263 = ~ _4262;
    assign _4259 = _1905 | _1029;
    assign _4256 = ~ _2162;
    assign _4257 = _4255 & _4256;
    assign _4258 = _4257 & _1909;
    assign _4260 = _4258 & _4259;
    assign _4264 = _4260 & _4263;
    assign _4266 = _4264 & _4265;
    assign _4209 = _4206 ? _4208 : _965;
    assign _4251 = _4248 & _4209;
    assign _4252 = _4250 | _4251;
    assign _4267 = _4252 | _4266;
    assign _4268 = _4267 | _123;
    assign _4275 = _4268 & _4274;
    assign _4278 = _4275 ? _4277 : _4271;
    assign _4280 = _4202 ? _1784 : _4278;
    assign _78 = _4280;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4271 <= _1784;
        else
            _4271 <= _78;
    end
    assign _4323 = _4317 + _3436;
    assign _4319 = _4317 == _1782;
    assign _4320 = ~ _4319;
    assign _4313 = _4310 & _965;
    assign _4314 = _4312 | _4313;
    assign _4321 = _4314 & _4320;
    assign _4324 = _4321 ? _4323 : _4317;
    assign _4326 = _4202 ? _1784 : _4324;
    assign _79 = _4326;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4317 <= _1784;
        else
            _4317 <= _79;
    end
    assign _4336 = _4330 + _3436;
    assign _4332 = _4330 == _1782;
    assign _4333 = ~ _4332;
    assign _4334 = _4327 & _4333;
    assign _4337 = _4334 ? _4336 : _4330;
    assign _4339 = _4202 ? _1784 : _4337;
    assign _80 = _4339;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4330 <= _1784;
        else
            _4330 <= _80;
    end
    assign _4372 = _4366 + _3436;
    assign _4368 = _4366 == _1782;
    assign _4369 = ~ _4368;
    assign _4363 = _4359 | _4362;
    assign _4370 = _4363 & _4369;
    assign _4373 = _4370 ? _4372 : _4366;
    assign _4353 = _1759[5:5];
    assign _4352 = _4350 == _2712;
    assign _4354 = _4352 ? _4353 : _1547;
    assign _4355 = _4348 ? _4354 : _1547;
    assign _81 = _4355;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4202 <= _1547;
        else
            _4202 <= _81;
    end
    assign _4375 = _4202 ? _1784 : _4373;
    assign _82 = _4375;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4366 <= _1784;
        else
            _4366 <= _82;
    end
    assign _4376 = { _4366,
                     _4330,
                     _4317,
                     _4271,
                     _4229 };
    assign _83 = _4376;
    assign _8482 = _83[7:0];
    assign _8481 = _1840[3:0];
    always @* begin
        case (_8481)
        0:
            _8500 = _8482;
        1:
            _8500 = _8483;
        2:
            _8500 = _8484;
        3:
            _8500 = _8485;
        4:
            _8500 = _8486;
        5:
            _8500 = _8487;
        6:
            _8500 = _8490;
        7:
            _8500 = _8491;
        8:
            _8500 = _8494;
        9:
            _8500 = _75;
        10:
            _8500 = _8495;
        11:
            _8500 = _8496;
        12:
            _8500 = _8498;
        13:
            _8500 = _8499;
        14:
            _8500 = _441;
        default:
            _8500 = _73;
        endcase
    end
    assign _8478 = { _3075,
                     _1035 };
    assign _84 = _1886;
    assign _8476 = { gnd,
                     _84 };
    assign _8475 = { _1555,
                     _3005 };
    assign _8472 = _2993[4:0];
    assign _8470 = _2993[5:5];
    assign _8473 = { _8470,
                     _3483,
                     _8472 };
    assign _8469 = 8'b01000000;
    assign _8468 = 8'b00100000;
    assign _8467 = 8'b00100100;
    assign _8466 = 8'b00000010;
    assign _4409 = _2183 & _4408;
    assign _4414 = _4409 & _4413;
    assign _4398 = _2556 & _4397;
    assign _4403 = _4398 & _4402;
    assign _4415 = _4403 | _4414;
    assign _4391 = f_act_en & _4390;
    assign _4392 = _4391 & f_tx_empty;
    assign _4416 = _4392 | _4415;
    assign _4421 = _4416 ? _3366 : _4419;
    assign _4423 = _3497 ? _1547 : _4421;
    assign _85 = _4423;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4419 <= _1547;
        else
            _4419 <= _85;
    end
    assign _86 = _4419;
    assign _4424 = f_act_en & _4390;
    assign _4440 = _4424 & _4439;
    assign _4445 = _4440 ? _3366 : _4443;
    assign _4447 = _3497 ? _1547 : _4445;
    assign _87 = _4447;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4443 <= _1547;
        else
            _4443 <= _87;
    end
    assign _88 = _4443;
    assign _89 = f_sweeping;
    assign _90 = f_image_valid;
    assign _8465 = { _90,
                     _89,
                     _88,
                     _86,
                     _2712 };
    assign _4456 = _1840[3:0];
    assign _4458 = _4456 == _2702;
    assign _4459 = _4458 ? _1759 : _2841;
    assign _4460 = _4455 ? _4459 : _2841;
    assign _91 = _4460;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2841 <= _1784;
        else
            _2841 <= _91;
    end
    assign _4461 = _1840[3:0];
    assign _4463 = _4461 == _2707;
    assign _4464 = _4463 ? _1759 : _2844;
    assign _4465 = _4455 ? _4464 : _2844;
    assign _92 = _4465;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2844 <= _1784;
        else
            _2844 <= _92;
    end
    assign _4466 = _1840[3:0];
    assign _4468 = _4466 == _2712;
    assign _4469 = _4468 ? _1759 : _2847;
    assign _4470 = _4455 ? _4469 : _2847;
    assign _93 = _4470;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2847 <= _1784;
        else
            _2847 <= _93;
    end
    assign _8463 = _1840[3:0];
    always @* begin
        case (_8463)
        0:
            _8479 = _2847;
        1:
            _8479 = _2844;
        2:
            _8479 = _2841;
        3:
            _8479 = _8465;
        4:
            _8479 = _8466;
        5:
            _8479 = _8467;
        6:
            _8479 = _8468;
        7:
            _8479 = _8469;
        8:
            _8479 = _8127;
        9:
            _8479 = _8135;
        10:
            _8479 = _8143;
        11:
            _8479 = _8151;
        12:
            _8479 = _8473;
        13:
            _8479 = _8475;
        14:
            _8479 = _8476;
        default:
            _8479 = _8478;
        endcase
    end
    assign _8461 = _96[15:8];
    assign _4522 = _4520 ? _3295 : _4493;
    assign _4492 = f_lane0_out ? _3313 : _3301;
    assign _4493 = _4486 ? _4492 : _4489;
    assign _4523 = _2475 ? _4522 : _4493;
    assign _4525 = _4472 ? _1555 : _4523;
    assign _4527 = _4213 ? _1555 : _4525;
    assign _94 = _4527;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4489 <= _1555;
        else
            _4489 <= _94;
    end
    assign _4586 = { _1015,
                     _1018,
                     _1021,
                     _1024,
                     gnd,
                     _4489 };
    assign _4579 = _4577 ? _3295 : _4550;
    assign _4549 = f_lane1_out ? _3313 : _3301;
    assign _4550 = _4543 ? _4549 : _4546;
    assign _4580 = _2102 ? _4579 : _4550;
    assign _4582 = _4529 ? _1555 : _4580;
    assign _4584 = _4255 ? _1555 : _4582;
    assign _95 = _4584;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4546 <= _1555;
        else
            _4546 <= _95;
    end
    assign _4585 = { _1029,
                     _1032,
                     _1042,
                     _1049,
                     gnd,
                     _4546 };
    assign _4587 = { _4585,
                     _4586 };
    assign _96 = _4587;
    assign _8460 = _96[7:0];
    assign _8459 = _4593[23:16];
    assign _8458 = _4593[15:8];
    assign _4604 = _99[31:8];
    assign _4600 = _1840[3:0];
    assign _4602 = _4600 == _2672;
    assign _4598 = _1743 == _1555;
    assign _4596 = _1735 & _1740;
    assign _4599 = _4596 & _4598;
    assign _4603 = _4599 & _4602;
    assign _4605 = _4603 ? _4604 : _4593;
    assign _4606 = _4595 ? _4605 : _4593;
    assign _4607 = _4590 ? _4606 : _4593;
    assign _97 = _4607;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4593 <= _466;
        else
            _4593 <= _97;
    end
    assign _8457 = _4593[7:0];
    assign _4608 = 32'b00000000000000000000000000000001;
    assign _4609 = ts_reg + _4608;
    assign _98 = _4609;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            ts_reg <= _1748;
        else
            ts_reg <= _98;
    end
    assign _99 = ts_reg;
    assign _8456 = _99[7:0];
    assign _100 = _591;
    assign _8455 = { _3483,
                     _100 };
    assign _4688 = _4684 ? _4676 : _4687;
    assign _4690 = _3497 ? _1555 : _4688;
    assign _101 = _4690;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4687 <= _1555;
        else
            _4687 <= _101;
    end
    assign _102 = _4687;
    assign _4683 = ~ _4682;
    assign _4673 = _4615 ? _3295 : _3301;
    assign _4670 = _4642 ? _3307 : _3313;
    assign _4674 = _4634 ? _4673 : _4670;
    assign _4666 = _4654 ? _3319 : _3325;
    assign _4667 = _4659 ? _4666 : _3331;
    assign _4675 = _4650 ? _4674 : _4667;
    assign _4658 = _4657 & _4206;
    assign _4651 = _2231 | _1812;
    assign _4652 = _4651 | _4623;
    assign _4653 = _4652 | _1876;
    assign _4654 = f_sweeping & _4653;
    assign _4659 = _4654 | _4658;
    assign _4660 = _4659 | _1892;
    assign _4644 = _3359 & _1694;
    assign _4645 = ~ _4644;
    assign _4643 = f_image_valid & _3357;
    assign _4646 = _4643 & _4645;
    assign _4647 = ~ _4646;
    assign _4648 = _3342 & _4647;
    assign _4640 = _4637[1:1];
    assign _4641 = _4640 & _2755;
    assign _4698 = _1840[5:5];
    assign _4700 = _4698 == _1547;
    assign _4702 = _4700 ? _1775 : _3483;
    assign _4695 = _1840[5:5];
    assign _4697 = _4695 == _3366;
    assign _4704 = _4697 ? _1776 : _4702;
    assign _4705 = _4693 ? _4704 : _3483;
    assign _103 = _4705;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4637 <= _3483;
        else
            _4637 <= _103;
    end
    assign _4638 = _4637[0:0];
    assign _4639 = _4638 & _2729;
    assign _4642 = _4639 | _4641;
    assign _4649 = _4642 | _4648;
    assign _104 = _464;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tw_v <= _1547;
        else
            f_tw_v <= _104;
    end
    assign _4631 = _1812 | _4623;
    assign _4632 = _4631 & f_tw_v;
    assign _105 = _1700;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1768 <= _1547;
        else
            _1768 <= _105;
    end
    assign _4628 = _1700 | _1768;
    assign _4627 = _1812 & _421;
    assign _4629 = _4627 & _4628;
    assign _4625 = ~ _421;
    assign _4622 = _1743 == _3301;
    assign _4617 = _1727 == _1555;
    assign _4618 = _4590 & _4617;
    assign _4619 = _4618 & _1735;
    assign _4620 = _4619 & _1740;
    assign _4623 = _4620 & _4622;
    assign _1841 = _1840[1:0];
    assign _1843 = _1841 == _3508;
    assign _4708 = _1843 ? _3366 : _1547;
    assign _1745 = _1743 == _3301;
    assign _1746 = _1742 & _1745;
    assign _4709 = _1746 ? _4708 : _1547;
    assign _106 = _4709;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1812 <= _1547;
        else
            _1812 <= _106;
    end
    assign _4624 = _1812 | _4623;
    assign _4626 = _4624 & _4625;
    assign _4630 = _4626 | _4629;
    assign _4633 = _4630 | _4632;
    assign _4614 = ~ _421;
    assign _4613 = _2231 | _4612;
    assign _4615 = _4613 & _4614;
    assign _4634 = _4615 | _4633;
    assign _4650 = _4634 | _4649;
    assign _4661 = _4650 | _4660;
    assign _4676 = _4661 ? _4675 : _1555;
    assign _4678 = _4676 == _1555;
    assign _4679 = ~ _4678;
    assign _4684 = _4679 & _4683;
    assign _4716 = _4684 ? _3366 : _4682;
    assign _4712 = _1759[3:3];
    assign _4711 = _4350 == _2712;
    assign _4713 = _4711 ? _4712 : _1547;
    assign _4714 = _4348 ? _4713 : _1547;
    assign _107 = _4714;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3497 <= _1547;
        else
            _3497 <= _107;
    end
    assign _4718 = _3497 ? _1547 : _4716;
    assign _108 = _4718;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4682 <= _1547;
        else
            _4682 <= _108;
    end
    assign _109 = _4682;
    assign _110 = f_tx_empty;
    assign _4361 = ~ _462;
    assign _4720 = _1834 + _3436;
    assign _4721 = _464 ? _4720 : _1834;
    assign _4723 = _3362 ? _1784 : _4721;
    assign _111 = _4723;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1834 <= _1784;
        else
            _1834 <= _111;
    end
    assign _4730 = _1834 == _1782;
    assign _4732 = _4730 ? _3366 : _457;
    assign _462 = _461[6:6];
    assign _458 = ~ _457;
    assign _463 = _458 | _462;
    assign _451 = 24'b111111111111111111111111;
    assign _4726 = 24'b000000000000000000000001;
    assign _4725 = f_tr_gap + _4726;
    assign _4727 = _454 ? _4726 : _4725;
    assign _4728 = _423 ? _4727 : f_tr_gap;
    assign _112 = _4728;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tr_gap <= _466;
        else
            f_tr_gap <= _112;
    end
    assign _452 = f_tr_gap == _451;
    assign _447 = f_tr_first | _446;
    assign _453 = _447 | _452;
    assign _454 = _423 & _453;
    assign _464 = _454 & _463;
    assign _4733 = _464 ? _4732 : _457;
    assign _4735 = _3362 ? _1547 : _4733;
    assign _113 = _4735;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _457 <= _1547;
        else
            _457 <= _113;
    end
    assign _4744 = _1840[3:0];
    assign _4746 = _4744 == _2642;
    assign _4741 = _1840[4:4];
    assign _4742 = ~ _4741;
    assign _4739 = _1840[5:5];
    assign _4737 = _1743 == _1555;
    assign _4738 = _1742 & _4737;
    assign _4740 = _4738 & _4739;
    assign _4743 = _4740 & _4742;
    assign _4747 = _4743 & _4746;
    assign _4748 = _4747 ? _1759 : _441;
    assign _114 = _4748;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _441 <= _1782;
        else
            _441 <= _114;
    end
    assign _442 = f_chg_now & _441;
    assign _444 = _442 == _1784;
    assign _445 = ~ _444;
    assign _4750 = _423 ? _1547 : f_tr_first;
    assign _4752 = _3362 ? _3366 : _4750;
    assign _115 = _4752;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tr_first <= _1547;
        else
            f_tr_first <= _115;
    end
    assign _427 = ~ f_tr_first;
    assign _422 = ~ _421;
    assign _423 = f_tr_on & _422;
    assign _428 = _423 & _427;
    assign _446 = _428 & _445;
    assign _4360 = _446 & _457;
    assign _4362 = _4360 & _4361;
    assign _116 = _1702;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1705 <= _1784;
        else
            _1705 <= _116;
    end
    assign _1702 = { _591,
                     f_winner };
    assign _4357 = _1702 == _1705;
    assign _4358 = ~ _4357;
    assign _4753 = ~ _1700;
    assign _4754 = _1697 & _4753;
    assign _117 = _4754;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1700 <= _1547;
        else
            _1700 <= _117;
    end
    assign _4755 = _3362 ? _3359 : f_tr_on;
    assign _118 = _4755;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tr_on <= _1547;
        else
            f_tr_on <= _118;
    end
    assign _1696 = ~ f_tr_on;
    assign _1695 = _1690 & _1694;
    assign _1697 = _1695 & _1696;
    assign _4356 = _1697 & _1700;
    assign _4359 = _4356 & _4358;
    assign _4756 = _4359 | _4362;
    assign _4758 = _4756 ? _3366 : _2983;
    assign _4760 = _3362 ? _1547 : _4758;
    assign _119 = _4760;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2983 <= _1547;
        else
            _2983 <= _119;
    end
    assign _120 = _2983;
    assign _4327 = _275 & _3267;
    assign _4765 = _4327 ? _3366 : _4763;
    assign _4767 = _3362 ? _1547 : _4765;
    assign _121 = _4767;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4763 <= _1547;
        else
            _4763 <= _121;
    end
    assign _122 = _4763;
    assign _4768 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4768;
    assign _123 = f_pkt_drop1;
    assign _4770 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4770;
    assign _124 = f_pkt_drop0;
    assign _4777 = _124 | _123;
    assign _4775 = _317 & _4208;
    assign _4311 = ~ _4310;
    assign _4304 = f_eng_wait & f_eng_push;
    assign _4312 = _4304 & _4311;
    assign _4249 = ~ _4248;
    assign _4245 = _4241 & _4244;
    assign _4250 = _4245 & _4249;
    assign _4772 = _4250 | _4312;
    assign _125 = _4772;
    assign _4773 = f_rx_push & _965;
    assign _4774 = _4773 | _125;
    assign _4776 = _4774 | _4775;
    assign _4778 = _4776 | _4777;
    assign _4780 = _4778 ? _3366 : _2980;
    assign _4782 = _3362 ? _1547 : _4780;
    assign _126 = _4782;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2980 <= _1547;
        else
            _2980 <= _126;
    end
    assign _127 = _2980;
    assign _8453 = { _127,
                     _122,
                     _120,
                     _110,
                     _109,
                     _102 };
    assign _4784 = _4350 == _2692;
    assign _4785 = _4784 ? _1759 : _2838;
    assign _4786 = _4348 ? _4785 : _2838;
    assign _128 = _4786;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2838 <= _1784;
        else
            _2838 <= _128;
    end
    assign _8452 = { _3483,
                     _3354 };
    assign _8450 = { _3483,
                     _3349 };
    assign _129 = f_in_fetch;
    assign _130 = _4208;
    assign _131 = _3012;
    assign _8447 = ~ _131;
    assign _132 = _3067;
    assign _8446 = ~ _132;
    assign _2944 = _567[60:60];
    assign _2945 = f_in_eval & _2944;
    assign _133 = _2945;
    assign _4796 = _607[61:61];
    assign _4795 = _567[61:61];
    assign _4797 = _593 ? _4796 : _4795;
    assign _4798 = f_entry_now & _4797;
    assign _4800 = _4798 ? _3366 : _3018;
    assign _4789 = _1759[2:2];
    assign _4788 = _4350 == _2712;
    assign _4790 = _4788 ? _4789 : _1547;
    assign _4791 = _4348 ? _4790 : _1547;
    assign _134 = _4791;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4794 <= _1547;
        else
            _4794 <= _134;
    end
    assign _4802 = _4794 ? _1547 : _4800;
    assign _4804 = _3362 ? _1547 : _4802;
    assign _135 = _4804;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3018 <= _1547;
        else
            _3018 <= _135;
    end
    assign _4821 = _137 + _2707;
    assign _4819 = _137 - _2707;
    assign _4822 = _3269 ? _4821 : _4819;
    assign _3279 = ~ _3012;
    assign _4810 = _1840[2:0];
    assign _4812 = _4810 == _3319;
    assign _4808 = _1743 == _3307;
    assign _4809 = _4806 & _4808;
    assign _4813 = _4809 & _4812;
    assign _4816 = _4813 ? _3366 : _1547;
    assign _136 = _4816;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3278 <= _1547;
        else
            _3278 <= _136;
    end
    assign _3280 = _3278 & _3279;
    assign _3267 = _137 == _2672;
    assign _3268 = ~ _3267;
    assign _3269 = _275 & _3268;
    assign _4817 = _3269 ^ _3280;
    assign _4823 = _4817 ? _4822 : _137;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4826 <= _2712;
        else
            _4826 <= _4823;
    end
    assign _137 = _4826;
    assign _3012 = _137 == _2712;
    assign _3013 = ~ _3012;
    assign _4830 = _1759[4:0];
    assign _4827 = _1840[3:0];
    assign _4829 = _4827 == _2647;
    assign _4831 = _4829 ? _4830 : _3005;
    assign _4832 = _4455 ? _4831 : _3005;
    assign _138 = _4832;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3005 <= _3075;
        else
            _3005 <= _138;
    end
    assign _3006 = { gnd,
                     _3005 };
    assign _3007 = _3006 < _318;
    assign _3008 = ~ _3007;
    assign _3002 = _2993[5:5];
    assign _3009 = _3002 & _3008;
    assign _4837 = _1759[4:0];
    assign _4836 = _1759[7:7];
    assign _4838 = { _4836,
                     _4837 };
    assign _4833 = _1840[3:0];
    assign _4835 = _4833 == _2652;
    assign _4839 = _4835 ? _4838 : _2993;
    assign _4840 = _4455 ? _4839 : _2993;
    assign _139 = _4840;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2993 <= _8528;
        else
            _2993 <= _139;
    end
    assign _2994 = _2993[4:0];
    assign _2996 = _2994 == _3075;
    assign _2998 = _2996 ? _3081 : _2994;
    assign _2999 = { gnd,
                     _2998 };
    assign _3000 = f_rx_rc < _2999;
    assign _3001 = ~ _3000;
    assign _3010 = _3001 | _3009;
    assign _3014 = _3010 | _3013;
    assign _3015 = _3014 | _2949;
    assign _3019 = _3015 | _3018;
    assign _140 = _3019;
    assign _4845 = f_policy == _3508;
    assign _4847 = _4845 ? _3366 : _2949;
    assign _4843 = f_policy == _3483;
    assign _4849 = _4843 ? _3366 : _4847;
    assign _4850 = f_viol_now ? _4849 : _2949;
    assign _4851 = _1690 ? _2949 : _4850;
    assign _4841 = _419 == _1776;
    assign _4852 = _4841 ? _4851 : _2949;
    assign _4854 = _3362 ? _1547 : _4852;
    assign _141 = _4854;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2949 <= _1547;
        else
            _2949 <= _141;
    end
    assign _142 = _2949;
    assign _8376 = f_entry_now ? _1776 : _419;
    assign _8372 = _8038 ? _1775 : _419;
    assign _8363 = f_policy == _3508;
    assign _8365 = _8363 ? _3483 : _419;
    assign _8362 = f_policy == _1776;
    assign _8367 = _8362 ? _1775 : _8365;
    assign _8361 = f_policy == _3483;
    assign _8369 = _8361 ? _3483 : _8367;
    assign _8370 = f_viol_now ? _8369 : _419;
    assign _1685 = f_chgmask3 & f_multi_eff;
    assign _1687 = _1685 == _1784;
    assign _1678 = _1633 == _1544;
    assign _1673 = 16'b0000000000000000;
    assign _1674 = _1633 == _1673;
    assign _1675 = _1674 & _1655;
    assign _1672 = _1595 == _1629;
    assign _1676 = _1672 | _1675;
    assign _1679 = _1594 ? _1678 : _1676;
    assign _1669 = _1084[3:0];
    assign _1671 = _1669 == _2712;
    assign _1680 = _1671 | _1679;
    assign _1667 = _1633 == _1544;
    assign _1663 = _1633 == _1673;
    assign _1664 = _1663 & _1655;
    assign _1661 = _1595 == _1629;
    assign _1665 = _1661 | _1664;
    assign _1668 = _1594 ? _1667 : _1665;
    assign _1659 = _1613 == _1544;
    assign _1654 = { _1562,
                     f_adjage3 };
    assign _1655 = _1592 < _1654;
    assign _1652 = _1613 == _1673;
    assign _1656 = _1652 & _1655;
    assign _1650 = _1595 == _1610;
    assign _1657 = _1650 | _1656;
    assign _1660 = _1594 ? _1659 : _1657;
    assign _1649 = _1126[104:103];
    always @* begin
        case (_1649)
        0:
            _1681 = vdd;
        1:
            _1681 = _1660;
        2:
            _1681 = _1668;
        default:
            _1681 = _1680;
        endcase
    end
    assign _1648 = ~ _1057;
    assign _1682 = _1648 | _1681;
    assign _1633 = _1126[57:42];
    assign _1635 = _1633 == _1544;
    assign _1628 = 17'b00000000000000000;
    assign _1623 = _1491[73:58];
    assign _1621 = _382[73:58];
    assign _1620 = _475[73:58];
    assign _1618 = f_beat_r == _3313;
    assign _1619 = f_in_fetch & _1618;
    assign _1622 = _1619 ? _1621 : _1620;
    assign _1624 = _535 ? _1623 : _1622;
    assign _1625 = { gnd,
                     _1624 };
    assign _1626 = _1625 + _1606;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1629 <= _1628;
        else
            _1629 <= _1626;
    end
    assign _1630 = _1629 < _1595;
    assign _1631 = ~ _1630;
    assign _1613 = _1126[41:26];
    assign _1615 = _1613 == _1673;
    assign _1605 = 14'b00000000000000;
    assign _1606 = { _1605,
                     _1531 };
    assign _1602 = _1491[57:42];
    assign _1600 = _382[57:42];
    assign _1599 = _475[57:42];
    assign _1597 = f_beat_r == _3313;
    assign _1598 = f_in_fetch & _1597;
    assign _1601 = _1598 ? _1600 : _1599;
    assign _1603 = _535 ? _1602 : _1601;
    assign _1604 = { gnd,
                     _1603 };
    assign _1607 = _1604 + _1606;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1610 <= _1628;
        else
            _1610 <= _1607;
    end
    assign _1595 = { gnd,
                     _1592 };
    assign _1611 = _1595 < _1610;
    assign _1612 = ~ _1611;
    assign _1616 = _1612 | _1615;
    assign _1632 = _1616 & _1631;
    assign _1537 = _1126[25:24];
    always @* begin
        case (_1537)
        0:
            _1592 = f_clk0;
        1:
            _1592 = _519;
        2:
            _1592 = _522;
        default:
            _1592 = _522;
        endcase
    end
    assign _1594 = _1592 == _1544;
    assign _1636 = _1594 ? _1635 : _1632;
    assign _1586 = f_changed_all & f_chgmask3;
    assign _1588 = _1586 == _1784;
    assign _1589 = ~ _1588;
    assign _1585 = f_chgmask3 == _1784;
    assign _1590 = _1585 | _1589;
    assign _1579 = _1126[7:0];
    assign _1577 = _1126[15:8];
    assign _1578 = f_pins_s ^ _1577;
    assign _1580 = _1578 & _1579;
    assign _1582 = _1580 == _1784;
    assign _1583 = f_valid3 & _1582;
    assign _1591 = _1583 & _1590;
    assign _1637 = _1591 & _1636;
    assign _1647 = _1637 & _1646;
    assign _1683 = _1647 & _1682;
    assign _1684 = f_in_eval & _1683;
    assign _1688 = _1684 & _1687;
    assign f_fire3 = _1688 & _1141;
    assign _1106 = f_chgmask0 & f_multi_eff;
    assign _1108 = _1106 == _1784;
    assign _1094 = _934 == _1544;
    assign _1090 = _934 == _1673;
    assign _1091 = _1090 & _1068;
    assign _1088 = _527 == _930;
    assign _1092 = _1088 | _1091;
    assign _1095 = _525 ? _1094 : _1092;
    assign _1085 = _1084[3:0];
    assign _1087 = _1085 == _2712;
    assign _1096 = _1087 | _1095;
    assign _1080 = _934 == _1544;
    assign _1076 = _934 == _1673;
    assign _1077 = _1076 & _1068;
    assign _1074 = _527 == _930;
    assign _1078 = _1074 | _1077;
    assign _1081 = _525 ? _1080 : _1078;
    assign _1072 = _914 == _1544;
    assign _1067 = { _1562,
                     f_adjage0 };
    assign _1068 = _523 < _1067;
    assign _1062 = _914 == _1673;
    assign _1069 = _1062 & _1068;
    assign _1060 = _527 == _911;
    assign _1070 = _1060 | _1069;
    assign _1073 = _525 ? _1072 : _1070;
    assign _1059 = _486[104:103];
    always @* begin
        case (_1059)
        0:
            _1097 = vdd;
        1:
            _1097 = _1073;
        2:
            _1097 = _1081;
        default:
            _1097 = _1096;
        endcase
    end
    assign _1058 = ~ _1057;
    assign _1098 = _1058 | _1097;
    assign _934 = _486[57:42];
    assign _936 = _934 == _1544;
    assign _924 = f_shadow0[121:106];
    assign _922 = _382[121:106];
    assign _921 = _484[121:106];
    assign _919 = f_beat_r == _3295;
    assign _920 = f_in_fetch & _919;
    assign _923 = _920 ? _922 : _921;
    assign _925 = _535 ? _924 : _923;
    assign _926 = { gnd,
                    _925 };
    assign _927 = _926 + _907;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _930 <= _1628;
        else
            _930 <= _927;
    end
    assign _931 = _930 < _527;
    assign _932 = ~ _931;
    assign _914 = _486[41:26];
    assign _916 = _914 == _1673;
    assign _907 = { _1605,
                    _906 };
    assign _545 = f_shadow0[105:90];
    assign _540 = _382[105:90];
    assign _539 = _484[105:90];
    assign _537 = f_beat_r == _3295;
    assign _538 = f_in_fetch & _537;
    assign _541 = _538 ? _540 : _539;
    assign _546 = _535 ? _545 : _541;
    assign _547 = { gnd,
                    _546 };
    assign _908 = _547 + _907;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _911 <= _1628;
        else
            _911 <= _908;
    end
    assign _527 = { gnd,
                    _523 };
    assign _912 = _527 < _911;
    assign _913 = ~ _912;
    assign _917 = _913 | _916;
    assign _933 = _917 & _932;
    assign _513 = _486[25:24];
    always @* begin
        case (_513)
        0:
            _523 = f_clk0;
        1:
            _523 = _519;
        2:
            _523 = _522;
        default:
            _523 = _522;
        endcase
    end
    assign _525 = _523 == _1544;
    assign _937 = _525 ? _936 : _933;
    assign _507 = f_changed_all & f_chgmask0;
    assign _509 = _507 == _1784;
    assign _510 = ~ _509;
    assign _497 = f_chgmask0 == _1784;
    assign _511 = _497 | _510;
    assign _490 = _486[7:0];
    assign _488 = _486[15:8];
    assign _489 = f_pins_s ^ _488;
    assign _491 = _489 & _490;
    assign _493 = _491 == _1784;
    assign _8088 = f_beat_r == _3313;
    assign _8089 = _8088 ? _382 : _475;
    assign _8080 = f_beat_r + _3295;
    assign _8082 = _593 ? _1555 : _8080;
    assign _8076 = _8038 ? _1555 : f_beat_r;
    assign _8071 = f_policy == _1776;
    assign _8073 = _8071 ? _1555 : f_beat_r;
    assign _2967 = f_changed_all & f_watch;
    assign _2969 = _2967 == _1784;
    assign _2970 = ~ _2969;
    assign _2965 = ~ _1690;
    assign _2966 = f_in_eval & _2965;
    assign f_unexp_now = _2966 & _2970;
    assign _4858 = ~ f_amb_now;
    assign _4859 = _2964 & _4858;
    assign _4861 = _4859 ? _3366 : _4857;
    assign _4862 = _1690 ? _4857 : _4861;
    assign _4857 = f_act_en ? _1547 : _2962;
    assign _4855 = _419 == _1776;
    assign _4863 = _4855 ? _4862 : _4857;
    assign _143 = _4863;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2962 <= _1547;
        else
            _2962 <= _143;
    end
    assign _2963 = ~ _2962;
    assign _8065 = { _1562,
                     _5987 };
    assign _8061 = _572 & f_tick;
    assign _8060 = 15'b000000000000000;
    assign _8062 = { _8060,
                     _8061 };
    assign _8057 = 16'b0000000000000001;
    assign _8058 = f_clk0 + _8057;
    assign _8054 = f_clk0 == _1544;
    assign _8055 = ~ _8054;
    assign _8056 = f_tick & _8055;
    assign _8059 = _8056 ? _8058 : f_clk0;
    assign _8051 = f_ent_rst[0:0];
    assign _8052 = f_pre_fix & _8051;
    assign _8063 = _8052 ? _8062 : _8059;
    assign _8049 = f_a_rst[0:0];
    assign _599 = f_pf_got == _3307;
    assign _603 = _599 & f_pf_infl;
    assign _597 = f_pf_got[2:2];
    assign _604 = _597 | _603;
    assign _592 = f_pf_loc == _591;
    assign _4912 = _4911 ? _4907 : f_pf_loc;
    assign _144 = _4912;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pf_loc <= _8528;
        else
            f_pf_loc <= _144;
    end
    assign _4904 = _4886 ? _4865 : _4869;
    assign _4903 = _4889 ? _4874 : _4879;
    assign _4905 = _4900 ? _4904 : _4903;
    assign _4901 = _4889 | _4891;
    assign _4900 = _4886 | _4887;
    assign _4902 = _4900 | _4901;
    assign _4906 = _4902 ? _4905 : _4879;
    assign _4897 = _4868 ? _4865 : _4869;
    assign _4896 = _4877 ? _4874 : _4879;
    assign _4898 = _4893 ? _4897 : _4896;
    assign _4894 = _4877 | _4882;
    assign _4893 = _4868 | _4872;
    assign _4895 = _4893 | _4894;
    assign _4899 = _4895 ? _4898 : _4879;
    assign _1641 = _1126[62:62];
    assign _1640 = _1638 == _2712;
    assign _1642 = _1640 & _1641;
    assign _1643 = _1642 & f_tx_last;
    assign _1644 = ~ _1643;
    assign _1638 = _1126[61:58];
    always @* begin
        case (_1638)
        0:
            _1645 = _1644;
        1:
            _1645 = _953;
        2:
            _1645 = _957;
        3:
            _1645 = _961;
        4:
            _1645 = f_tx_empty;
        5:
            _1645 = _965;
        6:
            _1645 = f_flag6;
        7:
            _1645 = _1010;
        8:
            _1645 = _1015;
        9:
            _1645 = _1018;
        10:
            _1645 = _1021;
        11:
            _1645 = _1024;
        12:
            _1645 = _1029;
        13:
            _1645 = _1032;
        14:
            _1645 = _1046;
        default:
            _1645 = _1049;
        endcase
    end
    assign _1646 = _1645 ^ _1641;
    assign _4891 = _4882 & _1646;
    assign _4889 = _4877 & _1428;
    assign _4887 = _4872 & _1262;
    assign _942 = _486[62:62];
    assign _941 = _939 == _2712;
    assign _943 = _941 & _942;
    assign _947 = _943 & f_tx_last;
    assign _948 = ~ _947;
    assign _939 = _486[61:58];
    always @* begin
        case (_939)
        0:
            _1050 = _948;
        1:
            _1050 = _953;
        2:
            _1050 = _957;
        3:
            _1050 = _961;
        4:
            _1050 = f_tx_empty;
        5:
            _1050 = _965;
        6:
            _1050 = f_flag6;
        7:
            _1050 = _1010;
        8:
            _1050 = _1015;
        9:
            _1050 = _1018;
        10:
            _1050 = _1021;
        11:
            _1050 = _1024;
        12:
            _1050 = _1029;
        13:
            _1050 = _1032;
        14:
            _1050 = _1046;
        default:
            _1050 = _1049;
        endcase
    end
    assign _1051 = _1050 ^ _942;
    assign _4886 = _4868 & _1051;
    assign _4888 = _4886 | _4887;
    assign _4890 = _4888 | _4889;
    assign _4892 = _4890 | _4891;
    assign _4907 = _4892 ? _4906 : _4899;
    assign _4908 = _4907 == f_pf_loc;
    assign _4909 = ~ _4908;
    assign _4885 = ~ f_pf_on;
    assign _4910 = _4885 | _4909;
    assign _4880 = _4879 == _591;
    assign _4881 = ~ _4880;
    assign _4882 = f_valid3 & _4881;
    assign _4875 = _4874 == _591;
    assign _4876 = ~ _4875;
    assign _4877 = f_valid2 & _4876;
    assign _4870 = _4869 == _591;
    assign _4871 = ~ _4870;
    assign _4872 = f_valid1 & _4871;
    assign _4879 = _1126[110:105];
    assign _4874 = _1120[110:105];
    assign _4869 = _1114[110:105];
    assign _1470 = f_chgmask2 & f_multi_eff;
    assign _1472 = _1470 == _1784;
    assign _1463 = _1415 == _1544;
    assign _1459 = _1415 == _1673;
    assign _1460 = _1459 & _1440;
    assign _1457 = _1328 == _1411;
    assign _1461 = _1457 | _1460;
    assign _1464 = _1327 ? _1463 : _1461;
    assign _1454 = _1084[3:0];
    assign _1456 = _1454 == _2712;
    assign _1465 = _1456 | _1464;
    assign _1452 = _1415 == _1544;
    assign _1448 = _1415 == _1673;
    assign _1449 = _1448 & _1440;
    assign _1446 = _1328 == _1411;
    assign _1450 = _1446 | _1449;
    assign _1453 = _1327 ? _1452 : _1450;
    assign _1444 = _1395 == _1544;
    assign _1439 = { _1562,
                     f_adjage2 };
    assign _1440 = _1325 < _1439;
    assign _1434 = _1395 == _1673;
    assign _1441 = _1434 & _1440;
    assign _1432 = _1328 == _1392;
    assign _1442 = _1432 | _1441;
    assign _1445 = _1327 ? _1444 : _1442;
    assign _1431 = _1120[104:103];
    always @* begin
        case (_1431)
        0:
            _1466 = vdd;
        1:
            _1466 = _1445;
        2:
            _1466 = _1453;
        default:
            _1466 = _1465;
        endcase
    end
    assign _1430 = ~ _1057;
    assign _1467 = _1430 | _1466;
    assign _1423 = _1120[62:62];
    assign _1422 = _1420 == _2712;
    assign _1424 = _1422 & _1423;
    assign _1425 = _1424 & f_tx_last;
    assign _1426 = ~ _1425;
    assign _1420 = _1120[61:58];
    always @* begin
        case (_1420)
        0:
            _1427 = _1426;
        1:
            _1427 = _953;
        2:
            _1427 = _957;
        3:
            _1427 = _961;
        4:
            _1427 = f_tx_empty;
        5:
            _1427 = _965;
        6:
            _1427 = f_flag6;
        7:
            _1427 = _1010;
        8:
            _1427 = _1015;
        9:
            _1427 = _1018;
        10:
            _1427 = _1021;
        11:
            _1427 = _1024;
        12:
            _1427 = _1029;
        13:
            _1427 = _1032;
        14:
            _1427 = _1046;
        default:
            _1427 = _1049;
        endcase
    end
    assign _1428 = _1427 ^ _1423;
    assign _1415 = _1120[57:42];
    assign _1417 = _1415 == _1544;
    assign _1405 = f_shadow2[89:74];
    assign _1403 = _382[89:74];
    assign _1402 = _478[89:74];
    assign _1400 = f_beat_r == _3307;
    assign _1401 = f_in_fetch & _1400;
    assign _1404 = _1401 ? _1403 : _1402;
    assign _1406 = _535 ? _1405 : _1404;
    assign _1407 = { gnd,
                     _1406 };
    assign _1408 = _1407 + _1388;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1411 <= _1628;
        else
            _1411 <= _1408;
    end
    assign _1412 = _1411 < _1328;
    assign _1413 = ~ _1412;
    assign _1395 = _1120[41:26];
    assign _1397 = _1395 == _1673;
    assign _1388 = { _1605,
                     _1387 };
    assign _1338 = f_shadow2[73:58];
    assign _1333 = _382[73:58];
    assign _1332 = _478[73:58];
    assign _1330 = f_beat_r == _3307;
    assign _1331 = f_in_fetch & _1330;
    assign _1334 = _1331 ? _1333 : _1332;
    assign _1339 = _535 ? _1338 : _1334;
    assign _1340 = { gnd,
                     _1339 };
    assign _1389 = _1340 + _1388;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1392 <= _1628;
        else
            _1392 <= _1389;
    end
    assign _1328 = { gnd,
                     _1325 };
    assign _1393 = _1328 < _1392;
    assign _1394 = ~ _1393;
    assign _1398 = _1394 | _1397;
    assign _1414 = _1398 & _1413;
    assign _1324 = _1120[25:24];
    always @* begin
        case (_1324)
        0:
            _1325 = f_clk0;
        1:
            _1325 = _519;
        2:
            _1325 = _522;
        default:
            _1325 = _522;
        endcase
    end
    assign _1327 = _1325 == _1544;
    assign _1418 = _1327 ? _1417 : _1414;
    assign _1318 = f_changed_all & f_chgmask2;
    assign _1320 = _1318 == _1784;
    assign _1321 = ~ _1320;
    assign _1317 = f_chgmask2 == _1784;
    assign _1322 = _1317 | _1321;
    assign _1311 = _1120[7:0];
    assign _1309 = _1120[15:8];
    assign _1310 = f_pins_s ^ _1309;
    assign _1312 = _1310 & _1311;
    assign _1314 = _1312 == _1784;
    assign _1315 = f_valid2 & _1314;
    assign _1323 = _1315 & _1322;
    assign _1419 = _1323 & _1418;
    assign _1429 = _1419 & _1428;
    assign _1468 = _1429 & _1467;
    assign _1469 = f_in_eval & _1468;
    assign _1473 = _1469 & _1472;
    assign f_fire2 = _1473 & _1141;
    assign _1477 = f_fire2 ? _1776 : _3508;
    assign _1140 = f_policy == _1775;
    assign f_valid3 = _1126[111:111];
    assign _1130 = f_valid3 ? f_chgmask3 : _1784;
    assign f_valid2 = _1120[111:111];
    assign _1124 = f_valid2 ? f_chgmask2 : _1784;
    assign _1118 = f_valid1 ? f_chgmask1 : _1784;
    assign _1112 = f_valid0 ? f_chgmask0 : _1784;
    assign _1113 = f_watch | _1112;
    assign _1119 = _1113 | _1118;
    assign _1125 = _1119 | _1124;
    assign f_relevant = _1125 | _1130;
    assign _1132 = f_multi_eff & f_relevant;
    assign _1134 = _1132 == _1784;
    assign _1135 = ~ _1134;
    assign f_amb_now = f_in_eval & _1135;
    assign _1137 = ~ f_amb_now;
    assign _1141 = _1137 | _1140;
    assign _1104 = f_changed & f_chg_now;
    assign _4917 = f_changed & f_chg_now;
    assign _4918 = _1103 | _4917;
    assign _4914 = _419 == _1776;
    assign _4916 = _4914 ? _1784 : _1103;
    assign _4913 = _419 == _1775;
    assign _4919 = _4913 ? _4918 : _4916;
    assign _4921 = _3362 ? _1784 : _4919;
    assign _145 = _4921;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1103 <= _1784;
        else
            _1103 <= _145;
    end
    assign f_multi_eff = _1103 | _1104;
    assign _1304 = f_chgmask1 & f_multi_eff;
    assign _1306 = _1304 == _1784;
    assign _1297 = _1249 == _1544;
    assign _1293 = _1249 == _1673;
    assign _1294 = _1293 & _1274;
    assign _1291 = _1162 == _1245;
    assign _1295 = _1291 | _1294;
    assign _1298 = _1161 ? _1297 : _1295;
    assign _1082 = 16'b1010110011100001;
    assign _4926 = _1084[10:10];
    assign _4925 = _1084[12:12];
    assign _4927 = _4925 ^ _4926;
    assign _4924 = _1084[13:13];
    assign _4928 = _4924 ^ _4927;
    assign _4923 = _1084[15:15];
    assign _4929 = _4923 ^ _4928;
    assign _4922 = _1084[14:0];
    assign _4930 = { _4922,
                     _4929 };
    assign _146 = _4930;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1084 <= _1082;
        else
            _1084 <= _146;
    end
    assign _1288 = _1084[3:0];
    assign _1290 = _1288 == _2712;
    assign _1299 = _1290 | _1298;
    assign _1286 = _1249 == _1544;
    assign _1282 = _1249 == _1673;
    assign _1283 = _1282 & _1274;
    assign _1280 = _1162 == _1245;
    assign _1284 = _1280 | _1283;
    assign _1287 = _1161 ? _1286 : _1284;
    assign _1278 = _1229 == _1544;
    assign _1273 = { _1562,
                     f_adjage1 };
    assign _1274 = _1159 < _1273;
    assign _1268 = _1229 == _1673;
    assign _1275 = _1268 & _1274;
    assign _1266 = _1162 == _1226;
    assign _1276 = _1266 | _1275;
    assign _1279 = _1161 ? _1278 : _1276;
    assign _1265 = _1114[104:103];
    always @* begin
        case (_1265)
        0:
            _1300 = vdd;
        1:
            _1300 = _1279;
        2:
            _1300 = _1287;
        default:
            _1300 = _1299;
        endcase
    end
    assign _4931 = _1693[1:0];
    assign _4932 = _3362 ? _4931 : _1055;
    assign _147 = _4932;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1055 <= _3483;
        else
            _1055 <= _147;
    end
    assign _1057 = _1055 == _1776;
    assign _1264 = ~ _1057;
    assign _1301 = _1264 | _1300;
    assign _4936 = _4577 ? _3366 : _4934;
    assign _4934 = _4543 ? _3366 : _1049;
    assign _4937 = _2102 ? _4936 : _4934;
    assign _4939 = _4529 ? _1547 : _4937;
    assign _4941 = _4255 ? _1547 : _4939;
    assign _148 = _4941;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1049 <= _1547;
        else
            _1049 <= _148;
    end
    assign _5445 = _4960[7:0];
    assign _5446 = _5445 == _5244;
    assign _5411 = _4960[7:0];
    assign _5412 = _5411 + _5244;
    assign _5413 = { _1784,
                     _5412 };
    assign _5407 = 16'b1010000000000001;
    assign _5405 = _5399[15:1];
    assign _5406 = { _1547,
                     _5405 };
    assign _5408 = _5406 ^ _5407;
    assign _5402 = _5399[15:1];
    assign _5403 = { _1547,
                     _5402 };
    assign _5395 = _5389[15:1];
    assign _5396 = { _1547,
                     _5395 };
    assign _5398 = _5396 ^ _5407;
    assign _5392 = _5389[15:1];
    assign _5393 = { _1547,
                     _5392 };
    assign _5385 = _5379[15:1];
    assign _5386 = { _1547,
                     _5385 };
    assign _5388 = _5386 ^ _5407;
    assign _5382 = _5379[15:1];
    assign _5383 = { _1547,
                     _5382 };
    assign _5375 = _5369[15:1];
    assign _5376 = { _1547,
                     _5375 };
    assign _5378 = _5376 ^ _5407;
    assign _5372 = _5369[15:1];
    assign _5373 = { _1547,
                     _5372 };
    assign _5365 = _5359[15:1];
    assign _5366 = { _1547,
                     _5365 };
    assign _5368 = _5366 ^ _5407;
    assign _5362 = _5359[15:1];
    assign _5363 = { _1547,
                     _5362 };
    assign _5355 = _5349[15:1];
    assign _5356 = { _1547,
                     _5355 };
    assign _5358 = _5356 ^ _5407;
    assign _5352 = _5349[15:1];
    assign _5353 = { _1547,
                     _5352 };
    assign _5345 = _5339[15:1];
    assign _5346 = { _1547,
                     _5345 };
    assign _5348 = _5346 ^ _5407;
    assign _5342 = _5339[15:1];
    assign _5343 = { _1547,
                     _5342 };
    assign _5335 = _5329[15:1];
    assign _5336 = { _1547,
                     _5335 };
    assign _5338 = _5336 ^ _5407;
    assign _5332 = _5329[15:1];
    assign _5333 = { _1547,
                     _5332 };
    assign _5328 = { _1784,
                     _5244 };
    assign _5329 = _4960 ^ _5328;
    assign _5330 = _5329[0:0];
    assign _5339 = _5330 ? _5338 : _5333;
    assign _5340 = _5339[0:0];
    assign _5349 = _5340 ? _5348 : _5343;
    assign _5350 = _5349[0:0];
    assign _5359 = _5350 ? _5358 : _5353;
    assign _5360 = _5359[0:0];
    assign _5369 = _5360 ? _5368 : _5363;
    assign _5370 = _5369[0:0];
    assign _5379 = _5370 ? _5378 : _5373;
    assign _5380 = _5379[0:0];
    assign _5389 = _5380 ? _5388 : _5383;
    assign _5390 = _5389[0:0];
    assign _5399 = _5390 ? _5398 : _5393;
    assign _5400 = _5399[0:0];
    assign _5409 = _5400 ? _5408 : _5403;
    assign _5323 = 8'b00000111;
    assign _5320 = _5315[6:0];
    assign _5322 = { _5320,
                     _1547 };
    assign _5324 = _5322 ^ _5323;
    assign _5317 = _5315[6:0];
    assign _5319 = { _5317,
                     _1547 };
    assign _5310 = _5305[6:0];
    assign _5312 = { _5310,
                     _1547 };
    assign _5314 = _5312 ^ _5323;
    assign _5307 = _5305[6:0];
    assign _5309 = { _5307,
                     _1547 };
    assign _5300 = _5295[6:0];
    assign _5302 = { _5300,
                     _1547 };
    assign _5304 = _5302 ^ _5323;
    assign _5297 = _5295[6:0];
    assign _5299 = { _5297,
                     _1547 };
    assign _5290 = _5285[6:0];
    assign _5292 = { _5290,
                     _1547 };
    assign _5294 = _5292 ^ _5323;
    assign _5287 = _5285[6:0];
    assign _5289 = { _5287,
                     _1547 };
    assign _5280 = _5275[6:0];
    assign _5282 = { _5280,
                     _1547 };
    assign _5284 = _5282 ^ _5323;
    assign _5277 = _5275[6:0];
    assign _5279 = { _5277,
                     _1547 };
    assign _5270 = _5265[6:0];
    assign _5272 = { _5270,
                     _1547 };
    assign _5274 = _5272 ^ _5323;
    assign _5267 = _5265[6:0];
    assign _5269 = { _5267,
                     _1547 };
    assign _5260 = _5255[6:0];
    assign _5262 = { _5260,
                     _1547 };
    assign _5264 = _5262 ^ _5323;
    assign _5257 = _5255[6:0];
    assign _5259 = { _5257,
                     _1547 };
    assign _5250 = _5245[6:0];
    assign _5252 = { _5250,
                     _1547 };
    assign _5254 = _5252 ^ _5323;
    assign _5247 = _5245[6:0];
    assign _5249 = { _5247,
                     _1547 };
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5243 <= _1784;
        else
            _5243 <= _5240;
    end
    assign _4963 = _1035[2:2];
    assign _5244 = _4963 ? _5243 : f_eng_d;
    assign _4962 = _4960[7:0];
    assign _5245 = _4962 ^ _5244;
    assign _5246 = _5245[7:7];
    assign _5255 = _5246 ? _5254 : _5249;
    assign _5256 = _5255[7:7];
    assign _5265 = _5256 ? _5264 : _5259;
    assign _5266 = _5265[7:7];
    assign _5275 = _5266 ? _5274 : _5269;
    assign _5276 = _5275[7:7];
    assign _5285 = _5276 ? _5284 : _5279;
    assign _5286 = _5285[7:7];
    assign _5295 = _5286 ? _5294 : _5289;
    assign _5296 = _5295[7:7];
    assign _5305 = _5296 ? _5304 : _5299;
    assign _5306 = _5305[7:7];
    assign _5315 = _5306 ? _5314 : _5309;
    assign _5316 = _5315[7:7];
    assign _5325 = _5316 ? _5324 : _5319;
    assign _5326 = { _1784,
                     _5325 };
    assign _4956 = _4942 == _1776;
    assign _4959 = _4956 ? _1544 : _1673;
    assign _5417 = _4942 == _3483;
    assign _5419 = _5417 ? _1673 : _4959;
    assign _5415 = _4951 ? _5414 : _4198;
    assign _5420 = _4945 ? _5419 : _5415;
    assign _149 = _5420;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4198 <= _1673;
        else
            _4198 <= _149;
    end
    assign _5436 = _4951 ? _1547 : _4954;
    assign _5432 = f_w_rx_pin[2:2];
    assign _5430 = f_w_rx_op == _3483;
    assign _5431 = _1690 & _5430;
    assign _5433 = _5431 & _5432;
    assign _5428 = _5427 | _276;
    assign _5434 = _5428 | _5433;
    assign _5438 = _5434 ? _3366 : _5436;
    assign _5440 = _4945 ? _1547 : _5438;
    assign _150 = _5440;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4954 <= _1547;
        else
            _4954 <= _150;
    end
    assign _4960 = _4954 ? _4959 : _4198;
    always @* begin
        case (_4942)
        0:
            _5414 = _4960;
        1:
            _5414 = _5326;
        2:
            _5414 = _5409;
        default:
            _5414 = _5413;
        endcase
    end
    assign _5444 = _5414 == _1673;
    assign _5442 = _4942 == _3508;
    assign _5447 = _5442 ? _5446 : _5444;
    assign _4947 = f_act_en & _4390;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4950 <= _1547;
        else
            _4950 <= _4947;
    end
    assign _4946 = _1035[2:2];
    assign _4951 = _4946 ? _4950 : f_eng_push;
    assign _5448 = _4951 ? _5447 : _1045;
    assign _4942 = _1035[1:0];
    assign _4944 = _4942 == _3483;
    assign _4945 = _3362 | _4944;
    assign _5450 = _4945 ? _1547 : _5448;
    assign _151 = _5450;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1045 <= _1547;
        else
            _1045 <= _151;
    end
    assign _5465 = _5457 ^ _5464;
    assign _5473 = _5465 & _5472;
    assign _5475 = _5473 == _1673;
    assign _5452 = ~ _5451;
    assign _5476 = _5452 & _5475;
    assign _5478 = _5476 ? _3366 : _1042;
    assign _5479 = _2116 ? _5478 : _1042;
    assign _5480 = _4577 ? _1042 : _5479;
    assign _5481 = _2102 ? _5480 : _1042;
    assign _5483 = _4529 ? _1547 : _5481;
    assign _5485 = _4255 ? _1547 : _5483;
    assign _152 = _5485;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1042 <= _1547;
        else
            _1042 <= _152;
    end
    assign _5489 = _1759[2:0];
    assign _5486 = _1840[3:0];
    assign _5488 = _5486 == _2636;
    assign _5490 = _5488 ? _5489 : _1035;
    assign _5491 = _4455 ? _5490 : _1035;
    assign _153 = _5491;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1035 <= _1555;
        else
            _1035 <= _153;
    end
    assign _1036 = _1035[1:0];
    assign _1038 = _1036 == _3483;
    assign _1039 = ~ _1038;
    assign _1046 = _1039 ? _1045 : _1042;
    assign _5499 = _354[1:1];
    assign _5500 = ~ _5499;
    assign _5495 = _1840[4:0];
    assign _5497 = _5495 == _3183;
    assign _5492 = _1840[5:5];
    assign _5494 = _5492 == _3366;
    assign _5498 = _5494 & _5497;
    assign _5501 = _5498 & _5500;
    assign _5502 = _5501 ? _1759 : _5471;
    assign _5503 = _4693 ? _5502 : _5471;
    assign _154 = _5503;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5471 <= _1784;
        else
            _5471 <= _154;
    end
    assign _5511 = _354[1:1];
    assign _5512 = ~ _5511;
    assign _5507 = _1840[4:0];
    assign _5509 = _5507 == _3189;
    assign _5504 = _1840[5:5];
    assign _5506 = _5504 == _3366;
    assign _5510 = _5506 & _5509;
    assign _5513 = _5510 & _5512;
    assign _5514 = _5513 ? _1759 : _5468;
    assign _5515 = _4693 ? _5514 : _5468;
    assign _155 = _5515;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5468 <= _1784;
        else
            _5468 <= _155;
    end
    assign _5472 = { _5468,
                     _5471 };
    assign _5523 = _354[1:1];
    assign _5524 = ~ _5523;
    assign _5519 = _1840[4:0];
    assign _5521 = _5519 == _3171;
    assign _5516 = _1840[5:5];
    assign _5518 = _5516 == _3366;
    assign _5522 = _5518 & _5521;
    assign _5525 = _5522 & _5524;
    assign _5526 = _5525 ? _1759 : _5463;
    assign _5527 = _4693 ? _5526 : _5463;
    assign _156 = _5527;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5463 <= _1784;
        else
            _5463 <= _156;
    end
    assign _5535 = _354[1:1];
    assign _5536 = ~ _5535;
    assign _5531 = _1840[4:0];
    assign _5533 = _5531 == _3177;
    assign _5528 = _1840[5:5];
    assign _5530 = _5528 == _3366;
    assign _5534 = _5530 & _5533;
    assign _5537 = _5534 & _5536;
    assign _5538 = _5537 ? _1759 : _5460;
    assign _5539 = _4693 ? _5538 : _5460;
    assign _157 = _5539;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5460 <= _1784;
        else
            _5460 <= _157;
    end
    assign _5464 = { _5460,
                     _5463 };
    assign _5578 = g_crc_0[31:16];
    assign _5579 = _5578 ^ _5464;
    assign _5580 = _5579 & _5472;
    assign _5582 = _5580 == _1673;
    assign _5553 = _4568 == _5552;
    assign _5554 = ~ _5553;
    assign _5556 = _5546 ? _5555 : g_crc_bad;
    assign _5557 = _2116 ? _5556 : g_crc_bad;
    assign _5558 = _4577 ? g_crc_bad : _5557;
    assign _5559 = _2102 ? _5558 : g_crc_bad;
    assign _5561 = _4529 ? _1547 : _5559;
    assign _158 = _5561;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_crc_bad <= _1547;
        else
            g_crc_bad <= _158;
    end
    assign _5555 = g_crc_bad | _5554;
    assign _5572 = ~ _5555;
    assign _5570 = 6'b000001;
    assign _5571 = g_left_0 == _5570;
    assign _5573 = _5571 ? _5572 : _1032;
    assign _5574 = _5546 ? _5573 : _1032;
    assign _5575 = _2116 ? _5574 : _1032;
    assign _5576 = _4577 ? _1032 : _5575;
    assign _5577 = _2102 ? _5576 : _1032;
    assign _5565 = ~ _4255;
    assign _5563 = ~ _4529;
    assign _5562 = g_rx_push & _5451;
    assign _5564 = _5562 & _5563;
    assign _5566 = _5564 & _5565;
    assign _159 = _5566;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_resid_chk <= _1547;
        else
            g_resid_chk <= _159;
    end
    assign _5583 = g_resid_chk ? _5582 : _5577;
    assign _5585 = _4529 ? _1547 : _5583;
    assign _5587 = _4255 ? _1547 : _5585;
    assign _160 = _5587;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1032 <= _1547;
        else
            _1032 <= _160;
    end
    assign _5591 = _4520 ? _3366 : _5589;
    assign _5589 = _4486 ? _3366 : _1024;
    assign _5592 = _2475 ? _5591 : _5589;
    assign _5594 = _4472 ? _1547 : _5592;
    assign _5596 = _4213 ? _1547 : _5594;
    assign _161 = _5596;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1024 <= _1547;
        else
            _1024 <= _161;
    end
    assign _5611 = _5603 ^ _5610;
    assign _5619 = _5611 & _5618;
    assign _5621 = _5619 == _1673;
    assign _5598 = ~ _5597;
    assign _5622 = _5598 & _5621;
    assign _5624 = _5622 ? _3366 : _1021;
    assign _5625 = _2489 ? _5624 : _1021;
    assign _5626 = _4520 ? _1021 : _5625;
    assign _5627 = _2475 ? _5626 : _1021;
    assign _5629 = _4472 ? _1547 : _5627;
    assign _5631 = _4213 ? _1547 : _5629;
    assign _162 = _5631;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1021 <= _1547;
        else
            _1021 <= _162;
    end
    assign _5639 = _354[0:0];
    assign _5640 = ~ _5639;
    assign _5635 = _1840[4:0];
    assign _5637 = _5635 == _3183;
    assign _5632 = _1840[5:5];
    assign _5634 = _5632 == _1547;
    assign _5638 = _5634 & _5637;
    assign _5641 = _5638 & _5640;
    assign _5642 = _5641 ? _1759 : _5617;
    assign _5643 = _4693 ? _5642 : _5617;
    assign _163 = _5643;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5617 <= _1784;
        else
            _5617 <= _163;
    end
    assign _5651 = _354[0:0];
    assign _5652 = ~ _5651;
    assign _5647 = _1840[4:0];
    assign _5649 = _5647 == _3189;
    assign _5644 = _1840[5:5];
    assign _5646 = _5644 == _1547;
    assign _5650 = _5646 & _5649;
    assign _5653 = _5650 & _5652;
    assign _5654 = _5653 ? _1759 : _5614;
    assign _5655 = _4693 ? _5654 : _5614;
    assign _164 = _5655;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5614 <= _1784;
        else
            _5614 <= _164;
    end
    assign _5618 = { _5614,
                     _5617 };
    assign _5663 = _354[0:0];
    assign _5664 = ~ _5663;
    assign _5659 = _1840[4:0];
    assign _5661 = _5659 == _3171;
    assign _5656 = _1840[5:5];
    assign _5658 = _5656 == _1547;
    assign _5662 = _5658 & _5661;
    assign _5665 = _5662 & _5664;
    assign _5666 = _5665 ? _1759 : _5609;
    assign _5667 = _4693 ? _5666 : _5609;
    assign _165 = _5667;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5609 <= _1784;
        else
            _5609 <= _165;
    end
    assign _5675 = _354[0:0];
    assign _5676 = ~ _5675;
    assign _5671 = _1840[4:0];
    assign _5673 = _5671 == _3177;
    assign _5668 = _1840[5:5];
    assign _5670 = _5668 == _1547;
    assign _5674 = _5670 & _5673;
    assign _5677 = _5674 & _5676;
    assign _5678 = _5677 ? _1759 : _5606;
    assign _5679 = _4693 ? _5678 : _5606;
    assign _166 = _5679;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5606 <= _1784;
        else
            _5606 <= _166;
    end
    assign _5610 = { _5606,
                     _5609 };
    assign _5718 = g_crc[31:16];
    assign _5719 = _5718 ^ _5610;
    assign _5720 = _5719 & _5618;
    assign _5722 = _5720 == _1673;
    assign _5693 = _4511 == _5692;
    assign _5694 = ~ _5693;
    assign _5696 = _5686 ? _5695 : g_crc_bad_0;
    assign _5697 = _2489 ? _5696 : g_crc_bad_0;
    assign _5698 = _4520 ? g_crc_bad_0 : _5697;
    assign _5699 = _2475 ? _5698 : g_crc_bad_0;
    assign _5701 = _4472 ? _1547 : _5699;
    assign _167 = _5701;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_crc_bad_0 <= _1547;
        else
            g_crc_bad_0 <= _167;
    end
    assign _5695 = g_crc_bad_0 | _5694;
    assign _5712 = ~ _5695;
    assign _5711 = g_left == _5570;
    assign _5713 = _5711 ? _5712 : _1018;
    assign _5714 = _5686 ? _5713 : _1018;
    assign _5715 = _2489 ? _5714 : _1018;
    assign _5716 = _4520 ? _1018 : _5715;
    assign _5717 = _2475 ? _5716 : _1018;
    assign _5705 = ~ _4213;
    assign _5703 = ~ _4472;
    assign _5702 = g_rx_push_0 & _5597;
    assign _5704 = _5702 & _5703;
    assign _5706 = _5704 & _5705;
    assign _168 = _5706;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_resid_chk_0 <= _1547;
        else
            g_resid_chk_0 <= _168;
    end
    assign _5723 = g_resid_chk_0 ? _5722 : _5717;
    assign _5725 = _4472 ? _1547 : _5723;
    assign _5727 = _4213 ? _1547 : _5725;
    assign _169 = _5727;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1018 <= _1547;
        else
            _1018 <= _169;
    end
    assign _5729 = _4350 == _2687;
    assign _5730 = _5729 ? _1759 : _1008;
    assign _5731 = _4348 ? _5730 : _1008;
    assign _170 = _5731;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1008 <= _1784;
        else
            _1008 <= _170;
    end
    assign _1009 = _1008[6:0];
    assign _1005 = f_rx_sr[7:1];
    assign _1010 = _1005 == _1009;
    assign _1001 = _987[7:7];
    assign _999 = _987[6:6];
    assign _997 = _987[5:5];
    assign _995 = _987[4:4];
    assign _993 = _987[3:3];
    assign _991 = _987[2:2];
    assign _989 = _987[1:1];
    assign _5746 = f_w_rx_op == _1776;
    assign _5744 = f_w_rx_op == _1775;
    assign _5747 = _5744 | _5746;
    assign _5748 = _1690 & _5747;
    assign _5824 = _5748 ? _5823 : _1784;
    assign _5826 = _5742 ? _1784 : _5824;
    assign _171 = _5826;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _987 <= _1784;
        else
            _987 <= _171;
    end
    assign _988 = _987[0:0];
    assign _990 = _988 ^ _989;
    assign _992 = _990 ^ _991;
    assign _994 = _992 ^ _993;
    assign _996 = _994 ^ _995;
    assign _998 = _996 ^ _997;
    assign _1000 = _998 ^ _999;
    assign _1002 = _1000 ^ _1001;
    assign _5738 = f_w_rx_pin[1:1];
    assign _5737 = f_w_rx_op == _3508;
    assign _5739 = _5737 & _5738;
    assign _5734 = f_w_rx_pin[2:2];
    assign _5733 = f_w_rx_op == _3483;
    assign _5735 = _5733 & _5734;
    assign _5740 = _5735 | _5739;
    assign _5741 = _1690 & _5740;
    assign _5742 = _3362 | _5741;
    assign _5828 = _5742 ? _1547 : _1003;
    assign _172 = _5828;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _984 <= _1547;
        else
            _984 <= _172;
    end
    assign _1003 = _984 ^ _1002;
    assign _980 = f_rx_sr[7:7];
    assign _978 = f_rx_sr[6:6];
    assign _976 = f_rx_sr[5:5];
    assign _974 = f_rx_sr[4:4];
    assign _972 = f_rx_sr[3:3];
    assign _970 = f_rx_sr[2:2];
    assign _968 = f_rx_sr[1:1];
    assign _967 = f_rx_sr[0:0];
    assign _969 = _967 ^ _968;
    assign _971 = _969 ^ _970;
    assign _973 = _971 ^ _972;
    assign _975 = _973 ^ _974;
    assign _977 = _975 ^ _976;
    assign _979 = _977 ^ _978;
    assign _981 = _979 ^ _980;
    assign _966 = _461[3:3];
    assign f_flag6 = _966 ? _1003 : _981;
    assign _5867 = f_rx_used + _5570;
    assign _5865 = f_rx_used - _5570;
    assign _5868 = _3050 ? _5867 : _5865;
    assign _5861 = f_rx_rc - _5570;
    assign _5862 = _3069 ? _5861 : f_rx_rc;
    assign _5857 = ~ _276;
    assign _5850 = ~ f_eng_push;
    assign _5851 = _5427 & _5850;
    assign _5839 = _5427 & f_eng_push;
    assign _5838 = _5837 | _5427;
    assign _5840 = _4310 ? _5839 : _5838;
    assign _5833 = ~ _4310;
    assign _5834 = _5833 & _5427;
    assign _5841 = f_eng_wait ? _5840 : _5834;
    assign _5830 = ~ f_eng_push;
    assign _5829 = ~ f_eng_wait;
    assign _5831 = _5829 & _5830;
    assign _5832 = _276 | _5831;
    assign _5843 = _5832 ? _1547 : _5841;
    assign _173 = _5843;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5837 <= _1547;
        else
            _5837 <= _173;
    end
    assign _5852 = _5837 | _5851;
    assign _5849 = f_eng_wait & _4310;
    assign _5853 = _5849 & _5852;
    assign _5846 = ~ f_eng_push;
    assign _5847 = _5846 | _4310;
    assign _5423 = f_w_rx_pin[1:1];
    assign _5421 = ~ f_entry_now;
    assign _5422 = _4288 & _5421;
    assign _5424 = _5422 & _5423;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5427 <= _1547;
        else
            _5427 <= _5424;
    end
    assign _5844 = ~ f_eng_wait;
    assign _5845 = _5844 & _5427;
    assign _5848 = _5845 & _5847;
    assign _5854 = _5848 | _5853;
    assign _174 = _5854;
    assign _5858 = _174 & _5857;
    assign _5856 = ~ _5855;
    assign _5859 = _5856 | _5858;
    assign _5870 = _5859 ? _5869 : _5862;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5873 <= _8528;
        else
            _5873 <= _5870;
    end
    assign f_rx_rc = _5873;
    assign _3067 = f_rx_rc == _8528;
    assign _3068 = ~ _3067;
    assign _5875 = _1743 == _3319;
    assign _4805 = _1730 & _1735;
    assign _4806 = _4805 & _1740;
    assign _5876 = _4806 & _5875;
    assign _5879 = _5876 ? _3366 : _1547;
    assign _176 = _5879;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3065 <= _1547;
        else
            _3065 <= _176;
    end
    assign _3069 = _3065 & _3068;
    assign _3049 = ~ _276;
    assign _3047 = ~ _965;
    assign _5886 = ~ _5885;
    assign _5882 = f_eng_wait | f_eng_push;
    assign _5880 = _4241 | _4244;
    assign _5881 = _4205 | _5880;
    assign _5883 = _5881 | _5882;
    assign _5887 = _5883 & _5886;
    assign f_rx_push = _5887;
    assign _3048 = f_rx_push & _3047;
    assign _3050 = _3048 & _3049;
    assign _5863 = _3050 ^ _3069;
    assign _5869 = _5863 ? _5868 : f_rx_used;
    assign _5888 = _276 ? _5862 : _5869;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5891 <= _8528;
        else
            _5891 <= _5888;
    end
    assign f_rx_used = _5891;
    assign _965 = f_rx_used == _3503;
    assign _961 = f_rx_sr[0:0];
    assign _5911 = f_tx_sr[7:1];
    assign _5912 = { vdd,
                     _5911 };
    assign _5907 = f_tx_sr[7:4];
    assign _5908 = { _2636,
                     _5907 };
    assign _5904 = f_tx_sr[7:2];
    assign _5905 = { _3508,
                     _5904 };
    assign _5901 = f_tx_sr[7:1];
    assign _5902 = { vdd,
                     _5901 };
    assign _3434 = f_w_rx_pin[1:0];
    assign _3427 = f_w_rx_op == _3483;
    assign _3435 = _3427 ? _3434 : _3483;
    always @* begin
        case (_3435)
        0:
            _5910 = _5902;
        1:
            _5910 = _5905;
        2:
            _5910 = _5908;
        default:
            _5910 = _1782;
        endcase
    end
    assign _5913 = f_entry_now ? _5912 : _5910;
    assign _5899 = _5240[7:7];
    assign _5898 = _5240[6:6];
    assign _5897 = _5240[5:5];
    assign _5896 = _5240[4:4];
    assign _5895 = _5240[3:3];
    assign _5894 = _5240[2:2];
    assign _5893 = _5240[1:1];
    assign _5892 = _5240[0:0];
    assign _5900 = { _5892,
                     _5893,
                     _5894,
                     _5895,
                     _5896,
                     _5897,
                     _5898,
                     _5899 };
    assign _5240 = f_tx_empty ? _1782 : _5238;
    always @* begin
        case (f_a_tx_op)
        0:
            _5914 = f_tx_sr;
        1:
            _5914 = _5240;
        2:
            _5914 = _5900;
        default:
            _5914 = _5913;
        endcase
    end
    assign _5915 = f_act_en ? _5914 : f_tx_sr;
    assign _179 = _5915;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tx_sr <= _1784;
        else
            f_tx_sr <= _179;
    end
    assign _957 = f_tx_sr[0:0];
    assign _5916 = 8'b00001000;
    assign _5920 = _4350 == _2636;
    assign _5921 = _5920 ? _1759 : _5918;
    assign _5922 = _4348 ? _5921 : _5918;
    assign _180 = _5922;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5918 <= _5916;
        else
            _5918 <= _180;
    end
    assign _5943 = _951 + _3436;
    assign _5927 = _4350 == _2642;
    assign _5928 = _5927 ? _1759 : _5925;
    assign _5929 = _4348 ? _5928 : _5925;
    assign _181 = _5929;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5925 <= _5323;
        else
            _5925 <= _181;
    end
    assign _5941 = _1693[7:7];
    assign _5944 = _5941 ? _5943 : _5925;
    assign _5940 = _951 - _3436;
    assign _5936 = _607[30:29];
    assign _5935 = _567[30:29];
    assign _5937 = _593 ? _5936 : _5935;
    assign _5933 = _1126[99:98];
    assign _5932 = _1120[99:98];
    assign _5931 = _1114[99:98];
    assign _5930 = _486[99:98];
    always @* begin
        case (f_winner)
        0:
            _5934 = _5930;
        1:
            _5934 = _5931;
        2:
            _5934 = _5932;
        default:
            _5934 = _5933;
        endcase
    end
    assign _5938 = f_entry_now ? _5937 : _5934;
    always @* begin
        case (_5938)
        0:
            _5945 = _951;
        1:
            _5945 = _5940;
        2:
            _5945 = _5944;
        default:
            _5945 = _5918;
        endcase
    end
    assign _5946 = f_act_en ? _5945 : _951;
    assign _182 = _5946;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _951 <= _1784;
        else
            _951 <= _182;
    end
    assign _953 = _951 == _1784;
    assign f_tx_head_mark = _5237[8:8];
    assign _5953 = ~ f_tx_empty;
    assign _5955 = _5953 & f_tx_head_mark;
    assign _5950 = f_a_tx_op == _1776;
    assign _5948 = f_a_tx_op == _1775;
    assign _5951 = _5948 | _5950;
    assign _5952 = f_act_en & _5951;
    assign _5956 = _5952 ? _5955 : f_tx_last;
    assign _183 = _5956;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tx_last <= _1547;
        else
            f_tx_last <= _183;
    end
    assign _1257 = _1114[62:62];
    assign _1256 = _1254 == _2712;
    assign _1258 = _1256 & _1257;
    assign _1259 = _1258 & f_tx_last;
    assign _1260 = ~ _1259;
    assign _1254 = _1114[61:58];
    always @* begin
        case (_1254)
        0:
            _1261 = _1260;
        1:
            _1261 = _953;
        2:
            _1261 = _957;
        3:
            _1261 = _961;
        4:
            _1261 = f_tx_empty;
        5:
            _1261 = _965;
        6:
            _1261 = f_flag6;
        7:
            _1261 = _1010;
        8:
            _1261 = _1015;
        9:
            _1261 = _1018;
        10:
            _1261 = _1021;
        11:
            _1261 = _1024;
        12:
            _1261 = _1029;
        13:
            _1261 = _1032;
        14:
            _1261 = _1046;
        default:
            _1261 = _1049;
        endcase
    end
    assign _1262 = _1261 ^ _1257;
    assign _1249 = _1114[57:42];
    assign _1251 = _1249 == _1544;
    assign _1239 = f_shadow1[105:90];
    assign _1237 = _382[105:90];
    assign _1236 = _481[105:90];
    assign _1234 = f_beat_r == _3301;
    assign _1235 = f_in_fetch & _1234;
    assign _1238 = _1235 ? _1237 : _1236;
    assign _1240 = _535 ? _1239 : _1238;
    assign _1241 = { gnd,
                     _1240 };
    assign _1242 = _1241 + _1222;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1245 <= _1628;
        else
            _1245 <= _1242;
    end
    assign _1246 = _1245 < _1162;
    assign _1247 = ~ _1246;
    assign _1229 = _1114[41:26];
    assign _1231 = _1229 == _1673;
    assign _1222 = { _1605,
                     _1221 };
    assign _1172 = f_shadow1[89:74];
    assign _1167 = _382[89:74];
    assign _1166 = _481[89:74];
    assign _1164 = f_beat_r == _3301;
    assign _1165 = f_in_fetch & _1164;
    assign _1168 = _1165 ? _1167 : _1166;
    assign _1173 = _535 ? _1172 : _1168;
    assign _1174 = { gnd,
                     _1173 };
    assign _1223 = _1174 + _1222;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1226 <= _1628;
        else
            _1226 <= _1223;
    end
    assign _1162 = { gnd,
                     _1159 };
    assign _1227 = _1162 < _1226;
    assign _1228 = ~ _1227;
    assign _1232 = _1228 | _1231;
    assign _1248 = _1232 & _1247;
    assign _5988 = { _1562,
                     _5987 };
    assign _5981 = _572 & f_tick;
    assign _5982 = { _8060,
                     _5981 };
    assign _5978 = _522 + _8057;
    assign _5974 = _522 == _1544;
    assign _5975 = ~ _5974;
    assign _5976 = f_tick & _5975;
    assign _5979 = _5976 ? _5978 : _522;
    assign _5971 = f_ent_rst[2:2];
    assign _5972 = f_pre_fix & _5971;
    assign _5983 = _5972 ? _5982 : _5979;
    assign _5966 = f_a_rst[2:2];
    assign _5967 = f_act_en & _5966;
    assign _5989 = _5967 ? _5988 : _5983;
    assign _5991 = _3362 ? _1673 : _5989;
    assign _184 = _5991;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _522 <= _1673;
        else
            _522 <= _184;
    end
    assign _1523 = _1493[0:0];
    assign _1525 = _1523 ? _899 : _1555;
    assign _1520 = _1493[1:1];
    assign _1522 = _1520 ? _865 : _1555;
    assign _1526 = _1522 < _1525;
    assign _1527 = _1526 ? _1525 : _1522;
    assign _1515 = _1493[2:2];
    assign _1517 = _1515 ? _829 : _1555;
    assign _1512 = _1493[3:3];
    assign _1514 = _1512 ? _795 : _1555;
    assign _1518 = _1514 < _1517;
    assign _1519 = _1518 ? _1517 : _1514;
    assign _1528 = _1519 < _1527;
    assign _1529 = _1528 ? _1527 : _1519;
    assign _1505 = _1493[4:4];
    assign _1507 = _1505 ? _757 : _1555;
    assign _1502 = _1493[5:5];
    assign _1504 = _1502 ? _723 : _1555;
    assign _1508 = _1504 < _1507;
    assign _1509 = _1508 ? _1507 : _1504;
    assign _1497 = _1493[6:6];
    assign _1499 = _1497 ? _687 : _1555;
    assign _5992 = f_pf_got[1:0];
    assign _5994 = _5992 == _3508;
    assign _5995 = f_pf_infl & _5994;
    assign _5996 = _5995 ? _382 : f_shadow3;
    assign _185 = _5996;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_shadow3 <= _1862;
        else
            f_shadow3 <= _185;
    end
    assign _1491 = f_pf_infl ? _382 : f_shadow3;
    assign _1492 = _1491[39:32];
    assign _1486 = _382[39:32];
    assign _1485 = _475[39:32];
    assign _1483 = f_beat_r == _3313;
    assign _1484 = f_in_fetch & _1483;
    assign _1487 = _1484 ? _1486 : _1485;
    assign _1493 = _535 ? _1492 : _1487;
    assign _1494 = _1493[7:7];
    assign _1496 = _1494 ? _653 : _1555;
    assign _1500 = _1496 < _1499;
    assign _1501 = _1500 ? _1499 : _1496;
    assign _1510 = _1501 < _1509;
    assign _1511 = _1510 ? _1509 : _1501;
    assign _1530 = _1511 < _1529;
    assign _1531 = _1530 ? _1529 : _1511;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_adjage3 <= _1555;
        else
            f_adjage3 <= _1531;
    end
    assign _1379 = _1349[0:0];
    assign _1381 = _1379 ? _899 : _1555;
    assign _1376 = _1349[1:1];
    assign _1378 = _1376 ? _865 : _1555;
    assign _1382 = _1378 < _1381;
    assign _1383 = _1382 ? _1381 : _1378;
    assign _1371 = _1349[2:2];
    assign _1373 = _1371 ? _829 : _1555;
    assign _1368 = _1349[3:3];
    assign _1370 = _1368 ? _795 : _1555;
    assign _1374 = _1370 < _1373;
    assign _1375 = _1374 ? _1373 : _1370;
    assign _1384 = _1375 < _1383;
    assign _1385 = _1384 ? _1383 : _1375;
    assign _1361 = _1349[4:4];
    assign _1363 = _1361 ? _757 : _1555;
    assign _1358 = _1349[5:5];
    assign _1360 = _1358 ? _723 : _1555;
    assign _1364 = _1360 < _1363;
    assign _1365 = _1364 ? _1363 : _1360;
    assign _1353 = _1349[6:6];
    assign _1355 = _1353 ? _687 : _1555;
    assign _1348 = f_shadow2[55:48];
    assign _1346 = _382[55:48];
    assign _5997 = f_pf_got[1:0];
    assign _5999 = _5997 == _1776;
    assign _6000 = f_pf_infl & _5999;
    assign _6001 = _6000 ? _382 : f_shadow2;
    assign _186 = _6001;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_shadow2 <= _1862;
        else
            f_shadow2 <= _186;
    end
    assign _6004 = f_beat_r == _3307;
    assign _6005 = _6004 ? _382 : _478;
    assign _6006 = _535 ? f_shadow2 : _6005;
    assign _6002 = _419 == _1775;
    assign _6007 = _6002 ? _6006 : _478;
    assign _187 = _6007;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _478 <= _1862;
        else
            _478 <= _187;
    end
    assign _1345 = _478[55:48];
    assign _1343 = f_beat_r == _3307;
    assign _1344 = f_in_fetch & _1343;
    assign _1347 = _1344 ? _1346 : _1345;
    assign _1349 = _535 ? _1348 : _1347;
    assign _1350 = _1349[7:7];
    assign _1352 = _1350 ? _653 : _1555;
    assign _1356 = _1352 < _1355;
    assign _1357 = _1356 ? _1355 : _1352;
    assign _1366 = _1357 < _1365;
    assign _1367 = _1366 ? _1365 : _1357;
    assign _1386 = _1367 < _1385;
    assign _1387 = _1386 ? _1385 : _1367;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_adjage2 <= _1555;
        else
            f_adjage2 <= _1387;
    end
    assign _1213 = _1183[0:0];
    assign _1215 = _1213 ? _899 : _1555;
    assign _1210 = _1183[1:1];
    assign _1212 = _1210 ? _865 : _1555;
    assign _1216 = _1212 < _1215;
    assign _1217 = _1216 ? _1215 : _1212;
    assign _1205 = _1183[2:2];
    assign _1207 = _1205 ? _829 : _1555;
    assign _1202 = _1183[3:3];
    assign _1204 = _1202 ? _795 : _1555;
    assign _1208 = _1204 < _1207;
    assign _1209 = _1208 ? _1207 : _1204;
    assign _1218 = _1209 < _1217;
    assign _1219 = _1218 ? _1217 : _1209;
    assign _1195 = _1183[4:4];
    assign _1197 = _1195 ? _757 : _1555;
    assign _1192 = _1183[5:5];
    assign _1194 = _1192 ? _723 : _1555;
    assign _1198 = _1194 < _1197;
    assign _1199 = _1198 ? _1197 : _1194;
    assign _1187 = _1183[6:6];
    assign _1189 = _1187 ? _687 : _1555;
    assign _1182 = f_shadow1[71:64];
    assign _1180 = _382[71:64];
    assign _6008 = f_pf_got[1:0];
    assign _6010 = _6008 == _1775;
    assign _6011 = f_pf_infl & _6010;
    assign _6012 = _6011 ? _382 : f_shadow1;
    assign _188 = _6012;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_shadow1 <= _1862;
        else
            f_shadow1 <= _188;
    end
    assign _6015 = f_beat_r == _3301;
    assign _6016 = _6015 ? _382 : _481;
    assign _6017 = _535 ? f_shadow1 : _6016;
    assign _6013 = _419 == _1775;
    assign _6018 = _6013 ? _6017 : _481;
    assign _189 = _6018;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _481 <= _1862;
        else
            _481 <= _189;
    end
    assign _1179 = _481[71:64];
    assign _1177 = f_beat_r == _3301;
    assign _1178 = f_in_fetch & _1177;
    assign _1181 = _1178 ? _1180 : _1179;
    assign _1183 = _535 ? _1182 : _1181;
    assign _1184 = _1183[7:7];
    assign _1186 = _1184 ? _653 : _1555;
    assign _1190 = _1186 < _1189;
    assign _1191 = _1190 ? _1189 : _1186;
    assign _1200 = _1191 < _1199;
    assign _1201 = _1200 ? _1199 : _1191;
    assign _1220 = _1201 < _1219;
    assign _1221 = _1220 ? _1219 : _1201;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_adjage1 <= _1555;
        else
            f_adjage1 <= _1221;
    end
    assign _896 = _572 & f_tick;
    assign _897 = { _3483,
                    _896 };
    assign _893 = { _3483,
                    f_tick };
    assign _890 = f_tage0 + _3295;
    assign _6020 = _419 == _1776;
    assign _6022 = _6020 ? _1555 : f_tage0;
    assign _6019 = _419 == _1775;
    assign _6023 = _6019 ? _898 : _6022;
    assign _190 = _6023;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage0 <= _1555;
        else
            f_tage0 <= _190;
    end
    assign _885 = f_tage0 == _3331;
    assign _886 = ~ _885;
    assign _880 = f_changed[0:0];
    assign _887 = _880 & _886;
    assign _888 = _887 & f_tick;
    assign _891 = _888 ? _890 : f_tage0;
    assign _877 = f_changed[0:0];
    assign _878 = ~ _877;
    assign _876 = f_chg_now[0:0];
    assign _879 = _876 & _878;
    assign _894 = _879 ? _893 : _891;
    assign _873 = f_changed[0:0];
    assign _872 = f_chg_now[0:0];
    assign _874 = _872 | _873;
    assign _875 = f_pre_fix & _874;
    assign _898 = _875 ? _897 : _894;
    assign _869 = f_changed_all[0:0];
    assign _870 = f_in_fetch & _869;
    assign _899 = _870 ? _898 : _1555;
    assign _867 = _556[0:0];
    assign _900 = _867 ? _899 : _1555;
    assign _862 = _572 & f_tick;
    assign _863 = { _3483,
                    _862 };
    assign _859 = { _3483,
                    f_tick };
    assign _856 = f_tage1 + _3295;
    assign _6025 = _419 == _1776;
    assign _6027 = _6025 ? _1555 : f_tage1;
    assign _6024 = _419 == _1775;
    assign _6028 = _6024 ? _864 : _6027;
    assign _191 = _6028;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage1 <= _1555;
        else
            f_tage1 <= _191;
    end
    assign _851 = f_tage1 == _3331;
    assign _852 = ~ _851;
    assign _846 = f_changed[1:1];
    assign _853 = _846 & _852;
    assign _854 = _853 & f_tick;
    assign _857 = _854 ? _856 : f_tage1;
    assign _843 = f_changed[1:1];
    assign _844 = ~ _843;
    assign _842 = f_chg_now[1:1];
    assign _845 = _842 & _844;
    assign _860 = _845 ? _859 : _857;
    assign _839 = f_changed[1:1];
    assign _838 = f_chg_now[1:1];
    assign _840 = _838 | _839;
    assign _841 = f_pre_fix & _840;
    assign _864 = _841 ? _863 : _860;
    assign _835 = f_changed_all[1:1];
    assign _836 = f_in_fetch & _835;
    assign _865 = _836 ? _864 : _1555;
    assign _833 = _556[1:1];
    assign _866 = _833 ? _865 : _1555;
    assign _901 = _866 < _900;
    assign _902 = _901 ? _900 : _866;
    assign _826 = _572 & f_tick;
    assign _827 = { _3483,
                    _826 };
    assign _823 = { _3483,
                    f_tick };
    assign _820 = f_tage2 + _3295;
    assign _6030 = _419 == _1776;
    assign _6032 = _6030 ? _1555 : f_tage2;
    assign _6029 = _419 == _1775;
    assign _6033 = _6029 ? _828 : _6032;
    assign _192 = _6033;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage2 <= _1555;
        else
            f_tage2 <= _192;
    end
    assign _815 = f_tage2 == _3331;
    assign _816 = ~ _815;
    assign _810 = f_changed[2:2];
    assign _817 = _810 & _816;
    assign _818 = _817 & f_tick;
    assign _821 = _818 ? _820 : f_tage2;
    assign _807 = f_changed[2:2];
    assign _808 = ~ _807;
    assign _806 = f_chg_now[2:2];
    assign _809 = _806 & _808;
    assign _824 = _809 ? _823 : _821;
    assign _803 = f_changed[2:2];
    assign _802 = f_chg_now[2:2];
    assign _804 = _802 | _803;
    assign _805 = f_pre_fix & _804;
    assign _828 = _805 ? _827 : _824;
    assign _799 = f_changed_all[2:2];
    assign _800 = f_in_fetch & _799;
    assign _829 = _800 ? _828 : _1555;
    assign _797 = _556[2:2];
    assign _830 = _797 ? _829 : _1555;
    assign _792 = _572 & f_tick;
    assign _793 = { _3483,
                    _792 };
    assign _789 = { _3483,
                    f_tick };
    assign _786 = f_tage3 + _3295;
    assign _6035 = _419 == _1776;
    assign _6037 = _6035 ? _1555 : f_tage3;
    assign _6034 = _419 == _1775;
    assign _6038 = _6034 ? _794 : _6037;
    assign _193 = _6038;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage3 <= _1555;
        else
            f_tage3 <= _193;
    end
    assign _781 = f_tage3 == _3331;
    assign _782 = ~ _781;
    assign _776 = f_changed[3:3];
    assign _783 = _776 & _782;
    assign _784 = _783 & f_tick;
    assign _787 = _784 ? _786 : f_tage3;
    assign _773 = f_changed[3:3];
    assign _774 = ~ _773;
    assign _772 = f_chg_now[3:3];
    assign _775 = _772 & _774;
    assign _790 = _775 ? _789 : _787;
    assign _769 = f_changed[3:3];
    assign _768 = f_chg_now[3:3];
    assign _770 = _768 | _769;
    assign _771 = f_pre_fix & _770;
    assign _794 = _771 ? _793 : _790;
    assign _765 = f_changed_all[3:3];
    assign _766 = f_in_fetch & _765;
    assign _795 = _766 ? _794 : _1555;
    assign _763 = _556[3:3];
    assign _796 = _763 ? _795 : _1555;
    assign _831 = _796 < _830;
    assign _832 = _831 ? _830 : _796;
    assign _903 = _832 < _902;
    assign _904 = _903 ? _902 : _832;
    assign _754 = _572 & f_tick;
    assign _755 = { _3483,
                    _754 };
    assign _751 = { _3483,
                    f_tick };
    assign _748 = f_tage4 + _3295;
    assign _6040 = _419 == _1776;
    assign _6042 = _6040 ? _1555 : f_tage4;
    assign _6039 = _419 == _1775;
    assign _6043 = _6039 ? _756 : _6042;
    assign _194 = _6043;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage4 <= _1555;
        else
            f_tage4 <= _194;
    end
    assign _743 = f_tage4 == _3331;
    assign _744 = ~ _743;
    assign _738 = f_changed[4:4];
    assign _745 = _738 & _744;
    assign _746 = _745 & f_tick;
    assign _749 = _746 ? _748 : f_tage4;
    assign _735 = f_changed[4:4];
    assign _736 = ~ _735;
    assign _734 = f_chg_now[4:4];
    assign _737 = _734 & _736;
    assign _752 = _737 ? _751 : _749;
    assign _731 = f_changed[4:4];
    assign _730 = f_chg_now[4:4];
    assign _732 = _730 | _731;
    assign _733 = f_pre_fix & _732;
    assign _756 = _733 ? _755 : _752;
    assign _727 = f_changed_all[4:4];
    assign _728 = f_in_fetch & _727;
    assign _757 = _728 ? _756 : _1555;
    assign _725 = _556[4:4];
    assign _758 = _725 ? _757 : _1555;
    assign _720 = _572 & f_tick;
    assign _721 = { _3483,
                    _720 };
    assign _717 = { _3483,
                    f_tick };
    assign _714 = f_tage5 + _3295;
    assign _6045 = _419 == _1776;
    assign _6047 = _6045 ? _1555 : f_tage5;
    assign _6044 = _419 == _1775;
    assign _6048 = _6044 ? _722 : _6047;
    assign _195 = _6048;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage5 <= _1555;
        else
            f_tage5 <= _195;
    end
    assign _709 = f_tage5 == _3331;
    assign _710 = ~ _709;
    assign _704 = f_changed[5:5];
    assign _711 = _704 & _710;
    assign _712 = _711 & f_tick;
    assign _715 = _712 ? _714 : f_tage5;
    assign _701 = f_changed[5:5];
    assign _702 = ~ _701;
    assign _700 = f_chg_now[5:5];
    assign _703 = _700 & _702;
    assign _718 = _703 ? _717 : _715;
    assign _697 = f_changed[5:5];
    assign _696 = f_chg_now[5:5];
    assign _698 = _696 | _697;
    assign _699 = f_pre_fix & _698;
    assign _722 = _699 ? _721 : _718;
    assign _693 = f_changed_all[5:5];
    assign _694 = f_in_fetch & _693;
    assign _723 = _694 ? _722 : _1555;
    assign _691 = _556[5:5];
    assign _724 = _691 ? _723 : _1555;
    assign _759 = _724 < _758;
    assign _760 = _759 ? _758 : _724;
    assign _684 = _572 & f_tick;
    assign _685 = { _3483,
                    _684 };
    assign _681 = { _3483,
                    f_tick };
    assign _678 = f_tage6 + _3295;
    assign _6050 = _419 == _1776;
    assign _6052 = _6050 ? _1555 : f_tage6;
    assign _6049 = _419 == _1775;
    assign _6053 = _6049 ? _686 : _6052;
    assign _196 = _6053;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage6 <= _1555;
        else
            f_tage6 <= _196;
    end
    assign _673 = f_tage6 == _3331;
    assign _674 = ~ _673;
    assign _668 = f_changed[6:6];
    assign _675 = _668 & _674;
    assign _676 = _675 & f_tick;
    assign _679 = _676 ? _678 : f_tage6;
    assign _665 = f_changed[6:6];
    assign _666 = ~ _665;
    assign _664 = f_chg_now[6:6];
    assign _667 = _664 & _666;
    assign _682 = _667 ? _681 : _679;
    assign _661 = f_changed[6:6];
    assign _660 = f_chg_now[6:6];
    assign _662 = _660 | _661;
    assign _663 = f_pre_fix & _662;
    assign _686 = _663 ? _685 : _682;
    assign _657 = f_changed_all[6:6];
    assign _658 = f_in_fetch & _657;
    assign _687 = _658 ? _686 : _1555;
    assign _655 = _556[6:6];
    assign _688 = _655 ? _687 : _1555;
    assign _650 = _572 & f_tick;
    assign _651 = { _3483,
                    _650 };
    assign _647 = { _3483,
                    f_tick };
    assign _644 = f_tage7 + _3295;
    assign _6055 = _419 == _1776;
    assign _6057 = _6055 ? _1555 : f_tage7;
    assign _6054 = _419 == _1775;
    assign _6058 = _6054 ? _652 : _6057;
    assign _197 = _6058;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_tage7 <= _1555;
        else
            f_tage7 <= _197;
    end
    assign _627 = f_tage7 == _3331;
    assign _628 = ~ _627;
    assign _622 = f_changed[7:7];
    assign _629 = _622 & _628;
    assign _642 = _629 & f_tick;
    assign _645 = _642 ? _644 : f_tage7;
    assign _619 = f_changed[7:7];
    assign _620 = ~ _619;
    assign _618 = f_chg_now[7:7];
    assign _621 = _618 & _620;
    assign _648 = _621 ? _647 : _645;
    assign _615 = f_changed[7:7];
    assign _614 = f_chg_now[7:7];
    assign _616 = _614 | _615;
    assign _617 = f_pre_fix & _616;
    assign _652 = _617 ? _651 : _648;
    assign _559 = f_changed_all[7:7];
    assign _560 = f_in_fetch & _559;
    assign _653 = _560 ? _652 : _1555;
    assign _555 = f_shadow0[87:80];
    assign _553 = _382[87:80];
    assign _6065 = f_shadow0[63:0];
    assign _6064 = _484[63:0];
    assign _6066 = _605 ? _6065 : _6064;
    assign _6063 = f_shadow0[127:64];
    assign _6067 = { _6063,
                     _6066 };
    assign _6061 = f_beat_r == _3295;
    assign _6062 = _6061 ? _382 : _484;
    assign _6068 = _535 ? _6067 : _6062;
    assign _6059 = _419 == _1775;
    assign _6069 = _6059 ? _6068 : _484;
    assign _198 = _6069;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _484 <= _1862;
        else
            _484 <= _198;
    end
    assign _552 = _484[87:80];
    assign _550 = f_beat_r == _3295;
    assign _551 = f_in_fetch & _550;
    assign _554 = _551 ? _553 : _552;
    assign _556 = _535 ? _555 : _554;
    assign _557 = _556[7:7];
    assign _654 = _557 ? _653 : _1555;
    assign _689 = _654 < _688;
    assign _690 = _689 ? _688 : _654;
    assign _761 = _690 < _760;
    assign _762 = _761 ? _760 : _690;
    assign _905 = _762 < _904;
    assign _906 = _905 ? _904 : _762;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_adjage0 <= _1555;
        else
            f_adjage0 <= _906;
    end
    always @* begin
        case (f_winner)
        0:
            _5985 = f_adjage0;
        1:
            _5985 = f_adjage1;
        2:
            _5985 = f_adjage2;
        default:
            _5985 = f_adjage3;
        endcase
    end
    assign _5987 = f_entry_now ? _1555 : _5985;
    assign _8002 = { _1562,
                     _5987 };
    assign _7998 = _572 & f_tick;
    assign _7999 = { _8060,
                     _7998 };
    assign _7995 = _519 + _8057;
    assign _7991 = _519 == _1544;
    assign _7992 = ~ _7991;
    assign _639 = 9'b111111111;
    assign _640 = _632 == _639;
    assign _637 = 6'b111111;
    assign _636 = _632[5:0];
    assign _638 = _636 == _637;
    assign _631 = 9'b000000000;
    assign _6070 = 9'b000000001;
    assign _6071 = _632 + _6070;
    assign _6073 = _3362 ? _631 : _6071;
    assign _199 = _6073;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _632 <= _631;
        else
            _632 <= _199;
    end
    assign _633 = _632[2:0];
    assign _635 = _633 == _3331;
    always @* begin
        case (_568)
        0:
            f_tick = vdd;
        1:
            f_tick = _635;
        2:
            f_tick = _638;
        default:
            f_tick = _640;
        endcase
    end
    assign _7993 = f_tick & _7992;
    assign _7996 = _7993 ? _7995 : _519;
    assign _6075 = _1690 ? _5961 : _1555;
    assign _6076 = f_in_eval ? _6075 : f_ent_rst;
    assign _6078 = _3362 ? _3331 : _6076;
    assign _200 = _6078;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_ent_rst <= _1555;
        else
            f_ent_rst <= _200;
    end
    assign _7988 = f_ent_rst[1:1];
    assign _608 = _607[63:62];
    assign _610 = _608 == _3483;
    assign _611 = ~ _610;
    assign _606 = _562 & _605;
    assign _612 = _606 & _611;
    assign _568 = _567[63:62];
    assign _570 = _568 == _3483;
    assign _571 = ~ _570;
    assign _565 = f_beat_r == _3301;
    assign _562 = _461[4:4];
    assign _563 = _562 & f_in_fetch;
    assign _566 = _563 & _565;
    assign _572 = _566 & _571;
    assign f_pre_fix = _572 | _612;
    assign _7989 = f_pre_fix & _7988;
    assign _8000 = _7989 ? _7999 : _7996;
    assign _6084 = f_pf_got + _3295;
    assign _6085 = f_pf_infl ? _6084 : f_pf_got;
    assign _6087 = _4911 ? _1555 : _6085;
    assign _6088 = _6082 ? _1555 : _6087;
    assign _201 = _6088;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pf_got <= _1555;
        else
            f_pf_got <= _201;
    end
    assign _7981 = f_pf_got[1:0];
    assign _7983 = _7981 == _3483;
    assign _7970 = _593 & f_fetch_rd;
    assign _2796 = f_pf_n[2:2];
    assign _2797 = ~ _2796;
    assign _2791 = ~ _2781;
    assign _2788 = f_pkt_tx_req1 | _2769;
    assign _2789 = ~ _2788;
    assign _2785 = f_pkt_tx_req0 | _2743;
    assign _2786 = ~ _2785;
    assign _7966 = f_pkt_gh & _6572;
    assign _7964 = f_pkt_g1 & _2769;
    assign _2739 = ~ _2738;
    assign _2734 = ~ _2733;
    assign _6098 = _6096 ? _3366 : _2727;
    assign _6100 = _6094 ? _1547 : _6098;
    assign _202 = _6100;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2727 <= _1547;
        else
            _2727 <= _202;
    end
    assign _2723 = ~ _2285;
    assign _2729 = _2312 | _2281;
    assign _7941 = ~ _1911;
    assign _7942 = _1909 & _7941;
    assign _7943 = _7942 | _2169;
    assign _7946 = _7943 ? _1775 : _1776;
    assign _7934 = ~ _2191;
    assign _7935 = _2183 & _7934;
    assign _7936 = _1029 | _7935;
    assign _7937 = _7936 | _7926;
    assign _7939 = _7937 ? _1776 : _7933;
    assign _7920 = g_run_0 + _3295;
    assign _7917 = g_run_0 + _3295;
    assign _7913 = vdd == g_last_0;
    assign _7911 = g_run_0 == _1555;
    assign _7912 = ~ _7911;
    assign _7914 = _7912 & _7913;
    assign _7918 = _7914 ? _7917 : _3295;
    assign _7909 = _2106 == _1776;
    assign _7921 = _7909 ? _7920 : _7918;
    assign _7922 = _7921 == _2113;
    assign _7903 = g_run_0 + _3295;
    assign _7899 = gnd == g_last_0;
    assign _7897 = g_run_0 == _1555;
    assign _7898 = ~ _7897;
    assign _7900 = _7898 & _7899;
    assign _7904 = _7900 ? _7903 : _3295;
    assign _7895 = _2106 == _1776;
    assign _7906 = _7895 ? _1555 : _7904;
    assign _7907 = _7906 == _2113;
    assign _7923 = _4568 ? _7922 : _7907;
    assign _7924 = _2109 & _7923;
    assign _7925 = ~ _7924;
    assign _7891 = g_left_0 == _5570;
    assign _7889 = g_left_0 == _8528;
    assign _7892 = _5546 ? _7891 : _7889;
    assign _7884 = g_cnt_0 + _8057;
    assign _7885 = _7884 == _2136;
    assign _7882 = g_cnt_0 == _2136;
    assign _7886 = _2138 ? _7885 : _7882;
    assign _7880 = ~ _4577;
    assign _7881 = _2102 & _7880;
    assign _7887 = _7881 & _7886;
    assign _7893 = _7887 & _7892;
    assign _7926 = _7893 & _7925;
    assign _7928 = _7926 ? _3508 : _7879;
    assign _7930 = _4577 ? _3483 : _7928;
    assign _7876 = _2191 ? _7874 : _3508;
    assign _7870 = _1936 & _1934;
    assign _7872 = _7870 ? _1776 : g_mode_0;
    assign _7874 = _2171 ? _1776 : _7872;
    assign _7877 = _2183 ? _7876 : _7874;
    assign _6132 = _2191 ? _6131 : _6103;
    assign _6133 = _2183 ? _6132 : _6103;
    assign _203 = _6133;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6103 <= _1547;
        else
            _6103 <= _203;
    end
    assign _6145 = ~ _6131;
    assign _6143 = ~ f_lane1_out;
    assign _6144 = _6131 ? f_lane1_out : _6143;
    always @* begin
        case (_1937)
        0:
            _6146 = _6131;
        1:
            _6146 = _6144;
        2:
            _6146 = _6145;
        default:
            _6146 = _6131;
        endcase
    end
    assign _6147 = _2191 ? _6146 : _3366;
    assign _6148 = _2183 ? _6147 : f_lane1_out;
    assign _6140 = ~ _2182;
    assign _6137 = _1937 == _1776;
    assign _6134 = ~ _1909;
    assign _6135 = _1905 & _6134;
    assign _6138 = _6135 & _6137;
    assign _6139 = _6138 & _2101;
    assign _6141 = _6139 & _6140;
    assign _6149 = _6141 ? _6103 : _6148;
    assign _6151 = _4543 ? _3366 : _6149;
    assign _6153 = _2162 ? _3366 : _6151;
    assign _6155 = _4529 ? _3366 : _6153;
    assign _6157 = _4255 ? _3366 : _6155;
    assign _204 = _6157;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _204;
    end
    assign _4541 = _1927 == f_lane1_out;
    assign _4542 = ~ _4541;
    assign _4537 = _1937 == _1776;
    assign _4538 = ~ _4537;
    assign _4534 = ~ _1911;
    assign _4532 = _1908[6:6];
    assign _4530 = ~ _1909;
    assign _4531 = _1905 & _4530;
    assign _4533 = _4531 & _4532;
    assign _4535 = _4533 & _4534;
    assign _4539 = _4535 & _4538;
    assign _4540 = _4539 & _2101;
    assign _4543 = _4540 & _4542;
    assign _7879 = _4543 ? _3483 : _7877;
    assign _2077 = _2071 == _1673;
    assign _2074 = _1992 == _2071;
    assign _2065 = _1953[15:2];
    assign _2066 = { _3483,
                     _2065 };
    assign _2062 = _1953[15:1];
    assign _2063 = { _1547,
                     _2062 };
    assign _2067 = _2063 + _2066;
    assign _2059 = _1953[15:1];
    assign _2060 = { _1547,
                     _2059 };
    assign _2057 = _1909 & _1939;
    assign _2068 = _2057 ? _2067 : _2060;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2071 <= _1673;
        else
            _2071 <= _2068;
    end
    assign _2072 = g_ph_0 == _2071;
    assign _2056 = ~ _2055;
    assign _2073 = _2056 & _2072;
    assign _2048 = ~ g_hoff_0;
    assign _2025 = _2022[17:0];
    assign _2021 = 19'b0000000000000000000;
    assign _2019 = _1956 + _1958;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2022 <= _2021;
        else
            _2022 <= _2019;
    end
    assign _2023 = _2022[18:18];
    assign _2024 = ~ _2023;
    assign _2026 = { _2024,
                     _2025 };
    assign _2017 = _2009[17:0];
    assign _2015 = _2009[18:18];
    assign _2016 = ~ _2015;
    assign _2018 = { _2016,
                     _2017 };
    assign _2027 = _2018 < _2026;
    assign _2012 = _2009[17:0];
    assign _2007 = ~ _1987;
    assign _2006 = ~ _2005;
    assign _2008 = _2006 & _2007;
    assign _2002 = { gnd,
                     g_ph_0 };
    assign _1995 = g_ph_0 == _1673;
    assign _1996 = { _1995,
                     _1995 };
    assign _1997 = { _1996,
                     _1996 };
    assign _1998 = { _1997,
                     _1997 };
    assign _1999 = { _1998,
                     _1998 };
    assign _2000 = { _1999,
                     _1995 };
    assign _1993 = { gnd,
                     _1992 };
    assign _2001 = _1993 | _2000;
    assign _1986 = ~ _1985;
    assign _7814 = ~ g_hoff_0;
    assign _7811 = _1936 & _1934;
    assign _7812 = _7811 & _1939;
    assign _7813 = _7812 ? _1985 : g_hoff_0;
    assign _2051 = _2035 < g_ph_0;
    assign _2052 = ~ _2051;
    assign _1992 = g_ph_0 - _8057;
    assign _7797 = g_ph_0 + _8057;
    assign _7798 = _2055 ? _7797 : g_ph_0;
    assign _7799 = _2049 ? _1992 : _7798;
    assign _7801 = _1942 ? _1673 : _7799;
    assign _7803 = _7801 + _8057;
    assign _6204 = _6200 == _1628;
    assign _6196 = { gnd,
                     _1953 };
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6199 <= _1628;
        else
            _6199 <= _6196;
    end
    assign _6191 = 17'b00000000000000001;
    assign _6190 = { gnd,
                     _1953 };
    assign _6192 = _6190 - _6191;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6195 <= _1628;
        else
            _6195 <= _6192;
    end
    assign _6168 = _354[1:1];
    assign _6169 = ~ _6168;
    assign _6164 = _1840[4:0];
    assign _6166 = _6164 == _3087;
    assign _6161 = _1840[5:5];
    assign _6163 = _6161 == _3366;
    assign _6167 = _6163 & _6166;
    assign _6170 = _6167 & _6169;
    assign _6171 = _6170 ? _1759 : _6160;
    assign _6172 = _4693 ? _6171 : _6160;
    assign _205 = _6172;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6160 <= _1784;
        else
            _6160 <= _205;
    end
    assign _6208 = { gnd,
                     _6160 };
    assign _6210 = _6209[7:0];
    assign _6211 = _6206 ? _6210 : _6181;
    assign _6212 = _6178 ? _6211 : _6181;
    assign _6214 = _4529 ? _1784 : _6212;
    assign _206 = _6214;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6181 <= _1784;
        else
            _6181 <= _206;
    end
    assign _6207 = { gnd,
                     _6181 };
    assign _6209 = _6207 + _6208;
    assign _6215 = _6209[8:8];
    assign _6216 = _6206 ? _6215 : g_extra;
    assign _6217 = _6178 ? _6216 : g_extra;
    assign _6219 = _4529 ? _1547 : _6217;
    assign _207 = _6219;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_extra <= _1547;
        else
            g_extra <= _207;
    end
    assign _6200 = g_extra ? _6199 : _6195;
    assign _6186 = { gnd,
                     g_ph_0 };
    assign _6201 = _6186 == _6200;
    assign _6184 = ~ _2055;
    assign _6183 = ~ _2049;
    assign _6185 = _6183 & _6184;
    assign _6202 = _6185 & _6201;
    assign _6205 = _1942 ? _6204 : _6202;
    assign _6182 = ~ _1911;
    assign _6206 = _6182 & _6205;
    assign _7805 = _6206 ? _1673 : _7803;
    assign _6177 = ~ _1911;
    assign _7782 = ~ _2271;
    assign _7775 = _2764 ? _3366 : _2759;
    assign _4433 = ~ _4413;
    assign _4407 = g_bitpos_0 == _1555;
    assign _2113 = _2105[4:2];
    assign _7752 = g_run_0 + _3295;
    assign _7753 = _4568 ? _7752 : _1555;
    assign _7748 = g_run_0 + _3295;
    assign _7744 = _4568 == g_last_0;
    assign _7742 = g_run_0 == _1555;
    assign _7743 = ~ _7742;
    assign _7745 = _7743 & _7744;
    assign _7749 = _7745 ? _7748 : _3295;
    assign _7740 = _2106 == _1776;
    assign _7754 = _7740 ? _7753 : _7749;
    assign _7755 = _4577 ? _7738 : _7754;
    assign _7734 = g_run_0 + _3295;
    assign _7735 = _6131 ? _7734 : _1555;
    assign _7730 = g_run_0 + _3295;
    assign _7726 = _6131 == g_last_0;
    assign _7724 = g_run_0 == _1555;
    assign _7725 = ~ _7724;
    assign _7727 = _7725 & _7726;
    assign _7731 = _7727 ? _7730 : _3295;
    assign _7722 = _2106 == _1776;
    assign _7736 = _7722 ? _7735 : _7731;
    assign _6239 = _6238 ? _6236 : g_lim;
    assign _6240 = g_len_cap ? _6239 : g_lim;
    assign _208 = _6240;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_lim <= _1784;
        else
            g_lim <= _208;
    end
    assign _2135 = { _1784,
                     g_lim };
    assign _6248 = _354[1:1];
    assign _6249 = ~ _6248;
    assign _6244 = _1840[4:0];
    assign _6246 = _6244 == _3195;
    assign _6241 = _1840[5:5];
    assign _6243 = _6241 == _3366;
    assign _6247 = _6243 & _6246;
    assign _6250 = _6247 & _6249;
    assign _6251 = _6250 ? _1759 : _2129;
    assign _6252 = _4693 ? _6251 : _2129;
    assign _209 = _6252;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2129 <= _1784;
        else
            _2129 <= _209;
    end
    assign _6260 = _354[1:1];
    assign _6261 = ~ _6260;
    assign _6256 = _1840[4:0];
    assign _6258 = _6256 == _3201;
    assign _6253 = _1840[5:5];
    assign _6255 = _6253 == _3366;
    assign _6259 = _6255 & _6258;
    assign _6262 = _6259 & _6261;
    assign _6263 = _6262 ? _1759 : _2126;
    assign _6264 = _4693 ? _6263 : _2126;
    assign _210 = _6264;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2126 <= _1784;
        else
            _2126 <= _210;
    end
    assign _2130 = { _2126,
                     _2129 };
    assign _5456 = g_sr[14:0];
    assign _5457 = { _5456,
                     _4568 };
    assign _6265 = _2116 ? _5457 : g_sr;
    assign _6266 = _4577 ? g_sr : _6265;
    assign _6267 = _2102 ? _6266 : g_sr;
    assign _6269 = _4529 ? _1673 : _6267;
    assign _211 = _6269;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_sr <= _1673;
        else
            g_sr <= _211;
    end
    assign _6231 = g_sr[3:0];
    assign _6277 = _354[1:1];
    assign _6278 = ~ _6277;
    assign _6273 = _1840[4:0];
    assign _6275 = _6273 == _3213;
    assign _6270 = _1840[5:5];
    assign _6272 = _6270 == _3366;
    assign _6276 = _6272 & _6275;
    assign _6279 = _6276 & _6278;
    assign _6280 = _6279 ? _1759 : _6229;
    assign _6281 = _4693 ? _6280 : _6229;
    assign _212 = _6281;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6229 <= _1784;
        else
            _6229 <= _212;
    end
    assign _6230 = _6229[3:0];
    assign _6232 = _6230 < _6231;
    assign _6233 = _6232 ? _6230 : _6231;
    assign _6235 = { _1547,
                     _6233,
                     _1555 };
    assign _6225 = { _3483,
                     _2147 };
    assign _6236 = _6225 + _6235;
    assign _6237 = { _1784,
                     _6236 };
    assign _6238 = _6237 < _2130;
    assign _6307 = _6238 ? _3366 : g_len_known;
    assign _6289 = g_cnt_0[5:0];
    assign _6294 = _6289 == _6293;
    assign _6285 = g_cnt_0[15:6];
    assign _6287 = _6285 == _1559;
    assign _6283 = ~ _5451;
    assign _6282 = _2146[7:7];
    assign _6284 = _6282 & _6283;
    assign _6288 = _6284 & _6287;
    assign _6295 = _6288 & _6294;
    assign _6297 = _6295 ? _3366 : g_len_cap;
    assign _6298 = _2138 ? _6297 : g_len_cap;
    assign _6299 = _2116 ? _6298 : g_len_cap;
    assign _6300 = _4577 ? g_len_cap : _6299;
    assign _6301 = _2102 ? _6300 : g_len_cap;
    assign _6303 = g_len_cap ? _1547 : _6301;
    assign _6305 = _4529 ? _1547 : _6303;
    assign _213 = _6305;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_len_cap <= _1547;
        else
            g_len_cap <= _213;
    end
    assign _6308 = g_len_cap ? _6307 : g_len_known;
    assign _6310 = _4529 ? _1547 : _6308;
    assign _214 = _6310;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_len_known <= _1547;
        else
            g_len_known <= _214;
    end
    assign _2136 = g_len_known ? _2135 : _2130;
    assign _7714 = g_cnt_0 + _8057;
    assign _7715 = _2138 ? _7714 : _7712;
    assign _7716 = _2116 ? _7715 : _7712;
    assign _7689 = _4577 ? _7688 : _4568;
    assign _6128 = _6120[7:7];
    assign _6127 = _6120[6:6];
    assign _6126 = _6120[5:5];
    assign _6125 = _6120[4:4];
    assign _6124 = _6120[3:3];
    assign _6123 = _6120[2:2];
    assign _6122 = _6120[1:1];
    assign _6118 = _6110[7:7];
    assign _6117 = _6110[6:6];
    assign _6116 = _6110[5:5];
    assign _6115 = _6110[4:4];
    assign _6114 = _6110[3:3];
    assign _6113 = _6110[2:2];
    assign _6112 = _6110[1:1];
    assign _6314 = _2764 ? _3045 : _6313;
    assign _215 = _6314;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6313 <= _1784;
        else
            _6313 <= _215;
    end
    assign _216 = _6313;
    assign _6105 = ~ _1909;
    assign _6106 = _2167 & _6105;
    assign _6107 = _6106 ? _216 : _5238;
    assign _217 = _2759;
    assign _4412 = ~ _217;
    assign _7428 = _318 + _5570;
    assign _7426 = _318 - _5570;
    assign _7429 = _5043 ? _7428 : _7426;
    assign _4208 = _318 == _3503;
    assign _5042 = ~ _4208;
    assign _5039 = ~ _4206;
    assign _6320 = _6317 ? _3366 : _1547;
    assign _218 = _6320;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4657 <= _1547;
        else
            _4657 <= _218;
    end
    assign _5040 = _4657 & _5039;
    assign _4203 = _2540 & _2285;
    assign _4204 = ~ _4203;
    assign _2577 = ~ g_rx_push_0;
    assign _2571 = g_bitpos + _3295;
    assign _2566 = ~ _2488;
    assign g_tx_bit = _2556 & _2564;
    assign _2567 = g_tx_bit & _2566;
    assign _2568 = _2567 & g_data_left;
    assign _2569 = _2524 | _2568;
    assign _2572 = _2569 ? _2571 : g_bitpos;
    assign _2574 = _2572 == _1555;
    assign _2575 = ~ _2574;
    assign _2536 = _2535 & _2285;
    assign _2576 = _2536 & _2575;
    assign _2578 = _2576 & _2577;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2581 <= _1547;
        else
            _2581 <= _2578;
    end
    assign _2529 = g_bitpos == _3331;
    assign _2516 = g_cnt[5:0];
    assign _2521 = _2516 < _2520;
    assign _2522 = ~ _2521;
    assign _2512 = g_cnt[15:6];
    assign _2514 = _2512 == _1559;
    assign _2515 = ~ _2514;
    assign _2523 = _2515 | _2522;
    assign _7415 = ~ _2287;
    assign _7416 = _2285 & _7415;
    assign _7417 = _7416 | _2542;
    assign _7420 = _7417 ? _1775 : _1776;
    assign _7408 = ~ _2564;
    assign _7409 = _2556 & _7408;
    assign _7410 = _1015 | _7409;
    assign _7411 = _7410 | _7400;
    assign _7413 = _7411 ? _1776 : _7407;
    assign _7394 = g_run + _3295;
    assign _7391 = g_run + _3295;
    assign _7387 = vdd == g_last;
    assign _7385 = g_run == _1555;
    assign _7386 = ~ _7385;
    assign _7388 = _7386 & _7387;
    assign _7392 = _7388 ? _7391 : _3295;
    assign _7383 = _2479 == _1776;
    assign _7395 = _7383 ? _7394 : _7392;
    assign _7396 = _7395 == _2486;
    assign _7377 = g_run + _3295;
    assign _7373 = gnd == g_last;
    assign _7371 = g_run == _1555;
    assign _7372 = ~ _7371;
    assign _7374 = _7372 & _7373;
    assign _7378 = _7374 ? _7377 : _3295;
    assign _7369 = _2479 == _1776;
    assign _7380 = _7369 ? _1555 : _7378;
    assign _7381 = _7380 == _2486;
    assign _7397 = _4511 ? _7396 : _7381;
    assign _7398 = _2482 & _7397;
    assign _7399 = ~ _7398;
    assign _7365 = g_left == _5570;
    assign _7363 = g_left == _8528;
    assign _7366 = _5686 ? _7365 : _7363;
    assign _7358 = g_cnt + _8057;
    assign _7359 = _7358 == _2509;
    assign _7356 = g_cnt == _2509;
    assign _7360 = _2511 ? _7359 : _7356;
    assign _7354 = ~ _4520;
    assign _7355 = _2475 & _7354;
    assign _7361 = _7355 & _7360;
    assign _7367 = _7361 & _7366;
    assign _7400 = _7367 & _7399;
    assign _7402 = _7400 ? _3508 : _7353;
    assign _7404 = _4520 ? _3483 : _7402;
    assign _7350 = _2564 ? _7348 : _3508;
    assign _7344 = _2312 & _2310;
    assign _7346 = _7344 ? _1776 : g_mode;
    assign _7348 = _2544 ? _1776 : _7346;
    assign _7351 = _2556 ? _7350 : _7348;
    assign _6352 = _2564 ? _6351 : _6323;
    assign _6353 = _2556 ? _6352 : _6323;
    assign _219 = _6353;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6323 <= _1547;
        else
            _6323 <= _219;
    end
    assign _6365 = ~ _6351;
    assign _6363 = ~ f_lane0_out;
    assign _6364 = _6351 ? f_lane0_out : _6363;
    always @* begin
        case (_2313)
        0:
            _6366 = _6351;
        1:
            _6366 = _6364;
        2:
            _6366 = _6365;
        default:
            _6366 = _6351;
        endcase
    end
    assign _6367 = _2564 ? _6366 : _3366;
    assign _6368 = _2556 ? _6367 : f_lane0_out;
    assign _6360 = ~ _2555;
    assign _6357 = _2313 == _1776;
    assign _6354 = ~ _2285;
    assign _6355 = _2281 & _6354;
    assign _6358 = _6355 & _6357;
    assign _6359 = _6358 & _2474;
    assign _6361 = _6359 & _6360;
    assign _6369 = _6361 ? _6323 : _6368;
    assign _6371 = _4486 ? _3366 : _6369;
    assign _6373 = _2535 ? _3366 : _6371;
    assign _6375 = _4472 ? _3366 : _6373;
    assign _6377 = _4213 ? _3366 : _6375;
    assign _220 = _6377;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _220;
    end
    assign _4484 = _2303 == f_lane0_out;
    assign _4485 = ~ _4484;
    assign _2450 = _2444 == _1673;
    assign _2447 = _2365 == _2444;
    assign _2438 = _2329[15:2];
    assign _2439 = { _3483,
                     _2438 };
    assign _2435 = _2329[15:1];
    assign _2436 = { _1547,
                     _2435 };
    assign _2440 = _2436 + _2439;
    assign _2432 = _2329[15:1];
    assign _2433 = { _1547,
                     _2432 };
    assign _2430 = _2285 & _2315;
    assign _2441 = _2430 ? _2440 : _2433;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2444 <= _1673;
        else
            _2444 <= _2441;
    end
    assign _2445 = g_ph == _2444;
    assign _2429 = ~ _2428;
    assign _2446 = _2429 & _2445;
    assign _2421 = ~ g_hoff;
    assign _2398 = _2395[17:0];
    assign _2392 = _2332 + _2334;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2395 <= _2021;
        else
            _2395 <= _2392;
    end
    assign _2396 = _2395[18:18];
    assign _2397 = ~ _2396;
    assign _2399 = { _2397,
                     _2398 };
    assign _2390 = _2382[17:0];
    assign _2388 = _2382[18:18];
    assign _2389 = ~ _2388;
    assign _2391 = { _2389,
                     _2390 };
    assign _2400 = _2391 < _2399;
    assign _2385 = _2382[17:0];
    assign _2380 = ~ _2360;
    assign _2379 = ~ _2378;
    assign _2381 = _2379 & _2380;
    assign _2375 = { gnd,
                     g_ph };
    assign _2368 = g_ph == _1673;
    assign _2369 = { _2368,
                     _2368 };
    assign _2370 = { _2369,
                     _2369 };
    assign _2371 = { _2370,
                     _2370 };
    assign _2372 = { _2371,
                     _2371 };
    assign _2373 = { _2372,
                     _2368 };
    assign _2366 = { gnd,
                     _2365 };
    assign _2374 = _2366 | _2373;
    assign _2359 = ~ _2358;
    assign _7292 = ~ g_hoff;
    assign _7289 = _2312 & _2310;
    assign _7290 = _7289 & _2315;
    assign _7291 = _7290 ? _2358 : g_hoff;
    assign _2424 = _2408 < g_ph;
    assign _2425 = ~ _2424;
    assign _2365 = g_ph - _8057;
    assign _7275 = g_ph + _8057;
    assign _7276 = _2428 ? _7275 : g_ph;
    assign _7277 = _2422 ? _2365 : _7276;
    assign _7279 = _2318 ? _1673 : _7277;
    assign _7281 = _7279 + _8057;
    assign _6424 = _6420 == _1628;
    assign _6416 = { gnd,
                     _2329 };
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6419 <= _1628;
        else
            _6419 <= _6416;
    end
    assign _6410 = { gnd,
                     _2329 };
    assign _6412 = _6410 - _6191;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6415 <= _1628;
        else
            _6415 <= _6412;
    end
    assign _6388 = _354[0:0];
    assign _6389 = ~ _6388;
    assign _6384 = _1840[4:0];
    assign _6386 = _6384 == _3087;
    assign _6381 = _1840[5:5];
    assign _6383 = _6381 == _1547;
    assign _6387 = _6383 & _6386;
    assign _6390 = _6387 & _6389;
    assign _6391 = _6390 ? _1759 : _6380;
    assign _6392 = _4693 ? _6391 : _6380;
    assign _221 = _6392;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6380 <= _1784;
        else
            _6380 <= _221;
    end
    assign _6428 = { gnd,
                     _6380 };
    assign _6430 = _6429[7:0];
    assign _6431 = _6426 ? _6430 : _6401;
    assign _6432 = _6398 ? _6431 : _6401;
    assign _6434 = _4472 ? _1784 : _6432;
    assign _222 = _6434;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6401 <= _1784;
        else
            _6401 <= _222;
    end
    assign _6427 = { gnd,
                     _6401 };
    assign _6429 = _6427 + _6428;
    assign _6435 = _6429[8:8];
    assign _6436 = _6426 ? _6435 : g_extra_0;
    assign _6437 = _6398 ? _6436 : g_extra_0;
    assign _6439 = _4472 ? _1547 : _6437;
    assign _223 = _6439;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_extra_0 <= _1547;
        else
            g_extra_0 <= _223;
    end
    assign _6420 = g_extra_0 ? _6419 : _6415;
    assign _6406 = { gnd,
                     g_ph };
    assign _6421 = _6406 == _6420;
    assign _6404 = ~ _2428;
    assign _6403 = ~ _2422;
    assign _6405 = _6403 & _6404;
    assign _6422 = _6405 & _6421;
    assign _6425 = _2318 ? _6424 : _6422;
    assign _6402 = ~ _2287;
    assign _6426 = _6402 & _6425;
    assign _7283 = _6426 ? _1673 : _7281;
    assign _6397 = ~ _2287;
    assign _7272 = ~ _2619;
    assign _7265 = _2738 ? _3366 : _2733;
    assign _4426 = ~ _4402;
    assign _4396 = g_bitpos == _1555;
    assign _2486 = _2478[4:2];
    assign _7242 = g_run + _3295;
    assign _7243 = _4511 ? _7242 : _1555;
    assign _7238 = g_run + _3295;
    assign _7234 = _4511 == g_last;
    assign _7232 = g_run == _1555;
    assign _7233 = ~ _7232;
    assign _7235 = _7233 & _7234;
    assign _7239 = _7235 ? _7238 : _3295;
    assign _7230 = _2479 == _1776;
    assign _7244 = _7230 ? _7243 : _7239;
    assign _7245 = _4520 ? _7228 : _7244;
    assign _7224 = g_run + _3295;
    assign _7225 = _6351 ? _7224 : _1555;
    assign _7220 = g_run + _3295;
    assign _7216 = _6351 == g_last;
    assign _7214 = g_run == _1555;
    assign _7215 = ~ _7214;
    assign _7217 = _7215 & _7216;
    assign _7221 = _7217 ? _7220 : _3295;
    assign _7212 = _2479 == _1776;
    assign _7226 = _7212 ? _7225 : _7221;
    assign _6459 = _6458 ? _6456 : g_lim_0;
    assign _6460 = g_len_cap_0 ? _6459 : g_lim_0;
    assign _224 = _6460;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_lim_0 <= _1784;
        else
            g_lim_0 <= _224;
    end
    assign _2508 = { _1784,
                     g_lim_0 };
    assign _6468 = _354[0:0];
    assign _6469 = ~ _6468;
    assign _6464 = _1840[4:0];
    assign _6466 = _6464 == _3195;
    assign _6461 = _1840[5:5];
    assign _6463 = _6461 == _1547;
    assign _6467 = _6463 & _6466;
    assign _6470 = _6467 & _6469;
    assign _6471 = _6470 ? _1759 : _2502;
    assign _6472 = _4693 ? _6471 : _2502;
    assign _225 = _6472;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2502 <= _1784;
        else
            _2502 <= _225;
    end
    assign _6480 = _354[0:0];
    assign _6481 = ~ _6480;
    assign _6476 = _1840[4:0];
    assign _6478 = _6476 == _3201;
    assign _6473 = _1840[5:5];
    assign _6475 = _6473 == _1547;
    assign _6479 = _6475 & _6478;
    assign _6482 = _6479 & _6481;
    assign _6483 = _6482 ? _1759 : _2499;
    assign _6484 = _4693 ? _6483 : _2499;
    assign _226 = _6484;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2499 <= _1784;
        else
            _2499 <= _226;
    end
    assign _2503 = { _2499,
                     _2502 };
    assign _5602 = g_sr_0[14:0];
    assign _5603 = { _5602,
                     _4511 };
    assign _6485 = _2489 ? _5603 : g_sr_0;
    assign _6486 = _4520 ? g_sr_0 : _6485;
    assign _6487 = _2475 ? _6486 : g_sr_0;
    assign _6489 = _4472 ? _1673 : _6487;
    assign _227 = _6489;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_sr_0 <= _1673;
        else
            g_sr_0 <= _227;
    end
    assign _6451 = g_sr_0[3:0];
    assign _6497 = _354[0:0];
    assign _6498 = ~ _6497;
    assign _6493 = _1840[4:0];
    assign _6495 = _6493 == _3213;
    assign _6490 = _1840[5:5];
    assign _6492 = _6490 == _1547;
    assign _6496 = _6492 & _6495;
    assign _6499 = _6496 & _6498;
    assign _6500 = _6499 ? _1759 : _6449;
    assign _6501 = _4693 ? _6500 : _6449;
    assign _228 = _6501;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6449 <= _1784;
        else
            _6449 <= _228;
    end
    assign _6450 = _6449[3:0];
    assign _6452 = _6450 < _6451;
    assign _6453 = _6452 ? _6450 : _6451;
    assign _6455 = { _1547,
                     _6453,
                     _1555 };
    assign _2520 = _2519[5:0];
    assign _6445 = { _3483,
                     _2520 };
    assign _6456 = _6445 + _6455;
    assign _6457 = { _1784,
                     _6456 };
    assign _6458 = _6457 < _2503;
    assign _6527 = _6458 ? _3366 : g_len_known_0;
    assign _6509 = g_cnt[5:0];
    assign _6514 = _6509 == _6513;
    assign _6505 = g_cnt[15:6];
    assign _6507 = _6505 == _1559;
    assign _6503 = ~ _5597;
    assign _6502 = _2519[7:7];
    assign _6504 = _6502 & _6503;
    assign _6508 = _6504 & _6507;
    assign _6515 = _6508 & _6514;
    assign _6517 = _6515 ? _3366 : g_len_cap_0;
    assign _6518 = _2511 ? _6517 : g_len_cap_0;
    assign _6519 = _2489 ? _6518 : g_len_cap_0;
    assign _6520 = _4520 ? g_len_cap_0 : _6519;
    assign _6521 = _2475 ? _6520 : g_len_cap_0;
    assign _6523 = g_len_cap_0 ? _1547 : _6521;
    assign _6525 = _4472 ? _1547 : _6523;
    assign _229 = _6525;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_len_cap_0 <= _1547;
        else
            g_len_cap_0 <= _229;
    end
    assign _6528 = g_len_cap_0 ? _6527 : g_len_known_0;
    assign _6530 = _4472 ? _1547 : _6528;
    assign _230 = _6530;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_len_known_0 <= _1547;
        else
            g_len_known_0 <= _230;
    end
    assign _2509 = g_len_known_0 ? _2508 : _2503;
    assign _7204 = g_cnt + _8057;
    assign _7205 = _2511 ? _7204 : _7202;
    assign _7206 = _2489 ? _7205 : _7202;
    assign _7179 = _4520 ? _7178 : _4511;
    assign _6348 = _6340[7:7];
    assign _6347 = _6340[6:6];
    assign _6346 = _6340[5:5];
    assign _6345 = _6340[4:4];
    assign _6344 = _6340[3:3];
    assign _6343 = _6340[2:2];
    assign _6342 = _6340[1:1];
    assign _6338 = _6330[7:7];
    assign _6337 = _6330[6:6];
    assign _6336 = _6330[5:5];
    assign _6335 = _6330[4:4];
    assign _6334 = _6330[3:3];
    assign _6333 = _6330[2:2];
    assign _6332 = _6330[1:1];
    assign _3044 = _382[127:120];
    assign _3043 = _382[119:112];
    assign _3042 = _382[111:104];
    assign _3041 = _382[103:96];
    assign _3040 = _382[95:88];
    assign _3039 = _382[87:80];
    assign _3038 = _382[79:72];
    assign _3037 = _382[71:64];
    assign _3036 = _382[63:56];
    assign _3035 = _382[55:48];
    assign _3034 = _382[47:40];
    assign _3033 = _382[39:32];
    assign _3032 = _382[31:24];
    assign _3031 = _382[23:16];
    assign _3030 = _382[15:8];
    assign _3029 = _382[7:0];
    always @* begin
        case (_2240)
        0:
            _2634 = f_pkt_wa0;
        1:
            _2634 = f_pkt_wa1;
        2:
            _2634 = _2633;
        default:
            _2634 = _2633;
        endcase
    end
    assign _2812 = f_pkt_addr0[11:0];
    assign _6531 = f_pkt_addr0[11:0];
    assign _6532 = f_pkt_acc0 ? _6531 : f_pkt_wa0;
    assign _231 = _6532;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pkt_wa0 <= _1791;
        else
            f_pkt_wa0 <= _231;
    end
    assign _2813 = f_pkt_tx_req0 ? _2812 : f_pkt_wa0;
    assign _2809 = f_pkt_addr1[11:0];
    assign _6533 = f_pkt_addr1[11:0];
    assign _6534 = f_pkt_acc1 ? _6533 : f_pkt_wa1;
    assign _232 = _6534;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pkt_wa1 <= _1791;
        else
            f_pkt_wa1 <= _232;
    end
    assign _2810 = f_pkt_tx_req1 ? _2809 : f_pkt_wa1;
    assign _1895 = ~ f_sweeping;
    assign _6559 = 12'b000000000001;
    assign _6560 = _6544 + _6559;
    assign _6561 = _6558 ? _6560 : _6549;
    assign _6562 = _4595 ? _6561 : _6549;
    assign _6548 = _6546 + _6559;
    assign _6549 = _6541 ? _6548 : _6544;
    assign _6563 = _4590 ? _6562 : _6549;
    assign _233 = _6563;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6544 <= _1791;
        else
            _6544 <= _233;
    end
    assign _6567 = _6558 ? _6544 : _6566;
    assign _6568 = _4595 ? _6567 : _6566;
    assign _6545 = _1840[11:8];
    assign _6546 = { _6545,
                     _1759 };
    assign _6564 = _1840[11:0];
    assign _6565 = _1869 ? _6564 : _1882;
    assign _6566 = _6541 ? _6546 : _6565;
    assign _6569 = _4590 ? _6568 : _6566;
    assign _234 = _6569;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1882 <= _1791;
        else
            _1882 <= _234;
    end
    assign _1883 = { gnd,
                     _1882 };
    assign _1889 = _1883 < _1888;
    assign _1890 = _1879 & _1889;
    assign _6573 = ~ _6572;
    assign _6574 = f_pkt_gh & _6573;
    assign _235 = _6574;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3022 <= _1547;
        else
            _3022 <= _235;
    end
    assign _6588 = _2240 == _1776;
    assign _6589 = f_rmw_go & _6588;
    assign _6580 = _6558 ? _1547 : _6578;
    assign _6581 = _4595 ? _6580 : _6578;
    assign _6576 = _1869 ? _3366 : _1879;
    assign _6578 = _6541 ? _1547 : _6576;
    assign _6582 = _4590 ? _6581 : _6578;
    assign _236 = _6582;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1879 <= _1547;
        else
            _1879 <= _236;
    end
    assign _6583 = _1896 ? _1879 : _6572;
    assign _237 = _6583;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6572 <= _1547;
        else
            _6572 <= _237;
    end
    assign _6585 = ~ _6572;
    assign _2776 = f_pkt_tx_req1 | _2769;
    assign _2777 = ~ _2776;
    assign _2773 = f_pkt_tx_req0 | _2743;
    assign _2774 = ~ _2773;
    assign _2775 = _2722 & _2774;
    assign _2778 = _2775 & _2777;
    assign f_pkt_gh = _2778 & _2781;
    assign _6586 = f_pkt_gh & _6585;
    assign _6590 = _6586 | _6589;
    assign _6592 = _6590 ? _1547 : _2781;
    assign _6594 = _1896 ? _3366 : _6592;
    assign _6596 = f_spec_we ? _1547 : _6594;
    assign _238 = _6596;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2781 <= _1547;
        else
            _2781 <= _238;
    end
    assign _6597 = _2781 | _3022;
    assign _239 = _6597;
    assign _1891 = _239 | _1890;
    assign _1892 = _1876 & _1891;
    assign _1893 = ~ _1892;
    assign _6601 = _1735 ? _1547 : _6599;
    assign _6602 = _4595 ? _6601 : _6599;
    assign _6599 = _6541 ? _3366 : _6556;
    assign _6603 = _4590 ? _6602 : _6599;
    assign _240 = _6603;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6556 <= _1547;
        else
            _6556 <= _240;
    end
    assign _6557 = ~ _6556;
    assign _6552 = _1743 == _3331;
    assign _6550 = _1735 & _1740;
    assign _6553 = _6550 & _6552;
    assign _6558 = _6553 & _6557;
    assign _6610 = _6558 ? _3366 : _6608;
    assign _6611 = _4595 ? _6610 : _6608;
    assign _1868 = _1743 == _3331;
    assign _1869 = _1742 & _1868;
    assign _6606 = _1869 ? _3366 : _1547;
    assign _6540 = _1743 == _3331;
    assign _6536 = _1733 == _1776;
    assign _6537 = _1730 & _6536;
    assign _6538 = _6537 & _1740;
    assign _6541 = _6538 & _6540;
    assign _6608 = _6541 ? _3366 : _6606;
    assign _6612 = _4590 ? _6611 : _6608;
    assign _241 = _6612;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1876 <= _1547;
        else
            _1876 <= _241;
    end
    assign _1894 = _1876 & _1893;
    assign _1896 = _1894 & _1895;
    assign _6613 = _1896 ? _1882 : _2633;
    assign _242 = _6613;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2633 <= _1791;
        else
            _2633 <= _242;
    end
    assign _2768 = _2167 & _1909;
    assign _2769 = _2768 & f_pkt_wv1;
    assign _2269 = f_pkt_addr1 < _1888;
    assign _2270 = ~ _2269;
    assign _2264 = { gnd,
                     _2248 };
    assign _6621 = _354[1:1];
    assign _6622 = ~ _6621;
    assign _6617 = _1840[4:0];
    assign _6619 = _6617 == _3219;
    assign _6614 = _1840[5:5];
    assign _6616 = _6614 == _3366;
    assign _6620 = _6616 & _6619;
    assign _6623 = _6620 & _6622;
    assign _6624 = _6623 ? _1759 : _2261;
    assign _6625 = _4693 ? _6624 : _2261;
    assign _243 = _6625;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2261 <= _1784;
        else
            _2261 <= _243;
    end
    assign _6633 = _354[1:1];
    assign _6634 = ~ _6633;
    assign _6629 = _1840[4:0];
    assign _6631 = _6629 == _3225;
    assign _6626 = _1840[5:5];
    assign _6628 = _6626 == _3366;
    assign _6632 = _6628 & _6631;
    assign _6635 = _6632 & _6634;
    assign _6636 = _6635 ? _1759 : _2257;
    assign _6637 = _4693 ? _6636 : _2257;
    assign _244 = _6637;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2257 <= _1784;
        else
            _2257 <= _244;
    end
    assign _2258 = _2257[3:0];
    assign _2262 = { _2258,
                     _2261 };
    assign _2263 = { gnd,
                     _2262 };
    assign f_pkt_addr1 = _2263 + _2264;
    assign _2266 = f_pkt_addr1[12:12];
    assign _2267 = ~ _2266;
    assign _6645 = _354[1:1];
    assign _6646 = ~ _6645;
    assign _6641 = _1840[4:0];
    assign _6643 = _6641 == _3231;
    assign _6638 = _1840[5:5];
    assign _6640 = _6638 == _3366;
    assign _6644 = _6640 & _6643;
    assign _6647 = _6644 & _6646;
    assign _6648 = _6647 ? _1759 : _2252;
    assign _6649 = _4693 ? _6648 : _2252;
    assign _245 = _6649;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2252 <= _1784;
        else
            _2252 <= _245;
    end
    assign _2249 = _2166[3:0];
    assign _2253 = { _2249,
                     _2252 };
    assign _6663 = _2248 + _6559;
    assign _6660 = _2248 + _6559;
    assign _6658 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6661 = _6658 ? _6660 : _2248;
    assign _2242 = _2240 == _1775;
    assign f_pkt_wr1 = f_rmw_go & _2242;
    assign _6651 = f_pkt_wr1 ? _1547 : f_pkt_wv1;
    assign _6653 = f_pkt_acc1 ? _3366 : _6651;
    assign _6655 = f_spec_we ? _1547 : _6653;
    assign _246 = _6655;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pkt_wv1 <= _1547;
        else
            f_pkt_wv1 <= _246;
    end
    assign _2215 = ~ f_pkt_wv1;
    assign _2244 = _2215 | f_pkt_wr1;
    assign _2210 = _2167 & _1909;
    assign f_pkt_push1 = _2209 & _2210;
    assign _2245 = f_pkt_push1 & _2244;
    assign f_pkt_acc1 = _2245 & _2271;
    assign _6664 = f_pkt_acc1 ? _6663 : _6661;
    assign _6666 = _6657 ? _1791 : _6664;
    assign _247 = _6666;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2248 <= _1791;
        else
            _2248 <= _247;
    end
    assign _2254 = _2248 < _2253;
    assign _2268 = _2254 & _2267;
    assign _2271 = _2268 & _2270;
    assign _6673 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6675 = _6657 ? _1547 : _6673;
    assign _6677 = _6672 ? _1547 : _6675;
    assign _248 = _6677;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2764 <= _1547;
        else
            _2764 <= _248;
    end
    assign _2765 = ~ _2764;
    assign _2760 = ~ _2759;
    assign _6679 = _6657 ? _3366 : _2753;
    assign _6681 = _6672 ? _1547 : _6679;
    assign _249 = _6681;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2753 <= _1547;
        else
            _2753 <= _249;
    end
    assign _2749 = ~ _1909;
    assign _2750 = _2167 & _2749;
    assign _2754 = _2750 & _2753;
    assign _2756 = _2754 & _2755;
    assign _2761 = _2756 & _2760;
    assign _2766 = _2761 & _2765;
    assign f_pkt_tx_req1 = _2766 & _2271;
    assign _2770 = f_pkt_tx_req1 | _2769;
    assign _6733 = f_pkt_wr0 ? _1547 : f_pkt_wv0;
    assign _2617 = f_pkt_addr0 < _1888;
    assign _2618 = ~ _2617;
    assign _2612 = { gnd,
                     _2596 };
    assign _6689 = _354[0:0];
    assign _6690 = ~ _6689;
    assign _6685 = _1840[4:0];
    assign _6687 = _6685 == _3219;
    assign _6682 = _1840[5:5];
    assign _6684 = _6682 == _1547;
    assign _6688 = _6684 & _6687;
    assign _6691 = _6688 & _6690;
    assign _6692 = _6691 ? _1759 : _2609;
    assign _6693 = _4693 ? _6692 : _2609;
    assign _250 = _6693;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2609 <= _1784;
        else
            _2609 <= _250;
    end
    assign _6701 = _354[0:0];
    assign _6702 = ~ _6701;
    assign _6697 = _1840[4:0];
    assign _6699 = _6697 == _3225;
    assign _6694 = _1840[5:5];
    assign _6696 = _6694 == _1547;
    assign _6700 = _6696 & _6699;
    assign _6703 = _6700 & _6702;
    assign _6704 = _6703 ? _1759 : _2605;
    assign _6705 = _4693 ? _6704 : _2605;
    assign _251 = _6705;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2605 <= _1784;
        else
            _2605 <= _251;
    end
    assign _2606 = _2605[3:0];
    assign _2610 = { _2606,
                     _2609 };
    assign _2611 = { gnd,
                     _2610 };
    assign f_pkt_addr0 = _2611 + _2612;
    assign _2614 = f_pkt_addr0[12:12];
    assign _2615 = ~ _2614;
    assign _6713 = _354[0:0];
    assign _6714 = ~ _6713;
    assign _6709 = _1840[4:0];
    assign _6711 = _6709 == _3231;
    assign _6706 = _1840[5:5];
    assign _6708 = _6706 == _1547;
    assign _6712 = _6708 & _6711;
    assign _6715 = _6712 & _6714;
    assign _6716 = _6715 ? _1759 : _2600;
    assign _6717 = _4693 ? _6716 : _2600;
    assign _252 = _6717;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2600 <= _1784;
        else
            _2600 <= _252;
    end
    assign _2597 = _2539[3:0];
    assign _2601 = { _2597,
                     _2600 };
    assign _6723 = _2596 + _6559;
    assign _6720 = _2596 + _6559;
    assign _6718 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6721 = _6718 ? _6720 : _2596;
    assign _6724 = f_pkt_acc0 ? _6723 : _6721;
    assign _6726 = _6096 ? _1791 : _6724;
    assign _253 = _6726;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2596 <= _1791;
        else
            _2596 <= _253;
    end
    assign _2602 = _2596 < _2601;
    assign _2616 = _2602 & _2615;
    assign _2619 = _2616 & _2618;
    assign _6729 = f_pkt_g1 ? _1775 : _1776;
    assign _6731 = f_pkt_g0 ? _3483 : _6729;
    assign _254 = _6731;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2240 <= _3483;
        else
            _2240 <= _254;
    end
    assign _2590 = _2240 == _3483;
    assign f_pkt_wr0 = f_rmw_go & _2590;
    assign _2588 = ~ f_pkt_wv0;
    assign _2592 = _2588 | f_pkt_wr0;
    assign _2583 = _2540 & _2285;
    assign f_pkt_push0 = _2582 & _2583;
    assign _2593 = f_pkt_push0 & _2592;
    assign f_pkt_acc0 = _2593 & _2619;
    assign _6735 = f_pkt_acc0 ? _3366 : _6733;
    assign _6737 = f_spec_we ? _1547 : _6735;
    assign _255 = _6737;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pkt_wv0 <= _1547;
        else
            f_pkt_wv0 <= _255;
    end
    assign _2742 = _2540 & _2285;
    assign _2743 = _2742 & f_pkt_wv0;
    assign _2746 = f_pkt_tx_req0 | _2743;
    assign _2747 = ~ _2746;
    assign _2748 = _2722 & _2747;
    assign f_pkt_g1 = _2748 & _2770;
    assign _2811 = f_pkt_g1 ? _2810 : _2633;
    assign _2814 = f_pkt_g0 ? _2813 : _2811;
    assign _2236 = ~ _2235;
    assign f_rmw_go = _2218 & _2236;
    assign _2815 = f_rmw_go ? _2634 : _2814;
    assign _6738 = _2815[3:0];
    assign _256 = _6738;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3028 <= _2712;
        else
            _3028 <= _256;
    end
    always @* begin
        case (_3028)
        0:
            _3045 = _3029;
        1:
            _3045 = _3030;
        2:
            _3045 = _3031;
        3:
            _3045 = _3032;
        4:
            _3045 = _3033;
        5:
            _3045 = _3034;
        6:
            _3045 = _3035;
        7:
            _3045 = _3036;
        8:
            _3045 = _3037;
        9:
            _3045 = _3038;
        10:
            _3045 = _3039;
        11:
            _3045 = _3040;
        12:
            _3045 = _3041;
        13:
            _3045 = _3042;
        14:
            _3045 = _3043;
        default:
            _3045 = _3044;
        endcase
    end
    assign _6739 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6741 = _6096 ? _1547 : _6739;
    assign _6743 = _6094 ? _1547 : _6741;
    assign _257 = _6743;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2738 <= _1547;
        else
            _2738 <= _257;
    end
    assign _6747 = _2738 ? _3045 : _6746;
    assign _258 = _6747;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6746 <= _1784;
        else
            _6746 <= _258;
    end
    assign _259 = _6746;
    assign _5234 = _5046 == _3261;
    assign _5235 = _5043 & _5234;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5236 <= _631;
        else
            if (_5235)
                _5236 <= _5036;
    end
    assign _5228 = _5046 == _3255;
    assign _5229 = _5043 & _5228;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5230 <= _631;
        else
            if (_5229)
                _5230 <= _5036;
    end
    assign _5222 = _5046 == _3249;
    assign _5223 = _5043 & _5222;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5224 <= _631;
        else
            if (_5223)
                _5224 <= _5036;
    end
    assign _5216 = _5046 == _3243;
    assign _5217 = _5043 & _5216;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5218 <= _631;
        else
            if (_5217)
                _5218 <= _5036;
    end
    assign _5210 = _5046 == _3237;
    assign _5211 = _5043 & _5210;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5212 <= _631;
        else
            if (_5211)
                _5212 <= _5036;
    end
    assign _5204 = _5046 == _3231;
    assign _5205 = _5043 & _5204;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5206 <= _631;
        else
            if (_5205)
                _5206 <= _5036;
    end
    assign _5198 = _5046 == _3225;
    assign _5199 = _5043 & _5198;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5200 <= _631;
        else
            if (_5199)
                _5200 <= _5036;
    end
    assign _5192 = _5046 == _3219;
    assign _5193 = _5043 & _5192;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5194 <= _631;
        else
            if (_5193)
                _5194 <= _5036;
    end
    assign _5186 = _5046 == _3213;
    assign _5187 = _5043 & _5186;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5188 <= _631;
        else
            if (_5187)
                _5188 <= _5036;
    end
    assign _5180 = _5046 == _3207;
    assign _5181 = _5043 & _5180;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5182 <= _631;
        else
            if (_5181)
                _5182 <= _5036;
    end
    assign _5174 = _5046 == _3201;
    assign _5175 = _5043 & _5174;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5176 <= _631;
        else
            if (_5175)
                _5176 <= _5036;
    end
    assign _5168 = _5046 == _3195;
    assign _5169 = _5043 & _5168;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5170 <= _631;
        else
            if (_5169)
                _5170 <= _5036;
    end
    assign _5162 = _5046 == _3189;
    assign _5163 = _5043 & _5162;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5164 <= _631;
        else
            if (_5163)
                _5164 <= _5036;
    end
    assign _5156 = _5046 == _3183;
    assign _5157 = _5043 & _5156;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5158 <= _631;
        else
            if (_5157)
                _5158 <= _5036;
    end
    assign _5150 = _5046 == _3177;
    assign _5151 = _5043 & _5150;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5152 <= _631;
        else
            if (_5151)
                _5152 <= _5036;
    end
    assign _5144 = _5046 == _3171;
    assign _5145 = _5043 & _5144;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5146 <= _631;
        else
            if (_5145)
                _5146 <= _5036;
    end
    assign _5138 = _5046 == _3165;
    assign _5139 = _5043 & _5138;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5140 <= _631;
        else
            if (_5139)
                _5140 <= _5036;
    end
    assign _5132 = _5046 == _3159;
    assign _5133 = _5043 & _5132;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5134 <= _631;
        else
            if (_5133)
                _5134 <= _5036;
    end
    assign _5126 = _5046 == _3153;
    assign _5127 = _5043 & _5126;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5128 <= _631;
        else
            if (_5127)
                _5128 <= _5036;
    end
    assign _5120 = _5046 == _3147;
    assign _5121 = _5043 & _5120;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5122 <= _631;
        else
            if (_5121)
                _5122 <= _5036;
    end
    assign _5114 = _5046 == _3141;
    assign _5115 = _5043 & _5114;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5116 <= _631;
        else
            if (_5115)
                _5116 <= _5036;
    end
    assign _5108 = _5046 == _3135;
    assign _5109 = _5043 & _5108;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5110 <= _631;
        else
            if (_5109)
                _5110 <= _5036;
    end
    assign _5102 = _5046 == _3129;
    assign _5103 = _5043 & _5102;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5104 <= _631;
        else
            if (_5103)
                _5104 <= _5036;
    end
    assign _5096 = _5046 == _3123;
    assign _5097 = _5043 & _5096;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5098 <= _631;
        else
            if (_5097)
                _5098 <= _5036;
    end
    assign _5090 = _5046 == _3117;
    assign _5091 = _5043 & _5090;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5092 <= _631;
        else
            if (_5091)
                _5092 <= _5036;
    end
    assign _5084 = _5046 == _3111;
    assign _5085 = _5043 & _5084;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5086 <= _631;
        else
            if (_5085)
                _5086 <= _5036;
    end
    assign _5078 = _5046 == _3105;
    assign _5079 = _5043 & _5078;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5080 <= _631;
        else
            if (_5079)
                _5080 <= _5036;
    end
    assign _5072 = _5046 == _3099;
    assign _5073 = _5043 & _5072;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5074 <= _631;
        else
            if (_5073)
                _5074 <= _5036;
    end
    assign _5066 = _5046 == _3093;
    assign _5067 = _5043 & _5066;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5068 <= _631;
        else
            if (_5067)
                _5068 <= _5036;
    end
    assign _5060 = _5046 == _3087;
    assign _5061 = _5043 & _5060;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5062 <= _631;
        else
            if (_5061)
                _5062 <= _5036;
    end
    assign _5054 = _5046 == _3081;
    assign _5055 = _5043 & _5054;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5056 <= _631;
        else
            if (_5055)
                _5056 <= _5036;
    end
    assign _6749 = _5046 + _3081;
    assign _6750 = _5043 ? _6749 : _5046;
    assign _260 = _6750;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5046 <= _3075;
        else
            _5046 <= _260;
    end
    assign _5048 = _5046 == _3075;
    assign _5049 = _5043 & _5048;
    assign _6758 = _6757 ? g_byte_0 : _6755;
    assign _6756 = _6752 ? g_byte_0 : _6755;
    assign _6759 = _4248 ? _6758 : _6756;
    assign _261 = _6759;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6755 <= _1784;
        else
            _6755 <= _261;
    end
    assign _6911 = _4241 ? _6755 : g_byte_0;
    assign _6767 = _6766 ? f_eng_d : _6764;
    assign _6765 = _6761 ? f_eng_d : _6764;
    assign _6768 = _4310 ? _6767 : _6765;
    assign _6769 = _276 ? _6764 : _6768;
    assign _262 = _6769;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6764 <= _1784;
        else
            _6764 <= _262;
    end
    assign _5016 = f_rx_sr[0:0];
    assign _5018 = { _5016,
                     _1771 };
    assign _5014 = f_rx_sr[7:7];
    assign _5015 = { _1771,
                     _5014 };
    assign _5019 = f_rx_msb ? _5018 : _5015;
    assign _5009 = f_rx_sr[1:0];
    assign _5011 = { _5009,
                     _8528 };
    assign _5007 = f_rx_sr[7:6];
    assign _5008 = { _8528,
                     _5007 };
    assign _5012 = f_rx_msb ? _5011 : _5008;
    assign _5002 = f_rx_sr[2:0];
    assign _5004 = { _5002,
                     _3075 };
    assign _5000 = f_rx_sr[7:5];
    assign _5001 = { _3075,
                     _5000 };
    assign _5005 = f_rx_msb ? _5004 : _5001;
    assign _4995 = f_rx_sr[3:0];
    assign _4997 = { _4995,
                     _2712 };
    assign _4993 = f_rx_sr[7:4];
    assign _4994 = { _2712,
                     _4993 };
    assign _4998 = f_rx_msb ? _4997 : _4994;
    assign _4988 = f_rx_sr[4:0];
    assign _4990 = { _4988,
                     _1555 };
    assign _4986 = f_rx_sr[7:3];
    assign _4987 = { _1555,
                     _4986 };
    assign _4991 = f_rx_msb ? _4990 : _4987;
    assign _4981 = f_rx_sr[5:0];
    assign _4983 = { _4981,
                     _3483 };
    assign _4979 = f_rx_sr[7:2];
    assign _4980 = { _3483,
                     _4979 };
    assign _4984 = f_rx_msb ? _4983 : _4980;
    assign _4974 = f_rx_sr[6:0];
    assign _4976 = { _4974,
                     _1547 };
    assign _4972 = f_rx_sr[7:1];
    assign _4973 = { _1547,
                     _4972 };
    assign _4977 = f_rx_msb ? _4976 : _4973;
    assign _6773 = f_a_rx_op == _1776;
    assign _6775 = _6773 ? _3366 : f_rx_msb;
    assign _6771 = f_a_rx_op == _1775;
    assign _6777 = _6771 ? _1547 : _6775;
    assign _6778 = f_act_en ? _6777 : f_rx_msb;
    assign _263 = _6778;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_rx_msb <= _1547;
        else
            f_rx_msb <= _263;
    end
    assign _4970 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4965 = f_rx_n[2:0];
    assign _4966 = _1555 - _4965;
    always @* begin
        case (_4966)
        0:
            _5020 = _4970;
        1:
            _5020 = _4977;
        2:
            _5020 = _4984;
        3:
            _5020 = _4991;
        4:
            _5020 = _4998;
        5:
            _5020 = _5005;
        6:
            _5020 = _5012;
        default:
            _5020 = _5019;
        endcase
    end
    assign _6796 = _5823[3:0];
    assign _6795 = f_rx_sr[3:0];
    assign _6797 = { _6795,
                     _6796 };
    assign _6793 = _5823[1:0];
    assign _6792 = f_rx_sr[5:0];
    assign _6794 = { _6792,
                     _6793 };
    assign _6790 = _5823[0:0];
    assign _6789 = f_rx_sr[6:0];
    assign _6791 = { _6789,
                     _6790 };
    always @* begin
        case (_5817)
        0:
            _6798 = _6791;
        1:
            _6798 = _6794;
        2:
            _6798 = _6797;
        default:
            _6798 = _5823;
        endcase
    end
    assign _6786 = f_rx_sr[7:4];
    assign _6785 = _5823[3:0];
    assign _6787 = { _6785,
                     _6786 };
    assign _6783 = f_rx_sr[7:2];
    assign _6782 = _5823[1:0];
    assign _6784 = { _6782,
                     _6783 };
    assign _6780 = f_rx_sr[7:1];
    always @* begin
        case (_5817)
        0:
            _5822 = _3436;
        1:
            _5822 = _3437;
        2:
            _5822 = _3438;
        default:
            _5822 = _1782;
        endcase
    end
    assign _5802 = _5800[7:4];
    assign _5803 = { _2712,
                     _5802 };
    assign _5798 = _5796[7:2];
    assign _5799 = { _3483,
                     _5798 };
    assign _5794 = _5792[7:1];
    assign _5795 = { _1547,
                     _5794 };
    assign _5788 = _461[2:2];
    assign _5789 = { _5788,
                     _5788 };
    assign _5790 = { _5789,
                     _5789 };
    assign _5791 = { _5790,
                     _5790 };
    assign _5792 = f_pins_s ^ _5791;
    assign _5787 = _5784[0:0];
    assign _5796 = _5787 ? _5795 : _5792;
    assign _5786 = _5784[1:1];
    assign _5800 = _5786 ? _5799 : _5796;
    assign _5785 = _5784[2:2];
    assign _5804 = _5785 ? _5803 : _5800;
    assign _5823 = _5804 & _5822;
    assign _6779 = _5823[0:0];
    assign _6781 = { _6779,
                     _6780 };
    always @* begin
        case (_5817)
        0:
            _6788 = _6781;
        1:
            _6788 = _6784;
        2:
            _6788 = _6787;
        default:
            _6788 = _5823;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6799 = f_rx_sr;
        1:
            _6799 = _6788;
        2:
            _6799 = _6798;
        default:
            _6799 = f_rx_sr;
        endcase
    end
    assign _6800 = f_act_en ? _6799 : f_rx_sr;
    assign _264 = _6800;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_rx_sr <= _1784;
        else
            f_rx_sr <= _264;
    end
    assign _5021 = f_partial ? _5020 : f_rx_sr;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_eng_d <= _1784;
        else
            f_eng_d <= _5021;
    end
    assign _6766 = f_eng_wait & f_eng_push;
    assign _6901 = _6766 ? f_eng_wait : _1547;
    assign _6760 = ~ f_eng_wait;
    assign _6761 = _6760 & f_eng_push;
    assign _6899 = _6761 ? _3366 : f_eng_wait;
    assign _6888 = _6886[3:0];
    assign _5815 = _5811[4:3];
    assign _6813 = _1759[4:0];
    assign _6809 = _1840[3:0];
    assign _6811 = _6809 == _2652;
    assign _6806 = _1840[4:4];
    assign _6807 = ~ _6806;
    assign _6804 = _1840[5:5];
    assign _6802 = _1743 == _1555;
    assign _6803 = _1742 & _6802;
    assign _6805 = _6803 & _6804;
    assign _6808 = _6805 & _6807;
    assign _6812 = _6808 & _6811;
    assign _6814 = _6812 ? _6813 : _5811;
    assign _265 = _6814;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5811 <= _3075;
        else
            _5811 <= _265;
    end
    assign _5812 = _5811[2:0];
    assign _5784 = _5783[2:0];
    assign _5813 = _5784 == _5812;
    assign _5816 = _5813 ? _5815 : _3483;
    assign _5782 = _5774[39:35];
    assign _5781 = _5774[34:30];
    assign _5780 = _5774[29:25];
    assign _5779 = _5774[24:20];
    assign _5778 = _5774[19:15];
    assign _5777 = _5774[14:10];
    assign _5776 = _5774[9:5];
    assign _6828 = _1759[4:0];
    assign _6825 = _1840[2:0];
    assign _6827 = _6825 == _1555;
    assign _6829 = _6827 ? _6828 : _5773;
    assign _6830 = _6824 ? _6829 : _5773;
    assign _266 = _6830;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5773 <= _3075;
        else
            _5773 <= _266;
    end
    assign _6834 = _1759[4:0];
    assign _6831 = _1840[2:0];
    assign _6833 = _6831 == _3295;
    assign _6835 = _6833 ? _6834 : _5770;
    assign _6836 = _6824 ? _6835 : _5770;
    assign _267 = _6836;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5770 <= _3081;
        else
            _5770 <= _267;
    end
    assign _6840 = _1759[4:0];
    assign _6837 = _1840[2:0];
    assign _6839 = _6837 == _3301;
    assign _6841 = _6839 ? _6840 : _5767;
    assign _6842 = _6824 ? _6841 : _5767;
    assign _268 = _6842;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5767 <= _3087;
        else
            _5767 <= _268;
    end
    assign _6846 = _1759[4:0];
    assign _6843 = _1840[2:0];
    assign _6845 = _6843 == _3307;
    assign _6847 = _6845 ? _6846 : _5764;
    assign _6848 = _6824 ? _6847 : _5764;
    assign _269 = _6848;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5764 <= _3093;
        else
            _5764 <= _269;
    end
    assign _6852 = _1759[4:0];
    assign _6849 = _1840[2:0];
    assign _6851 = _6849 == _3313;
    assign _6853 = _6851 ? _6852 : _5761;
    assign _6854 = _6824 ? _6853 : _5761;
    assign _270 = _6854;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5761 <= _3099;
        else
            _5761 <= _270;
    end
    assign _6858 = _1759[4:0];
    assign _6855 = _1840[2:0];
    assign _6857 = _6855 == _3319;
    assign _6859 = _6857 ? _6858 : _5758;
    assign _6860 = _6824 ? _6859 : _5758;
    assign _271 = _6860;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5758 <= _3105;
        else
            _5758 <= _271;
    end
    assign _6864 = _1759[4:0];
    assign _6861 = _1840[2:0];
    assign _6863 = _6861 == _3325;
    assign _6865 = _6863 ? _6864 : _5755;
    assign _6866 = _6824 ? _6865 : _5755;
    assign _272 = _6866;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5755 <= _3111;
        else
            _5755 <= _272;
    end
    assign _6870 = _1759[4:0];
    assign _6867 = _1840[2:0];
    assign _6869 = _6867 == _3331;
    assign _6871 = _6869 ? _6870 : _5752;
    assign _6822 = _1840[3:3];
    assign _6823 = ~ _6822;
    assign _6820 = _1840[4:4];
    assign _6818 = _1840[5:5];
    assign _6816 = _1743 == _1555;
    assign _6817 = _1742 & _6816;
    assign _6819 = _6817 & _6818;
    assign _6821 = _6819 & _6820;
    assign _6824 = _6821 & _6823;
    assign _6872 = _6824 ? _6871 : _5752;
    assign _273 = _6872;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5752 <= _3117;
        else
            _5752 <= _273;
    end
    assign _5774 = { _5752,
                     _5755,
                     _5758,
                     _5761,
                     _5764,
                     _5767,
                     _5770,
                     _5773 };
    assign _5775 = _5774[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5783 = _5775;
        1:
            _5783 = _5776;
        2:
            _5783 = _5777;
        3:
            _5783 = _5778;
        4:
            _5783 = _5779;
        5:
            _5783 = _5780;
        6:
            _5783 = _5781;
        default:
            _5783 = _5782;
        endcase
    end
    assign _5805 = _5783[4:3];
    assign _5807 = _5805 == _3483;
    assign _5808 = ~ _5807;
    assign _5817 = _5808 ? _5805 : _5816;
    always @* begin
        case (_5817)
        0:
            _6885 = _3081;
        1:
            _6885 = _3087;
        2:
            _6885 = _3099;
        default:
            _6885 = _3123;
        endcase
    end
    assign _6880 = { gnd,
                     f_rx_n };
    assign _6886 = _6880 + _6885;
    assign _6887 = _3123 < _6886;
    assign _6890 = _6887 ? _2672 : _6888;
    assign _6876 = f_a_rx_op == _3508;
    assign _6878 = _6876 ? _2712 : f_rx_n;
    assign _6874 = f_a_rx_op == _1776;
    assign _6891 = _6874 ? _6890 : _6878;
    assign _6873 = f_a_rx_op == _1775;
    assign _6892 = _6873 ? _6890 : _6891;
    assign _6893 = f_act_en ? _6892 : f_rx_n;
    assign _274 = _6893;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_rx_n <= _2712;
        else
            f_rx_n <= _274;
    end
    assign _4297 = f_rx_n == _2712;
    assign _4298 = ~ _4297;
    assign _3432 = _1126[102:100];
    assign _3431 = _1120[102:100];
    assign _3430 = _1114[102:100];
    assign _3429 = _486[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3429;
        1:
            f_w_rx_pin = _3430;
        2:
            f_w_rx_pin = _3431;
        default:
            f_w_rx_pin = _3432;
        endcase
    end
    assign _4290 = f_w_rx_pin[0:0];
    assign _4289 = ~ f_entry_now;
    assign f_partial = _4289 & _4290;
    assign _4292 = ~ f_partial;
    assign _4299 = _4292 | _4298;
    assign _3424 = _1126[97:96];
    assign _3423 = _1120[97:96];
    assign _3422 = _1114[97:96];
    assign _3421 = _486[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3421;
        1:
            f_w_rx_op = _3422;
        2:
            f_w_rx_op = _3423;
        default:
            f_w_rx_op = _3424;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3483 : f_w_rx_op;
    assign _4287 = f_a_rx_op == _3508;
    assign _4288 = f_act_en & _4287;
    assign _4300 = _4288 & _4299;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_eng_push <= _1547;
        else
            f_eng_push <= _4300;
    end
    assign _4309 = f_eng_wait | f_eng_push;
    assign _4306 = _4241 | _4244;
    assign _4307 = ~ _4306;
    assign _4305 = ~ _4205;
    assign _4308 = _4305 & _4307;
    assign _4310 = _4308 & _4309;
    assign _6902 = _4310 ? _6901 : _6899;
    assign _5855 = _1693[6:6];
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6896 <= _1547;
        else
            _6896 <= f_viol_now;
    end
    assign _275 = _6896;
    assign _6897 = _275 & _5855;
    assign _276 = _6897;
    assign _6904 = _276 ? _1547 : _6902;
    assign _277 = _6904;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_eng_wait <= _1547;
        else
            f_eng_wait <= _277;
    end
    assign _6910 = f_eng_wait ? _6764 : f_eng_d;
    assign _6757 = _4241 & _4244;
    assign _6908 = _6757 ? _4241 : _1547;
    assign _4242 = _2167 & _1909;
    assign _4243 = ~ _4242;
    assign _2204 = ~ g_rx_push;
    assign _2198 = g_bitpos_0 + _3295;
    assign _2193 = ~ _2115;
    assign g_tx_bit_0 = _2183 & _2191;
    assign _2194 = g_tx_bit_0 & _2193;
    assign _2195 = _2194 & g_data_left_0;
    assign _2196 = _2151 | _2195;
    assign _2199 = _2196 ? _2198 : g_bitpos_0;
    assign _2201 = _2199 == _1555;
    assign _2202 = ~ _2201;
    assign _2163 = _2162 & _1909;
    assign _2203 = _2163 & _2202;
    assign _2205 = _2203 & _2204;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2208 <= _1547;
        else
            _2208 <= _2205;
    end
    assign _2156 = g_bitpos_0 == _3331;
    assign g_rx_push = _2151 & _2156;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_push_r <= _1547;
        else
            g_push_r <= g_rx_push;
    end
    assign _2209 = g_push_r | _2208;
    assign _4244 = _2209 & _4243;
    assign _6751 = ~ _4241;
    assign _6752 = _6751 & _4244;
    assign _6906 = _6752 ? _3366 : _4241;
    assign _6909 = _4248 ? _6908 : _6906;
    assign _278 = _6909;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4241 <= _1547;
        else
            _4241 <= _278;
    end
    assign _4247 = _4241 | _4244;
    assign _4246 = ~ _4205;
    assign _4248 = _4246 & _4247;
    assign _6912 = _4248 ? _6911 : _6910;
    assign _6913 = _4205 ? g_byte : _6912;
    assign _279 = _6913;
    assign _280 = _279;
    assign _5035 = { gnd,
                     _280 };
    assign _6914 = _6317 ? _1759 : _5033;
    assign _281 = _6914;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5033 <= _1784;
        else
            _5033 <= _281;
    end
    assign _6915 = _1840[15:15];
    assign _6316 = _1743 == _3313;
    assign _6317 = _1742 & _6316;
    assign _6916 = _6317 ? _6915 : _5030;
    assign _282 = _6916;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5030 <= _1547;
        else
            _5030 <= _282;
    end
    assign _5034 = { _5030,
                     _5033 };
    assign _5036 = _317 ? _5035 : _5034;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5050 <= _631;
        else
            if (_5049)
                _5050 <= _5036;
    end
    assign _6922 = _5027 + _3081;
    assign _6919 = ~ f_tx_empty;
    assign _4435 = ~ _1909;
    assign _4436 = _2167 & _4435;
    assign _4437 = ~ _4436;
    assign _4438 = _4434 & _4437;
    assign _4428 = ~ _2285;
    assign _4429 = _2540 & _4428;
    assign _4430 = ~ _4429;
    assign _4431 = _4427 & _4430;
    assign _4439 = _4431 | _4438;
    assign _4389 = f_a_tx_op == _1776;
    assign _4383 = _607[28:27];
    assign _4382 = _567[28:27];
    assign _4384 = _593 ? _4383 : _4382;
    assign _4380 = _1126[95:94];
    assign _4379 = _1120[95:94];
    assign _4378 = _1114[95:94];
    assign _4377 = _486[95:94];
    always @* begin
        case (f_winner)
        0:
            _4381 = _4377;
        1:
            _4381 = _4378;
        2:
            _4381 = _4379;
        default:
            _4381 = _4380;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4384 : _4381;
    assign _4387 = f_a_tx_op == _1775;
    assign _4390 = _4387 | _4389;
    assign _6917 = f_act_en & _4390;
    assign _6918 = _6917 | _4439;
    assign _283 = _6918;
    assign _6920 = _283 & _6919;
    assign _6923 = _6920 ? _6922 : _5027;
    assign _284 = _6923;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _5027 <= _3075;
        else
            _5027 <= _284;
    end
    always @* begin
        case (_5027)
        0:
            _5237 = _5050;
        1:
            _5237 = _5056;
        2:
            _5237 = _5062;
        3:
            _5237 = _5068;
        4:
            _5237 = _5074;
        5:
            _5237 = _5080;
        6:
            _5237 = _5086;
        7:
            _5237 = _5092;
        8:
            _5237 = _5098;
        9:
            _5237 = _5104;
        10:
            _5237 = _5110;
        11:
            _5237 = _5116;
        12:
            _5237 = _5122;
        13:
            _5237 = _5128;
        14:
            _5237 = _5134;
        15:
            _5237 = _5140;
        16:
            _5237 = _5146;
        17:
            _5237 = _5152;
        18:
            _5237 = _5158;
        19:
            _5237 = _5164;
        20:
            _5237 = _5170;
        21:
            _5237 = _5176;
        22:
            _5237 = _5182;
        23:
            _5237 = _5188;
        24:
            _5237 = _5194;
        25:
            _5237 = _5200;
        26:
            _5237 = _5206;
        27:
            _5237 = _5212;
        28:
            _5237 = _5218;
        29:
            _5237 = _5224;
        30:
            _5237 = _5230;
        default:
            _5237 = _5236;
        endcase
    end
    assign _5238 = _5237[7:0];
    assign _6325 = ~ _2285;
    assign _6326 = _2540 & _6325;
    assign _6327 = _6326 ? _259 : _5238;
    assign _285 = _2733;
    assign _4401 = ~ _285;
    assign _4399 = ~ _2285;
    assign _4400 = _2540 & _4399;
    assign _4402 = _4400 ? _4401 : f_tx_empty;
    assign _6329 = _4402 ? _1782 : _6327;
    assign _6930 = g_byte[7:1];
    assign _6931 = { _4511,
                     _6930 };
    assign _6928 = g_byte[6:0];
    assign _6929 = { _6928,
                     _4511 };
    assign _6932 = _6324 ? _6931 : _6929;
    assign _6933 = _2524 ? _6932 : _6927;
    assign _6934 = _2511 ? _6933 : _6927;
    assign _6935 = _2489 ? _6934 : _6927;
    assign _6936 = _4520 ? _6927 : _6935;
    assign _6924 = g_data_left ? _6330 : g_byte;
    assign _6925 = _2488 ? g_byte : _6924;
    assign _6926 = _2564 ? _6925 : g_byte;
    assign _6927 = _2556 ? _6926 : g_byte;
    assign _6937 = _2475 ? _6936 : _6927;
    assign _286 = _6937;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_byte <= _1784;
        else
            g_byte <= _286;
    end
    assign _6330 = _4397 ? _6329 : g_byte;
    assign _6331 = _6330[0:0];
    assign _6339 = { _6331,
                     _6332,
                     _6333,
                     _6334,
                     _6335,
                     _6336,
                     _6337,
                     _6338 };
    assign _6324 = _2284[5:5];
    assign _6340 = _6324 ? _6330 : _6339;
    assign _6341 = _6340[0:0];
    assign _6945 = g_bitpos + _3295;
    assign _6946 = _2524 ? _6945 : _6943;
    assign _6947 = _2511 ? _6946 : _6943;
    assign _6948 = _2489 ? _6947 : _6943;
    assign _6949 = _4520 ? _6943 : _6948;
    assign _6939 = g_bitpos + _3295;
    assign _6940 = g_data_left ? _6939 : g_bitpos;
    assign _6941 = _2488 ? g_bitpos : _6940;
    assign _6942 = _2564 ? _6941 : g_bitpos;
    assign _6943 = _2556 ? _6942 : g_bitpos;
    assign _6950 = _2475 ? _6949 : _6943;
    assign _6952 = _4472 ? _1555 : _6950;
    assign _287 = _6952;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_bitpos <= _1555;
        else
            g_bitpos <= _287;
    end
    always @* begin
        case (g_bitpos)
        0:
            _6349 = _6341;
        1:
            _6349 = _6342;
        2:
            _6349 = _6343;
        3:
            _6349 = _6344;
        4:
            _6349 = _6345;
        5:
            _6349 = _6346;
        6:
            _6349 = _6347;
        default:
            _6349 = _6348;
        endcase
    end
    assign _5691 = _2284[7:7];
    assign _6963 = _354[0:0];
    assign _6964 = ~ _6963;
    assign _6959 = _1840[4:0];
    assign _6961 = _6959 == _3147;
    assign _6956 = _1840[5:5];
    assign _6958 = _6956 == _1547;
    assign _6962 = _6958 & _6961;
    assign _6965 = _6962 & _6964;
    assign _6966 = _6965 ? _1759 : _6955;
    assign _6967 = _4693 ? _6966 : _6955;
    assign _288 = _6967;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6955 <= _1784;
        else
            _6955 <= _288;
    end
    assign _6978 = _354[0:0];
    assign _6979 = ~ _6978;
    assign _6974 = _1840[4:0];
    assign _6976 = _6974 == _3153;
    assign _6971 = _1840[5:5];
    assign _6973 = _6971 == _1547;
    assign _6977 = _6973 & _6976;
    assign _6980 = _6977 & _6979;
    assign _6981 = _6980 ? _1759 : _6970;
    assign _6982 = _4693 ? _6981 : _6970;
    assign _289 = _6982;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6970 <= _1784;
        else
            _6970 <= _289;
    end
    assign _6993 = _354[0:0];
    assign _6994 = ~ _6993;
    assign _6989 = _1840[4:0];
    assign _6991 = _6989 == _3159;
    assign _6986 = _1840[5:5];
    assign _6988 = _6986 == _1547;
    assign _6992 = _6988 & _6991;
    assign _6995 = _6992 & _6994;
    assign _6996 = _6995 ? _1759 : _6985;
    assign _6997 = _4693 ? _6996 : _6985;
    assign _290 = _6997;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6985 <= _1784;
        else
            _6985 <= _290;
    end
    assign _7008 = _354[0:0];
    assign _7009 = ~ _7008;
    assign _7004 = _1840[4:0];
    assign _7006 = _7004 == _3165;
    assign _7001 = _1840[5:5];
    assign _7003 = _7001 == _1547;
    assign _7007 = _7003 & _7006;
    assign _7010 = _7007 & _7009;
    assign _7011 = _7010 ? _1759 : _7000;
    assign _7012 = _4693 ? _7011 : _7000;
    assign _291 = _7012;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7000 <= _1784;
        else
            _7000 <= _291;
    end
    assign _7173 = { _7000,
                     _6985,
                     _6970,
                     _6955 };
    assign _7166 = g_crc[30:0];
    assign _7168 = { _7166,
                     _1547 };
    assign _7159 = g_crc[31:31];
    assign _7160 = _4511 ^ _7159;
    assign _7162 = _7160 ? _7139 : _1748;
    assign _7156 = g_crc[30:0];
    assign _7158 = { _7156,
                     _1547 };
    assign _7163 = _7158 ^ _7162;
    assign _7020 = _354[0:0];
    assign _7021 = ~ _7020;
    assign _7016 = _1840[4:0];
    assign _7018 = _7016 == _3207;
    assign _7013 = _1840[5:5];
    assign _7015 = _7013 == _1547;
    assign _7019 = _7015 & _7018;
    assign _7022 = _7019 & _7021;
    assign _7023 = _7022 ? _1759 : _6512;
    assign _7024 = _4693 ? _7023 : _6512;
    assign _292 = _7024;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6512 <= _1784;
        else
            _6512 <= _292;
    end
    assign _6513 = _6512[5:0];
    assign _7152 = g_cnt[5:0];
    assign _7153 = _7152 < _6513;
    assign _7154 = ~ _7153;
    assign _7147 = g_cnt[15:6];
    assign _7149 = _7147 == _1559;
    assign _7150 = ~ _7149;
    assign _7032 = _354[0:0];
    assign _7033 = ~ _7032;
    assign _7028 = _1840[4:0];
    assign _7030 = _7028 == _3117;
    assign _7025 = _1840[5:5];
    assign _7027 = _7025 == _1547;
    assign _7031 = _7027 & _7030;
    assign _7034 = _7031 & _7033;
    assign _7035 = _7034 ? _1759 : _2519;
    assign _7036 = _4693 ? _7035 : _2519;
    assign _293 = _7036;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2519 <= _1784;
        else
            _2519 <= _293;
    end
    assign _5597 = _2519[6:6];
    assign _7146 = ~ _5597;
    assign _7151 = _7146 | _7150;
    assign _7155 = _7151 | _7154;
    assign _7164 = _7155 ? _7163 : _7145;
    assign _7165 = _2511 ? _7164 : _7145;
    assign _7047 = _354[0:0];
    assign _7048 = ~ _7047;
    assign _7043 = _1840[4:0];
    assign _7045 = _7043 == _3111;
    assign _7040 = _1840[5:5];
    assign _7042 = _7040 == _1547;
    assign _7046 = _7042 & _7045;
    assign _7049 = _7046 & _7048;
    assign _7050 = _7049 ? _1759 : _7039;
    assign _7051 = _4693 ? _7050 : _7039;
    assign _294 = _7051;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7039 <= _1784;
        else
            _7039 <= _294;
    end
    assign _7066 = _7039[5:0];
    assign _7061 = g_left - _5570;
    assign _7062 = _5686 ? _7061 : _7059;
    assign _7063 = _2489 ? _7062 : _7059;
    assign _7064 = _4520 ? _7059 : _7063;
    assign _7055 = g_left - _5570;
    assign _7056 = g_data_left ? g_left : _7055;
    assign _7057 = _2488 ? g_left : _7056;
    assign _7058 = _2564 ? _7057 : g_left;
    assign _7059 = _2556 ? _7058 : g_left;
    assign _7065 = _2475 ? _7064 : _7059;
    assign _7067 = _7053 ? _7066 : _7065;
    assign _7069 = _4472 ? _8528 : _7067;
    assign _295 = _7069;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_left <= _8528;
        else
            g_left <= _295;
    end
    assign _2562 = g_left == _8528;
    assign _2563 = ~ _2562;
    assign _5684 = ~ g_data_left;
    assign _5683 = _2475 & _2489;
    assign _5685 = _5683 & _5684;
    assign _5686 = _5685 & _2563;
    assign _7169 = _5686 ? _7168 : _7165;
    assign _2489 = ~ _2488;
    assign _7170 = _2489 ? _7169 : _7145;
    assign _7171 = _4520 ? _7145 : _7170;
    assign _7080 = _354[0:0];
    assign _7081 = ~ _7080;
    assign _7076 = _1840[4:0];
    assign _7078 = _7076 == _3123;
    assign _7073 = _1840[5:5];
    assign _7075 = _7073 == _1547;
    assign _7079 = _7075 & _7078;
    assign _7082 = _7079 & _7081;
    assign _7083 = _7082 ? _1759 : _7072;
    assign _7084 = _4693 ? _7083 : _7072;
    assign _296 = _7084;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7072 <= _1784;
        else
            _7072 <= _296;
    end
    assign _7095 = _354[0:0];
    assign _7096 = ~ _7095;
    assign _7091 = _1840[4:0];
    assign _7093 = _7091 == _3129;
    assign _7088 = _1840[5:5];
    assign _7090 = _7088 == _1547;
    assign _7094 = _7090 & _7093;
    assign _7097 = _7094 & _7096;
    assign _7098 = _7097 ? _1759 : _7087;
    assign _7099 = _4693 ? _7098 : _7087;
    assign _297 = _7099;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7087 <= _1784;
        else
            _7087 <= _297;
    end
    assign _7110 = _354[0:0];
    assign _7111 = ~ _7110;
    assign _7106 = _1840[4:0];
    assign _7108 = _7106 == _3135;
    assign _7103 = _1840[5:5];
    assign _7105 = _7103 == _1547;
    assign _7109 = _7105 & _7108;
    assign _7112 = _7109 & _7111;
    assign _7113 = _7112 ? _1759 : _7102;
    assign _7114 = _4693 ? _7113 : _7102;
    assign _298 = _7114;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7102 <= _1784;
        else
            _7102 <= _298;
    end
    assign _7125 = _354[0:0];
    assign _7126 = ~ _7125;
    assign _7121 = _1840[4:0];
    assign _7123 = _7121 == _3141;
    assign _7118 = _1840[5:5];
    assign _7120 = _7118 == _1547;
    assign _7124 = _7120 & _7123;
    assign _7127 = _7124 & _7126;
    assign _7128 = _7127 ? _1759 : _7117;
    assign _7129 = _4693 ? _7128 : _7117;
    assign _299 = _7129;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7117 <= _1784;
        else
            _7117 <= _299;
    end
    assign _7139 = { _7117,
                     _7102,
                     _7087,
                     _7072 };
    assign _7136 = g_crc[31:31];
    assign _7137 = _6351 ^ _7136;
    assign _7140 = _7137 ? _7139 : _1748;
    assign _7133 = g_crc[30:0];
    assign _7135 = { _7133,
                     _1547 };
    assign _7141 = _7135 ^ _7140;
    assign _7130 = g_crc[30:0];
    assign _7132 = { _7130,
                     _1547 };
    assign _7142 = g_data_left ? _7141 : _7132;
    assign _7143 = _2488 ? g_crc : _7142;
    assign _7144 = _2564 ? _7143 : g_crc;
    assign _7145 = _2556 ? _7144 : g_crc;
    assign _7172 = _2475 ? _7171 : _7145;
    assign _7174 = _4472 ? _7173 : _7172;
    assign _7176 = _4213 ? _1748 : _7174;
    assign _300 = _7176;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_crc <= _1748;
        else
            g_crc <= _300;
    end
    assign _5690 = g_crc[31:31];
    assign _5692 = _5690 ^ _5691;
    assign _6350 = g_data_left ? _6349 : _5692;
    assign _6351 = _2488 ? _4517 : _6350;
    assign _7177 = _2564 ? _6351 : g_last;
    assign _7178 = _2556 ? _7177 : g_last;
    assign _7180 = _2475 ? _7179 : _7178;
    assign _7182 = _4472 ? _3366 : _7180;
    assign _301 = _7182;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_last <= vdd;
        else
            g_last <= _301;
    end
    assign _4516 = ~ g_last;
    assign _4513 = _2479 == _1775;
    assign _4517 = _4513 ? _4516 : gnd;
    assign _7184 = _2313 == _1775;
    assign _7185 = _7184 ? _2303 : g_prev;
    assign _7186 = _2475 ? _7185 : g_prev;
    assign _7188 = _4472 ? _3366 : _7186;
    assign _302 = _7188;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_prev <= vdd;
        else
            g_prev <= _302;
    end
    assign _4510 = _2303 == g_prev;
    assign _7189 = _2402 ? _2303 : _4506;
    assign _7190 = _2475 ? _4506 : _7189;
    assign _303 = _7190;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4506 <= _1547;
        else
            _4506 <= _303;
    end
    assign _4502 = ~ _2402;
    assign _7192 = _2402 ? _3366 : _4500;
    assign _7194 = _2475 ? _1547 : _7192;
    assign _7196 = _4472 ? _1547 : _7194;
    assign _304 = _7196;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4500 <= _1547;
        else
            _4500 <= _304;
    end
    assign _4496 = ~ _2287;
    assign _4497 = _2315 & _4496;
    assign _4501 = _4497 & _4500;
    assign _4503 = _4501 & _4502;
    assign _4507 = _4503 ? _4506 : _2303;
    assign _4495 = _2313 == _1775;
    assign _4511 = _4495 ? _4510 : _4507;
    assign _4518 = _4511 == _4517;
    assign _4519 = ~ _4518;
    assign _4520 = _2488 & _4519;
    assign _7207 = _4520 ? _7202 : _7206;
    assign _7198 = g_cnt + _8057;
    assign _7199 = g_data_left ? _7198 : g_cnt;
    assign _7200 = _2488 ? g_cnt : _7199;
    assign _7201 = _2564 ? _7200 : g_cnt;
    assign _7202 = _2556 ? _7201 : g_cnt;
    assign _7208 = _2475 ? _7207 : _7202;
    assign _7210 = _4472 ? _1673 : _7208;
    assign _305 = _7210;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_cnt <= _1673;
        else
            g_cnt <= _305;
    end
    assign g_data_left = g_cnt < _2509;
    assign _2557 = _2488 | g_data_left;
    assign _2564 = _2557 | _2563;
    assign _7227 = _2564 ? _7226 : g_run;
    assign _7228 = _2556 ? _7227 : g_run;
    assign _7246 = _2475 ? _7245 : _7228;
    assign _7248 = _4472 ? _1555 : _7246;
    assign _306 = _7248;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_run <= _1555;
        else
            g_run <= _306;
    end
    assign _2487 = g_run == _2486;
    assign _7256 = _354[0:0];
    assign _7257 = ~ _7256;
    assign _7252 = _1840[4:0];
    assign _7254 = _7252 == _3105;
    assign _7249 = _1840[5:5];
    assign _7251 = _7249 == _1547;
    assign _7255 = _7251 & _7254;
    assign _7258 = _7255 & _7257;
    assign _7259 = _7258 ? _1759 : _2478;
    assign _7260 = _4693 ? _7259 : _2478;
    assign _307 = _7260;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2478 <= _1784;
        else
            _2478 <= _307;
    end
    assign _2479 = _2478[1:0];
    assign _2481 = _2479 == _3483;
    assign _2482 = ~ _2481;
    assign _2488 = _2482 & _2487;
    assign _4393 = ~ _2488;
    assign _4394 = _4393 & g_data_left;
    assign _4397 = _4394 & _4396;
    assign _2471 = ~ _2465;
    assign _2472 = _2468 & _2471;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2468 <= _1547;
        else
            _2468 <= _2465;
    end
    assign _2469 = ~ _2468;
    assign _2461 = _431[7:7];
    assign _2460 = _431[6:6];
    assign _2459 = _431[5:5];
    assign _2458 = _431[4:4];
    assign _2457 = _431[3:3];
    assign _2456 = _431[2:2];
    assign _2455 = _431[1:1];
    assign _2454 = _431[0:0];
    assign _2453 = _2290[2:0];
    always @* begin
        case (_2453)
        0:
            _2462 = _2454;
        1:
            _2462 = _2455;
        2:
            _2462 = _2456;
        3:
            _2462 = _2457;
        4:
            _2462 = _2458;
        5:
            _2462 = _2459;
        6:
            _2462 = _2460;
        default:
            _2462 = _2461;
        endcase
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2465 <= _1547;
        else
            _2465 <= _2462;
    end
    assign _2470 = _2465 & _2469;
    assign _2452 = _2284[2:2];
    assign _2473 = _2452 ? _2472 : _2470;
    assign _2552 = g_ph == _1673;
    assign _2427 = _2402 & _2426;
    assign _2428 = _2427 & g_hoff;
    assign _2549 = ~ _2428;
    assign _2548 = ~ _2422;
    assign _2550 = _2548 & _2549;
    assign _2553 = _2550 & _2552;
    assign _2554 = _2318 ? vdd : _2553;
    assign _2555 = _2287 ? _2473 : _2554;
    assign _2546 = ~ _2285;
    assign _2545 = _2281 | _2544;
    assign _2547 = _2545 & _2546;
    assign _2556 = _2547 & _2555;
    assign _4425 = _2556 & _4397;
    assign _4427 = _4425 & _4426;
    assign _7261 = ~ _2285;
    assign _7262 = _2540 & _7261;
    assign _7263 = _7262 & _4427;
    assign _7267 = _7263 ? _1547 : _7265;
    assign _6096 = _352 == _3295;
    assign _7269 = _6096 ? _1547 : _7267;
    assign _6092 = _352 == _3313;
    assign _6090 = _352 == _3301;
    assign _6093 = _6090 | _6092;
    assign _6094 = _6093 | _3373;
    assign _7271 = _6094 ? _1547 : _7269;
    assign _308 = _7271;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2733 <= _1547;
        else
            _2733 <= _308;
    end
    assign _7273 = _2733 | _7272;
    assign _309 = _7273;
    assign _2541 = ~ _2285;
    assign _2542 = _2540 & _2541;
    assign _2543 = _2312 & _2542;
    assign _2544 = _2543 & _309;
    assign _6394 = _2312 & _2310;
    assign _6393 = _2281 | _1015;
    assign _6395 = _6393 | _6394;
    assign _6396 = _6395 | _2544;
    assign _6398 = _6396 & _6397;
    assign _7284 = _6398 ? _7283 : g_ph;
    assign _7286 = _4472 ? _1673 : _7284;
    assign _310 = _7286;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_ph <= _1673;
        else
            g_ph <= _310;
    end
    assign _2423 = g_ph < _2408;
    assign _2353 = _1972[7:7];
    assign _2352 = _1972[6:6];
    assign _2351 = _1972[5:5];
    assign _2350 = _1972[4:4];
    assign _2349 = _1972[3:3];
    assign _2348 = _1972[2:2];
    assign _2347 = _1972[1:1];
    assign _2346 = _1972[0:0];
    always @* begin
        case (_2291)
        0:
            _2354 = _2346;
        1:
            _2354 = _2347;
        2:
            _2354 = _2348;
        3:
            _2354 = _2349;
        4:
            _2354 = _2350;
        5:
            _2354 = _2351;
        6:
            _2354 = _2352;
        default:
            _2354 = _2353;
        endcase
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2357 <= _1547;
        else
            _2357 <= _2354;
    end
    assign _2358 = _2357 == _2303;
    assign _2377 = ~ g_hoff;
    assign _2378 = _2377 & _2358;
    assign _2426 = _2378 ? _2425 : _2423;
    assign _2417 = _2382[17:0];
    assign _2415 = _2382[18:18];
    assign _2416 = ~ _2415;
    assign _2418 = { _2416,
                     _2417 };
    assign _2413 = _2410[17:0];
    assign _2404 = _2329[15:1];
    assign _2405 = { _1547,
                     _2404 };
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2408 <= _1673;
        else
            _2408 <= _2405;
    end
    assign _2410 = { gnd,
                     _2408,
                     _1775 };
    assign _2411 = _2410[18:18];
    assign _2412 = ~ _2411;
    assign _2414 = { _2412,
                     _2413 };
    assign _2419 = _2414 < _2418;
    assign _7287 = _2419 | _2426;
    assign _7288 = _2402 & _7287;
    assign _7293 = _7288 ? _7292 : _7291;
    assign _7295 = _4472 ? _1547 : _7293;
    assign _311 = _7295;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_hoff <= _1547;
        else
            g_hoff <= _311;
    end
    assign _2360 = g_hoff & _2359;
    assign _2376 = _2360 ? _2375 : _2374;
    assign _2382 = { _2376,
                     _2381,
                     vdd };
    assign _2383 = _2382[18:18];
    assign _2384 = ~ _2383;
    assign _2386 = { _2384,
                     _2385 };
    assign _2341 = _2338[17:0];
    assign _2334 = { _1555,
                     _2329 };
    assign _7303 = _354[0:0];
    assign _7304 = ~ _7303;
    assign _7299 = _1840[4:0];
    assign _7301 = _7299 == _3075;
    assign _7296 = _1840[5:5];
    assign _7298 = _7296 == _1547;
    assign _7302 = _7298 & _7301;
    assign _7305 = _7302 & _7304;
    assign _7306 = _7305 ? _1759 : _2328;
    assign _7307 = _4693 ? _7306 : _2328;
    assign _312 = _7307;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2328 <= _1784;
        else
            _2328 <= _312;
    end
    assign _7315 = _354[0:0];
    assign _7316 = ~ _7315;
    assign _7311 = _1840[4:0];
    assign _7313 = _7311 == _3081;
    assign _7308 = _1840[5:5];
    assign _7310 = _7308 == _1547;
    assign _7314 = _7310 & _7313;
    assign _7317 = _7314 & _7316;
    assign _7318 = _7317 ? _1759 : _2325;
    assign _7319 = _4693 ? _7318 : _2325;
    assign _313 = _7319;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2325 <= _1784;
        else
            _2325 <= _313;
    end
    assign _2329 = { _2325,
                     _2328 };
    assign _2330 = _2329[15:1];
    assign _2332 = { _3483,
                     _2330,
                     _3483 };
    assign _2335 = _2332 - _2334;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2338 <= _2021;
        else
            _2338 <= _2335;
    end
    assign _2339 = _2338[18:18];
    assign _2340 = ~ _2339;
    assign _2342 = { _2340,
                     _2341 };
    assign _2387 = _2342 < _2386;
    assign _2401 = _2387 & _2400;
    assign _1015 = g_mode == _3508;
    assign _2320 = _2281 | _1015;
    assign _2319 = _2310 & _2315;
    assign _2321 = _2319 & _2320;
    assign _2402 = _2321 & _2401;
    assign _2420 = _2402 & _2419;
    assign _2422 = _2420 & _2421;
    assign _2448 = _2422 ? _2447 : _2446;
    assign _2315 = _2313 == _1776;
    assign _2316 = ~ _2315;
    assign _2312 = g_mode == _1775;
    assign _2317 = _2312 | _2316;
    assign _2309 = ~ _2287;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2306 <= _1547;
        else
            _2306 <= _2303;
    end
    assign _2299 = _431[7:7];
    assign _2298 = _431[6:6];
    assign _2297 = _431[5:5];
    assign _2296 = _431[4:4];
    assign _2295 = _431[3:3];
    assign _2294 = _431[2:2];
    assign _2293 = _431[1:1];
    assign _2292 = _431[0:0];
    assign _7327 = _354[0:0];
    assign _7328 = ~ _7327;
    assign _7323 = _1840[4:0];
    assign _7325 = _7323 == _3099;
    assign _7320 = _1840[5:5];
    assign _7322 = _7320 == _1547;
    assign _7326 = _7322 & _7325;
    assign _7329 = _7326 & _7328;
    assign _7330 = _7329 ? _1759 : _2290;
    assign _7331 = _4693 ? _7330 : _2290;
    assign _314 = _7331;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2290 <= _1784;
        else
            _2290 <= _314;
    end
    assign _2291 = _2290[5:3];
    always @* begin
        case (_2291)
        0:
            _2300 = _2292;
        1:
            _2300 = _2293;
        2:
            _2300 = _2294;
        3:
            _2300 = _2295;
        4:
            _2300 = _2296;
        5:
            _2300 = _2297;
        6:
            _2300 = _2298;
        default:
            _2300 = _2299;
        endcase
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2303 <= _1547;
        else
            _2303 <= _2300;
    end
    assign _2307 = _2303 ^ _2306;
    assign _2308 = _2285 & _2307;
    assign _2310 = _2308 & _2309;
    assign _2318 = _2310 & _2317;
    assign _2451 = _2318 ? _2450 : _2448;
    assign _2474 = _2287 ? _2473 : _2451;
    assign _2313 = _2284[4:3];
    assign _4480 = _2313 == _1776;
    assign _4481 = ~ _4480;
    assign _2287 = _2284[1:1];
    assign _4477 = ~ _2287;
    assign _4475 = _2284[6:6];
    assign _7339 = _354[0:0];
    assign _7340 = ~ _7339;
    assign _7335 = _1840[4:0];
    assign _7337 = _7335 == _3093;
    assign _7332 = _1840[5:5];
    assign _7334 = _7332 == _1547;
    assign _7338 = _7334 & _7337;
    assign _7341 = _7338 & _7340;
    assign _7342 = _7341 ? _1759 : _2284;
    assign _7343 = _4693 ? _7342 : _2284;
    assign _315 = _7343;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2284 <= _1784;
        else
            _2284 <= _315;
    end
    assign _2285 = _2284[0:0];
    assign _4473 = ~ _2285;
    assign _4474 = _2281 & _4473;
    assign _4476 = _4474 & _4475;
    assign _4478 = _4476 & _4477;
    assign _4482 = _4478 & _4481;
    assign _4483 = _4482 & _2474;
    assign _4486 = _4483 & _4485;
    assign _7353 = _4486 ? _3483 : _7351;
    assign _7405 = _2475 ? _7404 : _7353;
    assign _2535 = _352 == _3301;
    assign _7407 = _2535 ? _3483 : _7405;
    assign _7053 = _352 == _3307;
    assign _7414 = _7053 ? _7413 : _7407;
    assign _4472 = _352 == _3295;
    assign _7421 = _4472 ? _7420 : _7414;
    assign _4212 = _352 == _3313;
    assign _4213 = _4212 | _3373;
    assign _7423 = _4213 ? _3483 : _7421;
    assign _316 = _7423;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_mode <= _3483;
        else
            g_mode <= _316;
    end
    assign _2281 = g_mode == _1776;
    assign _2286 = _2281 & _2285;
    assign _2475 = _2286 & _2474;
    assign _2490 = _2475 & _2489;
    assign _2511 = _2490 & g_data_left;
    assign _2524 = _2511 & _2523;
    assign g_rx_push_0 = _2524 & _2529;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_push_r_0 <= _1547;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2582 = g_push_r_0 | _2581;
    assign _4205 = _2582 & _4204;
    assign _5884 = _4205 | _4248;
    assign _4206 = _1693[3:3];
    assign _5885 = _4206 & _5884;
    assign _317 = _5885;
    assign _5041 = _317 | _5040;
    assign _5043 = _5041 & _5042;
    assign _7424 = _5043 ^ _6920;
    assign _7430 = _7424 ? _7429 : _318;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7433 <= _8528;
        else
            _7433 <= _7430;
    end
    assign _318 = _7433;
    assign f_tx_empty = _318 == _8528;
    assign _4410 = ~ _1909;
    assign _4411 = _2167 & _4410;
    assign _4413 = _4411 ? _4412 : f_tx_empty;
    assign _6109 = _4413 ? _1782 : _6107;
    assign _7440 = g_byte_0[7:1];
    assign _7441 = { _4568,
                     _7440 };
    assign _7438 = g_byte_0[6:0];
    assign _7439 = { _7438,
                     _4568 };
    assign _7442 = _6104 ? _7441 : _7439;
    assign _7443 = _2151 ? _7442 : _7437;
    assign _7444 = _2138 ? _7443 : _7437;
    assign _7445 = _2116 ? _7444 : _7437;
    assign _7446 = _4577 ? _7437 : _7445;
    assign _7434 = g_data_left_0 ? _6110 : g_byte_0;
    assign _7435 = _2115 ? g_byte_0 : _7434;
    assign _7436 = _2191 ? _7435 : g_byte_0;
    assign _7437 = _2183 ? _7436 : g_byte_0;
    assign _7447 = _2102 ? _7446 : _7437;
    assign _319 = _7447;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_byte_0 <= _1784;
        else
            g_byte_0 <= _319;
    end
    assign _6110 = _4408 ? _6109 : g_byte_0;
    assign _6111 = _6110[0:0];
    assign _6119 = { _6111,
                     _6112,
                     _6113,
                     _6114,
                     _6115,
                     _6116,
                     _6117,
                     _6118 };
    assign _6104 = _1908[5:5];
    assign _6120 = _6104 ? _6110 : _6119;
    assign _6121 = _6120[0:0];
    assign _7455 = g_bitpos_0 + _3295;
    assign _2147 = _2146[5:0];
    assign _2143 = g_cnt_0[5:0];
    assign _2148 = _2143 < _2147;
    assign _2149 = ~ _2148;
    assign _2139 = g_cnt_0[15:6];
    assign _2141 = _2139 == _1559;
    assign _2142 = ~ _2141;
    assign _2150 = _2142 | _2149;
    assign _2151 = _2138 & _2150;
    assign _7456 = _2151 ? _7455 : _7453;
    assign _7457 = _2138 ? _7456 : _7453;
    assign _7458 = _2116 ? _7457 : _7453;
    assign _7459 = _4577 ? _7453 : _7458;
    assign _7449 = g_bitpos_0 + _3295;
    assign _7450 = g_data_left_0 ? _7449 : g_bitpos_0;
    assign _7451 = _2115 ? g_bitpos_0 : _7450;
    assign _7452 = _2191 ? _7451 : g_bitpos_0;
    assign _7453 = _2183 ? _7452 : g_bitpos_0;
    assign _7460 = _2102 ? _7459 : _7453;
    assign _7462 = _4529 ? _1555 : _7460;
    assign _320 = _7462;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_bitpos_0 <= _1555;
        else
            g_bitpos_0 <= _320;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _6129 = _6121;
        1:
            _6129 = _6122;
        2:
            _6129 = _6123;
        3:
            _6129 = _6124;
        4:
            _6129 = _6125;
        5:
            _6129 = _6126;
        6:
            _6129 = _6127;
        default:
            _6129 = _6128;
        endcase
    end
    assign _5551 = _1908[7:7];
    assign _7473 = _354[1:1];
    assign _7474 = ~ _7473;
    assign _7469 = _1840[4:0];
    assign _7471 = _7469 == _3147;
    assign _7466 = _1840[5:5];
    assign _7468 = _7466 == _3366;
    assign _7472 = _7468 & _7471;
    assign _7475 = _7472 & _7474;
    assign _7476 = _7475 ? _1759 : _7465;
    assign _7477 = _4693 ? _7476 : _7465;
    assign _321 = _7477;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7465 <= _1784;
        else
            _7465 <= _321;
    end
    assign _7488 = _354[1:1];
    assign _7489 = ~ _7488;
    assign _7484 = _1840[4:0];
    assign _7486 = _7484 == _3153;
    assign _7481 = _1840[5:5];
    assign _7483 = _7481 == _3366;
    assign _7487 = _7483 & _7486;
    assign _7490 = _7487 & _7489;
    assign _7491 = _7490 ? _1759 : _7480;
    assign _7492 = _4693 ? _7491 : _7480;
    assign _322 = _7492;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7480 <= _1784;
        else
            _7480 <= _322;
    end
    assign _7503 = _354[1:1];
    assign _7504 = ~ _7503;
    assign _7499 = _1840[4:0];
    assign _7501 = _7499 == _3159;
    assign _7496 = _1840[5:5];
    assign _7498 = _7496 == _3366;
    assign _7502 = _7498 & _7501;
    assign _7505 = _7502 & _7504;
    assign _7506 = _7505 ? _1759 : _7495;
    assign _7507 = _4693 ? _7506 : _7495;
    assign _323 = _7507;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7495 <= _1784;
        else
            _7495 <= _323;
    end
    assign _7518 = _354[1:1];
    assign _7519 = ~ _7518;
    assign _7514 = _1840[4:0];
    assign _7516 = _7514 == _3165;
    assign _7511 = _1840[5:5];
    assign _7513 = _7511 == _3366;
    assign _7517 = _7513 & _7516;
    assign _7520 = _7517 & _7519;
    assign _7521 = _7520 ? _1759 : _7510;
    assign _7522 = _4693 ? _7521 : _7510;
    assign _324 = _7522;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7510 <= _1784;
        else
            _7510 <= _324;
    end
    assign _7683 = { _7510,
                     _7495,
                     _7480,
                     _7465 };
    assign _7676 = g_crc_0[30:0];
    assign _7678 = { _7676,
                     _1547 };
    assign _7669 = g_crc_0[31:31];
    assign _7670 = _4568 ^ _7669;
    assign _7672 = _7670 ? _7649 : _1748;
    assign _7666 = g_crc_0[30:0];
    assign _7668 = { _7666,
                     _1547 };
    assign _7673 = _7668 ^ _7672;
    assign _7530 = _354[1:1];
    assign _7531 = ~ _7530;
    assign _7526 = _1840[4:0];
    assign _7528 = _7526 == _3207;
    assign _7523 = _1840[5:5];
    assign _7525 = _7523 == _3366;
    assign _7529 = _7525 & _7528;
    assign _7532 = _7529 & _7531;
    assign _7533 = _7532 ? _1759 : _6292;
    assign _7534 = _4693 ? _7533 : _6292;
    assign _325 = _7534;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _6292 <= _1784;
        else
            _6292 <= _325;
    end
    assign _6293 = _6292[5:0];
    assign _7662 = g_cnt_0[5:0];
    assign _7663 = _7662 < _6293;
    assign _7664 = ~ _7663;
    assign _7657 = g_cnt_0[15:6];
    assign _7659 = _7657 == _1559;
    assign _7660 = ~ _7659;
    assign _7542 = _354[1:1];
    assign _7543 = ~ _7542;
    assign _7538 = _1840[4:0];
    assign _7540 = _7538 == _3117;
    assign _7535 = _1840[5:5];
    assign _7537 = _7535 == _3366;
    assign _7541 = _7537 & _7540;
    assign _7544 = _7541 & _7543;
    assign _7545 = _7544 ? _1759 : _2146;
    assign _7546 = _4693 ? _7545 : _2146;
    assign _326 = _7546;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2146 <= _1784;
        else
            _2146 <= _326;
    end
    assign _5451 = _2146[6:6];
    assign _7656 = ~ _5451;
    assign _7661 = _7656 | _7660;
    assign _7665 = _7661 | _7664;
    assign _7674 = _7665 ? _7673 : _7655;
    assign _2117 = _2102 & _2116;
    assign _2138 = _2117 & g_data_left_0;
    assign _7675 = _2138 ? _7674 : _7655;
    assign _7557 = _354[1:1];
    assign _7558 = ~ _7557;
    assign _7553 = _1840[4:0];
    assign _7555 = _7553 == _3111;
    assign _7550 = _1840[5:5];
    assign _7552 = _7550 == _3366;
    assign _7556 = _7552 & _7555;
    assign _7559 = _7556 & _7558;
    assign _7560 = _7559 ? _1759 : _7549;
    assign _7561 = _4693 ? _7560 : _7549;
    assign _327 = _7561;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7549 <= _1784;
        else
            _7549 <= _327;
    end
    assign _7576 = _7549[5:0];
    assign _7571 = g_left_0 - _5570;
    assign _7572 = _5546 ? _7571 : _7569;
    assign _7573 = _2116 ? _7572 : _7569;
    assign _7574 = _4577 ? _7569 : _7573;
    assign _7565 = g_left_0 - _5570;
    assign _7566 = g_data_left_0 ? g_left_0 : _7565;
    assign _7567 = _2115 ? g_left_0 : _7566;
    assign _7568 = _2191 ? _7567 : g_left_0;
    assign _7569 = _2183 ? _7568 : g_left_0;
    assign _7575 = _2102 ? _7574 : _7569;
    assign _7577 = _7563 ? _7576 : _7575;
    assign _7579 = _4529 ? _8528 : _7577;
    assign _328 = _7579;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_left_0 <= _8528;
        else
            g_left_0 <= _328;
    end
    assign _2189 = g_left_0 == _8528;
    assign _2190 = ~ _2189;
    assign _5544 = ~ g_data_left_0;
    assign _5543 = _2102 & _2116;
    assign _5545 = _5543 & _5544;
    assign _5546 = _5545 & _2190;
    assign _7679 = _5546 ? _7678 : _7675;
    assign _2116 = ~ _2115;
    assign _7680 = _2116 ? _7679 : _7655;
    assign _7681 = _4577 ? _7655 : _7680;
    assign _7590 = _354[1:1];
    assign _7591 = ~ _7590;
    assign _7586 = _1840[4:0];
    assign _7588 = _7586 == _3123;
    assign _7583 = _1840[5:5];
    assign _7585 = _7583 == _3366;
    assign _7589 = _7585 & _7588;
    assign _7592 = _7589 & _7591;
    assign _7593 = _7592 ? _1759 : _7582;
    assign _7594 = _4693 ? _7593 : _7582;
    assign _329 = _7594;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7582 <= _1784;
        else
            _7582 <= _329;
    end
    assign _7605 = _354[1:1];
    assign _7606 = ~ _7605;
    assign _7601 = _1840[4:0];
    assign _7603 = _7601 == _3129;
    assign _7598 = _1840[5:5];
    assign _7600 = _7598 == _3366;
    assign _7604 = _7600 & _7603;
    assign _7607 = _7604 & _7606;
    assign _7608 = _7607 ? _1759 : _7597;
    assign _7609 = _4693 ? _7608 : _7597;
    assign _330 = _7609;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7597 <= _1784;
        else
            _7597 <= _330;
    end
    assign _7620 = _354[1:1];
    assign _7621 = ~ _7620;
    assign _7616 = _1840[4:0];
    assign _7618 = _7616 == _3135;
    assign _7613 = _1840[5:5];
    assign _7615 = _7613 == _3366;
    assign _7619 = _7615 & _7618;
    assign _7622 = _7619 & _7621;
    assign _7623 = _7622 ? _1759 : _7612;
    assign _7624 = _4693 ? _7623 : _7612;
    assign _331 = _7624;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7612 <= _1784;
        else
            _7612 <= _331;
    end
    assign _7635 = _354[1:1];
    assign _7636 = ~ _7635;
    assign _7631 = _1840[4:0];
    assign _7633 = _7631 == _3141;
    assign _7628 = _1840[5:5];
    assign _7630 = _7628 == _3366;
    assign _7634 = _7630 & _7633;
    assign _7637 = _7634 & _7636;
    assign _7638 = _7637 ? _1759 : _7627;
    assign _7639 = _4693 ? _7638 : _7627;
    assign _332 = _7639;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _7627 <= _1784;
        else
            _7627 <= _332;
    end
    assign _7649 = { _7627,
                     _7612,
                     _7597,
                     _7582 };
    assign _7646 = g_crc_0[31:31];
    assign _7647 = _6131 ^ _7646;
    assign _7650 = _7647 ? _7649 : _1748;
    assign _7643 = g_crc_0[30:0];
    assign _7645 = { _7643,
                     _1547 };
    assign _7651 = _7645 ^ _7650;
    assign _7640 = g_crc_0[30:0];
    assign _7642 = { _7640,
                     _1547 };
    assign _7652 = g_data_left_0 ? _7651 : _7642;
    assign _7653 = _2115 ? g_crc_0 : _7652;
    assign _7654 = _2191 ? _7653 : g_crc_0;
    assign _7655 = _2183 ? _7654 : g_crc_0;
    assign _7682 = _2102 ? _7681 : _7655;
    assign _7684 = _4529 ? _7683 : _7682;
    assign _7686 = _4255 ? _1748 : _7684;
    assign _333 = _7686;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_crc_0 <= _1748;
        else
            g_crc_0 <= _333;
    end
    assign _5550 = g_crc_0[31:31];
    assign _5552 = _5550 ^ _5551;
    assign _6130 = g_data_left_0 ? _6129 : _5552;
    assign _6131 = _2115 ? _4574 : _6130;
    assign _7687 = _2191 ? _6131 : g_last_0;
    assign _7688 = _2183 ? _7687 : g_last_0;
    assign _7690 = _2102 ? _7689 : _7688;
    assign _7692 = _4529 ? _3366 : _7690;
    assign _334 = _7692;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_last_0 <= vdd;
        else
            g_last_0 <= _334;
    end
    assign _4573 = ~ g_last_0;
    assign _4570 = _2106 == _1775;
    assign _4574 = _4570 ? _4573 : gnd;
    assign _7694 = _1937 == _1775;
    assign _7695 = _7694 ? _1927 : g_prev_0;
    assign _7696 = _2102 ? _7695 : g_prev_0;
    assign _7698 = _4529 ? _3366 : _7696;
    assign _335 = _7698;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _335;
    end
    assign _4567 = _1927 == g_prev_0;
    assign _7699 = _2029 ? _1927 : _4563;
    assign _7700 = _2102 ? _4563 : _7699;
    assign _336 = _7700;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4563 <= _1547;
        else
            _4563 <= _336;
    end
    assign _4559 = ~ _2029;
    assign _7702 = _2029 ? _3366 : _4557;
    assign _7704 = _2102 ? _1547 : _7702;
    assign _7706 = _4529 ? _1547 : _7704;
    assign _337 = _7706;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4557 <= _1547;
        else
            _4557 <= _337;
    end
    assign _4553 = ~ _1911;
    assign _4554 = _1939 & _4553;
    assign _4558 = _4554 & _4557;
    assign _4560 = _4558 & _4559;
    assign _4564 = _4560 ? _4563 : _1927;
    assign _4552 = _1937 == _1775;
    assign _4568 = _4552 ? _4567 : _4564;
    assign _4575 = _4568 == _4574;
    assign _4576 = ~ _4575;
    assign _4577 = _2115 & _4576;
    assign _7717 = _4577 ? _7712 : _7716;
    assign _7708 = g_cnt_0 + _8057;
    assign _7709 = g_data_left_0 ? _7708 : g_cnt_0;
    assign _7710 = _2115 ? g_cnt_0 : _7709;
    assign _7711 = _2191 ? _7710 : g_cnt_0;
    assign _7712 = _2183 ? _7711 : g_cnt_0;
    assign _7718 = _2102 ? _7717 : _7712;
    assign _7720 = _4529 ? _1673 : _7718;
    assign _338 = _7720;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_cnt_0 <= _1673;
        else
            g_cnt_0 <= _338;
    end
    assign g_data_left_0 = g_cnt_0 < _2136;
    assign _2184 = _2115 | g_data_left_0;
    assign _2191 = _2184 | _2190;
    assign _7737 = _2191 ? _7736 : g_run_0;
    assign _7738 = _2183 ? _7737 : g_run_0;
    assign _7756 = _2102 ? _7755 : _7738;
    assign _7758 = _4529 ? _1555 : _7756;
    assign _339 = _7758;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_run_0 <= _1555;
        else
            g_run_0 <= _339;
    end
    assign _2114 = g_run_0 == _2113;
    assign _7766 = _354[1:1];
    assign _7767 = ~ _7766;
    assign _7762 = _1840[4:0];
    assign _7764 = _7762 == _3105;
    assign _7759 = _1840[5:5];
    assign _7761 = _7759 == _3366;
    assign _7765 = _7761 & _7764;
    assign _7768 = _7765 & _7767;
    assign _7769 = _7768 ? _1759 : _2105;
    assign _7770 = _4693 ? _7769 : _2105;
    assign _340 = _7770;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2105 <= _1784;
        else
            _2105 <= _340;
    end
    assign _2106 = _2105[1:0];
    assign _2108 = _2106 == _3483;
    assign _2109 = ~ _2108;
    assign _2115 = _2109 & _2114;
    assign _4404 = ~ _2115;
    assign _4405 = _4404 & g_data_left_0;
    assign _4408 = _4405 & _4407;
    assign _2098 = ~ _2092;
    assign _2099 = _2095 & _2098;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2095 <= _1547;
        else
            _2095 <= _2092;
    end
    assign _2096 = ~ _2095;
    assign _2088 = _431[7:7];
    assign _2087 = _431[6:6];
    assign _2086 = _431[5:5];
    assign _2085 = _431[4:4];
    assign _2084 = _431[3:3];
    assign _2083 = _431[2:2];
    assign _2082 = _431[1:1];
    assign _2081 = _431[0:0];
    assign _2080 = _1914[2:0];
    always @* begin
        case (_2080)
        0:
            _2089 = _2081;
        1:
            _2089 = _2082;
        2:
            _2089 = _2083;
        3:
            _2089 = _2084;
        4:
            _2089 = _2085;
        5:
            _2089 = _2086;
        6:
            _2089 = _2087;
        default:
            _2089 = _2088;
        endcase
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2092 <= _1547;
        else
            _2092 <= _2089;
    end
    assign _2097 = _2092 & _2096;
    assign _2079 = _1908[2:2];
    assign _2100 = _2079 ? _2099 : _2097;
    assign _2179 = g_ph_0 == _1673;
    assign _2054 = _2029 & _2053;
    assign _2055 = _2054 & g_hoff_0;
    assign _2176 = ~ _2055;
    assign _2175 = ~ _2049;
    assign _2177 = _2175 & _2176;
    assign _2180 = _2177 & _2179;
    assign _2181 = _1942 ? vdd : _2180;
    assign _2182 = _1911 ? _2100 : _2181;
    assign _2173 = ~ _1909;
    assign _2172 = _1905 | _2171;
    assign _2174 = _2172 & _2173;
    assign _2183 = _2174 & _2182;
    assign _4432 = _2183 & _4408;
    assign _4434 = _4432 & _4433;
    assign _7771 = ~ _1909;
    assign _7772 = _2167 & _7771;
    assign _7773 = _7772 & _4434;
    assign _7777 = _7773 ? _1547 : _7775;
    assign _6657 = _352 == _3319;
    assign _7779 = _6657 ? _1547 : _7777;
    assign _6670 = _352 == _3313;
    assign _6668 = _352 == _3325;
    assign _6671 = _6668 | _6670;
    assign _6672 = _6671 | _3373;
    assign _7781 = _6672 ? _1547 : _7779;
    assign _341 = _7781;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2759 <= _1547;
        else
            _2759 <= _341;
    end
    assign _7783 = _2759 | _7782;
    assign _342 = _7783;
    assign _2168 = ~ _1909;
    assign _7791 = _354[1:1];
    assign _7792 = ~ _7791;
    assign _7787 = _1840[4:0];
    assign _7789 = _7787 == _3237;
    assign _7784 = _1840[5:5];
    assign _7786 = _7784 == _3366;
    assign _7790 = _7786 & _7789;
    assign _7793 = _7790 & _7792;
    assign _7794 = _7793 ? _1759 : _2166;
    assign _7795 = _4693 ? _7794 : _2166;
    assign _343 = _7795;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2166 <= _1784;
        else
            _2166 <= _343;
    end
    assign _2167 = _2166[7:7];
    assign _2169 = _2167 & _2168;
    assign _2170 = _1936 & _2169;
    assign _2171 = _2170 & _342;
    assign _6174 = _1936 & _1934;
    assign _6173 = _1905 | _1029;
    assign _6175 = _6173 | _6174;
    assign _6176 = _6175 | _2171;
    assign _6178 = _6176 & _6177;
    assign _7806 = _6178 ? _7805 : g_ph_0;
    assign _7808 = _4529 ? _1673 : _7806;
    assign _344 = _7808;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_ph_0 <= _1673;
        else
            g_ph_0 <= _344;
    end
    assign _2050 = g_ph_0 < _2035;
    assign _1980 = _1972[7:7];
    assign _1979 = _1972[6:6];
    assign _1978 = _1972[5:5];
    assign _1977 = _1972[4:4];
    assign _1976 = _1972[3:3];
    assign _1975 = _1972[2:2];
    assign _1974 = _1972[1:1];
    assign _346 = pins_hn;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1972 <= _1784;
        else
            _1972 <= _346;
    end
    assign _1973 = _1972[0:0];
    always @* begin
        case (_1915)
        0:
            _1981 = _1973;
        1:
            _1981 = _1974;
        2:
            _1981 = _1975;
        3:
            _1981 = _1976;
        4:
            _1981 = _1977;
        5:
            _1981 = _1978;
        6:
            _1981 = _1979;
        default:
            _1981 = _1980;
        endcase
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1984 <= _1547;
        else
            _1984 <= _1981;
    end
    assign _1985 = _1984 == _1927;
    assign _2004 = ~ g_hoff_0;
    assign _2005 = _2004 & _1985;
    assign _2053 = _2005 ? _2052 : _2050;
    assign _2044 = _2009[17:0];
    assign _2042 = _2009[18:18];
    assign _2043 = ~ _2042;
    assign _2045 = { _2043,
                     _2044 };
    assign _2040 = _2037[17:0];
    assign _2031 = _1953[15:1];
    assign _2032 = { _1547,
                     _2031 };
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2035 <= _1673;
        else
            _2035 <= _2032;
    end
    assign _2037 = { gnd,
                     _2035,
                     _1775 };
    assign _2038 = _2037[18:18];
    assign _2039 = ~ _2038;
    assign _2041 = { _2039,
                     _2040 };
    assign _2046 = _2041 < _2045;
    assign _7809 = _2046 | _2053;
    assign _7810 = _2029 & _7809;
    assign _7815 = _7810 ? _7814 : _7813;
    assign _7817 = _4529 ? _1547 : _7815;
    assign _347 = _7817;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_hoff_0 <= _1547;
        else
            g_hoff_0 <= _347;
    end
    assign _1987 = g_hoff_0 & _1986;
    assign _2003 = _1987 ? _2002 : _2001;
    assign _2009 = { _2003,
                     _2008,
                     vdd };
    assign _2010 = _2009[18:18];
    assign _2011 = ~ _2010;
    assign _2013 = { _2011,
                     _2012 };
    assign _1965 = _1962[17:0];
    assign _1958 = { _1555,
                     _1953 };
    assign _7825 = _354[1:1];
    assign _7826 = ~ _7825;
    assign _7821 = _1840[4:0];
    assign _7823 = _7821 == _3075;
    assign _7818 = _1840[5:5];
    assign _7820 = _7818 == _3366;
    assign _7824 = _7820 & _7823;
    assign _7827 = _7824 & _7826;
    assign _7828 = _7827 ? _1759 : _1952;
    assign _7829 = _4693 ? _7828 : _1952;
    assign _348 = _7829;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1952 <= _1784;
        else
            _1952 <= _348;
    end
    assign _7837 = _354[1:1];
    assign _7838 = ~ _7837;
    assign _7833 = _1840[4:0];
    assign _7835 = _7833 == _3081;
    assign _7830 = _1840[5:5];
    assign _7832 = _7830 == _3366;
    assign _7836 = _7832 & _7835;
    assign _7839 = _7836 & _7838;
    assign _7840 = _7839 ? _1759 : _1949;
    assign _7841 = _4693 ? _7840 : _1949;
    assign _349 = _7841;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1949 <= _1784;
        else
            _1949 <= _349;
    end
    assign _1953 = { _1949,
                     _1952 };
    assign _1954 = _1953[15:1];
    assign _1956 = { _3483,
                     _1954,
                     _3483 };
    assign _1959 = _1956 - _1958;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1962 <= _2021;
        else
            _1962 <= _1959;
    end
    assign _1963 = _1962[18:18];
    assign _1964 = ~ _1963;
    assign _1966 = { _1964,
                     _1965 };
    assign _2014 = _1966 < _2013;
    assign _2028 = _2014 & _2027;
    assign _1029 = g_mode_0 == _3508;
    assign _1944 = _1905 | _1029;
    assign _1943 = _1934 & _1939;
    assign _1945 = _1943 & _1944;
    assign _2029 = _1945 & _2028;
    assign _2047 = _2029 & _2046;
    assign _2049 = _2047 & _2048;
    assign _2075 = _2049 ? _2074 : _2073;
    assign _1937 = _1908[4:3];
    assign _1939 = _1937 == _1776;
    assign _1940 = ~ _1939;
    assign _1941 = _1936 | _1940;
    assign _1933 = ~ _1911;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1930 <= _1547;
        else
            _1930 <= _1927;
    end
    assign _1923 = _431[7:7];
    assign _1922 = _431[6:6];
    assign _1921 = _431[5:5];
    assign _1920 = _431[4:4];
    assign _1919 = _431[3:3];
    assign _1918 = _431[2:2];
    assign _1917 = _431[1:1];
    assign _1916 = _431[0:0];
    assign _7849 = _354[1:1];
    assign _7850 = ~ _7849;
    assign _7845 = _1840[4:0];
    assign _7847 = _7845 == _3099;
    assign _7842 = _1840[5:5];
    assign _7844 = _7842 == _3366;
    assign _7848 = _7844 & _7847;
    assign _7851 = _7848 & _7850;
    assign _7852 = _7851 ? _1759 : _1914;
    assign _7853 = _4693 ? _7852 : _1914;
    assign _350 = _7853;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1914 <= _1784;
        else
            _1914 <= _350;
    end
    assign _1915 = _1914[5:3];
    always @* begin
        case (_1915)
        0:
            _1924 = _1916;
        1:
            _1924 = _1917;
        2:
            _1924 = _1918;
        3:
            _1924 = _1919;
        4:
            _1924 = _1920;
        5:
            _1924 = _1921;
        6:
            _1924 = _1922;
        default:
            _1924 = _1923;
        endcase
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1927 <= _1547;
        else
            _1927 <= _1924;
    end
    assign _1931 = _1927 ^ _1930;
    assign _1932 = _1909 & _1931;
    assign _1934 = _1932 & _1933;
    assign _1942 = _1934 & _1941;
    assign _2078 = _1942 ? _2077 : _2075;
    assign _1911 = _1908[1:1];
    assign _2101 = _1911 ? _2100 : _2078;
    assign _7861 = _354[1:1];
    assign _7862 = ~ _7861;
    assign _7857 = _1840[4:0];
    assign _7859 = _7857 == _3093;
    assign _7854 = _1840[5:5];
    assign _7856 = _7854 == _3366;
    assign _7860 = _7856 & _7859;
    assign _7863 = _7860 & _7862;
    assign _7864 = _7863 ? _1759 : _1908;
    assign _7865 = _4693 ? _7864 : _1908;
    assign _351 = _7865;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1908 <= _1784;
        else
            _1908 <= _351;
    end
    assign _1909 = _1908[0:0];
    assign _1905 = g_mode_0 == _1776;
    assign _1910 = _1905 & _1909;
    assign _2102 = _1910 & _2101;
    assign _7931 = _2102 ? _7930 : _7879;
    assign _2162 = _352 == _3325;
    assign _7933 = _2162 ? _3483 : _7931;
    assign _7563 = _352 == _3331;
    assign _7940 = _7563 ? _7939 : _7933;
    assign _4529 = _352 == _3319;
    assign _7947 = _4529 ? _7946 : _7940;
    assign _3416 = _1126[90:88];
    assign _3415 = _1120[90:88];
    assign _3414 = _1114[90:88];
    assign _3413 = _486[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3413;
        1:
            f_w_tx_pin = _3414;
        2:
            f_w_tx_pin = _3415;
        default:
            f_w_tx_pin = _3416;
        endcase
    end
    assign _3409 = _1126[87:87];
    assign _3408 = _1120[87:87];
    assign _3407 = _1114[87:87];
    assign _3406 = _486[87:87];
    always @* begin
        case (f_winner)
        0:
            _3410 = _3406;
        1:
            _3410 = _3407;
        2:
            _3410 = _3408;
        default:
            _3410 = _3409;
        endcase
    end
    assign _7866 = ~ _3410;
    assign _7867 = _1690 & _7866;
    assign _7869 = _7867 ? f_w_tx_pin : _1555;
    assign _352 = _7869;
    assign _4254 = _352 == _3313;
    assign _4255 = _4254 | _3373;
    assign _7949 = _4255 ? _3483 : _7947;
    assign _353 = _7949;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            g_mode_0 <= _3483;
        else
            g_mode_0 <= _353;
    end
    assign _1936 = g_mode_0 == _1775;
    assign _2755 = _1936 | _1905;
    assign _7950 = { _2755,
                     _2729 };
    assign _354 = _7950;
    assign _7958 = _354[0:0];
    assign _7959 = ~ _7958;
    assign _7954 = _1840[4:0];
    assign _7956 = _7954 == _3237;
    assign _7951 = _1840[5:5];
    assign _7953 = _7951 == _1547;
    assign _7957 = _7953 & _7956;
    assign _7960 = _7957 & _7959;
    assign _7961 = _7960 ? _1759 : _2539;
    assign _4692 = _1743 == _3325;
    assign _4693 = _1742 & _4692;
    assign _7962 = _4693 ? _7961 : _2539;
    assign _355 = _7962;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2539 <= _1784;
        else
            _2539 <= _355;
    end
    assign _2540 = _2539[7:7];
    assign _2724 = _2540 & _2723;
    assign _2728 = _2724 & _2727;
    assign _2730 = _2728 & _2729;
    assign _2735 = _2730 & _2734;
    assign _2740 = _2735 & _2739;
    assign f_pkt_tx_req0 = _2740 & _2619;
    assign _2744 = f_pkt_tx_req0 | _2743;
    assign f_pkt_g0 = _2722 & _2744;
    assign _7963 = f_pkt_g0 & _2743;
    assign _7965 = _7963 | _7964;
    assign _7967 = _7965 | _7966;
    assign _7969 = f_spec_we ? _1547 : _7967;
    assign _356 = _7969;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2218 <= _1547;
        else
            _2218 <= _356;
    end
    assign _2721 = ~ _2218;
    assign _7973 = f_pf_n + _3295;
    assign _7974 = _7971 ? _7973 : f_pf_n;
    assign _7976 = _4911 ? _1555 : _7974;
    assign _7977 = _6082 ? _1555 : _7976;
    assign _357 = _7977;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pf_n <= _1555;
        else
            f_pf_n <= _357;
    end
    assign _2224 = f_pf_n[2:2];
    assign _2225 = ~ _2224;
    assign _2220 = f_beat_r < _3313;
    assign _2226 = _593 ? _2225 : _2220;
    assign f_fetch_rd = f_in_fetch & _2226;
    assign _2228 = f_fetch_rd | f_sweeping;
    assign _2235 = _2228 | f_store_we;
    assign _2720 = ~ _2235;
    assign _2722 = _2720 & _2721;
    assign _2787 = _2722 & _2786;
    assign _2790 = _2787 & _2789;
    assign _2792 = _2790 & _2791;
    assign _2793 = _2792 & f_in_eval;
    assign _2794 = _2793 & _576;
    assign _2795 = _2794 & f_pf_on;
    assign _2798 = _2795 & _2797;
    assign _7971 = _2798 | _7970;
    assign _7979 = _4911 ? _1547 : _7971;
    assign _7980 = _6082 ? _1547 : _7979;
    assign _358 = _7980;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pf_infl <= _1547;
        else
            f_pf_infl <= _358;
    end
    assign _7984 = f_pf_infl & _7983;
    assign _7985 = _7984 ? _382 : f_shadow0;
    assign _359 = _7985;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_shadow0 <= _1862;
        else
            f_shadow0 <= _359;
    end
    assign _607 = f_shadow0[63:0];
    assign _5963 = _607[26:24];
    assign _5962 = _567[26:24];
    assign _5964 = _593 ? _5963 : _5962;
    assign _5960 = _1126[93:91];
    assign _5959 = _1120[93:91];
    assign _5958 = _1114[93:91];
    assign _5957 = _486[93:91];
    always @* begin
        case (f_winner)
        0:
            _5961 = _5957;
        1:
            _5961 = _5958;
        2:
            _5961 = _5959;
        default:
            _5961 = _5960;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5964 : _5961;
    assign _7986 = f_a_rst[1:1];
    assign _7987 = f_act_en & _7986;
    assign _8003 = _7987 ? _8002 : _8000;
    assign _8005 = _3362 ? _1673 : _8003;
    assign _360 = _8005;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _519 <= _1673;
        else
            _519 <= _360;
    end
    assign _1158 = _1114[25:24];
    always @* begin
        case (_1158)
        0:
            _1159 = f_clk0;
        1:
            _1159 = _519;
        2:
            _1159 = _522;
        default:
            _1159 = _522;
        endcase
    end
    assign _1161 = _1159 == _1544;
    assign _1252 = _1161 ? _1251 : _1248;
    assign _502 = { f_in_eval,
                    f_in_eval };
    assign _503 = { _502,
                    _502 };
    assign _504 = { _503,
                    _503 };
    assign _1126 = f_rec[511:400];
    assign f_chgmask3 = _1126[23:16];
    assign _1120 = f_rec[399:288];
    assign f_chgmask2 = _1120[23:16];
    assign f_chgmask0 = _486[23:16];
    always @* begin
        case (f_winner)
        0:
            _8012 = f_chgmask0;
        1:
            _8012 = f_chgmask1;
        2:
            _8012 = f_chgmask2;
        default:
            _8012 = f_chgmask3;
        endcase
    end
    assign _8013 = _1690 ? _8012 : _1784;
    assign _8014 = ~ _8013;
    assign f_watch = _567[57:50];
    assign _8009 = ~ f_watch;
    assign _8010 = f_changed_all & _8009;
    assign _8015 = _8010 & _8014;
    assign _8006 = _461[0:0];
    assign _8007 = f_in_eval & _8006;
    assign _8016 = _8007 ? _8015 : _1784;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8019 <= _1784;
        else
            _8019 <= _8016;
    end
    assign f_kept = _8019;
    assign _505 = f_kept & _504;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _437 <= _1784;
        else
            _437 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _437;
    assign _8021 = _419 == _1776;
    assign _8023 = _8021 ? _1784 : f_changed;
    assign _8020 = _419 == _1775;
    assign _8024 = _8020 ? f_changed_all : _8023;
    assign _8026 = _3362 ? _1784 : _8024;
    assign _362 = _8026;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_changed <= _1784;
        else
            f_changed <= _362;
    end
    assign _501 = f_changed | f_chg_now;
    assign f_changed_all = _501 | _505;
    assign _1152 = f_changed_all & f_chgmask1;
    assign _1154 = _1152 == _1784;
    assign _1155 = ~ _1154;
    assign f_chgmask1 = _1114[23:16];
    assign _1151 = f_chgmask1 == _1784;
    assign _1156 = _1151 | _1155;
    assign _1145 = _1114[7:0];
    assign _1143 = _1114[15:8];
    assign _364 = pins_in;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _431 <= _1784;
        else
            _431 <= _364;
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pins_s <= _1784;
        else
            f_pins_s <= _431;
    end
    assign _1144 = f_pins_s ^ _1143;
    assign _1146 = _1144 & _1145;
    assign _1148 = _1146 == _1784;
    assign _1114 = f_rec[287:176];
    assign f_valid1 = _1114[111:111];
    assign _1149 = f_valid1 & _1148;
    assign _1157 = _1149 & _1156;
    assign _1253 = _1157 & _1252;
    assign _1263 = _1253 & _1262;
    assign _1302 = _1263 & _1301;
    assign _1303 = f_in_eval & _1302;
    assign _1307 = _1303 & _1306;
    assign f_fire1 = _1307 & _1141;
    assign _1479 = f_fire1 ? _1775 : _1477;
    assign f_winner = f_fire0 ? _3483 : _1479;
    always @* begin
        case (f_winner)
        0:
            _8036 = _4865;
        1:
            _8036 = _4869;
        2:
            _8036 = _4874;
        default:
            _8036 = _4879;
        endcase
    end
    assign _8037 = _8036 == _591;
    assign _8038 = ~ _8037;
    assign _8039 = _8038 ? _8036 : _591;
    assign _8030 = _3362 ? _3354 : _8029;
    assign _365 = _8030;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8029 <= _8528;
        else
            _8029 <= _365;
    end
    assign f_policy = _567[59:58];
    assign _8033 = f_policy == _1776;
    assign _8034 = _8033 ? _8029 : _591;
    assign _8035 = f_viol_now ? _8034 : _591;
    assign _8040 = _1690 ? _8039 : _8035;
    assign _8031 = _419 == _1776;
    assign _8041 = _8031 ? _8040 : _591;
    assign _8042 = _3362 ? _3349 : _8041;
    assign _366 = _8042;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _591 <= _8528;
        else
            _591 <= _366;
    end
    assign _4865 = _486[110:105];
    assign _4866 = _4865 == _591;
    assign _4867 = ~ _4866;
    assign _4868 = f_valid0 & _4867;
    assign _4873 = _4868 | _4872;
    assign _4878 = _4873 | _4877;
    assign _4883 = _4878 | _4882;
    assign _4864 = f_in_eval & _576;
    assign _4884 = _4864 & _4883;
    assign _4911 = _4884 & _4910;
    assign _8044 = _4911 ? _3366 : f_pf_on;
    assign _6080 = ~ _593;
    assign _6081 = f_in_fetch & _6080;
    assign _6079 = _3362 | _605;
    assign _6082 = _6079 | _6081;
    assign _8046 = _6082 ? _1547 : _8044;
    assign _367 = _8046;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_pf_on <= _1547;
        else
            f_pf_on <= _367;
    end
    assign _8047 = ~ _605;
    assign _8048 = _593 & _8047;
    assign _368 = _8048;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _579 <= _1547;
        else
            _579 <= _368;
    end
    assign _576 = _461[1:1];
    assign _580 = _576 | _579;
    assign _574 = f_beat_r == _1555;
    assign _575 = f_in_fetch & _574;
    assign _581 = _575 & _580;
    assign _585 = _581 & f_pf_on;
    assign _593 = _585 & _592;
    assign _605 = _593 & _604;
    assign _3375 = f_beat_r == _3313;
    assign _3376 = f_in_fetch & _3375;
    assign f_entry_now = _3376 | _605;
    assign f_act_en = f_entry_now | _1690;
    assign _8050 = f_act_en & _8049;
    assign _8066 = _8050 ? _8065 : _8063;
    assign _8068 = _3362 ? _1673 : _8066;
    assign _369 = _8068;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_clk0 <= _1673;
        else
            f_clk0 <= _369;
    end
    assign _2956 = _567[33:32];
    always @* begin
        case (_2956)
        0:
            _2957 = f_clk0;
        1:
            _2957 = _519;
        2:
            _2957 = _522;
        default:
            _2957 = _522;
        endcase
    end
    assign _2955 = _567[49:34];
    assign _2958 = _2955 < _2957;
    assign _567 = f_rec[63:0];
    assign _2953 = _567[31:31];
    assign _2951 = ~ _1690;
    assign _2952 = f_in_eval & _2951;
    assign _2954 = _2952 & _2953;
    assign _2959 = _2954 & _2958;
    assign _2964 = _2959 & _2963;
    assign _2986 = _2964 | f_unexp_now;
    assign f_viol_now = _2986 | f_amb_now;
    assign _8074 = f_viol_now ? _8073 : f_beat_r;
    assign _8077 = _1690 ? _8076 : _8074;
    assign _8070 = _419 == _1776;
    assign _8078 = _8070 ? _8077 : f_beat_r;
    assign _8069 = _419 == _1775;
    assign _8083 = _8069 ? _8082 : _8078;
    assign _8085 = _3362 ? _1555 : _8083;
    assign _370 = _8085;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_beat_r <= _1555;
        else
            f_beat_r <= _370;
    end
    assign _534 = f_beat_r == _1555;
    assign f_in_fetch = _419 == _1775;
    assign _535 = f_in_fetch & _534;
    assign _8090 = _535 ? _1491 : _8089;
    assign _8086 = _419 == _1775;
    assign _8091 = _8086 ? _8090 : _475;
    assign _371 = _8091;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _475 <= _1862;
        else
            _475 <= _371;
    end
    assign f_rec = { _475,
                     _478,
                     _481,
                     _484 };
    assign _486 = f_rec[175:64];
    assign f_valid0 = _486[111:111];
    assign _494 = f_valid0 & _493;
    assign _512 = _494 & _511;
    assign _938 = _512 & _937;
    assign _1052 = _938 & _1051;
    assign _1099 = _1052 & _1098;
    assign f_in_eval = _419 == _1776;
    assign _1100 = f_in_eval & _1099;
    assign _1109 = _1100 & _1108;
    assign f_fire0 = _1109 & _1141;
    assign _1575 = f_fire0 | f_fire1;
    assign _1576 = _1575 | f_fire2;
    assign _1690 = _1576 | f_fire3;
    assign _8373 = _1690 ? _8372 : _8370;
    assign _8358 = _419 == _3508;
    assign _8360 = _8358 ? _3483 : _419;
    assign _8356 = _419 == _1776;
    assign _8374 = _8356 ? _8373 : _8360;
    assign _8355 = _419 == _1775;
    assign _8377 = _8355 ? _8376 : _8374;
    assign _8094 = _1759[1:1];
    assign _8093 = _4350 == _2712;
    assign _8095 = _8093 ? _8094 : _1547;
    assign _8096 = _4348 ? _8095 : _1547;
    assign _372 = _8096;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3373 <= _1547;
        else
            _3373 <= _372;
    end
    assign _8379 = _3373 ? _3483 : _8377;
    assign _8098 = _4350 == _2707;
    assign _8099 = _8098 ? _1759 : _1693;
    assign _8100 = _4348 ? _8099 : _1693;
    assign _373 = _8100;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1693 <= _1784;
        else
            _1693 <= _373;
    end
    assign _1694 = _1693[2:2];
    assign _8113 = _1759[6:0];
    assign _8109 = _1840[3:0];
    assign _8111 = _8109 == _2647;
    assign _8106 = _1840[4:4];
    assign _8107 = ~ _8106;
    assign _8104 = _1840[5:5];
    assign _8102 = _1743 == _1555;
    assign _8103 = _1742 & _8102;
    assign _8105 = _8103 & _8104;
    assign _8108 = _8105 & _8107;
    assign _8112 = _8108 & _8111;
    assign _8114 = _8112 ? _8113 : _461;
    assign _374 = _8114;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _461 <= _1771;
        else
            _461 <= _374;
    end
    assign _3359 = _461[5:5];
    assign _3360 = _3359 & _1694;
    assign _3361 = ~ _3360;
    assign _8117 = _1759[5:0];
    assign _8116 = _4350 == _2697;
    assign _8118 = _8116 ? _8117 : _3354;
    assign _8119 = _4348 ? _8118 : _3354;
    assign _375 = _8119;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3354 <= _8528;
        else
            _3354 <= _375;
    end
    assign _3355 = { gnd,
                     _3354 };
    assign _3356 = _3355 < _1886;
    assign _8122 = _1759[5:0];
    assign _8121 = _4350 == _2702;
    assign _8123 = _8121 ? _8122 : _3349;
    assign _8124 = _4348 ? _8123 : _3349;
    assign _376 = _8124;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3349 <= _8528;
        else
            _3349 <= _376;
    end
    assign gnd = 1'b0;
    assign _3350 = { gnd,
                     _3349 };
    assign _3351 = _3350 < _1886;
    assign _3357 = _3351 & _3356;
    assign _8131 = _8130 ? _1759 : _8127;
    assign _8132 = _4455 ? _8131 : _8127;
    assign _377 = _8132;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8127 <= _1784;
        else
            _8127 <= _377;
    end
    assign _8139 = _8138 ? _1759 : _8135;
    assign _8140 = _4455 ? _8139 : _8135;
    assign _378 = _8140;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8135 <= _1784;
        else
            _8135 <= _378;
    end
    assign _8147 = _8146 ? _1759 : _8143;
    assign _8148 = _4455 ? _8147 : _8143;
    assign _379 = _8148;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8143 <= _1784;
        else
            _8143 <= _379;
    end
    assign _8155 = _8154 ? _1759 : _8151;
    assign _8156 = _4455 ? _8155 : _8151;
    assign _380 = _8156;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8151 <= _1784;
        else
            _8151 <= _380;
    end
    assign _8344 = { _8151,
                     _8143,
                     _8135,
                     _8127 };
    assign _8342 = 32'b11111111111111111111111111111111;
    assign _8271 = 32'b11101101101110001000001100100000;
    assign _8269 = _8263[31:1];
    assign _8270 = { _1547,
                     _8269 };
    assign _8272 = _8270 ^ _8271;
    assign _8266 = _8263[31:1];
    assign _8267 = { _1547,
                     _8266 };
    assign _8259 = _8253[31:1];
    assign _8260 = { _1547,
                     _8259 };
    assign _8262 = _8260 ^ _8271;
    assign _8256 = _8253[31:1];
    assign _8257 = { _1547,
                     _8256 };
    assign _8249 = _8243[31:1];
    assign _8250 = { _1547,
                     _8249 };
    assign _8252 = _8250 ^ _8271;
    assign _8246 = _8243[31:1];
    assign _8247 = { _1547,
                     _8246 };
    assign _8239 = _8233[31:1];
    assign _8240 = { _1547,
                     _8239 };
    assign _8242 = _8240 ^ _8271;
    assign _8236 = _8233[31:1];
    assign _8237 = { _1547,
                     _8236 };
    assign _8229 = _8223[31:1];
    assign _8230 = { _1547,
                     _8229 };
    assign _8232 = _8230 ^ _8271;
    assign _8226 = _8223[31:1];
    assign _8227 = { _1547,
                     _8226 };
    assign _8219 = _8213[31:1];
    assign _8220 = { _1547,
                     _8219 };
    assign _8222 = _8220 ^ _8271;
    assign _8216 = _8213[31:1];
    assign _8217 = { _1547,
                     _8216 };
    assign _8209 = _8203[31:1];
    assign _8210 = { _1547,
                     _8209 };
    assign _8212 = _8210 ^ _8271;
    assign _8206 = _8203[31:1];
    assign _8207 = { _1547,
                     _8206 };
    assign _8199 = _8193[31:1];
    assign _8200 = { _1547,
                     _8199 };
    assign _8202 = _8200 ^ _8271;
    assign _8196 = _8193[31:1];
    assign _8197 = { _1547,
                     _8196 };
    assign _8190 = _382[127:120];
    assign _8189 = _382[119:112];
    assign _8188 = _382[111:104];
    assign _8187 = _382[103:96];
    assign _8186 = _382[95:88];
    assign _8185 = _382[87:80];
    assign _8184 = _382[79:72];
    assign _8183 = _382[71:64];
    assign _8182 = _382[63:56];
    assign _8181 = _382[55:48];
    assign _8180 = _382[47:40];
    assign _8179 = _382[39:32];
    assign _8178 = _382[31:24];
    assign _8177 = _382[23:16];
    assign _8176 = _382[15:8];
    assign _382 = ram_rec_rdata;
    assign _8175 = _382[7:0];
    assign _8172 = f_sw_cnt[3:0];
    assign _8174 = _8172 - _2707;
    always @* begin
        case (_8174)
        0:
            _8191 = _8175;
        1:
            _8191 = _8176;
        2:
            _8191 = _8177;
        3:
            _8191 = _8178;
        4:
            _8191 = _8179;
        5:
            _8191 = _8180;
        6:
            _8191 = _8181;
        7:
            _8191 = _8182;
        8:
            _8191 = _8183;
        9:
            _8191 = _8184;
        10:
            _8191 = _8185;
        11:
            _8191 = _8186;
        12:
            _8191 = _8187;
        13:
            _8191 = _8188;
        14:
            _8191 = _8189;
        default:
            _8191 = _8190;
        endcase
    end
    assign _8192 = { _466,
                     _8191 };
    assign _8169 = f_sw_cnt == _1562;
    assign _8170 = ~ _8169;
    assign _8274 = _8170 ? _8273 : _8167;
    assign _8167 = _8162 ? _8342 : _8165;
    assign _8275 = f_sweeping ? _8274 : _8167;
    assign _383 = _8275;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8165 <= _8342;
        else
            _8165 <= _383;
    end
    assign _8193 = _8165 ^ _8192;
    assign _8194 = _8193[0:0];
    assign _8203 = _8194 ? _8202 : _8197;
    assign _8204 = _8203[0:0];
    assign _8213 = _8204 ? _8212 : _8207;
    assign _8214 = _8213[0:0];
    assign _8223 = _8214 ? _8222 : _8217;
    assign _8224 = _8223[0:0];
    assign _8233 = _8224 ? _8232 : _8227;
    assign _8234 = _8233[0:0];
    assign _8243 = _8234 ? _8242 : _8237;
    assign _8244 = _8243[0:0];
    assign _8253 = _8244 ? _8252 : _8247;
    assign _8254 = _8253[0:0];
    assign _8263 = _8254 ? _8262 : _8257;
    assign _8264 = _8263[0:0];
    assign _8273 = _8264 ? _8272 : _8267;
    assign _8343 = _8273 ^ _8342;
    assign f_sw_match = _8343 == _8344;
    assign _8346 = f_sw_last ? f_sw_match : _8341;
    assign _8348 = _8329 ? _1547 : _8346;
    assign _2233 = ~ f_sweeping;
    assign _2232 = _2231 & _421;
    assign f_store_we = _2232 & _2233;
    assign _8336 = f_store_we | _8326;
    assign _8337 = _8336 | f_spec_we;
    assign _8339 = _8337 ? _1547 : f_image_valid;
    assign _8341 = _8162 ? _1547 : _8339;
    assign _1884 = 7'b1000000;
    assign _8288 = _1884 < _8278;
    assign _8282 = _1759[6:0];
    assign _8283 = _8281 ? _8282 : _8278;
    assign _8284 = _4455 ? _8283 : _8278;
    assign _384 = _8284;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8278 <= _1771;
        else
            _8278 <= _384;
    end
    assign _8286 = _8278 == _1771;
    assign _8289 = _8286 | _8288;
    assign _8291 = _8289 ? _1884 : _8278;
    assign _8292 = f_spec_we ? _8291 : _1886;
    assign _385 = _8292;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1886 <= _1884;
        else
            _1886 <= _385;
    end
    assign _1888 = { _1886,
                     _8528 };
    assign _8295 = 13'b0000000000001;
    assign _8296 = f_sw_cnt + _8295;
    assign _8294 = _8162 ? _1562 : f_sw_cnt;
    assign _8297 = f_sweeping ? _8296 : _8294;
    assign _386 = _8297;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_sw_cnt <= _1562;
        else
            f_sw_cnt <= _386;
    end
    assign f_sw_last = f_sw_cnt == _1888;
    assign _8332 = f_sw_last ? _1547 : _8322;
    assign _8279 = _1840[3:0];
    assign _8281 = _8279 == _2642;
    assign _8300 = _8281 ? _3366 : _1547;
    assign _8301 = _4455 ? _8300 : _1547;
    assign _387 = _8301;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _4612 <= _1547;
        else
            _4612 <= _387;
    end
    assign f_spec_we = _4612 & _421;
    assign _8128 = _1840[3:0];
    assign _8130 = _8128 == _2672;
    assign _8304 = _8130 ? _3366 : _1547;
    assign _8136 = _1840[3:0];
    assign _8138 = _8136 == _2667;
    assign _8306 = _8138 ? _3366 : _8304;
    assign _8144 = _1840[3:0];
    assign _8146 = _8144 == _2662;
    assign _8308 = _8146 ? _3366 : _8306;
    assign _8152 = _1840[3:0];
    assign _8154 = _8152 == _2657;
    assign _8310 = _8154 ? _3366 : _8308;
    assign _4454 = _1840[4:4];
    assign _4451 = _1840[5:5];
    assign _4452 = ~ _4451;
    assign _4449 = _1743 == _1555;
    assign _4450 = _1742 & _4449;
    assign _4453 = _4450 & _4452;
    assign _4455 = _4453 & _4454;
    assign _8311 = _4455 ? _8310 : _1547;
    assign _388 = _8311;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8326 <= _1547;
        else
            _8326 <= _388;
    end
    assign _2803 = _1840[3:0];
    assign _2805 = _2803 == _2636;
    assign _8314 = _2805 ? _3366 : _1547;
    assign _1859 = _1743 == _3295;
    assign _1860 = _1742 & _1859;
    assign _8315 = _1860 ? _8314 : _1547;
    assign _389 = _8315;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _2231 <= _1547;
        else
            _2231 <= _389;
    end
    assign _8323 = _3342 | _2231;
    assign _8327 = _8323 | _8326;
    assign _8328 = _8327 | f_spec_we;
    assign _8329 = f_sweeping & _8328;
    assign _8334 = _8329 ? _1547 : _8332;
    assign _8161 = ~ f_sweeping;
    assign _8318 = _1759[4:4];
    assign _8317 = _4350 == _2712;
    assign _8319 = _8317 ? _8318 : _1547;
    assign _8320 = _4348 ? _8319 : _1547;
    assign _390 = _8320;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8159 <= _1547;
        else
            _8159 <= _390;
    end
    assign _8160 = _8159 & _421;
    assign _8162 = _8160 & _8161;
    assign _8322 = _8162 ? _3366 : f_sweeping;
    assign _8335 = f_sweeping ? _8334 : _8322;
    assign _391 = _8335;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_sweeping <= _1547;
        else
            f_sweeping <= _391;
    end
    assign _8349 = f_sweeping ? _8348 : _8341;
    assign _392 = _8349;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            f_image_valid <= _1547;
        else
            f_image_valid <= _392;
    end
    assign _8352 = _1759[0:0];
    assign _4350 = _1840[3:0];
    assign _8351 = _4350 == _2712;
    assign _8353 = _8351 ? _8352 : _1547;
    assign _4346 = _1840[4:4];
    assign _4347 = ~ _4346;
    assign _4343 = _1840[5:5];
    assign _4344 = ~ _4343;
    assign _4341 = _1743 == _1555;
    assign _1741 = ~ _1740;
    assign _1736 = _1730 & _1735;
    assign _1742 = _1736 & _1741;
    assign _4342 = _1742 & _4341;
    assign _4345 = _4342 & _4344;
    assign _4348 = _4345 & _4347;
    assign _8354 = _4348 ? _8353 : _1547;
    assign _393 = _8354;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _3342 <= _1547;
        else
            _3342 <= _393;
    end
    assign _3346 = _3342 & f_image_valid;
    assign _3358 = _3346 & _3357;
    assign _3362 = _3358 & _3361;
    assign _8381 = _3362 ? _1775 : _8379;
    assign _394 = _8381;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _419 <= _3483;
        else
            _419 <= _394;
    end
    assign _421 = _419 == _3483;
    assign _2946 = ~ _421;
    assign _395 = _2946;
    assign _8448 = { _395,
                     _142,
                     _140,
                     _133,
                     _8446,
                     _8447,
                     _130,
                     _129 };
    assign _8445 = _1840[3:0];
    always @* begin
        case (_8445)
        0:
            _8462 = _8448;
        1:
            _8462 = _1693;
        2:
            _8462 = _8450;
        3:
            _8462 = _8452;
        4:
            _8462 = _2838;
        5:
            _8462 = _1008;
        6:
            _8462 = _8453;
        7:
            _8462 = _8455;
        8:
            _8462 = _8456;
        9:
            _8462 = _8457;
        10:
            _8462 = _8458;
        11:
            _8462 = _8459;
        12:
            _8462 = _8460;
        13:
            _8462 = _8461;
        14:
            _8462 = _5925;
        default:
            _8462 = _5918;
        endcase
    end
    assign _8444 = _1840[4:4];
    assign _8480 = _8444 ? _8479 : _8462;
    assign _8443 = _1840[5:5];
    assign _8501 = _8443 ? _8500 : _8480;
    assign _8441 = _1840[4:4];
    assign _8400 = _1840[15:3];
    assign _8402 = { _8400,
                     _1555 };
    assign _8399 = _1840 + _8057;
    assign _8394 = _1840[2:0];
    assign _8396 = _8394 == _3319;
    assign _8393 = _1743 == _3307;
    assign _8397 = _8393 & _8396;
    assign _8403 = _8397 ? _8402 : _8399;
    assign _8389 = _1840[15:8];
    assign _8390 = { _8389,
                     _1759 };
    assign _8386 = _1840[7:0];
    assign _8387 = { _1759,
                     _8386 };
    assign _8385 = _1733 == _1775;
    assign _8388 = _8385 ? _8387 : _1840;
    assign _8383 = _1733 == _1776;
    assign _8391 = _8383 ? _8390 : _8388;
    assign _8404 = _1735 ? _8403 : _8391;
    assign _8405 = _1730 ? _8404 : _1840;
    assign _396 = _8405;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1840 <= _1673;
        else
            _1840 <= _396;
    end
    assign _8440 = _1840[5:5];
    assign _8442 = _8440 & _8441;
    assign _8533 = _8442 ? _8532 : _8501;
    assign _1743 = _1739[2:0];
    always @* begin
        case (_1743)
        0:
            _8557 = _8533;
        1:
            _8557 = _1784;
        2:
            _8557 = _8540;
        3:
            _8557 = _8550;
        4:
            _8557 = _1784;
        5:
            _8557 = _8553;
        6:
            _8557 = _1784;
        default:
            _8557 = _8556;
        endcase
    end
    assign _398 = mosi;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1755 <= _1547;
        else
            _1755 <= _398;
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1758 <= _1547;
        else
            _1758 <= _1755;
    end
    assign _8406 = _1759[6:0];
    assign _8407 = _1724 ? _8406 : _1752;
    assign _399 = _8407;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1752 <= _1771;
        else
            _1752 <= _399;
    end
    assign _1759 = { _1752,
                     _1758 };
    assign _8413 = _1733 == _3483;
    assign _8414 = _8413 ? _1759 : _1739;
    assign _8415 = _1730 ? _8414 : _1739;
    assign _8417 = _8411 ? _1784 : _8415;
    assign _400 = _8417;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1739 <= _1784;
        else
            _1739 <= _400;
    end
    assign _1740 = _1739[7:7];
    assign _8422 = _1733 + _1775;
    assign _8419 = _1733 == _3508;
    assign _8420 = ~ _8419;
    assign _8423 = _8420 ? _8422 : _1733;
    assign _1729 = _1727 == _3331;
    assign _1730 = _1724 & _1729;
    assign _8424 = _1730 ? _8423 : _1733;
    assign _8426 = _8411 ? _3483 : _8424;
    assign _401 = _8426;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1733 <= _3483;
        else
            _1733 <= _401;
    end
    assign _1735 = _1733 == _3508;
    assign _8438 = _1735 & _1740;
    assign _8558 = _8438 ? _8557 : _1784;
    assign _8435 = _8434[6:0];
    assign _8437 = { _8435,
                     _1547 };
    assign _8428 = _1727 + _3295;
    assign _1723 = ~ _1722;
    assign _1719 = _1712 & _1718;
    assign _1724 = _1719 & _1723;
    assign _8429 = _1724 ? _8428 : _1727;
    assign _8431 = _8411 ? _1555 : _8429;
    assign _402 = _8431;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1727 <= _1555;
        else
            _1727 <= _402;
    end
    assign _4595 = _1727 == _1555;
    assign _8559 = _4595 ? _8558 : _8437;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1722 <= _1547;
        else
            _1722 <= _1718;
    end
    assign _404 = sck;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1715 <= _1547;
        else
            _1715 <= _404;
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1718 <= _1547;
        else
            _1718 <= _1715;
    end
    assign _4588 = ~ _1718;
    assign _4589 = _1712 & _4588;
    assign _4590 = _4589 & _1722;
    assign _8560 = _4590 ? _8559 : _8434;
    assign _8410 = ~ _1711;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8409 <= vdd;
        else
            _8409 <= _1711;
    end
    assign _8411 = _8409 & _8410;
    assign _8564 = _8411 ? _8563 : _8560;
    assign _405 = _8564;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _8434 <= _1784;
        else
            _8434 <= _405;
    end
    assign _8565 = _8434[7:7];
    assign vdd = 1'b1;
    assign _407 = clear;
    assign _409 = clock;
    assign _411 = cs_n;
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1709 <= vdd;
        else
            _1709 <= _411;
    end
    always @(posedge _409 or posedge _407) begin
        if (_407)
            _1711 <= vdd;
        else
            _1711 <= _1709;
    end
    assign _1712 = ~ _1711;
    assign _8566 = _1712 & _8565;
    assign tr_gap = f_tr_gap;
    assign miso = _8566;
    assign irq = _3019;
    assign viol = _2990;
    assign entry = f_in_fetch;
    assign dbg = _2985;
    assign pins_out = _2933;
    assign pins_oe = _2931;
    assign ram_rec_addr = _2832;
    assign ram_rec_re = _2799;
    assign ram_rec_we = _2718;
    assign ram_rec_wdata = _2717;
    assign ram_cov_addr = _1857;
    assign ram_cov_re = _1831;
    assign ram_cov_we = _1826;
    assign ram_cov_wdata = _1809;

endmodule
