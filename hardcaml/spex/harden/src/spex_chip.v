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

    wire [23:0] _476;
    wire [23:0] _479;
    wire [23:0] _480;
    wire [23:0] _1;
    reg [23:0] _477;
    wire [31:0] _1818;
    wire [11:0] _1812;
    wire _1809;
    wire _1810;
    wire [11:0] _1811;
    wire _1813;
    wire [11:0] _1814;
    wire [11:0] _1815;
    wire [11:0] _1801;
    wire [11:0] _1578;
    wire [11:0] _1575;
    wire [12:0] _1572;
    wire [9:0] _1569;
    wire [12:0] _1570;
    wire [12:0] _1571;
    wire [2:0] _1565;
    reg [2:0] _1545;
    wire [2:0] _2;
    reg [2:0] _1566;
    wire [12:0] _1567;
    wire [12:0] _1552;
    wire [12:0] _1551;
    wire [15:0] _1546;
    wire _1550;
    wire [12:0] _1553;
    wire [12:0] _3;
    reg [12:0] _1562;
    wire _1568;
    wire [12:0] _1573;
    wire [12:0] _1559;
    wire _1574;
    wire [11:0] _1577;
    wire _1557;
    wire [15:0] _1554;
    wire _1555;
    wire _4;
    reg _1558;
    wire [11:0] _1579;
    wire [11:0] _5;
    reg [11:0] _1802;
    wire [11:0] _1582;
    reg [1:0] _1548;
    reg [15:0] _1549;
    wire [15:0] _1580;
    wire _1581;
    wire [11:0] _1584;
    wire [11:0] _6;
    reg [11:0] _1799;
    wire _1803;
    wire _1804;
    wire [11:0] _1805;
    wire [11:0] _1796;
    wire _1806;
    wire [11:0] _1807;
    wire [7:0] _1794;
    wire _1795;
    wire [11:0] _1808;
    wire [7:0] _1792;
    wire [7:0] _1791;
    wire [1:0] _1786;
    wire [1:0] _1785;
    wire _1716;
    wire _1711;
    wire _1717;
    wire _7;
    reg _1784;
    wire [1:0] _1787;
    wire [6:0] _1781;
    wire [8:0] _1788;
    wire [7:0] _1779;
    wire [8:0] _1780;
    wire [8:0] _1789;
    wire _1790;
    wire [7:0] _1793;
    wire [31:0] _1816;
    wire [31:0] _1758;
    wire [23:0] _1770;
    wire [31:0] _1771;
    wire [31:0] _1772;
    wire [31:0] _8;
    reg [31:0] _1759;
    wire [31:0] _1817;
    wire [31:0] _1819;
    wire _1835;
    wire _1836;
    wire _1840;
    wire _1833;
    wire _1828;
    wire _1826;
    wire _1824;
    wire _1823;
    wire _1825;
    wire _1827;
    wire _1829;
    wire f_host_cov_we;
    wire _1838;
    wire _1837;
    wire _1839;
    wire _1841;
    wire [7:0] _12;
    reg [7:0] _1866;
    wire [7:0] _13;
    reg [7:0] _1862;
    wire [7:0] _1854;
    wire [7:0] _1855;
    wire [7:0] _1856;
    wire [7:0] _14;
    reg [7:0] _1847;
    wire [7:0] _1857;
    wire [7:0] _1858;
    wire [7:0] _1859;
    wire [7:0] _1863;
    wire [7:0] _1867;
    wire [127:0] _1872;
    wire [119:0] _1874;
    wire [127:0] _1875;
    wire [127:0] _1876;
    wire [127:0] _16;
    reg [127:0] _1873;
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
    wire [7:0] _2716;
    wire [3:0] _2714;
    wire [3:0] _2713;
    wire _2715;
    wire [7:0] _2717;
    wire [7:0] _2711;
    wire [3:0] _2709;
    wire [3:0] _2708;
    wire _2710;
    wire [7:0] _2712;
    wire [7:0] _2706;
    wire [3:0] _2704;
    wire [3:0] _2703;
    wire _2705;
    wire [7:0] _2707;
    wire [7:0] _2701;
    wire [3:0] _2699;
    wire [3:0] _2698;
    wire _2700;
    wire [7:0] _2702;
    wire [7:0] _2696;
    wire [3:0] _2694;
    wire [3:0] _2693;
    wire _2695;
    wire [7:0] _2697;
    wire [7:0] _2691;
    wire [3:0] _2689;
    wire [3:0] _2688;
    wire _2690;
    wire [7:0] _2692;
    wire [7:0] _1883;
    wire [7:0] _17;
    reg [7:0] _1882;
    wire [7:0] _1910;
    wire [7:0] _18;
    reg [7:0] _1909;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2306;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2671;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2686;
    wire [7:0] _2685;
    wire [3:0] _2683;
    wire [3:0] _2682;
    wire _2684;
    wire [7:0] _2687;
    wire [127:0] _2763;
    wire [127:0] _2764;
    wire _2765;
    wire _2819;
    wire _2830;
    wire _2766;
    wire _2831;
    wire _2846;
    wire [1:0] _2874;
    wire [1:0] _2873;
    wire [1:0] _2875;
    wire [2:0] f_beat;
    wire [1:0] _2877;
    wire [7:0] _2878;
    wire [7:0] _2871;
    wire [7:0] _2853;
    wire [7:0] _2854;
    wire [7:0] _2855;
    wire [7:0] _26;
    reg [7:0] _2849;
    wire [1:0] _2864;
    wire [7:0] _2865;
    wire [7:0] _2863;
    wire [7:0] _2866;
    wire [7:0] _2867;
    wire [7:0] _2872;
    wire [7:0] _2879;
    wire [7:0] _3013;
    wire [7:0] _3014;
    wire [7:0] _3015;
    wire [7:0] _3016;
    wire [7:0] _3017;
    wire [3:0] _3068;
    wire [3:0] _3034;
    wire [1:0] _3020;
    wire [3:0] _3024;
    wire [3:0] _3019;
    wire [1:0] _3018;
    reg [3:0] _3069;
    wire _8750;
    wire _8749;
    wire [7:0] _8751;
    wire [7:0] _3130;
    wire [7:0] _34;
    reg [7:0] _3109;
    wire [7:0] _35;
    wire [7:0] _8744;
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
    wire [4:0] _3141;
    wire [4:0] _3142;
    wire [4:0] _3136;
    wire [4:0] _3137;
    wire [4:0] _3143;
    reg [4:0] _3146;
    wire [4:0] _36;
    wire _3160;
    wire _3161;
    reg [7:0] _3162;
    wire [4:0] _3155;
    wire [4:0] _3156;
    wire [4:0] _37;
    reg [4:0] _3140;
    reg [7:0] _3349;
    wire [7:0] _38;
    wire [7:0] _8741;
    wire [7:0] _8735;
    wire [7:0] _8734;
    wire [7:0] _8733;
    wire [7:0] _8732;
    wire [7:0] _8731;
    wire [2:0] _3415;
    wire _3416;
    wire _3417;
    wire [47:0] _3414;
    reg [47:0] _3418;
    wire [2:0] _3409;
    wire _3410;
    wire _3411;
    reg [47:0] _3412;
    wire [2:0] _3403;
    wire _3404;
    wire _3405;
    reg [47:0] _3406;
    wire [2:0] _3397;
    wire _3398;
    wire _3399;
    reg [47:0] _3400;
    wire [2:0] _3391;
    wire _3392;
    wire _3393;
    reg [47:0] _3394;
    wire [2:0] _3385;
    wire _3386;
    wire _3387;
    reg [47:0] _3388;
    wire [2:0] _3379;
    wire _3380;
    wire _3381;
    reg [47:0] _3382;
    wire [2:0] _3358;
    wire [2:0] _3359;
    wire [2:0] _39;
    reg [2:0] _3356;
    wire _3374;
    wire _3375;
    reg [47:0] _3376;
    wire [2:0] _3369;
    wire [2:0] _3370;
    wire [2:0] _40;
    reg [2:0] _3367;
    reg [47:0] _3419;
    wire [47:0] _41;
    wire [7:0] _8730;
    wire [2:0] _8729;
    reg [7:0] _8736;
    wire [7:0] _8738;
    wire [7:0] _8727;
    wire [7:0] _8726;
    wire [7:0] _8725;
    wire [31:0] _43;
    wire _3420;
    wire _3421;
    wire [31:0] _3423;
    wire [31:0] _44;
    wire [7:0] _8724;
    wire [1:0] _8723;
    reg [7:0] _8728;
    wire [5:0] _8716;
    wire _3450;
    wire _3451;
    wire _3452;
    wire _3454;
    wire _45;
    reg _3449;
    wire _46;
    wire _47;
    wire [7:0] _8717;
    wire _3714;
    wire _3715;
    wire _3712;
    wire _3716;
    reg [7:0] _3706;
    wire [7:0] _3697;
    wire [7:0] _3698;
    wire [7:0] _3484;
    wire [7:0] _3483;
    wire [7:0] _3485;
    wire [7:0] _3481;
    wire [7:0] _3480;
    wire [7:0] _3479;
    wire [7:0] _3478;
    reg [7:0] _3482;
    wire [7:0] _3486;
    wire [7:0] _3487;
    wire [7:0] _3476;
    wire [7:0] _3477;
    wire [7:0] _3488;
    wire [7:0] _3538;
    wire [7:0] _3539;
    wire [7:0] _3541;
    wire [7:0] _3543;
    wire [7:0] _48;
    reg [7:0] f_poe;
    wire [7:0] _3699;
    reg [7:0] _3702;
    wire [7:0] _3692;
    reg _3010;
    wire _3008;
    wire _3007;
    wire _3005;
    wire _3006;
    wire _3004;
    wire _3003;
    wire _3002;
    wire [2:0] _3001;
    reg _3009;
    wire _3000;
    wire _3011;
    reg _2998;
    wire _2996;
    wire _2995;
    wire _2993;
    wire _2994;
    wire _2992;
    wire _2991;
    wire _2990;
    wire [2:0] _2989;
    reg _2997;
    wire _2988;
    wire _2999;
    reg _2986;
    wire _2984;
    wire _2983;
    wire _2981;
    wire _2982;
    wire _2980;
    wire _2979;
    wire _2978;
    wire [2:0] _2977;
    reg _2985;
    wire _2976;
    wire _2987;
    reg _2974;
    wire _2972;
    wire _2971;
    wire _2969;
    wire _2970;
    wire _2968;
    wire _2967;
    wire _2966;
    wire [2:0] _2965;
    reg _2973;
    wire _2964;
    wire _2975;
    reg _2962;
    wire _2960;
    wire _2959;
    wire _2957;
    wire _2958;
    wire _2956;
    wire _2955;
    wire _2954;
    wire [2:0] _2953;
    reg _2961;
    wire _2952;
    wire _2963;
    reg _2950;
    wire _2948;
    wire _2947;
    wire _2945;
    wire _2946;
    wire _2944;
    wire _2943;
    wire _2942;
    wire [2:0] _2941;
    reg _2949;
    wire _2940;
    wire _2951;
    reg _2938;
    wire _2936;
    wire _2935;
    wire _2933;
    wire _2934;
    wire _2932;
    wire _2931;
    wire _2930;
    wire [2:0] _2929;
    reg _2937;
    wire _2928;
    wire _2939;
    wire _3583;
    wire _3580;
    wire _3581;
    wire _3582;
    wire _3584;
    wire _3586;
    wire _49;
    reg _2924;
    wire _2921;
    wire f_lane1_ck;
    wire _3626;
    wire _3623;
    wire _3624;
    wire _3625;
    wire _3627;
    wire _3629;
    wire _50;
    reg _2919;
    wire _2916;
    wire f_lane0_ck;
    reg _2926;
    wire _2914;
    wire _2913;
    wire _2909;
    wire _2910;
    wire _2908;
    wire _2907;
    wire [3:0] _3656;
    wire [7:0] _3658;
    wire [1:0] _3653;
    wire [5:0] _3652;
    wire [7:0] _3654;
    wire [6:0] _3648;
    wire [7:0] _3650;
    wire _3647;
    wire [7:0] _3651;
    wire _3646;
    wire [7:0] _3655;
    wire _3645;
    wire [7:0] _3659;
    wire [7:0] _3660;
    wire [3:0] _3533;
    wire [7:0] _3535;
    wire [5:0] _3529;
    wire [7:0] _3531;
    wire [6:0] _3525;
    wire [7:0] _3527;
    wire [7:0] _3522;
    wire [7:0] _3521;
    wire [7:0] _3520;
    reg [7:0] _3524;
    wire _3504;
    wire [7:0] _3528;
    wire _3503;
    wire [7:0] _3532;
    wire _3502;
    wire [7:0] _3536;
    wire _3489;
    wire f_a_tx_en;
    wire [7:0] _3537;
    wire [7:0] _3643;
    wire [7:0] _3638;
    wire [7:0] _3637;
    wire [7:0] _3639;
    wire [7:0] _3635;
    wire [7:0] _3634;
    wire [7:0] _3633;
    wire [7:0] _3632;
    reg [7:0] _3636;
    wire [7:0] _3640;
    wire [7:0] _3641;
    wire [7:0] _3473;
    wire [7:0] _3472;
    wire [7:0] _3474;
    wire [7:0] _3470;
    wire [7:0] _3469;
    wire [7:0] _3468;
    wire [7:0] _3467;
    reg [7:0] _3471;
    wire [7:0] f_a_mask;
    wire [7:0] _3630;
    wire [7:0] _3631;
    wire [7:0] _3642;
    wire [7:0] _3644;
    wire [7:0] _3661;
    wire _3464;
    wire f_drive;
    wire _3466;
    wire [7:0] _3662;
    wire [7:0] _3664;
    wire [7:0] _51;
    reg [7:0] f_pout;
    wire _2904;
    wire [23:0] _2899;
    wire [2:0] _2900;
    reg _2915;
    wire [5:0] _3669;
    wire [5:0] _3668;
    wire _3670;
    wire _3666;
    wire _3667;
    wire _3671;
    wire [7:0] _3672;
    wire [7:0] _52;
    reg [7:0] _2888;
    wire _2889;
    wire _2927;
    wire [7:0] _3012;
    wire [7:0] _53;
    wire [7:0] _3693;
    reg [7:0] _3696;
    wire [7:0] _3703;
    wire [7:0] _3707;
    wire _3709;
    wire _3710;
    wire _3689;
    wire _3690;
    wire [1:0] _3686;
    wire _3687;
    wire _3691;
    wire _3683;
    wire [5:0] _3681;
    wire _3682;
    wire _3684;
    wire _3680;
    wire _3685;
    wire [3:0] f_trip_now;
    wire [3:0] _3718;
    wire [3:0] _3720;
    wire [3:0] _54;
    reg [3:0] _3678;
    wire [3:0] _55;
    wire [7:0] _8715;
    wire [7:0] _8713;
    wire [7:0] _8712;
    wire [7:0] _8711;
    wire [31:0] _4368;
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
    wire _4286;
    wire [31:0] _4289;
    wire _4278;
    wire [31:0] _4281;
    wire _4270;
    wire [31:0] _4273;
    wire _4262;
    wire [31:0] _4265;
    wire _4254;
    wire [31:0] _4257;
    wire _4246;
    wire [31:0] _4249;
    wire _4238;
    wire [31:0] _4241;
    wire _4230;
    wire [31:0] _4233;
    wire _4222;
    wire [31:0] _4225;
    wire _4214;
    wire [31:0] _4217;
    wire [7:0] _4206;
    wire [2:0] _4189;
    wire [28:0] _3728;
    wire [28:0] _3730;
    wire [28:0] _3731;
    wire [2:0] _3724;
    wire _3726;
    wire [28:0] _3732;
    wire [28:0] _56;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4186;
    wire [2:0] _3750;
    wire _3746;
    wire _3747;
    wire _3744;
    wire _3748;
    wire [2:0] _3751;
    wire _3741;
    wire _3742;
    wire _3739;
    wire _3738;
    wire _3740;
    wire _3743;
    wire [2:0] _3753;
    wire _3734;
    wire [2:0] _3754;
    wire [2:0] _57;
    reg [2:0] _3737;
    wire _4177;
    wire [2:0] _4179;
    wire [2:0] _3771;
    wire _3767;
    wire _3768;
    wire _3765;
    wire _3769;
    wire [2:0] _3772;
    wire _3762;
    wire _3763;
    wire _3760;
    wire _3759;
    wire _3761;
    wire _3764;
    wire [2:0] _3774;
    wire _3755;
    wire [2:0] _3775;
    wire [2:0] _58;
    reg [2:0] _3758;
    wire _4174;
    wire [2:0] _4176;
    wire [2:0] _4180;
    wire [2:0] _3792;
    wire _3788;
    wire _3789;
    wire _3786;
    wire _3790;
    wire [2:0] _3793;
    wire _3783;
    wire _3784;
    wire _3781;
    wire _3780;
    wire _3782;
    wire _3785;
    wire [2:0] _3795;
    wire _3776;
    wire [2:0] _3796;
    wire [2:0] _59;
    reg [2:0] _3779;
    wire _4170;
    wire [2:0] _4172;
    wire [2:0] _3813;
    wire _3809;
    wire _3810;
    wire _3807;
    wire _3811;
    wire [2:0] _3814;
    wire _3804;
    wire _3805;
    wire _3802;
    wire _3801;
    wire _3803;
    wire _3806;
    wire [2:0] _3816;
    wire _3797;
    wire [2:0] _3817;
    wire [2:0] _60;
    reg [2:0] _3800;
    wire _4167;
    wire [2:0] _4169;
    wire [2:0] _4173;
    wire [2:0] _4181;
    wire [2:0] _3834;
    wire _3830;
    wire _3831;
    wire _3828;
    wire _3832;
    wire [2:0] _3835;
    wire _3825;
    wire _3826;
    wire _3823;
    wire _3822;
    wire _3824;
    wire _3827;
    wire [2:0] _3837;
    wire _3818;
    wire [2:0] _3838;
    wire [2:0] _61;
    reg [2:0] _3821;
    wire _4162;
    wire [2:0] _4164;
    wire [2:0] _3855;
    wire _3851;
    wire _3852;
    wire _3849;
    wire _3853;
    wire [2:0] _3856;
    wire _3846;
    wire _3847;
    wire _3844;
    wire _3843;
    wire _3845;
    wire _3848;
    wire [2:0] _3858;
    wire _3839;
    wire [2:0] _3859;
    wire [2:0] _62;
    reg [2:0] _3842;
    wire _4159;
    wire [2:0] _4161;
    wire [2:0] _4165;
    wire [2:0] _3876;
    wire _3872;
    wire _3873;
    wire _3870;
    wire _3874;
    wire [2:0] _3877;
    wire _3867;
    wire _3868;
    wire _3865;
    wire _3864;
    wire _3866;
    wire _3869;
    wire [2:0] _3879;
    wire _3860;
    wire [2:0] _3880;
    wire [2:0] _63;
    reg [2:0] _3863;
    wire _4155;
    wire [2:0] _4157;
    wire [2:0] _3897;
    wire _3893;
    wire _3894;
    wire _3891;
    wire _3895;
    wire [2:0] _3898;
    wire _3888;
    wire _3889;
    wire _3886;
    wire _3885;
    wire _3887;
    wire _3890;
    wire [2:0] _3900;
    wire _3881;
    wire [2:0] _3901;
    wire [2:0] _64;
    reg [2:0] _3884;
    wire _4152;
    wire [2:0] _4154;
    wire [2:0] _4158;
    wire [2:0] _4166;
    wire [2:0] _4182;
    wire _4147;
    wire _4146;
    wire _4148;
    wire _4144;
    wire _4143;
    wire _4145;
    wire _4149;
    wire _4140;
    wire _4139;
    wire _4141;
    wire _4137;
    wire _4136;
    wire _4138;
    wire _4142;
    wire _4150;
    wire [2:0] _4183;
    wire [2:0] _3920;
    wire _3916;
    wire _3917;
    wire _3914;
    wire _3918;
    wire [2:0] _3921;
    wire _3911;
    wire _3912;
    wire _3910;
    wire _3913;
    wire [2:0] _3923;
    wire _3904;
    wire [2:0] _3909;
    wire _3902;
    wire [2:0] _3924;
    wire [2:0] _65;
    reg [2:0] _3907;
    wire _4125;
    wire _4124;
    wire _4126;
    wire [2:0] _4128;
    wire [2:0] _3942;
    wire _3938;
    wire _3939;
    wire _3936;
    wire _3940;
    wire [2:0] _3943;
    wire _3933;
    wire _3934;
    wire _3932;
    wire _3935;
    wire [2:0] _3945;
    wire _3926;
    wire [2:0] _3931;
    wire _3925;
    wire [2:0] _3946;
    wire [2:0] _66;
    reg [2:0] _3929;
    wire _4120;
    wire _4119;
    wire _4121;
    wire [2:0] _4123;
    wire _4129;
    wire [2:0] _4130;
    wire [2:0] _3964;
    wire _3960;
    wire _3961;
    wire _3958;
    wire _3962;
    wire [2:0] _3965;
    wire _3955;
    wire _3956;
    wire _3954;
    wire _3957;
    wire [2:0] _3967;
    wire _3948;
    wire [2:0] _3953;
    wire _3947;
    wire [2:0] _3968;
    wire [2:0] _67;
    reg [2:0] _3951;
    wire _4113;
    wire _4112;
    wire _4114;
    wire [2:0] _4116;
    wire [2:0] _3986;
    wire _3982;
    wire _3983;
    wire _3980;
    wire _3984;
    wire [2:0] _3987;
    wire _3977;
    wire _3978;
    wire _3976;
    wire _3979;
    wire [2:0] _3989;
    wire _3970;
    wire [2:0] _3975;
    wire _3969;
    wire [2:0] _3990;
    wire [2:0] _68;
    reg [2:0] _3973;
    wire _4108;
    wire _4107;
    wire _4109;
    wire [2:0] _4111;
    wire _4117;
    wire [2:0] _4118;
    wire _4131;
    wire [2:0] _4132;
    wire [2:0] _4008;
    wire _4004;
    wire _4005;
    wire _4002;
    wire _4006;
    wire [2:0] _4009;
    wire _3999;
    wire _4000;
    wire _3998;
    wire _4001;
    wire [2:0] _4011;
    wire _3992;
    wire [2:0] _3997;
    wire _3991;
    wire [2:0] _4012;
    wire [2:0] _69;
    reg [2:0] _3995;
    wire _4099;
    wire _4098;
    wire _4100;
    wire [2:0] _4102;
    wire [2:0] _4030;
    wire _4026;
    wire _4027;
    wire _4024;
    wire _4028;
    wire [2:0] _4031;
    wire _4021;
    wire _4022;
    wire _4020;
    wire _4023;
    wire [2:0] _4033;
    wire _4014;
    wire [2:0] _4019;
    wire _4013;
    wire [2:0] _4034;
    wire [2:0] _70;
    reg [2:0] _4017;
    wire _4094;
    wire _4093;
    wire _4095;
    wire [2:0] _4097;
    wire _4103;
    wire [2:0] _4104;
    wire [2:0] _4052;
    wire _4048;
    wire _4049;
    wire _4046;
    wire _4050;
    wire [2:0] _4053;
    wire _4043;
    wire _4044;
    wire _4042;
    wire _4045;
    wire [2:0] _4055;
    wire _4036;
    wire [2:0] _4041;
    wire _4035;
    wire [2:0] _4056;
    wire [2:0] _71;
    reg [2:0] _4039;
    wire _4087;
    wire _4086;
    wire _4088;
    wire [2:0] _4090;
    wire [2:0] _4074;
    wire _4070;
    wire _4071;
    wire _4068;
    wire _4072;
    wire [2:0] _4075;
    wire _4065;
    wire _4066;
    wire _4064;
    wire _4067;
    wire [2:0] _4077;
    wire _4058;
    wire [2:0] _4063;
    wire _4057;
    wire [2:0] _4078;
    wire [2:0] _72;
    reg [2:0] _4061;
    wire _4082;
    wire _4081;
    wire _4083;
    wire [2:0] _4085;
    wire _4091;
    wire [2:0] _4092;
    wire _4105;
    wire [2:0] _4106;
    wire _4133;
    wire [2:0] _4134;
    wire [2:0] _4135;
    wire [2:0] _4184;
    wire [2:0] _4079;
    wire _4185;
    wire [28:0] _4188;
    wire [31:0] _4190;
    wire [47:0] _4191;
    reg [47:0] _4194;
    wire [47:0] _73;
    wire [5:0] _4205;
    wire [1:0] _4203;
    reg [1:0] _3023;
    wire [1:0] _4204;
    wire [1:0] _3056;
    wire [1:0] _3058;
    reg [1:0] _3061;
    wire [19:0] _4207;
    wire [31:0] _4209;
    wire [31:0] _4210;
    wire [30:0] _4211;
    wire [31:0] _4213;
    wire [31:0] _4218;
    wire [30:0] _4219;
    wire [31:0] _4221;
    wire [31:0] _4226;
    wire [30:0] _4227;
    wire [31:0] _4229;
    wire [31:0] _4234;
    wire [30:0] _4235;
    wire [31:0] _4237;
    wire [31:0] _4242;
    wire [30:0] _4243;
    wire [31:0] _4245;
    wire [31:0] _4250;
    wire [30:0] _4251;
    wire [31:0] _4253;
    wire [31:0] _4258;
    wire [30:0] _4259;
    wire [31:0] _4261;
    wire [31:0] _4266;
    wire [30:0] _4267;
    wire [31:0] _4269;
    wire [31:0] _4274;
    wire [30:0] _4275;
    wire [31:0] _4277;
    wire [31:0] _4282;
    wire [30:0] _4283;
    wire [31:0] _4285;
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
    reg _3074;
    reg _3027;
    wire _4199;
    wire [31:0] _4371;
    reg _4197;
    wire _4198;
    wire [31:0] _4373;
    wire [31:0] _74;
    reg [31:0] _4202;
    wire [31:0] _75;
    wire [7:0] _8710;
    wire [2:0] _8709;
    reg [7:0] _8719;
    wire [7:0] _8707;
    wire [7:0] _8705;
    wire [7:0] _8703;
    wire [7:0] _8701;
    wire [7:0] _8699;
    wire [7:0] _8697;
    wire [7:0] _8695;
    wire [7:0] _8693;
    wire [2:0] _8691;
    reg [7:0] _8708;
    wire _8690;
    wire [7:0] _8720;
    wire [7:0] _76;
    wire [7:0] _8687;
    wire [7:0] _8686;
    wire [7:0] _8684;
    wire [15:0] _77;
    wire [7:0] _8683;
    wire [7:0] _78;
    wire [3:0] _8681;
    wire [7:0] _8682;
    wire [7:0] _8679;
    wire [3:0] _8677;
    wire [7:0] _8678;
    wire [23:0] _4377;
    wire [23:0] _79;
    wire [7:0] _8675;
    wire [7:0] _8674;
    wire [7:0] _8673;
    wire [7:0] _8672;
    wire [7:0] _8671;
    wire [7:0] _4410;
    wire _4406;
    wire _4407;
    wire _4398;
    wire _4395;
    wire _4396;
    wire _4392;
    wire _4389;
    wire _4390;
    wire _4391;
    wire _4393;
    wire _4397;
    wire _4399;
    wire _4388;
    wire _4400;
    wire _4401;
    wire _4408;
    wire [7:0] _4411;
    wire [7:0] _4413;
    wire [7:0] _80;
    reg [7:0] _4404;
    wire [7:0] _4449;
    wire _4445;
    wire _4446;
    wire _4437;
    wire _4434;
    wire _4435;
    wire _4431;
    wire _4428;
    wire _4429;
    wire _4430;
    wire _4432;
    wire _4436;
    wire _4438;
    wire _4387;
    wire _4426;
    wire _4427;
    wire _4439;
    wire _4440;
    wire _4447;
    wire [7:0] _4450;
    wire [7:0] _4452;
    wire [7:0] _81;
    reg [7:0] _4443;
    wire [7:0] _4495;
    wire _4491;
    wire _4492;
    wire _4485;
    wire _4486;
    wire _4493;
    wire [7:0] _4496;
    wire [7:0] _4498;
    wire [7:0] _82;
    reg [7:0] _4489;
    wire [7:0] _4508;
    wire _4504;
    wire _4505;
    wire _4506;
    wire [7:0] _4509;
    wire [7:0] _4511;
    wire [7:0] _83;
    reg [7:0] _4502;
    wire [7:0] _4544;
    wire _4540;
    wire _4541;
    wire _4535;
    wire _4542;
    wire [7:0] _4545;
    wire _4525;
    wire _4524;
    wire _4526;
    wire _4527;
    wire _84;
    reg _4380;
    wire [7:0] _4547;
    wire [7:0] _85;
    reg [7:0] _4538;
    wire [39:0] _4548;
    wire [39:0] _86;
    wire [7:0] _8670;
    wire [3:0] _8669;
    reg [7:0] _8688;
    wire [7:0] _8666;
    wire [6:0] _87;
    wire [7:0] _8664;
    wire [7:0] _8663;
    wire [4:0] _8660;
    wire _8658;
    wire [7:0] _8661;
    wire [7:0] _8657;
    wire [7:0] _8656;
    wire [7:0] _8655;
    wire [7:0] _8654;
    wire _4581;
    wire _4586;
    wire _4570;
    wire _4575;
    wire _4587;
    wire _4563;
    wire _4564;
    wire _4588;
    wire _4593;
    wire _4595;
    wire _88;
    reg _4591;
    wire _89;
    wire _4596;
    wire _4612;
    wire _4617;
    wire _4619;
    wire _90;
    reg _4615;
    wire _91;
    wire _92;
    wire _93;
    wire [7:0] _8653;
    wire [3:0] _4628;
    wire _4630;
    wire [7:0] _4631;
    wire [7:0] _4632;
    wire [7:0] _94;
    reg [7:0] _2892;
    wire [3:0] _4633;
    wire _4635;
    wire [7:0] _4636;
    wire [7:0] _4637;
    wire [7:0] _95;
    reg [7:0] _2895;
    wire [3:0] _4638;
    wire _4640;
    wire [7:0] _4641;
    wire [7:0] _4642;
    wire [7:0] _96;
    reg [7:0] _2898;
    wire [3:0] _8651;
    reg [7:0] _8667;
    wire [7:0] _8649;
    wire [2:0] _4678;
    wire [2:0] _4648;
    wire [2:0] _4649;
    wire [2:0] _4679;
    wire [2:0] _4681;
    wire [2:0] _4683;
    wire [2:0] _97;
    reg [2:0] _4645;
    wire [7:0] _4726;
    wire [2:0] _4719;
    wire [2:0] _4689;
    wire [2:0] _4690;
    wire [2:0] _4720;
    wire [2:0] _4722;
    wire [2:0] _4724;
    wire [2:0] _98;
    reg [2:0] _4686;
    wire [7:0] _4725;
    wire [15:0] _4727;
    wire [15:0] _99;
    wire [7:0] _8648;
    wire [7:0] _8647;
    wire [7:0] _8646;
    wire [23:0] _4744;
    wire [3:0] _4740;
    wire _4742;
    wire _4738;
    wire _4736;
    wire _4739;
    wire _4743;
    wire [23:0] _4745;
    wire [23:0] _4746;
    wire [23:0] _4747;
    wire [23:0] _100;
    reg [23:0] _4733;
    wire [7:0] _8645;
    wire [31:0] _4748;
    wire [31:0] _4749;
    wire [31:0] _101;
    reg [31:0] ts_reg;
    wire [31:0] _102;
    wire [7:0] _8644;
    wire [5:0] _103;
    wire [7:0] _8643;
    wire [2:0] _4828;
    wire [2:0] _4830;
    wire [2:0] _104;
    reg [2:0] _4827;
    wire [2:0] _105;
    wire _4823;
    wire [2:0] _4813;
    wire [2:0] _4810;
    wire [2:0] _4814;
    wire [2:0] _4806;
    wire [2:0] _4807;
    wire [2:0] _4815;
    wire _4798;
    wire _4791;
    wire _4792;
    wire _4793;
    wire _4794;
    wire _4799;
    wire _4800;
    wire _4784;
    wire _4785;
    wire _4783;
    wire _4786;
    wire _4787;
    wire _4788;
    wire _4780;
    wire _4781;
    wire _4838;
    wire _4840;
    wire [1:0] _4842;
    wire _4835;
    wire _4837;
    wire [1:0] _4844;
    wire [1:0] _4845;
    wire [1:0] _106;
    reg [1:0] _4777;
    wire _4778;
    wire _4779;
    wire _4782;
    wire _4789;
    wire _107;
    reg f_tw_v;
    wire _4771;
    wire _4772;
    wire _108;
    reg _1778;
    wire _4768;
    wire _4767;
    wire _4769;
    wire _4765;
    wire _4762;
    wire _4757;
    wire _4758;
    wire _4759;
    wire _4760;
    wire _4763;
    wire [1:0] _1851;
    wire _1853;
    wire _4848;
    wire _1755;
    wire _1756;
    wire _4849;
    wire _109;
    reg _1822;
    wire _4764;
    wire _4766;
    wire _4770;
    wire _4773;
    wire _4754;
    wire _4753;
    wire _4755;
    wire _4774;
    wire _4790;
    wire _4801;
    wire [2:0] _4816;
    wire _4818;
    wire _4819;
    wire _4824;
    wire _4856;
    wire _4852;
    wire _4851;
    wire _4853;
    wire _4854;
    wire _110;
    reg _3675;
    wire _4858;
    wire _111;
    reg _4822;
    wire _112;
    wire _113;
    wire _4533;
    wire [7:0] _4860;
    wire [7:0] _4861;
    wire [7:0] _4863;
    wire [7:0] _114;
    reg [7:0] _1844;
    wire _4870;
    wire _4872;
    wire _472;
    wire _468;
    wire _473;
    wire [23:0] _461;
    wire [23:0] _4866;
    wire [23:0] _4865;
    wire [23:0] _4867;
    wire [23:0] _4868;
    wire [23:0] _115;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _462;
    wire _457;
    wire _463;
    wire _464;
    wire _474;
    wire _4873;
    wire _4875;
    wire _116;
    reg _467;
    wire [3:0] _4884;
    wire _4886;
    wire _4881;
    wire _4882;
    wire _4879;
    wire _4877;
    wire _4878;
    wire _4880;
    wire _4883;
    wire _4887;
    wire [7:0] _4888;
    wire [7:0] _117;
    reg [7:0] _451;
    wire [7:0] _452;
    wire _454;
    wire _455;
    wire _4890;
    wire _4892;
    wire _118;
    reg f_tr_first;
    wire _437;
    wire _432;
    wire _433;
    wire _438;
    wire _456;
    wire _4532;
    wire _4534;
    wire [7:0] _119;
    reg [7:0] _1715;
    wire [7:0] _1712;
    wire _4529;
    wire _4530;
    wire _4893;
    wire _4894;
    wire _120;
    reg _1710;
    wire _4895;
    wire _121;
    reg f_tr_on;
    wire _1706;
    wire _1705;
    wire _1707;
    wire _4528;
    wire _4531;
    wire _4896;
    wire _4898;
    wire _4900;
    wire _122;
    reg _3067;
    wire _123;
    wire _4499;
    wire _4905;
    wire _4907;
    wire _124;
    reg _4903;
    wire _125;
    wire _4908;
    wire f_pkt_drop1;
    wire _126;
    wire _4910;
    wire f_pkt_drop0;
    wire _127;
    wire _4917;
    wire _4915;
    wire _4483;
    wire _4476;
    wire _4484;
    wire _4424;
    wire _4420;
    wire _4425;
    wire _4912;
    wire _128;
    wire _4913;
    wire _4914;
    wire _4916;
    wire _4918;
    wire _4920;
    wire _4922;
    wire _129;
    reg _3064;
    wire _130;
    wire [7:0] _8641;
    wire _4924;
    wire [7:0] _4925;
    wire [7:0] _4926;
    wire [7:0] _131;
    reg [7:0] _2885;
    wire [7:0] _8640;
    wire [7:0] _8638;
    wire _132;
    wire _133;
    wire _134;
    wire _8635;
    wire _135;
    wire _8634;
    wire _3028;
    wire _3029;
    wire _136;
    wire _4936;
    wire _4935;
    wire _4937;
    wire _4938;
    wire _4940;
    wire _4929;
    wire _4928;
    wire _4930;
    wire _4931;
    wire _137;
    reg _4934;
    wire _4942;
    wire _4944;
    wire _138;
    reg _3102;
    wire [3:0] _4961;
    wire [3:0] _4959;
    wire [3:0] _4962;
    wire _3363;
    wire [2:0] _4950;
    wire _4952;
    wire _4948;
    wire _4949;
    wire _4953;
    wire _4956;
    wire _139;
    reg _3362;
    wire _3364;
    wire _3351;
    wire _3352;
    wire _3353;
    wire _4957;
    wire [3:0] _4963;
    reg [3:0] _4966;
    wire [3:0] _140;
    wire _3096;
    wire _3097;
    wire [4:0] _4970;
    wire [3:0] _4967;
    wire _4969;
    wire [4:0] _4971;
    wire [4:0] _4972;
    wire [4:0] _141;
    reg [4:0] _3089;
    wire [5:0] _3090;
    wire _3091;
    wire _3092;
    wire _3086;
    wire _3093;
    wire [4:0] _4977;
    wire _4976;
    wire [5:0] _4978;
    wire [3:0] _4973;
    wire _4975;
    wire [5:0] _4979;
    wire [5:0] _4980;
    wire [5:0] _142;
    reg [5:0] _3077;
    wire [4:0] _3078;
    wire _3080;
    wire [4:0] _3082;
    wire [5:0] _3083;
    wire _3084;
    wire _3085;
    wire _3094;
    wire _3098;
    wire _3099;
    wire _3103;
    wire _143;
    wire _4985;
    wire _4987;
    wire _4983;
    wire _4989;
    wire _4990;
    wire _4991;
    wire _4981;
    wire _4992;
    wire _4994;
    wire _144;
    reg _3033;
    wire _145;
    wire [1:0] _8564;
    wire [1:0] _8560;
    wire _8551;
    wire [1:0] _8553;
    wire _8550;
    wire [1:0] _8555;
    wire _8549;
    wire [1:0] _8557;
    wire [1:0] _8558;
    wire [7:0] _1695;
    wire _1697;
    wire _1688;
    wire [15:0] _1683;
    wire _1684;
    wire _1685;
    wire _1682;
    wire _1686;
    wire _1689;
    wire [3:0] _1679;
    wire _1681;
    wire _1690;
    wire _1677;
    wire _1673;
    wire _1674;
    wire _1671;
    wire _1675;
    wire _1678;
    wire _1669;
    wire [15:0] _1664;
    wire _1665;
    wire _1662;
    wire _1666;
    wire _1660;
    wire _1667;
    wire _1670;
    wire [1:0] _1659;
    reg _1691;
    wire _1658;
    wire _1692;
    wire [15:0] _1643;
    wire _1645;
    wire [16:0] _1638;
    wire [15:0] _1633;
    wire [15:0] _1631;
    wire [15:0] _1630;
    wire _1628;
    wire _1629;
    wire [15:0] _1632;
    wire [15:0] _1634;
    wire [16:0] _1635;
    wire [16:0] _1636;
    reg [16:0] _1639;
    wire _1640;
    wire _1641;
    wire [15:0] _1623;
    wire _1625;
    wire [13:0] _1615;
    wire [16:0] _1616;
    wire [15:0] _1612;
    wire [15:0] _1610;
    wire [15:0] _1609;
    wire _1607;
    wire _1608;
    wire [15:0] _1611;
    wire [15:0] _1613;
    wire [16:0] _1614;
    wire [16:0] _1617;
    reg [16:0] _1620;
    wire [16:0] _1605;
    wire _1621;
    wire _1622;
    wire _1626;
    wire _1642;
    wire [1:0] _1547;
    reg [15:0] _1602;
    wire _1604;
    wire _1646;
    wire [7:0] _1596;
    wire _1598;
    wire _1599;
    wire _1595;
    wire _1600;
    wire [7:0] _1589;
    wire [7:0] _1587;
    wire [7:0] _1588;
    wire [7:0] _1590;
    wire _1592;
    wire _1593;
    wire _1601;
    wire _1647;
    wire _1657;
    wire _1693;
    wire _1694;
    wire _1698;
    wire f_fire3;
    wire [7:0] _1116;
    wire _1118;
    wire _1104;
    wire _1100;
    wire _1101;
    wire _1098;
    wire _1102;
    wire _1105;
    wire [3:0] _1095;
    wire _1097;
    wire _1106;
    wire _1090;
    wire _1086;
    wire _1087;
    wire _1084;
    wire _1088;
    wire _1091;
    wire _1082;
    wire [15:0] _1077;
    wire _1078;
    wire _1072;
    wire _1079;
    wire _1070;
    wire _1080;
    wire _1083;
    wire [1:0] _1069;
    reg _1107;
    wire _1068;
    wire _1108;
    wire [15:0] _944;
    wire _946;
    wire [15:0] _934;
    wire [15:0] _932;
    wire [15:0] _931;
    wire _929;
    wire _930;
    wire [15:0] _933;
    wire [15:0] _935;
    wire [16:0] _936;
    wire [16:0] _937;
    reg [16:0] _940;
    wire _941;
    wire _942;
    wire [15:0] _924;
    wire _926;
    wire [16:0] _917;
    wire [15:0] _555;
    wire [15:0] _550;
    wire [15:0] _549;
    wire _547;
    wire _548;
    wire [15:0] _551;
    wire [15:0] _556;
    wire [16:0] _557;
    wire [16:0] _918;
    reg [16:0] _921;
    wire [16:0] _537;
    wire _922;
    wire _923;
    wire _927;
    wire _943;
    wire [1:0] _523;
    reg [15:0] _533;
    wire _535;
    wire _947;
    wire [7:0] _517;
    wire _519;
    wire _520;
    wire _507;
    wire _521;
    wire [7:0] _500;
    wire [7:0] _498;
    wire [7:0] _499;
    wire [7:0] _501;
    wire _503;
    wire _8276;
    wire [127:0] _8277;
    wire [2:0] _8268;
    wire [2:0] _8270;
    wire [2:0] _8264;
    wire _8259;
    wire [2:0] _8261;
    wire [7:0] _3051;
    wire _3053;
    wire _3054;
    wire _3049;
    wire _3050;
    wire f_unexp_now;
    wire _4998;
    wire _4999;
    wire _5001;
    wire _5002;
    wire _4997;
    wire _4995;
    wire _5003;
    wire _146;
    reg _3046;
    wire _3047;
    wire [15:0] _8253;
    wire _8249;
    wire [14:0] _8248;
    wire [15:0] _8250;
    wire [15:0] _8245;
    wire [15:0] _8246;
    wire _8242;
    wire _8243;
    wire _8244;
    wire [15:0] _8247;
    wire _8239;
    wire _8240;
    wire [15:0] _8251;
    wire _8237;
    wire _609;
    wire _613;
    wire _607;
    wire _614;
    wire _602;
    wire [5:0] _5052;
    wire [5:0] _147;
    reg [5:0] f_pf_loc;
    wire [5:0] _5044;
    wire [5:0] _5043;
    wire [5:0] _5045;
    wire _5041;
    wire _5040;
    wire _5042;
    wire [5:0] _5046;
    wire [5:0] _5037;
    wire [5:0] _5036;
    wire [5:0] _5038;
    wire _5034;
    wire _5033;
    wire _5035;
    wire [5:0] _5039;
    wire _1651;
    wire _1650;
    wire _1652;
    wire _1653;
    wire _1654;
    wire [3:0] _1648;
    reg _1655;
    wire _1656;
    wire _5031;
    wire _5029;
    wire _5027;
    wire _952;
    wire _951;
    wire _953;
    wire _957;
    wire _958;
    wire [3:0] _949;
    reg _1060;
    wire _1061;
    wire _5026;
    wire _5028;
    wire _5030;
    wire _5032;
    wire [5:0] _5047;
    wire _5048;
    wire _5049;
    wire _5025;
    wire _5050;
    wire _5020;
    wire _5021;
    wire _5022;
    wire _5015;
    wire _5016;
    wire _5017;
    wire _5010;
    wire _5011;
    wire _5012;
    wire [5:0] _5019;
    wire [5:0] _5014;
    wire [5:0] _5009;
    wire [7:0] _1480;
    wire _1482;
    wire _1473;
    wire _1469;
    wire _1470;
    wire _1467;
    wire _1471;
    wire _1474;
    wire [3:0] _1464;
    wire _1466;
    wire _1475;
    wire _1462;
    wire _1458;
    wire _1459;
    wire _1456;
    wire _1460;
    wire _1463;
    wire _1454;
    wire [15:0] _1449;
    wire _1450;
    wire _1444;
    wire _1451;
    wire _1442;
    wire _1452;
    wire _1455;
    wire [1:0] _1441;
    reg _1476;
    wire _1440;
    wire _1477;
    wire _1433;
    wire _1432;
    wire _1434;
    wire _1435;
    wire _1436;
    wire [3:0] _1430;
    reg _1437;
    wire _1438;
    wire [15:0] _1425;
    wire _1427;
    wire [15:0] _1415;
    wire [15:0] _1413;
    wire [15:0] _1412;
    wire _1410;
    wire _1411;
    wire [15:0] _1414;
    wire [15:0] _1416;
    wire [16:0] _1417;
    wire [16:0] _1418;
    reg [16:0] _1421;
    wire _1422;
    wire _1423;
    wire [15:0] _1405;
    wire _1407;
    wire [16:0] _1398;
    wire [15:0] _1348;
    wire [15:0] _1343;
    wire [15:0] _1342;
    wire _1340;
    wire _1341;
    wire [15:0] _1344;
    wire [15:0] _1349;
    wire [16:0] _1350;
    wire [16:0] _1399;
    reg [16:0] _1402;
    wire [16:0] _1338;
    wire _1403;
    wire _1404;
    wire _1408;
    wire _1424;
    wire [1:0] _1334;
    reg [15:0] _1335;
    wire _1337;
    wire _1428;
    wire [7:0] _1328;
    wire _1330;
    wire _1331;
    wire _1327;
    wire _1332;
    wire [7:0] _1321;
    wire [7:0] _1319;
    wire [7:0] _1320;
    wire [7:0] _1322;
    wire _1324;
    wire _1325;
    wire _1333;
    wire _1429;
    wire _1439;
    wire _1478;
    wire _1479;
    wire _1483;
    wire f_fire2;
    wire [1:0] _1487;
    wire _1150;
    wire f_valid3;
    wire [7:0] _1140;
    wire f_valid2;
    wire [7:0] _1134;
    wire [7:0] _1128;
    wire [7:0] _1122;
    wire [7:0] _1123;
    wire [7:0] _1129;
    wire [7:0] _1135;
    wire [7:0] f_relevant;
    wire [7:0] _1142;
    wire _1144;
    wire _1145;
    wire f_amb_now;
    wire _1147;
    wire _1151;
    wire [7:0] _1114;
    wire [7:0] _5057;
    wire [7:0] _5058;
    wire _5054;
    wire [7:0] _5056;
    wire _5053;
    wire [7:0] _5059;
    wire [7:0] _5061;
    wire [7:0] _148;
    reg [7:0] _1113;
    wire [7:0] f_multi_eff;
    wire [7:0] _1314;
    wire _1316;
    wire _1307;
    wire _1303;
    wire _1304;
    wire _1301;
    wire _1305;
    wire _1308;
    wire [15:0] _1092;
    wire _5066;
    wire _5065;
    wire _5067;
    wire _5064;
    wire _5068;
    wire _5063;
    wire _5069;
    wire [14:0] _5062;
    wire [15:0] _5070;
    wire [15:0] _149;
    reg [15:0] _1094;
    wire [3:0] _1298;
    wire _1300;
    wire _1309;
    wire _1296;
    wire _1292;
    wire _1293;
    wire _1290;
    wire _1294;
    wire _1297;
    wire _1288;
    wire [15:0] _1283;
    wire _1284;
    wire _1278;
    wire _1285;
    wire _1276;
    wire _1286;
    wire _1289;
    wire [1:0] _1275;
    reg _1310;
    wire [1:0] _5071;
    wire [1:0] _5072;
    wire [1:0] _150;
    reg [1:0] _1065;
    wire _1067;
    wire _1274;
    wire _1311;
    wire _5076;
    wire _5074;
    wire _5077;
    wire _5079;
    wire _5081;
    wire _151;
    reg _1059;
    wire [7:0] _5585;
    wire _5586;
    wire [7:0] _5551;
    wire [7:0] _5552;
    wire [15:0] _5553;
    wire [15:0] _5547;
    wire [14:0] _5545;
    wire [15:0] _5546;
    wire [15:0] _5548;
    wire [14:0] _5542;
    wire [15:0] _5543;
    wire [14:0] _5535;
    wire [15:0] _5536;
    wire [15:0] _5538;
    wire [14:0] _5532;
    wire [15:0] _5533;
    wire [14:0] _5525;
    wire [15:0] _5526;
    wire [15:0] _5528;
    wire [14:0] _5522;
    wire [15:0] _5523;
    wire [14:0] _5515;
    wire [15:0] _5516;
    wire [15:0] _5518;
    wire [14:0] _5512;
    wire [15:0] _5513;
    wire [14:0] _5505;
    wire [15:0] _5506;
    wire [15:0] _5508;
    wire [14:0] _5502;
    wire [15:0] _5503;
    wire [14:0] _5495;
    wire [15:0] _5496;
    wire [15:0] _5498;
    wire [14:0] _5492;
    wire [15:0] _5493;
    wire [14:0] _5485;
    wire [15:0] _5486;
    wire [15:0] _5488;
    wire [14:0] _5482;
    wire [15:0] _5483;
    wire [14:0] _5475;
    wire [15:0] _5476;
    wire [15:0] _5478;
    wire [14:0] _5472;
    wire [15:0] _5473;
    wire [15:0] _5468;
    wire [15:0] _5469;
    wire _5470;
    wire [15:0] _5479;
    wire _5480;
    wire [15:0] _5489;
    wire _5490;
    wire [15:0] _5499;
    wire _5500;
    wire [15:0] _5509;
    wire _5510;
    wire [15:0] _5519;
    wire _5520;
    wire [15:0] _5529;
    wire _5530;
    wire [15:0] _5539;
    wire _5540;
    wire [15:0] _5549;
    wire [7:0] _5463;
    wire [6:0] _5460;
    wire [7:0] _5462;
    wire [7:0] _5464;
    wire [6:0] _5457;
    wire [7:0] _5459;
    wire [6:0] _5450;
    wire [7:0] _5452;
    wire [7:0] _5454;
    wire [6:0] _5447;
    wire [7:0] _5449;
    wire [6:0] _5440;
    wire [7:0] _5442;
    wire [7:0] _5444;
    wire [6:0] _5437;
    wire [7:0] _5439;
    wire [6:0] _5430;
    wire [7:0] _5432;
    wire [7:0] _5434;
    wire [6:0] _5427;
    wire [7:0] _5429;
    wire [6:0] _5420;
    wire [7:0] _5422;
    wire [7:0] _5424;
    wire [6:0] _5417;
    wire [7:0] _5419;
    wire [6:0] _5410;
    wire [7:0] _5412;
    wire [7:0] _5414;
    wire [6:0] _5407;
    wire [7:0] _5409;
    wire [6:0] _5400;
    wire [7:0] _5402;
    wire [7:0] _5404;
    wire [6:0] _5397;
    wire [7:0] _5399;
    wire [6:0] _5390;
    wire [7:0] _5392;
    wire [7:0] _5394;
    wire [6:0] _5387;
    wire [7:0] _5389;
    reg [7:0] _5383;
    wire _5103;
    wire [7:0] _5384;
    wire [7:0] _5102;
    wire [7:0] _5385;
    wire _5386;
    wire [7:0] _5395;
    wire _5396;
    wire [7:0] _5405;
    wire _5406;
    wire [7:0] _5415;
    wire _5416;
    wire [7:0] _5425;
    wire _5426;
    wire [7:0] _5435;
    wire _5436;
    wire [7:0] _5445;
    wire _5446;
    wire [7:0] _5455;
    wire _5456;
    wire [7:0] _5465;
    wire [15:0] _5466;
    wire _5096;
    wire [15:0] _5099;
    wire _5557;
    wire [15:0] _5559;
    wire [15:0] _5555;
    wire [15:0] _5560;
    wire [15:0] _152;
    reg [15:0] _4376;
    wire _5576;
    wire _5572;
    wire _5570;
    wire _5571;
    wire _5573;
    wire _5568;
    wire _5574;
    wire _5578;
    wire _5580;
    wire _153;
    reg _5094;
    wire [15:0] _5100;
    reg [15:0] _5554;
    wire _5584;
    wire _5582;
    wire _5587;
    wire _5087;
    reg _5090;
    wire _5086;
    wire _5091;
    wire _5588;
    wire [1:0] _5082;
    wire _5084;
    wire _5085;
    wire _5590;
    wire _154;
    reg _1055;
    wire [15:0] _5605;
    wire [15:0] _5613;
    wire _5615;
    wire _5592;
    wire _5616;
    wire _5618;
    wire _5619;
    wire _5620;
    wire _5621;
    wire _5623;
    wire _5625;
    wire _155;
    reg _1052;
    wire [2:0] _5629;
    wire [3:0] _5626;
    wire _5628;
    wire [2:0] _5630;
    wire [2:0] _5631;
    wire [2:0] _156;
    reg [2:0] _1045;
    wire [1:0] _1046;
    wire _1048;
    wire _1049;
    wire _1056;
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
    wire [7:0] _157;
    reg [7:0] _5611;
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
    wire [7:0] _158;
    reg [7:0] _5608;
    wire [15:0] _5612;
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
    wire [7:0] _159;
    reg [7:0] _5603;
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
    wire [7:0] _160;
    reg [7:0] _5600;
    wire [15:0] _5604;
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
    wire _161;
    reg g_crc_bad;
    wire _5695;
    wire _5712;
    wire [5:0] _5710;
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
    wire _162;
    reg g_resid_chk;
    wire _5723;
    wire _5725;
    wire _5727;
    wire _163;
    reg _1042;
    wire _5731;
    wire _5729;
    wire _5732;
    wire _5734;
    wire _5736;
    wire _164;
    reg _1034;
    wire [15:0] _5751;
    wire [15:0] _5759;
    wire _5761;
    wire _5738;
    wire _5762;
    wire _5764;
    wire _5765;
    wire _5766;
    wire _5767;
    wire _5769;
    wire _5771;
    wire _165;
    reg _1031;
    wire _5779;
    wire _5780;
    wire [4:0] _5775;
    wire _5777;
    wire _5772;
    wire _5774;
    wire _5778;
    wire _5781;
    wire [7:0] _5782;
    wire [7:0] _5783;
    wire [7:0] _166;
    reg [7:0] _5757;
    wire _5791;
    wire _5792;
    wire [4:0] _5787;
    wire _5789;
    wire _5784;
    wire _5786;
    wire _5790;
    wire _5793;
    wire [7:0] _5794;
    wire [7:0] _5795;
    wire [7:0] _167;
    reg [7:0] _5754;
    wire [15:0] _5758;
    wire _5803;
    wire _5804;
    wire [4:0] _5799;
    wire _5801;
    wire _5796;
    wire _5798;
    wire _5802;
    wire _5805;
    wire [7:0] _5806;
    wire [7:0] _5807;
    wire [7:0] _168;
    reg [7:0] _5749;
    wire _5815;
    wire _5816;
    wire [4:0] _5811;
    wire _5813;
    wire _5808;
    wire _5810;
    wire _5814;
    wire _5817;
    wire [7:0] _5818;
    wire [7:0] _5819;
    wire [7:0] _169;
    reg [7:0] _5746;
    wire [15:0] _5750;
    wire [15:0] _5858;
    wire [15:0] _5859;
    wire [15:0] _5860;
    wire _5862;
    wire _5833;
    wire _5834;
    wire _5836;
    wire _5837;
    wire _5838;
    wire _5839;
    wire _5841;
    wire _170;
    reg g_crc_bad_0;
    wire _5835;
    wire _5852;
    wire _5851;
    wire _5853;
    wire _5854;
    wire _5855;
    wire _5856;
    wire _5857;
    wire _5845;
    wire _5843;
    wire _5842;
    wire _5844;
    wire _5846;
    wire _171;
    reg g_resid_chk_0;
    wire _5863;
    wire _5865;
    wire _5867;
    wire _172;
    reg _1028;
    wire _5869;
    wire [7:0] _5870;
    wire [7:0] _5871;
    wire [7:0] _173;
    reg [7:0] _1018;
    wire [6:0] _1019;
    wire [6:0] _1015;
    wire _1020;
    wire _1011;
    wire _1009;
    wire _1007;
    wire _1005;
    wire _1003;
    wire _1001;
    wire _999;
    wire _5886;
    wire _5884;
    wire _5887;
    wire _5888;
    wire [7:0] _5964;
    wire [7:0] _5966;
    wire [7:0] _174;
    reg [7:0] _997;
    wire _998;
    wire _1000;
    wire _1002;
    wire _1004;
    wire _1006;
    wire _1008;
    wire _1010;
    wire _1012;
    wire _5878;
    wire _5877;
    wire _5879;
    wire _5874;
    wire _5873;
    wire _5875;
    wire _5880;
    wire _5881;
    wire _5882;
    wire _5968;
    wire _175;
    reg _994;
    wire _1013;
    wire _990;
    wire _988;
    wire _986;
    wire _984;
    wire _982;
    wire _980;
    wire _978;
    wire _977;
    wire _979;
    wire _981;
    wire _983;
    wire _985;
    wire _987;
    wire _989;
    wire _991;
    wire _976;
    wire f_flag6;
    wire [5:0] _6007;
    wire [5:0] _6005;
    wire [5:0] _6008;
    wire [5:0] _6001;
    wire [5:0] _6002;
    wire _5997;
    wire _5990;
    wire _5991;
    wire _5979;
    wire _5978;
    wire _5980;
    wire _5973;
    wire _5974;
    wire _5981;
    wire _5970;
    wire _5969;
    wire _5971;
    wire _5972;
    wire _5983;
    wire _176;
    reg _5977;
    wire _5992;
    wire _5989;
    wire _5993;
    wire _5986;
    wire _5987;
    wire _5563;
    wire _5561;
    wire _5562;
    wire _5564;
    reg _5567;
    wire _5984;
    wire _5985;
    wire _5988;
    wire _5994;
    wire _177;
    wire _5998;
    wire _5996;
    wire _5999;
    wire [5:0] _6010;
    reg [5:0] _6013;
    wire [5:0] f_rx_rc;
    wire _3151;
    wire _3152;
    wire _6015;
    wire _4945;
    wire _4946;
    wire _6016;
    wire _6019;
    wire _179;
    reg _3149;
    wire _3153;
    wire _3133;
    wire _3131;
    wire _6026;
    wire _6022;
    wire _6020;
    wire _6021;
    wire _6023;
    wire _6027;
    wire f_rx_push;
    wire _3132;
    wire _3134;
    wire _6003;
    wire [5:0] _6009;
    wire [5:0] _6028;
    reg [5:0] _6031;
    wire [5:0] f_rx_used;
    wire _975;
    wire _971;
    wire [6:0] _6051;
    wire [7:0] _6052;
    wire [3:0] _6047;
    wire [7:0] _6048;
    wire [5:0] _6044;
    wire [7:0] _6045;
    wire [6:0] _6041;
    wire [7:0] _6042;
    wire [1:0] _3518;
    wire _3511;
    wire [1:0] _3519;
    reg [7:0] _6050;
    wire [7:0] _6053;
    wire _6039;
    wire _6038;
    wire _6037;
    wire _6036;
    wire _6035;
    wire _6034;
    wire _6033;
    wire _6032;
    wire [7:0] _6040;
    wire [7:0] _5380;
    reg [7:0] _6054;
    wire [7:0] _6055;
    wire [7:0] _182;
    reg [7:0] f_tx_sr;
    wire _967;
    wire [7:0] _6056;
    wire _6060;
    wire [7:0] _6061;
    wire [7:0] _6062;
    wire [7:0] _183;
    reg [7:0] _6058;
    wire [7:0] _6083;
    wire _6067;
    wire [7:0] _6068;
    wire [7:0] _6069;
    wire [7:0] _184;
    reg [7:0] _6065;
    wire _6081;
    wire [7:0] _6084;
    wire [7:0] _6080;
    wire [1:0] _6076;
    wire [1:0] _6075;
    wire [1:0] _6077;
    wire [1:0] _6073;
    wire [1:0] _6072;
    wire [1:0] _6071;
    wire [1:0] _6070;
    reg [1:0] _6074;
    wire [1:0] _6078;
    reg [7:0] _6085;
    wire [7:0] _6086;
    wire [7:0] _185;
    reg [7:0] _961;
    wire _963;
    wire f_tx_head_mark;
    wire _6093;
    wire _6095;
    wire _6090;
    wire _6088;
    wire _6091;
    wire _6092;
    wire _6096;
    wire _186;
    reg f_tx_last;
    wire _1267;
    wire _1266;
    wire _1268;
    wire _1269;
    wire _1270;
    wire [3:0] _1264;
    reg _1271;
    wire _1272;
    wire [15:0] _1259;
    wire _1261;
    wire [15:0] _1249;
    wire [15:0] _1247;
    wire [15:0] _1246;
    wire _1244;
    wire _1245;
    wire [15:0] _1248;
    wire [15:0] _1250;
    wire [16:0] _1251;
    wire [16:0] _1252;
    reg [16:0] _1255;
    wire _1256;
    wire _1257;
    wire [15:0] _1239;
    wire _1241;
    wire [16:0] _1232;
    wire [15:0] _1182;
    wire [15:0] _1177;
    wire [15:0] _1176;
    wire _1174;
    wire _1175;
    wire [15:0] _1178;
    wire [15:0] _1183;
    wire [16:0] _1184;
    wire [16:0] _1233;
    reg [16:0] _1236;
    wire [16:0] _1172;
    wire _1237;
    wire _1238;
    wire _1242;
    wire _1258;
    wire [15:0] _6128;
    wire _6121;
    wire [15:0] _6122;
    wire [15:0] _6118;
    wire _6114;
    wire _6115;
    wire _6116;
    wire [15:0] _6119;
    wire _6111;
    wire _6112;
    wire [15:0] _6123;
    wire _6106;
    wire _6107;
    wire [15:0] _6129;
    wire [15:0] _6131;
    wire [15:0] _187;
    reg [15:0] _532;
    wire _1533;
    wire [2:0] _1535;
    wire _1530;
    wire [2:0] _1532;
    wire _1536;
    wire [2:0] _1537;
    wire _1525;
    wire [2:0] _1527;
    wire _1522;
    wire [2:0] _1524;
    wire _1528;
    wire [2:0] _1529;
    wire _1538;
    wire [2:0] _1539;
    wire _1515;
    wire [2:0] _1517;
    wire _1512;
    wire [2:0] _1514;
    wire _1518;
    wire [2:0] _1519;
    wire _1507;
    wire [2:0] _1509;
    wire [1:0] _6132;
    wire _6134;
    wire _6135;
    wire [127:0] _6136;
    wire [127:0] _188;
    reg [127:0] f_shadow3;
    wire [127:0] _1501;
    wire [7:0] _1502;
    wire [7:0] _1496;
    wire [7:0] _1495;
    wire _1493;
    wire _1494;
    wire [7:0] _1497;
    wire [7:0] _1503;
    wire _1504;
    wire [2:0] _1506;
    wire _1510;
    wire [2:0] _1511;
    wire _1520;
    wire [2:0] _1521;
    wire _1540;
    wire [2:0] _1541;
    reg [2:0] f_adjage3;
    wire _1389;
    wire [2:0] _1391;
    wire _1386;
    wire [2:0] _1388;
    wire _1392;
    wire [2:0] _1393;
    wire _1381;
    wire [2:0] _1383;
    wire _1378;
    wire [2:0] _1380;
    wire _1384;
    wire [2:0] _1385;
    wire _1394;
    wire [2:0] _1395;
    wire _1371;
    wire [2:0] _1373;
    wire _1368;
    wire [2:0] _1370;
    wire _1374;
    wire [2:0] _1375;
    wire _1363;
    wire [2:0] _1365;
    wire [7:0] _1358;
    wire [7:0] _1356;
    wire [1:0] _6137;
    wire _6139;
    wire _6140;
    wire [127:0] _6141;
    wire [127:0] _189;
    reg [127:0] f_shadow2;
    wire _6144;
    wire [127:0] _6145;
    wire [127:0] _6146;
    wire _6142;
    wire [127:0] _6147;
    wire [127:0] _190;
    reg [127:0] _488;
    wire [7:0] _1355;
    wire _1353;
    wire _1354;
    wire [7:0] _1357;
    wire [7:0] _1359;
    wire _1360;
    wire [2:0] _1362;
    wire _1366;
    wire [2:0] _1367;
    wire _1376;
    wire [2:0] _1377;
    wire _1396;
    wire [2:0] _1397;
    reg [2:0] f_adjage2;
    wire _1223;
    wire [2:0] _1225;
    wire _1220;
    wire [2:0] _1222;
    wire _1226;
    wire [2:0] _1227;
    wire _1215;
    wire [2:0] _1217;
    wire _1212;
    wire [2:0] _1214;
    wire _1218;
    wire [2:0] _1219;
    wire _1228;
    wire [2:0] _1229;
    wire _1205;
    wire [2:0] _1207;
    wire _1202;
    wire [2:0] _1204;
    wire _1208;
    wire [2:0] _1209;
    wire _1197;
    wire [2:0] _1199;
    wire [7:0] _1192;
    wire [7:0] _1190;
    wire [1:0] _6148;
    wire _6150;
    wire _6151;
    wire [127:0] _6152;
    wire [127:0] _191;
    reg [127:0] f_shadow1;
    wire _6155;
    wire [127:0] _6156;
    wire [127:0] _6157;
    wire _6153;
    wire [127:0] _6158;
    wire [127:0] _192;
    reg [127:0] _491;
    wire [7:0] _1189;
    wire _1187;
    wire _1188;
    wire [7:0] _1191;
    wire [7:0] _1193;
    wire _1194;
    wire [2:0] _1196;
    wire _1200;
    wire [2:0] _1201;
    wire _1210;
    wire [2:0] _1211;
    wire _1230;
    wire [2:0] _1231;
    reg [2:0] f_adjage1;
    wire _906;
    wire [2:0] _907;
    wire [2:0] _903;
    wire [2:0] _900;
    wire _6160;
    wire [2:0] _6162;
    wire _6159;
    wire [2:0] _6163;
    wire [2:0] _193;
    reg [2:0] f_tage0;
    wire _895;
    wire _896;
    wire _890;
    wire _897;
    wire _898;
    wire [2:0] _901;
    wire _887;
    wire _888;
    wire _886;
    wire _889;
    wire [2:0] _904;
    wire _883;
    wire _882;
    wire _884;
    wire _885;
    wire [2:0] _908;
    wire _879;
    wire _880;
    wire [2:0] _909;
    wire _877;
    wire [2:0] _910;
    wire _872;
    wire [2:0] _873;
    wire [2:0] _869;
    wire [2:0] _866;
    wire _6165;
    wire [2:0] _6167;
    wire _6164;
    wire [2:0] _6168;
    wire [2:0] _194;
    reg [2:0] f_tage1;
    wire _861;
    wire _862;
    wire _856;
    wire _863;
    wire _864;
    wire [2:0] _867;
    wire _853;
    wire _854;
    wire _852;
    wire _855;
    wire [2:0] _870;
    wire _849;
    wire _848;
    wire _850;
    wire _851;
    wire [2:0] _874;
    wire _845;
    wire _846;
    wire [2:0] _875;
    wire _843;
    wire [2:0] _876;
    wire _911;
    wire [2:0] _912;
    wire _836;
    wire [2:0] _837;
    wire [2:0] _833;
    wire [2:0] _830;
    wire _6170;
    wire [2:0] _6172;
    wire _6169;
    wire [2:0] _6173;
    wire [2:0] _195;
    reg [2:0] f_tage2;
    wire _825;
    wire _826;
    wire _820;
    wire _827;
    wire _828;
    wire [2:0] _831;
    wire _817;
    wire _818;
    wire _816;
    wire _819;
    wire [2:0] _834;
    wire _813;
    wire _812;
    wire _814;
    wire _815;
    wire [2:0] _838;
    wire _809;
    wire _810;
    wire [2:0] _839;
    wire _807;
    wire [2:0] _840;
    wire _802;
    wire [2:0] _803;
    wire [2:0] _799;
    wire [2:0] _796;
    wire _6175;
    wire [2:0] _6177;
    wire _6174;
    wire [2:0] _6178;
    wire [2:0] _196;
    reg [2:0] f_tage3;
    wire _791;
    wire _792;
    wire _786;
    wire _793;
    wire _794;
    wire [2:0] _797;
    wire _783;
    wire _784;
    wire _782;
    wire _785;
    wire [2:0] _800;
    wire _779;
    wire _778;
    wire _780;
    wire _781;
    wire [2:0] _804;
    wire _775;
    wire _776;
    wire [2:0] _805;
    wire _773;
    wire [2:0] _806;
    wire _841;
    wire [2:0] _842;
    wire _913;
    wire [2:0] _914;
    wire _764;
    wire [2:0] _765;
    wire [2:0] _761;
    wire [2:0] _758;
    wire _6180;
    wire [2:0] _6182;
    wire _6179;
    wire [2:0] _6183;
    wire [2:0] _197;
    reg [2:0] f_tage4;
    wire _753;
    wire _754;
    wire _748;
    wire _755;
    wire _756;
    wire [2:0] _759;
    wire _745;
    wire _746;
    wire _744;
    wire _747;
    wire [2:0] _762;
    wire _741;
    wire _740;
    wire _742;
    wire _743;
    wire [2:0] _766;
    wire _737;
    wire _738;
    wire [2:0] _767;
    wire _735;
    wire [2:0] _768;
    wire _730;
    wire [2:0] _731;
    wire [2:0] _727;
    wire [2:0] _724;
    wire _6185;
    wire [2:0] _6187;
    wire _6184;
    wire [2:0] _6188;
    wire [2:0] _198;
    reg [2:0] f_tage5;
    wire _719;
    wire _720;
    wire _714;
    wire _721;
    wire _722;
    wire [2:0] _725;
    wire _711;
    wire _712;
    wire _710;
    wire _713;
    wire [2:0] _728;
    wire _707;
    wire _706;
    wire _708;
    wire _709;
    wire [2:0] _732;
    wire _703;
    wire _704;
    wire [2:0] _733;
    wire _701;
    wire [2:0] _734;
    wire _769;
    wire [2:0] _770;
    wire _694;
    wire [2:0] _695;
    wire [2:0] _691;
    wire [2:0] _688;
    wire _6190;
    wire [2:0] _6192;
    wire _6189;
    wire [2:0] _6193;
    wire [2:0] _199;
    reg [2:0] f_tage6;
    wire _683;
    wire _684;
    wire _678;
    wire _685;
    wire _686;
    wire [2:0] _689;
    wire _675;
    wire _676;
    wire _674;
    wire _677;
    wire [2:0] _692;
    wire _671;
    wire _670;
    wire _672;
    wire _673;
    wire [2:0] _696;
    wire _667;
    wire _668;
    wire [2:0] _697;
    wire _665;
    wire [2:0] _698;
    wire _660;
    wire [2:0] _661;
    wire [2:0] _657;
    wire [2:0] _654;
    wire _6195;
    wire [2:0] _6197;
    wire _6194;
    wire [2:0] _6198;
    wire [2:0] _200;
    reg [2:0] f_tage7;
    wire _637;
    wire _638;
    wire _632;
    wire _639;
    wire _652;
    wire [2:0] _655;
    wire _629;
    wire _630;
    wire _628;
    wire _631;
    wire [2:0] _658;
    wire _625;
    wire _624;
    wire _626;
    wire _627;
    wire [2:0] _662;
    wire _569;
    wire _570;
    wire [2:0] _663;
    wire [7:0] _565;
    wire [7:0] _563;
    wire [63:0] _6205;
    wire [63:0] _6204;
    wire [63:0] _6206;
    wire [63:0] _6203;
    wire [127:0] _6207;
    wire _6201;
    wire [127:0] _6202;
    wire [127:0] _6208;
    wire _6199;
    wire [127:0] _6209;
    wire [127:0] _201;
    reg [127:0] _494;
    wire [7:0] _562;
    wire _560;
    wire _561;
    wire [7:0] _564;
    wire [7:0] _566;
    wire _567;
    wire [2:0] _664;
    wire _699;
    wire [2:0] _700;
    wire _771;
    wire [2:0] _772;
    wire _915;
    wire [2:0] _916;
    reg [2:0] f_adjage0;
    reg [2:0] _6125;
    wire [2:0] _6127;
    wire [15:0] _8190;
    wire _8186;
    wire [15:0] _8187;
    wire [15:0] _8183;
    wire _8179;
    wire _8180;
    wire [8:0] _649;
    wire _650;
    wire [5:0] _647;
    wire [5:0] _646;
    wire _648;
    wire [8:0] _641;
    wire [8:0] _6210;
    wire [8:0] _6211;
    wire [8:0] _6213;
    wire [8:0] _202;
    reg [8:0] _642;
    wire [2:0] _643;
    wire _645;
    reg f_tick;
    wire _8181;
    wire [15:0] _8184;
    wire [2:0] _6215;
    wire [2:0] _6216;
    wire [2:0] _6218;
    wire [2:0] _203;
    reg [2:0] f_ent_rst;
    wire _8176;
    wire [1:0] _618;
    wire _620;
    wire _621;
    wire _616;
    wire _622;
    wire [1:0] _578;
    wire _580;
    wire _581;
    wire _575;
    wire _572;
    wire _573;
    wire _576;
    wire _582;
    wire f_pre_fix;
    wire _8177;
    wire [15:0] _8188;
    wire [2:0] _6224;
    wire [2:0] _6225;
    wire [2:0] _6227;
    wire [2:0] _6228;
    wire [2:0] _204;
    reg [2:0] f_pf_got;
    wire [1:0] _8169;
    wire _8171;
    wire _8158;
    wire _2843;
    wire _2844;
    wire _2838;
    wire _2835;
    wire _2836;
    wire _2832;
    wire _2833;
    wire _8154;
    wire _8152;
    wire _2786;
    wire _2781;
    wire _6238;
    wire _6240;
    wire _205;
    reg _2774;
    wire _2770;
    wire _2776;
    wire _8129;
    wire _8130;
    wire _8131;
    wire [1:0] _8134;
    wire _8122;
    wire _8123;
    wire _8124;
    wire _8125;
    wire [1:0] _8127;
    wire [2:0] _8108;
    wire [2:0] _8105;
    wire _8101;
    wire _8099;
    wire _8100;
    wire _8102;
    wire [2:0] _8106;
    wire _8097;
    wire [2:0] _8109;
    wire _8110;
    wire [2:0] _8091;
    wire _8087;
    wire _8085;
    wire _8086;
    wire _8088;
    wire [2:0] _8092;
    wire _8083;
    wire [2:0] _8094;
    wire _8095;
    wire _8111;
    wire _8112;
    wire _8113;
    wire _8079;
    wire _8077;
    wire _8080;
    wire [15:0] _8072;
    wire _8073;
    wire _8070;
    wire _8074;
    wire _8068;
    wire _8069;
    wire _8075;
    wire _8081;
    wire _8114;
    wire [1:0] _8116;
    wire [1:0] _8118;
    wire [1:0] _8064;
    wire _8058;
    wire [1:0] _8060;
    wire [1:0] _8062;
    wire [1:0] _8065;
    wire [1:0] _8067;
    wire _2093;
    wire _2090;
    wire [13:0] _2081;
    wire [15:0] _2082;
    wire [14:0] _2078;
    wire [15:0] _2079;
    wire [15:0] _2083;
    wire [14:0] _2075;
    wire [15:0] _2076;
    wire _2073;
    wire [15:0] _2084;
    reg [15:0] _2087;
    wire _2088;
    wire _2072;
    wire _2089;
    wire _2064;
    wire [17:0] _2041;
    wire [18:0] _2037;
    wire [18:0] _2035;
    reg [18:0] _2038;
    wire _2039;
    wire _2040;
    wire [18:0] _2042;
    wire [17:0] _2033;
    wire _2031;
    wire _2032;
    wire [18:0] _2034;
    wire _2043;
    wire [17:0] _2028;
    wire _2023;
    wire _2022;
    wire _2024;
    wire [16:0] _2018;
    wire _2011;
    wire [1:0] _2012;
    wire [3:0] _2013;
    wire [7:0] _2014;
    wire [15:0] _2015;
    wire [16:0] _2016;
    wire [16:0] _2009;
    wire [16:0] _2017;
    wire _2002;
    wire _7990;
    wire _7987;
    wire _7988;
    wire _7989;
    wire _2067;
    wire _2068;
    wire [15:0] _2008;
    wire [15:0] _7973;
    wire [15:0] _7974;
    wire [15:0] _7975;
    wire [15:0] _7977;
    wire [15:0] _7979;
    wire _6287;
    wire [16:0] _6279;
    reg [16:0] _6282;
    wire [16:0] _6274;
    wire [16:0] _6273;
    wire [16:0] _6275;
    reg [16:0] _6278;
    wire _6251;
    wire _6252;
    wire [4:0] _6247;
    wire _6249;
    wire _6244;
    wire _6246;
    wire _6250;
    wire _6253;
    wire [7:0] _6254;
    wire [7:0] _6255;
    wire [7:0] _206;
    reg [7:0] _6243;
    wire [8:0] _6291;
    wire [7:0] _6293;
    wire [7:0] _6294;
    wire [7:0] _6295;
    wire [7:0] _6297;
    wire [7:0] _207;
    reg [7:0] _6264;
    wire [8:0] _6290;
    wire [8:0] _6292;
    wire _6298;
    wire _6299;
    wire _6300;
    wire _6302;
    wire _208;
    reg g_extra;
    wire [16:0] _6283;
    wire [16:0] _6269;
    wire _6284;
    wire _6267;
    wire _6266;
    wire _6268;
    wire _6285;
    wire _6288;
    wire _6265;
    wire _6289;
    wire [15:0] _7981;
    wire _6260;
    wire _7958;
    wire _7951;
    wire _4605;
    wire _2128;
    wire _2127;
    wire _2126;
    wire _2125;
    wire _2124;
    wire _2123;
    wire _2122;
    wire _3578;
    wire _3571;
    wire _6360;
    wire _6334;
    wire _6335;
    wire _209;
    reg _6305;
    wire _6347;
    wire _6345;
    wire _6346;
    reg _6348;
    wire _6349;
    wire _6350;
    wire _6342;
    wire _6339;
    wire _6336;
    wire _6337;
    wire _6340;
    wire _6341;
    wire _6343;
    wire _6351;
    wire _6353;
    wire _6355;
    wire _6357;
    wire _6359;
    wire _210;
    reg f_lane1_out;
    wire _3555;
    wire _3556;
    wire _3551;
    wire _3552;
    wire _3548;
    wire _3546;
    wire _3544;
    wire _3545;
    wire _3547;
    wire _3549;
    wire _3553;
    wire _3554;
    wire _3557;
    wire _3558;
    wire _3561;
    wire _3565;
    wire _6362;
    wire _211;
    reg g_ck_slot;
    wire _3569;
    wire _3567;
    wire _3566;
    wire _3568;
    wire _3570;
    wire _3572;
    wire _3576;
    wire _3577;
    wire f_strobe1;
    wire _3621;
    wire _3614;
    wire _6363;
    wire _3601;
    wire _3604;
    wire _3608;
    wire _6365;
    wire _212;
    reg g_ck_slot_0;
    wire _7896;
    wire _7897;
    wire _7898;
    wire [1:0] _7901;
    wire _7889;
    wire _7890;
    wire _7891;
    wire _7892;
    wire [1:0] _7894;
    wire [2:0] _7875;
    wire [2:0] _7872;
    wire _7868;
    wire _7866;
    wire _7867;
    wire _7869;
    wire [2:0] _7873;
    wire _7864;
    wire [2:0] _7876;
    wire _7877;
    wire [2:0] _7858;
    wire _7854;
    wire _7852;
    wire _7853;
    wire _7855;
    wire [2:0] _7859;
    wire _7850;
    wire [2:0] _7861;
    wire _7862;
    wire _7878;
    wire _7879;
    wire _7880;
    wire _7846;
    wire _7844;
    wire _7847;
    wire [15:0] _7839;
    wire _7840;
    wire _7837;
    wire _7841;
    wire _7835;
    wire _7836;
    wire _7842;
    wire _7848;
    wire _7881;
    wire [1:0] _7883;
    wire [1:0] _7885;
    wire [1:0] _7831;
    wire _7825;
    wire [1:0] _7827;
    wire [1:0] _7829;
    wire [1:0] _7832;
    wire _6397;
    wire _6398;
    wire _213;
    reg _6368;
    wire _6410;
    wire _6408;
    wire _6409;
    reg _6411;
    wire _6412;
    wire _6413;
    wire _6405;
    wire _6402;
    wire _6399;
    wire _6400;
    wire _6403;
    wire _6404;
    wire _6406;
    wire _6414;
    wire _6416;
    wire _6418;
    wire _6420;
    wire _6422;
    wire _214;
    reg f_lane0_out;
    wire _3598;
    wire _3599;
    wire _3594;
    wire _3595;
    wire _3591;
    wire _3589;
    wire _3587;
    wire _3588;
    wire _3590;
    wire _3592;
    wire _3596;
    wire _3597;
    wire _3600;
    wire [1:0] _7834;
    wire _2486;
    wire _2483;
    wire [13:0] _2474;
    wire [15:0] _2475;
    wire [14:0] _2471;
    wire [15:0] _2472;
    wire [15:0] _2476;
    wire [14:0] _2468;
    wire [15:0] _2469;
    wire _2466;
    wire [15:0] _2477;
    reg [15:0] _2480;
    wire _2481;
    wire _2465;
    wire _2482;
    wire _2457;
    wire [17:0] _2434;
    wire [18:0] _2428;
    reg [18:0] _2431;
    wire _2432;
    wire _2433;
    wire [18:0] _2435;
    wire [17:0] _2426;
    wire _2424;
    wire _2425;
    wire [18:0] _2427;
    wire _2436;
    wire [17:0] _2421;
    wire _2416;
    wire _2415;
    wire _2417;
    wire [16:0] _2411;
    wire _2404;
    wire [1:0] _2405;
    wire [3:0] _2406;
    wire [7:0] _2407;
    wire [15:0] _2408;
    wire [16:0] _2409;
    wire [16:0] _2402;
    wire [16:0] _2410;
    wire _2395;
    wire _7785;
    wire _7782;
    wire _7783;
    wire _7784;
    wire _2460;
    wire _2461;
    wire [15:0] _2401;
    wire [15:0] _7768;
    wire [15:0] _7769;
    wire [15:0] _7770;
    wire [15:0] _7772;
    wire [15:0] _7774;
    wire _6469;
    wire [16:0] _6461;
    reg [16:0] _6464;
    wire [16:0] _6455;
    wire [16:0] _6457;
    reg [16:0] _6460;
    wire _6433;
    wire _6434;
    wire [4:0] _6429;
    wire _6431;
    wire _6426;
    wire _6428;
    wire _6432;
    wire _6435;
    wire [7:0] _6436;
    wire [7:0] _6437;
    wire [7:0] _215;
    reg [7:0] _6425;
    wire [8:0] _6473;
    wire [7:0] _6475;
    wire [7:0] _6476;
    wire [7:0] _6477;
    wire [7:0] _6479;
    wire [7:0] _216;
    reg [7:0] _6446;
    wire [8:0] _6472;
    wire [8:0] _6474;
    wire _6480;
    wire _6481;
    wire _6482;
    wire _6484;
    wire _217;
    reg g_extra_0;
    wire [16:0] _6465;
    wire [16:0] _6451;
    wire _6466;
    wire _6449;
    wire _6448;
    wire _6450;
    wire _6467;
    wire _6470;
    wire _6447;
    wire _6471;
    wire [15:0] _7776;
    wire _6442;
    wire _7765;
    wire _7758;
    wire _4598;
    wire _4568;
    wire [2:0] _2533;
    wire [2:0] _7735;
    wire [2:0] _7736;
    wire [2:0] _7731;
    wire _7727;
    wire _7725;
    wire _7726;
    wire _7728;
    wire [2:0] _7732;
    wire _7723;
    wire [2:0] _7737;
    wire [2:0] _7738;
    wire [2:0] _7717;
    wire [2:0] _7718;
    wire [2:0] _7713;
    wire _7709;
    wire _7707;
    wire _7708;
    wire _7710;
    wire [2:0] _7714;
    wire _7705;
    wire [2:0] _7719;
    wire [7:0] _6504;
    wire [7:0] _6505;
    wire [7:0] _218;
    reg [7:0] g_lim;
    wire [15:0] _2555;
    wire _6513;
    wire _6514;
    wire [4:0] _6509;
    wire _6511;
    wire _6506;
    wire _6508;
    wire _6512;
    wire _6515;
    wire [7:0] _6516;
    wire [7:0] _6517;
    wire [7:0] _219;
    reg [7:0] _2549;
    wire _6525;
    wire _6526;
    wire [4:0] _6521;
    wire _6523;
    wire _6518;
    wire _6520;
    wire _6524;
    wire _6527;
    wire [7:0] _6528;
    wire [7:0] _6529;
    wire [7:0] _220;
    reg [7:0] _2546;
    wire [15:0] _2550;
    wire [14:0] _5742;
    wire [15:0] _5743;
    wire [15:0] _6530;
    wire [15:0] _6531;
    wire [15:0] _6532;
    wire [15:0] _6534;
    wire [15:0] _221;
    reg [15:0] g_sr;
    wire [3:0] _6496;
    wire _6542;
    wire _6543;
    wire [4:0] _6538;
    wire _6540;
    wire _6535;
    wire _6537;
    wire _6541;
    wire _6544;
    wire [7:0] _6545;
    wire [7:0] _6546;
    wire [7:0] _222;
    reg [7:0] _6494;
    wire [3:0] _6495;
    wire _6497;
    wire [3:0] _6498;
    wire [7:0] _6500;
    wire [7:0] _6490;
    wire [7:0] _6501;
    wire [15:0] _6502;
    wire _6503;
    wire _6572;
    wire [5:0] _6554;
    wire _6559;
    wire [9:0] _6550;
    wire _6552;
    wire _6548;
    wire _6547;
    wire _6549;
    wire _6553;
    wire _6560;
    wire _6562;
    wire _6563;
    wire _6564;
    wire _6565;
    wire _6566;
    wire _6568;
    wire _6570;
    wire _223;
    reg g_len_cap;
    wire _6573;
    wire _6575;
    wire _224;
    reg g_len_known;
    wire [15:0] _2556;
    wire [15:0] _7697;
    wire [15:0] _7698;
    wire [15:0] _7699;
    wire _7672;
    wire _6393;
    wire _6392;
    wire _6391;
    wire _6390;
    wire _6389;
    wire _6388;
    wire _6387;
    wire _6383;
    wire _6382;
    wire _6381;
    wire _6380;
    wire _6379;
    wire _6378;
    wire _6377;
    wire _6576;
    wire _6578;
    wire _6580;
    wire _225;
    reg _2785;
    wire [7:0] _6584;
    wire [7:0] _226;
    reg [7:0] _6583;
    wire [7:0] _227;
    wire _6370;
    wire _6371;
    wire [7:0] _6372;
    wire _228;
    wire _4573;
    wire [5:0] _7411;
    wire [5:0] _7409;
    wire [5:0] _7412;
    wire _4386;
    wire _5182;
    wire _5179;
    wire _6590;
    wire _229;
    reg _4797;
    wire _5180;
    wire _7405;
    wire _4417;
    wire _4418;
    wire _2234;
    wire [2:0] _2228;
    wire _2223;
    wire g_tx_bit;
    wire _2224;
    wire _2225;
    wire _2226;
    wire [2:0] _2229;
    wire _2231;
    wire _2232;
    wire _2193;
    wire _2233;
    wire _2235;
    reg _2238;
    wire _2186;
    wire [5:0] _2173;
    wire _2178;
    wire _2179;
    wire [9:0] _2169;
    wire _2171;
    wire _2172;
    wire _2180;
    wire [2:0] _2143;
    wire [2:0] _7383;
    wire [2:0] _7384;
    wire [2:0] _7379;
    wire _7375;
    wire _7373;
    wire _7374;
    wire _7376;
    wire [2:0] _7380;
    wire _7371;
    wire [2:0] _7385;
    wire [2:0] _7386;
    wire [2:0] _7365;
    wire [2:0] _7366;
    wire [2:0] _7361;
    wire _7357;
    wire _7355;
    wire _7356;
    wire _7358;
    wire [2:0] _7362;
    wire _7353;
    wire [2:0] _7367;
    wire [7:0] _6610;
    wire [7:0] _6611;
    wire [7:0] _230;
    reg [7:0] g_lim_0;
    wire [15:0] _2165;
    wire _6619;
    wire _6620;
    wire [4:0] _6615;
    wire _6617;
    wire _6612;
    wire _6614;
    wire _6618;
    wire _6621;
    wire [7:0] _6622;
    wire [7:0] _6623;
    wire [7:0] _231;
    reg [7:0] _2159;
    wire _6631;
    wire _6632;
    wire [4:0] _6627;
    wire _6629;
    wire _6624;
    wire _6626;
    wire _6630;
    wire _6633;
    wire [7:0] _6634;
    wire [7:0] _6635;
    wire [7:0] _232;
    reg [7:0] _2156;
    wire [15:0] _2160;
    wire [14:0] _5596;
    wire [15:0] _5597;
    wire [15:0] _6636;
    wire [15:0] _6637;
    wire [15:0] _6638;
    wire [15:0] _6640;
    wire [15:0] _233;
    reg [15:0] g_sr_0;
    wire [3:0] _6602;
    wire _6648;
    wire _6649;
    wire [4:0] _6644;
    wire _6646;
    wire _6641;
    wire _6643;
    wire _6647;
    wire _6650;
    wire [7:0] _6651;
    wire [7:0] _6652;
    wire [7:0] _234;
    reg [7:0] _6600;
    wire [3:0] _6601;
    wire _6603;
    wire [3:0] _6604;
    wire [7:0] _6606;
    wire [5:0] _2177;
    wire [7:0] _6596;
    wire [7:0] _6607;
    wire [15:0] _6608;
    wire _6609;
    wire _6678;
    wire [5:0] _6660;
    wire _6665;
    wire [9:0] _6656;
    wire _6658;
    wire _6654;
    wire _6653;
    wire _6655;
    wire _6659;
    wire _6666;
    wire _6668;
    wire _6669;
    wire _6670;
    wire _6671;
    wire _6672;
    wire _6674;
    wire _6676;
    wire _235;
    reg g_len_cap_0;
    wire _6679;
    wire _6681;
    wire _236;
    reg g_len_known_0;
    wire [15:0] _2166;
    wire [15:0] _7345;
    wire [15:0] _7346;
    wire [15:0] _7347;
    wire _7320;
    wire _6330;
    wire _6329;
    wire _6328;
    wire _6327;
    wire _6326;
    wire _6325;
    wire _6324;
    wire _6320;
    wire _6319;
    wire _6318;
    wire _6317;
    wire _6316;
    wire _6315;
    wire _6314;
    wire [7:0] _3128;
    wire [7:0] _3127;
    wire [7:0] _3126;
    wire [7:0] _3125;
    wire [7:0] _3124;
    wire [7:0] _3123;
    wire [7:0] _3122;
    wire [7:0] _3121;
    wire [7:0] _3120;
    wire [7:0] _3119;
    wire [7:0] _3118;
    wire [7:0] _3117;
    wire [7:0] _3116;
    wire [7:0] _3115;
    wire [7:0] _3114;
    wire [7:0] _3113;
    reg [11:0] _2681;
    wire [11:0] _2859;
    wire [11:0] _6682;
    wire [11:0] _6683;
    wire [11:0] _237;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2860;
    wire [11:0] _2856;
    wire [11:0] _6684;
    wire [11:0] _6685;
    wire [11:0] _238;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2857;
    wire _1905;
    wire [11:0] _6710;
    wire [11:0] _6711;
    wire [11:0] _6712;
    wire [11:0] _6713;
    wire [11:0] _6699;
    wire [11:0] _6700;
    wire [11:0] _6714;
    wire [11:0] _239;
    reg [11:0] _6695;
    wire [11:0] _6718;
    wire [11:0] _6719;
    wire [3:0] _6696;
    wire [11:0] _6697;
    wire [11:0] _6715;
    wire [11:0] _6716;
    wire [11:0] _6717;
    wire [11:0] _6720;
    wire [11:0] _240;
    reg [11:0] _1892;
    wire [12:0] _1893;
    wire _1899;
    wire _1900;
    wire _6724;
    wire _6725;
    wire _241;
    reg _3106;
    wire _6739;
    wire _6740;
    wire _6731;
    wire _6732;
    wire _6727;
    wire _6729;
    wire _6733;
    wire _242;
    reg _1889;
    wire _6734;
    wire _243;
    reg _6723;
    wire _6736;
    wire _2823;
    wire _2824;
    wire _2820;
    wire _2821;
    wire _2822;
    wire _2825;
    wire f_pkt_gh;
    wire _6737;
    wire _6741;
    wire _6743;
    wire _6745;
    wire _6747;
    wire _244;
    reg _2828;
    wire _6748;
    wire _245;
    wire _1901;
    wire _1902;
    wire _1903;
    wire _6752;
    wire _6753;
    wire _6750;
    wire _6754;
    wire _246;
    reg _6707;
    wire _6708;
    wire _6703;
    wire _6701;
    wire _6704;
    wire _6709;
    wire _6761;
    wire _6762;
    wire _1878;
    wire _1879;
    wire _6757;
    wire _6691;
    wire _6687;
    wire _6688;
    wire _6689;
    wire _6692;
    wire _6759;
    wire _6763;
    wire _247;
    reg _1886;
    wire _1904;
    wire _1906;
    wire [11:0] _6764;
    wire [11:0] _248;
    reg [11:0] _2680;
    wire [11:0] _2858;
    wire [11:0] _2861;
    wire [11:0] _2862;
    wire [3:0] _6765;
    wire [3:0] _249;
    reg [3:0] _3112;
    reg [7:0] _3129;
    wire _2815;
    wire _2816;
    wire _2299;
    wire _2300;
    wire [12:0] _2294;
    wire _6773;
    wire _6774;
    wire [4:0] _6769;
    wire _6771;
    wire _6766;
    wire _6768;
    wire _6772;
    wire _6775;
    wire [7:0] _6776;
    wire [7:0] _6777;
    wire [7:0] _250;
    reg [7:0] _2291;
    wire _6785;
    wire _6786;
    wire [4:0] _6781;
    wire _6783;
    wire _6778;
    wire _6780;
    wire _6784;
    wire _6787;
    wire [7:0] _6788;
    wire [7:0] _6789;
    wire [7:0] _251;
    reg [7:0] _2287;
    wire [3:0] _2288;
    wire [11:0] _2292;
    wire [12:0] _2293;
    wire [12:0] f_pkt_addr1;
    wire _2296;
    wire _2297;
    wire _6797;
    wire _6798;
    wire [4:0] _6793;
    wire _6795;
    wire _6790;
    wire _6792;
    wire _6796;
    wire _6799;
    wire [7:0] _6800;
    wire [7:0] _6801;
    wire [7:0] _252;
    reg [7:0] _2282;
    wire [3:0] _2279;
    wire [11:0] _2283;
    wire [11:0] _6815;
    wire [11:0] _6812;
    wire _6810;
    wire [11:0] _6813;
    wire _2272;
    wire f_pkt_wr1;
    wire _6803;
    wire _6805;
    wire _6807;
    wire _253;
    reg f_pkt_wv1;
    wire _2245;
    wire _2274;
    wire _2240;
    wire f_pkt_push1;
    wire _2275;
    wire f_pkt_acc1;
    wire [11:0] _6816;
    wire [11:0] _6818;
    wire [11:0] _254;
    reg [11:0] _2278;
    wire _2284;
    wire _2298;
    wire _2301;
    wire _2812;
    wire _2807;
    wire _6826;
    wire _6828;
    wire _255;
    reg _2800;
    wire _2796;
    wire _2797;
    wire _2801;
    wire _2803;
    wire _2808;
    wire _2813;
    wire f_pkt_tx_req1;
    wire _2817;
    wire _6880;
    wire _2664;
    wire _2665;
    wire [12:0] _2659;
    wire _6836;
    wire _6837;
    wire [4:0] _6832;
    wire _6834;
    wire _6829;
    wire _6831;
    wire _6835;
    wire _6838;
    wire [7:0] _6839;
    wire [7:0] _6840;
    wire [7:0] _256;
    reg [7:0] _2656;
    wire _6848;
    wire _6849;
    wire [4:0] _6844;
    wire _6846;
    wire _6841;
    wire _6843;
    wire _6847;
    wire _6850;
    wire [7:0] _6851;
    wire [7:0] _6852;
    wire [7:0] _257;
    reg [7:0] _2652;
    wire [3:0] _2653;
    wire [11:0] _2657;
    wire [12:0] _2658;
    wire [12:0] f_pkt_addr0;
    wire _2661;
    wire _2662;
    wire _6860;
    wire _6861;
    wire [4:0] _6856;
    wire _6858;
    wire _6853;
    wire _6855;
    wire _6859;
    wire _6862;
    wire [7:0] _6863;
    wire [7:0] _6864;
    wire [7:0] _258;
    reg [7:0] _2647;
    wire [3:0] _2644;
    wire [11:0] _2648;
    wire [11:0] _6870;
    wire [11:0] _6867;
    wire _6865;
    wire [11:0] _6868;
    wire [11:0] _6871;
    wire [11:0] _6873;
    wire [11:0] _259;
    reg [11:0] _2643;
    wire _2649;
    wire _2663;
    wire _2666;
    wire [1:0] _6876;
    wire [1:0] _6878;
    wire [1:0] _260;
    reg [1:0] _2270;
    wire _2637;
    wire _2266;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2635;
    wire _2639;
    wire _2630;
    wire f_pkt_push0;
    wire _2640;
    wire f_pkt_acc0;
    wire _6882;
    wire _6884;
    wire _261;
    reg f_pkt_wv0;
    wire _2789;
    wire _2790;
    wire _2793;
    wire _2794;
    wire _2795;
    wire f_pkt_g1;
    wire _6885;
    wire _6887;
    wire _6889;
    wire _262;
    reg _2811;
    wire [7:0] _6893;
    wire [7:0] _263;
    reg [7:0] _6892;
    wire [7:0] _264;
    wire _5374;
    wire _5375;
    reg [8:0] _5376;
    wire _5368;
    wire _5369;
    reg [8:0] _5370;
    wire _5362;
    wire _5363;
    reg [8:0] _5364;
    wire _5356;
    wire _5357;
    reg [8:0] _5358;
    wire _5350;
    wire _5351;
    reg [8:0] _5352;
    wire _5344;
    wire _5345;
    reg [8:0] _5346;
    wire _5338;
    wire _5339;
    reg [8:0] _5340;
    wire _5332;
    wire _5333;
    reg [8:0] _5334;
    wire _5326;
    wire _5327;
    reg [8:0] _5328;
    wire _5320;
    wire _5321;
    reg [8:0] _5322;
    wire _5314;
    wire _5315;
    reg [8:0] _5316;
    wire _5308;
    wire _5309;
    reg [8:0] _5310;
    wire _5302;
    wire _5303;
    reg [8:0] _5304;
    wire _5296;
    wire _5297;
    reg [8:0] _5298;
    wire _5290;
    wire _5291;
    reg [8:0] _5292;
    wire _5284;
    wire _5285;
    reg [8:0] _5286;
    wire _5278;
    wire _5279;
    reg [8:0] _5280;
    wire _5272;
    wire _5273;
    reg [8:0] _5274;
    wire _5266;
    wire _5267;
    reg [8:0] _5268;
    wire _5260;
    wire _5261;
    reg [8:0] _5262;
    wire _5254;
    wire _5255;
    reg [8:0] _5256;
    wire _5248;
    wire _5249;
    reg [8:0] _5250;
    wire _5242;
    wire _5243;
    reg [8:0] _5244;
    wire _5236;
    wire _5237;
    reg [8:0] _5238;
    wire _5230;
    wire _5231;
    reg [8:0] _5232;
    wire _5224;
    wire _5225;
    reg [8:0] _5226;
    wire _5218;
    wire _5219;
    reg [8:0] _5220;
    wire _5212;
    wire _5213;
    reg [8:0] _5214;
    wire _5206;
    wire _5207;
    reg [8:0] _5208;
    wire _5200;
    wire _5201;
    reg [8:0] _5202;
    wire _5194;
    wire _5195;
    reg [8:0] _5196;
    wire [4:0] _6895;
    wire [4:0] _6896;
    wire [4:0] _265;
    reg [4:0] _5186;
    wire _5188;
    wire _5189;
    wire _6903;
    wire [7:0] _6904;
    wire [7:0] _6902;
    wire [7:0] _6905;
    wire [7:0] _266;
    reg [7:0] _6901;
    wire [7:0] _7052;
    wire [7:0] _6913;
    wire [7:0] _6911;
    wire [7:0] _6914;
    wire [7:0] _6915;
    wire [7:0] _267;
    reg [7:0] _6910;
    wire _5156;
    wire [7:0] _5158;
    wire _5154;
    wire [7:0] _5155;
    wire [7:0] _5159;
    wire [1:0] _5149;
    wire [7:0] _5151;
    wire [1:0] _5147;
    wire [7:0] _5148;
    wire [7:0] _5152;
    wire [2:0] _5142;
    wire [7:0] _5144;
    wire [2:0] _5140;
    wire [7:0] _5141;
    wire [7:0] _5145;
    wire [3:0] _5135;
    wire [7:0] _5137;
    wire [3:0] _5133;
    wire [7:0] _5134;
    wire [7:0] _5138;
    wire [4:0] _5128;
    wire [7:0] _5130;
    wire [4:0] _5126;
    wire [7:0] _5127;
    wire [7:0] _5131;
    wire [5:0] _5121;
    wire [7:0] _5123;
    wire [5:0] _5119;
    wire [7:0] _5120;
    wire [7:0] _5124;
    wire [6:0] _5114;
    wire [7:0] _5116;
    wire [6:0] _5112;
    wire [7:0] _5113;
    wire [7:0] _5117;
    wire _6919;
    wire _6921;
    wire _6917;
    wire _6923;
    wire _6924;
    wire _268;
    reg f_rx_msb;
    wire [7:0] _5110;
    wire [2:0] _5105;
    wire [2:0] _5106;
    reg [7:0] _5160;
    wire [3:0] _6942;
    wire [3:0] _6941;
    wire [7:0] _6943;
    wire [1:0] _6939;
    wire [5:0] _6938;
    wire [7:0] _6940;
    wire _6936;
    wire [6:0] _6935;
    wire [7:0] _6937;
    reg [7:0] _6944;
    wire [3:0] _6932;
    wire [3:0] _6931;
    wire [7:0] _6933;
    wire [5:0] _6929;
    wire [1:0] _6928;
    wire [7:0] _6930;
    wire [6:0] _6926;
    reg [7:0] _5962;
    wire [3:0] _5942;
    wire [7:0] _5943;
    wire [5:0] _5938;
    wire [7:0] _5939;
    wire [6:0] _5934;
    wire [7:0] _5935;
    wire _5928;
    wire [1:0] _5929;
    wire [3:0] _5930;
    wire [7:0] _5931;
    wire [7:0] _5932;
    wire _5927;
    wire [7:0] _5936;
    wire _5926;
    wire [7:0] _5940;
    wire _5925;
    wire [7:0] _5944;
    wire [7:0] _5963;
    wire _6925;
    wire [7:0] _6927;
    reg [7:0] _6934;
    reg [7:0] _6945;
    wire [7:0] _6946;
    wire [7:0] _269;
    reg [7:0] f_rx_sr;
    wire [7:0] _5161;
    reg [7:0] f_eng_d;
    wire _6912;
    wire _7047;
    wire _6906;
    wire _6907;
    wire _7045;
    wire [3:0] _7034;
    wire [1:0] _5955;
    wire [4:0] _6959;
    wire [3:0] _6955;
    wire _6957;
    wire _6952;
    wire _6953;
    wire _6950;
    wire _6948;
    wire _6949;
    wire _6951;
    wire _6954;
    wire _6958;
    wire [4:0] _6960;
    wire [4:0] _270;
    reg [4:0] _5951;
    wire [2:0] _5952;
    wire [2:0] _5924;
    wire _5953;
    wire [1:0] _5956;
    wire [4:0] _5922;
    wire [4:0] _5921;
    wire [4:0] _5920;
    wire [4:0] _5919;
    wire [4:0] _5918;
    wire [4:0] _5917;
    wire [4:0] _5916;
    wire [4:0] _6974;
    wire [2:0] _6971;
    wire _6973;
    wire [4:0] _6975;
    wire [4:0] _6976;
    wire [4:0] _271;
    reg [4:0] _5913;
    wire [4:0] _6980;
    wire [2:0] _6977;
    wire _6979;
    wire [4:0] _6981;
    wire [4:0] _6982;
    wire [4:0] _272;
    reg [4:0] _5910;
    wire [4:0] _6986;
    wire [2:0] _6983;
    wire _6985;
    wire [4:0] _6987;
    wire [4:0] _6988;
    wire [4:0] _273;
    reg [4:0] _5907;
    wire [4:0] _6992;
    wire [2:0] _6989;
    wire _6991;
    wire [4:0] _6993;
    wire [4:0] _6994;
    wire [4:0] _274;
    reg [4:0] _5904;
    wire [4:0] _6998;
    wire [2:0] _6995;
    wire _6997;
    wire [4:0] _6999;
    wire [4:0] _7000;
    wire [4:0] _275;
    reg [4:0] _5901;
    wire [4:0] _7004;
    wire [2:0] _7001;
    wire _7003;
    wire [4:0] _7005;
    wire [4:0] _7006;
    wire [4:0] _276;
    reg [4:0] _5898;
    wire [4:0] _7010;
    wire [2:0] _7007;
    wire _7009;
    wire [4:0] _7011;
    wire [4:0] _7012;
    wire [4:0] _277;
    reg [4:0] _5895;
    wire [4:0] _7016;
    wire [2:0] _7013;
    wire _7015;
    wire [4:0] _7017;
    wire _6968;
    wire _6969;
    wire _6966;
    wire _6964;
    wire _6962;
    wire _6963;
    wire _6965;
    wire _6967;
    wire _6970;
    wire [4:0] _7018;
    wire [4:0] _278;
    reg [4:0] _5892;
    wire [39:0] _5914;
    wire [4:0] _5915;
    reg [4:0] _5923;
    wire [1:0] _5945;
    wire _5947;
    wire _5948;
    wire [1:0] _5957;
    reg [4:0] _7031;
    wire [4:0] _7026;
    wire [4:0] _7032;
    wire _7033;
    wire [3:0] _7036;
    wire _7022;
    wire [3:0] _7024;
    wire _7020;
    wire [3:0] _7037;
    wire _7019;
    wire [3:0] _7038;
    wire [3:0] _7039;
    wire [3:0] _279;
    reg [3:0] f_rx_n;
    wire _4469;
    wire _4470;
    wire [2:0] _3516;
    wire [2:0] _3515;
    wire [2:0] _3514;
    wire [2:0] _3513;
    reg [2:0] f_w_rx_pin;
    wire _4462;
    wire _4461;
    wire f_partial;
    wire _4464;
    wire _4471;
    wire [1:0] _3508;
    wire [1:0] _3507;
    wire [1:0] _3506;
    wire [1:0] _3505;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _4459;
    wire _4460;
    wire _4472;
    reg f_eng_push;
    wire _4481;
    wire _4478;
    wire _4479;
    wire _4477;
    wire _4480;
    wire _4482;
    wire _7048;
    wire _5995;
    reg _7042;
    wire _280;
    wire _7043;
    wire _281;
    wire _7050;
    wire _282;
    reg f_eng_wait;
    wire [7:0] _7051;
    wire [7:0] _7053;
    wire [7:0] _7054;
    wire [7:0] _283;
    wire [7:0] _284;
    wire [8:0] _5175;
    wire [7:0] _7055;
    wire [7:0] _285;
    reg [7:0] _5173;
    wire _7056;
    wire _6586;
    wire _6587;
    wire _7057;
    wire _286;
    reg _5170;
    wire [8:0] _5174;
    wire [8:0] _5176;
    reg [8:0] _5190;
    wire [4:0] _7063;
    wire _7060;
    wire _4607;
    wire _4608;
    wire _4609;
    wire _4610;
    wire _4600;
    wire _4601;
    wire _4602;
    wire _4603;
    wire _4611;
    wire _4561;
    wire [1:0] _4555;
    wire [1:0] _4554;
    wire [1:0] _4556;
    wire [1:0] _4552;
    wire [1:0] _4551;
    wire [1:0] _4550;
    wire [1:0] _4549;
    reg [1:0] _4553;
    wire [1:0] f_a_tx_op;
    wire _4559;
    wire _4562;
    wire _7058;
    wire _7059;
    wire _287;
    wire _7061;
    wire [4:0] _7064;
    wire [4:0] _288;
    reg [4:0] _5167;
    reg [8:0] _5377;
    wire [7:0] _5378;
    wire _6307;
    wire _6308;
    wire [7:0] _6309;
    wire _289;
    wire _4584;
    wire _4582;
    wire _4583;
    wire _4585;
    wire [7:0] _6311;
    wire [6:0] _7071;
    wire [7:0] _7072;
    wire [6:0] _7069;
    wire [7:0] _7070;
    wire [7:0] _7073;
    wire [7:0] _7074;
    wire [7:0] _7075;
    wire [7:0] _7076;
    wire [7:0] _7077;
    wire [7:0] _7065;
    wire [7:0] _7066;
    wire [7:0] _7067;
    wire [7:0] _7068;
    wire [7:0] _7078;
    wire [7:0] _290;
    reg [7:0] g_byte;
    wire _4579;
    wire _4576;
    wire _4577;
    wire _4580;
    wire [7:0] _6312;
    wire _6313;
    wire [7:0] _6321;
    wire _6306;
    wire [7:0] _6322;
    wire _6323;
    wire [2:0] _7086;
    wire [2:0] _7087;
    wire [2:0] _7088;
    wire [2:0] _7089;
    wire [2:0] _7090;
    wire [2:0] _7080;
    wire [2:0] _7081;
    wire [2:0] _7082;
    wire [2:0] _7083;
    wire [2:0] _7084;
    wire [2:0] _7091;
    wire [2:0] _7093;
    wire [2:0] _291;
    reg [2:0] g_bitpos;
    reg _6331;
    wire _5691;
    wire _7104;
    wire _7105;
    wire [4:0] _7100;
    wire _7102;
    wire _7097;
    wire _7099;
    wire _7103;
    wire _7106;
    wire [7:0] _7107;
    wire [7:0] _7108;
    wire [7:0] _292;
    reg [7:0] _7096;
    wire _7119;
    wire _7120;
    wire [4:0] _7115;
    wire _7117;
    wire _7112;
    wire _7114;
    wire _7118;
    wire _7121;
    wire [7:0] _7122;
    wire [7:0] _7123;
    wire [7:0] _293;
    reg [7:0] _7111;
    wire _7134;
    wire _7135;
    wire [4:0] _7130;
    wire _7132;
    wire _7127;
    wire _7129;
    wire _7133;
    wire _7136;
    wire [7:0] _7137;
    wire [7:0] _7138;
    wire [7:0] _294;
    reg [7:0] _7126;
    wire _7149;
    wire _7150;
    wire [4:0] _7145;
    wire _7147;
    wire _7142;
    wire _7144;
    wire _7148;
    wire _7151;
    wire [7:0] _7152;
    wire [7:0] _7153;
    wire [7:0] _295;
    reg [7:0] _7141;
    wire [31:0] _7314;
    wire [30:0] _7307;
    wire [31:0] _7309;
    wire _7300;
    wire _7301;
    wire [31:0] _7303;
    wire [30:0] _7297;
    wire [31:0] _7299;
    wire [31:0] _7304;
    wire _7161;
    wire _7162;
    wire [4:0] _7157;
    wire _7159;
    wire _7154;
    wire _7156;
    wire _7160;
    wire _7163;
    wire [7:0] _7164;
    wire [7:0] _7165;
    wire [7:0] _296;
    reg [7:0] _6663;
    wire [5:0] _6664;
    wire [5:0] _7293;
    wire _7294;
    wire _7295;
    wire [9:0] _7288;
    wire _7290;
    wire _7291;
    wire _7173;
    wire _7174;
    wire [4:0] _7169;
    wire _7171;
    wire _7166;
    wire _7168;
    wire _7172;
    wire _7175;
    wire [7:0] _7176;
    wire [7:0] _7177;
    wire [7:0] _297;
    reg [7:0] _2176;
    wire _5591;
    wire _7287;
    wire _7292;
    wire _7296;
    wire [31:0] _7305;
    wire [31:0] _7306;
    wire _7188;
    wire _7189;
    wire [4:0] _7184;
    wire _7186;
    wire _7181;
    wire _7183;
    wire _7187;
    wire _7190;
    wire [7:0] _7191;
    wire [7:0] _7192;
    wire [7:0] _298;
    reg [7:0] _7180;
    wire [5:0] _7207;
    wire [5:0] _7202;
    wire [5:0] _7203;
    wire [5:0] _7204;
    wire [5:0] _7205;
    wire [5:0] _7196;
    wire [5:0] _7197;
    wire [5:0] _7198;
    wire [5:0] _7199;
    wire [5:0] _7200;
    wire [5:0] _7206;
    wire [5:0] _7208;
    wire [5:0] _7210;
    wire [5:0] _299;
    reg [5:0] g_left;
    wire _2219;
    wire _2220;
    wire _5684;
    wire _5683;
    wire _5685;
    wire _5686;
    wire [31:0] _7310;
    wire [31:0] _7311;
    wire [31:0] _7312;
    wire _7221;
    wire _7222;
    wire [4:0] _7217;
    wire _7219;
    wire _7214;
    wire _7216;
    wire _7220;
    wire _7223;
    wire [7:0] _7224;
    wire [7:0] _7225;
    wire [7:0] _300;
    reg [7:0] _7213;
    wire _7236;
    wire _7237;
    wire [4:0] _7232;
    wire _7234;
    wire _7229;
    wire _7231;
    wire _7235;
    wire _7238;
    wire [7:0] _7239;
    wire [7:0] _7240;
    wire [7:0] _301;
    reg [7:0] _7228;
    wire _7251;
    wire _7252;
    wire [4:0] _7247;
    wire _7249;
    wire _7244;
    wire _7246;
    wire _7250;
    wire _7253;
    wire [7:0] _7254;
    wire [7:0] _7255;
    wire [7:0] _302;
    reg [7:0] _7243;
    wire _7266;
    wire _7267;
    wire [4:0] _7262;
    wire _7264;
    wire _7259;
    wire _7261;
    wire _7265;
    wire _7268;
    wire [7:0] _7269;
    wire [7:0] _7270;
    wire [7:0] _303;
    reg [7:0] _7258;
    wire [31:0] _7280;
    wire _7277;
    wire _7278;
    wire [31:0] _7281;
    wire [30:0] _7274;
    wire [31:0] _7276;
    wire [31:0] _7282;
    wire [30:0] _7271;
    wire [31:0] _7273;
    wire [31:0] _7283;
    wire [31:0] _7284;
    wire [31:0] _7285;
    wire [31:0] _7286;
    wire [31:0] _7313;
    wire [31:0] _7315;
    wire [31:0] _7317;
    wire [31:0] _304;
    reg [31:0] g_crc;
    wire _5690;
    wire _5692;
    wire _6332;
    wire _6333;
    wire _7318;
    wire _7319;
    wire _7321;
    wire _7323;
    wire _305;
    reg g_last;
    wire _4713;
    wire _4710;
    wire _4714;
    wire _7325;
    wire _7326;
    wire _7327;
    wire _7329;
    wire _306;
    reg g_prev;
    wire _4707;
    wire _7330;
    wire _7331;
    wire _307;
    reg _4703;
    wire _4699;
    wire _7333;
    wire _7335;
    wire _7337;
    wire _308;
    reg _4697;
    wire _4693;
    wire _4694;
    wire _4698;
    wire _4700;
    wire _4704;
    wire _4692;
    wire _4708;
    wire _4715;
    wire _4716;
    wire _4717;
    wire [15:0] _7348;
    wire [15:0] _7339;
    wire [15:0] _7340;
    wire [15:0] _7341;
    wire [15:0] _7342;
    wire [15:0] _7343;
    wire [15:0] _7349;
    wire [15:0] _7351;
    wire [15:0] _309;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2214;
    wire _2221;
    wire [2:0] _7368;
    wire [2:0] _7369;
    wire [2:0] _7387;
    wire [2:0] _7389;
    wire [2:0] _310;
    reg [2:0] g_run;
    wire _2144;
    wire _7397;
    wire _7398;
    wire [4:0] _7393;
    wire _7395;
    wire _7390;
    wire _7392;
    wire _7396;
    wire _7399;
    wire [7:0] _7400;
    wire [7:0] _7401;
    wire [7:0] _311;
    reg [7:0] _2135;
    wire [1:0] _2136;
    wire _2138;
    wire _2139;
    wire _2145;
    wire _2146;
    wire _2147;
    wire _2168;
    wire _2181;
    wire g_rx_push;
    reg g_push_r;
    wire _2239;
    wire _4419;
    wire _6897;
    wire _6898;
    wire _7403;
    wire _7406;
    wire _312;
    reg _4416;
    wire _4422;
    wire _4421;
    wire _4423;
    wire _4381;
    wire _4382;
    wire _2624;
    wire [2:0] _2618;
    wire _2613;
    wire g_tx_bit_0;
    wire _2614;
    wire _2615;
    wire _2616;
    wire [2:0] _2619;
    wire _2621;
    wire _2622;
    wire _2583;
    wire _2623;
    wire _2625;
    reg _2628;
    wire _2576;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2629;
    wire _4383;
    wire _6024;
    wire _4384;
    wire _6025;
    wire _313;
    wire _5181;
    wire _5183;
    wire _7407;
    wire [5:0] _7413;
    reg [5:0] _7416;
    wire [5:0] _314;
    wire f_tx_empty;
    wire _4571;
    wire _4572;
    wire _4574;
    wire [7:0] _6374;
    wire [6:0] _7423;
    wire [7:0] _7424;
    wire [6:0] _7421;
    wire [7:0] _7422;
    wire [7:0] _7425;
    wire [7:0] _7426;
    wire [7:0] _7427;
    wire [7:0] _7428;
    wire [7:0] _7429;
    wire [7:0] _7417;
    wire [7:0] _7418;
    wire [7:0] _7419;
    wire [7:0] _7420;
    wire [7:0] _7430;
    wire [7:0] _315;
    reg [7:0] g_byte_0;
    wire [7:0] _6375;
    wire _6376;
    wire [7:0] _6384;
    wire _6369;
    wire [7:0] _6385;
    wire _6386;
    wire [2:0] _7438;
    wire [5:0] _2567;
    wire [5:0] _2563;
    wire _2568;
    wire _2569;
    wire [9:0] _2559;
    wire _2561;
    wire _2562;
    wire _2570;
    wire _2571;
    wire [2:0] _7439;
    wire [2:0] _7440;
    wire [2:0] _7441;
    wire [2:0] _7442;
    wire [2:0] _7432;
    wire [2:0] _7433;
    wire [2:0] _7434;
    wire [2:0] _7435;
    wire [2:0] _7436;
    wire [2:0] _7443;
    wire [2:0] _7445;
    wire [2:0] _316;
    reg [2:0] g_bitpos_0;
    reg _6394;
    wire _5831;
    wire _7456;
    wire _7457;
    wire [4:0] _7452;
    wire _7454;
    wire _7449;
    wire _7451;
    wire _7455;
    wire _7458;
    wire [7:0] _7459;
    wire [7:0] _7460;
    wire [7:0] _317;
    reg [7:0] _7448;
    wire _7471;
    wire _7472;
    wire [4:0] _7467;
    wire _7469;
    wire _7464;
    wire _7466;
    wire _7470;
    wire _7473;
    wire [7:0] _7474;
    wire [7:0] _7475;
    wire [7:0] _318;
    reg [7:0] _7463;
    wire _7486;
    wire _7487;
    wire [4:0] _7482;
    wire _7484;
    wire _7479;
    wire _7481;
    wire _7485;
    wire _7488;
    wire [7:0] _7489;
    wire [7:0] _7490;
    wire [7:0] _319;
    reg [7:0] _7478;
    wire _7501;
    wire _7502;
    wire [4:0] _7497;
    wire _7499;
    wire _7494;
    wire _7496;
    wire _7500;
    wire _7503;
    wire [7:0] _7504;
    wire [7:0] _7505;
    wire [7:0] _320;
    reg [7:0] _7493;
    wire [31:0] _7666;
    wire [30:0] _7659;
    wire [31:0] _7661;
    wire _7652;
    wire _7653;
    wire [31:0] _7655;
    wire [30:0] _7649;
    wire [31:0] _7651;
    wire [31:0] _7656;
    wire _7513;
    wire _7514;
    wire [4:0] _7509;
    wire _7511;
    wire _7506;
    wire _7508;
    wire _7512;
    wire _7515;
    wire [7:0] _7516;
    wire [7:0] _7517;
    wire [7:0] _321;
    reg [7:0] _6557;
    wire [5:0] _6558;
    wire [5:0] _7645;
    wire _7646;
    wire _7647;
    wire [9:0] _7640;
    wire _7642;
    wire _7643;
    wire _7525;
    wire _7526;
    wire [4:0] _7521;
    wire _7523;
    wire _7518;
    wire _7520;
    wire _7524;
    wire _7527;
    wire [7:0] _7528;
    wire [7:0] _7529;
    wire [7:0] _322;
    reg [7:0] _2566;
    wire _5737;
    wire _7639;
    wire _7644;
    wire _7648;
    wire [31:0] _7657;
    wire _2537;
    wire _2558;
    wire [31:0] _7658;
    wire _7540;
    wire _7541;
    wire [4:0] _7536;
    wire _7538;
    wire _7533;
    wire _7535;
    wire _7539;
    wire _7542;
    wire [7:0] _7543;
    wire [7:0] _7544;
    wire [7:0] _323;
    reg [7:0] _7532;
    wire [5:0] _7559;
    wire [5:0] _7554;
    wire [5:0] _7555;
    wire [5:0] _7556;
    wire [5:0] _7557;
    wire [5:0] _7548;
    wire [5:0] _7549;
    wire [5:0] _7550;
    wire [5:0] _7551;
    wire [5:0] _7552;
    wire [5:0] _7558;
    wire [5:0] _7560;
    wire [5:0] _7562;
    wire [5:0] _324;
    reg [5:0] g_left_0;
    wire _2609;
    wire _2610;
    wire _5824;
    wire _5823;
    wire _5825;
    wire _5826;
    wire [31:0] _7662;
    wire _2536;
    wire [31:0] _7663;
    wire [31:0] _7664;
    wire _7573;
    wire _7574;
    wire [4:0] _7569;
    wire _7571;
    wire _7566;
    wire _7568;
    wire _7572;
    wire _7575;
    wire [7:0] _7576;
    wire [7:0] _7577;
    wire [7:0] _325;
    reg [7:0] _7565;
    wire _7588;
    wire _7589;
    wire [4:0] _7584;
    wire _7586;
    wire _7581;
    wire _7583;
    wire _7587;
    wire _7590;
    wire [7:0] _7591;
    wire [7:0] _7592;
    wire [7:0] _326;
    reg [7:0] _7580;
    wire _7603;
    wire _7604;
    wire [4:0] _7599;
    wire _7601;
    wire _7596;
    wire _7598;
    wire _7602;
    wire _7605;
    wire [7:0] _7606;
    wire [7:0] _7607;
    wire [7:0] _327;
    reg [7:0] _7595;
    wire _7618;
    wire _7619;
    wire [4:0] _7614;
    wire _7616;
    wire _7611;
    wire _7613;
    wire _7617;
    wire _7620;
    wire [7:0] _7621;
    wire [7:0] _7622;
    wire [7:0] _328;
    reg [7:0] _7610;
    wire [31:0] _7632;
    wire _7629;
    wire _7630;
    wire [31:0] _7633;
    wire [30:0] _7626;
    wire [31:0] _7628;
    wire [31:0] _7634;
    wire [30:0] _7623;
    wire [31:0] _7625;
    wire [31:0] _7635;
    wire [31:0] _7636;
    wire [31:0] _7637;
    wire [31:0] _7638;
    wire [31:0] _7665;
    wire [31:0] _7667;
    wire [31:0] _7669;
    wire [31:0] _329;
    reg [31:0] g_crc_0;
    wire _5830;
    wire _5832;
    wire _6395;
    wire _6396;
    wire _7670;
    wire _7671;
    wire _7673;
    wire _7675;
    wire _330;
    reg g_last_0;
    wire _4672;
    wire _4669;
    wire _4673;
    wire _7677;
    wire _7678;
    wire _7679;
    wire _7681;
    wire _331;
    reg g_prev_0;
    wire _4666;
    wire _7682;
    wire _7683;
    wire _332;
    reg _4662;
    wire _4658;
    wire _7685;
    wire _7687;
    wire _7689;
    wire _333;
    reg _4656;
    wire _4652;
    wire _4653;
    wire _4657;
    wire _4659;
    wire _4663;
    wire _4651;
    wire _4667;
    wire _4674;
    wire _4675;
    wire _4676;
    wire [15:0] _7700;
    wire [15:0] _7691;
    wire [15:0] _7692;
    wire [15:0] _7693;
    wire [15:0] _7694;
    wire [15:0] _7695;
    wire [15:0] _7701;
    wire [15:0] _7703;
    wire [15:0] _334;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2604;
    wire _2611;
    wire [2:0] _7720;
    wire [2:0] _7721;
    wire [2:0] _7739;
    wire [2:0] _7741;
    wire [2:0] _335;
    reg [2:0] g_run_0;
    wire _2534;
    wire _7749;
    wire _7750;
    wire [4:0] _7745;
    wire _7747;
    wire _7742;
    wire _7744;
    wire _7748;
    wire _7751;
    wire [7:0] _7752;
    wire [7:0] _7753;
    wire [7:0] _336;
    reg [7:0] _2525;
    wire [1:0] _2526;
    wire _2528;
    wire _2529;
    wire _2535;
    wire _4565;
    wire _4566;
    wire _4569;
    wire _2518;
    wire _2517;
    wire _2516;
    wire _2515;
    wire _2514;
    wire _2513;
    wire _2512;
    wire _2511;
    wire [2:0] _2510;
    reg f_samp0;
    wire _2507;
    wire _2508;
    reg _2504;
    wire _2505;
    wire _2497;
    wire _2496;
    wire _2495;
    wire _2494;
    wire _2493;
    wire _2492;
    wire _2491;
    wire _2490;
    wire [2:0] _2489;
    reg _2498;
    reg _2501;
    wire _2506;
    wire _2488;
    wire _2509;
    wire _2520;
    wire _2599;
    wire _2463;
    wire _2464;
    wire _2596;
    wire _2595;
    wire _2597;
    wire _2600;
    wire _2601;
    wire _2602;
    wire _2593;
    wire _2592;
    wire _2594;
    wire _2603;
    wire _4597;
    wire _4599;
    wire _7754;
    wire _7755;
    wire _7756;
    wire _7760;
    wire _6236;
    wire _7762;
    wire _6232;
    wire _6230;
    wire _6233;
    wire _6234;
    wire _7764;
    wire _337;
    reg _2780;
    wire _7766;
    wire _338;
    wire _2588;
    wire _2589;
    wire _2590;
    wire _2591;
    wire _6439;
    wire _6438;
    wire _6440;
    wire _6441;
    wire _6443;
    wire [15:0] _7777;
    wire [15:0] _7779;
    wire [15:0] _339;
    reg [15:0] g_ph;
    wire _2459;
    wire _2389;
    wire _2388;
    wire _2387;
    wire _2386;
    wire _2385;
    wire _2384;
    wire _2383;
    wire _2382;
    reg _2390;
    reg _2393;
    wire _2394;
    wire _2413;
    wire _2414;
    wire _2462;
    wire [17:0] _2453;
    wire _2451;
    wire _2452;
    wire [18:0] _2454;
    wire [17:0] _2449;
    wire [14:0] _2440;
    wire [15:0] _2441;
    reg [15:0] _2444;
    wire [18:0] _2446;
    wire _2447;
    wire _2448;
    wire [18:0] _2450;
    wire _2455;
    wire _7780;
    wire _7781;
    wire _7786;
    wire _7788;
    wire _340;
    reg g_hoff;
    wire _2396;
    wire [16:0] _2412;
    wire [18:0] _2418;
    wire _2419;
    wire _2420;
    wire [18:0] _2422;
    wire [17:0] _2377;
    wire [18:0] _2370;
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
    wire [7:0] _341;
    reg [7:0] _2364;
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
    wire [7:0] _342;
    reg [7:0] _2361;
    wire [15:0] _2365;
    wire [14:0] _2366;
    wire [18:0] _2368;
    wire [18:0] _2371;
    reg [18:0] _2374;
    wire _2375;
    wire _2376;
    wire [18:0] _2378;
    wire _2423;
    wire _2437;
    wire _1025;
    wire _2356;
    wire _2355;
    wire _2357;
    wire _2438;
    wire _2456;
    wire _2458;
    wire _2484;
    wire [1:0] _2349;
    wire _2351;
    wire _2352;
    wire _2348;
    wire _2353;
    wire _2345;
    reg _2342;
    wire _2335;
    wire _2334;
    wire _2333;
    wire _2332;
    wire _2331;
    wire _2330;
    wire _2329;
    wire _2328;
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
    wire [7:0] _343;
    reg [7:0] _2326;
    wire [2:0] _2327;
    reg _2336;
    reg _2339;
    wire _2343;
    wire _2344;
    wire _2346;
    wire _2354;
    wire _2487;
    wire _2322;
    wire _2323;
    wire _2521;
    wire _2316;
    wire _2522;
    wire [1:0] _7886;
    wire _2582;
    wire [1:0] _7888;
    wire _7546;
    wire [1:0] _7895;
    wire _3603;
    wire [1:0] _7902;
    wire _3606;
    wire _3607;
    wire [1:0] _7904;
    wire [1:0] _344;
    reg [1:0] g_mode;
    wire _2311;
    wire _2317;
    wire _3612;
    wire _3610;
    wire _3609;
    wire _3611;
    wire _3613;
    wire _3615;
    wire _3619;
    wire _3620;
    wire f_strobe0;
    wire _7905;
    wire _345;
    wire [6:0] _7943;
    wire [7:0] _7944;
    wire _7938;
    wire _7939;
    wire _7940;
    wire _7913;
    wire _7914;
    wire [4:0] _7909;
    wire _7911;
    wire _7906;
    wire _7908;
    wire _7912;
    wire _7915;
    wire [7:0] _7916;
    wire [7:0] _7917;
    wire [7:0] _346;
    reg [7:0] _2320;
    wire _2321;
    wire _7925;
    wire _7926;
    wire [4:0] _7921;
    wire _7923;
    wire _7918;
    wire _7920;
    wire _7924;
    wire _7927;
    wire [7:0] _7928;
    wire [7:0] _7929;
    wire [7:0] _347;
    reg [7:0] _2314;
    wire _2315;
    wire _7934;
    wire _7935;
    wire _7936;
    wire _7941;
    wire _7931;
    wire _7932;
    wire _7942;
    wire _348;
    wire [7:0] _7946;
    wire [7:0] _349;
    reg [7:0] f_strobes;
    wire _2121;
    wire [2:0] _2117;
    reg f_samp1;
    wire _2114;
    wire _2115;
    reg _2111;
    wire _2112;
    wire _2104;
    wire _2103;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire _2098;
    wire _2097;
    wire [2:0] _2096;
    reg _2105;
    reg _2108;
    wire _2113;
    wire _2095;
    wire _2116;
    wire _2130;
    wire _2209;
    wire _2070;
    wire _2071;
    wire _2206;
    wire _2205;
    wire _2207;
    wire _2210;
    wire _2211;
    wire _2212;
    wire _2203;
    wire _2202;
    wire _2204;
    wire _2213;
    wire _4604;
    wire _4606;
    wire _7947;
    wire _7948;
    wire _7949;
    wire _7953;
    wire _6809;
    wire _7955;
    wire _6822;
    wire _6820;
    wire _6823;
    wire _6824;
    wire _7957;
    wire _350;
    reg _2806;
    wire _7959;
    wire _351;
    wire _2198;
    wire _7967;
    wire _7968;
    wire [4:0] _7963;
    wire _7965;
    wire _7960;
    wire _7962;
    wire _7966;
    wire _7969;
    wire [7:0] _7970;
    wire [7:0] _7971;
    wire [7:0] _352;
    reg [7:0] _2196;
    wire _2197;
    wire _2199;
    wire _2200;
    wire _2201;
    wire _6257;
    wire _6256;
    wire _6258;
    wire _6259;
    wire _6261;
    wire [15:0] _7982;
    wire [15:0] _7984;
    wire [15:0] _353;
    reg [15:0] g_ph_0;
    wire _2066;
    wire _1996;
    wire _1995;
    wire _1994;
    wire _1993;
    wire _1992;
    wire _1991;
    wire _1990;
    wire [7:0] _355;
    reg [7:0] _1988;
    wire _1989;
    reg _1997;
    reg _2000;
    wire _2001;
    wire _2020;
    wire _2021;
    wire _2069;
    wire [17:0] _2060;
    wire _2058;
    wire _2059;
    wire [18:0] _2061;
    wire [17:0] _2056;
    wire [14:0] _2047;
    wire [15:0] _2048;
    reg [15:0] _2051;
    wire [18:0] _2053;
    wire _2054;
    wire _2055;
    wire [18:0] _2057;
    wire _2062;
    wire _7985;
    wire _7986;
    wire _7991;
    wire _7993;
    wire _356;
    reg g_hoff_0;
    wire _2003;
    wire [16:0] _2019;
    wire [18:0] _2025;
    wire _2026;
    wire _2027;
    wire [18:0] _2029;
    wire [17:0] _1981;
    wire [18:0] _1974;
    wire _8001;
    wire _8002;
    wire [4:0] _7997;
    wire _7999;
    wire _7994;
    wire _7996;
    wire _8000;
    wire _8003;
    wire [7:0] _8004;
    wire [7:0] _8005;
    wire [7:0] _357;
    reg [7:0] _1968;
    wire _8013;
    wire _8014;
    wire [4:0] _8009;
    wire _8011;
    wire _8006;
    wire _8008;
    wire _8012;
    wire _8015;
    wire [7:0] _8016;
    wire [7:0] _8017;
    wire [7:0] _358;
    reg [7:0] _1965;
    wire [15:0] _1969;
    wire [14:0] _1970;
    wire [18:0] _1972;
    wire [18:0] _1975;
    reg [18:0] _1978;
    wire _1979;
    wire _1980;
    wire [18:0] _1982;
    wire _2030;
    wire _2044;
    wire _1039;
    wire _1960;
    wire _1959;
    wire _1961;
    wire _2045;
    wire _2063;
    wire _2065;
    wire _2091;
    wire [1:0] _1953;
    wire _1955;
    wire _1956;
    wire _1957;
    wire _1949;
    reg _1946;
    wire _1939;
    wire _1938;
    wire _1937;
    wire _1936;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _1932;
    wire _8025;
    wire _8026;
    wire [4:0] _8021;
    wire _8023;
    wire _8018;
    wire _8020;
    wire _8024;
    wire _8027;
    wire [7:0] _8028;
    wire [7:0] _8029;
    wire [7:0] _359;
    reg [7:0] _1930;
    wire [2:0] _1931;
    reg _1940;
    reg _1943;
    wire _1947;
    wire _1948;
    wire _1950;
    wire _1958;
    wire _2094;
    wire _8037;
    wire _8038;
    wire [4:0] _8033;
    wire _8035;
    wire _8030;
    wire _8032;
    wire _8036;
    wire _8039;
    wire [7:0] _8040;
    wire [7:0] _8041;
    wire [7:0] _360;
    reg [7:0] _1924;
    wire _1925;
    wire _1926;
    wire _1921;
    wire _1927;
    wire _2131;
    wire _8049;
    wire _8050;
    wire [4:0] _8045;
    wire _8047;
    wire _8042;
    wire _8044;
    wire _8048;
    wire _8051;
    wire [7:0] _8052;
    wire [7:0] _8053;
    wire [7:0] _361;
    reg [7:0] _1918;
    wire _1919;
    wire _1915;
    wire _1920;
    wire _2132;
    wire [1:0] _8119;
    wire _2192;
    wire [1:0] _8121;
    wire _7194;
    wire [1:0] _8128;
    wire _3560;
    wire [1:0] _8135;
    wire [2:0] _3500;
    wire [2:0] _3499;
    wire [2:0] _3498;
    wire [2:0] _3497;
    reg [2:0] f_w_tx_pin;
    wire _3493;
    wire _3492;
    wire _3491;
    wire _3490;
    reg _3494;
    wire _8054;
    wire _8055;
    wire [2:0] _8057;
    wire [2:0] f_lane_cmd;
    wire _3563;
    wire _3564;
    wire [1:0] _8137;
    wire [1:0] _363;
    reg [1:0] g_mode_0;
    wire _1952;
    wire _2802;
    wire [1:0] _8138;
    wire [1:0] _364;
    wire _8146;
    wire _8147;
    wire [4:0] _8142;
    wire _8144;
    wire _8139;
    wire _8141;
    wire _8145;
    wire _8148;
    wire [7:0] _8149;
    wire _4832;
    wire _4833;
    wire [7:0] _8150;
    wire [7:0] _365;
    reg [7:0] _2586;
    wire _2587;
    wire _2771;
    wire _2775;
    wire _2777;
    wire _2782;
    wire _2787;
    wire f_pkt_tx_req0;
    wire _2791;
    wire f_pkt_g0;
    wire _8151;
    wire _8153;
    wire _8155;
    wire _8157;
    wire _366;
    reg _2248;
    wire _2768;
    wire [2:0] _8161;
    wire [2:0] _8162;
    wire [2:0] _8164;
    wire [2:0] _8165;
    wire [2:0] _367;
    reg [2:0] f_pf_n;
    wire _2254;
    wire _2255;
    wire _2250;
    wire _2256;
    wire f_fetch_rd;
    wire _2258;
    wire _2265;
    wire _2767;
    wire _2769;
    wire _2834;
    wire _2837;
    wire _2839;
    wire _2840;
    wire _2841;
    wire _2842;
    wire _2845;
    wire _8159;
    wire _8167;
    wire _8168;
    wire _368;
    reg f_pf_infl;
    wire _8172;
    wire [127:0] _8173;
    wire [127:0] _369;
    reg [127:0] f_shadow0;
    wire [63:0] _617;
    wire [2:0] _6103;
    wire [2:0] _6102;
    wire [2:0] _6104;
    wire [2:0] _6100;
    wire [2:0] _6099;
    wire [2:0] _6098;
    wire [2:0] _6097;
    reg [2:0] _6101;
    wire [2:0] f_a_rst;
    wire _8174;
    wire _8175;
    wire [15:0] _8191;
    wire [15:0] _8193;
    wire [15:0] _370;
    reg [15:0] _529;
    wire [1:0] _1168;
    reg [15:0] _1169;
    wire _1171;
    wire _1262;
    wire [1:0] _512;
    wire [3:0] _513;
    wire [7:0] _514;
    wire [111:0] _1136;
    wire [7:0] f_chgmask3;
    wire [111:0] _1130;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8200;
    wire [7:0] _8201;
    wire [7:0] _8202;
    wire [7:0] f_watch;
    wire [7:0] _8197;
    wire [7:0] _8198;
    wire [7:0] _8203;
    wire _8194;
    wire _8195;
    wire [7:0] _8204;
    reg [7:0] _8207;
    wire [7:0] f_kept;
    wire [7:0] _515;
    reg [7:0] _447;
    wire [7:0] f_chg_now;
    wire _8209;
    wire [7:0] _8211;
    wire _8208;
    wire [7:0] _8212;
    wire [7:0] _8214;
    wire [7:0] _372;
    reg [7:0] f_changed;
    wire [7:0] _511;
    wire [7:0] f_changed_all;
    wire [7:0] _1162;
    wire _1164;
    wire _1165;
    wire [7:0] f_chgmask1;
    wire _1161;
    wire _1166;
    wire [7:0] _1155;
    wire [7:0] _1153;
    wire [7:0] _374;
    reg [7:0] _441;
    reg [7:0] f_pins_s;
    wire [7:0] _1154;
    wire [7:0] _1156;
    wire _1158;
    wire [111:0] _1124;
    wire f_valid1;
    wire _1159;
    wire _1167;
    wire _1263;
    wire _1273;
    wire _1312;
    wire _1313;
    wire _1317;
    wire f_fire1;
    wire [1:0] _1489;
    wire [1:0] f_winner;
    reg [5:0] _8224;
    wire _8225;
    wire _8226;
    wire [5:0] _8227;
    wire [5:0] _8218;
    wire [5:0] _375;
    reg [5:0] _8217;
    wire [1:0] f_policy;
    wire _8221;
    wire [5:0] _8222;
    wire [5:0] _8223;
    wire [5:0] _8228;
    wire _8219;
    wire [5:0] _8229;
    wire [5:0] _8230;
    wire [5:0] _376;
    reg [5:0] _601;
    wire [5:0] _5005;
    wire _5006;
    wire _5007;
    wire _5008;
    wire _5013;
    wire _5018;
    wire _5023;
    wire _5004;
    wire _5024;
    wire _5051;
    wire _8232;
    wire _6220;
    wire _6221;
    wire _6219;
    wire _6222;
    wire _8234;
    wire _377;
    reg f_pf_on;
    wire _8235;
    wire _8236;
    wire _378;
    reg _589;
    wire _586;
    wire _590;
    wire _584;
    wire _585;
    wire _591;
    wire _595;
    wire _603;
    wire _615;
    wire _3459;
    wire _3460;
    wire f_entry_now;
    wire f_act_en;
    wire _8238;
    wire [15:0] _8254;
    wire [15:0] _8256;
    wire [15:0] _379;
    reg [15:0] f_clk0;
    wire [1:0] _3040;
    reg [15:0] _3041;
    wire [15:0] _3039;
    wire _3042;
    wire [63:0] _577;
    wire _3037;
    wire _3035;
    wire _3036;
    wire _3038;
    wire _3043;
    wire _3048;
    wire _3070;
    wire f_viol_now;
    wire [2:0] _8262;
    wire [2:0] _8265;
    wire _8258;
    wire [2:0] _8266;
    wire _8257;
    wire [2:0] _8271;
    wire [2:0] _8273;
    wire [2:0] _380;
    reg [2:0] f_beat_r;
    wire _544;
    wire f_in_fetch;
    wire _545;
    wire [127:0] _8278;
    wire _8274;
    wire [127:0] _8279;
    wire [127:0] _381;
    reg [127:0] _485;
    wire [511:0] f_rec;
    wire [111:0] _496;
    wire f_valid0;
    wire _504;
    wire _522;
    wire _948;
    wire _1062;
    wire _1109;
    wire f_in_eval;
    wire _1110;
    wire _1119;
    wire f_fire0;
    wire _1585;
    wire _1586;
    wire _1700;
    wire [1:0] _8561;
    wire _8546;
    wire [1:0] _8548;
    wire _8544;
    wire [1:0] _8562;
    wire _8543;
    wire [1:0] _8565;
    wire _8282;
    wire _8281;
    wire _8283;
    wire _8284;
    wire _382;
    reg _3457;
    wire [1:0] _8567;
    wire _8286;
    wire [7:0] _8287;
    wire [7:0] _8288;
    wire [7:0] _383;
    reg [7:0] _1703;
    wire _1704;
    wire [6:0] _8301;
    wire [3:0] _8297;
    wire _8299;
    wire _8294;
    wire _8295;
    wire _8292;
    wire _8290;
    wire _8291;
    wire _8293;
    wire _8296;
    wire _8300;
    wire [6:0] _8302;
    wire [6:0] _384;
    reg [6:0] _471;
    wire _3443;
    wire _3444;
    wire _3445;
    wire [5:0] _8305;
    wire _8304;
    wire [5:0] _8306;
    wire [5:0] _8307;
    wire [5:0] _385;
    reg [5:0] _3438;
    wire [6:0] _3439;
    wire _3440;
    wire [5:0] _8310;
    wire _8309;
    wire [5:0] _8311;
    wire [5:0] _8312;
    wire [5:0] _386;
    reg [5:0] _3433;
    wire gnd;
    wire [6:0] _3434;
    wire _3435;
    wire _3441;
    wire [7:0] _8319;
    wire [7:0] _8320;
    wire [7:0] _387;
    reg [7:0] _8315;
    wire [7:0] _8327;
    wire [7:0] _8328;
    wire [7:0] _388;
    reg [7:0] _8323;
    wire [7:0] _8335;
    wire [7:0] _8336;
    wire [7:0] _389;
    reg [7:0] _8331;
    wire [7:0] _8343;
    wire [7:0] _8344;
    wire [7:0] _390;
    reg [7:0] _8339;
    wire [31:0] _8532;
    wire [31:0] _8530;
    wire [31:0] _8459;
    wire [30:0] _8457;
    wire [31:0] _8458;
    wire [31:0] _8460;
    wire [30:0] _8454;
    wire [31:0] _8455;
    wire [30:0] _8447;
    wire [31:0] _8448;
    wire [31:0] _8450;
    wire [30:0] _8444;
    wire [31:0] _8445;
    wire [30:0] _8437;
    wire [31:0] _8438;
    wire [31:0] _8440;
    wire [30:0] _8434;
    wire [31:0] _8435;
    wire [30:0] _8427;
    wire [31:0] _8428;
    wire [31:0] _8430;
    wire [30:0] _8424;
    wire [31:0] _8425;
    wire [30:0] _8417;
    wire [31:0] _8418;
    wire [31:0] _8420;
    wire [30:0] _8414;
    wire [31:0] _8415;
    wire [30:0] _8407;
    wire [31:0] _8408;
    wire [31:0] _8410;
    wire [30:0] _8404;
    wire [31:0] _8405;
    wire [30:0] _8397;
    wire [31:0] _8398;
    wire [31:0] _8400;
    wire [30:0] _8394;
    wire [31:0] _8395;
    wire [30:0] _8387;
    wire [31:0] _8388;
    wire [31:0] _8390;
    wire [30:0] _8384;
    wire [31:0] _8385;
    wire [7:0] _8378;
    wire [7:0] _8377;
    wire [7:0] _8376;
    wire [7:0] _8375;
    wire [7:0] _8374;
    wire [7:0] _8373;
    wire [7:0] _8372;
    wire [7:0] _8371;
    wire [7:0] _8370;
    wire [7:0] _8369;
    wire [7:0] _8368;
    wire [7:0] _8367;
    wire [7:0] _8366;
    wire [7:0] _8365;
    wire [7:0] _8364;
    wire [127:0] _392;
    wire [7:0] _8363;
    wire [3:0] _8360;
    wire [3:0] _8362;
    reg [7:0] _8379;
    wire [31:0] _8380;
    wire _8357;
    wire _8358;
    wire [31:0] _8462;
    wire [31:0] _8355;
    wire [31:0] _8463;
    wire [31:0] _393;
    reg [31:0] _8353;
    wire [31:0] _8381;
    wire _8382;
    wire [31:0] _8391;
    wire _8392;
    wire [31:0] _8401;
    wire _8402;
    wire [31:0] _8411;
    wire _8412;
    wire [31:0] _8421;
    wire _8422;
    wire [31:0] _8431;
    wire _8432;
    wire [31:0] _8441;
    wire _8442;
    wire [31:0] _8451;
    wire _8452;
    wire [31:0] _8461;
    wire [31:0] _8531;
    wire f_sw_match;
    wire _8534;
    wire _8536;
    wire _2263;
    wire _2262;
    wire f_store_we;
    wire _8524;
    wire _8525;
    wire _8527;
    wire _8529;
    wire [6:0] _1894;
    wire _8476;
    wire [6:0] _8470;
    wire [6:0] _8471;
    wire [6:0] _8472;
    wire [6:0] _394;
    reg [6:0] _8466;
    wire _8474;
    wire _8477;
    wire [6:0] _8479;
    wire [6:0] _8480;
    wire [6:0] _395;
    reg [6:0] _1896;
    wire [12:0] _1898;
    wire [12:0] _8483;
    wire [12:0] _8484;
    wire [12:0] _8482;
    wire [12:0] _8485;
    wire [12:0] _396;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8520;
    wire [3:0] _8467;
    wire _8469;
    wire _8488;
    wire _8489;
    wire _397;
    reg _4752;
    wire f_spec_we;
    wire [3:0] _8316;
    wire _8318;
    wire _8492;
    wire [3:0] _8324;
    wire _8326;
    wire _8494;
    wire [3:0] _8332;
    wire _8334;
    wire _8496;
    wire [3:0] _8340;
    wire _8342;
    wire _8498;
    wire _4626;
    wire _4623;
    wire _4624;
    wire _4621;
    wire _4622;
    wire _4625;
    wire _4627;
    wire _8499;
    wire _398;
    reg _8514;
    wire [3:0] _2850;
    wire _2852;
    wire _8502;
    wire _1869;
    wire _1870;
    wire _8503;
    wire _399;
    reg _2261;
    wire _8511;
    wire _8515;
    wire _8516;
    wire _8517;
    wire _8522;
    wire _8349;
    wire _8506;
    wire _8505;
    wire _8507;
    wire _8508;
    wire _400;
    reg _8347;
    wire _8348;
    wire _8350;
    wire _8510;
    wire _8523;
    wire _401;
    reg f_sweeping;
    wire _8537;
    wire _402;
    reg f_image_valid;
    wire _8540;
    wire [3:0] _4522;
    wire _8539;
    wire _8541;
    wire _4518;
    wire _4519;
    wire _4515;
    wire _4516;
    wire _4513;
    wire _1751;
    wire _1746;
    wire _1752;
    wire _4514;
    wire _4517;
    wire _4520;
    wire _8542;
    wire _403;
    reg _3426;
    wire _3430;
    wire _3442;
    wire _3446;
    wire [1:0] _8569;
    wire [1:0] _404;
    reg [1:0] _429;
    wire _431;
    wire _3030;
    wire _405;
    wire [7:0] _8636;
    wire [3:0] _8633;
    reg [7:0] _8650;
    wire _8632;
    wire [7:0] _8668;
    wire _8631;
    wire [7:0] _8689;
    wire _8629;
    wire [12:0] _8588;
    wire [15:0] _8590;
    wire [15:0] _8587;
    wire [2:0] _8582;
    wire _8584;
    wire _8581;
    wire _8585;
    wire [15:0] _8591;
    wire [7:0] _8577;
    wire [15:0] _8578;
    wire [7:0] _8574;
    wire [15:0] _8575;
    wire _8573;
    wire [15:0] _8576;
    wire _8571;
    wire [15:0] _8579;
    wire [15:0] _8592;
    wire [15:0] _8593;
    wire [15:0] _406;
    reg [15:0] _1850;
    wire _8628;
    wire _8630;
    wire [7:0] _8721;
    wire [2:0] _1753;
    reg [7:0] _8745;
    wire _408;
    reg _1765;
    reg _1768;
    wire [6:0] _8594;
    wire [6:0] _8595;
    wire [6:0] _409;
    reg [6:0] _1762;
    wire [7:0] _1769;
    wire _8601;
    wire [7:0] _8602;
    wire [7:0] _8603;
    wire [7:0] _8605;
    wire [7:0] _410;
    reg [7:0] _1749;
    wire _1750;
    wire [1:0] _8610;
    wire _8607;
    wire _8608;
    wire [1:0] _8611;
    wire _1739;
    wire _1740;
    wire [1:0] _8612;
    wire [1:0] _8614;
    wire [1:0] _411;
    reg [1:0] _1743;
    wire _1745;
    wire _8626;
    wire [7:0] _8746;
    wire [6:0] _8623;
    wire [7:0] _8625;
    wire [2:0] _8616;
    wire _1733;
    wire _1729;
    wire _1734;
    wire [2:0] _8617;
    wire [2:0] _8619;
    wire [2:0] _412;
    reg [2:0] _1737;
    wire _4735;
    wire [7:0] _8747;
    reg _1732;
    wire _414;
    reg _1725;
    reg _1728;
    wire _4728;
    wire _4729;
    wire _4730;
    wire [7:0] _8748;
    wire _8598;
    reg _8597;
    wire _8599;
    wire [7:0] _8752;
    wire [7:0] _415;
    reg [7:0] _8622;
    wire _8753;
    wire vdd;
    wire _417;
    wire _419;
    wire _421;
    reg _1719;
    reg _1721;
    wire _1722;
    wire _8754;
    assign _476 = 24'b000000000000000000000000;
    assign _479 = f_tr_first ? _476 : f_tr_gap;
    assign _480 = _474 ? _479 : _477;
    assign _1 = _480;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _477 <= _476;
        else
            _477 <= _1;
    end
    assign _1818 = { _477,
                     _447 };
    assign _1812 = _43[11:0];
    assign _1809 = _1802 < _1799;
    assign _1810 = _1784 & _1809;
    assign _1811 = _1810 ? _1799 : _1802;
    assign _1813 = _1811 < _1812;
    assign _1814 = _1813 ? _1812 : _1811;
    assign _1815 = _1795 ? _1811 : _1814;
    assign _1801 = 12'b000000000000;
    assign _1578 = 12'b111111111111;
    assign _1575 = _1573[11:0];
    assign _1572 = 13'b0000000000000;
    assign _1569 = 10'b0000000000;
    assign _1570 = { _1569,
                     _1566 };
    assign _1571 = _1562 - _1570;
    assign _1565 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1545 = f_adjage0;
        1:
            _1545 = f_adjage1;
        2:
            _1545 = f_adjage2;
        default:
            _1545 = f_adjage3;
        endcase
    end
    assign _2 = _1545;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1566 <= _1565;
        else
            _1566 <= _2;
    end
    assign _1567 = { _1569,
                     _1566 };
    assign _1552 = 13'b1111111111111;
    assign _1551 = _1549[12:0];
    assign _1546 = 16'b0001111111111111;
    assign _1550 = _1546 < _1549;
    assign _1553 = _1550 ? _1552 : _1551;
    assign _3 = _1553;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1562 <= _1572;
        else
            _1562 <= _3;
    end
    assign _1568 = _1562 < _1567;
    assign _1573 = _1568 ? _1572 : _1571;
    assign _1559 = 13'b0111111111111;
    assign _1574 = _1559 < _1573;
    assign _1577 = _1574 ? _1578 : _1575;
    assign _1557 = 1'b0;
    assign _1554 = 16'b1111111111111111;
    assign _1555 = _1549 == _1554;
    assign _4 = _1555;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1558 <= _1557;
        else
            _1558 <= _4;
    end
    assign _1579 = _1558 ? _1578 : _1577;
    assign _5 = _1579;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1802 <= _1801;
        else
            _1802 <= _5;
    end
    assign _1582 = _1549[11:0];
    always @* begin
        case (f_winner)
        0:
            _1548 = _523;
        1:
            _1548 = _1168;
        2:
            _1548 = _1334;
        default:
            _1548 = _1547;
        endcase
    end
    always @* begin
        case (_1548)
        0:
            _1549 = f_clk0;
        1:
            _1549 = _529;
        2:
            _1549 = _532;
        default:
            _1549 = _532;
        endcase
    end
    assign _1580 = 16'b0000111111111111;
    assign _1581 = _1580 < _1549;
    assign _1584 = _1581 ? _1578 : _1582;
    assign _6 = _1584;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1799 <= _1801;
        else
            _1799 <= _6;
    end
    assign _1803 = _1799 < _1802;
    assign _1804 = _1784 & _1803;
    assign _1805 = _1804 ? _1799 : _1802;
    assign _1796 = _43[23:12];
    assign _1806 = _1796 < _1805;
    assign _1807 = _1806 ? _1796 : _1805;
    assign _1794 = 8'b00000000;
    assign _1795 = _1779 == _1794;
    assign _1808 = _1795 ? _1805 : _1807;
    assign _1792 = 8'b11111111;
    assign _1791 = _1789[7:0];
    assign _1786 = 2'b10;
    assign _1785 = 2'b01;
    assign _1716 = _1712 == _1715;
    assign _1711 = _1707 & _1710;
    assign _1717 = _1711 & _1716;
    assign _7 = _1717;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1784 <= _1557;
        else
            _1784 <= _7;
    end
    assign _1787 = _1784 ? _1786 : _1785;
    assign _1781 = 7'b0000000;
    assign _1788 = { _1781,
                     _1787 };
    assign _1779 = _43[31:24];
    assign _1780 = { gnd,
                     _1779 };
    assign _1789 = _1780 + _1788;
    assign _1790 = _1789[8:8];
    assign _1793 = _1790 ? _1792 : _1791;
    assign _1816 = { _1793,
                     _1808,
                     _1815 };
    assign _1758 = 32'b00000000000000000000000000000000;
    assign _1770 = _1759[31:8];
    assign _1771 = { _1769,
                     _1770 };
    assign _1772 = _1756 ? _1771 : _1759;
    assign _8 = _1772;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1759 <= _1758;
        else
            _1759 <= _8;
    end
    assign _1817 = _1778 ? _1816 : _1759;
    assign _1819 = f_tw_v ? _1818 : _1817;
    assign _1835 = _1778 | f_host_cov_we;
    assign _1836 = _1835 | f_tw_v;
    assign _1840 = ~ f_tw_v;
    assign _1833 = ~ f_sweeping;
    assign _1828 = ~ f_tw_v;
    assign _1826 = ~ _1710;
    assign _1824 = ~ _1778;
    assign _1823 = _1822 & _431;
    assign _1825 = _1823 & _1824;
    assign _1827 = _1825 & _1826;
    assign _1829 = _1827 & _1828;
    assign f_host_cov_we = _1829 & _1833;
    assign _1838 = ~ f_host_cov_we;
    assign _1837 = ~ _1778;
    assign _1839 = _1837 & _1838;
    assign _1841 = _1839 & _1840;
    assign _12 = _1844;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1866 <= _1794;
        else
            _1866 <= _12;
    end
    assign _13 = _1715;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1862 <= _1794;
        else
            _1862 <= _13;
    end
    assign _1854 = _1850[9:2];
    assign _1855 = _1853 ? _1854 : _1847;
    assign _1856 = _1756 ? _1855 : _1847;
    assign _14 = _1856;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1847 <= _1794;
        else
            _1847 <= _14;
    end
    assign _1857 = _1850[9:2];
    assign _1858 = _1822 ? _1847 : _1857;
    assign _1859 = _1710 ? _1715 : _1858;
    assign _1863 = _1778 ? _1862 : _1859;
    assign _1867 = f_tw_v ? _1866 : _1863;
    assign _1872 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1874 = _1873[127:8];
    assign _1875 = { _1769,
                     _1874 };
    assign _1876 = _1870 ? _1875 : _1873;
    assign _16 = _1876;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1873 <= _1872;
        else
            _1873 <= _16;
    end
    assign _2761 = _392[7:0];
    assign _2759 = 4'b0000;
    assign _2758 = _2681[3:0];
    assign _2760 = _2758 == _2759;
    assign _2762 = _2760 ? _2686 : _2761;
    assign _2756 = _392[15:8];
    assign _2754 = 4'b0001;
    assign _2753 = _2681[3:0];
    assign _2755 = _2753 == _2754;
    assign _2757 = _2755 ? _2686 : _2756;
    assign _2751 = _392[23:16];
    assign _2749 = 4'b0010;
    assign _2748 = _2681[3:0];
    assign _2750 = _2748 == _2749;
    assign _2752 = _2750 ? _2686 : _2751;
    assign _2746 = _392[31:24];
    assign _2744 = 4'b0011;
    assign _2743 = _2681[3:0];
    assign _2745 = _2743 == _2744;
    assign _2747 = _2745 ? _2686 : _2746;
    assign _2741 = _392[39:32];
    assign _2739 = 4'b0100;
    assign _2738 = _2681[3:0];
    assign _2740 = _2738 == _2739;
    assign _2742 = _2740 ? _2686 : _2741;
    assign _2736 = _392[47:40];
    assign _2734 = 4'b0101;
    assign _2733 = _2681[3:0];
    assign _2735 = _2733 == _2734;
    assign _2737 = _2735 ? _2686 : _2736;
    assign _2731 = _392[55:48];
    assign _2729 = 4'b0110;
    assign _2728 = _2681[3:0];
    assign _2730 = _2728 == _2729;
    assign _2732 = _2730 ? _2686 : _2731;
    assign _2726 = _392[63:56];
    assign _2724 = 4'b0111;
    assign _2723 = _2681[3:0];
    assign _2725 = _2723 == _2724;
    assign _2727 = _2725 ? _2686 : _2726;
    assign _2721 = _392[71:64];
    assign _2719 = 4'b1000;
    assign _2718 = _2681[3:0];
    assign _2720 = _2718 == _2719;
    assign _2722 = _2720 ? _2686 : _2721;
    assign _2716 = _392[79:72];
    assign _2714 = 4'b1001;
    assign _2713 = _2681[3:0];
    assign _2715 = _2713 == _2714;
    assign _2717 = _2715 ? _2686 : _2716;
    assign _2711 = _392[87:80];
    assign _2709 = 4'b1010;
    assign _2708 = _2681[3:0];
    assign _2710 = _2708 == _2709;
    assign _2712 = _2710 ? _2686 : _2711;
    assign _2706 = _392[95:88];
    assign _2704 = 4'b1011;
    assign _2703 = _2681[3:0];
    assign _2705 = _2703 == _2704;
    assign _2707 = _2705 ? _2686 : _2706;
    assign _2701 = _392[103:96];
    assign _2699 = 4'b1100;
    assign _2698 = _2681[3:0];
    assign _2700 = _2698 == _2699;
    assign _2702 = _2700 ? _2686 : _2701;
    assign _2696 = _392[111:104];
    assign _2694 = 4'b1101;
    assign _2693 = _2681[3:0];
    assign _2695 = _2693 == _2694;
    assign _2697 = _2695 ? _2686 : _2696;
    assign _2691 = _392[119:112];
    assign _2689 = 4'b1110;
    assign _2688 = _2681[3:0];
    assign _2690 = _2688 == _2689;
    assign _2692 = _2690 ? _2686 : _2691;
    assign _1883 = _1879 ? _1769 : _1882;
    assign _17 = _1883;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1882 <= _1794;
        else
            _1882 <= _17;
    end
    assign _1910 = _1906 ? _1882 : _1909;
    assign _18 = _1910;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1909 <= _1794;
        else
            _1909 <= _18;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2306 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _20 = _2306;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pkt_wd1 <= _1794;
        else
            f_pkt_wd1 <= _20;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2671 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2671;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pkt_wd0 <= _1794;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_2270)
        0:
            _2686 = f_pkt_wd0;
        1:
            _2686 = f_pkt_wd1;
        2:
            _2686 = _1909;
        default:
            _2686 = _1909;
        endcase
    end
    assign _2685 = _392[127:120];
    assign _2683 = 4'b1111;
    assign _2682 = _2681[3:0];
    assign _2684 = _2682 == _2683;
    assign _2687 = _2684 ? _2686 : _2685;
    assign _2763 = { _2687,
                     _2692,
                     _2697,
                     _2702,
                     _2707,
                     _2712,
                     _2717,
                     _2722,
                     _2727,
                     _2732,
                     _2737,
                     _2742,
                     _2747,
                     _2752,
                     _2757,
                     _2762 };
    assign _2764 = f_store_we ? _1873 : _2763;
    assign _2765 = f_store_we | f_rmw_go;
    assign _2819 = f_pkt_g0 | f_pkt_g1;
    assign _2830 = _2819 | f_pkt_gh;
    assign _2766 = f_fetch_rd | f_sweeping;
    assign _2831 = _2766 | _2830;
    assign _2846 = _2831 | _2845;
    assign _2874 = f_pf_n[1:0];
    assign _2873 = f_beat_r[1:0];
    assign _2875 = _603 ? _2874 : _2873;
    assign f_beat = { gnd,
                      _2875 };
    assign _2877 = f_beat[1:0];
    assign _2878 = { _601,
                     _2877 };
    assign _2871 = f_sw_cnt[11:4];
    assign _2853 = _1850[11:4];
    assign _2854 = _2852 ? _2853 : _2849;
    assign _2855 = _1870 ? _2854 : _2849;
    assign _26 = _2855;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2849 <= _1794;
        else
            _2849 <= _26;
    end
    assign _2864 = f_pf_n[1:0];
    assign _2865 = { f_pf_loc,
                     _2864 };
    assign _2863 = _2862[11:4];
    assign _2866 = _2845 ? _2865 : _2863;
    assign _2867 = f_store_we ? _2849 : _2866;
    assign _2872 = f_sweeping ? _2871 : _2867;
    assign _2879 = f_fetch_rd ? _2878 : _2872;
    assign _3013 = _2885 & _3012;
    assign _3014 = ~ _3013;
    assign _3015 = f_poe & _3014;
    assign _3016 = ~ _2885;
    assign _3017 = _3012 & _3016;
    assign _3068 = { _3061,
                     _3064,
                     _3067 };
    assign _3034 = { _3027,
                     _3029,
                     _3030,
                     _3033 };
    assign _3020 = _601[5:4];
    assign _3024 = { _3020,
                     _3023 };
    assign _3019 = _601[3:0];
    assign _3018 = _1703[5:4];
    always @* begin
        case (_3018)
        0:
            _3069 = _3019;
        1:
            _3069 = _3024;
        2:
            _3069 = _3034;
        default:
            _3069 = _3068;
        endcase
    end
    assign _8750 = ~ _134;
    assign _8749 = ~ _135;
    assign _8751 = { _405,
                     _145,
                     _143,
                     _136,
                     _8749,
                     _8750,
                     _133,
                     _132 };
    assign _3130 = _3106 ? _3129 : _3109;
    assign _34 = _3130;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3109 <= _1794;
        else
            _3109 <= _34;
    end
    assign _35 = _3109;
    assign _8744 = _6707 ? _1794 : _35;
    assign _3345 = 5'b11111;
    assign _3346 = _36 == _3345;
    assign _3347 = _3134 & _3346;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3348 <= _1794;
        else
            if (_3347)
                _3348 <= _283;
    end
    assign _3339 = 5'b11110;
    assign _3340 = _36 == _3339;
    assign _3341 = _3134 & _3340;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3342 <= _1794;
        else
            if (_3341)
                _3342 <= _283;
    end
    assign _3333 = 5'b11101;
    assign _3334 = _36 == _3333;
    assign _3335 = _3134 & _3334;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3336 <= _1794;
        else
            if (_3335)
                _3336 <= _283;
    end
    assign _3327 = 5'b11100;
    assign _3328 = _36 == _3327;
    assign _3329 = _3134 & _3328;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3330 <= _1794;
        else
            if (_3329)
                _3330 <= _283;
    end
    assign _3321 = 5'b11011;
    assign _3322 = _36 == _3321;
    assign _3323 = _3134 & _3322;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3324 <= _1794;
        else
            if (_3323)
                _3324 <= _283;
    end
    assign _3315 = 5'b11010;
    assign _3316 = _36 == _3315;
    assign _3317 = _3134 & _3316;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3318 <= _1794;
        else
            if (_3317)
                _3318 <= _283;
    end
    assign _3309 = 5'b11001;
    assign _3310 = _36 == _3309;
    assign _3311 = _3134 & _3310;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3312 <= _1794;
        else
            if (_3311)
                _3312 <= _283;
    end
    assign _3303 = 5'b11000;
    assign _3304 = _36 == _3303;
    assign _3305 = _3134 & _3304;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3306 <= _1794;
        else
            if (_3305)
                _3306 <= _283;
    end
    assign _3297 = 5'b10111;
    assign _3298 = _36 == _3297;
    assign _3299 = _3134 & _3298;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3300 <= _1794;
        else
            if (_3299)
                _3300 <= _283;
    end
    assign _3291 = 5'b10110;
    assign _3292 = _36 == _3291;
    assign _3293 = _3134 & _3292;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3294 <= _1794;
        else
            if (_3293)
                _3294 <= _283;
    end
    assign _3285 = 5'b10101;
    assign _3286 = _36 == _3285;
    assign _3287 = _3134 & _3286;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3288 <= _1794;
        else
            if (_3287)
                _3288 <= _283;
    end
    assign _3279 = 5'b10100;
    assign _3280 = _36 == _3279;
    assign _3281 = _3134 & _3280;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3282 <= _1794;
        else
            if (_3281)
                _3282 <= _283;
    end
    assign _3273 = 5'b10011;
    assign _3274 = _36 == _3273;
    assign _3275 = _3134 & _3274;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3276 <= _1794;
        else
            if (_3275)
                _3276 <= _283;
    end
    assign _3267 = 5'b10010;
    assign _3268 = _36 == _3267;
    assign _3269 = _3134 & _3268;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3270 <= _1794;
        else
            if (_3269)
                _3270 <= _283;
    end
    assign _3261 = 5'b10001;
    assign _3262 = _36 == _3261;
    assign _3263 = _3134 & _3262;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3264 <= _1794;
        else
            if (_3263)
                _3264 <= _283;
    end
    assign _3255 = 5'b10000;
    assign _3256 = _36 == _3255;
    assign _3257 = _3134 & _3256;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3258 <= _1794;
        else
            if (_3257)
                _3258 <= _283;
    end
    assign _3249 = 5'b01111;
    assign _3250 = _36 == _3249;
    assign _3251 = _3134 & _3250;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3252 <= _1794;
        else
            if (_3251)
                _3252 <= _283;
    end
    assign _3243 = 5'b01110;
    assign _3244 = _36 == _3243;
    assign _3245 = _3134 & _3244;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3246 <= _1794;
        else
            if (_3245)
                _3246 <= _283;
    end
    assign _3237 = 5'b01101;
    assign _3238 = _36 == _3237;
    assign _3239 = _3134 & _3238;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3240 <= _1794;
        else
            if (_3239)
                _3240 <= _283;
    end
    assign _3231 = 5'b01100;
    assign _3232 = _36 == _3231;
    assign _3233 = _3134 & _3232;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3234 <= _1794;
        else
            if (_3233)
                _3234 <= _283;
    end
    assign _3225 = 5'b01011;
    assign _3226 = _36 == _3225;
    assign _3227 = _3134 & _3226;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3228 <= _1794;
        else
            if (_3227)
                _3228 <= _283;
    end
    assign _3219 = 5'b01010;
    assign _3220 = _36 == _3219;
    assign _3221 = _3134 & _3220;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3222 <= _1794;
        else
            if (_3221)
                _3222 <= _283;
    end
    assign _3213 = 5'b01001;
    assign _3214 = _36 == _3213;
    assign _3215 = _3134 & _3214;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3216 <= _1794;
        else
            if (_3215)
                _3216 <= _283;
    end
    assign _3207 = 5'b01000;
    assign _3208 = _36 == _3207;
    assign _3209 = _3134 & _3208;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3210 <= _1794;
        else
            if (_3209)
                _3210 <= _283;
    end
    assign _3201 = 5'b00111;
    assign _3202 = _36 == _3201;
    assign _3203 = _3134 & _3202;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3204 <= _1794;
        else
            if (_3203)
                _3204 <= _283;
    end
    assign _3195 = 5'b00110;
    assign _3196 = _36 == _3195;
    assign _3197 = _3134 & _3196;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3198 <= _1794;
        else
            if (_3197)
                _3198 <= _283;
    end
    assign _3189 = 5'b00101;
    assign _3190 = _36 == _3189;
    assign _3191 = _3134 & _3190;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3192 <= _1794;
        else
            if (_3191)
                _3192 <= _283;
    end
    assign _3183 = 5'b00100;
    assign _3184 = _36 == _3183;
    assign _3185 = _3134 & _3184;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3186 <= _1794;
        else
            if (_3185)
                _3186 <= _283;
    end
    assign _3177 = 5'b00011;
    assign _3178 = _36 == _3177;
    assign _3179 = _3134 & _3178;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3180 <= _1794;
        else
            if (_3179)
                _3180 <= _283;
    end
    assign _3171 = 5'b00010;
    assign _3172 = _36 == _3171;
    assign _3173 = _3134 & _3172;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3174 <= _1794;
        else
            if (_3173)
                _3174 <= _283;
    end
    assign _3165 = 5'b00001;
    assign _3166 = _36 == _3165;
    assign _3167 = _3134 & _3166;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3168 <= _1794;
        else
            if (_3167)
                _3168 <= _283;
    end
    assign _3159 = 5'b00000;
    assign _3141 = f_rx_rc[4:0];
    assign _3142 = _3140 + _3141;
    assign _3136 = _36 + _3165;
    assign _3137 = _3134 ? _3136 : _36;
    assign _3143 = _281 ? _3142 : _3137;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3146 <= _3159;
        else
            _3146 <= _3143;
    end
    assign _36 = _3146;
    assign _3160 = _36 == _3159;
    assign _3161 = _3134 & _3160;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3162 <= _1794;
        else
            if (_3161)
                _3162 <= _283;
    end
    assign _3155 = _3140 + _3165;
    assign _3156 = _3153 ? _3155 : _3140;
    assign _37 = _3156;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3140 <= _3159;
        else
            _3140 <= _37;
    end
    always @* begin
        case (_3140)
        0:
            _3349 = _3162;
        1:
            _3349 = _3168;
        2:
            _3349 = _3174;
        3:
            _3349 = _3180;
        4:
            _3349 = _3186;
        5:
            _3349 = _3192;
        6:
            _3349 = _3198;
        7:
            _3349 = _3204;
        8:
            _3349 = _3210;
        9:
            _3349 = _3216;
        10:
            _3349 = _3222;
        11:
            _3349 = _3228;
        12:
            _3349 = _3234;
        13:
            _3349 = _3240;
        14:
            _3349 = _3246;
        15:
            _3349 = _3252;
        16:
            _3349 = _3258;
        17:
            _3349 = _3264;
        18:
            _3349 = _3270;
        19:
            _3349 = _3276;
        20:
            _3349 = _3282;
        21:
            _3349 = _3288;
        22:
            _3349 = _3294;
        23:
            _3349 = _3300;
        24:
            _3349 = _3306;
        25:
            _3349 = _3312;
        26:
            _3349 = _3318;
        27:
            _3349 = _3324;
        28:
            _3349 = _3330;
        29:
            _3349 = _3336;
        30:
            _3349 = _3342;
        default:
            _3349 = _3348;
        endcase
    end
    assign _38 = _3349;
    assign _8741 = _135 ? _1794 : _38;
    assign _8735 = _41[47:40];
    assign _8734 = _41[39:32];
    assign _8733 = _41[31:24];
    assign _8732 = _41[23:16];
    assign _8731 = _41[15:8];
    assign _3415 = 3'b111;
    assign _3416 = _3356 == _3415;
    assign _3417 = _3353 & _3416;
    assign _3414 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3418 <= _3414;
        else
            if (_3417)
                _3418 <= _73;
    end
    assign _3409 = 3'b110;
    assign _3410 = _3356 == _3409;
    assign _3411 = _3353 & _3410;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3412 <= _3414;
        else
            if (_3411)
                _3412 <= _73;
    end
    assign _3403 = 3'b101;
    assign _3404 = _3356 == _3403;
    assign _3405 = _3353 & _3404;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3406 <= _3414;
        else
            if (_3405)
                _3406 <= _73;
    end
    assign _3397 = 3'b100;
    assign _3398 = _3356 == _3397;
    assign _3399 = _3353 & _3398;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3400 <= _3414;
        else
            if (_3399)
                _3400 <= _73;
    end
    assign _3391 = 3'b011;
    assign _3392 = _3356 == _3391;
    assign _3393 = _3353 & _3392;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3394 <= _3414;
        else
            if (_3393)
                _3394 <= _73;
    end
    assign _3385 = 3'b010;
    assign _3386 = _3356 == _3385;
    assign _3387 = _3353 & _3386;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3388 <= _3414;
        else
            if (_3387)
                _3388 <= _73;
    end
    assign _3379 = 3'b001;
    assign _3380 = _3356 == _3379;
    assign _3381 = _3353 & _3380;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3382 <= _3414;
        else
            if (_3381)
                _3382 <= _73;
    end
    assign _3358 = _3356 + _3379;
    assign _3359 = _3353 ? _3358 : _3356;
    assign _39 = _3359;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3356 <= _1565;
        else
            _3356 <= _39;
    end
    assign _3374 = _3356 == _1565;
    assign _3375 = _3353 & _3374;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3376 <= _3414;
        else
            if (_3375)
                _3376 <= _73;
    end
    assign _3369 = _3367 + _3379;
    assign _3370 = _3364 ? _3369 : _3367;
    assign _40 = _3370;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3367 <= _1565;
        else
            _3367 <= _40;
    end
    always @* begin
        case (_3367)
        0:
            _3419 = _3376;
        1:
            _3419 = _3382;
        2:
            _3419 = _3388;
        3:
            _3419 = _3394;
        4:
            _3419 = _3400;
        5:
            _3419 = _3406;
        6:
            _3419 = _3412;
        default:
            _3419 = _3418;
        endcase
    end
    assign _41 = _3419;
    assign _8730 = _41[7:0];
    assign _8729 = _1850[2:0];
    always @* begin
        case (_8729)
        0:
            _8736 = _8730;
        1:
            _8736 = _8731;
        2:
            _8736 = _8732;
        3:
            _8736 = _8733;
        4:
            _8736 = _8734;
        default:
            _8736 = _8735;
        endcase
    end
    assign _8738 = _134 ? _1794 : _8736;
    assign _8727 = _44[31:24];
    assign _8726 = _44[23:16];
    assign _8725 = _44[15:8];
    assign _43 = ram_cov_rdata;
    assign _3420 = ~ f_sweeping;
    assign _3421 = _431 & _3420;
    assign _3423 = _3421 ? _43 : _1758;
    assign _44 = _3423;
    assign _8724 = _44[7:0];
    assign _8723 = _1850[1:0];
    always @* begin
        case (_8723)
        0:
            _8728 = _8724;
        1:
            _8728 = _8725;
        2:
            _8728 = _8726;
        default:
            _8728 = _8727;
        endcase
    end
    assign _8716 = 6'b000000;
    assign _3450 = 1'b1;
    assign _3451 = _467 ? _3450 : _3449;
    assign _3452 = _474 ? _3451 : _3449;
    assign _3454 = _3446 ? _1557 : _3452;
    assign _45 = _3454;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3449 <= _1557;
        else
            _3449 <= _45;
    end
    assign _46 = _3449;
    assign _47 = _467;
    assign _8717 = { _47,
                     _46,
                     _8716 };
    assign _3714 = f_poe == _1794;
    assign _3715 = ~ _3714;
    assign _3712 = _1065 == _1785;
    assign _3716 = _3712 & _3715;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3706 <= _1794;
        else
            _3706 <= _2885;
    end
    assign _3697 = _2885 & _53;
    assign _3698 = ~ _3697;
    assign _3484 = _617[23:16];
    assign _3483 = _577[23:16];
    assign _3485 = _603 ? _3484 : _3483;
    assign _3481 = _1136[86:79];
    assign _3480 = _1130[86:79];
    assign _3479 = _1124[86:79];
    assign _3478 = _496[86:79];
    always @* begin
        case (f_winner)
        0:
            _3482 = _3478;
        1:
            _3482 = _3479;
        2:
            _3482 = _3480;
        default:
            _3482 = _3481;
        endcase
    end
    assign _3486 = f_entry_now ? _3485 : _3482;
    assign _3487 = _3486 & f_a_mask;
    assign _3476 = ~ f_a_mask;
    assign _3477 = f_poe & _3476;
    assign _3488 = _3477 | _3487;
    assign _3538 = _3488 | _3537;
    assign _3539 = _3466 ? _3538 : f_poe;
    assign _3541 = _3457 ? _1794 : _3539;
    assign _3543 = _3446 ? _1794 : _3541;
    assign _48 = _3543;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_poe <= _1794;
        else
            f_poe <= _48;
    end
    assign _3699 = f_poe & _3698;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3702 <= _1794;
        else
            _3702 <= _3699;
    end
    assign _3692 = ~ _2885;
    always @* begin
        case (_3001)
        0:
            _3010 = f_lane0_ck;
        1:
            _3010 = f_lane1_ck;
        default:
            _3010 = _3002;
        endcase
    end
    assign _3008 = f_lane1_out & _3002;
    assign _3007 = ~ f_lane1_out;
    assign _3005 = ~ f_lane0_out;
    assign _3006 = _3005 & _3002;
    assign _3004 = f_lane0_out & _3002;
    assign _3003 = ~ f_lane0_out;
    assign _3002 = f_pout[0:0];
    assign _3001 = _2899[2:0];
    always @* begin
        case (_3001)
        0:
            _3009 = _3002;
        1:
            _3009 = f_lane0_out;
        2:
            _3009 = _3003;
        3:
            _3009 = _3004;
        4:
            _3009 = _3006;
        5:
            _3009 = f_lane1_out;
        6:
            _3009 = _3007;
        default:
            _3009 = _3008;
        endcase
    end
    assign _3000 = _2888[0:0];
    assign _3011 = _3000 ? _3010 : _3009;
    always @* begin
        case (_2989)
        0:
            _2998 = f_lane0_ck;
        1:
            _2998 = f_lane1_ck;
        default:
            _2998 = _2990;
        endcase
    end
    assign _2996 = f_lane1_out & _2990;
    assign _2995 = ~ f_lane1_out;
    assign _2993 = ~ f_lane0_out;
    assign _2994 = _2993 & _2990;
    assign _2992 = f_lane0_out & _2990;
    assign _2991 = ~ f_lane0_out;
    assign _2990 = f_pout[1:1];
    assign _2989 = _2899[5:3];
    always @* begin
        case (_2989)
        0:
            _2997 = _2990;
        1:
            _2997 = f_lane0_out;
        2:
            _2997 = _2991;
        3:
            _2997 = _2992;
        4:
            _2997 = _2994;
        5:
            _2997 = f_lane1_out;
        6:
            _2997 = _2995;
        default:
            _2997 = _2996;
        endcase
    end
    assign _2988 = _2888[1:1];
    assign _2999 = _2988 ? _2998 : _2997;
    always @* begin
        case (_2977)
        0:
            _2986 = f_lane0_ck;
        1:
            _2986 = f_lane1_ck;
        default:
            _2986 = _2978;
        endcase
    end
    assign _2984 = f_lane1_out & _2978;
    assign _2983 = ~ f_lane1_out;
    assign _2981 = ~ f_lane0_out;
    assign _2982 = _2981 & _2978;
    assign _2980 = f_lane0_out & _2978;
    assign _2979 = ~ f_lane0_out;
    assign _2978 = f_pout[2:2];
    assign _2977 = _2899[8:6];
    always @* begin
        case (_2977)
        0:
            _2985 = _2978;
        1:
            _2985 = f_lane0_out;
        2:
            _2985 = _2979;
        3:
            _2985 = _2980;
        4:
            _2985 = _2982;
        5:
            _2985 = f_lane1_out;
        6:
            _2985 = _2983;
        default:
            _2985 = _2984;
        endcase
    end
    assign _2976 = _2888[2:2];
    assign _2987 = _2976 ? _2986 : _2985;
    always @* begin
        case (_2965)
        0:
            _2974 = f_lane0_ck;
        1:
            _2974 = f_lane1_ck;
        default:
            _2974 = _2966;
        endcase
    end
    assign _2972 = f_lane1_out & _2966;
    assign _2971 = ~ f_lane1_out;
    assign _2969 = ~ f_lane0_out;
    assign _2970 = _2969 & _2966;
    assign _2968 = f_lane0_out & _2966;
    assign _2967 = ~ f_lane0_out;
    assign _2966 = f_pout[3:3];
    assign _2965 = _2899[11:9];
    always @* begin
        case (_2965)
        0:
            _2973 = _2966;
        1:
            _2973 = f_lane0_out;
        2:
            _2973 = _2967;
        3:
            _2973 = _2968;
        4:
            _2973 = _2970;
        5:
            _2973 = f_lane1_out;
        6:
            _2973 = _2971;
        default:
            _2973 = _2972;
        endcase
    end
    assign _2964 = _2888[3:3];
    assign _2975 = _2964 ? _2974 : _2973;
    always @* begin
        case (_2953)
        0:
            _2962 = f_lane0_ck;
        1:
            _2962 = f_lane1_ck;
        default:
            _2962 = _2954;
        endcase
    end
    assign _2960 = f_lane1_out & _2954;
    assign _2959 = ~ f_lane1_out;
    assign _2957 = ~ f_lane0_out;
    assign _2958 = _2957 & _2954;
    assign _2956 = f_lane0_out & _2954;
    assign _2955 = ~ f_lane0_out;
    assign _2954 = f_pout[4:4];
    assign _2953 = _2899[14:12];
    always @* begin
        case (_2953)
        0:
            _2961 = _2954;
        1:
            _2961 = f_lane0_out;
        2:
            _2961 = _2955;
        3:
            _2961 = _2956;
        4:
            _2961 = _2958;
        5:
            _2961 = f_lane1_out;
        6:
            _2961 = _2959;
        default:
            _2961 = _2960;
        endcase
    end
    assign _2952 = _2888[4:4];
    assign _2963 = _2952 ? _2962 : _2961;
    always @* begin
        case (_2941)
        0:
            _2950 = f_lane0_ck;
        1:
            _2950 = f_lane1_ck;
        default:
            _2950 = _2942;
        endcase
    end
    assign _2948 = f_lane1_out & _2942;
    assign _2947 = ~ f_lane1_out;
    assign _2945 = ~ f_lane0_out;
    assign _2946 = _2945 & _2942;
    assign _2944 = f_lane0_out & _2942;
    assign _2943 = ~ f_lane0_out;
    assign _2942 = f_pout[5:5];
    assign _2941 = _2899[17:15];
    always @* begin
        case (_2941)
        0:
            _2949 = _2942;
        1:
            _2949 = f_lane0_out;
        2:
            _2949 = _2943;
        3:
            _2949 = _2944;
        4:
            _2949 = _2946;
        5:
            _2949 = f_lane1_out;
        6:
            _2949 = _2947;
        default:
            _2949 = _2948;
        endcase
    end
    assign _2940 = _2888[5:5];
    assign _2951 = _2940 ? _2950 : _2949;
    always @* begin
        case (_2929)
        0:
            _2938 = f_lane0_ck;
        1:
            _2938 = f_lane1_ck;
        default:
            _2938 = _2930;
        endcase
    end
    assign _2936 = f_lane1_out & _2930;
    assign _2935 = ~ f_lane1_out;
    assign _2933 = ~ f_lane0_out;
    assign _2934 = _2933 & _2930;
    assign _2932 = f_lane0_out & _2930;
    assign _2931 = ~ f_lane0_out;
    assign _2930 = f_pout[6:6];
    assign _2929 = _2899[20:18];
    always @* begin
        case (_2929)
        0:
            _2937 = _2930;
        1:
            _2937 = f_lane0_out;
        2:
            _2937 = _2931;
        3:
            _2937 = _2932;
        4:
            _2937 = _2934;
        5:
            _2937 = f_lane1_out;
        6:
            _2937 = _2935;
        default:
            _2937 = _2936;
        endcase
    end
    assign _2928 = _2888[6:6];
    assign _2939 = _2928 ? _2938 : _2937;
    assign _3583 = _2221 & _3580;
    assign _3580 = _1924[2:2];
    assign _3581 = ~ _3580;
    assign _3582 = f_strobe1 ? _3581 : _2924;
    assign _3584 = _3571 ? _3583 : _3582;
    assign _3586 = _3565 ? _1557 : _3584;
    assign _49 = _3586;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2924 <= _1557;
        else
            _2924 <= _49;
    end
    assign _2921 = _1924[1:1];
    assign f_lane1_ck = _2921 ^ _2924;
    assign _3626 = _2611 & _3623;
    assign _3623 = _2320[2:2];
    assign _3624 = ~ _3623;
    assign _3625 = f_strobe0 ? _3624 : _2919;
    assign _3627 = _3614 ? _3626 : _3625;
    assign _3629 = _3608 ? _1557 : _3627;
    assign _50 = _3629;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2919 <= _1557;
        else
            _2919 <= _50;
    end
    assign _2916 = _2320[1:1];
    assign f_lane0_ck = _2916 ^ _2919;
    always @* begin
        case (_2900)
        0:
            _2926 = f_lane0_ck;
        1:
            _2926 = f_lane1_ck;
        default:
            _2926 = _2904;
        endcase
    end
    assign _2914 = f_lane1_out & _2904;
    assign _2913 = ~ f_lane1_out;
    assign _2909 = ~ f_lane0_out;
    assign _2910 = _2909 & _2904;
    assign _2908 = f_lane0_out & _2904;
    assign _2907 = ~ f_lane0_out;
    assign _3656 = _3655[3:0];
    assign _3658 = { _3656,
                     _2759 };
    assign _3653 = 2'b00;
    assign _3652 = _3651[5:0];
    assign _3654 = { _3652,
                     _3653 };
    assign _3648 = f_tx_sr[6:0];
    assign _3650 = { _3648,
                     _1557 };
    assign _3647 = f_w_tx_pin[0:0];
    assign _3651 = _3647 ? _3650 : f_tx_sr;
    assign _3646 = f_w_tx_pin[1:1];
    assign _3655 = _3646 ? _3654 : _3651;
    assign _3645 = f_w_tx_pin[2:2];
    assign _3659 = _3645 ? _3658 : _3655;
    assign _3660 = _3659 & _3537;
    assign _3533 = _3532[3:0];
    assign _3535 = { _3533,
                     _2759 };
    assign _3529 = _3528[5:0];
    assign _3531 = { _3529,
                     _3653 };
    assign _3525 = _3524[6:0];
    assign _3527 = { _3525,
                     _1557 };
    assign _3522 = 8'b00001111;
    assign _3521 = 8'b00000011;
    assign _3520 = 8'b00000001;
    always @* begin
        case (_3519)
        0:
            _3524 = _3520;
        1:
            _3524 = _3521;
        2:
            _3524 = _3522;
        default:
            _3524 = _1792;
        endcase
    end
    assign _3504 = f_w_tx_pin[0:0];
    assign _3528 = _3504 ? _3527 : _3524;
    assign _3503 = f_w_tx_pin[1:1];
    assign _3532 = _3503 ? _3531 : _3528;
    assign _3502 = f_w_tx_pin[2:2];
    assign _3536 = _3502 ? _3535 : _3532;
    assign _3489 = ~ f_entry_now;
    assign f_a_tx_en = _3489 & _3494;
    assign _3537 = f_a_tx_en ? _3536 : _1794;
    assign _3643 = ~ _3537;
    assign _3638 = _617[15:8];
    assign _3637 = _577[15:8];
    assign _3639 = _603 ? _3638 : _3637;
    assign _3635 = _1136[78:71];
    assign _3634 = _1130[78:71];
    assign _3633 = _1124[78:71];
    assign _3632 = _496[78:71];
    always @* begin
        case (f_winner)
        0:
            _3636 = _3632;
        1:
            _3636 = _3633;
        2:
            _3636 = _3634;
        default:
            _3636 = _3635;
        endcase
    end
    assign _3640 = f_entry_now ? _3639 : _3636;
    assign _3641 = _3640 & f_a_mask;
    assign _3473 = _617[7:0];
    assign _3472 = _577[7:0];
    assign _3474 = _603 ? _3473 : _3472;
    assign _3470 = _1136[70:63];
    assign _3469 = _1130[70:63];
    assign _3468 = _1124[70:63];
    assign _3467 = _496[70:63];
    always @* begin
        case (f_winner)
        0:
            _3471 = _3467;
        1:
            _3471 = _3468;
        2:
            _3471 = _3469;
        default:
            _3471 = _3470;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3474 : _3471;
    assign _3630 = ~ f_a_mask;
    assign _3631 = f_pout & _3630;
    assign _3642 = _3631 | _3641;
    assign _3644 = _3642 & _3643;
    assign _3661 = _3644 | _3660;
    assign _3464 = _1065 == _3653;
    assign f_drive = _3464 | _1067;
    assign _3466 = f_act_en & f_drive;
    assign _3662 = _3466 ? _3661 : f_pout;
    assign _3664 = _3446 ? _1794 : _3662;
    assign _51 = _3664;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pout <= _1794;
        else
            f_pout <= _51;
    end
    assign _2904 = f_pout[7:7];
    assign _2899 = { _2892,
                     _2895,
                     _2898 };
    assign _2900 = _2899[23:21];
    always @* begin
        case (_2900)
        0:
            _2915 = _2904;
        1:
            _2915 = f_lane0_out;
        2:
            _2915 = _2907;
        3:
            _2915 = _2908;
        4:
            _2915 = _2910;
        5:
            _2915 = f_lane1_out;
        6:
            _2915 = _2913;
        default:
            _2915 = _2914;
        endcase
    end
    assign _3669 = 6'b111110;
    assign _3668 = _1850[5:0];
    assign _3670 = _3668 == _3669;
    assign _3666 = _1753 == _1565;
    assign _3667 = _1752 & _3666;
    assign _3671 = _3667 & _3670;
    assign _3672 = _3671 ? _1769 : _2888;
    assign _52 = _3672;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2888 <= _1794;
        else
            _2888 <= _52;
    end
    assign _2889 = _2888[7:7];
    assign _2927 = _2889 ? _2926 : _2915;
    assign _3012 = { _2927,
                     _2939,
                     _2951,
                     _2963,
                     _2975,
                     _2987,
                     _2999,
                     _3011 };
    assign _53 = _3012;
    assign _3693 = _53 & _3692;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3696 <= _1794;
        else
            _3696 <= _3693;
    end
    assign _3703 = _3696 & _3702;
    assign _3707 = _3703 & _3706;
    assign _3709 = _3707 == _1794;
    assign _3710 = ~ _3709;
    assign _3689 = _3397 < f_beat_r;
    assign _3690 = f_in_fetch & _3689;
    assign _3686 = 2'b11;
    assign _3687 = _429 == _3686;
    assign _3691 = _3687 | _3690;
    assign _3683 = f_rx_used < f_rx_rc;
    assign _3681 = 6'b100000;
    assign _3682 = _3681 < f_rx_used;
    assign _3684 = _3682 | _3683;
    assign _3680 = _3681 < _314;
    assign _3685 = _3680 | _3684;
    assign f_trip_now = { _3685,
                          _3691,
                          _3710,
                          _3716 };
    assign _3718 = _3678 | f_trip_now;
    assign _3720 = _3675 ? _2759 : _3718;
    assign _54 = _3720;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3678 <= _2759;
        else
            _3678 <= _54;
    end
    assign _55 = _3678;
    assign _8715 = { _2759,
                     _55 };
    assign _8713 = _75[31:24];
    assign _8712 = _75[23:16];
    assign _8711 = _75[15:8];
    assign _4368 = 32'b00000000010000000000000000000111;
    assign _4366 = _4362[31:31];
    assign _4369 = _4366 ? _4368 : _1758;
    assign _4358 = _4354[31:31];
    assign _4361 = _4358 ? _4368 : _1758;
    assign _4350 = _4346[31:31];
    assign _4353 = _4350 ? _4368 : _1758;
    assign _4342 = _4338[31:31];
    assign _4345 = _4342 ? _4368 : _1758;
    assign _4334 = _4330[31:31];
    assign _4337 = _4334 ? _4368 : _1758;
    assign _4326 = _4322[31:31];
    assign _4329 = _4326 ? _4368 : _1758;
    assign _4318 = _4314[31:31];
    assign _4321 = _4318 ? _4368 : _1758;
    assign _4310 = _4306[31:31];
    assign _4313 = _4310 ? _4368 : _1758;
    assign _4302 = _4298[31:31];
    assign _4305 = _4302 ? _4368 : _1758;
    assign _4294 = _4290[31:31];
    assign _4297 = _4294 ? _4368 : _1758;
    assign _4286 = _4282[31:31];
    assign _4289 = _4286 ? _4368 : _1758;
    assign _4278 = _4274[31:31];
    assign _4281 = _4278 ? _4368 : _1758;
    assign _4270 = _4266[31:31];
    assign _4273 = _4270 ? _4368 : _1758;
    assign _4262 = _4258[31:31];
    assign _4265 = _4262 ? _4368 : _1758;
    assign _4254 = _4250[31:31];
    assign _4257 = _4254 ? _4368 : _1758;
    assign _4246 = _4242[31:31];
    assign _4249 = _4246 ? _4368 : _1758;
    assign _4238 = _4234[31:31];
    assign _4241 = _4238 ? _4368 : _1758;
    assign _4230 = _4226[31:31];
    assign _4233 = _4230 ? _4368 : _1758;
    assign _4222 = _4218[31:31];
    assign _4225 = _4222 ? _4368 : _1758;
    assign _4214 = _4210[31:31];
    assign _4217 = _4214 ? _4368 : _1758;
    assign _4206 = _73[7:0];
    assign _4189 = _4079 - _4184;
    assign _3728 = 29'b00000000000000000000000000000;
    assign _3730 = 29'b00000000000000000000000000001;
    assign _3731 = ts_hi_m1_n - _3730;
    assign _3724 = ts_reg[2:0];
    assign _3726 = _3724 == _3415;
    assign _3732 = _3726 ? _3731 : ts_hi_m1_n;
    assign _56 = _3732;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            ts_hi_m1_n <= _3728;
        else
            ts_hi_m1_n <= _56;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4186 = ts_reg[31:3];
    assign _3750 = _3737 + _3379;
    assign _3746 = _3737 == _3415;
    assign _3747 = ~ _3746;
    assign _3744 = _1113[0:0];
    assign _3748 = _3744 & _3747;
    assign _3751 = _3748 ? _3750 : _3737;
    assign _3741 = _1113[0:0];
    assign _3742 = ~ _3741;
    assign _3739 = f_changed[0:0];
    assign _3738 = f_chg_now[0:0];
    assign _3740 = _3738 & _3739;
    assign _3743 = _3740 & _3742;
    assign _3753 = _3743 ? _3379 : _3751;
    assign _3734 = _429 == _1785;
    assign _3754 = _3734 ? _3753 : _3737;
    assign _57 = _3754;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3737 <= _1565;
        else
            _3737 <= _57;
    end
    assign _4177 = _1113[0:0];
    assign _4179 = _4177 ? _3737 : _1565;
    assign _3771 = _3758 + _3379;
    assign _3767 = _3758 == _3415;
    assign _3768 = ~ _3767;
    assign _3765 = _1113[1:1];
    assign _3769 = _3765 & _3768;
    assign _3772 = _3769 ? _3771 : _3758;
    assign _3762 = _1113[1:1];
    assign _3763 = ~ _3762;
    assign _3760 = f_changed[1:1];
    assign _3759 = f_chg_now[1:1];
    assign _3761 = _3759 & _3760;
    assign _3764 = _3761 & _3763;
    assign _3774 = _3764 ? _3379 : _3772;
    assign _3755 = _429 == _1785;
    assign _3775 = _3755 ? _3774 : _3758;
    assign _58 = _3775;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3758 <= _1565;
        else
            _3758 <= _58;
    end
    assign _4174 = _1113[1:1];
    assign _4176 = _4174 ? _3758 : _1565;
    assign _4180 = _4136 ? _4179 : _4176;
    assign _3792 = _3779 + _3379;
    assign _3788 = _3779 == _3415;
    assign _3789 = ~ _3788;
    assign _3786 = _1113[2:2];
    assign _3790 = _3786 & _3789;
    assign _3793 = _3790 ? _3792 : _3779;
    assign _3783 = _1113[2:2];
    assign _3784 = ~ _3783;
    assign _3781 = f_changed[2:2];
    assign _3780 = f_chg_now[2:2];
    assign _3782 = _3780 & _3781;
    assign _3785 = _3782 & _3784;
    assign _3795 = _3785 ? _3379 : _3793;
    assign _3776 = _429 == _1785;
    assign _3796 = _3776 ? _3795 : _3779;
    assign _59 = _3796;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3779 <= _1565;
        else
            _3779 <= _59;
    end
    assign _4170 = _1113[2:2];
    assign _4172 = _4170 ? _3779 : _1565;
    assign _3813 = _3800 + _3379;
    assign _3809 = _3800 == _3415;
    assign _3810 = ~ _3809;
    assign _3807 = _1113[3:3];
    assign _3811 = _3807 & _3810;
    assign _3814 = _3811 ? _3813 : _3800;
    assign _3804 = _1113[3:3];
    assign _3805 = ~ _3804;
    assign _3802 = f_changed[3:3];
    assign _3801 = f_chg_now[3:3];
    assign _3803 = _3801 & _3802;
    assign _3806 = _3803 & _3805;
    assign _3816 = _3806 ? _3379 : _3814;
    assign _3797 = _429 == _1785;
    assign _3817 = _3797 ? _3816 : _3800;
    assign _60 = _3817;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3800 <= _1565;
        else
            _3800 <= _60;
    end
    assign _4167 = _1113[3:3];
    assign _4169 = _4167 ? _3800 : _1565;
    assign _4173 = _4139 ? _4172 : _4169;
    assign _4181 = _4138 ? _4180 : _4173;
    assign _3834 = _3821 + _3379;
    assign _3830 = _3821 == _3415;
    assign _3831 = ~ _3830;
    assign _3828 = _1113[4:4];
    assign _3832 = _3828 & _3831;
    assign _3835 = _3832 ? _3834 : _3821;
    assign _3825 = _1113[4:4];
    assign _3826 = ~ _3825;
    assign _3823 = f_changed[4:4];
    assign _3822 = f_chg_now[4:4];
    assign _3824 = _3822 & _3823;
    assign _3827 = _3824 & _3826;
    assign _3837 = _3827 ? _3379 : _3835;
    assign _3818 = _429 == _1785;
    assign _3838 = _3818 ? _3837 : _3821;
    assign _61 = _3838;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3821 <= _1565;
        else
            _3821 <= _61;
    end
    assign _4162 = _1113[4:4];
    assign _4164 = _4162 ? _3821 : _1565;
    assign _3855 = _3842 + _3379;
    assign _3851 = _3842 == _3415;
    assign _3852 = ~ _3851;
    assign _3849 = _1113[5:5];
    assign _3853 = _3849 & _3852;
    assign _3856 = _3853 ? _3855 : _3842;
    assign _3846 = _1113[5:5];
    assign _3847 = ~ _3846;
    assign _3844 = f_changed[5:5];
    assign _3843 = f_chg_now[5:5];
    assign _3845 = _3843 & _3844;
    assign _3848 = _3845 & _3847;
    assign _3858 = _3848 ? _3379 : _3856;
    assign _3839 = _429 == _1785;
    assign _3859 = _3839 ? _3858 : _3842;
    assign _62 = _3859;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3842 <= _1565;
        else
            _3842 <= _62;
    end
    assign _4159 = _1113[5:5];
    assign _4161 = _4159 ? _3842 : _1565;
    assign _4165 = _4143 ? _4164 : _4161;
    assign _3876 = _3863 + _3379;
    assign _3872 = _3863 == _3415;
    assign _3873 = ~ _3872;
    assign _3870 = _1113[6:6];
    assign _3874 = _3870 & _3873;
    assign _3877 = _3874 ? _3876 : _3863;
    assign _3867 = _1113[6:6];
    assign _3868 = ~ _3867;
    assign _3865 = f_changed[6:6];
    assign _3864 = f_chg_now[6:6];
    assign _3866 = _3864 & _3865;
    assign _3869 = _3866 & _3868;
    assign _3879 = _3869 ? _3379 : _3877;
    assign _3860 = _429 == _1785;
    assign _3880 = _3860 ? _3879 : _3863;
    assign _63 = _3880;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3863 <= _1565;
        else
            _3863 <= _63;
    end
    assign _4155 = _1113[6:6];
    assign _4157 = _4155 ? _3863 : _1565;
    assign _3897 = _3884 + _3379;
    assign _3893 = _3884 == _3415;
    assign _3894 = ~ _3893;
    assign _3891 = _1113[7:7];
    assign _3895 = _3891 & _3894;
    assign _3898 = _3895 ? _3897 : _3884;
    assign _3888 = _1113[7:7];
    assign _3889 = ~ _3888;
    assign _3886 = f_changed[7:7];
    assign _3885 = f_chg_now[7:7];
    assign _3887 = _3885 & _3886;
    assign _3890 = _3887 & _3889;
    assign _3900 = _3890 ? _3379 : _3898;
    assign _3881 = _429 == _1785;
    assign _3901 = _3881 ? _3900 : _3884;
    assign _64 = _3901;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3884 <= _1565;
        else
            _3884 <= _64;
    end
    assign _4152 = _1113[7:7];
    assign _4154 = _4152 ? _3884 : _1565;
    assign _4158 = _4146 ? _4157 : _4154;
    assign _4166 = _4145 ? _4165 : _4158;
    assign _4182 = _4142 ? _4181 : _4166;
    assign _4147 = _1142[7:7];
    assign _4146 = _1142[6:6];
    assign _4148 = _4146 | _4147;
    assign _4144 = _1142[5:5];
    assign _4143 = _1142[4:4];
    assign _4145 = _4143 | _4144;
    assign _4149 = _4145 | _4148;
    assign _4140 = _1142[3:3];
    assign _4139 = _1142[2:2];
    assign _4141 = _4139 | _4140;
    assign _4137 = _1142[1:1];
    assign _4136 = _1142[0:0];
    assign _4138 = _4136 | _4137;
    assign _4142 = _4138 | _4141;
    assign _4150 = _4142 | _4149;
    assign _4183 = _4150 ? _4182 : _1565;
    assign _3920 = _3907 + _3379;
    assign _3916 = _3907 == _3415;
    assign _3917 = ~ _3916;
    assign _3914 = f_changed[0:0];
    assign _3918 = _3914 & _3917;
    assign _3921 = _3918 ? _3920 : _3907;
    assign _3911 = f_changed[0:0];
    assign _3912 = ~ _3911;
    assign _3910 = f_chg_now[0:0];
    assign _3913 = _3910 & _3912;
    assign _3923 = _3913 ? _3379 : _3921;
    assign _3904 = _429 == _1786;
    assign _3909 = _3904 ? _1565 : _3907;
    assign _3902 = _429 == _1785;
    assign _3924 = _3902 ? _3923 : _3909;
    assign _65 = _3924;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3907 <= _1565;
        else
            _3907 <= _65;
    end
    assign _4125 = f_watch[0:0];
    assign _4124 = f_changed[0:0];
    assign _4126 = _4124 & _4125;
    assign _4128 = _4126 ? _3907 : _1565;
    assign _3942 = _3929 + _3379;
    assign _3938 = _3929 == _3415;
    assign _3939 = ~ _3938;
    assign _3936 = f_changed[1:1];
    assign _3940 = _3936 & _3939;
    assign _3943 = _3940 ? _3942 : _3929;
    assign _3933 = f_changed[1:1];
    assign _3934 = ~ _3933;
    assign _3932 = f_chg_now[1:1];
    assign _3935 = _3932 & _3934;
    assign _3945 = _3935 ? _3379 : _3943;
    assign _3926 = _429 == _1786;
    assign _3931 = _3926 ? _1565 : _3929;
    assign _3925 = _429 == _1785;
    assign _3946 = _3925 ? _3945 : _3931;
    assign _66 = _3946;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3929 <= _1565;
        else
            _3929 <= _66;
    end
    assign _4120 = f_watch[1:1];
    assign _4119 = f_changed[1:1];
    assign _4121 = _4119 & _4120;
    assign _4123 = _4121 ? _3929 : _1565;
    assign _4129 = _4123 < _4128;
    assign _4130 = _4129 ? _4128 : _4123;
    assign _3964 = _3951 + _3379;
    assign _3960 = _3951 == _3415;
    assign _3961 = ~ _3960;
    assign _3958 = f_changed[2:2];
    assign _3962 = _3958 & _3961;
    assign _3965 = _3962 ? _3964 : _3951;
    assign _3955 = f_changed[2:2];
    assign _3956 = ~ _3955;
    assign _3954 = f_chg_now[2:2];
    assign _3957 = _3954 & _3956;
    assign _3967 = _3957 ? _3379 : _3965;
    assign _3948 = _429 == _1786;
    assign _3953 = _3948 ? _1565 : _3951;
    assign _3947 = _429 == _1785;
    assign _3968 = _3947 ? _3967 : _3953;
    assign _67 = _3968;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3951 <= _1565;
        else
            _3951 <= _67;
    end
    assign _4113 = f_watch[2:2];
    assign _4112 = f_changed[2:2];
    assign _4114 = _4112 & _4113;
    assign _4116 = _4114 ? _3951 : _1565;
    assign _3986 = _3973 + _3379;
    assign _3982 = _3973 == _3415;
    assign _3983 = ~ _3982;
    assign _3980 = f_changed[3:3];
    assign _3984 = _3980 & _3983;
    assign _3987 = _3984 ? _3986 : _3973;
    assign _3977 = f_changed[3:3];
    assign _3978 = ~ _3977;
    assign _3976 = f_chg_now[3:3];
    assign _3979 = _3976 & _3978;
    assign _3989 = _3979 ? _3379 : _3987;
    assign _3970 = _429 == _1786;
    assign _3975 = _3970 ? _1565 : _3973;
    assign _3969 = _429 == _1785;
    assign _3990 = _3969 ? _3989 : _3975;
    assign _68 = _3990;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3973 <= _1565;
        else
            _3973 <= _68;
    end
    assign _4108 = f_watch[3:3];
    assign _4107 = f_changed[3:3];
    assign _4109 = _4107 & _4108;
    assign _4111 = _4109 ? _3973 : _1565;
    assign _4117 = _4111 < _4116;
    assign _4118 = _4117 ? _4116 : _4111;
    assign _4131 = _4118 < _4130;
    assign _4132 = _4131 ? _4130 : _4118;
    assign _4008 = _3995 + _3379;
    assign _4004 = _3995 == _3415;
    assign _4005 = ~ _4004;
    assign _4002 = f_changed[4:4];
    assign _4006 = _4002 & _4005;
    assign _4009 = _4006 ? _4008 : _3995;
    assign _3999 = f_changed[4:4];
    assign _4000 = ~ _3999;
    assign _3998 = f_chg_now[4:4];
    assign _4001 = _3998 & _4000;
    assign _4011 = _4001 ? _3379 : _4009;
    assign _3992 = _429 == _1786;
    assign _3997 = _3992 ? _1565 : _3995;
    assign _3991 = _429 == _1785;
    assign _4012 = _3991 ? _4011 : _3997;
    assign _69 = _4012;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3995 <= _1565;
        else
            _3995 <= _69;
    end
    assign _4099 = f_watch[4:4];
    assign _4098 = f_changed[4:4];
    assign _4100 = _4098 & _4099;
    assign _4102 = _4100 ? _3995 : _1565;
    assign _4030 = _4017 + _3379;
    assign _4026 = _4017 == _3415;
    assign _4027 = ~ _4026;
    assign _4024 = f_changed[5:5];
    assign _4028 = _4024 & _4027;
    assign _4031 = _4028 ? _4030 : _4017;
    assign _4021 = f_changed[5:5];
    assign _4022 = ~ _4021;
    assign _4020 = f_chg_now[5:5];
    assign _4023 = _4020 & _4022;
    assign _4033 = _4023 ? _3379 : _4031;
    assign _4014 = _429 == _1786;
    assign _4019 = _4014 ? _1565 : _4017;
    assign _4013 = _429 == _1785;
    assign _4034 = _4013 ? _4033 : _4019;
    assign _70 = _4034;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4017 <= _1565;
        else
            _4017 <= _70;
    end
    assign _4094 = f_watch[5:5];
    assign _4093 = f_changed[5:5];
    assign _4095 = _4093 & _4094;
    assign _4097 = _4095 ? _4017 : _1565;
    assign _4103 = _4097 < _4102;
    assign _4104 = _4103 ? _4102 : _4097;
    assign _4052 = _4039 + _3379;
    assign _4048 = _4039 == _3415;
    assign _4049 = ~ _4048;
    assign _4046 = f_changed[6:6];
    assign _4050 = _4046 & _4049;
    assign _4053 = _4050 ? _4052 : _4039;
    assign _4043 = f_changed[6:6];
    assign _4044 = ~ _4043;
    assign _4042 = f_chg_now[6:6];
    assign _4045 = _4042 & _4044;
    assign _4055 = _4045 ? _3379 : _4053;
    assign _4036 = _429 == _1786;
    assign _4041 = _4036 ? _1565 : _4039;
    assign _4035 = _429 == _1785;
    assign _4056 = _4035 ? _4055 : _4041;
    assign _71 = _4056;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4039 <= _1565;
        else
            _4039 <= _71;
    end
    assign _4087 = f_watch[6:6];
    assign _4086 = f_changed[6:6];
    assign _4088 = _4086 & _4087;
    assign _4090 = _4088 ? _4039 : _1565;
    assign _4074 = _4061 + _3379;
    assign _4070 = _4061 == _3415;
    assign _4071 = ~ _4070;
    assign _4068 = f_changed[7:7];
    assign _4072 = _4068 & _4071;
    assign _4075 = _4072 ? _4074 : _4061;
    assign _4065 = f_changed[7:7];
    assign _4066 = ~ _4065;
    assign _4064 = f_chg_now[7:7];
    assign _4067 = _4064 & _4066;
    assign _4077 = _4067 ? _3379 : _4075;
    assign _4058 = _429 == _1786;
    assign _4063 = _4058 ? _1565 : _4061;
    assign _4057 = _429 == _1785;
    assign _4078 = _4057 ? _4077 : _4063;
    assign _72 = _4078;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4061 <= _1565;
        else
            _4061 <= _72;
    end
    assign _4082 = f_watch[7:7];
    assign _4081 = f_changed[7:7];
    assign _4083 = _4081 & _4082;
    assign _4085 = _4083 ? _4061 : _1565;
    assign _4091 = _4085 < _4090;
    assign _4092 = _4091 ? _4090 : _4085;
    assign _4105 = _4092 < _4104;
    assign _4106 = _4105 ? _4104 : _4092;
    assign _4133 = _4106 < _4132;
    assign _4134 = _4133 ? _4132 : _4106;
    assign _4135 = f_unexp_now ? _4134 : _1565;
    assign _4184 = f_amb_now ? _4183 : _4135;
    assign _4079 = ts_reg[2:0];
    assign _4185 = _4079 < _4184;
    assign _4188 = _4185 ? ts_hi_m1 : _4186;
    assign _4190 = { _4188,
                     _4189 };
    assign _4191 = { _4190,
                     _601,
                     _3058,
                     f_pins_s };
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4194 <= _3414;
        else
            _4194 <= _4191;
    end
    assign _73 = _4194;
    assign _4205 = _73[15:10];
    assign _4203 = { _3027,
                     _3027 };
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3023 <= _3653;
        else
            _3023 <= f_winner;
    end
    assign _4204 = _3023 & _4203;
    assign _3056 = { _3048,
                     f_unexp_now };
    assign _3058 = f_amb_now ? _3653 : _3056;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3061 <= _3653;
        else
            _3061 <= _3058;
    end
    assign _4207 = { _3027,
                     _3074,
                     _3061,
                     _4204,
                     _4205,
                     _4206 };
    assign _4209 = { _4207,
                     _1801 };
    assign _4210 = _4202 ^ _4209;
    assign _4211 = _4210[30:0];
    assign _4213 = { _4211,
                     _1557 };
    assign _4218 = _4213 ^ _4217;
    assign _4219 = _4218[30:0];
    assign _4221 = { _4219,
                     _1557 };
    assign _4226 = _4221 ^ _4225;
    assign _4227 = _4226[30:0];
    assign _4229 = { _4227,
                     _1557 };
    assign _4234 = _4229 ^ _4233;
    assign _4235 = _4234[30:0];
    assign _4237 = { _4235,
                     _1557 };
    assign _4242 = _4237 ^ _4241;
    assign _4243 = _4242[30:0];
    assign _4245 = { _4243,
                     _1557 };
    assign _4250 = _4245 ^ _4249;
    assign _4251 = _4250[30:0];
    assign _4253 = { _4251,
                     _1557 };
    assign _4258 = _4253 ^ _4257;
    assign _4259 = _4258[30:0];
    assign _4261 = { _4259,
                     _1557 };
    assign _4266 = _4261 ^ _4265;
    assign _4267 = _4266[30:0];
    assign _4269 = { _4267,
                     _1557 };
    assign _4274 = _4269 ^ _4273;
    assign _4275 = _4274[30:0];
    assign _4277 = { _4275,
                     _1557 };
    assign _4282 = _4277 ^ _4281;
    assign _4283 = _4282[30:0];
    assign _4285 = { _4283,
                     _1557 };
    assign _4290 = _4285 ^ _4289;
    assign _4291 = _4290[30:0];
    assign _4293 = { _4291,
                     _1557 };
    assign _4298 = _4293 ^ _4297;
    assign _4299 = _4298[30:0];
    assign _4301 = { _4299,
                     _1557 };
    assign _4306 = _4301 ^ _4305;
    assign _4307 = _4306[30:0];
    assign _4309 = { _4307,
                     _1557 };
    assign _4314 = _4309 ^ _4313;
    assign _4315 = _4314[30:0];
    assign _4317 = { _4315,
                     _1557 };
    assign _4322 = _4317 ^ _4321;
    assign _4323 = _4322[30:0];
    assign _4325 = { _4323,
                     _1557 };
    assign _4330 = _4325 ^ _4329;
    assign _4331 = _4330[30:0];
    assign _4333 = { _4331,
                     _1557 };
    assign _4338 = _4333 ^ _4337;
    assign _4339 = _4338[30:0];
    assign _4341 = { _4339,
                     _1557 };
    assign _4346 = _4341 ^ _4345;
    assign _4347 = _4346[30:0];
    assign _4349 = { _4347,
                     _1557 };
    assign _4354 = _4349 ^ _4353;
    assign _4355 = _4354[30:0];
    assign _4357 = { _4355,
                     _1557 };
    assign _4362 = _4357 ^ _4361;
    assign _4363 = _4362[30:0];
    assign _4365 = { _4363,
                     _1557 };
    assign _4370 = _4365 ^ _4369;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3074 <= _1557;
        else
            _3074 <= f_viol_now;
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3027 <= _1557;
        else
            _3027 <= _1700;
    end
    assign _4199 = _3027 | _3074;
    assign _4371 = _4199 ? _4370 : _4202;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4197 <= _1557;
        else
            _4197 <= _3446;
    end
    assign _4198 = _3446 | _4197;
    assign _4373 = _4198 ? _1758 : _4371;
    assign _74 = _4373;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4202 <= _1758;
        else
            _4202 <= _74;
    end
    assign _75 = _4202;
    assign _8710 = _75[7:0];
    assign _8709 = _1850[2:0];
    always @* begin
        case (_8709)
        0:
            _8719 = _8710;
        1:
            _8719 = _8711;
        2:
            _8719 = _8712;
        3:
            _8719 = _8713;
        4:
            _8719 = _8715;
        5:
            _8719 = _8717;
        6:
            _8719 = _2888;
        default:
            _8719 = _1794;
        endcase
    end
    assign _8707 = { _1565,
                     _5892 };
    assign _8705 = { _1565,
                     _5895 };
    assign _8703 = { _1565,
                     _5898 };
    assign _8701 = { _1565,
                     _5901 };
    assign _8699 = { _1565,
                     _5904 };
    assign _8697 = { _1565,
                     _5907 };
    assign _8695 = { _1565,
                     _5910 };
    assign _8693 = { _1565,
                     _5913 };
    assign _8691 = _1850[2:0];
    always @* begin
        case (_8691)
        0:
            _8708 = _8693;
        1:
            _8708 = _8695;
        2:
            _8708 = _8697;
        3:
            _8708 = _8699;
        4:
            _8708 = _8701;
        5:
            _8708 = _8703;
        6:
            _8708 = _8705;
        default:
            _8708 = _8707;
        endcase
    end
    assign _8690 = _1850[3:3];
    assign _8720 = _8690 ? _8719 : _8708;
    assign _76 = _1844;
    assign _8687 = { gnd,
                     _471 };
    assign _8686 = { _1565,
                     _5951 };
    assign _8684 = _77[15:8];
    assign _77 = _4376;
    assign _8683 = _77[7:0];
    assign _78 = _961;
    assign _8681 = _79[23:20];
    assign _8682 = { _2759,
                     _8681 };
    assign _8679 = _79[19:12];
    assign _8677 = _79[11:8];
    assign _8678 = { _2759,
                     _8677 };
    assign _4377 = { _2278,
                     _2643 };
    assign _79 = _4377;
    assign _8675 = _79[7:0];
    assign _8674 = _86[39:32];
    assign _8673 = _86[31:24];
    assign _8672 = _86[23:16];
    assign _8671 = _86[15:8];
    assign _4410 = _4404 + _3520;
    assign _4406 = _4404 == _1792;
    assign _4407 = ~ _4406;
    assign _4398 = ~ g_rx_push_0;
    assign _4395 = _2619 == _1565;
    assign _4396 = ~ _4395;
    assign _4392 = _2311 | _1025;
    assign _4389 = ~ _2582;
    assign _4390 = _3607 & _4389;
    assign _4391 = _4390 & _2315;
    assign _4393 = _4391 & _4392;
    assign _4397 = _4393 & _4396;
    assign _4399 = _4397 & _4398;
    assign _4388 = _4383 & _4387;
    assign _4400 = _4388 | _4399;
    assign _4401 = _4400 | _127;
    assign _4408 = _4401 & _4407;
    assign _4411 = _4408 ? _4410 : _4404;
    assign _4413 = _4380 ? _1794 : _4411;
    assign _80 = _4413;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4404 <= _1794;
        else
            _4404 <= _80;
    end
    assign _4449 = _4443 + _3520;
    assign _4445 = _4443 == _1792;
    assign _4446 = ~ _4445;
    assign _4437 = ~ g_rx_push;
    assign _4434 = _2229 == _1565;
    assign _4435 = ~ _4434;
    assign _4431 = _1915 | _1039;
    assign _4428 = ~ _2192;
    assign _4429 = _3564 & _4428;
    assign _4430 = _4429 & _1919;
    assign _4432 = _4430 & _4431;
    assign _4436 = _4432 & _4435;
    assign _4438 = _4436 & _4437;
    assign _4387 = _4384 ? _4386 : _975;
    assign _4426 = _4423 & _4387;
    assign _4427 = _4425 | _4426;
    assign _4439 = _4427 | _4438;
    assign _4440 = _4439 | _126;
    assign _4447 = _4440 & _4446;
    assign _4450 = _4447 ? _4449 : _4443;
    assign _4452 = _4380 ? _1794 : _4450;
    assign _81 = _4452;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4443 <= _1794;
        else
            _4443 <= _81;
    end
    assign _4495 = _4489 + _3520;
    assign _4491 = _4489 == _1792;
    assign _4492 = ~ _4491;
    assign _4485 = _4482 & _975;
    assign _4486 = _4484 | _4485;
    assign _4493 = _4486 & _4492;
    assign _4496 = _4493 ? _4495 : _4489;
    assign _4498 = _4380 ? _1794 : _4496;
    assign _82 = _4498;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4489 <= _1794;
        else
            _4489 <= _82;
    end
    assign _4508 = _4502 + _3520;
    assign _4504 = _4502 == _1792;
    assign _4505 = ~ _4504;
    assign _4506 = _4499 & _4505;
    assign _4509 = _4506 ? _4508 : _4502;
    assign _4511 = _4380 ? _1794 : _4509;
    assign _83 = _4511;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4502 <= _1794;
        else
            _4502 <= _83;
    end
    assign _4544 = _4538 + _3520;
    assign _4540 = _4538 == _1792;
    assign _4541 = ~ _4540;
    assign _4535 = _4531 | _4534;
    assign _4542 = _4535 & _4541;
    assign _4545 = _4542 ? _4544 : _4538;
    assign _4525 = _1769[5:5];
    assign _4524 = _4522 == _2759;
    assign _4526 = _4524 ? _4525 : _1557;
    assign _4527 = _4520 ? _4526 : _1557;
    assign _84 = _4527;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4380 <= _1557;
        else
            _4380 <= _84;
    end
    assign _4547 = _4380 ? _1794 : _4545;
    assign _85 = _4547;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4538 <= _1794;
        else
            _4538 <= _85;
    end
    assign _4548 = { _4538,
                     _4502,
                     _4489,
                     _4443,
                     _4404 };
    assign _86 = _4548;
    assign _8670 = _86[7:0];
    assign _8669 = _1850[3:0];
    always @* begin
        case (_8669)
        0:
            _8688 = _8670;
        1:
            _8688 = _8671;
        2:
            _8688 = _8672;
        3:
            _8688 = _8673;
        4:
            _8688 = _8674;
        5:
            _8688 = _8675;
        6:
            _8688 = _8678;
        7:
            _8688 = _8679;
        8:
            _8688 = _8682;
        9:
            _8688 = _78;
        10:
            _8688 = _8683;
        11:
            _8688 = _8684;
        12:
            _8688 = _8686;
        13:
            _8688 = _8687;
        14:
            _8688 = _451;
        default:
            _8688 = _76;
        endcase
    end
    assign _8666 = { _3159,
                     _1045 };
    assign _87 = _1896;
    assign _8664 = { gnd,
                     _87 };
    assign _8663 = { _1565,
                     _3089 };
    assign _8660 = _3077[4:0];
    assign _8658 = _3077[5:5];
    assign _8661 = { _8658,
                     _3653,
                     _8660 };
    assign _8657 = 8'b01000000;
    assign _8656 = 8'b00100000;
    assign _8655 = 8'b00100100;
    assign _8654 = 8'b00000010;
    assign _4581 = _2213 & _4580;
    assign _4586 = _4581 & _4585;
    assign _4570 = _2603 & _4569;
    assign _4575 = _4570 & _4574;
    assign _4587 = _4575 | _4586;
    assign _4563 = f_act_en & _4562;
    assign _4564 = _4563 & f_tx_empty;
    assign _4588 = _4564 | _4587;
    assign _4593 = _4588 ? _3450 : _4591;
    assign _4595 = _3675 ? _1557 : _4593;
    assign _88 = _4595;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4591 <= _1557;
        else
            _4591 <= _88;
    end
    assign _89 = _4591;
    assign _4596 = f_act_en & _4562;
    assign _4612 = _4596 & _4611;
    assign _4617 = _4612 ? _3450 : _4615;
    assign _4619 = _3675 ? _1557 : _4617;
    assign _90 = _4619;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4615 <= _1557;
        else
            _4615 <= _90;
    end
    assign _91 = _4615;
    assign _92 = f_sweeping;
    assign _93 = f_image_valid;
    assign _8653 = { _93,
                     _92,
                     _91,
                     _89,
                     _2759 };
    assign _4628 = _1850[3:0];
    assign _4630 = _4628 == _2749;
    assign _4631 = _4630 ? _1769 : _2892;
    assign _4632 = _4627 ? _4631 : _2892;
    assign _94 = _4632;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2892 <= _1794;
        else
            _2892 <= _94;
    end
    assign _4633 = _1850[3:0];
    assign _4635 = _4633 == _2754;
    assign _4636 = _4635 ? _1769 : _2895;
    assign _4637 = _4627 ? _4636 : _2895;
    assign _95 = _4637;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2895 <= _1794;
        else
            _2895 <= _95;
    end
    assign _4638 = _1850[3:0];
    assign _4640 = _4638 == _2759;
    assign _4641 = _4640 ? _1769 : _2898;
    assign _4642 = _4627 ? _4641 : _2898;
    assign _96 = _4642;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2898 <= _1794;
        else
            _2898 <= _96;
    end
    assign _8651 = _1850[3:0];
    always @* begin
        case (_8651)
        0:
            _8667 = _2898;
        1:
            _8667 = _2895;
        2:
            _8667 = _2892;
        3:
            _8667 = _8653;
        4:
            _8667 = _8654;
        5:
            _8667 = _8655;
        6:
            _8667 = _8656;
        7:
            _8667 = _8657;
        8:
            _8667 = _8315;
        9:
            _8667 = _8323;
        10:
            _8667 = _8331;
        11:
            _8667 = _8339;
        12:
            _8667 = _8661;
        13:
            _8667 = _8663;
        14:
            _8667 = _8664;
        default:
            _8667 = _8666;
        endcase
    end
    assign _8649 = _99[15:8];
    assign _4678 = _4676 ? _3379 : _4649;
    assign _4648 = f_lane0_out ? _3397 : _3385;
    assign _4649 = _3600 ? _4648 : _4645;
    assign _4679 = _2522 ? _4678 : _4649;
    assign _4681 = _3603 ? _1565 : _4679;
    assign _4683 = _3607 ? _1565 : _4681;
    assign _97 = _4683;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4645 <= _1565;
        else
            _4645 <= _97;
    end
    assign _4726 = { _1025,
                     _1028,
                     _1031,
                     _1034,
                     gnd,
                     _4645 };
    assign _4719 = _4717 ? _3379 : _4690;
    assign _4689 = f_lane1_out ? _3397 : _3385;
    assign _4690 = _3557 ? _4689 : _4686;
    assign _4720 = _2132 ? _4719 : _4690;
    assign _4722 = _3560 ? _1565 : _4720;
    assign _4724 = _3564 ? _1565 : _4722;
    assign _98 = _4724;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4686 <= _1565;
        else
            _4686 <= _98;
    end
    assign _4725 = { _1039,
                     _1042,
                     _1052,
                     _1059,
                     gnd,
                     _4686 };
    assign _4727 = { _4725,
                     _4726 };
    assign _99 = _4727;
    assign _8648 = _99[7:0];
    assign _8647 = _4733[23:16];
    assign _8646 = _4733[15:8];
    assign _4744 = _102[31:8];
    assign _4740 = _1850[3:0];
    assign _4742 = _4740 == _2719;
    assign _4738 = _1753 == _1565;
    assign _4736 = _1745 & _1750;
    assign _4739 = _4736 & _4738;
    assign _4743 = _4739 & _4742;
    assign _4745 = _4743 ? _4744 : _4733;
    assign _4746 = _4735 ? _4745 : _4733;
    assign _4747 = _4730 ? _4746 : _4733;
    assign _100 = _4747;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4733 <= _476;
        else
            _4733 <= _100;
    end
    assign _8645 = _4733[7:0];
    assign _4748 = 32'b00000000000000000000000000000001;
    assign _4749 = ts_reg + _4748;
    assign _101 = _4749;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            ts_reg <= _1758;
        else
            ts_reg <= _101;
    end
    assign _102 = ts_reg;
    assign _8644 = _102[7:0];
    assign _103 = _601;
    assign _8643 = { _3653,
                     _103 };
    assign _4828 = _4824 ? _4816 : _4827;
    assign _4830 = _3675 ? _1565 : _4828;
    assign _104 = _4830;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4827 <= _1565;
        else
            _4827 <= _104;
    end
    assign _105 = _4827;
    assign _4823 = ~ _4822;
    assign _4813 = _4755 ? _3379 : _3385;
    assign _4810 = _4782 ? _3391 : _3397;
    assign _4814 = _4774 ? _4813 : _4810;
    assign _4806 = _4794 ? _3403 : _3409;
    assign _4807 = _4799 ? _4806 : _3415;
    assign _4815 = _4790 ? _4814 : _4807;
    assign _4798 = _4797 & _4384;
    assign _4791 = _2261 | _1822;
    assign _4792 = _4791 | _4763;
    assign _4793 = _4792 | _1886;
    assign _4794 = f_sweeping & _4793;
    assign _4799 = _4794 | _4798;
    assign _4800 = _4799 | _1902;
    assign _4784 = _3443 & _1704;
    assign _4785 = ~ _4784;
    assign _4783 = f_image_valid & _3441;
    assign _4786 = _4783 & _4785;
    assign _4787 = ~ _4786;
    assign _4788 = _3426 & _4787;
    assign _4780 = _4777[1:1];
    assign _4781 = _4780 & _2802;
    assign _4838 = _1850[5:5];
    assign _4840 = _4838 == _1557;
    assign _4842 = _4840 ? _1785 : _3653;
    assign _4835 = _1850[5:5];
    assign _4837 = _4835 == _3450;
    assign _4844 = _4837 ? _1786 : _4842;
    assign _4845 = _4833 ? _4844 : _3653;
    assign _106 = _4845;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4777 <= _3653;
        else
            _4777 <= _106;
    end
    assign _4778 = _4777[0:0];
    assign _4779 = _4778 & _2776;
    assign _4782 = _4779 | _4781;
    assign _4789 = _4782 | _4788;
    assign _107 = _474;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tw_v <= _1557;
        else
            f_tw_v <= _107;
    end
    assign _4771 = _1822 | _4763;
    assign _4772 = _4771 & f_tw_v;
    assign _108 = _1710;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1778 <= _1557;
        else
            _1778 <= _108;
    end
    assign _4768 = _1710 | _1778;
    assign _4767 = _1822 & _431;
    assign _4769 = _4767 & _4768;
    assign _4765 = ~ _431;
    assign _4762 = _1753 == _3385;
    assign _4757 = _1737 == _1565;
    assign _4758 = _4730 & _4757;
    assign _4759 = _4758 & _1745;
    assign _4760 = _4759 & _1750;
    assign _4763 = _4760 & _4762;
    assign _1851 = _1850[1:0];
    assign _1853 = _1851 == _3686;
    assign _4848 = _1853 ? _3450 : _1557;
    assign _1755 = _1753 == _3385;
    assign _1756 = _1752 & _1755;
    assign _4849 = _1756 ? _4848 : _1557;
    assign _109 = _4849;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1822 <= _1557;
        else
            _1822 <= _109;
    end
    assign _4764 = _1822 | _4763;
    assign _4766 = _4764 & _4765;
    assign _4770 = _4766 | _4769;
    assign _4773 = _4770 | _4772;
    assign _4754 = ~ _431;
    assign _4753 = _2261 | _4752;
    assign _4755 = _4753 & _4754;
    assign _4774 = _4755 | _4773;
    assign _4790 = _4774 | _4789;
    assign _4801 = _4790 | _4800;
    assign _4816 = _4801 ? _4815 : _1565;
    assign _4818 = _4816 == _1565;
    assign _4819 = ~ _4818;
    assign _4824 = _4819 & _4823;
    assign _4856 = _4824 ? _3450 : _4822;
    assign _4852 = _1769[3:3];
    assign _4851 = _4522 == _2759;
    assign _4853 = _4851 ? _4852 : _1557;
    assign _4854 = _4520 ? _4853 : _1557;
    assign _110 = _4854;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3675 <= _1557;
        else
            _3675 <= _110;
    end
    assign _4858 = _3675 ? _1557 : _4856;
    assign _111 = _4858;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4822 <= _1557;
        else
            _4822 <= _111;
    end
    assign _112 = _4822;
    assign _113 = f_tx_empty;
    assign _4533 = ~ _472;
    assign _4860 = _1844 + _3520;
    assign _4861 = _474 ? _4860 : _1844;
    assign _4863 = _3446 ? _1794 : _4861;
    assign _114 = _4863;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1844 <= _1794;
        else
            _1844 <= _114;
    end
    assign _4870 = _1844 == _1792;
    assign _4872 = _4870 ? _3450 : _467;
    assign _472 = _471[6:6];
    assign _468 = ~ _467;
    assign _473 = _468 | _472;
    assign _461 = 24'b111111111111111111111111;
    assign _4866 = 24'b000000000000000000000001;
    assign _4865 = f_tr_gap + _4866;
    assign _4867 = _464 ? _4866 : _4865;
    assign _4868 = _433 ? _4867 : f_tr_gap;
    assign _115 = _4868;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tr_gap <= _476;
        else
            f_tr_gap <= _115;
    end
    assign _462 = f_tr_gap == _461;
    assign _457 = f_tr_first | _456;
    assign _463 = _457 | _462;
    assign _464 = _433 & _463;
    assign _474 = _464 & _473;
    assign _4873 = _474 ? _4872 : _467;
    assign _4875 = _3446 ? _1557 : _4873;
    assign _116 = _4875;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _467 <= _1557;
        else
            _467 <= _116;
    end
    assign _4884 = _1850[3:0];
    assign _4886 = _4884 == _2689;
    assign _4881 = _1850[4:4];
    assign _4882 = ~ _4881;
    assign _4879 = _1850[5:5];
    assign _4877 = _1753 == _1565;
    assign _4878 = _1752 & _4877;
    assign _4880 = _4878 & _4879;
    assign _4883 = _4880 & _4882;
    assign _4887 = _4883 & _4886;
    assign _4888 = _4887 ? _1769 : _451;
    assign _117 = _4888;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _451 <= _1792;
        else
            _451 <= _117;
    end
    assign _452 = f_chg_now & _451;
    assign _454 = _452 == _1794;
    assign _455 = ~ _454;
    assign _4890 = _433 ? _1557 : f_tr_first;
    assign _4892 = _3446 ? _3450 : _4890;
    assign _118 = _4892;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tr_first <= _1557;
        else
            f_tr_first <= _118;
    end
    assign _437 = ~ f_tr_first;
    assign _432 = ~ _431;
    assign _433 = f_tr_on & _432;
    assign _438 = _433 & _437;
    assign _456 = _438 & _455;
    assign _4532 = _456 & _467;
    assign _4534 = _4532 & _4533;
    assign _119 = _1712;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1715 <= _1794;
        else
            _1715 <= _119;
    end
    assign _1712 = { _601,
                     f_winner };
    assign _4529 = _1712 == _1715;
    assign _4530 = ~ _4529;
    assign _4893 = ~ _1710;
    assign _4894 = _1707 & _4893;
    assign _120 = _4894;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1710 <= _1557;
        else
            _1710 <= _120;
    end
    assign _4895 = _3446 ? _3443 : f_tr_on;
    assign _121 = _4895;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tr_on <= _1557;
        else
            f_tr_on <= _121;
    end
    assign _1706 = ~ f_tr_on;
    assign _1705 = _1700 & _1704;
    assign _1707 = _1705 & _1706;
    assign _4528 = _1707 & _1710;
    assign _4531 = _4528 & _4530;
    assign _4896 = _4531 | _4534;
    assign _4898 = _4896 ? _3450 : _3067;
    assign _4900 = _3446 ? _1557 : _4898;
    assign _122 = _4900;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3067 <= _1557;
        else
            _3067 <= _122;
    end
    assign _123 = _3067;
    assign _4499 = _280 & _3351;
    assign _4905 = _4499 ? _3450 : _4903;
    assign _4907 = _3446 ? _1557 : _4905;
    assign _124 = _4907;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4903 <= _1557;
        else
            _4903 <= _124;
    end
    assign _125 = _4903;
    assign _4908 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4908;
    assign _126 = f_pkt_drop1;
    assign _4910 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4910;
    assign _127 = f_pkt_drop0;
    assign _4917 = _127 | _126;
    assign _4915 = _313 & _4386;
    assign _4483 = ~ _4482;
    assign _4476 = f_eng_wait & f_eng_push;
    assign _4484 = _4476 & _4483;
    assign _4424 = ~ _4423;
    assign _4420 = _4416 & _4419;
    assign _4425 = _4420 & _4424;
    assign _4912 = _4425 | _4484;
    assign _128 = _4912;
    assign _4913 = f_rx_push & _975;
    assign _4914 = _4913 | _128;
    assign _4916 = _4914 | _4915;
    assign _4918 = _4916 | _4917;
    assign _4920 = _4918 ? _3450 : _3064;
    assign _4922 = _3446 ? _1557 : _4920;
    assign _129 = _4922;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3064 <= _1557;
        else
            _3064 <= _129;
    end
    assign _130 = _3064;
    assign _8641 = { _130,
                     _125,
                     _123,
                     _113,
                     _112,
                     _105 };
    assign _4924 = _4522 == _2739;
    assign _4925 = _4924 ? _1769 : _2885;
    assign _4926 = _4520 ? _4925 : _2885;
    assign _131 = _4926;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2885 <= _1794;
        else
            _2885 <= _131;
    end
    assign _8640 = { _3653,
                     _3438 };
    assign _8638 = { _3653,
                     _3433 };
    assign _132 = f_in_fetch;
    assign _133 = _4386;
    assign _134 = _3096;
    assign _8635 = ~ _134;
    assign _135 = _3151;
    assign _8634 = ~ _135;
    assign _3028 = _577[60:60];
    assign _3029 = f_in_eval & _3028;
    assign _136 = _3029;
    assign _4936 = _617[61:61];
    assign _4935 = _577[61:61];
    assign _4937 = _603 ? _4936 : _4935;
    assign _4938 = f_entry_now & _4937;
    assign _4940 = _4938 ? _3450 : _3102;
    assign _4929 = _1769[2:2];
    assign _4928 = _4522 == _2759;
    assign _4930 = _4928 ? _4929 : _1557;
    assign _4931 = _4520 ? _4930 : _1557;
    assign _137 = _4931;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4934 <= _1557;
        else
            _4934 <= _137;
    end
    assign _4942 = _4934 ? _1557 : _4940;
    assign _4944 = _3446 ? _1557 : _4942;
    assign _138 = _4944;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3102 <= _1557;
        else
            _3102 <= _138;
    end
    assign _4961 = _140 + _2754;
    assign _4959 = _140 - _2754;
    assign _4962 = _3353 ? _4961 : _4959;
    assign _3363 = ~ _3096;
    assign _4950 = _1850[2:0];
    assign _4952 = _4950 == _3403;
    assign _4948 = _1753 == _3391;
    assign _4949 = _4946 & _4948;
    assign _4953 = _4949 & _4952;
    assign _4956 = _4953 ? _3450 : _1557;
    assign _139 = _4956;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3362 <= _1557;
        else
            _3362 <= _139;
    end
    assign _3364 = _3362 & _3363;
    assign _3351 = _140 == _2719;
    assign _3352 = ~ _3351;
    assign _3353 = _280 & _3352;
    assign _4957 = _3353 ^ _3364;
    assign _4963 = _4957 ? _4962 : _140;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4966 <= _2759;
        else
            _4966 <= _4963;
    end
    assign _140 = _4966;
    assign _3096 = _140 == _2759;
    assign _3097 = ~ _3096;
    assign _4970 = _1769[4:0];
    assign _4967 = _1850[3:0];
    assign _4969 = _4967 == _2694;
    assign _4971 = _4969 ? _4970 : _3089;
    assign _4972 = _4627 ? _4971 : _3089;
    assign _141 = _4972;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3089 <= _3159;
        else
            _3089 <= _141;
    end
    assign _3090 = { gnd,
                     _3089 };
    assign _3091 = _3090 < _314;
    assign _3092 = ~ _3091;
    assign _3086 = _3077[5:5];
    assign _3093 = _3086 & _3092;
    assign _4977 = _1769[4:0];
    assign _4976 = _1769[7:7];
    assign _4978 = { _4976,
                     _4977 };
    assign _4973 = _1850[3:0];
    assign _4975 = _4973 == _2699;
    assign _4979 = _4975 ? _4978 : _3077;
    assign _4980 = _4627 ? _4979 : _3077;
    assign _142 = _4980;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3077 <= _8716;
        else
            _3077 <= _142;
    end
    assign _3078 = _3077[4:0];
    assign _3080 = _3078 == _3159;
    assign _3082 = _3080 ? _3165 : _3078;
    assign _3083 = { gnd,
                     _3082 };
    assign _3084 = f_rx_rc < _3083;
    assign _3085 = ~ _3084;
    assign _3094 = _3085 | _3093;
    assign _3098 = _3094 | _3097;
    assign _3099 = _3098 | _3033;
    assign _3103 = _3099 | _3102;
    assign _143 = _3103;
    assign _4985 = f_policy == _3686;
    assign _4987 = _4985 ? _3450 : _3033;
    assign _4983 = f_policy == _3653;
    assign _4989 = _4983 ? _3450 : _4987;
    assign _4990 = f_viol_now ? _4989 : _3033;
    assign _4991 = _1700 ? _3033 : _4990;
    assign _4981 = _429 == _1786;
    assign _4992 = _4981 ? _4991 : _3033;
    assign _4994 = _3446 ? _1557 : _4992;
    assign _144 = _4994;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3033 <= _1557;
        else
            _3033 <= _144;
    end
    assign _145 = _3033;
    assign _8564 = f_entry_now ? _1786 : _429;
    assign _8560 = _8226 ? _1785 : _429;
    assign _8551 = f_policy == _3686;
    assign _8553 = _8551 ? _3653 : _429;
    assign _8550 = f_policy == _1786;
    assign _8555 = _8550 ? _1785 : _8553;
    assign _8549 = f_policy == _3653;
    assign _8557 = _8549 ? _3653 : _8555;
    assign _8558 = f_viol_now ? _8557 : _429;
    assign _1695 = f_chgmask3 & f_multi_eff;
    assign _1697 = _1695 == _1794;
    assign _1688 = _1643 == _1554;
    assign _1683 = 16'b0000000000000000;
    assign _1684 = _1643 == _1683;
    assign _1685 = _1684 & _1665;
    assign _1682 = _1605 == _1639;
    assign _1686 = _1682 | _1685;
    assign _1689 = _1604 ? _1688 : _1686;
    assign _1679 = _1094[3:0];
    assign _1681 = _1679 == _2759;
    assign _1690 = _1681 | _1689;
    assign _1677 = _1643 == _1554;
    assign _1673 = _1643 == _1683;
    assign _1674 = _1673 & _1665;
    assign _1671 = _1605 == _1639;
    assign _1675 = _1671 | _1674;
    assign _1678 = _1604 ? _1677 : _1675;
    assign _1669 = _1623 == _1554;
    assign _1664 = { _1572,
                     f_adjage3 };
    assign _1665 = _1602 < _1664;
    assign _1662 = _1623 == _1683;
    assign _1666 = _1662 & _1665;
    assign _1660 = _1605 == _1620;
    assign _1667 = _1660 | _1666;
    assign _1670 = _1604 ? _1669 : _1667;
    assign _1659 = _1136[104:103];
    always @* begin
        case (_1659)
        0:
            _1691 = vdd;
        1:
            _1691 = _1670;
        2:
            _1691 = _1678;
        default:
            _1691 = _1690;
        endcase
    end
    assign _1658 = ~ _1067;
    assign _1692 = _1658 | _1691;
    assign _1643 = _1136[57:42];
    assign _1645 = _1643 == _1554;
    assign _1638 = 17'b00000000000000000;
    assign _1633 = _1501[73:58];
    assign _1631 = _392[73:58];
    assign _1630 = _485[73:58];
    assign _1628 = f_beat_r == _3397;
    assign _1629 = f_in_fetch & _1628;
    assign _1632 = _1629 ? _1631 : _1630;
    assign _1634 = _545 ? _1633 : _1632;
    assign _1635 = { gnd,
                     _1634 };
    assign _1636 = _1635 + _1616;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1639 <= _1638;
        else
            _1639 <= _1636;
    end
    assign _1640 = _1639 < _1605;
    assign _1641 = ~ _1640;
    assign _1623 = _1136[41:26];
    assign _1625 = _1623 == _1683;
    assign _1615 = 14'b00000000000000;
    assign _1616 = { _1615,
                     _1541 };
    assign _1612 = _1501[57:42];
    assign _1610 = _392[57:42];
    assign _1609 = _485[57:42];
    assign _1607 = f_beat_r == _3397;
    assign _1608 = f_in_fetch & _1607;
    assign _1611 = _1608 ? _1610 : _1609;
    assign _1613 = _545 ? _1612 : _1611;
    assign _1614 = { gnd,
                     _1613 };
    assign _1617 = _1614 + _1616;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1620 <= _1638;
        else
            _1620 <= _1617;
    end
    assign _1605 = { gnd,
                     _1602 };
    assign _1621 = _1605 < _1620;
    assign _1622 = ~ _1621;
    assign _1626 = _1622 | _1625;
    assign _1642 = _1626 & _1641;
    assign _1547 = _1136[25:24];
    always @* begin
        case (_1547)
        0:
            _1602 = f_clk0;
        1:
            _1602 = _529;
        2:
            _1602 = _532;
        default:
            _1602 = _532;
        endcase
    end
    assign _1604 = _1602 == _1554;
    assign _1646 = _1604 ? _1645 : _1642;
    assign _1596 = f_changed_all & f_chgmask3;
    assign _1598 = _1596 == _1794;
    assign _1599 = ~ _1598;
    assign _1595 = f_chgmask3 == _1794;
    assign _1600 = _1595 | _1599;
    assign _1589 = _1136[7:0];
    assign _1587 = _1136[15:8];
    assign _1588 = f_pins_s ^ _1587;
    assign _1590 = _1588 & _1589;
    assign _1592 = _1590 == _1794;
    assign _1593 = f_valid3 & _1592;
    assign _1601 = _1593 & _1600;
    assign _1647 = _1601 & _1646;
    assign _1657 = _1647 & _1656;
    assign _1693 = _1657 & _1692;
    assign _1694 = f_in_eval & _1693;
    assign _1698 = _1694 & _1697;
    assign f_fire3 = _1698 & _1151;
    assign _1116 = f_chgmask0 & f_multi_eff;
    assign _1118 = _1116 == _1794;
    assign _1104 = _944 == _1554;
    assign _1100 = _944 == _1683;
    assign _1101 = _1100 & _1078;
    assign _1098 = _537 == _940;
    assign _1102 = _1098 | _1101;
    assign _1105 = _535 ? _1104 : _1102;
    assign _1095 = _1094[3:0];
    assign _1097 = _1095 == _2759;
    assign _1106 = _1097 | _1105;
    assign _1090 = _944 == _1554;
    assign _1086 = _944 == _1683;
    assign _1087 = _1086 & _1078;
    assign _1084 = _537 == _940;
    assign _1088 = _1084 | _1087;
    assign _1091 = _535 ? _1090 : _1088;
    assign _1082 = _924 == _1554;
    assign _1077 = { _1572,
                     f_adjage0 };
    assign _1078 = _533 < _1077;
    assign _1072 = _924 == _1683;
    assign _1079 = _1072 & _1078;
    assign _1070 = _537 == _921;
    assign _1080 = _1070 | _1079;
    assign _1083 = _535 ? _1082 : _1080;
    assign _1069 = _496[104:103];
    always @* begin
        case (_1069)
        0:
            _1107 = vdd;
        1:
            _1107 = _1083;
        2:
            _1107 = _1091;
        default:
            _1107 = _1106;
        endcase
    end
    assign _1068 = ~ _1067;
    assign _1108 = _1068 | _1107;
    assign _944 = _496[57:42];
    assign _946 = _944 == _1554;
    assign _934 = f_shadow0[121:106];
    assign _932 = _392[121:106];
    assign _931 = _494[121:106];
    assign _929 = f_beat_r == _3379;
    assign _930 = f_in_fetch & _929;
    assign _933 = _930 ? _932 : _931;
    assign _935 = _545 ? _934 : _933;
    assign _936 = { gnd,
                    _935 };
    assign _937 = _936 + _917;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _940 <= _1638;
        else
            _940 <= _937;
    end
    assign _941 = _940 < _537;
    assign _942 = ~ _941;
    assign _924 = _496[41:26];
    assign _926 = _924 == _1683;
    assign _917 = { _1615,
                    _916 };
    assign _555 = f_shadow0[105:90];
    assign _550 = _392[105:90];
    assign _549 = _494[105:90];
    assign _547 = f_beat_r == _3379;
    assign _548 = f_in_fetch & _547;
    assign _551 = _548 ? _550 : _549;
    assign _556 = _545 ? _555 : _551;
    assign _557 = { gnd,
                    _556 };
    assign _918 = _557 + _917;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _921 <= _1638;
        else
            _921 <= _918;
    end
    assign _537 = { gnd,
                    _533 };
    assign _922 = _537 < _921;
    assign _923 = ~ _922;
    assign _927 = _923 | _926;
    assign _943 = _927 & _942;
    assign _523 = _496[25:24];
    always @* begin
        case (_523)
        0:
            _533 = f_clk0;
        1:
            _533 = _529;
        2:
            _533 = _532;
        default:
            _533 = _532;
        endcase
    end
    assign _535 = _533 == _1554;
    assign _947 = _535 ? _946 : _943;
    assign _517 = f_changed_all & f_chgmask0;
    assign _519 = _517 == _1794;
    assign _520 = ~ _519;
    assign _507 = f_chgmask0 == _1794;
    assign _521 = _507 | _520;
    assign _500 = _496[7:0];
    assign _498 = _496[15:8];
    assign _499 = f_pins_s ^ _498;
    assign _501 = _499 & _500;
    assign _503 = _501 == _1794;
    assign _8276 = f_beat_r == _3397;
    assign _8277 = _8276 ? _392 : _485;
    assign _8268 = f_beat_r + _3379;
    assign _8270 = _603 ? _1565 : _8268;
    assign _8264 = _8226 ? _1565 : f_beat_r;
    assign _8259 = f_policy == _1786;
    assign _8261 = _8259 ? _1565 : f_beat_r;
    assign _3051 = f_changed_all & f_watch;
    assign _3053 = _3051 == _1794;
    assign _3054 = ~ _3053;
    assign _3049 = ~ _1700;
    assign _3050 = f_in_eval & _3049;
    assign f_unexp_now = _3050 & _3054;
    assign _4998 = ~ f_amb_now;
    assign _4999 = _3048 & _4998;
    assign _5001 = _4999 ? _3450 : _4997;
    assign _5002 = _1700 ? _4997 : _5001;
    assign _4997 = f_act_en ? _1557 : _3046;
    assign _4995 = _429 == _1786;
    assign _5003 = _4995 ? _5002 : _4997;
    assign _146 = _5003;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3046 <= _1557;
        else
            _3046 <= _146;
    end
    assign _3047 = ~ _3046;
    assign _8253 = { _1572,
                     _6127 };
    assign _8249 = _582 & f_tick;
    assign _8248 = 15'b000000000000000;
    assign _8250 = { _8248,
                     _8249 };
    assign _8245 = 16'b0000000000000001;
    assign _8246 = f_clk0 + _8245;
    assign _8242 = f_clk0 == _1554;
    assign _8243 = ~ _8242;
    assign _8244 = f_tick & _8243;
    assign _8247 = _8244 ? _8246 : f_clk0;
    assign _8239 = f_ent_rst[0:0];
    assign _8240 = f_pre_fix & _8239;
    assign _8251 = _8240 ? _8250 : _8247;
    assign _8237 = f_a_rst[0:0];
    assign _609 = f_pf_got == _3391;
    assign _613 = _609 & f_pf_infl;
    assign _607 = f_pf_got[2:2];
    assign _614 = _607 | _613;
    assign _602 = f_pf_loc == _601;
    assign _5052 = _5051 ? _5047 : f_pf_loc;
    assign _147 = _5052;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pf_loc <= _8716;
        else
            f_pf_loc <= _147;
    end
    assign _5044 = _5026 ? _5005 : _5009;
    assign _5043 = _5029 ? _5014 : _5019;
    assign _5045 = _5040 ? _5044 : _5043;
    assign _5041 = _5029 | _5031;
    assign _5040 = _5026 | _5027;
    assign _5042 = _5040 | _5041;
    assign _5046 = _5042 ? _5045 : _5019;
    assign _5037 = _5008 ? _5005 : _5009;
    assign _5036 = _5017 ? _5014 : _5019;
    assign _5038 = _5033 ? _5037 : _5036;
    assign _5034 = _5017 | _5022;
    assign _5033 = _5008 | _5012;
    assign _5035 = _5033 | _5034;
    assign _5039 = _5035 ? _5038 : _5019;
    assign _1651 = _1136[62:62];
    assign _1650 = _1648 == _2759;
    assign _1652 = _1650 & _1651;
    assign _1653 = _1652 & f_tx_last;
    assign _1654 = ~ _1653;
    assign _1648 = _1136[61:58];
    always @* begin
        case (_1648)
        0:
            _1655 = _1654;
        1:
            _1655 = _963;
        2:
            _1655 = _967;
        3:
            _1655 = _971;
        4:
            _1655 = f_tx_empty;
        5:
            _1655 = _975;
        6:
            _1655 = f_flag6;
        7:
            _1655 = _1020;
        8:
            _1655 = _1025;
        9:
            _1655 = _1028;
        10:
            _1655 = _1031;
        11:
            _1655 = _1034;
        12:
            _1655 = _1039;
        13:
            _1655 = _1042;
        14:
            _1655 = _1056;
        default:
            _1655 = _1059;
        endcase
    end
    assign _1656 = _1655 ^ _1651;
    assign _5031 = _5022 & _1656;
    assign _5029 = _5017 & _1438;
    assign _5027 = _5012 & _1272;
    assign _952 = _496[62:62];
    assign _951 = _949 == _2759;
    assign _953 = _951 & _952;
    assign _957 = _953 & f_tx_last;
    assign _958 = ~ _957;
    assign _949 = _496[61:58];
    always @* begin
        case (_949)
        0:
            _1060 = _958;
        1:
            _1060 = _963;
        2:
            _1060 = _967;
        3:
            _1060 = _971;
        4:
            _1060 = f_tx_empty;
        5:
            _1060 = _975;
        6:
            _1060 = f_flag6;
        7:
            _1060 = _1020;
        8:
            _1060 = _1025;
        9:
            _1060 = _1028;
        10:
            _1060 = _1031;
        11:
            _1060 = _1034;
        12:
            _1060 = _1039;
        13:
            _1060 = _1042;
        14:
            _1060 = _1056;
        default:
            _1060 = _1059;
        endcase
    end
    assign _1061 = _1060 ^ _952;
    assign _5026 = _5008 & _1061;
    assign _5028 = _5026 | _5027;
    assign _5030 = _5028 | _5029;
    assign _5032 = _5030 | _5031;
    assign _5047 = _5032 ? _5046 : _5039;
    assign _5048 = _5047 == f_pf_loc;
    assign _5049 = ~ _5048;
    assign _5025 = ~ f_pf_on;
    assign _5050 = _5025 | _5049;
    assign _5020 = _5019 == _601;
    assign _5021 = ~ _5020;
    assign _5022 = f_valid3 & _5021;
    assign _5015 = _5014 == _601;
    assign _5016 = ~ _5015;
    assign _5017 = f_valid2 & _5016;
    assign _5010 = _5009 == _601;
    assign _5011 = ~ _5010;
    assign _5012 = f_valid1 & _5011;
    assign _5019 = _1136[110:105];
    assign _5014 = _1130[110:105];
    assign _5009 = _1124[110:105];
    assign _1480 = f_chgmask2 & f_multi_eff;
    assign _1482 = _1480 == _1794;
    assign _1473 = _1425 == _1554;
    assign _1469 = _1425 == _1683;
    assign _1470 = _1469 & _1450;
    assign _1467 = _1338 == _1421;
    assign _1471 = _1467 | _1470;
    assign _1474 = _1337 ? _1473 : _1471;
    assign _1464 = _1094[3:0];
    assign _1466 = _1464 == _2759;
    assign _1475 = _1466 | _1474;
    assign _1462 = _1425 == _1554;
    assign _1458 = _1425 == _1683;
    assign _1459 = _1458 & _1450;
    assign _1456 = _1338 == _1421;
    assign _1460 = _1456 | _1459;
    assign _1463 = _1337 ? _1462 : _1460;
    assign _1454 = _1405 == _1554;
    assign _1449 = { _1572,
                     f_adjage2 };
    assign _1450 = _1335 < _1449;
    assign _1444 = _1405 == _1683;
    assign _1451 = _1444 & _1450;
    assign _1442 = _1338 == _1402;
    assign _1452 = _1442 | _1451;
    assign _1455 = _1337 ? _1454 : _1452;
    assign _1441 = _1130[104:103];
    always @* begin
        case (_1441)
        0:
            _1476 = vdd;
        1:
            _1476 = _1455;
        2:
            _1476 = _1463;
        default:
            _1476 = _1475;
        endcase
    end
    assign _1440 = ~ _1067;
    assign _1477 = _1440 | _1476;
    assign _1433 = _1130[62:62];
    assign _1432 = _1430 == _2759;
    assign _1434 = _1432 & _1433;
    assign _1435 = _1434 & f_tx_last;
    assign _1436 = ~ _1435;
    assign _1430 = _1130[61:58];
    always @* begin
        case (_1430)
        0:
            _1437 = _1436;
        1:
            _1437 = _963;
        2:
            _1437 = _967;
        3:
            _1437 = _971;
        4:
            _1437 = f_tx_empty;
        5:
            _1437 = _975;
        6:
            _1437 = f_flag6;
        7:
            _1437 = _1020;
        8:
            _1437 = _1025;
        9:
            _1437 = _1028;
        10:
            _1437 = _1031;
        11:
            _1437 = _1034;
        12:
            _1437 = _1039;
        13:
            _1437 = _1042;
        14:
            _1437 = _1056;
        default:
            _1437 = _1059;
        endcase
    end
    assign _1438 = _1437 ^ _1433;
    assign _1425 = _1130[57:42];
    assign _1427 = _1425 == _1554;
    assign _1415 = f_shadow2[89:74];
    assign _1413 = _392[89:74];
    assign _1412 = _488[89:74];
    assign _1410 = f_beat_r == _3391;
    assign _1411 = f_in_fetch & _1410;
    assign _1414 = _1411 ? _1413 : _1412;
    assign _1416 = _545 ? _1415 : _1414;
    assign _1417 = { gnd,
                     _1416 };
    assign _1418 = _1417 + _1398;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1421 <= _1638;
        else
            _1421 <= _1418;
    end
    assign _1422 = _1421 < _1338;
    assign _1423 = ~ _1422;
    assign _1405 = _1130[41:26];
    assign _1407 = _1405 == _1683;
    assign _1398 = { _1615,
                     _1397 };
    assign _1348 = f_shadow2[73:58];
    assign _1343 = _392[73:58];
    assign _1342 = _488[73:58];
    assign _1340 = f_beat_r == _3391;
    assign _1341 = f_in_fetch & _1340;
    assign _1344 = _1341 ? _1343 : _1342;
    assign _1349 = _545 ? _1348 : _1344;
    assign _1350 = { gnd,
                     _1349 };
    assign _1399 = _1350 + _1398;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1402 <= _1638;
        else
            _1402 <= _1399;
    end
    assign _1338 = { gnd,
                     _1335 };
    assign _1403 = _1338 < _1402;
    assign _1404 = ~ _1403;
    assign _1408 = _1404 | _1407;
    assign _1424 = _1408 & _1423;
    assign _1334 = _1130[25:24];
    always @* begin
        case (_1334)
        0:
            _1335 = f_clk0;
        1:
            _1335 = _529;
        2:
            _1335 = _532;
        default:
            _1335 = _532;
        endcase
    end
    assign _1337 = _1335 == _1554;
    assign _1428 = _1337 ? _1427 : _1424;
    assign _1328 = f_changed_all & f_chgmask2;
    assign _1330 = _1328 == _1794;
    assign _1331 = ~ _1330;
    assign _1327 = f_chgmask2 == _1794;
    assign _1332 = _1327 | _1331;
    assign _1321 = _1130[7:0];
    assign _1319 = _1130[15:8];
    assign _1320 = f_pins_s ^ _1319;
    assign _1322 = _1320 & _1321;
    assign _1324 = _1322 == _1794;
    assign _1325 = f_valid2 & _1324;
    assign _1333 = _1325 & _1332;
    assign _1429 = _1333 & _1428;
    assign _1439 = _1429 & _1438;
    assign _1478 = _1439 & _1477;
    assign _1479 = f_in_eval & _1478;
    assign _1483 = _1479 & _1482;
    assign f_fire2 = _1483 & _1151;
    assign _1487 = f_fire2 ? _1786 : _3686;
    assign _1150 = f_policy == _1785;
    assign f_valid3 = _1136[111:111];
    assign _1140 = f_valid3 ? f_chgmask3 : _1794;
    assign f_valid2 = _1130[111:111];
    assign _1134 = f_valid2 ? f_chgmask2 : _1794;
    assign _1128 = f_valid1 ? f_chgmask1 : _1794;
    assign _1122 = f_valid0 ? f_chgmask0 : _1794;
    assign _1123 = f_watch | _1122;
    assign _1129 = _1123 | _1128;
    assign _1135 = _1129 | _1134;
    assign f_relevant = _1135 | _1140;
    assign _1142 = f_multi_eff & f_relevant;
    assign _1144 = _1142 == _1794;
    assign _1145 = ~ _1144;
    assign f_amb_now = f_in_eval & _1145;
    assign _1147 = ~ f_amb_now;
    assign _1151 = _1147 | _1150;
    assign _1114 = f_changed & f_chg_now;
    assign _5057 = f_changed & f_chg_now;
    assign _5058 = _1113 | _5057;
    assign _5054 = _429 == _1786;
    assign _5056 = _5054 ? _1794 : _1113;
    assign _5053 = _429 == _1785;
    assign _5059 = _5053 ? _5058 : _5056;
    assign _5061 = _3446 ? _1794 : _5059;
    assign _148 = _5061;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1113 <= _1794;
        else
            _1113 <= _148;
    end
    assign f_multi_eff = _1113 | _1114;
    assign _1314 = f_chgmask1 & f_multi_eff;
    assign _1316 = _1314 == _1794;
    assign _1307 = _1259 == _1554;
    assign _1303 = _1259 == _1683;
    assign _1304 = _1303 & _1284;
    assign _1301 = _1172 == _1255;
    assign _1305 = _1301 | _1304;
    assign _1308 = _1171 ? _1307 : _1305;
    assign _1092 = 16'b1010110011100001;
    assign _5066 = _1094[10:10];
    assign _5065 = _1094[12:12];
    assign _5067 = _5065 ^ _5066;
    assign _5064 = _1094[13:13];
    assign _5068 = _5064 ^ _5067;
    assign _5063 = _1094[15:15];
    assign _5069 = _5063 ^ _5068;
    assign _5062 = _1094[14:0];
    assign _5070 = { _5062,
                     _5069 };
    assign _149 = _5070;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1094 <= _1092;
        else
            _1094 <= _149;
    end
    assign _1298 = _1094[3:0];
    assign _1300 = _1298 == _2759;
    assign _1309 = _1300 | _1308;
    assign _1296 = _1259 == _1554;
    assign _1292 = _1259 == _1683;
    assign _1293 = _1292 & _1284;
    assign _1290 = _1172 == _1255;
    assign _1294 = _1290 | _1293;
    assign _1297 = _1171 ? _1296 : _1294;
    assign _1288 = _1239 == _1554;
    assign _1283 = { _1572,
                     f_adjage1 };
    assign _1284 = _1169 < _1283;
    assign _1278 = _1239 == _1683;
    assign _1285 = _1278 & _1284;
    assign _1276 = _1172 == _1236;
    assign _1286 = _1276 | _1285;
    assign _1289 = _1171 ? _1288 : _1286;
    assign _1275 = _1124[104:103];
    always @* begin
        case (_1275)
        0:
            _1310 = vdd;
        1:
            _1310 = _1289;
        2:
            _1310 = _1297;
        default:
            _1310 = _1309;
        endcase
    end
    assign _5071 = _1703[1:0];
    assign _5072 = _3446 ? _5071 : _1065;
    assign _150 = _5072;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1065 <= _3653;
        else
            _1065 <= _150;
    end
    assign _1067 = _1065 == _1786;
    assign _1274 = ~ _1067;
    assign _1311 = _1274 | _1310;
    assign _5076 = _4717 ? _3450 : _5074;
    assign _5074 = _3557 ? _3450 : _1059;
    assign _5077 = _2132 ? _5076 : _5074;
    assign _5079 = _3560 ? _1557 : _5077;
    assign _5081 = _3564 ? _1557 : _5079;
    assign _151 = _5081;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1059 <= _1557;
        else
            _1059 <= _151;
    end
    assign _5585 = _5100[7:0];
    assign _5586 = _5585 == _5384;
    assign _5551 = _5100[7:0];
    assign _5552 = _5551 + _5384;
    assign _5553 = { _1794,
                     _5552 };
    assign _5547 = 16'b1010000000000001;
    assign _5545 = _5539[15:1];
    assign _5546 = { _1557,
                     _5545 };
    assign _5548 = _5546 ^ _5547;
    assign _5542 = _5539[15:1];
    assign _5543 = { _1557,
                     _5542 };
    assign _5535 = _5529[15:1];
    assign _5536 = { _1557,
                     _5535 };
    assign _5538 = _5536 ^ _5547;
    assign _5532 = _5529[15:1];
    assign _5533 = { _1557,
                     _5532 };
    assign _5525 = _5519[15:1];
    assign _5526 = { _1557,
                     _5525 };
    assign _5528 = _5526 ^ _5547;
    assign _5522 = _5519[15:1];
    assign _5523 = { _1557,
                     _5522 };
    assign _5515 = _5509[15:1];
    assign _5516 = { _1557,
                     _5515 };
    assign _5518 = _5516 ^ _5547;
    assign _5512 = _5509[15:1];
    assign _5513 = { _1557,
                     _5512 };
    assign _5505 = _5499[15:1];
    assign _5506 = { _1557,
                     _5505 };
    assign _5508 = _5506 ^ _5547;
    assign _5502 = _5499[15:1];
    assign _5503 = { _1557,
                     _5502 };
    assign _5495 = _5489[15:1];
    assign _5496 = { _1557,
                     _5495 };
    assign _5498 = _5496 ^ _5547;
    assign _5492 = _5489[15:1];
    assign _5493 = { _1557,
                     _5492 };
    assign _5485 = _5479[15:1];
    assign _5486 = { _1557,
                     _5485 };
    assign _5488 = _5486 ^ _5547;
    assign _5482 = _5479[15:1];
    assign _5483 = { _1557,
                     _5482 };
    assign _5475 = _5469[15:1];
    assign _5476 = { _1557,
                     _5475 };
    assign _5478 = _5476 ^ _5547;
    assign _5472 = _5469[15:1];
    assign _5473 = { _1557,
                     _5472 };
    assign _5468 = { _1794,
                     _5384 };
    assign _5469 = _5100 ^ _5468;
    assign _5470 = _5469[0:0];
    assign _5479 = _5470 ? _5478 : _5473;
    assign _5480 = _5479[0:0];
    assign _5489 = _5480 ? _5488 : _5483;
    assign _5490 = _5489[0:0];
    assign _5499 = _5490 ? _5498 : _5493;
    assign _5500 = _5499[0:0];
    assign _5509 = _5500 ? _5508 : _5503;
    assign _5510 = _5509[0:0];
    assign _5519 = _5510 ? _5518 : _5513;
    assign _5520 = _5519[0:0];
    assign _5529 = _5520 ? _5528 : _5523;
    assign _5530 = _5529[0:0];
    assign _5539 = _5530 ? _5538 : _5533;
    assign _5540 = _5539[0:0];
    assign _5549 = _5540 ? _5548 : _5543;
    assign _5463 = 8'b00000111;
    assign _5460 = _5455[6:0];
    assign _5462 = { _5460,
                     _1557 };
    assign _5464 = _5462 ^ _5463;
    assign _5457 = _5455[6:0];
    assign _5459 = { _5457,
                     _1557 };
    assign _5450 = _5445[6:0];
    assign _5452 = { _5450,
                     _1557 };
    assign _5454 = _5452 ^ _5463;
    assign _5447 = _5445[6:0];
    assign _5449 = { _5447,
                     _1557 };
    assign _5440 = _5435[6:0];
    assign _5442 = { _5440,
                     _1557 };
    assign _5444 = _5442 ^ _5463;
    assign _5437 = _5435[6:0];
    assign _5439 = { _5437,
                     _1557 };
    assign _5430 = _5425[6:0];
    assign _5432 = { _5430,
                     _1557 };
    assign _5434 = _5432 ^ _5463;
    assign _5427 = _5425[6:0];
    assign _5429 = { _5427,
                     _1557 };
    assign _5420 = _5415[6:0];
    assign _5422 = { _5420,
                     _1557 };
    assign _5424 = _5422 ^ _5463;
    assign _5417 = _5415[6:0];
    assign _5419 = { _5417,
                     _1557 };
    assign _5410 = _5405[6:0];
    assign _5412 = { _5410,
                     _1557 };
    assign _5414 = _5412 ^ _5463;
    assign _5407 = _5405[6:0];
    assign _5409 = { _5407,
                     _1557 };
    assign _5400 = _5395[6:0];
    assign _5402 = { _5400,
                     _1557 };
    assign _5404 = _5402 ^ _5463;
    assign _5397 = _5395[6:0];
    assign _5399 = { _5397,
                     _1557 };
    assign _5390 = _5385[6:0];
    assign _5392 = { _5390,
                     _1557 };
    assign _5394 = _5392 ^ _5463;
    assign _5387 = _5385[6:0];
    assign _5389 = { _5387,
                     _1557 };
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5383 <= _1794;
        else
            _5383 <= _5380;
    end
    assign _5103 = _1045[2:2];
    assign _5384 = _5103 ? _5383 : f_eng_d;
    assign _5102 = _5100[7:0];
    assign _5385 = _5102 ^ _5384;
    assign _5386 = _5385[7:7];
    assign _5395 = _5386 ? _5394 : _5389;
    assign _5396 = _5395[7:7];
    assign _5405 = _5396 ? _5404 : _5399;
    assign _5406 = _5405[7:7];
    assign _5415 = _5406 ? _5414 : _5409;
    assign _5416 = _5415[7:7];
    assign _5425 = _5416 ? _5424 : _5419;
    assign _5426 = _5425[7:7];
    assign _5435 = _5426 ? _5434 : _5429;
    assign _5436 = _5435[7:7];
    assign _5445 = _5436 ? _5444 : _5439;
    assign _5446 = _5445[7:7];
    assign _5455 = _5446 ? _5454 : _5449;
    assign _5456 = _5455[7:7];
    assign _5465 = _5456 ? _5464 : _5459;
    assign _5466 = { _1794,
                     _5465 };
    assign _5096 = _5082 == _1786;
    assign _5099 = _5096 ? _1554 : _1683;
    assign _5557 = _5082 == _3653;
    assign _5559 = _5557 ? _1683 : _5099;
    assign _5555 = _5091 ? _5554 : _4376;
    assign _5560 = _5085 ? _5559 : _5555;
    assign _152 = _5560;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4376 <= _1683;
        else
            _4376 <= _152;
    end
    assign _5576 = _5091 ? _1557 : _5094;
    assign _5572 = f_w_rx_pin[2:2];
    assign _5570 = f_w_rx_op == _3653;
    assign _5571 = _1700 & _5570;
    assign _5573 = _5571 & _5572;
    assign _5568 = _5567 | _281;
    assign _5574 = _5568 | _5573;
    assign _5578 = _5574 ? _3450 : _5576;
    assign _5580 = _5085 ? _1557 : _5578;
    assign _153 = _5580;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5094 <= _1557;
        else
            _5094 <= _153;
    end
    assign _5100 = _5094 ? _5099 : _4376;
    always @* begin
        case (_5082)
        0:
            _5554 = _5100;
        1:
            _5554 = _5466;
        2:
            _5554 = _5549;
        default:
            _5554 = _5553;
        endcase
    end
    assign _5584 = _5554 == _1683;
    assign _5582 = _5082 == _3686;
    assign _5587 = _5582 ? _5586 : _5584;
    assign _5087 = f_act_en & _4562;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5090 <= _1557;
        else
            _5090 <= _5087;
    end
    assign _5086 = _1045[2:2];
    assign _5091 = _5086 ? _5090 : f_eng_push;
    assign _5588 = _5091 ? _5587 : _1055;
    assign _5082 = _1045[1:0];
    assign _5084 = _5082 == _3653;
    assign _5085 = _3446 | _5084;
    assign _5590 = _5085 ? _1557 : _5588;
    assign _154 = _5590;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1055 <= _1557;
        else
            _1055 <= _154;
    end
    assign _5605 = _5597 ^ _5604;
    assign _5613 = _5605 & _5612;
    assign _5615 = _5613 == _1683;
    assign _5592 = ~ _5591;
    assign _5616 = _5592 & _5615;
    assign _5618 = _5616 ? _3450 : _1052;
    assign _5619 = _2146 ? _5618 : _1052;
    assign _5620 = _4717 ? _1052 : _5619;
    assign _5621 = _2132 ? _5620 : _1052;
    assign _5623 = _3560 ? _1557 : _5621;
    assign _5625 = _3564 ? _1557 : _5623;
    assign _155 = _5625;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1052 <= _1557;
        else
            _1052 <= _155;
    end
    assign _5629 = _1769[2:0];
    assign _5626 = _1850[3:0];
    assign _5628 = _5626 == _2683;
    assign _5630 = _5628 ? _5629 : _1045;
    assign _5631 = _4627 ? _5630 : _1045;
    assign _156 = _5631;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1045 <= _1565;
        else
            _1045 <= _156;
    end
    assign _1046 = _1045[1:0];
    assign _1048 = _1046 == _3653;
    assign _1049 = ~ _1048;
    assign _1056 = _1049 ? _1055 : _1052;
    assign _5639 = _364[1:1];
    assign _5640 = ~ _5639;
    assign _5635 = _1850[4:0];
    assign _5637 = _5635 == _3267;
    assign _5632 = _1850[5:5];
    assign _5634 = _5632 == _3450;
    assign _5638 = _5634 & _5637;
    assign _5641 = _5638 & _5640;
    assign _5642 = _5641 ? _1769 : _5611;
    assign _5643 = _4833 ? _5642 : _5611;
    assign _157 = _5643;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5611 <= _1794;
        else
            _5611 <= _157;
    end
    assign _5651 = _364[1:1];
    assign _5652 = ~ _5651;
    assign _5647 = _1850[4:0];
    assign _5649 = _5647 == _3273;
    assign _5644 = _1850[5:5];
    assign _5646 = _5644 == _3450;
    assign _5650 = _5646 & _5649;
    assign _5653 = _5650 & _5652;
    assign _5654 = _5653 ? _1769 : _5608;
    assign _5655 = _4833 ? _5654 : _5608;
    assign _158 = _5655;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5608 <= _1794;
        else
            _5608 <= _158;
    end
    assign _5612 = { _5608,
                     _5611 };
    assign _5663 = _364[1:1];
    assign _5664 = ~ _5663;
    assign _5659 = _1850[4:0];
    assign _5661 = _5659 == _3255;
    assign _5656 = _1850[5:5];
    assign _5658 = _5656 == _3450;
    assign _5662 = _5658 & _5661;
    assign _5665 = _5662 & _5664;
    assign _5666 = _5665 ? _1769 : _5603;
    assign _5667 = _4833 ? _5666 : _5603;
    assign _159 = _5667;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5603 <= _1794;
        else
            _5603 <= _159;
    end
    assign _5675 = _364[1:1];
    assign _5676 = ~ _5675;
    assign _5671 = _1850[4:0];
    assign _5673 = _5671 == _3261;
    assign _5668 = _1850[5:5];
    assign _5670 = _5668 == _3450;
    assign _5674 = _5670 & _5673;
    assign _5677 = _5674 & _5676;
    assign _5678 = _5677 ? _1769 : _5600;
    assign _5679 = _4833 ? _5678 : _5600;
    assign _160 = _5679;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5600 <= _1794;
        else
            _5600 <= _160;
    end
    assign _5604 = { _5600,
                     _5603 };
    assign _5718 = g_crc[31:16];
    assign _5719 = _5718 ^ _5604;
    assign _5720 = _5719 & _5612;
    assign _5722 = _5720 == _1683;
    assign _5693 = _4708 == _5692;
    assign _5694 = ~ _5693;
    assign _5696 = _5686 ? _5695 : g_crc_bad;
    assign _5697 = _2146 ? _5696 : g_crc_bad;
    assign _5698 = _4717 ? g_crc_bad : _5697;
    assign _5699 = _2132 ? _5698 : g_crc_bad;
    assign _5701 = _3560 ? _1557 : _5699;
    assign _161 = _5701;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_crc_bad <= _1557;
        else
            g_crc_bad <= _161;
    end
    assign _5695 = g_crc_bad | _5694;
    assign _5712 = ~ _5695;
    assign _5710 = 6'b000001;
    assign _5711 = g_left == _5710;
    assign _5713 = _5711 ? _5712 : _1042;
    assign _5714 = _5686 ? _5713 : _1042;
    assign _5715 = _2146 ? _5714 : _1042;
    assign _5716 = _4717 ? _1042 : _5715;
    assign _5717 = _2132 ? _5716 : _1042;
    assign _5705 = ~ _3564;
    assign _5703 = ~ _3560;
    assign _5702 = g_rx_push & _5591;
    assign _5704 = _5702 & _5703;
    assign _5706 = _5704 & _5705;
    assign _162 = _5706;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_resid_chk <= _1557;
        else
            g_resid_chk <= _162;
    end
    assign _5723 = g_resid_chk ? _5722 : _5717;
    assign _5725 = _3560 ? _1557 : _5723;
    assign _5727 = _3564 ? _1557 : _5725;
    assign _163 = _5727;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1042 <= _1557;
        else
            _1042 <= _163;
    end
    assign _5731 = _4676 ? _3450 : _5729;
    assign _5729 = _3600 ? _3450 : _1034;
    assign _5732 = _2522 ? _5731 : _5729;
    assign _5734 = _3603 ? _1557 : _5732;
    assign _5736 = _3607 ? _1557 : _5734;
    assign _164 = _5736;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1034 <= _1557;
        else
            _1034 <= _164;
    end
    assign _5751 = _5743 ^ _5750;
    assign _5759 = _5751 & _5758;
    assign _5761 = _5759 == _1683;
    assign _5738 = ~ _5737;
    assign _5762 = _5738 & _5761;
    assign _5764 = _5762 ? _3450 : _1031;
    assign _5765 = _2536 ? _5764 : _1031;
    assign _5766 = _4676 ? _1031 : _5765;
    assign _5767 = _2522 ? _5766 : _1031;
    assign _5769 = _3603 ? _1557 : _5767;
    assign _5771 = _3607 ? _1557 : _5769;
    assign _165 = _5771;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1031 <= _1557;
        else
            _1031 <= _165;
    end
    assign _5779 = _364[0:0];
    assign _5780 = ~ _5779;
    assign _5775 = _1850[4:0];
    assign _5777 = _5775 == _3267;
    assign _5772 = _1850[5:5];
    assign _5774 = _5772 == _1557;
    assign _5778 = _5774 & _5777;
    assign _5781 = _5778 & _5780;
    assign _5782 = _5781 ? _1769 : _5757;
    assign _5783 = _4833 ? _5782 : _5757;
    assign _166 = _5783;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5757 <= _1794;
        else
            _5757 <= _166;
    end
    assign _5791 = _364[0:0];
    assign _5792 = ~ _5791;
    assign _5787 = _1850[4:0];
    assign _5789 = _5787 == _3273;
    assign _5784 = _1850[5:5];
    assign _5786 = _5784 == _1557;
    assign _5790 = _5786 & _5789;
    assign _5793 = _5790 & _5792;
    assign _5794 = _5793 ? _1769 : _5754;
    assign _5795 = _4833 ? _5794 : _5754;
    assign _167 = _5795;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5754 <= _1794;
        else
            _5754 <= _167;
    end
    assign _5758 = { _5754,
                     _5757 };
    assign _5803 = _364[0:0];
    assign _5804 = ~ _5803;
    assign _5799 = _1850[4:0];
    assign _5801 = _5799 == _3255;
    assign _5796 = _1850[5:5];
    assign _5798 = _5796 == _1557;
    assign _5802 = _5798 & _5801;
    assign _5805 = _5802 & _5804;
    assign _5806 = _5805 ? _1769 : _5749;
    assign _5807 = _4833 ? _5806 : _5749;
    assign _168 = _5807;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5749 <= _1794;
        else
            _5749 <= _168;
    end
    assign _5815 = _364[0:0];
    assign _5816 = ~ _5815;
    assign _5811 = _1850[4:0];
    assign _5813 = _5811 == _3261;
    assign _5808 = _1850[5:5];
    assign _5810 = _5808 == _1557;
    assign _5814 = _5810 & _5813;
    assign _5817 = _5814 & _5816;
    assign _5818 = _5817 ? _1769 : _5746;
    assign _5819 = _4833 ? _5818 : _5746;
    assign _169 = _5819;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5746 <= _1794;
        else
            _5746 <= _169;
    end
    assign _5750 = { _5746,
                     _5749 };
    assign _5858 = g_crc_0[31:16];
    assign _5859 = _5858 ^ _5750;
    assign _5860 = _5859 & _5758;
    assign _5862 = _5860 == _1683;
    assign _5833 = _4667 == _5832;
    assign _5834 = ~ _5833;
    assign _5836 = _5826 ? _5835 : g_crc_bad_0;
    assign _5837 = _2536 ? _5836 : g_crc_bad_0;
    assign _5838 = _4676 ? g_crc_bad_0 : _5837;
    assign _5839 = _2522 ? _5838 : g_crc_bad_0;
    assign _5841 = _3603 ? _1557 : _5839;
    assign _170 = _5841;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_crc_bad_0 <= _1557;
        else
            g_crc_bad_0 <= _170;
    end
    assign _5835 = g_crc_bad_0 | _5834;
    assign _5852 = ~ _5835;
    assign _5851 = g_left_0 == _5710;
    assign _5853 = _5851 ? _5852 : _1028;
    assign _5854 = _5826 ? _5853 : _1028;
    assign _5855 = _2536 ? _5854 : _1028;
    assign _5856 = _4676 ? _1028 : _5855;
    assign _5857 = _2522 ? _5856 : _1028;
    assign _5845 = ~ _3607;
    assign _5843 = ~ _3603;
    assign _5842 = g_rx_push_0 & _5737;
    assign _5844 = _5842 & _5843;
    assign _5846 = _5844 & _5845;
    assign _171 = _5846;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_resid_chk_0 <= _1557;
        else
            g_resid_chk_0 <= _171;
    end
    assign _5863 = g_resid_chk_0 ? _5862 : _5857;
    assign _5865 = _3603 ? _1557 : _5863;
    assign _5867 = _3607 ? _1557 : _5865;
    assign _172 = _5867;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1028 <= _1557;
        else
            _1028 <= _172;
    end
    assign _5869 = _4522 == _2734;
    assign _5870 = _5869 ? _1769 : _1018;
    assign _5871 = _4520 ? _5870 : _1018;
    assign _173 = _5871;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1018 <= _1794;
        else
            _1018 <= _173;
    end
    assign _1019 = _1018[6:0];
    assign _1015 = f_rx_sr[7:1];
    assign _1020 = _1015 == _1019;
    assign _1011 = _997[7:7];
    assign _1009 = _997[6:6];
    assign _1007 = _997[5:5];
    assign _1005 = _997[4:4];
    assign _1003 = _997[3:3];
    assign _1001 = _997[2:2];
    assign _999 = _997[1:1];
    assign _5886 = f_w_rx_op == _1786;
    assign _5884 = f_w_rx_op == _1785;
    assign _5887 = _5884 | _5886;
    assign _5888 = _1700 & _5887;
    assign _5964 = _5888 ? _5963 : _1794;
    assign _5966 = _5882 ? _1794 : _5964;
    assign _174 = _5966;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _997 <= _1794;
        else
            _997 <= _174;
    end
    assign _998 = _997[0:0];
    assign _1000 = _998 ^ _999;
    assign _1002 = _1000 ^ _1001;
    assign _1004 = _1002 ^ _1003;
    assign _1006 = _1004 ^ _1005;
    assign _1008 = _1006 ^ _1007;
    assign _1010 = _1008 ^ _1009;
    assign _1012 = _1010 ^ _1011;
    assign _5878 = f_w_rx_pin[1:1];
    assign _5877 = f_w_rx_op == _3686;
    assign _5879 = _5877 & _5878;
    assign _5874 = f_w_rx_pin[2:2];
    assign _5873 = f_w_rx_op == _3653;
    assign _5875 = _5873 & _5874;
    assign _5880 = _5875 | _5879;
    assign _5881 = _1700 & _5880;
    assign _5882 = _3446 | _5881;
    assign _5968 = _5882 ? _1557 : _1013;
    assign _175 = _5968;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _994 <= _1557;
        else
            _994 <= _175;
    end
    assign _1013 = _994 ^ _1012;
    assign _990 = f_rx_sr[7:7];
    assign _988 = f_rx_sr[6:6];
    assign _986 = f_rx_sr[5:5];
    assign _984 = f_rx_sr[4:4];
    assign _982 = f_rx_sr[3:3];
    assign _980 = f_rx_sr[2:2];
    assign _978 = f_rx_sr[1:1];
    assign _977 = f_rx_sr[0:0];
    assign _979 = _977 ^ _978;
    assign _981 = _979 ^ _980;
    assign _983 = _981 ^ _982;
    assign _985 = _983 ^ _984;
    assign _987 = _985 ^ _986;
    assign _989 = _987 ^ _988;
    assign _991 = _989 ^ _990;
    assign _976 = _471[3:3];
    assign f_flag6 = _976 ? _1013 : _991;
    assign _6007 = f_rx_used + _5710;
    assign _6005 = f_rx_used - _5710;
    assign _6008 = _3134 ? _6007 : _6005;
    assign _6001 = f_rx_rc - _5710;
    assign _6002 = _3153 ? _6001 : f_rx_rc;
    assign _5997 = ~ _281;
    assign _5990 = ~ f_eng_push;
    assign _5991 = _5567 & _5990;
    assign _5979 = _5567 & f_eng_push;
    assign _5978 = _5977 | _5567;
    assign _5980 = _4482 ? _5979 : _5978;
    assign _5973 = ~ _4482;
    assign _5974 = _5973 & _5567;
    assign _5981 = f_eng_wait ? _5980 : _5974;
    assign _5970 = ~ f_eng_push;
    assign _5969 = ~ f_eng_wait;
    assign _5971 = _5969 & _5970;
    assign _5972 = _281 | _5971;
    assign _5983 = _5972 ? _1557 : _5981;
    assign _176 = _5983;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5977 <= _1557;
        else
            _5977 <= _176;
    end
    assign _5992 = _5977 | _5991;
    assign _5989 = f_eng_wait & _4482;
    assign _5993 = _5989 & _5992;
    assign _5986 = ~ f_eng_push;
    assign _5987 = _5986 | _4482;
    assign _5563 = f_w_rx_pin[1:1];
    assign _5561 = ~ f_entry_now;
    assign _5562 = _4460 & _5561;
    assign _5564 = _5562 & _5563;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5567 <= _1557;
        else
            _5567 <= _5564;
    end
    assign _5984 = ~ f_eng_wait;
    assign _5985 = _5984 & _5567;
    assign _5988 = _5985 & _5987;
    assign _5994 = _5988 | _5993;
    assign _177 = _5994;
    assign _5998 = _177 & _5997;
    assign _5996 = ~ _5995;
    assign _5999 = _5996 | _5998;
    assign _6010 = _5999 ? _6009 : _6002;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6013 <= _8716;
        else
            _6013 <= _6010;
    end
    assign f_rx_rc = _6013;
    assign _3151 = f_rx_rc == _8716;
    assign _3152 = ~ _3151;
    assign _6015 = _1753 == _3403;
    assign _4945 = _1740 & _1745;
    assign _4946 = _4945 & _1750;
    assign _6016 = _4946 & _6015;
    assign _6019 = _6016 ? _3450 : _1557;
    assign _179 = _6019;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3149 <= _1557;
        else
            _3149 <= _179;
    end
    assign _3153 = _3149 & _3152;
    assign _3133 = ~ _281;
    assign _3131 = ~ _975;
    assign _6026 = ~ _6025;
    assign _6022 = f_eng_wait | f_eng_push;
    assign _6020 = _4416 | _4419;
    assign _6021 = _4383 | _6020;
    assign _6023 = _6021 | _6022;
    assign _6027 = _6023 & _6026;
    assign f_rx_push = _6027;
    assign _3132 = f_rx_push & _3131;
    assign _3134 = _3132 & _3133;
    assign _6003 = _3134 ^ _3153;
    assign _6009 = _6003 ? _6008 : f_rx_used;
    assign _6028 = _281 ? _6002 : _6009;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6031 <= _8716;
        else
            _6031 <= _6028;
    end
    assign f_rx_used = _6031;
    assign _975 = f_rx_used == _3681;
    assign _971 = f_rx_sr[0:0];
    assign _6051 = f_tx_sr[7:1];
    assign _6052 = { vdd,
                     _6051 };
    assign _6047 = f_tx_sr[7:4];
    assign _6048 = { _2683,
                     _6047 };
    assign _6044 = f_tx_sr[7:2];
    assign _6045 = { _3686,
                     _6044 };
    assign _6041 = f_tx_sr[7:1];
    assign _6042 = { vdd,
                     _6041 };
    assign _3518 = f_w_rx_pin[1:0];
    assign _3511 = f_w_rx_op == _3653;
    assign _3519 = _3511 ? _3518 : _3653;
    always @* begin
        case (_3519)
        0:
            _6050 = _6042;
        1:
            _6050 = _6045;
        2:
            _6050 = _6048;
        default:
            _6050 = _1792;
        endcase
    end
    assign _6053 = f_entry_now ? _6052 : _6050;
    assign _6039 = _5380[7:7];
    assign _6038 = _5380[6:6];
    assign _6037 = _5380[5:5];
    assign _6036 = _5380[4:4];
    assign _6035 = _5380[3:3];
    assign _6034 = _5380[2:2];
    assign _6033 = _5380[1:1];
    assign _6032 = _5380[0:0];
    assign _6040 = { _6032,
                     _6033,
                     _6034,
                     _6035,
                     _6036,
                     _6037,
                     _6038,
                     _6039 };
    assign _5380 = f_tx_empty ? _1792 : _5378;
    always @* begin
        case (f_a_tx_op)
        0:
            _6054 = f_tx_sr;
        1:
            _6054 = _5380;
        2:
            _6054 = _6040;
        default:
            _6054 = _6053;
        endcase
    end
    assign _6055 = f_act_en ? _6054 : f_tx_sr;
    assign _182 = _6055;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tx_sr <= _1794;
        else
            f_tx_sr <= _182;
    end
    assign _967 = f_tx_sr[0:0];
    assign _6056 = 8'b00001000;
    assign _6060 = _4522 == _2683;
    assign _6061 = _6060 ? _1769 : _6058;
    assign _6062 = _4520 ? _6061 : _6058;
    assign _183 = _6062;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6058 <= _6056;
        else
            _6058 <= _183;
    end
    assign _6083 = _961 + _3520;
    assign _6067 = _4522 == _2689;
    assign _6068 = _6067 ? _1769 : _6065;
    assign _6069 = _4520 ? _6068 : _6065;
    assign _184 = _6069;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6065 <= _5463;
        else
            _6065 <= _184;
    end
    assign _6081 = _1703[7:7];
    assign _6084 = _6081 ? _6083 : _6065;
    assign _6080 = _961 - _3520;
    assign _6076 = _617[30:29];
    assign _6075 = _577[30:29];
    assign _6077 = _603 ? _6076 : _6075;
    assign _6073 = _1136[99:98];
    assign _6072 = _1130[99:98];
    assign _6071 = _1124[99:98];
    assign _6070 = _496[99:98];
    always @* begin
        case (f_winner)
        0:
            _6074 = _6070;
        1:
            _6074 = _6071;
        2:
            _6074 = _6072;
        default:
            _6074 = _6073;
        endcase
    end
    assign _6078 = f_entry_now ? _6077 : _6074;
    always @* begin
        case (_6078)
        0:
            _6085 = _961;
        1:
            _6085 = _6080;
        2:
            _6085 = _6084;
        default:
            _6085 = _6058;
        endcase
    end
    assign _6086 = f_act_en ? _6085 : _961;
    assign _185 = _6086;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _961 <= _1794;
        else
            _961 <= _185;
    end
    assign _963 = _961 == _1794;
    assign f_tx_head_mark = _5377[8:8];
    assign _6093 = ~ f_tx_empty;
    assign _6095 = _6093 & f_tx_head_mark;
    assign _6090 = f_a_tx_op == _1786;
    assign _6088 = f_a_tx_op == _1785;
    assign _6091 = _6088 | _6090;
    assign _6092 = f_act_en & _6091;
    assign _6096 = _6092 ? _6095 : f_tx_last;
    assign _186 = _6096;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tx_last <= _1557;
        else
            f_tx_last <= _186;
    end
    assign _1267 = _1124[62:62];
    assign _1266 = _1264 == _2759;
    assign _1268 = _1266 & _1267;
    assign _1269 = _1268 & f_tx_last;
    assign _1270 = ~ _1269;
    assign _1264 = _1124[61:58];
    always @* begin
        case (_1264)
        0:
            _1271 = _1270;
        1:
            _1271 = _963;
        2:
            _1271 = _967;
        3:
            _1271 = _971;
        4:
            _1271 = f_tx_empty;
        5:
            _1271 = _975;
        6:
            _1271 = f_flag6;
        7:
            _1271 = _1020;
        8:
            _1271 = _1025;
        9:
            _1271 = _1028;
        10:
            _1271 = _1031;
        11:
            _1271 = _1034;
        12:
            _1271 = _1039;
        13:
            _1271 = _1042;
        14:
            _1271 = _1056;
        default:
            _1271 = _1059;
        endcase
    end
    assign _1272 = _1271 ^ _1267;
    assign _1259 = _1124[57:42];
    assign _1261 = _1259 == _1554;
    assign _1249 = f_shadow1[105:90];
    assign _1247 = _392[105:90];
    assign _1246 = _491[105:90];
    assign _1244 = f_beat_r == _3385;
    assign _1245 = f_in_fetch & _1244;
    assign _1248 = _1245 ? _1247 : _1246;
    assign _1250 = _545 ? _1249 : _1248;
    assign _1251 = { gnd,
                     _1250 };
    assign _1252 = _1251 + _1232;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1255 <= _1638;
        else
            _1255 <= _1252;
    end
    assign _1256 = _1255 < _1172;
    assign _1257 = ~ _1256;
    assign _1239 = _1124[41:26];
    assign _1241 = _1239 == _1683;
    assign _1232 = { _1615,
                     _1231 };
    assign _1182 = f_shadow1[89:74];
    assign _1177 = _392[89:74];
    assign _1176 = _491[89:74];
    assign _1174 = f_beat_r == _3385;
    assign _1175 = f_in_fetch & _1174;
    assign _1178 = _1175 ? _1177 : _1176;
    assign _1183 = _545 ? _1182 : _1178;
    assign _1184 = { gnd,
                     _1183 };
    assign _1233 = _1184 + _1232;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1236 <= _1638;
        else
            _1236 <= _1233;
    end
    assign _1172 = { gnd,
                     _1169 };
    assign _1237 = _1172 < _1236;
    assign _1238 = ~ _1237;
    assign _1242 = _1238 | _1241;
    assign _1258 = _1242 & _1257;
    assign _6128 = { _1572,
                     _6127 };
    assign _6121 = _582 & f_tick;
    assign _6122 = { _8248,
                     _6121 };
    assign _6118 = _532 + _8245;
    assign _6114 = _532 == _1554;
    assign _6115 = ~ _6114;
    assign _6116 = f_tick & _6115;
    assign _6119 = _6116 ? _6118 : _532;
    assign _6111 = f_ent_rst[2:2];
    assign _6112 = f_pre_fix & _6111;
    assign _6123 = _6112 ? _6122 : _6119;
    assign _6106 = f_a_rst[2:2];
    assign _6107 = f_act_en & _6106;
    assign _6129 = _6107 ? _6128 : _6123;
    assign _6131 = _3446 ? _1683 : _6129;
    assign _187 = _6131;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _532 <= _1683;
        else
            _532 <= _187;
    end
    assign _1533 = _1503[0:0];
    assign _1535 = _1533 ? _909 : _1565;
    assign _1530 = _1503[1:1];
    assign _1532 = _1530 ? _875 : _1565;
    assign _1536 = _1532 < _1535;
    assign _1537 = _1536 ? _1535 : _1532;
    assign _1525 = _1503[2:2];
    assign _1527 = _1525 ? _839 : _1565;
    assign _1522 = _1503[3:3];
    assign _1524 = _1522 ? _805 : _1565;
    assign _1528 = _1524 < _1527;
    assign _1529 = _1528 ? _1527 : _1524;
    assign _1538 = _1529 < _1537;
    assign _1539 = _1538 ? _1537 : _1529;
    assign _1515 = _1503[4:4];
    assign _1517 = _1515 ? _767 : _1565;
    assign _1512 = _1503[5:5];
    assign _1514 = _1512 ? _733 : _1565;
    assign _1518 = _1514 < _1517;
    assign _1519 = _1518 ? _1517 : _1514;
    assign _1507 = _1503[6:6];
    assign _1509 = _1507 ? _697 : _1565;
    assign _6132 = f_pf_got[1:0];
    assign _6134 = _6132 == _3686;
    assign _6135 = f_pf_infl & _6134;
    assign _6136 = _6135 ? _392 : f_shadow3;
    assign _188 = _6136;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_shadow3 <= _1872;
        else
            f_shadow3 <= _188;
    end
    assign _1501 = f_pf_infl ? _392 : f_shadow3;
    assign _1502 = _1501[39:32];
    assign _1496 = _392[39:32];
    assign _1495 = _485[39:32];
    assign _1493 = f_beat_r == _3397;
    assign _1494 = f_in_fetch & _1493;
    assign _1497 = _1494 ? _1496 : _1495;
    assign _1503 = _545 ? _1502 : _1497;
    assign _1504 = _1503[7:7];
    assign _1506 = _1504 ? _663 : _1565;
    assign _1510 = _1506 < _1509;
    assign _1511 = _1510 ? _1509 : _1506;
    assign _1520 = _1511 < _1519;
    assign _1521 = _1520 ? _1519 : _1511;
    assign _1540 = _1521 < _1539;
    assign _1541 = _1540 ? _1539 : _1521;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_adjage3 <= _1565;
        else
            f_adjage3 <= _1541;
    end
    assign _1389 = _1359[0:0];
    assign _1391 = _1389 ? _909 : _1565;
    assign _1386 = _1359[1:1];
    assign _1388 = _1386 ? _875 : _1565;
    assign _1392 = _1388 < _1391;
    assign _1393 = _1392 ? _1391 : _1388;
    assign _1381 = _1359[2:2];
    assign _1383 = _1381 ? _839 : _1565;
    assign _1378 = _1359[3:3];
    assign _1380 = _1378 ? _805 : _1565;
    assign _1384 = _1380 < _1383;
    assign _1385 = _1384 ? _1383 : _1380;
    assign _1394 = _1385 < _1393;
    assign _1395 = _1394 ? _1393 : _1385;
    assign _1371 = _1359[4:4];
    assign _1373 = _1371 ? _767 : _1565;
    assign _1368 = _1359[5:5];
    assign _1370 = _1368 ? _733 : _1565;
    assign _1374 = _1370 < _1373;
    assign _1375 = _1374 ? _1373 : _1370;
    assign _1363 = _1359[6:6];
    assign _1365 = _1363 ? _697 : _1565;
    assign _1358 = f_shadow2[55:48];
    assign _1356 = _392[55:48];
    assign _6137 = f_pf_got[1:0];
    assign _6139 = _6137 == _1786;
    assign _6140 = f_pf_infl & _6139;
    assign _6141 = _6140 ? _392 : f_shadow2;
    assign _189 = _6141;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_shadow2 <= _1872;
        else
            f_shadow2 <= _189;
    end
    assign _6144 = f_beat_r == _3391;
    assign _6145 = _6144 ? _392 : _488;
    assign _6146 = _545 ? f_shadow2 : _6145;
    assign _6142 = _429 == _1785;
    assign _6147 = _6142 ? _6146 : _488;
    assign _190 = _6147;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _488 <= _1872;
        else
            _488 <= _190;
    end
    assign _1355 = _488[55:48];
    assign _1353 = f_beat_r == _3391;
    assign _1354 = f_in_fetch & _1353;
    assign _1357 = _1354 ? _1356 : _1355;
    assign _1359 = _545 ? _1358 : _1357;
    assign _1360 = _1359[7:7];
    assign _1362 = _1360 ? _663 : _1565;
    assign _1366 = _1362 < _1365;
    assign _1367 = _1366 ? _1365 : _1362;
    assign _1376 = _1367 < _1375;
    assign _1377 = _1376 ? _1375 : _1367;
    assign _1396 = _1377 < _1395;
    assign _1397 = _1396 ? _1395 : _1377;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_adjage2 <= _1565;
        else
            f_adjage2 <= _1397;
    end
    assign _1223 = _1193[0:0];
    assign _1225 = _1223 ? _909 : _1565;
    assign _1220 = _1193[1:1];
    assign _1222 = _1220 ? _875 : _1565;
    assign _1226 = _1222 < _1225;
    assign _1227 = _1226 ? _1225 : _1222;
    assign _1215 = _1193[2:2];
    assign _1217 = _1215 ? _839 : _1565;
    assign _1212 = _1193[3:3];
    assign _1214 = _1212 ? _805 : _1565;
    assign _1218 = _1214 < _1217;
    assign _1219 = _1218 ? _1217 : _1214;
    assign _1228 = _1219 < _1227;
    assign _1229 = _1228 ? _1227 : _1219;
    assign _1205 = _1193[4:4];
    assign _1207 = _1205 ? _767 : _1565;
    assign _1202 = _1193[5:5];
    assign _1204 = _1202 ? _733 : _1565;
    assign _1208 = _1204 < _1207;
    assign _1209 = _1208 ? _1207 : _1204;
    assign _1197 = _1193[6:6];
    assign _1199 = _1197 ? _697 : _1565;
    assign _1192 = f_shadow1[71:64];
    assign _1190 = _392[71:64];
    assign _6148 = f_pf_got[1:0];
    assign _6150 = _6148 == _1785;
    assign _6151 = f_pf_infl & _6150;
    assign _6152 = _6151 ? _392 : f_shadow1;
    assign _191 = _6152;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_shadow1 <= _1872;
        else
            f_shadow1 <= _191;
    end
    assign _6155 = f_beat_r == _3385;
    assign _6156 = _6155 ? _392 : _491;
    assign _6157 = _545 ? f_shadow1 : _6156;
    assign _6153 = _429 == _1785;
    assign _6158 = _6153 ? _6157 : _491;
    assign _192 = _6158;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _491 <= _1872;
        else
            _491 <= _192;
    end
    assign _1189 = _491[71:64];
    assign _1187 = f_beat_r == _3385;
    assign _1188 = f_in_fetch & _1187;
    assign _1191 = _1188 ? _1190 : _1189;
    assign _1193 = _545 ? _1192 : _1191;
    assign _1194 = _1193[7:7];
    assign _1196 = _1194 ? _663 : _1565;
    assign _1200 = _1196 < _1199;
    assign _1201 = _1200 ? _1199 : _1196;
    assign _1210 = _1201 < _1209;
    assign _1211 = _1210 ? _1209 : _1201;
    assign _1230 = _1211 < _1229;
    assign _1231 = _1230 ? _1229 : _1211;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_adjage1 <= _1565;
        else
            f_adjage1 <= _1231;
    end
    assign _906 = _582 & f_tick;
    assign _907 = { _3653,
                    _906 };
    assign _903 = { _3653,
                    f_tick };
    assign _900 = f_tage0 + _3379;
    assign _6160 = _429 == _1786;
    assign _6162 = _6160 ? _1565 : f_tage0;
    assign _6159 = _429 == _1785;
    assign _6163 = _6159 ? _908 : _6162;
    assign _193 = _6163;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage0 <= _1565;
        else
            f_tage0 <= _193;
    end
    assign _895 = f_tage0 == _3415;
    assign _896 = ~ _895;
    assign _890 = f_changed[0:0];
    assign _897 = _890 & _896;
    assign _898 = _897 & f_tick;
    assign _901 = _898 ? _900 : f_tage0;
    assign _887 = f_changed[0:0];
    assign _888 = ~ _887;
    assign _886 = f_chg_now[0:0];
    assign _889 = _886 & _888;
    assign _904 = _889 ? _903 : _901;
    assign _883 = f_changed[0:0];
    assign _882 = f_chg_now[0:0];
    assign _884 = _882 | _883;
    assign _885 = f_pre_fix & _884;
    assign _908 = _885 ? _907 : _904;
    assign _879 = f_changed_all[0:0];
    assign _880 = f_in_fetch & _879;
    assign _909 = _880 ? _908 : _1565;
    assign _877 = _566[0:0];
    assign _910 = _877 ? _909 : _1565;
    assign _872 = _582 & f_tick;
    assign _873 = { _3653,
                    _872 };
    assign _869 = { _3653,
                    f_tick };
    assign _866 = f_tage1 + _3379;
    assign _6165 = _429 == _1786;
    assign _6167 = _6165 ? _1565 : f_tage1;
    assign _6164 = _429 == _1785;
    assign _6168 = _6164 ? _874 : _6167;
    assign _194 = _6168;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage1 <= _1565;
        else
            f_tage1 <= _194;
    end
    assign _861 = f_tage1 == _3415;
    assign _862 = ~ _861;
    assign _856 = f_changed[1:1];
    assign _863 = _856 & _862;
    assign _864 = _863 & f_tick;
    assign _867 = _864 ? _866 : f_tage1;
    assign _853 = f_changed[1:1];
    assign _854 = ~ _853;
    assign _852 = f_chg_now[1:1];
    assign _855 = _852 & _854;
    assign _870 = _855 ? _869 : _867;
    assign _849 = f_changed[1:1];
    assign _848 = f_chg_now[1:1];
    assign _850 = _848 | _849;
    assign _851 = f_pre_fix & _850;
    assign _874 = _851 ? _873 : _870;
    assign _845 = f_changed_all[1:1];
    assign _846 = f_in_fetch & _845;
    assign _875 = _846 ? _874 : _1565;
    assign _843 = _566[1:1];
    assign _876 = _843 ? _875 : _1565;
    assign _911 = _876 < _910;
    assign _912 = _911 ? _910 : _876;
    assign _836 = _582 & f_tick;
    assign _837 = { _3653,
                    _836 };
    assign _833 = { _3653,
                    f_tick };
    assign _830 = f_tage2 + _3379;
    assign _6170 = _429 == _1786;
    assign _6172 = _6170 ? _1565 : f_tage2;
    assign _6169 = _429 == _1785;
    assign _6173 = _6169 ? _838 : _6172;
    assign _195 = _6173;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage2 <= _1565;
        else
            f_tage2 <= _195;
    end
    assign _825 = f_tage2 == _3415;
    assign _826 = ~ _825;
    assign _820 = f_changed[2:2];
    assign _827 = _820 & _826;
    assign _828 = _827 & f_tick;
    assign _831 = _828 ? _830 : f_tage2;
    assign _817 = f_changed[2:2];
    assign _818 = ~ _817;
    assign _816 = f_chg_now[2:2];
    assign _819 = _816 & _818;
    assign _834 = _819 ? _833 : _831;
    assign _813 = f_changed[2:2];
    assign _812 = f_chg_now[2:2];
    assign _814 = _812 | _813;
    assign _815 = f_pre_fix & _814;
    assign _838 = _815 ? _837 : _834;
    assign _809 = f_changed_all[2:2];
    assign _810 = f_in_fetch & _809;
    assign _839 = _810 ? _838 : _1565;
    assign _807 = _566[2:2];
    assign _840 = _807 ? _839 : _1565;
    assign _802 = _582 & f_tick;
    assign _803 = { _3653,
                    _802 };
    assign _799 = { _3653,
                    f_tick };
    assign _796 = f_tage3 + _3379;
    assign _6175 = _429 == _1786;
    assign _6177 = _6175 ? _1565 : f_tage3;
    assign _6174 = _429 == _1785;
    assign _6178 = _6174 ? _804 : _6177;
    assign _196 = _6178;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage3 <= _1565;
        else
            f_tage3 <= _196;
    end
    assign _791 = f_tage3 == _3415;
    assign _792 = ~ _791;
    assign _786 = f_changed[3:3];
    assign _793 = _786 & _792;
    assign _794 = _793 & f_tick;
    assign _797 = _794 ? _796 : f_tage3;
    assign _783 = f_changed[3:3];
    assign _784 = ~ _783;
    assign _782 = f_chg_now[3:3];
    assign _785 = _782 & _784;
    assign _800 = _785 ? _799 : _797;
    assign _779 = f_changed[3:3];
    assign _778 = f_chg_now[3:3];
    assign _780 = _778 | _779;
    assign _781 = f_pre_fix & _780;
    assign _804 = _781 ? _803 : _800;
    assign _775 = f_changed_all[3:3];
    assign _776 = f_in_fetch & _775;
    assign _805 = _776 ? _804 : _1565;
    assign _773 = _566[3:3];
    assign _806 = _773 ? _805 : _1565;
    assign _841 = _806 < _840;
    assign _842 = _841 ? _840 : _806;
    assign _913 = _842 < _912;
    assign _914 = _913 ? _912 : _842;
    assign _764 = _582 & f_tick;
    assign _765 = { _3653,
                    _764 };
    assign _761 = { _3653,
                    f_tick };
    assign _758 = f_tage4 + _3379;
    assign _6180 = _429 == _1786;
    assign _6182 = _6180 ? _1565 : f_tage4;
    assign _6179 = _429 == _1785;
    assign _6183 = _6179 ? _766 : _6182;
    assign _197 = _6183;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage4 <= _1565;
        else
            f_tage4 <= _197;
    end
    assign _753 = f_tage4 == _3415;
    assign _754 = ~ _753;
    assign _748 = f_changed[4:4];
    assign _755 = _748 & _754;
    assign _756 = _755 & f_tick;
    assign _759 = _756 ? _758 : f_tage4;
    assign _745 = f_changed[4:4];
    assign _746 = ~ _745;
    assign _744 = f_chg_now[4:4];
    assign _747 = _744 & _746;
    assign _762 = _747 ? _761 : _759;
    assign _741 = f_changed[4:4];
    assign _740 = f_chg_now[4:4];
    assign _742 = _740 | _741;
    assign _743 = f_pre_fix & _742;
    assign _766 = _743 ? _765 : _762;
    assign _737 = f_changed_all[4:4];
    assign _738 = f_in_fetch & _737;
    assign _767 = _738 ? _766 : _1565;
    assign _735 = _566[4:4];
    assign _768 = _735 ? _767 : _1565;
    assign _730 = _582 & f_tick;
    assign _731 = { _3653,
                    _730 };
    assign _727 = { _3653,
                    f_tick };
    assign _724 = f_tage5 + _3379;
    assign _6185 = _429 == _1786;
    assign _6187 = _6185 ? _1565 : f_tage5;
    assign _6184 = _429 == _1785;
    assign _6188 = _6184 ? _732 : _6187;
    assign _198 = _6188;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage5 <= _1565;
        else
            f_tage5 <= _198;
    end
    assign _719 = f_tage5 == _3415;
    assign _720 = ~ _719;
    assign _714 = f_changed[5:5];
    assign _721 = _714 & _720;
    assign _722 = _721 & f_tick;
    assign _725 = _722 ? _724 : f_tage5;
    assign _711 = f_changed[5:5];
    assign _712 = ~ _711;
    assign _710 = f_chg_now[5:5];
    assign _713 = _710 & _712;
    assign _728 = _713 ? _727 : _725;
    assign _707 = f_changed[5:5];
    assign _706 = f_chg_now[5:5];
    assign _708 = _706 | _707;
    assign _709 = f_pre_fix & _708;
    assign _732 = _709 ? _731 : _728;
    assign _703 = f_changed_all[5:5];
    assign _704 = f_in_fetch & _703;
    assign _733 = _704 ? _732 : _1565;
    assign _701 = _566[5:5];
    assign _734 = _701 ? _733 : _1565;
    assign _769 = _734 < _768;
    assign _770 = _769 ? _768 : _734;
    assign _694 = _582 & f_tick;
    assign _695 = { _3653,
                    _694 };
    assign _691 = { _3653,
                    f_tick };
    assign _688 = f_tage6 + _3379;
    assign _6190 = _429 == _1786;
    assign _6192 = _6190 ? _1565 : f_tage6;
    assign _6189 = _429 == _1785;
    assign _6193 = _6189 ? _696 : _6192;
    assign _199 = _6193;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage6 <= _1565;
        else
            f_tage6 <= _199;
    end
    assign _683 = f_tage6 == _3415;
    assign _684 = ~ _683;
    assign _678 = f_changed[6:6];
    assign _685 = _678 & _684;
    assign _686 = _685 & f_tick;
    assign _689 = _686 ? _688 : f_tage6;
    assign _675 = f_changed[6:6];
    assign _676 = ~ _675;
    assign _674 = f_chg_now[6:6];
    assign _677 = _674 & _676;
    assign _692 = _677 ? _691 : _689;
    assign _671 = f_changed[6:6];
    assign _670 = f_chg_now[6:6];
    assign _672 = _670 | _671;
    assign _673 = f_pre_fix & _672;
    assign _696 = _673 ? _695 : _692;
    assign _667 = f_changed_all[6:6];
    assign _668 = f_in_fetch & _667;
    assign _697 = _668 ? _696 : _1565;
    assign _665 = _566[6:6];
    assign _698 = _665 ? _697 : _1565;
    assign _660 = _582 & f_tick;
    assign _661 = { _3653,
                    _660 };
    assign _657 = { _3653,
                    f_tick };
    assign _654 = f_tage7 + _3379;
    assign _6195 = _429 == _1786;
    assign _6197 = _6195 ? _1565 : f_tage7;
    assign _6194 = _429 == _1785;
    assign _6198 = _6194 ? _662 : _6197;
    assign _200 = _6198;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_tage7 <= _1565;
        else
            f_tage7 <= _200;
    end
    assign _637 = f_tage7 == _3415;
    assign _638 = ~ _637;
    assign _632 = f_changed[7:7];
    assign _639 = _632 & _638;
    assign _652 = _639 & f_tick;
    assign _655 = _652 ? _654 : f_tage7;
    assign _629 = f_changed[7:7];
    assign _630 = ~ _629;
    assign _628 = f_chg_now[7:7];
    assign _631 = _628 & _630;
    assign _658 = _631 ? _657 : _655;
    assign _625 = f_changed[7:7];
    assign _624 = f_chg_now[7:7];
    assign _626 = _624 | _625;
    assign _627 = f_pre_fix & _626;
    assign _662 = _627 ? _661 : _658;
    assign _569 = f_changed_all[7:7];
    assign _570 = f_in_fetch & _569;
    assign _663 = _570 ? _662 : _1565;
    assign _565 = f_shadow0[87:80];
    assign _563 = _392[87:80];
    assign _6205 = f_shadow0[63:0];
    assign _6204 = _494[63:0];
    assign _6206 = _615 ? _6205 : _6204;
    assign _6203 = f_shadow0[127:64];
    assign _6207 = { _6203,
                     _6206 };
    assign _6201 = f_beat_r == _3379;
    assign _6202 = _6201 ? _392 : _494;
    assign _6208 = _545 ? _6207 : _6202;
    assign _6199 = _429 == _1785;
    assign _6209 = _6199 ? _6208 : _494;
    assign _201 = _6209;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _494 <= _1872;
        else
            _494 <= _201;
    end
    assign _562 = _494[87:80];
    assign _560 = f_beat_r == _3379;
    assign _561 = f_in_fetch & _560;
    assign _564 = _561 ? _563 : _562;
    assign _566 = _545 ? _565 : _564;
    assign _567 = _566[7:7];
    assign _664 = _567 ? _663 : _1565;
    assign _699 = _664 < _698;
    assign _700 = _699 ? _698 : _664;
    assign _771 = _700 < _770;
    assign _772 = _771 ? _770 : _700;
    assign _915 = _772 < _914;
    assign _916 = _915 ? _914 : _772;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_adjage0 <= _1565;
        else
            f_adjage0 <= _916;
    end
    always @* begin
        case (f_winner)
        0:
            _6125 = f_adjage0;
        1:
            _6125 = f_adjage1;
        2:
            _6125 = f_adjage2;
        default:
            _6125 = f_adjage3;
        endcase
    end
    assign _6127 = f_entry_now ? _1565 : _6125;
    assign _8190 = { _1572,
                     _6127 };
    assign _8186 = _582 & f_tick;
    assign _8187 = { _8248,
                     _8186 };
    assign _8183 = _529 + _8245;
    assign _8179 = _529 == _1554;
    assign _8180 = ~ _8179;
    assign _649 = 9'b111111111;
    assign _650 = _642 == _649;
    assign _647 = 6'b111111;
    assign _646 = _642[5:0];
    assign _648 = _646 == _647;
    assign _641 = 9'b000000000;
    assign _6210 = 9'b000000001;
    assign _6211 = _642 + _6210;
    assign _6213 = _3446 ? _641 : _6211;
    assign _202 = _6213;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _642 <= _641;
        else
            _642 <= _202;
    end
    assign _643 = _642[2:0];
    assign _645 = _643 == _3415;
    always @* begin
        case (_578)
        0:
            f_tick = vdd;
        1:
            f_tick = _645;
        2:
            f_tick = _648;
        default:
            f_tick = _650;
        endcase
    end
    assign _8181 = f_tick & _8180;
    assign _8184 = _8181 ? _8183 : _529;
    assign _6215 = _1700 ? _6101 : _1565;
    assign _6216 = f_in_eval ? _6215 : f_ent_rst;
    assign _6218 = _3446 ? _3415 : _6216;
    assign _203 = _6218;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_ent_rst <= _1565;
        else
            f_ent_rst <= _203;
    end
    assign _8176 = f_ent_rst[1:1];
    assign _618 = _617[63:62];
    assign _620 = _618 == _3653;
    assign _621 = ~ _620;
    assign _616 = _572 & _615;
    assign _622 = _616 & _621;
    assign _578 = _577[63:62];
    assign _580 = _578 == _3653;
    assign _581 = ~ _580;
    assign _575 = f_beat_r == _3385;
    assign _572 = _471[4:4];
    assign _573 = _572 & f_in_fetch;
    assign _576 = _573 & _575;
    assign _582 = _576 & _581;
    assign f_pre_fix = _582 | _622;
    assign _8177 = f_pre_fix & _8176;
    assign _8188 = _8177 ? _8187 : _8184;
    assign _6224 = f_pf_got + _3379;
    assign _6225 = f_pf_infl ? _6224 : f_pf_got;
    assign _6227 = _5051 ? _1565 : _6225;
    assign _6228 = _6222 ? _1565 : _6227;
    assign _204 = _6228;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pf_got <= _1565;
        else
            f_pf_got <= _204;
    end
    assign _8169 = f_pf_got[1:0];
    assign _8171 = _8169 == _3653;
    assign _8158 = _603 & f_fetch_rd;
    assign _2843 = f_pf_n[2:2];
    assign _2844 = ~ _2843;
    assign _2838 = ~ _2828;
    assign _2835 = f_pkt_tx_req1 | _2816;
    assign _2836 = ~ _2835;
    assign _2832 = f_pkt_tx_req0 | _2790;
    assign _2833 = ~ _2832;
    assign _8154 = f_pkt_gh & _6723;
    assign _8152 = f_pkt_g1 & _2816;
    assign _2786 = ~ _2785;
    assign _2781 = ~ _2780;
    assign _6238 = _6236 ? _3450 : _2774;
    assign _6240 = _6234 ? _1557 : _6238;
    assign _205 = _6240;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2774 <= _1557;
        else
            _2774 <= _205;
    end
    assign _2770 = ~ _2315;
    assign _2776 = _2348 | _2311;
    assign _8129 = ~ _1927;
    assign _8130 = _1919 & _8129;
    assign _8131 = _8130 | _2199;
    assign _8134 = _8131 ? _1785 : _1786;
    assign _8122 = ~ _2221;
    assign _8123 = _2213 & _8122;
    assign _8124 = _1039 | _8123;
    assign _8125 = _8124 | _8114;
    assign _8127 = _8125 ? _1786 : _8121;
    assign _8108 = g_run + _3379;
    assign _8105 = g_run + _3379;
    assign _8101 = vdd == g_last;
    assign _8099 = g_run == _1565;
    assign _8100 = ~ _8099;
    assign _8102 = _8100 & _8101;
    assign _8106 = _8102 ? _8105 : _3379;
    assign _8097 = _2136 == _1786;
    assign _8109 = _8097 ? _8108 : _8106;
    assign _8110 = _8109 == _2143;
    assign _8091 = g_run + _3379;
    assign _8087 = gnd == g_last;
    assign _8085 = g_run == _1565;
    assign _8086 = ~ _8085;
    assign _8088 = _8086 & _8087;
    assign _8092 = _8088 ? _8091 : _3379;
    assign _8083 = _2136 == _1786;
    assign _8094 = _8083 ? _1565 : _8092;
    assign _8095 = _8094 == _2143;
    assign _8111 = _4708 ? _8110 : _8095;
    assign _8112 = _2139 & _8111;
    assign _8113 = ~ _8112;
    assign _8079 = g_left == _5710;
    assign _8077 = g_left == _8716;
    assign _8080 = _5686 ? _8079 : _8077;
    assign _8072 = g_cnt + _8245;
    assign _8073 = _8072 == _2166;
    assign _8070 = g_cnt == _2166;
    assign _8074 = _2168 ? _8073 : _8070;
    assign _8068 = ~ _4717;
    assign _8069 = _2132 & _8068;
    assign _8075 = _8069 & _8074;
    assign _8081 = _8075 & _8080;
    assign _8114 = _8081 & _8113;
    assign _8116 = _8114 ? _3686 : _8067;
    assign _8118 = _4717 ? _3653 : _8116;
    assign _8064 = _2221 ? _8062 : _3686;
    assign _8058 = _1952 & _1950;
    assign _8060 = _8058 ? _1786 : g_mode_0;
    assign _8062 = _2201 ? _1786 : _8060;
    assign _8065 = _2213 ? _8064 : _8062;
    assign _8067 = _3557 ? _3653 : _8065;
    assign _2093 = _2087 == _1683;
    assign _2090 = _2008 == _2087;
    assign _2081 = _1969[15:2];
    assign _2082 = { _3653,
                     _2081 };
    assign _2078 = _1969[15:1];
    assign _2079 = { _1557,
                     _2078 };
    assign _2083 = _2079 + _2082;
    assign _2075 = _1969[15:1];
    assign _2076 = { _1557,
                     _2075 };
    assign _2073 = _1919 & _1955;
    assign _2084 = _2073 ? _2083 : _2076;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2087 <= _1683;
        else
            _2087 <= _2084;
    end
    assign _2088 = g_ph_0 == _2087;
    assign _2072 = ~ _2071;
    assign _2089 = _2072 & _2088;
    assign _2064 = ~ g_hoff_0;
    assign _2041 = _2038[17:0];
    assign _2037 = 19'b0000000000000000000;
    assign _2035 = _1972 + _1974;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2038 <= _2037;
        else
            _2038 <= _2035;
    end
    assign _2039 = _2038[18:18];
    assign _2040 = ~ _2039;
    assign _2042 = { _2040,
                     _2041 };
    assign _2033 = _2025[17:0];
    assign _2031 = _2025[18:18];
    assign _2032 = ~ _2031;
    assign _2034 = { _2032,
                     _2033 };
    assign _2043 = _2034 < _2042;
    assign _2028 = _2025[17:0];
    assign _2023 = ~ _2003;
    assign _2022 = ~ _2021;
    assign _2024 = _2022 & _2023;
    assign _2018 = { gnd,
                     g_ph_0 };
    assign _2011 = g_ph_0 == _1683;
    assign _2012 = { _2011,
                     _2011 };
    assign _2013 = { _2012,
                     _2012 };
    assign _2014 = { _2013,
                     _2013 };
    assign _2015 = { _2014,
                     _2014 };
    assign _2016 = { _2015,
                     _2011 };
    assign _2009 = { gnd,
                     _2008 };
    assign _2017 = _2009 | _2016;
    assign _2002 = ~ _2001;
    assign _7990 = ~ g_hoff_0;
    assign _7987 = _1952 & _1950;
    assign _7988 = _7987 & _1955;
    assign _7989 = _7988 ? _2001 : g_hoff_0;
    assign _2067 = _2051 < g_ph_0;
    assign _2068 = ~ _2067;
    assign _2008 = g_ph_0 - _8245;
    assign _7973 = g_ph_0 + _8245;
    assign _7974 = _2071 ? _7973 : g_ph_0;
    assign _7975 = _2065 ? _2008 : _7974;
    assign _7977 = _1958 ? _1683 : _7975;
    assign _7979 = _7977 + _8245;
    assign _6287 = _6283 == _1638;
    assign _6279 = { gnd,
                     _1969 };
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6282 <= _1638;
        else
            _6282 <= _6279;
    end
    assign _6274 = 17'b00000000000000001;
    assign _6273 = { gnd,
                     _1969 };
    assign _6275 = _6273 - _6274;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6278 <= _1638;
        else
            _6278 <= _6275;
    end
    assign _6251 = _364[1:1];
    assign _6252 = ~ _6251;
    assign _6247 = _1850[4:0];
    assign _6249 = _6247 == _3171;
    assign _6244 = _1850[5:5];
    assign _6246 = _6244 == _3450;
    assign _6250 = _6246 & _6249;
    assign _6253 = _6250 & _6252;
    assign _6254 = _6253 ? _1769 : _6243;
    assign _6255 = _4833 ? _6254 : _6243;
    assign _206 = _6255;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6243 <= _1794;
        else
            _6243 <= _206;
    end
    assign _6291 = { gnd,
                     _6243 };
    assign _6293 = _6292[7:0];
    assign _6294 = _6289 ? _6293 : _6264;
    assign _6295 = _6261 ? _6294 : _6264;
    assign _6297 = _3560 ? _1794 : _6295;
    assign _207 = _6297;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6264 <= _1794;
        else
            _6264 <= _207;
    end
    assign _6290 = { gnd,
                     _6264 };
    assign _6292 = _6290 + _6291;
    assign _6298 = _6292[8:8];
    assign _6299 = _6289 ? _6298 : g_extra;
    assign _6300 = _6261 ? _6299 : g_extra;
    assign _6302 = _3560 ? _1557 : _6300;
    assign _208 = _6302;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_extra <= _1557;
        else
            g_extra <= _208;
    end
    assign _6283 = g_extra ? _6282 : _6278;
    assign _6269 = { gnd,
                     g_ph_0 };
    assign _6284 = _6269 == _6283;
    assign _6267 = ~ _2071;
    assign _6266 = ~ _2065;
    assign _6268 = _6266 & _6267;
    assign _6285 = _6268 & _6284;
    assign _6288 = _1958 ? _6287 : _6285;
    assign _6265 = ~ _1927;
    assign _6289 = _6265 & _6288;
    assign _7981 = _6289 ? _1683 : _7979;
    assign _6260 = ~ _1927;
    assign _7958 = ~ _2301;
    assign _7951 = _2811 ? _3450 : _2806;
    assign _4605 = ~ _4585;
    assign _2128 = f_strobes[7:7];
    assign _2127 = f_strobes[6:6];
    assign _2126 = f_strobes[5:5];
    assign _2125 = f_strobes[4:4];
    assign _2124 = f_strobes[3:3];
    assign _2123 = f_strobes[2:2];
    assign _2122 = f_strobes[1:1];
    assign _3578 = ~ _2212;
    assign _3571 = _2213 & _3570;
    assign _6360 = _3571 ? _2221 : g_ck_slot;
    assign _6334 = _2221 ? _6333 : _6305;
    assign _6335 = _2213 ? _6334 : _6305;
    assign _209 = _6335;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6305 <= _1557;
        else
            _6305 <= _209;
    end
    assign _6347 = ~ _6333;
    assign _6345 = ~ f_lane1_out;
    assign _6346 = _6333 ? f_lane1_out : _6345;
    always @* begin
        case (_1953)
        0:
            _6348 = _6333;
        1:
            _6348 = _6346;
        2:
            _6348 = _6347;
        default:
            _6348 = _6333;
        endcase
    end
    assign _6349 = _2221 ? _6348 : _3450;
    assign _6350 = _2213 ? _6349 : f_lane1_out;
    assign _6342 = ~ _2212;
    assign _6339 = _1953 == _1786;
    assign _6336 = ~ _1919;
    assign _6337 = _1915 & _6336;
    assign _6340 = _6337 & _6339;
    assign _6341 = _6340 & _2131;
    assign _6343 = _6341 & _6342;
    assign _6351 = _6343 ? _6305 : _6350;
    assign _6353 = _3557 ? _3450 : _6351;
    assign _6355 = _2192 ? _3450 : _6353;
    assign _6357 = _3560 ? _3450 : _6355;
    assign _6359 = _3564 ? _3450 : _6357;
    assign _210 = _6359;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _210;
    end
    assign _3555 = _1943 == f_lane1_out;
    assign _3556 = ~ _3555;
    assign _3551 = _1953 == _1786;
    assign _3552 = ~ _3551;
    assign _3548 = ~ _1921;
    assign _3546 = _1918[6:6];
    assign _3544 = ~ _1919;
    assign _3545 = _1915 & _3544;
    assign _3547 = _3545 & _3546;
    assign _3549 = _3547 & _3548;
    assign _3553 = _3549 & _3552;
    assign _3554 = _3553 & _2131;
    assign _3557 = _3554 & _3556;
    assign _3558 = _3557 | _2192;
    assign _3561 = _3558 | _3560;
    assign _3565 = _3561 | _3564;
    assign _6362 = _3565 ? _1557 : _6360;
    assign _211 = _6362;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_ck_slot <= _1557;
        else
            g_ck_slot <= _211;
    end
    assign _3569 = ~ _1921;
    assign _3567 = _1924[0:0];
    assign _3566 = ~ _1919;
    assign _3568 = _3566 & _3567;
    assign _3570 = _3568 & _3569;
    assign _3572 = _3570 & _1915;
    assign _3576 = _3572 & g_ck_slot;
    assign _3577 = _3576 & _2131;
    assign f_strobe1 = _3577 & _3578;
    assign _3621 = ~ _2602;
    assign _3614 = _2603 & _3613;
    assign _6363 = _3614 ? _2611 : g_ck_slot_0;
    assign _3601 = _3600 | _2582;
    assign _3604 = _3601 | _3603;
    assign _3608 = _3604 | _3607;
    assign _6365 = _3608 ? _1557 : _6363;
    assign _212 = _6365;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_ck_slot_0 <= _1557;
        else
            g_ck_slot_0 <= _212;
    end
    assign _7896 = ~ _2323;
    assign _7897 = _2315 & _7896;
    assign _7898 = _7897 | _2589;
    assign _7901 = _7898 ? _1785 : _1786;
    assign _7889 = ~ _2611;
    assign _7890 = _2603 & _7889;
    assign _7891 = _1025 | _7890;
    assign _7892 = _7891 | _7881;
    assign _7894 = _7892 ? _1786 : _7888;
    assign _7875 = g_run_0 + _3379;
    assign _7872 = g_run_0 + _3379;
    assign _7868 = vdd == g_last_0;
    assign _7866 = g_run_0 == _1565;
    assign _7867 = ~ _7866;
    assign _7869 = _7867 & _7868;
    assign _7873 = _7869 ? _7872 : _3379;
    assign _7864 = _2526 == _1786;
    assign _7876 = _7864 ? _7875 : _7873;
    assign _7877 = _7876 == _2533;
    assign _7858 = g_run_0 + _3379;
    assign _7854 = gnd == g_last_0;
    assign _7852 = g_run_0 == _1565;
    assign _7853 = ~ _7852;
    assign _7855 = _7853 & _7854;
    assign _7859 = _7855 ? _7858 : _3379;
    assign _7850 = _2526 == _1786;
    assign _7861 = _7850 ? _1565 : _7859;
    assign _7862 = _7861 == _2533;
    assign _7878 = _4667 ? _7877 : _7862;
    assign _7879 = _2529 & _7878;
    assign _7880 = ~ _7879;
    assign _7846 = g_left_0 == _5710;
    assign _7844 = g_left_0 == _8716;
    assign _7847 = _5826 ? _7846 : _7844;
    assign _7839 = g_cnt_0 + _8245;
    assign _7840 = _7839 == _2556;
    assign _7837 = g_cnt_0 == _2556;
    assign _7841 = _2558 ? _7840 : _7837;
    assign _7835 = ~ _4676;
    assign _7836 = _2522 & _7835;
    assign _7842 = _7836 & _7841;
    assign _7848 = _7842 & _7847;
    assign _7881 = _7848 & _7880;
    assign _7883 = _7881 ? _3686 : _7834;
    assign _7885 = _4676 ? _3653 : _7883;
    assign _7831 = _2611 ? _7829 : _3686;
    assign _7825 = _2348 & _2346;
    assign _7827 = _7825 ? _1786 : g_mode;
    assign _7829 = _2591 ? _1786 : _7827;
    assign _7832 = _2603 ? _7831 : _7829;
    assign _6397 = _2611 ? _6396 : _6368;
    assign _6398 = _2603 ? _6397 : _6368;
    assign _213 = _6398;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6368 <= _1557;
        else
            _6368 <= _213;
    end
    assign _6410 = ~ _6396;
    assign _6408 = ~ f_lane0_out;
    assign _6409 = _6396 ? f_lane0_out : _6408;
    always @* begin
        case (_2349)
        0:
            _6411 = _6396;
        1:
            _6411 = _6409;
        2:
            _6411 = _6410;
        default:
            _6411 = _6396;
        endcase
    end
    assign _6412 = _2611 ? _6411 : _3450;
    assign _6413 = _2603 ? _6412 : f_lane0_out;
    assign _6405 = ~ _2602;
    assign _6402 = _2349 == _1786;
    assign _6399 = ~ _2315;
    assign _6400 = _2311 & _6399;
    assign _6403 = _6400 & _6402;
    assign _6404 = _6403 & _2521;
    assign _6406 = _6404 & _6405;
    assign _6414 = _6406 ? _6368 : _6413;
    assign _6416 = _3600 ? _3450 : _6414;
    assign _6418 = _2582 ? _3450 : _6416;
    assign _6420 = _3603 ? _3450 : _6418;
    assign _6422 = _3607 ? _3450 : _6420;
    assign _214 = _6422;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _214;
    end
    assign _3598 = _2339 == f_lane0_out;
    assign _3599 = ~ _3598;
    assign _3594 = _2349 == _1786;
    assign _3595 = ~ _3594;
    assign _3591 = ~ _2317;
    assign _3589 = _2314[6:6];
    assign _3587 = ~ _2315;
    assign _3588 = _2311 & _3587;
    assign _3590 = _3588 & _3589;
    assign _3592 = _3590 & _3591;
    assign _3596 = _3592 & _3595;
    assign _3597 = _3596 & _2521;
    assign _3600 = _3597 & _3599;
    assign _7834 = _3600 ? _3653 : _7832;
    assign _2486 = _2480 == _1683;
    assign _2483 = _2401 == _2480;
    assign _2474 = _2365[15:2];
    assign _2475 = { _3653,
                     _2474 };
    assign _2471 = _2365[15:1];
    assign _2472 = { _1557,
                     _2471 };
    assign _2476 = _2472 + _2475;
    assign _2468 = _2365[15:1];
    assign _2469 = { _1557,
                     _2468 };
    assign _2466 = _2315 & _2351;
    assign _2477 = _2466 ? _2476 : _2469;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2480 <= _1683;
        else
            _2480 <= _2477;
    end
    assign _2481 = g_ph == _2480;
    assign _2465 = ~ _2464;
    assign _2482 = _2465 & _2481;
    assign _2457 = ~ g_hoff;
    assign _2434 = _2431[17:0];
    assign _2428 = _2368 + _2370;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2431 <= _2037;
        else
            _2431 <= _2428;
    end
    assign _2432 = _2431[18:18];
    assign _2433 = ~ _2432;
    assign _2435 = { _2433,
                     _2434 };
    assign _2426 = _2418[17:0];
    assign _2424 = _2418[18:18];
    assign _2425 = ~ _2424;
    assign _2427 = { _2425,
                     _2426 };
    assign _2436 = _2427 < _2435;
    assign _2421 = _2418[17:0];
    assign _2416 = ~ _2396;
    assign _2415 = ~ _2414;
    assign _2417 = _2415 & _2416;
    assign _2411 = { gnd,
                     g_ph };
    assign _2404 = g_ph == _1683;
    assign _2405 = { _2404,
                     _2404 };
    assign _2406 = { _2405,
                     _2405 };
    assign _2407 = { _2406,
                     _2406 };
    assign _2408 = { _2407,
                     _2407 };
    assign _2409 = { _2408,
                     _2404 };
    assign _2402 = { gnd,
                     _2401 };
    assign _2410 = _2402 | _2409;
    assign _2395 = ~ _2394;
    assign _7785 = ~ g_hoff;
    assign _7782 = _2348 & _2346;
    assign _7783 = _7782 & _2351;
    assign _7784 = _7783 ? _2394 : g_hoff;
    assign _2460 = _2444 < g_ph;
    assign _2461 = ~ _2460;
    assign _2401 = g_ph - _8245;
    assign _7768 = g_ph + _8245;
    assign _7769 = _2464 ? _7768 : g_ph;
    assign _7770 = _2458 ? _2401 : _7769;
    assign _7772 = _2354 ? _1683 : _7770;
    assign _7774 = _7772 + _8245;
    assign _6469 = _6465 == _1638;
    assign _6461 = { gnd,
                     _2365 };
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6464 <= _1638;
        else
            _6464 <= _6461;
    end
    assign _6455 = { gnd,
                     _2365 };
    assign _6457 = _6455 - _6274;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6460 <= _1638;
        else
            _6460 <= _6457;
    end
    assign _6433 = _364[0:0];
    assign _6434 = ~ _6433;
    assign _6429 = _1850[4:0];
    assign _6431 = _6429 == _3171;
    assign _6426 = _1850[5:5];
    assign _6428 = _6426 == _1557;
    assign _6432 = _6428 & _6431;
    assign _6435 = _6432 & _6434;
    assign _6436 = _6435 ? _1769 : _6425;
    assign _6437 = _4833 ? _6436 : _6425;
    assign _215 = _6437;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6425 <= _1794;
        else
            _6425 <= _215;
    end
    assign _6473 = { gnd,
                     _6425 };
    assign _6475 = _6474[7:0];
    assign _6476 = _6471 ? _6475 : _6446;
    assign _6477 = _6443 ? _6476 : _6446;
    assign _6479 = _3603 ? _1794 : _6477;
    assign _216 = _6479;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6446 <= _1794;
        else
            _6446 <= _216;
    end
    assign _6472 = { gnd,
                     _6446 };
    assign _6474 = _6472 + _6473;
    assign _6480 = _6474[8:8];
    assign _6481 = _6471 ? _6480 : g_extra_0;
    assign _6482 = _6443 ? _6481 : g_extra_0;
    assign _6484 = _3603 ? _1557 : _6482;
    assign _217 = _6484;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_extra_0 <= _1557;
        else
            g_extra_0 <= _217;
    end
    assign _6465 = g_extra_0 ? _6464 : _6460;
    assign _6451 = { gnd,
                     g_ph };
    assign _6466 = _6451 == _6465;
    assign _6449 = ~ _2464;
    assign _6448 = ~ _2458;
    assign _6450 = _6448 & _6449;
    assign _6467 = _6450 & _6466;
    assign _6470 = _2354 ? _6469 : _6467;
    assign _6447 = ~ _2323;
    assign _6471 = _6447 & _6470;
    assign _7776 = _6471 ? _1683 : _7774;
    assign _6442 = ~ _2323;
    assign _7765 = ~ _2666;
    assign _7758 = _2785 ? _3450 : _2780;
    assign _4598 = ~ _4574;
    assign _4568 = g_bitpos_0 == _1565;
    assign _2533 = _2525[4:2];
    assign _7735 = g_run_0 + _3379;
    assign _7736 = _4667 ? _7735 : _1565;
    assign _7731 = g_run_0 + _3379;
    assign _7727 = _4667 == g_last_0;
    assign _7725 = g_run_0 == _1565;
    assign _7726 = ~ _7725;
    assign _7728 = _7726 & _7727;
    assign _7732 = _7728 ? _7731 : _3379;
    assign _7723 = _2526 == _1786;
    assign _7737 = _7723 ? _7736 : _7732;
    assign _7738 = _4676 ? _7721 : _7737;
    assign _7717 = g_run_0 + _3379;
    assign _7718 = _6396 ? _7717 : _1565;
    assign _7713 = g_run_0 + _3379;
    assign _7709 = _6396 == g_last_0;
    assign _7707 = g_run_0 == _1565;
    assign _7708 = ~ _7707;
    assign _7710 = _7708 & _7709;
    assign _7714 = _7710 ? _7713 : _3379;
    assign _7705 = _2526 == _1786;
    assign _7719 = _7705 ? _7718 : _7714;
    assign _6504 = _6503 ? _6501 : g_lim;
    assign _6505 = g_len_cap ? _6504 : g_lim;
    assign _218 = _6505;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_lim <= _1794;
        else
            g_lim <= _218;
    end
    assign _2555 = { _1794,
                     g_lim };
    assign _6513 = _364[0:0];
    assign _6514 = ~ _6513;
    assign _6509 = _1850[4:0];
    assign _6511 = _6509 == _3279;
    assign _6506 = _1850[5:5];
    assign _6508 = _6506 == _1557;
    assign _6512 = _6508 & _6511;
    assign _6515 = _6512 & _6514;
    assign _6516 = _6515 ? _1769 : _2549;
    assign _6517 = _4833 ? _6516 : _2549;
    assign _219 = _6517;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2549 <= _1794;
        else
            _2549 <= _219;
    end
    assign _6525 = _364[0:0];
    assign _6526 = ~ _6525;
    assign _6521 = _1850[4:0];
    assign _6523 = _6521 == _3285;
    assign _6518 = _1850[5:5];
    assign _6520 = _6518 == _1557;
    assign _6524 = _6520 & _6523;
    assign _6527 = _6524 & _6526;
    assign _6528 = _6527 ? _1769 : _2546;
    assign _6529 = _4833 ? _6528 : _2546;
    assign _220 = _6529;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2546 <= _1794;
        else
            _2546 <= _220;
    end
    assign _2550 = { _2546,
                     _2549 };
    assign _5742 = g_sr[14:0];
    assign _5743 = { _5742,
                     _4667 };
    assign _6530 = _2536 ? _5743 : g_sr;
    assign _6531 = _4676 ? g_sr : _6530;
    assign _6532 = _2522 ? _6531 : g_sr;
    assign _6534 = _3603 ? _1683 : _6532;
    assign _221 = _6534;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_sr <= _1683;
        else
            g_sr <= _221;
    end
    assign _6496 = g_sr[3:0];
    assign _6542 = _364[0:0];
    assign _6543 = ~ _6542;
    assign _6538 = _1850[4:0];
    assign _6540 = _6538 == _3297;
    assign _6535 = _1850[5:5];
    assign _6537 = _6535 == _1557;
    assign _6541 = _6537 & _6540;
    assign _6544 = _6541 & _6543;
    assign _6545 = _6544 ? _1769 : _6494;
    assign _6546 = _4833 ? _6545 : _6494;
    assign _222 = _6546;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6494 <= _1794;
        else
            _6494 <= _222;
    end
    assign _6495 = _6494[3:0];
    assign _6497 = _6495 < _6496;
    assign _6498 = _6497 ? _6495 : _6496;
    assign _6500 = { _1557,
                     _6498,
                     _1565 };
    assign _6490 = { _3653,
                     _2567 };
    assign _6501 = _6490 + _6500;
    assign _6502 = { _1794,
                     _6501 };
    assign _6503 = _6502 < _2550;
    assign _6572 = _6503 ? _3450 : g_len_known;
    assign _6554 = g_cnt_0[5:0];
    assign _6559 = _6554 == _6558;
    assign _6550 = g_cnt_0[15:6];
    assign _6552 = _6550 == _1569;
    assign _6548 = ~ _5737;
    assign _6547 = _2566[7:7];
    assign _6549 = _6547 & _6548;
    assign _6553 = _6549 & _6552;
    assign _6560 = _6553 & _6559;
    assign _6562 = _6560 ? _3450 : g_len_cap;
    assign _6563 = _2558 ? _6562 : g_len_cap;
    assign _6564 = _2536 ? _6563 : g_len_cap;
    assign _6565 = _4676 ? g_len_cap : _6564;
    assign _6566 = _2522 ? _6565 : g_len_cap;
    assign _6568 = g_len_cap ? _1557 : _6566;
    assign _6570 = _3603 ? _1557 : _6568;
    assign _223 = _6570;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_len_cap <= _1557;
        else
            g_len_cap <= _223;
    end
    assign _6573 = g_len_cap ? _6572 : g_len_known;
    assign _6575 = _3603 ? _1557 : _6573;
    assign _224 = _6575;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_len_known <= _1557;
        else
            g_len_known <= _224;
    end
    assign _2556 = g_len_known ? _2555 : _2550;
    assign _7697 = g_cnt_0 + _8245;
    assign _7698 = _2558 ? _7697 : _7695;
    assign _7699 = _2536 ? _7698 : _7695;
    assign _7672 = _4676 ? _7671 : _4667;
    assign _6393 = _6385[7:7];
    assign _6392 = _6385[6:6];
    assign _6391 = _6385[5:5];
    assign _6390 = _6385[4:4];
    assign _6389 = _6385[3:3];
    assign _6388 = _6385[2:2];
    assign _6387 = _6385[1:1];
    assign _6383 = _6375[7:7];
    assign _6382 = _6375[6:6];
    assign _6381 = _6375[5:5];
    assign _6380 = _6375[4:4];
    assign _6379 = _6375[3:3];
    assign _6378 = _6375[2:2];
    assign _6377 = _6375[1:1];
    assign _6576 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6578 = _6236 ? _1557 : _6576;
    assign _6580 = _6234 ? _1557 : _6578;
    assign _225 = _6580;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2785 <= _1557;
        else
            _2785 <= _225;
    end
    assign _6584 = _2785 ? _3129 : _6583;
    assign _226 = _6584;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6583 <= _1794;
        else
            _6583 <= _226;
    end
    assign _227 = _6583;
    assign _6370 = ~ _2315;
    assign _6371 = _2587 & _6370;
    assign _6372 = _6371 ? _227 : _5378;
    assign _228 = _2780;
    assign _4573 = ~ _228;
    assign _7411 = _314 + _5710;
    assign _7409 = _314 - _5710;
    assign _7412 = _5183 ? _7411 : _7409;
    assign _4386 = _314 == _3681;
    assign _5182 = ~ _4386;
    assign _5179 = ~ _4384;
    assign _6590 = _6587 ? _3450 : _1557;
    assign _229 = _6590;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4797 <= _1557;
        else
            _4797 <= _229;
    end
    assign _5180 = _4797 & _5179;
    assign _7405 = _6903 ? _4416 : _1557;
    assign _4417 = _2197 & _1919;
    assign _4418 = ~ _4417;
    assign _2234 = ~ g_rx_push;
    assign _2228 = g_bitpos + _3379;
    assign _2223 = ~ _2145;
    assign g_tx_bit = _2213 & _2221;
    assign _2224 = g_tx_bit & _2223;
    assign _2225 = _2224 & g_data_left;
    assign _2226 = _2181 | _2225;
    assign _2229 = _2226 ? _2228 : g_bitpos;
    assign _2231 = _2229 == _1565;
    assign _2232 = ~ _2231;
    assign _2193 = _2192 & _1919;
    assign _2233 = _2193 & _2232;
    assign _2235 = _2233 & _2234;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2238 <= _1557;
        else
            _2238 <= _2235;
    end
    assign _2186 = g_bitpos == _3415;
    assign _2173 = g_cnt[5:0];
    assign _2178 = _2173 < _2177;
    assign _2179 = ~ _2178;
    assign _2169 = g_cnt[15:6];
    assign _2171 = _2169 == _1569;
    assign _2172 = ~ _2171;
    assign _2180 = _2172 | _2179;
    assign _2143 = _2135[4:2];
    assign _7383 = g_run + _3379;
    assign _7384 = _4708 ? _7383 : _1565;
    assign _7379 = g_run + _3379;
    assign _7375 = _4708 == g_last;
    assign _7373 = g_run == _1565;
    assign _7374 = ~ _7373;
    assign _7376 = _7374 & _7375;
    assign _7380 = _7376 ? _7379 : _3379;
    assign _7371 = _2136 == _1786;
    assign _7385 = _7371 ? _7384 : _7380;
    assign _7386 = _4717 ? _7369 : _7385;
    assign _7365 = g_run + _3379;
    assign _7366 = _6333 ? _7365 : _1565;
    assign _7361 = g_run + _3379;
    assign _7357 = _6333 == g_last;
    assign _7355 = g_run == _1565;
    assign _7356 = ~ _7355;
    assign _7358 = _7356 & _7357;
    assign _7362 = _7358 ? _7361 : _3379;
    assign _7353 = _2136 == _1786;
    assign _7367 = _7353 ? _7366 : _7362;
    assign _6610 = _6609 ? _6607 : g_lim_0;
    assign _6611 = g_len_cap_0 ? _6610 : g_lim_0;
    assign _230 = _6611;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_lim_0 <= _1794;
        else
            g_lim_0 <= _230;
    end
    assign _2165 = { _1794,
                     g_lim_0 };
    assign _6619 = _364[1:1];
    assign _6620 = ~ _6619;
    assign _6615 = _1850[4:0];
    assign _6617 = _6615 == _3279;
    assign _6612 = _1850[5:5];
    assign _6614 = _6612 == _3450;
    assign _6618 = _6614 & _6617;
    assign _6621 = _6618 & _6620;
    assign _6622 = _6621 ? _1769 : _2159;
    assign _6623 = _4833 ? _6622 : _2159;
    assign _231 = _6623;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2159 <= _1794;
        else
            _2159 <= _231;
    end
    assign _6631 = _364[1:1];
    assign _6632 = ~ _6631;
    assign _6627 = _1850[4:0];
    assign _6629 = _6627 == _3285;
    assign _6624 = _1850[5:5];
    assign _6626 = _6624 == _3450;
    assign _6630 = _6626 & _6629;
    assign _6633 = _6630 & _6632;
    assign _6634 = _6633 ? _1769 : _2156;
    assign _6635 = _4833 ? _6634 : _2156;
    assign _232 = _6635;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2156 <= _1794;
        else
            _2156 <= _232;
    end
    assign _2160 = { _2156,
                     _2159 };
    assign _5596 = g_sr_0[14:0];
    assign _5597 = { _5596,
                     _4708 };
    assign _6636 = _2146 ? _5597 : g_sr_0;
    assign _6637 = _4717 ? g_sr_0 : _6636;
    assign _6638 = _2132 ? _6637 : g_sr_0;
    assign _6640 = _3560 ? _1683 : _6638;
    assign _233 = _6640;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_sr_0 <= _1683;
        else
            g_sr_0 <= _233;
    end
    assign _6602 = g_sr_0[3:0];
    assign _6648 = _364[1:1];
    assign _6649 = ~ _6648;
    assign _6644 = _1850[4:0];
    assign _6646 = _6644 == _3297;
    assign _6641 = _1850[5:5];
    assign _6643 = _6641 == _3450;
    assign _6647 = _6643 & _6646;
    assign _6650 = _6647 & _6649;
    assign _6651 = _6650 ? _1769 : _6600;
    assign _6652 = _4833 ? _6651 : _6600;
    assign _234 = _6652;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6600 <= _1794;
        else
            _6600 <= _234;
    end
    assign _6601 = _6600[3:0];
    assign _6603 = _6601 < _6602;
    assign _6604 = _6603 ? _6601 : _6602;
    assign _6606 = { _1557,
                     _6604,
                     _1565 };
    assign _2177 = _2176[5:0];
    assign _6596 = { _3653,
                     _2177 };
    assign _6607 = _6596 + _6606;
    assign _6608 = { _1794,
                     _6607 };
    assign _6609 = _6608 < _2160;
    assign _6678 = _6609 ? _3450 : g_len_known_0;
    assign _6660 = g_cnt[5:0];
    assign _6665 = _6660 == _6664;
    assign _6656 = g_cnt[15:6];
    assign _6658 = _6656 == _1569;
    assign _6654 = ~ _5591;
    assign _6653 = _2176[7:7];
    assign _6655 = _6653 & _6654;
    assign _6659 = _6655 & _6658;
    assign _6666 = _6659 & _6665;
    assign _6668 = _6666 ? _3450 : g_len_cap_0;
    assign _6669 = _2168 ? _6668 : g_len_cap_0;
    assign _6670 = _2146 ? _6669 : g_len_cap_0;
    assign _6671 = _4717 ? g_len_cap_0 : _6670;
    assign _6672 = _2132 ? _6671 : g_len_cap_0;
    assign _6674 = g_len_cap_0 ? _1557 : _6672;
    assign _6676 = _3560 ? _1557 : _6674;
    assign _235 = _6676;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_len_cap_0 <= _1557;
        else
            g_len_cap_0 <= _235;
    end
    assign _6679 = g_len_cap_0 ? _6678 : g_len_known_0;
    assign _6681 = _3560 ? _1557 : _6679;
    assign _236 = _6681;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_len_known_0 <= _1557;
        else
            g_len_known_0 <= _236;
    end
    assign _2166 = g_len_known_0 ? _2165 : _2160;
    assign _7345 = g_cnt + _8245;
    assign _7346 = _2168 ? _7345 : _7343;
    assign _7347 = _2146 ? _7346 : _7343;
    assign _7320 = _4717 ? _7319 : _4708;
    assign _6330 = _6322[7:7];
    assign _6329 = _6322[6:6];
    assign _6328 = _6322[5:5];
    assign _6327 = _6322[4:4];
    assign _6326 = _6322[3:3];
    assign _6325 = _6322[2:2];
    assign _6324 = _6322[1:1];
    assign _6320 = _6312[7:7];
    assign _6319 = _6312[6:6];
    assign _6318 = _6312[5:5];
    assign _6317 = _6312[4:4];
    assign _6316 = _6312[3:3];
    assign _6315 = _6312[2:2];
    assign _6314 = _6312[1:1];
    assign _3128 = _392[127:120];
    assign _3127 = _392[119:112];
    assign _3126 = _392[111:104];
    assign _3125 = _392[103:96];
    assign _3124 = _392[95:88];
    assign _3123 = _392[87:80];
    assign _3122 = _392[79:72];
    assign _3121 = _392[71:64];
    assign _3120 = _392[63:56];
    assign _3119 = _392[55:48];
    assign _3118 = _392[47:40];
    assign _3117 = _392[39:32];
    assign _3116 = _392[31:24];
    assign _3115 = _392[23:16];
    assign _3114 = _392[15:8];
    assign _3113 = _392[7:0];
    always @* begin
        case (_2270)
        0:
            _2681 = f_pkt_wa0;
        1:
            _2681 = f_pkt_wa1;
        2:
            _2681 = _2680;
        default:
            _2681 = _2680;
        endcase
    end
    assign _2859 = f_pkt_addr0[11:0];
    assign _6682 = f_pkt_addr0[11:0];
    assign _6683 = f_pkt_acc0 ? _6682 : f_pkt_wa0;
    assign _237 = _6683;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pkt_wa0 <= _1801;
        else
            f_pkt_wa0 <= _237;
    end
    assign _2860 = f_pkt_tx_req0 ? _2859 : f_pkt_wa0;
    assign _2856 = f_pkt_addr1[11:0];
    assign _6684 = f_pkt_addr1[11:0];
    assign _6685 = f_pkt_acc1 ? _6684 : f_pkt_wa1;
    assign _238 = _6685;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pkt_wa1 <= _1801;
        else
            f_pkt_wa1 <= _238;
    end
    assign _2857 = f_pkt_tx_req1 ? _2856 : f_pkt_wa1;
    assign _1905 = ~ f_sweeping;
    assign _6710 = 12'b000000000001;
    assign _6711 = _6695 + _6710;
    assign _6712 = _6709 ? _6711 : _6700;
    assign _6713 = _4735 ? _6712 : _6700;
    assign _6699 = _6697 + _6710;
    assign _6700 = _6692 ? _6699 : _6695;
    assign _6714 = _4730 ? _6713 : _6700;
    assign _239 = _6714;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6695 <= _1801;
        else
            _6695 <= _239;
    end
    assign _6718 = _6709 ? _6695 : _6717;
    assign _6719 = _4735 ? _6718 : _6717;
    assign _6696 = _1850[11:8];
    assign _6697 = { _6696,
                     _1769 };
    assign _6715 = _1850[11:0];
    assign _6716 = _1879 ? _6715 : _1892;
    assign _6717 = _6692 ? _6697 : _6716;
    assign _6720 = _4730 ? _6719 : _6717;
    assign _240 = _6720;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1892 <= _1801;
        else
            _1892 <= _240;
    end
    assign _1893 = { gnd,
                     _1892 };
    assign _1899 = _1893 < _1898;
    assign _1900 = _1889 & _1899;
    assign _6724 = ~ _6723;
    assign _6725 = f_pkt_gh & _6724;
    assign _241 = _6725;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3106 <= _1557;
        else
            _3106 <= _241;
    end
    assign _6739 = _2270 == _1786;
    assign _6740 = f_rmw_go & _6739;
    assign _6731 = _6709 ? _1557 : _6729;
    assign _6732 = _4735 ? _6731 : _6729;
    assign _6727 = _1879 ? _3450 : _1889;
    assign _6729 = _6692 ? _1557 : _6727;
    assign _6733 = _4730 ? _6732 : _6729;
    assign _242 = _6733;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1889 <= _1557;
        else
            _1889 <= _242;
    end
    assign _6734 = _1906 ? _1889 : _6723;
    assign _243 = _6734;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6723 <= _1557;
        else
            _6723 <= _243;
    end
    assign _6736 = ~ _6723;
    assign _2823 = f_pkt_tx_req1 | _2816;
    assign _2824 = ~ _2823;
    assign _2820 = f_pkt_tx_req0 | _2790;
    assign _2821 = ~ _2820;
    assign _2822 = _2769 & _2821;
    assign _2825 = _2822 & _2824;
    assign f_pkt_gh = _2825 & _2828;
    assign _6737 = f_pkt_gh & _6736;
    assign _6741 = _6737 | _6740;
    assign _6743 = _6741 ? _1557 : _2828;
    assign _6745 = _1906 ? _3450 : _6743;
    assign _6747 = f_spec_we ? _1557 : _6745;
    assign _244 = _6747;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2828 <= _1557;
        else
            _2828 <= _244;
    end
    assign _6748 = _2828 | _3106;
    assign _245 = _6748;
    assign _1901 = _245 | _1900;
    assign _1902 = _1886 & _1901;
    assign _1903 = ~ _1902;
    assign _6752 = _1745 ? _1557 : _6750;
    assign _6753 = _4735 ? _6752 : _6750;
    assign _6750 = _6692 ? _3450 : _6707;
    assign _6754 = _4730 ? _6753 : _6750;
    assign _246 = _6754;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6707 <= _1557;
        else
            _6707 <= _246;
    end
    assign _6708 = ~ _6707;
    assign _6703 = _1753 == _3415;
    assign _6701 = _1745 & _1750;
    assign _6704 = _6701 & _6703;
    assign _6709 = _6704 & _6708;
    assign _6761 = _6709 ? _3450 : _6759;
    assign _6762 = _4735 ? _6761 : _6759;
    assign _1878 = _1753 == _3415;
    assign _1879 = _1752 & _1878;
    assign _6757 = _1879 ? _3450 : _1557;
    assign _6691 = _1753 == _3415;
    assign _6687 = _1743 == _1786;
    assign _6688 = _1740 & _6687;
    assign _6689 = _6688 & _1750;
    assign _6692 = _6689 & _6691;
    assign _6759 = _6692 ? _3450 : _6757;
    assign _6763 = _4730 ? _6762 : _6759;
    assign _247 = _6763;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1886 <= _1557;
        else
            _1886 <= _247;
    end
    assign _1904 = _1886 & _1903;
    assign _1906 = _1904 & _1905;
    assign _6764 = _1906 ? _1892 : _2680;
    assign _248 = _6764;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2680 <= _1801;
        else
            _2680 <= _248;
    end
    assign _2858 = f_pkt_g1 ? _2857 : _2680;
    assign _2861 = f_pkt_g0 ? _2860 : _2858;
    assign _2862 = f_rmw_go ? _2681 : _2861;
    assign _6765 = _2862[3:0];
    assign _249 = _6765;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3112 <= _2759;
        else
            _3112 <= _249;
    end
    always @* begin
        case (_3112)
        0:
            _3129 = _3113;
        1:
            _3129 = _3114;
        2:
            _3129 = _3115;
        3:
            _3129 = _3116;
        4:
            _3129 = _3117;
        5:
            _3129 = _3118;
        6:
            _3129 = _3119;
        7:
            _3129 = _3120;
        8:
            _3129 = _3121;
        9:
            _3129 = _3122;
        10:
            _3129 = _3123;
        11:
            _3129 = _3124;
        12:
            _3129 = _3125;
        13:
            _3129 = _3126;
        14:
            _3129 = _3127;
        default:
            _3129 = _3128;
        endcase
    end
    assign _2815 = _2197 & _1919;
    assign _2816 = _2815 & f_pkt_wv1;
    assign _2299 = f_pkt_addr1 < _1898;
    assign _2300 = ~ _2299;
    assign _2294 = { gnd,
                     _2278 };
    assign _6773 = _364[1:1];
    assign _6774 = ~ _6773;
    assign _6769 = _1850[4:0];
    assign _6771 = _6769 == _3303;
    assign _6766 = _1850[5:5];
    assign _6768 = _6766 == _3450;
    assign _6772 = _6768 & _6771;
    assign _6775 = _6772 & _6774;
    assign _6776 = _6775 ? _1769 : _2291;
    assign _6777 = _4833 ? _6776 : _2291;
    assign _250 = _6777;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2291 <= _1794;
        else
            _2291 <= _250;
    end
    assign _6785 = _364[1:1];
    assign _6786 = ~ _6785;
    assign _6781 = _1850[4:0];
    assign _6783 = _6781 == _3309;
    assign _6778 = _1850[5:5];
    assign _6780 = _6778 == _3450;
    assign _6784 = _6780 & _6783;
    assign _6787 = _6784 & _6786;
    assign _6788 = _6787 ? _1769 : _2287;
    assign _6789 = _4833 ? _6788 : _2287;
    assign _251 = _6789;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2287 <= _1794;
        else
            _2287 <= _251;
    end
    assign _2288 = _2287[3:0];
    assign _2292 = { _2288,
                     _2291 };
    assign _2293 = { gnd,
                     _2292 };
    assign f_pkt_addr1 = _2293 + _2294;
    assign _2296 = f_pkt_addr1[12:12];
    assign _2297 = ~ _2296;
    assign _6797 = _364[1:1];
    assign _6798 = ~ _6797;
    assign _6793 = _1850[4:0];
    assign _6795 = _6793 == _3315;
    assign _6790 = _1850[5:5];
    assign _6792 = _6790 == _3450;
    assign _6796 = _6792 & _6795;
    assign _6799 = _6796 & _6798;
    assign _6800 = _6799 ? _1769 : _2282;
    assign _6801 = _4833 ? _6800 : _2282;
    assign _252 = _6801;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2282 <= _1794;
        else
            _2282 <= _252;
    end
    assign _2279 = _2196[3:0];
    assign _2283 = { _2279,
                     _2282 };
    assign _6815 = _2278 + _6710;
    assign _6812 = _2278 + _6710;
    assign _6810 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6813 = _6810 ? _6812 : _2278;
    assign _2272 = _2270 == _1785;
    assign f_pkt_wr1 = f_rmw_go & _2272;
    assign _6803 = f_pkt_wr1 ? _1557 : f_pkt_wv1;
    assign _6805 = f_pkt_acc1 ? _3450 : _6803;
    assign _6807 = f_spec_we ? _1557 : _6805;
    assign _253 = _6807;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pkt_wv1 <= _1557;
        else
            f_pkt_wv1 <= _253;
    end
    assign _2245 = ~ f_pkt_wv1;
    assign _2274 = _2245 | f_pkt_wr1;
    assign _2240 = _2197 & _1919;
    assign f_pkt_push1 = _2239 & _2240;
    assign _2275 = f_pkt_push1 & _2274;
    assign f_pkt_acc1 = _2275 & _2301;
    assign _6816 = f_pkt_acc1 ? _6815 : _6813;
    assign _6818 = _6809 ? _1801 : _6816;
    assign _254 = _6818;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2278 <= _1801;
        else
            _2278 <= _254;
    end
    assign _2284 = _2278 < _2283;
    assign _2298 = _2284 & _2297;
    assign _2301 = _2298 & _2300;
    assign _2812 = ~ _2811;
    assign _2807 = ~ _2806;
    assign _6826 = _6809 ? _3450 : _2800;
    assign _6828 = _6824 ? _1557 : _6826;
    assign _255 = _6828;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2800 <= _1557;
        else
            _2800 <= _255;
    end
    assign _2796 = ~ _1919;
    assign _2797 = _2197 & _2796;
    assign _2801 = _2797 & _2800;
    assign _2803 = _2801 & _2802;
    assign _2808 = _2803 & _2807;
    assign _2813 = _2808 & _2812;
    assign f_pkt_tx_req1 = _2813 & _2301;
    assign _2817 = f_pkt_tx_req1 | _2816;
    assign _6880 = f_pkt_wr0 ? _1557 : f_pkt_wv0;
    assign _2664 = f_pkt_addr0 < _1898;
    assign _2665 = ~ _2664;
    assign _2659 = { gnd,
                     _2643 };
    assign _6836 = _364[0:0];
    assign _6837 = ~ _6836;
    assign _6832 = _1850[4:0];
    assign _6834 = _6832 == _3303;
    assign _6829 = _1850[5:5];
    assign _6831 = _6829 == _1557;
    assign _6835 = _6831 & _6834;
    assign _6838 = _6835 & _6837;
    assign _6839 = _6838 ? _1769 : _2656;
    assign _6840 = _4833 ? _6839 : _2656;
    assign _256 = _6840;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2656 <= _1794;
        else
            _2656 <= _256;
    end
    assign _6848 = _364[0:0];
    assign _6849 = ~ _6848;
    assign _6844 = _1850[4:0];
    assign _6846 = _6844 == _3309;
    assign _6841 = _1850[5:5];
    assign _6843 = _6841 == _1557;
    assign _6847 = _6843 & _6846;
    assign _6850 = _6847 & _6849;
    assign _6851 = _6850 ? _1769 : _2652;
    assign _6852 = _4833 ? _6851 : _2652;
    assign _257 = _6852;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2652 <= _1794;
        else
            _2652 <= _257;
    end
    assign _2653 = _2652[3:0];
    assign _2657 = { _2653,
                     _2656 };
    assign _2658 = { gnd,
                     _2657 };
    assign f_pkt_addr0 = _2658 + _2659;
    assign _2661 = f_pkt_addr0[12:12];
    assign _2662 = ~ _2661;
    assign _6860 = _364[0:0];
    assign _6861 = ~ _6860;
    assign _6856 = _1850[4:0];
    assign _6858 = _6856 == _3315;
    assign _6853 = _1850[5:5];
    assign _6855 = _6853 == _1557;
    assign _6859 = _6855 & _6858;
    assign _6862 = _6859 & _6861;
    assign _6863 = _6862 ? _1769 : _2647;
    assign _6864 = _4833 ? _6863 : _2647;
    assign _258 = _6864;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2647 <= _1794;
        else
            _2647 <= _258;
    end
    assign _2644 = _2586[3:0];
    assign _2648 = { _2644,
                     _2647 };
    assign _6870 = _2643 + _6710;
    assign _6867 = _2643 + _6710;
    assign _6865 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6868 = _6865 ? _6867 : _2643;
    assign _6871 = f_pkt_acc0 ? _6870 : _6868;
    assign _6873 = _6236 ? _1801 : _6871;
    assign _259 = _6873;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2643 <= _1801;
        else
            _2643 <= _259;
    end
    assign _2649 = _2643 < _2648;
    assign _2663 = _2649 & _2662;
    assign _2666 = _2663 & _2665;
    assign _6876 = f_pkt_g1 ? _1785 : _1786;
    assign _6878 = f_pkt_g0 ? _3653 : _6876;
    assign _260 = _6878;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2270 <= _3653;
        else
            _2270 <= _260;
    end
    assign _2637 = _2270 == _3653;
    assign _2266 = ~ _2265;
    assign f_rmw_go = _2248 & _2266;
    assign f_pkt_wr0 = f_rmw_go & _2637;
    assign _2635 = ~ f_pkt_wv0;
    assign _2639 = _2635 | f_pkt_wr0;
    assign _2630 = _2587 & _2315;
    assign f_pkt_push0 = _2629 & _2630;
    assign _2640 = f_pkt_push0 & _2639;
    assign f_pkt_acc0 = _2640 & _2666;
    assign _6882 = f_pkt_acc0 ? _3450 : _6880;
    assign _6884 = f_spec_we ? _1557 : _6882;
    assign _261 = _6884;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pkt_wv0 <= _1557;
        else
            f_pkt_wv0 <= _261;
    end
    assign _2789 = _2587 & _2315;
    assign _2790 = _2789 & f_pkt_wv0;
    assign _2793 = f_pkt_tx_req0 | _2790;
    assign _2794 = ~ _2793;
    assign _2795 = _2769 & _2794;
    assign f_pkt_g1 = _2795 & _2817;
    assign _6885 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6887 = _6809 ? _1557 : _6885;
    assign _6889 = _6824 ? _1557 : _6887;
    assign _262 = _6889;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2811 <= _1557;
        else
            _2811 <= _262;
    end
    assign _6893 = _2811 ? _3129 : _6892;
    assign _263 = _6893;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6892 <= _1794;
        else
            _6892 <= _263;
    end
    assign _264 = _6892;
    assign _5374 = _5186 == _3345;
    assign _5375 = _5183 & _5374;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5376 <= _641;
        else
            if (_5375)
                _5376 <= _5176;
    end
    assign _5368 = _5186 == _3339;
    assign _5369 = _5183 & _5368;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5370 <= _641;
        else
            if (_5369)
                _5370 <= _5176;
    end
    assign _5362 = _5186 == _3333;
    assign _5363 = _5183 & _5362;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5364 <= _641;
        else
            if (_5363)
                _5364 <= _5176;
    end
    assign _5356 = _5186 == _3327;
    assign _5357 = _5183 & _5356;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5358 <= _641;
        else
            if (_5357)
                _5358 <= _5176;
    end
    assign _5350 = _5186 == _3321;
    assign _5351 = _5183 & _5350;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5352 <= _641;
        else
            if (_5351)
                _5352 <= _5176;
    end
    assign _5344 = _5186 == _3315;
    assign _5345 = _5183 & _5344;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5346 <= _641;
        else
            if (_5345)
                _5346 <= _5176;
    end
    assign _5338 = _5186 == _3309;
    assign _5339 = _5183 & _5338;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5340 <= _641;
        else
            if (_5339)
                _5340 <= _5176;
    end
    assign _5332 = _5186 == _3303;
    assign _5333 = _5183 & _5332;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5334 <= _641;
        else
            if (_5333)
                _5334 <= _5176;
    end
    assign _5326 = _5186 == _3297;
    assign _5327 = _5183 & _5326;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5328 <= _641;
        else
            if (_5327)
                _5328 <= _5176;
    end
    assign _5320 = _5186 == _3291;
    assign _5321 = _5183 & _5320;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5322 <= _641;
        else
            if (_5321)
                _5322 <= _5176;
    end
    assign _5314 = _5186 == _3285;
    assign _5315 = _5183 & _5314;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5316 <= _641;
        else
            if (_5315)
                _5316 <= _5176;
    end
    assign _5308 = _5186 == _3279;
    assign _5309 = _5183 & _5308;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5310 <= _641;
        else
            if (_5309)
                _5310 <= _5176;
    end
    assign _5302 = _5186 == _3273;
    assign _5303 = _5183 & _5302;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5304 <= _641;
        else
            if (_5303)
                _5304 <= _5176;
    end
    assign _5296 = _5186 == _3267;
    assign _5297 = _5183 & _5296;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5298 <= _641;
        else
            if (_5297)
                _5298 <= _5176;
    end
    assign _5290 = _5186 == _3261;
    assign _5291 = _5183 & _5290;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5292 <= _641;
        else
            if (_5291)
                _5292 <= _5176;
    end
    assign _5284 = _5186 == _3255;
    assign _5285 = _5183 & _5284;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5286 <= _641;
        else
            if (_5285)
                _5286 <= _5176;
    end
    assign _5278 = _5186 == _3249;
    assign _5279 = _5183 & _5278;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5280 <= _641;
        else
            if (_5279)
                _5280 <= _5176;
    end
    assign _5272 = _5186 == _3243;
    assign _5273 = _5183 & _5272;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5274 <= _641;
        else
            if (_5273)
                _5274 <= _5176;
    end
    assign _5266 = _5186 == _3237;
    assign _5267 = _5183 & _5266;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5268 <= _641;
        else
            if (_5267)
                _5268 <= _5176;
    end
    assign _5260 = _5186 == _3231;
    assign _5261 = _5183 & _5260;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5262 <= _641;
        else
            if (_5261)
                _5262 <= _5176;
    end
    assign _5254 = _5186 == _3225;
    assign _5255 = _5183 & _5254;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5256 <= _641;
        else
            if (_5255)
                _5256 <= _5176;
    end
    assign _5248 = _5186 == _3219;
    assign _5249 = _5183 & _5248;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5250 <= _641;
        else
            if (_5249)
                _5250 <= _5176;
    end
    assign _5242 = _5186 == _3213;
    assign _5243 = _5183 & _5242;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5244 <= _641;
        else
            if (_5243)
                _5244 <= _5176;
    end
    assign _5236 = _5186 == _3207;
    assign _5237 = _5183 & _5236;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5238 <= _641;
        else
            if (_5237)
                _5238 <= _5176;
    end
    assign _5230 = _5186 == _3201;
    assign _5231 = _5183 & _5230;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5232 <= _641;
        else
            if (_5231)
                _5232 <= _5176;
    end
    assign _5224 = _5186 == _3195;
    assign _5225 = _5183 & _5224;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5226 <= _641;
        else
            if (_5225)
                _5226 <= _5176;
    end
    assign _5218 = _5186 == _3189;
    assign _5219 = _5183 & _5218;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5220 <= _641;
        else
            if (_5219)
                _5220 <= _5176;
    end
    assign _5212 = _5186 == _3183;
    assign _5213 = _5183 & _5212;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5214 <= _641;
        else
            if (_5213)
                _5214 <= _5176;
    end
    assign _5206 = _5186 == _3177;
    assign _5207 = _5183 & _5206;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5208 <= _641;
        else
            if (_5207)
                _5208 <= _5176;
    end
    assign _5200 = _5186 == _3171;
    assign _5201 = _5183 & _5200;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5202 <= _641;
        else
            if (_5201)
                _5202 <= _5176;
    end
    assign _5194 = _5186 == _3165;
    assign _5195 = _5183 & _5194;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5196 <= _641;
        else
            if (_5195)
                _5196 <= _5176;
    end
    assign _6895 = _5186 + _3165;
    assign _6896 = _5183 ? _6895 : _5186;
    assign _265 = _6896;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5186 <= _3159;
        else
            _5186 <= _265;
    end
    assign _5188 = _5186 == _3159;
    assign _5189 = _5183 & _5188;
    assign _6903 = _4416 & _4419;
    assign _6904 = _6903 ? g_byte : _6901;
    assign _6902 = _6898 ? g_byte : _6901;
    assign _6905 = _4423 ? _6904 : _6902;
    assign _266 = _6905;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6901 <= _1794;
        else
            _6901 <= _266;
    end
    assign _7052 = _4416 ? _6901 : g_byte;
    assign _6913 = _6912 ? f_eng_d : _6910;
    assign _6911 = _6907 ? f_eng_d : _6910;
    assign _6914 = _4482 ? _6913 : _6911;
    assign _6915 = _281 ? _6910 : _6914;
    assign _267 = _6915;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6910 <= _1794;
        else
            _6910 <= _267;
    end
    assign _5156 = f_rx_sr[0:0];
    assign _5158 = { _5156,
                     _1781 };
    assign _5154 = f_rx_sr[7:7];
    assign _5155 = { _1781,
                     _5154 };
    assign _5159 = f_rx_msb ? _5158 : _5155;
    assign _5149 = f_rx_sr[1:0];
    assign _5151 = { _5149,
                     _8716 };
    assign _5147 = f_rx_sr[7:6];
    assign _5148 = { _8716,
                     _5147 };
    assign _5152 = f_rx_msb ? _5151 : _5148;
    assign _5142 = f_rx_sr[2:0];
    assign _5144 = { _5142,
                     _3159 };
    assign _5140 = f_rx_sr[7:5];
    assign _5141 = { _3159,
                     _5140 };
    assign _5145 = f_rx_msb ? _5144 : _5141;
    assign _5135 = f_rx_sr[3:0];
    assign _5137 = { _5135,
                     _2759 };
    assign _5133 = f_rx_sr[7:4];
    assign _5134 = { _2759,
                     _5133 };
    assign _5138 = f_rx_msb ? _5137 : _5134;
    assign _5128 = f_rx_sr[4:0];
    assign _5130 = { _5128,
                     _1565 };
    assign _5126 = f_rx_sr[7:3];
    assign _5127 = { _1565,
                     _5126 };
    assign _5131 = f_rx_msb ? _5130 : _5127;
    assign _5121 = f_rx_sr[5:0];
    assign _5123 = { _5121,
                     _3653 };
    assign _5119 = f_rx_sr[7:2];
    assign _5120 = { _3653,
                     _5119 };
    assign _5124 = f_rx_msb ? _5123 : _5120;
    assign _5114 = f_rx_sr[6:0];
    assign _5116 = { _5114,
                     _1557 };
    assign _5112 = f_rx_sr[7:1];
    assign _5113 = { _1557,
                     _5112 };
    assign _5117 = f_rx_msb ? _5116 : _5113;
    assign _6919 = f_a_rx_op == _1786;
    assign _6921 = _6919 ? _3450 : f_rx_msb;
    assign _6917 = f_a_rx_op == _1785;
    assign _6923 = _6917 ? _1557 : _6921;
    assign _6924 = f_act_en ? _6923 : f_rx_msb;
    assign _268 = _6924;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_rx_msb <= _1557;
        else
            f_rx_msb <= _268;
    end
    assign _5110 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5105 = f_rx_n[2:0];
    assign _5106 = _1565 - _5105;
    always @* begin
        case (_5106)
        0:
            _5160 = _5110;
        1:
            _5160 = _5117;
        2:
            _5160 = _5124;
        3:
            _5160 = _5131;
        4:
            _5160 = _5138;
        5:
            _5160 = _5145;
        6:
            _5160 = _5152;
        default:
            _5160 = _5159;
        endcase
    end
    assign _6942 = _5963[3:0];
    assign _6941 = f_rx_sr[3:0];
    assign _6943 = { _6941,
                     _6942 };
    assign _6939 = _5963[1:0];
    assign _6938 = f_rx_sr[5:0];
    assign _6940 = { _6938,
                     _6939 };
    assign _6936 = _5963[0:0];
    assign _6935 = f_rx_sr[6:0];
    assign _6937 = { _6935,
                     _6936 };
    always @* begin
        case (_5957)
        0:
            _6944 = _6937;
        1:
            _6944 = _6940;
        2:
            _6944 = _6943;
        default:
            _6944 = _5963;
        endcase
    end
    assign _6932 = f_rx_sr[7:4];
    assign _6931 = _5963[3:0];
    assign _6933 = { _6931,
                     _6932 };
    assign _6929 = f_rx_sr[7:2];
    assign _6928 = _5963[1:0];
    assign _6930 = { _6928,
                     _6929 };
    assign _6926 = f_rx_sr[7:1];
    always @* begin
        case (_5957)
        0:
            _5962 = _3520;
        1:
            _5962 = _3521;
        2:
            _5962 = _3522;
        default:
            _5962 = _1792;
        endcase
    end
    assign _5942 = _5940[7:4];
    assign _5943 = { _2759,
                     _5942 };
    assign _5938 = _5936[7:2];
    assign _5939 = { _3653,
                     _5938 };
    assign _5934 = _5932[7:1];
    assign _5935 = { _1557,
                     _5934 };
    assign _5928 = _471[2:2];
    assign _5929 = { _5928,
                     _5928 };
    assign _5930 = { _5929,
                     _5929 };
    assign _5931 = { _5930,
                     _5930 };
    assign _5932 = f_pins_s ^ _5931;
    assign _5927 = _5924[0:0];
    assign _5936 = _5927 ? _5935 : _5932;
    assign _5926 = _5924[1:1];
    assign _5940 = _5926 ? _5939 : _5936;
    assign _5925 = _5924[2:2];
    assign _5944 = _5925 ? _5943 : _5940;
    assign _5963 = _5944 & _5962;
    assign _6925 = _5963[0:0];
    assign _6927 = { _6925,
                     _6926 };
    always @* begin
        case (_5957)
        0:
            _6934 = _6927;
        1:
            _6934 = _6930;
        2:
            _6934 = _6933;
        default:
            _6934 = _5963;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6945 = f_rx_sr;
        1:
            _6945 = _6934;
        2:
            _6945 = _6944;
        default:
            _6945 = f_rx_sr;
        endcase
    end
    assign _6946 = f_act_en ? _6945 : f_rx_sr;
    assign _269 = _6946;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_rx_sr <= _1794;
        else
            f_rx_sr <= _269;
    end
    assign _5161 = f_partial ? _5160 : f_rx_sr;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_eng_d <= _1794;
        else
            f_eng_d <= _5161;
    end
    assign _6912 = f_eng_wait & f_eng_push;
    assign _7047 = _6912 ? f_eng_wait : _1557;
    assign _6906 = ~ f_eng_wait;
    assign _6907 = _6906 & f_eng_push;
    assign _7045 = _6907 ? _3450 : f_eng_wait;
    assign _7034 = _7032[3:0];
    assign _5955 = _5951[4:3];
    assign _6959 = _1769[4:0];
    assign _6955 = _1850[3:0];
    assign _6957 = _6955 == _2699;
    assign _6952 = _1850[4:4];
    assign _6953 = ~ _6952;
    assign _6950 = _1850[5:5];
    assign _6948 = _1753 == _1565;
    assign _6949 = _1752 & _6948;
    assign _6951 = _6949 & _6950;
    assign _6954 = _6951 & _6953;
    assign _6958 = _6954 & _6957;
    assign _6960 = _6958 ? _6959 : _5951;
    assign _270 = _6960;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5951 <= _3159;
        else
            _5951 <= _270;
    end
    assign _5952 = _5951[2:0];
    assign _5924 = _5923[2:0];
    assign _5953 = _5924 == _5952;
    assign _5956 = _5953 ? _5955 : _3653;
    assign _5922 = _5914[39:35];
    assign _5921 = _5914[34:30];
    assign _5920 = _5914[29:25];
    assign _5919 = _5914[24:20];
    assign _5918 = _5914[19:15];
    assign _5917 = _5914[14:10];
    assign _5916 = _5914[9:5];
    assign _6974 = _1769[4:0];
    assign _6971 = _1850[2:0];
    assign _6973 = _6971 == _1565;
    assign _6975 = _6973 ? _6974 : _5913;
    assign _6976 = _6970 ? _6975 : _5913;
    assign _271 = _6976;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5913 <= _3159;
        else
            _5913 <= _271;
    end
    assign _6980 = _1769[4:0];
    assign _6977 = _1850[2:0];
    assign _6979 = _6977 == _3379;
    assign _6981 = _6979 ? _6980 : _5910;
    assign _6982 = _6970 ? _6981 : _5910;
    assign _272 = _6982;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5910 <= _3165;
        else
            _5910 <= _272;
    end
    assign _6986 = _1769[4:0];
    assign _6983 = _1850[2:0];
    assign _6985 = _6983 == _3385;
    assign _6987 = _6985 ? _6986 : _5907;
    assign _6988 = _6970 ? _6987 : _5907;
    assign _273 = _6988;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5907 <= _3171;
        else
            _5907 <= _273;
    end
    assign _6992 = _1769[4:0];
    assign _6989 = _1850[2:0];
    assign _6991 = _6989 == _3391;
    assign _6993 = _6991 ? _6992 : _5904;
    assign _6994 = _6970 ? _6993 : _5904;
    assign _274 = _6994;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5904 <= _3177;
        else
            _5904 <= _274;
    end
    assign _6998 = _1769[4:0];
    assign _6995 = _1850[2:0];
    assign _6997 = _6995 == _3397;
    assign _6999 = _6997 ? _6998 : _5901;
    assign _7000 = _6970 ? _6999 : _5901;
    assign _275 = _7000;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5901 <= _3183;
        else
            _5901 <= _275;
    end
    assign _7004 = _1769[4:0];
    assign _7001 = _1850[2:0];
    assign _7003 = _7001 == _3403;
    assign _7005 = _7003 ? _7004 : _5898;
    assign _7006 = _6970 ? _7005 : _5898;
    assign _276 = _7006;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5898 <= _3189;
        else
            _5898 <= _276;
    end
    assign _7010 = _1769[4:0];
    assign _7007 = _1850[2:0];
    assign _7009 = _7007 == _3409;
    assign _7011 = _7009 ? _7010 : _5895;
    assign _7012 = _6970 ? _7011 : _5895;
    assign _277 = _7012;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5895 <= _3195;
        else
            _5895 <= _277;
    end
    assign _7016 = _1769[4:0];
    assign _7013 = _1850[2:0];
    assign _7015 = _7013 == _3415;
    assign _7017 = _7015 ? _7016 : _5892;
    assign _6968 = _1850[3:3];
    assign _6969 = ~ _6968;
    assign _6966 = _1850[4:4];
    assign _6964 = _1850[5:5];
    assign _6962 = _1753 == _1565;
    assign _6963 = _1752 & _6962;
    assign _6965 = _6963 & _6964;
    assign _6967 = _6965 & _6966;
    assign _6970 = _6967 & _6969;
    assign _7018 = _6970 ? _7017 : _5892;
    assign _278 = _7018;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5892 <= _3201;
        else
            _5892 <= _278;
    end
    assign _5914 = { _5892,
                     _5895,
                     _5898,
                     _5901,
                     _5904,
                     _5907,
                     _5910,
                     _5913 };
    assign _5915 = _5914[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5923 = _5915;
        1:
            _5923 = _5916;
        2:
            _5923 = _5917;
        3:
            _5923 = _5918;
        4:
            _5923 = _5919;
        5:
            _5923 = _5920;
        6:
            _5923 = _5921;
        default:
            _5923 = _5922;
        endcase
    end
    assign _5945 = _5923[4:3];
    assign _5947 = _5945 == _3653;
    assign _5948 = ~ _5947;
    assign _5957 = _5948 ? _5945 : _5956;
    always @* begin
        case (_5957)
        0:
            _7031 = _3165;
        1:
            _7031 = _3171;
        2:
            _7031 = _3183;
        default:
            _7031 = _3207;
        endcase
    end
    assign _7026 = { gnd,
                     f_rx_n };
    assign _7032 = _7026 + _7031;
    assign _7033 = _3207 < _7032;
    assign _7036 = _7033 ? _2719 : _7034;
    assign _7022 = f_a_rx_op == _3686;
    assign _7024 = _7022 ? _2759 : f_rx_n;
    assign _7020 = f_a_rx_op == _1786;
    assign _7037 = _7020 ? _7036 : _7024;
    assign _7019 = f_a_rx_op == _1785;
    assign _7038 = _7019 ? _7036 : _7037;
    assign _7039 = f_act_en ? _7038 : f_rx_n;
    assign _279 = _7039;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_rx_n <= _2759;
        else
            f_rx_n <= _279;
    end
    assign _4469 = f_rx_n == _2759;
    assign _4470 = ~ _4469;
    assign _3516 = _1136[102:100];
    assign _3515 = _1130[102:100];
    assign _3514 = _1124[102:100];
    assign _3513 = _496[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3513;
        1:
            f_w_rx_pin = _3514;
        2:
            f_w_rx_pin = _3515;
        default:
            f_w_rx_pin = _3516;
        endcase
    end
    assign _4462 = f_w_rx_pin[0:0];
    assign _4461 = ~ f_entry_now;
    assign f_partial = _4461 & _4462;
    assign _4464 = ~ f_partial;
    assign _4471 = _4464 | _4470;
    assign _3508 = _1136[97:96];
    assign _3507 = _1130[97:96];
    assign _3506 = _1124[97:96];
    assign _3505 = _496[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3505;
        1:
            f_w_rx_op = _3506;
        2:
            f_w_rx_op = _3507;
        default:
            f_w_rx_op = _3508;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3653 : f_w_rx_op;
    assign _4459 = f_a_rx_op == _3686;
    assign _4460 = f_act_en & _4459;
    assign _4472 = _4460 & _4471;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_eng_push <= _1557;
        else
            f_eng_push <= _4472;
    end
    assign _4481 = f_eng_wait | f_eng_push;
    assign _4478 = _4416 | _4419;
    assign _4479 = ~ _4478;
    assign _4477 = ~ _4383;
    assign _4480 = _4477 & _4479;
    assign _4482 = _4480 & _4481;
    assign _7048 = _4482 ? _7047 : _7045;
    assign _5995 = _1703[6:6];
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7042 <= _1557;
        else
            _7042 <= f_viol_now;
    end
    assign _280 = _7042;
    assign _7043 = _280 & _5995;
    assign _281 = _7043;
    assign _7050 = _281 ? _1557 : _7048;
    assign _282 = _7050;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_eng_wait <= _1557;
        else
            f_eng_wait <= _282;
    end
    assign _7051 = f_eng_wait ? _6910 : f_eng_d;
    assign _7053 = _4423 ? _7052 : _7051;
    assign _7054 = _4383 ? g_byte_0 : _7053;
    assign _283 = _7054;
    assign _284 = _283;
    assign _5175 = { gnd,
                     _284 };
    assign _7055 = _6587 ? _1769 : _5173;
    assign _285 = _7055;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5173 <= _1794;
        else
            _5173 <= _285;
    end
    assign _7056 = _1850[15:15];
    assign _6586 = _1753 == _3397;
    assign _6587 = _1752 & _6586;
    assign _7057 = _6587 ? _7056 : _5170;
    assign _286 = _7057;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5170 <= _1557;
        else
            _5170 <= _286;
    end
    assign _5174 = { _5170,
                     _5173 };
    assign _5176 = _313 ? _5175 : _5174;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5190 <= _641;
        else
            if (_5189)
                _5190 <= _5176;
    end
    assign _7063 = _5167 + _3165;
    assign _7060 = ~ f_tx_empty;
    assign _4607 = ~ _1919;
    assign _4608 = _2197 & _4607;
    assign _4609 = ~ _4608;
    assign _4610 = _4606 & _4609;
    assign _4600 = ~ _2315;
    assign _4601 = _2587 & _4600;
    assign _4602 = ~ _4601;
    assign _4603 = _4599 & _4602;
    assign _4611 = _4603 | _4610;
    assign _4561 = f_a_tx_op == _1786;
    assign _4555 = _617[28:27];
    assign _4554 = _577[28:27];
    assign _4556 = _603 ? _4555 : _4554;
    assign _4552 = _1136[95:94];
    assign _4551 = _1130[95:94];
    assign _4550 = _1124[95:94];
    assign _4549 = _496[95:94];
    always @* begin
        case (f_winner)
        0:
            _4553 = _4549;
        1:
            _4553 = _4550;
        2:
            _4553 = _4551;
        default:
            _4553 = _4552;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _4556 : _4553;
    assign _4559 = f_a_tx_op == _1785;
    assign _4562 = _4559 | _4561;
    assign _7058 = f_act_en & _4562;
    assign _7059 = _7058 | _4611;
    assign _287 = _7059;
    assign _7061 = _287 & _7060;
    assign _7064 = _7061 ? _7063 : _5167;
    assign _288 = _7064;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _5167 <= _3159;
        else
            _5167 <= _288;
    end
    always @* begin
        case (_5167)
        0:
            _5377 = _5190;
        1:
            _5377 = _5196;
        2:
            _5377 = _5202;
        3:
            _5377 = _5208;
        4:
            _5377 = _5214;
        5:
            _5377 = _5220;
        6:
            _5377 = _5226;
        7:
            _5377 = _5232;
        8:
            _5377 = _5238;
        9:
            _5377 = _5244;
        10:
            _5377 = _5250;
        11:
            _5377 = _5256;
        12:
            _5377 = _5262;
        13:
            _5377 = _5268;
        14:
            _5377 = _5274;
        15:
            _5377 = _5280;
        16:
            _5377 = _5286;
        17:
            _5377 = _5292;
        18:
            _5377 = _5298;
        19:
            _5377 = _5304;
        20:
            _5377 = _5310;
        21:
            _5377 = _5316;
        22:
            _5377 = _5322;
        23:
            _5377 = _5328;
        24:
            _5377 = _5334;
        25:
            _5377 = _5340;
        26:
            _5377 = _5346;
        27:
            _5377 = _5352;
        28:
            _5377 = _5358;
        29:
            _5377 = _5364;
        30:
            _5377 = _5370;
        default:
            _5377 = _5376;
        endcase
    end
    assign _5378 = _5377[7:0];
    assign _6307 = ~ _1919;
    assign _6308 = _2197 & _6307;
    assign _6309 = _6308 ? _264 : _5378;
    assign _289 = _2806;
    assign _4584 = ~ _289;
    assign _4582 = ~ _1919;
    assign _4583 = _2197 & _4582;
    assign _4585 = _4583 ? _4584 : f_tx_empty;
    assign _6311 = _4585 ? _1792 : _6309;
    assign _7071 = g_byte[7:1];
    assign _7072 = { _4708,
                     _7071 };
    assign _7069 = g_byte[6:0];
    assign _7070 = { _7069,
                     _4708 };
    assign _7073 = _6306 ? _7072 : _7070;
    assign _7074 = _2181 ? _7073 : _7068;
    assign _7075 = _2168 ? _7074 : _7068;
    assign _7076 = _2146 ? _7075 : _7068;
    assign _7077 = _4717 ? _7068 : _7076;
    assign _7065 = g_data_left ? _6312 : g_byte;
    assign _7066 = _2145 ? g_byte : _7065;
    assign _7067 = _2221 ? _7066 : g_byte;
    assign _7068 = _2213 ? _7067 : g_byte;
    assign _7078 = _2132 ? _7077 : _7068;
    assign _290 = _7078;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_byte <= _1794;
        else
            g_byte <= _290;
    end
    assign _4579 = g_bitpos == _1565;
    assign _4576 = ~ _2145;
    assign _4577 = _4576 & g_data_left;
    assign _4580 = _4577 & _4579;
    assign _6312 = _4580 ? _6311 : g_byte;
    assign _6313 = _6312[0:0];
    assign _6321 = { _6313,
                     _6314,
                     _6315,
                     _6316,
                     _6317,
                     _6318,
                     _6319,
                     _6320 };
    assign _6306 = _1918[5:5];
    assign _6322 = _6306 ? _6312 : _6321;
    assign _6323 = _6322[0:0];
    assign _7086 = g_bitpos + _3379;
    assign _7087 = _2181 ? _7086 : _7084;
    assign _7088 = _2168 ? _7087 : _7084;
    assign _7089 = _2146 ? _7088 : _7084;
    assign _7090 = _4717 ? _7084 : _7089;
    assign _7080 = g_bitpos + _3379;
    assign _7081 = g_data_left ? _7080 : g_bitpos;
    assign _7082 = _2145 ? g_bitpos : _7081;
    assign _7083 = _2221 ? _7082 : g_bitpos;
    assign _7084 = _2213 ? _7083 : g_bitpos;
    assign _7091 = _2132 ? _7090 : _7084;
    assign _7093 = _3560 ? _1565 : _7091;
    assign _291 = _7093;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_bitpos <= _1565;
        else
            g_bitpos <= _291;
    end
    always @* begin
        case (g_bitpos)
        0:
            _6331 = _6323;
        1:
            _6331 = _6324;
        2:
            _6331 = _6325;
        3:
            _6331 = _6326;
        4:
            _6331 = _6327;
        5:
            _6331 = _6328;
        6:
            _6331 = _6329;
        default:
            _6331 = _6330;
        endcase
    end
    assign _5691 = _1918[7:7];
    assign _7104 = _364[1:1];
    assign _7105 = ~ _7104;
    assign _7100 = _1850[4:0];
    assign _7102 = _7100 == _3231;
    assign _7097 = _1850[5:5];
    assign _7099 = _7097 == _3450;
    assign _7103 = _7099 & _7102;
    assign _7106 = _7103 & _7105;
    assign _7107 = _7106 ? _1769 : _7096;
    assign _7108 = _4833 ? _7107 : _7096;
    assign _292 = _7108;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7096 <= _1794;
        else
            _7096 <= _292;
    end
    assign _7119 = _364[1:1];
    assign _7120 = ~ _7119;
    assign _7115 = _1850[4:0];
    assign _7117 = _7115 == _3237;
    assign _7112 = _1850[5:5];
    assign _7114 = _7112 == _3450;
    assign _7118 = _7114 & _7117;
    assign _7121 = _7118 & _7120;
    assign _7122 = _7121 ? _1769 : _7111;
    assign _7123 = _4833 ? _7122 : _7111;
    assign _293 = _7123;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7111 <= _1794;
        else
            _7111 <= _293;
    end
    assign _7134 = _364[1:1];
    assign _7135 = ~ _7134;
    assign _7130 = _1850[4:0];
    assign _7132 = _7130 == _3243;
    assign _7127 = _1850[5:5];
    assign _7129 = _7127 == _3450;
    assign _7133 = _7129 & _7132;
    assign _7136 = _7133 & _7135;
    assign _7137 = _7136 ? _1769 : _7126;
    assign _7138 = _4833 ? _7137 : _7126;
    assign _294 = _7138;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7126 <= _1794;
        else
            _7126 <= _294;
    end
    assign _7149 = _364[1:1];
    assign _7150 = ~ _7149;
    assign _7145 = _1850[4:0];
    assign _7147 = _7145 == _3249;
    assign _7142 = _1850[5:5];
    assign _7144 = _7142 == _3450;
    assign _7148 = _7144 & _7147;
    assign _7151 = _7148 & _7150;
    assign _7152 = _7151 ? _1769 : _7141;
    assign _7153 = _4833 ? _7152 : _7141;
    assign _295 = _7153;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7141 <= _1794;
        else
            _7141 <= _295;
    end
    assign _7314 = { _7141,
                     _7126,
                     _7111,
                     _7096 };
    assign _7307 = g_crc[30:0];
    assign _7309 = { _7307,
                     _1557 };
    assign _7300 = g_crc[31:31];
    assign _7301 = _4708 ^ _7300;
    assign _7303 = _7301 ? _7280 : _1758;
    assign _7297 = g_crc[30:0];
    assign _7299 = { _7297,
                     _1557 };
    assign _7304 = _7299 ^ _7303;
    assign _7161 = _364[1:1];
    assign _7162 = ~ _7161;
    assign _7157 = _1850[4:0];
    assign _7159 = _7157 == _3291;
    assign _7154 = _1850[5:5];
    assign _7156 = _7154 == _3450;
    assign _7160 = _7156 & _7159;
    assign _7163 = _7160 & _7162;
    assign _7164 = _7163 ? _1769 : _6663;
    assign _7165 = _4833 ? _7164 : _6663;
    assign _296 = _7165;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6663 <= _1794;
        else
            _6663 <= _296;
    end
    assign _6664 = _6663[5:0];
    assign _7293 = g_cnt[5:0];
    assign _7294 = _7293 < _6664;
    assign _7295 = ~ _7294;
    assign _7288 = g_cnt[15:6];
    assign _7290 = _7288 == _1569;
    assign _7291 = ~ _7290;
    assign _7173 = _364[1:1];
    assign _7174 = ~ _7173;
    assign _7169 = _1850[4:0];
    assign _7171 = _7169 == _3201;
    assign _7166 = _1850[5:5];
    assign _7168 = _7166 == _3450;
    assign _7172 = _7168 & _7171;
    assign _7175 = _7172 & _7174;
    assign _7176 = _7175 ? _1769 : _2176;
    assign _7177 = _4833 ? _7176 : _2176;
    assign _297 = _7177;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2176 <= _1794;
        else
            _2176 <= _297;
    end
    assign _5591 = _2176[6:6];
    assign _7287 = ~ _5591;
    assign _7292 = _7287 | _7291;
    assign _7296 = _7292 | _7295;
    assign _7305 = _7296 ? _7304 : _7286;
    assign _7306 = _2168 ? _7305 : _7286;
    assign _7188 = _364[1:1];
    assign _7189 = ~ _7188;
    assign _7184 = _1850[4:0];
    assign _7186 = _7184 == _3195;
    assign _7181 = _1850[5:5];
    assign _7183 = _7181 == _3450;
    assign _7187 = _7183 & _7186;
    assign _7190 = _7187 & _7189;
    assign _7191 = _7190 ? _1769 : _7180;
    assign _7192 = _4833 ? _7191 : _7180;
    assign _298 = _7192;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7180 <= _1794;
        else
            _7180 <= _298;
    end
    assign _7207 = _7180[5:0];
    assign _7202 = g_left - _5710;
    assign _7203 = _5686 ? _7202 : _7200;
    assign _7204 = _2146 ? _7203 : _7200;
    assign _7205 = _4717 ? _7200 : _7204;
    assign _7196 = g_left - _5710;
    assign _7197 = g_data_left ? g_left : _7196;
    assign _7198 = _2145 ? g_left : _7197;
    assign _7199 = _2221 ? _7198 : g_left;
    assign _7200 = _2213 ? _7199 : g_left;
    assign _7206 = _2132 ? _7205 : _7200;
    assign _7208 = _7194 ? _7207 : _7206;
    assign _7210 = _3560 ? _8716 : _7208;
    assign _299 = _7210;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_left <= _8716;
        else
            g_left <= _299;
    end
    assign _2219 = g_left == _8716;
    assign _2220 = ~ _2219;
    assign _5684 = ~ g_data_left;
    assign _5683 = _2132 & _2146;
    assign _5685 = _5683 & _5684;
    assign _5686 = _5685 & _2220;
    assign _7310 = _5686 ? _7309 : _7306;
    assign _7311 = _2146 ? _7310 : _7286;
    assign _7312 = _4717 ? _7286 : _7311;
    assign _7221 = _364[1:1];
    assign _7222 = ~ _7221;
    assign _7217 = _1850[4:0];
    assign _7219 = _7217 == _3207;
    assign _7214 = _1850[5:5];
    assign _7216 = _7214 == _3450;
    assign _7220 = _7216 & _7219;
    assign _7223 = _7220 & _7222;
    assign _7224 = _7223 ? _1769 : _7213;
    assign _7225 = _4833 ? _7224 : _7213;
    assign _300 = _7225;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7213 <= _1794;
        else
            _7213 <= _300;
    end
    assign _7236 = _364[1:1];
    assign _7237 = ~ _7236;
    assign _7232 = _1850[4:0];
    assign _7234 = _7232 == _3213;
    assign _7229 = _1850[5:5];
    assign _7231 = _7229 == _3450;
    assign _7235 = _7231 & _7234;
    assign _7238 = _7235 & _7237;
    assign _7239 = _7238 ? _1769 : _7228;
    assign _7240 = _4833 ? _7239 : _7228;
    assign _301 = _7240;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7228 <= _1794;
        else
            _7228 <= _301;
    end
    assign _7251 = _364[1:1];
    assign _7252 = ~ _7251;
    assign _7247 = _1850[4:0];
    assign _7249 = _7247 == _3219;
    assign _7244 = _1850[5:5];
    assign _7246 = _7244 == _3450;
    assign _7250 = _7246 & _7249;
    assign _7253 = _7250 & _7252;
    assign _7254 = _7253 ? _1769 : _7243;
    assign _7255 = _4833 ? _7254 : _7243;
    assign _302 = _7255;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7243 <= _1794;
        else
            _7243 <= _302;
    end
    assign _7266 = _364[1:1];
    assign _7267 = ~ _7266;
    assign _7262 = _1850[4:0];
    assign _7264 = _7262 == _3225;
    assign _7259 = _1850[5:5];
    assign _7261 = _7259 == _3450;
    assign _7265 = _7261 & _7264;
    assign _7268 = _7265 & _7267;
    assign _7269 = _7268 ? _1769 : _7258;
    assign _7270 = _4833 ? _7269 : _7258;
    assign _303 = _7270;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7258 <= _1794;
        else
            _7258 <= _303;
    end
    assign _7280 = { _7258,
                     _7243,
                     _7228,
                     _7213 };
    assign _7277 = g_crc[31:31];
    assign _7278 = _6333 ^ _7277;
    assign _7281 = _7278 ? _7280 : _1758;
    assign _7274 = g_crc[30:0];
    assign _7276 = { _7274,
                     _1557 };
    assign _7282 = _7276 ^ _7281;
    assign _7271 = g_crc[30:0];
    assign _7273 = { _7271,
                     _1557 };
    assign _7283 = g_data_left ? _7282 : _7273;
    assign _7284 = _2145 ? g_crc : _7283;
    assign _7285 = _2221 ? _7284 : g_crc;
    assign _7286 = _2213 ? _7285 : g_crc;
    assign _7313 = _2132 ? _7312 : _7286;
    assign _7315 = _3560 ? _7314 : _7313;
    assign _7317 = _3564 ? _1758 : _7315;
    assign _304 = _7317;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_crc <= _1758;
        else
            g_crc <= _304;
    end
    assign _5690 = g_crc[31:31];
    assign _5692 = _5690 ^ _5691;
    assign _6332 = g_data_left ? _6331 : _5692;
    assign _6333 = _2145 ? _4714 : _6332;
    assign _7318 = _2221 ? _6333 : g_last;
    assign _7319 = _2213 ? _7318 : g_last;
    assign _7321 = _2132 ? _7320 : _7319;
    assign _7323 = _3560 ? _3450 : _7321;
    assign _305 = _7323;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_last <= vdd;
        else
            g_last <= _305;
    end
    assign _4713 = ~ g_last;
    assign _4710 = _2136 == _1785;
    assign _4714 = _4710 ? _4713 : gnd;
    assign _7325 = _1953 == _1785;
    assign _7326 = _7325 ? _1943 : g_prev;
    assign _7327 = _2132 ? _7326 : g_prev;
    assign _7329 = _3560 ? _3450 : _7327;
    assign _306 = _7329;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_prev <= vdd;
        else
            g_prev <= _306;
    end
    assign _4707 = _1943 == g_prev;
    assign _7330 = _2045 ? _1943 : _4703;
    assign _7331 = _2132 ? _4703 : _7330;
    assign _307 = _7331;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4703 <= _1557;
        else
            _4703 <= _307;
    end
    assign _4699 = ~ _2045;
    assign _7333 = _2045 ? _3450 : _4697;
    assign _7335 = _2132 ? _1557 : _7333;
    assign _7337 = _3560 ? _1557 : _7335;
    assign _308 = _7337;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4697 <= _1557;
        else
            _4697 <= _308;
    end
    assign _4693 = ~ _1927;
    assign _4694 = _1955 & _4693;
    assign _4698 = _4694 & _4697;
    assign _4700 = _4698 & _4699;
    assign _4704 = _4700 ? _4703 : _1943;
    assign _4692 = _1953 == _1785;
    assign _4708 = _4692 ? _4707 : _4704;
    assign _4715 = _4708 == _4714;
    assign _4716 = ~ _4715;
    assign _4717 = _2145 & _4716;
    assign _7348 = _4717 ? _7343 : _7347;
    assign _7339 = g_cnt + _8245;
    assign _7340 = g_data_left ? _7339 : g_cnt;
    assign _7341 = _2145 ? g_cnt : _7340;
    assign _7342 = _2221 ? _7341 : g_cnt;
    assign _7343 = _2213 ? _7342 : g_cnt;
    assign _7349 = _2132 ? _7348 : _7343;
    assign _7351 = _3560 ? _1683 : _7349;
    assign _309 = _7351;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_cnt <= _1683;
        else
            g_cnt <= _309;
    end
    assign g_data_left = g_cnt < _2166;
    assign _2214 = _2145 | g_data_left;
    assign _2221 = _2214 | _2220;
    assign _7368 = _2221 ? _7367 : g_run;
    assign _7369 = _2213 ? _7368 : g_run;
    assign _7387 = _2132 ? _7386 : _7369;
    assign _7389 = _3560 ? _1565 : _7387;
    assign _310 = _7389;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_run <= _1565;
        else
            g_run <= _310;
    end
    assign _2144 = g_run == _2143;
    assign _7397 = _364[1:1];
    assign _7398 = ~ _7397;
    assign _7393 = _1850[4:0];
    assign _7395 = _7393 == _3189;
    assign _7390 = _1850[5:5];
    assign _7392 = _7390 == _3450;
    assign _7396 = _7392 & _7395;
    assign _7399 = _7396 & _7398;
    assign _7400 = _7399 ? _1769 : _2135;
    assign _7401 = _4833 ? _7400 : _2135;
    assign _311 = _7401;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2135 <= _1794;
        else
            _2135 <= _311;
    end
    assign _2136 = _2135[1:0];
    assign _2138 = _2136 == _3653;
    assign _2139 = ~ _2138;
    assign _2145 = _2139 & _2144;
    assign _2146 = ~ _2145;
    assign _2147 = _2132 & _2146;
    assign _2168 = _2147 & g_data_left;
    assign _2181 = _2168 & _2180;
    assign g_rx_push = _2181 & _2186;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_push_r <= _1557;
        else
            g_push_r <= g_rx_push;
    end
    assign _2239 = g_push_r | _2238;
    assign _4419 = _2239 & _4418;
    assign _6897 = ~ _4416;
    assign _6898 = _6897 & _4419;
    assign _7403 = _6898 ? _3450 : _4416;
    assign _7406 = _4423 ? _7405 : _7403;
    assign _312 = _7406;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4416 <= _1557;
        else
            _4416 <= _312;
    end
    assign _4422 = _4416 | _4419;
    assign _4421 = ~ _4383;
    assign _4423 = _4421 & _4422;
    assign _4381 = _2587 & _2315;
    assign _4382 = ~ _4381;
    assign _2624 = ~ g_rx_push_0;
    assign _2618 = g_bitpos_0 + _3379;
    assign _2613 = ~ _2535;
    assign g_tx_bit_0 = _2603 & _2611;
    assign _2614 = g_tx_bit_0 & _2613;
    assign _2615 = _2614 & g_data_left_0;
    assign _2616 = _2571 | _2615;
    assign _2619 = _2616 ? _2618 : g_bitpos_0;
    assign _2621 = _2619 == _1565;
    assign _2622 = ~ _2621;
    assign _2583 = _2582 & _2315;
    assign _2623 = _2583 & _2622;
    assign _2625 = _2623 & _2624;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2628 <= _1557;
        else
            _2628 <= _2625;
    end
    assign _2576 = g_bitpos_0 == _3415;
    assign g_rx_push_0 = _2571 & _2576;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_push_r_0 <= _1557;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2629 = g_push_r_0 | _2628;
    assign _4383 = _2629 & _4382;
    assign _6024 = _4383 | _4423;
    assign _4384 = _1703[3:3];
    assign _6025 = _4384 & _6024;
    assign _313 = _6025;
    assign _5181 = _313 | _5180;
    assign _5183 = _5181 & _5182;
    assign _7407 = _5183 ^ _7061;
    assign _7413 = _7407 ? _7412 : _314;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7416 <= _8716;
        else
            _7416 <= _7413;
    end
    assign _314 = _7416;
    assign f_tx_empty = _314 == _8716;
    assign _4571 = ~ _2315;
    assign _4572 = _2587 & _4571;
    assign _4574 = _4572 ? _4573 : f_tx_empty;
    assign _6374 = _4574 ? _1792 : _6372;
    assign _7423 = g_byte_0[7:1];
    assign _7424 = { _4667,
                     _7423 };
    assign _7421 = g_byte_0[6:0];
    assign _7422 = { _7421,
                     _4667 };
    assign _7425 = _6369 ? _7424 : _7422;
    assign _7426 = _2571 ? _7425 : _7420;
    assign _7427 = _2558 ? _7426 : _7420;
    assign _7428 = _2536 ? _7427 : _7420;
    assign _7429 = _4676 ? _7420 : _7428;
    assign _7417 = g_data_left_0 ? _6375 : g_byte_0;
    assign _7418 = _2535 ? g_byte_0 : _7417;
    assign _7419 = _2611 ? _7418 : g_byte_0;
    assign _7420 = _2603 ? _7419 : g_byte_0;
    assign _7430 = _2522 ? _7429 : _7420;
    assign _315 = _7430;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_byte_0 <= _1794;
        else
            g_byte_0 <= _315;
    end
    assign _6375 = _4569 ? _6374 : g_byte_0;
    assign _6376 = _6375[0:0];
    assign _6384 = { _6376,
                     _6377,
                     _6378,
                     _6379,
                     _6380,
                     _6381,
                     _6382,
                     _6383 };
    assign _6369 = _2314[5:5];
    assign _6385 = _6369 ? _6375 : _6384;
    assign _6386 = _6385[0:0];
    assign _7438 = g_bitpos_0 + _3379;
    assign _2567 = _2566[5:0];
    assign _2563 = g_cnt_0[5:0];
    assign _2568 = _2563 < _2567;
    assign _2569 = ~ _2568;
    assign _2559 = g_cnt_0[15:6];
    assign _2561 = _2559 == _1569;
    assign _2562 = ~ _2561;
    assign _2570 = _2562 | _2569;
    assign _2571 = _2558 & _2570;
    assign _7439 = _2571 ? _7438 : _7436;
    assign _7440 = _2558 ? _7439 : _7436;
    assign _7441 = _2536 ? _7440 : _7436;
    assign _7442 = _4676 ? _7436 : _7441;
    assign _7432 = g_bitpos_0 + _3379;
    assign _7433 = g_data_left_0 ? _7432 : g_bitpos_0;
    assign _7434 = _2535 ? g_bitpos_0 : _7433;
    assign _7435 = _2611 ? _7434 : g_bitpos_0;
    assign _7436 = _2603 ? _7435 : g_bitpos_0;
    assign _7443 = _2522 ? _7442 : _7436;
    assign _7445 = _3603 ? _1565 : _7443;
    assign _316 = _7445;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_bitpos_0 <= _1565;
        else
            g_bitpos_0 <= _316;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _6394 = _6386;
        1:
            _6394 = _6387;
        2:
            _6394 = _6388;
        3:
            _6394 = _6389;
        4:
            _6394 = _6390;
        5:
            _6394 = _6391;
        6:
            _6394 = _6392;
        default:
            _6394 = _6393;
        endcase
    end
    assign _5831 = _2314[7:7];
    assign _7456 = _364[0:0];
    assign _7457 = ~ _7456;
    assign _7452 = _1850[4:0];
    assign _7454 = _7452 == _3231;
    assign _7449 = _1850[5:5];
    assign _7451 = _7449 == _1557;
    assign _7455 = _7451 & _7454;
    assign _7458 = _7455 & _7457;
    assign _7459 = _7458 ? _1769 : _7448;
    assign _7460 = _4833 ? _7459 : _7448;
    assign _317 = _7460;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7448 <= _1794;
        else
            _7448 <= _317;
    end
    assign _7471 = _364[0:0];
    assign _7472 = ~ _7471;
    assign _7467 = _1850[4:0];
    assign _7469 = _7467 == _3237;
    assign _7464 = _1850[5:5];
    assign _7466 = _7464 == _1557;
    assign _7470 = _7466 & _7469;
    assign _7473 = _7470 & _7472;
    assign _7474 = _7473 ? _1769 : _7463;
    assign _7475 = _4833 ? _7474 : _7463;
    assign _318 = _7475;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7463 <= _1794;
        else
            _7463 <= _318;
    end
    assign _7486 = _364[0:0];
    assign _7487 = ~ _7486;
    assign _7482 = _1850[4:0];
    assign _7484 = _7482 == _3243;
    assign _7479 = _1850[5:5];
    assign _7481 = _7479 == _1557;
    assign _7485 = _7481 & _7484;
    assign _7488 = _7485 & _7487;
    assign _7489 = _7488 ? _1769 : _7478;
    assign _7490 = _4833 ? _7489 : _7478;
    assign _319 = _7490;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7478 <= _1794;
        else
            _7478 <= _319;
    end
    assign _7501 = _364[0:0];
    assign _7502 = ~ _7501;
    assign _7497 = _1850[4:0];
    assign _7499 = _7497 == _3249;
    assign _7494 = _1850[5:5];
    assign _7496 = _7494 == _1557;
    assign _7500 = _7496 & _7499;
    assign _7503 = _7500 & _7502;
    assign _7504 = _7503 ? _1769 : _7493;
    assign _7505 = _4833 ? _7504 : _7493;
    assign _320 = _7505;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7493 <= _1794;
        else
            _7493 <= _320;
    end
    assign _7666 = { _7493,
                     _7478,
                     _7463,
                     _7448 };
    assign _7659 = g_crc_0[30:0];
    assign _7661 = { _7659,
                     _1557 };
    assign _7652 = g_crc_0[31:31];
    assign _7653 = _4667 ^ _7652;
    assign _7655 = _7653 ? _7632 : _1758;
    assign _7649 = g_crc_0[30:0];
    assign _7651 = { _7649,
                     _1557 };
    assign _7656 = _7651 ^ _7655;
    assign _7513 = _364[0:0];
    assign _7514 = ~ _7513;
    assign _7509 = _1850[4:0];
    assign _7511 = _7509 == _3291;
    assign _7506 = _1850[5:5];
    assign _7508 = _7506 == _1557;
    assign _7512 = _7508 & _7511;
    assign _7515 = _7512 & _7514;
    assign _7516 = _7515 ? _1769 : _6557;
    assign _7517 = _4833 ? _7516 : _6557;
    assign _321 = _7517;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _6557 <= _1794;
        else
            _6557 <= _321;
    end
    assign _6558 = _6557[5:0];
    assign _7645 = g_cnt_0[5:0];
    assign _7646 = _7645 < _6558;
    assign _7647 = ~ _7646;
    assign _7640 = g_cnt_0[15:6];
    assign _7642 = _7640 == _1569;
    assign _7643 = ~ _7642;
    assign _7525 = _364[0:0];
    assign _7526 = ~ _7525;
    assign _7521 = _1850[4:0];
    assign _7523 = _7521 == _3201;
    assign _7518 = _1850[5:5];
    assign _7520 = _7518 == _1557;
    assign _7524 = _7520 & _7523;
    assign _7527 = _7524 & _7526;
    assign _7528 = _7527 ? _1769 : _2566;
    assign _7529 = _4833 ? _7528 : _2566;
    assign _322 = _7529;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2566 <= _1794;
        else
            _2566 <= _322;
    end
    assign _5737 = _2566[6:6];
    assign _7639 = ~ _5737;
    assign _7644 = _7639 | _7643;
    assign _7648 = _7644 | _7647;
    assign _7657 = _7648 ? _7656 : _7638;
    assign _2537 = _2522 & _2536;
    assign _2558 = _2537 & g_data_left_0;
    assign _7658 = _2558 ? _7657 : _7638;
    assign _7540 = _364[0:0];
    assign _7541 = ~ _7540;
    assign _7536 = _1850[4:0];
    assign _7538 = _7536 == _3195;
    assign _7533 = _1850[5:5];
    assign _7535 = _7533 == _1557;
    assign _7539 = _7535 & _7538;
    assign _7542 = _7539 & _7541;
    assign _7543 = _7542 ? _1769 : _7532;
    assign _7544 = _4833 ? _7543 : _7532;
    assign _323 = _7544;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7532 <= _1794;
        else
            _7532 <= _323;
    end
    assign _7559 = _7532[5:0];
    assign _7554 = g_left_0 - _5710;
    assign _7555 = _5826 ? _7554 : _7552;
    assign _7556 = _2536 ? _7555 : _7552;
    assign _7557 = _4676 ? _7552 : _7556;
    assign _7548 = g_left_0 - _5710;
    assign _7549 = g_data_left_0 ? g_left_0 : _7548;
    assign _7550 = _2535 ? g_left_0 : _7549;
    assign _7551 = _2611 ? _7550 : g_left_0;
    assign _7552 = _2603 ? _7551 : g_left_0;
    assign _7558 = _2522 ? _7557 : _7552;
    assign _7560 = _7546 ? _7559 : _7558;
    assign _7562 = _3603 ? _8716 : _7560;
    assign _324 = _7562;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_left_0 <= _8716;
        else
            g_left_0 <= _324;
    end
    assign _2609 = g_left_0 == _8716;
    assign _2610 = ~ _2609;
    assign _5824 = ~ g_data_left_0;
    assign _5823 = _2522 & _2536;
    assign _5825 = _5823 & _5824;
    assign _5826 = _5825 & _2610;
    assign _7662 = _5826 ? _7661 : _7658;
    assign _2536 = ~ _2535;
    assign _7663 = _2536 ? _7662 : _7638;
    assign _7664 = _4676 ? _7638 : _7663;
    assign _7573 = _364[0:0];
    assign _7574 = ~ _7573;
    assign _7569 = _1850[4:0];
    assign _7571 = _7569 == _3207;
    assign _7566 = _1850[5:5];
    assign _7568 = _7566 == _1557;
    assign _7572 = _7568 & _7571;
    assign _7575 = _7572 & _7574;
    assign _7576 = _7575 ? _1769 : _7565;
    assign _7577 = _4833 ? _7576 : _7565;
    assign _325 = _7577;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7565 <= _1794;
        else
            _7565 <= _325;
    end
    assign _7588 = _364[0:0];
    assign _7589 = ~ _7588;
    assign _7584 = _1850[4:0];
    assign _7586 = _7584 == _3213;
    assign _7581 = _1850[5:5];
    assign _7583 = _7581 == _1557;
    assign _7587 = _7583 & _7586;
    assign _7590 = _7587 & _7589;
    assign _7591 = _7590 ? _1769 : _7580;
    assign _7592 = _4833 ? _7591 : _7580;
    assign _326 = _7592;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7580 <= _1794;
        else
            _7580 <= _326;
    end
    assign _7603 = _364[0:0];
    assign _7604 = ~ _7603;
    assign _7599 = _1850[4:0];
    assign _7601 = _7599 == _3219;
    assign _7596 = _1850[5:5];
    assign _7598 = _7596 == _1557;
    assign _7602 = _7598 & _7601;
    assign _7605 = _7602 & _7604;
    assign _7606 = _7605 ? _1769 : _7595;
    assign _7607 = _4833 ? _7606 : _7595;
    assign _327 = _7607;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7595 <= _1794;
        else
            _7595 <= _327;
    end
    assign _7618 = _364[0:0];
    assign _7619 = ~ _7618;
    assign _7614 = _1850[4:0];
    assign _7616 = _7614 == _3225;
    assign _7611 = _1850[5:5];
    assign _7613 = _7611 == _1557;
    assign _7617 = _7613 & _7616;
    assign _7620 = _7617 & _7619;
    assign _7621 = _7620 ? _1769 : _7610;
    assign _7622 = _4833 ? _7621 : _7610;
    assign _328 = _7622;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _7610 <= _1794;
        else
            _7610 <= _328;
    end
    assign _7632 = { _7610,
                     _7595,
                     _7580,
                     _7565 };
    assign _7629 = g_crc_0[31:31];
    assign _7630 = _6396 ^ _7629;
    assign _7633 = _7630 ? _7632 : _1758;
    assign _7626 = g_crc_0[30:0];
    assign _7628 = { _7626,
                     _1557 };
    assign _7634 = _7628 ^ _7633;
    assign _7623 = g_crc_0[30:0];
    assign _7625 = { _7623,
                     _1557 };
    assign _7635 = g_data_left_0 ? _7634 : _7625;
    assign _7636 = _2535 ? g_crc_0 : _7635;
    assign _7637 = _2611 ? _7636 : g_crc_0;
    assign _7638 = _2603 ? _7637 : g_crc_0;
    assign _7665 = _2522 ? _7664 : _7638;
    assign _7667 = _3603 ? _7666 : _7665;
    assign _7669 = _3607 ? _1758 : _7667;
    assign _329 = _7669;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_crc_0 <= _1758;
        else
            g_crc_0 <= _329;
    end
    assign _5830 = g_crc_0[31:31];
    assign _5832 = _5830 ^ _5831;
    assign _6395 = g_data_left_0 ? _6394 : _5832;
    assign _6396 = _2535 ? _4673 : _6395;
    assign _7670 = _2611 ? _6396 : g_last_0;
    assign _7671 = _2603 ? _7670 : g_last_0;
    assign _7673 = _2522 ? _7672 : _7671;
    assign _7675 = _3603 ? _3450 : _7673;
    assign _330 = _7675;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_last_0 <= vdd;
        else
            g_last_0 <= _330;
    end
    assign _4672 = ~ g_last_0;
    assign _4669 = _2526 == _1785;
    assign _4673 = _4669 ? _4672 : gnd;
    assign _7677 = _2349 == _1785;
    assign _7678 = _7677 ? _2339 : g_prev_0;
    assign _7679 = _2522 ? _7678 : g_prev_0;
    assign _7681 = _3603 ? _3450 : _7679;
    assign _331 = _7681;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _331;
    end
    assign _4666 = _2339 == g_prev_0;
    assign _7682 = _2438 ? _2339 : _4662;
    assign _7683 = _2522 ? _4662 : _7682;
    assign _332 = _7683;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4662 <= _1557;
        else
            _4662 <= _332;
    end
    assign _4658 = ~ _2438;
    assign _7685 = _2438 ? _3450 : _4656;
    assign _7687 = _2522 ? _1557 : _7685;
    assign _7689 = _3603 ? _1557 : _7687;
    assign _333 = _7689;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4656 <= _1557;
        else
            _4656 <= _333;
    end
    assign _4652 = ~ _2323;
    assign _4653 = _2351 & _4652;
    assign _4657 = _4653 & _4656;
    assign _4659 = _4657 & _4658;
    assign _4663 = _4659 ? _4662 : _2339;
    assign _4651 = _2349 == _1785;
    assign _4667 = _4651 ? _4666 : _4663;
    assign _4674 = _4667 == _4673;
    assign _4675 = ~ _4674;
    assign _4676 = _2535 & _4675;
    assign _7700 = _4676 ? _7695 : _7699;
    assign _7691 = g_cnt_0 + _8245;
    assign _7692 = g_data_left_0 ? _7691 : g_cnt_0;
    assign _7693 = _2535 ? g_cnt_0 : _7692;
    assign _7694 = _2611 ? _7693 : g_cnt_0;
    assign _7695 = _2603 ? _7694 : g_cnt_0;
    assign _7701 = _2522 ? _7700 : _7695;
    assign _7703 = _3603 ? _1683 : _7701;
    assign _334 = _7703;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_cnt_0 <= _1683;
        else
            g_cnt_0 <= _334;
    end
    assign g_data_left_0 = g_cnt_0 < _2556;
    assign _2604 = _2535 | g_data_left_0;
    assign _2611 = _2604 | _2610;
    assign _7720 = _2611 ? _7719 : g_run_0;
    assign _7721 = _2603 ? _7720 : g_run_0;
    assign _7739 = _2522 ? _7738 : _7721;
    assign _7741 = _3603 ? _1565 : _7739;
    assign _335 = _7741;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_run_0 <= _1565;
        else
            g_run_0 <= _335;
    end
    assign _2534 = g_run_0 == _2533;
    assign _7749 = _364[0:0];
    assign _7750 = ~ _7749;
    assign _7745 = _1850[4:0];
    assign _7747 = _7745 == _3189;
    assign _7742 = _1850[5:5];
    assign _7744 = _7742 == _1557;
    assign _7748 = _7744 & _7747;
    assign _7751 = _7748 & _7750;
    assign _7752 = _7751 ? _1769 : _2525;
    assign _7753 = _4833 ? _7752 : _2525;
    assign _336 = _7753;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2525 <= _1794;
        else
            _2525 <= _336;
    end
    assign _2526 = _2525[1:0];
    assign _2528 = _2526 == _3653;
    assign _2529 = ~ _2528;
    assign _2535 = _2529 & _2534;
    assign _4565 = ~ _2535;
    assign _4566 = _4565 & g_data_left_0;
    assign _4569 = _4566 & _4568;
    assign _2518 = f_strobes[7:7];
    assign _2517 = f_strobes[6:6];
    assign _2516 = f_strobes[5:5];
    assign _2515 = f_strobes[4:4];
    assign _2514 = f_strobes[3:3];
    assign _2513 = f_strobes[2:2];
    assign _2512 = f_strobes[1:1];
    assign _2511 = f_strobes[0:0];
    assign _2510 = _2320[6:4];
    always @* begin
        case (_2510)
        0:
            f_samp0 = _2511;
        1:
            f_samp0 = _2512;
        2:
            f_samp0 = _2513;
        3:
            f_samp0 = _2514;
        4:
            f_samp0 = _2515;
        5:
            f_samp0 = _2516;
        6:
            f_samp0 = _2517;
        default:
            f_samp0 = _2518;
        endcase
    end
    assign _2507 = ~ _2501;
    assign _2508 = _2504 & _2507;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2504 <= _1557;
        else
            _2504 <= _2501;
    end
    assign _2505 = ~ _2504;
    assign _2497 = _441[7:7];
    assign _2496 = _441[6:6];
    assign _2495 = _441[5:5];
    assign _2494 = _441[4:4];
    assign _2493 = _441[3:3];
    assign _2492 = _441[2:2];
    assign _2491 = _441[1:1];
    assign _2490 = _441[0:0];
    assign _2489 = _2326[2:0];
    always @* begin
        case (_2489)
        0:
            _2498 = _2490;
        1:
            _2498 = _2491;
        2:
            _2498 = _2492;
        3:
            _2498 = _2493;
        4:
            _2498 = _2494;
        5:
            _2498 = _2495;
        6:
            _2498 = _2496;
        default:
            _2498 = _2497;
        endcase
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2501 <= _1557;
        else
            _2501 <= _2498;
    end
    assign _2506 = _2501 & _2505;
    assign _2488 = _2314[2:2];
    assign _2509 = _2488 ? _2508 : _2506;
    assign _2520 = _2322 ? f_samp0 : _2509;
    assign _2599 = g_ph == _1683;
    assign _2463 = _2438 & _2462;
    assign _2464 = _2463 & g_hoff;
    assign _2596 = ~ _2464;
    assign _2595 = ~ _2458;
    assign _2597 = _2595 & _2596;
    assign _2600 = _2597 & _2599;
    assign _2601 = _2354 ? vdd : _2600;
    assign _2602 = _2323 ? _2520 : _2601;
    assign _2593 = ~ _2315;
    assign _2592 = _2311 | _2591;
    assign _2594 = _2592 & _2593;
    assign _2603 = _2594 & _2602;
    assign _4597 = _2603 & _4569;
    assign _4599 = _4597 & _4598;
    assign _7754 = ~ _2315;
    assign _7755 = _2587 & _7754;
    assign _7756 = _7755 & _4599;
    assign _7760 = _7756 ? _1557 : _7758;
    assign _6236 = f_lane_cmd == _3379;
    assign _7762 = _6236 ? _1557 : _7760;
    assign _6232 = f_lane_cmd == _3397;
    assign _6230 = f_lane_cmd == _3385;
    assign _6233 = _6230 | _6232;
    assign _6234 = _6233 | _3457;
    assign _7764 = _6234 ? _1557 : _7762;
    assign _337 = _7764;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2780 <= _1557;
        else
            _2780 <= _337;
    end
    assign _7766 = _2780 | _7765;
    assign _338 = _7766;
    assign _2588 = ~ _2315;
    assign _2589 = _2587 & _2588;
    assign _2590 = _2348 & _2589;
    assign _2591 = _2590 & _338;
    assign _6439 = _2348 & _2346;
    assign _6438 = _2311 | _1025;
    assign _6440 = _6438 | _6439;
    assign _6441 = _6440 | _2591;
    assign _6443 = _6441 & _6442;
    assign _7777 = _6443 ? _7776 : g_ph;
    assign _7779 = _3603 ? _1683 : _7777;
    assign _339 = _7779;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_ph <= _1683;
        else
            g_ph <= _339;
    end
    assign _2459 = g_ph < _2444;
    assign _2389 = _1988[7:7];
    assign _2388 = _1988[6:6];
    assign _2387 = _1988[5:5];
    assign _2386 = _1988[4:4];
    assign _2385 = _1988[3:3];
    assign _2384 = _1988[2:2];
    assign _2383 = _1988[1:1];
    assign _2382 = _1988[0:0];
    always @* begin
        case (_2327)
        0:
            _2390 = _2382;
        1:
            _2390 = _2383;
        2:
            _2390 = _2384;
        3:
            _2390 = _2385;
        4:
            _2390 = _2386;
        5:
            _2390 = _2387;
        6:
            _2390 = _2388;
        default:
            _2390 = _2389;
        endcase
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2393 <= _1557;
        else
            _2393 <= _2390;
    end
    assign _2394 = _2393 == _2339;
    assign _2413 = ~ g_hoff;
    assign _2414 = _2413 & _2394;
    assign _2462 = _2414 ? _2461 : _2459;
    assign _2453 = _2418[17:0];
    assign _2451 = _2418[18:18];
    assign _2452 = ~ _2451;
    assign _2454 = { _2452,
                     _2453 };
    assign _2449 = _2446[17:0];
    assign _2440 = _2365[15:1];
    assign _2441 = { _1557,
                     _2440 };
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2444 <= _1683;
        else
            _2444 <= _2441;
    end
    assign _2446 = { gnd,
                     _2444,
                     _1785 };
    assign _2447 = _2446[18:18];
    assign _2448 = ~ _2447;
    assign _2450 = { _2448,
                     _2449 };
    assign _2455 = _2450 < _2454;
    assign _7780 = _2455 | _2462;
    assign _7781 = _2438 & _7780;
    assign _7786 = _7781 ? _7785 : _7784;
    assign _7788 = _3603 ? _1557 : _7786;
    assign _340 = _7788;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_hoff <= _1557;
        else
            g_hoff <= _340;
    end
    assign _2396 = g_hoff & _2395;
    assign _2412 = _2396 ? _2411 : _2410;
    assign _2418 = { _2412,
                     _2417,
                     vdd };
    assign _2419 = _2418[18:18];
    assign _2420 = ~ _2419;
    assign _2422 = { _2420,
                     _2421 };
    assign _2377 = _2374[17:0];
    assign _2370 = { _1565,
                     _2365 };
    assign _7796 = _364[0:0];
    assign _7797 = ~ _7796;
    assign _7792 = _1850[4:0];
    assign _7794 = _7792 == _3159;
    assign _7789 = _1850[5:5];
    assign _7791 = _7789 == _1557;
    assign _7795 = _7791 & _7794;
    assign _7798 = _7795 & _7797;
    assign _7799 = _7798 ? _1769 : _2364;
    assign _7800 = _4833 ? _7799 : _2364;
    assign _341 = _7800;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2364 <= _1794;
        else
            _2364 <= _341;
    end
    assign _7808 = _364[0:0];
    assign _7809 = ~ _7808;
    assign _7804 = _1850[4:0];
    assign _7806 = _7804 == _3165;
    assign _7801 = _1850[5:5];
    assign _7803 = _7801 == _1557;
    assign _7807 = _7803 & _7806;
    assign _7810 = _7807 & _7809;
    assign _7811 = _7810 ? _1769 : _2361;
    assign _7812 = _4833 ? _7811 : _2361;
    assign _342 = _7812;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2361 <= _1794;
        else
            _2361 <= _342;
    end
    assign _2365 = { _2361,
                     _2364 };
    assign _2366 = _2365[15:1];
    assign _2368 = { _3653,
                     _2366,
                     _3653 };
    assign _2371 = _2368 - _2370;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2374 <= _2037;
        else
            _2374 <= _2371;
    end
    assign _2375 = _2374[18:18];
    assign _2376 = ~ _2375;
    assign _2378 = { _2376,
                     _2377 };
    assign _2423 = _2378 < _2422;
    assign _2437 = _2423 & _2436;
    assign _1025 = g_mode == _3686;
    assign _2356 = _2311 | _1025;
    assign _2355 = _2346 & _2351;
    assign _2357 = _2355 & _2356;
    assign _2438 = _2357 & _2437;
    assign _2456 = _2438 & _2455;
    assign _2458 = _2456 & _2457;
    assign _2484 = _2458 ? _2483 : _2482;
    assign _2349 = _2314[4:3];
    assign _2351 = _2349 == _1786;
    assign _2352 = ~ _2351;
    assign _2348 = g_mode == _1785;
    assign _2353 = _2348 | _2352;
    assign _2345 = ~ _2323;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2342 <= _1557;
        else
            _2342 <= _2339;
    end
    assign _2335 = _441[7:7];
    assign _2334 = _441[6:6];
    assign _2333 = _441[5:5];
    assign _2332 = _441[4:4];
    assign _2331 = _441[3:3];
    assign _2330 = _441[2:2];
    assign _2329 = _441[1:1];
    assign _2328 = _441[0:0];
    assign _7820 = _364[0:0];
    assign _7821 = ~ _7820;
    assign _7816 = _1850[4:0];
    assign _7818 = _7816 == _3183;
    assign _7813 = _1850[5:5];
    assign _7815 = _7813 == _1557;
    assign _7819 = _7815 & _7818;
    assign _7822 = _7819 & _7821;
    assign _7823 = _7822 ? _1769 : _2326;
    assign _7824 = _4833 ? _7823 : _2326;
    assign _343 = _7824;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2326 <= _1794;
        else
            _2326 <= _343;
    end
    assign _2327 = _2326[5:3];
    always @* begin
        case (_2327)
        0:
            _2336 = _2328;
        1:
            _2336 = _2329;
        2:
            _2336 = _2330;
        3:
            _2336 = _2331;
        4:
            _2336 = _2332;
        5:
            _2336 = _2333;
        6:
            _2336 = _2334;
        default:
            _2336 = _2335;
        endcase
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2339 <= _1557;
        else
            _2339 <= _2336;
    end
    assign _2343 = _2339 ^ _2342;
    assign _2344 = _2315 & _2343;
    assign _2346 = _2344 & _2345;
    assign _2354 = _2346 & _2353;
    assign _2487 = _2354 ? _2486 : _2484;
    assign _2322 = _2315 & _2321;
    assign _2323 = _2317 | _2322;
    assign _2521 = _2323 ? _2520 : _2487;
    assign _2316 = _2311 & _2315;
    assign _2522 = _2316 & _2521;
    assign _7886 = _2522 ? _7885 : _7834;
    assign _2582 = f_lane_cmd == _3385;
    assign _7888 = _2582 ? _3653 : _7886;
    assign _7546 = f_lane_cmd == _3391;
    assign _7895 = _7546 ? _7894 : _7888;
    assign _3603 = f_lane_cmd == _3379;
    assign _7902 = _3603 ? _7901 : _7895;
    assign _3606 = f_lane_cmd == _3397;
    assign _3607 = _3606 | _3457;
    assign _7904 = _3607 ? _3653 : _7902;
    assign _344 = _7904;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_mode <= _3653;
        else
            g_mode <= _344;
    end
    assign _2311 = g_mode == _1786;
    assign _2317 = _2314[1:1];
    assign _3612 = ~ _2317;
    assign _3610 = _2320[0:0];
    assign _3609 = ~ _2315;
    assign _3611 = _3609 & _3610;
    assign _3613 = _3611 & _3612;
    assign _3615 = _3613 & _2311;
    assign _3619 = _3615 & g_ck_slot_0;
    assign _3620 = _3619 & _2521;
    assign f_strobe0 = _3620 & _3621;
    assign _7905 = f_strobe0 | f_strobe1;
    assign _345 = _7905;
    assign _7943 = f_strobes[6:0];
    assign _7944 = { _7943,
                     _345 };
    assign _7938 = f_lane_cmd == _3403;
    assign _7939 = _7938 & _1919;
    assign _7940 = _7939 & _1925;
    assign _7913 = _364[0:0];
    assign _7914 = ~ _7913;
    assign _7909 = _1850[4:0];
    assign _7911 = _7909 == _3327;
    assign _7906 = _1850[5:5];
    assign _7908 = _7906 == _1557;
    assign _7912 = _7908 & _7911;
    assign _7915 = _7912 & _7914;
    assign _7916 = _7915 ? _1769 : _2320;
    assign _7917 = _4833 ? _7916 : _2320;
    assign _346 = _7917;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2320 <= _1794;
        else
            _2320 <= _346;
    end
    assign _2321 = _2320[3:3];
    assign _7925 = _364[0:0];
    assign _7926 = ~ _7925;
    assign _7921 = _1850[4:0];
    assign _7923 = _7921 == _3177;
    assign _7918 = _1850[5:5];
    assign _7920 = _7918 == _1557;
    assign _7924 = _7920 & _7923;
    assign _7927 = _7924 & _7926;
    assign _7928 = _7927 ? _1769 : _2314;
    assign _7929 = _4833 ? _7928 : _2314;
    assign _347 = _7929;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2314 <= _1794;
        else
            _2314 <= _347;
    end
    assign _2315 = _2314[0:0];
    assign _7934 = f_lane_cmd == _3379;
    assign _7935 = _7934 & _2315;
    assign _7936 = _7935 & _2321;
    assign _7941 = _7936 | _7940;
    assign _7931 = f_lane_cmd == _3397;
    assign _7932 = _7931 | _3457;
    assign _7942 = _7932 | _7941;
    assign _348 = _7942;
    assign _7946 = _348 ? _1794 : _7944;
    assign _349 = _7946;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_strobes <= _1794;
        else
            f_strobes <= _349;
    end
    assign _2121 = f_strobes[0:0];
    assign _2117 = _1924[6:4];
    always @* begin
        case (_2117)
        0:
            f_samp1 = _2121;
        1:
            f_samp1 = _2122;
        2:
            f_samp1 = _2123;
        3:
            f_samp1 = _2124;
        4:
            f_samp1 = _2125;
        5:
            f_samp1 = _2126;
        6:
            f_samp1 = _2127;
        default:
            f_samp1 = _2128;
        endcase
    end
    assign _2114 = ~ _2108;
    assign _2115 = _2111 & _2114;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2111 <= _1557;
        else
            _2111 <= _2108;
    end
    assign _2112 = ~ _2111;
    assign _2104 = _441[7:7];
    assign _2103 = _441[6:6];
    assign _2102 = _441[5:5];
    assign _2101 = _441[4:4];
    assign _2100 = _441[3:3];
    assign _2099 = _441[2:2];
    assign _2098 = _441[1:1];
    assign _2097 = _441[0:0];
    assign _2096 = _1930[2:0];
    always @* begin
        case (_2096)
        0:
            _2105 = _2097;
        1:
            _2105 = _2098;
        2:
            _2105 = _2099;
        3:
            _2105 = _2100;
        4:
            _2105 = _2101;
        5:
            _2105 = _2102;
        6:
            _2105 = _2103;
        default:
            _2105 = _2104;
        endcase
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2108 <= _1557;
        else
            _2108 <= _2105;
    end
    assign _2113 = _2108 & _2112;
    assign _2095 = _1918[2:2];
    assign _2116 = _2095 ? _2115 : _2113;
    assign _2130 = _1926 ? f_samp1 : _2116;
    assign _2209 = g_ph_0 == _1683;
    assign _2070 = _2045 & _2069;
    assign _2071 = _2070 & g_hoff_0;
    assign _2206 = ~ _2071;
    assign _2205 = ~ _2065;
    assign _2207 = _2205 & _2206;
    assign _2210 = _2207 & _2209;
    assign _2211 = _1958 ? vdd : _2210;
    assign _2212 = _1927 ? _2130 : _2211;
    assign _2203 = ~ _1919;
    assign _2202 = _1915 | _2201;
    assign _2204 = _2202 & _2203;
    assign _2213 = _2204 & _2212;
    assign _4604 = _2213 & _4580;
    assign _4606 = _4604 & _4605;
    assign _7947 = ~ _1919;
    assign _7948 = _2197 & _7947;
    assign _7949 = _7948 & _4606;
    assign _7953 = _7949 ? _1557 : _7951;
    assign _6809 = f_lane_cmd == _3403;
    assign _7955 = _6809 ? _1557 : _7953;
    assign _6822 = f_lane_cmd == _3397;
    assign _6820 = f_lane_cmd == _3409;
    assign _6823 = _6820 | _6822;
    assign _6824 = _6823 | _3457;
    assign _7957 = _6824 ? _1557 : _7955;
    assign _350 = _7957;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2806 <= _1557;
        else
            _2806 <= _350;
    end
    assign _7959 = _2806 | _7958;
    assign _351 = _7959;
    assign _2198 = ~ _1919;
    assign _7967 = _364[1:1];
    assign _7968 = ~ _7967;
    assign _7963 = _1850[4:0];
    assign _7965 = _7963 == _3321;
    assign _7960 = _1850[5:5];
    assign _7962 = _7960 == _3450;
    assign _7966 = _7962 & _7965;
    assign _7969 = _7966 & _7968;
    assign _7970 = _7969 ? _1769 : _2196;
    assign _7971 = _4833 ? _7970 : _2196;
    assign _352 = _7971;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2196 <= _1794;
        else
            _2196 <= _352;
    end
    assign _2197 = _2196[7:7];
    assign _2199 = _2197 & _2198;
    assign _2200 = _1952 & _2199;
    assign _2201 = _2200 & _351;
    assign _6257 = _1952 & _1950;
    assign _6256 = _1915 | _1039;
    assign _6258 = _6256 | _6257;
    assign _6259 = _6258 | _2201;
    assign _6261 = _6259 & _6260;
    assign _7982 = _6261 ? _7981 : g_ph_0;
    assign _7984 = _3560 ? _1683 : _7982;
    assign _353 = _7984;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_ph_0 <= _1683;
        else
            g_ph_0 <= _353;
    end
    assign _2066 = g_ph_0 < _2051;
    assign _1996 = _1988[7:7];
    assign _1995 = _1988[6:6];
    assign _1994 = _1988[5:5];
    assign _1993 = _1988[4:4];
    assign _1992 = _1988[3:3];
    assign _1991 = _1988[2:2];
    assign _1990 = _1988[1:1];
    assign _355 = pins_hn;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1988 <= _1794;
        else
            _1988 <= _355;
    end
    assign _1989 = _1988[0:0];
    always @* begin
        case (_1931)
        0:
            _1997 = _1989;
        1:
            _1997 = _1990;
        2:
            _1997 = _1991;
        3:
            _1997 = _1992;
        4:
            _1997 = _1993;
        5:
            _1997 = _1994;
        6:
            _1997 = _1995;
        default:
            _1997 = _1996;
        endcase
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2000 <= _1557;
        else
            _2000 <= _1997;
    end
    assign _2001 = _2000 == _1943;
    assign _2020 = ~ g_hoff_0;
    assign _2021 = _2020 & _2001;
    assign _2069 = _2021 ? _2068 : _2066;
    assign _2060 = _2025[17:0];
    assign _2058 = _2025[18:18];
    assign _2059 = ~ _2058;
    assign _2061 = { _2059,
                     _2060 };
    assign _2056 = _2053[17:0];
    assign _2047 = _1969[15:1];
    assign _2048 = { _1557,
                     _2047 };
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2051 <= _1683;
        else
            _2051 <= _2048;
    end
    assign _2053 = { gnd,
                     _2051,
                     _1785 };
    assign _2054 = _2053[18:18];
    assign _2055 = ~ _2054;
    assign _2057 = { _2055,
                     _2056 };
    assign _2062 = _2057 < _2061;
    assign _7985 = _2062 | _2069;
    assign _7986 = _2045 & _7985;
    assign _7991 = _7986 ? _7990 : _7989;
    assign _7993 = _3560 ? _1557 : _7991;
    assign _356 = _7993;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_hoff_0 <= _1557;
        else
            g_hoff_0 <= _356;
    end
    assign _2003 = g_hoff_0 & _2002;
    assign _2019 = _2003 ? _2018 : _2017;
    assign _2025 = { _2019,
                     _2024,
                     vdd };
    assign _2026 = _2025[18:18];
    assign _2027 = ~ _2026;
    assign _2029 = { _2027,
                     _2028 };
    assign _1981 = _1978[17:0];
    assign _1974 = { _1565,
                     _1969 };
    assign _8001 = _364[1:1];
    assign _8002 = ~ _8001;
    assign _7997 = _1850[4:0];
    assign _7999 = _7997 == _3159;
    assign _7994 = _1850[5:5];
    assign _7996 = _7994 == _3450;
    assign _8000 = _7996 & _7999;
    assign _8003 = _8000 & _8002;
    assign _8004 = _8003 ? _1769 : _1968;
    assign _8005 = _4833 ? _8004 : _1968;
    assign _357 = _8005;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1968 <= _1794;
        else
            _1968 <= _357;
    end
    assign _8013 = _364[1:1];
    assign _8014 = ~ _8013;
    assign _8009 = _1850[4:0];
    assign _8011 = _8009 == _3165;
    assign _8006 = _1850[5:5];
    assign _8008 = _8006 == _3450;
    assign _8012 = _8008 & _8011;
    assign _8015 = _8012 & _8014;
    assign _8016 = _8015 ? _1769 : _1965;
    assign _8017 = _4833 ? _8016 : _1965;
    assign _358 = _8017;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1965 <= _1794;
        else
            _1965 <= _358;
    end
    assign _1969 = { _1965,
                     _1968 };
    assign _1970 = _1969[15:1];
    assign _1972 = { _3653,
                     _1970,
                     _3653 };
    assign _1975 = _1972 - _1974;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1978 <= _2037;
        else
            _1978 <= _1975;
    end
    assign _1979 = _1978[18:18];
    assign _1980 = ~ _1979;
    assign _1982 = { _1980,
                     _1981 };
    assign _2030 = _1982 < _2029;
    assign _2044 = _2030 & _2043;
    assign _1039 = g_mode_0 == _3686;
    assign _1960 = _1915 | _1039;
    assign _1959 = _1950 & _1955;
    assign _1961 = _1959 & _1960;
    assign _2045 = _1961 & _2044;
    assign _2063 = _2045 & _2062;
    assign _2065 = _2063 & _2064;
    assign _2091 = _2065 ? _2090 : _2089;
    assign _1953 = _1918[4:3];
    assign _1955 = _1953 == _1786;
    assign _1956 = ~ _1955;
    assign _1957 = _1952 | _1956;
    assign _1949 = ~ _1927;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1946 <= _1557;
        else
            _1946 <= _1943;
    end
    assign _1939 = _441[7:7];
    assign _1938 = _441[6:6];
    assign _1937 = _441[5:5];
    assign _1936 = _441[4:4];
    assign _1935 = _441[3:3];
    assign _1934 = _441[2:2];
    assign _1933 = _441[1:1];
    assign _1932 = _441[0:0];
    assign _8025 = _364[1:1];
    assign _8026 = ~ _8025;
    assign _8021 = _1850[4:0];
    assign _8023 = _8021 == _3183;
    assign _8018 = _1850[5:5];
    assign _8020 = _8018 == _3450;
    assign _8024 = _8020 & _8023;
    assign _8027 = _8024 & _8026;
    assign _8028 = _8027 ? _1769 : _1930;
    assign _8029 = _4833 ? _8028 : _1930;
    assign _359 = _8029;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1930 <= _1794;
        else
            _1930 <= _359;
    end
    assign _1931 = _1930[5:3];
    always @* begin
        case (_1931)
        0:
            _1940 = _1932;
        1:
            _1940 = _1933;
        2:
            _1940 = _1934;
        3:
            _1940 = _1935;
        4:
            _1940 = _1936;
        5:
            _1940 = _1937;
        6:
            _1940 = _1938;
        default:
            _1940 = _1939;
        endcase
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1943 <= _1557;
        else
            _1943 <= _1940;
    end
    assign _1947 = _1943 ^ _1946;
    assign _1948 = _1919 & _1947;
    assign _1950 = _1948 & _1949;
    assign _1958 = _1950 & _1957;
    assign _2094 = _1958 ? _2093 : _2091;
    assign _8037 = _364[1:1];
    assign _8038 = ~ _8037;
    assign _8033 = _1850[4:0];
    assign _8035 = _8033 == _3327;
    assign _8030 = _1850[5:5];
    assign _8032 = _8030 == _3450;
    assign _8036 = _8032 & _8035;
    assign _8039 = _8036 & _8038;
    assign _8040 = _8039 ? _1769 : _1924;
    assign _8041 = _4833 ? _8040 : _1924;
    assign _360 = _8041;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1924 <= _1794;
        else
            _1924 <= _360;
    end
    assign _1925 = _1924[3:3];
    assign _1926 = _1919 & _1925;
    assign _1921 = _1918[1:1];
    assign _1927 = _1921 | _1926;
    assign _2131 = _1927 ? _2130 : _2094;
    assign _8049 = _364[1:1];
    assign _8050 = ~ _8049;
    assign _8045 = _1850[4:0];
    assign _8047 = _8045 == _3177;
    assign _8042 = _1850[5:5];
    assign _8044 = _8042 == _3450;
    assign _8048 = _8044 & _8047;
    assign _8051 = _8048 & _8050;
    assign _8052 = _8051 ? _1769 : _1918;
    assign _8053 = _4833 ? _8052 : _1918;
    assign _361 = _8053;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1918 <= _1794;
        else
            _1918 <= _361;
    end
    assign _1919 = _1918[0:0];
    assign _1915 = g_mode_0 == _1786;
    assign _1920 = _1915 & _1919;
    assign _2132 = _1920 & _2131;
    assign _8119 = _2132 ? _8118 : _8067;
    assign _2192 = f_lane_cmd == _3409;
    assign _8121 = _2192 ? _3653 : _8119;
    assign _7194 = f_lane_cmd == _3415;
    assign _8128 = _7194 ? _8127 : _8121;
    assign _3560 = f_lane_cmd == _3403;
    assign _8135 = _3560 ? _8134 : _8128;
    assign _3500 = _1136[90:88];
    assign _3499 = _1130[90:88];
    assign _3498 = _1124[90:88];
    assign _3497 = _496[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3497;
        1:
            f_w_tx_pin = _3498;
        2:
            f_w_tx_pin = _3499;
        default:
            f_w_tx_pin = _3500;
        endcase
    end
    assign _3493 = _1136[87:87];
    assign _3492 = _1130[87:87];
    assign _3491 = _1124[87:87];
    assign _3490 = _496[87:87];
    always @* begin
        case (f_winner)
        0:
            _3494 = _3490;
        1:
            _3494 = _3491;
        2:
            _3494 = _3492;
        default:
            _3494 = _3493;
        endcase
    end
    assign _8054 = ~ _3494;
    assign _8055 = _1700 & _8054;
    assign _8057 = _8055 ? f_w_tx_pin : _1565;
    assign f_lane_cmd = _8057;
    assign _3563 = f_lane_cmd == _3397;
    assign _3564 = _3563 | _3457;
    assign _8137 = _3564 ? _3653 : _8135;
    assign _363 = _8137;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            g_mode_0 <= _3653;
        else
            g_mode_0 <= _363;
    end
    assign _1952 = g_mode_0 == _1785;
    assign _2802 = _1952 | _1915;
    assign _8138 = { _2802,
                     _2776 };
    assign _364 = _8138;
    assign _8146 = _364[0:0];
    assign _8147 = ~ _8146;
    assign _8142 = _1850[4:0];
    assign _8144 = _8142 == _3321;
    assign _8139 = _1850[5:5];
    assign _8141 = _8139 == _1557;
    assign _8145 = _8141 & _8144;
    assign _8148 = _8145 & _8147;
    assign _8149 = _8148 ? _1769 : _2586;
    assign _4832 = _1753 == _3409;
    assign _4833 = _1752 & _4832;
    assign _8150 = _4833 ? _8149 : _2586;
    assign _365 = _8150;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2586 <= _1794;
        else
            _2586 <= _365;
    end
    assign _2587 = _2586[7:7];
    assign _2771 = _2587 & _2770;
    assign _2775 = _2771 & _2774;
    assign _2777 = _2775 & _2776;
    assign _2782 = _2777 & _2781;
    assign _2787 = _2782 & _2786;
    assign f_pkt_tx_req0 = _2787 & _2666;
    assign _2791 = f_pkt_tx_req0 | _2790;
    assign f_pkt_g0 = _2769 & _2791;
    assign _8151 = f_pkt_g0 & _2790;
    assign _8153 = _8151 | _8152;
    assign _8155 = _8153 | _8154;
    assign _8157 = f_spec_we ? _1557 : _8155;
    assign _366 = _8157;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2248 <= _1557;
        else
            _2248 <= _366;
    end
    assign _2768 = ~ _2248;
    assign _8161 = f_pf_n + _3379;
    assign _8162 = _8159 ? _8161 : f_pf_n;
    assign _8164 = _5051 ? _1565 : _8162;
    assign _8165 = _6222 ? _1565 : _8164;
    assign _367 = _8165;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pf_n <= _1565;
        else
            f_pf_n <= _367;
    end
    assign _2254 = f_pf_n[2:2];
    assign _2255 = ~ _2254;
    assign _2250 = f_beat_r < _3397;
    assign _2256 = _603 ? _2255 : _2250;
    assign f_fetch_rd = f_in_fetch & _2256;
    assign _2258 = f_fetch_rd | f_sweeping;
    assign _2265 = _2258 | f_store_we;
    assign _2767 = ~ _2265;
    assign _2769 = _2767 & _2768;
    assign _2834 = _2769 & _2833;
    assign _2837 = _2834 & _2836;
    assign _2839 = _2837 & _2838;
    assign _2840 = _2839 & f_in_eval;
    assign _2841 = _2840 & _586;
    assign _2842 = _2841 & f_pf_on;
    assign _2845 = _2842 & _2844;
    assign _8159 = _2845 | _8158;
    assign _8167 = _5051 ? _1557 : _8159;
    assign _8168 = _6222 ? _1557 : _8167;
    assign _368 = _8168;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pf_infl <= _1557;
        else
            f_pf_infl <= _368;
    end
    assign _8172 = f_pf_infl & _8171;
    assign _8173 = _8172 ? _392 : f_shadow0;
    assign _369 = _8173;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_shadow0 <= _1872;
        else
            f_shadow0 <= _369;
    end
    assign _617 = f_shadow0[63:0];
    assign _6103 = _617[26:24];
    assign _6102 = _577[26:24];
    assign _6104 = _603 ? _6103 : _6102;
    assign _6100 = _1136[93:91];
    assign _6099 = _1130[93:91];
    assign _6098 = _1124[93:91];
    assign _6097 = _496[93:91];
    always @* begin
        case (f_winner)
        0:
            _6101 = _6097;
        1:
            _6101 = _6098;
        2:
            _6101 = _6099;
        default:
            _6101 = _6100;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6104 : _6101;
    assign _8174 = f_a_rst[1:1];
    assign _8175 = f_act_en & _8174;
    assign _8191 = _8175 ? _8190 : _8188;
    assign _8193 = _3446 ? _1683 : _8191;
    assign _370 = _8193;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _529 <= _1683;
        else
            _529 <= _370;
    end
    assign _1168 = _1124[25:24];
    always @* begin
        case (_1168)
        0:
            _1169 = f_clk0;
        1:
            _1169 = _529;
        2:
            _1169 = _532;
        default:
            _1169 = _532;
        endcase
    end
    assign _1171 = _1169 == _1554;
    assign _1262 = _1171 ? _1261 : _1258;
    assign _512 = { f_in_eval,
                    f_in_eval };
    assign _513 = { _512,
                    _512 };
    assign _514 = { _513,
                    _513 };
    assign _1136 = f_rec[511:400];
    assign f_chgmask3 = _1136[23:16];
    assign _1130 = f_rec[399:288];
    assign f_chgmask2 = _1130[23:16];
    assign f_chgmask0 = _496[23:16];
    always @* begin
        case (f_winner)
        0:
            _8200 = f_chgmask0;
        1:
            _8200 = f_chgmask1;
        2:
            _8200 = f_chgmask2;
        default:
            _8200 = f_chgmask3;
        endcase
    end
    assign _8201 = _1700 ? _8200 : _1794;
    assign _8202 = ~ _8201;
    assign f_watch = _577[57:50];
    assign _8197 = ~ f_watch;
    assign _8198 = f_changed_all & _8197;
    assign _8203 = _8198 & _8202;
    assign _8194 = _471[0:0];
    assign _8195 = f_in_eval & _8194;
    assign _8204 = _8195 ? _8203 : _1794;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8207 <= _1794;
        else
            _8207 <= _8204;
    end
    assign f_kept = _8207;
    assign _515 = f_kept & _514;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _447 <= _1794;
        else
            _447 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _447;
    assign _8209 = _429 == _1786;
    assign _8211 = _8209 ? _1794 : f_changed;
    assign _8208 = _429 == _1785;
    assign _8212 = _8208 ? f_changed_all : _8211;
    assign _8214 = _3446 ? _1794 : _8212;
    assign _372 = _8214;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_changed <= _1794;
        else
            f_changed <= _372;
    end
    assign _511 = f_changed | f_chg_now;
    assign f_changed_all = _511 | _515;
    assign _1162 = f_changed_all & f_chgmask1;
    assign _1164 = _1162 == _1794;
    assign _1165 = ~ _1164;
    assign f_chgmask1 = _1124[23:16];
    assign _1161 = f_chgmask1 == _1794;
    assign _1166 = _1161 | _1165;
    assign _1155 = _1124[7:0];
    assign _1153 = _1124[15:8];
    assign _374 = pins_in;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _441 <= _1794;
        else
            _441 <= _374;
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pins_s <= _1794;
        else
            f_pins_s <= _441;
    end
    assign _1154 = f_pins_s ^ _1153;
    assign _1156 = _1154 & _1155;
    assign _1158 = _1156 == _1794;
    assign _1124 = f_rec[287:176];
    assign f_valid1 = _1124[111:111];
    assign _1159 = f_valid1 & _1158;
    assign _1167 = _1159 & _1166;
    assign _1263 = _1167 & _1262;
    assign _1273 = _1263 & _1272;
    assign _1312 = _1273 & _1311;
    assign _1313 = f_in_eval & _1312;
    assign _1317 = _1313 & _1316;
    assign f_fire1 = _1317 & _1151;
    assign _1489 = f_fire1 ? _1785 : _1487;
    assign f_winner = f_fire0 ? _3653 : _1489;
    always @* begin
        case (f_winner)
        0:
            _8224 = _5005;
        1:
            _8224 = _5009;
        2:
            _8224 = _5014;
        default:
            _8224 = _5019;
        endcase
    end
    assign _8225 = _8224 == _601;
    assign _8226 = ~ _8225;
    assign _8227 = _8226 ? _8224 : _601;
    assign _8218 = _3446 ? _3438 : _8217;
    assign _375 = _8218;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8217 <= _8716;
        else
            _8217 <= _375;
    end
    assign f_policy = _577[59:58];
    assign _8221 = f_policy == _1786;
    assign _8222 = _8221 ? _8217 : _601;
    assign _8223 = f_viol_now ? _8222 : _601;
    assign _8228 = _1700 ? _8227 : _8223;
    assign _8219 = _429 == _1786;
    assign _8229 = _8219 ? _8228 : _601;
    assign _8230 = _3446 ? _3433 : _8229;
    assign _376 = _8230;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _601 <= _8716;
        else
            _601 <= _376;
    end
    assign _5005 = _496[110:105];
    assign _5006 = _5005 == _601;
    assign _5007 = ~ _5006;
    assign _5008 = f_valid0 & _5007;
    assign _5013 = _5008 | _5012;
    assign _5018 = _5013 | _5017;
    assign _5023 = _5018 | _5022;
    assign _5004 = f_in_eval & _586;
    assign _5024 = _5004 & _5023;
    assign _5051 = _5024 & _5050;
    assign _8232 = _5051 ? _3450 : f_pf_on;
    assign _6220 = ~ _603;
    assign _6221 = f_in_fetch & _6220;
    assign _6219 = _3446 | _615;
    assign _6222 = _6219 | _6221;
    assign _8234 = _6222 ? _1557 : _8232;
    assign _377 = _8234;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_pf_on <= _1557;
        else
            f_pf_on <= _377;
    end
    assign _8235 = ~ _615;
    assign _8236 = _603 & _8235;
    assign _378 = _8236;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _589 <= _1557;
        else
            _589 <= _378;
    end
    assign _586 = _471[1:1];
    assign _590 = _586 | _589;
    assign _584 = f_beat_r == _1565;
    assign _585 = f_in_fetch & _584;
    assign _591 = _585 & _590;
    assign _595 = _591 & f_pf_on;
    assign _603 = _595 & _602;
    assign _615 = _603 & _614;
    assign _3459 = f_beat_r == _3397;
    assign _3460 = f_in_fetch & _3459;
    assign f_entry_now = _3460 | _615;
    assign f_act_en = f_entry_now | _1700;
    assign _8238 = f_act_en & _8237;
    assign _8254 = _8238 ? _8253 : _8251;
    assign _8256 = _3446 ? _1683 : _8254;
    assign _379 = _8256;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_clk0 <= _1683;
        else
            f_clk0 <= _379;
    end
    assign _3040 = _577[33:32];
    always @* begin
        case (_3040)
        0:
            _3041 = f_clk0;
        1:
            _3041 = _529;
        2:
            _3041 = _532;
        default:
            _3041 = _532;
        endcase
    end
    assign _3039 = _577[49:34];
    assign _3042 = _3039 < _3041;
    assign _577 = f_rec[63:0];
    assign _3037 = _577[31:31];
    assign _3035 = ~ _1700;
    assign _3036 = f_in_eval & _3035;
    assign _3038 = _3036 & _3037;
    assign _3043 = _3038 & _3042;
    assign _3048 = _3043 & _3047;
    assign _3070 = _3048 | f_unexp_now;
    assign f_viol_now = _3070 | f_amb_now;
    assign _8262 = f_viol_now ? _8261 : f_beat_r;
    assign _8265 = _1700 ? _8264 : _8262;
    assign _8258 = _429 == _1786;
    assign _8266 = _8258 ? _8265 : f_beat_r;
    assign _8257 = _429 == _1785;
    assign _8271 = _8257 ? _8270 : _8266;
    assign _8273 = _3446 ? _1565 : _8271;
    assign _380 = _8273;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_beat_r <= _1565;
        else
            f_beat_r <= _380;
    end
    assign _544 = f_beat_r == _1565;
    assign f_in_fetch = _429 == _1785;
    assign _545 = f_in_fetch & _544;
    assign _8278 = _545 ? _1501 : _8277;
    assign _8274 = _429 == _1785;
    assign _8279 = _8274 ? _8278 : _485;
    assign _381 = _8279;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _485 <= _1872;
        else
            _485 <= _381;
    end
    assign f_rec = { _485,
                     _488,
                     _491,
                     _494 };
    assign _496 = f_rec[175:64];
    assign f_valid0 = _496[111:111];
    assign _504 = f_valid0 & _503;
    assign _522 = _504 & _521;
    assign _948 = _522 & _947;
    assign _1062 = _948 & _1061;
    assign _1109 = _1062 & _1108;
    assign f_in_eval = _429 == _1786;
    assign _1110 = f_in_eval & _1109;
    assign _1119 = _1110 & _1118;
    assign f_fire0 = _1119 & _1151;
    assign _1585 = f_fire0 | f_fire1;
    assign _1586 = _1585 | f_fire2;
    assign _1700 = _1586 | f_fire3;
    assign _8561 = _1700 ? _8560 : _8558;
    assign _8546 = _429 == _3686;
    assign _8548 = _8546 ? _3653 : _429;
    assign _8544 = _429 == _1786;
    assign _8562 = _8544 ? _8561 : _8548;
    assign _8543 = _429 == _1785;
    assign _8565 = _8543 ? _8564 : _8562;
    assign _8282 = _1769[1:1];
    assign _8281 = _4522 == _2759;
    assign _8283 = _8281 ? _8282 : _1557;
    assign _8284 = _4520 ? _8283 : _1557;
    assign _382 = _8284;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3457 <= _1557;
        else
            _3457 <= _382;
    end
    assign _8567 = _3457 ? _3653 : _8565;
    assign _8286 = _4522 == _2754;
    assign _8287 = _8286 ? _1769 : _1703;
    assign _8288 = _4520 ? _8287 : _1703;
    assign _383 = _8288;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1703 <= _1794;
        else
            _1703 <= _383;
    end
    assign _1704 = _1703[2:2];
    assign _8301 = _1769[6:0];
    assign _8297 = _1850[3:0];
    assign _8299 = _8297 == _2694;
    assign _8294 = _1850[4:4];
    assign _8295 = ~ _8294;
    assign _8292 = _1850[5:5];
    assign _8290 = _1753 == _1565;
    assign _8291 = _1752 & _8290;
    assign _8293 = _8291 & _8292;
    assign _8296 = _8293 & _8295;
    assign _8300 = _8296 & _8299;
    assign _8302 = _8300 ? _8301 : _471;
    assign _384 = _8302;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _471 <= _1781;
        else
            _471 <= _384;
    end
    assign _3443 = _471[5:5];
    assign _3444 = _3443 & _1704;
    assign _3445 = ~ _3444;
    assign _8305 = _1769[5:0];
    assign _8304 = _4522 == _2744;
    assign _8306 = _8304 ? _8305 : _3438;
    assign _8307 = _4520 ? _8306 : _3438;
    assign _385 = _8307;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3438 <= _8716;
        else
            _3438 <= _385;
    end
    assign _3439 = { gnd,
                     _3438 };
    assign _3440 = _3439 < _1896;
    assign _8310 = _1769[5:0];
    assign _8309 = _4522 == _2749;
    assign _8311 = _8309 ? _8310 : _3433;
    assign _8312 = _4520 ? _8311 : _3433;
    assign _386 = _8312;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3433 <= _8716;
        else
            _3433 <= _386;
    end
    assign gnd = 1'b0;
    assign _3434 = { gnd,
                     _3433 };
    assign _3435 = _3434 < _1896;
    assign _3441 = _3435 & _3440;
    assign _8319 = _8318 ? _1769 : _8315;
    assign _8320 = _4627 ? _8319 : _8315;
    assign _387 = _8320;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8315 <= _1794;
        else
            _8315 <= _387;
    end
    assign _8327 = _8326 ? _1769 : _8323;
    assign _8328 = _4627 ? _8327 : _8323;
    assign _388 = _8328;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8323 <= _1794;
        else
            _8323 <= _388;
    end
    assign _8335 = _8334 ? _1769 : _8331;
    assign _8336 = _4627 ? _8335 : _8331;
    assign _389 = _8336;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8331 <= _1794;
        else
            _8331 <= _389;
    end
    assign _8343 = _8342 ? _1769 : _8339;
    assign _8344 = _4627 ? _8343 : _8339;
    assign _390 = _8344;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8339 <= _1794;
        else
            _8339 <= _390;
    end
    assign _8532 = { _8339,
                     _8331,
                     _8323,
                     _8315 };
    assign _8530 = 32'b11111111111111111111111111111111;
    assign _8459 = 32'b11101101101110001000001100100000;
    assign _8457 = _8451[31:1];
    assign _8458 = { _1557,
                     _8457 };
    assign _8460 = _8458 ^ _8459;
    assign _8454 = _8451[31:1];
    assign _8455 = { _1557,
                     _8454 };
    assign _8447 = _8441[31:1];
    assign _8448 = { _1557,
                     _8447 };
    assign _8450 = _8448 ^ _8459;
    assign _8444 = _8441[31:1];
    assign _8445 = { _1557,
                     _8444 };
    assign _8437 = _8431[31:1];
    assign _8438 = { _1557,
                     _8437 };
    assign _8440 = _8438 ^ _8459;
    assign _8434 = _8431[31:1];
    assign _8435 = { _1557,
                     _8434 };
    assign _8427 = _8421[31:1];
    assign _8428 = { _1557,
                     _8427 };
    assign _8430 = _8428 ^ _8459;
    assign _8424 = _8421[31:1];
    assign _8425 = { _1557,
                     _8424 };
    assign _8417 = _8411[31:1];
    assign _8418 = { _1557,
                     _8417 };
    assign _8420 = _8418 ^ _8459;
    assign _8414 = _8411[31:1];
    assign _8415 = { _1557,
                     _8414 };
    assign _8407 = _8401[31:1];
    assign _8408 = { _1557,
                     _8407 };
    assign _8410 = _8408 ^ _8459;
    assign _8404 = _8401[31:1];
    assign _8405 = { _1557,
                     _8404 };
    assign _8397 = _8391[31:1];
    assign _8398 = { _1557,
                     _8397 };
    assign _8400 = _8398 ^ _8459;
    assign _8394 = _8391[31:1];
    assign _8395 = { _1557,
                     _8394 };
    assign _8387 = _8381[31:1];
    assign _8388 = { _1557,
                     _8387 };
    assign _8390 = _8388 ^ _8459;
    assign _8384 = _8381[31:1];
    assign _8385 = { _1557,
                     _8384 };
    assign _8378 = _392[127:120];
    assign _8377 = _392[119:112];
    assign _8376 = _392[111:104];
    assign _8375 = _392[103:96];
    assign _8374 = _392[95:88];
    assign _8373 = _392[87:80];
    assign _8372 = _392[79:72];
    assign _8371 = _392[71:64];
    assign _8370 = _392[63:56];
    assign _8369 = _392[55:48];
    assign _8368 = _392[47:40];
    assign _8367 = _392[39:32];
    assign _8366 = _392[31:24];
    assign _8365 = _392[23:16];
    assign _8364 = _392[15:8];
    assign _392 = ram_rec_rdata;
    assign _8363 = _392[7:0];
    assign _8360 = f_sw_cnt[3:0];
    assign _8362 = _8360 - _2754;
    always @* begin
        case (_8362)
        0:
            _8379 = _8363;
        1:
            _8379 = _8364;
        2:
            _8379 = _8365;
        3:
            _8379 = _8366;
        4:
            _8379 = _8367;
        5:
            _8379 = _8368;
        6:
            _8379 = _8369;
        7:
            _8379 = _8370;
        8:
            _8379 = _8371;
        9:
            _8379 = _8372;
        10:
            _8379 = _8373;
        11:
            _8379 = _8374;
        12:
            _8379 = _8375;
        13:
            _8379 = _8376;
        14:
            _8379 = _8377;
        default:
            _8379 = _8378;
        endcase
    end
    assign _8380 = { _476,
                     _8379 };
    assign _8357 = f_sw_cnt == _1572;
    assign _8358 = ~ _8357;
    assign _8462 = _8358 ? _8461 : _8355;
    assign _8355 = _8350 ? _8530 : _8353;
    assign _8463 = f_sweeping ? _8462 : _8355;
    assign _393 = _8463;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8353 <= _8530;
        else
            _8353 <= _393;
    end
    assign _8381 = _8353 ^ _8380;
    assign _8382 = _8381[0:0];
    assign _8391 = _8382 ? _8390 : _8385;
    assign _8392 = _8391[0:0];
    assign _8401 = _8392 ? _8400 : _8395;
    assign _8402 = _8401[0:0];
    assign _8411 = _8402 ? _8410 : _8405;
    assign _8412 = _8411[0:0];
    assign _8421 = _8412 ? _8420 : _8415;
    assign _8422 = _8421[0:0];
    assign _8431 = _8422 ? _8430 : _8425;
    assign _8432 = _8431[0:0];
    assign _8441 = _8432 ? _8440 : _8435;
    assign _8442 = _8441[0:0];
    assign _8451 = _8442 ? _8450 : _8445;
    assign _8452 = _8451[0:0];
    assign _8461 = _8452 ? _8460 : _8455;
    assign _8531 = _8461 ^ _8530;
    assign f_sw_match = _8531 == _8532;
    assign _8534 = f_sw_last ? f_sw_match : _8529;
    assign _8536 = _8517 ? _1557 : _8534;
    assign _2263 = ~ f_sweeping;
    assign _2262 = _2261 & _431;
    assign f_store_we = _2262 & _2263;
    assign _8524 = f_store_we | _8514;
    assign _8525 = _8524 | f_spec_we;
    assign _8527 = _8525 ? _1557 : f_image_valid;
    assign _8529 = _8350 ? _1557 : _8527;
    assign _1894 = 7'b1000000;
    assign _8476 = _1894 < _8466;
    assign _8470 = _1769[6:0];
    assign _8471 = _8469 ? _8470 : _8466;
    assign _8472 = _4627 ? _8471 : _8466;
    assign _394 = _8472;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8466 <= _1781;
        else
            _8466 <= _394;
    end
    assign _8474 = _8466 == _1781;
    assign _8477 = _8474 | _8476;
    assign _8479 = _8477 ? _1894 : _8466;
    assign _8480 = f_spec_we ? _8479 : _1896;
    assign _395 = _8480;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1896 <= _1894;
        else
            _1896 <= _395;
    end
    assign _1898 = { _1896,
                     _8716 };
    assign _8483 = 13'b0000000000001;
    assign _8484 = f_sw_cnt + _8483;
    assign _8482 = _8350 ? _1572 : f_sw_cnt;
    assign _8485 = f_sweeping ? _8484 : _8482;
    assign _396 = _8485;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_sw_cnt <= _1572;
        else
            f_sw_cnt <= _396;
    end
    assign f_sw_last = f_sw_cnt == _1898;
    assign _8520 = f_sw_last ? _1557 : _8510;
    assign _8467 = _1850[3:0];
    assign _8469 = _8467 == _2689;
    assign _8488 = _8469 ? _3450 : _1557;
    assign _8489 = _4627 ? _8488 : _1557;
    assign _397 = _8489;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _4752 <= _1557;
        else
            _4752 <= _397;
    end
    assign f_spec_we = _4752 & _431;
    assign _8316 = _1850[3:0];
    assign _8318 = _8316 == _2719;
    assign _8492 = _8318 ? _3450 : _1557;
    assign _8324 = _1850[3:0];
    assign _8326 = _8324 == _2714;
    assign _8494 = _8326 ? _3450 : _8492;
    assign _8332 = _1850[3:0];
    assign _8334 = _8332 == _2709;
    assign _8496 = _8334 ? _3450 : _8494;
    assign _8340 = _1850[3:0];
    assign _8342 = _8340 == _2704;
    assign _8498 = _8342 ? _3450 : _8496;
    assign _4626 = _1850[4:4];
    assign _4623 = _1850[5:5];
    assign _4624 = ~ _4623;
    assign _4621 = _1753 == _1565;
    assign _4622 = _1752 & _4621;
    assign _4625 = _4622 & _4624;
    assign _4627 = _4625 & _4626;
    assign _8499 = _4627 ? _8498 : _1557;
    assign _398 = _8499;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8514 <= _1557;
        else
            _8514 <= _398;
    end
    assign _2850 = _1850[3:0];
    assign _2852 = _2850 == _2683;
    assign _8502 = _2852 ? _3450 : _1557;
    assign _1869 = _1753 == _3379;
    assign _1870 = _1752 & _1869;
    assign _8503 = _1870 ? _8502 : _1557;
    assign _399 = _8503;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _2261 <= _1557;
        else
            _2261 <= _399;
    end
    assign _8511 = _3426 | _2261;
    assign _8515 = _8511 | _8514;
    assign _8516 = _8515 | f_spec_we;
    assign _8517 = f_sweeping & _8516;
    assign _8522 = _8517 ? _1557 : _8520;
    assign _8349 = ~ f_sweeping;
    assign _8506 = _1769[4:4];
    assign _8505 = _4522 == _2759;
    assign _8507 = _8505 ? _8506 : _1557;
    assign _8508 = _4520 ? _8507 : _1557;
    assign _400 = _8508;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8347 <= _1557;
        else
            _8347 <= _400;
    end
    assign _8348 = _8347 & _431;
    assign _8350 = _8348 & _8349;
    assign _8510 = _8350 ? _3450 : f_sweeping;
    assign _8523 = f_sweeping ? _8522 : _8510;
    assign _401 = _8523;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_sweeping <= _1557;
        else
            f_sweeping <= _401;
    end
    assign _8537 = f_sweeping ? _8536 : _8529;
    assign _402 = _8537;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            f_image_valid <= _1557;
        else
            f_image_valid <= _402;
    end
    assign _8540 = _1769[0:0];
    assign _4522 = _1850[3:0];
    assign _8539 = _4522 == _2759;
    assign _8541 = _8539 ? _8540 : _1557;
    assign _4518 = _1850[4:4];
    assign _4519 = ~ _4518;
    assign _4515 = _1850[5:5];
    assign _4516 = ~ _4515;
    assign _4513 = _1753 == _1565;
    assign _1751 = ~ _1750;
    assign _1746 = _1740 & _1745;
    assign _1752 = _1746 & _1751;
    assign _4514 = _1752 & _4513;
    assign _4517 = _4514 & _4516;
    assign _4520 = _4517 & _4519;
    assign _8542 = _4520 ? _8541 : _1557;
    assign _403 = _8542;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _3426 <= _1557;
        else
            _3426 <= _403;
    end
    assign _3430 = _3426 & f_image_valid;
    assign _3442 = _3430 & _3441;
    assign _3446 = _3442 & _3445;
    assign _8569 = _3446 ? _1785 : _8567;
    assign _404 = _8569;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _429 <= _3653;
        else
            _429 <= _404;
    end
    assign _431 = _429 == _3653;
    assign _3030 = ~ _431;
    assign _405 = _3030;
    assign _8636 = { _405,
                     _145,
                     _143,
                     _136,
                     _8634,
                     _8635,
                     _133,
                     _132 };
    assign _8633 = _1850[3:0];
    always @* begin
        case (_8633)
        0:
            _8650 = _8636;
        1:
            _8650 = _1703;
        2:
            _8650 = _8638;
        3:
            _8650 = _8640;
        4:
            _8650 = _2885;
        5:
            _8650 = _1018;
        6:
            _8650 = _8641;
        7:
            _8650 = _8643;
        8:
            _8650 = _8644;
        9:
            _8650 = _8645;
        10:
            _8650 = _8646;
        11:
            _8650 = _8647;
        12:
            _8650 = _8648;
        13:
            _8650 = _8649;
        14:
            _8650 = _6065;
        default:
            _8650 = _6058;
        endcase
    end
    assign _8632 = _1850[4:4];
    assign _8668 = _8632 ? _8667 : _8650;
    assign _8631 = _1850[5:5];
    assign _8689 = _8631 ? _8688 : _8668;
    assign _8629 = _1850[4:4];
    assign _8588 = _1850[15:3];
    assign _8590 = { _8588,
                     _1565 };
    assign _8587 = _1850 + _8245;
    assign _8582 = _1850[2:0];
    assign _8584 = _8582 == _3403;
    assign _8581 = _1753 == _3391;
    assign _8585 = _8581 & _8584;
    assign _8591 = _8585 ? _8590 : _8587;
    assign _8577 = _1850[15:8];
    assign _8578 = { _8577,
                     _1769 };
    assign _8574 = _1850[7:0];
    assign _8575 = { _1769,
                     _8574 };
    assign _8573 = _1743 == _1785;
    assign _8576 = _8573 ? _8575 : _1850;
    assign _8571 = _1743 == _1786;
    assign _8579 = _8571 ? _8578 : _8576;
    assign _8592 = _1745 ? _8591 : _8579;
    assign _8593 = _1740 ? _8592 : _1850;
    assign _406 = _8593;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1850 <= _1683;
        else
            _1850 <= _406;
    end
    assign _8628 = _1850[5:5];
    assign _8630 = _8628 & _8629;
    assign _8721 = _8630 ? _8720 : _8689;
    assign _1753 = _1749[2:0];
    always @* begin
        case (_1753)
        0:
            _8745 = _8721;
        1:
            _8745 = _1794;
        2:
            _8745 = _8728;
        3:
            _8745 = _8738;
        4:
            _8745 = _1794;
        5:
            _8745 = _8741;
        6:
            _8745 = _1794;
        default:
            _8745 = _8744;
        endcase
    end
    assign _408 = mosi;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1765 <= _1557;
        else
            _1765 <= _408;
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1768 <= _1557;
        else
            _1768 <= _1765;
    end
    assign _8594 = _1769[6:0];
    assign _8595 = _1734 ? _8594 : _1762;
    assign _409 = _8595;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1762 <= _1781;
        else
            _1762 <= _409;
    end
    assign _1769 = { _1762,
                     _1768 };
    assign _8601 = _1743 == _3653;
    assign _8602 = _8601 ? _1769 : _1749;
    assign _8603 = _1740 ? _8602 : _1749;
    assign _8605 = _8599 ? _1794 : _8603;
    assign _410 = _8605;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1749 <= _1794;
        else
            _1749 <= _410;
    end
    assign _1750 = _1749[7:7];
    assign _8610 = _1743 + _1785;
    assign _8607 = _1743 == _3686;
    assign _8608 = ~ _8607;
    assign _8611 = _8608 ? _8610 : _1743;
    assign _1739 = _1737 == _3415;
    assign _1740 = _1734 & _1739;
    assign _8612 = _1740 ? _8611 : _1743;
    assign _8614 = _8599 ? _3653 : _8612;
    assign _411 = _8614;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1743 <= _3653;
        else
            _1743 <= _411;
    end
    assign _1745 = _1743 == _3686;
    assign _8626 = _1745 & _1750;
    assign _8746 = _8626 ? _8745 : _1794;
    assign _8623 = _8622[6:0];
    assign _8625 = { _8623,
                     _1557 };
    assign _8616 = _1737 + _3379;
    assign _1733 = ~ _1732;
    assign _1729 = _1722 & _1728;
    assign _1734 = _1729 & _1733;
    assign _8617 = _1734 ? _8616 : _1737;
    assign _8619 = _8599 ? _1565 : _8617;
    assign _412 = _8619;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1737 <= _1565;
        else
            _1737 <= _412;
    end
    assign _4735 = _1737 == _1565;
    assign _8747 = _4735 ? _8746 : _8625;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1732 <= _1557;
        else
            _1732 <= _1728;
    end
    assign _414 = sck;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1725 <= _1557;
        else
            _1725 <= _414;
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1728 <= _1557;
        else
            _1728 <= _1725;
    end
    assign _4728 = ~ _1728;
    assign _4729 = _1722 & _4728;
    assign _4730 = _4729 & _1732;
    assign _8748 = _4730 ? _8747 : _8622;
    assign _8598 = ~ _1721;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8597 <= vdd;
        else
            _8597 <= _1721;
    end
    assign _8599 = _8597 & _8598;
    assign _8752 = _8599 ? _8751 : _8748;
    assign _415 = _8752;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _8622 <= _1794;
        else
            _8622 <= _415;
    end
    assign _8753 = _8622[7:7];
    assign vdd = 1'b1;
    assign _417 = clear;
    assign _419 = clock;
    assign _421 = cs_n;
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1719 <= vdd;
        else
            _1719 <= _421;
    end
    always @(posedge _419 or posedge _417) begin
        if (_417)
            _1721 <= vdd;
        else
            _1721 <= _1719;
    end
    assign _1722 = ~ _1721;
    assign _8754 = _1722 & _8753;
    assign tr_gap = f_tr_gap;
    assign miso = _8754;
    assign irq = _3103;
    assign viol = _3074;
    assign entry = f_in_fetch;
    assign dbg = _3069;
    assign pins_out = _3017;
    assign pins_oe = _3015;
    assign ram_rec_addr = _2879;
    assign ram_rec_re = _2846;
    assign ram_rec_we = _2765;
    assign ram_rec_wdata = _2764;
    assign ram_cov_addr = _1867;
    assign ram_cov_re = _1841;
    assign ram_cov_we = _1836;
    assign ram_cov_wdata = _1819;

endmodule
