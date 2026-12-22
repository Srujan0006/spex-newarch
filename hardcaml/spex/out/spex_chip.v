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

    wire [23:0] _479;
    wire [23:0] _482;
    wire [23:0] _483;
    wire [23:0] _1;
    reg [23:0] _480;
    wire [31:0] _1848;
    wire [11:0] _1842;
    wire _1839;
    wire _1840;
    wire [11:0] _1841;
    wire _1843;
    wire [11:0] _1844;
    wire [11:0] _1845;
    wire [11:0] _1831;
    wire [11:0] _1608;
    wire [11:0] _1605;
    wire [12:0] _1602;
    wire [9:0] _1599;
    wire [12:0] _1600;
    wire [12:0] _1601;
    wire [2:0] _1595;
    reg [2:0] _1575;
    wire [2:0] _2;
    reg [2:0] _1596;
    wire [12:0] _1597;
    wire [12:0] _1582;
    wire [12:0] _1581;
    wire [15:0] _1576;
    wire _1580;
    wire [12:0] _1583;
    wire [12:0] _3;
    reg [12:0] _1592;
    wire _1598;
    wire [12:0] _1603;
    wire [12:0] _1589;
    wire _1604;
    wire [11:0] _1607;
    wire _1587;
    wire [15:0] _1584;
    wire _1585;
    wire _4;
    reg _1588;
    wire [11:0] _1609;
    wire [11:0] _5;
    reg [11:0] _1832;
    wire [11:0] _1612;
    reg [1:0] _1578;
    reg [15:0] _1579;
    wire [15:0] _1610;
    wire _1611;
    wire [11:0] _1614;
    wire [11:0] _6;
    reg [11:0] _1829;
    wire _1833;
    wire _1834;
    wire [11:0] _1835;
    wire [11:0] _1826;
    wire _1836;
    wire [11:0] _1837;
    wire [7:0] _1824;
    wire _1825;
    wire [11:0] _1838;
    wire [7:0] _1822;
    wire [7:0] _1821;
    wire [1:0] _1816;
    wire [1:0] _1815;
    wire _1746;
    wire _1741;
    wire _1747;
    wire _7;
    reg _1814;
    wire [1:0] _1817;
    wire [6:0] _1811;
    wire [8:0] _1818;
    wire [7:0] _1809;
    wire [8:0] _1810;
    wire [8:0] _1819;
    wire _1820;
    wire [7:0] _1823;
    wire [31:0] _1846;
    wire [31:0] _1788;
    wire [23:0] _1800;
    wire [31:0] _1801;
    wire [31:0] _1802;
    wire [31:0] _8;
    reg [31:0] _1789;
    wire [31:0] _1847;
    wire [31:0] _1849;
    wire _1865;
    wire _1866;
    wire _1870;
    wire _1863;
    wire _1858;
    wire _1856;
    wire _1854;
    wire _1853;
    wire _1855;
    wire _1857;
    wire _1859;
    wire f_host_cov_we;
    wire _1868;
    wire _1867;
    wire _1869;
    wire _1871;
    wire [7:0] _12;
    reg [7:0] _1896;
    wire [7:0] _13;
    reg [7:0] _1892;
    wire [7:0] _1884;
    wire [7:0] _1885;
    wire [7:0] _1886;
    wire [7:0] _14;
    reg [7:0] _1877;
    wire [7:0] _1887;
    wire [7:0] _1888;
    wire [7:0] _1889;
    wire [7:0] _1893;
    wire [7:0] _1897;
    wire [127:0] _1902;
    wire [119:0] _1904;
    wire [127:0] _1905;
    wire [127:0] _1906;
    wire [127:0] _16;
    reg [127:0] _1903;
    wire [7:0] _2791;
    wire [3:0] _2789;
    wire [3:0] _2788;
    wire _2790;
    wire [7:0] _2792;
    wire [7:0] _2786;
    wire [3:0] _2784;
    wire [3:0] _2783;
    wire _2785;
    wire [7:0] _2787;
    wire [7:0] _2781;
    wire [3:0] _2779;
    wire [3:0] _2778;
    wire _2780;
    wire [7:0] _2782;
    wire [7:0] _2776;
    wire [3:0] _2774;
    wire [3:0] _2773;
    wire _2775;
    wire [7:0] _2777;
    wire [7:0] _2771;
    wire [3:0] _2769;
    wire [3:0] _2768;
    wire _2770;
    wire [7:0] _2772;
    wire [7:0] _2766;
    wire [3:0] _2764;
    wire [3:0] _2763;
    wire _2765;
    wire [7:0] _2767;
    wire [7:0] _2761;
    wire [3:0] _2759;
    wire [3:0] _2758;
    wire _2760;
    wire [7:0] _2762;
    wire [7:0] _2756;
    wire [3:0] _2754;
    wire [3:0] _2753;
    wire _2755;
    wire [7:0] _2757;
    wire [7:0] _2751;
    wire [3:0] _2749;
    wire [3:0] _2748;
    wire _2750;
    wire [7:0] _2752;
    wire [7:0] _2746;
    wire [3:0] _2744;
    wire [3:0] _2743;
    wire _2745;
    wire [7:0] _2747;
    wire [7:0] _2741;
    wire [3:0] _2739;
    wire [3:0] _2738;
    wire _2740;
    wire [7:0] _2742;
    wire [7:0] _2736;
    wire [3:0] _2734;
    wire [3:0] _2733;
    wire _2735;
    wire [7:0] _2737;
    wire [7:0] _2731;
    wire [3:0] _2729;
    wire [3:0] _2728;
    wire _2730;
    wire [7:0] _2732;
    wire [7:0] _2726;
    wire [3:0] _2724;
    wire [3:0] _2723;
    wire _2725;
    wire [7:0] _2727;
    wire [7:0] _2721;
    wire [3:0] _2719;
    wire [3:0] _2718;
    wire _2720;
    wire [7:0] _2722;
    wire [7:0] _1913;
    wire [7:0] _17;
    reg [7:0] _1912;
    wire [7:0] _1940;
    wire [7:0] _18;
    reg [7:0] _1939;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2336;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2701;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2716;
    wire [7:0] _2715;
    wire [3:0] _2713;
    wire [3:0] _2712;
    wire _2714;
    wire [7:0] _2717;
    wire [127:0] _2793;
    wire [127:0] _2794;
    wire _2795;
    wire _2849;
    wire _2860;
    wire _2796;
    wire _2861;
    wire _2876;
    wire [1:0] _2904;
    wire [1:0] _2903;
    wire [1:0] _2905;
    wire [2:0] f_beat;
    wire [1:0] _2907;
    wire [7:0] _2908;
    wire [7:0] _2901;
    wire [7:0] _2883;
    wire [7:0] _2884;
    wire [7:0] _2885;
    wire [7:0] _26;
    reg [7:0] _2879;
    wire [1:0] _2894;
    wire [7:0] _2895;
    wire [7:0] _2893;
    wire [7:0] _2896;
    wire [7:0] _2897;
    wire [7:0] _2902;
    wire [7:0] _2909;
    wire [7:0] _3043;
    wire [7:0] _3044;
    wire [7:0] _3045;
    wire [7:0] _3046;
    wire [7:0] _3047;
    wire [3:0] _3098;
    wire [3:0] _3064;
    wire [1:0] _3050;
    wire [3:0] _3054;
    wire [3:0] _3049;
    wire [1:0] _3048;
    reg [3:0] _3099;
    wire _8794;
    wire _8793;
    wire [7:0] _8795;
    wire [7:0] _3160;
    wire [7:0] _34;
    reg [7:0] _3139;
    wire [7:0] _35;
    wire [7:0] _8788;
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
    wire [4:0] _3171;
    wire [4:0] _3172;
    wire [4:0] _3166;
    wire [4:0] _3167;
    wire [4:0] _3173;
    reg [4:0] _3176;
    wire [4:0] _36;
    wire _3190;
    wire _3191;
    reg [7:0] _3192;
    wire [4:0] _3185;
    wire [4:0] _3186;
    wire [4:0] _37;
    reg [4:0] _3170;
    reg [7:0] _3379;
    wire [7:0] _38;
    wire [7:0] _8785;
    wire [7:0] _8779;
    wire [7:0] _8778;
    wire [7:0] _8777;
    wire [7:0] _8776;
    wire [7:0] _8775;
    wire [2:0] _3445;
    wire _3446;
    wire _3447;
    wire [47:0] _3444;
    reg [47:0] _3448;
    wire [2:0] _3439;
    wire _3440;
    wire _3441;
    reg [47:0] _3442;
    wire [2:0] _3433;
    wire _3434;
    wire _3435;
    reg [47:0] _3436;
    wire [2:0] _3427;
    wire _3428;
    wire _3429;
    reg [47:0] _3430;
    wire [2:0] _3421;
    wire _3422;
    wire _3423;
    reg [47:0] _3424;
    wire [2:0] _3415;
    wire _3416;
    wire _3417;
    reg [47:0] _3418;
    wire [2:0] _3409;
    wire _3410;
    wire _3411;
    reg [47:0] _3412;
    wire [2:0] _3388;
    wire [2:0] _3389;
    wire [2:0] _39;
    reg [2:0] _3386;
    wire _3404;
    wire _3405;
    reg [47:0] _3406;
    wire [2:0] _3399;
    wire [2:0] _3400;
    wire [2:0] _40;
    reg [2:0] _3397;
    reg [47:0] _3449;
    wire [47:0] _41;
    wire [7:0] _8774;
    wire [2:0] _8773;
    reg [7:0] _8780;
    wire [7:0] _8782;
    wire [7:0] _8771;
    wire [7:0] _8770;
    wire [7:0] _8769;
    wire [31:0] _43;
    wire _3450;
    wire _3451;
    wire [31:0] _3453;
    wire [31:0] _44;
    wire [7:0] _8768;
    wire [1:0] _8767;
    reg [7:0] _8772;
    wire _3736;
    wire _3737;
    wire _3734;
    wire _3738;
    reg [7:0] _3728;
    wire [7:0] _3719;
    wire [7:0] _3720;
    wire [7:0] _3506;
    wire [7:0] _3505;
    wire [7:0] _3507;
    wire [7:0] _3503;
    wire [7:0] _3502;
    wire [7:0] _3501;
    wire [7:0] _3500;
    reg [7:0] _3504;
    wire [7:0] _3508;
    wire [7:0] _3509;
    wire [7:0] _3498;
    wire [7:0] _3499;
    wire [7:0] _3510;
    wire [7:0] _3560;
    wire [7:0] _3561;
    wire [7:0] _3563;
    wire [7:0] _3565;
    wire [7:0] _45;
    reg [7:0] f_poe;
    wire [7:0] _3721;
    reg [7:0] _3724;
    wire [7:0] _3714;
    reg _3040;
    wire _3038;
    wire _3037;
    wire _3035;
    wire _3036;
    wire _3034;
    wire _3033;
    wire _3032;
    wire [2:0] _3031;
    reg _3039;
    wire _3030;
    wire _3041;
    reg _3028;
    wire _3026;
    wire _3025;
    wire _3023;
    wire _3024;
    wire _3022;
    wire _3021;
    wire _3020;
    wire [2:0] _3019;
    reg _3027;
    wire _3018;
    wire _3029;
    reg _3016;
    wire _3014;
    wire _3013;
    wire _3011;
    wire _3012;
    wire _3010;
    wire _3009;
    wire _3008;
    wire [2:0] _3007;
    reg _3015;
    wire _3006;
    wire _3017;
    reg _3004;
    wire _3002;
    wire _3001;
    wire _2999;
    wire _3000;
    wire _2998;
    wire _2997;
    wire _2996;
    wire [2:0] _2995;
    reg _3003;
    wire _2994;
    wire _3005;
    reg _2992;
    wire _2990;
    wire _2989;
    wire _2987;
    wire _2988;
    wire _2986;
    wire _2985;
    wire _2984;
    wire [2:0] _2983;
    reg _2991;
    wire _2982;
    wire _2993;
    reg _2980;
    wire _2978;
    wire _2977;
    wire _2975;
    wire _2976;
    wire _2974;
    wire _2973;
    wire _2972;
    wire [2:0] _2971;
    reg _2979;
    wire _2970;
    wire _2981;
    reg _2968;
    wire _2966;
    wire _2965;
    wire _2963;
    wire _2964;
    wire _2962;
    wire _2961;
    wire _2960;
    wire [2:0] _2959;
    reg _2967;
    wire _2958;
    wire _2969;
    wire _3605;
    wire _3602;
    wire _3603;
    wire _3604;
    wire _3606;
    wire _3608;
    wire _46;
    reg _2954;
    wire _2951;
    wire f_lane1_ck;
    wire _3648;
    wire _3645;
    wire _3646;
    wire _3647;
    wire _3649;
    wire _3651;
    wire _47;
    reg _2949;
    wire _2946;
    wire f_lane0_ck;
    reg _2956;
    wire _2944;
    wire _2943;
    wire _2939;
    wire _2940;
    wire _2938;
    wire _2937;
    wire [3:0] _3678;
    wire [7:0] _3680;
    wire [1:0] _3675;
    wire [5:0] _3674;
    wire [7:0] _3676;
    wire [6:0] _3670;
    wire [7:0] _3672;
    wire _3669;
    wire [7:0] _3673;
    wire _3668;
    wire [7:0] _3677;
    wire _3667;
    wire [7:0] _3681;
    wire [7:0] _3682;
    wire [3:0] _3555;
    wire [7:0] _3557;
    wire [5:0] _3551;
    wire [7:0] _3553;
    wire [6:0] _3547;
    wire [7:0] _3549;
    wire [7:0] _3544;
    wire [7:0] _3543;
    wire [7:0] _3542;
    reg [7:0] _3546;
    wire _3526;
    wire [7:0] _3550;
    wire _3525;
    wire [7:0] _3554;
    wire _3524;
    wire [7:0] _3558;
    wire _3511;
    wire f_a_tx_en;
    wire [7:0] _3559;
    wire [7:0] _3665;
    wire [7:0] _3660;
    wire [7:0] _3659;
    wire [7:0] _3661;
    wire [7:0] _3657;
    wire [7:0] _3656;
    wire [7:0] _3655;
    wire [7:0] _3654;
    reg [7:0] _3658;
    wire [7:0] _3662;
    wire [7:0] _3663;
    wire [7:0] _3495;
    wire [7:0] _3494;
    wire [7:0] _3496;
    wire [7:0] _3492;
    wire [7:0] _3491;
    wire [7:0] _3490;
    wire [7:0] _3489;
    reg [7:0] _3493;
    wire [7:0] f_a_mask;
    wire [7:0] _3652;
    wire [7:0] _3653;
    wire [7:0] _3664;
    wire [7:0] _3666;
    wire [7:0] _3683;
    wire _3486;
    wire f_drive;
    wire _3488;
    wire [7:0] _3684;
    wire [7:0] _3686;
    wire [7:0] _48;
    reg [7:0] f_pout;
    wire _2934;
    wire [23:0] _2929;
    wire [2:0] _2930;
    reg _2945;
    wire [5:0] _3691;
    wire [5:0] _3690;
    wire _3692;
    wire _3688;
    wire _3689;
    wire _3693;
    wire [7:0] _3694;
    wire [7:0] _49;
    reg [7:0] _2918;
    wire _2919;
    wire _2957;
    wire [7:0] _3042;
    wire [7:0] _50;
    wire [7:0] _3715;
    reg [7:0] _3718;
    wire [7:0] _3725;
    wire [7:0] _3729;
    wire _3731;
    wire _3732;
    wire _3711;
    wire _3712;
    wire [1:0] _3708;
    wire _3709;
    wire _3713;
    wire _3705;
    wire [5:0] _3703;
    wire _3704;
    wire _3706;
    wire _3702;
    wire _3707;
    wire [3:0] f_trip_now;
    wire [3:0] _3740;
    wire [3:0] _3742;
    wire [3:0] _51;
    reg [3:0] trip_r;
    wire [3:0] _52;
    wire _3746;
    wire _3747;
    wire _3748;
    wire _3750;
    wire _53;
    reg _3745;
    wire _54;
    wire _55;
    wire [7:0] _8762;
    wire [7:0] _8760;
    wire [7:0] _8759;
    wire [7:0] _8758;
    wire [31:0] _4398;
    wire _4396;
    wire [31:0] _4399;
    wire _4388;
    wire [31:0] _4391;
    wire _4380;
    wire [31:0] _4383;
    wire _4372;
    wire [31:0] _4375;
    wire _4364;
    wire [31:0] _4367;
    wire _4356;
    wire [31:0] _4359;
    wire _4348;
    wire [31:0] _4351;
    wire _4340;
    wire [31:0] _4343;
    wire _4332;
    wire [31:0] _4335;
    wire _4324;
    wire [31:0] _4327;
    wire _4316;
    wire [31:0] _4319;
    wire _4308;
    wire [31:0] _4311;
    wire _4300;
    wire [31:0] _4303;
    wire _4292;
    wire [31:0] _4295;
    wire _4284;
    wire [31:0] _4287;
    wire _4276;
    wire [31:0] _4279;
    wire _4268;
    wire [31:0] _4271;
    wire _4260;
    wire [31:0] _4263;
    wire _4252;
    wire [31:0] _4255;
    wire _4244;
    wire [31:0] _4247;
    wire [7:0] _4236;
    wire [2:0] _4219;
    wire [28:0] _3758;
    wire [28:0] _3760;
    wire [28:0] _3761;
    wire [2:0] _3754;
    wire _3756;
    wire [28:0] _3762;
    wire [28:0] _56;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4216;
    wire [2:0] _3780;
    wire _3776;
    wire _3777;
    wire _3774;
    wire _3778;
    wire [2:0] _3781;
    wire _3771;
    wire _3772;
    wire _3769;
    wire _3768;
    wire _3770;
    wire _3773;
    wire [2:0] _3783;
    wire _3764;
    wire [2:0] _3784;
    wire [2:0] _57;
    reg [2:0] _3767;
    wire _4207;
    wire [2:0] _4209;
    wire [2:0] _3801;
    wire _3797;
    wire _3798;
    wire _3795;
    wire _3799;
    wire [2:0] _3802;
    wire _3792;
    wire _3793;
    wire _3790;
    wire _3789;
    wire _3791;
    wire _3794;
    wire [2:0] _3804;
    wire _3785;
    wire [2:0] _3805;
    wire [2:0] _58;
    reg [2:0] _3788;
    wire _4204;
    wire [2:0] _4206;
    wire [2:0] _4210;
    wire [2:0] _3822;
    wire _3818;
    wire _3819;
    wire _3816;
    wire _3820;
    wire [2:0] _3823;
    wire _3813;
    wire _3814;
    wire _3811;
    wire _3810;
    wire _3812;
    wire _3815;
    wire [2:0] _3825;
    wire _3806;
    wire [2:0] _3826;
    wire [2:0] _59;
    reg [2:0] _3809;
    wire _4200;
    wire [2:0] _4202;
    wire [2:0] _3843;
    wire _3839;
    wire _3840;
    wire _3837;
    wire _3841;
    wire [2:0] _3844;
    wire _3834;
    wire _3835;
    wire _3832;
    wire _3831;
    wire _3833;
    wire _3836;
    wire [2:0] _3846;
    wire _3827;
    wire [2:0] _3847;
    wire [2:0] _60;
    reg [2:0] _3830;
    wire _4197;
    wire [2:0] _4199;
    wire [2:0] _4203;
    wire [2:0] _4211;
    wire [2:0] _3864;
    wire _3860;
    wire _3861;
    wire _3858;
    wire _3862;
    wire [2:0] _3865;
    wire _3855;
    wire _3856;
    wire _3853;
    wire _3852;
    wire _3854;
    wire _3857;
    wire [2:0] _3867;
    wire _3848;
    wire [2:0] _3868;
    wire [2:0] _61;
    reg [2:0] _3851;
    wire _4192;
    wire [2:0] _4194;
    wire [2:0] _3885;
    wire _3881;
    wire _3882;
    wire _3879;
    wire _3883;
    wire [2:0] _3886;
    wire _3876;
    wire _3877;
    wire _3874;
    wire _3873;
    wire _3875;
    wire _3878;
    wire [2:0] _3888;
    wire _3869;
    wire [2:0] _3889;
    wire [2:0] _62;
    reg [2:0] _3872;
    wire _4189;
    wire [2:0] _4191;
    wire [2:0] _4195;
    wire [2:0] _3906;
    wire _3902;
    wire _3903;
    wire _3900;
    wire _3904;
    wire [2:0] _3907;
    wire _3897;
    wire _3898;
    wire _3895;
    wire _3894;
    wire _3896;
    wire _3899;
    wire [2:0] _3909;
    wire _3890;
    wire [2:0] _3910;
    wire [2:0] _63;
    reg [2:0] _3893;
    wire _4185;
    wire [2:0] _4187;
    wire [2:0] _3927;
    wire _3923;
    wire _3924;
    wire _3921;
    wire _3925;
    wire [2:0] _3928;
    wire _3918;
    wire _3919;
    wire _3916;
    wire _3915;
    wire _3917;
    wire _3920;
    wire [2:0] _3930;
    wire _3911;
    wire [2:0] _3931;
    wire [2:0] _64;
    reg [2:0] _3914;
    wire _4182;
    wire [2:0] _4184;
    wire [2:0] _4188;
    wire [2:0] _4196;
    wire [2:0] _4212;
    wire _4177;
    wire _4176;
    wire _4178;
    wire _4174;
    wire _4173;
    wire _4175;
    wire _4179;
    wire _4170;
    wire _4169;
    wire _4171;
    wire _4167;
    wire _4166;
    wire _4168;
    wire _4172;
    wire _4180;
    wire [2:0] _4213;
    wire [2:0] _3950;
    wire _3946;
    wire _3947;
    wire _3944;
    wire _3948;
    wire [2:0] _3951;
    wire _3941;
    wire _3942;
    wire _3940;
    wire _3943;
    wire [2:0] _3953;
    wire _3934;
    wire [2:0] _3939;
    wire _3932;
    wire [2:0] _3954;
    wire [2:0] _65;
    reg [2:0] _3937;
    wire _4155;
    wire _4154;
    wire _4156;
    wire [2:0] _4158;
    wire [2:0] _3972;
    wire _3968;
    wire _3969;
    wire _3966;
    wire _3970;
    wire [2:0] _3973;
    wire _3963;
    wire _3964;
    wire _3962;
    wire _3965;
    wire [2:0] _3975;
    wire _3956;
    wire [2:0] _3961;
    wire _3955;
    wire [2:0] _3976;
    wire [2:0] _66;
    reg [2:0] _3959;
    wire _4150;
    wire _4149;
    wire _4151;
    wire [2:0] _4153;
    wire _4159;
    wire [2:0] _4160;
    wire [2:0] _3994;
    wire _3990;
    wire _3991;
    wire _3988;
    wire _3992;
    wire [2:0] _3995;
    wire _3985;
    wire _3986;
    wire _3984;
    wire _3987;
    wire [2:0] _3997;
    wire _3978;
    wire [2:0] _3983;
    wire _3977;
    wire [2:0] _3998;
    wire [2:0] _67;
    reg [2:0] _3981;
    wire _4143;
    wire _4142;
    wire _4144;
    wire [2:0] _4146;
    wire [2:0] _4016;
    wire _4012;
    wire _4013;
    wire _4010;
    wire _4014;
    wire [2:0] _4017;
    wire _4007;
    wire _4008;
    wire _4006;
    wire _4009;
    wire [2:0] _4019;
    wire _4000;
    wire [2:0] _4005;
    wire _3999;
    wire [2:0] _4020;
    wire [2:0] _68;
    reg [2:0] _4003;
    wire _4138;
    wire _4137;
    wire _4139;
    wire [2:0] _4141;
    wire _4147;
    wire [2:0] _4148;
    wire _4161;
    wire [2:0] _4162;
    wire [2:0] _4038;
    wire _4034;
    wire _4035;
    wire _4032;
    wire _4036;
    wire [2:0] _4039;
    wire _4029;
    wire _4030;
    wire _4028;
    wire _4031;
    wire [2:0] _4041;
    wire _4022;
    wire [2:0] _4027;
    wire _4021;
    wire [2:0] _4042;
    wire [2:0] _69;
    reg [2:0] _4025;
    wire _4129;
    wire _4128;
    wire _4130;
    wire [2:0] _4132;
    wire [2:0] _4060;
    wire _4056;
    wire _4057;
    wire _4054;
    wire _4058;
    wire [2:0] _4061;
    wire _4051;
    wire _4052;
    wire _4050;
    wire _4053;
    wire [2:0] _4063;
    wire _4044;
    wire [2:0] _4049;
    wire _4043;
    wire [2:0] _4064;
    wire [2:0] _70;
    reg [2:0] _4047;
    wire _4124;
    wire _4123;
    wire _4125;
    wire [2:0] _4127;
    wire _4133;
    wire [2:0] _4134;
    wire [2:0] _4082;
    wire _4078;
    wire _4079;
    wire _4076;
    wire _4080;
    wire [2:0] _4083;
    wire _4073;
    wire _4074;
    wire _4072;
    wire _4075;
    wire [2:0] _4085;
    wire _4066;
    wire [2:0] _4071;
    wire _4065;
    wire [2:0] _4086;
    wire [2:0] _71;
    reg [2:0] _4069;
    wire _4117;
    wire _4116;
    wire _4118;
    wire [2:0] _4120;
    wire [2:0] _4104;
    wire _4100;
    wire _4101;
    wire _4098;
    wire _4102;
    wire [2:0] _4105;
    wire _4095;
    wire _4096;
    wire _4094;
    wire _4097;
    wire [2:0] _4107;
    wire _4088;
    wire [2:0] _4093;
    wire _4087;
    wire [2:0] _4108;
    wire [2:0] _72;
    reg [2:0] _4091;
    wire _4112;
    wire _4111;
    wire _4113;
    wire [2:0] _4115;
    wire _4121;
    wire [2:0] _4122;
    wire _4135;
    wire [2:0] _4136;
    wire _4163;
    wire [2:0] _4164;
    wire [2:0] _4165;
    wire [2:0] _4214;
    wire [2:0] _4109;
    wire _4215;
    wire [28:0] _4218;
    wire [31:0] _4220;
    wire [47:0] _4221;
    reg [47:0] _4224;
    wire [47:0] _73;
    wire [5:0] _4235;
    wire [1:0] _4233;
    reg [1:0] _3053;
    wire [1:0] _4234;
    wire [1:0] _3086;
    wire [1:0] _3088;
    reg [1:0] _3091;
    wire [19:0] _4237;
    wire [31:0] _4239;
    wire [31:0] _4240;
    wire [30:0] _4241;
    wire [31:0] _4243;
    wire [31:0] _4248;
    wire [30:0] _4249;
    wire [31:0] _4251;
    wire [31:0] _4256;
    wire [30:0] _4257;
    wire [31:0] _4259;
    wire [31:0] _4264;
    wire [30:0] _4265;
    wire [31:0] _4267;
    wire [31:0] _4272;
    wire [30:0] _4273;
    wire [31:0] _4275;
    wire [31:0] _4280;
    wire [30:0] _4281;
    wire [31:0] _4283;
    wire [31:0] _4288;
    wire [30:0] _4289;
    wire [31:0] _4291;
    wire [31:0] _4296;
    wire [30:0] _4297;
    wire [31:0] _4299;
    wire [31:0] _4304;
    wire [30:0] _4305;
    wire [31:0] _4307;
    wire [31:0] _4312;
    wire [30:0] _4313;
    wire [31:0] _4315;
    wire [31:0] _4320;
    wire [30:0] _4321;
    wire [31:0] _4323;
    wire [31:0] _4328;
    wire [30:0] _4329;
    wire [31:0] _4331;
    wire [31:0] _4336;
    wire [30:0] _4337;
    wire [31:0] _4339;
    wire [31:0] _4344;
    wire [30:0] _4345;
    wire [31:0] _4347;
    wire [31:0] _4352;
    wire [30:0] _4353;
    wire [31:0] _4355;
    wire [31:0] _4360;
    wire [30:0] _4361;
    wire [31:0] _4363;
    wire [31:0] _4368;
    wire [30:0] _4369;
    wire [31:0] _4371;
    wire [31:0] _4376;
    wire [30:0] _4377;
    wire [31:0] _4379;
    wire [31:0] _4384;
    wire [30:0] _4385;
    wire [31:0] _4387;
    wire [31:0] _4392;
    wire [30:0] _4393;
    wire [31:0] _4395;
    wire [31:0] _4400;
    reg _3104;
    reg _3057;
    wire _4229;
    wire [31:0] _4401;
    reg _4227;
    wire _4228;
    wire [31:0] _4403;
    wire [31:0] _74;
    reg [31:0] _4232;
    wire [31:0] _75;
    wire [7:0] _8757;
    wire [2:0] _8756;
    reg [7:0] _8763;
    wire [7:0] _8754;
    wire [7:0] _8752;
    wire [7:0] _8750;
    wire [7:0] _8748;
    wire [7:0] _8746;
    wire [7:0] _8744;
    wire [7:0] _8742;
    wire [7:0] _8740;
    wire [2:0] _8738;
    reg [7:0] _8755;
    wire _8737;
    wire [7:0] _8764;
    wire [7:0] _76;
    wire [7:0] _8734;
    wire [7:0] _8732;
    wire [15:0] _77;
    wire [7:0] _8731;
    wire [7:0] _78;
    wire [3:0] _8729;
    wire [7:0] _8730;
    wire [7:0] _8727;
    wire [3:0] _8725;
    wire [7:0] _8726;
    wire [23:0] _4407;
    wire [23:0] _79;
    wire [7:0] _8723;
    wire [7:0] _8722;
    wire [7:0] _8721;
    wire [7:0] _8720;
    wire [7:0] _8719;
    wire [7:0] _4440;
    wire _4436;
    wire _4437;
    wire _4428;
    wire _4425;
    wire _4426;
    wire _4422;
    wire _4419;
    wire _4420;
    wire _4421;
    wire _4423;
    wire _4427;
    wire _4429;
    wire _4418;
    wire _4430;
    wire _4431;
    wire _4438;
    wire [7:0] _4441;
    wire [7:0] _4443;
    wire [7:0] _80;
    reg [7:0] _4434;
    wire [7:0] _4479;
    wire _4475;
    wire _4476;
    wire _4467;
    wire _4464;
    wire _4465;
    wire _4461;
    wire _4458;
    wire _4459;
    wire _4460;
    wire _4462;
    wire _4466;
    wire _4468;
    wire _4417;
    wire _4456;
    wire _4457;
    wire _4469;
    wire _4470;
    wire _4477;
    wire [7:0] _4480;
    wire [7:0] _4482;
    wire [7:0] _81;
    reg [7:0] _4473;
    wire [7:0] _4525;
    wire _4521;
    wire _4522;
    wire _4515;
    wire _4516;
    wire _4523;
    wire [7:0] _4526;
    wire [7:0] _4528;
    wire [7:0] _82;
    reg [7:0] _4519;
    wire [7:0] _4538;
    wire _4534;
    wire _4535;
    wire _4536;
    wire [7:0] _4539;
    wire [7:0] _4541;
    wire [7:0] _83;
    reg [7:0] _4532;
    wire [7:0] _4574;
    wire _4570;
    wire _4571;
    wire _4565;
    wire _4572;
    wire [7:0] _4575;
    wire _4555;
    wire _4554;
    wire _4556;
    wire _4557;
    wire _84;
    reg _4410;
    wire [7:0] _4577;
    wire [7:0] _85;
    reg [7:0] _4568;
    wire [39:0] _4578;
    wire [39:0] _86;
    wire [7:0] _8718;
    wire [3:0] _8717;
    reg [7:0] _8735;
    wire [7:0] _8714;
    wire [6:0] _87;
    wire [7:0] _8712;
    wire [7:0] _8711;
    wire [4:0] _8708;
    wire _8706;
    wire [7:0] _8709;
    wire [7:0] _8705;
    wire [7:0] _8704;
    wire [7:0] _8703;
    wire [7:0] _8702;
    wire _4611;
    wire _4616;
    wire _4600;
    wire _4605;
    wire _4617;
    wire _4593;
    wire _4594;
    wire _4618;
    wire _4623;
    wire _4625;
    wire _88;
    reg _4621;
    wire _89;
    wire _4626;
    wire _4642;
    wire _4647;
    wire _4649;
    wire _90;
    reg _4645;
    wire _91;
    wire _92;
    wire _93;
    wire [7:0] _8701;
    wire [3:0] _4658;
    wire _4660;
    wire [7:0] _4661;
    wire [7:0] _4662;
    wire [7:0] _94;
    reg [7:0] _2922;
    wire [3:0] _4663;
    wire _4665;
    wire [7:0] _4666;
    wire [7:0] _4667;
    wire [7:0] _95;
    reg [7:0] _2925;
    wire [3:0] _4668;
    wire _4670;
    wire [7:0] _4671;
    wire [7:0] _4672;
    wire [7:0] _96;
    reg [7:0] _2928;
    wire [3:0] _8699;
    reg [7:0] _8715;
    wire [7:0] _8697;
    wire [2:0] _4708;
    wire [2:0] _4678;
    wire [2:0] _4679;
    wire [2:0] _4709;
    wire [2:0] _4711;
    wire [2:0] _4713;
    wire [2:0] _97;
    reg [2:0] _4675;
    wire [7:0] _4756;
    wire [2:0] _4749;
    wire [2:0] _4719;
    wire [2:0] _4720;
    wire [2:0] _4750;
    wire [2:0] _4752;
    wire [2:0] _4754;
    wire [2:0] _98;
    reg [2:0] _4716;
    wire [7:0] _4755;
    wire [15:0] _4757;
    wire [15:0] _99;
    wire [7:0] _8696;
    wire [7:0] _8695;
    wire [7:0] _8694;
    wire [23:0] _4774;
    wire [3:0] _4770;
    wire _4772;
    wire _4768;
    wire _4766;
    wire _4769;
    wire _4773;
    wire [23:0] _4775;
    wire [23:0] _4776;
    wire [23:0] _4777;
    wire [23:0] _100;
    reg [23:0] _4763;
    wire [7:0] _8693;
    wire [31:0] _4778;
    wire [31:0] _4779;
    wire [31:0] _101;
    reg [31:0] ts_reg;
    wire [31:0] _102;
    wire [7:0] _8692;
    wire [5:0] _103;
    wire [7:0] _8691;
    wire [2:0] _4858;
    wire [2:0] _4860;
    wire [2:0] _104;
    reg [2:0] _4857;
    wire [2:0] _105;
    wire _4853;
    wire [2:0] _4843;
    wire [2:0] _4840;
    wire [2:0] _4844;
    wire [2:0] _4836;
    wire [2:0] _4837;
    wire [2:0] _4845;
    wire _4828;
    wire _4821;
    wire _4822;
    wire _4823;
    wire _4824;
    wire _4829;
    wire _4830;
    wire _4814;
    wire _4815;
    wire _4813;
    wire _4816;
    wire _4817;
    wire _4818;
    wire _4810;
    wire _4811;
    wire _4868;
    wire _4870;
    wire [1:0] _4872;
    wire _4865;
    wire _4867;
    wire [1:0] _4874;
    wire [1:0] _4875;
    wire [1:0] _106;
    reg [1:0] _4807;
    wire _4808;
    wire _4809;
    wire _4812;
    wire _4819;
    wire _107;
    reg f_tw_v;
    wire _4801;
    wire _4802;
    wire _108;
    reg _1808;
    wire _4798;
    wire _4797;
    wire _4799;
    wire _4795;
    wire _4792;
    wire _4787;
    wire _4788;
    wire _4789;
    wire _4790;
    wire _4793;
    wire [1:0] _1881;
    wire _1883;
    wire _4878;
    wire _1785;
    wire _1786;
    wire _4879;
    wire _109;
    reg _1852;
    wire _4794;
    wire _4796;
    wire _4800;
    wire _4803;
    wire _4784;
    wire _4783;
    wire _4785;
    wire _4804;
    wire _4820;
    wire _4831;
    wire [2:0] _4846;
    wire _4848;
    wire _4849;
    wire _4854;
    wire _4886;
    wire _4882;
    wire _4881;
    wire _4883;
    wire _4884;
    wire _110;
    reg _3697;
    wire _4888;
    wire _111;
    reg _4852;
    wire _112;
    wire _113;
    wire _4563;
    wire [7:0] _4890;
    wire [7:0] _4891;
    wire [7:0] _4893;
    wire [7:0] _114;
    reg [7:0] _1874;
    wire _4900;
    wire _4902;
    wire _475;
    wire _471;
    wire _476;
    wire [23:0] _464;
    wire [23:0] _4896;
    wire [23:0] _4895;
    wire [23:0] _4897;
    wire [23:0] _4898;
    wire [23:0] _115;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _465;
    wire _460;
    wire _466;
    wire _467;
    wire _477;
    wire _4903;
    wire _4905;
    wire _116;
    reg tr_full;
    wire [3:0] _4914;
    wire _4916;
    wire _4911;
    wire _4912;
    wire _4909;
    wire _4907;
    wire _4908;
    wire _4910;
    wire _4913;
    wire _4917;
    wire [7:0] _4918;
    wire [7:0] _117;
    reg [7:0] _454;
    wire [7:0] _455;
    wire _457;
    wire _458;
    wire _4920;
    wire _4922;
    wire _118;
    reg f_tr_first;
    wire _440;
    wire _435;
    wire _436;
    wire _441;
    wire _459;
    wire _4562;
    wire _4564;
    wire [7:0] _119;
    reg [7:0] _1745;
    wire [7:0] _1742;
    wire _4559;
    wire _4560;
    wire _4923;
    wire _4924;
    wire _120;
    reg _1740;
    wire _4925;
    wire _121;
    reg f_tr_on;
    wire _1736;
    wire _1735;
    wire _1737;
    wire _4558;
    wire _4561;
    wire _4926;
    wire _4928;
    wire _4930;
    wire _122;
    reg _3097;
    wire _123;
    wire _4529;
    wire _4935;
    wire _4937;
    wire _124;
    reg _4933;
    wire _125;
    wire _4938;
    wire f_pkt_drop1;
    wire _126;
    wire _4940;
    wire f_pkt_drop0;
    wire _127;
    wire _4947;
    wire _4945;
    wire _4513;
    wire _4506;
    wire _4514;
    wire _4454;
    wire _4450;
    wire _4455;
    wire _4942;
    wire _128;
    wire _4943;
    wire _4944;
    wire _4946;
    wire _4948;
    wire _4950;
    wire _4952;
    wire _129;
    reg _3094;
    wire _130;
    wire [7:0] _8689;
    wire _4954;
    wire [7:0] _4955;
    wire [7:0] _4956;
    wire [7:0] _131;
    reg [7:0] _2915;
    wire [7:0] _8688;
    wire [7:0] _8686;
    wire _132;
    wire _133;
    wire _134;
    wire _8683;
    wire _135;
    wire _8682;
    wire _3058;
    wire _3059;
    wire _136;
    wire _4966;
    wire _4965;
    wire _4967;
    wire _4968;
    wire _4970;
    wire _4959;
    wire _4958;
    wire _4960;
    wire _4961;
    wire _137;
    reg _4964;
    wire _4972;
    wire _4974;
    wire _138;
    reg _3132;
    wire [3:0] _4991;
    wire [3:0] _4989;
    wire [3:0] _4992;
    wire _3393;
    wire [2:0] _4980;
    wire _4982;
    wire _4978;
    wire _4979;
    wire _4983;
    wire _4986;
    wire _139;
    reg _3392;
    wire _3394;
    wire _3381;
    wire _3382;
    wire _3383;
    wire _4987;
    wire [3:0] _4993;
    reg [3:0] _4996;
    wire [3:0] _140;
    wire _3126;
    wire _3127;
    wire [4:0] _5000;
    wire [3:0] _4997;
    wire _4999;
    wire [4:0] _5001;
    wire [4:0] _5002;
    wire [4:0] _141;
    reg [4:0] _3119;
    wire [5:0] _3120;
    wire _3121;
    wire _3122;
    wire _3116;
    wire _3123;
    wire [5:0] _3106;
    wire [4:0] _5007;
    wire _5006;
    wire [5:0] _5008;
    wire [3:0] _5003;
    wire _5005;
    wire [5:0] _5009;
    wire [5:0] _5010;
    wire [5:0] _142;
    reg [5:0] _3107;
    wire [4:0] _3108;
    wire _3110;
    wire [4:0] _3112;
    wire [5:0] _3113;
    wire _3114;
    wire _3115;
    wire _3124;
    wire _3128;
    wire _3129;
    wire _3133;
    wire _143;
    wire _5015;
    wire _5017;
    wire _5013;
    wire _5019;
    wire _5020;
    wire _5021;
    wire _5011;
    wire _5022;
    wire _5024;
    wire _144;
    reg _3063;
    wire _145;
    wire [1:0] _8612;
    wire [1:0] _8608;
    wire _8599;
    wire [1:0] _8601;
    wire _8598;
    wire [1:0] _8603;
    wire _8597;
    wire [1:0] _8605;
    wire [1:0] _8606;
    wire [7:0] _1725;
    wire _1727;
    wire _1718;
    wire [15:0] _1713;
    wire _1714;
    wire _1715;
    wire _1712;
    wire _1716;
    wire _1719;
    wire [3:0] _1709;
    wire _1711;
    wire _1720;
    wire _1707;
    wire _1703;
    wire _1704;
    wire _1701;
    wire _1705;
    wire _1708;
    wire _1699;
    wire [15:0] _1694;
    wire _1695;
    wire _1692;
    wire _1696;
    wire _1690;
    wire _1697;
    wire _1700;
    wire [1:0] _1689;
    reg _1721;
    wire _1688;
    wire _1722;
    wire [15:0] _1673;
    wire _1675;
    wire [16:0] _1668;
    wire [15:0] _1663;
    wire [15:0] _1661;
    wire [15:0] _1660;
    wire _1658;
    wire _1659;
    wire [15:0] _1662;
    wire [15:0] _1664;
    wire [16:0] _1665;
    wire [16:0] _1666;
    reg [16:0] _1669;
    wire _1670;
    wire _1671;
    wire [15:0] _1653;
    wire _1655;
    wire [13:0] _1645;
    wire [16:0] _1646;
    wire [15:0] _1642;
    wire [15:0] _1640;
    wire [15:0] _1639;
    wire _1637;
    wire _1638;
    wire [15:0] _1641;
    wire [15:0] _1643;
    wire [16:0] _1644;
    wire [16:0] _1647;
    reg [16:0] _1650;
    wire [16:0] _1635;
    wire _1651;
    wire _1652;
    wire _1656;
    wire _1672;
    wire [1:0] _1577;
    reg [15:0] _1632;
    wire _1634;
    wire _1676;
    wire [7:0] _1626;
    wire _1628;
    wire _1629;
    wire _1625;
    wire _1630;
    wire [7:0] _1619;
    wire [7:0] _1617;
    wire [7:0] _1618;
    wire [7:0] _1620;
    wire _1622;
    wire _1623;
    wire _1631;
    wire _1677;
    wire _1687;
    wire _1723;
    wire _1724;
    wire _1728;
    wire f_fire3;
    wire [7:0] _1146;
    wire _1148;
    wire _1134;
    wire _1130;
    wire _1131;
    wire _1128;
    wire _1132;
    wire _1135;
    wire [3:0] _1125;
    wire _1127;
    wire _1136;
    wire _1120;
    wire _1116;
    wire _1117;
    wire _1114;
    wire _1118;
    wire _1121;
    wire _1112;
    wire [15:0] _1107;
    wire _1108;
    wire _1102;
    wire _1109;
    wire _1100;
    wire _1110;
    wire _1113;
    wire [1:0] _1099;
    reg _1137;
    wire _1098;
    wire _1138;
    wire [15:0] _947;
    wire _949;
    wire [15:0] _937;
    wire [15:0] _935;
    wire [15:0] _934;
    wire _932;
    wire _933;
    wire [15:0] _936;
    wire [15:0] _938;
    wire [16:0] _939;
    wire [16:0] _940;
    reg [16:0] _943;
    wire _944;
    wire _945;
    wire [15:0] _927;
    wire _929;
    wire [16:0] _920;
    wire [15:0] _558;
    wire [15:0] _553;
    wire [15:0] _552;
    wire _550;
    wire _551;
    wire [15:0] _554;
    wire [15:0] _559;
    wire [16:0] _560;
    wire [16:0] _921;
    reg [16:0] _924;
    wire [16:0] _540;
    wire _925;
    wire _926;
    wire _930;
    wire _946;
    wire [1:0] _526;
    reg [15:0] _536;
    wire _538;
    wire _950;
    wire [7:0] _520;
    wire _522;
    wire _523;
    wire _510;
    wire _524;
    wire [7:0] _503;
    wire [7:0] _501;
    wire [7:0] _502;
    wire [7:0] _504;
    wire _506;
    wire _8325;
    wire [127:0] _8326;
    wire [2:0] _8317;
    wire [2:0] _8319;
    wire [2:0] _8313;
    wire _8308;
    wire [2:0] _8310;
    wire [7:0] _3081;
    wire _3083;
    wire _3084;
    wire _3079;
    wire _3080;
    wire f_unexp_now;
    wire _5028;
    wire _5029;
    wire _5031;
    wire _5032;
    wire _5027;
    wire _5025;
    wire _5033;
    wire _146;
    reg _3076;
    wire _3077;
    wire [15:0] _8302;
    wire _8298;
    wire [14:0] _8297;
    wire [15:0] _8299;
    wire [15:0] _8294;
    wire [15:0] _8295;
    wire _8291;
    wire _8292;
    wire _8293;
    wire [15:0] _8296;
    wire _8288;
    wire _8289;
    wire [15:0] _8300;
    wire _8286;
    wire _612;
    wire _616;
    wire _610;
    wire _617;
    wire _605;
    wire [5:0] _5082;
    wire [5:0] _147;
    reg [5:0] f_pf_loc;
    wire [5:0] _5074;
    wire [5:0] _5073;
    wire [5:0] _5075;
    wire _5071;
    wire _5070;
    wire _5072;
    wire [5:0] _5076;
    wire [5:0] _5067;
    wire [5:0] _5066;
    wire [5:0] _5068;
    wire _5064;
    wire _5063;
    wire _5065;
    wire [5:0] _5069;
    wire _1681;
    wire _1680;
    wire _1682;
    wire _1683;
    wire _1684;
    wire [3:0] _1678;
    reg _1685;
    wire _1686;
    wire _5061;
    wire _5059;
    wire _5057;
    wire _955;
    wire _954;
    wire _956;
    wire _960;
    wire _961;
    wire [3:0] _952;
    reg _1090;
    wire _1091;
    wire _5056;
    wire _5058;
    wire _5060;
    wire _5062;
    wire [5:0] _5077;
    wire _5078;
    wire _5079;
    wire _5055;
    wire _5080;
    wire _5050;
    wire _5051;
    wire _5052;
    wire _5045;
    wire _5046;
    wire _5047;
    wire _5040;
    wire _5041;
    wire _5042;
    wire [5:0] _5049;
    wire [5:0] _5044;
    wire [5:0] _5039;
    wire [7:0] _1510;
    wire _1512;
    wire _1503;
    wire _1499;
    wire _1500;
    wire _1497;
    wire _1501;
    wire _1504;
    wire [3:0] _1494;
    wire _1496;
    wire _1505;
    wire _1492;
    wire _1488;
    wire _1489;
    wire _1486;
    wire _1490;
    wire _1493;
    wire _1484;
    wire [15:0] _1479;
    wire _1480;
    wire _1474;
    wire _1481;
    wire _1472;
    wire _1482;
    wire _1485;
    wire [1:0] _1471;
    reg _1506;
    wire _1470;
    wire _1507;
    wire _1463;
    wire _1462;
    wire _1464;
    wire _1465;
    wire _1466;
    wire [3:0] _1460;
    reg _1467;
    wire _1468;
    wire [15:0] _1455;
    wire _1457;
    wire [15:0] _1445;
    wire [15:0] _1443;
    wire [15:0] _1442;
    wire _1440;
    wire _1441;
    wire [15:0] _1444;
    wire [15:0] _1446;
    wire [16:0] _1447;
    wire [16:0] _1448;
    reg [16:0] _1451;
    wire _1452;
    wire _1453;
    wire [15:0] _1435;
    wire _1437;
    wire [16:0] _1428;
    wire [15:0] _1378;
    wire [15:0] _1373;
    wire [15:0] _1372;
    wire _1370;
    wire _1371;
    wire [15:0] _1374;
    wire [15:0] _1379;
    wire [16:0] _1380;
    wire [16:0] _1429;
    reg [16:0] _1432;
    wire [16:0] _1368;
    wire _1433;
    wire _1434;
    wire _1438;
    wire _1454;
    wire [1:0] _1364;
    reg [15:0] _1365;
    wire _1367;
    wire _1458;
    wire [7:0] _1358;
    wire _1360;
    wire _1361;
    wire _1357;
    wire _1362;
    wire [7:0] _1351;
    wire [7:0] _1349;
    wire [7:0] _1350;
    wire [7:0] _1352;
    wire _1354;
    wire _1355;
    wire _1363;
    wire _1459;
    wire _1469;
    wire _1508;
    wire _1509;
    wire _1513;
    wire f_fire2;
    wire [1:0] _1517;
    wire _1180;
    wire f_valid3;
    wire [7:0] _1170;
    wire f_valid2;
    wire [7:0] _1164;
    wire [7:0] _1158;
    wire [7:0] _1152;
    wire [7:0] _1153;
    wire [7:0] _1159;
    wire [7:0] _1165;
    wire [7:0] f_relevant;
    wire [7:0] _1172;
    wire _1174;
    wire _1175;
    wire f_amb_now;
    wire _1177;
    wire _1181;
    wire [7:0] _1144;
    wire [7:0] _5087;
    wire [7:0] _5088;
    wire _5084;
    wire [7:0] _5086;
    wire _5083;
    wire [7:0] _5089;
    wire [7:0] _5091;
    wire [7:0] _148;
    reg [7:0] _1143;
    wire [7:0] f_multi_eff;
    wire [7:0] _1344;
    wire _1346;
    wire _1337;
    wire _1333;
    wire _1334;
    wire _1331;
    wire _1335;
    wire _1338;
    wire [15:0] _1122;
    wire _5096;
    wire _5095;
    wire _5097;
    wire _5094;
    wire _5098;
    wire _5093;
    wire _5099;
    wire [14:0] _5092;
    wire [15:0] _5100;
    wire [15:0] _149;
    reg [15:0] _1124;
    wire [3:0] _1328;
    wire _1330;
    wire _1339;
    wire _1326;
    wire _1322;
    wire _1323;
    wire _1320;
    wire _1324;
    wire _1327;
    wire _1318;
    wire [15:0] _1313;
    wire _1314;
    wire _1308;
    wire _1315;
    wire _1306;
    wire _1316;
    wire _1319;
    wire [1:0] _1305;
    reg _1340;
    wire [1:0] _5101;
    wire [1:0] _5102;
    wire [1:0] _150;
    reg [1:0] _1095;
    wire _1097;
    wire _1304;
    wire _1341;
    wire [5:0] _5107;
    wire [5:0] _5106;
    wire _5108;
    wire _5104;
    wire _5105;
    wire _5109;
    wire [7:0] _5110;
    wire [7:0] _151;
    reg [7:0] _1084;
    wire [7:0] _1085;
    wire [7:0] _1086;
    wire _1088;
    wire _5114;
    wire _5112;
    wire _5115;
    wire _5117;
    wire _5119;
    wire _152;
    reg _1081;
    wire f_flag15;
    wire [7:0] _5623;
    wire _5624;
    wire [7:0] _5589;
    wire [7:0] _5590;
    wire [15:0] _5591;
    wire [15:0] _5585;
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
    wire [14:0] _5553;
    wire [15:0] _5554;
    wire [15:0] _5556;
    wire [14:0] _5550;
    wire [15:0] _5551;
    wire [14:0] _5543;
    wire [15:0] _5544;
    wire [15:0] _5546;
    wire [14:0] _5540;
    wire [15:0] _5541;
    wire [14:0] _5533;
    wire [15:0] _5534;
    wire [15:0] _5536;
    wire [14:0] _5530;
    wire [15:0] _5531;
    wire [14:0] _5523;
    wire [15:0] _5524;
    wire [15:0] _5526;
    wire [14:0] _5520;
    wire [15:0] _5521;
    wire [14:0] _5513;
    wire [15:0] _5514;
    wire [15:0] _5516;
    wire [14:0] _5510;
    wire [15:0] _5511;
    wire [15:0] _5506;
    wire [15:0] _5507;
    wire _5508;
    wire [15:0] _5517;
    wire _5518;
    wire [15:0] _5527;
    wire _5528;
    wire [15:0] _5537;
    wire _5538;
    wire [15:0] _5547;
    wire _5548;
    wire [15:0] _5557;
    wire _5558;
    wire [15:0] _5567;
    wire _5568;
    wire [15:0] _5577;
    wire _5578;
    wire [15:0] _5587;
    wire [7:0] _5501;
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
    wire [6:0] _5468;
    wire [7:0] _5470;
    wire [7:0] _5472;
    wire [6:0] _5465;
    wire [7:0] _5467;
    wire [6:0] _5458;
    wire [7:0] _5460;
    wire [7:0] _5462;
    wire [6:0] _5455;
    wire [7:0] _5457;
    wire [6:0] _5448;
    wire [7:0] _5450;
    wire [7:0] _5452;
    wire [6:0] _5445;
    wire [7:0] _5447;
    wire [6:0] _5438;
    wire [7:0] _5440;
    wire [7:0] _5442;
    wire [6:0] _5435;
    wire [7:0] _5437;
    wire [6:0] _5428;
    wire [7:0] _5430;
    wire [7:0] _5432;
    wire [6:0] _5425;
    wire [7:0] _5427;
    reg [7:0] _5421;
    wire _5141;
    wire [7:0] _5422;
    wire [7:0] _5140;
    wire [7:0] _5423;
    wire _5424;
    wire [7:0] _5433;
    wire _5434;
    wire [7:0] _5443;
    wire _5444;
    wire [7:0] _5453;
    wire _5454;
    wire [7:0] _5463;
    wire _5464;
    wire [7:0] _5473;
    wire _5474;
    wire [7:0] _5483;
    wire _5484;
    wire [7:0] _5493;
    wire _5494;
    wire [7:0] _5503;
    wire [15:0] _5504;
    wire _5134;
    wire [15:0] _5137;
    wire _5595;
    wire [15:0] _5597;
    wire [15:0] _5593;
    wire [15:0] _5598;
    wire [15:0] _153;
    reg [15:0] _4406;
    wire _5614;
    wire _5610;
    wire _5608;
    wire _5609;
    wire _5611;
    wire _5606;
    wire _5612;
    wire _5616;
    wire _5618;
    wire _154;
    reg _5132;
    wire [15:0] _5138;
    reg [15:0] _5592;
    wire _5622;
    wire _5620;
    wire _5625;
    wire _5125;
    reg _5128;
    wire _5124;
    wire _5129;
    wire _5626;
    wire [1:0] _5120;
    wire _5122;
    wire _5123;
    wire _5628;
    wire _155;
    reg _1077;
    wire [15:0] _5643;
    wire [15:0] _5651;
    wire _5653;
    wire _5630;
    wire _5654;
    wire _5656;
    wire _5657;
    wire _5658;
    wire _5659;
    wire _5661;
    wire _5663;
    wire _156;
    reg _1074;
    wire [2:0] _5667;
    wire [3:0] _5664;
    wire _5666;
    wire [2:0] _5668;
    wire [2:0] _5669;
    wire [2:0] _157;
    reg [2:0] _1067;
    wire [1:0] _1068;
    wire _1070;
    wire _1071;
    wire _1078;
    wire [7:0] _5670;
    wire [7:0] _5672;
    wire [7:0] _158;
    reg [7:0] f_prev_rx;
    wire [7:0] _1059;
    wire [7:0] _1060;
    wire [7:0] _1061;
    wire _1063;
    wire _5680;
    wire _5681;
    wire [4:0] _5676;
    wire _5678;
    wire _5673;
    wire _5675;
    wire _5679;
    wire _5682;
    wire [7:0] _5683;
    wire [7:0] _5684;
    wire [7:0] _159;
    reg [7:0] _5649;
    wire _5692;
    wire _5693;
    wire [4:0] _5688;
    wire _5690;
    wire _5685;
    wire _5687;
    wire _5691;
    wire _5694;
    wire [7:0] _5695;
    wire [7:0] _5696;
    wire [7:0] _160;
    reg [7:0] _5646;
    wire [15:0] _5650;
    wire _5704;
    wire _5705;
    wire [4:0] _5700;
    wire _5702;
    wire _5697;
    wire _5699;
    wire _5703;
    wire _5706;
    wire [7:0] _5707;
    wire [7:0] _5708;
    wire [7:0] _161;
    reg [7:0] _5641;
    wire _5716;
    wire _5717;
    wire [4:0] _5712;
    wire _5714;
    wire _5709;
    wire _5711;
    wire _5715;
    wire _5718;
    wire [7:0] _5719;
    wire [7:0] _5720;
    wire [7:0] _162;
    reg [7:0] _5638;
    wire [15:0] _5642;
    wire [15:0] _5759;
    wire [15:0] _5760;
    wire [15:0] _5761;
    wire _5763;
    wire _5734;
    wire _5735;
    wire _5737;
    wire _5738;
    wire _5739;
    wire _5740;
    wire _5742;
    wire _163;
    reg g_crc_bad;
    wire _5736;
    wire _5753;
    wire [5:0] _5751;
    wire _5752;
    wire _5754;
    wire _5755;
    wire _5756;
    wire _5757;
    wire _5758;
    wire _5746;
    wire _5744;
    wire _5743;
    wire _5745;
    wire _5747;
    wire _164;
    reg g_resid_chk;
    wire _5764;
    wire _5766;
    wire _5768;
    wire _165;
    reg _1055;
    wire f_flag13;
    wire _5772;
    wire _5770;
    wire _5773;
    wire _5775;
    wire _5777;
    wire _166;
    reg _1047;
    wire [15:0] _5792;
    wire [15:0] _5800;
    wire _5802;
    wire _5779;
    wire _5803;
    wire _5805;
    wire _5806;
    wire _5807;
    wire _5808;
    wire _5810;
    wire _5812;
    wire _167;
    reg _1044;
    wire _5820;
    wire _5821;
    wire [4:0] _5816;
    wire _5818;
    wire _5813;
    wire _5815;
    wire _5819;
    wire _5822;
    wire [7:0] _5823;
    wire [7:0] _5824;
    wire [7:0] _168;
    reg [7:0] _5798;
    wire _5832;
    wire _5833;
    wire [4:0] _5828;
    wire _5830;
    wire _5825;
    wire _5827;
    wire _5831;
    wire _5834;
    wire [7:0] _5835;
    wire [7:0] _5836;
    wire [7:0] _169;
    reg [7:0] _5795;
    wire [15:0] _5799;
    wire _5844;
    wire _5845;
    wire [4:0] _5840;
    wire _5842;
    wire _5837;
    wire _5839;
    wire _5843;
    wire _5846;
    wire [7:0] _5847;
    wire [7:0] _5848;
    wire [7:0] _170;
    reg [7:0] _5790;
    wire _5856;
    wire _5857;
    wire [4:0] _5852;
    wire _5854;
    wire _5849;
    wire _5851;
    wire _5855;
    wire _5858;
    wire [7:0] _5859;
    wire [7:0] _5860;
    wire [7:0] _171;
    reg [7:0] _5787;
    wire [15:0] _5791;
    wire [15:0] _5899;
    wire [15:0] _5900;
    wire [15:0] _5901;
    wire _5903;
    wire _5874;
    wire _5875;
    wire _5877;
    wire _5878;
    wire _5879;
    wire _5880;
    wire _5882;
    wire _172;
    reg g_crc_bad_0;
    wire _5876;
    wire _5893;
    wire _5892;
    wire _5894;
    wire _5895;
    wire _5896;
    wire _5897;
    wire _5898;
    wire _5886;
    wire _5884;
    wire _5883;
    wire _5885;
    wire _5887;
    wire _173;
    reg g_resid_chk_0;
    wire _5904;
    wire _5906;
    wire _5908;
    wire _174;
    reg _1041;
    wire [5:0] _5913;
    wire [5:0] _5912;
    wire _5914;
    wire _5910;
    wire _5911;
    wire _5915;
    wire [7:0] _5916;
    wire [7:0] _175;
    reg [7:0] _1029;
    wire [7:0] _1026;
    wire [7:0] _1030;
    wire _5918;
    wire [7:0] _5919;
    wire [7:0] _5920;
    wire [7:0] _176;
    reg [7:0] _1021;
    wire [6:0] _1022;
    wire [7:0] _1023;
    wire _1018;
    wire [7:0] _1024;
    wire [7:0] _1025;
    wire [7:0] _1031;
    wire f_match_a;
    wire _1014;
    wire _1012;
    wire _1010;
    wire _1008;
    wire _1006;
    wire _1004;
    wire _1002;
    wire _5935;
    wire _5933;
    wire _5936;
    wire _5937;
    wire [7:0] _6013;
    wire [7:0] _6015;
    wire [7:0] _177;
    reg [7:0] _1000;
    wire _1001;
    wire _1003;
    wire _1005;
    wire _1007;
    wire _1009;
    wire _1011;
    wire _1013;
    wire _1015;
    wire _5927;
    wire _5926;
    wire _5928;
    wire _5923;
    wire _5922;
    wire _5924;
    wire _5929;
    wire _5930;
    wire _5931;
    wire _6017;
    wire _178;
    reg _997;
    wire _1016;
    wire _993;
    wire _991;
    wire _989;
    wire _987;
    wire _985;
    wire _983;
    wire _981;
    wire _980;
    wire _982;
    wire _984;
    wire _986;
    wire _988;
    wire _990;
    wire _992;
    wire _994;
    wire _979;
    wire f_flag6;
    wire [5:0] _6056;
    wire [5:0] _6054;
    wire [5:0] _6057;
    wire [5:0] _6050;
    wire [5:0] _6051;
    wire _6046;
    wire _6039;
    wire _6040;
    wire _6028;
    wire _6027;
    wire _6029;
    wire _6022;
    wire _6023;
    wire _6030;
    wire _6019;
    wire _6018;
    wire _6020;
    wire _6021;
    wire _6032;
    wire _179;
    reg _6026;
    wire _6041;
    wire _6038;
    wire _6042;
    wire _6035;
    wire _6036;
    wire _5601;
    wire _5599;
    wire _5600;
    wire _5602;
    reg _5605;
    wire _6033;
    wire _6034;
    wire _6037;
    wire _6043;
    wire _180;
    wire _6047;
    wire _6045;
    wire _6048;
    wire [5:0] _6059;
    reg [5:0] _6062;
    wire [5:0] f_rx_rc;
    wire _3181;
    wire _3182;
    wire _6064;
    wire _4975;
    wire _4976;
    wire _6065;
    wire _6068;
    wire _182;
    reg _3179;
    wire _3183;
    wire _3163;
    wire _3161;
    wire _6075;
    wire _6071;
    wire _6069;
    wire _6070;
    wire _6072;
    wire _6076;
    wire f_rx_push;
    wire _3162;
    wire _3164;
    wire _6052;
    wire [5:0] _6058;
    wire [5:0] _6077;
    reg [5:0] _6080;
    wire [5:0] f_rx_used;
    wire _978;
    wire _974;
    wire [6:0] _6100;
    wire [7:0] _6101;
    wire [3:0] _6096;
    wire [7:0] _6097;
    wire [5:0] _6093;
    wire [7:0] _6094;
    wire [6:0] _6090;
    wire [7:0] _6091;
    wire [1:0] _3540;
    wire _3533;
    wire [1:0] _3541;
    reg [7:0] _6099;
    wire [7:0] _6102;
    wire _6088;
    wire _6087;
    wire _6086;
    wire _6085;
    wire _6084;
    wire _6083;
    wire _6082;
    wire _6081;
    wire [7:0] _6089;
    wire [7:0] _5418;
    reg [7:0] _6103;
    wire [7:0] _6104;
    wire [7:0] _185;
    reg [7:0] f_tx_sr;
    wire _970;
    wire [7:0] _6105;
    wire _6109;
    wire [7:0] _6110;
    wire [7:0] _6111;
    wire [7:0] _186;
    reg [7:0] _6107;
    wire [7:0] _6132;
    wire _6116;
    wire [7:0] _6117;
    wire [7:0] _6118;
    wire [7:0] _187;
    reg [7:0] _6114;
    wire _6130;
    wire [7:0] _6133;
    wire [7:0] _6129;
    wire [1:0] _6125;
    wire [1:0] _6124;
    wire [1:0] _6126;
    wire [1:0] _6122;
    wire [1:0] _6121;
    wire [1:0] _6120;
    wire [1:0] _6119;
    reg [1:0] _6123;
    wire [1:0] _6127;
    reg [7:0] _6134;
    wire [7:0] _6135;
    wire [7:0] _188;
    reg [7:0] _964;
    wire _966;
    wire f_tx_head_mark;
    wire _6142;
    wire _6144;
    wire _6139;
    wire _6137;
    wire _6140;
    wire _6141;
    wire _6145;
    wire _189;
    reg f_tx_last;
    wire _1297;
    wire _1296;
    wire _1298;
    wire _1299;
    wire _1300;
    wire [3:0] _1294;
    reg _1301;
    wire _1302;
    wire [15:0] _1289;
    wire _1291;
    wire [15:0] _1279;
    wire [15:0] _1277;
    wire [15:0] _1276;
    wire _1274;
    wire _1275;
    wire [15:0] _1278;
    wire [15:0] _1280;
    wire [16:0] _1281;
    wire [16:0] _1282;
    reg [16:0] _1285;
    wire _1286;
    wire _1287;
    wire [15:0] _1269;
    wire _1271;
    wire [16:0] _1262;
    wire [15:0] _1212;
    wire [15:0] _1207;
    wire [15:0] _1206;
    wire _1204;
    wire _1205;
    wire [15:0] _1208;
    wire [15:0] _1213;
    wire [16:0] _1214;
    wire [16:0] _1263;
    reg [16:0] _1266;
    wire [16:0] _1202;
    wire _1267;
    wire _1268;
    wire _1272;
    wire _1288;
    wire [15:0] _6177;
    wire _6170;
    wire [15:0] _6171;
    wire [15:0] _6167;
    wire _6163;
    wire _6164;
    wire _6165;
    wire [15:0] _6168;
    wire _6160;
    wire _6161;
    wire [15:0] _6172;
    wire _6155;
    wire _6156;
    wire [15:0] _6178;
    wire [15:0] _6180;
    wire [15:0] _190;
    reg [15:0] _535;
    wire _1563;
    wire [2:0] _1565;
    wire _1560;
    wire [2:0] _1562;
    wire _1566;
    wire [2:0] _1567;
    wire _1555;
    wire [2:0] _1557;
    wire _1552;
    wire [2:0] _1554;
    wire _1558;
    wire [2:0] _1559;
    wire _1568;
    wire [2:0] _1569;
    wire _1545;
    wire [2:0] _1547;
    wire _1542;
    wire [2:0] _1544;
    wire _1548;
    wire [2:0] _1549;
    wire _1537;
    wire [2:0] _1539;
    wire [1:0] _6181;
    wire _6183;
    wire _6184;
    wire [127:0] _6185;
    wire [127:0] _191;
    reg [127:0] f_shadow3;
    wire [127:0] _1531;
    wire [7:0] _1532;
    wire [7:0] _1526;
    wire [7:0] _1525;
    wire _1523;
    wire _1524;
    wire [7:0] _1527;
    wire [7:0] _1533;
    wire _1534;
    wire [2:0] _1536;
    wire _1540;
    wire [2:0] _1541;
    wire _1550;
    wire [2:0] _1551;
    wire _1570;
    wire [2:0] _1571;
    reg [2:0] f_adjage3;
    wire _1419;
    wire [2:0] _1421;
    wire _1416;
    wire [2:0] _1418;
    wire _1422;
    wire [2:0] _1423;
    wire _1411;
    wire [2:0] _1413;
    wire _1408;
    wire [2:0] _1410;
    wire _1414;
    wire [2:0] _1415;
    wire _1424;
    wire [2:0] _1425;
    wire _1401;
    wire [2:0] _1403;
    wire _1398;
    wire [2:0] _1400;
    wire _1404;
    wire [2:0] _1405;
    wire _1393;
    wire [2:0] _1395;
    wire [7:0] _1388;
    wire [7:0] _1386;
    wire [1:0] _6186;
    wire _6188;
    wire _6189;
    wire [127:0] _6190;
    wire [127:0] _192;
    reg [127:0] f_shadow2;
    wire _6193;
    wire [127:0] _6194;
    wire [127:0] _6195;
    wire _6191;
    wire [127:0] _6196;
    wire [127:0] _193;
    reg [127:0] _491;
    wire [7:0] _1385;
    wire _1383;
    wire _1384;
    wire [7:0] _1387;
    wire [7:0] _1389;
    wire _1390;
    wire [2:0] _1392;
    wire _1396;
    wire [2:0] _1397;
    wire _1406;
    wire [2:0] _1407;
    wire _1426;
    wire [2:0] _1427;
    reg [2:0] f_adjage2;
    wire _1253;
    wire [2:0] _1255;
    wire _1250;
    wire [2:0] _1252;
    wire _1256;
    wire [2:0] _1257;
    wire _1245;
    wire [2:0] _1247;
    wire _1242;
    wire [2:0] _1244;
    wire _1248;
    wire [2:0] _1249;
    wire _1258;
    wire [2:0] _1259;
    wire _1235;
    wire [2:0] _1237;
    wire _1232;
    wire [2:0] _1234;
    wire _1238;
    wire [2:0] _1239;
    wire _1227;
    wire [2:0] _1229;
    wire [7:0] _1222;
    wire [7:0] _1220;
    wire [1:0] _6197;
    wire _6199;
    wire _6200;
    wire [127:0] _6201;
    wire [127:0] _194;
    reg [127:0] f_shadow1;
    wire _6204;
    wire [127:0] _6205;
    wire [127:0] _6206;
    wire _6202;
    wire [127:0] _6207;
    wire [127:0] _195;
    reg [127:0] _494;
    wire [7:0] _1219;
    wire _1217;
    wire _1218;
    wire [7:0] _1221;
    wire [7:0] _1223;
    wire _1224;
    wire [2:0] _1226;
    wire _1230;
    wire [2:0] _1231;
    wire _1240;
    wire [2:0] _1241;
    wire _1260;
    wire [2:0] _1261;
    reg [2:0] f_adjage1;
    wire _909;
    wire [2:0] _910;
    wire [2:0] _906;
    wire [2:0] _903;
    wire _6209;
    wire [2:0] _6211;
    wire _6208;
    wire [2:0] _6212;
    wire [2:0] _196;
    reg [2:0] f_tage0;
    wire _898;
    wire _899;
    wire _893;
    wire _900;
    wire _901;
    wire [2:0] _904;
    wire _890;
    wire _891;
    wire _889;
    wire _892;
    wire [2:0] _907;
    wire _886;
    wire _885;
    wire _887;
    wire _888;
    wire [2:0] _911;
    wire _882;
    wire _883;
    wire [2:0] _912;
    wire _880;
    wire [2:0] _913;
    wire _875;
    wire [2:0] _876;
    wire [2:0] _872;
    wire [2:0] _869;
    wire _6214;
    wire [2:0] _6216;
    wire _6213;
    wire [2:0] _6217;
    wire [2:0] _197;
    reg [2:0] f_tage1;
    wire _864;
    wire _865;
    wire _859;
    wire _866;
    wire _867;
    wire [2:0] _870;
    wire _856;
    wire _857;
    wire _855;
    wire _858;
    wire [2:0] _873;
    wire _852;
    wire _851;
    wire _853;
    wire _854;
    wire [2:0] _877;
    wire _848;
    wire _849;
    wire [2:0] _878;
    wire _846;
    wire [2:0] _879;
    wire _914;
    wire [2:0] _915;
    wire _839;
    wire [2:0] _840;
    wire [2:0] _836;
    wire [2:0] _833;
    wire _6219;
    wire [2:0] _6221;
    wire _6218;
    wire [2:0] _6222;
    wire [2:0] _198;
    reg [2:0] f_tage2;
    wire _828;
    wire _829;
    wire _823;
    wire _830;
    wire _831;
    wire [2:0] _834;
    wire _820;
    wire _821;
    wire _819;
    wire _822;
    wire [2:0] _837;
    wire _816;
    wire _815;
    wire _817;
    wire _818;
    wire [2:0] _841;
    wire _812;
    wire _813;
    wire [2:0] _842;
    wire _810;
    wire [2:0] _843;
    wire _805;
    wire [2:0] _806;
    wire [2:0] _802;
    wire [2:0] _799;
    wire _6224;
    wire [2:0] _6226;
    wire _6223;
    wire [2:0] _6227;
    wire [2:0] _199;
    reg [2:0] f_tage3;
    wire _794;
    wire _795;
    wire _789;
    wire _796;
    wire _797;
    wire [2:0] _800;
    wire _786;
    wire _787;
    wire _785;
    wire _788;
    wire [2:0] _803;
    wire _782;
    wire _781;
    wire _783;
    wire _784;
    wire [2:0] _807;
    wire _778;
    wire _779;
    wire [2:0] _808;
    wire _776;
    wire [2:0] _809;
    wire _844;
    wire [2:0] _845;
    wire _916;
    wire [2:0] _917;
    wire _767;
    wire [2:0] _768;
    wire [2:0] _764;
    wire [2:0] _761;
    wire _6229;
    wire [2:0] _6231;
    wire _6228;
    wire [2:0] _6232;
    wire [2:0] _200;
    reg [2:0] f_tage4;
    wire _756;
    wire _757;
    wire _751;
    wire _758;
    wire _759;
    wire [2:0] _762;
    wire _748;
    wire _749;
    wire _747;
    wire _750;
    wire [2:0] _765;
    wire _744;
    wire _743;
    wire _745;
    wire _746;
    wire [2:0] _769;
    wire _740;
    wire _741;
    wire [2:0] _770;
    wire _738;
    wire [2:0] _771;
    wire _733;
    wire [2:0] _734;
    wire [2:0] _730;
    wire [2:0] _727;
    wire _6234;
    wire [2:0] _6236;
    wire _6233;
    wire [2:0] _6237;
    wire [2:0] _201;
    reg [2:0] f_tage5;
    wire _722;
    wire _723;
    wire _717;
    wire _724;
    wire _725;
    wire [2:0] _728;
    wire _714;
    wire _715;
    wire _713;
    wire _716;
    wire [2:0] _731;
    wire _710;
    wire _709;
    wire _711;
    wire _712;
    wire [2:0] _735;
    wire _706;
    wire _707;
    wire [2:0] _736;
    wire _704;
    wire [2:0] _737;
    wire _772;
    wire [2:0] _773;
    wire _697;
    wire [2:0] _698;
    wire [2:0] _694;
    wire [2:0] _691;
    wire _6239;
    wire [2:0] _6241;
    wire _6238;
    wire [2:0] _6242;
    wire [2:0] _202;
    reg [2:0] f_tage6;
    wire _686;
    wire _687;
    wire _681;
    wire _688;
    wire _689;
    wire [2:0] _692;
    wire _678;
    wire _679;
    wire _677;
    wire _680;
    wire [2:0] _695;
    wire _674;
    wire _673;
    wire _675;
    wire _676;
    wire [2:0] _699;
    wire _670;
    wire _671;
    wire [2:0] _700;
    wire _668;
    wire [2:0] _701;
    wire _663;
    wire [2:0] _664;
    wire [2:0] _660;
    wire [2:0] _657;
    wire _6244;
    wire [2:0] _6246;
    wire _6243;
    wire [2:0] _6247;
    wire [2:0] _203;
    reg [2:0] f_tage7;
    wire _640;
    wire _641;
    wire _635;
    wire _642;
    wire _655;
    wire [2:0] _658;
    wire _632;
    wire _633;
    wire _631;
    wire _634;
    wire [2:0] _661;
    wire _628;
    wire _627;
    wire _629;
    wire _630;
    wire [2:0] _665;
    wire _572;
    wire _573;
    wire [2:0] _666;
    wire [7:0] _568;
    wire [7:0] _566;
    wire [63:0] _6254;
    wire [63:0] _6253;
    wire [63:0] _6255;
    wire [63:0] _6252;
    wire [127:0] _6256;
    wire _6250;
    wire [127:0] _6251;
    wire [127:0] _6257;
    wire _6248;
    wire [127:0] _6258;
    wire [127:0] _204;
    reg [127:0] _497;
    wire [7:0] _565;
    wire _563;
    wire _564;
    wire [7:0] _567;
    wire [7:0] _569;
    wire _570;
    wire [2:0] _667;
    wire _702;
    wire [2:0] _703;
    wire _774;
    wire [2:0] _775;
    wire _918;
    wire [2:0] _919;
    reg [2:0] f_adjage0;
    reg [2:0] _6174;
    wire [2:0] _6176;
    wire [15:0] _8239;
    wire _8235;
    wire [15:0] _8236;
    wire [15:0] _8232;
    wire _8228;
    wire _8229;
    wire [8:0] _652;
    wire _653;
    wire [5:0] _649;
    wire _651;
    wire [8:0] _644;
    wire [8:0] _6259;
    wire [8:0] _6260;
    wire [8:0] _6262;
    wire [8:0] _205;
    reg [8:0] _645;
    wire [2:0] _646;
    wire _648;
    reg f_tick;
    wire _8230;
    wire [15:0] _8233;
    wire [2:0] _6264;
    wire [2:0] _6265;
    wire [2:0] _6267;
    wire [2:0] _206;
    reg [2:0] f_ent_rst;
    wire _8225;
    wire [1:0] _621;
    wire _623;
    wire _624;
    wire _619;
    wire _625;
    wire [1:0] _581;
    wire _583;
    wire _584;
    wire _578;
    wire _575;
    wire _576;
    wire _579;
    wire _585;
    wire f_pre_fix;
    wire _8226;
    wire [15:0] _8237;
    wire [2:0] _6273;
    wire [2:0] _6274;
    wire [2:0] _6276;
    wire [2:0] _6277;
    wire [2:0] _207;
    reg [2:0] f_pf_got;
    wire [1:0] _8218;
    wire _8220;
    wire _8207;
    wire _2873;
    wire _2874;
    wire _2868;
    wire _2865;
    wire _2866;
    wire _2862;
    wire _2863;
    wire _8203;
    wire _8201;
    wire _2816;
    wire _2811;
    wire _6287;
    wire _6289;
    wire _208;
    reg _2804;
    wire _2800;
    wire _2806;
    wire _8178;
    wire _8179;
    wire _8180;
    wire [1:0] _8183;
    wire _8171;
    wire _8172;
    wire _8173;
    wire _8174;
    wire [1:0] _8176;
    wire [2:0] _8157;
    wire [2:0] _8154;
    wire _8150;
    wire _8148;
    wire _8149;
    wire _8151;
    wire [2:0] _8155;
    wire _8146;
    wire [2:0] _8158;
    wire _8159;
    wire [2:0] _8140;
    wire _8136;
    wire _8134;
    wire _8135;
    wire _8137;
    wire [2:0] _8141;
    wire _8132;
    wire [2:0] _8143;
    wire _8144;
    wire _8160;
    wire _8161;
    wire _8162;
    wire _8128;
    wire _8126;
    wire _8129;
    wire [15:0] _8121;
    wire _8122;
    wire _8119;
    wire _8123;
    wire _8117;
    wire _8118;
    wire _8124;
    wire _8130;
    wire _8163;
    wire [1:0] _8165;
    wire [1:0] _8167;
    wire [1:0] _8113;
    wire _8107;
    wire [1:0] _8109;
    wire [1:0] _8111;
    wire [1:0] _8114;
    wire [1:0] _8116;
    wire _2123;
    wire _2120;
    wire [13:0] _2111;
    wire [15:0] _2112;
    wire [14:0] _2108;
    wire [15:0] _2109;
    wire [15:0] _2113;
    wire [14:0] _2105;
    wire [15:0] _2106;
    wire _2103;
    wire [15:0] _2114;
    reg [15:0] _2117;
    wire _2118;
    wire _2102;
    wire _2119;
    wire _2094;
    wire [17:0] _2071;
    wire [18:0] _2067;
    wire [18:0] _2065;
    reg [18:0] _2068;
    wire _2069;
    wire _2070;
    wire [18:0] _2072;
    wire [17:0] _2063;
    wire _2061;
    wire _2062;
    wire [18:0] _2064;
    wire _2073;
    wire [17:0] _2058;
    wire _2053;
    wire _2052;
    wire _2054;
    wire [16:0] _2048;
    wire _2041;
    wire [1:0] _2042;
    wire [3:0] _2043;
    wire [7:0] _2044;
    wire [15:0] _2045;
    wire [16:0] _2046;
    wire [16:0] _2039;
    wire [16:0] _2047;
    wire _2032;
    wire _8039;
    wire _8036;
    wire _8037;
    wire _8038;
    wire _2097;
    wire _2098;
    wire [15:0] _2038;
    wire [15:0] _8022;
    wire [15:0] _8023;
    wire [15:0] _8024;
    wire [15:0] _8026;
    wire [15:0] _8028;
    wire _6336;
    wire [16:0] _6328;
    reg [16:0] _6331;
    wire [16:0] _6323;
    wire [16:0] _6322;
    wire [16:0] _6324;
    reg [16:0] _6327;
    wire _6300;
    wire _6301;
    wire [4:0] _6296;
    wire _6298;
    wire _6293;
    wire _6295;
    wire _6299;
    wire _6302;
    wire [7:0] _6303;
    wire [7:0] _6304;
    wire [7:0] _209;
    reg [7:0] _6292;
    wire [8:0] _6340;
    wire [7:0] _6342;
    wire [7:0] _6343;
    wire [7:0] _6344;
    wire [7:0] _6346;
    wire [7:0] _210;
    reg [7:0] _6313;
    wire [8:0] _6339;
    wire [8:0] _6341;
    wire _6347;
    wire _6348;
    wire _6349;
    wire _6351;
    wire _211;
    reg g_extra;
    wire [16:0] _6332;
    wire [16:0] _6318;
    wire _6333;
    wire _6316;
    wire _6315;
    wire _6317;
    wire _6334;
    wire _6337;
    wire _6314;
    wire _6338;
    wire [15:0] _8030;
    wire _6309;
    wire _8007;
    wire _8000;
    wire _4635;
    wire _2158;
    wire _2157;
    wire _2156;
    wire _2155;
    wire _2154;
    wire _2153;
    wire _2152;
    wire _3600;
    wire _3593;
    wire _6409;
    wire _6383;
    wire _6384;
    wire _212;
    reg _6354;
    wire _6396;
    wire _6394;
    wire _6395;
    reg _6397;
    wire _6398;
    wire _6399;
    wire _6391;
    wire _6388;
    wire _6385;
    wire _6386;
    wire _6389;
    wire _6390;
    wire _6392;
    wire _6400;
    wire _6402;
    wire _6404;
    wire _6406;
    wire _6408;
    wire _213;
    reg f_lane1_out;
    wire _3577;
    wire _3578;
    wire _3573;
    wire _3574;
    wire _3570;
    wire _3568;
    wire _3566;
    wire _3567;
    wire _3569;
    wire _3571;
    wire _3575;
    wire _3576;
    wire _3579;
    wire _3580;
    wire _3583;
    wire _3587;
    wire _6411;
    wire _214;
    reg g_ck_slot;
    wire _3591;
    wire _3589;
    wire _3588;
    wire _3590;
    wire _3592;
    wire _3594;
    wire _3598;
    wire _3599;
    wire f_strobe1;
    wire _3643;
    wire _3636;
    wire _6412;
    wire _3623;
    wire _3626;
    wire _3630;
    wire _6414;
    wire _215;
    reg g_ck_slot_0;
    wire _7945;
    wire _7946;
    wire _7947;
    wire [1:0] _7950;
    wire _7938;
    wire _7939;
    wire _7940;
    wire _7941;
    wire [1:0] _7943;
    wire [2:0] _7924;
    wire [2:0] _7921;
    wire _7917;
    wire _7915;
    wire _7916;
    wire _7918;
    wire [2:0] _7922;
    wire _7913;
    wire [2:0] _7925;
    wire _7926;
    wire [2:0] _7907;
    wire _7903;
    wire _7901;
    wire _7902;
    wire _7904;
    wire [2:0] _7908;
    wire _7899;
    wire [2:0] _7910;
    wire _7911;
    wire _7927;
    wire _7928;
    wire _7929;
    wire _7895;
    wire _7893;
    wire _7896;
    wire [15:0] _7888;
    wire _7889;
    wire _7886;
    wire _7890;
    wire _7884;
    wire _7885;
    wire _7891;
    wire _7897;
    wire _7930;
    wire [1:0] _7932;
    wire [1:0] _7934;
    wire [1:0] _7880;
    wire _7874;
    wire [1:0] _7876;
    wire [1:0] _7878;
    wire [1:0] _7881;
    wire _6446;
    wire _6447;
    wire _216;
    reg _6417;
    wire _6459;
    wire _6457;
    wire _6458;
    reg _6460;
    wire _6461;
    wire _6462;
    wire _6454;
    wire _6451;
    wire _6448;
    wire _6449;
    wire _6452;
    wire _6453;
    wire _6455;
    wire _6463;
    wire _6465;
    wire _6467;
    wire _6469;
    wire _6471;
    wire _217;
    reg f_lane0_out;
    wire _3620;
    wire _3621;
    wire _3616;
    wire _3617;
    wire _3613;
    wire _3611;
    wire _3609;
    wire _3610;
    wire _3612;
    wire _3614;
    wire _3618;
    wire _3619;
    wire _3622;
    wire [1:0] _7883;
    wire _2516;
    wire _2513;
    wire [13:0] _2504;
    wire [15:0] _2505;
    wire [14:0] _2501;
    wire [15:0] _2502;
    wire [15:0] _2506;
    wire [14:0] _2498;
    wire [15:0] _2499;
    wire _2496;
    wire [15:0] _2507;
    reg [15:0] _2510;
    wire _2511;
    wire _2495;
    wire _2512;
    wire _2487;
    wire [17:0] _2464;
    wire [18:0] _2458;
    reg [18:0] _2461;
    wire _2462;
    wire _2463;
    wire [18:0] _2465;
    wire [17:0] _2456;
    wire _2454;
    wire _2455;
    wire [18:0] _2457;
    wire _2466;
    wire [17:0] _2451;
    wire _2446;
    wire _2445;
    wire _2447;
    wire [16:0] _2441;
    wire _2434;
    wire [1:0] _2435;
    wire [3:0] _2436;
    wire [7:0] _2437;
    wire [15:0] _2438;
    wire [16:0] _2439;
    wire [16:0] _2432;
    wire [16:0] _2440;
    wire _2425;
    wire _7834;
    wire _7831;
    wire _7832;
    wire _7833;
    wire _2490;
    wire _2491;
    wire [15:0] _2431;
    wire [15:0] _7817;
    wire [15:0] _7818;
    wire [15:0] _7819;
    wire [15:0] _7821;
    wire [15:0] _7823;
    wire _6518;
    wire [16:0] _6510;
    reg [16:0] _6513;
    wire [16:0] _6504;
    wire [16:0] _6506;
    reg [16:0] _6509;
    wire _6482;
    wire _6483;
    wire [4:0] _6478;
    wire _6480;
    wire _6475;
    wire _6477;
    wire _6481;
    wire _6484;
    wire [7:0] _6485;
    wire [7:0] _6486;
    wire [7:0] _218;
    reg [7:0] _6474;
    wire [8:0] _6522;
    wire [7:0] _6524;
    wire [7:0] _6525;
    wire [7:0] _6526;
    wire [7:0] _6528;
    wire [7:0] _219;
    reg [7:0] _6495;
    wire [8:0] _6521;
    wire [8:0] _6523;
    wire _6529;
    wire _6530;
    wire _6531;
    wire _6533;
    wire _220;
    reg g_extra_0;
    wire [16:0] _6514;
    wire [16:0] _6500;
    wire _6515;
    wire _6498;
    wire _6497;
    wire _6499;
    wire _6516;
    wire _6519;
    wire _6496;
    wire _6520;
    wire [15:0] _7825;
    wire _6491;
    wire _7814;
    wire _7807;
    wire _4628;
    wire _4598;
    wire [2:0] _2563;
    wire [2:0] _7784;
    wire [2:0] _7785;
    wire [2:0] _7780;
    wire _7776;
    wire _7774;
    wire _7775;
    wire _7777;
    wire [2:0] _7781;
    wire _7772;
    wire [2:0] _7786;
    wire [2:0] _7787;
    wire [2:0] _7766;
    wire [2:0] _7767;
    wire [2:0] _7762;
    wire _7758;
    wire _7756;
    wire _7757;
    wire _7759;
    wire [2:0] _7763;
    wire _7754;
    wire [2:0] _7768;
    wire [7:0] _6553;
    wire [7:0] _6554;
    wire [7:0] _221;
    reg [7:0] g_lim;
    wire [15:0] _2585;
    wire _6562;
    wire _6563;
    wire [4:0] _6558;
    wire _6560;
    wire _6555;
    wire _6557;
    wire _6561;
    wire _6564;
    wire [7:0] _6565;
    wire [7:0] _6566;
    wire [7:0] _222;
    reg [7:0] _2579;
    wire _6574;
    wire _6575;
    wire [4:0] _6570;
    wire _6572;
    wire _6567;
    wire _6569;
    wire _6573;
    wire _6576;
    wire [7:0] _6577;
    wire [7:0] _6578;
    wire [7:0] _223;
    reg [7:0] _2576;
    wire [15:0] _2580;
    wire [14:0] _5783;
    wire [15:0] _5784;
    wire [15:0] _6579;
    wire [15:0] _6580;
    wire [15:0] _6581;
    wire [15:0] _6583;
    wire [15:0] _224;
    reg [15:0] g_sr;
    wire [3:0] _6545;
    wire _6591;
    wire _6592;
    wire [4:0] _6587;
    wire _6589;
    wire _6584;
    wire _6586;
    wire _6590;
    wire _6593;
    wire [7:0] _6594;
    wire [7:0] _6595;
    wire [7:0] _225;
    reg [7:0] _6543;
    wire [3:0] _6544;
    wire _6546;
    wire [3:0] _6547;
    wire [7:0] _6549;
    wire [7:0] _6539;
    wire [7:0] _6550;
    wire [15:0] _6551;
    wire _6552;
    wire _6621;
    wire [5:0] _6603;
    wire _6608;
    wire [9:0] _6599;
    wire _6601;
    wire _6597;
    wire _6596;
    wire _6598;
    wire _6602;
    wire _6609;
    wire _6611;
    wire _6612;
    wire _6613;
    wire _6614;
    wire _6615;
    wire _6617;
    wire _6619;
    wire _226;
    reg g_len_cap;
    wire _6622;
    wire _6624;
    wire _227;
    reg g_len_known;
    wire [15:0] _2586;
    wire [15:0] _7746;
    wire [15:0] _7747;
    wire [15:0] _7748;
    wire _7721;
    wire _6442;
    wire _6441;
    wire _6440;
    wire _6439;
    wire _6438;
    wire _6437;
    wire _6436;
    wire _6432;
    wire _6431;
    wire _6430;
    wire _6429;
    wire _6428;
    wire _6427;
    wire _6426;
    wire _6625;
    wire _6627;
    wire _6629;
    wire _228;
    reg _2815;
    wire [7:0] _6633;
    wire [7:0] _229;
    reg [7:0] _6632;
    wire [7:0] _230;
    wire _6419;
    wire _6420;
    wire [7:0] _6421;
    wire _231;
    wire _4603;
    wire [5:0] _7460;
    wire [5:0] _7458;
    wire [5:0] _7461;
    wire _4416;
    wire _5220;
    wire _5217;
    wire _6639;
    wire _232;
    reg _4827;
    wire _5218;
    wire _7454;
    wire _4447;
    wire _4448;
    wire _2264;
    wire [2:0] _2258;
    wire _2253;
    wire g_tx_bit;
    wire _2254;
    wire _2255;
    wire _2256;
    wire [2:0] _2259;
    wire _2261;
    wire _2262;
    wire _2223;
    wire _2263;
    wire _2265;
    reg _2268;
    wire _2216;
    wire [5:0] _2203;
    wire _2208;
    wire _2209;
    wire [9:0] _2199;
    wire _2201;
    wire _2202;
    wire _2210;
    wire [2:0] _2173;
    wire [2:0] _7432;
    wire [2:0] _7433;
    wire [2:0] _7428;
    wire _7424;
    wire _7422;
    wire _7423;
    wire _7425;
    wire [2:0] _7429;
    wire _7420;
    wire [2:0] _7434;
    wire [2:0] _7435;
    wire [2:0] _7414;
    wire [2:0] _7415;
    wire [2:0] _7410;
    wire _7406;
    wire _7404;
    wire _7405;
    wire _7407;
    wire [2:0] _7411;
    wire _7402;
    wire [2:0] _7416;
    wire [7:0] _6659;
    wire [7:0] _6660;
    wire [7:0] _233;
    reg [7:0] g_lim_0;
    wire [15:0] _2195;
    wire _6668;
    wire _6669;
    wire [4:0] _6664;
    wire _6666;
    wire _6661;
    wire _6663;
    wire _6667;
    wire _6670;
    wire [7:0] _6671;
    wire [7:0] _6672;
    wire [7:0] _234;
    reg [7:0] _2189;
    wire _6680;
    wire _6681;
    wire [4:0] _6676;
    wire _6678;
    wire _6673;
    wire _6675;
    wire _6679;
    wire _6682;
    wire [7:0] _6683;
    wire [7:0] _6684;
    wire [7:0] _235;
    reg [7:0] _2186;
    wire [15:0] _2190;
    wire [14:0] _5634;
    wire [15:0] _5635;
    wire [15:0] _6685;
    wire [15:0] _6686;
    wire [15:0] _6687;
    wire [15:0] _6689;
    wire [15:0] _236;
    reg [15:0] g_sr_0;
    wire [3:0] _6651;
    wire _6697;
    wire _6698;
    wire [4:0] _6693;
    wire _6695;
    wire _6690;
    wire _6692;
    wire _6696;
    wire _6699;
    wire [7:0] _6700;
    wire [7:0] _6701;
    wire [7:0] _237;
    reg [7:0] _6649;
    wire [3:0] _6650;
    wire _6652;
    wire [3:0] _6653;
    wire [7:0] _6655;
    wire [5:0] _2207;
    wire [7:0] _6645;
    wire [7:0] _6656;
    wire [15:0] _6657;
    wire _6658;
    wire _6727;
    wire [5:0] _6709;
    wire _6714;
    wire [9:0] _6705;
    wire _6707;
    wire _6703;
    wire _6702;
    wire _6704;
    wire _6708;
    wire _6715;
    wire _6717;
    wire _6718;
    wire _6719;
    wire _6720;
    wire _6721;
    wire _6723;
    wire _6725;
    wire _238;
    reg g_len_cap_0;
    wire _6728;
    wire _6730;
    wire _239;
    reg g_len_known_0;
    wire [15:0] _2196;
    wire [15:0] _7394;
    wire [15:0] _7395;
    wire [15:0] _7396;
    wire _7369;
    wire _6379;
    wire _6378;
    wire _6377;
    wire _6376;
    wire _6375;
    wire _6374;
    wire _6373;
    wire _6369;
    wire _6368;
    wire _6367;
    wire _6366;
    wire _6365;
    wire _6364;
    wire _6363;
    wire [7:0] _3158;
    wire [7:0] _3157;
    wire [7:0] _3156;
    wire [7:0] _3155;
    wire [7:0] _3154;
    wire [7:0] _3153;
    wire [7:0] _3152;
    wire [7:0] _3151;
    wire [7:0] _3150;
    wire [7:0] _3149;
    wire [7:0] _3148;
    wire [7:0] _3147;
    wire [7:0] _3146;
    wire [7:0] _3145;
    wire [7:0] _3144;
    wire [7:0] _3143;
    reg [11:0] _2711;
    wire [11:0] _2889;
    wire [11:0] _6731;
    wire [11:0] _6732;
    wire [11:0] _240;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2890;
    wire [11:0] _2886;
    wire [11:0] _6733;
    wire [11:0] _6734;
    wire [11:0] _241;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2887;
    wire _1935;
    wire [11:0] _6759;
    wire [11:0] _6760;
    wire [11:0] _6761;
    wire [11:0] _6762;
    wire [11:0] _6748;
    wire [11:0] _6749;
    wire [11:0] _6763;
    wire [11:0] _242;
    reg [11:0] _6744;
    wire [11:0] _6767;
    wire [11:0] _6768;
    wire [3:0] _6745;
    wire [11:0] _6746;
    wire [11:0] _6764;
    wire [11:0] _6765;
    wire [11:0] _6766;
    wire [11:0] _6769;
    wire [11:0] _243;
    reg [11:0] _1922;
    wire [12:0] _1923;
    wire _1929;
    wire _1930;
    wire _6773;
    wire _6774;
    wire _244;
    reg _3136;
    wire _6788;
    wire _6789;
    wire _6780;
    wire _6781;
    wire _6776;
    wire _6778;
    wire _6782;
    wire _245;
    reg _1919;
    wire _6783;
    wire _246;
    reg _6772;
    wire _6785;
    wire _2853;
    wire _2854;
    wire _2850;
    wire _2851;
    wire _2852;
    wire _2855;
    wire f_pkt_gh;
    wire _6786;
    wire _6790;
    wire _6792;
    wire _6794;
    wire _6796;
    wire _247;
    reg _2858;
    wire _6797;
    wire _248;
    wire _1931;
    wire _1932;
    wire _1933;
    wire _6801;
    wire _6802;
    wire _6799;
    wire _6803;
    wire _249;
    reg _6756;
    wire _6757;
    wire _6752;
    wire _6750;
    wire _6753;
    wire _6758;
    wire _6810;
    wire _6811;
    wire _1908;
    wire _1909;
    wire _6806;
    wire _6740;
    wire _6736;
    wire _6737;
    wire _6738;
    wire _6741;
    wire _6808;
    wire _6812;
    wire _250;
    reg _1916;
    wire _1934;
    wire _1936;
    wire [11:0] _6813;
    wire [11:0] _251;
    reg [11:0] _2710;
    wire [11:0] _2888;
    wire [11:0] _2891;
    wire [11:0] _2892;
    wire [3:0] _6814;
    wire [3:0] _252;
    reg [3:0] _3142;
    reg [7:0] _3159;
    wire _2845;
    wire _2846;
    wire _2329;
    wire _2330;
    wire [12:0] _2324;
    wire _6822;
    wire _6823;
    wire [4:0] _6818;
    wire _6820;
    wire _6815;
    wire _6817;
    wire _6821;
    wire _6824;
    wire [7:0] _6825;
    wire [7:0] _6826;
    wire [7:0] _253;
    reg [7:0] _2321;
    wire _6834;
    wire _6835;
    wire [4:0] _6830;
    wire _6832;
    wire _6827;
    wire _6829;
    wire _6833;
    wire _6836;
    wire [7:0] _6837;
    wire [7:0] _6838;
    wire [7:0] _254;
    reg [7:0] _2317;
    wire [3:0] _2318;
    wire [11:0] _2322;
    wire [12:0] _2323;
    wire [12:0] f_pkt_addr1;
    wire _2326;
    wire _2327;
    wire _6846;
    wire _6847;
    wire [4:0] _6842;
    wire _6844;
    wire _6839;
    wire _6841;
    wire _6845;
    wire _6848;
    wire [7:0] _6849;
    wire [7:0] _6850;
    wire [7:0] _255;
    reg [7:0] _2312;
    wire [3:0] _2309;
    wire [11:0] _2313;
    wire [11:0] _6864;
    wire [11:0] _6861;
    wire _6859;
    wire [11:0] _6862;
    wire _2302;
    wire f_pkt_wr1;
    wire _6852;
    wire _6854;
    wire _6856;
    wire _256;
    reg f_pkt_wv1;
    wire _2275;
    wire _2304;
    wire _2270;
    wire f_pkt_push1;
    wire _2305;
    wire f_pkt_acc1;
    wire [11:0] _6865;
    wire [11:0] _6867;
    wire [11:0] _257;
    reg [11:0] _2308;
    wire _2314;
    wire _2328;
    wire _2331;
    wire _2842;
    wire _2837;
    wire _6875;
    wire _6877;
    wire _258;
    reg _2830;
    wire _2826;
    wire _2827;
    wire _2831;
    wire _2833;
    wire _2838;
    wire _2843;
    wire f_pkt_tx_req1;
    wire _2847;
    wire _6929;
    wire _2694;
    wire _2695;
    wire [12:0] _2689;
    wire _6885;
    wire _6886;
    wire [4:0] _6881;
    wire _6883;
    wire _6878;
    wire _6880;
    wire _6884;
    wire _6887;
    wire [7:0] _6888;
    wire [7:0] _6889;
    wire [7:0] _259;
    reg [7:0] _2686;
    wire _6897;
    wire _6898;
    wire [4:0] _6893;
    wire _6895;
    wire _6890;
    wire _6892;
    wire _6896;
    wire _6899;
    wire [7:0] _6900;
    wire [7:0] _6901;
    wire [7:0] _260;
    reg [7:0] _2682;
    wire [3:0] _2683;
    wire [11:0] _2687;
    wire [12:0] _2688;
    wire [12:0] f_pkt_addr0;
    wire _2691;
    wire _2692;
    wire _6909;
    wire _6910;
    wire [4:0] _6905;
    wire _6907;
    wire _6902;
    wire _6904;
    wire _6908;
    wire _6911;
    wire [7:0] _6912;
    wire [7:0] _6913;
    wire [7:0] _261;
    reg [7:0] _2677;
    wire [3:0] _2674;
    wire [11:0] _2678;
    wire [11:0] _6919;
    wire [11:0] _6916;
    wire _6914;
    wire [11:0] _6917;
    wire [11:0] _6920;
    wire [11:0] _6922;
    wire [11:0] _262;
    reg [11:0] _2673;
    wire _2679;
    wire _2693;
    wire _2696;
    wire [1:0] _6925;
    wire [1:0] _6927;
    wire [1:0] _263;
    reg [1:0] _2300;
    wire _2667;
    wire _2296;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2665;
    wire _2669;
    wire _2660;
    wire f_pkt_push0;
    wire _2670;
    wire f_pkt_acc0;
    wire _6931;
    wire _6933;
    wire _264;
    reg f_pkt_wv0;
    wire _2819;
    wire _2820;
    wire _2823;
    wire _2824;
    wire _2825;
    wire f_pkt_g1;
    wire _6934;
    wire _6936;
    wire _6938;
    wire _265;
    reg _2841;
    wire [7:0] _6942;
    wire [7:0] _266;
    reg [7:0] _6941;
    wire [7:0] _267;
    wire _5412;
    wire _5413;
    reg [8:0] _5414;
    wire _5406;
    wire _5407;
    reg [8:0] _5408;
    wire _5400;
    wire _5401;
    reg [8:0] _5402;
    wire _5394;
    wire _5395;
    reg [8:0] _5396;
    wire _5388;
    wire _5389;
    reg [8:0] _5390;
    wire _5382;
    wire _5383;
    reg [8:0] _5384;
    wire _5376;
    wire _5377;
    reg [8:0] _5378;
    wire _5370;
    wire _5371;
    reg [8:0] _5372;
    wire _5364;
    wire _5365;
    reg [8:0] _5366;
    wire _5358;
    wire _5359;
    reg [8:0] _5360;
    wire _5352;
    wire _5353;
    reg [8:0] _5354;
    wire _5346;
    wire _5347;
    reg [8:0] _5348;
    wire _5340;
    wire _5341;
    reg [8:0] _5342;
    wire _5334;
    wire _5335;
    reg [8:0] _5336;
    wire _5328;
    wire _5329;
    reg [8:0] _5330;
    wire _5322;
    wire _5323;
    reg [8:0] _5324;
    wire _5316;
    wire _5317;
    reg [8:0] _5318;
    wire _5310;
    wire _5311;
    reg [8:0] _5312;
    wire _5304;
    wire _5305;
    reg [8:0] _5306;
    wire _5298;
    wire _5299;
    reg [8:0] _5300;
    wire _5292;
    wire _5293;
    reg [8:0] _5294;
    wire _5286;
    wire _5287;
    reg [8:0] _5288;
    wire _5280;
    wire _5281;
    reg [8:0] _5282;
    wire _5274;
    wire _5275;
    reg [8:0] _5276;
    wire _5268;
    wire _5269;
    reg [8:0] _5270;
    wire _5262;
    wire _5263;
    reg [8:0] _5264;
    wire _5256;
    wire _5257;
    reg [8:0] _5258;
    wire _5250;
    wire _5251;
    reg [8:0] _5252;
    wire _5244;
    wire _5245;
    reg [8:0] _5246;
    wire _5238;
    wire _5239;
    reg [8:0] _5240;
    wire _5232;
    wire _5233;
    reg [8:0] _5234;
    wire [4:0] _6944;
    wire [4:0] _6945;
    wire [4:0] _268;
    reg [4:0] _5224;
    wire _5226;
    wire _5227;
    wire _6952;
    wire [7:0] _6953;
    wire [7:0] _6951;
    wire [7:0] _6954;
    wire [7:0] _269;
    reg [7:0] _6950;
    wire [7:0] _7101;
    wire [7:0] _6962;
    wire [7:0] _6960;
    wire [7:0] _6963;
    wire [7:0] _6964;
    wire [7:0] _270;
    reg [7:0] _6959;
    wire _5194;
    wire [7:0] _5196;
    wire _5192;
    wire [7:0] _5193;
    wire [7:0] _5197;
    wire [1:0] _5187;
    wire [7:0] _5189;
    wire [1:0] _5185;
    wire [7:0] _5186;
    wire [7:0] _5190;
    wire [2:0] _5180;
    wire [7:0] _5182;
    wire [2:0] _5178;
    wire [7:0] _5179;
    wire [7:0] _5183;
    wire [3:0] _5173;
    wire [7:0] _5175;
    wire [3:0] _5171;
    wire [7:0] _5172;
    wire [7:0] _5176;
    wire [4:0] _5166;
    wire [7:0] _5168;
    wire [4:0] _5164;
    wire [7:0] _5165;
    wire [7:0] _5169;
    wire [5:0] _5159;
    wire [7:0] _5161;
    wire [5:0] _5157;
    wire [7:0] _5158;
    wire [7:0] _5162;
    wire [6:0] _5152;
    wire [7:0] _5154;
    wire [6:0] _5150;
    wire [7:0] _5151;
    wire [7:0] _5155;
    wire _6968;
    wire _6970;
    wire _6966;
    wire _6972;
    wire _6973;
    wire _271;
    reg f_rx_msb;
    wire [7:0] _5148;
    wire [2:0] _5143;
    wire [2:0] _5144;
    reg [7:0] _5198;
    wire [3:0] _6991;
    wire [3:0] _6990;
    wire [7:0] _6992;
    wire [1:0] _6988;
    wire [5:0] _6987;
    wire [7:0] _6989;
    wire _6985;
    wire [6:0] _6984;
    wire [7:0] _6986;
    reg [7:0] _6993;
    wire [3:0] _6981;
    wire [3:0] _6980;
    wire [7:0] _6982;
    wire [5:0] _6978;
    wire [1:0] _6977;
    wire [7:0] _6979;
    wire [6:0] _6975;
    reg [7:0] _6011;
    wire [3:0] _5991;
    wire [7:0] _5992;
    wire [5:0] _5987;
    wire [7:0] _5988;
    wire [6:0] _5983;
    wire [7:0] _5984;
    wire _5977;
    wire [1:0] _5978;
    wire [3:0] _5979;
    wire [7:0] _5980;
    wire [7:0] _5981;
    wire _5976;
    wire [7:0] _5985;
    wire _5975;
    wire [7:0] _5989;
    wire _5974;
    wire [7:0] _5993;
    wire [7:0] _6012;
    wire _6974;
    wire [7:0] _6976;
    reg [7:0] _6983;
    reg [7:0] _6994;
    wire [7:0] _6995;
    wire [7:0] _272;
    reg [7:0] f_rx_sr;
    wire [7:0] _5199;
    reg [7:0] f_eng_d;
    wire _6961;
    wire _7096;
    wire _6955;
    wire _6956;
    wire _7094;
    wire [3:0] _7083;
    wire [1:0] _6004;
    wire [4:0] _7008;
    wire [3:0] _7004;
    wire _7006;
    wire _7001;
    wire _7002;
    wire _6999;
    wire _6997;
    wire _6998;
    wire _7000;
    wire _7003;
    wire _7007;
    wire [4:0] _7009;
    wire [4:0] _273;
    reg [4:0] _6000;
    wire [2:0] _6001;
    wire [2:0] _5973;
    wire _6002;
    wire [1:0] _6005;
    wire [4:0] _5971;
    wire [4:0] _5970;
    wire [4:0] _5969;
    wire [4:0] _5968;
    wire [4:0] _5967;
    wire [4:0] _5966;
    wire [4:0] _5965;
    wire [4:0] _7023;
    wire [2:0] _7020;
    wire _7022;
    wire [4:0] _7024;
    wire [4:0] _7025;
    wire [4:0] _274;
    reg [4:0] _5962;
    wire [4:0] _7029;
    wire [2:0] _7026;
    wire _7028;
    wire [4:0] _7030;
    wire [4:0] _7031;
    wire [4:0] _275;
    reg [4:0] _5959;
    wire [4:0] _7035;
    wire [2:0] _7032;
    wire _7034;
    wire [4:0] _7036;
    wire [4:0] _7037;
    wire [4:0] _276;
    reg [4:0] _5956;
    wire [4:0] _7041;
    wire [2:0] _7038;
    wire _7040;
    wire [4:0] _7042;
    wire [4:0] _7043;
    wire [4:0] _277;
    reg [4:0] _5953;
    wire [4:0] _7047;
    wire [2:0] _7044;
    wire _7046;
    wire [4:0] _7048;
    wire [4:0] _7049;
    wire [4:0] _278;
    reg [4:0] _5950;
    wire [4:0] _7053;
    wire [2:0] _7050;
    wire _7052;
    wire [4:0] _7054;
    wire [4:0] _7055;
    wire [4:0] _279;
    reg [4:0] _5947;
    wire [4:0] _7059;
    wire [2:0] _7056;
    wire _7058;
    wire [4:0] _7060;
    wire [4:0] _7061;
    wire [4:0] _280;
    reg [4:0] _5944;
    wire [4:0] _7065;
    wire [2:0] _7062;
    wire _7064;
    wire [4:0] _7066;
    wire _7017;
    wire _7018;
    wire _7015;
    wire _7013;
    wire _7011;
    wire _7012;
    wire _7014;
    wire _7016;
    wire _7019;
    wire [4:0] _7067;
    wire [4:0] _281;
    reg [4:0] _5941;
    wire [39:0] _5963;
    wire [4:0] _5964;
    reg [4:0] _5972;
    wire [1:0] _5994;
    wire _5996;
    wire _5997;
    wire [1:0] _6006;
    reg [4:0] _7080;
    wire [4:0] _7075;
    wire [4:0] _7081;
    wire _7082;
    wire [3:0] _7085;
    wire _7071;
    wire [3:0] _7073;
    wire _7069;
    wire [3:0] _7086;
    wire _7068;
    wire [3:0] _7087;
    wire [3:0] _7088;
    wire [3:0] _282;
    reg [3:0] f_rx_n;
    wire _4499;
    wire _4500;
    wire [2:0] _3538;
    wire [2:0] _3537;
    wire [2:0] _3536;
    wire [2:0] _3535;
    reg [2:0] f_w_rx_pin;
    wire _4492;
    wire _4491;
    wire f_partial;
    wire _4494;
    wire _4501;
    wire [1:0] _3530;
    wire [1:0] _3529;
    wire [1:0] _3528;
    wire [1:0] _3527;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _4489;
    wire _4490;
    wire _4502;
    reg f_eng_push;
    wire _4511;
    wire _4508;
    wire _4509;
    wire _4507;
    wire _4510;
    wire _4512;
    wire _7097;
    wire _6044;
    reg _7091;
    wire _283;
    wire _7092;
    wire _284;
    wire _7099;
    wire _285;
    reg f_eng_wait;
    wire [7:0] _7100;
    wire [7:0] _7102;
    wire [7:0] _7103;
    wire [7:0] _286;
    wire [7:0] _287;
    wire [8:0] _5213;
    wire [7:0] _7104;
    wire [7:0] _288;
    reg [7:0] _5211;
    wire _7105;
    wire _6635;
    wire _6636;
    wire _7106;
    wire _289;
    reg _5208;
    wire [8:0] _5212;
    wire [8:0] _5214;
    reg [8:0] _5228;
    wire [4:0] _7112;
    wire _7109;
    wire _4637;
    wire _4638;
    wire _4639;
    wire _4640;
    wire _4630;
    wire _4631;
    wire _4632;
    wire _4633;
    wire _4641;
    wire _4591;
    wire [1:0] _4585;
    wire [1:0] _4584;
    wire [1:0] _4586;
    wire [1:0] _4582;
    wire [1:0] _4581;
    wire [1:0] _4580;
    wire [1:0] _4579;
    reg [1:0] _4583;
    wire [1:0] f_a_tx_op;
    wire _4589;
    wire _4592;
    wire _7107;
    wire _7108;
    wire _290;
    wire _7110;
    wire [4:0] _7113;
    wire [4:0] _291;
    reg [4:0] _5205;
    reg [8:0] _5415;
    wire [7:0] _5416;
    wire _6356;
    wire _6357;
    wire [7:0] _6358;
    wire _292;
    wire _4614;
    wire _4612;
    wire _4613;
    wire _4615;
    wire [7:0] _6360;
    wire [6:0] _7120;
    wire [7:0] _7121;
    wire [6:0] _7118;
    wire [7:0] _7119;
    wire [7:0] _7122;
    wire [7:0] _7123;
    wire [7:0] _7124;
    wire [7:0] _7125;
    wire [7:0] _7126;
    wire [7:0] _7114;
    wire [7:0] _7115;
    wire [7:0] _7116;
    wire [7:0] _7117;
    wire [7:0] _7127;
    wire [7:0] _293;
    reg [7:0] g_byte;
    wire _4609;
    wire _4606;
    wire _4607;
    wire _4610;
    wire [7:0] _6361;
    wire _6362;
    wire [7:0] _6370;
    wire _6355;
    wire [7:0] _6371;
    wire _6372;
    wire [2:0] _7135;
    wire [2:0] _7136;
    wire [2:0] _7137;
    wire [2:0] _7138;
    wire [2:0] _7139;
    wire [2:0] _7129;
    wire [2:0] _7130;
    wire [2:0] _7131;
    wire [2:0] _7132;
    wire [2:0] _7133;
    wire [2:0] _7140;
    wire [2:0] _7142;
    wire [2:0] _294;
    reg [2:0] g_bitpos;
    reg _6380;
    wire _5732;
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
    wire [7:0] _295;
    reg [7:0] _7145;
    wire _7168;
    wire _7169;
    wire [4:0] _7164;
    wire _7166;
    wire _7161;
    wire _7163;
    wire _7167;
    wire _7170;
    wire [7:0] _7171;
    wire [7:0] _7172;
    wire [7:0] _296;
    reg [7:0] _7160;
    wire _7183;
    wire _7184;
    wire [4:0] _7179;
    wire _7181;
    wire _7176;
    wire _7178;
    wire _7182;
    wire _7185;
    wire [7:0] _7186;
    wire [7:0] _7187;
    wire [7:0] _297;
    reg [7:0] _7175;
    wire _7198;
    wire _7199;
    wire [4:0] _7194;
    wire _7196;
    wire _7191;
    wire _7193;
    wire _7197;
    wire _7200;
    wire [7:0] _7201;
    wire [7:0] _7202;
    wire [7:0] _298;
    reg [7:0] _7190;
    wire [31:0] _7363;
    wire [30:0] _7356;
    wire [31:0] _7358;
    wire _7349;
    wire _7350;
    wire [31:0] _7352;
    wire [30:0] _7346;
    wire [31:0] _7348;
    wire [31:0] _7353;
    wire _7210;
    wire _7211;
    wire [4:0] _7206;
    wire _7208;
    wire _7203;
    wire _7205;
    wire _7209;
    wire _7212;
    wire [7:0] _7213;
    wire [7:0] _7214;
    wire [7:0] _299;
    reg [7:0] _6712;
    wire [5:0] _6713;
    wire [5:0] _7342;
    wire _7343;
    wire _7344;
    wire [9:0] _7337;
    wire _7339;
    wire _7340;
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
    wire [7:0] _300;
    reg [7:0] _2206;
    wire _5629;
    wire _7336;
    wire _7341;
    wire _7345;
    wire [31:0] _7354;
    wire [31:0] _7355;
    wire _7237;
    wire _7238;
    wire [4:0] _7233;
    wire _7235;
    wire _7230;
    wire _7232;
    wire _7236;
    wire _7239;
    wire [7:0] _7240;
    wire [7:0] _7241;
    wire [7:0] _301;
    reg [7:0] _7229;
    wire [5:0] _7256;
    wire [5:0] _7251;
    wire [5:0] _7252;
    wire [5:0] _7253;
    wire [5:0] _7254;
    wire [5:0] _7245;
    wire [5:0] _7246;
    wire [5:0] _7247;
    wire [5:0] _7248;
    wire [5:0] _7249;
    wire [5:0] _7255;
    wire [5:0] _7257;
    wire [5:0] _7259;
    wire [5:0] _302;
    reg [5:0] g_left;
    wire _2249;
    wire _2250;
    wire _5725;
    wire _5724;
    wire _5726;
    wire _5727;
    wire [31:0] _7359;
    wire [31:0] _7360;
    wire [31:0] _7361;
    wire _7270;
    wire _7271;
    wire [4:0] _7266;
    wire _7268;
    wire _7263;
    wire _7265;
    wire _7269;
    wire _7272;
    wire [7:0] _7273;
    wire [7:0] _7274;
    wire [7:0] _303;
    reg [7:0] _7262;
    wire _7285;
    wire _7286;
    wire [4:0] _7281;
    wire _7283;
    wire _7278;
    wire _7280;
    wire _7284;
    wire _7287;
    wire [7:0] _7288;
    wire [7:0] _7289;
    wire [7:0] _304;
    reg [7:0] _7277;
    wire _7300;
    wire _7301;
    wire [4:0] _7296;
    wire _7298;
    wire _7293;
    wire _7295;
    wire _7299;
    wire _7302;
    wire [7:0] _7303;
    wire [7:0] _7304;
    wire [7:0] _305;
    reg [7:0] _7292;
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
    wire [7:0] _306;
    reg [7:0] _7307;
    wire [31:0] _7329;
    wire _7326;
    wire _7327;
    wire [31:0] _7330;
    wire [30:0] _7323;
    wire [31:0] _7325;
    wire [31:0] _7331;
    wire [30:0] _7320;
    wire [31:0] _7322;
    wire [31:0] _7332;
    wire [31:0] _7333;
    wire [31:0] _7334;
    wire [31:0] _7335;
    wire [31:0] _7362;
    wire [31:0] _7364;
    wire [31:0] _7366;
    wire [31:0] _307;
    reg [31:0] g_crc;
    wire _5731;
    wire _5733;
    wire _6381;
    wire _6382;
    wire _7367;
    wire _7368;
    wire _7370;
    wire _7372;
    wire _308;
    reg g_last;
    wire _4743;
    wire _4740;
    wire _4744;
    wire _7374;
    wire _7375;
    wire _7376;
    wire _7378;
    wire _309;
    reg g_prev;
    wire _4737;
    wire _7379;
    wire _7380;
    wire _310;
    reg _4733;
    wire _4729;
    wire _7382;
    wire _7384;
    wire _7386;
    wire _311;
    reg _4727;
    wire _4723;
    wire _4724;
    wire _4728;
    wire _4730;
    wire _4734;
    wire _4722;
    wire _4738;
    wire _4745;
    wire _4746;
    wire _4747;
    wire [15:0] _7397;
    wire [15:0] _7388;
    wire [15:0] _7389;
    wire [15:0] _7390;
    wire [15:0] _7391;
    wire [15:0] _7392;
    wire [15:0] _7398;
    wire [15:0] _7400;
    wire [15:0] _312;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2244;
    wire _2251;
    wire [2:0] _7417;
    wire [2:0] _7418;
    wire [2:0] _7436;
    wire [2:0] _7438;
    wire [2:0] _313;
    reg [2:0] g_run;
    wire _2174;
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
    wire [7:0] _314;
    reg [7:0] _2165;
    wire [1:0] _2166;
    wire _2168;
    wire _2169;
    wire _2175;
    wire _2176;
    wire _2177;
    wire _2198;
    wire _2211;
    wire g_rx_push;
    reg g_push_r;
    wire _2269;
    wire _4449;
    wire _6946;
    wire _6947;
    wire _7452;
    wire _7455;
    wire _315;
    reg _4446;
    wire _4452;
    wire _4451;
    wire _4453;
    wire _4411;
    wire _4412;
    wire _2654;
    wire [2:0] _2648;
    wire _2643;
    wire g_tx_bit_0;
    wire _2644;
    wire _2645;
    wire _2646;
    wire [2:0] _2649;
    wire _2651;
    wire _2652;
    wire _2613;
    wire _2653;
    wire _2655;
    reg _2658;
    wire _2606;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2659;
    wire _4413;
    wire _6073;
    wire _4414;
    wire _6074;
    wire _316;
    wire _5219;
    wire _5221;
    wire _7456;
    wire [5:0] _7462;
    reg [5:0] _7465;
    wire [5:0] _317;
    wire f_tx_empty;
    wire _4601;
    wire _4602;
    wire _4604;
    wire [7:0] _6423;
    wire [6:0] _7472;
    wire [7:0] _7473;
    wire [6:0] _7470;
    wire [7:0] _7471;
    wire [7:0] _7474;
    wire [7:0] _7475;
    wire [7:0] _7476;
    wire [7:0] _7477;
    wire [7:0] _7478;
    wire [7:0] _7466;
    wire [7:0] _7467;
    wire [7:0] _7468;
    wire [7:0] _7469;
    wire [7:0] _7479;
    wire [7:0] _318;
    reg [7:0] g_byte_0;
    wire [7:0] _6424;
    wire _6425;
    wire [7:0] _6433;
    wire _6418;
    wire [7:0] _6434;
    wire _6435;
    wire [2:0] _7487;
    wire [5:0] _2597;
    wire [5:0] _2593;
    wire _2598;
    wire _2599;
    wire [9:0] _2589;
    wire _2591;
    wire _2592;
    wire _2600;
    wire _2601;
    wire [2:0] _7488;
    wire [2:0] _7489;
    wire [2:0] _7490;
    wire [2:0] _7491;
    wire [2:0] _7481;
    wire [2:0] _7482;
    wire [2:0] _7483;
    wire [2:0] _7484;
    wire [2:0] _7485;
    wire [2:0] _7492;
    wire [2:0] _7494;
    wire [2:0] _319;
    reg [2:0] g_bitpos_0;
    reg _6443;
    wire _5872;
    wire _7505;
    wire _7506;
    wire [4:0] _7501;
    wire _7503;
    wire _7498;
    wire _7500;
    wire _7504;
    wire _7507;
    wire [7:0] _7508;
    wire [7:0] _7509;
    wire [7:0] _320;
    reg [7:0] _7497;
    wire _7520;
    wire _7521;
    wire [4:0] _7516;
    wire _7518;
    wire _7513;
    wire _7515;
    wire _7519;
    wire _7522;
    wire [7:0] _7523;
    wire [7:0] _7524;
    wire [7:0] _321;
    reg [7:0] _7512;
    wire _7535;
    wire _7536;
    wire [4:0] _7531;
    wire _7533;
    wire _7528;
    wire _7530;
    wire _7534;
    wire _7537;
    wire [7:0] _7538;
    wire [7:0] _7539;
    wire [7:0] _322;
    reg [7:0] _7527;
    wire _7550;
    wire _7551;
    wire [4:0] _7546;
    wire _7548;
    wire _7543;
    wire _7545;
    wire _7549;
    wire _7552;
    wire [7:0] _7553;
    wire [7:0] _7554;
    wire [7:0] _323;
    reg [7:0] _7542;
    wire [31:0] _7715;
    wire [30:0] _7708;
    wire [31:0] _7710;
    wire _7701;
    wire _7702;
    wire [31:0] _7704;
    wire [30:0] _7698;
    wire [31:0] _7700;
    wire [31:0] _7705;
    wire _7562;
    wire _7563;
    wire [4:0] _7558;
    wire _7560;
    wire _7555;
    wire _7557;
    wire _7561;
    wire _7564;
    wire [7:0] _7565;
    wire [7:0] _7566;
    wire [7:0] _324;
    reg [7:0] _6606;
    wire [5:0] _6607;
    wire [5:0] _7694;
    wire _7695;
    wire _7696;
    wire [9:0] _7689;
    wire _7691;
    wire _7692;
    wire _7574;
    wire _7575;
    wire [4:0] _7570;
    wire _7572;
    wire _7567;
    wire _7569;
    wire _7573;
    wire _7576;
    wire [7:0] _7577;
    wire [7:0] _7578;
    wire [7:0] _325;
    reg [7:0] _2596;
    wire _5778;
    wire _7688;
    wire _7693;
    wire _7697;
    wire [31:0] _7706;
    wire _2567;
    wire _2588;
    wire [31:0] _7707;
    wire _7589;
    wire _7590;
    wire [4:0] _7585;
    wire _7587;
    wire _7582;
    wire _7584;
    wire _7588;
    wire _7591;
    wire [7:0] _7592;
    wire [7:0] _7593;
    wire [7:0] _326;
    reg [7:0] _7581;
    wire [5:0] _7608;
    wire [5:0] _7603;
    wire [5:0] _7604;
    wire [5:0] _7605;
    wire [5:0] _7606;
    wire [5:0] _7597;
    wire [5:0] _7598;
    wire [5:0] _7599;
    wire [5:0] _7600;
    wire [5:0] _7601;
    wire [5:0] _7607;
    wire [5:0] _7609;
    wire [5:0] _7611;
    wire [5:0] _327;
    reg [5:0] g_left_0;
    wire _2639;
    wire _2640;
    wire _5865;
    wire _5864;
    wire _5866;
    wire _5867;
    wire [31:0] _7711;
    wire _2566;
    wire [31:0] _7712;
    wire [31:0] _7713;
    wire _7622;
    wire _7623;
    wire [4:0] _7618;
    wire _7620;
    wire _7615;
    wire _7617;
    wire _7621;
    wire _7624;
    wire [7:0] _7625;
    wire [7:0] _7626;
    wire [7:0] _328;
    reg [7:0] _7614;
    wire _7637;
    wire _7638;
    wire [4:0] _7633;
    wire _7635;
    wire _7630;
    wire _7632;
    wire _7636;
    wire _7639;
    wire [7:0] _7640;
    wire [7:0] _7641;
    wire [7:0] _329;
    reg [7:0] _7629;
    wire _7652;
    wire _7653;
    wire [4:0] _7648;
    wire _7650;
    wire _7645;
    wire _7647;
    wire _7651;
    wire _7654;
    wire [7:0] _7655;
    wire [7:0] _7656;
    wire [7:0] _330;
    reg [7:0] _7644;
    wire _7667;
    wire _7668;
    wire [4:0] _7663;
    wire _7665;
    wire _7660;
    wire _7662;
    wire _7666;
    wire _7669;
    wire [7:0] _7670;
    wire [7:0] _7671;
    wire [7:0] _331;
    reg [7:0] _7659;
    wire [31:0] _7681;
    wire _7678;
    wire _7679;
    wire [31:0] _7682;
    wire [30:0] _7675;
    wire [31:0] _7677;
    wire [31:0] _7683;
    wire [30:0] _7672;
    wire [31:0] _7674;
    wire [31:0] _7684;
    wire [31:0] _7685;
    wire [31:0] _7686;
    wire [31:0] _7687;
    wire [31:0] _7714;
    wire [31:0] _7716;
    wire [31:0] _7718;
    wire [31:0] _332;
    reg [31:0] g_crc_0;
    wire _5871;
    wire _5873;
    wire _6444;
    wire _6445;
    wire _7719;
    wire _7720;
    wire _7722;
    wire _7724;
    wire _333;
    reg g_last_0;
    wire _4702;
    wire _4699;
    wire _4703;
    wire _7726;
    wire _7727;
    wire _7728;
    wire _7730;
    wire _334;
    reg g_prev_0;
    wire _4696;
    wire _7731;
    wire _7732;
    wire _335;
    reg _4692;
    wire _4688;
    wire _7734;
    wire _7736;
    wire _7738;
    wire _336;
    reg _4686;
    wire _4682;
    wire _4683;
    wire _4687;
    wire _4689;
    wire _4693;
    wire _4681;
    wire _4697;
    wire _4704;
    wire _4705;
    wire _4706;
    wire [15:0] _7749;
    wire [15:0] _7740;
    wire [15:0] _7741;
    wire [15:0] _7742;
    wire [15:0] _7743;
    wire [15:0] _7744;
    wire [15:0] _7750;
    wire [15:0] _7752;
    wire [15:0] _337;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2634;
    wire _2641;
    wire [2:0] _7769;
    wire [2:0] _7770;
    wire [2:0] _7788;
    wire [2:0] _7790;
    wire [2:0] _338;
    reg [2:0] g_run_0;
    wire _2564;
    wire _7798;
    wire _7799;
    wire [4:0] _7794;
    wire _7796;
    wire _7791;
    wire _7793;
    wire _7797;
    wire _7800;
    wire [7:0] _7801;
    wire [7:0] _7802;
    wire [7:0] _339;
    reg [7:0] _2555;
    wire [1:0] _2556;
    wire _2558;
    wire _2559;
    wire _2565;
    wire _4595;
    wire _4596;
    wire _4599;
    wire _2548;
    wire _2547;
    wire _2546;
    wire _2545;
    wire _2544;
    wire _2543;
    wire _2542;
    wire _2541;
    wire [2:0] _2540;
    reg f_samp0;
    wire _2537;
    wire _2538;
    reg _2534;
    wire _2535;
    wire _2527;
    wire _2526;
    wire _2525;
    wire _2524;
    wire _2523;
    wire _2522;
    wire _2521;
    wire _2520;
    wire [2:0] _2519;
    reg _2528;
    reg _2531;
    wire _2536;
    wire _2518;
    wire _2539;
    wire _2550;
    wire _2629;
    wire _2493;
    wire _2494;
    wire _2626;
    wire _2625;
    wire _2627;
    wire _2630;
    wire _2631;
    wire _2632;
    wire _2623;
    wire _2622;
    wire _2624;
    wire _2633;
    wire _4627;
    wire _4629;
    wire _7803;
    wire _7804;
    wire _7805;
    wire _7809;
    wire _6285;
    wire _7811;
    wire _6281;
    wire _6279;
    wire _6282;
    wire _6283;
    wire _7813;
    wire _340;
    reg _2810;
    wire _7815;
    wire _341;
    wire _2618;
    wire _2619;
    wire _2620;
    wire _2621;
    wire _6488;
    wire _6487;
    wire _6489;
    wire _6490;
    wire _6492;
    wire [15:0] _7826;
    wire [15:0] _7828;
    wire [15:0] _342;
    reg [15:0] g_ph;
    wire _2489;
    wire _2419;
    wire _2418;
    wire _2417;
    wire _2416;
    wire _2415;
    wire _2414;
    wire _2413;
    wire _2412;
    reg _2420;
    reg _2423;
    wire _2424;
    wire _2443;
    wire _2444;
    wire _2492;
    wire [17:0] _2483;
    wire _2481;
    wire _2482;
    wire [18:0] _2484;
    wire [17:0] _2479;
    wire [14:0] _2470;
    wire [15:0] _2471;
    reg [15:0] _2474;
    wire [18:0] _2476;
    wire _2477;
    wire _2478;
    wire [18:0] _2480;
    wire _2485;
    wire _7829;
    wire _7830;
    wire _7835;
    wire _7837;
    wire _343;
    reg g_hoff;
    wire _2426;
    wire [16:0] _2442;
    wire [18:0] _2448;
    wire _2449;
    wire _2450;
    wire [18:0] _2452;
    wire [17:0] _2407;
    wire [18:0] _2400;
    wire _7845;
    wire _7846;
    wire [4:0] _7841;
    wire _7843;
    wire _7838;
    wire _7840;
    wire _7844;
    wire _7847;
    wire [7:0] _7848;
    wire [7:0] _7849;
    wire [7:0] _344;
    reg [7:0] _2394;
    wire _7857;
    wire _7858;
    wire [4:0] _7853;
    wire _7855;
    wire _7850;
    wire _7852;
    wire _7856;
    wire _7859;
    wire [7:0] _7860;
    wire [7:0] _7861;
    wire [7:0] _345;
    reg [7:0] _2391;
    wire [15:0] _2395;
    wire [14:0] _2396;
    wire [18:0] _2398;
    wire [18:0] _2401;
    reg [18:0] _2404;
    wire _2405;
    wire _2406;
    wire [18:0] _2408;
    wire _2453;
    wire _2467;
    wire _1038;
    wire _2386;
    wire _2385;
    wire _2387;
    wire _2468;
    wire _2486;
    wire _2488;
    wire _2514;
    wire [1:0] _2379;
    wire _2381;
    wire _2382;
    wire _2378;
    wire _2383;
    wire _2375;
    reg _2372;
    wire _2365;
    wire _2364;
    wire _2363;
    wire _2362;
    wire _2361;
    wire _2360;
    wire _2359;
    wire _2358;
    wire _7869;
    wire _7870;
    wire [4:0] _7865;
    wire _7867;
    wire _7862;
    wire _7864;
    wire _7868;
    wire _7871;
    wire [7:0] _7872;
    wire [7:0] _7873;
    wire [7:0] _346;
    reg [7:0] _2356;
    wire [2:0] _2357;
    reg _2366;
    reg _2369;
    wire _2373;
    wire _2374;
    wire _2376;
    wire _2384;
    wire _2517;
    wire _2352;
    wire _2353;
    wire _2551;
    wire _2346;
    wire _2552;
    wire [1:0] _7935;
    wire _2612;
    wire [1:0] _7937;
    wire _7595;
    wire [1:0] _7944;
    wire _3625;
    wire [1:0] _7951;
    wire _3628;
    wire _3629;
    wire [1:0] _7953;
    wire [1:0] _347;
    reg [1:0] g_mode;
    wire _2341;
    wire _2347;
    wire _3634;
    wire _3632;
    wire _3631;
    wire _3633;
    wire _3635;
    wire _3637;
    wire _3641;
    wire _3642;
    wire f_strobe0;
    wire _7954;
    wire _348;
    wire [6:0] _7992;
    wire [7:0] _7993;
    wire _7987;
    wire _7988;
    wire _7989;
    wire _7962;
    wire _7963;
    wire [4:0] _7958;
    wire _7960;
    wire _7955;
    wire _7957;
    wire _7961;
    wire _7964;
    wire [7:0] _7965;
    wire [7:0] _7966;
    wire [7:0] _349;
    reg [7:0] _2350;
    wire _2351;
    wire _7974;
    wire _7975;
    wire [4:0] _7970;
    wire _7972;
    wire _7967;
    wire _7969;
    wire _7973;
    wire _7976;
    wire [7:0] _7977;
    wire [7:0] _7978;
    wire [7:0] _350;
    reg [7:0] _2344;
    wire _2345;
    wire _7983;
    wire _7984;
    wire _7985;
    wire _7990;
    wire _7980;
    wire _7981;
    wire _7991;
    wire _351;
    wire [7:0] _7995;
    wire [7:0] _352;
    reg [7:0] f_strobes;
    wire _2151;
    wire [2:0] _2147;
    reg f_samp1;
    wire _2144;
    wire _2145;
    reg _2141;
    wire _2142;
    wire _2134;
    wire _2133;
    wire _2132;
    wire _2131;
    wire _2130;
    wire _2129;
    wire _2128;
    wire _2127;
    wire [2:0] _2126;
    reg _2135;
    reg _2138;
    wire _2143;
    wire _2125;
    wire _2146;
    wire _2160;
    wire _2239;
    wire _2100;
    wire _2101;
    wire _2236;
    wire _2235;
    wire _2237;
    wire _2240;
    wire _2241;
    wire _2242;
    wire _2233;
    wire _2232;
    wire _2234;
    wire _2243;
    wire _4634;
    wire _4636;
    wire _7996;
    wire _7997;
    wire _7998;
    wire _8002;
    wire _6858;
    wire _8004;
    wire _6871;
    wire _6869;
    wire _6872;
    wire _6873;
    wire _8006;
    wire _353;
    reg _2836;
    wire _8008;
    wire _354;
    wire _2228;
    wire _8016;
    wire _8017;
    wire [4:0] _8012;
    wire _8014;
    wire _8009;
    wire _8011;
    wire _8015;
    wire _8018;
    wire [7:0] _8019;
    wire [7:0] _8020;
    wire [7:0] _355;
    reg [7:0] _2226;
    wire _2227;
    wire _2229;
    wire _2230;
    wire _2231;
    wire _6306;
    wire _6305;
    wire _6307;
    wire _6308;
    wire _6310;
    wire [15:0] _8031;
    wire [15:0] _8033;
    wire [15:0] _356;
    reg [15:0] g_ph_0;
    wire _2096;
    wire _2026;
    wire _2025;
    wire _2024;
    wire _2023;
    wire _2022;
    wire _2021;
    wire _2020;
    wire [7:0] _358;
    reg [7:0] _2018;
    wire _2019;
    reg _2027;
    reg _2030;
    wire _2031;
    wire _2050;
    wire _2051;
    wire _2099;
    wire [17:0] _2090;
    wire _2088;
    wire _2089;
    wire [18:0] _2091;
    wire [17:0] _2086;
    wire [14:0] _2077;
    wire [15:0] _2078;
    reg [15:0] _2081;
    wire [18:0] _2083;
    wire _2084;
    wire _2085;
    wire [18:0] _2087;
    wire _2092;
    wire _8034;
    wire _8035;
    wire _8040;
    wire _8042;
    wire _359;
    reg g_hoff_0;
    wire _2033;
    wire [16:0] _2049;
    wire [18:0] _2055;
    wire _2056;
    wire _2057;
    wire [18:0] _2059;
    wire [17:0] _2011;
    wire [18:0] _2004;
    wire _8050;
    wire _8051;
    wire [4:0] _8046;
    wire _8048;
    wire _8043;
    wire _8045;
    wire _8049;
    wire _8052;
    wire [7:0] _8053;
    wire [7:0] _8054;
    wire [7:0] _360;
    reg [7:0] _1998;
    wire _8062;
    wire _8063;
    wire [4:0] _8058;
    wire _8060;
    wire _8055;
    wire _8057;
    wire _8061;
    wire _8064;
    wire [7:0] _8065;
    wire [7:0] _8066;
    wire [7:0] _361;
    reg [7:0] _1995;
    wire [15:0] _1999;
    wire [14:0] _2000;
    wire [18:0] _2002;
    wire [18:0] _2005;
    reg [18:0] _2008;
    wire _2009;
    wire _2010;
    wire [18:0] _2012;
    wire _2060;
    wire _2074;
    wire _1052;
    wire _1990;
    wire _1989;
    wire _1991;
    wire _2075;
    wire _2093;
    wire _2095;
    wire _2121;
    wire [1:0] _1983;
    wire _1985;
    wire _1986;
    wire _1987;
    wire _1979;
    reg _1976;
    wire _1969;
    wire _1968;
    wire _1967;
    wire _1966;
    wire _1965;
    wire _1964;
    wire _1963;
    wire _1962;
    wire _8074;
    wire _8075;
    wire [4:0] _8070;
    wire _8072;
    wire _8067;
    wire _8069;
    wire _8073;
    wire _8076;
    wire [7:0] _8077;
    wire [7:0] _8078;
    wire [7:0] _362;
    reg [7:0] _1960;
    wire [2:0] _1961;
    reg _1970;
    reg _1973;
    wire _1977;
    wire _1978;
    wire _1980;
    wire _1988;
    wire _2124;
    wire _8086;
    wire _8087;
    wire [4:0] _8082;
    wire _8084;
    wire _8079;
    wire _8081;
    wire _8085;
    wire _8088;
    wire [7:0] _8089;
    wire [7:0] _8090;
    wire [7:0] _363;
    reg [7:0] _1954;
    wire _1955;
    wire _1956;
    wire _1951;
    wire _1957;
    wire _2161;
    wire _8098;
    wire _8099;
    wire [4:0] _8094;
    wire _8096;
    wire _8091;
    wire _8093;
    wire _8097;
    wire _8100;
    wire [7:0] _8101;
    wire [7:0] _8102;
    wire [7:0] _364;
    reg [7:0] _1948;
    wire _1949;
    wire _1945;
    wire _1950;
    wire _2162;
    wire [1:0] _8168;
    wire _2222;
    wire [1:0] _8170;
    wire _7243;
    wire [1:0] _8177;
    wire _3582;
    wire [1:0] _8184;
    wire [2:0] _3522;
    wire [2:0] _3521;
    wire [2:0] _3520;
    wire [2:0] _3519;
    reg [2:0] f_w_tx_pin;
    wire _3515;
    wire _3514;
    wire _3513;
    wire _3512;
    reg _3516;
    wire _8103;
    wire _8104;
    wire [2:0] _8106;
    wire [2:0] f_lane_cmd;
    wire _3585;
    wire _3586;
    wire [1:0] _8186;
    wire [1:0] _366;
    reg [1:0] g_mode_0;
    wire _1982;
    wire _2832;
    wire [1:0] _8187;
    wire [1:0] _367;
    wire _8195;
    wire _8196;
    wire [4:0] _8191;
    wire _8193;
    wire _8188;
    wire _8190;
    wire _8194;
    wire _8197;
    wire [7:0] _8198;
    wire _4862;
    wire _4863;
    wire [7:0] _8199;
    wire [7:0] _368;
    reg [7:0] _2616;
    wire _2617;
    wire _2801;
    wire _2805;
    wire _2807;
    wire _2812;
    wire _2817;
    wire f_pkt_tx_req0;
    wire _2821;
    wire f_pkt_g0;
    wire _8200;
    wire _8202;
    wire _8204;
    wire _8206;
    wire _369;
    reg _2278;
    wire _2798;
    wire [2:0] _8210;
    wire [2:0] _8211;
    wire [2:0] _8213;
    wire [2:0] _8214;
    wire [2:0] _370;
    reg [2:0] f_pf_n;
    wire _2284;
    wire _2285;
    wire _2280;
    wire _2286;
    wire f_fetch_rd;
    wire _2288;
    wire _2295;
    wire _2797;
    wire _2799;
    wire _2864;
    wire _2867;
    wire _2869;
    wire _2870;
    wire _2871;
    wire _2872;
    wire _2875;
    wire _8208;
    wire _8216;
    wire _8217;
    wire _371;
    reg f_pf_infl;
    wire _8221;
    wire [127:0] _8222;
    wire [127:0] _372;
    reg [127:0] f_shadow0;
    wire [63:0] _620;
    wire [2:0] _6152;
    wire [2:0] _6151;
    wire [2:0] _6153;
    wire [2:0] _6149;
    wire [2:0] _6148;
    wire [2:0] _6147;
    wire [2:0] _6146;
    reg [2:0] _6150;
    wire [2:0] f_a_rst;
    wire _8223;
    wire _8224;
    wire [15:0] _8240;
    wire [15:0] _8242;
    wire [15:0] _373;
    reg [15:0] _532;
    wire [1:0] _1198;
    reg [15:0] _1199;
    wire _1201;
    wire _1292;
    wire [1:0] _515;
    wire [3:0] _516;
    wire [7:0] _517;
    wire [111:0] _1166;
    wire [7:0] f_chgmask3;
    wire [111:0] _1160;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8249;
    wire [7:0] _8250;
    wire [7:0] _8251;
    wire [7:0] f_watch;
    wire [7:0] _8246;
    wire [7:0] _8247;
    wire [7:0] _8252;
    wire _8243;
    wire _8244;
    wire [7:0] _8253;
    reg [7:0] _8256;
    wire [7:0] f_kept;
    wire [7:0] _518;
    reg [7:0] _450;
    wire [7:0] f_chg_now;
    wire _8258;
    wire [7:0] _8260;
    wire _8257;
    wire [7:0] _8261;
    wire [7:0] _8263;
    wire [7:0] _375;
    reg [7:0] f_changed;
    wire [7:0] _514;
    wire [7:0] f_changed_all;
    wire [7:0] _1192;
    wire _1194;
    wire _1195;
    wire [7:0] f_chgmask1;
    wire _1191;
    wire _1196;
    wire [7:0] _1185;
    wire [7:0] _1183;
    wire [7:0] _377;
    reg [7:0] _444;
    reg [7:0] f_pins_s;
    wire [7:0] _1184;
    wire [7:0] _1186;
    wire _1188;
    wire [111:0] _1154;
    wire f_valid1;
    wire _1189;
    wire _1197;
    wire _1293;
    wire _1303;
    wire _1342;
    wire _1343;
    wire _1347;
    wire f_fire1;
    wire [1:0] _1519;
    wire [1:0] f_winner;
    reg [5:0] _8273;
    wire _8274;
    wire _8275;
    wire [5:0] _8276;
    wire [5:0] _8267;
    wire [5:0] _378;
    reg [5:0] _8266;
    wire [1:0] f_policy;
    wire _8270;
    wire [5:0] _8271;
    wire [5:0] _8272;
    wire [5:0] _8277;
    wire _8268;
    wire [5:0] _8278;
    wire [5:0] _8279;
    wire [5:0] _379;
    reg [5:0] _604;
    wire [5:0] _5035;
    wire _5036;
    wire _5037;
    wire _5038;
    wire _5043;
    wire _5048;
    wire _5053;
    wire _5034;
    wire _5054;
    wire _5081;
    wire _8281;
    wire _6269;
    wire _6270;
    wire _6268;
    wire _6271;
    wire _8283;
    wire _380;
    reg f_pf_on;
    wire _8284;
    wire _8285;
    wire _381;
    reg _592;
    wire _589;
    wire _593;
    wire _587;
    wire _588;
    wire _594;
    wire _598;
    wire _606;
    wire _618;
    wire _3481;
    wire _3482;
    wire f_entry_now;
    wire f_act_en;
    wire _8287;
    wire [15:0] _8303;
    wire [15:0] _8305;
    wire [15:0] _382;
    reg [15:0] f_clk0;
    wire [1:0] _3070;
    reg [15:0] _3071;
    wire [15:0] _3069;
    wire _3072;
    wire [63:0] _580;
    wire _3067;
    wire _3065;
    wire _3066;
    wire _3068;
    wire _3073;
    wire _3078;
    wire _3100;
    wire f_viol_now;
    wire [2:0] _8311;
    wire [2:0] _8314;
    wire _8307;
    wire [2:0] _8315;
    wire _8306;
    wire [2:0] _8320;
    wire [2:0] _8322;
    wire [2:0] _383;
    reg [2:0] f_beat_r;
    wire _547;
    wire f_in_fetch;
    wire _548;
    wire [127:0] _8327;
    wire _8323;
    wire [127:0] _8328;
    wire [127:0] _384;
    reg [127:0] _488;
    wire [511:0] f_rec;
    wire [111:0] _499;
    wire f_valid0;
    wire _507;
    wire _525;
    wire _951;
    wire _1092;
    wire _1139;
    wire f_in_eval;
    wire _1140;
    wire _1149;
    wire f_fire0;
    wire _1615;
    wire _1616;
    wire _1730;
    wire [1:0] _8609;
    wire _8594;
    wire [1:0] _8596;
    wire _8592;
    wire [1:0] _8610;
    wire _8591;
    wire [1:0] _8613;
    wire _8331;
    wire _8330;
    wire _8332;
    wire _8333;
    wire _385;
    reg _3479;
    wire [1:0] _8615;
    wire _8335;
    wire [7:0] _8336;
    wire [7:0] _8337;
    wire [7:0] _386;
    reg [7:0] _1733;
    wire _1734;
    wire [3:0] _8346;
    wire _8348;
    wire _8343;
    wire _8344;
    wire _8341;
    wire _8339;
    wire _8340;
    wire _8342;
    wire _8345;
    wire _8349;
    wire [7:0] _8350;
    wire [7:0] _387;
    reg [7:0] _474;
    wire _3473;
    wire _3474;
    wire _3475;
    wire [5:0] _8353;
    wire _8352;
    wire [5:0] _8354;
    wire [5:0] _8355;
    wire [5:0] _388;
    reg [5:0] _3468;
    wire [6:0] _3469;
    wire _3470;
    wire [5:0] _8358;
    wire _8357;
    wire [5:0] _8359;
    wire [5:0] _8360;
    wire [5:0] _389;
    reg [5:0] _3463;
    wire gnd;
    wire [6:0] _3464;
    wire _3465;
    wire _3471;
    wire [7:0] _8367;
    wire [7:0] _8368;
    wire [7:0] _390;
    reg [7:0] _8363;
    wire [7:0] _8375;
    wire [7:0] _8376;
    wire [7:0] _391;
    reg [7:0] _8371;
    wire [7:0] _8383;
    wire [7:0] _8384;
    wire [7:0] _392;
    reg [7:0] _8379;
    wire [7:0] _8391;
    wire [7:0] _8392;
    wire [7:0] _393;
    reg [7:0] _8387;
    wire [31:0] _8580;
    wire [31:0] _8578;
    wire [31:0] _8507;
    wire [30:0] _8505;
    wire [31:0] _8506;
    wire [31:0] _8508;
    wire [30:0] _8502;
    wire [31:0] _8503;
    wire [30:0] _8495;
    wire [31:0] _8496;
    wire [31:0] _8498;
    wire [30:0] _8492;
    wire [31:0] _8493;
    wire [30:0] _8485;
    wire [31:0] _8486;
    wire [31:0] _8488;
    wire [30:0] _8482;
    wire [31:0] _8483;
    wire [30:0] _8475;
    wire [31:0] _8476;
    wire [31:0] _8478;
    wire [30:0] _8472;
    wire [31:0] _8473;
    wire [30:0] _8465;
    wire [31:0] _8466;
    wire [31:0] _8468;
    wire [30:0] _8462;
    wire [31:0] _8463;
    wire [30:0] _8455;
    wire [31:0] _8456;
    wire [31:0] _8458;
    wire [30:0] _8452;
    wire [31:0] _8453;
    wire [30:0] _8445;
    wire [31:0] _8446;
    wire [31:0] _8448;
    wire [30:0] _8442;
    wire [31:0] _8443;
    wire [30:0] _8435;
    wire [31:0] _8436;
    wire [31:0] _8438;
    wire [30:0] _8432;
    wire [31:0] _8433;
    wire [7:0] _8426;
    wire [7:0] _8425;
    wire [7:0] _8424;
    wire [7:0] _8423;
    wire [7:0] _8422;
    wire [7:0] _8421;
    wire [7:0] _8420;
    wire [7:0] _8419;
    wire [7:0] _8418;
    wire [7:0] _8417;
    wire [7:0] _8416;
    wire [7:0] _8415;
    wire [7:0] _8414;
    wire [7:0] _8413;
    wire [7:0] _8412;
    wire [127:0] _395;
    wire [7:0] _8411;
    wire [3:0] _8408;
    wire [3:0] _8410;
    reg [7:0] _8427;
    wire [31:0] _8428;
    wire _8405;
    wire _8406;
    wire [31:0] _8510;
    wire [31:0] _8403;
    wire [31:0] _8511;
    wire [31:0] _396;
    reg [31:0] _8401;
    wire [31:0] _8429;
    wire _8430;
    wire [31:0] _8439;
    wire _8440;
    wire [31:0] _8449;
    wire _8450;
    wire [31:0] _8459;
    wire _8460;
    wire [31:0] _8469;
    wire _8470;
    wire [31:0] _8479;
    wire _8480;
    wire [31:0] _8489;
    wire _8490;
    wire [31:0] _8499;
    wire _8500;
    wire [31:0] _8509;
    wire [31:0] _8579;
    wire f_sw_match;
    wire _8582;
    wire _8584;
    wire _2293;
    wire _2292;
    wire f_store_we;
    wire _8572;
    wire _8573;
    wire _8575;
    wire _8577;
    wire [6:0] _1924;
    wire _8524;
    wire [6:0] _8518;
    wire [6:0] _8519;
    wire [6:0] _8520;
    wire [6:0] _397;
    reg [6:0] _8514;
    wire _8522;
    wire _8525;
    wire [6:0] _8527;
    wire [6:0] _8528;
    wire [6:0] _398;
    reg [6:0] _1926;
    wire [12:0] _1928;
    wire [12:0] _8531;
    wire [12:0] _8532;
    wire [12:0] _8530;
    wire [12:0] _8533;
    wire [12:0] _399;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8568;
    wire [3:0] _8515;
    wire _8517;
    wire _8536;
    wire _8537;
    wire _400;
    reg _4782;
    wire f_spec_we;
    wire [3:0] _8364;
    wire _8366;
    wire _8540;
    wire [3:0] _8372;
    wire _8374;
    wire _8542;
    wire [3:0] _8380;
    wire _8382;
    wire _8544;
    wire [3:0] _8388;
    wire _8390;
    wire _8546;
    wire _4656;
    wire _4653;
    wire _4654;
    wire _4651;
    wire _4652;
    wire _4655;
    wire _4657;
    wire _8547;
    wire _401;
    reg _8562;
    wire [3:0] _2880;
    wire _2882;
    wire _8550;
    wire _1899;
    wire _1900;
    wire _8551;
    wire _402;
    reg _2291;
    wire _8559;
    wire _8563;
    wire _8564;
    wire _8565;
    wire _8570;
    wire _8397;
    wire _8554;
    wire _8553;
    wire _8555;
    wire _8556;
    wire _403;
    reg _8395;
    wire _8396;
    wire _8398;
    wire _8558;
    wire _8571;
    wire _404;
    reg f_sweeping;
    wire _8585;
    wire _405;
    reg f_image_valid;
    wire _8588;
    wire [3:0] _4552;
    wire _8587;
    wire _8589;
    wire _4548;
    wire _4549;
    wire _4545;
    wire _4546;
    wire _4543;
    wire _1781;
    wire _1776;
    wire _1782;
    wire _4544;
    wire _4547;
    wire _4550;
    wire _8590;
    wire _406;
    reg _3456;
    wire _3460;
    wire _3472;
    wire _3476;
    wire [1:0] _8617;
    wire [1:0] _407;
    reg [1:0] _432;
    wire _434;
    wire _3060;
    wire _408;
    wire [7:0] _8684;
    wire [3:0] _8681;
    reg [7:0] _8698;
    wire _8680;
    wire [7:0] _8716;
    wire _8679;
    wire [7:0] _8736;
    wire _8677;
    wire [12:0] _8636;
    wire [15:0] _8638;
    wire [15:0] _8635;
    wire [2:0] _8630;
    wire _8632;
    wire _8629;
    wire _8633;
    wire [15:0] _8639;
    wire [7:0] _8625;
    wire [15:0] _8626;
    wire [7:0] _8622;
    wire [15:0] _8623;
    wire _8621;
    wire [15:0] _8624;
    wire _8619;
    wire [15:0] _8627;
    wire [15:0] _8640;
    wire [15:0] _8641;
    wire [15:0] _409;
    reg [15:0] _1880;
    wire _8676;
    wire _8678;
    wire [7:0] _8765;
    wire [2:0] _1783;
    reg [7:0] _8789;
    wire _411;
    reg _1795;
    reg _1798;
    wire [6:0] _8642;
    wire [6:0] _8643;
    wire [6:0] _412;
    reg [6:0] _1792;
    wire [7:0] _1799;
    wire _8649;
    wire [7:0] _8650;
    wire [7:0] _8651;
    wire [7:0] _8653;
    wire [7:0] _413;
    reg [7:0] _1779;
    wire _1780;
    wire [1:0] _8658;
    wire _8655;
    wire _8656;
    wire [1:0] _8659;
    wire _1769;
    wire _1770;
    wire [1:0] _8660;
    wire [1:0] _8662;
    wire [1:0] _414;
    reg [1:0] _1773;
    wire _1775;
    wire _8674;
    wire [7:0] _8790;
    wire [6:0] _8671;
    wire [7:0] _8673;
    wire [2:0] _8664;
    wire _1763;
    wire _1759;
    wire _1764;
    wire [2:0] _8665;
    wire [2:0] _8667;
    wire [2:0] _415;
    reg [2:0] _1767;
    wire _4765;
    wire [7:0] _8791;
    reg _1762;
    wire _417;
    reg _1755;
    reg _1758;
    wire _4758;
    wire _4759;
    wire _4760;
    wire [7:0] _8792;
    wire _8646;
    reg _8645;
    wire _8647;
    wire [7:0] _8796;
    wire [7:0] _418;
    reg [7:0] _8670;
    wire _8797;
    wire vdd;
    wire _420;
    wire _422;
    wire _424;
    reg _1749;
    reg _1751;
    wire _1752;
    wire _8798;
    assign _479 = 24'b000000000000000000000000;
    assign _482 = f_tr_first ? _479 : f_tr_gap;
    assign _483 = _477 ? _482 : _480;
    assign _1 = _483;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _480 <= _479;
        else
            _480 <= _1;
    end
    assign _1848 = { _480,
                     _450 };
    assign _1842 = _43[11:0];
    assign _1839 = _1832 < _1829;
    assign _1840 = _1814 & _1839;
    assign _1841 = _1840 ? _1829 : _1832;
    assign _1843 = _1841 < _1842;
    assign _1844 = _1843 ? _1842 : _1841;
    assign _1845 = _1825 ? _1841 : _1844;
    assign _1831 = 12'b000000000000;
    assign _1608 = 12'b111111111111;
    assign _1605 = _1603[11:0];
    assign _1602 = 13'b0000000000000;
    assign _1599 = 10'b0000000000;
    assign _1600 = { _1599,
                     _1596 };
    assign _1601 = _1592 - _1600;
    assign _1595 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1575 = f_adjage0;
        1:
            _1575 = f_adjage1;
        2:
            _1575 = f_adjage2;
        default:
            _1575 = f_adjage3;
        endcase
    end
    assign _2 = _1575;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1596 <= _1595;
        else
            _1596 <= _2;
    end
    assign _1597 = { _1599,
                     _1596 };
    assign _1582 = 13'b1111111111111;
    assign _1581 = _1579[12:0];
    assign _1576 = 16'b0001111111111111;
    assign _1580 = _1576 < _1579;
    assign _1583 = _1580 ? _1582 : _1581;
    assign _3 = _1583;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1592 <= _1602;
        else
            _1592 <= _3;
    end
    assign _1598 = _1592 < _1597;
    assign _1603 = _1598 ? _1602 : _1601;
    assign _1589 = 13'b0111111111111;
    assign _1604 = _1589 < _1603;
    assign _1607 = _1604 ? _1608 : _1605;
    assign _1587 = 1'b0;
    assign _1584 = 16'b1111111111111111;
    assign _1585 = _1579 == _1584;
    assign _4 = _1585;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1588 <= _1587;
        else
            _1588 <= _4;
    end
    assign _1609 = _1588 ? _1608 : _1607;
    assign _5 = _1609;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1832 <= _1831;
        else
            _1832 <= _5;
    end
    assign _1612 = _1579[11:0];
    always @* begin
        case (f_winner)
        0:
            _1578 = _526;
        1:
            _1578 = _1198;
        2:
            _1578 = _1364;
        default:
            _1578 = _1577;
        endcase
    end
    always @* begin
        case (_1578)
        0:
            _1579 = f_clk0;
        1:
            _1579 = _532;
        2:
            _1579 = _535;
        default:
            _1579 = _535;
        endcase
    end
    assign _1610 = 16'b0000111111111111;
    assign _1611 = _1610 < _1579;
    assign _1614 = _1611 ? _1608 : _1612;
    assign _6 = _1614;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1829 <= _1831;
        else
            _1829 <= _6;
    end
    assign _1833 = _1829 < _1832;
    assign _1834 = _1814 & _1833;
    assign _1835 = _1834 ? _1829 : _1832;
    assign _1826 = _43[23:12];
    assign _1836 = _1826 < _1835;
    assign _1837 = _1836 ? _1826 : _1835;
    assign _1824 = 8'b00000000;
    assign _1825 = _1809 == _1824;
    assign _1838 = _1825 ? _1835 : _1837;
    assign _1822 = 8'b11111111;
    assign _1821 = _1819[7:0];
    assign _1816 = 2'b10;
    assign _1815 = 2'b01;
    assign _1746 = _1742 == _1745;
    assign _1741 = _1737 & _1740;
    assign _1747 = _1741 & _1746;
    assign _7 = _1747;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1814 <= _1587;
        else
            _1814 <= _7;
    end
    assign _1817 = _1814 ? _1816 : _1815;
    assign _1811 = 7'b0000000;
    assign _1818 = { _1811,
                     _1817 };
    assign _1809 = _43[31:24];
    assign _1810 = { gnd,
                     _1809 };
    assign _1819 = _1810 + _1818;
    assign _1820 = _1819[8:8];
    assign _1823 = _1820 ? _1822 : _1821;
    assign _1846 = { _1823,
                     _1838,
                     _1845 };
    assign _1788 = 32'b00000000000000000000000000000000;
    assign _1800 = _1789[31:8];
    assign _1801 = { _1799,
                     _1800 };
    assign _1802 = _1786 ? _1801 : _1789;
    assign _8 = _1802;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1789 <= _1788;
        else
            _1789 <= _8;
    end
    assign _1847 = _1808 ? _1846 : _1789;
    assign _1849 = f_tw_v ? _1848 : _1847;
    assign _1865 = _1808 | f_host_cov_we;
    assign _1866 = _1865 | f_tw_v;
    assign _1870 = ~ f_tw_v;
    assign _1863 = ~ f_sweeping;
    assign _1858 = ~ f_tw_v;
    assign _1856 = ~ _1740;
    assign _1854 = ~ _1808;
    assign _1853 = _1852 & _434;
    assign _1855 = _1853 & _1854;
    assign _1857 = _1855 & _1856;
    assign _1859 = _1857 & _1858;
    assign f_host_cov_we = _1859 & _1863;
    assign _1868 = ~ f_host_cov_we;
    assign _1867 = ~ _1808;
    assign _1869 = _1867 & _1868;
    assign _1871 = _1869 & _1870;
    assign _12 = _1874;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1896 <= _1824;
        else
            _1896 <= _12;
    end
    assign _13 = _1745;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1892 <= _1824;
        else
            _1892 <= _13;
    end
    assign _1884 = _1880[9:2];
    assign _1885 = _1883 ? _1884 : _1877;
    assign _1886 = _1786 ? _1885 : _1877;
    assign _14 = _1886;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1877 <= _1824;
        else
            _1877 <= _14;
    end
    assign _1887 = _1880[9:2];
    assign _1888 = _1852 ? _1877 : _1887;
    assign _1889 = _1740 ? _1745 : _1888;
    assign _1893 = _1808 ? _1892 : _1889;
    assign _1897 = f_tw_v ? _1896 : _1893;
    assign _1902 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1904 = _1903[127:8];
    assign _1905 = { _1799,
                     _1904 };
    assign _1906 = _1900 ? _1905 : _1903;
    assign _16 = _1906;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1903 <= _1902;
        else
            _1903 <= _16;
    end
    assign _2791 = _395[7:0];
    assign _2789 = 4'b0000;
    assign _2788 = _2711[3:0];
    assign _2790 = _2788 == _2789;
    assign _2792 = _2790 ? _2716 : _2791;
    assign _2786 = _395[15:8];
    assign _2784 = 4'b0001;
    assign _2783 = _2711[3:0];
    assign _2785 = _2783 == _2784;
    assign _2787 = _2785 ? _2716 : _2786;
    assign _2781 = _395[23:16];
    assign _2779 = 4'b0010;
    assign _2778 = _2711[3:0];
    assign _2780 = _2778 == _2779;
    assign _2782 = _2780 ? _2716 : _2781;
    assign _2776 = _395[31:24];
    assign _2774 = 4'b0011;
    assign _2773 = _2711[3:0];
    assign _2775 = _2773 == _2774;
    assign _2777 = _2775 ? _2716 : _2776;
    assign _2771 = _395[39:32];
    assign _2769 = 4'b0100;
    assign _2768 = _2711[3:0];
    assign _2770 = _2768 == _2769;
    assign _2772 = _2770 ? _2716 : _2771;
    assign _2766 = _395[47:40];
    assign _2764 = 4'b0101;
    assign _2763 = _2711[3:0];
    assign _2765 = _2763 == _2764;
    assign _2767 = _2765 ? _2716 : _2766;
    assign _2761 = _395[55:48];
    assign _2759 = 4'b0110;
    assign _2758 = _2711[3:0];
    assign _2760 = _2758 == _2759;
    assign _2762 = _2760 ? _2716 : _2761;
    assign _2756 = _395[63:56];
    assign _2754 = 4'b0111;
    assign _2753 = _2711[3:0];
    assign _2755 = _2753 == _2754;
    assign _2757 = _2755 ? _2716 : _2756;
    assign _2751 = _395[71:64];
    assign _2749 = 4'b1000;
    assign _2748 = _2711[3:0];
    assign _2750 = _2748 == _2749;
    assign _2752 = _2750 ? _2716 : _2751;
    assign _2746 = _395[79:72];
    assign _2744 = 4'b1001;
    assign _2743 = _2711[3:0];
    assign _2745 = _2743 == _2744;
    assign _2747 = _2745 ? _2716 : _2746;
    assign _2741 = _395[87:80];
    assign _2739 = 4'b1010;
    assign _2738 = _2711[3:0];
    assign _2740 = _2738 == _2739;
    assign _2742 = _2740 ? _2716 : _2741;
    assign _2736 = _395[95:88];
    assign _2734 = 4'b1011;
    assign _2733 = _2711[3:0];
    assign _2735 = _2733 == _2734;
    assign _2737 = _2735 ? _2716 : _2736;
    assign _2731 = _395[103:96];
    assign _2729 = 4'b1100;
    assign _2728 = _2711[3:0];
    assign _2730 = _2728 == _2729;
    assign _2732 = _2730 ? _2716 : _2731;
    assign _2726 = _395[111:104];
    assign _2724 = 4'b1101;
    assign _2723 = _2711[3:0];
    assign _2725 = _2723 == _2724;
    assign _2727 = _2725 ? _2716 : _2726;
    assign _2721 = _395[119:112];
    assign _2719 = 4'b1110;
    assign _2718 = _2711[3:0];
    assign _2720 = _2718 == _2719;
    assign _2722 = _2720 ? _2716 : _2721;
    assign _1913 = _1909 ? _1799 : _1912;
    assign _17 = _1913;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1912 <= _1824;
        else
            _1912 <= _17;
    end
    assign _1940 = _1936 ? _1912 : _1939;
    assign _18 = _1940;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1939 <= _1824;
        else
            _1939 <= _18;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2336 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _20 = _2336;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pkt_wd1 <= _1824;
        else
            f_pkt_wd1 <= _20;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2701 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2701;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pkt_wd0 <= _1824;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_2300)
        0:
            _2716 = f_pkt_wd0;
        1:
            _2716 = f_pkt_wd1;
        2:
            _2716 = _1939;
        default:
            _2716 = _1939;
        endcase
    end
    assign _2715 = _395[127:120];
    assign _2713 = 4'b1111;
    assign _2712 = _2711[3:0];
    assign _2714 = _2712 == _2713;
    assign _2717 = _2714 ? _2716 : _2715;
    assign _2793 = { _2717,
                     _2722,
                     _2727,
                     _2732,
                     _2737,
                     _2742,
                     _2747,
                     _2752,
                     _2757,
                     _2762,
                     _2767,
                     _2772,
                     _2777,
                     _2782,
                     _2787,
                     _2792 };
    assign _2794 = f_store_we ? _1903 : _2793;
    assign _2795 = f_store_we | f_rmw_go;
    assign _2849 = f_pkt_g0 | f_pkt_g1;
    assign _2860 = _2849 | f_pkt_gh;
    assign _2796 = f_fetch_rd | f_sweeping;
    assign _2861 = _2796 | _2860;
    assign _2876 = _2861 | _2875;
    assign _2904 = f_pf_n[1:0];
    assign _2903 = f_beat_r[1:0];
    assign _2905 = _606 ? _2904 : _2903;
    assign f_beat = { gnd,
                      _2905 };
    assign _2907 = f_beat[1:0];
    assign _2908 = { _604,
                     _2907 };
    assign _2901 = f_sw_cnt[11:4];
    assign _2883 = _1880[11:4];
    assign _2884 = _2882 ? _2883 : _2879;
    assign _2885 = _1900 ? _2884 : _2879;
    assign _26 = _2885;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2879 <= _1824;
        else
            _2879 <= _26;
    end
    assign _2894 = f_pf_n[1:0];
    assign _2895 = { f_pf_loc,
                     _2894 };
    assign _2893 = _2892[11:4];
    assign _2896 = _2875 ? _2895 : _2893;
    assign _2897 = f_store_we ? _2879 : _2896;
    assign _2902 = f_sweeping ? _2901 : _2897;
    assign _2909 = f_fetch_rd ? _2908 : _2902;
    assign _3043 = _2915 & _3042;
    assign _3044 = ~ _3043;
    assign _3045 = f_poe & _3044;
    assign _3046 = ~ _2915;
    assign _3047 = _3042 & _3046;
    assign _3098 = { _3091,
                     _3094,
                     _3097 };
    assign _3064 = { _3057,
                     _3059,
                     _3060,
                     _3063 };
    assign _3050 = _604[5:4];
    assign _3054 = { _3050,
                     _3053 };
    assign _3049 = _604[3:0];
    assign _3048 = _1733[5:4];
    always @* begin
        case (_3048)
        0:
            _3099 = _3049;
        1:
            _3099 = _3054;
        2:
            _3099 = _3064;
        default:
            _3099 = _3098;
        endcase
    end
    assign _8794 = ~ _134;
    assign _8793 = ~ _135;
    assign _8795 = { _408,
                     _145,
                     _143,
                     _136,
                     _8793,
                     _8794,
                     _133,
                     _132 };
    assign _3160 = _3136 ? _3159 : _3139;
    assign _34 = _3160;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3139 <= _1824;
        else
            _3139 <= _34;
    end
    assign _35 = _3139;
    assign _8788 = _6756 ? _1824 : _35;
    assign _3375 = 5'b11111;
    assign _3376 = _36 == _3375;
    assign _3377 = _3164 & _3376;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3378 <= _1824;
        else
            if (_3377)
                _3378 <= _286;
    end
    assign _3369 = 5'b11110;
    assign _3370 = _36 == _3369;
    assign _3371 = _3164 & _3370;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3372 <= _1824;
        else
            if (_3371)
                _3372 <= _286;
    end
    assign _3363 = 5'b11101;
    assign _3364 = _36 == _3363;
    assign _3365 = _3164 & _3364;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3366 <= _1824;
        else
            if (_3365)
                _3366 <= _286;
    end
    assign _3357 = 5'b11100;
    assign _3358 = _36 == _3357;
    assign _3359 = _3164 & _3358;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3360 <= _1824;
        else
            if (_3359)
                _3360 <= _286;
    end
    assign _3351 = 5'b11011;
    assign _3352 = _36 == _3351;
    assign _3353 = _3164 & _3352;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3354 <= _1824;
        else
            if (_3353)
                _3354 <= _286;
    end
    assign _3345 = 5'b11010;
    assign _3346 = _36 == _3345;
    assign _3347 = _3164 & _3346;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3348 <= _1824;
        else
            if (_3347)
                _3348 <= _286;
    end
    assign _3339 = 5'b11001;
    assign _3340 = _36 == _3339;
    assign _3341 = _3164 & _3340;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3342 <= _1824;
        else
            if (_3341)
                _3342 <= _286;
    end
    assign _3333 = 5'b11000;
    assign _3334 = _36 == _3333;
    assign _3335 = _3164 & _3334;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3336 <= _1824;
        else
            if (_3335)
                _3336 <= _286;
    end
    assign _3327 = 5'b10111;
    assign _3328 = _36 == _3327;
    assign _3329 = _3164 & _3328;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3330 <= _1824;
        else
            if (_3329)
                _3330 <= _286;
    end
    assign _3321 = 5'b10110;
    assign _3322 = _36 == _3321;
    assign _3323 = _3164 & _3322;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3324 <= _1824;
        else
            if (_3323)
                _3324 <= _286;
    end
    assign _3315 = 5'b10101;
    assign _3316 = _36 == _3315;
    assign _3317 = _3164 & _3316;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3318 <= _1824;
        else
            if (_3317)
                _3318 <= _286;
    end
    assign _3309 = 5'b10100;
    assign _3310 = _36 == _3309;
    assign _3311 = _3164 & _3310;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3312 <= _1824;
        else
            if (_3311)
                _3312 <= _286;
    end
    assign _3303 = 5'b10011;
    assign _3304 = _36 == _3303;
    assign _3305 = _3164 & _3304;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3306 <= _1824;
        else
            if (_3305)
                _3306 <= _286;
    end
    assign _3297 = 5'b10010;
    assign _3298 = _36 == _3297;
    assign _3299 = _3164 & _3298;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3300 <= _1824;
        else
            if (_3299)
                _3300 <= _286;
    end
    assign _3291 = 5'b10001;
    assign _3292 = _36 == _3291;
    assign _3293 = _3164 & _3292;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3294 <= _1824;
        else
            if (_3293)
                _3294 <= _286;
    end
    assign _3285 = 5'b10000;
    assign _3286 = _36 == _3285;
    assign _3287 = _3164 & _3286;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3288 <= _1824;
        else
            if (_3287)
                _3288 <= _286;
    end
    assign _3279 = 5'b01111;
    assign _3280 = _36 == _3279;
    assign _3281 = _3164 & _3280;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3282 <= _1824;
        else
            if (_3281)
                _3282 <= _286;
    end
    assign _3273 = 5'b01110;
    assign _3274 = _36 == _3273;
    assign _3275 = _3164 & _3274;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3276 <= _1824;
        else
            if (_3275)
                _3276 <= _286;
    end
    assign _3267 = 5'b01101;
    assign _3268 = _36 == _3267;
    assign _3269 = _3164 & _3268;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3270 <= _1824;
        else
            if (_3269)
                _3270 <= _286;
    end
    assign _3261 = 5'b01100;
    assign _3262 = _36 == _3261;
    assign _3263 = _3164 & _3262;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3264 <= _1824;
        else
            if (_3263)
                _3264 <= _286;
    end
    assign _3255 = 5'b01011;
    assign _3256 = _36 == _3255;
    assign _3257 = _3164 & _3256;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3258 <= _1824;
        else
            if (_3257)
                _3258 <= _286;
    end
    assign _3249 = 5'b01010;
    assign _3250 = _36 == _3249;
    assign _3251 = _3164 & _3250;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3252 <= _1824;
        else
            if (_3251)
                _3252 <= _286;
    end
    assign _3243 = 5'b01001;
    assign _3244 = _36 == _3243;
    assign _3245 = _3164 & _3244;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3246 <= _1824;
        else
            if (_3245)
                _3246 <= _286;
    end
    assign _3237 = 5'b01000;
    assign _3238 = _36 == _3237;
    assign _3239 = _3164 & _3238;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3240 <= _1824;
        else
            if (_3239)
                _3240 <= _286;
    end
    assign _3231 = 5'b00111;
    assign _3232 = _36 == _3231;
    assign _3233 = _3164 & _3232;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3234 <= _1824;
        else
            if (_3233)
                _3234 <= _286;
    end
    assign _3225 = 5'b00110;
    assign _3226 = _36 == _3225;
    assign _3227 = _3164 & _3226;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3228 <= _1824;
        else
            if (_3227)
                _3228 <= _286;
    end
    assign _3219 = 5'b00101;
    assign _3220 = _36 == _3219;
    assign _3221 = _3164 & _3220;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3222 <= _1824;
        else
            if (_3221)
                _3222 <= _286;
    end
    assign _3213 = 5'b00100;
    assign _3214 = _36 == _3213;
    assign _3215 = _3164 & _3214;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3216 <= _1824;
        else
            if (_3215)
                _3216 <= _286;
    end
    assign _3207 = 5'b00011;
    assign _3208 = _36 == _3207;
    assign _3209 = _3164 & _3208;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3210 <= _1824;
        else
            if (_3209)
                _3210 <= _286;
    end
    assign _3201 = 5'b00010;
    assign _3202 = _36 == _3201;
    assign _3203 = _3164 & _3202;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3204 <= _1824;
        else
            if (_3203)
                _3204 <= _286;
    end
    assign _3195 = 5'b00001;
    assign _3196 = _36 == _3195;
    assign _3197 = _3164 & _3196;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3198 <= _1824;
        else
            if (_3197)
                _3198 <= _286;
    end
    assign _3189 = 5'b00000;
    assign _3171 = f_rx_rc[4:0];
    assign _3172 = _3170 + _3171;
    assign _3166 = _36 + _3195;
    assign _3167 = _3164 ? _3166 : _36;
    assign _3173 = _284 ? _3172 : _3167;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3176 <= _3189;
        else
            _3176 <= _3173;
    end
    assign _36 = _3176;
    assign _3190 = _36 == _3189;
    assign _3191 = _3164 & _3190;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3192 <= _1824;
        else
            if (_3191)
                _3192 <= _286;
    end
    assign _3185 = _3170 + _3195;
    assign _3186 = _3183 ? _3185 : _3170;
    assign _37 = _3186;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3170 <= _3189;
        else
            _3170 <= _37;
    end
    always @* begin
        case (_3170)
        0:
            _3379 = _3192;
        1:
            _3379 = _3198;
        2:
            _3379 = _3204;
        3:
            _3379 = _3210;
        4:
            _3379 = _3216;
        5:
            _3379 = _3222;
        6:
            _3379 = _3228;
        7:
            _3379 = _3234;
        8:
            _3379 = _3240;
        9:
            _3379 = _3246;
        10:
            _3379 = _3252;
        11:
            _3379 = _3258;
        12:
            _3379 = _3264;
        13:
            _3379 = _3270;
        14:
            _3379 = _3276;
        15:
            _3379 = _3282;
        16:
            _3379 = _3288;
        17:
            _3379 = _3294;
        18:
            _3379 = _3300;
        19:
            _3379 = _3306;
        20:
            _3379 = _3312;
        21:
            _3379 = _3318;
        22:
            _3379 = _3324;
        23:
            _3379 = _3330;
        24:
            _3379 = _3336;
        25:
            _3379 = _3342;
        26:
            _3379 = _3348;
        27:
            _3379 = _3354;
        28:
            _3379 = _3360;
        29:
            _3379 = _3366;
        30:
            _3379 = _3372;
        default:
            _3379 = _3378;
        endcase
    end
    assign _38 = _3379;
    assign _8785 = _135 ? _1824 : _38;
    assign _8779 = _41[47:40];
    assign _8778 = _41[39:32];
    assign _8777 = _41[31:24];
    assign _8776 = _41[23:16];
    assign _8775 = _41[15:8];
    assign _3445 = 3'b111;
    assign _3446 = _3386 == _3445;
    assign _3447 = _3383 & _3446;
    assign _3444 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3448 <= _3444;
        else
            if (_3447)
                _3448 <= _73;
    end
    assign _3439 = 3'b110;
    assign _3440 = _3386 == _3439;
    assign _3441 = _3383 & _3440;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3442 <= _3444;
        else
            if (_3441)
                _3442 <= _73;
    end
    assign _3433 = 3'b101;
    assign _3434 = _3386 == _3433;
    assign _3435 = _3383 & _3434;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3436 <= _3444;
        else
            if (_3435)
                _3436 <= _73;
    end
    assign _3427 = 3'b100;
    assign _3428 = _3386 == _3427;
    assign _3429 = _3383 & _3428;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3430 <= _3444;
        else
            if (_3429)
                _3430 <= _73;
    end
    assign _3421 = 3'b011;
    assign _3422 = _3386 == _3421;
    assign _3423 = _3383 & _3422;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3424 <= _3444;
        else
            if (_3423)
                _3424 <= _73;
    end
    assign _3415 = 3'b010;
    assign _3416 = _3386 == _3415;
    assign _3417 = _3383 & _3416;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3418 <= _3444;
        else
            if (_3417)
                _3418 <= _73;
    end
    assign _3409 = 3'b001;
    assign _3410 = _3386 == _3409;
    assign _3411 = _3383 & _3410;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3412 <= _3444;
        else
            if (_3411)
                _3412 <= _73;
    end
    assign _3388 = _3386 + _3409;
    assign _3389 = _3383 ? _3388 : _3386;
    assign _39 = _3389;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3386 <= _1595;
        else
            _3386 <= _39;
    end
    assign _3404 = _3386 == _1595;
    assign _3405 = _3383 & _3404;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3406 <= _3444;
        else
            if (_3405)
                _3406 <= _73;
    end
    assign _3399 = _3397 + _3409;
    assign _3400 = _3394 ? _3399 : _3397;
    assign _40 = _3400;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3397 <= _1595;
        else
            _3397 <= _40;
    end
    always @* begin
        case (_3397)
        0:
            _3449 = _3406;
        1:
            _3449 = _3412;
        2:
            _3449 = _3418;
        3:
            _3449 = _3424;
        4:
            _3449 = _3430;
        5:
            _3449 = _3436;
        6:
            _3449 = _3442;
        default:
            _3449 = _3448;
        endcase
    end
    assign _41 = _3449;
    assign _8774 = _41[7:0];
    assign _8773 = _1880[2:0];
    always @* begin
        case (_8773)
        0:
            _8780 = _8774;
        1:
            _8780 = _8775;
        2:
            _8780 = _8776;
        3:
            _8780 = _8777;
        4:
            _8780 = _8778;
        default:
            _8780 = _8779;
        endcase
    end
    assign _8782 = _134 ? _1824 : _8780;
    assign _8771 = _44[31:24];
    assign _8770 = _44[23:16];
    assign _8769 = _44[15:8];
    assign _43 = ram_cov_rdata;
    assign _3450 = ~ f_sweeping;
    assign _3451 = _434 & _3450;
    assign _3453 = _3451 ? _43 : _1788;
    assign _44 = _3453;
    assign _8768 = _44[7:0];
    assign _8767 = _1880[1:0];
    always @* begin
        case (_8767)
        0:
            _8772 = _8768;
        1:
            _8772 = _8769;
        2:
            _8772 = _8770;
        default:
            _8772 = _8771;
        endcase
    end
    assign _3736 = f_poe == _1824;
    assign _3737 = ~ _3736;
    assign _3734 = _1095 == _1815;
    assign _3738 = _3734 & _3737;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3728 <= _1824;
        else
            _3728 <= _2915;
    end
    assign _3719 = _2915 & _50;
    assign _3720 = ~ _3719;
    assign _3506 = _620[23:16];
    assign _3505 = _580[23:16];
    assign _3507 = _606 ? _3506 : _3505;
    assign _3503 = _1166[86:79];
    assign _3502 = _1160[86:79];
    assign _3501 = _1154[86:79];
    assign _3500 = _499[86:79];
    always @* begin
        case (f_winner)
        0:
            _3504 = _3500;
        1:
            _3504 = _3501;
        2:
            _3504 = _3502;
        default:
            _3504 = _3503;
        endcase
    end
    assign _3508 = f_entry_now ? _3507 : _3504;
    assign _3509 = _3508 & f_a_mask;
    assign _3498 = ~ f_a_mask;
    assign _3499 = f_poe & _3498;
    assign _3510 = _3499 | _3509;
    assign _3560 = _3510 | _3559;
    assign _3561 = _3488 ? _3560 : f_poe;
    assign _3563 = _3479 ? _1824 : _3561;
    assign _3565 = _3476 ? _1824 : _3563;
    assign _45 = _3565;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_poe <= _1824;
        else
            f_poe <= _45;
    end
    assign _3721 = f_poe & _3720;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3724 <= _1824;
        else
            _3724 <= _3721;
    end
    assign _3714 = ~ _2915;
    always @* begin
        case (_3031)
        0:
            _3040 = f_lane0_ck;
        1:
            _3040 = f_lane1_ck;
        default:
            _3040 = _3032;
        endcase
    end
    assign _3038 = f_lane1_out & _3032;
    assign _3037 = ~ f_lane1_out;
    assign _3035 = ~ f_lane0_out;
    assign _3036 = _3035 & _3032;
    assign _3034 = f_lane0_out & _3032;
    assign _3033 = ~ f_lane0_out;
    assign _3032 = f_pout[0:0];
    assign _3031 = _2929[2:0];
    always @* begin
        case (_3031)
        0:
            _3039 = _3032;
        1:
            _3039 = f_lane0_out;
        2:
            _3039 = _3033;
        3:
            _3039 = _3034;
        4:
            _3039 = _3036;
        5:
            _3039 = f_lane1_out;
        6:
            _3039 = _3037;
        default:
            _3039 = _3038;
        endcase
    end
    assign _3030 = _2918[0:0];
    assign _3041 = _3030 ? _3040 : _3039;
    always @* begin
        case (_3019)
        0:
            _3028 = f_lane0_ck;
        1:
            _3028 = f_lane1_ck;
        default:
            _3028 = _3020;
        endcase
    end
    assign _3026 = f_lane1_out & _3020;
    assign _3025 = ~ f_lane1_out;
    assign _3023 = ~ f_lane0_out;
    assign _3024 = _3023 & _3020;
    assign _3022 = f_lane0_out & _3020;
    assign _3021 = ~ f_lane0_out;
    assign _3020 = f_pout[1:1];
    assign _3019 = _2929[5:3];
    always @* begin
        case (_3019)
        0:
            _3027 = _3020;
        1:
            _3027 = f_lane0_out;
        2:
            _3027 = _3021;
        3:
            _3027 = _3022;
        4:
            _3027 = _3024;
        5:
            _3027 = f_lane1_out;
        6:
            _3027 = _3025;
        default:
            _3027 = _3026;
        endcase
    end
    assign _3018 = _2918[1:1];
    assign _3029 = _3018 ? _3028 : _3027;
    always @* begin
        case (_3007)
        0:
            _3016 = f_lane0_ck;
        1:
            _3016 = f_lane1_ck;
        default:
            _3016 = _3008;
        endcase
    end
    assign _3014 = f_lane1_out & _3008;
    assign _3013 = ~ f_lane1_out;
    assign _3011 = ~ f_lane0_out;
    assign _3012 = _3011 & _3008;
    assign _3010 = f_lane0_out & _3008;
    assign _3009 = ~ f_lane0_out;
    assign _3008 = f_pout[2:2];
    assign _3007 = _2929[8:6];
    always @* begin
        case (_3007)
        0:
            _3015 = _3008;
        1:
            _3015 = f_lane0_out;
        2:
            _3015 = _3009;
        3:
            _3015 = _3010;
        4:
            _3015 = _3012;
        5:
            _3015 = f_lane1_out;
        6:
            _3015 = _3013;
        default:
            _3015 = _3014;
        endcase
    end
    assign _3006 = _2918[2:2];
    assign _3017 = _3006 ? _3016 : _3015;
    always @* begin
        case (_2995)
        0:
            _3004 = f_lane0_ck;
        1:
            _3004 = f_lane1_ck;
        default:
            _3004 = _2996;
        endcase
    end
    assign _3002 = f_lane1_out & _2996;
    assign _3001 = ~ f_lane1_out;
    assign _2999 = ~ f_lane0_out;
    assign _3000 = _2999 & _2996;
    assign _2998 = f_lane0_out & _2996;
    assign _2997 = ~ f_lane0_out;
    assign _2996 = f_pout[3:3];
    assign _2995 = _2929[11:9];
    always @* begin
        case (_2995)
        0:
            _3003 = _2996;
        1:
            _3003 = f_lane0_out;
        2:
            _3003 = _2997;
        3:
            _3003 = _2998;
        4:
            _3003 = _3000;
        5:
            _3003 = f_lane1_out;
        6:
            _3003 = _3001;
        default:
            _3003 = _3002;
        endcase
    end
    assign _2994 = _2918[3:3];
    assign _3005 = _2994 ? _3004 : _3003;
    always @* begin
        case (_2983)
        0:
            _2992 = f_lane0_ck;
        1:
            _2992 = f_lane1_ck;
        default:
            _2992 = _2984;
        endcase
    end
    assign _2990 = f_lane1_out & _2984;
    assign _2989 = ~ f_lane1_out;
    assign _2987 = ~ f_lane0_out;
    assign _2988 = _2987 & _2984;
    assign _2986 = f_lane0_out & _2984;
    assign _2985 = ~ f_lane0_out;
    assign _2984 = f_pout[4:4];
    assign _2983 = _2929[14:12];
    always @* begin
        case (_2983)
        0:
            _2991 = _2984;
        1:
            _2991 = f_lane0_out;
        2:
            _2991 = _2985;
        3:
            _2991 = _2986;
        4:
            _2991 = _2988;
        5:
            _2991 = f_lane1_out;
        6:
            _2991 = _2989;
        default:
            _2991 = _2990;
        endcase
    end
    assign _2982 = _2918[4:4];
    assign _2993 = _2982 ? _2992 : _2991;
    always @* begin
        case (_2971)
        0:
            _2980 = f_lane0_ck;
        1:
            _2980 = f_lane1_ck;
        default:
            _2980 = _2972;
        endcase
    end
    assign _2978 = f_lane1_out & _2972;
    assign _2977 = ~ f_lane1_out;
    assign _2975 = ~ f_lane0_out;
    assign _2976 = _2975 & _2972;
    assign _2974 = f_lane0_out & _2972;
    assign _2973 = ~ f_lane0_out;
    assign _2972 = f_pout[5:5];
    assign _2971 = _2929[17:15];
    always @* begin
        case (_2971)
        0:
            _2979 = _2972;
        1:
            _2979 = f_lane0_out;
        2:
            _2979 = _2973;
        3:
            _2979 = _2974;
        4:
            _2979 = _2976;
        5:
            _2979 = f_lane1_out;
        6:
            _2979 = _2977;
        default:
            _2979 = _2978;
        endcase
    end
    assign _2970 = _2918[5:5];
    assign _2981 = _2970 ? _2980 : _2979;
    always @* begin
        case (_2959)
        0:
            _2968 = f_lane0_ck;
        1:
            _2968 = f_lane1_ck;
        default:
            _2968 = _2960;
        endcase
    end
    assign _2966 = f_lane1_out & _2960;
    assign _2965 = ~ f_lane1_out;
    assign _2963 = ~ f_lane0_out;
    assign _2964 = _2963 & _2960;
    assign _2962 = f_lane0_out & _2960;
    assign _2961 = ~ f_lane0_out;
    assign _2960 = f_pout[6:6];
    assign _2959 = _2929[20:18];
    always @* begin
        case (_2959)
        0:
            _2967 = _2960;
        1:
            _2967 = f_lane0_out;
        2:
            _2967 = _2961;
        3:
            _2967 = _2962;
        4:
            _2967 = _2964;
        5:
            _2967 = f_lane1_out;
        6:
            _2967 = _2965;
        default:
            _2967 = _2966;
        endcase
    end
    assign _2958 = _2918[6:6];
    assign _2969 = _2958 ? _2968 : _2967;
    assign _3605 = _2251 & _3602;
    assign _3602 = _1954[2:2];
    assign _3603 = ~ _3602;
    assign _3604 = f_strobe1 ? _3603 : _2954;
    assign _3606 = _3593 ? _3605 : _3604;
    assign _3608 = _3587 ? _1587 : _3606;
    assign _46 = _3608;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2954 <= _1587;
        else
            _2954 <= _46;
    end
    assign _2951 = _1954[1:1];
    assign f_lane1_ck = _2951 ^ _2954;
    assign _3648 = _2641 & _3645;
    assign _3645 = _2350[2:2];
    assign _3646 = ~ _3645;
    assign _3647 = f_strobe0 ? _3646 : _2949;
    assign _3649 = _3636 ? _3648 : _3647;
    assign _3651 = _3630 ? _1587 : _3649;
    assign _47 = _3651;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2949 <= _1587;
        else
            _2949 <= _47;
    end
    assign _2946 = _2350[1:1];
    assign f_lane0_ck = _2946 ^ _2949;
    always @* begin
        case (_2930)
        0:
            _2956 = f_lane0_ck;
        1:
            _2956 = f_lane1_ck;
        default:
            _2956 = _2934;
        endcase
    end
    assign _2944 = f_lane1_out & _2934;
    assign _2943 = ~ f_lane1_out;
    assign _2939 = ~ f_lane0_out;
    assign _2940 = _2939 & _2934;
    assign _2938 = f_lane0_out & _2934;
    assign _2937 = ~ f_lane0_out;
    assign _3678 = _3677[3:0];
    assign _3680 = { _3678,
                     _2789 };
    assign _3675 = 2'b00;
    assign _3674 = _3673[5:0];
    assign _3676 = { _3674,
                     _3675 };
    assign _3670 = f_tx_sr[6:0];
    assign _3672 = { _3670,
                     _1587 };
    assign _3669 = f_w_tx_pin[0:0];
    assign _3673 = _3669 ? _3672 : f_tx_sr;
    assign _3668 = f_w_tx_pin[1:1];
    assign _3677 = _3668 ? _3676 : _3673;
    assign _3667 = f_w_tx_pin[2:2];
    assign _3681 = _3667 ? _3680 : _3677;
    assign _3682 = _3681 & _3559;
    assign _3555 = _3554[3:0];
    assign _3557 = { _3555,
                     _2789 };
    assign _3551 = _3550[5:0];
    assign _3553 = { _3551,
                     _3675 };
    assign _3547 = _3546[6:0];
    assign _3549 = { _3547,
                     _1587 };
    assign _3544 = 8'b00001111;
    assign _3543 = 8'b00000011;
    assign _3542 = 8'b00000001;
    always @* begin
        case (_3541)
        0:
            _3546 = _3542;
        1:
            _3546 = _3543;
        2:
            _3546 = _3544;
        default:
            _3546 = _1822;
        endcase
    end
    assign _3526 = f_w_tx_pin[0:0];
    assign _3550 = _3526 ? _3549 : _3546;
    assign _3525 = f_w_tx_pin[1:1];
    assign _3554 = _3525 ? _3553 : _3550;
    assign _3524 = f_w_tx_pin[2:2];
    assign _3558 = _3524 ? _3557 : _3554;
    assign _3511 = ~ f_entry_now;
    assign f_a_tx_en = _3511 & _3516;
    assign _3559 = f_a_tx_en ? _3558 : _1824;
    assign _3665 = ~ _3559;
    assign _3660 = _620[15:8];
    assign _3659 = _580[15:8];
    assign _3661 = _606 ? _3660 : _3659;
    assign _3657 = _1166[78:71];
    assign _3656 = _1160[78:71];
    assign _3655 = _1154[78:71];
    assign _3654 = _499[78:71];
    always @* begin
        case (f_winner)
        0:
            _3658 = _3654;
        1:
            _3658 = _3655;
        2:
            _3658 = _3656;
        default:
            _3658 = _3657;
        endcase
    end
    assign _3662 = f_entry_now ? _3661 : _3658;
    assign _3663 = _3662 & f_a_mask;
    assign _3495 = _620[7:0];
    assign _3494 = _580[7:0];
    assign _3496 = _606 ? _3495 : _3494;
    assign _3492 = _1166[70:63];
    assign _3491 = _1160[70:63];
    assign _3490 = _1154[70:63];
    assign _3489 = _499[70:63];
    always @* begin
        case (f_winner)
        0:
            _3493 = _3489;
        1:
            _3493 = _3490;
        2:
            _3493 = _3491;
        default:
            _3493 = _3492;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3496 : _3493;
    assign _3652 = ~ f_a_mask;
    assign _3653 = f_pout & _3652;
    assign _3664 = _3653 | _3663;
    assign _3666 = _3664 & _3665;
    assign _3683 = _3666 | _3682;
    assign _3486 = _1095 == _3675;
    assign f_drive = _3486 | _1097;
    assign _3488 = f_act_en & f_drive;
    assign _3684 = _3488 ? _3683 : f_pout;
    assign _3686 = _3476 ? _1824 : _3684;
    assign _48 = _3686;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pout <= _1824;
        else
            f_pout <= _48;
    end
    assign _2934 = f_pout[7:7];
    assign _2929 = { _2922,
                     _2925,
                     _2928 };
    assign _2930 = _2929[23:21];
    always @* begin
        case (_2930)
        0:
            _2945 = _2934;
        1:
            _2945 = f_lane0_out;
        2:
            _2945 = _2937;
        3:
            _2945 = _2938;
        4:
            _2945 = _2940;
        5:
            _2945 = f_lane1_out;
        6:
            _2945 = _2943;
        default:
            _2945 = _2944;
        endcase
    end
    assign _3691 = 6'b111110;
    assign _3690 = _1880[5:0];
    assign _3692 = _3690 == _3691;
    assign _3688 = _1783 == _1595;
    assign _3689 = _1782 & _3688;
    assign _3693 = _3689 & _3692;
    assign _3694 = _3693 ? _1799 : _2918;
    assign _49 = _3694;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2918 <= _1824;
        else
            _2918 <= _49;
    end
    assign _2919 = _2918[7:7];
    assign _2957 = _2919 ? _2956 : _2945;
    assign _3042 = { _2957,
                     _2969,
                     _2981,
                     _2993,
                     _3005,
                     _3017,
                     _3029,
                     _3041 };
    assign _50 = _3042;
    assign _3715 = _50 & _3714;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3718 <= _1824;
        else
            _3718 <= _3715;
    end
    assign _3725 = _3718 & _3724;
    assign _3729 = _3725 & _3728;
    assign _3731 = _3729 == _1824;
    assign _3732 = ~ _3731;
    assign _3711 = _3427 < f_beat_r;
    assign _3712 = f_in_fetch & _3711;
    assign _3708 = 2'b11;
    assign _3709 = _432 == _3708;
    assign _3713 = _3709 | _3712;
    assign _3705 = f_rx_used < f_rx_rc;
    assign _3703 = 6'b100000;
    assign _3704 = _3703 < f_rx_used;
    assign _3706 = _3704 | _3705;
    assign _3702 = _3703 < _317;
    assign _3707 = _3702 | _3706;
    assign f_trip_now = { _3707,
                          _3713,
                          _3732,
                          _3738 };
    assign _3740 = trip_r | f_trip_now;
    assign _3742 = _3697 ? _2789 : _3740;
    assign _51 = _3742;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            trip_r <= _2789;
        else
            trip_r <= _51;
    end
    assign _52 = trip_r;
    assign _3746 = 1'b1;
    assign _3747 = tr_full ? _3746 : _3745;
    assign _3748 = _477 ? _3747 : _3745;
    assign _3750 = _3476 ? _1587 : _3748;
    assign _53 = _3750;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3745 <= _1587;
        else
            _3745 <= _53;
    end
    assign _54 = _3745;
    assign _55 = tr_full;
    assign _8762 = { _55,
                     _54,
                     _3675,
                     _52 };
    assign _8760 = _75[31:24];
    assign _8759 = _75[23:16];
    assign _8758 = _75[15:8];
    assign _4398 = 32'b00000000010000000000000000000111;
    assign _4396 = _4392[31:31];
    assign _4399 = _4396 ? _4398 : _1788;
    assign _4388 = _4384[31:31];
    assign _4391 = _4388 ? _4398 : _1788;
    assign _4380 = _4376[31:31];
    assign _4383 = _4380 ? _4398 : _1788;
    assign _4372 = _4368[31:31];
    assign _4375 = _4372 ? _4398 : _1788;
    assign _4364 = _4360[31:31];
    assign _4367 = _4364 ? _4398 : _1788;
    assign _4356 = _4352[31:31];
    assign _4359 = _4356 ? _4398 : _1788;
    assign _4348 = _4344[31:31];
    assign _4351 = _4348 ? _4398 : _1788;
    assign _4340 = _4336[31:31];
    assign _4343 = _4340 ? _4398 : _1788;
    assign _4332 = _4328[31:31];
    assign _4335 = _4332 ? _4398 : _1788;
    assign _4324 = _4320[31:31];
    assign _4327 = _4324 ? _4398 : _1788;
    assign _4316 = _4312[31:31];
    assign _4319 = _4316 ? _4398 : _1788;
    assign _4308 = _4304[31:31];
    assign _4311 = _4308 ? _4398 : _1788;
    assign _4300 = _4296[31:31];
    assign _4303 = _4300 ? _4398 : _1788;
    assign _4292 = _4288[31:31];
    assign _4295 = _4292 ? _4398 : _1788;
    assign _4284 = _4280[31:31];
    assign _4287 = _4284 ? _4398 : _1788;
    assign _4276 = _4272[31:31];
    assign _4279 = _4276 ? _4398 : _1788;
    assign _4268 = _4264[31:31];
    assign _4271 = _4268 ? _4398 : _1788;
    assign _4260 = _4256[31:31];
    assign _4263 = _4260 ? _4398 : _1788;
    assign _4252 = _4248[31:31];
    assign _4255 = _4252 ? _4398 : _1788;
    assign _4244 = _4240[31:31];
    assign _4247 = _4244 ? _4398 : _1788;
    assign _4236 = _73[7:0];
    assign _4219 = _4109 - _4214;
    assign _3758 = 29'b00000000000000000000000000000;
    assign _3760 = 29'b00000000000000000000000000001;
    assign _3761 = ts_hi_m1_n - _3760;
    assign _3754 = ts_reg[2:0];
    assign _3756 = _3754 == _3445;
    assign _3762 = _3756 ? _3761 : ts_hi_m1_n;
    assign _56 = _3762;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            ts_hi_m1_n <= _3758;
        else
            ts_hi_m1_n <= _56;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4216 = ts_reg[31:3];
    assign _3780 = _3767 + _3409;
    assign _3776 = _3767 == _3445;
    assign _3777 = ~ _3776;
    assign _3774 = _1143[0:0];
    assign _3778 = _3774 & _3777;
    assign _3781 = _3778 ? _3780 : _3767;
    assign _3771 = _1143[0:0];
    assign _3772 = ~ _3771;
    assign _3769 = f_changed[0:0];
    assign _3768 = f_chg_now[0:0];
    assign _3770 = _3768 & _3769;
    assign _3773 = _3770 & _3772;
    assign _3783 = _3773 ? _3409 : _3781;
    assign _3764 = _432 == _1815;
    assign _3784 = _3764 ? _3783 : _3767;
    assign _57 = _3784;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3767 <= _1595;
        else
            _3767 <= _57;
    end
    assign _4207 = _1143[0:0];
    assign _4209 = _4207 ? _3767 : _1595;
    assign _3801 = _3788 + _3409;
    assign _3797 = _3788 == _3445;
    assign _3798 = ~ _3797;
    assign _3795 = _1143[1:1];
    assign _3799 = _3795 & _3798;
    assign _3802 = _3799 ? _3801 : _3788;
    assign _3792 = _1143[1:1];
    assign _3793 = ~ _3792;
    assign _3790 = f_changed[1:1];
    assign _3789 = f_chg_now[1:1];
    assign _3791 = _3789 & _3790;
    assign _3794 = _3791 & _3793;
    assign _3804 = _3794 ? _3409 : _3802;
    assign _3785 = _432 == _1815;
    assign _3805 = _3785 ? _3804 : _3788;
    assign _58 = _3805;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3788 <= _1595;
        else
            _3788 <= _58;
    end
    assign _4204 = _1143[1:1];
    assign _4206 = _4204 ? _3788 : _1595;
    assign _4210 = _4166 ? _4209 : _4206;
    assign _3822 = _3809 + _3409;
    assign _3818 = _3809 == _3445;
    assign _3819 = ~ _3818;
    assign _3816 = _1143[2:2];
    assign _3820 = _3816 & _3819;
    assign _3823 = _3820 ? _3822 : _3809;
    assign _3813 = _1143[2:2];
    assign _3814 = ~ _3813;
    assign _3811 = f_changed[2:2];
    assign _3810 = f_chg_now[2:2];
    assign _3812 = _3810 & _3811;
    assign _3815 = _3812 & _3814;
    assign _3825 = _3815 ? _3409 : _3823;
    assign _3806 = _432 == _1815;
    assign _3826 = _3806 ? _3825 : _3809;
    assign _59 = _3826;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3809 <= _1595;
        else
            _3809 <= _59;
    end
    assign _4200 = _1143[2:2];
    assign _4202 = _4200 ? _3809 : _1595;
    assign _3843 = _3830 + _3409;
    assign _3839 = _3830 == _3445;
    assign _3840 = ~ _3839;
    assign _3837 = _1143[3:3];
    assign _3841 = _3837 & _3840;
    assign _3844 = _3841 ? _3843 : _3830;
    assign _3834 = _1143[3:3];
    assign _3835 = ~ _3834;
    assign _3832 = f_changed[3:3];
    assign _3831 = f_chg_now[3:3];
    assign _3833 = _3831 & _3832;
    assign _3836 = _3833 & _3835;
    assign _3846 = _3836 ? _3409 : _3844;
    assign _3827 = _432 == _1815;
    assign _3847 = _3827 ? _3846 : _3830;
    assign _60 = _3847;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3830 <= _1595;
        else
            _3830 <= _60;
    end
    assign _4197 = _1143[3:3];
    assign _4199 = _4197 ? _3830 : _1595;
    assign _4203 = _4169 ? _4202 : _4199;
    assign _4211 = _4168 ? _4210 : _4203;
    assign _3864 = _3851 + _3409;
    assign _3860 = _3851 == _3445;
    assign _3861 = ~ _3860;
    assign _3858 = _1143[4:4];
    assign _3862 = _3858 & _3861;
    assign _3865 = _3862 ? _3864 : _3851;
    assign _3855 = _1143[4:4];
    assign _3856 = ~ _3855;
    assign _3853 = f_changed[4:4];
    assign _3852 = f_chg_now[4:4];
    assign _3854 = _3852 & _3853;
    assign _3857 = _3854 & _3856;
    assign _3867 = _3857 ? _3409 : _3865;
    assign _3848 = _432 == _1815;
    assign _3868 = _3848 ? _3867 : _3851;
    assign _61 = _3868;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3851 <= _1595;
        else
            _3851 <= _61;
    end
    assign _4192 = _1143[4:4];
    assign _4194 = _4192 ? _3851 : _1595;
    assign _3885 = _3872 + _3409;
    assign _3881 = _3872 == _3445;
    assign _3882 = ~ _3881;
    assign _3879 = _1143[5:5];
    assign _3883 = _3879 & _3882;
    assign _3886 = _3883 ? _3885 : _3872;
    assign _3876 = _1143[5:5];
    assign _3877 = ~ _3876;
    assign _3874 = f_changed[5:5];
    assign _3873 = f_chg_now[5:5];
    assign _3875 = _3873 & _3874;
    assign _3878 = _3875 & _3877;
    assign _3888 = _3878 ? _3409 : _3886;
    assign _3869 = _432 == _1815;
    assign _3889 = _3869 ? _3888 : _3872;
    assign _62 = _3889;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3872 <= _1595;
        else
            _3872 <= _62;
    end
    assign _4189 = _1143[5:5];
    assign _4191 = _4189 ? _3872 : _1595;
    assign _4195 = _4173 ? _4194 : _4191;
    assign _3906 = _3893 + _3409;
    assign _3902 = _3893 == _3445;
    assign _3903 = ~ _3902;
    assign _3900 = _1143[6:6];
    assign _3904 = _3900 & _3903;
    assign _3907 = _3904 ? _3906 : _3893;
    assign _3897 = _1143[6:6];
    assign _3898 = ~ _3897;
    assign _3895 = f_changed[6:6];
    assign _3894 = f_chg_now[6:6];
    assign _3896 = _3894 & _3895;
    assign _3899 = _3896 & _3898;
    assign _3909 = _3899 ? _3409 : _3907;
    assign _3890 = _432 == _1815;
    assign _3910 = _3890 ? _3909 : _3893;
    assign _63 = _3910;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3893 <= _1595;
        else
            _3893 <= _63;
    end
    assign _4185 = _1143[6:6];
    assign _4187 = _4185 ? _3893 : _1595;
    assign _3927 = _3914 + _3409;
    assign _3923 = _3914 == _3445;
    assign _3924 = ~ _3923;
    assign _3921 = _1143[7:7];
    assign _3925 = _3921 & _3924;
    assign _3928 = _3925 ? _3927 : _3914;
    assign _3918 = _1143[7:7];
    assign _3919 = ~ _3918;
    assign _3916 = f_changed[7:7];
    assign _3915 = f_chg_now[7:7];
    assign _3917 = _3915 & _3916;
    assign _3920 = _3917 & _3919;
    assign _3930 = _3920 ? _3409 : _3928;
    assign _3911 = _432 == _1815;
    assign _3931 = _3911 ? _3930 : _3914;
    assign _64 = _3931;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3914 <= _1595;
        else
            _3914 <= _64;
    end
    assign _4182 = _1143[7:7];
    assign _4184 = _4182 ? _3914 : _1595;
    assign _4188 = _4176 ? _4187 : _4184;
    assign _4196 = _4175 ? _4195 : _4188;
    assign _4212 = _4172 ? _4211 : _4196;
    assign _4177 = _1172[7:7];
    assign _4176 = _1172[6:6];
    assign _4178 = _4176 | _4177;
    assign _4174 = _1172[5:5];
    assign _4173 = _1172[4:4];
    assign _4175 = _4173 | _4174;
    assign _4179 = _4175 | _4178;
    assign _4170 = _1172[3:3];
    assign _4169 = _1172[2:2];
    assign _4171 = _4169 | _4170;
    assign _4167 = _1172[1:1];
    assign _4166 = _1172[0:0];
    assign _4168 = _4166 | _4167;
    assign _4172 = _4168 | _4171;
    assign _4180 = _4172 | _4179;
    assign _4213 = _4180 ? _4212 : _1595;
    assign _3950 = _3937 + _3409;
    assign _3946 = _3937 == _3445;
    assign _3947 = ~ _3946;
    assign _3944 = f_changed[0:0];
    assign _3948 = _3944 & _3947;
    assign _3951 = _3948 ? _3950 : _3937;
    assign _3941 = f_changed[0:0];
    assign _3942 = ~ _3941;
    assign _3940 = f_chg_now[0:0];
    assign _3943 = _3940 & _3942;
    assign _3953 = _3943 ? _3409 : _3951;
    assign _3934 = _432 == _1816;
    assign _3939 = _3934 ? _1595 : _3937;
    assign _3932 = _432 == _1815;
    assign _3954 = _3932 ? _3953 : _3939;
    assign _65 = _3954;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3937 <= _1595;
        else
            _3937 <= _65;
    end
    assign _4155 = f_watch[0:0];
    assign _4154 = f_changed[0:0];
    assign _4156 = _4154 & _4155;
    assign _4158 = _4156 ? _3937 : _1595;
    assign _3972 = _3959 + _3409;
    assign _3968 = _3959 == _3445;
    assign _3969 = ~ _3968;
    assign _3966 = f_changed[1:1];
    assign _3970 = _3966 & _3969;
    assign _3973 = _3970 ? _3972 : _3959;
    assign _3963 = f_changed[1:1];
    assign _3964 = ~ _3963;
    assign _3962 = f_chg_now[1:1];
    assign _3965 = _3962 & _3964;
    assign _3975 = _3965 ? _3409 : _3973;
    assign _3956 = _432 == _1816;
    assign _3961 = _3956 ? _1595 : _3959;
    assign _3955 = _432 == _1815;
    assign _3976 = _3955 ? _3975 : _3961;
    assign _66 = _3976;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3959 <= _1595;
        else
            _3959 <= _66;
    end
    assign _4150 = f_watch[1:1];
    assign _4149 = f_changed[1:1];
    assign _4151 = _4149 & _4150;
    assign _4153 = _4151 ? _3959 : _1595;
    assign _4159 = _4153 < _4158;
    assign _4160 = _4159 ? _4158 : _4153;
    assign _3994 = _3981 + _3409;
    assign _3990 = _3981 == _3445;
    assign _3991 = ~ _3990;
    assign _3988 = f_changed[2:2];
    assign _3992 = _3988 & _3991;
    assign _3995 = _3992 ? _3994 : _3981;
    assign _3985 = f_changed[2:2];
    assign _3986 = ~ _3985;
    assign _3984 = f_chg_now[2:2];
    assign _3987 = _3984 & _3986;
    assign _3997 = _3987 ? _3409 : _3995;
    assign _3978 = _432 == _1816;
    assign _3983 = _3978 ? _1595 : _3981;
    assign _3977 = _432 == _1815;
    assign _3998 = _3977 ? _3997 : _3983;
    assign _67 = _3998;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3981 <= _1595;
        else
            _3981 <= _67;
    end
    assign _4143 = f_watch[2:2];
    assign _4142 = f_changed[2:2];
    assign _4144 = _4142 & _4143;
    assign _4146 = _4144 ? _3981 : _1595;
    assign _4016 = _4003 + _3409;
    assign _4012 = _4003 == _3445;
    assign _4013 = ~ _4012;
    assign _4010 = f_changed[3:3];
    assign _4014 = _4010 & _4013;
    assign _4017 = _4014 ? _4016 : _4003;
    assign _4007 = f_changed[3:3];
    assign _4008 = ~ _4007;
    assign _4006 = f_chg_now[3:3];
    assign _4009 = _4006 & _4008;
    assign _4019 = _4009 ? _3409 : _4017;
    assign _4000 = _432 == _1816;
    assign _4005 = _4000 ? _1595 : _4003;
    assign _3999 = _432 == _1815;
    assign _4020 = _3999 ? _4019 : _4005;
    assign _68 = _4020;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4003 <= _1595;
        else
            _4003 <= _68;
    end
    assign _4138 = f_watch[3:3];
    assign _4137 = f_changed[3:3];
    assign _4139 = _4137 & _4138;
    assign _4141 = _4139 ? _4003 : _1595;
    assign _4147 = _4141 < _4146;
    assign _4148 = _4147 ? _4146 : _4141;
    assign _4161 = _4148 < _4160;
    assign _4162 = _4161 ? _4160 : _4148;
    assign _4038 = _4025 + _3409;
    assign _4034 = _4025 == _3445;
    assign _4035 = ~ _4034;
    assign _4032 = f_changed[4:4];
    assign _4036 = _4032 & _4035;
    assign _4039 = _4036 ? _4038 : _4025;
    assign _4029 = f_changed[4:4];
    assign _4030 = ~ _4029;
    assign _4028 = f_chg_now[4:4];
    assign _4031 = _4028 & _4030;
    assign _4041 = _4031 ? _3409 : _4039;
    assign _4022 = _432 == _1816;
    assign _4027 = _4022 ? _1595 : _4025;
    assign _4021 = _432 == _1815;
    assign _4042 = _4021 ? _4041 : _4027;
    assign _69 = _4042;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4025 <= _1595;
        else
            _4025 <= _69;
    end
    assign _4129 = f_watch[4:4];
    assign _4128 = f_changed[4:4];
    assign _4130 = _4128 & _4129;
    assign _4132 = _4130 ? _4025 : _1595;
    assign _4060 = _4047 + _3409;
    assign _4056 = _4047 == _3445;
    assign _4057 = ~ _4056;
    assign _4054 = f_changed[5:5];
    assign _4058 = _4054 & _4057;
    assign _4061 = _4058 ? _4060 : _4047;
    assign _4051 = f_changed[5:5];
    assign _4052 = ~ _4051;
    assign _4050 = f_chg_now[5:5];
    assign _4053 = _4050 & _4052;
    assign _4063 = _4053 ? _3409 : _4061;
    assign _4044 = _432 == _1816;
    assign _4049 = _4044 ? _1595 : _4047;
    assign _4043 = _432 == _1815;
    assign _4064 = _4043 ? _4063 : _4049;
    assign _70 = _4064;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4047 <= _1595;
        else
            _4047 <= _70;
    end
    assign _4124 = f_watch[5:5];
    assign _4123 = f_changed[5:5];
    assign _4125 = _4123 & _4124;
    assign _4127 = _4125 ? _4047 : _1595;
    assign _4133 = _4127 < _4132;
    assign _4134 = _4133 ? _4132 : _4127;
    assign _4082 = _4069 + _3409;
    assign _4078 = _4069 == _3445;
    assign _4079 = ~ _4078;
    assign _4076 = f_changed[6:6];
    assign _4080 = _4076 & _4079;
    assign _4083 = _4080 ? _4082 : _4069;
    assign _4073 = f_changed[6:6];
    assign _4074 = ~ _4073;
    assign _4072 = f_chg_now[6:6];
    assign _4075 = _4072 & _4074;
    assign _4085 = _4075 ? _3409 : _4083;
    assign _4066 = _432 == _1816;
    assign _4071 = _4066 ? _1595 : _4069;
    assign _4065 = _432 == _1815;
    assign _4086 = _4065 ? _4085 : _4071;
    assign _71 = _4086;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4069 <= _1595;
        else
            _4069 <= _71;
    end
    assign _4117 = f_watch[6:6];
    assign _4116 = f_changed[6:6];
    assign _4118 = _4116 & _4117;
    assign _4120 = _4118 ? _4069 : _1595;
    assign _4104 = _4091 + _3409;
    assign _4100 = _4091 == _3445;
    assign _4101 = ~ _4100;
    assign _4098 = f_changed[7:7];
    assign _4102 = _4098 & _4101;
    assign _4105 = _4102 ? _4104 : _4091;
    assign _4095 = f_changed[7:7];
    assign _4096 = ~ _4095;
    assign _4094 = f_chg_now[7:7];
    assign _4097 = _4094 & _4096;
    assign _4107 = _4097 ? _3409 : _4105;
    assign _4088 = _432 == _1816;
    assign _4093 = _4088 ? _1595 : _4091;
    assign _4087 = _432 == _1815;
    assign _4108 = _4087 ? _4107 : _4093;
    assign _72 = _4108;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4091 <= _1595;
        else
            _4091 <= _72;
    end
    assign _4112 = f_watch[7:7];
    assign _4111 = f_changed[7:7];
    assign _4113 = _4111 & _4112;
    assign _4115 = _4113 ? _4091 : _1595;
    assign _4121 = _4115 < _4120;
    assign _4122 = _4121 ? _4120 : _4115;
    assign _4135 = _4122 < _4134;
    assign _4136 = _4135 ? _4134 : _4122;
    assign _4163 = _4136 < _4162;
    assign _4164 = _4163 ? _4162 : _4136;
    assign _4165 = f_unexp_now ? _4164 : _1595;
    assign _4214 = f_amb_now ? _4213 : _4165;
    assign _4109 = ts_reg[2:0];
    assign _4215 = _4109 < _4214;
    assign _4218 = _4215 ? ts_hi_m1 : _4216;
    assign _4220 = { _4218,
                     _4219 };
    assign _4221 = { _4220,
                     _604,
                     _3088,
                     f_pins_s };
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4224 <= _3444;
        else
            _4224 <= _4221;
    end
    assign _73 = _4224;
    assign _4235 = _73[15:10];
    assign _4233 = { _3057,
                     _3057 };
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3053 <= _3675;
        else
            _3053 <= f_winner;
    end
    assign _4234 = _3053 & _4233;
    assign _3086 = { _3078,
                     f_unexp_now };
    assign _3088 = f_amb_now ? _3675 : _3086;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3091 <= _3675;
        else
            _3091 <= _3088;
    end
    assign _4237 = { _3057,
                     _3104,
                     _3091,
                     _4234,
                     _4235,
                     _4236 };
    assign _4239 = { _4237,
                     _1831 };
    assign _4240 = _4232 ^ _4239;
    assign _4241 = _4240[30:0];
    assign _4243 = { _4241,
                     _1587 };
    assign _4248 = _4243 ^ _4247;
    assign _4249 = _4248[30:0];
    assign _4251 = { _4249,
                     _1587 };
    assign _4256 = _4251 ^ _4255;
    assign _4257 = _4256[30:0];
    assign _4259 = { _4257,
                     _1587 };
    assign _4264 = _4259 ^ _4263;
    assign _4265 = _4264[30:0];
    assign _4267 = { _4265,
                     _1587 };
    assign _4272 = _4267 ^ _4271;
    assign _4273 = _4272[30:0];
    assign _4275 = { _4273,
                     _1587 };
    assign _4280 = _4275 ^ _4279;
    assign _4281 = _4280[30:0];
    assign _4283 = { _4281,
                     _1587 };
    assign _4288 = _4283 ^ _4287;
    assign _4289 = _4288[30:0];
    assign _4291 = { _4289,
                     _1587 };
    assign _4296 = _4291 ^ _4295;
    assign _4297 = _4296[30:0];
    assign _4299 = { _4297,
                     _1587 };
    assign _4304 = _4299 ^ _4303;
    assign _4305 = _4304[30:0];
    assign _4307 = { _4305,
                     _1587 };
    assign _4312 = _4307 ^ _4311;
    assign _4313 = _4312[30:0];
    assign _4315 = { _4313,
                     _1587 };
    assign _4320 = _4315 ^ _4319;
    assign _4321 = _4320[30:0];
    assign _4323 = { _4321,
                     _1587 };
    assign _4328 = _4323 ^ _4327;
    assign _4329 = _4328[30:0];
    assign _4331 = { _4329,
                     _1587 };
    assign _4336 = _4331 ^ _4335;
    assign _4337 = _4336[30:0];
    assign _4339 = { _4337,
                     _1587 };
    assign _4344 = _4339 ^ _4343;
    assign _4345 = _4344[30:0];
    assign _4347 = { _4345,
                     _1587 };
    assign _4352 = _4347 ^ _4351;
    assign _4353 = _4352[30:0];
    assign _4355 = { _4353,
                     _1587 };
    assign _4360 = _4355 ^ _4359;
    assign _4361 = _4360[30:0];
    assign _4363 = { _4361,
                     _1587 };
    assign _4368 = _4363 ^ _4367;
    assign _4369 = _4368[30:0];
    assign _4371 = { _4369,
                     _1587 };
    assign _4376 = _4371 ^ _4375;
    assign _4377 = _4376[30:0];
    assign _4379 = { _4377,
                     _1587 };
    assign _4384 = _4379 ^ _4383;
    assign _4385 = _4384[30:0];
    assign _4387 = { _4385,
                     _1587 };
    assign _4392 = _4387 ^ _4391;
    assign _4393 = _4392[30:0];
    assign _4395 = { _4393,
                     _1587 };
    assign _4400 = _4395 ^ _4399;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3104 <= _1587;
        else
            _3104 <= f_viol_now;
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3057 <= _1587;
        else
            _3057 <= _1730;
    end
    assign _4229 = _3057 | _3104;
    assign _4401 = _4229 ? _4400 : _4232;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4227 <= _1587;
        else
            _4227 <= _3476;
    end
    assign _4228 = _3476 | _4227;
    assign _4403 = _4228 ? _1788 : _4401;
    assign _74 = _4403;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4232 <= _1788;
        else
            _4232 <= _74;
    end
    assign _75 = _4232;
    assign _8757 = _75[7:0];
    assign _8756 = _1880[2:0];
    always @* begin
        case (_8756)
        0:
            _8763 = _8757;
        1:
            _8763 = _8758;
        2:
            _8763 = _8759;
        3:
            _8763 = _8760;
        4:
            _8763 = _8762;
        5:
            _8763 = _1084;
        6:
            _8763 = _2918;
        default:
            _8763 = _1029;
        endcase
    end
    assign _8754 = { _1595,
                     _5941 };
    assign _8752 = { _1595,
                     _5944 };
    assign _8750 = { _1595,
                     _5947 };
    assign _8748 = { _1595,
                     _5950 };
    assign _8746 = { _1595,
                     _5953 };
    assign _8744 = { _1595,
                     _5956 };
    assign _8742 = { _1595,
                     _5959 };
    assign _8740 = { _1595,
                     _5962 };
    assign _8738 = _1880[2:0];
    always @* begin
        case (_8738)
        0:
            _8755 = _8740;
        1:
            _8755 = _8742;
        2:
            _8755 = _8744;
        3:
            _8755 = _8746;
        4:
            _8755 = _8748;
        5:
            _8755 = _8750;
        6:
            _8755 = _8752;
        default:
            _8755 = _8754;
        endcase
    end
    assign _8737 = _1880[3:3];
    assign _8764 = _8737 ? _8763 : _8755;
    assign _76 = _1874;
    assign _8734 = { _1595,
                     _6000 };
    assign _8732 = _77[15:8];
    assign _77 = _4406;
    assign _8731 = _77[7:0];
    assign _78 = _964;
    assign _8729 = _79[23:20];
    assign _8730 = { _2789,
                     _8729 };
    assign _8727 = _79[19:12];
    assign _8725 = _79[11:8];
    assign _8726 = { _2789,
                     _8725 };
    assign _4407 = { _2308,
                     _2673 };
    assign _79 = _4407;
    assign _8723 = _79[7:0];
    assign _8722 = _86[39:32];
    assign _8721 = _86[31:24];
    assign _8720 = _86[23:16];
    assign _8719 = _86[15:8];
    assign _4440 = _4434 + _3542;
    assign _4436 = _4434 == _1822;
    assign _4437 = ~ _4436;
    assign _4428 = ~ g_rx_push_0;
    assign _4425 = _2649 == _1595;
    assign _4426 = ~ _4425;
    assign _4422 = _2341 | _1038;
    assign _4419 = ~ _2612;
    assign _4420 = _3629 & _4419;
    assign _4421 = _4420 & _2345;
    assign _4423 = _4421 & _4422;
    assign _4427 = _4423 & _4426;
    assign _4429 = _4427 & _4428;
    assign _4418 = _4413 & _4417;
    assign _4430 = _4418 | _4429;
    assign _4431 = _4430 | _127;
    assign _4438 = _4431 & _4437;
    assign _4441 = _4438 ? _4440 : _4434;
    assign _4443 = _4410 ? _1824 : _4441;
    assign _80 = _4443;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4434 <= _1824;
        else
            _4434 <= _80;
    end
    assign _4479 = _4473 + _3542;
    assign _4475 = _4473 == _1822;
    assign _4476 = ~ _4475;
    assign _4467 = ~ g_rx_push;
    assign _4464 = _2259 == _1595;
    assign _4465 = ~ _4464;
    assign _4461 = _1945 | _1052;
    assign _4458 = ~ _2222;
    assign _4459 = _3586 & _4458;
    assign _4460 = _4459 & _1949;
    assign _4462 = _4460 & _4461;
    assign _4466 = _4462 & _4465;
    assign _4468 = _4466 & _4467;
    assign _4417 = _4414 ? _4416 : _978;
    assign _4456 = _4453 & _4417;
    assign _4457 = _4455 | _4456;
    assign _4469 = _4457 | _4468;
    assign _4470 = _4469 | _126;
    assign _4477 = _4470 & _4476;
    assign _4480 = _4477 ? _4479 : _4473;
    assign _4482 = _4410 ? _1824 : _4480;
    assign _81 = _4482;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4473 <= _1824;
        else
            _4473 <= _81;
    end
    assign _4525 = _4519 + _3542;
    assign _4521 = _4519 == _1822;
    assign _4522 = ~ _4521;
    assign _4515 = _4512 & _978;
    assign _4516 = _4514 | _4515;
    assign _4523 = _4516 & _4522;
    assign _4526 = _4523 ? _4525 : _4519;
    assign _4528 = _4410 ? _1824 : _4526;
    assign _82 = _4528;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4519 <= _1824;
        else
            _4519 <= _82;
    end
    assign _4538 = _4532 + _3542;
    assign _4534 = _4532 == _1822;
    assign _4535 = ~ _4534;
    assign _4536 = _4529 & _4535;
    assign _4539 = _4536 ? _4538 : _4532;
    assign _4541 = _4410 ? _1824 : _4539;
    assign _83 = _4541;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4532 <= _1824;
        else
            _4532 <= _83;
    end
    assign _4574 = _4568 + _3542;
    assign _4570 = _4568 == _1822;
    assign _4571 = ~ _4570;
    assign _4565 = _4561 | _4564;
    assign _4572 = _4565 & _4571;
    assign _4575 = _4572 ? _4574 : _4568;
    assign _4555 = _1799[5:5];
    assign _4554 = _4552 == _2789;
    assign _4556 = _4554 ? _4555 : _1587;
    assign _4557 = _4550 ? _4556 : _1587;
    assign _84 = _4557;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4410 <= _1587;
        else
            _4410 <= _84;
    end
    assign _4577 = _4410 ? _1824 : _4575;
    assign _85 = _4577;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4568 <= _1824;
        else
            _4568 <= _85;
    end
    assign _4578 = { _4568,
                     _4532,
                     _4519,
                     _4473,
                     _4434 };
    assign _86 = _4578;
    assign _8718 = _86[7:0];
    assign _8717 = _1880[3:0];
    always @* begin
        case (_8717)
        0:
            _8735 = _8718;
        1:
            _8735 = _8719;
        2:
            _8735 = _8720;
        3:
            _8735 = _8721;
        4:
            _8735 = _8722;
        5:
            _8735 = _8723;
        6:
            _8735 = _8726;
        7:
            _8735 = _8727;
        8:
            _8735 = _8730;
        9:
            _8735 = _78;
        10:
            _8735 = _8731;
        11:
            _8735 = _8732;
        12:
            _8735 = _8734;
        13:
            _8735 = _474;
        14:
            _8735 = _454;
        default:
            _8735 = _76;
        endcase
    end
    assign _8714 = { _3189,
                     _1067 };
    assign _87 = _1926;
    assign _8712 = { gnd,
                     _87 };
    assign _8711 = { _1595,
                     _3119 };
    assign _8708 = _3107[4:0];
    assign _8706 = _3107[5:5];
    assign _8709 = { _8706,
                     _3675,
                     _8708 };
    assign _8705 = 8'b01000000;
    assign _8704 = 8'b00100000;
    assign _8703 = 8'b00100100;
    assign _8702 = 8'b00000010;
    assign _4611 = _2243 & _4610;
    assign _4616 = _4611 & _4615;
    assign _4600 = _2633 & _4599;
    assign _4605 = _4600 & _4604;
    assign _4617 = _4605 | _4616;
    assign _4593 = f_act_en & _4592;
    assign _4594 = _4593 & f_tx_empty;
    assign _4618 = _4594 | _4617;
    assign _4623 = _4618 ? _3746 : _4621;
    assign _4625 = _3697 ? _1587 : _4623;
    assign _88 = _4625;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4621 <= _1587;
        else
            _4621 <= _88;
    end
    assign _89 = _4621;
    assign _4626 = f_act_en & _4592;
    assign _4642 = _4626 & _4641;
    assign _4647 = _4642 ? _3746 : _4645;
    assign _4649 = _3697 ? _1587 : _4647;
    assign _90 = _4649;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4645 <= _1587;
        else
            _4645 <= _90;
    end
    assign _91 = _4645;
    assign _92 = f_sweeping;
    assign _93 = f_image_valid;
    assign _8701 = { _93,
                     _92,
                     _91,
                     _89,
                     _2789 };
    assign _4658 = _1880[3:0];
    assign _4660 = _4658 == _2779;
    assign _4661 = _4660 ? _1799 : _2922;
    assign _4662 = _4657 ? _4661 : _2922;
    assign _94 = _4662;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2922 <= _1824;
        else
            _2922 <= _94;
    end
    assign _4663 = _1880[3:0];
    assign _4665 = _4663 == _2784;
    assign _4666 = _4665 ? _1799 : _2925;
    assign _4667 = _4657 ? _4666 : _2925;
    assign _95 = _4667;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2925 <= _1824;
        else
            _2925 <= _95;
    end
    assign _4668 = _1880[3:0];
    assign _4670 = _4668 == _2789;
    assign _4671 = _4670 ? _1799 : _2928;
    assign _4672 = _4657 ? _4671 : _2928;
    assign _96 = _4672;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2928 <= _1824;
        else
            _2928 <= _96;
    end
    assign _8699 = _1880[3:0];
    always @* begin
        case (_8699)
        0:
            _8715 = _2928;
        1:
            _8715 = _2925;
        2:
            _8715 = _2922;
        3:
            _8715 = _8701;
        4:
            _8715 = _8702;
        5:
            _8715 = _8703;
        6:
            _8715 = _8704;
        7:
            _8715 = _8705;
        8:
            _8715 = _8363;
        9:
            _8715 = _8371;
        10:
            _8715 = _8379;
        11:
            _8715 = _8387;
        12:
            _8715 = _8709;
        13:
            _8715 = _8711;
        14:
            _8715 = _8712;
        default:
            _8715 = _8714;
        endcase
    end
    assign _8697 = _99[15:8];
    assign _4708 = _4706 ? _3409 : _4679;
    assign _4678 = f_lane0_out ? _3427 : _3415;
    assign _4679 = _3622 ? _4678 : _4675;
    assign _4709 = _2552 ? _4708 : _4679;
    assign _4711 = _3625 ? _1595 : _4709;
    assign _4713 = _3629 ? _1595 : _4711;
    assign _97 = _4713;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4675 <= _1595;
        else
            _4675 <= _97;
    end
    assign _4756 = { _1038,
                     _1041,
                     _1044,
                     _1047,
                     gnd,
                     _4675 };
    assign _4749 = _4747 ? _3409 : _4720;
    assign _4719 = f_lane1_out ? _3427 : _3415;
    assign _4720 = _3579 ? _4719 : _4716;
    assign _4750 = _2162 ? _4749 : _4720;
    assign _4752 = _3582 ? _1595 : _4750;
    assign _4754 = _3586 ? _1595 : _4752;
    assign _98 = _4754;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4716 <= _1595;
        else
            _4716 <= _98;
    end
    assign _4755 = { _1052,
                     _1055,
                     _1074,
                     _1081,
                     gnd,
                     _4716 };
    assign _4757 = { _4755,
                     _4756 };
    assign _99 = _4757;
    assign _8696 = _99[7:0];
    assign _8695 = _4763[23:16];
    assign _8694 = _4763[15:8];
    assign _4774 = _102[31:8];
    assign _4770 = _1880[3:0];
    assign _4772 = _4770 == _2749;
    assign _4768 = _1783 == _1595;
    assign _4766 = _1775 & _1780;
    assign _4769 = _4766 & _4768;
    assign _4773 = _4769 & _4772;
    assign _4775 = _4773 ? _4774 : _4763;
    assign _4776 = _4765 ? _4775 : _4763;
    assign _4777 = _4760 ? _4776 : _4763;
    assign _100 = _4777;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4763 <= _479;
        else
            _4763 <= _100;
    end
    assign _8693 = _4763[7:0];
    assign _4778 = 32'b00000000000000000000000000000001;
    assign _4779 = ts_reg + _4778;
    assign _101 = _4779;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            ts_reg <= _1788;
        else
            ts_reg <= _101;
    end
    assign _102 = ts_reg;
    assign _8692 = _102[7:0];
    assign _103 = _604;
    assign _8691 = { _3675,
                     _103 };
    assign _4858 = _4854 ? _4846 : _4857;
    assign _4860 = _3697 ? _1595 : _4858;
    assign _104 = _4860;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4857 <= _1595;
        else
            _4857 <= _104;
    end
    assign _105 = _4857;
    assign _4853 = ~ _4852;
    assign _4843 = _4785 ? _3409 : _3415;
    assign _4840 = _4812 ? _3421 : _3427;
    assign _4844 = _4804 ? _4843 : _4840;
    assign _4836 = _4824 ? _3433 : _3439;
    assign _4837 = _4829 ? _4836 : _3445;
    assign _4845 = _4820 ? _4844 : _4837;
    assign _4828 = _4827 & _4414;
    assign _4821 = _2291 | _1852;
    assign _4822 = _4821 | _4793;
    assign _4823 = _4822 | _1916;
    assign _4824 = f_sweeping & _4823;
    assign _4829 = _4824 | _4828;
    assign _4830 = _4829 | _1932;
    assign _4814 = _3473 & _1734;
    assign _4815 = ~ _4814;
    assign _4813 = f_image_valid & _3471;
    assign _4816 = _4813 & _4815;
    assign _4817 = ~ _4816;
    assign _4818 = _3456 & _4817;
    assign _4810 = _4807[1:1];
    assign _4811 = _4810 & _2832;
    assign _4868 = _1880[5:5];
    assign _4870 = _4868 == _1587;
    assign _4872 = _4870 ? _1815 : _3675;
    assign _4865 = _1880[5:5];
    assign _4867 = _4865 == _3746;
    assign _4874 = _4867 ? _1816 : _4872;
    assign _4875 = _4863 ? _4874 : _3675;
    assign _106 = _4875;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4807 <= _3675;
        else
            _4807 <= _106;
    end
    assign _4808 = _4807[0:0];
    assign _4809 = _4808 & _2806;
    assign _4812 = _4809 | _4811;
    assign _4819 = _4812 | _4818;
    assign _107 = _477;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tw_v <= _1587;
        else
            f_tw_v <= _107;
    end
    assign _4801 = _1852 | _4793;
    assign _4802 = _4801 & f_tw_v;
    assign _108 = _1740;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1808 <= _1587;
        else
            _1808 <= _108;
    end
    assign _4798 = _1740 | _1808;
    assign _4797 = _1852 & _434;
    assign _4799 = _4797 & _4798;
    assign _4795 = ~ _434;
    assign _4792 = _1783 == _3415;
    assign _4787 = _1767 == _1595;
    assign _4788 = _4760 & _4787;
    assign _4789 = _4788 & _1775;
    assign _4790 = _4789 & _1780;
    assign _4793 = _4790 & _4792;
    assign _1881 = _1880[1:0];
    assign _1883 = _1881 == _3708;
    assign _4878 = _1883 ? _3746 : _1587;
    assign _1785 = _1783 == _3415;
    assign _1786 = _1782 & _1785;
    assign _4879 = _1786 ? _4878 : _1587;
    assign _109 = _4879;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1852 <= _1587;
        else
            _1852 <= _109;
    end
    assign _4794 = _1852 | _4793;
    assign _4796 = _4794 & _4795;
    assign _4800 = _4796 | _4799;
    assign _4803 = _4800 | _4802;
    assign _4784 = ~ _434;
    assign _4783 = _2291 | _4782;
    assign _4785 = _4783 & _4784;
    assign _4804 = _4785 | _4803;
    assign _4820 = _4804 | _4819;
    assign _4831 = _4820 | _4830;
    assign _4846 = _4831 ? _4845 : _1595;
    assign _4848 = _4846 == _1595;
    assign _4849 = ~ _4848;
    assign _4854 = _4849 & _4853;
    assign _4886 = _4854 ? _3746 : _4852;
    assign _4882 = _1799[3:3];
    assign _4881 = _4552 == _2789;
    assign _4883 = _4881 ? _4882 : _1587;
    assign _4884 = _4550 ? _4883 : _1587;
    assign _110 = _4884;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3697 <= _1587;
        else
            _3697 <= _110;
    end
    assign _4888 = _3697 ? _1587 : _4886;
    assign _111 = _4888;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4852 <= _1587;
        else
            _4852 <= _111;
    end
    assign _112 = _4852;
    assign _113 = f_tx_empty;
    assign _4563 = ~ _475;
    assign _4890 = _1874 + _3542;
    assign _4891 = _477 ? _4890 : _1874;
    assign _4893 = _3476 ? _1824 : _4891;
    assign _114 = _4893;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1874 <= _1824;
        else
            _1874 <= _114;
    end
    assign _4900 = _1874 == _1822;
    assign _4902 = _4900 ? _3746 : tr_full;
    assign _475 = _474[6:6];
    assign _471 = ~ tr_full;
    assign _476 = _471 | _475;
    assign _464 = 24'b111111111111111111111111;
    assign _4896 = 24'b000000000000000000000001;
    assign _4895 = f_tr_gap + _4896;
    assign _4897 = _467 ? _4896 : _4895;
    assign _4898 = _436 ? _4897 : f_tr_gap;
    assign _115 = _4898;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tr_gap <= _479;
        else
            f_tr_gap <= _115;
    end
    assign _465 = f_tr_gap == _464;
    assign _460 = f_tr_first | _459;
    assign _466 = _460 | _465;
    assign _467 = _436 & _466;
    assign _477 = _467 & _476;
    assign _4903 = _477 ? _4902 : tr_full;
    assign _4905 = _3476 ? _1587 : _4903;
    assign _116 = _4905;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            tr_full <= _1587;
        else
            tr_full <= _116;
    end
    assign _4914 = _1880[3:0];
    assign _4916 = _4914 == _2719;
    assign _4911 = _1880[4:4];
    assign _4912 = ~ _4911;
    assign _4909 = _1880[5:5];
    assign _4907 = _1783 == _1595;
    assign _4908 = _1782 & _4907;
    assign _4910 = _4908 & _4909;
    assign _4913 = _4910 & _4912;
    assign _4917 = _4913 & _4916;
    assign _4918 = _4917 ? _1799 : _454;
    assign _117 = _4918;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _454 <= _1822;
        else
            _454 <= _117;
    end
    assign _455 = f_chg_now & _454;
    assign _457 = _455 == _1824;
    assign _458 = ~ _457;
    assign _4920 = _436 ? _1587 : f_tr_first;
    assign _4922 = _3476 ? _3746 : _4920;
    assign _118 = _4922;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tr_first <= _1587;
        else
            f_tr_first <= _118;
    end
    assign _440 = ~ f_tr_first;
    assign _435 = ~ _434;
    assign _436 = f_tr_on & _435;
    assign _441 = _436 & _440;
    assign _459 = _441 & _458;
    assign _4562 = _459 & tr_full;
    assign _4564 = _4562 & _4563;
    assign _119 = _1742;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1745 <= _1824;
        else
            _1745 <= _119;
    end
    assign _1742 = { _604,
                     f_winner };
    assign _4559 = _1742 == _1745;
    assign _4560 = ~ _4559;
    assign _4923 = ~ _1740;
    assign _4924 = _1737 & _4923;
    assign _120 = _4924;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1740 <= _1587;
        else
            _1740 <= _120;
    end
    assign _4925 = _3476 ? _3473 : f_tr_on;
    assign _121 = _4925;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tr_on <= _1587;
        else
            f_tr_on <= _121;
    end
    assign _1736 = ~ f_tr_on;
    assign _1735 = _1730 & _1734;
    assign _1737 = _1735 & _1736;
    assign _4558 = _1737 & _1740;
    assign _4561 = _4558 & _4560;
    assign _4926 = _4561 | _4564;
    assign _4928 = _4926 ? _3746 : _3097;
    assign _4930 = _3476 ? _1587 : _4928;
    assign _122 = _4930;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3097 <= _1587;
        else
            _3097 <= _122;
    end
    assign _123 = _3097;
    assign _4529 = _283 & _3381;
    assign _4935 = _4529 ? _3746 : _4933;
    assign _4937 = _3476 ? _1587 : _4935;
    assign _124 = _4937;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4933 <= _1587;
        else
            _4933 <= _124;
    end
    assign _125 = _4933;
    assign _4938 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4938;
    assign _126 = f_pkt_drop1;
    assign _4940 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4940;
    assign _127 = f_pkt_drop0;
    assign _4947 = _127 | _126;
    assign _4945 = _316 & _4416;
    assign _4513 = ~ _4512;
    assign _4506 = f_eng_wait & f_eng_push;
    assign _4514 = _4506 & _4513;
    assign _4454 = ~ _4453;
    assign _4450 = _4446 & _4449;
    assign _4455 = _4450 & _4454;
    assign _4942 = _4455 | _4514;
    assign _128 = _4942;
    assign _4943 = f_rx_push & _978;
    assign _4944 = _4943 | _128;
    assign _4946 = _4944 | _4945;
    assign _4948 = _4946 | _4947;
    assign _4950 = _4948 ? _3746 : _3094;
    assign _4952 = _3476 ? _1587 : _4950;
    assign _129 = _4952;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3094 <= _1587;
        else
            _3094 <= _129;
    end
    assign _130 = _3094;
    assign _8689 = { _130,
                     _125,
                     _123,
                     _113,
                     _112,
                     _105 };
    assign _4954 = _4552 == _2769;
    assign _4955 = _4954 ? _1799 : _2915;
    assign _4956 = _4550 ? _4955 : _2915;
    assign _131 = _4956;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2915 <= _1824;
        else
            _2915 <= _131;
    end
    assign _8688 = { _3675,
                     _3468 };
    assign _8686 = { _3675,
                     _3463 };
    assign _132 = f_in_fetch;
    assign _133 = _4416;
    assign _134 = _3126;
    assign _8683 = ~ _134;
    assign _135 = _3181;
    assign _8682 = ~ _135;
    assign _3058 = _580[60:60];
    assign _3059 = f_in_eval & _3058;
    assign _136 = _3059;
    assign _4966 = _620[61:61];
    assign _4965 = _580[61:61];
    assign _4967 = _606 ? _4966 : _4965;
    assign _4968 = f_entry_now & _4967;
    assign _4970 = _4968 ? _3746 : _3132;
    assign _4959 = _1799[2:2];
    assign _4958 = _4552 == _2789;
    assign _4960 = _4958 ? _4959 : _1587;
    assign _4961 = _4550 ? _4960 : _1587;
    assign _137 = _4961;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4964 <= _1587;
        else
            _4964 <= _137;
    end
    assign _4972 = _4964 ? _1587 : _4970;
    assign _4974 = _3476 ? _1587 : _4972;
    assign _138 = _4974;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3132 <= _1587;
        else
            _3132 <= _138;
    end
    assign _4991 = _140 + _2784;
    assign _4989 = _140 - _2784;
    assign _4992 = _3383 ? _4991 : _4989;
    assign _3393 = ~ _3126;
    assign _4980 = _1880[2:0];
    assign _4982 = _4980 == _3433;
    assign _4978 = _1783 == _3421;
    assign _4979 = _4976 & _4978;
    assign _4983 = _4979 & _4982;
    assign _4986 = _4983 ? _3746 : _1587;
    assign _139 = _4986;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3392 <= _1587;
        else
            _3392 <= _139;
    end
    assign _3394 = _3392 & _3393;
    assign _3381 = _140 == _2749;
    assign _3382 = ~ _3381;
    assign _3383 = _283 & _3382;
    assign _4987 = _3383 ^ _3394;
    assign _4993 = _4987 ? _4992 : _140;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4996 <= _2789;
        else
            _4996 <= _4993;
    end
    assign _140 = _4996;
    assign _3126 = _140 == _2789;
    assign _3127 = ~ _3126;
    assign _5000 = _1799[4:0];
    assign _4997 = _1880[3:0];
    assign _4999 = _4997 == _2724;
    assign _5001 = _4999 ? _5000 : _3119;
    assign _5002 = _4657 ? _5001 : _3119;
    assign _141 = _5002;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3119 <= _3189;
        else
            _3119 <= _141;
    end
    assign _3120 = { gnd,
                     _3119 };
    assign _3121 = _3120 < _317;
    assign _3122 = ~ _3121;
    assign _3116 = _3107[5:5];
    assign _3123 = _3116 & _3122;
    assign _3106 = 6'b000000;
    assign _5007 = _1799[4:0];
    assign _5006 = _1799[7:7];
    assign _5008 = { _5006,
                     _5007 };
    assign _5003 = _1880[3:0];
    assign _5005 = _5003 == _2729;
    assign _5009 = _5005 ? _5008 : _3107;
    assign _5010 = _4657 ? _5009 : _3107;
    assign _142 = _5010;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3107 <= _3106;
        else
            _3107 <= _142;
    end
    assign _3108 = _3107[4:0];
    assign _3110 = _3108 == _3189;
    assign _3112 = _3110 ? _3195 : _3108;
    assign _3113 = { gnd,
                     _3112 };
    assign _3114 = f_rx_rc < _3113;
    assign _3115 = ~ _3114;
    assign _3124 = _3115 | _3123;
    assign _3128 = _3124 | _3127;
    assign _3129 = _3128 | _3063;
    assign _3133 = _3129 | _3132;
    assign _143 = _3133;
    assign _5015 = f_policy == _3708;
    assign _5017 = _5015 ? _3746 : _3063;
    assign _5013 = f_policy == _3675;
    assign _5019 = _5013 ? _3746 : _5017;
    assign _5020 = f_viol_now ? _5019 : _3063;
    assign _5021 = _1730 ? _3063 : _5020;
    assign _5011 = _432 == _1816;
    assign _5022 = _5011 ? _5021 : _3063;
    assign _5024 = _3476 ? _1587 : _5022;
    assign _144 = _5024;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3063 <= _1587;
        else
            _3063 <= _144;
    end
    assign _145 = _3063;
    assign _8612 = f_entry_now ? _1816 : _432;
    assign _8608 = _8275 ? _1815 : _432;
    assign _8599 = f_policy == _3708;
    assign _8601 = _8599 ? _3675 : _432;
    assign _8598 = f_policy == _1816;
    assign _8603 = _8598 ? _1815 : _8601;
    assign _8597 = f_policy == _3675;
    assign _8605 = _8597 ? _3675 : _8603;
    assign _8606 = f_viol_now ? _8605 : _432;
    assign _1725 = f_chgmask3 & f_multi_eff;
    assign _1727 = _1725 == _1824;
    assign _1718 = _1673 == _1584;
    assign _1713 = 16'b0000000000000000;
    assign _1714 = _1673 == _1713;
    assign _1715 = _1714 & _1695;
    assign _1712 = _1635 == _1669;
    assign _1716 = _1712 | _1715;
    assign _1719 = _1634 ? _1718 : _1716;
    assign _1709 = _1124[3:0];
    assign _1711 = _1709 == _2789;
    assign _1720 = _1711 | _1719;
    assign _1707 = _1673 == _1584;
    assign _1703 = _1673 == _1713;
    assign _1704 = _1703 & _1695;
    assign _1701 = _1635 == _1669;
    assign _1705 = _1701 | _1704;
    assign _1708 = _1634 ? _1707 : _1705;
    assign _1699 = _1653 == _1584;
    assign _1694 = { _1602,
                     f_adjage3 };
    assign _1695 = _1632 < _1694;
    assign _1692 = _1653 == _1713;
    assign _1696 = _1692 & _1695;
    assign _1690 = _1635 == _1650;
    assign _1697 = _1690 | _1696;
    assign _1700 = _1634 ? _1699 : _1697;
    assign _1689 = _1166[104:103];
    always @* begin
        case (_1689)
        0:
            _1721 = vdd;
        1:
            _1721 = _1700;
        2:
            _1721 = _1708;
        default:
            _1721 = _1720;
        endcase
    end
    assign _1688 = ~ _1097;
    assign _1722 = _1688 | _1721;
    assign _1673 = _1166[57:42];
    assign _1675 = _1673 == _1584;
    assign _1668 = 17'b00000000000000000;
    assign _1663 = _1531[73:58];
    assign _1661 = _395[73:58];
    assign _1660 = _488[73:58];
    assign _1658 = f_beat_r == _3427;
    assign _1659 = f_in_fetch & _1658;
    assign _1662 = _1659 ? _1661 : _1660;
    assign _1664 = _548 ? _1663 : _1662;
    assign _1665 = { gnd,
                     _1664 };
    assign _1666 = _1665 + _1646;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1669 <= _1668;
        else
            _1669 <= _1666;
    end
    assign _1670 = _1669 < _1635;
    assign _1671 = ~ _1670;
    assign _1653 = _1166[41:26];
    assign _1655 = _1653 == _1713;
    assign _1645 = 14'b00000000000000;
    assign _1646 = { _1645,
                     _1571 };
    assign _1642 = _1531[57:42];
    assign _1640 = _395[57:42];
    assign _1639 = _488[57:42];
    assign _1637 = f_beat_r == _3427;
    assign _1638 = f_in_fetch & _1637;
    assign _1641 = _1638 ? _1640 : _1639;
    assign _1643 = _548 ? _1642 : _1641;
    assign _1644 = { gnd,
                     _1643 };
    assign _1647 = _1644 + _1646;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1650 <= _1668;
        else
            _1650 <= _1647;
    end
    assign _1635 = { gnd,
                     _1632 };
    assign _1651 = _1635 < _1650;
    assign _1652 = ~ _1651;
    assign _1656 = _1652 | _1655;
    assign _1672 = _1656 & _1671;
    assign _1577 = _1166[25:24];
    always @* begin
        case (_1577)
        0:
            _1632 = f_clk0;
        1:
            _1632 = _532;
        2:
            _1632 = _535;
        default:
            _1632 = _535;
        endcase
    end
    assign _1634 = _1632 == _1584;
    assign _1676 = _1634 ? _1675 : _1672;
    assign _1626 = f_changed_all & f_chgmask3;
    assign _1628 = _1626 == _1824;
    assign _1629 = ~ _1628;
    assign _1625 = f_chgmask3 == _1824;
    assign _1630 = _1625 | _1629;
    assign _1619 = _1166[7:0];
    assign _1617 = _1166[15:8];
    assign _1618 = f_pins_s ^ _1617;
    assign _1620 = _1618 & _1619;
    assign _1622 = _1620 == _1824;
    assign _1623 = f_valid3 & _1622;
    assign _1631 = _1623 & _1630;
    assign _1677 = _1631 & _1676;
    assign _1687 = _1677 & _1686;
    assign _1723 = _1687 & _1722;
    assign _1724 = f_in_eval & _1723;
    assign _1728 = _1724 & _1727;
    assign f_fire3 = _1728 & _1181;
    assign _1146 = f_chgmask0 & f_multi_eff;
    assign _1148 = _1146 == _1824;
    assign _1134 = _947 == _1584;
    assign _1130 = _947 == _1713;
    assign _1131 = _1130 & _1108;
    assign _1128 = _540 == _943;
    assign _1132 = _1128 | _1131;
    assign _1135 = _538 ? _1134 : _1132;
    assign _1125 = _1124[3:0];
    assign _1127 = _1125 == _2789;
    assign _1136 = _1127 | _1135;
    assign _1120 = _947 == _1584;
    assign _1116 = _947 == _1713;
    assign _1117 = _1116 & _1108;
    assign _1114 = _540 == _943;
    assign _1118 = _1114 | _1117;
    assign _1121 = _538 ? _1120 : _1118;
    assign _1112 = _927 == _1584;
    assign _1107 = { _1602,
                     f_adjage0 };
    assign _1108 = _536 < _1107;
    assign _1102 = _927 == _1713;
    assign _1109 = _1102 & _1108;
    assign _1100 = _540 == _924;
    assign _1110 = _1100 | _1109;
    assign _1113 = _538 ? _1112 : _1110;
    assign _1099 = _499[104:103];
    always @* begin
        case (_1099)
        0:
            _1137 = vdd;
        1:
            _1137 = _1113;
        2:
            _1137 = _1121;
        default:
            _1137 = _1136;
        endcase
    end
    assign _1098 = ~ _1097;
    assign _1138 = _1098 | _1137;
    assign _947 = _499[57:42];
    assign _949 = _947 == _1584;
    assign _937 = f_shadow0[121:106];
    assign _935 = _395[121:106];
    assign _934 = _497[121:106];
    assign _932 = f_beat_r == _3409;
    assign _933 = f_in_fetch & _932;
    assign _936 = _933 ? _935 : _934;
    assign _938 = _548 ? _937 : _936;
    assign _939 = { gnd,
                    _938 };
    assign _940 = _939 + _920;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _943 <= _1668;
        else
            _943 <= _940;
    end
    assign _944 = _943 < _540;
    assign _945 = ~ _944;
    assign _927 = _499[41:26];
    assign _929 = _927 == _1713;
    assign _920 = { _1645,
                    _919 };
    assign _558 = f_shadow0[105:90];
    assign _553 = _395[105:90];
    assign _552 = _497[105:90];
    assign _550 = f_beat_r == _3409;
    assign _551 = f_in_fetch & _550;
    assign _554 = _551 ? _553 : _552;
    assign _559 = _548 ? _558 : _554;
    assign _560 = { gnd,
                    _559 };
    assign _921 = _560 + _920;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _924 <= _1668;
        else
            _924 <= _921;
    end
    assign _540 = { gnd,
                    _536 };
    assign _925 = _540 < _924;
    assign _926 = ~ _925;
    assign _930 = _926 | _929;
    assign _946 = _930 & _945;
    assign _526 = _499[25:24];
    always @* begin
        case (_526)
        0:
            _536 = f_clk0;
        1:
            _536 = _532;
        2:
            _536 = _535;
        default:
            _536 = _535;
        endcase
    end
    assign _538 = _536 == _1584;
    assign _950 = _538 ? _949 : _946;
    assign _520 = f_changed_all & f_chgmask0;
    assign _522 = _520 == _1824;
    assign _523 = ~ _522;
    assign _510 = f_chgmask0 == _1824;
    assign _524 = _510 | _523;
    assign _503 = _499[7:0];
    assign _501 = _499[15:8];
    assign _502 = f_pins_s ^ _501;
    assign _504 = _502 & _503;
    assign _506 = _504 == _1824;
    assign _8325 = f_beat_r == _3427;
    assign _8326 = _8325 ? _395 : _488;
    assign _8317 = f_beat_r + _3409;
    assign _8319 = _606 ? _1595 : _8317;
    assign _8313 = _8275 ? _1595 : f_beat_r;
    assign _8308 = f_policy == _1816;
    assign _8310 = _8308 ? _1595 : f_beat_r;
    assign _3081 = f_changed_all & f_watch;
    assign _3083 = _3081 == _1824;
    assign _3084 = ~ _3083;
    assign _3079 = ~ _1730;
    assign _3080 = f_in_eval & _3079;
    assign f_unexp_now = _3080 & _3084;
    assign _5028 = ~ f_amb_now;
    assign _5029 = _3078 & _5028;
    assign _5031 = _5029 ? _3746 : _5027;
    assign _5032 = _1730 ? _5027 : _5031;
    assign _5027 = f_act_en ? _1587 : _3076;
    assign _5025 = _432 == _1816;
    assign _5033 = _5025 ? _5032 : _5027;
    assign _146 = _5033;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3076 <= _1587;
        else
            _3076 <= _146;
    end
    assign _3077 = ~ _3076;
    assign _8302 = { _1602,
                     _6176 };
    assign _8298 = _585 & f_tick;
    assign _8297 = 15'b000000000000000;
    assign _8299 = { _8297,
                     _8298 };
    assign _8294 = 16'b0000000000000001;
    assign _8295 = f_clk0 + _8294;
    assign _8291 = f_clk0 == _1584;
    assign _8292 = ~ _8291;
    assign _8293 = f_tick & _8292;
    assign _8296 = _8293 ? _8295 : f_clk0;
    assign _8288 = f_ent_rst[0:0];
    assign _8289 = f_pre_fix & _8288;
    assign _8300 = _8289 ? _8299 : _8296;
    assign _8286 = f_a_rst[0:0];
    assign _612 = f_pf_got == _3421;
    assign _616 = _612 & f_pf_infl;
    assign _610 = f_pf_got[2:2];
    assign _617 = _610 | _616;
    assign _605 = f_pf_loc == _604;
    assign _5082 = _5081 ? _5077 : f_pf_loc;
    assign _147 = _5082;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pf_loc <= _3106;
        else
            f_pf_loc <= _147;
    end
    assign _5074 = _5056 ? _5035 : _5039;
    assign _5073 = _5059 ? _5044 : _5049;
    assign _5075 = _5070 ? _5074 : _5073;
    assign _5071 = _5059 | _5061;
    assign _5070 = _5056 | _5057;
    assign _5072 = _5070 | _5071;
    assign _5076 = _5072 ? _5075 : _5049;
    assign _5067 = _5038 ? _5035 : _5039;
    assign _5066 = _5047 ? _5044 : _5049;
    assign _5068 = _5063 ? _5067 : _5066;
    assign _5064 = _5047 | _5052;
    assign _5063 = _5038 | _5042;
    assign _5065 = _5063 | _5064;
    assign _5069 = _5065 ? _5068 : _5049;
    assign _1681 = _1166[62:62];
    assign _1680 = _1678 == _2789;
    assign _1682 = _1680 & _1681;
    assign _1683 = _1682 & f_tx_last;
    assign _1684 = ~ _1683;
    assign _1678 = _1166[61:58];
    always @* begin
        case (_1678)
        0:
            _1685 = _1684;
        1:
            _1685 = _966;
        2:
            _1685 = _970;
        3:
            _1685 = _974;
        4:
            _1685 = f_tx_empty;
        5:
            _1685 = _978;
        6:
            _1685 = f_flag6;
        7:
            _1685 = f_match_a;
        8:
            _1685 = _1038;
        9:
            _1685 = _1041;
        10:
            _1685 = _1044;
        11:
            _1685 = _1047;
        12:
            _1685 = _1052;
        13:
            _1685 = f_flag13;
        14:
            _1685 = _1078;
        default:
            _1685 = f_flag15;
        endcase
    end
    assign _1686 = _1685 ^ _1681;
    assign _5061 = _5052 & _1686;
    assign _5059 = _5047 & _1468;
    assign _5057 = _5042 & _1302;
    assign _955 = _499[62:62];
    assign _954 = _952 == _2789;
    assign _956 = _954 & _955;
    assign _960 = _956 & f_tx_last;
    assign _961 = ~ _960;
    assign _952 = _499[61:58];
    always @* begin
        case (_952)
        0:
            _1090 = _961;
        1:
            _1090 = _966;
        2:
            _1090 = _970;
        3:
            _1090 = _974;
        4:
            _1090 = f_tx_empty;
        5:
            _1090 = _978;
        6:
            _1090 = f_flag6;
        7:
            _1090 = f_match_a;
        8:
            _1090 = _1038;
        9:
            _1090 = _1041;
        10:
            _1090 = _1044;
        11:
            _1090 = _1047;
        12:
            _1090 = _1052;
        13:
            _1090 = f_flag13;
        14:
            _1090 = _1078;
        default:
            _1090 = f_flag15;
        endcase
    end
    assign _1091 = _1090 ^ _955;
    assign _5056 = _5038 & _1091;
    assign _5058 = _5056 | _5057;
    assign _5060 = _5058 | _5059;
    assign _5062 = _5060 | _5061;
    assign _5077 = _5062 ? _5076 : _5069;
    assign _5078 = _5077 == f_pf_loc;
    assign _5079 = ~ _5078;
    assign _5055 = ~ f_pf_on;
    assign _5080 = _5055 | _5079;
    assign _5050 = _5049 == _604;
    assign _5051 = ~ _5050;
    assign _5052 = f_valid3 & _5051;
    assign _5045 = _5044 == _604;
    assign _5046 = ~ _5045;
    assign _5047 = f_valid2 & _5046;
    assign _5040 = _5039 == _604;
    assign _5041 = ~ _5040;
    assign _5042 = f_valid1 & _5041;
    assign _5049 = _1166[110:105];
    assign _5044 = _1160[110:105];
    assign _5039 = _1154[110:105];
    assign _1510 = f_chgmask2 & f_multi_eff;
    assign _1512 = _1510 == _1824;
    assign _1503 = _1455 == _1584;
    assign _1499 = _1455 == _1713;
    assign _1500 = _1499 & _1480;
    assign _1497 = _1368 == _1451;
    assign _1501 = _1497 | _1500;
    assign _1504 = _1367 ? _1503 : _1501;
    assign _1494 = _1124[3:0];
    assign _1496 = _1494 == _2789;
    assign _1505 = _1496 | _1504;
    assign _1492 = _1455 == _1584;
    assign _1488 = _1455 == _1713;
    assign _1489 = _1488 & _1480;
    assign _1486 = _1368 == _1451;
    assign _1490 = _1486 | _1489;
    assign _1493 = _1367 ? _1492 : _1490;
    assign _1484 = _1435 == _1584;
    assign _1479 = { _1602,
                     f_adjage2 };
    assign _1480 = _1365 < _1479;
    assign _1474 = _1435 == _1713;
    assign _1481 = _1474 & _1480;
    assign _1472 = _1368 == _1432;
    assign _1482 = _1472 | _1481;
    assign _1485 = _1367 ? _1484 : _1482;
    assign _1471 = _1160[104:103];
    always @* begin
        case (_1471)
        0:
            _1506 = vdd;
        1:
            _1506 = _1485;
        2:
            _1506 = _1493;
        default:
            _1506 = _1505;
        endcase
    end
    assign _1470 = ~ _1097;
    assign _1507 = _1470 | _1506;
    assign _1463 = _1160[62:62];
    assign _1462 = _1460 == _2789;
    assign _1464 = _1462 & _1463;
    assign _1465 = _1464 & f_tx_last;
    assign _1466 = ~ _1465;
    assign _1460 = _1160[61:58];
    always @* begin
        case (_1460)
        0:
            _1467 = _1466;
        1:
            _1467 = _966;
        2:
            _1467 = _970;
        3:
            _1467 = _974;
        4:
            _1467 = f_tx_empty;
        5:
            _1467 = _978;
        6:
            _1467 = f_flag6;
        7:
            _1467 = f_match_a;
        8:
            _1467 = _1038;
        9:
            _1467 = _1041;
        10:
            _1467 = _1044;
        11:
            _1467 = _1047;
        12:
            _1467 = _1052;
        13:
            _1467 = f_flag13;
        14:
            _1467 = _1078;
        default:
            _1467 = f_flag15;
        endcase
    end
    assign _1468 = _1467 ^ _1463;
    assign _1455 = _1160[57:42];
    assign _1457 = _1455 == _1584;
    assign _1445 = f_shadow2[89:74];
    assign _1443 = _395[89:74];
    assign _1442 = _491[89:74];
    assign _1440 = f_beat_r == _3421;
    assign _1441 = f_in_fetch & _1440;
    assign _1444 = _1441 ? _1443 : _1442;
    assign _1446 = _548 ? _1445 : _1444;
    assign _1447 = { gnd,
                     _1446 };
    assign _1448 = _1447 + _1428;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1451 <= _1668;
        else
            _1451 <= _1448;
    end
    assign _1452 = _1451 < _1368;
    assign _1453 = ~ _1452;
    assign _1435 = _1160[41:26];
    assign _1437 = _1435 == _1713;
    assign _1428 = { _1645,
                     _1427 };
    assign _1378 = f_shadow2[73:58];
    assign _1373 = _395[73:58];
    assign _1372 = _491[73:58];
    assign _1370 = f_beat_r == _3421;
    assign _1371 = f_in_fetch & _1370;
    assign _1374 = _1371 ? _1373 : _1372;
    assign _1379 = _548 ? _1378 : _1374;
    assign _1380 = { gnd,
                     _1379 };
    assign _1429 = _1380 + _1428;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1432 <= _1668;
        else
            _1432 <= _1429;
    end
    assign _1368 = { gnd,
                     _1365 };
    assign _1433 = _1368 < _1432;
    assign _1434 = ~ _1433;
    assign _1438 = _1434 | _1437;
    assign _1454 = _1438 & _1453;
    assign _1364 = _1160[25:24];
    always @* begin
        case (_1364)
        0:
            _1365 = f_clk0;
        1:
            _1365 = _532;
        2:
            _1365 = _535;
        default:
            _1365 = _535;
        endcase
    end
    assign _1367 = _1365 == _1584;
    assign _1458 = _1367 ? _1457 : _1454;
    assign _1358 = f_changed_all & f_chgmask2;
    assign _1360 = _1358 == _1824;
    assign _1361 = ~ _1360;
    assign _1357 = f_chgmask2 == _1824;
    assign _1362 = _1357 | _1361;
    assign _1351 = _1160[7:0];
    assign _1349 = _1160[15:8];
    assign _1350 = f_pins_s ^ _1349;
    assign _1352 = _1350 & _1351;
    assign _1354 = _1352 == _1824;
    assign _1355 = f_valid2 & _1354;
    assign _1363 = _1355 & _1362;
    assign _1459 = _1363 & _1458;
    assign _1469 = _1459 & _1468;
    assign _1508 = _1469 & _1507;
    assign _1509 = f_in_eval & _1508;
    assign _1513 = _1509 & _1512;
    assign f_fire2 = _1513 & _1181;
    assign _1517 = f_fire2 ? _1816 : _3708;
    assign _1180 = f_policy == _1815;
    assign f_valid3 = _1166[111:111];
    assign _1170 = f_valid3 ? f_chgmask3 : _1824;
    assign f_valid2 = _1160[111:111];
    assign _1164 = f_valid2 ? f_chgmask2 : _1824;
    assign _1158 = f_valid1 ? f_chgmask1 : _1824;
    assign _1152 = f_valid0 ? f_chgmask0 : _1824;
    assign _1153 = f_watch | _1152;
    assign _1159 = _1153 | _1158;
    assign _1165 = _1159 | _1164;
    assign f_relevant = _1165 | _1170;
    assign _1172 = f_multi_eff & f_relevant;
    assign _1174 = _1172 == _1824;
    assign _1175 = ~ _1174;
    assign f_amb_now = f_in_eval & _1175;
    assign _1177 = ~ f_amb_now;
    assign _1181 = _1177 | _1180;
    assign _1144 = f_changed & f_chg_now;
    assign _5087 = f_changed & f_chg_now;
    assign _5088 = _1143 | _5087;
    assign _5084 = _432 == _1816;
    assign _5086 = _5084 ? _1824 : _1143;
    assign _5083 = _432 == _1815;
    assign _5089 = _5083 ? _5088 : _5086;
    assign _5091 = _3476 ? _1824 : _5089;
    assign _148 = _5091;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1143 <= _1824;
        else
            _1143 <= _148;
    end
    assign f_multi_eff = _1143 | _1144;
    assign _1344 = f_chgmask1 & f_multi_eff;
    assign _1346 = _1344 == _1824;
    assign _1337 = _1289 == _1584;
    assign _1333 = _1289 == _1713;
    assign _1334 = _1333 & _1314;
    assign _1331 = _1202 == _1285;
    assign _1335 = _1331 | _1334;
    assign _1338 = _1201 ? _1337 : _1335;
    assign _1122 = 16'b1010110011100001;
    assign _5096 = _1124[10:10];
    assign _5095 = _1124[12:12];
    assign _5097 = _5095 ^ _5096;
    assign _5094 = _1124[13:13];
    assign _5098 = _5094 ^ _5097;
    assign _5093 = _1124[15:15];
    assign _5099 = _5093 ^ _5098;
    assign _5092 = _1124[14:0];
    assign _5100 = { _5092,
                     _5099 };
    assign _149 = _5100;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1124 <= _1122;
        else
            _1124 <= _149;
    end
    assign _1328 = _1124[3:0];
    assign _1330 = _1328 == _2789;
    assign _1339 = _1330 | _1338;
    assign _1326 = _1289 == _1584;
    assign _1322 = _1289 == _1713;
    assign _1323 = _1322 & _1314;
    assign _1320 = _1202 == _1285;
    assign _1324 = _1320 | _1323;
    assign _1327 = _1201 ? _1326 : _1324;
    assign _1318 = _1269 == _1584;
    assign _1313 = { _1602,
                     f_adjage1 };
    assign _1314 = _1199 < _1313;
    assign _1308 = _1269 == _1713;
    assign _1315 = _1308 & _1314;
    assign _1306 = _1202 == _1266;
    assign _1316 = _1306 | _1315;
    assign _1319 = _1201 ? _1318 : _1316;
    assign _1305 = _1154[104:103];
    always @* begin
        case (_1305)
        0:
            _1340 = vdd;
        1:
            _1340 = _1319;
        2:
            _1340 = _1327;
        default:
            _1340 = _1339;
        endcase
    end
    assign _5101 = _1733[1:0];
    assign _5102 = _3476 ? _5101 : _1095;
    assign _150 = _5102;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1095 <= _3675;
        else
            _1095 <= _150;
    end
    assign _1097 = _1095 == _1816;
    assign _1304 = ~ _1097;
    assign _1341 = _1304 | _1340;
    assign _5107 = 6'b111101;
    assign _5106 = _1880[5:0];
    assign _5108 = _5106 == _5107;
    assign _5104 = _1783 == _1595;
    assign _5105 = _1782 & _5104;
    assign _5109 = _5105 & _5108;
    assign _5110 = _5109 ? _1799 : _1084;
    assign _151 = _5110;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1084 <= _1824;
        else
            _1084 <= _151;
    end
    assign _1085 = f_rx_sr ^ _1084;
    assign _1086 = _1085 & _1029;
    assign _1088 = _1086 == _1824;
    assign _5114 = _4747 ? _3746 : _5112;
    assign _5112 = _3579 ? _3746 : _1081;
    assign _5115 = _2162 ? _5114 : _5112;
    assign _5117 = _3582 ? _1587 : _5115;
    assign _5119 = _3586 ? _1587 : _5117;
    assign _152 = _5119;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1081 <= _1587;
        else
            _1081 <= _152;
    end
    assign f_flag15 = _1018 ? _1088 : _1081;
    assign _5623 = _5138[7:0];
    assign _5624 = _5623 == _5422;
    assign _5589 = _5138[7:0];
    assign _5590 = _5589 + _5422;
    assign _5591 = { _1824,
                     _5590 };
    assign _5585 = 16'b1010000000000001;
    assign _5583 = _5577[15:1];
    assign _5584 = { _1587,
                     _5583 };
    assign _5586 = _5584 ^ _5585;
    assign _5580 = _5577[15:1];
    assign _5581 = { _1587,
                     _5580 };
    assign _5573 = _5567[15:1];
    assign _5574 = { _1587,
                     _5573 };
    assign _5576 = _5574 ^ _5585;
    assign _5570 = _5567[15:1];
    assign _5571 = { _1587,
                     _5570 };
    assign _5563 = _5557[15:1];
    assign _5564 = { _1587,
                     _5563 };
    assign _5566 = _5564 ^ _5585;
    assign _5560 = _5557[15:1];
    assign _5561 = { _1587,
                     _5560 };
    assign _5553 = _5547[15:1];
    assign _5554 = { _1587,
                     _5553 };
    assign _5556 = _5554 ^ _5585;
    assign _5550 = _5547[15:1];
    assign _5551 = { _1587,
                     _5550 };
    assign _5543 = _5537[15:1];
    assign _5544 = { _1587,
                     _5543 };
    assign _5546 = _5544 ^ _5585;
    assign _5540 = _5537[15:1];
    assign _5541 = { _1587,
                     _5540 };
    assign _5533 = _5527[15:1];
    assign _5534 = { _1587,
                     _5533 };
    assign _5536 = _5534 ^ _5585;
    assign _5530 = _5527[15:1];
    assign _5531 = { _1587,
                     _5530 };
    assign _5523 = _5517[15:1];
    assign _5524 = { _1587,
                     _5523 };
    assign _5526 = _5524 ^ _5585;
    assign _5520 = _5517[15:1];
    assign _5521 = { _1587,
                     _5520 };
    assign _5513 = _5507[15:1];
    assign _5514 = { _1587,
                     _5513 };
    assign _5516 = _5514 ^ _5585;
    assign _5510 = _5507[15:1];
    assign _5511 = { _1587,
                     _5510 };
    assign _5506 = { _1824,
                     _5422 };
    assign _5507 = _5138 ^ _5506;
    assign _5508 = _5507[0:0];
    assign _5517 = _5508 ? _5516 : _5511;
    assign _5518 = _5517[0:0];
    assign _5527 = _5518 ? _5526 : _5521;
    assign _5528 = _5527[0:0];
    assign _5537 = _5528 ? _5536 : _5531;
    assign _5538 = _5537[0:0];
    assign _5547 = _5538 ? _5546 : _5541;
    assign _5548 = _5547[0:0];
    assign _5557 = _5548 ? _5556 : _5551;
    assign _5558 = _5557[0:0];
    assign _5567 = _5558 ? _5566 : _5561;
    assign _5568 = _5567[0:0];
    assign _5577 = _5568 ? _5576 : _5571;
    assign _5578 = _5577[0:0];
    assign _5587 = _5578 ? _5586 : _5581;
    assign _5501 = 8'b00000111;
    assign _5498 = _5493[6:0];
    assign _5500 = { _5498,
                     _1587 };
    assign _5502 = _5500 ^ _5501;
    assign _5495 = _5493[6:0];
    assign _5497 = { _5495,
                     _1587 };
    assign _5488 = _5483[6:0];
    assign _5490 = { _5488,
                     _1587 };
    assign _5492 = _5490 ^ _5501;
    assign _5485 = _5483[6:0];
    assign _5487 = { _5485,
                     _1587 };
    assign _5478 = _5473[6:0];
    assign _5480 = { _5478,
                     _1587 };
    assign _5482 = _5480 ^ _5501;
    assign _5475 = _5473[6:0];
    assign _5477 = { _5475,
                     _1587 };
    assign _5468 = _5463[6:0];
    assign _5470 = { _5468,
                     _1587 };
    assign _5472 = _5470 ^ _5501;
    assign _5465 = _5463[6:0];
    assign _5467 = { _5465,
                     _1587 };
    assign _5458 = _5453[6:0];
    assign _5460 = { _5458,
                     _1587 };
    assign _5462 = _5460 ^ _5501;
    assign _5455 = _5453[6:0];
    assign _5457 = { _5455,
                     _1587 };
    assign _5448 = _5443[6:0];
    assign _5450 = { _5448,
                     _1587 };
    assign _5452 = _5450 ^ _5501;
    assign _5445 = _5443[6:0];
    assign _5447 = { _5445,
                     _1587 };
    assign _5438 = _5433[6:0];
    assign _5440 = { _5438,
                     _1587 };
    assign _5442 = _5440 ^ _5501;
    assign _5435 = _5433[6:0];
    assign _5437 = { _5435,
                     _1587 };
    assign _5428 = _5423[6:0];
    assign _5430 = { _5428,
                     _1587 };
    assign _5432 = _5430 ^ _5501;
    assign _5425 = _5423[6:0];
    assign _5427 = { _5425,
                     _1587 };
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5421 <= _1824;
        else
            _5421 <= _5418;
    end
    assign _5141 = _1067[2:2];
    assign _5422 = _5141 ? _5421 : f_eng_d;
    assign _5140 = _5138[7:0];
    assign _5423 = _5140 ^ _5422;
    assign _5424 = _5423[7:7];
    assign _5433 = _5424 ? _5432 : _5427;
    assign _5434 = _5433[7:7];
    assign _5443 = _5434 ? _5442 : _5437;
    assign _5444 = _5443[7:7];
    assign _5453 = _5444 ? _5452 : _5447;
    assign _5454 = _5453[7:7];
    assign _5463 = _5454 ? _5462 : _5457;
    assign _5464 = _5463[7:7];
    assign _5473 = _5464 ? _5472 : _5467;
    assign _5474 = _5473[7:7];
    assign _5483 = _5474 ? _5482 : _5477;
    assign _5484 = _5483[7:7];
    assign _5493 = _5484 ? _5492 : _5487;
    assign _5494 = _5493[7:7];
    assign _5503 = _5494 ? _5502 : _5497;
    assign _5504 = { _1824,
                     _5503 };
    assign _5134 = _5120 == _1816;
    assign _5137 = _5134 ? _1584 : _1713;
    assign _5595 = _5120 == _3675;
    assign _5597 = _5595 ? _1713 : _5137;
    assign _5593 = _5129 ? _5592 : _4406;
    assign _5598 = _5123 ? _5597 : _5593;
    assign _153 = _5598;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4406 <= _1713;
        else
            _4406 <= _153;
    end
    assign _5614 = _5129 ? _1587 : _5132;
    assign _5610 = f_w_rx_pin[2:2];
    assign _5608 = f_w_rx_op == _3675;
    assign _5609 = _1730 & _5608;
    assign _5611 = _5609 & _5610;
    assign _5606 = _5605 | _284;
    assign _5612 = _5606 | _5611;
    assign _5616 = _5612 ? _3746 : _5614;
    assign _5618 = _5123 ? _1587 : _5616;
    assign _154 = _5618;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5132 <= _1587;
        else
            _5132 <= _154;
    end
    assign _5138 = _5132 ? _5137 : _4406;
    always @* begin
        case (_5120)
        0:
            _5592 = _5138;
        1:
            _5592 = _5504;
        2:
            _5592 = _5587;
        default:
            _5592 = _5591;
        endcase
    end
    assign _5622 = _5592 == _1713;
    assign _5620 = _5120 == _3708;
    assign _5625 = _5620 ? _5624 : _5622;
    assign _5125 = f_act_en & _4592;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5128 <= _1587;
        else
            _5128 <= _5125;
    end
    assign _5124 = _1067[2:2];
    assign _5129 = _5124 ? _5128 : f_eng_push;
    assign _5626 = _5129 ? _5625 : _1077;
    assign _5120 = _1067[1:0];
    assign _5122 = _5120 == _3675;
    assign _5123 = _3476 | _5122;
    assign _5628 = _5123 ? _1587 : _5626;
    assign _155 = _5628;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1077 <= _1587;
        else
            _1077 <= _155;
    end
    assign _5643 = _5635 ^ _5642;
    assign _5651 = _5643 & _5650;
    assign _5653 = _5651 == _1713;
    assign _5630 = ~ _5629;
    assign _5654 = _5630 & _5653;
    assign _5656 = _5654 ? _3746 : _1074;
    assign _5657 = _2176 ? _5656 : _1074;
    assign _5658 = _4747 ? _1074 : _5657;
    assign _5659 = _2162 ? _5658 : _1074;
    assign _5661 = _3582 ? _1587 : _5659;
    assign _5663 = _3586 ? _1587 : _5661;
    assign _156 = _5663;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1074 <= _1587;
        else
            _1074 <= _156;
    end
    assign _5667 = _1799[2:0];
    assign _5664 = _1880[3:0];
    assign _5666 = _5664 == _2713;
    assign _5668 = _5666 ? _5667 : _1067;
    assign _5669 = _4657 ? _5668 : _1067;
    assign _157 = _5669;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1067 <= _1595;
        else
            _1067 <= _157;
    end
    assign _1068 = _1067[1:0];
    assign _1070 = _1068 == _3675;
    assign _1071 = ~ _1070;
    assign _1078 = _1071 ? _1077 : _1074;
    assign _5670 = _4502 ? _5199 : f_prev_rx;
    assign _5672 = _3476 ? _1824 : _5670;
    assign _158 = _5672;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_prev_rx <= _1824;
        else
            f_prev_rx <= _158;
    end
    assign _1059 = ~ f_prev_rx;
    assign _1060 = f_rx_sr ^ _1059;
    assign _1061 = _1060 & _1029;
    assign _1063 = _1061 == _1824;
    assign _5680 = _367[1:1];
    assign _5681 = ~ _5680;
    assign _5676 = _1880[4:0];
    assign _5678 = _5676 == _3297;
    assign _5673 = _1880[5:5];
    assign _5675 = _5673 == _3746;
    assign _5679 = _5675 & _5678;
    assign _5682 = _5679 & _5681;
    assign _5683 = _5682 ? _1799 : _5649;
    assign _5684 = _4863 ? _5683 : _5649;
    assign _159 = _5684;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5649 <= _1824;
        else
            _5649 <= _159;
    end
    assign _5692 = _367[1:1];
    assign _5693 = ~ _5692;
    assign _5688 = _1880[4:0];
    assign _5690 = _5688 == _3303;
    assign _5685 = _1880[5:5];
    assign _5687 = _5685 == _3746;
    assign _5691 = _5687 & _5690;
    assign _5694 = _5691 & _5693;
    assign _5695 = _5694 ? _1799 : _5646;
    assign _5696 = _4863 ? _5695 : _5646;
    assign _160 = _5696;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5646 <= _1824;
        else
            _5646 <= _160;
    end
    assign _5650 = { _5646,
                     _5649 };
    assign _5704 = _367[1:1];
    assign _5705 = ~ _5704;
    assign _5700 = _1880[4:0];
    assign _5702 = _5700 == _3285;
    assign _5697 = _1880[5:5];
    assign _5699 = _5697 == _3746;
    assign _5703 = _5699 & _5702;
    assign _5706 = _5703 & _5705;
    assign _5707 = _5706 ? _1799 : _5641;
    assign _5708 = _4863 ? _5707 : _5641;
    assign _161 = _5708;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5641 <= _1824;
        else
            _5641 <= _161;
    end
    assign _5716 = _367[1:1];
    assign _5717 = ~ _5716;
    assign _5712 = _1880[4:0];
    assign _5714 = _5712 == _3291;
    assign _5709 = _1880[5:5];
    assign _5711 = _5709 == _3746;
    assign _5715 = _5711 & _5714;
    assign _5718 = _5715 & _5717;
    assign _5719 = _5718 ? _1799 : _5638;
    assign _5720 = _4863 ? _5719 : _5638;
    assign _162 = _5720;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5638 <= _1824;
        else
            _5638 <= _162;
    end
    assign _5642 = { _5638,
                     _5641 };
    assign _5759 = g_crc[31:16];
    assign _5760 = _5759 ^ _5642;
    assign _5761 = _5760 & _5650;
    assign _5763 = _5761 == _1713;
    assign _5734 = _4738 == _5733;
    assign _5735 = ~ _5734;
    assign _5737 = _5727 ? _5736 : g_crc_bad;
    assign _5738 = _2176 ? _5737 : g_crc_bad;
    assign _5739 = _4747 ? g_crc_bad : _5738;
    assign _5740 = _2162 ? _5739 : g_crc_bad;
    assign _5742 = _3582 ? _1587 : _5740;
    assign _163 = _5742;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_crc_bad <= _1587;
        else
            g_crc_bad <= _163;
    end
    assign _5736 = g_crc_bad | _5735;
    assign _5753 = ~ _5736;
    assign _5751 = 6'b000001;
    assign _5752 = g_left == _5751;
    assign _5754 = _5752 ? _5753 : _1055;
    assign _5755 = _5727 ? _5754 : _1055;
    assign _5756 = _2176 ? _5755 : _1055;
    assign _5757 = _4747 ? _1055 : _5756;
    assign _5758 = _2162 ? _5757 : _1055;
    assign _5746 = ~ _3586;
    assign _5744 = ~ _3582;
    assign _5743 = g_rx_push & _5629;
    assign _5745 = _5743 & _5744;
    assign _5747 = _5745 & _5746;
    assign _164 = _5747;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_resid_chk <= _1587;
        else
            g_resid_chk <= _164;
    end
    assign _5764 = g_resid_chk ? _5763 : _5758;
    assign _5766 = _3582 ? _1587 : _5764;
    assign _5768 = _3586 ? _1587 : _5766;
    assign _165 = _5768;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1055 <= _1587;
        else
            _1055 <= _165;
    end
    assign f_flag13 = _1018 ? _1063 : _1055;
    assign _5772 = _4706 ? _3746 : _5770;
    assign _5770 = _3622 ? _3746 : _1047;
    assign _5773 = _2552 ? _5772 : _5770;
    assign _5775 = _3625 ? _1587 : _5773;
    assign _5777 = _3629 ? _1587 : _5775;
    assign _166 = _5777;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1047 <= _1587;
        else
            _1047 <= _166;
    end
    assign _5792 = _5784 ^ _5791;
    assign _5800 = _5792 & _5799;
    assign _5802 = _5800 == _1713;
    assign _5779 = ~ _5778;
    assign _5803 = _5779 & _5802;
    assign _5805 = _5803 ? _3746 : _1044;
    assign _5806 = _2566 ? _5805 : _1044;
    assign _5807 = _4706 ? _1044 : _5806;
    assign _5808 = _2552 ? _5807 : _1044;
    assign _5810 = _3625 ? _1587 : _5808;
    assign _5812 = _3629 ? _1587 : _5810;
    assign _167 = _5812;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1044 <= _1587;
        else
            _1044 <= _167;
    end
    assign _5820 = _367[0:0];
    assign _5821 = ~ _5820;
    assign _5816 = _1880[4:0];
    assign _5818 = _5816 == _3297;
    assign _5813 = _1880[5:5];
    assign _5815 = _5813 == _1587;
    assign _5819 = _5815 & _5818;
    assign _5822 = _5819 & _5821;
    assign _5823 = _5822 ? _1799 : _5798;
    assign _5824 = _4863 ? _5823 : _5798;
    assign _168 = _5824;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5798 <= _1824;
        else
            _5798 <= _168;
    end
    assign _5832 = _367[0:0];
    assign _5833 = ~ _5832;
    assign _5828 = _1880[4:0];
    assign _5830 = _5828 == _3303;
    assign _5825 = _1880[5:5];
    assign _5827 = _5825 == _1587;
    assign _5831 = _5827 & _5830;
    assign _5834 = _5831 & _5833;
    assign _5835 = _5834 ? _1799 : _5795;
    assign _5836 = _4863 ? _5835 : _5795;
    assign _169 = _5836;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5795 <= _1824;
        else
            _5795 <= _169;
    end
    assign _5799 = { _5795,
                     _5798 };
    assign _5844 = _367[0:0];
    assign _5845 = ~ _5844;
    assign _5840 = _1880[4:0];
    assign _5842 = _5840 == _3285;
    assign _5837 = _1880[5:5];
    assign _5839 = _5837 == _1587;
    assign _5843 = _5839 & _5842;
    assign _5846 = _5843 & _5845;
    assign _5847 = _5846 ? _1799 : _5790;
    assign _5848 = _4863 ? _5847 : _5790;
    assign _170 = _5848;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5790 <= _1824;
        else
            _5790 <= _170;
    end
    assign _5856 = _367[0:0];
    assign _5857 = ~ _5856;
    assign _5852 = _1880[4:0];
    assign _5854 = _5852 == _3291;
    assign _5849 = _1880[5:5];
    assign _5851 = _5849 == _1587;
    assign _5855 = _5851 & _5854;
    assign _5858 = _5855 & _5857;
    assign _5859 = _5858 ? _1799 : _5787;
    assign _5860 = _4863 ? _5859 : _5787;
    assign _171 = _5860;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5787 <= _1824;
        else
            _5787 <= _171;
    end
    assign _5791 = { _5787,
                     _5790 };
    assign _5899 = g_crc_0[31:16];
    assign _5900 = _5899 ^ _5791;
    assign _5901 = _5900 & _5799;
    assign _5903 = _5901 == _1713;
    assign _5874 = _4697 == _5873;
    assign _5875 = ~ _5874;
    assign _5877 = _5867 ? _5876 : g_crc_bad_0;
    assign _5878 = _2566 ? _5877 : g_crc_bad_0;
    assign _5879 = _4706 ? g_crc_bad_0 : _5878;
    assign _5880 = _2552 ? _5879 : g_crc_bad_0;
    assign _5882 = _3625 ? _1587 : _5880;
    assign _172 = _5882;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_crc_bad_0 <= _1587;
        else
            g_crc_bad_0 <= _172;
    end
    assign _5876 = g_crc_bad_0 | _5875;
    assign _5893 = ~ _5876;
    assign _5892 = g_left_0 == _5751;
    assign _5894 = _5892 ? _5893 : _1041;
    assign _5895 = _5867 ? _5894 : _1041;
    assign _5896 = _2566 ? _5895 : _1041;
    assign _5897 = _4706 ? _1041 : _5896;
    assign _5898 = _2552 ? _5897 : _1041;
    assign _5886 = ~ _3629;
    assign _5884 = ~ _3625;
    assign _5883 = g_rx_push_0 & _5778;
    assign _5885 = _5883 & _5884;
    assign _5887 = _5885 & _5886;
    assign _173 = _5887;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_resid_chk_0 <= _1587;
        else
            g_resid_chk_0 <= _173;
    end
    assign _5904 = g_resid_chk_0 ? _5903 : _5898;
    assign _5906 = _3625 ? _1587 : _5904;
    assign _5908 = _3629 ? _1587 : _5906;
    assign _174 = _5908;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1041 <= _1587;
        else
            _1041 <= _174;
    end
    assign _5913 = 6'b111111;
    assign _5912 = _1880[5:0];
    assign _5914 = _5912 == _5913;
    assign _5910 = _1783 == _1595;
    assign _5911 = _1782 & _5910;
    assign _5915 = _5911 & _5914;
    assign _5916 = _5915 ? _1799 : _1029;
    assign _175 = _5916;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1029 <= _1822;
        else
            _1029 <= _175;
    end
    assign _1026 = 8'b11111110;
    assign _1030 = _1018 ? _1029 : _1026;
    assign _5918 = _4552 == _2764;
    assign _5919 = _5918 ? _1799 : _1021;
    assign _5920 = _4550 ? _5919 : _1021;
    assign _176 = _5920;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1021 <= _1824;
        else
            _1021 <= _176;
    end
    assign _1022 = _1021[6:0];
    assign _1023 = { _1022,
                     gnd };
    assign _1018 = _474[7:7];
    assign _1024 = _1018 ? _1021 : _1023;
    assign _1025 = f_rx_sr ^ _1024;
    assign _1031 = _1025 & _1030;
    assign f_match_a = _1031 == _1824;
    assign _1014 = _1000[7:7];
    assign _1012 = _1000[6:6];
    assign _1010 = _1000[5:5];
    assign _1008 = _1000[4:4];
    assign _1006 = _1000[3:3];
    assign _1004 = _1000[2:2];
    assign _1002 = _1000[1:1];
    assign _5935 = f_w_rx_op == _1816;
    assign _5933 = f_w_rx_op == _1815;
    assign _5936 = _5933 | _5935;
    assign _5937 = _1730 & _5936;
    assign _6013 = _5937 ? _6012 : _1824;
    assign _6015 = _5931 ? _1824 : _6013;
    assign _177 = _6015;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1000 <= _1824;
        else
            _1000 <= _177;
    end
    assign _1001 = _1000[0:0];
    assign _1003 = _1001 ^ _1002;
    assign _1005 = _1003 ^ _1004;
    assign _1007 = _1005 ^ _1006;
    assign _1009 = _1007 ^ _1008;
    assign _1011 = _1009 ^ _1010;
    assign _1013 = _1011 ^ _1012;
    assign _1015 = _1013 ^ _1014;
    assign _5927 = f_w_rx_pin[1:1];
    assign _5926 = f_w_rx_op == _3708;
    assign _5928 = _5926 & _5927;
    assign _5923 = f_w_rx_pin[2:2];
    assign _5922 = f_w_rx_op == _3675;
    assign _5924 = _5922 & _5923;
    assign _5929 = _5924 | _5928;
    assign _5930 = _1730 & _5929;
    assign _5931 = _3476 | _5930;
    assign _6017 = _5931 ? _1587 : _1016;
    assign _178 = _6017;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _997 <= _1587;
        else
            _997 <= _178;
    end
    assign _1016 = _997 ^ _1015;
    assign _993 = f_rx_sr[7:7];
    assign _991 = f_rx_sr[6:6];
    assign _989 = f_rx_sr[5:5];
    assign _987 = f_rx_sr[4:4];
    assign _985 = f_rx_sr[3:3];
    assign _983 = f_rx_sr[2:2];
    assign _981 = f_rx_sr[1:1];
    assign _980 = f_rx_sr[0:0];
    assign _982 = _980 ^ _981;
    assign _984 = _982 ^ _983;
    assign _986 = _984 ^ _985;
    assign _988 = _986 ^ _987;
    assign _990 = _988 ^ _989;
    assign _992 = _990 ^ _991;
    assign _994 = _992 ^ _993;
    assign _979 = _474[3:3];
    assign f_flag6 = _979 ? _1016 : _994;
    assign _6056 = f_rx_used + _5751;
    assign _6054 = f_rx_used - _5751;
    assign _6057 = _3164 ? _6056 : _6054;
    assign _6050 = f_rx_rc - _5751;
    assign _6051 = _3183 ? _6050 : f_rx_rc;
    assign _6046 = ~ _284;
    assign _6039 = ~ f_eng_push;
    assign _6040 = _5605 & _6039;
    assign _6028 = _5605 & f_eng_push;
    assign _6027 = _6026 | _5605;
    assign _6029 = _4512 ? _6028 : _6027;
    assign _6022 = ~ _4512;
    assign _6023 = _6022 & _5605;
    assign _6030 = f_eng_wait ? _6029 : _6023;
    assign _6019 = ~ f_eng_push;
    assign _6018 = ~ f_eng_wait;
    assign _6020 = _6018 & _6019;
    assign _6021 = _284 | _6020;
    assign _6032 = _6021 ? _1587 : _6030;
    assign _179 = _6032;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6026 <= _1587;
        else
            _6026 <= _179;
    end
    assign _6041 = _6026 | _6040;
    assign _6038 = f_eng_wait & _4512;
    assign _6042 = _6038 & _6041;
    assign _6035 = ~ f_eng_push;
    assign _6036 = _6035 | _4512;
    assign _5601 = f_w_rx_pin[1:1];
    assign _5599 = ~ f_entry_now;
    assign _5600 = _4490 & _5599;
    assign _5602 = _5600 & _5601;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5605 <= _1587;
        else
            _5605 <= _5602;
    end
    assign _6033 = ~ f_eng_wait;
    assign _6034 = _6033 & _5605;
    assign _6037 = _6034 & _6036;
    assign _6043 = _6037 | _6042;
    assign _180 = _6043;
    assign _6047 = _180 & _6046;
    assign _6045 = ~ _6044;
    assign _6048 = _6045 | _6047;
    assign _6059 = _6048 ? _6058 : _6051;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6062 <= _3106;
        else
            _6062 <= _6059;
    end
    assign f_rx_rc = _6062;
    assign _3181 = f_rx_rc == _3106;
    assign _3182 = ~ _3181;
    assign _6064 = _1783 == _3433;
    assign _4975 = _1770 & _1775;
    assign _4976 = _4975 & _1780;
    assign _6065 = _4976 & _6064;
    assign _6068 = _6065 ? _3746 : _1587;
    assign _182 = _6068;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3179 <= _1587;
        else
            _3179 <= _182;
    end
    assign _3183 = _3179 & _3182;
    assign _3163 = ~ _284;
    assign _3161 = ~ _978;
    assign _6075 = ~ _6074;
    assign _6071 = f_eng_wait | f_eng_push;
    assign _6069 = _4446 | _4449;
    assign _6070 = _4413 | _6069;
    assign _6072 = _6070 | _6071;
    assign _6076 = _6072 & _6075;
    assign f_rx_push = _6076;
    assign _3162 = f_rx_push & _3161;
    assign _3164 = _3162 & _3163;
    assign _6052 = _3164 ^ _3183;
    assign _6058 = _6052 ? _6057 : f_rx_used;
    assign _6077 = _284 ? _6051 : _6058;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6080 <= _3106;
        else
            _6080 <= _6077;
    end
    assign f_rx_used = _6080;
    assign _978 = f_rx_used == _3703;
    assign _974 = f_rx_sr[0:0];
    assign _6100 = f_tx_sr[7:1];
    assign _6101 = { vdd,
                     _6100 };
    assign _6096 = f_tx_sr[7:4];
    assign _6097 = { _2713,
                     _6096 };
    assign _6093 = f_tx_sr[7:2];
    assign _6094 = { _3708,
                     _6093 };
    assign _6090 = f_tx_sr[7:1];
    assign _6091 = { vdd,
                     _6090 };
    assign _3540 = f_w_rx_pin[1:0];
    assign _3533 = f_w_rx_op == _3675;
    assign _3541 = _3533 ? _3540 : _3675;
    always @* begin
        case (_3541)
        0:
            _6099 = _6091;
        1:
            _6099 = _6094;
        2:
            _6099 = _6097;
        default:
            _6099 = _1822;
        endcase
    end
    assign _6102 = f_entry_now ? _6101 : _6099;
    assign _6088 = _5418[7:7];
    assign _6087 = _5418[6:6];
    assign _6086 = _5418[5:5];
    assign _6085 = _5418[4:4];
    assign _6084 = _5418[3:3];
    assign _6083 = _5418[2:2];
    assign _6082 = _5418[1:1];
    assign _6081 = _5418[0:0];
    assign _6089 = { _6081,
                     _6082,
                     _6083,
                     _6084,
                     _6085,
                     _6086,
                     _6087,
                     _6088 };
    assign _5418 = f_tx_empty ? _1822 : _5416;
    always @* begin
        case (f_a_tx_op)
        0:
            _6103 = f_tx_sr;
        1:
            _6103 = _5418;
        2:
            _6103 = _6089;
        default:
            _6103 = _6102;
        endcase
    end
    assign _6104 = f_act_en ? _6103 : f_tx_sr;
    assign _185 = _6104;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tx_sr <= _1824;
        else
            f_tx_sr <= _185;
    end
    assign _970 = f_tx_sr[0:0];
    assign _6105 = 8'b00001000;
    assign _6109 = _4552 == _2713;
    assign _6110 = _6109 ? _1799 : _6107;
    assign _6111 = _4550 ? _6110 : _6107;
    assign _186 = _6111;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6107 <= _6105;
        else
            _6107 <= _186;
    end
    assign _6132 = _964 + _3542;
    assign _6116 = _4552 == _2719;
    assign _6117 = _6116 ? _1799 : _6114;
    assign _6118 = _4550 ? _6117 : _6114;
    assign _187 = _6118;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6114 <= _5501;
        else
            _6114 <= _187;
    end
    assign _6130 = _1733[7:7];
    assign _6133 = _6130 ? _6132 : _6114;
    assign _6129 = _964 - _3542;
    assign _6125 = _620[30:29];
    assign _6124 = _580[30:29];
    assign _6126 = _606 ? _6125 : _6124;
    assign _6122 = _1166[99:98];
    assign _6121 = _1160[99:98];
    assign _6120 = _1154[99:98];
    assign _6119 = _499[99:98];
    always @* begin
        case (f_winner)
        0:
            _6123 = _6119;
        1:
            _6123 = _6120;
        2:
            _6123 = _6121;
        default:
            _6123 = _6122;
        endcase
    end
    assign _6127 = f_entry_now ? _6126 : _6123;
    always @* begin
        case (_6127)
        0:
            _6134 = _964;
        1:
            _6134 = _6129;
        2:
            _6134 = _6133;
        default:
            _6134 = _6107;
        endcase
    end
    assign _6135 = f_act_en ? _6134 : _964;
    assign _188 = _6135;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _964 <= _1824;
        else
            _964 <= _188;
    end
    assign _966 = _964 == _1824;
    assign f_tx_head_mark = _5415[8:8];
    assign _6142 = ~ f_tx_empty;
    assign _6144 = _6142 & f_tx_head_mark;
    assign _6139 = f_a_tx_op == _1816;
    assign _6137 = f_a_tx_op == _1815;
    assign _6140 = _6137 | _6139;
    assign _6141 = f_act_en & _6140;
    assign _6145 = _6141 ? _6144 : f_tx_last;
    assign _189 = _6145;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tx_last <= _1587;
        else
            f_tx_last <= _189;
    end
    assign _1297 = _1154[62:62];
    assign _1296 = _1294 == _2789;
    assign _1298 = _1296 & _1297;
    assign _1299 = _1298 & f_tx_last;
    assign _1300 = ~ _1299;
    assign _1294 = _1154[61:58];
    always @* begin
        case (_1294)
        0:
            _1301 = _1300;
        1:
            _1301 = _966;
        2:
            _1301 = _970;
        3:
            _1301 = _974;
        4:
            _1301 = f_tx_empty;
        5:
            _1301 = _978;
        6:
            _1301 = f_flag6;
        7:
            _1301 = f_match_a;
        8:
            _1301 = _1038;
        9:
            _1301 = _1041;
        10:
            _1301 = _1044;
        11:
            _1301 = _1047;
        12:
            _1301 = _1052;
        13:
            _1301 = f_flag13;
        14:
            _1301 = _1078;
        default:
            _1301 = f_flag15;
        endcase
    end
    assign _1302 = _1301 ^ _1297;
    assign _1289 = _1154[57:42];
    assign _1291 = _1289 == _1584;
    assign _1279 = f_shadow1[105:90];
    assign _1277 = _395[105:90];
    assign _1276 = _494[105:90];
    assign _1274 = f_beat_r == _3415;
    assign _1275 = f_in_fetch & _1274;
    assign _1278 = _1275 ? _1277 : _1276;
    assign _1280 = _548 ? _1279 : _1278;
    assign _1281 = { gnd,
                     _1280 };
    assign _1282 = _1281 + _1262;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1285 <= _1668;
        else
            _1285 <= _1282;
    end
    assign _1286 = _1285 < _1202;
    assign _1287 = ~ _1286;
    assign _1269 = _1154[41:26];
    assign _1271 = _1269 == _1713;
    assign _1262 = { _1645,
                     _1261 };
    assign _1212 = f_shadow1[89:74];
    assign _1207 = _395[89:74];
    assign _1206 = _494[89:74];
    assign _1204 = f_beat_r == _3415;
    assign _1205 = f_in_fetch & _1204;
    assign _1208 = _1205 ? _1207 : _1206;
    assign _1213 = _548 ? _1212 : _1208;
    assign _1214 = { gnd,
                     _1213 };
    assign _1263 = _1214 + _1262;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1266 <= _1668;
        else
            _1266 <= _1263;
    end
    assign _1202 = { gnd,
                     _1199 };
    assign _1267 = _1202 < _1266;
    assign _1268 = ~ _1267;
    assign _1272 = _1268 | _1271;
    assign _1288 = _1272 & _1287;
    assign _6177 = { _1602,
                     _6176 };
    assign _6170 = _585 & f_tick;
    assign _6171 = { _8297,
                     _6170 };
    assign _6167 = _535 + _8294;
    assign _6163 = _535 == _1584;
    assign _6164 = ~ _6163;
    assign _6165 = f_tick & _6164;
    assign _6168 = _6165 ? _6167 : _535;
    assign _6160 = f_ent_rst[2:2];
    assign _6161 = f_pre_fix & _6160;
    assign _6172 = _6161 ? _6171 : _6168;
    assign _6155 = f_a_rst[2:2];
    assign _6156 = f_act_en & _6155;
    assign _6178 = _6156 ? _6177 : _6172;
    assign _6180 = _3476 ? _1713 : _6178;
    assign _190 = _6180;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _535 <= _1713;
        else
            _535 <= _190;
    end
    assign _1563 = _1533[0:0];
    assign _1565 = _1563 ? _912 : _1595;
    assign _1560 = _1533[1:1];
    assign _1562 = _1560 ? _878 : _1595;
    assign _1566 = _1562 < _1565;
    assign _1567 = _1566 ? _1565 : _1562;
    assign _1555 = _1533[2:2];
    assign _1557 = _1555 ? _842 : _1595;
    assign _1552 = _1533[3:3];
    assign _1554 = _1552 ? _808 : _1595;
    assign _1558 = _1554 < _1557;
    assign _1559 = _1558 ? _1557 : _1554;
    assign _1568 = _1559 < _1567;
    assign _1569 = _1568 ? _1567 : _1559;
    assign _1545 = _1533[4:4];
    assign _1547 = _1545 ? _770 : _1595;
    assign _1542 = _1533[5:5];
    assign _1544 = _1542 ? _736 : _1595;
    assign _1548 = _1544 < _1547;
    assign _1549 = _1548 ? _1547 : _1544;
    assign _1537 = _1533[6:6];
    assign _1539 = _1537 ? _700 : _1595;
    assign _6181 = f_pf_got[1:0];
    assign _6183 = _6181 == _3708;
    assign _6184 = f_pf_infl & _6183;
    assign _6185 = _6184 ? _395 : f_shadow3;
    assign _191 = _6185;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_shadow3 <= _1902;
        else
            f_shadow3 <= _191;
    end
    assign _1531 = f_pf_infl ? _395 : f_shadow3;
    assign _1532 = _1531[39:32];
    assign _1526 = _395[39:32];
    assign _1525 = _488[39:32];
    assign _1523 = f_beat_r == _3427;
    assign _1524 = f_in_fetch & _1523;
    assign _1527 = _1524 ? _1526 : _1525;
    assign _1533 = _548 ? _1532 : _1527;
    assign _1534 = _1533[7:7];
    assign _1536 = _1534 ? _666 : _1595;
    assign _1540 = _1536 < _1539;
    assign _1541 = _1540 ? _1539 : _1536;
    assign _1550 = _1541 < _1549;
    assign _1551 = _1550 ? _1549 : _1541;
    assign _1570 = _1551 < _1569;
    assign _1571 = _1570 ? _1569 : _1551;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_adjage3 <= _1595;
        else
            f_adjage3 <= _1571;
    end
    assign _1419 = _1389[0:0];
    assign _1421 = _1419 ? _912 : _1595;
    assign _1416 = _1389[1:1];
    assign _1418 = _1416 ? _878 : _1595;
    assign _1422 = _1418 < _1421;
    assign _1423 = _1422 ? _1421 : _1418;
    assign _1411 = _1389[2:2];
    assign _1413 = _1411 ? _842 : _1595;
    assign _1408 = _1389[3:3];
    assign _1410 = _1408 ? _808 : _1595;
    assign _1414 = _1410 < _1413;
    assign _1415 = _1414 ? _1413 : _1410;
    assign _1424 = _1415 < _1423;
    assign _1425 = _1424 ? _1423 : _1415;
    assign _1401 = _1389[4:4];
    assign _1403 = _1401 ? _770 : _1595;
    assign _1398 = _1389[5:5];
    assign _1400 = _1398 ? _736 : _1595;
    assign _1404 = _1400 < _1403;
    assign _1405 = _1404 ? _1403 : _1400;
    assign _1393 = _1389[6:6];
    assign _1395 = _1393 ? _700 : _1595;
    assign _1388 = f_shadow2[55:48];
    assign _1386 = _395[55:48];
    assign _6186 = f_pf_got[1:0];
    assign _6188 = _6186 == _1816;
    assign _6189 = f_pf_infl & _6188;
    assign _6190 = _6189 ? _395 : f_shadow2;
    assign _192 = _6190;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_shadow2 <= _1902;
        else
            f_shadow2 <= _192;
    end
    assign _6193 = f_beat_r == _3421;
    assign _6194 = _6193 ? _395 : _491;
    assign _6195 = _548 ? f_shadow2 : _6194;
    assign _6191 = _432 == _1815;
    assign _6196 = _6191 ? _6195 : _491;
    assign _193 = _6196;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _491 <= _1902;
        else
            _491 <= _193;
    end
    assign _1385 = _491[55:48];
    assign _1383 = f_beat_r == _3421;
    assign _1384 = f_in_fetch & _1383;
    assign _1387 = _1384 ? _1386 : _1385;
    assign _1389 = _548 ? _1388 : _1387;
    assign _1390 = _1389[7:7];
    assign _1392 = _1390 ? _666 : _1595;
    assign _1396 = _1392 < _1395;
    assign _1397 = _1396 ? _1395 : _1392;
    assign _1406 = _1397 < _1405;
    assign _1407 = _1406 ? _1405 : _1397;
    assign _1426 = _1407 < _1425;
    assign _1427 = _1426 ? _1425 : _1407;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_adjage2 <= _1595;
        else
            f_adjage2 <= _1427;
    end
    assign _1253 = _1223[0:0];
    assign _1255 = _1253 ? _912 : _1595;
    assign _1250 = _1223[1:1];
    assign _1252 = _1250 ? _878 : _1595;
    assign _1256 = _1252 < _1255;
    assign _1257 = _1256 ? _1255 : _1252;
    assign _1245 = _1223[2:2];
    assign _1247 = _1245 ? _842 : _1595;
    assign _1242 = _1223[3:3];
    assign _1244 = _1242 ? _808 : _1595;
    assign _1248 = _1244 < _1247;
    assign _1249 = _1248 ? _1247 : _1244;
    assign _1258 = _1249 < _1257;
    assign _1259 = _1258 ? _1257 : _1249;
    assign _1235 = _1223[4:4];
    assign _1237 = _1235 ? _770 : _1595;
    assign _1232 = _1223[5:5];
    assign _1234 = _1232 ? _736 : _1595;
    assign _1238 = _1234 < _1237;
    assign _1239 = _1238 ? _1237 : _1234;
    assign _1227 = _1223[6:6];
    assign _1229 = _1227 ? _700 : _1595;
    assign _1222 = f_shadow1[71:64];
    assign _1220 = _395[71:64];
    assign _6197 = f_pf_got[1:0];
    assign _6199 = _6197 == _1815;
    assign _6200 = f_pf_infl & _6199;
    assign _6201 = _6200 ? _395 : f_shadow1;
    assign _194 = _6201;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_shadow1 <= _1902;
        else
            f_shadow1 <= _194;
    end
    assign _6204 = f_beat_r == _3415;
    assign _6205 = _6204 ? _395 : _494;
    assign _6206 = _548 ? f_shadow1 : _6205;
    assign _6202 = _432 == _1815;
    assign _6207 = _6202 ? _6206 : _494;
    assign _195 = _6207;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _494 <= _1902;
        else
            _494 <= _195;
    end
    assign _1219 = _494[71:64];
    assign _1217 = f_beat_r == _3415;
    assign _1218 = f_in_fetch & _1217;
    assign _1221 = _1218 ? _1220 : _1219;
    assign _1223 = _548 ? _1222 : _1221;
    assign _1224 = _1223[7:7];
    assign _1226 = _1224 ? _666 : _1595;
    assign _1230 = _1226 < _1229;
    assign _1231 = _1230 ? _1229 : _1226;
    assign _1240 = _1231 < _1239;
    assign _1241 = _1240 ? _1239 : _1231;
    assign _1260 = _1241 < _1259;
    assign _1261 = _1260 ? _1259 : _1241;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_adjage1 <= _1595;
        else
            f_adjage1 <= _1261;
    end
    assign _909 = _585 & f_tick;
    assign _910 = { _3675,
                    _909 };
    assign _906 = { _3675,
                    f_tick };
    assign _903 = f_tage0 + _3409;
    assign _6209 = _432 == _1816;
    assign _6211 = _6209 ? _1595 : f_tage0;
    assign _6208 = _432 == _1815;
    assign _6212 = _6208 ? _911 : _6211;
    assign _196 = _6212;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage0 <= _1595;
        else
            f_tage0 <= _196;
    end
    assign _898 = f_tage0 == _3445;
    assign _899 = ~ _898;
    assign _893 = f_changed[0:0];
    assign _900 = _893 & _899;
    assign _901 = _900 & f_tick;
    assign _904 = _901 ? _903 : f_tage0;
    assign _890 = f_changed[0:0];
    assign _891 = ~ _890;
    assign _889 = f_chg_now[0:0];
    assign _892 = _889 & _891;
    assign _907 = _892 ? _906 : _904;
    assign _886 = f_changed[0:0];
    assign _885 = f_chg_now[0:0];
    assign _887 = _885 | _886;
    assign _888 = f_pre_fix & _887;
    assign _911 = _888 ? _910 : _907;
    assign _882 = f_changed_all[0:0];
    assign _883 = f_in_fetch & _882;
    assign _912 = _883 ? _911 : _1595;
    assign _880 = _569[0:0];
    assign _913 = _880 ? _912 : _1595;
    assign _875 = _585 & f_tick;
    assign _876 = { _3675,
                    _875 };
    assign _872 = { _3675,
                    f_tick };
    assign _869 = f_tage1 + _3409;
    assign _6214 = _432 == _1816;
    assign _6216 = _6214 ? _1595 : f_tage1;
    assign _6213 = _432 == _1815;
    assign _6217 = _6213 ? _877 : _6216;
    assign _197 = _6217;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage1 <= _1595;
        else
            f_tage1 <= _197;
    end
    assign _864 = f_tage1 == _3445;
    assign _865 = ~ _864;
    assign _859 = f_changed[1:1];
    assign _866 = _859 & _865;
    assign _867 = _866 & f_tick;
    assign _870 = _867 ? _869 : f_tage1;
    assign _856 = f_changed[1:1];
    assign _857 = ~ _856;
    assign _855 = f_chg_now[1:1];
    assign _858 = _855 & _857;
    assign _873 = _858 ? _872 : _870;
    assign _852 = f_changed[1:1];
    assign _851 = f_chg_now[1:1];
    assign _853 = _851 | _852;
    assign _854 = f_pre_fix & _853;
    assign _877 = _854 ? _876 : _873;
    assign _848 = f_changed_all[1:1];
    assign _849 = f_in_fetch & _848;
    assign _878 = _849 ? _877 : _1595;
    assign _846 = _569[1:1];
    assign _879 = _846 ? _878 : _1595;
    assign _914 = _879 < _913;
    assign _915 = _914 ? _913 : _879;
    assign _839 = _585 & f_tick;
    assign _840 = { _3675,
                    _839 };
    assign _836 = { _3675,
                    f_tick };
    assign _833 = f_tage2 + _3409;
    assign _6219 = _432 == _1816;
    assign _6221 = _6219 ? _1595 : f_tage2;
    assign _6218 = _432 == _1815;
    assign _6222 = _6218 ? _841 : _6221;
    assign _198 = _6222;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage2 <= _1595;
        else
            f_tage2 <= _198;
    end
    assign _828 = f_tage2 == _3445;
    assign _829 = ~ _828;
    assign _823 = f_changed[2:2];
    assign _830 = _823 & _829;
    assign _831 = _830 & f_tick;
    assign _834 = _831 ? _833 : f_tage2;
    assign _820 = f_changed[2:2];
    assign _821 = ~ _820;
    assign _819 = f_chg_now[2:2];
    assign _822 = _819 & _821;
    assign _837 = _822 ? _836 : _834;
    assign _816 = f_changed[2:2];
    assign _815 = f_chg_now[2:2];
    assign _817 = _815 | _816;
    assign _818 = f_pre_fix & _817;
    assign _841 = _818 ? _840 : _837;
    assign _812 = f_changed_all[2:2];
    assign _813 = f_in_fetch & _812;
    assign _842 = _813 ? _841 : _1595;
    assign _810 = _569[2:2];
    assign _843 = _810 ? _842 : _1595;
    assign _805 = _585 & f_tick;
    assign _806 = { _3675,
                    _805 };
    assign _802 = { _3675,
                    f_tick };
    assign _799 = f_tage3 + _3409;
    assign _6224 = _432 == _1816;
    assign _6226 = _6224 ? _1595 : f_tage3;
    assign _6223 = _432 == _1815;
    assign _6227 = _6223 ? _807 : _6226;
    assign _199 = _6227;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage3 <= _1595;
        else
            f_tage3 <= _199;
    end
    assign _794 = f_tage3 == _3445;
    assign _795 = ~ _794;
    assign _789 = f_changed[3:3];
    assign _796 = _789 & _795;
    assign _797 = _796 & f_tick;
    assign _800 = _797 ? _799 : f_tage3;
    assign _786 = f_changed[3:3];
    assign _787 = ~ _786;
    assign _785 = f_chg_now[3:3];
    assign _788 = _785 & _787;
    assign _803 = _788 ? _802 : _800;
    assign _782 = f_changed[3:3];
    assign _781 = f_chg_now[3:3];
    assign _783 = _781 | _782;
    assign _784 = f_pre_fix & _783;
    assign _807 = _784 ? _806 : _803;
    assign _778 = f_changed_all[3:3];
    assign _779 = f_in_fetch & _778;
    assign _808 = _779 ? _807 : _1595;
    assign _776 = _569[3:3];
    assign _809 = _776 ? _808 : _1595;
    assign _844 = _809 < _843;
    assign _845 = _844 ? _843 : _809;
    assign _916 = _845 < _915;
    assign _917 = _916 ? _915 : _845;
    assign _767 = _585 & f_tick;
    assign _768 = { _3675,
                    _767 };
    assign _764 = { _3675,
                    f_tick };
    assign _761 = f_tage4 + _3409;
    assign _6229 = _432 == _1816;
    assign _6231 = _6229 ? _1595 : f_tage4;
    assign _6228 = _432 == _1815;
    assign _6232 = _6228 ? _769 : _6231;
    assign _200 = _6232;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage4 <= _1595;
        else
            f_tage4 <= _200;
    end
    assign _756 = f_tage4 == _3445;
    assign _757 = ~ _756;
    assign _751 = f_changed[4:4];
    assign _758 = _751 & _757;
    assign _759 = _758 & f_tick;
    assign _762 = _759 ? _761 : f_tage4;
    assign _748 = f_changed[4:4];
    assign _749 = ~ _748;
    assign _747 = f_chg_now[4:4];
    assign _750 = _747 & _749;
    assign _765 = _750 ? _764 : _762;
    assign _744 = f_changed[4:4];
    assign _743 = f_chg_now[4:4];
    assign _745 = _743 | _744;
    assign _746 = f_pre_fix & _745;
    assign _769 = _746 ? _768 : _765;
    assign _740 = f_changed_all[4:4];
    assign _741 = f_in_fetch & _740;
    assign _770 = _741 ? _769 : _1595;
    assign _738 = _569[4:4];
    assign _771 = _738 ? _770 : _1595;
    assign _733 = _585 & f_tick;
    assign _734 = { _3675,
                    _733 };
    assign _730 = { _3675,
                    f_tick };
    assign _727 = f_tage5 + _3409;
    assign _6234 = _432 == _1816;
    assign _6236 = _6234 ? _1595 : f_tage5;
    assign _6233 = _432 == _1815;
    assign _6237 = _6233 ? _735 : _6236;
    assign _201 = _6237;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage5 <= _1595;
        else
            f_tage5 <= _201;
    end
    assign _722 = f_tage5 == _3445;
    assign _723 = ~ _722;
    assign _717 = f_changed[5:5];
    assign _724 = _717 & _723;
    assign _725 = _724 & f_tick;
    assign _728 = _725 ? _727 : f_tage5;
    assign _714 = f_changed[5:5];
    assign _715 = ~ _714;
    assign _713 = f_chg_now[5:5];
    assign _716 = _713 & _715;
    assign _731 = _716 ? _730 : _728;
    assign _710 = f_changed[5:5];
    assign _709 = f_chg_now[5:5];
    assign _711 = _709 | _710;
    assign _712 = f_pre_fix & _711;
    assign _735 = _712 ? _734 : _731;
    assign _706 = f_changed_all[5:5];
    assign _707 = f_in_fetch & _706;
    assign _736 = _707 ? _735 : _1595;
    assign _704 = _569[5:5];
    assign _737 = _704 ? _736 : _1595;
    assign _772 = _737 < _771;
    assign _773 = _772 ? _771 : _737;
    assign _697 = _585 & f_tick;
    assign _698 = { _3675,
                    _697 };
    assign _694 = { _3675,
                    f_tick };
    assign _691 = f_tage6 + _3409;
    assign _6239 = _432 == _1816;
    assign _6241 = _6239 ? _1595 : f_tage6;
    assign _6238 = _432 == _1815;
    assign _6242 = _6238 ? _699 : _6241;
    assign _202 = _6242;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage6 <= _1595;
        else
            f_tage6 <= _202;
    end
    assign _686 = f_tage6 == _3445;
    assign _687 = ~ _686;
    assign _681 = f_changed[6:6];
    assign _688 = _681 & _687;
    assign _689 = _688 & f_tick;
    assign _692 = _689 ? _691 : f_tage6;
    assign _678 = f_changed[6:6];
    assign _679 = ~ _678;
    assign _677 = f_chg_now[6:6];
    assign _680 = _677 & _679;
    assign _695 = _680 ? _694 : _692;
    assign _674 = f_changed[6:6];
    assign _673 = f_chg_now[6:6];
    assign _675 = _673 | _674;
    assign _676 = f_pre_fix & _675;
    assign _699 = _676 ? _698 : _695;
    assign _670 = f_changed_all[6:6];
    assign _671 = f_in_fetch & _670;
    assign _700 = _671 ? _699 : _1595;
    assign _668 = _569[6:6];
    assign _701 = _668 ? _700 : _1595;
    assign _663 = _585 & f_tick;
    assign _664 = { _3675,
                    _663 };
    assign _660 = { _3675,
                    f_tick };
    assign _657 = f_tage7 + _3409;
    assign _6244 = _432 == _1816;
    assign _6246 = _6244 ? _1595 : f_tage7;
    assign _6243 = _432 == _1815;
    assign _6247 = _6243 ? _665 : _6246;
    assign _203 = _6247;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_tage7 <= _1595;
        else
            f_tage7 <= _203;
    end
    assign _640 = f_tage7 == _3445;
    assign _641 = ~ _640;
    assign _635 = f_changed[7:7];
    assign _642 = _635 & _641;
    assign _655 = _642 & f_tick;
    assign _658 = _655 ? _657 : f_tage7;
    assign _632 = f_changed[7:7];
    assign _633 = ~ _632;
    assign _631 = f_chg_now[7:7];
    assign _634 = _631 & _633;
    assign _661 = _634 ? _660 : _658;
    assign _628 = f_changed[7:7];
    assign _627 = f_chg_now[7:7];
    assign _629 = _627 | _628;
    assign _630 = f_pre_fix & _629;
    assign _665 = _630 ? _664 : _661;
    assign _572 = f_changed_all[7:7];
    assign _573 = f_in_fetch & _572;
    assign _666 = _573 ? _665 : _1595;
    assign _568 = f_shadow0[87:80];
    assign _566 = _395[87:80];
    assign _6254 = f_shadow0[63:0];
    assign _6253 = _497[63:0];
    assign _6255 = _618 ? _6254 : _6253;
    assign _6252 = f_shadow0[127:64];
    assign _6256 = { _6252,
                     _6255 };
    assign _6250 = f_beat_r == _3409;
    assign _6251 = _6250 ? _395 : _497;
    assign _6257 = _548 ? _6256 : _6251;
    assign _6248 = _432 == _1815;
    assign _6258 = _6248 ? _6257 : _497;
    assign _204 = _6258;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _497 <= _1902;
        else
            _497 <= _204;
    end
    assign _565 = _497[87:80];
    assign _563 = f_beat_r == _3409;
    assign _564 = f_in_fetch & _563;
    assign _567 = _564 ? _566 : _565;
    assign _569 = _548 ? _568 : _567;
    assign _570 = _569[7:7];
    assign _667 = _570 ? _666 : _1595;
    assign _702 = _667 < _701;
    assign _703 = _702 ? _701 : _667;
    assign _774 = _703 < _773;
    assign _775 = _774 ? _773 : _703;
    assign _918 = _775 < _917;
    assign _919 = _918 ? _917 : _775;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_adjage0 <= _1595;
        else
            f_adjage0 <= _919;
    end
    always @* begin
        case (f_winner)
        0:
            _6174 = f_adjage0;
        1:
            _6174 = f_adjage1;
        2:
            _6174 = f_adjage2;
        default:
            _6174 = f_adjage3;
        endcase
    end
    assign _6176 = f_entry_now ? _1595 : _6174;
    assign _8239 = { _1602,
                     _6176 };
    assign _8235 = _585 & f_tick;
    assign _8236 = { _8297,
                     _8235 };
    assign _8232 = _532 + _8294;
    assign _8228 = _532 == _1584;
    assign _8229 = ~ _8228;
    assign _652 = 9'b111111111;
    assign _653 = _645 == _652;
    assign _649 = _645[5:0];
    assign _651 = _649 == _5913;
    assign _644 = 9'b000000000;
    assign _6259 = 9'b000000001;
    assign _6260 = _645 + _6259;
    assign _6262 = _3476 ? _644 : _6260;
    assign _205 = _6262;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _645 <= _644;
        else
            _645 <= _205;
    end
    assign _646 = _645[2:0];
    assign _648 = _646 == _3445;
    always @* begin
        case (_581)
        0:
            f_tick = vdd;
        1:
            f_tick = _648;
        2:
            f_tick = _651;
        default:
            f_tick = _653;
        endcase
    end
    assign _8230 = f_tick & _8229;
    assign _8233 = _8230 ? _8232 : _532;
    assign _6264 = _1730 ? _6150 : _1595;
    assign _6265 = f_in_eval ? _6264 : f_ent_rst;
    assign _6267 = _3476 ? _3445 : _6265;
    assign _206 = _6267;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_ent_rst <= _1595;
        else
            f_ent_rst <= _206;
    end
    assign _8225 = f_ent_rst[1:1];
    assign _621 = _620[63:62];
    assign _623 = _621 == _3675;
    assign _624 = ~ _623;
    assign _619 = _575 & _618;
    assign _625 = _619 & _624;
    assign _581 = _580[63:62];
    assign _583 = _581 == _3675;
    assign _584 = ~ _583;
    assign _578 = f_beat_r == _3415;
    assign _575 = _474[4:4];
    assign _576 = _575 & f_in_fetch;
    assign _579 = _576 & _578;
    assign _585 = _579 & _584;
    assign f_pre_fix = _585 | _625;
    assign _8226 = f_pre_fix & _8225;
    assign _8237 = _8226 ? _8236 : _8233;
    assign _6273 = f_pf_got + _3409;
    assign _6274 = f_pf_infl ? _6273 : f_pf_got;
    assign _6276 = _5081 ? _1595 : _6274;
    assign _6277 = _6271 ? _1595 : _6276;
    assign _207 = _6277;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pf_got <= _1595;
        else
            f_pf_got <= _207;
    end
    assign _8218 = f_pf_got[1:0];
    assign _8220 = _8218 == _3675;
    assign _8207 = _606 & f_fetch_rd;
    assign _2873 = f_pf_n[2:2];
    assign _2874 = ~ _2873;
    assign _2868 = ~ _2858;
    assign _2865 = f_pkt_tx_req1 | _2846;
    assign _2866 = ~ _2865;
    assign _2862 = f_pkt_tx_req0 | _2820;
    assign _2863 = ~ _2862;
    assign _8203 = f_pkt_gh & _6772;
    assign _8201 = f_pkt_g1 & _2846;
    assign _2816 = ~ _2815;
    assign _2811 = ~ _2810;
    assign _6287 = _6285 ? _3746 : _2804;
    assign _6289 = _6283 ? _1587 : _6287;
    assign _208 = _6289;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2804 <= _1587;
        else
            _2804 <= _208;
    end
    assign _2800 = ~ _2345;
    assign _2806 = _2378 | _2341;
    assign _8178 = ~ _1957;
    assign _8179 = _1949 & _8178;
    assign _8180 = _8179 | _2229;
    assign _8183 = _8180 ? _1815 : _1816;
    assign _8171 = ~ _2251;
    assign _8172 = _2243 & _8171;
    assign _8173 = _1052 | _8172;
    assign _8174 = _8173 | _8163;
    assign _8176 = _8174 ? _1816 : _8170;
    assign _8157 = g_run + _3409;
    assign _8154 = g_run + _3409;
    assign _8150 = vdd == g_last;
    assign _8148 = g_run == _1595;
    assign _8149 = ~ _8148;
    assign _8151 = _8149 & _8150;
    assign _8155 = _8151 ? _8154 : _3409;
    assign _8146 = _2166 == _1816;
    assign _8158 = _8146 ? _8157 : _8155;
    assign _8159 = _8158 == _2173;
    assign _8140 = g_run + _3409;
    assign _8136 = gnd == g_last;
    assign _8134 = g_run == _1595;
    assign _8135 = ~ _8134;
    assign _8137 = _8135 & _8136;
    assign _8141 = _8137 ? _8140 : _3409;
    assign _8132 = _2166 == _1816;
    assign _8143 = _8132 ? _1595 : _8141;
    assign _8144 = _8143 == _2173;
    assign _8160 = _4738 ? _8159 : _8144;
    assign _8161 = _2169 & _8160;
    assign _8162 = ~ _8161;
    assign _8128 = g_left == _5751;
    assign _8126 = g_left == _3106;
    assign _8129 = _5727 ? _8128 : _8126;
    assign _8121 = g_cnt + _8294;
    assign _8122 = _8121 == _2196;
    assign _8119 = g_cnt == _2196;
    assign _8123 = _2198 ? _8122 : _8119;
    assign _8117 = ~ _4747;
    assign _8118 = _2162 & _8117;
    assign _8124 = _8118 & _8123;
    assign _8130 = _8124 & _8129;
    assign _8163 = _8130 & _8162;
    assign _8165 = _8163 ? _3708 : _8116;
    assign _8167 = _4747 ? _3675 : _8165;
    assign _8113 = _2251 ? _8111 : _3708;
    assign _8107 = _1982 & _1980;
    assign _8109 = _8107 ? _1816 : g_mode_0;
    assign _8111 = _2231 ? _1816 : _8109;
    assign _8114 = _2243 ? _8113 : _8111;
    assign _8116 = _3579 ? _3675 : _8114;
    assign _2123 = _2117 == _1713;
    assign _2120 = _2038 == _2117;
    assign _2111 = _1999[15:2];
    assign _2112 = { _3675,
                     _2111 };
    assign _2108 = _1999[15:1];
    assign _2109 = { _1587,
                     _2108 };
    assign _2113 = _2109 + _2112;
    assign _2105 = _1999[15:1];
    assign _2106 = { _1587,
                     _2105 };
    assign _2103 = _1949 & _1985;
    assign _2114 = _2103 ? _2113 : _2106;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2117 <= _1713;
        else
            _2117 <= _2114;
    end
    assign _2118 = g_ph_0 == _2117;
    assign _2102 = ~ _2101;
    assign _2119 = _2102 & _2118;
    assign _2094 = ~ g_hoff_0;
    assign _2071 = _2068[17:0];
    assign _2067 = 19'b0000000000000000000;
    assign _2065 = _2002 + _2004;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2068 <= _2067;
        else
            _2068 <= _2065;
    end
    assign _2069 = _2068[18:18];
    assign _2070 = ~ _2069;
    assign _2072 = { _2070,
                     _2071 };
    assign _2063 = _2055[17:0];
    assign _2061 = _2055[18:18];
    assign _2062 = ~ _2061;
    assign _2064 = { _2062,
                     _2063 };
    assign _2073 = _2064 < _2072;
    assign _2058 = _2055[17:0];
    assign _2053 = ~ _2033;
    assign _2052 = ~ _2051;
    assign _2054 = _2052 & _2053;
    assign _2048 = { gnd,
                     g_ph_0 };
    assign _2041 = g_ph_0 == _1713;
    assign _2042 = { _2041,
                     _2041 };
    assign _2043 = { _2042,
                     _2042 };
    assign _2044 = { _2043,
                     _2043 };
    assign _2045 = { _2044,
                     _2044 };
    assign _2046 = { _2045,
                     _2041 };
    assign _2039 = { gnd,
                     _2038 };
    assign _2047 = _2039 | _2046;
    assign _2032 = ~ _2031;
    assign _8039 = ~ g_hoff_0;
    assign _8036 = _1982 & _1980;
    assign _8037 = _8036 & _1985;
    assign _8038 = _8037 ? _2031 : g_hoff_0;
    assign _2097 = _2081 < g_ph_0;
    assign _2098 = ~ _2097;
    assign _2038 = g_ph_0 - _8294;
    assign _8022 = g_ph_0 + _8294;
    assign _8023 = _2101 ? _8022 : g_ph_0;
    assign _8024 = _2095 ? _2038 : _8023;
    assign _8026 = _1988 ? _1713 : _8024;
    assign _8028 = _8026 + _8294;
    assign _6336 = _6332 == _1668;
    assign _6328 = { gnd,
                     _1999 };
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6331 <= _1668;
        else
            _6331 <= _6328;
    end
    assign _6323 = 17'b00000000000000001;
    assign _6322 = { gnd,
                     _1999 };
    assign _6324 = _6322 - _6323;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6327 <= _1668;
        else
            _6327 <= _6324;
    end
    assign _6300 = _367[1:1];
    assign _6301 = ~ _6300;
    assign _6296 = _1880[4:0];
    assign _6298 = _6296 == _3201;
    assign _6293 = _1880[5:5];
    assign _6295 = _6293 == _3746;
    assign _6299 = _6295 & _6298;
    assign _6302 = _6299 & _6301;
    assign _6303 = _6302 ? _1799 : _6292;
    assign _6304 = _4863 ? _6303 : _6292;
    assign _209 = _6304;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6292 <= _1824;
        else
            _6292 <= _209;
    end
    assign _6340 = { gnd,
                     _6292 };
    assign _6342 = _6341[7:0];
    assign _6343 = _6338 ? _6342 : _6313;
    assign _6344 = _6310 ? _6343 : _6313;
    assign _6346 = _3582 ? _1824 : _6344;
    assign _210 = _6346;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6313 <= _1824;
        else
            _6313 <= _210;
    end
    assign _6339 = { gnd,
                     _6313 };
    assign _6341 = _6339 + _6340;
    assign _6347 = _6341[8:8];
    assign _6348 = _6338 ? _6347 : g_extra;
    assign _6349 = _6310 ? _6348 : g_extra;
    assign _6351 = _3582 ? _1587 : _6349;
    assign _211 = _6351;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_extra <= _1587;
        else
            g_extra <= _211;
    end
    assign _6332 = g_extra ? _6331 : _6327;
    assign _6318 = { gnd,
                     g_ph_0 };
    assign _6333 = _6318 == _6332;
    assign _6316 = ~ _2101;
    assign _6315 = ~ _2095;
    assign _6317 = _6315 & _6316;
    assign _6334 = _6317 & _6333;
    assign _6337 = _1988 ? _6336 : _6334;
    assign _6314 = ~ _1957;
    assign _6338 = _6314 & _6337;
    assign _8030 = _6338 ? _1713 : _8028;
    assign _6309 = ~ _1957;
    assign _8007 = ~ _2331;
    assign _8000 = _2841 ? _3746 : _2836;
    assign _4635 = ~ _4615;
    assign _2158 = f_strobes[7:7];
    assign _2157 = f_strobes[6:6];
    assign _2156 = f_strobes[5:5];
    assign _2155 = f_strobes[4:4];
    assign _2154 = f_strobes[3:3];
    assign _2153 = f_strobes[2:2];
    assign _2152 = f_strobes[1:1];
    assign _3600 = ~ _2242;
    assign _3593 = _2243 & _3592;
    assign _6409 = _3593 ? _2251 : g_ck_slot;
    assign _6383 = _2251 ? _6382 : _6354;
    assign _6384 = _2243 ? _6383 : _6354;
    assign _212 = _6384;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6354 <= _1587;
        else
            _6354 <= _212;
    end
    assign _6396 = ~ _6382;
    assign _6394 = ~ f_lane1_out;
    assign _6395 = _6382 ? f_lane1_out : _6394;
    always @* begin
        case (_1983)
        0:
            _6397 = _6382;
        1:
            _6397 = _6395;
        2:
            _6397 = _6396;
        default:
            _6397 = _6382;
        endcase
    end
    assign _6398 = _2251 ? _6397 : _3746;
    assign _6399 = _2243 ? _6398 : f_lane1_out;
    assign _6391 = ~ _2242;
    assign _6388 = _1983 == _1816;
    assign _6385 = ~ _1949;
    assign _6386 = _1945 & _6385;
    assign _6389 = _6386 & _6388;
    assign _6390 = _6389 & _2161;
    assign _6392 = _6390 & _6391;
    assign _6400 = _6392 ? _6354 : _6399;
    assign _6402 = _3579 ? _3746 : _6400;
    assign _6404 = _2222 ? _3746 : _6402;
    assign _6406 = _3582 ? _3746 : _6404;
    assign _6408 = _3586 ? _3746 : _6406;
    assign _213 = _6408;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _213;
    end
    assign _3577 = _1973 == f_lane1_out;
    assign _3578 = ~ _3577;
    assign _3573 = _1983 == _1816;
    assign _3574 = ~ _3573;
    assign _3570 = ~ _1951;
    assign _3568 = _1948[6:6];
    assign _3566 = ~ _1949;
    assign _3567 = _1945 & _3566;
    assign _3569 = _3567 & _3568;
    assign _3571 = _3569 & _3570;
    assign _3575 = _3571 & _3574;
    assign _3576 = _3575 & _2161;
    assign _3579 = _3576 & _3578;
    assign _3580 = _3579 | _2222;
    assign _3583 = _3580 | _3582;
    assign _3587 = _3583 | _3586;
    assign _6411 = _3587 ? _1587 : _6409;
    assign _214 = _6411;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_ck_slot <= _1587;
        else
            g_ck_slot <= _214;
    end
    assign _3591 = ~ _1951;
    assign _3589 = _1954[0:0];
    assign _3588 = ~ _1949;
    assign _3590 = _3588 & _3589;
    assign _3592 = _3590 & _3591;
    assign _3594 = _3592 & _1945;
    assign _3598 = _3594 & g_ck_slot;
    assign _3599 = _3598 & _2161;
    assign f_strobe1 = _3599 & _3600;
    assign _3643 = ~ _2632;
    assign _3636 = _2633 & _3635;
    assign _6412 = _3636 ? _2641 : g_ck_slot_0;
    assign _3623 = _3622 | _2612;
    assign _3626 = _3623 | _3625;
    assign _3630 = _3626 | _3629;
    assign _6414 = _3630 ? _1587 : _6412;
    assign _215 = _6414;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_ck_slot_0 <= _1587;
        else
            g_ck_slot_0 <= _215;
    end
    assign _7945 = ~ _2353;
    assign _7946 = _2345 & _7945;
    assign _7947 = _7946 | _2619;
    assign _7950 = _7947 ? _1815 : _1816;
    assign _7938 = ~ _2641;
    assign _7939 = _2633 & _7938;
    assign _7940 = _1038 | _7939;
    assign _7941 = _7940 | _7930;
    assign _7943 = _7941 ? _1816 : _7937;
    assign _7924 = g_run_0 + _3409;
    assign _7921 = g_run_0 + _3409;
    assign _7917 = vdd == g_last_0;
    assign _7915 = g_run_0 == _1595;
    assign _7916 = ~ _7915;
    assign _7918 = _7916 & _7917;
    assign _7922 = _7918 ? _7921 : _3409;
    assign _7913 = _2556 == _1816;
    assign _7925 = _7913 ? _7924 : _7922;
    assign _7926 = _7925 == _2563;
    assign _7907 = g_run_0 + _3409;
    assign _7903 = gnd == g_last_0;
    assign _7901 = g_run_0 == _1595;
    assign _7902 = ~ _7901;
    assign _7904 = _7902 & _7903;
    assign _7908 = _7904 ? _7907 : _3409;
    assign _7899 = _2556 == _1816;
    assign _7910 = _7899 ? _1595 : _7908;
    assign _7911 = _7910 == _2563;
    assign _7927 = _4697 ? _7926 : _7911;
    assign _7928 = _2559 & _7927;
    assign _7929 = ~ _7928;
    assign _7895 = g_left_0 == _5751;
    assign _7893 = g_left_0 == _3106;
    assign _7896 = _5867 ? _7895 : _7893;
    assign _7888 = g_cnt_0 + _8294;
    assign _7889 = _7888 == _2586;
    assign _7886 = g_cnt_0 == _2586;
    assign _7890 = _2588 ? _7889 : _7886;
    assign _7884 = ~ _4706;
    assign _7885 = _2552 & _7884;
    assign _7891 = _7885 & _7890;
    assign _7897 = _7891 & _7896;
    assign _7930 = _7897 & _7929;
    assign _7932 = _7930 ? _3708 : _7883;
    assign _7934 = _4706 ? _3675 : _7932;
    assign _7880 = _2641 ? _7878 : _3708;
    assign _7874 = _2378 & _2376;
    assign _7876 = _7874 ? _1816 : g_mode;
    assign _7878 = _2621 ? _1816 : _7876;
    assign _7881 = _2633 ? _7880 : _7878;
    assign _6446 = _2641 ? _6445 : _6417;
    assign _6447 = _2633 ? _6446 : _6417;
    assign _216 = _6447;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6417 <= _1587;
        else
            _6417 <= _216;
    end
    assign _6459 = ~ _6445;
    assign _6457 = ~ f_lane0_out;
    assign _6458 = _6445 ? f_lane0_out : _6457;
    always @* begin
        case (_2379)
        0:
            _6460 = _6445;
        1:
            _6460 = _6458;
        2:
            _6460 = _6459;
        default:
            _6460 = _6445;
        endcase
    end
    assign _6461 = _2641 ? _6460 : _3746;
    assign _6462 = _2633 ? _6461 : f_lane0_out;
    assign _6454 = ~ _2632;
    assign _6451 = _2379 == _1816;
    assign _6448 = ~ _2345;
    assign _6449 = _2341 & _6448;
    assign _6452 = _6449 & _6451;
    assign _6453 = _6452 & _2551;
    assign _6455 = _6453 & _6454;
    assign _6463 = _6455 ? _6417 : _6462;
    assign _6465 = _3622 ? _3746 : _6463;
    assign _6467 = _2612 ? _3746 : _6465;
    assign _6469 = _3625 ? _3746 : _6467;
    assign _6471 = _3629 ? _3746 : _6469;
    assign _217 = _6471;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _217;
    end
    assign _3620 = _2369 == f_lane0_out;
    assign _3621 = ~ _3620;
    assign _3616 = _2379 == _1816;
    assign _3617 = ~ _3616;
    assign _3613 = ~ _2347;
    assign _3611 = _2344[6:6];
    assign _3609 = ~ _2345;
    assign _3610 = _2341 & _3609;
    assign _3612 = _3610 & _3611;
    assign _3614 = _3612 & _3613;
    assign _3618 = _3614 & _3617;
    assign _3619 = _3618 & _2551;
    assign _3622 = _3619 & _3621;
    assign _7883 = _3622 ? _3675 : _7881;
    assign _2516 = _2510 == _1713;
    assign _2513 = _2431 == _2510;
    assign _2504 = _2395[15:2];
    assign _2505 = { _3675,
                     _2504 };
    assign _2501 = _2395[15:1];
    assign _2502 = { _1587,
                     _2501 };
    assign _2506 = _2502 + _2505;
    assign _2498 = _2395[15:1];
    assign _2499 = { _1587,
                     _2498 };
    assign _2496 = _2345 & _2381;
    assign _2507 = _2496 ? _2506 : _2499;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2510 <= _1713;
        else
            _2510 <= _2507;
    end
    assign _2511 = g_ph == _2510;
    assign _2495 = ~ _2494;
    assign _2512 = _2495 & _2511;
    assign _2487 = ~ g_hoff;
    assign _2464 = _2461[17:0];
    assign _2458 = _2398 + _2400;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2461 <= _2067;
        else
            _2461 <= _2458;
    end
    assign _2462 = _2461[18:18];
    assign _2463 = ~ _2462;
    assign _2465 = { _2463,
                     _2464 };
    assign _2456 = _2448[17:0];
    assign _2454 = _2448[18:18];
    assign _2455 = ~ _2454;
    assign _2457 = { _2455,
                     _2456 };
    assign _2466 = _2457 < _2465;
    assign _2451 = _2448[17:0];
    assign _2446 = ~ _2426;
    assign _2445 = ~ _2444;
    assign _2447 = _2445 & _2446;
    assign _2441 = { gnd,
                     g_ph };
    assign _2434 = g_ph == _1713;
    assign _2435 = { _2434,
                     _2434 };
    assign _2436 = { _2435,
                     _2435 };
    assign _2437 = { _2436,
                     _2436 };
    assign _2438 = { _2437,
                     _2437 };
    assign _2439 = { _2438,
                     _2434 };
    assign _2432 = { gnd,
                     _2431 };
    assign _2440 = _2432 | _2439;
    assign _2425 = ~ _2424;
    assign _7834 = ~ g_hoff;
    assign _7831 = _2378 & _2376;
    assign _7832 = _7831 & _2381;
    assign _7833 = _7832 ? _2424 : g_hoff;
    assign _2490 = _2474 < g_ph;
    assign _2491 = ~ _2490;
    assign _2431 = g_ph - _8294;
    assign _7817 = g_ph + _8294;
    assign _7818 = _2494 ? _7817 : g_ph;
    assign _7819 = _2488 ? _2431 : _7818;
    assign _7821 = _2384 ? _1713 : _7819;
    assign _7823 = _7821 + _8294;
    assign _6518 = _6514 == _1668;
    assign _6510 = { gnd,
                     _2395 };
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6513 <= _1668;
        else
            _6513 <= _6510;
    end
    assign _6504 = { gnd,
                     _2395 };
    assign _6506 = _6504 - _6323;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6509 <= _1668;
        else
            _6509 <= _6506;
    end
    assign _6482 = _367[0:0];
    assign _6483 = ~ _6482;
    assign _6478 = _1880[4:0];
    assign _6480 = _6478 == _3201;
    assign _6475 = _1880[5:5];
    assign _6477 = _6475 == _1587;
    assign _6481 = _6477 & _6480;
    assign _6484 = _6481 & _6483;
    assign _6485 = _6484 ? _1799 : _6474;
    assign _6486 = _4863 ? _6485 : _6474;
    assign _218 = _6486;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6474 <= _1824;
        else
            _6474 <= _218;
    end
    assign _6522 = { gnd,
                     _6474 };
    assign _6524 = _6523[7:0];
    assign _6525 = _6520 ? _6524 : _6495;
    assign _6526 = _6492 ? _6525 : _6495;
    assign _6528 = _3625 ? _1824 : _6526;
    assign _219 = _6528;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6495 <= _1824;
        else
            _6495 <= _219;
    end
    assign _6521 = { gnd,
                     _6495 };
    assign _6523 = _6521 + _6522;
    assign _6529 = _6523[8:8];
    assign _6530 = _6520 ? _6529 : g_extra_0;
    assign _6531 = _6492 ? _6530 : g_extra_0;
    assign _6533 = _3625 ? _1587 : _6531;
    assign _220 = _6533;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_extra_0 <= _1587;
        else
            g_extra_0 <= _220;
    end
    assign _6514 = g_extra_0 ? _6513 : _6509;
    assign _6500 = { gnd,
                     g_ph };
    assign _6515 = _6500 == _6514;
    assign _6498 = ~ _2494;
    assign _6497 = ~ _2488;
    assign _6499 = _6497 & _6498;
    assign _6516 = _6499 & _6515;
    assign _6519 = _2384 ? _6518 : _6516;
    assign _6496 = ~ _2353;
    assign _6520 = _6496 & _6519;
    assign _7825 = _6520 ? _1713 : _7823;
    assign _6491 = ~ _2353;
    assign _7814 = ~ _2696;
    assign _7807 = _2815 ? _3746 : _2810;
    assign _4628 = ~ _4604;
    assign _4598 = g_bitpos_0 == _1595;
    assign _2563 = _2555[4:2];
    assign _7784 = g_run_0 + _3409;
    assign _7785 = _4697 ? _7784 : _1595;
    assign _7780 = g_run_0 + _3409;
    assign _7776 = _4697 == g_last_0;
    assign _7774 = g_run_0 == _1595;
    assign _7775 = ~ _7774;
    assign _7777 = _7775 & _7776;
    assign _7781 = _7777 ? _7780 : _3409;
    assign _7772 = _2556 == _1816;
    assign _7786 = _7772 ? _7785 : _7781;
    assign _7787 = _4706 ? _7770 : _7786;
    assign _7766 = g_run_0 + _3409;
    assign _7767 = _6445 ? _7766 : _1595;
    assign _7762 = g_run_0 + _3409;
    assign _7758 = _6445 == g_last_0;
    assign _7756 = g_run_0 == _1595;
    assign _7757 = ~ _7756;
    assign _7759 = _7757 & _7758;
    assign _7763 = _7759 ? _7762 : _3409;
    assign _7754 = _2556 == _1816;
    assign _7768 = _7754 ? _7767 : _7763;
    assign _6553 = _6552 ? _6550 : g_lim;
    assign _6554 = g_len_cap ? _6553 : g_lim;
    assign _221 = _6554;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_lim <= _1824;
        else
            g_lim <= _221;
    end
    assign _2585 = { _1824,
                     g_lim };
    assign _6562 = _367[0:0];
    assign _6563 = ~ _6562;
    assign _6558 = _1880[4:0];
    assign _6560 = _6558 == _3309;
    assign _6555 = _1880[5:5];
    assign _6557 = _6555 == _1587;
    assign _6561 = _6557 & _6560;
    assign _6564 = _6561 & _6563;
    assign _6565 = _6564 ? _1799 : _2579;
    assign _6566 = _4863 ? _6565 : _2579;
    assign _222 = _6566;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2579 <= _1824;
        else
            _2579 <= _222;
    end
    assign _6574 = _367[0:0];
    assign _6575 = ~ _6574;
    assign _6570 = _1880[4:0];
    assign _6572 = _6570 == _3315;
    assign _6567 = _1880[5:5];
    assign _6569 = _6567 == _1587;
    assign _6573 = _6569 & _6572;
    assign _6576 = _6573 & _6575;
    assign _6577 = _6576 ? _1799 : _2576;
    assign _6578 = _4863 ? _6577 : _2576;
    assign _223 = _6578;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2576 <= _1824;
        else
            _2576 <= _223;
    end
    assign _2580 = { _2576,
                     _2579 };
    assign _5783 = g_sr[14:0];
    assign _5784 = { _5783,
                     _4697 };
    assign _6579 = _2566 ? _5784 : g_sr;
    assign _6580 = _4706 ? g_sr : _6579;
    assign _6581 = _2552 ? _6580 : g_sr;
    assign _6583 = _3625 ? _1713 : _6581;
    assign _224 = _6583;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_sr <= _1713;
        else
            g_sr <= _224;
    end
    assign _6545 = g_sr[3:0];
    assign _6591 = _367[0:0];
    assign _6592 = ~ _6591;
    assign _6587 = _1880[4:0];
    assign _6589 = _6587 == _3327;
    assign _6584 = _1880[5:5];
    assign _6586 = _6584 == _1587;
    assign _6590 = _6586 & _6589;
    assign _6593 = _6590 & _6592;
    assign _6594 = _6593 ? _1799 : _6543;
    assign _6595 = _4863 ? _6594 : _6543;
    assign _225 = _6595;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6543 <= _1824;
        else
            _6543 <= _225;
    end
    assign _6544 = _6543[3:0];
    assign _6546 = _6544 < _6545;
    assign _6547 = _6546 ? _6544 : _6545;
    assign _6549 = { _1587,
                     _6547,
                     _1595 };
    assign _6539 = { _3675,
                     _2597 };
    assign _6550 = _6539 + _6549;
    assign _6551 = { _1824,
                     _6550 };
    assign _6552 = _6551 < _2580;
    assign _6621 = _6552 ? _3746 : g_len_known;
    assign _6603 = g_cnt_0[5:0];
    assign _6608 = _6603 == _6607;
    assign _6599 = g_cnt_0[15:6];
    assign _6601 = _6599 == _1599;
    assign _6597 = ~ _5778;
    assign _6596 = _2596[7:7];
    assign _6598 = _6596 & _6597;
    assign _6602 = _6598 & _6601;
    assign _6609 = _6602 & _6608;
    assign _6611 = _6609 ? _3746 : g_len_cap;
    assign _6612 = _2588 ? _6611 : g_len_cap;
    assign _6613 = _2566 ? _6612 : g_len_cap;
    assign _6614 = _4706 ? g_len_cap : _6613;
    assign _6615 = _2552 ? _6614 : g_len_cap;
    assign _6617 = g_len_cap ? _1587 : _6615;
    assign _6619 = _3625 ? _1587 : _6617;
    assign _226 = _6619;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_len_cap <= _1587;
        else
            g_len_cap <= _226;
    end
    assign _6622 = g_len_cap ? _6621 : g_len_known;
    assign _6624 = _3625 ? _1587 : _6622;
    assign _227 = _6624;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_len_known <= _1587;
        else
            g_len_known <= _227;
    end
    assign _2586 = g_len_known ? _2585 : _2580;
    assign _7746 = g_cnt_0 + _8294;
    assign _7747 = _2588 ? _7746 : _7744;
    assign _7748 = _2566 ? _7747 : _7744;
    assign _7721 = _4706 ? _7720 : _4697;
    assign _6442 = _6434[7:7];
    assign _6441 = _6434[6:6];
    assign _6440 = _6434[5:5];
    assign _6439 = _6434[4:4];
    assign _6438 = _6434[3:3];
    assign _6437 = _6434[2:2];
    assign _6436 = _6434[1:1];
    assign _6432 = _6424[7:7];
    assign _6431 = _6424[6:6];
    assign _6430 = _6424[5:5];
    assign _6429 = _6424[4:4];
    assign _6428 = _6424[3:3];
    assign _6427 = _6424[2:2];
    assign _6426 = _6424[1:1];
    assign _6625 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6627 = _6285 ? _1587 : _6625;
    assign _6629 = _6283 ? _1587 : _6627;
    assign _228 = _6629;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2815 <= _1587;
        else
            _2815 <= _228;
    end
    assign _6633 = _2815 ? _3159 : _6632;
    assign _229 = _6633;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6632 <= _1824;
        else
            _6632 <= _229;
    end
    assign _230 = _6632;
    assign _6419 = ~ _2345;
    assign _6420 = _2617 & _6419;
    assign _6421 = _6420 ? _230 : _5416;
    assign _231 = _2810;
    assign _4603 = ~ _231;
    assign _7460 = _317 + _5751;
    assign _7458 = _317 - _5751;
    assign _7461 = _5221 ? _7460 : _7458;
    assign _4416 = _317 == _3703;
    assign _5220 = ~ _4416;
    assign _5217 = ~ _4414;
    assign _6639 = _6636 ? _3746 : _1587;
    assign _232 = _6639;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4827 <= _1587;
        else
            _4827 <= _232;
    end
    assign _5218 = _4827 & _5217;
    assign _7454 = _6952 ? _4446 : _1587;
    assign _4447 = _2227 & _1949;
    assign _4448 = ~ _4447;
    assign _2264 = ~ g_rx_push;
    assign _2258 = g_bitpos + _3409;
    assign _2253 = ~ _2175;
    assign g_tx_bit = _2243 & _2251;
    assign _2254 = g_tx_bit & _2253;
    assign _2255 = _2254 & g_data_left;
    assign _2256 = _2211 | _2255;
    assign _2259 = _2256 ? _2258 : g_bitpos;
    assign _2261 = _2259 == _1595;
    assign _2262 = ~ _2261;
    assign _2223 = _2222 & _1949;
    assign _2263 = _2223 & _2262;
    assign _2265 = _2263 & _2264;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2268 <= _1587;
        else
            _2268 <= _2265;
    end
    assign _2216 = g_bitpos == _3445;
    assign _2203 = g_cnt[5:0];
    assign _2208 = _2203 < _2207;
    assign _2209 = ~ _2208;
    assign _2199 = g_cnt[15:6];
    assign _2201 = _2199 == _1599;
    assign _2202 = ~ _2201;
    assign _2210 = _2202 | _2209;
    assign _2173 = _2165[4:2];
    assign _7432 = g_run + _3409;
    assign _7433 = _4738 ? _7432 : _1595;
    assign _7428 = g_run + _3409;
    assign _7424 = _4738 == g_last;
    assign _7422 = g_run == _1595;
    assign _7423 = ~ _7422;
    assign _7425 = _7423 & _7424;
    assign _7429 = _7425 ? _7428 : _3409;
    assign _7420 = _2166 == _1816;
    assign _7434 = _7420 ? _7433 : _7429;
    assign _7435 = _4747 ? _7418 : _7434;
    assign _7414 = g_run + _3409;
    assign _7415 = _6382 ? _7414 : _1595;
    assign _7410 = g_run + _3409;
    assign _7406 = _6382 == g_last;
    assign _7404 = g_run == _1595;
    assign _7405 = ~ _7404;
    assign _7407 = _7405 & _7406;
    assign _7411 = _7407 ? _7410 : _3409;
    assign _7402 = _2166 == _1816;
    assign _7416 = _7402 ? _7415 : _7411;
    assign _6659 = _6658 ? _6656 : g_lim_0;
    assign _6660 = g_len_cap_0 ? _6659 : g_lim_0;
    assign _233 = _6660;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_lim_0 <= _1824;
        else
            g_lim_0 <= _233;
    end
    assign _2195 = { _1824,
                     g_lim_0 };
    assign _6668 = _367[1:1];
    assign _6669 = ~ _6668;
    assign _6664 = _1880[4:0];
    assign _6666 = _6664 == _3309;
    assign _6661 = _1880[5:5];
    assign _6663 = _6661 == _3746;
    assign _6667 = _6663 & _6666;
    assign _6670 = _6667 & _6669;
    assign _6671 = _6670 ? _1799 : _2189;
    assign _6672 = _4863 ? _6671 : _2189;
    assign _234 = _6672;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2189 <= _1824;
        else
            _2189 <= _234;
    end
    assign _6680 = _367[1:1];
    assign _6681 = ~ _6680;
    assign _6676 = _1880[4:0];
    assign _6678 = _6676 == _3315;
    assign _6673 = _1880[5:5];
    assign _6675 = _6673 == _3746;
    assign _6679 = _6675 & _6678;
    assign _6682 = _6679 & _6681;
    assign _6683 = _6682 ? _1799 : _2186;
    assign _6684 = _4863 ? _6683 : _2186;
    assign _235 = _6684;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2186 <= _1824;
        else
            _2186 <= _235;
    end
    assign _2190 = { _2186,
                     _2189 };
    assign _5634 = g_sr_0[14:0];
    assign _5635 = { _5634,
                     _4738 };
    assign _6685 = _2176 ? _5635 : g_sr_0;
    assign _6686 = _4747 ? g_sr_0 : _6685;
    assign _6687 = _2162 ? _6686 : g_sr_0;
    assign _6689 = _3582 ? _1713 : _6687;
    assign _236 = _6689;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_sr_0 <= _1713;
        else
            g_sr_0 <= _236;
    end
    assign _6651 = g_sr_0[3:0];
    assign _6697 = _367[1:1];
    assign _6698 = ~ _6697;
    assign _6693 = _1880[4:0];
    assign _6695 = _6693 == _3327;
    assign _6690 = _1880[5:5];
    assign _6692 = _6690 == _3746;
    assign _6696 = _6692 & _6695;
    assign _6699 = _6696 & _6698;
    assign _6700 = _6699 ? _1799 : _6649;
    assign _6701 = _4863 ? _6700 : _6649;
    assign _237 = _6701;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6649 <= _1824;
        else
            _6649 <= _237;
    end
    assign _6650 = _6649[3:0];
    assign _6652 = _6650 < _6651;
    assign _6653 = _6652 ? _6650 : _6651;
    assign _6655 = { _1587,
                     _6653,
                     _1595 };
    assign _2207 = _2206[5:0];
    assign _6645 = { _3675,
                     _2207 };
    assign _6656 = _6645 + _6655;
    assign _6657 = { _1824,
                     _6656 };
    assign _6658 = _6657 < _2190;
    assign _6727 = _6658 ? _3746 : g_len_known_0;
    assign _6709 = g_cnt[5:0];
    assign _6714 = _6709 == _6713;
    assign _6705 = g_cnt[15:6];
    assign _6707 = _6705 == _1599;
    assign _6703 = ~ _5629;
    assign _6702 = _2206[7:7];
    assign _6704 = _6702 & _6703;
    assign _6708 = _6704 & _6707;
    assign _6715 = _6708 & _6714;
    assign _6717 = _6715 ? _3746 : g_len_cap_0;
    assign _6718 = _2198 ? _6717 : g_len_cap_0;
    assign _6719 = _2176 ? _6718 : g_len_cap_0;
    assign _6720 = _4747 ? g_len_cap_0 : _6719;
    assign _6721 = _2162 ? _6720 : g_len_cap_0;
    assign _6723 = g_len_cap_0 ? _1587 : _6721;
    assign _6725 = _3582 ? _1587 : _6723;
    assign _238 = _6725;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_len_cap_0 <= _1587;
        else
            g_len_cap_0 <= _238;
    end
    assign _6728 = g_len_cap_0 ? _6727 : g_len_known_0;
    assign _6730 = _3582 ? _1587 : _6728;
    assign _239 = _6730;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_len_known_0 <= _1587;
        else
            g_len_known_0 <= _239;
    end
    assign _2196 = g_len_known_0 ? _2195 : _2190;
    assign _7394 = g_cnt + _8294;
    assign _7395 = _2198 ? _7394 : _7392;
    assign _7396 = _2176 ? _7395 : _7392;
    assign _7369 = _4747 ? _7368 : _4738;
    assign _6379 = _6371[7:7];
    assign _6378 = _6371[6:6];
    assign _6377 = _6371[5:5];
    assign _6376 = _6371[4:4];
    assign _6375 = _6371[3:3];
    assign _6374 = _6371[2:2];
    assign _6373 = _6371[1:1];
    assign _6369 = _6361[7:7];
    assign _6368 = _6361[6:6];
    assign _6367 = _6361[5:5];
    assign _6366 = _6361[4:4];
    assign _6365 = _6361[3:3];
    assign _6364 = _6361[2:2];
    assign _6363 = _6361[1:1];
    assign _3158 = _395[127:120];
    assign _3157 = _395[119:112];
    assign _3156 = _395[111:104];
    assign _3155 = _395[103:96];
    assign _3154 = _395[95:88];
    assign _3153 = _395[87:80];
    assign _3152 = _395[79:72];
    assign _3151 = _395[71:64];
    assign _3150 = _395[63:56];
    assign _3149 = _395[55:48];
    assign _3148 = _395[47:40];
    assign _3147 = _395[39:32];
    assign _3146 = _395[31:24];
    assign _3145 = _395[23:16];
    assign _3144 = _395[15:8];
    assign _3143 = _395[7:0];
    always @* begin
        case (_2300)
        0:
            _2711 = f_pkt_wa0;
        1:
            _2711 = f_pkt_wa1;
        2:
            _2711 = _2710;
        default:
            _2711 = _2710;
        endcase
    end
    assign _2889 = f_pkt_addr0[11:0];
    assign _6731 = f_pkt_addr0[11:0];
    assign _6732 = f_pkt_acc0 ? _6731 : f_pkt_wa0;
    assign _240 = _6732;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pkt_wa0 <= _1831;
        else
            f_pkt_wa0 <= _240;
    end
    assign _2890 = f_pkt_tx_req0 ? _2889 : f_pkt_wa0;
    assign _2886 = f_pkt_addr1[11:0];
    assign _6733 = f_pkt_addr1[11:0];
    assign _6734 = f_pkt_acc1 ? _6733 : f_pkt_wa1;
    assign _241 = _6734;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pkt_wa1 <= _1831;
        else
            f_pkt_wa1 <= _241;
    end
    assign _2887 = f_pkt_tx_req1 ? _2886 : f_pkt_wa1;
    assign _1935 = ~ f_sweeping;
    assign _6759 = 12'b000000000001;
    assign _6760 = _6744 + _6759;
    assign _6761 = _6758 ? _6760 : _6749;
    assign _6762 = _4765 ? _6761 : _6749;
    assign _6748 = _6746 + _6759;
    assign _6749 = _6741 ? _6748 : _6744;
    assign _6763 = _4760 ? _6762 : _6749;
    assign _242 = _6763;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6744 <= _1831;
        else
            _6744 <= _242;
    end
    assign _6767 = _6758 ? _6744 : _6766;
    assign _6768 = _4765 ? _6767 : _6766;
    assign _6745 = _1880[11:8];
    assign _6746 = { _6745,
                     _1799 };
    assign _6764 = _1880[11:0];
    assign _6765 = _1909 ? _6764 : _1922;
    assign _6766 = _6741 ? _6746 : _6765;
    assign _6769 = _4760 ? _6768 : _6766;
    assign _243 = _6769;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1922 <= _1831;
        else
            _1922 <= _243;
    end
    assign _1923 = { gnd,
                     _1922 };
    assign _1929 = _1923 < _1928;
    assign _1930 = _1919 & _1929;
    assign _6773 = ~ _6772;
    assign _6774 = f_pkt_gh & _6773;
    assign _244 = _6774;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3136 <= _1587;
        else
            _3136 <= _244;
    end
    assign _6788 = _2300 == _1816;
    assign _6789 = f_rmw_go & _6788;
    assign _6780 = _6758 ? _1587 : _6778;
    assign _6781 = _4765 ? _6780 : _6778;
    assign _6776 = _1909 ? _3746 : _1919;
    assign _6778 = _6741 ? _1587 : _6776;
    assign _6782 = _4760 ? _6781 : _6778;
    assign _245 = _6782;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1919 <= _1587;
        else
            _1919 <= _245;
    end
    assign _6783 = _1936 ? _1919 : _6772;
    assign _246 = _6783;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6772 <= _1587;
        else
            _6772 <= _246;
    end
    assign _6785 = ~ _6772;
    assign _2853 = f_pkt_tx_req1 | _2846;
    assign _2854 = ~ _2853;
    assign _2850 = f_pkt_tx_req0 | _2820;
    assign _2851 = ~ _2850;
    assign _2852 = _2799 & _2851;
    assign _2855 = _2852 & _2854;
    assign f_pkt_gh = _2855 & _2858;
    assign _6786 = f_pkt_gh & _6785;
    assign _6790 = _6786 | _6789;
    assign _6792 = _6790 ? _1587 : _2858;
    assign _6794 = _1936 ? _3746 : _6792;
    assign _6796 = f_spec_we ? _1587 : _6794;
    assign _247 = _6796;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2858 <= _1587;
        else
            _2858 <= _247;
    end
    assign _6797 = _2858 | _3136;
    assign _248 = _6797;
    assign _1931 = _248 | _1930;
    assign _1932 = _1916 & _1931;
    assign _1933 = ~ _1932;
    assign _6801 = _1775 ? _1587 : _6799;
    assign _6802 = _4765 ? _6801 : _6799;
    assign _6799 = _6741 ? _3746 : _6756;
    assign _6803 = _4760 ? _6802 : _6799;
    assign _249 = _6803;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6756 <= _1587;
        else
            _6756 <= _249;
    end
    assign _6757 = ~ _6756;
    assign _6752 = _1783 == _3445;
    assign _6750 = _1775 & _1780;
    assign _6753 = _6750 & _6752;
    assign _6758 = _6753 & _6757;
    assign _6810 = _6758 ? _3746 : _6808;
    assign _6811 = _4765 ? _6810 : _6808;
    assign _1908 = _1783 == _3445;
    assign _1909 = _1782 & _1908;
    assign _6806 = _1909 ? _3746 : _1587;
    assign _6740 = _1783 == _3445;
    assign _6736 = _1773 == _1816;
    assign _6737 = _1770 & _6736;
    assign _6738 = _6737 & _1780;
    assign _6741 = _6738 & _6740;
    assign _6808 = _6741 ? _3746 : _6806;
    assign _6812 = _4760 ? _6811 : _6808;
    assign _250 = _6812;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1916 <= _1587;
        else
            _1916 <= _250;
    end
    assign _1934 = _1916 & _1933;
    assign _1936 = _1934 & _1935;
    assign _6813 = _1936 ? _1922 : _2710;
    assign _251 = _6813;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2710 <= _1831;
        else
            _2710 <= _251;
    end
    assign _2888 = f_pkt_g1 ? _2887 : _2710;
    assign _2891 = f_pkt_g0 ? _2890 : _2888;
    assign _2892 = f_rmw_go ? _2711 : _2891;
    assign _6814 = _2892[3:0];
    assign _252 = _6814;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3142 <= _2789;
        else
            _3142 <= _252;
    end
    always @* begin
        case (_3142)
        0:
            _3159 = _3143;
        1:
            _3159 = _3144;
        2:
            _3159 = _3145;
        3:
            _3159 = _3146;
        4:
            _3159 = _3147;
        5:
            _3159 = _3148;
        6:
            _3159 = _3149;
        7:
            _3159 = _3150;
        8:
            _3159 = _3151;
        9:
            _3159 = _3152;
        10:
            _3159 = _3153;
        11:
            _3159 = _3154;
        12:
            _3159 = _3155;
        13:
            _3159 = _3156;
        14:
            _3159 = _3157;
        default:
            _3159 = _3158;
        endcase
    end
    assign _2845 = _2227 & _1949;
    assign _2846 = _2845 & f_pkt_wv1;
    assign _2329 = f_pkt_addr1 < _1928;
    assign _2330 = ~ _2329;
    assign _2324 = { gnd,
                     _2308 };
    assign _6822 = _367[1:1];
    assign _6823 = ~ _6822;
    assign _6818 = _1880[4:0];
    assign _6820 = _6818 == _3333;
    assign _6815 = _1880[5:5];
    assign _6817 = _6815 == _3746;
    assign _6821 = _6817 & _6820;
    assign _6824 = _6821 & _6823;
    assign _6825 = _6824 ? _1799 : _2321;
    assign _6826 = _4863 ? _6825 : _2321;
    assign _253 = _6826;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2321 <= _1824;
        else
            _2321 <= _253;
    end
    assign _6834 = _367[1:1];
    assign _6835 = ~ _6834;
    assign _6830 = _1880[4:0];
    assign _6832 = _6830 == _3339;
    assign _6827 = _1880[5:5];
    assign _6829 = _6827 == _3746;
    assign _6833 = _6829 & _6832;
    assign _6836 = _6833 & _6835;
    assign _6837 = _6836 ? _1799 : _2317;
    assign _6838 = _4863 ? _6837 : _2317;
    assign _254 = _6838;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2317 <= _1824;
        else
            _2317 <= _254;
    end
    assign _2318 = _2317[3:0];
    assign _2322 = { _2318,
                     _2321 };
    assign _2323 = { gnd,
                     _2322 };
    assign f_pkt_addr1 = _2323 + _2324;
    assign _2326 = f_pkt_addr1[12:12];
    assign _2327 = ~ _2326;
    assign _6846 = _367[1:1];
    assign _6847 = ~ _6846;
    assign _6842 = _1880[4:0];
    assign _6844 = _6842 == _3345;
    assign _6839 = _1880[5:5];
    assign _6841 = _6839 == _3746;
    assign _6845 = _6841 & _6844;
    assign _6848 = _6845 & _6847;
    assign _6849 = _6848 ? _1799 : _2312;
    assign _6850 = _4863 ? _6849 : _2312;
    assign _255 = _6850;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2312 <= _1824;
        else
            _2312 <= _255;
    end
    assign _2309 = _2226[3:0];
    assign _2313 = { _2309,
                     _2312 };
    assign _6864 = _2308 + _6759;
    assign _6861 = _2308 + _6759;
    assign _6859 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6862 = _6859 ? _6861 : _2308;
    assign _2302 = _2300 == _1815;
    assign f_pkt_wr1 = f_rmw_go & _2302;
    assign _6852 = f_pkt_wr1 ? _1587 : f_pkt_wv1;
    assign _6854 = f_pkt_acc1 ? _3746 : _6852;
    assign _6856 = f_spec_we ? _1587 : _6854;
    assign _256 = _6856;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pkt_wv1 <= _1587;
        else
            f_pkt_wv1 <= _256;
    end
    assign _2275 = ~ f_pkt_wv1;
    assign _2304 = _2275 | f_pkt_wr1;
    assign _2270 = _2227 & _1949;
    assign f_pkt_push1 = _2269 & _2270;
    assign _2305 = f_pkt_push1 & _2304;
    assign f_pkt_acc1 = _2305 & _2331;
    assign _6865 = f_pkt_acc1 ? _6864 : _6862;
    assign _6867 = _6858 ? _1831 : _6865;
    assign _257 = _6867;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2308 <= _1831;
        else
            _2308 <= _257;
    end
    assign _2314 = _2308 < _2313;
    assign _2328 = _2314 & _2327;
    assign _2331 = _2328 & _2330;
    assign _2842 = ~ _2841;
    assign _2837 = ~ _2836;
    assign _6875 = _6858 ? _3746 : _2830;
    assign _6877 = _6873 ? _1587 : _6875;
    assign _258 = _6877;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2830 <= _1587;
        else
            _2830 <= _258;
    end
    assign _2826 = ~ _1949;
    assign _2827 = _2227 & _2826;
    assign _2831 = _2827 & _2830;
    assign _2833 = _2831 & _2832;
    assign _2838 = _2833 & _2837;
    assign _2843 = _2838 & _2842;
    assign f_pkt_tx_req1 = _2843 & _2331;
    assign _2847 = f_pkt_tx_req1 | _2846;
    assign _6929 = f_pkt_wr0 ? _1587 : f_pkt_wv0;
    assign _2694 = f_pkt_addr0 < _1928;
    assign _2695 = ~ _2694;
    assign _2689 = { gnd,
                     _2673 };
    assign _6885 = _367[0:0];
    assign _6886 = ~ _6885;
    assign _6881 = _1880[4:0];
    assign _6883 = _6881 == _3333;
    assign _6878 = _1880[5:5];
    assign _6880 = _6878 == _1587;
    assign _6884 = _6880 & _6883;
    assign _6887 = _6884 & _6886;
    assign _6888 = _6887 ? _1799 : _2686;
    assign _6889 = _4863 ? _6888 : _2686;
    assign _259 = _6889;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2686 <= _1824;
        else
            _2686 <= _259;
    end
    assign _6897 = _367[0:0];
    assign _6898 = ~ _6897;
    assign _6893 = _1880[4:0];
    assign _6895 = _6893 == _3339;
    assign _6890 = _1880[5:5];
    assign _6892 = _6890 == _1587;
    assign _6896 = _6892 & _6895;
    assign _6899 = _6896 & _6898;
    assign _6900 = _6899 ? _1799 : _2682;
    assign _6901 = _4863 ? _6900 : _2682;
    assign _260 = _6901;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2682 <= _1824;
        else
            _2682 <= _260;
    end
    assign _2683 = _2682[3:0];
    assign _2687 = { _2683,
                     _2686 };
    assign _2688 = { gnd,
                     _2687 };
    assign f_pkt_addr0 = _2688 + _2689;
    assign _2691 = f_pkt_addr0[12:12];
    assign _2692 = ~ _2691;
    assign _6909 = _367[0:0];
    assign _6910 = ~ _6909;
    assign _6905 = _1880[4:0];
    assign _6907 = _6905 == _3345;
    assign _6902 = _1880[5:5];
    assign _6904 = _6902 == _1587;
    assign _6908 = _6904 & _6907;
    assign _6911 = _6908 & _6910;
    assign _6912 = _6911 ? _1799 : _2677;
    assign _6913 = _4863 ? _6912 : _2677;
    assign _261 = _6913;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2677 <= _1824;
        else
            _2677 <= _261;
    end
    assign _2674 = _2616[3:0];
    assign _2678 = { _2674,
                     _2677 };
    assign _6919 = _2673 + _6759;
    assign _6916 = _2673 + _6759;
    assign _6914 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6917 = _6914 ? _6916 : _2673;
    assign _6920 = f_pkt_acc0 ? _6919 : _6917;
    assign _6922 = _6285 ? _1831 : _6920;
    assign _262 = _6922;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2673 <= _1831;
        else
            _2673 <= _262;
    end
    assign _2679 = _2673 < _2678;
    assign _2693 = _2679 & _2692;
    assign _2696 = _2693 & _2695;
    assign _6925 = f_pkt_g1 ? _1815 : _1816;
    assign _6927 = f_pkt_g0 ? _3675 : _6925;
    assign _263 = _6927;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2300 <= _3675;
        else
            _2300 <= _263;
    end
    assign _2667 = _2300 == _3675;
    assign _2296 = ~ _2295;
    assign f_rmw_go = _2278 & _2296;
    assign f_pkt_wr0 = f_rmw_go & _2667;
    assign _2665 = ~ f_pkt_wv0;
    assign _2669 = _2665 | f_pkt_wr0;
    assign _2660 = _2617 & _2345;
    assign f_pkt_push0 = _2659 & _2660;
    assign _2670 = f_pkt_push0 & _2669;
    assign f_pkt_acc0 = _2670 & _2696;
    assign _6931 = f_pkt_acc0 ? _3746 : _6929;
    assign _6933 = f_spec_we ? _1587 : _6931;
    assign _264 = _6933;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pkt_wv0 <= _1587;
        else
            f_pkt_wv0 <= _264;
    end
    assign _2819 = _2617 & _2345;
    assign _2820 = _2819 & f_pkt_wv0;
    assign _2823 = f_pkt_tx_req0 | _2820;
    assign _2824 = ~ _2823;
    assign _2825 = _2799 & _2824;
    assign f_pkt_g1 = _2825 & _2847;
    assign _6934 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6936 = _6858 ? _1587 : _6934;
    assign _6938 = _6873 ? _1587 : _6936;
    assign _265 = _6938;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2841 <= _1587;
        else
            _2841 <= _265;
    end
    assign _6942 = _2841 ? _3159 : _6941;
    assign _266 = _6942;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6941 <= _1824;
        else
            _6941 <= _266;
    end
    assign _267 = _6941;
    assign _5412 = _5224 == _3375;
    assign _5413 = _5221 & _5412;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5414 <= _644;
        else
            if (_5413)
                _5414 <= _5214;
    end
    assign _5406 = _5224 == _3369;
    assign _5407 = _5221 & _5406;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5408 <= _644;
        else
            if (_5407)
                _5408 <= _5214;
    end
    assign _5400 = _5224 == _3363;
    assign _5401 = _5221 & _5400;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5402 <= _644;
        else
            if (_5401)
                _5402 <= _5214;
    end
    assign _5394 = _5224 == _3357;
    assign _5395 = _5221 & _5394;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5396 <= _644;
        else
            if (_5395)
                _5396 <= _5214;
    end
    assign _5388 = _5224 == _3351;
    assign _5389 = _5221 & _5388;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5390 <= _644;
        else
            if (_5389)
                _5390 <= _5214;
    end
    assign _5382 = _5224 == _3345;
    assign _5383 = _5221 & _5382;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5384 <= _644;
        else
            if (_5383)
                _5384 <= _5214;
    end
    assign _5376 = _5224 == _3339;
    assign _5377 = _5221 & _5376;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5378 <= _644;
        else
            if (_5377)
                _5378 <= _5214;
    end
    assign _5370 = _5224 == _3333;
    assign _5371 = _5221 & _5370;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5372 <= _644;
        else
            if (_5371)
                _5372 <= _5214;
    end
    assign _5364 = _5224 == _3327;
    assign _5365 = _5221 & _5364;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5366 <= _644;
        else
            if (_5365)
                _5366 <= _5214;
    end
    assign _5358 = _5224 == _3321;
    assign _5359 = _5221 & _5358;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5360 <= _644;
        else
            if (_5359)
                _5360 <= _5214;
    end
    assign _5352 = _5224 == _3315;
    assign _5353 = _5221 & _5352;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5354 <= _644;
        else
            if (_5353)
                _5354 <= _5214;
    end
    assign _5346 = _5224 == _3309;
    assign _5347 = _5221 & _5346;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5348 <= _644;
        else
            if (_5347)
                _5348 <= _5214;
    end
    assign _5340 = _5224 == _3303;
    assign _5341 = _5221 & _5340;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5342 <= _644;
        else
            if (_5341)
                _5342 <= _5214;
    end
    assign _5334 = _5224 == _3297;
    assign _5335 = _5221 & _5334;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5336 <= _644;
        else
            if (_5335)
                _5336 <= _5214;
    end
    assign _5328 = _5224 == _3291;
    assign _5329 = _5221 & _5328;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5330 <= _644;
        else
            if (_5329)
                _5330 <= _5214;
    end
    assign _5322 = _5224 == _3285;
    assign _5323 = _5221 & _5322;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5324 <= _644;
        else
            if (_5323)
                _5324 <= _5214;
    end
    assign _5316 = _5224 == _3279;
    assign _5317 = _5221 & _5316;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5318 <= _644;
        else
            if (_5317)
                _5318 <= _5214;
    end
    assign _5310 = _5224 == _3273;
    assign _5311 = _5221 & _5310;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5312 <= _644;
        else
            if (_5311)
                _5312 <= _5214;
    end
    assign _5304 = _5224 == _3267;
    assign _5305 = _5221 & _5304;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5306 <= _644;
        else
            if (_5305)
                _5306 <= _5214;
    end
    assign _5298 = _5224 == _3261;
    assign _5299 = _5221 & _5298;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5300 <= _644;
        else
            if (_5299)
                _5300 <= _5214;
    end
    assign _5292 = _5224 == _3255;
    assign _5293 = _5221 & _5292;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5294 <= _644;
        else
            if (_5293)
                _5294 <= _5214;
    end
    assign _5286 = _5224 == _3249;
    assign _5287 = _5221 & _5286;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5288 <= _644;
        else
            if (_5287)
                _5288 <= _5214;
    end
    assign _5280 = _5224 == _3243;
    assign _5281 = _5221 & _5280;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5282 <= _644;
        else
            if (_5281)
                _5282 <= _5214;
    end
    assign _5274 = _5224 == _3237;
    assign _5275 = _5221 & _5274;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5276 <= _644;
        else
            if (_5275)
                _5276 <= _5214;
    end
    assign _5268 = _5224 == _3231;
    assign _5269 = _5221 & _5268;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5270 <= _644;
        else
            if (_5269)
                _5270 <= _5214;
    end
    assign _5262 = _5224 == _3225;
    assign _5263 = _5221 & _5262;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5264 <= _644;
        else
            if (_5263)
                _5264 <= _5214;
    end
    assign _5256 = _5224 == _3219;
    assign _5257 = _5221 & _5256;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5258 <= _644;
        else
            if (_5257)
                _5258 <= _5214;
    end
    assign _5250 = _5224 == _3213;
    assign _5251 = _5221 & _5250;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5252 <= _644;
        else
            if (_5251)
                _5252 <= _5214;
    end
    assign _5244 = _5224 == _3207;
    assign _5245 = _5221 & _5244;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5246 <= _644;
        else
            if (_5245)
                _5246 <= _5214;
    end
    assign _5238 = _5224 == _3201;
    assign _5239 = _5221 & _5238;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5240 <= _644;
        else
            if (_5239)
                _5240 <= _5214;
    end
    assign _5232 = _5224 == _3195;
    assign _5233 = _5221 & _5232;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5234 <= _644;
        else
            if (_5233)
                _5234 <= _5214;
    end
    assign _6944 = _5224 + _3195;
    assign _6945 = _5221 ? _6944 : _5224;
    assign _268 = _6945;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5224 <= _3189;
        else
            _5224 <= _268;
    end
    assign _5226 = _5224 == _3189;
    assign _5227 = _5221 & _5226;
    assign _6952 = _4446 & _4449;
    assign _6953 = _6952 ? g_byte : _6950;
    assign _6951 = _6947 ? g_byte : _6950;
    assign _6954 = _4453 ? _6953 : _6951;
    assign _269 = _6954;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6950 <= _1824;
        else
            _6950 <= _269;
    end
    assign _7101 = _4446 ? _6950 : g_byte;
    assign _6962 = _6961 ? f_eng_d : _6959;
    assign _6960 = _6956 ? f_eng_d : _6959;
    assign _6963 = _4512 ? _6962 : _6960;
    assign _6964 = _284 ? _6959 : _6963;
    assign _270 = _6964;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6959 <= _1824;
        else
            _6959 <= _270;
    end
    assign _5194 = f_rx_sr[0:0];
    assign _5196 = { _5194,
                     _1811 };
    assign _5192 = f_rx_sr[7:7];
    assign _5193 = { _1811,
                     _5192 };
    assign _5197 = f_rx_msb ? _5196 : _5193;
    assign _5187 = f_rx_sr[1:0];
    assign _5189 = { _5187,
                     _3106 };
    assign _5185 = f_rx_sr[7:6];
    assign _5186 = { _3106,
                     _5185 };
    assign _5190 = f_rx_msb ? _5189 : _5186;
    assign _5180 = f_rx_sr[2:0];
    assign _5182 = { _5180,
                     _3189 };
    assign _5178 = f_rx_sr[7:5];
    assign _5179 = { _3189,
                     _5178 };
    assign _5183 = f_rx_msb ? _5182 : _5179;
    assign _5173 = f_rx_sr[3:0];
    assign _5175 = { _5173,
                     _2789 };
    assign _5171 = f_rx_sr[7:4];
    assign _5172 = { _2789,
                     _5171 };
    assign _5176 = f_rx_msb ? _5175 : _5172;
    assign _5166 = f_rx_sr[4:0];
    assign _5168 = { _5166,
                     _1595 };
    assign _5164 = f_rx_sr[7:3];
    assign _5165 = { _1595,
                     _5164 };
    assign _5169 = f_rx_msb ? _5168 : _5165;
    assign _5159 = f_rx_sr[5:0];
    assign _5161 = { _5159,
                     _3675 };
    assign _5157 = f_rx_sr[7:2];
    assign _5158 = { _3675,
                     _5157 };
    assign _5162 = f_rx_msb ? _5161 : _5158;
    assign _5152 = f_rx_sr[6:0];
    assign _5154 = { _5152,
                     _1587 };
    assign _5150 = f_rx_sr[7:1];
    assign _5151 = { _1587,
                     _5150 };
    assign _5155 = f_rx_msb ? _5154 : _5151;
    assign _6968 = f_a_rx_op == _1816;
    assign _6970 = _6968 ? _3746 : f_rx_msb;
    assign _6966 = f_a_rx_op == _1815;
    assign _6972 = _6966 ? _1587 : _6970;
    assign _6973 = f_act_en ? _6972 : f_rx_msb;
    assign _271 = _6973;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_rx_msb <= _1587;
        else
            f_rx_msb <= _271;
    end
    assign _5148 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5143 = f_rx_n[2:0];
    assign _5144 = _1595 - _5143;
    always @* begin
        case (_5144)
        0:
            _5198 = _5148;
        1:
            _5198 = _5155;
        2:
            _5198 = _5162;
        3:
            _5198 = _5169;
        4:
            _5198 = _5176;
        5:
            _5198 = _5183;
        6:
            _5198 = _5190;
        default:
            _5198 = _5197;
        endcase
    end
    assign _6991 = _6012[3:0];
    assign _6990 = f_rx_sr[3:0];
    assign _6992 = { _6990,
                     _6991 };
    assign _6988 = _6012[1:0];
    assign _6987 = f_rx_sr[5:0];
    assign _6989 = { _6987,
                     _6988 };
    assign _6985 = _6012[0:0];
    assign _6984 = f_rx_sr[6:0];
    assign _6986 = { _6984,
                     _6985 };
    always @* begin
        case (_6006)
        0:
            _6993 = _6986;
        1:
            _6993 = _6989;
        2:
            _6993 = _6992;
        default:
            _6993 = _6012;
        endcase
    end
    assign _6981 = f_rx_sr[7:4];
    assign _6980 = _6012[3:0];
    assign _6982 = { _6980,
                     _6981 };
    assign _6978 = f_rx_sr[7:2];
    assign _6977 = _6012[1:0];
    assign _6979 = { _6977,
                     _6978 };
    assign _6975 = f_rx_sr[7:1];
    always @* begin
        case (_6006)
        0:
            _6011 = _3542;
        1:
            _6011 = _3543;
        2:
            _6011 = _3544;
        default:
            _6011 = _1822;
        endcase
    end
    assign _5991 = _5989[7:4];
    assign _5992 = { _2789,
                     _5991 };
    assign _5987 = _5985[7:2];
    assign _5988 = { _3675,
                     _5987 };
    assign _5983 = _5981[7:1];
    assign _5984 = { _1587,
                     _5983 };
    assign _5977 = _474[2:2];
    assign _5978 = { _5977,
                     _5977 };
    assign _5979 = { _5978,
                     _5978 };
    assign _5980 = { _5979,
                     _5979 };
    assign _5981 = f_pins_s ^ _5980;
    assign _5976 = _5973[0:0];
    assign _5985 = _5976 ? _5984 : _5981;
    assign _5975 = _5973[1:1];
    assign _5989 = _5975 ? _5988 : _5985;
    assign _5974 = _5973[2:2];
    assign _5993 = _5974 ? _5992 : _5989;
    assign _6012 = _5993 & _6011;
    assign _6974 = _6012[0:0];
    assign _6976 = { _6974,
                     _6975 };
    always @* begin
        case (_6006)
        0:
            _6983 = _6976;
        1:
            _6983 = _6979;
        2:
            _6983 = _6982;
        default:
            _6983 = _6012;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6994 = f_rx_sr;
        1:
            _6994 = _6983;
        2:
            _6994 = _6993;
        default:
            _6994 = f_rx_sr;
        endcase
    end
    assign _6995 = f_act_en ? _6994 : f_rx_sr;
    assign _272 = _6995;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_rx_sr <= _1824;
        else
            f_rx_sr <= _272;
    end
    assign _5199 = f_partial ? _5198 : f_rx_sr;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_eng_d <= _1824;
        else
            f_eng_d <= _5199;
    end
    assign _6961 = f_eng_wait & f_eng_push;
    assign _7096 = _6961 ? f_eng_wait : _1587;
    assign _6955 = ~ f_eng_wait;
    assign _6956 = _6955 & f_eng_push;
    assign _7094 = _6956 ? _3746 : f_eng_wait;
    assign _7083 = _7081[3:0];
    assign _6004 = _6000[4:3];
    assign _7008 = _1799[4:0];
    assign _7004 = _1880[3:0];
    assign _7006 = _7004 == _2729;
    assign _7001 = _1880[4:4];
    assign _7002 = ~ _7001;
    assign _6999 = _1880[5:5];
    assign _6997 = _1783 == _1595;
    assign _6998 = _1782 & _6997;
    assign _7000 = _6998 & _6999;
    assign _7003 = _7000 & _7002;
    assign _7007 = _7003 & _7006;
    assign _7009 = _7007 ? _7008 : _6000;
    assign _273 = _7009;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6000 <= _3189;
        else
            _6000 <= _273;
    end
    assign _6001 = _6000[2:0];
    assign _5973 = _5972[2:0];
    assign _6002 = _5973 == _6001;
    assign _6005 = _6002 ? _6004 : _3675;
    assign _5971 = _5963[39:35];
    assign _5970 = _5963[34:30];
    assign _5969 = _5963[29:25];
    assign _5968 = _5963[24:20];
    assign _5967 = _5963[19:15];
    assign _5966 = _5963[14:10];
    assign _5965 = _5963[9:5];
    assign _7023 = _1799[4:0];
    assign _7020 = _1880[2:0];
    assign _7022 = _7020 == _1595;
    assign _7024 = _7022 ? _7023 : _5962;
    assign _7025 = _7019 ? _7024 : _5962;
    assign _274 = _7025;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5962 <= _3189;
        else
            _5962 <= _274;
    end
    assign _7029 = _1799[4:0];
    assign _7026 = _1880[2:0];
    assign _7028 = _7026 == _3409;
    assign _7030 = _7028 ? _7029 : _5959;
    assign _7031 = _7019 ? _7030 : _5959;
    assign _275 = _7031;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5959 <= _3195;
        else
            _5959 <= _275;
    end
    assign _7035 = _1799[4:0];
    assign _7032 = _1880[2:0];
    assign _7034 = _7032 == _3415;
    assign _7036 = _7034 ? _7035 : _5956;
    assign _7037 = _7019 ? _7036 : _5956;
    assign _276 = _7037;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5956 <= _3201;
        else
            _5956 <= _276;
    end
    assign _7041 = _1799[4:0];
    assign _7038 = _1880[2:0];
    assign _7040 = _7038 == _3421;
    assign _7042 = _7040 ? _7041 : _5953;
    assign _7043 = _7019 ? _7042 : _5953;
    assign _277 = _7043;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5953 <= _3207;
        else
            _5953 <= _277;
    end
    assign _7047 = _1799[4:0];
    assign _7044 = _1880[2:0];
    assign _7046 = _7044 == _3427;
    assign _7048 = _7046 ? _7047 : _5950;
    assign _7049 = _7019 ? _7048 : _5950;
    assign _278 = _7049;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5950 <= _3213;
        else
            _5950 <= _278;
    end
    assign _7053 = _1799[4:0];
    assign _7050 = _1880[2:0];
    assign _7052 = _7050 == _3433;
    assign _7054 = _7052 ? _7053 : _5947;
    assign _7055 = _7019 ? _7054 : _5947;
    assign _279 = _7055;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5947 <= _3219;
        else
            _5947 <= _279;
    end
    assign _7059 = _1799[4:0];
    assign _7056 = _1880[2:0];
    assign _7058 = _7056 == _3439;
    assign _7060 = _7058 ? _7059 : _5944;
    assign _7061 = _7019 ? _7060 : _5944;
    assign _280 = _7061;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5944 <= _3225;
        else
            _5944 <= _280;
    end
    assign _7065 = _1799[4:0];
    assign _7062 = _1880[2:0];
    assign _7064 = _7062 == _3445;
    assign _7066 = _7064 ? _7065 : _5941;
    assign _7017 = _1880[3:3];
    assign _7018 = ~ _7017;
    assign _7015 = _1880[4:4];
    assign _7013 = _1880[5:5];
    assign _7011 = _1783 == _1595;
    assign _7012 = _1782 & _7011;
    assign _7014 = _7012 & _7013;
    assign _7016 = _7014 & _7015;
    assign _7019 = _7016 & _7018;
    assign _7067 = _7019 ? _7066 : _5941;
    assign _281 = _7067;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5941 <= _3231;
        else
            _5941 <= _281;
    end
    assign _5963 = { _5941,
                     _5944,
                     _5947,
                     _5950,
                     _5953,
                     _5956,
                     _5959,
                     _5962 };
    assign _5964 = _5963[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5972 = _5964;
        1:
            _5972 = _5965;
        2:
            _5972 = _5966;
        3:
            _5972 = _5967;
        4:
            _5972 = _5968;
        5:
            _5972 = _5969;
        6:
            _5972 = _5970;
        default:
            _5972 = _5971;
        endcase
    end
    assign _5994 = _5972[4:3];
    assign _5996 = _5994 == _3675;
    assign _5997 = ~ _5996;
    assign _6006 = _5997 ? _5994 : _6005;
    always @* begin
        case (_6006)
        0:
            _7080 = _3195;
        1:
            _7080 = _3201;
        2:
            _7080 = _3213;
        default:
            _7080 = _3237;
        endcase
    end
    assign _7075 = { gnd,
                     f_rx_n };
    assign _7081 = _7075 + _7080;
    assign _7082 = _3237 < _7081;
    assign _7085 = _7082 ? _2749 : _7083;
    assign _7071 = f_a_rx_op == _3708;
    assign _7073 = _7071 ? _2789 : f_rx_n;
    assign _7069 = f_a_rx_op == _1816;
    assign _7086 = _7069 ? _7085 : _7073;
    assign _7068 = f_a_rx_op == _1815;
    assign _7087 = _7068 ? _7085 : _7086;
    assign _7088 = f_act_en ? _7087 : f_rx_n;
    assign _282 = _7088;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_rx_n <= _2789;
        else
            f_rx_n <= _282;
    end
    assign _4499 = f_rx_n == _2789;
    assign _4500 = ~ _4499;
    assign _3538 = _1166[102:100];
    assign _3537 = _1160[102:100];
    assign _3536 = _1154[102:100];
    assign _3535 = _499[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3535;
        1:
            f_w_rx_pin = _3536;
        2:
            f_w_rx_pin = _3537;
        default:
            f_w_rx_pin = _3538;
        endcase
    end
    assign _4492 = f_w_rx_pin[0:0];
    assign _4491 = ~ f_entry_now;
    assign f_partial = _4491 & _4492;
    assign _4494 = ~ f_partial;
    assign _4501 = _4494 | _4500;
    assign _3530 = _1166[97:96];
    assign _3529 = _1160[97:96];
    assign _3528 = _1154[97:96];
    assign _3527 = _499[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3527;
        1:
            f_w_rx_op = _3528;
        2:
            f_w_rx_op = _3529;
        default:
            f_w_rx_op = _3530;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3675 : f_w_rx_op;
    assign _4489 = f_a_rx_op == _3708;
    assign _4490 = f_act_en & _4489;
    assign _4502 = _4490 & _4501;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_eng_push <= _1587;
        else
            f_eng_push <= _4502;
    end
    assign _4511 = f_eng_wait | f_eng_push;
    assign _4508 = _4446 | _4449;
    assign _4509 = ~ _4508;
    assign _4507 = ~ _4413;
    assign _4510 = _4507 & _4509;
    assign _4512 = _4510 & _4511;
    assign _7097 = _4512 ? _7096 : _7094;
    assign _6044 = _1733[6:6];
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7091 <= _1587;
        else
            _7091 <= f_viol_now;
    end
    assign _283 = _7091;
    assign _7092 = _283 & _6044;
    assign _284 = _7092;
    assign _7099 = _284 ? _1587 : _7097;
    assign _285 = _7099;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_eng_wait <= _1587;
        else
            f_eng_wait <= _285;
    end
    assign _7100 = f_eng_wait ? _6959 : f_eng_d;
    assign _7102 = _4453 ? _7101 : _7100;
    assign _7103 = _4413 ? g_byte_0 : _7102;
    assign _286 = _7103;
    assign _287 = _286;
    assign _5213 = { gnd,
                     _287 };
    assign _7104 = _6636 ? _1799 : _5211;
    assign _288 = _7104;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5211 <= _1824;
        else
            _5211 <= _288;
    end
    assign _7105 = _1880[15:15];
    assign _6635 = _1783 == _3427;
    assign _6636 = _1782 & _6635;
    assign _7106 = _6636 ? _7105 : _5208;
    assign _289 = _7106;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5208 <= _1587;
        else
            _5208 <= _289;
    end
    assign _5212 = { _5208,
                     _5211 };
    assign _5214 = _316 ? _5213 : _5212;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5228 <= _644;
        else
            if (_5227)
                _5228 <= _5214;
    end
    assign _7112 = _5205 + _3195;
    assign _7109 = ~ f_tx_empty;
    assign _4637 = ~ _1949;
    assign _4638 = _2227 & _4637;
    assign _4639 = ~ _4638;
    assign _4640 = _4636 & _4639;
    assign _4630 = ~ _2345;
    assign _4631 = _2617 & _4630;
    assign _4632 = ~ _4631;
    assign _4633 = _4629 & _4632;
    assign _4641 = _4633 | _4640;
    assign _4591 = f_a_tx_op == _1816;
    assign _4585 = _620[28:27];
    assign _4584 = _580[28:27];
    assign _4586 = _606 ? _4585 : _4584;
    assign _4582 = _1166[95:94];
    assign _4581 = _1160[95:94];
    assign _4580 = _1154[95:94];
    assign _4579 = _499[95:94];
    always @* begin
        case (f_winner)
        0:
            _4583 = _4579;
        1:
            _4583 = _4580;
        2:
            _4583 = _4581;
        default:
            _4583 = _4582;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4586 : _4583;
    assign _4589 = f_a_tx_op == _1815;
    assign _4592 = _4589 | _4591;
    assign _7107 = f_act_en & _4592;
    assign _7108 = _7107 | _4641;
    assign _290 = _7108;
    assign _7110 = _290 & _7109;
    assign _7113 = _7110 ? _7112 : _5205;
    assign _291 = _7113;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _5205 <= _3189;
        else
            _5205 <= _291;
    end
    always @* begin
        case (_5205)
        0:
            _5415 = _5228;
        1:
            _5415 = _5234;
        2:
            _5415 = _5240;
        3:
            _5415 = _5246;
        4:
            _5415 = _5252;
        5:
            _5415 = _5258;
        6:
            _5415 = _5264;
        7:
            _5415 = _5270;
        8:
            _5415 = _5276;
        9:
            _5415 = _5282;
        10:
            _5415 = _5288;
        11:
            _5415 = _5294;
        12:
            _5415 = _5300;
        13:
            _5415 = _5306;
        14:
            _5415 = _5312;
        15:
            _5415 = _5318;
        16:
            _5415 = _5324;
        17:
            _5415 = _5330;
        18:
            _5415 = _5336;
        19:
            _5415 = _5342;
        20:
            _5415 = _5348;
        21:
            _5415 = _5354;
        22:
            _5415 = _5360;
        23:
            _5415 = _5366;
        24:
            _5415 = _5372;
        25:
            _5415 = _5378;
        26:
            _5415 = _5384;
        27:
            _5415 = _5390;
        28:
            _5415 = _5396;
        29:
            _5415 = _5402;
        30:
            _5415 = _5408;
        default:
            _5415 = _5414;
        endcase
    end
    assign _5416 = _5415[7:0];
    assign _6356 = ~ _1949;
    assign _6357 = _2227 & _6356;
    assign _6358 = _6357 ? _267 : _5416;
    assign _292 = _2836;
    assign _4614 = ~ _292;
    assign _4612 = ~ _1949;
    assign _4613 = _2227 & _4612;
    assign _4615 = _4613 ? _4614 : f_tx_empty;
    assign _6360 = _4615 ? _1822 : _6358;
    assign _7120 = g_byte[7:1];
    assign _7121 = { _4738,
                     _7120 };
    assign _7118 = g_byte[6:0];
    assign _7119 = { _7118,
                     _4738 };
    assign _7122 = _6355 ? _7121 : _7119;
    assign _7123 = _2211 ? _7122 : _7117;
    assign _7124 = _2198 ? _7123 : _7117;
    assign _7125 = _2176 ? _7124 : _7117;
    assign _7126 = _4747 ? _7117 : _7125;
    assign _7114 = g_data_left ? _6361 : g_byte;
    assign _7115 = _2175 ? g_byte : _7114;
    assign _7116 = _2251 ? _7115 : g_byte;
    assign _7117 = _2243 ? _7116 : g_byte;
    assign _7127 = _2162 ? _7126 : _7117;
    assign _293 = _7127;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_byte <= _1824;
        else
            g_byte <= _293;
    end
    assign _4609 = g_bitpos == _1595;
    assign _4606 = ~ _2175;
    assign _4607 = _4606 & g_data_left;
    assign _4610 = _4607 & _4609;
    assign _6361 = _4610 ? _6360 : g_byte;
    assign _6362 = _6361[0:0];
    assign _6370 = { _6362,
                     _6363,
                     _6364,
                     _6365,
                     _6366,
                     _6367,
                     _6368,
                     _6369 };
    assign _6355 = _1948[5:5];
    assign _6371 = _6355 ? _6361 : _6370;
    assign _6372 = _6371[0:0];
    assign _7135 = g_bitpos + _3409;
    assign _7136 = _2211 ? _7135 : _7133;
    assign _7137 = _2198 ? _7136 : _7133;
    assign _7138 = _2176 ? _7137 : _7133;
    assign _7139 = _4747 ? _7133 : _7138;
    assign _7129 = g_bitpos + _3409;
    assign _7130 = g_data_left ? _7129 : g_bitpos;
    assign _7131 = _2175 ? g_bitpos : _7130;
    assign _7132 = _2251 ? _7131 : g_bitpos;
    assign _7133 = _2243 ? _7132 : g_bitpos;
    assign _7140 = _2162 ? _7139 : _7133;
    assign _7142 = _3582 ? _1595 : _7140;
    assign _294 = _7142;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_bitpos <= _1595;
        else
            g_bitpos <= _294;
    end
    always @* begin
        case (g_bitpos)
        0:
            _6380 = _6372;
        1:
            _6380 = _6373;
        2:
            _6380 = _6374;
        3:
            _6380 = _6375;
        4:
            _6380 = _6376;
        5:
            _6380 = _6377;
        6:
            _6380 = _6378;
        default:
            _6380 = _6379;
        endcase
    end
    assign _5732 = _1948[7:7];
    assign _7153 = _367[1:1];
    assign _7154 = ~ _7153;
    assign _7149 = _1880[4:0];
    assign _7151 = _7149 == _3261;
    assign _7146 = _1880[5:5];
    assign _7148 = _7146 == _3746;
    assign _7152 = _7148 & _7151;
    assign _7155 = _7152 & _7154;
    assign _7156 = _7155 ? _1799 : _7145;
    assign _7157 = _4863 ? _7156 : _7145;
    assign _295 = _7157;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7145 <= _1824;
        else
            _7145 <= _295;
    end
    assign _7168 = _367[1:1];
    assign _7169 = ~ _7168;
    assign _7164 = _1880[4:0];
    assign _7166 = _7164 == _3267;
    assign _7161 = _1880[5:5];
    assign _7163 = _7161 == _3746;
    assign _7167 = _7163 & _7166;
    assign _7170 = _7167 & _7169;
    assign _7171 = _7170 ? _1799 : _7160;
    assign _7172 = _4863 ? _7171 : _7160;
    assign _296 = _7172;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7160 <= _1824;
        else
            _7160 <= _296;
    end
    assign _7183 = _367[1:1];
    assign _7184 = ~ _7183;
    assign _7179 = _1880[4:0];
    assign _7181 = _7179 == _3273;
    assign _7176 = _1880[5:5];
    assign _7178 = _7176 == _3746;
    assign _7182 = _7178 & _7181;
    assign _7185 = _7182 & _7184;
    assign _7186 = _7185 ? _1799 : _7175;
    assign _7187 = _4863 ? _7186 : _7175;
    assign _297 = _7187;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7175 <= _1824;
        else
            _7175 <= _297;
    end
    assign _7198 = _367[1:1];
    assign _7199 = ~ _7198;
    assign _7194 = _1880[4:0];
    assign _7196 = _7194 == _3279;
    assign _7191 = _1880[5:5];
    assign _7193 = _7191 == _3746;
    assign _7197 = _7193 & _7196;
    assign _7200 = _7197 & _7199;
    assign _7201 = _7200 ? _1799 : _7190;
    assign _7202 = _4863 ? _7201 : _7190;
    assign _298 = _7202;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7190 <= _1824;
        else
            _7190 <= _298;
    end
    assign _7363 = { _7190,
                     _7175,
                     _7160,
                     _7145 };
    assign _7356 = g_crc[30:0];
    assign _7358 = { _7356,
                     _1587 };
    assign _7349 = g_crc[31:31];
    assign _7350 = _4738 ^ _7349;
    assign _7352 = _7350 ? _7329 : _1788;
    assign _7346 = g_crc[30:0];
    assign _7348 = { _7346,
                     _1587 };
    assign _7353 = _7348 ^ _7352;
    assign _7210 = _367[1:1];
    assign _7211 = ~ _7210;
    assign _7206 = _1880[4:0];
    assign _7208 = _7206 == _3321;
    assign _7203 = _1880[5:5];
    assign _7205 = _7203 == _3746;
    assign _7209 = _7205 & _7208;
    assign _7212 = _7209 & _7211;
    assign _7213 = _7212 ? _1799 : _6712;
    assign _7214 = _4863 ? _7213 : _6712;
    assign _299 = _7214;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6712 <= _1824;
        else
            _6712 <= _299;
    end
    assign _6713 = _6712[5:0];
    assign _7342 = g_cnt[5:0];
    assign _7343 = _7342 < _6713;
    assign _7344 = ~ _7343;
    assign _7337 = g_cnt[15:6];
    assign _7339 = _7337 == _1599;
    assign _7340 = ~ _7339;
    assign _7222 = _367[1:1];
    assign _7223 = ~ _7222;
    assign _7218 = _1880[4:0];
    assign _7220 = _7218 == _3231;
    assign _7215 = _1880[5:5];
    assign _7217 = _7215 == _3746;
    assign _7221 = _7217 & _7220;
    assign _7224 = _7221 & _7223;
    assign _7225 = _7224 ? _1799 : _2206;
    assign _7226 = _4863 ? _7225 : _2206;
    assign _300 = _7226;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2206 <= _1824;
        else
            _2206 <= _300;
    end
    assign _5629 = _2206[6:6];
    assign _7336 = ~ _5629;
    assign _7341 = _7336 | _7340;
    assign _7345 = _7341 | _7344;
    assign _7354 = _7345 ? _7353 : _7335;
    assign _7355 = _2198 ? _7354 : _7335;
    assign _7237 = _367[1:1];
    assign _7238 = ~ _7237;
    assign _7233 = _1880[4:0];
    assign _7235 = _7233 == _3225;
    assign _7230 = _1880[5:5];
    assign _7232 = _7230 == _3746;
    assign _7236 = _7232 & _7235;
    assign _7239 = _7236 & _7238;
    assign _7240 = _7239 ? _1799 : _7229;
    assign _7241 = _4863 ? _7240 : _7229;
    assign _301 = _7241;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7229 <= _1824;
        else
            _7229 <= _301;
    end
    assign _7256 = _7229[5:0];
    assign _7251 = g_left - _5751;
    assign _7252 = _5727 ? _7251 : _7249;
    assign _7253 = _2176 ? _7252 : _7249;
    assign _7254 = _4747 ? _7249 : _7253;
    assign _7245 = g_left - _5751;
    assign _7246 = g_data_left ? g_left : _7245;
    assign _7247 = _2175 ? g_left : _7246;
    assign _7248 = _2251 ? _7247 : g_left;
    assign _7249 = _2243 ? _7248 : g_left;
    assign _7255 = _2162 ? _7254 : _7249;
    assign _7257 = _7243 ? _7256 : _7255;
    assign _7259 = _3582 ? _3106 : _7257;
    assign _302 = _7259;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_left <= _3106;
        else
            g_left <= _302;
    end
    assign _2249 = g_left == _3106;
    assign _2250 = ~ _2249;
    assign _5725 = ~ g_data_left;
    assign _5724 = _2162 & _2176;
    assign _5726 = _5724 & _5725;
    assign _5727 = _5726 & _2250;
    assign _7359 = _5727 ? _7358 : _7355;
    assign _7360 = _2176 ? _7359 : _7335;
    assign _7361 = _4747 ? _7335 : _7360;
    assign _7270 = _367[1:1];
    assign _7271 = ~ _7270;
    assign _7266 = _1880[4:0];
    assign _7268 = _7266 == _3237;
    assign _7263 = _1880[5:5];
    assign _7265 = _7263 == _3746;
    assign _7269 = _7265 & _7268;
    assign _7272 = _7269 & _7271;
    assign _7273 = _7272 ? _1799 : _7262;
    assign _7274 = _4863 ? _7273 : _7262;
    assign _303 = _7274;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7262 <= _1824;
        else
            _7262 <= _303;
    end
    assign _7285 = _367[1:1];
    assign _7286 = ~ _7285;
    assign _7281 = _1880[4:0];
    assign _7283 = _7281 == _3243;
    assign _7278 = _1880[5:5];
    assign _7280 = _7278 == _3746;
    assign _7284 = _7280 & _7283;
    assign _7287 = _7284 & _7286;
    assign _7288 = _7287 ? _1799 : _7277;
    assign _7289 = _4863 ? _7288 : _7277;
    assign _304 = _7289;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7277 <= _1824;
        else
            _7277 <= _304;
    end
    assign _7300 = _367[1:1];
    assign _7301 = ~ _7300;
    assign _7296 = _1880[4:0];
    assign _7298 = _7296 == _3249;
    assign _7293 = _1880[5:5];
    assign _7295 = _7293 == _3746;
    assign _7299 = _7295 & _7298;
    assign _7302 = _7299 & _7301;
    assign _7303 = _7302 ? _1799 : _7292;
    assign _7304 = _4863 ? _7303 : _7292;
    assign _305 = _7304;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7292 <= _1824;
        else
            _7292 <= _305;
    end
    assign _7315 = _367[1:1];
    assign _7316 = ~ _7315;
    assign _7311 = _1880[4:0];
    assign _7313 = _7311 == _3255;
    assign _7308 = _1880[5:5];
    assign _7310 = _7308 == _3746;
    assign _7314 = _7310 & _7313;
    assign _7317 = _7314 & _7316;
    assign _7318 = _7317 ? _1799 : _7307;
    assign _7319 = _4863 ? _7318 : _7307;
    assign _306 = _7319;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7307 <= _1824;
        else
            _7307 <= _306;
    end
    assign _7329 = { _7307,
                     _7292,
                     _7277,
                     _7262 };
    assign _7326 = g_crc[31:31];
    assign _7327 = _6382 ^ _7326;
    assign _7330 = _7327 ? _7329 : _1788;
    assign _7323 = g_crc[30:0];
    assign _7325 = { _7323,
                     _1587 };
    assign _7331 = _7325 ^ _7330;
    assign _7320 = g_crc[30:0];
    assign _7322 = { _7320,
                     _1587 };
    assign _7332 = g_data_left ? _7331 : _7322;
    assign _7333 = _2175 ? g_crc : _7332;
    assign _7334 = _2251 ? _7333 : g_crc;
    assign _7335 = _2243 ? _7334 : g_crc;
    assign _7362 = _2162 ? _7361 : _7335;
    assign _7364 = _3582 ? _7363 : _7362;
    assign _7366 = _3586 ? _1788 : _7364;
    assign _307 = _7366;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_crc <= _1788;
        else
            g_crc <= _307;
    end
    assign _5731 = g_crc[31:31];
    assign _5733 = _5731 ^ _5732;
    assign _6381 = g_data_left ? _6380 : _5733;
    assign _6382 = _2175 ? _4744 : _6381;
    assign _7367 = _2251 ? _6382 : g_last;
    assign _7368 = _2243 ? _7367 : g_last;
    assign _7370 = _2162 ? _7369 : _7368;
    assign _7372 = _3582 ? _3746 : _7370;
    assign _308 = _7372;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_last <= vdd;
        else
            g_last <= _308;
    end
    assign _4743 = ~ g_last;
    assign _4740 = _2166 == _1815;
    assign _4744 = _4740 ? _4743 : gnd;
    assign _7374 = _1983 == _1815;
    assign _7375 = _7374 ? _1973 : g_prev;
    assign _7376 = _2162 ? _7375 : g_prev;
    assign _7378 = _3582 ? _3746 : _7376;
    assign _309 = _7378;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_prev <= vdd;
        else
            g_prev <= _309;
    end
    assign _4737 = _1973 == g_prev;
    assign _7379 = _2075 ? _1973 : _4733;
    assign _7380 = _2162 ? _4733 : _7379;
    assign _310 = _7380;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4733 <= _1587;
        else
            _4733 <= _310;
    end
    assign _4729 = ~ _2075;
    assign _7382 = _2075 ? _3746 : _4727;
    assign _7384 = _2162 ? _1587 : _7382;
    assign _7386 = _3582 ? _1587 : _7384;
    assign _311 = _7386;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4727 <= _1587;
        else
            _4727 <= _311;
    end
    assign _4723 = ~ _1957;
    assign _4724 = _1985 & _4723;
    assign _4728 = _4724 & _4727;
    assign _4730 = _4728 & _4729;
    assign _4734 = _4730 ? _4733 : _1973;
    assign _4722 = _1983 == _1815;
    assign _4738 = _4722 ? _4737 : _4734;
    assign _4745 = _4738 == _4744;
    assign _4746 = ~ _4745;
    assign _4747 = _2175 & _4746;
    assign _7397 = _4747 ? _7392 : _7396;
    assign _7388 = g_cnt + _8294;
    assign _7389 = g_data_left ? _7388 : g_cnt;
    assign _7390 = _2175 ? g_cnt : _7389;
    assign _7391 = _2251 ? _7390 : g_cnt;
    assign _7392 = _2243 ? _7391 : g_cnt;
    assign _7398 = _2162 ? _7397 : _7392;
    assign _7400 = _3582 ? _1713 : _7398;
    assign _312 = _7400;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_cnt <= _1713;
        else
            g_cnt <= _312;
    end
    assign g_data_left = g_cnt < _2196;
    assign _2244 = _2175 | g_data_left;
    assign _2251 = _2244 | _2250;
    assign _7417 = _2251 ? _7416 : g_run;
    assign _7418 = _2243 ? _7417 : g_run;
    assign _7436 = _2162 ? _7435 : _7418;
    assign _7438 = _3582 ? _1595 : _7436;
    assign _313 = _7438;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_run <= _1595;
        else
            g_run <= _313;
    end
    assign _2174 = g_run == _2173;
    assign _7446 = _367[1:1];
    assign _7447 = ~ _7446;
    assign _7442 = _1880[4:0];
    assign _7444 = _7442 == _3219;
    assign _7439 = _1880[5:5];
    assign _7441 = _7439 == _3746;
    assign _7445 = _7441 & _7444;
    assign _7448 = _7445 & _7447;
    assign _7449 = _7448 ? _1799 : _2165;
    assign _7450 = _4863 ? _7449 : _2165;
    assign _314 = _7450;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2165 <= _1824;
        else
            _2165 <= _314;
    end
    assign _2166 = _2165[1:0];
    assign _2168 = _2166 == _3675;
    assign _2169 = ~ _2168;
    assign _2175 = _2169 & _2174;
    assign _2176 = ~ _2175;
    assign _2177 = _2162 & _2176;
    assign _2198 = _2177 & g_data_left;
    assign _2211 = _2198 & _2210;
    assign g_rx_push = _2211 & _2216;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_push_r <= _1587;
        else
            g_push_r <= g_rx_push;
    end
    assign _2269 = g_push_r | _2268;
    assign _4449 = _2269 & _4448;
    assign _6946 = ~ _4446;
    assign _6947 = _6946 & _4449;
    assign _7452 = _6947 ? _3746 : _4446;
    assign _7455 = _4453 ? _7454 : _7452;
    assign _315 = _7455;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4446 <= _1587;
        else
            _4446 <= _315;
    end
    assign _4452 = _4446 | _4449;
    assign _4451 = ~ _4413;
    assign _4453 = _4451 & _4452;
    assign _4411 = _2617 & _2345;
    assign _4412 = ~ _4411;
    assign _2654 = ~ g_rx_push_0;
    assign _2648 = g_bitpos_0 + _3409;
    assign _2643 = ~ _2565;
    assign g_tx_bit_0 = _2633 & _2641;
    assign _2644 = g_tx_bit_0 & _2643;
    assign _2645 = _2644 & g_data_left_0;
    assign _2646 = _2601 | _2645;
    assign _2649 = _2646 ? _2648 : g_bitpos_0;
    assign _2651 = _2649 == _1595;
    assign _2652 = ~ _2651;
    assign _2613 = _2612 & _2345;
    assign _2653 = _2613 & _2652;
    assign _2655 = _2653 & _2654;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2658 <= _1587;
        else
            _2658 <= _2655;
    end
    assign _2606 = g_bitpos_0 == _3445;
    assign g_rx_push_0 = _2601 & _2606;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_push_r_0 <= _1587;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2659 = g_push_r_0 | _2658;
    assign _4413 = _2659 & _4412;
    assign _6073 = _4413 | _4453;
    assign _4414 = _1733[3:3];
    assign _6074 = _4414 & _6073;
    assign _316 = _6074;
    assign _5219 = _316 | _5218;
    assign _5221 = _5219 & _5220;
    assign _7456 = _5221 ^ _7110;
    assign _7462 = _7456 ? _7461 : _317;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7465 <= _3106;
        else
            _7465 <= _7462;
    end
    assign _317 = _7465;
    assign f_tx_empty = _317 == _3106;
    assign _4601 = ~ _2345;
    assign _4602 = _2617 & _4601;
    assign _4604 = _4602 ? _4603 : f_tx_empty;
    assign _6423 = _4604 ? _1822 : _6421;
    assign _7472 = g_byte_0[7:1];
    assign _7473 = { _4697,
                     _7472 };
    assign _7470 = g_byte_0[6:0];
    assign _7471 = { _7470,
                     _4697 };
    assign _7474 = _6418 ? _7473 : _7471;
    assign _7475 = _2601 ? _7474 : _7469;
    assign _7476 = _2588 ? _7475 : _7469;
    assign _7477 = _2566 ? _7476 : _7469;
    assign _7478 = _4706 ? _7469 : _7477;
    assign _7466 = g_data_left_0 ? _6424 : g_byte_0;
    assign _7467 = _2565 ? g_byte_0 : _7466;
    assign _7468 = _2641 ? _7467 : g_byte_0;
    assign _7469 = _2633 ? _7468 : g_byte_0;
    assign _7479 = _2552 ? _7478 : _7469;
    assign _318 = _7479;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_byte_0 <= _1824;
        else
            g_byte_0 <= _318;
    end
    assign _6424 = _4599 ? _6423 : g_byte_0;
    assign _6425 = _6424[0:0];
    assign _6433 = { _6425,
                     _6426,
                     _6427,
                     _6428,
                     _6429,
                     _6430,
                     _6431,
                     _6432 };
    assign _6418 = _2344[5:5];
    assign _6434 = _6418 ? _6424 : _6433;
    assign _6435 = _6434[0:0];
    assign _7487 = g_bitpos_0 + _3409;
    assign _2597 = _2596[5:0];
    assign _2593 = g_cnt_0[5:0];
    assign _2598 = _2593 < _2597;
    assign _2599 = ~ _2598;
    assign _2589 = g_cnt_0[15:6];
    assign _2591 = _2589 == _1599;
    assign _2592 = ~ _2591;
    assign _2600 = _2592 | _2599;
    assign _2601 = _2588 & _2600;
    assign _7488 = _2601 ? _7487 : _7485;
    assign _7489 = _2588 ? _7488 : _7485;
    assign _7490 = _2566 ? _7489 : _7485;
    assign _7491 = _4706 ? _7485 : _7490;
    assign _7481 = g_bitpos_0 + _3409;
    assign _7482 = g_data_left_0 ? _7481 : g_bitpos_0;
    assign _7483 = _2565 ? g_bitpos_0 : _7482;
    assign _7484 = _2641 ? _7483 : g_bitpos_0;
    assign _7485 = _2633 ? _7484 : g_bitpos_0;
    assign _7492 = _2552 ? _7491 : _7485;
    assign _7494 = _3625 ? _1595 : _7492;
    assign _319 = _7494;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_bitpos_0 <= _1595;
        else
            g_bitpos_0 <= _319;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _6443 = _6435;
        1:
            _6443 = _6436;
        2:
            _6443 = _6437;
        3:
            _6443 = _6438;
        4:
            _6443 = _6439;
        5:
            _6443 = _6440;
        6:
            _6443 = _6441;
        default:
            _6443 = _6442;
        endcase
    end
    assign _5872 = _2344[7:7];
    assign _7505 = _367[0:0];
    assign _7506 = ~ _7505;
    assign _7501 = _1880[4:0];
    assign _7503 = _7501 == _3261;
    assign _7498 = _1880[5:5];
    assign _7500 = _7498 == _1587;
    assign _7504 = _7500 & _7503;
    assign _7507 = _7504 & _7506;
    assign _7508 = _7507 ? _1799 : _7497;
    assign _7509 = _4863 ? _7508 : _7497;
    assign _320 = _7509;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7497 <= _1824;
        else
            _7497 <= _320;
    end
    assign _7520 = _367[0:0];
    assign _7521 = ~ _7520;
    assign _7516 = _1880[4:0];
    assign _7518 = _7516 == _3267;
    assign _7513 = _1880[5:5];
    assign _7515 = _7513 == _1587;
    assign _7519 = _7515 & _7518;
    assign _7522 = _7519 & _7521;
    assign _7523 = _7522 ? _1799 : _7512;
    assign _7524 = _4863 ? _7523 : _7512;
    assign _321 = _7524;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7512 <= _1824;
        else
            _7512 <= _321;
    end
    assign _7535 = _367[0:0];
    assign _7536 = ~ _7535;
    assign _7531 = _1880[4:0];
    assign _7533 = _7531 == _3273;
    assign _7528 = _1880[5:5];
    assign _7530 = _7528 == _1587;
    assign _7534 = _7530 & _7533;
    assign _7537 = _7534 & _7536;
    assign _7538 = _7537 ? _1799 : _7527;
    assign _7539 = _4863 ? _7538 : _7527;
    assign _322 = _7539;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7527 <= _1824;
        else
            _7527 <= _322;
    end
    assign _7550 = _367[0:0];
    assign _7551 = ~ _7550;
    assign _7546 = _1880[4:0];
    assign _7548 = _7546 == _3279;
    assign _7543 = _1880[5:5];
    assign _7545 = _7543 == _1587;
    assign _7549 = _7545 & _7548;
    assign _7552 = _7549 & _7551;
    assign _7553 = _7552 ? _1799 : _7542;
    assign _7554 = _4863 ? _7553 : _7542;
    assign _323 = _7554;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7542 <= _1824;
        else
            _7542 <= _323;
    end
    assign _7715 = { _7542,
                     _7527,
                     _7512,
                     _7497 };
    assign _7708 = g_crc_0[30:0];
    assign _7710 = { _7708,
                     _1587 };
    assign _7701 = g_crc_0[31:31];
    assign _7702 = _4697 ^ _7701;
    assign _7704 = _7702 ? _7681 : _1788;
    assign _7698 = g_crc_0[30:0];
    assign _7700 = { _7698,
                     _1587 };
    assign _7705 = _7700 ^ _7704;
    assign _7562 = _367[0:0];
    assign _7563 = ~ _7562;
    assign _7558 = _1880[4:0];
    assign _7560 = _7558 == _3321;
    assign _7555 = _1880[5:5];
    assign _7557 = _7555 == _1587;
    assign _7561 = _7557 & _7560;
    assign _7564 = _7561 & _7563;
    assign _7565 = _7564 ? _1799 : _6606;
    assign _7566 = _4863 ? _7565 : _6606;
    assign _324 = _7566;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _6606 <= _1824;
        else
            _6606 <= _324;
    end
    assign _6607 = _6606[5:0];
    assign _7694 = g_cnt_0[5:0];
    assign _7695 = _7694 < _6607;
    assign _7696 = ~ _7695;
    assign _7689 = g_cnt_0[15:6];
    assign _7691 = _7689 == _1599;
    assign _7692 = ~ _7691;
    assign _7574 = _367[0:0];
    assign _7575 = ~ _7574;
    assign _7570 = _1880[4:0];
    assign _7572 = _7570 == _3231;
    assign _7567 = _1880[5:5];
    assign _7569 = _7567 == _1587;
    assign _7573 = _7569 & _7572;
    assign _7576 = _7573 & _7575;
    assign _7577 = _7576 ? _1799 : _2596;
    assign _7578 = _4863 ? _7577 : _2596;
    assign _325 = _7578;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2596 <= _1824;
        else
            _2596 <= _325;
    end
    assign _5778 = _2596[6:6];
    assign _7688 = ~ _5778;
    assign _7693 = _7688 | _7692;
    assign _7697 = _7693 | _7696;
    assign _7706 = _7697 ? _7705 : _7687;
    assign _2567 = _2552 & _2566;
    assign _2588 = _2567 & g_data_left_0;
    assign _7707 = _2588 ? _7706 : _7687;
    assign _7589 = _367[0:0];
    assign _7590 = ~ _7589;
    assign _7585 = _1880[4:0];
    assign _7587 = _7585 == _3225;
    assign _7582 = _1880[5:5];
    assign _7584 = _7582 == _1587;
    assign _7588 = _7584 & _7587;
    assign _7591 = _7588 & _7590;
    assign _7592 = _7591 ? _1799 : _7581;
    assign _7593 = _4863 ? _7592 : _7581;
    assign _326 = _7593;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7581 <= _1824;
        else
            _7581 <= _326;
    end
    assign _7608 = _7581[5:0];
    assign _7603 = g_left_0 - _5751;
    assign _7604 = _5867 ? _7603 : _7601;
    assign _7605 = _2566 ? _7604 : _7601;
    assign _7606 = _4706 ? _7601 : _7605;
    assign _7597 = g_left_0 - _5751;
    assign _7598 = g_data_left_0 ? g_left_0 : _7597;
    assign _7599 = _2565 ? g_left_0 : _7598;
    assign _7600 = _2641 ? _7599 : g_left_0;
    assign _7601 = _2633 ? _7600 : g_left_0;
    assign _7607 = _2552 ? _7606 : _7601;
    assign _7609 = _7595 ? _7608 : _7607;
    assign _7611 = _3625 ? _3106 : _7609;
    assign _327 = _7611;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_left_0 <= _3106;
        else
            g_left_0 <= _327;
    end
    assign _2639 = g_left_0 == _3106;
    assign _2640 = ~ _2639;
    assign _5865 = ~ g_data_left_0;
    assign _5864 = _2552 & _2566;
    assign _5866 = _5864 & _5865;
    assign _5867 = _5866 & _2640;
    assign _7711 = _5867 ? _7710 : _7707;
    assign _2566 = ~ _2565;
    assign _7712 = _2566 ? _7711 : _7687;
    assign _7713 = _4706 ? _7687 : _7712;
    assign _7622 = _367[0:0];
    assign _7623 = ~ _7622;
    assign _7618 = _1880[4:0];
    assign _7620 = _7618 == _3237;
    assign _7615 = _1880[5:5];
    assign _7617 = _7615 == _1587;
    assign _7621 = _7617 & _7620;
    assign _7624 = _7621 & _7623;
    assign _7625 = _7624 ? _1799 : _7614;
    assign _7626 = _4863 ? _7625 : _7614;
    assign _328 = _7626;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7614 <= _1824;
        else
            _7614 <= _328;
    end
    assign _7637 = _367[0:0];
    assign _7638 = ~ _7637;
    assign _7633 = _1880[4:0];
    assign _7635 = _7633 == _3243;
    assign _7630 = _1880[5:5];
    assign _7632 = _7630 == _1587;
    assign _7636 = _7632 & _7635;
    assign _7639 = _7636 & _7638;
    assign _7640 = _7639 ? _1799 : _7629;
    assign _7641 = _4863 ? _7640 : _7629;
    assign _329 = _7641;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7629 <= _1824;
        else
            _7629 <= _329;
    end
    assign _7652 = _367[0:0];
    assign _7653 = ~ _7652;
    assign _7648 = _1880[4:0];
    assign _7650 = _7648 == _3249;
    assign _7645 = _1880[5:5];
    assign _7647 = _7645 == _1587;
    assign _7651 = _7647 & _7650;
    assign _7654 = _7651 & _7653;
    assign _7655 = _7654 ? _1799 : _7644;
    assign _7656 = _4863 ? _7655 : _7644;
    assign _330 = _7656;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7644 <= _1824;
        else
            _7644 <= _330;
    end
    assign _7667 = _367[0:0];
    assign _7668 = ~ _7667;
    assign _7663 = _1880[4:0];
    assign _7665 = _7663 == _3255;
    assign _7660 = _1880[5:5];
    assign _7662 = _7660 == _1587;
    assign _7666 = _7662 & _7665;
    assign _7669 = _7666 & _7668;
    assign _7670 = _7669 ? _1799 : _7659;
    assign _7671 = _4863 ? _7670 : _7659;
    assign _331 = _7671;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _7659 <= _1824;
        else
            _7659 <= _331;
    end
    assign _7681 = { _7659,
                     _7644,
                     _7629,
                     _7614 };
    assign _7678 = g_crc_0[31:31];
    assign _7679 = _6445 ^ _7678;
    assign _7682 = _7679 ? _7681 : _1788;
    assign _7675 = g_crc_0[30:0];
    assign _7677 = { _7675,
                     _1587 };
    assign _7683 = _7677 ^ _7682;
    assign _7672 = g_crc_0[30:0];
    assign _7674 = { _7672,
                     _1587 };
    assign _7684 = g_data_left_0 ? _7683 : _7674;
    assign _7685 = _2565 ? g_crc_0 : _7684;
    assign _7686 = _2641 ? _7685 : g_crc_0;
    assign _7687 = _2633 ? _7686 : g_crc_0;
    assign _7714 = _2552 ? _7713 : _7687;
    assign _7716 = _3625 ? _7715 : _7714;
    assign _7718 = _3629 ? _1788 : _7716;
    assign _332 = _7718;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_crc_0 <= _1788;
        else
            g_crc_0 <= _332;
    end
    assign _5871 = g_crc_0[31:31];
    assign _5873 = _5871 ^ _5872;
    assign _6444 = g_data_left_0 ? _6443 : _5873;
    assign _6445 = _2565 ? _4703 : _6444;
    assign _7719 = _2641 ? _6445 : g_last_0;
    assign _7720 = _2633 ? _7719 : g_last_0;
    assign _7722 = _2552 ? _7721 : _7720;
    assign _7724 = _3625 ? _3746 : _7722;
    assign _333 = _7724;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_last_0 <= vdd;
        else
            g_last_0 <= _333;
    end
    assign _4702 = ~ g_last_0;
    assign _4699 = _2556 == _1815;
    assign _4703 = _4699 ? _4702 : gnd;
    assign _7726 = _2379 == _1815;
    assign _7727 = _7726 ? _2369 : g_prev_0;
    assign _7728 = _2552 ? _7727 : g_prev_0;
    assign _7730 = _3625 ? _3746 : _7728;
    assign _334 = _7730;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _334;
    end
    assign _4696 = _2369 == g_prev_0;
    assign _7731 = _2468 ? _2369 : _4692;
    assign _7732 = _2552 ? _4692 : _7731;
    assign _335 = _7732;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4692 <= _1587;
        else
            _4692 <= _335;
    end
    assign _4688 = ~ _2468;
    assign _7734 = _2468 ? _3746 : _4686;
    assign _7736 = _2552 ? _1587 : _7734;
    assign _7738 = _3625 ? _1587 : _7736;
    assign _336 = _7738;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4686 <= _1587;
        else
            _4686 <= _336;
    end
    assign _4682 = ~ _2353;
    assign _4683 = _2381 & _4682;
    assign _4687 = _4683 & _4686;
    assign _4689 = _4687 & _4688;
    assign _4693 = _4689 ? _4692 : _2369;
    assign _4681 = _2379 == _1815;
    assign _4697 = _4681 ? _4696 : _4693;
    assign _4704 = _4697 == _4703;
    assign _4705 = ~ _4704;
    assign _4706 = _2565 & _4705;
    assign _7749 = _4706 ? _7744 : _7748;
    assign _7740 = g_cnt_0 + _8294;
    assign _7741 = g_data_left_0 ? _7740 : g_cnt_0;
    assign _7742 = _2565 ? g_cnt_0 : _7741;
    assign _7743 = _2641 ? _7742 : g_cnt_0;
    assign _7744 = _2633 ? _7743 : g_cnt_0;
    assign _7750 = _2552 ? _7749 : _7744;
    assign _7752 = _3625 ? _1713 : _7750;
    assign _337 = _7752;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_cnt_0 <= _1713;
        else
            g_cnt_0 <= _337;
    end
    assign g_data_left_0 = g_cnt_0 < _2586;
    assign _2634 = _2565 | g_data_left_0;
    assign _2641 = _2634 | _2640;
    assign _7769 = _2641 ? _7768 : g_run_0;
    assign _7770 = _2633 ? _7769 : g_run_0;
    assign _7788 = _2552 ? _7787 : _7770;
    assign _7790 = _3625 ? _1595 : _7788;
    assign _338 = _7790;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_run_0 <= _1595;
        else
            g_run_0 <= _338;
    end
    assign _2564 = g_run_0 == _2563;
    assign _7798 = _367[0:0];
    assign _7799 = ~ _7798;
    assign _7794 = _1880[4:0];
    assign _7796 = _7794 == _3219;
    assign _7791 = _1880[5:5];
    assign _7793 = _7791 == _1587;
    assign _7797 = _7793 & _7796;
    assign _7800 = _7797 & _7799;
    assign _7801 = _7800 ? _1799 : _2555;
    assign _7802 = _4863 ? _7801 : _2555;
    assign _339 = _7802;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2555 <= _1824;
        else
            _2555 <= _339;
    end
    assign _2556 = _2555[1:0];
    assign _2558 = _2556 == _3675;
    assign _2559 = ~ _2558;
    assign _2565 = _2559 & _2564;
    assign _4595 = ~ _2565;
    assign _4596 = _4595 & g_data_left_0;
    assign _4599 = _4596 & _4598;
    assign _2548 = f_strobes[7:7];
    assign _2547 = f_strobes[6:6];
    assign _2546 = f_strobes[5:5];
    assign _2545 = f_strobes[4:4];
    assign _2544 = f_strobes[3:3];
    assign _2543 = f_strobes[2:2];
    assign _2542 = f_strobes[1:1];
    assign _2541 = f_strobes[0:0];
    assign _2540 = _2350[6:4];
    always @* begin
        case (_2540)
        0:
            f_samp0 = _2541;
        1:
            f_samp0 = _2542;
        2:
            f_samp0 = _2543;
        3:
            f_samp0 = _2544;
        4:
            f_samp0 = _2545;
        5:
            f_samp0 = _2546;
        6:
            f_samp0 = _2547;
        default:
            f_samp0 = _2548;
        endcase
    end
    assign _2537 = ~ _2531;
    assign _2538 = _2534 & _2537;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2534 <= _1587;
        else
            _2534 <= _2531;
    end
    assign _2535 = ~ _2534;
    assign _2527 = _444[7:7];
    assign _2526 = _444[6:6];
    assign _2525 = _444[5:5];
    assign _2524 = _444[4:4];
    assign _2523 = _444[3:3];
    assign _2522 = _444[2:2];
    assign _2521 = _444[1:1];
    assign _2520 = _444[0:0];
    assign _2519 = _2356[2:0];
    always @* begin
        case (_2519)
        0:
            _2528 = _2520;
        1:
            _2528 = _2521;
        2:
            _2528 = _2522;
        3:
            _2528 = _2523;
        4:
            _2528 = _2524;
        5:
            _2528 = _2525;
        6:
            _2528 = _2526;
        default:
            _2528 = _2527;
        endcase
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2531 <= _1587;
        else
            _2531 <= _2528;
    end
    assign _2536 = _2531 & _2535;
    assign _2518 = _2344[2:2];
    assign _2539 = _2518 ? _2538 : _2536;
    assign _2550 = _2352 ? f_samp0 : _2539;
    assign _2629 = g_ph == _1713;
    assign _2493 = _2468 & _2492;
    assign _2494 = _2493 & g_hoff;
    assign _2626 = ~ _2494;
    assign _2625 = ~ _2488;
    assign _2627 = _2625 & _2626;
    assign _2630 = _2627 & _2629;
    assign _2631 = _2384 ? vdd : _2630;
    assign _2632 = _2353 ? _2550 : _2631;
    assign _2623 = ~ _2345;
    assign _2622 = _2341 | _2621;
    assign _2624 = _2622 & _2623;
    assign _2633 = _2624 & _2632;
    assign _4627 = _2633 & _4599;
    assign _4629 = _4627 & _4628;
    assign _7803 = ~ _2345;
    assign _7804 = _2617 & _7803;
    assign _7805 = _7804 & _4629;
    assign _7809 = _7805 ? _1587 : _7807;
    assign _6285 = f_lane_cmd == _3409;
    assign _7811 = _6285 ? _1587 : _7809;
    assign _6281 = f_lane_cmd == _3427;
    assign _6279 = f_lane_cmd == _3415;
    assign _6282 = _6279 | _6281;
    assign _6283 = _6282 | _3479;
    assign _7813 = _6283 ? _1587 : _7811;
    assign _340 = _7813;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2810 <= _1587;
        else
            _2810 <= _340;
    end
    assign _7815 = _2810 | _7814;
    assign _341 = _7815;
    assign _2618 = ~ _2345;
    assign _2619 = _2617 & _2618;
    assign _2620 = _2378 & _2619;
    assign _2621 = _2620 & _341;
    assign _6488 = _2378 & _2376;
    assign _6487 = _2341 | _1038;
    assign _6489 = _6487 | _6488;
    assign _6490 = _6489 | _2621;
    assign _6492 = _6490 & _6491;
    assign _7826 = _6492 ? _7825 : g_ph;
    assign _7828 = _3625 ? _1713 : _7826;
    assign _342 = _7828;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_ph <= _1713;
        else
            g_ph <= _342;
    end
    assign _2489 = g_ph < _2474;
    assign _2419 = _2018[7:7];
    assign _2418 = _2018[6:6];
    assign _2417 = _2018[5:5];
    assign _2416 = _2018[4:4];
    assign _2415 = _2018[3:3];
    assign _2414 = _2018[2:2];
    assign _2413 = _2018[1:1];
    assign _2412 = _2018[0:0];
    always @* begin
        case (_2357)
        0:
            _2420 = _2412;
        1:
            _2420 = _2413;
        2:
            _2420 = _2414;
        3:
            _2420 = _2415;
        4:
            _2420 = _2416;
        5:
            _2420 = _2417;
        6:
            _2420 = _2418;
        default:
            _2420 = _2419;
        endcase
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2423 <= _1587;
        else
            _2423 <= _2420;
    end
    assign _2424 = _2423 == _2369;
    assign _2443 = ~ g_hoff;
    assign _2444 = _2443 & _2424;
    assign _2492 = _2444 ? _2491 : _2489;
    assign _2483 = _2448[17:0];
    assign _2481 = _2448[18:18];
    assign _2482 = ~ _2481;
    assign _2484 = { _2482,
                     _2483 };
    assign _2479 = _2476[17:0];
    assign _2470 = _2395[15:1];
    assign _2471 = { _1587,
                     _2470 };
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2474 <= _1713;
        else
            _2474 <= _2471;
    end
    assign _2476 = { gnd,
                     _2474,
                     _1815 };
    assign _2477 = _2476[18:18];
    assign _2478 = ~ _2477;
    assign _2480 = { _2478,
                     _2479 };
    assign _2485 = _2480 < _2484;
    assign _7829 = _2485 | _2492;
    assign _7830 = _2468 & _7829;
    assign _7835 = _7830 ? _7834 : _7833;
    assign _7837 = _3625 ? _1587 : _7835;
    assign _343 = _7837;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_hoff <= _1587;
        else
            g_hoff <= _343;
    end
    assign _2426 = g_hoff & _2425;
    assign _2442 = _2426 ? _2441 : _2440;
    assign _2448 = { _2442,
                     _2447,
                     vdd };
    assign _2449 = _2448[18:18];
    assign _2450 = ~ _2449;
    assign _2452 = { _2450,
                     _2451 };
    assign _2407 = _2404[17:0];
    assign _2400 = { _1595,
                     _2395 };
    assign _7845 = _367[0:0];
    assign _7846 = ~ _7845;
    assign _7841 = _1880[4:0];
    assign _7843 = _7841 == _3189;
    assign _7838 = _1880[5:5];
    assign _7840 = _7838 == _1587;
    assign _7844 = _7840 & _7843;
    assign _7847 = _7844 & _7846;
    assign _7848 = _7847 ? _1799 : _2394;
    assign _7849 = _4863 ? _7848 : _2394;
    assign _344 = _7849;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2394 <= _1824;
        else
            _2394 <= _344;
    end
    assign _7857 = _367[0:0];
    assign _7858 = ~ _7857;
    assign _7853 = _1880[4:0];
    assign _7855 = _7853 == _3195;
    assign _7850 = _1880[5:5];
    assign _7852 = _7850 == _1587;
    assign _7856 = _7852 & _7855;
    assign _7859 = _7856 & _7858;
    assign _7860 = _7859 ? _1799 : _2391;
    assign _7861 = _4863 ? _7860 : _2391;
    assign _345 = _7861;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2391 <= _1824;
        else
            _2391 <= _345;
    end
    assign _2395 = { _2391,
                     _2394 };
    assign _2396 = _2395[15:1];
    assign _2398 = { _3675,
                     _2396,
                     _3675 };
    assign _2401 = _2398 - _2400;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2404 <= _2067;
        else
            _2404 <= _2401;
    end
    assign _2405 = _2404[18:18];
    assign _2406 = ~ _2405;
    assign _2408 = { _2406,
                     _2407 };
    assign _2453 = _2408 < _2452;
    assign _2467 = _2453 & _2466;
    assign _1038 = g_mode == _3708;
    assign _2386 = _2341 | _1038;
    assign _2385 = _2376 & _2381;
    assign _2387 = _2385 & _2386;
    assign _2468 = _2387 & _2467;
    assign _2486 = _2468 & _2485;
    assign _2488 = _2486 & _2487;
    assign _2514 = _2488 ? _2513 : _2512;
    assign _2379 = _2344[4:3];
    assign _2381 = _2379 == _1816;
    assign _2382 = ~ _2381;
    assign _2378 = g_mode == _1815;
    assign _2383 = _2378 | _2382;
    assign _2375 = ~ _2353;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2372 <= _1587;
        else
            _2372 <= _2369;
    end
    assign _2365 = _444[7:7];
    assign _2364 = _444[6:6];
    assign _2363 = _444[5:5];
    assign _2362 = _444[4:4];
    assign _2361 = _444[3:3];
    assign _2360 = _444[2:2];
    assign _2359 = _444[1:1];
    assign _2358 = _444[0:0];
    assign _7869 = _367[0:0];
    assign _7870 = ~ _7869;
    assign _7865 = _1880[4:0];
    assign _7867 = _7865 == _3213;
    assign _7862 = _1880[5:5];
    assign _7864 = _7862 == _1587;
    assign _7868 = _7864 & _7867;
    assign _7871 = _7868 & _7870;
    assign _7872 = _7871 ? _1799 : _2356;
    assign _7873 = _4863 ? _7872 : _2356;
    assign _346 = _7873;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2356 <= _1824;
        else
            _2356 <= _346;
    end
    assign _2357 = _2356[5:3];
    always @* begin
        case (_2357)
        0:
            _2366 = _2358;
        1:
            _2366 = _2359;
        2:
            _2366 = _2360;
        3:
            _2366 = _2361;
        4:
            _2366 = _2362;
        5:
            _2366 = _2363;
        6:
            _2366 = _2364;
        default:
            _2366 = _2365;
        endcase
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2369 <= _1587;
        else
            _2369 <= _2366;
    end
    assign _2373 = _2369 ^ _2372;
    assign _2374 = _2345 & _2373;
    assign _2376 = _2374 & _2375;
    assign _2384 = _2376 & _2383;
    assign _2517 = _2384 ? _2516 : _2514;
    assign _2352 = _2345 & _2351;
    assign _2353 = _2347 | _2352;
    assign _2551 = _2353 ? _2550 : _2517;
    assign _2346 = _2341 & _2345;
    assign _2552 = _2346 & _2551;
    assign _7935 = _2552 ? _7934 : _7883;
    assign _2612 = f_lane_cmd == _3415;
    assign _7937 = _2612 ? _3675 : _7935;
    assign _7595 = f_lane_cmd == _3421;
    assign _7944 = _7595 ? _7943 : _7937;
    assign _3625 = f_lane_cmd == _3409;
    assign _7951 = _3625 ? _7950 : _7944;
    assign _3628 = f_lane_cmd == _3427;
    assign _3629 = _3628 | _3479;
    assign _7953 = _3629 ? _3675 : _7951;
    assign _347 = _7953;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_mode <= _3675;
        else
            g_mode <= _347;
    end
    assign _2341 = g_mode == _1816;
    assign _2347 = _2344[1:1];
    assign _3634 = ~ _2347;
    assign _3632 = _2350[0:0];
    assign _3631 = ~ _2345;
    assign _3633 = _3631 & _3632;
    assign _3635 = _3633 & _3634;
    assign _3637 = _3635 & _2341;
    assign _3641 = _3637 & g_ck_slot_0;
    assign _3642 = _3641 & _2551;
    assign f_strobe0 = _3642 & _3643;
    assign _7954 = f_strobe0 | f_strobe1;
    assign _348 = _7954;
    assign _7992 = f_strobes[6:0];
    assign _7993 = { _7992,
                     _348 };
    assign _7987 = f_lane_cmd == _3433;
    assign _7988 = _7987 & _1949;
    assign _7989 = _7988 & _1955;
    assign _7962 = _367[0:0];
    assign _7963 = ~ _7962;
    assign _7958 = _1880[4:0];
    assign _7960 = _7958 == _3357;
    assign _7955 = _1880[5:5];
    assign _7957 = _7955 == _1587;
    assign _7961 = _7957 & _7960;
    assign _7964 = _7961 & _7963;
    assign _7965 = _7964 ? _1799 : _2350;
    assign _7966 = _4863 ? _7965 : _2350;
    assign _349 = _7966;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2350 <= _1824;
        else
            _2350 <= _349;
    end
    assign _2351 = _2350[3:3];
    assign _7974 = _367[0:0];
    assign _7975 = ~ _7974;
    assign _7970 = _1880[4:0];
    assign _7972 = _7970 == _3207;
    assign _7967 = _1880[5:5];
    assign _7969 = _7967 == _1587;
    assign _7973 = _7969 & _7972;
    assign _7976 = _7973 & _7975;
    assign _7977 = _7976 ? _1799 : _2344;
    assign _7978 = _4863 ? _7977 : _2344;
    assign _350 = _7978;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2344 <= _1824;
        else
            _2344 <= _350;
    end
    assign _2345 = _2344[0:0];
    assign _7983 = f_lane_cmd == _3409;
    assign _7984 = _7983 & _2345;
    assign _7985 = _7984 & _2351;
    assign _7990 = _7985 | _7989;
    assign _7980 = f_lane_cmd == _3427;
    assign _7981 = _7980 | _3479;
    assign _7991 = _7981 | _7990;
    assign _351 = _7991;
    assign _7995 = _351 ? _1824 : _7993;
    assign _352 = _7995;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_strobes <= _1824;
        else
            f_strobes <= _352;
    end
    assign _2151 = f_strobes[0:0];
    assign _2147 = _1954[6:4];
    always @* begin
        case (_2147)
        0:
            f_samp1 = _2151;
        1:
            f_samp1 = _2152;
        2:
            f_samp1 = _2153;
        3:
            f_samp1 = _2154;
        4:
            f_samp1 = _2155;
        5:
            f_samp1 = _2156;
        6:
            f_samp1 = _2157;
        default:
            f_samp1 = _2158;
        endcase
    end
    assign _2144 = ~ _2138;
    assign _2145 = _2141 & _2144;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2141 <= _1587;
        else
            _2141 <= _2138;
    end
    assign _2142 = ~ _2141;
    assign _2134 = _444[7:7];
    assign _2133 = _444[6:6];
    assign _2132 = _444[5:5];
    assign _2131 = _444[4:4];
    assign _2130 = _444[3:3];
    assign _2129 = _444[2:2];
    assign _2128 = _444[1:1];
    assign _2127 = _444[0:0];
    assign _2126 = _1960[2:0];
    always @* begin
        case (_2126)
        0:
            _2135 = _2127;
        1:
            _2135 = _2128;
        2:
            _2135 = _2129;
        3:
            _2135 = _2130;
        4:
            _2135 = _2131;
        5:
            _2135 = _2132;
        6:
            _2135 = _2133;
        default:
            _2135 = _2134;
        endcase
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2138 <= _1587;
        else
            _2138 <= _2135;
    end
    assign _2143 = _2138 & _2142;
    assign _2125 = _1948[2:2];
    assign _2146 = _2125 ? _2145 : _2143;
    assign _2160 = _1956 ? f_samp1 : _2146;
    assign _2239 = g_ph_0 == _1713;
    assign _2100 = _2075 & _2099;
    assign _2101 = _2100 & g_hoff_0;
    assign _2236 = ~ _2101;
    assign _2235 = ~ _2095;
    assign _2237 = _2235 & _2236;
    assign _2240 = _2237 & _2239;
    assign _2241 = _1988 ? vdd : _2240;
    assign _2242 = _1957 ? _2160 : _2241;
    assign _2233 = ~ _1949;
    assign _2232 = _1945 | _2231;
    assign _2234 = _2232 & _2233;
    assign _2243 = _2234 & _2242;
    assign _4634 = _2243 & _4610;
    assign _4636 = _4634 & _4635;
    assign _7996 = ~ _1949;
    assign _7997 = _2227 & _7996;
    assign _7998 = _7997 & _4636;
    assign _8002 = _7998 ? _1587 : _8000;
    assign _6858 = f_lane_cmd == _3433;
    assign _8004 = _6858 ? _1587 : _8002;
    assign _6871 = f_lane_cmd == _3427;
    assign _6869 = f_lane_cmd == _3439;
    assign _6872 = _6869 | _6871;
    assign _6873 = _6872 | _3479;
    assign _8006 = _6873 ? _1587 : _8004;
    assign _353 = _8006;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2836 <= _1587;
        else
            _2836 <= _353;
    end
    assign _8008 = _2836 | _8007;
    assign _354 = _8008;
    assign _2228 = ~ _1949;
    assign _8016 = _367[1:1];
    assign _8017 = ~ _8016;
    assign _8012 = _1880[4:0];
    assign _8014 = _8012 == _3351;
    assign _8009 = _1880[5:5];
    assign _8011 = _8009 == _3746;
    assign _8015 = _8011 & _8014;
    assign _8018 = _8015 & _8017;
    assign _8019 = _8018 ? _1799 : _2226;
    assign _8020 = _4863 ? _8019 : _2226;
    assign _355 = _8020;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2226 <= _1824;
        else
            _2226 <= _355;
    end
    assign _2227 = _2226[7:7];
    assign _2229 = _2227 & _2228;
    assign _2230 = _1982 & _2229;
    assign _2231 = _2230 & _354;
    assign _6306 = _1982 & _1980;
    assign _6305 = _1945 | _1052;
    assign _6307 = _6305 | _6306;
    assign _6308 = _6307 | _2231;
    assign _6310 = _6308 & _6309;
    assign _8031 = _6310 ? _8030 : g_ph_0;
    assign _8033 = _3582 ? _1713 : _8031;
    assign _356 = _8033;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_ph_0 <= _1713;
        else
            g_ph_0 <= _356;
    end
    assign _2096 = g_ph_0 < _2081;
    assign _2026 = _2018[7:7];
    assign _2025 = _2018[6:6];
    assign _2024 = _2018[5:5];
    assign _2023 = _2018[4:4];
    assign _2022 = _2018[3:3];
    assign _2021 = _2018[2:2];
    assign _2020 = _2018[1:1];
    assign _358 = pins_hn;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2018 <= _1824;
        else
            _2018 <= _358;
    end
    assign _2019 = _2018[0:0];
    always @* begin
        case (_1961)
        0:
            _2027 = _2019;
        1:
            _2027 = _2020;
        2:
            _2027 = _2021;
        3:
            _2027 = _2022;
        4:
            _2027 = _2023;
        5:
            _2027 = _2024;
        6:
            _2027 = _2025;
        default:
            _2027 = _2026;
        endcase
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2030 <= _1587;
        else
            _2030 <= _2027;
    end
    assign _2031 = _2030 == _1973;
    assign _2050 = ~ g_hoff_0;
    assign _2051 = _2050 & _2031;
    assign _2099 = _2051 ? _2098 : _2096;
    assign _2090 = _2055[17:0];
    assign _2088 = _2055[18:18];
    assign _2089 = ~ _2088;
    assign _2091 = { _2089,
                     _2090 };
    assign _2086 = _2083[17:0];
    assign _2077 = _1999[15:1];
    assign _2078 = { _1587,
                     _2077 };
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2081 <= _1713;
        else
            _2081 <= _2078;
    end
    assign _2083 = { gnd,
                     _2081,
                     _1815 };
    assign _2084 = _2083[18:18];
    assign _2085 = ~ _2084;
    assign _2087 = { _2085,
                     _2086 };
    assign _2092 = _2087 < _2091;
    assign _8034 = _2092 | _2099;
    assign _8035 = _2075 & _8034;
    assign _8040 = _8035 ? _8039 : _8038;
    assign _8042 = _3582 ? _1587 : _8040;
    assign _359 = _8042;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_hoff_0 <= _1587;
        else
            g_hoff_0 <= _359;
    end
    assign _2033 = g_hoff_0 & _2032;
    assign _2049 = _2033 ? _2048 : _2047;
    assign _2055 = { _2049,
                     _2054,
                     vdd };
    assign _2056 = _2055[18:18];
    assign _2057 = ~ _2056;
    assign _2059 = { _2057,
                     _2058 };
    assign _2011 = _2008[17:0];
    assign _2004 = { _1595,
                     _1999 };
    assign _8050 = _367[1:1];
    assign _8051 = ~ _8050;
    assign _8046 = _1880[4:0];
    assign _8048 = _8046 == _3189;
    assign _8043 = _1880[5:5];
    assign _8045 = _8043 == _3746;
    assign _8049 = _8045 & _8048;
    assign _8052 = _8049 & _8051;
    assign _8053 = _8052 ? _1799 : _1998;
    assign _8054 = _4863 ? _8053 : _1998;
    assign _360 = _8054;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1998 <= _1824;
        else
            _1998 <= _360;
    end
    assign _8062 = _367[1:1];
    assign _8063 = ~ _8062;
    assign _8058 = _1880[4:0];
    assign _8060 = _8058 == _3195;
    assign _8055 = _1880[5:5];
    assign _8057 = _8055 == _3746;
    assign _8061 = _8057 & _8060;
    assign _8064 = _8061 & _8063;
    assign _8065 = _8064 ? _1799 : _1995;
    assign _8066 = _4863 ? _8065 : _1995;
    assign _361 = _8066;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1995 <= _1824;
        else
            _1995 <= _361;
    end
    assign _1999 = { _1995,
                     _1998 };
    assign _2000 = _1999[15:1];
    assign _2002 = { _3675,
                     _2000,
                     _3675 };
    assign _2005 = _2002 - _2004;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2008 <= _2067;
        else
            _2008 <= _2005;
    end
    assign _2009 = _2008[18:18];
    assign _2010 = ~ _2009;
    assign _2012 = { _2010,
                     _2011 };
    assign _2060 = _2012 < _2059;
    assign _2074 = _2060 & _2073;
    assign _1052 = g_mode_0 == _3708;
    assign _1990 = _1945 | _1052;
    assign _1989 = _1980 & _1985;
    assign _1991 = _1989 & _1990;
    assign _2075 = _1991 & _2074;
    assign _2093 = _2075 & _2092;
    assign _2095 = _2093 & _2094;
    assign _2121 = _2095 ? _2120 : _2119;
    assign _1983 = _1948[4:3];
    assign _1985 = _1983 == _1816;
    assign _1986 = ~ _1985;
    assign _1987 = _1982 | _1986;
    assign _1979 = ~ _1957;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1976 <= _1587;
        else
            _1976 <= _1973;
    end
    assign _1969 = _444[7:7];
    assign _1968 = _444[6:6];
    assign _1967 = _444[5:5];
    assign _1966 = _444[4:4];
    assign _1965 = _444[3:3];
    assign _1964 = _444[2:2];
    assign _1963 = _444[1:1];
    assign _1962 = _444[0:0];
    assign _8074 = _367[1:1];
    assign _8075 = ~ _8074;
    assign _8070 = _1880[4:0];
    assign _8072 = _8070 == _3213;
    assign _8067 = _1880[5:5];
    assign _8069 = _8067 == _3746;
    assign _8073 = _8069 & _8072;
    assign _8076 = _8073 & _8075;
    assign _8077 = _8076 ? _1799 : _1960;
    assign _8078 = _4863 ? _8077 : _1960;
    assign _362 = _8078;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1960 <= _1824;
        else
            _1960 <= _362;
    end
    assign _1961 = _1960[5:3];
    always @* begin
        case (_1961)
        0:
            _1970 = _1962;
        1:
            _1970 = _1963;
        2:
            _1970 = _1964;
        3:
            _1970 = _1965;
        4:
            _1970 = _1966;
        5:
            _1970 = _1967;
        6:
            _1970 = _1968;
        default:
            _1970 = _1969;
        endcase
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1973 <= _1587;
        else
            _1973 <= _1970;
    end
    assign _1977 = _1973 ^ _1976;
    assign _1978 = _1949 & _1977;
    assign _1980 = _1978 & _1979;
    assign _1988 = _1980 & _1987;
    assign _2124 = _1988 ? _2123 : _2121;
    assign _8086 = _367[1:1];
    assign _8087 = ~ _8086;
    assign _8082 = _1880[4:0];
    assign _8084 = _8082 == _3357;
    assign _8079 = _1880[5:5];
    assign _8081 = _8079 == _3746;
    assign _8085 = _8081 & _8084;
    assign _8088 = _8085 & _8087;
    assign _8089 = _8088 ? _1799 : _1954;
    assign _8090 = _4863 ? _8089 : _1954;
    assign _363 = _8090;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1954 <= _1824;
        else
            _1954 <= _363;
    end
    assign _1955 = _1954[3:3];
    assign _1956 = _1949 & _1955;
    assign _1951 = _1948[1:1];
    assign _1957 = _1951 | _1956;
    assign _2161 = _1957 ? _2160 : _2124;
    assign _8098 = _367[1:1];
    assign _8099 = ~ _8098;
    assign _8094 = _1880[4:0];
    assign _8096 = _8094 == _3207;
    assign _8091 = _1880[5:5];
    assign _8093 = _8091 == _3746;
    assign _8097 = _8093 & _8096;
    assign _8100 = _8097 & _8099;
    assign _8101 = _8100 ? _1799 : _1948;
    assign _8102 = _4863 ? _8101 : _1948;
    assign _364 = _8102;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1948 <= _1824;
        else
            _1948 <= _364;
    end
    assign _1949 = _1948[0:0];
    assign _1945 = g_mode_0 == _1816;
    assign _1950 = _1945 & _1949;
    assign _2162 = _1950 & _2161;
    assign _8168 = _2162 ? _8167 : _8116;
    assign _2222 = f_lane_cmd == _3439;
    assign _8170 = _2222 ? _3675 : _8168;
    assign _7243 = f_lane_cmd == _3445;
    assign _8177 = _7243 ? _8176 : _8170;
    assign _3582 = f_lane_cmd == _3433;
    assign _8184 = _3582 ? _8183 : _8177;
    assign _3522 = _1166[90:88];
    assign _3521 = _1160[90:88];
    assign _3520 = _1154[90:88];
    assign _3519 = _499[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3519;
        1:
            f_w_tx_pin = _3520;
        2:
            f_w_tx_pin = _3521;
        default:
            f_w_tx_pin = _3522;
        endcase
    end
    assign _3515 = _1166[87:87];
    assign _3514 = _1160[87:87];
    assign _3513 = _1154[87:87];
    assign _3512 = _499[87:87];
    always @* begin
        case (f_winner)
        0:
            _3516 = _3512;
        1:
            _3516 = _3513;
        2:
            _3516 = _3514;
        default:
            _3516 = _3515;
        endcase
    end
    assign _8103 = ~ _3516;
    assign _8104 = _1730 & _8103;
    assign _8106 = _8104 ? f_w_tx_pin : _1595;
    assign f_lane_cmd = _8106;
    assign _3585 = f_lane_cmd == _3427;
    assign _3586 = _3585 | _3479;
    assign _8186 = _3586 ? _3675 : _8184;
    assign _366 = _8186;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            g_mode_0 <= _3675;
        else
            g_mode_0 <= _366;
    end
    assign _1982 = g_mode_0 == _1815;
    assign _2832 = _1982 | _1945;
    assign _8187 = { _2832,
                     _2806 };
    assign _367 = _8187;
    assign _8195 = _367[0:0];
    assign _8196 = ~ _8195;
    assign _8191 = _1880[4:0];
    assign _8193 = _8191 == _3351;
    assign _8188 = _1880[5:5];
    assign _8190 = _8188 == _1587;
    assign _8194 = _8190 & _8193;
    assign _8197 = _8194 & _8196;
    assign _8198 = _8197 ? _1799 : _2616;
    assign _4862 = _1783 == _3439;
    assign _4863 = _1782 & _4862;
    assign _8199 = _4863 ? _8198 : _2616;
    assign _368 = _8199;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2616 <= _1824;
        else
            _2616 <= _368;
    end
    assign _2617 = _2616[7:7];
    assign _2801 = _2617 & _2800;
    assign _2805 = _2801 & _2804;
    assign _2807 = _2805 & _2806;
    assign _2812 = _2807 & _2811;
    assign _2817 = _2812 & _2816;
    assign f_pkt_tx_req0 = _2817 & _2696;
    assign _2821 = f_pkt_tx_req0 | _2820;
    assign f_pkt_g0 = _2799 & _2821;
    assign _8200 = f_pkt_g0 & _2820;
    assign _8202 = _8200 | _8201;
    assign _8204 = _8202 | _8203;
    assign _8206 = f_spec_we ? _1587 : _8204;
    assign _369 = _8206;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2278 <= _1587;
        else
            _2278 <= _369;
    end
    assign _2798 = ~ _2278;
    assign _8210 = f_pf_n + _3409;
    assign _8211 = _8208 ? _8210 : f_pf_n;
    assign _8213 = _5081 ? _1595 : _8211;
    assign _8214 = _6271 ? _1595 : _8213;
    assign _370 = _8214;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pf_n <= _1595;
        else
            f_pf_n <= _370;
    end
    assign _2284 = f_pf_n[2:2];
    assign _2285 = ~ _2284;
    assign _2280 = f_beat_r < _3427;
    assign _2286 = _606 ? _2285 : _2280;
    assign f_fetch_rd = f_in_fetch & _2286;
    assign _2288 = f_fetch_rd | f_sweeping;
    assign _2295 = _2288 | f_store_we;
    assign _2797 = ~ _2295;
    assign _2799 = _2797 & _2798;
    assign _2864 = _2799 & _2863;
    assign _2867 = _2864 & _2866;
    assign _2869 = _2867 & _2868;
    assign _2870 = _2869 & f_in_eval;
    assign _2871 = _2870 & _589;
    assign _2872 = _2871 & f_pf_on;
    assign _2875 = _2872 & _2874;
    assign _8208 = _2875 | _8207;
    assign _8216 = _5081 ? _1587 : _8208;
    assign _8217 = _6271 ? _1587 : _8216;
    assign _371 = _8217;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pf_infl <= _1587;
        else
            f_pf_infl <= _371;
    end
    assign _8221 = f_pf_infl & _8220;
    assign _8222 = _8221 ? _395 : f_shadow0;
    assign _372 = _8222;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_shadow0 <= _1902;
        else
            f_shadow0 <= _372;
    end
    assign _620 = f_shadow0[63:0];
    assign _6152 = _620[26:24];
    assign _6151 = _580[26:24];
    assign _6153 = _606 ? _6152 : _6151;
    assign _6149 = _1166[93:91];
    assign _6148 = _1160[93:91];
    assign _6147 = _1154[93:91];
    assign _6146 = _499[93:91];
    always @* begin
        case (f_winner)
        0:
            _6150 = _6146;
        1:
            _6150 = _6147;
        2:
            _6150 = _6148;
        default:
            _6150 = _6149;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6153 : _6150;
    assign _8223 = f_a_rst[1:1];
    assign _8224 = f_act_en & _8223;
    assign _8240 = _8224 ? _8239 : _8237;
    assign _8242 = _3476 ? _1713 : _8240;
    assign _373 = _8242;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _532 <= _1713;
        else
            _532 <= _373;
    end
    assign _1198 = _1154[25:24];
    always @* begin
        case (_1198)
        0:
            _1199 = f_clk0;
        1:
            _1199 = _532;
        2:
            _1199 = _535;
        default:
            _1199 = _535;
        endcase
    end
    assign _1201 = _1199 == _1584;
    assign _1292 = _1201 ? _1291 : _1288;
    assign _515 = { f_in_eval,
                    f_in_eval };
    assign _516 = { _515,
                    _515 };
    assign _517 = { _516,
                    _516 };
    assign _1166 = f_rec[511:400];
    assign f_chgmask3 = _1166[23:16];
    assign _1160 = f_rec[399:288];
    assign f_chgmask2 = _1160[23:16];
    assign f_chgmask0 = _499[23:16];
    always @* begin
        case (f_winner)
        0:
            _8249 = f_chgmask0;
        1:
            _8249 = f_chgmask1;
        2:
            _8249 = f_chgmask2;
        default:
            _8249 = f_chgmask3;
        endcase
    end
    assign _8250 = _1730 ? _8249 : _1824;
    assign _8251 = ~ _8250;
    assign f_watch = _580[57:50];
    assign _8246 = ~ f_watch;
    assign _8247 = f_changed_all & _8246;
    assign _8252 = _8247 & _8251;
    assign _8243 = _474[0:0];
    assign _8244 = f_in_eval & _8243;
    assign _8253 = _8244 ? _8252 : _1824;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8256 <= _1824;
        else
            _8256 <= _8253;
    end
    assign f_kept = _8256;
    assign _518 = f_kept & _517;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _450 <= _1824;
        else
            _450 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _450;
    assign _8258 = _432 == _1816;
    assign _8260 = _8258 ? _1824 : f_changed;
    assign _8257 = _432 == _1815;
    assign _8261 = _8257 ? f_changed_all : _8260;
    assign _8263 = _3476 ? _1824 : _8261;
    assign _375 = _8263;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_changed <= _1824;
        else
            f_changed <= _375;
    end
    assign _514 = f_changed | f_chg_now;
    assign f_changed_all = _514 | _518;
    assign _1192 = f_changed_all & f_chgmask1;
    assign _1194 = _1192 == _1824;
    assign _1195 = ~ _1194;
    assign f_chgmask1 = _1154[23:16];
    assign _1191 = f_chgmask1 == _1824;
    assign _1196 = _1191 | _1195;
    assign _1185 = _1154[7:0];
    assign _1183 = _1154[15:8];
    assign _377 = pins_in;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _444 <= _1824;
        else
            _444 <= _377;
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pins_s <= _1824;
        else
            f_pins_s <= _444;
    end
    assign _1184 = f_pins_s ^ _1183;
    assign _1186 = _1184 & _1185;
    assign _1188 = _1186 == _1824;
    assign _1154 = f_rec[287:176];
    assign f_valid1 = _1154[111:111];
    assign _1189 = f_valid1 & _1188;
    assign _1197 = _1189 & _1196;
    assign _1293 = _1197 & _1292;
    assign _1303 = _1293 & _1302;
    assign _1342 = _1303 & _1341;
    assign _1343 = f_in_eval & _1342;
    assign _1347 = _1343 & _1346;
    assign f_fire1 = _1347 & _1181;
    assign _1519 = f_fire1 ? _1815 : _1517;
    assign f_winner = f_fire0 ? _3675 : _1519;
    always @* begin
        case (f_winner)
        0:
            _8273 = _5035;
        1:
            _8273 = _5039;
        2:
            _8273 = _5044;
        default:
            _8273 = _5049;
        endcase
    end
    assign _8274 = _8273 == _604;
    assign _8275 = ~ _8274;
    assign _8276 = _8275 ? _8273 : _604;
    assign _8267 = _3476 ? _3468 : _8266;
    assign _378 = _8267;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8266 <= _3106;
        else
            _8266 <= _378;
    end
    assign f_policy = _580[59:58];
    assign _8270 = f_policy == _1816;
    assign _8271 = _8270 ? _8266 : _604;
    assign _8272 = f_viol_now ? _8271 : _604;
    assign _8277 = _1730 ? _8276 : _8272;
    assign _8268 = _432 == _1816;
    assign _8278 = _8268 ? _8277 : _604;
    assign _8279 = _3476 ? _3463 : _8278;
    assign _379 = _8279;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _604 <= _3106;
        else
            _604 <= _379;
    end
    assign _5035 = _499[110:105];
    assign _5036 = _5035 == _604;
    assign _5037 = ~ _5036;
    assign _5038 = f_valid0 & _5037;
    assign _5043 = _5038 | _5042;
    assign _5048 = _5043 | _5047;
    assign _5053 = _5048 | _5052;
    assign _5034 = f_in_eval & _589;
    assign _5054 = _5034 & _5053;
    assign _5081 = _5054 & _5080;
    assign _8281 = _5081 ? _3746 : f_pf_on;
    assign _6269 = ~ _606;
    assign _6270 = f_in_fetch & _6269;
    assign _6268 = _3476 | _618;
    assign _6271 = _6268 | _6270;
    assign _8283 = _6271 ? _1587 : _8281;
    assign _380 = _8283;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_pf_on <= _1587;
        else
            f_pf_on <= _380;
    end
    assign _8284 = ~ _618;
    assign _8285 = _606 & _8284;
    assign _381 = _8285;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _592 <= _1587;
        else
            _592 <= _381;
    end
    assign _589 = _474[1:1];
    assign _593 = _589 | _592;
    assign _587 = f_beat_r == _1595;
    assign _588 = f_in_fetch & _587;
    assign _594 = _588 & _593;
    assign _598 = _594 & f_pf_on;
    assign _606 = _598 & _605;
    assign _618 = _606 & _617;
    assign _3481 = f_beat_r == _3427;
    assign _3482 = f_in_fetch & _3481;
    assign f_entry_now = _3482 | _618;
    assign f_act_en = f_entry_now | _1730;
    assign _8287 = f_act_en & _8286;
    assign _8303 = _8287 ? _8302 : _8300;
    assign _8305 = _3476 ? _1713 : _8303;
    assign _382 = _8305;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_clk0 <= _1713;
        else
            f_clk0 <= _382;
    end
    assign _3070 = _580[33:32];
    always @* begin
        case (_3070)
        0:
            _3071 = f_clk0;
        1:
            _3071 = _532;
        2:
            _3071 = _535;
        default:
            _3071 = _535;
        endcase
    end
    assign _3069 = _580[49:34];
    assign _3072 = _3069 < _3071;
    assign _580 = f_rec[63:0];
    assign _3067 = _580[31:31];
    assign _3065 = ~ _1730;
    assign _3066 = f_in_eval & _3065;
    assign _3068 = _3066 & _3067;
    assign _3073 = _3068 & _3072;
    assign _3078 = _3073 & _3077;
    assign _3100 = _3078 | f_unexp_now;
    assign f_viol_now = _3100 | f_amb_now;
    assign _8311 = f_viol_now ? _8310 : f_beat_r;
    assign _8314 = _1730 ? _8313 : _8311;
    assign _8307 = _432 == _1816;
    assign _8315 = _8307 ? _8314 : f_beat_r;
    assign _8306 = _432 == _1815;
    assign _8320 = _8306 ? _8319 : _8315;
    assign _8322 = _3476 ? _1595 : _8320;
    assign _383 = _8322;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_beat_r <= _1595;
        else
            f_beat_r <= _383;
    end
    assign _547 = f_beat_r == _1595;
    assign f_in_fetch = _432 == _1815;
    assign _548 = f_in_fetch & _547;
    assign _8327 = _548 ? _1531 : _8326;
    assign _8323 = _432 == _1815;
    assign _8328 = _8323 ? _8327 : _488;
    assign _384 = _8328;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _488 <= _1902;
        else
            _488 <= _384;
    end
    assign f_rec = { _488,
                     _491,
                     _494,
                     _497 };
    assign _499 = f_rec[175:64];
    assign f_valid0 = _499[111:111];
    assign _507 = f_valid0 & _506;
    assign _525 = _507 & _524;
    assign _951 = _525 & _950;
    assign _1092 = _951 & _1091;
    assign _1139 = _1092 & _1138;
    assign f_in_eval = _432 == _1816;
    assign _1140 = f_in_eval & _1139;
    assign _1149 = _1140 & _1148;
    assign f_fire0 = _1149 & _1181;
    assign _1615 = f_fire0 | f_fire1;
    assign _1616 = _1615 | f_fire2;
    assign _1730 = _1616 | f_fire3;
    assign _8609 = _1730 ? _8608 : _8606;
    assign _8594 = _432 == _3708;
    assign _8596 = _8594 ? _3675 : _432;
    assign _8592 = _432 == _1816;
    assign _8610 = _8592 ? _8609 : _8596;
    assign _8591 = _432 == _1815;
    assign _8613 = _8591 ? _8612 : _8610;
    assign _8331 = _1799[1:1];
    assign _8330 = _4552 == _2789;
    assign _8332 = _8330 ? _8331 : _1587;
    assign _8333 = _4550 ? _8332 : _1587;
    assign _385 = _8333;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3479 <= _1587;
        else
            _3479 <= _385;
    end
    assign _8615 = _3479 ? _3675 : _8613;
    assign _8335 = _4552 == _2784;
    assign _8336 = _8335 ? _1799 : _1733;
    assign _8337 = _4550 ? _8336 : _1733;
    assign _386 = _8337;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1733 <= _1824;
        else
            _1733 <= _386;
    end
    assign _1734 = _1733[2:2];
    assign _8346 = _1880[3:0];
    assign _8348 = _8346 == _2724;
    assign _8343 = _1880[4:4];
    assign _8344 = ~ _8343;
    assign _8341 = _1880[5:5];
    assign _8339 = _1783 == _1595;
    assign _8340 = _1782 & _8339;
    assign _8342 = _8340 & _8341;
    assign _8345 = _8342 & _8344;
    assign _8349 = _8345 & _8348;
    assign _8350 = _8349 ? _1799 : _474;
    assign _387 = _8350;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _474 <= _1824;
        else
            _474 <= _387;
    end
    assign _3473 = _474[5:5];
    assign _3474 = _3473 & _1734;
    assign _3475 = ~ _3474;
    assign _8353 = _1799[5:0];
    assign _8352 = _4552 == _2774;
    assign _8354 = _8352 ? _8353 : _3468;
    assign _8355 = _4550 ? _8354 : _3468;
    assign _388 = _8355;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3468 <= _3106;
        else
            _3468 <= _388;
    end
    assign _3469 = { gnd,
                     _3468 };
    assign _3470 = _3469 < _1926;
    assign _8358 = _1799[5:0];
    assign _8357 = _4552 == _2779;
    assign _8359 = _8357 ? _8358 : _3463;
    assign _8360 = _4550 ? _8359 : _3463;
    assign _389 = _8360;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3463 <= _3106;
        else
            _3463 <= _389;
    end
    assign gnd = 1'b0;
    assign _3464 = { gnd,
                     _3463 };
    assign _3465 = _3464 < _1926;
    assign _3471 = _3465 & _3470;
    assign _8367 = _8366 ? _1799 : _8363;
    assign _8368 = _4657 ? _8367 : _8363;
    assign _390 = _8368;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8363 <= _1824;
        else
            _8363 <= _390;
    end
    assign _8375 = _8374 ? _1799 : _8371;
    assign _8376 = _4657 ? _8375 : _8371;
    assign _391 = _8376;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8371 <= _1824;
        else
            _8371 <= _391;
    end
    assign _8383 = _8382 ? _1799 : _8379;
    assign _8384 = _4657 ? _8383 : _8379;
    assign _392 = _8384;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8379 <= _1824;
        else
            _8379 <= _392;
    end
    assign _8391 = _8390 ? _1799 : _8387;
    assign _8392 = _4657 ? _8391 : _8387;
    assign _393 = _8392;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8387 <= _1824;
        else
            _8387 <= _393;
    end
    assign _8580 = { _8387,
                     _8379,
                     _8371,
                     _8363 };
    assign _8578 = 32'b11111111111111111111111111111111;
    assign _8507 = 32'b11101101101110001000001100100000;
    assign _8505 = _8499[31:1];
    assign _8506 = { _1587,
                     _8505 };
    assign _8508 = _8506 ^ _8507;
    assign _8502 = _8499[31:1];
    assign _8503 = { _1587,
                     _8502 };
    assign _8495 = _8489[31:1];
    assign _8496 = { _1587,
                     _8495 };
    assign _8498 = _8496 ^ _8507;
    assign _8492 = _8489[31:1];
    assign _8493 = { _1587,
                     _8492 };
    assign _8485 = _8479[31:1];
    assign _8486 = { _1587,
                     _8485 };
    assign _8488 = _8486 ^ _8507;
    assign _8482 = _8479[31:1];
    assign _8483 = { _1587,
                     _8482 };
    assign _8475 = _8469[31:1];
    assign _8476 = { _1587,
                     _8475 };
    assign _8478 = _8476 ^ _8507;
    assign _8472 = _8469[31:1];
    assign _8473 = { _1587,
                     _8472 };
    assign _8465 = _8459[31:1];
    assign _8466 = { _1587,
                     _8465 };
    assign _8468 = _8466 ^ _8507;
    assign _8462 = _8459[31:1];
    assign _8463 = { _1587,
                     _8462 };
    assign _8455 = _8449[31:1];
    assign _8456 = { _1587,
                     _8455 };
    assign _8458 = _8456 ^ _8507;
    assign _8452 = _8449[31:1];
    assign _8453 = { _1587,
                     _8452 };
    assign _8445 = _8439[31:1];
    assign _8446 = { _1587,
                     _8445 };
    assign _8448 = _8446 ^ _8507;
    assign _8442 = _8439[31:1];
    assign _8443 = { _1587,
                     _8442 };
    assign _8435 = _8429[31:1];
    assign _8436 = { _1587,
                     _8435 };
    assign _8438 = _8436 ^ _8507;
    assign _8432 = _8429[31:1];
    assign _8433 = { _1587,
                     _8432 };
    assign _8426 = _395[127:120];
    assign _8425 = _395[119:112];
    assign _8424 = _395[111:104];
    assign _8423 = _395[103:96];
    assign _8422 = _395[95:88];
    assign _8421 = _395[87:80];
    assign _8420 = _395[79:72];
    assign _8419 = _395[71:64];
    assign _8418 = _395[63:56];
    assign _8417 = _395[55:48];
    assign _8416 = _395[47:40];
    assign _8415 = _395[39:32];
    assign _8414 = _395[31:24];
    assign _8413 = _395[23:16];
    assign _8412 = _395[15:8];
    assign _395 = ram_rec_rdata;
    assign _8411 = _395[7:0];
    assign _8408 = f_sw_cnt[3:0];
    assign _8410 = _8408 - _2784;
    always @* begin
        case (_8410)
        0:
            _8427 = _8411;
        1:
            _8427 = _8412;
        2:
            _8427 = _8413;
        3:
            _8427 = _8414;
        4:
            _8427 = _8415;
        5:
            _8427 = _8416;
        6:
            _8427 = _8417;
        7:
            _8427 = _8418;
        8:
            _8427 = _8419;
        9:
            _8427 = _8420;
        10:
            _8427 = _8421;
        11:
            _8427 = _8422;
        12:
            _8427 = _8423;
        13:
            _8427 = _8424;
        14:
            _8427 = _8425;
        default:
            _8427 = _8426;
        endcase
    end
    assign _8428 = { _479,
                     _8427 };
    assign _8405 = f_sw_cnt == _1602;
    assign _8406 = ~ _8405;
    assign _8510 = _8406 ? _8509 : _8403;
    assign _8403 = _8398 ? _8578 : _8401;
    assign _8511 = f_sweeping ? _8510 : _8403;
    assign _396 = _8511;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8401 <= _8578;
        else
            _8401 <= _396;
    end
    assign _8429 = _8401 ^ _8428;
    assign _8430 = _8429[0:0];
    assign _8439 = _8430 ? _8438 : _8433;
    assign _8440 = _8439[0:0];
    assign _8449 = _8440 ? _8448 : _8443;
    assign _8450 = _8449[0:0];
    assign _8459 = _8450 ? _8458 : _8453;
    assign _8460 = _8459[0:0];
    assign _8469 = _8460 ? _8468 : _8463;
    assign _8470 = _8469[0:0];
    assign _8479 = _8470 ? _8478 : _8473;
    assign _8480 = _8479[0:0];
    assign _8489 = _8480 ? _8488 : _8483;
    assign _8490 = _8489[0:0];
    assign _8499 = _8490 ? _8498 : _8493;
    assign _8500 = _8499[0:0];
    assign _8509 = _8500 ? _8508 : _8503;
    assign _8579 = _8509 ^ _8578;
    assign f_sw_match = _8579 == _8580;
    assign _8582 = f_sw_last ? f_sw_match : _8577;
    assign _8584 = _8565 ? _1587 : _8582;
    assign _2293 = ~ f_sweeping;
    assign _2292 = _2291 & _434;
    assign f_store_we = _2292 & _2293;
    assign _8572 = f_store_we | _8562;
    assign _8573 = _8572 | f_spec_we;
    assign _8575 = _8573 ? _1587 : f_image_valid;
    assign _8577 = _8398 ? _1587 : _8575;
    assign _1924 = 7'b1000000;
    assign _8524 = _1924 < _8514;
    assign _8518 = _1799[6:0];
    assign _8519 = _8517 ? _8518 : _8514;
    assign _8520 = _4657 ? _8519 : _8514;
    assign _397 = _8520;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8514 <= _1811;
        else
            _8514 <= _397;
    end
    assign _8522 = _8514 == _1811;
    assign _8525 = _8522 | _8524;
    assign _8527 = _8525 ? _1924 : _8514;
    assign _8528 = f_spec_we ? _8527 : _1926;
    assign _398 = _8528;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1926 <= _1924;
        else
            _1926 <= _398;
    end
    assign _1928 = { _1926,
                     _3106 };
    assign _8531 = 13'b0000000000001;
    assign _8532 = f_sw_cnt + _8531;
    assign _8530 = _8398 ? _1602 : f_sw_cnt;
    assign _8533 = f_sweeping ? _8532 : _8530;
    assign _399 = _8533;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_sw_cnt <= _1602;
        else
            f_sw_cnt <= _399;
    end
    assign f_sw_last = f_sw_cnt == _1928;
    assign _8568 = f_sw_last ? _1587 : _8558;
    assign _8515 = _1880[3:0];
    assign _8517 = _8515 == _2719;
    assign _8536 = _8517 ? _3746 : _1587;
    assign _8537 = _4657 ? _8536 : _1587;
    assign _400 = _8537;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _4782 <= _1587;
        else
            _4782 <= _400;
    end
    assign f_spec_we = _4782 & _434;
    assign _8364 = _1880[3:0];
    assign _8366 = _8364 == _2749;
    assign _8540 = _8366 ? _3746 : _1587;
    assign _8372 = _1880[3:0];
    assign _8374 = _8372 == _2744;
    assign _8542 = _8374 ? _3746 : _8540;
    assign _8380 = _1880[3:0];
    assign _8382 = _8380 == _2739;
    assign _8544 = _8382 ? _3746 : _8542;
    assign _8388 = _1880[3:0];
    assign _8390 = _8388 == _2734;
    assign _8546 = _8390 ? _3746 : _8544;
    assign _4656 = _1880[4:4];
    assign _4653 = _1880[5:5];
    assign _4654 = ~ _4653;
    assign _4651 = _1783 == _1595;
    assign _4652 = _1782 & _4651;
    assign _4655 = _4652 & _4654;
    assign _4657 = _4655 & _4656;
    assign _8547 = _4657 ? _8546 : _1587;
    assign _401 = _8547;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8562 <= _1587;
        else
            _8562 <= _401;
    end
    assign _2880 = _1880[3:0];
    assign _2882 = _2880 == _2713;
    assign _8550 = _2882 ? _3746 : _1587;
    assign _1899 = _1783 == _3409;
    assign _1900 = _1782 & _1899;
    assign _8551 = _1900 ? _8550 : _1587;
    assign _402 = _8551;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _2291 <= _1587;
        else
            _2291 <= _402;
    end
    assign _8559 = _3456 | _2291;
    assign _8563 = _8559 | _8562;
    assign _8564 = _8563 | f_spec_we;
    assign _8565 = f_sweeping & _8564;
    assign _8570 = _8565 ? _1587 : _8568;
    assign _8397 = ~ f_sweeping;
    assign _8554 = _1799[4:4];
    assign _8553 = _4552 == _2789;
    assign _8555 = _8553 ? _8554 : _1587;
    assign _8556 = _4550 ? _8555 : _1587;
    assign _403 = _8556;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8395 <= _1587;
        else
            _8395 <= _403;
    end
    assign _8396 = _8395 & _434;
    assign _8398 = _8396 & _8397;
    assign _8558 = _8398 ? _3746 : f_sweeping;
    assign _8571 = f_sweeping ? _8570 : _8558;
    assign _404 = _8571;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_sweeping <= _1587;
        else
            f_sweeping <= _404;
    end
    assign _8585 = f_sweeping ? _8584 : _8577;
    assign _405 = _8585;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            f_image_valid <= _1587;
        else
            f_image_valid <= _405;
    end
    assign _8588 = _1799[0:0];
    assign _4552 = _1880[3:0];
    assign _8587 = _4552 == _2789;
    assign _8589 = _8587 ? _8588 : _1587;
    assign _4548 = _1880[4:4];
    assign _4549 = ~ _4548;
    assign _4545 = _1880[5:5];
    assign _4546 = ~ _4545;
    assign _4543 = _1783 == _1595;
    assign _1781 = ~ _1780;
    assign _1776 = _1770 & _1775;
    assign _1782 = _1776 & _1781;
    assign _4544 = _1782 & _4543;
    assign _4547 = _4544 & _4546;
    assign _4550 = _4547 & _4549;
    assign _8590 = _4550 ? _8589 : _1587;
    assign _406 = _8590;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _3456 <= _1587;
        else
            _3456 <= _406;
    end
    assign _3460 = _3456 & f_image_valid;
    assign _3472 = _3460 & _3471;
    assign _3476 = _3472 & _3475;
    assign _8617 = _3476 ? _1815 : _8615;
    assign _407 = _8617;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _432 <= _3675;
        else
            _432 <= _407;
    end
    assign _434 = _432 == _3675;
    assign _3060 = ~ _434;
    assign _408 = _3060;
    assign _8684 = { _408,
                     _145,
                     _143,
                     _136,
                     _8682,
                     _8683,
                     _133,
                     _132 };
    assign _8681 = _1880[3:0];
    always @* begin
        case (_8681)
        0:
            _8698 = _8684;
        1:
            _8698 = _1733;
        2:
            _8698 = _8686;
        3:
            _8698 = _8688;
        4:
            _8698 = _2915;
        5:
            _8698 = _1021;
        6:
            _8698 = _8689;
        7:
            _8698 = _8691;
        8:
            _8698 = _8692;
        9:
            _8698 = _8693;
        10:
            _8698 = _8694;
        11:
            _8698 = _8695;
        12:
            _8698 = _8696;
        13:
            _8698 = _8697;
        14:
            _8698 = _6114;
        default:
            _8698 = _6107;
        endcase
    end
    assign _8680 = _1880[4:4];
    assign _8716 = _8680 ? _8715 : _8698;
    assign _8679 = _1880[5:5];
    assign _8736 = _8679 ? _8735 : _8716;
    assign _8677 = _1880[4:4];
    assign _8636 = _1880[15:3];
    assign _8638 = { _8636,
                     _1595 };
    assign _8635 = _1880 + _8294;
    assign _8630 = _1880[2:0];
    assign _8632 = _8630 == _3433;
    assign _8629 = _1783 == _3421;
    assign _8633 = _8629 & _8632;
    assign _8639 = _8633 ? _8638 : _8635;
    assign _8625 = _1880[15:8];
    assign _8626 = { _8625,
                     _1799 };
    assign _8622 = _1880[7:0];
    assign _8623 = { _1799,
                     _8622 };
    assign _8621 = _1773 == _1815;
    assign _8624 = _8621 ? _8623 : _1880;
    assign _8619 = _1773 == _1816;
    assign _8627 = _8619 ? _8626 : _8624;
    assign _8640 = _1775 ? _8639 : _8627;
    assign _8641 = _1770 ? _8640 : _1880;
    assign _409 = _8641;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1880 <= _1713;
        else
            _1880 <= _409;
    end
    assign _8676 = _1880[5:5];
    assign _8678 = _8676 & _8677;
    assign _8765 = _8678 ? _8764 : _8736;
    assign _1783 = _1779[2:0];
    always @* begin
        case (_1783)
        0:
            _8789 = _8765;
        1:
            _8789 = _1824;
        2:
            _8789 = _8772;
        3:
            _8789 = _8782;
        4:
            _8789 = _1824;
        5:
            _8789 = _8785;
        6:
            _8789 = _1824;
        default:
            _8789 = _8788;
        endcase
    end
    assign _411 = mosi;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1795 <= _1587;
        else
            _1795 <= _411;
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1798 <= _1587;
        else
            _1798 <= _1795;
    end
    assign _8642 = _1799[6:0];
    assign _8643 = _1764 ? _8642 : _1792;
    assign _412 = _8643;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1792 <= _1811;
        else
            _1792 <= _412;
    end
    assign _1799 = { _1792,
                     _1798 };
    assign _8649 = _1773 == _3675;
    assign _8650 = _8649 ? _1799 : _1779;
    assign _8651 = _1770 ? _8650 : _1779;
    assign _8653 = _8647 ? _1824 : _8651;
    assign _413 = _8653;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1779 <= _1824;
        else
            _1779 <= _413;
    end
    assign _1780 = _1779[7:7];
    assign _8658 = _1773 + _1815;
    assign _8655 = _1773 == _3708;
    assign _8656 = ~ _8655;
    assign _8659 = _8656 ? _8658 : _1773;
    assign _1769 = _1767 == _3445;
    assign _1770 = _1764 & _1769;
    assign _8660 = _1770 ? _8659 : _1773;
    assign _8662 = _8647 ? _3675 : _8660;
    assign _414 = _8662;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1773 <= _3675;
        else
            _1773 <= _414;
    end
    assign _1775 = _1773 == _3708;
    assign _8674 = _1775 & _1780;
    assign _8790 = _8674 ? _8789 : _1824;
    assign _8671 = _8670[6:0];
    assign _8673 = { _8671,
                     _1587 };
    assign _8664 = _1767 + _3409;
    assign _1763 = ~ _1762;
    assign _1759 = _1752 & _1758;
    assign _1764 = _1759 & _1763;
    assign _8665 = _1764 ? _8664 : _1767;
    assign _8667 = _8647 ? _1595 : _8665;
    assign _415 = _8667;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1767 <= _1595;
        else
            _1767 <= _415;
    end
    assign _4765 = _1767 == _1595;
    assign _8791 = _4765 ? _8790 : _8673;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1762 <= _1587;
        else
            _1762 <= _1758;
    end
    assign _417 = sck;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1755 <= _1587;
        else
            _1755 <= _417;
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1758 <= _1587;
        else
            _1758 <= _1755;
    end
    assign _4758 = ~ _1758;
    assign _4759 = _1752 & _4758;
    assign _4760 = _4759 & _1762;
    assign _8792 = _4760 ? _8791 : _8670;
    assign _8646 = ~ _1751;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8645 <= vdd;
        else
            _8645 <= _1751;
    end
    assign _8647 = _8645 & _8646;
    assign _8796 = _8647 ? _8795 : _8792;
    assign _418 = _8796;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _8670 <= _1824;
        else
            _8670 <= _418;
    end
    assign _8797 = _8670[7:7];
    assign vdd = 1'b1;
    assign _420 = clear;
    assign _422 = clock;
    assign _424 = cs_n;
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1749 <= vdd;
        else
            _1749 <= _424;
    end
    always @(posedge _422 or posedge _420) begin
        if (_420)
            _1751 <= vdd;
        else
            _1751 <= _1749;
    end
    assign _1752 = ~ _1751;
    assign _8798 = _1752 & _8797;
    assign tr_gap = f_tr_gap;
    assign miso = _8798;
    assign irq = _3133;
    assign viol = _3104;
    assign entry = f_in_fetch;
    assign dbg = _3099;
    assign pins_out = _3047;
    assign pins_oe = _3045;
    assign ram_rec_addr = _2909;
    assign ram_rec_re = _2876;
    assign ram_rec_we = _2795;
    assign ram_rec_wdata = _2794;
    assign ram_cov_addr = _1897;
    assign ram_cov_re = _1871;
    assign ram_cov_we = _1866;
    assign ram_cov_wdata = _1849;

endmodule
