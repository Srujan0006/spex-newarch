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

    wire [23:0] _473;
    wire [23:0] _476;
    wire [23:0] _477;
    wire [23:0] _1;
    reg [23:0] _474;
    wire [31:0] _1756;
    wire [11:0] _1750;
    wire _1747;
    wire _1748;
    wire [11:0] _1749;
    wire _1751;
    wire [11:0] _1752;
    wire [11:0] _1753;
    wire [11:0] _1739;
    wire [11:0] _1517;
    wire [11:0] _1514;
    wire [12:0] _1511;
    wire [9:0] _1508;
    wire [12:0] _1509;
    wire [12:0] _1510;
    wire [2:0] _1504;
    reg [2:0] _1484;
    wire [2:0] _2;
    reg [2:0] _1505;
    wire [12:0] _1506;
    wire [12:0] _1491;
    wire [12:0] _1490;
    wire [15:0] _1485;
    wire _1489;
    wire [12:0] _1492;
    wire [12:0] _3;
    reg [12:0] _1501;
    wire _1507;
    wire [12:0] _1512;
    wire [12:0] _1498;
    wire _1513;
    wire [11:0] _1516;
    wire _1496;
    wire [15:0] _1493;
    wire _1494;
    wire _4;
    reg _1497;
    wire [11:0] _1518;
    wire [11:0] _5;
    reg [11:0] _1740;
    wire [11:0] _1521;
    reg [1:0] _1487;
    reg [15:0] _1488;
    wire [15:0] _1519;
    wire _1520;
    wire [11:0] _1523;
    wire [11:0] _6;
    reg [11:0] _1737;
    wire _1741;
    wire _1742;
    wire [11:0] _1743;
    wire [11:0] _1734;
    wire _1744;
    wire [11:0] _1745;
    wire [7:0] _1732;
    wire _1733;
    wire [11:0] _1746;
    wire [7:0] _1730;
    wire [7:0] _1729;
    wire [1:0] _1724;
    wire [1:0] _1723;
    wire _1654;
    wire _1646;
    wire _1655;
    wire _7;
    reg _1722;
    wire [1:0] _1725;
    wire [6:0] _1719;
    wire [8:0] _1726;
    wire [7:0] _1717;
    wire [8:0] _1718;
    wire [8:0] _1727;
    wire _1728;
    wire [7:0] _1731;
    wire [31:0] _1754;
    wire [31:0] _1696;
    wire [23:0] _1708;
    wire [31:0] _1709;
    wire [31:0] _1710;
    wire [31:0] _8;
    reg [31:0] _1697;
    wire [31:0] _1755;
    wire [31:0] _1757;
    wire _1773;
    wire _1774;
    wire _1778;
    wire _1771;
    wire _1766;
    wire _1764;
    wire _1762;
    wire _1761;
    wire _1763;
    wire _1765;
    wire _1767;
    wire f_host_cov_we;
    wire _1776;
    wire _1775;
    wire _1777;
    wire _1779;
    wire [7:0] _12;
    reg [7:0] _1804;
    wire [7:0] _13;
    reg [7:0] _1800;
    wire [7:0] _1792;
    wire [7:0] _1793;
    wire [7:0] _1794;
    wire [7:0] _14;
    reg [7:0] _1785;
    wire [7:0] _1795;
    wire [7:0] _1796;
    wire [7:0] _1797;
    wire [7:0] _1801;
    wire [7:0] _1805;
    wire [127:0] _1810;
    wire [119:0] _1812;
    wire [127:0] _1813;
    wire [127:0] _1814;
    wire [127:0] _16;
    reg [127:0] _1811;
    wire [7:0] _2743;
    wire [3:0] _2741;
    wire [3:0] _2740;
    wire _2742;
    wire [7:0] _2744;
    wire [7:0] _2738;
    wire [3:0] _2736;
    wire [3:0] _2735;
    wire _2737;
    wire [7:0] _2739;
    wire [7:0] _2733;
    wire [3:0] _2731;
    wire [3:0] _2730;
    wire _2732;
    wire [7:0] _2734;
    wire [7:0] _2728;
    wire [3:0] _2726;
    wire [3:0] _2725;
    wire _2727;
    wire [7:0] _2729;
    wire [7:0] _2723;
    wire [3:0] _2721;
    wire [3:0] _2720;
    wire _2722;
    wire [7:0] _2724;
    wire [7:0] _2718;
    wire [3:0] _2716;
    wire [3:0] _2715;
    wire _2717;
    wire [7:0] _2719;
    wire [7:0] _2713;
    wire [3:0] _2711;
    wire [3:0] _2710;
    wire _2712;
    wire [7:0] _2714;
    wire [7:0] _2708;
    wire [3:0] _2706;
    wire [3:0] _2705;
    wire _2707;
    wire [7:0] _2709;
    wire [7:0] _2703;
    wire [3:0] _2701;
    wire [3:0] _2700;
    wire _2702;
    wire [7:0] _2704;
    wire [7:0] _2698;
    wire [3:0] _2696;
    wire [3:0] _2695;
    wire _2697;
    wire [7:0] _2699;
    wire [7:0] _2693;
    wire [3:0] _2691;
    wire [3:0] _2690;
    wire _2692;
    wire [7:0] _2694;
    wire [7:0] _2688;
    wire [3:0] _2686;
    wire [3:0] _2685;
    wire _2687;
    wire [7:0] _2689;
    wire [7:0] _2683;
    wire [3:0] _2681;
    wire [3:0] _2680;
    wire _2682;
    wire [7:0] _2684;
    wire [7:0] _2678;
    wire [3:0] _2676;
    wire [3:0] _2675;
    wire _2677;
    wire [7:0] _2679;
    wire [7:0] _2673;
    wire [3:0] _2671;
    wire [3:0] _2670;
    wire _2672;
    wire [7:0] _2674;
    wire [7:0] _1821;
    wire [7:0] _17;
    reg [7:0] _1820;
    wire [7:0] _1848;
    wire [7:0] _18;
    reg [7:0] _1847;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2263;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2653;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2668;
    wire [7:0] _2667;
    wire [3:0] _2665;
    wire [3:0] _2664;
    wire _2666;
    wire [7:0] _2669;
    wire [127:0] _2745;
    wire [127:0] _2746;
    wire _2747;
    wire _2801;
    wire _2812;
    wire _2748;
    wire _2813;
    wire [1:0] _2837;
    wire [7:0] _2838;
    wire [7:0] _2835;
    wire [7:0] _2820;
    wire [7:0] _2821;
    wire [7:0] _2822;
    wire [7:0] _26;
    reg [7:0] _2816;
    wire [7:0] _2830;
    wire [7:0] _2831;
    wire [7:0] _2836;
    wire [7:0] _2839;
    wire [7:0] _2973;
    wire [7:0] _2974;
    wire [7:0] _2975;
    wire [7:0] _2976;
    wire [7:0] _2977;
    wire [3:0] _3028;
    wire [3:0] _2994;
    wire [1:0] _2980;
    wire [3:0] _2984;
    wire [3:0] _2979;
    wire [1:0] _2978;
    reg [3:0] _3029;
    wire _8676;
    wire _8675;
    wire [7:0] _8677;
    wire [7:0] _3090;
    wire [7:0] _34;
    reg [7:0] _3069;
    wire [7:0] _35;
    wire [7:0] _8670;
    wire [4:0] _3305;
    wire _3306;
    wire _3307;
    reg [7:0] _3308;
    wire [4:0] _3299;
    wire _3300;
    wire _3301;
    reg [7:0] _3302;
    wire [4:0] _3293;
    wire _3294;
    wire _3295;
    reg [7:0] _3296;
    wire [4:0] _3287;
    wire _3288;
    wire _3289;
    reg [7:0] _3290;
    wire [4:0] _3281;
    wire _3282;
    wire _3283;
    reg [7:0] _3284;
    wire [4:0] _3275;
    wire _3276;
    wire _3277;
    reg [7:0] _3278;
    wire [4:0] _3269;
    wire _3270;
    wire _3271;
    reg [7:0] _3272;
    wire [4:0] _3263;
    wire _3264;
    wire _3265;
    reg [7:0] _3266;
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
    wire [4:0] _3101;
    wire [4:0] _3102;
    wire [4:0] _3096;
    wire [4:0] _3097;
    wire [4:0] _3103;
    reg [4:0] _3106;
    wire [4:0] _36;
    wire _3120;
    wire _3121;
    reg [7:0] _3122;
    wire [4:0] _3115;
    wire [4:0] _3116;
    wire [4:0] _37;
    reg [4:0] _3100;
    reg [7:0] _3309;
    wire [7:0] _38;
    wire [7:0] _8667;
    wire [7:0] _8661;
    wire [7:0] _8660;
    wire [7:0] _8659;
    wire [7:0] _8658;
    wire [7:0] _8657;
    wire [2:0] _3375;
    wire _3376;
    wire _3377;
    wire [47:0] _3374;
    reg [47:0] _3378;
    wire [2:0] _3369;
    wire _3370;
    wire _3371;
    reg [47:0] _3372;
    wire [2:0] _3363;
    wire _3364;
    wire _3365;
    reg [47:0] _3366;
    wire [2:0] _3357;
    wire _3358;
    wire _3359;
    reg [47:0] _3360;
    wire [2:0] _3351;
    wire _3352;
    wire _3353;
    reg [47:0] _3354;
    wire [2:0] _3345;
    wire _3346;
    wire _3347;
    reg [47:0] _3348;
    wire [2:0] _3339;
    wire _3340;
    wire _3341;
    reg [47:0] _3342;
    wire [2:0] _3318;
    wire [2:0] _3319;
    wire [2:0] _39;
    reg [2:0] _3316;
    wire _3334;
    wire _3335;
    reg [47:0] _3336;
    wire [2:0] _3329;
    wire [2:0] _3330;
    wire [2:0] _40;
    reg [2:0] _3327;
    reg [47:0] _3379;
    wire [47:0] _41;
    wire [7:0] _8656;
    wire [2:0] _8655;
    reg [7:0] _8662;
    wire [7:0] _8664;
    wire [7:0] _8653;
    wire [7:0] _8652;
    wire [7:0] _8651;
    wire [31:0] _43;
    wire _3380;
    wire _3381;
    wire [31:0] _3383;
    wire [31:0] _44;
    wire [7:0] _8650;
    wire [1:0] _8649;
    reg [7:0] _8654;
    wire _3655;
    wire _3656;
    wire _3653;
    wire _3657;
    reg [7:0] _3647;
    wire [7:0] _3638;
    wire [7:0] _3639;
    wire [7:0] _3432;
    wire [7:0] _3430;
    wire [7:0] _3429;
    wire [7:0] _3428;
    wire [7:0] _3427;
    reg [7:0] _3431;
    wire [7:0] _3433;
    wire [7:0] _3434;
    wire [7:0] _3425;
    wire [7:0] _3426;
    wire [7:0] _3435;
    wire [7:0] _3485;
    wire [7:0] _3486;
    wire [7:0] _3488;
    wire [7:0] _3490;
    wire [7:0] _45;
    reg [7:0] f_poe;
    wire [7:0] _3640;
    reg [7:0] _3643;
    wire [7:0] _3633;
    reg _2970;
    wire _2968;
    wire _2967;
    wire _2965;
    wire _2966;
    wire _2964;
    wire _2963;
    wire _2962;
    wire [2:0] _2961;
    reg _2969;
    wire _2960;
    wire _2971;
    reg _2958;
    wire _2956;
    wire _2955;
    wire _2953;
    wire _2954;
    wire _2952;
    wire _2951;
    wire _2950;
    wire [2:0] _2949;
    reg _2957;
    wire _2948;
    wire _2959;
    reg _2946;
    wire _2944;
    wire _2943;
    wire _2941;
    wire _2942;
    wire _2940;
    wire _2939;
    wire _2938;
    wire [2:0] _2937;
    reg _2945;
    wire _2936;
    wire _2947;
    reg _2934;
    wire _2932;
    wire _2931;
    wire _2929;
    wire _2930;
    wire _2928;
    wire _2927;
    wire _2926;
    wire [2:0] _2925;
    reg _2933;
    wire _2924;
    wire _2935;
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
    wire _3528;
    wire _3525;
    wire _3526;
    wire _3527;
    wire _3529;
    wire _3531;
    wire _46;
    reg _2884;
    wire _2881;
    wire f_lane1_ck;
    wire _3569;
    wire _3566;
    wire _3567;
    wire _3568;
    wire _3570;
    wire _3572;
    wire _47;
    reg _2879;
    wire _2876;
    wire f_lane0_ck;
    reg _2886;
    wire _2874;
    wire _2873;
    wire _2869;
    wire _2870;
    wire _2868;
    wire _2867;
    wire [3:0] _3597;
    wire [7:0] _3599;
    wire [1:0] _3594;
    wire [5:0] _3593;
    wire [7:0] _3595;
    wire [6:0] _3589;
    wire [7:0] _3591;
    wire _3588;
    wire [7:0] _3592;
    wire _3587;
    wire [7:0] _3596;
    wire _3586;
    wire [7:0] _3600;
    wire [7:0] _3601;
    wire [3:0] _3480;
    wire [7:0] _3482;
    wire [5:0] _3476;
    wire [7:0] _3478;
    wire [6:0] _3472;
    wire [7:0] _3474;
    wire [7:0] _3469;
    wire [7:0] _3468;
    wire [7:0] _3467;
    reg [7:0] _3471;
    wire _3451;
    wire [7:0] _3475;
    wire _3450;
    wire [7:0] _3479;
    wire _3449;
    wire [7:0] _3483;
    wire _3436;
    wire f_a_tx_en;
    wire [7:0] _3484;
    wire [7:0] _3584;
    wire [7:0] _3580;
    wire [7:0] _3578;
    wire [7:0] _3577;
    wire [7:0] _3576;
    wire [7:0] _3575;
    reg [7:0] _3579;
    wire [7:0] _3581;
    wire [7:0] _3582;
    wire [7:0] _3423;
    wire [7:0] _3421;
    wire [7:0] _3420;
    wire [7:0] _3419;
    wire [7:0] _3418;
    reg [7:0] _3422;
    wire [7:0] f_a_mask;
    wire [7:0] _3573;
    wire [7:0] _3574;
    wire [7:0] _3583;
    wire [7:0] _3585;
    wire [7:0] _3602;
    wire _3415;
    wire f_drive;
    wire _3417;
    wire [7:0] _3603;
    wire [7:0] _3605;
    wire [7:0] _48;
    reg [7:0] f_pout;
    wire _2864;
    wire [23:0] _2859;
    wire [2:0] _2860;
    reg _2875;
    wire [5:0] _3610;
    wire [5:0] _3609;
    wire _3611;
    wire _3607;
    wire _3608;
    wire _3612;
    wire [7:0] _3613;
    wire [7:0] _49;
    reg [7:0] _2848;
    wire _2849;
    wire _2887;
    wire [7:0] _2972;
    wire [7:0] _50;
    wire [7:0] _3634;
    reg [7:0] _3637;
    wire [7:0] _3644;
    wire [7:0] _3648;
    wire _3650;
    wire _3651;
    wire _3630;
    wire _3631;
    wire [1:0] _3627;
    wire _3628;
    wire _3632;
    wire _3624;
    wire [5:0] _3622;
    wire _3623;
    wire _3625;
    wire _3621;
    wire _3626;
    wire [3:0] f_trip_now;
    wire [3:0] _3659;
    wire [3:0] _3661;
    wire [3:0] _51;
    reg [3:0] trip_r;
    wire [3:0] _52;
    wire _3665;
    wire _3666;
    wire _3667;
    wire _3669;
    wire _53;
    reg _3664;
    wire _54;
    wire _55;
    wire [7:0] _8644;
    wire [7:0] _8642;
    wire [7:0] _8641;
    wire [7:0] _8640;
    wire [31:0] _4317;
    wire _4315;
    wire [31:0] _4318;
    wire _4307;
    wire [31:0] _4310;
    wire _4299;
    wire [31:0] _4302;
    wire _4291;
    wire [31:0] _4294;
    wire _4283;
    wire [31:0] _4286;
    wire _4275;
    wire [31:0] _4278;
    wire _4267;
    wire [31:0] _4270;
    wire _4259;
    wire [31:0] _4262;
    wire _4251;
    wire [31:0] _4254;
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
    wire [7:0] _4155;
    wire [2:0] _4138;
    wire [28:0] _3677;
    wire [28:0] _3679;
    wire [28:0] _3680;
    wire [2:0] _3673;
    wire _3675;
    wire [28:0] _3681;
    wire [28:0] _56;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4135;
    wire [2:0] _3699;
    wire _3695;
    wire _3696;
    wire _3693;
    wire _3697;
    wire [2:0] _3700;
    wire _3690;
    wire _3691;
    wire _3688;
    wire _3687;
    wire _3689;
    wire _3692;
    wire [2:0] _3702;
    wire _3683;
    wire [2:0] _3703;
    wire [2:0] _57;
    reg [2:0] _3686;
    wire _4126;
    wire [2:0] _4128;
    wire [2:0] _3720;
    wire _3716;
    wire _3717;
    wire _3714;
    wire _3718;
    wire [2:0] _3721;
    wire _3711;
    wire _3712;
    wire _3709;
    wire _3708;
    wire _3710;
    wire _3713;
    wire [2:0] _3723;
    wire _3704;
    wire [2:0] _3724;
    wire [2:0] _58;
    reg [2:0] _3707;
    wire _4123;
    wire [2:0] _4125;
    wire [2:0] _4129;
    wire [2:0] _3741;
    wire _3737;
    wire _3738;
    wire _3735;
    wire _3739;
    wire [2:0] _3742;
    wire _3732;
    wire _3733;
    wire _3730;
    wire _3729;
    wire _3731;
    wire _3734;
    wire [2:0] _3744;
    wire _3725;
    wire [2:0] _3745;
    wire [2:0] _59;
    reg [2:0] _3728;
    wire _4119;
    wire [2:0] _4121;
    wire [2:0] _3762;
    wire _3758;
    wire _3759;
    wire _3756;
    wire _3760;
    wire [2:0] _3763;
    wire _3753;
    wire _3754;
    wire _3751;
    wire _3750;
    wire _3752;
    wire _3755;
    wire [2:0] _3765;
    wire _3746;
    wire [2:0] _3766;
    wire [2:0] _60;
    reg [2:0] _3749;
    wire _4116;
    wire [2:0] _4118;
    wire [2:0] _4122;
    wire [2:0] _4130;
    wire [2:0] _3783;
    wire _3779;
    wire _3780;
    wire _3777;
    wire _3781;
    wire [2:0] _3784;
    wire _3774;
    wire _3775;
    wire _3772;
    wire _3771;
    wire _3773;
    wire _3776;
    wire [2:0] _3786;
    wire _3767;
    wire [2:0] _3787;
    wire [2:0] _61;
    reg [2:0] _3770;
    wire _4111;
    wire [2:0] _4113;
    wire [2:0] _3804;
    wire _3800;
    wire _3801;
    wire _3798;
    wire _3802;
    wire [2:0] _3805;
    wire _3795;
    wire _3796;
    wire _3793;
    wire _3792;
    wire _3794;
    wire _3797;
    wire [2:0] _3807;
    wire _3788;
    wire [2:0] _3808;
    wire [2:0] _62;
    reg [2:0] _3791;
    wire _4108;
    wire [2:0] _4110;
    wire [2:0] _4114;
    wire [2:0] _3825;
    wire _3821;
    wire _3822;
    wire _3819;
    wire _3823;
    wire [2:0] _3826;
    wire _3816;
    wire _3817;
    wire _3814;
    wire _3813;
    wire _3815;
    wire _3818;
    wire [2:0] _3828;
    wire _3809;
    wire [2:0] _3829;
    wire [2:0] _63;
    reg [2:0] _3812;
    wire _4104;
    wire [2:0] _4106;
    wire [2:0] _3846;
    wire _3842;
    wire _3843;
    wire _3840;
    wire _3844;
    wire [2:0] _3847;
    wire _3837;
    wire _3838;
    wire _3835;
    wire _3834;
    wire _3836;
    wire _3839;
    wire [2:0] _3849;
    wire _3830;
    wire [2:0] _3850;
    wire [2:0] _64;
    reg [2:0] _3833;
    wire _4101;
    wire [2:0] _4103;
    wire [2:0] _4107;
    wire [2:0] _4115;
    wire [2:0] _4131;
    wire _4096;
    wire _4095;
    wire _4097;
    wire _4093;
    wire _4092;
    wire _4094;
    wire _4098;
    wire _4089;
    wire _4088;
    wire _4090;
    wire _4086;
    wire _4085;
    wire _4087;
    wire _4091;
    wire _4099;
    wire [2:0] _4132;
    wire [2:0] _3869;
    wire _3865;
    wire _3866;
    wire _3863;
    wire _3867;
    wire [2:0] _3870;
    wire _3860;
    wire _3861;
    wire _3859;
    wire _3862;
    wire [2:0] _3872;
    wire _3853;
    wire [2:0] _3858;
    wire _3851;
    wire [2:0] _3873;
    wire [2:0] _65;
    reg [2:0] _3856;
    wire _4074;
    wire _4073;
    wire _4075;
    wire [2:0] _4077;
    wire [2:0] _3891;
    wire _3887;
    wire _3888;
    wire _3885;
    wire _3889;
    wire [2:0] _3892;
    wire _3882;
    wire _3883;
    wire _3881;
    wire _3884;
    wire [2:0] _3894;
    wire _3875;
    wire [2:0] _3880;
    wire _3874;
    wire [2:0] _3895;
    wire [2:0] _66;
    reg [2:0] _3878;
    wire _4069;
    wire _4068;
    wire _4070;
    wire [2:0] _4072;
    wire _4078;
    wire [2:0] _4079;
    wire [2:0] _3913;
    wire _3909;
    wire _3910;
    wire _3907;
    wire _3911;
    wire [2:0] _3914;
    wire _3904;
    wire _3905;
    wire _3903;
    wire _3906;
    wire [2:0] _3916;
    wire _3897;
    wire [2:0] _3902;
    wire _3896;
    wire [2:0] _3917;
    wire [2:0] _67;
    reg [2:0] _3900;
    wire _4062;
    wire _4061;
    wire _4063;
    wire [2:0] _4065;
    wire [2:0] _3935;
    wire _3931;
    wire _3932;
    wire _3929;
    wire _3933;
    wire [2:0] _3936;
    wire _3926;
    wire _3927;
    wire _3925;
    wire _3928;
    wire [2:0] _3938;
    wire _3919;
    wire [2:0] _3924;
    wire _3918;
    wire [2:0] _3939;
    wire [2:0] _68;
    reg [2:0] _3922;
    wire _4057;
    wire _4056;
    wire _4058;
    wire [2:0] _4060;
    wire _4066;
    wire [2:0] _4067;
    wire _4080;
    wire [2:0] _4081;
    wire [2:0] _3957;
    wire _3953;
    wire _3954;
    wire _3951;
    wire _3955;
    wire [2:0] _3958;
    wire _3948;
    wire _3949;
    wire _3947;
    wire _3950;
    wire [2:0] _3960;
    wire _3941;
    wire [2:0] _3946;
    wire _3940;
    wire [2:0] _3961;
    wire [2:0] _69;
    reg [2:0] _3944;
    wire _4048;
    wire _4047;
    wire _4049;
    wire [2:0] _4051;
    wire [2:0] _3979;
    wire _3975;
    wire _3976;
    wire _3973;
    wire _3977;
    wire [2:0] _3980;
    wire _3970;
    wire _3971;
    wire _3969;
    wire _3972;
    wire [2:0] _3982;
    wire _3963;
    wire [2:0] _3968;
    wire _3962;
    wire [2:0] _3983;
    wire [2:0] _70;
    reg [2:0] _3966;
    wire _4043;
    wire _4042;
    wire _4044;
    wire [2:0] _4046;
    wire _4052;
    wire [2:0] _4053;
    wire [2:0] _4001;
    wire _3997;
    wire _3998;
    wire _3995;
    wire _3999;
    wire [2:0] _4002;
    wire _3992;
    wire _3993;
    wire _3991;
    wire _3994;
    wire [2:0] _4004;
    wire _3985;
    wire [2:0] _3990;
    wire _3984;
    wire [2:0] _4005;
    wire [2:0] _71;
    reg [2:0] _3988;
    wire _4036;
    wire _4035;
    wire _4037;
    wire [2:0] _4039;
    wire [2:0] _4023;
    wire _4019;
    wire _4020;
    wire _4017;
    wire _4021;
    wire [2:0] _4024;
    wire _4014;
    wire _4015;
    wire _4013;
    wire _4016;
    wire [2:0] _4026;
    wire _4007;
    wire [2:0] _4012;
    wire _4006;
    wire [2:0] _4027;
    wire [2:0] _72;
    reg [2:0] _4010;
    wire _4031;
    wire _4030;
    wire _4032;
    wire [2:0] _4034;
    wire _4040;
    wire [2:0] _4041;
    wire _4054;
    wire [2:0] _4055;
    wire _4082;
    wire [2:0] _4083;
    wire [2:0] _4084;
    wire [2:0] _4133;
    wire [2:0] _4028;
    wire _4134;
    wire [28:0] _4137;
    wire [31:0] _4139;
    wire [47:0] _4140;
    reg [47:0] _4143;
    wire [47:0] _73;
    wire [5:0] _4154;
    wire [1:0] _4152;
    reg [1:0] _2983;
    wire [1:0] _4153;
    wire [1:0] _3016;
    wire [1:0] _3018;
    reg [1:0] _3021;
    wire [19:0] _4156;
    wire [31:0] _4158;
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
    wire [30:0] _4248;
    wire [31:0] _4250;
    wire [31:0] _4255;
    wire [30:0] _4256;
    wire [31:0] _4258;
    wire [31:0] _4263;
    wire [30:0] _4264;
    wire [31:0] _4266;
    wire [31:0] _4271;
    wire [30:0] _4272;
    wire [31:0] _4274;
    wire [31:0] _4279;
    wire [30:0] _4280;
    wire [31:0] _4282;
    wire [31:0] _4287;
    wire [30:0] _4288;
    wire [31:0] _4290;
    wire [31:0] _4295;
    wire [30:0] _4296;
    wire [31:0] _4298;
    wire [31:0] _4303;
    wire [30:0] _4304;
    wire [31:0] _4306;
    wire [31:0] _4311;
    wire [30:0] _4312;
    wire [31:0] _4314;
    wire [31:0] _4319;
    reg _3034;
    reg _2987;
    wire _4148;
    wire [31:0] _4320;
    reg _4146;
    wire _4147;
    wire [31:0] _4322;
    wire [31:0] _74;
    reg [31:0] _4151;
    wire [31:0] _75;
    wire [7:0] _8639;
    wire [2:0] _8638;
    reg [7:0] _8645;
    wire [7:0] _8636;
    wire [7:0] _8634;
    wire [7:0] _8632;
    wire [7:0] _8630;
    wire [7:0] _8628;
    wire [7:0] _8626;
    wire [7:0] _8624;
    wire [7:0] _8622;
    wire [2:0] _8620;
    reg [7:0] _8637;
    wire _8619;
    wire [7:0] _8646;
    wire [7:0] _76;
    wire [7:0] _8616;
    wire [7:0] _8614;
    wire [15:0] _77;
    wire [7:0] _8613;
    wire [7:0] _78;
    wire [3:0] _8611;
    wire [7:0] _8612;
    wire [7:0] _8609;
    wire [3:0] _8607;
    wire [7:0] _8608;
    wire [23:0] _4326;
    wire [23:0] _79;
    wire [7:0] _8605;
    wire [7:0] _8604;
    wire [7:0] _8603;
    wire [7:0] _8602;
    wire [7:0] _8601;
    wire [7:0] _4359;
    wire _4355;
    wire _4356;
    wire _4347;
    wire _4344;
    wire _4345;
    wire _4341;
    wire _4338;
    wire _4339;
    wire _4340;
    wire _4342;
    wire _4346;
    wire _4348;
    wire _4337;
    wire _4349;
    wire _4350;
    wire _4357;
    wire [7:0] _4360;
    wire [7:0] _4362;
    wire [7:0] _80;
    reg [7:0] _4353;
    wire [7:0] _4398;
    wire _4394;
    wire _4395;
    wire _4386;
    wire _4383;
    wire _4384;
    wire _4380;
    wire _4377;
    wire _4378;
    wire _4379;
    wire _4381;
    wire _4385;
    wire _4387;
    wire _4336;
    wire _4375;
    wire _4376;
    wire _4388;
    wire _4389;
    wire _4396;
    wire [7:0] _4399;
    wire [7:0] _4401;
    wire [7:0] _81;
    reg [7:0] _4392;
    wire [7:0] _4444;
    wire _4440;
    wire _4441;
    wire _4434;
    wire _4435;
    wire _4442;
    wire [7:0] _4445;
    wire [7:0] _4447;
    wire [7:0] _82;
    reg [7:0] _4438;
    wire [7:0] _4457;
    wire _4453;
    wire _4454;
    wire _4455;
    wire [7:0] _4458;
    wire [7:0] _4460;
    wire [7:0] _83;
    reg [7:0] _4451;
    wire [7:0] _4493;
    wire _4489;
    wire _4490;
    wire _4484;
    wire _4491;
    wire [7:0] _4494;
    wire _4474;
    wire _4473;
    wire _4475;
    wire _4476;
    wire _84;
    reg _4329;
    wire [7:0] _4496;
    wire [7:0] _85;
    reg [7:0] _4487;
    wire [39:0] _4497;
    wire [39:0] _86;
    wire [7:0] _8600;
    wire [3:0] _8599;
    reg [7:0] _8617;
    wire [7:0] _8596;
    wire [6:0] _87;
    wire [7:0] _8594;
    wire [7:0] _8593;
    wire [4:0] _8590;
    wire _8588;
    wire [7:0] _8591;
    wire [7:0] _8587;
    wire [7:0] _8586;
    wire [7:0] _8585;
    wire _4528;
    wire _4533;
    wire _4517;
    wire _4522;
    wire _4534;
    wire _4510;
    wire _4511;
    wire _4535;
    wire _4540;
    wire _4542;
    wire _88;
    reg _4538;
    wire _89;
    wire _4543;
    wire _4559;
    wire _4564;
    wire _4566;
    wire _90;
    reg _4562;
    wire _91;
    wire _92;
    wire _93;
    wire [7:0] _8583;
    wire [3:0] _4575;
    wire _4577;
    wire [7:0] _4578;
    wire [7:0] _4579;
    wire [7:0] _94;
    reg [7:0] _2852;
    wire [3:0] _4580;
    wire _4582;
    wire [7:0] _4583;
    wire [7:0] _4584;
    wire [7:0] _95;
    reg [7:0] _2855;
    wire [3:0] _4585;
    wire _4587;
    wire [7:0] _4588;
    wire [7:0] _4589;
    wire [7:0] _96;
    reg [7:0] _2858;
    wire [3:0] _8581;
    reg [7:0] _8597;
    wire [7:0] _8579;
    wire [2:0] _4625;
    wire [2:0] _4595;
    wire [2:0] _4596;
    wire [2:0] _4626;
    wire [2:0] _4628;
    wire [2:0] _4630;
    wire [2:0] _97;
    reg [2:0] _4592;
    wire [7:0] _4673;
    wire [2:0] _4666;
    wire [2:0] _4636;
    wire [2:0] _4637;
    wire [2:0] _4667;
    wire [2:0] _4669;
    wire [2:0] _4671;
    wire [2:0] _98;
    reg [2:0] _4633;
    wire [7:0] _4672;
    wire [15:0] _4674;
    wire [15:0] _99;
    wire [7:0] _8578;
    wire [7:0] _8577;
    wire [7:0] _8576;
    wire [23:0] _4691;
    wire [3:0] _4687;
    wire _4689;
    wire _4685;
    wire _4683;
    wire _4686;
    wire _4690;
    wire [23:0] _4692;
    wire [23:0] _4693;
    wire [23:0] _4694;
    wire [23:0] _100;
    reg [23:0] _4680;
    wire [7:0] _8575;
    wire [31:0] _4695;
    wire [31:0] _4696;
    wire [31:0] _101;
    reg [31:0] ts_reg;
    wire [31:0] _102;
    wire [7:0] _8574;
    wire [5:0] _103;
    wire [7:0] _8573;
    wire [2:0] _4775;
    wire [2:0] _4777;
    wire [2:0] _104;
    reg [2:0] _4774;
    wire [2:0] _105;
    wire _4770;
    wire [2:0] _4760;
    wire [2:0] _4757;
    wire [2:0] _4761;
    wire [2:0] _4753;
    wire [2:0] _4754;
    wire [2:0] _4762;
    wire _4745;
    wire _4738;
    wire _4739;
    wire _4740;
    wire _4741;
    wire _4746;
    wire _4747;
    wire _4731;
    wire _4732;
    wire _4730;
    wire _4733;
    wire _4734;
    wire _4735;
    wire _4727;
    wire _4728;
    wire _4785;
    wire _4787;
    wire [1:0] _4789;
    wire _4782;
    wire _4784;
    wire [1:0] _4791;
    wire [1:0] _4792;
    wire [1:0] _106;
    reg [1:0] _4724;
    wire _4725;
    wire _4726;
    wire _4729;
    wire _4736;
    wire _107;
    reg f_tw_v;
    wire _4718;
    wire _4719;
    wire _108;
    reg _1716;
    wire _4715;
    wire _4714;
    wire _4716;
    wire _4712;
    wire _4709;
    wire _4704;
    wire _4705;
    wire _4706;
    wire _4707;
    wire _4710;
    wire [1:0] _1789;
    wire _1791;
    wire _4795;
    wire _1693;
    wire _1694;
    wire _4796;
    wire _109;
    reg _1760;
    wire _4711;
    wire _4713;
    wire _4717;
    wire _4720;
    wire _4701;
    wire _4700;
    wire _4702;
    wire _4721;
    wire _4737;
    wire _4748;
    wire [2:0] _4763;
    wire _4765;
    wire _4766;
    wire _4771;
    wire _4803;
    wire _4799;
    wire _4798;
    wire _4800;
    wire _4801;
    wire _110;
    reg _3616;
    wire _4805;
    wire _111;
    reg _4769;
    wire _112;
    wire _113;
    wire _4482;
    wire [7:0] _4807;
    wire [7:0] _4808;
    wire [7:0] _4810;
    wire [7:0] _114;
    reg [7:0] _1782;
    wire _4817;
    wire _4819;
    wire _469;
    wire _465;
    wire _470;
    wire [23:0] _458;
    wire [23:0] _4813;
    wire [23:0] _4812;
    wire [23:0] _4814;
    wire [23:0] _4815;
    wire [23:0] _115;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _459;
    wire _454;
    wire _460;
    wire _461;
    wire _471;
    wire _4820;
    wire _4822;
    wire _116;
    reg tr_full;
    wire [3:0] _4831;
    wire _4833;
    wire _4828;
    wire _4829;
    wire _4826;
    wire _4824;
    wire _4825;
    wire _4827;
    wire _4830;
    wire _4834;
    wire [7:0] _4835;
    wire [7:0] _117;
    reg [7:0] _448;
    wire [7:0] _449;
    wire _451;
    wire _452;
    wire _4837;
    wire _4839;
    wire _118;
    reg f_tr_first;
    wire _434;
    wire _429;
    wire _430;
    wire _435;
    wire _453;
    wire _4481;
    wire _4483;
    wire [7:0] _119;
    reg [7:0] _1653;
    wire [7:0] _1650;
    wire _4478;
    wire _4479;
    wire _4840;
    wire _4841;
    wire _120;
    reg _1645;
    wire _4842;
    wire _121;
    reg f_tr_on;
    wire _1641;
    wire _1640;
    wire _1642;
    wire _4477;
    wire _4480;
    wire _4843;
    wire _4845;
    wire _4847;
    wire _122;
    reg _3027;
    wire _123;
    wire _4448;
    wire _4852;
    wire _4854;
    wire _124;
    reg _4850;
    wire _125;
    wire _4855;
    wire f_pkt_drop1;
    wire _126;
    wire _4857;
    wire f_pkt_drop0;
    wire _127;
    wire _4864;
    wire _4862;
    wire _4432;
    wire _4425;
    wire _4433;
    wire _4373;
    wire _4369;
    wire _4374;
    wire _4859;
    wire _128;
    wire _4860;
    wire _4861;
    wire _4863;
    wire _4865;
    wire _4867;
    wire _4869;
    wire _129;
    reg _3024;
    wire _130;
    wire [7:0] _8571;
    wire _4871;
    wire [7:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _131;
    reg [7:0] _2845;
    wire [7:0] _8570;
    wire [7:0] _8568;
    wire _132;
    wire _133;
    wire _134;
    wire _8565;
    wire _135;
    wire _8564;
    wire _2988;
    wire _2989;
    wire _136;
    wire _4882;
    wire _4883;
    wire _4885;
    wire _4876;
    wire _4875;
    wire _4877;
    wire _4878;
    wire _137;
    reg _4881;
    wire _4887;
    wire _4889;
    wire _138;
    reg _3062;
    wire [3:0] _4906;
    wire [3:0] _4904;
    wire [3:0] _4907;
    wire _3323;
    wire [2:0] _4895;
    wire _4897;
    wire _4893;
    wire _4894;
    wire _4898;
    wire _4901;
    wire _139;
    reg _3322;
    wire _3324;
    wire _3311;
    wire _3312;
    wire _3313;
    wire _4902;
    wire [3:0] _4908;
    reg [3:0] _4911;
    wire [3:0] _140;
    wire _3056;
    wire _3057;
    wire [4:0] _4915;
    wire [3:0] _4912;
    wire _4914;
    wire [4:0] _4916;
    wire [4:0] _4917;
    wire [4:0] _141;
    reg [4:0] _3049;
    wire [5:0] _3050;
    wire _3051;
    wire _3052;
    wire _3046;
    wire _3053;
    wire [5:0] _3036;
    wire [4:0] _4922;
    wire _4921;
    wire [5:0] _4923;
    wire [3:0] _4918;
    wire _4920;
    wire [5:0] _4924;
    wire [5:0] _4925;
    wire [5:0] _142;
    reg [5:0] _3037;
    wire [4:0] _3038;
    wire _3040;
    wire [4:0] _3042;
    wire [5:0] _3043;
    wire _3044;
    wire _3045;
    wire _3054;
    wire _3058;
    wire _3059;
    wire _3063;
    wire _143;
    wire _4930;
    wire _4932;
    wire _4928;
    wire _4934;
    wire _4935;
    wire _4936;
    wire _4926;
    wire _4937;
    wire _4939;
    wire _144;
    reg _2993;
    wire _145;
    wire [1:0] _8494;
    wire [1:0] _8490;
    wire _8481;
    wire [1:0] _8483;
    wire _8480;
    wire [1:0] _8485;
    wire _8479;
    wire [1:0] _8487;
    wire [1:0] _8488;
    wire [7:0] _1630;
    wire _1632;
    wire _1623;
    wire [15:0] _1618;
    wire _1619;
    wire _1620;
    wire _1617;
    wire _1621;
    wire _1624;
    wire [3:0] _1614;
    wire _1616;
    wire _1625;
    wire _1612;
    wire _1608;
    wire _1609;
    wire _1606;
    wire _1610;
    wire _1613;
    wire _1604;
    wire [15:0] _1599;
    wire _1600;
    wire _1597;
    wire _1601;
    wire _1595;
    wire _1602;
    wire _1605;
    wire [1:0] _1594;
    reg _1626;
    wire _1593;
    wire _1627;
    wire _1586;
    wire _1585;
    wire _1587;
    wire _1588;
    wire _1589;
    wire [3:0] _1583;
    reg _1590;
    wire _1591;
    wire [15:0] _1578;
    wire _1580;
    wire [16:0] _1573;
    wire [15:0] _1568;
    wire [15:0] _1567;
    wire _1565;
    wire _1566;
    wire [15:0] _1569;
    wire [16:0] _1570;
    wire [16:0] _1571;
    reg [16:0] _1574;
    wire _1575;
    wire _1576;
    wire [15:0] _1560;
    wire _1562;
    wire [13:0] _1552;
    wire [16:0] _1553;
    wire [15:0] _1549;
    wire [15:0] _1548;
    wire _1546;
    wire _1547;
    wire [15:0] _1550;
    wire [16:0] _1551;
    wire [16:0] _1554;
    reg [16:0] _1557;
    wire [16:0] _1544;
    wire _1558;
    wire _1559;
    wire _1563;
    wire _1577;
    wire [1:0] _1486;
    reg [15:0] _1541;
    wire _1543;
    wire _1581;
    wire [7:0] _1535;
    wire _1537;
    wire _1538;
    wire _1534;
    wire _1539;
    wire [7:0] _1528;
    wire [7:0] _1526;
    wire [7:0] _1527;
    wire [7:0] _1529;
    wire _1531;
    wire _1532;
    wire _1540;
    wire _1582;
    wire _1592;
    wire _1628;
    wire _1629;
    wire _1633;
    wire f_fire3;
    wire [7:0] _1079;
    wire _1081;
    wire _1067;
    wire _1063;
    wire _1064;
    wire _1061;
    wire _1065;
    wire _1068;
    wire [3:0] _1058;
    wire _1060;
    wire _1069;
    wire _1053;
    wire _1049;
    wire _1050;
    wire _1047;
    wire _1051;
    wire _1054;
    wire _1045;
    wire [15:0] _1040;
    wire _1041;
    wire _1035;
    wire _1042;
    wire _1033;
    wire _1043;
    wire _1046;
    wire [1:0] _1032;
    reg _1070;
    wire _1031;
    wire _1071;
    wire _888;
    wire _887;
    wire _889;
    wire _893;
    wire _894;
    wire [3:0] _885;
    reg _1023;
    wire _1024;
    wire [15:0] _880;
    wire _882;
    wire [15:0] _870;
    wire [15:0] _869;
    wire _867;
    wire _868;
    wire [15:0] _871;
    wire [16:0] _872;
    wire [16:0] _873;
    reg [16:0] _876;
    wire _877;
    wire _878;
    wire [15:0] _862;
    wire _864;
    wire [16:0] _855;
    wire [15:0] _544;
    wire [15:0] _543;
    wire _541;
    wire _542;
    wire [15:0] _545;
    wire [16:0] _546;
    wire [16:0] _856;
    reg [16:0] _859;
    wire [16:0] _534;
    wire _860;
    wire _861;
    wire _865;
    wire _879;
    wire [1:0] _520;
    reg [15:0] _530;
    wire _532;
    wire _883;
    wire [7:0] _514;
    wire _516;
    wire _517;
    wire _504;
    wire _518;
    wire [7:0] _497;
    wire [7:0] _495;
    wire [7:0] _496;
    wire [7:0] _498;
    wire _500;
    wire [2:0] _8200;
    wire [5:0] _4956;
    wire [5:0] _4943;
    wire [5:0] _146;
    reg [5:0] _4942;
    wire _4946;
    wire [5:0] _4947;
    wire [5:0] _4948;
    wire [5:0] _4957;
    wire _4944;
    wire [5:0] _4958;
    wire [5:0] _4959;
    wire [5:0] _147;
    reg [5:0] _1649;
    wire [5:0] _4952;
    wire [5:0] _4951;
    wire [5:0] _4950;
    wire [5:0] _4949;
    reg [5:0] _4953;
    wire _4954;
    wire _4955;
    wire [2:0] _8196;
    wire _8191;
    wire [2:0] _8193;
    wire [7:0] _3011;
    wire _3013;
    wire _3014;
    wire _3009;
    wire _3010;
    wire f_unexp_now;
    wire _4963;
    wire _4964;
    wire _4966;
    wire _4967;
    wire _4962;
    wire _4960;
    wire _4968;
    wire _148;
    reg _3006;
    wire _3007;
    wire [15:0] _8185;
    wire _8181;
    wire [14:0] _8180;
    wire [15:0] _8182;
    wire [15:0] _8177;
    wire [15:0] _8178;
    wire _8174;
    wire _8175;
    wire _8176;
    wire [15:0] _8179;
    wire _8171;
    wire _8172;
    wire [15:0] _8183;
    wire [2:0] _8036;
    wire [2:0] _8034;
    wire [2:0] _8033;
    wire [2:0] _8032;
    wire [2:0] _8031;
    wire [7:0] _1425;
    wire _1427;
    wire _1418;
    wire _1414;
    wire _1415;
    wire _1412;
    wire _1416;
    wire _1419;
    wire [3:0] _1409;
    wire _1411;
    wire _1420;
    wire _1407;
    wire _1403;
    wire _1404;
    wire _1401;
    wire _1405;
    wire _1408;
    wire _1399;
    wire [15:0] _1394;
    wire _1395;
    wire _1389;
    wire _1396;
    wire _1387;
    wire _1397;
    wire _1400;
    wire [1:0] _1386;
    reg _1421;
    wire _1385;
    wire _1422;
    wire _1378;
    wire _1377;
    wire _1379;
    wire _1380;
    wire _1381;
    wire [3:0] _1375;
    reg _1382;
    wire _1383;
    wire [15:0] _1370;
    wire _1372;
    wire [15:0] _1360;
    wire [15:0] _1359;
    wire _1357;
    wire _1358;
    wire [15:0] _1361;
    wire [16:0] _1362;
    wire [16:0] _1363;
    reg [16:0] _1366;
    wire _1367;
    wire _1368;
    wire [15:0] _1352;
    wire _1354;
    wire [16:0] _1345;
    wire [15:0] _1297;
    wire [15:0] _1296;
    wire _1294;
    wire _1295;
    wire [15:0] _1298;
    wire [16:0] _1299;
    wire [16:0] _1346;
    reg [16:0] _1349;
    wire [16:0] _1292;
    wire _1350;
    wire _1351;
    wire _1355;
    wire _1369;
    wire [1:0] _1288;
    reg [15:0] _1289;
    wire _1291;
    wire _1373;
    wire [7:0] _1282;
    wire _1284;
    wire _1285;
    wire _1281;
    wire _1286;
    wire [7:0] _1275;
    wire [7:0] _1273;
    wire [7:0] _1274;
    wire [7:0] _1276;
    wire _1278;
    wire _1279;
    wire _1287;
    wire _1374;
    wire _1384;
    wire _1423;
    wire _1424;
    wire _1428;
    wire f_fire2;
    wire [1:0] _1432;
    wire [1:0] f_policy;
    wire _1113;
    wire f_valid3;
    wire [7:0] _1103;
    wire f_valid2;
    wire [7:0] _1097;
    wire [7:0] _1091;
    wire [7:0] _1085;
    wire [7:0] _1086;
    wire [7:0] _1092;
    wire [7:0] _1098;
    wire [7:0] f_relevant;
    wire [7:0] _1105;
    wire _1107;
    wire _1108;
    wire f_amb_now;
    wire _1110;
    wire _1114;
    wire [7:0] _1077;
    wire [7:0] _4973;
    wire [7:0] _4974;
    wire _4970;
    wire [7:0] _4972;
    wire _4969;
    wire [7:0] _4975;
    wire [7:0] _4977;
    wire [7:0] _149;
    reg [7:0] _1076;
    wire [7:0] f_multi_eff;
    wire [7:0] _1268;
    wire _1270;
    wire _1261;
    wire _1257;
    wire _1258;
    wire _1255;
    wire _1259;
    wire _1262;
    wire [15:0] _1055;
    wire _4982;
    wire _4981;
    wire _4983;
    wire _4980;
    wire _4984;
    wire _4979;
    wire _4985;
    wire [14:0] _4978;
    wire [15:0] _4986;
    wire [15:0] _150;
    reg [15:0] _1057;
    wire [3:0] _1252;
    wire _1254;
    wire _1263;
    wire _1250;
    wire _1246;
    wire _1247;
    wire _1244;
    wire _1248;
    wire _1251;
    wire _1242;
    wire [15:0] _1237;
    wire _1238;
    wire _1232;
    wire _1239;
    wire _1230;
    wire _1240;
    wire _1243;
    wire [1:0] _1229;
    reg _1264;
    wire [1:0] _4987;
    wire [1:0] _4988;
    wire [1:0] _151;
    reg [1:0] _1028;
    wire _1030;
    wire _1228;
    wire _1265;
    wire [5:0] _4993;
    wire [5:0] _4992;
    wire _4994;
    wire _4990;
    wire _4991;
    wire _4995;
    wire [7:0] _4996;
    wire [7:0] _152;
    reg [7:0] _1017;
    wire [7:0] _1018;
    wire [7:0] _1019;
    wire _1021;
    wire _5000;
    wire _4998;
    wire _5001;
    wire _5003;
    wire _5005;
    wire _153;
    reg _1014;
    wire f_flag15;
    wire [7:0] _5509;
    wire _5510;
    wire [7:0] _5475;
    wire [7:0] _5476;
    wire [15:0] _5477;
    wire [15:0] _5471;
    wire [14:0] _5469;
    wire [15:0] _5470;
    wire [15:0] _5472;
    wire [14:0] _5466;
    wire [15:0] _5467;
    wire [14:0] _5459;
    wire [15:0] _5460;
    wire [15:0] _5462;
    wire [14:0] _5456;
    wire [15:0] _5457;
    wire [14:0] _5449;
    wire [15:0] _5450;
    wire [15:0] _5452;
    wire [14:0] _5446;
    wire [15:0] _5447;
    wire [14:0] _5439;
    wire [15:0] _5440;
    wire [15:0] _5442;
    wire [14:0] _5436;
    wire [15:0] _5437;
    wire [14:0] _5429;
    wire [15:0] _5430;
    wire [15:0] _5432;
    wire [14:0] _5426;
    wire [15:0] _5427;
    wire [14:0] _5419;
    wire [15:0] _5420;
    wire [15:0] _5422;
    wire [14:0] _5416;
    wire [15:0] _5417;
    wire [14:0] _5409;
    wire [15:0] _5410;
    wire [15:0] _5412;
    wire [14:0] _5406;
    wire [15:0] _5407;
    wire [14:0] _5399;
    wire [15:0] _5400;
    wire [15:0] _5402;
    wire [14:0] _5396;
    wire [15:0] _5397;
    wire [15:0] _5392;
    wire [15:0] _5393;
    wire _5394;
    wire [15:0] _5403;
    wire _5404;
    wire [15:0] _5413;
    wire _5414;
    wire [15:0] _5423;
    wire _5424;
    wire [15:0] _5433;
    wire _5434;
    wire [15:0] _5443;
    wire _5444;
    wire [15:0] _5453;
    wire _5454;
    wire [15:0] _5463;
    wire _5464;
    wire [15:0] _5473;
    wire [7:0] _5387;
    wire [6:0] _5384;
    wire [7:0] _5386;
    wire [7:0] _5388;
    wire [6:0] _5381;
    wire [7:0] _5383;
    wire [6:0] _5374;
    wire [7:0] _5376;
    wire [7:0] _5378;
    wire [6:0] _5371;
    wire [7:0] _5373;
    wire [6:0] _5364;
    wire [7:0] _5366;
    wire [7:0] _5368;
    wire [6:0] _5361;
    wire [7:0] _5363;
    wire [6:0] _5354;
    wire [7:0] _5356;
    wire [7:0] _5358;
    wire [6:0] _5351;
    wire [7:0] _5353;
    wire [6:0] _5344;
    wire [7:0] _5346;
    wire [7:0] _5348;
    wire [6:0] _5341;
    wire [7:0] _5343;
    wire [6:0] _5334;
    wire [7:0] _5336;
    wire [7:0] _5338;
    wire [6:0] _5331;
    wire [7:0] _5333;
    wire [6:0] _5324;
    wire [7:0] _5326;
    wire [7:0] _5328;
    wire [6:0] _5321;
    wire [7:0] _5323;
    wire [6:0] _5314;
    wire [7:0] _5316;
    wire [7:0] _5318;
    wire [6:0] _5311;
    wire [7:0] _5313;
    reg [7:0] _5307;
    wire _5027;
    wire [7:0] _5308;
    wire [7:0] _5026;
    wire [7:0] _5309;
    wire _5310;
    wire [7:0] _5319;
    wire _5320;
    wire [7:0] _5329;
    wire _5330;
    wire [7:0] _5339;
    wire _5340;
    wire [7:0] _5349;
    wire _5350;
    wire [7:0] _5359;
    wire _5360;
    wire [7:0] _5369;
    wire _5370;
    wire [7:0] _5379;
    wire _5380;
    wire [7:0] _5389;
    wire [15:0] _5390;
    wire _5020;
    wire [15:0] _5023;
    wire _5481;
    wire [15:0] _5483;
    wire [15:0] _5479;
    wire [15:0] _5484;
    wire [15:0] _154;
    reg [15:0] _4325;
    wire _5500;
    wire _5496;
    wire _5494;
    wire _5495;
    wire _5497;
    wire _5492;
    wire _5498;
    wire _5502;
    wire _5504;
    wire _155;
    reg _5018;
    wire [15:0] _5024;
    reg [15:0] _5478;
    wire _5508;
    wire _5506;
    wire _5511;
    wire _5011;
    reg _5014;
    wire _5010;
    wire _5015;
    wire _5512;
    wire [1:0] _5006;
    wire _5008;
    wire _5009;
    wire _5514;
    wire _156;
    reg _1010;
    wire _5543;
    wire _5544;
    wire _5545;
    wire _5546;
    wire _5548;
    wire _5550;
    wire _157;
    reg _1007;
    wire [2:0] _5554;
    wire [3:0] _5551;
    wire _5553;
    wire [2:0] _5555;
    wire [2:0] _5556;
    wire [2:0] _158;
    reg [2:0] _1000;
    wire [1:0] _1001;
    wire _1003;
    wire _1004;
    wire _1011;
    wire [7:0] _5557;
    wire [7:0] _5559;
    wire [7:0] _159;
    reg [7:0] f_prev_rx;
    wire [7:0] _992;
    wire [7:0] _993;
    wire [7:0] _994;
    wire _996;
    wire [31:0] _5605;
    wire _5606;
    wire [15:0] _5600;
    wire [15:0] _5601;
    wire [15:0] _5602;
    wire _5604;
    wire _5607;
    wire _5575;
    wire _5576;
    wire _5578;
    wire _5579;
    wire _5580;
    wire _5581;
    wire _5583;
    wire _160;
    reg g_crc_bad;
    wire _5577;
    wire _5594;
    wire [5:0] _5592;
    wire _5593;
    wire _5595;
    wire _5596;
    wire _5597;
    wire _5598;
    wire _5599;
    wire _5587;
    wire _5585;
    wire _5584;
    wire _5586;
    wire _5588;
    wire _161;
    reg g_resid_chk;
    wire _5608;
    wire _5610;
    wire _5612;
    wire _162;
    reg _988;
    wire f_flag13;
    wire _5616;
    wire _5614;
    wire _5617;
    wire _5619;
    wire _5621;
    wire _163;
    reg _980;
    wire _5650;
    wire _5651;
    wire _5652;
    wire _5653;
    wire _5655;
    wire _5657;
    wire _164;
    reg _977;
    wire _5704;
    wire [15:0] _5698;
    wire [15:0] _5699;
    wire [15:0] _5700;
    wire _5702;
    wire _5705;
    wire _5673;
    wire _5674;
    wire _5676;
    wire _5677;
    wire _5678;
    wire _5679;
    wire _5681;
    wire _165;
    reg g_crc_bad_0;
    wire _5675;
    wire _5692;
    wire _5691;
    wire _5693;
    wire _5694;
    wire _5695;
    wire _5696;
    wire _5697;
    wire _5685;
    wire _5683;
    wire _5682;
    wire _5684;
    wire _5686;
    wire _166;
    reg g_resid_chk_0;
    wire _5706;
    wire _5708;
    wire _5710;
    wire _167;
    reg _974;
    wire [5:0] _5715;
    wire [5:0] _5714;
    wire _5716;
    wire _5712;
    wire _5713;
    wire _5717;
    wire [7:0] _5718;
    wire [7:0] _168;
    reg [7:0] _962;
    wire [7:0] _959;
    wire [7:0] _963;
    wire _5720;
    wire [7:0] _5721;
    wire [7:0] _5722;
    wire [7:0] _169;
    reg [7:0] _954;
    wire [6:0] _955;
    wire [7:0] _956;
    wire _951;
    wire [7:0] _957;
    wire [7:0] _958;
    wire [7:0] _964;
    wire f_match_a;
    wire _947;
    wire _945;
    wire _943;
    wire _941;
    wire _939;
    wire _937;
    wire _935;
    wire _5737;
    wire _5735;
    wire _5738;
    wire _5739;
    wire [7:0] _5815;
    wire [7:0] _5817;
    wire [7:0] _170;
    reg [7:0] _933;
    wire _934;
    wire _936;
    wire _938;
    wire _940;
    wire _942;
    wire _944;
    wire _946;
    wire _948;
    wire _5729;
    wire _5728;
    wire _5730;
    wire _5725;
    wire _5724;
    wire _5726;
    wire _5731;
    wire _5732;
    wire _5733;
    wire _5819;
    wire _171;
    reg _930;
    wire _949;
    wire _926;
    wire _924;
    wire _922;
    wire _920;
    wire _918;
    wire _916;
    wire _914;
    wire _913;
    wire _915;
    wire _917;
    wire _919;
    wire _921;
    wire _923;
    wire _925;
    wire _927;
    wire _912;
    wire f_flag6;
    wire [5:0] _5858;
    wire [5:0] _5856;
    wire [5:0] _5859;
    wire [5:0] _5852;
    wire [5:0] _5853;
    wire _5848;
    wire _5841;
    wire _5842;
    wire _5830;
    wire _5829;
    wire _5831;
    wire _5824;
    wire _5825;
    wire _5832;
    wire _5821;
    wire _5820;
    wire _5822;
    wire _5823;
    wire _5834;
    wire _172;
    reg _5828;
    wire _5843;
    wire _5840;
    wire _5844;
    wire _5837;
    wire _5838;
    wire _5487;
    wire _5485;
    wire _5486;
    wire _5488;
    reg _5491;
    wire _5835;
    wire _5836;
    wire _5839;
    wire _5845;
    wire _173;
    wire _5849;
    wire _5847;
    wire _5850;
    wire [5:0] _5861;
    reg [5:0] _5864;
    wire [5:0] f_rx_rc;
    wire _3111;
    wire _3112;
    wire _5866;
    wire _4890;
    wire _4891;
    wire _5867;
    wire _5870;
    wire _175;
    reg _3109;
    wire _3113;
    wire _3093;
    wire _3091;
    wire _5877;
    wire _5873;
    wire _5871;
    wire _5872;
    wire _5874;
    wire _5878;
    wire f_rx_push;
    wire _3092;
    wire _3094;
    wire _5854;
    wire [5:0] _5860;
    wire [5:0] _5879;
    reg [5:0] _5882;
    wire [5:0] f_rx_used;
    wire _911;
    wire _907;
    wire [6:0] _5902;
    wire [7:0] _5903;
    wire [3:0] _5898;
    wire [7:0] _5899;
    wire [5:0] _5895;
    wire [7:0] _5896;
    wire [6:0] _5892;
    wire [7:0] _5893;
    wire [1:0] _3465;
    wire _3458;
    wire [1:0] _3466;
    reg [7:0] _5901;
    wire [7:0] _5904;
    wire _5890;
    wire _5889;
    wire _5888;
    wire _5887;
    wire _5886;
    wire _5885;
    wire _5884;
    wire _5883;
    wire [7:0] _5891;
    wire [7:0] _5304;
    reg [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _178;
    reg [7:0] f_tx_sr;
    wire _903;
    wire [7:0] _5907;
    wire _5911;
    wire [7:0] _5912;
    wire [7:0] _5913;
    wire [7:0] _179;
    reg [7:0] _5909;
    wire [7:0] _5932;
    wire _5918;
    wire [7:0] _5919;
    wire [7:0] _5920;
    wire [7:0] _180;
    reg [7:0] _5916;
    wire _5930;
    wire [7:0] _5933;
    wire [7:0] _5929;
    wire [1:0] _5926;
    wire [1:0] _5924;
    wire [1:0] _5923;
    wire [1:0] _5922;
    wire [1:0] _5921;
    reg [1:0] _5925;
    wire [1:0] _5927;
    reg [7:0] _5934;
    wire [7:0] _5935;
    wire [7:0] _181;
    reg [7:0] _897;
    wire _899;
    wire f_tx_head_mark;
    wire [5:0] _8015;
    wire [5:0] _8013;
    wire [5:0] _8016;
    wire _4335;
    wire _5106;
    wire _5103;
    wire _5941;
    wire _182;
    reg _4744;
    wire _5104;
    wire _4330;
    wire _4331;
    wire _2606;
    wire [2:0] _2600;
    wire _2595;
    wire g_tx_bit;
    wire _2596;
    wire _2597;
    wire _2598;
    wire [2:0] _2601;
    wire _2603;
    wire _2604;
    wire _2562;
    wire _2561;
    wire _2563;
    wire _2605;
    wire _2607;
    reg _2610;
    wire _2553;
    wire _2554;
    wire _2548;
    wire [5:0] _2535;
    wire _2540;
    wire _2541;
    wire [9:0] _2531;
    wire _2533;
    wire _2534;
    wire _2542;
    wire _2508;
    wire _8002;
    wire _8003;
    wire _8004;
    wire [1:0] _8007;
    wire _7995;
    wire _7996;
    wire _7997;
    wire _7998;
    wire [1:0] _8000;
    wire [2:0] _7981;
    wire [2:0] _7978;
    wire _7974;
    wire _7972;
    wire _7973;
    wire _7975;
    wire [2:0] _7979;
    wire _7970;
    wire [2:0] _7982;
    wire _7983;
    wire [2:0] _7964;
    wire _7960;
    wire _7958;
    wire _7959;
    wire _7961;
    wire [2:0] _7965;
    wire _7956;
    wire [2:0] _7967;
    wire _7968;
    wire _7984;
    wire _7985;
    wire _7986;
    wire _7952;
    wire _7950;
    wire _7953;
    wire [15:0] _7945;
    wire _7946;
    wire _7943;
    wire _7947;
    wire _7941;
    wire _7939;
    wire _7940;
    wire _7942;
    wire _7948;
    wire _7954;
    wire _7987;
    wire [1:0] _7989;
    wire [1:0] _7991;
    wire [1:0] _7935;
    wire _7929;
    wire [1:0] _7931;
    wire [1:0] _7933;
    wire [1:0] _7936;
    wire _5973;
    wire _5974;
    wire _183;
    reg _5944;
    wire _5986;
    wire _5984;
    wire _5985;
    reg _5987;
    wire _5988;
    wire _5989;
    wire _5981;
    wire _5978;
    wire _5975;
    wire _5976;
    wire _5979;
    wire _5980;
    wire _5982;
    wire _5990;
    wire _5992;
    wire _5994;
    wire _5996;
    wire _5998;
    wire _184;
    reg f_lane0_out;
    wire _3543;
    wire _3544;
    wire _3539;
    wire _3540;
    wire _3536;
    wire _3534;
    wire _7903;
    wire _7904;
    wire _7905;
    wire [1:0] _7908;
    wire _7896;
    wire _7897;
    wire _7898;
    wire _7899;
    wire [1:0] _7901;
    wire [2:0] _7882;
    wire [2:0] _7879;
    wire _7875;
    wire _7873;
    wire _7874;
    wire _7876;
    wire [2:0] _7880;
    wire _7871;
    wire [2:0] _7883;
    wire _7884;
    wire [2:0] _7865;
    wire _7861;
    wire _7859;
    wire _7860;
    wire _7862;
    wire [2:0] _7866;
    wire _7857;
    wire [2:0] _7868;
    wire _7869;
    wire _7885;
    wire _7886;
    wire _7887;
    wire _7853;
    wire _7851;
    wire _7854;
    wire [15:0] _7846;
    wire _7847;
    wire _7844;
    wire _7848;
    wire _7842;
    wire _7840;
    wire _7841;
    wire _7843;
    wire _7849;
    wire _7855;
    wire _7888;
    wire [1:0] _7890;
    wire [1:0] _7892;
    wire [1:0] _7836;
    wire _7830;
    wire [1:0] _7832;
    wire [1:0] _7834;
    wire [1:0] _7837;
    wire [1:0] _7839;
    wire _2040;
    wire _2037;
    wire [13:0] _2028;
    wire [15:0] _2029;
    wire [14:0] _2025;
    wire [15:0] _2026;
    wire [15:0] _2030;
    wire [14:0] _2022;
    wire [15:0] _2023;
    wire _2020;
    wire [15:0] _2031;
    reg [15:0] _2034;
    wire _2035;
    wire _2019;
    wire _2036;
    wire _2038;
    wire _2041;
    wire _7786;
    wire _7784;
    wire _7782;
    wire _7783;
    wire _7785;
    wire _7787;
    wire _7780;
    wire _7781;
    wire _7788;
    wire _7789;
    wire _4662;
    wire _4663;
    wire [2:0] _2091;
    wire [2:0] _7759;
    wire [2:0] _7760;
    wire [2:0] _7755;
    wire _7751;
    wire _7749;
    wire _7750;
    wire _7752;
    wire [2:0] _7756;
    wire _7747;
    wire [2:0] _7761;
    wire [2:0] _7762;
    wire [2:0] _7741;
    wire [2:0] _7742;
    wire [2:0] _7737;
    wire _7733;
    wire _7731;
    wire _7732;
    wire _7734;
    wire [2:0] _7738;
    wire _7729;
    wire [2:0] _7743;
    wire [2:0] _7744;
    wire _2164;
    wire _7714;
    wire _2799;
    wire _2775;
    wire _2776;
    wire _7339;
    wire _7337;
    wire _2768;
    wire _7313;
    wire _4545;
    wire _2485;
    wire _2484;
    wire _2483;
    wire _2482;
    wire _2481;
    wire _2480;
    wire _2479;
    wire _3523;
    wire _3516;
    wire _6233;
    wire _6030;
    wire _6031;
    wire _185;
    reg _6001;
    wire _6220;
    wire _6218;
    wire _6219;
    wire _6034;
    wire _6032;
    wire _6033;
    wire _6035;
    wire _6037;
    wire _186;
    reg g_last;
    wire _4660;
    wire _4657;
    wire _4661;
    wire _6026;
    wire _6025;
    wire _6024;
    wire _6023;
    wire _6022;
    wire _6021;
    wire _6020;
    wire _6016;
    wire _6015;
    wire _6014;
    wire _6013;
    wire _6012;
    wire _6011;
    wire _6010;
    wire _6009;
    wire [7:0] _6017;
    wire [7:0] _6018;
    wire _6019;
    reg _6027;
    wire _5573;
    wire _6048;
    wire _6049;
    wire [4:0] _6044;
    wire _6046;
    wire _6041;
    wire _6043;
    wire _6047;
    wire _6050;
    wire [7:0] _6051;
    wire [7:0] _6052;
    wire [7:0] _187;
    reg [7:0] _6040;
    wire _6063;
    wire _6064;
    wire [4:0] _6059;
    wire _6061;
    wire _6056;
    wire _6058;
    wire _6062;
    wire _6065;
    wire [7:0] _6066;
    wire [7:0] _6067;
    wire [7:0] _188;
    reg [7:0] _6055;
    wire _6078;
    wire _6079;
    wire [4:0] _6074;
    wire _6076;
    wire _6071;
    wire _6073;
    wire _6077;
    wire _6080;
    wire [7:0] _6081;
    wire [7:0] _6082;
    wire [7:0] _189;
    reg [7:0] _6070;
    wire _6093;
    wire _6094;
    wire [4:0] _6089;
    wire _6091;
    wire _6086;
    wire _6088;
    wire _6092;
    wire _6095;
    wire [7:0] _6096;
    wire [7:0] _6097;
    wire [7:0] _190;
    reg [7:0] _6085;
    wire [31:0] _6205;
    wire [30:0] _6198;
    wire [31:0] _6200;
    wire _6191;
    wire _6192;
    wire [31:0] _6194;
    wire [30:0] _6188;
    wire [31:0] _6190;
    wire [31:0] _6195;
    wire [5:0] _6180;
    wire _6185;
    wire _6186;
    wire [9:0] _6175;
    wire _6177;
    wire _6178;
    wire _6174;
    wire _6179;
    wire _6187;
    wire [31:0] _6196;
    wire [31:0] _6197;
    wire [31:0] _6201;
    wire [31:0] _6202;
    wire [31:0] _6203;
    wire _6108;
    wire _6109;
    wire [4:0] _6104;
    wire _6106;
    wire _6101;
    wire _6103;
    wire _6107;
    wire _6110;
    wire [7:0] _6111;
    wire [7:0] _6112;
    wire [7:0] _191;
    reg [7:0] _6100;
    wire _6123;
    wire _6124;
    wire [4:0] _6119;
    wire _6121;
    wire _6116;
    wire _6118;
    wire _6122;
    wire _6125;
    wire [7:0] _6126;
    wire [7:0] _6127;
    wire [7:0] _192;
    reg [7:0] _6115;
    wire _6138;
    wire _6139;
    wire [4:0] _6134;
    wire _6136;
    wire _6131;
    wire _6133;
    wire _6137;
    wire _6140;
    wire [7:0] _6141;
    wire [7:0] _6142;
    wire [7:0] _193;
    reg [7:0] _6130;
    wire _6153;
    wire _6154;
    wire [4:0] _6149;
    wire _6151;
    wire _6146;
    wire _6148;
    wire _6152;
    wire _6155;
    wire [7:0] _6156;
    wire [7:0] _6157;
    wire [7:0] _194;
    reg [7:0] _6145;
    wire [31:0] _6167;
    wire _6164;
    wire _6165;
    wire [31:0] _6168;
    wire [30:0] _6161;
    wire [31:0] _6163;
    wire [31:0] _6169;
    wire [30:0] _6158;
    wire [31:0] _6160;
    wire [31:0] _6170;
    wire [31:0] _6171;
    wire [31:0] _6172;
    wire [31:0] _6173;
    wire [31:0] _6204;
    wire [31:0] _6206;
    wire [31:0] _6208;
    wire [31:0] _195;
    reg [31:0] g_crc;
    wire _5572;
    wire _5574;
    wire _6028;
    wire _6029;
    reg _6221;
    wire _6222;
    wire _6223;
    wire _2076;
    wire _2075;
    wire _2074;
    wire _2073;
    wire _2072;
    wire _2071;
    wire _2070;
    wire _2069;
    wire [2:0] _2065;
    reg f_samp1;
    wire _2062;
    wire _2063;
    reg _2059;
    wire _2060;
    wire _2052;
    wire _2051;
    wire _2050;
    wire _2049;
    wire _2048;
    wire _2047;
    wire _2046;
    wire _2045;
    wire [2:0] _2044;
    reg _2053;
    reg _2056;
    wire _2061;
    wire _2043;
    wire _2064;
    wire _2078;
    wire _2171;
    wire _2168;
    wire _2167;
    wire _2169;
    wire _2172;
    wire _2173;
    wire _2166;
    wire _2174;
    wire _2175;
    wire _6215;
    wire _6212;
    wire _6209;
    wire _6210;
    wire _6213;
    wire _6214;
    wire _6216;
    wire _6224;
    wire _6226;
    wire _6228;
    wire _6230;
    wire _6232;
    wire _196;
    reg f_lane1_out;
    wire _3502;
    wire _3503;
    wire _3498;
    wire _3499;
    wire _3495;
    wire _3493;
    wire _3491;
    wire _3492;
    wire _3494;
    wire _3496;
    wire _3500;
    wire _3501;
    wire _3504;
    wire _3505;
    wire _3506;
    wire _3510;
    wire _6235;
    wire _197;
    reg g_ck_slot;
    wire _3514;
    wire _3512;
    wire _3511;
    wire _3513;
    wire _3515;
    wire _3517;
    wire _3521;
    wire _3522;
    wire f_strobe1;
    wire _3564;
    wire _2452;
    wire _2449;
    wire [13:0] _2440;
    wire [15:0] _2441;
    wire [14:0] _2437;
    wire [15:0] _2438;
    wire [15:0] _2442;
    wire [14:0] _2434;
    wire [15:0] _2435;
    wire _2432;
    wire [15:0] _2443;
    reg [15:0] _2446;
    wire _2447;
    wire _2431;
    wire _2448;
    wire _2450;
    wire _2453;
    wire _2313;
    wire _2454;
    wire _2488;
    wire _3557;
    wire _6236;
    wire _3546;
    wire _3547;
    wire _3551;
    wire _6238;
    wire _198;
    reg g_ck_slot_0;
    wire _3555;
    wire _3553;
    wire _3552;
    wire _3554;
    wire _3556;
    wire _3558;
    wire _3562;
    wire _3563;
    wire f_strobe0;
    wire _6239;
    wire _199;
    wire [6:0] _6253;
    wire [7:0] _6254;
    wire _6248;
    wire _6249;
    wire _6250;
    wire _6244;
    wire _6245;
    wire _6246;
    wire _6251;
    wire _6241;
    wire _6242;
    wire _6252;
    wire _200;
    wire [7:0] _6256;
    wire [7:0] _201;
    reg [7:0] f_strobes;
    wire _2478;
    wire [2:0] _2477;
    reg f_samp0;
    wire _2474;
    wire _2475;
    reg _2471;
    wire _2472;
    wire _2464;
    wire _2463;
    wire _2462;
    wire _2461;
    wire _2460;
    wire _2459;
    wire _2458;
    wire _2457;
    wire [2:0] _2456;
    reg _2465;
    reg _2468;
    wire _2473;
    wire _2455;
    wire _2476;
    wire _2487;
    wire _2580;
    wire _2577;
    wire _2576;
    wire _2578;
    wire _2581;
    wire _2582;
    wire _7219;
    wire _7217;
    wire _7215;
    wire _7216;
    wire _7218;
    wire _7220;
    wire _7213;
    wire _7214;
    wire _7221;
    wire _7222;
    wire _4621;
    wire _4622;
    wire [2:0] _2500;
    wire [2:0] _7192;
    wire [2:0] _7193;
    wire [2:0] _7188;
    wire _7184;
    wire _7182;
    wire _7183;
    wire _7185;
    wire [2:0] _7189;
    wire _7180;
    wire [2:0] _7194;
    wire [2:0] _7195;
    wire [2:0] _7174;
    wire [2:0] _7175;
    wire [2:0] _7170;
    wire _6259;
    wire _6257;
    wire _6258;
    wire _6260;
    wire _6262;
    wire _202;
    reg g_last_0;
    wire _4619;
    wire _4616;
    wire _4620;
    wire _5969;
    wire _5968;
    wire _5967;
    wire _5966;
    wire _5965;
    wire _5964;
    wire _5963;
    wire _5959;
    wire _5958;
    wire _5957;
    wire _5956;
    wire _5955;
    wire _5954;
    wire _5953;
    wire _6271;
    wire _6273;
    wire _6275;
    wire _203;
    reg _2767;
    wire [7:0] _6279;
    wire [7:0] _204;
    reg [7:0] _6278;
    wire [7:0] _205;
    wire _5298;
    wire _5299;
    wire [8:0] _5296;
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
    wire _5226;
    wire _5227;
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
    wire [4:0] _6281;
    wire [4:0] _6282;
    wire [4:0] _206;
    reg [4:0] _5110;
    wire _5112;
    wire _5113;
    wire [7:0] _6290;
    wire [7:0] _6288;
    wire [7:0] _6291;
    wire [7:0] _207;
    reg [7:0] _6287;
    wire [6:0] _6449;
    wire [7:0] _6450;
    wire [6:0] _6447;
    wire [7:0] _6448;
    wire _6002;
    wire [7:0] _6451;
    wire [7:0] _6452;
    wire [7:0] _6453;
    wire [7:0] _6454;
    wire [7:0] _6455;
    wire [7:0] _3088;
    wire [7:0] _3087;
    wire [7:0] _3086;
    wire [7:0] _3085;
    wire [7:0] _3084;
    wire [7:0] _3083;
    wire [7:0] _3082;
    wire [7:0] _3081;
    wire [7:0] _3080;
    wire [7:0] _3079;
    wire [7:0] _3078;
    wire [7:0] _3077;
    wire [7:0] _3076;
    wire [7:0] _3075;
    wire [7:0] _3074;
    wire [7:0] _3073;
    reg [11:0] _2663;
    wire [11:0] _2826;
    wire [11:0] _6292;
    wire [11:0] _6293;
    wire [11:0] _208;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2827;
    wire [11:0] _2823;
    wire [11:0] _6294;
    wire [11:0] _6295;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2824;
    wire _1843;
    wire [11:0] _6320;
    wire [11:0] _6321;
    wire [11:0] _6322;
    wire [11:0] _6323;
    wire [11:0] _6309;
    wire [11:0] _6310;
    wire [11:0] _6324;
    wire [11:0] _210;
    reg [11:0] _6305;
    wire [11:0] _6328;
    wire [11:0] _6329;
    wire [3:0] _6306;
    wire [11:0] _6307;
    wire [11:0] _6325;
    wire [11:0] _6326;
    wire [11:0] _6327;
    wire [11:0] _6330;
    wire [11:0] _211;
    reg [11:0] _1830;
    wire [12:0] _1831;
    wire _1837;
    wire _1838;
    wire _6334;
    wire _6335;
    wire _212;
    reg _3066;
    wire _6412;
    wire _6413;
    wire _6341;
    wire _6342;
    wire _6337;
    wire _6339;
    wire _6343;
    wire _213;
    reg _1827;
    wire _6344;
    wire _214;
    reg _6333;
    wire _6409;
    wire _2797;
    wire _2798;
    wire _2256;
    wire _2257;
    wire [12:0] _2251;
    wire _6352;
    wire _6353;
    wire [4:0] _6348;
    wire _6350;
    wire _6345;
    wire _6347;
    wire _6351;
    wire _6354;
    wire [7:0] _6355;
    wire [7:0] _6356;
    wire [7:0] _215;
    reg [7:0] _2248;
    wire _6364;
    wire _6365;
    wire [4:0] _6360;
    wire _6362;
    wire _6357;
    wire _6359;
    wire _6363;
    wire _6366;
    wire [7:0] _6367;
    wire [7:0] _6368;
    wire [7:0] _216;
    reg [7:0] _2244;
    wire [3:0] _2245;
    wire [11:0] _2249;
    wire [12:0] _2250;
    wire [12:0] f_pkt_addr1;
    wire _2253;
    wire _2254;
    wire _6376;
    wire _6377;
    wire [4:0] _6372;
    wire _6374;
    wire _6369;
    wire _6371;
    wire _6375;
    wire _6378;
    wire [7:0] _6379;
    wire [7:0] _6380;
    wire [7:0] _217;
    reg [7:0] _2239;
    wire [3:0] _2236;
    wire [11:0] _2240;
    wire [11:0] _6395;
    wire [11:0] _6392;
    wire _6390;
    wire [11:0] _6393;
    wire _2229;
    wire f_pkt_wr1;
    wire _6383;
    wire _6385;
    wire _6387;
    wire _218;
    reg f_pkt_wv1;
    wire _2208;
    wire _2231;
    wire _2203;
    wire f_pkt_push1;
    wire _2232;
    wire f_pkt_acc1;
    wire [11:0] _6396;
    wire [11:0] _6398;
    wire [11:0] _219;
    reg [11:0] _2235;
    wire _2241;
    wire _2255;
    wire _2258;
    wire _2794;
    wire _2789;
    wire _6406;
    wire _6408;
    wire _220;
    reg _2782;
    wire _2778;
    wire _2779;
    wire _2783;
    wire _2785;
    wire _2790;
    wire _2795;
    wire f_pkt_tx_req1;
    wire _2805;
    wire _2806;
    wire _2771;
    wire _2772;
    wire _2802;
    wire _2803;
    wire _2804;
    wire _2807;
    wire f_pkt_gh;
    wire _6410;
    wire _6414;
    wire _6416;
    wire _6418;
    wire _6420;
    wire _221;
    reg _2810;
    wire _6421;
    wire _222;
    wire _1839;
    wire _1840;
    wire _1841;
    wire _6425;
    wire _6426;
    wire _6423;
    wire _6427;
    wire _223;
    reg _6317;
    wire _6318;
    wire _6313;
    wire _6311;
    wire _6314;
    wire _6319;
    wire _6434;
    wire _6435;
    wire _1816;
    wire _1817;
    wire _6430;
    wire _6301;
    wire _6297;
    wire _6298;
    wire _6299;
    wire _6302;
    wire _6432;
    wire _6436;
    wire _224;
    reg _1824;
    wire _1842;
    wire _1844;
    wire [11:0] _6437;
    wire [11:0] _225;
    reg [11:0] _2662;
    wire [11:0] _2825;
    wire [11:0] _2828;
    wire [11:0] _2829;
    wire [3:0] _6438;
    wire [3:0] _226;
    reg [3:0] _3072;
    reg [7:0] _3089;
    wire [7:0] _6442;
    wire [7:0] _227;
    reg [7:0] _6441;
    wire [7:0] _228;
    wire _6003;
    wire _6004;
    wire [7:0] _6005;
    wire [7:0] _6007;
    wire [7:0] _6008;
    wire [7:0] _6443;
    wire [7:0] _6444;
    wire [7:0] _6445;
    wire [7:0] _6446;
    wire [7:0] _6456;
    wire [7:0] _229;
    reg [7:0] g_byte;
    wire [7:0] _6608;
    wire [7:0] _6464;
    wire [7:0] _6462;
    wire [7:0] _6465;
    wire [7:0] _6466;
    wire [7:0] _230;
    reg [7:0] _6461;
    wire _5080;
    wire [7:0] _5082;
    wire _5078;
    wire [7:0] _5079;
    wire [7:0] _5083;
    wire [1:0] _5073;
    wire [7:0] _5075;
    wire [1:0] _5071;
    wire [7:0] _5072;
    wire [7:0] _5076;
    wire [2:0] _5066;
    wire [7:0] _5068;
    wire [2:0] _5064;
    wire [7:0] _5065;
    wire [7:0] _5069;
    wire [3:0] _5059;
    wire [7:0] _5061;
    wire [3:0] _5057;
    wire [7:0] _5058;
    wire [7:0] _5062;
    wire [4:0] _5052;
    wire [7:0] _5054;
    wire [4:0] _5050;
    wire [7:0] _5051;
    wire [7:0] _5055;
    wire [5:0] _5045;
    wire [7:0] _5047;
    wire [5:0] _5043;
    wire [7:0] _5044;
    wire [7:0] _5048;
    wire [6:0] _5038;
    wire [7:0] _5040;
    wire [6:0] _5036;
    wire [7:0] _5037;
    wire [7:0] _5041;
    wire _6470;
    wire _6472;
    wire _6468;
    wire _6474;
    wire _6475;
    wire _231;
    reg f_rx_msb;
    wire [7:0] _5034;
    wire [2:0] _5029;
    wire [2:0] _5030;
    reg [7:0] _5084;
    wire [3:0] _6493;
    wire [3:0] _6492;
    wire [7:0] _6494;
    wire [1:0] _6490;
    wire [5:0] _6489;
    wire [7:0] _6491;
    wire _6487;
    wire [6:0] _6486;
    wire [7:0] _6488;
    reg [7:0] _6495;
    wire [3:0] _6483;
    wire [3:0] _6482;
    wire [7:0] _6484;
    wire [5:0] _6480;
    wire [1:0] _6479;
    wire [7:0] _6481;
    wire [6:0] _6477;
    reg [7:0] _5813;
    wire [3:0] _5793;
    wire [7:0] _5794;
    wire [5:0] _5789;
    wire [7:0] _5790;
    wire [6:0] _5785;
    wire [7:0] _5786;
    wire _5779;
    wire [1:0] _5780;
    wire [3:0] _5781;
    wire [7:0] _5782;
    wire [7:0] _5783;
    wire _5778;
    wire [7:0] _5787;
    wire _5777;
    wire [7:0] _5791;
    wire _5776;
    wire [7:0] _5795;
    wire [7:0] _5814;
    wire _6476;
    wire [7:0] _6478;
    reg [7:0] _6485;
    reg [7:0] _6496;
    wire [7:0] _6497;
    wire [7:0] _232;
    reg [7:0] f_rx_sr;
    wire [7:0] _5085;
    reg [7:0] f_eng_d;
    wire _6463;
    wire _6598;
    wire _6457;
    wire _6458;
    wire _6596;
    wire [3:0] _6585;
    wire [1:0] _5806;
    wire [4:0] _6510;
    wire [3:0] _6506;
    wire _6508;
    wire _6503;
    wire _6504;
    wire _6501;
    wire _6499;
    wire _6500;
    wire _6502;
    wire _6505;
    wire _6509;
    wire [4:0] _6511;
    wire [4:0] _233;
    reg [4:0] _5802;
    wire [2:0] _5803;
    wire [2:0] _5775;
    wire _5804;
    wire [1:0] _5807;
    wire [4:0] _5773;
    wire [4:0] _5772;
    wire [4:0] _5771;
    wire [4:0] _5770;
    wire [4:0] _5769;
    wire [4:0] _5768;
    wire [4:0] _5767;
    wire [4:0] _6525;
    wire [2:0] _6522;
    wire _6524;
    wire [4:0] _6526;
    wire [4:0] _6527;
    wire [4:0] _234;
    reg [4:0] _5764;
    wire [4:0] _6531;
    wire [2:0] _6528;
    wire _6530;
    wire [4:0] _6532;
    wire [4:0] _6533;
    wire [4:0] _235;
    reg [4:0] _5761;
    wire [4:0] _6537;
    wire [2:0] _6534;
    wire _6536;
    wire [4:0] _6538;
    wire [4:0] _6539;
    wire [4:0] _236;
    reg [4:0] _5758;
    wire [4:0] _6543;
    wire [2:0] _6540;
    wire _6542;
    wire [4:0] _6544;
    wire [4:0] _6545;
    wire [4:0] _237;
    reg [4:0] _5755;
    wire [4:0] _6549;
    wire [2:0] _6546;
    wire _6548;
    wire [4:0] _6550;
    wire [4:0] _6551;
    wire [4:0] _238;
    reg [4:0] _5752;
    wire [4:0] _6555;
    wire [2:0] _6552;
    wire _6554;
    wire [4:0] _6556;
    wire [4:0] _6557;
    wire [4:0] _239;
    reg [4:0] _5749;
    wire [4:0] _6561;
    wire [2:0] _6558;
    wire _6560;
    wire [4:0] _6562;
    wire [4:0] _6563;
    wire [4:0] _240;
    reg [4:0] _5746;
    wire [4:0] _6567;
    wire [2:0] _6564;
    wire _6566;
    wire [4:0] _6568;
    wire _6519;
    wire _6520;
    wire _6517;
    wire _6515;
    wire _6513;
    wire _6514;
    wire _6516;
    wire _6518;
    wire _6521;
    wire [4:0] _6569;
    wire [4:0] _241;
    reg [4:0] _5743;
    wire [39:0] _5765;
    wire [4:0] _5766;
    reg [4:0] _5774;
    wire [1:0] _5796;
    wire _5798;
    wire _5799;
    wire [1:0] _5808;
    reg [4:0] _6582;
    wire [4:0] _6577;
    wire [4:0] _6583;
    wire _6584;
    wire [3:0] _6587;
    wire _6573;
    wire [3:0] _6575;
    wire _6571;
    wire [3:0] _6588;
    wire _6570;
    wire [3:0] _6589;
    wire [3:0] _6590;
    wire [3:0] _242;
    reg [3:0] f_rx_n;
    wire _4418;
    wire _4419;
    wire [2:0] _3463;
    wire [2:0] _3462;
    wire [2:0] _3461;
    wire [2:0] _3460;
    reg [2:0] f_w_rx_pin;
    wire _4411;
    wire _4410;
    wire f_partial;
    wire _4413;
    wire _4420;
    wire [1:0] _3455;
    wire [1:0] _3454;
    wire [1:0] _3453;
    wire [1:0] _3452;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _4408;
    wire _4409;
    wire _4421;
    reg f_eng_push;
    wire _4430;
    wire _4427;
    wire _4428;
    wire _4426;
    wire _4429;
    wire _4431;
    wire _6599;
    wire _5846;
    reg _6593;
    wire _243;
    wire _6594;
    wire _244;
    wire _6601;
    wire _245;
    reg f_eng_wait;
    wire [7:0] _6607;
    wire _6289;
    wire _6605;
    wire _4366;
    wire _4367;
    wire _2197;
    wire [2:0] _2191;
    wire _2186;
    wire g_tx_bit_0;
    wire _2187;
    wire _2188;
    wire _2189;
    wire [2:0] _2192;
    wire _2194;
    wire _2195;
    wire _2153;
    wire _2152;
    wire _2154;
    wire _2196;
    wire _2198;
    reg _2201;
    wire _2144;
    wire _2145;
    wire _2139;
    wire g_rx_push;
    wire _2146;
    reg g_push_r;
    wire _2202;
    wire _4368;
    wire _6283;
    wire _6284;
    wire _6603;
    wire _6606;
    wire _246;
    reg _4365;
    wire _4371;
    wire _4370;
    wire _4372;
    wire [7:0] _6609;
    wire [7:0] _6610;
    wire [7:0] _247;
    wire [7:0] _248;
    wire [8:0] _5099;
    wire [7:0] _6611;
    wire [7:0] _249;
    reg [7:0] _5097;
    wire _6612;
    wire _5937;
    wire _5938;
    wire _6613;
    wire _250;
    reg _5094;
    wire [8:0] _5098;
    wire [8:0] _5100;
    reg [8:0] _5114;
    wire [4:0] _6619;
    wire _6616;
    wire _4554;
    wire _4555;
    wire _4556;
    wire _4557;
    wire _4547;
    wire _4548;
    wire _4549;
    wire _4550;
    wire _4558;
    wire _4508;
    wire _4506;
    wire _4509;
    wire _6614;
    wire _6615;
    wire _251;
    wire _6617;
    wire [4:0] _6620;
    wire [4:0] _252;
    reg [4:0] _5091;
    reg [8:0] _5301;
    wire [7:0] _5302;
    wire _5946;
    wire _5947;
    wire [7:0] _5948;
    wire _253;
    wire _4520;
    wire _4518;
    wire _4519;
    wire _4521;
    wire [7:0] _5950;
    wire [6:0] _6627;
    wire [7:0] _6628;
    wire [6:0] _6625;
    wire [7:0] _6626;
    wire [7:0] _6629;
    wire [7:0] _6630;
    wire [7:0] _6631;
    wire [7:0] _6632;
    wire [7:0] _6633;
    wire [7:0] _6621;
    wire [7:0] _6622;
    wire [7:0] _6623;
    wire [7:0] _6624;
    wire [7:0] _6634;
    wire [7:0] _254;
    reg [7:0] g_byte_0;
    wire _4515;
    wire _4512;
    wire _4513;
    wire _4516;
    wire [7:0] _5951;
    wire _5952;
    wire [7:0] _5960;
    wire _5945;
    wire [7:0] _5961;
    wire _5962;
    wire [2:0] _6642;
    wire [2:0] _6643;
    wire [2:0] _6644;
    wire [2:0] _6645;
    wire [2:0] _6646;
    wire [2:0] _6636;
    wire [2:0] _6637;
    wire [2:0] _6638;
    wire [2:0] _6639;
    wire [2:0] _6640;
    wire [2:0] _6647;
    wire [2:0] _6649;
    wire [2:0] _255;
    reg [2:0] g_bitpos;
    reg _5970;
    wire _5671;
    wire _6660;
    wire _6661;
    wire [4:0] _6656;
    wire _6658;
    wire _6653;
    wire _6655;
    wire _6659;
    wire _6662;
    wire [7:0] _6663;
    wire [7:0] _6664;
    wire [7:0] _256;
    reg [7:0] _6652;
    wire _6675;
    wire _6676;
    wire [4:0] _6671;
    wire _6673;
    wire _6668;
    wire _6670;
    wire _6674;
    wire _6677;
    wire [7:0] _6678;
    wire [7:0] _6679;
    wire [7:0] _257;
    reg [7:0] _6667;
    wire _6690;
    wire _6691;
    wire [4:0] _6686;
    wire _6688;
    wire _6683;
    wire _6685;
    wire _6689;
    wire _6692;
    wire [7:0] _6693;
    wire [7:0] _6694;
    wire [7:0] _258;
    reg [7:0] _6682;
    wire _6705;
    wire _6706;
    wire [4:0] _6701;
    wire _6703;
    wire _6698;
    wire _6700;
    wire _6704;
    wire _6707;
    wire [7:0] _6708;
    wire [7:0] _6709;
    wire [7:0] _259;
    reg [7:0] _6697;
    wire [31:0] _6817;
    wire [30:0] _6810;
    wire [31:0] _6812;
    wire _6803;
    wire _6804;
    wire [31:0] _6806;
    wire [30:0] _6800;
    wire [31:0] _6802;
    wire [31:0] _6807;
    wire [5:0] _6792;
    wire _6797;
    wire _6798;
    wire [9:0] _6787;
    wire _6789;
    wire _6790;
    wire _6786;
    wire _6791;
    wire _6799;
    wire [31:0] _6808;
    wire [31:0] _6809;
    wire [31:0] _6813;
    wire [31:0] _6814;
    wire [31:0] _6815;
    wire _6720;
    wire _6721;
    wire [4:0] _6716;
    wire _6718;
    wire _6713;
    wire _6715;
    wire _6719;
    wire _6722;
    wire [7:0] _6723;
    wire [7:0] _6724;
    wire [7:0] _260;
    reg [7:0] _6712;
    wire _6735;
    wire _6736;
    wire [4:0] _6731;
    wire _6733;
    wire _6728;
    wire _6730;
    wire _6734;
    wire _6737;
    wire [7:0] _6738;
    wire [7:0] _6739;
    wire [7:0] _261;
    reg [7:0] _6727;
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
    wire [7:0] _262;
    reg [7:0] _6742;
    wire _6765;
    wire _6766;
    wire [4:0] _6761;
    wire _6763;
    wire _6758;
    wire _6760;
    wire _6764;
    wire _6767;
    wire [7:0] _6768;
    wire [7:0] _6769;
    wire [7:0] _263;
    reg [7:0] _6757;
    wire [31:0] _6779;
    wire _6776;
    wire _6777;
    wire [31:0] _6780;
    wire [30:0] _6773;
    wire [31:0] _6775;
    wire [31:0] _6781;
    wire [30:0] _6770;
    wire [31:0] _6772;
    wire [31:0] _6782;
    wire [31:0] _6783;
    wire [31:0] _6784;
    wire [31:0] _6785;
    wire [31:0] _6816;
    wire [31:0] _6818;
    wire [31:0] _6820;
    wire [31:0] _264;
    reg [31:0] g_crc_0;
    wire _5670;
    wire _5672;
    wire _5971;
    wire _5972;
    wire _7166;
    wire _7164;
    wire _7165;
    wire _7167;
    wire [2:0] _7171;
    wire _7162;
    wire [2:0] _7176;
    wire _6831;
    wire _6832;
    wire [4:0] _6827;
    wire _6829;
    wire _6824;
    wire _6826;
    wire _6830;
    wire _6833;
    wire [7:0] _6834;
    wire [7:0] _6835;
    wire [7:0] _265;
    reg [7:0] _6823;
    wire [5:0] _6905;
    wire [5:0] _6900;
    wire _5664;
    wire _2552;
    wire _6889;
    wire _6843;
    wire _6844;
    wire [4:0] _6839;
    wire _6841;
    wire _6836;
    wire _6838;
    wire _6842;
    wire _6845;
    wire [7:0] _6846;
    wire [7:0] _6847;
    wire [7:0] _266;
    reg [7:0] _5643;
    wire _6855;
    wire _6856;
    wire [4:0] _6851;
    wire _6853;
    wire _6848;
    wire _6850;
    wire _6854;
    wire _6857;
    wire [7:0] _6858;
    wire [7:0] _6859;
    wire [7:0] _267;
    reg [7:0] _5640;
    wire [15:0] _5644;
    wire _6867;
    wire _6868;
    wire [4:0] _6863;
    wire _6865;
    wire _6860;
    wire _6862;
    wire _6866;
    wire _6869;
    wire [7:0] _6870;
    wire [7:0] _6871;
    wire [7:0] _268;
    reg [7:0] _5635;
    wire _6879;
    wire _6880;
    wire [4:0] _6875;
    wire _6877;
    wire _6872;
    wire _6874;
    wire _6878;
    wire _6881;
    wire [7:0] _6882;
    wire [7:0] _6883;
    wire [7:0] _269;
    reg [7:0] _5632;
    wire [15:0] _5636;
    wire [15:0] _5637;
    wire [15:0] _5645;
    wire _5647;
    wire _5623;
    wire _5624;
    wire _5648;
    wire _6885;
    wire _6886;
    wire _6887;
    wire _6888;
    wire _6890;
    wire _270;
    reg g_hunt;
    wire _5662;
    wire _5661;
    wire _5663;
    wire _5665;
    wire _5666;
    wire [5:0] _6901;
    wire [5:0] _6902;
    wire [5:0] _6903;
    wire [5:0] _6894;
    wire [5:0] _6895;
    wire [5:0] _6896;
    wire [5:0] _6897;
    wire [5:0] _6898;
    wire [5:0] _6904;
    wire [5:0] _6906;
    wire [5:0] _6908;
    wire [5:0] _271;
    reg [5:0] g_left;
    wire _2591;
    wire _2592;
    wire [7:0] _6928;
    wire [7:0] _6929;
    wire [7:0] _272;
    reg [7:0] g_lim;
    wire [15:0] _2527;
    wire _6937;
    wire _6938;
    wire [4:0] _6933;
    wire _6935;
    wire _6930;
    wire _6932;
    wire _6936;
    wire _6939;
    wire [7:0] _6940;
    wire [7:0] _6941;
    wire [7:0] _273;
    reg [7:0] _2521;
    wire _6949;
    wire _6950;
    wire [4:0] _6945;
    wire _6947;
    wire _6942;
    wire _6944;
    wire _6948;
    wire _6951;
    wire [7:0] _6952;
    wire [7:0] _6953;
    wire [7:0] _274;
    reg [7:0] _2518;
    wire [15:0] _2522;
    wire _6955;
    wire _6956;
    wire _6957;
    wire _6959;
    wire _275;
    reg g_prev;
    wire _4613;
    wire _6961;
    wire _6962;
    wire _276;
    reg _4609;
    wire _4605;
    wire _2403;
    wire [17:0] _2398;
    wire [18:0] _2394;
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
    wire _7046;
    wire _7043;
    wire _7044;
    wire _7045;
    wire _2426;
    wire _2427;
    wire [15:0] _2365;
    wire [15:0] _7028;
    wire [15:0] _7029;
    wire [15:0] _7030;
    wire [15:0] _7032;
    wire [15:0] _7033;
    wire [15:0] _7035;
    wire _7011;
    wire [16:0] _7003;
    reg [16:0] _7006;
    wire [16:0] _6998;
    wire [16:0] _6997;
    wire [16:0] _6999;
    reg [16:0] _7002;
    wire _6973;
    wire _6974;
    wire [4:0] _6969;
    wire _6971;
    wire _6966;
    wire _6968;
    wire _6972;
    wire _6975;
    wire [7:0] _6976;
    wire [7:0] _6977;
    wire [7:0] _277;
    reg [7:0] _6965;
    wire [8:0] _7015;
    wire [7:0] _7017;
    wire [7:0] _7018;
    wire [7:0] _7019;
    wire [7:0] _7021;
    wire [7:0] _278;
    reg [7:0] _6986;
    wire [8:0] _7014;
    wire [8:0] _7016;
    wire _7022;
    wire _7023;
    wire _7024;
    wire _7026;
    wire _279;
    reg g_extra;
    wire [16:0] _7007;
    wire [16:0] _6993;
    wire _7008;
    wire _2429;
    wire _2430;
    wire _6991;
    wire _2423;
    wire _2422;
    wire _2424;
    wire _6990;
    wire _6992;
    wire _7009;
    wire _2316;
    wire _2317;
    wire _2318;
    wire _7012;
    wire _6988;
    wire _6987;
    wire _6989;
    wire _7013;
    wire [15:0] _7037;
    wire _6982;
    wire _6979;
    wire _6978;
    wire _6980;
    wire _6981;
    wire _6983;
    wire [15:0] _7038;
    wire [15:0] _7040;
    wire [15:0] _280;
    reg [15:0] g_ph;
    wire _2425;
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
    wire _2428;
    wire [17:0] _2419;
    wire _2417;
    wire _2418;
    wire [18:0] _2420;
    wire [17:0] _2415;
    wire [14:0] _2406;
    wire [15:0] _2407;
    reg [15:0] _2410;
    wire [18:0] _2412;
    wire _2413;
    wire _2414;
    wire [18:0] _2416;
    wire _2421;
    wire _7041;
    wire _7042;
    wire _7047;
    wire _7048;
    wire _7050;
    wire _281;
    reg g_hoff;
    wire _2360;
    wire [16:0] _2376;
    wire [18:0] _2382;
    wire _2383;
    wire _2384;
    wire [18:0] _2386;
    wire [17:0] _2341;
    wire [18:0] _2334;
    wire _7058;
    wire _7059;
    wire [4:0] _7054;
    wire _7056;
    wire _7051;
    wire _7053;
    wire _7057;
    wire _7060;
    wire [7:0] _7061;
    wire [7:0] _7062;
    wire [7:0] _282;
    reg [7:0] _2328;
    wire _7070;
    wire _7071;
    wire [4:0] _7066;
    wire _7068;
    wire _7063;
    wire _7065;
    wire _7069;
    wire _7072;
    wire [7:0] _7073;
    wire [7:0] _7074;
    wire [7:0] _283;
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
    wire _971;
    wire _2320;
    wire _2319;
    wire _2321;
    wire _2402;
    wire _2404;
    wire _6960;
    wire _7076;
    wire _7078;
    wire _7080;
    wire _284;
    reg _4603;
    wire _4599;
    wire _4600;
    wire _4604;
    wire _4606;
    wire _4610;
    wire _4598;
    wire _4614;
    wire [14:0] _5628;
    wire [15:0] _5629;
    wire [15:0] _7081;
    wire [15:0] _7082;
    wire [15:0] _7083;
    wire [15:0] _7085;
    wire [15:0] _285;
    reg [15:0] g_sr;
    wire [3:0] _6920;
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
    wire [7:0] _286;
    reg [7:0] _6918;
    wire [3:0] _6919;
    wire _6921;
    wire [3:0] _6922;
    wire [7:0] _6924;
    wire [5:0] _2539;
    wire [7:0] _6914;
    wire [7:0] _6925;
    wire [15:0] _6926;
    wire _6927;
    wire _7143;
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
    wire [7:0] _287;
    reg [7:0] _6795;
    wire [5:0] _6796;
    wire [5:0] _7129;
    wire _7130;
    wire [9:0] _7125;
    wire _7127;
    wire _5622;
    wire _7123;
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
    wire [7:0] _288;
    reg [7:0] _2538;
    wire _7122;
    wire _7124;
    wire _7128;
    wire _7131;
    wire _7133;
    wire _7134;
    wire _7135;
    wire _7136;
    wire _7137;
    wire _7139;
    wire _7141;
    wire _289;
    reg g_len_cap;
    wire _7144;
    wire _7146;
    wire _290;
    reg g_len_known;
    wire [15:0] _2528;
    wire [15:0] _7154;
    wire [15:0] _7155;
    wire _2503;
    wire [15:0] _7156;
    wire [15:0] _7157;
    wire [15:0] _7148;
    wire [15:0] _7149;
    wire [15:0] _7150;
    wire [15:0] _7151;
    wire [15:0] _7152;
    wire [15:0] _7158;
    wire [15:0] _7160;
    wire [15:0] _291;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2586;
    wire _2593;
    wire [2:0] _7177;
    wire [2:0] _7178;
    wire [2:0] _7196;
    wire [2:0] _7198;
    wire [2:0] _292;
    reg [2:0] g_run;
    wire _2501;
    wire _7206;
    wire _7207;
    wire [4:0] _7202;
    wire _7204;
    wire _7199;
    wire _7201;
    wire _7205;
    wire _7208;
    wire [7:0] _7209;
    wire [7:0] _7210;
    wire [7:0] _293;
    reg [7:0] _2492;
    wire [1:0] _2493;
    wire _2495;
    wire _2496;
    wire _2502;
    wire _4623;
    wire _7223;
    wire _7212;
    wire _7224;
    wire _7226;
    wire _294;
    reg g_slip;
    wire [1:0] _2304;
    wire _2306;
    wire _2302;
    reg _2299;
    wire _2292;
    wire _2291;
    wire _2290;
    wire _2289;
    wire _2288;
    wire _2287;
    wire _2286;
    wire _2285;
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
    wire [7:0] _295;
    reg [7:0] _2283;
    wire [2:0] _2284;
    reg _2293;
    reg _2296;
    wire _2300;
    wire _2301;
    wire _2303;
    wire _2307;
    wire _2308;
    wire _2312;
    wire _2575;
    wire _2583;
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
    wire [7:0] _296;
    reg [7:0] _2277;
    wire _2278;
    wire _2279;
    wire _2274;
    wire _2280;
    wire _2584;
    wire _2573;
    wire _2646;
    wire _2647;
    wire [12:0] _2641;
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
    wire [7:0] _297;
    reg [7:0] _2638;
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
    wire [7:0] _298;
    reg [7:0] _2634;
    wire [3:0] _2635;
    wire [11:0] _2639;
    wire [12:0] _2640;
    wire [12:0] f_pkt_addr0;
    wire _2643;
    wire _2644;
    wire _7282;
    wire _7283;
    wire [4:0] _7278;
    wire _7280;
    wire _7275;
    wire _7277;
    wire _7281;
    wire _7284;
    wire [7:0] _7285;
    wire [7:0] _7286;
    wire [7:0] _299;
    reg [7:0] _2629;
    wire [3:0] _2626;
    wire [11:0] _2630;
    wire [11:0] _7303;
    wire [11:0] _7300;
    wire _7298;
    wire [11:0] _7301;
    wire [1:0] _7289;
    wire [1:0] _7291;
    wire [1:0] _300;
    reg [1:0] _2227;
    wire _2619;
    wire _2223;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _7293;
    wire _7295;
    wire _7297;
    wire _301;
    reg f_pkt_wv0;
    wire _2617;
    wire _2621;
    wire _2612;
    wire f_pkt_push0;
    wire _2622;
    wire f_pkt_acc0;
    wire [11:0] _7304;
    wire [11:0] _7306;
    wire [11:0] _302;
    reg [11:0] _2625;
    wire _2631;
    wire _2645;
    wire _2648;
    wire _7307;
    wire _7308;
    wire _303;
    wire _2568;
    wire _2569;
    wire _2570;
    wire _2571;
    wire _2572;
    wire _2574;
    wire _2585;
    wire _4544;
    wire _4546;
    wire _7309;
    wire _7310;
    wire _7311;
    wire _7315;
    wire _7317;
    wire _7319;
    wire _304;
    reg _2762;
    wire _2763;
    wire _2315;
    wire _2758;
    wire _6270;
    wire _7321;
    wire _6266;
    wire _6264;
    wire _6267;
    wire _6268;
    wire _7323;
    wire _305;
    reg _2756;
    wire _2752;
    wire _7331;
    wire _7332;
    wire [4:0] _7327;
    wire _7329;
    wire _7324;
    wire _7326;
    wire _7330;
    wire _7333;
    wire [7:0] _7334;
    wire [7:0] _7335;
    wire [7:0] _306;
    reg [7:0] _2566;
    wire _2567;
    wire _2753;
    wire _2757;
    wire _2759;
    wire _2764;
    wire _2769;
    wire f_pkt_tx_req0;
    wire _2773;
    wire f_pkt_g0;
    wire _7336;
    wire _7338;
    wire _7340;
    wire _7342;
    wire _307;
    reg _2211;
    wire _2750;
    wire _2213;
    wire f_fetch_rd;
    wire _2215;
    wire _2222;
    wire _2749;
    wire _2751;
    wire _2777;
    wire f_pkt_g1;
    wire _7343;
    wire _7345;
    wire _7347;
    wire _308;
    reg _2793;
    wire _7707;
    wire _309;
    wire _4531;
    wire _4529;
    wire _4530;
    wire _4532;
    wire _4552;
    wire [2:0] _7355;
    wire [5:0] _2126;
    wire _2131;
    wire _2132;
    wire [9:0] _2122;
    wire _2124;
    wire _2125;
    wire _2133;
    wire _2134;
    wire [2:0] _7356;
    wire [2:0] _7357;
    wire [2:0] _7358;
    wire [2:0] _7359;
    wire [2:0] _7349;
    wire [2:0] _7350;
    wire [2:0] _7351;
    wire [2:0] _7352;
    wire [2:0] _7353;
    wire [2:0] _7360;
    wire [2:0] _7362;
    wire [2:0] _310;
    reg [2:0] g_bitpos_0;
    wire _4526;
    wire [7:0] _7382;
    wire [7:0] _7383;
    wire [7:0] _311;
    reg [7:0] g_lim_0;
    wire [15:0] _2118;
    wire _7391;
    wire _7392;
    wire [4:0] _7387;
    wire _7389;
    wire _7384;
    wire _7386;
    wire _7390;
    wire _7393;
    wire [7:0] _7394;
    wire [7:0] _7395;
    wire [7:0] _312;
    reg [7:0] _2112;
    wire _7403;
    wire _7404;
    wire [4:0] _7399;
    wire _7401;
    wire _7396;
    wire _7398;
    wire _7402;
    wire _7405;
    wire [7:0] _7406;
    wire [7:0] _7407;
    wire [7:0] _313;
    reg [7:0] _2109;
    wire [15:0] _2113;
    wire [3:0] _7374;
    wire _7415;
    wire _7416;
    wire [4:0] _7411;
    wire _7413;
    wire _7408;
    wire _7410;
    wire _7414;
    wire _7417;
    wire [7:0] _7418;
    wire [7:0] _7419;
    wire [7:0] _314;
    reg [7:0] _7372;
    wire [3:0] _7373;
    wire _7375;
    wire [3:0] _7376;
    wire [7:0] _7378;
    wire [5:0] _2130;
    wire [7:0] _7368;
    wire [7:0] _7379;
    wire [15:0] _7380;
    wire _7381;
    wire _7453;
    wire _7427;
    wire _7428;
    wire [4:0] _7423;
    wire _7425;
    wire _7420;
    wire _7422;
    wire _7426;
    wire _7429;
    wire [7:0] _7430;
    wire [7:0] _7431;
    wire [7:0] _315;
    reg [7:0] _6183;
    wire [5:0] _6184;
    wire [5:0] _7439;
    wire _7440;
    wire [9:0] _7435;
    wire _7437;
    wire _7433;
    wire _7432;
    wire _7434;
    wire _7438;
    wire _7441;
    wire _7443;
    wire _7444;
    wire _7445;
    wire _7446;
    wire _7447;
    wire _7449;
    wire _7451;
    wire _316;
    reg g_len_cap_0;
    wire _7454;
    wire _7456;
    wire _317;
    reg g_len_known_0;
    wire [15:0] _2119;
    wire [15:0] _7696;
    wire _2099;
    wire _2095;
    wire _2100;
    wire _2121;
    wire [15:0] _7697;
    wire [15:0] _7698;
    wire [15:0] _7699;
    wire [15:0] _7690;
    wire [15:0] _7691;
    wire [15:0] _7692;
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
    wire [7:0] _318;
    reg [7:0] _7459;
    wire [5:0] _7685;
    wire [5:0] _7680;
    wire _5566;
    wire _2143;
    wire _7669;
    wire _7479;
    wire _7480;
    wire [4:0] _7475;
    wire _7477;
    wire _7472;
    wire _7474;
    wire _7478;
    wire _7481;
    wire [7:0] _7482;
    wire [7:0] _7483;
    wire [7:0] _319;
    reg [7:0] _5536;
    wire _7491;
    wire _7492;
    wire [4:0] _7487;
    wire _7489;
    wire _7484;
    wire _7486;
    wire _7490;
    wire _7493;
    wire [7:0] _7494;
    wire [7:0] _7495;
    wire [7:0] _320;
    reg [7:0] _5533;
    wire [15:0] _5537;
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
    wire [7:0] _321;
    reg [7:0] _5528;
    wire _7515;
    wire _7516;
    wire [4:0] _7511;
    wire _7513;
    wire _7508;
    wire _7510;
    wire _7514;
    wire _7517;
    wire [7:0] _7518;
    wire [7:0] _7519;
    wire [7:0] _322;
    reg [7:0] _5525;
    wire [15:0] _5529;
    wire _7521;
    wire _7522;
    wire _7523;
    wire _7525;
    wire _323;
    reg g_prev_0;
    wire _4654;
    wire _7527;
    wire _7528;
    wire _324;
    reg _4650;
    wire _4646;
    wire _1991;
    wire [17:0] _1986;
    wire [18:0] _1980;
    reg [18:0] _1983;
    wire _1984;
    wire _1985;
    wire [18:0] _1987;
    wire [17:0] _1978;
    wire _1976;
    wire _1977;
    wire [18:0] _1979;
    wire _1988;
    wire [17:0] _1973;
    wire _1968;
    wire _1967;
    wire _1969;
    wire [16:0] _1963;
    wire _1956;
    wire [1:0] _1957;
    wire [3:0] _1958;
    wire [7:0] _1959;
    wire [15:0] _1960;
    wire [16:0] _1961;
    wire [16:0] _1954;
    wire [16:0] _1962;
    wire _1947;
    wire _7612;
    wire _7609;
    wire _7610;
    wire _7611;
    wire _2014;
    wire _2015;
    wire [15:0] _1953;
    wire [15:0] _7594;
    wire [15:0] _7595;
    wire [15:0] _7596;
    wire [15:0] _7598;
    wire [15:0] _7599;
    wire [15:0] _7601;
    wire _7577;
    wire [16:0] _7569;
    reg [16:0] _7572;
    wire [16:0] _7563;
    wire [16:0] _7565;
    reg [16:0] _7568;
    wire _7539;
    wire _7540;
    wire [4:0] _7535;
    wire _7537;
    wire _7532;
    wire _7534;
    wire _7538;
    wire _7541;
    wire [7:0] _7542;
    wire [7:0] _7543;
    wire [7:0] _325;
    reg [7:0] _7531;
    wire [8:0] _7581;
    wire [7:0] _7583;
    wire [7:0] _7584;
    wire [7:0] _7585;
    wire [7:0] _7587;
    wire [7:0] _326;
    reg [7:0] _7552;
    wire [8:0] _7580;
    wire [8:0] _7582;
    wire _7588;
    wire _7589;
    wire _7590;
    wire _7592;
    wire _327;
    reg g_extra_0;
    wire [16:0] _7573;
    wire [16:0] _7559;
    wire _7574;
    wire _2017;
    wire _2018;
    wire _7557;
    wire _2011;
    wire _2010;
    wire _2012;
    wire _7556;
    wire _7558;
    wire _7575;
    wire _1901;
    wire _1902;
    wire _1903;
    wire _7578;
    wire _7554;
    wire _7553;
    wire _7555;
    wire _7579;
    wire [15:0] _7603;
    wire _7548;
    wire _7545;
    wire _7544;
    wire _7546;
    wire _7547;
    wire _7549;
    wire [15:0] _7604;
    wire [15:0] _7606;
    wire [15:0] _328;
    reg [15:0] g_ph_0;
    wire _2013;
    wire _1941;
    wire _1940;
    wire _1939;
    wire _1938;
    wire _1937;
    wire _1936;
    wire _1935;
    wire [7:0] _330;
    reg [7:0] _1933;
    wire _1934;
    reg _1942;
    reg _1945;
    wire _1946;
    wire _1965;
    wire _1966;
    wire _2016;
    wire [17:0] _2007;
    wire _2005;
    wire _2006;
    wire [18:0] _2008;
    wire [17:0] _2003;
    wire [14:0] _1994;
    wire [15:0] _1995;
    reg [15:0] _1998;
    wire [18:0] _2000;
    wire _2001;
    wire _2002;
    wire [18:0] _2004;
    wire _2009;
    wire _7607;
    wire _7608;
    wire _7613;
    wire _7614;
    wire _7616;
    wire _331;
    reg g_hoff_0;
    wire _1948;
    wire [16:0] _1964;
    wire [18:0] _1970;
    wire _1971;
    wire _1972;
    wire [18:0] _1974;
    wire [17:0] _1926;
    wire [18:0] _1919;
    wire _7624;
    wire _7625;
    wire [4:0] _7620;
    wire _7622;
    wire _7617;
    wire _7619;
    wire _7623;
    wire _7626;
    wire [7:0] _7627;
    wire [7:0] _7628;
    wire [7:0] _332;
    reg [7:0] _1913;
    wire _7636;
    wire _7637;
    wire [4:0] _7632;
    wire _7634;
    wire _7629;
    wire _7631;
    wire _7635;
    wire _7638;
    wire [7:0] _7639;
    wire [7:0] _7640;
    wire [7:0] _333;
    reg [7:0] _1910;
    wire [15:0] _1914;
    wire [14:0] _1915;
    wire [18:0] _1917;
    wire [18:0] _1920;
    reg [18:0] _1923;
    wire _1924;
    wire _1925;
    wire [18:0] _1927;
    wire _1975;
    wire _1989;
    wire _985;
    wire _1905;
    wire _1904;
    wire _1906;
    wire _1990;
    wire _1992;
    wire _7526;
    wire _7642;
    wire _7644;
    wire _7646;
    wire _334;
    reg _4644;
    wire _4640;
    wire _4641;
    wire _4645;
    wire _4647;
    wire _4651;
    wire _4639;
    wire _4655;
    wire [15:0] _7647;
    wire [15:0] _7648;
    wire [15:0] _7649;
    wire [15:0] _7651;
    wire [15:0] _335;
    reg [15:0] g_sr_0;
    wire [14:0] _5521;
    wire [15:0] _5522;
    wire [15:0] _5530;
    wire [15:0] _5538;
    wire _5540;
    wire _7659;
    wire _7660;
    wire [4:0] _7655;
    wire _7657;
    wire _7652;
    wire _7654;
    wire _7658;
    wire _7661;
    wire [7:0] _7662;
    wire [7:0] _7663;
    wire [7:0] _336;
    reg [7:0] _2129;
    wire _5515;
    wire _5516;
    wire _5517;
    wire _5541;
    wire _7665;
    wire _7666;
    wire _7667;
    wire _7668;
    wire _7670;
    wire _337;
    reg g_hunt_0;
    wire _5564;
    wire _5563;
    wire _5565;
    wire _5567;
    wire _5568;
    wire [5:0] _7681;
    wire _2094;
    wire [5:0] _7682;
    wire [5:0] _7683;
    wire [5:0] _7674;
    wire [5:0] _7675;
    wire [5:0] _7676;
    wire [5:0] _7677;
    wire [5:0] _7678;
    wire [5:0] _7684;
    wire [5:0] _7686;
    wire [5:0] _7688;
    wire [5:0] _338;
    reg [5:0] g_left_0;
    wire _2182;
    wire _2183;
    wire _2177;
    wire _2184;
    wire [15:0] _7693;
    wire [15:0] _7694;
    wire [15:0] _7700;
    wire [15:0] _7702;
    wire [15:0] _339;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _4523;
    wire _4524;
    wire _4527;
    wire _4551;
    wire _4553;
    wire _7703;
    wire _7704;
    wire _7705;
    wire _7709;
    wire _6389;
    wire _7711;
    wire _6402;
    wire _6400;
    wire _6403;
    wire _6404;
    wire _7713;
    wire _340;
    reg _2788;
    wire _7715;
    wire _341;
    wire _2159;
    wire _7723;
    wire _7724;
    wire [4:0] _7719;
    wire _7721;
    wire _7716;
    wire _7718;
    wire _7722;
    wire _7725;
    wire [7:0] _7726;
    wire [7:0] _7727;
    wire [7:0] _342;
    reg [7:0] _2157;
    wire _2158;
    wire _2160;
    wire _2161;
    wire _2162;
    wire _2163;
    wire _2165;
    wire _2176;
    wire [2:0] _7745;
    wire [2:0] _7763;
    wire [2:0] _7765;
    wire [2:0] _343;
    reg [2:0] g_run_0;
    wire _2092;
    wire _7773;
    wire _7774;
    wire [4:0] _7769;
    wire _7771;
    wire _7766;
    wire _7768;
    wire _7772;
    wire _7775;
    wire [7:0] _7776;
    wire [7:0] _7777;
    wire [7:0] _344;
    reg [7:0] _2083;
    wire [1:0] _2084;
    wire _2086;
    wire _2087;
    wire _2093;
    wire _4664;
    wire _7790;
    wire _7779;
    wire _7791;
    wire _7793;
    wire _345;
    reg g_slip_0;
    wire [1:0] _1889;
    wire _1891;
    wire _1887;
    reg _1884;
    wire _1877;
    wire _1876;
    wire _1875;
    wire _1874;
    wire _1873;
    wire _1872;
    wire _1871;
    wire _1870;
    wire _7801;
    wire _7802;
    wire [4:0] _7797;
    wire _7799;
    wire _7794;
    wire _7796;
    wire _7800;
    wire _7803;
    wire [7:0] _7804;
    wire [7:0] _7805;
    wire [7:0] _346;
    reg [7:0] _1868;
    wire [2:0] _1869;
    reg _1878;
    reg _1881;
    wire _1885;
    wire _1886;
    wire _1888;
    wire _1892;
    wire _1893;
    wire _1897;
    wire _1898;
    wire _2042;
    wire _7813;
    wire _7814;
    wire [4:0] _7809;
    wire _7811;
    wire _7806;
    wire _7808;
    wire _7812;
    wire _7815;
    wire [7:0] _7816;
    wire [7:0] _7817;
    wire [7:0] _347;
    reg [7:0] _1862;
    wire _1863;
    wire _1864;
    wire _1859;
    wire _1865;
    wire _2079;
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
    reg [7:0] _1856;
    wire _1857;
    wire _1853;
    wire _1858;
    wire _2080;
    wire [1:0] _7893;
    wire _2151;
    wire [1:0] _7895;
    wire _7672;
    wire [1:0] _7902;
    wire _2142;
    wire [1:0] _7909;
    wire _3508;
    wire _3509;
    wire [1:0] _7911;
    wire [1:0] _349;
    reg [1:0] g_mode;
    wire _1900;
    wire _2784;
    wire [1:0] _7912;
    wire [1:0] _350;
    wire _7920;
    wire _7921;
    wire [4:0] _7916;
    wire _7918;
    wire _7913;
    wire _7915;
    wire _7919;
    wire _7922;
    wire [7:0] _7923;
    wire _4779;
    wire _4780;
    wire [7:0] _7924;
    wire [7:0] _351;
    reg [7:0] _2271;
    wire _2272;
    wire _3532;
    wire _3533;
    wire _3535;
    wire _3537;
    wire _3541;
    wire _3542;
    wire _3545;
    wire [1:0] _7938;
    wire [1:0] _7992;
    wire _2560;
    wire [1:0] _7994;
    wire _6892;
    wire [1:0] _8001;
    wire _2551;
    wire [1:0] _8008;
    wire [2:0] _3447;
    wire [2:0] _3446;
    wire [2:0] _3445;
    wire [2:0] _3444;
    reg [2:0] f_w_tx_pin;
    wire _3440;
    wire _3439;
    wire _3438;
    wire _3437;
    reg _3441;
    wire _7925;
    wire _7926;
    wire [2:0] _7928;
    wire [2:0] f_lane_cmd;
    wire _3549;
    wire _3550;
    wire [1:0] _8010;
    wire [1:0] _353;
    reg [1:0] g_mode_0;
    wire _2268;
    wire _2273;
    wire _2489;
    wire _2504;
    wire _2509;
    wire _2530;
    wire _2543;
    wire g_rx_push_0;
    wire _2555;
    reg g_push_r_0;
    wire _2611;
    wire _4332;
    wire _5875;
    wire _4333;
    wire _5876;
    wire _354;
    wire _5105;
    wire _5107;
    wire _8011;
    wire [5:0] _8017;
    reg [5:0] _8020;
    wire [5:0] _355;
    wire f_tx_empty;
    wire _8027;
    wire _8029;
    wire _8024;
    wire [1:0] _4503;
    wire [1:0] _4501;
    wire [1:0] _4500;
    wire [1:0] _4499;
    wire [1:0] _4498;
    reg [1:0] _4502;
    wire [1:0] f_a_tx_op;
    wire _8022;
    wire _8025;
    wire _8026;
    wire _8030;
    wire _356;
    reg f_tx_last;
    wire _1221;
    wire _1220;
    wire _1222;
    wire _1223;
    wire _1224;
    wire [3:0] _1218;
    reg _1225;
    wire _1226;
    wire [15:0] _1213;
    wire _1215;
    wire [15:0] _1203;
    wire [15:0] _1202;
    wire _1200;
    wire _1201;
    wire [15:0] _1204;
    wire [16:0] _1205;
    wire [16:0] _1206;
    reg [16:0] _1209;
    wire _1210;
    wire _1211;
    wire [15:0] _1195;
    wire _1197;
    wire [16:0] _1188;
    wire [15:0] _1140;
    wire [15:0] _1139;
    wire _1137;
    wire _1138;
    wire [15:0] _1141;
    wire [16:0] _1142;
    wire [16:0] _1189;
    reg [16:0] _1192;
    wire [16:0] _1135;
    wire _1193;
    wire _1194;
    wire _1198;
    wire _1212;
    wire [15:0] _8060;
    wire _8053;
    wire [15:0] _8054;
    wire [15:0] _8050;
    wire _8046;
    wire _8047;
    wire _8048;
    wire [15:0] _8051;
    wire _8043;
    wire _8044;
    wire [15:0] _8055;
    wire _8038;
    wire _8039;
    wire [15:0] _8061;
    wire [15:0] _8063;
    wire [15:0] _357;
    reg [15:0] _529;
    wire _1472;
    wire [2:0] _1474;
    wire _1469;
    wire [2:0] _1471;
    wire _1475;
    wire [2:0] _1476;
    wire _1464;
    wire [2:0] _1466;
    wire _1461;
    wire [2:0] _1463;
    wire _1467;
    wire [2:0] _1468;
    wire _1477;
    wire [2:0] _1478;
    wire _1454;
    wire [2:0] _1456;
    wire _1451;
    wire [2:0] _1453;
    wire _1457;
    wire [2:0] _1458;
    wire _1446;
    wire [2:0] _1448;
    wire [7:0] _1441;
    wire [7:0] _1440;
    wire _1438;
    wire _1439;
    wire [7:0] _1442;
    wire _1443;
    wire [2:0] _1445;
    wire _1449;
    wire [2:0] _1450;
    wire _1459;
    wire [2:0] _1460;
    wire _1479;
    wire [2:0] _1480;
    reg [2:0] f_adjage3;
    wire _1336;
    wire [2:0] _1338;
    wire _1333;
    wire [2:0] _1335;
    wire _1339;
    wire [2:0] _1340;
    wire _1328;
    wire [2:0] _1330;
    wire _1325;
    wire [2:0] _1327;
    wire _1331;
    wire [2:0] _1332;
    wire _1341;
    wire [2:0] _1342;
    wire _1318;
    wire [2:0] _1320;
    wire _1315;
    wire [2:0] _1317;
    wire _1321;
    wire [2:0] _1322;
    wire _1310;
    wire [2:0] _1312;
    wire [7:0] _1305;
    wire _8066;
    wire [127:0] _8067;
    wire _8064;
    wire [127:0] _8068;
    wire [127:0] _358;
    reg [127:0] _485;
    wire [7:0] _1304;
    wire _1302;
    wire _1303;
    wire [7:0] _1306;
    wire _1307;
    wire [2:0] _1309;
    wire _1313;
    wire [2:0] _1314;
    wire _1323;
    wire [2:0] _1324;
    wire _1343;
    wire [2:0] _1344;
    reg [2:0] f_adjage2;
    wire _1179;
    wire [2:0] _1181;
    wire _1176;
    wire [2:0] _1178;
    wire _1182;
    wire [2:0] _1183;
    wire _1171;
    wire [2:0] _1173;
    wire _1168;
    wire [2:0] _1170;
    wire _1174;
    wire [2:0] _1175;
    wire _1184;
    wire [2:0] _1185;
    wire _1161;
    wire [2:0] _1163;
    wire _1158;
    wire [2:0] _1160;
    wire _1164;
    wire [2:0] _1165;
    wire _1153;
    wire [2:0] _1155;
    wire [7:0] _1148;
    wire _8071;
    wire [127:0] _8072;
    wire _8069;
    wire [127:0] _8073;
    wire [127:0] _359;
    reg [127:0] _488;
    wire [7:0] _1147;
    wire _1145;
    wire _1146;
    wire [7:0] _1149;
    wire _1150;
    wire [2:0] _1152;
    wire _1156;
    wire [2:0] _1157;
    wire _1166;
    wire [2:0] _1167;
    wire _1186;
    wire [2:0] _1187;
    reg [2:0] f_adjage1;
    wire [2:0] _845;
    wire [2:0] _842;
    wire [2:0] _839;
    wire _8075;
    wire [2:0] _8077;
    wire _8074;
    wire [2:0] _8078;
    wire [2:0] _360;
    reg [2:0] f_tage0;
    wire _834;
    wire _835;
    wire _829;
    wire _836;
    wire _837;
    wire [2:0] _840;
    wire _826;
    wire _827;
    wire _825;
    wire _828;
    wire [2:0] _843;
    wire _822;
    wire _821;
    wire _823;
    wire _824;
    wire [2:0] _846;
    wire _818;
    wire _819;
    wire [2:0] _847;
    wire _816;
    wire [2:0] _848;
    wire [2:0] _812;
    wire [2:0] _809;
    wire [2:0] _806;
    wire _8080;
    wire [2:0] _8082;
    wire _8079;
    wire [2:0] _8083;
    wire [2:0] _361;
    reg [2:0] f_tage1;
    wire _801;
    wire _802;
    wire _796;
    wire _803;
    wire _804;
    wire [2:0] _807;
    wire _793;
    wire _794;
    wire _792;
    wire _795;
    wire [2:0] _810;
    wire _789;
    wire _788;
    wire _790;
    wire _791;
    wire [2:0] _813;
    wire _785;
    wire _786;
    wire [2:0] _814;
    wire _783;
    wire [2:0] _815;
    wire _849;
    wire [2:0] _850;
    wire [2:0] _777;
    wire [2:0] _774;
    wire [2:0] _771;
    wire _8085;
    wire [2:0] _8087;
    wire _8084;
    wire [2:0] _8088;
    wire [2:0] _362;
    reg [2:0] f_tage2;
    wire _766;
    wire _767;
    wire _761;
    wire _768;
    wire _769;
    wire [2:0] _772;
    wire _758;
    wire _759;
    wire _757;
    wire _760;
    wire [2:0] _775;
    wire _754;
    wire _753;
    wire _755;
    wire _756;
    wire [2:0] _778;
    wire _750;
    wire _751;
    wire [2:0] _779;
    wire _748;
    wire [2:0] _780;
    wire [2:0] _744;
    wire [2:0] _741;
    wire [2:0] _738;
    wire _8090;
    wire [2:0] _8092;
    wire _8089;
    wire [2:0] _8093;
    wire [2:0] _363;
    reg [2:0] f_tage3;
    wire _733;
    wire _734;
    wire _728;
    wire _735;
    wire _736;
    wire [2:0] _739;
    wire _725;
    wire _726;
    wire _724;
    wire _727;
    wire [2:0] _742;
    wire _721;
    wire _720;
    wire _722;
    wire _723;
    wire [2:0] _745;
    wire _717;
    wire _718;
    wire [2:0] _746;
    wire _715;
    wire [2:0] _747;
    wire _781;
    wire [2:0] _782;
    wire _851;
    wire [2:0] _852;
    wire [2:0] _707;
    wire [2:0] _704;
    wire [2:0] _701;
    wire _8095;
    wire [2:0] _8097;
    wire _8094;
    wire [2:0] _8098;
    wire [2:0] _364;
    reg [2:0] f_tage4;
    wire _696;
    wire _697;
    wire _691;
    wire _698;
    wire _699;
    wire [2:0] _702;
    wire _688;
    wire _689;
    wire _687;
    wire _690;
    wire [2:0] _705;
    wire _684;
    wire _683;
    wire _685;
    wire _686;
    wire [2:0] _708;
    wire _680;
    wire _681;
    wire [2:0] _709;
    wire _678;
    wire [2:0] _710;
    wire [2:0] _674;
    wire [2:0] _671;
    wire [2:0] _668;
    wire _8100;
    wire [2:0] _8102;
    wire _8099;
    wire [2:0] _8103;
    wire [2:0] _365;
    reg [2:0] f_tage5;
    wire _663;
    wire _664;
    wire _658;
    wire _665;
    wire _666;
    wire [2:0] _669;
    wire _655;
    wire _656;
    wire _654;
    wire _657;
    wire [2:0] _672;
    wire _651;
    wire _650;
    wire _652;
    wire _653;
    wire [2:0] _675;
    wire _647;
    wire _648;
    wire [2:0] _676;
    wire _645;
    wire [2:0] _677;
    wire _711;
    wire [2:0] _712;
    wire [2:0] _639;
    wire [2:0] _636;
    wire [2:0] _633;
    wire _8105;
    wire [2:0] _8107;
    wire _8104;
    wire [2:0] _8108;
    wire [2:0] _366;
    reg [2:0] f_tage6;
    wire _628;
    wire _629;
    wire _623;
    wire _630;
    wire _631;
    wire [2:0] _634;
    wire _620;
    wire _621;
    wire _619;
    wire _622;
    wire [2:0] _637;
    wire _616;
    wire _615;
    wire _617;
    wire _618;
    wire [2:0] _640;
    wire _612;
    wire _613;
    wire [2:0] _641;
    wire _610;
    wire [2:0] _642;
    wire [2:0] _606;
    wire [2:0] _603;
    wire [2:0] _600;
    wire _8110;
    wire [2:0] _8112;
    wire _8109;
    wire [2:0] _8113;
    wire [2:0] _367;
    reg [2:0] f_tage7;
    wire _583;
    wire _584;
    wire _578;
    wire _585;
    wire _598;
    wire [2:0] _601;
    wire _575;
    wire _576;
    wire _574;
    wire _577;
    wire [2:0] _604;
    wire _571;
    wire _570;
    wire _572;
    wire _573;
    wire [2:0] _607;
    wire _556;
    wire _557;
    wire [2:0] _608;
    wire [7:0] _552;
    wire _8116;
    wire [127:0] _8117;
    wire _8114;
    wire [127:0] _8118;
    wire [127:0] _368;
    reg [127:0] _491;
    wire [7:0] _551;
    wire _549;
    wire _550;
    wire [7:0] _553;
    wire _554;
    wire [2:0] _609;
    wire _643;
    wire [2:0] _644;
    wire _713;
    wire [2:0] _714;
    wire _853;
    wire [2:0] _854;
    reg [2:0] f_adjage0;
    reg [2:0] _8057;
    wire [2:0] _8059;
    wire [15:0] _8144;
    wire _8140;
    wire [15:0] _8141;
    wire [15:0] _8137;
    wire _8133;
    wire _8134;
    wire [8:0] _595;
    wire _596;
    wire [5:0] _592;
    wire _594;
    wire [8:0] _8119;
    wire [8:0] _8120;
    wire [8:0] _8122;
    wire [8:0] _369;
    reg [8:0] _588;
    wire [2:0] _589;
    wire _591;
    reg f_tick;
    wire _8135;
    wire [15:0] _8138;
    wire [2:0] _8124;
    wire [2:0] _8125;
    wire [2:0] _8127;
    wire [2:0] _370;
    reg [2:0] f_ent_rst;
    wire _8130;
    wire [1:0] _565;
    wire _567;
    wire _568;
    wire _562;
    wire _559;
    wire _560;
    wire _563;
    wire f_pre_fix;
    wire _8131;
    wire [15:0] _8142;
    wire _8128;
    wire _8129;
    wire [15:0] _8145;
    wire [15:0] _8147;
    wire [15:0] _371;
    reg [15:0] _526;
    wire [1:0] _1131;
    reg [15:0] _1132;
    wire _1134;
    wire _1216;
    wire [1:0] _509;
    wire [3:0] _510;
    wire [7:0] _511;
    wire [111:0] _1099;
    wire [7:0] f_chgmask3;
    wire [111:0] _1093;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8154;
    wire [7:0] _8155;
    wire [7:0] _8156;
    wire [7:0] f_watch;
    wire [7:0] _8151;
    wire [7:0] _8152;
    wire [7:0] _8157;
    wire _8148;
    wire _8149;
    wire [7:0] _8158;
    reg [7:0] _8161;
    wire [7:0] f_kept;
    wire [7:0] _512;
    reg [7:0] _444;
    wire [7:0] f_chg_now;
    wire _8163;
    wire [7:0] _8165;
    wire _8162;
    wire [7:0] _8166;
    wire [7:0] _8168;
    wire [7:0] _373;
    reg [7:0] f_changed;
    wire [7:0] _508;
    wire [7:0] f_changed_all;
    wire [7:0] _1125;
    wire _1127;
    wire _1128;
    wire [7:0] f_chgmask1;
    wire _1124;
    wire _1129;
    wire [7:0] _1118;
    wire [7:0] _1116;
    wire [7:0] _375;
    reg [7:0] _438;
    reg [7:0] f_pins_s;
    wire [7:0] _1117;
    wire [7:0] _1119;
    wire _1121;
    wire [111:0] _1087;
    wire f_valid1;
    wire _1122;
    wire _1130;
    wire _1217;
    wire _1227;
    wire _1266;
    wire _1267;
    wire _1271;
    wire f_fire1;
    wire [1:0] _1434;
    wire [1:0] f_winner;
    reg [2:0] _8035;
    wire [2:0] f_a_rst;
    wire _8169;
    wire _3411;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _8170;
    wire [15:0] _8186;
    wire [15:0] _8188;
    wire [15:0] _376;
    reg [15:0] f_clk0;
    wire [1:0] _3000;
    reg [15:0] _3001;
    wire [15:0] _2999;
    wire _3002;
    wire [63:0] _564;
    wire _2997;
    wire _2995;
    wire _2996;
    wire _2998;
    wire _3003;
    wire _3008;
    wire _3030;
    wire f_viol_now;
    wire [2:0] _8194;
    wire [2:0] _8197;
    wire _8190;
    wire [2:0] _8198;
    wire _8189;
    wire [2:0] _8201;
    wire [2:0] _8203;
    wire [2:0] _377;
    reg [2:0] f_beat;
    wire _8206;
    wire [127:0] _8207;
    wire _8204;
    wire [127:0] _8208;
    wire [127:0] _378;
    reg [127:0] _482;
    wire [511:0] f_rec;
    wire [111:0] _493;
    wire f_valid0;
    wire _501;
    wire _519;
    wire _884;
    wire _1025;
    wire _1072;
    wire f_in_eval;
    wire _1073;
    wire _1082;
    wire f_fire0;
    wire _1524;
    wire _1525;
    wire _1635;
    wire [1:0] _8491;
    wire _8476;
    wire [1:0] _8478;
    wire _8474;
    wire [1:0] _8492;
    wire _8473;
    wire [1:0] _8495;
    wire _8211;
    wire _8210;
    wire _8212;
    wire _8213;
    wire _379;
    reg _3409;
    wire [1:0] _8497;
    wire _8215;
    wire [7:0] _8216;
    wire [7:0] _8217;
    wire [7:0] _380;
    reg [7:0] _1638;
    wire _1639;
    wire [7:0] _8230;
    wire [7:0] _8231;
    wire [3:0] _8226;
    wire _8228;
    wire _8223;
    wire _8224;
    wire _8221;
    wire _8219;
    wire _8220;
    wire _8222;
    wire _8225;
    wire _8229;
    wire [7:0] _8232;
    wire [7:0] _381;
    reg [7:0] _468;
    wire _3403;
    wire _3404;
    wire _3405;
    wire [5:0] _8235;
    wire _8234;
    wire [5:0] _8236;
    wire [5:0] _8237;
    wire [5:0] _382;
    reg [5:0] _3398;
    wire [6:0] _3399;
    wire _3400;
    wire [5:0] _8240;
    wire _8239;
    wire [5:0] _8241;
    wire [5:0] _8242;
    wire [5:0] _383;
    reg [5:0] _3393;
    wire gnd;
    wire [6:0] _3394;
    wire _3395;
    wire _3401;
    wire [7:0] _8249;
    wire [7:0] _8250;
    wire [7:0] _384;
    reg [7:0] _8245;
    wire [7:0] _8257;
    wire [7:0] _8258;
    wire [7:0] _385;
    reg [7:0] _8253;
    wire [7:0] _8265;
    wire [7:0] _8266;
    wire [7:0] _386;
    reg [7:0] _8261;
    wire [7:0] _8273;
    wire [7:0] _8274;
    wire [7:0] _387;
    reg [7:0] _8269;
    wire [31:0] _8462;
    wire [31:0] _8460;
    wire [31:0] _8389;
    wire [30:0] _8387;
    wire [31:0] _8388;
    wire [31:0] _8390;
    wire [30:0] _8384;
    wire [31:0] _8385;
    wire [30:0] _8377;
    wire [31:0] _8378;
    wire [31:0] _8380;
    wire [30:0] _8374;
    wire [31:0] _8375;
    wire [30:0] _8367;
    wire [31:0] _8368;
    wire [31:0] _8370;
    wire [30:0] _8364;
    wire [31:0] _8365;
    wire [30:0] _8357;
    wire [31:0] _8358;
    wire [31:0] _8360;
    wire [30:0] _8354;
    wire [31:0] _8355;
    wire [30:0] _8347;
    wire [31:0] _8348;
    wire [31:0] _8350;
    wire [30:0] _8344;
    wire [31:0] _8345;
    wire [30:0] _8337;
    wire [31:0] _8338;
    wire [31:0] _8340;
    wire [30:0] _8334;
    wire [31:0] _8335;
    wire [30:0] _8327;
    wire [31:0] _8328;
    wire [31:0] _8330;
    wire [30:0] _8324;
    wire [31:0] _8325;
    wire [30:0] _8317;
    wire [31:0] _8318;
    wire [31:0] _8320;
    wire [30:0] _8314;
    wire [31:0] _8315;
    wire [7:0] _8308;
    wire [7:0] _8307;
    wire [7:0] _8306;
    wire [7:0] _8305;
    wire [7:0] _8304;
    wire [7:0] _8303;
    wire [7:0] _8302;
    wire [7:0] _8301;
    wire [7:0] _8300;
    wire [7:0] _8299;
    wire [7:0] _8298;
    wire [7:0] _8297;
    wire [7:0] _8296;
    wire [7:0] _8295;
    wire [7:0] _8294;
    wire [127:0] _389;
    wire [7:0] _8293;
    wire [3:0] _8290;
    wire [3:0] _8292;
    reg [7:0] _8309;
    wire [31:0] _8310;
    wire _8287;
    wire _8288;
    wire [31:0] _8392;
    wire [31:0] _8285;
    wire [31:0] _8393;
    wire [31:0] _390;
    reg [31:0] _8283;
    wire [31:0] _8311;
    wire _8312;
    wire [31:0] _8321;
    wire _8322;
    wire [31:0] _8331;
    wire _8332;
    wire [31:0] _8341;
    wire _8342;
    wire [31:0] _8351;
    wire _8352;
    wire [31:0] _8361;
    wire _8362;
    wire [31:0] _8371;
    wire _8372;
    wire [31:0] _8381;
    wire _8382;
    wire [31:0] _8391;
    wire [31:0] _8461;
    wire f_sw_match;
    wire _8464;
    wire _8466;
    wire _2220;
    wire _2219;
    wire f_store_we;
    wire _8454;
    wire _8455;
    wire _8457;
    wire _8459;
    wire [6:0] _1832;
    wire _8406;
    wire [6:0] _8400;
    wire [6:0] _8401;
    wire [6:0] _8402;
    wire [6:0] _391;
    reg [6:0] _8396;
    wire _8404;
    wire _8407;
    wire [6:0] _8409;
    wire [6:0] _8410;
    wire [6:0] _392;
    reg [6:0] _1834;
    wire [12:0] _1836;
    wire [12:0] _8413;
    wire [12:0] _8414;
    wire [12:0] _8412;
    wire [12:0] _8415;
    wire [12:0] _393;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8450;
    wire [3:0] _8397;
    wire _8399;
    wire _8418;
    wire _8419;
    wire _394;
    reg _4699;
    wire f_spec_we;
    wire [3:0] _8246;
    wire _8248;
    wire _8422;
    wire [3:0] _8254;
    wire _8256;
    wire _8424;
    wire [3:0] _8262;
    wire _8264;
    wire _8426;
    wire [3:0] _8270;
    wire _8272;
    wire _8428;
    wire _4573;
    wire _4570;
    wire _4571;
    wire _4568;
    wire _4569;
    wire _4572;
    wire _4574;
    wire _8429;
    wire _395;
    reg _8444;
    wire [3:0] _2817;
    wire _2819;
    wire _8432;
    wire _1807;
    wire _1808;
    wire _8433;
    wire _396;
    reg _2218;
    wire _8441;
    wire _8445;
    wire _8446;
    wire _8447;
    wire _8452;
    wire _8279;
    wire _8436;
    wire _8435;
    wire _8437;
    wire _8438;
    wire _397;
    reg _8277;
    wire _8278;
    wire _8280;
    wire _8440;
    wire _8453;
    wire _398;
    reg f_sweeping;
    wire _8467;
    wire _399;
    reg f_image_valid;
    wire _8470;
    wire [3:0] _4471;
    wire _8469;
    wire _8471;
    wire _4467;
    wire _4468;
    wire _4464;
    wire _4465;
    wire _4462;
    wire _1689;
    wire _1684;
    wire _1690;
    wire _4463;
    wire _4466;
    wire _4469;
    wire _8472;
    wire _400;
    reg _3386;
    wire _3390;
    wire _3402;
    wire _3406;
    wire [1:0] _8499;
    wire [1:0] _401;
    reg [1:0] _426;
    wire _428;
    wire _2990;
    wire _402;
    wire [7:0] _8566;
    wire [3:0] _8563;
    reg [7:0] _8580;
    wire _8562;
    wire [7:0] _8598;
    wire _8561;
    wire [7:0] _8618;
    wire _8559;
    wire [12:0] _8518;
    wire [15:0] _8520;
    wire [15:0] _8517;
    wire [2:0] _8512;
    wire _8514;
    wire _8511;
    wire _8515;
    wire [15:0] _8521;
    wire [7:0] _8507;
    wire [15:0] _8508;
    wire [7:0] _8504;
    wire [15:0] _8505;
    wire _8503;
    wire [15:0] _8506;
    wire _8501;
    wire [15:0] _8509;
    wire [15:0] _8522;
    wire [15:0] _8523;
    wire [15:0] _403;
    reg [15:0] _1788;
    wire _8558;
    wire _8560;
    wire [7:0] _8647;
    wire [2:0] _1691;
    reg [7:0] _8671;
    wire _405;
    reg _1703;
    reg _1706;
    wire [6:0] _8524;
    wire [6:0] _8525;
    wire [6:0] _406;
    reg [6:0] _1700;
    wire [7:0] _1707;
    wire _8531;
    wire [7:0] _8532;
    wire [7:0] _8533;
    wire [7:0] _8535;
    wire [7:0] _407;
    reg [7:0] _1687;
    wire _1688;
    wire [1:0] _8540;
    wire _8537;
    wire _8538;
    wire [1:0] _8541;
    wire _1677;
    wire _1678;
    wire [1:0] _8542;
    wire [1:0] _8544;
    wire [1:0] _408;
    reg [1:0] _1681;
    wire _1683;
    wire _8556;
    wire [7:0] _8672;
    wire [6:0] _8553;
    wire [7:0] _8555;
    wire [2:0] _8546;
    wire _1671;
    wire _1667;
    wire _1672;
    wire [2:0] _8547;
    wire [2:0] _8549;
    wire [2:0] _409;
    reg [2:0] _1675;
    wire _4682;
    wire [7:0] _8673;
    reg _1670;
    wire _411;
    reg _1663;
    reg _1666;
    wire _4675;
    wire _4676;
    wire _4677;
    wire [7:0] _8674;
    wire _8528;
    reg _8527;
    wire _8529;
    wire [7:0] _8678;
    wire [7:0] _412;
    reg [7:0] _8552;
    wire _8679;
    wire vdd;
    wire _414;
    wire _416;
    wire _418;
    reg _1657;
    reg _1659;
    wire _1660;
    wire _8680;
    assign _473 = 24'b000000000000000000000000;
    assign _476 = f_tr_first ? _473 : f_tr_gap;
    assign _477 = _471 ? _476 : _474;
    assign _1 = _477;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _474 <= _473;
        else
            _474 <= _1;
    end
    assign _1756 = { _474,
                     _444 };
    assign _1750 = _43[11:0];
    assign _1747 = _1740 < _1737;
    assign _1748 = _1722 & _1747;
    assign _1749 = _1748 ? _1737 : _1740;
    assign _1751 = _1749 < _1750;
    assign _1752 = _1751 ? _1750 : _1749;
    assign _1753 = _1733 ? _1749 : _1752;
    assign _1739 = 12'b000000000000;
    assign _1517 = 12'b111111111111;
    assign _1514 = _1512[11:0];
    assign _1511 = 13'b0000000000000;
    assign _1508 = 10'b0000000000;
    assign _1509 = { _1508,
                     _1505 };
    assign _1510 = _1501 - _1509;
    assign _1504 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1484 = f_adjage0;
        1:
            _1484 = f_adjage1;
        2:
            _1484 = f_adjage2;
        default:
            _1484 = f_adjage3;
        endcase
    end
    assign _2 = _1484;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1505 <= _1504;
        else
            _1505 <= _2;
    end
    assign _1506 = { _1508,
                     _1505 };
    assign _1491 = 13'b1111111111111;
    assign _1490 = _1488[12:0];
    assign _1485 = 16'b0001111111111111;
    assign _1489 = _1485 < _1488;
    assign _1492 = _1489 ? _1491 : _1490;
    assign _3 = _1492;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1501 <= _1511;
        else
            _1501 <= _3;
    end
    assign _1507 = _1501 < _1506;
    assign _1512 = _1507 ? _1511 : _1510;
    assign _1498 = 13'b0111111111111;
    assign _1513 = _1498 < _1512;
    assign _1516 = _1513 ? _1517 : _1514;
    assign _1496 = 1'b0;
    assign _1493 = 16'b1111111111111111;
    assign _1494 = _1488 == _1493;
    assign _4 = _1494;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1497 <= _1496;
        else
            _1497 <= _4;
    end
    assign _1518 = _1497 ? _1517 : _1516;
    assign _5 = _1518;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1740 <= _1739;
        else
            _1740 <= _5;
    end
    assign _1521 = _1488[11:0];
    always @* begin
        case (f_winner)
        0:
            _1487 = _520;
        1:
            _1487 = _1131;
        2:
            _1487 = _1288;
        default:
            _1487 = _1486;
        endcase
    end
    always @* begin
        case (_1487)
        0:
            _1488 = f_clk0;
        1:
            _1488 = _526;
        2:
            _1488 = _529;
        default:
            _1488 = _529;
        endcase
    end
    assign _1519 = 16'b0000111111111111;
    assign _1520 = _1519 < _1488;
    assign _1523 = _1520 ? _1517 : _1521;
    assign _6 = _1523;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1737 <= _1739;
        else
            _1737 <= _6;
    end
    assign _1741 = _1737 < _1740;
    assign _1742 = _1722 & _1741;
    assign _1743 = _1742 ? _1737 : _1740;
    assign _1734 = _43[23:12];
    assign _1744 = _1734 < _1743;
    assign _1745 = _1744 ? _1734 : _1743;
    assign _1732 = 8'b00000000;
    assign _1733 = _1717 == _1732;
    assign _1746 = _1733 ? _1743 : _1745;
    assign _1730 = 8'b11111111;
    assign _1729 = _1727[7:0];
    assign _1724 = 2'b10;
    assign _1723 = 2'b01;
    assign _1654 = _1650 == _1653;
    assign _1646 = _1642 & _1645;
    assign _1655 = _1646 & _1654;
    assign _7 = _1655;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1722 <= _1496;
        else
            _1722 <= _7;
    end
    assign _1725 = _1722 ? _1724 : _1723;
    assign _1719 = 7'b0000000;
    assign _1726 = { _1719,
                     _1725 };
    assign _1717 = _43[31:24];
    assign _1718 = { gnd,
                     _1717 };
    assign _1727 = _1718 + _1726;
    assign _1728 = _1727[8:8];
    assign _1731 = _1728 ? _1730 : _1729;
    assign _1754 = { _1731,
                     _1746,
                     _1753 };
    assign _1696 = 32'b00000000000000000000000000000000;
    assign _1708 = _1697[31:8];
    assign _1709 = { _1707,
                     _1708 };
    assign _1710 = _1694 ? _1709 : _1697;
    assign _8 = _1710;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1697 <= _1696;
        else
            _1697 <= _8;
    end
    assign _1755 = _1716 ? _1754 : _1697;
    assign _1757 = f_tw_v ? _1756 : _1755;
    assign _1773 = _1716 | f_host_cov_we;
    assign _1774 = _1773 | f_tw_v;
    assign _1778 = ~ f_tw_v;
    assign _1771 = ~ f_sweeping;
    assign _1766 = ~ f_tw_v;
    assign _1764 = ~ _1645;
    assign _1762 = ~ _1716;
    assign _1761 = _1760 & _428;
    assign _1763 = _1761 & _1762;
    assign _1765 = _1763 & _1764;
    assign _1767 = _1765 & _1766;
    assign f_host_cov_we = _1767 & _1771;
    assign _1776 = ~ f_host_cov_we;
    assign _1775 = ~ _1716;
    assign _1777 = _1775 & _1776;
    assign _1779 = _1777 & _1778;
    assign _12 = _1782;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1804 <= _1732;
        else
            _1804 <= _12;
    end
    assign _13 = _1653;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1800 <= _1732;
        else
            _1800 <= _13;
    end
    assign _1792 = _1788[9:2];
    assign _1793 = _1791 ? _1792 : _1785;
    assign _1794 = _1694 ? _1793 : _1785;
    assign _14 = _1794;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1785 <= _1732;
        else
            _1785 <= _14;
    end
    assign _1795 = _1788[9:2];
    assign _1796 = _1760 ? _1785 : _1795;
    assign _1797 = _1645 ? _1653 : _1796;
    assign _1801 = _1716 ? _1800 : _1797;
    assign _1805 = f_tw_v ? _1804 : _1801;
    assign _1810 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1812 = _1811[127:8];
    assign _1813 = { _1707,
                     _1812 };
    assign _1814 = _1808 ? _1813 : _1811;
    assign _16 = _1814;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1811 <= _1810;
        else
            _1811 <= _16;
    end
    assign _2743 = _389[7:0];
    assign _2741 = 4'b0000;
    assign _2740 = _2663[3:0];
    assign _2742 = _2740 == _2741;
    assign _2744 = _2742 ? _2668 : _2743;
    assign _2738 = _389[15:8];
    assign _2736 = 4'b0001;
    assign _2735 = _2663[3:0];
    assign _2737 = _2735 == _2736;
    assign _2739 = _2737 ? _2668 : _2738;
    assign _2733 = _389[23:16];
    assign _2731 = 4'b0010;
    assign _2730 = _2663[3:0];
    assign _2732 = _2730 == _2731;
    assign _2734 = _2732 ? _2668 : _2733;
    assign _2728 = _389[31:24];
    assign _2726 = 4'b0011;
    assign _2725 = _2663[3:0];
    assign _2727 = _2725 == _2726;
    assign _2729 = _2727 ? _2668 : _2728;
    assign _2723 = _389[39:32];
    assign _2721 = 4'b0100;
    assign _2720 = _2663[3:0];
    assign _2722 = _2720 == _2721;
    assign _2724 = _2722 ? _2668 : _2723;
    assign _2718 = _389[47:40];
    assign _2716 = 4'b0101;
    assign _2715 = _2663[3:0];
    assign _2717 = _2715 == _2716;
    assign _2719 = _2717 ? _2668 : _2718;
    assign _2713 = _389[55:48];
    assign _2711 = 4'b0110;
    assign _2710 = _2663[3:0];
    assign _2712 = _2710 == _2711;
    assign _2714 = _2712 ? _2668 : _2713;
    assign _2708 = _389[63:56];
    assign _2706 = 4'b0111;
    assign _2705 = _2663[3:0];
    assign _2707 = _2705 == _2706;
    assign _2709 = _2707 ? _2668 : _2708;
    assign _2703 = _389[71:64];
    assign _2701 = 4'b1000;
    assign _2700 = _2663[3:0];
    assign _2702 = _2700 == _2701;
    assign _2704 = _2702 ? _2668 : _2703;
    assign _2698 = _389[79:72];
    assign _2696 = 4'b1001;
    assign _2695 = _2663[3:0];
    assign _2697 = _2695 == _2696;
    assign _2699 = _2697 ? _2668 : _2698;
    assign _2693 = _389[87:80];
    assign _2691 = 4'b1010;
    assign _2690 = _2663[3:0];
    assign _2692 = _2690 == _2691;
    assign _2694 = _2692 ? _2668 : _2693;
    assign _2688 = _389[95:88];
    assign _2686 = 4'b1011;
    assign _2685 = _2663[3:0];
    assign _2687 = _2685 == _2686;
    assign _2689 = _2687 ? _2668 : _2688;
    assign _2683 = _389[103:96];
    assign _2681 = 4'b1100;
    assign _2680 = _2663[3:0];
    assign _2682 = _2680 == _2681;
    assign _2684 = _2682 ? _2668 : _2683;
    assign _2678 = _389[111:104];
    assign _2676 = 4'b1101;
    assign _2675 = _2663[3:0];
    assign _2677 = _2675 == _2676;
    assign _2679 = _2677 ? _2668 : _2678;
    assign _2673 = _389[119:112];
    assign _2671 = 4'b1110;
    assign _2670 = _2663[3:0];
    assign _2672 = _2670 == _2671;
    assign _2674 = _2672 ? _2668 : _2673;
    assign _1821 = _1817 ? _1707 : _1820;
    assign _17 = _1821;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1820 <= _1732;
        else
            _1820 <= _17;
    end
    assign _1848 = _1844 ? _1820 : _1847;
    assign _18 = _1848;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1847 <= _1732;
        else
            _1847 <= _18;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2263 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _20 = _2263;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pkt_wd1 <= _1732;
        else
            f_pkt_wd1 <= _20;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2653 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2653;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pkt_wd0 <= _1732;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_2227)
        0:
            _2668 = f_pkt_wd0;
        1:
            _2668 = f_pkt_wd1;
        2:
            _2668 = _1847;
        default:
            _2668 = _1847;
        endcase
    end
    assign _2667 = _389[127:120];
    assign _2665 = 4'b1111;
    assign _2664 = _2663[3:0];
    assign _2666 = _2664 == _2665;
    assign _2669 = _2666 ? _2668 : _2667;
    assign _2745 = { _2669,
                     _2674,
                     _2679,
                     _2684,
                     _2689,
                     _2694,
                     _2699,
                     _2704,
                     _2709,
                     _2714,
                     _2719,
                     _2724,
                     _2729,
                     _2734,
                     _2739,
                     _2744 };
    assign _2746 = f_store_we ? _1811 : _2745;
    assign _2747 = f_store_we | f_rmw_go;
    assign _2801 = f_pkt_g0 | f_pkt_g1;
    assign _2812 = _2801 | f_pkt_gh;
    assign _2748 = f_fetch_rd | f_sweeping;
    assign _2813 = _2748 | _2812;
    assign _2837 = f_beat[1:0];
    assign _2838 = { _1649,
                     _2837 };
    assign _2835 = f_sw_cnt[11:4];
    assign _2820 = _1788[11:4];
    assign _2821 = _2819 ? _2820 : _2816;
    assign _2822 = _1808 ? _2821 : _2816;
    assign _26 = _2822;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2816 <= _1732;
        else
            _2816 <= _26;
    end
    assign _2830 = _2829[11:4];
    assign _2831 = f_store_we ? _2816 : _2830;
    assign _2836 = f_sweeping ? _2835 : _2831;
    assign _2839 = f_fetch_rd ? _2838 : _2836;
    assign _2973 = _2845 & _2972;
    assign _2974 = ~ _2973;
    assign _2975 = f_poe & _2974;
    assign _2976 = ~ _2845;
    assign _2977 = _2972 & _2976;
    assign _3028 = { _3021,
                     _3024,
                     _3027 };
    assign _2994 = { _2987,
                     _2989,
                     _2990,
                     _2993 };
    assign _2980 = _1649[5:4];
    assign _2984 = { _2980,
                     _2983 };
    assign _2979 = _1649[3:0];
    assign _2978 = _1638[5:4];
    always @* begin
        case (_2978)
        0:
            _3029 = _2979;
        1:
            _3029 = _2984;
        2:
            _3029 = _2994;
        default:
            _3029 = _3028;
        endcase
    end
    assign _8676 = ~ _134;
    assign _8675 = ~ _135;
    assign _8677 = { _402,
                     _145,
                     _143,
                     _136,
                     _8675,
                     _8676,
                     _133,
                     _132 };
    assign _3090 = _3066 ? _3089 : _3069;
    assign _34 = _3090;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3069 <= _1732;
        else
            _3069 <= _34;
    end
    assign _35 = _3069;
    assign _8670 = _6317 ? _1732 : _35;
    assign _3305 = 5'b11111;
    assign _3306 = _36 == _3305;
    assign _3307 = _3094 & _3306;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3308 <= _1732;
        else
            if (_3307)
                _3308 <= _247;
    end
    assign _3299 = 5'b11110;
    assign _3300 = _36 == _3299;
    assign _3301 = _3094 & _3300;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3302 <= _1732;
        else
            if (_3301)
                _3302 <= _247;
    end
    assign _3293 = 5'b11101;
    assign _3294 = _36 == _3293;
    assign _3295 = _3094 & _3294;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3296 <= _1732;
        else
            if (_3295)
                _3296 <= _247;
    end
    assign _3287 = 5'b11100;
    assign _3288 = _36 == _3287;
    assign _3289 = _3094 & _3288;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3290 <= _1732;
        else
            if (_3289)
                _3290 <= _247;
    end
    assign _3281 = 5'b11011;
    assign _3282 = _36 == _3281;
    assign _3283 = _3094 & _3282;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3284 <= _1732;
        else
            if (_3283)
                _3284 <= _247;
    end
    assign _3275 = 5'b11010;
    assign _3276 = _36 == _3275;
    assign _3277 = _3094 & _3276;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3278 <= _1732;
        else
            if (_3277)
                _3278 <= _247;
    end
    assign _3269 = 5'b11001;
    assign _3270 = _36 == _3269;
    assign _3271 = _3094 & _3270;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3272 <= _1732;
        else
            if (_3271)
                _3272 <= _247;
    end
    assign _3263 = 5'b11000;
    assign _3264 = _36 == _3263;
    assign _3265 = _3094 & _3264;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3266 <= _1732;
        else
            if (_3265)
                _3266 <= _247;
    end
    assign _3257 = 5'b10111;
    assign _3258 = _36 == _3257;
    assign _3259 = _3094 & _3258;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3260 <= _1732;
        else
            if (_3259)
                _3260 <= _247;
    end
    assign _3251 = 5'b10110;
    assign _3252 = _36 == _3251;
    assign _3253 = _3094 & _3252;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3254 <= _1732;
        else
            if (_3253)
                _3254 <= _247;
    end
    assign _3245 = 5'b10101;
    assign _3246 = _36 == _3245;
    assign _3247 = _3094 & _3246;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3248 <= _1732;
        else
            if (_3247)
                _3248 <= _247;
    end
    assign _3239 = 5'b10100;
    assign _3240 = _36 == _3239;
    assign _3241 = _3094 & _3240;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3242 <= _1732;
        else
            if (_3241)
                _3242 <= _247;
    end
    assign _3233 = 5'b10011;
    assign _3234 = _36 == _3233;
    assign _3235 = _3094 & _3234;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3236 <= _1732;
        else
            if (_3235)
                _3236 <= _247;
    end
    assign _3227 = 5'b10010;
    assign _3228 = _36 == _3227;
    assign _3229 = _3094 & _3228;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3230 <= _1732;
        else
            if (_3229)
                _3230 <= _247;
    end
    assign _3221 = 5'b10001;
    assign _3222 = _36 == _3221;
    assign _3223 = _3094 & _3222;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3224 <= _1732;
        else
            if (_3223)
                _3224 <= _247;
    end
    assign _3215 = 5'b10000;
    assign _3216 = _36 == _3215;
    assign _3217 = _3094 & _3216;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3218 <= _1732;
        else
            if (_3217)
                _3218 <= _247;
    end
    assign _3209 = 5'b01111;
    assign _3210 = _36 == _3209;
    assign _3211 = _3094 & _3210;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3212 <= _1732;
        else
            if (_3211)
                _3212 <= _247;
    end
    assign _3203 = 5'b01110;
    assign _3204 = _36 == _3203;
    assign _3205 = _3094 & _3204;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3206 <= _1732;
        else
            if (_3205)
                _3206 <= _247;
    end
    assign _3197 = 5'b01101;
    assign _3198 = _36 == _3197;
    assign _3199 = _3094 & _3198;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3200 <= _1732;
        else
            if (_3199)
                _3200 <= _247;
    end
    assign _3191 = 5'b01100;
    assign _3192 = _36 == _3191;
    assign _3193 = _3094 & _3192;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3194 <= _1732;
        else
            if (_3193)
                _3194 <= _247;
    end
    assign _3185 = 5'b01011;
    assign _3186 = _36 == _3185;
    assign _3187 = _3094 & _3186;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3188 <= _1732;
        else
            if (_3187)
                _3188 <= _247;
    end
    assign _3179 = 5'b01010;
    assign _3180 = _36 == _3179;
    assign _3181 = _3094 & _3180;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3182 <= _1732;
        else
            if (_3181)
                _3182 <= _247;
    end
    assign _3173 = 5'b01001;
    assign _3174 = _36 == _3173;
    assign _3175 = _3094 & _3174;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3176 <= _1732;
        else
            if (_3175)
                _3176 <= _247;
    end
    assign _3167 = 5'b01000;
    assign _3168 = _36 == _3167;
    assign _3169 = _3094 & _3168;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3170 <= _1732;
        else
            if (_3169)
                _3170 <= _247;
    end
    assign _3161 = 5'b00111;
    assign _3162 = _36 == _3161;
    assign _3163 = _3094 & _3162;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3164 <= _1732;
        else
            if (_3163)
                _3164 <= _247;
    end
    assign _3155 = 5'b00110;
    assign _3156 = _36 == _3155;
    assign _3157 = _3094 & _3156;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3158 <= _1732;
        else
            if (_3157)
                _3158 <= _247;
    end
    assign _3149 = 5'b00101;
    assign _3150 = _36 == _3149;
    assign _3151 = _3094 & _3150;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3152 <= _1732;
        else
            if (_3151)
                _3152 <= _247;
    end
    assign _3143 = 5'b00100;
    assign _3144 = _36 == _3143;
    assign _3145 = _3094 & _3144;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3146 <= _1732;
        else
            if (_3145)
                _3146 <= _247;
    end
    assign _3137 = 5'b00011;
    assign _3138 = _36 == _3137;
    assign _3139 = _3094 & _3138;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3140 <= _1732;
        else
            if (_3139)
                _3140 <= _247;
    end
    assign _3131 = 5'b00010;
    assign _3132 = _36 == _3131;
    assign _3133 = _3094 & _3132;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3134 <= _1732;
        else
            if (_3133)
                _3134 <= _247;
    end
    assign _3125 = 5'b00001;
    assign _3126 = _36 == _3125;
    assign _3127 = _3094 & _3126;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3128 <= _1732;
        else
            if (_3127)
                _3128 <= _247;
    end
    assign _3119 = 5'b00000;
    assign _3101 = f_rx_rc[4:0];
    assign _3102 = _3100 + _3101;
    assign _3096 = _36 + _3125;
    assign _3097 = _3094 ? _3096 : _36;
    assign _3103 = _244 ? _3102 : _3097;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3106 <= _3119;
        else
            _3106 <= _3103;
    end
    assign _36 = _3106;
    assign _3120 = _36 == _3119;
    assign _3121 = _3094 & _3120;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3122 <= _1732;
        else
            if (_3121)
                _3122 <= _247;
    end
    assign _3115 = _3100 + _3125;
    assign _3116 = _3113 ? _3115 : _3100;
    assign _37 = _3116;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3100 <= _3119;
        else
            _3100 <= _37;
    end
    always @* begin
        case (_3100)
        0:
            _3309 = _3122;
        1:
            _3309 = _3128;
        2:
            _3309 = _3134;
        3:
            _3309 = _3140;
        4:
            _3309 = _3146;
        5:
            _3309 = _3152;
        6:
            _3309 = _3158;
        7:
            _3309 = _3164;
        8:
            _3309 = _3170;
        9:
            _3309 = _3176;
        10:
            _3309 = _3182;
        11:
            _3309 = _3188;
        12:
            _3309 = _3194;
        13:
            _3309 = _3200;
        14:
            _3309 = _3206;
        15:
            _3309 = _3212;
        16:
            _3309 = _3218;
        17:
            _3309 = _3224;
        18:
            _3309 = _3230;
        19:
            _3309 = _3236;
        20:
            _3309 = _3242;
        21:
            _3309 = _3248;
        22:
            _3309 = _3254;
        23:
            _3309 = _3260;
        24:
            _3309 = _3266;
        25:
            _3309 = _3272;
        26:
            _3309 = _3278;
        27:
            _3309 = _3284;
        28:
            _3309 = _3290;
        29:
            _3309 = _3296;
        30:
            _3309 = _3302;
        default:
            _3309 = _3308;
        endcase
    end
    assign _38 = _3309;
    assign _8667 = _135 ? _1732 : _38;
    assign _8661 = _41[47:40];
    assign _8660 = _41[39:32];
    assign _8659 = _41[31:24];
    assign _8658 = _41[23:16];
    assign _8657 = _41[15:8];
    assign _3375 = 3'b111;
    assign _3376 = _3316 == _3375;
    assign _3377 = _3313 & _3376;
    assign _3374 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3378 <= _3374;
        else
            if (_3377)
                _3378 <= _73;
    end
    assign _3369 = 3'b110;
    assign _3370 = _3316 == _3369;
    assign _3371 = _3313 & _3370;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3372 <= _3374;
        else
            if (_3371)
                _3372 <= _73;
    end
    assign _3363 = 3'b101;
    assign _3364 = _3316 == _3363;
    assign _3365 = _3313 & _3364;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3366 <= _3374;
        else
            if (_3365)
                _3366 <= _73;
    end
    assign _3357 = 3'b100;
    assign _3358 = _3316 == _3357;
    assign _3359 = _3313 & _3358;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3360 <= _3374;
        else
            if (_3359)
                _3360 <= _73;
    end
    assign _3351 = 3'b011;
    assign _3352 = _3316 == _3351;
    assign _3353 = _3313 & _3352;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3354 <= _3374;
        else
            if (_3353)
                _3354 <= _73;
    end
    assign _3345 = 3'b010;
    assign _3346 = _3316 == _3345;
    assign _3347 = _3313 & _3346;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3348 <= _3374;
        else
            if (_3347)
                _3348 <= _73;
    end
    assign _3339 = 3'b001;
    assign _3340 = _3316 == _3339;
    assign _3341 = _3313 & _3340;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3342 <= _3374;
        else
            if (_3341)
                _3342 <= _73;
    end
    assign _3318 = _3316 + _3339;
    assign _3319 = _3313 ? _3318 : _3316;
    assign _39 = _3319;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3316 <= _1504;
        else
            _3316 <= _39;
    end
    assign _3334 = _3316 == _1504;
    assign _3335 = _3313 & _3334;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3336 <= _3374;
        else
            if (_3335)
                _3336 <= _73;
    end
    assign _3329 = _3327 + _3339;
    assign _3330 = _3324 ? _3329 : _3327;
    assign _40 = _3330;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3327 <= _1504;
        else
            _3327 <= _40;
    end
    always @* begin
        case (_3327)
        0:
            _3379 = _3336;
        1:
            _3379 = _3342;
        2:
            _3379 = _3348;
        3:
            _3379 = _3354;
        4:
            _3379 = _3360;
        5:
            _3379 = _3366;
        6:
            _3379 = _3372;
        default:
            _3379 = _3378;
        endcase
    end
    assign _41 = _3379;
    assign _8656 = _41[7:0];
    assign _8655 = _1788[2:0];
    always @* begin
        case (_8655)
        0:
            _8662 = _8656;
        1:
            _8662 = _8657;
        2:
            _8662 = _8658;
        3:
            _8662 = _8659;
        4:
            _8662 = _8660;
        default:
            _8662 = _8661;
        endcase
    end
    assign _8664 = _134 ? _1732 : _8662;
    assign _8653 = _44[31:24];
    assign _8652 = _44[23:16];
    assign _8651 = _44[15:8];
    assign _43 = ram_cov_rdata;
    assign _3380 = ~ f_sweeping;
    assign _3381 = _428 & _3380;
    assign _3383 = _3381 ? _43 : _1696;
    assign _44 = _3383;
    assign _8650 = _44[7:0];
    assign _8649 = _1788[1:0];
    always @* begin
        case (_8649)
        0:
            _8654 = _8650;
        1:
            _8654 = _8651;
        2:
            _8654 = _8652;
        default:
            _8654 = _8653;
        endcase
    end
    assign _3655 = f_poe == _1732;
    assign _3656 = ~ _3655;
    assign _3653 = _1028 == _1723;
    assign _3657 = _3653 & _3656;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3647 <= _1732;
        else
            _3647 <= _2845;
    end
    assign _3638 = _2845 & _50;
    assign _3639 = ~ _3638;
    assign _3432 = _564[23:16];
    assign _3430 = _1099[86:79];
    assign _3429 = _1093[86:79];
    assign _3428 = _1087[86:79];
    assign _3427 = _493[86:79];
    always @* begin
        case (f_winner)
        0:
            _3431 = _3427;
        1:
            _3431 = _3428;
        2:
            _3431 = _3429;
        default:
            _3431 = _3430;
        endcase
    end
    assign _3433 = f_entry_now ? _3432 : _3431;
    assign _3434 = _3433 & f_a_mask;
    assign _3425 = ~ f_a_mask;
    assign _3426 = f_poe & _3425;
    assign _3435 = _3426 | _3434;
    assign _3485 = _3435 | _3484;
    assign _3486 = _3417 ? _3485 : f_poe;
    assign _3488 = _3409 ? _1732 : _3486;
    assign _3490 = _3406 ? _1732 : _3488;
    assign _45 = _3490;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_poe <= _1732;
        else
            f_poe <= _45;
    end
    assign _3640 = f_poe & _3639;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3643 <= _1732;
        else
            _3643 <= _3640;
    end
    assign _3633 = ~ _2845;
    always @* begin
        case (_2961)
        0:
            _2970 = f_lane0_ck;
        1:
            _2970 = f_lane1_ck;
        default:
            _2970 = _2962;
        endcase
    end
    assign _2968 = f_lane1_out & _2962;
    assign _2967 = ~ f_lane1_out;
    assign _2965 = ~ f_lane0_out;
    assign _2966 = _2965 & _2962;
    assign _2964 = f_lane0_out & _2962;
    assign _2963 = ~ f_lane0_out;
    assign _2962 = f_pout[0:0];
    assign _2961 = _2859[2:0];
    always @* begin
        case (_2961)
        0:
            _2969 = _2962;
        1:
            _2969 = f_lane0_out;
        2:
            _2969 = _2963;
        3:
            _2969 = _2964;
        4:
            _2969 = _2966;
        5:
            _2969 = f_lane1_out;
        6:
            _2969 = _2967;
        default:
            _2969 = _2968;
        endcase
    end
    assign _2960 = _2848[0:0];
    assign _2971 = _2960 ? _2970 : _2969;
    always @* begin
        case (_2949)
        0:
            _2958 = f_lane0_ck;
        1:
            _2958 = f_lane1_ck;
        default:
            _2958 = _2950;
        endcase
    end
    assign _2956 = f_lane1_out & _2950;
    assign _2955 = ~ f_lane1_out;
    assign _2953 = ~ f_lane0_out;
    assign _2954 = _2953 & _2950;
    assign _2952 = f_lane0_out & _2950;
    assign _2951 = ~ f_lane0_out;
    assign _2950 = f_pout[1:1];
    assign _2949 = _2859[5:3];
    always @* begin
        case (_2949)
        0:
            _2957 = _2950;
        1:
            _2957 = f_lane0_out;
        2:
            _2957 = _2951;
        3:
            _2957 = _2952;
        4:
            _2957 = _2954;
        5:
            _2957 = f_lane1_out;
        6:
            _2957 = _2955;
        default:
            _2957 = _2956;
        endcase
    end
    assign _2948 = _2848[1:1];
    assign _2959 = _2948 ? _2958 : _2957;
    always @* begin
        case (_2937)
        0:
            _2946 = f_lane0_ck;
        1:
            _2946 = f_lane1_ck;
        default:
            _2946 = _2938;
        endcase
    end
    assign _2944 = f_lane1_out & _2938;
    assign _2943 = ~ f_lane1_out;
    assign _2941 = ~ f_lane0_out;
    assign _2942 = _2941 & _2938;
    assign _2940 = f_lane0_out & _2938;
    assign _2939 = ~ f_lane0_out;
    assign _2938 = f_pout[2:2];
    assign _2937 = _2859[8:6];
    always @* begin
        case (_2937)
        0:
            _2945 = _2938;
        1:
            _2945 = f_lane0_out;
        2:
            _2945 = _2939;
        3:
            _2945 = _2940;
        4:
            _2945 = _2942;
        5:
            _2945 = f_lane1_out;
        6:
            _2945 = _2943;
        default:
            _2945 = _2944;
        endcase
    end
    assign _2936 = _2848[2:2];
    assign _2947 = _2936 ? _2946 : _2945;
    always @* begin
        case (_2925)
        0:
            _2934 = f_lane0_ck;
        1:
            _2934 = f_lane1_ck;
        default:
            _2934 = _2926;
        endcase
    end
    assign _2932 = f_lane1_out & _2926;
    assign _2931 = ~ f_lane1_out;
    assign _2929 = ~ f_lane0_out;
    assign _2930 = _2929 & _2926;
    assign _2928 = f_lane0_out & _2926;
    assign _2927 = ~ f_lane0_out;
    assign _2926 = f_pout[3:3];
    assign _2925 = _2859[11:9];
    always @* begin
        case (_2925)
        0:
            _2933 = _2926;
        1:
            _2933 = f_lane0_out;
        2:
            _2933 = _2927;
        3:
            _2933 = _2928;
        4:
            _2933 = _2930;
        5:
            _2933 = f_lane1_out;
        6:
            _2933 = _2931;
        default:
            _2933 = _2932;
        endcase
    end
    assign _2924 = _2848[3:3];
    assign _2935 = _2924 ? _2934 : _2933;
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
    assign _2914 = f_pout[4:4];
    assign _2913 = _2859[14:12];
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
    assign _2912 = _2848[4:4];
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
    assign _2902 = f_pout[5:5];
    assign _2901 = _2859[17:15];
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
    assign _2900 = _2848[5:5];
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
    assign _2890 = f_pout[6:6];
    assign _2889 = _2859[20:18];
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
    assign _2888 = _2848[6:6];
    assign _2899 = _2888 ? _2898 : _2897;
    assign _3528 = _2184 & _3525;
    assign _3525 = _1862[2:2];
    assign _3526 = ~ _3525;
    assign _3527 = f_strobe1 ? _3526 : _2884;
    assign _3529 = _3516 ? _3528 : _3527;
    assign _3531 = _3510 ? _1496 : _3529;
    assign _46 = _3531;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2884 <= _1496;
        else
            _2884 <= _46;
    end
    assign _2881 = _1862[1:1];
    assign f_lane1_ck = _2881 ^ _2884;
    assign _3569 = _2593 & _3566;
    assign _3566 = _2277[2:2];
    assign _3567 = ~ _3566;
    assign _3568 = f_strobe0 ? _3567 : _2879;
    assign _3570 = _3557 ? _3569 : _3568;
    assign _3572 = _3551 ? _1496 : _3570;
    assign _47 = _3572;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2879 <= _1496;
        else
            _2879 <= _47;
    end
    assign _2876 = _2277[1:1];
    assign f_lane0_ck = _2876 ^ _2879;
    always @* begin
        case (_2860)
        0:
            _2886 = f_lane0_ck;
        1:
            _2886 = f_lane1_ck;
        default:
            _2886 = _2864;
        endcase
    end
    assign _2874 = f_lane1_out & _2864;
    assign _2873 = ~ f_lane1_out;
    assign _2869 = ~ f_lane0_out;
    assign _2870 = _2869 & _2864;
    assign _2868 = f_lane0_out & _2864;
    assign _2867 = ~ f_lane0_out;
    assign _3597 = _3596[3:0];
    assign _3599 = { _3597,
                     _2741 };
    assign _3594 = 2'b00;
    assign _3593 = _3592[5:0];
    assign _3595 = { _3593,
                     _3594 };
    assign _3589 = f_tx_sr[6:0];
    assign _3591 = { _3589,
                     _1496 };
    assign _3588 = f_w_tx_pin[0:0];
    assign _3592 = _3588 ? _3591 : f_tx_sr;
    assign _3587 = f_w_tx_pin[1:1];
    assign _3596 = _3587 ? _3595 : _3592;
    assign _3586 = f_w_tx_pin[2:2];
    assign _3600 = _3586 ? _3599 : _3596;
    assign _3601 = _3600 & _3484;
    assign _3480 = _3479[3:0];
    assign _3482 = { _3480,
                     _2741 };
    assign _3476 = _3475[5:0];
    assign _3478 = { _3476,
                     _3594 };
    assign _3472 = _3471[6:0];
    assign _3474 = { _3472,
                     _1496 };
    assign _3469 = 8'b00001111;
    assign _3468 = 8'b00000011;
    assign _3467 = 8'b00000001;
    always @* begin
        case (_3466)
        0:
            _3471 = _3467;
        1:
            _3471 = _3468;
        2:
            _3471 = _3469;
        default:
            _3471 = _1730;
        endcase
    end
    assign _3451 = f_w_tx_pin[0:0];
    assign _3475 = _3451 ? _3474 : _3471;
    assign _3450 = f_w_tx_pin[1:1];
    assign _3479 = _3450 ? _3478 : _3475;
    assign _3449 = f_w_tx_pin[2:2];
    assign _3483 = _3449 ? _3482 : _3479;
    assign _3436 = ~ f_entry_now;
    assign f_a_tx_en = _3436 & _3441;
    assign _3484 = f_a_tx_en ? _3483 : _1732;
    assign _3584 = ~ _3484;
    assign _3580 = _564[15:8];
    assign _3578 = _1099[78:71];
    assign _3577 = _1093[78:71];
    assign _3576 = _1087[78:71];
    assign _3575 = _493[78:71];
    always @* begin
        case (f_winner)
        0:
            _3579 = _3575;
        1:
            _3579 = _3576;
        2:
            _3579 = _3577;
        default:
            _3579 = _3578;
        endcase
    end
    assign _3581 = f_entry_now ? _3580 : _3579;
    assign _3582 = _3581 & f_a_mask;
    assign _3423 = _564[7:0];
    assign _3421 = _1099[70:63];
    assign _3420 = _1093[70:63];
    assign _3419 = _1087[70:63];
    assign _3418 = _493[70:63];
    always @* begin
        case (f_winner)
        0:
            _3422 = _3418;
        1:
            _3422 = _3419;
        2:
            _3422 = _3420;
        default:
            _3422 = _3421;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3423 : _3422;
    assign _3573 = ~ f_a_mask;
    assign _3574 = f_pout & _3573;
    assign _3583 = _3574 | _3582;
    assign _3585 = _3583 & _3584;
    assign _3602 = _3585 | _3601;
    assign _3415 = _1028 == _3594;
    assign f_drive = _3415 | _1030;
    assign _3417 = f_act_en & f_drive;
    assign _3603 = _3417 ? _3602 : f_pout;
    assign _3605 = _3406 ? _1732 : _3603;
    assign _48 = _3605;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pout <= _1732;
        else
            f_pout <= _48;
    end
    assign _2864 = f_pout[7:7];
    assign _2859 = { _2852,
                     _2855,
                     _2858 };
    assign _2860 = _2859[23:21];
    always @* begin
        case (_2860)
        0:
            _2875 = _2864;
        1:
            _2875 = f_lane0_out;
        2:
            _2875 = _2867;
        3:
            _2875 = _2868;
        4:
            _2875 = _2870;
        5:
            _2875 = f_lane1_out;
        6:
            _2875 = _2873;
        default:
            _2875 = _2874;
        endcase
    end
    assign _3610 = 6'b111110;
    assign _3609 = _1788[5:0];
    assign _3611 = _3609 == _3610;
    assign _3607 = _1691 == _1504;
    assign _3608 = _1690 & _3607;
    assign _3612 = _3608 & _3611;
    assign _3613 = _3612 ? _1707 : _2848;
    assign _49 = _3613;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2848 <= _1732;
        else
            _2848 <= _49;
    end
    assign _2849 = _2848[7:7];
    assign _2887 = _2849 ? _2886 : _2875;
    assign _2972 = { _2887,
                     _2899,
                     _2911,
                     _2923,
                     _2935,
                     _2947,
                     _2959,
                     _2971 };
    assign _50 = _2972;
    assign _3634 = _50 & _3633;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3637 <= _1732;
        else
            _3637 <= _3634;
    end
    assign _3644 = _3637 & _3643;
    assign _3648 = _3644 & _3647;
    assign _3650 = _3648 == _1732;
    assign _3651 = ~ _3650;
    assign _3630 = _3357 < f_beat;
    assign _3631 = f_in_fetch & _3630;
    assign _3627 = 2'b11;
    assign _3628 = _426 == _3627;
    assign _3632 = _3628 | _3631;
    assign _3624 = f_rx_used < f_rx_rc;
    assign _3622 = 6'b100000;
    assign _3623 = _3622 < f_rx_used;
    assign _3625 = _3623 | _3624;
    assign _3621 = _3622 < _355;
    assign _3626 = _3621 | _3625;
    assign f_trip_now = { _3626,
                          _3632,
                          _3651,
                          _3657 };
    assign _3659 = trip_r | f_trip_now;
    assign _3661 = _3616 ? _2741 : _3659;
    assign _51 = _3661;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            trip_r <= _2741;
        else
            trip_r <= _51;
    end
    assign _52 = trip_r;
    assign _3665 = 1'b1;
    assign _3666 = tr_full ? _3665 : _3664;
    assign _3667 = _471 ? _3666 : _3664;
    assign _3669 = _3406 ? _1496 : _3667;
    assign _53 = _3669;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3664 <= _1496;
        else
            _3664 <= _53;
    end
    assign _54 = _3664;
    assign _55 = tr_full;
    assign _8644 = { _55,
                     _54,
                     _3594,
                     _52 };
    assign _8642 = _75[31:24];
    assign _8641 = _75[23:16];
    assign _8640 = _75[15:8];
    assign _4317 = 32'b00000000010000000000000000000111;
    assign _4315 = _4311[31:31];
    assign _4318 = _4315 ? _4317 : _1696;
    assign _4307 = _4303[31:31];
    assign _4310 = _4307 ? _4317 : _1696;
    assign _4299 = _4295[31:31];
    assign _4302 = _4299 ? _4317 : _1696;
    assign _4291 = _4287[31:31];
    assign _4294 = _4291 ? _4317 : _1696;
    assign _4283 = _4279[31:31];
    assign _4286 = _4283 ? _4317 : _1696;
    assign _4275 = _4271[31:31];
    assign _4278 = _4275 ? _4317 : _1696;
    assign _4267 = _4263[31:31];
    assign _4270 = _4267 ? _4317 : _1696;
    assign _4259 = _4255[31:31];
    assign _4262 = _4259 ? _4317 : _1696;
    assign _4251 = _4247[31:31];
    assign _4254 = _4251 ? _4317 : _1696;
    assign _4243 = _4239[31:31];
    assign _4246 = _4243 ? _4317 : _1696;
    assign _4235 = _4231[31:31];
    assign _4238 = _4235 ? _4317 : _1696;
    assign _4227 = _4223[31:31];
    assign _4230 = _4227 ? _4317 : _1696;
    assign _4219 = _4215[31:31];
    assign _4222 = _4219 ? _4317 : _1696;
    assign _4211 = _4207[31:31];
    assign _4214 = _4211 ? _4317 : _1696;
    assign _4203 = _4199[31:31];
    assign _4206 = _4203 ? _4317 : _1696;
    assign _4195 = _4191[31:31];
    assign _4198 = _4195 ? _4317 : _1696;
    assign _4187 = _4183[31:31];
    assign _4190 = _4187 ? _4317 : _1696;
    assign _4179 = _4175[31:31];
    assign _4182 = _4179 ? _4317 : _1696;
    assign _4171 = _4167[31:31];
    assign _4174 = _4171 ? _4317 : _1696;
    assign _4163 = _4159[31:31];
    assign _4166 = _4163 ? _4317 : _1696;
    assign _4155 = _73[7:0];
    assign _4138 = _4028 - _4133;
    assign _3677 = 29'b00000000000000000000000000000;
    assign _3679 = 29'b00000000000000000000000000001;
    assign _3680 = ts_hi_m1_n - _3679;
    assign _3673 = ts_reg[2:0];
    assign _3675 = _3673 == _3375;
    assign _3681 = _3675 ? _3680 : ts_hi_m1_n;
    assign _56 = _3681;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            ts_hi_m1_n <= _3677;
        else
            ts_hi_m1_n <= _56;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4135 = ts_reg[31:3];
    assign _3699 = _3686 + _3339;
    assign _3695 = _3686 == _3375;
    assign _3696 = ~ _3695;
    assign _3693 = _1076[0:0];
    assign _3697 = _3693 & _3696;
    assign _3700 = _3697 ? _3699 : _3686;
    assign _3690 = _1076[0:0];
    assign _3691 = ~ _3690;
    assign _3688 = f_changed[0:0];
    assign _3687 = f_chg_now[0:0];
    assign _3689 = _3687 & _3688;
    assign _3692 = _3689 & _3691;
    assign _3702 = _3692 ? _3339 : _3700;
    assign _3683 = _426 == _1723;
    assign _3703 = _3683 ? _3702 : _3686;
    assign _57 = _3703;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3686 <= _1504;
        else
            _3686 <= _57;
    end
    assign _4126 = _1076[0:0];
    assign _4128 = _4126 ? _3686 : _1504;
    assign _3720 = _3707 + _3339;
    assign _3716 = _3707 == _3375;
    assign _3717 = ~ _3716;
    assign _3714 = _1076[1:1];
    assign _3718 = _3714 & _3717;
    assign _3721 = _3718 ? _3720 : _3707;
    assign _3711 = _1076[1:1];
    assign _3712 = ~ _3711;
    assign _3709 = f_changed[1:1];
    assign _3708 = f_chg_now[1:1];
    assign _3710 = _3708 & _3709;
    assign _3713 = _3710 & _3712;
    assign _3723 = _3713 ? _3339 : _3721;
    assign _3704 = _426 == _1723;
    assign _3724 = _3704 ? _3723 : _3707;
    assign _58 = _3724;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3707 <= _1504;
        else
            _3707 <= _58;
    end
    assign _4123 = _1076[1:1];
    assign _4125 = _4123 ? _3707 : _1504;
    assign _4129 = _4085 ? _4128 : _4125;
    assign _3741 = _3728 + _3339;
    assign _3737 = _3728 == _3375;
    assign _3738 = ~ _3737;
    assign _3735 = _1076[2:2];
    assign _3739 = _3735 & _3738;
    assign _3742 = _3739 ? _3741 : _3728;
    assign _3732 = _1076[2:2];
    assign _3733 = ~ _3732;
    assign _3730 = f_changed[2:2];
    assign _3729 = f_chg_now[2:2];
    assign _3731 = _3729 & _3730;
    assign _3734 = _3731 & _3733;
    assign _3744 = _3734 ? _3339 : _3742;
    assign _3725 = _426 == _1723;
    assign _3745 = _3725 ? _3744 : _3728;
    assign _59 = _3745;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3728 <= _1504;
        else
            _3728 <= _59;
    end
    assign _4119 = _1076[2:2];
    assign _4121 = _4119 ? _3728 : _1504;
    assign _3762 = _3749 + _3339;
    assign _3758 = _3749 == _3375;
    assign _3759 = ~ _3758;
    assign _3756 = _1076[3:3];
    assign _3760 = _3756 & _3759;
    assign _3763 = _3760 ? _3762 : _3749;
    assign _3753 = _1076[3:3];
    assign _3754 = ~ _3753;
    assign _3751 = f_changed[3:3];
    assign _3750 = f_chg_now[3:3];
    assign _3752 = _3750 & _3751;
    assign _3755 = _3752 & _3754;
    assign _3765 = _3755 ? _3339 : _3763;
    assign _3746 = _426 == _1723;
    assign _3766 = _3746 ? _3765 : _3749;
    assign _60 = _3766;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3749 <= _1504;
        else
            _3749 <= _60;
    end
    assign _4116 = _1076[3:3];
    assign _4118 = _4116 ? _3749 : _1504;
    assign _4122 = _4088 ? _4121 : _4118;
    assign _4130 = _4087 ? _4129 : _4122;
    assign _3783 = _3770 + _3339;
    assign _3779 = _3770 == _3375;
    assign _3780 = ~ _3779;
    assign _3777 = _1076[4:4];
    assign _3781 = _3777 & _3780;
    assign _3784 = _3781 ? _3783 : _3770;
    assign _3774 = _1076[4:4];
    assign _3775 = ~ _3774;
    assign _3772 = f_changed[4:4];
    assign _3771 = f_chg_now[4:4];
    assign _3773 = _3771 & _3772;
    assign _3776 = _3773 & _3775;
    assign _3786 = _3776 ? _3339 : _3784;
    assign _3767 = _426 == _1723;
    assign _3787 = _3767 ? _3786 : _3770;
    assign _61 = _3787;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3770 <= _1504;
        else
            _3770 <= _61;
    end
    assign _4111 = _1076[4:4];
    assign _4113 = _4111 ? _3770 : _1504;
    assign _3804 = _3791 + _3339;
    assign _3800 = _3791 == _3375;
    assign _3801 = ~ _3800;
    assign _3798 = _1076[5:5];
    assign _3802 = _3798 & _3801;
    assign _3805 = _3802 ? _3804 : _3791;
    assign _3795 = _1076[5:5];
    assign _3796 = ~ _3795;
    assign _3793 = f_changed[5:5];
    assign _3792 = f_chg_now[5:5];
    assign _3794 = _3792 & _3793;
    assign _3797 = _3794 & _3796;
    assign _3807 = _3797 ? _3339 : _3805;
    assign _3788 = _426 == _1723;
    assign _3808 = _3788 ? _3807 : _3791;
    assign _62 = _3808;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3791 <= _1504;
        else
            _3791 <= _62;
    end
    assign _4108 = _1076[5:5];
    assign _4110 = _4108 ? _3791 : _1504;
    assign _4114 = _4092 ? _4113 : _4110;
    assign _3825 = _3812 + _3339;
    assign _3821 = _3812 == _3375;
    assign _3822 = ~ _3821;
    assign _3819 = _1076[6:6];
    assign _3823 = _3819 & _3822;
    assign _3826 = _3823 ? _3825 : _3812;
    assign _3816 = _1076[6:6];
    assign _3817 = ~ _3816;
    assign _3814 = f_changed[6:6];
    assign _3813 = f_chg_now[6:6];
    assign _3815 = _3813 & _3814;
    assign _3818 = _3815 & _3817;
    assign _3828 = _3818 ? _3339 : _3826;
    assign _3809 = _426 == _1723;
    assign _3829 = _3809 ? _3828 : _3812;
    assign _63 = _3829;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3812 <= _1504;
        else
            _3812 <= _63;
    end
    assign _4104 = _1076[6:6];
    assign _4106 = _4104 ? _3812 : _1504;
    assign _3846 = _3833 + _3339;
    assign _3842 = _3833 == _3375;
    assign _3843 = ~ _3842;
    assign _3840 = _1076[7:7];
    assign _3844 = _3840 & _3843;
    assign _3847 = _3844 ? _3846 : _3833;
    assign _3837 = _1076[7:7];
    assign _3838 = ~ _3837;
    assign _3835 = f_changed[7:7];
    assign _3834 = f_chg_now[7:7];
    assign _3836 = _3834 & _3835;
    assign _3839 = _3836 & _3838;
    assign _3849 = _3839 ? _3339 : _3847;
    assign _3830 = _426 == _1723;
    assign _3850 = _3830 ? _3849 : _3833;
    assign _64 = _3850;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3833 <= _1504;
        else
            _3833 <= _64;
    end
    assign _4101 = _1076[7:7];
    assign _4103 = _4101 ? _3833 : _1504;
    assign _4107 = _4095 ? _4106 : _4103;
    assign _4115 = _4094 ? _4114 : _4107;
    assign _4131 = _4091 ? _4130 : _4115;
    assign _4096 = _1105[7:7];
    assign _4095 = _1105[6:6];
    assign _4097 = _4095 | _4096;
    assign _4093 = _1105[5:5];
    assign _4092 = _1105[4:4];
    assign _4094 = _4092 | _4093;
    assign _4098 = _4094 | _4097;
    assign _4089 = _1105[3:3];
    assign _4088 = _1105[2:2];
    assign _4090 = _4088 | _4089;
    assign _4086 = _1105[1:1];
    assign _4085 = _1105[0:0];
    assign _4087 = _4085 | _4086;
    assign _4091 = _4087 | _4090;
    assign _4099 = _4091 | _4098;
    assign _4132 = _4099 ? _4131 : _1504;
    assign _3869 = _3856 + _3339;
    assign _3865 = _3856 == _3375;
    assign _3866 = ~ _3865;
    assign _3863 = f_changed[0:0];
    assign _3867 = _3863 & _3866;
    assign _3870 = _3867 ? _3869 : _3856;
    assign _3860 = f_changed[0:0];
    assign _3861 = ~ _3860;
    assign _3859 = f_chg_now[0:0];
    assign _3862 = _3859 & _3861;
    assign _3872 = _3862 ? _3339 : _3870;
    assign _3853 = _426 == _1724;
    assign _3858 = _3853 ? _1504 : _3856;
    assign _3851 = _426 == _1723;
    assign _3873 = _3851 ? _3872 : _3858;
    assign _65 = _3873;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3856 <= _1504;
        else
            _3856 <= _65;
    end
    assign _4074 = f_watch[0:0];
    assign _4073 = f_changed[0:0];
    assign _4075 = _4073 & _4074;
    assign _4077 = _4075 ? _3856 : _1504;
    assign _3891 = _3878 + _3339;
    assign _3887 = _3878 == _3375;
    assign _3888 = ~ _3887;
    assign _3885 = f_changed[1:1];
    assign _3889 = _3885 & _3888;
    assign _3892 = _3889 ? _3891 : _3878;
    assign _3882 = f_changed[1:1];
    assign _3883 = ~ _3882;
    assign _3881 = f_chg_now[1:1];
    assign _3884 = _3881 & _3883;
    assign _3894 = _3884 ? _3339 : _3892;
    assign _3875 = _426 == _1724;
    assign _3880 = _3875 ? _1504 : _3878;
    assign _3874 = _426 == _1723;
    assign _3895 = _3874 ? _3894 : _3880;
    assign _66 = _3895;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3878 <= _1504;
        else
            _3878 <= _66;
    end
    assign _4069 = f_watch[1:1];
    assign _4068 = f_changed[1:1];
    assign _4070 = _4068 & _4069;
    assign _4072 = _4070 ? _3878 : _1504;
    assign _4078 = _4072 < _4077;
    assign _4079 = _4078 ? _4077 : _4072;
    assign _3913 = _3900 + _3339;
    assign _3909 = _3900 == _3375;
    assign _3910 = ~ _3909;
    assign _3907 = f_changed[2:2];
    assign _3911 = _3907 & _3910;
    assign _3914 = _3911 ? _3913 : _3900;
    assign _3904 = f_changed[2:2];
    assign _3905 = ~ _3904;
    assign _3903 = f_chg_now[2:2];
    assign _3906 = _3903 & _3905;
    assign _3916 = _3906 ? _3339 : _3914;
    assign _3897 = _426 == _1724;
    assign _3902 = _3897 ? _1504 : _3900;
    assign _3896 = _426 == _1723;
    assign _3917 = _3896 ? _3916 : _3902;
    assign _67 = _3917;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3900 <= _1504;
        else
            _3900 <= _67;
    end
    assign _4062 = f_watch[2:2];
    assign _4061 = f_changed[2:2];
    assign _4063 = _4061 & _4062;
    assign _4065 = _4063 ? _3900 : _1504;
    assign _3935 = _3922 + _3339;
    assign _3931 = _3922 == _3375;
    assign _3932 = ~ _3931;
    assign _3929 = f_changed[3:3];
    assign _3933 = _3929 & _3932;
    assign _3936 = _3933 ? _3935 : _3922;
    assign _3926 = f_changed[3:3];
    assign _3927 = ~ _3926;
    assign _3925 = f_chg_now[3:3];
    assign _3928 = _3925 & _3927;
    assign _3938 = _3928 ? _3339 : _3936;
    assign _3919 = _426 == _1724;
    assign _3924 = _3919 ? _1504 : _3922;
    assign _3918 = _426 == _1723;
    assign _3939 = _3918 ? _3938 : _3924;
    assign _68 = _3939;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3922 <= _1504;
        else
            _3922 <= _68;
    end
    assign _4057 = f_watch[3:3];
    assign _4056 = f_changed[3:3];
    assign _4058 = _4056 & _4057;
    assign _4060 = _4058 ? _3922 : _1504;
    assign _4066 = _4060 < _4065;
    assign _4067 = _4066 ? _4065 : _4060;
    assign _4080 = _4067 < _4079;
    assign _4081 = _4080 ? _4079 : _4067;
    assign _3957 = _3944 + _3339;
    assign _3953 = _3944 == _3375;
    assign _3954 = ~ _3953;
    assign _3951 = f_changed[4:4];
    assign _3955 = _3951 & _3954;
    assign _3958 = _3955 ? _3957 : _3944;
    assign _3948 = f_changed[4:4];
    assign _3949 = ~ _3948;
    assign _3947 = f_chg_now[4:4];
    assign _3950 = _3947 & _3949;
    assign _3960 = _3950 ? _3339 : _3958;
    assign _3941 = _426 == _1724;
    assign _3946 = _3941 ? _1504 : _3944;
    assign _3940 = _426 == _1723;
    assign _3961 = _3940 ? _3960 : _3946;
    assign _69 = _3961;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3944 <= _1504;
        else
            _3944 <= _69;
    end
    assign _4048 = f_watch[4:4];
    assign _4047 = f_changed[4:4];
    assign _4049 = _4047 & _4048;
    assign _4051 = _4049 ? _3944 : _1504;
    assign _3979 = _3966 + _3339;
    assign _3975 = _3966 == _3375;
    assign _3976 = ~ _3975;
    assign _3973 = f_changed[5:5];
    assign _3977 = _3973 & _3976;
    assign _3980 = _3977 ? _3979 : _3966;
    assign _3970 = f_changed[5:5];
    assign _3971 = ~ _3970;
    assign _3969 = f_chg_now[5:5];
    assign _3972 = _3969 & _3971;
    assign _3982 = _3972 ? _3339 : _3980;
    assign _3963 = _426 == _1724;
    assign _3968 = _3963 ? _1504 : _3966;
    assign _3962 = _426 == _1723;
    assign _3983 = _3962 ? _3982 : _3968;
    assign _70 = _3983;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3966 <= _1504;
        else
            _3966 <= _70;
    end
    assign _4043 = f_watch[5:5];
    assign _4042 = f_changed[5:5];
    assign _4044 = _4042 & _4043;
    assign _4046 = _4044 ? _3966 : _1504;
    assign _4052 = _4046 < _4051;
    assign _4053 = _4052 ? _4051 : _4046;
    assign _4001 = _3988 + _3339;
    assign _3997 = _3988 == _3375;
    assign _3998 = ~ _3997;
    assign _3995 = f_changed[6:6];
    assign _3999 = _3995 & _3998;
    assign _4002 = _3999 ? _4001 : _3988;
    assign _3992 = f_changed[6:6];
    assign _3993 = ~ _3992;
    assign _3991 = f_chg_now[6:6];
    assign _3994 = _3991 & _3993;
    assign _4004 = _3994 ? _3339 : _4002;
    assign _3985 = _426 == _1724;
    assign _3990 = _3985 ? _1504 : _3988;
    assign _3984 = _426 == _1723;
    assign _4005 = _3984 ? _4004 : _3990;
    assign _71 = _4005;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3988 <= _1504;
        else
            _3988 <= _71;
    end
    assign _4036 = f_watch[6:6];
    assign _4035 = f_changed[6:6];
    assign _4037 = _4035 & _4036;
    assign _4039 = _4037 ? _3988 : _1504;
    assign _4023 = _4010 + _3339;
    assign _4019 = _4010 == _3375;
    assign _4020 = ~ _4019;
    assign _4017 = f_changed[7:7];
    assign _4021 = _4017 & _4020;
    assign _4024 = _4021 ? _4023 : _4010;
    assign _4014 = f_changed[7:7];
    assign _4015 = ~ _4014;
    assign _4013 = f_chg_now[7:7];
    assign _4016 = _4013 & _4015;
    assign _4026 = _4016 ? _3339 : _4024;
    assign _4007 = _426 == _1724;
    assign _4012 = _4007 ? _1504 : _4010;
    assign _4006 = _426 == _1723;
    assign _4027 = _4006 ? _4026 : _4012;
    assign _72 = _4027;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4010 <= _1504;
        else
            _4010 <= _72;
    end
    assign _4031 = f_watch[7:7];
    assign _4030 = f_changed[7:7];
    assign _4032 = _4030 & _4031;
    assign _4034 = _4032 ? _4010 : _1504;
    assign _4040 = _4034 < _4039;
    assign _4041 = _4040 ? _4039 : _4034;
    assign _4054 = _4041 < _4053;
    assign _4055 = _4054 ? _4053 : _4041;
    assign _4082 = _4055 < _4081;
    assign _4083 = _4082 ? _4081 : _4055;
    assign _4084 = f_unexp_now ? _4083 : _1504;
    assign _4133 = f_amb_now ? _4132 : _4084;
    assign _4028 = ts_reg[2:0];
    assign _4134 = _4028 < _4133;
    assign _4137 = _4134 ? ts_hi_m1 : _4135;
    assign _4139 = { _4137,
                     _4138 };
    assign _4140 = { _4139,
                     _1649,
                     _3018,
                     f_pins_s };
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4143 <= _3374;
        else
            _4143 <= _4140;
    end
    assign _73 = _4143;
    assign _4154 = _73[15:10];
    assign _4152 = { _2987,
                     _2987 };
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2983 <= _3594;
        else
            _2983 <= f_winner;
    end
    assign _4153 = _2983 & _4152;
    assign _3016 = { _3008,
                     f_unexp_now };
    assign _3018 = f_amb_now ? _3594 : _3016;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3021 <= _3594;
        else
            _3021 <= _3018;
    end
    assign _4156 = { _2987,
                     _3034,
                     _3021,
                     _4153,
                     _4154,
                     _4155 };
    assign _4158 = { _4156,
                     _1739 };
    assign _4159 = _4151 ^ _4158;
    assign _4160 = _4159[30:0];
    assign _4162 = { _4160,
                     _1496 };
    assign _4167 = _4162 ^ _4166;
    assign _4168 = _4167[30:0];
    assign _4170 = { _4168,
                     _1496 };
    assign _4175 = _4170 ^ _4174;
    assign _4176 = _4175[30:0];
    assign _4178 = { _4176,
                     _1496 };
    assign _4183 = _4178 ^ _4182;
    assign _4184 = _4183[30:0];
    assign _4186 = { _4184,
                     _1496 };
    assign _4191 = _4186 ^ _4190;
    assign _4192 = _4191[30:0];
    assign _4194 = { _4192,
                     _1496 };
    assign _4199 = _4194 ^ _4198;
    assign _4200 = _4199[30:0];
    assign _4202 = { _4200,
                     _1496 };
    assign _4207 = _4202 ^ _4206;
    assign _4208 = _4207[30:0];
    assign _4210 = { _4208,
                     _1496 };
    assign _4215 = _4210 ^ _4214;
    assign _4216 = _4215[30:0];
    assign _4218 = { _4216,
                     _1496 };
    assign _4223 = _4218 ^ _4222;
    assign _4224 = _4223[30:0];
    assign _4226 = { _4224,
                     _1496 };
    assign _4231 = _4226 ^ _4230;
    assign _4232 = _4231[30:0];
    assign _4234 = { _4232,
                     _1496 };
    assign _4239 = _4234 ^ _4238;
    assign _4240 = _4239[30:0];
    assign _4242 = { _4240,
                     _1496 };
    assign _4247 = _4242 ^ _4246;
    assign _4248 = _4247[30:0];
    assign _4250 = { _4248,
                     _1496 };
    assign _4255 = _4250 ^ _4254;
    assign _4256 = _4255[30:0];
    assign _4258 = { _4256,
                     _1496 };
    assign _4263 = _4258 ^ _4262;
    assign _4264 = _4263[30:0];
    assign _4266 = { _4264,
                     _1496 };
    assign _4271 = _4266 ^ _4270;
    assign _4272 = _4271[30:0];
    assign _4274 = { _4272,
                     _1496 };
    assign _4279 = _4274 ^ _4278;
    assign _4280 = _4279[30:0];
    assign _4282 = { _4280,
                     _1496 };
    assign _4287 = _4282 ^ _4286;
    assign _4288 = _4287[30:0];
    assign _4290 = { _4288,
                     _1496 };
    assign _4295 = _4290 ^ _4294;
    assign _4296 = _4295[30:0];
    assign _4298 = { _4296,
                     _1496 };
    assign _4303 = _4298 ^ _4302;
    assign _4304 = _4303[30:0];
    assign _4306 = { _4304,
                     _1496 };
    assign _4311 = _4306 ^ _4310;
    assign _4312 = _4311[30:0];
    assign _4314 = { _4312,
                     _1496 };
    assign _4319 = _4314 ^ _4318;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3034 <= _1496;
        else
            _3034 <= f_viol_now;
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2987 <= _1496;
        else
            _2987 <= _1635;
    end
    assign _4148 = _2987 | _3034;
    assign _4320 = _4148 ? _4319 : _4151;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4146 <= _1496;
        else
            _4146 <= _3406;
    end
    assign _4147 = _3406 | _4146;
    assign _4322 = _4147 ? _1696 : _4320;
    assign _74 = _4322;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4151 <= _1696;
        else
            _4151 <= _74;
    end
    assign _75 = _4151;
    assign _8639 = _75[7:0];
    assign _8638 = _1788[2:0];
    always @* begin
        case (_8638)
        0:
            _8645 = _8639;
        1:
            _8645 = _8640;
        2:
            _8645 = _8641;
        3:
            _8645 = _8642;
        4:
            _8645 = _8644;
        5:
            _8645 = _1017;
        6:
            _8645 = _2848;
        default:
            _8645 = _962;
        endcase
    end
    assign _8636 = { _1504,
                     _5743 };
    assign _8634 = { _1504,
                     _5746 };
    assign _8632 = { _1504,
                     _5749 };
    assign _8630 = { _1504,
                     _5752 };
    assign _8628 = { _1504,
                     _5755 };
    assign _8626 = { _1504,
                     _5758 };
    assign _8624 = { _1504,
                     _5761 };
    assign _8622 = { _1504,
                     _5764 };
    assign _8620 = _1788[2:0];
    always @* begin
        case (_8620)
        0:
            _8637 = _8622;
        1:
            _8637 = _8624;
        2:
            _8637 = _8626;
        3:
            _8637 = _8628;
        4:
            _8637 = _8630;
        5:
            _8637 = _8632;
        6:
            _8637 = _8634;
        default:
            _8637 = _8636;
        endcase
    end
    assign _8619 = _1788[3:3];
    assign _8646 = _8619 ? _8645 : _8637;
    assign _76 = _1782;
    assign _8616 = { _1504,
                     _5802 };
    assign _8614 = _77[15:8];
    assign _77 = _4325;
    assign _8613 = _77[7:0];
    assign _78 = _897;
    assign _8611 = _79[23:20];
    assign _8612 = { _2741,
                     _8611 };
    assign _8609 = _79[19:12];
    assign _8607 = _79[11:8];
    assign _8608 = { _2741,
                     _8607 };
    assign _4326 = { _2235,
                     _2625 };
    assign _79 = _4326;
    assign _8605 = _79[7:0];
    assign _8604 = _86[39:32];
    assign _8603 = _86[31:24];
    assign _8602 = _86[23:16];
    assign _8601 = _86[15:8];
    assign _4359 = _4353 + _3467;
    assign _4355 = _4353 == _1730;
    assign _4356 = ~ _4355;
    assign _4347 = ~ g_rx_push_0;
    assign _4344 = _2601 == _1504;
    assign _4345 = ~ _4344;
    assign _4341 = _2268 | _971;
    assign _4338 = ~ _2560;
    assign _4339 = _3550 & _4338;
    assign _4340 = _4339 & _2272;
    assign _4342 = _4340 & _4341;
    assign _4346 = _4342 & _4345;
    assign _4348 = _4346 & _4347;
    assign _4337 = _4332 & _4336;
    assign _4349 = _4337 | _4348;
    assign _4350 = _4349 | _127;
    assign _4357 = _4350 & _4356;
    assign _4360 = _4357 ? _4359 : _4353;
    assign _4362 = _4329 ? _1732 : _4360;
    assign _80 = _4362;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4353 <= _1732;
        else
            _4353 <= _80;
    end
    assign _4398 = _4392 + _3467;
    assign _4394 = _4392 == _1730;
    assign _4395 = ~ _4394;
    assign _4386 = ~ g_rx_push;
    assign _4383 = _2192 == _1504;
    assign _4384 = ~ _4383;
    assign _4380 = _1853 | _985;
    assign _4377 = ~ _2151;
    assign _4378 = _3509 & _4377;
    assign _4379 = _4378 & _1857;
    assign _4381 = _4379 & _4380;
    assign _4385 = _4381 & _4384;
    assign _4387 = _4385 & _4386;
    assign _4336 = _4333 ? _4335 : _911;
    assign _4375 = _4372 & _4336;
    assign _4376 = _4374 | _4375;
    assign _4388 = _4376 | _4387;
    assign _4389 = _4388 | _126;
    assign _4396 = _4389 & _4395;
    assign _4399 = _4396 ? _4398 : _4392;
    assign _4401 = _4329 ? _1732 : _4399;
    assign _81 = _4401;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4392 <= _1732;
        else
            _4392 <= _81;
    end
    assign _4444 = _4438 + _3467;
    assign _4440 = _4438 == _1730;
    assign _4441 = ~ _4440;
    assign _4434 = _4431 & _911;
    assign _4435 = _4433 | _4434;
    assign _4442 = _4435 & _4441;
    assign _4445 = _4442 ? _4444 : _4438;
    assign _4447 = _4329 ? _1732 : _4445;
    assign _82 = _4447;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4438 <= _1732;
        else
            _4438 <= _82;
    end
    assign _4457 = _4451 + _3467;
    assign _4453 = _4451 == _1730;
    assign _4454 = ~ _4453;
    assign _4455 = _4448 & _4454;
    assign _4458 = _4455 ? _4457 : _4451;
    assign _4460 = _4329 ? _1732 : _4458;
    assign _83 = _4460;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4451 <= _1732;
        else
            _4451 <= _83;
    end
    assign _4493 = _4487 + _3467;
    assign _4489 = _4487 == _1730;
    assign _4490 = ~ _4489;
    assign _4484 = _4480 | _4483;
    assign _4491 = _4484 & _4490;
    assign _4494 = _4491 ? _4493 : _4487;
    assign _4474 = _1707[5:5];
    assign _4473 = _4471 == _2741;
    assign _4475 = _4473 ? _4474 : _1496;
    assign _4476 = _4469 ? _4475 : _1496;
    assign _84 = _4476;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4329 <= _1496;
        else
            _4329 <= _84;
    end
    assign _4496 = _4329 ? _1732 : _4494;
    assign _85 = _4496;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4487 <= _1732;
        else
            _4487 <= _85;
    end
    assign _4497 = { _4487,
                     _4451,
                     _4438,
                     _4392,
                     _4353 };
    assign _86 = _4497;
    assign _8600 = _86[7:0];
    assign _8599 = _1788[3:0];
    always @* begin
        case (_8599)
        0:
            _8617 = _8600;
        1:
            _8617 = _8601;
        2:
            _8617 = _8602;
        3:
            _8617 = _8603;
        4:
            _8617 = _8604;
        5:
            _8617 = _8605;
        6:
            _8617 = _8608;
        7:
            _8617 = _8609;
        8:
            _8617 = _8612;
        9:
            _8617 = _78;
        10:
            _8617 = _8613;
        11:
            _8617 = _8614;
        12:
            _8617 = _8616;
        13:
            _8617 = _468;
        14:
            _8617 = _448;
        default:
            _8617 = _76;
        endcase
    end
    assign _8596 = { _3119,
                     _1000 };
    assign _87 = _1834;
    assign _8594 = { gnd,
                     _87 };
    assign _8593 = { _1504,
                     _3049 };
    assign _8590 = _3037[4:0];
    assign _8588 = _3037[5:5];
    assign _8591 = { _8588,
                     _3594,
                     _8590 };
    assign _8587 = 8'b01000000;
    assign _8586 = 8'b00100000;
    assign _8585 = 8'b00100100;
    assign _4528 = _2176 & _4527;
    assign _4533 = _4528 & _4532;
    assign _4517 = _2585 & _4516;
    assign _4522 = _4517 & _4521;
    assign _4534 = _4522 | _4533;
    assign _4510 = f_act_en & _4509;
    assign _4511 = _4510 & f_tx_empty;
    assign _4535 = _4511 | _4534;
    assign _4540 = _4535 ? _3665 : _4538;
    assign _4542 = _3616 ? _1496 : _4540;
    assign _88 = _4542;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4538 <= _1496;
        else
            _4538 <= _88;
    end
    assign _89 = _4538;
    assign _4543 = f_act_en & _4509;
    assign _4559 = _4543 & _4558;
    assign _4564 = _4559 ? _3665 : _4562;
    assign _4566 = _3616 ? _1496 : _4564;
    assign _90 = _4566;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4562 <= _1496;
        else
            _4562 <= _90;
    end
    assign _91 = _4562;
    assign _92 = f_sweeping;
    assign _93 = f_image_valid;
    assign _8583 = { _93,
                     _92,
                     _91,
                     _89,
                     _2741 };
    assign _4575 = _1788[3:0];
    assign _4577 = _4575 == _2731;
    assign _4578 = _4577 ? _1707 : _2852;
    assign _4579 = _4574 ? _4578 : _2852;
    assign _94 = _4579;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2852 <= _1732;
        else
            _2852 <= _94;
    end
    assign _4580 = _1788[3:0];
    assign _4582 = _4580 == _2736;
    assign _4583 = _4582 ? _1707 : _2855;
    assign _4584 = _4574 ? _4583 : _2855;
    assign _95 = _4584;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2855 <= _1732;
        else
            _2855 <= _95;
    end
    assign _4585 = _1788[3:0];
    assign _4587 = _4585 == _2741;
    assign _4588 = _4587 ? _1707 : _2858;
    assign _4589 = _4574 ? _4588 : _2858;
    assign _96 = _4589;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2858 <= _1732;
        else
            _2858 <= _96;
    end
    assign _8581 = _1788[3:0];
    always @* begin
        case (_8581)
        0:
            _8597 = _2858;
        1:
            _8597 = _2855;
        2:
            _8597 = _2852;
        3:
            _8597 = _8583;
        4:
            _8597 = _3468;
        5:
            _8597 = _8585;
        6:
            _8597 = _8586;
        7:
            _8597 = _8587;
        8:
            _8597 = _8245;
        9:
            _8597 = _8253;
        10:
            _8597 = _8261;
        11:
            _8597 = _8269;
        12:
            _8597 = _8591;
        13:
            _8597 = _8593;
        14:
            _8597 = _8594;
        default:
            _8597 = _8596;
        endcase
    end
    assign _8579 = _99[15:8];
    assign _4625 = _4623 ? _3339 : _4596;
    assign _4595 = f_lane0_out ? _3357 : _3345;
    assign _4596 = _3545 ? _4595 : _4592;
    assign _4626 = _2489 ? _4625 : _4596;
    assign _4628 = _2551 ? _1504 : _4626;
    assign _4630 = _3550 ? _1504 : _4628;
    assign _97 = _4630;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4592 <= _1504;
        else
            _4592 <= _97;
    end
    assign _4673 = { _971,
                     _974,
                     _977,
                     _980,
                     gnd,
                     _4592 };
    assign _4666 = _4664 ? _3339 : _4637;
    assign _4636 = f_lane1_out ? _3357 : _3345;
    assign _4637 = _3504 ? _4636 : _4633;
    assign _4667 = _2080 ? _4666 : _4637;
    assign _4669 = _2142 ? _1504 : _4667;
    assign _4671 = _3509 ? _1504 : _4669;
    assign _98 = _4671;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4633 <= _1504;
        else
            _4633 <= _98;
    end
    assign _4672 = { _985,
                     _988,
                     _1007,
                     _1014,
                     gnd,
                     _4633 };
    assign _4674 = { _4672,
                     _4673 };
    assign _99 = _4674;
    assign _8578 = _99[7:0];
    assign _8577 = _4680[23:16];
    assign _8576 = _4680[15:8];
    assign _4691 = _102[31:8];
    assign _4687 = _1788[3:0];
    assign _4689 = _4687 == _2701;
    assign _4685 = _1691 == _1504;
    assign _4683 = _1683 & _1688;
    assign _4686 = _4683 & _4685;
    assign _4690 = _4686 & _4689;
    assign _4692 = _4690 ? _4691 : _4680;
    assign _4693 = _4682 ? _4692 : _4680;
    assign _4694 = _4677 ? _4693 : _4680;
    assign _100 = _4694;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4680 <= _473;
        else
            _4680 <= _100;
    end
    assign _8575 = _4680[7:0];
    assign _4695 = 32'b00000000000000000000000000000001;
    assign _4696 = ts_reg + _4695;
    assign _101 = _4696;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            ts_reg <= _1696;
        else
            ts_reg <= _101;
    end
    assign _102 = ts_reg;
    assign _8574 = _102[7:0];
    assign _103 = _1649;
    assign _8573 = { _3594,
                     _103 };
    assign _4775 = _4771 ? _4763 : _4774;
    assign _4777 = _3616 ? _1504 : _4775;
    assign _104 = _4777;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4774 <= _1504;
        else
            _4774 <= _104;
    end
    assign _105 = _4774;
    assign _4770 = ~ _4769;
    assign _4760 = _4702 ? _3339 : _3345;
    assign _4757 = _4729 ? _3351 : _3357;
    assign _4761 = _4721 ? _4760 : _4757;
    assign _4753 = _4741 ? _3363 : _3369;
    assign _4754 = _4746 ? _4753 : _3375;
    assign _4762 = _4737 ? _4761 : _4754;
    assign _4745 = _4744 & _4333;
    assign _4738 = _2218 | _1760;
    assign _4739 = _4738 | _4710;
    assign _4740 = _4739 | _1824;
    assign _4741 = f_sweeping & _4740;
    assign _4746 = _4741 | _4745;
    assign _4747 = _4746 | _1840;
    assign _4731 = _3403 & _1639;
    assign _4732 = ~ _4731;
    assign _4730 = f_image_valid & _3401;
    assign _4733 = _4730 & _4732;
    assign _4734 = ~ _4733;
    assign _4735 = _3386 & _4734;
    assign _4727 = _4724[1:1];
    assign _4728 = _4727 & _2784;
    assign _4785 = _1788[5:5];
    assign _4787 = _4785 == _1496;
    assign _4789 = _4787 ? _1723 : _3594;
    assign _4782 = _1788[5:5];
    assign _4784 = _4782 == _3665;
    assign _4791 = _4784 ? _1724 : _4789;
    assign _4792 = _4780 ? _4791 : _3594;
    assign _106 = _4792;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4724 <= _3594;
        else
            _4724 <= _106;
    end
    assign _4725 = _4724[0:0];
    assign _4726 = _4725 & _2758;
    assign _4729 = _4726 | _4728;
    assign _4736 = _4729 | _4735;
    assign _107 = _471;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tw_v <= _1496;
        else
            f_tw_v <= _107;
    end
    assign _4718 = _1760 | _4710;
    assign _4719 = _4718 & f_tw_v;
    assign _108 = _1645;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1716 <= _1496;
        else
            _1716 <= _108;
    end
    assign _4715 = _1645 | _1716;
    assign _4714 = _1760 & _428;
    assign _4716 = _4714 & _4715;
    assign _4712 = ~ _428;
    assign _4709 = _1691 == _3345;
    assign _4704 = _1675 == _1504;
    assign _4705 = _4677 & _4704;
    assign _4706 = _4705 & _1683;
    assign _4707 = _4706 & _1688;
    assign _4710 = _4707 & _4709;
    assign _1789 = _1788[1:0];
    assign _1791 = _1789 == _3627;
    assign _4795 = _1791 ? _3665 : _1496;
    assign _1693 = _1691 == _3345;
    assign _1694 = _1690 & _1693;
    assign _4796 = _1694 ? _4795 : _1496;
    assign _109 = _4796;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1760 <= _1496;
        else
            _1760 <= _109;
    end
    assign _4711 = _1760 | _4710;
    assign _4713 = _4711 & _4712;
    assign _4717 = _4713 | _4716;
    assign _4720 = _4717 | _4719;
    assign _4701 = ~ _428;
    assign _4700 = _2218 | _4699;
    assign _4702 = _4700 & _4701;
    assign _4721 = _4702 | _4720;
    assign _4737 = _4721 | _4736;
    assign _4748 = _4737 | _4747;
    assign _4763 = _4748 ? _4762 : _1504;
    assign _4765 = _4763 == _1504;
    assign _4766 = ~ _4765;
    assign _4771 = _4766 & _4770;
    assign _4803 = _4771 ? _3665 : _4769;
    assign _4799 = _1707[3:3];
    assign _4798 = _4471 == _2741;
    assign _4800 = _4798 ? _4799 : _1496;
    assign _4801 = _4469 ? _4800 : _1496;
    assign _110 = _4801;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3616 <= _1496;
        else
            _3616 <= _110;
    end
    assign _4805 = _3616 ? _1496 : _4803;
    assign _111 = _4805;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4769 <= _1496;
        else
            _4769 <= _111;
    end
    assign _112 = _4769;
    assign _113 = f_tx_empty;
    assign _4482 = ~ _469;
    assign _4807 = _1782 + _3467;
    assign _4808 = _471 ? _4807 : _1782;
    assign _4810 = _3406 ? _1732 : _4808;
    assign _114 = _4810;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1782 <= _1732;
        else
            _1782 <= _114;
    end
    assign _4817 = _1782 == _1730;
    assign _4819 = _4817 ? _3665 : tr_full;
    assign _469 = _468[6:6];
    assign _465 = ~ tr_full;
    assign _470 = _465 | _469;
    assign _458 = 24'b111111111111111111111111;
    assign _4813 = 24'b000000000000000000000001;
    assign _4812 = f_tr_gap + _4813;
    assign _4814 = _461 ? _4813 : _4812;
    assign _4815 = _430 ? _4814 : f_tr_gap;
    assign _115 = _4815;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tr_gap <= _473;
        else
            f_tr_gap <= _115;
    end
    assign _459 = f_tr_gap == _458;
    assign _454 = f_tr_first | _453;
    assign _460 = _454 | _459;
    assign _461 = _430 & _460;
    assign _471 = _461 & _470;
    assign _4820 = _471 ? _4819 : tr_full;
    assign _4822 = _3406 ? _1496 : _4820;
    assign _116 = _4822;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            tr_full <= _1496;
        else
            tr_full <= _116;
    end
    assign _4831 = _1788[3:0];
    assign _4833 = _4831 == _2671;
    assign _4828 = _1788[4:4];
    assign _4829 = ~ _4828;
    assign _4826 = _1788[5:5];
    assign _4824 = _1691 == _1504;
    assign _4825 = _1690 & _4824;
    assign _4827 = _4825 & _4826;
    assign _4830 = _4827 & _4829;
    assign _4834 = _4830 & _4833;
    assign _4835 = _4834 ? _1707 : _448;
    assign _117 = _4835;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _448 <= _1730;
        else
            _448 <= _117;
    end
    assign _449 = f_chg_now & _448;
    assign _451 = _449 == _1732;
    assign _452 = ~ _451;
    assign _4837 = _430 ? _1496 : f_tr_first;
    assign _4839 = _3406 ? _3665 : _4837;
    assign _118 = _4839;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tr_first <= _1496;
        else
            f_tr_first <= _118;
    end
    assign _434 = ~ f_tr_first;
    assign _429 = ~ _428;
    assign _430 = f_tr_on & _429;
    assign _435 = _430 & _434;
    assign _453 = _435 & _452;
    assign _4481 = _453 & tr_full;
    assign _4483 = _4481 & _4482;
    assign _119 = _1650;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1653 <= _1732;
        else
            _1653 <= _119;
    end
    assign _1650 = { _1649,
                     f_winner };
    assign _4478 = _1650 == _1653;
    assign _4479 = ~ _4478;
    assign _4840 = ~ _1645;
    assign _4841 = _1642 & _4840;
    assign _120 = _4841;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1645 <= _1496;
        else
            _1645 <= _120;
    end
    assign _4842 = _3406 ? _3403 : f_tr_on;
    assign _121 = _4842;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tr_on <= _1496;
        else
            f_tr_on <= _121;
    end
    assign _1641 = ~ f_tr_on;
    assign _1640 = _1635 & _1639;
    assign _1642 = _1640 & _1641;
    assign _4477 = _1642 & _1645;
    assign _4480 = _4477 & _4479;
    assign _4843 = _4480 | _4483;
    assign _4845 = _4843 ? _3665 : _3027;
    assign _4847 = _3406 ? _1496 : _4845;
    assign _122 = _4847;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3027 <= _1496;
        else
            _3027 <= _122;
    end
    assign _123 = _3027;
    assign _4448 = _243 & _3311;
    assign _4852 = _4448 ? _3665 : _4850;
    assign _4854 = _3406 ? _1496 : _4852;
    assign _124 = _4854;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4850 <= _1496;
        else
            _4850 <= _124;
    end
    assign _125 = _4850;
    assign _4855 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4855;
    assign _126 = f_pkt_drop1;
    assign _4857 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4857;
    assign _127 = f_pkt_drop0;
    assign _4864 = _127 | _126;
    assign _4862 = _354 & _4335;
    assign _4432 = ~ _4431;
    assign _4425 = f_eng_wait & f_eng_push;
    assign _4433 = _4425 & _4432;
    assign _4373 = ~ _4372;
    assign _4369 = _4365 & _4368;
    assign _4374 = _4369 & _4373;
    assign _4859 = _4374 | _4433;
    assign _128 = _4859;
    assign _4860 = f_rx_push & _911;
    assign _4861 = _4860 | _128;
    assign _4863 = _4861 | _4862;
    assign _4865 = _4863 | _4864;
    assign _4867 = _4865 ? _3665 : _3024;
    assign _4869 = _3406 ? _1496 : _4867;
    assign _129 = _4869;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3024 <= _1496;
        else
            _3024 <= _129;
    end
    assign _130 = _3024;
    assign _8571 = { _130,
                     _125,
                     _123,
                     _113,
                     _112,
                     _105 };
    assign _4871 = _4471 == _2721;
    assign _4872 = _4871 ? _1707 : _2845;
    assign _4873 = _4469 ? _4872 : _2845;
    assign _131 = _4873;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2845 <= _1732;
        else
            _2845 <= _131;
    end
    assign _8570 = { _3594,
                     _3398 };
    assign _8568 = { _3594,
                     _3393 };
    assign _132 = f_in_fetch;
    assign _133 = _4335;
    assign _134 = _3056;
    assign _8565 = ~ _134;
    assign _135 = _3111;
    assign _8564 = ~ _135;
    assign _2988 = _564[60:60];
    assign _2989 = f_in_eval & _2988;
    assign _136 = _2989;
    assign _4882 = _564[61:61];
    assign _4883 = f_entry_now & _4882;
    assign _4885 = _4883 ? _3665 : _3062;
    assign _4876 = _1707[2:2];
    assign _4875 = _4471 == _2741;
    assign _4877 = _4875 ? _4876 : _1496;
    assign _4878 = _4469 ? _4877 : _1496;
    assign _137 = _4878;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4881 <= _1496;
        else
            _4881 <= _137;
    end
    assign _4887 = _4881 ? _1496 : _4885;
    assign _4889 = _3406 ? _1496 : _4887;
    assign _138 = _4889;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3062 <= _1496;
        else
            _3062 <= _138;
    end
    assign _4906 = _140 + _2736;
    assign _4904 = _140 - _2736;
    assign _4907 = _3313 ? _4906 : _4904;
    assign _3323 = ~ _3056;
    assign _4895 = _1788[2:0];
    assign _4897 = _4895 == _3363;
    assign _4893 = _1691 == _3351;
    assign _4894 = _4891 & _4893;
    assign _4898 = _4894 & _4897;
    assign _4901 = _4898 ? _3665 : _1496;
    assign _139 = _4901;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3322 <= _1496;
        else
            _3322 <= _139;
    end
    assign _3324 = _3322 & _3323;
    assign _3311 = _140 == _2701;
    assign _3312 = ~ _3311;
    assign _3313 = _243 & _3312;
    assign _4902 = _3313 ^ _3324;
    assign _4908 = _4902 ? _4907 : _140;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4911 <= _2741;
        else
            _4911 <= _4908;
    end
    assign _140 = _4911;
    assign _3056 = _140 == _2741;
    assign _3057 = ~ _3056;
    assign _4915 = _1707[4:0];
    assign _4912 = _1788[3:0];
    assign _4914 = _4912 == _2676;
    assign _4916 = _4914 ? _4915 : _3049;
    assign _4917 = _4574 ? _4916 : _3049;
    assign _141 = _4917;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3049 <= _3119;
        else
            _3049 <= _141;
    end
    assign _3050 = { gnd,
                     _3049 };
    assign _3051 = _3050 < _355;
    assign _3052 = ~ _3051;
    assign _3046 = _3037[5:5];
    assign _3053 = _3046 & _3052;
    assign _3036 = 6'b000000;
    assign _4922 = _1707[4:0];
    assign _4921 = _1707[7:7];
    assign _4923 = { _4921,
                     _4922 };
    assign _4918 = _1788[3:0];
    assign _4920 = _4918 == _2681;
    assign _4924 = _4920 ? _4923 : _3037;
    assign _4925 = _4574 ? _4924 : _3037;
    assign _142 = _4925;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3037 <= _3036;
        else
            _3037 <= _142;
    end
    assign _3038 = _3037[4:0];
    assign _3040 = _3038 == _3119;
    assign _3042 = _3040 ? _3125 : _3038;
    assign _3043 = { gnd,
                     _3042 };
    assign _3044 = f_rx_rc < _3043;
    assign _3045 = ~ _3044;
    assign _3054 = _3045 | _3053;
    assign _3058 = _3054 | _3057;
    assign _3059 = _3058 | _2993;
    assign _3063 = _3059 | _3062;
    assign _143 = _3063;
    assign _4930 = f_policy == _3627;
    assign _4932 = _4930 ? _3665 : _2993;
    assign _4928 = f_policy == _3594;
    assign _4934 = _4928 ? _3665 : _4932;
    assign _4935 = f_viol_now ? _4934 : _2993;
    assign _4936 = _1635 ? _2993 : _4935;
    assign _4926 = _426 == _1724;
    assign _4937 = _4926 ? _4936 : _2993;
    assign _4939 = _3406 ? _1496 : _4937;
    assign _144 = _4939;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2993 <= _1496;
        else
            _2993 <= _144;
    end
    assign _145 = _2993;
    assign _8494 = f_entry_now ? _1724 : _426;
    assign _8490 = _4955 ? _1723 : _426;
    assign _8481 = f_policy == _3627;
    assign _8483 = _8481 ? _3594 : _426;
    assign _8480 = f_policy == _1724;
    assign _8485 = _8480 ? _1723 : _8483;
    assign _8479 = f_policy == _3594;
    assign _8487 = _8479 ? _3594 : _8485;
    assign _8488 = f_viol_now ? _8487 : _426;
    assign _1630 = f_chgmask3 & f_multi_eff;
    assign _1632 = _1630 == _1732;
    assign _1623 = _1578 == _1493;
    assign _1618 = 16'b0000000000000000;
    assign _1619 = _1578 == _1618;
    assign _1620 = _1619 & _1600;
    assign _1617 = _1544 == _1574;
    assign _1621 = _1617 | _1620;
    assign _1624 = _1543 ? _1623 : _1621;
    assign _1614 = _1057[3:0];
    assign _1616 = _1614 == _2741;
    assign _1625 = _1616 | _1624;
    assign _1612 = _1578 == _1493;
    assign _1608 = _1578 == _1618;
    assign _1609 = _1608 & _1600;
    assign _1606 = _1544 == _1574;
    assign _1610 = _1606 | _1609;
    assign _1613 = _1543 ? _1612 : _1610;
    assign _1604 = _1560 == _1493;
    assign _1599 = { _1511,
                     f_adjage3 };
    assign _1600 = _1541 < _1599;
    assign _1597 = _1560 == _1618;
    assign _1601 = _1597 & _1600;
    assign _1595 = _1544 == _1557;
    assign _1602 = _1595 | _1601;
    assign _1605 = _1543 ? _1604 : _1602;
    assign _1594 = _1099[104:103];
    always @* begin
        case (_1594)
        0:
            _1626 = vdd;
        1:
            _1626 = _1605;
        2:
            _1626 = _1613;
        default:
            _1626 = _1625;
        endcase
    end
    assign _1593 = ~ _1030;
    assign _1627 = _1593 | _1626;
    assign _1586 = _1099[62:62];
    assign _1585 = _1583 == _2741;
    assign _1587 = _1585 & _1586;
    assign _1588 = _1587 & f_tx_last;
    assign _1589 = ~ _1588;
    assign _1583 = _1099[61:58];
    always @* begin
        case (_1583)
        0:
            _1590 = _1589;
        1:
            _1590 = _899;
        2:
            _1590 = _903;
        3:
            _1590 = _907;
        4:
            _1590 = f_tx_empty;
        5:
            _1590 = _911;
        6:
            _1590 = f_flag6;
        7:
            _1590 = f_match_a;
        8:
            _1590 = _971;
        9:
            _1590 = _974;
        10:
            _1590 = _977;
        11:
            _1590 = _980;
        12:
            _1590 = _985;
        13:
            _1590 = f_flag13;
        14:
            _1590 = _1011;
        default:
            _1590 = f_flag15;
        endcase
    end
    assign _1591 = _1590 ^ _1586;
    assign _1578 = _1099[57:42];
    assign _1580 = _1578 == _1493;
    assign _1573 = 17'b00000000000000000;
    assign _1568 = _389[73:58];
    assign _1567 = _482[73:58];
    assign _1565 = f_beat == _3357;
    assign _1566 = f_in_fetch & _1565;
    assign _1569 = _1566 ? _1568 : _1567;
    assign _1570 = { gnd,
                     _1569 };
    assign _1571 = _1570 + _1553;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1574 <= _1573;
        else
            _1574 <= _1571;
    end
    assign _1575 = _1574 < _1544;
    assign _1576 = ~ _1575;
    assign _1560 = _1099[41:26];
    assign _1562 = _1560 == _1618;
    assign _1552 = 14'b00000000000000;
    assign _1553 = { _1552,
                     _1480 };
    assign _1549 = _389[57:42];
    assign _1548 = _482[57:42];
    assign _1546 = f_beat == _3357;
    assign _1547 = f_in_fetch & _1546;
    assign _1550 = _1547 ? _1549 : _1548;
    assign _1551 = { gnd,
                     _1550 };
    assign _1554 = _1551 + _1553;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1557 <= _1573;
        else
            _1557 <= _1554;
    end
    assign _1544 = { gnd,
                     _1541 };
    assign _1558 = _1544 < _1557;
    assign _1559 = ~ _1558;
    assign _1563 = _1559 | _1562;
    assign _1577 = _1563 & _1576;
    assign _1486 = _1099[25:24];
    always @* begin
        case (_1486)
        0:
            _1541 = f_clk0;
        1:
            _1541 = _526;
        2:
            _1541 = _529;
        default:
            _1541 = _529;
        endcase
    end
    assign _1543 = _1541 == _1493;
    assign _1581 = _1543 ? _1580 : _1577;
    assign _1535 = f_changed_all & f_chgmask3;
    assign _1537 = _1535 == _1732;
    assign _1538 = ~ _1537;
    assign _1534 = f_chgmask3 == _1732;
    assign _1539 = _1534 | _1538;
    assign _1528 = _1099[7:0];
    assign _1526 = _1099[15:8];
    assign _1527 = f_pins_s ^ _1526;
    assign _1529 = _1527 & _1528;
    assign _1531 = _1529 == _1732;
    assign _1532 = f_valid3 & _1531;
    assign _1540 = _1532 & _1539;
    assign _1582 = _1540 & _1581;
    assign _1592 = _1582 & _1591;
    assign _1628 = _1592 & _1627;
    assign _1629 = f_in_eval & _1628;
    assign _1633 = _1629 & _1632;
    assign f_fire3 = _1633 & _1114;
    assign _1079 = f_chgmask0 & f_multi_eff;
    assign _1081 = _1079 == _1732;
    assign _1067 = _880 == _1493;
    assign _1063 = _880 == _1618;
    assign _1064 = _1063 & _1041;
    assign _1061 = _534 == _876;
    assign _1065 = _1061 | _1064;
    assign _1068 = _532 ? _1067 : _1065;
    assign _1058 = _1057[3:0];
    assign _1060 = _1058 == _2741;
    assign _1069 = _1060 | _1068;
    assign _1053 = _880 == _1493;
    assign _1049 = _880 == _1618;
    assign _1050 = _1049 & _1041;
    assign _1047 = _534 == _876;
    assign _1051 = _1047 | _1050;
    assign _1054 = _532 ? _1053 : _1051;
    assign _1045 = _862 == _1493;
    assign _1040 = { _1511,
                     f_adjage0 };
    assign _1041 = _530 < _1040;
    assign _1035 = _862 == _1618;
    assign _1042 = _1035 & _1041;
    assign _1033 = _534 == _859;
    assign _1043 = _1033 | _1042;
    assign _1046 = _532 ? _1045 : _1043;
    assign _1032 = _493[104:103];
    always @* begin
        case (_1032)
        0:
            _1070 = vdd;
        1:
            _1070 = _1046;
        2:
            _1070 = _1054;
        default:
            _1070 = _1069;
        endcase
    end
    assign _1031 = ~ _1030;
    assign _1071 = _1031 | _1070;
    assign _888 = _493[62:62];
    assign _887 = _885 == _2741;
    assign _889 = _887 & _888;
    assign _893 = _889 & f_tx_last;
    assign _894 = ~ _893;
    assign _885 = _493[61:58];
    always @* begin
        case (_885)
        0:
            _1023 = _894;
        1:
            _1023 = _899;
        2:
            _1023 = _903;
        3:
            _1023 = _907;
        4:
            _1023 = f_tx_empty;
        5:
            _1023 = _911;
        6:
            _1023 = f_flag6;
        7:
            _1023 = f_match_a;
        8:
            _1023 = _971;
        9:
            _1023 = _974;
        10:
            _1023 = _977;
        11:
            _1023 = _980;
        12:
            _1023 = _985;
        13:
            _1023 = f_flag13;
        14:
            _1023 = _1011;
        default:
            _1023 = f_flag15;
        endcase
    end
    assign _1024 = _1023 ^ _888;
    assign _880 = _493[57:42];
    assign _882 = _880 == _1493;
    assign _870 = _389[121:106];
    assign _869 = _491[121:106];
    assign _867 = f_beat == _3339;
    assign _868 = f_in_fetch & _867;
    assign _871 = _868 ? _870 : _869;
    assign _872 = { gnd,
                    _871 };
    assign _873 = _872 + _855;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _876 <= _1573;
        else
            _876 <= _873;
    end
    assign _877 = _876 < _534;
    assign _878 = ~ _877;
    assign _862 = _493[41:26];
    assign _864 = _862 == _1618;
    assign _855 = { _1552,
                    _854 };
    assign _544 = _389[105:90];
    assign _543 = _491[105:90];
    assign _541 = f_beat == _3339;
    assign _542 = f_in_fetch & _541;
    assign _545 = _542 ? _544 : _543;
    assign _546 = { gnd,
                    _545 };
    assign _856 = _546 + _855;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _859 <= _1573;
        else
            _859 <= _856;
    end
    assign _534 = { gnd,
                    _530 };
    assign _860 = _534 < _859;
    assign _861 = ~ _860;
    assign _865 = _861 | _864;
    assign _879 = _865 & _878;
    assign _520 = _493[25:24];
    always @* begin
        case (_520)
        0:
            _530 = f_clk0;
        1:
            _530 = _526;
        2:
            _530 = _529;
        default:
            _530 = _529;
        endcase
    end
    assign _532 = _530 == _1493;
    assign _883 = _532 ? _882 : _879;
    assign _514 = f_changed_all & f_chgmask0;
    assign _516 = _514 == _1732;
    assign _517 = ~ _516;
    assign _504 = f_chgmask0 == _1732;
    assign _518 = _504 | _517;
    assign _497 = _493[7:0];
    assign _495 = _493[15:8];
    assign _496 = f_pins_s ^ _495;
    assign _498 = _496 & _497;
    assign _500 = _498 == _1732;
    assign _8200 = f_beat + _3339;
    assign _4956 = _4955 ? _4953 : _1649;
    assign _4943 = _3406 ? _3398 : _4942;
    assign _146 = _4943;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4942 <= _3036;
        else
            _4942 <= _146;
    end
    assign _4946 = f_policy == _1724;
    assign _4947 = _4946 ? _4942 : _1649;
    assign _4948 = f_viol_now ? _4947 : _1649;
    assign _4957 = _1635 ? _4956 : _4948;
    assign _4944 = _426 == _1724;
    assign _4958 = _4944 ? _4957 : _1649;
    assign _4959 = _3406 ? _3393 : _4958;
    assign _147 = _4959;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1649 <= _3036;
        else
            _1649 <= _147;
    end
    assign _4952 = _1099[110:105];
    assign _4951 = _1093[110:105];
    assign _4950 = _1087[110:105];
    assign _4949 = _493[110:105];
    always @* begin
        case (f_winner)
        0:
            _4953 = _4949;
        1:
            _4953 = _4950;
        2:
            _4953 = _4951;
        default:
            _4953 = _4952;
        endcase
    end
    assign _4954 = _4953 == _1649;
    assign _4955 = ~ _4954;
    assign _8196 = _4955 ? _1504 : f_beat;
    assign _8191 = f_policy == _1724;
    assign _8193 = _8191 ? _1504 : f_beat;
    assign _3011 = f_changed_all & f_watch;
    assign _3013 = _3011 == _1732;
    assign _3014 = ~ _3013;
    assign _3009 = ~ _1635;
    assign _3010 = f_in_eval & _3009;
    assign f_unexp_now = _3010 & _3014;
    assign _4963 = ~ f_amb_now;
    assign _4964 = _3008 & _4963;
    assign _4966 = _4964 ? _3665 : _4962;
    assign _4967 = _1635 ? _4962 : _4966;
    assign _4962 = f_act_en ? _1496 : _3006;
    assign _4960 = _426 == _1724;
    assign _4968 = _4960 ? _4967 : _4962;
    assign _148 = _4968;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3006 <= _1496;
        else
            _3006 <= _148;
    end
    assign _3007 = ~ _3006;
    assign _8185 = { _1511,
                     _8059 };
    assign _8181 = f_pre_fix & f_tick;
    assign _8180 = 15'b000000000000000;
    assign _8182 = { _8180,
                     _8181 };
    assign _8177 = 16'b0000000000000001;
    assign _8178 = f_clk0 + _8177;
    assign _8174 = f_clk0 == _1493;
    assign _8175 = ~ _8174;
    assign _8176 = f_tick & _8175;
    assign _8179 = _8176 ? _8178 : f_clk0;
    assign _8171 = f_ent_rst[0:0];
    assign _8172 = f_pre_fix & _8171;
    assign _8183 = _8172 ? _8182 : _8179;
    assign _8036 = _564[26:24];
    assign _8034 = _1099[93:91];
    assign _8033 = _1093[93:91];
    assign _8032 = _1087[93:91];
    assign _8031 = _493[93:91];
    assign _1425 = f_chgmask2 & f_multi_eff;
    assign _1427 = _1425 == _1732;
    assign _1418 = _1370 == _1493;
    assign _1414 = _1370 == _1618;
    assign _1415 = _1414 & _1395;
    assign _1412 = _1292 == _1366;
    assign _1416 = _1412 | _1415;
    assign _1419 = _1291 ? _1418 : _1416;
    assign _1409 = _1057[3:0];
    assign _1411 = _1409 == _2741;
    assign _1420 = _1411 | _1419;
    assign _1407 = _1370 == _1493;
    assign _1403 = _1370 == _1618;
    assign _1404 = _1403 & _1395;
    assign _1401 = _1292 == _1366;
    assign _1405 = _1401 | _1404;
    assign _1408 = _1291 ? _1407 : _1405;
    assign _1399 = _1352 == _1493;
    assign _1394 = { _1511,
                     f_adjage2 };
    assign _1395 = _1289 < _1394;
    assign _1389 = _1352 == _1618;
    assign _1396 = _1389 & _1395;
    assign _1387 = _1292 == _1349;
    assign _1397 = _1387 | _1396;
    assign _1400 = _1291 ? _1399 : _1397;
    assign _1386 = _1093[104:103];
    always @* begin
        case (_1386)
        0:
            _1421 = vdd;
        1:
            _1421 = _1400;
        2:
            _1421 = _1408;
        default:
            _1421 = _1420;
        endcase
    end
    assign _1385 = ~ _1030;
    assign _1422 = _1385 | _1421;
    assign _1378 = _1093[62:62];
    assign _1377 = _1375 == _2741;
    assign _1379 = _1377 & _1378;
    assign _1380 = _1379 & f_tx_last;
    assign _1381 = ~ _1380;
    assign _1375 = _1093[61:58];
    always @* begin
        case (_1375)
        0:
            _1382 = _1381;
        1:
            _1382 = _899;
        2:
            _1382 = _903;
        3:
            _1382 = _907;
        4:
            _1382 = f_tx_empty;
        5:
            _1382 = _911;
        6:
            _1382 = f_flag6;
        7:
            _1382 = f_match_a;
        8:
            _1382 = _971;
        9:
            _1382 = _974;
        10:
            _1382 = _977;
        11:
            _1382 = _980;
        12:
            _1382 = _985;
        13:
            _1382 = f_flag13;
        14:
            _1382 = _1011;
        default:
            _1382 = f_flag15;
        endcase
    end
    assign _1383 = _1382 ^ _1378;
    assign _1370 = _1093[57:42];
    assign _1372 = _1370 == _1493;
    assign _1360 = _389[89:74];
    assign _1359 = _485[89:74];
    assign _1357 = f_beat == _3351;
    assign _1358 = f_in_fetch & _1357;
    assign _1361 = _1358 ? _1360 : _1359;
    assign _1362 = { gnd,
                     _1361 };
    assign _1363 = _1362 + _1345;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1366 <= _1573;
        else
            _1366 <= _1363;
    end
    assign _1367 = _1366 < _1292;
    assign _1368 = ~ _1367;
    assign _1352 = _1093[41:26];
    assign _1354 = _1352 == _1618;
    assign _1345 = { _1552,
                     _1344 };
    assign _1297 = _389[73:58];
    assign _1296 = _485[73:58];
    assign _1294 = f_beat == _3351;
    assign _1295 = f_in_fetch & _1294;
    assign _1298 = _1295 ? _1297 : _1296;
    assign _1299 = { gnd,
                     _1298 };
    assign _1346 = _1299 + _1345;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1349 <= _1573;
        else
            _1349 <= _1346;
    end
    assign _1292 = { gnd,
                     _1289 };
    assign _1350 = _1292 < _1349;
    assign _1351 = ~ _1350;
    assign _1355 = _1351 | _1354;
    assign _1369 = _1355 & _1368;
    assign _1288 = _1093[25:24];
    always @* begin
        case (_1288)
        0:
            _1289 = f_clk0;
        1:
            _1289 = _526;
        2:
            _1289 = _529;
        default:
            _1289 = _529;
        endcase
    end
    assign _1291 = _1289 == _1493;
    assign _1373 = _1291 ? _1372 : _1369;
    assign _1282 = f_changed_all & f_chgmask2;
    assign _1284 = _1282 == _1732;
    assign _1285 = ~ _1284;
    assign _1281 = f_chgmask2 == _1732;
    assign _1286 = _1281 | _1285;
    assign _1275 = _1093[7:0];
    assign _1273 = _1093[15:8];
    assign _1274 = f_pins_s ^ _1273;
    assign _1276 = _1274 & _1275;
    assign _1278 = _1276 == _1732;
    assign _1279 = f_valid2 & _1278;
    assign _1287 = _1279 & _1286;
    assign _1374 = _1287 & _1373;
    assign _1384 = _1374 & _1383;
    assign _1423 = _1384 & _1422;
    assign _1424 = f_in_eval & _1423;
    assign _1428 = _1424 & _1427;
    assign f_fire2 = _1428 & _1114;
    assign _1432 = f_fire2 ? _1724 : _3627;
    assign f_policy = _564[59:58];
    assign _1113 = f_policy == _1723;
    assign f_valid3 = _1099[111:111];
    assign _1103 = f_valid3 ? f_chgmask3 : _1732;
    assign f_valid2 = _1093[111:111];
    assign _1097 = f_valid2 ? f_chgmask2 : _1732;
    assign _1091 = f_valid1 ? f_chgmask1 : _1732;
    assign _1085 = f_valid0 ? f_chgmask0 : _1732;
    assign _1086 = f_watch | _1085;
    assign _1092 = _1086 | _1091;
    assign _1098 = _1092 | _1097;
    assign f_relevant = _1098 | _1103;
    assign _1105 = f_multi_eff & f_relevant;
    assign _1107 = _1105 == _1732;
    assign _1108 = ~ _1107;
    assign f_amb_now = f_in_eval & _1108;
    assign _1110 = ~ f_amb_now;
    assign _1114 = _1110 | _1113;
    assign _1077 = f_changed & f_chg_now;
    assign _4973 = f_changed & f_chg_now;
    assign _4974 = _1076 | _4973;
    assign _4970 = _426 == _1724;
    assign _4972 = _4970 ? _1732 : _1076;
    assign _4969 = _426 == _1723;
    assign _4975 = _4969 ? _4974 : _4972;
    assign _4977 = _3406 ? _1732 : _4975;
    assign _149 = _4977;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1076 <= _1732;
        else
            _1076 <= _149;
    end
    assign f_multi_eff = _1076 | _1077;
    assign _1268 = f_chgmask1 & f_multi_eff;
    assign _1270 = _1268 == _1732;
    assign _1261 = _1213 == _1493;
    assign _1257 = _1213 == _1618;
    assign _1258 = _1257 & _1238;
    assign _1255 = _1135 == _1209;
    assign _1259 = _1255 | _1258;
    assign _1262 = _1134 ? _1261 : _1259;
    assign _1055 = 16'b1010110011100001;
    assign _4982 = _1057[10:10];
    assign _4981 = _1057[12:12];
    assign _4983 = _4981 ^ _4982;
    assign _4980 = _1057[13:13];
    assign _4984 = _4980 ^ _4983;
    assign _4979 = _1057[15:15];
    assign _4985 = _4979 ^ _4984;
    assign _4978 = _1057[14:0];
    assign _4986 = { _4978,
                     _4985 };
    assign _150 = _4986;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1057 <= _1055;
        else
            _1057 <= _150;
    end
    assign _1252 = _1057[3:0];
    assign _1254 = _1252 == _2741;
    assign _1263 = _1254 | _1262;
    assign _1250 = _1213 == _1493;
    assign _1246 = _1213 == _1618;
    assign _1247 = _1246 & _1238;
    assign _1244 = _1135 == _1209;
    assign _1248 = _1244 | _1247;
    assign _1251 = _1134 ? _1250 : _1248;
    assign _1242 = _1195 == _1493;
    assign _1237 = { _1511,
                     f_adjage1 };
    assign _1238 = _1132 < _1237;
    assign _1232 = _1195 == _1618;
    assign _1239 = _1232 & _1238;
    assign _1230 = _1135 == _1192;
    assign _1240 = _1230 | _1239;
    assign _1243 = _1134 ? _1242 : _1240;
    assign _1229 = _1087[104:103];
    always @* begin
        case (_1229)
        0:
            _1264 = vdd;
        1:
            _1264 = _1243;
        2:
            _1264 = _1251;
        default:
            _1264 = _1263;
        endcase
    end
    assign _4987 = _1638[1:0];
    assign _4988 = _3406 ? _4987 : _1028;
    assign _151 = _4988;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1028 <= _3594;
        else
            _1028 <= _151;
    end
    assign _1030 = _1028 == _1724;
    assign _1228 = ~ _1030;
    assign _1265 = _1228 | _1264;
    assign _4993 = 6'b111101;
    assign _4992 = _1788[5:0];
    assign _4994 = _4992 == _4993;
    assign _4990 = _1691 == _1504;
    assign _4991 = _1690 & _4990;
    assign _4995 = _4991 & _4994;
    assign _4996 = _4995 ? _1707 : _1017;
    assign _152 = _4996;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1017 <= _1732;
        else
            _1017 <= _152;
    end
    assign _1018 = f_rx_sr ^ _1017;
    assign _1019 = _1018 & _962;
    assign _1021 = _1019 == _1732;
    assign _5000 = _4664 ? _3665 : _4998;
    assign _4998 = _3504 ? _3665 : _1014;
    assign _5001 = _2080 ? _5000 : _4998;
    assign _5003 = _2142 ? _1496 : _5001;
    assign _5005 = _3509 ? _1496 : _5003;
    assign _153 = _5005;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1014 <= _1496;
        else
            _1014 <= _153;
    end
    assign f_flag15 = _951 ? _1021 : _1014;
    assign _5509 = _5024[7:0];
    assign _5510 = _5509 == _5308;
    assign _5475 = _5024[7:0];
    assign _5476 = _5475 + _5308;
    assign _5477 = { _1732,
                     _5476 };
    assign _5471 = 16'b1010000000000001;
    assign _5469 = _5463[15:1];
    assign _5470 = { _1496,
                     _5469 };
    assign _5472 = _5470 ^ _5471;
    assign _5466 = _5463[15:1];
    assign _5467 = { _1496,
                     _5466 };
    assign _5459 = _5453[15:1];
    assign _5460 = { _1496,
                     _5459 };
    assign _5462 = _5460 ^ _5471;
    assign _5456 = _5453[15:1];
    assign _5457 = { _1496,
                     _5456 };
    assign _5449 = _5443[15:1];
    assign _5450 = { _1496,
                     _5449 };
    assign _5452 = _5450 ^ _5471;
    assign _5446 = _5443[15:1];
    assign _5447 = { _1496,
                     _5446 };
    assign _5439 = _5433[15:1];
    assign _5440 = { _1496,
                     _5439 };
    assign _5442 = _5440 ^ _5471;
    assign _5436 = _5433[15:1];
    assign _5437 = { _1496,
                     _5436 };
    assign _5429 = _5423[15:1];
    assign _5430 = { _1496,
                     _5429 };
    assign _5432 = _5430 ^ _5471;
    assign _5426 = _5423[15:1];
    assign _5427 = { _1496,
                     _5426 };
    assign _5419 = _5413[15:1];
    assign _5420 = { _1496,
                     _5419 };
    assign _5422 = _5420 ^ _5471;
    assign _5416 = _5413[15:1];
    assign _5417 = { _1496,
                     _5416 };
    assign _5409 = _5403[15:1];
    assign _5410 = { _1496,
                     _5409 };
    assign _5412 = _5410 ^ _5471;
    assign _5406 = _5403[15:1];
    assign _5407 = { _1496,
                     _5406 };
    assign _5399 = _5393[15:1];
    assign _5400 = { _1496,
                     _5399 };
    assign _5402 = _5400 ^ _5471;
    assign _5396 = _5393[15:1];
    assign _5397 = { _1496,
                     _5396 };
    assign _5392 = { _1732,
                     _5308 };
    assign _5393 = _5024 ^ _5392;
    assign _5394 = _5393[0:0];
    assign _5403 = _5394 ? _5402 : _5397;
    assign _5404 = _5403[0:0];
    assign _5413 = _5404 ? _5412 : _5407;
    assign _5414 = _5413[0:0];
    assign _5423 = _5414 ? _5422 : _5417;
    assign _5424 = _5423[0:0];
    assign _5433 = _5424 ? _5432 : _5427;
    assign _5434 = _5433[0:0];
    assign _5443 = _5434 ? _5442 : _5437;
    assign _5444 = _5443[0:0];
    assign _5453 = _5444 ? _5452 : _5447;
    assign _5454 = _5453[0:0];
    assign _5463 = _5454 ? _5462 : _5457;
    assign _5464 = _5463[0:0];
    assign _5473 = _5464 ? _5472 : _5467;
    assign _5387 = 8'b00000111;
    assign _5384 = _5379[6:0];
    assign _5386 = { _5384,
                     _1496 };
    assign _5388 = _5386 ^ _5387;
    assign _5381 = _5379[6:0];
    assign _5383 = { _5381,
                     _1496 };
    assign _5374 = _5369[6:0];
    assign _5376 = { _5374,
                     _1496 };
    assign _5378 = _5376 ^ _5387;
    assign _5371 = _5369[6:0];
    assign _5373 = { _5371,
                     _1496 };
    assign _5364 = _5359[6:0];
    assign _5366 = { _5364,
                     _1496 };
    assign _5368 = _5366 ^ _5387;
    assign _5361 = _5359[6:0];
    assign _5363 = { _5361,
                     _1496 };
    assign _5354 = _5349[6:0];
    assign _5356 = { _5354,
                     _1496 };
    assign _5358 = _5356 ^ _5387;
    assign _5351 = _5349[6:0];
    assign _5353 = { _5351,
                     _1496 };
    assign _5344 = _5339[6:0];
    assign _5346 = { _5344,
                     _1496 };
    assign _5348 = _5346 ^ _5387;
    assign _5341 = _5339[6:0];
    assign _5343 = { _5341,
                     _1496 };
    assign _5334 = _5329[6:0];
    assign _5336 = { _5334,
                     _1496 };
    assign _5338 = _5336 ^ _5387;
    assign _5331 = _5329[6:0];
    assign _5333 = { _5331,
                     _1496 };
    assign _5324 = _5319[6:0];
    assign _5326 = { _5324,
                     _1496 };
    assign _5328 = _5326 ^ _5387;
    assign _5321 = _5319[6:0];
    assign _5323 = { _5321,
                     _1496 };
    assign _5314 = _5309[6:0];
    assign _5316 = { _5314,
                     _1496 };
    assign _5318 = _5316 ^ _5387;
    assign _5311 = _5309[6:0];
    assign _5313 = { _5311,
                     _1496 };
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5307 <= _1732;
        else
            _5307 <= _5304;
    end
    assign _5027 = _1000[2:2];
    assign _5308 = _5027 ? _5307 : f_eng_d;
    assign _5026 = _5024[7:0];
    assign _5309 = _5026 ^ _5308;
    assign _5310 = _5309[7:7];
    assign _5319 = _5310 ? _5318 : _5313;
    assign _5320 = _5319[7:7];
    assign _5329 = _5320 ? _5328 : _5323;
    assign _5330 = _5329[7:7];
    assign _5339 = _5330 ? _5338 : _5333;
    assign _5340 = _5339[7:7];
    assign _5349 = _5340 ? _5348 : _5343;
    assign _5350 = _5349[7:7];
    assign _5359 = _5350 ? _5358 : _5353;
    assign _5360 = _5359[7:7];
    assign _5369 = _5360 ? _5368 : _5363;
    assign _5370 = _5369[7:7];
    assign _5379 = _5370 ? _5378 : _5373;
    assign _5380 = _5379[7:7];
    assign _5389 = _5380 ? _5388 : _5383;
    assign _5390 = { _1732,
                     _5389 };
    assign _5020 = _5006 == _1724;
    assign _5023 = _5020 ? _1493 : _1618;
    assign _5481 = _5006 == _3594;
    assign _5483 = _5481 ? _1618 : _5023;
    assign _5479 = _5015 ? _5478 : _4325;
    assign _5484 = _5009 ? _5483 : _5479;
    assign _154 = _5484;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4325 <= _1618;
        else
            _4325 <= _154;
    end
    assign _5500 = _5015 ? _1496 : _5018;
    assign _5496 = f_w_rx_pin[2:2];
    assign _5494 = f_w_rx_op == _3594;
    assign _5495 = _1635 & _5494;
    assign _5497 = _5495 & _5496;
    assign _5492 = _5491 | _244;
    assign _5498 = _5492 | _5497;
    assign _5502 = _5498 ? _3665 : _5500;
    assign _5504 = _5009 ? _1496 : _5502;
    assign _155 = _5504;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5018 <= _1496;
        else
            _5018 <= _155;
    end
    assign _5024 = _5018 ? _5023 : _4325;
    always @* begin
        case (_5006)
        0:
            _5478 = _5024;
        1:
            _5478 = _5390;
        2:
            _5478 = _5473;
        default:
            _5478 = _5477;
        endcase
    end
    assign _5508 = _5478 == _1618;
    assign _5506 = _5006 == _3627;
    assign _5511 = _5506 ? _5510 : _5508;
    assign _5011 = f_act_en & _4509;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5014 <= _1496;
        else
            _5014 <= _5011;
    end
    assign _5010 = _1000[2:2];
    assign _5015 = _5010 ? _5014 : f_eng_push;
    assign _5512 = _5015 ? _5511 : _1010;
    assign _5006 = _1000[1:0];
    assign _5008 = _5006 == _3594;
    assign _5009 = _3406 | _5008;
    assign _5514 = _5009 ? _1496 : _5512;
    assign _156 = _5514;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1010 <= _1496;
        else
            _1010 <= _156;
    end
    assign _5543 = _5541 ? _3665 : _1007;
    assign _5544 = _2094 ? _5543 : _1007;
    assign _5545 = _4664 ? _1007 : _5544;
    assign _5546 = _2080 ? _5545 : _1007;
    assign _5548 = _2142 ? _1496 : _5546;
    assign _5550 = _3509 ? _1496 : _5548;
    assign _157 = _5550;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1007 <= _1496;
        else
            _1007 <= _157;
    end
    assign _5554 = _1707[2:0];
    assign _5551 = _1788[3:0];
    assign _5553 = _5551 == _2665;
    assign _5555 = _5553 ? _5554 : _1000;
    assign _5556 = _4574 ? _5555 : _1000;
    assign _158 = _5556;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1000 <= _1504;
        else
            _1000 <= _158;
    end
    assign _1001 = _1000[1:0];
    assign _1003 = _1001 == _3594;
    assign _1004 = ~ _1003;
    assign _1011 = _1004 ? _1010 : _1007;
    assign _5557 = _4421 ? _5085 : f_prev_rx;
    assign _5559 = _3406 ? _1732 : _5557;
    assign _159 = _5559;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_prev_rx <= _1732;
        else
            f_prev_rx <= _159;
    end
    assign _992 = ~ f_prev_rx;
    assign _993 = f_rx_sr ^ _992;
    assign _994 = _993 & _962;
    assign _996 = _994 == _1732;
    assign _5605 = 32'b11000111000001001101110101111011;
    assign _5606 = g_crc == _5605;
    assign _5600 = g_crc[31:16];
    assign _5601 = _5600 ^ _5529;
    assign _5602 = _5601 & _5537;
    assign _5604 = _5602 == _1618;
    assign _5607 = _2143 ? _5606 : _5604;
    assign _5575 = _4655 == _5574;
    assign _5576 = ~ _5575;
    assign _5578 = _5568 ? _5577 : g_crc_bad;
    assign _5579 = _2094 ? _5578 : g_crc_bad;
    assign _5580 = _4664 ? g_crc_bad : _5579;
    assign _5581 = _2080 ? _5580 : g_crc_bad;
    assign _5583 = _2142 ? _1496 : _5581;
    assign _160 = _5583;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_crc_bad <= _1496;
        else
            g_crc_bad <= _160;
    end
    assign _5577 = g_crc_bad | _5576;
    assign _5594 = ~ _5577;
    assign _5592 = 6'b000001;
    assign _5593 = g_left_0 == _5592;
    assign _5595 = _5593 ? _5594 : _988;
    assign _5596 = _5568 ? _5595 : _988;
    assign _5597 = _2094 ? _5596 : _988;
    assign _5598 = _4664 ? _988 : _5597;
    assign _5599 = _2080 ? _5598 : _988;
    assign _5587 = ~ _3509;
    assign _5585 = ~ _2142;
    assign _5584 = g_rx_push & _5515;
    assign _5586 = _5584 & _5585;
    assign _5588 = _5586 & _5587;
    assign _161 = _5588;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_resid_chk <= _1496;
        else
            g_resid_chk <= _161;
    end
    assign _5608 = g_resid_chk ? _5607 : _5599;
    assign _5610 = _2142 ? _1496 : _5608;
    assign _5612 = _3509 ? _1496 : _5610;
    assign _162 = _5612;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _988 <= _1496;
        else
            _988 <= _162;
    end
    assign f_flag13 = _951 ? _996 : _988;
    assign _5616 = _4623 ? _3665 : _5614;
    assign _5614 = _3545 ? _3665 : _980;
    assign _5617 = _2489 ? _5616 : _5614;
    assign _5619 = _2551 ? _1496 : _5617;
    assign _5621 = _3550 ? _1496 : _5619;
    assign _163 = _5621;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _980 <= _1496;
        else
            _980 <= _163;
    end
    assign _5650 = _5648 ? _3665 : _977;
    assign _5651 = _2503 ? _5650 : _977;
    assign _5652 = _4623 ? _977 : _5651;
    assign _5653 = _2489 ? _5652 : _977;
    assign _5655 = _2551 ? _1496 : _5653;
    assign _5657 = _3550 ? _1496 : _5655;
    assign _164 = _5657;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _977 <= _1496;
        else
            _977 <= _164;
    end
    assign _5704 = g_crc_0 == _5605;
    assign _5698 = g_crc_0[31:16];
    assign _5699 = _5698 ^ _5636;
    assign _5700 = _5699 & _5644;
    assign _5702 = _5700 == _1618;
    assign _5705 = _2552 ? _5704 : _5702;
    assign _5673 = _4614 == _5672;
    assign _5674 = ~ _5673;
    assign _5676 = _5666 ? _5675 : g_crc_bad_0;
    assign _5677 = _2503 ? _5676 : g_crc_bad_0;
    assign _5678 = _4623 ? g_crc_bad_0 : _5677;
    assign _5679 = _2489 ? _5678 : g_crc_bad_0;
    assign _5681 = _2551 ? _1496 : _5679;
    assign _165 = _5681;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_crc_bad_0 <= _1496;
        else
            g_crc_bad_0 <= _165;
    end
    assign _5675 = g_crc_bad_0 | _5674;
    assign _5692 = ~ _5675;
    assign _5691 = g_left == _5592;
    assign _5693 = _5691 ? _5692 : _974;
    assign _5694 = _5666 ? _5693 : _974;
    assign _5695 = _2503 ? _5694 : _974;
    assign _5696 = _4623 ? _974 : _5695;
    assign _5697 = _2489 ? _5696 : _974;
    assign _5685 = ~ _3550;
    assign _5683 = ~ _2551;
    assign _5682 = g_rx_push_0 & _5622;
    assign _5684 = _5682 & _5683;
    assign _5686 = _5684 & _5685;
    assign _166 = _5686;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_resid_chk_0 <= _1496;
        else
            g_resid_chk_0 <= _166;
    end
    assign _5706 = g_resid_chk_0 ? _5705 : _5697;
    assign _5708 = _2551 ? _1496 : _5706;
    assign _5710 = _3550 ? _1496 : _5708;
    assign _167 = _5710;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _974 <= _1496;
        else
            _974 <= _167;
    end
    assign _5715 = 6'b111111;
    assign _5714 = _1788[5:0];
    assign _5716 = _5714 == _5715;
    assign _5712 = _1691 == _1504;
    assign _5713 = _1690 & _5712;
    assign _5717 = _5713 & _5716;
    assign _5718 = _5717 ? _1707 : _962;
    assign _168 = _5718;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _962 <= _1730;
        else
            _962 <= _168;
    end
    assign _959 = 8'b11111110;
    assign _963 = _951 ? _962 : _959;
    assign _5720 = _4471 == _2716;
    assign _5721 = _5720 ? _1707 : _954;
    assign _5722 = _4469 ? _5721 : _954;
    assign _169 = _5722;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _954 <= _1732;
        else
            _954 <= _169;
    end
    assign _955 = _954[6:0];
    assign _956 = { _955,
                    gnd };
    assign _951 = _468[7:7];
    assign _957 = _951 ? _954 : _956;
    assign _958 = f_rx_sr ^ _957;
    assign _964 = _958 & _963;
    assign f_match_a = _964 == _1732;
    assign _947 = _933[7:7];
    assign _945 = _933[6:6];
    assign _943 = _933[5:5];
    assign _941 = _933[4:4];
    assign _939 = _933[3:3];
    assign _937 = _933[2:2];
    assign _935 = _933[1:1];
    assign _5737 = f_w_rx_op == _1724;
    assign _5735 = f_w_rx_op == _1723;
    assign _5738 = _5735 | _5737;
    assign _5739 = _1635 & _5738;
    assign _5815 = _5739 ? _5814 : _1732;
    assign _5817 = _5733 ? _1732 : _5815;
    assign _170 = _5817;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _933 <= _1732;
        else
            _933 <= _170;
    end
    assign _934 = _933[0:0];
    assign _936 = _934 ^ _935;
    assign _938 = _936 ^ _937;
    assign _940 = _938 ^ _939;
    assign _942 = _940 ^ _941;
    assign _944 = _942 ^ _943;
    assign _946 = _944 ^ _945;
    assign _948 = _946 ^ _947;
    assign _5729 = f_w_rx_pin[1:1];
    assign _5728 = f_w_rx_op == _3627;
    assign _5730 = _5728 & _5729;
    assign _5725 = f_w_rx_pin[2:2];
    assign _5724 = f_w_rx_op == _3594;
    assign _5726 = _5724 & _5725;
    assign _5731 = _5726 | _5730;
    assign _5732 = _1635 & _5731;
    assign _5733 = _3406 | _5732;
    assign _5819 = _5733 ? _1496 : _949;
    assign _171 = _5819;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _930 <= _1496;
        else
            _930 <= _171;
    end
    assign _949 = _930 ^ _948;
    assign _926 = f_rx_sr[7:7];
    assign _924 = f_rx_sr[6:6];
    assign _922 = f_rx_sr[5:5];
    assign _920 = f_rx_sr[4:4];
    assign _918 = f_rx_sr[3:3];
    assign _916 = f_rx_sr[2:2];
    assign _914 = f_rx_sr[1:1];
    assign _913 = f_rx_sr[0:0];
    assign _915 = _913 ^ _914;
    assign _917 = _915 ^ _916;
    assign _919 = _917 ^ _918;
    assign _921 = _919 ^ _920;
    assign _923 = _921 ^ _922;
    assign _925 = _923 ^ _924;
    assign _927 = _925 ^ _926;
    assign _912 = _468[3:3];
    assign f_flag6 = _912 ? _949 : _927;
    assign _5858 = f_rx_used + _5592;
    assign _5856 = f_rx_used - _5592;
    assign _5859 = _3094 ? _5858 : _5856;
    assign _5852 = f_rx_rc - _5592;
    assign _5853 = _3113 ? _5852 : f_rx_rc;
    assign _5848 = ~ _244;
    assign _5841 = ~ f_eng_push;
    assign _5842 = _5491 & _5841;
    assign _5830 = _5491 & f_eng_push;
    assign _5829 = _5828 | _5491;
    assign _5831 = _4431 ? _5830 : _5829;
    assign _5824 = ~ _4431;
    assign _5825 = _5824 & _5491;
    assign _5832 = f_eng_wait ? _5831 : _5825;
    assign _5821 = ~ f_eng_push;
    assign _5820 = ~ f_eng_wait;
    assign _5822 = _5820 & _5821;
    assign _5823 = _244 | _5822;
    assign _5834 = _5823 ? _1496 : _5832;
    assign _172 = _5834;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5828 <= _1496;
        else
            _5828 <= _172;
    end
    assign _5843 = _5828 | _5842;
    assign _5840 = f_eng_wait & _4431;
    assign _5844 = _5840 & _5843;
    assign _5837 = ~ f_eng_push;
    assign _5838 = _5837 | _4431;
    assign _5487 = f_w_rx_pin[1:1];
    assign _5485 = ~ f_entry_now;
    assign _5486 = _4409 & _5485;
    assign _5488 = _5486 & _5487;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5491 <= _1496;
        else
            _5491 <= _5488;
    end
    assign _5835 = ~ f_eng_wait;
    assign _5836 = _5835 & _5491;
    assign _5839 = _5836 & _5838;
    assign _5845 = _5839 | _5844;
    assign _173 = _5845;
    assign _5849 = _173 & _5848;
    assign _5847 = ~ _5846;
    assign _5850 = _5847 | _5849;
    assign _5861 = _5850 ? _5860 : _5853;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5864 <= _3036;
        else
            _5864 <= _5861;
    end
    assign f_rx_rc = _5864;
    assign _3111 = f_rx_rc == _3036;
    assign _3112 = ~ _3111;
    assign _5866 = _1691 == _3363;
    assign _4890 = _1678 & _1683;
    assign _4891 = _4890 & _1688;
    assign _5867 = _4891 & _5866;
    assign _5870 = _5867 ? _3665 : _1496;
    assign _175 = _5870;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3109 <= _1496;
        else
            _3109 <= _175;
    end
    assign _3113 = _3109 & _3112;
    assign _3093 = ~ _244;
    assign _3091 = ~ _911;
    assign _5877 = ~ _5876;
    assign _5873 = f_eng_wait | f_eng_push;
    assign _5871 = _4365 | _4368;
    assign _5872 = _4332 | _5871;
    assign _5874 = _5872 | _5873;
    assign _5878 = _5874 & _5877;
    assign f_rx_push = _5878;
    assign _3092 = f_rx_push & _3091;
    assign _3094 = _3092 & _3093;
    assign _5854 = _3094 ^ _3113;
    assign _5860 = _5854 ? _5859 : f_rx_used;
    assign _5879 = _244 ? _5853 : _5860;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5882 <= _3036;
        else
            _5882 <= _5879;
    end
    assign f_rx_used = _5882;
    assign _911 = f_rx_used == _3622;
    assign _907 = f_rx_sr[0:0];
    assign _5902 = f_tx_sr[7:1];
    assign _5903 = { vdd,
                     _5902 };
    assign _5898 = f_tx_sr[7:4];
    assign _5899 = { _2665,
                     _5898 };
    assign _5895 = f_tx_sr[7:2];
    assign _5896 = { _3627,
                     _5895 };
    assign _5892 = f_tx_sr[7:1];
    assign _5893 = { vdd,
                     _5892 };
    assign _3465 = f_w_rx_pin[1:0];
    assign _3458 = f_w_rx_op == _3594;
    assign _3466 = _3458 ? _3465 : _3594;
    always @* begin
        case (_3466)
        0:
            _5901 = _5893;
        1:
            _5901 = _5896;
        2:
            _5901 = _5899;
        default:
            _5901 = _1730;
        endcase
    end
    assign _5904 = f_entry_now ? _5903 : _5901;
    assign _5890 = _5304[7:7];
    assign _5889 = _5304[6:6];
    assign _5888 = _5304[5:5];
    assign _5887 = _5304[4:4];
    assign _5886 = _5304[3:3];
    assign _5885 = _5304[2:2];
    assign _5884 = _5304[1:1];
    assign _5883 = _5304[0:0];
    assign _5891 = { _5883,
                     _5884,
                     _5885,
                     _5886,
                     _5887,
                     _5888,
                     _5889,
                     _5890 };
    assign _5304 = f_tx_empty ? _1730 : _5302;
    always @* begin
        case (f_a_tx_op)
        0:
            _5905 = f_tx_sr;
        1:
            _5905 = _5304;
        2:
            _5905 = _5891;
        default:
            _5905 = _5904;
        endcase
    end
    assign _5906 = f_act_en ? _5905 : f_tx_sr;
    assign _178 = _5906;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tx_sr <= _1732;
        else
            f_tx_sr <= _178;
    end
    assign _903 = f_tx_sr[0:0];
    assign _5907 = 8'b00001000;
    assign _5911 = _4471 == _2665;
    assign _5912 = _5911 ? _1707 : _5909;
    assign _5913 = _4469 ? _5912 : _5909;
    assign _179 = _5913;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5909 <= _5907;
        else
            _5909 <= _179;
    end
    assign _5932 = _897 + _3467;
    assign _5918 = _4471 == _2671;
    assign _5919 = _5918 ? _1707 : _5916;
    assign _5920 = _4469 ? _5919 : _5916;
    assign _180 = _5920;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5916 <= _5387;
        else
            _5916 <= _180;
    end
    assign _5930 = _1638[7:7];
    assign _5933 = _5930 ? _5932 : _5916;
    assign _5929 = _897 - _3467;
    assign _5926 = _564[30:29];
    assign _5924 = _1099[99:98];
    assign _5923 = _1093[99:98];
    assign _5922 = _1087[99:98];
    assign _5921 = _493[99:98];
    always @* begin
        case (f_winner)
        0:
            _5925 = _5921;
        1:
            _5925 = _5922;
        2:
            _5925 = _5923;
        default:
            _5925 = _5924;
        endcase
    end
    assign _5927 = f_entry_now ? _5926 : _5925;
    always @* begin
        case (_5927)
        0:
            _5934 = _897;
        1:
            _5934 = _5929;
        2:
            _5934 = _5933;
        default:
            _5934 = _5909;
        endcase
    end
    assign _5935 = f_act_en ? _5934 : _897;
    assign _181 = _5935;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _897 <= _1732;
        else
            _897 <= _181;
    end
    assign _899 = _897 == _1732;
    assign f_tx_head_mark = _5301[8:8];
    assign _8015 = _355 + _5592;
    assign _8013 = _355 - _5592;
    assign _8016 = _5107 ? _8015 : _8013;
    assign _4335 = _355 == _3622;
    assign _5106 = ~ _4335;
    assign _5103 = ~ _4333;
    assign _5941 = _5938 ? _3665 : _1496;
    assign _182 = _5941;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4744 <= _1496;
        else
            _4744 <= _182;
    end
    assign _5104 = _4744 & _5103;
    assign _4330 = _2567 & _2272;
    assign _4331 = ~ _4330;
    assign _2606 = ~ g_rx_push_0;
    assign _2600 = g_bitpos + _3339;
    assign _2595 = ~ _2502;
    assign g_tx_bit = _2585 & _2593;
    assign _2596 = g_tx_bit & _2595;
    assign _2597 = _2596 & g_data_left;
    assign _2598 = _2543 | _2597;
    assign _2601 = _2598 ? _2600 : g_bitpos;
    assign _2603 = _2601 == _1504;
    assign _2604 = ~ _2603;
    assign _2562 = ~ _2552;
    assign _2561 = _2560 & _2272;
    assign _2563 = _2561 & _2562;
    assign _2605 = _2563 & _2604;
    assign _2607 = _2605 & _2606;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2610 <= _1496;
        else
            _2610 <= _2607;
    end
    assign _2553 = _2551 & _2552;
    assign _2554 = ~ _2553;
    assign _2548 = g_bitpos == _3375;
    assign _2535 = g_cnt[5:0];
    assign _2540 = _2535 < _2539;
    assign _2541 = ~ _2540;
    assign _2531 = g_cnt[15:6];
    assign _2533 = _2531 == _1508;
    assign _2534 = ~ _2533;
    assign _2542 = _2534 | _2541;
    assign _2508 = ~ g_hunt;
    assign _8002 = ~ _2280;
    assign _8003 = _2272 & _8002;
    assign _8004 = _8003 | _2569;
    assign _8007 = _8004 ? _1723 : _1724;
    assign _7995 = ~ _2593;
    assign _7996 = _2585 & _7995;
    assign _7997 = _971 | _7996;
    assign _7998 = _7997 | _7987;
    assign _8000 = _7998 ? _1724 : _7994;
    assign _7981 = g_run + _3339;
    assign _7978 = g_run + _3339;
    assign _7974 = vdd == g_last_0;
    assign _7972 = g_run == _1504;
    assign _7973 = ~ _7972;
    assign _7975 = _7973 & _7974;
    assign _7979 = _7975 ? _7978 : _3339;
    assign _7970 = _2493 == _1724;
    assign _7982 = _7970 ? _7981 : _7979;
    assign _7983 = _7982 == _2500;
    assign _7964 = g_run + _3339;
    assign _7960 = gnd == g_last_0;
    assign _7958 = g_run == _1504;
    assign _7959 = ~ _7958;
    assign _7961 = _7959 & _7960;
    assign _7965 = _7961 ? _7964 : _3339;
    assign _7956 = _2493 == _1724;
    assign _7967 = _7956 ? _1504 : _7965;
    assign _7968 = _7967 == _2500;
    assign _7984 = _4614 ? _7983 : _7968;
    assign _7985 = _2496 & _7984;
    assign _7986 = ~ _7985;
    assign _7952 = g_left == _5592;
    assign _7950 = g_left == _3036;
    assign _7953 = _5666 ? _7952 : _7950;
    assign _7945 = g_cnt + _8177;
    assign _7946 = _7945 == _2528;
    assign _7943 = g_cnt == _2528;
    assign _7947 = _2530 ? _7946 : _7943;
    assign _7941 = ~ _4623;
    assign _7939 = ~ g_hunt;
    assign _7940 = _2489 & _7939;
    assign _7942 = _7940 & _7941;
    assign _7948 = _7942 & _7947;
    assign _7954 = _7948 & _7953;
    assign _7987 = _7954 & _7986;
    assign _7989 = _7987 ? _3627 : _7938;
    assign _7991 = _4623 ? _3594 : _7989;
    assign _7935 = _2593 ? _7933 : _3627;
    assign _7929 = _2315 & _2303;
    assign _7931 = _7929 ? _1724 : g_mode_0;
    assign _7933 = _2571 ? _1724 : _7931;
    assign _7936 = _2585 ? _7935 : _7933;
    assign _5973 = _2593 ? _5972 : _5944;
    assign _5974 = _2585 ? _5973 : _5944;
    assign _183 = _5974;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5944 <= _1496;
        else
            _5944 <= _183;
    end
    assign _5986 = ~ _5972;
    assign _5984 = ~ f_lane0_out;
    assign _5985 = _5972 ? f_lane0_out : _5984;
    always @* begin
        case (_2304)
        0:
            _5987 = _5972;
        1:
            _5987 = _5985;
        2:
            _5987 = _5986;
        default:
            _5987 = _5972;
        endcase
    end
    assign _5988 = _2593 ? _5987 : _3665;
    assign _5989 = _2585 ? _5988 : f_lane0_out;
    assign _5981 = ~ _2584;
    assign _5978 = _2304 == _1724;
    assign _5975 = ~ _2272;
    assign _5976 = _2268 & _5975;
    assign _5979 = _5976 & _5978;
    assign _5980 = _5979 & _2488;
    assign _5982 = _5980 & _5981;
    assign _5990 = _5982 ? _5944 : _5989;
    assign _5992 = _3545 ? _3665 : _5990;
    assign _5994 = _2560 ? _3665 : _5992;
    assign _5996 = _2551 ? _3665 : _5994;
    assign _5998 = _3550 ? _3665 : _5996;
    assign _184 = _5998;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _184;
    end
    assign _3543 = _2296 == f_lane0_out;
    assign _3544 = ~ _3543;
    assign _3539 = _2304 == _1724;
    assign _3540 = ~ _3539;
    assign _3536 = ~ _2274;
    assign _3534 = _2271[6:6];
    assign _7903 = ~ _1865;
    assign _7904 = _1857 & _7903;
    assign _7905 = _7904 | _2160;
    assign _7908 = _7905 ? _1723 : _1724;
    assign _7896 = ~ _2184;
    assign _7897 = _2176 & _7896;
    assign _7898 = _985 | _7897;
    assign _7899 = _7898 | _7888;
    assign _7901 = _7899 ? _1724 : _7895;
    assign _7882 = g_run_0 + _3339;
    assign _7879 = g_run_0 + _3339;
    assign _7875 = vdd == g_last;
    assign _7873 = g_run_0 == _1504;
    assign _7874 = ~ _7873;
    assign _7876 = _7874 & _7875;
    assign _7880 = _7876 ? _7879 : _3339;
    assign _7871 = _2084 == _1724;
    assign _7883 = _7871 ? _7882 : _7880;
    assign _7884 = _7883 == _2091;
    assign _7865 = g_run_0 + _3339;
    assign _7861 = gnd == g_last;
    assign _7859 = g_run_0 == _1504;
    assign _7860 = ~ _7859;
    assign _7862 = _7860 & _7861;
    assign _7866 = _7862 ? _7865 : _3339;
    assign _7857 = _2084 == _1724;
    assign _7868 = _7857 ? _1504 : _7866;
    assign _7869 = _7868 == _2091;
    assign _7885 = _4655 ? _7884 : _7869;
    assign _7886 = _2087 & _7885;
    assign _7887 = ~ _7886;
    assign _7853 = g_left_0 == _5592;
    assign _7851 = g_left_0 == _3036;
    assign _7854 = _5568 ? _7853 : _7851;
    assign _7846 = g_cnt_0 + _8177;
    assign _7847 = _7846 == _2119;
    assign _7844 = g_cnt_0 == _2119;
    assign _7848 = _2121 ? _7847 : _7844;
    assign _7842 = ~ _4664;
    assign _7840 = ~ g_hunt_0;
    assign _7841 = _2080 & _7840;
    assign _7843 = _7841 & _7842;
    assign _7849 = _7843 & _7848;
    assign _7855 = _7849 & _7854;
    assign _7888 = _7855 & _7887;
    assign _7890 = _7888 ? _3627 : _7839;
    assign _7892 = _4664 ? _3594 : _7890;
    assign _7836 = _2184 ? _7834 : _3627;
    assign _7830 = _1900 & _1888;
    assign _7832 = _7830 ? _1724 : g_mode;
    assign _7834 = _2162 ? _1724 : _7832;
    assign _7837 = _2176 ? _7836 : _7834;
    assign _7839 = _3504 ? _3594 : _7837;
    assign _2040 = _2034 == _1618;
    assign _2037 = _1953 == _2034;
    assign _2028 = _1914[15:2];
    assign _2029 = { _3594,
                     _2028 };
    assign _2025 = _1914[15:1];
    assign _2026 = { _1496,
                     _2025 };
    assign _2030 = _2026 + _2029;
    assign _2022 = _1914[15:1];
    assign _2023 = { _1496,
                     _2022 };
    assign _2020 = _1857 & _1891;
    assign _2031 = _2020 ? _2030 : _2023;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2034 <= _1618;
        else
            _2034 <= _2031;
    end
    assign _2035 = g_ph_0 == _2034;
    assign _2019 = ~ _2018;
    assign _2036 = _2019 & _2035;
    assign _2038 = _2012 ? _2037 : _2036;
    assign _2041 = _1903 ? _2040 : _2038;
    assign _7786 = ~ _1992;
    assign _7784 = ~ _4644;
    assign _7782 = ~ _1865;
    assign _7783 = _1891 & _7782;
    assign _7785 = _7783 & _7784;
    assign _7787 = _7785 & _7786;
    assign _7780 = ~ _5540;
    assign _7781 = g_hunt_0 & _7780;
    assign _7788 = _7781 & _7787;
    assign _7789 = _2094 ? _7788 : _7779;
    assign _4662 = _4655 == _4661;
    assign _4663 = ~ _4662;
    assign _2091 = _2083[4:2];
    assign _7759 = g_run_0 + _3339;
    assign _7760 = _4655 ? _7759 : _1504;
    assign _7755 = g_run_0 + _3339;
    assign _7751 = _4655 == g_last;
    assign _7749 = g_run_0 == _1504;
    assign _7750 = ~ _7749;
    assign _7752 = _7750 & _7751;
    assign _7756 = _7752 ? _7755 : _3339;
    assign _7747 = _2084 == _1724;
    assign _7761 = _7747 ? _7760 : _7756;
    assign _7762 = _4664 ? _7745 : _7761;
    assign _7741 = g_run_0 + _3339;
    assign _7742 = _6029 ? _7741 : _1504;
    assign _7737 = g_run_0 + _3339;
    assign _7733 = _6029 == g_last;
    assign _7731 = g_run_0 == _1504;
    assign _7732 = ~ _7731;
    assign _7734 = _7732 & _7733;
    assign _7738 = _7734 ? _7737 : _3339;
    assign _7729 = _2084 == _1724;
    assign _7743 = _7729 ? _7742 : _7738;
    assign _7744 = _2184 ? _7743 : g_run_0;
    assign _2164 = ~ _1857;
    assign _7714 = ~ _2258;
    assign _2799 = f_pkt_tx_req1 | _2798;
    assign _2775 = f_pkt_tx_req0 | _2772;
    assign _2776 = ~ _2775;
    assign _7339 = f_pkt_gh & _6333;
    assign _7337 = f_pkt_g1 & _2798;
    assign _2768 = ~ _2767;
    assign _7313 = _2767 ? _3665 : _2762;
    assign _4545 = ~ _4521;
    assign _2485 = f_strobes[7:7];
    assign _2484 = f_strobes[6:6];
    assign _2483 = f_strobes[5:5];
    assign _2482 = f_strobes[4:4];
    assign _2481 = f_strobes[3:3];
    assign _2480 = f_strobes[2:2];
    assign _2479 = f_strobes[1:1];
    assign _3523 = ~ _2175;
    assign _3516 = _2176 & _3515;
    assign _6233 = _3516 ? _2184 : g_ck_slot;
    assign _6030 = _2184 ? _6029 : _6001;
    assign _6031 = _2176 ? _6030 : _6001;
    assign _185 = _6031;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6001 <= _1496;
        else
            _6001 <= _185;
    end
    assign _6220 = ~ _6029;
    assign _6218 = ~ f_lane1_out;
    assign _6219 = _6029 ? f_lane1_out : _6218;
    assign _6034 = _4664 ? _6033 : _4655;
    assign _6032 = _2184 ? _6029 : g_last;
    assign _6033 = _2176 ? _6032 : g_last;
    assign _6035 = _2080 ? _6034 : _6033;
    assign _6037 = _2142 ? _3665 : _6035;
    assign _186 = _6037;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_last <= vdd;
        else
            g_last <= _186;
    end
    assign _4660 = ~ g_last;
    assign _4657 = _2084 == _1723;
    assign _4661 = _4657 ? _4660 : gnd;
    assign _6026 = _6018[7:7];
    assign _6025 = _6018[6:6];
    assign _6024 = _6018[5:5];
    assign _6023 = _6018[4:4];
    assign _6022 = _6018[3:3];
    assign _6021 = _6018[2:2];
    assign _6020 = _6018[1:1];
    assign _6016 = _6008[7:7];
    assign _6015 = _6008[6:6];
    assign _6014 = _6008[5:5];
    assign _6013 = _6008[4:4];
    assign _6012 = _6008[3:3];
    assign _6011 = _6008[2:2];
    assign _6010 = _6008[1:1];
    assign _6009 = _6008[0:0];
    assign _6017 = { _6009,
                     _6010,
                     _6011,
                     _6012,
                     _6013,
                     _6014,
                     _6015,
                     _6016 };
    assign _6018 = _6002 ? _6008 : _6017;
    assign _6019 = _6018[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6027 = _6019;
        1:
            _6027 = _6020;
        2:
            _6027 = _6021;
        3:
            _6027 = _6022;
        4:
            _6027 = _6023;
        5:
            _6027 = _6024;
        6:
            _6027 = _6025;
        default:
            _6027 = _6026;
        endcase
    end
    assign _5573 = _1856[7:7];
    assign _6048 = _350[1:1];
    assign _6049 = ~ _6048;
    assign _6044 = _1788[4:0];
    assign _6046 = _6044 == _3191;
    assign _6041 = _1788[5:5];
    assign _6043 = _6041 == _3665;
    assign _6047 = _6043 & _6046;
    assign _6050 = _6047 & _6049;
    assign _6051 = _6050 ? _1707 : _6040;
    assign _6052 = _4780 ? _6051 : _6040;
    assign _187 = _6052;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6040 <= _1732;
        else
            _6040 <= _187;
    end
    assign _6063 = _350[1:1];
    assign _6064 = ~ _6063;
    assign _6059 = _1788[4:0];
    assign _6061 = _6059 == _3197;
    assign _6056 = _1788[5:5];
    assign _6058 = _6056 == _3665;
    assign _6062 = _6058 & _6061;
    assign _6065 = _6062 & _6064;
    assign _6066 = _6065 ? _1707 : _6055;
    assign _6067 = _4780 ? _6066 : _6055;
    assign _188 = _6067;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6055 <= _1732;
        else
            _6055 <= _188;
    end
    assign _6078 = _350[1:1];
    assign _6079 = ~ _6078;
    assign _6074 = _1788[4:0];
    assign _6076 = _6074 == _3203;
    assign _6071 = _1788[5:5];
    assign _6073 = _6071 == _3665;
    assign _6077 = _6073 & _6076;
    assign _6080 = _6077 & _6079;
    assign _6081 = _6080 ? _1707 : _6070;
    assign _6082 = _4780 ? _6081 : _6070;
    assign _189 = _6082;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6070 <= _1732;
        else
            _6070 <= _189;
    end
    assign _6093 = _350[1:1];
    assign _6094 = ~ _6093;
    assign _6089 = _1788[4:0];
    assign _6091 = _6089 == _3209;
    assign _6086 = _1788[5:5];
    assign _6088 = _6086 == _3665;
    assign _6092 = _6088 & _6091;
    assign _6095 = _6092 & _6094;
    assign _6096 = _6095 ? _1707 : _6085;
    assign _6097 = _4780 ? _6096 : _6085;
    assign _190 = _6097;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6085 <= _1732;
        else
            _6085 <= _190;
    end
    assign _6205 = { _6085,
                     _6070,
                     _6055,
                     _6040 };
    assign _6198 = g_crc[30:0];
    assign _6200 = { _6198,
                     _1496 };
    assign _6191 = g_crc[31:31];
    assign _6192 = _4655 ^ _6191;
    assign _6194 = _6192 ? _6167 : _1696;
    assign _6188 = g_crc[30:0];
    assign _6190 = { _6188,
                     _1496 };
    assign _6195 = _6190 ^ _6194;
    assign _6180 = g_cnt_0[5:0];
    assign _6185 = _6180 < _6184;
    assign _6186 = ~ _6185;
    assign _6175 = g_cnt_0[15:6];
    assign _6177 = _6175 == _1508;
    assign _6178 = ~ _6177;
    assign _6174 = ~ _5515;
    assign _6179 = _6174 | _6178;
    assign _6187 = _6179 | _6186;
    assign _6196 = _6187 ? _6195 : _6173;
    assign _6197 = _2121 ? _6196 : _6173;
    assign _6201 = _5568 ? _6200 : _6197;
    assign _6202 = _2094 ? _6201 : _6173;
    assign _6203 = _4664 ? _6173 : _6202;
    assign _6108 = _350[1:1];
    assign _6109 = ~ _6108;
    assign _6104 = _1788[4:0];
    assign _6106 = _6104 == _3167;
    assign _6101 = _1788[5:5];
    assign _6103 = _6101 == _3665;
    assign _6107 = _6103 & _6106;
    assign _6110 = _6107 & _6109;
    assign _6111 = _6110 ? _1707 : _6100;
    assign _6112 = _4780 ? _6111 : _6100;
    assign _191 = _6112;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6100 <= _1732;
        else
            _6100 <= _191;
    end
    assign _6123 = _350[1:1];
    assign _6124 = ~ _6123;
    assign _6119 = _1788[4:0];
    assign _6121 = _6119 == _3173;
    assign _6116 = _1788[5:5];
    assign _6118 = _6116 == _3665;
    assign _6122 = _6118 & _6121;
    assign _6125 = _6122 & _6124;
    assign _6126 = _6125 ? _1707 : _6115;
    assign _6127 = _4780 ? _6126 : _6115;
    assign _192 = _6127;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6115 <= _1732;
        else
            _6115 <= _192;
    end
    assign _6138 = _350[1:1];
    assign _6139 = ~ _6138;
    assign _6134 = _1788[4:0];
    assign _6136 = _6134 == _3179;
    assign _6131 = _1788[5:5];
    assign _6133 = _6131 == _3665;
    assign _6137 = _6133 & _6136;
    assign _6140 = _6137 & _6139;
    assign _6141 = _6140 ? _1707 : _6130;
    assign _6142 = _4780 ? _6141 : _6130;
    assign _193 = _6142;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6130 <= _1732;
        else
            _6130 <= _193;
    end
    assign _6153 = _350[1:1];
    assign _6154 = ~ _6153;
    assign _6149 = _1788[4:0];
    assign _6151 = _6149 == _3185;
    assign _6146 = _1788[5:5];
    assign _6148 = _6146 == _3665;
    assign _6152 = _6148 & _6151;
    assign _6155 = _6152 & _6154;
    assign _6156 = _6155 ? _1707 : _6145;
    assign _6157 = _4780 ? _6156 : _6145;
    assign _194 = _6157;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6145 <= _1732;
        else
            _6145 <= _194;
    end
    assign _6167 = { _6145,
                     _6130,
                     _6115,
                     _6100 };
    assign _6164 = g_crc[31:31];
    assign _6165 = _6029 ^ _6164;
    assign _6168 = _6165 ? _6167 : _1696;
    assign _6161 = g_crc[30:0];
    assign _6163 = { _6161,
                     _1496 };
    assign _6169 = _6163 ^ _6168;
    assign _6158 = g_crc[30:0];
    assign _6160 = { _6158,
                     _1496 };
    assign _6170 = g_data_left_0 ? _6169 : _6160;
    assign _6171 = _2093 ? g_crc : _6170;
    assign _6172 = _2184 ? _6171 : g_crc;
    assign _6173 = _2176 ? _6172 : g_crc;
    assign _6204 = _2080 ? _6203 : _6173;
    assign _6206 = _2142 ? _6205 : _6204;
    assign _6208 = _3509 ? _1696 : _6206;
    assign _195 = _6208;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_crc <= _1696;
        else
            g_crc <= _195;
    end
    assign _5572 = g_crc[31:31];
    assign _5574 = _5572 ^ _5573;
    assign _6028 = g_data_left_0 ? _6027 : _5574;
    assign _6029 = _2093 ? _4661 : _6028;
    always @* begin
        case (_1889)
        0:
            _6221 = _6029;
        1:
            _6221 = _6219;
        2:
            _6221 = _6220;
        default:
            _6221 = _6029;
        endcase
    end
    assign _6222 = _2184 ? _6221 : _3665;
    assign _6223 = _2176 ? _6222 : f_lane1_out;
    assign _2076 = f_strobes[7:7];
    assign _2075 = f_strobes[6:6];
    assign _2074 = f_strobes[5:5];
    assign _2073 = f_strobes[4:4];
    assign _2072 = f_strobes[3:3];
    assign _2071 = f_strobes[2:2];
    assign _2070 = f_strobes[1:1];
    assign _2069 = f_strobes[0:0];
    assign _2065 = _1862[6:4];
    always @* begin
        case (_2065)
        0:
            f_samp1 = _2069;
        1:
            f_samp1 = _2070;
        2:
            f_samp1 = _2071;
        3:
            f_samp1 = _2072;
        4:
            f_samp1 = _2073;
        5:
            f_samp1 = _2074;
        6:
            f_samp1 = _2075;
        default:
            f_samp1 = _2076;
        endcase
    end
    assign _2062 = ~ _2056;
    assign _2063 = _2059 & _2062;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2059 <= _1496;
        else
            _2059 <= _2056;
    end
    assign _2060 = ~ _2059;
    assign _2052 = _438[7:7];
    assign _2051 = _438[6:6];
    assign _2050 = _438[5:5];
    assign _2049 = _438[4:4];
    assign _2048 = _438[3:3];
    assign _2047 = _438[2:2];
    assign _2046 = _438[1:1];
    assign _2045 = _438[0:0];
    assign _2044 = _1868[2:0];
    always @* begin
        case (_2044)
        0:
            _2053 = _2045;
        1:
            _2053 = _2046;
        2:
            _2053 = _2047;
        3:
            _2053 = _2048;
        4:
            _2053 = _2049;
        5:
            _2053 = _2050;
        6:
            _2053 = _2051;
        default:
            _2053 = _2052;
        endcase
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2056 <= _1496;
        else
            _2056 <= _2053;
    end
    assign _2061 = _2056 & _2060;
    assign _2043 = _1856[2:2];
    assign _2064 = _2043 ? _2063 : _2061;
    assign _2078 = _1864 ? f_samp1 : _2064;
    assign _2171 = g_ph_0 == _1618;
    assign _2168 = ~ _2018;
    assign _2167 = ~ _2012;
    assign _2169 = _2167 & _2168;
    assign _2172 = _2169 & _2171;
    assign _2173 = _1903 ? vdd : _2172;
    assign _2166 = ~ _1897;
    assign _2174 = _2166 & _2173;
    assign _2175 = _1865 ? _2078 : _2174;
    assign _6215 = ~ _2175;
    assign _6212 = _1889 == _1724;
    assign _6209 = ~ _1857;
    assign _6210 = _1853 & _6209;
    assign _6213 = _6210 & _6212;
    assign _6214 = _6213 & _2079;
    assign _6216 = _6214 & _6215;
    assign _6224 = _6216 ? _6001 : _6223;
    assign _6226 = _3504 ? _3665 : _6224;
    assign _6228 = _2151 ? _3665 : _6226;
    assign _6230 = _2142 ? _3665 : _6228;
    assign _6232 = _3509 ? _3665 : _6230;
    assign _196 = _6232;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _196;
    end
    assign _3502 = _1881 == f_lane1_out;
    assign _3503 = ~ _3502;
    assign _3498 = _1889 == _1724;
    assign _3499 = ~ _3498;
    assign _3495 = ~ _1859;
    assign _3493 = _1856[6:6];
    assign _3491 = ~ _1857;
    assign _3492 = _1853 & _3491;
    assign _3494 = _3492 & _3493;
    assign _3496 = _3494 & _3495;
    assign _3500 = _3496 & _3499;
    assign _3501 = _3500 & _2079;
    assign _3504 = _3501 & _3503;
    assign _3505 = _3504 | _2151;
    assign _3506 = _3505 | _2142;
    assign _3510 = _3506 | _3509;
    assign _6235 = _3510 ? _1496 : _6233;
    assign _197 = _6235;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_ck_slot <= _1496;
        else
            g_ck_slot <= _197;
    end
    assign _3514 = ~ _1859;
    assign _3512 = _1862[0:0];
    assign _3511 = ~ _1857;
    assign _3513 = _3511 & _3512;
    assign _3515 = _3513 & _3514;
    assign _3517 = _3515 & _1853;
    assign _3521 = _3517 & g_ck_slot;
    assign _3522 = _3521 & _2079;
    assign f_strobe1 = _3522 & _3523;
    assign _3564 = ~ _2584;
    assign _2452 = _2446 == _1618;
    assign _2449 = _2365 == _2446;
    assign _2440 = _2329[15:2];
    assign _2441 = { _3594,
                     _2440 };
    assign _2437 = _2329[15:1];
    assign _2438 = { _1496,
                     _2437 };
    assign _2442 = _2438 + _2441;
    assign _2434 = _2329[15:1];
    assign _2435 = { _1496,
                     _2434 };
    assign _2432 = _2272 & _2306;
    assign _2443 = _2432 ? _2442 : _2435;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2446 <= _1618;
        else
            _2446 <= _2443;
    end
    assign _2447 = g_ph == _2446;
    assign _2431 = ~ _2430;
    assign _2448 = _2431 & _2447;
    assign _2450 = _2424 ? _2449 : _2448;
    assign _2453 = _2318 ? _2452 : _2450;
    assign _2313 = ~ _2312;
    assign _2454 = _2313 & _2453;
    assign _2488 = _2280 ? _2487 : _2454;
    assign _3557 = _2585 & _3556;
    assign _6236 = _3557 ? _2593 : g_ck_slot_0;
    assign _3546 = _3545 | _2560;
    assign _3547 = _3546 | _2551;
    assign _3551 = _3547 | _3550;
    assign _6238 = _3551 ? _1496 : _6236;
    assign _198 = _6238;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_ck_slot_0 <= _1496;
        else
            g_ck_slot_0 <= _198;
    end
    assign _3555 = ~ _2274;
    assign _3553 = _2277[0:0];
    assign _3552 = ~ _2272;
    assign _3554 = _3552 & _3553;
    assign _3556 = _3554 & _3555;
    assign _3558 = _3556 & _2268;
    assign _3562 = _3558 & g_ck_slot_0;
    assign _3563 = _3562 & _2488;
    assign f_strobe0 = _3563 & _3564;
    assign _6239 = f_strobe0 | f_strobe1;
    assign _199 = _6239;
    assign _6253 = f_strobes[6:0];
    assign _6254 = { _6253,
                     _199 };
    assign _6248 = f_lane_cmd == _3363;
    assign _6249 = _6248 & _1857;
    assign _6250 = _6249 & _1863;
    assign _6244 = f_lane_cmd == _3339;
    assign _6245 = _6244 & _2272;
    assign _6246 = _6245 & _2278;
    assign _6251 = _6246 | _6250;
    assign _6241 = f_lane_cmd == _3357;
    assign _6242 = _6241 | _3409;
    assign _6252 = _6242 | _6251;
    assign _200 = _6252;
    assign _6256 = _200 ? _1732 : _6254;
    assign _201 = _6256;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_strobes <= _1732;
        else
            f_strobes <= _201;
    end
    assign _2478 = f_strobes[0:0];
    assign _2477 = _2277[6:4];
    always @* begin
        case (_2477)
        0:
            f_samp0 = _2478;
        1:
            f_samp0 = _2479;
        2:
            f_samp0 = _2480;
        3:
            f_samp0 = _2481;
        4:
            f_samp0 = _2482;
        5:
            f_samp0 = _2483;
        6:
            f_samp0 = _2484;
        default:
            f_samp0 = _2485;
        endcase
    end
    assign _2474 = ~ _2468;
    assign _2475 = _2471 & _2474;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2471 <= _1496;
        else
            _2471 <= _2468;
    end
    assign _2472 = ~ _2471;
    assign _2464 = _438[7:7];
    assign _2463 = _438[6:6];
    assign _2462 = _438[5:5];
    assign _2461 = _438[4:4];
    assign _2460 = _438[3:3];
    assign _2459 = _438[2:2];
    assign _2458 = _438[1:1];
    assign _2457 = _438[0:0];
    assign _2456 = _2283[2:0];
    always @* begin
        case (_2456)
        0:
            _2465 = _2457;
        1:
            _2465 = _2458;
        2:
            _2465 = _2459;
        3:
            _2465 = _2460;
        4:
            _2465 = _2461;
        5:
            _2465 = _2462;
        6:
            _2465 = _2463;
        default:
            _2465 = _2464;
        endcase
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2468 <= _1496;
        else
            _2468 <= _2465;
    end
    assign _2473 = _2468 & _2472;
    assign _2455 = _2271[2:2];
    assign _2476 = _2455 ? _2475 : _2473;
    assign _2487 = _2279 ? f_samp0 : _2476;
    assign _2580 = g_ph == _1618;
    assign _2577 = ~ _2430;
    assign _2576 = ~ _2424;
    assign _2578 = _2576 & _2577;
    assign _2581 = _2578 & _2580;
    assign _2582 = _2318 ? vdd : _2581;
    assign _7219 = ~ _2404;
    assign _7217 = ~ _4603;
    assign _7215 = ~ _2280;
    assign _7216 = _2306 & _7215;
    assign _7218 = _7216 & _7217;
    assign _7220 = _7218 & _7219;
    assign _7213 = ~ _5647;
    assign _7214 = g_hunt & _7213;
    assign _7221 = _7214 & _7220;
    assign _7222 = _2503 ? _7221 : _7212;
    assign _4621 = _4614 == _4620;
    assign _4622 = ~ _4621;
    assign _2500 = _2492[4:2];
    assign _7192 = g_run + _3339;
    assign _7193 = _4614 ? _7192 : _1504;
    assign _7188 = g_run + _3339;
    assign _7184 = _4614 == g_last_0;
    assign _7182 = g_run == _1504;
    assign _7183 = ~ _7182;
    assign _7185 = _7183 & _7184;
    assign _7189 = _7185 ? _7188 : _3339;
    assign _7180 = _2493 == _1724;
    assign _7194 = _7180 ? _7193 : _7189;
    assign _7195 = _4623 ? _7178 : _7194;
    assign _7174 = g_run + _3339;
    assign _7175 = _5972 ? _7174 : _1504;
    assign _7170 = g_run + _3339;
    assign _6259 = _4623 ? _6258 : _4614;
    assign _6257 = _2593 ? _5972 : g_last_0;
    assign _6258 = _2585 ? _6257 : g_last_0;
    assign _6260 = _2489 ? _6259 : _6258;
    assign _6262 = _2551 ? _3665 : _6260;
    assign _202 = _6262;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_last_0 <= vdd;
        else
            g_last_0 <= _202;
    end
    assign _4619 = ~ g_last_0;
    assign _4616 = _2493 == _1723;
    assign _4620 = _4616 ? _4619 : gnd;
    assign _5969 = _5961[7:7];
    assign _5968 = _5961[6:6];
    assign _5967 = _5961[5:5];
    assign _5966 = _5961[4:4];
    assign _5965 = _5961[3:3];
    assign _5964 = _5961[2:2];
    assign _5963 = _5961[1:1];
    assign _5959 = _5951[7:7];
    assign _5958 = _5951[6:6];
    assign _5957 = _5951[5:5];
    assign _5956 = _5951[4:4];
    assign _5955 = _5951[3:3];
    assign _5954 = _5951[2:2];
    assign _5953 = _5951[1:1];
    assign _6271 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6273 = _6270 ? _1496 : _6271;
    assign _6275 = _6268 ? _1496 : _6273;
    assign _203 = _6275;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2767 <= _1496;
        else
            _2767 <= _203;
    end
    assign _6279 = _2767 ? _3089 : _6278;
    assign _204 = _6279;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6278 <= _1732;
        else
            _6278 <= _204;
    end
    assign _205 = _6278;
    assign _5298 = _5110 == _3305;
    assign _5299 = _5107 & _5298;
    assign _5296 = 9'b000000000;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5300 <= _5296;
        else
            if (_5299)
                _5300 <= _5100;
    end
    assign _5292 = _5110 == _3299;
    assign _5293 = _5107 & _5292;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5294 <= _5296;
        else
            if (_5293)
                _5294 <= _5100;
    end
    assign _5286 = _5110 == _3293;
    assign _5287 = _5107 & _5286;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5288 <= _5296;
        else
            if (_5287)
                _5288 <= _5100;
    end
    assign _5280 = _5110 == _3287;
    assign _5281 = _5107 & _5280;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5282 <= _5296;
        else
            if (_5281)
                _5282 <= _5100;
    end
    assign _5274 = _5110 == _3281;
    assign _5275 = _5107 & _5274;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5276 <= _5296;
        else
            if (_5275)
                _5276 <= _5100;
    end
    assign _5268 = _5110 == _3275;
    assign _5269 = _5107 & _5268;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5270 <= _5296;
        else
            if (_5269)
                _5270 <= _5100;
    end
    assign _5262 = _5110 == _3269;
    assign _5263 = _5107 & _5262;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5264 <= _5296;
        else
            if (_5263)
                _5264 <= _5100;
    end
    assign _5256 = _5110 == _3263;
    assign _5257 = _5107 & _5256;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5258 <= _5296;
        else
            if (_5257)
                _5258 <= _5100;
    end
    assign _5250 = _5110 == _3257;
    assign _5251 = _5107 & _5250;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5252 <= _5296;
        else
            if (_5251)
                _5252 <= _5100;
    end
    assign _5244 = _5110 == _3251;
    assign _5245 = _5107 & _5244;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5246 <= _5296;
        else
            if (_5245)
                _5246 <= _5100;
    end
    assign _5238 = _5110 == _3245;
    assign _5239 = _5107 & _5238;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5240 <= _5296;
        else
            if (_5239)
                _5240 <= _5100;
    end
    assign _5232 = _5110 == _3239;
    assign _5233 = _5107 & _5232;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5234 <= _5296;
        else
            if (_5233)
                _5234 <= _5100;
    end
    assign _5226 = _5110 == _3233;
    assign _5227 = _5107 & _5226;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5228 <= _5296;
        else
            if (_5227)
                _5228 <= _5100;
    end
    assign _5220 = _5110 == _3227;
    assign _5221 = _5107 & _5220;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5222 <= _5296;
        else
            if (_5221)
                _5222 <= _5100;
    end
    assign _5214 = _5110 == _3221;
    assign _5215 = _5107 & _5214;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5216 <= _5296;
        else
            if (_5215)
                _5216 <= _5100;
    end
    assign _5208 = _5110 == _3215;
    assign _5209 = _5107 & _5208;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5210 <= _5296;
        else
            if (_5209)
                _5210 <= _5100;
    end
    assign _5202 = _5110 == _3209;
    assign _5203 = _5107 & _5202;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5204 <= _5296;
        else
            if (_5203)
                _5204 <= _5100;
    end
    assign _5196 = _5110 == _3203;
    assign _5197 = _5107 & _5196;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5198 <= _5296;
        else
            if (_5197)
                _5198 <= _5100;
    end
    assign _5190 = _5110 == _3197;
    assign _5191 = _5107 & _5190;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5192 <= _5296;
        else
            if (_5191)
                _5192 <= _5100;
    end
    assign _5184 = _5110 == _3191;
    assign _5185 = _5107 & _5184;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5186 <= _5296;
        else
            if (_5185)
                _5186 <= _5100;
    end
    assign _5178 = _5110 == _3185;
    assign _5179 = _5107 & _5178;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5180 <= _5296;
        else
            if (_5179)
                _5180 <= _5100;
    end
    assign _5172 = _5110 == _3179;
    assign _5173 = _5107 & _5172;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5174 <= _5296;
        else
            if (_5173)
                _5174 <= _5100;
    end
    assign _5166 = _5110 == _3173;
    assign _5167 = _5107 & _5166;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5168 <= _5296;
        else
            if (_5167)
                _5168 <= _5100;
    end
    assign _5160 = _5110 == _3167;
    assign _5161 = _5107 & _5160;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5162 <= _5296;
        else
            if (_5161)
                _5162 <= _5100;
    end
    assign _5154 = _5110 == _3161;
    assign _5155 = _5107 & _5154;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5156 <= _5296;
        else
            if (_5155)
                _5156 <= _5100;
    end
    assign _5148 = _5110 == _3155;
    assign _5149 = _5107 & _5148;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5150 <= _5296;
        else
            if (_5149)
                _5150 <= _5100;
    end
    assign _5142 = _5110 == _3149;
    assign _5143 = _5107 & _5142;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5144 <= _5296;
        else
            if (_5143)
                _5144 <= _5100;
    end
    assign _5136 = _5110 == _3143;
    assign _5137 = _5107 & _5136;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5138 <= _5296;
        else
            if (_5137)
                _5138 <= _5100;
    end
    assign _5130 = _5110 == _3137;
    assign _5131 = _5107 & _5130;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5132 <= _5296;
        else
            if (_5131)
                _5132 <= _5100;
    end
    assign _5124 = _5110 == _3131;
    assign _5125 = _5107 & _5124;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5126 <= _5296;
        else
            if (_5125)
                _5126 <= _5100;
    end
    assign _5118 = _5110 == _3125;
    assign _5119 = _5107 & _5118;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5120 <= _5296;
        else
            if (_5119)
                _5120 <= _5100;
    end
    assign _6281 = _5110 + _3125;
    assign _6282 = _5107 ? _6281 : _5110;
    assign _206 = _6282;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5110 <= _3119;
        else
            _5110 <= _206;
    end
    assign _5112 = _5110 == _3119;
    assign _5113 = _5107 & _5112;
    assign _6290 = _6289 ? g_byte : _6287;
    assign _6288 = _6284 ? g_byte : _6287;
    assign _6291 = _4372 ? _6290 : _6288;
    assign _207 = _6291;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6287 <= _1732;
        else
            _6287 <= _207;
    end
    assign _6449 = g_byte[7:1];
    assign _6450 = { _4655,
                     _6449 };
    assign _6447 = g_byte[6:0];
    assign _6448 = { _6447,
                     _4655 };
    assign _6002 = _1856[5:5];
    assign _6451 = _6002 ? _6450 : _6448;
    assign _6452 = _2134 ? _6451 : _6446;
    assign _6453 = _2121 ? _6452 : _6446;
    assign _6454 = _2094 ? _6453 : _6446;
    assign _6455 = _4664 ? _6446 : _6454;
    assign _3088 = _389[127:120];
    assign _3087 = _389[119:112];
    assign _3086 = _389[111:104];
    assign _3085 = _389[103:96];
    assign _3084 = _389[95:88];
    assign _3083 = _389[87:80];
    assign _3082 = _389[79:72];
    assign _3081 = _389[71:64];
    assign _3080 = _389[63:56];
    assign _3079 = _389[55:48];
    assign _3078 = _389[47:40];
    assign _3077 = _389[39:32];
    assign _3076 = _389[31:24];
    assign _3075 = _389[23:16];
    assign _3074 = _389[15:8];
    assign _3073 = _389[7:0];
    always @* begin
        case (_2227)
        0:
            _2663 = f_pkt_wa0;
        1:
            _2663 = f_pkt_wa1;
        2:
            _2663 = _2662;
        default:
            _2663 = _2662;
        endcase
    end
    assign _2826 = f_pkt_addr0[11:0];
    assign _6292 = f_pkt_addr0[11:0];
    assign _6293 = f_pkt_acc0 ? _6292 : f_pkt_wa0;
    assign _208 = _6293;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pkt_wa0 <= _1739;
        else
            f_pkt_wa0 <= _208;
    end
    assign _2827 = f_pkt_tx_req0 ? _2826 : f_pkt_wa0;
    assign _2823 = f_pkt_addr1[11:0];
    assign _6294 = f_pkt_addr1[11:0];
    assign _6295 = f_pkt_acc1 ? _6294 : f_pkt_wa1;
    assign _209 = _6295;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pkt_wa1 <= _1739;
        else
            f_pkt_wa1 <= _209;
    end
    assign _2824 = f_pkt_tx_req1 ? _2823 : f_pkt_wa1;
    assign _1843 = ~ f_sweeping;
    assign _6320 = 12'b000000000001;
    assign _6321 = _6305 + _6320;
    assign _6322 = _6319 ? _6321 : _6310;
    assign _6323 = _4682 ? _6322 : _6310;
    assign _6309 = _6307 + _6320;
    assign _6310 = _6302 ? _6309 : _6305;
    assign _6324 = _4677 ? _6323 : _6310;
    assign _210 = _6324;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6305 <= _1739;
        else
            _6305 <= _210;
    end
    assign _6328 = _6319 ? _6305 : _6327;
    assign _6329 = _4682 ? _6328 : _6327;
    assign _6306 = _1788[11:8];
    assign _6307 = { _6306,
                     _1707 };
    assign _6325 = _1788[11:0];
    assign _6326 = _1817 ? _6325 : _1830;
    assign _6327 = _6302 ? _6307 : _6326;
    assign _6330 = _4677 ? _6329 : _6327;
    assign _211 = _6330;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1830 <= _1739;
        else
            _1830 <= _211;
    end
    assign _1831 = { gnd,
                     _1830 };
    assign _1837 = _1831 < _1836;
    assign _1838 = _1827 & _1837;
    assign _6334 = ~ _6333;
    assign _6335 = f_pkt_gh & _6334;
    assign _212 = _6335;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3066 <= _1496;
        else
            _3066 <= _212;
    end
    assign _6412 = _2227 == _1724;
    assign _6413 = f_rmw_go & _6412;
    assign _6341 = _6319 ? _1496 : _6339;
    assign _6342 = _4682 ? _6341 : _6339;
    assign _6337 = _1817 ? _3665 : _1827;
    assign _6339 = _6302 ? _1496 : _6337;
    assign _6343 = _4677 ? _6342 : _6339;
    assign _213 = _6343;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1827 <= _1496;
        else
            _1827 <= _213;
    end
    assign _6344 = _1844 ? _1827 : _6333;
    assign _214 = _6344;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6333 <= _1496;
        else
            _6333 <= _214;
    end
    assign _6409 = ~ _6333;
    assign _2797 = _2158 & _1857;
    assign _2798 = _2797 & f_pkt_wv1;
    assign _2256 = f_pkt_addr1 < _1836;
    assign _2257 = ~ _2256;
    assign _2251 = { gnd,
                     _2235 };
    assign _6352 = _350[1:1];
    assign _6353 = ~ _6352;
    assign _6348 = _1788[4:0];
    assign _6350 = _6348 == _3263;
    assign _6345 = _1788[5:5];
    assign _6347 = _6345 == _3665;
    assign _6351 = _6347 & _6350;
    assign _6354 = _6351 & _6353;
    assign _6355 = _6354 ? _1707 : _2248;
    assign _6356 = _4780 ? _6355 : _2248;
    assign _215 = _6356;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2248 <= _1732;
        else
            _2248 <= _215;
    end
    assign _6364 = _350[1:1];
    assign _6365 = ~ _6364;
    assign _6360 = _1788[4:0];
    assign _6362 = _6360 == _3269;
    assign _6357 = _1788[5:5];
    assign _6359 = _6357 == _3665;
    assign _6363 = _6359 & _6362;
    assign _6366 = _6363 & _6365;
    assign _6367 = _6366 ? _1707 : _2244;
    assign _6368 = _4780 ? _6367 : _2244;
    assign _216 = _6368;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2244 <= _1732;
        else
            _2244 <= _216;
    end
    assign _2245 = _2244[3:0];
    assign _2249 = { _2245,
                     _2248 };
    assign _2250 = { gnd,
                     _2249 };
    assign f_pkt_addr1 = _2250 + _2251;
    assign _2253 = f_pkt_addr1[12:12];
    assign _2254 = ~ _2253;
    assign _6376 = _350[1:1];
    assign _6377 = ~ _6376;
    assign _6372 = _1788[4:0];
    assign _6374 = _6372 == _3275;
    assign _6369 = _1788[5:5];
    assign _6371 = _6369 == _3665;
    assign _6375 = _6371 & _6374;
    assign _6378 = _6375 & _6377;
    assign _6379 = _6378 ? _1707 : _2239;
    assign _6380 = _4780 ? _6379 : _2239;
    assign _217 = _6380;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2239 <= _1732;
        else
            _2239 <= _217;
    end
    assign _2236 = _2157[3:0];
    assign _2240 = { _2236,
                     _2239 };
    assign _6395 = _2235 + _6320;
    assign _6392 = _2235 + _6320;
    assign _6390 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6393 = _6390 ? _6392 : _2235;
    assign _2229 = _2227 == _1723;
    assign f_pkt_wr1 = f_rmw_go & _2229;
    assign _6383 = f_pkt_wr1 ? _1496 : f_pkt_wv1;
    assign _6385 = f_pkt_acc1 ? _3665 : _6383;
    assign _6387 = f_spec_we ? _1496 : _6385;
    assign _218 = _6387;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pkt_wv1 <= _1496;
        else
            f_pkt_wv1 <= _218;
    end
    assign _2208 = ~ f_pkt_wv1;
    assign _2231 = _2208 | f_pkt_wr1;
    assign _2203 = _2158 & _1857;
    assign f_pkt_push1 = _2202 & _2203;
    assign _2232 = f_pkt_push1 & _2231;
    assign f_pkt_acc1 = _2232 & _2258;
    assign _6396 = f_pkt_acc1 ? _6395 : _6393;
    assign _6398 = _6389 ? _1739 : _6396;
    assign _219 = _6398;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2235 <= _1739;
        else
            _2235 <= _219;
    end
    assign _2241 = _2235 < _2240;
    assign _2255 = _2241 & _2254;
    assign _2258 = _2255 & _2257;
    assign _2794 = ~ _2793;
    assign _2789 = ~ _2788;
    assign _6406 = _6389 ? _3665 : _2782;
    assign _6408 = _6404 ? _1496 : _6406;
    assign _220 = _6408;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2782 <= _1496;
        else
            _2782 <= _220;
    end
    assign _2778 = ~ _1857;
    assign _2779 = _2158 & _2778;
    assign _2783 = _2779 & _2782;
    assign _2785 = _2783 & _2784;
    assign _2790 = _2785 & _2789;
    assign _2795 = _2790 & _2794;
    assign f_pkt_tx_req1 = _2795 & _2258;
    assign _2805 = f_pkt_tx_req1 | _2798;
    assign _2806 = ~ _2805;
    assign _2771 = _2567 & _2272;
    assign _2772 = _2771 & f_pkt_wv0;
    assign _2802 = f_pkt_tx_req0 | _2772;
    assign _2803 = ~ _2802;
    assign _2804 = _2751 & _2803;
    assign _2807 = _2804 & _2806;
    assign f_pkt_gh = _2807 & _2810;
    assign _6410 = f_pkt_gh & _6409;
    assign _6414 = _6410 | _6413;
    assign _6416 = _6414 ? _1496 : _2810;
    assign _6418 = _1844 ? _3665 : _6416;
    assign _6420 = f_spec_we ? _1496 : _6418;
    assign _221 = _6420;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2810 <= _1496;
        else
            _2810 <= _221;
    end
    assign _6421 = _2810 | _3066;
    assign _222 = _6421;
    assign _1839 = _222 | _1838;
    assign _1840 = _1824 & _1839;
    assign _1841 = ~ _1840;
    assign _6425 = _1683 ? _1496 : _6423;
    assign _6426 = _4682 ? _6425 : _6423;
    assign _6423 = _6302 ? _3665 : _6317;
    assign _6427 = _4677 ? _6426 : _6423;
    assign _223 = _6427;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6317 <= _1496;
        else
            _6317 <= _223;
    end
    assign _6318 = ~ _6317;
    assign _6313 = _1691 == _3375;
    assign _6311 = _1683 & _1688;
    assign _6314 = _6311 & _6313;
    assign _6319 = _6314 & _6318;
    assign _6434 = _6319 ? _3665 : _6432;
    assign _6435 = _4682 ? _6434 : _6432;
    assign _1816 = _1691 == _3375;
    assign _1817 = _1690 & _1816;
    assign _6430 = _1817 ? _3665 : _1496;
    assign _6301 = _1691 == _3375;
    assign _6297 = _1681 == _1724;
    assign _6298 = _1678 & _6297;
    assign _6299 = _6298 & _1688;
    assign _6302 = _6299 & _6301;
    assign _6432 = _6302 ? _3665 : _6430;
    assign _6436 = _4677 ? _6435 : _6432;
    assign _224 = _6436;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1824 <= _1496;
        else
            _1824 <= _224;
    end
    assign _1842 = _1824 & _1841;
    assign _1844 = _1842 & _1843;
    assign _6437 = _1844 ? _1830 : _2662;
    assign _225 = _6437;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2662 <= _1739;
        else
            _2662 <= _225;
    end
    assign _2825 = f_pkt_g1 ? _2824 : _2662;
    assign _2828 = f_pkt_g0 ? _2827 : _2825;
    assign _2829 = f_rmw_go ? _2663 : _2828;
    assign _6438 = _2829[3:0];
    assign _226 = _6438;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3072 <= _2741;
        else
            _3072 <= _226;
    end
    always @* begin
        case (_3072)
        0:
            _3089 = _3073;
        1:
            _3089 = _3074;
        2:
            _3089 = _3075;
        3:
            _3089 = _3076;
        4:
            _3089 = _3077;
        5:
            _3089 = _3078;
        6:
            _3089 = _3079;
        7:
            _3089 = _3080;
        8:
            _3089 = _3081;
        9:
            _3089 = _3082;
        10:
            _3089 = _3083;
        11:
            _3089 = _3084;
        12:
            _3089 = _3085;
        13:
            _3089 = _3086;
        14:
            _3089 = _3087;
        default:
            _3089 = _3088;
        endcase
    end
    assign _6442 = _2793 ? _3089 : _6441;
    assign _227 = _6442;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6441 <= _1732;
        else
            _6441 <= _227;
    end
    assign _228 = _6441;
    assign _6003 = ~ _1857;
    assign _6004 = _2158 & _6003;
    assign _6005 = _6004 ? _228 : _5302;
    assign _6007 = _4532 ? _1730 : _6005;
    assign _6008 = _4527 ? _6007 : g_byte;
    assign _6443 = g_data_left_0 ? _6008 : g_byte;
    assign _6444 = _2093 ? g_byte : _6443;
    assign _6445 = _2184 ? _6444 : g_byte;
    assign _6446 = _2176 ? _6445 : g_byte;
    assign _6456 = _2080 ? _6455 : _6446;
    assign _229 = _6456;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_byte <= _1732;
        else
            g_byte <= _229;
    end
    assign _6608 = _4365 ? _6287 : g_byte;
    assign _6464 = _6463 ? f_eng_d : _6461;
    assign _6462 = _6458 ? f_eng_d : _6461;
    assign _6465 = _4431 ? _6464 : _6462;
    assign _6466 = _244 ? _6461 : _6465;
    assign _230 = _6466;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6461 <= _1732;
        else
            _6461 <= _230;
    end
    assign _5080 = f_rx_sr[0:0];
    assign _5082 = { _5080,
                     _1719 };
    assign _5078 = f_rx_sr[7:7];
    assign _5079 = { _1719,
                     _5078 };
    assign _5083 = f_rx_msb ? _5082 : _5079;
    assign _5073 = f_rx_sr[1:0];
    assign _5075 = { _5073,
                     _3036 };
    assign _5071 = f_rx_sr[7:6];
    assign _5072 = { _3036,
                     _5071 };
    assign _5076 = f_rx_msb ? _5075 : _5072;
    assign _5066 = f_rx_sr[2:0];
    assign _5068 = { _5066,
                     _3119 };
    assign _5064 = f_rx_sr[7:5];
    assign _5065 = { _3119,
                     _5064 };
    assign _5069 = f_rx_msb ? _5068 : _5065;
    assign _5059 = f_rx_sr[3:0];
    assign _5061 = { _5059,
                     _2741 };
    assign _5057 = f_rx_sr[7:4];
    assign _5058 = { _2741,
                     _5057 };
    assign _5062 = f_rx_msb ? _5061 : _5058;
    assign _5052 = f_rx_sr[4:0];
    assign _5054 = { _5052,
                     _1504 };
    assign _5050 = f_rx_sr[7:3];
    assign _5051 = { _1504,
                     _5050 };
    assign _5055 = f_rx_msb ? _5054 : _5051;
    assign _5045 = f_rx_sr[5:0];
    assign _5047 = { _5045,
                     _3594 };
    assign _5043 = f_rx_sr[7:2];
    assign _5044 = { _3594,
                     _5043 };
    assign _5048 = f_rx_msb ? _5047 : _5044;
    assign _5038 = f_rx_sr[6:0];
    assign _5040 = { _5038,
                     _1496 };
    assign _5036 = f_rx_sr[7:1];
    assign _5037 = { _1496,
                     _5036 };
    assign _5041 = f_rx_msb ? _5040 : _5037;
    assign _6470 = f_a_rx_op == _1724;
    assign _6472 = _6470 ? _3665 : f_rx_msb;
    assign _6468 = f_a_rx_op == _1723;
    assign _6474 = _6468 ? _1496 : _6472;
    assign _6475 = f_act_en ? _6474 : f_rx_msb;
    assign _231 = _6475;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_rx_msb <= _1496;
        else
            f_rx_msb <= _231;
    end
    assign _5034 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5029 = f_rx_n[2:0];
    assign _5030 = _1504 - _5029;
    always @* begin
        case (_5030)
        0:
            _5084 = _5034;
        1:
            _5084 = _5041;
        2:
            _5084 = _5048;
        3:
            _5084 = _5055;
        4:
            _5084 = _5062;
        5:
            _5084 = _5069;
        6:
            _5084 = _5076;
        default:
            _5084 = _5083;
        endcase
    end
    assign _6493 = _5814[3:0];
    assign _6492 = f_rx_sr[3:0];
    assign _6494 = { _6492,
                     _6493 };
    assign _6490 = _5814[1:0];
    assign _6489 = f_rx_sr[5:0];
    assign _6491 = { _6489,
                     _6490 };
    assign _6487 = _5814[0:0];
    assign _6486 = f_rx_sr[6:0];
    assign _6488 = { _6486,
                     _6487 };
    always @* begin
        case (_5808)
        0:
            _6495 = _6488;
        1:
            _6495 = _6491;
        2:
            _6495 = _6494;
        default:
            _6495 = _5814;
        endcase
    end
    assign _6483 = f_rx_sr[7:4];
    assign _6482 = _5814[3:0];
    assign _6484 = { _6482,
                     _6483 };
    assign _6480 = f_rx_sr[7:2];
    assign _6479 = _5814[1:0];
    assign _6481 = { _6479,
                     _6480 };
    assign _6477 = f_rx_sr[7:1];
    always @* begin
        case (_5808)
        0:
            _5813 = _3467;
        1:
            _5813 = _3468;
        2:
            _5813 = _3469;
        default:
            _5813 = _1730;
        endcase
    end
    assign _5793 = _5791[7:4];
    assign _5794 = { _2741,
                     _5793 };
    assign _5789 = _5787[7:2];
    assign _5790 = { _3594,
                     _5789 };
    assign _5785 = _5783[7:1];
    assign _5786 = { _1496,
                     _5785 };
    assign _5779 = _468[2:2];
    assign _5780 = { _5779,
                     _5779 };
    assign _5781 = { _5780,
                     _5780 };
    assign _5782 = { _5781,
                     _5781 };
    assign _5783 = f_pins_s ^ _5782;
    assign _5778 = _5775[0:0];
    assign _5787 = _5778 ? _5786 : _5783;
    assign _5777 = _5775[1:1];
    assign _5791 = _5777 ? _5790 : _5787;
    assign _5776 = _5775[2:2];
    assign _5795 = _5776 ? _5794 : _5791;
    assign _5814 = _5795 & _5813;
    assign _6476 = _5814[0:0];
    assign _6478 = { _6476,
                     _6477 };
    always @* begin
        case (_5808)
        0:
            _6485 = _6478;
        1:
            _6485 = _6481;
        2:
            _6485 = _6484;
        default:
            _6485 = _5814;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6496 = f_rx_sr;
        1:
            _6496 = _6485;
        2:
            _6496 = _6495;
        default:
            _6496 = f_rx_sr;
        endcase
    end
    assign _6497 = f_act_en ? _6496 : f_rx_sr;
    assign _232 = _6497;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_rx_sr <= _1732;
        else
            f_rx_sr <= _232;
    end
    assign _5085 = f_partial ? _5084 : f_rx_sr;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_eng_d <= _1732;
        else
            f_eng_d <= _5085;
    end
    assign _6463 = f_eng_wait & f_eng_push;
    assign _6598 = _6463 ? f_eng_wait : _1496;
    assign _6457 = ~ f_eng_wait;
    assign _6458 = _6457 & f_eng_push;
    assign _6596 = _6458 ? _3665 : f_eng_wait;
    assign _6585 = _6583[3:0];
    assign _5806 = _5802[4:3];
    assign _6510 = _1707[4:0];
    assign _6506 = _1788[3:0];
    assign _6508 = _6506 == _2681;
    assign _6503 = _1788[4:4];
    assign _6504 = ~ _6503;
    assign _6501 = _1788[5:5];
    assign _6499 = _1691 == _1504;
    assign _6500 = _1690 & _6499;
    assign _6502 = _6500 & _6501;
    assign _6505 = _6502 & _6504;
    assign _6509 = _6505 & _6508;
    assign _6511 = _6509 ? _6510 : _5802;
    assign _233 = _6511;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5802 <= _3119;
        else
            _5802 <= _233;
    end
    assign _5803 = _5802[2:0];
    assign _5775 = _5774[2:0];
    assign _5804 = _5775 == _5803;
    assign _5807 = _5804 ? _5806 : _3594;
    assign _5773 = _5765[39:35];
    assign _5772 = _5765[34:30];
    assign _5771 = _5765[29:25];
    assign _5770 = _5765[24:20];
    assign _5769 = _5765[19:15];
    assign _5768 = _5765[14:10];
    assign _5767 = _5765[9:5];
    assign _6525 = _1707[4:0];
    assign _6522 = _1788[2:0];
    assign _6524 = _6522 == _1504;
    assign _6526 = _6524 ? _6525 : _5764;
    assign _6527 = _6521 ? _6526 : _5764;
    assign _234 = _6527;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5764 <= _3119;
        else
            _5764 <= _234;
    end
    assign _6531 = _1707[4:0];
    assign _6528 = _1788[2:0];
    assign _6530 = _6528 == _3339;
    assign _6532 = _6530 ? _6531 : _5761;
    assign _6533 = _6521 ? _6532 : _5761;
    assign _235 = _6533;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5761 <= _3125;
        else
            _5761 <= _235;
    end
    assign _6537 = _1707[4:0];
    assign _6534 = _1788[2:0];
    assign _6536 = _6534 == _3345;
    assign _6538 = _6536 ? _6537 : _5758;
    assign _6539 = _6521 ? _6538 : _5758;
    assign _236 = _6539;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5758 <= _3131;
        else
            _5758 <= _236;
    end
    assign _6543 = _1707[4:0];
    assign _6540 = _1788[2:0];
    assign _6542 = _6540 == _3351;
    assign _6544 = _6542 ? _6543 : _5755;
    assign _6545 = _6521 ? _6544 : _5755;
    assign _237 = _6545;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5755 <= _3137;
        else
            _5755 <= _237;
    end
    assign _6549 = _1707[4:0];
    assign _6546 = _1788[2:0];
    assign _6548 = _6546 == _3357;
    assign _6550 = _6548 ? _6549 : _5752;
    assign _6551 = _6521 ? _6550 : _5752;
    assign _238 = _6551;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5752 <= _3143;
        else
            _5752 <= _238;
    end
    assign _6555 = _1707[4:0];
    assign _6552 = _1788[2:0];
    assign _6554 = _6552 == _3363;
    assign _6556 = _6554 ? _6555 : _5749;
    assign _6557 = _6521 ? _6556 : _5749;
    assign _239 = _6557;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5749 <= _3149;
        else
            _5749 <= _239;
    end
    assign _6561 = _1707[4:0];
    assign _6558 = _1788[2:0];
    assign _6560 = _6558 == _3369;
    assign _6562 = _6560 ? _6561 : _5746;
    assign _6563 = _6521 ? _6562 : _5746;
    assign _240 = _6563;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5746 <= _3155;
        else
            _5746 <= _240;
    end
    assign _6567 = _1707[4:0];
    assign _6564 = _1788[2:0];
    assign _6566 = _6564 == _3375;
    assign _6568 = _6566 ? _6567 : _5743;
    assign _6519 = _1788[3:3];
    assign _6520 = ~ _6519;
    assign _6517 = _1788[4:4];
    assign _6515 = _1788[5:5];
    assign _6513 = _1691 == _1504;
    assign _6514 = _1690 & _6513;
    assign _6516 = _6514 & _6515;
    assign _6518 = _6516 & _6517;
    assign _6521 = _6518 & _6520;
    assign _6569 = _6521 ? _6568 : _5743;
    assign _241 = _6569;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5743 <= _3161;
        else
            _5743 <= _241;
    end
    assign _5765 = { _5743,
                     _5746,
                     _5749,
                     _5752,
                     _5755,
                     _5758,
                     _5761,
                     _5764 };
    assign _5766 = _5765[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5774 = _5766;
        1:
            _5774 = _5767;
        2:
            _5774 = _5768;
        3:
            _5774 = _5769;
        4:
            _5774 = _5770;
        5:
            _5774 = _5771;
        6:
            _5774 = _5772;
        default:
            _5774 = _5773;
        endcase
    end
    assign _5796 = _5774[4:3];
    assign _5798 = _5796 == _3594;
    assign _5799 = ~ _5798;
    assign _5808 = _5799 ? _5796 : _5807;
    always @* begin
        case (_5808)
        0:
            _6582 = _3125;
        1:
            _6582 = _3131;
        2:
            _6582 = _3143;
        default:
            _6582 = _3167;
        endcase
    end
    assign _6577 = { gnd,
                     f_rx_n };
    assign _6583 = _6577 + _6582;
    assign _6584 = _3167 < _6583;
    assign _6587 = _6584 ? _2701 : _6585;
    assign _6573 = f_a_rx_op == _3627;
    assign _6575 = _6573 ? _2741 : f_rx_n;
    assign _6571 = f_a_rx_op == _1724;
    assign _6588 = _6571 ? _6587 : _6575;
    assign _6570 = f_a_rx_op == _1723;
    assign _6589 = _6570 ? _6587 : _6588;
    assign _6590 = f_act_en ? _6589 : f_rx_n;
    assign _242 = _6590;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_rx_n <= _2741;
        else
            f_rx_n <= _242;
    end
    assign _4418 = f_rx_n == _2741;
    assign _4419 = ~ _4418;
    assign _3463 = _1099[102:100];
    assign _3462 = _1093[102:100];
    assign _3461 = _1087[102:100];
    assign _3460 = _493[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3460;
        1:
            f_w_rx_pin = _3461;
        2:
            f_w_rx_pin = _3462;
        default:
            f_w_rx_pin = _3463;
        endcase
    end
    assign _4411 = f_w_rx_pin[0:0];
    assign _4410 = ~ f_entry_now;
    assign f_partial = _4410 & _4411;
    assign _4413 = ~ f_partial;
    assign _4420 = _4413 | _4419;
    assign _3455 = _1099[97:96];
    assign _3454 = _1093[97:96];
    assign _3453 = _1087[97:96];
    assign _3452 = _493[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3452;
        1:
            f_w_rx_op = _3453;
        2:
            f_w_rx_op = _3454;
        default:
            f_w_rx_op = _3455;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3594 : f_w_rx_op;
    assign _4408 = f_a_rx_op == _3627;
    assign _4409 = f_act_en & _4408;
    assign _4421 = _4409 & _4420;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_eng_push <= _1496;
        else
            f_eng_push <= _4421;
    end
    assign _4430 = f_eng_wait | f_eng_push;
    assign _4427 = _4365 | _4368;
    assign _4428 = ~ _4427;
    assign _4426 = ~ _4332;
    assign _4429 = _4426 & _4428;
    assign _4431 = _4429 & _4430;
    assign _6599 = _4431 ? _6598 : _6596;
    assign _5846 = _1638[6:6];
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6593 <= _1496;
        else
            _6593 <= f_viol_now;
    end
    assign _243 = _6593;
    assign _6594 = _243 & _5846;
    assign _244 = _6594;
    assign _6601 = _244 ? _1496 : _6599;
    assign _245 = _6601;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_eng_wait <= _1496;
        else
            f_eng_wait <= _245;
    end
    assign _6607 = f_eng_wait ? _6461 : f_eng_d;
    assign _6289 = _4365 & _4368;
    assign _6605 = _6289 ? _4365 : _1496;
    assign _4366 = _2158 & _1857;
    assign _4367 = ~ _4366;
    assign _2197 = ~ g_rx_push;
    assign _2191 = g_bitpos_0 + _3339;
    assign _2186 = ~ _2093;
    assign g_tx_bit_0 = _2176 & _2184;
    assign _2187 = g_tx_bit_0 & _2186;
    assign _2188 = _2187 & g_data_left_0;
    assign _2189 = _2134 | _2188;
    assign _2192 = _2189 ? _2191 : g_bitpos_0;
    assign _2194 = _2192 == _1504;
    assign _2195 = ~ _2194;
    assign _2153 = ~ _2143;
    assign _2152 = _2151 & _1857;
    assign _2154 = _2152 & _2153;
    assign _2196 = _2154 & _2195;
    assign _2198 = _2196 & _2197;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2201 <= _1496;
        else
            _2201 <= _2198;
    end
    assign _2144 = _2142 & _2143;
    assign _2145 = ~ _2144;
    assign _2139 = g_bitpos_0 == _3375;
    assign g_rx_push = _2134 & _2139;
    assign _2146 = g_rx_push & _2145;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_push_r <= _1496;
        else
            g_push_r <= _2146;
    end
    assign _2202 = g_push_r | _2201;
    assign _4368 = _2202 & _4367;
    assign _6283 = ~ _4365;
    assign _6284 = _6283 & _4368;
    assign _6603 = _6284 ? _3665 : _4365;
    assign _6606 = _4372 ? _6605 : _6603;
    assign _246 = _6606;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4365 <= _1496;
        else
            _4365 <= _246;
    end
    assign _4371 = _4365 | _4368;
    assign _4370 = ~ _4332;
    assign _4372 = _4370 & _4371;
    assign _6609 = _4372 ? _6608 : _6607;
    assign _6610 = _4332 ? g_byte_0 : _6609;
    assign _247 = _6610;
    assign _248 = _247;
    assign _5099 = { gnd,
                     _248 };
    assign _6611 = _5938 ? _1707 : _5097;
    assign _249 = _6611;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5097 <= _1732;
        else
            _5097 <= _249;
    end
    assign _6612 = _1788[15:15];
    assign _5937 = _1691 == _3357;
    assign _5938 = _1690 & _5937;
    assign _6613 = _5938 ? _6612 : _5094;
    assign _250 = _6613;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5094 <= _1496;
        else
            _5094 <= _250;
    end
    assign _5098 = { _5094,
                     _5097 };
    assign _5100 = _354 ? _5099 : _5098;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5114 <= _5296;
        else
            if (_5113)
                _5114 <= _5100;
    end
    assign _6619 = _5091 + _3125;
    assign _6616 = ~ f_tx_empty;
    assign _4554 = ~ _1857;
    assign _4555 = _2158 & _4554;
    assign _4556 = ~ _4555;
    assign _4557 = _4553 & _4556;
    assign _4547 = ~ _2272;
    assign _4548 = _2567 & _4547;
    assign _4549 = ~ _4548;
    assign _4550 = _4546 & _4549;
    assign _4558 = _4550 | _4557;
    assign _4508 = f_a_tx_op == _1724;
    assign _4506 = f_a_tx_op == _1723;
    assign _4509 = _4506 | _4508;
    assign _6614 = f_act_en & _4509;
    assign _6615 = _6614 | _4558;
    assign _251 = _6615;
    assign _6617 = _251 & _6616;
    assign _6620 = _6617 ? _6619 : _5091;
    assign _252 = _6620;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5091 <= _3119;
        else
            _5091 <= _252;
    end
    always @* begin
        case (_5091)
        0:
            _5301 = _5114;
        1:
            _5301 = _5120;
        2:
            _5301 = _5126;
        3:
            _5301 = _5132;
        4:
            _5301 = _5138;
        5:
            _5301 = _5144;
        6:
            _5301 = _5150;
        7:
            _5301 = _5156;
        8:
            _5301 = _5162;
        9:
            _5301 = _5168;
        10:
            _5301 = _5174;
        11:
            _5301 = _5180;
        12:
            _5301 = _5186;
        13:
            _5301 = _5192;
        14:
            _5301 = _5198;
        15:
            _5301 = _5204;
        16:
            _5301 = _5210;
        17:
            _5301 = _5216;
        18:
            _5301 = _5222;
        19:
            _5301 = _5228;
        20:
            _5301 = _5234;
        21:
            _5301 = _5240;
        22:
            _5301 = _5246;
        23:
            _5301 = _5252;
        24:
            _5301 = _5258;
        25:
            _5301 = _5264;
        26:
            _5301 = _5270;
        27:
            _5301 = _5276;
        28:
            _5301 = _5282;
        29:
            _5301 = _5288;
        30:
            _5301 = _5294;
        default:
            _5301 = _5300;
        endcase
    end
    assign _5302 = _5301[7:0];
    assign _5946 = ~ _2272;
    assign _5947 = _2567 & _5946;
    assign _5948 = _5947 ? _205 : _5302;
    assign _253 = _2762;
    assign _4520 = ~ _253;
    assign _4518 = ~ _2272;
    assign _4519 = _2567 & _4518;
    assign _4521 = _4519 ? _4520 : f_tx_empty;
    assign _5950 = _4521 ? _1730 : _5948;
    assign _6627 = g_byte_0[7:1];
    assign _6628 = { _4614,
                     _6627 };
    assign _6625 = g_byte_0[6:0];
    assign _6626 = { _6625,
                     _4614 };
    assign _6629 = _5945 ? _6628 : _6626;
    assign _6630 = _2543 ? _6629 : _6624;
    assign _6631 = _2530 ? _6630 : _6624;
    assign _6632 = _2503 ? _6631 : _6624;
    assign _6633 = _4623 ? _6624 : _6632;
    assign _6621 = g_data_left ? _5951 : g_byte_0;
    assign _6622 = _2502 ? g_byte_0 : _6621;
    assign _6623 = _2593 ? _6622 : g_byte_0;
    assign _6624 = _2585 ? _6623 : g_byte_0;
    assign _6634 = _2489 ? _6633 : _6624;
    assign _254 = _6634;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_byte_0 <= _1732;
        else
            g_byte_0 <= _254;
    end
    assign _4515 = g_bitpos == _1504;
    assign _4512 = ~ _2502;
    assign _4513 = _4512 & g_data_left;
    assign _4516 = _4513 & _4515;
    assign _5951 = _4516 ? _5950 : g_byte_0;
    assign _5952 = _5951[0:0];
    assign _5960 = { _5952,
                     _5953,
                     _5954,
                     _5955,
                     _5956,
                     _5957,
                     _5958,
                     _5959 };
    assign _5945 = _2271[5:5];
    assign _5961 = _5945 ? _5951 : _5960;
    assign _5962 = _5961[0:0];
    assign _6642 = g_bitpos + _3339;
    assign _6643 = _2543 ? _6642 : _6640;
    assign _6644 = _2530 ? _6643 : _6640;
    assign _6645 = _2503 ? _6644 : _6640;
    assign _6646 = _4623 ? _6640 : _6645;
    assign _6636 = g_bitpos + _3339;
    assign _6637 = g_data_left ? _6636 : g_bitpos;
    assign _6638 = _2502 ? g_bitpos : _6637;
    assign _6639 = _2593 ? _6638 : g_bitpos;
    assign _6640 = _2585 ? _6639 : g_bitpos;
    assign _6647 = _2489 ? _6646 : _6640;
    assign _6649 = _2551 ? _1504 : _6647;
    assign _255 = _6649;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_bitpos <= _1504;
        else
            g_bitpos <= _255;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5970 = _5962;
        1:
            _5970 = _5963;
        2:
            _5970 = _5964;
        3:
            _5970 = _5965;
        4:
            _5970 = _5966;
        5:
            _5970 = _5967;
        6:
            _5970 = _5968;
        default:
            _5970 = _5969;
        endcase
    end
    assign _5671 = _2271[7:7];
    assign _6660 = _350[0:0];
    assign _6661 = ~ _6660;
    assign _6656 = _1788[4:0];
    assign _6658 = _6656 == _3191;
    assign _6653 = _1788[5:5];
    assign _6655 = _6653 == _1496;
    assign _6659 = _6655 & _6658;
    assign _6662 = _6659 & _6661;
    assign _6663 = _6662 ? _1707 : _6652;
    assign _6664 = _4780 ? _6663 : _6652;
    assign _256 = _6664;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6652 <= _1732;
        else
            _6652 <= _256;
    end
    assign _6675 = _350[0:0];
    assign _6676 = ~ _6675;
    assign _6671 = _1788[4:0];
    assign _6673 = _6671 == _3197;
    assign _6668 = _1788[5:5];
    assign _6670 = _6668 == _1496;
    assign _6674 = _6670 & _6673;
    assign _6677 = _6674 & _6676;
    assign _6678 = _6677 ? _1707 : _6667;
    assign _6679 = _4780 ? _6678 : _6667;
    assign _257 = _6679;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6667 <= _1732;
        else
            _6667 <= _257;
    end
    assign _6690 = _350[0:0];
    assign _6691 = ~ _6690;
    assign _6686 = _1788[4:0];
    assign _6688 = _6686 == _3203;
    assign _6683 = _1788[5:5];
    assign _6685 = _6683 == _1496;
    assign _6689 = _6685 & _6688;
    assign _6692 = _6689 & _6691;
    assign _6693 = _6692 ? _1707 : _6682;
    assign _6694 = _4780 ? _6693 : _6682;
    assign _258 = _6694;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6682 <= _1732;
        else
            _6682 <= _258;
    end
    assign _6705 = _350[0:0];
    assign _6706 = ~ _6705;
    assign _6701 = _1788[4:0];
    assign _6703 = _6701 == _3209;
    assign _6698 = _1788[5:5];
    assign _6700 = _6698 == _1496;
    assign _6704 = _6700 & _6703;
    assign _6707 = _6704 & _6706;
    assign _6708 = _6707 ? _1707 : _6697;
    assign _6709 = _4780 ? _6708 : _6697;
    assign _259 = _6709;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6697 <= _1732;
        else
            _6697 <= _259;
    end
    assign _6817 = { _6697,
                     _6682,
                     _6667,
                     _6652 };
    assign _6810 = g_crc_0[30:0];
    assign _6812 = { _6810,
                     _1496 };
    assign _6803 = g_crc_0[31:31];
    assign _6804 = _4614 ^ _6803;
    assign _6806 = _6804 ? _6779 : _1696;
    assign _6800 = g_crc_0[30:0];
    assign _6802 = { _6800,
                     _1496 };
    assign _6807 = _6802 ^ _6806;
    assign _6792 = g_cnt[5:0];
    assign _6797 = _6792 < _6796;
    assign _6798 = ~ _6797;
    assign _6787 = g_cnt[15:6];
    assign _6789 = _6787 == _1508;
    assign _6790 = ~ _6789;
    assign _6786 = ~ _5622;
    assign _6791 = _6786 | _6790;
    assign _6799 = _6791 | _6798;
    assign _6808 = _6799 ? _6807 : _6785;
    assign _6809 = _2530 ? _6808 : _6785;
    assign _6813 = _5666 ? _6812 : _6809;
    assign _6814 = _2503 ? _6813 : _6785;
    assign _6815 = _4623 ? _6785 : _6814;
    assign _6720 = _350[0:0];
    assign _6721 = ~ _6720;
    assign _6716 = _1788[4:0];
    assign _6718 = _6716 == _3167;
    assign _6713 = _1788[5:5];
    assign _6715 = _6713 == _1496;
    assign _6719 = _6715 & _6718;
    assign _6722 = _6719 & _6721;
    assign _6723 = _6722 ? _1707 : _6712;
    assign _6724 = _4780 ? _6723 : _6712;
    assign _260 = _6724;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6712 <= _1732;
        else
            _6712 <= _260;
    end
    assign _6735 = _350[0:0];
    assign _6736 = ~ _6735;
    assign _6731 = _1788[4:0];
    assign _6733 = _6731 == _3173;
    assign _6728 = _1788[5:5];
    assign _6730 = _6728 == _1496;
    assign _6734 = _6730 & _6733;
    assign _6737 = _6734 & _6736;
    assign _6738 = _6737 ? _1707 : _6727;
    assign _6739 = _4780 ? _6738 : _6727;
    assign _261 = _6739;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6727 <= _1732;
        else
            _6727 <= _261;
    end
    assign _6750 = _350[0:0];
    assign _6751 = ~ _6750;
    assign _6746 = _1788[4:0];
    assign _6748 = _6746 == _3179;
    assign _6743 = _1788[5:5];
    assign _6745 = _6743 == _1496;
    assign _6749 = _6745 & _6748;
    assign _6752 = _6749 & _6751;
    assign _6753 = _6752 ? _1707 : _6742;
    assign _6754 = _4780 ? _6753 : _6742;
    assign _262 = _6754;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6742 <= _1732;
        else
            _6742 <= _262;
    end
    assign _6765 = _350[0:0];
    assign _6766 = ~ _6765;
    assign _6761 = _1788[4:0];
    assign _6763 = _6761 == _3185;
    assign _6758 = _1788[5:5];
    assign _6760 = _6758 == _1496;
    assign _6764 = _6760 & _6763;
    assign _6767 = _6764 & _6766;
    assign _6768 = _6767 ? _1707 : _6757;
    assign _6769 = _4780 ? _6768 : _6757;
    assign _263 = _6769;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6757 <= _1732;
        else
            _6757 <= _263;
    end
    assign _6779 = { _6757,
                     _6742,
                     _6727,
                     _6712 };
    assign _6776 = g_crc_0[31:31];
    assign _6777 = _5972 ^ _6776;
    assign _6780 = _6777 ? _6779 : _1696;
    assign _6773 = g_crc_0[30:0];
    assign _6775 = { _6773,
                     _1496 };
    assign _6781 = _6775 ^ _6780;
    assign _6770 = g_crc_0[30:0];
    assign _6772 = { _6770,
                     _1496 };
    assign _6782 = g_data_left ? _6781 : _6772;
    assign _6783 = _2502 ? g_crc_0 : _6782;
    assign _6784 = _2593 ? _6783 : g_crc_0;
    assign _6785 = _2585 ? _6784 : g_crc_0;
    assign _6816 = _2489 ? _6815 : _6785;
    assign _6818 = _2551 ? _6817 : _6816;
    assign _6820 = _3550 ? _1696 : _6818;
    assign _264 = _6820;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_crc_0 <= _1696;
        else
            g_crc_0 <= _264;
    end
    assign _5670 = g_crc_0[31:31];
    assign _5672 = _5670 ^ _5671;
    assign _5971 = g_data_left ? _5970 : _5672;
    assign _5972 = _2502 ? _4620 : _5971;
    assign _7166 = _5972 == g_last_0;
    assign _7164 = g_run == _1504;
    assign _7165 = ~ _7164;
    assign _7167 = _7165 & _7166;
    assign _7171 = _7167 ? _7170 : _3339;
    assign _7162 = _2493 == _1724;
    assign _7176 = _7162 ? _7175 : _7171;
    assign _6831 = _350[0:0];
    assign _6832 = ~ _6831;
    assign _6827 = _1788[4:0];
    assign _6829 = _6827 == _3155;
    assign _6824 = _1788[5:5];
    assign _6826 = _6824 == _1496;
    assign _6830 = _6826 & _6829;
    assign _6833 = _6830 & _6832;
    assign _6834 = _6833 ? _1707 : _6823;
    assign _6835 = _4780 ? _6834 : _6823;
    assign _265 = _6835;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6823 <= _1732;
        else
            _6823 <= _265;
    end
    assign _6905 = _6823[5:0];
    assign _6900 = g_left - _5592;
    assign _5664 = ~ g_data_left;
    assign _2552 = _2277[7:7];
    assign _6889 = _2272 & _2552;
    assign _6843 = _350[0:0];
    assign _6844 = ~ _6843;
    assign _6839 = _1788[4:0];
    assign _6841 = _6839 == _3227;
    assign _6836 = _1788[5:5];
    assign _6838 = _6836 == _1496;
    assign _6842 = _6838 & _6841;
    assign _6845 = _6842 & _6844;
    assign _6846 = _6845 ? _1707 : _5643;
    assign _6847 = _4780 ? _6846 : _5643;
    assign _266 = _6847;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5643 <= _1732;
        else
            _5643 <= _266;
    end
    assign _6855 = _350[0:0];
    assign _6856 = ~ _6855;
    assign _6851 = _1788[4:0];
    assign _6853 = _6851 == _3233;
    assign _6848 = _1788[5:5];
    assign _6850 = _6848 == _1496;
    assign _6854 = _6850 & _6853;
    assign _6857 = _6854 & _6856;
    assign _6858 = _6857 ? _1707 : _5640;
    assign _6859 = _4780 ? _6858 : _5640;
    assign _267 = _6859;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5640 <= _1732;
        else
            _5640 <= _267;
    end
    assign _5644 = { _5640,
                     _5643 };
    assign _6867 = _350[0:0];
    assign _6868 = ~ _6867;
    assign _6863 = _1788[4:0];
    assign _6865 = _6863 == _3215;
    assign _6860 = _1788[5:5];
    assign _6862 = _6860 == _1496;
    assign _6866 = _6862 & _6865;
    assign _6869 = _6866 & _6868;
    assign _6870 = _6869 ? _1707 : _5635;
    assign _6871 = _4780 ? _6870 : _5635;
    assign _268 = _6871;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5635 <= _1732;
        else
            _5635 <= _268;
    end
    assign _6879 = _350[0:0];
    assign _6880 = ~ _6879;
    assign _6875 = _1788[4:0];
    assign _6877 = _6875 == _3221;
    assign _6872 = _1788[5:5];
    assign _6874 = _6872 == _1496;
    assign _6878 = _6874 & _6877;
    assign _6881 = _6878 & _6880;
    assign _6882 = _6881 ? _1707 : _5632;
    assign _6883 = _4780 ? _6882 : _5632;
    assign _269 = _6883;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5632 <= _1732;
        else
            _5632 <= _269;
    end
    assign _5636 = { _5632,
                     _5635 };
    assign _5637 = _5629 ^ _5636;
    assign _5645 = _5637 & _5644;
    assign _5647 = _5645 == _1618;
    assign _5623 = ~ _5622;
    assign _5624 = _5623 | g_hunt;
    assign _5648 = _5624 & _5647;
    assign _6885 = _5648 ? _1496 : g_hunt;
    assign _6886 = _2503 ? _6885 : g_hunt;
    assign _6887 = _4623 ? g_hunt : _6886;
    assign _6888 = _2489 ? _6887 : g_hunt;
    assign _6890 = _2551 ? _6889 : _6888;
    assign _270 = _6890;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_hunt <= _1496;
        else
            g_hunt <= _270;
    end
    assign _5662 = ~ g_hunt;
    assign _5661 = _2489 & _2503;
    assign _5663 = _5661 & _5662;
    assign _5665 = _5663 & _5664;
    assign _5666 = _5665 & _2592;
    assign _6901 = _5666 ? _6900 : _6898;
    assign _6902 = _2503 ? _6901 : _6898;
    assign _6903 = _4623 ? _6898 : _6902;
    assign _6894 = g_left - _5592;
    assign _6895 = g_data_left ? g_left : _6894;
    assign _6896 = _2502 ? g_left : _6895;
    assign _6897 = _2593 ? _6896 : g_left;
    assign _6898 = _2585 ? _6897 : g_left;
    assign _6904 = _2489 ? _6903 : _6898;
    assign _6906 = _6892 ? _6905 : _6904;
    assign _6908 = _2551 ? _3036 : _6906;
    assign _271 = _6908;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_left <= _3036;
        else
            g_left <= _271;
    end
    assign _2591 = g_left == _3036;
    assign _2592 = ~ _2591;
    assign _6928 = _6927 ? _6925 : g_lim;
    assign _6929 = g_len_cap ? _6928 : g_lim;
    assign _272 = _6929;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_lim <= _1732;
        else
            g_lim <= _272;
    end
    assign _2527 = { _1732,
                     g_lim };
    assign _6937 = _350[0:0];
    assign _6938 = ~ _6937;
    assign _6933 = _1788[4:0];
    assign _6935 = _6933 == _3239;
    assign _6930 = _1788[5:5];
    assign _6932 = _6930 == _1496;
    assign _6936 = _6932 & _6935;
    assign _6939 = _6936 & _6938;
    assign _6940 = _6939 ? _1707 : _2521;
    assign _6941 = _4780 ? _6940 : _2521;
    assign _273 = _6941;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2521 <= _1732;
        else
            _2521 <= _273;
    end
    assign _6949 = _350[0:0];
    assign _6950 = ~ _6949;
    assign _6945 = _1788[4:0];
    assign _6947 = _6945 == _3245;
    assign _6942 = _1788[5:5];
    assign _6944 = _6942 == _1496;
    assign _6948 = _6944 & _6947;
    assign _6951 = _6948 & _6950;
    assign _6952 = _6951 ? _1707 : _2518;
    assign _6953 = _4780 ? _6952 : _2518;
    assign _274 = _6953;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2518 <= _1732;
        else
            _2518 <= _274;
    end
    assign _2522 = { _2518,
                     _2521 };
    assign _6955 = _2304 == _1723;
    assign _6956 = _6955 ? _2296 : g_prev;
    assign _6957 = _2489 ? _6956 : g_prev;
    assign _6959 = _2551 ? _3665 : _6957;
    assign _275 = _6959;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_prev <= vdd;
        else
            g_prev <= _275;
    end
    assign _4613 = _2296 == g_prev;
    assign _6961 = _6960 ? _2296 : _4609;
    assign _6962 = _2489 ? _4609 : _6961;
    assign _276 = _6962;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4609 <= _1496;
        else
            _4609 <= _276;
    end
    assign _4605 = ~ _2404;
    assign _2403 = ~ g_slip;
    assign _2398 = _2395[17:0];
    assign _2394 = 19'b0000000000000000000;
    assign _2392 = _2332 + _2334;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2395 <= _2394;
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
    assign _2368 = g_ph == _1618;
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
    assign _7046 = ~ g_hoff;
    assign _7043 = _2315 & _2303;
    assign _7044 = _7043 & _2306;
    assign _7045 = _7044 ? _2358 : g_hoff;
    assign _2426 = _2410 < g_ph;
    assign _2427 = ~ _2426;
    assign _2365 = g_ph - _8177;
    assign _7028 = g_ph + _8177;
    assign _7029 = _2430 ? _7028 : g_ph;
    assign _7030 = _2424 ? _2365 : _7029;
    assign _7032 = _2318 ? _1618 : _7030;
    assign _7033 = _2312 ? _2410 : _7032;
    assign _7035 = _7033 + _8177;
    assign _7011 = _7007 == _1573;
    assign _7003 = { gnd,
                     _2329 };
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7006 <= _1573;
        else
            _7006 <= _7003;
    end
    assign _6998 = 17'b00000000000000001;
    assign _6997 = { gnd,
                     _2329 };
    assign _6999 = _6997 - _6998;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7002 <= _1573;
        else
            _7002 <= _6999;
    end
    assign _6973 = _350[0:0];
    assign _6974 = ~ _6973;
    assign _6969 = _1788[4:0];
    assign _6971 = _6969 == _3131;
    assign _6966 = _1788[5:5];
    assign _6968 = _6966 == _1496;
    assign _6972 = _6968 & _6971;
    assign _6975 = _6972 & _6974;
    assign _6976 = _6975 ? _1707 : _6965;
    assign _6977 = _4780 ? _6976 : _6965;
    assign _277 = _6977;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6965 <= _1732;
        else
            _6965 <= _277;
    end
    assign _7015 = { gnd,
                     _6965 };
    assign _7017 = _7016[7:0];
    assign _7018 = _7013 ? _7017 : _6986;
    assign _7019 = _6983 ? _7018 : _6986;
    assign _7021 = _2551 ? _1732 : _7019;
    assign _278 = _7021;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6986 <= _1732;
        else
            _6986 <= _278;
    end
    assign _7014 = { gnd,
                     _6986 };
    assign _7016 = _7014 + _7015;
    assign _7022 = _7016[8:8];
    assign _7023 = _7013 ? _7022 : g_extra;
    assign _7024 = _6983 ? _7023 : g_extra;
    assign _7026 = _2551 ? _1496 : _7024;
    assign _279 = _7026;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_extra <= _1496;
        else
            g_extra <= _279;
    end
    assign _7007 = g_extra ? _7006 : _7002;
    assign _6993 = { gnd,
                     g_ph };
    assign _7008 = _6993 == _7007;
    assign _2429 = _2404 & _2428;
    assign _2430 = _2429 & g_hoff;
    assign _6991 = ~ _2430;
    assign _2423 = ~ g_hoff;
    assign _2422 = _2404 & _2421;
    assign _2424 = _2422 & _2423;
    assign _6990 = ~ _2424;
    assign _6992 = _6990 & _6991;
    assign _7009 = _6992 & _7008;
    assign _2316 = ~ _2306;
    assign _2317 = _2315 | _2316;
    assign _2318 = _2303 & _2317;
    assign _7012 = _2318 ? _7011 : _7009;
    assign _6988 = ~ _2312;
    assign _6987 = ~ _2280;
    assign _6989 = _6987 & _6988;
    assign _7013 = _6989 & _7012;
    assign _7037 = _7013 ? _1618 : _7035;
    assign _6982 = ~ _2280;
    assign _6979 = _2315 & _2303;
    assign _6978 = _2268 | _971;
    assign _6980 = _6978 | _6979;
    assign _6981 = _6980 | _2571;
    assign _6983 = _6981 & _6982;
    assign _7038 = _6983 ? _7037 : g_ph;
    assign _7040 = _2551 ? _1618 : _7038;
    assign _280 = _7040;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_ph <= _1618;
        else
            g_ph <= _280;
    end
    assign _2425 = g_ph < _2410;
    assign _2353 = _1933[7:7];
    assign _2352 = _1933[6:6];
    assign _2351 = _1933[5:5];
    assign _2350 = _1933[4:4];
    assign _2349 = _1933[3:3];
    assign _2348 = _1933[2:2];
    assign _2347 = _1933[1:1];
    assign _2346 = _1933[0:0];
    always @* begin
        case (_2284)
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
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2357 <= _1496;
        else
            _2357 <= _2354;
    end
    assign _2358 = _2357 == _2296;
    assign _2377 = ~ g_hoff;
    assign _2378 = _2377 & _2358;
    assign _2428 = _2378 ? _2427 : _2425;
    assign _2419 = _2382[17:0];
    assign _2417 = _2382[18:18];
    assign _2418 = ~ _2417;
    assign _2420 = { _2418,
                     _2419 };
    assign _2415 = _2412[17:0];
    assign _2406 = _2329[15:1];
    assign _2407 = { _1496,
                     _2406 };
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2410 <= _1618;
        else
            _2410 <= _2407;
    end
    assign _2412 = { gnd,
                     _2410,
                     _1723 };
    assign _2413 = _2412[18:18];
    assign _2414 = ~ _2413;
    assign _2416 = { _2414,
                     _2415 };
    assign _2421 = _2416 < _2420;
    assign _7041 = _2421 | _2428;
    assign _7042 = _2404 & _7041;
    assign _7047 = _7042 ? _7046 : _7045;
    assign _7048 = _2312 ? _2358 : _7047;
    assign _7050 = _2551 ? _1496 : _7048;
    assign _281 = _7050;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_hoff <= _1496;
        else
            g_hoff <= _281;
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
    assign _2334 = { _1504,
                     _2329 };
    assign _7058 = _350[0:0];
    assign _7059 = ~ _7058;
    assign _7054 = _1788[4:0];
    assign _7056 = _7054 == _3119;
    assign _7051 = _1788[5:5];
    assign _7053 = _7051 == _1496;
    assign _7057 = _7053 & _7056;
    assign _7060 = _7057 & _7059;
    assign _7061 = _7060 ? _1707 : _2328;
    assign _7062 = _4780 ? _7061 : _2328;
    assign _282 = _7062;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2328 <= _1732;
        else
            _2328 <= _282;
    end
    assign _7070 = _350[0:0];
    assign _7071 = ~ _7070;
    assign _7066 = _1788[4:0];
    assign _7068 = _7066 == _3125;
    assign _7063 = _1788[5:5];
    assign _7065 = _7063 == _1496;
    assign _7069 = _7065 & _7068;
    assign _7072 = _7069 & _7071;
    assign _7073 = _7072 ? _1707 : _2325;
    assign _7074 = _4780 ? _7073 : _2325;
    assign _283 = _7074;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2325 <= _1732;
        else
            _2325 <= _283;
    end
    assign _2329 = { _2325,
                     _2328 };
    assign _2330 = _2329[15:1];
    assign _2332 = { _3594,
                     _2330,
                     _3594 };
    assign _2335 = _2332 - _2334;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2338 <= _2394;
        else
            _2338 <= _2335;
    end
    assign _2339 = _2338[18:18];
    assign _2340 = ~ _2339;
    assign _2342 = { _2340,
                     _2341 };
    assign _2387 = _2342 < _2386;
    assign _2401 = _2387 & _2400;
    assign _971 = g_mode_0 == _3627;
    assign _2320 = _2268 | _971;
    assign _2319 = _2303 & _2306;
    assign _2321 = _2319 & _2320;
    assign _2402 = _2321 & _2401;
    assign _2404 = _2402 & _2403;
    assign _6960 = _2404 | _2312;
    assign _7076 = _6960 ? _3665 : _4603;
    assign _7078 = _2489 ? _1496 : _7076;
    assign _7080 = _2551 ? _1496 : _7078;
    assign _284 = _7080;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4603 <= _1496;
        else
            _4603 <= _284;
    end
    assign _4599 = ~ _2280;
    assign _4600 = _2306 & _4599;
    assign _4604 = _4600 & _4603;
    assign _4606 = _4604 & _4605;
    assign _4610 = _4606 ? _4609 : _2296;
    assign _4598 = _2304 == _1723;
    assign _4614 = _4598 ? _4613 : _4610;
    assign _5628 = g_sr[14:0];
    assign _5629 = { _5628,
                     _4614 };
    assign _7081 = _2503 ? _5629 : g_sr;
    assign _7082 = _4623 ? g_sr : _7081;
    assign _7083 = _2489 ? _7082 : g_sr;
    assign _7085 = _2551 ? _1618 : _7083;
    assign _285 = _7085;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_sr <= _1618;
        else
            g_sr <= _285;
    end
    assign _6920 = g_sr[3:0];
    assign _7093 = _350[0:0];
    assign _7094 = ~ _7093;
    assign _7089 = _1788[4:0];
    assign _7091 = _7089 == _3257;
    assign _7086 = _1788[5:5];
    assign _7088 = _7086 == _1496;
    assign _7092 = _7088 & _7091;
    assign _7095 = _7092 & _7094;
    assign _7096 = _7095 ? _1707 : _6918;
    assign _7097 = _4780 ? _7096 : _6918;
    assign _286 = _7097;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6918 <= _1732;
        else
            _6918 <= _286;
    end
    assign _6919 = _6918[3:0];
    assign _6921 = _6919 < _6920;
    assign _6922 = _6921 ? _6919 : _6920;
    assign _6924 = { _1496,
                     _6922,
                     _1504 };
    assign _2539 = _2538[5:0];
    assign _6914 = { _3594,
                     _2539 };
    assign _6925 = _6914 + _6924;
    assign _6926 = { _1732,
                     _6925 };
    assign _6927 = _6926 < _2522;
    assign _7143 = _6927 ? _3665 : g_len_known;
    assign _7105 = _350[0:0];
    assign _7106 = ~ _7105;
    assign _7101 = _1788[4:0];
    assign _7103 = _7101 == _3251;
    assign _7098 = _1788[5:5];
    assign _7100 = _7098 == _1496;
    assign _7104 = _7100 & _7103;
    assign _7107 = _7104 & _7106;
    assign _7108 = _7107 ? _1707 : _6795;
    assign _7109 = _4780 ? _7108 : _6795;
    assign _287 = _7109;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6795 <= _1732;
        else
            _6795 <= _287;
    end
    assign _6796 = _6795[5:0];
    assign _7129 = g_cnt[5:0];
    assign _7130 = _7129 == _6796;
    assign _7125 = g_cnt[15:6];
    assign _7127 = _7125 == _1508;
    assign _5622 = _2538[6:6];
    assign _7123 = ~ _5622;
    assign _7117 = _350[0:0];
    assign _7118 = ~ _7117;
    assign _7113 = _1788[4:0];
    assign _7115 = _7113 == _3161;
    assign _7110 = _1788[5:5];
    assign _7112 = _7110 == _1496;
    assign _7116 = _7112 & _7115;
    assign _7119 = _7116 & _7118;
    assign _7120 = _7119 ? _1707 : _2538;
    assign _7121 = _4780 ? _7120 : _2538;
    assign _288 = _7121;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2538 <= _1732;
        else
            _2538 <= _288;
    end
    assign _7122 = _2538[7:7];
    assign _7124 = _7122 & _7123;
    assign _7128 = _7124 & _7127;
    assign _7131 = _7128 & _7130;
    assign _7133 = _7131 ? _3665 : g_len_cap;
    assign _7134 = _2530 ? _7133 : g_len_cap;
    assign _7135 = _2503 ? _7134 : g_len_cap;
    assign _7136 = _4623 ? g_len_cap : _7135;
    assign _7137 = _2489 ? _7136 : g_len_cap;
    assign _7139 = g_len_cap ? _1496 : _7137;
    assign _7141 = _2551 ? _1496 : _7139;
    assign _289 = _7141;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_len_cap <= _1496;
        else
            g_len_cap <= _289;
    end
    assign _7144 = g_len_cap ? _7143 : g_len_known;
    assign _7146 = _2551 ? _1496 : _7144;
    assign _290 = _7146;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_len_known <= _1496;
        else
            g_len_known <= _290;
    end
    assign _2528 = g_len_known ? _2527 : _2522;
    assign _7154 = g_cnt + _8177;
    assign _7155 = _2530 ? _7154 : _7152;
    assign _2503 = ~ _2502;
    assign _7156 = _2503 ? _7155 : _7152;
    assign _7157 = _4623 ? _7152 : _7156;
    assign _7148 = g_cnt + _8177;
    assign _7149 = g_data_left ? _7148 : g_cnt;
    assign _7150 = _2502 ? g_cnt : _7149;
    assign _7151 = _2593 ? _7150 : g_cnt;
    assign _7152 = _2585 ? _7151 : g_cnt;
    assign _7158 = _2489 ? _7157 : _7152;
    assign _7160 = _2551 ? _1618 : _7158;
    assign _291 = _7160;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_cnt <= _1618;
        else
            g_cnt <= _291;
    end
    assign g_data_left = g_cnt < _2528;
    assign _2586 = _2502 | g_data_left;
    assign _2593 = _2586 | _2592;
    assign _7177 = _2593 ? _7176 : g_run;
    assign _7178 = _2585 ? _7177 : g_run;
    assign _7196 = _2489 ? _7195 : _7178;
    assign _7198 = _2551 ? _1504 : _7196;
    assign _292 = _7198;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_run <= _1504;
        else
            g_run <= _292;
    end
    assign _2501 = g_run == _2500;
    assign _7206 = _350[0:0];
    assign _7207 = ~ _7206;
    assign _7202 = _1788[4:0];
    assign _7204 = _7202 == _3149;
    assign _7199 = _1788[5:5];
    assign _7201 = _7199 == _1496;
    assign _7205 = _7201 & _7204;
    assign _7208 = _7205 & _7207;
    assign _7209 = _7208 ? _1707 : _2492;
    assign _7210 = _4780 ? _7209 : _2492;
    assign _293 = _7210;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2492 <= _1732;
        else
            _2492 <= _293;
    end
    assign _2493 = _2492[1:0];
    assign _2495 = _2493 == _3594;
    assign _2496 = ~ _2495;
    assign _2502 = _2496 & _2501;
    assign _4623 = _2502 & _4622;
    assign _7223 = _4623 ? _7212 : _7222;
    assign _7212 = _2312 ? _1496 : g_slip;
    assign _7224 = _2489 ? _7223 : _7212;
    assign _7226 = _2551 ? _1496 : _7224;
    assign _294 = _7226;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_slip <= _1496;
        else
            g_slip <= _294;
    end
    assign _2304 = _2271[4:3];
    assign _2306 = _2304 == _1724;
    assign _2302 = ~ _2280;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2299 <= _1496;
        else
            _2299 <= _2296;
    end
    assign _2292 = _438[7:7];
    assign _2291 = _438[6:6];
    assign _2290 = _438[5:5];
    assign _2289 = _438[4:4];
    assign _2288 = _438[3:3];
    assign _2287 = _438[2:2];
    assign _2286 = _438[1:1];
    assign _2285 = _438[0:0];
    assign _7234 = _350[0:0];
    assign _7235 = ~ _7234;
    assign _7230 = _1788[4:0];
    assign _7232 = _7230 == _3143;
    assign _7227 = _1788[5:5];
    assign _7229 = _7227 == _1496;
    assign _7233 = _7229 & _7232;
    assign _7236 = _7233 & _7235;
    assign _7237 = _7236 ? _1707 : _2283;
    assign _7238 = _4780 ? _7237 : _2283;
    assign _295 = _7238;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2283 <= _1732;
        else
            _2283 <= _295;
    end
    assign _2284 = _2283[5:3];
    always @* begin
        case (_2284)
        0:
            _2293 = _2285;
        1:
            _2293 = _2286;
        2:
            _2293 = _2287;
        3:
            _2293 = _2288;
        4:
            _2293 = _2289;
        5:
            _2293 = _2290;
        6:
            _2293 = _2291;
        default:
            _2293 = _2292;
        endcase
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2296 <= _1496;
        else
            _2296 <= _2293;
    end
    assign _2300 = _2296 ^ _2299;
    assign _2301 = _2272 & _2300;
    assign _2303 = _2301 & _2302;
    assign _2307 = _2303 & _2306;
    assign _2308 = _2307 & _2268;
    assign _2312 = _2308 & g_slip;
    assign _2575 = ~ _2312;
    assign _2583 = _2575 & _2582;
    assign _7246 = _350[0:0];
    assign _7247 = ~ _7246;
    assign _7242 = _1788[4:0];
    assign _7244 = _7242 == _3287;
    assign _7239 = _1788[5:5];
    assign _7241 = _7239 == _1496;
    assign _7245 = _7241 & _7244;
    assign _7248 = _7245 & _7247;
    assign _7249 = _7248 ? _1707 : _2277;
    assign _7250 = _4780 ? _7249 : _2277;
    assign _296 = _7250;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2277 <= _1732;
        else
            _2277 <= _296;
    end
    assign _2278 = _2277[3:3];
    assign _2279 = _2272 & _2278;
    assign _2274 = _2271[1:1];
    assign _2280 = _2274 | _2279;
    assign _2584 = _2280 ? _2487 : _2583;
    assign _2573 = ~ _2272;
    assign _2646 = f_pkt_addr0 < _1836;
    assign _2647 = ~ _2646;
    assign _2641 = { gnd,
                     _2625 };
    assign _7258 = _350[0:0];
    assign _7259 = ~ _7258;
    assign _7254 = _1788[4:0];
    assign _7256 = _7254 == _3263;
    assign _7251 = _1788[5:5];
    assign _7253 = _7251 == _1496;
    assign _7257 = _7253 & _7256;
    assign _7260 = _7257 & _7259;
    assign _7261 = _7260 ? _1707 : _2638;
    assign _7262 = _4780 ? _7261 : _2638;
    assign _297 = _7262;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2638 <= _1732;
        else
            _2638 <= _297;
    end
    assign _7270 = _350[0:0];
    assign _7271 = ~ _7270;
    assign _7266 = _1788[4:0];
    assign _7268 = _7266 == _3269;
    assign _7263 = _1788[5:5];
    assign _7265 = _7263 == _1496;
    assign _7269 = _7265 & _7268;
    assign _7272 = _7269 & _7271;
    assign _7273 = _7272 ? _1707 : _2634;
    assign _7274 = _4780 ? _7273 : _2634;
    assign _298 = _7274;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2634 <= _1732;
        else
            _2634 <= _298;
    end
    assign _2635 = _2634[3:0];
    assign _2639 = { _2635,
                     _2638 };
    assign _2640 = { gnd,
                     _2639 };
    assign f_pkt_addr0 = _2640 + _2641;
    assign _2643 = f_pkt_addr0[12:12];
    assign _2644 = ~ _2643;
    assign _7282 = _350[0:0];
    assign _7283 = ~ _7282;
    assign _7278 = _1788[4:0];
    assign _7280 = _7278 == _3275;
    assign _7275 = _1788[5:5];
    assign _7277 = _7275 == _1496;
    assign _7281 = _7277 & _7280;
    assign _7284 = _7281 & _7283;
    assign _7285 = _7284 ? _1707 : _2629;
    assign _7286 = _4780 ? _7285 : _2629;
    assign _299 = _7286;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2629 <= _1732;
        else
            _2629 <= _299;
    end
    assign _2626 = _2566[3:0];
    assign _2630 = { _2626,
                     _2629 };
    assign _7303 = _2625 + _6320;
    assign _7300 = _2625 + _6320;
    assign _7298 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7301 = _7298 ? _7300 : _2625;
    assign _7289 = f_pkt_g1 ? _1723 : _1724;
    assign _7291 = f_pkt_g0 ? _3594 : _7289;
    assign _300 = _7291;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2227 <= _3594;
        else
            _2227 <= _300;
    end
    assign _2619 = _2227 == _3594;
    assign _2223 = ~ _2222;
    assign f_rmw_go = _2211 & _2223;
    assign f_pkt_wr0 = f_rmw_go & _2619;
    assign _7293 = f_pkt_wr0 ? _1496 : f_pkt_wv0;
    assign _7295 = f_pkt_acc0 ? _3665 : _7293;
    assign _7297 = f_spec_we ? _1496 : _7295;
    assign _301 = _7297;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pkt_wv0 <= _1496;
        else
            f_pkt_wv0 <= _301;
    end
    assign _2617 = ~ f_pkt_wv0;
    assign _2621 = _2617 | f_pkt_wr0;
    assign _2612 = _2567 & _2272;
    assign f_pkt_push0 = _2611 & _2612;
    assign _2622 = f_pkt_push0 & _2621;
    assign f_pkt_acc0 = _2622 & _2648;
    assign _7304 = f_pkt_acc0 ? _7303 : _7301;
    assign _7306 = _6270 ? _1739 : _7304;
    assign _302 = _7306;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2625 <= _1739;
        else
            _2625 <= _302;
    end
    assign _2631 = _2625 < _2630;
    assign _2645 = _2631 & _2644;
    assign _2648 = _2645 & _2647;
    assign _7307 = ~ _2648;
    assign _7308 = _2762 | _7307;
    assign _303 = _7308;
    assign _2568 = ~ _2272;
    assign _2569 = _2567 & _2568;
    assign _2570 = _2315 & _2569;
    assign _2571 = _2570 & _303;
    assign _2572 = _2268 | _2571;
    assign _2574 = _2572 & _2573;
    assign _2585 = _2574 & _2584;
    assign _4544 = _2585 & _4516;
    assign _4546 = _4544 & _4545;
    assign _7309 = ~ _2272;
    assign _7310 = _2567 & _7309;
    assign _7311 = _7310 & _4546;
    assign _7315 = _7311 ? _1496 : _7313;
    assign _7317 = _6270 ? _1496 : _7315;
    assign _7319 = _6268 ? _1496 : _7317;
    assign _304 = _7319;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2762 <= _1496;
        else
            _2762 <= _304;
    end
    assign _2763 = ~ _2762;
    assign _2315 = g_mode_0 == _1723;
    assign _2758 = _2315 | _2268;
    assign _6270 = f_lane_cmd == _3339;
    assign _7321 = _6270 ? _3665 : _2756;
    assign _6266 = f_lane_cmd == _3357;
    assign _6264 = f_lane_cmd == _3345;
    assign _6267 = _6264 | _6266;
    assign _6268 = _6267 | _3409;
    assign _7323 = _6268 ? _1496 : _7321;
    assign _305 = _7323;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2756 <= _1496;
        else
            _2756 <= _305;
    end
    assign _2752 = ~ _2272;
    assign _7331 = _350[0:0];
    assign _7332 = ~ _7331;
    assign _7327 = _1788[4:0];
    assign _7329 = _7327 == _3281;
    assign _7324 = _1788[5:5];
    assign _7326 = _7324 == _1496;
    assign _7330 = _7326 & _7329;
    assign _7333 = _7330 & _7332;
    assign _7334 = _7333 ? _1707 : _2566;
    assign _7335 = _4780 ? _7334 : _2566;
    assign _306 = _7335;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2566 <= _1732;
        else
            _2566 <= _306;
    end
    assign _2567 = _2566[7:7];
    assign _2753 = _2567 & _2752;
    assign _2757 = _2753 & _2756;
    assign _2759 = _2757 & _2758;
    assign _2764 = _2759 & _2763;
    assign _2769 = _2764 & _2768;
    assign f_pkt_tx_req0 = _2769 & _2648;
    assign _2773 = f_pkt_tx_req0 | _2772;
    assign f_pkt_g0 = _2751 & _2773;
    assign _7336 = f_pkt_g0 & _2772;
    assign _7338 = _7336 | _7337;
    assign _7340 = _7338 | _7339;
    assign _7342 = f_spec_we ? _1496 : _7340;
    assign _307 = _7342;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2211 <= _1496;
        else
            _2211 <= _307;
    end
    assign _2750 = ~ _2211;
    assign _2213 = f_beat < _3357;
    assign f_fetch_rd = f_in_fetch & _2213;
    assign _2215 = f_fetch_rd | f_sweeping;
    assign _2222 = _2215 | f_store_we;
    assign _2749 = ~ _2222;
    assign _2751 = _2749 & _2750;
    assign _2777 = _2751 & _2776;
    assign f_pkt_g1 = _2777 & _2799;
    assign _7343 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7345 = _6389 ? _1496 : _7343;
    assign _7347 = _6404 ? _1496 : _7345;
    assign _308 = _7347;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2793 <= _1496;
        else
            _2793 <= _308;
    end
    assign _7707 = _2793 ? _3665 : _2788;
    assign _309 = _2788;
    assign _4531 = ~ _309;
    assign _4529 = ~ _1857;
    assign _4530 = _2158 & _4529;
    assign _4532 = _4530 ? _4531 : f_tx_empty;
    assign _4552 = ~ _4532;
    assign _7355 = g_bitpos_0 + _3339;
    assign _2126 = g_cnt_0[5:0];
    assign _2131 = _2126 < _2130;
    assign _2132 = ~ _2131;
    assign _2122 = g_cnt_0[15:6];
    assign _2124 = _2122 == _1508;
    assign _2125 = ~ _2124;
    assign _2133 = _2125 | _2132;
    assign _2134 = _2121 & _2133;
    assign _7356 = _2134 ? _7355 : _7353;
    assign _7357 = _2121 ? _7356 : _7353;
    assign _7358 = _2094 ? _7357 : _7353;
    assign _7359 = _4664 ? _7353 : _7358;
    assign _7349 = g_bitpos_0 + _3339;
    assign _7350 = g_data_left_0 ? _7349 : g_bitpos_0;
    assign _7351 = _2093 ? g_bitpos_0 : _7350;
    assign _7352 = _2184 ? _7351 : g_bitpos_0;
    assign _7353 = _2176 ? _7352 : g_bitpos_0;
    assign _7360 = _2080 ? _7359 : _7353;
    assign _7362 = _2142 ? _1504 : _7360;
    assign _310 = _7362;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_bitpos_0 <= _1504;
        else
            g_bitpos_0 <= _310;
    end
    assign _4526 = g_bitpos_0 == _1504;
    assign _7382 = _7381 ? _7379 : g_lim_0;
    assign _7383 = g_len_cap_0 ? _7382 : g_lim_0;
    assign _311 = _7383;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_lim_0 <= _1732;
        else
            g_lim_0 <= _311;
    end
    assign _2118 = { _1732,
                     g_lim_0 };
    assign _7391 = _350[1:1];
    assign _7392 = ~ _7391;
    assign _7387 = _1788[4:0];
    assign _7389 = _7387 == _3239;
    assign _7384 = _1788[5:5];
    assign _7386 = _7384 == _3665;
    assign _7390 = _7386 & _7389;
    assign _7393 = _7390 & _7392;
    assign _7394 = _7393 ? _1707 : _2112;
    assign _7395 = _4780 ? _7394 : _2112;
    assign _312 = _7395;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2112 <= _1732;
        else
            _2112 <= _312;
    end
    assign _7403 = _350[1:1];
    assign _7404 = ~ _7403;
    assign _7399 = _1788[4:0];
    assign _7401 = _7399 == _3245;
    assign _7396 = _1788[5:5];
    assign _7398 = _7396 == _3665;
    assign _7402 = _7398 & _7401;
    assign _7405 = _7402 & _7404;
    assign _7406 = _7405 ? _1707 : _2109;
    assign _7407 = _4780 ? _7406 : _2109;
    assign _313 = _7407;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2109 <= _1732;
        else
            _2109 <= _313;
    end
    assign _2113 = { _2109,
                     _2112 };
    assign _7374 = g_sr_0[3:0];
    assign _7415 = _350[1:1];
    assign _7416 = ~ _7415;
    assign _7411 = _1788[4:0];
    assign _7413 = _7411 == _3257;
    assign _7408 = _1788[5:5];
    assign _7410 = _7408 == _3665;
    assign _7414 = _7410 & _7413;
    assign _7417 = _7414 & _7416;
    assign _7418 = _7417 ? _1707 : _7372;
    assign _7419 = _4780 ? _7418 : _7372;
    assign _314 = _7419;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7372 <= _1732;
        else
            _7372 <= _314;
    end
    assign _7373 = _7372[3:0];
    assign _7375 = _7373 < _7374;
    assign _7376 = _7375 ? _7373 : _7374;
    assign _7378 = { _1496,
                     _7376,
                     _1504 };
    assign _2130 = _2129[5:0];
    assign _7368 = { _3594,
                     _2130 };
    assign _7379 = _7368 + _7378;
    assign _7380 = { _1732,
                     _7379 };
    assign _7381 = _7380 < _2113;
    assign _7453 = _7381 ? _3665 : g_len_known_0;
    assign _7427 = _350[1:1];
    assign _7428 = ~ _7427;
    assign _7423 = _1788[4:0];
    assign _7425 = _7423 == _3251;
    assign _7420 = _1788[5:5];
    assign _7422 = _7420 == _3665;
    assign _7426 = _7422 & _7425;
    assign _7429 = _7426 & _7428;
    assign _7430 = _7429 ? _1707 : _6183;
    assign _7431 = _4780 ? _7430 : _6183;
    assign _315 = _7431;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _6183 <= _1732;
        else
            _6183 <= _315;
    end
    assign _6184 = _6183[5:0];
    assign _7439 = g_cnt_0[5:0];
    assign _7440 = _7439 == _6184;
    assign _7435 = g_cnt_0[15:6];
    assign _7437 = _7435 == _1508;
    assign _7433 = ~ _5515;
    assign _7432 = _2129[7:7];
    assign _7434 = _7432 & _7433;
    assign _7438 = _7434 & _7437;
    assign _7441 = _7438 & _7440;
    assign _7443 = _7441 ? _3665 : g_len_cap_0;
    assign _7444 = _2121 ? _7443 : g_len_cap_0;
    assign _7445 = _2094 ? _7444 : g_len_cap_0;
    assign _7446 = _4664 ? g_len_cap_0 : _7445;
    assign _7447 = _2080 ? _7446 : g_len_cap_0;
    assign _7449 = g_len_cap_0 ? _1496 : _7447;
    assign _7451 = _2142 ? _1496 : _7449;
    assign _316 = _7451;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_len_cap_0 <= _1496;
        else
            g_len_cap_0 <= _316;
    end
    assign _7454 = g_len_cap_0 ? _7453 : g_len_known_0;
    assign _7456 = _2142 ? _1496 : _7454;
    assign _317 = _7456;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_len_known_0 <= _1496;
        else
            g_len_known_0 <= _317;
    end
    assign _2119 = g_len_known_0 ? _2118 : _2113;
    assign _7696 = g_cnt_0 + _8177;
    assign _2099 = ~ g_hunt_0;
    assign _2095 = _2080 & _2094;
    assign _2100 = _2095 & _2099;
    assign _2121 = _2100 & g_data_left_0;
    assign _7697 = _2121 ? _7696 : _7694;
    assign _7698 = _2094 ? _7697 : _7694;
    assign _7699 = _4664 ? _7694 : _7698;
    assign _7690 = g_cnt_0 + _8177;
    assign _7691 = g_data_left_0 ? _7690 : g_cnt_0;
    assign _7692 = _2093 ? g_cnt_0 : _7691;
    assign _7467 = _350[1:1];
    assign _7468 = ~ _7467;
    assign _7463 = _1788[4:0];
    assign _7465 = _7463 == _3155;
    assign _7460 = _1788[5:5];
    assign _7462 = _7460 == _3665;
    assign _7466 = _7462 & _7465;
    assign _7469 = _7466 & _7468;
    assign _7470 = _7469 ? _1707 : _7459;
    assign _7471 = _4780 ? _7470 : _7459;
    assign _318 = _7471;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7459 <= _1732;
        else
            _7459 <= _318;
    end
    assign _7685 = _7459[5:0];
    assign _7680 = g_left_0 - _5592;
    assign _5566 = ~ g_data_left_0;
    assign _2143 = _1862[7:7];
    assign _7669 = _1857 & _2143;
    assign _7479 = _350[1:1];
    assign _7480 = ~ _7479;
    assign _7475 = _1788[4:0];
    assign _7477 = _7475 == _3227;
    assign _7472 = _1788[5:5];
    assign _7474 = _7472 == _3665;
    assign _7478 = _7474 & _7477;
    assign _7481 = _7478 & _7480;
    assign _7482 = _7481 ? _1707 : _5536;
    assign _7483 = _4780 ? _7482 : _5536;
    assign _319 = _7483;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5536 <= _1732;
        else
            _5536 <= _319;
    end
    assign _7491 = _350[1:1];
    assign _7492 = ~ _7491;
    assign _7487 = _1788[4:0];
    assign _7489 = _7487 == _3233;
    assign _7484 = _1788[5:5];
    assign _7486 = _7484 == _3665;
    assign _7490 = _7486 & _7489;
    assign _7493 = _7490 & _7492;
    assign _7494 = _7493 ? _1707 : _5533;
    assign _7495 = _4780 ? _7494 : _5533;
    assign _320 = _7495;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5533 <= _1732;
        else
            _5533 <= _320;
    end
    assign _5537 = { _5533,
                     _5536 };
    assign _7503 = _350[1:1];
    assign _7504 = ~ _7503;
    assign _7499 = _1788[4:0];
    assign _7501 = _7499 == _3215;
    assign _7496 = _1788[5:5];
    assign _7498 = _7496 == _3665;
    assign _7502 = _7498 & _7501;
    assign _7505 = _7502 & _7504;
    assign _7506 = _7505 ? _1707 : _5528;
    assign _7507 = _4780 ? _7506 : _5528;
    assign _321 = _7507;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5528 <= _1732;
        else
            _5528 <= _321;
    end
    assign _7515 = _350[1:1];
    assign _7516 = ~ _7515;
    assign _7511 = _1788[4:0];
    assign _7513 = _7511 == _3221;
    assign _7508 = _1788[5:5];
    assign _7510 = _7508 == _3665;
    assign _7514 = _7510 & _7513;
    assign _7517 = _7514 & _7516;
    assign _7518 = _7517 ? _1707 : _5525;
    assign _7519 = _4780 ? _7518 : _5525;
    assign _322 = _7519;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _5525 <= _1732;
        else
            _5525 <= _322;
    end
    assign _5529 = { _5525,
                     _5528 };
    assign _7521 = _1889 == _1723;
    assign _7522 = _7521 ? _1881 : g_prev_0;
    assign _7523 = _2080 ? _7522 : g_prev_0;
    assign _7525 = _2142 ? _3665 : _7523;
    assign _323 = _7525;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _323;
    end
    assign _4654 = _1881 == g_prev_0;
    assign _7527 = _7526 ? _1881 : _4650;
    assign _7528 = _2080 ? _4650 : _7527;
    assign _324 = _7528;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4650 <= _1496;
        else
            _4650 <= _324;
    end
    assign _4646 = ~ _1992;
    assign _1991 = ~ g_slip_0;
    assign _1986 = _1983[17:0];
    assign _1980 = _1917 + _1919;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1983 <= _2394;
        else
            _1983 <= _1980;
    end
    assign _1984 = _1983[18:18];
    assign _1985 = ~ _1984;
    assign _1987 = { _1985,
                     _1986 };
    assign _1978 = _1970[17:0];
    assign _1976 = _1970[18:18];
    assign _1977 = ~ _1976;
    assign _1979 = { _1977,
                     _1978 };
    assign _1988 = _1979 < _1987;
    assign _1973 = _1970[17:0];
    assign _1968 = ~ _1948;
    assign _1967 = ~ _1966;
    assign _1969 = _1967 & _1968;
    assign _1963 = { gnd,
                     g_ph_0 };
    assign _1956 = g_ph_0 == _1618;
    assign _1957 = { _1956,
                     _1956 };
    assign _1958 = { _1957,
                     _1957 };
    assign _1959 = { _1958,
                     _1958 };
    assign _1960 = { _1959,
                     _1959 };
    assign _1961 = { _1960,
                     _1956 };
    assign _1954 = { gnd,
                     _1953 };
    assign _1962 = _1954 | _1961;
    assign _1947 = ~ _1946;
    assign _7612 = ~ g_hoff_0;
    assign _7609 = _1900 & _1888;
    assign _7610 = _7609 & _1891;
    assign _7611 = _7610 ? _1946 : g_hoff_0;
    assign _2014 = _1998 < g_ph_0;
    assign _2015 = ~ _2014;
    assign _1953 = g_ph_0 - _8177;
    assign _7594 = g_ph_0 + _8177;
    assign _7595 = _2018 ? _7594 : g_ph_0;
    assign _7596 = _2012 ? _1953 : _7595;
    assign _7598 = _1903 ? _1618 : _7596;
    assign _7599 = _1897 ? _1998 : _7598;
    assign _7601 = _7599 + _8177;
    assign _7577 = _7573 == _1573;
    assign _7569 = { gnd,
                     _1914 };
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7572 <= _1573;
        else
            _7572 <= _7569;
    end
    assign _7563 = { gnd,
                     _1914 };
    assign _7565 = _7563 - _6998;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7568 <= _1573;
        else
            _7568 <= _7565;
    end
    assign _7539 = _350[1:1];
    assign _7540 = ~ _7539;
    assign _7535 = _1788[4:0];
    assign _7537 = _7535 == _3131;
    assign _7532 = _1788[5:5];
    assign _7534 = _7532 == _3665;
    assign _7538 = _7534 & _7537;
    assign _7541 = _7538 & _7540;
    assign _7542 = _7541 ? _1707 : _7531;
    assign _7543 = _4780 ? _7542 : _7531;
    assign _325 = _7543;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7531 <= _1732;
        else
            _7531 <= _325;
    end
    assign _7581 = { gnd,
                     _7531 };
    assign _7583 = _7582[7:0];
    assign _7584 = _7579 ? _7583 : _7552;
    assign _7585 = _7549 ? _7584 : _7552;
    assign _7587 = _2142 ? _1732 : _7585;
    assign _326 = _7587;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _7552 <= _1732;
        else
            _7552 <= _326;
    end
    assign _7580 = { gnd,
                     _7552 };
    assign _7582 = _7580 + _7581;
    assign _7588 = _7582[8:8];
    assign _7589 = _7579 ? _7588 : g_extra_0;
    assign _7590 = _7549 ? _7589 : g_extra_0;
    assign _7592 = _2142 ? _1496 : _7590;
    assign _327 = _7592;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_extra_0 <= _1496;
        else
            g_extra_0 <= _327;
    end
    assign _7573 = g_extra_0 ? _7572 : _7568;
    assign _7559 = { gnd,
                     g_ph_0 };
    assign _7574 = _7559 == _7573;
    assign _2017 = _1992 & _2016;
    assign _2018 = _2017 & g_hoff_0;
    assign _7557 = ~ _2018;
    assign _2011 = ~ g_hoff_0;
    assign _2010 = _1992 & _2009;
    assign _2012 = _2010 & _2011;
    assign _7556 = ~ _2012;
    assign _7558 = _7556 & _7557;
    assign _7575 = _7558 & _7574;
    assign _1901 = ~ _1891;
    assign _1902 = _1900 | _1901;
    assign _1903 = _1888 & _1902;
    assign _7578 = _1903 ? _7577 : _7575;
    assign _7554 = ~ _1897;
    assign _7553 = ~ _1865;
    assign _7555 = _7553 & _7554;
    assign _7579 = _7555 & _7578;
    assign _7603 = _7579 ? _1618 : _7601;
    assign _7548 = ~ _1865;
    assign _7545 = _1900 & _1888;
    assign _7544 = _1853 | _985;
    assign _7546 = _7544 | _7545;
    assign _7547 = _7546 | _2162;
    assign _7549 = _7547 & _7548;
    assign _7604 = _7549 ? _7603 : g_ph_0;
    assign _7606 = _2142 ? _1618 : _7604;
    assign _328 = _7606;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_ph_0 <= _1618;
        else
            g_ph_0 <= _328;
    end
    assign _2013 = g_ph_0 < _1998;
    assign _1941 = _1933[7:7];
    assign _1940 = _1933[6:6];
    assign _1939 = _1933[5:5];
    assign _1938 = _1933[4:4];
    assign _1937 = _1933[3:3];
    assign _1936 = _1933[2:2];
    assign _1935 = _1933[1:1];
    assign _330 = pins_hn;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1933 <= _1732;
        else
            _1933 <= _330;
    end
    assign _1934 = _1933[0:0];
    always @* begin
        case (_1869)
        0:
            _1942 = _1934;
        1:
            _1942 = _1935;
        2:
            _1942 = _1936;
        3:
            _1942 = _1937;
        4:
            _1942 = _1938;
        5:
            _1942 = _1939;
        6:
            _1942 = _1940;
        default:
            _1942 = _1941;
        endcase
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1945 <= _1496;
        else
            _1945 <= _1942;
    end
    assign _1946 = _1945 == _1881;
    assign _1965 = ~ g_hoff_0;
    assign _1966 = _1965 & _1946;
    assign _2016 = _1966 ? _2015 : _2013;
    assign _2007 = _1970[17:0];
    assign _2005 = _1970[18:18];
    assign _2006 = ~ _2005;
    assign _2008 = { _2006,
                     _2007 };
    assign _2003 = _2000[17:0];
    assign _1994 = _1914[15:1];
    assign _1995 = { _1496,
                     _1994 };
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1998 <= _1618;
        else
            _1998 <= _1995;
    end
    assign _2000 = { gnd,
                     _1998,
                     _1723 };
    assign _2001 = _2000[18:18];
    assign _2002 = ~ _2001;
    assign _2004 = { _2002,
                     _2003 };
    assign _2009 = _2004 < _2008;
    assign _7607 = _2009 | _2016;
    assign _7608 = _1992 & _7607;
    assign _7613 = _7608 ? _7612 : _7611;
    assign _7614 = _1897 ? _1946 : _7613;
    assign _7616 = _2142 ? _1496 : _7614;
    assign _331 = _7616;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_hoff_0 <= _1496;
        else
            g_hoff_0 <= _331;
    end
    assign _1948 = g_hoff_0 & _1947;
    assign _1964 = _1948 ? _1963 : _1962;
    assign _1970 = { _1964,
                     _1969,
                     vdd };
    assign _1971 = _1970[18:18];
    assign _1972 = ~ _1971;
    assign _1974 = { _1972,
                     _1973 };
    assign _1926 = _1923[17:0];
    assign _1919 = { _1504,
                     _1914 };
    assign _7624 = _350[1:1];
    assign _7625 = ~ _7624;
    assign _7620 = _1788[4:0];
    assign _7622 = _7620 == _3119;
    assign _7617 = _1788[5:5];
    assign _7619 = _7617 == _3665;
    assign _7623 = _7619 & _7622;
    assign _7626 = _7623 & _7625;
    assign _7627 = _7626 ? _1707 : _1913;
    assign _7628 = _4780 ? _7627 : _1913;
    assign _332 = _7628;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1913 <= _1732;
        else
            _1913 <= _332;
    end
    assign _7636 = _350[1:1];
    assign _7637 = ~ _7636;
    assign _7632 = _1788[4:0];
    assign _7634 = _7632 == _3125;
    assign _7629 = _1788[5:5];
    assign _7631 = _7629 == _3665;
    assign _7635 = _7631 & _7634;
    assign _7638 = _7635 & _7637;
    assign _7639 = _7638 ? _1707 : _1910;
    assign _7640 = _4780 ? _7639 : _1910;
    assign _333 = _7640;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1910 <= _1732;
        else
            _1910 <= _333;
    end
    assign _1914 = { _1910,
                     _1913 };
    assign _1915 = _1914[15:1];
    assign _1917 = { _3594,
                     _1915,
                     _3594 };
    assign _1920 = _1917 - _1919;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1923 <= _2394;
        else
            _1923 <= _1920;
    end
    assign _1924 = _1923[18:18];
    assign _1925 = ~ _1924;
    assign _1927 = { _1925,
                     _1926 };
    assign _1975 = _1927 < _1974;
    assign _1989 = _1975 & _1988;
    assign _985 = g_mode == _3627;
    assign _1905 = _1853 | _985;
    assign _1904 = _1888 & _1891;
    assign _1906 = _1904 & _1905;
    assign _1990 = _1906 & _1989;
    assign _1992 = _1990 & _1991;
    assign _7526 = _1992 | _1897;
    assign _7642 = _7526 ? _3665 : _4644;
    assign _7644 = _2080 ? _1496 : _7642;
    assign _7646 = _2142 ? _1496 : _7644;
    assign _334 = _7646;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4644 <= _1496;
        else
            _4644 <= _334;
    end
    assign _4640 = ~ _1865;
    assign _4641 = _1891 & _4640;
    assign _4645 = _4641 & _4644;
    assign _4647 = _4645 & _4646;
    assign _4651 = _4647 ? _4650 : _1881;
    assign _4639 = _1889 == _1723;
    assign _4655 = _4639 ? _4654 : _4651;
    assign _7647 = _2094 ? _5522 : g_sr_0;
    assign _7648 = _4664 ? g_sr_0 : _7647;
    assign _7649 = _2080 ? _7648 : g_sr_0;
    assign _7651 = _2142 ? _1618 : _7649;
    assign _335 = _7651;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_sr_0 <= _1618;
        else
            g_sr_0 <= _335;
    end
    assign _5521 = g_sr_0[14:0];
    assign _5522 = { _5521,
                     _4655 };
    assign _5530 = _5522 ^ _5529;
    assign _5538 = _5530 & _5537;
    assign _5540 = _5538 == _1618;
    assign _7659 = _350[1:1];
    assign _7660 = ~ _7659;
    assign _7655 = _1788[4:0];
    assign _7657 = _7655 == _3161;
    assign _7652 = _1788[5:5];
    assign _7654 = _7652 == _3665;
    assign _7658 = _7654 & _7657;
    assign _7661 = _7658 & _7660;
    assign _7662 = _7661 ? _1707 : _2129;
    assign _7663 = _4780 ? _7662 : _2129;
    assign _336 = _7663;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2129 <= _1732;
        else
            _2129 <= _336;
    end
    assign _5515 = _2129[6:6];
    assign _5516 = ~ _5515;
    assign _5517 = _5516 | g_hunt_0;
    assign _5541 = _5517 & _5540;
    assign _7665 = _5541 ? _1496 : g_hunt_0;
    assign _7666 = _2094 ? _7665 : g_hunt_0;
    assign _7667 = _4664 ? g_hunt_0 : _7666;
    assign _7668 = _2080 ? _7667 : g_hunt_0;
    assign _7670 = _2142 ? _7669 : _7668;
    assign _337 = _7670;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_hunt_0 <= _1496;
        else
            g_hunt_0 <= _337;
    end
    assign _5564 = ~ g_hunt_0;
    assign _5563 = _2080 & _2094;
    assign _5565 = _5563 & _5564;
    assign _5567 = _5565 & _5566;
    assign _5568 = _5567 & _2183;
    assign _7681 = _5568 ? _7680 : _7678;
    assign _2094 = ~ _2093;
    assign _7682 = _2094 ? _7681 : _7678;
    assign _7683 = _4664 ? _7678 : _7682;
    assign _7674 = g_left_0 - _5592;
    assign _7675 = g_data_left_0 ? g_left_0 : _7674;
    assign _7676 = _2093 ? g_left_0 : _7675;
    assign _7677 = _2184 ? _7676 : g_left_0;
    assign _7678 = _2176 ? _7677 : g_left_0;
    assign _7684 = _2080 ? _7683 : _7678;
    assign _7686 = _7672 ? _7685 : _7684;
    assign _7688 = _2142 ? _3036 : _7686;
    assign _338 = _7688;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_left_0 <= _3036;
        else
            g_left_0 <= _338;
    end
    assign _2182 = g_left_0 == _3036;
    assign _2183 = ~ _2182;
    assign _2177 = _2093 | g_data_left_0;
    assign _2184 = _2177 | _2183;
    assign _7693 = _2184 ? _7692 : g_cnt_0;
    assign _7694 = _2176 ? _7693 : g_cnt_0;
    assign _7700 = _2080 ? _7699 : _7694;
    assign _7702 = _2142 ? _1618 : _7700;
    assign _339 = _7702;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_cnt_0 <= _1618;
        else
            g_cnt_0 <= _339;
    end
    assign g_data_left_0 = g_cnt_0 < _2119;
    assign _4523 = ~ _2093;
    assign _4524 = _4523 & g_data_left_0;
    assign _4527 = _4524 & _4526;
    assign _4551 = _2176 & _4527;
    assign _4553 = _4551 & _4552;
    assign _7703 = ~ _1857;
    assign _7704 = _2158 & _7703;
    assign _7705 = _7704 & _4553;
    assign _7709 = _7705 ? _1496 : _7707;
    assign _6389 = f_lane_cmd == _3363;
    assign _7711 = _6389 ? _1496 : _7709;
    assign _6402 = f_lane_cmd == _3357;
    assign _6400 = f_lane_cmd == _3369;
    assign _6403 = _6400 | _6402;
    assign _6404 = _6403 | _3409;
    assign _7713 = _6404 ? _1496 : _7711;
    assign _340 = _7713;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2788 <= _1496;
        else
            _2788 <= _340;
    end
    assign _7715 = _2788 | _7714;
    assign _341 = _7715;
    assign _2159 = ~ _1857;
    assign _7723 = _350[1:1];
    assign _7724 = ~ _7723;
    assign _7719 = _1788[4:0];
    assign _7721 = _7719 == _3281;
    assign _7716 = _1788[5:5];
    assign _7718 = _7716 == _3665;
    assign _7722 = _7718 & _7721;
    assign _7725 = _7722 & _7724;
    assign _7726 = _7725 ? _1707 : _2157;
    assign _7727 = _4780 ? _7726 : _2157;
    assign _342 = _7727;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2157 <= _1732;
        else
            _2157 <= _342;
    end
    assign _2158 = _2157[7:7];
    assign _2160 = _2158 & _2159;
    assign _2161 = _1900 & _2160;
    assign _2162 = _2161 & _341;
    assign _2163 = _1853 | _2162;
    assign _2165 = _2163 & _2164;
    assign _2176 = _2165 & _2175;
    assign _7745 = _2176 ? _7744 : g_run_0;
    assign _7763 = _2080 ? _7762 : _7745;
    assign _7765 = _2142 ? _1504 : _7763;
    assign _343 = _7765;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_run_0 <= _1504;
        else
            g_run_0 <= _343;
    end
    assign _2092 = g_run_0 == _2091;
    assign _7773 = _350[1:1];
    assign _7774 = ~ _7773;
    assign _7769 = _1788[4:0];
    assign _7771 = _7769 == _3149;
    assign _7766 = _1788[5:5];
    assign _7768 = _7766 == _3665;
    assign _7772 = _7768 & _7771;
    assign _7775 = _7772 & _7774;
    assign _7776 = _7775 ? _1707 : _2083;
    assign _7777 = _4780 ? _7776 : _2083;
    assign _344 = _7777;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2083 <= _1732;
        else
            _2083 <= _344;
    end
    assign _2084 = _2083[1:0];
    assign _2086 = _2084 == _3594;
    assign _2087 = ~ _2086;
    assign _2093 = _2087 & _2092;
    assign _4664 = _2093 & _4663;
    assign _7790 = _4664 ? _7779 : _7789;
    assign _7779 = _1897 ? _1496 : g_slip_0;
    assign _7791 = _2080 ? _7790 : _7779;
    assign _7793 = _2142 ? _1496 : _7791;
    assign _345 = _7793;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_slip_0 <= _1496;
        else
            g_slip_0 <= _345;
    end
    assign _1889 = _1856[4:3];
    assign _1891 = _1889 == _1724;
    assign _1887 = ~ _1865;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1884 <= _1496;
        else
            _1884 <= _1881;
    end
    assign _1877 = _438[7:7];
    assign _1876 = _438[6:6];
    assign _1875 = _438[5:5];
    assign _1874 = _438[4:4];
    assign _1873 = _438[3:3];
    assign _1872 = _438[2:2];
    assign _1871 = _438[1:1];
    assign _1870 = _438[0:0];
    assign _7801 = _350[1:1];
    assign _7802 = ~ _7801;
    assign _7797 = _1788[4:0];
    assign _7799 = _7797 == _3143;
    assign _7794 = _1788[5:5];
    assign _7796 = _7794 == _3665;
    assign _7800 = _7796 & _7799;
    assign _7803 = _7800 & _7802;
    assign _7804 = _7803 ? _1707 : _1868;
    assign _7805 = _4780 ? _7804 : _1868;
    assign _346 = _7805;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1868 <= _1732;
        else
            _1868 <= _346;
    end
    assign _1869 = _1868[5:3];
    always @* begin
        case (_1869)
        0:
            _1878 = _1870;
        1:
            _1878 = _1871;
        2:
            _1878 = _1872;
        3:
            _1878 = _1873;
        4:
            _1878 = _1874;
        5:
            _1878 = _1875;
        6:
            _1878 = _1876;
        default:
            _1878 = _1877;
        endcase
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1881 <= _1496;
        else
            _1881 <= _1878;
    end
    assign _1885 = _1881 ^ _1884;
    assign _1886 = _1857 & _1885;
    assign _1888 = _1886 & _1887;
    assign _1892 = _1888 & _1891;
    assign _1893 = _1892 & _1853;
    assign _1897 = _1893 & g_slip_0;
    assign _1898 = ~ _1897;
    assign _2042 = _1898 & _2041;
    assign _7813 = _350[1:1];
    assign _7814 = ~ _7813;
    assign _7809 = _1788[4:0];
    assign _7811 = _7809 == _3287;
    assign _7806 = _1788[5:5];
    assign _7808 = _7806 == _3665;
    assign _7812 = _7808 & _7811;
    assign _7815 = _7812 & _7814;
    assign _7816 = _7815 ? _1707 : _1862;
    assign _7817 = _4780 ? _7816 : _1862;
    assign _347 = _7817;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1862 <= _1732;
        else
            _1862 <= _347;
    end
    assign _1863 = _1862[3:3];
    assign _1864 = _1857 & _1863;
    assign _1859 = _1856[1:1];
    assign _1865 = _1859 | _1864;
    assign _2079 = _1865 ? _2078 : _2042;
    assign _7825 = _350[1:1];
    assign _7826 = ~ _7825;
    assign _7821 = _1788[4:0];
    assign _7823 = _7821 == _3137;
    assign _7818 = _1788[5:5];
    assign _7820 = _7818 == _3665;
    assign _7824 = _7820 & _7823;
    assign _7827 = _7824 & _7826;
    assign _7828 = _7827 ? _1707 : _1856;
    assign _7829 = _4780 ? _7828 : _1856;
    assign _348 = _7829;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1856 <= _1732;
        else
            _1856 <= _348;
    end
    assign _1857 = _1856[0:0];
    assign _1853 = g_mode == _1724;
    assign _1858 = _1853 & _1857;
    assign _2080 = _1858 & _2079;
    assign _7893 = _2080 ? _7892 : _7839;
    assign _2151 = f_lane_cmd == _3369;
    assign _7895 = _2151 ? _3594 : _7893;
    assign _7672 = f_lane_cmd == _3375;
    assign _7902 = _7672 ? _7901 : _7895;
    assign _2142 = f_lane_cmd == _3363;
    assign _7909 = _2142 ? _7908 : _7902;
    assign _3508 = f_lane_cmd == _3357;
    assign _3509 = _3508 | _3409;
    assign _7911 = _3509 ? _3594 : _7909;
    assign _349 = _7911;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_mode <= _3594;
        else
            g_mode <= _349;
    end
    assign _1900 = g_mode == _1723;
    assign _2784 = _1900 | _1853;
    assign _7912 = { _2784,
                     _2758 };
    assign _350 = _7912;
    assign _7920 = _350[0:0];
    assign _7921 = ~ _7920;
    assign _7916 = _1788[4:0];
    assign _7918 = _7916 == _3137;
    assign _7913 = _1788[5:5];
    assign _7915 = _7913 == _1496;
    assign _7919 = _7915 & _7918;
    assign _7922 = _7919 & _7921;
    assign _7923 = _7922 ? _1707 : _2271;
    assign _4779 = _1691 == _3369;
    assign _4780 = _1690 & _4779;
    assign _7924 = _4780 ? _7923 : _2271;
    assign _351 = _7924;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2271 <= _1732;
        else
            _2271 <= _351;
    end
    assign _2272 = _2271[0:0];
    assign _3532 = ~ _2272;
    assign _3533 = _2268 & _3532;
    assign _3535 = _3533 & _3534;
    assign _3537 = _3535 & _3536;
    assign _3541 = _3537 & _3540;
    assign _3542 = _3541 & _2488;
    assign _3545 = _3542 & _3544;
    assign _7938 = _3545 ? _3594 : _7936;
    assign _7992 = _2489 ? _7991 : _7938;
    assign _2560 = f_lane_cmd == _3345;
    assign _7994 = _2560 ? _3594 : _7992;
    assign _6892 = f_lane_cmd == _3351;
    assign _8001 = _6892 ? _8000 : _7994;
    assign _2551 = f_lane_cmd == _3339;
    assign _8008 = _2551 ? _8007 : _8001;
    assign _3447 = _1099[90:88];
    assign _3446 = _1093[90:88];
    assign _3445 = _1087[90:88];
    assign _3444 = _493[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3444;
        1:
            f_w_tx_pin = _3445;
        2:
            f_w_tx_pin = _3446;
        default:
            f_w_tx_pin = _3447;
        endcase
    end
    assign _3440 = _1099[87:87];
    assign _3439 = _1093[87:87];
    assign _3438 = _1087[87:87];
    assign _3437 = _493[87:87];
    always @* begin
        case (f_winner)
        0:
            _3441 = _3437;
        1:
            _3441 = _3438;
        2:
            _3441 = _3439;
        default:
            _3441 = _3440;
        endcase
    end
    assign _7925 = ~ _3441;
    assign _7926 = _1635 & _7925;
    assign _7928 = _7926 ? f_w_tx_pin : _1504;
    assign f_lane_cmd = _7928;
    assign _3549 = f_lane_cmd == _3357;
    assign _3550 = _3549 | _3409;
    assign _8010 = _3550 ? _3594 : _8008;
    assign _353 = _8010;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_mode_0 <= _3594;
        else
            g_mode_0 <= _353;
    end
    assign _2268 = g_mode_0 == _1724;
    assign _2273 = _2268 & _2272;
    assign _2489 = _2273 & _2488;
    assign _2504 = _2489 & _2503;
    assign _2509 = _2504 & _2508;
    assign _2530 = _2509 & g_data_left;
    assign _2543 = _2530 & _2542;
    assign g_rx_push_0 = _2543 & _2548;
    assign _2555 = g_rx_push_0 & _2554;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            g_push_r_0 <= _1496;
        else
            g_push_r_0 <= _2555;
    end
    assign _2611 = g_push_r_0 | _2610;
    assign _4332 = _2611 & _4331;
    assign _5875 = _4332 | _4372;
    assign _4333 = _1638[3:3];
    assign _5876 = _4333 & _5875;
    assign _354 = _5876;
    assign _5105 = _354 | _5104;
    assign _5107 = _5105 & _5106;
    assign _8011 = _5107 ^ _6617;
    assign _8017 = _8011 ? _8016 : _355;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8020 <= _3036;
        else
            _8020 <= _8017;
    end
    assign _355 = _8020;
    assign f_tx_empty = _355 == _3036;
    assign _8027 = ~ f_tx_empty;
    assign _8029 = _8027 & f_tx_head_mark;
    assign _8024 = f_a_tx_op == _1724;
    assign _4503 = _564[28:27];
    assign _4501 = _1099[95:94];
    assign _4500 = _1093[95:94];
    assign _4499 = _1087[95:94];
    assign _4498 = _493[95:94];
    always @* begin
        case (f_winner)
        0:
            _4502 = _4498;
        1:
            _4502 = _4499;
        2:
            _4502 = _4500;
        default:
            _4502 = _4501;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4503 : _4502;
    assign _8022 = f_a_tx_op == _1723;
    assign _8025 = _8022 | _8024;
    assign _8026 = f_act_en & _8025;
    assign _8030 = _8026 ? _8029 : f_tx_last;
    assign _356 = _8030;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tx_last <= _1496;
        else
            f_tx_last <= _356;
    end
    assign _1221 = _1087[62:62];
    assign _1220 = _1218 == _2741;
    assign _1222 = _1220 & _1221;
    assign _1223 = _1222 & f_tx_last;
    assign _1224 = ~ _1223;
    assign _1218 = _1087[61:58];
    always @* begin
        case (_1218)
        0:
            _1225 = _1224;
        1:
            _1225 = _899;
        2:
            _1225 = _903;
        3:
            _1225 = _907;
        4:
            _1225 = f_tx_empty;
        5:
            _1225 = _911;
        6:
            _1225 = f_flag6;
        7:
            _1225 = f_match_a;
        8:
            _1225 = _971;
        9:
            _1225 = _974;
        10:
            _1225 = _977;
        11:
            _1225 = _980;
        12:
            _1225 = _985;
        13:
            _1225 = f_flag13;
        14:
            _1225 = _1011;
        default:
            _1225 = f_flag15;
        endcase
    end
    assign _1226 = _1225 ^ _1221;
    assign _1213 = _1087[57:42];
    assign _1215 = _1213 == _1493;
    assign _1203 = _389[105:90];
    assign _1202 = _488[105:90];
    assign _1200 = f_beat == _3345;
    assign _1201 = f_in_fetch & _1200;
    assign _1204 = _1201 ? _1203 : _1202;
    assign _1205 = { gnd,
                     _1204 };
    assign _1206 = _1205 + _1188;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1209 <= _1573;
        else
            _1209 <= _1206;
    end
    assign _1210 = _1209 < _1135;
    assign _1211 = ~ _1210;
    assign _1195 = _1087[41:26];
    assign _1197 = _1195 == _1618;
    assign _1188 = { _1552,
                     _1187 };
    assign _1140 = _389[89:74];
    assign _1139 = _488[89:74];
    assign _1137 = f_beat == _3345;
    assign _1138 = f_in_fetch & _1137;
    assign _1141 = _1138 ? _1140 : _1139;
    assign _1142 = { gnd,
                     _1141 };
    assign _1189 = _1142 + _1188;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1192 <= _1573;
        else
            _1192 <= _1189;
    end
    assign _1135 = { gnd,
                     _1132 };
    assign _1193 = _1135 < _1192;
    assign _1194 = ~ _1193;
    assign _1198 = _1194 | _1197;
    assign _1212 = _1198 & _1211;
    assign _8060 = { _1511,
                     _8059 };
    assign _8053 = f_pre_fix & f_tick;
    assign _8054 = { _8180,
                     _8053 };
    assign _8050 = _529 + _8177;
    assign _8046 = _529 == _1493;
    assign _8047 = ~ _8046;
    assign _8048 = f_tick & _8047;
    assign _8051 = _8048 ? _8050 : _529;
    assign _8043 = f_ent_rst[2:2];
    assign _8044 = f_pre_fix & _8043;
    assign _8055 = _8044 ? _8054 : _8051;
    assign _8038 = f_a_rst[2:2];
    assign _8039 = f_act_en & _8038;
    assign _8061 = _8039 ? _8060 : _8055;
    assign _8063 = _3406 ? _1618 : _8061;
    assign _357 = _8063;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _529 <= _1618;
        else
            _529 <= _357;
    end
    assign _1472 = _1442[0:0];
    assign _1474 = _1472 ? _847 : _1504;
    assign _1469 = _1442[1:1];
    assign _1471 = _1469 ? _814 : _1504;
    assign _1475 = _1471 < _1474;
    assign _1476 = _1475 ? _1474 : _1471;
    assign _1464 = _1442[2:2];
    assign _1466 = _1464 ? _779 : _1504;
    assign _1461 = _1442[3:3];
    assign _1463 = _1461 ? _746 : _1504;
    assign _1467 = _1463 < _1466;
    assign _1468 = _1467 ? _1466 : _1463;
    assign _1477 = _1468 < _1476;
    assign _1478 = _1477 ? _1476 : _1468;
    assign _1454 = _1442[4:4];
    assign _1456 = _1454 ? _709 : _1504;
    assign _1451 = _1442[5:5];
    assign _1453 = _1451 ? _676 : _1504;
    assign _1457 = _1453 < _1456;
    assign _1458 = _1457 ? _1456 : _1453;
    assign _1446 = _1442[6:6];
    assign _1448 = _1446 ? _641 : _1504;
    assign _1441 = _389[39:32];
    assign _1440 = _482[39:32];
    assign _1438 = f_beat == _3357;
    assign _1439 = f_in_fetch & _1438;
    assign _1442 = _1439 ? _1441 : _1440;
    assign _1443 = _1442[7:7];
    assign _1445 = _1443 ? _608 : _1504;
    assign _1449 = _1445 < _1448;
    assign _1450 = _1449 ? _1448 : _1445;
    assign _1459 = _1450 < _1458;
    assign _1460 = _1459 ? _1458 : _1450;
    assign _1479 = _1460 < _1478;
    assign _1480 = _1479 ? _1478 : _1460;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_adjage3 <= _1504;
        else
            f_adjage3 <= _1480;
    end
    assign _1336 = _1306[0:0];
    assign _1338 = _1336 ? _847 : _1504;
    assign _1333 = _1306[1:1];
    assign _1335 = _1333 ? _814 : _1504;
    assign _1339 = _1335 < _1338;
    assign _1340 = _1339 ? _1338 : _1335;
    assign _1328 = _1306[2:2];
    assign _1330 = _1328 ? _779 : _1504;
    assign _1325 = _1306[3:3];
    assign _1327 = _1325 ? _746 : _1504;
    assign _1331 = _1327 < _1330;
    assign _1332 = _1331 ? _1330 : _1327;
    assign _1341 = _1332 < _1340;
    assign _1342 = _1341 ? _1340 : _1332;
    assign _1318 = _1306[4:4];
    assign _1320 = _1318 ? _709 : _1504;
    assign _1315 = _1306[5:5];
    assign _1317 = _1315 ? _676 : _1504;
    assign _1321 = _1317 < _1320;
    assign _1322 = _1321 ? _1320 : _1317;
    assign _1310 = _1306[6:6];
    assign _1312 = _1310 ? _641 : _1504;
    assign _1305 = _389[55:48];
    assign _8066 = f_beat == _3351;
    assign _8067 = _8066 ? _389 : _485;
    assign _8064 = _426 == _1723;
    assign _8068 = _8064 ? _8067 : _485;
    assign _358 = _8068;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _485 <= _1810;
        else
            _485 <= _358;
    end
    assign _1304 = _485[55:48];
    assign _1302 = f_beat == _3351;
    assign _1303 = f_in_fetch & _1302;
    assign _1306 = _1303 ? _1305 : _1304;
    assign _1307 = _1306[7:7];
    assign _1309 = _1307 ? _608 : _1504;
    assign _1313 = _1309 < _1312;
    assign _1314 = _1313 ? _1312 : _1309;
    assign _1323 = _1314 < _1322;
    assign _1324 = _1323 ? _1322 : _1314;
    assign _1343 = _1324 < _1342;
    assign _1344 = _1343 ? _1342 : _1324;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_adjage2 <= _1504;
        else
            f_adjage2 <= _1344;
    end
    assign _1179 = _1149[0:0];
    assign _1181 = _1179 ? _847 : _1504;
    assign _1176 = _1149[1:1];
    assign _1178 = _1176 ? _814 : _1504;
    assign _1182 = _1178 < _1181;
    assign _1183 = _1182 ? _1181 : _1178;
    assign _1171 = _1149[2:2];
    assign _1173 = _1171 ? _779 : _1504;
    assign _1168 = _1149[3:3];
    assign _1170 = _1168 ? _746 : _1504;
    assign _1174 = _1170 < _1173;
    assign _1175 = _1174 ? _1173 : _1170;
    assign _1184 = _1175 < _1183;
    assign _1185 = _1184 ? _1183 : _1175;
    assign _1161 = _1149[4:4];
    assign _1163 = _1161 ? _709 : _1504;
    assign _1158 = _1149[5:5];
    assign _1160 = _1158 ? _676 : _1504;
    assign _1164 = _1160 < _1163;
    assign _1165 = _1164 ? _1163 : _1160;
    assign _1153 = _1149[6:6];
    assign _1155 = _1153 ? _641 : _1504;
    assign _1148 = _389[71:64];
    assign _8071 = f_beat == _3345;
    assign _8072 = _8071 ? _389 : _488;
    assign _8069 = _426 == _1723;
    assign _8073 = _8069 ? _8072 : _488;
    assign _359 = _8073;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _488 <= _1810;
        else
            _488 <= _359;
    end
    assign _1147 = _488[71:64];
    assign _1145 = f_beat == _3345;
    assign _1146 = f_in_fetch & _1145;
    assign _1149 = _1146 ? _1148 : _1147;
    assign _1150 = _1149[7:7];
    assign _1152 = _1150 ? _608 : _1504;
    assign _1156 = _1152 < _1155;
    assign _1157 = _1156 ? _1155 : _1152;
    assign _1166 = _1157 < _1165;
    assign _1167 = _1166 ? _1165 : _1157;
    assign _1186 = _1167 < _1185;
    assign _1187 = _1186 ? _1185 : _1167;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_adjage1 <= _1504;
        else
            f_adjage1 <= _1187;
    end
    assign _845 = { _3594,
                    f_tick };
    assign _842 = { _3594,
                    f_tick };
    assign _839 = f_tage0 + _3339;
    assign _8075 = _426 == _1724;
    assign _8077 = _8075 ? _1504 : f_tage0;
    assign _8074 = _426 == _1723;
    assign _8078 = _8074 ? _846 : _8077;
    assign _360 = _8078;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage0 <= _1504;
        else
            f_tage0 <= _360;
    end
    assign _834 = f_tage0 == _3375;
    assign _835 = ~ _834;
    assign _829 = f_changed[0:0];
    assign _836 = _829 & _835;
    assign _837 = _836 & f_tick;
    assign _840 = _837 ? _839 : f_tage0;
    assign _826 = f_changed[0:0];
    assign _827 = ~ _826;
    assign _825 = f_chg_now[0:0];
    assign _828 = _825 & _827;
    assign _843 = _828 ? _842 : _840;
    assign _822 = f_changed[0:0];
    assign _821 = f_chg_now[0:0];
    assign _823 = _821 | _822;
    assign _824 = f_pre_fix & _823;
    assign _846 = _824 ? _845 : _843;
    assign _818 = f_changed_all[0:0];
    assign _819 = f_in_fetch & _818;
    assign _847 = _819 ? _846 : _1504;
    assign _816 = _553[0:0];
    assign _848 = _816 ? _847 : _1504;
    assign _812 = { _3594,
                    f_tick };
    assign _809 = { _3594,
                    f_tick };
    assign _806 = f_tage1 + _3339;
    assign _8080 = _426 == _1724;
    assign _8082 = _8080 ? _1504 : f_tage1;
    assign _8079 = _426 == _1723;
    assign _8083 = _8079 ? _813 : _8082;
    assign _361 = _8083;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage1 <= _1504;
        else
            f_tage1 <= _361;
    end
    assign _801 = f_tage1 == _3375;
    assign _802 = ~ _801;
    assign _796 = f_changed[1:1];
    assign _803 = _796 & _802;
    assign _804 = _803 & f_tick;
    assign _807 = _804 ? _806 : f_tage1;
    assign _793 = f_changed[1:1];
    assign _794 = ~ _793;
    assign _792 = f_chg_now[1:1];
    assign _795 = _792 & _794;
    assign _810 = _795 ? _809 : _807;
    assign _789 = f_changed[1:1];
    assign _788 = f_chg_now[1:1];
    assign _790 = _788 | _789;
    assign _791 = f_pre_fix & _790;
    assign _813 = _791 ? _812 : _810;
    assign _785 = f_changed_all[1:1];
    assign _786 = f_in_fetch & _785;
    assign _814 = _786 ? _813 : _1504;
    assign _783 = _553[1:1];
    assign _815 = _783 ? _814 : _1504;
    assign _849 = _815 < _848;
    assign _850 = _849 ? _848 : _815;
    assign _777 = { _3594,
                    f_tick };
    assign _774 = { _3594,
                    f_tick };
    assign _771 = f_tage2 + _3339;
    assign _8085 = _426 == _1724;
    assign _8087 = _8085 ? _1504 : f_tage2;
    assign _8084 = _426 == _1723;
    assign _8088 = _8084 ? _778 : _8087;
    assign _362 = _8088;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage2 <= _1504;
        else
            f_tage2 <= _362;
    end
    assign _766 = f_tage2 == _3375;
    assign _767 = ~ _766;
    assign _761 = f_changed[2:2];
    assign _768 = _761 & _767;
    assign _769 = _768 & f_tick;
    assign _772 = _769 ? _771 : f_tage2;
    assign _758 = f_changed[2:2];
    assign _759 = ~ _758;
    assign _757 = f_chg_now[2:2];
    assign _760 = _757 & _759;
    assign _775 = _760 ? _774 : _772;
    assign _754 = f_changed[2:2];
    assign _753 = f_chg_now[2:2];
    assign _755 = _753 | _754;
    assign _756 = f_pre_fix & _755;
    assign _778 = _756 ? _777 : _775;
    assign _750 = f_changed_all[2:2];
    assign _751 = f_in_fetch & _750;
    assign _779 = _751 ? _778 : _1504;
    assign _748 = _553[2:2];
    assign _780 = _748 ? _779 : _1504;
    assign _744 = { _3594,
                    f_tick };
    assign _741 = { _3594,
                    f_tick };
    assign _738 = f_tage3 + _3339;
    assign _8090 = _426 == _1724;
    assign _8092 = _8090 ? _1504 : f_tage3;
    assign _8089 = _426 == _1723;
    assign _8093 = _8089 ? _745 : _8092;
    assign _363 = _8093;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage3 <= _1504;
        else
            f_tage3 <= _363;
    end
    assign _733 = f_tage3 == _3375;
    assign _734 = ~ _733;
    assign _728 = f_changed[3:3];
    assign _735 = _728 & _734;
    assign _736 = _735 & f_tick;
    assign _739 = _736 ? _738 : f_tage3;
    assign _725 = f_changed[3:3];
    assign _726 = ~ _725;
    assign _724 = f_chg_now[3:3];
    assign _727 = _724 & _726;
    assign _742 = _727 ? _741 : _739;
    assign _721 = f_changed[3:3];
    assign _720 = f_chg_now[3:3];
    assign _722 = _720 | _721;
    assign _723 = f_pre_fix & _722;
    assign _745 = _723 ? _744 : _742;
    assign _717 = f_changed_all[3:3];
    assign _718 = f_in_fetch & _717;
    assign _746 = _718 ? _745 : _1504;
    assign _715 = _553[3:3];
    assign _747 = _715 ? _746 : _1504;
    assign _781 = _747 < _780;
    assign _782 = _781 ? _780 : _747;
    assign _851 = _782 < _850;
    assign _852 = _851 ? _850 : _782;
    assign _707 = { _3594,
                    f_tick };
    assign _704 = { _3594,
                    f_tick };
    assign _701 = f_tage4 + _3339;
    assign _8095 = _426 == _1724;
    assign _8097 = _8095 ? _1504 : f_tage4;
    assign _8094 = _426 == _1723;
    assign _8098 = _8094 ? _708 : _8097;
    assign _364 = _8098;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage4 <= _1504;
        else
            f_tage4 <= _364;
    end
    assign _696 = f_tage4 == _3375;
    assign _697 = ~ _696;
    assign _691 = f_changed[4:4];
    assign _698 = _691 & _697;
    assign _699 = _698 & f_tick;
    assign _702 = _699 ? _701 : f_tage4;
    assign _688 = f_changed[4:4];
    assign _689 = ~ _688;
    assign _687 = f_chg_now[4:4];
    assign _690 = _687 & _689;
    assign _705 = _690 ? _704 : _702;
    assign _684 = f_changed[4:4];
    assign _683 = f_chg_now[4:4];
    assign _685 = _683 | _684;
    assign _686 = f_pre_fix & _685;
    assign _708 = _686 ? _707 : _705;
    assign _680 = f_changed_all[4:4];
    assign _681 = f_in_fetch & _680;
    assign _709 = _681 ? _708 : _1504;
    assign _678 = _553[4:4];
    assign _710 = _678 ? _709 : _1504;
    assign _674 = { _3594,
                    f_tick };
    assign _671 = { _3594,
                    f_tick };
    assign _668 = f_tage5 + _3339;
    assign _8100 = _426 == _1724;
    assign _8102 = _8100 ? _1504 : f_tage5;
    assign _8099 = _426 == _1723;
    assign _8103 = _8099 ? _675 : _8102;
    assign _365 = _8103;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage5 <= _1504;
        else
            f_tage5 <= _365;
    end
    assign _663 = f_tage5 == _3375;
    assign _664 = ~ _663;
    assign _658 = f_changed[5:5];
    assign _665 = _658 & _664;
    assign _666 = _665 & f_tick;
    assign _669 = _666 ? _668 : f_tage5;
    assign _655 = f_changed[5:5];
    assign _656 = ~ _655;
    assign _654 = f_chg_now[5:5];
    assign _657 = _654 & _656;
    assign _672 = _657 ? _671 : _669;
    assign _651 = f_changed[5:5];
    assign _650 = f_chg_now[5:5];
    assign _652 = _650 | _651;
    assign _653 = f_pre_fix & _652;
    assign _675 = _653 ? _674 : _672;
    assign _647 = f_changed_all[5:5];
    assign _648 = f_in_fetch & _647;
    assign _676 = _648 ? _675 : _1504;
    assign _645 = _553[5:5];
    assign _677 = _645 ? _676 : _1504;
    assign _711 = _677 < _710;
    assign _712 = _711 ? _710 : _677;
    assign _639 = { _3594,
                    f_tick };
    assign _636 = { _3594,
                    f_tick };
    assign _633 = f_tage6 + _3339;
    assign _8105 = _426 == _1724;
    assign _8107 = _8105 ? _1504 : f_tage6;
    assign _8104 = _426 == _1723;
    assign _8108 = _8104 ? _640 : _8107;
    assign _366 = _8108;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage6 <= _1504;
        else
            f_tage6 <= _366;
    end
    assign _628 = f_tage6 == _3375;
    assign _629 = ~ _628;
    assign _623 = f_changed[6:6];
    assign _630 = _623 & _629;
    assign _631 = _630 & f_tick;
    assign _634 = _631 ? _633 : f_tage6;
    assign _620 = f_changed[6:6];
    assign _621 = ~ _620;
    assign _619 = f_chg_now[6:6];
    assign _622 = _619 & _621;
    assign _637 = _622 ? _636 : _634;
    assign _616 = f_changed[6:6];
    assign _615 = f_chg_now[6:6];
    assign _617 = _615 | _616;
    assign _618 = f_pre_fix & _617;
    assign _640 = _618 ? _639 : _637;
    assign _612 = f_changed_all[6:6];
    assign _613 = f_in_fetch & _612;
    assign _641 = _613 ? _640 : _1504;
    assign _610 = _553[6:6];
    assign _642 = _610 ? _641 : _1504;
    assign _606 = { _3594,
                    f_tick };
    assign _603 = { _3594,
                    f_tick };
    assign _600 = f_tage7 + _3339;
    assign _8110 = _426 == _1724;
    assign _8112 = _8110 ? _1504 : f_tage7;
    assign _8109 = _426 == _1723;
    assign _8113 = _8109 ? _607 : _8112;
    assign _367 = _8113;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_tage7 <= _1504;
        else
            f_tage7 <= _367;
    end
    assign _583 = f_tage7 == _3375;
    assign _584 = ~ _583;
    assign _578 = f_changed[7:7];
    assign _585 = _578 & _584;
    assign _598 = _585 & f_tick;
    assign _601 = _598 ? _600 : f_tage7;
    assign _575 = f_changed[7:7];
    assign _576 = ~ _575;
    assign _574 = f_chg_now[7:7];
    assign _577 = _574 & _576;
    assign _604 = _577 ? _603 : _601;
    assign _571 = f_changed[7:7];
    assign _570 = f_chg_now[7:7];
    assign _572 = _570 | _571;
    assign _573 = f_pre_fix & _572;
    assign _607 = _573 ? _606 : _604;
    assign _556 = f_changed_all[7:7];
    assign _557 = f_in_fetch & _556;
    assign _608 = _557 ? _607 : _1504;
    assign _552 = _389[87:80];
    assign _8116 = f_beat == _3339;
    assign _8117 = _8116 ? _389 : _491;
    assign _8114 = _426 == _1723;
    assign _8118 = _8114 ? _8117 : _491;
    assign _368 = _8118;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _491 <= _1810;
        else
            _491 <= _368;
    end
    assign _551 = _491[87:80];
    assign _549 = f_beat == _3339;
    assign _550 = f_in_fetch & _549;
    assign _553 = _550 ? _552 : _551;
    assign _554 = _553[7:7];
    assign _609 = _554 ? _608 : _1504;
    assign _643 = _609 < _642;
    assign _644 = _643 ? _642 : _609;
    assign _713 = _644 < _712;
    assign _714 = _713 ? _712 : _644;
    assign _853 = _714 < _852;
    assign _854 = _853 ? _852 : _714;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_adjage0 <= _1504;
        else
            f_adjage0 <= _854;
    end
    always @* begin
        case (f_winner)
        0:
            _8057 = f_adjage0;
        1:
            _8057 = f_adjage1;
        2:
            _8057 = f_adjage2;
        default:
            _8057 = f_adjage3;
        endcase
    end
    assign _8059 = f_entry_now ? _1504 : _8057;
    assign _8144 = { _1511,
                     _8059 };
    assign _8140 = f_pre_fix & f_tick;
    assign _8141 = { _8180,
                     _8140 };
    assign _8137 = _526 + _8177;
    assign _8133 = _526 == _1493;
    assign _8134 = ~ _8133;
    assign _595 = 9'b111111111;
    assign _596 = _588 == _595;
    assign _592 = _588[5:0];
    assign _594 = _592 == _5715;
    assign _8119 = 9'b000000001;
    assign _8120 = _588 + _8119;
    assign _8122 = _3406 ? _5296 : _8120;
    assign _369 = _8122;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _588 <= _5296;
        else
            _588 <= _369;
    end
    assign _589 = _588[2:0];
    assign _591 = _589 == _3375;
    always @* begin
        case (_565)
        0:
            f_tick = vdd;
        1:
            f_tick = _591;
        2:
            f_tick = _594;
        default:
            f_tick = _596;
        endcase
    end
    assign _8135 = f_tick & _8134;
    assign _8138 = _8135 ? _8137 : _526;
    assign _8124 = _1635 ? _8035 : _1504;
    assign _8125 = f_in_eval ? _8124 : f_ent_rst;
    assign _8127 = _3406 ? _3375 : _8125;
    assign _370 = _8127;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_ent_rst <= _1504;
        else
            f_ent_rst <= _370;
    end
    assign _8130 = f_ent_rst[1:1];
    assign _565 = _564[63:62];
    assign _567 = _565 == _3594;
    assign _568 = ~ _567;
    assign _562 = f_beat == _3345;
    assign _559 = _468[4:4];
    assign _560 = _559 & f_in_fetch;
    assign _563 = _560 & _562;
    assign f_pre_fix = _563 & _568;
    assign _8131 = f_pre_fix & _8130;
    assign _8142 = _8131 ? _8141 : _8138;
    assign _8128 = f_a_rst[1:1];
    assign _8129 = f_act_en & _8128;
    assign _8145 = _8129 ? _8144 : _8142;
    assign _8147 = _3406 ? _1618 : _8145;
    assign _371 = _8147;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _526 <= _1618;
        else
            _526 <= _371;
    end
    assign _1131 = _1087[25:24];
    always @* begin
        case (_1131)
        0:
            _1132 = f_clk0;
        1:
            _1132 = _526;
        2:
            _1132 = _529;
        default:
            _1132 = _529;
        endcase
    end
    assign _1134 = _1132 == _1493;
    assign _1216 = _1134 ? _1215 : _1212;
    assign _509 = { f_in_eval,
                    f_in_eval };
    assign _510 = { _509,
                    _509 };
    assign _511 = { _510,
                    _510 };
    assign _1099 = f_rec[511:400];
    assign f_chgmask3 = _1099[23:16];
    assign _1093 = f_rec[399:288];
    assign f_chgmask2 = _1093[23:16];
    assign f_chgmask0 = _493[23:16];
    always @* begin
        case (f_winner)
        0:
            _8154 = f_chgmask0;
        1:
            _8154 = f_chgmask1;
        2:
            _8154 = f_chgmask2;
        default:
            _8154 = f_chgmask3;
        endcase
    end
    assign _8155 = _1635 ? _8154 : _1732;
    assign _8156 = ~ _8155;
    assign f_watch = _564[57:50];
    assign _8151 = ~ f_watch;
    assign _8152 = f_changed_all & _8151;
    assign _8157 = _8152 & _8156;
    assign _8148 = _468[0:0];
    assign _8149 = f_in_eval & _8148;
    assign _8158 = _8149 ? _8157 : _1732;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8161 <= _1732;
        else
            _8161 <= _8158;
    end
    assign f_kept = _8161;
    assign _512 = f_kept & _511;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _444 <= _1732;
        else
            _444 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _444;
    assign _8163 = _426 == _1724;
    assign _8165 = _8163 ? _1732 : f_changed;
    assign _8162 = _426 == _1723;
    assign _8166 = _8162 ? f_changed_all : _8165;
    assign _8168 = _3406 ? _1732 : _8166;
    assign _373 = _8168;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_changed <= _1732;
        else
            f_changed <= _373;
    end
    assign _508 = f_changed | f_chg_now;
    assign f_changed_all = _508 | _512;
    assign _1125 = f_changed_all & f_chgmask1;
    assign _1127 = _1125 == _1732;
    assign _1128 = ~ _1127;
    assign f_chgmask1 = _1087[23:16];
    assign _1124 = f_chgmask1 == _1732;
    assign _1129 = _1124 | _1128;
    assign _1118 = _1087[7:0];
    assign _1116 = _1087[15:8];
    assign _375 = pins_in;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _438 <= _1732;
        else
            _438 <= _375;
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_pins_s <= _1732;
        else
            f_pins_s <= _438;
    end
    assign _1117 = f_pins_s ^ _1116;
    assign _1119 = _1117 & _1118;
    assign _1121 = _1119 == _1732;
    assign _1087 = f_rec[287:176];
    assign f_valid1 = _1087[111:111];
    assign _1122 = f_valid1 & _1121;
    assign _1130 = _1122 & _1129;
    assign _1217 = _1130 & _1216;
    assign _1227 = _1217 & _1226;
    assign _1266 = _1227 & _1265;
    assign _1267 = f_in_eval & _1266;
    assign _1271 = _1267 & _1270;
    assign f_fire1 = _1271 & _1114;
    assign _1434 = f_fire1 ? _1723 : _1432;
    assign f_winner = f_fire0 ? _3594 : _1434;
    always @* begin
        case (f_winner)
        0:
            _8035 = _8031;
        1:
            _8035 = _8032;
        2:
            _8035 = _8033;
        default:
            _8035 = _8034;
        endcase
    end
    assign f_a_rst = f_entry_now ? _8036 : _8035;
    assign _8169 = f_a_rst[0:0];
    assign _3411 = f_beat == _3357;
    assign f_in_fetch = _426 == _1723;
    assign f_entry_now = f_in_fetch & _3411;
    assign f_act_en = f_entry_now | _1635;
    assign _8170 = f_act_en & _8169;
    assign _8186 = _8170 ? _8185 : _8183;
    assign _8188 = _3406 ? _1618 : _8186;
    assign _376 = _8188;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_clk0 <= _1618;
        else
            f_clk0 <= _376;
    end
    assign _3000 = _564[33:32];
    always @* begin
        case (_3000)
        0:
            _3001 = f_clk0;
        1:
            _3001 = _526;
        2:
            _3001 = _529;
        default:
            _3001 = _529;
        endcase
    end
    assign _2999 = _564[49:34];
    assign _3002 = _2999 < _3001;
    assign _564 = f_rec[63:0];
    assign _2997 = _564[31:31];
    assign _2995 = ~ _1635;
    assign _2996 = f_in_eval & _2995;
    assign _2998 = _2996 & _2997;
    assign _3003 = _2998 & _3002;
    assign _3008 = _3003 & _3007;
    assign _3030 = _3008 | f_unexp_now;
    assign f_viol_now = _3030 | f_amb_now;
    assign _8194 = f_viol_now ? _8193 : f_beat;
    assign _8197 = _1635 ? _8196 : _8194;
    assign _8190 = _426 == _1724;
    assign _8198 = _8190 ? _8197 : f_beat;
    assign _8189 = _426 == _1723;
    assign _8201 = _8189 ? _8200 : _8198;
    assign _8203 = _3406 ? _1504 : _8201;
    assign _377 = _8203;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_beat <= _1504;
        else
            f_beat <= _377;
    end
    assign _8206 = f_beat == _3357;
    assign _8207 = _8206 ? _389 : _482;
    assign _8204 = _426 == _1723;
    assign _8208 = _8204 ? _8207 : _482;
    assign _378 = _8208;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _482 <= _1810;
        else
            _482 <= _378;
    end
    assign f_rec = { _482,
                     _485,
                     _488,
                     _491 };
    assign _493 = f_rec[175:64];
    assign f_valid0 = _493[111:111];
    assign _501 = f_valid0 & _500;
    assign _519 = _501 & _518;
    assign _884 = _519 & _883;
    assign _1025 = _884 & _1024;
    assign _1072 = _1025 & _1071;
    assign f_in_eval = _426 == _1724;
    assign _1073 = f_in_eval & _1072;
    assign _1082 = _1073 & _1081;
    assign f_fire0 = _1082 & _1114;
    assign _1524 = f_fire0 | f_fire1;
    assign _1525 = _1524 | f_fire2;
    assign _1635 = _1525 | f_fire3;
    assign _8491 = _1635 ? _8490 : _8488;
    assign _8476 = _426 == _3627;
    assign _8478 = _8476 ? _3594 : _426;
    assign _8474 = _426 == _1724;
    assign _8492 = _8474 ? _8491 : _8478;
    assign _8473 = _426 == _1723;
    assign _8495 = _8473 ? _8494 : _8492;
    assign _8211 = _1707[1:1];
    assign _8210 = _4471 == _2741;
    assign _8212 = _8210 ? _8211 : _1496;
    assign _8213 = _4469 ? _8212 : _1496;
    assign _379 = _8213;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3409 <= _1496;
        else
            _3409 <= _379;
    end
    assign _8497 = _3409 ? _3594 : _8495;
    assign _8215 = _4471 == _2736;
    assign _8216 = _8215 ? _1707 : _1638;
    assign _8217 = _4469 ? _8216 : _1638;
    assign _380 = _8217;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1638 <= _1732;
        else
            _1638 <= _380;
    end
    assign _1639 = _1638[2:2];
    assign _8230 = 8'b11111101;
    assign _8231 = _1707 & _8230;
    assign _8226 = _1788[3:0];
    assign _8228 = _8226 == _2676;
    assign _8223 = _1788[4:4];
    assign _8224 = ~ _8223;
    assign _8221 = _1788[5:5];
    assign _8219 = _1691 == _1504;
    assign _8220 = _1690 & _8219;
    assign _8222 = _8220 & _8221;
    assign _8225 = _8222 & _8224;
    assign _8229 = _8225 & _8228;
    assign _8232 = _8229 ? _8231 : _468;
    assign _381 = _8232;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _468 <= _1732;
        else
            _468 <= _381;
    end
    assign _3403 = _468[5:5];
    assign _3404 = _3403 & _1639;
    assign _3405 = ~ _3404;
    assign _8235 = _1707[5:0];
    assign _8234 = _4471 == _2726;
    assign _8236 = _8234 ? _8235 : _3398;
    assign _8237 = _4469 ? _8236 : _3398;
    assign _382 = _8237;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3398 <= _3036;
        else
            _3398 <= _382;
    end
    assign _3399 = { gnd,
                     _3398 };
    assign _3400 = _3399 < _1834;
    assign _8240 = _1707[5:0];
    assign _8239 = _4471 == _2731;
    assign _8241 = _8239 ? _8240 : _3393;
    assign _8242 = _4469 ? _8241 : _3393;
    assign _383 = _8242;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3393 <= _3036;
        else
            _3393 <= _383;
    end
    assign gnd = 1'b0;
    assign _3394 = { gnd,
                     _3393 };
    assign _3395 = _3394 < _1834;
    assign _3401 = _3395 & _3400;
    assign _8249 = _8248 ? _1707 : _8245;
    assign _8250 = _4574 ? _8249 : _8245;
    assign _384 = _8250;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8245 <= _1732;
        else
            _8245 <= _384;
    end
    assign _8257 = _8256 ? _1707 : _8253;
    assign _8258 = _4574 ? _8257 : _8253;
    assign _385 = _8258;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8253 <= _1732;
        else
            _8253 <= _385;
    end
    assign _8265 = _8264 ? _1707 : _8261;
    assign _8266 = _4574 ? _8265 : _8261;
    assign _386 = _8266;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8261 <= _1732;
        else
            _8261 <= _386;
    end
    assign _8273 = _8272 ? _1707 : _8269;
    assign _8274 = _4574 ? _8273 : _8269;
    assign _387 = _8274;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8269 <= _1732;
        else
            _8269 <= _387;
    end
    assign _8462 = { _8269,
                     _8261,
                     _8253,
                     _8245 };
    assign _8460 = 32'b11111111111111111111111111111111;
    assign _8389 = 32'b11101101101110001000001100100000;
    assign _8387 = _8381[31:1];
    assign _8388 = { _1496,
                     _8387 };
    assign _8390 = _8388 ^ _8389;
    assign _8384 = _8381[31:1];
    assign _8385 = { _1496,
                     _8384 };
    assign _8377 = _8371[31:1];
    assign _8378 = { _1496,
                     _8377 };
    assign _8380 = _8378 ^ _8389;
    assign _8374 = _8371[31:1];
    assign _8375 = { _1496,
                     _8374 };
    assign _8367 = _8361[31:1];
    assign _8368 = { _1496,
                     _8367 };
    assign _8370 = _8368 ^ _8389;
    assign _8364 = _8361[31:1];
    assign _8365 = { _1496,
                     _8364 };
    assign _8357 = _8351[31:1];
    assign _8358 = { _1496,
                     _8357 };
    assign _8360 = _8358 ^ _8389;
    assign _8354 = _8351[31:1];
    assign _8355 = { _1496,
                     _8354 };
    assign _8347 = _8341[31:1];
    assign _8348 = { _1496,
                     _8347 };
    assign _8350 = _8348 ^ _8389;
    assign _8344 = _8341[31:1];
    assign _8345 = { _1496,
                     _8344 };
    assign _8337 = _8331[31:1];
    assign _8338 = { _1496,
                     _8337 };
    assign _8340 = _8338 ^ _8389;
    assign _8334 = _8331[31:1];
    assign _8335 = { _1496,
                     _8334 };
    assign _8327 = _8321[31:1];
    assign _8328 = { _1496,
                     _8327 };
    assign _8330 = _8328 ^ _8389;
    assign _8324 = _8321[31:1];
    assign _8325 = { _1496,
                     _8324 };
    assign _8317 = _8311[31:1];
    assign _8318 = { _1496,
                     _8317 };
    assign _8320 = _8318 ^ _8389;
    assign _8314 = _8311[31:1];
    assign _8315 = { _1496,
                     _8314 };
    assign _8308 = _389[127:120];
    assign _8307 = _389[119:112];
    assign _8306 = _389[111:104];
    assign _8305 = _389[103:96];
    assign _8304 = _389[95:88];
    assign _8303 = _389[87:80];
    assign _8302 = _389[79:72];
    assign _8301 = _389[71:64];
    assign _8300 = _389[63:56];
    assign _8299 = _389[55:48];
    assign _8298 = _389[47:40];
    assign _8297 = _389[39:32];
    assign _8296 = _389[31:24];
    assign _8295 = _389[23:16];
    assign _8294 = _389[15:8];
    assign _389 = ram_rec_rdata;
    assign _8293 = _389[7:0];
    assign _8290 = f_sw_cnt[3:0];
    assign _8292 = _8290 - _2736;
    always @* begin
        case (_8292)
        0:
            _8309 = _8293;
        1:
            _8309 = _8294;
        2:
            _8309 = _8295;
        3:
            _8309 = _8296;
        4:
            _8309 = _8297;
        5:
            _8309 = _8298;
        6:
            _8309 = _8299;
        7:
            _8309 = _8300;
        8:
            _8309 = _8301;
        9:
            _8309 = _8302;
        10:
            _8309 = _8303;
        11:
            _8309 = _8304;
        12:
            _8309 = _8305;
        13:
            _8309 = _8306;
        14:
            _8309 = _8307;
        default:
            _8309 = _8308;
        endcase
    end
    assign _8310 = { _473,
                     _8309 };
    assign _8287 = f_sw_cnt == _1511;
    assign _8288 = ~ _8287;
    assign _8392 = _8288 ? _8391 : _8285;
    assign _8285 = _8280 ? _8460 : _8283;
    assign _8393 = f_sweeping ? _8392 : _8285;
    assign _390 = _8393;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8283 <= _8460;
        else
            _8283 <= _390;
    end
    assign _8311 = _8283 ^ _8310;
    assign _8312 = _8311[0:0];
    assign _8321 = _8312 ? _8320 : _8315;
    assign _8322 = _8321[0:0];
    assign _8331 = _8322 ? _8330 : _8325;
    assign _8332 = _8331[0:0];
    assign _8341 = _8332 ? _8340 : _8335;
    assign _8342 = _8341[0:0];
    assign _8351 = _8342 ? _8350 : _8345;
    assign _8352 = _8351[0:0];
    assign _8361 = _8352 ? _8360 : _8355;
    assign _8362 = _8361[0:0];
    assign _8371 = _8362 ? _8370 : _8365;
    assign _8372 = _8371[0:0];
    assign _8381 = _8372 ? _8380 : _8375;
    assign _8382 = _8381[0:0];
    assign _8391 = _8382 ? _8390 : _8385;
    assign _8461 = _8391 ^ _8460;
    assign f_sw_match = _8461 == _8462;
    assign _8464 = f_sw_last ? f_sw_match : _8459;
    assign _8466 = _8447 ? _1496 : _8464;
    assign _2220 = ~ f_sweeping;
    assign _2219 = _2218 & _428;
    assign f_store_we = _2219 & _2220;
    assign _8454 = f_store_we | _8444;
    assign _8455 = _8454 | f_spec_we;
    assign _8457 = _8455 ? _1496 : f_image_valid;
    assign _8459 = _8280 ? _1496 : _8457;
    assign _1832 = 7'b1000000;
    assign _8406 = _1832 < _8396;
    assign _8400 = _1707[6:0];
    assign _8401 = _8399 ? _8400 : _8396;
    assign _8402 = _4574 ? _8401 : _8396;
    assign _391 = _8402;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8396 <= _1719;
        else
            _8396 <= _391;
    end
    assign _8404 = _8396 == _1719;
    assign _8407 = _8404 | _8406;
    assign _8409 = _8407 ? _1832 : _8396;
    assign _8410 = f_spec_we ? _8409 : _1834;
    assign _392 = _8410;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1834 <= _1832;
        else
            _1834 <= _392;
    end
    assign _1836 = { _1834,
                     _3036 };
    assign _8413 = 13'b0000000000001;
    assign _8414 = f_sw_cnt + _8413;
    assign _8412 = _8280 ? _1511 : f_sw_cnt;
    assign _8415 = f_sweeping ? _8414 : _8412;
    assign _393 = _8415;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_sw_cnt <= _1511;
        else
            f_sw_cnt <= _393;
    end
    assign f_sw_last = f_sw_cnt == _1836;
    assign _8450 = f_sw_last ? _1496 : _8440;
    assign _8397 = _1788[3:0];
    assign _8399 = _8397 == _2671;
    assign _8418 = _8399 ? _3665 : _1496;
    assign _8419 = _4574 ? _8418 : _1496;
    assign _394 = _8419;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _4699 <= _1496;
        else
            _4699 <= _394;
    end
    assign f_spec_we = _4699 & _428;
    assign _8246 = _1788[3:0];
    assign _8248 = _8246 == _2701;
    assign _8422 = _8248 ? _3665 : _1496;
    assign _8254 = _1788[3:0];
    assign _8256 = _8254 == _2696;
    assign _8424 = _8256 ? _3665 : _8422;
    assign _8262 = _1788[3:0];
    assign _8264 = _8262 == _2691;
    assign _8426 = _8264 ? _3665 : _8424;
    assign _8270 = _1788[3:0];
    assign _8272 = _8270 == _2686;
    assign _8428 = _8272 ? _3665 : _8426;
    assign _4573 = _1788[4:4];
    assign _4570 = _1788[5:5];
    assign _4571 = ~ _4570;
    assign _4568 = _1691 == _1504;
    assign _4569 = _1690 & _4568;
    assign _4572 = _4569 & _4571;
    assign _4574 = _4572 & _4573;
    assign _8429 = _4574 ? _8428 : _1496;
    assign _395 = _8429;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8444 <= _1496;
        else
            _8444 <= _395;
    end
    assign _2817 = _1788[3:0];
    assign _2819 = _2817 == _2665;
    assign _8432 = _2819 ? _3665 : _1496;
    assign _1807 = _1691 == _3339;
    assign _1808 = _1690 & _1807;
    assign _8433 = _1808 ? _8432 : _1496;
    assign _396 = _8433;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _2218 <= _1496;
        else
            _2218 <= _396;
    end
    assign _8441 = _3386 | _2218;
    assign _8445 = _8441 | _8444;
    assign _8446 = _8445 | f_spec_we;
    assign _8447 = f_sweeping & _8446;
    assign _8452 = _8447 ? _1496 : _8450;
    assign _8279 = ~ f_sweeping;
    assign _8436 = _1707[4:4];
    assign _8435 = _4471 == _2741;
    assign _8437 = _8435 ? _8436 : _1496;
    assign _8438 = _4469 ? _8437 : _1496;
    assign _397 = _8438;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8277 <= _1496;
        else
            _8277 <= _397;
    end
    assign _8278 = _8277 & _428;
    assign _8280 = _8278 & _8279;
    assign _8440 = _8280 ? _3665 : f_sweeping;
    assign _8453 = f_sweeping ? _8452 : _8440;
    assign _398 = _8453;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_sweeping <= _1496;
        else
            f_sweeping <= _398;
    end
    assign _8467 = f_sweeping ? _8466 : _8459;
    assign _399 = _8467;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            f_image_valid <= _1496;
        else
            f_image_valid <= _399;
    end
    assign _8470 = _1707[0:0];
    assign _4471 = _1788[3:0];
    assign _8469 = _4471 == _2741;
    assign _8471 = _8469 ? _8470 : _1496;
    assign _4467 = _1788[4:4];
    assign _4468 = ~ _4467;
    assign _4464 = _1788[5:5];
    assign _4465 = ~ _4464;
    assign _4462 = _1691 == _1504;
    assign _1689 = ~ _1688;
    assign _1684 = _1678 & _1683;
    assign _1690 = _1684 & _1689;
    assign _4463 = _1690 & _4462;
    assign _4466 = _4463 & _4465;
    assign _4469 = _4466 & _4468;
    assign _8472 = _4469 ? _8471 : _1496;
    assign _400 = _8472;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _3386 <= _1496;
        else
            _3386 <= _400;
    end
    assign _3390 = _3386 & f_image_valid;
    assign _3402 = _3390 & _3401;
    assign _3406 = _3402 & _3405;
    assign _8499 = _3406 ? _1723 : _8497;
    assign _401 = _8499;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _426 <= _3594;
        else
            _426 <= _401;
    end
    assign _428 = _426 == _3594;
    assign _2990 = ~ _428;
    assign _402 = _2990;
    assign _8566 = { _402,
                     _145,
                     _143,
                     _136,
                     _8564,
                     _8565,
                     _133,
                     _132 };
    assign _8563 = _1788[3:0];
    always @* begin
        case (_8563)
        0:
            _8580 = _8566;
        1:
            _8580 = _1638;
        2:
            _8580 = _8568;
        3:
            _8580 = _8570;
        4:
            _8580 = _2845;
        5:
            _8580 = _954;
        6:
            _8580 = _8571;
        7:
            _8580 = _8573;
        8:
            _8580 = _8574;
        9:
            _8580 = _8575;
        10:
            _8580 = _8576;
        11:
            _8580 = _8577;
        12:
            _8580 = _8578;
        13:
            _8580 = _8579;
        14:
            _8580 = _5916;
        default:
            _8580 = _5909;
        endcase
    end
    assign _8562 = _1788[4:4];
    assign _8598 = _8562 ? _8597 : _8580;
    assign _8561 = _1788[5:5];
    assign _8618 = _8561 ? _8617 : _8598;
    assign _8559 = _1788[4:4];
    assign _8518 = _1788[15:3];
    assign _8520 = { _8518,
                     _1504 };
    assign _8517 = _1788 + _8177;
    assign _8512 = _1788[2:0];
    assign _8514 = _8512 == _3363;
    assign _8511 = _1691 == _3351;
    assign _8515 = _8511 & _8514;
    assign _8521 = _8515 ? _8520 : _8517;
    assign _8507 = _1788[15:8];
    assign _8508 = { _8507,
                     _1707 };
    assign _8504 = _1788[7:0];
    assign _8505 = { _1707,
                     _8504 };
    assign _8503 = _1681 == _1723;
    assign _8506 = _8503 ? _8505 : _1788;
    assign _8501 = _1681 == _1724;
    assign _8509 = _8501 ? _8508 : _8506;
    assign _8522 = _1683 ? _8521 : _8509;
    assign _8523 = _1678 ? _8522 : _1788;
    assign _403 = _8523;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1788 <= _1618;
        else
            _1788 <= _403;
    end
    assign _8558 = _1788[5:5];
    assign _8560 = _8558 & _8559;
    assign _8647 = _8560 ? _8646 : _8618;
    assign _1691 = _1687[2:0];
    always @* begin
        case (_1691)
        0:
            _8671 = _8647;
        1:
            _8671 = _1732;
        2:
            _8671 = _8654;
        3:
            _8671 = _8664;
        4:
            _8671 = _1732;
        5:
            _8671 = _8667;
        6:
            _8671 = _1732;
        default:
            _8671 = _8670;
        endcase
    end
    assign _405 = mosi;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1703 <= _1496;
        else
            _1703 <= _405;
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1706 <= _1496;
        else
            _1706 <= _1703;
    end
    assign _8524 = _1707[6:0];
    assign _8525 = _1672 ? _8524 : _1700;
    assign _406 = _8525;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1700 <= _1719;
        else
            _1700 <= _406;
    end
    assign _1707 = { _1700,
                     _1706 };
    assign _8531 = _1681 == _3594;
    assign _8532 = _8531 ? _1707 : _1687;
    assign _8533 = _1678 ? _8532 : _1687;
    assign _8535 = _8529 ? _1732 : _8533;
    assign _407 = _8535;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1687 <= _1732;
        else
            _1687 <= _407;
    end
    assign _1688 = _1687[7:7];
    assign _8540 = _1681 + _1723;
    assign _8537 = _1681 == _3627;
    assign _8538 = ~ _8537;
    assign _8541 = _8538 ? _8540 : _1681;
    assign _1677 = _1675 == _3375;
    assign _1678 = _1672 & _1677;
    assign _8542 = _1678 ? _8541 : _1681;
    assign _8544 = _8529 ? _3594 : _8542;
    assign _408 = _8544;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1681 <= _3594;
        else
            _1681 <= _408;
    end
    assign _1683 = _1681 == _3627;
    assign _8556 = _1683 & _1688;
    assign _8672 = _8556 ? _8671 : _1732;
    assign _8553 = _8552[6:0];
    assign _8555 = { _8553,
                     _1496 };
    assign _8546 = _1675 + _3339;
    assign _1671 = ~ _1670;
    assign _1667 = _1660 & _1666;
    assign _1672 = _1667 & _1671;
    assign _8547 = _1672 ? _8546 : _1675;
    assign _8549 = _8529 ? _1504 : _8547;
    assign _409 = _8549;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1675 <= _1504;
        else
            _1675 <= _409;
    end
    assign _4682 = _1675 == _1504;
    assign _8673 = _4682 ? _8672 : _8555;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1670 <= _1496;
        else
            _1670 <= _1666;
    end
    assign _411 = sck;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1663 <= _1496;
        else
            _1663 <= _411;
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1666 <= _1496;
        else
            _1666 <= _1663;
    end
    assign _4675 = ~ _1666;
    assign _4676 = _1660 & _4675;
    assign _4677 = _4676 & _1670;
    assign _8674 = _4677 ? _8673 : _8552;
    assign _8528 = ~ _1659;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8527 <= vdd;
        else
            _8527 <= _1659;
    end
    assign _8529 = _8527 & _8528;
    assign _8678 = _8529 ? _8677 : _8674;
    assign _412 = _8678;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _8552 <= _1732;
        else
            _8552 <= _412;
    end
    assign _8679 = _8552[7:7];
    assign vdd = 1'b1;
    assign _414 = clear;
    assign _416 = clock;
    assign _418 = cs_n;
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1657 <= vdd;
        else
            _1657 <= _418;
    end
    always @(posedge _416 or posedge _414) begin
        if (_414)
            _1659 <= vdd;
        else
            _1659 <= _1657;
    end
    assign _1660 = ~ _1659;
    assign _8680 = _1660 & _8679;
    assign tr_gap = f_tr_gap;
    assign miso = _8680;
    assign irq = _3063;
    assign viol = _3034;
    assign entry = f_in_fetch;
    assign dbg = _3029;
    assign pins_out = _2977;
    assign pins_oe = _2975;
    assign ram_rec_addr = _2839;
    assign ram_rec_re = _2813;
    assign ram_rec_we = _2747;
    assign ram_rec_wdata = _2746;
    assign ram_cov_addr = _1805;
    assign ram_cov_re = _1779;
    assign ram_cov_we = _1774;
    assign ram_cov_wdata = _1757;

endmodule
