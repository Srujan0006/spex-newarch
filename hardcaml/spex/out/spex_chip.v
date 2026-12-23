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

    wire [23:0] _483;
    wire [23:0] _486;
    wire [23:0] _487;
    wire [23:0] _1;
    reg [23:0] _484;
    wire [31:0] _1852;
    wire [11:0] _1846;
    wire _1843;
    wire _1844;
    wire [11:0] _1845;
    wire _1847;
    wire [11:0] _1848;
    wire [11:0] _1849;
    wire [11:0] _1835;
    wire [11:0] _1612;
    wire [11:0] _1609;
    wire [12:0] _1606;
    wire [9:0] _1603;
    wire [12:0] _1604;
    wire [12:0] _1605;
    wire [2:0] _1599;
    reg [2:0] _1579;
    wire [2:0] _2;
    reg [2:0] _1600;
    wire [12:0] _1601;
    wire [12:0] _1586;
    wire [12:0] _1585;
    wire [15:0] _1580;
    wire _1584;
    wire [12:0] _1587;
    wire [12:0] _3;
    reg [12:0] _1596;
    wire _1602;
    wire [12:0] _1607;
    wire [12:0] _1593;
    wire _1608;
    wire [11:0] _1611;
    wire _1591;
    wire [15:0] _1588;
    wire _1589;
    wire _4;
    reg _1592;
    wire [11:0] _1613;
    wire [11:0] _5;
    reg [11:0] _1836;
    wire [11:0] _1616;
    reg [1:0] _1582;
    reg [15:0] _1583;
    wire [15:0] _1614;
    wire _1615;
    wire [11:0] _1618;
    wire [11:0] _6;
    reg [11:0] _1833;
    wire _1837;
    wire _1838;
    wire [11:0] _1839;
    wire [11:0] _1830;
    wire _1840;
    wire [11:0] _1841;
    wire [7:0] _1828;
    wire _1829;
    wire [11:0] _1842;
    wire [7:0] _1826;
    wire [7:0] _1825;
    wire [1:0] _1820;
    wire [1:0] _1819;
    wire _1750;
    wire _1745;
    wire _1751;
    wire _7;
    reg _1818;
    wire [1:0] _1821;
    wire [6:0] _1815;
    wire [8:0] _1822;
    wire [7:0] _1813;
    wire [8:0] _1814;
    wire [8:0] _1823;
    wire _1824;
    wire [7:0] _1827;
    wire [31:0] _1850;
    wire [31:0] _1792;
    wire [23:0] _1804;
    wire [31:0] _1805;
    wire [31:0] _1806;
    wire [31:0] _8;
    reg [31:0] _1793;
    wire [31:0] _1851;
    wire [31:0] _1853;
    wire _1869;
    wire _1870;
    wire _1874;
    wire _1867;
    wire _1862;
    wire _1860;
    wire _1858;
    wire _1857;
    wire _1859;
    wire _1861;
    wire _1863;
    wire f_host_cov_we;
    wire _1872;
    wire _1871;
    wire _1873;
    wire _1875;
    wire [7:0] _12;
    reg [7:0] _1900;
    wire [7:0] _13;
    reg [7:0] _1896;
    wire [7:0] _1888;
    wire [7:0] _1889;
    wire [7:0] _1890;
    wire [7:0] _14;
    reg [7:0] _1881;
    wire [7:0] _1891;
    wire [7:0] _1892;
    wire [7:0] _1893;
    wire [7:0] _1897;
    wire [7:0] _1901;
    wire [127:0] _1906;
    wire [119:0] _1908;
    wire [127:0] _1909;
    wire [127:0] _1910;
    wire [127:0] _16;
    reg [127:0] _1907;
    wire [7:0] _2845;
    wire [3:0] _2843;
    wire [3:0] _2842;
    wire _2844;
    wire [7:0] _2846;
    wire [7:0] _2840;
    wire [3:0] _2838;
    wire [3:0] _2837;
    wire _2839;
    wire [7:0] _2841;
    wire [7:0] _2835;
    wire [3:0] _2833;
    wire [3:0] _2832;
    wire _2834;
    wire [7:0] _2836;
    wire [7:0] _2830;
    wire [3:0] _2828;
    wire [3:0] _2827;
    wire _2829;
    wire [7:0] _2831;
    wire [7:0] _2825;
    wire [3:0] _2823;
    wire [3:0] _2822;
    wire _2824;
    wire [7:0] _2826;
    wire [7:0] _2820;
    wire [3:0] _2818;
    wire [3:0] _2817;
    wire _2819;
    wire [7:0] _2821;
    wire [7:0] _2815;
    wire [3:0] _2813;
    wire [3:0] _2812;
    wire _2814;
    wire [7:0] _2816;
    wire [7:0] _2810;
    wire [3:0] _2808;
    wire [3:0] _2807;
    wire _2809;
    wire [7:0] _2811;
    wire [7:0] _2805;
    wire [3:0] _2803;
    wire [3:0] _2802;
    wire _2804;
    wire [7:0] _2806;
    wire [7:0] _2800;
    wire [3:0] _2798;
    wire [3:0] _2797;
    wire _2799;
    wire [7:0] _2801;
    wire [7:0] _2795;
    wire [3:0] _2793;
    wire [3:0] _2792;
    wire _2794;
    wire [7:0] _2796;
    wire [7:0] _2790;
    wire [3:0] _2788;
    wire [3:0] _2787;
    wire _2789;
    wire [7:0] _2791;
    wire [7:0] _2785;
    wire [3:0] _2783;
    wire [3:0] _2782;
    wire _2784;
    wire [7:0] _2786;
    wire [7:0] _2780;
    wire [3:0] _2778;
    wire [3:0] _2777;
    wire _2779;
    wire [7:0] _2781;
    wire [7:0] _2775;
    wire [3:0] _2773;
    wire [3:0] _2772;
    wire _2774;
    wire [7:0] _2776;
    wire [7:0] _1917;
    wire [7:0] _17;
    reg [7:0] _1916;
    wire [7:0] _1944;
    wire [7:0] _18;
    reg [7:0] _1943;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2365;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2755;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2770;
    wire [7:0] _2769;
    wire [3:0] _2767;
    wire [3:0] _2766;
    wire _2768;
    wire [7:0] _2771;
    wire [127:0] _2847;
    wire [127:0] _2848;
    wire _2849;
    wire _2903;
    wire _2914;
    wire _2850;
    wire _2915;
    wire _2930;
    wire [1:0] _2958;
    wire [1:0] _2957;
    wire [1:0] _2959;
    wire [2:0] f_beat;
    wire [1:0] _2961;
    wire [7:0] _2962;
    wire [7:0] _2955;
    wire [7:0] _2937;
    wire [7:0] _2938;
    wire [7:0] _2939;
    wire [7:0] _26;
    reg [7:0] _2933;
    wire [1:0] _2948;
    wire [7:0] _2949;
    wire [7:0] _2947;
    wire [7:0] _2950;
    wire [7:0] _2951;
    wire [7:0] _2956;
    wire [7:0] _2963;
    wire [7:0] _3097;
    wire [7:0] _3098;
    wire [7:0] _3099;
    wire [7:0] _3100;
    wire [7:0] _3101;
    wire [3:0] _3152;
    wire [3:0] _3118;
    wire [1:0] _3104;
    wire [3:0] _3108;
    wire [3:0] _3103;
    wire [1:0] _3102;
    reg [3:0] _3153;
    wire _8916;
    wire _8915;
    wire [7:0] _8917;
    wire [7:0] _3214;
    wire [7:0] _34;
    reg [7:0] _3193;
    wire [7:0] _35;
    wire [7:0] _8910;
    wire [4:0] _3429;
    wire _3430;
    wire _3431;
    reg [7:0] _3432;
    wire [4:0] _3423;
    wire _3424;
    wire _3425;
    reg [7:0] _3426;
    wire [4:0] _3417;
    wire _3418;
    wire _3419;
    reg [7:0] _3420;
    wire [4:0] _3411;
    wire _3412;
    wire _3413;
    reg [7:0] _3414;
    wire [4:0] _3405;
    wire _3406;
    wire _3407;
    reg [7:0] _3408;
    wire [4:0] _3399;
    wire _3400;
    wire _3401;
    reg [7:0] _3402;
    wire [4:0] _3393;
    wire _3394;
    wire _3395;
    reg [7:0] _3396;
    wire [4:0] _3387;
    wire _3388;
    wire _3389;
    reg [7:0] _3390;
    wire [4:0] _3381;
    wire _3382;
    wire _3383;
    reg [7:0] _3384;
    wire [4:0] _3375;
    wire _3376;
    wire _3377;
    reg [7:0] _3378;
    wire [4:0] _3369;
    wire _3370;
    wire _3371;
    reg [7:0] _3372;
    wire [4:0] _3363;
    wire _3364;
    wire _3365;
    reg [7:0] _3366;
    wire [4:0] _3357;
    wire _3358;
    wire _3359;
    reg [7:0] _3360;
    wire [4:0] _3351;
    wire _3352;
    wire _3353;
    reg [7:0] _3354;
    wire [4:0] _3345;
    wire _3346;
    wire _3347;
    reg [7:0] _3348;
    wire [4:0] _3339;
    wire _3340;
    wire _3341;
    reg [7:0] _3342;
    wire [4:0] _3333;
    wire _3334;
    wire _3335;
    reg [7:0] _3336;
    wire [4:0] _3327;
    wire _3328;
    wire _3329;
    reg [7:0] _3330;
    wire [4:0] _3321;
    wire _3322;
    wire _3323;
    reg [7:0] _3324;
    wire [4:0] _3315;
    wire _3316;
    wire _3317;
    reg [7:0] _3318;
    wire [4:0] _3309;
    wire _3310;
    wire _3311;
    reg [7:0] _3312;
    wire [4:0] _3303;
    wire _3304;
    wire _3305;
    reg [7:0] _3306;
    wire [4:0] _3297;
    wire _3298;
    wire _3299;
    reg [7:0] _3300;
    wire [4:0] _3291;
    wire _3292;
    wire _3293;
    reg [7:0] _3294;
    wire [4:0] _3285;
    wire _3286;
    wire _3287;
    reg [7:0] _3288;
    wire [4:0] _3279;
    wire _3280;
    wire _3281;
    reg [7:0] _3282;
    wire [4:0] _3273;
    wire _3274;
    wire _3275;
    reg [7:0] _3276;
    wire [4:0] _3267;
    wire _3268;
    wire _3269;
    reg [7:0] _3270;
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
    wire [4:0] _3225;
    wire [4:0] _3226;
    wire [4:0] _3220;
    wire [4:0] _3221;
    wire [4:0] _3227;
    reg [4:0] _3230;
    wire [4:0] _36;
    wire _3244;
    wire _3245;
    reg [7:0] _3246;
    wire [4:0] _3239;
    wire [4:0] _3240;
    wire [4:0] _37;
    reg [4:0] _3224;
    reg [7:0] _3433;
    wire [7:0] _38;
    wire [7:0] _8907;
    wire [7:0] _8901;
    wire [7:0] _8900;
    wire [7:0] _8899;
    wire [7:0] _8898;
    wire [7:0] _8897;
    wire [2:0] _3499;
    wire _3500;
    wire _3501;
    wire [47:0] _3498;
    reg [47:0] _3502;
    wire [2:0] _3493;
    wire _3494;
    wire _3495;
    reg [47:0] _3496;
    wire [2:0] _3487;
    wire _3488;
    wire _3489;
    reg [47:0] _3490;
    wire [2:0] _3481;
    wire _3482;
    wire _3483;
    reg [47:0] _3484;
    wire [2:0] _3475;
    wire _3476;
    wire _3477;
    reg [47:0] _3478;
    wire [2:0] _3469;
    wire _3470;
    wire _3471;
    reg [47:0] _3472;
    wire [2:0] _3463;
    wire _3464;
    wire _3465;
    reg [47:0] _3466;
    wire [2:0] _3442;
    wire [2:0] _3443;
    wire [2:0] _39;
    reg [2:0] _3440;
    wire _3458;
    wire _3459;
    reg [47:0] _3460;
    wire [2:0] _3453;
    wire [2:0] _3454;
    wire [2:0] _40;
    reg [2:0] _3451;
    reg [47:0] _3503;
    wire [47:0] _41;
    wire [7:0] _8896;
    wire [2:0] _8895;
    reg [7:0] _8902;
    wire [7:0] _8904;
    wire [7:0] _8893;
    wire [7:0] _8892;
    wire [7:0] _8891;
    wire [31:0] _43;
    wire _3504;
    wire _3505;
    wire [31:0] _3507;
    wire [31:0] _44;
    wire [7:0] _8890;
    wire [1:0] _8889;
    reg [7:0] _8894;
    wire _3786;
    wire _3787;
    wire _3784;
    wire _3788;
    reg [7:0] _3778;
    wire [7:0] _3769;
    wire [7:0] _3770;
    wire [7:0] _3560;
    wire [7:0] _3559;
    wire [7:0] _3561;
    wire [7:0] _3557;
    wire [7:0] _3556;
    wire [7:0] _3555;
    wire [7:0] _3554;
    reg [7:0] _3558;
    wire [7:0] _3562;
    wire [7:0] _3563;
    wire [7:0] _3552;
    wire [7:0] _3553;
    wire [7:0] _3564;
    wire [7:0] _3614;
    wire [7:0] _3615;
    wire [7:0] _3617;
    wire [7:0] _3619;
    wire [7:0] _45;
    reg [7:0] f_poe;
    wire [7:0] _3771;
    reg [7:0] _3774;
    wire [7:0] _3764;
    reg _3094;
    wire _3092;
    wire _3091;
    wire _3089;
    wire _3090;
    wire _3088;
    wire _3087;
    wire _3086;
    wire [2:0] _3085;
    reg _3093;
    wire _3084;
    wire _3095;
    reg _3082;
    wire _3080;
    wire _3079;
    wire _3077;
    wire _3078;
    wire _3076;
    wire _3075;
    wire _3074;
    wire [2:0] _3073;
    reg _3081;
    wire _3072;
    wire _3083;
    reg _3070;
    wire _3068;
    wire _3067;
    wire _3065;
    wire _3066;
    wire _3064;
    wire _3063;
    wire _3062;
    wire [2:0] _3061;
    reg _3069;
    wire _3060;
    wire _3071;
    reg _3058;
    wire _3056;
    wire _3055;
    wire _3053;
    wire _3054;
    wire _3052;
    wire _3051;
    wire _3050;
    wire [2:0] _3049;
    reg _3057;
    wire _3048;
    wire _3059;
    reg _3046;
    wire _3044;
    wire _3043;
    wire _3041;
    wire _3042;
    wire _3040;
    wire _3039;
    wire _3038;
    wire [2:0] _3037;
    reg _3045;
    wire _3036;
    wire _3047;
    reg _3034;
    wire _3032;
    wire _3031;
    wire _3029;
    wire _3030;
    wire _3028;
    wire _3027;
    wire _3026;
    wire [2:0] _3025;
    reg _3033;
    wire _3024;
    wire _3035;
    reg _3022;
    wire _3020;
    wire _3019;
    wire _3017;
    wire _3018;
    wire _3016;
    wire _3015;
    wire _3014;
    wire [2:0] _3013;
    reg _3021;
    wire _3012;
    wire _3023;
    wire _3657;
    wire _3654;
    wire _3655;
    wire _3656;
    wire _3658;
    wire _3660;
    wire _46;
    reg _3008;
    wire _3005;
    wire f_lane1_ck;
    wire _3698;
    wire _3695;
    wire _3696;
    wire _3697;
    wire _3699;
    wire _3701;
    wire _47;
    reg _3003;
    wire _3000;
    wire f_lane0_ck;
    reg _3010;
    wire _2998;
    wire _2997;
    wire _2993;
    wire _2994;
    wire _2992;
    wire _2991;
    wire [3:0] _3728;
    wire [7:0] _3730;
    wire [1:0] _3725;
    wire [5:0] _3724;
    wire [7:0] _3726;
    wire [6:0] _3720;
    wire [7:0] _3722;
    wire _3719;
    wire [7:0] _3723;
    wire _3718;
    wire [7:0] _3727;
    wire _3717;
    wire [7:0] _3731;
    wire [7:0] _3732;
    wire [3:0] _3609;
    wire [7:0] _3611;
    wire [5:0] _3605;
    wire [7:0] _3607;
    wire [6:0] _3601;
    wire [7:0] _3603;
    wire [7:0] _3598;
    wire [7:0] _3597;
    wire [7:0] _3596;
    reg [7:0] _3600;
    wire _3580;
    wire [7:0] _3604;
    wire _3579;
    wire [7:0] _3608;
    wire _3578;
    wire [7:0] _3612;
    wire _3565;
    wire f_a_tx_en;
    wire [7:0] _3613;
    wire [7:0] _3715;
    wire [7:0] _3710;
    wire [7:0] _3709;
    wire [7:0] _3711;
    wire [7:0] _3707;
    wire [7:0] _3706;
    wire [7:0] _3705;
    wire [7:0] _3704;
    reg [7:0] _3708;
    wire [7:0] _3712;
    wire [7:0] _3713;
    wire [7:0] _3549;
    wire [7:0] _3548;
    wire [7:0] _3550;
    wire [7:0] _3546;
    wire [7:0] _3545;
    wire [7:0] _3544;
    wire [7:0] _3543;
    reg [7:0] _3547;
    wire [7:0] f_a_mask;
    wire [7:0] _3702;
    wire [7:0] _3703;
    wire [7:0] _3714;
    wire [7:0] _3716;
    wire [7:0] _3733;
    wire _3540;
    wire f_drive;
    wire _3542;
    wire [7:0] _3734;
    wire [7:0] _3736;
    wire [7:0] _48;
    reg [7:0] f_pout;
    wire _2988;
    wire [23:0] _2983;
    wire [2:0] _2984;
    reg _2999;
    wire [5:0] _3741;
    wire [5:0] _3740;
    wire _3742;
    wire _3738;
    wire _3739;
    wire _3743;
    wire [7:0] _3744;
    wire [7:0] _49;
    reg [7:0] _2972;
    wire _2973;
    wire _3011;
    wire [7:0] _3096;
    wire [7:0] _50;
    wire [7:0] _3765;
    reg [7:0] _3768;
    wire [7:0] _3775;
    wire [7:0] _3779;
    wire _3781;
    wire _3782;
    wire _3761;
    wire _3762;
    wire [1:0] _3758;
    wire _3759;
    wire _3763;
    wire _3755;
    wire [5:0] _3753;
    wire _3754;
    wire _3756;
    wire _3752;
    wire _3757;
    wire [3:0] f_trip_now;
    wire [3:0] _3790;
    wire [3:0] _3792;
    wire [3:0] _51;
    reg [3:0] trip_r;
    wire [3:0] _52;
    wire _3796;
    wire _3797;
    wire _3798;
    wire _3800;
    wire _53;
    reg _3795;
    wire _54;
    wire _55;
    wire [7:0] _8884;
    wire [7:0] _8882;
    wire [7:0] _8881;
    wire [7:0] _8880;
    wire [31:0] _4448;
    wire _4446;
    wire [31:0] _4449;
    wire _4438;
    wire [31:0] _4441;
    wire _4430;
    wire [31:0] _4433;
    wire _4422;
    wire [31:0] _4425;
    wire _4414;
    wire [31:0] _4417;
    wire _4406;
    wire [31:0] _4409;
    wire _4398;
    wire [31:0] _4401;
    wire _4390;
    wire [31:0] _4393;
    wire _4382;
    wire [31:0] _4385;
    wire _4374;
    wire [31:0] _4377;
    wire _4366;
    wire [31:0] _4369;
    wire _4358;
    wire [31:0] _4361;
    wire _4350;
    wire [31:0] _4353;
    wire _4342;
    wire [31:0] _4345;
    wire _4334;
    wire [31:0] _4337;
    wire _4326;
    wire [31:0] _4329;
    wire _4318;
    wire [31:0] _4321;
    wire _4310;
    wire [31:0] _4313;
    wire _4302;
    wire [31:0] _4305;
    wire _4294;
    wire [31:0] _4297;
    wire [7:0] _4286;
    wire [2:0] _4269;
    wire [28:0] _3808;
    wire [28:0] _3810;
    wire [28:0] _3811;
    wire [2:0] _3804;
    wire _3806;
    wire [28:0] _3812;
    wire [28:0] _56;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4266;
    wire [2:0] _3830;
    wire _3826;
    wire _3827;
    wire _3824;
    wire _3828;
    wire [2:0] _3831;
    wire _3821;
    wire _3822;
    wire _3819;
    wire _3818;
    wire _3820;
    wire _3823;
    wire [2:0] _3833;
    wire _3814;
    wire [2:0] _3834;
    wire [2:0] _57;
    reg [2:0] _3817;
    wire _4257;
    wire [2:0] _4259;
    wire [2:0] _3851;
    wire _3847;
    wire _3848;
    wire _3845;
    wire _3849;
    wire [2:0] _3852;
    wire _3842;
    wire _3843;
    wire _3840;
    wire _3839;
    wire _3841;
    wire _3844;
    wire [2:0] _3854;
    wire _3835;
    wire [2:0] _3855;
    wire [2:0] _58;
    reg [2:0] _3838;
    wire _4254;
    wire [2:0] _4256;
    wire [2:0] _4260;
    wire [2:0] _3872;
    wire _3868;
    wire _3869;
    wire _3866;
    wire _3870;
    wire [2:0] _3873;
    wire _3863;
    wire _3864;
    wire _3861;
    wire _3860;
    wire _3862;
    wire _3865;
    wire [2:0] _3875;
    wire _3856;
    wire [2:0] _3876;
    wire [2:0] _59;
    reg [2:0] _3859;
    wire _4250;
    wire [2:0] _4252;
    wire [2:0] _3893;
    wire _3889;
    wire _3890;
    wire _3887;
    wire _3891;
    wire [2:0] _3894;
    wire _3884;
    wire _3885;
    wire _3882;
    wire _3881;
    wire _3883;
    wire _3886;
    wire [2:0] _3896;
    wire _3877;
    wire [2:0] _3897;
    wire [2:0] _60;
    reg [2:0] _3880;
    wire _4247;
    wire [2:0] _4249;
    wire [2:0] _4253;
    wire [2:0] _4261;
    wire [2:0] _3914;
    wire _3910;
    wire _3911;
    wire _3908;
    wire _3912;
    wire [2:0] _3915;
    wire _3905;
    wire _3906;
    wire _3903;
    wire _3902;
    wire _3904;
    wire _3907;
    wire [2:0] _3917;
    wire _3898;
    wire [2:0] _3918;
    wire [2:0] _61;
    reg [2:0] _3901;
    wire _4242;
    wire [2:0] _4244;
    wire [2:0] _3935;
    wire _3931;
    wire _3932;
    wire _3929;
    wire _3933;
    wire [2:0] _3936;
    wire _3926;
    wire _3927;
    wire _3924;
    wire _3923;
    wire _3925;
    wire _3928;
    wire [2:0] _3938;
    wire _3919;
    wire [2:0] _3939;
    wire [2:0] _62;
    reg [2:0] _3922;
    wire _4239;
    wire [2:0] _4241;
    wire [2:0] _4245;
    wire [2:0] _3956;
    wire _3952;
    wire _3953;
    wire _3950;
    wire _3954;
    wire [2:0] _3957;
    wire _3947;
    wire _3948;
    wire _3945;
    wire _3944;
    wire _3946;
    wire _3949;
    wire [2:0] _3959;
    wire _3940;
    wire [2:0] _3960;
    wire [2:0] _63;
    reg [2:0] _3943;
    wire _4235;
    wire [2:0] _4237;
    wire [2:0] _3977;
    wire _3973;
    wire _3974;
    wire _3971;
    wire _3975;
    wire [2:0] _3978;
    wire _3968;
    wire _3969;
    wire _3966;
    wire _3965;
    wire _3967;
    wire _3970;
    wire [2:0] _3980;
    wire _3961;
    wire [2:0] _3981;
    wire [2:0] _64;
    reg [2:0] _3964;
    wire _4232;
    wire [2:0] _4234;
    wire [2:0] _4238;
    wire [2:0] _4246;
    wire [2:0] _4262;
    wire _4227;
    wire _4226;
    wire _4228;
    wire _4224;
    wire _4223;
    wire _4225;
    wire _4229;
    wire _4220;
    wire _4219;
    wire _4221;
    wire _4217;
    wire _4216;
    wire _4218;
    wire _4222;
    wire _4230;
    wire [2:0] _4263;
    wire [2:0] _4000;
    wire _3996;
    wire _3997;
    wire _3994;
    wire _3998;
    wire [2:0] _4001;
    wire _3991;
    wire _3992;
    wire _3990;
    wire _3993;
    wire [2:0] _4003;
    wire _3984;
    wire [2:0] _3989;
    wire _3982;
    wire [2:0] _4004;
    wire [2:0] _65;
    reg [2:0] _3987;
    wire _4205;
    wire _4204;
    wire _4206;
    wire [2:0] _4208;
    wire [2:0] _4022;
    wire _4018;
    wire _4019;
    wire _4016;
    wire _4020;
    wire [2:0] _4023;
    wire _4013;
    wire _4014;
    wire _4012;
    wire _4015;
    wire [2:0] _4025;
    wire _4006;
    wire [2:0] _4011;
    wire _4005;
    wire [2:0] _4026;
    wire [2:0] _66;
    reg [2:0] _4009;
    wire _4200;
    wire _4199;
    wire _4201;
    wire [2:0] _4203;
    wire _4209;
    wire [2:0] _4210;
    wire [2:0] _4044;
    wire _4040;
    wire _4041;
    wire _4038;
    wire _4042;
    wire [2:0] _4045;
    wire _4035;
    wire _4036;
    wire _4034;
    wire _4037;
    wire [2:0] _4047;
    wire _4028;
    wire [2:0] _4033;
    wire _4027;
    wire [2:0] _4048;
    wire [2:0] _67;
    reg [2:0] _4031;
    wire _4193;
    wire _4192;
    wire _4194;
    wire [2:0] _4196;
    wire [2:0] _4066;
    wire _4062;
    wire _4063;
    wire _4060;
    wire _4064;
    wire [2:0] _4067;
    wire _4057;
    wire _4058;
    wire _4056;
    wire _4059;
    wire [2:0] _4069;
    wire _4050;
    wire [2:0] _4055;
    wire _4049;
    wire [2:0] _4070;
    wire [2:0] _68;
    reg [2:0] _4053;
    wire _4188;
    wire _4187;
    wire _4189;
    wire [2:0] _4191;
    wire _4197;
    wire [2:0] _4198;
    wire _4211;
    wire [2:0] _4212;
    wire [2:0] _4088;
    wire _4084;
    wire _4085;
    wire _4082;
    wire _4086;
    wire [2:0] _4089;
    wire _4079;
    wire _4080;
    wire _4078;
    wire _4081;
    wire [2:0] _4091;
    wire _4072;
    wire [2:0] _4077;
    wire _4071;
    wire [2:0] _4092;
    wire [2:0] _69;
    reg [2:0] _4075;
    wire _4179;
    wire _4178;
    wire _4180;
    wire [2:0] _4182;
    wire [2:0] _4110;
    wire _4106;
    wire _4107;
    wire _4104;
    wire _4108;
    wire [2:0] _4111;
    wire _4101;
    wire _4102;
    wire _4100;
    wire _4103;
    wire [2:0] _4113;
    wire _4094;
    wire [2:0] _4099;
    wire _4093;
    wire [2:0] _4114;
    wire [2:0] _70;
    reg [2:0] _4097;
    wire _4174;
    wire _4173;
    wire _4175;
    wire [2:0] _4177;
    wire _4183;
    wire [2:0] _4184;
    wire [2:0] _4132;
    wire _4128;
    wire _4129;
    wire _4126;
    wire _4130;
    wire [2:0] _4133;
    wire _4123;
    wire _4124;
    wire _4122;
    wire _4125;
    wire [2:0] _4135;
    wire _4116;
    wire [2:0] _4121;
    wire _4115;
    wire [2:0] _4136;
    wire [2:0] _71;
    reg [2:0] _4119;
    wire _4167;
    wire _4166;
    wire _4168;
    wire [2:0] _4170;
    wire [2:0] _4154;
    wire _4150;
    wire _4151;
    wire _4148;
    wire _4152;
    wire [2:0] _4155;
    wire _4145;
    wire _4146;
    wire _4144;
    wire _4147;
    wire [2:0] _4157;
    wire _4138;
    wire [2:0] _4143;
    wire _4137;
    wire [2:0] _4158;
    wire [2:0] _72;
    reg [2:0] _4141;
    wire _4162;
    wire _4161;
    wire _4163;
    wire [2:0] _4165;
    wire _4171;
    wire [2:0] _4172;
    wire _4185;
    wire [2:0] _4186;
    wire _4213;
    wire [2:0] _4214;
    wire [2:0] _4215;
    wire [2:0] _4264;
    wire [2:0] _4159;
    wire _4265;
    wire [28:0] _4268;
    wire [31:0] _4270;
    wire [47:0] _4271;
    reg [47:0] _4274;
    wire [47:0] _73;
    wire [5:0] _4285;
    wire [1:0] _4283;
    reg [1:0] _3107;
    wire [1:0] _4284;
    wire [1:0] _3140;
    wire [1:0] _3142;
    reg [1:0] _3145;
    wire [19:0] _4287;
    wire [31:0] _4289;
    wire [31:0] _4290;
    wire [30:0] _4291;
    wire [31:0] _4293;
    wire [31:0] _4298;
    wire [30:0] _4299;
    wire [31:0] _4301;
    wire [31:0] _4306;
    wire [30:0] _4307;
    wire [31:0] _4309;
    wire [31:0] _4314;
    wire [30:0] _4315;
    wire [31:0] _4317;
    wire [31:0] _4322;
    wire [30:0] _4323;
    wire [31:0] _4325;
    wire [31:0] _4330;
    wire [30:0] _4331;
    wire [31:0] _4333;
    wire [31:0] _4338;
    wire [30:0] _4339;
    wire [31:0] _4341;
    wire [31:0] _4346;
    wire [30:0] _4347;
    wire [31:0] _4349;
    wire [31:0] _4354;
    wire [30:0] _4355;
    wire [31:0] _4357;
    wire [31:0] _4362;
    wire [30:0] _4363;
    wire [31:0] _4365;
    wire [31:0] _4370;
    wire [30:0] _4371;
    wire [31:0] _4373;
    wire [31:0] _4378;
    wire [30:0] _4379;
    wire [31:0] _4381;
    wire [31:0] _4386;
    wire [30:0] _4387;
    wire [31:0] _4389;
    wire [31:0] _4394;
    wire [30:0] _4395;
    wire [31:0] _4397;
    wire [31:0] _4402;
    wire [30:0] _4403;
    wire [31:0] _4405;
    wire [31:0] _4410;
    wire [30:0] _4411;
    wire [31:0] _4413;
    wire [31:0] _4418;
    wire [30:0] _4419;
    wire [31:0] _4421;
    wire [31:0] _4426;
    wire [30:0] _4427;
    wire [31:0] _4429;
    wire [31:0] _4434;
    wire [30:0] _4435;
    wire [31:0] _4437;
    wire [31:0] _4442;
    wire [30:0] _4443;
    wire [31:0] _4445;
    wire [31:0] _4450;
    reg _3158;
    reg _3111;
    wire _4279;
    wire [31:0] _4451;
    reg _4277;
    wire _4278;
    wire [31:0] _4453;
    wire [31:0] _74;
    reg [31:0] _4282;
    wire [31:0] _75;
    wire [7:0] _8879;
    wire [2:0] _8878;
    reg [7:0] _8885;
    wire [7:0] _8876;
    wire [7:0] _8874;
    wire [7:0] _8872;
    wire [7:0] _8870;
    wire [7:0] _8868;
    wire [7:0] _8866;
    wire [7:0] _8864;
    wire [7:0] _8862;
    wire [2:0] _8860;
    reg [7:0] _8877;
    wire _8859;
    wire [7:0] _8886;
    wire [7:0] _76;
    wire [7:0] _8856;
    wire [7:0] _8854;
    wire [15:0] _77;
    wire [7:0] _8853;
    wire [7:0] _78;
    wire [3:0] _8851;
    wire [7:0] _8852;
    wire [7:0] _8849;
    wire [3:0] _8847;
    wire [7:0] _8848;
    wire [23:0] _4457;
    wire [23:0] _79;
    wire [7:0] _8845;
    wire [7:0] _8844;
    wire [7:0] _8843;
    wire [7:0] _8842;
    wire [7:0] _8841;
    wire [7:0] _4490;
    wire _4486;
    wire _4487;
    wire _4478;
    wire _4475;
    wire _4476;
    wire _4472;
    wire _4469;
    wire _4470;
    wire _4471;
    wire _4473;
    wire _4477;
    wire _4479;
    wire _4468;
    wire _4480;
    wire _4481;
    wire _4488;
    wire [7:0] _4491;
    wire [7:0] _4493;
    wire [7:0] _80;
    reg [7:0] _4484;
    wire [7:0] _4529;
    wire _4525;
    wire _4526;
    wire _4517;
    wire _4514;
    wire _4515;
    wire _4511;
    wire _4508;
    wire _4509;
    wire _4510;
    wire _4512;
    wire _4516;
    wire _4518;
    wire _4467;
    wire _4506;
    wire _4507;
    wire _4519;
    wire _4520;
    wire _4527;
    wire [7:0] _4530;
    wire [7:0] _4532;
    wire [7:0] _81;
    reg [7:0] _4523;
    wire [7:0] _4575;
    wire _4571;
    wire _4572;
    wire _4565;
    wire _4566;
    wire _4573;
    wire [7:0] _4576;
    wire [7:0] _4578;
    wire [7:0] _82;
    reg [7:0] _4569;
    wire [7:0] _4588;
    wire _4584;
    wire _4585;
    wire _4586;
    wire [7:0] _4589;
    wire [7:0] _4591;
    wire [7:0] _83;
    reg [7:0] _4582;
    wire [7:0] _4624;
    wire _4620;
    wire _4621;
    wire _4615;
    wire _4622;
    wire [7:0] _4625;
    wire _4605;
    wire _4604;
    wire _4606;
    wire _4607;
    wire _84;
    reg _4460;
    wire [7:0] _4627;
    wire [7:0] _85;
    reg [7:0] _4618;
    wire [39:0] _4628;
    wire [39:0] _86;
    wire [7:0] _8840;
    wire [3:0] _8839;
    reg [7:0] _8857;
    wire [7:0] _8836;
    wire [6:0] _87;
    wire [7:0] _8834;
    wire [7:0] _8833;
    wire [4:0] _8830;
    wire _8828;
    wire [7:0] _8831;
    wire [7:0] _8827;
    wire [7:0] _8826;
    wire [7:0] _8825;
    wire _4661;
    wire _4666;
    wire _4650;
    wire _4655;
    wire _4667;
    wire _4643;
    wire _4644;
    wire _4668;
    wire _4673;
    wire _4675;
    wire _88;
    reg _4671;
    wire _89;
    wire _4676;
    wire _4692;
    wire _4697;
    wire _4699;
    wire _90;
    reg _4695;
    wire _91;
    wire _92;
    wire _93;
    wire [7:0] _8823;
    wire [3:0] _4708;
    wire _4710;
    wire [7:0] _4711;
    wire [7:0] _4712;
    wire [7:0] _94;
    reg [7:0] _2976;
    wire [3:0] _4713;
    wire _4715;
    wire [7:0] _4716;
    wire [7:0] _4717;
    wire [7:0] _95;
    reg [7:0] _2979;
    wire [3:0] _4718;
    wire _4720;
    wire [7:0] _4721;
    wire [7:0] _4722;
    wire [7:0] _96;
    reg [7:0] _2982;
    wire [3:0] _8821;
    reg [7:0] _8837;
    wire [7:0] _8819;
    wire [2:0] _4758;
    wire [2:0] _4728;
    wire [2:0] _4729;
    wire [2:0] _4759;
    wire [2:0] _4761;
    wire [2:0] _4763;
    wire [2:0] _97;
    reg [2:0] _4725;
    wire [7:0] _4806;
    wire [2:0] _4799;
    wire [2:0] _4769;
    wire [2:0] _4770;
    wire [2:0] _4800;
    wire [2:0] _4802;
    wire [2:0] _4804;
    wire [2:0] _98;
    reg [2:0] _4766;
    wire [7:0] _4805;
    wire [15:0] _4807;
    wire [15:0] _99;
    wire [7:0] _8818;
    wire [7:0] _8817;
    wire [7:0] _8816;
    wire [23:0] _4824;
    wire [3:0] _4820;
    wire _4822;
    wire _4818;
    wire _4816;
    wire _4819;
    wire _4823;
    wire [23:0] _4825;
    wire [23:0] _4826;
    wire [23:0] _4827;
    wire [23:0] _100;
    reg [23:0] _4813;
    wire [7:0] _8815;
    wire [31:0] _4828;
    wire [31:0] _4829;
    wire [31:0] _101;
    reg [31:0] ts_reg;
    wire [31:0] _102;
    wire [7:0] _8814;
    wire [5:0] _103;
    wire [7:0] _8813;
    wire [2:0] _4908;
    wire [2:0] _4910;
    wire [2:0] _104;
    reg [2:0] _4907;
    wire [2:0] _105;
    wire _4903;
    wire [2:0] _4893;
    wire [2:0] _4890;
    wire [2:0] _4894;
    wire [2:0] _4886;
    wire [2:0] _4887;
    wire [2:0] _4895;
    wire _4878;
    wire _4871;
    wire _4872;
    wire _4873;
    wire _4874;
    wire _4879;
    wire _4880;
    wire _4864;
    wire _4865;
    wire _4863;
    wire _4866;
    wire _4867;
    wire _4868;
    wire _4860;
    wire _4861;
    wire _4918;
    wire _4920;
    wire [1:0] _4922;
    wire _4915;
    wire _4917;
    wire [1:0] _4924;
    wire [1:0] _4925;
    wire [1:0] _106;
    reg [1:0] _4857;
    wire _4858;
    wire _4859;
    wire _4862;
    wire _4869;
    wire _107;
    reg f_tw_v;
    wire _4851;
    wire _4852;
    wire _108;
    reg _1812;
    wire _4848;
    wire _4847;
    wire _4849;
    wire _4845;
    wire _4842;
    wire _4837;
    wire _4838;
    wire _4839;
    wire _4840;
    wire _4843;
    wire [1:0] _1885;
    wire _1887;
    wire _4928;
    wire _1789;
    wire _1790;
    wire _4929;
    wire _109;
    reg _1856;
    wire _4844;
    wire _4846;
    wire _4850;
    wire _4853;
    wire _4834;
    wire _4833;
    wire _4835;
    wire _4854;
    wire _4870;
    wire _4881;
    wire [2:0] _4896;
    wire _4898;
    wire _4899;
    wire _4904;
    wire _4936;
    wire _4932;
    wire _4931;
    wire _4933;
    wire _4934;
    wire _110;
    reg _3747;
    wire _4938;
    wire _111;
    reg _4902;
    wire _112;
    wire _113;
    wire _4613;
    wire [7:0] _4940;
    wire [7:0] _4941;
    wire [7:0] _4943;
    wire [7:0] _114;
    reg [7:0] _1878;
    wire _4950;
    wire _4952;
    wire _479;
    wire _475;
    wire _480;
    wire [23:0] _468;
    wire [23:0] _4946;
    wire [23:0] _4945;
    wire [23:0] _4947;
    wire [23:0] _4948;
    wire [23:0] _115;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _469;
    wire _464;
    wire _470;
    wire _471;
    wire _481;
    wire _4953;
    wire _4955;
    wire _116;
    reg tr_full;
    wire [3:0] _4964;
    wire _4966;
    wire _4961;
    wire _4962;
    wire _4959;
    wire _4957;
    wire _4958;
    wire _4960;
    wire _4963;
    wire _4967;
    wire [7:0] _4968;
    wire [7:0] _117;
    reg [7:0] _458;
    wire [7:0] _459;
    wire _461;
    wire _462;
    wire _4970;
    wire _4972;
    wire _118;
    reg f_tr_first;
    wire _444;
    wire _439;
    wire _440;
    wire _445;
    wire _463;
    wire _4612;
    wire _4614;
    wire [7:0] _119;
    reg [7:0] _1749;
    wire [7:0] _1746;
    wire _4609;
    wire _4610;
    wire _4973;
    wire _4974;
    wire _120;
    reg _1744;
    wire _4975;
    wire _121;
    reg f_tr_on;
    wire _1740;
    wire _1739;
    wire _1741;
    wire _4608;
    wire _4611;
    wire _4976;
    wire _4978;
    wire _4980;
    wire _122;
    reg _3151;
    wire _123;
    wire _4579;
    wire _4985;
    wire _4987;
    wire _124;
    reg _4983;
    wire _125;
    wire _4988;
    wire f_pkt_drop1;
    wire _126;
    wire _4990;
    wire f_pkt_drop0;
    wire _127;
    wire _4997;
    wire _4995;
    wire _4563;
    wire _4556;
    wire _4564;
    wire _4504;
    wire _4500;
    wire _4505;
    wire _4992;
    wire _128;
    wire _4993;
    wire _4994;
    wire _4996;
    wire _4998;
    wire _5000;
    wire _5002;
    wire _129;
    reg _3148;
    wire _130;
    wire [7:0] _8811;
    wire _5004;
    wire [7:0] _5005;
    wire [7:0] _5006;
    wire [7:0] _131;
    reg [7:0] _2969;
    wire [7:0] _8810;
    wire [7:0] _8808;
    wire _132;
    wire _133;
    wire _134;
    wire _8805;
    wire _135;
    wire _8804;
    wire _3112;
    wire _3113;
    wire _136;
    wire _5016;
    wire _5015;
    wire _5017;
    wire _5018;
    wire _5020;
    wire _5009;
    wire _5008;
    wire _5010;
    wire _5011;
    wire _137;
    reg _5014;
    wire _5022;
    wire _5024;
    wire _138;
    reg _3186;
    wire [3:0] _5041;
    wire [3:0] _5039;
    wire [3:0] _5042;
    wire _3447;
    wire [2:0] _5030;
    wire _5032;
    wire _5028;
    wire _5029;
    wire _5033;
    wire _5036;
    wire _139;
    reg _3446;
    wire _3448;
    wire _3435;
    wire _3436;
    wire _3437;
    wire _5037;
    wire [3:0] _5043;
    reg [3:0] _5046;
    wire [3:0] _140;
    wire _3180;
    wire _3181;
    wire [4:0] _5050;
    wire [3:0] _5047;
    wire _5049;
    wire [4:0] _5051;
    wire [4:0] _5052;
    wire [4:0] _141;
    reg [4:0] _3173;
    wire [5:0] _3174;
    wire _3175;
    wire _3176;
    wire _3170;
    wire _3177;
    wire [5:0] _3160;
    wire [4:0] _5057;
    wire _5056;
    wire [5:0] _5058;
    wire [3:0] _5053;
    wire _5055;
    wire [5:0] _5059;
    wire [5:0] _5060;
    wire [5:0] _142;
    reg [5:0] _3161;
    wire [4:0] _3162;
    wire _3164;
    wire [4:0] _3166;
    wire [5:0] _3167;
    wire _3168;
    wire _3169;
    wire _3178;
    wire _3182;
    wire _3183;
    wire _3187;
    wire _143;
    wire _5065;
    wire _5067;
    wire _5063;
    wire _5069;
    wire _5070;
    wire _5071;
    wire _5061;
    wire _5072;
    wire _5074;
    wire _144;
    reg _3117;
    wire _145;
    wire [1:0] _8734;
    wire [1:0] _8730;
    wire _8721;
    wire [1:0] _8723;
    wire _8720;
    wire [1:0] _8725;
    wire _8719;
    wire [1:0] _8727;
    wire [1:0] _8728;
    wire [7:0] _1729;
    wire _1731;
    wire _1722;
    wire [15:0] _1717;
    wire _1718;
    wire _1719;
    wire _1716;
    wire _1720;
    wire _1723;
    wire [3:0] _1713;
    wire _1715;
    wire _1724;
    wire _1711;
    wire _1707;
    wire _1708;
    wire _1705;
    wire _1709;
    wire _1712;
    wire _1703;
    wire [15:0] _1698;
    wire _1699;
    wire _1696;
    wire _1700;
    wire _1694;
    wire _1701;
    wire _1704;
    wire [1:0] _1693;
    reg _1725;
    wire _1692;
    wire _1726;
    wire [15:0] _1677;
    wire _1679;
    wire [16:0] _1672;
    wire [15:0] _1667;
    wire [15:0] _1665;
    wire [15:0] _1664;
    wire _1662;
    wire _1663;
    wire [15:0] _1666;
    wire [15:0] _1668;
    wire [16:0] _1669;
    wire [16:0] _1670;
    reg [16:0] _1673;
    wire _1674;
    wire _1675;
    wire [15:0] _1657;
    wire _1659;
    wire [13:0] _1649;
    wire [16:0] _1650;
    wire [15:0] _1646;
    wire [15:0] _1644;
    wire [15:0] _1643;
    wire _1641;
    wire _1642;
    wire [15:0] _1645;
    wire [15:0] _1647;
    wire [16:0] _1648;
    wire [16:0] _1651;
    reg [16:0] _1654;
    wire [16:0] _1639;
    wire _1655;
    wire _1656;
    wire _1660;
    wire _1676;
    wire [1:0] _1581;
    reg [15:0] _1636;
    wire _1638;
    wire _1680;
    wire [7:0] _1630;
    wire _1632;
    wire _1633;
    wire _1629;
    wire _1634;
    wire [7:0] _1623;
    wire [7:0] _1621;
    wire [7:0] _1622;
    wire [7:0] _1624;
    wire _1626;
    wire _1627;
    wire _1635;
    wire _1681;
    wire _1691;
    wire _1727;
    wire _1728;
    wire _1732;
    wire f_fire3;
    wire [7:0] _1150;
    wire _1152;
    wire _1138;
    wire _1134;
    wire _1135;
    wire _1132;
    wire _1136;
    wire _1139;
    wire [3:0] _1129;
    wire _1131;
    wire _1140;
    wire _1124;
    wire _1120;
    wire _1121;
    wire _1118;
    wire _1122;
    wire _1125;
    wire _1116;
    wire [15:0] _1111;
    wire _1112;
    wire _1106;
    wire _1113;
    wire _1104;
    wire _1114;
    wire _1117;
    wire [1:0] _1103;
    reg _1141;
    wire _1102;
    wire _1142;
    wire [15:0] _951;
    wire _953;
    wire [15:0] _941;
    wire [15:0] _939;
    wire [15:0] _938;
    wire _936;
    wire _937;
    wire [15:0] _940;
    wire [15:0] _942;
    wire [16:0] _943;
    wire [16:0] _944;
    reg [16:0] _947;
    wire _948;
    wire _949;
    wire [15:0] _931;
    wire _933;
    wire [16:0] _924;
    wire [15:0] _562;
    wire [15:0] _557;
    wire [15:0] _556;
    wire _554;
    wire _555;
    wire [15:0] _558;
    wire [15:0] _563;
    wire [16:0] _564;
    wire [16:0] _925;
    reg [16:0] _928;
    wire [16:0] _544;
    wire _929;
    wire _930;
    wire _934;
    wire _950;
    wire [1:0] _530;
    reg [15:0] _540;
    wire _542;
    wire _954;
    wire [7:0] _524;
    wire _526;
    wire _527;
    wire _514;
    wire _528;
    wire [7:0] _507;
    wire [7:0] _505;
    wire [7:0] _506;
    wire [7:0] _508;
    wire _510;
    wire _8447;
    wire [127:0] _8448;
    wire [2:0] _8439;
    wire [2:0] _8441;
    wire [2:0] _8435;
    wire _8430;
    wire [2:0] _8432;
    wire [7:0] _3135;
    wire _3137;
    wire _3138;
    wire _3133;
    wire _3134;
    wire f_unexp_now;
    wire _5078;
    wire _5079;
    wire _5081;
    wire _5082;
    wire _5077;
    wire _5075;
    wire _5083;
    wire _146;
    reg _3130;
    wire _3131;
    wire [15:0] _8424;
    wire _8420;
    wire [14:0] _8419;
    wire [15:0] _8421;
    wire [15:0] _8416;
    wire [15:0] _8417;
    wire _8413;
    wire _8414;
    wire _8415;
    wire [15:0] _8418;
    wire _8410;
    wire _8411;
    wire [15:0] _8422;
    wire _8408;
    wire _616;
    wire _620;
    wire _614;
    wire _621;
    wire _609;
    wire [5:0] _5132;
    wire [5:0] _147;
    reg [5:0] f_pf_loc;
    wire [5:0] _5124;
    wire [5:0] _5123;
    wire [5:0] _5125;
    wire _5121;
    wire _5120;
    wire _5122;
    wire [5:0] _5126;
    wire [5:0] _5117;
    wire [5:0] _5116;
    wire [5:0] _5118;
    wire _5114;
    wire _5113;
    wire _5115;
    wire [5:0] _5119;
    wire _1685;
    wire _1684;
    wire _1686;
    wire _1687;
    wire _1688;
    wire [3:0] _1682;
    reg _1689;
    wire _1690;
    wire _5111;
    wire _5109;
    wire _5107;
    wire _959;
    wire _958;
    wire _960;
    wire _964;
    wire _965;
    wire [3:0] _956;
    reg _1094;
    wire _1095;
    wire _5106;
    wire _5108;
    wire _5110;
    wire _5112;
    wire [5:0] _5127;
    wire _5128;
    wire _5129;
    wire _5105;
    wire _5130;
    wire _5100;
    wire _5101;
    wire _5102;
    wire _5095;
    wire _5096;
    wire _5097;
    wire _5090;
    wire _5091;
    wire _5092;
    wire [5:0] _5099;
    wire [5:0] _5094;
    wire [5:0] _5089;
    wire [7:0] _1514;
    wire _1516;
    wire _1507;
    wire _1503;
    wire _1504;
    wire _1501;
    wire _1505;
    wire _1508;
    wire [3:0] _1498;
    wire _1500;
    wire _1509;
    wire _1496;
    wire _1492;
    wire _1493;
    wire _1490;
    wire _1494;
    wire _1497;
    wire _1488;
    wire [15:0] _1483;
    wire _1484;
    wire _1478;
    wire _1485;
    wire _1476;
    wire _1486;
    wire _1489;
    wire [1:0] _1475;
    reg _1510;
    wire _1474;
    wire _1511;
    wire _1467;
    wire _1466;
    wire _1468;
    wire _1469;
    wire _1470;
    wire [3:0] _1464;
    reg _1471;
    wire _1472;
    wire [15:0] _1459;
    wire _1461;
    wire [15:0] _1449;
    wire [15:0] _1447;
    wire [15:0] _1446;
    wire _1444;
    wire _1445;
    wire [15:0] _1448;
    wire [15:0] _1450;
    wire [16:0] _1451;
    wire [16:0] _1452;
    reg [16:0] _1455;
    wire _1456;
    wire _1457;
    wire [15:0] _1439;
    wire _1441;
    wire [16:0] _1432;
    wire [15:0] _1382;
    wire [15:0] _1377;
    wire [15:0] _1376;
    wire _1374;
    wire _1375;
    wire [15:0] _1378;
    wire [15:0] _1383;
    wire [16:0] _1384;
    wire [16:0] _1433;
    reg [16:0] _1436;
    wire [16:0] _1372;
    wire _1437;
    wire _1438;
    wire _1442;
    wire _1458;
    wire [1:0] _1368;
    reg [15:0] _1369;
    wire _1371;
    wire _1462;
    wire [7:0] _1362;
    wire _1364;
    wire _1365;
    wire _1361;
    wire _1366;
    wire [7:0] _1355;
    wire [7:0] _1353;
    wire [7:0] _1354;
    wire [7:0] _1356;
    wire _1358;
    wire _1359;
    wire _1367;
    wire _1463;
    wire _1473;
    wire _1512;
    wire _1513;
    wire _1517;
    wire f_fire2;
    wire [1:0] _1521;
    wire _1184;
    wire f_valid3;
    wire [7:0] _1174;
    wire f_valid2;
    wire [7:0] _1168;
    wire [7:0] _1162;
    wire [7:0] _1156;
    wire [7:0] _1157;
    wire [7:0] _1163;
    wire [7:0] _1169;
    wire [7:0] f_relevant;
    wire [7:0] _1176;
    wire _1178;
    wire _1179;
    wire f_amb_now;
    wire _1181;
    wire _1185;
    wire [7:0] _1148;
    wire [7:0] _5137;
    wire [7:0] _5138;
    wire _5134;
    wire [7:0] _5136;
    wire _5133;
    wire [7:0] _5139;
    wire [7:0] _5141;
    wire [7:0] _148;
    reg [7:0] _1147;
    wire [7:0] f_multi_eff;
    wire [7:0] _1348;
    wire _1350;
    wire _1341;
    wire _1337;
    wire _1338;
    wire _1335;
    wire _1339;
    wire _1342;
    wire [15:0] _1126;
    wire _5146;
    wire _5145;
    wire _5147;
    wire _5144;
    wire _5148;
    wire _5143;
    wire _5149;
    wire [14:0] _5142;
    wire [15:0] _5150;
    wire [15:0] _149;
    reg [15:0] _1128;
    wire [3:0] _1332;
    wire _1334;
    wire _1343;
    wire _1330;
    wire _1326;
    wire _1327;
    wire _1324;
    wire _1328;
    wire _1331;
    wire _1322;
    wire [15:0] _1317;
    wire _1318;
    wire _1312;
    wire _1319;
    wire _1310;
    wire _1320;
    wire _1323;
    wire [1:0] _1309;
    reg _1344;
    wire [1:0] _5151;
    wire [1:0] _5152;
    wire [1:0] _150;
    reg [1:0] _1099;
    wire _1101;
    wire _1308;
    wire _1345;
    wire [5:0] _5157;
    wire [5:0] _5156;
    wire _5158;
    wire _5154;
    wire _5155;
    wire _5159;
    wire [7:0] _5160;
    wire [7:0] _151;
    reg [7:0] _1088;
    wire [7:0] _1089;
    wire [7:0] _1090;
    wire _1092;
    wire _5164;
    wire _5162;
    wire _5165;
    wire _5167;
    wire _5169;
    wire _152;
    reg _1085;
    wire f_flag15;
    wire [7:0] _5673;
    wire _5674;
    wire [7:0] _5639;
    wire [7:0] _5640;
    wire [15:0] _5641;
    wire [15:0] _5635;
    wire [14:0] _5633;
    wire [15:0] _5634;
    wire [15:0] _5636;
    wire [14:0] _5630;
    wire [15:0] _5631;
    wire [14:0] _5623;
    wire [15:0] _5624;
    wire [15:0] _5626;
    wire [14:0] _5620;
    wire [15:0] _5621;
    wire [14:0] _5613;
    wire [15:0] _5614;
    wire [15:0] _5616;
    wire [14:0] _5610;
    wire [15:0] _5611;
    wire [14:0] _5603;
    wire [15:0] _5604;
    wire [15:0] _5606;
    wire [14:0] _5600;
    wire [15:0] _5601;
    wire [14:0] _5593;
    wire [15:0] _5594;
    wire [15:0] _5596;
    wire [14:0] _5590;
    wire [15:0] _5591;
    wire [14:0] _5583;
    wire [15:0] _5584;
    wire [15:0] _5586;
    wire [14:0] _5580;
    wire [15:0] _5581;
    wire [14:0] _5573;
    wire [15:0] _5574;
    wire [15:0] _5576;
    wire [14:0] _5570;
    wire [15:0] _5571;
    wire [14:0] _5563;
    wire [15:0] _5564;
    wire [15:0] _5566;
    wire [14:0] _5560;
    wire [15:0] _5561;
    wire [15:0] _5556;
    wire [15:0] _5557;
    wire _5558;
    wire [15:0] _5567;
    wire _5568;
    wire [15:0] _5577;
    wire _5578;
    wire [15:0] _5587;
    wire _5588;
    wire [15:0] _5597;
    wire _5598;
    wire [15:0] _5607;
    wire _5608;
    wire [15:0] _5617;
    wire _5618;
    wire [15:0] _5627;
    wire _5628;
    wire [15:0] _5637;
    wire [7:0] _5551;
    wire [6:0] _5548;
    wire [7:0] _5550;
    wire [7:0] _5552;
    wire [6:0] _5545;
    wire [7:0] _5547;
    wire [6:0] _5538;
    wire [7:0] _5540;
    wire [7:0] _5542;
    wire [6:0] _5535;
    wire [7:0] _5537;
    wire [6:0] _5528;
    wire [7:0] _5530;
    wire [7:0] _5532;
    wire [6:0] _5525;
    wire [7:0] _5527;
    wire [6:0] _5518;
    wire [7:0] _5520;
    wire [7:0] _5522;
    wire [6:0] _5515;
    wire [7:0] _5517;
    wire [6:0] _5508;
    wire [7:0] _5510;
    wire [7:0] _5512;
    wire [6:0] _5505;
    wire [7:0] _5507;
    wire [6:0] _5498;
    wire [7:0] _5500;
    wire [7:0] _5502;
    wire [6:0] _5495;
    wire [7:0] _5497;
    wire [6:0] _5488;
    wire [7:0] _5490;
    wire [7:0] _5492;
    wire [6:0] _5485;
    wire [7:0] _5487;
    wire [6:0] _5478;
    wire [7:0] _5480;
    wire [7:0] _5482;
    wire [6:0] _5475;
    wire [7:0] _5477;
    reg [7:0] _5471;
    wire _5191;
    wire [7:0] _5472;
    wire [7:0] _5190;
    wire [7:0] _5473;
    wire _5474;
    wire [7:0] _5483;
    wire _5484;
    wire [7:0] _5493;
    wire _5494;
    wire [7:0] _5503;
    wire _5504;
    wire [7:0] _5513;
    wire _5514;
    wire [7:0] _5523;
    wire _5524;
    wire [7:0] _5533;
    wire _5534;
    wire [7:0] _5543;
    wire _5544;
    wire [7:0] _5553;
    wire [15:0] _5554;
    wire _5184;
    wire [15:0] _5187;
    wire _5645;
    wire [15:0] _5647;
    wire [15:0] _5643;
    wire [15:0] _5648;
    wire [15:0] _153;
    reg [15:0] _4456;
    wire _5664;
    wire _5660;
    wire _5658;
    wire _5659;
    wire _5661;
    wire _5656;
    wire _5662;
    wire _5666;
    wire _5668;
    wire _154;
    reg _5182;
    wire [15:0] _5188;
    reg [15:0] _5642;
    wire _5672;
    wire _5670;
    wire _5675;
    wire _5175;
    reg _5178;
    wire _5174;
    wire _5179;
    wire _5676;
    wire [1:0] _5170;
    wire _5172;
    wire _5173;
    wire _5678;
    wire _155;
    reg _1081;
    wire _5707;
    wire _5708;
    wire _5709;
    wire _5710;
    wire _5712;
    wire _5714;
    wire _156;
    reg _1078;
    wire [2:0] _5718;
    wire [3:0] _5715;
    wire _5717;
    wire [2:0] _5719;
    wire [2:0] _5720;
    wire [2:0] _157;
    reg [2:0] _1071;
    wire [1:0] _1072;
    wire _1074;
    wire _1075;
    wire _1082;
    wire [7:0] _5721;
    wire [7:0] _5723;
    wire [7:0] _158;
    reg [7:0] f_prev_rx;
    wire [7:0] _1063;
    wire [7:0] _1064;
    wire [7:0] _1065;
    wire _1067;
    wire [31:0] _5769;
    wire _5770;
    wire [15:0] _5764;
    wire [15:0] _5765;
    wire [15:0] _5766;
    wire _5768;
    wire _5771;
    wire _5739;
    wire _5740;
    wire _5742;
    wire _5743;
    wire _5744;
    wire _5745;
    wire _5747;
    wire _159;
    reg g_crc_bad;
    wire _5741;
    wire _5758;
    wire [5:0] _5756;
    wire _5757;
    wire _5759;
    wire _5760;
    wire _5761;
    wire _5762;
    wire _5763;
    wire _5751;
    wire _5749;
    wire _5748;
    wire _5750;
    wire _5752;
    wire _160;
    reg g_resid_chk;
    wire _5772;
    wire _5774;
    wire _5776;
    wire _161;
    reg _1059;
    wire f_flag13;
    wire _5780;
    wire _5778;
    wire _5781;
    wire _5783;
    wire _5785;
    wire _162;
    reg _1051;
    wire _5814;
    wire _5815;
    wire _5816;
    wire _5817;
    wire _5819;
    wire _5821;
    wire _163;
    reg _1048;
    wire _5868;
    wire [15:0] _5862;
    wire [15:0] _5863;
    wire [15:0] _5864;
    wire _5866;
    wire _5869;
    wire _5837;
    wire _5838;
    wire _5840;
    wire _5841;
    wire _5842;
    wire _5843;
    wire _5845;
    wire _164;
    reg g_crc_bad_0;
    wire _5839;
    wire _5856;
    wire _5855;
    wire _5857;
    wire _5858;
    wire _5859;
    wire _5860;
    wire _5861;
    wire _5849;
    wire _5847;
    wire _5846;
    wire _5848;
    wire _5850;
    wire _165;
    reg g_resid_chk_0;
    wire _5870;
    wire _5872;
    wire _5874;
    wire _166;
    reg _1045;
    wire [5:0] _5879;
    wire [5:0] _5878;
    wire _5880;
    wire _5876;
    wire _5877;
    wire _5881;
    wire [7:0] _5882;
    wire [7:0] _167;
    reg [7:0] _1033;
    wire [7:0] _1030;
    wire [7:0] _1034;
    wire _5884;
    wire [7:0] _5885;
    wire [7:0] _5886;
    wire [7:0] _168;
    reg [7:0] _1025;
    wire [6:0] _1026;
    wire [7:0] _1027;
    wire _1022;
    wire [7:0] _1028;
    wire [7:0] _1029;
    wire [7:0] _1035;
    wire f_match_a;
    wire _1018;
    wire _1016;
    wire _1014;
    wire _1012;
    wire _1010;
    wire _1008;
    wire _1006;
    wire _5901;
    wire _5899;
    wire _5902;
    wire _5903;
    wire [7:0] _5979;
    wire [7:0] _5981;
    wire [7:0] _169;
    reg [7:0] _1004;
    wire _1005;
    wire _1007;
    wire _1009;
    wire _1011;
    wire _1013;
    wire _1015;
    wire _1017;
    wire _1019;
    wire _5893;
    wire _5892;
    wire _5894;
    wire _5889;
    wire _5888;
    wire _5890;
    wire _5895;
    wire _5896;
    wire _5897;
    wire _5983;
    wire _170;
    reg _1001;
    wire _1020;
    wire _997;
    wire _995;
    wire _993;
    wire _991;
    wire _989;
    wire _987;
    wire _985;
    wire _984;
    wire _986;
    wire _988;
    wire _990;
    wire _992;
    wire _994;
    wire _996;
    wire _998;
    wire _983;
    wire f_flag6;
    wire [5:0] _6022;
    wire [5:0] _6020;
    wire [5:0] _6023;
    wire [5:0] _6016;
    wire [5:0] _6017;
    wire _6012;
    wire _6005;
    wire _6006;
    wire _5994;
    wire _5993;
    wire _5995;
    wire _5988;
    wire _5989;
    wire _5996;
    wire _5985;
    wire _5984;
    wire _5986;
    wire _5987;
    wire _5998;
    wire _171;
    reg _5992;
    wire _6007;
    wire _6004;
    wire _6008;
    wire _6001;
    wire _6002;
    wire _5651;
    wire _5649;
    wire _5650;
    wire _5652;
    reg _5655;
    wire _5999;
    wire _6000;
    wire _6003;
    wire _6009;
    wire _172;
    wire _6013;
    wire _6011;
    wire _6014;
    wire [5:0] _6025;
    reg [5:0] _6028;
    wire [5:0] f_rx_rc;
    wire _3235;
    wire _3236;
    wire _6030;
    wire _5025;
    wire _5026;
    wire _6031;
    wire _6034;
    wire _174;
    reg _3233;
    wire _3237;
    wire _3217;
    wire _3215;
    wire _6041;
    wire _6037;
    wire _6035;
    wire _6036;
    wire _6038;
    wire _6042;
    wire f_rx_push;
    wire _3216;
    wire _3218;
    wire _6018;
    wire [5:0] _6024;
    wire [5:0] _6043;
    reg [5:0] _6046;
    wire [5:0] f_rx_used;
    wire _982;
    wire _978;
    wire [6:0] _6066;
    wire [7:0] _6067;
    wire [3:0] _6062;
    wire [7:0] _6063;
    wire [5:0] _6059;
    wire [7:0] _6060;
    wire [6:0] _6056;
    wire [7:0] _6057;
    wire [1:0] _3594;
    wire _3587;
    wire [1:0] _3595;
    reg [7:0] _6065;
    wire [7:0] _6068;
    wire _6054;
    wire _6053;
    wire _6052;
    wire _6051;
    wire _6050;
    wire _6049;
    wire _6048;
    wire _6047;
    wire [7:0] _6055;
    wire [7:0] _5468;
    reg [7:0] _6069;
    wire [7:0] _6070;
    wire [7:0] _177;
    reg [7:0] f_tx_sr;
    wire _974;
    wire [7:0] _6071;
    wire _6075;
    wire [7:0] _6076;
    wire [7:0] _6077;
    wire [7:0] _178;
    reg [7:0] _6073;
    wire [7:0] _6098;
    wire _6082;
    wire [7:0] _6083;
    wire [7:0] _6084;
    wire [7:0] _179;
    reg [7:0] _6080;
    wire _6096;
    wire [7:0] _6099;
    wire [7:0] _6095;
    wire [1:0] _6091;
    wire [1:0] _6090;
    wire [1:0] _6092;
    wire [1:0] _6088;
    wire [1:0] _6087;
    wire [1:0] _6086;
    wire [1:0] _6085;
    reg [1:0] _6089;
    wire [1:0] _6093;
    reg [7:0] _6100;
    wire [7:0] _6101;
    wire [7:0] _180;
    reg [7:0] _968;
    wire _970;
    wire f_tx_head_mark;
    wire _6108;
    wire _6110;
    wire _6105;
    wire _6103;
    wire _6106;
    wire _6107;
    wire _6111;
    wire _181;
    reg f_tx_last;
    wire _1301;
    wire _1300;
    wire _1302;
    wire _1303;
    wire _1304;
    wire [3:0] _1298;
    reg _1305;
    wire _1306;
    wire [15:0] _1293;
    wire _1295;
    wire [15:0] _1283;
    wire [15:0] _1281;
    wire [15:0] _1280;
    wire _1278;
    wire _1279;
    wire [15:0] _1282;
    wire [15:0] _1284;
    wire [16:0] _1285;
    wire [16:0] _1286;
    reg [16:0] _1289;
    wire _1290;
    wire _1291;
    wire [15:0] _1273;
    wire _1275;
    wire [16:0] _1266;
    wire [15:0] _1216;
    wire [15:0] _1211;
    wire [15:0] _1210;
    wire _1208;
    wire _1209;
    wire [15:0] _1212;
    wire [15:0] _1217;
    wire [16:0] _1218;
    wire [16:0] _1267;
    reg [16:0] _1270;
    wire [16:0] _1206;
    wire _1271;
    wire _1272;
    wire _1276;
    wire _1292;
    wire [15:0] _6143;
    wire _6136;
    wire [15:0] _6137;
    wire [15:0] _6133;
    wire _6129;
    wire _6130;
    wire _6131;
    wire [15:0] _6134;
    wire _6126;
    wire _6127;
    wire [15:0] _6138;
    wire _6121;
    wire _6122;
    wire [15:0] _6144;
    wire [15:0] _6146;
    wire [15:0] _182;
    reg [15:0] _539;
    wire _1567;
    wire [2:0] _1569;
    wire _1564;
    wire [2:0] _1566;
    wire _1570;
    wire [2:0] _1571;
    wire _1559;
    wire [2:0] _1561;
    wire _1556;
    wire [2:0] _1558;
    wire _1562;
    wire [2:0] _1563;
    wire _1572;
    wire [2:0] _1573;
    wire _1549;
    wire [2:0] _1551;
    wire _1546;
    wire [2:0] _1548;
    wire _1552;
    wire [2:0] _1553;
    wire _1541;
    wire [2:0] _1543;
    wire [1:0] _6147;
    wire _6149;
    wire _6150;
    wire [127:0] _6151;
    wire [127:0] _183;
    reg [127:0] f_shadow3;
    wire [127:0] _1535;
    wire [7:0] _1536;
    wire [7:0] _1530;
    wire [7:0] _1529;
    wire _1527;
    wire _1528;
    wire [7:0] _1531;
    wire [7:0] _1537;
    wire _1538;
    wire [2:0] _1540;
    wire _1544;
    wire [2:0] _1545;
    wire _1554;
    wire [2:0] _1555;
    wire _1574;
    wire [2:0] _1575;
    reg [2:0] f_adjage3;
    wire _1423;
    wire [2:0] _1425;
    wire _1420;
    wire [2:0] _1422;
    wire _1426;
    wire [2:0] _1427;
    wire _1415;
    wire [2:0] _1417;
    wire _1412;
    wire [2:0] _1414;
    wire _1418;
    wire [2:0] _1419;
    wire _1428;
    wire [2:0] _1429;
    wire _1405;
    wire [2:0] _1407;
    wire _1402;
    wire [2:0] _1404;
    wire _1408;
    wire [2:0] _1409;
    wire _1397;
    wire [2:0] _1399;
    wire [7:0] _1392;
    wire [7:0] _1390;
    wire [1:0] _6152;
    wire _6154;
    wire _6155;
    wire [127:0] _6156;
    wire [127:0] _184;
    reg [127:0] f_shadow2;
    wire _6159;
    wire [127:0] _6160;
    wire [127:0] _6161;
    wire _6157;
    wire [127:0] _6162;
    wire [127:0] _185;
    reg [127:0] _495;
    wire [7:0] _1389;
    wire _1387;
    wire _1388;
    wire [7:0] _1391;
    wire [7:0] _1393;
    wire _1394;
    wire [2:0] _1396;
    wire _1400;
    wire [2:0] _1401;
    wire _1410;
    wire [2:0] _1411;
    wire _1430;
    wire [2:0] _1431;
    reg [2:0] f_adjage2;
    wire _1257;
    wire [2:0] _1259;
    wire _1254;
    wire [2:0] _1256;
    wire _1260;
    wire [2:0] _1261;
    wire _1249;
    wire [2:0] _1251;
    wire _1246;
    wire [2:0] _1248;
    wire _1252;
    wire [2:0] _1253;
    wire _1262;
    wire [2:0] _1263;
    wire _1239;
    wire [2:0] _1241;
    wire _1236;
    wire [2:0] _1238;
    wire _1242;
    wire [2:0] _1243;
    wire _1231;
    wire [2:0] _1233;
    wire [7:0] _1226;
    wire [7:0] _1224;
    wire [1:0] _6163;
    wire _6165;
    wire _6166;
    wire [127:0] _6167;
    wire [127:0] _186;
    reg [127:0] f_shadow1;
    wire _6170;
    wire [127:0] _6171;
    wire [127:0] _6172;
    wire _6168;
    wire [127:0] _6173;
    wire [127:0] _187;
    reg [127:0] _498;
    wire [7:0] _1223;
    wire _1221;
    wire _1222;
    wire [7:0] _1225;
    wire [7:0] _1227;
    wire _1228;
    wire [2:0] _1230;
    wire _1234;
    wire [2:0] _1235;
    wire _1244;
    wire [2:0] _1245;
    wire _1264;
    wire [2:0] _1265;
    reg [2:0] f_adjage1;
    wire _913;
    wire [2:0] _914;
    wire [2:0] _910;
    wire [2:0] _907;
    wire _6175;
    wire [2:0] _6177;
    wire _6174;
    wire [2:0] _6178;
    wire [2:0] _188;
    reg [2:0] f_tage0;
    wire _902;
    wire _903;
    wire _897;
    wire _904;
    wire _905;
    wire [2:0] _908;
    wire _894;
    wire _895;
    wire _893;
    wire _896;
    wire [2:0] _911;
    wire _890;
    wire _889;
    wire _891;
    wire _892;
    wire [2:0] _915;
    wire _886;
    wire _887;
    wire [2:0] _916;
    wire _884;
    wire [2:0] _917;
    wire _879;
    wire [2:0] _880;
    wire [2:0] _876;
    wire [2:0] _873;
    wire _6180;
    wire [2:0] _6182;
    wire _6179;
    wire [2:0] _6183;
    wire [2:0] _189;
    reg [2:0] f_tage1;
    wire _868;
    wire _869;
    wire _863;
    wire _870;
    wire _871;
    wire [2:0] _874;
    wire _860;
    wire _861;
    wire _859;
    wire _862;
    wire [2:0] _877;
    wire _856;
    wire _855;
    wire _857;
    wire _858;
    wire [2:0] _881;
    wire _852;
    wire _853;
    wire [2:0] _882;
    wire _850;
    wire [2:0] _883;
    wire _918;
    wire [2:0] _919;
    wire _843;
    wire [2:0] _844;
    wire [2:0] _840;
    wire [2:0] _837;
    wire _6185;
    wire [2:0] _6187;
    wire _6184;
    wire [2:0] _6188;
    wire [2:0] _190;
    reg [2:0] f_tage2;
    wire _832;
    wire _833;
    wire _827;
    wire _834;
    wire _835;
    wire [2:0] _838;
    wire _824;
    wire _825;
    wire _823;
    wire _826;
    wire [2:0] _841;
    wire _820;
    wire _819;
    wire _821;
    wire _822;
    wire [2:0] _845;
    wire _816;
    wire _817;
    wire [2:0] _846;
    wire _814;
    wire [2:0] _847;
    wire _809;
    wire [2:0] _810;
    wire [2:0] _806;
    wire [2:0] _803;
    wire _6190;
    wire [2:0] _6192;
    wire _6189;
    wire [2:0] _6193;
    wire [2:0] _191;
    reg [2:0] f_tage3;
    wire _798;
    wire _799;
    wire _793;
    wire _800;
    wire _801;
    wire [2:0] _804;
    wire _790;
    wire _791;
    wire _789;
    wire _792;
    wire [2:0] _807;
    wire _786;
    wire _785;
    wire _787;
    wire _788;
    wire [2:0] _811;
    wire _782;
    wire _783;
    wire [2:0] _812;
    wire _780;
    wire [2:0] _813;
    wire _848;
    wire [2:0] _849;
    wire _920;
    wire [2:0] _921;
    wire _771;
    wire [2:0] _772;
    wire [2:0] _768;
    wire [2:0] _765;
    wire _6195;
    wire [2:0] _6197;
    wire _6194;
    wire [2:0] _6198;
    wire [2:0] _192;
    reg [2:0] f_tage4;
    wire _760;
    wire _761;
    wire _755;
    wire _762;
    wire _763;
    wire [2:0] _766;
    wire _752;
    wire _753;
    wire _751;
    wire _754;
    wire [2:0] _769;
    wire _748;
    wire _747;
    wire _749;
    wire _750;
    wire [2:0] _773;
    wire _744;
    wire _745;
    wire [2:0] _774;
    wire _742;
    wire [2:0] _775;
    wire _737;
    wire [2:0] _738;
    wire [2:0] _734;
    wire [2:0] _731;
    wire _6200;
    wire [2:0] _6202;
    wire _6199;
    wire [2:0] _6203;
    wire [2:0] _193;
    reg [2:0] f_tage5;
    wire _726;
    wire _727;
    wire _721;
    wire _728;
    wire _729;
    wire [2:0] _732;
    wire _718;
    wire _719;
    wire _717;
    wire _720;
    wire [2:0] _735;
    wire _714;
    wire _713;
    wire _715;
    wire _716;
    wire [2:0] _739;
    wire _710;
    wire _711;
    wire [2:0] _740;
    wire _708;
    wire [2:0] _741;
    wire _776;
    wire [2:0] _777;
    wire _701;
    wire [2:0] _702;
    wire [2:0] _698;
    wire [2:0] _695;
    wire _6205;
    wire [2:0] _6207;
    wire _6204;
    wire [2:0] _6208;
    wire [2:0] _194;
    reg [2:0] f_tage6;
    wire _690;
    wire _691;
    wire _685;
    wire _692;
    wire _693;
    wire [2:0] _696;
    wire _682;
    wire _683;
    wire _681;
    wire _684;
    wire [2:0] _699;
    wire _678;
    wire _677;
    wire _679;
    wire _680;
    wire [2:0] _703;
    wire _674;
    wire _675;
    wire [2:0] _704;
    wire _672;
    wire [2:0] _705;
    wire _667;
    wire [2:0] _668;
    wire [2:0] _664;
    wire [2:0] _661;
    wire _6210;
    wire [2:0] _6212;
    wire _6209;
    wire [2:0] _6213;
    wire [2:0] _195;
    reg [2:0] f_tage7;
    wire _644;
    wire _645;
    wire _639;
    wire _646;
    wire _659;
    wire [2:0] _662;
    wire _636;
    wire _637;
    wire _635;
    wire _638;
    wire [2:0] _665;
    wire _632;
    wire _631;
    wire _633;
    wire _634;
    wire [2:0] _669;
    wire _576;
    wire _577;
    wire [2:0] _670;
    wire [7:0] _572;
    wire [7:0] _570;
    wire [63:0] _6220;
    wire [63:0] _6219;
    wire [63:0] _6221;
    wire [63:0] _6218;
    wire [127:0] _6222;
    wire _6216;
    wire [127:0] _6217;
    wire [127:0] _6223;
    wire _6214;
    wire [127:0] _6224;
    wire [127:0] _196;
    reg [127:0] _501;
    wire [7:0] _569;
    wire _567;
    wire _568;
    wire [7:0] _571;
    wire [7:0] _573;
    wire _574;
    wire [2:0] _671;
    wire _706;
    wire [2:0] _707;
    wire _778;
    wire [2:0] _779;
    wire _922;
    wire [2:0] _923;
    reg [2:0] f_adjage0;
    reg [2:0] _6140;
    wire [2:0] _6142;
    wire [15:0] _8361;
    wire _8357;
    wire [15:0] _8358;
    wire [15:0] _8354;
    wire _8350;
    wire _8351;
    wire [8:0] _656;
    wire _657;
    wire [5:0] _653;
    wire _655;
    wire [8:0] _648;
    wire [8:0] _6225;
    wire [8:0] _6226;
    wire [8:0] _6228;
    wire [8:0] _197;
    reg [8:0] _649;
    wire [2:0] _650;
    wire _652;
    reg f_tick;
    wire _8352;
    wire [15:0] _8355;
    wire [2:0] _6230;
    wire [2:0] _6231;
    wire [2:0] _6233;
    wire [2:0] _198;
    reg [2:0] f_ent_rst;
    wire _8347;
    wire [1:0] _625;
    wire _627;
    wire _628;
    wire _623;
    wire _629;
    wire [1:0] _585;
    wire _587;
    wire _588;
    wire _582;
    wire _579;
    wire _580;
    wire _583;
    wire _589;
    wire f_pre_fix;
    wire _8348;
    wire [15:0] _8359;
    wire [2:0] _6239;
    wire [2:0] _6240;
    wire [2:0] _6242;
    wire [2:0] _6243;
    wire [2:0] _199;
    reg [2:0] f_pf_got;
    wire [1:0] _8340;
    wire _8342;
    wire _8329;
    wire _2927;
    wire _2928;
    wire _2922;
    wire _2919;
    wire _2920;
    wire _2916;
    wire _2917;
    wire _8325;
    wire _8323;
    wire _2870;
    wire _2865;
    wire _6253;
    wire _6255;
    wire _200;
    reg _2858;
    wire _2854;
    wire _2860;
    wire _8300;
    wire _8301;
    wire _8302;
    wire [1:0] _8305;
    wire _8293;
    wire _8294;
    wire _8295;
    wire _8296;
    wire [1:0] _8298;
    wire [2:0] _8279;
    wire [2:0] _8276;
    wire _8272;
    wire _8270;
    wire _8271;
    wire _8273;
    wire [2:0] _8277;
    wire _8268;
    wire [2:0] _8280;
    wire _8281;
    wire [2:0] _8262;
    wire _8258;
    wire _8256;
    wire _8257;
    wire _8259;
    wire [2:0] _8263;
    wire _8254;
    wire [2:0] _8265;
    wire _8266;
    wire _8282;
    wire _8283;
    wire _8284;
    wire _8250;
    wire _8248;
    wire _8251;
    wire [15:0] _8243;
    wire _8244;
    wire _8241;
    wire _8245;
    wire _8239;
    wire _8237;
    wire _8238;
    wire _8240;
    wire _8246;
    wire _8252;
    wire _8285;
    wire [1:0] _8287;
    wire [1:0] _8289;
    wire [1:0] _8233;
    wire _8227;
    wire [1:0] _8229;
    wire [1:0] _8231;
    wire [1:0] _8234;
    wire [1:0] _8236;
    wire _2136;
    wire _2133;
    wire [13:0] _2124;
    wire [15:0] _2125;
    wire [14:0] _2121;
    wire [15:0] _2122;
    wire [15:0] _2126;
    wire [14:0] _2118;
    wire [15:0] _2119;
    wire _2116;
    wire [15:0] _2127;
    reg [15:0] _2130;
    wire _2131;
    wire _2115;
    wire _2132;
    wire _2134;
    wire _2137;
    wire _8179;
    wire _8177;
    wire _8175;
    wire _8176;
    wire _8178;
    wire _8180;
    wire _8173;
    wire _8174;
    wire _8181;
    wire _8182;
    wire _4795;
    wire _4796;
    wire [2:0] _2187;
    wire [2:0] _8152;
    wire [2:0] _8153;
    wire [2:0] _8148;
    wire _8144;
    wire _8142;
    wire _8143;
    wire _8145;
    wire [2:0] _8149;
    wire _8140;
    wire [2:0] _8154;
    wire [2:0] _8155;
    wire [2:0] _8134;
    wire [2:0] _8135;
    wire [2:0] _8130;
    wire _8126;
    wire _8124;
    wire _8125;
    wire _8127;
    wire [2:0] _8131;
    wire _8122;
    wire [2:0] _8136;
    wire [2:0] _8137;
    wire _2260;
    wire _8107;
    wire _8100;
    wire _201;
    wire _4664;
    wire [5:0] _7735;
    wire [5:0] _7733;
    wire [5:0] _7736;
    wire _4466;
    wire _5270;
    wire _5267;
    wire _6261;
    wire _202;
    reg _4877;
    wire _5268;
    wire _4461;
    wire _4462;
    wire _2708;
    wire [2:0] _2702;
    wire _2697;
    wire g_tx_bit;
    wire _2698;
    wire _2699;
    wire _2700;
    wire [2:0] _2703;
    wire _2705;
    wire _2706;
    wire _2664;
    wire _2663;
    wire _2665;
    wire _2707;
    wire _2709;
    reg _2712;
    wire _2655;
    wire _2656;
    wire _2650;
    wire [5:0] _2637;
    wire _2642;
    wire _2643;
    wire [9:0] _2633;
    wire _2635;
    wire _2636;
    wire _2644;
    wire _2610;
    wire _7722;
    wire _7723;
    wire _7724;
    wire [1:0] _7727;
    wire _7715;
    wire _7716;
    wire _7717;
    wire _7718;
    wire [1:0] _7720;
    wire [2:0] _7701;
    wire [2:0] _7698;
    wire _7694;
    wire _7692;
    wire _7693;
    wire _7695;
    wire [2:0] _7699;
    wire _7690;
    wire [2:0] _7702;
    wire _7703;
    wire [2:0] _7684;
    wire _7680;
    wire _7678;
    wire _7679;
    wire _7681;
    wire [2:0] _7685;
    wire _7676;
    wire [2:0] _7687;
    wire _7688;
    wire _7704;
    wire _7705;
    wire _7706;
    wire _7672;
    wire _7670;
    wire _7673;
    wire [15:0] _7665;
    wire _7666;
    wire _7663;
    wire _7667;
    wire _7661;
    wire _7659;
    wire _7660;
    wire _7662;
    wire _7668;
    wire _7674;
    wire _7707;
    wire [1:0] _7709;
    wire [1:0] _7711;
    wire [1:0] _7655;
    wire _7649;
    wire [1:0] _7651;
    wire [1:0] _7653;
    wire [1:0] _7656;
    wire _6293;
    wire _6294;
    wire _203;
    reg _6264;
    wire _6306;
    wire _6304;
    wire _6305;
    reg _6307;
    wire _6308;
    wire _6309;
    wire _6301;
    wire _6298;
    wire _6295;
    wire _6296;
    wire _6299;
    wire _6300;
    wire _6302;
    wire _6310;
    wire _6312;
    wire _6314;
    wire _6316;
    wire _6318;
    wire _204;
    reg f_lane0_out;
    wire _3672;
    wire _3673;
    wire _2554;
    wire _2551;
    wire [13:0] _2542;
    wire [15:0] _2543;
    wire [14:0] _2539;
    wire [15:0] _2540;
    wire [15:0] _2544;
    wire [14:0] _2536;
    wire [15:0] _2537;
    wire _2534;
    wire [15:0] _2545;
    reg [15:0] _2548;
    wire _2549;
    wire _2533;
    wire _2550;
    wire _2552;
    wire _2555;
    wire _7605;
    wire _7603;
    wire _7601;
    wire _7602;
    wire _7604;
    wire _7606;
    wire _7599;
    wire _7600;
    wire _7607;
    wire _7608;
    wire _4754;
    wire _4755;
    wire [2:0] _2602;
    wire [2:0] _7578;
    wire [2:0] _7579;
    wire [2:0] _7574;
    wire _7570;
    wire _7568;
    wire _7569;
    wire _7571;
    wire [2:0] _7575;
    wire _7566;
    wire [2:0] _7580;
    wire [2:0] _7581;
    wire [2:0] _7560;
    wire [2:0] _7561;
    wire [2:0] _7556;
    wire _6321;
    wire _6319;
    wire _6320;
    wire _6322;
    wire _6324;
    wire _205;
    reg g_last;
    wire _4752;
    wire _4749;
    wire _4753;
    wire _6289;
    wire _6288;
    wire _6287;
    wire _6286;
    wire _6285;
    wire _6284;
    wire _6283;
    wire _6279;
    wire _6278;
    wire _6277;
    wire _6276;
    wire _6275;
    wire _6274;
    wire _6273;
    wire _6272;
    wire [7:0] _6280;
    wire [7:0] _6281;
    wire _6282;
    reg _6290;
    wire _5835;
    wire _6335;
    wire _6336;
    wire [4:0] _6331;
    wire _6333;
    wire _6328;
    wire _6330;
    wire _6334;
    wire _6337;
    wire [7:0] _6338;
    wire [7:0] _6339;
    wire [7:0] _206;
    reg [7:0] _6327;
    wire _6350;
    wire _6351;
    wire [4:0] _6346;
    wire _6348;
    wire _6343;
    wire _6345;
    wire _6349;
    wire _6352;
    wire [7:0] _6353;
    wire [7:0] _6354;
    wire [7:0] _207;
    reg [7:0] _6342;
    wire _6365;
    wire _6366;
    wire [4:0] _6361;
    wire _6363;
    wire _6358;
    wire _6360;
    wire _6364;
    wire _6367;
    wire [7:0] _6368;
    wire [7:0] _6369;
    wire [7:0] _208;
    reg [7:0] _6357;
    wire _6380;
    wire _6381;
    wire [4:0] _6376;
    wire _6378;
    wire _6373;
    wire _6375;
    wire _6379;
    wire _6382;
    wire [7:0] _6383;
    wire [7:0] _6384;
    wire [7:0] _209;
    reg [7:0] _6372;
    wire [31:0] _6492;
    wire [30:0] _6485;
    wire [31:0] _6487;
    wire _6478;
    wire _6479;
    wire [31:0] _6481;
    wire [30:0] _6475;
    wire [31:0] _6477;
    wire [31:0] _6482;
    wire [5:0] _6467;
    wire _6472;
    wire _6473;
    wire [9:0] _6462;
    wire _6464;
    wire _6465;
    wire _6461;
    wire _6466;
    wire _6474;
    wire [31:0] _6483;
    wire [31:0] _6484;
    wire [31:0] _6488;
    wire [31:0] _6489;
    wire [31:0] _6490;
    wire _6395;
    wire _6396;
    wire [4:0] _6391;
    wire _6393;
    wire _6388;
    wire _6390;
    wire _6394;
    wire _6397;
    wire [7:0] _6398;
    wire [7:0] _6399;
    wire [7:0] _210;
    reg [7:0] _6387;
    wire _6410;
    wire _6411;
    wire [4:0] _6406;
    wire _6408;
    wire _6403;
    wire _6405;
    wire _6409;
    wire _6412;
    wire [7:0] _6413;
    wire [7:0] _6414;
    wire [7:0] _211;
    reg [7:0] _6402;
    wire _6425;
    wire _6426;
    wire [4:0] _6421;
    wire _6423;
    wire _6418;
    wire _6420;
    wire _6424;
    wire _6427;
    wire [7:0] _6428;
    wire [7:0] _6429;
    wire [7:0] _212;
    reg [7:0] _6417;
    wire _6440;
    wire _6441;
    wire [4:0] _6436;
    wire _6438;
    wire _6433;
    wire _6435;
    wire _6439;
    wire _6442;
    wire [7:0] _6443;
    wire [7:0] _6444;
    wire [7:0] _213;
    reg [7:0] _6432;
    wire [31:0] _6454;
    wire _6451;
    wire _6452;
    wire [31:0] _6455;
    wire [30:0] _6448;
    wire [31:0] _6450;
    wire [31:0] _6456;
    wire [30:0] _6445;
    wire [31:0] _6447;
    wire [31:0] _6457;
    wire [31:0] _6458;
    wire [31:0] _6459;
    wire [31:0] _6460;
    wire [31:0] _6491;
    wire [31:0] _6493;
    wire [31:0] _6495;
    wire [31:0] _214;
    reg [31:0] g_crc;
    wire _5834;
    wire _5836;
    wire _6291;
    wire _6292;
    wire _7552;
    wire _7550;
    wire _7551;
    wire _7553;
    wire [2:0] _7557;
    wire _7548;
    wire [2:0] _7562;
    wire [2:0] _7563;
    wire _2587;
    wire _2586;
    wire _2585;
    wire _2584;
    wire _2583;
    wire _2582;
    wire _2581;
    wire _3652;
    wire _3645;
    wire _7026;
    wire _6527;
    wire _6528;
    wire _215;
    reg _6498;
    wire _7013;
    wire _7011;
    wire _7012;
    wire _6531;
    wire _6529;
    wire _6530;
    wire _6532;
    wire _6534;
    wire _216;
    reg g_last_0;
    wire _4793;
    wire _4790;
    wire _4794;
    wire _6523;
    wire _6522;
    wire _6521;
    wire _6520;
    wire _6519;
    wire _6518;
    wire _6517;
    wire _6513;
    wire _6512;
    wire _6511;
    wire _6510;
    wire _6509;
    wire _6508;
    wire _6507;
    wire [7:0] _6538;
    wire [7:0] _217;
    reg [7:0] _6537;
    wire [7:0] _218;
    wire _5462;
    wire _5463;
    reg [8:0] _5464;
    wire _5456;
    wire _5457;
    reg [8:0] _5458;
    wire _5450;
    wire _5451;
    reg [8:0] _5452;
    wire _5444;
    wire _5445;
    reg [8:0] _5446;
    wire _5438;
    wire _5439;
    reg [8:0] _5440;
    wire _5432;
    wire _5433;
    reg [8:0] _5434;
    wire _5426;
    wire _5427;
    reg [8:0] _5428;
    wire _5420;
    wire _5421;
    reg [8:0] _5422;
    wire _5414;
    wire _5415;
    reg [8:0] _5416;
    wire _5408;
    wire _5409;
    reg [8:0] _5410;
    wire _5402;
    wire _5403;
    reg [8:0] _5404;
    wire _5396;
    wire _5397;
    reg [8:0] _5398;
    wire _5390;
    wire _5391;
    reg [8:0] _5392;
    wire _5384;
    wire _5385;
    reg [8:0] _5386;
    wire _5378;
    wire _5379;
    reg [8:0] _5380;
    wire _5372;
    wire _5373;
    reg [8:0] _5374;
    wire _5366;
    wire _5367;
    reg [8:0] _5368;
    wire _5360;
    wire _5361;
    reg [8:0] _5362;
    wire _5354;
    wire _5355;
    reg [8:0] _5356;
    wire _5348;
    wire _5349;
    reg [8:0] _5350;
    wire _5342;
    wire _5343;
    reg [8:0] _5344;
    wire _5336;
    wire _5337;
    reg [8:0] _5338;
    wire _5330;
    wire _5331;
    reg [8:0] _5332;
    wire _5324;
    wire _5325;
    reg [8:0] _5326;
    wire _5318;
    wire _5319;
    reg [8:0] _5320;
    wire _5312;
    wire _5313;
    reg [8:0] _5314;
    wire _5306;
    wire _5307;
    reg [8:0] _5308;
    wire _5300;
    wire _5301;
    reg [8:0] _5302;
    wire _5294;
    wire _5295;
    reg [8:0] _5296;
    wire _5288;
    wire _5289;
    reg [8:0] _5290;
    wire _5282;
    wire _5283;
    reg [8:0] _5284;
    wire [4:0] _6540;
    wire [4:0] _6541;
    wire [4:0] _219;
    reg [4:0] _5274;
    wire _5276;
    wire _5277;
    wire [6:0] _6636;
    wire [7:0] _6637;
    wire [6:0] _6634;
    wire [7:0] _6635;
    wire _6265;
    wire [7:0] _6638;
    wire [7:0] _6639;
    wire [7:0] _6640;
    wire [7:0] _6641;
    wire [7:0] _6642;
    wire [7:0] _3212;
    wire [7:0] _3211;
    wire [7:0] _3210;
    wire [7:0] _3209;
    wire [7:0] _3208;
    wire [7:0] _3207;
    wire [7:0] _3206;
    wire [7:0] _3205;
    wire [7:0] _3204;
    wire [7:0] _3203;
    wire [7:0] _3202;
    wire [7:0] _3201;
    wire [7:0] _3200;
    wire [7:0] _3199;
    wire [7:0] _3198;
    wire [7:0] _3197;
    reg [11:0] _2765;
    wire [11:0] _2943;
    wire [11:0] _6542;
    wire [11:0] _6543;
    wire [11:0] _220;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2944;
    wire [11:0] _2940;
    wire [11:0] _6544;
    wire [11:0] _6545;
    wire [11:0] _221;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2941;
    wire _1939;
    wire [11:0] _6570;
    wire [11:0] _6571;
    wire [11:0] _6572;
    wire [11:0] _6573;
    wire [11:0] _6559;
    wire [11:0] _6560;
    wire [11:0] _6574;
    wire [11:0] _222;
    reg [11:0] _6555;
    wire [11:0] _6578;
    wire [11:0] _6579;
    wire [3:0] _6556;
    wire [11:0] _6557;
    wire [11:0] _6575;
    wire [11:0] _6576;
    wire [11:0] _6577;
    wire [11:0] _6580;
    wire [11:0] _223;
    reg [11:0] _1926;
    wire [12:0] _1927;
    wire _1933;
    wire _1934;
    wire _6584;
    wire _6585;
    wire _224;
    reg _3190;
    wire _6599;
    wire _6600;
    wire _6591;
    wire _6592;
    wire _6587;
    wire _6589;
    wire _6593;
    wire _225;
    reg _1923;
    wire _6594;
    wire _226;
    reg _6583;
    wire _6596;
    wire _2907;
    wire _2908;
    wire _2904;
    wire _2905;
    wire _2906;
    wire _2909;
    wire f_pkt_gh;
    wire _6597;
    wire _6601;
    wire _6603;
    wire _6605;
    wire _6607;
    wire _227;
    reg _2912;
    wire _6608;
    wire _228;
    wire _1935;
    wire _1936;
    wire _1937;
    wire _6612;
    wire _6613;
    wire _6610;
    wire _6614;
    wire _229;
    reg _6567;
    wire _6568;
    wire _6563;
    wire _6561;
    wire _6564;
    wire _6569;
    wire _6621;
    wire _6622;
    wire _1912;
    wire _1913;
    wire _6617;
    wire _6551;
    wire _6547;
    wire _6548;
    wire _6549;
    wire _6552;
    wire _6619;
    wire _6623;
    wire _230;
    reg _1920;
    wire _1938;
    wire _1940;
    wire [11:0] _6624;
    wire [11:0] _231;
    reg [11:0] _2764;
    wire [11:0] _2942;
    wire [11:0] _2945;
    wire [11:0] _2946;
    wire [3:0] _6625;
    wire [3:0] _232;
    reg [3:0] _3196;
    reg [7:0] _3213;
    wire [7:0] _6629;
    wire [7:0] _233;
    reg [7:0] _6628;
    wire [7:0] _234;
    wire _6266;
    wire _6267;
    wire [7:0] _6268;
    wire [7:0] _6270;
    wire [7:0] _6271;
    wire [7:0] _6630;
    wire [7:0] _6631;
    wire [7:0] _6632;
    wire [7:0] _6633;
    wire [7:0] _6643;
    wire [7:0] _235;
    reg [7:0] g_byte;
    wire [7:0] _6651;
    wire [7:0] _6649;
    wire [7:0] _6652;
    wire [7:0] _236;
    reg [7:0] _6648;
    wire [7:0] _6804;
    wire [7:0] _6660;
    wire [7:0] _6658;
    wire [7:0] _6661;
    wire [7:0] _6662;
    wire [7:0] _237;
    reg [7:0] _6657;
    wire _5244;
    wire [7:0] _5246;
    wire _5242;
    wire [7:0] _5243;
    wire [7:0] _5247;
    wire [1:0] _5237;
    wire [7:0] _5239;
    wire [1:0] _5235;
    wire [7:0] _5236;
    wire [7:0] _5240;
    wire [2:0] _5230;
    wire [7:0] _5232;
    wire [2:0] _5228;
    wire [7:0] _5229;
    wire [7:0] _5233;
    wire [3:0] _5223;
    wire [7:0] _5225;
    wire [3:0] _5221;
    wire [7:0] _5222;
    wire [7:0] _5226;
    wire [4:0] _5216;
    wire [7:0] _5218;
    wire [4:0] _5214;
    wire [7:0] _5215;
    wire [7:0] _5219;
    wire [5:0] _5209;
    wire [7:0] _5211;
    wire [5:0] _5207;
    wire [7:0] _5208;
    wire [7:0] _5212;
    wire [6:0] _5202;
    wire [7:0] _5204;
    wire [6:0] _5200;
    wire [7:0] _5201;
    wire [7:0] _5205;
    wire _6666;
    wire _6668;
    wire _6664;
    wire _6670;
    wire _6671;
    wire _238;
    reg f_rx_msb;
    wire [7:0] _5198;
    wire [2:0] _5193;
    wire [2:0] _5194;
    reg [7:0] _5248;
    wire [3:0] _6689;
    wire [3:0] _6688;
    wire [7:0] _6690;
    wire [1:0] _6686;
    wire [5:0] _6685;
    wire [7:0] _6687;
    wire _6683;
    wire [6:0] _6682;
    wire [7:0] _6684;
    reg [7:0] _6691;
    wire [3:0] _6679;
    wire [3:0] _6678;
    wire [7:0] _6680;
    wire [5:0] _6676;
    wire [1:0] _6675;
    wire [7:0] _6677;
    wire [6:0] _6673;
    reg [7:0] _5977;
    wire [3:0] _5957;
    wire [7:0] _5958;
    wire [5:0] _5953;
    wire [7:0] _5954;
    wire [6:0] _5949;
    wire [7:0] _5950;
    wire _5943;
    wire [1:0] _5944;
    wire [3:0] _5945;
    wire [7:0] _5946;
    wire [7:0] _5947;
    wire _5942;
    wire [7:0] _5951;
    wire _5941;
    wire [7:0] _5955;
    wire _5940;
    wire [7:0] _5959;
    wire [7:0] _5978;
    wire _6672;
    wire [7:0] _6674;
    reg [7:0] _6681;
    reg [7:0] _6692;
    wire [7:0] _6693;
    wire [7:0] _239;
    reg [7:0] f_rx_sr;
    wire [7:0] _5249;
    reg [7:0] f_eng_d;
    wire _6659;
    wire _6794;
    wire _6653;
    wire _6654;
    wire _6792;
    wire [3:0] _6781;
    wire [1:0] _5970;
    wire [4:0] _6706;
    wire [3:0] _6702;
    wire _6704;
    wire _6699;
    wire _6700;
    wire _6697;
    wire _6695;
    wire _6696;
    wire _6698;
    wire _6701;
    wire _6705;
    wire [4:0] _6707;
    wire [4:0] _240;
    reg [4:0] _5966;
    wire [2:0] _5967;
    wire [2:0] _5939;
    wire _5968;
    wire [1:0] _5971;
    wire [4:0] _5937;
    wire [4:0] _5936;
    wire [4:0] _5935;
    wire [4:0] _5934;
    wire [4:0] _5933;
    wire [4:0] _5932;
    wire [4:0] _5931;
    wire [4:0] _6721;
    wire [2:0] _6718;
    wire _6720;
    wire [4:0] _6722;
    wire [4:0] _6723;
    wire [4:0] _241;
    reg [4:0] _5928;
    wire [4:0] _6727;
    wire [2:0] _6724;
    wire _6726;
    wire [4:0] _6728;
    wire [4:0] _6729;
    wire [4:0] _242;
    reg [4:0] _5925;
    wire [4:0] _6733;
    wire [2:0] _6730;
    wire _6732;
    wire [4:0] _6734;
    wire [4:0] _6735;
    wire [4:0] _243;
    reg [4:0] _5922;
    wire [4:0] _6739;
    wire [2:0] _6736;
    wire _6738;
    wire [4:0] _6740;
    wire [4:0] _6741;
    wire [4:0] _244;
    reg [4:0] _5919;
    wire [4:0] _6745;
    wire [2:0] _6742;
    wire _6744;
    wire [4:0] _6746;
    wire [4:0] _6747;
    wire [4:0] _245;
    reg [4:0] _5916;
    wire [4:0] _6751;
    wire [2:0] _6748;
    wire _6750;
    wire [4:0] _6752;
    wire [4:0] _6753;
    wire [4:0] _246;
    reg [4:0] _5913;
    wire [4:0] _6757;
    wire [2:0] _6754;
    wire _6756;
    wire [4:0] _6758;
    wire [4:0] _6759;
    wire [4:0] _247;
    reg [4:0] _5910;
    wire [4:0] _6763;
    wire [2:0] _6760;
    wire _6762;
    wire [4:0] _6764;
    wire _6715;
    wire _6716;
    wire _6713;
    wire _6711;
    wire _6709;
    wire _6710;
    wire _6712;
    wire _6714;
    wire _6717;
    wire [4:0] _6765;
    wire [4:0] _248;
    reg [4:0] _5907;
    wire [39:0] _5929;
    wire [4:0] _5930;
    reg [4:0] _5938;
    wire [1:0] _5960;
    wire _5962;
    wire _5963;
    wire [1:0] _5972;
    reg [4:0] _6778;
    wire [4:0] _6773;
    wire [4:0] _6779;
    wire _6780;
    wire [3:0] _6783;
    wire _6769;
    wire [3:0] _6771;
    wire _6767;
    wire [3:0] _6784;
    wire _6766;
    wire [3:0] _6785;
    wire [3:0] _6786;
    wire [3:0] _249;
    reg [3:0] f_rx_n;
    wire _4549;
    wire _4550;
    wire [2:0] _3592;
    wire [2:0] _3591;
    wire [2:0] _3590;
    wire [2:0] _3589;
    reg [2:0] f_w_rx_pin;
    wire _4542;
    wire _4541;
    wire f_partial;
    wire _4544;
    wire _4551;
    wire [1:0] _3584;
    wire [1:0] _3583;
    wire [1:0] _3582;
    wire [1:0] _3581;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _4539;
    wire _4540;
    wire _4552;
    reg f_eng_push;
    wire _4561;
    wire _4558;
    wire _4559;
    wire _4557;
    wire _4560;
    wire _4562;
    wire _6795;
    wire _6010;
    reg _6789;
    wire _250;
    wire _6790;
    wire _251;
    wire _6797;
    wire _252;
    reg f_eng_wait;
    wire [7:0] _6803;
    wire _6650;
    wire _6801;
    wire _4497;
    wire _4498;
    wire _4499;
    wire _6644;
    wire _6645;
    wire _6799;
    wire _6802;
    wire _253;
    reg _4496;
    wire _4502;
    wire _4501;
    wire _4503;
    wire [7:0] _6805;
    wire [7:0] _6806;
    wire [7:0] _254;
    wire [7:0] _255;
    wire [8:0] _5263;
    wire [7:0] _6807;
    wire [7:0] _256;
    reg [7:0] _5261;
    wire _6808;
    wire _6257;
    wire _6258;
    wire _6809;
    wire _257;
    reg _5258;
    wire [8:0] _5262;
    wire [8:0] _5264;
    reg [8:0] _5278;
    wire [4:0] _6815;
    wire _6812;
    wire _4687;
    wire _4688;
    wire _4689;
    wire _4690;
    wire _4680;
    wire _4681;
    wire _4682;
    wire _4683;
    wire _4691;
    wire _4641;
    wire [1:0] _4635;
    wire [1:0] _4634;
    wire [1:0] _4636;
    wire [1:0] _4632;
    wire [1:0] _4631;
    wire [1:0] _4630;
    wire [1:0] _4629;
    reg [1:0] _4633;
    wire [1:0] f_a_tx_op;
    wire _4639;
    wire _4642;
    wire _6810;
    wire _6811;
    wire _258;
    wire _6813;
    wire [4:0] _6816;
    wire [4:0] _259;
    reg [4:0] _5255;
    reg [8:0] _5465;
    wire [7:0] _5466;
    wire _6500;
    wire _6501;
    wire [7:0] _6502;
    wire [7:0] _6504;
    wire [6:0] _6823;
    wire [7:0] _6824;
    wire [6:0] _6821;
    wire [7:0] _6822;
    wire [7:0] _6825;
    wire [7:0] _6826;
    wire [7:0] _6827;
    wire [7:0] _6828;
    wire [7:0] _6829;
    wire [7:0] _6817;
    wire [7:0] _6818;
    wire [7:0] _6819;
    wire [7:0] _6820;
    wire [7:0] _6830;
    wire [7:0] _260;
    reg [7:0] g_byte_0;
    wire [7:0] _6505;
    wire _6506;
    wire [7:0] _6514;
    wire _6499;
    wire [7:0] _6515;
    wire _6516;
    reg _6524;
    wire _5737;
    wire _6841;
    wire _6842;
    wire [4:0] _6837;
    wire _6839;
    wire _6834;
    wire _6836;
    wire _6840;
    wire _6843;
    wire [7:0] _6844;
    wire [7:0] _6845;
    wire [7:0] _261;
    reg [7:0] _6833;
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
    wire [7:0] _262;
    reg [7:0] _6848;
    wire _6871;
    wire _6872;
    wire [4:0] _6867;
    wire _6869;
    wire _6864;
    wire _6866;
    wire _6870;
    wire _6873;
    wire [7:0] _6874;
    wire [7:0] _6875;
    wire [7:0] _263;
    reg [7:0] _6863;
    wire _6886;
    wire _6887;
    wire [4:0] _6882;
    wire _6884;
    wire _6879;
    wire _6881;
    wire _6885;
    wire _6888;
    wire [7:0] _6889;
    wire [7:0] _6890;
    wire [7:0] _264;
    reg [7:0] _6878;
    wire [31:0] _6998;
    wire [30:0] _6991;
    wire [31:0] _6993;
    wire _6984;
    wire _6985;
    wire [31:0] _6987;
    wire [30:0] _6981;
    wire [31:0] _6983;
    wire [31:0] _6988;
    wire [5:0] _6973;
    wire _6978;
    wire _6979;
    wire [9:0] _6968;
    wire _6970;
    wire _6971;
    wire _6967;
    wire _6972;
    wire _6980;
    wire [31:0] _6989;
    wire [31:0] _6990;
    wire [31:0] _6994;
    wire [31:0] _6995;
    wire [31:0] _6996;
    wire _6901;
    wire _6902;
    wire [4:0] _6897;
    wire _6899;
    wire _6894;
    wire _6896;
    wire _6900;
    wire _6903;
    wire [7:0] _6904;
    wire [7:0] _6905;
    wire [7:0] _265;
    reg [7:0] _6893;
    wire _6916;
    wire _6917;
    wire [4:0] _6912;
    wire _6914;
    wire _6909;
    wire _6911;
    wire _6915;
    wire _6918;
    wire [7:0] _6919;
    wire [7:0] _6920;
    wire [7:0] _266;
    reg [7:0] _6908;
    wire _6931;
    wire _6932;
    wire [4:0] _6927;
    wire _6929;
    wire _6924;
    wire _6926;
    wire _6930;
    wire _6933;
    wire [7:0] _6934;
    wire [7:0] _6935;
    wire [7:0] _267;
    reg [7:0] _6923;
    wire _6946;
    wire _6947;
    wire [4:0] _6942;
    wire _6944;
    wire _6939;
    wire _6941;
    wire _6945;
    wire _6948;
    wire [7:0] _6949;
    wire [7:0] _6950;
    wire [7:0] _268;
    reg [7:0] _6938;
    wire [31:0] _6960;
    wire _6957;
    wire _6958;
    wire [31:0] _6961;
    wire [30:0] _6954;
    wire [31:0] _6956;
    wire [31:0] _6962;
    wire [30:0] _6951;
    wire [31:0] _6953;
    wire [31:0] _6963;
    wire [31:0] _6964;
    wire [31:0] _6965;
    wire [31:0] _6966;
    wire [31:0] _6997;
    wire [31:0] _6999;
    wire [31:0] _7001;
    wire [31:0] _269;
    reg [31:0] g_crc_0;
    wire _5736;
    wire _5738;
    wire _6525;
    wire _6526;
    reg _7014;
    wire _7015;
    wire _7016;
    wire _2172;
    wire _2171;
    wire _2170;
    wire _2169;
    wire _2168;
    wire _2167;
    wire _2166;
    wire _2165;
    wire [2:0] _2161;
    reg f_samp1;
    wire _2158;
    wire _2159;
    reg _2155;
    wire _2156;
    wire _2148;
    wire _2147;
    wire _2146;
    wire _2145;
    wire _2144;
    wire _2143;
    wire _2142;
    wire _2141;
    wire [2:0] _2140;
    reg _2149;
    reg _2152;
    wire _2157;
    wire _2139;
    wire _2160;
    wire _2174;
    wire _2267;
    wire _2264;
    wire _2263;
    wire _2265;
    wire _2268;
    wire _2269;
    wire _2262;
    wire _2270;
    wire _2271;
    wire _7008;
    wire _7005;
    wire _7002;
    wire _7003;
    wire _7006;
    wire _7007;
    wire _7009;
    wire _7017;
    wire _7019;
    wire _7021;
    wire _7023;
    wire _7025;
    wire _270;
    reg f_lane1_out;
    wire _3631;
    wire _3632;
    wire _3627;
    wire _3628;
    wire _3624;
    wire _3622;
    wire _3620;
    wire _3621;
    wire _3623;
    wire _3625;
    wire _3629;
    wire _3630;
    wire _3633;
    wire _3634;
    wire _3635;
    wire _3639;
    wire _7028;
    wire _271;
    reg g_ck_slot;
    wire _3643;
    wire _3641;
    wire _3640;
    wire _3642;
    wire _3644;
    wire _3646;
    wire _3650;
    wire _3651;
    wire f_strobe1;
    wire _3693;
    wire _3686;
    wire _7029;
    wire _3675;
    wire _3676;
    wire _3680;
    wire _7031;
    wire _272;
    reg g_ck_slot_0;
    wire _3684;
    wire _3682;
    wire _3681;
    wire _3683;
    wire _3685;
    wire _3687;
    wire _3691;
    wire _3692;
    wire f_strobe0;
    wire _7032;
    wire _273;
    wire [6:0] _7046;
    wire [7:0] _7047;
    wire _7041;
    wire _7042;
    wire _7043;
    wire _7037;
    wire _7038;
    wire _7039;
    wire _7044;
    wire _7034;
    wire _7035;
    wire _7045;
    wire _274;
    wire [7:0] _7049;
    wire [7:0] _275;
    reg [7:0] f_strobes;
    wire _2580;
    wire [2:0] _2579;
    reg f_samp0;
    wire _2576;
    wire _2577;
    reg _2573;
    wire _2574;
    wire _2566;
    wire _2565;
    wire _2564;
    wire _2563;
    wire _2562;
    wire _2561;
    wire _2560;
    wire _2559;
    wire [2:0] _2558;
    reg _2567;
    reg _2570;
    wire _2575;
    wire _2557;
    wire _2578;
    wire _2589;
    wire _2682;
    wire _2679;
    wire _2678;
    wire _2680;
    wire _2683;
    wire _2684;
    wire _2677;
    wire _2685;
    wire _2686;
    wire _2675;
    wire _2748;
    wire _2749;
    wire [12:0] _2743;
    wire _7057;
    wire _7058;
    wire [4:0] _7053;
    wire _7055;
    wire _7050;
    wire _7052;
    wire _7056;
    wire _7059;
    wire [7:0] _7060;
    wire [7:0] _7061;
    wire [7:0] _276;
    reg [7:0] _2740;
    wire _7069;
    wire _7070;
    wire [4:0] _7065;
    wire _7067;
    wire _7062;
    wire _7064;
    wire _7068;
    wire _7071;
    wire [7:0] _7072;
    wire [7:0] _7073;
    wire [7:0] _277;
    reg [7:0] _2736;
    wire [3:0] _2737;
    wire [11:0] _2741;
    wire [12:0] _2742;
    wire [12:0] f_pkt_addr0;
    wire _2745;
    wire _2746;
    wire _7081;
    wire _7082;
    wire [4:0] _7077;
    wire _7079;
    wire _7074;
    wire _7076;
    wire _7080;
    wire _7083;
    wire [7:0] _7084;
    wire [7:0] _7085;
    wire [7:0] _278;
    reg [7:0] _2731;
    wire [3:0] _2728;
    wire [11:0] _2732;
    wire [11:0] _7170;
    wire [11:0] _7167;
    wire _7165;
    wire [11:0] _7168;
    wire _2899;
    wire _2900;
    wire _2358;
    wire _2359;
    wire [12:0] _2353;
    wire _7093;
    wire _7094;
    wire [4:0] _7089;
    wire _7091;
    wire _7086;
    wire _7088;
    wire _7092;
    wire _7095;
    wire [7:0] _7096;
    wire [7:0] _7097;
    wire [7:0] _279;
    reg [7:0] _2350;
    wire _7105;
    wire _7106;
    wire [4:0] _7101;
    wire _7103;
    wire _7098;
    wire _7100;
    wire _7104;
    wire _7107;
    wire [7:0] _7108;
    wire [7:0] _7109;
    wire [7:0] _280;
    reg [7:0] _2346;
    wire [3:0] _2347;
    wire [11:0] _2351;
    wire [12:0] _2352;
    wire [12:0] f_pkt_addr1;
    wire _2355;
    wire _2356;
    wire _7117;
    wire _7118;
    wire [4:0] _7113;
    wire _7115;
    wire _7110;
    wire _7112;
    wire _7116;
    wire _7119;
    wire [7:0] _7120;
    wire [7:0] _7121;
    wire [7:0] _281;
    reg [7:0] _2341;
    wire [3:0] _2338;
    wire [11:0] _2342;
    wire [11:0] _7135;
    wire [11:0] _7132;
    wire _7130;
    wire [11:0] _7133;
    wire _2331;
    wire f_pkt_wr1;
    wire _7123;
    wire _7125;
    wire _7127;
    wire _282;
    reg f_pkt_wv1;
    wire _2304;
    wire _2333;
    wire _2299;
    wire _2293;
    wire [2:0] _2287;
    wire _2282;
    wire g_tx_bit_0;
    wire _2283;
    wire _2284;
    wire _2285;
    wire [2:0] _2288;
    wire _2290;
    wire _2291;
    wire _2249;
    wire _2248;
    wire _2250;
    wire _2292;
    wire _2294;
    reg _2297;
    wire _2240;
    wire _2241;
    wire _2235;
    wire g_rx_push;
    wire _2242;
    reg g_push_r;
    wire _2298;
    wire f_pkt_push1;
    wire _2334;
    wire f_pkt_acc1;
    wire [11:0] _7136;
    wire [11:0] _7138;
    wire [11:0] _283;
    reg [11:0] _2337;
    wire _2343;
    wire _2357;
    wire _2360;
    wire _7145;
    wire _7147;
    wire _7149;
    wire _284;
    reg _2895;
    wire _2896;
    wire _2891;
    wire _7151;
    wire _7153;
    wire _285;
    reg _2884;
    wire _2880;
    wire _2881;
    wire _2885;
    wire _2887;
    wire _2892;
    wire _2897;
    wire f_pkt_tx_req1;
    wire _2901;
    wire _2873;
    wire _2874;
    wire _2877;
    wire _2878;
    wire _2879;
    wire f_pkt_g1;
    wire [1:0] _7156;
    wire [1:0] _7158;
    wire [1:0] _286;
    reg [1:0] _2329;
    wire _2721;
    wire _2325;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _7160;
    wire _7162;
    wire _7164;
    wire _287;
    reg f_pkt_wv0;
    wire _2719;
    wire _2723;
    wire _2714;
    wire f_pkt_push0;
    wire _2724;
    wire f_pkt_acc0;
    wire [11:0] _7171;
    wire [11:0] _7173;
    wire [11:0] _288;
    reg [11:0] _2727;
    wire _2733;
    wire _2747;
    wire _2750;
    wire _7545;
    wire _7174;
    wire _7176;
    wire _7178;
    wire _289;
    reg _2869;
    wire _7538;
    wire _290;
    wire _4653;
    wire _4651;
    wire _4652;
    wire _4654;
    wire _4678;
    wire [2:0] _7186;
    wire [2:0] _7187;
    wire [2:0] _7188;
    wire [2:0] _7189;
    wire [2:0] _7190;
    wire [2:0] _7180;
    wire [2:0] _7181;
    wire [2:0] _7182;
    wire [2:0] _7183;
    wire [2:0] _7184;
    wire [2:0] _7191;
    wire [2:0] _7193;
    wire [2:0] _291;
    reg [2:0] g_bitpos;
    wire _4648;
    wire [7:0] _7213;
    wire [7:0] _7214;
    wire [7:0] _292;
    reg [7:0] g_lim;
    wire [15:0] _2629;
    wire _7222;
    wire _7223;
    wire [4:0] _7218;
    wire _7220;
    wire _7215;
    wire _7217;
    wire _7221;
    wire _7224;
    wire [7:0] _7225;
    wire [7:0] _7226;
    wire [7:0] _293;
    reg [7:0] _2623;
    wire _7234;
    wire _7235;
    wire [4:0] _7230;
    wire _7232;
    wire _7227;
    wire _7229;
    wire _7233;
    wire _7236;
    wire [7:0] _7237;
    wire [7:0] _7238;
    wire [7:0] _294;
    reg [7:0] _2620;
    wire [15:0] _2624;
    wire [3:0] _7205;
    wire _7246;
    wire _7247;
    wire [4:0] _7242;
    wire _7244;
    wire _7239;
    wire _7241;
    wire _7245;
    wire _7248;
    wire [7:0] _7249;
    wire [7:0] _7250;
    wire [7:0] _295;
    reg [7:0] _7203;
    wire [3:0] _7204;
    wire _7206;
    wire [3:0] _7207;
    wire [7:0] _7209;
    wire [5:0] _2641;
    wire [7:0] _7199;
    wire [7:0] _7210;
    wire [15:0] _7211;
    wire _7212;
    wire _7284;
    wire _7258;
    wire _7259;
    wire [4:0] _7254;
    wire _7256;
    wire _7251;
    wire _7253;
    wire _7257;
    wire _7260;
    wire [7:0] _7261;
    wire [7:0] _7262;
    wire [7:0] _296;
    reg [7:0] _6470;
    wire [5:0] _6471;
    wire [5:0] _7270;
    wire _7271;
    wire [9:0] _7266;
    wire _7268;
    wire _7264;
    wire _7263;
    wire _7265;
    wire _7269;
    wire _7272;
    wire _7274;
    wire _7275;
    wire _7276;
    wire _7277;
    wire _7278;
    wire _7280;
    wire _7282;
    wire _297;
    reg g_len_cap;
    wire _7285;
    wire _7287;
    wire _298;
    reg g_len_known;
    wire [15:0] _2630;
    wire [15:0] _7527;
    wire [15:0] _7528;
    wire [15:0] _7529;
    wire [15:0] _7530;
    wire [15:0] _7521;
    wire [15:0] _7522;
    wire [15:0] _7523;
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
    wire [7:0] _299;
    reg [7:0] _7290;
    wire [5:0] _7516;
    wire [5:0] _7511;
    wire _5828;
    wire _2654;
    wire _7500;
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
    wire [7:0] _300;
    reg [7:0] _5807;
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
    wire [7:0] _301;
    reg [7:0] _5804;
    wire [15:0] _5808;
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
    wire [7:0] _302;
    reg [7:0] _5799;
    wire _7346;
    wire _7347;
    wire [4:0] _7342;
    wire _7344;
    wire _7339;
    wire _7341;
    wire _7345;
    wire _7348;
    wire [7:0] _7349;
    wire [7:0] _7350;
    wire [7:0] _303;
    reg [7:0] _5796;
    wire [15:0] _5800;
    wire _7352;
    wire _7353;
    wire _7354;
    wire _7356;
    wire _304;
    reg g_prev;
    wire _4746;
    wire _7358;
    wire _7359;
    wire _305;
    reg _4742;
    wire _4738;
    wire _2505;
    wire [17:0] _2500;
    wire [18:0] _2496;
    wire [18:0] _2494;
    reg [18:0] _2497;
    wire _2498;
    wire _2499;
    wire [18:0] _2501;
    wire [17:0] _2492;
    wire _2490;
    wire _2491;
    wire [18:0] _2493;
    wire _2502;
    wire [17:0] _2487;
    wire _2482;
    wire _2481;
    wire _2483;
    wire [16:0] _2477;
    wire _2470;
    wire [1:0] _2471;
    wire [3:0] _2472;
    wire [7:0] _2473;
    wire [15:0] _2474;
    wire [16:0] _2475;
    wire [16:0] _2468;
    wire [16:0] _2476;
    wire _2461;
    wire _7443;
    wire _7440;
    wire _7441;
    wire _7442;
    wire _2528;
    wire _2529;
    wire [15:0] _2467;
    wire [15:0] _7425;
    wire [15:0] _7426;
    wire [15:0] _7427;
    wire [15:0] _7429;
    wire [15:0] _7430;
    wire [15:0] _7432;
    wire _7408;
    wire [16:0] _7400;
    reg [16:0] _7403;
    wire [16:0] _7395;
    wire [16:0] _7394;
    wire [16:0] _7396;
    reg [16:0] _7399;
    wire _7370;
    wire _7371;
    wire [4:0] _7366;
    wire _7368;
    wire _7363;
    wire _7365;
    wire _7369;
    wire _7372;
    wire [7:0] _7373;
    wire [7:0] _7374;
    wire [7:0] _306;
    reg [7:0] _7362;
    wire [8:0] _7412;
    wire [7:0] _7414;
    wire [7:0] _7415;
    wire [7:0] _7416;
    wire [7:0] _7418;
    wire [7:0] _307;
    reg [7:0] _7383;
    wire [8:0] _7411;
    wire [8:0] _7413;
    wire _7419;
    wire _7420;
    wire _7421;
    wire _7423;
    wire _308;
    reg g_extra;
    wire [16:0] _7404;
    wire [16:0] _7390;
    wire _7405;
    wire _2531;
    wire _2532;
    wire _7388;
    wire _2525;
    wire _2524;
    wire _2526;
    wire _7387;
    wire _7389;
    wire _7406;
    wire _2418;
    wire _2419;
    wire _2420;
    wire _7409;
    wire _7385;
    wire _7384;
    wire _7386;
    wire _7410;
    wire [15:0] _7434;
    wire _7379;
    wire _7376;
    wire _7375;
    wire _7377;
    wire _7378;
    wire _7380;
    wire [15:0] _7435;
    wire [15:0] _7437;
    wire [15:0] _309;
    reg [15:0] g_ph;
    wire _2527;
    wire _2455;
    wire _2454;
    wire _2453;
    wire _2452;
    wire _2451;
    wire _2450;
    wire _2449;
    wire _2448;
    reg _2456;
    reg _2459;
    wire _2460;
    wire _2479;
    wire _2480;
    wire _2530;
    wire [17:0] _2521;
    wire _2519;
    wire _2520;
    wire [18:0] _2522;
    wire [17:0] _2517;
    wire [14:0] _2508;
    wire [15:0] _2509;
    reg [15:0] _2512;
    wire [18:0] _2514;
    wire _2515;
    wire _2516;
    wire [18:0] _2518;
    wire _2523;
    wire _7438;
    wire _7439;
    wire _7444;
    wire _7445;
    wire _7447;
    wire _310;
    reg g_hoff;
    wire _2462;
    wire [16:0] _2478;
    wire [18:0] _2484;
    wire _2485;
    wire _2486;
    wire [18:0] _2488;
    wire [17:0] _2443;
    wire [18:0] _2436;
    wire _7455;
    wire _7456;
    wire [4:0] _7451;
    wire _7453;
    wire _7448;
    wire _7450;
    wire _7454;
    wire _7457;
    wire [7:0] _7458;
    wire [7:0] _7459;
    wire [7:0] _311;
    reg [7:0] _2430;
    wire _7467;
    wire _7468;
    wire [4:0] _7463;
    wire _7465;
    wire _7460;
    wire _7462;
    wire _7466;
    wire _7469;
    wire [7:0] _7470;
    wire [7:0] _7471;
    wire [7:0] _312;
    reg [7:0] _2427;
    wire [15:0] _2431;
    wire [14:0] _2432;
    wire [18:0] _2434;
    wire [18:0] _2437;
    reg [18:0] _2440;
    wire _2441;
    wire _2442;
    wire [18:0] _2444;
    wire _2489;
    wire _2503;
    wire _1042;
    wire _2422;
    wire _2421;
    wire _2423;
    wire _2504;
    wire _2506;
    wire _7357;
    wire _7473;
    wire _7475;
    wire _7477;
    wire _313;
    reg _4736;
    wire _4732;
    wire _4733;
    wire _4737;
    wire _4739;
    wire _4743;
    wire _4731;
    wire _4747;
    wire [15:0] _7478;
    wire [15:0] _7479;
    wire [15:0] _7480;
    wire [15:0] _7482;
    wire [15:0] _314;
    reg [15:0] g_sr;
    wire [14:0] _5792;
    wire [15:0] _5793;
    wire [15:0] _5801;
    wire [15:0] _5809;
    wire _5811;
    wire _7490;
    wire _7491;
    wire [4:0] _7486;
    wire _7488;
    wire _7483;
    wire _7485;
    wire _7489;
    wire _7492;
    wire [7:0] _7493;
    wire [7:0] _7494;
    wire [7:0] _315;
    reg [7:0] _2640;
    wire _5786;
    wire _5787;
    wire _5788;
    wire _5812;
    wire _7496;
    wire _7497;
    wire _7498;
    wire _7499;
    wire _7501;
    wire _316;
    reg g_hunt;
    wire _5826;
    wire _5825;
    wire _5827;
    wire _5829;
    wire _5830;
    wire [5:0] _7512;
    wire _2605;
    wire [5:0] _7513;
    wire [5:0] _7514;
    wire [5:0] _7505;
    wire [5:0] _7506;
    wire [5:0] _7507;
    wire [5:0] _7508;
    wire [5:0] _7509;
    wire [5:0] _7515;
    wire [5:0] _7517;
    wire [5:0] _7519;
    wire [5:0] _317;
    reg [5:0] g_left;
    wire _2693;
    wire _2694;
    wire _2688;
    wire _2695;
    wire [15:0] _7524;
    wire [15:0] _7525;
    wire [15:0] _7531;
    wire [15:0] _7533;
    wire [15:0] _318;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _4645;
    wire _4646;
    wire _4649;
    wire _4677;
    wire _4679;
    wire _7534;
    wire _7535;
    wire _7536;
    wire _7540;
    wire _6251;
    wire _7542;
    wire _6247;
    wire _6245;
    wire _6248;
    wire _6249;
    wire _7544;
    wire _319;
    reg _2864;
    wire _7546;
    wire _320;
    wire _2670;
    wire _2671;
    wire _2417;
    wire _2672;
    wire _2673;
    wire _2674;
    wire _2676;
    wire _2687;
    wire [2:0] _7564;
    wire [2:0] _7582;
    wire [2:0] _7584;
    wire [2:0] _321;
    reg [2:0] g_run;
    wire _2603;
    wire _7592;
    wire _7593;
    wire [4:0] _7588;
    wire _7590;
    wire _7585;
    wire _7587;
    wire _7591;
    wire _7594;
    wire [7:0] _7595;
    wire [7:0] _7596;
    wire [7:0] _322;
    reg [7:0] _2594;
    wire [1:0] _2595;
    wire _2597;
    wire _2598;
    wire _2604;
    wire _4756;
    wire _7609;
    wire _7598;
    wire _7610;
    wire _7612;
    wire _323;
    reg g_slip;
    wire _2408;
    wire _2404;
    reg _2401;
    wire _2394;
    wire _2393;
    wire _2392;
    wire _2391;
    wire _2390;
    wire _2389;
    wire _2388;
    wire _2387;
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
    wire [7:0] _324;
    reg [7:0] _2385;
    wire [2:0] _2386;
    reg _2395;
    reg _2398;
    wire _2402;
    wire _2403;
    wire _2405;
    wire _2409;
    wire _2410;
    wire _2414;
    wire _2415;
    wire _2556;
    wire _7632;
    wire _7633;
    wire [4:0] _7628;
    wire _7630;
    wire _7625;
    wire _7627;
    wire _7631;
    wire _7634;
    wire [7:0] _7635;
    wire [7:0] _7636;
    wire [7:0] _325;
    reg [7:0] _2379;
    wire _2380;
    wire _2381;
    wire _2382;
    wire _2590;
    wire [1:0] _2406;
    wire _3668;
    wire _3669;
    wire _2376;
    wire _3665;
    wire _3663;
    wire _7644;
    wire _7645;
    wire [4:0] _7640;
    wire _7642;
    wire _7637;
    wire _7639;
    wire _7643;
    wire _7646;
    wire [7:0] _7647;
    wire [7:0] _7648;
    wire [7:0] _326;
    reg [7:0] _2373;
    wire _2374;
    wire _3661;
    wire _3662;
    wire _3664;
    wire _3666;
    wire _3670;
    wire _3671;
    wire _3674;
    wire [1:0] _7658;
    wire [1:0] _7712;
    wire _2662;
    wire [1:0] _7714;
    wire _7503;
    wire [1:0] _7721;
    wire _2653;
    wire [1:0] _7728;
    wire _3678;
    wire _3679;
    wire [1:0] _7730;
    wire [1:0] _327;
    reg [1:0] g_mode;
    wire _2370;
    wire _2375;
    wire _2591;
    wire _2606;
    wire _2611;
    wire _2632;
    wire _2645;
    wire g_rx_push_0;
    wire _2657;
    reg g_push_r_0;
    wire _2713;
    wire _4463;
    wire _6039;
    wire _4464;
    wire _6040;
    wire _328;
    wire _5269;
    wire _5271;
    wire _7731;
    wire [5:0] _7737;
    reg [5:0] _7740;
    wire [5:0] _329;
    wire f_tx_empty;
    wire _4662;
    wire _4663;
    wire _4665;
    wire _4685;
    wire [2:0] _7748;
    wire [5:0] _2222;
    wire _2227;
    wire _2228;
    wire [9:0] _2218;
    wire _2220;
    wire _2221;
    wire _2229;
    wire _2230;
    wire [2:0] _7749;
    wire [2:0] _7750;
    wire [2:0] _7751;
    wire [2:0] _7752;
    wire [2:0] _7742;
    wire [2:0] _7743;
    wire [2:0] _7744;
    wire [2:0] _7745;
    wire [2:0] _7746;
    wire [2:0] _7753;
    wire [2:0] _7755;
    wire [2:0] _330;
    reg [2:0] g_bitpos_0;
    wire _4659;
    wire [7:0] _7775;
    wire [7:0] _7776;
    wire [7:0] _331;
    reg [7:0] g_lim_0;
    wire [15:0] _2214;
    wire _7784;
    wire _7785;
    wire [4:0] _7780;
    wire _7782;
    wire _7777;
    wire _7779;
    wire _7783;
    wire _7786;
    wire [7:0] _7787;
    wire [7:0] _7788;
    wire [7:0] _332;
    reg [7:0] _2208;
    wire _7796;
    wire _7797;
    wire [4:0] _7792;
    wire _7794;
    wire _7789;
    wire _7791;
    wire _7795;
    wire _7798;
    wire [7:0] _7799;
    wire [7:0] _7800;
    wire [7:0] _333;
    reg [7:0] _2205;
    wire [15:0] _2209;
    wire [3:0] _7767;
    wire _7808;
    wire _7809;
    wire [4:0] _7804;
    wire _7806;
    wire _7801;
    wire _7803;
    wire _7807;
    wire _7810;
    wire [7:0] _7811;
    wire [7:0] _7812;
    wire [7:0] _334;
    reg [7:0] _7765;
    wire [3:0] _7766;
    wire _7768;
    wire [3:0] _7769;
    wire [7:0] _7771;
    wire [5:0] _2226;
    wire [7:0] _7761;
    wire [7:0] _7772;
    wire [15:0] _7773;
    wire _7774;
    wire _7846;
    wire _7820;
    wire _7821;
    wire [4:0] _7816;
    wire _7818;
    wire _7813;
    wire _7815;
    wire _7819;
    wire _7822;
    wire [7:0] _7823;
    wire [7:0] _7824;
    wire [7:0] _335;
    reg [7:0] _6976;
    wire [5:0] _6977;
    wire [5:0] _7832;
    wire _7833;
    wire [9:0] _7828;
    wire _7830;
    wire _7826;
    wire _7825;
    wire _7827;
    wire _7831;
    wire _7834;
    wire _7836;
    wire _7837;
    wire _7838;
    wire _7839;
    wire _7840;
    wire _7842;
    wire _7844;
    wire _336;
    reg g_len_cap_0;
    wire _7847;
    wire _7849;
    wire _337;
    reg g_len_known_0;
    wire [15:0] _2215;
    wire [15:0] _8089;
    wire _2195;
    wire _2191;
    wire _2196;
    wire _2217;
    wire [15:0] _8090;
    wire [15:0] _8091;
    wire [15:0] _8092;
    wire [15:0] _8083;
    wire [15:0] _8084;
    wire [15:0] _8085;
    wire _7860;
    wire _7861;
    wire [4:0] _7856;
    wire _7858;
    wire _7853;
    wire _7855;
    wire _7859;
    wire _7862;
    wire [7:0] _7863;
    wire [7:0] _7864;
    wire [7:0] _338;
    reg [7:0] _7852;
    wire [5:0] _8078;
    wire [5:0] _8073;
    wire _5730;
    wire _2239;
    wire _8062;
    wire _7872;
    wire _7873;
    wire [4:0] _7868;
    wire _7870;
    wire _7865;
    wire _7867;
    wire _7871;
    wire _7874;
    wire [7:0] _7875;
    wire [7:0] _7876;
    wire [7:0] _339;
    reg [7:0] _5700;
    wire _7884;
    wire _7885;
    wire [4:0] _7880;
    wire _7882;
    wire _7877;
    wire _7879;
    wire _7883;
    wire _7886;
    wire [7:0] _7887;
    wire [7:0] _7888;
    wire [7:0] _340;
    reg [7:0] _5697;
    wire [15:0] _5701;
    wire _7896;
    wire _7897;
    wire [4:0] _7892;
    wire _7894;
    wire _7889;
    wire _7891;
    wire _7895;
    wire _7898;
    wire [7:0] _7899;
    wire [7:0] _7900;
    wire [7:0] _341;
    reg [7:0] _5692;
    wire _7908;
    wire _7909;
    wire [4:0] _7904;
    wire _7906;
    wire _7901;
    wire _7903;
    wire _7907;
    wire _7910;
    wire [7:0] _7911;
    wire [7:0] _7912;
    wire [7:0] _342;
    reg [7:0] _5689;
    wire [15:0] _5693;
    wire _7914;
    wire _7915;
    wire _7916;
    wire _7918;
    wire _343;
    reg g_prev_0;
    wire _4787;
    wire _7920;
    wire _7921;
    wire _344;
    reg _4783;
    wire _4779;
    wire _2087;
    wire [17:0] _2082;
    wire [18:0] _2076;
    reg [18:0] _2079;
    wire _2080;
    wire _2081;
    wire [18:0] _2083;
    wire [17:0] _2074;
    wire _2072;
    wire _2073;
    wire [18:0] _2075;
    wire _2084;
    wire [17:0] _2069;
    wire _2064;
    wire _2063;
    wire _2065;
    wire [16:0] _2059;
    wire _2052;
    wire [1:0] _2053;
    wire [3:0] _2054;
    wire [7:0] _2055;
    wire [15:0] _2056;
    wire [16:0] _2057;
    wire [16:0] _2050;
    wire [16:0] _2058;
    wire _2043;
    wire _8005;
    wire _8002;
    wire _8003;
    wire _8004;
    wire _2110;
    wire _2111;
    wire [15:0] _2049;
    wire [15:0] _7987;
    wire [15:0] _7988;
    wire [15:0] _7989;
    wire [15:0] _7991;
    wire [15:0] _7992;
    wire [15:0] _7994;
    wire _7970;
    wire [16:0] _7962;
    reg [16:0] _7965;
    wire [16:0] _7956;
    wire [16:0] _7958;
    reg [16:0] _7961;
    wire _7932;
    wire _7933;
    wire [4:0] _7928;
    wire _7930;
    wire _7925;
    wire _7927;
    wire _7931;
    wire _7934;
    wire [7:0] _7935;
    wire [7:0] _7936;
    wire [7:0] _345;
    reg [7:0] _7924;
    wire [8:0] _7974;
    wire [7:0] _7976;
    wire [7:0] _7977;
    wire [7:0] _7978;
    wire [7:0] _7980;
    wire [7:0] _346;
    reg [7:0] _7945;
    wire [8:0] _7973;
    wire [8:0] _7975;
    wire _7981;
    wire _7982;
    wire _7983;
    wire _7985;
    wire _347;
    reg g_extra_0;
    wire [16:0] _7966;
    wire [16:0] _7952;
    wire _7967;
    wire _2113;
    wire _2114;
    wire _7950;
    wire _2107;
    wire _2106;
    wire _2108;
    wire _7949;
    wire _7951;
    wire _7968;
    wire _1997;
    wire _1998;
    wire _1999;
    wire _7971;
    wire _7947;
    wire _7946;
    wire _7948;
    wire _7972;
    wire [15:0] _7996;
    wire _7941;
    wire _7938;
    wire _7937;
    wire _7939;
    wire _7940;
    wire _7942;
    wire [15:0] _7997;
    wire [15:0] _7999;
    wire [15:0] _348;
    reg [15:0] g_ph_0;
    wire _2109;
    wire _2037;
    wire _2036;
    wire _2035;
    wire _2034;
    wire _2033;
    wire _2032;
    wire _2031;
    wire [7:0] _350;
    reg [7:0] _2029;
    wire _2030;
    reg _2038;
    reg _2041;
    wire _2042;
    wire _2061;
    wire _2062;
    wire _2112;
    wire [17:0] _2103;
    wire _2101;
    wire _2102;
    wire [18:0] _2104;
    wire [17:0] _2099;
    wire [14:0] _2090;
    wire [15:0] _2091;
    reg [15:0] _2094;
    wire [18:0] _2096;
    wire _2097;
    wire _2098;
    wire [18:0] _2100;
    wire _2105;
    wire _8000;
    wire _8001;
    wire _8006;
    wire _8007;
    wire _8009;
    wire _351;
    reg g_hoff_0;
    wire _2044;
    wire [16:0] _2060;
    wire [18:0] _2066;
    wire _2067;
    wire _2068;
    wire [18:0] _2070;
    wire [17:0] _2022;
    wire [18:0] _2015;
    wire _8017;
    wire _8018;
    wire [4:0] _8013;
    wire _8015;
    wire _8010;
    wire _8012;
    wire _8016;
    wire _8019;
    wire [7:0] _8020;
    wire [7:0] _8021;
    wire [7:0] _352;
    reg [7:0] _2009;
    wire _8029;
    wire _8030;
    wire [4:0] _8025;
    wire _8027;
    wire _8022;
    wire _8024;
    wire _8028;
    wire _8031;
    wire [7:0] _8032;
    wire [7:0] _8033;
    wire [7:0] _353;
    reg [7:0] _2006;
    wire [15:0] _2010;
    wire [14:0] _2011;
    wire [18:0] _2013;
    wire [18:0] _2016;
    reg [18:0] _2019;
    wire _2020;
    wire _2021;
    wire [18:0] _2023;
    wire _2071;
    wire _2085;
    wire _1056;
    wire _2001;
    wire _2000;
    wire _2002;
    wire _2086;
    wire _2088;
    wire _7919;
    wire _8035;
    wire _8037;
    wire _8039;
    wire _354;
    reg _4777;
    wire _4773;
    wire _4774;
    wire _4778;
    wire _4780;
    wire _4784;
    wire _4772;
    wire _4788;
    wire [15:0] _8040;
    wire [15:0] _8041;
    wire [15:0] _8042;
    wire [15:0] _8044;
    wire [15:0] _355;
    reg [15:0] g_sr_0;
    wire [14:0] _5685;
    wire [15:0] _5686;
    wire [15:0] _5694;
    wire [15:0] _5702;
    wire _5704;
    wire _8052;
    wire _8053;
    wire [4:0] _8048;
    wire _8050;
    wire _8045;
    wire _8047;
    wire _8051;
    wire _8054;
    wire [7:0] _8055;
    wire [7:0] _8056;
    wire [7:0] _356;
    reg [7:0] _2225;
    wire _5679;
    wire _5680;
    wire _5681;
    wire _5705;
    wire _8058;
    wire _8059;
    wire _8060;
    wire _8061;
    wire _8063;
    wire _357;
    reg g_hunt_0;
    wire _5728;
    wire _5727;
    wire _5729;
    wire _5731;
    wire _5732;
    wire [5:0] _8074;
    wire _2190;
    wire [5:0] _8075;
    wire [5:0] _8076;
    wire [5:0] _8067;
    wire [5:0] _8068;
    wire [5:0] _8069;
    wire [5:0] _8070;
    wire [5:0] _8071;
    wire [5:0] _8077;
    wire [5:0] _8079;
    wire [5:0] _8081;
    wire [5:0] _358;
    reg [5:0] g_left_0;
    wire _2278;
    wire _2279;
    wire _2273;
    wire _2280;
    wire [15:0] _8086;
    wire [15:0] _8087;
    wire [15:0] _8093;
    wire [15:0] _8095;
    wire [15:0] _359;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _4656;
    wire _4657;
    wire _4660;
    wire _4684;
    wire _4686;
    wire _8096;
    wire _8097;
    wire _8098;
    wire _8102;
    wire _7129;
    wire _8104;
    wire _7142;
    wire _7140;
    wire _7143;
    wire _7144;
    wire _8106;
    wire _360;
    reg _2890;
    wire _8108;
    wire _361;
    wire _2255;
    wire _8116;
    wire _8117;
    wire [4:0] _8112;
    wire _8114;
    wire _8109;
    wire _8111;
    wire _8115;
    wire _8118;
    wire [7:0] _8119;
    wire [7:0] _8120;
    wire [7:0] _362;
    reg [7:0] _2253;
    wire _2254;
    wire _2256;
    wire _2257;
    wire _2258;
    wire _2259;
    wire _2261;
    wire _2272;
    wire [2:0] _8138;
    wire [2:0] _8156;
    wire [2:0] _8158;
    wire [2:0] _363;
    reg [2:0] g_run_0;
    wire _2188;
    wire _8166;
    wire _8167;
    wire [4:0] _8162;
    wire _8164;
    wire _8159;
    wire _8161;
    wire _8165;
    wire _8168;
    wire [7:0] _8169;
    wire [7:0] _8170;
    wire [7:0] _364;
    reg [7:0] _2179;
    wire [1:0] _2180;
    wire _2182;
    wire _2183;
    wire _2189;
    wire _4797;
    wire _8183;
    wire _8172;
    wire _8184;
    wire _8186;
    wire _365;
    reg g_slip_0;
    wire [1:0] _1985;
    wire _1987;
    wire _1983;
    reg _1980;
    wire _1973;
    wire _1972;
    wire _1971;
    wire _1970;
    wire _1969;
    wire _1968;
    wire _1967;
    wire _1966;
    wire _8194;
    wire _8195;
    wire [4:0] _8190;
    wire _8192;
    wire _8187;
    wire _8189;
    wire _8193;
    wire _8196;
    wire [7:0] _8197;
    wire [7:0] _8198;
    wire [7:0] _366;
    reg [7:0] _1964;
    wire [2:0] _1965;
    reg _1974;
    reg _1977;
    wire _1981;
    wire _1982;
    wire _1984;
    wire _1988;
    wire _1989;
    wire _1993;
    wire _1994;
    wire _2138;
    wire _8206;
    wire _8207;
    wire [4:0] _8202;
    wire _8204;
    wire _8199;
    wire _8201;
    wire _8205;
    wire _8208;
    wire [7:0] _8209;
    wire [7:0] _8210;
    wire [7:0] _367;
    reg [7:0] _1958;
    wire _1959;
    wire _1960;
    wire _1955;
    wire _1961;
    wire _2175;
    wire _8218;
    wire _8219;
    wire [4:0] _8214;
    wire _8216;
    wire _8211;
    wire _8213;
    wire _8217;
    wire _8220;
    wire [7:0] _8221;
    wire [7:0] _8222;
    wire [7:0] _368;
    reg [7:0] _1952;
    wire _1953;
    wire _1949;
    wire _1954;
    wire _2176;
    wire [1:0] _8290;
    wire _2247;
    wire [1:0] _8292;
    wire _8065;
    wire [1:0] _8299;
    wire _2238;
    wire [1:0] _8306;
    wire [2:0] _3576;
    wire [2:0] _3575;
    wire [2:0] _3574;
    wire [2:0] _3573;
    reg [2:0] f_w_tx_pin;
    wire _3569;
    wire _3568;
    wire _3567;
    wire _3566;
    reg _3570;
    wire _8223;
    wire _8224;
    wire [2:0] _8226;
    wire [2:0] f_lane_cmd;
    wire _3637;
    wire _3638;
    wire [1:0] _8308;
    wire [1:0] _370;
    reg [1:0] g_mode_0;
    wire _1996;
    wire _2886;
    wire [1:0] _8309;
    wire [1:0] _371;
    wire _8317;
    wire _8318;
    wire [4:0] _8313;
    wire _8315;
    wire _8310;
    wire _8312;
    wire _8316;
    wire _8319;
    wire [7:0] _8320;
    wire _4912;
    wire _4913;
    wire [7:0] _8321;
    wire [7:0] _372;
    reg [7:0] _2668;
    wire _2669;
    wire _2855;
    wire _2859;
    wire _2861;
    wire _2866;
    wire _2871;
    wire f_pkt_tx_req0;
    wire _2875;
    wire f_pkt_g0;
    wire _8322;
    wire _8324;
    wire _8326;
    wire _8328;
    wire _373;
    reg _2307;
    wire _2852;
    wire [2:0] _8332;
    wire [2:0] _8333;
    wire [2:0] _8335;
    wire [2:0] _8336;
    wire [2:0] _374;
    reg [2:0] f_pf_n;
    wire _2313;
    wire _2314;
    wire _2309;
    wire _2315;
    wire f_fetch_rd;
    wire _2317;
    wire _2324;
    wire _2851;
    wire _2853;
    wire _2918;
    wire _2921;
    wire _2923;
    wire _2924;
    wire _2925;
    wire _2926;
    wire _2929;
    wire _8330;
    wire _8338;
    wire _8339;
    wire _375;
    reg f_pf_infl;
    wire _8343;
    wire [127:0] _8344;
    wire [127:0] _376;
    reg [127:0] f_shadow0;
    wire [63:0] _624;
    wire [2:0] _6118;
    wire [2:0] _6117;
    wire [2:0] _6119;
    wire [2:0] _6115;
    wire [2:0] _6114;
    wire [2:0] _6113;
    wire [2:0] _6112;
    reg [2:0] _6116;
    wire [2:0] f_a_rst;
    wire _8345;
    wire _8346;
    wire [15:0] _8362;
    wire [15:0] _8364;
    wire [15:0] _377;
    reg [15:0] _536;
    wire [1:0] _1202;
    reg [15:0] _1203;
    wire _1205;
    wire _1296;
    wire [1:0] _519;
    wire [3:0] _520;
    wire [7:0] _521;
    wire [111:0] _1170;
    wire [7:0] f_chgmask3;
    wire [111:0] _1164;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8371;
    wire [7:0] _8372;
    wire [7:0] _8373;
    wire [7:0] f_watch;
    wire [7:0] _8368;
    wire [7:0] _8369;
    wire [7:0] _8374;
    wire _8365;
    wire _8366;
    wire [7:0] _8375;
    reg [7:0] _8378;
    wire [7:0] f_kept;
    wire [7:0] _522;
    reg [7:0] _454;
    wire [7:0] f_chg_now;
    wire _8380;
    wire [7:0] _8382;
    wire _8379;
    wire [7:0] _8383;
    wire [7:0] _8385;
    wire [7:0] _379;
    reg [7:0] f_changed;
    wire [7:0] _518;
    wire [7:0] f_changed_all;
    wire [7:0] _1196;
    wire _1198;
    wire _1199;
    wire [7:0] f_chgmask1;
    wire _1195;
    wire _1200;
    wire [7:0] _1189;
    wire [7:0] _1187;
    wire [7:0] _381;
    reg [7:0] _448;
    reg [7:0] f_pins_s;
    wire [7:0] _1188;
    wire [7:0] _1190;
    wire _1192;
    wire [111:0] _1158;
    wire f_valid1;
    wire _1193;
    wire _1201;
    wire _1297;
    wire _1307;
    wire _1346;
    wire _1347;
    wire _1351;
    wire f_fire1;
    wire [1:0] _1523;
    wire [1:0] f_winner;
    reg [5:0] _8395;
    wire _8396;
    wire _8397;
    wire [5:0] _8398;
    wire [5:0] _8389;
    wire [5:0] _382;
    reg [5:0] _8388;
    wire [1:0] f_policy;
    wire _8392;
    wire [5:0] _8393;
    wire [5:0] _8394;
    wire [5:0] _8399;
    wire _8390;
    wire [5:0] _8400;
    wire [5:0] _8401;
    wire [5:0] _383;
    reg [5:0] _608;
    wire [5:0] _5085;
    wire _5086;
    wire _5087;
    wire _5088;
    wire _5093;
    wire _5098;
    wire _5103;
    wire _5084;
    wire _5104;
    wire _5131;
    wire _8403;
    wire _6235;
    wire _6236;
    wire _6234;
    wire _6237;
    wire _8405;
    wire _384;
    reg f_pf_on;
    wire _8406;
    wire _8407;
    wire _385;
    reg _596;
    wire _593;
    wire _597;
    wire _591;
    wire _592;
    wire _598;
    wire _602;
    wire _610;
    wire _622;
    wire _3535;
    wire _3536;
    wire f_entry_now;
    wire f_act_en;
    wire _8409;
    wire [15:0] _8425;
    wire [15:0] _8427;
    wire [15:0] _386;
    reg [15:0] f_clk0;
    wire [1:0] _3124;
    reg [15:0] _3125;
    wire [15:0] _3123;
    wire _3126;
    wire [63:0] _584;
    wire _3121;
    wire _3119;
    wire _3120;
    wire _3122;
    wire _3127;
    wire _3132;
    wire _3154;
    wire f_viol_now;
    wire [2:0] _8433;
    wire [2:0] _8436;
    wire _8429;
    wire [2:0] _8437;
    wire _8428;
    wire [2:0] _8442;
    wire [2:0] _8444;
    wire [2:0] _387;
    reg [2:0] f_beat_r;
    wire _551;
    wire f_in_fetch;
    wire _552;
    wire [127:0] _8449;
    wire _8445;
    wire [127:0] _8450;
    wire [127:0] _388;
    reg [127:0] _492;
    wire [511:0] f_rec;
    wire [111:0] _503;
    wire f_valid0;
    wire _511;
    wire _529;
    wire _955;
    wire _1096;
    wire _1143;
    wire f_in_eval;
    wire _1144;
    wire _1153;
    wire f_fire0;
    wire _1619;
    wire _1620;
    wire _1734;
    wire [1:0] _8731;
    wire _8716;
    wire [1:0] _8718;
    wire _8714;
    wire [1:0] _8732;
    wire _8713;
    wire [1:0] _8735;
    wire _8453;
    wire _8452;
    wire _8454;
    wire _8455;
    wire _389;
    reg _3533;
    wire [1:0] _8737;
    wire _8457;
    wire [7:0] _8458;
    wire [7:0] _8459;
    wire [7:0] _390;
    reg [7:0] _1737;
    wire _1738;
    wire [3:0] _8468;
    wire _8470;
    wire _8465;
    wire _8466;
    wire _8463;
    wire _8461;
    wire _8462;
    wire _8464;
    wire _8467;
    wire _8471;
    wire [7:0] _8472;
    wire [7:0] _391;
    reg [7:0] _478;
    wire _3527;
    wire _3528;
    wire _3529;
    wire [5:0] _8475;
    wire _8474;
    wire [5:0] _8476;
    wire [5:0] _8477;
    wire [5:0] _392;
    reg [5:0] _3522;
    wire [6:0] _3523;
    wire _3524;
    wire [5:0] _8480;
    wire _8479;
    wire [5:0] _8481;
    wire [5:0] _8482;
    wire [5:0] _393;
    reg [5:0] _3517;
    wire gnd;
    wire [6:0] _3518;
    wire _3519;
    wire _3525;
    wire [7:0] _8489;
    wire [7:0] _8490;
    wire [7:0] _394;
    reg [7:0] _8485;
    wire [7:0] _8497;
    wire [7:0] _8498;
    wire [7:0] _395;
    reg [7:0] _8493;
    wire [7:0] _8505;
    wire [7:0] _8506;
    wire [7:0] _396;
    reg [7:0] _8501;
    wire [7:0] _8513;
    wire [7:0] _8514;
    wire [7:0] _397;
    reg [7:0] _8509;
    wire [31:0] _8702;
    wire [31:0] _8700;
    wire [31:0] _8629;
    wire [30:0] _8627;
    wire [31:0] _8628;
    wire [31:0] _8630;
    wire [30:0] _8624;
    wire [31:0] _8625;
    wire [30:0] _8617;
    wire [31:0] _8618;
    wire [31:0] _8620;
    wire [30:0] _8614;
    wire [31:0] _8615;
    wire [30:0] _8607;
    wire [31:0] _8608;
    wire [31:0] _8610;
    wire [30:0] _8604;
    wire [31:0] _8605;
    wire [30:0] _8597;
    wire [31:0] _8598;
    wire [31:0] _8600;
    wire [30:0] _8594;
    wire [31:0] _8595;
    wire [30:0] _8587;
    wire [31:0] _8588;
    wire [31:0] _8590;
    wire [30:0] _8584;
    wire [31:0] _8585;
    wire [30:0] _8577;
    wire [31:0] _8578;
    wire [31:0] _8580;
    wire [30:0] _8574;
    wire [31:0] _8575;
    wire [30:0] _8567;
    wire [31:0] _8568;
    wire [31:0] _8570;
    wire [30:0] _8564;
    wire [31:0] _8565;
    wire [30:0] _8557;
    wire [31:0] _8558;
    wire [31:0] _8560;
    wire [30:0] _8554;
    wire [31:0] _8555;
    wire [7:0] _8548;
    wire [7:0] _8547;
    wire [7:0] _8546;
    wire [7:0] _8545;
    wire [7:0] _8544;
    wire [7:0] _8543;
    wire [7:0] _8542;
    wire [7:0] _8541;
    wire [7:0] _8540;
    wire [7:0] _8539;
    wire [7:0] _8538;
    wire [7:0] _8537;
    wire [7:0] _8536;
    wire [7:0] _8535;
    wire [7:0] _8534;
    wire [127:0] _399;
    wire [7:0] _8533;
    wire [3:0] _8530;
    wire [3:0] _8532;
    reg [7:0] _8549;
    wire [31:0] _8550;
    wire _8527;
    wire _8528;
    wire [31:0] _8632;
    wire [31:0] _8525;
    wire [31:0] _8633;
    wire [31:0] _400;
    reg [31:0] _8523;
    wire [31:0] _8551;
    wire _8552;
    wire [31:0] _8561;
    wire _8562;
    wire [31:0] _8571;
    wire _8572;
    wire [31:0] _8581;
    wire _8582;
    wire [31:0] _8591;
    wire _8592;
    wire [31:0] _8601;
    wire _8602;
    wire [31:0] _8611;
    wire _8612;
    wire [31:0] _8621;
    wire _8622;
    wire [31:0] _8631;
    wire [31:0] _8701;
    wire f_sw_match;
    wire _8704;
    wire _8706;
    wire _2322;
    wire _2321;
    wire f_store_we;
    wire _8694;
    wire _8695;
    wire _8697;
    wire _8699;
    wire [6:0] _1928;
    wire _8646;
    wire [6:0] _8640;
    wire [6:0] _8641;
    wire [6:0] _8642;
    wire [6:0] _401;
    reg [6:0] _8636;
    wire _8644;
    wire _8647;
    wire [6:0] _8649;
    wire [6:0] _8650;
    wire [6:0] _402;
    reg [6:0] _1930;
    wire [12:0] _1932;
    wire [12:0] _8653;
    wire [12:0] _8654;
    wire [12:0] _8652;
    wire [12:0] _8655;
    wire [12:0] _403;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8690;
    wire [3:0] _8637;
    wire _8639;
    wire _8658;
    wire _8659;
    wire _404;
    reg _4832;
    wire f_spec_we;
    wire [3:0] _8486;
    wire _8488;
    wire _8662;
    wire [3:0] _8494;
    wire _8496;
    wire _8664;
    wire [3:0] _8502;
    wire _8504;
    wire _8666;
    wire [3:0] _8510;
    wire _8512;
    wire _8668;
    wire _4706;
    wire _4703;
    wire _4704;
    wire _4701;
    wire _4702;
    wire _4705;
    wire _4707;
    wire _8669;
    wire _405;
    reg _8684;
    wire [3:0] _2934;
    wire _2936;
    wire _8672;
    wire _1903;
    wire _1904;
    wire _8673;
    wire _406;
    reg _2320;
    wire _8681;
    wire _8685;
    wire _8686;
    wire _8687;
    wire _8692;
    wire _8519;
    wire _8676;
    wire _8675;
    wire _8677;
    wire _8678;
    wire _407;
    reg _8517;
    wire _8518;
    wire _8520;
    wire _8680;
    wire _8693;
    wire _408;
    reg f_sweeping;
    wire _8707;
    wire _409;
    reg f_image_valid;
    wire _8710;
    wire [3:0] _4602;
    wire _8709;
    wire _8711;
    wire _4598;
    wire _4599;
    wire _4595;
    wire _4596;
    wire _4593;
    wire _1785;
    wire _1780;
    wire _1786;
    wire _4594;
    wire _4597;
    wire _4600;
    wire _8712;
    wire _410;
    reg _3510;
    wire _3514;
    wire _3526;
    wire _3530;
    wire [1:0] _8739;
    wire [1:0] _411;
    reg [1:0] _436;
    wire _438;
    wire _3114;
    wire _412;
    wire [7:0] _8806;
    wire [3:0] _8803;
    reg [7:0] _8820;
    wire _8802;
    wire [7:0] _8838;
    wire _8801;
    wire [7:0] _8858;
    wire _8799;
    wire [12:0] _8758;
    wire [15:0] _8760;
    wire [15:0] _8757;
    wire [2:0] _8752;
    wire _8754;
    wire _8751;
    wire _8755;
    wire [15:0] _8761;
    wire [7:0] _8747;
    wire [15:0] _8748;
    wire [7:0] _8744;
    wire [15:0] _8745;
    wire _8743;
    wire [15:0] _8746;
    wire _8741;
    wire [15:0] _8749;
    wire [15:0] _8762;
    wire [15:0] _8763;
    wire [15:0] _413;
    reg [15:0] _1884;
    wire _8798;
    wire _8800;
    wire [7:0] _8887;
    wire [2:0] _1787;
    reg [7:0] _8911;
    wire _415;
    reg _1799;
    reg _1802;
    wire [6:0] _8764;
    wire [6:0] _8765;
    wire [6:0] _416;
    reg [6:0] _1796;
    wire [7:0] _1803;
    wire _8771;
    wire [7:0] _8772;
    wire [7:0] _8773;
    wire [7:0] _8775;
    wire [7:0] _417;
    reg [7:0] _1783;
    wire _1784;
    wire [1:0] _8780;
    wire _8777;
    wire _8778;
    wire [1:0] _8781;
    wire _1773;
    wire _1774;
    wire [1:0] _8782;
    wire [1:0] _8784;
    wire [1:0] _418;
    reg [1:0] _1777;
    wire _1779;
    wire _8796;
    wire [7:0] _8912;
    wire [6:0] _8793;
    wire [7:0] _8795;
    wire [2:0] _8786;
    wire _1767;
    wire _1763;
    wire _1768;
    wire [2:0] _8787;
    wire [2:0] _8789;
    wire [2:0] _419;
    reg [2:0] _1771;
    wire _4815;
    wire [7:0] _8913;
    reg _1766;
    wire _421;
    reg _1759;
    reg _1762;
    wire _4808;
    wire _4809;
    wire _4810;
    wire [7:0] _8914;
    wire _8768;
    reg _8767;
    wire _8769;
    wire [7:0] _8918;
    wire [7:0] _422;
    reg [7:0] _8792;
    wire _8919;
    wire vdd;
    wire _424;
    wire _426;
    wire _428;
    reg _1753;
    reg _1755;
    wire _1756;
    wire _8920;
    assign _483 = 24'b000000000000000000000000;
    assign _486 = f_tr_first ? _483 : f_tr_gap;
    assign _487 = _481 ? _486 : _484;
    assign _1 = _487;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _484 <= _483;
        else
            _484 <= _1;
    end
    assign _1852 = { _484,
                     _454 };
    assign _1846 = _43[11:0];
    assign _1843 = _1836 < _1833;
    assign _1844 = _1818 & _1843;
    assign _1845 = _1844 ? _1833 : _1836;
    assign _1847 = _1845 < _1846;
    assign _1848 = _1847 ? _1846 : _1845;
    assign _1849 = _1829 ? _1845 : _1848;
    assign _1835 = 12'b000000000000;
    assign _1612 = 12'b111111111111;
    assign _1609 = _1607[11:0];
    assign _1606 = 13'b0000000000000;
    assign _1603 = 10'b0000000000;
    assign _1604 = { _1603,
                     _1600 };
    assign _1605 = _1596 - _1604;
    assign _1599 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1579 = f_adjage0;
        1:
            _1579 = f_adjage1;
        2:
            _1579 = f_adjage2;
        default:
            _1579 = f_adjage3;
        endcase
    end
    assign _2 = _1579;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1600 <= _1599;
        else
            _1600 <= _2;
    end
    assign _1601 = { _1603,
                     _1600 };
    assign _1586 = 13'b1111111111111;
    assign _1585 = _1583[12:0];
    assign _1580 = 16'b0001111111111111;
    assign _1584 = _1580 < _1583;
    assign _1587 = _1584 ? _1586 : _1585;
    assign _3 = _1587;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1596 <= _1606;
        else
            _1596 <= _3;
    end
    assign _1602 = _1596 < _1601;
    assign _1607 = _1602 ? _1606 : _1605;
    assign _1593 = 13'b0111111111111;
    assign _1608 = _1593 < _1607;
    assign _1611 = _1608 ? _1612 : _1609;
    assign _1591 = 1'b0;
    assign _1588 = 16'b1111111111111111;
    assign _1589 = _1583 == _1588;
    assign _4 = _1589;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1592 <= _1591;
        else
            _1592 <= _4;
    end
    assign _1613 = _1592 ? _1612 : _1611;
    assign _5 = _1613;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1836 <= _1835;
        else
            _1836 <= _5;
    end
    assign _1616 = _1583[11:0];
    always @* begin
        case (f_winner)
        0:
            _1582 = _530;
        1:
            _1582 = _1202;
        2:
            _1582 = _1368;
        default:
            _1582 = _1581;
        endcase
    end
    always @* begin
        case (_1582)
        0:
            _1583 = f_clk0;
        1:
            _1583 = _536;
        2:
            _1583 = _539;
        default:
            _1583 = _539;
        endcase
    end
    assign _1614 = 16'b0000111111111111;
    assign _1615 = _1614 < _1583;
    assign _1618 = _1615 ? _1612 : _1616;
    assign _6 = _1618;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1833 <= _1835;
        else
            _1833 <= _6;
    end
    assign _1837 = _1833 < _1836;
    assign _1838 = _1818 & _1837;
    assign _1839 = _1838 ? _1833 : _1836;
    assign _1830 = _43[23:12];
    assign _1840 = _1830 < _1839;
    assign _1841 = _1840 ? _1830 : _1839;
    assign _1828 = 8'b00000000;
    assign _1829 = _1813 == _1828;
    assign _1842 = _1829 ? _1839 : _1841;
    assign _1826 = 8'b11111111;
    assign _1825 = _1823[7:0];
    assign _1820 = 2'b10;
    assign _1819 = 2'b01;
    assign _1750 = _1746 == _1749;
    assign _1745 = _1741 & _1744;
    assign _1751 = _1745 & _1750;
    assign _7 = _1751;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1818 <= _1591;
        else
            _1818 <= _7;
    end
    assign _1821 = _1818 ? _1820 : _1819;
    assign _1815 = 7'b0000000;
    assign _1822 = { _1815,
                     _1821 };
    assign _1813 = _43[31:24];
    assign _1814 = { gnd,
                     _1813 };
    assign _1823 = _1814 + _1822;
    assign _1824 = _1823[8:8];
    assign _1827 = _1824 ? _1826 : _1825;
    assign _1850 = { _1827,
                     _1842,
                     _1849 };
    assign _1792 = 32'b00000000000000000000000000000000;
    assign _1804 = _1793[31:8];
    assign _1805 = { _1803,
                     _1804 };
    assign _1806 = _1790 ? _1805 : _1793;
    assign _8 = _1806;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1793 <= _1792;
        else
            _1793 <= _8;
    end
    assign _1851 = _1812 ? _1850 : _1793;
    assign _1853 = f_tw_v ? _1852 : _1851;
    assign _1869 = _1812 | f_host_cov_we;
    assign _1870 = _1869 | f_tw_v;
    assign _1874 = ~ f_tw_v;
    assign _1867 = ~ f_sweeping;
    assign _1862 = ~ f_tw_v;
    assign _1860 = ~ _1744;
    assign _1858 = ~ _1812;
    assign _1857 = _1856 & _438;
    assign _1859 = _1857 & _1858;
    assign _1861 = _1859 & _1860;
    assign _1863 = _1861 & _1862;
    assign f_host_cov_we = _1863 & _1867;
    assign _1872 = ~ f_host_cov_we;
    assign _1871 = ~ _1812;
    assign _1873 = _1871 & _1872;
    assign _1875 = _1873 & _1874;
    assign _12 = _1878;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1900 <= _1828;
        else
            _1900 <= _12;
    end
    assign _13 = _1749;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1896 <= _1828;
        else
            _1896 <= _13;
    end
    assign _1888 = _1884[9:2];
    assign _1889 = _1887 ? _1888 : _1881;
    assign _1890 = _1790 ? _1889 : _1881;
    assign _14 = _1890;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1881 <= _1828;
        else
            _1881 <= _14;
    end
    assign _1891 = _1884[9:2];
    assign _1892 = _1856 ? _1881 : _1891;
    assign _1893 = _1744 ? _1749 : _1892;
    assign _1897 = _1812 ? _1896 : _1893;
    assign _1901 = f_tw_v ? _1900 : _1897;
    assign _1906 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1908 = _1907[127:8];
    assign _1909 = { _1803,
                     _1908 };
    assign _1910 = _1904 ? _1909 : _1907;
    assign _16 = _1910;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1907 <= _1906;
        else
            _1907 <= _16;
    end
    assign _2845 = _399[7:0];
    assign _2843 = 4'b0000;
    assign _2842 = _2765[3:0];
    assign _2844 = _2842 == _2843;
    assign _2846 = _2844 ? _2770 : _2845;
    assign _2840 = _399[15:8];
    assign _2838 = 4'b0001;
    assign _2837 = _2765[3:0];
    assign _2839 = _2837 == _2838;
    assign _2841 = _2839 ? _2770 : _2840;
    assign _2835 = _399[23:16];
    assign _2833 = 4'b0010;
    assign _2832 = _2765[3:0];
    assign _2834 = _2832 == _2833;
    assign _2836 = _2834 ? _2770 : _2835;
    assign _2830 = _399[31:24];
    assign _2828 = 4'b0011;
    assign _2827 = _2765[3:0];
    assign _2829 = _2827 == _2828;
    assign _2831 = _2829 ? _2770 : _2830;
    assign _2825 = _399[39:32];
    assign _2823 = 4'b0100;
    assign _2822 = _2765[3:0];
    assign _2824 = _2822 == _2823;
    assign _2826 = _2824 ? _2770 : _2825;
    assign _2820 = _399[47:40];
    assign _2818 = 4'b0101;
    assign _2817 = _2765[3:0];
    assign _2819 = _2817 == _2818;
    assign _2821 = _2819 ? _2770 : _2820;
    assign _2815 = _399[55:48];
    assign _2813 = 4'b0110;
    assign _2812 = _2765[3:0];
    assign _2814 = _2812 == _2813;
    assign _2816 = _2814 ? _2770 : _2815;
    assign _2810 = _399[63:56];
    assign _2808 = 4'b0111;
    assign _2807 = _2765[3:0];
    assign _2809 = _2807 == _2808;
    assign _2811 = _2809 ? _2770 : _2810;
    assign _2805 = _399[71:64];
    assign _2803 = 4'b1000;
    assign _2802 = _2765[3:0];
    assign _2804 = _2802 == _2803;
    assign _2806 = _2804 ? _2770 : _2805;
    assign _2800 = _399[79:72];
    assign _2798 = 4'b1001;
    assign _2797 = _2765[3:0];
    assign _2799 = _2797 == _2798;
    assign _2801 = _2799 ? _2770 : _2800;
    assign _2795 = _399[87:80];
    assign _2793 = 4'b1010;
    assign _2792 = _2765[3:0];
    assign _2794 = _2792 == _2793;
    assign _2796 = _2794 ? _2770 : _2795;
    assign _2790 = _399[95:88];
    assign _2788 = 4'b1011;
    assign _2787 = _2765[3:0];
    assign _2789 = _2787 == _2788;
    assign _2791 = _2789 ? _2770 : _2790;
    assign _2785 = _399[103:96];
    assign _2783 = 4'b1100;
    assign _2782 = _2765[3:0];
    assign _2784 = _2782 == _2783;
    assign _2786 = _2784 ? _2770 : _2785;
    assign _2780 = _399[111:104];
    assign _2778 = 4'b1101;
    assign _2777 = _2765[3:0];
    assign _2779 = _2777 == _2778;
    assign _2781 = _2779 ? _2770 : _2780;
    assign _2775 = _399[119:112];
    assign _2773 = 4'b1110;
    assign _2772 = _2765[3:0];
    assign _2774 = _2772 == _2773;
    assign _2776 = _2774 ? _2770 : _2775;
    assign _1917 = _1913 ? _1803 : _1916;
    assign _17 = _1917;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1916 <= _1828;
        else
            _1916 <= _17;
    end
    assign _1944 = _1940 ? _1916 : _1943;
    assign _18 = _1944;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1943 <= _1828;
        else
            _1943 <= _18;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2365 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _20 = _2365;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wd1 <= _1828;
        else
            f_pkt_wd1 <= _20;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2755 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2755;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wd0 <= _1828;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_2329)
        0:
            _2770 = f_pkt_wd0;
        1:
            _2770 = f_pkt_wd1;
        2:
            _2770 = _1943;
        default:
            _2770 = _1943;
        endcase
    end
    assign _2769 = _399[127:120];
    assign _2767 = 4'b1111;
    assign _2766 = _2765[3:0];
    assign _2768 = _2766 == _2767;
    assign _2771 = _2768 ? _2770 : _2769;
    assign _2847 = { _2771,
                     _2776,
                     _2781,
                     _2786,
                     _2791,
                     _2796,
                     _2801,
                     _2806,
                     _2811,
                     _2816,
                     _2821,
                     _2826,
                     _2831,
                     _2836,
                     _2841,
                     _2846 };
    assign _2848 = f_store_we ? _1907 : _2847;
    assign _2849 = f_store_we | f_rmw_go;
    assign _2903 = f_pkt_g0 | f_pkt_g1;
    assign _2914 = _2903 | f_pkt_gh;
    assign _2850 = f_fetch_rd | f_sweeping;
    assign _2915 = _2850 | _2914;
    assign _2930 = _2915 | _2929;
    assign _2958 = f_pf_n[1:0];
    assign _2957 = f_beat_r[1:0];
    assign _2959 = _610 ? _2958 : _2957;
    assign f_beat = { gnd,
                      _2959 };
    assign _2961 = f_beat[1:0];
    assign _2962 = { _608,
                     _2961 };
    assign _2955 = f_sw_cnt[11:4];
    assign _2937 = _1884[11:4];
    assign _2938 = _2936 ? _2937 : _2933;
    assign _2939 = _1904 ? _2938 : _2933;
    assign _26 = _2939;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2933 <= _1828;
        else
            _2933 <= _26;
    end
    assign _2948 = f_pf_n[1:0];
    assign _2949 = { f_pf_loc,
                     _2948 };
    assign _2947 = _2946[11:4];
    assign _2950 = _2929 ? _2949 : _2947;
    assign _2951 = f_store_we ? _2933 : _2950;
    assign _2956 = f_sweeping ? _2955 : _2951;
    assign _2963 = f_fetch_rd ? _2962 : _2956;
    assign _3097 = _2969 & _3096;
    assign _3098 = ~ _3097;
    assign _3099 = f_poe & _3098;
    assign _3100 = ~ _2969;
    assign _3101 = _3096 & _3100;
    assign _3152 = { _3145,
                     _3148,
                     _3151 };
    assign _3118 = { _3111,
                     _3113,
                     _3114,
                     _3117 };
    assign _3104 = _608[5:4];
    assign _3108 = { _3104,
                     _3107 };
    assign _3103 = _608[3:0];
    assign _3102 = _1737[5:4];
    always @* begin
        case (_3102)
        0:
            _3153 = _3103;
        1:
            _3153 = _3108;
        2:
            _3153 = _3118;
        default:
            _3153 = _3152;
        endcase
    end
    assign _8916 = ~ _134;
    assign _8915 = ~ _135;
    assign _8917 = { _412,
                     _145,
                     _143,
                     _136,
                     _8915,
                     _8916,
                     _133,
                     _132 };
    assign _3214 = _3190 ? _3213 : _3193;
    assign _34 = _3214;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3193 <= _1828;
        else
            _3193 <= _34;
    end
    assign _35 = _3193;
    assign _8910 = _6567 ? _1828 : _35;
    assign _3429 = 5'b11111;
    assign _3430 = _36 == _3429;
    assign _3431 = _3218 & _3430;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3432 <= _1828;
        else
            if (_3431)
                _3432 <= _254;
    end
    assign _3423 = 5'b11110;
    assign _3424 = _36 == _3423;
    assign _3425 = _3218 & _3424;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3426 <= _1828;
        else
            if (_3425)
                _3426 <= _254;
    end
    assign _3417 = 5'b11101;
    assign _3418 = _36 == _3417;
    assign _3419 = _3218 & _3418;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3420 <= _1828;
        else
            if (_3419)
                _3420 <= _254;
    end
    assign _3411 = 5'b11100;
    assign _3412 = _36 == _3411;
    assign _3413 = _3218 & _3412;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3414 <= _1828;
        else
            if (_3413)
                _3414 <= _254;
    end
    assign _3405 = 5'b11011;
    assign _3406 = _36 == _3405;
    assign _3407 = _3218 & _3406;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3408 <= _1828;
        else
            if (_3407)
                _3408 <= _254;
    end
    assign _3399 = 5'b11010;
    assign _3400 = _36 == _3399;
    assign _3401 = _3218 & _3400;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3402 <= _1828;
        else
            if (_3401)
                _3402 <= _254;
    end
    assign _3393 = 5'b11001;
    assign _3394 = _36 == _3393;
    assign _3395 = _3218 & _3394;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3396 <= _1828;
        else
            if (_3395)
                _3396 <= _254;
    end
    assign _3387 = 5'b11000;
    assign _3388 = _36 == _3387;
    assign _3389 = _3218 & _3388;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3390 <= _1828;
        else
            if (_3389)
                _3390 <= _254;
    end
    assign _3381 = 5'b10111;
    assign _3382 = _36 == _3381;
    assign _3383 = _3218 & _3382;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3384 <= _1828;
        else
            if (_3383)
                _3384 <= _254;
    end
    assign _3375 = 5'b10110;
    assign _3376 = _36 == _3375;
    assign _3377 = _3218 & _3376;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3378 <= _1828;
        else
            if (_3377)
                _3378 <= _254;
    end
    assign _3369 = 5'b10101;
    assign _3370 = _36 == _3369;
    assign _3371 = _3218 & _3370;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3372 <= _1828;
        else
            if (_3371)
                _3372 <= _254;
    end
    assign _3363 = 5'b10100;
    assign _3364 = _36 == _3363;
    assign _3365 = _3218 & _3364;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3366 <= _1828;
        else
            if (_3365)
                _3366 <= _254;
    end
    assign _3357 = 5'b10011;
    assign _3358 = _36 == _3357;
    assign _3359 = _3218 & _3358;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3360 <= _1828;
        else
            if (_3359)
                _3360 <= _254;
    end
    assign _3351 = 5'b10010;
    assign _3352 = _36 == _3351;
    assign _3353 = _3218 & _3352;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3354 <= _1828;
        else
            if (_3353)
                _3354 <= _254;
    end
    assign _3345 = 5'b10001;
    assign _3346 = _36 == _3345;
    assign _3347 = _3218 & _3346;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3348 <= _1828;
        else
            if (_3347)
                _3348 <= _254;
    end
    assign _3339 = 5'b10000;
    assign _3340 = _36 == _3339;
    assign _3341 = _3218 & _3340;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3342 <= _1828;
        else
            if (_3341)
                _3342 <= _254;
    end
    assign _3333 = 5'b01111;
    assign _3334 = _36 == _3333;
    assign _3335 = _3218 & _3334;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3336 <= _1828;
        else
            if (_3335)
                _3336 <= _254;
    end
    assign _3327 = 5'b01110;
    assign _3328 = _36 == _3327;
    assign _3329 = _3218 & _3328;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3330 <= _1828;
        else
            if (_3329)
                _3330 <= _254;
    end
    assign _3321 = 5'b01101;
    assign _3322 = _36 == _3321;
    assign _3323 = _3218 & _3322;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3324 <= _1828;
        else
            if (_3323)
                _3324 <= _254;
    end
    assign _3315 = 5'b01100;
    assign _3316 = _36 == _3315;
    assign _3317 = _3218 & _3316;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3318 <= _1828;
        else
            if (_3317)
                _3318 <= _254;
    end
    assign _3309 = 5'b01011;
    assign _3310 = _36 == _3309;
    assign _3311 = _3218 & _3310;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3312 <= _1828;
        else
            if (_3311)
                _3312 <= _254;
    end
    assign _3303 = 5'b01010;
    assign _3304 = _36 == _3303;
    assign _3305 = _3218 & _3304;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3306 <= _1828;
        else
            if (_3305)
                _3306 <= _254;
    end
    assign _3297 = 5'b01001;
    assign _3298 = _36 == _3297;
    assign _3299 = _3218 & _3298;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3300 <= _1828;
        else
            if (_3299)
                _3300 <= _254;
    end
    assign _3291 = 5'b01000;
    assign _3292 = _36 == _3291;
    assign _3293 = _3218 & _3292;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3294 <= _1828;
        else
            if (_3293)
                _3294 <= _254;
    end
    assign _3285 = 5'b00111;
    assign _3286 = _36 == _3285;
    assign _3287 = _3218 & _3286;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3288 <= _1828;
        else
            if (_3287)
                _3288 <= _254;
    end
    assign _3279 = 5'b00110;
    assign _3280 = _36 == _3279;
    assign _3281 = _3218 & _3280;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3282 <= _1828;
        else
            if (_3281)
                _3282 <= _254;
    end
    assign _3273 = 5'b00101;
    assign _3274 = _36 == _3273;
    assign _3275 = _3218 & _3274;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3276 <= _1828;
        else
            if (_3275)
                _3276 <= _254;
    end
    assign _3267 = 5'b00100;
    assign _3268 = _36 == _3267;
    assign _3269 = _3218 & _3268;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3270 <= _1828;
        else
            if (_3269)
                _3270 <= _254;
    end
    assign _3261 = 5'b00011;
    assign _3262 = _36 == _3261;
    assign _3263 = _3218 & _3262;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3264 <= _1828;
        else
            if (_3263)
                _3264 <= _254;
    end
    assign _3255 = 5'b00010;
    assign _3256 = _36 == _3255;
    assign _3257 = _3218 & _3256;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3258 <= _1828;
        else
            if (_3257)
                _3258 <= _254;
    end
    assign _3249 = 5'b00001;
    assign _3250 = _36 == _3249;
    assign _3251 = _3218 & _3250;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3252 <= _1828;
        else
            if (_3251)
                _3252 <= _254;
    end
    assign _3243 = 5'b00000;
    assign _3225 = f_rx_rc[4:0];
    assign _3226 = _3224 + _3225;
    assign _3220 = _36 + _3249;
    assign _3221 = _3218 ? _3220 : _36;
    assign _3227 = _251 ? _3226 : _3221;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3230 <= _3243;
        else
            _3230 <= _3227;
    end
    assign _36 = _3230;
    assign _3244 = _36 == _3243;
    assign _3245 = _3218 & _3244;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3246 <= _1828;
        else
            if (_3245)
                _3246 <= _254;
    end
    assign _3239 = _3224 + _3249;
    assign _3240 = _3237 ? _3239 : _3224;
    assign _37 = _3240;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3224 <= _3243;
        else
            _3224 <= _37;
    end
    always @* begin
        case (_3224)
        0:
            _3433 = _3246;
        1:
            _3433 = _3252;
        2:
            _3433 = _3258;
        3:
            _3433 = _3264;
        4:
            _3433 = _3270;
        5:
            _3433 = _3276;
        6:
            _3433 = _3282;
        7:
            _3433 = _3288;
        8:
            _3433 = _3294;
        9:
            _3433 = _3300;
        10:
            _3433 = _3306;
        11:
            _3433 = _3312;
        12:
            _3433 = _3318;
        13:
            _3433 = _3324;
        14:
            _3433 = _3330;
        15:
            _3433 = _3336;
        16:
            _3433 = _3342;
        17:
            _3433 = _3348;
        18:
            _3433 = _3354;
        19:
            _3433 = _3360;
        20:
            _3433 = _3366;
        21:
            _3433 = _3372;
        22:
            _3433 = _3378;
        23:
            _3433 = _3384;
        24:
            _3433 = _3390;
        25:
            _3433 = _3396;
        26:
            _3433 = _3402;
        27:
            _3433 = _3408;
        28:
            _3433 = _3414;
        29:
            _3433 = _3420;
        30:
            _3433 = _3426;
        default:
            _3433 = _3432;
        endcase
    end
    assign _38 = _3433;
    assign _8907 = _135 ? _1828 : _38;
    assign _8901 = _41[47:40];
    assign _8900 = _41[39:32];
    assign _8899 = _41[31:24];
    assign _8898 = _41[23:16];
    assign _8897 = _41[15:8];
    assign _3499 = 3'b111;
    assign _3500 = _3440 == _3499;
    assign _3501 = _3437 & _3500;
    assign _3498 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3502 <= _3498;
        else
            if (_3501)
                _3502 <= _73;
    end
    assign _3493 = 3'b110;
    assign _3494 = _3440 == _3493;
    assign _3495 = _3437 & _3494;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3496 <= _3498;
        else
            if (_3495)
                _3496 <= _73;
    end
    assign _3487 = 3'b101;
    assign _3488 = _3440 == _3487;
    assign _3489 = _3437 & _3488;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3490 <= _3498;
        else
            if (_3489)
                _3490 <= _73;
    end
    assign _3481 = 3'b100;
    assign _3482 = _3440 == _3481;
    assign _3483 = _3437 & _3482;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3484 <= _3498;
        else
            if (_3483)
                _3484 <= _73;
    end
    assign _3475 = 3'b011;
    assign _3476 = _3440 == _3475;
    assign _3477 = _3437 & _3476;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3478 <= _3498;
        else
            if (_3477)
                _3478 <= _73;
    end
    assign _3469 = 3'b010;
    assign _3470 = _3440 == _3469;
    assign _3471 = _3437 & _3470;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3472 <= _3498;
        else
            if (_3471)
                _3472 <= _73;
    end
    assign _3463 = 3'b001;
    assign _3464 = _3440 == _3463;
    assign _3465 = _3437 & _3464;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3466 <= _3498;
        else
            if (_3465)
                _3466 <= _73;
    end
    assign _3442 = _3440 + _3463;
    assign _3443 = _3437 ? _3442 : _3440;
    assign _39 = _3443;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3440 <= _1599;
        else
            _3440 <= _39;
    end
    assign _3458 = _3440 == _1599;
    assign _3459 = _3437 & _3458;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3460 <= _3498;
        else
            if (_3459)
                _3460 <= _73;
    end
    assign _3453 = _3451 + _3463;
    assign _3454 = _3448 ? _3453 : _3451;
    assign _40 = _3454;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3451 <= _1599;
        else
            _3451 <= _40;
    end
    always @* begin
        case (_3451)
        0:
            _3503 = _3460;
        1:
            _3503 = _3466;
        2:
            _3503 = _3472;
        3:
            _3503 = _3478;
        4:
            _3503 = _3484;
        5:
            _3503 = _3490;
        6:
            _3503 = _3496;
        default:
            _3503 = _3502;
        endcase
    end
    assign _41 = _3503;
    assign _8896 = _41[7:0];
    assign _8895 = _1884[2:0];
    always @* begin
        case (_8895)
        0:
            _8902 = _8896;
        1:
            _8902 = _8897;
        2:
            _8902 = _8898;
        3:
            _8902 = _8899;
        4:
            _8902 = _8900;
        default:
            _8902 = _8901;
        endcase
    end
    assign _8904 = _134 ? _1828 : _8902;
    assign _8893 = _44[31:24];
    assign _8892 = _44[23:16];
    assign _8891 = _44[15:8];
    assign _43 = ram_cov_rdata;
    assign _3504 = ~ f_sweeping;
    assign _3505 = _438 & _3504;
    assign _3507 = _3505 ? _43 : _1792;
    assign _44 = _3507;
    assign _8890 = _44[7:0];
    assign _8889 = _1884[1:0];
    always @* begin
        case (_8889)
        0:
            _8894 = _8890;
        1:
            _8894 = _8891;
        2:
            _8894 = _8892;
        default:
            _8894 = _8893;
        endcase
    end
    assign _3786 = f_poe == _1828;
    assign _3787 = ~ _3786;
    assign _3784 = _1099 == _1819;
    assign _3788 = _3784 & _3787;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3778 <= _1828;
        else
            _3778 <= _2969;
    end
    assign _3769 = _2969 & _50;
    assign _3770 = ~ _3769;
    assign _3560 = _624[23:16];
    assign _3559 = _584[23:16];
    assign _3561 = _610 ? _3560 : _3559;
    assign _3557 = _1170[86:79];
    assign _3556 = _1164[86:79];
    assign _3555 = _1158[86:79];
    assign _3554 = _503[86:79];
    always @* begin
        case (f_winner)
        0:
            _3558 = _3554;
        1:
            _3558 = _3555;
        2:
            _3558 = _3556;
        default:
            _3558 = _3557;
        endcase
    end
    assign _3562 = f_entry_now ? _3561 : _3558;
    assign _3563 = _3562 & f_a_mask;
    assign _3552 = ~ f_a_mask;
    assign _3553 = f_poe & _3552;
    assign _3564 = _3553 | _3563;
    assign _3614 = _3564 | _3613;
    assign _3615 = _3542 ? _3614 : f_poe;
    assign _3617 = _3533 ? _1828 : _3615;
    assign _3619 = _3530 ? _1828 : _3617;
    assign _45 = _3619;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_poe <= _1828;
        else
            f_poe <= _45;
    end
    assign _3771 = f_poe & _3770;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3774 <= _1828;
        else
            _3774 <= _3771;
    end
    assign _3764 = ~ _2969;
    always @* begin
        case (_3085)
        0:
            _3094 = f_lane0_ck;
        1:
            _3094 = f_lane1_ck;
        default:
            _3094 = _3086;
        endcase
    end
    assign _3092 = f_lane1_out & _3086;
    assign _3091 = ~ f_lane1_out;
    assign _3089 = ~ f_lane0_out;
    assign _3090 = _3089 & _3086;
    assign _3088 = f_lane0_out & _3086;
    assign _3087 = ~ f_lane0_out;
    assign _3086 = f_pout[0:0];
    assign _3085 = _2983[2:0];
    always @* begin
        case (_3085)
        0:
            _3093 = _3086;
        1:
            _3093 = f_lane0_out;
        2:
            _3093 = _3087;
        3:
            _3093 = _3088;
        4:
            _3093 = _3090;
        5:
            _3093 = f_lane1_out;
        6:
            _3093 = _3091;
        default:
            _3093 = _3092;
        endcase
    end
    assign _3084 = _2972[0:0];
    assign _3095 = _3084 ? _3094 : _3093;
    always @* begin
        case (_3073)
        0:
            _3082 = f_lane0_ck;
        1:
            _3082 = f_lane1_ck;
        default:
            _3082 = _3074;
        endcase
    end
    assign _3080 = f_lane1_out & _3074;
    assign _3079 = ~ f_lane1_out;
    assign _3077 = ~ f_lane0_out;
    assign _3078 = _3077 & _3074;
    assign _3076 = f_lane0_out & _3074;
    assign _3075 = ~ f_lane0_out;
    assign _3074 = f_pout[1:1];
    assign _3073 = _2983[5:3];
    always @* begin
        case (_3073)
        0:
            _3081 = _3074;
        1:
            _3081 = f_lane0_out;
        2:
            _3081 = _3075;
        3:
            _3081 = _3076;
        4:
            _3081 = _3078;
        5:
            _3081 = f_lane1_out;
        6:
            _3081 = _3079;
        default:
            _3081 = _3080;
        endcase
    end
    assign _3072 = _2972[1:1];
    assign _3083 = _3072 ? _3082 : _3081;
    always @* begin
        case (_3061)
        0:
            _3070 = f_lane0_ck;
        1:
            _3070 = f_lane1_ck;
        default:
            _3070 = _3062;
        endcase
    end
    assign _3068 = f_lane1_out & _3062;
    assign _3067 = ~ f_lane1_out;
    assign _3065 = ~ f_lane0_out;
    assign _3066 = _3065 & _3062;
    assign _3064 = f_lane0_out & _3062;
    assign _3063 = ~ f_lane0_out;
    assign _3062 = f_pout[2:2];
    assign _3061 = _2983[8:6];
    always @* begin
        case (_3061)
        0:
            _3069 = _3062;
        1:
            _3069 = f_lane0_out;
        2:
            _3069 = _3063;
        3:
            _3069 = _3064;
        4:
            _3069 = _3066;
        5:
            _3069 = f_lane1_out;
        6:
            _3069 = _3067;
        default:
            _3069 = _3068;
        endcase
    end
    assign _3060 = _2972[2:2];
    assign _3071 = _3060 ? _3070 : _3069;
    always @* begin
        case (_3049)
        0:
            _3058 = f_lane0_ck;
        1:
            _3058 = f_lane1_ck;
        default:
            _3058 = _3050;
        endcase
    end
    assign _3056 = f_lane1_out & _3050;
    assign _3055 = ~ f_lane1_out;
    assign _3053 = ~ f_lane0_out;
    assign _3054 = _3053 & _3050;
    assign _3052 = f_lane0_out & _3050;
    assign _3051 = ~ f_lane0_out;
    assign _3050 = f_pout[3:3];
    assign _3049 = _2983[11:9];
    always @* begin
        case (_3049)
        0:
            _3057 = _3050;
        1:
            _3057 = f_lane0_out;
        2:
            _3057 = _3051;
        3:
            _3057 = _3052;
        4:
            _3057 = _3054;
        5:
            _3057 = f_lane1_out;
        6:
            _3057 = _3055;
        default:
            _3057 = _3056;
        endcase
    end
    assign _3048 = _2972[3:3];
    assign _3059 = _3048 ? _3058 : _3057;
    always @* begin
        case (_3037)
        0:
            _3046 = f_lane0_ck;
        1:
            _3046 = f_lane1_ck;
        default:
            _3046 = _3038;
        endcase
    end
    assign _3044 = f_lane1_out & _3038;
    assign _3043 = ~ f_lane1_out;
    assign _3041 = ~ f_lane0_out;
    assign _3042 = _3041 & _3038;
    assign _3040 = f_lane0_out & _3038;
    assign _3039 = ~ f_lane0_out;
    assign _3038 = f_pout[4:4];
    assign _3037 = _2983[14:12];
    always @* begin
        case (_3037)
        0:
            _3045 = _3038;
        1:
            _3045 = f_lane0_out;
        2:
            _3045 = _3039;
        3:
            _3045 = _3040;
        4:
            _3045 = _3042;
        5:
            _3045 = f_lane1_out;
        6:
            _3045 = _3043;
        default:
            _3045 = _3044;
        endcase
    end
    assign _3036 = _2972[4:4];
    assign _3047 = _3036 ? _3046 : _3045;
    always @* begin
        case (_3025)
        0:
            _3034 = f_lane0_ck;
        1:
            _3034 = f_lane1_ck;
        default:
            _3034 = _3026;
        endcase
    end
    assign _3032 = f_lane1_out & _3026;
    assign _3031 = ~ f_lane1_out;
    assign _3029 = ~ f_lane0_out;
    assign _3030 = _3029 & _3026;
    assign _3028 = f_lane0_out & _3026;
    assign _3027 = ~ f_lane0_out;
    assign _3026 = f_pout[5:5];
    assign _3025 = _2983[17:15];
    always @* begin
        case (_3025)
        0:
            _3033 = _3026;
        1:
            _3033 = f_lane0_out;
        2:
            _3033 = _3027;
        3:
            _3033 = _3028;
        4:
            _3033 = _3030;
        5:
            _3033 = f_lane1_out;
        6:
            _3033 = _3031;
        default:
            _3033 = _3032;
        endcase
    end
    assign _3024 = _2972[5:5];
    assign _3035 = _3024 ? _3034 : _3033;
    always @* begin
        case (_3013)
        0:
            _3022 = f_lane0_ck;
        1:
            _3022 = f_lane1_ck;
        default:
            _3022 = _3014;
        endcase
    end
    assign _3020 = f_lane1_out & _3014;
    assign _3019 = ~ f_lane1_out;
    assign _3017 = ~ f_lane0_out;
    assign _3018 = _3017 & _3014;
    assign _3016 = f_lane0_out & _3014;
    assign _3015 = ~ f_lane0_out;
    assign _3014 = f_pout[6:6];
    assign _3013 = _2983[20:18];
    always @* begin
        case (_3013)
        0:
            _3021 = _3014;
        1:
            _3021 = f_lane0_out;
        2:
            _3021 = _3015;
        3:
            _3021 = _3016;
        4:
            _3021 = _3018;
        5:
            _3021 = f_lane1_out;
        6:
            _3021 = _3019;
        default:
            _3021 = _3020;
        endcase
    end
    assign _3012 = _2972[6:6];
    assign _3023 = _3012 ? _3022 : _3021;
    assign _3657 = _2280 & _3654;
    assign _3654 = _1958[2:2];
    assign _3655 = ~ _3654;
    assign _3656 = f_strobe1 ? _3655 : _3008;
    assign _3658 = _3645 ? _3657 : _3656;
    assign _3660 = _3639 ? _1591 : _3658;
    assign _46 = _3660;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3008 <= _1591;
        else
            _3008 <= _46;
    end
    assign _3005 = _1958[1:1];
    assign f_lane1_ck = _3005 ^ _3008;
    assign _3698 = _2695 & _3695;
    assign _3695 = _2379[2:2];
    assign _3696 = ~ _3695;
    assign _3697 = f_strobe0 ? _3696 : _3003;
    assign _3699 = _3686 ? _3698 : _3697;
    assign _3701 = _3680 ? _1591 : _3699;
    assign _47 = _3701;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3003 <= _1591;
        else
            _3003 <= _47;
    end
    assign _3000 = _2379[1:1];
    assign f_lane0_ck = _3000 ^ _3003;
    always @* begin
        case (_2984)
        0:
            _3010 = f_lane0_ck;
        1:
            _3010 = f_lane1_ck;
        default:
            _3010 = _2988;
        endcase
    end
    assign _2998 = f_lane1_out & _2988;
    assign _2997 = ~ f_lane1_out;
    assign _2993 = ~ f_lane0_out;
    assign _2994 = _2993 & _2988;
    assign _2992 = f_lane0_out & _2988;
    assign _2991 = ~ f_lane0_out;
    assign _3728 = _3727[3:0];
    assign _3730 = { _3728,
                     _2843 };
    assign _3725 = 2'b00;
    assign _3724 = _3723[5:0];
    assign _3726 = { _3724,
                     _3725 };
    assign _3720 = f_tx_sr[6:0];
    assign _3722 = { _3720,
                     _1591 };
    assign _3719 = f_w_tx_pin[0:0];
    assign _3723 = _3719 ? _3722 : f_tx_sr;
    assign _3718 = f_w_tx_pin[1:1];
    assign _3727 = _3718 ? _3726 : _3723;
    assign _3717 = f_w_tx_pin[2:2];
    assign _3731 = _3717 ? _3730 : _3727;
    assign _3732 = _3731 & _3613;
    assign _3609 = _3608[3:0];
    assign _3611 = { _3609,
                     _2843 };
    assign _3605 = _3604[5:0];
    assign _3607 = { _3605,
                     _3725 };
    assign _3601 = _3600[6:0];
    assign _3603 = { _3601,
                     _1591 };
    assign _3598 = 8'b00001111;
    assign _3597 = 8'b00000011;
    assign _3596 = 8'b00000001;
    always @* begin
        case (_3595)
        0:
            _3600 = _3596;
        1:
            _3600 = _3597;
        2:
            _3600 = _3598;
        default:
            _3600 = _1826;
        endcase
    end
    assign _3580 = f_w_tx_pin[0:0];
    assign _3604 = _3580 ? _3603 : _3600;
    assign _3579 = f_w_tx_pin[1:1];
    assign _3608 = _3579 ? _3607 : _3604;
    assign _3578 = f_w_tx_pin[2:2];
    assign _3612 = _3578 ? _3611 : _3608;
    assign _3565 = ~ f_entry_now;
    assign f_a_tx_en = _3565 & _3570;
    assign _3613 = f_a_tx_en ? _3612 : _1828;
    assign _3715 = ~ _3613;
    assign _3710 = _624[15:8];
    assign _3709 = _584[15:8];
    assign _3711 = _610 ? _3710 : _3709;
    assign _3707 = _1170[78:71];
    assign _3706 = _1164[78:71];
    assign _3705 = _1158[78:71];
    assign _3704 = _503[78:71];
    always @* begin
        case (f_winner)
        0:
            _3708 = _3704;
        1:
            _3708 = _3705;
        2:
            _3708 = _3706;
        default:
            _3708 = _3707;
        endcase
    end
    assign _3712 = f_entry_now ? _3711 : _3708;
    assign _3713 = _3712 & f_a_mask;
    assign _3549 = _624[7:0];
    assign _3548 = _584[7:0];
    assign _3550 = _610 ? _3549 : _3548;
    assign _3546 = _1170[70:63];
    assign _3545 = _1164[70:63];
    assign _3544 = _1158[70:63];
    assign _3543 = _503[70:63];
    always @* begin
        case (f_winner)
        0:
            _3547 = _3543;
        1:
            _3547 = _3544;
        2:
            _3547 = _3545;
        default:
            _3547 = _3546;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3550 : _3547;
    assign _3702 = ~ f_a_mask;
    assign _3703 = f_pout & _3702;
    assign _3714 = _3703 | _3713;
    assign _3716 = _3714 & _3715;
    assign _3733 = _3716 | _3732;
    assign _3540 = _1099 == _3725;
    assign f_drive = _3540 | _1101;
    assign _3542 = f_act_en & f_drive;
    assign _3734 = _3542 ? _3733 : f_pout;
    assign _3736 = _3530 ? _1828 : _3734;
    assign _48 = _3736;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pout <= _1828;
        else
            f_pout <= _48;
    end
    assign _2988 = f_pout[7:7];
    assign _2983 = { _2976,
                     _2979,
                     _2982 };
    assign _2984 = _2983[23:21];
    always @* begin
        case (_2984)
        0:
            _2999 = _2988;
        1:
            _2999 = f_lane0_out;
        2:
            _2999 = _2991;
        3:
            _2999 = _2992;
        4:
            _2999 = _2994;
        5:
            _2999 = f_lane1_out;
        6:
            _2999 = _2997;
        default:
            _2999 = _2998;
        endcase
    end
    assign _3741 = 6'b111110;
    assign _3740 = _1884[5:0];
    assign _3742 = _3740 == _3741;
    assign _3738 = _1787 == _1599;
    assign _3739 = _1786 & _3738;
    assign _3743 = _3739 & _3742;
    assign _3744 = _3743 ? _1803 : _2972;
    assign _49 = _3744;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2972 <= _1828;
        else
            _2972 <= _49;
    end
    assign _2973 = _2972[7:7];
    assign _3011 = _2973 ? _3010 : _2999;
    assign _3096 = { _3011,
                     _3023,
                     _3035,
                     _3047,
                     _3059,
                     _3071,
                     _3083,
                     _3095 };
    assign _50 = _3096;
    assign _3765 = _50 & _3764;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3768 <= _1828;
        else
            _3768 <= _3765;
    end
    assign _3775 = _3768 & _3774;
    assign _3779 = _3775 & _3778;
    assign _3781 = _3779 == _1828;
    assign _3782 = ~ _3781;
    assign _3761 = _3481 < f_beat_r;
    assign _3762 = f_in_fetch & _3761;
    assign _3758 = 2'b11;
    assign _3759 = _436 == _3758;
    assign _3763 = _3759 | _3762;
    assign _3755 = f_rx_used < f_rx_rc;
    assign _3753 = 6'b100000;
    assign _3754 = _3753 < f_rx_used;
    assign _3756 = _3754 | _3755;
    assign _3752 = _3753 < _329;
    assign _3757 = _3752 | _3756;
    assign f_trip_now = { _3757,
                          _3763,
                          _3782,
                          _3788 };
    assign _3790 = trip_r | f_trip_now;
    assign _3792 = _3747 ? _2843 : _3790;
    assign _51 = _3792;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            trip_r <= _2843;
        else
            trip_r <= _51;
    end
    assign _52 = trip_r;
    assign _3796 = 1'b1;
    assign _3797 = tr_full ? _3796 : _3795;
    assign _3798 = _481 ? _3797 : _3795;
    assign _3800 = _3530 ? _1591 : _3798;
    assign _53 = _3800;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3795 <= _1591;
        else
            _3795 <= _53;
    end
    assign _54 = _3795;
    assign _55 = tr_full;
    assign _8884 = { _55,
                     _54,
                     _3725,
                     _52 };
    assign _8882 = _75[31:24];
    assign _8881 = _75[23:16];
    assign _8880 = _75[15:8];
    assign _4448 = 32'b00000000010000000000000000000111;
    assign _4446 = _4442[31:31];
    assign _4449 = _4446 ? _4448 : _1792;
    assign _4438 = _4434[31:31];
    assign _4441 = _4438 ? _4448 : _1792;
    assign _4430 = _4426[31:31];
    assign _4433 = _4430 ? _4448 : _1792;
    assign _4422 = _4418[31:31];
    assign _4425 = _4422 ? _4448 : _1792;
    assign _4414 = _4410[31:31];
    assign _4417 = _4414 ? _4448 : _1792;
    assign _4406 = _4402[31:31];
    assign _4409 = _4406 ? _4448 : _1792;
    assign _4398 = _4394[31:31];
    assign _4401 = _4398 ? _4448 : _1792;
    assign _4390 = _4386[31:31];
    assign _4393 = _4390 ? _4448 : _1792;
    assign _4382 = _4378[31:31];
    assign _4385 = _4382 ? _4448 : _1792;
    assign _4374 = _4370[31:31];
    assign _4377 = _4374 ? _4448 : _1792;
    assign _4366 = _4362[31:31];
    assign _4369 = _4366 ? _4448 : _1792;
    assign _4358 = _4354[31:31];
    assign _4361 = _4358 ? _4448 : _1792;
    assign _4350 = _4346[31:31];
    assign _4353 = _4350 ? _4448 : _1792;
    assign _4342 = _4338[31:31];
    assign _4345 = _4342 ? _4448 : _1792;
    assign _4334 = _4330[31:31];
    assign _4337 = _4334 ? _4448 : _1792;
    assign _4326 = _4322[31:31];
    assign _4329 = _4326 ? _4448 : _1792;
    assign _4318 = _4314[31:31];
    assign _4321 = _4318 ? _4448 : _1792;
    assign _4310 = _4306[31:31];
    assign _4313 = _4310 ? _4448 : _1792;
    assign _4302 = _4298[31:31];
    assign _4305 = _4302 ? _4448 : _1792;
    assign _4294 = _4290[31:31];
    assign _4297 = _4294 ? _4448 : _1792;
    assign _4286 = _73[7:0];
    assign _4269 = _4159 - _4264;
    assign _3808 = 29'b00000000000000000000000000000;
    assign _3810 = 29'b00000000000000000000000000001;
    assign _3811 = ts_hi_m1_n - _3810;
    assign _3804 = ts_reg[2:0];
    assign _3806 = _3804 == _3499;
    assign _3812 = _3806 ? _3811 : ts_hi_m1_n;
    assign _56 = _3812;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            ts_hi_m1_n <= _3808;
        else
            ts_hi_m1_n <= _56;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4266 = ts_reg[31:3];
    assign _3830 = _3817 + _3463;
    assign _3826 = _3817 == _3499;
    assign _3827 = ~ _3826;
    assign _3824 = _1147[0:0];
    assign _3828 = _3824 & _3827;
    assign _3831 = _3828 ? _3830 : _3817;
    assign _3821 = _1147[0:0];
    assign _3822 = ~ _3821;
    assign _3819 = f_changed[0:0];
    assign _3818 = f_chg_now[0:0];
    assign _3820 = _3818 & _3819;
    assign _3823 = _3820 & _3822;
    assign _3833 = _3823 ? _3463 : _3831;
    assign _3814 = _436 == _1819;
    assign _3834 = _3814 ? _3833 : _3817;
    assign _57 = _3834;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3817 <= _1599;
        else
            _3817 <= _57;
    end
    assign _4257 = _1147[0:0];
    assign _4259 = _4257 ? _3817 : _1599;
    assign _3851 = _3838 + _3463;
    assign _3847 = _3838 == _3499;
    assign _3848 = ~ _3847;
    assign _3845 = _1147[1:1];
    assign _3849 = _3845 & _3848;
    assign _3852 = _3849 ? _3851 : _3838;
    assign _3842 = _1147[1:1];
    assign _3843 = ~ _3842;
    assign _3840 = f_changed[1:1];
    assign _3839 = f_chg_now[1:1];
    assign _3841 = _3839 & _3840;
    assign _3844 = _3841 & _3843;
    assign _3854 = _3844 ? _3463 : _3852;
    assign _3835 = _436 == _1819;
    assign _3855 = _3835 ? _3854 : _3838;
    assign _58 = _3855;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3838 <= _1599;
        else
            _3838 <= _58;
    end
    assign _4254 = _1147[1:1];
    assign _4256 = _4254 ? _3838 : _1599;
    assign _4260 = _4216 ? _4259 : _4256;
    assign _3872 = _3859 + _3463;
    assign _3868 = _3859 == _3499;
    assign _3869 = ~ _3868;
    assign _3866 = _1147[2:2];
    assign _3870 = _3866 & _3869;
    assign _3873 = _3870 ? _3872 : _3859;
    assign _3863 = _1147[2:2];
    assign _3864 = ~ _3863;
    assign _3861 = f_changed[2:2];
    assign _3860 = f_chg_now[2:2];
    assign _3862 = _3860 & _3861;
    assign _3865 = _3862 & _3864;
    assign _3875 = _3865 ? _3463 : _3873;
    assign _3856 = _436 == _1819;
    assign _3876 = _3856 ? _3875 : _3859;
    assign _59 = _3876;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3859 <= _1599;
        else
            _3859 <= _59;
    end
    assign _4250 = _1147[2:2];
    assign _4252 = _4250 ? _3859 : _1599;
    assign _3893 = _3880 + _3463;
    assign _3889 = _3880 == _3499;
    assign _3890 = ~ _3889;
    assign _3887 = _1147[3:3];
    assign _3891 = _3887 & _3890;
    assign _3894 = _3891 ? _3893 : _3880;
    assign _3884 = _1147[3:3];
    assign _3885 = ~ _3884;
    assign _3882 = f_changed[3:3];
    assign _3881 = f_chg_now[3:3];
    assign _3883 = _3881 & _3882;
    assign _3886 = _3883 & _3885;
    assign _3896 = _3886 ? _3463 : _3894;
    assign _3877 = _436 == _1819;
    assign _3897 = _3877 ? _3896 : _3880;
    assign _60 = _3897;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3880 <= _1599;
        else
            _3880 <= _60;
    end
    assign _4247 = _1147[3:3];
    assign _4249 = _4247 ? _3880 : _1599;
    assign _4253 = _4219 ? _4252 : _4249;
    assign _4261 = _4218 ? _4260 : _4253;
    assign _3914 = _3901 + _3463;
    assign _3910 = _3901 == _3499;
    assign _3911 = ~ _3910;
    assign _3908 = _1147[4:4];
    assign _3912 = _3908 & _3911;
    assign _3915 = _3912 ? _3914 : _3901;
    assign _3905 = _1147[4:4];
    assign _3906 = ~ _3905;
    assign _3903 = f_changed[4:4];
    assign _3902 = f_chg_now[4:4];
    assign _3904 = _3902 & _3903;
    assign _3907 = _3904 & _3906;
    assign _3917 = _3907 ? _3463 : _3915;
    assign _3898 = _436 == _1819;
    assign _3918 = _3898 ? _3917 : _3901;
    assign _61 = _3918;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3901 <= _1599;
        else
            _3901 <= _61;
    end
    assign _4242 = _1147[4:4];
    assign _4244 = _4242 ? _3901 : _1599;
    assign _3935 = _3922 + _3463;
    assign _3931 = _3922 == _3499;
    assign _3932 = ~ _3931;
    assign _3929 = _1147[5:5];
    assign _3933 = _3929 & _3932;
    assign _3936 = _3933 ? _3935 : _3922;
    assign _3926 = _1147[5:5];
    assign _3927 = ~ _3926;
    assign _3924 = f_changed[5:5];
    assign _3923 = f_chg_now[5:5];
    assign _3925 = _3923 & _3924;
    assign _3928 = _3925 & _3927;
    assign _3938 = _3928 ? _3463 : _3936;
    assign _3919 = _436 == _1819;
    assign _3939 = _3919 ? _3938 : _3922;
    assign _62 = _3939;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3922 <= _1599;
        else
            _3922 <= _62;
    end
    assign _4239 = _1147[5:5];
    assign _4241 = _4239 ? _3922 : _1599;
    assign _4245 = _4223 ? _4244 : _4241;
    assign _3956 = _3943 + _3463;
    assign _3952 = _3943 == _3499;
    assign _3953 = ~ _3952;
    assign _3950 = _1147[6:6];
    assign _3954 = _3950 & _3953;
    assign _3957 = _3954 ? _3956 : _3943;
    assign _3947 = _1147[6:6];
    assign _3948 = ~ _3947;
    assign _3945 = f_changed[6:6];
    assign _3944 = f_chg_now[6:6];
    assign _3946 = _3944 & _3945;
    assign _3949 = _3946 & _3948;
    assign _3959 = _3949 ? _3463 : _3957;
    assign _3940 = _436 == _1819;
    assign _3960 = _3940 ? _3959 : _3943;
    assign _63 = _3960;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3943 <= _1599;
        else
            _3943 <= _63;
    end
    assign _4235 = _1147[6:6];
    assign _4237 = _4235 ? _3943 : _1599;
    assign _3977 = _3964 + _3463;
    assign _3973 = _3964 == _3499;
    assign _3974 = ~ _3973;
    assign _3971 = _1147[7:7];
    assign _3975 = _3971 & _3974;
    assign _3978 = _3975 ? _3977 : _3964;
    assign _3968 = _1147[7:7];
    assign _3969 = ~ _3968;
    assign _3966 = f_changed[7:7];
    assign _3965 = f_chg_now[7:7];
    assign _3967 = _3965 & _3966;
    assign _3970 = _3967 & _3969;
    assign _3980 = _3970 ? _3463 : _3978;
    assign _3961 = _436 == _1819;
    assign _3981 = _3961 ? _3980 : _3964;
    assign _64 = _3981;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3964 <= _1599;
        else
            _3964 <= _64;
    end
    assign _4232 = _1147[7:7];
    assign _4234 = _4232 ? _3964 : _1599;
    assign _4238 = _4226 ? _4237 : _4234;
    assign _4246 = _4225 ? _4245 : _4238;
    assign _4262 = _4222 ? _4261 : _4246;
    assign _4227 = _1176[7:7];
    assign _4226 = _1176[6:6];
    assign _4228 = _4226 | _4227;
    assign _4224 = _1176[5:5];
    assign _4223 = _1176[4:4];
    assign _4225 = _4223 | _4224;
    assign _4229 = _4225 | _4228;
    assign _4220 = _1176[3:3];
    assign _4219 = _1176[2:2];
    assign _4221 = _4219 | _4220;
    assign _4217 = _1176[1:1];
    assign _4216 = _1176[0:0];
    assign _4218 = _4216 | _4217;
    assign _4222 = _4218 | _4221;
    assign _4230 = _4222 | _4229;
    assign _4263 = _4230 ? _4262 : _1599;
    assign _4000 = _3987 + _3463;
    assign _3996 = _3987 == _3499;
    assign _3997 = ~ _3996;
    assign _3994 = f_changed[0:0];
    assign _3998 = _3994 & _3997;
    assign _4001 = _3998 ? _4000 : _3987;
    assign _3991 = f_changed[0:0];
    assign _3992 = ~ _3991;
    assign _3990 = f_chg_now[0:0];
    assign _3993 = _3990 & _3992;
    assign _4003 = _3993 ? _3463 : _4001;
    assign _3984 = _436 == _1820;
    assign _3989 = _3984 ? _1599 : _3987;
    assign _3982 = _436 == _1819;
    assign _4004 = _3982 ? _4003 : _3989;
    assign _65 = _4004;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3987 <= _1599;
        else
            _3987 <= _65;
    end
    assign _4205 = f_watch[0:0];
    assign _4204 = f_changed[0:0];
    assign _4206 = _4204 & _4205;
    assign _4208 = _4206 ? _3987 : _1599;
    assign _4022 = _4009 + _3463;
    assign _4018 = _4009 == _3499;
    assign _4019 = ~ _4018;
    assign _4016 = f_changed[1:1];
    assign _4020 = _4016 & _4019;
    assign _4023 = _4020 ? _4022 : _4009;
    assign _4013 = f_changed[1:1];
    assign _4014 = ~ _4013;
    assign _4012 = f_chg_now[1:1];
    assign _4015 = _4012 & _4014;
    assign _4025 = _4015 ? _3463 : _4023;
    assign _4006 = _436 == _1820;
    assign _4011 = _4006 ? _1599 : _4009;
    assign _4005 = _436 == _1819;
    assign _4026 = _4005 ? _4025 : _4011;
    assign _66 = _4026;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4009 <= _1599;
        else
            _4009 <= _66;
    end
    assign _4200 = f_watch[1:1];
    assign _4199 = f_changed[1:1];
    assign _4201 = _4199 & _4200;
    assign _4203 = _4201 ? _4009 : _1599;
    assign _4209 = _4203 < _4208;
    assign _4210 = _4209 ? _4208 : _4203;
    assign _4044 = _4031 + _3463;
    assign _4040 = _4031 == _3499;
    assign _4041 = ~ _4040;
    assign _4038 = f_changed[2:2];
    assign _4042 = _4038 & _4041;
    assign _4045 = _4042 ? _4044 : _4031;
    assign _4035 = f_changed[2:2];
    assign _4036 = ~ _4035;
    assign _4034 = f_chg_now[2:2];
    assign _4037 = _4034 & _4036;
    assign _4047 = _4037 ? _3463 : _4045;
    assign _4028 = _436 == _1820;
    assign _4033 = _4028 ? _1599 : _4031;
    assign _4027 = _436 == _1819;
    assign _4048 = _4027 ? _4047 : _4033;
    assign _67 = _4048;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4031 <= _1599;
        else
            _4031 <= _67;
    end
    assign _4193 = f_watch[2:2];
    assign _4192 = f_changed[2:2];
    assign _4194 = _4192 & _4193;
    assign _4196 = _4194 ? _4031 : _1599;
    assign _4066 = _4053 + _3463;
    assign _4062 = _4053 == _3499;
    assign _4063 = ~ _4062;
    assign _4060 = f_changed[3:3];
    assign _4064 = _4060 & _4063;
    assign _4067 = _4064 ? _4066 : _4053;
    assign _4057 = f_changed[3:3];
    assign _4058 = ~ _4057;
    assign _4056 = f_chg_now[3:3];
    assign _4059 = _4056 & _4058;
    assign _4069 = _4059 ? _3463 : _4067;
    assign _4050 = _436 == _1820;
    assign _4055 = _4050 ? _1599 : _4053;
    assign _4049 = _436 == _1819;
    assign _4070 = _4049 ? _4069 : _4055;
    assign _68 = _4070;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4053 <= _1599;
        else
            _4053 <= _68;
    end
    assign _4188 = f_watch[3:3];
    assign _4187 = f_changed[3:3];
    assign _4189 = _4187 & _4188;
    assign _4191 = _4189 ? _4053 : _1599;
    assign _4197 = _4191 < _4196;
    assign _4198 = _4197 ? _4196 : _4191;
    assign _4211 = _4198 < _4210;
    assign _4212 = _4211 ? _4210 : _4198;
    assign _4088 = _4075 + _3463;
    assign _4084 = _4075 == _3499;
    assign _4085 = ~ _4084;
    assign _4082 = f_changed[4:4];
    assign _4086 = _4082 & _4085;
    assign _4089 = _4086 ? _4088 : _4075;
    assign _4079 = f_changed[4:4];
    assign _4080 = ~ _4079;
    assign _4078 = f_chg_now[4:4];
    assign _4081 = _4078 & _4080;
    assign _4091 = _4081 ? _3463 : _4089;
    assign _4072 = _436 == _1820;
    assign _4077 = _4072 ? _1599 : _4075;
    assign _4071 = _436 == _1819;
    assign _4092 = _4071 ? _4091 : _4077;
    assign _69 = _4092;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4075 <= _1599;
        else
            _4075 <= _69;
    end
    assign _4179 = f_watch[4:4];
    assign _4178 = f_changed[4:4];
    assign _4180 = _4178 & _4179;
    assign _4182 = _4180 ? _4075 : _1599;
    assign _4110 = _4097 + _3463;
    assign _4106 = _4097 == _3499;
    assign _4107 = ~ _4106;
    assign _4104 = f_changed[5:5];
    assign _4108 = _4104 & _4107;
    assign _4111 = _4108 ? _4110 : _4097;
    assign _4101 = f_changed[5:5];
    assign _4102 = ~ _4101;
    assign _4100 = f_chg_now[5:5];
    assign _4103 = _4100 & _4102;
    assign _4113 = _4103 ? _3463 : _4111;
    assign _4094 = _436 == _1820;
    assign _4099 = _4094 ? _1599 : _4097;
    assign _4093 = _436 == _1819;
    assign _4114 = _4093 ? _4113 : _4099;
    assign _70 = _4114;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4097 <= _1599;
        else
            _4097 <= _70;
    end
    assign _4174 = f_watch[5:5];
    assign _4173 = f_changed[5:5];
    assign _4175 = _4173 & _4174;
    assign _4177 = _4175 ? _4097 : _1599;
    assign _4183 = _4177 < _4182;
    assign _4184 = _4183 ? _4182 : _4177;
    assign _4132 = _4119 + _3463;
    assign _4128 = _4119 == _3499;
    assign _4129 = ~ _4128;
    assign _4126 = f_changed[6:6];
    assign _4130 = _4126 & _4129;
    assign _4133 = _4130 ? _4132 : _4119;
    assign _4123 = f_changed[6:6];
    assign _4124 = ~ _4123;
    assign _4122 = f_chg_now[6:6];
    assign _4125 = _4122 & _4124;
    assign _4135 = _4125 ? _3463 : _4133;
    assign _4116 = _436 == _1820;
    assign _4121 = _4116 ? _1599 : _4119;
    assign _4115 = _436 == _1819;
    assign _4136 = _4115 ? _4135 : _4121;
    assign _71 = _4136;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4119 <= _1599;
        else
            _4119 <= _71;
    end
    assign _4167 = f_watch[6:6];
    assign _4166 = f_changed[6:6];
    assign _4168 = _4166 & _4167;
    assign _4170 = _4168 ? _4119 : _1599;
    assign _4154 = _4141 + _3463;
    assign _4150 = _4141 == _3499;
    assign _4151 = ~ _4150;
    assign _4148 = f_changed[7:7];
    assign _4152 = _4148 & _4151;
    assign _4155 = _4152 ? _4154 : _4141;
    assign _4145 = f_changed[7:7];
    assign _4146 = ~ _4145;
    assign _4144 = f_chg_now[7:7];
    assign _4147 = _4144 & _4146;
    assign _4157 = _4147 ? _3463 : _4155;
    assign _4138 = _436 == _1820;
    assign _4143 = _4138 ? _1599 : _4141;
    assign _4137 = _436 == _1819;
    assign _4158 = _4137 ? _4157 : _4143;
    assign _72 = _4158;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4141 <= _1599;
        else
            _4141 <= _72;
    end
    assign _4162 = f_watch[7:7];
    assign _4161 = f_changed[7:7];
    assign _4163 = _4161 & _4162;
    assign _4165 = _4163 ? _4141 : _1599;
    assign _4171 = _4165 < _4170;
    assign _4172 = _4171 ? _4170 : _4165;
    assign _4185 = _4172 < _4184;
    assign _4186 = _4185 ? _4184 : _4172;
    assign _4213 = _4186 < _4212;
    assign _4214 = _4213 ? _4212 : _4186;
    assign _4215 = f_unexp_now ? _4214 : _1599;
    assign _4264 = f_amb_now ? _4263 : _4215;
    assign _4159 = ts_reg[2:0];
    assign _4265 = _4159 < _4264;
    assign _4268 = _4265 ? ts_hi_m1 : _4266;
    assign _4270 = { _4268,
                     _4269 };
    assign _4271 = { _4270,
                     _608,
                     _3142,
                     f_pins_s };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4274 <= _3498;
        else
            _4274 <= _4271;
    end
    assign _73 = _4274;
    assign _4285 = _73[15:10];
    assign _4283 = { _3111,
                     _3111 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3107 <= _3725;
        else
            _3107 <= f_winner;
    end
    assign _4284 = _3107 & _4283;
    assign _3140 = { _3132,
                     f_unexp_now };
    assign _3142 = f_amb_now ? _3725 : _3140;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3145 <= _3725;
        else
            _3145 <= _3142;
    end
    assign _4287 = { _3111,
                     _3158,
                     _3145,
                     _4284,
                     _4285,
                     _4286 };
    assign _4289 = { _4287,
                     _1835 };
    assign _4290 = _4282 ^ _4289;
    assign _4291 = _4290[30:0];
    assign _4293 = { _4291,
                     _1591 };
    assign _4298 = _4293 ^ _4297;
    assign _4299 = _4298[30:0];
    assign _4301 = { _4299,
                     _1591 };
    assign _4306 = _4301 ^ _4305;
    assign _4307 = _4306[30:0];
    assign _4309 = { _4307,
                     _1591 };
    assign _4314 = _4309 ^ _4313;
    assign _4315 = _4314[30:0];
    assign _4317 = { _4315,
                     _1591 };
    assign _4322 = _4317 ^ _4321;
    assign _4323 = _4322[30:0];
    assign _4325 = { _4323,
                     _1591 };
    assign _4330 = _4325 ^ _4329;
    assign _4331 = _4330[30:0];
    assign _4333 = { _4331,
                     _1591 };
    assign _4338 = _4333 ^ _4337;
    assign _4339 = _4338[30:0];
    assign _4341 = { _4339,
                     _1591 };
    assign _4346 = _4341 ^ _4345;
    assign _4347 = _4346[30:0];
    assign _4349 = { _4347,
                     _1591 };
    assign _4354 = _4349 ^ _4353;
    assign _4355 = _4354[30:0];
    assign _4357 = { _4355,
                     _1591 };
    assign _4362 = _4357 ^ _4361;
    assign _4363 = _4362[30:0];
    assign _4365 = { _4363,
                     _1591 };
    assign _4370 = _4365 ^ _4369;
    assign _4371 = _4370[30:0];
    assign _4373 = { _4371,
                     _1591 };
    assign _4378 = _4373 ^ _4377;
    assign _4379 = _4378[30:0];
    assign _4381 = { _4379,
                     _1591 };
    assign _4386 = _4381 ^ _4385;
    assign _4387 = _4386[30:0];
    assign _4389 = { _4387,
                     _1591 };
    assign _4394 = _4389 ^ _4393;
    assign _4395 = _4394[30:0];
    assign _4397 = { _4395,
                     _1591 };
    assign _4402 = _4397 ^ _4401;
    assign _4403 = _4402[30:0];
    assign _4405 = { _4403,
                     _1591 };
    assign _4410 = _4405 ^ _4409;
    assign _4411 = _4410[30:0];
    assign _4413 = { _4411,
                     _1591 };
    assign _4418 = _4413 ^ _4417;
    assign _4419 = _4418[30:0];
    assign _4421 = { _4419,
                     _1591 };
    assign _4426 = _4421 ^ _4425;
    assign _4427 = _4426[30:0];
    assign _4429 = { _4427,
                     _1591 };
    assign _4434 = _4429 ^ _4433;
    assign _4435 = _4434[30:0];
    assign _4437 = { _4435,
                     _1591 };
    assign _4442 = _4437 ^ _4441;
    assign _4443 = _4442[30:0];
    assign _4445 = { _4443,
                     _1591 };
    assign _4450 = _4445 ^ _4449;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3158 <= _1591;
        else
            _3158 <= f_viol_now;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3111 <= _1591;
        else
            _3111 <= _1734;
    end
    assign _4279 = _3111 | _3158;
    assign _4451 = _4279 ? _4450 : _4282;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4277 <= _1591;
        else
            _4277 <= _3530;
    end
    assign _4278 = _3530 | _4277;
    assign _4453 = _4278 ? _1792 : _4451;
    assign _74 = _4453;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4282 <= _1792;
        else
            _4282 <= _74;
    end
    assign _75 = _4282;
    assign _8879 = _75[7:0];
    assign _8878 = _1884[2:0];
    always @* begin
        case (_8878)
        0:
            _8885 = _8879;
        1:
            _8885 = _8880;
        2:
            _8885 = _8881;
        3:
            _8885 = _8882;
        4:
            _8885 = _8884;
        5:
            _8885 = _1088;
        6:
            _8885 = _2972;
        default:
            _8885 = _1033;
        endcase
    end
    assign _8876 = { _1599,
                     _5907 };
    assign _8874 = { _1599,
                     _5910 };
    assign _8872 = { _1599,
                     _5913 };
    assign _8870 = { _1599,
                     _5916 };
    assign _8868 = { _1599,
                     _5919 };
    assign _8866 = { _1599,
                     _5922 };
    assign _8864 = { _1599,
                     _5925 };
    assign _8862 = { _1599,
                     _5928 };
    assign _8860 = _1884[2:0];
    always @* begin
        case (_8860)
        0:
            _8877 = _8862;
        1:
            _8877 = _8864;
        2:
            _8877 = _8866;
        3:
            _8877 = _8868;
        4:
            _8877 = _8870;
        5:
            _8877 = _8872;
        6:
            _8877 = _8874;
        default:
            _8877 = _8876;
        endcase
    end
    assign _8859 = _1884[3:3];
    assign _8886 = _8859 ? _8885 : _8877;
    assign _76 = _1878;
    assign _8856 = { _1599,
                     _5966 };
    assign _8854 = _77[15:8];
    assign _77 = _4456;
    assign _8853 = _77[7:0];
    assign _78 = _968;
    assign _8851 = _79[23:20];
    assign _8852 = { _2843,
                     _8851 };
    assign _8849 = _79[19:12];
    assign _8847 = _79[11:8];
    assign _8848 = { _2843,
                     _8847 };
    assign _4457 = { _2337,
                     _2727 };
    assign _79 = _4457;
    assign _8845 = _79[7:0];
    assign _8844 = _86[39:32];
    assign _8843 = _86[31:24];
    assign _8842 = _86[23:16];
    assign _8841 = _86[15:8];
    assign _4490 = _4484 + _3596;
    assign _4486 = _4484 == _1826;
    assign _4487 = ~ _4486;
    assign _4478 = ~ g_rx_push_0;
    assign _4475 = _2703 == _1599;
    assign _4476 = ~ _4475;
    assign _4472 = _2370 | _1042;
    assign _4469 = ~ _2662;
    assign _4470 = _3679 & _4469;
    assign _4471 = _4470 & _2374;
    assign _4473 = _4471 & _4472;
    assign _4477 = _4473 & _4476;
    assign _4479 = _4477 & _4478;
    assign _4468 = _4463 & _4467;
    assign _4480 = _4468 | _4479;
    assign _4481 = _4480 | _127;
    assign _4488 = _4481 & _4487;
    assign _4491 = _4488 ? _4490 : _4484;
    assign _4493 = _4460 ? _1828 : _4491;
    assign _80 = _4493;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4484 <= _1828;
        else
            _4484 <= _80;
    end
    assign _4529 = _4523 + _3596;
    assign _4525 = _4523 == _1826;
    assign _4526 = ~ _4525;
    assign _4517 = ~ g_rx_push;
    assign _4514 = _2288 == _1599;
    assign _4515 = ~ _4514;
    assign _4511 = _1949 | _1056;
    assign _4508 = ~ _2247;
    assign _4509 = _3638 & _4508;
    assign _4510 = _4509 & _1953;
    assign _4512 = _4510 & _4511;
    assign _4516 = _4512 & _4515;
    assign _4518 = _4516 & _4517;
    assign _4467 = _4464 ? _4466 : _982;
    assign _4506 = _4503 & _4467;
    assign _4507 = _4505 | _4506;
    assign _4519 = _4507 | _4518;
    assign _4520 = _4519 | _126;
    assign _4527 = _4520 & _4526;
    assign _4530 = _4527 ? _4529 : _4523;
    assign _4532 = _4460 ? _1828 : _4530;
    assign _81 = _4532;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4523 <= _1828;
        else
            _4523 <= _81;
    end
    assign _4575 = _4569 + _3596;
    assign _4571 = _4569 == _1826;
    assign _4572 = ~ _4571;
    assign _4565 = _4562 & _982;
    assign _4566 = _4564 | _4565;
    assign _4573 = _4566 & _4572;
    assign _4576 = _4573 ? _4575 : _4569;
    assign _4578 = _4460 ? _1828 : _4576;
    assign _82 = _4578;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4569 <= _1828;
        else
            _4569 <= _82;
    end
    assign _4588 = _4582 + _3596;
    assign _4584 = _4582 == _1826;
    assign _4585 = ~ _4584;
    assign _4586 = _4579 & _4585;
    assign _4589 = _4586 ? _4588 : _4582;
    assign _4591 = _4460 ? _1828 : _4589;
    assign _83 = _4591;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4582 <= _1828;
        else
            _4582 <= _83;
    end
    assign _4624 = _4618 + _3596;
    assign _4620 = _4618 == _1826;
    assign _4621 = ~ _4620;
    assign _4615 = _4611 | _4614;
    assign _4622 = _4615 & _4621;
    assign _4625 = _4622 ? _4624 : _4618;
    assign _4605 = _1803[5:5];
    assign _4604 = _4602 == _2843;
    assign _4606 = _4604 ? _4605 : _1591;
    assign _4607 = _4600 ? _4606 : _1591;
    assign _84 = _4607;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4460 <= _1591;
        else
            _4460 <= _84;
    end
    assign _4627 = _4460 ? _1828 : _4625;
    assign _85 = _4627;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4618 <= _1828;
        else
            _4618 <= _85;
    end
    assign _4628 = { _4618,
                     _4582,
                     _4569,
                     _4523,
                     _4484 };
    assign _86 = _4628;
    assign _8840 = _86[7:0];
    assign _8839 = _1884[3:0];
    always @* begin
        case (_8839)
        0:
            _8857 = _8840;
        1:
            _8857 = _8841;
        2:
            _8857 = _8842;
        3:
            _8857 = _8843;
        4:
            _8857 = _8844;
        5:
            _8857 = _8845;
        6:
            _8857 = _8848;
        7:
            _8857 = _8849;
        8:
            _8857 = _8852;
        9:
            _8857 = _78;
        10:
            _8857 = _8853;
        11:
            _8857 = _8854;
        12:
            _8857 = _8856;
        13:
            _8857 = _478;
        14:
            _8857 = _458;
        default:
            _8857 = _76;
        endcase
    end
    assign _8836 = { _3243,
                     _1071 };
    assign _87 = _1930;
    assign _8834 = { gnd,
                     _87 };
    assign _8833 = { _1599,
                     _3173 };
    assign _8830 = _3161[4:0];
    assign _8828 = _3161[5:5];
    assign _8831 = { _8828,
                     _3725,
                     _8830 };
    assign _8827 = 8'b01000000;
    assign _8826 = 8'b00100000;
    assign _8825 = 8'b00100100;
    assign _4661 = _2272 & _4660;
    assign _4666 = _4661 & _4665;
    assign _4650 = _2687 & _4649;
    assign _4655 = _4650 & _4654;
    assign _4667 = _4655 | _4666;
    assign _4643 = f_act_en & _4642;
    assign _4644 = _4643 & f_tx_empty;
    assign _4668 = _4644 | _4667;
    assign _4673 = _4668 ? _3796 : _4671;
    assign _4675 = _3747 ? _1591 : _4673;
    assign _88 = _4675;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4671 <= _1591;
        else
            _4671 <= _88;
    end
    assign _89 = _4671;
    assign _4676 = f_act_en & _4642;
    assign _4692 = _4676 & _4691;
    assign _4697 = _4692 ? _3796 : _4695;
    assign _4699 = _3747 ? _1591 : _4697;
    assign _90 = _4699;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4695 <= _1591;
        else
            _4695 <= _90;
    end
    assign _91 = _4695;
    assign _92 = f_sweeping;
    assign _93 = f_image_valid;
    assign _8823 = { _93,
                     _92,
                     _91,
                     _89,
                     _2843 };
    assign _4708 = _1884[3:0];
    assign _4710 = _4708 == _2833;
    assign _4711 = _4710 ? _1803 : _2976;
    assign _4712 = _4707 ? _4711 : _2976;
    assign _94 = _4712;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2976 <= _1828;
        else
            _2976 <= _94;
    end
    assign _4713 = _1884[3:0];
    assign _4715 = _4713 == _2838;
    assign _4716 = _4715 ? _1803 : _2979;
    assign _4717 = _4707 ? _4716 : _2979;
    assign _95 = _4717;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2979 <= _1828;
        else
            _2979 <= _95;
    end
    assign _4718 = _1884[3:0];
    assign _4720 = _4718 == _2843;
    assign _4721 = _4720 ? _1803 : _2982;
    assign _4722 = _4707 ? _4721 : _2982;
    assign _96 = _4722;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2982 <= _1828;
        else
            _2982 <= _96;
    end
    assign _8821 = _1884[3:0];
    always @* begin
        case (_8821)
        0:
            _8837 = _2982;
        1:
            _8837 = _2979;
        2:
            _8837 = _2976;
        3:
            _8837 = _8823;
        4:
            _8837 = _3597;
        5:
            _8837 = _8825;
        6:
            _8837 = _8826;
        7:
            _8837 = _8827;
        8:
            _8837 = _8485;
        9:
            _8837 = _8493;
        10:
            _8837 = _8501;
        11:
            _8837 = _8509;
        12:
            _8837 = _8831;
        13:
            _8837 = _8833;
        14:
            _8837 = _8834;
        default:
            _8837 = _8836;
        endcase
    end
    assign _8819 = _99[15:8];
    assign _4758 = _4756 ? _3463 : _4729;
    assign _4728 = f_lane0_out ? _3481 : _3469;
    assign _4729 = _3674 ? _4728 : _4725;
    assign _4759 = _2591 ? _4758 : _4729;
    assign _4761 = _2653 ? _1599 : _4759;
    assign _4763 = _3679 ? _1599 : _4761;
    assign _97 = _4763;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4725 <= _1599;
        else
            _4725 <= _97;
    end
    assign _4806 = { _1042,
                     _1045,
                     _1048,
                     _1051,
                     gnd,
                     _4725 };
    assign _4799 = _4797 ? _3463 : _4770;
    assign _4769 = f_lane1_out ? _3481 : _3469;
    assign _4770 = _3633 ? _4769 : _4766;
    assign _4800 = _2176 ? _4799 : _4770;
    assign _4802 = _2238 ? _1599 : _4800;
    assign _4804 = _3638 ? _1599 : _4802;
    assign _98 = _4804;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4766 <= _1599;
        else
            _4766 <= _98;
    end
    assign _4805 = { _1056,
                     _1059,
                     _1078,
                     _1085,
                     gnd,
                     _4766 };
    assign _4807 = { _4805,
                     _4806 };
    assign _99 = _4807;
    assign _8818 = _99[7:0];
    assign _8817 = _4813[23:16];
    assign _8816 = _4813[15:8];
    assign _4824 = _102[31:8];
    assign _4820 = _1884[3:0];
    assign _4822 = _4820 == _2803;
    assign _4818 = _1787 == _1599;
    assign _4816 = _1779 & _1784;
    assign _4819 = _4816 & _4818;
    assign _4823 = _4819 & _4822;
    assign _4825 = _4823 ? _4824 : _4813;
    assign _4826 = _4815 ? _4825 : _4813;
    assign _4827 = _4810 ? _4826 : _4813;
    assign _100 = _4827;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4813 <= _483;
        else
            _4813 <= _100;
    end
    assign _8815 = _4813[7:0];
    assign _4828 = 32'b00000000000000000000000000000001;
    assign _4829 = ts_reg + _4828;
    assign _101 = _4829;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            ts_reg <= _1792;
        else
            ts_reg <= _101;
    end
    assign _102 = ts_reg;
    assign _8814 = _102[7:0];
    assign _103 = _608;
    assign _8813 = { _3725,
                     _103 };
    assign _4908 = _4904 ? _4896 : _4907;
    assign _4910 = _3747 ? _1599 : _4908;
    assign _104 = _4910;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4907 <= _1599;
        else
            _4907 <= _104;
    end
    assign _105 = _4907;
    assign _4903 = ~ _4902;
    assign _4893 = _4835 ? _3463 : _3469;
    assign _4890 = _4862 ? _3475 : _3481;
    assign _4894 = _4854 ? _4893 : _4890;
    assign _4886 = _4874 ? _3487 : _3493;
    assign _4887 = _4879 ? _4886 : _3499;
    assign _4895 = _4870 ? _4894 : _4887;
    assign _4878 = _4877 & _4464;
    assign _4871 = _2320 | _1856;
    assign _4872 = _4871 | _4843;
    assign _4873 = _4872 | _1920;
    assign _4874 = f_sweeping & _4873;
    assign _4879 = _4874 | _4878;
    assign _4880 = _4879 | _1936;
    assign _4864 = _3527 & _1738;
    assign _4865 = ~ _4864;
    assign _4863 = f_image_valid & _3525;
    assign _4866 = _4863 & _4865;
    assign _4867 = ~ _4866;
    assign _4868 = _3510 & _4867;
    assign _4860 = _4857[1:1];
    assign _4861 = _4860 & _2886;
    assign _4918 = _1884[5:5];
    assign _4920 = _4918 == _1591;
    assign _4922 = _4920 ? _1819 : _3725;
    assign _4915 = _1884[5:5];
    assign _4917 = _4915 == _3796;
    assign _4924 = _4917 ? _1820 : _4922;
    assign _4925 = _4913 ? _4924 : _3725;
    assign _106 = _4925;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4857 <= _3725;
        else
            _4857 <= _106;
    end
    assign _4858 = _4857[0:0];
    assign _4859 = _4858 & _2860;
    assign _4862 = _4859 | _4861;
    assign _4869 = _4862 | _4868;
    assign _107 = _481;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tw_v <= _1591;
        else
            f_tw_v <= _107;
    end
    assign _4851 = _1856 | _4843;
    assign _4852 = _4851 & f_tw_v;
    assign _108 = _1744;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1812 <= _1591;
        else
            _1812 <= _108;
    end
    assign _4848 = _1744 | _1812;
    assign _4847 = _1856 & _438;
    assign _4849 = _4847 & _4848;
    assign _4845 = ~ _438;
    assign _4842 = _1787 == _3469;
    assign _4837 = _1771 == _1599;
    assign _4838 = _4810 & _4837;
    assign _4839 = _4838 & _1779;
    assign _4840 = _4839 & _1784;
    assign _4843 = _4840 & _4842;
    assign _1885 = _1884[1:0];
    assign _1887 = _1885 == _3758;
    assign _4928 = _1887 ? _3796 : _1591;
    assign _1789 = _1787 == _3469;
    assign _1790 = _1786 & _1789;
    assign _4929 = _1790 ? _4928 : _1591;
    assign _109 = _4929;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1856 <= _1591;
        else
            _1856 <= _109;
    end
    assign _4844 = _1856 | _4843;
    assign _4846 = _4844 & _4845;
    assign _4850 = _4846 | _4849;
    assign _4853 = _4850 | _4852;
    assign _4834 = ~ _438;
    assign _4833 = _2320 | _4832;
    assign _4835 = _4833 & _4834;
    assign _4854 = _4835 | _4853;
    assign _4870 = _4854 | _4869;
    assign _4881 = _4870 | _4880;
    assign _4896 = _4881 ? _4895 : _1599;
    assign _4898 = _4896 == _1599;
    assign _4899 = ~ _4898;
    assign _4904 = _4899 & _4903;
    assign _4936 = _4904 ? _3796 : _4902;
    assign _4932 = _1803[3:3];
    assign _4931 = _4602 == _2843;
    assign _4933 = _4931 ? _4932 : _1591;
    assign _4934 = _4600 ? _4933 : _1591;
    assign _110 = _4934;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3747 <= _1591;
        else
            _3747 <= _110;
    end
    assign _4938 = _3747 ? _1591 : _4936;
    assign _111 = _4938;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4902 <= _1591;
        else
            _4902 <= _111;
    end
    assign _112 = _4902;
    assign _113 = f_tx_empty;
    assign _4613 = ~ _479;
    assign _4940 = _1878 + _3596;
    assign _4941 = _481 ? _4940 : _1878;
    assign _4943 = _3530 ? _1828 : _4941;
    assign _114 = _4943;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1878 <= _1828;
        else
            _1878 <= _114;
    end
    assign _4950 = _1878 == _1826;
    assign _4952 = _4950 ? _3796 : tr_full;
    assign _479 = _478[6:6];
    assign _475 = ~ tr_full;
    assign _480 = _475 | _479;
    assign _468 = 24'b111111111111111111111111;
    assign _4946 = 24'b000000000000000000000001;
    assign _4945 = f_tr_gap + _4946;
    assign _4947 = _471 ? _4946 : _4945;
    assign _4948 = _440 ? _4947 : f_tr_gap;
    assign _115 = _4948;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tr_gap <= _483;
        else
            f_tr_gap <= _115;
    end
    assign _469 = f_tr_gap == _468;
    assign _464 = f_tr_first | _463;
    assign _470 = _464 | _469;
    assign _471 = _440 & _470;
    assign _481 = _471 & _480;
    assign _4953 = _481 ? _4952 : tr_full;
    assign _4955 = _3530 ? _1591 : _4953;
    assign _116 = _4955;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            tr_full <= _1591;
        else
            tr_full <= _116;
    end
    assign _4964 = _1884[3:0];
    assign _4966 = _4964 == _2773;
    assign _4961 = _1884[4:4];
    assign _4962 = ~ _4961;
    assign _4959 = _1884[5:5];
    assign _4957 = _1787 == _1599;
    assign _4958 = _1786 & _4957;
    assign _4960 = _4958 & _4959;
    assign _4963 = _4960 & _4962;
    assign _4967 = _4963 & _4966;
    assign _4968 = _4967 ? _1803 : _458;
    assign _117 = _4968;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _458 <= _1826;
        else
            _458 <= _117;
    end
    assign _459 = f_chg_now & _458;
    assign _461 = _459 == _1828;
    assign _462 = ~ _461;
    assign _4970 = _440 ? _1591 : f_tr_first;
    assign _4972 = _3530 ? _3796 : _4970;
    assign _118 = _4972;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tr_first <= _1591;
        else
            f_tr_first <= _118;
    end
    assign _444 = ~ f_tr_first;
    assign _439 = ~ _438;
    assign _440 = f_tr_on & _439;
    assign _445 = _440 & _444;
    assign _463 = _445 & _462;
    assign _4612 = _463 & tr_full;
    assign _4614 = _4612 & _4613;
    assign _119 = _1746;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1749 <= _1828;
        else
            _1749 <= _119;
    end
    assign _1746 = { _608,
                     f_winner };
    assign _4609 = _1746 == _1749;
    assign _4610 = ~ _4609;
    assign _4973 = ~ _1744;
    assign _4974 = _1741 & _4973;
    assign _120 = _4974;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1744 <= _1591;
        else
            _1744 <= _120;
    end
    assign _4975 = _3530 ? _3527 : f_tr_on;
    assign _121 = _4975;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tr_on <= _1591;
        else
            f_tr_on <= _121;
    end
    assign _1740 = ~ f_tr_on;
    assign _1739 = _1734 & _1738;
    assign _1741 = _1739 & _1740;
    assign _4608 = _1741 & _1744;
    assign _4611 = _4608 & _4610;
    assign _4976 = _4611 | _4614;
    assign _4978 = _4976 ? _3796 : _3151;
    assign _4980 = _3530 ? _1591 : _4978;
    assign _122 = _4980;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3151 <= _1591;
        else
            _3151 <= _122;
    end
    assign _123 = _3151;
    assign _4579 = _250 & _3435;
    assign _4985 = _4579 ? _3796 : _4983;
    assign _4987 = _3530 ? _1591 : _4985;
    assign _124 = _4987;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4983 <= _1591;
        else
            _4983 <= _124;
    end
    assign _125 = _4983;
    assign _4988 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4988;
    assign _126 = f_pkt_drop1;
    assign _4990 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4990;
    assign _127 = f_pkt_drop0;
    assign _4997 = _127 | _126;
    assign _4995 = _328 & _4466;
    assign _4563 = ~ _4562;
    assign _4556 = f_eng_wait & f_eng_push;
    assign _4564 = _4556 & _4563;
    assign _4504 = ~ _4503;
    assign _4500 = _4496 & _4499;
    assign _4505 = _4500 & _4504;
    assign _4992 = _4505 | _4564;
    assign _128 = _4992;
    assign _4993 = f_rx_push & _982;
    assign _4994 = _4993 | _128;
    assign _4996 = _4994 | _4995;
    assign _4998 = _4996 | _4997;
    assign _5000 = _4998 ? _3796 : _3148;
    assign _5002 = _3530 ? _1591 : _5000;
    assign _129 = _5002;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3148 <= _1591;
        else
            _3148 <= _129;
    end
    assign _130 = _3148;
    assign _8811 = { _130,
                     _125,
                     _123,
                     _113,
                     _112,
                     _105 };
    assign _5004 = _4602 == _2823;
    assign _5005 = _5004 ? _1803 : _2969;
    assign _5006 = _4600 ? _5005 : _2969;
    assign _131 = _5006;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2969 <= _1828;
        else
            _2969 <= _131;
    end
    assign _8810 = { _3725,
                     _3522 };
    assign _8808 = { _3725,
                     _3517 };
    assign _132 = f_in_fetch;
    assign _133 = _4466;
    assign _134 = _3180;
    assign _8805 = ~ _134;
    assign _135 = _3235;
    assign _8804 = ~ _135;
    assign _3112 = _584[60:60];
    assign _3113 = f_in_eval & _3112;
    assign _136 = _3113;
    assign _5016 = _624[61:61];
    assign _5015 = _584[61:61];
    assign _5017 = _610 ? _5016 : _5015;
    assign _5018 = f_entry_now & _5017;
    assign _5020 = _5018 ? _3796 : _3186;
    assign _5009 = _1803[2:2];
    assign _5008 = _4602 == _2843;
    assign _5010 = _5008 ? _5009 : _1591;
    assign _5011 = _4600 ? _5010 : _1591;
    assign _137 = _5011;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5014 <= _1591;
        else
            _5014 <= _137;
    end
    assign _5022 = _5014 ? _1591 : _5020;
    assign _5024 = _3530 ? _1591 : _5022;
    assign _138 = _5024;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3186 <= _1591;
        else
            _3186 <= _138;
    end
    assign _5041 = _140 + _2838;
    assign _5039 = _140 - _2838;
    assign _5042 = _3437 ? _5041 : _5039;
    assign _3447 = ~ _3180;
    assign _5030 = _1884[2:0];
    assign _5032 = _5030 == _3487;
    assign _5028 = _1787 == _3475;
    assign _5029 = _5026 & _5028;
    assign _5033 = _5029 & _5032;
    assign _5036 = _5033 ? _3796 : _1591;
    assign _139 = _5036;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3446 <= _1591;
        else
            _3446 <= _139;
    end
    assign _3448 = _3446 & _3447;
    assign _3435 = _140 == _2803;
    assign _3436 = ~ _3435;
    assign _3437 = _250 & _3436;
    assign _5037 = _3437 ^ _3448;
    assign _5043 = _5037 ? _5042 : _140;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5046 <= _2843;
        else
            _5046 <= _5043;
    end
    assign _140 = _5046;
    assign _3180 = _140 == _2843;
    assign _3181 = ~ _3180;
    assign _5050 = _1803[4:0];
    assign _5047 = _1884[3:0];
    assign _5049 = _5047 == _2778;
    assign _5051 = _5049 ? _5050 : _3173;
    assign _5052 = _4707 ? _5051 : _3173;
    assign _141 = _5052;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3173 <= _3243;
        else
            _3173 <= _141;
    end
    assign _3174 = { gnd,
                     _3173 };
    assign _3175 = _3174 < _329;
    assign _3176 = ~ _3175;
    assign _3170 = _3161[5:5];
    assign _3177 = _3170 & _3176;
    assign _3160 = 6'b000000;
    assign _5057 = _1803[4:0];
    assign _5056 = _1803[7:7];
    assign _5058 = { _5056,
                     _5057 };
    assign _5053 = _1884[3:0];
    assign _5055 = _5053 == _2783;
    assign _5059 = _5055 ? _5058 : _3161;
    assign _5060 = _4707 ? _5059 : _3161;
    assign _142 = _5060;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3161 <= _3160;
        else
            _3161 <= _142;
    end
    assign _3162 = _3161[4:0];
    assign _3164 = _3162 == _3243;
    assign _3166 = _3164 ? _3249 : _3162;
    assign _3167 = { gnd,
                     _3166 };
    assign _3168 = f_rx_rc < _3167;
    assign _3169 = ~ _3168;
    assign _3178 = _3169 | _3177;
    assign _3182 = _3178 | _3181;
    assign _3183 = _3182 | _3117;
    assign _3187 = _3183 | _3186;
    assign _143 = _3187;
    assign _5065 = f_policy == _3758;
    assign _5067 = _5065 ? _3796 : _3117;
    assign _5063 = f_policy == _3725;
    assign _5069 = _5063 ? _3796 : _5067;
    assign _5070 = f_viol_now ? _5069 : _3117;
    assign _5071 = _1734 ? _3117 : _5070;
    assign _5061 = _436 == _1820;
    assign _5072 = _5061 ? _5071 : _3117;
    assign _5074 = _3530 ? _1591 : _5072;
    assign _144 = _5074;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3117 <= _1591;
        else
            _3117 <= _144;
    end
    assign _145 = _3117;
    assign _8734 = f_entry_now ? _1820 : _436;
    assign _8730 = _8397 ? _1819 : _436;
    assign _8721 = f_policy == _3758;
    assign _8723 = _8721 ? _3725 : _436;
    assign _8720 = f_policy == _1820;
    assign _8725 = _8720 ? _1819 : _8723;
    assign _8719 = f_policy == _3725;
    assign _8727 = _8719 ? _3725 : _8725;
    assign _8728 = f_viol_now ? _8727 : _436;
    assign _1729 = f_chgmask3 & f_multi_eff;
    assign _1731 = _1729 == _1828;
    assign _1722 = _1677 == _1588;
    assign _1717 = 16'b0000000000000000;
    assign _1718 = _1677 == _1717;
    assign _1719 = _1718 & _1699;
    assign _1716 = _1639 == _1673;
    assign _1720 = _1716 | _1719;
    assign _1723 = _1638 ? _1722 : _1720;
    assign _1713 = _1128[3:0];
    assign _1715 = _1713 == _2843;
    assign _1724 = _1715 | _1723;
    assign _1711 = _1677 == _1588;
    assign _1707 = _1677 == _1717;
    assign _1708 = _1707 & _1699;
    assign _1705 = _1639 == _1673;
    assign _1709 = _1705 | _1708;
    assign _1712 = _1638 ? _1711 : _1709;
    assign _1703 = _1657 == _1588;
    assign _1698 = { _1606,
                     f_adjage3 };
    assign _1699 = _1636 < _1698;
    assign _1696 = _1657 == _1717;
    assign _1700 = _1696 & _1699;
    assign _1694 = _1639 == _1654;
    assign _1701 = _1694 | _1700;
    assign _1704 = _1638 ? _1703 : _1701;
    assign _1693 = _1170[104:103];
    always @* begin
        case (_1693)
        0:
            _1725 = vdd;
        1:
            _1725 = _1704;
        2:
            _1725 = _1712;
        default:
            _1725 = _1724;
        endcase
    end
    assign _1692 = ~ _1101;
    assign _1726 = _1692 | _1725;
    assign _1677 = _1170[57:42];
    assign _1679 = _1677 == _1588;
    assign _1672 = 17'b00000000000000000;
    assign _1667 = _1535[73:58];
    assign _1665 = _399[73:58];
    assign _1664 = _492[73:58];
    assign _1662 = f_beat_r == _3481;
    assign _1663 = f_in_fetch & _1662;
    assign _1666 = _1663 ? _1665 : _1664;
    assign _1668 = _552 ? _1667 : _1666;
    assign _1669 = { gnd,
                     _1668 };
    assign _1670 = _1669 + _1650;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1673 <= _1672;
        else
            _1673 <= _1670;
    end
    assign _1674 = _1673 < _1639;
    assign _1675 = ~ _1674;
    assign _1657 = _1170[41:26];
    assign _1659 = _1657 == _1717;
    assign _1649 = 14'b00000000000000;
    assign _1650 = { _1649,
                     _1575 };
    assign _1646 = _1535[57:42];
    assign _1644 = _399[57:42];
    assign _1643 = _492[57:42];
    assign _1641 = f_beat_r == _3481;
    assign _1642 = f_in_fetch & _1641;
    assign _1645 = _1642 ? _1644 : _1643;
    assign _1647 = _552 ? _1646 : _1645;
    assign _1648 = { gnd,
                     _1647 };
    assign _1651 = _1648 + _1650;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1654 <= _1672;
        else
            _1654 <= _1651;
    end
    assign _1639 = { gnd,
                     _1636 };
    assign _1655 = _1639 < _1654;
    assign _1656 = ~ _1655;
    assign _1660 = _1656 | _1659;
    assign _1676 = _1660 & _1675;
    assign _1581 = _1170[25:24];
    always @* begin
        case (_1581)
        0:
            _1636 = f_clk0;
        1:
            _1636 = _536;
        2:
            _1636 = _539;
        default:
            _1636 = _539;
        endcase
    end
    assign _1638 = _1636 == _1588;
    assign _1680 = _1638 ? _1679 : _1676;
    assign _1630 = f_changed_all & f_chgmask3;
    assign _1632 = _1630 == _1828;
    assign _1633 = ~ _1632;
    assign _1629 = f_chgmask3 == _1828;
    assign _1634 = _1629 | _1633;
    assign _1623 = _1170[7:0];
    assign _1621 = _1170[15:8];
    assign _1622 = f_pins_s ^ _1621;
    assign _1624 = _1622 & _1623;
    assign _1626 = _1624 == _1828;
    assign _1627 = f_valid3 & _1626;
    assign _1635 = _1627 & _1634;
    assign _1681 = _1635 & _1680;
    assign _1691 = _1681 & _1690;
    assign _1727 = _1691 & _1726;
    assign _1728 = f_in_eval & _1727;
    assign _1732 = _1728 & _1731;
    assign f_fire3 = _1732 & _1185;
    assign _1150 = f_chgmask0 & f_multi_eff;
    assign _1152 = _1150 == _1828;
    assign _1138 = _951 == _1588;
    assign _1134 = _951 == _1717;
    assign _1135 = _1134 & _1112;
    assign _1132 = _544 == _947;
    assign _1136 = _1132 | _1135;
    assign _1139 = _542 ? _1138 : _1136;
    assign _1129 = _1128[3:0];
    assign _1131 = _1129 == _2843;
    assign _1140 = _1131 | _1139;
    assign _1124 = _951 == _1588;
    assign _1120 = _951 == _1717;
    assign _1121 = _1120 & _1112;
    assign _1118 = _544 == _947;
    assign _1122 = _1118 | _1121;
    assign _1125 = _542 ? _1124 : _1122;
    assign _1116 = _931 == _1588;
    assign _1111 = { _1606,
                     f_adjage0 };
    assign _1112 = _540 < _1111;
    assign _1106 = _931 == _1717;
    assign _1113 = _1106 & _1112;
    assign _1104 = _544 == _928;
    assign _1114 = _1104 | _1113;
    assign _1117 = _542 ? _1116 : _1114;
    assign _1103 = _503[104:103];
    always @* begin
        case (_1103)
        0:
            _1141 = vdd;
        1:
            _1141 = _1117;
        2:
            _1141 = _1125;
        default:
            _1141 = _1140;
        endcase
    end
    assign _1102 = ~ _1101;
    assign _1142 = _1102 | _1141;
    assign _951 = _503[57:42];
    assign _953 = _951 == _1588;
    assign _941 = f_shadow0[121:106];
    assign _939 = _399[121:106];
    assign _938 = _501[121:106];
    assign _936 = f_beat_r == _3463;
    assign _937 = f_in_fetch & _936;
    assign _940 = _937 ? _939 : _938;
    assign _942 = _552 ? _941 : _940;
    assign _943 = { gnd,
                    _942 };
    assign _944 = _943 + _924;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _947 <= _1672;
        else
            _947 <= _944;
    end
    assign _948 = _947 < _544;
    assign _949 = ~ _948;
    assign _931 = _503[41:26];
    assign _933 = _931 == _1717;
    assign _924 = { _1649,
                    _923 };
    assign _562 = f_shadow0[105:90];
    assign _557 = _399[105:90];
    assign _556 = _501[105:90];
    assign _554 = f_beat_r == _3463;
    assign _555 = f_in_fetch & _554;
    assign _558 = _555 ? _557 : _556;
    assign _563 = _552 ? _562 : _558;
    assign _564 = { gnd,
                    _563 };
    assign _925 = _564 + _924;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _928 <= _1672;
        else
            _928 <= _925;
    end
    assign _544 = { gnd,
                    _540 };
    assign _929 = _544 < _928;
    assign _930 = ~ _929;
    assign _934 = _930 | _933;
    assign _950 = _934 & _949;
    assign _530 = _503[25:24];
    always @* begin
        case (_530)
        0:
            _540 = f_clk0;
        1:
            _540 = _536;
        2:
            _540 = _539;
        default:
            _540 = _539;
        endcase
    end
    assign _542 = _540 == _1588;
    assign _954 = _542 ? _953 : _950;
    assign _524 = f_changed_all & f_chgmask0;
    assign _526 = _524 == _1828;
    assign _527 = ~ _526;
    assign _514 = f_chgmask0 == _1828;
    assign _528 = _514 | _527;
    assign _507 = _503[7:0];
    assign _505 = _503[15:8];
    assign _506 = f_pins_s ^ _505;
    assign _508 = _506 & _507;
    assign _510 = _508 == _1828;
    assign _8447 = f_beat_r == _3481;
    assign _8448 = _8447 ? _399 : _492;
    assign _8439 = f_beat_r + _3463;
    assign _8441 = _610 ? _1599 : _8439;
    assign _8435 = _8397 ? _1599 : f_beat_r;
    assign _8430 = f_policy == _1820;
    assign _8432 = _8430 ? _1599 : f_beat_r;
    assign _3135 = f_changed_all & f_watch;
    assign _3137 = _3135 == _1828;
    assign _3138 = ~ _3137;
    assign _3133 = ~ _1734;
    assign _3134 = f_in_eval & _3133;
    assign f_unexp_now = _3134 & _3138;
    assign _5078 = ~ f_amb_now;
    assign _5079 = _3132 & _5078;
    assign _5081 = _5079 ? _3796 : _5077;
    assign _5082 = _1734 ? _5077 : _5081;
    assign _5077 = f_act_en ? _1591 : _3130;
    assign _5075 = _436 == _1820;
    assign _5083 = _5075 ? _5082 : _5077;
    assign _146 = _5083;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3130 <= _1591;
        else
            _3130 <= _146;
    end
    assign _3131 = ~ _3130;
    assign _8424 = { _1606,
                     _6142 };
    assign _8420 = _589 & f_tick;
    assign _8419 = 15'b000000000000000;
    assign _8421 = { _8419,
                     _8420 };
    assign _8416 = 16'b0000000000000001;
    assign _8417 = f_clk0 + _8416;
    assign _8413 = f_clk0 == _1588;
    assign _8414 = ~ _8413;
    assign _8415 = f_tick & _8414;
    assign _8418 = _8415 ? _8417 : f_clk0;
    assign _8410 = f_ent_rst[0:0];
    assign _8411 = f_pre_fix & _8410;
    assign _8422 = _8411 ? _8421 : _8418;
    assign _8408 = f_a_rst[0:0];
    assign _616 = f_pf_got == _3475;
    assign _620 = _616 & f_pf_infl;
    assign _614 = f_pf_got[2:2];
    assign _621 = _614 | _620;
    assign _609 = f_pf_loc == _608;
    assign _5132 = _5131 ? _5127 : f_pf_loc;
    assign _147 = _5132;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pf_loc <= _3160;
        else
            f_pf_loc <= _147;
    end
    assign _5124 = _5106 ? _5085 : _5089;
    assign _5123 = _5109 ? _5094 : _5099;
    assign _5125 = _5120 ? _5124 : _5123;
    assign _5121 = _5109 | _5111;
    assign _5120 = _5106 | _5107;
    assign _5122 = _5120 | _5121;
    assign _5126 = _5122 ? _5125 : _5099;
    assign _5117 = _5088 ? _5085 : _5089;
    assign _5116 = _5097 ? _5094 : _5099;
    assign _5118 = _5113 ? _5117 : _5116;
    assign _5114 = _5097 | _5102;
    assign _5113 = _5088 | _5092;
    assign _5115 = _5113 | _5114;
    assign _5119 = _5115 ? _5118 : _5099;
    assign _1685 = _1170[62:62];
    assign _1684 = _1682 == _2843;
    assign _1686 = _1684 & _1685;
    assign _1687 = _1686 & f_tx_last;
    assign _1688 = ~ _1687;
    assign _1682 = _1170[61:58];
    always @* begin
        case (_1682)
        0:
            _1689 = _1688;
        1:
            _1689 = _970;
        2:
            _1689 = _974;
        3:
            _1689 = _978;
        4:
            _1689 = f_tx_empty;
        5:
            _1689 = _982;
        6:
            _1689 = f_flag6;
        7:
            _1689 = f_match_a;
        8:
            _1689 = _1042;
        9:
            _1689 = _1045;
        10:
            _1689 = _1048;
        11:
            _1689 = _1051;
        12:
            _1689 = _1056;
        13:
            _1689 = f_flag13;
        14:
            _1689 = _1082;
        default:
            _1689 = f_flag15;
        endcase
    end
    assign _1690 = _1689 ^ _1685;
    assign _5111 = _5102 & _1690;
    assign _5109 = _5097 & _1472;
    assign _5107 = _5092 & _1306;
    assign _959 = _503[62:62];
    assign _958 = _956 == _2843;
    assign _960 = _958 & _959;
    assign _964 = _960 & f_tx_last;
    assign _965 = ~ _964;
    assign _956 = _503[61:58];
    always @* begin
        case (_956)
        0:
            _1094 = _965;
        1:
            _1094 = _970;
        2:
            _1094 = _974;
        3:
            _1094 = _978;
        4:
            _1094 = f_tx_empty;
        5:
            _1094 = _982;
        6:
            _1094 = f_flag6;
        7:
            _1094 = f_match_a;
        8:
            _1094 = _1042;
        9:
            _1094 = _1045;
        10:
            _1094 = _1048;
        11:
            _1094 = _1051;
        12:
            _1094 = _1056;
        13:
            _1094 = f_flag13;
        14:
            _1094 = _1082;
        default:
            _1094 = f_flag15;
        endcase
    end
    assign _1095 = _1094 ^ _959;
    assign _5106 = _5088 & _1095;
    assign _5108 = _5106 | _5107;
    assign _5110 = _5108 | _5109;
    assign _5112 = _5110 | _5111;
    assign _5127 = _5112 ? _5126 : _5119;
    assign _5128 = _5127 == f_pf_loc;
    assign _5129 = ~ _5128;
    assign _5105 = ~ f_pf_on;
    assign _5130 = _5105 | _5129;
    assign _5100 = _5099 == _608;
    assign _5101 = ~ _5100;
    assign _5102 = f_valid3 & _5101;
    assign _5095 = _5094 == _608;
    assign _5096 = ~ _5095;
    assign _5097 = f_valid2 & _5096;
    assign _5090 = _5089 == _608;
    assign _5091 = ~ _5090;
    assign _5092 = f_valid1 & _5091;
    assign _5099 = _1170[110:105];
    assign _5094 = _1164[110:105];
    assign _5089 = _1158[110:105];
    assign _1514 = f_chgmask2 & f_multi_eff;
    assign _1516 = _1514 == _1828;
    assign _1507 = _1459 == _1588;
    assign _1503 = _1459 == _1717;
    assign _1504 = _1503 & _1484;
    assign _1501 = _1372 == _1455;
    assign _1505 = _1501 | _1504;
    assign _1508 = _1371 ? _1507 : _1505;
    assign _1498 = _1128[3:0];
    assign _1500 = _1498 == _2843;
    assign _1509 = _1500 | _1508;
    assign _1496 = _1459 == _1588;
    assign _1492 = _1459 == _1717;
    assign _1493 = _1492 & _1484;
    assign _1490 = _1372 == _1455;
    assign _1494 = _1490 | _1493;
    assign _1497 = _1371 ? _1496 : _1494;
    assign _1488 = _1439 == _1588;
    assign _1483 = { _1606,
                     f_adjage2 };
    assign _1484 = _1369 < _1483;
    assign _1478 = _1439 == _1717;
    assign _1485 = _1478 & _1484;
    assign _1476 = _1372 == _1436;
    assign _1486 = _1476 | _1485;
    assign _1489 = _1371 ? _1488 : _1486;
    assign _1475 = _1164[104:103];
    always @* begin
        case (_1475)
        0:
            _1510 = vdd;
        1:
            _1510 = _1489;
        2:
            _1510 = _1497;
        default:
            _1510 = _1509;
        endcase
    end
    assign _1474 = ~ _1101;
    assign _1511 = _1474 | _1510;
    assign _1467 = _1164[62:62];
    assign _1466 = _1464 == _2843;
    assign _1468 = _1466 & _1467;
    assign _1469 = _1468 & f_tx_last;
    assign _1470 = ~ _1469;
    assign _1464 = _1164[61:58];
    always @* begin
        case (_1464)
        0:
            _1471 = _1470;
        1:
            _1471 = _970;
        2:
            _1471 = _974;
        3:
            _1471 = _978;
        4:
            _1471 = f_tx_empty;
        5:
            _1471 = _982;
        6:
            _1471 = f_flag6;
        7:
            _1471 = f_match_a;
        8:
            _1471 = _1042;
        9:
            _1471 = _1045;
        10:
            _1471 = _1048;
        11:
            _1471 = _1051;
        12:
            _1471 = _1056;
        13:
            _1471 = f_flag13;
        14:
            _1471 = _1082;
        default:
            _1471 = f_flag15;
        endcase
    end
    assign _1472 = _1471 ^ _1467;
    assign _1459 = _1164[57:42];
    assign _1461 = _1459 == _1588;
    assign _1449 = f_shadow2[89:74];
    assign _1447 = _399[89:74];
    assign _1446 = _495[89:74];
    assign _1444 = f_beat_r == _3475;
    assign _1445 = f_in_fetch & _1444;
    assign _1448 = _1445 ? _1447 : _1446;
    assign _1450 = _552 ? _1449 : _1448;
    assign _1451 = { gnd,
                     _1450 };
    assign _1452 = _1451 + _1432;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1455 <= _1672;
        else
            _1455 <= _1452;
    end
    assign _1456 = _1455 < _1372;
    assign _1457 = ~ _1456;
    assign _1439 = _1164[41:26];
    assign _1441 = _1439 == _1717;
    assign _1432 = { _1649,
                     _1431 };
    assign _1382 = f_shadow2[73:58];
    assign _1377 = _399[73:58];
    assign _1376 = _495[73:58];
    assign _1374 = f_beat_r == _3475;
    assign _1375 = f_in_fetch & _1374;
    assign _1378 = _1375 ? _1377 : _1376;
    assign _1383 = _552 ? _1382 : _1378;
    assign _1384 = { gnd,
                     _1383 };
    assign _1433 = _1384 + _1432;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1436 <= _1672;
        else
            _1436 <= _1433;
    end
    assign _1372 = { gnd,
                     _1369 };
    assign _1437 = _1372 < _1436;
    assign _1438 = ~ _1437;
    assign _1442 = _1438 | _1441;
    assign _1458 = _1442 & _1457;
    assign _1368 = _1164[25:24];
    always @* begin
        case (_1368)
        0:
            _1369 = f_clk0;
        1:
            _1369 = _536;
        2:
            _1369 = _539;
        default:
            _1369 = _539;
        endcase
    end
    assign _1371 = _1369 == _1588;
    assign _1462 = _1371 ? _1461 : _1458;
    assign _1362 = f_changed_all & f_chgmask2;
    assign _1364 = _1362 == _1828;
    assign _1365 = ~ _1364;
    assign _1361 = f_chgmask2 == _1828;
    assign _1366 = _1361 | _1365;
    assign _1355 = _1164[7:0];
    assign _1353 = _1164[15:8];
    assign _1354 = f_pins_s ^ _1353;
    assign _1356 = _1354 & _1355;
    assign _1358 = _1356 == _1828;
    assign _1359 = f_valid2 & _1358;
    assign _1367 = _1359 & _1366;
    assign _1463 = _1367 & _1462;
    assign _1473 = _1463 & _1472;
    assign _1512 = _1473 & _1511;
    assign _1513 = f_in_eval & _1512;
    assign _1517 = _1513 & _1516;
    assign f_fire2 = _1517 & _1185;
    assign _1521 = f_fire2 ? _1820 : _3758;
    assign _1184 = f_policy == _1819;
    assign f_valid3 = _1170[111:111];
    assign _1174 = f_valid3 ? f_chgmask3 : _1828;
    assign f_valid2 = _1164[111:111];
    assign _1168 = f_valid2 ? f_chgmask2 : _1828;
    assign _1162 = f_valid1 ? f_chgmask1 : _1828;
    assign _1156 = f_valid0 ? f_chgmask0 : _1828;
    assign _1157 = f_watch | _1156;
    assign _1163 = _1157 | _1162;
    assign _1169 = _1163 | _1168;
    assign f_relevant = _1169 | _1174;
    assign _1176 = f_multi_eff & f_relevant;
    assign _1178 = _1176 == _1828;
    assign _1179 = ~ _1178;
    assign f_amb_now = f_in_eval & _1179;
    assign _1181 = ~ f_amb_now;
    assign _1185 = _1181 | _1184;
    assign _1148 = f_changed & f_chg_now;
    assign _5137 = f_changed & f_chg_now;
    assign _5138 = _1147 | _5137;
    assign _5134 = _436 == _1820;
    assign _5136 = _5134 ? _1828 : _1147;
    assign _5133 = _436 == _1819;
    assign _5139 = _5133 ? _5138 : _5136;
    assign _5141 = _3530 ? _1828 : _5139;
    assign _148 = _5141;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1147 <= _1828;
        else
            _1147 <= _148;
    end
    assign f_multi_eff = _1147 | _1148;
    assign _1348 = f_chgmask1 & f_multi_eff;
    assign _1350 = _1348 == _1828;
    assign _1341 = _1293 == _1588;
    assign _1337 = _1293 == _1717;
    assign _1338 = _1337 & _1318;
    assign _1335 = _1206 == _1289;
    assign _1339 = _1335 | _1338;
    assign _1342 = _1205 ? _1341 : _1339;
    assign _1126 = 16'b1010110011100001;
    assign _5146 = _1128[10:10];
    assign _5145 = _1128[12:12];
    assign _5147 = _5145 ^ _5146;
    assign _5144 = _1128[13:13];
    assign _5148 = _5144 ^ _5147;
    assign _5143 = _1128[15:15];
    assign _5149 = _5143 ^ _5148;
    assign _5142 = _1128[14:0];
    assign _5150 = { _5142,
                     _5149 };
    assign _149 = _5150;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1128 <= _1126;
        else
            _1128 <= _149;
    end
    assign _1332 = _1128[3:0];
    assign _1334 = _1332 == _2843;
    assign _1343 = _1334 | _1342;
    assign _1330 = _1293 == _1588;
    assign _1326 = _1293 == _1717;
    assign _1327 = _1326 & _1318;
    assign _1324 = _1206 == _1289;
    assign _1328 = _1324 | _1327;
    assign _1331 = _1205 ? _1330 : _1328;
    assign _1322 = _1273 == _1588;
    assign _1317 = { _1606,
                     f_adjage1 };
    assign _1318 = _1203 < _1317;
    assign _1312 = _1273 == _1717;
    assign _1319 = _1312 & _1318;
    assign _1310 = _1206 == _1270;
    assign _1320 = _1310 | _1319;
    assign _1323 = _1205 ? _1322 : _1320;
    assign _1309 = _1158[104:103];
    always @* begin
        case (_1309)
        0:
            _1344 = vdd;
        1:
            _1344 = _1323;
        2:
            _1344 = _1331;
        default:
            _1344 = _1343;
        endcase
    end
    assign _5151 = _1737[1:0];
    assign _5152 = _3530 ? _5151 : _1099;
    assign _150 = _5152;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1099 <= _3725;
        else
            _1099 <= _150;
    end
    assign _1101 = _1099 == _1820;
    assign _1308 = ~ _1101;
    assign _1345 = _1308 | _1344;
    assign _5157 = 6'b111101;
    assign _5156 = _1884[5:0];
    assign _5158 = _5156 == _5157;
    assign _5154 = _1787 == _1599;
    assign _5155 = _1786 & _5154;
    assign _5159 = _5155 & _5158;
    assign _5160 = _5159 ? _1803 : _1088;
    assign _151 = _5160;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1088 <= _1828;
        else
            _1088 <= _151;
    end
    assign _1089 = f_rx_sr ^ _1088;
    assign _1090 = _1089 & _1033;
    assign _1092 = _1090 == _1828;
    assign _5164 = _4797 ? _3796 : _5162;
    assign _5162 = _3633 ? _3796 : _1085;
    assign _5165 = _2176 ? _5164 : _5162;
    assign _5167 = _2238 ? _1591 : _5165;
    assign _5169 = _3638 ? _1591 : _5167;
    assign _152 = _5169;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1085 <= _1591;
        else
            _1085 <= _152;
    end
    assign f_flag15 = _1022 ? _1092 : _1085;
    assign _5673 = _5188[7:0];
    assign _5674 = _5673 == _5472;
    assign _5639 = _5188[7:0];
    assign _5640 = _5639 + _5472;
    assign _5641 = { _1828,
                     _5640 };
    assign _5635 = 16'b1010000000000001;
    assign _5633 = _5627[15:1];
    assign _5634 = { _1591,
                     _5633 };
    assign _5636 = _5634 ^ _5635;
    assign _5630 = _5627[15:1];
    assign _5631 = { _1591,
                     _5630 };
    assign _5623 = _5617[15:1];
    assign _5624 = { _1591,
                     _5623 };
    assign _5626 = _5624 ^ _5635;
    assign _5620 = _5617[15:1];
    assign _5621 = { _1591,
                     _5620 };
    assign _5613 = _5607[15:1];
    assign _5614 = { _1591,
                     _5613 };
    assign _5616 = _5614 ^ _5635;
    assign _5610 = _5607[15:1];
    assign _5611 = { _1591,
                     _5610 };
    assign _5603 = _5597[15:1];
    assign _5604 = { _1591,
                     _5603 };
    assign _5606 = _5604 ^ _5635;
    assign _5600 = _5597[15:1];
    assign _5601 = { _1591,
                     _5600 };
    assign _5593 = _5587[15:1];
    assign _5594 = { _1591,
                     _5593 };
    assign _5596 = _5594 ^ _5635;
    assign _5590 = _5587[15:1];
    assign _5591 = { _1591,
                     _5590 };
    assign _5583 = _5577[15:1];
    assign _5584 = { _1591,
                     _5583 };
    assign _5586 = _5584 ^ _5635;
    assign _5580 = _5577[15:1];
    assign _5581 = { _1591,
                     _5580 };
    assign _5573 = _5567[15:1];
    assign _5574 = { _1591,
                     _5573 };
    assign _5576 = _5574 ^ _5635;
    assign _5570 = _5567[15:1];
    assign _5571 = { _1591,
                     _5570 };
    assign _5563 = _5557[15:1];
    assign _5564 = { _1591,
                     _5563 };
    assign _5566 = _5564 ^ _5635;
    assign _5560 = _5557[15:1];
    assign _5561 = { _1591,
                     _5560 };
    assign _5556 = { _1828,
                     _5472 };
    assign _5557 = _5188 ^ _5556;
    assign _5558 = _5557[0:0];
    assign _5567 = _5558 ? _5566 : _5561;
    assign _5568 = _5567[0:0];
    assign _5577 = _5568 ? _5576 : _5571;
    assign _5578 = _5577[0:0];
    assign _5587 = _5578 ? _5586 : _5581;
    assign _5588 = _5587[0:0];
    assign _5597 = _5588 ? _5596 : _5591;
    assign _5598 = _5597[0:0];
    assign _5607 = _5598 ? _5606 : _5601;
    assign _5608 = _5607[0:0];
    assign _5617 = _5608 ? _5616 : _5611;
    assign _5618 = _5617[0:0];
    assign _5627 = _5618 ? _5626 : _5621;
    assign _5628 = _5627[0:0];
    assign _5637 = _5628 ? _5636 : _5631;
    assign _5551 = 8'b00000111;
    assign _5548 = _5543[6:0];
    assign _5550 = { _5548,
                     _1591 };
    assign _5552 = _5550 ^ _5551;
    assign _5545 = _5543[6:0];
    assign _5547 = { _5545,
                     _1591 };
    assign _5538 = _5533[6:0];
    assign _5540 = { _5538,
                     _1591 };
    assign _5542 = _5540 ^ _5551;
    assign _5535 = _5533[6:0];
    assign _5537 = { _5535,
                     _1591 };
    assign _5528 = _5523[6:0];
    assign _5530 = { _5528,
                     _1591 };
    assign _5532 = _5530 ^ _5551;
    assign _5525 = _5523[6:0];
    assign _5527 = { _5525,
                     _1591 };
    assign _5518 = _5513[6:0];
    assign _5520 = { _5518,
                     _1591 };
    assign _5522 = _5520 ^ _5551;
    assign _5515 = _5513[6:0];
    assign _5517 = { _5515,
                     _1591 };
    assign _5508 = _5503[6:0];
    assign _5510 = { _5508,
                     _1591 };
    assign _5512 = _5510 ^ _5551;
    assign _5505 = _5503[6:0];
    assign _5507 = { _5505,
                     _1591 };
    assign _5498 = _5493[6:0];
    assign _5500 = { _5498,
                     _1591 };
    assign _5502 = _5500 ^ _5551;
    assign _5495 = _5493[6:0];
    assign _5497 = { _5495,
                     _1591 };
    assign _5488 = _5483[6:0];
    assign _5490 = { _5488,
                     _1591 };
    assign _5492 = _5490 ^ _5551;
    assign _5485 = _5483[6:0];
    assign _5487 = { _5485,
                     _1591 };
    assign _5478 = _5473[6:0];
    assign _5480 = { _5478,
                     _1591 };
    assign _5482 = _5480 ^ _5551;
    assign _5475 = _5473[6:0];
    assign _5477 = { _5475,
                     _1591 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5471 <= _1828;
        else
            _5471 <= _5468;
    end
    assign _5191 = _1071[2:2];
    assign _5472 = _5191 ? _5471 : f_eng_d;
    assign _5190 = _5188[7:0];
    assign _5473 = _5190 ^ _5472;
    assign _5474 = _5473[7:7];
    assign _5483 = _5474 ? _5482 : _5477;
    assign _5484 = _5483[7:7];
    assign _5493 = _5484 ? _5492 : _5487;
    assign _5494 = _5493[7:7];
    assign _5503 = _5494 ? _5502 : _5497;
    assign _5504 = _5503[7:7];
    assign _5513 = _5504 ? _5512 : _5507;
    assign _5514 = _5513[7:7];
    assign _5523 = _5514 ? _5522 : _5517;
    assign _5524 = _5523[7:7];
    assign _5533 = _5524 ? _5532 : _5527;
    assign _5534 = _5533[7:7];
    assign _5543 = _5534 ? _5542 : _5537;
    assign _5544 = _5543[7:7];
    assign _5553 = _5544 ? _5552 : _5547;
    assign _5554 = { _1828,
                     _5553 };
    assign _5184 = _5170 == _1820;
    assign _5187 = _5184 ? _1588 : _1717;
    assign _5645 = _5170 == _3725;
    assign _5647 = _5645 ? _1717 : _5187;
    assign _5643 = _5179 ? _5642 : _4456;
    assign _5648 = _5173 ? _5647 : _5643;
    assign _153 = _5648;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4456 <= _1717;
        else
            _4456 <= _153;
    end
    assign _5664 = _5179 ? _1591 : _5182;
    assign _5660 = f_w_rx_pin[2:2];
    assign _5658 = f_w_rx_op == _3725;
    assign _5659 = _1734 & _5658;
    assign _5661 = _5659 & _5660;
    assign _5656 = _5655 | _251;
    assign _5662 = _5656 | _5661;
    assign _5666 = _5662 ? _3796 : _5664;
    assign _5668 = _5173 ? _1591 : _5666;
    assign _154 = _5668;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5182 <= _1591;
        else
            _5182 <= _154;
    end
    assign _5188 = _5182 ? _5187 : _4456;
    always @* begin
        case (_5170)
        0:
            _5642 = _5188;
        1:
            _5642 = _5554;
        2:
            _5642 = _5637;
        default:
            _5642 = _5641;
        endcase
    end
    assign _5672 = _5642 == _1717;
    assign _5670 = _5170 == _3758;
    assign _5675 = _5670 ? _5674 : _5672;
    assign _5175 = f_act_en & _4642;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5178 <= _1591;
        else
            _5178 <= _5175;
    end
    assign _5174 = _1071[2:2];
    assign _5179 = _5174 ? _5178 : f_eng_push;
    assign _5676 = _5179 ? _5675 : _1081;
    assign _5170 = _1071[1:0];
    assign _5172 = _5170 == _3725;
    assign _5173 = _3530 | _5172;
    assign _5678 = _5173 ? _1591 : _5676;
    assign _155 = _5678;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1081 <= _1591;
        else
            _1081 <= _155;
    end
    assign _5707 = _5705 ? _3796 : _1078;
    assign _5708 = _2190 ? _5707 : _1078;
    assign _5709 = _4797 ? _1078 : _5708;
    assign _5710 = _2176 ? _5709 : _1078;
    assign _5712 = _2238 ? _1591 : _5710;
    assign _5714 = _3638 ? _1591 : _5712;
    assign _156 = _5714;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1078 <= _1591;
        else
            _1078 <= _156;
    end
    assign _5718 = _1803[2:0];
    assign _5715 = _1884[3:0];
    assign _5717 = _5715 == _2767;
    assign _5719 = _5717 ? _5718 : _1071;
    assign _5720 = _4707 ? _5719 : _1071;
    assign _157 = _5720;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1071 <= _1599;
        else
            _1071 <= _157;
    end
    assign _1072 = _1071[1:0];
    assign _1074 = _1072 == _3725;
    assign _1075 = ~ _1074;
    assign _1082 = _1075 ? _1081 : _1078;
    assign _5721 = _4552 ? _5249 : f_prev_rx;
    assign _5723 = _3530 ? _1828 : _5721;
    assign _158 = _5723;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_prev_rx <= _1828;
        else
            f_prev_rx <= _158;
    end
    assign _1063 = ~ f_prev_rx;
    assign _1064 = f_rx_sr ^ _1063;
    assign _1065 = _1064 & _1033;
    assign _1067 = _1065 == _1828;
    assign _5769 = 32'b11000111000001001101110101111011;
    assign _5770 = g_crc_0 == _5769;
    assign _5764 = g_crc_0[31:16];
    assign _5765 = _5764 ^ _5693;
    assign _5766 = _5765 & _5701;
    assign _5768 = _5766 == _1717;
    assign _5771 = _2239 ? _5770 : _5768;
    assign _5739 = _4788 == _5738;
    assign _5740 = ~ _5739;
    assign _5742 = _5732 ? _5741 : g_crc_bad;
    assign _5743 = _2190 ? _5742 : g_crc_bad;
    assign _5744 = _4797 ? g_crc_bad : _5743;
    assign _5745 = _2176 ? _5744 : g_crc_bad;
    assign _5747 = _2238 ? _1591 : _5745;
    assign _159 = _5747;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc_bad <= _1591;
        else
            g_crc_bad <= _159;
    end
    assign _5741 = g_crc_bad | _5740;
    assign _5758 = ~ _5741;
    assign _5756 = 6'b000001;
    assign _5757 = g_left_0 == _5756;
    assign _5759 = _5757 ? _5758 : _1059;
    assign _5760 = _5732 ? _5759 : _1059;
    assign _5761 = _2190 ? _5760 : _1059;
    assign _5762 = _4797 ? _1059 : _5761;
    assign _5763 = _2176 ? _5762 : _1059;
    assign _5751 = ~ _3638;
    assign _5749 = ~ _2238;
    assign _5748 = g_rx_push & _5679;
    assign _5750 = _5748 & _5749;
    assign _5752 = _5750 & _5751;
    assign _160 = _5752;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_resid_chk <= _1591;
        else
            g_resid_chk <= _160;
    end
    assign _5772 = g_resid_chk ? _5771 : _5763;
    assign _5774 = _2238 ? _1591 : _5772;
    assign _5776 = _3638 ? _1591 : _5774;
    assign _161 = _5776;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1059 <= _1591;
        else
            _1059 <= _161;
    end
    assign f_flag13 = _1022 ? _1067 : _1059;
    assign _5780 = _4756 ? _3796 : _5778;
    assign _5778 = _3674 ? _3796 : _1051;
    assign _5781 = _2591 ? _5780 : _5778;
    assign _5783 = _2653 ? _1591 : _5781;
    assign _5785 = _3679 ? _1591 : _5783;
    assign _162 = _5785;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1051 <= _1591;
        else
            _1051 <= _162;
    end
    assign _5814 = _5812 ? _3796 : _1048;
    assign _5815 = _2605 ? _5814 : _1048;
    assign _5816 = _4756 ? _1048 : _5815;
    assign _5817 = _2591 ? _5816 : _1048;
    assign _5819 = _2653 ? _1591 : _5817;
    assign _5821 = _3679 ? _1591 : _5819;
    assign _163 = _5821;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1048 <= _1591;
        else
            _1048 <= _163;
    end
    assign _5868 = g_crc == _5769;
    assign _5862 = g_crc[31:16];
    assign _5863 = _5862 ^ _5800;
    assign _5864 = _5863 & _5808;
    assign _5866 = _5864 == _1717;
    assign _5869 = _2654 ? _5868 : _5866;
    assign _5837 = _4747 == _5836;
    assign _5838 = ~ _5837;
    assign _5840 = _5830 ? _5839 : g_crc_bad_0;
    assign _5841 = _2605 ? _5840 : g_crc_bad_0;
    assign _5842 = _4756 ? g_crc_bad_0 : _5841;
    assign _5843 = _2591 ? _5842 : g_crc_bad_0;
    assign _5845 = _2653 ? _1591 : _5843;
    assign _164 = _5845;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc_bad_0 <= _1591;
        else
            g_crc_bad_0 <= _164;
    end
    assign _5839 = g_crc_bad_0 | _5838;
    assign _5856 = ~ _5839;
    assign _5855 = g_left == _5756;
    assign _5857 = _5855 ? _5856 : _1045;
    assign _5858 = _5830 ? _5857 : _1045;
    assign _5859 = _2605 ? _5858 : _1045;
    assign _5860 = _4756 ? _1045 : _5859;
    assign _5861 = _2591 ? _5860 : _1045;
    assign _5849 = ~ _3679;
    assign _5847 = ~ _2653;
    assign _5846 = g_rx_push_0 & _5786;
    assign _5848 = _5846 & _5847;
    assign _5850 = _5848 & _5849;
    assign _165 = _5850;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_resid_chk_0 <= _1591;
        else
            g_resid_chk_0 <= _165;
    end
    assign _5870 = g_resid_chk_0 ? _5869 : _5861;
    assign _5872 = _2653 ? _1591 : _5870;
    assign _5874 = _3679 ? _1591 : _5872;
    assign _166 = _5874;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1045 <= _1591;
        else
            _1045 <= _166;
    end
    assign _5879 = 6'b111111;
    assign _5878 = _1884[5:0];
    assign _5880 = _5878 == _5879;
    assign _5876 = _1787 == _1599;
    assign _5877 = _1786 & _5876;
    assign _5881 = _5877 & _5880;
    assign _5882 = _5881 ? _1803 : _1033;
    assign _167 = _5882;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1033 <= _1826;
        else
            _1033 <= _167;
    end
    assign _1030 = 8'b11111110;
    assign _1034 = _1022 ? _1033 : _1030;
    assign _5884 = _4602 == _2818;
    assign _5885 = _5884 ? _1803 : _1025;
    assign _5886 = _4600 ? _5885 : _1025;
    assign _168 = _5886;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1025 <= _1828;
        else
            _1025 <= _168;
    end
    assign _1026 = _1025[6:0];
    assign _1027 = { _1026,
                     gnd };
    assign _1022 = _478[7:7];
    assign _1028 = _1022 ? _1025 : _1027;
    assign _1029 = f_rx_sr ^ _1028;
    assign _1035 = _1029 & _1034;
    assign f_match_a = _1035 == _1828;
    assign _1018 = _1004[7:7];
    assign _1016 = _1004[6:6];
    assign _1014 = _1004[5:5];
    assign _1012 = _1004[4:4];
    assign _1010 = _1004[3:3];
    assign _1008 = _1004[2:2];
    assign _1006 = _1004[1:1];
    assign _5901 = f_w_rx_op == _1820;
    assign _5899 = f_w_rx_op == _1819;
    assign _5902 = _5899 | _5901;
    assign _5903 = _1734 & _5902;
    assign _5979 = _5903 ? _5978 : _1828;
    assign _5981 = _5897 ? _1828 : _5979;
    assign _169 = _5981;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1004 <= _1828;
        else
            _1004 <= _169;
    end
    assign _1005 = _1004[0:0];
    assign _1007 = _1005 ^ _1006;
    assign _1009 = _1007 ^ _1008;
    assign _1011 = _1009 ^ _1010;
    assign _1013 = _1011 ^ _1012;
    assign _1015 = _1013 ^ _1014;
    assign _1017 = _1015 ^ _1016;
    assign _1019 = _1017 ^ _1018;
    assign _5893 = f_w_rx_pin[1:1];
    assign _5892 = f_w_rx_op == _3758;
    assign _5894 = _5892 & _5893;
    assign _5889 = f_w_rx_pin[2:2];
    assign _5888 = f_w_rx_op == _3725;
    assign _5890 = _5888 & _5889;
    assign _5895 = _5890 | _5894;
    assign _5896 = _1734 & _5895;
    assign _5897 = _3530 | _5896;
    assign _5983 = _5897 ? _1591 : _1020;
    assign _170 = _5983;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1001 <= _1591;
        else
            _1001 <= _170;
    end
    assign _1020 = _1001 ^ _1019;
    assign _997 = f_rx_sr[7:7];
    assign _995 = f_rx_sr[6:6];
    assign _993 = f_rx_sr[5:5];
    assign _991 = f_rx_sr[4:4];
    assign _989 = f_rx_sr[3:3];
    assign _987 = f_rx_sr[2:2];
    assign _985 = f_rx_sr[1:1];
    assign _984 = f_rx_sr[0:0];
    assign _986 = _984 ^ _985;
    assign _988 = _986 ^ _987;
    assign _990 = _988 ^ _989;
    assign _992 = _990 ^ _991;
    assign _994 = _992 ^ _993;
    assign _996 = _994 ^ _995;
    assign _998 = _996 ^ _997;
    assign _983 = _478[3:3];
    assign f_flag6 = _983 ? _1020 : _998;
    assign _6022 = f_rx_used + _5756;
    assign _6020 = f_rx_used - _5756;
    assign _6023 = _3218 ? _6022 : _6020;
    assign _6016 = f_rx_rc - _5756;
    assign _6017 = _3237 ? _6016 : f_rx_rc;
    assign _6012 = ~ _251;
    assign _6005 = ~ f_eng_push;
    assign _6006 = _5655 & _6005;
    assign _5994 = _5655 & f_eng_push;
    assign _5993 = _5992 | _5655;
    assign _5995 = _4562 ? _5994 : _5993;
    assign _5988 = ~ _4562;
    assign _5989 = _5988 & _5655;
    assign _5996 = f_eng_wait ? _5995 : _5989;
    assign _5985 = ~ f_eng_push;
    assign _5984 = ~ f_eng_wait;
    assign _5986 = _5984 & _5985;
    assign _5987 = _251 | _5986;
    assign _5998 = _5987 ? _1591 : _5996;
    assign _171 = _5998;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5992 <= _1591;
        else
            _5992 <= _171;
    end
    assign _6007 = _5992 | _6006;
    assign _6004 = f_eng_wait & _4562;
    assign _6008 = _6004 & _6007;
    assign _6001 = ~ f_eng_push;
    assign _6002 = _6001 | _4562;
    assign _5651 = f_w_rx_pin[1:1];
    assign _5649 = ~ f_entry_now;
    assign _5650 = _4540 & _5649;
    assign _5652 = _5650 & _5651;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5655 <= _1591;
        else
            _5655 <= _5652;
    end
    assign _5999 = ~ f_eng_wait;
    assign _6000 = _5999 & _5655;
    assign _6003 = _6000 & _6002;
    assign _6009 = _6003 | _6008;
    assign _172 = _6009;
    assign _6013 = _172 & _6012;
    assign _6011 = ~ _6010;
    assign _6014 = _6011 | _6013;
    assign _6025 = _6014 ? _6024 : _6017;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6028 <= _3160;
        else
            _6028 <= _6025;
    end
    assign f_rx_rc = _6028;
    assign _3235 = f_rx_rc == _3160;
    assign _3236 = ~ _3235;
    assign _6030 = _1787 == _3487;
    assign _5025 = _1774 & _1779;
    assign _5026 = _5025 & _1784;
    assign _6031 = _5026 & _6030;
    assign _6034 = _6031 ? _3796 : _1591;
    assign _174 = _6034;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3233 <= _1591;
        else
            _3233 <= _174;
    end
    assign _3237 = _3233 & _3236;
    assign _3217 = ~ _251;
    assign _3215 = ~ _982;
    assign _6041 = ~ _6040;
    assign _6037 = f_eng_wait | f_eng_push;
    assign _6035 = _4496 | _4499;
    assign _6036 = _4463 | _6035;
    assign _6038 = _6036 | _6037;
    assign _6042 = _6038 & _6041;
    assign f_rx_push = _6042;
    assign _3216 = f_rx_push & _3215;
    assign _3218 = _3216 & _3217;
    assign _6018 = _3218 ^ _3237;
    assign _6024 = _6018 ? _6023 : f_rx_used;
    assign _6043 = _251 ? _6017 : _6024;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6046 <= _3160;
        else
            _6046 <= _6043;
    end
    assign f_rx_used = _6046;
    assign _982 = f_rx_used == _3753;
    assign _978 = f_rx_sr[0:0];
    assign _6066 = f_tx_sr[7:1];
    assign _6067 = { vdd,
                     _6066 };
    assign _6062 = f_tx_sr[7:4];
    assign _6063 = { _2767,
                     _6062 };
    assign _6059 = f_tx_sr[7:2];
    assign _6060 = { _3758,
                     _6059 };
    assign _6056 = f_tx_sr[7:1];
    assign _6057 = { vdd,
                     _6056 };
    assign _3594 = f_w_rx_pin[1:0];
    assign _3587 = f_w_rx_op == _3725;
    assign _3595 = _3587 ? _3594 : _3725;
    always @* begin
        case (_3595)
        0:
            _6065 = _6057;
        1:
            _6065 = _6060;
        2:
            _6065 = _6063;
        default:
            _6065 = _1826;
        endcase
    end
    assign _6068 = f_entry_now ? _6067 : _6065;
    assign _6054 = _5468[7:7];
    assign _6053 = _5468[6:6];
    assign _6052 = _5468[5:5];
    assign _6051 = _5468[4:4];
    assign _6050 = _5468[3:3];
    assign _6049 = _5468[2:2];
    assign _6048 = _5468[1:1];
    assign _6047 = _5468[0:0];
    assign _6055 = { _6047,
                     _6048,
                     _6049,
                     _6050,
                     _6051,
                     _6052,
                     _6053,
                     _6054 };
    assign _5468 = f_tx_empty ? _1826 : _5466;
    always @* begin
        case (f_a_tx_op)
        0:
            _6069 = f_tx_sr;
        1:
            _6069 = _5468;
        2:
            _6069 = _6055;
        default:
            _6069 = _6068;
        endcase
    end
    assign _6070 = f_act_en ? _6069 : f_tx_sr;
    assign _177 = _6070;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tx_sr <= _1828;
        else
            f_tx_sr <= _177;
    end
    assign _974 = f_tx_sr[0:0];
    assign _6071 = 8'b00001000;
    assign _6075 = _4602 == _2767;
    assign _6076 = _6075 ? _1803 : _6073;
    assign _6077 = _4600 ? _6076 : _6073;
    assign _178 = _6077;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6073 <= _6071;
        else
            _6073 <= _178;
    end
    assign _6098 = _968 + _3596;
    assign _6082 = _4602 == _2773;
    assign _6083 = _6082 ? _1803 : _6080;
    assign _6084 = _4600 ? _6083 : _6080;
    assign _179 = _6084;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6080 <= _5551;
        else
            _6080 <= _179;
    end
    assign _6096 = _1737[7:7];
    assign _6099 = _6096 ? _6098 : _6080;
    assign _6095 = _968 - _3596;
    assign _6091 = _624[30:29];
    assign _6090 = _584[30:29];
    assign _6092 = _610 ? _6091 : _6090;
    assign _6088 = _1170[99:98];
    assign _6087 = _1164[99:98];
    assign _6086 = _1158[99:98];
    assign _6085 = _503[99:98];
    always @* begin
        case (f_winner)
        0:
            _6089 = _6085;
        1:
            _6089 = _6086;
        2:
            _6089 = _6087;
        default:
            _6089 = _6088;
        endcase
    end
    assign _6093 = f_entry_now ? _6092 : _6089;
    always @* begin
        case (_6093)
        0:
            _6100 = _968;
        1:
            _6100 = _6095;
        2:
            _6100 = _6099;
        default:
            _6100 = _6073;
        endcase
    end
    assign _6101 = f_act_en ? _6100 : _968;
    assign _180 = _6101;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _968 <= _1828;
        else
            _968 <= _180;
    end
    assign _970 = _968 == _1828;
    assign f_tx_head_mark = _5465[8:8];
    assign _6108 = ~ f_tx_empty;
    assign _6110 = _6108 & f_tx_head_mark;
    assign _6105 = f_a_tx_op == _1820;
    assign _6103 = f_a_tx_op == _1819;
    assign _6106 = _6103 | _6105;
    assign _6107 = f_act_en & _6106;
    assign _6111 = _6107 ? _6110 : f_tx_last;
    assign _181 = _6111;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tx_last <= _1591;
        else
            f_tx_last <= _181;
    end
    assign _1301 = _1158[62:62];
    assign _1300 = _1298 == _2843;
    assign _1302 = _1300 & _1301;
    assign _1303 = _1302 & f_tx_last;
    assign _1304 = ~ _1303;
    assign _1298 = _1158[61:58];
    always @* begin
        case (_1298)
        0:
            _1305 = _1304;
        1:
            _1305 = _970;
        2:
            _1305 = _974;
        3:
            _1305 = _978;
        4:
            _1305 = f_tx_empty;
        5:
            _1305 = _982;
        6:
            _1305 = f_flag6;
        7:
            _1305 = f_match_a;
        8:
            _1305 = _1042;
        9:
            _1305 = _1045;
        10:
            _1305 = _1048;
        11:
            _1305 = _1051;
        12:
            _1305 = _1056;
        13:
            _1305 = f_flag13;
        14:
            _1305 = _1082;
        default:
            _1305 = f_flag15;
        endcase
    end
    assign _1306 = _1305 ^ _1301;
    assign _1293 = _1158[57:42];
    assign _1295 = _1293 == _1588;
    assign _1283 = f_shadow1[105:90];
    assign _1281 = _399[105:90];
    assign _1280 = _498[105:90];
    assign _1278 = f_beat_r == _3469;
    assign _1279 = f_in_fetch & _1278;
    assign _1282 = _1279 ? _1281 : _1280;
    assign _1284 = _552 ? _1283 : _1282;
    assign _1285 = { gnd,
                     _1284 };
    assign _1286 = _1285 + _1266;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1289 <= _1672;
        else
            _1289 <= _1286;
    end
    assign _1290 = _1289 < _1206;
    assign _1291 = ~ _1290;
    assign _1273 = _1158[41:26];
    assign _1275 = _1273 == _1717;
    assign _1266 = { _1649,
                     _1265 };
    assign _1216 = f_shadow1[89:74];
    assign _1211 = _399[89:74];
    assign _1210 = _498[89:74];
    assign _1208 = f_beat_r == _3469;
    assign _1209 = f_in_fetch & _1208;
    assign _1212 = _1209 ? _1211 : _1210;
    assign _1217 = _552 ? _1216 : _1212;
    assign _1218 = { gnd,
                     _1217 };
    assign _1267 = _1218 + _1266;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1270 <= _1672;
        else
            _1270 <= _1267;
    end
    assign _1206 = { gnd,
                     _1203 };
    assign _1271 = _1206 < _1270;
    assign _1272 = ~ _1271;
    assign _1276 = _1272 | _1275;
    assign _1292 = _1276 & _1291;
    assign _6143 = { _1606,
                     _6142 };
    assign _6136 = _589 & f_tick;
    assign _6137 = { _8419,
                     _6136 };
    assign _6133 = _539 + _8416;
    assign _6129 = _539 == _1588;
    assign _6130 = ~ _6129;
    assign _6131 = f_tick & _6130;
    assign _6134 = _6131 ? _6133 : _539;
    assign _6126 = f_ent_rst[2:2];
    assign _6127 = f_pre_fix & _6126;
    assign _6138 = _6127 ? _6137 : _6134;
    assign _6121 = f_a_rst[2:2];
    assign _6122 = f_act_en & _6121;
    assign _6144 = _6122 ? _6143 : _6138;
    assign _6146 = _3530 ? _1717 : _6144;
    assign _182 = _6146;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _539 <= _1717;
        else
            _539 <= _182;
    end
    assign _1567 = _1537[0:0];
    assign _1569 = _1567 ? _916 : _1599;
    assign _1564 = _1537[1:1];
    assign _1566 = _1564 ? _882 : _1599;
    assign _1570 = _1566 < _1569;
    assign _1571 = _1570 ? _1569 : _1566;
    assign _1559 = _1537[2:2];
    assign _1561 = _1559 ? _846 : _1599;
    assign _1556 = _1537[3:3];
    assign _1558 = _1556 ? _812 : _1599;
    assign _1562 = _1558 < _1561;
    assign _1563 = _1562 ? _1561 : _1558;
    assign _1572 = _1563 < _1571;
    assign _1573 = _1572 ? _1571 : _1563;
    assign _1549 = _1537[4:4];
    assign _1551 = _1549 ? _774 : _1599;
    assign _1546 = _1537[5:5];
    assign _1548 = _1546 ? _740 : _1599;
    assign _1552 = _1548 < _1551;
    assign _1553 = _1552 ? _1551 : _1548;
    assign _1541 = _1537[6:6];
    assign _1543 = _1541 ? _704 : _1599;
    assign _6147 = f_pf_got[1:0];
    assign _6149 = _6147 == _3758;
    assign _6150 = f_pf_infl & _6149;
    assign _6151 = _6150 ? _399 : f_shadow3;
    assign _183 = _6151;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_shadow3 <= _1906;
        else
            f_shadow3 <= _183;
    end
    assign _1535 = f_pf_infl ? _399 : f_shadow3;
    assign _1536 = _1535[39:32];
    assign _1530 = _399[39:32];
    assign _1529 = _492[39:32];
    assign _1527 = f_beat_r == _3481;
    assign _1528 = f_in_fetch & _1527;
    assign _1531 = _1528 ? _1530 : _1529;
    assign _1537 = _552 ? _1536 : _1531;
    assign _1538 = _1537[7:7];
    assign _1540 = _1538 ? _670 : _1599;
    assign _1544 = _1540 < _1543;
    assign _1545 = _1544 ? _1543 : _1540;
    assign _1554 = _1545 < _1553;
    assign _1555 = _1554 ? _1553 : _1545;
    assign _1574 = _1555 < _1573;
    assign _1575 = _1574 ? _1573 : _1555;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage3 <= _1599;
        else
            f_adjage3 <= _1575;
    end
    assign _1423 = _1393[0:0];
    assign _1425 = _1423 ? _916 : _1599;
    assign _1420 = _1393[1:1];
    assign _1422 = _1420 ? _882 : _1599;
    assign _1426 = _1422 < _1425;
    assign _1427 = _1426 ? _1425 : _1422;
    assign _1415 = _1393[2:2];
    assign _1417 = _1415 ? _846 : _1599;
    assign _1412 = _1393[3:3];
    assign _1414 = _1412 ? _812 : _1599;
    assign _1418 = _1414 < _1417;
    assign _1419 = _1418 ? _1417 : _1414;
    assign _1428 = _1419 < _1427;
    assign _1429 = _1428 ? _1427 : _1419;
    assign _1405 = _1393[4:4];
    assign _1407 = _1405 ? _774 : _1599;
    assign _1402 = _1393[5:5];
    assign _1404 = _1402 ? _740 : _1599;
    assign _1408 = _1404 < _1407;
    assign _1409 = _1408 ? _1407 : _1404;
    assign _1397 = _1393[6:6];
    assign _1399 = _1397 ? _704 : _1599;
    assign _1392 = f_shadow2[55:48];
    assign _1390 = _399[55:48];
    assign _6152 = f_pf_got[1:0];
    assign _6154 = _6152 == _1820;
    assign _6155 = f_pf_infl & _6154;
    assign _6156 = _6155 ? _399 : f_shadow2;
    assign _184 = _6156;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_shadow2 <= _1906;
        else
            f_shadow2 <= _184;
    end
    assign _6159 = f_beat_r == _3475;
    assign _6160 = _6159 ? _399 : _495;
    assign _6161 = _552 ? f_shadow2 : _6160;
    assign _6157 = _436 == _1819;
    assign _6162 = _6157 ? _6161 : _495;
    assign _185 = _6162;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _495 <= _1906;
        else
            _495 <= _185;
    end
    assign _1389 = _495[55:48];
    assign _1387 = f_beat_r == _3475;
    assign _1388 = f_in_fetch & _1387;
    assign _1391 = _1388 ? _1390 : _1389;
    assign _1393 = _552 ? _1392 : _1391;
    assign _1394 = _1393[7:7];
    assign _1396 = _1394 ? _670 : _1599;
    assign _1400 = _1396 < _1399;
    assign _1401 = _1400 ? _1399 : _1396;
    assign _1410 = _1401 < _1409;
    assign _1411 = _1410 ? _1409 : _1401;
    assign _1430 = _1411 < _1429;
    assign _1431 = _1430 ? _1429 : _1411;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage2 <= _1599;
        else
            f_adjage2 <= _1431;
    end
    assign _1257 = _1227[0:0];
    assign _1259 = _1257 ? _916 : _1599;
    assign _1254 = _1227[1:1];
    assign _1256 = _1254 ? _882 : _1599;
    assign _1260 = _1256 < _1259;
    assign _1261 = _1260 ? _1259 : _1256;
    assign _1249 = _1227[2:2];
    assign _1251 = _1249 ? _846 : _1599;
    assign _1246 = _1227[3:3];
    assign _1248 = _1246 ? _812 : _1599;
    assign _1252 = _1248 < _1251;
    assign _1253 = _1252 ? _1251 : _1248;
    assign _1262 = _1253 < _1261;
    assign _1263 = _1262 ? _1261 : _1253;
    assign _1239 = _1227[4:4];
    assign _1241 = _1239 ? _774 : _1599;
    assign _1236 = _1227[5:5];
    assign _1238 = _1236 ? _740 : _1599;
    assign _1242 = _1238 < _1241;
    assign _1243 = _1242 ? _1241 : _1238;
    assign _1231 = _1227[6:6];
    assign _1233 = _1231 ? _704 : _1599;
    assign _1226 = f_shadow1[71:64];
    assign _1224 = _399[71:64];
    assign _6163 = f_pf_got[1:0];
    assign _6165 = _6163 == _1819;
    assign _6166 = f_pf_infl & _6165;
    assign _6167 = _6166 ? _399 : f_shadow1;
    assign _186 = _6167;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_shadow1 <= _1906;
        else
            f_shadow1 <= _186;
    end
    assign _6170 = f_beat_r == _3469;
    assign _6171 = _6170 ? _399 : _498;
    assign _6172 = _552 ? f_shadow1 : _6171;
    assign _6168 = _436 == _1819;
    assign _6173 = _6168 ? _6172 : _498;
    assign _187 = _6173;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _498 <= _1906;
        else
            _498 <= _187;
    end
    assign _1223 = _498[71:64];
    assign _1221 = f_beat_r == _3469;
    assign _1222 = f_in_fetch & _1221;
    assign _1225 = _1222 ? _1224 : _1223;
    assign _1227 = _552 ? _1226 : _1225;
    assign _1228 = _1227[7:7];
    assign _1230 = _1228 ? _670 : _1599;
    assign _1234 = _1230 < _1233;
    assign _1235 = _1234 ? _1233 : _1230;
    assign _1244 = _1235 < _1243;
    assign _1245 = _1244 ? _1243 : _1235;
    assign _1264 = _1245 < _1263;
    assign _1265 = _1264 ? _1263 : _1245;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage1 <= _1599;
        else
            f_adjage1 <= _1265;
    end
    assign _913 = _589 & f_tick;
    assign _914 = { _3725,
                    _913 };
    assign _910 = { _3725,
                    f_tick };
    assign _907 = f_tage0 + _3463;
    assign _6175 = _436 == _1820;
    assign _6177 = _6175 ? _1599 : f_tage0;
    assign _6174 = _436 == _1819;
    assign _6178 = _6174 ? _915 : _6177;
    assign _188 = _6178;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage0 <= _1599;
        else
            f_tage0 <= _188;
    end
    assign _902 = f_tage0 == _3499;
    assign _903 = ~ _902;
    assign _897 = f_changed[0:0];
    assign _904 = _897 & _903;
    assign _905 = _904 & f_tick;
    assign _908 = _905 ? _907 : f_tage0;
    assign _894 = f_changed[0:0];
    assign _895 = ~ _894;
    assign _893 = f_chg_now[0:0];
    assign _896 = _893 & _895;
    assign _911 = _896 ? _910 : _908;
    assign _890 = f_changed[0:0];
    assign _889 = f_chg_now[0:0];
    assign _891 = _889 | _890;
    assign _892 = f_pre_fix & _891;
    assign _915 = _892 ? _914 : _911;
    assign _886 = f_changed_all[0:0];
    assign _887 = f_in_fetch & _886;
    assign _916 = _887 ? _915 : _1599;
    assign _884 = _573[0:0];
    assign _917 = _884 ? _916 : _1599;
    assign _879 = _589 & f_tick;
    assign _880 = { _3725,
                    _879 };
    assign _876 = { _3725,
                    f_tick };
    assign _873 = f_tage1 + _3463;
    assign _6180 = _436 == _1820;
    assign _6182 = _6180 ? _1599 : f_tage1;
    assign _6179 = _436 == _1819;
    assign _6183 = _6179 ? _881 : _6182;
    assign _189 = _6183;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage1 <= _1599;
        else
            f_tage1 <= _189;
    end
    assign _868 = f_tage1 == _3499;
    assign _869 = ~ _868;
    assign _863 = f_changed[1:1];
    assign _870 = _863 & _869;
    assign _871 = _870 & f_tick;
    assign _874 = _871 ? _873 : f_tage1;
    assign _860 = f_changed[1:1];
    assign _861 = ~ _860;
    assign _859 = f_chg_now[1:1];
    assign _862 = _859 & _861;
    assign _877 = _862 ? _876 : _874;
    assign _856 = f_changed[1:1];
    assign _855 = f_chg_now[1:1];
    assign _857 = _855 | _856;
    assign _858 = f_pre_fix & _857;
    assign _881 = _858 ? _880 : _877;
    assign _852 = f_changed_all[1:1];
    assign _853 = f_in_fetch & _852;
    assign _882 = _853 ? _881 : _1599;
    assign _850 = _573[1:1];
    assign _883 = _850 ? _882 : _1599;
    assign _918 = _883 < _917;
    assign _919 = _918 ? _917 : _883;
    assign _843 = _589 & f_tick;
    assign _844 = { _3725,
                    _843 };
    assign _840 = { _3725,
                    f_tick };
    assign _837 = f_tage2 + _3463;
    assign _6185 = _436 == _1820;
    assign _6187 = _6185 ? _1599 : f_tage2;
    assign _6184 = _436 == _1819;
    assign _6188 = _6184 ? _845 : _6187;
    assign _190 = _6188;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage2 <= _1599;
        else
            f_tage2 <= _190;
    end
    assign _832 = f_tage2 == _3499;
    assign _833 = ~ _832;
    assign _827 = f_changed[2:2];
    assign _834 = _827 & _833;
    assign _835 = _834 & f_tick;
    assign _838 = _835 ? _837 : f_tage2;
    assign _824 = f_changed[2:2];
    assign _825 = ~ _824;
    assign _823 = f_chg_now[2:2];
    assign _826 = _823 & _825;
    assign _841 = _826 ? _840 : _838;
    assign _820 = f_changed[2:2];
    assign _819 = f_chg_now[2:2];
    assign _821 = _819 | _820;
    assign _822 = f_pre_fix & _821;
    assign _845 = _822 ? _844 : _841;
    assign _816 = f_changed_all[2:2];
    assign _817 = f_in_fetch & _816;
    assign _846 = _817 ? _845 : _1599;
    assign _814 = _573[2:2];
    assign _847 = _814 ? _846 : _1599;
    assign _809 = _589 & f_tick;
    assign _810 = { _3725,
                    _809 };
    assign _806 = { _3725,
                    f_tick };
    assign _803 = f_tage3 + _3463;
    assign _6190 = _436 == _1820;
    assign _6192 = _6190 ? _1599 : f_tage3;
    assign _6189 = _436 == _1819;
    assign _6193 = _6189 ? _811 : _6192;
    assign _191 = _6193;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage3 <= _1599;
        else
            f_tage3 <= _191;
    end
    assign _798 = f_tage3 == _3499;
    assign _799 = ~ _798;
    assign _793 = f_changed[3:3];
    assign _800 = _793 & _799;
    assign _801 = _800 & f_tick;
    assign _804 = _801 ? _803 : f_tage3;
    assign _790 = f_changed[3:3];
    assign _791 = ~ _790;
    assign _789 = f_chg_now[3:3];
    assign _792 = _789 & _791;
    assign _807 = _792 ? _806 : _804;
    assign _786 = f_changed[3:3];
    assign _785 = f_chg_now[3:3];
    assign _787 = _785 | _786;
    assign _788 = f_pre_fix & _787;
    assign _811 = _788 ? _810 : _807;
    assign _782 = f_changed_all[3:3];
    assign _783 = f_in_fetch & _782;
    assign _812 = _783 ? _811 : _1599;
    assign _780 = _573[3:3];
    assign _813 = _780 ? _812 : _1599;
    assign _848 = _813 < _847;
    assign _849 = _848 ? _847 : _813;
    assign _920 = _849 < _919;
    assign _921 = _920 ? _919 : _849;
    assign _771 = _589 & f_tick;
    assign _772 = { _3725,
                    _771 };
    assign _768 = { _3725,
                    f_tick };
    assign _765 = f_tage4 + _3463;
    assign _6195 = _436 == _1820;
    assign _6197 = _6195 ? _1599 : f_tage4;
    assign _6194 = _436 == _1819;
    assign _6198 = _6194 ? _773 : _6197;
    assign _192 = _6198;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage4 <= _1599;
        else
            f_tage4 <= _192;
    end
    assign _760 = f_tage4 == _3499;
    assign _761 = ~ _760;
    assign _755 = f_changed[4:4];
    assign _762 = _755 & _761;
    assign _763 = _762 & f_tick;
    assign _766 = _763 ? _765 : f_tage4;
    assign _752 = f_changed[4:4];
    assign _753 = ~ _752;
    assign _751 = f_chg_now[4:4];
    assign _754 = _751 & _753;
    assign _769 = _754 ? _768 : _766;
    assign _748 = f_changed[4:4];
    assign _747 = f_chg_now[4:4];
    assign _749 = _747 | _748;
    assign _750 = f_pre_fix & _749;
    assign _773 = _750 ? _772 : _769;
    assign _744 = f_changed_all[4:4];
    assign _745 = f_in_fetch & _744;
    assign _774 = _745 ? _773 : _1599;
    assign _742 = _573[4:4];
    assign _775 = _742 ? _774 : _1599;
    assign _737 = _589 & f_tick;
    assign _738 = { _3725,
                    _737 };
    assign _734 = { _3725,
                    f_tick };
    assign _731 = f_tage5 + _3463;
    assign _6200 = _436 == _1820;
    assign _6202 = _6200 ? _1599 : f_tage5;
    assign _6199 = _436 == _1819;
    assign _6203 = _6199 ? _739 : _6202;
    assign _193 = _6203;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage5 <= _1599;
        else
            f_tage5 <= _193;
    end
    assign _726 = f_tage5 == _3499;
    assign _727 = ~ _726;
    assign _721 = f_changed[5:5];
    assign _728 = _721 & _727;
    assign _729 = _728 & f_tick;
    assign _732 = _729 ? _731 : f_tage5;
    assign _718 = f_changed[5:5];
    assign _719 = ~ _718;
    assign _717 = f_chg_now[5:5];
    assign _720 = _717 & _719;
    assign _735 = _720 ? _734 : _732;
    assign _714 = f_changed[5:5];
    assign _713 = f_chg_now[5:5];
    assign _715 = _713 | _714;
    assign _716 = f_pre_fix & _715;
    assign _739 = _716 ? _738 : _735;
    assign _710 = f_changed_all[5:5];
    assign _711 = f_in_fetch & _710;
    assign _740 = _711 ? _739 : _1599;
    assign _708 = _573[5:5];
    assign _741 = _708 ? _740 : _1599;
    assign _776 = _741 < _775;
    assign _777 = _776 ? _775 : _741;
    assign _701 = _589 & f_tick;
    assign _702 = { _3725,
                    _701 };
    assign _698 = { _3725,
                    f_tick };
    assign _695 = f_tage6 + _3463;
    assign _6205 = _436 == _1820;
    assign _6207 = _6205 ? _1599 : f_tage6;
    assign _6204 = _436 == _1819;
    assign _6208 = _6204 ? _703 : _6207;
    assign _194 = _6208;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage6 <= _1599;
        else
            f_tage6 <= _194;
    end
    assign _690 = f_tage6 == _3499;
    assign _691 = ~ _690;
    assign _685 = f_changed[6:6];
    assign _692 = _685 & _691;
    assign _693 = _692 & f_tick;
    assign _696 = _693 ? _695 : f_tage6;
    assign _682 = f_changed[6:6];
    assign _683 = ~ _682;
    assign _681 = f_chg_now[6:6];
    assign _684 = _681 & _683;
    assign _699 = _684 ? _698 : _696;
    assign _678 = f_changed[6:6];
    assign _677 = f_chg_now[6:6];
    assign _679 = _677 | _678;
    assign _680 = f_pre_fix & _679;
    assign _703 = _680 ? _702 : _699;
    assign _674 = f_changed_all[6:6];
    assign _675 = f_in_fetch & _674;
    assign _704 = _675 ? _703 : _1599;
    assign _672 = _573[6:6];
    assign _705 = _672 ? _704 : _1599;
    assign _667 = _589 & f_tick;
    assign _668 = { _3725,
                    _667 };
    assign _664 = { _3725,
                    f_tick };
    assign _661 = f_tage7 + _3463;
    assign _6210 = _436 == _1820;
    assign _6212 = _6210 ? _1599 : f_tage7;
    assign _6209 = _436 == _1819;
    assign _6213 = _6209 ? _669 : _6212;
    assign _195 = _6213;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage7 <= _1599;
        else
            f_tage7 <= _195;
    end
    assign _644 = f_tage7 == _3499;
    assign _645 = ~ _644;
    assign _639 = f_changed[7:7];
    assign _646 = _639 & _645;
    assign _659 = _646 & f_tick;
    assign _662 = _659 ? _661 : f_tage7;
    assign _636 = f_changed[7:7];
    assign _637 = ~ _636;
    assign _635 = f_chg_now[7:7];
    assign _638 = _635 & _637;
    assign _665 = _638 ? _664 : _662;
    assign _632 = f_changed[7:7];
    assign _631 = f_chg_now[7:7];
    assign _633 = _631 | _632;
    assign _634 = f_pre_fix & _633;
    assign _669 = _634 ? _668 : _665;
    assign _576 = f_changed_all[7:7];
    assign _577 = f_in_fetch & _576;
    assign _670 = _577 ? _669 : _1599;
    assign _572 = f_shadow0[87:80];
    assign _570 = _399[87:80];
    assign _6220 = f_shadow0[63:0];
    assign _6219 = _501[63:0];
    assign _6221 = _622 ? _6220 : _6219;
    assign _6218 = f_shadow0[127:64];
    assign _6222 = { _6218,
                     _6221 };
    assign _6216 = f_beat_r == _3463;
    assign _6217 = _6216 ? _399 : _501;
    assign _6223 = _552 ? _6222 : _6217;
    assign _6214 = _436 == _1819;
    assign _6224 = _6214 ? _6223 : _501;
    assign _196 = _6224;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _501 <= _1906;
        else
            _501 <= _196;
    end
    assign _569 = _501[87:80];
    assign _567 = f_beat_r == _3463;
    assign _568 = f_in_fetch & _567;
    assign _571 = _568 ? _570 : _569;
    assign _573 = _552 ? _572 : _571;
    assign _574 = _573[7:7];
    assign _671 = _574 ? _670 : _1599;
    assign _706 = _671 < _705;
    assign _707 = _706 ? _705 : _671;
    assign _778 = _707 < _777;
    assign _779 = _778 ? _777 : _707;
    assign _922 = _779 < _921;
    assign _923 = _922 ? _921 : _779;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage0 <= _1599;
        else
            f_adjage0 <= _923;
    end
    always @* begin
        case (f_winner)
        0:
            _6140 = f_adjage0;
        1:
            _6140 = f_adjage1;
        2:
            _6140 = f_adjage2;
        default:
            _6140 = f_adjage3;
        endcase
    end
    assign _6142 = f_entry_now ? _1599 : _6140;
    assign _8361 = { _1606,
                     _6142 };
    assign _8357 = _589 & f_tick;
    assign _8358 = { _8419,
                     _8357 };
    assign _8354 = _536 + _8416;
    assign _8350 = _536 == _1588;
    assign _8351 = ~ _8350;
    assign _656 = 9'b111111111;
    assign _657 = _649 == _656;
    assign _653 = _649[5:0];
    assign _655 = _653 == _5879;
    assign _648 = 9'b000000000;
    assign _6225 = 9'b000000001;
    assign _6226 = _649 + _6225;
    assign _6228 = _3530 ? _648 : _6226;
    assign _197 = _6228;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _649 <= _648;
        else
            _649 <= _197;
    end
    assign _650 = _649[2:0];
    assign _652 = _650 == _3499;
    always @* begin
        case (_585)
        0:
            f_tick = vdd;
        1:
            f_tick = _652;
        2:
            f_tick = _655;
        default:
            f_tick = _657;
        endcase
    end
    assign _8352 = f_tick & _8351;
    assign _8355 = _8352 ? _8354 : _536;
    assign _6230 = _1734 ? _6116 : _1599;
    assign _6231 = f_in_eval ? _6230 : f_ent_rst;
    assign _6233 = _3530 ? _3499 : _6231;
    assign _198 = _6233;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_ent_rst <= _1599;
        else
            f_ent_rst <= _198;
    end
    assign _8347 = f_ent_rst[1:1];
    assign _625 = _624[63:62];
    assign _627 = _625 == _3725;
    assign _628 = ~ _627;
    assign _623 = _579 & _622;
    assign _629 = _623 & _628;
    assign _585 = _584[63:62];
    assign _587 = _585 == _3725;
    assign _588 = ~ _587;
    assign _582 = f_beat_r == _3469;
    assign _579 = _478[4:4];
    assign _580 = _579 & f_in_fetch;
    assign _583 = _580 & _582;
    assign _589 = _583 & _588;
    assign f_pre_fix = _589 | _629;
    assign _8348 = f_pre_fix & _8347;
    assign _8359 = _8348 ? _8358 : _8355;
    assign _6239 = f_pf_got + _3463;
    assign _6240 = f_pf_infl ? _6239 : f_pf_got;
    assign _6242 = _5131 ? _1599 : _6240;
    assign _6243 = _6237 ? _1599 : _6242;
    assign _199 = _6243;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pf_got <= _1599;
        else
            f_pf_got <= _199;
    end
    assign _8340 = f_pf_got[1:0];
    assign _8342 = _8340 == _3725;
    assign _8329 = _610 & f_fetch_rd;
    assign _2927 = f_pf_n[2:2];
    assign _2928 = ~ _2927;
    assign _2922 = ~ _2912;
    assign _2919 = f_pkt_tx_req1 | _2900;
    assign _2920 = ~ _2919;
    assign _2916 = f_pkt_tx_req0 | _2874;
    assign _2917 = ~ _2916;
    assign _8325 = f_pkt_gh & _6583;
    assign _8323 = f_pkt_g1 & _2900;
    assign _2870 = ~ _2869;
    assign _2865 = ~ _2864;
    assign _6253 = _6251 ? _3796 : _2858;
    assign _6255 = _6249 ? _1591 : _6253;
    assign _200 = _6255;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2858 <= _1591;
        else
            _2858 <= _200;
    end
    assign _2854 = ~ _2374;
    assign _2860 = _2417 | _2370;
    assign _8300 = ~ _1961;
    assign _8301 = _1953 & _8300;
    assign _8302 = _8301 | _2256;
    assign _8305 = _8302 ? _1819 : _1820;
    assign _8293 = ~ _2280;
    assign _8294 = _2272 & _8293;
    assign _8295 = _1056 | _8294;
    assign _8296 = _8295 | _8285;
    assign _8298 = _8296 ? _1820 : _8292;
    assign _8279 = g_run_0 + _3463;
    assign _8276 = g_run_0 + _3463;
    assign _8272 = vdd == g_last_0;
    assign _8270 = g_run_0 == _1599;
    assign _8271 = ~ _8270;
    assign _8273 = _8271 & _8272;
    assign _8277 = _8273 ? _8276 : _3463;
    assign _8268 = _2180 == _1820;
    assign _8280 = _8268 ? _8279 : _8277;
    assign _8281 = _8280 == _2187;
    assign _8262 = g_run_0 + _3463;
    assign _8258 = gnd == g_last_0;
    assign _8256 = g_run_0 == _1599;
    assign _8257 = ~ _8256;
    assign _8259 = _8257 & _8258;
    assign _8263 = _8259 ? _8262 : _3463;
    assign _8254 = _2180 == _1820;
    assign _8265 = _8254 ? _1599 : _8263;
    assign _8266 = _8265 == _2187;
    assign _8282 = _4788 ? _8281 : _8266;
    assign _8283 = _2183 & _8282;
    assign _8284 = ~ _8283;
    assign _8250 = g_left_0 == _5756;
    assign _8248 = g_left_0 == _3160;
    assign _8251 = _5732 ? _8250 : _8248;
    assign _8243 = g_cnt_0 + _8416;
    assign _8244 = _8243 == _2215;
    assign _8241 = g_cnt_0 == _2215;
    assign _8245 = _2217 ? _8244 : _8241;
    assign _8239 = ~ _4797;
    assign _8237 = ~ g_hunt_0;
    assign _8238 = _2176 & _8237;
    assign _8240 = _8238 & _8239;
    assign _8246 = _8240 & _8245;
    assign _8252 = _8246 & _8251;
    assign _8285 = _8252 & _8284;
    assign _8287 = _8285 ? _3758 : _8236;
    assign _8289 = _4797 ? _3725 : _8287;
    assign _8233 = _2280 ? _8231 : _3758;
    assign _8227 = _1996 & _1984;
    assign _8229 = _8227 ? _1820 : g_mode_0;
    assign _8231 = _2258 ? _1820 : _8229;
    assign _8234 = _2272 ? _8233 : _8231;
    assign _8236 = _3633 ? _3725 : _8234;
    assign _2136 = _2130 == _1717;
    assign _2133 = _2049 == _2130;
    assign _2124 = _2010[15:2];
    assign _2125 = { _3725,
                     _2124 };
    assign _2121 = _2010[15:1];
    assign _2122 = { _1591,
                     _2121 };
    assign _2126 = _2122 + _2125;
    assign _2118 = _2010[15:1];
    assign _2119 = { _1591,
                     _2118 };
    assign _2116 = _1953 & _1987;
    assign _2127 = _2116 ? _2126 : _2119;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2130 <= _1717;
        else
            _2130 <= _2127;
    end
    assign _2131 = g_ph_0 == _2130;
    assign _2115 = ~ _2114;
    assign _2132 = _2115 & _2131;
    assign _2134 = _2108 ? _2133 : _2132;
    assign _2137 = _1999 ? _2136 : _2134;
    assign _8179 = ~ _2088;
    assign _8177 = ~ _4777;
    assign _8175 = ~ _1961;
    assign _8176 = _1987 & _8175;
    assign _8178 = _8176 & _8177;
    assign _8180 = _8178 & _8179;
    assign _8173 = ~ _5704;
    assign _8174 = g_hunt_0 & _8173;
    assign _8181 = _8174 & _8180;
    assign _8182 = _2190 ? _8181 : _8172;
    assign _4795 = _4788 == _4794;
    assign _4796 = ~ _4795;
    assign _2187 = _2179[4:2];
    assign _8152 = g_run_0 + _3463;
    assign _8153 = _4788 ? _8152 : _1599;
    assign _8148 = g_run_0 + _3463;
    assign _8144 = _4788 == g_last_0;
    assign _8142 = g_run_0 == _1599;
    assign _8143 = ~ _8142;
    assign _8145 = _8143 & _8144;
    assign _8149 = _8145 ? _8148 : _3463;
    assign _8140 = _2180 == _1820;
    assign _8154 = _8140 ? _8153 : _8149;
    assign _8155 = _4797 ? _8138 : _8154;
    assign _8134 = g_run_0 + _3463;
    assign _8135 = _6526 ? _8134 : _1599;
    assign _8130 = g_run_0 + _3463;
    assign _8126 = _6526 == g_last_0;
    assign _8124 = g_run_0 == _1599;
    assign _8125 = ~ _8124;
    assign _8127 = _8125 & _8126;
    assign _8131 = _8127 ? _8130 : _3463;
    assign _8122 = _2180 == _1820;
    assign _8136 = _8122 ? _8135 : _8131;
    assign _8137 = _2280 ? _8136 : g_run_0;
    assign _2260 = ~ _1953;
    assign _8107 = ~ _2360;
    assign _8100 = _2895 ? _3796 : _2890;
    assign _201 = _2890;
    assign _4664 = ~ _201;
    assign _7735 = _329 + _5756;
    assign _7733 = _329 - _5756;
    assign _7736 = _5271 ? _7735 : _7733;
    assign _4466 = _329 == _3753;
    assign _5270 = ~ _4466;
    assign _5267 = ~ _4464;
    assign _6261 = _6258 ? _3796 : _1591;
    assign _202 = _6261;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4877 <= _1591;
        else
            _4877 <= _202;
    end
    assign _5268 = _4877 & _5267;
    assign _4461 = _2669 & _2374;
    assign _4462 = ~ _4461;
    assign _2708 = ~ g_rx_push_0;
    assign _2702 = g_bitpos + _3463;
    assign _2697 = ~ _2604;
    assign g_tx_bit = _2687 & _2695;
    assign _2698 = g_tx_bit & _2697;
    assign _2699 = _2698 & g_data_left;
    assign _2700 = _2645 | _2699;
    assign _2703 = _2700 ? _2702 : g_bitpos;
    assign _2705 = _2703 == _1599;
    assign _2706 = ~ _2705;
    assign _2664 = ~ _2654;
    assign _2663 = _2662 & _2374;
    assign _2665 = _2663 & _2664;
    assign _2707 = _2665 & _2706;
    assign _2709 = _2707 & _2708;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2712 <= _1591;
        else
            _2712 <= _2709;
    end
    assign _2655 = _2653 & _2654;
    assign _2656 = ~ _2655;
    assign _2650 = g_bitpos == _3499;
    assign _2637 = g_cnt[5:0];
    assign _2642 = _2637 < _2641;
    assign _2643 = ~ _2642;
    assign _2633 = g_cnt[15:6];
    assign _2635 = _2633 == _1603;
    assign _2636 = ~ _2635;
    assign _2644 = _2636 | _2643;
    assign _2610 = ~ g_hunt;
    assign _7722 = ~ _2382;
    assign _7723 = _2374 & _7722;
    assign _7724 = _7723 | _2671;
    assign _7727 = _7724 ? _1819 : _1820;
    assign _7715 = ~ _2695;
    assign _7716 = _2687 & _7715;
    assign _7717 = _1042 | _7716;
    assign _7718 = _7717 | _7707;
    assign _7720 = _7718 ? _1820 : _7714;
    assign _7701 = g_run + _3463;
    assign _7698 = g_run + _3463;
    assign _7694 = vdd == g_last;
    assign _7692 = g_run == _1599;
    assign _7693 = ~ _7692;
    assign _7695 = _7693 & _7694;
    assign _7699 = _7695 ? _7698 : _3463;
    assign _7690 = _2595 == _1820;
    assign _7702 = _7690 ? _7701 : _7699;
    assign _7703 = _7702 == _2602;
    assign _7684 = g_run + _3463;
    assign _7680 = gnd == g_last;
    assign _7678 = g_run == _1599;
    assign _7679 = ~ _7678;
    assign _7681 = _7679 & _7680;
    assign _7685 = _7681 ? _7684 : _3463;
    assign _7676 = _2595 == _1820;
    assign _7687 = _7676 ? _1599 : _7685;
    assign _7688 = _7687 == _2602;
    assign _7704 = _4747 ? _7703 : _7688;
    assign _7705 = _2598 & _7704;
    assign _7706 = ~ _7705;
    assign _7672 = g_left == _5756;
    assign _7670 = g_left == _3160;
    assign _7673 = _5830 ? _7672 : _7670;
    assign _7665 = g_cnt + _8416;
    assign _7666 = _7665 == _2630;
    assign _7663 = g_cnt == _2630;
    assign _7667 = _2632 ? _7666 : _7663;
    assign _7661 = ~ _4756;
    assign _7659 = ~ g_hunt;
    assign _7660 = _2591 & _7659;
    assign _7662 = _7660 & _7661;
    assign _7668 = _7662 & _7667;
    assign _7674 = _7668 & _7673;
    assign _7707 = _7674 & _7706;
    assign _7709 = _7707 ? _3758 : _7658;
    assign _7711 = _4756 ? _3725 : _7709;
    assign _7655 = _2695 ? _7653 : _3758;
    assign _7649 = _2417 & _2405;
    assign _7651 = _7649 ? _1820 : g_mode;
    assign _7653 = _2673 ? _1820 : _7651;
    assign _7656 = _2687 ? _7655 : _7653;
    assign _6293 = _2695 ? _6292 : _6264;
    assign _6294 = _2687 ? _6293 : _6264;
    assign _203 = _6294;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6264 <= _1591;
        else
            _6264 <= _203;
    end
    assign _6306 = ~ _6292;
    assign _6304 = ~ f_lane0_out;
    assign _6305 = _6292 ? f_lane0_out : _6304;
    always @* begin
        case (_2406)
        0:
            _6307 = _6292;
        1:
            _6307 = _6305;
        2:
            _6307 = _6306;
        default:
            _6307 = _6292;
        endcase
    end
    assign _6308 = _2695 ? _6307 : _3796;
    assign _6309 = _2687 ? _6308 : f_lane0_out;
    assign _6301 = ~ _2686;
    assign _6298 = _2406 == _1820;
    assign _6295 = ~ _2374;
    assign _6296 = _2370 & _6295;
    assign _6299 = _6296 & _6298;
    assign _6300 = _6299 & _2590;
    assign _6302 = _6300 & _6301;
    assign _6310 = _6302 ? _6264 : _6309;
    assign _6312 = _3674 ? _3796 : _6310;
    assign _6314 = _2662 ? _3796 : _6312;
    assign _6316 = _2653 ? _3796 : _6314;
    assign _6318 = _3679 ? _3796 : _6316;
    assign _204 = _6318;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _204;
    end
    assign _3672 = _2398 == f_lane0_out;
    assign _3673 = ~ _3672;
    assign _2554 = _2548 == _1717;
    assign _2551 = _2467 == _2548;
    assign _2542 = _2431[15:2];
    assign _2543 = { _3725,
                     _2542 };
    assign _2539 = _2431[15:1];
    assign _2540 = { _1591,
                     _2539 };
    assign _2544 = _2540 + _2543;
    assign _2536 = _2431[15:1];
    assign _2537 = { _1591,
                     _2536 };
    assign _2534 = _2374 & _2408;
    assign _2545 = _2534 ? _2544 : _2537;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2548 <= _1717;
        else
            _2548 <= _2545;
    end
    assign _2549 = g_ph == _2548;
    assign _2533 = ~ _2532;
    assign _2550 = _2533 & _2549;
    assign _2552 = _2526 ? _2551 : _2550;
    assign _2555 = _2420 ? _2554 : _2552;
    assign _7605 = ~ _2506;
    assign _7603 = ~ _4736;
    assign _7601 = ~ _2382;
    assign _7602 = _2408 & _7601;
    assign _7604 = _7602 & _7603;
    assign _7606 = _7604 & _7605;
    assign _7599 = ~ _5811;
    assign _7600 = g_hunt & _7599;
    assign _7607 = _7600 & _7606;
    assign _7608 = _2605 ? _7607 : _7598;
    assign _4754 = _4747 == _4753;
    assign _4755 = ~ _4754;
    assign _2602 = _2594[4:2];
    assign _7578 = g_run + _3463;
    assign _7579 = _4747 ? _7578 : _1599;
    assign _7574 = g_run + _3463;
    assign _7570 = _4747 == g_last;
    assign _7568 = g_run == _1599;
    assign _7569 = ~ _7568;
    assign _7571 = _7569 & _7570;
    assign _7575 = _7571 ? _7574 : _3463;
    assign _7566 = _2595 == _1820;
    assign _7580 = _7566 ? _7579 : _7575;
    assign _7581 = _4756 ? _7564 : _7580;
    assign _7560 = g_run + _3463;
    assign _7561 = _6292 ? _7560 : _1599;
    assign _7556 = g_run + _3463;
    assign _6321 = _4756 ? _6320 : _4747;
    assign _6319 = _2695 ? _6292 : g_last;
    assign _6320 = _2687 ? _6319 : g_last;
    assign _6322 = _2591 ? _6321 : _6320;
    assign _6324 = _2653 ? _3796 : _6322;
    assign _205 = _6324;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_last <= vdd;
        else
            g_last <= _205;
    end
    assign _4752 = ~ g_last;
    assign _4749 = _2595 == _1819;
    assign _4753 = _4749 ? _4752 : gnd;
    assign _6289 = _6281[7:7];
    assign _6288 = _6281[6:6];
    assign _6287 = _6281[5:5];
    assign _6286 = _6281[4:4];
    assign _6285 = _6281[3:3];
    assign _6284 = _6281[2:2];
    assign _6283 = _6281[1:1];
    assign _6279 = _6271[7:7];
    assign _6278 = _6271[6:6];
    assign _6277 = _6271[5:5];
    assign _6276 = _6271[4:4];
    assign _6275 = _6271[3:3];
    assign _6274 = _6271[2:2];
    assign _6273 = _6271[1:1];
    assign _6272 = _6271[0:0];
    assign _6280 = { _6272,
                     _6273,
                     _6274,
                     _6275,
                     _6276,
                     _6277,
                     _6278,
                     _6279 };
    assign _6281 = _6265 ? _6271 : _6280;
    assign _6282 = _6281[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _6290 = _6282;
        1:
            _6290 = _6283;
        2:
            _6290 = _6284;
        3:
            _6290 = _6285;
        4:
            _6290 = _6286;
        5:
            _6290 = _6287;
        6:
            _6290 = _6288;
        default:
            _6290 = _6289;
        endcase
    end
    assign _5835 = _2373[7:7];
    assign _6335 = _371[0:0];
    assign _6336 = ~ _6335;
    assign _6331 = _1884[4:0];
    assign _6333 = _6331 == _3315;
    assign _6328 = _1884[5:5];
    assign _6330 = _6328 == _1591;
    assign _6334 = _6330 & _6333;
    assign _6337 = _6334 & _6336;
    assign _6338 = _6337 ? _1803 : _6327;
    assign _6339 = _4913 ? _6338 : _6327;
    assign _206 = _6339;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6327 <= _1828;
        else
            _6327 <= _206;
    end
    assign _6350 = _371[0:0];
    assign _6351 = ~ _6350;
    assign _6346 = _1884[4:0];
    assign _6348 = _6346 == _3321;
    assign _6343 = _1884[5:5];
    assign _6345 = _6343 == _1591;
    assign _6349 = _6345 & _6348;
    assign _6352 = _6349 & _6351;
    assign _6353 = _6352 ? _1803 : _6342;
    assign _6354 = _4913 ? _6353 : _6342;
    assign _207 = _6354;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6342 <= _1828;
        else
            _6342 <= _207;
    end
    assign _6365 = _371[0:0];
    assign _6366 = ~ _6365;
    assign _6361 = _1884[4:0];
    assign _6363 = _6361 == _3327;
    assign _6358 = _1884[5:5];
    assign _6360 = _6358 == _1591;
    assign _6364 = _6360 & _6363;
    assign _6367 = _6364 & _6366;
    assign _6368 = _6367 ? _1803 : _6357;
    assign _6369 = _4913 ? _6368 : _6357;
    assign _208 = _6369;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6357 <= _1828;
        else
            _6357 <= _208;
    end
    assign _6380 = _371[0:0];
    assign _6381 = ~ _6380;
    assign _6376 = _1884[4:0];
    assign _6378 = _6376 == _3333;
    assign _6373 = _1884[5:5];
    assign _6375 = _6373 == _1591;
    assign _6379 = _6375 & _6378;
    assign _6382 = _6379 & _6381;
    assign _6383 = _6382 ? _1803 : _6372;
    assign _6384 = _4913 ? _6383 : _6372;
    assign _209 = _6384;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6372 <= _1828;
        else
            _6372 <= _209;
    end
    assign _6492 = { _6372,
                     _6357,
                     _6342,
                     _6327 };
    assign _6485 = g_crc[30:0];
    assign _6487 = { _6485,
                     _1591 };
    assign _6478 = g_crc[31:31];
    assign _6479 = _4747 ^ _6478;
    assign _6481 = _6479 ? _6454 : _1792;
    assign _6475 = g_crc[30:0];
    assign _6477 = { _6475,
                     _1591 };
    assign _6482 = _6477 ^ _6481;
    assign _6467 = g_cnt[5:0];
    assign _6472 = _6467 < _6471;
    assign _6473 = ~ _6472;
    assign _6462 = g_cnt[15:6];
    assign _6464 = _6462 == _1603;
    assign _6465 = ~ _6464;
    assign _6461 = ~ _5786;
    assign _6466 = _6461 | _6465;
    assign _6474 = _6466 | _6473;
    assign _6483 = _6474 ? _6482 : _6460;
    assign _6484 = _2632 ? _6483 : _6460;
    assign _6488 = _5830 ? _6487 : _6484;
    assign _6489 = _2605 ? _6488 : _6460;
    assign _6490 = _4756 ? _6460 : _6489;
    assign _6395 = _371[0:0];
    assign _6396 = ~ _6395;
    assign _6391 = _1884[4:0];
    assign _6393 = _6391 == _3291;
    assign _6388 = _1884[5:5];
    assign _6390 = _6388 == _1591;
    assign _6394 = _6390 & _6393;
    assign _6397 = _6394 & _6396;
    assign _6398 = _6397 ? _1803 : _6387;
    assign _6399 = _4913 ? _6398 : _6387;
    assign _210 = _6399;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6387 <= _1828;
        else
            _6387 <= _210;
    end
    assign _6410 = _371[0:0];
    assign _6411 = ~ _6410;
    assign _6406 = _1884[4:0];
    assign _6408 = _6406 == _3297;
    assign _6403 = _1884[5:5];
    assign _6405 = _6403 == _1591;
    assign _6409 = _6405 & _6408;
    assign _6412 = _6409 & _6411;
    assign _6413 = _6412 ? _1803 : _6402;
    assign _6414 = _4913 ? _6413 : _6402;
    assign _211 = _6414;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6402 <= _1828;
        else
            _6402 <= _211;
    end
    assign _6425 = _371[0:0];
    assign _6426 = ~ _6425;
    assign _6421 = _1884[4:0];
    assign _6423 = _6421 == _3303;
    assign _6418 = _1884[5:5];
    assign _6420 = _6418 == _1591;
    assign _6424 = _6420 & _6423;
    assign _6427 = _6424 & _6426;
    assign _6428 = _6427 ? _1803 : _6417;
    assign _6429 = _4913 ? _6428 : _6417;
    assign _212 = _6429;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6417 <= _1828;
        else
            _6417 <= _212;
    end
    assign _6440 = _371[0:0];
    assign _6441 = ~ _6440;
    assign _6436 = _1884[4:0];
    assign _6438 = _6436 == _3309;
    assign _6433 = _1884[5:5];
    assign _6435 = _6433 == _1591;
    assign _6439 = _6435 & _6438;
    assign _6442 = _6439 & _6441;
    assign _6443 = _6442 ? _1803 : _6432;
    assign _6444 = _4913 ? _6443 : _6432;
    assign _213 = _6444;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6432 <= _1828;
        else
            _6432 <= _213;
    end
    assign _6454 = { _6432,
                     _6417,
                     _6402,
                     _6387 };
    assign _6451 = g_crc[31:31];
    assign _6452 = _6292 ^ _6451;
    assign _6455 = _6452 ? _6454 : _1792;
    assign _6448 = g_crc[30:0];
    assign _6450 = { _6448,
                     _1591 };
    assign _6456 = _6450 ^ _6455;
    assign _6445 = g_crc[30:0];
    assign _6447 = { _6445,
                     _1591 };
    assign _6457 = g_data_left ? _6456 : _6447;
    assign _6458 = _2604 ? g_crc : _6457;
    assign _6459 = _2695 ? _6458 : g_crc;
    assign _6460 = _2687 ? _6459 : g_crc;
    assign _6491 = _2591 ? _6490 : _6460;
    assign _6493 = _2653 ? _6492 : _6491;
    assign _6495 = _3679 ? _1792 : _6493;
    assign _214 = _6495;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc <= _1792;
        else
            g_crc <= _214;
    end
    assign _5834 = g_crc[31:31];
    assign _5836 = _5834 ^ _5835;
    assign _6291 = g_data_left ? _6290 : _5836;
    assign _6292 = _2604 ? _4753 : _6291;
    assign _7552 = _6292 == g_last;
    assign _7550 = g_run == _1599;
    assign _7551 = ~ _7550;
    assign _7553 = _7551 & _7552;
    assign _7557 = _7553 ? _7556 : _3463;
    assign _7548 = _2595 == _1820;
    assign _7562 = _7548 ? _7561 : _7557;
    assign _7563 = _2695 ? _7562 : g_run;
    assign _2587 = f_strobes[7:7];
    assign _2586 = f_strobes[6:6];
    assign _2585 = f_strobes[5:5];
    assign _2584 = f_strobes[4:4];
    assign _2583 = f_strobes[3:3];
    assign _2582 = f_strobes[2:2];
    assign _2581 = f_strobes[1:1];
    assign _3652 = ~ _2271;
    assign _3645 = _2272 & _3644;
    assign _7026 = _3645 ? _2280 : g_ck_slot;
    assign _6527 = _2280 ? _6526 : _6498;
    assign _6528 = _2272 ? _6527 : _6498;
    assign _215 = _6528;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6498 <= _1591;
        else
            _6498 <= _215;
    end
    assign _7013 = ~ _6526;
    assign _7011 = ~ f_lane1_out;
    assign _7012 = _6526 ? f_lane1_out : _7011;
    assign _6531 = _4797 ? _6530 : _4788;
    assign _6529 = _2280 ? _6526 : g_last_0;
    assign _6530 = _2272 ? _6529 : g_last_0;
    assign _6532 = _2176 ? _6531 : _6530;
    assign _6534 = _2238 ? _3796 : _6532;
    assign _216 = _6534;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_last_0 <= vdd;
        else
            g_last_0 <= _216;
    end
    assign _4793 = ~ g_last_0;
    assign _4790 = _2180 == _1819;
    assign _4794 = _4790 ? _4793 : gnd;
    assign _6523 = _6515[7:7];
    assign _6522 = _6515[6:6];
    assign _6521 = _6515[5:5];
    assign _6520 = _6515[4:4];
    assign _6519 = _6515[3:3];
    assign _6518 = _6515[2:2];
    assign _6517 = _6515[1:1];
    assign _6513 = _6505[7:7];
    assign _6512 = _6505[6:6];
    assign _6511 = _6505[5:5];
    assign _6510 = _6505[4:4];
    assign _6509 = _6505[3:3];
    assign _6508 = _6505[2:2];
    assign _6507 = _6505[1:1];
    assign _6538 = _2895 ? _3213 : _6537;
    assign _217 = _6538;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6537 <= _1828;
        else
            _6537 <= _217;
    end
    assign _218 = _6537;
    assign _5462 = _5274 == _3429;
    assign _5463 = _5271 & _5462;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5464 <= _648;
        else
            if (_5463)
                _5464 <= _5264;
    end
    assign _5456 = _5274 == _3423;
    assign _5457 = _5271 & _5456;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5458 <= _648;
        else
            if (_5457)
                _5458 <= _5264;
    end
    assign _5450 = _5274 == _3417;
    assign _5451 = _5271 & _5450;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5452 <= _648;
        else
            if (_5451)
                _5452 <= _5264;
    end
    assign _5444 = _5274 == _3411;
    assign _5445 = _5271 & _5444;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5446 <= _648;
        else
            if (_5445)
                _5446 <= _5264;
    end
    assign _5438 = _5274 == _3405;
    assign _5439 = _5271 & _5438;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5440 <= _648;
        else
            if (_5439)
                _5440 <= _5264;
    end
    assign _5432 = _5274 == _3399;
    assign _5433 = _5271 & _5432;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5434 <= _648;
        else
            if (_5433)
                _5434 <= _5264;
    end
    assign _5426 = _5274 == _3393;
    assign _5427 = _5271 & _5426;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5428 <= _648;
        else
            if (_5427)
                _5428 <= _5264;
    end
    assign _5420 = _5274 == _3387;
    assign _5421 = _5271 & _5420;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5422 <= _648;
        else
            if (_5421)
                _5422 <= _5264;
    end
    assign _5414 = _5274 == _3381;
    assign _5415 = _5271 & _5414;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5416 <= _648;
        else
            if (_5415)
                _5416 <= _5264;
    end
    assign _5408 = _5274 == _3375;
    assign _5409 = _5271 & _5408;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5410 <= _648;
        else
            if (_5409)
                _5410 <= _5264;
    end
    assign _5402 = _5274 == _3369;
    assign _5403 = _5271 & _5402;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5404 <= _648;
        else
            if (_5403)
                _5404 <= _5264;
    end
    assign _5396 = _5274 == _3363;
    assign _5397 = _5271 & _5396;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5398 <= _648;
        else
            if (_5397)
                _5398 <= _5264;
    end
    assign _5390 = _5274 == _3357;
    assign _5391 = _5271 & _5390;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5392 <= _648;
        else
            if (_5391)
                _5392 <= _5264;
    end
    assign _5384 = _5274 == _3351;
    assign _5385 = _5271 & _5384;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5386 <= _648;
        else
            if (_5385)
                _5386 <= _5264;
    end
    assign _5378 = _5274 == _3345;
    assign _5379 = _5271 & _5378;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5380 <= _648;
        else
            if (_5379)
                _5380 <= _5264;
    end
    assign _5372 = _5274 == _3339;
    assign _5373 = _5271 & _5372;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5374 <= _648;
        else
            if (_5373)
                _5374 <= _5264;
    end
    assign _5366 = _5274 == _3333;
    assign _5367 = _5271 & _5366;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5368 <= _648;
        else
            if (_5367)
                _5368 <= _5264;
    end
    assign _5360 = _5274 == _3327;
    assign _5361 = _5271 & _5360;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5362 <= _648;
        else
            if (_5361)
                _5362 <= _5264;
    end
    assign _5354 = _5274 == _3321;
    assign _5355 = _5271 & _5354;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5356 <= _648;
        else
            if (_5355)
                _5356 <= _5264;
    end
    assign _5348 = _5274 == _3315;
    assign _5349 = _5271 & _5348;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5350 <= _648;
        else
            if (_5349)
                _5350 <= _5264;
    end
    assign _5342 = _5274 == _3309;
    assign _5343 = _5271 & _5342;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5344 <= _648;
        else
            if (_5343)
                _5344 <= _5264;
    end
    assign _5336 = _5274 == _3303;
    assign _5337 = _5271 & _5336;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5338 <= _648;
        else
            if (_5337)
                _5338 <= _5264;
    end
    assign _5330 = _5274 == _3297;
    assign _5331 = _5271 & _5330;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5332 <= _648;
        else
            if (_5331)
                _5332 <= _5264;
    end
    assign _5324 = _5274 == _3291;
    assign _5325 = _5271 & _5324;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5326 <= _648;
        else
            if (_5325)
                _5326 <= _5264;
    end
    assign _5318 = _5274 == _3285;
    assign _5319 = _5271 & _5318;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5320 <= _648;
        else
            if (_5319)
                _5320 <= _5264;
    end
    assign _5312 = _5274 == _3279;
    assign _5313 = _5271 & _5312;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5314 <= _648;
        else
            if (_5313)
                _5314 <= _5264;
    end
    assign _5306 = _5274 == _3273;
    assign _5307 = _5271 & _5306;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5308 <= _648;
        else
            if (_5307)
                _5308 <= _5264;
    end
    assign _5300 = _5274 == _3267;
    assign _5301 = _5271 & _5300;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5302 <= _648;
        else
            if (_5301)
                _5302 <= _5264;
    end
    assign _5294 = _5274 == _3261;
    assign _5295 = _5271 & _5294;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5296 <= _648;
        else
            if (_5295)
                _5296 <= _5264;
    end
    assign _5288 = _5274 == _3255;
    assign _5289 = _5271 & _5288;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5290 <= _648;
        else
            if (_5289)
                _5290 <= _5264;
    end
    assign _5282 = _5274 == _3249;
    assign _5283 = _5271 & _5282;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5284 <= _648;
        else
            if (_5283)
                _5284 <= _5264;
    end
    assign _6540 = _5274 + _3249;
    assign _6541 = _5271 ? _6540 : _5274;
    assign _219 = _6541;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5274 <= _3243;
        else
            _5274 <= _219;
    end
    assign _5276 = _5274 == _3243;
    assign _5277 = _5271 & _5276;
    assign _6636 = g_byte[7:1];
    assign _6637 = { _4747,
                     _6636 };
    assign _6634 = g_byte[6:0];
    assign _6635 = { _6634,
                     _4747 };
    assign _6265 = _2373[5:5];
    assign _6638 = _6265 ? _6637 : _6635;
    assign _6639 = _2645 ? _6638 : _6633;
    assign _6640 = _2632 ? _6639 : _6633;
    assign _6641 = _2605 ? _6640 : _6633;
    assign _6642 = _4756 ? _6633 : _6641;
    assign _3212 = _399[127:120];
    assign _3211 = _399[119:112];
    assign _3210 = _399[111:104];
    assign _3209 = _399[103:96];
    assign _3208 = _399[95:88];
    assign _3207 = _399[87:80];
    assign _3206 = _399[79:72];
    assign _3205 = _399[71:64];
    assign _3204 = _399[63:56];
    assign _3203 = _399[55:48];
    assign _3202 = _399[47:40];
    assign _3201 = _399[39:32];
    assign _3200 = _399[31:24];
    assign _3199 = _399[23:16];
    assign _3198 = _399[15:8];
    assign _3197 = _399[7:0];
    always @* begin
        case (_2329)
        0:
            _2765 = f_pkt_wa0;
        1:
            _2765 = f_pkt_wa1;
        2:
            _2765 = _2764;
        default:
            _2765 = _2764;
        endcase
    end
    assign _2943 = f_pkt_addr0[11:0];
    assign _6542 = f_pkt_addr0[11:0];
    assign _6543 = f_pkt_acc0 ? _6542 : f_pkt_wa0;
    assign _220 = _6543;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wa0 <= _1835;
        else
            f_pkt_wa0 <= _220;
    end
    assign _2944 = f_pkt_tx_req0 ? _2943 : f_pkt_wa0;
    assign _2940 = f_pkt_addr1[11:0];
    assign _6544 = f_pkt_addr1[11:0];
    assign _6545 = f_pkt_acc1 ? _6544 : f_pkt_wa1;
    assign _221 = _6545;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wa1 <= _1835;
        else
            f_pkt_wa1 <= _221;
    end
    assign _2941 = f_pkt_tx_req1 ? _2940 : f_pkt_wa1;
    assign _1939 = ~ f_sweeping;
    assign _6570 = 12'b000000000001;
    assign _6571 = _6555 + _6570;
    assign _6572 = _6569 ? _6571 : _6560;
    assign _6573 = _4815 ? _6572 : _6560;
    assign _6559 = _6557 + _6570;
    assign _6560 = _6552 ? _6559 : _6555;
    assign _6574 = _4810 ? _6573 : _6560;
    assign _222 = _6574;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6555 <= _1835;
        else
            _6555 <= _222;
    end
    assign _6578 = _6569 ? _6555 : _6577;
    assign _6579 = _4815 ? _6578 : _6577;
    assign _6556 = _1884[11:8];
    assign _6557 = { _6556,
                     _1803 };
    assign _6575 = _1884[11:0];
    assign _6576 = _1913 ? _6575 : _1926;
    assign _6577 = _6552 ? _6557 : _6576;
    assign _6580 = _4810 ? _6579 : _6577;
    assign _223 = _6580;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1926 <= _1835;
        else
            _1926 <= _223;
    end
    assign _1927 = { gnd,
                     _1926 };
    assign _1933 = _1927 < _1932;
    assign _1934 = _1923 & _1933;
    assign _6584 = ~ _6583;
    assign _6585 = f_pkt_gh & _6584;
    assign _224 = _6585;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3190 <= _1591;
        else
            _3190 <= _224;
    end
    assign _6599 = _2329 == _1820;
    assign _6600 = f_rmw_go & _6599;
    assign _6591 = _6569 ? _1591 : _6589;
    assign _6592 = _4815 ? _6591 : _6589;
    assign _6587 = _1913 ? _3796 : _1923;
    assign _6589 = _6552 ? _1591 : _6587;
    assign _6593 = _4810 ? _6592 : _6589;
    assign _225 = _6593;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1923 <= _1591;
        else
            _1923 <= _225;
    end
    assign _6594 = _1940 ? _1923 : _6583;
    assign _226 = _6594;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6583 <= _1591;
        else
            _6583 <= _226;
    end
    assign _6596 = ~ _6583;
    assign _2907 = f_pkt_tx_req1 | _2900;
    assign _2908 = ~ _2907;
    assign _2904 = f_pkt_tx_req0 | _2874;
    assign _2905 = ~ _2904;
    assign _2906 = _2853 & _2905;
    assign _2909 = _2906 & _2908;
    assign f_pkt_gh = _2909 & _2912;
    assign _6597 = f_pkt_gh & _6596;
    assign _6601 = _6597 | _6600;
    assign _6603 = _6601 ? _1591 : _2912;
    assign _6605 = _1940 ? _3796 : _6603;
    assign _6607 = f_spec_we ? _1591 : _6605;
    assign _227 = _6607;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2912 <= _1591;
        else
            _2912 <= _227;
    end
    assign _6608 = _2912 | _3190;
    assign _228 = _6608;
    assign _1935 = _228 | _1934;
    assign _1936 = _1920 & _1935;
    assign _1937 = ~ _1936;
    assign _6612 = _1779 ? _1591 : _6610;
    assign _6613 = _4815 ? _6612 : _6610;
    assign _6610 = _6552 ? _3796 : _6567;
    assign _6614 = _4810 ? _6613 : _6610;
    assign _229 = _6614;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6567 <= _1591;
        else
            _6567 <= _229;
    end
    assign _6568 = ~ _6567;
    assign _6563 = _1787 == _3499;
    assign _6561 = _1779 & _1784;
    assign _6564 = _6561 & _6563;
    assign _6569 = _6564 & _6568;
    assign _6621 = _6569 ? _3796 : _6619;
    assign _6622 = _4815 ? _6621 : _6619;
    assign _1912 = _1787 == _3499;
    assign _1913 = _1786 & _1912;
    assign _6617 = _1913 ? _3796 : _1591;
    assign _6551 = _1787 == _3499;
    assign _6547 = _1777 == _1820;
    assign _6548 = _1774 & _6547;
    assign _6549 = _6548 & _1784;
    assign _6552 = _6549 & _6551;
    assign _6619 = _6552 ? _3796 : _6617;
    assign _6623 = _4810 ? _6622 : _6619;
    assign _230 = _6623;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1920 <= _1591;
        else
            _1920 <= _230;
    end
    assign _1938 = _1920 & _1937;
    assign _1940 = _1938 & _1939;
    assign _6624 = _1940 ? _1926 : _2764;
    assign _231 = _6624;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2764 <= _1835;
        else
            _2764 <= _231;
    end
    assign _2942 = f_pkt_g1 ? _2941 : _2764;
    assign _2945 = f_pkt_g0 ? _2944 : _2942;
    assign _2946 = f_rmw_go ? _2765 : _2945;
    assign _6625 = _2946[3:0];
    assign _232 = _6625;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3196 <= _2843;
        else
            _3196 <= _232;
    end
    always @* begin
        case (_3196)
        0:
            _3213 = _3197;
        1:
            _3213 = _3198;
        2:
            _3213 = _3199;
        3:
            _3213 = _3200;
        4:
            _3213 = _3201;
        5:
            _3213 = _3202;
        6:
            _3213 = _3203;
        7:
            _3213 = _3204;
        8:
            _3213 = _3205;
        9:
            _3213 = _3206;
        10:
            _3213 = _3207;
        11:
            _3213 = _3208;
        12:
            _3213 = _3209;
        13:
            _3213 = _3210;
        14:
            _3213 = _3211;
        default:
            _3213 = _3212;
        endcase
    end
    assign _6629 = _2869 ? _3213 : _6628;
    assign _233 = _6629;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6628 <= _1828;
        else
            _6628 <= _233;
    end
    assign _234 = _6628;
    assign _6266 = ~ _2374;
    assign _6267 = _2669 & _6266;
    assign _6268 = _6267 ? _234 : _5466;
    assign _6270 = _4654 ? _1826 : _6268;
    assign _6271 = _4649 ? _6270 : g_byte;
    assign _6630 = g_data_left ? _6271 : g_byte;
    assign _6631 = _2604 ? g_byte : _6630;
    assign _6632 = _2695 ? _6631 : g_byte;
    assign _6633 = _2687 ? _6632 : g_byte;
    assign _6643 = _2591 ? _6642 : _6633;
    assign _235 = _6643;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_byte <= _1828;
        else
            g_byte <= _235;
    end
    assign _6651 = _6650 ? g_byte_0 : _6648;
    assign _6649 = _6645 ? g_byte_0 : _6648;
    assign _6652 = _4503 ? _6651 : _6649;
    assign _236 = _6652;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6648 <= _1828;
        else
            _6648 <= _236;
    end
    assign _6804 = _4496 ? _6648 : g_byte_0;
    assign _6660 = _6659 ? f_eng_d : _6657;
    assign _6658 = _6654 ? f_eng_d : _6657;
    assign _6661 = _4562 ? _6660 : _6658;
    assign _6662 = _251 ? _6657 : _6661;
    assign _237 = _6662;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6657 <= _1828;
        else
            _6657 <= _237;
    end
    assign _5244 = f_rx_sr[0:0];
    assign _5246 = { _5244,
                     _1815 };
    assign _5242 = f_rx_sr[7:7];
    assign _5243 = { _1815,
                     _5242 };
    assign _5247 = f_rx_msb ? _5246 : _5243;
    assign _5237 = f_rx_sr[1:0];
    assign _5239 = { _5237,
                     _3160 };
    assign _5235 = f_rx_sr[7:6];
    assign _5236 = { _3160,
                     _5235 };
    assign _5240 = f_rx_msb ? _5239 : _5236;
    assign _5230 = f_rx_sr[2:0];
    assign _5232 = { _5230,
                     _3243 };
    assign _5228 = f_rx_sr[7:5];
    assign _5229 = { _3243,
                     _5228 };
    assign _5233 = f_rx_msb ? _5232 : _5229;
    assign _5223 = f_rx_sr[3:0];
    assign _5225 = { _5223,
                     _2843 };
    assign _5221 = f_rx_sr[7:4];
    assign _5222 = { _2843,
                     _5221 };
    assign _5226 = f_rx_msb ? _5225 : _5222;
    assign _5216 = f_rx_sr[4:0];
    assign _5218 = { _5216,
                     _1599 };
    assign _5214 = f_rx_sr[7:3];
    assign _5215 = { _1599,
                     _5214 };
    assign _5219 = f_rx_msb ? _5218 : _5215;
    assign _5209 = f_rx_sr[5:0];
    assign _5211 = { _5209,
                     _3725 };
    assign _5207 = f_rx_sr[7:2];
    assign _5208 = { _3725,
                     _5207 };
    assign _5212 = f_rx_msb ? _5211 : _5208;
    assign _5202 = f_rx_sr[6:0];
    assign _5204 = { _5202,
                     _1591 };
    assign _5200 = f_rx_sr[7:1];
    assign _5201 = { _1591,
                     _5200 };
    assign _5205 = f_rx_msb ? _5204 : _5201;
    assign _6666 = f_a_rx_op == _1820;
    assign _6668 = _6666 ? _3796 : f_rx_msb;
    assign _6664 = f_a_rx_op == _1819;
    assign _6670 = _6664 ? _1591 : _6668;
    assign _6671 = f_act_en ? _6670 : f_rx_msb;
    assign _238 = _6671;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_rx_msb <= _1591;
        else
            f_rx_msb <= _238;
    end
    assign _5198 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5193 = f_rx_n[2:0];
    assign _5194 = _1599 - _5193;
    always @* begin
        case (_5194)
        0:
            _5248 = _5198;
        1:
            _5248 = _5205;
        2:
            _5248 = _5212;
        3:
            _5248 = _5219;
        4:
            _5248 = _5226;
        5:
            _5248 = _5233;
        6:
            _5248 = _5240;
        default:
            _5248 = _5247;
        endcase
    end
    assign _6689 = _5978[3:0];
    assign _6688 = f_rx_sr[3:0];
    assign _6690 = { _6688,
                     _6689 };
    assign _6686 = _5978[1:0];
    assign _6685 = f_rx_sr[5:0];
    assign _6687 = { _6685,
                     _6686 };
    assign _6683 = _5978[0:0];
    assign _6682 = f_rx_sr[6:0];
    assign _6684 = { _6682,
                     _6683 };
    always @* begin
        case (_5972)
        0:
            _6691 = _6684;
        1:
            _6691 = _6687;
        2:
            _6691 = _6690;
        default:
            _6691 = _5978;
        endcase
    end
    assign _6679 = f_rx_sr[7:4];
    assign _6678 = _5978[3:0];
    assign _6680 = { _6678,
                     _6679 };
    assign _6676 = f_rx_sr[7:2];
    assign _6675 = _5978[1:0];
    assign _6677 = { _6675,
                     _6676 };
    assign _6673 = f_rx_sr[7:1];
    always @* begin
        case (_5972)
        0:
            _5977 = _3596;
        1:
            _5977 = _3597;
        2:
            _5977 = _3598;
        default:
            _5977 = _1826;
        endcase
    end
    assign _5957 = _5955[7:4];
    assign _5958 = { _2843,
                     _5957 };
    assign _5953 = _5951[7:2];
    assign _5954 = { _3725,
                     _5953 };
    assign _5949 = _5947[7:1];
    assign _5950 = { _1591,
                     _5949 };
    assign _5943 = _478[2:2];
    assign _5944 = { _5943,
                     _5943 };
    assign _5945 = { _5944,
                     _5944 };
    assign _5946 = { _5945,
                     _5945 };
    assign _5947 = f_pins_s ^ _5946;
    assign _5942 = _5939[0:0];
    assign _5951 = _5942 ? _5950 : _5947;
    assign _5941 = _5939[1:1];
    assign _5955 = _5941 ? _5954 : _5951;
    assign _5940 = _5939[2:2];
    assign _5959 = _5940 ? _5958 : _5955;
    assign _5978 = _5959 & _5977;
    assign _6672 = _5978[0:0];
    assign _6674 = { _6672,
                     _6673 };
    always @* begin
        case (_5972)
        0:
            _6681 = _6674;
        1:
            _6681 = _6677;
        2:
            _6681 = _6680;
        default:
            _6681 = _5978;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6692 = f_rx_sr;
        1:
            _6692 = _6681;
        2:
            _6692 = _6691;
        default:
            _6692 = f_rx_sr;
        endcase
    end
    assign _6693 = f_act_en ? _6692 : f_rx_sr;
    assign _239 = _6693;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_rx_sr <= _1828;
        else
            f_rx_sr <= _239;
    end
    assign _5249 = f_partial ? _5248 : f_rx_sr;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_eng_d <= _1828;
        else
            f_eng_d <= _5249;
    end
    assign _6659 = f_eng_wait & f_eng_push;
    assign _6794 = _6659 ? f_eng_wait : _1591;
    assign _6653 = ~ f_eng_wait;
    assign _6654 = _6653 & f_eng_push;
    assign _6792 = _6654 ? _3796 : f_eng_wait;
    assign _6781 = _6779[3:0];
    assign _5970 = _5966[4:3];
    assign _6706 = _1803[4:0];
    assign _6702 = _1884[3:0];
    assign _6704 = _6702 == _2783;
    assign _6699 = _1884[4:4];
    assign _6700 = ~ _6699;
    assign _6697 = _1884[5:5];
    assign _6695 = _1787 == _1599;
    assign _6696 = _1786 & _6695;
    assign _6698 = _6696 & _6697;
    assign _6701 = _6698 & _6700;
    assign _6705 = _6701 & _6704;
    assign _6707 = _6705 ? _6706 : _5966;
    assign _240 = _6707;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5966 <= _3243;
        else
            _5966 <= _240;
    end
    assign _5967 = _5966[2:0];
    assign _5939 = _5938[2:0];
    assign _5968 = _5939 == _5967;
    assign _5971 = _5968 ? _5970 : _3725;
    assign _5937 = _5929[39:35];
    assign _5936 = _5929[34:30];
    assign _5935 = _5929[29:25];
    assign _5934 = _5929[24:20];
    assign _5933 = _5929[19:15];
    assign _5932 = _5929[14:10];
    assign _5931 = _5929[9:5];
    assign _6721 = _1803[4:0];
    assign _6718 = _1884[2:0];
    assign _6720 = _6718 == _1599;
    assign _6722 = _6720 ? _6721 : _5928;
    assign _6723 = _6717 ? _6722 : _5928;
    assign _241 = _6723;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5928 <= _3243;
        else
            _5928 <= _241;
    end
    assign _6727 = _1803[4:0];
    assign _6724 = _1884[2:0];
    assign _6726 = _6724 == _3463;
    assign _6728 = _6726 ? _6727 : _5925;
    assign _6729 = _6717 ? _6728 : _5925;
    assign _242 = _6729;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5925 <= _3249;
        else
            _5925 <= _242;
    end
    assign _6733 = _1803[4:0];
    assign _6730 = _1884[2:0];
    assign _6732 = _6730 == _3469;
    assign _6734 = _6732 ? _6733 : _5922;
    assign _6735 = _6717 ? _6734 : _5922;
    assign _243 = _6735;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5922 <= _3255;
        else
            _5922 <= _243;
    end
    assign _6739 = _1803[4:0];
    assign _6736 = _1884[2:0];
    assign _6738 = _6736 == _3475;
    assign _6740 = _6738 ? _6739 : _5919;
    assign _6741 = _6717 ? _6740 : _5919;
    assign _244 = _6741;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5919 <= _3261;
        else
            _5919 <= _244;
    end
    assign _6745 = _1803[4:0];
    assign _6742 = _1884[2:0];
    assign _6744 = _6742 == _3481;
    assign _6746 = _6744 ? _6745 : _5916;
    assign _6747 = _6717 ? _6746 : _5916;
    assign _245 = _6747;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5916 <= _3267;
        else
            _5916 <= _245;
    end
    assign _6751 = _1803[4:0];
    assign _6748 = _1884[2:0];
    assign _6750 = _6748 == _3487;
    assign _6752 = _6750 ? _6751 : _5913;
    assign _6753 = _6717 ? _6752 : _5913;
    assign _246 = _6753;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5913 <= _3273;
        else
            _5913 <= _246;
    end
    assign _6757 = _1803[4:0];
    assign _6754 = _1884[2:0];
    assign _6756 = _6754 == _3493;
    assign _6758 = _6756 ? _6757 : _5910;
    assign _6759 = _6717 ? _6758 : _5910;
    assign _247 = _6759;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5910 <= _3279;
        else
            _5910 <= _247;
    end
    assign _6763 = _1803[4:0];
    assign _6760 = _1884[2:0];
    assign _6762 = _6760 == _3499;
    assign _6764 = _6762 ? _6763 : _5907;
    assign _6715 = _1884[3:3];
    assign _6716 = ~ _6715;
    assign _6713 = _1884[4:4];
    assign _6711 = _1884[5:5];
    assign _6709 = _1787 == _1599;
    assign _6710 = _1786 & _6709;
    assign _6712 = _6710 & _6711;
    assign _6714 = _6712 & _6713;
    assign _6717 = _6714 & _6716;
    assign _6765 = _6717 ? _6764 : _5907;
    assign _248 = _6765;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5907 <= _3285;
        else
            _5907 <= _248;
    end
    assign _5929 = { _5907,
                     _5910,
                     _5913,
                     _5916,
                     _5919,
                     _5922,
                     _5925,
                     _5928 };
    assign _5930 = _5929[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5938 = _5930;
        1:
            _5938 = _5931;
        2:
            _5938 = _5932;
        3:
            _5938 = _5933;
        4:
            _5938 = _5934;
        5:
            _5938 = _5935;
        6:
            _5938 = _5936;
        default:
            _5938 = _5937;
        endcase
    end
    assign _5960 = _5938[4:3];
    assign _5962 = _5960 == _3725;
    assign _5963 = ~ _5962;
    assign _5972 = _5963 ? _5960 : _5971;
    always @* begin
        case (_5972)
        0:
            _6778 = _3249;
        1:
            _6778 = _3255;
        2:
            _6778 = _3267;
        default:
            _6778 = _3291;
        endcase
    end
    assign _6773 = { gnd,
                     f_rx_n };
    assign _6779 = _6773 + _6778;
    assign _6780 = _3291 < _6779;
    assign _6783 = _6780 ? _2803 : _6781;
    assign _6769 = f_a_rx_op == _3758;
    assign _6771 = _6769 ? _2843 : f_rx_n;
    assign _6767 = f_a_rx_op == _1820;
    assign _6784 = _6767 ? _6783 : _6771;
    assign _6766 = f_a_rx_op == _1819;
    assign _6785 = _6766 ? _6783 : _6784;
    assign _6786 = f_act_en ? _6785 : f_rx_n;
    assign _249 = _6786;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_rx_n <= _2843;
        else
            f_rx_n <= _249;
    end
    assign _4549 = f_rx_n == _2843;
    assign _4550 = ~ _4549;
    assign _3592 = _1170[102:100];
    assign _3591 = _1164[102:100];
    assign _3590 = _1158[102:100];
    assign _3589 = _503[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3589;
        1:
            f_w_rx_pin = _3590;
        2:
            f_w_rx_pin = _3591;
        default:
            f_w_rx_pin = _3592;
        endcase
    end
    assign _4542 = f_w_rx_pin[0:0];
    assign _4541 = ~ f_entry_now;
    assign f_partial = _4541 & _4542;
    assign _4544 = ~ f_partial;
    assign _4551 = _4544 | _4550;
    assign _3584 = _1170[97:96];
    assign _3583 = _1164[97:96];
    assign _3582 = _1158[97:96];
    assign _3581 = _503[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3581;
        1:
            f_w_rx_op = _3582;
        2:
            f_w_rx_op = _3583;
        default:
            f_w_rx_op = _3584;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3725 : f_w_rx_op;
    assign _4539 = f_a_rx_op == _3758;
    assign _4540 = f_act_en & _4539;
    assign _4552 = _4540 & _4551;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_eng_push <= _1591;
        else
            f_eng_push <= _4552;
    end
    assign _4561 = f_eng_wait | f_eng_push;
    assign _4558 = _4496 | _4499;
    assign _4559 = ~ _4558;
    assign _4557 = ~ _4463;
    assign _4560 = _4557 & _4559;
    assign _4562 = _4560 & _4561;
    assign _6795 = _4562 ? _6794 : _6792;
    assign _6010 = _1737[6:6];
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6789 <= _1591;
        else
            _6789 <= f_viol_now;
    end
    assign _250 = _6789;
    assign _6790 = _250 & _6010;
    assign _251 = _6790;
    assign _6797 = _251 ? _1591 : _6795;
    assign _252 = _6797;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_eng_wait <= _1591;
        else
            f_eng_wait <= _252;
    end
    assign _6803 = f_eng_wait ? _6657 : f_eng_d;
    assign _6650 = _4496 & _4499;
    assign _6801 = _6650 ? _4496 : _1591;
    assign _4497 = _2254 & _1953;
    assign _4498 = ~ _4497;
    assign _4499 = _2298 & _4498;
    assign _6644 = ~ _4496;
    assign _6645 = _6644 & _4499;
    assign _6799 = _6645 ? _3796 : _4496;
    assign _6802 = _4503 ? _6801 : _6799;
    assign _253 = _6802;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4496 <= _1591;
        else
            _4496 <= _253;
    end
    assign _4502 = _4496 | _4499;
    assign _4501 = ~ _4463;
    assign _4503 = _4501 & _4502;
    assign _6805 = _4503 ? _6804 : _6803;
    assign _6806 = _4463 ? g_byte : _6805;
    assign _254 = _6806;
    assign _255 = _254;
    assign _5263 = { gnd,
                     _255 };
    assign _6807 = _6258 ? _1803 : _5261;
    assign _256 = _6807;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5261 <= _1828;
        else
            _5261 <= _256;
    end
    assign _6808 = _1884[15:15];
    assign _6257 = _1787 == _3481;
    assign _6258 = _1786 & _6257;
    assign _6809 = _6258 ? _6808 : _5258;
    assign _257 = _6809;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5258 <= _1591;
        else
            _5258 <= _257;
    end
    assign _5262 = { _5258,
                     _5261 };
    assign _5264 = _328 ? _5263 : _5262;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5278 <= _648;
        else
            if (_5277)
                _5278 <= _5264;
    end
    assign _6815 = _5255 + _3249;
    assign _6812 = ~ f_tx_empty;
    assign _4687 = ~ _1953;
    assign _4688 = _2254 & _4687;
    assign _4689 = ~ _4688;
    assign _4690 = _4686 & _4689;
    assign _4680 = ~ _2374;
    assign _4681 = _2669 & _4680;
    assign _4682 = ~ _4681;
    assign _4683 = _4679 & _4682;
    assign _4691 = _4683 | _4690;
    assign _4641 = f_a_tx_op == _1820;
    assign _4635 = _624[28:27];
    assign _4634 = _584[28:27];
    assign _4636 = _610 ? _4635 : _4634;
    assign _4632 = _1170[95:94];
    assign _4631 = _1164[95:94];
    assign _4630 = _1158[95:94];
    assign _4629 = _503[95:94];
    always @* begin
        case (f_winner)
        0:
            _4633 = _4629;
        1:
            _4633 = _4630;
        2:
            _4633 = _4631;
        default:
            _4633 = _4632;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4636 : _4633;
    assign _4639 = f_a_tx_op == _1819;
    assign _4642 = _4639 | _4641;
    assign _6810 = f_act_en & _4642;
    assign _6811 = _6810 | _4691;
    assign _258 = _6811;
    assign _6813 = _258 & _6812;
    assign _6816 = _6813 ? _6815 : _5255;
    assign _259 = _6816;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5255 <= _3243;
        else
            _5255 <= _259;
    end
    always @* begin
        case (_5255)
        0:
            _5465 = _5278;
        1:
            _5465 = _5284;
        2:
            _5465 = _5290;
        3:
            _5465 = _5296;
        4:
            _5465 = _5302;
        5:
            _5465 = _5308;
        6:
            _5465 = _5314;
        7:
            _5465 = _5320;
        8:
            _5465 = _5326;
        9:
            _5465 = _5332;
        10:
            _5465 = _5338;
        11:
            _5465 = _5344;
        12:
            _5465 = _5350;
        13:
            _5465 = _5356;
        14:
            _5465 = _5362;
        15:
            _5465 = _5368;
        16:
            _5465 = _5374;
        17:
            _5465 = _5380;
        18:
            _5465 = _5386;
        19:
            _5465 = _5392;
        20:
            _5465 = _5398;
        21:
            _5465 = _5404;
        22:
            _5465 = _5410;
        23:
            _5465 = _5416;
        24:
            _5465 = _5422;
        25:
            _5465 = _5428;
        26:
            _5465 = _5434;
        27:
            _5465 = _5440;
        28:
            _5465 = _5446;
        29:
            _5465 = _5452;
        30:
            _5465 = _5458;
        default:
            _5465 = _5464;
        endcase
    end
    assign _5466 = _5465[7:0];
    assign _6500 = ~ _1953;
    assign _6501 = _2254 & _6500;
    assign _6502 = _6501 ? _218 : _5466;
    assign _6504 = _4665 ? _1826 : _6502;
    assign _6823 = g_byte_0[7:1];
    assign _6824 = { _4788,
                     _6823 };
    assign _6821 = g_byte_0[6:0];
    assign _6822 = { _6821,
                     _4788 };
    assign _6825 = _6499 ? _6824 : _6822;
    assign _6826 = _2230 ? _6825 : _6820;
    assign _6827 = _2217 ? _6826 : _6820;
    assign _6828 = _2190 ? _6827 : _6820;
    assign _6829 = _4797 ? _6820 : _6828;
    assign _6817 = g_data_left_0 ? _6505 : g_byte_0;
    assign _6818 = _2189 ? g_byte_0 : _6817;
    assign _6819 = _2280 ? _6818 : g_byte_0;
    assign _6820 = _2272 ? _6819 : g_byte_0;
    assign _6830 = _2176 ? _6829 : _6820;
    assign _260 = _6830;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_byte_0 <= _1828;
        else
            g_byte_0 <= _260;
    end
    assign _6505 = _4660 ? _6504 : g_byte_0;
    assign _6506 = _6505[0:0];
    assign _6514 = { _6506,
                     _6507,
                     _6508,
                     _6509,
                     _6510,
                     _6511,
                     _6512,
                     _6513 };
    assign _6499 = _1952[5:5];
    assign _6515 = _6499 ? _6505 : _6514;
    assign _6516 = _6515[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6524 = _6516;
        1:
            _6524 = _6517;
        2:
            _6524 = _6518;
        3:
            _6524 = _6519;
        4:
            _6524 = _6520;
        5:
            _6524 = _6521;
        6:
            _6524 = _6522;
        default:
            _6524 = _6523;
        endcase
    end
    assign _5737 = _1952[7:7];
    assign _6841 = _371[1:1];
    assign _6842 = ~ _6841;
    assign _6837 = _1884[4:0];
    assign _6839 = _6837 == _3315;
    assign _6834 = _1884[5:5];
    assign _6836 = _6834 == _3796;
    assign _6840 = _6836 & _6839;
    assign _6843 = _6840 & _6842;
    assign _6844 = _6843 ? _1803 : _6833;
    assign _6845 = _4913 ? _6844 : _6833;
    assign _261 = _6845;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6833 <= _1828;
        else
            _6833 <= _261;
    end
    assign _6856 = _371[1:1];
    assign _6857 = ~ _6856;
    assign _6852 = _1884[4:0];
    assign _6854 = _6852 == _3321;
    assign _6849 = _1884[5:5];
    assign _6851 = _6849 == _3796;
    assign _6855 = _6851 & _6854;
    assign _6858 = _6855 & _6857;
    assign _6859 = _6858 ? _1803 : _6848;
    assign _6860 = _4913 ? _6859 : _6848;
    assign _262 = _6860;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6848 <= _1828;
        else
            _6848 <= _262;
    end
    assign _6871 = _371[1:1];
    assign _6872 = ~ _6871;
    assign _6867 = _1884[4:0];
    assign _6869 = _6867 == _3327;
    assign _6864 = _1884[5:5];
    assign _6866 = _6864 == _3796;
    assign _6870 = _6866 & _6869;
    assign _6873 = _6870 & _6872;
    assign _6874 = _6873 ? _1803 : _6863;
    assign _6875 = _4913 ? _6874 : _6863;
    assign _263 = _6875;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6863 <= _1828;
        else
            _6863 <= _263;
    end
    assign _6886 = _371[1:1];
    assign _6887 = ~ _6886;
    assign _6882 = _1884[4:0];
    assign _6884 = _6882 == _3333;
    assign _6879 = _1884[5:5];
    assign _6881 = _6879 == _3796;
    assign _6885 = _6881 & _6884;
    assign _6888 = _6885 & _6887;
    assign _6889 = _6888 ? _1803 : _6878;
    assign _6890 = _4913 ? _6889 : _6878;
    assign _264 = _6890;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6878 <= _1828;
        else
            _6878 <= _264;
    end
    assign _6998 = { _6878,
                     _6863,
                     _6848,
                     _6833 };
    assign _6991 = g_crc_0[30:0];
    assign _6993 = { _6991,
                     _1591 };
    assign _6984 = g_crc_0[31:31];
    assign _6985 = _4788 ^ _6984;
    assign _6987 = _6985 ? _6960 : _1792;
    assign _6981 = g_crc_0[30:0];
    assign _6983 = { _6981,
                     _1591 };
    assign _6988 = _6983 ^ _6987;
    assign _6973 = g_cnt_0[5:0];
    assign _6978 = _6973 < _6977;
    assign _6979 = ~ _6978;
    assign _6968 = g_cnt_0[15:6];
    assign _6970 = _6968 == _1603;
    assign _6971 = ~ _6970;
    assign _6967 = ~ _5679;
    assign _6972 = _6967 | _6971;
    assign _6980 = _6972 | _6979;
    assign _6989 = _6980 ? _6988 : _6966;
    assign _6990 = _2217 ? _6989 : _6966;
    assign _6994 = _5732 ? _6993 : _6990;
    assign _6995 = _2190 ? _6994 : _6966;
    assign _6996 = _4797 ? _6966 : _6995;
    assign _6901 = _371[1:1];
    assign _6902 = ~ _6901;
    assign _6897 = _1884[4:0];
    assign _6899 = _6897 == _3291;
    assign _6894 = _1884[5:5];
    assign _6896 = _6894 == _3796;
    assign _6900 = _6896 & _6899;
    assign _6903 = _6900 & _6902;
    assign _6904 = _6903 ? _1803 : _6893;
    assign _6905 = _4913 ? _6904 : _6893;
    assign _265 = _6905;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6893 <= _1828;
        else
            _6893 <= _265;
    end
    assign _6916 = _371[1:1];
    assign _6917 = ~ _6916;
    assign _6912 = _1884[4:0];
    assign _6914 = _6912 == _3297;
    assign _6909 = _1884[5:5];
    assign _6911 = _6909 == _3796;
    assign _6915 = _6911 & _6914;
    assign _6918 = _6915 & _6917;
    assign _6919 = _6918 ? _1803 : _6908;
    assign _6920 = _4913 ? _6919 : _6908;
    assign _266 = _6920;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6908 <= _1828;
        else
            _6908 <= _266;
    end
    assign _6931 = _371[1:1];
    assign _6932 = ~ _6931;
    assign _6927 = _1884[4:0];
    assign _6929 = _6927 == _3303;
    assign _6924 = _1884[5:5];
    assign _6926 = _6924 == _3796;
    assign _6930 = _6926 & _6929;
    assign _6933 = _6930 & _6932;
    assign _6934 = _6933 ? _1803 : _6923;
    assign _6935 = _4913 ? _6934 : _6923;
    assign _267 = _6935;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6923 <= _1828;
        else
            _6923 <= _267;
    end
    assign _6946 = _371[1:1];
    assign _6947 = ~ _6946;
    assign _6942 = _1884[4:0];
    assign _6944 = _6942 == _3309;
    assign _6939 = _1884[5:5];
    assign _6941 = _6939 == _3796;
    assign _6945 = _6941 & _6944;
    assign _6948 = _6945 & _6947;
    assign _6949 = _6948 ? _1803 : _6938;
    assign _6950 = _4913 ? _6949 : _6938;
    assign _268 = _6950;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6938 <= _1828;
        else
            _6938 <= _268;
    end
    assign _6960 = { _6938,
                     _6923,
                     _6908,
                     _6893 };
    assign _6957 = g_crc_0[31:31];
    assign _6958 = _6526 ^ _6957;
    assign _6961 = _6958 ? _6960 : _1792;
    assign _6954 = g_crc_0[30:0];
    assign _6956 = { _6954,
                     _1591 };
    assign _6962 = _6956 ^ _6961;
    assign _6951 = g_crc_0[30:0];
    assign _6953 = { _6951,
                     _1591 };
    assign _6963 = g_data_left_0 ? _6962 : _6953;
    assign _6964 = _2189 ? g_crc_0 : _6963;
    assign _6965 = _2280 ? _6964 : g_crc_0;
    assign _6966 = _2272 ? _6965 : g_crc_0;
    assign _6997 = _2176 ? _6996 : _6966;
    assign _6999 = _2238 ? _6998 : _6997;
    assign _7001 = _3638 ? _1792 : _6999;
    assign _269 = _7001;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc_0 <= _1792;
        else
            g_crc_0 <= _269;
    end
    assign _5736 = g_crc_0[31:31];
    assign _5738 = _5736 ^ _5737;
    assign _6525 = g_data_left_0 ? _6524 : _5738;
    assign _6526 = _2189 ? _4794 : _6525;
    always @* begin
        case (_1985)
        0:
            _7014 = _6526;
        1:
            _7014 = _7012;
        2:
            _7014 = _7013;
        default:
            _7014 = _6526;
        endcase
    end
    assign _7015 = _2280 ? _7014 : _3796;
    assign _7016 = _2272 ? _7015 : f_lane1_out;
    assign _2172 = f_strobes[7:7];
    assign _2171 = f_strobes[6:6];
    assign _2170 = f_strobes[5:5];
    assign _2169 = f_strobes[4:4];
    assign _2168 = f_strobes[3:3];
    assign _2167 = f_strobes[2:2];
    assign _2166 = f_strobes[1:1];
    assign _2165 = f_strobes[0:0];
    assign _2161 = _1958[6:4];
    always @* begin
        case (_2161)
        0:
            f_samp1 = _2165;
        1:
            f_samp1 = _2166;
        2:
            f_samp1 = _2167;
        3:
            f_samp1 = _2168;
        4:
            f_samp1 = _2169;
        5:
            f_samp1 = _2170;
        6:
            f_samp1 = _2171;
        default:
            f_samp1 = _2172;
        endcase
    end
    assign _2158 = ~ _2152;
    assign _2159 = _2155 & _2158;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2155 <= _1591;
        else
            _2155 <= _2152;
    end
    assign _2156 = ~ _2155;
    assign _2148 = _448[7:7];
    assign _2147 = _448[6:6];
    assign _2146 = _448[5:5];
    assign _2145 = _448[4:4];
    assign _2144 = _448[3:3];
    assign _2143 = _448[2:2];
    assign _2142 = _448[1:1];
    assign _2141 = _448[0:0];
    assign _2140 = _1964[2:0];
    always @* begin
        case (_2140)
        0:
            _2149 = _2141;
        1:
            _2149 = _2142;
        2:
            _2149 = _2143;
        3:
            _2149 = _2144;
        4:
            _2149 = _2145;
        5:
            _2149 = _2146;
        6:
            _2149 = _2147;
        default:
            _2149 = _2148;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2152 <= _1591;
        else
            _2152 <= _2149;
    end
    assign _2157 = _2152 & _2156;
    assign _2139 = _1952[2:2];
    assign _2160 = _2139 ? _2159 : _2157;
    assign _2174 = _1960 ? f_samp1 : _2160;
    assign _2267 = g_ph_0 == _1717;
    assign _2264 = ~ _2114;
    assign _2263 = ~ _2108;
    assign _2265 = _2263 & _2264;
    assign _2268 = _2265 & _2267;
    assign _2269 = _1999 ? vdd : _2268;
    assign _2262 = ~ _1993;
    assign _2270 = _2262 & _2269;
    assign _2271 = _1961 ? _2174 : _2270;
    assign _7008 = ~ _2271;
    assign _7005 = _1985 == _1820;
    assign _7002 = ~ _1953;
    assign _7003 = _1949 & _7002;
    assign _7006 = _7003 & _7005;
    assign _7007 = _7006 & _2175;
    assign _7009 = _7007 & _7008;
    assign _7017 = _7009 ? _6498 : _7016;
    assign _7019 = _3633 ? _3796 : _7017;
    assign _7021 = _2247 ? _3796 : _7019;
    assign _7023 = _2238 ? _3796 : _7021;
    assign _7025 = _3638 ? _3796 : _7023;
    assign _270 = _7025;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _270;
    end
    assign _3631 = _1977 == f_lane1_out;
    assign _3632 = ~ _3631;
    assign _3627 = _1985 == _1820;
    assign _3628 = ~ _3627;
    assign _3624 = ~ _1955;
    assign _3622 = _1952[6:6];
    assign _3620 = ~ _1953;
    assign _3621 = _1949 & _3620;
    assign _3623 = _3621 & _3622;
    assign _3625 = _3623 & _3624;
    assign _3629 = _3625 & _3628;
    assign _3630 = _3629 & _2175;
    assign _3633 = _3630 & _3632;
    assign _3634 = _3633 | _2247;
    assign _3635 = _3634 | _2238;
    assign _3639 = _3635 | _3638;
    assign _7028 = _3639 ? _1591 : _7026;
    assign _271 = _7028;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_ck_slot <= _1591;
        else
            g_ck_slot <= _271;
    end
    assign _3643 = ~ _1955;
    assign _3641 = _1958[0:0];
    assign _3640 = ~ _1953;
    assign _3642 = _3640 & _3641;
    assign _3644 = _3642 & _3643;
    assign _3646 = _3644 & _1949;
    assign _3650 = _3646 & g_ck_slot;
    assign _3651 = _3650 & _2175;
    assign f_strobe1 = _3651 & _3652;
    assign _3693 = ~ _2686;
    assign _3686 = _2687 & _3685;
    assign _7029 = _3686 ? _2695 : g_ck_slot_0;
    assign _3675 = _3674 | _2662;
    assign _3676 = _3675 | _2653;
    assign _3680 = _3676 | _3679;
    assign _7031 = _3680 ? _1591 : _7029;
    assign _272 = _7031;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_ck_slot_0 <= _1591;
        else
            g_ck_slot_0 <= _272;
    end
    assign _3684 = ~ _2376;
    assign _3682 = _2379[0:0];
    assign _3681 = ~ _2374;
    assign _3683 = _3681 & _3682;
    assign _3685 = _3683 & _3684;
    assign _3687 = _3685 & _2370;
    assign _3691 = _3687 & g_ck_slot_0;
    assign _3692 = _3691 & _2590;
    assign f_strobe0 = _3692 & _3693;
    assign _7032 = f_strobe0 | f_strobe1;
    assign _273 = _7032;
    assign _7046 = f_strobes[6:0];
    assign _7047 = { _7046,
                     _273 };
    assign _7041 = f_lane_cmd == _3487;
    assign _7042 = _7041 & _1953;
    assign _7043 = _7042 & _1959;
    assign _7037 = f_lane_cmd == _3463;
    assign _7038 = _7037 & _2374;
    assign _7039 = _7038 & _2380;
    assign _7044 = _7039 | _7043;
    assign _7034 = f_lane_cmd == _3481;
    assign _7035 = _7034 | _3533;
    assign _7045 = _7035 | _7044;
    assign _274 = _7045;
    assign _7049 = _274 ? _1828 : _7047;
    assign _275 = _7049;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_strobes <= _1828;
        else
            f_strobes <= _275;
    end
    assign _2580 = f_strobes[0:0];
    assign _2579 = _2379[6:4];
    always @* begin
        case (_2579)
        0:
            f_samp0 = _2580;
        1:
            f_samp0 = _2581;
        2:
            f_samp0 = _2582;
        3:
            f_samp0 = _2583;
        4:
            f_samp0 = _2584;
        5:
            f_samp0 = _2585;
        6:
            f_samp0 = _2586;
        default:
            f_samp0 = _2587;
        endcase
    end
    assign _2576 = ~ _2570;
    assign _2577 = _2573 & _2576;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2573 <= _1591;
        else
            _2573 <= _2570;
    end
    assign _2574 = ~ _2573;
    assign _2566 = _448[7:7];
    assign _2565 = _448[6:6];
    assign _2564 = _448[5:5];
    assign _2563 = _448[4:4];
    assign _2562 = _448[3:3];
    assign _2561 = _448[2:2];
    assign _2560 = _448[1:1];
    assign _2559 = _448[0:0];
    assign _2558 = _2385[2:0];
    always @* begin
        case (_2558)
        0:
            _2567 = _2559;
        1:
            _2567 = _2560;
        2:
            _2567 = _2561;
        3:
            _2567 = _2562;
        4:
            _2567 = _2563;
        5:
            _2567 = _2564;
        6:
            _2567 = _2565;
        default:
            _2567 = _2566;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2570 <= _1591;
        else
            _2570 <= _2567;
    end
    assign _2575 = _2570 & _2574;
    assign _2557 = _2373[2:2];
    assign _2578 = _2557 ? _2577 : _2575;
    assign _2589 = _2381 ? f_samp0 : _2578;
    assign _2682 = g_ph == _1717;
    assign _2679 = ~ _2532;
    assign _2678 = ~ _2526;
    assign _2680 = _2678 & _2679;
    assign _2683 = _2680 & _2682;
    assign _2684 = _2420 ? vdd : _2683;
    assign _2677 = ~ _2414;
    assign _2685 = _2677 & _2684;
    assign _2686 = _2382 ? _2589 : _2685;
    assign _2675 = ~ _2374;
    assign _2748 = f_pkt_addr0 < _1932;
    assign _2749 = ~ _2748;
    assign _2743 = { gnd,
                     _2727 };
    assign _7057 = _371[0:0];
    assign _7058 = ~ _7057;
    assign _7053 = _1884[4:0];
    assign _7055 = _7053 == _3387;
    assign _7050 = _1884[5:5];
    assign _7052 = _7050 == _1591;
    assign _7056 = _7052 & _7055;
    assign _7059 = _7056 & _7058;
    assign _7060 = _7059 ? _1803 : _2740;
    assign _7061 = _4913 ? _7060 : _2740;
    assign _276 = _7061;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2740 <= _1828;
        else
            _2740 <= _276;
    end
    assign _7069 = _371[0:0];
    assign _7070 = ~ _7069;
    assign _7065 = _1884[4:0];
    assign _7067 = _7065 == _3393;
    assign _7062 = _1884[5:5];
    assign _7064 = _7062 == _1591;
    assign _7068 = _7064 & _7067;
    assign _7071 = _7068 & _7070;
    assign _7072 = _7071 ? _1803 : _2736;
    assign _7073 = _4913 ? _7072 : _2736;
    assign _277 = _7073;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2736 <= _1828;
        else
            _2736 <= _277;
    end
    assign _2737 = _2736[3:0];
    assign _2741 = { _2737,
                     _2740 };
    assign _2742 = { gnd,
                     _2741 };
    assign f_pkt_addr0 = _2742 + _2743;
    assign _2745 = f_pkt_addr0[12:12];
    assign _2746 = ~ _2745;
    assign _7081 = _371[0:0];
    assign _7082 = ~ _7081;
    assign _7077 = _1884[4:0];
    assign _7079 = _7077 == _3399;
    assign _7074 = _1884[5:5];
    assign _7076 = _7074 == _1591;
    assign _7080 = _7076 & _7079;
    assign _7083 = _7080 & _7082;
    assign _7084 = _7083 ? _1803 : _2731;
    assign _7085 = _4913 ? _7084 : _2731;
    assign _278 = _7085;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2731 <= _1828;
        else
            _2731 <= _278;
    end
    assign _2728 = _2668[3:0];
    assign _2732 = { _2728,
                     _2731 };
    assign _7170 = _2727 + _6570;
    assign _7167 = _2727 + _6570;
    assign _7165 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7168 = _7165 ? _7167 : _2727;
    assign _2899 = _2254 & _1953;
    assign _2900 = _2899 & f_pkt_wv1;
    assign _2358 = f_pkt_addr1 < _1932;
    assign _2359 = ~ _2358;
    assign _2353 = { gnd,
                     _2337 };
    assign _7093 = _371[1:1];
    assign _7094 = ~ _7093;
    assign _7089 = _1884[4:0];
    assign _7091 = _7089 == _3387;
    assign _7086 = _1884[5:5];
    assign _7088 = _7086 == _3796;
    assign _7092 = _7088 & _7091;
    assign _7095 = _7092 & _7094;
    assign _7096 = _7095 ? _1803 : _2350;
    assign _7097 = _4913 ? _7096 : _2350;
    assign _279 = _7097;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2350 <= _1828;
        else
            _2350 <= _279;
    end
    assign _7105 = _371[1:1];
    assign _7106 = ~ _7105;
    assign _7101 = _1884[4:0];
    assign _7103 = _7101 == _3393;
    assign _7098 = _1884[5:5];
    assign _7100 = _7098 == _3796;
    assign _7104 = _7100 & _7103;
    assign _7107 = _7104 & _7106;
    assign _7108 = _7107 ? _1803 : _2346;
    assign _7109 = _4913 ? _7108 : _2346;
    assign _280 = _7109;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2346 <= _1828;
        else
            _2346 <= _280;
    end
    assign _2347 = _2346[3:0];
    assign _2351 = { _2347,
                     _2350 };
    assign _2352 = { gnd,
                     _2351 };
    assign f_pkt_addr1 = _2352 + _2353;
    assign _2355 = f_pkt_addr1[12:12];
    assign _2356 = ~ _2355;
    assign _7117 = _371[1:1];
    assign _7118 = ~ _7117;
    assign _7113 = _1884[4:0];
    assign _7115 = _7113 == _3399;
    assign _7110 = _1884[5:5];
    assign _7112 = _7110 == _3796;
    assign _7116 = _7112 & _7115;
    assign _7119 = _7116 & _7118;
    assign _7120 = _7119 ? _1803 : _2341;
    assign _7121 = _4913 ? _7120 : _2341;
    assign _281 = _7121;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2341 <= _1828;
        else
            _2341 <= _281;
    end
    assign _2338 = _2253[3:0];
    assign _2342 = { _2338,
                     _2341 };
    assign _7135 = _2337 + _6570;
    assign _7132 = _2337 + _6570;
    assign _7130 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7133 = _7130 ? _7132 : _2337;
    assign _2331 = _2329 == _1819;
    assign f_pkt_wr1 = f_rmw_go & _2331;
    assign _7123 = f_pkt_wr1 ? _1591 : f_pkt_wv1;
    assign _7125 = f_pkt_acc1 ? _3796 : _7123;
    assign _7127 = f_spec_we ? _1591 : _7125;
    assign _282 = _7127;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wv1 <= _1591;
        else
            f_pkt_wv1 <= _282;
    end
    assign _2304 = ~ f_pkt_wv1;
    assign _2333 = _2304 | f_pkt_wr1;
    assign _2299 = _2254 & _1953;
    assign _2293 = ~ g_rx_push;
    assign _2287 = g_bitpos_0 + _3463;
    assign _2282 = ~ _2189;
    assign g_tx_bit_0 = _2272 & _2280;
    assign _2283 = g_tx_bit_0 & _2282;
    assign _2284 = _2283 & g_data_left_0;
    assign _2285 = _2230 | _2284;
    assign _2288 = _2285 ? _2287 : g_bitpos_0;
    assign _2290 = _2288 == _1599;
    assign _2291 = ~ _2290;
    assign _2249 = ~ _2239;
    assign _2248 = _2247 & _1953;
    assign _2250 = _2248 & _2249;
    assign _2292 = _2250 & _2291;
    assign _2294 = _2292 & _2293;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2297 <= _1591;
        else
            _2297 <= _2294;
    end
    assign _2240 = _2238 & _2239;
    assign _2241 = ~ _2240;
    assign _2235 = g_bitpos_0 == _3499;
    assign g_rx_push = _2230 & _2235;
    assign _2242 = g_rx_push & _2241;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_push_r <= _1591;
        else
            g_push_r <= _2242;
    end
    assign _2298 = g_push_r | _2297;
    assign f_pkt_push1 = _2298 & _2299;
    assign _2334 = f_pkt_push1 & _2333;
    assign f_pkt_acc1 = _2334 & _2360;
    assign _7136 = f_pkt_acc1 ? _7135 : _7133;
    assign _7138 = _7129 ? _1835 : _7136;
    assign _283 = _7138;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2337 <= _1835;
        else
            _2337 <= _283;
    end
    assign _2343 = _2337 < _2342;
    assign _2357 = _2343 & _2356;
    assign _2360 = _2357 & _2359;
    assign _7145 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7147 = _7129 ? _1591 : _7145;
    assign _7149 = _7144 ? _1591 : _7147;
    assign _284 = _7149;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2895 <= _1591;
        else
            _2895 <= _284;
    end
    assign _2896 = ~ _2895;
    assign _2891 = ~ _2890;
    assign _7151 = _7129 ? _3796 : _2884;
    assign _7153 = _7144 ? _1591 : _7151;
    assign _285 = _7153;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2884 <= _1591;
        else
            _2884 <= _285;
    end
    assign _2880 = ~ _1953;
    assign _2881 = _2254 & _2880;
    assign _2885 = _2881 & _2884;
    assign _2887 = _2885 & _2886;
    assign _2892 = _2887 & _2891;
    assign _2897 = _2892 & _2896;
    assign f_pkt_tx_req1 = _2897 & _2360;
    assign _2901 = f_pkt_tx_req1 | _2900;
    assign _2873 = _2669 & _2374;
    assign _2874 = _2873 & f_pkt_wv0;
    assign _2877 = f_pkt_tx_req0 | _2874;
    assign _2878 = ~ _2877;
    assign _2879 = _2853 & _2878;
    assign f_pkt_g1 = _2879 & _2901;
    assign _7156 = f_pkt_g1 ? _1819 : _1820;
    assign _7158 = f_pkt_g0 ? _3725 : _7156;
    assign _286 = _7158;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2329 <= _3725;
        else
            _2329 <= _286;
    end
    assign _2721 = _2329 == _3725;
    assign _2325 = ~ _2324;
    assign f_rmw_go = _2307 & _2325;
    assign f_pkt_wr0 = f_rmw_go & _2721;
    assign _7160 = f_pkt_wr0 ? _1591 : f_pkt_wv0;
    assign _7162 = f_pkt_acc0 ? _3796 : _7160;
    assign _7164 = f_spec_we ? _1591 : _7162;
    assign _287 = _7164;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wv0 <= _1591;
        else
            f_pkt_wv0 <= _287;
    end
    assign _2719 = ~ f_pkt_wv0;
    assign _2723 = _2719 | f_pkt_wr0;
    assign _2714 = _2669 & _2374;
    assign f_pkt_push0 = _2713 & _2714;
    assign _2724 = f_pkt_push0 & _2723;
    assign f_pkt_acc0 = _2724 & _2750;
    assign _7171 = f_pkt_acc0 ? _7170 : _7168;
    assign _7173 = _6251 ? _1835 : _7171;
    assign _288 = _7173;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2727 <= _1835;
        else
            _2727 <= _288;
    end
    assign _2733 = _2727 < _2732;
    assign _2747 = _2733 & _2746;
    assign _2750 = _2747 & _2749;
    assign _7545 = ~ _2750;
    assign _7174 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7176 = _6251 ? _1591 : _7174;
    assign _7178 = _6249 ? _1591 : _7176;
    assign _289 = _7178;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2869 <= _1591;
        else
            _2869 <= _289;
    end
    assign _7538 = _2869 ? _3796 : _2864;
    assign _290 = _2864;
    assign _4653 = ~ _290;
    assign _4651 = ~ _2374;
    assign _4652 = _2669 & _4651;
    assign _4654 = _4652 ? _4653 : f_tx_empty;
    assign _4678 = ~ _4654;
    assign _7186 = g_bitpos + _3463;
    assign _7187 = _2645 ? _7186 : _7184;
    assign _7188 = _2632 ? _7187 : _7184;
    assign _7189 = _2605 ? _7188 : _7184;
    assign _7190 = _4756 ? _7184 : _7189;
    assign _7180 = g_bitpos + _3463;
    assign _7181 = g_data_left ? _7180 : g_bitpos;
    assign _7182 = _2604 ? g_bitpos : _7181;
    assign _7183 = _2695 ? _7182 : g_bitpos;
    assign _7184 = _2687 ? _7183 : g_bitpos;
    assign _7191 = _2591 ? _7190 : _7184;
    assign _7193 = _2653 ? _1599 : _7191;
    assign _291 = _7193;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_bitpos <= _1599;
        else
            g_bitpos <= _291;
    end
    assign _4648 = g_bitpos == _1599;
    assign _7213 = _7212 ? _7210 : g_lim;
    assign _7214 = g_len_cap ? _7213 : g_lim;
    assign _292 = _7214;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_lim <= _1828;
        else
            g_lim <= _292;
    end
    assign _2629 = { _1828,
                     g_lim };
    assign _7222 = _371[0:0];
    assign _7223 = ~ _7222;
    assign _7218 = _1884[4:0];
    assign _7220 = _7218 == _3363;
    assign _7215 = _1884[5:5];
    assign _7217 = _7215 == _1591;
    assign _7221 = _7217 & _7220;
    assign _7224 = _7221 & _7223;
    assign _7225 = _7224 ? _1803 : _2623;
    assign _7226 = _4913 ? _7225 : _2623;
    assign _293 = _7226;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2623 <= _1828;
        else
            _2623 <= _293;
    end
    assign _7234 = _371[0:0];
    assign _7235 = ~ _7234;
    assign _7230 = _1884[4:0];
    assign _7232 = _7230 == _3369;
    assign _7227 = _1884[5:5];
    assign _7229 = _7227 == _1591;
    assign _7233 = _7229 & _7232;
    assign _7236 = _7233 & _7235;
    assign _7237 = _7236 ? _1803 : _2620;
    assign _7238 = _4913 ? _7237 : _2620;
    assign _294 = _7238;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2620 <= _1828;
        else
            _2620 <= _294;
    end
    assign _2624 = { _2620,
                     _2623 };
    assign _7205 = g_sr[3:0];
    assign _7246 = _371[0:0];
    assign _7247 = ~ _7246;
    assign _7242 = _1884[4:0];
    assign _7244 = _7242 == _3381;
    assign _7239 = _1884[5:5];
    assign _7241 = _7239 == _1591;
    assign _7245 = _7241 & _7244;
    assign _7248 = _7245 & _7247;
    assign _7249 = _7248 ? _1803 : _7203;
    assign _7250 = _4913 ? _7249 : _7203;
    assign _295 = _7250;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7203 <= _1828;
        else
            _7203 <= _295;
    end
    assign _7204 = _7203[3:0];
    assign _7206 = _7204 < _7205;
    assign _7207 = _7206 ? _7204 : _7205;
    assign _7209 = { _1591,
                     _7207,
                     _1599 };
    assign _2641 = _2640[5:0];
    assign _7199 = { _3725,
                     _2641 };
    assign _7210 = _7199 + _7209;
    assign _7211 = { _1828,
                     _7210 };
    assign _7212 = _7211 < _2624;
    assign _7284 = _7212 ? _3796 : g_len_known;
    assign _7258 = _371[0:0];
    assign _7259 = ~ _7258;
    assign _7254 = _1884[4:0];
    assign _7256 = _7254 == _3375;
    assign _7251 = _1884[5:5];
    assign _7253 = _7251 == _1591;
    assign _7257 = _7253 & _7256;
    assign _7260 = _7257 & _7259;
    assign _7261 = _7260 ? _1803 : _6470;
    assign _7262 = _4913 ? _7261 : _6470;
    assign _296 = _7262;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6470 <= _1828;
        else
            _6470 <= _296;
    end
    assign _6471 = _6470[5:0];
    assign _7270 = g_cnt[5:0];
    assign _7271 = _7270 == _6471;
    assign _7266 = g_cnt[15:6];
    assign _7268 = _7266 == _1603;
    assign _7264 = ~ _5786;
    assign _7263 = _2640[7:7];
    assign _7265 = _7263 & _7264;
    assign _7269 = _7265 & _7268;
    assign _7272 = _7269 & _7271;
    assign _7274 = _7272 ? _3796 : g_len_cap;
    assign _7275 = _2632 ? _7274 : g_len_cap;
    assign _7276 = _2605 ? _7275 : g_len_cap;
    assign _7277 = _4756 ? g_len_cap : _7276;
    assign _7278 = _2591 ? _7277 : g_len_cap;
    assign _7280 = g_len_cap ? _1591 : _7278;
    assign _7282 = _2653 ? _1591 : _7280;
    assign _297 = _7282;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_cap <= _1591;
        else
            g_len_cap <= _297;
    end
    assign _7285 = g_len_cap ? _7284 : g_len_known;
    assign _7287 = _2653 ? _1591 : _7285;
    assign _298 = _7287;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_known <= _1591;
        else
            g_len_known <= _298;
    end
    assign _2630 = g_len_known ? _2629 : _2624;
    assign _7527 = g_cnt + _8416;
    assign _7528 = _2632 ? _7527 : _7525;
    assign _7529 = _2605 ? _7528 : _7525;
    assign _7530 = _4756 ? _7525 : _7529;
    assign _7521 = g_cnt + _8416;
    assign _7522 = g_data_left ? _7521 : g_cnt;
    assign _7523 = _2604 ? g_cnt : _7522;
    assign _7298 = _371[0:0];
    assign _7299 = ~ _7298;
    assign _7294 = _1884[4:0];
    assign _7296 = _7294 == _3279;
    assign _7291 = _1884[5:5];
    assign _7293 = _7291 == _1591;
    assign _7297 = _7293 & _7296;
    assign _7300 = _7297 & _7299;
    assign _7301 = _7300 ? _1803 : _7290;
    assign _7302 = _4913 ? _7301 : _7290;
    assign _299 = _7302;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7290 <= _1828;
        else
            _7290 <= _299;
    end
    assign _7516 = _7290[5:0];
    assign _7511 = g_left - _5756;
    assign _5828 = ~ g_data_left;
    assign _2654 = _2379[7:7];
    assign _7500 = _2374 & _2654;
    assign _7310 = _371[0:0];
    assign _7311 = ~ _7310;
    assign _7306 = _1884[4:0];
    assign _7308 = _7306 == _3351;
    assign _7303 = _1884[5:5];
    assign _7305 = _7303 == _1591;
    assign _7309 = _7305 & _7308;
    assign _7312 = _7309 & _7311;
    assign _7313 = _7312 ? _1803 : _5807;
    assign _7314 = _4913 ? _7313 : _5807;
    assign _300 = _7314;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5807 <= _1828;
        else
            _5807 <= _300;
    end
    assign _7322 = _371[0:0];
    assign _7323 = ~ _7322;
    assign _7318 = _1884[4:0];
    assign _7320 = _7318 == _3357;
    assign _7315 = _1884[5:5];
    assign _7317 = _7315 == _1591;
    assign _7321 = _7317 & _7320;
    assign _7324 = _7321 & _7323;
    assign _7325 = _7324 ? _1803 : _5804;
    assign _7326 = _4913 ? _7325 : _5804;
    assign _301 = _7326;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5804 <= _1828;
        else
            _5804 <= _301;
    end
    assign _5808 = { _5804,
                     _5807 };
    assign _7334 = _371[0:0];
    assign _7335 = ~ _7334;
    assign _7330 = _1884[4:0];
    assign _7332 = _7330 == _3339;
    assign _7327 = _1884[5:5];
    assign _7329 = _7327 == _1591;
    assign _7333 = _7329 & _7332;
    assign _7336 = _7333 & _7335;
    assign _7337 = _7336 ? _1803 : _5799;
    assign _7338 = _4913 ? _7337 : _5799;
    assign _302 = _7338;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5799 <= _1828;
        else
            _5799 <= _302;
    end
    assign _7346 = _371[0:0];
    assign _7347 = ~ _7346;
    assign _7342 = _1884[4:0];
    assign _7344 = _7342 == _3345;
    assign _7339 = _1884[5:5];
    assign _7341 = _7339 == _1591;
    assign _7345 = _7341 & _7344;
    assign _7348 = _7345 & _7347;
    assign _7349 = _7348 ? _1803 : _5796;
    assign _7350 = _4913 ? _7349 : _5796;
    assign _303 = _7350;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5796 <= _1828;
        else
            _5796 <= _303;
    end
    assign _5800 = { _5796,
                     _5799 };
    assign _7352 = _2406 == _1819;
    assign _7353 = _7352 ? _2398 : g_prev;
    assign _7354 = _2591 ? _7353 : g_prev;
    assign _7356 = _2653 ? _3796 : _7354;
    assign _304 = _7356;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_prev <= vdd;
        else
            g_prev <= _304;
    end
    assign _4746 = _2398 == g_prev;
    assign _7358 = _7357 ? _2398 : _4742;
    assign _7359 = _2591 ? _4742 : _7358;
    assign _305 = _7359;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4742 <= _1591;
        else
            _4742 <= _305;
    end
    assign _4738 = ~ _2506;
    assign _2505 = ~ g_slip;
    assign _2500 = _2497[17:0];
    assign _2496 = 19'b0000000000000000000;
    assign _2494 = _2434 + _2436;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2497 <= _2496;
        else
            _2497 <= _2494;
    end
    assign _2498 = _2497[18:18];
    assign _2499 = ~ _2498;
    assign _2501 = { _2499,
                     _2500 };
    assign _2492 = _2484[17:0];
    assign _2490 = _2484[18:18];
    assign _2491 = ~ _2490;
    assign _2493 = { _2491,
                     _2492 };
    assign _2502 = _2493 < _2501;
    assign _2487 = _2484[17:0];
    assign _2482 = ~ _2462;
    assign _2481 = ~ _2480;
    assign _2483 = _2481 & _2482;
    assign _2477 = { gnd,
                     g_ph };
    assign _2470 = g_ph == _1717;
    assign _2471 = { _2470,
                     _2470 };
    assign _2472 = { _2471,
                     _2471 };
    assign _2473 = { _2472,
                     _2472 };
    assign _2474 = { _2473,
                     _2473 };
    assign _2475 = { _2474,
                     _2470 };
    assign _2468 = { gnd,
                     _2467 };
    assign _2476 = _2468 | _2475;
    assign _2461 = ~ _2460;
    assign _7443 = ~ g_hoff;
    assign _7440 = _2417 & _2405;
    assign _7441 = _7440 & _2408;
    assign _7442 = _7441 ? _2460 : g_hoff;
    assign _2528 = _2512 < g_ph;
    assign _2529 = ~ _2528;
    assign _2467 = g_ph - _8416;
    assign _7425 = g_ph + _8416;
    assign _7426 = _2532 ? _7425 : g_ph;
    assign _7427 = _2526 ? _2467 : _7426;
    assign _7429 = _2420 ? _1717 : _7427;
    assign _7430 = _2414 ? _2512 : _7429;
    assign _7432 = _7430 + _8416;
    assign _7408 = _7404 == _1672;
    assign _7400 = { gnd,
                     _2431 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7403 <= _1672;
        else
            _7403 <= _7400;
    end
    assign _7395 = 17'b00000000000000001;
    assign _7394 = { gnd,
                     _2431 };
    assign _7396 = _7394 - _7395;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7399 <= _1672;
        else
            _7399 <= _7396;
    end
    assign _7370 = _371[0:0];
    assign _7371 = ~ _7370;
    assign _7366 = _1884[4:0];
    assign _7368 = _7366 == _3255;
    assign _7363 = _1884[5:5];
    assign _7365 = _7363 == _1591;
    assign _7369 = _7365 & _7368;
    assign _7372 = _7369 & _7371;
    assign _7373 = _7372 ? _1803 : _7362;
    assign _7374 = _4913 ? _7373 : _7362;
    assign _306 = _7374;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7362 <= _1828;
        else
            _7362 <= _306;
    end
    assign _7412 = { gnd,
                     _7362 };
    assign _7414 = _7413[7:0];
    assign _7415 = _7410 ? _7414 : _7383;
    assign _7416 = _7380 ? _7415 : _7383;
    assign _7418 = _2653 ? _1828 : _7416;
    assign _307 = _7418;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7383 <= _1828;
        else
            _7383 <= _307;
    end
    assign _7411 = { gnd,
                     _7383 };
    assign _7413 = _7411 + _7412;
    assign _7419 = _7413[8:8];
    assign _7420 = _7410 ? _7419 : g_extra;
    assign _7421 = _7380 ? _7420 : g_extra;
    assign _7423 = _2653 ? _1591 : _7421;
    assign _308 = _7423;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_extra <= _1591;
        else
            g_extra <= _308;
    end
    assign _7404 = g_extra ? _7403 : _7399;
    assign _7390 = { gnd,
                     g_ph };
    assign _7405 = _7390 == _7404;
    assign _2531 = _2506 & _2530;
    assign _2532 = _2531 & g_hoff;
    assign _7388 = ~ _2532;
    assign _2525 = ~ g_hoff;
    assign _2524 = _2506 & _2523;
    assign _2526 = _2524 & _2525;
    assign _7387 = ~ _2526;
    assign _7389 = _7387 & _7388;
    assign _7406 = _7389 & _7405;
    assign _2418 = ~ _2408;
    assign _2419 = _2417 | _2418;
    assign _2420 = _2405 & _2419;
    assign _7409 = _2420 ? _7408 : _7406;
    assign _7385 = ~ _2414;
    assign _7384 = ~ _2382;
    assign _7386 = _7384 & _7385;
    assign _7410 = _7386 & _7409;
    assign _7434 = _7410 ? _1717 : _7432;
    assign _7379 = ~ _2382;
    assign _7376 = _2417 & _2405;
    assign _7375 = _2370 | _1042;
    assign _7377 = _7375 | _7376;
    assign _7378 = _7377 | _2673;
    assign _7380 = _7378 & _7379;
    assign _7435 = _7380 ? _7434 : g_ph;
    assign _7437 = _2653 ? _1717 : _7435;
    assign _309 = _7437;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_ph <= _1717;
        else
            g_ph <= _309;
    end
    assign _2527 = g_ph < _2512;
    assign _2455 = _2029[7:7];
    assign _2454 = _2029[6:6];
    assign _2453 = _2029[5:5];
    assign _2452 = _2029[4:4];
    assign _2451 = _2029[3:3];
    assign _2450 = _2029[2:2];
    assign _2449 = _2029[1:1];
    assign _2448 = _2029[0:0];
    always @* begin
        case (_2386)
        0:
            _2456 = _2448;
        1:
            _2456 = _2449;
        2:
            _2456 = _2450;
        3:
            _2456 = _2451;
        4:
            _2456 = _2452;
        5:
            _2456 = _2453;
        6:
            _2456 = _2454;
        default:
            _2456 = _2455;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2459 <= _1591;
        else
            _2459 <= _2456;
    end
    assign _2460 = _2459 == _2398;
    assign _2479 = ~ g_hoff;
    assign _2480 = _2479 & _2460;
    assign _2530 = _2480 ? _2529 : _2527;
    assign _2521 = _2484[17:0];
    assign _2519 = _2484[18:18];
    assign _2520 = ~ _2519;
    assign _2522 = { _2520,
                     _2521 };
    assign _2517 = _2514[17:0];
    assign _2508 = _2431[15:1];
    assign _2509 = { _1591,
                     _2508 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2512 <= _1717;
        else
            _2512 <= _2509;
    end
    assign _2514 = { gnd,
                     _2512,
                     _1819 };
    assign _2515 = _2514[18:18];
    assign _2516 = ~ _2515;
    assign _2518 = { _2516,
                     _2517 };
    assign _2523 = _2518 < _2522;
    assign _7438 = _2523 | _2530;
    assign _7439 = _2506 & _7438;
    assign _7444 = _7439 ? _7443 : _7442;
    assign _7445 = _2414 ? _2460 : _7444;
    assign _7447 = _2653 ? _1591 : _7445;
    assign _310 = _7447;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_hoff <= _1591;
        else
            g_hoff <= _310;
    end
    assign _2462 = g_hoff & _2461;
    assign _2478 = _2462 ? _2477 : _2476;
    assign _2484 = { _2478,
                     _2483,
                     vdd };
    assign _2485 = _2484[18:18];
    assign _2486 = ~ _2485;
    assign _2488 = { _2486,
                     _2487 };
    assign _2443 = _2440[17:0];
    assign _2436 = { _1599,
                     _2431 };
    assign _7455 = _371[0:0];
    assign _7456 = ~ _7455;
    assign _7451 = _1884[4:0];
    assign _7453 = _7451 == _3243;
    assign _7448 = _1884[5:5];
    assign _7450 = _7448 == _1591;
    assign _7454 = _7450 & _7453;
    assign _7457 = _7454 & _7456;
    assign _7458 = _7457 ? _1803 : _2430;
    assign _7459 = _4913 ? _7458 : _2430;
    assign _311 = _7459;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2430 <= _1828;
        else
            _2430 <= _311;
    end
    assign _7467 = _371[0:0];
    assign _7468 = ~ _7467;
    assign _7463 = _1884[4:0];
    assign _7465 = _7463 == _3249;
    assign _7460 = _1884[5:5];
    assign _7462 = _7460 == _1591;
    assign _7466 = _7462 & _7465;
    assign _7469 = _7466 & _7468;
    assign _7470 = _7469 ? _1803 : _2427;
    assign _7471 = _4913 ? _7470 : _2427;
    assign _312 = _7471;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2427 <= _1828;
        else
            _2427 <= _312;
    end
    assign _2431 = { _2427,
                     _2430 };
    assign _2432 = _2431[15:1];
    assign _2434 = { _3725,
                     _2432,
                     _3725 };
    assign _2437 = _2434 - _2436;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2440 <= _2496;
        else
            _2440 <= _2437;
    end
    assign _2441 = _2440[18:18];
    assign _2442 = ~ _2441;
    assign _2444 = { _2442,
                     _2443 };
    assign _2489 = _2444 < _2488;
    assign _2503 = _2489 & _2502;
    assign _1042 = g_mode == _3758;
    assign _2422 = _2370 | _1042;
    assign _2421 = _2405 & _2408;
    assign _2423 = _2421 & _2422;
    assign _2504 = _2423 & _2503;
    assign _2506 = _2504 & _2505;
    assign _7357 = _2506 | _2414;
    assign _7473 = _7357 ? _3796 : _4736;
    assign _7475 = _2591 ? _1591 : _7473;
    assign _7477 = _2653 ? _1591 : _7475;
    assign _313 = _7477;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4736 <= _1591;
        else
            _4736 <= _313;
    end
    assign _4732 = ~ _2382;
    assign _4733 = _2408 & _4732;
    assign _4737 = _4733 & _4736;
    assign _4739 = _4737 & _4738;
    assign _4743 = _4739 ? _4742 : _2398;
    assign _4731 = _2406 == _1819;
    assign _4747 = _4731 ? _4746 : _4743;
    assign _7478 = _2605 ? _5793 : g_sr;
    assign _7479 = _4756 ? g_sr : _7478;
    assign _7480 = _2591 ? _7479 : g_sr;
    assign _7482 = _2653 ? _1717 : _7480;
    assign _314 = _7482;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_sr <= _1717;
        else
            g_sr <= _314;
    end
    assign _5792 = g_sr[14:0];
    assign _5793 = { _5792,
                     _4747 };
    assign _5801 = _5793 ^ _5800;
    assign _5809 = _5801 & _5808;
    assign _5811 = _5809 == _1717;
    assign _7490 = _371[0:0];
    assign _7491 = ~ _7490;
    assign _7486 = _1884[4:0];
    assign _7488 = _7486 == _3285;
    assign _7483 = _1884[5:5];
    assign _7485 = _7483 == _1591;
    assign _7489 = _7485 & _7488;
    assign _7492 = _7489 & _7491;
    assign _7493 = _7492 ? _1803 : _2640;
    assign _7494 = _4913 ? _7493 : _2640;
    assign _315 = _7494;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2640 <= _1828;
        else
            _2640 <= _315;
    end
    assign _5786 = _2640[6:6];
    assign _5787 = ~ _5786;
    assign _5788 = _5787 | g_hunt;
    assign _5812 = _5788 & _5811;
    assign _7496 = _5812 ? _1591 : g_hunt;
    assign _7497 = _2605 ? _7496 : g_hunt;
    assign _7498 = _4756 ? g_hunt : _7497;
    assign _7499 = _2591 ? _7498 : g_hunt;
    assign _7501 = _2653 ? _7500 : _7499;
    assign _316 = _7501;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_hunt <= _1591;
        else
            g_hunt <= _316;
    end
    assign _5826 = ~ g_hunt;
    assign _5825 = _2591 & _2605;
    assign _5827 = _5825 & _5826;
    assign _5829 = _5827 & _5828;
    assign _5830 = _5829 & _2694;
    assign _7512 = _5830 ? _7511 : _7509;
    assign _2605 = ~ _2604;
    assign _7513 = _2605 ? _7512 : _7509;
    assign _7514 = _4756 ? _7509 : _7513;
    assign _7505 = g_left - _5756;
    assign _7506 = g_data_left ? g_left : _7505;
    assign _7507 = _2604 ? g_left : _7506;
    assign _7508 = _2695 ? _7507 : g_left;
    assign _7509 = _2687 ? _7508 : g_left;
    assign _7515 = _2591 ? _7514 : _7509;
    assign _7517 = _7503 ? _7516 : _7515;
    assign _7519 = _2653 ? _3160 : _7517;
    assign _317 = _7519;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_left <= _3160;
        else
            g_left <= _317;
    end
    assign _2693 = g_left == _3160;
    assign _2694 = ~ _2693;
    assign _2688 = _2604 | g_data_left;
    assign _2695 = _2688 | _2694;
    assign _7524 = _2695 ? _7523 : g_cnt;
    assign _7525 = _2687 ? _7524 : g_cnt;
    assign _7531 = _2591 ? _7530 : _7525;
    assign _7533 = _2653 ? _1717 : _7531;
    assign _318 = _7533;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_cnt <= _1717;
        else
            g_cnt <= _318;
    end
    assign g_data_left = g_cnt < _2630;
    assign _4645 = ~ _2604;
    assign _4646 = _4645 & g_data_left;
    assign _4649 = _4646 & _4648;
    assign _4677 = _2687 & _4649;
    assign _4679 = _4677 & _4678;
    assign _7534 = ~ _2374;
    assign _7535 = _2669 & _7534;
    assign _7536 = _7535 & _4679;
    assign _7540 = _7536 ? _1591 : _7538;
    assign _6251 = f_lane_cmd == _3463;
    assign _7542 = _6251 ? _1591 : _7540;
    assign _6247 = f_lane_cmd == _3481;
    assign _6245 = f_lane_cmd == _3469;
    assign _6248 = _6245 | _6247;
    assign _6249 = _6248 | _3533;
    assign _7544 = _6249 ? _1591 : _7542;
    assign _319 = _7544;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2864 <= _1591;
        else
            _2864 <= _319;
    end
    assign _7546 = _2864 | _7545;
    assign _320 = _7546;
    assign _2670 = ~ _2374;
    assign _2671 = _2669 & _2670;
    assign _2417 = g_mode == _1819;
    assign _2672 = _2417 & _2671;
    assign _2673 = _2672 & _320;
    assign _2674 = _2370 | _2673;
    assign _2676 = _2674 & _2675;
    assign _2687 = _2676 & _2686;
    assign _7564 = _2687 ? _7563 : g_run;
    assign _7582 = _2591 ? _7581 : _7564;
    assign _7584 = _2653 ? _1599 : _7582;
    assign _321 = _7584;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_run <= _1599;
        else
            g_run <= _321;
    end
    assign _2603 = g_run == _2602;
    assign _7592 = _371[0:0];
    assign _7593 = ~ _7592;
    assign _7588 = _1884[4:0];
    assign _7590 = _7588 == _3273;
    assign _7585 = _1884[5:5];
    assign _7587 = _7585 == _1591;
    assign _7591 = _7587 & _7590;
    assign _7594 = _7591 & _7593;
    assign _7595 = _7594 ? _1803 : _2594;
    assign _7596 = _4913 ? _7595 : _2594;
    assign _322 = _7596;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2594 <= _1828;
        else
            _2594 <= _322;
    end
    assign _2595 = _2594[1:0];
    assign _2597 = _2595 == _3725;
    assign _2598 = ~ _2597;
    assign _2604 = _2598 & _2603;
    assign _4756 = _2604 & _4755;
    assign _7609 = _4756 ? _7598 : _7608;
    assign _7598 = _2414 ? _1591 : g_slip;
    assign _7610 = _2591 ? _7609 : _7598;
    assign _7612 = _2653 ? _1591 : _7610;
    assign _323 = _7612;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_slip <= _1591;
        else
            g_slip <= _323;
    end
    assign _2408 = _2406 == _1820;
    assign _2404 = ~ _2382;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2401 <= _1591;
        else
            _2401 <= _2398;
    end
    assign _2394 = _448[7:7];
    assign _2393 = _448[6:6];
    assign _2392 = _448[5:5];
    assign _2391 = _448[4:4];
    assign _2390 = _448[3:3];
    assign _2389 = _448[2:2];
    assign _2388 = _448[1:1];
    assign _2387 = _448[0:0];
    assign _7620 = _371[0:0];
    assign _7621 = ~ _7620;
    assign _7616 = _1884[4:0];
    assign _7618 = _7616 == _3267;
    assign _7613 = _1884[5:5];
    assign _7615 = _7613 == _1591;
    assign _7619 = _7615 & _7618;
    assign _7622 = _7619 & _7621;
    assign _7623 = _7622 ? _1803 : _2385;
    assign _7624 = _4913 ? _7623 : _2385;
    assign _324 = _7624;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2385 <= _1828;
        else
            _2385 <= _324;
    end
    assign _2386 = _2385[5:3];
    always @* begin
        case (_2386)
        0:
            _2395 = _2387;
        1:
            _2395 = _2388;
        2:
            _2395 = _2389;
        3:
            _2395 = _2390;
        4:
            _2395 = _2391;
        5:
            _2395 = _2392;
        6:
            _2395 = _2393;
        default:
            _2395 = _2394;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2398 <= _1591;
        else
            _2398 <= _2395;
    end
    assign _2402 = _2398 ^ _2401;
    assign _2403 = _2374 & _2402;
    assign _2405 = _2403 & _2404;
    assign _2409 = _2405 & _2408;
    assign _2410 = _2409 & _2370;
    assign _2414 = _2410 & g_slip;
    assign _2415 = ~ _2414;
    assign _2556 = _2415 & _2555;
    assign _7632 = _371[0:0];
    assign _7633 = ~ _7632;
    assign _7628 = _1884[4:0];
    assign _7630 = _7628 == _3411;
    assign _7625 = _1884[5:5];
    assign _7627 = _7625 == _1591;
    assign _7631 = _7627 & _7630;
    assign _7634 = _7631 & _7633;
    assign _7635 = _7634 ? _1803 : _2379;
    assign _7636 = _4913 ? _7635 : _2379;
    assign _325 = _7636;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2379 <= _1828;
        else
            _2379 <= _325;
    end
    assign _2380 = _2379[3:3];
    assign _2381 = _2374 & _2380;
    assign _2382 = _2376 | _2381;
    assign _2590 = _2382 ? _2589 : _2556;
    assign _2406 = _2373[4:3];
    assign _3668 = _2406 == _1820;
    assign _3669 = ~ _3668;
    assign _2376 = _2373[1:1];
    assign _3665 = ~ _2376;
    assign _3663 = _2373[6:6];
    assign _7644 = _371[0:0];
    assign _7645 = ~ _7644;
    assign _7640 = _1884[4:0];
    assign _7642 = _7640 == _3261;
    assign _7637 = _1884[5:5];
    assign _7639 = _7637 == _1591;
    assign _7643 = _7639 & _7642;
    assign _7646 = _7643 & _7645;
    assign _7647 = _7646 ? _1803 : _2373;
    assign _7648 = _4913 ? _7647 : _2373;
    assign _326 = _7648;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2373 <= _1828;
        else
            _2373 <= _326;
    end
    assign _2374 = _2373[0:0];
    assign _3661 = ~ _2374;
    assign _3662 = _2370 & _3661;
    assign _3664 = _3662 & _3663;
    assign _3666 = _3664 & _3665;
    assign _3670 = _3666 & _3669;
    assign _3671 = _3670 & _2590;
    assign _3674 = _3671 & _3673;
    assign _7658 = _3674 ? _3725 : _7656;
    assign _7712 = _2591 ? _7711 : _7658;
    assign _2662 = f_lane_cmd == _3469;
    assign _7714 = _2662 ? _3725 : _7712;
    assign _7503 = f_lane_cmd == _3475;
    assign _7721 = _7503 ? _7720 : _7714;
    assign _2653 = f_lane_cmd == _3463;
    assign _7728 = _2653 ? _7727 : _7721;
    assign _3678 = f_lane_cmd == _3481;
    assign _3679 = _3678 | _3533;
    assign _7730 = _3679 ? _3725 : _7728;
    assign _327 = _7730;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_mode <= _3725;
        else
            g_mode <= _327;
    end
    assign _2370 = g_mode == _1820;
    assign _2375 = _2370 & _2374;
    assign _2591 = _2375 & _2590;
    assign _2606 = _2591 & _2605;
    assign _2611 = _2606 & _2610;
    assign _2632 = _2611 & g_data_left;
    assign _2645 = _2632 & _2644;
    assign g_rx_push_0 = _2645 & _2650;
    assign _2657 = g_rx_push_0 & _2656;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_push_r_0 <= _1591;
        else
            g_push_r_0 <= _2657;
    end
    assign _2713 = g_push_r_0 | _2712;
    assign _4463 = _2713 & _4462;
    assign _6039 = _4463 | _4503;
    assign _4464 = _1737[3:3];
    assign _6040 = _4464 & _6039;
    assign _328 = _6040;
    assign _5269 = _328 | _5268;
    assign _5271 = _5269 & _5270;
    assign _7731 = _5271 ^ _6813;
    assign _7737 = _7731 ? _7736 : _329;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7740 <= _3160;
        else
            _7740 <= _7737;
    end
    assign _329 = _7740;
    assign f_tx_empty = _329 == _3160;
    assign _4662 = ~ _1953;
    assign _4663 = _2254 & _4662;
    assign _4665 = _4663 ? _4664 : f_tx_empty;
    assign _4685 = ~ _4665;
    assign _7748 = g_bitpos_0 + _3463;
    assign _2222 = g_cnt_0[5:0];
    assign _2227 = _2222 < _2226;
    assign _2228 = ~ _2227;
    assign _2218 = g_cnt_0[15:6];
    assign _2220 = _2218 == _1603;
    assign _2221 = ~ _2220;
    assign _2229 = _2221 | _2228;
    assign _2230 = _2217 & _2229;
    assign _7749 = _2230 ? _7748 : _7746;
    assign _7750 = _2217 ? _7749 : _7746;
    assign _7751 = _2190 ? _7750 : _7746;
    assign _7752 = _4797 ? _7746 : _7751;
    assign _7742 = g_bitpos_0 + _3463;
    assign _7743 = g_data_left_0 ? _7742 : g_bitpos_0;
    assign _7744 = _2189 ? g_bitpos_0 : _7743;
    assign _7745 = _2280 ? _7744 : g_bitpos_0;
    assign _7746 = _2272 ? _7745 : g_bitpos_0;
    assign _7753 = _2176 ? _7752 : _7746;
    assign _7755 = _2238 ? _1599 : _7753;
    assign _330 = _7755;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_bitpos_0 <= _1599;
        else
            g_bitpos_0 <= _330;
    end
    assign _4659 = g_bitpos_0 == _1599;
    assign _7775 = _7774 ? _7772 : g_lim_0;
    assign _7776 = g_len_cap_0 ? _7775 : g_lim_0;
    assign _331 = _7776;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_lim_0 <= _1828;
        else
            g_lim_0 <= _331;
    end
    assign _2214 = { _1828,
                     g_lim_0 };
    assign _7784 = _371[1:1];
    assign _7785 = ~ _7784;
    assign _7780 = _1884[4:0];
    assign _7782 = _7780 == _3363;
    assign _7777 = _1884[5:5];
    assign _7779 = _7777 == _3796;
    assign _7783 = _7779 & _7782;
    assign _7786 = _7783 & _7785;
    assign _7787 = _7786 ? _1803 : _2208;
    assign _7788 = _4913 ? _7787 : _2208;
    assign _332 = _7788;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2208 <= _1828;
        else
            _2208 <= _332;
    end
    assign _7796 = _371[1:1];
    assign _7797 = ~ _7796;
    assign _7792 = _1884[4:0];
    assign _7794 = _7792 == _3369;
    assign _7789 = _1884[5:5];
    assign _7791 = _7789 == _3796;
    assign _7795 = _7791 & _7794;
    assign _7798 = _7795 & _7797;
    assign _7799 = _7798 ? _1803 : _2205;
    assign _7800 = _4913 ? _7799 : _2205;
    assign _333 = _7800;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2205 <= _1828;
        else
            _2205 <= _333;
    end
    assign _2209 = { _2205,
                     _2208 };
    assign _7767 = g_sr_0[3:0];
    assign _7808 = _371[1:1];
    assign _7809 = ~ _7808;
    assign _7804 = _1884[4:0];
    assign _7806 = _7804 == _3381;
    assign _7801 = _1884[5:5];
    assign _7803 = _7801 == _3796;
    assign _7807 = _7803 & _7806;
    assign _7810 = _7807 & _7809;
    assign _7811 = _7810 ? _1803 : _7765;
    assign _7812 = _4913 ? _7811 : _7765;
    assign _334 = _7812;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7765 <= _1828;
        else
            _7765 <= _334;
    end
    assign _7766 = _7765[3:0];
    assign _7768 = _7766 < _7767;
    assign _7769 = _7768 ? _7766 : _7767;
    assign _7771 = { _1591,
                     _7769,
                     _1599 };
    assign _2226 = _2225[5:0];
    assign _7761 = { _3725,
                     _2226 };
    assign _7772 = _7761 + _7771;
    assign _7773 = { _1828,
                     _7772 };
    assign _7774 = _7773 < _2209;
    assign _7846 = _7774 ? _3796 : g_len_known_0;
    assign _7820 = _371[1:1];
    assign _7821 = ~ _7820;
    assign _7816 = _1884[4:0];
    assign _7818 = _7816 == _3375;
    assign _7813 = _1884[5:5];
    assign _7815 = _7813 == _3796;
    assign _7819 = _7815 & _7818;
    assign _7822 = _7819 & _7821;
    assign _7823 = _7822 ? _1803 : _6976;
    assign _7824 = _4913 ? _7823 : _6976;
    assign _335 = _7824;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6976 <= _1828;
        else
            _6976 <= _335;
    end
    assign _6977 = _6976[5:0];
    assign _7832 = g_cnt_0[5:0];
    assign _7833 = _7832 == _6977;
    assign _7828 = g_cnt_0[15:6];
    assign _7830 = _7828 == _1603;
    assign _7826 = ~ _5679;
    assign _7825 = _2225[7:7];
    assign _7827 = _7825 & _7826;
    assign _7831 = _7827 & _7830;
    assign _7834 = _7831 & _7833;
    assign _7836 = _7834 ? _3796 : g_len_cap_0;
    assign _7837 = _2217 ? _7836 : g_len_cap_0;
    assign _7838 = _2190 ? _7837 : g_len_cap_0;
    assign _7839 = _4797 ? g_len_cap_0 : _7838;
    assign _7840 = _2176 ? _7839 : g_len_cap_0;
    assign _7842 = g_len_cap_0 ? _1591 : _7840;
    assign _7844 = _2238 ? _1591 : _7842;
    assign _336 = _7844;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_cap_0 <= _1591;
        else
            g_len_cap_0 <= _336;
    end
    assign _7847 = g_len_cap_0 ? _7846 : g_len_known_0;
    assign _7849 = _2238 ? _1591 : _7847;
    assign _337 = _7849;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_known_0 <= _1591;
        else
            g_len_known_0 <= _337;
    end
    assign _2215 = g_len_known_0 ? _2214 : _2209;
    assign _8089 = g_cnt_0 + _8416;
    assign _2195 = ~ g_hunt_0;
    assign _2191 = _2176 & _2190;
    assign _2196 = _2191 & _2195;
    assign _2217 = _2196 & g_data_left_0;
    assign _8090 = _2217 ? _8089 : _8087;
    assign _8091 = _2190 ? _8090 : _8087;
    assign _8092 = _4797 ? _8087 : _8091;
    assign _8083 = g_cnt_0 + _8416;
    assign _8084 = g_data_left_0 ? _8083 : g_cnt_0;
    assign _8085 = _2189 ? g_cnt_0 : _8084;
    assign _7860 = _371[1:1];
    assign _7861 = ~ _7860;
    assign _7856 = _1884[4:0];
    assign _7858 = _7856 == _3279;
    assign _7853 = _1884[5:5];
    assign _7855 = _7853 == _3796;
    assign _7859 = _7855 & _7858;
    assign _7862 = _7859 & _7861;
    assign _7863 = _7862 ? _1803 : _7852;
    assign _7864 = _4913 ? _7863 : _7852;
    assign _338 = _7864;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7852 <= _1828;
        else
            _7852 <= _338;
    end
    assign _8078 = _7852[5:0];
    assign _8073 = g_left_0 - _5756;
    assign _5730 = ~ g_data_left_0;
    assign _2239 = _1958[7:7];
    assign _8062 = _1953 & _2239;
    assign _7872 = _371[1:1];
    assign _7873 = ~ _7872;
    assign _7868 = _1884[4:0];
    assign _7870 = _7868 == _3351;
    assign _7865 = _1884[5:5];
    assign _7867 = _7865 == _3796;
    assign _7871 = _7867 & _7870;
    assign _7874 = _7871 & _7873;
    assign _7875 = _7874 ? _1803 : _5700;
    assign _7876 = _4913 ? _7875 : _5700;
    assign _339 = _7876;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5700 <= _1828;
        else
            _5700 <= _339;
    end
    assign _7884 = _371[1:1];
    assign _7885 = ~ _7884;
    assign _7880 = _1884[4:0];
    assign _7882 = _7880 == _3357;
    assign _7877 = _1884[5:5];
    assign _7879 = _7877 == _3796;
    assign _7883 = _7879 & _7882;
    assign _7886 = _7883 & _7885;
    assign _7887 = _7886 ? _1803 : _5697;
    assign _7888 = _4913 ? _7887 : _5697;
    assign _340 = _7888;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5697 <= _1828;
        else
            _5697 <= _340;
    end
    assign _5701 = { _5697,
                     _5700 };
    assign _7896 = _371[1:1];
    assign _7897 = ~ _7896;
    assign _7892 = _1884[4:0];
    assign _7894 = _7892 == _3339;
    assign _7889 = _1884[5:5];
    assign _7891 = _7889 == _3796;
    assign _7895 = _7891 & _7894;
    assign _7898 = _7895 & _7897;
    assign _7899 = _7898 ? _1803 : _5692;
    assign _7900 = _4913 ? _7899 : _5692;
    assign _341 = _7900;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5692 <= _1828;
        else
            _5692 <= _341;
    end
    assign _7908 = _371[1:1];
    assign _7909 = ~ _7908;
    assign _7904 = _1884[4:0];
    assign _7906 = _7904 == _3345;
    assign _7901 = _1884[5:5];
    assign _7903 = _7901 == _3796;
    assign _7907 = _7903 & _7906;
    assign _7910 = _7907 & _7909;
    assign _7911 = _7910 ? _1803 : _5689;
    assign _7912 = _4913 ? _7911 : _5689;
    assign _342 = _7912;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5689 <= _1828;
        else
            _5689 <= _342;
    end
    assign _5693 = { _5689,
                     _5692 };
    assign _7914 = _1985 == _1819;
    assign _7915 = _7914 ? _1977 : g_prev_0;
    assign _7916 = _2176 ? _7915 : g_prev_0;
    assign _7918 = _2238 ? _3796 : _7916;
    assign _343 = _7918;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _343;
    end
    assign _4787 = _1977 == g_prev_0;
    assign _7920 = _7919 ? _1977 : _4783;
    assign _7921 = _2176 ? _4783 : _7920;
    assign _344 = _7921;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4783 <= _1591;
        else
            _4783 <= _344;
    end
    assign _4779 = ~ _2088;
    assign _2087 = ~ g_slip_0;
    assign _2082 = _2079[17:0];
    assign _2076 = _2013 + _2015;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2079 <= _2496;
        else
            _2079 <= _2076;
    end
    assign _2080 = _2079[18:18];
    assign _2081 = ~ _2080;
    assign _2083 = { _2081,
                     _2082 };
    assign _2074 = _2066[17:0];
    assign _2072 = _2066[18:18];
    assign _2073 = ~ _2072;
    assign _2075 = { _2073,
                     _2074 };
    assign _2084 = _2075 < _2083;
    assign _2069 = _2066[17:0];
    assign _2064 = ~ _2044;
    assign _2063 = ~ _2062;
    assign _2065 = _2063 & _2064;
    assign _2059 = { gnd,
                     g_ph_0 };
    assign _2052 = g_ph_0 == _1717;
    assign _2053 = { _2052,
                     _2052 };
    assign _2054 = { _2053,
                     _2053 };
    assign _2055 = { _2054,
                     _2054 };
    assign _2056 = { _2055,
                     _2055 };
    assign _2057 = { _2056,
                     _2052 };
    assign _2050 = { gnd,
                     _2049 };
    assign _2058 = _2050 | _2057;
    assign _2043 = ~ _2042;
    assign _8005 = ~ g_hoff_0;
    assign _8002 = _1996 & _1984;
    assign _8003 = _8002 & _1987;
    assign _8004 = _8003 ? _2042 : g_hoff_0;
    assign _2110 = _2094 < g_ph_0;
    assign _2111 = ~ _2110;
    assign _2049 = g_ph_0 - _8416;
    assign _7987 = g_ph_0 + _8416;
    assign _7988 = _2114 ? _7987 : g_ph_0;
    assign _7989 = _2108 ? _2049 : _7988;
    assign _7991 = _1999 ? _1717 : _7989;
    assign _7992 = _1993 ? _2094 : _7991;
    assign _7994 = _7992 + _8416;
    assign _7970 = _7966 == _1672;
    assign _7962 = { gnd,
                     _2010 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7965 <= _1672;
        else
            _7965 <= _7962;
    end
    assign _7956 = { gnd,
                     _2010 };
    assign _7958 = _7956 - _7395;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7961 <= _1672;
        else
            _7961 <= _7958;
    end
    assign _7932 = _371[1:1];
    assign _7933 = ~ _7932;
    assign _7928 = _1884[4:0];
    assign _7930 = _7928 == _3255;
    assign _7925 = _1884[5:5];
    assign _7927 = _7925 == _3796;
    assign _7931 = _7927 & _7930;
    assign _7934 = _7931 & _7933;
    assign _7935 = _7934 ? _1803 : _7924;
    assign _7936 = _4913 ? _7935 : _7924;
    assign _345 = _7936;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7924 <= _1828;
        else
            _7924 <= _345;
    end
    assign _7974 = { gnd,
                     _7924 };
    assign _7976 = _7975[7:0];
    assign _7977 = _7972 ? _7976 : _7945;
    assign _7978 = _7942 ? _7977 : _7945;
    assign _7980 = _2238 ? _1828 : _7978;
    assign _346 = _7980;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _7945 <= _1828;
        else
            _7945 <= _346;
    end
    assign _7973 = { gnd,
                     _7945 };
    assign _7975 = _7973 + _7974;
    assign _7981 = _7975[8:8];
    assign _7982 = _7972 ? _7981 : g_extra_0;
    assign _7983 = _7942 ? _7982 : g_extra_0;
    assign _7985 = _2238 ? _1591 : _7983;
    assign _347 = _7985;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_extra_0 <= _1591;
        else
            g_extra_0 <= _347;
    end
    assign _7966 = g_extra_0 ? _7965 : _7961;
    assign _7952 = { gnd,
                     g_ph_0 };
    assign _7967 = _7952 == _7966;
    assign _2113 = _2088 & _2112;
    assign _2114 = _2113 & g_hoff_0;
    assign _7950 = ~ _2114;
    assign _2107 = ~ g_hoff_0;
    assign _2106 = _2088 & _2105;
    assign _2108 = _2106 & _2107;
    assign _7949 = ~ _2108;
    assign _7951 = _7949 & _7950;
    assign _7968 = _7951 & _7967;
    assign _1997 = ~ _1987;
    assign _1998 = _1996 | _1997;
    assign _1999 = _1984 & _1998;
    assign _7971 = _1999 ? _7970 : _7968;
    assign _7947 = ~ _1993;
    assign _7946 = ~ _1961;
    assign _7948 = _7946 & _7947;
    assign _7972 = _7948 & _7971;
    assign _7996 = _7972 ? _1717 : _7994;
    assign _7941 = ~ _1961;
    assign _7938 = _1996 & _1984;
    assign _7937 = _1949 | _1056;
    assign _7939 = _7937 | _7938;
    assign _7940 = _7939 | _2258;
    assign _7942 = _7940 & _7941;
    assign _7997 = _7942 ? _7996 : g_ph_0;
    assign _7999 = _2238 ? _1717 : _7997;
    assign _348 = _7999;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_ph_0 <= _1717;
        else
            g_ph_0 <= _348;
    end
    assign _2109 = g_ph_0 < _2094;
    assign _2037 = _2029[7:7];
    assign _2036 = _2029[6:6];
    assign _2035 = _2029[5:5];
    assign _2034 = _2029[4:4];
    assign _2033 = _2029[3:3];
    assign _2032 = _2029[2:2];
    assign _2031 = _2029[1:1];
    assign _350 = pins_hn;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2029 <= _1828;
        else
            _2029 <= _350;
    end
    assign _2030 = _2029[0:0];
    always @* begin
        case (_1965)
        0:
            _2038 = _2030;
        1:
            _2038 = _2031;
        2:
            _2038 = _2032;
        3:
            _2038 = _2033;
        4:
            _2038 = _2034;
        5:
            _2038 = _2035;
        6:
            _2038 = _2036;
        default:
            _2038 = _2037;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2041 <= _1591;
        else
            _2041 <= _2038;
    end
    assign _2042 = _2041 == _1977;
    assign _2061 = ~ g_hoff_0;
    assign _2062 = _2061 & _2042;
    assign _2112 = _2062 ? _2111 : _2109;
    assign _2103 = _2066[17:0];
    assign _2101 = _2066[18:18];
    assign _2102 = ~ _2101;
    assign _2104 = { _2102,
                     _2103 };
    assign _2099 = _2096[17:0];
    assign _2090 = _2010[15:1];
    assign _2091 = { _1591,
                     _2090 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2094 <= _1717;
        else
            _2094 <= _2091;
    end
    assign _2096 = { gnd,
                     _2094,
                     _1819 };
    assign _2097 = _2096[18:18];
    assign _2098 = ~ _2097;
    assign _2100 = { _2098,
                     _2099 };
    assign _2105 = _2100 < _2104;
    assign _8000 = _2105 | _2112;
    assign _8001 = _2088 & _8000;
    assign _8006 = _8001 ? _8005 : _8004;
    assign _8007 = _1993 ? _2042 : _8006;
    assign _8009 = _2238 ? _1591 : _8007;
    assign _351 = _8009;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_hoff_0 <= _1591;
        else
            g_hoff_0 <= _351;
    end
    assign _2044 = g_hoff_0 & _2043;
    assign _2060 = _2044 ? _2059 : _2058;
    assign _2066 = { _2060,
                     _2065,
                     vdd };
    assign _2067 = _2066[18:18];
    assign _2068 = ~ _2067;
    assign _2070 = { _2068,
                     _2069 };
    assign _2022 = _2019[17:0];
    assign _2015 = { _1599,
                     _2010 };
    assign _8017 = _371[1:1];
    assign _8018 = ~ _8017;
    assign _8013 = _1884[4:0];
    assign _8015 = _8013 == _3243;
    assign _8010 = _1884[5:5];
    assign _8012 = _8010 == _3796;
    assign _8016 = _8012 & _8015;
    assign _8019 = _8016 & _8018;
    assign _8020 = _8019 ? _1803 : _2009;
    assign _8021 = _4913 ? _8020 : _2009;
    assign _352 = _8021;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2009 <= _1828;
        else
            _2009 <= _352;
    end
    assign _8029 = _371[1:1];
    assign _8030 = ~ _8029;
    assign _8025 = _1884[4:0];
    assign _8027 = _8025 == _3249;
    assign _8022 = _1884[5:5];
    assign _8024 = _8022 == _3796;
    assign _8028 = _8024 & _8027;
    assign _8031 = _8028 & _8030;
    assign _8032 = _8031 ? _1803 : _2006;
    assign _8033 = _4913 ? _8032 : _2006;
    assign _353 = _8033;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2006 <= _1828;
        else
            _2006 <= _353;
    end
    assign _2010 = { _2006,
                     _2009 };
    assign _2011 = _2010[15:1];
    assign _2013 = { _3725,
                     _2011,
                     _3725 };
    assign _2016 = _2013 - _2015;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2019 <= _2496;
        else
            _2019 <= _2016;
    end
    assign _2020 = _2019[18:18];
    assign _2021 = ~ _2020;
    assign _2023 = { _2021,
                     _2022 };
    assign _2071 = _2023 < _2070;
    assign _2085 = _2071 & _2084;
    assign _1056 = g_mode_0 == _3758;
    assign _2001 = _1949 | _1056;
    assign _2000 = _1984 & _1987;
    assign _2002 = _2000 & _2001;
    assign _2086 = _2002 & _2085;
    assign _2088 = _2086 & _2087;
    assign _7919 = _2088 | _1993;
    assign _8035 = _7919 ? _3796 : _4777;
    assign _8037 = _2176 ? _1591 : _8035;
    assign _8039 = _2238 ? _1591 : _8037;
    assign _354 = _8039;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4777 <= _1591;
        else
            _4777 <= _354;
    end
    assign _4773 = ~ _1961;
    assign _4774 = _1987 & _4773;
    assign _4778 = _4774 & _4777;
    assign _4780 = _4778 & _4779;
    assign _4784 = _4780 ? _4783 : _1977;
    assign _4772 = _1985 == _1819;
    assign _4788 = _4772 ? _4787 : _4784;
    assign _8040 = _2190 ? _5686 : g_sr_0;
    assign _8041 = _4797 ? g_sr_0 : _8040;
    assign _8042 = _2176 ? _8041 : g_sr_0;
    assign _8044 = _2238 ? _1717 : _8042;
    assign _355 = _8044;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_sr_0 <= _1717;
        else
            g_sr_0 <= _355;
    end
    assign _5685 = g_sr_0[14:0];
    assign _5686 = { _5685,
                     _4788 };
    assign _5694 = _5686 ^ _5693;
    assign _5702 = _5694 & _5701;
    assign _5704 = _5702 == _1717;
    assign _8052 = _371[1:1];
    assign _8053 = ~ _8052;
    assign _8048 = _1884[4:0];
    assign _8050 = _8048 == _3285;
    assign _8045 = _1884[5:5];
    assign _8047 = _8045 == _3796;
    assign _8051 = _8047 & _8050;
    assign _8054 = _8051 & _8053;
    assign _8055 = _8054 ? _1803 : _2225;
    assign _8056 = _4913 ? _8055 : _2225;
    assign _356 = _8056;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2225 <= _1828;
        else
            _2225 <= _356;
    end
    assign _5679 = _2225[6:6];
    assign _5680 = ~ _5679;
    assign _5681 = _5680 | g_hunt_0;
    assign _5705 = _5681 & _5704;
    assign _8058 = _5705 ? _1591 : g_hunt_0;
    assign _8059 = _2190 ? _8058 : g_hunt_0;
    assign _8060 = _4797 ? g_hunt_0 : _8059;
    assign _8061 = _2176 ? _8060 : g_hunt_0;
    assign _8063 = _2238 ? _8062 : _8061;
    assign _357 = _8063;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_hunt_0 <= _1591;
        else
            g_hunt_0 <= _357;
    end
    assign _5728 = ~ g_hunt_0;
    assign _5727 = _2176 & _2190;
    assign _5729 = _5727 & _5728;
    assign _5731 = _5729 & _5730;
    assign _5732 = _5731 & _2279;
    assign _8074 = _5732 ? _8073 : _8071;
    assign _2190 = ~ _2189;
    assign _8075 = _2190 ? _8074 : _8071;
    assign _8076 = _4797 ? _8071 : _8075;
    assign _8067 = g_left_0 - _5756;
    assign _8068 = g_data_left_0 ? g_left_0 : _8067;
    assign _8069 = _2189 ? g_left_0 : _8068;
    assign _8070 = _2280 ? _8069 : g_left_0;
    assign _8071 = _2272 ? _8070 : g_left_0;
    assign _8077 = _2176 ? _8076 : _8071;
    assign _8079 = _8065 ? _8078 : _8077;
    assign _8081 = _2238 ? _3160 : _8079;
    assign _358 = _8081;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_left_0 <= _3160;
        else
            g_left_0 <= _358;
    end
    assign _2278 = g_left_0 == _3160;
    assign _2279 = ~ _2278;
    assign _2273 = _2189 | g_data_left_0;
    assign _2280 = _2273 | _2279;
    assign _8086 = _2280 ? _8085 : g_cnt_0;
    assign _8087 = _2272 ? _8086 : g_cnt_0;
    assign _8093 = _2176 ? _8092 : _8087;
    assign _8095 = _2238 ? _1717 : _8093;
    assign _359 = _8095;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_cnt_0 <= _1717;
        else
            g_cnt_0 <= _359;
    end
    assign g_data_left_0 = g_cnt_0 < _2215;
    assign _4656 = ~ _2189;
    assign _4657 = _4656 & g_data_left_0;
    assign _4660 = _4657 & _4659;
    assign _4684 = _2272 & _4660;
    assign _4686 = _4684 & _4685;
    assign _8096 = ~ _1953;
    assign _8097 = _2254 & _8096;
    assign _8098 = _8097 & _4686;
    assign _8102 = _8098 ? _1591 : _8100;
    assign _7129 = f_lane_cmd == _3487;
    assign _8104 = _7129 ? _1591 : _8102;
    assign _7142 = f_lane_cmd == _3481;
    assign _7140 = f_lane_cmd == _3493;
    assign _7143 = _7140 | _7142;
    assign _7144 = _7143 | _3533;
    assign _8106 = _7144 ? _1591 : _8104;
    assign _360 = _8106;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2890 <= _1591;
        else
            _2890 <= _360;
    end
    assign _8108 = _2890 | _8107;
    assign _361 = _8108;
    assign _2255 = ~ _1953;
    assign _8116 = _371[1:1];
    assign _8117 = ~ _8116;
    assign _8112 = _1884[4:0];
    assign _8114 = _8112 == _3405;
    assign _8109 = _1884[5:5];
    assign _8111 = _8109 == _3796;
    assign _8115 = _8111 & _8114;
    assign _8118 = _8115 & _8117;
    assign _8119 = _8118 ? _1803 : _2253;
    assign _8120 = _4913 ? _8119 : _2253;
    assign _362 = _8120;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2253 <= _1828;
        else
            _2253 <= _362;
    end
    assign _2254 = _2253[7:7];
    assign _2256 = _2254 & _2255;
    assign _2257 = _1996 & _2256;
    assign _2258 = _2257 & _361;
    assign _2259 = _1949 | _2258;
    assign _2261 = _2259 & _2260;
    assign _2272 = _2261 & _2271;
    assign _8138 = _2272 ? _8137 : g_run_0;
    assign _8156 = _2176 ? _8155 : _8138;
    assign _8158 = _2238 ? _1599 : _8156;
    assign _363 = _8158;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_run_0 <= _1599;
        else
            g_run_0 <= _363;
    end
    assign _2188 = g_run_0 == _2187;
    assign _8166 = _371[1:1];
    assign _8167 = ~ _8166;
    assign _8162 = _1884[4:0];
    assign _8164 = _8162 == _3273;
    assign _8159 = _1884[5:5];
    assign _8161 = _8159 == _3796;
    assign _8165 = _8161 & _8164;
    assign _8168 = _8165 & _8167;
    assign _8169 = _8168 ? _1803 : _2179;
    assign _8170 = _4913 ? _8169 : _2179;
    assign _364 = _8170;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2179 <= _1828;
        else
            _2179 <= _364;
    end
    assign _2180 = _2179[1:0];
    assign _2182 = _2180 == _3725;
    assign _2183 = ~ _2182;
    assign _2189 = _2183 & _2188;
    assign _4797 = _2189 & _4796;
    assign _8183 = _4797 ? _8172 : _8182;
    assign _8172 = _1993 ? _1591 : g_slip_0;
    assign _8184 = _2176 ? _8183 : _8172;
    assign _8186 = _2238 ? _1591 : _8184;
    assign _365 = _8186;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_slip_0 <= _1591;
        else
            g_slip_0 <= _365;
    end
    assign _1985 = _1952[4:3];
    assign _1987 = _1985 == _1820;
    assign _1983 = ~ _1961;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1980 <= _1591;
        else
            _1980 <= _1977;
    end
    assign _1973 = _448[7:7];
    assign _1972 = _448[6:6];
    assign _1971 = _448[5:5];
    assign _1970 = _448[4:4];
    assign _1969 = _448[3:3];
    assign _1968 = _448[2:2];
    assign _1967 = _448[1:1];
    assign _1966 = _448[0:0];
    assign _8194 = _371[1:1];
    assign _8195 = ~ _8194;
    assign _8190 = _1884[4:0];
    assign _8192 = _8190 == _3267;
    assign _8187 = _1884[5:5];
    assign _8189 = _8187 == _3796;
    assign _8193 = _8189 & _8192;
    assign _8196 = _8193 & _8195;
    assign _8197 = _8196 ? _1803 : _1964;
    assign _8198 = _4913 ? _8197 : _1964;
    assign _366 = _8198;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1964 <= _1828;
        else
            _1964 <= _366;
    end
    assign _1965 = _1964[5:3];
    always @* begin
        case (_1965)
        0:
            _1974 = _1966;
        1:
            _1974 = _1967;
        2:
            _1974 = _1968;
        3:
            _1974 = _1969;
        4:
            _1974 = _1970;
        5:
            _1974 = _1971;
        6:
            _1974 = _1972;
        default:
            _1974 = _1973;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1977 <= _1591;
        else
            _1977 <= _1974;
    end
    assign _1981 = _1977 ^ _1980;
    assign _1982 = _1953 & _1981;
    assign _1984 = _1982 & _1983;
    assign _1988 = _1984 & _1987;
    assign _1989 = _1988 & _1949;
    assign _1993 = _1989 & g_slip_0;
    assign _1994 = ~ _1993;
    assign _2138 = _1994 & _2137;
    assign _8206 = _371[1:1];
    assign _8207 = ~ _8206;
    assign _8202 = _1884[4:0];
    assign _8204 = _8202 == _3411;
    assign _8199 = _1884[5:5];
    assign _8201 = _8199 == _3796;
    assign _8205 = _8201 & _8204;
    assign _8208 = _8205 & _8207;
    assign _8209 = _8208 ? _1803 : _1958;
    assign _8210 = _4913 ? _8209 : _1958;
    assign _367 = _8210;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1958 <= _1828;
        else
            _1958 <= _367;
    end
    assign _1959 = _1958[3:3];
    assign _1960 = _1953 & _1959;
    assign _1955 = _1952[1:1];
    assign _1961 = _1955 | _1960;
    assign _2175 = _1961 ? _2174 : _2138;
    assign _8218 = _371[1:1];
    assign _8219 = ~ _8218;
    assign _8214 = _1884[4:0];
    assign _8216 = _8214 == _3261;
    assign _8211 = _1884[5:5];
    assign _8213 = _8211 == _3796;
    assign _8217 = _8213 & _8216;
    assign _8220 = _8217 & _8219;
    assign _8221 = _8220 ? _1803 : _1952;
    assign _8222 = _4913 ? _8221 : _1952;
    assign _368 = _8222;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1952 <= _1828;
        else
            _1952 <= _368;
    end
    assign _1953 = _1952[0:0];
    assign _1949 = g_mode_0 == _1820;
    assign _1954 = _1949 & _1953;
    assign _2176 = _1954 & _2175;
    assign _8290 = _2176 ? _8289 : _8236;
    assign _2247 = f_lane_cmd == _3493;
    assign _8292 = _2247 ? _3725 : _8290;
    assign _8065 = f_lane_cmd == _3499;
    assign _8299 = _8065 ? _8298 : _8292;
    assign _2238 = f_lane_cmd == _3487;
    assign _8306 = _2238 ? _8305 : _8299;
    assign _3576 = _1170[90:88];
    assign _3575 = _1164[90:88];
    assign _3574 = _1158[90:88];
    assign _3573 = _503[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3573;
        1:
            f_w_tx_pin = _3574;
        2:
            f_w_tx_pin = _3575;
        default:
            f_w_tx_pin = _3576;
        endcase
    end
    assign _3569 = _1170[87:87];
    assign _3568 = _1164[87:87];
    assign _3567 = _1158[87:87];
    assign _3566 = _503[87:87];
    always @* begin
        case (f_winner)
        0:
            _3570 = _3566;
        1:
            _3570 = _3567;
        2:
            _3570 = _3568;
        default:
            _3570 = _3569;
        endcase
    end
    assign _8223 = ~ _3570;
    assign _8224 = _1734 & _8223;
    assign _8226 = _8224 ? f_w_tx_pin : _1599;
    assign f_lane_cmd = _8226;
    assign _3637 = f_lane_cmd == _3481;
    assign _3638 = _3637 | _3533;
    assign _8308 = _3638 ? _3725 : _8306;
    assign _370 = _8308;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_mode_0 <= _3725;
        else
            g_mode_0 <= _370;
    end
    assign _1996 = g_mode_0 == _1819;
    assign _2886 = _1996 | _1949;
    assign _8309 = { _2886,
                     _2860 };
    assign _371 = _8309;
    assign _8317 = _371[0:0];
    assign _8318 = ~ _8317;
    assign _8313 = _1884[4:0];
    assign _8315 = _8313 == _3405;
    assign _8310 = _1884[5:5];
    assign _8312 = _8310 == _1591;
    assign _8316 = _8312 & _8315;
    assign _8319 = _8316 & _8318;
    assign _8320 = _8319 ? _1803 : _2668;
    assign _4912 = _1787 == _3493;
    assign _4913 = _1786 & _4912;
    assign _8321 = _4913 ? _8320 : _2668;
    assign _372 = _8321;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2668 <= _1828;
        else
            _2668 <= _372;
    end
    assign _2669 = _2668[7:7];
    assign _2855 = _2669 & _2854;
    assign _2859 = _2855 & _2858;
    assign _2861 = _2859 & _2860;
    assign _2866 = _2861 & _2865;
    assign _2871 = _2866 & _2870;
    assign f_pkt_tx_req0 = _2871 & _2750;
    assign _2875 = f_pkt_tx_req0 | _2874;
    assign f_pkt_g0 = _2853 & _2875;
    assign _8322 = f_pkt_g0 & _2874;
    assign _8324 = _8322 | _8323;
    assign _8326 = _8324 | _8325;
    assign _8328 = f_spec_we ? _1591 : _8326;
    assign _373 = _8328;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2307 <= _1591;
        else
            _2307 <= _373;
    end
    assign _2852 = ~ _2307;
    assign _8332 = f_pf_n + _3463;
    assign _8333 = _8330 ? _8332 : f_pf_n;
    assign _8335 = _5131 ? _1599 : _8333;
    assign _8336 = _6237 ? _1599 : _8335;
    assign _374 = _8336;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pf_n <= _1599;
        else
            f_pf_n <= _374;
    end
    assign _2313 = f_pf_n[2:2];
    assign _2314 = ~ _2313;
    assign _2309 = f_beat_r < _3481;
    assign _2315 = _610 ? _2314 : _2309;
    assign f_fetch_rd = f_in_fetch & _2315;
    assign _2317 = f_fetch_rd | f_sweeping;
    assign _2324 = _2317 | f_store_we;
    assign _2851 = ~ _2324;
    assign _2853 = _2851 & _2852;
    assign _2918 = _2853 & _2917;
    assign _2921 = _2918 & _2920;
    assign _2923 = _2921 & _2922;
    assign _2924 = _2923 & f_in_eval;
    assign _2925 = _2924 & _593;
    assign _2926 = _2925 & f_pf_on;
    assign _2929 = _2926 & _2928;
    assign _8330 = _2929 | _8329;
    assign _8338 = _5131 ? _1591 : _8330;
    assign _8339 = _6237 ? _1591 : _8338;
    assign _375 = _8339;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pf_infl <= _1591;
        else
            f_pf_infl <= _375;
    end
    assign _8343 = f_pf_infl & _8342;
    assign _8344 = _8343 ? _399 : f_shadow0;
    assign _376 = _8344;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_shadow0 <= _1906;
        else
            f_shadow0 <= _376;
    end
    assign _624 = f_shadow0[63:0];
    assign _6118 = _624[26:24];
    assign _6117 = _584[26:24];
    assign _6119 = _610 ? _6118 : _6117;
    assign _6115 = _1170[93:91];
    assign _6114 = _1164[93:91];
    assign _6113 = _1158[93:91];
    assign _6112 = _503[93:91];
    always @* begin
        case (f_winner)
        0:
            _6116 = _6112;
        1:
            _6116 = _6113;
        2:
            _6116 = _6114;
        default:
            _6116 = _6115;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6119 : _6116;
    assign _8345 = f_a_rst[1:1];
    assign _8346 = f_act_en & _8345;
    assign _8362 = _8346 ? _8361 : _8359;
    assign _8364 = _3530 ? _1717 : _8362;
    assign _377 = _8364;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _536 <= _1717;
        else
            _536 <= _377;
    end
    assign _1202 = _1158[25:24];
    always @* begin
        case (_1202)
        0:
            _1203 = f_clk0;
        1:
            _1203 = _536;
        2:
            _1203 = _539;
        default:
            _1203 = _539;
        endcase
    end
    assign _1205 = _1203 == _1588;
    assign _1296 = _1205 ? _1295 : _1292;
    assign _519 = { f_in_eval,
                    f_in_eval };
    assign _520 = { _519,
                    _519 };
    assign _521 = { _520,
                    _520 };
    assign _1170 = f_rec[511:400];
    assign f_chgmask3 = _1170[23:16];
    assign _1164 = f_rec[399:288];
    assign f_chgmask2 = _1164[23:16];
    assign f_chgmask0 = _503[23:16];
    always @* begin
        case (f_winner)
        0:
            _8371 = f_chgmask0;
        1:
            _8371 = f_chgmask1;
        2:
            _8371 = f_chgmask2;
        default:
            _8371 = f_chgmask3;
        endcase
    end
    assign _8372 = _1734 ? _8371 : _1828;
    assign _8373 = ~ _8372;
    assign f_watch = _584[57:50];
    assign _8368 = ~ f_watch;
    assign _8369 = f_changed_all & _8368;
    assign _8374 = _8369 & _8373;
    assign _8365 = _478[0:0];
    assign _8366 = f_in_eval & _8365;
    assign _8375 = _8366 ? _8374 : _1828;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8378 <= _1828;
        else
            _8378 <= _8375;
    end
    assign f_kept = _8378;
    assign _522 = f_kept & _521;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _454 <= _1828;
        else
            _454 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _454;
    assign _8380 = _436 == _1820;
    assign _8382 = _8380 ? _1828 : f_changed;
    assign _8379 = _436 == _1819;
    assign _8383 = _8379 ? f_changed_all : _8382;
    assign _8385 = _3530 ? _1828 : _8383;
    assign _379 = _8385;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_changed <= _1828;
        else
            f_changed <= _379;
    end
    assign _518 = f_changed | f_chg_now;
    assign f_changed_all = _518 | _522;
    assign _1196 = f_changed_all & f_chgmask1;
    assign _1198 = _1196 == _1828;
    assign _1199 = ~ _1198;
    assign f_chgmask1 = _1158[23:16];
    assign _1195 = f_chgmask1 == _1828;
    assign _1200 = _1195 | _1199;
    assign _1189 = _1158[7:0];
    assign _1187 = _1158[15:8];
    assign _381 = pins_in;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _448 <= _1828;
        else
            _448 <= _381;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pins_s <= _1828;
        else
            f_pins_s <= _448;
    end
    assign _1188 = f_pins_s ^ _1187;
    assign _1190 = _1188 & _1189;
    assign _1192 = _1190 == _1828;
    assign _1158 = f_rec[287:176];
    assign f_valid1 = _1158[111:111];
    assign _1193 = f_valid1 & _1192;
    assign _1201 = _1193 & _1200;
    assign _1297 = _1201 & _1296;
    assign _1307 = _1297 & _1306;
    assign _1346 = _1307 & _1345;
    assign _1347 = f_in_eval & _1346;
    assign _1351 = _1347 & _1350;
    assign f_fire1 = _1351 & _1185;
    assign _1523 = f_fire1 ? _1819 : _1521;
    assign f_winner = f_fire0 ? _3725 : _1523;
    always @* begin
        case (f_winner)
        0:
            _8395 = _5085;
        1:
            _8395 = _5089;
        2:
            _8395 = _5094;
        default:
            _8395 = _5099;
        endcase
    end
    assign _8396 = _8395 == _608;
    assign _8397 = ~ _8396;
    assign _8398 = _8397 ? _8395 : _608;
    assign _8389 = _3530 ? _3522 : _8388;
    assign _382 = _8389;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8388 <= _3160;
        else
            _8388 <= _382;
    end
    assign f_policy = _584[59:58];
    assign _8392 = f_policy == _1820;
    assign _8393 = _8392 ? _8388 : _608;
    assign _8394 = f_viol_now ? _8393 : _608;
    assign _8399 = _1734 ? _8398 : _8394;
    assign _8390 = _436 == _1820;
    assign _8400 = _8390 ? _8399 : _608;
    assign _8401 = _3530 ? _3517 : _8400;
    assign _383 = _8401;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _608 <= _3160;
        else
            _608 <= _383;
    end
    assign _5085 = _503[110:105];
    assign _5086 = _5085 == _608;
    assign _5087 = ~ _5086;
    assign _5088 = f_valid0 & _5087;
    assign _5093 = _5088 | _5092;
    assign _5098 = _5093 | _5097;
    assign _5103 = _5098 | _5102;
    assign _5084 = f_in_eval & _593;
    assign _5104 = _5084 & _5103;
    assign _5131 = _5104 & _5130;
    assign _8403 = _5131 ? _3796 : f_pf_on;
    assign _6235 = ~ _610;
    assign _6236 = f_in_fetch & _6235;
    assign _6234 = _3530 | _622;
    assign _6237 = _6234 | _6236;
    assign _8405 = _6237 ? _1591 : _8403;
    assign _384 = _8405;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pf_on <= _1591;
        else
            f_pf_on <= _384;
    end
    assign _8406 = ~ _622;
    assign _8407 = _610 & _8406;
    assign _385 = _8407;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _596 <= _1591;
        else
            _596 <= _385;
    end
    assign _593 = _478[1:1];
    assign _597 = _593 | _596;
    assign _591 = f_beat_r == _1599;
    assign _592 = f_in_fetch & _591;
    assign _598 = _592 & _597;
    assign _602 = _598 & f_pf_on;
    assign _610 = _602 & _609;
    assign _622 = _610 & _621;
    assign _3535 = f_beat_r == _3481;
    assign _3536 = f_in_fetch & _3535;
    assign f_entry_now = _3536 | _622;
    assign f_act_en = f_entry_now | _1734;
    assign _8409 = f_act_en & _8408;
    assign _8425 = _8409 ? _8424 : _8422;
    assign _8427 = _3530 ? _1717 : _8425;
    assign _386 = _8427;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_clk0 <= _1717;
        else
            f_clk0 <= _386;
    end
    assign _3124 = _584[33:32];
    always @* begin
        case (_3124)
        0:
            _3125 = f_clk0;
        1:
            _3125 = _536;
        2:
            _3125 = _539;
        default:
            _3125 = _539;
        endcase
    end
    assign _3123 = _584[49:34];
    assign _3126 = _3123 < _3125;
    assign _584 = f_rec[63:0];
    assign _3121 = _584[31:31];
    assign _3119 = ~ _1734;
    assign _3120 = f_in_eval & _3119;
    assign _3122 = _3120 & _3121;
    assign _3127 = _3122 & _3126;
    assign _3132 = _3127 & _3131;
    assign _3154 = _3132 | f_unexp_now;
    assign f_viol_now = _3154 | f_amb_now;
    assign _8433 = f_viol_now ? _8432 : f_beat_r;
    assign _8436 = _1734 ? _8435 : _8433;
    assign _8429 = _436 == _1820;
    assign _8437 = _8429 ? _8436 : f_beat_r;
    assign _8428 = _436 == _1819;
    assign _8442 = _8428 ? _8441 : _8437;
    assign _8444 = _3530 ? _1599 : _8442;
    assign _387 = _8444;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_beat_r <= _1599;
        else
            f_beat_r <= _387;
    end
    assign _551 = f_beat_r == _1599;
    assign f_in_fetch = _436 == _1819;
    assign _552 = f_in_fetch & _551;
    assign _8449 = _552 ? _1535 : _8448;
    assign _8445 = _436 == _1819;
    assign _8450 = _8445 ? _8449 : _492;
    assign _388 = _8450;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _492 <= _1906;
        else
            _492 <= _388;
    end
    assign f_rec = { _492,
                     _495,
                     _498,
                     _501 };
    assign _503 = f_rec[175:64];
    assign f_valid0 = _503[111:111];
    assign _511 = f_valid0 & _510;
    assign _529 = _511 & _528;
    assign _955 = _529 & _954;
    assign _1096 = _955 & _1095;
    assign _1143 = _1096 & _1142;
    assign f_in_eval = _436 == _1820;
    assign _1144 = f_in_eval & _1143;
    assign _1153 = _1144 & _1152;
    assign f_fire0 = _1153 & _1185;
    assign _1619 = f_fire0 | f_fire1;
    assign _1620 = _1619 | f_fire2;
    assign _1734 = _1620 | f_fire3;
    assign _8731 = _1734 ? _8730 : _8728;
    assign _8716 = _436 == _3758;
    assign _8718 = _8716 ? _3725 : _436;
    assign _8714 = _436 == _1820;
    assign _8732 = _8714 ? _8731 : _8718;
    assign _8713 = _436 == _1819;
    assign _8735 = _8713 ? _8734 : _8732;
    assign _8453 = _1803[1:1];
    assign _8452 = _4602 == _2843;
    assign _8454 = _8452 ? _8453 : _1591;
    assign _8455 = _4600 ? _8454 : _1591;
    assign _389 = _8455;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3533 <= _1591;
        else
            _3533 <= _389;
    end
    assign _8737 = _3533 ? _3725 : _8735;
    assign _8457 = _4602 == _2838;
    assign _8458 = _8457 ? _1803 : _1737;
    assign _8459 = _4600 ? _8458 : _1737;
    assign _390 = _8459;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1737 <= _1828;
        else
            _1737 <= _390;
    end
    assign _1738 = _1737[2:2];
    assign _8468 = _1884[3:0];
    assign _8470 = _8468 == _2778;
    assign _8465 = _1884[4:4];
    assign _8466 = ~ _8465;
    assign _8463 = _1884[5:5];
    assign _8461 = _1787 == _1599;
    assign _8462 = _1786 & _8461;
    assign _8464 = _8462 & _8463;
    assign _8467 = _8464 & _8466;
    assign _8471 = _8467 & _8470;
    assign _8472 = _8471 ? _1803 : _478;
    assign _391 = _8472;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _478 <= _1828;
        else
            _478 <= _391;
    end
    assign _3527 = _478[5:5];
    assign _3528 = _3527 & _1738;
    assign _3529 = ~ _3528;
    assign _8475 = _1803[5:0];
    assign _8474 = _4602 == _2828;
    assign _8476 = _8474 ? _8475 : _3522;
    assign _8477 = _4600 ? _8476 : _3522;
    assign _392 = _8477;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3522 <= _3160;
        else
            _3522 <= _392;
    end
    assign _3523 = { gnd,
                     _3522 };
    assign _3524 = _3523 < _1930;
    assign _8480 = _1803[5:0];
    assign _8479 = _4602 == _2833;
    assign _8481 = _8479 ? _8480 : _3517;
    assign _8482 = _4600 ? _8481 : _3517;
    assign _393 = _8482;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3517 <= _3160;
        else
            _3517 <= _393;
    end
    assign gnd = 1'b0;
    assign _3518 = { gnd,
                     _3517 };
    assign _3519 = _3518 < _1930;
    assign _3525 = _3519 & _3524;
    assign _8489 = _8488 ? _1803 : _8485;
    assign _8490 = _4707 ? _8489 : _8485;
    assign _394 = _8490;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8485 <= _1828;
        else
            _8485 <= _394;
    end
    assign _8497 = _8496 ? _1803 : _8493;
    assign _8498 = _4707 ? _8497 : _8493;
    assign _395 = _8498;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8493 <= _1828;
        else
            _8493 <= _395;
    end
    assign _8505 = _8504 ? _1803 : _8501;
    assign _8506 = _4707 ? _8505 : _8501;
    assign _396 = _8506;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8501 <= _1828;
        else
            _8501 <= _396;
    end
    assign _8513 = _8512 ? _1803 : _8509;
    assign _8514 = _4707 ? _8513 : _8509;
    assign _397 = _8514;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8509 <= _1828;
        else
            _8509 <= _397;
    end
    assign _8702 = { _8509,
                     _8501,
                     _8493,
                     _8485 };
    assign _8700 = 32'b11111111111111111111111111111111;
    assign _8629 = 32'b11101101101110001000001100100000;
    assign _8627 = _8621[31:1];
    assign _8628 = { _1591,
                     _8627 };
    assign _8630 = _8628 ^ _8629;
    assign _8624 = _8621[31:1];
    assign _8625 = { _1591,
                     _8624 };
    assign _8617 = _8611[31:1];
    assign _8618 = { _1591,
                     _8617 };
    assign _8620 = _8618 ^ _8629;
    assign _8614 = _8611[31:1];
    assign _8615 = { _1591,
                     _8614 };
    assign _8607 = _8601[31:1];
    assign _8608 = { _1591,
                     _8607 };
    assign _8610 = _8608 ^ _8629;
    assign _8604 = _8601[31:1];
    assign _8605 = { _1591,
                     _8604 };
    assign _8597 = _8591[31:1];
    assign _8598 = { _1591,
                     _8597 };
    assign _8600 = _8598 ^ _8629;
    assign _8594 = _8591[31:1];
    assign _8595 = { _1591,
                     _8594 };
    assign _8587 = _8581[31:1];
    assign _8588 = { _1591,
                     _8587 };
    assign _8590 = _8588 ^ _8629;
    assign _8584 = _8581[31:1];
    assign _8585 = { _1591,
                     _8584 };
    assign _8577 = _8571[31:1];
    assign _8578 = { _1591,
                     _8577 };
    assign _8580 = _8578 ^ _8629;
    assign _8574 = _8571[31:1];
    assign _8575 = { _1591,
                     _8574 };
    assign _8567 = _8561[31:1];
    assign _8568 = { _1591,
                     _8567 };
    assign _8570 = _8568 ^ _8629;
    assign _8564 = _8561[31:1];
    assign _8565 = { _1591,
                     _8564 };
    assign _8557 = _8551[31:1];
    assign _8558 = { _1591,
                     _8557 };
    assign _8560 = _8558 ^ _8629;
    assign _8554 = _8551[31:1];
    assign _8555 = { _1591,
                     _8554 };
    assign _8548 = _399[127:120];
    assign _8547 = _399[119:112];
    assign _8546 = _399[111:104];
    assign _8545 = _399[103:96];
    assign _8544 = _399[95:88];
    assign _8543 = _399[87:80];
    assign _8542 = _399[79:72];
    assign _8541 = _399[71:64];
    assign _8540 = _399[63:56];
    assign _8539 = _399[55:48];
    assign _8538 = _399[47:40];
    assign _8537 = _399[39:32];
    assign _8536 = _399[31:24];
    assign _8535 = _399[23:16];
    assign _8534 = _399[15:8];
    assign _399 = ram_rec_rdata;
    assign _8533 = _399[7:0];
    assign _8530 = f_sw_cnt[3:0];
    assign _8532 = _8530 - _2838;
    always @* begin
        case (_8532)
        0:
            _8549 = _8533;
        1:
            _8549 = _8534;
        2:
            _8549 = _8535;
        3:
            _8549 = _8536;
        4:
            _8549 = _8537;
        5:
            _8549 = _8538;
        6:
            _8549 = _8539;
        7:
            _8549 = _8540;
        8:
            _8549 = _8541;
        9:
            _8549 = _8542;
        10:
            _8549 = _8543;
        11:
            _8549 = _8544;
        12:
            _8549 = _8545;
        13:
            _8549 = _8546;
        14:
            _8549 = _8547;
        default:
            _8549 = _8548;
        endcase
    end
    assign _8550 = { _483,
                     _8549 };
    assign _8527 = f_sw_cnt == _1606;
    assign _8528 = ~ _8527;
    assign _8632 = _8528 ? _8631 : _8525;
    assign _8525 = _8520 ? _8700 : _8523;
    assign _8633 = f_sweeping ? _8632 : _8525;
    assign _400 = _8633;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8523 <= _8700;
        else
            _8523 <= _400;
    end
    assign _8551 = _8523 ^ _8550;
    assign _8552 = _8551[0:0];
    assign _8561 = _8552 ? _8560 : _8555;
    assign _8562 = _8561[0:0];
    assign _8571 = _8562 ? _8570 : _8565;
    assign _8572 = _8571[0:0];
    assign _8581 = _8572 ? _8580 : _8575;
    assign _8582 = _8581[0:0];
    assign _8591 = _8582 ? _8590 : _8585;
    assign _8592 = _8591[0:0];
    assign _8601 = _8592 ? _8600 : _8595;
    assign _8602 = _8601[0:0];
    assign _8611 = _8602 ? _8610 : _8605;
    assign _8612 = _8611[0:0];
    assign _8621 = _8612 ? _8620 : _8615;
    assign _8622 = _8621[0:0];
    assign _8631 = _8622 ? _8630 : _8625;
    assign _8701 = _8631 ^ _8700;
    assign f_sw_match = _8701 == _8702;
    assign _8704 = f_sw_last ? f_sw_match : _8699;
    assign _8706 = _8687 ? _1591 : _8704;
    assign _2322 = ~ f_sweeping;
    assign _2321 = _2320 & _438;
    assign f_store_we = _2321 & _2322;
    assign _8694 = f_store_we | _8684;
    assign _8695 = _8694 | f_spec_we;
    assign _8697 = _8695 ? _1591 : f_image_valid;
    assign _8699 = _8520 ? _1591 : _8697;
    assign _1928 = 7'b1000000;
    assign _8646 = _1928 < _8636;
    assign _8640 = _1803[6:0];
    assign _8641 = _8639 ? _8640 : _8636;
    assign _8642 = _4707 ? _8641 : _8636;
    assign _401 = _8642;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8636 <= _1815;
        else
            _8636 <= _401;
    end
    assign _8644 = _8636 == _1815;
    assign _8647 = _8644 | _8646;
    assign _8649 = _8647 ? _1928 : _8636;
    assign _8650 = f_spec_we ? _8649 : _1930;
    assign _402 = _8650;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1930 <= _1928;
        else
            _1930 <= _402;
    end
    assign _1932 = { _1930,
                     _3160 };
    assign _8653 = 13'b0000000000001;
    assign _8654 = f_sw_cnt + _8653;
    assign _8652 = _8520 ? _1606 : f_sw_cnt;
    assign _8655 = f_sweeping ? _8654 : _8652;
    assign _403 = _8655;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_sw_cnt <= _1606;
        else
            f_sw_cnt <= _403;
    end
    assign f_sw_last = f_sw_cnt == _1932;
    assign _8690 = f_sw_last ? _1591 : _8680;
    assign _8637 = _1884[3:0];
    assign _8639 = _8637 == _2773;
    assign _8658 = _8639 ? _3796 : _1591;
    assign _8659 = _4707 ? _8658 : _1591;
    assign _404 = _8659;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4832 <= _1591;
        else
            _4832 <= _404;
    end
    assign f_spec_we = _4832 & _438;
    assign _8486 = _1884[3:0];
    assign _8488 = _8486 == _2803;
    assign _8662 = _8488 ? _3796 : _1591;
    assign _8494 = _1884[3:0];
    assign _8496 = _8494 == _2798;
    assign _8664 = _8496 ? _3796 : _8662;
    assign _8502 = _1884[3:0];
    assign _8504 = _8502 == _2793;
    assign _8666 = _8504 ? _3796 : _8664;
    assign _8510 = _1884[3:0];
    assign _8512 = _8510 == _2788;
    assign _8668 = _8512 ? _3796 : _8666;
    assign _4706 = _1884[4:4];
    assign _4703 = _1884[5:5];
    assign _4704 = ~ _4703;
    assign _4701 = _1787 == _1599;
    assign _4702 = _1786 & _4701;
    assign _4705 = _4702 & _4704;
    assign _4707 = _4705 & _4706;
    assign _8669 = _4707 ? _8668 : _1591;
    assign _405 = _8669;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8684 <= _1591;
        else
            _8684 <= _405;
    end
    assign _2934 = _1884[3:0];
    assign _2936 = _2934 == _2767;
    assign _8672 = _2936 ? _3796 : _1591;
    assign _1903 = _1787 == _3463;
    assign _1904 = _1786 & _1903;
    assign _8673 = _1904 ? _8672 : _1591;
    assign _406 = _8673;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2320 <= _1591;
        else
            _2320 <= _406;
    end
    assign _8681 = _3510 | _2320;
    assign _8685 = _8681 | _8684;
    assign _8686 = _8685 | f_spec_we;
    assign _8687 = f_sweeping & _8686;
    assign _8692 = _8687 ? _1591 : _8690;
    assign _8519 = ~ f_sweeping;
    assign _8676 = _1803[4:4];
    assign _8675 = _4602 == _2843;
    assign _8677 = _8675 ? _8676 : _1591;
    assign _8678 = _4600 ? _8677 : _1591;
    assign _407 = _8678;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8517 <= _1591;
        else
            _8517 <= _407;
    end
    assign _8518 = _8517 & _438;
    assign _8520 = _8518 & _8519;
    assign _8680 = _8520 ? _3796 : f_sweeping;
    assign _8693 = f_sweeping ? _8692 : _8680;
    assign _408 = _8693;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_sweeping <= _1591;
        else
            f_sweeping <= _408;
    end
    assign _8707 = f_sweeping ? _8706 : _8699;
    assign _409 = _8707;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_image_valid <= _1591;
        else
            f_image_valid <= _409;
    end
    assign _8710 = _1803[0:0];
    assign _4602 = _1884[3:0];
    assign _8709 = _4602 == _2843;
    assign _8711 = _8709 ? _8710 : _1591;
    assign _4598 = _1884[4:4];
    assign _4599 = ~ _4598;
    assign _4595 = _1884[5:5];
    assign _4596 = ~ _4595;
    assign _4593 = _1787 == _1599;
    assign _1785 = ~ _1784;
    assign _1780 = _1774 & _1779;
    assign _1786 = _1780 & _1785;
    assign _4594 = _1786 & _4593;
    assign _4597 = _4594 & _4596;
    assign _4600 = _4597 & _4599;
    assign _8712 = _4600 ? _8711 : _1591;
    assign _410 = _8712;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3510 <= _1591;
        else
            _3510 <= _410;
    end
    assign _3514 = _3510 & f_image_valid;
    assign _3526 = _3514 & _3525;
    assign _3530 = _3526 & _3529;
    assign _8739 = _3530 ? _1819 : _8737;
    assign _411 = _8739;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _436 <= _3725;
        else
            _436 <= _411;
    end
    assign _438 = _436 == _3725;
    assign _3114 = ~ _438;
    assign _412 = _3114;
    assign _8806 = { _412,
                     _145,
                     _143,
                     _136,
                     _8804,
                     _8805,
                     _133,
                     _132 };
    assign _8803 = _1884[3:0];
    always @* begin
        case (_8803)
        0:
            _8820 = _8806;
        1:
            _8820 = _1737;
        2:
            _8820 = _8808;
        3:
            _8820 = _8810;
        4:
            _8820 = _2969;
        5:
            _8820 = _1025;
        6:
            _8820 = _8811;
        7:
            _8820 = _8813;
        8:
            _8820 = _8814;
        9:
            _8820 = _8815;
        10:
            _8820 = _8816;
        11:
            _8820 = _8817;
        12:
            _8820 = _8818;
        13:
            _8820 = _8819;
        14:
            _8820 = _6080;
        default:
            _8820 = _6073;
        endcase
    end
    assign _8802 = _1884[4:4];
    assign _8838 = _8802 ? _8837 : _8820;
    assign _8801 = _1884[5:5];
    assign _8858 = _8801 ? _8857 : _8838;
    assign _8799 = _1884[4:4];
    assign _8758 = _1884[15:3];
    assign _8760 = { _8758,
                     _1599 };
    assign _8757 = _1884 + _8416;
    assign _8752 = _1884[2:0];
    assign _8754 = _8752 == _3487;
    assign _8751 = _1787 == _3475;
    assign _8755 = _8751 & _8754;
    assign _8761 = _8755 ? _8760 : _8757;
    assign _8747 = _1884[15:8];
    assign _8748 = { _8747,
                     _1803 };
    assign _8744 = _1884[7:0];
    assign _8745 = { _1803,
                     _8744 };
    assign _8743 = _1777 == _1819;
    assign _8746 = _8743 ? _8745 : _1884;
    assign _8741 = _1777 == _1820;
    assign _8749 = _8741 ? _8748 : _8746;
    assign _8762 = _1779 ? _8761 : _8749;
    assign _8763 = _1774 ? _8762 : _1884;
    assign _413 = _8763;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1884 <= _1717;
        else
            _1884 <= _413;
    end
    assign _8798 = _1884[5:5];
    assign _8800 = _8798 & _8799;
    assign _8887 = _8800 ? _8886 : _8858;
    assign _1787 = _1783[2:0];
    always @* begin
        case (_1787)
        0:
            _8911 = _8887;
        1:
            _8911 = _1828;
        2:
            _8911 = _8894;
        3:
            _8911 = _8904;
        4:
            _8911 = _1828;
        5:
            _8911 = _8907;
        6:
            _8911 = _1828;
        default:
            _8911 = _8910;
        endcase
    end
    assign _415 = mosi;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1799 <= _1591;
        else
            _1799 <= _415;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1802 <= _1591;
        else
            _1802 <= _1799;
    end
    assign _8764 = _1803[6:0];
    assign _8765 = _1768 ? _8764 : _1796;
    assign _416 = _8765;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1796 <= _1815;
        else
            _1796 <= _416;
    end
    assign _1803 = { _1796,
                     _1802 };
    assign _8771 = _1777 == _3725;
    assign _8772 = _8771 ? _1803 : _1783;
    assign _8773 = _1774 ? _8772 : _1783;
    assign _8775 = _8769 ? _1828 : _8773;
    assign _417 = _8775;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1783 <= _1828;
        else
            _1783 <= _417;
    end
    assign _1784 = _1783[7:7];
    assign _8780 = _1777 + _1819;
    assign _8777 = _1777 == _3758;
    assign _8778 = ~ _8777;
    assign _8781 = _8778 ? _8780 : _1777;
    assign _1773 = _1771 == _3499;
    assign _1774 = _1768 & _1773;
    assign _8782 = _1774 ? _8781 : _1777;
    assign _8784 = _8769 ? _3725 : _8782;
    assign _418 = _8784;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1777 <= _3725;
        else
            _1777 <= _418;
    end
    assign _1779 = _1777 == _3758;
    assign _8796 = _1779 & _1784;
    assign _8912 = _8796 ? _8911 : _1828;
    assign _8793 = _8792[6:0];
    assign _8795 = { _8793,
                     _1591 };
    assign _8786 = _1771 + _3463;
    assign _1767 = ~ _1766;
    assign _1763 = _1756 & _1762;
    assign _1768 = _1763 & _1767;
    assign _8787 = _1768 ? _8786 : _1771;
    assign _8789 = _8769 ? _1599 : _8787;
    assign _419 = _8789;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1771 <= _1599;
        else
            _1771 <= _419;
    end
    assign _4815 = _1771 == _1599;
    assign _8913 = _4815 ? _8912 : _8795;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1766 <= _1591;
        else
            _1766 <= _1762;
    end
    assign _421 = sck;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1759 <= _1591;
        else
            _1759 <= _421;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1762 <= _1591;
        else
            _1762 <= _1759;
    end
    assign _4808 = ~ _1762;
    assign _4809 = _1756 & _4808;
    assign _4810 = _4809 & _1766;
    assign _8914 = _4810 ? _8913 : _8792;
    assign _8768 = ~ _1755;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8767 <= vdd;
        else
            _8767 <= _1755;
    end
    assign _8769 = _8767 & _8768;
    assign _8918 = _8769 ? _8917 : _8914;
    assign _422 = _8918;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _8792 <= _1828;
        else
            _8792 <= _422;
    end
    assign _8919 = _8792[7:7];
    assign vdd = 1'b1;
    assign _424 = clear;
    assign _426 = clock;
    assign _428 = cs_n;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1753 <= vdd;
        else
            _1753 <= _428;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1755 <= vdd;
        else
            _1755 <= _1753;
    end
    assign _1756 = ~ _1755;
    assign _8920 = _1756 & _8919;
    assign tr_gap = f_tr_gap;
    assign miso = _8920;
    assign irq = _3187;
    assign viol = _3158;
    assign entry = f_in_fetch;
    assign dbg = _3153;
    assign pins_out = _3101;
    assign pins_oe = _3099;
    assign ram_rec_addr = _2963;
    assign ram_rec_re = _2930;
    assign ram_rec_we = _2849;
    assign ram_rec_wdata = _2848;
    assign ram_cov_addr = _1901;
    assign ram_cov_re = _1875;
    assign ram_cov_we = _1870;
    assign ram_cov_wdata = _1853;

endmodule
