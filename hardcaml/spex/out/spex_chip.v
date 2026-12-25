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
    ram_rec_bm,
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
    output [15:0] ram_rec_bm;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _472;
    wire [23:0] _475;
    wire [23:0] _476;
    wire [23:0] _1;
    reg [23:0] _473;
    wire [31:0] _1755;
    wire [11:0] _1749;
    wire _1746;
    wire _1747;
    wire [11:0] _1748;
    wire _1750;
    wire [11:0] _1751;
    wire [11:0] _1752;
    wire [11:0] _1738;
    wire [11:0] _1516;
    wire [11:0] _1513;
    wire [12:0] _1510;
    wire [9:0] _1507;
    wire [12:0] _1508;
    wire [12:0] _1509;
    wire [2:0] _1503;
    reg [2:0] _1483;
    wire [2:0] _2;
    reg [2:0] _1504;
    wire [12:0] _1505;
    wire [12:0] _1490;
    wire [12:0] _1489;
    wire [15:0] _1484;
    wire _1488;
    wire [12:0] _1491;
    wire [12:0] _3;
    reg [12:0] _1500;
    wire _1506;
    wire [12:0] _1511;
    wire [12:0] _1497;
    wire _1512;
    wire [11:0] _1515;
    wire _1495;
    wire [15:0] _1492;
    wire _1493;
    wire _4;
    reg _1496;
    wire [11:0] _1517;
    wire [11:0] _5;
    reg [11:0] _1739;
    wire [11:0] _1520;
    reg [1:0] _1486;
    reg [15:0] _1487;
    wire [15:0] _1518;
    wire _1519;
    wire [11:0] _1522;
    wire [11:0] _6;
    reg [11:0] _1736;
    wire _1740;
    wire _1741;
    wire [11:0] _1742;
    wire [11:0] _1733;
    wire _1743;
    wire [11:0] _1744;
    wire [7:0] _1731;
    wire _1732;
    wire [11:0] _1745;
    wire [7:0] _1729;
    wire [7:0] _1728;
    wire [1:0] _1723;
    wire [1:0] _1722;
    wire _1653;
    wire _1645;
    wire _1654;
    wire _7;
    reg _1721;
    wire [1:0] _1724;
    wire [6:0] _1718;
    wire [8:0] _1725;
    wire [7:0] _1716;
    wire [8:0] _1717;
    wire [8:0] _1726;
    wire _1727;
    wire [7:0] _1730;
    wire [31:0] _1753;
    wire [31:0] _1695;
    wire [23:0] _1707;
    wire [31:0] _1708;
    wire [31:0] _1709;
    wire [31:0] _8;
    reg [31:0] _1696;
    wire [31:0] _1754;
    wire [31:0] _1756;
    wire _1772;
    wire _1773;
    wire _1777;
    wire _1770;
    wire _1765;
    wire _1763;
    wire _1761;
    wire _1760;
    wire _1762;
    wire _1764;
    wire _1766;
    wire f_host_cov_we;
    wire _1775;
    wire _1774;
    wire _1776;
    wire _1778;
    wire [7:0] _12;
    reg [7:0] _1803;
    wire [7:0] _13;
    reg [7:0] _1799;
    wire [7:0] _1791;
    wire [7:0] _1792;
    wire [7:0] _1793;
    wire [7:0] _14;
    reg [7:0] _1784;
    wire [7:0] _1794;
    wire [7:0] _1795;
    wire [7:0] _1796;
    wire [7:0] _1800;
    wire [7:0] _1804;
    wire _2009;
    wire _2008;
    wire _2007;
    wire _2006;
    wire _2005;
    wire _2004;
    wire _2003;
    wire _2001;
    wire _2002;
    wire _1999;
    wire _2000;
    wire _1997;
    wire _1998;
    wire _1995;
    wire _1996;
    wire _1992;
    wire _1993;
    wire _1994;
    wire _1989;
    wire _1990;
    wire _1991;
    wire _1985;
    wire _1986;
    wire _1987;
    wire _1988;
    wire _1981;
    wire _1982;
    wire _1983;
    wire _1984;
    wire _1977;
    wire _1976;
    wire _1978;
    wire _1975;
    wire _1979;
    wire [3:0] _1972;
    wire [3:0] _1968;
    wire [3:0] _1973;
    wire _1974;
    wire _1980;
    wire [15:0] _2010;
    wire [7:0] _2017;
    wire [7:0] _17;
    reg [7:0] _2016;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2370;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2717;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2724;
    wire [7:0] _22;
    reg [7:0] _2723;
    wire [7:0] _2746;
    wire [7:0] _23;
    reg [7:0] _2745;
    wire [7:0] _2747;
    wire [7:0] _2748;
    wire [7:0] _2749;
    wire [15:0] _2750;
    wire [31:0] _2751;
    wire [63:0] _2752;
    wire [127:0] _2753;
    wire _2772;
    wire _2770;
    wire _2755;
    wire _2754;
    wire _2756;
    wire _2771;
    wire _2776;
    wire _2774;
    wire _2775;
    wire _2777;
    wire _2773;
    wire _2778;
    wire [1:0] _2789;
    wire [7:0] _2790;
    wire [7:0] _2787;
    wire [11:0] _2779;
    wire [11:0] _2780;
    wire [11:0] _27;
    reg [11:0] _1971;
    wire [7:0] _2782;
    wire [7:0] _2781;
    wire [7:0] _2783;
    wire [7:0] _2788;
    wire [7:0] _2791;
    wire [7:0] _2925;
    wire [7:0] _2926;
    wire [7:0] _2927;
    wire [7:0] _2928;
    wire [7:0] _2929;
    wire [3:0] _2980;
    wire [3:0] _2946;
    wire [1:0] _2932;
    wire [3:0] _2936;
    wire [3:0] _2931;
    wire [1:0] _2930;
    reg [3:0] _2981;
    wire _8582;
    wire _8581;
    wire [7:0] _8583;
    wire [7:0] _3042;
    wire [7:0] _35;
    reg [7:0] _3021;
    wire [7:0] _36;
    wire [7:0] _8576;
    wire [4:0] _3257;
    wire _3258;
    wire _3259;
    reg [7:0] _3260;
    wire [4:0] _3251;
    wire _3252;
    wire _3253;
    reg [7:0] _3254;
    wire [4:0] _3245;
    wire _3246;
    wire _3247;
    reg [7:0] _3248;
    wire [4:0] _3239;
    wire _3240;
    wire _3241;
    reg [7:0] _3242;
    wire [4:0] _3233;
    wire _3234;
    wire _3235;
    reg [7:0] _3236;
    wire [4:0] _3227;
    wire _3228;
    wire _3229;
    reg [7:0] _3230;
    wire [4:0] _3221;
    wire _3222;
    wire _3223;
    reg [7:0] _3224;
    wire [4:0] _3215;
    wire _3216;
    wire _3217;
    reg [7:0] _3218;
    wire [4:0] _3209;
    wire _3210;
    wire _3211;
    reg [7:0] _3212;
    wire [4:0] _3203;
    wire _3204;
    wire _3205;
    reg [7:0] _3206;
    wire [4:0] _3197;
    wire _3198;
    wire _3199;
    reg [7:0] _3200;
    wire [4:0] _3191;
    wire _3192;
    wire _3193;
    reg [7:0] _3194;
    wire [4:0] _3185;
    wire _3186;
    wire _3187;
    reg [7:0] _3188;
    wire [4:0] _3179;
    wire _3180;
    wire _3181;
    reg [7:0] _3182;
    wire [4:0] _3173;
    wire _3174;
    wire _3175;
    reg [7:0] _3176;
    wire [4:0] _3167;
    wire _3168;
    wire _3169;
    reg [7:0] _3170;
    wire [4:0] _3161;
    wire _3162;
    wire _3163;
    reg [7:0] _3164;
    wire [4:0] _3155;
    wire _3156;
    wire _3157;
    reg [7:0] _3158;
    wire [4:0] _3149;
    wire _3150;
    wire _3151;
    reg [7:0] _3152;
    wire [4:0] _3143;
    wire _3144;
    wire _3145;
    reg [7:0] _3146;
    wire [4:0] _3137;
    wire _3138;
    wire _3139;
    reg [7:0] _3140;
    wire [4:0] _3131;
    wire _3132;
    wire _3133;
    reg [7:0] _3134;
    wire [4:0] _3125;
    wire _3126;
    wire _3127;
    reg [7:0] _3128;
    wire [4:0] _3119;
    wire _3120;
    wire _3121;
    reg [7:0] _3122;
    wire [4:0] _3113;
    wire _3114;
    wire _3115;
    reg [7:0] _3116;
    wire [4:0] _3107;
    wire _3108;
    wire _3109;
    reg [7:0] _3110;
    wire [4:0] _3101;
    wire _3102;
    wire _3103;
    reg [7:0] _3104;
    wire [4:0] _3095;
    wire _3096;
    wire _3097;
    reg [7:0] _3098;
    wire [4:0] _3089;
    wire _3090;
    wire _3091;
    reg [7:0] _3092;
    wire [4:0] _3083;
    wire _3084;
    wire _3085;
    reg [7:0] _3086;
    wire [4:0] _3077;
    wire _3078;
    wire _3079;
    reg [7:0] _3080;
    wire [4:0] _3071;
    wire [4:0] _3053;
    wire [4:0] _3054;
    wire [4:0] _3048;
    wire [4:0] _3049;
    wire [4:0] _3055;
    reg [4:0] _3058;
    wire [4:0] _37;
    wire _3072;
    wire _3073;
    reg [7:0] _3074;
    wire [4:0] _3067;
    wire [4:0] _3068;
    wire [4:0] _38;
    reg [4:0] _3052;
    reg [7:0] _3261;
    wire [7:0] _39;
    wire [7:0] _8573;
    wire [7:0] _8567;
    wire [7:0] _8566;
    wire [7:0] _8565;
    wire [7:0] _8564;
    wire [7:0] _8563;
    wire [1:0] _3303;
    wire _3304;
    wire _3305;
    wire [47:0] _3302;
    reg [47:0] _3306;
    wire _3298;
    wire _3299;
    reg [47:0] _3300;
    wire _3292;
    wire _3293;
    reg [47:0] _3294;
    wire [1:0] _3285;
    wire [1:0] _3270;
    wire [1:0] _3271;
    wire [1:0] _40;
    reg [1:0] _3268;
    wire _3286;
    wire _3287;
    reg [47:0] _3288;
    wire [1:0] _3281;
    wire [1:0] _3282;
    wire [1:0] _41;
    reg [1:0] _3279;
    reg [47:0] _3307;
    wire [47:0] _42;
    wire [7:0] _8562;
    wire [2:0] _8561;
    reg [7:0] _8568;
    wire [7:0] _8570;
    wire [7:0] _8559;
    wire [7:0] _8558;
    wire [7:0] _8557;
    wire [31:0] _44;
    wire _3308;
    wire _3309;
    wire [31:0] _3311;
    wire [31:0] _45;
    wire [7:0] _8556;
    wire [1:0] _8555;
    reg [7:0] _8560;
    wire [3:0] _3546;
    wire _3583;
    wire _3584;
    wire _3581;
    wire _3585;
    reg [7:0] _3575;
    wire [7:0] _3566;
    wire [7:0] _3567;
    wire [7:0] _3360;
    wire [7:0] _3358;
    wire [7:0] _3357;
    wire [7:0] _3356;
    wire [7:0] _3355;
    reg [7:0] _3359;
    wire [7:0] _3361;
    wire [7:0] _3362;
    wire [7:0] _3353;
    wire [7:0] _3354;
    wire [7:0] _3363;
    wire [7:0] _3413;
    wire [7:0] _3414;
    wire [7:0] _3416;
    wire [7:0] _3418;
    wire [7:0] _46;
    reg [7:0] f_poe;
    wire [7:0] _3568;
    reg [7:0] _3571;
    wire [7:0] _3561;
    reg _2922;
    wire _2920;
    wire _2919;
    wire _2917;
    wire _2918;
    wire _2916;
    wire _2915;
    wire _2914;
    wire [2:0] _2913;
    reg _2921;
    wire _2912;
    wire _2923;
    reg _2910;
    wire _2908;
    wire _2907;
    wire _2905;
    wire _2906;
    wire _2904;
    wire _2903;
    wire _2902;
    wire [2:0] _2901;
    reg _2909;
    wire _2900;
    wire _2911;
    reg _2898;
    wire _2896;
    wire _2895;
    wire _2893;
    wire _2894;
    wire _2892;
    wire _2891;
    wire _2890;
    wire [2:0] _2889;
    reg _2897;
    wire _2888;
    wire _2899;
    reg _2886;
    wire _2884;
    wire _2883;
    wire _2881;
    wire _2882;
    wire _2880;
    wire _2879;
    wire _2878;
    wire [2:0] _2877;
    reg _2885;
    wire _2876;
    wire _2887;
    reg _2874;
    wire _2872;
    wire _2871;
    wire _2869;
    wire _2870;
    wire _2868;
    wire _2867;
    wire _2866;
    wire [2:0] _2865;
    reg _2873;
    wire _2864;
    wire _2875;
    reg _2862;
    wire _2860;
    wire _2859;
    wire _2857;
    wire _2858;
    wire _2856;
    wire _2855;
    wire _2854;
    wire [2:0] _2853;
    reg _2861;
    wire _2852;
    wire _2863;
    reg _2850;
    wire _2848;
    wire _2847;
    wire _2845;
    wire _2846;
    wire _2844;
    wire _2843;
    wire _2842;
    wire [2:0] _2841;
    reg _2849;
    wire _2840;
    wire _2851;
    wire _3456;
    wire _3453;
    wire _3454;
    wire _3455;
    wire _3457;
    wire _3459;
    wire _47;
    reg _2836;
    wire _2833;
    wire f_lane1_ck;
    wire _3497;
    wire _3494;
    wire _3495;
    wire _3496;
    wire _3498;
    wire _3500;
    wire _48;
    reg _2831;
    wire _2828;
    wire f_lane0_ck;
    reg _2838;
    wire _2826;
    wire _2825;
    wire _2821;
    wire _2822;
    wire _2820;
    wire _2819;
    wire [3:0] _3525;
    wire [7:0] _3527;
    wire [5:0] _3521;
    wire [7:0] _3523;
    wire [6:0] _3517;
    wire [7:0] _3519;
    wire _3516;
    wire [7:0] _3520;
    wire _3515;
    wire [7:0] _3524;
    wire _3514;
    wire [7:0] _3528;
    wire [7:0] _3529;
    wire [3:0] _3408;
    wire [7:0] _3410;
    wire [5:0] _3404;
    wire [7:0] _3406;
    wire [6:0] _3400;
    wire [7:0] _3402;
    wire [7:0] _3397;
    wire [7:0] _3396;
    wire [7:0] _3395;
    reg [7:0] _3399;
    wire _3379;
    wire [7:0] _3403;
    wire _3378;
    wire [7:0] _3407;
    wire _3377;
    wire [7:0] _3411;
    wire _3364;
    wire f_a_tx_en;
    wire [7:0] _3412;
    wire [7:0] _3512;
    wire [7:0] _3508;
    wire [7:0] _3506;
    wire [7:0] _3505;
    wire [7:0] _3504;
    wire [7:0] _3503;
    reg [7:0] _3507;
    wire [7:0] _3509;
    wire [7:0] _3510;
    wire [7:0] _3351;
    wire [7:0] _3349;
    wire [7:0] _3348;
    wire [7:0] _3347;
    wire [7:0] _3346;
    reg [7:0] _3350;
    wire [7:0] f_a_mask;
    wire [7:0] _3501;
    wire [7:0] _3502;
    wire [7:0] _3511;
    wire [7:0] _3513;
    wire [7:0] _3530;
    wire _3343;
    wire f_drive;
    wire _3345;
    wire [7:0] _3531;
    wire [7:0] _3533;
    wire [7:0] _49;
    reg [7:0] f_pout;
    wire _2816;
    wire [23:0] _2811;
    wire [2:0] _2812;
    reg _2827;
    wire [5:0] _3538;
    wire [5:0] _3537;
    wire _3539;
    wire _3535;
    wire _3536;
    wire _3540;
    wire [7:0] _3541;
    wire [7:0] _50;
    reg [7:0] _2800;
    wire _2801;
    wire _2839;
    wire [7:0] _2924;
    wire [7:0] _51;
    wire [7:0] _3562;
    reg [7:0] _3565;
    wire [7:0] _3572;
    wire [7:0] _3576;
    wire _3578;
    wire _3579;
    wire [2:0] _3557;
    wire _3558;
    wire _3559;
    wire _3556;
    wire _3560;
    wire _3552;
    wire [5:0] _3550;
    wire _3551;
    wire _3553;
    wire _3549;
    wire _3554;
    wire [3:0] f_trip_now;
    wire [3:0] _3587;
    wire [3:0] _3589;
    wire [3:0] _52;
    reg [3:0] trip_r;
    wire [3:0] _53;
    wire _3593;
    wire _3594;
    wire _3595;
    wire _3597;
    wire _54;
    reg _3592;
    wire _55;
    wire _56;
    wire [7:0] _8550;
    wire [7:0] _8548;
    wire [7:0] _8547;
    wire [7:0] _8546;
    wire [31:0] _4245;
    wire _4243;
    wire [31:0] _4246;
    wire _4235;
    wire [31:0] _4238;
    wire _4227;
    wire [31:0] _4230;
    wire _4219;
    wire [31:0] _4222;
    wire _4211;
    wire [31:0] _4214;
    wire _4203;
    wire [31:0] _4206;
    wire _4195;
    wire [31:0] _4198;
    wire _4187;
    wire [31:0] _4190;
    wire _4179;
    wire [31:0] _4182;
    wire _4171;
    wire [31:0] _4174;
    wire _4163;
    wire [31:0] _4166;
    wire _4155;
    wire [31:0] _4158;
    wire _4147;
    wire [31:0] _4150;
    wire _4139;
    wire [31:0] _4142;
    wire _4131;
    wire [31:0] _4134;
    wire _4123;
    wire [31:0] _4126;
    wire _4115;
    wire [31:0] _4118;
    wire _4107;
    wire [31:0] _4110;
    wire _4099;
    wire [31:0] _4102;
    wire _4091;
    wire [31:0] _4094;
    wire [7:0] _4083;
    wire [2:0] _4066;
    wire [28:0] _3605;
    wire [28:0] _3607;
    wire [28:0] _3608;
    wire [2:0] _3602;
    wire [2:0] _3601;
    wire _3603;
    wire [28:0] _3609;
    wire [28:0] _57;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4063;
    wire [2:0] _3629;
    wire [2:0] _3627;
    wire _3623;
    wire _3624;
    wire _3621;
    wire _3625;
    wire [2:0] _3628;
    wire _3618;
    wire _3619;
    wire _3616;
    wire _3615;
    wire _3617;
    wire _3620;
    wire [2:0] _3630;
    wire _3611;
    wire [2:0] _3631;
    wire [2:0] _58;
    reg [2:0] _3614;
    wire _4054;
    wire [2:0] _4056;
    wire [2:0] _3648;
    wire _3644;
    wire _3645;
    wire _3642;
    wire _3646;
    wire [2:0] _3649;
    wire _3639;
    wire _3640;
    wire _3637;
    wire _3636;
    wire _3638;
    wire _3641;
    wire [2:0] _3651;
    wire _3632;
    wire [2:0] _3652;
    wire [2:0] _59;
    reg [2:0] _3635;
    wire _4051;
    wire [2:0] _4053;
    wire [2:0] _4057;
    wire [2:0] _3669;
    wire _3665;
    wire _3666;
    wire _3663;
    wire _3667;
    wire [2:0] _3670;
    wire _3660;
    wire _3661;
    wire _3658;
    wire _3657;
    wire _3659;
    wire _3662;
    wire [2:0] _3672;
    wire _3653;
    wire [2:0] _3673;
    wire [2:0] _60;
    reg [2:0] _3656;
    wire _4047;
    wire [2:0] _4049;
    wire [2:0] _3690;
    wire _3686;
    wire _3687;
    wire _3684;
    wire _3688;
    wire [2:0] _3691;
    wire _3681;
    wire _3682;
    wire _3679;
    wire _3678;
    wire _3680;
    wire _3683;
    wire [2:0] _3693;
    wire _3674;
    wire [2:0] _3694;
    wire [2:0] _61;
    reg [2:0] _3677;
    wire _4044;
    wire [2:0] _4046;
    wire [2:0] _4050;
    wire [2:0] _4058;
    wire [2:0] _3711;
    wire _3707;
    wire _3708;
    wire _3705;
    wire _3709;
    wire [2:0] _3712;
    wire _3702;
    wire _3703;
    wire _3700;
    wire _3699;
    wire _3701;
    wire _3704;
    wire [2:0] _3714;
    wire _3695;
    wire [2:0] _3715;
    wire [2:0] _62;
    reg [2:0] _3698;
    wire _4039;
    wire [2:0] _4041;
    wire [2:0] _3732;
    wire _3728;
    wire _3729;
    wire _3726;
    wire _3730;
    wire [2:0] _3733;
    wire _3723;
    wire _3724;
    wire _3721;
    wire _3720;
    wire _3722;
    wire _3725;
    wire [2:0] _3735;
    wire _3716;
    wire [2:0] _3736;
    wire [2:0] _63;
    reg [2:0] _3719;
    wire _4036;
    wire [2:0] _4038;
    wire [2:0] _4042;
    wire [2:0] _3753;
    wire _3749;
    wire _3750;
    wire _3747;
    wire _3751;
    wire [2:0] _3754;
    wire _3744;
    wire _3745;
    wire _3742;
    wire _3741;
    wire _3743;
    wire _3746;
    wire [2:0] _3756;
    wire _3737;
    wire [2:0] _3757;
    wire [2:0] _64;
    reg [2:0] _3740;
    wire _4032;
    wire [2:0] _4034;
    wire [2:0] _3774;
    wire _3770;
    wire _3771;
    wire _3768;
    wire _3772;
    wire [2:0] _3775;
    wire _3765;
    wire _3766;
    wire _3763;
    wire _3762;
    wire _3764;
    wire _3767;
    wire [2:0] _3777;
    wire _3758;
    wire [2:0] _3778;
    wire [2:0] _65;
    reg [2:0] _3761;
    wire _4029;
    wire [2:0] _4031;
    wire [2:0] _4035;
    wire [2:0] _4043;
    wire [2:0] _4059;
    wire _4024;
    wire _4023;
    wire _4025;
    wire _4021;
    wire _4020;
    wire _4022;
    wire _4026;
    wire _4017;
    wire _4016;
    wire _4018;
    wire _4014;
    wire _4013;
    wire _4015;
    wire _4019;
    wire _4027;
    wire [2:0] _4060;
    wire [2:0] _3797;
    wire _3793;
    wire _3794;
    wire _3791;
    wire _3795;
    wire [2:0] _3798;
    wire _3788;
    wire _3789;
    wire _3787;
    wire _3790;
    wire [2:0] _3800;
    wire _3781;
    wire [2:0] _3786;
    wire _3779;
    wire [2:0] _3801;
    wire [2:0] _66;
    reg [2:0] _3784;
    wire _4002;
    wire _4001;
    wire _4003;
    wire [2:0] _4005;
    wire [2:0] _3819;
    wire _3815;
    wire _3816;
    wire _3813;
    wire _3817;
    wire [2:0] _3820;
    wire _3810;
    wire _3811;
    wire _3809;
    wire _3812;
    wire [2:0] _3822;
    wire _3803;
    wire [2:0] _3808;
    wire _3802;
    wire [2:0] _3823;
    wire [2:0] _67;
    reg [2:0] _3806;
    wire _3997;
    wire _3996;
    wire _3998;
    wire [2:0] _4000;
    wire _4006;
    wire [2:0] _4007;
    wire [2:0] _3841;
    wire _3837;
    wire _3838;
    wire _3835;
    wire _3839;
    wire [2:0] _3842;
    wire _3832;
    wire _3833;
    wire _3831;
    wire _3834;
    wire [2:0] _3844;
    wire _3825;
    wire [2:0] _3830;
    wire _3824;
    wire [2:0] _3845;
    wire [2:0] _68;
    reg [2:0] _3828;
    wire _3990;
    wire _3989;
    wire _3991;
    wire [2:0] _3993;
    wire [2:0] _3863;
    wire _3859;
    wire _3860;
    wire _3857;
    wire _3861;
    wire [2:0] _3864;
    wire _3854;
    wire _3855;
    wire _3853;
    wire _3856;
    wire [2:0] _3866;
    wire _3847;
    wire [2:0] _3852;
    wire _3846;
    wire [2:0] _3867;
    wire [2:0] _69;
    reg [2:0] _3850;
    wire _3985;
    wire _3984;
    wire _3986;
    wire [2:0] _3988;
    wire _3994;
    wire [2:0] _3995;
    wire _4008;
    wire [2:0] _4009;
    wire [2:0] _3885;
    wire _3881;
    wire _3882;
    wire _3879;
    wire _3883;
    wire [2:0] _3886;
    wire _3876;
    wire _3877;
    wire _3875;
    wire _3878;
    wire [2:0] _3888;
    wire _3869;
    wire [2:0] _3874;
    wire _3868;
    wire [2:0] _3889;
    wire [2:0] _70;
    reg [2:0] _3872;
    wire _3976;
    wire _3975;
    wire _3977;
    wire [2:0] _3979;
    wire [2:0] _3907;
    wire _3903;
    wire _3904;
    wire _3901;
    wire _3905;
    wire [2:0] _3908;
    wire _3898;
    wire _3899;
    wire _3897;
    wire _3900;
    wire [2:0] _3910;
    wire _3891;
    wire [2:0] _3896;
    wire _3890;
    wire [2:0] _3911;
    wire [2:0] _71;
    reg [2:0] _3894;
    wire _3971;
    wire _3970;
    wire _3972;
    wire [2:0] _3974;
    wire _3980;
    wire [2:0] _3981;
    wire [2:0] _3929;
    wire _3925;
    wire _3926;
    wire _3923;
    wire _3927;
    wire [2:0] _3930;
    wire _3920;
    wire _3921;
    wire _3919;
    wire _3922;
    wire [2:0] _3932;
    wire _3913;
    wire [2:0] _3918;
    wire _3912;
    wire [2:0] _3933;
    wire [2:0] _72;
    reg [2:0] _3916;
    wire _3964;
    wire _3963;
    wire _3965;
    wire [2:0] _3967;
    wire [2:0] _3951;
    wire _3947;
    wire _3948;
    wire _3945;
    wire _3949;
    wire [2:0] _3952;
    wire _3942;
    wire _3943;
    wire _3941;
    wire _3944;
    wire [2:0] _3954;
    wire _3935;
    wire [2:0] _3940;
    wire _3934;
    wire [2:0] _3955;
    wire [2:0] _73;
    reg [2:0] _3938;
    wire _3959;
    wire _3958;
    wire _3960;
    wire [2:0] _3962;
    wire _3968;
    wire [2:0] _3969;
    wire _3982;
    wire [2:0] _3983;
    wire _4010;
    wire [2:0] _4011;
    wire [2:0] _4012;
    wire [2:0] _4061;
    wire [2:0] _3956;
    wire _4062;
    wire [28:0] _4065;
    wire [31:0] _4067;
    wire [47:0] _4068;
    reg [47:0] _4071;
    wire [47:0] _74;
    wire [5:0] _4082;
    wire [1:0] _4080;
    reg [1:0] _2935;
    wire [1:0] _4081;
    wire [1:0] _2968;
    wire [1:0] _2970;
    reg [1:0] _2973;
    wire [19:0] _4084;
    wire [31:0] _4086;
    wire [31:0] _4087;
    wire [30:0] _4088;
    wire [31:0] _4090;
    wire [31:0] _4095;
    wire [30:0] _4096;
    wire [31:0] _4098;
    wire [31:0] _4103;
    wire [30:0] _4104;
    wire [31:0] _4106;
    wire [31:0] _4111;
    wire [30:0] _4112;
    wire [31:0] _4114;
    wire [31:0] _4119;
    wire [30:0] _4120;
    wire [31:0] _4122;
    wire [31:0] _4127;
    wire [30:0] _4128;
    wire [31:0] _4130;
    wire [31:0] _4135;
    wire [30:0] _4136;
    wire [31:0] _4138;
    wire [31:0] _4143;
    wire [30:0] _4144;
    wire [31:0] _4146;
    wire [31:0] _4151;
    wire [30:0] _4152;
    wire [31:0] _4154;
    wire [31:0] _4159;
    wire [30:0] _4160;
    wire [31:0] _4162;
    wire [31:0] _4167;
    wire [30:0] _4168;
    wire [31:0] _4170;
    wire [31:0] _4175;
    wire [30:0] _4176;
    wire [31:0] _4178;
    wire [31:0] _4183;
    wire [30:0] _4184;
    wire [31:0] _4186;
    wire [31:0] _4191;
    wire [30:0] _4192;
    wire [31:0] _4194;
    wire [31:0] _4199;
    wire [30:0] _4200;
    wire [31:0] _4202;
    wire [31:0] _4207;
    wire [30:0] _4208;
    wire [31:0] _4210;
    wire [31:0] _4215;
    wire [30:0] _4216;
    wire [31:0] _4218;
    wire [31:0] _4223;
    wire [30:0] _4224;
    wire [31:0] _4226;
    wire [31:0] _4231;
    wire [30:0] _4232;
    wire [31:0] _4234;
    wire [31:0] _4239;
    wire [30:0] _4240;
    wire [31:0] _4242;
    wire [31:0] _4247;
    reg _2986;
    reg _2939;
    wire _4076;
    wire [31:0] _4248;
    reg _4074;
    wire _4075;
    wire [31:0] _4250;
    wire [31:0] _75;
    reg [31:0] _4079;
    wire [31:0] _76;
    wire [7:0] _8545;
    wire [2:0] _8544;
    reg [7:0] _8551;
    wire [7:0] _8542;
    wire [7:0] _8540;
    wire [7:0] _8538;
    wire [7:0] _8536;
    wire [7:0] _8534;
    wire [7:0] _8532;
    wire [7:0] _8530;
    wire [7:0] _8528;
    wire [2:0] _8526;
    reg [7:0] _8543;
    wire _8525;
    wire [7:0] _8552;
    wire [7:0] _77;
    wire [7:0] _8522;
    wire [7:0] _8520;
    wire [15:0] _78;
    wire [7:0] _8519;
    wire [7:0] _79;
    wire [3:0] _8517;
    wire [7:0] _8518;
    wire [7:0] _8515;
    wire [3:0] _8513;
    wire [7:0] _8514;
    wire [23:0] _4254;
    wire [23:0] _80;
    wire [7:0] _8511;
    wire [7:0] _8510;
    wire [7:0] _8509;
    wire [7:0] _8508;
    wire [7:0] _8507;
    wire [7:0] _4287;
    wire _4283;
    wire _4284;
    wire _4275;
    wire _4272;
    wire _4273;
    wire _4269;
    wire _4266;
    wire _4267;
    wire _4268;
    wire _4270;
    wire _4274;
    wire _4276;
    wire _4265;
    wire _4277;
    wire _4278;
    wire _4285;
    wire [7:0] _4288;
    wire [7:0] _4290;
    wire [7:0] _81;
    reg [7:0] _4281;
    wire [7:0] _4326;
    wire _4322;
    wire _4323;
    wire _4314;
    wire _4311;
    wire _4312;
    wire _4308;
    wire _4305;
    wire _4306;
    wire _4307;
    wire _4309;
    wire _4313;
    wire _4315;
    wire _4264;
    wire _4303;
    wire _4304;
    wire _4316;
    wire _4317;
    wire _4324;
    wire [7:0] _4327;
    wire [7:0] _4329;
    wire [7:0] _82;
    reg [7:0] _4320;
    wire [7:0] _4372;
    wire _4368;
    wire _4369;
    wire _4362;
    wire _4363;
    wire _4370;
    wire [7:0] _4373;
    wire [7:0] _4375;
    wire [7:0] _83;
    reg [7:0] _4366;
    wire [7:0] _4385;
    wire _4381;
    wire _4382;
    wire _4383;
    wire [7:0] _4386;
    wire [7:0] _4388;
    wire [7:0] _84;
    reg [7:0] _4379;
    wire [7:0] _4421;
    wire _4417;
    wire _4418;
    wire _4412;
    wire _4419;
    wire [7:0] _4422;
    wire _4402;
    wire _4401;
    wire _4403;
    wire _4404;
    wire _85;
    reg _4257;
    wire [7:0] _4424;
    wire [7:0] _86;
    reg [7:0] _4415;
    wire [39:0] _4425;
    wire [39:0] _87;
    wire [7:0] _8506;
    wire [3:0] _8505;
    reg [7:0] _8523;
    wire [7:0] _8502;
    wire [6:0] _88;
    wire [7:0] _8500;
    wire [7:0] _8499;
    wire [4:0] _8496;
    wire _8494;
    wire [7:0] _8497;
    wire [7:0] _8493;
    wire [7:0] _8492;
    wire [7:0] _8491;
    wire _4456;
    wire _4461;
    wire _4445;
    wire _4450;
    wire _4462;
    wire _4438;
    wire _4439;
    wire _4463;
    wire _4468;
    wire _4470;
    wire _89;
    reg _4466;
    wire _90;
    wire _4471;
    wire _4487;
    wire _4492;
    wire _4494;
    wire _91;
    reg _4490;
    wire _92;
    wire _93;
    wire _94;
    wire [7:0] _8489;
    wire [3:0] _4504;
    wire [3:0] _4503;
    wire _4505;
    wire [7:0] _4506;
    wire [7:0] _4507;
    wire [7:0] _95;
    reg [7:0] _2804;
    wire [3:0] _4509;
    wire [3:0] _4508;
    wire _4510;
    wire [7:0] _4511;
    wire [7:0] _4512;
    wire [7:0] _96;
    reg [7:0] _2807;
    wire [3:0] _4513;
    wire _4515;
    wire [7:0] _4516;
    wire [7:0] _4517;
    wire [7:0] _97;
    reg [7:0] _2810;
    wire [3:0] _8487;
    reg [7:0] _8503;
    wire [7:0] _8485;
    wire [2:0] _4553;
    wire [2:0] _4521;
    wire [2:0] _4523;
    wire [2:0] _4524;
    wire [2:0] _4554;
    wire [2:0] _4556;
    wire [2:0] _4558;
    wire [2:0] _98;
    reg [2:0] _4520;
    wire [7:0] _4601;
    wire [2:0] _4594;
    wire [2:0] _4564;
    wire [2:0] _4565;
    wire [2:0] _4595;
    wire [2:0] _4597;
    wire [2:0] _4599;
    wire [2:0] _99;
    reg [2:0] _4561;
    wire [7:0] _4600;
    wire [15:0] _4602;
    wire [15:0] _100;
    wire [7:0] _8484;
    wire [7:0] _8483;
    wire [7:0] _8482;
    wire [23:0] _4619;
    wire [3:0] _4616;
    wire [3:0] _4615;
    wire _4617;
    wire _4613;
    wire _4611;
    wire _4614;
    wire _4618;
    wire [23:0] _4620;
    wire [23:0] _4621;
    wire [23:0] _4622;
    wire [23:0] _101;
    reg [23:0] _4608;
    wire [7:0] _8481;
    wire [31:0] _4623;
    wire [31:0] _4624;
    wire [31:0] _102;
    reg [31:0] ts_reg;
    wire [31:0] _103;
    wire [7:0] _8480;
    wire [5:0] _104;
    wire [7:0] _8479;
    wire [2:0] _4703;
    wire [2:0] _4705;
    wire [2:0] _105;
    reg [2:0] _4702;
    wire [2:0] _106;
    wire _4698;
    wire [2:0] _4688;
    wire [2:0] _4684;
    wire [2:0] _4685;
    wire [2:0] _4689;
    wire [2:0] _4680;
    wire [2:0] _4679;
    wire [2:0] _4681;
    wire [2:0] _4682;
    wire [2:0] _4690;
    wire _4673;
    wire _4666;
    wire _4667;
    wire _4668;
    wire _4669;
    wire _4674;
    wire _4675;
    wire _4659;
    wire _4660;
    wire _4658;
    wire _4661;
    wire _4662;
    wire _4663;
    wire _4655;
    wire _4656;
    wire _4713;
    wire _4715;
    wire [1:0] _4717;
    wire _4710;
    wire _4712;
    wire [1:0] _4719;
    wire [1:0] _4720;
    wire [1:0] _107;
    reg [1:0] _4652;
    wire _4653;
    wire _4654;
    wire _4657;
    wire _4664;
    wire _108;
    reg f_tw_v;
    wire _4646;
    wire _4647;
    wire _109;
    reg _1715;
    wire _4643;
    wire _4642;
    wire _4644;
    wire _4640;
    wire _4637;
    wire _4632;
    wire _4633;
    wire _4634;
    wire _4635;
    wire _4638;
    wire [1:0] _1788;
    wire _1790;
    wire _4723;
    wire _1692;
    wire _1693;
    wire _4724;
    wire _110;
    reg _1759;
    wire _4639;
    wire _4641;
    wire _4645;
    wire _4648;
    wire _4629;
    wire _4628;
    wire _4630;
    wire _4649;
    wire _4665;
    wire _4676;
    wire [2:0] _4691;
    wire _4693;
    wire _4694;
    wire _4699;
    wire _4731;
    wire _4727;
    wire _4726;
    wire _4728;
    wire _4729;
    wire _111;
    reg _3544;
    wire _4733;
    wire _112;
    reg _4697;
    wire _113;
    wire _114;
    wire _4410;
    wire [7:0] _4735;
    wire [7:0] _4736;
    wire [7:0] _4738;
    wire [7:0] _115;
    reg [7:0] _1781;
    wire _4745;
    wire _4747;
    wire _468;
    wire _464;
    wire _469;
    wire [23:0] _457;
    wire [23:0] _4741;
    wire [23:0] _4740;
    wire [23:0] _4742;
    wire [23:0] _4743;
    wire [23:0] _116;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _458;
    wire _453;
    wire _459;
    wire _460;
    wire _470;
    wire _4748;
    wire _4750;
    wire _117;
    reg tr_full;
    wire [3:0] _4760;
    wire [3:0] _4759;
    wire _4761;
    wire _4756;
    wire _4757;
    wire _4754;
    wire _4752;
    wire _4753;
    wire _4755;
    wire _4758;
    wire _4762;
    wire [7:0] _4763;
    wire [7:0] _118;
    reg [7:0] _447;
    wire [7:0] _448;
    wire _450;
    wire _451;
    wire _4765;
    wire _4767;
    wire _119;
    reg f_tr_first;
    wire _433;
    wire _428;
    wire _429;
    wire _434;
    wire _452;
    wire _4409;
    wire _4411;
    wire [7:0] _120;
    reg [7:0] _1652;
    wire [7:0] _1649;
    wire _4406;
    wire _4407;
    wire _4768;
    wire _4769;
    wire _121;
    reg _1644;
    wire _4770;
    wire _122;
    reg f_tr_on;
    wire _1640;
    wire _1639;
    wire _1641;
    wire _4405;
    wire _4408;
    wire _4771;
    wire _4773;
    wire _4775;
    wire _123;
    reg _2979;
    wire _124;
    wire _4376;
    wire _4780;
    wire _4782;
    wire _125;
    reg _4778;
    wire _126;
    wire _4783;
    wire f_pkt_drop1;
    wire _127;
    wire _4785;
    wire f_pkt_drop0;
    wire _128;
    wire _4792;
    wire _4790;
    wire _4360;
    wire _4353;
    wire _4361;
    wire _4301;
    wire _4297;
    wire _4302;
    wire _4787;
    wire _129;
    wire _4788;
    wire _4789;
    wire _4791;
    wire _4793;
    wire _4795;
    wire _4797;
    wire _130;
    reg _2976;
    wire _131;
    wire [7:0] _8477;
    wire [3:0] _4798;
    wire _4799;
    wire [7:0] _4800;
    wire [7:0] _4801;
    wire [7:0] _132;
    reg [7:0] _2797;
    wire [7:0] _8476;
    wire [7:0] _8474;
    wire _133;
    wire _134;
    wire _135;
    wire _8471;
    wire _136;
    wire _8470;
    wire _2940;
    wire _2941;
    wire _137;
    wire _4810;
    wire _4811;
    wire _4813;
    wire _4804;
    wire _4803;
    wire _4805;
    wire _4806;
    wire _138;
    reg _4809;
    wire _4815;
    wire _4817;
    wire _139;
    reg _3014;
    wire [2:0] _4834;
    wire [2:0] _4832;
    wire [2:0] _4835;
    wire _3275;
    wire [2:0] _4823;
    wire _4825;
    wire _4821;
    wire _4822;
    wire _4826;
    wire _4829;
    wire _140;
    reg _3274;
    wire _3276;
    wire _3263;
    wire _3264;
    wire _3265;
    wire _4830;
    wire [2:0] _4836;
    reg [2:0] _4839;
    wire [2:0] _141;
    wire _3008;
    wire _3009;
    wire [4:0] _4843;
    wire [3:0] _4841;
    wire [3:0] _4840;
    wire _4842;
    wire [4:0] _4844;
    wire [4:0] _4845;
    wire [4:0] _142;
    reg [4:0] _3001;
    wire [5:0] _3002;
    wire _3003;
    wire _3004;
    wire _2998;
    wire _3005;
    wire [5:0] _2988;
    wire [4:0] _4850;
    wire _4849;
    wire [5:0] _4851;
    wire [3:0] _4847;
    wire [3:0] _4846;
    wire _4848;
    wire [5:0] _4852;
    wire [5:0] _4853;
    wire [5:0] _143;
    reg [5:0] _2989;
    wire [4:0] _2990;
    wire _2992;
    wire [4:0] _2994;
    wire [5:0] _2995;
    wire _2996;
    wire _2997;
    wire _3006;
    wire _3010;
    wire _3011;
    wire _3015;
    wire _144;
    wire _4858;
    wire _4860;
    wire _4856;
    wire _4862;
    wire _4863;
    wire _4864;
    wire _4854;
    wire _4865;
    wire _4867;
    wire _145;
    reg _2945;
    wire _146;
    wire [1:0] _8400;
    wire [1:0] _8396;
    wire _8387;
    wire [1:0] _8389;
    wire _8386;
    wire [1:0] _8391;
    wire _8385;
    wire [1:0] _8393;
    wire [1:0] _8394;
    wire [7:0] _1629;
    wire _1631;
    wire _1622;
    wire [15:0] _1617;
    wire _1618;
    wire _1619;
    wire _1616;
    wire _1620;
    wire _1623;
    wire [3:0] _1613;
    wire _1615;
    wire _1624;
    wire _1611;
    wire _1607;
    wire _1608;
    wire _1605;
    wire _1609;
    wire _1612;
    wire _1603;
    wire [15:0] _1598;
    wire _1599;
    wire _1596;
    wire _1600;
    wire _1594;
    wire _1601;
    wire _1604;
    wire [1:0] _1593;
    reg _1625;
    wire _1592;
    wire _1626;
    wire _1585;
    wire _1584;
    wire _1586;
    wire _1587;
    wire _1588;
    wire [3:0] _1582;
    reg _1589;
    wire _1590;
    wire [15:0] _1577;
    wire _1579;
    wire [16:0] _1572;
    wire [15:0] _1567;
    wire [15:0] _1566;
    wire _1564;
    wire _1565;
    wire [15:0] _1568;
    wire [16:0] _1569;
    wire [16:0] _1570;
    reg [16:0] _1573;
    wire _1574;
    wire _1575;
    wire [15:0] _1559;
    wire _1561;
    wire [13:0] _1551;
    wire [16:0] _1552;
    wire [15:0] _1548;
    wire [15:0] _1547;
    wire _1545;
    wire _1546;
    wire [15:0] _1549;
    wire [16:0] _1550;
    wire [16:0] _1553;
    reg [16:0] _1556;
    wire [16:0] _1543;
    wire _1557;
    wire _1558;
    wire _1562;
    wire _1576;
    wire [1:0] _1485;
    reg [15:0] _1540;
    wire _1542;
    wire _1580;
    wire [7:0] _1534;
    wire _1536;
    wire _1537;
    wire _1533;
    wire _1538;
    wire [7:0] _1527;
    wire [7:0] _1525;
    wire [7:0] _1526;
    wire [7:0] _1528;
    wire _1530;
    wire _1531;
    wire _1539;
    wire _1581;
    wire _1591;
    wire _1627;
    wire _1628;
    wire _1632;
    wire f_fire3;
    wire [7:0] _1078;
    wire _1080;
    wire _1066;
    wire _1062;
    wire _1063;
    wire _1060;
    wire _1064;
    wire _1067;
    wire [3:0] _1057;
    wire _1059;
    wire _1068;
    wire _1052;
    wire _1048;
    wire _1049;
    wire _1046;
    wire _1050;
    wire _1053;
    wire _1044;
    wire [15:0] _1039;
    wire _1040;
    wire _1034;
    wire _1041;
    wire _1032;
    wire _1042;
    wire _1045;
    wire [1:0] _1031;
    reg _1069;
    wire _1030;
    wire _1070;
    wire _887;
    wire _886;
    wire _888;
    wire _892;
    wire _893;
    wire [3:0] _884;
    reg _1022;
    wire _1023;
    wire [15:0] _879;
    wire _881;
    wire [15:0] _869;
    wire [15:0] _868;
    wire _866;
    wire _867;
    wire [15:0] _870;
    wire [16:0] _871;
    wire [16:0] _872;
    reg [16:0] _875;
    wire _876;
    wire _877;
    wire [15:0] _861;
    wire _863;
    wire [16:0] _854;
    wire [15:0] _543;
    wire [15:0] _542;
    wire _540;
    wire _541;
    wire [15:0] _544;
    wire [16:0] _545;
    wire [16:0] _855;
    reg [16:0] _858;
    wire [16:0] _533;
    wire _859;
    wire _860;
    wire _864;
    wire _878;
    wire [1:0] _519;
    reg [15:0] _529;
    wire _531;
    wire _882;
    wire [7:0] _513;
    wire _515;
    wire _516;
    wire _503;
    wire _517;
    wire [7:0] _496;
    wire [7:0] _494;
    wire [7:0] _495;
    wire [7:0] _497;
    wire _499;
    wire [127:0] _480;
    wire [2:0] _8107;
    wire [5:0] _4884;
    wire [5:0] _4871;
    wire [5:0] _147;
    reg [5:0] _4870;
    wire _4874;
    wire [5:0] _4875;
    wire [5:0] _4876;
    wire [5:0] _4885;
    wire _4872;
    wire [5:0] _4886;
    wire [5:0] _4887;
    wire [5:0] _148;
    reg [5:0] _1648;
    wire [5:0] _4880;
    wire [5:0] _4879;
    wire [5:0] _4878;
    wire [5:0] _4877;
    reg [5:0] _4881;
    wire _4882;
    wire _4883;
    wire [2:0] _8103;
    wire _8098;
    wire [2:0] _8100;
    wire [7:0] _2963;
    wire _2965;
    wire _2966;
    wire _2961;
    wire _2962;
    wire f_unexp_now;
    wire _4891;
    wire _4892;
    wire _4894;
    wire _4895;
    wire _4890;
    wire _4888;
    wire _4896;
    wire _149;
    reg _2958;
    wire _2959;
    wire [15:0] _8092;
    wire _8088;
    wire [14:0] _8087;
    wire [15:0] _8089;
    wire [15:0] _8084;
    wire [15:0] _8085;
    wire _8081;
    wire _8082;
    wire _8083;
    wire [15:0] _8086;
    wire _8078;
    wire _8079;
    wire [15:0] _8090;
    wire [2:0] _7943;
    wire [2:0] _7941;
    wire [2:0] _7940;
    wire [2:0] _7939;
    wire [2:0] _7938;
    wire [7:0] _1424;
    wire _1426;
    wire _1417;
    wire _1413;
    wire _1414;
    wire _1411;
    wire _1415;
    wire _1418;
    wire [3:0] _1408;
    wire _1410;
    wire _1419;
    wire _1406;
    wire _1402;
    wire _1403;
    wire _1400;
    wire _1404;
    wire _1407;
    wire _1398;
    wire [15:0] _1393;
    wire _1394;
    wire _1388;
    wire _1395;
    wire _1386;
    wire _1396;
    wire _1399;
    wire [1:0] _1385;
    reg _1420;
    wire _1384;
    wire _1421;
    wire _1377;
    wire _1376;
    wire _1378;
    wire _1379;
    wire _1380;
    wire [3:0] _1374;
    reg _1381;
    wire _1382;
    wire [15:0] _1369;
    wire _1371;
    wire [15:0] _1359;
    wire [15:0] _1358;
    wire _1356;
    wire _1357;
    wire [15:0] _1360;
    wire [16:0] _1361;
    wire [16:0] _1362;
    reg [16:0] _1365;
    wire _1366;
    wire _1367;
    wire [15:0] _1351;
    wire _1353;
    wire [16:0] _1344;
    wire [15:0] _1296;
    wire [15:0] _1295;
    wire _1293;
    wire _1294;
    wire [15:0] _1297;
    wire [16:0] _1298;
    wire [16:0] _1345;
    reg [16:0] _1348;
    wire [16:0] _1291;
    wire _1349;
    wire _1350;
    wire _1354;
    wire _1368;
    wire [1:0] _1287;
    reg [15:0] _1288;
    wire _1290;
    wire _1372;
    wire [7:0] _1281;
    wire _1283;
    wire _1284;
    wire _1280;
    wire _1285;
    wire [7:0] _1274;
    wire [7:0] _1272;
    wire [7:0] _1273;
    wire [7:0] _1275;
    wire _1277;
    wire _1278;
    wire _1286;
    wire _1373;
    wire _1383;
    wire _1422;
    wire _1423;
    wire _1427;
    wire f_fire2;
    wire [1:0] _1431;
    wire [1:0] f_policy;
    wire _1112;
    wire f_valid3;
    wire [7:0] _1102;
    wire f_valid2;
    wire [7:0] _1096;
    wire [7:0] _1090;
    wire [7:0] _1084;
    wire [7:0] _1085;
    wire [7:0] _1091;
    wire [7:0] _1097;
    wire [7:0] f_relevant;
    wire [7:0] _1104;
    wire _1106;
    wire _1107;
    wire f_amb_now;
    wire _1109;
    wire _1113;
    wire [7:0] _1076;
    wire [7:0] _4901;
    wire [7:0] _4902;
    wire _4898;
    wire [7:0] _4900;
    wire _4897;
    wire [7:0] _4903;
    wire [7:0] _4905;
    wire [7:0] _150;
    reg [7:0] _1075;
    wire [7:0] f_multi_eff;
    wire [7:0] _1267;
    wire _1269;
    wire _1260;
    wire _1256;
    wire _1257;
    wire _1254;
    wire _1258;
    wire _1261;
    wire [15:0] _1054;
    wire _4910;
    wire _4909;
    wire _4911;
    wire _4908;
    wire _4912;
    wire _4907;
    wire _4913;
    wire [14:0] _4906;
    wire [15:0] _4914;
    wire [15:0] _151;
    reg [15:0] _1056;
    wire [3:0] _1251;
    wire _1253;
    wire _1262;
    wire _1249;
    wire _1245;
    wire _1246;
    wire _1243;
    wire _1247;
    wire _1250;
    wire _1241;
    wire [15:0] _1236;
    wire _1237;
    wire _1231;
    wire _1238;
    wire _1229;
    wire _1239;
    wire _1242;
    wire [1:0] _1228;
    reg _1263;
    wire [1:0] _4915;
    wire [1:0] _4916;
    wire [1:0] _152;
    reg [1:0] _1027;
    wire _1029;
    wire _1227;
    wire _1264;
    wire [5:0] _4921;
    wire [5:0] _4920;
    wire _4922;
    wire _4918;
    wire _4919;
    wire _4923;
    wire [7:0] _4924;
    wire [7:0] _153;
    reg [7:0] _1016;
    wire [7:0] _1017;
    wire [7:0] _1018;
    wire _1020;
    wire _4928;
    wire _4926;
    wire _4929;
    wire _4931;
    wire _4933;
    wire _154;
    reg _1013;
    wire f_flag15;
    wire [7:0] _5437;
    wire _5438;
    wire [7:0] _5403;
    wire [7:0] _5404;
    wire [15:0] _5405;
    wire [15:0] _5399;
    wire [14:0] _5397;
    wire [15:0] _5398;
    wire [15:0] _5400;
    wire [14:0] _5394;
    wire [15:0] _5395;
    wire [14:0] _5387;
    wire [15:0] _5388;
    wire [15:0] _5390;
    wire [14:0] _5384;
    wire [15:0] _5385;
    wire [14:0] _5377;
    wire [15:0] _5378;
    wire [15:0] _5380;
    wire [14:0] _5374;
    wire [15:0] _5375;
    wire [14:0] _5367;
    wire [15:0] _5368;
    wire [15:0] _5370;
    wire [14:0] _5364;
    wire [15:0] _5365;
    wire [14:0] _5357;
    wire [15:0] _5358;
    wire [15:0] _5360;
    wire [14:0] _5354;
    wire [15:0] _5355;
    wire [14:0] _5347;
    wire [15:0] _5348;
    wire [15:0] _5350;
    wire [14:0] _5344;
    wire [15:0] _5345;
    wire [14:0] _5337;
    wire [15:0] _5338;
    wire [15:0] _5340;
    wire [14:0] _5334;
    wire [15:0] _5335;
    wire [14:0] _5327;
    wire [15:0] _5328;
    wire [15:0] _5330;
    wire [14:0] _5324;
    wire [15:0] _5325;
    wire [15:0] _5320;
    wire [15:0] _5321;
    wire _5322;
    wire [15:0] _5331;
    wire _5332;
    wire [15:0] _5341;
    wire _5342;
    wire [15:0] _5351;
    wire _5352;
    wire [15:0] _5361;
    wire _5362;
    wire [15:0] _5371;
    wire _5372;
    wire [15:0] _5381;
    wire _5382;
    wire [15:0] _5391;
    wire _5392;
    wire [15:0] _5401;
    wire [7:0] _5315;
    wire [6:0] _5312;
    wire [7:0] _5314;
    wire [7:0] _5316;
    wire [6:0] _5309;
    wire [7:0] _5311;
    wire [6:0] _5302;
    wire [7:0] _5304;
    wire [7:0] _5306;
    wire [6:0] _5299;
    wire [7:0] _5301;
    wire [6:0] _5292;
    wire [7:0] _5294;
    wire [7:0] _5296;
    wire [6:0] _5289;
    wire [7:0] _5291;
    wire [6:0] _5282;
    wire [7:0] _5284;
    wire [7:0] _5286;
    wire [6:0] _5279;
    wire [7:0] _5281;
    wire [6:0] _5272;
    wire [7:0] _5274;
    wire [7:0] _5276;
    wire [6:0] _5269;
    wire [7:0] _5271;
    wire [6:0] _5262;
    wire [7:0] _5264;
    wire [7:0] _5266;
    wire [6:0] _5259;
    wire [7:0] _5261;
    wire [6:0] _5252;
    wire [7:0] _5254;
    wire [7:0] _5256;
    wire [6:0] _5249;
    wire [7:0] _5251;
    wire [6:0] _5242;
    wire [7:0] _5244;
    wire [7:0] _5246;
    wire [6:0] _5239;
    wire [7:0] _5241;
    reg [7:0] _5235;
    wire _4955;
    wire [7:0] _5236;
    wire [7:0] _4954;
    wire [7:0] _5237;
    wire _5238;
    wire [7:0] _5247;
    wire _5248;
    wire [7:0] _5257;
    wire _5258;
    wire [7:0] _5267;
    wire _5268;
    wire [7:0] _5277;
    wire _5278;
    wire [7:0] _5287;
    wire _5288;
    wire [7:0] _5297;
    wire _5298;
    wire [7:0] _5307;
    wire _5308;
    wire [7:0] _5317;
    wire [15:0] _5318;
    wire _4948;
    wire [15:0] _4951;
    wire _5409;
    wire [15:0] _5411;
    wire [15:0] _5407;
    wire [15:0] _5412;
    wire [15:0] _155;
    reg [15:0] _4253;
    wire _5428;
    wire _5424;
    wire _5422;
    wire _5423;
    wire _5425;
    wire _5420;
    wire _5426;
    wire _5430;
    wire _5432;
    wire _156;
    reg _4946;
    wire [15:0] _4952;
    reg [15:0] _5406;
    wire _5436;
    wire _5434;
    wire _5439;
    wire _4939;
    reg _4942;
    wire _4938;
    wire _4943;
    wire _5440;
    wire [1:0] _4934;
    wire _4936;
    wire _4937;
    wire _5442;
    wire _157;
    reg _1009;
    wire _5471;
    wire _5472;
    wire _5473;
    wire _5474;
    wire _5476;
    wire _5478;
    wire _158;
    reg _1006;
    wire [2:0] _5482;
    wire [3:0] _5480;
    wire [3:0] _5479;
    wire _5481;
    wire [2:0] _5483;
    wire [2:0] _5484;
    wire [2:0] _159;
    reg [2:0] _999;
    wire [1:0] _1000;
    wire _1002;
    wire _1003;
    wire _1010;
    wire [7:0] _5485;
    wire [7:0] _5487;
    wire [7:0] _160;
    reg [7:0] f_prev_rx;
    wire [7:0] _991;
    wire [7:0] _992;
    wire [7:0] _993;
    wire _995;
    wire [31:0] _5533;
    wire _5534;
    wire [15:0] _5528;
    wire [15:0] _5529;
    wire [15:0] _5530;
    wire _5532;
    wire _5535;
    wire _5503;
    wire _5504;
    wire _5506;
    wire _5507;
    wire _5508;
    wire _5509;
    wire _5511;
    wire _161;
    reg g_crc_bad;
    wire _5505;
    wire _5522;
    wire [5:0] _5520;
    wire _5521;
    wire _5523;
    wire _5524;
    wire _5525;
    wire _5526;
    wire _5527;
    wire _5515;
    wire _5513;
    wire _5512;
    wire _5514;
    wire _5516;
    wire _162;
    reg g_resid_chk;
    wire _5536;
    wire _5538;
    wire _5540;
    wire _163;
    reg _987;
    wire f_flag13;
    wire _5544;
    wire _5542;
    wire _5545;
    wire _5547;
    wire _5549;
    wire _164;
    reg _979;
    wire _5578;
    wire _5579;
    wire _5580;
    wire _5581;
    wire _5583;
    wire _5585;
    wire _165;
    reg _976;
    wire _5632;
    wire [15:0] _5626;
    wire [15:0] _5627;
    wire [15:0] _5628;
    wire _5630;
    wire _5633;
    wire _5601;
    wire _5602;
    wire _5604;
    wire _5605;
    wire _5606;
    wire _5607;
    wire _5609;
    wire _166;
    reg g_crc_bad_0;
    wire _5603;
    wire _5620;
    wire _5619;
    wire _5621;
    wire _5622;
    wire _5623;
    wire _5624;
    wire _5625;
    wire _5613;
    wire _5611;
    wire _5610;
    wire _5612;
    wire _5614;
    wire _167;
    reg g_resid_chk_0;
    wire _5634;
    wire _5636;
    wire _5638;
    wire _168;
    reg _973;
    wire [5:0] _5643;
    wire [5:0] _5642;
    wire _5644;
    wire _5640;
    wire _5641;
    wire _5645;
    wire [7:0] _5646;
    wire [7:0] _169;
    reg [7:0] _961;
    wire [7:0] _958;
    wire [7:0] _962;
    wire [3:0] _5647;
    wire _5648;
    wire [7:0] _5649;
    wire [7:0] _5650;
    wire [7:0] _170;
    reg [7:0] _953;
    wire [6:0] _954;
    wire [7:0] _955;
    wire _950;
    wire [7:0] _956;
    wire [7:0] _957;
    wire [7:0] _963;
    wire f_match_a;
    wire _946;
    wire _944;
    wire _942;
    wire _940;
    wire _938;
    wire _936;
    wire _934;
    wire _5665;
    wire _5663;
    wire _5666;
    wire _5667;
    wire [7:0] _5743;
    wire [7:0] _5745;
    wire [7:0] _171;
    reg [7:0] _932;
    wire _933;
    wire _935;
    wire _937;
    wire _939;
    wire _941;
    wire _943;
    wire _945;
    wire _947;
    wire _5657;
    wire _5656;
    wire _5658;
    wire _5653;
    wire _5652;
    wire _5654;
    wire _5659;
    wire _5660;
    wire _5661;
    wire _5747;
    wire _172;
    reg _929;
    wire _948;
    wire _925;
    wire _923;
    wire _921;
    wire _919;
    wire _917;
    wire _915;
    wire _913;
    wire _912;
    wire _914;
    wire _916;
    wire _918;
    wire _920;
    wire _922;
    wire _924;
    wire _926;
    wire _911;
    wire f_flag6;
    wire [5:0] _5786;
    wire [5:0] _5784;
    wire [5:0] _5787;
    wire [5:0] _5780;
    wire [5:0] _5781;
    wire _5776;
    wire _5769;
    wire _5770;
    wire _5758;
    wire _5757;
    wire _5759;
    wire _5752;
    wire _5753;
    wire _5760;
    wire _5749;
    wire _5748;
    wire _5750;
    wire _5751;
    wire _5762;
    wire _173;
    reg _5756;
    wire _5771;
    wire _5768;
    wire _5772;
    wire _5765;
    wire _5766;
    wire _5415;
    wire _5413;
    wire _5414;
    wire _5416;
    reg _5419;
    wire _5763;
    wire _5764;
    wire _5767;
    wire _5773;
    wire _174;
    wire _5777;
    wire _5775;
    wire _5778;
    wire [5:0] _5789;
    reg [5:0] _5792;
    wire [5:0] f_rx_rc;
    wire _3063;
    wire _3064;
    wire _5794;
    wire _4818;
    wire _4819;
    wire _5795;
    wire _5798;
    wire _176;
    reg _3061;
    wire _3065;
    wire _3045;
    wire _3043;
    wire _5805;
    wire _5801;
    wire _5799;
    wire _5800;
    wire _5802;
    wire _5806;
    wire f_rx_push;
    wire _3044;
    wire _3046;
    wire _5782;
    wire [5:0] _5788;
    wire [5:0] _5807;
    reg [5:0] _5810;
    wire [5:0] f_rx_used;
    wire _910;
    wire _906;
    wire [6:0] _5830;
    wire [7:0] _5831;
    wire [3:0] _5826;
    wire [7:0] _5827;
    wire [5:0] _5823;
    wire [7:0] _5824;
    wire [6:0] _5820;
    wire [7:0] _5821;
    wire [1:0] _3393;
    wire _3386;
    wire [1:0] _3394;
    reg [7:0] _5829;
    wire [7:0] _5832;
    wire _5818;
    wire _5817;
    wire _5816;
    wire _5815;
    wire _5814;
    wire _5813;
    wire _5812;
    wire _5811;
    wire [7:0] _5819;
    wire [7:0] _5232;
    reg [7:0] _5833;
    wire [7:0] _5834;
    wire [7:0] _179;
    reg [7:0] f_tx_sr;
    wire _902;
    wire [7:0] _5835;
    wire _5839;
    wire [7:0] _5840;
    wire [7:0] _5841;
    wire [7:0] _180;
    reg [7:0] _5837;
    wire [7:0] _5860;
    wire _5846;
    wire [7:0] _5847;
    wire [7:0] _5848;
    wire [7:0] _181;
    reg [7:0] _5844;
    wire _5858;
    wire [7:0] _5861;
    wire [7:0] _5857;
    wire [1:0] _5854;
    wire [1:0] _5852;
    wire [1:0] _5851;
    wire [1:0] _5850;
    wire [1:0] _5849;
    reg [1:0] _5853;
    wire [1:0] _5855;
    reg [7:0] _5862;
    wire [7:0] _5863;
    wire [7:0] _182;
    reg [7:0] _896;
    wire _898;
    wire f_tx_head_mark;
    wire [5:0] _7922;
    wire [5:0] _7920;
    wire [5:0] _7923;
    wire _4263;
    wire _5034;
    wire _5031;
    wire _5869;
    wire _183;
    reg _4672;
    wire _5032;
    wire _4258;
    wire _4259;
    wire _2354;
    wire [2:0] _2348;
    wire _2343;
    wire g_tx_bit;
    wire _2344;
    wire _2345;
    wire _2346;
    wire [2:0] _2349;
    wire _2351;
    wire _2352;
    wire _2314;
    wire _2313;
    wire _2315;
    wire _2353;
    wire _2355;
    reg _2358;
    wire _2305;
    wire _2306;
    wire _2300;
    wire [5:0] _2287;
    wire _2292;
    wire _2293;
    wire [9:0] _2283;
    wire _2285;
    wire _2286;
    wire _2294;
    wire _2260;
    wire _7909;
    wire _7910;
    wire _7911;
    wire [1:0] _7914;
    wire _7902;
    wire _7903;
    wire _7904;
    wire _7905;
    wire [1:0] _7907;
    wire [2:0] _7888;
    wire [2:0] _7885;
    wire _7881;
    wire _7879;
    wire _7880;
    wire _7882;
    wire [2:0] _7886;
    wire _7877;
    wire [2:0] _7889;
    wire _7890;
    wire [2:0] _7871;
    wire _7867;
    wire _7865;
    wire _7866;
    wire _7868;
    wire [2:0] _7872;
    wire _7863;
    wire [2:0] _7874;
    wire _7875;
    wire _7891;
    wire _7892;
    wire _7893;
    wire _7859;
    wire _7857;
    wire _7860;
    wire [15:0] _7852;
    wire _7853;
    wire _7850;
    wire _7854;
    wire _7848;
    wire _7846;
    wire _7847;
    wire _7849;
    wire _7855;
    wire _7861;
    wire _7894;
    wire [1:0] _7896;
    wire [1:0] _7898;
    wire [1:0] _7842;
    wire _7836;
    wire [1:0] _7838;
    wire [1:0] _7840;
    wire [1:0] _7843;
    wire _5901;
    wire _5902;
    wire _184;
    reg _5872;
    wire _5914;
    wire _5912;
    wire _5913;
    reg _5915;
    wire _5916;
    wire _5917;
    wire _5909;
    wire _5906;
    wire _5903;
    wire _5904;
    wire _5907;
    wire _5908;
    wire _5910;
    wire _5918;
    wire _5920;
    wire _5922;
    wire _5924;
    wire _5926;
    wire _185;
    reg f_lane0_out;
    wire _3471;
    wire _3472;
    wire _3467;
    wire _3468;
    wire _3464;
    wire _3462;
    wire _7810;
    wire _7811;
    wire _7812;
    wire [1:0] _7815;
    wire _7803;
    wire _7804;
    wire _7805;
    wire _7806;
    wire [1:0] _7808;
    wire [2:0] _7789;
    wire [2:0] _7786;
    wire _7782;
    wire _7780;
    wire _7781;
    wire _7783;
    wire [2:0] _7787;
    wire _7778;
    wire [2:0] _7790;
    wire _7791;
    wire [2:0] _7772;
    wire _7768;
    wire _7766;
    wire _7767;
    wire _7769;
    wire [2:0] _7773;
    wire _7764;
    wire [2:0] _7775;
    wire _7776;
    wire _7792;
    wire _7793;
    wire _7794;
    wire _7760;
    wire _7758;
    wire _7761;
    wire [15:0] _7753;
    wire _7754;
    wire _7751;
    wire _7755;
    wire _7749;
    wire _7747;
    wire _7748;
    wire _7750;
    wire _7756;
    wire _7762;
    wire _7795;
    wire [1:0] _7797;
    wire [1:0] _7799;
    wire [1:0] _7743;
    wire _7737;
    wire [1:0] _7739;
    wire [1:0] _7741;
    wire [1:0] _7744;
    wire [1:0] _7746;
    wire _2551;
    wire _2548;
    wire [13:0] _2539;
    wire [15:0] _2540;
    wire [14:0] _2536;
    wire [15:0] _2537;
    wire [15:0] _2541;
    wire [14:0] _2533;
    wire [15:0] _2534;
    wire _2531;
    wire [15:0] _2542;
    reg [15:0] _2545;
    wire _2546;
    wire _2530;
    wire _2547;
    wire _2549;
    wire _2552;
    wire _7693;
    wire _7691;
    wire _7689;
    wire _7690;
    wire _7692;
    wire _7694;
    wire _7687;
    wire _7688;
    wire _7695;
    wire _7696;
    wire _4590;
    wire _4591;
    wire [2:0] _2599;
    wire [2:0] _7666;
    wire [2:0] _7667;
    wire [2:0] _7662;
    wire _7658;
    wire _7656;
    wire _7657;
    wire _7659;
    wire [2:0] _7663;
    wire _7654;
    wire [2:0] _7668;
    wire [2:0] _7669;
    wire [2:0] _7648;
    wire [2:0] _7649;
    wire [2:0] _7644;
    wire _7640;
    wire _7638;
    wire _7639;
    wire _7641;
    wire [2:0] _7645;
    wire _7636;
    wire [2:0] _7650;
    wire [2:0] _7651;
    wire _2668;
    wire _7621;
    wire _1951;
    wire _1845;
    wire _7227;
    wire _4473;
    wire _2237;
    wire _2236;
    wire _2235;
    wire _2234;
    wire _2233;
    wire _2232;
    wire _2231;
    wire _3451;
    wire _3444;
    wire _6161;
    wire _5958;
    wire _5959;
    wire _186;
    reg _5929;
    wire _6148;
    wire _6146;
    wire _6147;
    wire _5962;
    wire _5960;
    wire _5961;
    wire _5963;
    wire _5965;
    wire _187;
    reg g_last;
    wire _4588;
    wire _4585;
    wire _4589;
    wire _5954;
    wire _5953;
    wire _5952;
    wire _5951;
    wire _5950;
    wire _5949;
    wire _5948;
    wire _5944;
    wire _5943;
    wire _5942;
    wire _5941;
    wire _5940;
    wire _5939;
    wire _5938;
    wire _5937;
    wire [7:0] _5945;
    wire [7:0] _5946;
    wire _5947;
    reg _5955;
    wire _5501;
    wire _5976;
    wire _5977;
    wire [4:0] _5972;
    wire _5974;
    wire _5969;
    wire _5971;
    wire _5975;
    wire _5978;
    wire [7:0] _5979;
    wire [7:0] _5980;
    wire [7:0] _188;
    reg [7:0] _5968;
    wire _5991;
    wire _5992;
    wire [4:0] _5987;
    wire _5989;
    wire _5984;
    wire _5986;
    wire _5990;
    wire _5993;
    wire [7:0] _5994;
    wire [7:0] _5995;
    wire [7:0] _189;
    reg [7:0] _5983;
    wire _6006;
    wire _6007;
    wire [4:0] _6002;
    wire _6004;
    wire _5999;
    wire _6001;
    wire _6005;
    wire _6008;
    wire [7:0] _6009;
    wire [7:0] _6010;
    wire [7:0] _190;
    reg [7:0] _5998;
    wire _6021;
    wire _6022;
    wire [4:0] _6017;
    wire _6019;
    wire _6014;
    wire _6016;
    wire _6020;
    wire _6023;
    wire [7:0] _6024;
    wire [7:0] _6025;
    wire [7:0] _191;
    reg [7:0] _6013;
    wire [31:0] _6133;
    wire [30:0] _6126;
    wire [31:0] _6128;
    wire _6119;
    wire _6120;
    wire [31:0] _6122;
    wire [30:0] _6116;
    wire [31:0] _6118;
    wire [31:0] _6123;
    wire [5:0] _6108;
    wire _6113;
    wire _6114;
    wire [9:0] _6103;
    wire _6105;
    wire _6106;
    wire _6102;
    wire _6107;
    wire _6115;
    wire [31:0] _6124;
    wire [31:0] _6125;
    wire [31:0] _6129;
    wire [31:0] _6130;
    wire [31:0] _6131;
    wire _6036;
    wire _6037;
    wire [4:0] _6032;
    wire _6034;
    wire _6029;
    wire _6031;
    wire _6035;
    wire _6038;
    wire [7:0] _6039;
    wire [7:0] _6040;
    wire [7:0] _192;
    reg [7:0] _6028;
    wire _6051;
    wire _6052;
    wire [4:0] _6047;
    wire _6049;
    wire _6044;
    wire _6046;
    wire _6050;
    wire _6053;
    wire [7:0] _6054;
    wire [7:0] _6055;
    wire [7:0] _193;
    reg [7:0] _6043;
    wire _6066;
    wire _6067;
    wire [4:0] _6062;
    wire _6064;
    wire _6059;
    wire _6061;
    wire _6065;
    wire _6068;
    wire [7:0] _6069;
    wire [7:0] _6070;
    wire [7:0] _194;
    reg [7:0] _6058;
    wire _6081;
    wire _6082;
    wire [4:0] _6077;
    wire _6079;
    wire _6074;
    wire _6076;
    wire _6080;
    wire _6083;
    wire [7:0] _6084;
    wire [7:0] _6085;
    wire [7:0] _195;
    reg [7:0] _6073;
    wire [31:0] _6095;
    wire _6092;
    wire _6093;
    wire [31:0] _6096;
    wire [30:0] _6089;
    wire [31:0] _6091;
    wire [31:0] _6097;
    wire [30:0] _6086;
    wire [31:0] _6088;
    wire [31:0] _6098;
    wire [31:0] _6099;
    wire [31:0] _6100;
    wire [31:0] _6101;
    wire [31:0] _6132;
    wire [31:0] _6134;
    wire [31:0] _6136;
    wire [31:0] _196;
    reg [31:0] g_crc;
    wire _5500;
    wire _5502;
    wire _5956;
    wire _5957;
    reg _6149;
    wire _6150;
    wire _6151;
    wire _2584;
    wire _2583;
    wire _2582;
    wire _2581;
    wire _2580;
    wire _2579;
    wire _2578;
    wire _2577;
    wire [2:0] _2576;
    reg f_samp1;
    wire _2573;
    wire _2574;
    reg _2570;
    wire _2571;
    wire _2563;
    wire _2562;
    wire _2561;
    wire _2560;
    wire _2559;
    wire _2558;
    wire _2557;
    wire _2556;
    wire [2:0] _2555;
    reg _2564;
    reg _2567;
    wire _2572;
    wire _2554;
    wire _2575;
    wire _2586;
    wire _2675;
    wire _2672;
    wire _2671;
    wire _2673;
    wire _2676;
    wire _2677;
    wire _2670;
    wire _2678;
    wire _2679;
    wire _6143;
    wire _6140;
    wire _6137;
    wire _6138;
    wire _6141;
    wire _6142;
    wire _6144;
    wire _6152;
    wire _6154;
    wire _6156;
    wire _6158;
    wire _6160;
    wire _197;
    reg f_lane1_out;
    wire _3430;
    wire _3431;
    wire _3426;
    wire _3427;
    wire _3423;
    wire _3421;
    wire _3419;
    wire _3420;
    wire _3422;
    wire _3424;
    wire _3428;
    wire _3429;
    wire _3432;
    wire _3433;
    wire _3434;
    wire _3438;
    wire _6163;
    wire _198;
    reg g_ck_slot;
    wire _3442;
    wire _3440;
    wire _3439;
    wire _3441;
    wire _3443;
    wire _3445;
    wire _3449;
    wire _3450;
    wire f_strobe1;
    wire _3492;
    wire _2201;
    wire _2198;
    wire [13:0] _2189;
    wire [15:0] _2190;
    wire [14:0] _2186;
    wire [15:0] _2187;
    wire [15:0] _2191;
    wire [14:0] _2183;
    wire [15:0] _2184;
    wire _2181;
    wire [15:0] _2192;
    reg [15:0] _2195;
    wire _2196;
    wire _2180;
    wire _2197;
    wire _2199;
    wire _2202;
    wire _2061;
    wire _2203;
    wire _2240;
    wire _3485;
    wire _6164;
    wire _3474;
    wire _3475;
    wire _3479;
    wire _6166;
    wire _199;
    reg g_ck_slot_0;
    wire _3483;
    wire _3481;
    wire _3480;
    wire _3482;
    wire _3484;
    wire _3486;
    wire _3490;
    wire _3491;
    wire f_strobe0;
    wire _6167;
    wire _200;
    wire [6:0] _6181;
    wire [7:0] _6182;
    wire _6176;
    wire _6177;
    wire _6178;
    wire _6172;
    wire _6173;
    wire _6174;
    wire _6179;
    wire _6169;
    wire _6170;
    wire _6180;
    wire _201;
    wire [7:0] _6184;
    wire [7:0] _202;
    reg [7:0] f_strobes;
    wire _2230;
    wire [2:0] _2226;
    reg f_samp0;
    wire _2223;
    wire _2224;
    reg _2220;
    wire _2221;
    wire _2213;
    wire _2212;
    wire _2211;
    wire _2210;
    wire _2209;
    wire _2208;
    wire _2207;
    wire _2206;
    wire [2:0] _2205;
    reg _2214;
    reg _2217;
    wire _2222;
    wire _2204;
    wire _2225;
    wire _2239;
    wire _2328;
    wire _2325;
    wire _2324;
    wire _2326;
    wire _2329;
    wire _2330;
    wire _7138;
    wire _7136;
    wire _7134;
    wire _7135;
    wire _7137;
    wire _7139;
    wire _7132;
    wire _7133;
    wire _7140;
    wire _7141;
    wire _4549;
    wire _4550;
    wire [2:0] _2252;
    wire [2:0] _7111;
    wire [2:0] _7112;
    wire [2:0] _7107;
    wire _7103;
    wire _7101;
    wire _7102;
    wire _7104;
    wire [2:0] _7108;
    wire _7099;
    wire [2:0] _7113;
    wire [2:0] _7114;
    wire [2:0] _7093;
    wire [2:0] _7094;
    wire [2:0] _7089;
    wire _6187;
    wire _6185;
    wire _6186;
    wire _6188;
    wire _6190;
    wire _203;
    reg g_last_0;
    wire _4547;
    wire _4544;
    wire _4548;
    wire _5897;
    wire _5896;
    wire _5895;
    wire _5894;
    wire _5893;
    wire _5892;
    wire _5891;
    wire _5887;
    wire _5886;
    wire _5885;
    wire _5884;
    wire _5883;
    wire _5882;
    wire _5881;
    wire _6199;
    wire _6201;
    wire _6203;
    wire _204;
    reg _1844;
    wire [7:0] _6207;
    wire [7:0] _205;
    reg [7:0] _6206;
    wire [7:0] _206;
    wire _5226;
    wire _5227;
    wire [8:0] _5224;
    reg [8:0] _5228;
    wire _5220;
    wire _5221;
    reg [8:0] _5222;
    wire _5214;
    wire _5215;
    reg [8:0] _5216;
    wire _5208;
    wire _5209;
    reg [8:0] _5210;
    wire _5202;
    wire _5203;
    reg [8:0] _5204;
    wire _5196;
    wire _5197;
    reg [8:0] _5198;
    wire _5190;
    wire _5191;
    reg [8:0] _5192;
    wire _5184;
    wire _5185;
    reg [8:0] _5186;
    wire _5178;
    wire _5179;
    reg [8:0] _5180;
    wire _5172;
    wire _5173;
    reg [8:0] _5174;
    wire _5166;
    wire _5167;
    reg [8:0] _5168;
    wire _5160;
    wire _5161;
    reg [8:0] _5162;
    wire _5154;
    wire _5155;
    reg [8:0] _5156;
    wire _5148;
    wire _5149;
    reg [8:0] _5150;
    wire _5142;
    wire _5143;
    reg [8:0] _5144;
    wire _5136;
    wire _5137;
    reg [8:0] _5138;
    wire _5130;
    wire _5131;
    reg [8:0] _5132;
    wire _5124;
    wire _5125;
    reg [8:0] _5126;
    wire _5118;
    wire _5119;
    reg [8:0] _5120;
    wire _5112;
    wire _5113;
    reg [8:0] _5114;
    wire _5106;
    wire _5107;
    reg [8:0] _5108;
    wire _5100;
    wire _5101;
    reg [8:0] _5102;
    wire _5094;
    wire _5095;
    reg [8:0] _5096;
    wire _5088;
    wire _5089;
    reg [8:0] _5090;
    wire _5082;
    wire _5083;
    reg [8:0] _5084;
    wire _5076;
    wire _5077;
    reg [8:0] _5078;
    wire _5070;
    wire _5071;
    reg [8:0] _5072;
    wire _5064;
    wire _5065;
    reg [8:0] _5066;
    wire _5058;
    wire _5059;
    reg [8:0] _5060;
    wire _5052;
    wire _5053;
    reg [8:0] _5054;
    wire _5046;
    wire _5047;
    reg [8:0] _5048;
    wire [4:0] _6209;
    wire [4:0] _6210;
    wire [4:0] _207;
    reg [4:0] _5038;
    wire _5040;
    wire _5041;
    wire [7:0] _6218;
    wire [7:0] _6216;
    wire [7:0] _6219;
    wire [7:0] _208;
    reg [7:0] _6215;
    wire [6:0] _6368;
    wire [7:0] _6369;
    wire [6:0] _6366;
    wire [7:0] _6367;
    wire _5930;
    wire [7:0] _6370;
    wire [7:0] _6371;
    wire [7:0] _6372;
    wire [7:0] _6373;
    wire [7:0] _6374;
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
    wire [7:0] _3028;
    wire [7:0] _3027;
    wire [7:0] _3026;
    wire [7:0] _3025;
    wire [11:0] _1965;
    wire [11:0] _6220;
    wire [11:0] _6221;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _1966;
    wire [11:0] _1959;
    wire [11:0] _6222;
    wire [11:0] _6223;
    wire [11:0] _210;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _1960;
    wire _2741;
    wire [11:0] _6248;
    wire [11:0] _6249;
    wire [11:0] _6250;
    wire [11:0] _6251;
    wire [11:0] _6237;
    wire [11:0] _6238;
    wire [11:0] _6252;
    wire [11:0] _211;
    reg [11:0] _6233;
    wire [11:0] _6256;
    wire [11:0] _6257;
    wire [3:0] _6234;
    wire [11:0] _6235;
    wire [11:0] _6253;
    wire [11:0] _6254;
    wire [11:0] _6255;
    wire [11:0] _6258;
    wire [11:0] _212;
    reg [11:0] _2733;
    wire [12:0] _2734;
    wire _2735;
    wire _2736;
    wire _6264;
    wire _6265;
    wire _6260;
    wire _6262;
    wire _6266;
    wire _213;
    reg _2730;
    wire _6267;
    wire _214;
    reg _2769;
    wire _6268;
    wire _6269;
    wire _215;
    reg _3018;
    wire _1942;
    wire _1943;
    wire [12:0] _1937;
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
    wire [7:0] _216;
    reg [7:0] _1934;
    wire _6289;
    wire _6290;
    wire [4:0] _6285;
    wire _6287;
    wire _6282;
    wire _6284;
    wire _6288;
    wire _6291;
    wire [7:0] _6292;
    wire [7:0] _6293;
    wire [7:0] _217;
    reg [7:0] _1930;
    wire [3:0] _1931;
    wire [11:0] _1935;
    wire [12:0] _1936;
    wire [12:0] f_pkt_addr1;
    wire _1939;
    wire _1940;
    wire _6301;
    wire _6302;
    wire [4:0] _6297;
    wire _6299;
    wire _6294;
    wire _6296;
    wire _6300;
    wire _6303;
    wire [7:0] _6304;
    wire [7:0] _6305;
    wire [7:0] _218;
    reg [7:0] _1925;
    wire [3:0] _1922;
    wire [11:0] _1926;
    wire [11:0] _6320;
    wire [11:0] _6317;
    wire _6315;
    wire [11:0] _6318;
    wire _1946;
    wire _1950;
    wire f_pkt_wr1;
    wire _6308;
    wire _6310;
    wire _6312;
    wire _219;
    reg f_pkt_wv1;
    wire _2709;
    wire _2711;
    wire _2707;
    wire f_pkt_push1;
    wire _2712;
    wire f_pkt_acc1;
    wire [11:0] _6321;
    wire [11:0] _6323;
    wire [11:0] _220;
    reg [11:0] _1921;
    wire _1927;
    wire _1941;
    wire _1944;
    wire _1917;
    wire _1912;
    wire _6331;
    wire _6333;
    wire _221;
    reg _1901;
    wire _1897;
    wire _1898;
    wire _1902;
    wire _1908;
    wire _1913;
    wire _1918;
    wire f_pkt_tx_req1;
    wire _2760;
    wire _2761;
    wire _2757;
    wire _2758;
    wire _2759;
    wire _2762;
    wire f_pkt_gh;
    wire _6335;
    wire _6337;
    wire _6339;
    wire _222;
    reg f_pkt_host_v;
    wire _6340;
    wire _223;
    wire _2737;
    wire _2738;
    wire _2739;
    wire _6344;
    wire _6345;
    wire _6342;
    wire _6346;
    wire _224;
    reg _6245;
    wire _6246;
    wire _6241;
    wire _6239;
    wire _6242;
    wire _6247;
    wire _6353;
    wire _6354;
    wire _2719;
    wire _2720;
    wire _6349;
    wire _6229;
    wire _6225;
    wire _6226;
    wire _6227;
    wire _6230;
    wire _6351;
    wire _6355;
    wire _225;
    reg _2727;
    wire _2740;
    wire _2742;
    wire [11:0] _6356;
    wire [11:0] _226;
    reg [11:0] _1955;
    wire [11:0] _1961;
    wire [11:0] _1967;
    wire [3:0] _6357;
    wire [3:0] _227;
    reg [3:0] _3024;
    reg [7:0] _3041;
    wire [7:0] _6361;
    wire [7:0] _228;
    reg [7:0] _6360;
    wire [7:0] _229;
    wire _5931;
    wire _5932;
    wire [7:0] _5933;
    wire [7:0] _5935;
    wire [7:0] _5936;
    wire [7:0] _6362;
    wire [7:0] _6363;
    wire [7:0] _6364;
    wire [7:0] _6365;
    wire [7:0] _6375;
    wire [7:0] _230;
    reg [7:0] g_byte;
    wire [7:0] _6527;
    wire [7:0] _6383;
    wire [7:0] _6381;
    wire [7:0] _6384;
    wire [7:0] _6385;
    wire [7:0] _231;
    reg [7:0] _6380;
    wire _5008;
    wire [7:0] _5010;
    wire _5006;
    wire [7:0] _5007;
    wire [7:0] _5011;
    wire [1:0] _5001;
    wire [7:0] _5003;
    wire [1:0] _4999;
    wire [7:0] _5000;
    wire [7:0] _5004;
    wire [2:0] _4994;
    wire [7:0] _4996;
    wire [2:0] _4992;
    wire [7:0] _4993;
    wire [7:0] _4997;
    wire [3:0] _4987;
    wire [7:0] _4989;
    wire [3:0] _4985;
    wire [7:0] _4986;
    wire [7:0] _4990;
    wire [4:0] _4980;
    wire [7:0] _4982;
    wire [4:0] _4978;
    wire [7:0] _4979;
    wire [7:0] _4983;
    wire [5:0] _4973;
    wire [7:0] _4975;
    wire [5:0] _4971;
    wire [7:0] _4972;
    wire [7:0] _4976;
    wire [6:0] _4966;
    wire [7:0] _4968;
    wire [6:0] _4964;
    wire [7:0] _4965;
    wire [7:0] _4969;
    wire _6389;
    wire _6391;
    wire _6387;
    wire _6393;
    wire _6394;
    wire _232;
    reg f_rx_msb;
    wire [7:0] _4962;
    wire [2:0] _4957;
    wire [2:0] _4958;
    reg [7:0] _5012;
    wire [3:0] _6412;
    wire [3:0] _6411;
    wire [7:0] _6413;
    wire [1:0] _6409;
    wire [5:0] _6408;
    wire [7:0] _6410;
    wire _6406;
    wire [6:0] _6405;
    wire [7:0] _6407;
    reg [7:0] _6414;
    wire [3:0] _6402;
    wire [3:0] _6401;
    wire [7:0] _6403;
    wire [5:0] _6399;
    wire [1:0] _6398;
    wire [7:0] _6400;
    wire [6:0] _6396;
    reg [7:0] _5741;
    wire [3:0] _5721;
    wire [7:0] _5722;
    wire [5:0] _5717;
    wire [7:0] _5718;
    wire [6:0] _5713;
    wire [7:0] _5714;
    wire _5707;
    wire [1:0] _5708;
    wire [3:0] _5709;
    wire [7:0] _5710;
    wire [7:0] _5711;
    wire _5706;
    wire [7:0] _5715;
    wire _5705;
    wire [7:0] _5719;
    wire _5704;
    wire [7:0] _5723;
    wire [7:0] _5742;
    wire _6395;
    wire [7:0] _6397;
    reg [7:0] _6404;
    reg [7:0] _6415;
    wire [7:0] _6416;
    wire [7:0] _233;
    reg [7:0] f_rx_sr;
    wire [7:0] _5013;
    reg [7:0] f_eng_d;
    wire _6382;
    wire _6517;
    wire _6376;
    wire _6377;
    wire _6515;
    wire [3:0] _6504;
    wire [1:0] _5734;
    wire [4:0] _6429;
    wire [3:0] _6425;
    wire _6427;
    wire _6422;
    wire _6423;
    wire _6420;
    wire _6418;
    wire _6419;
    wire _6421;
    wire _6424;
    wire _6428;
    wire [4:0] _6430;
    wire [4:0] _234;
    reg [4:0] _5730;
    wire [2:0] _5731;
    wire [2:0] _5703;
    wire _5732;
    wire [1:0] _5735;
    wire [4:0] _5701;
    wire [4:0] _5700;
    wire [4:0] _5699;
    wire [4:0] _5698;
    wire [4:0] _5697;
    wire [4:0] _5696;
    wire [4:0] _5695;
    wire [4:0] _6444;
    wire [2:0] _6441;
    wire _6443;
    wire [4:0] _6445;
    wire [4:0] _6446;
    wire [4:0] _235;
    reg [4:0] _5692;
    wire [4:0] _6450;
    wire [2:0] _6447;
    wire _6449;
    wire [4:0] _6451;
    wire [4:0] _6452;
    wire [4:0] _236;
    reg [4:0] _5689;
    wire [4:0] _6456;
    wire [2:0] _6453;
    wire _6455;
    wire [4:0] _6457;
    wire [4:0] _6458;
    wire [4:0] _237;
    reg [4:0] _5686;
    wire [4:0] _6462;
    wire [2:0] _6459;
    wire _6461;
    wire [4:0] _6463;
    wire [4:0] _6464;
    wire [4:0] _238;
    reg [4:0] _5683;
    wire [4:0] _6468;
    wire [2:0] _6465;
    wire _6467;
    wire [4:0] _6469;
    wire [4:0] _6470;
    wire [4:0] _239;
    reg [4:0] _5680;
    wire [4:0] _6474;
    wire [2:0] _6471;
    wire _6473;
    wire [4:0] _6475;
    wire [4:0] _6476;
    wire [4:0] _240;
    reg [4:0] _5677;
    wire [4:0] _6480;
    wire [2:0] _6477;
    wire _6479;
    wire [4:0] _6481;
    wire [4:0] _6482;
    wire [4:0] _241;
    reg [4:0] _5674;
    wire [4:0] _6486;
    wire [2:0] _6483;
    wire _6485;
    wire [4:0] _6487;
    wire _6438;
    wire _6439;
    wire _6436;
    wire _6434;
    wire _6432;
    wire _6433;
    wire _6435;
    wire _6437;
    wire _6440;
    wire [4:0] _6488;
    wire [4:0] _242;
    reg [4:0] _5671;
    wire [39:0] _5693;
    wire [4:0] _5694;
    reg [4:0] _5702;
    wire [1:0] _5724;
    wire _5726;
    wire _5727;
    wire [1:0] _5736;
    reg [4:0] _6501;
    wire [4:0] _6496;
    wire [4:0] _6502;
    wire _6503;
    wire [3:0] _6506;
    wire _6492;
    wire [3:0] _6494;
    wire _6490;
    wire [3:0] _6507;
    wire _6489;
    wire [3:0] _6508;
    wire [3:0] _6509;
    wire [3:0] _243;
    reg [3:0] f_rx_n;
    wire _4346;
    wire _4347;
    wire [2:0] _3391;
    wire [2:0] _3390;
    wire [2:0] _3389;
    wire [2:0] _3388;
    reg [2:0] f_w_rx_pin;
    wire _4339;
    wire _4338;
    wire f_partial;
    wire _4341;
    wire _4348;
    wire [1:0] _3383;
    wire [1:0] _3382;
    wire [1:0] _3381;
    wire [1:0] _3380;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _4336;
    wire _4337;
    wire _4349;
    reg f_eng_push;
    wire _4358;
    wire _4355;
    wire _4356;
    wire _4354;
    wire _4357;
    wire _4359;
    wire _6518;
    wire _5774;
    reg _6512;
    wire _244;
    wire _6513;
    wire _245;
    wire _6520;
    wire _246;
    reg f_eng_wait;
    wire [7:0] _6526;
    wire _6217;
    wire _6524;
    wire _4294;
    wire _4295;
    wire _2701;
    wire [2:0] _2695;
    wire _2690;
    wire g_tx_bit_0;
    wire _2691;
    wire _2692;
    wire _2693;
    wire [2:0] _2696;
    wire _2698;
    wire _2699;
    wire _2661;
    wire _2660;
    wire _2662;
    wire _2700;
    wire _2702;
    reg _2705;
    wire _2652;
    wire _2653;
    wire _2647;
    wire g_rx_push;
    wire _2654;
    reg g_push_r;
    wire _2706;
    wire _4296;
    wire _6211;
    wire _6212;
    wire _6522;
    wire _6525;
    wire _247;
    reg _4293;
    wire _4299;
    wire _4298;
    wire _4300;
    wire [7:0] _6528;
    wire [7:0] _6529;
    wire [7:0] _248;
    wire [7:0] _249;
    wire [8:0] _5027;
    wire [7:0] _6530;
    wire [7:0] _250;
    reg [7:0] _5025;
    wire _6531;
    wire _5865;
    wire _5866;
    wire _6532;
    wire _251;
    reg _5022;
    wire [8:0] _5026;
    wire [8:0] _5028;
    reg [8:0] _5042;
    wire [4:0] _6538;
    wire _6535;
    wire _4482;
    wire _4483;
    wire _4484;
    wire _4485;
    wire _4475;
    wire _4476;
    wire _4477;
    wire _4478;
    wire _4486;
    wire _4436;
    wire _4434;
    wire _4437;
    wire _6533;
    wire _6534;
    wire _252;
    wire _6536;
    wire [4:0] _6539;
    wire [4:0] _253;
    reg [4:0] _5019;
    reg [8:0] _5229;
    wire [7:0] _5230;
    wire _5874;
    wire _5875;
    wire [7:0] _5876;
    wire _254;
    wire _4448;
    wire _4446;
    wire _4447;
    wire _4449;
    wire [7:0] _5878;
    wire [6:0] _6546;
    wire [7:0] _6547;
    wire [6:0] _6544;
    wire [7:0] _6545;
    wire [7:0] _6548;
    wire [7:0] _6549;
    wire [7:0] _6550;
    wire [7:0] _6551;
    wire [7:0] _6552;
    wire [7:0] _6540;
    wire [7:0] _6541;
    wire [7:0] _6542;
    wire [7:0] _6543;
    wire [7:0] _6553;
    wire [7:0] _255;
    reg [7:0] g_byte_0;
    wire _4443;
    wire _4440;
    wire _4441;
    wire _4444;
    wire [7:0] _5879;
    wire _5880;
    wire [7:0] _5888;
    wire _5873;
    wire [7:0] _5889;
    wire _5890;
    wire [2:0] _6561;
    wire [2:0] _6562;
    wire [2:0] _6563;
    wire [2:0] _6564;
    wire [2:0] _6565;
    wire [2:0] _6555;
    wire [2:0] _6556;
    wire [2:0] _6557;
    wire [2:0] _6558;
    wire [2:0] _6559;
    wire [2:0] _6566;
    wire [2:0] _6568;
    wire [2:0] _256;
    reg [2:0] g_bitpos;
    reg _5898;
    wire _5599;
    wire _6579;
    wire _6580;
    wire [4:0] _6575;
    wire _6577;
    wire _6572;
    wire _6574;
    wire _6578;
    wire _6581;
    wire [7:0] _6582;
    wire [7:0] _6583;
    wire [7:0] _257;
    reg [7:0] _6571;
    wire _6594;
    wire _6595;
    wire [4:0] _6590;
    wire _6592;
    wire _6587;
    wire _6589;
    wire _6593;
    wire _6596;
    wire [7:0] _6597;
    wire [7:0] _6598;
    wire [7:0] _258;
    reg [7:0] _6586;
    wire _6609;
    wire _6610;
    wire [4:0] _6605;
    wire _6607;
    wire _6602;
    wire _6604;
    wire _6608;
    wire _6611;
    wire [7:0] _6612;
    wire [7:0] _6613;
    wire [7:0] _259;
    reg [7:0] _6601;
    wire _6624;
    wire _6625;
    wire [4:0] _6620;
    wire _6622;
    wire _6617;
    wire _6619;
    wire _6623;
    wire _6626;
    wire [7:0] _6627;
    wire [7:0] _6628;
    wire [7:0] _260;
    reg [7:0] _6616;
    wire [31:0] _6736;
    wire [30:0] _6729;
    wire [31:0] _6731;
    wire _6722;
    wire _6723;
    wire [31:0] _6725;
    wire [30:0] _6719;
    wire [31:0] _6721;
    wire [31:0] _6726;
    wire [5:0] _6711;
    wire _6716;
    wire _6717;
    wire [9:0] _6706;
    wire _6708;
    wire _6709;
    wire _6705;
    wire _6710;
    wire _6718;
    wire [31:0] _6727;
    wire [31:0] _6728;
    wire [31:0] _6732;
    wire [31:0] _6733;
    wire [31:0] _6734;
    wire _6639;
    wire _6640;
    wire [4:0] _6635;
    wire _6637;
    wire _6632;
    wire _6634;
    wire _6638;
    wire _6641;
    wire [7:0] _6642;
    wire [7:0] _6643;
    wire [7:0] _261;
    reg [7:0] _6631;
    wire _6654;
    wire _6655;
    wire [4:0] _6650;
    wire _6652;
    wire _6647;
    wire _6649;
    wire _6653;
    wire _6656;
    wire [7:0] _6657;
    wire [7:0] _6658;
    wire [7:0] _262;
    reg [7:0] _6646;
    wire _6669;
    wire _6670;
    wire [4:0] _6665;
    wire _6667;
    wire _6662;
    wire _6664;
    wire _6668;
    wire _6671;
    wire [7:0] _6672;
    wire [7:0] _6673;
    wire [7:0] _263;
    reg [7:0] _6661;
    wire _6684;
    wire _6685;
    wire [4:0] _6680;
    wire _6682;
    wire _6677;
    wire _6679;
    wire _6683;
    wire _6686;
    wire [7:0] _6687;
    wire [7:0] _6688;
    wire [7:0] _264;
    reg [7:0] _6676;
    wire [31:0] _6698;
    wire _6695;
    wire _6696;
    wire [31:0] _6699;
    wire [30:0] _6692;
    wire [31:0] _6694;
    wire [31:0] _6700;
    wire [30:0] _6689;
    wire [31:0] _6691;
    wire [31:0] _6701;
    wire [31:0] _6702;
    wire [31:0] _6703;
    wire [31:0] _6704;
    wire [31:0] _6735;
    wire [31:0] _6737;
    wire [31:0] _6739;
    wire [31:0] _265;
    reg [31:0] g_crc_0;
    wire _5598;
    wire _5600;
    wire _5899;
    wire _5900;
    wire _7085;
    wire _7083;
    wire _7084;
    wire _7086;
    wire [2:0] _7090;
    wire _7081;
    wire [2:0] _7095;
    wire _6750;
    wire _6751;
    wire [4:0] _6746;
    wire _6748;
    wire _6743;
    wire _6745;
    wire _6749;
    wire _6752;
    wire [7:0] _6753;
    wire [7:0] _6754;
    wire [7:0] _266;
    reg [7:0] _6742;
    wire [5:0] _6824;
    wire [5:0] _6819;
    wire _5592;
    wire _2304;
    wire _6808;
    wire _6762;
    wire _6763;
    wire [4:0] _6758;
    wire _6760;
    wire _6755;
    wire _6757;
    wire _6761;
    wire _6764;
    wire [7:0] _6765;
    wire [7:0] _6766;
    wire [7:0] _267;
    reg [7:0] _5571;
    wire _6774;
    wire _6775;
    wire [4:0] _6770;
    wire _6772;
    wire _6767;
    wire _6769;
    wire _6773;
    wire _6776;
    wire [7:0] _6777;
    wire [7:0] _6778;
    wire [7:0] _268;
    reg [7:0] _5568;
    wire [15:0] _5572;
    wire _6786;
    wire _6787;
    wire [4:0] _6782;
    wire _6784;
    wire _6779;
    wire _6781;
    wire _6785;
    wire _6788;
    wire [7:0] _6789;
    wire [7:0] _6790;
    wire [7:0] _269;
    reg [7:0] _5563;
    wire _6798;
    wire _6799;
    wire [4:0] _6794;
    wire _6796;
    wire _6791;
    wire _6793;
    wire _6797;
    wire _6800;
    wire [7:0] _6801;
    wire [7:0] _6802;
    wire [7:0] _270;
    reg [7:0] _5560;
    wire [15:0] _5564;
    wire [15:0] _5565;
    wire [15:0] _5573;
    wire _5575;
    wire _5551;
    wire _5552;
    wire _5576;
    wire _6804;
    wire _6805;
    wire _6806;
    wire _6807;
    wire _6809;
    wire _271;
    reg g_hunt;
    wire _5590;
    wire _5589;
    wire _5591;
    wire _5593;
    wire _5594;
    wire [5:0] _6820;
    wire [5:0] _6821;
    wire [5:0] _6822;
    wire [5:0] _6813;
    wire [5:0] _6814;
    wire [5:0] _6815;
    wire [5:0] _6816;
    wire [5:0] _6817;
    wire [5:0] _6823;
    wire [5:0] _6825;
    wire [5:0] _6827;
    wire [5:0] _272;
    reg [5:0] g_left;
    wire _2339;
    wire _2340;
    wire [7:0] _6847;
    wire [7:0] _6848;
    wire [7:0] _273;
    reg [7:0] g_lim;
    wire [15:0] _2279;
    wire _6856;
    wire _6857;
    wire [4:0] _6852;
    wire _6854;
    wire _6849;
    wire _6851;
    wire _6855;
    wire _6858;
    wire [7:0] _6859;
    wire [7:0] _6860;
    wire [7:0] _274;
    reg [7:0] _2273;
    wire _6868;
    wire _6869;
    wire [4:0] _6864;
    wire _6866;
    wire _6861;
    wire _6863;
    wire _6867;
    wire _6870;
    wire [7:0] _6871;
    wire [7:0] _6872;
    wire [7:0] _275;
    reg [7:0] _2270;
    wire [15:0] _2274;
    wire _6874;
    wire _6875;
    wire _6876;
    wire _6878;
    wire _276;
    reg g_prev;
    wire _4541;
    wire _6880;
    wire _6881;
    wire _277;
    reg _4537;
    wire _4533;
    wire _2152;
    wire [17:0] _2147;
    wire [18:0] _2143;
    wire [18:0] _2141;
    reg [18:0] _2144;
    wire _2145;
    wire _2146;
    wire [18:0] _2148;
    wire [17:0] _2139;
    wire _2137;
    wire _2138;
    wire [18:0] _2140;
    wire _2149;
    wire [17:0] _2134;
    wire _2129;
    wire _2128;
    wire _2130;
    wire [16:0] _2124;
    wire _2117;
    wire [1:0] _2118;
    wire [3:0] _2119;
    wire [7:0] _2120;
    wire [15:0] _2121;
    wire [16:0] _2122;
    wire [16:0] _2115;
    wire [16:0] _2123;
    wire _2108;
    wire _6965;
    wire _6962;
    wire _6963;
    wire _6964;
    wire _2175;
    wire _2176;
    wire [15:0] _2114;
    wire [15:0] _6947;
    wire [15:0] _6948;
    wire [15:0] _6949;
    wire [15:0] _6951;
    wire [15:0] _6952;
    wire [15:0] _6954;
    wire _6930;
    wire [16:0] _6922;
    reg [16:0] _6925;
    wire [16:0] _6917;
    wire [16:0] _6916;
    wire [16:0] _6918;
    reg [16:0] _6921;
    wire _6892;
    wire _6893;
    wire [4:0] _6888;
    wire _6890;
    wire _6885;
    wire _6887;
    wire _6891;
    wire _6894;
    wire [7:0] _6895;
    wire [7:0] _6896;
    wire [7:0] _278;
    reg [7:0] _6884;
    wire [8:0] _6934;
    wire [7:0] _6936;
    wire [7:0] _6937;
    wire [7:0] _6938;
    wire [7:0] _6940;
    wire [7:0] _279;
    reg [7:0] _6905;
    wire [8:0] _6933;
    wire [8:0] _6935;
    wire _6941;
    wire _6942;
    wire _6943;
    wire _6945;
    wire _280;
    reg g_extra;
    wire [16:0] _6926;
    wire [16:0] _6912;
    wire _6927;
    wire _2178;
    wire _2179;
    wire _6910;
    wire _2172;
    wire _2171;
    wire _2173;
    wire _6909;
    wire _6911;
    wire _6928;
    wire _2062;
    wire _2063;
    wire _2064;
    wire _6931;
    wire _6907;
    wire _6906;
    wire _6908;
    wire _6932;
    wire [15:0] _6956;
    wire _6901;
    wire _6898;
    wire _6897;
    wire _6899;
    wire _6900;
    wire _6902;
    wire [15:0] _6957;
    wire [15:0] _6959;
    wire [15:0] _281;
    reg [15:0] g_ph;
    wire _2174;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire _2098;
    wire _2097;
    wire _2096;
    wire _2095;
    reg _2103;
    reg _2106;
    wire _2107;
    wire _2126;
    wire _2127;
    wire _2177;
    wire [17:0] _2168;
    wire _2166;
    wire _2167;
    wire [18:0] _2169;
    wire [17:0] _2164;
    wire [14:0] _2155;
    wire [15:0] _2156;
    reg [15:0] _2159;
    wire [18:0] _2161;
    wire _2162;
    wire _2163;
    wire [18:0] _2165;
    wire _2170;
    wire _6960;
    wire _6961;
    wire _6966;
    wire _6967;
    wire _6969;
    wire _282;
    reg g_hoff;
    wire _2109;
    wire [16:0] _2125;
    wire [18:0] _2131;
    wire _2132;
    wire _2133;
    wire [18:0] _2135;
    wire [17:0] _2087;
    wire [18:0] _2080;
    wire _6977;
    wire _6978;
    wire [4:0] _6973;
    wire _6975;
    wire _6970;
    wire _6972;
    wire _6976;
    wire _6979;
    wire [7:0] _6980;
    wire [7:0] _6981;
    wire [7:0] _283;
    reg [7:0] _2074;
    wire _6989;
    wire _6990;
    wire [4:0] _6985;
    wire _6987;
    wire _6982;
    wire _6984;
    wire _6988;
    wire _6991;
    wire [7:0] _6992;
    wire [7:0] _6993;
    wire [7:0] _284;
    reg [7:0] _2071;
    wire [15:0] _2075;
    wire [14:0] _2076;
    wire [18:0] _2078;
    wire [18:0] _2081;
    reg [18:0] _2084;
    wire _2085;
    wire _2086;
    wire [18:0] _2088;
    wire _2136;
    wire _2150;
    wire _970;
    wire _2066;
    wire _2065;
    wire _2067;
    wire _2151;
    wire _2153;
    wire _6879;
    wire _6995;
    wire _6997;
    wire _6999;
    wire _285;
    reg _4531;
    wire _4527;
    wire _4528;
    wire _4532;
    wire _4534;
    wire _4538;
    wire _4526;
    wire _4542;
    wire [14:0] _5556;
    wire [15:0] _5557;
    wire [15:0] _7000;
    wire [15:0] _7001;
    wire [15:0] _7002;
    wire [15:0] _7004;
    wire [15:0] _286;
    reg [15:0] g_sr;
    wire [3:0] _6839;
    wire _7012;
    wire _7013;
    wire [4:0] _7008;
    wire _7010;
    wire _7005;
    wire _7007;
    wire _7011;
    wire _7014;
    wire [7:0] _7015;
    wire [7:0] _7016;
    wire [7:0] _287;
    reg [7:0] _6837;
    wire [3:0] _6838;
    wire _6840;
    wire [3:0] _6841;
    wire [7:0] _6843;
    wire [5:0] _2291;
    wire [7:0] _6833;
    wire [7:0] _6844;
    wire [15:0] _6845;
    wire _6846;
    wire _7062;
    wire _7024;
    wire _7025;
    wire [4:0] _7020;
    wire _7022;
    wire _7017;
    wire _7019;
    wire _7023;
    wire _7026;
    wire [7:0] _7027;
    wire [7:0] _7028;
    wire [7:0] _288;
    reg [7:0] _6714;
    wire [5:0] _6715;
    wire [5:0] _7048;
    wire _7049;
    wire [9:0] _7044;
    wire _7046;
    wire _5550;
    wire _7042;
    wire _7036;
    wire _7037;
    wire [4:0] _7032;
    wire _7034;
    wire _7029;
    wire _7031;
    wire _7035;
    wire _7038;
    wire [7:0] _7039;
    wire [7:0] _7040;
    wire [7:0] _289;
    reg [7:0] _2290;
    wire _7041;
    wire _7043;
    wire _7047;
    wire _7050;
    wire _7052;
    wire _7053;
    wire _7054;
    wire _7055;
    wire _7056;
    wire _7058;
    wire _7060;
    wire _290;
    reg g_len_cap;
    wire _7063;
    wire _7065;
    wire _291;
    reg g_len_known;
    wire [15:0] _2280;
    wire [15:0] _7073;
    wire [15:0] _7074;
    wire _2255;
    wire [15:0] _7075;
    wire [15:0] _7076;
    wire [15:0] _7067;
    wire [15:0] _7068;
    wire [15:0] _7069;
    wire [15:0] _7070;
    wire [15:0] _7071;
    wire [15:0] _7077;
    wire [15:0] _7079;
    wire [15:0] _292;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2334;
    wire _2341;
    wire [2:0] _7096;
    wire [2:0] _7097;
    wire [2:0] _7115;
    wire [2:0] _7117;
    wire [2:0] _293;
    reg [2:0] g_run;
    wire _2253;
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
    wire [7:0] _294;
    reg [7:0] _2244;
    wire [1:0] _2245;
    wire _2247;
    wire _2248;
    wire _2254;
    wire _4551;
    wire _7142;
    wire _7131;
    wire _7143;
    wire _7145;
    wire _295;
    reg g_slip;
    wire [1:0] _2052;
    wire _2054;
    wire _2050;
    reg _2047;
    wire _2040;
    wire _2039;
    wire _2038;
    wire _2037;
    wire _2036;
    wire _2035;
    wire _2034;
    wire _2033;
    wire _7153;
    wire _7154;
    wire [4:0] _7149;
    wire _7151;
    wire _7146;
    wire _7148;
    wire _7152;
    wire _7155;
    wire [7:0] _7156;
    wire [7:0] _7157;
    wire [7:0] _296;
    reg [7:0] _2031;
    wire [2:0] _2032;
    reg _2041;
    reg _2044;
    wire _2048;
    wire _2049;
    wire _2051;
    wire _2055;
    wire _2056;
    wire _2060;
    wire _2323;
    wire _2331;
    wire _7165;
    wire _7166;
    wire [4:0] _7161;
    wire _7163;
    wire _7158;
    wire _7160;
    wire _7164;
    wire _7167;
    wire [7:0] _7168;
    wire [7:0] _7169;
    wire [7:0] _297;
    reg [7:0] _2025;
    wire _2026;
    wire _2027;
    wire _2022;
    wire _2028;
    wire _2332;
    wire _2321;
    wire _1875;
    wire _1876;
    wire [12:0] _1865;
    wire _7177;
    wire _7178;
    wire [4:0] _7173;
    wire _7175;
    wire _7170;
    wire _7172;
    wire _7176;
    wire _7179;
    wire [7:0] _7180;
    wire [7:0] _7181;
    wire [7:0] _298;
    reg [7:0] _1862;
    wire _7189;
    wire _7190;
    wire [4:0] _7185;
    wire _7187;
    wire _7182;
    wire _7184;
    wire _7188;
    wire _7191;
    wire [7:0] _7192;
    wire [7:0] _7193;
    wire [7:0] _299;
    reg [7:0] _1858;
    wire [3:0] _1859;
    wire [11:0] _1863;
    wire [12:0] _1864;
    wire [12:0] f_pkt_addr0;
    wire _1867;
    wire _1868;
    wire _7201;
    wire _7202;
    wire [4:0] _7197;
    wire _7199;
    wire _7194;
    wire _7196;
    wire _7200;
    wire _7203;
    wire [7:0] _7204;
    wire [7:0] _7205;
    wire [7:0] _300;
    reg [7:0] _1853;
    wire [3:0] _1850;
    wire [11:0] _1854;
    wire [11:0] _7217;
    wire [11:0] _7214;
    wire _7212;
    wire [11:0] _7215;
    wire _1879;
    wire _1883;
    wire _1884;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _7207;
    wire _7209;
    wire _7211;
    wire _301;
    reg f_pkt_wv0;
    wire _2362;
    wire _2364;
    wire _2360;
    wire f_pkt_push0;
    wire _2365;
    wire f_pkt_acc0;
    wire [11:0] _7218;
    wire [11:0] _7220;
    wire [11:0] _302;
    reg [11:0] _1849;
    wire _1855;
    wire _1869;
    wire _1877;
    wire _7221;
    wire _7222;
    wire _303;
    wire _2316;
    wire _2317;
    wire _2318;
    wire _2319;
    wire _2320;
    wire _2322;
    wire _2333;
    wire _4472;
    wire _4474;
    wire _7223;
    wire _7224;
    wire _7225;
    wire _7229;
    wire _7231;
    wire _7233;
    wire _304;
    reg _1839;
    wire _1840;
    wire _1832;
    wire _1835;
    wire _6198;
    wire _7235;
    wire _6194;
    wire _6192;
    wire _6195;
    wire _6196;
    wire _7237;
    wire _305;
    reg _1829;
    wire _1825;
    wire _7245;
    wire _7246;
    wire [4:0] _7241;
    wire _7243;
    wire _7238;
    wire _7240;
    wire _7244;
    wire _7247;
    wire [7:0] _7248;
    wire [7:0] _7249;
    wire [7:0] _306;
    reg [7:0] _1819;
    wire _1820;
    wire _1826;
    wire _1830;
    wire _1836;
    wire _1841;
    wire _1846;
    wire f_pkt_tx_req0;
    wire _1886;
    wire _1887;
    wire _1812;
    wire f_fetch_rd;
    wire _1814;
    wire _1815;
    wire _1816;
    wire _1888;
    wire f_pkt_g1;
    wire _7250;
    wire _7252;
    wire _7254;
    wire _307;
    reg _1916;
    wire _7614;
    wire _308;
    wire _4459;
    wire _4457;
    wire _4458;
    wire _4460;
    wire _4480;
    wire [2:0] _7262;
    wire [5:0] _2634;
    wire _2639;
    wire _2640;
    wire [9:0] _2630;
    wire _2632;
    wire _2633;
    wire _2641;
    wire _2642;
    wire [2:0] _7263;
    wire [2:0] _7264;
    wire [2:0] _7265;
    wire [2:0] _7266;
    wire [2:0] _7256;
    wire [2:0] _7257;
    wire [2:0] _7258;
    wire [2:0] _7259;
    wire [2:0] _7260;
    wire [2:0] _7267;
    wire [2:0] _7269;
    wire [2:0] _309;
    reg [2:0] g_bitpos_0;
    wire _4454;
    wire [7:0] _7289;
    wire [7:0] _7290;
    wire [7:0] _310;
    reg [7:0] g_lim_0;
    wire [15:0] _2626;
    wire _7298;
    wire _7299;
    wire [4:0] _7294;
    wire _7296;
    wire _7291;
    wire _7293;
    wire _7297;
    wire _7300;
    wire [7:0] _7301;
    wire [7:0] _7302;
    wire [7:0] _311;
    reg [7:0] _2620;
    wire _7310;
    wire _7311;
    wire [4:0] _7306;
    wire _7308;
    wire _7303;
    wire _7305;
    wire _7309;
    wire _7312;
    wire [7:0] _7313;
    wire [7:0] _7314;
    wire [7:0] _312;
    reg [7:0] _2617;
    wire [15:0] _2621;
    wire [3:0] _7281;
    wire _7322;
    wire _7323;
    wire [4:0] _7318;
    wire _7320;
    wire _7315;
    wire _7317;
    wire _7321;
    wire _7324;
    wire [7:0] _7325;
    wire [7:0] _7326;
    wire [7:0] _313;
    reg [7:0] _7279;
    wire [3:0] _7280;
    wire _7282;
    wire [3:0] _7283;
    wire [7:0] _7285;
    wire [5:0] _2638;
    wire [7:0] _7275;
    wire [7:0] _7286;
    wire [15:0] _7287;
    wire _7288;
    wire _7360;
    wire _7334;
    wire _7335;
    wire [4:0] _7330;
    wire _7332;
    wire _7327;
    wire _7329;
    wire _7333;
    wire _7336;
    wire [7:0] _7337;
    wire [7:0] _7338;
    wire [7:0] _314;
    reg [7:0] _6111;
    wire [5:0] _6112;
    wire [5:0] _7346;
    wire _7347;
    wire [9:0] _7342;
    wire _7344;
    wire _7340;
    wire _7339;
    wire _7341;
    wire _7345;
    wire _7348;
    wire _7350;
    wire _7351;
    wire _7352;
    wire _7353;
    wire _7354;
    wire _7356;
    wire _7358;
    wire _315;
    reg g_len_cap_0;
    wire _7361;
    wire _7363;
    wire _316;
    reg g_len_known_0;
    wire [15:0] _2627;
    wire [15:0] _7603;
    wire _2607;
    wire _2603;
    wire _2608;
    wire _2629;
    wire [15:0] _7604;
    wire [15:0] _7605;
    wire [15:0] _7606;
    wire [15:0] _7597;
    wire [15:0] _7598;
    wire [15:0] _7599;
    wire _7374;
    wire _7375;
    wire [4:0] _7370;
    wire _7372;
    wire _7367;
    wire _7369;
    wire _7373;
    wire _7376;
    wire [7:0] _7377;
    wire [7:0] _7378;
    wire [7:0] _317;
    reg [7:0] _7366;
    wire [5:0] _7592;
    wire [5:0] _7587;
    wire _5494;
    wire _2651;
    wire _7576;
    wire _7386;
    wire _7387;
    wire [4:0] _7382;
    wire _7384;
    wire _7379;
    wire _7381;
    wire _7385;
    wire _7388;
    wire [7:0] _7389;
    wire [7:0] _7390;
    wire [7:0] _318;
    reg [7:0] _5464;
    wire _7398;
    wire _7399;
    wire [4:0] _7394;
    wire _7396;
    wire _7391;
    wire _7393;
    wire _7397;
    wire _7400;
    wire [7:0] _7401;
    wire [7:0] _7402;
    wire [7:0] _319;
    reg [7:0] _5461;
    wire [15:0] _5465;
    wire _7410;
    wire _7411;
    wire [4:0] _7406;
    wire _7408;
    wire _7403;
    wire _7405;
    wire _7409;
    wire _7412;
    wire [7:0] _7413;
    wire [7:0] _7414;
    wire [7:0] _320;
    reg [7:0] _5456;
    wire _7422;
    wire _7423;
    wire [4:0] _7418;
    wire _7420;
    wire _7415;
    wire _7417;
    wire _7421;
    wire _7424;
    wire [7:0] _7425;
    wire [7:0] _7426;
    wire [7:0] _321;
    reg [7:0] _5453;
    wire [15:0] _5457;
    wire _7428;
    wire _7429;
    wire _7430;
    wire _7432;
    wire _322;
    reg g_prev_0;
    wire _4582;
    wire _7434;
    wire _7435;
    wire _323;
    reg _4578;
    wire _4574;
    wire _2502;
    wire [17:0] _2497;
    wire [18:0] _2491;
    reg [18:0] _2494;
    wire _2495;
    wire _2496;
    wire [18:0] _2498;
    wire [17:0] _2489;
    wire _2487;
    wire _2488;
    wire [18:0] _2490;
    wire _2499;
    wire [17:0] _2484;
    wire _2479;
    wire _2478;
    wire _2480;
    wire [16:0] _2474;
    wire _2467;
    wire [1:0] _2468;
    wire [3:0] _2469;
    wire [7:0] _2470;
    wire [15:0] _2471;
    wire [16:0] _2472;
    wire [16:0] _2465;
    wire [16:0] _2473;
    wire _2458;
    wire _7519;
    wire _7516;
    wire _7517;
    wire _7518;
    wire _2525;
    wire _2526;
    wire [15:0] _2464;
    wire [15:0] _7501;
    wire [15:0] _7502;
    wire [15:0] _7503;
    wire [15:0] _7505;
    wire [15:0] _7506;
    wire [15:0] _7508;
    wire _7484;
    wire [16:0] _7476;
    reg [16:0] _7479;
    wire [16:0] _7470;
    wire [16:0] _7472;
    reg [16:0] _7475;
    wire _7446;
    wire _7447;
    wire [4:0] _7442;
    wire _7444;
    wire _7439;
    wire _7441;
    wire _7445;
    wire _7448;
    wire [7:0] _7449;
    wire [7:0] _7450;
    wire [7:0] _324;
    reg [7:0] _7438;
    wire [8:0] _7488;
    wire [7:0] _7490;
    wire [7:0] _7491;
    wire [7:0] _7492;
    wire [7:0] _7494;
    wire [7:0] _325;
    reg [7:0] _7459;
    wire [8:0] _7487;
    wire [8:0] _7489;
    wire _7495;
    wire _7496;
    wire _7497;
    wire _7499;
    wire _326;
    reg g_extra_0;
    wire [16:0] _7480;
    wire [16:0] _7466;
    wire _7481;
    wire _2528;
    wire _2529;
    wire _7464;
    wire _2522;
    wire _2521;
    wire _2523;
    wire _7463;
    wire _7465;
    wire _7482;
    wire _2415;
    wire _2416;
    wire _2417;
    wire _7485;
    wire _7461;
    wire _7460;
    wire _7462;
    wire _7486;
    wire [15:0] _7510;
    wire _7455;
    wire _7452;
    wire _7451;
    wire _7453;
    wire _7454;
    wire _7456;
    wire [15:0] _7511;
    wire [15:0] _7513;
    wire [15:0] _327;
    reg [15:0] g_ph_0;
    wire _2524;
    wire _2452;
    wire _2451;
    wire _2450;
    wire _2449;
    wire _2448;
    wire _2447;
    wire _2446;
    wire [7:0] _329;
    reg [7:0] _2094;
    wire _2445;
    reg _2453;
    reg _2456;
    wire _2457;
    wire _2476;
    wire _2477;
    wire _2527;
    wire [17:0] _2518;
    wire _2516;
    wire _2517;
    wire [18:0] _2519;
    wire [17:0] _2514;
    wire [14:0] _2505;
    wire [15:0] _2506;
    reg [15:0] _2509;
    wire [18:0] _2511;
    wire _2512;
    wire _2513;
    wire [18:0] _2515;
    wire _2520;
    wire _7514;
    wire _7515;
    wire _7520;
    wire _7521;
    wire _7523;
    wire _330;
    reg g_hoff_0;
    wire _2459;
    wire [16:0] _2475;
    wire [18:0] _2481;
    wire _2482;
    wire _2483;
    wire [18:0] _2485;
    wire [17:0] _2440;
    wire [18:0] _2433;
    wire _7531;
    wire _7532;
    wire [4:0] _7527;
    wire _7529;
    wire _7524;
    wire _7526;
    wire _7530;
    wire _7533;
    wire [7:0] _7534;
    wire [7:0] _7535;
    wire [7:0] _331;
    reg [7:0] _2427;
    wire _7543;
    wire _7544;
    wire [4:0] _7539;
    wire _7541;
    wire _7536;
    wire _7538;
    wire _7542;
    wire _7545;
    wire [7:0] _7546;
    wire [7:0] _7547;
    wire [7:0] _332;
    reg [7:0] _2424;
    wire [15:0] _2428;
    wire [14:0] _2429;
    wire [18:0] _2431;
    wire [18:0] _2434;
    reg [18:0] _2437;
    wire _2438;
    wire _2439;
    wire [18:0] _2441;
    wire _2486;
    wire _2500;
    wire _984;
    wire _2419;
    wire _2418;
    wire _2420;
    wire _2501;
    wire _2503;
    wire _7433;
    wire _7549;
    wire _7551;
    wire _7553;
    wire _333;
    reg _4572;
    wire _4568;
    wire _4569;
    wire _4573;
    wire _4575;
    wire _4579;
    wire _4567;
    wire _4583;
    wire [15:0] _7554;
    wire [15:0] _7555;
    wire [15:0] _7556;
    wire [15:0] _7558;
    wire [15:0] _334;
    reg [15:0] g_sr_0;
    wire [14:0] _5449;
    wire [15:0] _5450;
    wire [15:0] _5458;
    wire [15:0] _5466;
    wire _5468;
    wire _7566;
    wire _7567;
    wire [4:0] _7562;
    wire _7564;
    wire _7559;
    wire _7561;
    wire _7565;
    wire _7568;
    wire [7:0] _7569;
    wire [7:0] _7570;
    wire [7:0] _335;
    reg [7:0] _2637;
    wire _5443;
    wire _5444;
    wire _5445;
    wire _5469;
    wire _7572;
    wire _7573;
    wire _7574;
    wire _7575;
    wire _7577;
    wire _336;
    reg g_hunt_0;
    wire _5492;
    wire _5491;
    wire _5493;
    wire _5495;
    wire _5496;
    wire [5:0] _7588;
    wire _2602;
    wire [5:0] _7589;
    wire [5:0] _7590;
    wire [5:0] _7581;
    wire [5:0] _7582;
    wire [5:0] _7583;
    wire [5:0] _7584;
    wire [5:0] _7585;
    wire [5:0] _7591;
    wire [5:0] _7593;
    wire [5:0] _7595;
    wire [5:0] _337;
    reg [5:0] g_left_0;
    wire _2686;
    wire _2687;
    wire _2681;
    wire _2688;
    wire [15:0] _7600;
    wire [15:0] _7601;
    wire [15:0] _7607;
    wire [15:0] _7609;
    wire [15:0] _338;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _4451;
    wire _4452;
    wire _4455;
    wire _4479;
    wire _4481;
    wire _7610;
    wire _7611;
    wire _7612;
    wire _7616;
    wire _6314;
    wire _7618;
    wire _6327;
    wire _6325;
    wire _6328;
    wire _6329;
    wire _7620;
    wire _339;
    reg _1911;
    wire _7622;
    wire _340;
    wire _2663;
    wire _7630;
    wire _7631;
    wire [4:0] _7626;
    wire _7628;
    wire _7623;
    wire _7625;
    wire _7629;
    wire _7632;
    wire [7:0] _7633;
    wire [7:0] _7634;
    wire [7:0] _341;
    reg [7:0] _1891;
    wire _1892;
    wire _2664;
    wire _2665;
    wire _2666;
    wire _2667;
    wire _2669;
    wire _2680;
    wire [2:0] _7652;
    wire [2:0] _7670;
    wire [2:0] _7672;
    wire [2:0] _342;
    reg [2:0] g_run_0;
    wire _2600;
    wire _7680;
    wire _7681;
    wire [4:0] _7676;
    wire _7678;
    wire _7673;
    wire _7675;
    wire _7679;
    wire _7682;
    wire [7:0] _7683;
    wire [7:0] _7684;
    wire [7:0] _343;
    reg [7:0] _2591;
    wire [1:0] _2592;
    wire _2594;
    wire _2595;
    wire _2601;
    wire _4592;
    wire _7697;
    wire _7686;
    wire _7698;
    wire _7700;
    wire _344;
    reg g_slip_0;
    wire [1:0] _2405;
    wire _2407;
    wire _2403;
    reg _2400;
    wire _2393;
    wire _2392;
    wire _2391;
    wire _2390;
    wire _2389;
    wire _2388;
    wire _2387;
    wire _2386;
    wire _7708;
    wire _7709;
    wire [4:0] _7704;
    wire _7706;
    wire _7701;
    wire _7703;
    wire _7707;
    wire _7710;
    wire [7:0] _7711;
    wire [7:0] _7712;
    wire [7:0] _345;
    reg [7:0] _2384;
    wire [2:0] _2385;
    reg _2394;
    reg _2397;
    wire _2401;
    wire _2402;
    wire _2404;
    wire _2408;
    wire _2409;
    wire _2413;
    wire _2414;
    wire _2553;
    wire _7720;
    wire _7721;
    wire [4:0] _7716;
    wire _7718;
    wire _7713;
    wire _7715;
    wire _7719;
    wire _7722;
    wire [7:0] _7723;
    wire [7:0] _7724;
    wire [7:0] _346;
    reg [7:0] _2378;
    wire _2379;
    wire _2380;
    wire _2375;
    wire _2381;
    wire _2587;
    wire _7732;
    wire _7733;
    wire [4:0] _7728;
    wire _7730;
    wire _7725;
    wire _7727;
    wire _7731;
    wire _7734;
    wire [7:0] _7735;
    wire [7:0] _7736;
    wire [7:0] _347;
    reg [7:0] _1895;
    wire _1896;
    wire _1906;
    wire _2374;
    wire _2588;
    wire [1:0] _7800;
    wire _2659;
    wire [1:0] _7802;
    wire _7579;
    wire [1:0] _7809;
    wire _2650;
    wire [1:0] _7816;
    wire _3436;
    wire _3437;
    wire [1:0] _7818;
    wire [1:0] _348;
    reg [1:0] g_mode;
    wire _1904;
    wire _1907;
    wire [1:0] _7819;
    wire [1:0] _349;
    wire _7827;
    wire _7828;
    wire [4:0] _7823;
    wire _7825;
    wire _7820;
    wire _7822;
    wire _7826;
    wire _7829;
    wire [7:0] _7830;
    wire _4707;
    wire _4708;
    wire [7:0] _7831;
    wire [7:0] _350;
    reg [7:0] _1823;
    wire _1824;
    wire _3460;
    wire _3461;
    wire _3463;
    wire _3465;
    wire _3469;
    wire _3470;
    wire _3473;
    wire [1:0] _7845;
    wire [1:0] _7899;
    wire _2312;
    wire [1:0] _7901;
    wire _6811;
    wire [1:0] _7908;
    wire _2303;
    wire [1:0] _7915;
    wire [2:0] _3375;
    wire [2:0] _3374;
    wire [2:0] _3373;
    wire [2:0] _3372;
    reg [2:0] f_w_tx_pin;
    wire _3368;
    wire _3367;
    wire _3366;
    wire _3365;
    reg _3369;
    wire _7832;
    wire _7833;
    wire [2:0] _7835;
    wire [2:0] f_lane_cmd;
    wire _3477;
    wire _3478;
    wire [1:0] _7917;
    wire [1:0] _352;
    reg [1:0] g_mode_0;
    wire _1834;
    wire _2021;
    wire _2241;
    wire _2256;
    wire _2261;
    wire _2282;
    wire _2295;
    wire g_rx_push_0;
    wire _2307;
    reg g_push_r_0;
    wire _2359;
    wire _4260;
    wire _5803;
    wire _4261;
    wire _5804;
    wire _353;
    wire _5033;
    wire _5035;
    wire _7918;
    wire [5:0] _7924;
    reg [5:0] _7927;
    wire [5:0] _354;
    wire f_tx_empty;
    wire _7934;
    wire _7936;
    wire _7931;
    wire [1:0] _4431;
    wire [1:0] _4429;
    wire [1:0] _4428;
    wire [1:0] _4427;
    wire [1:0] _4426;
    reg [1:0] _4430;
    wire [1:0] f_a_tx_op;
    wire _7929;
    wire _7932;
    wire _7933;
    wire _7937;
    wire _355;
    reg f_tx_last;
    wire _1220;
    wire _1219;
    wire _1221;
    wire _1222;
    wire _1223;
    wire [3:0] _1217;
    reg _1224;
    wire _1225;
    wire [15:0] _1212;
    wire _1214;
    wire [15:0] _1202;
    wire [15:0] _1201;
    wire _1199;
    wire _1200;
    wire [15:0] _1203;
    wire [16:0] _1204;
    wire [16:0] _1205;
    reg [16:0] _1208;
    wire _1209;
    wire _1210;
    wire [15:0] _1194;
    wire _1196;
    wire [16:0] _1187;
    wire [15:0] _1139;
    wire [15:0] _1138;
    wire _1136;
    wire _1137;
    wire [15:0] _1140;
    wire [16:0] _1141;
    wire [16:0] _1188;
    reg [16:0] _1191;
    wire [16:0] _1134;
    wire _1192;
    wire _1193;
    wire _1197;
    wire _1211;
    wire [15:0] _7967;
    wire _7960;
    wire [15:0] _7961;
    wire [15:0] _7957;
    wire _7953;
    wire _7954;
    wire _7955;
    wire [15:0] _7958;
    wire _7950;
    wire _7951;
    wire [15:0] _7962;
    wire _7945;
    wire _7946;
    wire [15:0] _7968;
    wire [15:0] _7970;
    wire [15:0] _356;
    reg [15:0] _528;
    wire _1471;
    wire [2:0] _1473;
    wire _1468;
    wire [2:0] _1470;
    wire _1474;
    wire [2:0] _1475;
    wire _1463;
    wire [2:0] _1465;
    wire _1460;
    wire [2:0] _1462;
    wire _1466;
    wire [2:0] _1467;
    wire _1476;
    wire [2:0] _1477;
    wire _1453;
    wire [2:0] _1455;
    wire _1450;
    wire [2:0] _1452;
    wire _1456;
    wire [2:0] _1457;
    wire _1445;
    wire [2:0] _1447;
    wire [7:0] _1440;
    wire [7:0] _1439;
    wire _1437;
    wire _1438;
    wire [7:0] _1441;
    wire _1442;
    wire [2:0] _1444;
    wire _1448;
    wire [2:0] _1449;
    wire _1458;
    wire [2:0] _1459;
    wire _1478;
    wire [2:0] _1479;
    reg [2:0] f_adjage3;
    wire _1335;
    wire [2:0] _1337;
    wire _1332;
    wire [2:0] _1334;
    wire _1338;
    wire [2:0] _1339;
    wire _1327;
    wire [2:0] _1329;
    wire _1324;
    wire [2:0] _1326;
    wire _1330;
    wire [2:0] _1331;
    wire _1340;
    wire [2:0] _1341;
    wire _1317;
    wire [2:0] _1319;
    wire _1314;
    wire [2:0] _1316;
    wire _1320;
    wire [2:0] _1321;
    wire _1309;
    wire [2:0] _1311;
    wire [7:0] _1304;
    wire _7973;
    wire [127:0] _7974;
    wire _7971;
    wire [127:0] _7975;
    wire [127:0] _357;
    reg [127:0] _484;
    wire [7:0] _1303;
    wire _1301;
    wire _1302;
    wire [7:0] _1305;
    wire _1306;
    wire [2:0] _1308;
    wire _1312;
    wire [2:0] _1313;
    wire _1322;
    wire [2:0] _1323;
    wire _1342;
    wire [2:0] _1343;
    reg [2:0] f_adjage2;
    wire _1178;
    wire [2:0] _1180;
    wire _1175;
    wire [2:0] _1177;
    wire _1181;
    wire [2:0] _1182;
    wire _1170;
    wire [2:0] _1172;
    wire _1167;
    wire [2:0] _1169;
    wire _1173;
    wire [2:0] _1174;
    wire _1183;
    wire [2:0] _1184;
    wire _1160;
    wire [2:0] _1162;
    wire _1157;
    wire [2:0] _1159;
    wire _1163;
    wire [2:0] _1164;
    wire _1152;
    wire [2:0] _1154;
    wire [7:0] _1147;
    wire _7978;
    wire [127:0] _7979;
    wire _7976;
    wire [127:0] _7980;
    wire [127:0] _358;
    reg [127:0] _487;
    wire [7:0] _1146;
    wire _1144;
    wire _1145;
    wire [7:0] _1148;
    wire _1149;
    wire [2:0] _1151;
    wire _1155;
    wire [2:0] _1156;
    wire _1165;
    wire [2:0] _1166;
    wire _1185;
    wire [2:0] _1186;
    reg [2:0] f_adjage1;
    wire [2:0] _844;
    wire [2:0] _841;
    wire [2:0] _838;
    wire _7982;
    wire [2:0] _7984;
    wire _7981;
    wire [2:0] _7985;
    wire [2:0] _359;
    reg [2:0] f_tage0;
    wire _833;
    wire _834;
    wire _828;
    wire _835;
    wire _836;
    wire [2:0] _839;
    wire _825;
    wire _826;
    wire _824;
    wire _827;
    wire [2:0] _842;
    wire _821;
    wire _820;
    wire _822;
    wire _823;
    wire [2:0] _845;
    wire _817;
    wire _818;
    wire [2:0] _846;
    wire _815;
    wire [2:0] _847;
    wire [2:0] _811;
    wire [2:0] _808;
    wire [2:0] _805;
    wire _7987;
    wire [2:0] _7989;
    wire _7986;
    wire [2:0] _7990;
    wire [2:0] _360;
    reg [2:0] f_tage1;
    wire _800;
    wire _801;
    wire _795;
    wire _802;
    wire _803;
    wire [2:0] _806;
    wire _792;
    wire _793;
    wire _791;
    wire _794;
    wire [2:0] _809;
    wire _788;
    wire _787;
    wire _789;
    wire _790;
    wire [2:0] _812;
    wire _784;
    wire _785;
    wire [2:0] _813;
    wire _782;
    wire [2:0] _814;
    wire _848;
    wire [2:0] _849;
    wire [2:0] _776;
    wire [2:0] _773;
    wire [2:0] _770;
    wire _7992;
    wire [2:0] _7994;
    wire _7991;
    wire [2:0] _7995;
    wire [2:0] _361;
    reg [2:0] f_tage2;
    wire _765;
    wire _766;
    wire _760;
    wire _767;
    wire _768;
    wire [2:0] _771;
    wire _757;
    wire _758;
    wire _756;
    wire _759;
    wire [2:0] _774;
    wire _753;
    wire _752;
    wire _754;
    wire _755;
    wire [2:0] _777;
    wire _749;
    wire _750;
    wire [2:0] _778;
    wire _747;
    wire [2:0] _779;
    wire [2:0] _743;
    wire [2:0] _740;
    wire [2:0] _737;
    wire _7997;
    wire [2:0] _7999;
    wire _7996;
    wire [2:0] _8000;
    wire [2:0] _362;
    reg [2:0] f_tage3;
    wire _732;
    wire _733;
    wire _727;
    wire _734;
    wire _735;
    wire [2:0] _738;
    wire _724;
    wire _725;
    wire _723;
    wire _726;
    wire [2:0] _741;
    wire _720;
    wire _719;
    wire _721;
    wire _722;
    wire [2:0] _744;
    wire _716;
    wire _717;
    wire [2:0] _745;
    wire _714;
    wire [2:0] _746;
    wire _780;
    wire [2:0] _781;
    wire _850;
    wire [2:0] _851;
    wire [2:0] _706;
    wire [2:0] _703;
    wire [2:0] _700;
    wire _8002;
    wire [2:0] _8004;
    wire _8001;
    wire [2:0] _8005;
    wire [2:0] _363;
    reg [2:0] f_tage4;
    wire _695;
    wire _696;
    wire _690;
    wire _697;
    wire _698;
    wire [2:0] _701;
    wire _687;
    wire _688;
    wire _686;
    wire _689;
    wire [2:0] _704;
    wire _683;
    wire _682;
    wire _684;
    wire _685;
    wire [2:0] _707;
    wire _679;
    wire _680;
    wire [2:0] _708;
    wire _677;
    wire [2:0] _709;
    wire [2:0] _673;
    wire [2:0] _670;
    wire [2:0] _667;
    wire _8007;
    wire [2:0] _8009;
    wire _8006;
    wire [2:0] _8010;
    wire [2:0] _364;
    reg [2:0] f_tage5;
    wire _662;
    wire _663;
    wire _657;
    wire _664;
    wire _665;
    wire [2:0] _668;
    wire _654;
    wire _655;
    wire _653;
    wire _656;
    wire [2:0] _671;
    wire _650;
    wire _649;
    wire _651;
    wire _652;
    wire [2:0] _674;
    wire _646;
    wire _647;
    wire [2:0] _675;
    wire _644;
    wire [2:0] _676;
    wire _710;
    wire [2:0] _711;
    wire [2:0] _638;
    wire [2:0] _635;
    wire [2:0] _632;
    wire _8012;
    wire [2:0] _8014;
    wire _8011;
    wire [2:0] _8015;
    wire [2:0] _365;
    reg [2:0] f_tage6;
    wire _627;
    wire _628;
    wire _622;
    wire _629;
    wire _630;
    wire [2:0] _633;
    wire _619;
    wire _620;
    wire _618;
    wire _621;
    wire [2:0] _636;
    wire _615;
    wire _614;
    wire _616;
    wire _617;
    wire [2:0] _639;
    wire _611;
    wire _612;
    wire [2:0] _640;
    wire _609;
    wire [2:0] _641;
    wire [2:0] _605;
    wire [2:0] _602;
    wire [2:0] _599;
    wire _8017;
    wire [2:0] _8019;
    wire _8016;
    wire [2:0] _8020;
    wire [2:0] _366;
    reg [2:0] f_tage7;
    wire _582;
    wire _583;
    wire _577;
    wire _584;
    wire _597;
    wire [2:0] _600;
    wire _574;
    wire _575;
    wire _573;
    wire _576;
    wire [2:0] _603;
    wire _570;
    wire _569;
    wire _571;
    wire _572;
    wire [2:0] _606;
    wire _555;
    wire _556;
    wire [2:0] _607;
    wire [7:0] _551;
    wire _8023;
    wire [127:0] _8024;
    wire _8021;
    wire [127:0] _8025;
    wire [127:0] _367;
    reg [127:0] _490;
    wire [7:0] _550;
    wire _548;
    wire _549;
    wire [7:0] _552;
    wire _553;
    wire [2:0] _608;
    wire _642;
    wire [2:0] _643;
    wire _712;
    wire [2:0] _713;
    wire _852;
    wire [2:0] _853;
    reg [2:0] f_adjage0;
    reg [2:0] _7964;
    wire [2:0] _7966;
    wire [15:0] _8051;
    wire _8047;
    wire [15:0] _8048;
    wire [15:0] _8044;
    wire _8040;
    wire _8041;
    wire [8:0] _594;
    wire _595;
    wire [5:0] _591;
    wire _593;
    wire [8:0] _8026;
    wire [8:0] _8027;
    wire [8:0] _8029;
    wire [8:0] _368;
    reg [8:0] _587;
    wire [2:0] _588;
    wire _590;
    reg f_tick;
    wire _8042;
    wire [15:0] _8045;
    wire [2:0] _8031;
    wire [2:0] _8032;
    wire [2:0] _8034;
    wire [2:0] _369;
    reg [2:0] f_ent_rst;
    wire _8037;
    wire [1:0] _564;
    wire _566;
    wire _567;
    wire _561;
    wire _558;
    wire _559;
    wire _562;
    wire f_pre_fix;
    wire _8038;
    wire [15:0] _8049;
    wire _8035;
    wire _8036;
    wire [15:0] _8052;
    wire [15:0] _8054;
    wire [15:0] _370;
    reg [15:0] _525;
    wire [1:0] _1130;
    reg [15:0] _1131;
    wire _1133;
    wire _1215;
    wire [1:0] _508;
    wire [3:0] _509;
    wire [7:0] _510;
    wire [111:0] _1098;
    wire [7:0] f_chgmask3;
    wire [111:0] _1092;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8061;
    wire [7:0] _8062;
    wire [7:0] _8063;
    wire [7:0] f_watch;
    wire [7:0] _8058;
    wire [7:0] _8059;
    wire [7:0] _8064;
    wire _8055;
    wire _8056;
    wire [7:0] _8065;
    reg [7:0] _8068;
    wire [7:0] f_kept;
    wire [7:0] _511;
    reg [7:0] _443;
    wire [7:0] f_chg_now;
    wire _8070;
    wire [7:0] _8072;
    wire _8069;
    wire [7:0] _8073;
    wire [7:0] _8075;
    wire [7:0] _372;
    reg [7:0] f_changed;
    wire [7:0] _507;
    wire [7:0] f_changed_all;
    wire [7:0] _1124;
    wire _1126;
    wire _1127;
    wire [7:0] f_chgmask1;
    wire _1123;
    wire _1128;
    wire [7:0] _1117;
    wire [7:0] _1115;
    wire [7:0] _374;
    reg [7:0] _437;
    reg [7:0] f_pins_s;
    wire [7:0] _1116;
    wire [7:0] _1118;
    wire _1120;
    wire [111:0] _1086;
    wire f_valid1;
    wire _1121;
    wire _1129;
    wire _1216;
    wire _1226;
    wire _1265;
    wire _1266;
    wire _1270;
    wire f_fire1;
    wire [1:0] _1433;
    wire [1:0] f_winner;
    reg [2:0] _7942;
    wire [2:0] f_a_rst;
    wire _8076;
    wire _3339;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _8077;
    wire [15:0] _8093;
    wire [15:0] _8095;
    wire [15:0] _375;
    reg [15:0] f_clk0;
    wire [1:0] _2952;
    reg [15:0] _2953;
    wire [15:0] _2951;
    wire _2954;
    wire [63:0] _563;
    wire _2949;
    wire _2947;
    wire _2948;
    wire _2950;
    wire _2955;
    wire _2960;
    wire _2982;
    wire f_viol_now;
    wire [2:0] _8101;
    wire [2:0] _8104;
    wire _8097;
    wire [2:0] _8105;
    wire _8096;
    wire [2:0] _8108;
    wire [2:0] _8110;
    wire [2:0] _376;
    reg [2:0] f_beat;
    wire _8113;
    wire [127:0] _8114;
    wire _8111;
    wire [127:0] _8115;
    wire [127:0] _377;
    reg [127:0] _481;
    wire [511:0] f_rec;
    wire [111:0] _492;
    wire f_valid0;
    wire _500;
    wire _518;
    wire _883;
    wire _1024;
    wire _1071;
    wire f_in_eval;
    wire _1072;
    wire _1081;
    wire f_fire0;
    wire _1523;
    wire _1524;
    wire _1634;
    wire [1:0] _8397;
    wire _8382;
    wire [1:0] _8384;
    wire _8380;
    wire [1:0] _8398;
    wire _8379;
    wire [1:0] _8401;
    wire _8118;
    wire _8117;
    wire _8119;
    wire _8120;
    wire _378;
    reg _3337;
    wire [1:0] _8403;
    wire _8122;
    wire [7:0] _8123;
    wire [7:0] _8124;
    wire [7:0] _379;
    reg [7:0] _1637;
    wire _1638;
    wire [7:0] _8137;
    wire [7:0] _8138;
    wire [3:0] _8133;
    wire _8135;
    wire _8130;
    wire _8131;
    wire _8128;
    wire _8126;
    wire _8127;
    wire _8129;
    wire _8132;
    wire _8136;
    wire [7:0] _8139;
    wire [7:0] _380;
    reg [7:0] _467;
    wire _3331;
    wire _3332;
    wire _3333;
    wire [5:0] _8142;
    wire [3:0] _8140;
    wire _8141;
    wire [5:0] _8143;
    wire [5:0] _8144;
    wire [5:0] _381;
    reg [5:0] _3326;
    wire [6:0] _3327;
    wire _3328;
    wire [5:0] _8147;
    wire _8146;
    wire [5:0] _8148;
    wire [5:0] _8149;
    wire [5:0] _382;
    reg [5:0] _3321;
    wire gnd;
    wire [6:0] _3322;
    wire _3323;
    wire _3329;
    wire [7:0] _8156;
    wire [7:0] _8157;
    wire [7:0] _383;
    reg [7:0] _8152;
    wire [7:0] _8164;
    wire [7:0] _8165;
    wire [7:0] _384;
    reg [7:0] _8160;
    wire [7:0] _8172;
    wire [7:0] _8173;
    wire [7:0] _385;
    reg [7:0] _8168;
    wire [7:0] _8180;
    wire [7:0] _8181;
    wire [7:0] _386;
    reg [7:0] _8176;
    wire [31:0] _8368;
    wire [31:0] _8366;
    wire [31:0] _8296;
    wire [30:0] _8294;
    wire [31:0] _8295;
    wire [31:0] _8297;
    wire [30:0] _8291;
    wire [31:0] _8292;
    wire [30:0] _8284;
    wire [31:0] _8285;
    wire [31:0] _8287;
    wire [30:0] _8281;
    wire [31:0] _8282;
    wire [30:0] _8274;
    wire [31:0] _8275;
    wire [31:0] _8277;
    wire [30:0] _8271;
    wire [31:0] _8272;
    wire [30:0] _8264;
    wire [31:0] _8265;
    wire [31:0] _8267;
    wire [30:0] _8261;
    wire [31:0] _8262;
    wire [30:0] _8254;
    wire [31:0] _8255;
    wire [31:0] _8257;
    wire [30:0] _8251;
    wire [31:0] _8252;
    wire [30:0] _8244;
    wire [31:0] _8245;
    wire [31:0] _8247;
    wire [30:0] _8241;
    wire [31:0] _8242;
    wire [30:0] _8234;
    wire [31:0] _8235;
    wire [31:0] _8237;
    wire [30:0] _8231;
    wire [31:0] _8232;
    wire [30:0] _8224;
    wire [31:0] _8225;
    wire [31:0] _8227;
    wire [30:0] _8221;
    wire [31:0] _8222;
    wire [7:0] _8215;
    wire [7:0] _8214;
    wire [7:0] _8213;
    wire [7:0] _8212;
    wire [7:0] _8211;
    wire [7:0] _8210;
    wire [7:0] _8209;
    wire [7:0] _8208;
    wire [7:0] _8207;
    wire [7:0] _8206;
    wire [7:0] _8205;
    wire [7:0] _8204;
    wire [7:0] _8203;
    wire [7:0] _8202;
    wire [7:0] _8201;
    wire [127:0] _388;
    wire [7:0] _8200;
    wire [3:0] _8197;
    wire [3:0] _8199;
    reg [7:0] _8216;
    wire [31:0] _8217;
    wire _8194;
    wire _8195;
    wire [31:0] _8299;
    wire [31:0] _8192;
    wire [31:0] _8300;
    wire [31:0] _389;
    reg [31:0] _8190;
    wire [31:0] _8218;
    wire _8219;
    wire [31:0] _8228;
    wire _8229;
    wire [31:0] _8238;
    wire _8239;
    wire [31:0] _8248;
    wire _8249;
    wire [31:0] _8258;
    wire _8259;
    wire [31:0] _8268;
    wire _8269;
    wire [31:0] _8278;
    wire _8279;
    wire [31:0] _8288;
    wire _8289;
    wire [31:0] _8298;
    wire [31:0] _8367;
    wire f_sw_match;
    wire _8370;
    wire _8372;
    wire _1809;
    wire _1808;
    wire f_store_we;
    wire _8360;
    wire _8361;
    wire _8363;
    wire _8365;
    wire [6:0] _1870;
    wire _8313;
    wire [6:0] _8307;
    wire [6:0] _8308;
    wire [6:0] _8309;
    wire [6:0] _390;
    reg [6:0] _8303;
    wire _8311;
    wire _8314;
    wire [6:0] _8316;
    wire [6:0] _8317;
    wire [6:0] _391;
    reg [6:0] _1872;
    wire [12:0] _1874;
    wire [12:0] _8320;
    wire [12:0] _8321;
    wire [12:0] _8319;
    wire [12:0] _8322;
    wire [12:0] _392;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8356;
    wire [3:0] _8304;
    wire _8306;
    wire _8325;
    wire _8326;
    wire _393;
    reg _4627;
    wire f_spec_we;
    wire [3:0] _8153;
    wire _8155;
    wire _8329;
    wire [3:0] _8162;
    wire [3:0] _8161;
    wire _8163;
    wire _8331;
    wire [3:0] _8170;
    wire [3:0] _8169;
    wire _8171;
    wire _8333;
    wire [3:0] _8178;
    wire [3:0] _8177;
    wire _8179;
    wire _8335;
    wire _4501;
    wire _4498;
    wire _4499;
    wire _4496;
    wire _4497;
    wire _4500;
    wire _4502;
    wire _8336;
    wire _394;
    reg _8350;
    wire _2012;
    wire _2013;
    wire _8339;
    wire _395;
    reg _1807;
    wire _8347;
    wire _8351;
    wire _8352;
    wire _8353;
    wire _8358;
    wire _8186;
    wire _8342;
    wire _8341;
    wire _8343;
    wire _8344;
    wire _396;
    reg _8184;
    wire _8185;
    wire _8187;
    wire _8346;
    wire _8359;
    wire _397;
    reg f_sweeping;
    wire _8373;
    wire _398;
    reg f_image_valid;
    wire _8376;
    wire [3:0] _4399;
    wire _8375;
    wire _8377;
    wire _4395;
    wire _4396;
    wire _4392;
    wire _4393;
    wire _4390;
    wire _1688;
    wire _1683;
    wire _1689;
    wire _4391;
    wire _4394;
    wire _4397;
    wire _8378;
    wire _399;
    reg _3314;
    wire _3318;
    wire _3330;
    wire _3334;
    wire [1:0] _8405;
    wire [1:0] _400;
    reg [1:0] _425;
    wire _427;
    wire _2942;
    wire _401;
    wire [7:0] _8472;
    wire [3:0] _8469;
    reg [7:0] _8486;
    wire _8468;
    wire [7:0] _8504;
    wire _8467;
    wire [7:0] _8524;
    wire _8465;
    wire [12:0] _8424;
    wire [15:0] _8426;
    wire [15:0] _8423;
    wire [2:0] _8418;
    wire _8420;
    wire _8417;
    wire _8421;
    wire [15:0] _8427;
    wire [7:0] _8413;
    wire [15:0] _8414;
    wire [7:0] _8410;
    wire [15:0] _8411;
    wire _8409;
    wire [15:0] _8412;
    wire _8407;
    wire [15:0] _8415;
    wire [15:0] _8428;
    wire [15:0] _8429;
    wire [15:0] _402;
    reg [15:0] _1787;
    wire _8464;
    wire _8466;
    wire [7:0] _8553;
    wire [2:0] _1690;
    reg [7:0] _8577;
    wire _404;
    reg _1702;
    reg _1705;
    wire [6:0] _8430;
    wire [6:0] _8431;
    wire [6:0] _405;
    reg [6:0] _1699;
    wire [7:0] _1706;
    wire _8437;
    wire [7:0] _8438;
    wire [7:0] _8439;
    wire [7:0] _8441;
    wire [7:0] _406;
    reg [7:0] _1686;
    wire _1687;
    wire [1:0] _8446;
    wire _8443;
    wire _8444;
    wire [1:0] _8447;
    wire _1676;
    wire _1677;
    wire [1:0] _8448;
    wire [1:0] _8450;
    wire [1:0] _407;
    reg [1:0] _1680;
    wire _1682;
    wire _8462;
    wire [7:0] _8578;
    wire [6:0] _8459;
    wire [7:0] _8461;
    wire [2:0] _8452;
    wire _1670;
    wire _1666;
    wire _1671;
    wire [2:0] _8453;
    wire [2:0] _8455;
    wire [2:0] _408;
    reg [2:0] _1674;
    wire _4610;
    wire [7:0] _8579;
    reg _1669;
    wire _410;
    reg _1662;
    reg _1665;
    wire _4603;
    wire _4604;
    wire _4605;
    wire [7:0] _8580;
    wire _8434;
    reg _8433;
    wire _8435;
    wire [7:0] _8584;
    wire [7:0] _411;
    reg [7:0] _8458;
    wire _8585;
    wire vdd;
    wire _413;
    wire _415;
    wire _417;
    reg _1656;
    reg _1658;
    wire _1659;
    wire _8586;
    assign _472 = 24'b000000000000000000000000;
    assign _475 = f_tr_first ? _472 : f_tr_gap;
    assign _476 = _470 ? _475 : _473;
    assign _1 = _476;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _473 <= _472;
        else
            _473 <= _1;
    end
    assign _1755 = { _473,
                     _443 };
    assign _1749 = _44[11:0];
    assign _1746 = _1739 < _1736;
    assign _1747 = _1721 & _1746;
    assign _1748 = _1747 ? _1736 : _1739;
    assign _1750 = _1748 < _1749;
    assign _1751 = _1750 ? _1749 : _1748;
    assign _1752 = _1732 ? _1748 : _1751;
    assign _1738 = 12'b000000000000;
    assign _1516 = 12'b111111111111;
    assign _1513 = _1511[11:0];
    assign _1510 = 13'b0000000000000;
    assign _1507 = 10'b0000000000;
    assign _1508 = { _1507,
                     _1504 };
    assign _1509 = _1500 - _1508;
    assign _1503 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1483 = f_adjage0;
        1:
            _1483 = f_adjage1;
        2:
            _1483 = f_adjage2;
        default:
            _1483 = f_adjage3;
        endcase
    end
    assign _2 = _1483;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1504 <= _1503;
        else
            _1504 <= _2;
    end
    assign _1505 = { _1507,
                     _1504 };
    assign _1490 = 13'b1111111111111;
    assign _1489 = _1487[12:0];
    assign _1484 = 16'b0001111111111111;
    assign _1488 = _1484 < _1487;
    assign _1491 = _1488 ? _1490 : _1489;
    assign _3 = _1491;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1500 <= _1510;
        else
            _1500 <= _3;
    end
    assign _1506 = _1500 < _1505;
    assign _1511 = _1506 ? _1510 : _1509;
    assign _1497 = 13'b0111111111111;
    assign _1512 = _1497 < _1511;
    assign _1515 = _1512 ? _1516 : _1513;
    assign _1495 = 1'b0;
    assign _1492 = 16'b1111111111111111;
    assign _1493 = _1487 == _1492;
    assign _4 = _1493;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1496 <= _1495;
        else
            _1496 <= _4;
    end
    assign _1517 = _1496 ? _1516 : _1515;
    assign _5 = _1517;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1739 <= _1738;
        else
            _1739 <= _5;
    end
    assign _1520 = _1487[11:0];
    always @* begin
        case (f_winner)
        0:
            _1486 = _519;
        1:
            _1486 = _1130;
        2:
            _1486 = _1287;
        default:
            _1486 = _1485;
        endcase
    end
    always @* begin
        case (_1486)
        0:
            _1487 = f_clk0;
        1:
            _1487 = _525;
        2:
            _1487 = _528;
        default:
            _1487 = _528;
        endcase
    end
    assign _1518 = 16'b0000111111111111;
    assign _1519 = _1518 < _1487;
    assign _1522 = _1519 ? _1516 : _1520;
    assign _6 = _1522;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1736 <= _1738;
        else
            _1736 <= _6;
    end
    assign _1740 = _1736 < _1739;
    assign _1741 = _1721 & _1740;
    assign _1742 = _1741 ? _1736 : _1739;
    assign _1733 = _44[23:12];
    assign _1743 = _1733 < _1742;
    assign _1744 = _1743 ? _1733 : _1742;
    assign _1731 = 8'b00000000;
    assign _1732 = _1716 == _1731;
    assign _1745 = _1732 ? _1742 : _1744;
    assign _1729 = 8'b11111111;
    assign _1728 = _1726[7:0];
    assign _1723 = 2'b10;
    assign _1722 = 2'b01;
    assign _1653 = _1649 == _1652;
    assign _1645 = _1641 & _1644;
    assign _1654 = _1645 & _1653;
    assign _7 = _1654;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1721 <= _1495;
        else
            _1721 <= _7;
    end
    assign _1724 = _1721 ? _1723 : _1722;
    assign _1718 = 7'b0000000;
    assign _1725 = { _1718,
                     _1724 };
    assign _1716 = _44[31:24];
    assign _1717 = { gnd,
                     _1716 };
    assign _1726 = _1717 + _1725;
    assign _1727 = _1726[8:8];
    assign _1730 = _1727 ? _1729 : _1728;
    assign _1753 = { _1730,
                     _1745,
                     _1752 };
    assign _1695 = 32'b00000000000000000000000000000000;
    assign _1707 = _1696[31:8];
    assign _1708 = { _1706,
                     _1707 };
    assign _1709 = _1693 ? _1708 : _1696;
    assign _8 = _1709;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1696 <= _1695;
        else
            _1696 <= _8;
    end
    assign _1754 = _1715 ? _1753 : _1696;
    assign _1756 = f_tw_v ? _1755 : _1754;
    assign _1772 = _1715 | f_host_cov_we;
    assign _1773 = _1772 | f_tw_v;
    assign _1777 = ~ f_tw_v;
    assign _1770 = ~ f_sweeping;
    assign _1765 = ~ f_tw_v;
    assign _1763 = ~ _1644;
    assign _1761 = ~ _1715;
    assign _1760 = _1759 & _427;
    assign _1762 = _1760 & _1761;
    assign _1764 = _1762 & _1763;
    assign _1766 = _1764 & _1765;
    assign f_host_cov_we = _1766 & _1770;
    assign _1775 = ~ f_host_cov_we;
    assign _1774 = ~ _1715;
    assign _1776 = _1774 & _1775;
    assign _1778 = _1776 & _1777;
    assign _12 = _1781;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1803 <= _1731;
        else
            _1803 <= _12;
    end
    assign _13 = _1652;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1799 <= _1731;
        else
            _1799 <= _13;
    end
    assign _1791 = _1787[9:2];
    assign _1792 = _1790 ? _1791 : _1784;
    assign _1793 = _1693 ? _1792 : _1784;
    assign _14 = _1793;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1784 <= _1731;
        else
            _1784 <= _14;
    end
    assign _1794 = _1787[9:2];
    assign _1795 = _1759 ? _1784 : _1794;
    assign _1796 = _1644 ? _1652 : _1795;
    assign _1800 = _1715 ? _1799 : _1796;
    assign _1804 = f_tw_v ? _1803 : _1800;
    assign _2009 = _2001 & _1999;
    assign _2008 = _2001 & _1997;
    assign _2007 = _2001 & _1995;
    assign _2006 = _2001 & _1993;
    assign _2005 = _2001 & _1990;
    assign _2004 = _2001 & _1987;
    assign _2003 = _2001 & _1983;
    assign _2001 = ~ _1974;
    assign _2002 = _2001 & _1979;
    assign _1999 = _1992 & _1989;
    assign _2000 = _1974 & _1999;
    assign _1997 = _1992 & _1986;
    assign _1998 = _1974 & _1997;
    assign _1995 = _1992 & _1982;
    assign _1996 = _1974 & _1995;
    assign _1992 = ~ _1975;
    assign _1993 = _1992 & _1978;
    assign _1994 = _1974 & _1993;
    assign _1989 = _1985 & _1981;
    assign _1990 = _1975 & _1989;
    assign _1991 = _1974 & _1990;
    assign _1985 = ~ _1976;
    assign _1986 = _1985 & _1977;
    assign _1987 = _1975 & _1986;
    assign _1988 = _1974 & _1987;
    assign _1981 = ~ _1977;
    assign _1982 = _1976 & _1981;
    assign _1983 = _1975 & _1982;
    assign _1984 = _1974 & _1983;
    assign _1977 = _1973[0:0];
    assign _1976 = _1973[1:1];
    assign _1978 = _1976 & _1977;
    assign _1975 = _1973[2:2];
    assign _1979 = _1975 & _1978;
    assign _1972 = _1971[3:0];
    assign _1968 = _1967[3:0];
    assign _1973 = f_store_we ? _1972 : _1968;
    assign _1974 = _1973[3:3];
    assign _1980 = _1974 & _1979;
    assign _2010 = { _1980,
                     _1984,
                     _1988,
                     _1991,
                     _1994,
                     _1996,
                     _1998,
                     _2000,
                     _2002,
                     _2003,
                     _2004,
                     _2005,
                     _2006,
                     _2007,
                     _2008,
                     _2009 };
    assign _2017 = _2013 ? _1706 : _2016;
    assign _17 = _2017;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2016 <= _1731;
        else
            _2016 <= _17;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2370 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _2370;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pkt_wd0 <= _1731;
        else
            f_pkt_wd0 <= _19;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2717 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _2717;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pkt_wd1 <= _1731;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2724 = _2720 ? _1706 : _2723;
    assign _22 = _2724;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2723 <= _1731;
        else
            _2723 <= _22;
    end
    assign _2746 = _2742 ? _2723 : _2745;
    assign _23 = _2746;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2745 <= _1731;
        else
            _2745 <= _23;
    end
    assign _2747 = f_pkt_g1 ? f_pkt_wd1 : _2745;
    assign _2748 = f_pkt_g0 ? f_pkt_wd0 : _2747;
    assign _2749 = f_store_we ? _2016 : _2748;
    assign _2750 = { _2749,
                     _2749 };
    assign _2751 = { _2750,
                     _2750 };
    assign _2752 = { _2751,
                     _2751 };
    assign _2753 = { _2752,
                     _2752 };
    assign _2772 = f_store_we | _2771;
    assign _2770 = f_pkt_gh & _2769;
    assign _2755 = f_pkt_g1 & _1950;
    assign _2754 = f_pkt_g0 & _1883;
    assign _2756 = _2754 | _2755;
    assign _2771 = _2756 | _2770;
    assign _2776 = ~ _2771;
    assign _2774 = f_pkt_g0 | f_pkt_g1;
    assign _2775 = _2774 | f_pkt_gh;
    assign _2777 = _2775 & _2776;
    assign _2773 = f_fetch_rd | f_sweeping;
    assign _2778 = _2773 | _2777;
    assign _2789 = f_beat[1:0];
    assign _2790 = { _1648,
                     _2789 };
    assign _2787 = f_sw_cnt[11:4];
    assign _2779 = _1787[11:0];
    assign _2780 = _2013 ? _2779 : _1971;
    assign _27 = _2780;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1971 <= _1738;
        else
            _1971 <= _27;
    end
    assign _2782 = _1971[11:4];
    assign _2781 = _1967[11:4];
    assign _2783 = f_store_we ? _2782 : _2781;
    assign _2788 = f_sweeping ? _2787 : _2783;
    assign _2791 = f_fetch_rd ? _2790 : _2788;
    assign _2925 = _2797 & _2924;
    assign _2926 = ~ _2925;
    assign _2927 = f_poe & _2926;
    assign _2928 = ~ _2797;
    assign _2929 = _2924 & _2928;
    assign _2980 = { _2973,
                     _2976,
                     _2979 };
    assign _2946 = { _2939,
                     _2941,
                     _2942,
                     _2945 };
    assign _2932 = _1648[5:4];
    assign _2936 = { _2932,
                     _2935 };
    assign _2931 = _1648[3:0];
    assign _2930 = _1637[5:4];
    always @* begin
        case (_2930)
        0:
            _2981 = _2931;
        1:
            _2981 = _2936;
        2:
            _2981 = _2946;
        default:
            _2981 = _2980;
        endcase
    end
    assign _8582 = ~ _135;
    assign _8581 = ~ _136;
    assign _8583 = { _401,
                     _146,
                     _144,
                     _137,
                     _8581,
                     _8582,
                     _134,
                     _133 };
    assign _3042 = _3018 ? _3041 : _3021;
    assign _35 = _3042;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3021 <= _1731;
        else
            _3021 <= _35;
    end
    assign _36 = _3021;
    assign _8576 = _6245 ? _1731 : _36;
    assign _3257 = 5'b11111;
    assign _3258 = _37 == _3257;
    assign _3259 = _3046 & _3258;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3260 <= _1731;
        else
            if (_3259)
                _3260 <= _248;
    end
    assign _3251 = 5'b11110;
    assign _3252 = _37 == _3251;
    assign _3253 = _3046 & _3252;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3254 <= _1731;
        else
            if (_3253)
                _3254 <= _248;
    end
    assign _3245 = 5'b11101;
    assign _3246 = _37 == _3245;
    assign _3247 = _3046 & _3246;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3248 <= _1731;
        else
            if (_3247)
                _3248 <= _248;
    end
    assign _3239 = 5'b11100;
    assign _3240 = _37 == _3239;
    assign _3241 = _3046 & _3240;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3242 <= _1731;
        else
            if (_3241)
                _3242 <= _248;
    end
    assign _3233 = 5'b11011;
    assign _3234 = _37 == _3233;
    assign _3235 = _3046 & _3234;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3236 <= _1731;
        else
            if (_3235)
                _3236 <= _248;
    end
    assign _3227 = 5'b11010;
    assign _3228 = _37 == _3227;
    assign _3229 = _3046 & _3228;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3230 <= _1731;
        else
            if (_3229)
                _3230 <= _248;
    end
    assign _3221 = 5'b11001;
    assign _3222 = _37 == _3221;
    assign _3223 = _3046 & _3222;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3224 <= _1731;
        else
            if (_3223)
                _3224 <= _248;
    end
    assign _3215 = 5'b11000;
    assign _3216 = _37 == _3215;
    assign _3217 = _3046 & _3216;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3218 <= _1731;
        else
            if (_3217)
                _3218 <= _248;
    end
    assign _3209 = 5'b10111;
    assign _3210 = _37 == _3209;
    assign _3211 = _3046 & _3210;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3212 <= _1731;
        else
            if (_3211)
                _3212 <= _248;
    end
    assign _3203 = 5'b10110;
    assign _3204 = _37 == _3203;
    assign _3205 = _3046 & _3204;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3206 <= _1731;
        else
            if (_3205)
                _3206 <= _248;
    end
    assign _3197 = 5'b10101;
    assign _3198 = _37 == _3197;
    assign _3199 = _3046 & _3198;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3200 <= _1731;
        else
            if (_3199)
                _3200 <= _248;
    end
    assign _3191 = 5'b10100;
    assign _3192 = _37 == _3191;
    assign _3193 = _3046 & _3192;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3194 <= _1731;
        else
            if (_3193)
                _3194 <= _248;
    end
    assign _3185 = 5'b10011;
    assign _3186 = _37 == _3185;
    assign _3187 = _3046 & _3186;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3188 <= _1731;
        else
            if (_3187)
                _3188 <= _248;
    end
    assign _3179 = 5'b10010;
    assign _3180 = _37 == _3179;
    assign _3181 = _3046 & _3180;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3182 <= _1731;
        else
            if (_3181)
                _3182 <= _248;
    end
    assign _3173 = 5'b10001;
    assign _3174 = _37 == _3173;
    assign _3175 = _3046 & _3174;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3176 <= _1731;
        else
            if (_3175)
                _3176 <= _248;
    end
    assign _3167 = 5'b10000;
    assign _3168 = _37 == _3167;
    assign _3169 = _3046 & _3168;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3170 <= _1731;
        else
            if (_3169)
                _3170 <= _248;
    end
    assign _3161 = 5'b01111;
    assign _3162 = _37 == _3161;
    assign _3163 = _3046 & _3162;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3164 <= _1731;
        else
            if (_3163)
                _3164 <= _248;
    end
    assign _3155 = 5'b01110;
    assign _3156 = _37 == _3155;
    assign _3157 = _3046 & _3156;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3158 <= _1731;
        else
            if (_3157)
                _3158 <= _248;
    end
    assign _3149 = 5'b01101;
    assign _3150 = _37 == _3149;
    assign _3151 = _3046 & _3150;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3152 <= _1731;
        else
            if (_3151)
                _3152 <= _248;
    end
    assign _3143 = 5'b01100;
    assign _3144 = _37 == _3143;
    assign _3145 = _3046 & _3144;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3146 <= _1731;
        else
            if (_3145)
                _3146 <= _248;
    end
    assign _3137 = 5'b01011;
    assign _3138 = _37 == _3137;
    assign _3139 = _3046 & _3138;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3140 <= _1731;
        else
            if (_3139)
                _3140 <= _248;
    end
    assign _3131 = 5'b01010;
    assign _3132 = _37 == _3131;
    assign _3133 = _3046 & _3132;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3134 <= _1731;
        else
            if (_3133)
                _3134 <= _248;
    end
    assign _3125 = 5'b01001;
    assign _3126 = _37 == _3125;
    assign _3127 = _3046 & _3126;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3128 <= _1731;
        else
            if (_3127)
                _3128 <= _248;
    end
    assign _3119 = 5'b01000;
    assign _3120 = _37 == _3119;
    assign _3121 = _3046 & _3120;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3122 <= _1731;
        else
            if (_3121)
                _3122 <= _248;
    end
    assign _3113 = 5'b00111;
    assign _3114 = _37 == _3113;
    assign _3115 = _3046 & _3114;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3116 <= _1731;
        else
            if (_3115)
                _3116 <= _248;
    end
    assign _3107 = 5'b00110;
    assign _3108 = _37 == _3107;
    assign _3109 = _3046 & _3108;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3110 <= _1731;
        else
            if (_3109)
                _3110 <= _248;
    end
    assign _3101 = 5'b00101;
    assign _3102 = _37 == _3101;
    assign _3103 = _3046 & _3102;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3104 <= _1731;
        else
            if (_3103)
                _3104 <= _248;
    end
    assign _3095 = 5'b00100;
    assign _3096 = _37 == _3095;
    assign _3097 = _3046 & _3096;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3098 <= _1731;
        else
            if (_3097)
                _3098 <= _248;
    end
    assign _3089 = 5'b00011;
    assign _3090 = _37 == _3089;
    assign _3091 = _3046 & _3090;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3092 <= _1731;
        else
            if (_3091)
                _3092 <= _248;
    end
    assign _3083 = 5'b00010;
    assign _3084 = _37 == _3083;
    assign _3085 = _3046 & _3084;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3086 <= _1731;
        else
            if (_3085)
                _3086 <= _248;
    end
    assign _3077 = 5'b00001;
    assign _3078 = _37 == _3077;
    assign _3079 = _3046 & _3078;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3080 <= _1731;
        else
            if (_3079)
                _3080 <= _248;
    end
    assign _3071 = 5'b00000;
    assign _3053 = f_rx_rc[4:0];
    assign _3054 = _3052 + _3053;
    assign _3048 = _37 + _3077;
    assign _3049 = _3046 ? _3048 : _37;
    assign _3055 = _245 ? _3054 : _3049;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3058 <= _3071;
        else
            _3058 <= _3055;
    end
    assign _37 = _3058;
    assign _3072 = _37 == _3071;
    assign _3073 = _3046 & _3072;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3074 <= _1731;
        else
            if (_3073)
                _3074 <= _248;
    end
    assign _3067 = _3052 + _3077;
    assign _3068 = _3065 ? _3067 : _3052;
    assign _38 = _3068;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3052 <= _3071;
        else
            _3052 <= _38;
    end
    always @* begin
        case (_3052)
        0:
            _3261 = _3074;
        1:
            _3261 = _3080;
        2:
            _3261 = _3086;
        3:
            _3261 = _3092;
        4:
            _3261 = _3098;
        5:
            _3261 = _3104;
        6:
            _3261 = _3110;
        7:
            _3261 = _3116;
        8:
            _3261 = _3122;
        9:
            _3261 = _3128;
        10:
            _3261 = _3134;
        11:
            _3261 = _3140;
        12:
            _3261 = _3146;
        13:
            _3261 = _3152;
        14:
            _3261 = _3158;
        15:
            _3261 = _3164;
        16:
            _3261 = _3170;
        17:
            _3261 = _3176;
        18:
            _3261 = _3182;
        19:
            _3261 = _3188;
        20:
            _3261 = _3194;
        21:
            _3261 = _3200;
        22:
            _3261 = _3206;
        23:
            _3261 = _3212;
        24:
            _3261 = _3218;
        25:
            _3261 = _3224;
        26:
            _3261 = _3230;
        27:
            _3261 = _3236;
        28:
            _3261 = _3242;
        29:
            _3261 = _3248;
        30:
            _3261 = _3254;
        default:
            _3261 = _3260;
        endcase
    end
    assign _39 = _3261;
    assign _8573 = _136 ? _1731 : _39;
    assign _8567 = _42[47:40];
    assign _8566 = _42[39:32];
    assign _8565 = _42[31:24];
    assign _8564 = _42[23:16];
    assign _8563 = _42[15:8];
    assign _3303 = 2'b11;
    assign _3304 = _3268 == _3303;
    assign _3305 = _3265 & _3304;
    assign _3302 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3306 <= _3302;
        else
            if (_3305)
                _3306 <= _74;
    end
    assign _3298 = _3268 == _1723;
    assign _3299 = _3265 & _3298;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3300 <= _3302;
        else
            if (_3299)
                _3300 <= _74;
    end
    assign _3292 = _3268 == _1722;
    assign _3293 = _3265 & _3292;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3294 <= _3302;
        else
            if (_3293)
                _3294 <= _74;
    end
    assign _3285 = 2'b00;
    assign _3270 = _3268 + _1722;
    assign _3271 = _3265 ? _3270 : _3268;
    assign _40 = _3271;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3268 <= _3285;
        else
            _3268 <= _40;
    end
    assign _3286 = _3268 == _3285;
    assign _3287 = _3265 & _3286;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3288 <= _3302;
        else
            if (_3287)
                _3288 <= _74;
    end
    assign _3281 = _3279 + _1722;
    assign _3282 = _3276 ? _3281 : _3279;
    assign _41 = _3282;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3279 <= _3285;
        else
            _3279 <= _41;
    end
    always @* begin
        case (_3279)
        0:
            _3307 = _3288;
        1:
            _3307 = _3294;
        2:
            _3307 = _3300;
        default:
            _3307 = _3306;
        endcase
    end
    assign _42 = _3307;
    assign _8562 = _42[7:0];
    assign _8561 = _1787[2:0];
    always @* begin
        case (_8561)
        0:
            _8568 = _8562;
        1:
            _8568 = _8563;
        2:
            _8568 = _8564;
        3:
            _8568 = _8565;
        4:
            _8568 = _8566;
        default:
            _8568 = _8567;
        endcase
    end
    assign _8570 = _135 ? _1731 : _8568;
    assign _8559 = _45[31:24];
    assign _8558 = _45[23:16];
    assign _8557 = _45[15:8];
    assign _44 = ram_cov_rdata;
    assign _3308 = ~ f_sweeping;
    assign _3309 = _427 & _3308;
    assign _3311 = _3309 ? _44 : _1695;
    assign _45 = _3311;
    assign _8556 = _45[7:0];
    assign _8555 = _1787[1:0];
    always @* begin
        case (_8555)
        0:
            _8560 = _8556;
        1:
            _8560 = _8557;
        2:
            _8560 = _8558;
        default:
            _8560 = _8559;
        endcase
    end
    assign _3546 = 4'b0000;
    assign _3583 = f_poe == _1731;
    assign _3584 = ~ _3583;
    assign _3581 = _1027 == _1722;
    assign _3585 = _3581 & _3584;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3575 <= _1731;
        else
            _3575 <= _2797;
    end
    assign _3566 = _2797 & _51;
    assign _3567 = ~ _3566;
    assign _3360 = _563[23:16];
    assign _3358 = _1098[86:79];
    assign _3357 = _1092[86:79];
    assign _3356 = _1086[86:79];
    assign _3355 = _492[86:79];
    always @* begin
        case (f_winner)
        0:
            _3359 = _3355;
        1:
            _3359 = _3356;
        2:
            _3359 = _3357;
        default:
            _3359 = _3358;
        endcase
    end
    assign _3361 = f_entry_now ? _3360 : _3359;
    assign _3362 = _3361 & f_a_mask;
    assign _3353 = ~ f_a_mask;
    assign _3354 = f_poe & _3353;
    assign _3363 = _3354 | _3362;
    assign _3413 = _3363 | _3412;
    assign _3414 = _3345 ? _3413 : f_poe;
    assign _3416 = _3337 ? _1731 : _3414;
    assign _3418 = _3334 ? _1731 : _3416;
    assign _46 = _3418;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_poe <= _1731;
        else
            f_poe <= _46;
    end
    assign _3568 = f_poe & _3567;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3571 <= _1731;
        else
            _3571 <= _3568;
    end
    assign _3561 = ~ _2797;
    always @* begin
        case (_2913)
        0:
            _2922 = f_lane0_ck;
        1:
            _2922 = f_lane1_ck;
        default:
            _2922 = _2914;
        endcase
    end
    assign _2920 = f_lane1_out & _2914;
    assign _2919 = ~ f_lane1_out;
    assign _2917 = ~ f_lane0_out;
    assign _2918 = _2917 & _2914;
    assign _2916 = f_lane0_out & _2914;
    assign _2915 = ~ f_lane0_out;
    assign _2914 = f_pout[0:0];
    assign _2913 = _2811[2:0];
    always @* begin
        case (_2913)
        0:
            _2921 = _2914;
        1:
            _2921 = f_lane0_out;
        2:
            _2921 = _2915;
        3:
            _2921 = _2916;
        4:
            _2921 = _2918;
        5:
            _2921 = f_lane1_out;
        6:
            _2921 = _2919;
        default:
            _2921 = _2920;
        endcase
    end
    assign _2912 = _2800[0:0];
    assign _2923 = _2912 ? _2922 : _2921;
    always @* begin
        case (_2901)
        0:
            _2910 = f_lane0_ck;
        1:
            _2910 = f_lane1_ck;
        default:
            _2910 = _2902;
        endcase
    end
    assign _2908 = f_lane1_out & _2902;
    assign _2907 = ~ f_lane1_out;
    assign _2905 = ~ f_lane0_out;
    assign _2906 = _2905 & _2902;
    assign _2904 = f_lane0_out & _2902;
    assign _2903 = ~ f_lane0_out;
    assign _2902 = f_pout[1:1];
    assign _2901 = _2811[5:3];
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
    assign _2900 = _2800[1:1];
    assign _2911 = _2900 ? _2910 : _2909;
    always @* begin
        case (_2889)
        0:
            _2898 = f_lane0_ck;
        1:
            _2898 = f_lane1_ck;
        default:
            _2898 = _2890;
        endcase
    end
    assign _2896 = f_lane1_out & _2890;
    assign _2895 = ~ f_lane1_out;
    assign _2893 = ~ f_lane0_out;
    assign _2894 = _2893 & _2890;
    assign _2892 = f_lane0_out & _2890;
    assign _2891 = ~ f_lane0_out;
    assign _2890 = f_pout[2:2];
    assign _2889 = _2811[8:6];
    always @* begin
        case (_2889)
        0:
            _2897 = _2890;
        1:
            _2897 = f_lane0_out;
        2:
            _2897 = _2891;
        3:
            _2897 = _2892;
        4:
            _2897 = _2894;
        5:
            _2897 = f_lane1_out;
        6:
            _2897 = _2895;
        default:
            _2897 = _2896;
        endcase
    end
    assign _2888 = _2800[2:2];
    assign _2899 = _2888 ? _2898 : _2897;
    always @* begin
        case (_2877)
        0:
            _2886 = f_lane0_ck;
        1:
            _2886 = f_lane1_ck;
        default:
            _2886 = _2878;
        endcase
    end
    assign _2884 = f_lane1_out & _2878;
    assign _2883 = ~ f_lane1_out;
    assign _2881 = ~ f_lane0_out;
    assign _2882 = _2881 & _2878;
    assign _2880 = f_lane0_out & _2878;
    assign _2879 = ~ f_lane0_out;
    assign _2878 = f_pout[3:3];
    assign _2877 = _2811[11:9];
    always @* begin
        case (_2877)
        0:
            _2885 = _2878;
        1:
            _2885 = f_lane0_out;
        2:
            _2885 = _2879;
        3:
            _2885 = _2880;
        4:
            _2885 = _2882;
        5:
            _2885 = f_lane1_out;
        6:
            _2885 = _2883;
        default:
            _2885 = _2884;
        endcase
    end
    assign _2876 = _2800[3:3];
    assign _2887 = _2876 ? _2886 : _2885;
    always @* begin
        case (_2865)
        0:
            _2874 = f_lane0_ck;
        1:
            _2874 = f_lane1_ck;
        default:
            _2874 = _2866;
        endcase
    end
    assign _2872 = f_lane1_out & _2866;
    assign _2871 = ~ f_lane1_out;
    assign _2869 = ~ f_lane0_out;
    assign _2870 = _2869 & _2866;
    assign _2868 = f_lane0_out & _2866;
    assign _2867 = ~ f_lane0_out;
    assign _2866 = f_pout[4:4];
    assign _2865 = _2811[14:12];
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
    assign _2864 = _2800[4:4];
    assign _2875 = _2864 ? _2874 : _2873;
    always @* begin
        case (_2853)
        0:
            _2862 = f_lane0_ck;
        1:
            _2862 = f_lane1_ck;
        default:
            _2862 = _2854;
        endcase
    end
    assign _2860 = f_lane1_out & _2854;
    assign _2859 = ~ f_lane1_out;
    assign _2857 = ~ f_lane0_out;
    assign _2858 = _2857 & _2854;
    assign _2856 = f_lane0_out & _2854;
    assign _2855 = ~ f_lane0_out;
    assign _2854 = f_pout[5:5];
    assign _2853 = _2811[17:15];
    always @* begin
        case (_2853)
        0:
            _2861 = _2854;
        1:
            _2861 = f_lane0_out;
        2:
            _2861 = _2855;
        3:
            _2861 = _2856;
        4:
            _2861 = _2858;
        5:
            _2861 = f_lane1_out;
        6:
            _2861 = _2859;
        default:
            _2861 = _2860;
        endcase
    end
    assign _2852 = _2800[5:5];
    assign _2863 = _2852 ? _2862 : _2861;
    always @* begin
        case (_2841)
        0:
            _2850 = f_lane0_ck;
        1:
            _2850 = f_lane1_ck;
        default:
            _2850 = _2842;
        endcase
    end
    assign _2848 = f_lane1_out & _2842;
    assign _2847 = ~ f_lane1_out;
    assign _2845 = ~ f_lane0_out;
    assign _2846 = _2845 & _2842;
    assign _2844 = f_lane0_out & _2842;
    assign _2843 = ~ f_lane0_out;
    assign _2842 = f_pout[6:6];
    assign _2841 = _2811[20:18];
    always @* begin
        case (_2841)
        0:
            _2849 = _2842;
        1:
            _2849 = f_lane0_out;
        2:
            _2849 = _2843;
        3:
            _2849 = _2844;
        4:
            _2849 = _2846;
        5:
            _2849 = f_lane1_out;
        6:
            _2849 = _2847;
        default:
            _2849 = _2848;
        endcase
    end
    assign _2840 = _2800[6:6];
    assign _2851 = _2840 ? _2850 : _2849;
    assign _3456 = _2688 & _3453;
    assign _3453 = _2378[2:2];
    assign _3454 = ~ _3453;
    assign _3455 = f_strobe1 ? _3454 : _2836;
    assign _3457 = _3444 ? _3456 : _3455;
    assign _3459 = _3438 ? _1495 : _3457;
    assign _47 = _3459;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2836 <= _1495;
        else
            _2836 <= _47;
    end
    assign _2833 = _2378[1:1];
    assign f_lane1_ck = _2833 ^ _2836;
    assign _3497 = _2341 & _3494;
    assign _3494 = _2025[2:2];
    assign _3495 = ~ _3494;
    assign _3496 = f_strobe0 ? _3495 : _2831;
    assign _3498 = _3485 ? _3497 : _3496;
    assign _3500 = _3479 ? _1495 : _3498;
    assign _48 = _3500;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2831 <= _1495;
        else
            _2831 <= _48;
    end
    assign _2828 = _2025[1:1];
    assign f_lane0_ck = _2828 ^ _2831;
    always @* begin
        case (_2812)
        0:
            _2838 = f_lane0_ck;
        1:
            _2838 = f_lane1_ck;
        default:
            _2838 = _2816;
        endcase
    end
    assign _2826 = f_lane1_out & _2816;
    assign _2825 = ~ f_lane1_out;
    assign _2821 = ~ f_lane0_out;
    assign _2822 = _2821 & _2816;
    assign _2820 = f_lane0_out & _2816;
    assign _2819 = ~ f_lane0_out;
    assign _3525 = _3524[3:0];
    assign _3527 = { _3525,
                     _3546 };
    assign _3521 = _3520[5:0];
    assign _3523 = { _3521,
                     _3285 };
    assign _3517 = f_tx_sr[6:0];
    assign _3519 = { _3517,
                     _1495 };
    assign _3516 = f_w_tx_pin[0:0];
    assign _3520 = _3516 ? _3519 : f_tx_sr;
    assign _3515 = f_w_tx_pin[1:1];
    assign _3524 = _3515 ? _3523 : _3520;
    assign _3514 = f_w_tx_pin[2:2];
    assign _3528 = _3514 ? _3527 : _3524;
    assign _3529 = _3528 & _3412;
    assign _3408 = _3407[3:0];
    assign _3410 = { _3408,
                     _3546 };
    assign _3404 = _3403[5:0];
    assign _3406 = { _3404,
                     _3285 };
    assign _3400 = _3399[6:0];
    assign _3402 = { _3400,
                     _1495 };
    assign _3397 = 8'b00001111;
    assign _3396 = 8'b00000011;
    assign _3395 = 8'b00000001;
    always @* begin
        case (_3394)
        0:
            _3399 = _3395;
        1:
            _3399 = _3396;
        2:
            _3399 = _3397;
        default:
            _3399 = _1729;
        endcase
    end
    assign _3379 = f_w_tx_pin[0:0];
    assign _3403 = _3379 ? _3402 : _3399;
    assign _3378 = f_w_tx_pin[1:1];
    assign _3407 = _3378 ? _3406 : _3403;
    assign _3377 = f_w_tx_pin[2:2];
    assign _3411 = _3377 ? _3410 : _3407;
    assign _3364 = ~ f_entry_now;
    assign f_a_tx_en = _3364 & _3369;
    assign _3412 = f_a_tx_en ? _3411 : _1731;
    assign _3512 = ~ _3412;
    assign _3508 = _563[15:8];
    assign _3506 = _1098[78:71];
    assign _3505 = _1092[78:71];
    assign _3504 = _1086[78:71];
    assign _3503 = _492[78:71];
    always @* begin
        case (f_winner)
        0:
            _3507 = _3503;
        1:
            _3507 = _3504;
        2:
            _3507 = _3505;
        default:
            _3507 = _3506;
        endcase
    end
    assign _3509 = f_entry_now ? _3508 : _3507;
    assign _3510 = _3509 & f_a_mask;
    assign _3351 = _563[7:0];
    assign _3349 = _1098[70:63];
    assign _3348 = _1092[70:63];
    assign _3347 = _1086[70:63];
    assign _3346 = _492[70:63];
    always @* begin
        case (f_winner)
        0:
            _3350 = _3346;
        1:
            _3350 = _3347;
        2:
            _3350 = _3348;
        default:
            _3350 = _3349;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3351 : _3350;
    assign _3501 = ~ f_a_mask;
    assign _3502 = f_pout & _3501;
    assign _3511 = _3502 | _3510;
    assign _3513 = _3511 & _3512;
    assign _3530 = _3513 | _3529;
    assign _3343 = _1027 == _3285;
    assign f_drive = _3343 | _1029;
    assign _3345 = f_act_en & f_drive;
    assign _3531 = _3345 ? _3530 : f_pout;
    assign _3533 = _3334 ? _1731 : _3531;
    assign _49 = _3533;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pout <= _1731;
        else
            f_pout <= _49;
    end
    assign _2816 = f_pout[7:7];
    assign _2811 = { _2804,
                     _2807,
                     _2810 };
    assign _2812 = _2811[23:21];
    always @* begin
        case (_2812)
        0:
            _2827 = _2816;
        1:
            _2827 = f_lane0_out;
        2:
            _2827 = _2819;
        3:
            _2827 = _2820;
        4:
            _2827 = _2822;
        5:
            _2827 = f_lane1_out;
        6:
            _2827 = _2825;
        default:
            _2827 = _2826;
        endcase
    end
    assign _3538 = 6'b111110;
    assign _3537 = _1787[5:0];
    assign _3539 = _3537 == _3538;
    assign _3535 = _1690 == _1503;
    assign _3536 = _1689 & _3535;
    assign _3540 = _3536 & _3539;
    assign _3541 = _3540 ? _1706 : _2800;
    assign _50 = _3541;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2800 <= _1731;
        else
            _2800 <= _50;
    end
    assign _2801 = _2800[7:7];
    assign _2839 = _2801 ? _2838 : _2827;
    assign _2924 = { _2839,
                     _2851,
                     _2863,
                     _2875,
                     _2887,
                     _2899,
                     _2911,
                     _2923 };
    assign _51 = _2924;
    assign _3562 = _51 & _3561;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3565 <= _1731;
        else
            _3565 <= _3562;
    end
    assign _3572 = _3565 & _3571;
    assign _3576 = _3572 & _3575;
    assign _3578 = _3576 == _1731;
    assign _3579 = ~ _3578;
    assign _3557 = 3'b100;
    assign _3558 = _3557 < f_beat;
    assign _3559 = f_in_fetch & _3558;
    assign _3556 = _425 == _3303;
    assign _3560 = _3556 | _3559;
    assign _3552 = f_rx_used < f_rx_rc;
    assign _3550 = 6'b100000;
    assign _3551 = _3550 < f_rx_used;
    assign _3553 = _3551 | _3552;
    assign _3549 = _3550 < _354;
    assign _3554 = _3549 | _3553;
    assign f_trip_now = { _3554,
                          _3560,
                          _3579,
                          _3585 };
    assign _3587 = trip_r | f_trip_now;
    assign _3589 = _3544 ? _3546 : _3587;
    assign _52 = _3589;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            trip_r <= _3546;
        else
            trip_r <= _52;
    end
    assign _53 = trip_r;
    assign _3593 = 1'b1;
    assign _3594 = tr_full ? _3593 : _3592;
    assign _3595 = _470 ? _3594 : _3592;
    assign _3597 = _3334 ? _1495 : _3595;
    assign _54 = _3597;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3592 <= _1495;
        else
            _3592 <= _54;
    end
    assign _55 = _3592;
    assign _56 = tr_full;
    assign _8550 = { _56,
                     _55,
                     _3285,
                     _53 };
    assign _8548 = _76[31:24];
    assign _8547 = _76[23:16];
    assign _8546 = _76[15:8];
    assign _4245 = 32'b00000000010000000000000000000111;
    assign _4243 = _4239[31:31];
    assign _4246 = _4243 ? _4245 : _1695;
    assign _4235 = _4231[31:31];
    assign _4238 = _4235 ? _4245 : _1695;
    assign _4227 = _4223[31:31];
    assign _4230 = _4227 ? _4245 : _1695;
    assign _4219 = _4215[31:31];
    assign _4222 = _4219 ? _4245 : _1695;
    assign _4211 = _4207[31:31];
    assign _4214 = _4211 ? _4245 : _1695;
    assign _4203 = _4199[31:31];
    assign _4206 = _4203 ? _4245 : _1695;
    assign _4195 = _4191[31:31];
    assign _4198 = _4195 ? _4245 : _1695;
    assign _4187 = _4183[31:31];
    assign _4190 = _4187 ? _4245 : _1695;
    assign _4179 = _4175[31:31];
    assign _4182 = _4179 ? _4245 : _1695;
    assign _4171 = _4167[31:31];
    assign _4174 = _4171 ? _4245 : _1695;
    assign _4163 = _4159[31:31];
    assign _4166 = _4163 ? _4245 : _1695;
    assign _4155 = _4151[31:31];
    assign _4158 = _4155 ? _4245 : _1695;
    assign _4147 = _4143[31:31];
    assign _4150 = _4147 ? _4245 : _1695;
    assign _4139 = _4135[31:31];
    assign _4142 = _4139 ? _4245 : _1695;
    assign _4131 = _4127[31:31];
    assign _4134 = _4131 ? _4245 : _1695;
    assign _4123 = _4119[31:31];
    assign _4126 = _4123 ? _4245 : _1695;
    assign _4115 = _4111[31:31];
    assign _4118 = _4115 ? _4245 : _1695;
    assign _4107 = _4103[31:31];
    assign _4110 = _4107 ? _4245 : _1695;
    assign _4099 = _4095[31:31];
    assign _4102 = _4099 ? _4245 : _1695;
    assign _4091 = _4087[31:31];
    assign _4094 = _4091 ? _4245 : _1695;
    assign _4083 = _74[7:0];
    assign _4066 = _3956 - _4061;
    assign _3605 = 29'b00000000000000000000000000000;
    assign _3607 = 29'b00000000000000000000000000001;
    assign _3608 = ts_hi_m1_n - _3607;
    assign _3602 = 3'b111;
    assign _3601 = ts_reg[2:0];
    assign _3603 = _3601 == _3602;
    assign _3609 = _3603 ? _3608 : ts_hi_m1_n;
    assign _57 = _3609;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            ts_hi_m1_n <= _3605;
        else
            ts_hi_m1_n <= _57;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4063 = ts_reg[31:3];
    assign _3629 = 3'b001;
    assign _3627 = _3614 + _3629;
    assign _3623 = _3614 == _3602;
    assign _3624 = ~ _3623;
    assign _3621 = _1075[0:0];
    assign _3625 = _3621 & _3624;
    assign _3628 = _3625 ? _3627 : _3614;
    assign _3618 = _1075[0:0];
    assign _3619 = ~ _3618;
    assign _3616 = f_changed[0:0];
    assign _3615 = f_chg_now[0:0];
    assign _3617 = _3615 & _3616;
    assign _3620 = _3617 & _3619;
    assign _3630 = _3620 ? _3629 : _3628;
    assign _3611 = _425 == _1722;
    assign _3631 = _3611 ? _3630 : _3614;
    assign _58 = _3631;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3614 <= _1503;
        else
            _3614 <= _58;
    end
    assign _4054 = _1075[0:0];
    assign _4056 = _4054 ? _3614 : _1503;
    assign _3648 = _3635 + _3629;
    assign _3644 = _3635 == _3602;
    assign _3645 = ~ _3644;
    assign _3642 = _1075[1:1];
    assign _3646 = _3642 & _3645;
    assign _3649 = _3646 ? _3648 : _3635;
    assign _3639 = _1075[1:1];
    assign _3640 = ~ _3639;
    assign _3637 = f_changed[1:1];
    assign _3636 = f_chg_now[1:1];
    assign _3638 = _3636 & _3637;
    assign _3641 = _3638 & _3640;
    assign _3651 = _3641 ? _3629 : _3649;
    assign _3632 = _425 == _1722;
    assign _3652 = _3632 ? _3651 : _3635;
    assign _59 = _3652;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3635 <= _1503;
        else
            _3635 <= _59;
    end
    assign _4051 = _1075[1:1];
    assign _4053 = _4051 ? _3635 : _1503;
    assign _4057 = _4013 ? _4056 : _4053;
    assign _3669 = _3656 + _3629;
    assign _3665 = _3656 == _3602;
    assign _3666 = ~ _3665;
    assign _3663 = _1075[2:2];
    assign _3667 = _3663 & _3666;
    assign _3670 = _3667 ? _3669 : _3656;
    assign _3660 = _1075[2:2];
    assign _3661 = ~ _3660;
    assign _3658 = f_changed[2:2];
    assign _3657 = f_chg_now[2:2];
    assign _3659 = _3657 & _3658;
    assign _3662 = _3659 & _3661;
    assign _3672 = _3662 ? _3629 : _3670;
    assign _3653 = _425 == _1722;
    assign _3673 = _3653 ? _3672 : _3656;
    assign _60 = _3673;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3656 <= _1503;
        else
            _3656 <= _60;
    end
    assign _4047 = _1075[2:2];
    assign _4049 = _4047 ? _3656 : _1503;
    assign _3690 = _3677 + _3629;
    assign _3686 = _3677 == _3602;
    assign _3687 = ~ _3686;
    assign _3684 = _1075[3:3];
    assign _3688 = _3684 & _3687;
    assign _3691 = _3688 ? _3690 : _3677;
    assign _3681 = _1075[3:3];
    assign _3682 = ~ _3681;
    assign _3679 = f_changed[3:3];
    assign _3678 = f_chg_now[3:3];
    assign _3680 = _3678 & _3679;
    assign _3683 = _3680 & _3682;
    assign _3693 = _3683 ? _3629 : _3691;
    assign _3674 = _425 == _1722;
    assign _3694 = _3674 ? _3693 : _3677;
    assign _61 = _3694;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3677 <= _1503;
        else
            _3677 <= _61;
    end
    assign _4044 = _1075[3:3];
    assign _4046 = _4044 ? _3677 : _1503;
    assign _4050 = _4016 ? _4049 : _4046;
    assign _4058 = _4015 ? _4057 : _4050;
    assign _3711 = _3698 + _3629;
    assign _3707 = _3698 == _3602;
    assign _3708 = ~ _3707;
    assign _3705 = _1075[4:4];
    assign _3709 = _3705 & _3708;
    assign _3712 = _3709 ? _3711 : _3698;
    assign _3702 = _1075[4:4];
    assign _3703 = ~ _3702;
    assign _3700 = f_changed[4:4];
    assign _3699 = f_chg_now[4:4];
    assign _3701 = _3699 & _3700;
    assign _3704 = _3701 & _3703;
    assign _3714 = _3704 ? _3629 : _3712;
    assign _3695 = _425 == _1722;
    assign _3715 = _3695 ? _3714 : _3698;
    assign _62 = _3715;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3698 <= _1503;
        else
            _3698 <= _62;
    end
    assign _4039 = _1075[4:4];
    assign _4041 = _4039 ? _3698 : _1503;
    assign _3732 = _3719 + _3629;
    assign _3728 = _3719 == _3602;
    assign _3729 = ~ _3728;
    assign _3726 = _1075[5:5];
    assign _3730 = _3726 & _3729;
    assign _3733 = _3730 ? _3732 : _3719;
    assign _3723 = _1075[5:5];
    assign _3724 = ~ _3723;
    assign _3721 = f_changed[5:5];
    assign _3720 = f_chg_now[5:5];
    assign _3722 = _3720 & _3721;
    assign _3725 = _3722 & _3724;
    assign _3735 = _3725 ? _3629 : _3733;
    assign _3716 = _425 == _1722;
    assign _3736 = _3716 ? _3735 : _3719;
    assign _63 = _3736;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3719 <= _1503;
        else
            _3719 <= _63;
    end
    assign _4036 = _1075[5:5];
    assign _4038 = _4036 ? _3719 : _1503;
    assign _4042 = _4020 ? _4041 : _4038;
    assign _3753 = _3740 + _3629;
    assign _3749 = _3740 == _3602;
    assign _3750 = ~ _3749;
    assign _3747 = _1075[6:6];
    assign _3751 = _3747 & _3750;
    assign _3754 = _3751 ? _3753 : _3740;
    assign _3744 = _1075[6:6];
    assign _3745 = ~ _3744;
    assign _3742 = f_changed[6:6];
    assign _3741 = f_chg_now[6:6];
    assign _3743 = _3741 & _3742;
    assign _3746 = _3743 & _3745;
    assign _3756 = _3746 ? _3629 : _3754;
    assign _3737 = _425 == _1722;
    assign _3757 = _3737 ? _3756 : _3740;
    assign _64 = _3757;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3740 <= _1503;
        else
            _3740 <= _64;
    end
    assign _4032 = _1075[6:6];
    assign _4034 = _4032 ? _3740 : _1503;
    assign _3774 = _3761 + _3629;
    assign _3770 = _3761 == _3602;
    assign _3771 = ~ _3770;
    assign _3768 = _1075[7:7];
    assign _3772 = _3768 & _3771;
    assign _3775 = _3772 ? _3774 : _3761;
    assign _3765 = _1075[7:7];
    assign _3766 = ~ _3765;
    assign _3763 = f_changed[7:7];
    assign _3762 = f_chg_now[7:7];
    assign _3764 = _3762 & _3763;
    assign _3767 = _3764 & _3766;
    assign _3777 = _3767 ? _3629 : _3775;
    assign _3758 = _425 == _1722;
    assign _3778 = _3758 ? _3777 : _3761;
    assign _65 = _3778;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3761 <= _1503;
        else
            _3761 <= _65;
    end
    assign _4029 = _1075[7:7];
    assign _4031 = _4029 ? _3761 : _1503;
    assign _4035 = _4023 ? _4034 : _4031;
    assign _4043 = _4022 ? _4042 : _4035;
    assign _4059 = _4019 ? _4058 : _4043;
    assign _4024 = _1104[7:7];
    assign _4023 = _1104[6:6];
    assign _4025 = _4023 | _4024;
    assign _4021 = _1104[5:5];
    assign _4020 = _1104[4:4];
    assign _4022 = _4020 | _4021;
    assign _4026 = _4022 | _4025;
    assign _4017 = _1104[3:3];
    assign _4016 = _1104[2:2];
    assign _4018 = _4016 | _4017;
    assign _4014 = _1104[1:1];
    assign _4013 = _1104[0:0];
    assign _4015 = _4013 | _4014;
    assign _4019 = _4015 | _4018;
    assign _4027 = _4019 | _4026;
    assign _4060 = _4027 ? _4059 : _1503;
    assign _3797 = _3784 + _3629;
    assign _3793 = _3784 == _3602;
    assign _3794 = ~ _3793;
    assign _3791 = f_changed[0:0];
    assign _3795 = _3791 & _3794;
    assign _3798 = _3795 ? _3797 : _3784;
    assign _3788 = f_changed[0:0];
    assign _3789 = ~ _3788;
    assign _3787 = f_chg_now[0:0];
    assign _3790 = _3787 & _3789;
    assign _3800 = _3790 ? _3629 : _3798;
    assign _3781 = _425 == _1723;
    assign _3786 = _3781 ? _1503 : _3784;
    assign _3779 = _425 == _1722;
    assign _3801 = _3779 ? _3800 : _3786;
    assign _66 = _3801;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3784 <= _1503;
        else
            _3784 <= _66;
    end
    assign _4002 = f_watch[0:0];
    assign _4001 = f_changed[0:0];
    assign _4003 = _4001 & _4002;
    assign _4005 = _4003 ? _3784 : _1503;
    assign _3819 = _3806 + _3629;
    assign _3815 = _3806 == _3602;
    assign _3816 = ~ _3815;
    assign _3813 = f_changed[1:1];
    assign _3817 = _3813 & _3816;
    assign _3820 = _3817 ? _3819 : _3806;
    assign _3810 = f_changed[1:1];
    assign _3811 = ~ _3810;
    assign _3809 = f_chg_now[1:1];
    assign _3812 = _3809 & _3811;
    assign _3822 = _3812 ? _3629 : _3820;
    assign _3803 = _425 == _1723;
    assign _3808 = _3803 ? _1503 : _3806;
    assign _3802 = _425 == _1722;
    assign _3823 = _3802 ? _3822 : _3808;
    assign _67 = _3823;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3806 <= _1503;
        else
            _3806 <= _67;
    end
    assign _3997 = f_watch[1:1];
    assign _3996 = f_changed[1:1];
    assign _3998 = _3996 & _3997;
    assign _4000 = _3998 ? _3806 : _1503;
    assign _4006 = _4000 < _4005;
    assign _4007 = _4006 ? _4005 : _4000;
    assign _3841 = _3828 + _3629;
    assign _3837 = _3828 == _3602;
    assign _3838 = ~ _3837;
    assign _3835 = f_changed[2:2];
    assign _3839 = _3835 & _3838;
    assign _3842 = _3839 ? _3841 : _3828;
    assign _3832 = f_changed[2:2];
    assign _3833 = ~ _3832;
    assign _3831 = f_chg_now[2:2];
    assign _3834 = _3831 & _3833;
    assign _3844 = _3834 ? _3629 : _3842;
    assign _3825 = _425 == _1723;
    assign _3830 = _3825 ? _1503 : _3828;
    assign _3824 = _425 == _1722;
    assign _3845 = _3824 ? _3844 : _3830;
    assign _68 = _3845;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3828 <= _1503;
        else
            _3828 <= _68;
    end
    assign _3990 = f_watch[2:2];
    assign _3989 = f_changed[2:2];
    assign _3991 = _3989 & _3990;
    assign _3993 = _3991 ? _3828 : _1503;
    assign _3863 = _3850 + _3629;
    assign _3859 = _3850 == _3602;
    assign _3860 = ~ _3859;
    assign _3857 = f_changed[3:3];
    assign _3861 = _3857 & _3860;
    assign _3864 = _3861 ? _3863 : _3850;
    assign _3854 = f_changed[3:3];
    assign _3855 = ~ _3854;
    assign _3853 = f_chg_now[3:3];
    assign _3856 = _3853 & _3855;
    assign _3866 = _3856 ? _3629 : _3864;
    assign _3847 = _425 == _1723;
    assign _3852 = _3847 ? _1503 : _3850;
    assign _3846 = _425 == _1722;
    assign _3867 = _3846 ? _3866 : _3852;
    assign _69 = _3867;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3850 <= _1503;
        else
            _3850 <= _69;
    end
    assign _3985 = f_watch[3:3];
    assign _3984 = f_changed[3:3];
    assign _3986 = _3984 & _3985;
    assign _3988 = _3986 ? _3850 : _1503;
    assign _3994 = _3988 < _3993;
    assign _3995 = _3994 ? _3993 : _3988;
    assign _4008 = _3995 < _4007;
    assign _4009 = _4008 ? _4007 : _3995;
    assign _3885 = _3872 + _3629;
    assign _3881 = _3872 == _3602;
    assign _3882 = ~ _3881;
    assign _3879 = f_changed[4:4];
    assign _3883 = _3879 & _3882;
    assign _3886 = _3883 ? _3885 : _3872;
    assign _3876 = f_changed[4:4];
    assign _3877 = ~ _3876;
    assign _3875 = f_chg_now[4:4];
    assign _3878 = _3875 & _3877;
    assign _3888 = _3878 ? _3629 : _3886;
    assign _3869 = _425 == _1723;
    assign _3874 = _3869 ? _1503 : _3872;
    assign _3868 = _425 == _1722;
    assign _3889 = _3868 ? _3888 : _3874;
    assign _70 = _3889;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3872 <= _1503;
        else
            _3872 <= _70;
    end
    assign _3976 = f_watch[4:4];
    assign _3975 = f_changed[4:4];
    assign _3977 = _3975 & _3976;
    assign _3979 = _3977 ? _3872 : _1503;
    assign _3907 = _3894 + _3629;
    assign _3903 = _3894 == _3602;
    assign _3904 = ~ _3903;
    assign _3901 = f_changed[5:5];
    assign _3905 = _3901 & _3904;
    assign _3908 = _3905 ? _3907 : _3894;
    assign _3898 = f_changed[5:5];
    assign _3899 = ~ _3898;
    assign _3897 = f_chg_now[5:5];
    assign _3900 = _3897 & _3899;
    assign _3910 = _3900 ? _3629 : _3908;
    assign _3891 = _425 == _1723;
    assign _3896 = _3891 ? _1503 : _3894;
    assign _3890 = _425 == _1722;
    assign _3911 = _3890 ? _3910 : _3896;
    assign _71 = _3911;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3894 <= _1503;
        else
            _3894 <= _71;
    end
    assign _3971 = f_watch[5:5];
    assign _3970 = f_changed[5:5];
    assign _3972 = _3970 & _3971;
    assign _3974 = _3972 ? _3894 : _1503;
    assign _3980 = _3974 < _3979;
    assign _3981 = _3980 ? _3979 : _3974;
    assign _3929 = _3916 + _3629;
    assign _3925 = _3916 == _3602;
    assign _3926 = ~ _3925;
    assign _3923 = f_changed[6:6];
    assign _3927 = _3923 & _3926;
    assign _3930 = _3927 ? _3929 : _3916;
    assign _3920 = f_changed[6:6];
    assign _3921 = ~ _3920;
    assign _3919 = f_chg_now[6:6];
    assign _3922 = _3919 & _3921;
    assign _3932 = _3922 ? _3629 : _3930;
    assign _3913 = _425 == _1723;
    assign _3918 = _3913 ? _1503 : _3916;
    assign _3912 = _425 == _1722;
    assign _3933 = _3912 ? _3932 : _3918;
    assign _72 = _3933;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3916 <= _1503;
        else
            _3916 <= _72;
    end
    assign _3964 = f_watch[6:6];
    assign _3963 = f_changed[6:6];
    assign _3965 = _3963 & _3964;
    assign _3967 = _3965 ? _3916 : _1503;
    assign _3951 = _3938 + _3629;
    assign _3947 = _3938 == _3602;
    assign _3948 = ~ _3947;
    assign _3945 = f_changed[7:7];
    assign _3949 = _3945 & _3948;
    assign _3952 = _3949 ? _3951 : _3938;
    assign _3942 = f_changed[7:7];
    assign _3943 = ~ _3942;
    assign _3941 = f_chg_now[7:7];
    assign _3944 = _3941 & _3943;
    assign _3954 = _3944 ? _3629 : _3952;
    assign _3935 = _425 == _1723;
    assign _3940 = _3935 ? _1503 : _3938;
    assign _3934 = _425 == _1722;
    assign _3955 = _3934 ? _3954 : _3940;
    assign _73 = _3955;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3938 <= _1503;
        else
            _3938 <= _73;
    end
    assign _3959 = f_watch[7:7];
    assign _3958 = f_changed[7:7];
    assign _3960 = _3958 & _3959;
    assign _3962 = _3960 ? _3938 : _1503;
    assign _3968 = _3962 < _3967;
    assign _3969 = _3968 ? _3967 : _3962;
    assign _3982 = _3969 < _3981;
    assign _3983 = _3982 ? _3981 : _3969;
    assign _4010 = _3983 < _4009;
    assign _4011 = _4010 ? _4009 : _3983;
    assign _4012 = f_unexp_now ? _4011 : _1503;
    assign _4061 = f_amb_now ? _4060 : _4012;
    assign _3956 = ts_reg[2:0];
    assign _4062 = _3956 < _4061;
    assign _4065 = _4062 ? ts_hi_m1 : _4063;
    assign _4067 = { _4065,
                     _4066 };
    assign _4068 = { _4067,
                     _1648,
                     _2970,
                     f_pins_s };
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4071 <= _3302;
        else
            _4071 <= _4068;
    end
    assign _74 = _4071;
    assign _4082 = _74[15:10];
    assign _4080 = { _2939,
                     _2939 };
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2935 <= _3285;
        else
            _2935 <= f_winner;
    end
    assign _4081 = _2935 & _4080;
    assign _2968 = { _2960,
                     f_unexp_now };
    assign _2970 = f_amb_now ? _3285 : _2968;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2973 <= _3285;
        else
            _2973 <= _2970;
    end
    assign _4084 = { _2939,
                     _2986,
                     _2973,
                     _4081,
                     _4082,
                     _4083 };
    assign _4086 = { _4084,
                     _1738 };
    assign _4087 = _4079 ^ _4086;
    assign _4088 = _4087[30:0];
    assign _4090 = { _4088,
                     _1495 };
    assign _4095 = _4090 ^ _4094;
    assign _4096 = _4095[30:0];
    assign _4098 = { _4096,
                     _1495 };
    assign _4103 = _4098 ^ _4102;
    assign _4104 = _4103[30:0];
    assign _4106 = { _4104,
                     _1495 };
    assign _4111 = _4106 ^ _4110;
    assign _4112 = _4111[30:0];
    assign _4114 = { _4112,
                     _1495 };
    assign _4119 = _4114 ^ _4118;
    assign _4120 = _4119[30:0];
    assign _4122 = { _4120,
                     _1495 };
    assign _4127 = _4122 ^ _4126;
    assign _4128 = _4127[30:0];
    assign _4130 = { _4128,
                     _1495 };
    assign _4135 = _4130 ^ _4134;
    assign _4136 = _4135[30:0];
    assign _4138 = { _4136,
                     _1495 };
    assign _4143 = _4138 ^ _4142;
    assign _4144 = _4143[30:0];
    assign _4146 = { _4144,
                     _1495 };
    assign _4151 = _4146 ^ _4150;
    assign _4152 = _4151[30:0];
    assign _4154 = { _4152,
                     _1495 };
    assign _4159 = _4154 ^ _4158;
    assign _4160 = _4159[30:0];
    assign _4162 = { _4160,
                     _1495 };
    assign _4167 = _4162 ^ _4166;
    assign _4168 = _4167[30:0];
    assign _4170 = { _4168,
                     _1495 };
    assign _4175 = _4170 ^ _4174;
    assign _4176 = _4175[30:0];
    assign _4178 = { _4176,
                     _1495 };
    assign _4183 = _4178 ^ _4182;
    assign _4184 = _4183[30:0];
    assign _4186 = { _4184,
                     _1495 };
    assign _4191 = _4186 ^ _4190;
    assign _4192 = _4191[30:0];
    assign _4194 = { _4192,
                     _1495 };
    assign _4199 = _4194 ^ _4198;
    assign _4200 = _4199[30:0];
    assign _4202 = { _4200,
                     _1495 };
    assign _4207 = _4202 ^ _4206;
    assign _4208 = _4207[30:0];
    assign _4210 = { _4208,
                     _1495 };
    assign _4215 = _4210 ^ _4214;
    assign _4216 = _4215[30:0];
    assign _4218 = { _4216,
                     _1495 };
    assign _4223 = _4218 ^ _4222;
    assign _4224 = _4223[30:0];
    assign _4226 = { _4224,
                     _1495 };
    assign _4231 = _4226 ^ _4230;
    assign _4232 = _4231[30:0];
    assign _4234 = { _4232,
                     _1495 };
    assign _4239 = _4234 ^ _4238;
    assign _4240 = _4239[30:0];
    assign _4242 = { _4240,
                     _1495 };
    assign _4247 = _4242 ^ _4246;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2986 <= _1495;
        else
            _2986 <= f_viol_now;
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2939 <= _1495;
        else
            _2939 <= _1634;
    end
    assign _4076 = _2939 | _2986;
    assign _4248 = _4076 ? _4247 : _4079;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4074 <= _1495;
        else
            _4074 <= _3334;
    end
    assign _4075 = _3334 | _4074;
    assign _4250 = _4075 ? _1695 : _4248;
    assign _75 = _4250;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4079 <= _1695;
        else
            _4079 <= _75;
    end
    assign _76 = _4079;
    assign _8545 = _76[7:0];
    assign _8544 = _1787[2:0];
    always @* begin
        case (_8544)
        0:
            _8551 = _8545;
        1:
            _8551 = _8546;
        2:
            _8551 = _8547;
        3:
            _8551 = _8548;
        4:
            _8551 = _8550;
        5:
            _8551 = _1016;
        6:
            _8551 = _2800;
        default:
            _8551 = _961;
        endcase
    end
    assign _8542 = { _1503,
                     _5671 };
    assign _8540 = { _1503,
                     _5674 };
    assign _8538 = { _1503,
                     _5677 };
    assign _8536 = { _1503,
                     _5680 };
    assign _8534 = { _1503,
                     _5683 };
    assign _8532 = { _1503,
                     _5686 };
    assign _8530 = { _1503,
                     _5689 };
    assign _8528 = { _1503,
                     _5692 };
    assign _8526 = _1787[2:0];
    always @* begin
        case (_8526)
        0:
            _8543 = _8528;
        1:
            _8543 = _8530;
        2:
            _8543 = _8532;
        3:
            _8543 = _8534;
        4:
            _8543 = _8536;
        5:
            _8543 = _8538;
        6:
            _8543 = _8540;
        default:
            _8543 = _8542;
        endcase
    end
    assign _8525 = _1787[3:3];
    assign _8552 = _8525 ? _8551 : _8543;
    assign _77 = _1781;
    assign _8522 = { _1503,
                     _5730 };
    assign _8520 = _78[15:8];
    assign _78 = _4253;
    assign _8519 = _78[7:0];
    assign _79 = _896;
    assign _8517 = _80[23:20];
    assign _8518 = { _3546,
                     _8517 };
    assign _8515 = _80[19:12];
    assign _8513 = _80[11:8];
    assign _8514 = { _3546,
                     _8513 };
    assign _4254 = { _1921,
                     _1849 };
    assign _80 = _4254;
    assign _8511 = _80[7:0];
    assign _8510 = _87[39:32];
    assign _8509 = _87[31:24];
    assign _8508 = _87[23:16];
    assign _8507 = _87[15:8];
    assign _4287 = _4281 + _3395;
    assign _4283 = _4281 == _1729;
    assign _4284 = ~ _4283;
    assign _4275 = ~ g_rx_push_0;
    assign _4272 = _2349 == _1503;
    assign _4273 = ~ _4272;
    assign _4269 = _1834 | _970;
    assign _4266 = ~ _2312;
    assign _4267 = _3478 & _4266;
    assign _4268 = _4267 & _1824;
    assign _4270 = _4268 & _4269;
    assign _4274 = _4270 & _4273;
    assign _4276 = _4274 & _4275;
    assign _4265 = _4260 & _4264;
    assign _4277 = _4265 | _4276;
    assign _4278 = _4277 | _128;
    assign _4285 = _4278 & _4284;
    assign _4288 = _4285 ? _4287 : _4281;
    assign _4290 = _4257 ? _1731 : _4288;
    assign _81 = _4290;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4281 <= _1731;
        else
            _4281 <= _81;
    end
    assign _4326 = _4320 + _3395;
    assign _4322 = _4320 == _1729;
    assign _4323 = ~ _4322;
    assign _4314 = ~ g_rx_push;
    assign _4311 = _2696 == _1503;
    assign _4312 = ~ _4311;
    assign _4308 = _1906 | _984;
    assign _4305 = ~ _2659;
    assign _4306 = _3437 & _4305;
    assign _4307 = _4306 & _1896;
    assign _4309 = _4307 & _4308;
    assign _4313 = _4309 & _4312;
    assign _4315 = _4313 & _4314;
    assign _4264 = _4261 ? _4263 : _910;
    assign _4303 = _4300 & _4264;
    assign _4304 = _4302 | _4303;
    assign _4316 = _4304 | _4315;
    assign _4317 = _4316 | _127;
    assign _4324 = _4317 & _4323;
    assign _4327 = _4324 ? _4326 : _4320;
    assign _4329 = _4257 ? _1731 : _4327;
    assign _82 = _4329;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4320 <= _1731;
        else
            _4320 <= _82;
    end
    assign _4372 = _4366 + _3395;
    assign _4368 = _4366 == _1729;
    assign _4369 = ~ _4368;
    assign _4362 = _4359 & _910;
    assign _4363 = _4361 | _4362;
    assign _4370 = _4363 & _4369;
    assign _4373 = _4370 ? _4372 : _4366;
    assign _4375 = _4257 ? _1731 : _4373;
    assign _83 = _4375;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4366 <= _1731;
        else
            _4366 <= _83;
    end
    assign _4385 = _4379 + _3395;
    assign _4381 = _4379 == _1729;
    assign _4382 = ~ _4381;
    assign _4383 = _4376 & _4382;
    assign _4386 = _4383 ? _4385 : _4379;
    assign _4388 = _4257 ? _1731 : _4386;
    assign _84 = _4388;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4379 <= _1731;
        else
            _4379 <= _84;
    end
    assign _4421 = _4415 + _3395;
    assign _4417 = _4415 == _1729;
    assign _4418 = ~ _4417;
    assign _4412 = _4408 | _4411;
    assign _4419 = _4412 & _4418;
    assign _4422 = _4419 ? _4421 : _4415;
    assign _4402 = _1706[5:5];
    assign _4401 = _4399 == _3546;
    assign _4403 = _4401 ? _4402 : _1495;
    assign _4404 = _4397 ? _4403 : _1495;
    assign _85 = _4404;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4257 <= _1495;
        else
            _4257 <= _85;
    end
    assign _4424 = _4257 ? _1731 : _4422;
    assign _86 = _4424;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4415 <= _1731;
        else
            _4415 <= _86;
    end
    assign _4425 = { _4415,
                     _4379,
                     _4366,
                     _4320,
                     _4281 };
    assign _87 = _4425;
    assign _8506 = _87[7:0];
    assign _8505 = _1787[3:0];
    always @* begin
        case (_8505)
        0:
            _8523 = _8506;
        1:
            _8523 = _8507;
        2:
            _8523 = _8508;
        3:
            _8523 = _8509;
        4:
            _8523 = _8510;
        5:
            _8523 = _8511;
        6:
            _8523 = _8514;
        7:
            _8523 = _8515;
        8:
            _8523 = _8518;
        9:
            _8523 = _79;
        10:
            _8523 = _8519;
        11:
            _8523 = _8520;
        12:
            _8523 = _8522;
        13:
            _8523 = _467;
        14:
            _8523 = _447;
        default:
            _8523 = _77;
        endcase
    end
    assign _8502 = { _3071,
                     _999 };
    assign _88 = _1872;
    assign _8500 = { gnd,
                     _88 };
    assign _8499 = { _1503,
                     _3001 };
    assign _8496 = _2989[4:0];
    assign _8494 = _2989[5:5];
    assign _8497 = { _8494,
                     _3285,
                     _8496 };
    assign _8493 = 8'b01000000;
    assign _8492 = 8'b00100000;
    assign _8491 = 8'b00100100;
    assign _4456 = _2680 & _4455;
    assign _4461 = _4456 & _4460;
    assign _4445 = _2333 & _4444;
    assign _4450 = _4445 & _4449;
    assign _4462 = _4450 | _4461;
    assign _4438 = f_act_en & _4437;
    assign _4439 = _4438 & f_tx_empty;
    assign _4463 = _4439 | _4462;
    assign _4468 = _4463 ? _3593 : _4466;
    assign _4470 = _3544 ? _1495 : _4468;
    assign _89 = _4470;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4466 <= _1495;
        else
            _4466 <= _89;
    end
    assign _90 = _4466;
    assign _4471 = f_act_en & _4437;
    assign _4487 = _4471 & _4486;
    assign _4492 = _4487 ? _3593 : _4490;
    assign _4494 = _3544 ? _1495 : _4492;
    assign _91 = _4494;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4490 <= _1495;
        else
            _4490 <= _91;
    end
    assign _92 = _4490;
    assign _93 = f_sweeping;
    assign _94 = f_image_valid;
    assign _8489 = { _94,
                     _93,
                     _92,
                     _90,
                     _3546 };
    assign _4504 = 4'b0010;
    assign _4503 = _1787[3:0];
    assign _4505 = _4503 == _4504;
    assign _4506 = _4505 ? _1706 : _2804;
    assign _4507 = _4502 ? _4506 : _2804;
    assign _95 = _4507;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2804 <= _1731;
        else
            _2804 <= _95;
    end
    assign _4509 = 4'b0001;
    assign _4508 = _1787[3:0];
    assign _4510 = _4508 == _4509;
    assign _4511 = _4510 ? _1706 : _2807;
    assign _4512 = _4502 ? _4511 : _2807;
    assign _96 = _4512;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2807 <= _1731;
        else
            _2807 <= _96;
    end
    assign _4513 = _1787[3:0];
    assign _4515 = _4513 == _3546;
    assign _4516 = _4515 ? _1706 : _2810;
    assign _4517 = _4502 ? _4516 : _2810;
    assign _97 = _4517;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2810 <= _1731;
        else
            _2810 <= _97;
    end
    assign _8487 = _1787[3:0];
    always @* begin
        case (_8487)
        0:
            _8503 = _2810;
        1:
            _8503 = _2807;
        2:
            _8503 = _2804;
        3:
            _8503 = _8489;
        4:
            _8503 = _3396;
        5:
            _8503 = _8491;
        6:
            _8503 = _8492;
        7:
            _8503 = _8493;
        8:
            _8503 = _8152;
        9:
            _8503 = _8160;
        10:
            _8503 = _8168;
        11:
            _8503 = _8176;
        12:
            _8503 = _8497;
        13:
            _8503 = _8499;
        14:
            _8503 = _8500;
        default:
            _8503 = _8502;
        endcase
    end
    assign _8485 = _100[15:8];
    assign _4553 = _4551 ? _3629 : _4524;
    assign _4521 = 3'b010;
    assign _4523 = f_lane0_out ? _3557 : _4521;
    assign _4524 = _3473 ? _4523 : _4520;
    assign _4554 = _2241 ? _4553 : _4524;
    assign _4556 = _2303 ? _1503 : _4554;
    assign _4558 = _3478 ? _1503 : _4556;
    assign _98 = _4558;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4520 <= _1503;
        else
            _4520 <= _98;
    end
    assign _4601 = { _970,
                     _973,
                     _976,
                     _979,
                     gnd,
                     _4520 };
    assign _4594 = _4592 ? _3629 : _4565;
    assign _4564 = f_lane1_out ? _3557 : _4521;
    assign _4565 = _3432 ? _4564 : _4561;
    assign _4595 = _2588 ? _4594 : _4565;
    assign _4597 = _2650 ? _1503 : _4595;
    assign _4599 = _3437 ? _1503 : _4597;
    assign _99 = _4599;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4561 <= _1503;
        else
            _4561 <= _99;
    end
    assign _4600 = { _984,
                     _987,
                     _1006,
                     _1013,
                     gnd,
                     _4561 };
    assign _4602 = { _4600,
                     _4601 };
    assign _100 = _4602;
    assign _8484 = _100[7:0];
    assign _8483 = _4608[23:16];
    assign _8482 = _4608[15:8];
    assign _4619 = _103[31:8];
    assign _4616 = 4'b1000;
    assign _4615 = _1787[3:0];
    assign _4617 = _4615 == _4616;
    assign _4613 = _1690 == _1503;
    assign _4611 = _1682 & _1687;
    assign _4614 = _4611 & _4613;
    assign _4618 = _4614 & _4617;
    assign _4620 = _4618 ? _4619 : _4608;
    assign _4621 = _4610 ? _4620 : _4608;
    assign _4622 = _4605 ? _4621 : _4608;
    assign _101 = _4622;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4608 <= _472;
        else
            _4608 <= _101;
    end
    assign _8481 = _4608[7:0];
    assign _4623 = 32'b00000000000000000000000000000001;
    assign _4624 = ts_reg + _4623;
    assign _102 = _4624;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            ts_reg <= _1695;
        else
            ts_reg <= _102;
    end
    assign _103 = ts_reg;
    assign _8480 = _103[7:0];
    assign _104 = _1648;
    assign _8479 = { _3285,
                     _104 };
    assign _4703 = _4699 ? _4691 : _4702;
    assign _4705 = _3544 ? _1503 : _4703;
    assign _105 = _4705;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4702 <= _1503;
        else
            _4702 <= _105;
    end
    assign _106 = _4702;
    assign _4698 = ~ _4697;
    assign _4688 = _4630 ? _3629 : _4521;
    assign _4684 = 3'b011;
    assign _4685 = _4657 ? _4684 : _3557;
    assign _4689 = _4649 ? _4688 : _4685;
    assign _4680 = 3'b101;
    assign _4679 = 3'b110;
    assign _4681 = _4669 ? _4680 : _4679;
    assign _4682 = _4674 ? _4681 : _3602;
    assign _4690 = _4665 ? _4689 : _4682;
    assign _4673 = _4672 & _4261;
    assign _4666 = _1807 | _1759;
    assign _4667 = _4666 | _4638;
    assign _4668 = _4667 | _2727;
    assign _4669 = f_sweeping & _4668;
    assign _4674 = _4669 | _4673;
    assign _4675 = _4674 | _2738;
    assign _4659 = _3331 & _1638;
    assign _4660 = ~ _4659;
    assign _4658 = f_image_valid & _3329;
    assign _4661 = _4658 & _4660;
    assign _4662 = ~ _4661;
    assign _4663 = _3314 & _4662;
    assign _4655 = _4652[1:1];
    assign _4656 = _4655 & _1907;
    assign _4713 = _1787[5:5];
    assign _4715 = _4713 == _1495;
    assign _4717 = _4715 ? _1722 : _3285;
    assign _4710 = _1787[5:5];
    assign _4712 = _4710 == _3593;
    assign _4719 = _4712 ? _1723 : _4717;
    assign _4720 = _4708 ? _4719 : _3285;
    assign _107 = _4720;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4652 <= _3285;
        else
            _4652 <= _107;
    end
    assign _4653 = _4652[0:0];
    assign _4654 = _4653 & _1835;
    assign _4657 = _4654 | _4656;
    assign _4664 = _4657 | _4663;
    assign _108 = _470;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tw_v <= _1495;
        else
            f_tw_v <= _108;
    end
    assign _4646 = _1759 | _4638;
    assign _4647 = _4646 & f_tw_v;
    assign _109 = _1644;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1715 <= _1495;
        else
            _1715 <= _109;
    end
    assign _4643 = _1644 | _1715;
    assign _4642 = _1759 & _427;
    assign _4644 = _4642 & _4643;
    assign _4640 = ~ _427;
    assign _4637 = _1690 == _4521;
    assign _4632 = _1674 == _1503;
    assign _4633 = _4605 & _4632;
    assign _4634 = _4633 & _1682;
    assign _4635 = _4634 & _1687;
    assign _4638 = _4635 & _4637;
    assign _1788 = _1787[1:0];
    assign _1790 = _1788 == _3303;
    assign _4723 = _1790 ? _3593 : _1495;
    assign _1692 = _1690 == _4521;
    assign _1693 = _1689 & _1692;
    assign _4724 = _1693 ? _4723 : _1495;
    assign _110 = _4724;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1759 <= _1495;
        else
            _1759 <= _110;
    end
    assign _4639 = _1759 | _4638;
    assign _4641 = _4639 & _4640;
    assign _4645 = _4641 | _4644;
    assign _4648 = _4645 | _4647;
    assign _4629 = ~ _427;
    assign _4628 = _1807 | _4627;
    assign _4630 = _4628 & _4629;
    assign _4649 = _4630 | _4648;
    assign _4665 = _4649 | _4664;
    assign _4676 = _4665 | _4675;
    assign _4691 = _4676 ? _4690 : _1503;
    assign _4693 = _4691 == _1503;
    assign _4694 = ~ _4693;
    assign _4699 = _4694 & _4698;
    assign _4731 = _4699 ? _3593 : _4697;
    assign _4727 = _1706[3:3];
    assign _4726 = _4399 == _3546;
    assign _4728 = _4726 ? _4727 : _1495;
    assign _4729 = _4397 ? _4728 : _1495;
    assign _111 = _4729;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3544 <= _1495;
        else
            _3544 <= _111;
    end
    assign _4733 = _3544 ? _1495 : _4731;
    assign _112 = _4733;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4697 <= _1495;
        else
            _4697 <= _112;
    end
    assign _113 = _4697;
    assign _114 = f_tx_empty;
    assign _4410 = ~ _468;
    assign _4735 = _1781 + _3395;
    assign _4736 = _470 ? _4735 : _1781;
    assign _4738 = _3334 ? _1731 : _4736;
    assign _115 = _4738;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1781 <= _1731;
        else
            _1781 <= _115;
    end
    assign _4745 = _1781 == _1729;
    assign _4747 = _4745 ? _3593 : tr_full;
    assign _468 = _467[6:6];
    assign _464 = ~ tr_full;
    assign _469 = _464 | _468;
    assign _457 = 24'b111111111111111111111111;
    assign _4741 = 24'b000000000000000000000001;
    assign _4740 = f_tr_gap + _4741;
    assign _4742 = _460 ? _4741 : _4740;
    assign _4743 = _429 ? _4742 : f_tr_gap;
    assign _116 = _4743;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tr_gap <= _472;
        else
            f_tr_gap <= _116;
    end
    assign _458 = f_tr_gap == _457;
    assign _453 = f_tr_first | _452;
    assign _459 = _453 | _458;
    assign _460 = _429 & _459;
    assign _470 = _460 & _469;
    assign _4748 = _470 ? _4747 : tr_full;
    assign _4750 = _3334 ? _1495 : _4748;
    assign _117 = _4750;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            tr_full <= _1495;
        else
            tr_full <= _117;
    end
    assign _4760 = 4'b1110;
    assign _4759 = _1787[3:0];
    assign _4761 = _4759 == _4760;
    assign _4756 = _1787[4:4];
    assign _4757 = ~ _4756;
    assign _4754 = _1787[5:5];
    assign _4752 = _1690 == _1503;
    assign _4753 = _1689 & _4752;
    assign _4755 = _4753 & _4754;
    assign _4758 = _4755 & _4757;
    assign _4762 = _4758 & _4761;
    assign _4763 = _4762 ? _1706 : _447;
    assign _118 = _4763;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _447 <= _1729;
        else
            _447 <= _118;
    end
    assign _448 = f_chg_now & _447;
    assign _450 = _448 == _1731;
    assign _451 = ~ _450;
    assign _4765 = _429 ? _1495 : f_tr_first;
    assign _4767 = _3334 ? _3593 : _4765;
    assign _119 = _4767;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tr_first <= _1495;
        else
            f_tr_first <= _119;
    end
    assign _433 = ~ f_tr_first;
    assign _428 = ~ _427;
    assign _429 = f_tr_on & _428;
    assign _434 = _429 & _433;
    assign _452 = _434 & _451;
    assign _4409 = _452 & tr_full;
    assign _4411 = _4409 & _4410;
    assign _120 = _1649;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1652 <= _1731;
        else
            _1652 <= _120;
    end
    assign _1649 = { _1648,
                     f_winner };
    assign _4406 = _1649 == _1652;
    assign _4407 = ~ _4406;
    assign _4768 = ~ _1644;
    assign _4769 = _1641 & _4768;
    assign _121 = _4769;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1644 <= _1495;
        else
            _1644 <= _121;
    end
    assign _4770 = _3334 ? _3331 : f_tr_on;
    assign _122 = _4770;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tr_on <= _1495;
        else
            f_tr_on <= _122;
    end
    assign _1640 = ~ f_tr_on;
    assign _1639 = _1634 & _1638;
    assign _1641 = _1639 & _1640;
    assign _4405 = _1641 & _1644;
    assign _4408 = _4405 & _4407;
    assign _4771 = _4408 | _4411;
    assign _4773 = _4771 ? _3593 : _2979;
    assign _4775 = _3334 ? _1495 : _4773;
    assign _123 = _4775;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2979 <= _1495;
        else
            _2979 <= _123;
    end
    assign _124 = _2979;
    assign _4376 = _244 & _3263;
    assign _4780 = _4376 ? _3593 : _4778;
    assign _4782 = _3334 ? _1495 : _4780;
    assign _125 = _4782;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4778 <= _1495;
        else
            _4778 <= _125;
    end
    assign _126 = _4778;
    assign _4783 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4783;
    assign _127 = f_pkt_drop1;
    assign _4785 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4785;
    assign _128 = f_pkt_drop0;
    assign _4792 = _128 | _127;
    assign _4790 = _353 & _4263;
    assign _4360 = ~ _4359;
    assign _4353 = f_eng_wait & f_eng_push;
    assign _4361 = _4353 & _4360;
    assign _4301 = ~ _4300;
    assign _4297 = _4293 & _4296;
    assign _4302 = _4297 & _4301;
    assign _4787 = _4302 | _4361;
    assign _129 = _4787;
    assign _4788 = f_rx_push & _910;
    assign _4789 = _4788 | _129;
    assign _4791 = _4789 | _4790;
    assign _4793 = _4791 | _4792;
    assign _4795 = _4793 ? _3593 : _2976;
    assign _4797 = _3334 ? _1495 : _4795;
    assign _130 = _4797;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2976 <= _1495;
        else
            _2976 <= _130;
    end
    assign _131 = _2976;
    assign _8477 = { _131,
                     _126,
                     _124,
                     _114,
                     _113,
                     _106 };
    assign _4798 = 4'b0100;
    assign _4799 = _4399 == _4798;
    assign _4800 = _4799 ? _1706 : _2797;
    assign _4801 = _4397 ? _4800 : _2797;
    assign _132 = _4801;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2797 <= _1731;
        else
            _2797 <= _132;
    end
    assign _8476 = { _3285,
                     _3326 };
    assign _8474 = { _3285,
                     _3321 };
    assign _133 = f_in_fetch;
    assign _134 = _4263;
    assign _135 = _3008;
    assign _8471 = ~ _135;
    assign _136 = _3063;
    assign _8470 = ~ _136;
    assign _2940 = _563[60:60];
    assign _2941 = f_in_eval & _2940;
    assign _137 = _2941;
    assign _4810 = _563[61:61];
    assign _4811 = f_entry_now & _4810;
    assign _4813 = _4811 ? _3593 : _3014;
    assign _4804 = _1706[2:2];
    assign _4803 = _4399 == _3546;
    assign _4805 = _4803 ? _4804 : _1495;
    assign _4806 = _4397 ? _4805 : _1495;
    assign _138 = _4806;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4809 <= _1495;
        else
            _4809 <= _138;
    end
    assign _4815 = _4809 ? _1495 : _4813;
    assign _4817 = _3334 ? _1495 : _4815;
    assign _139 = _4817;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3014 <= _1495;
        else
            _3014 <= _139;
    end
    assign _4834 = _141 + _3629;
    assign _4832 = _141 - _3629;
    assign _4835 = _3265 ? _4834 : _4832;
    assign _3275 = ~ _3008;
    assign _4823 = _1787[2:0];
    assign _4825 = _4823 == _4680;
    assign _4821 = _1690 == _4684;
    assign _4822 = _4819 & _4821;
    assign _4826 = _4822 & _4825;
    assign _4829 = _4826 ? _3593 : _1495;
    assign _140 = _4829;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3274 <= _1495;
        else
            _3274 <= _140;
    end
    assign _3276 = _3274 & _3275;
    assign _3263 = _141 == _3557;
    assign _3264 = ~ _3263;
    assign _3265 = _244 & _3264;
    assign _4830 = _3265 ^ _3276;
    assign _4836 = _4830 ? _4835 : _141;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4839 <= _1503;
        else
            _4839 <= _4836;
    end
    assign _141 = _4839;
    assign _3008 = _141 == _1503;
    assign _3009 = ~ _3008;
    assign _4843 = _1706[4:0];
    assign _4841 = 4'b1101;
    assign _4840 = _1787[3:0];
    assign _4842 = _4840 == _4841;
    assign _4844 = _4842 ? _4843 : _3001;
    assign _4845 = _4502 ? _4844 : _3001;
    assign _142 = _4845;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3001 <= _3071;
        else
            _3001 <= _142;
    end
    assign _3002 = { gnd,
                     _3001 };
    assign _3003 = _3002 < _354;
    assign _3004 = ~ _3003;
    assign _2998 = _2989[5:5];
    assign _3005 = _2998 & _3004;
    assign _2988 = 6'b000000;
    assign _4850 = _1706[4:0];
    assign _4849 = _1706[7:7];
    assign _4851 = { _4849,
                     _4850 };
    assign _4847 = 4'b1100;
    assign _4846 = _1787[3:0];
    assign _4848 = _4846 == _4847;
    assign _4852 = _4848 ? _4851 : _2989;
    assign _4853 = _4502 ? _4852 : _2989;
    assign _143 = _4853;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2989 <= _2988;
        else
            _2989 <= _143;
    end
    assign _2990 = _2989[4:0];
    assign _2992 = _2990 == _3071;
    assign _2994 = _2992 ? _3077 : _2990;
    assign _2995 = { gnd,
                     _2994 };
    assign _2996 = f_rx_rc < _2995;
    assign _2997 = ~ _2996;
    assign _3006 = _2997 | _3005;
    assign _3010 = _3006 | _3009;
    assign _3011 = _3010 | _2945;
    assign _3015 = _3011 | _3014;
    assign _144 = _3015;
    assign _4858 = f_policy == _3303;
    assign _4860 = _4858 ? _3593 : _2945;
    assign _4856 = f_policy == _3285;
    assign _4862 = _4856 ? _3593 : _4860;
    assign _4863 = f_viol_now ? _4862 : _2945;
    assign _4864 = _1634 ? _2945 : _4863;
    assign _4854 = _425 == _1723;
    assign _4865 = _4854 ? _4864 : _2945;
    assign _4867 = _3334 ? _1495 : _4865;
    assign _145 = _4867;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2945 <= _1495;
        else
            _2945 <= _145;
    end
    assign _146 = _2945;
    assign _8400 = f_entry_now ? _1723 : _425;
    assign _8396 = _4883 ? _1722 : _425;
    assign _8387 = f_policy == _3303;
    assign _8389 = _8387 ? _3285 : _425;
    assign _8386 = f_policy == _1723;
    assign _8391 = _8386 ? _1722 : _8389;
    assign _8385 = f_policy == _3285;
    assign _8393 = _8385 ? _3285 : _8391;
    assign _8394 = f_viol_now ? _8393 : _425;
    assign _1629 = f_chgmask3 & f_multi_eff;
    assign _1631 = _1629 == _1731;
    assign _1622 = _1577 == _1492;
    assign _1617 = 16'b0000000000000000;
    assign _1618 = _1577 == _1617;
    assign _1619 = _1618 & _1599;
    assign _1616 = _1543 == _1573;
    assign _1620 = _1616 | _1619;
    assign _1623 = _1542 ? _1622 : _1620;
    assign _1613 = _1056[3:0];
    assign _1615 = _1613 == _3546;
    assign _1624 = _1615 | _1623;
    assign _1611 = _1577 == _1492;
    assign _1607 = _1577 == _1617;
    assign _1608 = _1607 & _1599;
    assign _1605 = _1543 == _1573;
    assign _1609 = _1605 | _1608;
    assign _1612 = _1542 ? _1611 : _1609;
    assign _1603 = _1559 == _1492;
    assign _1598 = { _1510,
                     f_adjage3 };
    assign _1599 = _1540 < _1598;
    assign _1596 = _1559 == _1617;
    assign _1600 = _1596 & _1599;
    assign _1594 = _1543 == _1556;
    assign _1601 = _1594 | _1600;
    assign _1604 = _1542 ? _1603 : _1601;
    assign _1593 = _1098[104:103];
    always @* begin
        case (_1593)
        0:
            _1625 = vdd;
        1:
            _1625 = _1604;
        2:
            _1625 = _1612;
        default:
            _1625 = _1624;
        endcase
    end
    assign _1592 = ~ _1029;
    assign _1626 = _1592 | _1625;
    assign _1585 = _1098[62:62];
    assign _1584 = _1582 == _3546;
    assign _1586 = _1584 & _1585;
    assign _1587 = _1586 & f_tx_last;
    assign _1588 = ~ _1587;
    assign _1582 = _1098[61:58];
    always @* begin
        case (_1582)
        0:
            _1589 = _1588;
        1:
            _1589 = _898;
        2:
            _1589 = _902;
        3:
            _1589 = _906;
        4:
            _1589 = f_tx_empty;
        5:
            _1589 = _910;
        6:
            _1589 = f_flag6;
        7:
            _1589 = f_match_a;
        8:
            _1589 = _970;
        9:
            _1589 = _973;
        10:
            _1589 = _976;
        11:
            _1589 = _979;
        12:
            _1589 = _984;
        13:
            _1589 = f_flag13;
        14:
            _1589 = _1010;
        default:
            _1589 = f_flag15;
        endcase
    end
    assign _1590 = _1589 ^ _1585;
    assign _1577 = _1098[57:42];
    assign _1579 = _1577 == _1492;
    assign _1572 = 17'b00000000000000000;
    assign _1567 = _388[73:58];
    assign _1566 = _481[73:58];
    assign _1564 = f_beat == _3557;
    assign _1565 = f_in_fetch & _1564;
    assign _1568 = _1565 ? _1567 : _1566;
    assign _1569 = { gnd,
                     _1568 };
    assign _1570 = _1569 + _1552;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1573 <= _1572;
        else
            _1573 <= _1570;
    end
    assign _1574 = _1573 < _1543;
    assign _1575 = ~ _1574;
    assign _1559 = _1098[41:26];
    assign _1561 = _1559 == _1617;
    assign _1551 = 14'b00000000000000;
    assign _1552 = { _1551,
                     _1479 };
    assign _1548 = _388[57:42];
    assign _1547 = _481[57:42];
    assign _1545 = f_beat == _3557;
    assign _1546 = f_in_fetch & _1545;
    assign _1549 = _1546 ? _1548 : _1547;
    assign _1550 = { gnd,
                     _1549 };
    assign _1553 = _1550 + _1552;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1556 <= _1572;
        else
            _1556 <= _1553;
    end
    assign _1543 = { gnd,
                     _1540 };
    assign _1557 = _1543 < _1556;
    assign _1558 = ~ _1557;
    assign _1562 = _1558 | _1561;
    assign _1576 = _1562 & _1575;
    assign _1485 = _1098[25:24];
    always @* begin
        case (_1485)
        0:
            _1540 = f_clk0;
        1:
            _1540 = _525;
        2:
            _1540 = _528;
        default:
            _1540 = _528;
        endcase
    end
    assign _1542 = _1540 == _1492;
    assign _1580 = _1542 ? _1579 : _1576;
    assign _1534 = f_changed_all & f_chgmask3;
    assign _1536 = _1534 == _1731;
    assign _1537 = ~ _1536;
    assign _1533 = f_chgmask3 == _1731;
    assign _1538 = _1533 | _1537;
    assign _1527 = _1098[7:0];
    assign _1525 = _1098[15:8];
    assign _1526 = f_pins_s ^ _1525;
    assign _1528 = _1526 & _1527;
    assign _1530 = _1528 == _1731;
    assign _1531 = f_valid3 & _1530;
    assign _1539 = _1531 & _1538;
    assign _1581 = _1539 & _1580;
    assign _1591 = _1581 & _1590;
    assign _1627 = _1591 & _1626;
    assign _1628 = f_in_eval & _1627;
    assign _1632 = _1628 & _1631;
    assign f_fire3 = _1632 & _1113;
    assign _1078 = f_chgmask0 & f_multi_eff;
    assign _1080 = _1078 == _1731;
    assign _1066 = _879 == _1492;
    assign _1062 = _879 == _1617;
    assign _1063 = _1062 & _1040;
    assign _1060 = _533 == _875;
    assign _1064 = _1060 | _1063;
    assign _1067 = _531 ? _1066 : _1064;
    assign _1057 = _1056[3:0];
    assign _1059 = _1057 == _3546;
    assign _1068 = _1059 | _1067;
    assign _1052 = _879 == _1492;
    assign _1048 = _879 == _1617;
    assign _1049 = _1048 & _1040;
    assign _1046 = _533 == _875;
    assign _1050 = _1046 | _1049;
    assign _1053 = _531 ? _1052 : _1050;
    assign _1044 = _861 == _1492;
    assign _1039 = { _1510,
                     f_adjage0 };
    assign _1040 = _529 < _1039;
    assign _1034 = _861 == _1617;
    assign _1041 = _1034 & _1040;
    assign _1032 = _533 == _858;
    assign _1042 = _1032 | _1041;
    assign _1045 = _531 ? _1044 : _1042;
    assign _1031 = _492[104:103];
    always @* begin
        case (_1031)
        0:
            _1069 = vdd;
        1:
            _1069 = _1045;
        2:
            _1069 = _1053;
        default:
            _1069 = _1068;
        endcase
    end
    assign _1030 = ~ _1029;
    assign _1070 = _1030 | _1069;
    assign _887 = _492[62:62];
    assign _886 = _884 == _3546;
    assign _888 = _886 & _887;
    assign _892 = _888 & f_tx_last;
    assign _893 = ~ _892;
    assign _884 = _492[61:58];
    always @* begin
        case (_884)
        0:
            _1022 = _893;
        1:
            _1022 = _898;
        2:
            _1022 = _902;
        3:
            _1022 = _906;
        4:
            _1022 = f_tx_empty;
        5:
            _1022 = _910;
        6:
            _1022 = f_flag6;
        7:
            _1022 = f_match_a;
        8:
            _1022 = _970;
        9:
            _1022 = _973;
        10:
            _1022 = _976;
        11:
            _1022 = _979;
        12:
            _1022 = _984;
        13:
            _1022 = f_flag13;
        14:
            _1022 = _1010;
        default:
            _1022 = f_flag15;
        endcase
    end
    assign _1023 = _1022 ^ _887;
    assign _879 = _492[57:42];
    assign _881 = _879 == _1492;
    assign _869 = _388[121:106];
    assign _868 = _490[121:106];
    assign _866 = f_beat == _3629;
    assign _867 = f_in_fetch & _866;
    assign _870 = _867 ? _869 : _868;
    assign _871 = { gnd,
                    _870 };
    assign _872 = _871 + _854;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _875 <= _1572;
        else
            _875 <= _872;
    end
    assign _876 = _875 < _533;
    assign _877 = ~ _876;
    assign _861 = _492[41:26];
    assign _863 = _861 == _1617;
    assign _854 = { _1551,
                    _853 };
    assign _543 = _388[105:90];
    assign _542 = _490[105:90];
    assign _540 = f_beat == _3629;
    assign _541 = f_in_fetch & _540;
    assign _544 = _541 ? _543 : _542;
    assign _545 = { gnd,
                    _544 };
    assign _855 = _545 + _854;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _858 <= _1572;
        else
            _858 <= _855;
    end
    assign _533 = { gnd,
                    _529 };
    assign _859 = _533 < _858;
    assign _860 = ~ _859;
    assign _864 = _860 | _863;
    assign _878 = _864 & _877;
    assign _519 = _492[25:24];
    always @* begin
        case (_519)
        0:
            _529 = f_clk0;
        1:
            _529 = _525;
        2:
            _529 = _528;
        default:
            _529 = _528;
        endcase
    end
    assign _531 = _529 == _1492;
    assign _882 = _531 ? _881 : _878;
    assign _513 = f_changed_all & f_chgmask0;
    assign _515 = _513 == _1731;
    assign _516 = ~ _515;
    assign _503 = f_chgmask0 == _1731;
    assign _517 = _503 | _516;
    assign _496 = _492[7:0];
    assign _494 = _492[15:8];
    assign _495 = f_pins_s ^ _494;
    assign _497 = _495 & _496;
    assign _499 = _497 == _1731;
    assign _480 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _8107 = f_beat + _3629;
    assign _4884 = _4883 ? _4881 : _1648;
    assign _4871 = _3334 ? _3326 : _4870;
    assign _147 = _4871;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4870 <= _2988;
        else
            _4870 <= _147;
    end
    assign _4874 = f_policy == _1723;
    assign _4875 = _4874 ? _4870 : _1648;
    assign _4876 = f_viol_now ? _4875 : _1648;
    assign _4885 = _1634 ? _4884 : _4876;
    assign _4872 = _425 == _1723;
    assign _4886 = _4872 ? _4885 : _1648;
    assign _4887 = _3334 ? _3321 : _4886;
    assign _148 = _4887;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1648 <= _2988;
        else
            _1648 <= _148;
    end
    assign _4880 = _1098[110:105];
    assign _4879 = _1092[110:105];
    assign _4878 = _1086[110:105];
    assign _4877 = _492[110:105];
    always @* begin
        case (f_winner)
        0:
            _4881 = _4877;
        1:
            _4881 = _4878;
        2:
            _4881 = _4879;
        default:
            _4881 = _4880;
        endcase
    end
    assign _4882 = _4881 == _1648;
    assign _4883 = ~ _4882;
    assign _8103 = _4883 ? _1503 : f_beat;
    assign _8098 = f_policy == _1723;
    assign _8100 = _8098 ? _1503 : f_beat;
    assign _2963 = f_changed_all & f_watch;
    assign _2965 = _2963 == _1731;
    assign _2966 = ~ _2965;
    assign _2961 = ~ _1634;
    assign _2962 = f_in_eval & _2961;
    assign f_unexp_now = _2962 & _2966;
    assign _4891 = ~ f_amb_now;
    assign _4892 = _2960 & _4891;
    assign _4894 = _4892 ? _3593 : _4890;
    assign _4895 = _1634 ? _4890 : _4894;
    assign _4890 = f_act_en ? _1495 : _2958;
    assign _4888 = _425 == _1723;
    assign _4896 = _4888 ? _4895 : _4890;
    assign _149 = _4896;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2958 <= _1495;
        else
            _2958 <= _149;
    end
    assign _2959 = ~ _2958;
    assign _8092 = { _1510,
                     _7966 };
    assign _8088 = f_pre_fix & f_tick;
    assign _8087 = 15'b000000000000000;
    assign _8089 = { _8087,
                     _8088 };
    assign _8084 = 16'b0000000000000001;
    assign _8085 = f_clk0 + _8084;
    assign _8081 = f_clk0 == _1492;
    assign _8082 = ~ _8081;
    assign _8083 = f_tick & _8082;
    assign _8086 = _8083 ? _8085 : f_clk0;
    assign _8078 = f_ent_rst[0:0];
    assign _8079 = f_pre_fix & _8078;
    assign _8090 = _8079 ? _8089 : _8086;
    assign _7943 = _563[26:24];
    assign _7941 = _1098[93:91];
    assign _7940 = _1092[93:91];
    assign _7939 = _1086[93:91];
    assign _7938 = _492[93:91];
    assign _1424 = f_chgmask2 & f_multi_eff;
    assign _1426 = _1424 == _1731;
    assign _1417 = _1369 == _1492;
    assign _1413 = _1369 == _1617;
    assign _1414 = _1413 & _1394;
    assign _1411 = _1291 == _1365;
    assign _1415 = _1411 | _1414;
    assign _1418 = _1290 ? _1417 : _1415;
    assign _1408 = _1056[3:0];
    assign _1410 = _1408 == _3546;
    assign _1419 = _1410 | _1418;
    assign _1406 = _1369 == _1492;
    assign _1402 = _1369 == _1617;
    assign _1403 = _1402 & _1394;
    assign _1400 = _1291 == _1365;
    assign _1404 = _1400 | _1403;
    assign _1407 = _1290 ? _1406 : _1404;
    assign _1398 = _1351 == _1492;
    assign _1393 = { _1510,
                     f_adjage2 };
    assign _1394 = _1288 < _1393;
    assign _1388 = _1351 == _1617;
    assign _1395 = _1388 & _1394;
    assign _1386 = _1291 == _1348;
    assign _1396 = _1386 | _1395;
    assign _1399 = _1290 ? _1398 : _1396;
    assign _1385 = _1092[104:103];
    always @* begin
        case (_1385)
        0:
            _1420 = vdd;
        1:
            _1420 = _1399;
        2:
            _1420 = _1407;
        default:
            _1420 = _1419;
        endcase
    end
    assign _1384 = ~ _1029;
    assign _1421 = _1384 | _1420;
    assign _1377 = _1092[62:62];
    assign _1376 = _1374 == _3546;
    assign _1378 = _1376 & _1377;
    assign _1379 = _1378 & f_tx_last;
    assign _1380 = ~ _1379;
    assign _1374 = _1092[61:58];
    always @* begin
        case (_1374)
        0:
            _1381 = _1380;
        1:
            _1381 = _898;
        2:
            _1381 = _902;
        3:
            _1381 = _906;
        4:
            _1381 = f_tx_empty;
        5:
            _1381 = _910;
        6:
            _1381 = f_flag6;
        7:
            _1381 = f_match_a;
        8:
            _1381 = _970;
        9:
            _1381 = _973;
        10:
            _1381 = _976;
        11:
            _1381 = _979;
        12:
            _1381 = _984;
        13:
            _1381 = f_flag13;
        14:
            _1381 = _1010;
        default:
            _1381 = f_flag15;
        endcase
    end
    assign _1382 = _1381 ^ _1377;
    assign _1369 = _1092[57:42];
    assign _1371 = _1369 == _1492;
    assign _1359 = _388[89:74];
    assign _1358 = _484[89:74];
    assign _1356 = f_beat == _4684;
    assign _1357 = f_in_fetch & _1356;
    assign _1360 = _1357 ? _1359 : _1358;
    assign _1361 = { gnd,
                     _1360 };
    assign _1362 = _1361 + _1344;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1365 <= _1572;
        else
            _1365 <= _1362;
    end
    assign _1366 = _1365 < _1291;
    assign _1367 = ~ _1366;
    assign _1351 = _1092[41:26];
    assign _1353 = _1351 == _1617;
    assign _1344 = { _1551,
                     _1343 };
    assign _1296 = _388[73:58];
    assign _1295 = _484[73:58];
    assign _1293 = f_beat == _4684;
    assign _1294 = f_in_fetch & _1293;
    assign _1297 = _1294 ? _1296 : _1295;
    assign _1298 = { gnd,
                     _1297 };
    assign _1345 = _1298 + _1344;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1348 <= _1572;
        else
            _1348 <= _1345;
    end
    assign _1291 = { gnd,
                     _1288 };
    assign _1349 = _1291 < _1348;
    assign _1350 = ~ _1349;
    assign _1354 = _1350 | _1353;
    assign _1368 = _1354 & _1367;
    assign _1287 = _1092[25:24];
    always @* begin
        case (_1287)
        0:
            _1288 = f_clk0;
        1:
            _1288 = _525;
        2:
            _1288 = _528;
        default:
            _1288 = _528;
        endcase
    end
    assign _1290 = _1288 == _1492;
    assign _1372 = _1290 ? _1371 : _1368;
    assign _1281 = f_changed_all & f_chgmask2;
    assign _1283 = _1281 == _1731;
    assign _1284 = ~ _1283;
    assign _1280 = f_chgmask2 == _1731;
    assign _1285 = _1280 | _1284;
    assign _1274 = _1092[7:0];
    assign _1272 = _1092[15:8];
    assign _1273 = f_pins_s ^ _1272;
    assign _1275 = _1273 & _1274;
    assign _1277 = _1275 == _1731;
    assign _1278 = f_valid2 & _1277;
    assign _1286 = _1278 & _1285;
    assign _1373 = _1286 & _1372;
    assign _1383 = _1373 & _1382;
    assign _1422 = _1383 & _1421;
    assign _1423 = f_in_eval & _1422;
    assign _1427 = _1423 & _1426;
    assign f_fire2 = _1427 & _1113;
    assign _1431 = f_fire2 ? _1723 : _3303;
    assign f_policy = _563[59:58];
    assign _1112 = f_policy == _1722;
    assign f_valid3 = _1098[111:111];
    assign _1102 = f_valid3 ? f_chgmask3 : _1731;
    assign f_valid2 = _1092[111:111];
    assign _1096 = f_valid2 ? f_chgmask2 : _1731;
    assign _1090 = f_valid1 ? f_chgmask1 : _1731;
    assign _1084 = f_valid0 ? f_chgmask0 : _1731;
    assign _1085 = f_watch | _1084;
    assign _1091 = _1085 | _1090;
    assign _1097 = _1091 | _1096;
    assign f_relevant = _1097 | _1102;
    assign _1104 = f_multi_eff & f_relevant;
    assign _1106 = _1104 == _1731;
    assign _1107 = ~ _1106;
    assign f_amb_now = f_in_eval & _1107;
    assign _1109 = ~ f_amb_now;
    assign _1113 = _1109 | _1112;
    assign _1076 = f_changed & f_chg_now;
    assign _4901 = f_changed & f_chg_now;
    assign _4902 = _1075 | _4901;
    assign _4898 = _425 == _1723;
    assign _4900 = _4898 ? _1731 : _1075;
    assign _4897 = _425 == _1722;
    assign _4903 = _4897 ? _4902 : _4900;
    assign _4905 = _3334 ? _1731 : _4903;
    assign _150 = _4905;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1075 <= _1731;
        else
            _1075 <= _150;
    end
    assign f_multi_eff = _1075 | _1076;
    assign _1267 = f_chgmask1 & f_multi_eff;
    assign _1269 = _1267 == _1731;
    assign _1260 = _1212 == _1492;
    assign _1256 = _1212 == _1617;
    assign _1257 = _1256 & _1237;
    assign _1254 = _1134 == _1208;
    assign _1258 = _1254 | _1257;
    assign _1261 = _1133 ? _1260 : _1258;
    assign _1054 = 16'b1010110011100001;
    assign _4910 = _1056[10:10];
    assign _4909 = _1056[12:12];
    assign _4911 = _4909 ^ _4910;
    assign _4908 = _1056[13:13];
    assign _4912 = _4908 ^ _4911;
    assign _4907 = _1056[15:15];
    assign _4913 = _4907 ^ _4912;
    assign _4906 = _1056[14:0];
    assign _4914 = { _4906,
                     _4913 };
    assign _151 = _4914;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1056 <= _1054;
        else
            _1056 <= _151;
    end
    assign _1251 = _1056[3:0];
    assign _1253 = _1251 == _3546;
    assign _1262 = _1253 | _1261;
    assign _1249 = _1212 == _1492;
    assign _1245 = _1212 == _1617;
    assign _1246 = _1245 & _1237;
    assign _1243 = _1134 == _1208;
    assign _1247 = _1243 | _1246;
    assign _1250 = _1133 ? _1249 : _1247;
    assign _1241 = _1194 == _1492;
    assign _1236 = { _1510,
                     f_adjage1 };
    assign _1237 = _1131 < _1236;
    assign _1231 = _1194 == _1617;
    assign _1238 = _1231 & _1237;
    assign _1229 = _1134 == _1191;
    assign _1239 = _1229 | _1238;
    assign _1242 = _1133 ? _1241 : _1239;
    assign _1228 = _1086[104:103];
    always @* begin
        case (_1228)
        0:
            _1263 = vdd;
        1:
            _1263 = _1242;
        2:
            _1263 = _1250;
        default:
            _1263 = _1262;
        endcase
    end
    assign _4915 = _1637[1:0];
    assign _4916 = _3334 ? _4915 : _1027;
    assign _152 = _4916;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1027 <= _3285;
        else
            _1027 <= _152;
    end
    assign _1029 = _1027 == _1723;
    assign _1227 = ~ _1029;
    assign _1264 = _1227 | _1263;
    assign _4921 = 6'b111101;
    assign _4920 = _1787[5:0];
    assign _4922 = _4920 == _4921;
    assign _4918 = _1690 == _1503;
    assign _4919 = _1689 & _4918;
    assign _4923 = _4919 & _4922;
    assign _4924 = _4923 ? _1706 : _1016;
    assign _153 = _4924;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1016 <= _1731;
        else
            _1016 <= _153;
    end
    assign _1017 = f_rx_sr ^ _1016;
    assign _1018 = _1017 & _961;
    assign _1020 = _1018 == _1731;
    assign _4928 = _4592 ? _3593 : _4926;
    assign _4926 = _3432 ? _3593 : _1013;
    assign _4929 = _2588 ? _4928 : _4926;
    assign _4931 = _2650 ? _1495 : _4929;
    assign _4933 = _3437 ? _1495 : _4931;
    assign _154 = _4933;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1013 <= _1495;
        else
            _1013 <= _154;
    end
    assign f_flag15 = _950 ? _1020 : _1013;
    assign _5437 = _4952[7:0];
    assign _5438 = _5437 == _5236;
    assign _5403 = _4952[7:0];
    assign _5404 = _5403 + _5236;
    assign _5405 = { _1731,
                     _5404 };
    assign _5399 = 16'b1010000000000001;
    assign _5397 = _5391[15:1];
    assign _5398 = { _1495,
                     _5397 };
    assign _5400 = _5398 ^ _5399;
    assign _5394 = _5391[15:1];
    assign _5395 = { _1495,
                     _5394 };
    assign _5387 = _5381[15:1];
    assign _5388 = { _1495,
                     _5387 };
    assign _5390 = _5388 ^ _5399;
    assign _5384 = _5381[15:1];
    assign _5385 = { _1495,
                     _5384 };
    assign _5377 = _5371[15:1];
    assign _5378 = { _1495,
                     _5377 };
    assign _5380 = _5378 ^ _5399;
    assign _5374 = _5371[15:1];
    assign _5375 = { _1495,
                     _5374 };
    assign _5367 = _5361[15:1];
    assign _5368 = { _1495,
                     _5367 };
    assign _5370 = _5368 ^ _5399;
    assign _5364 = _5361[15:1];
    assign _5365 = { _1495,
                     _5364 };
    assign _5357 = _5351[15:1];
    assign _5358 = { _1495,
                     _5357 };
    assign _5360 = _5358 ^ _5399;
    assign _5354 = _5351[15:1];
    assign _5355 = { _1495,
                     _5354 };
    assign _5347 = _5341[15:1];
    assign _5348 = { _1495,
                     _5347 };
    assign _5350 = _5348 ^ _5399;
    assign _5344 = _5341[15:1];
    assign _5345 = { _1495,
                     _5344 };
    assign _5337 = _5331[15:1];
    assign _5338 = { _1495,
                     _5337 };
    assign _5340 = _5338 ^ _5399;
    assign _5334 = _5331[15:1];
    assign _5335 = { _1495,
                     _5334 };
    assign _5327 = _5321[15:1];
    assign _5328 = { _1495,
                     _5327 };
    assign _5330 = _5328 ^ _5399;
    assign _5324 = _5321[15:1];
    assign _5325 = { _1495,
                     _5324 };
    assign _5320 = { _1731,
                     _5236 };
    assign _5321 = _4952 ^ _5320;
    assign _5322 = _5321[0:0];
    assign _5331 = _5322 ? _5330 : _5325;
    assign _5332 = _5331[0:0];
    assign _5341 = _5332 ? _5340 : _5335;
    assign _5342 = _5341[0:0];
    assign _5351 = _5342 ? _5350 : _5345;
    assign _5352 = _5351[0:0];
    assign _5361 = _5352 ? _5360 : _5355;
    assign _5362 = _5361[0:0];
    assign _5371 = _5362 ? _5370 : _5365;
    assign _5372 = _5371[0:0];
    assign _5381 = _5372 ? _5380 : _5375;
    assign _5382 = _5381[0:0];
    assign _5391 = _5382 ? _5390 : _5385;
    assign _5392 = _5391[0:0];
    assign _5401 = _5392 ? _5400 : _5395;
    assign _5315 = 8'b00000111;
    assign _5312 = _5307[6:0];
    assign _5314 = { _5312,
                     _1495 };
    assign _5316 = _5314 ^ _5315;
    assign _5309 = _5307[6:0];
    assign _5311 = { _5309,
                     _1495 };
    assign _5302 = _5297[6:0];
    assign _5304 = { _5302,
                     _1495 };
    assign _5306 = _5304 ^ _5315;
    assign _5299 = _5297[6:0];
    assign _5301 = { _5299,
                     _1495 };
    assign _5292 = _5287[6:0];
    assign _5294 = { _5292,
                     _1495 };
    assign _5296 = _5294 ^ _5315;
    assign _5289 = _5287[6:0];
    assign _5291 = { _5289,
                     _1495 };
    assign _5282 = _5277[6:0];
    assign _5284 = { _5282,
                     _1495 };
    assign _5286 = _5284 ^ _5315;
    assign _5279 = _5277[6:0];
    assign _5281 = { _5279,
                     _1495 };
    assign _5272 = _5267[6:0];
    assign _5274 = { _5272,
                     _1495 };
    assign _5276 = _5274 ^ _5315;
    assign _5269 = _5267[6:0];
    assign _5271 = { _5269,
                     _1495 };
    assign _5262 = _5257[6:0];
    assign _5264 = { _5262,
                     _1495 };
    assign _5266 = _5264 ^ _5315;
    assign _5259 = _5257[6:0];
    assign _5261 = { _5259,
                     _1495 };
    assign _5252 = _5247[6:0];
    assign _5254 = { _5252,
                     _1495 };
    assign _5256 = _5254 ^ _5315;
    assign _5249 = _5247[6:0];
    assign _5251 = { _5249,
                     _1495 };
    assign _5242 = _5237[6:0];
    assign _5244 = { _5242,
                     _1495 };
    assign _5246 = _5244 ^ _5315;
    assign _5239 = _5237[6:0];
    assign _5241 = { _5239,
                     _1495 };
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5235 <= _1731;
        else
            _5235 <= _5232;
    end
    assign _4955 = _999[2:2];
    assign _5236 = _4955 ? _5235 : f_eng_d;
    assign _4954 = _4952[7:0];
    assign _5237 = _4954 ^ _5236;
    assign _5238 = _5237[7:7];
    assign _5247 = _5238 ? _5246 : _5241;
    assign _5248 = _5247[7:7];
    assign _5257 = _5248 ? _5256 : _5251;
    assign _5258 = _5257[7:7];
    assign _5267 = _5258 ? _5266 : _5261;
    assign _5268 = _5267[7:7];
    assign _5277 = _5268 ? _5276 : _5271;
    assign _5278 = _5277[7:7];
    assign _5287 = _5278 ? _5286 : _5281;
    assign _5288 = _5287[7:7];
    assign _5297 = _5288 ? _5296 : _5291;
    assign _5298 = _5297[7:7];
    assign _5307 = _5298 ? _5306 : _5301;
    assign _5308 = _5307[7:7];
    assign _5317 = _5308 ? _5316 : _5311;
    assign _5318 = { _1731,
                     _5317 };
    assign _4948 = _4934 == _1723;
    assign _4951 = _4948 ? _1492 : _1617;
    assign _5409 = _4934 == _3285;
    assign _5411 = _5409 ? _1617 : _4951;
    assign _5407 = _4943 ? _5406 : _4253;
    assign _5412 = _4937 ? _5411 : _5407;
    assign _155 = _5412;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4253 <= _1617;
        else
            _4253 <= _155;
    end
    assign _5428 = _4943 ? _1495 : _4946;
    assign _5424 = f_w_rx_pin[2:2];
    assign _5422 = f_w_rx_op == _3285;
    assign _5423 = _1634 & _5422;
    assign _5425 = _5423 & _5424;
    assign _5420 = _5419 | _245;
    assign _5426 = _5420 | _5425;
    assign _5430 = _5426 ? _3593 : _5428;
    assign _5432 = _4937 ? _1495 : _5430;
    assign _156 = _5432;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4946 <= _1495;
        else
            _4946 <= _156;
    end
    assign _4952 = _4946 ? _4951 : _4253;
    always @* begin
        case (_4934)
        0:
            _5406 = _4952;
        1:
            _5406 = _5318;
        2:
            _5406 = _5401;
        default:
            _5406 = _5405;
        endcase
    end
    assign _5436 = _5406 == _1617;
    assign _5434 = _4934 == _3303;
    assign _5439 = _5434 ? _5438 : _5436;
    assign _4939 = f_act_en & _4437;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4942 <= _1495;
        else
            _4942 <= _4939;
    end
    assign _4938 = _999[2:2];
    assign _4943 = _4938 ? _4942 : f_eng_push;
    assign _5440 = _4943 ? _5439 : _1009;
    assign _4934 = _999[1:0];
    assign _4936 = _4934 == _3285;
    assign _4937 = _3334 | _4936;
    assign _5442 = _4937 ? _1495 : _5440;
    assign _157 = _5442;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1009 <= _1495;
        else
            _1009 <= _157;
    end
    assign _5471 = _5469 ? _3593 : _1006;
    assign _5472 = _2602 ? _5471 : _1006;
    assign _5473 = _4592 ? _1006 : _5472;
    assign _5474 = _2588 ? _5473 : _1006;
    assign _5476 = _2650 ? _1495 : _5474;
    assign _5478 = _3437 ? _1495 : _5476;
    assign _158 = _5478;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1006 <= _1495;
        else
            _1006 <= _158;
    end
    assign _5482 = _1706[2:0];
    assign _5480 = 4'b1111;
    assign _5479 = _1787[3:0];
    assign _5481 = _5479 == _5480;
    assign _5483 = _5481 ? _5482 : _999;
    assign _5484 = _4502 ? _5483 : _999;
    assign _159 = _5484;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _999 <= _1503;
        else
            _999 <= _159;
    end
    assign _1000 = _999[1:0];
    assign _1002 = _1000 == _3285;
    assign _1003 = ~ _1002;
    assign _1010 = _1003 ? _1009 : _1006;
    assign _5485 = _4349 ? _5013 : f_prev_rx;
    assign _5487 = _3334 ? _1731 : _5485;
    assign _160 = _5487;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_prev_rx <= _1731;
        else
            f_prev_rx <= _160;
    end
    assign _991 = ~ f_prev_rx;
    assign _992 = f_rx_sr ^ _991;
    assign _993 = _992 & _961;
    assign _995 = _993 == _1731;
    assign _5533 = 32'b11000111000001001101110101111011;
    assign _5534 = g_crc == _5533;
    assign _5528 = g_crc[31:16];
    assign _5529 = _5528 ^ _5457;
    assign _5530 = _5529 & _5465;
    assign _5532 = _5530 == _1617;
    assign _5535 = _2651 ? _5534 : _5532;
    assign _5503 = _4583 == _5502;
    assign _5504 = ~ _5503;
    assign _5506 = _5496 ? _5505 : g_crc_bad;
    assign _5507 = _2602 ? _5506 : g_crc_bad;
    assign _5508 = _4592 ? g_crc_bad : _5507;
    assign _5509 = _2588 ? _5508 : g_crc_bad;
    assign _5511 = _2650 ? _1495 : _5509;
    assign _161 = _5511;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_crc_bad <= _1495;
        else
            g_crc_bad <= _161;
    end
    assign _5505 = g_crc_bad | _5504;
    assign _5522 = ~ _5505;
    assign _5520 = 6'b000001;
    assign _5521 = g_left_0 == _5520;
    assign _5523 = _5521 ? _5522 : _987;
    assign _5524 = _5496 ? _5523 : _987;
    assign _5525 = _2602 ? _5524 : _987;
    assign _5526 = _4592 ? _987 : _5525;
    assign _5527 = _2588 ? _5526 : _987;
    assign _5515 = ~ _3437;
    assign _5513 = ~ _2650;
    assign _5512 = g_rx_push & _5443;
    assign _5514 = _5512 & _5513;
    assign _5516 = _5514 & _5515;
    assign _162 = _5516;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_resid_chk <= _1495;
        else
            g_resid_chk <= _162;
    end
    assign _5536 = g_resid_chk ? _5535 : _5527;
    assign _5538 = _2650 ? _1495 : _5536;
    assign _5540 = _3437 ? _1495 : _5538;
    assign _163 = _5540;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _987 <= _1495;
        else
            _987 <= _163;
    end
    assign f_flag13 = _950 ? _995 : _987;
    assign _5544 = _4551 ? _3593 : _5542;
    assign _5542 = _3473 ? _3593 : _979;
    assign _5545 = _2241 ? _5544 : _5542;
    assign _5547 = _2303 ? _1495 : _5545;
    assign _5549 = _3478 ? _1495 : _5547;
    assign _164 = _5549;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _979 <= _1495;
        else
            _979 <= _164;
    end
    assign _5578 = _5576 ? _3593 : _976;
    assign _5579 = _2255 ? _5578 : _976;
    assign _5580 = _4551 ? _976 : _5579;
    assign _5581 = _2241 ? _5580 : _976;
    assign _5583 = _2303 ? _1495 : _5581;
    assign _5585 = _3478 ? _1495 : _5583;
    assign _165 = _5585;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _976 <= _1495;
        else
            _976 <= _165;
    end
    assign _5632 = g_crc_0 == _5533;
    assign _5626 = g_crc_0[31:16];
    assign _5627 = _5626 ^ _5564;
    assign _5628 = _5627 & _5572;
    assign _5630 = _5628 == _1617;
    assign _5633 = _2304 ? _5632 : _5630;
    assign _5601 = _4542 == _5600;
    assign _5602 = ~ _5601;
    assign _5604 = _5594 ? _5603 : g_crc_bad_0;
    assign _5605 = _2255 ? _5604 : g_crc_bad_0;
    assign _5606 = _4551 ? g_crc_bad_0 : _5605;
    assign _5607 = _2241 ? _5606 : g_crc_bad_0;
    assign _5609 = _2303 ? _1495 : _5607;
    assign _166 = _5609;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_crc_bad_0 <= _1495;
        else
            g_crc_bad_0 <= _166;
    end
    assign _5603 = g_crc_bad_0 | _5602;
    assign _5620 = ~ _5603;
    assign _5619 = g_left == _5520;
    assign _5621 = _5619 ? _5620 : _973;
    assign _5622 = _5594 ? _5621 : _973;
    assign _5623 = _2255 ? _5622 : _973;
    assign _5624 = _4551 ? _973 : _5623;
    assign _5625 = _2241 ? _5624 : _973;
    assign _5613 = ~ _3478;
    assign _5611 = ~ _2303;
    assign _5610 = g_rx_push_0 & _5550;
    assign _5612 = _5610 & _5611;
    assign _5614 = _5612 & _5613;
    assign _167 = _5614;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_resid_chk_0 <= _1495;
        else
            g_resid_chk_0 <= _167;
    end
    assign _5634 = g_resid_chk_0 ? _5633 : _5625;
    assign _5636 = _2303 ? _1495 : _5634;
    assign _5638 = _3478 ? _1495 : _5636;
    assign _168 = _5638;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _973 <= _1495;
        else
            _973 <= _168;
    end
    assign _5643 = 6'b111111;
    assign _5642 = _1787[5:0];
    assign _5644 = _5642 == _5643;
    assign _5640 = _1690 == _1503;
    assign _5641 = _1689 & _5640;
    assign _5645 = _5641 & _5644;
    assign _5646 = _5645 ? _1706 : _961;
    assign _169 = _5646;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _961 <= _1729;
        else
            _961 <= _169;
    end
    assign _958 = 8'b11111110;
    assign _962 = _950 ? _961 : _958;
    assign _5647 = 4'b0101;
    assign _5648 = _4399 == _5647;
    assign _5649 = _5648 ? _1706 : _953;
    assign _5650 = _4397 ? _5649 : _953;
    assign _170 = _5650;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _953 <= _1731;
        else
            _953 <= _170;
    end
    assign _954 = _953[6:0];
    assign _955 = { _954,
                    gnd };
    assign _950 = _467[7:7];
    assign _956 = _950 ? _953 : _955;
    assign _957 = f_rx_sr ^ _956;
    assign _963 = _957 & _962;
    assign f_match_a = _963 == _1731;
    assign _946 = _932[7:7];
    assign _944 = _932[6:6];
    assign _942 = _932[5:5];
    assign _940 = _932[4:4];
    assign _938 = _932[3:3];
    assign _936 = _932[2:2];
    assign _934 = _932[1:1];
    assign _5665 = f_w_rx_op == _1723;
    assign _5663 = f_w_rx_op == _1722;
    assign _5666 = _5663 | _5665;
    assign _5667 = _1634 & _5666;
    assign _5743 = _5667 ? _5742 : _1731;
    assign _5745 = _5661 ? _1731 : _5743;
    assign _171 = _5745;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _932 <= _1731;
        else
            _932 <= _171;
    end
    assign _933 = _932[0:0];
    assign _935 = _933 ^ _934;
    assign _937 = _935 ^ _936;
    assign _939 = _937 ^ _938;
    assign _941 = _939 ^ _940;
    assign _943 = _941 ^ _942;
    assign _945 = _943 ^ _944;
    assign _947 = _945 ^ _946;
    assign _5657 = f_w_rx_pin[1:1];
    assign _5656 = f_w_rx_op == _3303;
    assign _5658 = _5656 & _5657;
    assign _5653 = f_w_rx_pin[2:2];
    assign _5652 = f_w_rx_op == _3285;
    assign _5654 = _5652 & _5653;
    assign _5659 = _5654 | _5658;
    assign _5660 = _1634 & _5659;
    assign _5661 = _3334 | _5660;
    assign _5747 = _5661 ? _1495 : _948;
    assign _172 = _5747;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _929 <= _1495;
        else
            _929 <= _172;
    end
    assign _948 = _929 ^ _947;
    assign _925 = f_rx_sr[7:7];
    assign _923 = f_rx_sr[6:6];
    assign _921 = f_rx_sr[5:5];
    assign _919 = f_rx_sr[4:4];
    assign _917 = f_rx_sr[3:3];
    assign _915 = f_rx_sr[2:2];
    assign _913 = f_rx_sr[1:1];
    assign _912 = f_rx_sr[0:0];
    assign _914 = _912 ^ _913;
    assign _916 = _914 ^ _915;
    assign _918 = _916 ^ _917;
    assign _920 = _918 ^ _919;
    assign _922 = _920 ^ _921;
    assign _924 = _922 ^ _923;
    assign _926 = _924 ^ _925;
    assign _911 = _467[3:3];
    assign f_flag6 = _911 ? _948 : _926;
    assign _5786 = f_rx_used + _5520;
    assign _5784 = f_rx_used - _5520;
    assign _5787 = _3046 ? _5786 : _5784;
    assign _5780 = f_rx_rc - _5520;
    assign _5781 = _3065 ? _5780 : f_rx_rc;
    assign _5776 = ~ _245;
    assign _5769 = ~ f_eng_push;
    assign _5770 = _5419 & _5769;
    assign _5758 = _5419 & f_eng_push;
    assign _5757 = _5756 | _5419;
    assign _5759 = _4359 ? _5758 : _5757;
    assign _5752 = ~ _4359;
    assign _5753 = _5752 & _5419;
    assign _5760 = f_eng_wait ? _5759 : _5753;
    assign _5749 = ~ f_eng_push;
    assign _5748 = ~ f_eng_wait;
    assign _5750 = _5748 & _5749;
    assign _5751 = _245 | _5750;
    assign _5762 = _5751 ? _1495 : _5760;
    assign _173 = _5762;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5756 <= _1495;
        else
            _5756 <= _173;
    end
    assign _5771 = _5756 | _5770;
    assign _5768 = f_eng_wait & _4359;
    assign _5772 = _5768 & _5771;
    assign _5765 = ~ f_eng_push;
    assign _5766 = _5765 | _4359;
    assign _5415 = f_w_rx_pin[1:1];
    assign _5413 = ~ f_entry_now;
    assign _5414 = _4337 & _5413;
    assign _5416 = _5414 & _5415;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5419 <= _1495;
        else
            _5419 <= _5416;
    end
    assign _5763 = ~ f_eng_wait;
    assign _5764 = _5763 & _5419;
    assign _5767 = _5764 & _5766;
    assign _5773 = _5767 | _5772;
    assign _174 = _5773;
    assign _5777 = _174 & _5776;
    assign _5775 = ~ _5774;
    assign _5778 = _5775 | _5777;
    assign _5789 = _5778 ? _5788 : _5781;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5792 <= _2988;
        else
            _5792 <= _5789;
    end
    assign f_rx_rc = _5792;
    assign _3063 = f_rx_rc == _2988;
    assign _3064 = ~ _3063;
    assign _5794 = _1690 == _4680;
    assign _4818 = _1677 & _1682;
    assign _4819 = _4818 & _1687;
    assign _5795 = _4819 & _5794;
    assign _5798 = _5795 ? _3593 : _1495;
    assign _176 = _5798;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3061 <= _1495;
        else
            _3061 <= _176;
    end
    assign _3065 = _3061 & _3064;
    assign _3045 = ~ _245;
    assign _3043 = ~ _910;
    assign _5805 = ~ _5804;
    assign _5801 = f_eng_wait | f_eng_push;
    assign _5799 = _4293 | _4296;
    assign _5800 = _4260 | _5799;
    assign _5802 = _5800 | _5801;
    assign _5806 = _5802 & _5805;
    assign f_rx_push = _5806;
    assign _3044 = f_rx_push & _3043;
    assign _3046 = _3044 & _3045;
    assign _5782 = _3046 ^ _3065;
    assign _5788 = _5782 ? _5787 : f_rx_used;
    assign _5807 = _245 ? _5781 : _5788;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5810 <= _2988;
        else
            _5810 <= _5807;
    end
    assign f_rx_used = _5810;
    assign _910 = f_rx_used == _3550;
    assign _906 = f_rx_sr[0:0];
    assign _5830 = f_tx_sr[7:1];
    assign _5831 = { vdd,
                     _5830 };
    assign _5826 = f_tx_sr[7:4];
    assign _5827 = { _5480,
                     _5826 };
    assign _5823 = f_tx_sr[7:2];
    assign _5824 = { _3303,
                     _5823 };
    assign _5820 = f_tx_sr[7:1];
    assign _5821 = { vdd,
                     _5820 };
    assign _3393 = f_w_rx_pin[1:0];
    assign _3386 = f_w_rx_op == _3285;
    assign _3394 = _3386 ? _3393 : _3285;
    always @* begin
        case (_3394)
        0:
            _5829 = _5821;
        1:
            _5829 = _5824;
        2:
            _5829 = _5827;
        default:
            _5829 = _1729;
        endcase
    end
    assign _5832 = f_entry_now ? _5831 : _5829;
    assign _5818 = _5232[7:7];
    assign _5817 = _5232[6:6];
    assign _5816 = _5232[5:5];
    assign _5815 = _5232[4:4];
    assign _5814 = _5232[3:3];
    assign _5813 = _5232[2:2];
    assign _5812 = _5232[1:1];
    assign _5811 = _5232[0:0];
    assign _5819 = { _5811,
                     _5812,
                     _5813,
                     _5814,
                     _5815,
                     _5816,
                     _5817,
                     _5818 };
    assign _5232 = f_tx_empty ? _1729 : _5230;
    always @* begin
        case (f_a_tx_op)
        0:
            _5833 = f_tx_sr;
        1:
            _5833 = _5232;
        2:
            _5833 = _5819;
        default:
            _5833 = _5832;
        endcase
    end
    assign _5834 = f_act_en ? _5833 : f_tx_sr;
    assign _179 = _5834;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tx_sr <= _1731;
        else
            f_tx_sr <= _179;
    end
    assign _902 = f_tx_sr[0:0];
    assign _5835 = 8'b00001000;
    assign _5839 = _4399 == _5480;
    assign _5840 = _5839 ? _1706 : _5837;
    assign _5841 = _4397 ? _5840 : _5837;
    assign _180 = _5841;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5837 <= _5835;
        else
            _5837 <= _180;
    end
    assign _5860 = _896 + _3395;
    assign _5846 = _4399 == _4760;
    assign _5847 = _5846 ? _1706 : _5844;
    assign _5848 = _4397 ? _5847 : _5844;
    assign _181 = _5848;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5844 <= _5315;
        else
            _5844 <= _181;
    end
    assign _5858 = _1637[7:7];
    assign _5861 = _5858 ? _5860 : _5844;
    assign _5857 = _896 - _3395;
    assign _5854 = _563[30:29];
    assign _5852 = _1098[99:98];
    assign _5851 = _1092[99:98];
    assign _5850 = _1086[99:98];
    assign _5849 = _492[99:98];
    always @* begin
        case (f_winner)
        0:
            _5853 = _5849;
        1:
            _5853 = _5850;
        2:
            _5853 = _5851;
        default:
            _5853 = _5852;
        endcase
    end
    assign _5855 = f_entry_now ? _5854 : _5853;
    always @* begin
        case (_5855)
        0:
            _5862 = _896;
        1:
            _5862 = _5857;
        2:
            _5862 = _5861;
        default:
            _5862 = _5837;
        endcase
    end
    assign _5863 = f_act_en ? _5862 : _896;
    assign _182 = _5863;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _896 <= _1731;
        else
            _896 <= _182;
    end
    assign _898 = _896 == _1731;
    assign f_tx_head_mark = _5229[8:8];
    assign _7922 = _354 + _5520;
    assign _7920 = _354 - _5520;
    assign _7923 = _5035 ? _7922 : _7920;
    assign _4263 = _354 == _3550;
    assign _5034 = ~ _4263;
    assign _5031 = ~ _4261;
    assign _5869 = _5866 ? _3593 : _1495;
    assign _183 = _5869;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4672 <= _1495;
        else
            _4672 <= _183;
    end
    assign _5032 = _4672 & _5031;
    assign _4258 = _1820 & _1824;
    assign _4259 = ~ _4258;
    assign _2354 = ~ g_rx_push_0;
    assign _2348 = g_bitpos + _3629;
    assign _2343 = ~ _2254;
    assign g_tx_bit = _2333 & _2341;
    assign _2344 = g_tx_bit & _2343;
    assign _2345 = _2344 & g_data_left;
    assign _2346 = _2295 | _2345;
    assign _2349 = _2346 ? _2348 : g_bitpos;
    assign _2351 = _2349 == _1503;
    assign _2352 = ~ _2351;
    assign _2314 = ~ _2304;
    assign _2313 = _2312 & _1824;
    assign _2315 = _2313 & _2314;
    assign _2353 = _2315 & _2352;
    assign _2355 = _2353 & _2354;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2358 <= _1495;
        else
            _2358 <= _2355;
    end
    assign _2305 = _2303 & _2304;
    assign _2306 = ~ _2305;
    assign _2300 = g_bitpos == _3602;
    assign _2287 = g_cnt[5:0];
    assign _2292 = _2287 < _2291;
    assign _2293 = ~ _2292;
    assign _2283 = g_cnt[15:6];
    assign _2285 = _2283 == _1507;
    assign _2286 = ~ _2285;
    assign _2294 = _2286 | _2293;
    assign _2260 = ~ g_hunt;
    assign _7909 = ~ _2028;
    assign _7910 = _1824 & _7909;
    assign _7911 = _7910 | _2317;
    assign _7914 = _7911 ? _1722 : _1723;
    assign _7902 = ~ _2341;
    assign _7903 = _2333 & _7902;
    assign _7904 = _970 | _7903;
    assign _7905 = _7904 | _7894;
    assign _7907 = _7905 ? _1723 : _7901;
    assign _7888 = g_run + _3629;
    assign _7885 = g_run + _3629;
    assign _7881 = vdd == g_last_0;
    assign _7879 = g_run == _1503;
    assign _7880 = ~ _7879;
    assign _7882 = _7880 & _7881;
    assign _7886 = _7882 ? _7885 : _3629;
    assign _7877 = _2245 == _1723;
    assign _7889 = _7877 ? _7888 : _7886;
    assign _7890 = _7889 == _2252;
    assign _7871 = g_run + _3629;
    assign _7867 = gnd == g_last_0;
    assign _7865 = g_run == _1503;
    assign _7866 = ~ _7865;
    assign _7868 = _7866 & _7867;
    assign _7872 = _7868 ? _7871 : _3629;
    assign _7863 = _2245 == _1723;
    assign _7874 = _7863 ? _1503 : _7872;
    assign _7875 = _7874 == _2252;
    assign _7891 = _4542 ? _7890 : _7875;
    assign _7892 = _2248 & _7891;
    assign _7893 = ~ _7892;
    assign _7859 = g_left == _5520;
    assign _7857 = g_left == _2988;
    assign _7860 = _5594 ? _7859 : _7857;
    assign _7852 = g_cnt + _8084;
    assign _7853 = _7852 == _2280;
    assign _7850 = g_cnt == _2280;
    assign _7854 = _2282 ? _7853 : _7850;
    assign _7848 = ~ _4551;
    assign _7846 = ~ g_hunt;
    assign _7847 = _2241 & _7846;
    assign _7849 = _7847 & _7848;
    assign _7855 = _7849 & _7854;
    assign _7861 = _7855 & _7860;
    assign _7894 = _7861 & _7893;
    assign _7896 = _7894 ? _3303 : _7845;
    assign _7898 = _4551 ? _3285 : _7896;
    assign _7842 = _2341 ? _7840 : _3303;
    assign _7836 = _1832 & _2051;
    assign _7838 = _7836 ? _1723 : g_mode_0;
    assign _7840 = _2319 ? _1723 : _7838;
    assign _7843 = _2333 ? _7842 : _7840;
    assign _5901 = _2341 ? _5900 : _5872;
    assign _5902 = _2333 ? _5901 : _5872;
    assign _184 = _5902;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5872 <= _1495;
        else
            _5872 <= _184;
    end
    assign _5914 = ~ _5900;
    assign _5912 = ~ f_lane0_out;
    assign _5913 = _5900 ? f_lane0_out : _5912;
    always @* begin
        case (_2052)
        0:
            _5915 = _5900;
        1:
            _5915 = _5913;
        2:
            _5915 = _5914;
        default:
            _5915 = _5900;
        endcase
    end
    assign _5916 = _2341 ? _5915 : _3593;
    assign _5917 = _2333 ? _5916 : f_lane0_out;
    assign _5909 = ~ _2332;
    assign _5906 = _2052 == _1723;
    assign _5903 = ~ _1824;
    assign _5904 = _1834 & _5903;
    assign _5907 = _5904 & _5906;
    assign _5908 = _5907 & _2240;
    assign _5910 = _5908 & _5909;
    assign _5918 = _5910 ? _5872 : _5917;
    assign _5920 = _3473 ? _3593 : _5918;
    assign _5922 = _2312 ? _3593 : _5920;
    assign _5924 = _2303 ? _3593 : _5922;
    assign _5926 = _3478 ? _3593 : _5924;
    assign _185 = _5926;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _185;
    end
    assign _3471 = _2044 == f_lane0_out;
    assign _3472 = ~ _3471;
    assign _3467 = _2052 == _1723;
    assign _3468 = ~ _3467;
    assign _3464 = ~ _2022;
    assign _3462 = _1823[6:6];
    assign _7810 = ~ _2381;
    assign _7811 = _1896 & _7810;
    assign _7812 = _7811 | _2664;
    assign _7815 = _7812 ? _1722 : _1723;
    assign _7803 = ~ _2688;
    assign _7804 = _2680 & _7803;
    assign _7805 = _984 | _7804;
    assign _7806 = _7805 | _7795;
    assign _7808 = _7806 ? _1723 : _7802;
    assign _7789 = g_run_0 + _3629;
    assign _7786 = g_run_0 + _3629;
    assign _7782 = vdd == g_last;
    assign _7780 = g_run_0 == _1503;
    assign _7781 = ~ _7780;
    assign _7783 = _7781 & _7782;
    assign _7787 = _7783 ? _7786 : _3629;
    assign _7778 = _2592 == _1723;
    assign _7790 = _7778 ? _7789 : _7787;
    assign _7791 = _7790 == _2599;
    assign _7772 = g_run_0 + _3629;
    assign _7768 = gnd == g_last;
    assign _7766 = g_run_0 == _1503;
    assign _7767 = ~ _7766;
    assign _7769 = _7767 & _7768;
    assign _7773 = _7769 ? _7772 : _3629;
    assign _7764 = _2592 == _1723;
    assign _7775 = _7764 ? _1503 : _7773;
    assign _7776 = _7775 == _2599;
    assign _7792 = _4583 ? _7791 : _7776;
    assign _7793 = _2595 & _7792;
    assign _7794 = ~ _7793;
    assign _7760 = g_left_0 == _5520;
    assign _7758 = g_left_0 == _2988;
    assign _7761 = _5496 ? _7760 : _7758;
    assign _7753 = g_cnt_0 + _8084;
    assign _7754 = _7753 == _2627;
    assign _7751 = g_cnt_0 == _2627;
    assign _7755 = _2629 ? _7754 : _7751;
    assign _7749 = ~ _4592;
    assign _7747 = ~ g_hunt_0;
    assign _7748 = _2588 & _7747;
    assign _7750 = _7748 & _7749;
    assign _7756 = _7750 & _7755;
    assign _7762 = _7756 & _7761;
    assign _7795 = _7762 & _7794;
    assign _7797 = _7795 ? _3303 : _7746;
    assign _7799 = _4592 ? _3285 : _7797;
    assign _7743 = _2688 ? _7741 : _3303;
    assign _7737 = _1904 & _2404;
    assign _7739 = _7737 ? _1723 : g_mode;
    assign _7741 = _2666 ? _1723 : _7739;
    assign _7744 = _2680 ? _7743 : _7741;
    assign _7746 = _3432 ? _3285 : _7744;
    assign _2551 = _2545 == _1617;
    assign _2548 = _2464 == _2545;
    assign _2539 = _2428[15:2];
    assign _2540 = { _3285,
                     _2539 };
    assign _2536 = _2428[15:1];
    assign _2537 = { _1495,
                     _2536 };
    assign _2541 = _2537 + _2540;
    assign _2533 = _2428[15:1];
    assign _2534 = { _1495,
                     _2533 };
    assign _2531 = _1896 & _2407;
    assign _2542 = _2531 ? _2541 : _2534;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2545 <= _1617;
        else
            _2545 <= _2542;
    end
    assign _2546 = g_ph_0 == _2545;
    assign _2530 = ~ _2529;
    assign _2547 = _2530 & _2546;
    assign _2549 = _2523 ? _2548 : _2547;
    assign _2552 = _2417 ? _2551 : _2549;
    assign _7693 = ~ _2503;
    assign _7691 = ~ _4572;
    assign _7689 = ~ _2381;
    assign _7690 = _2407 & _7689;
    assign _7692 = _7690 & _7691;
    assign _7694 = _7692 & _7693;
    assign _7687 = ~ _5468;
    assign _7688 = g_hunt_0 & _7687;
    assign _7695 = _7688 & _7694;
    assign _7696 = _2602 ? _7695 : _7686;
    assign _4590 = _4583 == _4589;
    assign _4591 = ~ _4590;
    assign _2599 = _2591[4:2];
    assign _7666 = g_run_0 + _3629;
    assign _7667 = _4583 ? _7666 : _1503;
    assign _7662 = g_run_0 + _3629;
    assign _7658 = _4583 == g_last;
    assign _7656 = g_run_0 == _1503;
    assign _7657 = ~ _7656;
    assign _7659 = _7657 & _7658;
    assign _7663 = _7659 ? _7662 : _3629;
    assign _7654 = _2592 == _1723;
    assign _7668 = _7654 ? _7667 : _7663;
    assign _7669 = _4592 ? _7652 : _7668;
    assign _7648 = g_run_0 + _3629;
    assign _7649 = _5957 ? _7648 : _1503;
    assign _7644 = g_run_0 + _3629;
    assign _7640 = _5957 == g_last;
    assign _7638 = g_run_0 == _1503;
    assign _7639 = ~ _7638;
    assign _7641 = _7639 & _7640;
    assign _7645 = _7641 ? _7644 : _3629;
    assign _7636 = _2592 == _1723;
    assign _7650 = _7636 ? _7649 : _7645;
    assign _7651 = _2688 ? _7650 : g_run_0;
    assign _2668 = ~ _1896;
    assign _7621 = ~ _1944;
    assign _1951 = f_pkt_tx_req1 | _1950;
    assign _1845 = ~ _1844;
    assign _7227 = _1844 ? _3593 : _1839;
    assign _4473 = ~ _4449;
    assign _2237 = f_strobes[7:7];
    assign _2236 = f_strobes[6:6];
    assign _2235 = f_strobes[5:5];
    assign _2234 = f_strobes[4:4];
    assign _2233 = f_strobes[3:3];
    assign _2232 = f_strobes[2:2];
    assign _2231 = f_strobes[1:1];
    assign _3451 = ~ _2679;
    assign _3444 = _2680 & _3443;
    assign _6161 = _3444 ? _2688 : g_ck_slot;
    assign _5958 = _2688 ? _5957 : _5929;
    assign _5959 = _2680 ? _5958 : _5929;
    assign _186 = _5959;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5929 <= _1495;
        else
            _5929 <= _186;
    end
    assign _6148 = ~ _5957;
    assign _6146 = ~ f_lane1_out;
    assign _6147 = _5957 ? f_lane1_out : _6146;
    assign _5962 = _4592 ? _5961 : _4583;
    assign _5960 = _2688 ? _5957 : g_last;
    assign _5961 = _2680 ? _5960 : g_last;
    assign _5963 = _2588 ? _5962 : _5961;
    assign _5965 = _2650 ? _3593 : _5963;
    assign _187 = _5965;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_last <= vdd;
        else
            g_last <= _187;
    end
    assign _4588 = ~ g_last;
    assign _4585 = _2592 == _1722;
    assign _4589 = _4585 ? _4588 : gnd;
    assign _5954 = _5946[7:7];
    assign _5953 = _5946[6:6];
    assign _5952 = _5946[5:5];
    assign _5951 = _5946[4:4];
    assign _5950 = _5946[3:3];
    assign _5949 = _5946[2:2];
    assign _5948 = _5946[1:1];
    assign _5944 = _5936[7:7];
    assign _5943 = _5936[6:6];
    assign _5942 = _5936[5:5];
    assign _5941 = _5936[4:4];
    assign _5940 = _5936[3:3];
    assign _5939 = _5936[2:2];
    assign _5938 = _5936[1:1];
    assign _5937 = _5936[0:0];
    assign _5945 = { _5937,
                     _5938,
                     _5939,
                     _5940,
                     _5941,
                     _5942,
                     _5943,
                     _5944 };
    assign _5946 = _5930 ? _5936 : _5945;
    assign _5947 = _5946[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5955 = _5947;
        1:
            _5955 = _5948;
        2:
            _5955 = _5949;
        3:
            _5955 = _5950;
        4:
            _5955 = _5951;
        5:
            _5955 = _5952;
        6:
            _5955 = _5953;
        default:
            _5955 = _5954;
        endcase
    end
    assign _5501 = _1895[7:7];
    assign _5976 = _349[1:1];
    assign _5977 = ~ _5976;
    assign _5972 = _1787[4:0];
    assign _5974 = _5972 == _3143;
    assign _5969 = _1787[5:5];
    assign _5971 = _5969 == _3593;
    assign _5975 = _5971 & _5974;
    assign _5978 = _5975 & _5977;
    assign _5979 = _5978 ? _1706 : _5968;
    assign _5980 = _4708 ? _5979 : _5968;
    assign _188 = _5980;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5968 <= _1731;
        else
            _5968 <= _188;
    end
    assign _5991 = _349[1:1];
    assign _5992 = ~ _5991;
    assign _5987 = _1787[4:0];
    assign _5989 = _5987 == _3149;
    assign _5984 = _1787[5:5];
    assign _5986 = _5984 == _3593;
    assign _5990 = _5986 & _5989;
    assign _5993 = _5990 & _5992;
    assign _5994 = _5993 ? _1706 : _5983;
    assign _5995 = _4708 ? _5994 : _5983;
    assign _189 = _5995;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5983 <= _1731;
        else
            _5983 <= _189;
    end
    assign _6006 = _349[1:1];
    assign _6007 = ~ _6006;
    assign _6002 = _1787[4:0];
    assign _6004 = _6002 == _3155;
    assign _5999 = _1787[5:5];
    assign _6001 = _5999 == _3593;
    assign _6005 = _6001 & _6004;
    assign _6008 = _6005 & _6007;
    assign _6009 = _6008 ? _1706 : _5998;
    assign _6010 = _4708 ? _6009 : _5998;
    assign _190 = _6010;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5998 <= _1731;
        else
            _5998 <= _190;
    end
    assign _6021 = _349[1:1];
    assign _6022 = ~ _6021;
    assign _6017 = _1787[4:0];
    assign _6019 = _6017 == _3161;
    assign _6014 = _1787[5:5];
    assign _6016 = _6014 == _3593;
    assign _6020 = _6016 & _6019;
    assign _6023 = _6020 & _6022;
    assign _6024 = _6023 ? _1706 : _6013;
    assign _6025 = _4708 ? _6024 : _6013;
    assign _191 = _6025;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6013 <= _1731;
        else
            _6013 <= _191;
    end
    assign _6133 = { _6013,
                     _5998,
                     _5983,
                     _5968 };
    assign _6126 = g_crc[30:0];
    assign _6128 = { _6126,
                     _1495 };
    assign _6119 = g_crc[31:31];
    assign _6120 = _4583 ^ _6119;
    assign _6122 = _6120 ? _6095 : _1695;
    assign _6116 = g_crc[30:0];
    assign _6118 = { _6116,
                     _1495 };
    assign _6123 = _6118 ^ _6122;
    assign _6108 = g_cnt_0[5:0];
    assign _6113 = _6108 < _6112;
    assign _6114 = ~ _6113;
    assign _6103 = g_cnt_0[15:6];
    assign _6105 = _6103 == _1507;
    assign _6106 = ~ _6105;
    assign _6102 = ~ _5443;
    assign _6107 = _6102 | _6106;
    assign _6115 = _6107 | _6114;
    assign _6124 = _6115 ? _6123 : _6101;
    assign _6125 = _2629 ? _6124 : _6101;
    assign _6129 = _5496 ? _6128 : _6125;
    assign _6130 = _2602 ? _6129 : _6101;
    assign _6131 = _4592 ? _6101 : _6130;
    assign _6036 = _349[1:1];
    assign _6037 = ~ _6036;
    assign _6032 = _1787[4:0];
    assign _6034 = _6032 == _3119;
    assign _6029 = _1787[5:5];
    assign _6031 = _6029 == _3593;
    assign _6035 = _6031 & _6034;
    assign _6038 = _6035 & _6037;
    assign _6039 = _6038 ? _1706 : _6028;
    assign _6040 = _4708 ? _6039 : _6028;
    assign _192 = _6040;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6028 <= _1731;
        else
            _6028 <= _192;
    end
    assign _6051 = _349[1:1];
    assign _6052 = ~ _6051;
    assign _6047 = _1787[4:0];
    assign _6049 = _6047 == _3125;
    assign _6044 = _1787[5:5];
    assign _6046 = _6044 == _3593;
    assign _6050 = _6046 & _6049;
    assign _6053 = _6050 & _6052;
    assign _6054 = _6053 ? _1706 : _6043;
    assign _6055 = _4708 ? _6054 : _6043;
    assign _193 = _6055;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6043 <= _1731;
        else
            _6043 <= _193;
    end
    assign _6066 = _349[1:1];
    assign _6067 = ~ _6066;
    assign _6062 = _1787[4:0];
    assign _6064 = _6062 == _3131;
    assign _6059 = _1787[5:5];
    assign _6061 = _6059 == _3593;
    assign _6065 = _6061 & _6064;
    assign _6068 = _6065 & _6067;
    assign _6069 = _6068 ? _1706 : _6058;
    assign _6070 = _4708 ? _6069 : _6058;
    assign _194 = _6070;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6058 <= _1731;
        else
            _6058 <= _194;
    end
    assign _6081 = _349[1:1];
    assign _6082 = ~ _6081;
    assign _6077 = _1787[4:0];
    assign _6079 = _6077 == _3137;
    assign _6074 = _1787[5:5];
    assign _6076 = _6074 == _3593;
    assign _6080 = _6076 & _6079;
    assign _6083 = _6080 & _6082;
    assign _6084 = _6083 ? _1706 : _6073;
    assign _6085 = _4708 ? _6084 : _6073;
    assign _195 = _6085;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6073 <= _1731;
        else
            _6073 <= _195;
    end
    assign _6095 = { _6073,
                     _6058,
                     _6043,
                     _6028 };
    assign _6092 = g_crc[31:31];
    assign _6093 = _5957 ^ _6092;
    assign _6096 = _6093 ? _6095 : _1695;
    assign _6089 = g_crc[30:0];
    assign _6091 = { _6089,
                     _1495 };
    assign _6097 = _6091 ^ _6096;
    assign _6086 = g_crc[30:0];
    assign _6088 = { _6086,
                     _1495 };
    assign _6098 = g_data_left_0 ? _6097 : _6088;
    assign _6099 = _2601 ? g_crc : _6098;
    assign _6100 = _2688 ? _6099 : g_crc;
    assign _6101 = _2680 ? _6100 : g_crc;
    assign _6132 = _2588 ? _6131 : _6101;
    assign _6134 = _2650 ? _6133 : _6132;
    assign _6136 = _3437 ? _1695 : _6134;
    assign _196 = _6136;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_crc <= _1695;
        else
            g_crc <= _196;
    end
    assign _5500 = g_crc[31:31];
    assign _5502 = _5500 ^ _5501;
    assign _5956 = g_data_left_0 ? _5955 : _5502;
    assign _5957 = _2601 ? _4589 : _5956;
    always @* begin
        case (_2405)
        0:
            _6149 = _5957;
        1:
            _6149 = _6147;
        2:
            _6149 = _6148;
        default:
            _6149 = _5957;
        endcase
    end
    assign _6150 = _2688 ? _6149 : _3593;
    assign _6151 = _2680 ? _6150 : f_lane1_out;
    assign _2584 = f_strobes[7:7];
    assign _2583 = f_strobes[6:6];
    assign _2582 = f_strobes[5:5];
    assign _2581 = f_strobes[4:4];
    assign _2580 = f_strobes[3:3];
    assign _2579 = f_strobes[2:2];
    assign _2578 = f_strobes[1:1];
    assign _2577 = f_strobes[0:0];
    assign _2576 = _2378[6:4];
    always @* begin
        case (_2576)
        0:
            f_samp1 = _2577;
        1:
            f_samp1 = _2578;
        2:
            f_samp1 = _2579;
        3:
            f_samp1 = _2580;
        4:
            f_samp1 = _2581;
        5:
            f_samp1 = _2582;
        6:
            f_samp1 = _2583;
        default:
            f_samp1 = _2584;
        endcase
    end
    assign _2573 = ~ _2567;
    assign _2574 = _2570 & _2573;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2570 <= _1495;
        else
            _2570 <= _2567;
    end
    assign _2571 = ~ _2570;
    assign _2563 = _437[7:7];
    assign _2562 = _437[6:6];
    assign _2561 = _437[5:5];
    assign _2560 = _437[4:4];
    assign _2559 = _437[3:3];
    assign _2558 = _437[2:2];
    assign _2557 = _437[1:1];
    assign _2556 = _437[0:0];
    assign _2555 = _2384[2:0];
    always @* begin
        case (_2555)
        0:
            _2564 = _2556;
        1:
            _2564 = _2557;
        2:
            _2564 = _2558;
        3:
            _2564 = _2559;
        4:
            _2564 = _2560;
        5:
            _2564 = _2561;
        6:
            _2564 = _2562;
        default:
            _2564 = _2563;
        endcase
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2567 <= _1495;
        else
            _2567 <= _2564;
    end
    assign _2572 = _2567 & _2571;
    assign _2554 = _1895[2:2];
    assign _2575 = _2554 ? _2574 : _2572;
    assign _2586 = _2380 ? f_samp1 : _2575;
    assign _2675 = g_ph_0 == _1617;
    assign _2672 = ~ _2529;
    assign _2671 = ~ _2523;
    assign _2673 = _2671 & _2672;
    assign _2676 = _2673 & _2675;
    assign _2677 = _2417 ? vdd : _2676;
    assign _2670 = ~ _2413;
    assign _2678 = _2670 & _2677;
    assign _2679 = _2381 ? _2586 : _2678;
    assign _6143 = ~ _2679;
    assign _6140 = _2405 == _1723;
    assign _6137 = ~ _1896;
    assign _6138 = _1906 & _6137;
    assign _6141 = _6138 & _6140;
    assign _6142 = _6141 & _2587;
    assign _6144 = _6142 & _6143;
    assign _6152 = _6144 ? _5929 : _6151;
    assign _6154 = _3432 ? _3593 : _6152;
    assign _6156 = _2659 ? _3593 : _6154;
    assign _6158 = _2650 ? _3593 : _6156;
    assign _6160 = _3437 ? _3593 : _6158;
    assign _197 = _6160;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _197;
    end
    assign _3430 = _2397 == f_lane1_out;
    assign _3431 = ~ _3430;
    assign _3426 = _2405 == _1723;
    assign _3427 = ~ _3426;
    assign _3423 = ~ _2375;
    assign _3421 = _1895[6:6];
    assign _3419 = ~ _1896;
    assign _3420 = _1906 & _3419;
    assign _3422 = _3420 & _3421;
    assign _3424 = _3422 & _3423;
    assign _3428 = _3424 & _3427;
    assign _3429 = _3428 & _2587;
    assign _3432 = _3429 & _3431;
    assign _3433 = _3432 | _2659;
    assign _3434 = _3433 | _2650;
    assign _3438 = _3434 | _3437;
    assign _6163 = _3438 ? _1495 : _6161;
    assign _198 = _6163;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_ck_slot <= _1495;
        else
            g_ck_slot <= _198;
    end
    assign _3442 = ~ _2375;
    assign _3440 = _2378[0:0];
    assign _3439 = ~ _1896;
    assign _3441 = _3439 & _3440;
    assign _3443 = _3441 & _3442;
    assign _3445 = _3443 & _1906;
    assign _3449 = _3445 & g_ck_slot;
    assign _3450 = _3449 & _2587;
    assign f_strobe1 = _3450 & _3451;
    assign _3492 = ~ _2332;
    assign _2201 = _2195 == _1617;
    assign _2198 = _2114 == _2195;
    assign _2189 = _2075[15:2];
    assign _2190 = { _3285,
                     _2189 };
    assign _2186 = _2075[15:1];
    assign _2187 = { _1495,
                     _2186 };
    assign _2191 = _2187 + _2190;
    assign _2183 = _2075[15:1];
    assign _2184 = { _1495,
                     _2183 };
    assign _2181 = _1824 & _2054;
    assign _2192 = _2181 ? _2191 : _2184;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2195 <= _1617;
        else
            _2195 <= _2192;
    end
    assign _2196 = g_ph == _2195;
    assign _2180 = ~ _2179;
    assign _2197 = _2180 & _2196;
    assign _2199 = _2173 ? _2198 : _2197;
    assign _2202 = _2064 ? _2201 : _2199;
    assign _2061 = ~ _2060;
    assign _2203 = _2061 & _2202;
    assign _2240 = _2028 ? _2239 : _2203;
    assign _3485 = _2333 & _3484;
    assign _6164 = _3485 ? _2341 : g_ck_slot_0;
    assign _3474 = _3473 | _2312;
    assign _3475 = _3474 | _2303;
    assign _3479 = _3475 | _3478;
    assign _6166 = _3479 ? _1495 : _6164;
    assign _199 = _6166;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_ck_slot_0 <= _1495;
        else
            g_ck_slot_0 <= _199;
    end
    assign _3483 = ~ _2022;
    assign _3481 = _2025[0:0];
    assign _3480 = ~ _1824;
    assign _3482 = _3480 & _3481;
    assign _3484 = _3482 & _3483;
    assign _3486 = _3484 & _1834;
    assign _3490 = _3486 & g_ck_slot_0;
    assign _3491 = _3490 & _2240;
    assign f_strobe0 = _3491 & _3492;
    assign _6167 = f_strobe0 | f_strobe1;
    assign _200 = _6167;
    assign _6181 = f_strobes[6:0];
    assign _6182 = { _6181,
                     _200 };
    assign _6176 = f_lane_cmd == _4680;
    assign _6177 = _6176 & _1896;
    assign _6178 = _6177 & _2379;
    assign _6172 = f_lane_cmd == _3629;
    assign _6173 = _6172 & _1824;
    assign _6174 = _6173 & _2026;
    assign _6179 = _6174 | _6178;
    assign _6169 = f_lane_cmd == _3557;
    assign _6170 = _6169 | _3337;
    assign _6180 = _6170 | _6179;
    assign _201 = _6180;
    assign _6184 = _201 ? _1731 : _6182;
    assign _202 = _6184;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_strobes <= _1731;
        else
            f_strobes <= _202;
    end
    assign _2230 = f_strobes[0:0];
    assign _2226 = _2025[6:4];
    always @* begin
        case (_2226)
        0:
            f_samp0 = _2230;
        1:
            f_samp0 = _2231;
        2:
            f_samp0 = _2232;
        3:
            f_samp0 = _2233;
        4:
            f_samp0 = _2234;
        5:
            f_samp0 = _2235;
        6:
            f_samp0 = _2236;
        default:
            f_samp0 = _2237;
        endcase
    end
    assign _2223 = ~ _2217;
    assign _2224 = _2220 & _2223;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2220 <= _1495;
        else
            _2220 <= _2217;
    end
    assign _2221 = ~ _2220;
    assign _2213 = _437[7:7];
    assign _2212 = _437[6:6];
    assign _2211 = _437[5:5];
    assign _2210 = _437[4:4];
    assign _2209 = _437[3:3];
    assign _2208 = _437[2:2];
    assign _2207 = _437[1:1];
    assign _2206 = _437[0:0];
    assign _2205 = _2031[2:0];
    always @* begin
        case (_2205)
        0:
            _2214 = _2206;
        1:
            _2214 = _2207;
        2:
            _2214 = _2208;
        3:
            _2214 = _2209;
        4:
            _2214 = _2210;
        5:
            _2214 = _2211;
        6:
            _2214 = _2212;
        default:
            _2214 = _2213;
        endcase
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2217 <= _1495;
        else
            _2217 <= _2214;
    end
    assign _2222 = _2217 & _2221;
    assign _2204 = _1823[2:2];
    assign _2225 = _2204 ? _2224 : _2222;
    assign _2239 = _2027 ? f_samp0 : _2225;
    assign _2328 = g_ph == _1617;
    assign _2325 = ~ _2179;
    assign _2324 = ~ _2173;
    assign _2326 = _2324 & _2325;
    assign _2329 = _2326 & _2328;
    assign _2330 = _2064 ? vdd : _2329;
    assign _7138 = ~ _2153;
    assign _7136 = ~ _4531;
    assign _7134 = ~ _2028;
    assign _7135 = _2054 & _7134;
    assign _7137 = _7135 & _7136;
    assign _7139 = _7137 & _7138;
    assign _7132 = ~ _5575;
    assign _7133 = g_hunt & _7132;
    assign _7140 = _7133 & _7139;
    assign _7141 = _2255 ? _7140 : _7131;
    assign _4549 = _4542 == _4548;
    assign _4550 = ~ _4549;
    assign _2252 = _2244[4:2];
    assign _7111 = g_run + _3629;
    assign _7112 = _4542 ? _7111 : _1503;
    assign _7107 = g_run + _3629;
    assign _7103 = _4542 == g_last_0;
    assign _7101 = g_run == _1503;
    assign _7102 = ~ _7101;
    assign _7104 = _7102 & _7103;
    assign _7108 = _7104 ? _7107 : _3629;
    assign _7099 = _2245 == _1723;
    assign _7113 = _7099 ? _7112 : _7108;
    assign _7114 = _4551 ? _7097 : _7113;
    assign _7093 = g_run + _3629;
    assign _7094 = _5900 ? _7093 : _1503;
    assign _7089 = g_run + _3629;
    assign _6187 = _4551 ? _6186 : _4542;
    assign _6185 = _2341 ? _5900 : g_last_0;
    assign _6186 = _2333 ? _6185 : g_last_0;
    assign _6188 = _2241 ? _6187 : _6186;
    assign _6190 = _2303 ? _3593 : _6188;
    assign _203 = _6190;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_last_0 <= vdd;
        else
            g_last_0 <= _203;
    end
    assign _4547 = ~ g_last_0;
    assign _4544 = _2245 == _1722;
    assign _4548 = _4544 ? _4547 : gnd;
    assign _5897 = _5889[7:7];
    assign _5896 = _5889[6:6];
    assign _5895 = _5889[5:5];
    assign _5894 = _5889[4:4];
    assign _5893 = _5889[3:3];
    assign _5892 = _5889[2:2];
    assign _5891 = _5889[1:1];
    assign _5887 = _5879[7:7];
    assign _5886 = _5879[6:6];
    assign _5885 = _5879[5:5];
    assign _5884 = _5879[4:4];
    assign _5883 = _5879[3:3];
    assign _5882 = _5879[2:2];
    assign _5881 = _5879[1:1];
    assign _6199 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6201 = _6198 ? _1495 : _6199;
    assign _6203 = _6196 ? _1495 : _6201;
    assign _204 = _6203;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1844 <= _1495;
        else
            _1844 <= _204;
    end
    assign _6207 = _1844 ? _3041 : _6206;
    assign _205 = _6207;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6206 <= _1731;
        else
            _6206 <= _205;
    end
    assign _206 = _6206;
    assign _5226 = _5038 == _3257;
    assign _5227 = _5035 & _5226;
    assign _5224 = 9'b000000000;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5228 <= _5224;
        else
            if (_5227)
                _5228 <= _5028;
    end
    assign _5220 = _5038 == _3251;
    assign _5221 = _5035 & _5220;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5222 <= _5224;
        else
            if (_5221)
                _5222 <= _5028;
    end
    assign _5214 = _5038 == _3245;
    assign _5215 = _5035 & _5214;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5216 <= _5224;
        else
            if (_5215)
                _5216 <= _5028;
    end
    assign _5208 = _5038 == _3239;
    assign _5209 = _5035 & _5208;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5210 <= _5224;
        else
            if (_5209)
                _5210 <= _5028;
    end
    assign _5202 = _5038 == _3233;
    assign _5203 = _5035 & _5202;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5204 <= _5224;
        else
            if (_5203)
                _5204 <= _5028;
    end
    assign _5196 = _5038 == _3227;
    assign _5197 = _5035 & _5196;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5198 <= _5224;
        else
            if (_5197)
                _5198 <= _5028;
    end
    assign _5190 = _5038 == _3221;
    assign _5191 = _5035 & _5190;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5192 <= _5224;
        else
            if (_5191)
                _5192 <= _5028;
    end
    assign _5184 = _5038 == _3215;
    assign _5185 = _5035 & _5184;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5186 <= _5224;
        else
            if (_5185)
                _5186 <= _5028;
    end
    assign _5178 = _5038 == _3209;
    assign _5179 = _5035 & _5178;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5180 <= _5224;
        else
            if (_5179)
                _5180 <= _5028;
    end
    assign _5172 = _5038 == _3203;
    assign _5173 = _5035 & _5172;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5174 <= _5224;
        else
            if (_5173)
                _5174 <= _5028;
    end
    assign _5166 = _5038 == _3197;
    assign _5167 = _5035 & _5166;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5168 <= _5224;
        else
            if (_5167)
                _5168 <= _5028;
    end
    assign _5160 = _5038 == _3191;
    assign _5161 = _5035 & _5160;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5162 <= _5224;
        else
            if (_5161)
                _5162 <= _5028;
    end
    assign _5154 = _5038 == _3185;
    assign _5155 = _5035 & _5154;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5156 <= _5224;
        else
            if (_5155)
                _5156 <= _5028;
    end
    assign _5148 = _5038 == _3179;
    assign _5149 = _5035 & _5148;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5150 <= _5224;
        else
            if (_5149)
                _5150 <= _5028;
    end
    assign _5142 = _5038 == _3173;
    assign _5143 = _5035 & _5142;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5144 <= _5224;
        else
            if (_5143)
                _5144 <= _5028;
    end
    assign _5136 = _5038 == _3167;
    assign _5137 = _5035 & _5136;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5138 <= _5224;
        else
            if (_5137)
                _5138 <= _5028;
    end
    assign _5130 = _5038 == _3161;
    assign _5131 = _5035 & _5130;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5132 <= _5224;
        else
            if (_5131)
                _5132 <= _5028;
    end
    assign _5124 = _5038 == _3155;
    assign _5125 = _5035 & _5124;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5126 <= _5224;
        else
            if (_5125)
                _5126 <= _5028;
    end
    assign _5118 = _5038 == _3149;
    assign _5119 = _5035 & _5118;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5120 <= _5224;
        else
            if (_5119)
                _5120 <= _5028;
    end
    assign _5112 = _5038 == _3143;
    assign _5113 = _5035 & _5112;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5114 <= _5224;
        else
            if (_5113)
                _5114 <= _5028;
    end
    assign _5106 = _5038 == _3137;
    assign _5107 = _5035 & _5106;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5108 <= _5224;
        else
            if (_5107)
                _5108 <= _5028;
    end
    assign _5100 = _5038 == _3131;
    assign _5101 = _5035 & _5100;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5102 <= _5224;
        else
            if (_5101)
                _5102 <= _5028;
    end
    assign _5094 = _5038 == _3125;
    assign _5095 = _5035 & _5094;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5096 <= _5224;
        else
            if (_5095)
                _5096 <= _5028;
    end
    assign _5088 = _5038 == _3119;
    assign _5089 = _5035 & _5088;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5090 <= _5224;
        else
            if (_5089)
                _5090 <= _5028;
    end
    assign _5082 = _5038 == _3113;
    assign _5083 = _5035 & _5082;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5084 <= _5224;
        else
            if (_5083)
                _5084 <= _5028;
    end
    assign _5076 = _5038 == _3107;
    assign _5077 = _5035 & _5076;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5078 <= _5224;
        else
            if (_5077)
                _5078 <= _5028;
    end
    assign _5070 = _5038 == _3101;
    assign _5071 = _5035 & _5070;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5072 <= _5224;
        else
            if (_5071)
                _5072 <= _5028;
    end
    assign _5064 = _5038 == _3095;
    assign _5065 = _5035 & _5064;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5066 <= _5224;
        else
            if (_5065)
                _5066 <= _5028;
    end
    assign _5058 = _5038 == _3089;
    assign _5059 = _5035 & _5058;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5060 <= _5224;
        else
            if (_5059)
                _5060 <= _5028;
    end
    assign _5052 = _5038 == _3083;
    assign _5053 = _5035 & _5052;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5054 <= _5224;
        else
            if (_5053)
                _5054 <= _5028;
    end
    assign _5046 = _5038 == _3077;
    assign _5047 = _5035 & _5046;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5048 <= _5224;
        else
            if (_5047)
                _5048 <= _5028;
    end
    assign _6209 = _5038 + _3077;
    assign _6210 = _5035 ? _6209 : _5038;
    assign _207 = _6210;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5038 <= _3071;
        else
            _5038 <= _207;
    end
    assign _5040 = _5038 == _3071;
    assign _5041 = _5035 & _5040;
    assign _6218 = _6217 ? g_byte : _6215;
    assign _6216 = _6212 ? g_byte : _6215;
    assign _6219 = _4300 ? _6218 : _6216;
    assign _208 = _6219;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6215 <= _1731;
        else
            _6215 <= _208;
    end
    assign _6368 = g_byte[7:1];
    assign _6369 = { _4583,
                     _6368 };
    assign _6366 = g_byte[6:0];
    assign _6367 = { _6366,
                     _4583 };
    assign _5930 = _1895[5:5];
    assign _6370 = _5930 ? _6369 : _6367;
    assign _6371 = _2642 ? _6370 : _6365;
    assign _6372 = _2629 ? _6371 : _6365;
    assign _6373 = _2602 ? _6372 : _6365;
    assign _6374 = _4592 ? _6365 : _6373;
    assign _3040 = _388[127:120];
    assign _3039 = _388[119:112];
    assign _3038 = _388[111:104];
    assign _3037 = _388[103:96];
    assign _3036 = _388[95:88];
    assign _3035 = _388[87:80];
    assign _3034 = _388[79:72];
    assign _3033 = _388[71:64];
    assign _3032 = _388[63:56];
    assign _3031 = _388[55:48];
    assign _3030 = _388[47:40];
    assign _3029 = _388[39:32];
    assign _3028 = _388[31:24];
    assign _3027 = _388[23:16];
    assign _3026 = _388[15:8];
    assign _3025 = _388[7:0];
    assign _1965 = f_pkt_addr0[11:0];
    assign _6220 = f_pkt_addr0[11:0];
    assign _6221 = f_pkt_acc0 ? _6220 : f_pkt_wa0;
    assign _209 = _6221;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pkt_wa0 <= _1738;
        else
            f_pkt_wa0 <= _209;
    end
    assign _1966 = f_pkt_tx_req0 ? _1965 : f_pkt_wa0;
    assign _1959 = f_pkt_addr1[11:0];
    assign _6222 = f_pkt_addr1[11:0];
    assign _6223 = f_pkt_acc1 ? _6222 : f_pkt_wa1;
    assign _210 = _6223;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pkt_wa1 <= _1738;
        else
            f_pkt_wa1 <= _210;
    end
    assign _1960 = f_pkt_tx_req1 ? _1959 : f_pkt_wa1;
    assign _2741 = ~ f_sweeping;
    assign _6248 = 12'b000000000001;
    assign _6249 = _6233 + _6248;
    assign _6250 = _6247 ? _6249 : _6238;
    assign _6251 = _4610 ? _6250 : _6238;
    assign _6237 = _6235 + _6248;
    assign _6238 = _6230 ? _6237 : _6233;
    assign _6252 = _4605 ? _6251 : _6238;
    assign _211 = _6252;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6233 <= _1738;
        else
            _6233 <= _211;
    end
    assign _6256 = _6247 ? _6233 : _6255;
    assign _6257 = _4610 ? _6256 : _6255;
    assign _6234 = _1787[11:8];
    assign _6235 = { _6234,
                     _1706 };
    assign _6253 = _1787[11:0];
    assign _6254 = _2720 ? _6253 : _2733;
    assign _6255 = _6230 ? _6235 : _6254;
    assign _6258 = _4605 ? _6257 : _6255;
    assign _212 = _6258;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2733 <= _1738;
        else
            _2733 <= _212;
    end
    assign _2734 = { gnd,
                     _2733 };
    assign _2735 = _2734 < _1874;
    assign _2736 = _2730 & _2735;
    assign _6264 = _6247 ? _1495 : _6262;
    assign _6265 = _4610 ? _6264 : _6262;
    assign _6260 = _2720 ? _3593 : _2730;
    assign _6262 = _6230 ? _1495 : _6260;
    assign _6266 = _4605 ? _6265 : _6262;
    assign _213 = _6266;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2730 <= _1495;
        else
            _2730 <= _213;
    end
    assign _6267 = _2742 ? _2730 : _2769;
    assign _214 = _6267;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2769 <= _1495;
        else
            _2769 <= _214;
    end
    assign _6268 = ~ _2769;
    assign _6269 = f_pkt_gh & _6268;
    assign _215 = _6269;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3018 <= _1495;
        else
            _3018 <= _215;
    end
    assign _1942 = f_pkt_addr1 < _1874;
    assign _1943 = ~ _1942;
    assign _1937 = { gnd,
                     _1921 };
    assign _6277 = _349[1:1];
    assign _6278 = ~ _6277;
    assign _6273 = _1787[4:0];
    assign _6275 = _6273 == _3215;
    assign _6270 = _1787[5:5];
    assign _6272 = _6270 == _3593;
    assign _6276 = _6272 & _6275;
    assign _6279 = _6276 & _6278;
    assign _6280 = _6279 ? _1706 : _1934;
    assign _6281 = _4708 ? _6280 : _1934;
    assign _216 = _6281;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1934 <= _1731;
        else
            _1934 <= _216;
    end
    assign _6289 = _349[1:1];
    assign _6290 = ~ _6289;
    assign _6285 = _1787[4:0];
    assign _6287 = _6285 == _3221;
    assign _6282 = _1787[5:5];
    assign _6284 = _6282 == _3593;
    assign _6288 = _6284 & _6287;
    assign _6291 = _6288 & _6290;
    assign _6292 = _6291 ? _1706 : _1930;
    assign _6293 = _4708 ? _6292 : _1930;
    assign _217 = _6293;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1930 <= _1731;
        else
            _1930 <= _217;
    end
    assign _1931 = _1930[3:0];
    assign _1935 = { _1931,
                     _1934 };
    assign _1936 = { gnd,
                     _1935 };
    assign f_pkt_addr1 = _1936 + _1937;
    assign _1939 = f_pkt_addr1[12:12];
    assign _1940 = ~ _1939;
    assign _6301 = _349[1:1];
    assign _6302 = ~ _6301;
    assign _6297 = _1787[4:0];
    assign _6299 = _6297 == _3227;
    assign _6294 = _1787[5:5];
    assign _6296 = _6294 == _3593;
    assign _6300 = _6296 & _6299;
    assign _6303 = _6300 & _6302;
    assign _6304 = _6303 ? _1706 : _1925;
    assign _6305 = _4708 ? _6304 : _1925;
    assign _218 = _6305;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1925 <= _1731;
        else
            _1925 <= _218;
    end
    assign _1922 = _1891[3:0];
    assign _1926 = { _1922,
                     _1925 };
    assign _6320 = _1921 + _6248;
    assign _6317 = _1921 + _6248;
    assign _6315 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6318 = _6315 ? _6317 : _1921;
    assign _1946 = _1892 & _1896;
    assign _1950 = _1946 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _1950;
    assign _6308 = f_pkt_wr1 ? _1495 : f_pkt_wv1;
    assign _6310 = f_pkt_acc1 ? _3593 : _6308;
    assign _6312 = f_spec_we ? _1495 : _6310;
    assign _219 = _6312;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pkt_wv1 <= _1495;
        else
            f_pkt_wv1 <= _219;
    end
    assign _2709 = ~ f_pkt_wv1;
    assign _2711 = _2709 | f_pkt_wr1;
    assign _2707 = _1892 & _1896;
    assign f_pkt_push1 = _2706 & _2707;
    assign _2712 = f_pkt_push1 & _2711;
    assign f_pkt_acc1 = _2712 & _1944;
    assign _6321 = f_pkt_acc1 ? _6320 : _6318;
    assign _6323 = _6314 ? _1738 : _6321;
    assign _220 = _6323;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1921 <= _1738;
        else
            _1921 <= _220;
    end
    assign _1927 = _1921 < _1926;
    assign _1941 = _1927 & _1940;
    assign _1944 = _1941 & _1943;
    assign _1917 = ~ _1916;
    assign _1912 = ~ _1911;
    assign _6331 = _6314 ? _3593 : _1901;
    assign _6333 = _6329 ? _1495 : _6331;
    assign _221 = _6333;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1901 <= _1495;
        else
            _1901 <= _221;
    end
    assign _1897 = ~ _1896;
    assign _1898 = _1892 & _1897;
    assign _1902 = _1898 & _1901;
    assign _1908 = _1902 & _1907;
    assign _1913 = _1908 & _1912;
    assign _1918 = _1913 & _1917;
    assign f_pkt_tx_req1 = _1918 & _1944;
    assign _2760 = f_pkt_tx_req1 | _1950;
    assign _2761 = ~ _2760;
    assign _2757 = f_pkt_tx_req0 | _1883;
    assign _2758 = ~ _2757;
    assign _2759 = _1816 & _2758;
    assign _2762 = _2759 & _2761;
    assign f_pkt_gh = _2762 & f_pkt_host_v;
    assign _6335 = f_pkt_gh ? _1495 : f_pkt_host_v;
    assign _6337 = _2742 ? _3593 : _6335;
    assign _6339 = f_spec_we ? _1495 : _6337;
    assign _222 = _6339;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pkt_host_v <= _1495;
        else
            f_pkt_host_v <= _222;
    end
    assign _6340 = f_pkt_host_v | _3018;
    assign _223 = _6340;
    assign _2737 = _223 | _2736;
    assign _2738 = _2727 & _2737;
    assign _2739 = ~ _2738;
    assign _6344 = _1682 ? _1495 : _6342;
    assign _6345 = _4610 ? _6344 : _6342;
    assign _6342 = _6230 ? _3593 : _6245;
    assign _6346 = _4605 ? _6345 : _6342;
    assign _224 = _6346;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6245 <= _1495;
        else
            _6245 <= _224;
    end
    assign _6246 = ~ _6245;
    assign _6241 = _1690 == _3602;
    assign _6239 = _1682 & _1687;
    assign _6242 = _6239 & _6241;
    assign _6247 = _6242 & _6246;
    assign _6353 = _6247 ? _3593 : _6351;
    assign _6354 = _4610 ? _6353 : _6351;
    assign _2719 = _1690 == _3602;
    assign _2720 = _1689 & _2719;
    assign _6349 = _2720 ? _3593 : _1495;
    assign _6229 = _1690 == _3602;
    assign _6225 = _1680 == _1723;
    assign _6226 = _1677 & _6225;
    assign _6227 = _6226 & _1687;
    assign _6230 = _6227 & _6229;
    assign _6351 = _6230 ? _3593 : _6349;
    assign _6355 = _4605 ? _6354 : _6351;
    assign _225 = _6355;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2727 <= _1495;
        else
            _2727 <= _225;
    end
    assign _2740 = _2727 & _2739;
    assign _2742 = _2740 & _2741;
    assign _6356 = _2742 ? _2733 : _1955;
    assign _226 = _6356;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1955 <= _1738;
        else
            _1955 <= _226;
    end
    assign _1961 = f_pkt_g1 ? _1960 : _1955;
    assign _1967 = f_pkt_g0 ? _1966 : _1961;
    assign _6357 = _1967[3:0];
    assign _227 = _6357;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3024 <= _3546;
        else
            _3024 <= _227;
    end
    always @* begin
        case (_3024)
        0:
            _3041 = _3025;
        1:
            _3041 = _3026;
        2:
            _3041 = _3027;
        3:
            _3041 = _3028;
        4:
            _3041 = _3029;
        5:
            _3041 = _3030;
        6:
            _3041 = _3031;
        7:
            _3041 = _3032;
        8:
            _3041 = _3033;
        9:
            _3041 = _3034;
        10:
            _3041 = _3035;
        11:
            _3041 = _3036;
        12:
            _3041 = _3037;
        13:
            _3041 = _3038;
        14:
            _3041 = _3039;
        default:
            _3041 = _3040;
        endcase
    end
    assign _6361 = _1916 ? _3041 : _6360;
    assign _228 = _6361;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6360 <= _1731;
        else
            _6360 <= _228;
    end
    assign _229 = _6360;
    assign _5931 = ~ _1896;
    assign _5932 = _1892 & _5931;
    assign _5933 = _5932 ? _229 : _5230;
    assign _5935 = _4460 ? _1729 : _5933;
    assign _5936 = _4455 ? _5935 : g_byte;
    assign _6362 = g_data_left_0 ? _5936 : g_byte;
    assign _6363 = _2601 ? g_byte : _6362;
    assign _6364 = _2688 ? _6363 : g_byte;
    assign _6365 = _2680 ? _6364 : g_byte;
    assign _6375 = _2588 ? _6374 : _6365;
    assign _230 = _6375;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_byte <= _1731;
        else
            g_byte <= _230;
    end
    assign _6527 = _4293 ? _6215 : g_byte;
    assign _6383 = _6382 ? f_eng_d : _6380;
    assign _6381 = _6377 ? f_eng_d : _6380;
    assign _6384 = _4359 ? _6383 : _6381;
    assign _6385 = _245 ? _6380 : _6384;
    assign _231 = _6385;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6380 <= _1731;
        else
            _6380 <= _231;
    end
    assign _5008 = f_rx_sr[0:0];
    assign _5010 = { _5008,
                     _1718 };
    assign _5006 = f_rx_sr[7:7];
    assign _5007 = { _1718,
                     _5006 };
    assign _5011 = f_rx_msb ? _5010 : _5007;
    assign _5001 = f_rx_sr[1:0];
    assign _5003 = { _5001,
                     _2988 };
    assign _4999 = f_rx_sr[7:6];
    assign _5000 = { _2988,
                     _4999 };
    assign _5004 = f_rx_msb ? _5003 : _5000;
    assign _4994 = f_rx_sr[2:0];
    assign _4996 = { _4994,
                     _3071 };
    assign _4992 = f_rx_sr[7:5];
    assign _4993 = { _3071,
                     _4992 };
    assign _4997 = f_rx_msb ? _4996 : _4993;
    assign _4987 = f_rx_sr[3:0];
    assign _4989 = { _4987,
                     _3546 };
    assign _4985 = f_rx_sr[7:4];
    assign _4986 = { _3546,
                     _4985 };
    assign _4990 = f_rx_msb ? _4989 : _4986;
    assign _4980 = f_rx_sr[4:0];
    assign _4982 = { _4980,
                     _1503 };
    assign _4978 = f_rx_sr[7:3];
    assign _4979 = { _1503,
                     _4978 };
    assign _4983 = f_rx_msb ? _4982 : _4979;
    assign _4973 = f_rx_sr[5:0];
    assign _4975 = { _4973,
                     _3285 };
    assign _4971 = f_rx_sr[7:2];
    assign _4972 = { _3285,
                     _4971 };
    assign _4976 = f_rx_msb ? _4975 : _4972;
    assign _4966 = f_rx_sr[6:0];
    assign _4968 = { _4966,
                     _1495 };
    assign _4964 = f_rx_sr[7:1];
    assign _4965 = { _1495,
                     _4964 };
    assign _4969 = f_rx_msb ? _4968 : _4965;
    assign _6389 = f_a_rx_op == _1723;
    assign _6391 = _6389 ? _3593 : f_rx_msb;
    assign _6387 = f_a_rx_op == _1722;
    assign _6393 = _6387 ? _1495 : _6391;
    assign _6394 = f_act_en ? _6393 : f_rx_msb;
    assign _232 = _6394;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_rx_msb <= _1495;
        else
            f_rx_msb <= _232;
    end
    assign _4962 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4957 = f_rx_n[2:0];
    assign _4958 = _1503 - _4957;
    always @* begin
        case (_4958)
        0:
            _5012 = _4962;
        1:
            _5012 = _4969;
        2:
            _5012 = _4976;
        3:
            _5012 = _4983;
        4:
            _5012 = _4990;
        5:
            _5012 = _4997;
        6:
            _5012 = _5004;
        default:
            _5012 = _5011;
        endcase
    end
    assign _6412 = _5742[3:0];
    assign _6411 = f_rx_sr[3:0];
    assign _6413 = { _6411,
                     _6412 };
    assign _6409 = _5742[1:0];
    assign _6408 = f_rx_sr[5:0];
    assign _6410 = { _6408,
                     _6409 };
    assign _6406 = _5742[0:0];
    assign _6405 = f_rx_sr[6:0];
    assign _6407 = { _6405,
                     _6406 };
    always @* begin
        case (_5736)
        0:
            _6414 = _6407;
        1:
            _6414 = _6410;
        2:
            _6414 = _6413;
        default:
            _6414 = _5742;
        endcase
    end
    assign _6402 = f_rx_sr[7:4];
    assign _6401 = _5742[3:0];
    assign _6403 = { _6401,
                     _6402 };
    assign _6399 = f_rx_sr[7:2];
    assign _6398 = _5742[1:0];
    assign _6400 = { _6398,
                     _6399 };
    assign _6396 = f_rx_sr[7:1];
    always @* begin
        case (_5736)
        0:
            _5741 = _3395;
        1:
            _5741 = _3396;
        2:
            _5741 = _3397;
        default:
            _5741 = _1729;
        endcase
    end
    assign _5721 = _5719[7:4];
    assign _5722 = { _3546,
                     _5721 };
    assign _5717 = _5715[7:2];
    assign _5718 = { _3285,
                     _5717 };
    assign _5713 = _5711[7:1];
    assign _5714 = { _1495,
                     _5713 };
    assign _5707 = _467[2:2];
    assign _5708 = { _5707,
                     _5707 };
    assign _5709 = { _5708,
                     _5708 };
    assign _5710 = { _5709,
                     _5709 };
    assign _5711 = f_pins_s ^ _5710;
    assign _5706 = _5703[0:0];
    assign _5715 = _5706 ? _5714 : _5711;
    assign _5705 = _5703[1:1];
    assign _5719 = _5705 ? _5718 : _5715;
    assign _5704 = _5703[2:2];
    assign _5723 = _5704 ? _5722 : _5719;
    assign _5742 = _5723 & _5741;
    assign _6395 = _5742[0:0];
    assign _6397 = { _6395,
                     _6396 };
    always @* begin
        case (_5736)
        0:
            _6404 = _6397;
        1:
            _6404 = _6400;
        2:
            _6404 = _6403;
        default:
            _6404 = _5742;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6415 = f_rx_sr;
        1:
            _6415 = _6404;
        2:
            _6415 = _6414;
        default:
            _6415 = f_rx_sr;
        endcase
    end
    assign _6416 = f_act_en ? _6415 : f_rx_sr;
    assign _233 = _6416;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_rx_sr <= _1731;
        else
            f_rx_sr <= _233;
    end
    assign _5013 = f_partial ? _5012 : f_rx_sr;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_eng_d <= _1731;
        else
            f_eng_d <= _5013;
    end
    assign _6382 = f_eng_wait & f_eng_push;
    assign _6517 = _6382 ? f_eng_wait : _1495;
    assign _6376 = ~ f_eng_wait;
    assign _6377 = _6376 & f_eng_push;
    assign _6515 = _6377 ? _3593 : f_eng_wait;
    assign _6504 = _6502[3:0];
    assign _5734 = _5730[4:3];
    assign _6429 = _1706[4:0];
    assign _6425 = _1787[3:0];
    assign _6427 = _6425 == _4847;
    assign _6422 = _1787[4:4];
    assign _6423 = ~ _6422;
    assign _6420 = _1787[5:5];
    assign _6418 = _1690 == _1503;
    assign _6419 = _1689 & _6418;
    assign _6421 = _6419 & _6420;
    assign _6424 = _6421 & _6423;
    assign _6428 = _6424 & _6427;
    assign _6430 = _6428 ? _6429 : _5730;
    assign _234 = _6430;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5730 <= _3071;
        else
            _5730 <= _234;
    end
    assign _5731 = _5730[2:0];
    assign _5703 = _5702[2:0];
    assign _5732 = _5703 == _5731;
    assign _5735 = _5732 ? _5734 : _3285;
    assign _5701 = _5693[39:35];
    assign _5700 = _5693[34:30];
    assign _5699 = _5693[29:25];
    assign _5698 = _5693[24:20];
    assign _5697 = _5693[19:15];
    assign _5696 = _5693[14:10];
    assign _5695 = _5693[9:5];
    assign _6444 = _1706[4:0];
    assign _6441 = _1787[2:0];
    assign _6443 = _6441 == _1503;
    assign _6445 = _6443 ? _6444 : _5692;
    assign _6446 = _6440 ? _6445 : _5692;
    assign _235 = _6446;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5692 <= _3071;
        else
            _5692 <= _235;
    end
    assign _6450 = _1706[4:0];
    assign _6447 = _1787[2:0];
    assign _6449 = _6447 == _3629;
    assign _6451 = _6449 ? _6450 : _5689;
    assign _6452 = _6440 ? _6451 : _5689;
    assign _236 = _6452;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5689 <= _3077;
        else
            _5689 <= _236;
    end
    assign _6456 = _1706[4:0];
    assign _6453 = _1787[2:0];
    assign _6455 = _6453 == _4521;
    assign _6457 = _6455 ? _6456 : _5686;
    assign _6458 = _6440 ? _6457 : _5686;
    assign _237 = _6458;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5686 <= _3083;
        else
            _5686 <= _237;
    end
    assign _6462 = _1706[4:0];
    assign _6459 = _1787[2:0];
    assign _6461 = _6459 == _4684;
    assign _6463 = _6461 ? _6462 : _5683;
    assign _6464 = _6440 ? _6463 : _5683;
    assign _238 = _6464;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5683 <= _3089;
        else
            _5683 <= _238;
    end
    assign _6468 = _1706[4:0];
    assign _6465 = _1787[2:0];
    assign _6467 = _6465 == _3557;
    assign _6469 = _6467 ? _6468 : _5680;
    assign _6470 = _6440 ? _6469 : _5680;
    assign _239 = _6470;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5680 <= _3095;
        else
            _5680 <= _239;
    end
    assign _6474 = _1706[4:0];
    assign _6471 = _1787[2:0];
    assign _6473 = _6471 == _4680;
    assign _6475 = _6473 ? _6474 : _5677;
    assign _6476 = _6440 ? _6475 : _5677;
    assign _240 = _6476;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5677 <= _3101;
        else
            _5677 <= _240;
    end
    assign _6480 = _1706[4:0];
    assign _6477 = _1787[2:0];
    assign _6479 = _6477 == _4679;
    assign _6481 = _6479 ? _6480 : _5674;
    assign _6482 = _6440 ? _6481 : _5674;
    assign _241 = _6482;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5674 <= _3107;
        else
            _5674 <= _241;
    end
    assign _6486 = _1706[4:0];
    assign _6483 = _1787[2:0];
    assign _6485 = _6483 == _3602;
    assign _6487 = _6485 ? _6486 : _5671;
    assign _6438 = _1787[3:3];
    assign _6439 = ~ _6438;
    assign _6436 = _1787[4:4];
    assign _6434 = _1787[5:5];
    assign _6432 = _1690 == _1503;
    assign _6433 = _1689 & _6432;
    assign _6435 = _6433 & _6434;
    assign _6437 = _6435 & _6436;
    assign _6440 = _6437 & _6439;
    assign _6488 = _6440 ? _6487 : _5671;
    assign _242 = _6488;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5671 <= _3113;
        else
            _5671 <= _242;
    end
    assign _5693 = { _5671,
                     _5674,
                     _5677,
                     _5680,
                     _5683,
                     _5686,
                     _5689,
                     _5692 };
    assign _5694 = _5693[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5702 = _5694;
        1:
            _5702 = _5695;
        2:
            _5702 = _5696;
        3:
            _5702 = _5697;
        4:
            _5702 = _5698;
        5:
            _5702 = _5699;
        6:
            _5702 = _5700;
        default:
            _5702 = _5701;
        endcase
    end
    assign _5724 = _5702[4:3];
    assign _5726 = _5724 == _3285;
    assign _5727 = ~ _5726;
    assign _5736 = _5727 ? _5724 : _5735;
    always @* begin
        case (_5736)
        0:
            _6501 = _3077;
        1:
            _6501 = _3083;
        2:
            _6501 = _3095;
        default:
            _6501 = _3119;
        endcase
    end
    assign _6496 = { gnd,
                     f_rx_n };
    assign _6502 = _6496 + _6501;
    assign _6503 = _3119 < _6502;
    assign _6506 = _6503 ? _4616 : _6504;
    assign _6492 = f_a_rx_op == _3303;
    assign _6494 = _6492 ? _3546 : f_rx_n;
    assign _6490 = f_a_rx_op == _1723;
    assign _6507 = _6490 ? _6506 : _6494;
    assign _6489 = f_a_rx_op == _1722;
    assign _6508 = _6489 ? _6506 : _6507;
    assign _6509 = f_act_en ? _6508 : f_rx_n;
    assign _243 = _6509;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_rx_n <= _3546;
        else
            f_rx_n <= _243;
    end
    assign _4346 = f_rx_n == _3546;
    assign _4347 = ~ _4346;
    assign _3391 = _1098[102:100];
    assign _3390 = _1092[102:100];
    assign _3389 = _1086[102:100];
    assign _3388 = _492[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3388;
        1:
            f_w_rx_pin = _3389;
        2:
            f_w_rx_pin = _3390;
        default:
            f_w_rx_pin = _3391;
        endcase
    end
    assign _4339 = f_w_rx_pin[0:0];
    assign _4338 = ~ f_entry_now;
    assign f_partial = _4338 & _4339;
    assign _4341 = ~ f_partial;
    assign _4348 = _4341 | _4347;
    assign _3383 = _1098[97:96];
    assign _3382 = _1092[97:96];
    assign _3381 = _1086[97:96];
    assign _3380 = _492[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3380;
        1:
            f_w_rx_op = _3381;
        2:
            f_w_rx_op = _3382;
        default:
            f_w_rx_op = _3383;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3285 : f_w_rx_op;
    assign _4336 = f_a_rx_op == _3303;
    assign _4337 = f_act_en & _4336;
    assign _4349 = _4337 & _4348;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_eng_push <= _1495;
        else
            f_eng_push <= _4349;
    end
    assign _4358 = f_eng_wait | f_eng_push;
    assign _4355 = _4293 | _4296;
    assign _4356 = ~ _4355;
    assign _4354 = ~ _4260;
    assign _4357 = _4354 & _4356;
    assign _4359 = _4357 & _4358;
    assign _6518 = _4359 ? _6517 : _6515;
    assign _5774 = _1637[6:6];
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6512 <= _1495;
        else
            _6512 <= f_viol_now;
    end
    assign _244 = _6512;
    assign _6513 = _244 & _5774;
    assign _245 = _6513;
    assign _6520 = _245 ? _1495 : _6518;
    assign _246 = _6520;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_eng_wait <= _1495;
        else
            f_eng_wait <= _246;
    end
    assign _6526 = f_eng_wait ? _6380 : f_eng_d;
    assign _6217 = _4293 & _4296;
    assign _6524 = _6217 ? _4293 : _1495;
    assign _4294 = _1892 & _1896;
    assign _4295 = ~ _4294;
    assign _2701 = ~ g_rx_push;
    assign _2695 = g_bitpos_0 + _3629;
    assign _2690 = ~ _2601;
    assign g_tx_bit_0 = _2680 & _2688;
    assign _2691 = g_tx_bit_0 & _2690;
    assign _2692 = _2691 & g_data_left_0;
    assign _2693 = _2642 | _2692;
    assign _2696 = _2693 ? _2695 : g_bitpos_0;
    assign _2698 = _2696 == _1503;
    assign _2699 = ~ _2698;
    assign _2661 = ~ _2651;
    assign _2660 = _2659 & _1896;
    assign _2662 = _2660 & _2661;
    assign _2700 = _2662 & _2699;
    assign _2702 = _2700 & _2701;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2705 <= _1495;
        else
            _2705 <= _2702;
    end
    assign _2652 = _2650 & _2651;
    assign _2653 = ~ _2652;
    assign _2647 = g_bitpos_0 == _3602;
    assign g_rx_push = _2642 & _2647;
    assign _2654 = g_rx_push & _2653;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_push_r <= _1495;
        else
            g_push_r <= _2654;
    end
    assign _2706 = g_push_r | _2705;
    assign _4296 = _2706 & _4295;
    assign _6211 = ~ _4293;
    assign _6212 = _6211 & _4296;
    assign _6522 = _6212 ? _3593 : _4293;
    assign _6525 = _4300 ? _6524 : _6522;
    assign _247 = _6525;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4293 <= _1495;
        else
            _4293 <= _247;
    end
    assign _4299 = _4293 | _4296;
    assign _4298 = ~ _4260;
    assign _4300 = _4298 & _4299;
    assign _6528 = _4300 ? _6527 : _6526;
    assign _6529 = _4260 ? g_byte_0 : _6528;
    assign _248 = _6529;
    assign _249 = _248;
    assign _5027 = { gnd,
                     _249 };
    assign _6530 = _5866 ? _1706 : _5025;
    assign _250 = _6530;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5025 <= _1731;
        else
            _5025 <= _250;
    end
    assign _6531 = _1787[15:15];
    assign _5865 = _1690 == _3557;
    assign _5866 = _1689 & _5865;
    assign _6532 = _5866 ? _6531 : _5022;
    assign _251 = _6532;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5022 <= _1495;
        else
            _5022 <= _251;
    end
    assign _5026 = { _5022,
                     _5025 };
    assign _5028 = _353 ? _5027 : _5026;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5042 <= _5224;
        else
            if (_5041)
                _5042 <= _5028;
    end
    assign _6538 = _5019 + _3077;
    assign _6535 = ~ f_tx_empty;
    assign _4482 = ~ _1896;
    assign _4483 = _1892 & _4482;
    assign _4484 = ~ _4483;
    assign _4485 = _4481 & _4484;
    assign _4475 = ~ _1824;
    assign _4476 = _1820 & _4475;
    assign _4477 = ~ _4476;
    assign _4478 = _4474 & _4477;
    assign _4486 = _4478 | _4485;
    assign _4436 = f_a_tx_op == _1723;
    assign _4434 = f_a_tx_op == _1722;
    assign _4437 = _4434 | _4436;
    assign _6533 = f_act_en & _4437;
    assign _6534 = _6533 | _4486;
    assign _252 = _6534;
    assign _6536 = _252 & _6535;
    assign _6539 = _6536 ? _6538 : _5019;
    assign _253 = _6539;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5019 <= _3071;
        else
            _5019 <= _253;
    end
    always @* begin
        case (_5019)
        0:
            _5229 = _5042;
        1:
            _5229 = _5048;
        2:
            _5229 = _5054;
        3:
            _5229 = _5060;
        4:
            _5229 = _5066;
        5:
            _5229 = _5072;
        6:
            _5229 = _5078;
        7:
            _5229 = _5084;
        8:
            _5229 = _5090;
        9:
            _5229 = _5096;
        10:
            _5229 = _5102;
        11:
            _5229 = _5108;
        12:
            _5229 = _5114;
        13:
            _5229 = _5120;
        14:
            _5229 = _5126;
        15:
            _5229 = _5132;
        16:
            _5229 = _5138;
        17:
            _5229 = _5144;
        18:
            _5229 = _5150;
        19:
            _5229 = _5156;
        20:
            _5229 = _5162;
        21:
            _5229 = _5168;
        22:
            _5229 = _5174;
        23:
            _5229 = _5180;
        24:
            _5229 = _5186;
        25:
            _5229 = _5192;
        26:
            _5229 = _5198;
        27:
            _5229 = _5204;
        28:
            _5229 = _5210;
        29:
            _5229 = _5216;
        30:
            _5229 = _5222;
        default:
            _5229 = _5228;
        endcase
    end
    assign _5230 = _5229[7:0];
    assign _5874 = ~ _1824;
    assign _5875 = _1820 & _5874;
    assign _5876 = _5875 ? _206 : _5230;
    assign _254 = _1839;
    assign _4448 = ~ _254;
    assign _4446 = ~ _1824;
    assign _4447 = _1820 & _4446;
    assign _4449 = _4447 ? _4448 : f_tx_empty;
    assign _5878 = _4449 ? _1729 : _5876;
    assign _6546 = g_byte_0[7:1];
    assign _6547 = { _4542,
                     _6546 };
    assign _6544 = g_byte_0[6:0];
    assign _6545 = { _6544,
                     _4542 };
    assign _6548 = _5873 ? _6547 : _6545;
    assign _6549 = _2295 ? _6548 : _6543;
    assign _6550 = _2282 ? _6549 : _6543;
    assign _6551 = _2255 ? _6550 : _6543;
    assign _6552 = _4551 ? _6543 : _6551;
    assign _6540 = g_data_left ? _5879 : g_byte_0;
    assign _6541 = _2254 ? g_byte_0 : _6540;
    assign _6542 = _2341 ? _6541 : g_byte_0;
    assign _6543 = _2333 ? _6542 : g_byte_0;
    assign _6553 = _2241 ? _6552 : _6543;
    assign _255 = _6553;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_byte_0 <= _1731;
        else
            g_byte_0 <= _255;
    end
    assign _4443 = g_bitpos == _1503;
    assign _4440 = ~ _2254;
    assign _4441 = _4440 & g_data_left;
    assign _4444 = _4441 & _4443;
    assign _5879 = _4444 ? _5878 : g_byte_0;
    assign _5880 = _5879[0:0];
    assign _5888 = { _5880,
                     _5881,
                     _5882,
                     _5883,
                     _5884,
                     _5885,
                     _5886,
                     _5887 };
    assign _5873 = _1823[5:5];
    assign _5889 = _5873 ? _5879 : _5888;
    assign _5890 = _5889[0:0];
    assign _6561 = g_bitpos + _3629;
    assign _6562 = _2295 ? _6561 : _6559;
    assign _6563 = _2282 ? _6562 : _6559;
    assign _6564 = _2255 ? _6563 : _6559;
    assign _6565 = _4551 ? _6559 : _6564;
    assign _6555 = g_bitpos + _3629;
    assign _6556 = g_data_left ? _6555 : g_bitpos;
    assign _6557 = _2254 ? g_bitpos : _6556;
    assign _6558 = _2341 ? _6557 : g_bitpos;
    assign _6559 = _2333 ? _6558 : g_bitpos;
    assign _6566 = _2241 ? _6565 : _6559;
    assign _6568 = _2303 ? _1503 : _6566;
    assign _256 = _6568;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_bitpos <= _1503;
        else
            g_bitpos <= _256;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5898 = _5890;
        1:
            _5898 = _5891;
        2:
            _5898 = _5892;
        3:
            _5898 = _5893;
        4:
            _5898 = _5894;
        5:
            _5898 = _5895;
        6:
            _5898 = _5896;
        default:
            _5898 = _5897;
        endcase
    end
    assign _5599 = _1823[7:7];
    assign _6579 = _349[0:0];
    assign _6580 = ~ _6579;
    assign _6575 = _1787[4:0];
    assign _6577 = _6575 == _3143;
    assign _6572 = _1787[5:5];
    assign _6574 = _6572 == _1495;
    assign _6578 = _6574 & _6577;
    assign _6581 = _6578 & _6580;
    assign _6582 = _6581 ? _1706 : _6571;
    assign _6583 = _4708 ? _6582 : _6571;
    assign _257 = _6583;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6571 <= _1731;
        else
            _6571 <= _257;
    end
    assign _6594 = _349[0:0];
    assign _6595 = ~ _6594;
    assign _6590 = _1787[4:0];
    assign _6592 = _6590 == _3149;
    assign _6587 = _1787[5:5];
    assign _6589 = _6587 == _1495;
    assign _6593 = _6589 & _6592;
    assign _6596 = _6593 & _6595;
    assign _6597 = _6596 ? _1706 : _6586;
    assign _6598 = _4708 ? _6597 : _6586;
    assign _258 = _6598;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6586 <= _1731;
        else
            _6586 <= _258;
    end
    assign _6609 = _349[0:0];
    assign _6610 = ~ _6609;
    assign _6605 = _1787[4:0];
    assign _6607 = _6605 == _3155;
    assign _6602 = _1787[5:5];
    assign _6604 = _6602 == _1495;
    assign _6608 = _6604 & _6607;
    assign _6611 = _6608 & _6610;
    assign _6612 = _6611 ? _1706 : _6601;
    assign _6613 = _4708 ? _6612 : _6601;
    assign _259 = _6613;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6601 <= _1731;
        else
            _6601 <= _259;
    end
    assign _6624 = _349[0:0];
    assign _6625 = ~ _6624;
    assign _6620 = _1787[4:0];
    assign _6622 = _6620 == _3161;
    assign _6617 = _1787[5:5];
    assign _6619 = _6617 == _1495;
    assign _6623 = _6619 & _6622;
    assign _6626 = _6623 & _6625;
    assign _6627 = _6626 ? _1706 : _6616;
    assign _6628 = _4708 ? _6627 : _6616;
    assign _260 = _6628;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6616 <= _1731;
        else
            _6616 <= _260;
    end
    assign _6736 = { _6616,
                     _6601,
                     _6586,
                     _6571 };
    assign _6729 = g_crc_0[30:0];
    assign _6731 = { _6729,
                     _1495 };
    assign _6722 = g_crc_0[31:31];
    assign _6723 = _4542 ^ _6722;
    assign _6725 = _6723 ? _6698 : _1695;
    assign _6719 = g_crc_0[30:0];
    assign _6721 = { _6719,
                     _1495 };
    assign _6726 = _6721 ^ _6725;
    assign _6711 = g_cnt[5:0];
    assign _6716 = _6711 < _6715;
    assign _6717 = ~ _6716;
    assign _6706 = g_cnt[15:6];
    assign _6708 = _6706 == _1507;
    assign _6709 = ~ _6708;
    assign _6705 = ~ _5550;
    assign _6710 = _6705 | _6709;
    assign _6718 = _6710 | _6717;
    assign _6727 = _6718 ? _6726 : _6704;
    assign _6728 = _2282 ? _6727 : _6704;
    assign _6732 = _5594 ? _6731 : _6728;
    assign _6733 = _2255 ? _6732 : _6704;
    assign _6734 = _4551 ? _6704 : _6733;
    assign _6639 = _349[0:0];
    assign _6640 = ~ _6639;
    assign _6635 = _1787[4:0];
    assign _6637 = _6635 == _3119;
    assign _6632 = _1787[5:5];
    assign _6634 = _6632 == _1495;
    assign _6638 = _6634 & _6637;
    assign _6641 = _6638 & _6640;
    assign _6642 = _6641 ? _1706 : _6631;
    assign _6643 = _4708 ? _6642 : _6631;
    assign _261 = _6643;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6631 <= _1731;
        else
            _6631 <= _261;
    end
    assign _6654 = _349[0:0];
    assign _6655 = ~ _6654;
    assign _6650 = _1787[4:0];
    assign _6652 = _6650 == _3125;
    assign _6647 = _1787[5:5];
    assign _6649 = _6647 == _1495;
    assign _6653 = _6649 & _6652;
    assign _6656 = _6653 & _6655;
    assign _6657 = _6656 ? _1706 : _6646;
    assign _6658 = _4708 ? _6657 : _6646;
    assign _262 = _6658;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6646 <= _1731;
        else
            _6646 <= _262;
    end
    assign _6669 = _349[0:0];
    assign _6670 = ~ _6669;
    assign _6665 = _1787[4:0];
    assign _6667 = _6665 == _3131;
    assign _6662 = _1787[5:5];
    assign _6664 = _6662 == _1495;
    assign _6668 = _6664 & _6667;
    assign _6671 = _6668 & _6670;
    assign _6672 = _6671 ? _1706 : _6661;
    assign _6673 = _4708 ? _6672 : _6661;
    assign _263 = _6673;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6661 <= _1731;
        else
            _6661 <= _263;
    end
    assign _6684 = _349[0:0];
    assign _6685 = ~ _6684;
    assign _6680 = _1787[4:0];
    assign _6682 = _6680 == _3137;
    assign _6677 = _1787[5:5];
    assign _6679 = _6677 == _1495;
    assign _6683 = _6679 & _6682;
    assign _6686 = _6683 & _6685;
    assign _6687 = _6686 ? _1706 : _6676;
    assign _6688 = _4708 ? _6687 : _6676;
    assign _264 = _6688;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6676 <= _1731;
        else
            _6676 <= _264;
    end
    assign _6698 = { _6676,
                     _6661,
                     _6646,
                     _6631 };
    assign _6695 = g_crc_0[31:31];
    assign _6696 = _5900 ^ _6695;
    assign _6699 = _6696 ? _6698 : _1695;
    assign _6692 = g_crc_0[30:0];
    assign _6694 = { _6692,
                     _1495 };
    assign _6700 = _6694 ^ _6699;
    assign _6689 = g_crc_0[30:0];
    assign _6691 = { _6689,
                     _1495 };
    assign _6701 = g_data_left ? _6700 : _6691;
    assign _6702 = _2254 ? g_crc_0 : _6701;
    assign _6703 = _2341 ? _6702 : g_crc_0;
    assign _6704 = _2333 ? _6703 : g_crc_0;
    assign _6735 = _2241 ? _6734 : _6704;
    assign _6737 = _2303 ? _6736 : _6735;
    assign _6739 = _3478 ? _1695 : _6737;
    assign _265 = _6739;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_crc_0 <= _1695;
        else
            g_crc_0 <= _265;
    end
    assign _5598 = g_crc_0[31:31];
    assign _5600 = _5598 ^ _5599;
    assign _5899 = g_data_left ? _5898 : _5600;
    assign _5900 = _2254 ? _4548 : _5899;
    assign _7085 = _5900 == g_last_0;
    assign _7083 = g_run == _1503;
    assign _7084 = ~ _7083;
    assign _7086 = _7084 & _7085;
    assign _7090 = _7086 ? _7089 : _3629;
    assign _7081 = _2245 == _1723;
    assign _7095 = _7081 ? _7094 : _7090;
    assign _6750 = _349[0:0];
    assign _6751 = ~ _6750;
    assign _6746 = _1787[4:0];
    assign _6748 = _6746 == _3107;
    assign _6743 = _1787[5:5];
    assign _6745 = _6743 == _1495;
    assign _6749 = _6745 & _6748;
    assign _6752 = _6749 & _6751;
    assign _6753 = _6752 ? _1706 : _6742;
    assign _6754 = _4708 ? _6753 : _6742;
    assign _266 = _6754;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6742 <= _1731;
        else
            _6742 <= _266;
    end
    assign _6824 = _6742[5:0];
    assign _6819 = g_left - _5520;
    assign _5592 = ~ g_data_left;
    assign _2304 = _2025[7:7];
    assign _6808 = _1824 & _2304;
    assign _6762 = _349[0:0];
    assign _6763 = ~ _6762;
    assign _6758 = _1787[4:0];
    assign _6760 = _6758 == _3179;
    assign _6755 = _1787[5:5];
    assign _6757 = _6755 == _1495;
    assign _6761 = _6757 & _6760;
    assign _6764 = _6761 & _6763;
    assign _6765 = _6764 ? _1706 : _5571;
    assign _6766 = _4708 ? _6765 : _5571;
    assign _267 = _6766;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5571 <= _1731;
        else
            _5571 <= _267;
    end
    assign _6774 = _349[0:0];
    assign _6775 = ~ _6774;
    assign _6770 = _1787[4:0];
    assign _6772 = _6770 == _3185;
    assign _6767 = _1787[5:5];
    assign _6769 = _6767 == _1495;
    assign _6773 = _6769 & _6772;
    assign _6776 = _6773 & _6775;
    assign _6777 = _6776 ? _1706 : _5568;
    assign _6778 = _4708 ? _6777 : _5568;
    assign _268 = _6778;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5568 <= _1731;
        else
            _5568 <= _268;
    end
    assign _5572 = { _5568,
                     _5571 };
    assign _6786 = _349[0:0];
    assign _6787 = ~ _6786;
    assign _6782 = _1787[4:0];
    assign _6784 = _6782 == _3167;
    assign _6779 = _1787[5:5];
    assign _6781 = _6779 == _1495;
    assign _6785 = _6781 & _6784;
    assign _6788 = _6785 & _6787;
    assign _6789 = _6788 ? _1706 : _5563;
    assign _6790 = _4708 ? _6789 : _5563;
    assign _269 = _6790;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5563 <= _1731;
        else
            _5563 <= _269;
    end
    assign _6798 = _349[0:0];
    assign _6799 = ~ _6798;
    assign _6794 = _1787[4:0];
    assign _6796 = _6794 == _3173;
    assign _6791 = _1787[5:5];
    assign _6793 = _6791 == _1495;
    assign _6797 = _6793 & _6796;
    assign _6800 = _6797 & _6799;
    assign _6801 = _6800 ? _1706 : _5560;
    assign _6802 = _4708 ? _6801 : _5560;
    assign _270 = _6802;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5560 <= _1731;
        else
            _5560 <= _270;
    end
    assign _5564 = { _5560,
                     _5563 };
    assign _5565 = _5557 ^ _5564;
    assign _5573 = _5565 & _5572;
    assign _5575 = _5573 == _1617;
    assign _5551 = ~ _5550;
    assign _5552 = _5551 | g_hunt;
    assign _5576 = _5552 & _5575;
    assign _6804 = _5576 ? _1495 : g_hunt;
    assign _6805 = _2255 ? _6804 : g_hunt;
    assign _6806 = _4551 ? g_hunt : _6805;
    assign _6807 = _2241 ? _6806 : g_hunt;
    assign _6809 = _2303 ? _6808 : _6807;
    assign _271 = _6809;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_hunt <= _1495;
        else
            g_hunt <= _271;
    end
    assign _5590 = ~ g_hunt;
    assign _5589 = _2241 & _2255;
    assign _5591 = _5589 & _5590;
    assign _5593 = _5591 & _5592;
    assign _5594 = _5593 & _2340;
    assign _6820 = _5594 ? _6819 : _6817;
    assign _6821 = _2255 ? _6820 : _6817;
    assign _6822 = _4551 ? _6817 : _6821;
    assign _6813 = g_left - _5520;
    assign _6814 = g_data_left ? g_left : _6813;
    assign _6815 = _2254 ? g_left : _6814;
    assign _6816 = _2341 ? _6815 : g_left;
    assign _6817 = _2333 ? _6816 : g_left;
    assign _6823 = _2241 ? _6822 : _6817;
    assign _6825 = _6811 ? _6824 : _6823;
    assign _6827 = _2303 ? _2988 : _6825;
    assign _272 = _6827;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_left <= _2988;
        else
            g_left <= _272;
    end
    assign _2339 = g_left == _2988;
    assign _2340 = ~ _2339;
    assign _6847 = _6846 ? _6844 : g_lim;
    assign _6848 = g_len_cap ? _6847 : g_lim;
    assign _273 = _6848;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_lim <= _1731;
        else
            g_lim <= _273;
    end
    assign _2279 = { _1731,
                     g_lim };
    assign _6856 = _349[0:0];
    assign _6857 = ~ _6856;
    assign _6852 = _1787[4:0];
    assign _6854 = _6852 == _3191;
    assign _6849 = _1787[5:5];
    assign _6851 = _6849 == _1495;
    assign _6855 = _6851 & _6854;
    assign _6858 = _6855 & _6857;
    assign _6859 = _6858 ? _1706 : _2273;
    assign _6860 = _4708 ? _6859 : _2273;
    assign _274 = _6860;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2273 <= _1731;
        else
            _2273 <= _274;
    end
    assign _6868 = _349[0:0];
    assign _6869 = ~ _6868;
    assign _6864 = _1787[4:0];
    assign _6866 = _6864 == _3197;
    assign _6861 = _1787[5:5];
    assign _6863 = _6861 == _1495;
    assign _6867 = _6863 & _6866;
    assign _6870 = _6867 & _6869;
    assign _6871 = _6870 ? _1706 : _2270;
    assign _6872 = _4708 ? _6871 : _2270;
    assign _275 = _6872;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2270 <= _1731;
        else
            _2270 <= _275;
    end
    assign _2274 = { _2270,
                     _2273 };
    assign _6874 = _2052 == _1722;
    assign _6875 = _6874 ? _2044 : g_prev;
    assign _6876 = _2241 ? _6875 : g_prev;
    assign _6878 = _2303 ? _3593 : _6876;
    assign _276 = _6878;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_prev <= vdd;
        else
            g_prev <= _276;
    end
    assign _4541 = _2044 == g_prev;
    assign _6880 = _6879 ? _2044 : _4537;
    assign _6881 = _2241 ? _4537 : _6880;
    assign _277 = _6881;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4537 <= _1495;
        else
            _4537 <= _277;
    end
    assign _4533 = ~ _2153;
    assign _2152 = ~ g_slip;
    assign _2147 = _2144[17:0];
    assign _2143 = 19'b0000000000000000000;
    assign _2141 = _2078 + _2080;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2144 <= _2143;
        else
            _2144 <= _2141;
    end
    assign _2145 = _2144[18:18];
    assign _2146 = ~ _2145;
    assign _2148 = { _2146,
                     _2147 };
    assign _2139 = _2131[17:0];
    assign _2137 = _2131[18:18];
    assign _2138 = ~ _2137;
    assign _2140 = { _2138,
                     _2139 };
    assign _2149 = _2140 < _2148;
    assign _2134 = _2131[17:0];
    assign _2129 = ~ _2109;
    assign _2128 = ~ _2127;
    assign _2130 = _2128 & _2129;
    assign _2124 = { gnd,
                     g_ph };
    assign _2117 = g_ph == _1617;
    assign _2118 = { _2117,
                     _2117 };
    assign _2119 = { _2118,
                     _2118 };
    assign _2120 = { _2119,
                     _2119 };
    assign _2121 = { _2120,
                     _2120 };
    assign _2122 = { _2121,
                     _2117 };
    assign _2115 = { gnd,
                     _2114 };
    assign _2123 = _2115 | _2122;
    assign _2108 = ~ _2107;
    assign _6965 = ~ g_hoff;
    assign _6962 = _1832 & _2051;
    assign _6963 = _6962 & _2054;
    assign _6964 = _6963 ? _2107 : g_hoff;
    assign _2175 = _2159 < g_ph;
    assign _2176 = ~ _2175;
    assign _2114 = g_ph - _8084;
    assign _6947 = g_ph + _8084;
    assign _6948 = _2179 ? _6947 : g_ph;
    assign _6949 = _2173 ? _2114 : _6948;
    assign _6951 = _2064 ? _1617 : _6949;
    assign _6952 = _2060 ? _2159 : _6951;
    assign _6954 = _6952 + _8084;
    assign _6930 = _6926 == _1572;
    assign _6922 = { gnd,
                     _2075 };
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6925 <= _1572;
        else
            _6925 <= _6922;
    end
    assign _6917 = 17'b00000000000000001;
    assign _6916 = { gnd,
                     _2075 };
    assign _6918 = _6916 - _6917;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6921 <= _1572;
        else
            _6921 <= _6918;
    end
    assign _6892 = _349[0:0];
    assign _6893 = ~ _6892;
    assign _6888 = _1787[4:0];
    assign _6890 = _6888 == _3083;
    assign _6885 = _1787[5:5];
    assign _6887 = _6885 == _1495;
    assign _6891 = _6887 & _6890;
    assign _6894 = _6891 & _6893;
    assign _6895 = _6894 ? _1706 : _6884;
    assign _6896 = _4708 ? _6895 : _6884;
    assign _278 = _6896;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6884 <= _1731;
        else
            _6884 <= _278;
    end
    assign _6934 = { gnd,
                     _6884 };
    assign _6936 = _6935[7:0];
    assign _6937 = _6932 ? _6936 : _6905;
    assign _6938 = _6902 ? _6937 : _6905;
    assign _6940 = _2303 ? _1731 : _6938;
    assign _279 = _6940;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6905 <= _1731;
        else
            _6905 <= _279;
    end
    assign _6933 = { gnd,
                     _6905 };
    assign _6935 = _6933 + _6934;
    assign _6941 = _6935[8:8];
    assign _6942 = _6932 ? _6941 : g_extra;
    assign _6943 = _6902 ? _6942 : g_extra;
    assign _6945 = _2303 ? _1495 : _6943;
    assign _280 = _6945;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_extra <= _1495;
        else
            g_extra <= _280;
    end
    assign _6926 = g_extra ? _6925 : _6921;
    assign _6912 = { gnd,
                     g_ph };
    assign _6927 = _6912 == _6926;
    assign _2178 = _2153 & _2177;
    assign _2179 = _2178 & g_hoff;
    assign _6910 = ~ _2179;
    assign _2172 = ~ g_hoff;
    assign _2171 = _2153 & _2170;
    assign _2173 = _2171 & _2172;
    assign _6909 = ~ _2173;
    assign _6911 = _6909 & _6910;
    assign _6928 = _6911 & _6927;
    assign _2062 = ~ _2054;
    assign _2063 = _1832 | _2062;
    assign _2064 = _2051 & _2063;
    assign _6931 = _2064 ? _6930 : _6928;
    assign _6907 = ~ _2060;
    assign _6906 = ~ _2028;
    assign _6908 = _6906 & _6907;
    assign _6932 = _6908 & _6931;
    assign _6956 = _6932 ? _1617 : _6954;
    assign _6901 = ~ _2028;
    assign _6898 = _1832 & _2051;
    assign _6897 = _1834 | _970;
    assign _6899 = _6897 | _6898;
    assign _6900 = _6899 | _2319;
    assign _6902 = _6900 & _6901;
    assign _6957 = _6902 ? _6956 : g_ph;
    assign _6959 = _2303 ? _1617 : _6957;
    assign _281 = _6959;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_ph <= _1617;
        else
            g_ph <= _281;
    end
    assign _2174 = g_ph < _2159;
    assign _2102 = _2094[7:7];
    assign _2101 = _2094[6:6];
    assign _2100 = _2094[5:5];
    assign _2099 = _2094[4:4];
    assign _2098 = _2094[3:3];
    assign _2097 = _2094[2:2];
    assign _2096 = _2094[1:1];
    assign _2095 = _2094[0:0];
    always @* begin
        case (_2032)
        0:
            _2103 = _2095;
        1:
            _2103 = _2096;
        2:
            _2103 = _2097;
        3:
            _2103 = _2098;
        4:
            _2103 = _2099;
        5:
            _2103 = _2100;
        6:
            _2103 = _2101;
        default:
            _2103 = _2102;
        endcase
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2106 <= _1495;
        else
            _2106 <= _2103;
    end
    assign _2107 = _2106 == _2044;
    assign _2126 = ~ g_hoff;
    assign _2127 = _2126 & _2107;
    assign _2177 = _2127 ? _2176 : _2174;
    assign _2168 = _2131[17:0];
    assign _2166 = _2131[18:18];
    assign _2167 = ~ _2166;
    assign _2169 = { _2167,
                     _2168 };
    assign _2164 = _2161[17:0];
    assign _2155 = _2075[15:1];
    assign _2156 = { _1495,
                     _2155 };
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2159 <= _1617;
        else
            _2159 <= _2156;
    end
    assign _2161 = { gnd,
                     _2159,
                     _1722 };
    assign _2162 = _2161[18:18];
    assign _2163 = ~ _2162;
    assign _2165 = { _2163,
                     _2164 };
    assign _2170 = _2165 < _2169;
    assign _6960 = _2170 | _2177;
    assign _6961 = _2153 & _6960;
    assign _6966 = _6961 ? _6965 : _6964;
    assign _6967 = _2060 ? _2107 : _6966;
    assign _6969 = _2303 ? _1495 : _6967;
    assign _282 = _6969;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_hoff <= _1495;
        else
            g_hoff <= _282;
    end
    assign _2109 = g_hoff & _2108;
    assign _2125 = _2109 ? _2124 : _2123;
    assign _2131 = { _2125,
                     _2130,
                     vdd };
    assign _2132 = _2131[18:18];
    assign _2133 = ~ _2132;
    assign _2135 = { _2133,
                     _2134 };
    assign _2087 = _2084[17:0];
    assign _2080 = { _1503,
                     _2075 };
    assign _6977 = _349[0:0];
    assign _6978 = ~ _6977;
    assign _6973 = _1787[4:0];
    assign _6975 = _6973 == _3071;
    assign _6970 = _1787[5:5];
    assign _6972 = _6970 == _1495;
    assign _6976 = _6972 & _6975;
    assign _6979 = _6976 & _6978;
    assign _6980 = _6979 ? _1706 : _2074;
    assign _6981 = _4708 ? _6980 : _2074;
    assign _283 = _6981;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2074 <= _1731;
        else
            _2074 <= _283;
    end
    assign _6989 = _349[0:0];
    assign _6990 = ~ _6989;
    assign _6985 = _1787[4:0];
    assign _6987 = _6985 == _3077;
    assign _6982 = _1787[5:5];
    assign _6984 = _6982 == _1495;
    assign _6988 = _6984 & _6987;
    assign _6991 = _6988 & _6990;
    assign _6992 = _6991 ? _1706 : _2071;
    assign _6993 = _4708 ? _6992 : _2071;
    assign _284 = _6993;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2071 <= _1731;
        else
            _2071 <= _284;
    end
    assign _2075 = { _2071,
                     _2074 };
    assign _2076 = _2075[15:1];
    assign _2078 = { _3285,
                     _2076,
                     _3285 };
    assign _2081 = _2078 - _2080;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2084 <= _2143;
        else
            _2084 <= _2081;
    end
    assign _2085 = _2084[18:18];
    assign _2086 = ~ _2085;
    assign _2088 = { _2086,
                     _2087 };
    assign _2136 = _2088 < _2135;
    assign _2150 = _2136 & _2149;
    assign _970 = g_mode_0 == _3303;
    assign _2066 = _1834 | _970;
    assign _2065 = _2051 & _2054;
    assign _2067 = _2065 & _2066;
    assign _2151 = _2067 & _2150;
    assign _2153 = _2151 & _2152;
    assign _6879 = _2153 | _2060;
    assign _6995 = _6879 ? _3593 : _4531;
    assign _6997 = _2241 ? _1495 : _6995;
    assign _6999 = _2303 ? _1495 : _6997;
    assign _285 = _6999;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4531 <= _1495;
        else
            _4531 <= _285;
    end
    assign _4527 = ~ _2028;
    assign _4528 = _2054 & _4527;
    assign _4532 = _4528 & _4531;
    assign _4534 = _4532 & _4533;
    assign _4538 = _4534 ? _4537 : _2044;
    assign _4526 = _2052 == _1722;
    assign _4542 = _4526 ? _4541 : _4538;
    assign _5556 = g_sr[14:0];
    assign _5557 = { _5556,
                     _4542 };
    assign _7000 = _2255 ? _5557 : g_sr;
    assign _7001 = _4551 ? g_sr : _7000;
    assign _7002 = _2241 ? _7001 : g_sr;
    assign _7004 = _2303 ? _1617 : _7002;
    assign _286 = _7004;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_sr <= _1617;
        else
            g_sr <= _286;
    end
    assign _6839 = g_sr[3:0];
    assign _7012 = _349[0:0];
    assign _7013 = ~ _7012;
    assign _7008 = _1787[4:0];
    assign _7010 = _7008 == _3209;
    assign _7005 = _1787[5:5];
    assign _7007 = _7005 == _1495;
    assign _7011 = _7007 & _7010;
    assign _7014 = _7011 & _7013;
    assign _7015 = _7014 ? _1706 : _6837;
    assign _7016 = _4708 ? _7015 : _6837;
    assign _287 = _7016;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6837 <= _1731;
        else
            _6837 <= _287;
    end
    assign _6838 = _6837[3:0];
    assign _6840 = _6838 < _6839;
    assign _6841 = _6840 ? _6838 : _6839;
    assign _6843 = { _1495,
                     _6841,
                     _1503 };
    assign _2291 = _2290[5:0];
    assign _6833 = { _3285,
                     _2291 };
    assign _6844 = _6833 + _6843;
    assign _6845 = { _1731,
                     _6844 };
    assign _6846 = _6845 < _2274;
    assign _7062 = _6846 ? _3593 : g_len_known;
    assign _7024 = _349[0:0];
    assign _7025 = ~ _7024;
    assign _7020 = _1787[4:0];
    assign _7022 = _7020 == _3203;
    assign _7017 = _1787[5:5];
    assign _7019 = _7017 == _1495;
    assign _7023 = _7019 & _7022;
    assign _7026 = _7023 & _7025;
    assign _7027 = _7026 ? _1706 : _6714;
    assign _7028 = _4708 ? _7027 : _6714;
    assign _288 = _7028;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6714 <= _1731;
        else
            _6714 <= _288;
    end
    assign _6715 = _6714[5:0];
    assign _7048 = g_cnt[5:0];
    assign _7049 = _7048 == _6715;
    assign _7044 = g_cnt[15:6];
    assign _7046 = _7044 == _1507;
    assign _5550 = _2290[6:6];
    assign _7042 = ~ _5550;
    assign _7036 = _349[0:0];
    assign _7037 = ~ _7036;
    assign _7032 = _1787[4:0];
    assign _7034 = _7032 == _3113;
    assign _7029 = _1787[5:5];
    assign _7031 = _7029 == _1495;
    assign _7035 = _7031 & _7034;
    assign _7038 = _7035 & _7037;
    assign _7039 = _7038 ? _1706 : _2290;
    assign _7040 = _4708 ? _7039 : _2290;
    assign _289 = _7040;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2290 <= _1731;
        else
            _2290 <= _289;
    end
    assign _7041 = _2290[7:7];
    assign _7043 = _7041 & _7042;
    assign _7047 = _7043 & _7046;
    assign _7050 = _7047 & _7049;
    assign _7052 = _7050 ? _3593 : g_len_cap;
    assign _7053 = _2282 ? _7052 : g_len_cap;
    assign _7054 = _2255 ? _7053 : g_len_cap;
    assign _7055 = _4551 ? g_len_cap : _7054;
    assign _7056 = _2241 ? _7055 : g_len_cap;
    assign _7058 = g_len_cap ? _1495 : _7056;
    assign _7060 = _2303 ? _1495 : _7058;
    assign _290 = _7060;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_len_cap <= _1495;
        else
            g_len_cap <= _290;
    end
    assign _7063 = g_len_cap ? _7062 : g_len_known;
    assign _7065 = _2303 ? _1495 : _7063;
    assign _291 = _7065;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_len_known <= _1495;
        else
            g_len_known <= _291;
    end
    assign _2280 = g_len_known ? _2279 : _2274;
    assign _7073 = g_cnt + _8084;
    assign _7074 = _2282 ? _7073 : _7071;
    assign _2255 = ~ _2254;
    assign _7075 = _2255 ? _7074 : _7071;
    assign _7076 = _4551 ? _7071 : _7075;
    assign _7067 = g_cnt + _8084;
    assign _7068 = g_data_left ? _7067 : g_cnt;
    assign _7069 = _2254 ? g_cnt : _7068;
    assign _7070 = _2341 ? _7069 : g_cnt;
    assign _7071 = _2333 ? _7070 : g_cnt;
    assign _7077 = _2241 ? _7076 : _7071;
    assign _7079 = _2303 ? _1617 : _7077;
    assign _292 = _7079;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_cnt <= _1617;
        else
            g_cnt <= _292;
    end
    assign g_data_left = g_cnt < _2280;
    assign _2334 = _2254 | g_data_left;
    assign _2341 = _2334 | _2340;
    assign _7096 = _2341 ? _7095 : g_run;
    assign _7097 = _2333 ? _7096 : g_run;
    assign _7115 = _2241 ? _7114 : _7097;
    assign _7117 = _2303 ? _1503 : _7115;
    assign _293 = _7117;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_run <= _1503;
        else
            g_run <= _293;
    end
    assign _2253 = g_run == _2252;
    assign _7125 = _349[0:0];
    assign _7126 = ~ _7125;
    assign _7121 = _1787[4:0];
    assign _7123 = _7121 == _3101;
    assign _7118 = _1787[5:5];
    assign _7120 = _7118 == _1495;
    assign _7124 = _7120 & _7123;
    assign _7127 = _7124 & _7126;
    assign _7128 = _7127 ? _1706 : _2244;
    assign _7129 = _4708 ? _7128 : _2244;
    assign _294 = _7129;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2244 <= _1731;
        else
            _2244 <= _294;
    end
    assign _2245 = _2244[1:0];
    assign _2247 = _2245 == _3285;
    assign _2248 = ~ _2247;
    assign _2254 = _2248 & _2253;
    assign _4551 = _2254 & _4550;
    assign _7142 = _4551 ? _7131 : _7141;
    assign _7131 = _2060 ? _1495 : g_slip;
    assign _7143 = _2241 ? _7142 : _7131;
    assign _7145 = _2303 ? _1495 : _7143;
    assign _295 = _7145;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_slip <= _1495;
        else
            g_slip <= _295;
    end
    assign _2052 = _1823[4:3];
    assign _2054 = _2052 == _1723;
    assign _2050 = ~ _2028;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2047 <= _1495;
        else
            _2047 <= _2044;
    end
    assign _2040 = _437[7:7];
    assign _2039 = _437[6:6];
    assign _2038 = _437[5:5];
    assign _2037 = _437[4:4];
    assign _2036 = _437[3:3];
    assign _2035 = _437[2:2];
    assign _2034 = _437[1:1];
    assign _2033 = _437[0:0];
    assign _7153 = _349[0:0];
    assign _7154 = ~ _7153;
    assign _7149 = _1787[4:0];
    assign _7151 = _7149 == _3095;
    assign _7146 = _1787[5:5];
    assign _7148 = _7146 == _1495;
    assign _7152 = _7148 & _7151;
    assign _7155 = _7152 & _7154;
    assign _7156 = _7155 ? _1706 : _2031;
    assign _7157 = _4708 ? _7156 : _2031;
    assign _296 = _7157;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2031 <= _1731;
        else
            _2031 <= _296;
    end
    assign _2032 = _2031[5:3];
    always @* begin
        case (_2032)
        0:
            _2041 = _2033;
        1:
            _2041 = _2034;
        2:
            _2041 = _2035;
        3:
            _2041 = _2036;
        4:
            _2041 = _2037;
        5:
            _2041 = _2038;
        6:
            _2041 = _2039;
        default:
            _2041 = _2040;
        endcase
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2044 <= _1495;
        else
            _2044 <= _2041;
    end
    assign _2048 = _2044 ^ _2047;
    assign _2049 = _1824 & _2048;
    assign _2051 = _2049 & _2050;
    assign _2055 = _2051 & _2054;
    assign _2056 = _2055 & _1834;
    assign _2060 = _2056 & g_slip;
    assign _2323 = ~ _2060;
    assign _2331 = _2323 & _2330;
    assign _7165 = _349[0:0];
    assign _7166 = ~ _7165;
    assign _7161 = _1787[4:0];
    assign _7163 = _7161 == _3239;
    assign _7158 = _1787[5:5];
    assign _7160 = _7158 == _1495;
    assign _7164 = _7160 & _7163;
    assign _7167 = _7164 & _7166;
    assign _7168 = _7167 ? _1706 : _2025;
    assign _7169 = _4708 ? _7168 : _2025;
    assign _297 = _7169;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2025 <= _1731;
        else
            _2025 <= _297;
    end
    assign _2026 = _2025[3:3];
    assign _2027 = _1824 & _2026;
    assign _2022 = _1823[1:1];
    assign _2028 = _2022 | _2027;
    assign _2332 = _2028 ? _2239 : _2331;
    assign _2321 = ~ _1824;
    assign _1875 = f_pkt_addr0 < _1874;
    assign _1876 = ~ _1875;
    assign _1865 = { gnd,
                     _1849 };
    assign _7177 = _349[0:0];
    assign _7178 = ~ _7177;
    assign _7173 = _1787[4:0];
    assign _7175 = _7173 == _3215;
    assign _7170 = _1787[5:5];
    assign _7172 = _7170 == _1495;
    assign _7176 = _7172 & _7175;
    assign _7179 = _7176 & _7178;
    assign _7180 = _7179 ? _1706 : _1862;
    assign _7181 = _4708 ? _7180 : _1862;
    assign _298 = _7181;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1862 <= _1731;
        else
            _1862 <= _298;
    end
    assign _7189 = _349[0:0];
    assign _7190 = ~ _7189;
    assign _7185 = _1787[4:0];
    assign _7187 = _7185 == _3221;
    assign _7182 = _1787[5:5];
    assign _7184 = _7182 == _1495;
    assign _7188 = _7184 & _7187;
    assign _7191 = _7188 & _7190;
    assign _7192 = _7191 ? _1706 : _1858;
    assign _7193 = _4708 ? _7192 : _1858;
    assign _299 = _7193;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1858 <= _1731;
        else
            _1858 <= _299;
    end
    assign _1859 = _1858[3:0];
    assign _1863 = { _1859,
                     _1862 };
    assign _1864 = { gnd,
                     _1863 };
    assign f_pkt_addr0 = _1864 + _1865;
    assign _1867 = f_pkt_addr0[12:12];
    assign _1868 = ~ _1867;
    assign _7201 = _349[0:0];
    assign _7202 = ~ _7201;
    assign _7197 = _1787[4:0];
    assign _7199 = _7197 == _3227;
    assign _7194 = _1787[5:5];
    assign _7196 = _7194 == _1495;
    assign _7200 = _7196 & _7199;
    assign _7203 = _7200 & _7202;
    assign _7204 = _7203 ? _1706 : _1853;
    assign _7205 = _4708 ? _7204 : _1853;
    assign _300 = _7205;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1853 <= _1731;
        else
            _1853 <= _300;
    end
    assign _1850 = _1819[3:0];
    assign _1854 = { _1850,
                     _1853 };
    assign _7217 = _1849 + _6248;
    assign _7214 = _1849 + _6248;
    assign _7212 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7215 = _7212 ? _7214 : _1849;
    assign _1879 = _1820 & _1824;
    assign _1883 = _1879 & f_pkt_wv0;
    assign _1884 = f_pkt_tx_req0 | _1883;
    assign f_pkt_g0 = _1816 & _1884;
    assign f_pkt_wr0 = f_pkt_g0 & _1883;
    assign _7207 = f_pkt_wr0 ? _1495 : f_pkt_wv0;
    assign _7209 = f_pkt_acc0 ? _3593 : _7207;
    assign _7211 = f_spec_we ? _1495 : _7209;
    assign _301 = _7211;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pkt_wv0 <= _1495;
        else
            f_pkt_wv0 <= _301;
    end
    assign _2362 = ~ f_pkt_wv0;
    assign _2364 = _2362 | f_pkt_wr0;
    assign _2360 = _1820 & _1824;
    assign f_pkt_push0 = _2359 & _2360;
    assign _2365 = f_pkt_push0 & _2364;
    assign f_pkt_acc0 = _2365 & _1877;
    assign _7218 = f_pkt_acc0 ? _7217 : _7215;
    assign _7220 = _6198 ? _1738 : _7218;
    assign _302 = _7220;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1849 <= _1738;
        else
            _1849 <= _302;
    end
    assign _1855 = _1849 < _1854;
    assign _1869 = _1855 & _1868;
    assign _1877 = _1869 & _1876;
    assign _7221 = ~ _1877;
    assign _7222 = _1839 | _7221;
    assign _303 = _7222;
    assign _2316 = ~ _1824;
    assign _2317 = _1820 & _2316;
    assign _2318 = _1832 & _2317;
    assign _2319 = _2318 & _303;
    assign _2320 = _1834 | _2319;
    assign _2322 = _2320 & _2321;
    assign _2333 = _2322 & _2332;
    assign _4472 = _2333 & _4444;
    assign _4474 = _4472 & _4473;
    assign _7223 = ~ _1824;
    assign _7224 = _1820 & _7223;
    assign _7225 = _7224 & _4474;
    assign _7229 = _7225 ? _1495 : _7227;
    assign _7231 = _6198 ? _1495 : _7229;
    assign _7233 = _6196 ? _1495 : _7231;
    assign _304 = _7233;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1839 <= _1495;
        else
            _1839 <= _304;
    end
    assign _1840 = ~ _1839;
    assign _1832 = g_mode_0 == _1722;
    assign _1835 = _1832 | _1834;
    assign _6198 = f_lane_cmd == _3629;
    assign _7235 = _6198 ? _3593 : _1829;
    assign _6194 = f_lane_cmd == _3557;
    assign _6192 = f_lane_cmd == _4521;
    assign _6195 = _6192 | _6194;
    assign _6196 = _6195 | _3337;
    assign _7237 = _6196 ? _1495 : _7235;
    assign _305 = _7237;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1829 <= _1495;
        else
            _1829 <= _305;
    end
    assign _1825 = ~ _1824;
    assign _7245 = _349[0:0];
    assign _7246 = ~ _7245;
    assign _7241 = _1787[4:0];
    assign _7243 = _7241 == _3233;
    assign _7238 = _1787[5:5];
    assign _7240 = _7238 == _1495;
    assign _7244 = _7240 & _7243;
    assign _7247 = _7244 & _7246;
    assign _7248 = _7247 ? _1706 : _1819;
    assign _7249 = _4708 ? _7248 : _1819;
    assign _306 = _7249;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1819 <= _1731;
        else
            _1819 <= _306;
    end
    assign _1820 = _1819[7:7];
    assign _1826 = _1820 & _1825;
    assign _1830 = _1826 & _1829;
    assign _1836 = _1830 & _1835;
    assign _1841 = _1836 & _1840;
    assign _1846 = _1841 & _1845;
    assign f_pkt_tx_req0 = _1846 & _1877;
    assign _1886 = f_pkt_tx_req0 | _1883;
    assign _1887 = ~ _1886;
    assign _1812 = f_beat < _3557;
    assign f_fetch_rd = f_in_fetch & _1812;
    assign _1814 = f_fetch_rd | f_sweeping;
    assign _1815 = _1814 | f_store_we;
    assign _1816 = ~ _1815;
    assign _1888 = _1816 & _1887;
    assign f_pkt_g1 = _1888 & _1951;
    assign _7250 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7252 = _6314 ? _1495 : _7250;
    assign _7254 = _6329 ? _1495 : _7252;
    assign _307 = _7254;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1916 <= _1495;
        else
            _1916 <= _307;
    end
    assign _7614 = _1916 ? _3593 : _1911;
    assign _308 = _1911;
    assign _4459 = ~ _308;
    assign _4457 = ~ _1896;
    assign _4458 = _1892 & _4457;
    assign _4460 = _4458 ? _4459 : f_tx_empty;
    assign _4480 = ~ _4460;
    assign _7262 = g_bitpos_0 + _3629;
    assign _2634 = g_cnt_0[5:0];
    assign _2639 = _2634 < _2638;
    assign _2640 = ~ _2639;
    assign _2630 = g_cnt_0[15:6];
    assign _2632 = _2630 == _1507;
    assign _2633 = ~ _2632;
    assign _2641 = _2633 | _2640;
    assign _2642 = _2629 & _2641;
    assign _7263 = _2642 ? _7262 : _7260;
    assign _7264 = _2629 ? _7263 : _7260;
    assign _7265 = _2602 ? _7264 : _7260;
    assign _7266 = _4592 ? _7260 : _7265;
    assign _7256 = g_bitpos_0 + _3629;
    assign _7257 = g_data_left_0 ? _7256 : g_bitpos_0;
    assign _7258 = _2601 ? g_bitpos_0 : _7257;
    assign _7259 = _2688 ? _7258 : g_bitpos_0;
    assign _7260 = _2680 ? _7259 : g_bitpos_0;
    assign _7267 = _2588 ? _7266 : _7260;
    assign _7269 = _2650 ? _1503 : _7267;
    assign _309 = _7269;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_bitpos_0 <= _1503;
        else
            g_bitpos_0 <= _309;
    end
    assign _4454 = g_bitpos_0 == _1503;
    assign _7289 = _7288 ? _7286 : g_lim_0;
    assign _7290 = g_len_cap_0 ? _7289 : g_lim_0;
    assign _310 = _7290;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_lim_0 <= _1731;
        else
            g_lim_0 <= _310;
    end
    assign _2626 = { _1731,
                     g_lim_0 };
    assign _7298 = _349[1:1];
    assign _7299 = ~ _7298;
    assign _7294 = _1787[4:0];
    assign _7296 = _7294 == _3191;
    assign _7291 = _1787[5:5];
    assign _7293 = _7291 == _3593;
    assign _7297 = _7293 & _7296;
    assign _7300 = _7297 & _7299;
    assign _7301 = _7300 ? _1706 : _2620;
    assign _7302 = _4708 ? _7301 : _2620;
    assign _311 = _7302;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2620 <= _1731;
        else
            _2620 <= _311;
    end
    assign _7310 = _349[1:1];
    assign _7311 = ~ _7310;
    assign _7306 = _1787[4:0];
    assign _7308 = _7306 == _3197;
    assign _7303 = _1787[5:5];
    assign _7305 = _7303 == _3593;
    assign _7309 = _7305 & _7308;
    assign _7312 = _7309 & _7311;
    assign _7313 = _7312 ? _1706 : _2617;
    assign _7314 = _4708 ? _7313 : _2617;
    assign _312 = _7314;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2617 <= _1731;
        else
            _2617 <= _312;
    end
    assign _2621 = { _2617,
                     _2620 };
    assign _7281 = g_sr_0[3:0];
    assign _7322 = _349[1:1];
    assign _7323 = ~ _7322;
    assign _7318 = _1787[4:0];
    assign _7320 = _7318 == _3209;
    assign _7315 = _1787[5:5];
    assign _7317 = _7315 == _3593;
    assign _7321 = _7317 & _7320;
    assign _7324 = _7321 & _7323;
    assign _7325 = _7324 ? _1706 : _7279;
    assign _7326 = _4708 ? _7325 : _7279;
    assign _313 = _7326;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _7279 <= _1731;
        else
            _7279 <= _313;
    end
    assign _7280 = _7279[3:0];
    assign _7282 = _7280 < _7281;
    assign _7283 = _7282 ? _7280 : _7281;
    assign _7285 = { _1495,
                     _7283,
                     _1503 };
    assign _2638 = _2637[5:0];
    assign _7275 = { _3285,
                     _2638 };
    assign _7286 = _7275 + _7285;
    assign _7287 = { _1731,
                     _7286 };
    assign _7288 = _7287 < _2621;
    assign _7360 = _7288 ? _3593 : g_len_known_0;
    assign _7334 = _349[1:1];
    assign _7335 = ~ _7334;
    assign _7330 = _1787[4:0];
    assign _7332 = _7330 == _3203;
    assign _7327 = _1787[5:5];
    assign _7329 = _7327 == _3593;
    assign _7333 = _7329 & _7332;
    assign _7336 = _7333 & _7335;
    assign _7337 = _7336 ? _1706 : _6111;
    assign _7338 = _4708 ? _7337 : _6111;
    assign _314 = _7338;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _6111 <= _1731;
        else
            _6111 <= _314;
    end
    assign _6112 = _6111[5:0];
    assign _7346 = g_cnt_0[5:0];
    assign _7347 = _7346 == _6112;
    assign _7342 = g_cnt_0[15:6];
    assign _7344 = _7342 == _1507;
    assign _7340 = ~ _5443;
    assign _7339 = _2637[7:7];
    assign _7341 = _7339 & _7340;
    assign _7345 = _7341 & _7344;
    assign _7348 = _7345 & _7347;
    assign _7350 = _7348 ? _3593 : g_len_cap_0;
    assign _7351 = _2629 ? _7350 : g_len_cap_0;
    assign _7352 = _2602 ? _7351 : g_len_cap_0;
    assign _7353 = _4592 ? g_len_cap_0 : _7352;
    assign _7354 = _2588 ? _7353 : g_len_cap_0;
    assign _7356 = g_len_cap_0 ? _1495 : _7354;
    assign _7358 = _2650 ? _1495 : _7356;
    assign _315 = _7358;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_len_cap_0 <= _1495;
        else
            g_len_cap_0 <= _315;
    end
    assign _7361 = g_len_cap_0 ? _7360 : g_len_known_0;
    assign _7363 = _2650 ? _1495 : _7361;
    assign _316 = _7363;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_len_known_0 <= _1495;
        else
            g_len_known_0 <= _316;
    end
    assign _2627 = g_len_known_0 ? _2626 : _2621;
    assign _7603 = g_cnt_0 + _8084;
    assign _2607 = ~ g_hunt_0;
    assign _2603 = _2588 & _2602;
    assign _2608 = _2603 & _2607;
    assign _2629 = _2608 & g_data_left_0;
    assign _7604 = _2629 ? _7603 : _7601;
    assign _7605 = _2602 ? _7604 : _7601;
    assign _7606 = _4592 ? _7601 : _7605;
    assign _7597 = g_cnt_0 + _8084;
    assign _7598 = g_data_left_0 ? _7597 : g_cnt_0;
    assign _7599 = _2601 ? g_cnt_0 : _7598;
    assign _7374 = _349[1:1];
    assign _7375 = ~ _7374;
    assign _7370 = _1787[4:0];
    assign _7372 = _7370 == _3107;
    assign _7367 = _1787[5:5];
    assign _7369 = _7367 == _3593;
    assign _7373 = _7369 & _7372;
    assign _7376 = _7373 & _7375;
    assign _7377 = _7376 ? _1706 : _7366;
    assign _7378 = _4708 ? _7377 : _7366;
    assign _317 = _7378;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _7366 <= _1731;
        else
            _7366 <= _317;
    end
    assign _7592 = _7366[5:0];
    assign _7587 = g_left_0 - _5520;
    assign _5494 = ~ g_data_left_0;
    assign _2651 = _2378[7:7];
    assign _7576 = _1896 & _2651;
    assign _7386 = _349[1:1];
    assign _7387 = ~ _7386;
    assign _7382 = _1787[4:0];
    assign _7384 = _7382 == _3179;
    assign _7379 = _1787[5:5];
    assign _7381 = _7379 == _3593;
    assign _7385 = _7381 & _7384;
    assign _7388 = _7385 & _7387;
    assign _7389 = _7388 ? _1706 : _5464;
    assign _7390 = _4708 ? _7389 : _5464;
    assign _318 = _7390;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5464 <= _1731;
        else
            _5464 <= _318;
    end
    assign _7398 = _349[1:1];
    assign _7399 = ~ _7398;
    assign _7394 = _1787[4:0];
    assign _7396 = _7394 == _3185;
    assign _7391 = _1787[5:5];
    assign _7393 = _7391 == _3593;
    assign _7397 = _7393 & _7396;
    assign _7400 = _7397 & _7399;
    assign _7401 = _7400 ? _1706 : _5461;
    assign _7402 = _4708 ? _7401 : _5461;
    assign _319 = _7402;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5461 <= _1731;
        else
            _5461 <= _319;
    end
    assign _5465 = { _5461,
                     _5464 };
    assign _7410 = _349[1:1];
    assign _7411 = ~ _7410;
    assign _7406 = _1787[4:0];
    assign _7408 = _7406 == _3167;
    assign _7403 = _1787[5:5];
    assign _7405 = _7403 == _3593;
    assign _7409 = _7405 & _7408;
    assign _7412 = _7409 & _7411;
    assign _7413 = _7412 ? _1706 : _5456;
    assign _7414 = _4708 ? _7413 : _5456;
    assign _320 = _7414;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5456 <= _1731;
        else
            _5456 <= _320;
    end
    assign _7422 = _349[1:1];
    assign _7423 = ~ _7422;
    assign _7418 = _1787[4:0];
    assign _7420 = _7418 == _3173;
    assign _7415 = _1787[5:5];
    assign _7417 = _7415 == _3593;
    assign _7421 = _7417 & _7420;
    assign _7424 = _7421 & _7423;
    assign _7425 = _7424 ? _1706 : _5453;
    assign _7426 = _4708 ? _7425 : _5453;
    assign _321 = _7426;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _5453 <= _1731;
        else
            _5453 <= _321;
    end
    assign _5457 = { _5453,
                     _5456 };
    assign _7428 = _2405 == _1722;
    assign _7429 = _7428 ? _2397 : g_prev_0;
    assign _7430 = _2588 ? _7429 : g_prev_0;
    assign _7432 = _2650 ? _3593 : _7430;
    assign _322 = _7432;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _322;
    end
    assign _4582 = _2397 == g_prev_0;
    assign _7434 = _7433 ? _2397 : _4578;
    assign _7435 = _2588 ? _4578 : _7434;
    assign _323 = _7435;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4578 <= _1495;
        else
            _4578 <= _323;
    end
    assign _4574 = ~ _2503;
    assign _2502 = ~ g_slip_0;
    assign _2497 = _2494[17:0];
    assign _2491 = _2431 + _2433;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2494 <= _2143;
        else
            _2494 <= _2491;
    end
    assign _2495 = _2494[18:18];
    assign _2496 = ~ _2495;
    assign _2498 = { _2496,
                     _2497 };
    assign _2489 = _2481[17:0];
    assign _2487 = _2481[18:18];
    assign _2488 = ~ _2487;
    assign _2490 = { _2488,
                     _2489 };
    assign _2499 = _2490 < _2498;
    assign _2484 = _2481[17:0];
    assign _2479 = ~ _2459;
    assign _2478 = ~ _2477;
    assign _2480 = _2478 & _2479;
    assign _2474 = { gnd,
                     g_ph_0 };
    assign _2467 = g_ph_0 == _1617;
    assign _2468 = { _2467,
                     _2467 };
    assign _2469 = { _2468,
                     _2468 };
    assign _2470 = { _2469,
                     _2469 };
    assign _2471 = { _2470,
                     _2470 };
    assign _2472 = { _2471,
                     _2467 };
    assign _2465 = { gnd,
                     _2464 };
    assign _2473 = _2465 | _2472;
    assign _2458 = ~ _2457;
    assign _7519 = ~ g_hoff_0;
    assign _7516 = _1904 & _2404;
    assign _7517 = _7516 & _2407;
    assign _7518 = _7517 ? _2457 : g_hoff_0;
    assign _2525 = _2509 < g_ph_0;
    assign _2526 = ~ _2525;
    assign _2464 = g_ph_0 - _8084;
    assign _7501 = g_ph_0 + _8084;
    assign _7502 = _2529 ? _7501 : g_ph_0;
    assign _7503 = _2523 ? _2464 : _7502;
    assign _7505 = _2417 ? _1617 : _7503;
    assign _7506 = _2413 ? _2509 : _7505;
    assign _7508 = _7506 + _8084;
    assign _7484 = _7480 == _1572;
    assign _7476 = { gnd,
                     _2428 };
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _7479 <= _1572;
        else
            _7479 <= _7476;
    end
    assign _7470 = { gnd,
                     _2428 };
    assign _7472 = _7470 - _6917;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _7475 <= _1572;
        else
            _7475 <= _7472;
    end
    assign _7446 = _349[1:1];
    assign _7447 = ~ _7446;
    assign _7442 = _1787[4:0];
    assign _7444 = _7442 == _3083;
    assign _7439 = _1787[5:5];
    assign _7441 = _7439 == _3593;
    assign _7445 = _7441 & _7444;
    assign _7448 = _7445 & _7447;
    assign _7449 = _7448 ? _1706 : _7438;
    assign _7450 = _4708 ? _7449 : _7438;
    assign _324 = _7450;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _7438 <= _1731;
        else
            _7438 <= _324;
    end
    assign _7488 = { gnd,
                     _7438 };
    assign _7490 = _7489[7:0];
    assign _7491 = _7486 ? _7490 : _7459;
    assign _7492 = _7456 ? _7491 : _7459;
    assign _7494 = _2650 ? _1731 : _7492;
    assign _325 = _7494;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _7459 <= _1731;
        else
            _7459 <= _325;
    end
    assign _7487 = { gnd,
                     _7459 };
    assign _7489 = _7487 + _7488;
    assign _7495 = _7489[8:8];
    assign _7496 = _7486 ? _7495 : g_extra_0;
    assign _7497 = _7456 ? _7496 : g_extra_0;
    assign _7499 = _2650 ? _1495 : _7497;
    assign _326 = _7499;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_extra_0 <= _1495;
        else
            g_extra_0 <= _326;
    end
    assign _7480 = g_extra_0 ? _7479 : _7475;
    assign _7466 = { gnd,
                     g_ph_0 };
    assign _7481 = _7466 == _7480;
    assign _2528 = _2503 & _2527;
    assign _2529 = _2528 & g_hoff_0;
    assign _7464 = ~ _2529;
    assign _2522 = ~ g_hoff_0;
    assign _2521 = _2503 & _2520;
    assign _2523 = _2521 & _2522;
    assign _7463 = ~ _2523;
    assign _7465 = _7463 & _7464;
    assign _7482 = _7465 & _7481;
    assign _2415 = ~ _2407;
    assign _2416 = _1904 | _2415;
    assign _2417 = _2404 & _2416;
    assign _7485 = _2417 ? _7484 : _7482;
    assign _7461 = ~ _2413;
    assign _7460 = ~ _2381;
    assign _7462 = _7460 & _7461;
    assign _7486 = _7462 & _7485;
    assign _7510 = _7486 ? _1617 : _7508;
    assign _7455 = ~ _2381;
    assign _7452 = _1904 & _2404;
    assign _7451 = _1906 | _984;
    assign _7453 = _7451 | _7452;
    assign _7454 = _7453 | _2666;
    assign _7456 = _7454 & _7455;
    assign _7511 = _7456 ? _7510 : g_ph_0;
    assign _7513 = _2650 ? _1617 : _7511;
    assign _327 = _7513;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_ph_0 <= _1617;
        else
            g_ph_0 <= _327;
    end
    assign _2524 = g_ph_0 < _2509;
    assign _2452 = _2094[7:7];
    assign _2451 = _2094[6:6];
    assign _2450 = _2094[5:5];
    assign _2449 = _2094[4:4];
    assign _2448 = _2094[3:3];
    assign _2447 = _2094[2:2];
    assign _2446 = _2094[1:1];
    assign _329 = pins_hn;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2094 <= _1731;
        else
            _2094 <= _329;
    end
    assign _2445 = _2094[0:0];
    always @* begin
        case (_2385)
        0:
            _2453 = _2445;
        1:
            _2453 = _2446;
        2:
            _2453 = _2447;
        3:
            _2453 = _2448;
        4:
            _2453 = _2449;
        5:
            _2453 = _2450;
        6:
            _2453 = _2451;
        default:
            _2453 = _2452;
        endcase
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2456 <= _1495;
        else
            _2456 <= _2453;
    end
    assign _2457 = _2456 == _2397;
    assign _2476 = ~ g_hoff_0;
    assign _2477 = _2476 & _2457;
    assign _2527 = _2477 ? _2526 : _2524;
    assign _2518 = _2481[17:0];
    assign _2516 = _2481[18:18];
    assign _2517 = ~ _2516;
    assign _2519 = { _2517,
                     _2518 };
    assign _2514 = _2511[17:0];
    assign _2505 = _2428[15:1];
    assign _2506 = { _1495,
                     _2505 };
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2509 <= _1617;
        else
            _2509 <= _2506;
    end
    assign _2511 = { gnd,
                     _2509,
                     _1722 };
    assign _2512 = _2511[18:18];
    assign _2513 = ~ _2512;
    assign _2515 = { _2513,
                     _2514 };
    assign _2520 = _2515 < _2519;
    assign _7514 = _2520 | _2527;
    assign _7515 = _2503 & _7514;
    assign _7520 = _7515 ? _7519 : _7518;
    assign _7521 = _2413 ? _2457 : _7520;
    assign _7523 = _2650 ? _1495 : _7521;
    assign _330 = _7523;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_hoff_0 <= _1495;
        else
            g_hoff_0 <= _330;
    end
    assign _2459 = g_hoff_0 & _2458;
    assign _2475 = _2459 ? _2474 : _2473;
    assign _2481 = { _2475,
                     _2480,
                     vdd };
    assign _2482 = _2481[18:18];
    assign _2483 = ~ _2482;
    assign _2485 = { _2483,
                     _2484 };
    assign _2440 = _2437[17:0];
    assign _2433 = { _1503,
                     _2428 };
    assign _7531 = _349[1:1];
    assign _7532 = ~ _7531;
    assign _7527 = _1787[4:0];
    assign _7529 = _7527 == _3071;
    assign _7524 = _1787[5:5];
    assign _7526 = _7524 == _3593;
    assign _7530 = _7526 & _7529;
    assign _7533 = _7530 & _7532;
    assign _7534 = _7533 ? _1706 : _2427;
    assign _7535 = _4708 ? _7534 : _2427;
    assign _331 = _7535;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2427 <= _1731;
        else
            _2427 <= _331;
    end
    assign _7543 = _349[1:1];
    assign _7544 = ~ _7543;
    assign _7539 = _1787[4:0];
    assign _7541 = _7539 == _3077;
    assign _7536 = _1787[5:5];
    assign _7538 = _7536 == _3593;
    assign _7542 = _7538 & _7541;
    assign _7545 = _7542 & _7544;
    assign _7546 = _7545 ? _1706 : _2424;
    assign _7547 = _4708 ? _7546 : _2424;
    assign _332 = _7547;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2424 <= _1731;
        else
            _2424 <= _332;
    end
    assign _2428 = { _2424,
                     _2427 };
    assign _2429 = _2428[15:1];
    assign _2431 = { _3285,
                     _2429,
                     _3285 };
    assign _2434 = _2431 - _2433;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2437 <= _2143;
        else
            _2437 <= _2434;
    end
    assign _2438 = _2437[18:18];
    assign _2439 = ~ _2438;
    assign _2441 = { _2439,
                     _2440 };
    assign _2486 = _2441 < _2485;
    assign _2500 = _2486 & _2499;
    assign _984 = g_mode == _3303;
    assign _2419 = _1906 | _984;
    assign _2418 = _2404 & _2407;
    assign _2420 = _2418 & _2419;
    assign _2501 = _2420 & _2500;
    assign _2503 = _2501 & _2502;
    assign _7433 = _2503 | _2413;
    assign _7549 = _7433 ? _3593 : _4572;
    assign _7551 = _2588 ? _1495 : _7549;
    assign _7553 = _2650 ? _1495 : _7551;
    assign _333 = _7553;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4572 <= _1495;
        else
            _4572 <= _333;
    end
    assign _4568 = ~ _2381;
    assign _4569 = _2407 & _4568;
    assign _4573 = _4569 & _4572;
    assign _4575 = _4573 & _4574;
    assign _4579 = _4575 ? _4578 : _2397;
    assign _4567 = _2405 == _1722;
    assign _4583 = _4567 ? _4582 : _4579;
    assign _7554 = _2602 ? _5450 : g_sr_0;
    assign _7555 = _4592 ? g_sr_0 : _7554;
    assign _7556 = _2588 ? _7555 : g_sr_0;
    assign _7558 = _2650 ? _1617 : _7556;
    assign _334 = _7558;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_sr_0 <= _1617;
        else
            g_sr_0 <= _334;
    end
    assign _5449 = g_sr_0[14:0];
    assign _5450 = { _5449,
                     _4583 };
    assign _5458 = _5450 ^ _5457;
    assign _5466 = _5458 & _5465;
    assign _5468 = _5466 == _1617;
    assign _7566 = _349[1:1];
    assign _7567 = ~ _7566;
    assign _7562 = _1787[4:0];
    assign _7564 = _7562 == _3113;
    assign _7559 = _1787[5:5];
    assign _7561 = _7559 == _3593;
    assign _7565 = _7561 & _7564;
    assign _7568 = _7565 & _7567;
    assign _7569 = _7568 ? _1706 : _2637;
    assign _7570 = _4708 ? _7569 : _2637;
    assign _335 = _7570;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2637 <= _1731;
        else
            _2637 <= _335;
    end
    assign _5443 = _2637[6:6];
    assign _5444 = ~ _5443;
    assign _5445 = _5444 | g_hunt_0;
    assign _5469 = _5445 & _5468;
    assign _7572 = _5469 ? _1495 : g_hunt_0;
    assign _7573 = _2602 ? _7572 : g_hunt_0;
    assign _7574 = _4592 ? g_hunt_0 : _7573;
    assign _7575 = _2588 ? _7574 : g_hunt_0;
    assign _7577 = _2650 ? _7576 : _7575;
    assign _336 = _7577;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_hunt_0 <= _1495;
        else
            g_hunt_0 <= _336;
    end
    assign _5492 = ~ g_hunt_0;
    assign _5491 = _2588 & _2602;
    assign _5493 = _5491 & _5492;
    assign _5495 = _5493 & _5494;
    assign _5496 = _5495 & _2687;
    assign _7588 = _5496 ? _7587 : _7585;
    assign _2602 = ~ _2601;
    assign _7589 = _2602 ? _7588 : _7585;
    assign _7590 = _4592 ? _7585 : _7589;
    assign _7581 = g_left_0 - _5520;
    assign _7582 = g_data_left_0 ? g_left_0 : _7581;
    assign _7583 = _2601 ? g_left_0 : _7582;
    assign _7584 = _2688 ? _7583 : g_left_0;
    assign _7585 = _2680 ? _7584 : g_left_0;
    assign _7591 = _2588 ? _7590 : _7585;
    assign _7593 = _7579 ? _7592 : _7591;
    assign _7595 = _2650 ? _2988 : _7593;
    assign _337 = _7595;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_left_0 <= _2988;
        else
            g_left_0 <= _337;
    end
    assign _2686 = g_left_0 == _2988;
    assign _2687 = ~ _2686;
    assign _2681 = _2601 | g_data_left_0;
    assign _2688 = _2681 | _2687;
    assign _7600 = _2688 ? _7599 : g_cnt_0;
    assign _7601 = _2680 ? _7600 : g_cnt_0;
    assign _7607 = _2588 ? _7606 : _7601;
    assign _7609 = _2650 ? _1617 : _7607;
    assign _338 = _7609;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_cnt_0 <= _1617;
        else
            g_cnt_0 <= _338;
    end
    assign g_data_left_0 = g_cnt_0 < _2627;
    assign _4451 = ~ _2601;
    assign _4452 = _4451 & g_data_left_0;
    assign _4455 = _4452 & _4454;
    assign _4479 = _2680 & _4455;
    assign _4481 = _4479 & _4480;
    assign _7610 = ~ _1896;
    assign _7611 = _1892 & _7610;
    assign _7612 = _7611 & _4481;
    assign _7616 = _7612 ? _1495 : _7614;
    assign _6314 = f_lane_cmd == _4680;
    assign _7618 = _6314 ? _1495 : _7616;
    assign _6327 = f_lane_cmd == _3557;
    assign _6325 = f_lane_cmd == _4679;
    assign _6328 = _6325 | _6327;
    assign _6329 = _6328 | _3337;
    assign _7620 = _6329 ? _1495 : _7618;
    assign _339 = _7620;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1911 <= _1495;
        else
            _1911 <= _339;
    end
    assign _7622 = _1911 | _7621;
    assign _340 = _7622;
    assign _2663 = ~ _1896;
    assign _7630 = _349[1:1];
    assign _7631 = ~ _7630;
    assign _7626 = _1787[4:0];
    assign _7628 = _7626 == _3233;
    assign _7623 = _1787[5:5];
    assign _7625 = _7623 == _3593;
    assign _7629 = _7625 & _7628;
    assign _7632 = _7629 & _7631;
    assign _7633 = _7632 ? _1706 : _1891;
    assign _7634 = _4708 ? _7633 : _1891;
    assign _341 = _7634;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1891 <= _1731;
        else
            _1891 <= _341;
    end
    assign _1892 = _1891[7:7];
    assign _2664 = _1892 & _2663;
    assign _2665 = _1904 & _2664;
    assign _2666 = _2665 & _340;
    assign _2667 = _1906 | _2666;
    assign _2669 = _2667 & _2668;
    assign _2680 = _2669 & _2679;
    assign _7652 = _2680 ? _7651 : g_run_0;
    assign _7670 = _2588 ? _7669 : _7652;
    assign _7672 = _2650 ? _1503 : _7670;
    assign _342 = _7672;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_run_0 <= _1503;
        else
            g_run_0 <= _342;
    end
    assign _2600 = g_run_0 == _2599;
    assign _7680 = _349[1:1];
    assign _7681 = ~ _7680;
    assign _7676 = _1787[4:0];
    assign _7678 = _7676 == _3101;
    assign _7673 = _1787[5:5];
    assign _7675 = _7673 == _3593;
    assign _7679 = _7675 & _7678;
    assign _7682 = _7679 & _7681;
    assign _7683 = _7682 ? _1706 : _2591;
    assign _7684 = _4708 ? _7683 : _2591;
    assign _343 = _7684;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2591 <= _1731;
        else
            _2591 <= _343;
    end
    assign _2592 = _2591[1:0];
    assign _2594 = _2592 == _3285;
    assign _2595 = ~ _2594;
    assign _2601 = _2595 & _2600;
    assign _4592 = _2601 & _4591;
    assign _7697 = _4592 ? _7686 : _7696;
    assign _7686 = _2413 ? _1495 : g_slip_0;
    assign _7698 = _2588 ? _7697 : _7686;
    assign _7700 = _2650 ? _1495 : _7698;
    assign _344 = _7700;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_slip_0 <= _1495;
        else
            g_slip_0 <= _344;
    end
    assign _2405 = _1895[4:3];
    assign _2407 = _2405 == _1723;
    assign _2403 = ~ _2381;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2400 <= _1495;
        else
            _2400 <= _2397;
    end
    assign _2393 = _437[7:7];
    assign _2392 = _437[6:6];
    assign _2391 = _437[5:5];
    assign _2390 = _437[4:4];
    assign _2389 = _437[3:3];
    assign _2388 = _437[2:2];
    assign _2387 = _437[1:1];
    assign _2386 = _437[0:0];
    assign _7708 = _349[1:1];
    assign _7709 = ~ _7708;
    assign _7704 = _1787[4:0];
    assign _7706 = _7704 == _3095;
    assign _7701 = _1787[5:5];
    assign _7703 = _7701 == _3593;
    assign _7707 = _7703 & _7706;
    assign _7710 = _7707 & _7709;
    assign _7711 = _7710 ? _1706 : _2384;
    assign _7712 = _4708 ? _7711 : _2384;
    assign _345 = _7712;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2384 <= _1731;
        else
            _2384 <= _345;
    end
    assign _2385 = _2384[5:3];
    always @* begin
        case (_2385)
        0:
            _2394 = _2386;
        1:
            _2394 = _2387;
        2:
            _2394 = _2388;
        3:
            _2394 = _2389;
        4:
            _2394 = _2390;
        5:
            _2394 = _2391;
        6:
            _2394 = _2392;
        default:
            _2394 = _2393;
        endcase
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2397 <= _1495;
        else
            _2397 <= _2394;
    end
    assign _2401 = _2397 ^ _2400;
    assign _2402 = _1896 & _2401;
    assign _2404 = _2402 & _2403;
    assign _2408 = _2404 & _2407;
    assign _2409 = _2408 & _1906;
    assign _2413 = _2409 & g_slip_0;
    assign _2414 = ~ _2413;
    assign _2553 = _2414 & _2552;
    assign _7720 = _349[1:1];
    assign _7721 = ~ _7720;
    assign _7716 = _1787[4:0];
    assign _7718 = _7716 == _3239;
    assign _7713 = _1787[5:5];
    assign _7715 = _7713 == _3593;
    assign _7719 = _7715 & _7718;
    assign _7722 = _7719 & _7721;
    assign _7723 = _7722 ? _1706 : _2378;
    assign _7724 = _4708 ? _7723 : _2378;
    assign _346 = _7724;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _2378 <= _1731;
        else
            _2378 <= _346;
    end
    assign _2379 = _2378[3:3];
    assign _2380 = _1896 & _2379;
    assign _2375 = _1895[1:1];
    assign _2381 = _2375 | _2380;
    assign _2587 = _2381 ? _2586 : _2553;
    assign _7732 = _349[1:1];
    assign _7733 = ~ _7732;
    assign _7728 = _1787[4:0];
    assign _7730 = _7728 == _3089;
    assign _7725 = _1787[5:5];
    assign _7727 = _7725 == _3593;
    assign _7731 = _7727 & _7730;
    assign _7734 = _7731 & _7733;
    assign _7735 = _7734 ? _1706 : _1895;
    assign _7736 = _4708 ? _7735 : _1895;
    assign _347 = _7736;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1895 <= _1731;
        else
            _1895 <= _347;
    end
    assign _1896 = _1895[0:0];
    assign _1906 = g_mode == _1723;
    assign _2374 = _1906 & _1896;
    assign _2588 = _2374 & _2587;
    assign _7800 = _2588 ? _7799 : _7746;
    assign _2659 = f_lane_cmd == _4679;
    assign _7802 = _2659 ? _3285 : _7800;
    assign _7579 = f_lane_cmd == _3602;
    assign _7809 = _7579 ? _7808 : _7802;
    assign _2650 = f_lane_cmd == _4680;
    assign _7816 = _2650 ? _7815 : _7809;
    assign _3436 = f_lane_cmd == _3557;
    assign _3437 = _3436 | _3337;
    assign _7818 = _3437 ? _3285 : _7816;
    assign _348 = _7818;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_mode <= _3285;
        else
            g_mode <= _348;
    end
    assign _1904 = g_mode == _1722;
    assign _1907 = _1904 | _1906;
    assign _7819 = { _1907,
                     _1835 };
    assign _349 = _7819;
    assign _7827 = _349[0:0];
    assign _7828 = ~ _7827;
    assign _7823 = _1787[4:0];
    assign _7825 = _7823 == _3089;
    assign _7820 = _1787[5:5];
    assign _7822 = _7820 == _1495;
    assign _7826 = _7822 & _7825;
    assign _7829 = _7826 & _7828;
    assign _7830 = _7829 ? _1706 : _1823;
    assign _4707 = _1690 == _4679;
    assign _4708 = _1689 & _4707;
    assign _7831 = _4708 ? _7830 : _1823;
    assign _350 = _7831;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1823 <= _1731;
        else
            _1823 <= _350;
    end
    assign _1824 = _1823[0:0];
    assign _3460 = ~ _1824;
    assign _3461 = _1834 & _3460;
    assign _3463 = _3461 & _3462;
    assign _3465 = _3463 & _3464;
    assign _3469 = _3465 & _3468;
    assign _3470 = _3469 & _2240;
    assign _3473 = _3470 & _3472;
    assign _7845 = _3473 ? _3285 : _7843;
    assign _7899 = _2241 ? _7898 : _7845;
    assign _2312 = f_lane_cmd == _4521;
    assign _7901 = _2312 ? _3285 : _7899;
    assign _6811 = f_lane_cmd == _4684;
    assign _7908 = _6811 ? _7907 : _7901;
    assign _2303 = f_lane_cmd == _3629;
    assign _7915 = _2303 ? _7914 : _7908;
    assign _3375 = _1098[90:88];
    assign _3374 = _1092[90:88];
    assign _3373 = _1086[90:88];
    assign _3372 = _492[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3372;
        1:
            f_w_tx_pin = _3373;
        2:
            f_w_tx_pin = _3374;
        default:
            f_w_tx_pin = _3375;
        endcase
    end
    assign _3368 = _1098[87:87];
    assign _3367 = _1092[87:87];
    assign _3366 = _1086[87:87];
    assign _3365 = _492[87:87];
    always @* begin
        case (f_winner)
        0:
            _3369 = _3365;
        1:
            _3369 = _3366;
        2:
            _3369 = _3367;
        default:
            _3369 = _3368;
        endcase
    end
    assign _7832 = ~ _3369;
    assign _7833 = _1634 & _7832;
    assign _7835 = _7833 ? f_w_tx_pin : _1503;
    assign f_lane_cmd = _7835;
    assign _3477 = f_lane_cmd == _3557;
    assign _3478 = _3477 | _3337;
    assign _7917 = _3478 ? _3285 : _7915;
    assign _352 = _7917;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_mode_0 <= _3285;
        else
            g_mode_0 <= _352;
    end
    assign _1834 = g_mode_0 == _1723;
    assign _2021 = _1834 & _1824;
    assign _2241 = _2021 & _2240;
    assign _2256 = _2241 & _2255;
    assign _2261 = _2256 & _2260;
    assign _2282 = _2261 & g_data_left;
    assign _2295 = _2282 & _2294;
    assign g_rx_push_0 = _2295 & _2300;
    assign _2307 = g_rx_push_0 & _2306;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            g_push_r_0 <= _1495;
        else
            g_push_r_0 <= _2307;
    end
    assign _2359 = g_push_r_0 | _2358;
    assign _4260 = _2359 & _4259;
    assign _5803 = _4260 | _4300;
    assign _4261 = _1637[3:3];
    assign _5804 = _4261 & _5803;
    assign _353 = _5804;
    assign _5033 = _353 | _5032;
    assign _5035 = _5033 & _5034;
    assign _7918 = _5035 ^ _6536;
    assign _7924 = _7918 ? _7923 : _354;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _7927 <= _2988;
        else
            _7927 <= _7924;
    end
    assign _354 = _7927;
    assign f_tx_empty = _354 == _2988;
    assign _7934 = ~ f_tx_empty;
    assign _7936 = _7934 & f_tx_head_mark;
    assign _7931 = f_a_tx_op == _1723;
    assign _4431 = _563[28:27];
    assign _4429 = _1098[95:94];
    assign _4428 = _1092[95:94];
    assign _4427 = _1086[95:94];
    assign _4426 = _492[95:94];
    always @* begin
        case (f_winner)
        0:
            _4430 = _4426;
        1:
            _4430 = _4427;
        2:
            _4430 = _4428;
        default:
            _4430 = _4429;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4431 : _4430;
    assign _7929 = f_a_tx_op == _1722;
    assign _7932 = _7929 | _7931;
    assign _7933 = f_act_en & _7932;
    assign _7937 = _7933 ? _7936 : f_tx_last;
    assign _355 = _7937;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tx_last <= _1495;
        else
            f_tx_last <= _355;
    end
    assign _1220 = _1086[62:62];
    assign _1219 = _1217 == _3546;
    assign _1221 = _1219 & _1220;
    assign _1222 = _1221 & f_tx_last;
    assign _1223 = ~ _1222;
    assign _1217 = _1086[61:58];
    always @* begin
        case (_1217)
        0:
            _1224 = _1223;
        1:
            _1224 = _898;
        2:
            _1224 = _902;
        3:
            _1224 = _906;
        4:
            _1224 = f_tx_empty;
        5:
            _1224 = _910;
        6:
            _1224 = f_flag6;
        7:
            _1224 = f_match_a;
        8:
            _1224 = _970;
        9:
            _1224 = _973;
        10:
            _1224 = _976;
        11:
            _1224 = _979;
        12:
            _1224 = _984;
        13:
            _1224 = f_flag13;
        14:
            _1224 = _1010;
        default:
            _1224 = f_flag15;
        endcase
    end
    assign _1225 = _1224 ^ _1220;
    assign _1212 = _1086[57:42];
    assign _1214 = _1212 == _1492;
    assign _1202 = _388[105:90];
    assign _1201 = _487[105:90];
    assign _1199 = f_beat == _4521;
    assign _1200 = f_in_fetch & _1199;
    assign _1203 = _1200 ? _1202 : _1201;
    assign _1204 = { gnd,
                     _1203 };
    assign _1205 = _1204 + _1187;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1208 <= _1572;
        else
            _1208 <= _1205;
    end
    assign _1209 = _1208 < _1134;
    assign _1210 = ~ _1209;
    assign _1194 = _1086[41:26];
    assign _1196 = _1194 == _1617;
    assign _1187 = { _1551,
                     _1186 };
    assign _1139 = _388[89:74];
    assign _1138 = _487[89:74];
    assign _1136 = f_beat == _4521;
    assign _1137 = f_in_fetch & _1136;
    assign _1140 = _1137 ? _1139 : _1138;
    assign _1141 = { gnd,
                     _1140 };
    assign _1188 = _1141 + _1187;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1191 <= _1572;
        else
            _1191 <= _1188;
    end
    assign _1134 = { gnd,
                     _1131 };
    assign _1192 = _1134 < _1191;
    assign _1193 = ~ _1192;
    assign _1197 = _1193 | _1196;
    assign _1211 = _1197 & _1210;
    assign _7967 = { _1510,
                     _7966 };
    assign _7960 = f_pre_fix & f_tick;
    assign _7961 = { _8087,
                     _7960 };
    assign _7957 = _528 + _8084;
    assign _7953 = _528 == _1492;
    assign _7954 = ~ _7953;
    assign _7955 = f_tick & _7954;
    assign _7958 = _7955 ? _7957 : _528;
    assign _7950 = f_ent_rst[2:2];
    assign _7951 = f_pre_fix & _7950;
    assign _7962 = _7951 ? _7961 : _7958;
    assign _7945 = f_a_rst[2:2];
    assign _7946 = f_act_en & _7945;
    assign _7968 = _7946 ? _7967 : _7962;
    assign _7970 = _3334 ? _1617 : _7968;
    assign _356 = _7970;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _528 <= _1617;
        else
            _528 <= _356;
    end
    assign _1471 = _1441[0:0];
    assign _1473 = _1471 ? _846 : _1503;
    assign _1468 = _1441[1:1];
    assign _1470 = _1468 ? _813 : _1503;
    assign _1474 = _1470 < _1473;
    assign _1475 = _1474 ? _1473 : _1470;
    assign _1463 = _1441[2:2];
    assign _1465 = _1463 ? _778 : _1503;
    assign _1460 = _1441[3:3];
    assign _1462 = _1460 ? _745 : _1503;
    assign _1466 = _1462 < _1465;
    assign _1467 = _1466 ? _1465 : _1462;
    assign _1476 = _1467 < _1475;
    assign _1477 = _1476 ? _1475 : _1467;
    assign _1453 = _1441[4:4];
    assign _1455 = _1453 ? _708 : _1503;
    assign _1450 = _1441[5:5];
    assign _1452 = _1450 ? _675 : _1503;
    assign _1456 = _1452 < _1455;
    assign _1457 = _1456 ? _1455 : _1452;
    assign _1445 = _1441[6:6];
    assign _1447 = _1445 ? _640 : _1503;
    assign _1440 = _388[39:32];
    assign _1439 = _481[39:32];
    assign _1437 = f_beat == _3557;
    assign _1438 = f_in_fetch & _1437;
    assign _1441 = _1438 ? _1440 : _1439;
    assign _1442 = _1441[7:7];
    assign _1444 = _1442 ? _607 : _1503;
    assign _1448 = _1444 < _1447;
    assign _1449 = _1448 ? _1447 : _1444;
    assign _1458 = _1449 < _1457;
    assign _1459 = _1458 ? _1457 : _1449;
    assign _1478 = _1459 < _1477;
    assign _1479 = _1478 ? _1477 : _1459;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_adjage3 <= _1503;
        else
            f_adjage3 <= _1479;
    end
    assign _1335 = _1305[0:0];
    assign _1337 = _1335 ? _846 : _1503;
    assign _1332 = _1305[1:1];
    assign _1334 = _1332 ? _813 : _1503;
    assign _1338 = _1334 < _1337;
    assign _1339 = _1338 ? _1337 : _1334;
    assign _1327 = _1305[2:2];
    assign _1329 = _1327 ? _778 : _1503;
    assign _1324 = _1305[3:3];
    assign _1326 = _1324 ? _745 : _1503;
    assign _1330 = _1326 < _1329;
    assign _1331 = _1330 ? _1329 : _1326;
    assign _1340 = _1331 < _1339;
    assign _1341 = _1340 ? _1339 : _1331;
    assign _1317 = _1305[4:4];
    assign _1319 = _1317 ? _708 : _1503;
    assign _1314 = _1305[5:5];
    assign _1316 = _1314 ? _675 : _1503;
    assign _1320 = _1316 < _1319;
    assign _1321 = _1320 ? _1319 : _1316;
    assign _1309 = _1305[6:6];
    assign _1311 = _1309 ? _640 : _1503;
    assign _1304 = _388[55:48];
    assign _7973 = f_beat == _4684;
    assign _7974 = _7973 ? _388 : _484;
    assign _7971 = _425 == _1722;
    assign _7975 = _7971 ? _7974 : _484;
    assign _357 = _7975;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _484 <= _480;
        else
            _484 <= _357;
    end
    assign _1303 = _484[55:48];
    assign _1301 = f_beat == _4684;
    assign _1302 = f_in_fetch & _1301;
    assign _1305 = _1302 ? _1304 : _1303;
    assign _1306 = _1305[7:7];
    assign _1308 = _1306 ? _607 : _1503;
    assign _1312 = _1308 < _1311;
    assign _1313 = _1312 ? _1311 : _1308;
    assign _1322 = _1313 < _1321;
    assign _1323 = _1322 ? _1321 : _1313;
    assign _1342 = _1323 < _1341;
    assign _1343 = _1342 ? _1341 : _1323;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_adjage2 <= _1503;
        else
            f_adjage2 <= _1343;
    end
    assign _1178 = _1148[0:0];
    assign _1180 = _1178 ? _846 : _1503;
    assign _1175 = _1148[1:1];
    assign _1177 = _1175 ? _813 : _1503;
    assign _1181 = _1177 < _1180;
    assign _1182 = _1181 ? _1180 : _1177;
    assign _1170 = _1148[2:2];
    assign _1172 = _1170 ? _778 : _1503;
    assign _1167 = _1148[3:3];
    assign _1169 = _1167 ? _745 : _1503;
    assign _1173 = _1169 < _1172;
    assign _1174 = _1173 ? _1172 : _1169;
    assign _1183 = _1174 < _1182;
    assign _1184 = _1183 ? _1182 : _1174;
    assign _1160 = _1148[4:4];
    assign _1162 = _1160 ? _708 : _1503;
    assign _1157 = _1148[5:5];
    assign _1159 = _1157 ? _675 : _1503;
    assign _1163 = _1159 < _1162;
    assign _1164 = _1163 ? _1162 : _1159;
    assign _1152 = _1148[6:6];
    assign _1154 = _1152 ? _640 : _1503;
    assign _1147 = _388[71:64];
    assign _7978 = f_beat == _4521;
    assign _7979 = _7978 ? _388 : _487;
    assign _7976 = _425 == _1722;
    assign _7980 = _7976 ? _7979 : _487;
    assign _358 = _7980;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _487 <= _480;
        else
            _487 <= _358;
    end
    assign _1146 = _487[71:64];
    assign _1144 = f_beat == _4521;
    assign _1145 = f_in_fetch & _1144;
    assign _1148 = _1145 ? _1147 : _1146;
    assign _1149 = _1148[7:7];
    assign _1151 = _1149 ? _607 : _1503;
    assign _1155 = _1151 < _1154;
    assign _1156 = _1155 ? _1154 : _1151;
    assign _1165 = _1156 < _1164;
    assign _1166 = _1165 ? _1164 : _1156;
    assign _1185 = _1166 < _1184;
    assign _1186 = _1185 ? _1184 : _1166;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_adjage1 <= _1503;
        else
            f_adjage1 <= _1186;
    end
    assign _844 = { _3285,
                    f_tick };
    assign _841 = { _3285,
                    f_tick };
    assign _838 = f_tage0 + _3629;
    assign _7982 = _425 == _1723;
    assign _7984 = _7982 ? _1503 : f_tage0;
    assign _7981 = _425 == _1722;
    assign _7985 = _7981 ? _845 : _7984;
    assign _359 = _7985;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage0 <= _1503;
        else
            f_tage0 <= _359;
    end
    assign _833 = f_tage0 == _3602;
    assign _834 = ~ _833;
    assign _828 = f_changed[0:0];
    assign _835 = _828 & _834;
    assign _836 = _835 & f_tick;
    assign _839 = _836 ? _838 : f_tage0;
    assign _825 = f_changed[0:0];
    assign _826 = ~ _825;
    assign _824 = f_chg_now[0:0];
    assign _827 = _824 & _826;
    assign _842 = _827 ? _841 : _839;
    assign _821 = f_changed[0:0];
    assign _820 = f_chg_now[0:0];
    assign _822 = _820 | _821;
    assign _823 = f_pre_fix & _822;
    assign _845 = _823 ? _844 : _842;
    assign _817 = f_changed_all[0:0];
    assign _818 = f_in_fetch & _817;
    assign _846 = _818 ? _845 : _1503;
    assign _815 = _552[0:0];
    assign _847 = _815 ? _846 : _1503;
    assign _811 = { _3285,
                    f_tick };
    assign _808 = { _3285,
                    f_tick };
    assign _805 = f_tage1 + _3629;
    assign _7987 = _425 == _1723;
    assign _7989 = _7987 ? _1503 : f_tage1;
    assign _7986 = _425 == _1722;
    assign _7990 = _7986 ? _812 : _7989;
    assign _360 = _7990;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage1 <= _1503;
        else
            f_tage1 <= _360;
    end
    assign _800 = f_tage1 == _3602;
    assign _801 = ~ _800;
    assign _795 = f_changed[1:1];
    assign _802 = _795 & _801;
    assign _803 = _802 & f_tick;
    assign _806 = _803 ? _805 : f_tage1;
    assign _792 = f_changed[1:1];
    assign _793 = ~ _792;
    assign _791 = f_chg_now[1:1];
    assign _794 = _791 & _793;
    assign _809 = _794 ? _808 : _806;
    assign _788 = f_changed[1:1];
    assign _787 = f_chg_now[1:1];
    assign _789 = _787 | _788;
    assign _790 = f_pre_fix & _789;
    assign _812 = _790 ? _811 : _809;
    assign _784 = f_changed_all[1:1];
    assign _785 = f_in_fetch & _784;
    assign _813 = _785 ? _812 : _1503;
    assign _782 = _552[1:1];
    assign _814 = _782 ? _813 : _1503;
    assign _848 = _814 < _847;
    assign _849 = _848 ? _847 : _814;
    assign _776 = { _3285,
                    f_tick };
    assign _773 = { _3285,
                    f_tick };
    assign _770 = f_tage2 + _3629;
    assign _7992 = _425 == _1723;
    assign _7994 = _7992 ? _1503 : f_tage2;
    assign _7991 = _425 == _1722;
    assign _7995 = _7991 ? _777 : _7994;
    assign _361 = _7995;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage2 <= _1503;
        else
            f_tage2 <= _361;
    end
    assign _765 = f_tage2 == _3602;
    assign _766 = ~ _765;
    assign _760 = f_changed[2:2];
    assign _767 = _760 & _766;
    assign _768 = _767 & f_tick;
    assign _771 = _768 ? _770 : f_tage2;
    assign _757 = f_changed[2:2];
    assign _758 = ~ _757;
    assign _756 = f_chg_now[2:2];
    assign _759 = _756 & _758;
    assign _774 = _759 ? _773 : _771;
    assign _753 = f_changed[2:2];
    assign _752 = f_chg_now[2:2];
    assign _754 = _752 | _753;
    assign _755 = f_pre_fix & _754;
    assign _777 = _755 ? _776 : _774;
    assign _749 = f_changed_all[2:2];
    assign _750 = f_in_fetch & _749;
    assign _778 = _750 ? _777 : _1503;
    assign _747 = _552[2:2];
    assign _779 = _747 ? _778 : _1503;
    assign _743 = { _3285,
                    f_tick };
    assign _740 = { _3285,
                    f_tick };
    assign _737 = f_tage3 + _3629;
    assign _7997 = _425 == _1723;
    assign _7999 = _7997 ? _1503 : f_tage3;
    assign _7996 = _425 == _1722;
    assign _8000 = _7996 ? _744 : _7999;
    assign _362 = _8000;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage3 <= _1503;
        else
            f_tage3 <= _362;
    end
    assign _732 = f_tage3 == _3602;
    assign _733 = ~ _732;
    assign _727 = f_changed[3:3];
    assign _734 = _727 & _733;
    assign _735 = _734 & f_tick;
    assign _738 = _735 ? _737 : f_tage3;
    assign _724 = f_changed[3:3];
    assign _725 = ~ _724;
    assign _723 = f_chg_now[3:3];
    assign _726 = _723 & _725;
    assign _741 = _726 ? _740 : _738;
    assign _720 = f_changed[3:3];
    assign _719 = f_chg_now[3:3];
    assign _721 = _719 | _720;
    assign _722 = f_pre_fix & _721;
    assign _744 = _722 ? _743 : _741;
    assign _716 = f_changed_all[3:3];
    assign _717 = f_in_fetch & _716;
    assign _745 = _717 ? _744 : _1503;
    assign _714 = _552[3:3];
    assign _746 = _714 ? _745 : _1503;
    assign _780 = _746 < _779;
    assign _781 = _780 ? _779 : _746;
    assign _850 = _781 < _849;
    assign _851 = _850 ? _849 : _781;
    assign _706 = { _3285,
                    f_tick };
    assign _703 = { _3285,
                    f_tick };
    assign _700 = f_tage4 + _3629;
    assign _8002 = _425 == _1723;
    assign _8004 = _8002 ? _1503 : f_tage4;
    assign _8001 = _425 == _1722;
    assign _8005 = _8001 ? _707 : _8004;
    assign _363 = _8005;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage4 <= _1503;
        else
            f_tage4 <= _363;
    end
    assign _695 = f_tage4 == _3602;
    assign _696 = ~ _695;
    assign _690 = f_changed[4:4];
    assign _697 = _690 & _696;
    assign _698 = _697 & f_tick;
    assign _701 = _698 ? _700 : f_tage4;
    assign _687 = f_changed[4:4];
    assign _688 = ~ _687;
    assign _686 = f_chg_now[4:4];
    assign _689 = _686 & _688;
    assign _704 = _689 ? _703 : _701;
    assign _683 = f_changed[4:4];
    assign _682 = f_chg_now[4:4];
    assign _684 = _682 | _683;
    assign _685 = f_pre_fix & _684;
    assign _707 = _685 ? _706 : _704;
    assign _679 = f_changed_all[4:4];
    assign _680 = f_in_fetch & _679;
    assign _708 = _680 ? _707 : _1503;
    assign _677 = _552[4:4];
    assign _709 = _677 ? _708 : _1503;
    assign _673 = { _3285,
                    f_tick };
    assign _670 = { _3285,
                    f_tick };
    assign _667 = f_tage5 + _3629;
    assign _8007 = _425 == _1723;
    assign _8009 = _8007 ? _1503 : f_tage5;
    assign _8006 = _425 == _1722;
    assign _8010 = _8006 ? _674 : _8009;
    assign _364 = _8010;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage5 <= _1503;
        else
            f_tage5 <= _364;
    end
    assign _662 = f_tage5 == _3602;
    assign _663 = ~ _662;
    assign _657 = f_changed[5:5];
    assign _664 = _657 & _663;
    assign _665 = _664 & f_tick;
    assign _668 = _665 ? _667 : f_tage5;
    assign _654 = f_changed[5:5];
    assign _655 = ~ _654;
    assign _653 = f_chg_now[5:5];
    assign _656 = _653 & _655;
    assign _671 = _656 ? _670 : _668;
    assign _650 = f_changed[5:5];
    assign _649 = f_chg_now[5:5];
    assign _651 = _649 | _650;
    assign _652 = f_pre_fix & _651;
    assign _674 = _652 ? _673 : _671;
    assign _646 = f_changed_all[5:5];
    assign _647 = f_in_fetch & _646;
    assign _675 = _647 ? _674 : _1503;
    assign _644 = _552[5:5];
    assign _676 = _644 ? _675 : _1503;
    assign _710 = _676 < _709;
    assign _711 = _710 ? _709 : _676;
    assign _638 = { _3285,
                    f_tick };
    assign _635 = { _3285,
                    f_tick };
    assign _632 = f_tage6 + _3629;
    assign _8012 = _425 == _1723;
    assign _8014 = _8012 ? _1503 : f_tage6;
    assign _8011 = _425 == _1722;
    assign _8015 = _8011 ? _639 : _8014;
    assign _365 = _8015;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage6 <= _1503;
        else
            f_tage6 <= _365;
    end
    assign _627 = f_tage6 == _3602;
    assign _628 = ~ _627;
    assign _622 = f_changed[6:6];
    assign _629 = _622 & _628;
    assign _630 = _629 & f_tick;
    assign _633 = _630 ? _632 : f_tage6;
    assign _619 = f_changed[6:6];
    assign _620 = ~ _619;
    assign _618 = f_chg_now[6:6];
    assign _621 = _618 & _620;
    assign _636 = _621 ? _635 : _633;
    assign _615 = f_changed[6:6];
    assign _614 = f_chg_now[6:6];
    assign _616 = _614 | _615;
    assign _617 = f_pre_fix & _616;
    assign _639 = _617 ? _638 : _636;
    assign _611 = f_changed_all[6:6];
    assign _612 = f_in_fetch & _611;
    assign _640 = _612 ? _639 : _1503;
    assign _609 = _552[6:6];
    assign _641 = _609 ? _640 : _1503;
    assign _605 = { _3285,
                    f_tick };
    assign _602 = { _3285,
                    f_tick };
    assign _599 = f_tage7 + _3629;
    assign _8017 = _425 == _1723;
    assign _8019 = _8017 ? _1503 : f_tage7;
    assign _8016 = _425 == _1722;
    assign _8020 = _8016 ? _606 : _8019;
    assign _366 = _8020;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_tage7 <= _1503;
        else
            f_tage7 <= _366;
    end
    assign _582 = f_tage7 == _3602;
    assign _583 = ~ _582;
    assign _577 = f_changed[7:7];
    assign _584 = _577 & _583;
    assign _597 = _584 & f_tick;
    assign _600 = _597 ? _599 : f_tage7;
    assign _574 = f_changed[7:7];
    assign _575 = ~ _574;
    assign _573 = f_chg_now[7:7];
    assign _576 = _573 & _575;
    assign _603 = _576 ? _602 : _600;
    assign _570 = f_changed[7:7];
    assign _569 = f_chg_now[7:7];
    assign _571 = _569 | _570;
    assign _572 = f_pre_fix & _571;
    assign _606 = _572 ? _605 : _603;
    assign _555 = f_changed_all[7:7];
    assign _556 = f_in_fetch & _555;
    assign _607 = _556 ? _606 : _1503;
    assign _551 = _388[87:80];
    assign _8023 = f_beat == _3629;
    assign _8024 = _8023 ? _388 : _490;
    assign _8021 = _425 == _1722;
    assign _8025 = _8021 ? _8024 : _490;
    assign _367 = _8025;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _490 <= _480;
        else
            _490 <= _367;
    end
    assign _550 = _490[87:80];
    assign _548 = f_beat == _3629;
    assign _549 = f_in_fetch & _548;
    assign _552 = _549 ? _551 : _550;
    assign _553 = _552[7:7];
    assign _608 = _553 ? _607 : _1503;
    assign _642 = _608 < _641;
    assign _643 = _642 ? _641 : _608;
    assign _712 = _643 < _711;
    assign _713 = _712 ? _711 : _643;
    assign _852 = _713 < _851;
    assign _853 = _852 ? _851 : _713;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_adjage0 <= _1503;
        else
            f_adjage0 <= _853;
    end
    always @* begin
        case (f_winner)
        0:
            _7964 = f_adjage0;
        1:
            _7964 = f_adjage1;
        2:
            _7964 = f_adjage2;
        default:
            _7964 = f_adjage3;
        endcase
    end
    assign _7966 = f_entry_now ? _1503 : _7964;
    assign _8051 = { _1510,
                     _7966 };
    assign _8047 = f_pre_fix & f_tick;
    assign _8048 = { _8087,
                     _8047 };
    assign _8044 = _525 + _8084;
    assign _8040 = _525 == _1492;
    assign _8041 = ~ _8040;
    assign _594 = 9'b111111111;
    assign _595 = _587 == _594;
    assign _591 = _587[5:0];
    assign _593 = _591 == _5643;
    assign _8026 = 9'b000000001;
    assign _8027 = _587 + _8026;
    assign _8029 = _3334 ? _5224 : _8027;
    assign _368 = _8029;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _587 <= _5224;
        else
            _587 <= _368;
    end
    assign _588 = _587[2:0];
    assign _590 = _588 == _3602;
    always @* begin
        case (_564)
        0:
            f_tick = vdd;
        1:
            f_tick = _590;
        2:
            f_tick = _593;
        default:
            f_tick = _595;
        endcase
    end
    assign _8042 = f_tick & _8041;
    assign _8045 = _8042 ? _8044 : _525;
    assign _8031 = _1634 ? _7942 : _1503;
    assign _8032 = f_in_eval ? _8031 : f_ent_rst;
    assign _8034 = _3334 ? _3602 : _8032;
    assign _369 = _8034;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_ent_rst <= _1503;
        else
            f_ent_rst <= _369;
    end
    assign _8037 = f_ent_rst[1:1];
    assign _564 = _563[63:62];
    assign _566 = _564 == _3285;
    assign _567 = ~ _566;
    assign _561 = f_beat == _4521;
    assign _558 = _467[4:4];
    assign _559 = _558 & f_in_fetch;
    assign _562 = _559 & _561;
    assign f_pre_fix = _562 & _567;
    assign _8038 = f_pre_fix & _8037;
    assign _8049 = _8038 ? _8048 : _8045;
    assign _8035 = f_a_rst[1:1];
    assign _8036 = f_act_en & _8035;
    assign _8052 = _8036 ? _8051 : _8049;
    assign _8054 = _3334 ? _1617 : _8052;
    assign _370 = _8054;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _525 <= _1617;
        else
            _525 <= _370;
    end
    assign _1130 = _1086[25:24];
    always @* begin
        case (_1130)
        0:
            _1131 = f_clk0;
        1:
            _1131 = _525;
        2:
            _1131 = _528;
        default:
            _1131 = _528;
        endcase
    end
    assign _1133 = _1131 == _1492;
    assign _1215 = _1133 ? _1214 : _1211;
    assign _508 = { f_in_eval,
                    f_in_eval };
    assign _509 = { _508,
                    _508 };
    assign _510 = { _509,
                    _509 };
    assign _1098 = f_rec[511:400];
    assign f_chgmask3 = _1098[23:16];
    assign _1092 = f_rec[399:288];
    assign f_chgmask2 = _1092[23:16];
    assign f_chgmask0 = _492[23:16];
    always @* begin
        case (f_winner)
        0:
            _8061 = f_chgmask0;
        1:
            _8061 = f_chgmask1;
        2:
            _8061 = f_chgmask2;
        default:
            _8061 = f_chgmask3;
        endcase
    end
    assign _8062 = _1634 ? _8061 : _1731;
    assign _8063 = ~ _8062;
    assign f_watch = _563[57:50];
    assign _8058 = ~ f_watch;
    assign _8059 = f_changed_all & _8058;
    assign _8064 = _8059 & _8063;
    assign _8055 = _467[0:0];
    assign _8056 = f_in_eval & _8055;
    assign _8065 = _8056 ? _8064 : _1731;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8068 <= _1731;
        else
            _8068 <= _8065;
    end
    assign f_kept = _8068;
    assign _511 = f_kept & _510;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _443 <= _1731;
        else
            _443 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _443;
    assign _8070 = _425 == _1723;
    assign _8072 = _8070 ? _1731 : f_changed;
    assign _8069 = _425 == _1722;
    assign _8073 = _8069 ? f_changed_all : _8072;
    assign _8075 = _3334 ? _1731 : _8073;
    assign _372 = _8075;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_changed <= _1731;
        else
            f_changed <= _372;
    end
    assign _507 = f_changed | f_chg_now;
    assign f_changed_all = _507 | _511;
    assign _1124 = f_changed_all & f_chgmask1;
    assign _1126 = _1124 == _1731;
    assign _1127 = ~ _1126;
    assign f_chgmask1 = _1086[23:16];
    assign _1123 = f_chgmask1 == _1731;
    assign _1128 = _1123 | _1127;
    assign _1117 = _1086[7:0];
    assign _1115 = _1086[15:8];
    assign _374 = pins_in;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _437 <= _1731;
        else
            _437 <= _374;
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_pins_s <= _1731;
        else
            f_pins_s <= _437;
    end
    assign _1116 = f_pins_s ^ _1115;
    assign _1118 = _1116 & _1117;
    assign _1120 = _1118 == _1731;
    assign _1086 = f_rec[287:176];
    assign f_valid1 = _1086[111:111];
    assign _1121 = f_valid1 & _1120;
    assign _1129 = _1121 & _1128;
    assign _1216 = _1129 & _1215;
    assign _1226 = _1216 & _1225;
    assign _1265 = _1226 & _1264;
    assign _1266 = f_in_eval & _1265;
    assign _1270 = _1266 & _1269;
    assign f_fire1 = _1270 & _1113;
    assign _1433 = f_fire1 ? _1722 : _1431;
    assign f_winner = f_fire0 ? _3285 : _1433;
    always @* begin
        case (f_winner)
        0:
            _7942 = _7938;
        1:
            _7942 = _7939;
        2:
            _7942 = _7940;
        default:
            _7942 = _7941;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7943 : _7942;
    assign _8076 = f_a_rst[0:0];
    assign _3339 = f_beat == _3557;
    assign f_in_fetch = _425 == _1722;
    assign f_entry_now = f_in_fetch & _3339;
    assign f_act_en = f_entry_now | _1634;
    assign _8077 = f_act_en & _8076;
    assign _8093 = _8077 ? _8092 : _8090;
    assign _8095 = _3334 ? _1617 : _8093;
    assign _375 = _8095;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_clk0 <= _1617;
        else
            f_clk0 <= _375;
    end
    assign _2952 = _563[33:32];
    always @* begin
        case (_2952)
        0:
            _2953 = f_clk0;
        1:
            _2953 = _525;
        2:
            _2953 = _528;
        default:
            _2953 = _528;
        endcase
    end
    assign _2951 = _563[49:34];
    assign _2954 = _2951 < _2953;
    assign _563 = f_rec[63:0];
    assign _2949 = _563[31:31];
    assign _2947 = ~ _1634;
    assign _2948 = f_in_eval & _2947;
    assign _2950 = _2948 & _2949;
    assign _2955 = _2950 & _2954;
    assign _2960 = _2955 & _2959;
    assign _2982 = _2960 | f_unexp_now;
    assign f_viol_now = _2982 | f_amb_now;
    assign _8101 = f_viol_now ? _8100 : f_beat;
    assign _8104 = _1634 ? _8103 : _8101;
    assign _8097 = _425 == _1723;
    assign _8105 = _8097 ? _8104 : f_beat;
    assign _8096 = _425 == _1722;
    assign _8108 = _8096 ? _8107 : _8105;
    assign _8110 = _3334 ? _1503 : _8108;
    assign _376 = _8110;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_beat <= _1503;
        else
            f_beat <= _376;
    end
    assign _8113 = f_beat == _3557;
    assign _8114 = _8113 ? _388 : _481;
    assign _8111 = _425 == _1722;
    assign _8115 = _8111 ? _8114 : _481;
    assign _377 = _8115;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _481 <= _480;
        else
            _481 <= _377;
    end
    assign f_rec = { _481,
                     _484,
                     _487,
                     _490 };
    assign _492 = f_rec[175:64];
    assign f_valid0 = _492[111:111];
    assign _500 = f_valid0 & _499;
    assign _518 = _500 & _517;
    assign _883 = _518 & _882;
    assign _1024 = _883 & _1023;
    assign _1071 = _1024 & _1070;
    assign f_in_eval = _425 == _1723;
    assign _1072 = f_in_eval & _1071;
    assign _1081 = _1072 & _1080;
    assign f_fire0 = _1081 & _1113;
    assign _1523 = f_fire0 | f_fire1;
    assign _1524 = _1523 | f_fire2;
    assign _1634 = _1524 | f_fire3;
    assign _8397 = _1634 ? _8396 : _8394;
    assign _8382 = _425 == _3303;
    assign _8384 = _8382 ? _3285 : _425;
    assign _8380 = _425 == _1723;
    assign _8398 = _8380 ? _8397 : _8384;
    assign _8379 = _425 == _1722;
    assign _8401 = _8379 ? _8400 : _8398;
    assign _8118 = _1706[1:1];
    assign _8117 = _4399 == _3546;
    assign _8119 = _8117 ? _8118 : _1495;
    assign _8120 = _4397 ? _8119 : _1495;
    assign _378 = _8120;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3337 <= _1495;
        else
            _3337 <= _378;
    end
    assign _8403 = _3337 ? _3285 : _8401;
    assign _8122 = _4399 == _4509;
    assign _8123 = _8122 ? _1706 : _1637;
    assign _8124 = _4397 ? _8123 : _1637;
    assign _379 = _8124;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1637 <= _1731;
        else
            _1637 <= _379;
    end
    assign _1638 = _1637[2:2];
    assign _8137 = 8'b11111101;
    assign _8138 = _1706 & _8137;
    assign _8133 = _1787[3:0];
    assign _8135 = _8133 == _4841;
    assign _8130 = _1787[4:4];
    assign _8131 = ~ _8130;
    assign _8128 = _1787[5:5];
    assign _8126 = _1690 == _1503;
    assign _8127 = _1689 & _8126;
    assign _8129 = _8127 & _8128;
    assign _8132 = _8129 & _8131;
    assign _8136 = _8132 & _8135;
    assign _8139 = _8136 ? _8138 : _467;
    assign _380 = _8139;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _467 <= _1731;
        else
            _467 <= _380;
    end
    assign _3331 = _467[5:5];
    assign _3332 = _3331 & _1638;
    assign _3333 = ~ _3332;
    assign _8142 = _1706[5:0];
    assign _8140 = 4'b0011;
    assign _8141 = _4399 == _8140;
    assign _8143 = _8141 ? _8142 : _3326;
    assign _8144 = _4397 ? _8143 : _3326;
    assign _381 = _8144;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3326 <= _2988;
        else
            _3326 <= _381;
    end
    assign _3327 = { gnd,
                     _3326 };
    assign _3328 = _3327 < _1872;
    assign _8147 = _1706[5:0];
    assign _8146 = _4399 == _4504;
    assign _8148 = _8146 ? _8147 : _3321;
    assign _8149 = _4397 ? _8148 : _3321;
    assign _382 = _8149;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3321 <= _2988;
        else
            _3321 <= _382;
    end
    assign gnd = 1'b0;
    assign _3322 = { gnd,
                     _3321 };
    assign _3323 = _3322 < _1872;
    assign _3329 = _3323 & _3328;
    assign _8156 = _8155 ? _1706 : _8152;
    assign _8157 = _4502 ? _8156 : _8152;
    assign _383 = _8157;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8152 <= _1731;
        else
            _8152 <= _383;
    end
    assign _8164 = _8163 ? _1706 : _8160;
    assign _8165 = _4502 ? _8164 : _8160;
    assign _384 = _8165;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8160 <= _1731;
        else
            _8160 <= _384;
    end
    assign _8172 = _8171 ? _1706 : _8168;
    assign _8173 = _4502 ? _8172 : _8168;
    assign _385 = _8173;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8168 <= _1731;
        else
            _8168 <= _385;
    end
    assign _8180 = _8179 ? _1706 : _8176;
    assign _8181 = _4502 ? _8180 : _8176;
    assign _386 = _8181;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8176 <= _1731;
        else
            _8176 <= _386;
    end
    assign _8368 = { _8176,
                     _8168,
                     _8160,
                     _8152 };
    assign _8366 = 32'b11111111111111111111111111111111;
    assign _8296 = 32'b11101101101110001000001100100000;
    assign _8294 = _8288[31:1];
    assign _8295 = { _1495,
                     _8294 };
    assign _8297 = _8295 ^ _8296;
    assign _8291 = _8288[31:1];
    assign _8292 = { _1495,
                     _8291 };
    assign _8284 = _8278[31:1];
    assign _8285 = { _1495,
                     _8284 };
    assign _8287 = _8285 ^ _8296;
    assign _8281 = _8278[31:1];
    assign _8282 = { _1495,
                     _8281 };
    assign _8274 = _8268[31:1];
    assign _8275 = { _1495,
                     _8274 };
    assign _8277 = _8275 ^ _8296;
    assign _8271 = _8268[31:1];
    assign _8272 = { _1495,
                     _8271 };
    assign _8264 = _8258[31:1];
    assign _8265 = { _1495,
                     _8264 };
    assign _8267 = _8265 ^ _8296;
    assign _8261 = _8258[31:1];
    assign _8262 = { _1495,
                     _8261 };
    assign _8254 = _8248[31:1];
    assign _8255 = { _1495,
                     _8254 };
    assign _8257 = _8255 ^ _8296;
    assign _8251 = _8248[31:1];
    assign _8252 = { _1495,
                     _8251 };
    assign _8244 = _8238[31:1];
    assign _8245 = { _1495,
                     _8244 };
    assign _8247 = _8245 ^ _8296;
    assign _8241 = _8238[31:1];
    assign _8242 = { _1495,
                     _8241 };
    assign _8234 = _8228[31:1];
    assign _8235 = { _1495,
                     _8234 };
    assign _8237 = _8235 ^ _8296;
    assign _8231 = _8228[31:1];
    assign _8232 = { _1495,
                     _8231 };
    assign _8224 = _8218[31:1];
    assign _8225 = { _1495,
                     _8224 };
    assign _8227 = _8225 ^ _8296;
    assign _8221 = _8218[31:1];
    assign _8222 = { _1495,
                     _8221 };
    assign _8215 = _388[127:120];
    assign _8214 = _388[119:112];
    assign _8213 = _388[111:104];
    assign _8212 = _388[103:96];
    assign _8211 = _388[95:88];
    assign _8210 = _388[87:80];
    assign _8209 = _388[79:72];
    assign _8208 = _388[71:64];
    assign _8207 = _388[63:56];
    assign _8206 = _388[55:48];
    assign _8205 = _388[47:40];
    assign _8204 = _388[39:32];
    assign _8203 = _388[31:24];
    assign _8202 = _388[23:16];
    assign _8201 = _388[15:8];
    assign _388 = ram_rec_rdata;
    assign _8200 = _388[7:0];
    assign _8197 = f_sw_cnt[3:0];
    assign _8199 = _8197 - _4509;
    always @* begin
        case (_8199)
        0:
            _8216 = _8200;
        1:
            _8216 = _8201;
        2:
            _8216 = _8202;
        3:
            _8216 = _8203;
        4:
            _8216 = _8204;
        5:
            _8216 = _8205;
        6:
            _8216 = _8206;
        7:
            _8216 = _8207;
        8:
            _8216 = _8208;
        9:
            _8216 = _8209;
        10:
            _8216 = _8210;
        11:
            _8216 = _8211;
        12:
            _8216 = _8212;
        13:
            _8216 = _8213;
        14:
            _8216 = _8214;
        default:
            _8216 = _8215;
        endcase
    end
    assign _8217 = { _472,
                     _8216 };
    assign _8194 = f_sw_cnt == _1510;
    assign _8195 = ~ _8194;
    assign _8299 = _8195 ? _8298 : _8192;
    assign _8192 = _8187 ? _8366 : _8190;
    assign _8300 = f_sweeping ? _8299 : _8192;
    assign _389 = _8300;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8190 <= _8366;
        else
            _8190 <= _389;
    end
    assign _8218 = _8190 ^ _8217;
    assign _8219 = _8218[0:0];
    assign _8228 = _8219 ? _8227 : _8222;
    assign _8229 = _8228[0:0];
    assign _8238 = _8229 ? _8237 : _8232;
    assign _8239 = _8238[0:0];
    assign _8248 = _8239 ? _8247 : _8242;
    assign _8249 = _8248[0:0];
    assign _8258 = _8249 ? _8257 : _8252;
    assign _8259 = _8258[0:0];
    assign _8268 = _8259 ? _8267 : _8262;
    assign _8269 = _8268[0:0];
    assign _8278 = _8269 ? _8277 : _8272;
    assign _8279 = _8278[0:0];
    assign _8288 = _8279 ? _8287 : _8282;
    assign _8289 = _8288[0:0];
    assign _8298 = _8289 ? _8297 : _8292;
    assign _8367 = _8298 ^ _8366;
    assign f_sw_match = _8367 == _8368;
    assign _8370 = f_sw_last ? f_sw_match : _8365;
    assign _8372 = _8353 ? _1495 : _8370;
    assign _1809 = ~ f_sweeping;
    assign _1808 = _1807 & _427;
    assign f_store_we = _1808 & _1809;
    assign _8360 = f_store_we | _8350;
    assign _8361 = _8360 | f_spec_we;
    assign _8363 = _8361 ? _1495 : f_image_valid;
    assign _8365 = _8187 ? _1495 : _8363;
    assign _1870 = 7'b1000000;
    assign _8313 = _1870 < _8303;
    assign _8307 = _1706[6:0];
    assign _8308 = _8306 ? _8307 : _8303;
    assign _8309 = _4502 ? _8308 : _8303;
    assign _390 = _8309;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8303 <= _1718;
        else
            _8303 <= _390;
    end
    assign _8311 = _8303 == _1718;
    assign _8314 = _8311 | _8313;
    assign _8316 = _8314 ? _1870 : _8303;
    assign _8317 = f_spec_we ? _8316 : _1872;
    assign _391 = _8317;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1872 <= _1870;
        else
            _1872 <= _391;
    end
    assign _1874 = { _1872,
                     _2988 };
    assign _8320 = 13'b0000000000001;
    assign _8321 = f_sw_cnt + _8320;
    assign _8319 = _8187 ? _1510 : f_sw_cnt;
    assign _8322 = f_sweeping ? _8321 : _8319;
    assign _392 = _8322;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_sw_cnt <= _1510;
        else
            f_sw_cnt <= _392;
    end
    assign f_sw_last = f_sw_cnt == _1874;
    assign _8356 = f_sw_last ? _1495 : _8346;
    assign _8304 = _1787[3:0];
    assign _8306 = _8304 == _4760;
    assign _8325 = _8306 ? _3593 : _1495;
    assign _8326 = _4502 ? _8325 : _1495;
    assign _393 = _8326;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _4627 <= _1495;
        else
            _4627 <= _393;
    end
    assign f_spec_we = _4627 & _427;
    assign _8153 = _1787[3:0];
    assign _8155 = _8153 == _4616;
    assign _8329 = _8155 ? _3593 : _1495;
    assign _8162 = 4'b1001;
    assign _8161 = _1787[3:0];
    assign _8163 = _8161 == _8162;
    assign _8331 = _8163 ? _3593 : _8329;
    assign _8170 = 4'b1010;
    assign _8169 = _1787[3:0];
    assign _8171 = _8169 == _8170;
    assign _8333 = _8171 ? _3593 : _8331;
    assign _8178 = 4'b1011;
    assign _8177 = _1787[3:0];
    assign _8179 = _8177 == _8178;
    assign _8335 = _8179 ? _3593 : _8333;
    assign _4501 = _1787[4:4];
    assign _4498 = _1787[5:5];
    assign _4499 = ~ _4498;
    assign _4496 = _1690 == _1503;
    assign _4497 = _1689 & _4496;
    assign _4500 = _4497 & _4499;
    assign _4502 = _4500 & _4501;
    assign _8336 = _4502 ? _8335 : _1495;
    assign _394 = _8336;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8350 <= _1495;
        else
            _8350 <= _394;
    end
    assign _2012 = _1690 == _3629;
    assign _2013 = _1689 & _2012;
    assign _8339 = _2013 ? _3593 : _1495;
    assign _395 = _8339;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1807 <= _1495;
        else
            _1807 <= _395;
    end
    assign _8347 = _3314 | _1807;
    assign _8351 = _8347 | _8350;
    assign _8352 = _8351 | f_spec_we;
    assign _8353 = f_sweeping & _8352;
    assign _8358 = _8353 ? _1495 : _8356;
    assign _8186 = ~ f_sweeping;
    assign _8342 = _1706[4:4];
    assign _8341 = _4399 == _3546;
    assign _8343 = _8341 ? _8342 : _1495;
    assign _8344 = _4397 ? _8343 : _1495;
    assign _396 = _8344;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8184 <= _1495;
        else
            _8184 <= _396;
    end
    assign _8185 = _8184 & _427;
    assign _8187 = _8185 & _8186;
    assign _8346 = _8187 ? _3593 : f_sweeping;
    assign _8359 = f_sweeping ? _8358 : _8346;
    assign _397 = _8359;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_sweeping <= _1495;
        else
            f_sweeping <= _397;
    end
    assign _8373 = f_sweeping ? _8372 : _8365;
    assign _398 = _8373;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            f_image_valid <= _1495;
        else
            f_image_valid <= _398;
    end
    assign _8376 = _1706[0:0];
    assign _4399 = _1787[3:0];
    assign _8375 = _4399 == _3546;
    assign _8377 = _8375 ? _8376 : _1495;
    assign _4395 = _1787[4:4];
    assign _4396 = ~ _4395;
    assign _4392 = _1787[5:5];
    assign _4393 = ~ _4392;
    assign _4390 = _1690 == _1503;
    assign _1688 = ~ _1687;
    assign _1683 = _1677 & _1682;
    assign _1689 = _1683 & _1688;
    assign _4391 = _1689 & _4390;
    assign _4394 = _4391 & _4393;
    assign _4397 = _4394 & _4396;
    assign _8378 = _4397 ? _8377 : _1495;
    assign _399 = _8378;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _3314 <= _1495;
        else
            _3314 <= _399;
    end
    assign _3318 = _3314 & f_image_valid;
    assign _3330 = _3318 & _3329;
    assign _3334 = _3330 & _3333;
    assign _8405 = _3334 ? _1722 : _8403;
    assign _400 = _8405;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _425 <= _3285;
        else
            _425 <= _400;
    end
    assign _427 = _425 == _3285;
    assign _2942 = ~ _427;
    assign _401 = _2942;
    assign _8472 = { _401,
                     _146,
                     _144,
                     _137,
                     _8470,
                     _8471,
                     _134,
                     _133 };
    assign _8469 = _1787[3:0];
    always @* begin
        case (_8469)
        0:
            _8486 = _8472;
        1:
            _8486 = _1637;
        2:
            _8486 = _8474;
        3:
            _8486 = _8476;
        4:
            _8486 = _2797;
        5:
            _8486 = _953;
        6:
            _8486 = _8477;
        7:
            _8486 = _8479;
        8:
            _8486 = _8480;
        9:
            _8486 = _8481;
        10:
            _8486 = _8482;
        11:
            _8486 = _8483;
        12:
            _8486 = _8484;
        13:
            _8486 = _8485;
        14:
            _8486 = _5844;
        default:
            _8486 = _5837;
        endcase
    end
    assign _8468 = _1787[4:4];
    assign _8504 = _8468 ? _8503 : _8486;
    assign _8467 = _1787[5:5];
    assign _8524 = _8467 ? _8523 : _8504;
    assign _8465 = _1787[4:4];
    assign _8424 = _1787[15:3];
    assign _8426 = { _8424,
                     _1503 };
    assign _8423 = _1787 + _8084;
    assign _8418 = _1787[2:0];
    assign _8420 = _8418 == _4680;
    assign _8417 = _1690 == _4684;
    assign _8421 = _8417 & _8420;
    assign _8427 = _8421 ? _8426 : _8423;
    assign _8413 = _1787[15:8];
    assign _8414 = { _8413,
                     _1706 };
    assign _8410 = _1787[7:0];
    assign _8411 = { _1706,
                     _8410 };
    assign _8409 = _1680 == _1722;
    assign _8412 = _8409 ? _8411 : _1787;
    assign _8407 = _1680 == _1723;
    assign _8415 = _8407 ? _8414 : _8412;
    assign _8428 = _1682 ? _8427 : _8415;
    assign _8429 = _1677 ? _8428 : _1787;
    assign _402 = _8429;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1787 <= _1617;
        else
            _1787 <= _402;
    end
    assign _8464 = _1787[5:5];
    assign _8466 = _8464 & _8465;
    assign _8553 = _8466 ? _8552 : _8524;
    assign _1690 = _1686[2:0];
    always @* begin
        case (_1690)
        0:
            _8577 = _8553;
        1:
            _8577 = _1731;
        2:
            _8577 = _8560;
        3:
            _8577 = _8570;
        4:
            _8577 = _1731;
        5:
            _8577 = _8573;
        6:
            _8577 = _1731;
        default:
            _8577 = _8576;
        endcase
    end
    assign _404 = mosi;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1702 <= _1495;
        else
            _1702 <= _404;
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1705 <= _1495;
        else
            _1705 <= _1702;
    end
    assign _8430 = _1706[6:0];
    assign _8431 = _1671 ? _8430 : _1699;
    assign _405 = _8431;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1699 <= _1718;
        else
            _1699 <= _405;
    end
    assign _1706 = { _1699,
                     _1705 };
    assign _8437 = _1680 == _3285;
    assign _8438 = _8437 ? _1706 : _1686;
    assign _8439 = _1677 ? _8438 : _1686;
    assign _8441 = _8435 ? _1731 : _8439;
    assign _406 = _8441;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1686 <= _1731;
        else
            _1686 <= _406;
    end
    assign _1687 = _1686[7:7];
    assign _8446 = _1680 + _1722;
    assign _8443 = _1680 == _3303;
    assign _8444 = ~ _8443;
    assign _8447 = _8444 ? _8446 : _1680;
    assign _1676 = _1674 == _3602;
    assign _1677 = _1671 & _1676;
    assign _8448 = _1677 ? _8447 : _1680;
    assign _8450 = _8435 ? _3285 : _8448;
    assign _407 = _8450;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1680 <= _3285;
        else
            _1680 <= _407;
    end
    assign _1682 = _1680 == _3303;
    assign _8462 = _1682 & _1687;
    assign _8578 = _8462 ? _8577 : _1731;
    assign _8459 = _8458[6:0];
    assign _8461 = { _8459,
                     _1495 };
    assign _8452 = _1674 + _3629;
    assign _1670 = ~ _1669;
    assign _1666 = _1659 & _1665;
    assign _1671 = _1666 & _1670;
    assign _8453 = _1671 ? _8452 : _1674;
    assign _8455 = _8435 ? _1503 : _8453;
    assign _408 = _8455;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1674 <= _1503;
        else
            _1674 <= _408;
    end
    assign _4610 = _1674 == _1503;
    assign _8579 = _4610 ? _8578 : _8461;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1669 <= _1495;
        else
            _1669 <= _1665;
    end
    assign _410 = sck;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1662 <= _1495;
        else
            _1662 <= _410;
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1665 <= _1495;
        else
            _1665 <= _1662;
    end
    assign _4603 = ~ _1665;
    assign _4604 = _1659 & _4603;
    assign _4605 = _4604 & _1669;
    assign _8580 = _4605 ? _8579 : _8458;
    assign _8434 = ~ _1658;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8433 <= vdd;
        else
            _8433 <= _1658;
    end
    assign _8435 = _8433 & _8434;
    assign _8584 = _8435 ? _8583 : _8580;
    assign _411 = _8584;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _8458 <= _1731;
        else
            _8458 <= _411;
    end
    assign _8585 = _8458[7:7];
    assign vdd = 1'b1;
    assign _413 = clear;
    assign _415 = clock;
    assign _417 = cs_n;
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1656 <= vdd;
        else
            _1656 <= _417;
    end
    always @(posedge _415 or posedge _413) begin
        if (_413)
            _1658 <= vdd;
        else
            _1658 <= _1656;
    end
    assign _1659 = ~ _1658;
    assign _8586 = _1659 & _8585;
    assign tr_gap = f_tr_gap;
    assign miso = _8586;
    assign irq = _3015;
    assign viol = _2986;
    assign entry = f_in_fetch;
    assign dbg = _2981;
    assign pins_out = _2929;
    assign pins_oe = _2927;
    assign ram_rec_addr = _2791;
    assign ram_rec_re = _2778;
    assign ram_rec_we = _2772;
    assign ram_rec_wdata = _2753;
    assign ram_rec_bm = _2010;
    assign ram_cov_addr = _1804;
    assign ram_cov_re = _1778;
    assign ram_cov_we = _1773;
    assign ram_cov_wdata = _1756;

endmodule
