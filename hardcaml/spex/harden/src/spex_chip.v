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

    wire [11:0] _1598;
    wire _1595;
    wire _1596;
    wire [11:0] _1597;
    wire _1599;
    wire [11:0] _1600;
    wire [11:0] _1601;
    wire [11:0] _1587;
    wire [11:0] _1366;
    wire [11:0] _1363;
    wire [12:0] _1360;
    wire [9:0] _1357;
    wire [12:0] _1358;
    wire [12:0] _1359;
    wire [2:0] _1353;
    reg [2:0] _1333;
    wire [2:0] _1;
    reg [2:0] _1354;
    wire [12:0] _1355;
    wire [12:0] _1340;
    wire [12:0] _1339;
    wire [15:0] _1334;
    wire _1338;
    wire [12:0] _1341;
    wire [12:0] _2;
    reg [12:0] _1350;
    wire _1356;
    wire [12:0] _1361;
    wire [12:0] _1347;
    wire _1362;
    wire [11:0] _1365;
    wire _1345;
    wire [15:0] _1342;
    wire _1343;
    wire _3;
    reg _1346;
    wire [11:0] _1367;
    wire [11:0] _4;
    reg [11:0] _1588;
    wire [11:0] _1370;
    reg [1:0] _1336;
    reg [15:0] _1337;
    wire [15:0] _1368;
    wire _1369;
    wire [11:0] _1372;
    wire [11:0] _5;
    reg [11:0] _1585;
    wire _1589;
    wire _1590;
    wire [11:0] _1591;
    wire [11:0] _1582;
    wire _1592;
    wire [11:0] _1593;
    wire [7:0] _1580;
    wire _1581;
    wire [11:0] _1594;
    wire [7:0] _1578;
    wire [7:0] _1577;
    wire [1:0] _1572;
    wire [1:0] _1571;
    wire _1505;
    wire _1497;
    wire _1506;
    wire _6;
    reg _1570;
    wire [1:0] _1573;
    wire [6:0] _1567;
    wire [8:0] _1574;
    wire [7:0] _1565;
    wire [8:0] _1566;
    wire [8:0] _1575;
    wire _1576;
    wire [7:0] _1579;
    wire [31:0] _1602;
    wire [31:0] _1547;
    wire [23:0] _1559;
    wire [31:0] _1560;
    wire [31:0] _1561;
    wire [31:0] _7;
    reg [31:0] _1548;
    wire [31:0] _1603;
    wire _1619;
    wire _1617;
    wire _1612;
    wire _1610;
    wire _1609;
    wire _1611;
    wire _1613;
    wire f_host_cov_we;
    wire _1621;
    wire _1620;
    wire _1622;
    wire [7:0] _11;
    reg [7:0] _1640;
    wire [7:0] _1632;
    wire [7:0] _1633;
    wire [7:0] _1634;
    wire [7:0] _12;
    reg [7:0] _1625;
    wire [7:0] _1635;
    wire [7:0] _1636;
    wire [7:0] _1637;
    wire [7:0] _1641;
    wire [127:0] _1646;
    wire [119:0] _1648;
    wire [127:0] _1649;
    wire [127:0] _1650;
    wire [127:0] _14;
    reg [127:0] _1647;
    wire [7:0] _2519;
    wire [3:0] _2517;
    wire [3:0] _2516;
    wire _2518;
    wire [7:0] _2520;
    wire [7:0] _2514;
    wire [3:0] _2512;
    wire [3:0] _2511;
    wire _2513;
    wire [7:0] _2515;
    wire [7:0] _2509;
    wire [3:0] _2507;
    wire [3:0] _2506;
    wire _2508;
    wire [7:0] _2510;
    wire [7:0] _2504;
    wire [3:0] _2502;
    wire [3:0] _2501;
    wire _2503;
    wire [7:0] _2505;
    wire [7:0] _2499;
    wire [3:0] _2497;
    wire [3:0] _2496;
    wire _2498;
    wire [7:0] _2500;
    wire [7:0] _2494;
    wire [3:0] _2492;
    wire [3:0] _2491;
    wire _2493;
    wire [7:0] _2495;
    wire [7:0] _2489;
    wire [3:0] _2487;
    wire [3:0] _2486;
    wire _2488;
    wire [7:0] _2490;
    wire [7:0] _2484;
    wire [3:0] _2482;
    wire [3:0] _2481;
    wire _2483;
    wire [7:0] _2485;
    wire [7:0] _2479;
    wire [3:0] _2477;
    wire [3:0] _2476;
    wire _2478;
    wire [7:0] _2480;
    wire [7:0] _2474;
    wire [3:0] _2472;
    wire [3:0] _2471;
    wire _2473;
    wire [7:0] _2475;
    wire [7:0] _2469;
    wire [3:0] _2467;
    wire [3:0] _2466;
    wire _2468;
    wire [7:0] _2470;
    wire [7:0] _2464;
    wire [3:0] _2462;
    wire [3:0] _2461;
    wire _2463;
    wire [7:0] _2465;
    wire [7:0] _2459;
    wire [3:0] _2457;
    wire [3:0] _2456;
    wire _2458;
    wire [7:0] _2460;
    wire [7:0] _2454;
    wire [3:0] _2452;
    wire [3:0] _2451;
    wire _2453;
    wire [7:0] _2455;
    wire [7:0] _2449;
    wire [3:0] _2447;
    wire [3:0] _2446;
    wire _2448;
    wire [7:0] _2450;
    wire [7:0] _1657;
    wire [7:0] _15;
    reg [7:0] _1656;
    wire [7:0] _1684;
    wire [7:0] _16;
    reg [7:0] _1683;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2081;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2429;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2444;
    wire [7:0] _2443;
    wire [3:0] _2441;
    wire [3:0] _2440;
    wire _2442;
    wire [7:0] _2445;
    wire [127:0] _2521;
    wire [127:0] _2522;
    wire _2523;
    wire _2577;
    wire _2588;
    wire _2524;
    wire _2589;
    wire _2604;
    wire [1:0] _2632;
    wire [1:0] _2631;
    wire [1:0] f_beat;
    wire [7:0] _2634;
    wire [7:0] _2629;
    wire [7:0] _2611;
    wire [7:0] _2612;
    wire [7:0] _2613;
    wire [7:0] _24;
    reg [7:0] _2607;
    wire [1:0] _2622;
    wire [7:0] _2623;
    wire [7:0] _2621;
    wire [7:0] _2624;
    wire [7:0] _2625;
    wire [7:0] _2630;
    wire [7:0] _2635;
    wire [7:0] _2849;
    wire [7:0] _2850;
    wire [7:0] _2696;
    wire [7:0] _2695;
    wire [7:0] _2697;
    wire [7:0] _2693;
    wire [7:0] _2692;
    wire [7:0] _2691;
    wire [7:0] _2690;
    reg [7:0] _2694;
    wire [7:0] _2698;
    wire [7:0] _2699;
    wire [7:0] _2688;
    wire [7:0] _2689;
    wire [7:0] _2700;
    wire [7:0] _2750;
    wire [7:0] _2751;
    wire [7:0] _2753;
    wire [7:0] _2755;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2851;
    wire [7:0] _2887;
    wire _2846;
    wire _2845;
    wire _2843;
    wire _2844;
    wire _2842;
    wire _2841;
    wire _2840;
    wire [2:0] _2839;
    reg _2847;
    wire _2837;
    wire _2836;
    wire _2834;
    wire _2835;
    wire _2833;
    wire _2832;
    wire _2831;
    wire [2:0] _2830;
    reg _2838;
    wire _2828;
    wire _2827;
    wire _2825;
    wire _2826;
    wire _2824;
    wire _2823;
    wire _2822;
    wire [2:0] _2821;
    reg _2829;
    wire _2819;
    wire _2818;
    wire _2816;
    wire _2817;
    wire _2815;
    wire _2814;
    wire _2813;
    wire [2:0] _2812;
    reg _2820;
    wire _2810;
    wire _2809;
    wire _2807;
    wire _2808;
    wire _2806;
    wire _2805;
    wire _2804;
    wire [2:0] _2803;
    reg _2811;
    wire _2801;
    wire _2800;
    wire _2798;
    wire _2799;
    wire _2797;
    wire _2796;
    wire _2795;
    wire [2:0] _2794;
    reg _2802;
    wire _2792;
    wire _2791;
    wire _2789;
    wire _2790;
    wire _2788;
    wire _2787;
    wire _2786;
    wire [2:0] _2785;
    reg _2793;
    wire _2783;
    wire _2782;
    wire _2778;
    wire _2779;
    wire _2777;
    wire _2776;
    wire [3:0] _2878;
    wire [7:0] _2880;
    wire [1:0] _2875;
    wire [5:0] _2874;
    wire [7:0] _2876;
    wire [6:0] _2870;
    wire [7:0] _2872;
    wire _2869;
    wire [7:0] _2873;
    wire _2868;
    wire [7:0] _2877;
    wire _2867;
    wire [7:0] _2881;
    wire [7:0] _2882;
    wire [3:0] _2745;
    wire [7:0] _2747;
    wire [5:0] _2741;
    wire [7:0] _2743;
    wire [6:0] _2737;
    wire [7:0] _2739;
    wire [7:0] _2734;
    wire [7:0] _2733;
    wire [7:0] _2732;
    reg [7:0] _2736;
    wire _2716;
    wire [7:0] _2740;
    wire _2715;
    wire [7:0] _2744;
    wire _2714;
    wire [7:0] _2748;
    wire _2701;
    wire f_a_tx_en;
    wire [7:0] _2749;
    wire [7:0] _2865;
    wire [7:0] _2860;
    wire [7:0] _2859;
    wire [7:0] _2861;
    wire [7:0] _2857;
    wire [7:0] _2856;
    wire [7:0] _2855;
    wire [7:0] _2854;
    reg [7:0] _2858;
    wire [7:0] _2862;
    wire [7:0] _2863;
    wire [7:0] _2685;
    wire [7:0] _2684;
    wire [7:0] _2686;
    wire [7:0] _2682;
    wire [7:0] _2681;
    wire [7:0] _2680;
    wire [7:0] _2679;
    reg [7:0] _2683;
    wire [7:0] f_a_mask;
    wire [7:0] _2852;
    wire [7:0] _2853;
    wire [7:0] _2864;
    wire [7:0] _2866;
    wire [7:0] _2883;
    wire _2673;
    wire f_drive;
    wire _2675;
    wire [7:0] _2884;
    wire [7:0] _2886;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2773;
    wire [23:0] _2768;
    wire [2:0] _2769;
    reg _2784;
    wire [7:0] _2848;
    wire [7:0] _2888;
    reg [1:0] _2932;
    wire [3:0] _2939;
    reg _2898;
    wire [3:0] _2905;
    reg [1:0] _2894;
    wire [1:0] _2891;
    wire [3:0] _2895;
    wire [3:0] _2890;
    wire [1:0] _2889;
    reg [3:0] _2940;
    reg _2945;
    wire _8015;
    wire _8014;
    wire [7:0] _8016;
    wire [7:0] _3001;
    wire [7:0] _34;
    reg [7:0] _2980;
    wire [7:0] _35;
    wire [7:0] _8009;
    wire [4:0] _3216;
    wire _3217;
    wire _3218;
    reg [7:0] _3219;
    wire [4:0] _3210;
    wire _3211;
    wire _3212;
    reg [7:0] _3213;
    wire [4:0] _3204;
    wire _3205;
    wire _3206;
    reg [7:0] _3207;
    wire [4:0] _3198;
    wire _3199;
    wire _3200;
    reg [7:0] _3201;
    wire [4:0] _3192;
    wire _3193;
    wire _3194;
    reg [7:0] _3195;
    wire [4:0] _3186;
    wire _3187;
    wire _3188;
    reg [7:0] _3189;
    wire [4:0] _3180;
    wire _3181;
    wire _3182;
    reg [7:0] _3183;
    wire [4:0] _3174;
    wire _3175;
    wire _3176;
    reg [7:0] _3177;
    wire [4:0] _3168;
    wire _3169;
    wire _3170;
    reg [7:0] _3171;
    wire [4:0] _3162;
    wire _3163;
    wire _3164;
    reg [7:0] _3165;
    wire [4:0] _3156;
    wire _3157;
    wire _3158;
    reg [7:0] _3159;
    wire [4:0] _3150;
    wire _3151;
    wire _3152;
    reg [7:0] _3153;
    wire [4:0] _3144;
    wire _3145;
    wire _3146;
    reg [7:0] _3147;
    wire [4:0] _3138;
    wire _3139;
    wire _3140;
    reg [7:0] _3141;
    wire [4:0] _3132;
    wire _3133;
    wire _3134;
    reg [7:0] _3135;
    wire [4:0] _3126;
    wire _3127;
    wire _3128;
    reg [7:0] _3129;
    wire [4:0] _3120;
    wire _3121;
    wire _3122;
    reg [7:0] _3123;
    wire [4:0] _3114;
    wire _3115;
    wire _3116;
    reg [7:0] _3117;
    wire [4:0] _3108;
    wire _3109;
    wire _3110;
    reg [7:0] _3111;
    wire [4:0] _3102;
    wire _3103;
    wire _3104;
    reg [7:0] _3105;
    wire [4:0] _3096;
    wire _3097;
    wire _3098;
    reg [7:0] _3099;
    wire [4:0] _3090;
    wire _3091;
    wire _3092;
    reg [7:0] _3093;
    wire [4:0] _3084;
    wire _3085;
    wire _3086;
    reg [7:0] _3087;
    wire [4:0] _3078;
    wire _3079;
    wire _3080;
    reg [7:0] _3081;
    wire [4:0] _3072;
    wire _3073;
    wire _3074;
    reg [7:0] _3075;
    wire [4:0] _3066;
    wire _3067;
    wire _3068;
    reg [7:0] _3069;
    wire [4:0] _3060;
    wire _3061;
    wire _3062;
    reg [7:0] _3063;
    wire [4:0] _3054;
    wire _3055;
    wire _3056;
    reg [7:0] _3057;
    wire [4:0] _3048;
    wire _3049;
    wire _3050;
    reg [7:0] _3051;
    wire [4:0] _3042;
    wire _3043;
    wire _3044;
    reg [7:0] _3045;
    wire [4:0] _3036;
    wire _3037;
    wire _3038;
    reg [7:0] _3039;
    wire [4:0] _3030;
    wire [4:0] _3012;
    wire [4:0] _3013;
    wire [4:0] _3007;
    wire [4:0] _3008;
    wire [4:0] _3014;
    reg [4:0] _3017;
    wire [4:0] _36;
    wire _3031;
    wire _3032;
    reg [7:0] _3033;
    wire [4:0] _3026;
    wire [4:0] _3027;
    wire [4:0] _37;
    reg [4:0] _3011;
    reg [7:0] _3220;
    wire [7:0] _38;
    wire [7:0] _8006;
    wire [7:0] _8000;
    wire [7:0] _7999;
    wire [7:0] _7998;
    wire [7:0] _7997;
    wire [7:0] _7996;
    wire [2:0] _3760;
    wire _3761;
    wire _3762;
    wire [47:0] _3759;
    reg [47:0] _3763;
    wire [2:0] _3754;
    wire _3755;
    wire _3756;
    reg [47:0] _3757;
    wire [2:0] _3748;
    wire _3749;
    wire _3750;
    reg [47:0] _3751;
    wire [2:0] _3742;
    wire _3743;
    wire _3744;
    reg [47:0] _3745;
    wire [2:0] _3736;
    wire _3737;
    wire _3738;
    reg [47:0] _3739;
    wire [2:0] _3730;
    wire _3731;
    wire _3732;
    reg [47:0] _3733;
    wire [2:0] _3724;
    wire _3725;
    wire _3726;
    reg [47:0] _3727;
    wire [2:0] _3229;
    wire [2:0] _3230;
    wire [2:0] _39;
    reg [2:0] _3227;
    wire _3719;
    wire _3720;
    wire [1:0] _2927;
    wire [1:0] _2929;
    wire [2:0] _3699;
    wire [28:0] _3238;
    wire [28:0] _3240;
    wire [28:0] _3241;
    wire [2:0] _3234;
    wire _3236;
    wire [28:0] _3242;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3696;
    wire [2:0] _3260;
    wire _3256;
    wire _3257;
    wire _3254;
    wire _3258;
    wire [2:0] _3261;
    wire _3251;
    wire _3252;
    wire _3249;
    wire _3248;
    wire _3250;
    wire _3253;
    wire [2:0] _3263;
    wire _3244;
    wire [2:0] _3264;
    wire [2:0] _41;
    reg [2:0] _3247;
    wire _3687;
    wire [2:0] _3689;
    wire [2:0] _3281;
    wire _3277;
    wire _3278;
    wire _3275;
    wire _3279;
    wire [2:0] _3282;
    wire _3272;
    wire _3273;
    wire _3270;
    wire _3269;
    wire _3271;
    wire _3274;
    wire [2:0] _3284;
    wire _3265;
    wire [2:0] _3285;
    wire [2:0] _42;
    reg [2:0] _3268;
    wire _3684;
    wire [2:0] _3686;
    wire [2:0] _3690;
    wire [2:0] _3302;
    wire _3298;
    wire _3299;
    wire _3296;
    wire _3300;
    wire [2:0] _3303;
    wire _3293;
    wire _3294;
    wire _3291;
    wire _3290;
    wire _3292;
    wire _3295;
    wire [2:0] _3305;
    wire _3286;
    wire [2:0] _3306;
    wire [2:0] _43;
    reg [2:0] _3289;
    wire _3680;
    wire [2:0] _3682;
    wire [2:0] _3323;
    wire _3319;
    wire _3320;
    wire _3317;
    wire _3321;
    wire [2:0] _3324;
    wire _3314;
    wire _3315;
    wire _3312;
    wire _3311;
    wire _3313;
    wire _3316;
    wire [2:0] _3326;
    wire _3307;
    wire [2:0] _3327;
    wire [2:0] _44;
    reg [2:0] _3310;
    wire _3677;
    wire [2:0] _3679;
    wire [2:0] _3683;
    wire [2:0] _3691;
    wire [2:0] _3344;
    wire _3340;
    wire _3341;
    wire _3338;
    wire _3342;
    wire [2:0] _3345;
    wire _3335;
    wire _3336;
    wire _3333;
    wire _3332;
    wire _3334;
    wire _3337;
    wire [2:0] _3347;
    wire _3328;
    wire [2:0] _3348;
    wire [2:0] _45;
    reg [2:0] _3331;
    wire _3672;
    wire [2:0] _3674;
    wire [2:0] _3365;
    wire _3361;
    wire _3362;
    wire _3359;
    wire _3363;
    wire [2:0] _3366;
    wire _3356;
    wire _3357;
    wire _3354;
    wire _3353;
    wire _3355;
    wire _3358;
    wire [2:0] _3368;
    wire _3349;
    wire [2:0] _3369;
    wire [2:0] _46;
    reg [2:0] _3352;
    wire _3669;
    wire [2:0] _3671;
    wire [2:0] _3675;
    wire [2:0] _3386;
    wire _3382;
    wire _3383;
    wire _3380;
    wire _3384;
    wire [2:0] _3387;
    wire _3377;
    wire _3378;
    wire _3375;
    wire _3374;
    wire _3376;
    wire _3379;
    wire [2:0] _3389;
    wire _3370;
    wire [2:0] _3390;
    wire [2:0] _47;
    reg [2:0] _3373;
    wire _3665;
    wire [2:0] _3667;
    wire [2:0] _3407;
    wire _3403;
    wire _3404;
    wire _3401;
    wire _3405;
    wire [2:0] _3408;
    wire _3398;
    wire _3399;
    wire _3396;
    wire _3395;
    wire _3397;
    wire _3400;
    wire [2:0] _3410;
    wire _3391;
    wire [2:0] _3411;
    wire [2:0] _48;
    reg [2:0] _3394;
    wire _3662;
    wire [2:0] _3664;
    wire [2:0] _3668;
    wire [2:0] _3676;
    wire [2:0] _3692;
    wire _3657;
    wire _3656;
    wire _3658;
    wire _3654;
    wire _3653;
    wire _3655;
    wire _3659;
    wire _3650;
    wire _3649;
    wire _3651;
    wire _3647;
    wire _3646;
    wire _3648;
    wire _3652;
    wire _3660;
    wire [2:0] _3693;
    wire [2:0] _3430;
    wire _3426;
    wire _3427;
    wire _3424;
    wire _3428;
    wire [2:0] _3431;
    wire _3421;
    wire _3422;
    wire _3420;
    wire _3423;
    wire [2:0] _3433;
    wire _3414;
    wire [2:0] _3419;
    wire _3412;
    wire [2:0] _3434;
    wire [2:0] _49;
    reg [2:0] _3417;
    wire _3635;
    wire _3634;
    wire _3636;
    wire [2:0] _3638;
    wire [2:0] _3452;
    wire _3448;
    wire _3449;
    wire _3446;
    wire _3450;
    wire [2:0] _3453;
    wire _3443;
    wire _3444;
    wire _3442;
    wire _3445;
    wire [2:0] _3455;
    wire _3436;
    wire [2:0] _3441;
    wire _3435;
    wire [2:0] _3456;
    wire [2:0] _50;
    reg [2:0] _3439;
    wire _3630;
    wire _3629;
    wire _3631;
    wire [2:0] _3633;
    wire _3639;
    wire [2:0] _3640;
    wire [2:0] _3474;
    wire _3470;
    wire _3471;
    wire _3468;
    wire _3472;
    wire [2:0] _3475;
    wire _3465;
    wire _3466;
    wire _3464;
    wire _3467;
    wire [2:0] _3477;
    wire _3458;
    wire [2:0] _3463;
    wire _3457;
    wire [2:0] _3478;
    wire [2:0] _51;
    reg [2:0] _3461;
    wire _3623;
    wire _3622;
    wire _3624;
    wire [2:0] _3626;
    wire [2:0] _3496;
    wire _3492;
    wire _3493;
    wire _3490;
    wire _3494;
    wire [2:0] _3497;
    wire _3487;
    wire _3488;
    wire _3486;
    wire _3489;
    wire [2:0] _3499;
    wire _3480;
    wire [2:0] _3485;
    wire _3479;
    wire [2:0] _3500;
    wire [2:0] _52;
    reg [2:0] _3483;
    wire _3618;
    wire _3617;
    wire _3619;
    wire [2:0] _3621;
    wire _3627;
    wire [2:0] _3628;
    wire _3641;
    wire [2:0] _3642;
    wire [2:0] _3518;
    wire _3514;
    wire _3515;
    wire _3512;
    wire _3516;
    wire [2:0] _3519;
    wire _3509;
    wire _3510;
    wire _3508;
    wire _3511;
    wire [2:0] _3521;
    wire _3502;
    wire [2:0] _3507;
    wire _3501;
    wire [2:0] _3522;
    wire [2:0] _53;
    reg [2:0] _3505;
    wire _3609;
    wire _3608;
    wire _3610;
    wire [2:0] _3612;
    wire [2:0] _3540;
    wire _3536;
    wire _3537;
    wire _3534;
    wire _3538;
    wire [2:0] _3541;
    wire _3531;
    wire _3532;
    wire _3530;
    wire _3533;
    wire [2:0] _3543;
    wire _3524;
    wire [2:0] _3529;
    wire _3523;
    wire [2:0] _3544;
    wire [2:0] _54;
    reg [2:0] _3527;
    wire _3604;
    wire _3603;
    wire _3605;
    wire [2:0] _3607;
    wire _3613;
    wire [2:0] _3614;
    wire [2:0] _3562;
    wire _3558;
    wire _3559;
    wire _3556;
    wire _3560;
    wire [2:0] _3563;
    wire _3553;
    wire _3554;
    wire _3552;
    wire _3555;
    wire [2:0] _3565;
    wire _3546;
    wire [2:0] _3551;
    wire _3545;
    wire [2:0] _3566;
    wire [2:0] _55;
    reg [2:0] _3549;
    wire _3597;
    wire _3596;
    wire _3598;
    wire [2:0] _3600;
    wire [2:0] _3584;
    wire _3580;
    wire _3581;
    wire _3578;
    wire _3582;
    wire [2:0] _3585;
    wire _3575;
    wire _3576;
    wire _3574;
    wire _3577;
    wire [2:0] _3587;
    wire _3568;
    wire [2:0] _3573;
    wire _3567;
    wire [2:0] _3588;
    wire [2:0] _56;
    reg [2:0] _3571;
    wire _3592;
    wire _3591;
    wire _3593;
    wire [2:0] _3595;
    wire _3601;
    wire [2:0] _3602;
    wire _3615;
    wire [2:0] _3616;
    wire _3643;
    wire [2:0] _3644;
    wire [2:0] _3645;
    wire [2:0] _3694;
    wire [2:0] _3589;
    wire _3695;
    wire [28:0] _3698;
    wire [31:0] _3700;
    wire [47:0] _3701;
    reg [47:0] _3704;
    wire [47:0] _57;
    reg [47:0] _3721;
    wire [2:0] _3714;
    wire [2:0] _3715;
    wire [2:0] _58;
    reg [2:0] _3712;
    reg [47:0] _3764;
    wire [47:0] _59;
    wire [7:0] _7995;
    wire [2:0] _7994;
    reg [7:0] _8001;
    wire [7:0] _8003;
    wire [7:0] _7992;
    wire [7:0] _7991;
    wire [7:0] _7990;
    wire [31:0] _61;
    wire _3765;
    wire _3766;
    wire [31:0] _3768;
    wire [31:0] _62;
    wire [7:0] _7989;
    wire [1:0] _7988;
    reg [7:0] _7993;
    wire [7:0] _7982;
    wire [7:0] _7980;
    wire [7:0] _7978;
    wire [7:0] _7976;
    wire [7:0] _7974;
    wire [7:0] _7972;
    wire [7:0] _7970;
    wire [7:0] _7968;
    wire [2:0] _7966;
    reg [7:0] _7983;
    wire _7965;
    wire [7:0] _7985;
    wire [5:0] _7960;
    wire [7:0] _7961;
    wire [7:0] _7959;
    wire [7:0] _7957;
    wire [15:0] _63;
    wire [7:0] _7956;
    wire [7:0] _64;
    wire [3:0] _7954;
    wire [7:0] _7955;
    wire [7:0] _7952;
    wire [3:0] _7950;
    wire [7:0] _7951;
    wire [23:0] _3772;
    wire [23:0] _65;
    wire [7:0] _7948;
    wire [7:0] _7947;
    wire [7:0] _7946;
    wire [7:0] _7945;
    wire [7:0] _7944;
    wire [7:0] _3808;
    wire _3804;
    wire _3805;
    wire _3796;
    wire _3793;
    wire _3794;
    wire _3790;
    wire _3787;
    wire _3788;
    wire _3789;
    wire _3791;
    wire _3795;
    wire _3797;
    wire _3783;
    wire _3798;
    wire _3799;
    wire _3806;
    wire [7:0] _3809;
    wire [7:0] _3811;
    wire [7:0] _66;
    reg [7:0] _3802;
    wire [7:0] _3850;
    wire _3846;
    wire _3847;
    wire _3838;
    wire _3835;
    wire _3836;
    wire _3832;
    wire _3829;
    wire _3830;
    wire _3831;
    wire _3833;
    wire _3837;
    wire _3839;
    wire _3782;
    wire _3824;
    wire _3825;
    wire _3840;
    wire _3841;
    wire _3848;
    wire [7:0] _3851;
    wire [7:0] _3853;
    wire [7:0] _67;
    reg [7:0] _3844;
    wire [7:0] _3896;
    wire _3892;
    wire _3893;
    wire _3886;
    wire _3887;
    wire _3894;
    wire [7:0] _3897;
    wire [7:0] _3899;
    wire [7:0] _68;
    reg [7:0] _3890;
    wire [7:0] _3909;
    wire _3905;
    wire _3906;
    wire _3907;
    wire [7:0] _3910;
    wire [7:0] _3912;
    wire [7:0] _69;
    reg [7:0] _3903;
    wire [7:0] _3941;
    wire _3937;
    wire _3938;
    wire _3939;
    wire [7:0] _3942;
    wire _3926;
    wire _3925;
    wire _3927;
    wire _3928;
    wire _70;
    reg _3775;
    wire [7:0] _3944;
    wire [7:0] _71;
    reg [7:0] _3935;
    wire [39:0] _3945;
    wire [39:0] _72;
    wire [7:0] _7943;
    wire [3:0] _7942;
    reg [7:0] _7963;
    wire [7:0] _7939;
    wire [6:0] _73;
    wire [7:0] _7937;
    wire [7:0] _7936;
    wire [4:0] _7933;
    wire _7931;
    wire [7:0] _7934;
    wire [7:0] _7930;
    wire [7:0] _7929;
    wire [7:0] _7928;
    wire [7:0] _7927;
    wire _4001;
    wire _3963;
    wire _3997;
    wire _4002;
    wire _4004;
    wire _74;
    reg _4000;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7926;
    wire [3:0] _4013;
    wire _4015;
    wire [7:0] _4016;
    wire [7:0] _4017;
    wire [7:0] _78;
    reg [7:0] _2761;
    wire [3:0] _4018;
    wire _4020;
    wire [7:0] _4021;
    wire [7:0] _4022;
    wire [7:0] _79;
    reg [7:0] _2764;
    wire [3:0] _4023;
    wire _4025;
    wire [7:0] _4026;
    wire [7:0] _4027;
    wire [7:0] _80;
    reg [7:0] _2767;
    wire [3:0] _7924;
    reg [7:0] _7940;
    wire [7:0] _7922;
    wire [2:0] _4079;
    wire [2:0] _4049;
    wire [2:0] _4050;
    wire [2:0] _4080;
    wire [2:0] _4082;
    wire [2:0] _4084;
    wire [2:0] _81;
    reg [2:0] _4046;
    wire [7:0] _4143;
    wire [2:0] _4136;
    wire [2:0] _4106;
    wire [2:0] _4107;
    wire [2:0] _4137;
    wire [2:0] _4139;
    wire [2:0] _4141;
    wire [2:0] _82;
    reg [2:0] _4103;
    wire [7:0] _4142;
    wire [15:0] _4144;
    wire [15:0] _83;
    wire [7:0] _7921;
    wire [7:0] _7920;
    wire [7:0] _7919;
    wire [23:0] _4149;
    wire [23:0] _4161;
    wire [3:0] _4157;
    wire _4159;
    wire _4155;
    wire _4153;
    wire _4156;
    wire _4160;
    wire [23:0] _4162;
    wire [23:0] _4163;
    wire [23:0] _4164;
    wire [23:0] _84;
    reg [23:0] _4150;
    wire [7:0] _7918;
    wire [31:0] _4165;
    wire [31:0] _4166;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7917;
    wire [5:0] _87;
    wire [7:0] _7916;
    wire [2:0] _4239;
    wire [2:0] _4241;
    wire [2:0] _88;
    reg [2:0] _4238;
    wire [2:0] _89;
    wire _4234;
    wire [2:0] _4224;
    wire [2:0] _4221;
    wire [2:0] _4225;
    wire [2:0] _4217;
    wire [2:0] _4218;
    wire [2:0] _4226;
    wire _4209;
    wire _4202;
    wire _4203;
    wire _4204;
    wire _4205;
    wire _4210;
    wire _4211;
    wire _4197;
    wire _4198;
    wire _4199;
    wire _4194;
    wire _4195;
    wire _4249;
    wire _4251;
    wire [1:0] _4253;
    wire _4246;
    wire _4248;
    wire [1:0] _4255;
    wire [1:0] _4256;
    wire [1:0] _90;
    reg [1:0] _4191;
    wire _4192;
    wire _4193;
    wire _4196;
    wire _4200;
    wire _91;
    reg _1564;
    wire _4185;
    wire _4184;
    wire _4186;
    wire _4182;
    wire _4179;
    wire _4174;
    wire _4175;
    wire _4176;
    wire _4177;
    wire _4180;
    wire [1:0] _1630;
    wire [1:0] _1629;
    wire _1631;
    wire _4259;
    wire _1544;
    wire _1545;
    wire _4260;
    wire _92;
    reg _1606;
    wire _4181;
    wire _4183;
    wire _4187;
    wire _4171;
    wire _4170;
    wire _4172;
    wire _4188;
    wire _4201;
    wire _4212;
    wire [2:0] _4227;
    wire _4229;
    wire _4230;
    wire _4235;
    wire _4267;
    wire _4263;
    wire _4262;
    wire _4264;
    wire _4265;
    wire _93;
    reg _3948;
    wire _4269;
    wire _94;
    reg _4233;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1504;
    wire [7:0] _1501;
    wire _3930;
    wire _3931;
    wire _4270;
    wire _4271;
    wire _98;
    reg _1496;
    wire _1492;
    wire _1493;
    wire _3929;
    wire _3932;
    wire _4273;
    wire _4275;
    wire _99;
    reg _2938;
    wire _100;
    wire _3900;
    wire _4280;
    wire _4282;
    wire _101;
    reg _4278;
    wire _102;
    wire _4283;
    wire f_pkt_drop1;
    wire _103;
    wire _4285;
    wire f_pkt_drop0;
    wire _104;
    wire _4292;
    wire _4290;
    wire _3884;
    wire _3877;
    wire _3885;
    wire _3822;
    wire _3818;
    wire _3823;
    wire _4287;
    wire _105;
    wire _4288;
    wire _4289;
    wire _4291;
    wire _4293;
    wire _4295;
    wire _4297;
    wire _106;
    reg _2935;
    wire _107;
    wire [7:0] _7914;
    wire _4299;
    wire [7:0] _4300;
    wire [7:0] _4301;
    wire [7:0] _108;
    reg [7:0] _2758;
    wire [7:0] _7913;
    wire [7:0] _7911;
    wire _109;
    wire _110;
    wire _111;
    wire _7908;
    wire _112;
    wire _7907;
    wire _2899;
    wire _2900;
    wire _113;
    wire _4311;
    wire _4310;
    wire _4312;
    wire _4313;
    wire _4315;
    wire _4304;
    wire _4303;
    wire _4305;
    wire _4306;
    wire _114;
    reg _4309;
    wire _4317;
    wire _4319;
    wire _115;
    reg _2973;
    wire [3:0] _4336;
    wire [3:0] _4334;
    wire [3:0] _4337;
    wire _3708;
    wire [2:0] _4325;
    wire _4327;
    wire _4323;
    wire _4324;
    wire _4328;
    wire _4331;
    wire _116;
    reg _3707;
    wire _3709;
    wire _3222;
    wire _3223;
    wire _3224;
    wire _4332;
    wire [3:0] _4338;
    reg [3:0] _4341;
    wire [3:0] _117;
    wire _2967;
    wire _2968;
    wire [4:0] _4345;
    wire [3:0] _4342;
    wire _4344;
    wire [4:0] _4346;
    wire [4:0] _4347;
    wire [4:0] _118;
    reg [4:0] _2960;
    wire [5:0] _2961;
    wire _2962;
    wire _2963;
    wire _2957;
    wire _2964;
    wire [4:0] _4352;
    wire _4351;
    wire [5:0] _4353;
    wire [3:0] _4348;
    wire _4350;
    wire [5:0] _4354;
    wire [5:0] _4355;
    wire [5:0] _119;
    reg [5:0] _2948;
    wire [4:0] _2949;
    wire _2951;
    wire [4:0] _2953;
    wire [5:0] _2954;
    wire _2955;
    wire _2956;
    wire _2965;
    wire _2969;
    wire _2970;
    wire _2974;
    wire _120;
    wire _4360;
    wire _4362;
    wire _4358;
    wire _4364;
    wire _4365;
    wire _4366;
    wire _4356;
    wire _4367;
    wire _4369;
    wire _121;
    reg _2904;
    wire _122;
    wire [1:0] _7837;
    wire [1:0] _7833;
    wire _7824;
    wire [1:0] _7826;
    wire _7823;
    wire [1:0] _7828;
    wire _7822;
    wire [1:0] _7830;
    wire [1:0] _7831;
    wire [7:0] _1483;
    wire _1485;
    wire _1476;
    wire [15:0] _1471;
    wire _1472;
    wire _1473;
    wire _1470;
    wire _1474;
    wire _1477;
    wire [3:0] _1467;
    wire _1469;
    wire _1478;
    wire _1465;
    wire _1461;
    wire _1462;
    wire _1459;
    wire _1463;
    wire _1466;
    wire _1457;
    wire [15:0] _1452;
    wire _1453;
    wire _1450;
    wire _1454;
    wire _1448;
    wire _1455;
    wire _1458;
    wire [1:0] _1447;
    reg _1479;
    wire _1446;
    wire _1480;
    wire [15:0] _1431;
    wire _1433;
    wire [16:0] _1426;
    wire [15:0] _1421;
    wire [15:0] _1419;
    wire [15:0] _1418;
    wire _1416;
    wire _1417;
    wire [15:0] _1420;
    wire [15:0] _1422;
    wire [16:0] _1423;
    wire [16:0] _1424;
    reg [16:0] _1427;
    wire _1428;
    wire _1429;
    wire [15:0] _1411;
    wire _1413;
    wire [13:0] _1403;
    wire [16:0] _1404;
    wire [15:0] _1400;
    wire [15:0] _1398;
    wire [15:0] _1397;
    wire _1395;
    wire _1396;
    wire [15:0] _1399;
    wire [15:0] _1401;
    wire [16:0] _1402;
    wire [16:0] _1405;
    reg [16:0] _1408;
    wire [16:0] _1393;
    wire _1409;
    wire _1410;
    wire _1414;
    wire _1430;
    wire [1:0] _1335;
    reg [15:0] _1390;
    wire _1392;
    wire _1434;
    wire [7:0] _1384;
    wire _1386;
    wire _1387;
    wire _1383;
    wire _1388;
    wire [7:0] _1377;
    wire [7:0] _1375;
    wire [7:0] _1376;
    wire [7:0] _1378;
    wire _1380;
    wire _1381;
    wire _1389;
    wire _1435;
    wire _1445;
    wire _1481;
    wire _1482;
    wire _1486;
    wire f_fire3;
    wire [7:0] _901;
    wire _903;
    wire _889;
    wire _885;
    wire _886;
    wire _883;
    wire _887;
    wire _890;
    wire [3:0] _880;
    wire _882;
    wire _891;
    wire _875;
    wire _871;
    wire _872;
    wire _869;
    wire _873;
    wire _876;
    wire _867;
    wire [15:0] _862;
    wire _863;
    wire _857;
    wire _864;
    wire _855;
    wire _865;
    wire _868;
    wire [1:0] _854;
    reg _892;
    wire _853;
    wire _893;
    wire [15:0] _753;
    wire _755;
    wire [15:0] _743;
    wire [15:0] _741;
    wire [15:0] _740;
    wire _738;
    wire _739;
    wire [15:0] _742;
    wire [15:0] _744;
    wire [16:0] _745;
    wire [16:0] _746;
    reg [16:0] _749;
    wire _750;
    wire _751;
    wire [15:0] _733;
    wire _735;
    wire [16:0] _726;
    wire [15:0] _478;
    wire [15:0] _473;
    wire [15:0] _472;
    wire _470;
    wire _471;
    wire [15:0] _474;
    wire [15:0] _479;
    wire [16:0] _480;
    wire [16:0] _727;
    reg [16:0] _730;
    wire [16:0] _460;
    wire _731;
    wire _732;
    wire _736;
    wire _752;
    wire [1:0] _446;
    reg [15:0] _456;
    wire _458;
    wire _756;
    wire [7:0] _440;
    wire _442;
    wire _443;
    wire _426;
    wire _444;
    wire [7:0] _419;
    wire [7:0] _417;
    wire [7:0] _418;
    wire [7:0] _420;
    wire _422;
    wire _7567;
    wire [127:0] _7568;
    wire [2:0] _7559;
    wire [2:0] _7561;
    wire [2:0] _7555;
    wire _7550;
    wire [2:0] _7552;
    wire [7:0] _2922;
    wire _2924;
    wire _2925;
    wire _2920;
    wire _2921;
    wire f_unexp_now;
    wire _4373;
    wire _4374;
    wire _4376;
    wire _4377;
    wire _4372;
    wire _4370;
    wire _4378;
    wire _123;
    reg _2917;
    wire _2918;
    wire [15:0] _7544;
    wire [15:0] _7540;
    wire [15:0] _7541;
    wire _7537;
    wire _7538;
    wire _7539;
    wire [15:0] _7542;
    wire _7534;
    wire _2666;
    wire _2667;
    wire _2664;
    wire _2668;
    wire _2022;
    wire [5:0] _4427;
    wire [5:0] _124;
    reg [5:0] f_pf_loc;
    wire [5:0] _4419;
    wire [5:0] _4418;
    wire [5:0] _4420;
    wire _4416;
    wire _4415;
    wire _4417;
    wire [5:0] _4421;
    wire [5:0] _4412;
    wire [5:0] _4411;
    wire [5:0] _4413;
    wire _4409;
    wire _4408;
    wire _4410;
    wire [5:0] _4414;
    wire _1439;
    wire _1438;
    wire _1440;
    wire _1441;
    wire _1442;
    wire [3:0] _1436;
    reg _1443;
    wire _1444;
    wire _4406;
    wire _4404;
    wire _4402;
    wire _761;
    wire _760;
    wire _762;
    wire _766;
    wire _767;
    wire [3:0] _758;
    reg _845;
    wire _846;
    wire _4401;
    wire _4403;
    wire _4405;
    wire _4407;
    wire [5:0] _4422;
    wire _4423;
    wire _4424;
    wire _4400;
    wire _4425;
    wire _4395;
    wire _4396;
    wire _4397;
    wire _4390;
    wire _4391;
    wire _4392;
    wire _4385;
    wire _4386;
    wire _4387;
    wire [5:0] _4394;
    wire [5:0] _4389;
    wire [5:0] _4384;
    wire [7:0] _1265;
    wire _1267;
    wire _1258;
    wire _1254;
    wire _1255;
    wire _1252;
    wire _1256;
    wire _1259;
    wire [3:0] _1249;
    wire _1251;
    wire _1260;
    wire _1247;
    wire _1243;
    wire _1244;
    wire _1241;
    wire _1245;
    wire _1248;
    wire _1239;
    wire [15:0] _1234;
    wire _1235;
    wire _1229;
    wire _1236;
    wire _1227;
    wire _1237;
    wire _1240;
    wire [1:0] _1226;
    reg _1261;
    wire _1225;
    wire _1262;
    wire _1218;
    wire _1217;
    wire _1219;
    wire _1220;
    wire _1221;
    wire [3:0] _1215;
    reg _1222;
    wire _1223;
    wire [15:0] _1210;
    wire _1212;
    wire [15:0] _1200;
    wire [15:0] _1198;
    wire [15:0] _1197;
    wire _1195;
    wire _1196;
    wire [15:0] _1199;
    wire [15:0] _1201;
    wire [16:0] _1202;
    wire [16:0] _1203;
    reg [16:0] _1206;
    wire _1207;
    wire _1208;
    wire [15:0] _1190;
    wire _1192;
    wire [16:0] _1183;
    wire [15:0] _1133;
    wire [15:0] _1128;
    wire [15:0] _1127;
    wire _1125;
    wire _1126;
    wire [15:0] _1129;
    wire [15:0] _1134;
    wire [16:0] _1135;
    wire [16:0] _1184;
    reg [16:0] _1187;
    wire [16:0] _1123;
    wire _1188;
    wire _1189;
    wire _1193;
    wire _1209;
    wire [1:0] _1119;
    reg [15:0] _1120;
    wire _1122;
    wire _1213;
    wire [7:0] _1113;
    wire _1115;
    wire _1116;
    wire _1112;
    wire _1117;
    wire [7:0] _1106;
    wire [7:0] _1104;
    wire [7:0] _1105;
    wire [7:0] _1107;
    wire _1109;
    wire _1110;
    wire _1118;
    wire _1214;
    wire _1224;
    wire _1263;
    wire _1264;
    wire _1268;
    wire f_fire2;
    wire [1:0] _1272;
    wire _935;
    wire f_valid3;
    wire [7:0] _925;
    wire f_valid2;
    wire [7:0] _919;
    wire [7:0] _913;
    wire [7:0] _907;
    wire [7:0] _908;
    wire [7:0] _914;
    wire [7:0] _920;
    wire [7:0] f_relevant;
    wire [7:0] _927;
    wire _929;
    wire _930;
    wire f_amb_now;
    wire _932;
    wire _936;
    wire [7:0] _899;
    wire [7:0] _4432;
    wire [7:0] _4433;
    wire _4429;
    wire [7:0] _4431;
    wire _4428;
    wire [7:0] _4434;
    wire [7:0] _4436;
    wire [7:0] _125;
    reg [7:0] _898;
    wire [7:0] f_multi_eff;
    wire [7:0] _1099;
    wire _1101;
    wire _1092;
    wire _1088;
    wire _1089;
    wire _1086;
    wire _1090;
    wire _1093;
    wire [15:0] _878;
    wire _4441;
    wire _4440;
    wire _4442;
    wire _4439;
    wire _4443;
    wire _4438;
    wire _4444;
    wire [14:0] _4437;
    wire [15:0] _4445;
    wire [15:0] _126;
    reg [15:0] _879;
    wire [3:0] _1083;
    wire _1085;
    wire _1094;
    wire _1081;
    wire _1077;
    wire _1078;
    wire _1075;
    wire _1079;
    wire _1082;
    wire _1073;
    wire [15:0] _1068;
    wire _1069;
    wire _1063;
    wire _1070;
    wire _1061;
    wire _1071;
    wire _1074;
    wire [1:0] _1060;
    reg _1095;
    wire [1:0] _4446;
    wire [1:0] _4447;
    wire [1:0] _127;
    reg [1:0] _850;
    wire _852;
    wire _1059;
    wire _1096;
    wire _4451;
    wire _4449;
    wire _4452;
    wire _4454;
    wire _4456;
    wire _128;
    reg _844;
    wire [7:0] _4960;
    wire _4961;
    wire [7:0] _4926;
    wire [7:0] _4927;
    wire [15:0] _4928;
    wire [15:0] _4922;
    wire [14:0] _4920;
    wire [15:0] _4921;
    wire [15:0] _4923;
    wire [14:0] _4917;
    wire [15:0] _4918;
    wire [14:0] _4910;
    wire [15:0] _4911;
    wire [15:0] _4913;
    wire [14:0] _4907;
    wire [15:0] _4908;
    wire [14:0] _4900;
    wire [15:0] _4901;
    wire [15:0] _4903;
    wire [14:0] _4897;
    wire [15:0] _4898;
    wire [14:0] _4890;
    wire [15:0] _4891;
    wire [15:0] _4893;
    wire [14:0] _4887;
    wire [15:0] _4888;
    wire [14:0] _4880;
    wire [15:0] _4881;
    wire [15:0] _4883;
    wire [14:0] _4877;
    wire [15:0] _4878;
    wire [14:0] _4870;
    wire [15:0] _4871;
    wire [15:0] _4873;
    wire [14:0] _4867;
    wire [15:0] _4868;
    wire [14:0] _4860;
    wire [15:0] _4861;
    wire [15:0] _4863;
    wire [14:0] _4857;
    wire [15:0] _4858;
    wire [14:0] _4850;
    wire [15:0] _4851;
    wire [15:0] _4853;
    wire [14:0] _4847;
    wire [15:0] _4848;
    wire [15:0] _4843;
    wire [15:0] _4844;
    wire _4845;
    wire [15:0] _4854;
    wire _4855;
    wire [15:0] _4864;
    wire _4865;
    wire [15:0] _4874;
    wire _4875;
    wire [15:0] _4884;
    wire _4885;
    wire [15:0] _4894;
    wire _4895;
    wire [15:0] _4904;
    wire _4905;
    wire [15:0] _4914;
    wire _4915;
    wire [15:0] _4924;
    wire [7:0] _4838;
    wire [6:0] _4835;
    wire [7:0] _4837;
    wire [7:0] _4839;
    wire [6:0] _4832;
    wire [7:0] _4834;
    wire [6:0] _4825;
    wire [7:0] _4827;
    wire [7:0] _4829;
    wire [6:0] _4822;
    wire [7:0] _4824;
    wire [6:0] _4815;
    wire [7:0] _4817;
    wire [7:0] _4819;
    wire [6:0] _4812;
    wire [7:0] _4814;
    wire [6:0] _4805;
    wire [7:0] _4807;
    wire [7:0] _4809;
    wire [6:0] _4802;
    wire [7:0] _4804;
    wire [6:0] _4795;
    wire [7:0] _4797;
    wire [7:0] _4799;
    wire [6:0] _4792;
    wire [7:0] _4794;
    wire [6:0] _4785;
    wire [7:0] _4787;
    wire [7:0] _4789;
    wire [6:0] _4782;
    wire [7:0] _4784;
    wire [6:0] _4775;
    wire [7:0] _4777;
    wire [7:0] _4779;
    wire [6:0] _4772;
    wire [7:0] _4774;
    wire [6:0] _4765;
    wire [7:0] _4767;
    wire [7:0] _4769;
    wire [6:0] _4762;
    wire [7:0] _4764;
    reg [7:0] _4758;
    wire _4478;
    wire [7:0] _4759;
    wire [7:0] _4477;
    wire [7:0] _4760;
    wire _4761;
    wire [7:0] _4770;
    wire _4771;
    wire [7:0] _4780;
    wire _4781;
    wire [7:0] _4790;
    wire _4791;
    wire [7:0] _4800;
    wire _4801;
    wire [7:0] _4810;
    wire _4811;
    wire [7:0] _4820;
    wire _4821;
    wire [7:0] _4830;
    wire _4831;
    wire [7:0] _4840;
    wire [15:0] _4841;
    wire _4471;
    wire [15:0] _4474;
    wire _4932;
    wire [15:0] _4934;
    wire [15:0] _4930;
    wire [15:0] _4935;
    wire [15:0] _129;
    reg [15:0] _3771;
    wire _4951;
    wire _4947;
    wire _4945;
    wire _4946;
    wire _4948;
    wire _4943;
    wire _4949;
    wire _4953;
    wire _4955;
    wire _130;
    reg _4469;
    wire [15:0] _4475;
    reg [15:0] _4929;
    wire _4959;
    wire _4957;
    wire _4962;
    wire _4462;
    reg _4465;
    wire _4461;
    wire _4466;
    wire _4963;
    wire [1:0] _4457;
    wire _4459;
    wire _4460;
    wire _4965;
    wire _131;
    reg _840;
    wire [15:0] _4980;
    wire [15:0] _4988;
    wire _4990;
    wire _4967;
    wire _4991;
    wire _4993;
    wire _4994;
    wire _4995;
    wire _4996;
    wire _4998;
    wire _5000;
    wire _132;
    reg _837;
    wire [2:0] _5004;
    wire [3:0] _5001;
    wire _5003;
    wire [2:0] _5005;
    wire [2:0] _5006;
    wire [2:0] _133;
    reg [2:0] _830;
    wire [1:0] _831;
    wire _833;
    wire _834;
    wire _841;
    wire _5014;
    wire _5015;
    wire [4:0] _5010;
    wire _5012;
    wire _5007;
    wire _5009;
    wire _5013;
    wire _5016;
    wire [7:0] _5017;
    wire [7:0] _5018;
    wire [7:0] _134;
    reg [7:0] _4986;
    wire _5026;
    wire _5027;
    wire [4:0] _5022;
    wire _5024;
    wire _5019;
    wire _5021;
    wire _5025;
    wire _5028;
    wire [7:0] _5029;
    wire [7:0] _5030;
    wire [7:0] _135;
    reg [7:0] _4983;
    wire [15:0] _4987;
    wire _5038;
    wire _5039;
    wire [4:0] _5034;
    wire _5036;
    wire _5031;
    wire _5033;
    wire _5037;
    wire _5040;
    wire [7:0] _5041;
    wire [7:0] _5042;
    wire [7:0] _136;
    reg [7:0] _4978;
    wire _5050;
    wire _5051;
    wire [4:0] _5046;
    wire _5048;
    wire _5043;
    wire _5045;
    wire _5049;
    wire _5052;
    wire [7:0] _5053;
    wire [7:0] _5054;
    wire [7:0] _137;
    reg [7:0] _4975;
    wire [15:0] _4979;
    wire [15:0] _5093;
    wire [15:0] _5094;
    wire [15:0] _5095;
    wire _5097;
    wire _5068;
    wire _5069;
    wire _5071;
    wire _5072;
    wire _5073;
    wire _5074;
    wire _5076;
    wire _138;
    reg g_crc_bad;
    wire _5070;
    wire _5087;
    wire [5:0] _5085;
    wire _5086;
    wire _5088;
    wire _5089;
    wire _5090;
    wire _5091;
    wire _5092;
    wire _5080;
    wire _5078;
    wire _5077;
    wire _5079;
    wire _5081;
    wire _139;
    reg g_resid_chk;
    wire _5098;
    wire _5100;
    wire _5102;
    wire _140;
    reg _827;
    wire _5106;
    wire _5104;
    wire _5107;
    wire _5109;
    wire _5111;
    wire _141;
    reg _819;
    wire [15:0] _5126;
    wire [15:0] _5134;
    wire _5136;
    wire _5113;
    wire _5137;
    wire _5139;
    wire _5140;
    wire _5141;
    wire _5142;
    wire _5144;
    wire _5146;
    wire _142;
    reg _816;
    wire _5154;
    wire _5155;
    wire [4:0] _5150;
    wire _5152;
    wire _5147;
    wire _5149;
    wire _5153;
    wire _5156;
    wire [7:0] _5157;
    wire [7:0] _5158;
    wire [7:0] _143;
    reg [7:0] _5132;
    wire _5166;
    wire _5167;
    wire [4:0] _5162;
    wire _5164;
    wire _5159;
    wire _5161;
    wire _5165;
    wire _5168;
    wire [7:0] _5169;
    wire [7:0] _5170;
    wire [7:0] _144;
    reg [7:0] _5129;
    wire [15:0] _5133;
    wire _5178;
    wire _5179;
    wire [4:0] _5174;
    wire _5176;
    wire _5171;
    wire _5173;
    wire _5177;
    wire _5180;
    wire [7:0] _5181;
    wire [7:0] _5182;
    wire [7:0] _145;
    reg [7:0] _5124;
    wire _5190;
    wire _5191;
    wire [4:0] _5186;
    wire _5188;
    wire _5183;
    wire _5185;
    wire _5189;
    wire _5192;
    wire [7:0] _5193;
    wire [7:0] _5194;
    wire [7:0] _146;
    reg [7:0] _5121;
    wire [15:0] _5125;
    wire [15:0] _5233;
    wire [15:0] _5234;
    wire [15:0] _5235;
    wire _5237;
    wire _5208;
    wire _5209;
    wire _5211;
    wire _5212;
    wire _5213;
    wire _5214;
    wire _5216;
    wire _147;
    reg g_crc_bad_0;
    wire _5210;
    wire _5227;
    wire _5226;
    wire _5228;
    wire _5229;
    wire _5230;
    wire _5231;
    wire _5232;
    wire _5220;
    wire _5218;
    wire _5217;
    wire _5219;
    wire _5221;
    wire _148;
    reg g_resid_chk_0;
    wire _5238;
    wire _5240;
    wire _5242;
    wire _149;
    reg _813;
    wire _5244;
    wire [7:0] _5245;
    wire [7:0] _5246;
    wire [7:0] _150;
    reg [7:0] _803;
    wire [6:0] _804;
    wire [6:0] _800;
    wire _805;
    wire _798;
    wire _796;
    wire _794;
    wire _792;
    wire _790;
    wire _788;
    wire _786;
    wire _785;
    wire _787;
    wire _789;
    wire _791;
    wire _793;
    wire _795;
    wire _797;
    wire f_flag6;
    wire [5:0] _783;
    wire [5:0] _5285;
    wire [5:0] _5283;
    wire [5:0] _5286;
    wire [5:0] _5279;
    wire [5:0] _5280;
    wire _5275;
    wire _5268;
    wire _5269;
    wire _5257;
    wire _5256;
    wire _5258;
    wire _5251;
    wire _5252;
    wire _5259;
    wire _5248;
    wire _5247;
    wire _5249;
    wire _5250;
    wire _5261;
    wire _151;
    reg _5255;
    wire _5270;
    wire _5267;
    wire _5271;
    wire _5264;
    wire _5265;
    wire _4938;
    wire _4936;
    wire _4937;
    wire _4939;
    reg _4942;
    wire _5262;
    wire _5263;
    wire _5266;
    wire _5272;
    wire _152;
    wire _5276;
    wire _5274;
    wire _5277;
    wire [5:0] _5288;
    reg [5:0] _5291;
    wire [5:0] f_rx_rc;
    wire _3022;
    wire _3023;
    wire _5293;
    wire _4320;
    wire _4321;
    wire _5294;
    wire _5297;
    wire _154;
    reg _3020;
    wire _3024;
    wire _3004;
    wire _3002;
    wire _5304;
    wire _5300;
    wire _5298;
    wire _5299;
    wire _5301;
    wire _5305;
    wire f_rx_push;
    wire _3003;
    wire _3005;
    wire _5281;
    wire [5:0] _5287;
    wire [5:0] _5306;
    reg [5:0] _5309;
    wire [5:0] f_rx_used;
    wire _784;
    wire _780;
    wire [6:0] _5329;
    wire [7:0] _5330;
    wire [3:0] _5325;
    wire [7:0] _5326;
    wire [5:0] _5322;
    wire [7:0] _5323;
    wire [6:0] _5319;
    wire [7:0] _5320;
    wire [1:0] _2730;
    wire _2723;
    wire [1:0] _2731;
    reg [7:0] _5328;
    wire [7:0] _5331;
    wire _5317;
    wire _5316;
    wire _5315;
    wire _5314;
    wire _5313;
    wire _5312;
    wire _5311;
    wire _5310;
    wire [7:0] _5318;
    wire [7:0] _4755;
    reg [7:0] _5332;
    wire [7:0] _5333;
    wire [7:0] _157;
    reg [7:0] f_tx_sr;
    wire _776;
    wire [7:0] _5335;
    wire _5338;
    wire [7:0] _5339;
    wire [7:0] _5340;
    wire [7:0] _158;
    reg [7:0] _5336;
    wire [7:0] _5361;
    wire _5345;
    wire [7:0] _5346;
    wire [7:0] _5347;
    wire [7:0] _159;
    reg [7:0] _5343;
    wire _5359;
    wire [7:0] _5362;
    wire [7:0] _5358;
    wire [1:0] _5354;
    wire [1:0] _5353;
    wire [1:0] _5355;
    wire [1:0] _5351;
    wire [1:0] _5350;
    wire [1:0] _5349;
    wire [1:0] _5348;
    reg [1:0] _5352;
    wire [1:0] _5356;
    reg [7:0] _5363;
    wire [7:0] _5364;
    wire [7:0] _160;
    reg [7:0] _770;
    wire _772;
    wire f_tx_head_mark;
    wire _5371;
    wire _5373;
    wire _5368;
    wire _5366;
    wire _5369;
    wire _5370;
    wire _5374;
    wire _161;
    reg f_tx_last;
    wire _1052;
    wire _1051;
    wire _1053;
    wire _1054;
    wire _1055;
    wire [3:0] _1049;
    reg _1056;
    wire _1057;
    wire [15:0] _1044;
    wire _1046;
    wire [15:0] _1034;
    wire [15:0] _1032;
    wire [15:0] _1031;
    wire _1029;
    wire _1030;
    wire [15:0] _1033;
    wire [15:0] _1035;
    wire [16:0] _1036;
    wire [16:0] _1037;
    reg [16:0] _1040;
    wire _1041;
    wire _1042;
    wire [15:0] _1024;
    wire _1026;
    wire [16:0] _1017;
    wire [15:0] _967;
    wire [15:0] _962;
    wire [15:0] _961;
    wire _959;
    wire _960;
    wire [15:0] _963;
    wire [15:0] _968;
    wire [16:0] _969;
    wire [16:0] _1018;
    reg [16:0] _1021;
    wire [16:0] _957;
    wire _1022;
    wire _1023;
    wire _1027;
    wire _1043;
    wire [15:0] _5397;
    wire [15:0] _5391;
    wire _5387;
    wire _5388;
    wire _5389;
    wire [15:0] _5392;
    wire _5384;
    wire _5385;
    wire [15:0] _5398;
    wire [15:0] _5400;
    wire [15:0] _162;
    reg [15:0] _455;
    wire _1321;
    wire [2:0] _1323;
    wire _1318;
    wire [2:0] _1320;
    wire _1324;
    wire [2:0] _1325;
    wire _1313;
    wire [2:0] _1315;
    wire _1310;
    wire [2:0] _1312;
    wire _1316;
    wire [2:0] _1317;
    wire _1326;
    wire [2:0] _1327;
    wire _1303;
    wire [2:0] _1305;
    wire _1300;
    wire [2:0] _1302;
    wire _1306;
    wire [2:0] _1307;
    wire _1295;
    wire [2:0] _1297;
    wire [1:0] _5401;
    wire _5403;
    wire _5404;
    wire [127:0] _5405;
    wire [127:0] _163;
    reg [127:0] f_shadow3;
    wire [127:0] _1289;
    wire [7:0] _1290;
    wire [7:0] _1281;
    wire [7:0] _1280;
    wire _1278;
    wire _1279;
    wire [7:0] _1282;
    wire [7:0] _1291;
    wire _1292;
    wire [2:0] _1294;
    wire _1298;
    wire [2:0] _1299;
    wire _1308;
    wire [2:0] _1309;
    wire _1328;
    wire [2:0] _1329;
    reg [2:0] f_adjage3;
    wire _1174;
    wire [2:0] _1176;
    wire _1171;
    wire [2:0] _1173;
    wire _1177;
    wire [2:0] _1178;
    wire _1166;
    wire [2:0] _1168;
    wire _1163;
    wire [2:0] _1165;
    wire _1169;
    wire [2:0] _1170;
    wire _1179;
    wire [2:0] _1180;
    wire _1156;
    wire [2:0] _1158;
    wire _1153;
    wire [2:0] _1155;
    wire _1159;
    wire [2:0] _1160;
    wire _1148;
    wire [2:0] _1150;
    wire [7:0] _1143;
    wire [7:0] _1141;
    wire [1:0] _5406;
    wire _5408;
    wire _5409;
    wire [127:0] _5410;
    wire [127:0] _164;
    reg [127:0] f_shadow2;
    wire _5413;
    wire [127:0] _5414;
    wire [127:0] _5415;
    wire _5411;
    wire [127:0] _5416;
    wire [127:0] _165;
    reg [127:0] _401;
    wire [7:0] _1140;
    wire _1138;
    wire _1139;
    wire [7:0] _1142;
    wire [7:0] _1144;
    wire _1145;
    wire [2:0] _1147;
    wire _1151;
    wire [2:0] _1152;
    wire _1161;
    wire [2:0] _1162;
    wire _1181;
    wire [2:0] _1182;
    reg [2:0] f_adjage2;
    wire _1008;
    wire [2:0] _1010;
    wire _1005;
    wire [2:0] _1007;
    wire _1011;
    wire [2:0] _1012;
    wire _1000;
    wire [2:0] _1002;
    wire _997;
    wire [2:0] _999;
    wire _1003;
    wire [2:0] _1004;
    wire _1013;
    wire [2:0] _1014;
    wire _990;
    wire [2:0] _992;
    wire _987;
    wire [2:0] _989;
    wire _993;
    wire [2:0] _994;
    wire _982;
    wire [2:0] _984;
    wire [7:0] _977;
    wire [7:0] _975;
    wire [1:0] _5417;
    wire _5419;
    wire _5420;
    wire [127:0] _5421;
    wire [127:0] _166;
    reg [127:0] f_shadow1;
    wire _5424;
    wire [127:0] _5425;
    wire [127:0] _5426;
    wire _5422;
    wire [127:0] _5427;
    wire [127:0] _167;
    reg [127:0] _404;
    wire [7:0] _974;
    wire _972;
    wire _973;
    wire [7:0] _976;
    wire [7:0] _978;
    wire _979;
    wire [2:0] _981;
    wire _985;
    wire [2:0] _986;
    wire _995;
    wire [2:0] _996;
    wire _1015;
    wire [2:0] _1016;
    reg [2:0] f_adjage1;
    wire [2:0] _716;
    wire [2:0] _713;
    wire _5429;
    wire [2:0] _5431;
    wire _5428;
    wire [2:0] _5432;
    wire [2:0] _168;
    reg [2:0] f_tage0;
    wire _708;
    wire _709;
    wire _703;
    wire _710;
    wire _711;
    wire [2:0] _714;
    wire _700;
    wire _701;
    wire _699;
    wire _702;
    wire [2:0] _717;
    wire _696;
    wire _697;
    wire [2:0] _718;
    wire _694;
    wire [2:0] _719;
    wire [2:0] _690;
    wire [2:0] _687;
    wire _5434;
    wire [2:0] _5436;
    wire _5433;
    wire [2:0] _5437;
    wire [2:0] _169;
    reg [2:0] f_tage1;
    wire _682;
    wire _683;
    wire _677;
    wire _684;
    wire _685;
    wire [2:0] _688;
    wire _674;
    wire _675;
    wire _673;
    wire _676;
    wire [2:0] _691;
    wire _670;
    wire _671;
    wire [2:0] _692;
    wire _668;
    wire [2:0] _693;
    wire _720;
    wire [2:0] _721;
    wire [2:0] _662;
    wire [2:0] _659;
    wire _5439;
    wire [2:0] _5441;
    wire _5438;
    wire [2:0] _5442;
    wire [2:0] _170;
    reg [2:0] f_tage2;
    wire _654;
    wire _655;
    wire _649;
    wire _656;
    wire _657;
    wire [2:0] _660;
    wire _646;
    wire _647;
    wire _645;
    wire _648;
    wire [2:0] _663;
    wire _642;
    wire _643;
    wire [2:0] _664;
    wire _640;
    wire [2:0] _665;
    wire [2:0] _636;
    wire [2:0] _633;
    wire _5444;
    wire [2:0] _5446;
    wire _5443;
    wire [2:0] _5447;
    wire [2:0] _171;
    reg [2:0] f_tage3;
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
    wire _617;
    wire [2:0] _638;
    wire _614;
    wire [2:0] _639;
    wire _666;
    wire [2:0] _667;
    wire _722;
    wire [2:0] _723;
    wire [2:0] _606;
    wire [2:0] _603;
    wire _5449;
    wire [2:0] _5451;
    wire _5448;
    wire [2:0] _5452;
    wire [2:0] _172;
    reg [2:0] f_tage4;
    wire _598;
    wire _599;
    wire _593;
    wire _600;
    wire _601;
    wire [2:0] _604;
    wire _590;
    wire _591;
    wire _589;
    wire _592;
    wire [2:0] _607;
    wire _586;
    wire _587;
    wire [2:0] _608;
    wire _584;
    wire [2:0] _609;
    wire [2:0] _580;
    wire [2:0] _577;
    wire _5454;
    wire [2:0] _5456;
    wire _5453;
    wire [2:0] _5457;
    wire [2:0] _173;
    reg [2:0] f_tage5;
    wire _572;
    wire _573;
    wire _567;
    wire _574;
    wire _575;
    wire [2:0] _578;
    wire _564;
    wire _565;
    wire _563;
    wire _566;
    wire [2:0] _581;
    wire _560;
    wire _561;
    wire [2:0] _582;
    wire _558;
    wire [2:0] _583;
    wire _610;
    wire [2:0] _611;
    wire [2:0] _552;
    wire [2:0] _549;
    wire _5459;
    wire [2:0] _5461;
    wire _5458;
    wire [2:0] _5462;
    wire [2:0] _174;
    reg [2:0] f_tage6;
    wire _544;
    wire _545;
    wire _539;
    wire _546;
    wire _547;
    wire [2:0] _550;
    wire _536;
    wire _537;
    wire _535;
    wire _538;
    wire [2:0] _553;
    wire _532;
    wire _533;
    wire [2:0] _554;
    wire _530;
    wire [2:0] _555;
    wire [2:0] _526;
    wire [2:0] _523;
    wire _5464;
    wire [2:0] _5466;
    wire _5463;
    wire [2:0] _5467;
    wire [2:0] _175;
    reg [2:0] f_tage7;
    wire _504;
    wire _505;
    wire _499;
    wire _506;
    wire _521;
    wire [2:0] _524;
    wire _496;
    wire _497;
    wire _495;
    wire _498;
    wire [2:0] _527;
    wire _492;
    wire _493;
    wire [2:0] _528;
    wire [7:0] _488;
    wire [7:0] _486;
    wire [63:0] _5474;
    wire [63:0] _5473;
    wire [63:0] _5475;
    wire [63:0] _5472;
    wire [127:0] _5476;
    wire _5470;
    wire [127:0] _5471;
    wire [127:0] _5477;
    wire _5468;
    wire [127:0] _5478;
    wire [127:0] _176;
    reg [127:0] _407;
    wire [7:0] _485;
    wire _483;
    wire _484;
    wire [7:0] _487;
    wire [7:0] _489;
    wire _490;
    wire [2:0] _529;
    wire _556;
    wire [2:0] _557;
    wire _612;
    wire [2:0] _613;
    wire _724;
    wire [2:0] _725;
    reg [2:0] f_adjage0;
    reg [2:0] _5394;
    wire [2:0] _5396;
    wire [15:0] _7473;
    wire [15:0] _7470;
    wire _7466;
    wire _7467;
    wire [8:0] _518;
    wire _519;
    wire [5:0] _516;
    wire [5:0] _515;
    wire _517;
    wire [8:0] _510;
    wire [8:0] _5479;
    wire [8:0] _5480;
    wire [8:0] _5482;
    wire [8:0] _177;
    reg [8:0] _511;
    wire [2:0] _512;
    wire _514;
    wire [1:0] _508;
    reg f_tick;
    wire _7468;
    wire [15:0] _7471;
    wire [2:0] _5488;
    wire [2:0] _5489;
    wire [2:0] _5491;
    wire [2:0] _5492;
    wire [2:0] _178;
    reg [2:0] f_pf_got;
    wire [1:0] _7458;
    wire _7460;
    wire _7447;
    wire _2601;
    wire _2602;
    wire _2596;
    wire _2593;
    wire _2594;
    wire _2590;
    wire _2591;
    wire _7443;
    wire _7441;
    wire _2544;
    wire _2539;
    wire _5502;
    wire _5504;
    wire _179;
    reg _2532;
    wire _2528;
    wire _2534;
    wire _7418;
    wire _7419;
    wire _7420;
    wire [1:0] _7423;
    wire _7411;
    wire _7412;
    wire _7413;
    wire _7414;
    wire [1:0] _7416;
    wire [2:0] _7397;
    wire [2:0] _7394;
    wire _7390;
    wire _7388;
    wire _7389;
    wire _7391;
    wire [2:0] _7395;
    wire _7386;
    wire [2:0] _7398;
    wire _7399;
    wire [2:0] _7380;
    wire _7376;
    wire _7374;
    wire _7375;
    wire _7377;
    wire [2:0] _7381;
    wire _7372;
    wire [2:0] _7383;
    wire _7384;
    wire _7400;
    wire _7401;
    wire _7402;
    wire _7368;
    wire _7366;
    wire _7369;
    wire [15:0] _7361;
    wire _7362;
    wire _7359;
    wire _7363;
    wire _7357;
    wire _7358;
    wire _7364;
    wire _7370;
    wire _7403;
    wire [1:0] _7405;
    wire [1:0] _7407;
    wire [1:0] _7353;
    wire _7347;
    wire [1:0] _7349;
    wire [1:0] _7351;
    wire [1:0] _7354;
    wire _5536;
    wire _5537;
    wire _180;
    reg _5507;
    wire _5549;
    wire _5547;
    wire _5548;
    reg _5550;
    wire _5551;
    wire _5552;
    wire _5544;
    wire _5541;
    wire _5538;
    wire _5539;
    wire _5542;
    wire _5543;
    wire _5545;
    wire _5553;
    wire _5555;
    wire _5557;
    wire _5559;
    wire _5561;
    wire _181;
    reg f_lane1_out;
    wire _4098;
    wire _4099;
    wire _4094;
    wire _4095;
    wire _4091;
    wire _4089;
    wire _4087;
    wire _4088;
    wire _4090;
    wire _4092;
    wire _4096;
    wire _4097;
    wire _4100;
    wire [1:0] _7356;
    wire _1861;
    wire _1858;
    wire [13:0] _1849;
    wire [15:0] _1850;
    wire [14:0] _1846;
    wire [15:0] _1847;
    wire [15:0] _1851;
    wire [14:0] _1843;
    wire [15:0] _1844;
    wire _1841;
    wire [15:0] _1852;
    reg [15:0] _1855;
    wire _1856;
    wire _1840;
    wire _1857;
    wire _1832;
    wire [17:0] _1809;
    wire [18:0] _1805;
    wire [18:0] _1803;
    reg [18:0] _1806;
    wire _1807;
    wire _1808;
    wire [18:0] _1810;
    wire [17:0] _1801;
    wire _1799;
    wire _1800;
    wire [18:0] _1802;
    wire _1811;
    wire [17:0] _1796;
    wire _1791;
    wire _1790;
    wire _1792;
    wire [16:0] _1786;
    wire _1779;
    wire [1:0] _1780;
    wire [3:0] _1781;
    wire [7:0] _1782;
    wire [15:0] _1783;
    wire [16:0] _1784;
    wire [16:0] _1777;
    wire [16:0] _1785;
    wire _1770;
    wire _7291;
    wire _7288;
    wire _7289;
    wire _7290;
    wire _1835;
    wire _1836;
    wire [15:0] _1776;
    wire [15:0] _7274;
    wire [15:0] _7275;
    wire [15:0] _7276;
    wire [15:0] _7278;
    wire [15:0] _7280;
    wire _5608;
    wire [16:0] _5600;
    reg [16:0] _5603;
    wire [16:0] _5595;
    wire [16:0] _5594;
    wire [16:0] _5596;
    reg [16:0] _5599;
    wire _5572;
    wire _5573;
    wire [4:0] _5568;
    wire _5570;
    wire _5565;
    wire _5567;
    wire _5571;
    wire _5574;
    wire [7:0] _5575;
    wire [7:0] _5576;
    wire [7:0] _182;
    reg [7:0] _5564;
    wire [8:0] _5612;
    wire [7:0] _5614;
    wire [7:0] _5615;
    wire [7:0] _5616;
    wire [7:0] _5618;
    wire [7:0] _183;
    reg [7:0] _5585;
    wire [8:0] _5611;
    wire [8:0] _5613;
    wire _5619;
    wire _5620;
    wire _5621;
    wire _5623;
    wire _184;
    reg g_extra;
    wire [16:0] _5604;
    wire [16:0] _5590;
    wire _5605;
    wire _5588;
    wire _5587;
    wire _5589;
    wire _5606;
    wire _5609;
    wire _5586;
    wire _5610;
    wire [15:0] _7282;
    wire _5581;
    wire _7259;
    wire _7252;
    wire _3990;
    wire _3983;
    wire [2:0] _1897;
    wire [2:0] _7229;
    wire [2:0] _7230;
    wire [2:0] _7225;
    wire _7221;
    wire _7219;
    wire _7220;
    wire _7222;
    wire [2:0] _7226;
    wire _7217;
    wire [2:0] _7231;
    wire [2:0] _7232;
    wire [2:0] _7211;
    wire [2:0] _7212;
    wire [2:0] _7207;
    wire _7203;
    wire _7201;
    wire _7202;
    wire _7204;
    wire [2:0] _7208;
    wire _7199;
    wire [2:0] _7213;
    wire [7:0] _5643;
    wire [7:0] _5644;
    wire [7:0] _185;
    reg [7:0] g_lim;
    wire [15:0] _1919;
    wire _5652;
    wire _5653;
    wire [4:0] _5648;
    wire _5650;
    wire _5645;
    wire _5647;
    wire _5651;
    wire _5654;
    wire [7:0] _5655;
    wire [7:0] _5656;
    wire [7:0] _186;
    reg [7:0] _1913;
    wire _5664;
    wire _5665;
    wire [4:0] _5660;
    wire _5662;
    wire _5657;
    wire _5659;
    wire _5663;
    wire _5666;
    wire [7:0] _5667;
    wire [7:0] _5668;
    wire [7:0] _187;
    reg [7:0] _1910;
    wire [15:0] _1914;
    wire [14:0] _4971;
    wire [15:0] _4972;
    wire [15:0] _5669;
    wire [15:0] _5670;
    wire [15:0] _5671;
    wire [15:0] _5673;
    wire [15:0] _188;
    reg [15:0] g_sr;
    wire [3:0] _5635;
    wire _5681;
    wire _5682;
    wire [4:0] _5677;
    wire _5679;
    wire _5674;
    wire _5676;
    wire _5680;
    wire _5683;
    wire [7:0] _5684;
    wire [7:0] _5685;
    wire [7:0] _189;
    reg [7:0] _5633;
    wire [3:0] _5634;
    wire _5636;
    wire [3:0] _5637;
    wire [7:0] _5639;
    wire [7:0] _5629;
    wire [7:0] _5640;
    wire [15:0] _5641;
    wire _5642;
    wire _5711;
    wire [5:0] _5693;
    wire _5698;
    wire [9:0] _5689;
    wire _5691;
    wire _5687;
    wire _5686;
    wire _5688;
    wire _5692;
    wire _5699;
    wire _5701;
    wire _5702;
    wire _5703;
    wire _5704;
    wire _5705;
    wire _5707;
    wire _5709;
    wire _190;
    reg g_len_cap;
    wire _5712;
    wire _5714;
    wire _191;
    reg g_len_known;
    wire [15:0] _1920;
    wire [15:0] _7191;
    wire [15:0] _7192;
    wire [15:0] _7193;
    wire _7166;
    wire _5532;
    wire _5531;
    wire _5530;
    wire _5529;
    wire _5528;
    wire _5527;
    wire _5526;
    wire _5522;
    wire _5521;
    wire _5520;
    wire _5519;
    wire _5518;
    wire _5517;
    wire _5516;
    wire [7:0] _5718;
    wire [7:0] _192;
    reg [7:0] _5717;
    wire [7:0] _193;
    wire _5509;
    wire _5510;
    wire [7:0] _5511;
    wire _194;
    wire _3988;
    wire [5:0] _6905;
    wire [5:0] _6903;
    wire [5:0] _6906;
    wire _3781;
    wire _4557;
    wire _4554;
    wire _5724;
    wire _195;
    reg _4208;
    wire _4555;
    wire _3776;
    wire _3777;
    wire _2382;
    wire [2:0] _2376;
    wire _2371;
    wire g_tx_bit;
    wire _2372;
    wire _2373;
    wire _2374;
    wire [2:0] _2377;
    wire _2379;
    wire _2380;
    wire _2341;
    wire _2381;
    wire _2383;
    reg _2386;
    wire _2334;
    wire [5:0] _2321;
    wire _2326;
    wire _2327;
    wire [9:0] _2317;
    wire _2319;
    wire _2320;
    wire _2328;
    wire _6888;
    wire _6889;
    wire _6890;
    wire [1:0] _6893;
    wire _6881;
    wire _6882;
    wire _6883;
    wire _6884;
    wire [1:0] _6886;
    wire [2:0] _6867;
    wire [2:0] _6864;
    wire _6860;
    wire _6858;
    wire _6859;
    wire _6861;
    wire [2:0] _6865;
    wire _6856;
    wire [2:0] _6868;
    wire _6869;
    wire [2:0] _6850;
    wire _6846;
    wire _6844;
    wire _6845;
    wire _6847;
    wire [2:0] _6851;
    wire _6842;
    wire [2:0] _6853;
    wire _6854;
    wire _6870;
    wire _6871;
    wire _6872;
    wire _6838;
    wire _6836;
    wire _6839;
    wire [15:0] _6831;
    wire _6832;
    wire _6829;
    wire _6833;
    wire _6827;
    wire _6828;
    wire _6834;
    wire _6840;
    wire _6873;
    wire [1:0] _6875;
    wire [1:0] _6877;
    wire [1:0] _6823;
    wire _6817;
    wire [1:0] _6819;
    wire [1:0] _6821;
    wire [1:0] _6824;
    wire _5756;
    wire _5757;
    wire _196;
    reg _5727;
    wire _5769;
    wire _5767;
    wire _5768;
    reg _5770;
    wire _5771;
    wire _5772;
    wire _5764;
    wire _5761;
    wire _5758;
    wire _5759;
    wire _5762;
    wire _5763;
    wire _5765;
    wire _5773;
    wire _5775;
    wire _5777;
    wire _5779;
    wire _5781;
    wire _197;
    reg f_lane0_out;
    wire _4041;
    wire _4042;
    wire _2255;
    wire _2252;
    wire [13:0] _2243;
    wire [15:0] _2244;
    wire [14:0] _2240;
    wire [15:0] _2241;
    wire [15:0] _2245;
    wire [14:0] _2237;
    wire [15:0] _2238;
    wire _2235;
    wire [15:0] _2246;
    reg [15:0] _2249;
    wire _2250;
    wire _2234;
    wire _2251;
    wire _2226;
    wire [17:0] _2203;
    wire [18:0] _2197;
    reg [18:0] _2200;
    wire _2201;
    wire _2202;
    wire [18:0] _2204;
    wire [17:0] _2195;
    wire _2193;
    wire _2194;
    wire [18:0] _2196;
    wire _2205;
    wire [17:0] _2190;
    wire _2185;
    wire _2184;
    wire _2186;
    wire [16:0] _2180;
    wire _2173;
    wire [1:0] _2174;
    wire [3:0] _2175;
    wire [7:0] _2176;
    wire [15:0] _2177;
    wire [16:0] _2178;
    wire [16:0] _2171;
    wire [16:0] _2179;
    wire _2164;
    wire _6765;
    wire _6762;
    wire _6763;
    wire _6764;
    wire _2229;
    wire _2230;
    wire [15:0] _2170;
    wire [15:0] _6748;
    wire [15:0] _6749;
    wire [15:0] _6750;
    wire [15:0] _6752;
    wire [15:0] _6754;
    wire _5828;
    wire [16:0] _5820;
    reg [16:0] _5823;
    wire [16:0] _5814;
    wire [16:0] _5816;
    reg [16:0] _5819;
    wire _5792;
    wire _5793;
    wire [4:0] _5788;
    wire _5790;
    wire _5785;
    wire _5787;
    wire _5791;
    wire _5794;
    wire [7:0] _5795;
    wire [7:0] _5796;
    wire [7:0] _198;
    reg [7:0] _5784;
    wire [8:0] _5832;
    wire [7:0] _5834;
    wire [7:0] _5835;
    wire [7:0] _5836;
    wire [7:0] _5838;
    wire [7:0] _199;
    reg [7:0] _5805;
    wire [8:0] _5831;
    wire [8:0] _5833;
    wire _5839;
    wire _5840;
    wire _5841;
    wire _5843;
    wire _200;
    reg g_extra_0;
    wire [16:0] _5824;
    wire [16:0] _5810;
    wire _5825;
    wire _5808;
    wire _5807;
    wire _5809;
    wire _5826;
    wire _5829;
    wire _5806;
    wire _5830;
    wire [15:0] _6756;
    wire _5801;
    wire _6745;
    wire _6738;
    wire _3974;
    wire _3967;
    wire [2:0] _2291;
    wire [2:0] _6715;
    wire [2:0] _6716;
    wire [2:0] _6711;
    wire _6707;
    wire _6705;
    wire _6706;
    wire _6708;
    wire [2:0] _6712;
    wire _6703;
    wire [2:0] _6717;
    wire [2:0] _6718;
    wire [2:0] _6697;
    wire [2:0] _6698;
    wire [2:0] _6693;
    wire _6689;
    wire _6687;
    wire _6688;
    wire _6690;
    wire [2:0] _6694;
    wire _6685;
    wire [2:0] _6699;
    wire [7:0] _5863;
    wire [7:0] _5864;
    wire [7:0] _201;
    reg [7:0] g_lim_0;
    wire [15:0] _2313;
    wire _5872;
    wire _5873;
    wire [4:0] _5868;
    wire _5870;
    wire _5865;
    wire _5867;
    wire _5871;
    wire _5874;
    wire [7:0] _5875;
    wire [7:0] _5876;
    wire [7:0] _202;
    reg [7:0] _2307;
    wire _5884;
    wire _5885;
    wire [4:0] _5880;
    wire _5882;
    wire _5877;
    wire _5879;
    wire _5883;
    wire _5886;
    wire [7:0] _5887;
    wire [7:0] _5888;
    wire [7:0] _203;
    reg [7:0] _2304;
    wire [15:0] _2308;
    wire [14:0] _5117;
    wire [15:0] _5118;
    wire [15:0] _5889;
    wire [15:0] _5890;
    wire [15:0] _5891;
    wire [15:0] _5893;
    wire [15:0] _204;
    reg [15:0] g_sr_0;
    wire [3:0] _5855;
    wire _5901;
    wire _5902;
    wire [4:0] _5897;
    wire _5899;
    wire _5894;
    wire _5896;
    wire _5900;
    wire _5903;
    wire [7:0] _5904;
    wire [7:0] _5905;
    wire [7:0] _205;
    reg [7:0] _5853;
    wire [3:0] _5854;
    wire _5856;
    wire [3:0] _5857;
    wire [7:0] _5859;
    wire [5:0] _2325;
    wire [7:0] _5849;
    wire [7:0] _5860;
    wire [15:0] _5861;
    wire _5862;
    wire _5931;
    wire [5:0] _5913;
    wire _5918;
    wire [9:0] _5909;
    wire _5911;
    wire _5907;
    wire _5906;
    wire _5908;
    wire _5912;
    wire _5919;
    wire _5921;
    wire _5922;
    wire _5923;
    wire _5924;
    wire _5925;
    wire _5927;
    wire _5929;
    wire _206;
    reg g_len_cap_0;
    wire _5932;
    wire _5934;
    wire _207;
    reg g_len_known_0;
    wire [15:0] _2314;
    wire [15:0] _6677;
    wire [15:0] _6678;
    wire [15:0] _6679;
    wire _6652;
    wire _5752;
    wire _5751;
    wire _5750;
    wire _5749;
    wire _5748;
    wire _5747;
    wire _5746;
    wire _5742;
    wire _5741;
    wire _5740;
    wire _5739;
    wire _5738;
    wire _5737;
    wire _5736;
    wire [7:0] _2999;
    wire [7:0] _2998;
    wire [7:0] _2997;
    wire [7:0] _2996;
    wire [7:0] _2995;
    wire [7:0] _2994;
    wire [7:0] _2993;
    wire [7:0] _2992;
    wire [7:0] _2991;
    wire [7:0] _2990;
    wire [7:0] _2989;
    wire [7:0] _2988;
    wire [7:0] _2987;
    wire [7:0] _2986;
    wire [7:0] _2985;
    wire [7:0] _2984;
    reg [11:0] _2439;
    wire [11:0] _2617;
    wire [11:0] _5935;
    wire [11:0] _5936;
    wire [11:0] _208;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2618;
    wire [11:0] _2614;
    wire [11:0] _5937;
    wire [11:0] _5938;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2615;
    wire _1679;
    wire [11:0] _5963;
    wire [11:0] _5964;
    wire [11:0] _5965;
    wire [11:0] _5966;
    wire [11:0] _5952;
    wire [11:0] _5953;
    wire [11:0] _5967;
    wire [11:0] _210;
    reg [11:0] _5948;
    wire [11:0] _5971;
    wire [11:0] _5972;
    wire [3:0] _5949;
    wire [11:0] _5950;
    wire [11:0] _5968;
    wire [11:0] _5969;
    wire [11:0] _5970;
    wire [11:0] _5973;
    wire [11:0] _211;
    reg [11:0] _1666;
    wire [12:0] _1667;
    wire _1673;
    wire _1674;
    wire _5977;
    wire _5978;
    wire _212;
    reg _2977;
    wire _5992;
    wire _5993;
    wire _5984;
    wire _5985;
    wire _5980;
    wire _5982;
    wire _5986;
    wire _213;
    reg _1663;
    wire _5987;
    wire _214;
    reg _5976;
    wire _5989;
    wire _2581;
    wire _2582;
    wire _2578;
    wire _2579;
    wire _2580;
    wire _2583;
    wire f_pkt_gh;
    wire _5990;
    wire _5994;
    wire _5996;
    wire _5998;
    wire _6000;
    wire _215;
    reg _2586;
    wire _6001;
    wire _216;
    wire _1675;
    wire _1676;
    wire _1677;
    wire _6005;
    wire _6006;
    wire _6003;
    wire _6007;
    wire _217;
    reg _5960;
    wire _5961;
    wire _5956;
    wire _5954;
    wire _5957;
    wire _5962;
    wire _6014;
    wire _6015;
    wire _1652;
    wire _1653;
    wire _6010;
    wire _5944;
    wire _5940;
    wire _5941;
    wire _5942;
    wire _5945;
    wire _6012;
    wire _6016;
    wire _218;
    reg _1660;
    wire _1678;
    wire _1680;
    wire [11:0] _6017;
    wire [11:0] _219;
    reg [11:0] _2438;
    wire _2573;
    wire _2574;
    wire _2074;
    wire _2075;
    wire [12:0] _2069;
    wire _6025;
    wire _6026;
    wire [4:0] _6021;
    wire _6023;
    wire _6018;
    wire _6020;
    wire _6024;
    wire _6027;
    wire [7:0] _6028;
    wire [7:0] _6029;
    wire [7:0] _220;
    reg [7:0] _2066;
    wire _6037;
    wire _6038;
    wire [4:0] _6033;
    wire _6035;
    wire _6030;
    wire _6032;
    wire _6036;
    wire _6039;
    wire [7:0] _6040;
    wire [7:0] _6041;
    wire [7:0] _221;
    reg [7:0] _2062;
    wire [3:0] _2063;
    wire [11:0] _2067;
    wire [12:0] _2068;
    wire [12:0] f_pkt_addr1;
    wire _2071;
    wire _2072;
    wire _6049;
    wire _6050;
    wire [4:0] _6045;
    wire _6047;
    wire _6042;
    wire _6044;
    wire _6048;
    wire _6051;
    wire [7:0] _6052;
    wire [7:0] _6053;
    wire [7:0] _222;
    reg [7:0] _2057;
    wire [3:0] _2054;
    wire [11:0] _2058;
    wire [11:0] _6067;
    wire [11:0] _6064;
    wire _6062;
    wire [11:0] _6065;
    wire _2047;
    wire f_pkt_wr1;
    wire _6055;
    wire _6057;
    wire _6059;
    wire _223;
    reg f_pkt_wv1;
    wire _1999;
    wire _2049;
    wire _1994;
    wire f_pkt_push1;
    wire _2050;
    wire f_pkt_acc1;
    wire [11:0] _6068;
    wire [11:0] _6070;
    wire [11:0] _224;
    reg [11:0] _2053;
    wire _2059;
    wire _2073;
    wire _2076;
    wire _6077;
    wire _6079;
    wire _6081;
    wire _225;
    reg _2569;
    wire _2570;
    wire _2565;
    wire _6083;
    wire _6085;
    wire _226;
    reg _2558;
    wire _2554;
    wire _2555;
    wire _2559;
    wire _2561;
    wire _2566;
    wire _2571;
    wire f_pkt_tx_req1;
    wire _2575;
    wire _6137;
    wire _2422;
    wire _2423;
    wire [12:0] _2417;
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
    wire [7:0] _227;
    reg [7:0] _2414;
    wire _6105;
    wire _6106;
    wire [4:0] _6101;
    wire _6103;
    wire _6098;
    wire _6100;
    wire _6104;
    wire _6107;
    wire [7:0] _6108;
    wire [7:0] _6109;
    wire [7:0] _228;
    reg [7:0] _2410;
    wire [3:0] _2411;
    wire [11:0] _2415;
    wire [12:0] _2416;
    wire [12:0] f_pkt_addr0;
    wire _2419;
    wire _2420;
    wire _6117;
    wire _6118;
    wire [4:0] _6113;
    wire _6115;
    wire _6110;
    wire _6112;
    wire _6116;
    wire _6119;
    wire [7:0] _6120;
    wire [7:0] _6121;
    wire [7:0] _229;
    reg [7:0] _2405;
    wire [3:0] _2402;
    wire [11:0] _2406;
    wire [11:0] _6127;
    wire [11:0] _6124;
    wire _6122;
    wire [11:0] _6125;
    wire [11:0] _6128;
    wire [11:0] _6130;
    wire [11:0] _230;
    reg [11:0] _2401;
    wire _2407;
    wire _2421;
    wire _2424;
    wire [1:0] _6133;
    wire [1:0] _6135;
    wire [1:0] _231;
    reg [1:0] _2045;
    wire _2395;
    wire f_pkt_wr0;
    wire _2393;
    wire _2397;
    wire _2388;
    wire f_pkt_push0;
    wire _2398;
    wire f_pkt_acc0;
    wire _6139;
    wire _6141;
    wire _232;
    reg f_pkt_wv0;
    wire _2547;
    wire _2548;
    wire _2551;
    wire _2552;
    wire _2553;
    wire f_pkt_g1;
    wire [11:0] _2616;
    wire [11:0] _2619;
    wire _2041;
    wire f_rmw_go;
    wire [11:0] _2620;
    wire [3:0] _6142;
    wire [3:0] _233;
    reg [3:0] _2983;
    reg [7:0] _3000;
    wire _6143;
    wire _6145;
    wire _6147;
    wire _234;
    reg _2543;
    wire [7:0] _6151;
    wire [7:0] _235;
    reg [7:0] _6150;
    wire [7:0] _236;
    wire _4749;
    wire _4750;
    reg [8:0] _4751;
    wire _4743;
    wire _4744;
    reg [8:0] _4745;
    wire _4737;
    wire _4738;
    reg [8:0] _4739;
    wire _4731;
    wire _4732;
    reg [8:0] _4733;
    wire _4725;
    wire _4726;
    reg [8:0] _4727;
    wire _4719;
    wire _4720;
    reg [8:0] _4721;
    wire _4713;
    wire _4714;
    reg [8:0] _4715;
    wire _4707;
    wire _4708;
    reg [8:0] _4709;
    wire _4701;
    wire _4702;
    reg [8:0] _4703;
    wire _4695;
    wire _4696;
    reg [8:0] _4697;
    wire _4689;
    wire _4690;
    reg [8:0] _4691;
    wire _4683;
    wire _4684;
    reg [8:0] _4685;
    wire _4677;
    wire _4678;
    reg [8:0] _4679;
    wire _4671;
    wire _4672;
    reg [8:0] _4673;
    wire _4665;
    wire _4666;
    reg [8:0] _4667;
    wire _4659;
    wire _4660;
    reg [8:0] _4661;
    wire _4653;
    wire _4654;
    reg [8:0] _4655;
    wire _4647;
    wire _4648;
    reg [8:0] _4649;
    wire _4641;
    wire _4642;
    reg [8:0] _4643;
    wire _4635;
    wire _4636;
    reg [8:0] _4637;
    wire _4629;
    wire _4630;
    reg [8:0] _4631;
    wire _4623;
    wire _4624;
    reg [8:0] _4625;
    wire _4617;
    wire _4618;
    reg [8:0] _4619;
    wire _4611;
    wire _4612;
    reg [8:0] _4613;
    wire _4605;
    wire _4606;
    reg [8:0] _4607;
    wire _4599;
    wire _4600;
    reg [8:0] _4601;
    wire _4593;
    wire _4594;
    reg [8:0] _4595;
    wire _4587;
    wire _4588;
    reg [8:0] _4589;
    wire _4581;
    wire _4582;
    reg [8:0] _4583;
    wire _4575;
    wire _4576;
    reg [8:0] _4577;
    wire _4569;
    wire _4570;
    reg [8:0] _4571;
    wire [4:0] _6153;
    wire [4:0] _6154;
    wire [4:0] _237;
    reg [4:0] _4561;
    wire _4563;
    wire _4564;
    wire [7:0] _6162;
    wire [7:0] _6160;
    wire [7:0] _6163;
    wire [7:0] _238;
    reg [7:0] _6159;
    wire [7:0] _6384;
    wire [7:0] _6171;
    wire [7:0] _6169;
    wire [7:0] _6172;
    wire [7:0] _6173;
    wire [7:0] _239;
    reg [7:0] _6168;
    wire _4531;
    wire [7:0] _4533;
    wire _4529;
    wire [7:0] _4530;
    wire [7:0] _4534;
    wire [1:0] _4524;
    wire [7:0] _4526;
    wire [1:0] _4522;
    wire [7:0] _4523;
    wire [7:0] _4527;
    wire [2:0] _4517;
    wire [7:0] _4519;
    wire [2:0] _4515;
    wire [7:0] _4516;
    wire [7:0] _4520;
    wire [3:0] _4510;
    wire [7:0] _4512;
    wire [3:0] _4508;
    wire [7:0] _4509;
    wire [7:0] _4513;
    wire [4:0] _4503;
    wire [7:0] _4505;
    wire [4:0] _4501;
    wire [7:0] _4502;
    wire [7:0] _4506;
    wire [5:0] _4496;
    wire [7:0] _4498;
    wire [5:0] _4494;
    wire [7:0] _4495;
    wire [7:0] _4499;
    wire [6:0] _4489;
    wire [7:0] _4491;
    wire [6:0] _4487;
    wire [7:0] _4488;
    wire [7:0] _4492;
    wire _6177;
    wire _6179;
    wire _6175;
    wire _6181;
    wire _6182;
    wire _240;
    reg f_rx_msb;
    wire [7:0] _4485;
    wire [2:0] _4480;
    wire [2:0] _4481;
    reg [7:0] _4535;
    wire [3:0] _6269;
    wire [3:0] _6268;
    wire [7:0] _6270;
    wire [1:0] _6266;
    wire [5:0] _6265;
    wire [7:0] _6267;
    wire _6263;
    wire [6:0] _6262;
    wire [7:0] _6264;
    reg [7:0] _6271;
    wire [3:0] _6259;
    wire [3:0] _6258;
    wire [7:0] _6260;
    wire [5:0] _6256;
    wire [1:0] _6255;
    wire [7:0] _6257;
    wire [6:0] _6253;
    reg [7:0] _6250;
    wire [3:0] _6243;
    wire [7:0] _6244;
    wire [5:0] _6239;
    wire [7:0] _6240;
    wire [6:0] _6235;
    wire [7:0] _6236;
    wire _6233;
    wire [7:0] _6237;
    wire _6232;
    wire [7:0] _6241;
    wire _6231;
    wire [7:0] _6245;
    wire [7:0] _6251;
    wire _6252;
    wire [7:0] _6254;
    reg [7:0] _6261;
    reg [7:0] _6272;
    wire [7:0] _6273;
    wire [7:0] _241;
    reg [7:0] f_rx_sr;
    wire [7:0] _4536;
    reg [7:0] f_eng_d;
    wire _6170;
    wire _6374;
    wire _6164;
    wire _6165;
    wire _6372;
    wire [3:0] _6361;
    wire [1:0] _6228;
    wire [4:0] _6286;
    wire [3:0] _6282;
    wire _6284;
    wire _6279;
    wire _6280;
    wire _6277;
    wire _6275;
    wire _6276;
    wire _6278;
    wire _6281;
    wire _6285;
    wire [4:0] _6287;
    wire [4:0] _242;
    reg [4:0] _6224;
    wire [2:0] _6225;
    wire [2:0] _6221;
    wire _6226;
    wire [1:0] _6229;
    wire [4:0] _6215;
    wire [4:0] _6214;
    wire [4:0] _6213;
    wire [4:0] _6212;
    wire [4:0] _6211;
    wire [4:0] _6210;
    wire [4:0] _6209;
    wire [4:0] _6301;
    wire [2:0] _6298;
    wire _6300;
    wire [4:0] _6302;
    wire [4:0] _6303;
    wire [4:0] _243;
    reg [4:0] _6206;
    wire [4:0] _6307;
    wire [2:0] _6304;
    wire _6306;
    wire [4:0] _6308;
    wire [4:0] _6309;
    wire [4:0] _244;
    reg [4:0] _6203;
    wire [4:0] _6313;
    wire [2:0] _6310;
    wire _6312;
    wire [4:0] _6314;
    wire [4:0] _6315;
    wire [4:0] _245;
    reg [4:0] _6200;
    wire [4:0] _6319;
    wire [2:0] _6316;
    wire _6318;
    wire [4:0] _6320;
    wire [4:0] _6321;
    wire [4:0] _246;
    reg [4:0] _6197;
    wire [4:0] _6325;
    wire [2:0] _6322;
    wire _6324;
    wire [4:0] _6326;
    wire [4:0] _6327;
    wire [4:0] _247;
    reg [4:0] _6194;
    wire [4:0] _6331;
    wire [2:0] _6328;
    wire _6330;
    wire [4:0] _6332;
    wire [4:0] _6333;
    wire [4:0] _248;
    reg [4:0] _6191;
    wire [4:0] _6337;
    wire [2:0] _6334;
    wire _6336;
    wire [4:0] _6338;
    wire [4:0] _6339;
    wire [4:0] _249;
    reg [4:0] _6188;
    wire [4:0] _6343;
    wire [2:0] _6340;
    wire _6342;
    wire [4:0] _6344;
    wire _6295;
    wire _6296;
    wire _6293;
    wire _6291;
    wire _6289;
    wire _6290;
    wire _6292;
    wire _6294;
    wire _6297;
    wire [4:0] _6345;
    wire [4:0] _250;
    reg [4:0] _6185;
    wire [39:0] _6207;
    wire [4:0] _6208;
    reg [4:0] _6216;
    wire [1:0] _6217;
    wire _6219;
    wire _6220;
    wire [1:0] _6230;
    reg [4:0] _6358;
    wire [4:0] _6353;
    wire [4:0] _6359;
    wire _6360;
    wire [3:0] _6363;
    wire _6349;
    wire [3:0] _6351;
    wire _6347;
    wire [3:0] _6364;
    wire _6346;
    wire [3:0] _6365;
    wire [3:0] _6366;
    wire [3:0] _251;
    reg [3:0] f_rx_n;
    wire _3870;
    wire _3871;
    wire [2:0] _2728;
    wire [2:0] _2727;
    wire [2:0] _2726;
    wire [2:0] _2725;
    reg [2:0] f_w_rx_pin;
    wire _3863;
    wire _3862;
    wire f_partial;
    wire _3865;
    wire _3872;
    wire [1:0] _2720;
    wire [1:0] _2719;
    wire [1:0] _2718;
    wire [1:0] _2717;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3860;
    wire _3861;
    wire _3873;
    reg f_eng_push;
    wire _3882;
    wire _3879;
    wire _3880;
    wire _3878;
    wire _3881;
    wire _3883;
    wire _6375;
    wire _5273;
    reg _6369;
    wire _252;
    wire _6370;
    wire _253;
    wire _6377;
    wire _254;
    reg f_eng_wait;
    wire [7:0] _6383;
    wire _6161;
    wire _6381;
    wire _3815;
    wire _3816;
    wire _1988;
    wire [2:0] _1982;
    wire _1977;
    wire g_tx_bit_0;
    wire _1978;
    wire _1979;
    wire _1980;
    wire [2:0] _1983;
    wire _1985;
    wire _1986;
    wire _1947;
    wire _1987;
    wire _1989;
    reg _1992;
    wire _1940;
    wire g_rx_push;
    reg g_push_r;
    wire _1993;
    wire _3817;
    wire _6155;
    wire _6156;
    wire _6379;
    wire _6382;
    wire _255;
    reg _3814;
    wire _3820;
    wire _3819;
    wire _3821;
    wire [7:0] _6385;
    wire [7:0] _6386;
    wire [7:0] _256;
    wire [7:0] _257;
    wire [8:0] _4550;
    wire [7:0] _6387;
    wire [7:0] _258;
    reg [7:0] _4548;
    wire _6388;
    wire _5720;
    wire _5721;
    wire _6389;
    wire _259;
    reg _4545;
    wire [8:0] _4549;
    wire [8:0] _4551;
    reg [8:0] _4565;
    wire [4:0] _6395;
    wire _6392;
    wire _3992;
    wire _3993;
    wire _3994;
    wire _3995;
    wire _3976;
    wire _3977;
    wire _3978;
    wire _3979;
    wire _3996;
    wire _3961;
    wire [1:0] _3955;
    wire [1:0] _3954;
    wire [1:0] _3956;
    wire [1:0] _3952;
    wire [1:0] _3951;
    wire [1:0] _3950;
    wire [1:0] _3949;
    reg [1:0] _3953;
    wire [1:0] f_a_tx_op;
    wire _3959;
    wire _3962;
    wire _6390;
    wire _6391;
    wire _260;
    wire _6393;
    wire [4:0] _6396;
    wire [4:0] _261;
    reg [4:0] _4542;
    reg [8:0] _4752;
    wire [7:0] _4753;
    wire _5729;
    wire _5730;
    wire [7:0] _5731;
    wire _262;
    wire _3972;
    wire _3970;
    wire _3971;
    wire _3973;
    wire [7:0] _5733;
    wire [6:0] _6403;
    wire [7:0] _6404;
    wire [6:0] _6401;
    wire [7:0] _6402;
    wire [7:0] _6405;
    wire [7:0] _6406;
    wire [7:0] _6407;
    wire [7:0] _6408;
    wire [7:0] _6409;
    wire [7:0] _6397;
    wire [7:0] _6398;
    wire [7:0] _6399;
    wire [7:0] _6400;
    wire [7:0] _6410;
    wire [7:0] _263;
    reg [7:0] g_byte;
    wire [7:0] _5734;
    wire _5735;
    wire [7:0] _5743;
    wire _5728;
    wire [7:0] _5744;
    wire _5745;
    wire [2:0] _6418;
    wire [2:0] _6419;
    wire [2:0] _6420;
    wire [2:0] _6421;
    wire [2:0] _6422;
    wire [2:0] _6412;
    wire [2:0] _6413;
    wire [2:0] _6414;
    wire [2:0] _6415;
    wire [2:0] _6416;
    wire [2:0] _6423;
    wire [2:0] _6425;
    wire [2:0] _264;
    reg [2:0] g_bitpos;
    reg _5753;
    wire _5206;
    wire _6436;
    wire _6437;
    wire [4:0] _6432;
    wire _6434;
    wire _6429;
    wire _6431;
    wire _6435;
    wire _6438;
    wire [7:0] _6439;
    wire [7:0] _6440;
    wire [7:0] _265;
    reg [7:0] _6428;
    wire _6451;
    wire _6452;
    wire [4:0] _6447;
    wire _6449;
    wire _6444;
    wire _6446;
    wire _6450;
    wire _6453;
    wire [7:0] _6454;
    wire [7:0] _6455;
    wire [7:0] _266;
    reg [7:0] _6443;
    wire _6466;
    wire _6467;
    wire [4:0] _6462;
    wire _6464;
    wire _6459;
    wire _6461;
    wire _6465;
    wire _6468;
    wire [7:0] _6469;
    wire [7:0] _6470;
    wire [7:0] _267;
    reg [7:0] _6458;
    wire _6481;
    wire _6482;
    wire [4:0] _6477;
    wire _6479;
    wire _6474;
    wire _6476;
    wire _6480;
    wire _6483;
    wire [7:0] _6484;
    wire [7:0] _6485;
    wire [7:0] _268;
    reg [7:0] _6473;
    wire [31:0] _6646;
    wire [30:0] _6639;
    wire [31:0] _6641;
    wire _6632;
    wire _6633;
    wire [31:0] _6635;
    wire [30:0] _6629;
    wire [31:0] _6631;
    wire [31:0] _6636;
    wire _6493;
    wire _6494;
    wire [4:0] _6489;
    wire _6491;
    wire _6486;
    wire _6488;
    wire _6492;
    wire _6495;
    wire [7:0] _6496;
    wire [7:0] _6497;
    wire [7:0] _269;
    reg [7:0] _5916;
    wire [5:0] _5917;
    wire [5:0] _6625;
    wire _6626;
    wire _6627;
    wire [9:0] _6620;
    wire _6622;
    wire _6623;
    wire _6505;
    wire _6506;
    wire [4:0] _6501;
    wire _6503;
    wire _6498;
    wire _6500;
    wire _6504;
    wire _6507;
    wire [7:0] _6508;
    wire [7:0] _6509;
    wire [7:0] _270;
    reg [7:0] _2324;
    wire _5112;
    wire _6619;
    wire _6624;
    wire _6628;
    wire [31:0] _6637;
    wire [31:0] _6638;
    wire _6520;
    wire _6521;
    wire [4:0] _6516;
    wire _6518;
    wire _6513;
    wire _6515;
    wire _6519;
    wire _6522;
    wire [7:0] _6523;
    wire [7:0] _6524;
    wire [7:0] _271;
    reg [7:0] _6512;
    wire [5:0] _6539;
    wire [5:0] _6534;
    wire [5:0] _6535;
    wire [5:0] _6536;
    wire [5:0] _6537;
    wire [5:0] _6528;
    wire [5:0] _6529;
    wire [5:0] _6530;
    wire [5:0] _6531;
    wire [5:0] _6532;
    wire [5:0] _6538;
    wire [5:0] _6540;
    wire [5:0] _6542;
    wire [5:0] _272;
    reg [5:0] g_left;
    wire _2367;
    wire _2368;
    wire _5199;
    wire _5198;
    wire _5200;
    wire _5201;
    wire [31:0] _6642;
    wire _2294;
    wire [31:0] _6643;
    wire [31:0] _6644;
    wire _6553;
    wire _6554;
    wire [4:0] _6549;
    wire _6551;
    wire _6546;
    wire _6548;
    wire _6552;
    wire _6555;
    wire [7:0] _6556;
    wire [7:0] _6557;
    wire [7:0] _273;
    reg [7:0] _6545;
    wire _6568;
    wire _6569;
    wire [4:0] _6564;
    wire _6566;
    wire _6561;
    wire _6563;
    wire _6567;
    wire _6570;
    wire [7:0] _6571;
    wire [7:0] _6572;
    wire [7:0] _274;
    reg [7:0] _6560;
    wire _6583;
    wire _6584;
    wire [4:0] _6579;
    wire _6581;
    wire _6576;
    wire _6578;
    wire _6582;
    wire _6585;
    wire [7:0] _6586;
    wire [7:0] _6587;
    wire [7:0] _275;
    reg [7:0] _6575;
    wire _6598;
    wire _6599;
    wire [4:0] _6594;
    wire _6596;
    wire _6591;
    wire _6593;
    wire _6597;
    wire _6600;
    wire [7:0] _6601;
    wire [7:0] _6602;
    wire [7:0] _276;
    reg [7:0] _6590;
    wire [31:0] _6612;
    wire _6609;
    wire _6610;
    wire [31:0] _6613;
    wire [30:0] _6606;
    wire [31:0] _6608;
    wire [31:0] _6614;
    wire [30:0] _6603;
    wire [31:0] _6605;
    wire [31:0] _6615;
    wire [31:0] _6616;
    wire [31:0] _6617;
    wire [31:0] _6618;
    wire [31:0] _6645;
    wire [31:0] _6647;
    wire [31:0] _6649;
    wire [31:0] _277;
    reg [31:0] g_crc;
    wire _5205;
    wire _5207;
    wire _5754;
    wire _5755;
    wire _6650;
    wire _6651;
    wire _6653;
    wire _6655;
    wire _278;
    reg g_last;
    wire _4073;
    wire _4070;
    wire _4074;
    wire _6657;
    wire _6658;
    wire _6659;
    wire _6661;
    wire _279;
    reg g_prev;
    wire _4067;
    wire _6662;
    wire _6663;
    wire _280;
    reg _4063;
    wire _4059;
    wire _6665;
    wire _6667;
    wire _6669;
    wire _281;
    reg _4057;
    wire _4053;
    wire _4054;
    wire _4058;
    wire _4060;
    wire _4064;
    wire _4052;
    wire _4068;
    wire _4075;
    wire _4076;
    wire _4077;
    wire [15:0] _6680;
    wire [15:0] _6671;
    wire [15:0] _6672;
    wire [15:0] _6673;
    wire [15:0] _6674;
    wire [15:0] _6675;
    wire [15:0] _6681;
    wire [15:0] _6683;
    wire [15:0] _282;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2362;
    wire _2369;
    wire [2:0] _6700;
    wire [2:0] _6701;
    wire [2:0] _6719;
    wire [2:0] _6721;
    wire [2:0] _283;
    reg [2:0] g_run;
    wire _2292;
    wire _6729;
    wire _6730;
    wire [4:0] _6725;
    wire _6727;
    wire _6722;
    wire _6724;
    wire _6728;
    wire _6731;
    wire [7:0] _6732;
    wire [7:0] _6733;
    wire [7:0] _284;
    reg [7:0] _2283;
    wire [1:0] _2284;
    wire _2286;
    wire _2287;
    wire _2293;
    wire _3964;
    wire _3965;
    wire _3968;
    wire _2276;
    wire _2277;
    reg _2273;
    wire _2274;
    wire _2266;
    wire _2265;
    wire _2264;
    wire _2263;
    wire _2262;
    wire _2261;
    wire _2260;
    wire _2259;
    wire [2:0] _2258;
    reg _2267;
    reg _2270;
    wire _2275;
    wire _2257;
    wire _2278;
    wire _2357;
    wire _2232;
    wire _2233;
    wire _2354;
    wire _2353;
    wire _2355;
    wire _2358;
    wire _2359;
    wire _2360;
    wire _2351;
    wire _2350;
    wire _2352;
    wire _2361;
    wire _3969;
    wire _3975;
    wire _6734;
    wire _6735;
    wire _6736;
    wire _6740;
    wire _5500;
    wire _6742;
    wire _5496;
    wire _5494;
    wire _5497;
    wire _5498;
    wire _6744;
    wire _285;
    reg _2538;
    wire _6746;
    wire _286;
    wire _2346;
    wire _2347;
    wire _2348;
    wire _2349;
    wire _5798;
    wire _5797;
    wire _5799;
    wire _5800;
    wire _5802;
    wire [15:0] _6757;
    wire [15:0] _6759;
    wire [15:0] _287;
    reg [15:0] g_ph;
    wire _2228;
    wire _2158;
    wire _2157;
    wire _2156;
    wire _2155;
    wire _2154;
    wire _2153;
    wire _2152;
    wire _2151;
    reg _2159;
    reg _2162;
    wire _2163;
    wire _2182;
    wire _2183;
    wire _2231;
    wire [17:0] _2222;
    wire _2220;
    wire _2221;
    wire [18:0] _2223;
    wire [17:0] _2218;
    wire [14:0] _2209;
    wire [15:0] _2210;
    reg [15:0] _2213;
    wire [18:0] _2215;
    wire _2216;
    wire _2217;
    wire [18:0] _2219;
    wire _2224;
    wire _6760;
    wire _6761;
    wire _6766;
    wire _6768;
    wire _288;
    reg g_hoff;
    wire _2165;
    wire [16:0] _2181;
    wire [18:0] _2187;
    wire _2188;
    wire _2189;
    wire [18:0] _2191;
    wire [17:0] _2146;
    wire [18:0] _2139;
    wire _6776;
    wire _6777;
    wire [4:0] _6772;
    wire _6774;
    wire _6769;
    wire _6771;
    wire _6775;
    wire _6778;
    wire [7:0] _6779;
    wire [7:0] _6780;
    wire [7:0] _289;
    reg [7:0] _2133;
    wire _6788;
    wire _6789;
    wire [4:0] _6784;
    wire _6786;
    wire _6781;
    wire _6783;
    wire _6787;
    wire _6790;
    wire [7:0] _6791;
    wire [7:0] _6792;
    wire [7:0] _290;
    reg [7:0] _2130;
    wire [15:0] _2134;
    wire [14:0] _2135;
    wire [18:0] _2137;
    wire [18:0] _2140;
    reg [18:0] _2143;
    wire _2144;
    wire _2145;
    wire [18:0] _2147;
    wire _2192;
    wire _2206;
    wire _810;
    wire _2125;
    wire _2124;
    wire _2126;
    wire _2207;
    wire _2225;
    wire _2227;
    wire _2253;
    wire _2120;
    wire _2121;
    wire _2117;
    wire _2122;
    wire _2114;
    reg _2111;
    wire _2104;
    wire _2103;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire _2098;
    wire _2097;
    wire _6800;
    wire _6801;
    wire [4:0] _6796;
    wire _6798;
    wire _6793;
    wire _6795;
    wire _6799;
    wire _6802;
    wire [7:0] _6803;
    wire [7:0] _6804;
    wire [7:0] _291;
    reg [7:0] _2095;
    wire [2:0] _2096;
    reg _2105;
    reg _2108;
    wire _2112;
    wire _2113;
    wire _2115;
    wire _2123;
    wire _2256;
    wire _2279;
    wire [1:0] _2118;
    wire _4037;
    wire _4038;
    wire _2092;
    wire _4034;
    wire _4032;
    wire _6812;
    wire _6813;
    wire [4:0] _6808;
    wire _6810;
    wire _6805;
    wire _6807;
    wire _6811;
    wire _6814;
    wire [7:0] _6815;
    wire [7:0] _6816;
    wire [7:0] _292;
    reg [7:0] _2089;
    wire _2090;
    wire _4030;
    wire _4031;
    wire _4033;
    wire _4035;
    wire _4039;
    wire _4040;
    wire _4043;
    wire [1:0] _6826;
    wire [1:0] _6878;
    wire _2340;
    wire [1:0] _6880;
    wire _6526;
    wire [1:0] _6887;
    wire _4029;
    wire [1:0] _6894;
    wire _3785;
    wire _3786;
    wire [1:0] _6896;
    wire [1:0] _293;
    reg [1:0] g_mode;
    wire _2086;
    wire _2091;
    wire _2280;
    wire _2295;
    wire _2316;
    wire _2329;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2387;
    wire _3778;
    wire _5302;
    wire _6898;
    wire [7:0] _6899;
    wire [7:0] _6900;
    wire [7:0] _294;
    reg [7:0] _1491;
    wire _3779;
    wire _5303;
    wire _295;
    wire _4556;
    wire _4558;
    wire _6901;
    wire [5:0] _6907;
    reg [5:0] _6910;
    wire [5:0] _296;
    wire f_tx_empty;
    wire _3986;
    wire _3987;
    wire _3989;
    wire [7:0] _5513;
    wire [6:0] _6917;
    wire [7:0] _6918;
    wire [6:0] _6915;
    wire [7:0] _6916;
    wire [7:0] _6919;
    wire [7:0] _6920;
    wire [7:0] _6921;
    wire [7:0] _6922;
    wire [7:0] _6923;
    wire [7:0] _6911;
    wire [7:0] _6912;
    wire [7:0] _6913;
    wire [7:0] _6914;
    wire [7:0] _6924;
    wire [7:0] _297;
    reg [7:0] g_byte_0;
    wire [7:0] _5514;
    wire _5515;
    wire [7:0] _5523;
    wire _5508;
    wire [7:0] _5524;
    wire _5525;
    wire [2:0] _6932;
    wire [5:0] _1931;
    wire [5:0] _1927;
    wire _1932;
    wire _1933;
    wire [9:0] _1923;
    wire _1925;
    wire _1926;
    wire _1934;
    wire _1935;
    wire [2:0] _6933;
    wire [2:0] _6934;
    wire [2:0] _6935;
    wire [2:0] _6936;
    wire [2:0] _6926;
    wire [2:0] _6927;
    wire [2:0] _6928;
    wire [2:0] _6929;
    wire [2:0] _6930;
    wire [2:0] _6937;
    wire [2:0] _6939;
    wire [2:0] _298;
    reg [2:0] g_bitpos_0;
    reg _5533;
    wire _5066;
    wire _6950;
    wire _6951;
    wire [4:0] _6946;
    wire _6948;
    wire _6943;
    wire _6945;
    wire _6949;
    wire _6952;
    wire [7:0] _6953;
    wire [7:0] _6954;
    wire [7:0] _299;
    reg [7:0] _6942;
    wire _6965;
    wire _6966;
    wire [4:0] _6961;
    wire _6963;
    wire _6958;
    wire _6960;
    wire _6964;
    wire _6967;
    wire [7:0] _6968;
    wire [7:0] _6969;
    wire [7:0] _300;
    reg [7:0] _6957;
    wire _6980;
    wire _6981;
    wire [4:0] _6976;
    wire _6978;
    wire _6973;
    wire _6975;
    wire _6979;
    wire _6982;
    wire [7:0] _6983;
    wire [7:0] _6984;
    wire [7:0] _301;
    reg [7:0] _6972;
    wire _6995;
    wire _6996;
    wire [4:0] _6991;
    wire _6993;
    wire _6988;
    wire _6990;
    wire _6994;
    wire _6997;
    wire [7:0] _6998;
    wire [7:0] _6999;
    wire [7:0] _302;
    reg [7:0] _6987;
    wire [31:0] _7160;
    wire [30:0] _7153;
    wire [31:0] _7155;
    wire _7146;
    wire _7147;
    wire [31:0] _7149;
    wire [30:0] _7143;
    wire [31:0] _7145;
    wire [31:0] _7150;
    wire _7007;
    wire _7008;
    wire [4:0] _7003;
    wire _7005;
    wire _7000;
    wire _7002;
    wire _7006;
    wire _7009;
    wire [7:0] _7010;
    wire [7:0] _7011;
    wire [7:0] _303;
    reg [7:0] _5696;
    wire [5:0] _5697;
    wire [5:0] _7139;
    wire _7140;
    wire _7141;
    wire [9:0] _7134;
    wire _7136;
    wire _7137;
    wire _7019;
    wire _7020;
    wire [4:0] _7015;
    wire _7017;
    wire _7012;
    wire _7014;
    wire _7018;
    wire _7021;
    wire [7:0] _7022;
    wire [7:0] _7023;
    wire [7:0] _304;
    reg [7:0] _1930;
    wire _4966;
    wire _7133;
    wire _7138;
    wire _7142;
    wire [31:0] _7151;
    wire _1901;
    wire _1922;
    wire [31:0] _7152;
    wire _7034;
    wire _7035;
    wire [4:0] _7030;
    wire _7032;
    wire _7027;
    wire _7029;
    wire _7033;
    wire _7036;
    wire [7:0] _7037;
    wire [7:0] _7038;
    wire [7:0] _305;
    reg [7:0] _7026;
    wire [5:0] _7053;
    wire [5:0] _7048;
    wire [5:0] _7049;
    wire [5:0] _7050;
    wire [5:0] _7051;
    wire [5:0] _7042;
    wire [5:0] _7043;
    wire [5:0] _7044;
    wire [5:0] _7045;
    wire [5:0] _7046;
    wire [5:0] _7052;
    wire [5:0] _7054;
    wire [5:0] _7056;
    wire [5:0] _306;
    reg [5:0] g_left_0;
    wire _1973;
    wire _1974;
    wire _5059;
    wire _5058;
    wire _5060;
    wire _5061;
    wire [31:0] _7156;
    wire _1900;
    wire [31:0] _7157;
    wire [31:0] _7158;
    wire _7067;
    wire _7068;
    wire [4:0] _7063;
    wire _7065;
    wire _7060;
    wire _7062;
    wire _7066;
    wire _7069;
    wire [7:0] _7070;
    wire [7:0] _7071;
    wire [7:0] _307;
    reg [7:0] _7059;
    wire _7082;
    wire _7083;
    wire [4:0] _7078;
    wire _7080;
    wire _7075;
    wire _7077;
    wire _7081;
    wire _7084;
    wire [7:0] _7085;
    wire [7:0] _7086;
    wire [7:0] _308;
    reg [7:0] _7074;
    wire _7097;
    wire _7098;
    wire [4:0] _7093;
    wire _7095;
    wire _7090;
    wire _7092;
    wire _7096;
    wire _7099;
    wire [7:0] _7100;
    wire [7:0] _7101;
    wire [7:0] _309;
    reg [7:0] _7089;
    wire _7112;
    wire _7113;
    wire [4:0] _7108;
    wire _7110;
    wire _7105;
    wire _7107;
    wire _7111;
    wire _7114;
    wire [7:0] _7115;
    wire [7:0] _7116;
    wire [7:0] _310;
    reg [7:0] _7104;
    wire [31:0] _7126;
    wire _7123;
    wire _7124;
    wire [31:0] _7127;
    wire [30:0] _7120;
    wire [31:0] _7122;
    wire [31:0] _7128;
    wire [30:0] _7117;
    wire [31:0] _7119;
    wire [31:0] _7129;
    wire [31:0] _7130;
    wire [31:0] _7131;
    wire [31:0] _7132;
    wire [31:0] _7159;
    wire [31:0] _7161;
    wire [31:0] _7163;
    wire [31:0] _311;
    reg [31:0] g_crc_0;
    wire _5065;
    wire _5067;
    wire _5534;
    wire _5535;
    wire _7164;
    wire _7165;
    wire _7167;
    wire _7169;
    wire _312;
    reg g_last_0;
    wire _4130;
    wire _4127;
    wire _4131;
    wire _7171;
    wire _7172;
    wire _7173;
    wire _7175;
    wire _313;
    reg g_prev_0;
    wire _4124;
    wire _7176;
    wire _7177;
    wire _314;
    reg _4120;
    wire _4116;
    wire _7179;
    wire _7181;
    wire _7183;
    wire _315;
    reg _4114;
    wire _4110;
    wire _4111;
    wire _4115;
    wire _4117;
    wire _4121;
    wire _4109;
    wire _4125;
    wire _4132;
    wire _4133;
    wire _4134;
    wire [15:0] _7194;
    wire [15:0] _7185;
    wire [15:0] _7186;
    wire [15:0] _7187;
    wire [15:0] _7188;
    wire [15:0] _7189;
    wire [15:0] _7195;
    wire [15:0] _7197;
    wire [15:0] _316;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1968;
    wire _1975;
    wire [2:0] _7214;
    wire [2:0] _7215;
    wire [2:0] _7233;
    wire [2:0] _7235;
    wire [2:0] _317;
    reg [2:0] g_run_0;
    wire _1898;
    wire _7243;
    wire _7244;
    wire [4:0] _7239;
    wire _7241;
    wire _7236;
    wire _7238;
    wire _7242;
    wire _7245;
    wire [7:0] _7246;
    wire [7:0] _7247;
    wire [7:0] _318;
    reg [7:0] _1889;
    wire [1:0] _1890;
    wire _1892;
    wire _1893;
    wire _1899;
    wire _3980;
    wire _3981;
    wire _3984;
    wire _1882;
    wire _1883;
    reg _1879;
    wire _1880;
    wire _1872;
    wire _1871;
    wire _1870;
    wire _1869;
    wire _1868;
    wire _1867;
    wire _1866;
    wire _1865;
    wire [2:0] _1864;
    reg _1873;
    reg _1876;
    wire _1881;
    wire _1863;
    wire _1884;
    wire _1963;
    wire _1838;
    wire _1839;
    wire _1960;
    wire _1959;
    wire _1961;
    wire _1964;
    wire _1965;
    wire _1966;
    wire _1957;
    wire _1956;
    wire _1958;
    wire _1967;
    wire _3985;
    wire _3991;
    wire _7248;
    wire _7249;
    wire _7250;
    wire _7254;
    wire _6061;
    wire _7256;
    wire _6074;
    wire _6072;
    wire _6075;
    wire _6076;
    wire _7258;
    wire _319;
    reg _2564;
    wire _7260;
    wire _320;
    wire _1952;
    wire _7268;
    wire _7269;
    wire [4:0] _7264;
    wire _7266;
    wire _7261;
    wire _7263;
    wire _7267;
    wire _7270;
    wire [7:0] _7271;
    wire [7:0] _7272;
    wire [7:0] _321;
    reg [7:0] _1950;
    wire _1951;
    wire _1953;
    wire _1954;
    wire _1955;
    wire _5578;
    wire _5577;
    wire _5579;
    wire _5580;
    wire _5582;
    wire [15:0] _7283;
    wire [15:0] _7285;
    wire [15:0] _322;
    reg [15:0] g_ph_0;
    wire _1834;
    wire _1764;
    wire _1763;
    wire _1762;
    wire _1761;
    wire _1760;
    wire _1759;
    wire _1758;
    wire [7:0] _324;
    reg [7:0] _1756;
    wire _1757;
    reg _1765;
    reg _1768;
    wire _1769;
    wire _1788;
    wire _1789;
    wire _1837;
    wire [17:0] _1828;
    wire _1826;
    wire _1827;
    wire [18:0] _1829;
    wire [17:0] _1824;
    wire [14:0] _1815;
    wire [15:0] _1816;
    reg [15:0] _1819;
    wire [18:0] _1821;
    wire _1822;
    wire _1823;
    wire [18:0] _1825;
    wire _1830;
    wire _7286;
    wire _7287;
    wire _7292;
    wire _7294;
    wire _325;
    reg g_hoff_0;
    wire _1771;
    wire [16:0] _1787;
    wire [18:0] _1793;
    wire _1794;
    wire _1795;
    wire [18:0] _1797;
    wire [17:0] _1749;
    wire [18:0] _1742;
    wire _7302;
    wire _7303;
    wire [4:0] _7298;
    wire _7300;
    wire _7295;
    wire _7297;
    wire _7301;
    wire _7304;
    wire [7:0] _7305;
    wire [7:0] _7306;
    wire [7:0] _326;
    reg [7:0] _1736;
    wire _7314;
    wire _7315;
    wire [4:0] _7310;
    wire _7312;
    wire _7307;
    wire _7309;
    wire _7313;
    wire _7316;
    wire [7:0] _7317;
    wire [7:0] _7318;
    wire [7:0] _327;
    reg [7:0] _1733;
    wire [15:0] _1737;
    wire [14:0] _1738;
    wire [18:0] _1740;
    wire [18:0] _1743;
    reg [18:0] _1746;
    wire _1747;
    wire _1748;
    wire [18:0] _1750;
    wire _1798;
    wire _1812;
    wire _824;
    wire _1728;
    wire _1727;
    wire _1729;
    wire _1813;
    wire _1831;
    wire _1833;
    wire _1859;
    wire [1:0] _1721;
    wire _1723;
    wire _1724;
    wire _1725;
    wire _1717;
    reg _1714;
    wire _1707;
    wire _1706;
    wire _1705;
    wire _1704;
    wire _1703;
    wire _1702;
    wire _1701;
    wire _1700;
    wire _7326;
    wire _7327;
    wire [4:0] _7322;
    wire _7324;
    wire _7319;
    wire _7321;
    wire _7325;
    wire _7328;
    wire [7:0] _7329;
    wire [7:0] _7330;
    wire [7:0] _328;
    reg [7:0] _1698;
    wire [2:0] _1699;
    reg _1708;
    reg _1711;
    wire _1715;
    wire _1716;
    wire _1718;
    wire _1726;
    wire _1862;
    wire _1695;
    wire _1885;
    wire _7338;
    wire _7339;
    wire [4:0] _7334;
    wire _7336;
    wire _7331;
    wire _7333;
    wire _7337;
    wire _7340;
    wire [7:0] _7341;
    wire [7:0] _7342;
    wire [7:0] _329;
    reg [7:0] _1692;
    wire _1693;
    wire _1689;
    wire _1694;
    wire _1886;
    wire [1:0] _7408;
    wire _1946;
    wire [1:0] _7410;
    wire _7040;
    wire [1:0] _7417;
    wire _4086;
    wire [1:0] _7424;
    wire [2:0] _2712;
    wire [2:0] _2711;
    wire [2:0] _2710;
    wire [2:0] _2709;
    reg [2:0] f_w_tx_pin;
    wire _2705;
    wire _2704;
    wire _2703;
    wire _2702;
    reg _2706;
    wire _7343;
    wire _7344;
    wire [2:0] _7346;
    wire [2:0] _330;
    wire _3827;
    wire _3828;
    wire [1:0] _7426;
    wire [1:0] _331;
    reg [1:0] g_mode_0;
    wire _1720;
    wire _2560;
    wire [1:0] _7427;
    wire [1:0] _332;
    wire _7435;
    wire _7436;
    wire [4:0] _7431;
    wire _7433;
    wire _7428;
    wire _7430;
    wire _7434;
    wire _7437;
    wire [7:0] _7438;
    wire _4243;
    wire _4244;
    wire [7:0] _7439;
    wire [7:0] _333;
    reg [7:0] _2344;
    wire _2345;
    wire _2529;
    wire _2533;
    wire _2535;
    wire _2540;
    wire _2545;
    wire f_pkt_tx_req0;
    wire _2549;
    wire f_pkt_g0;
    wire _7440;
    wire _7442;
    wire _7444;
    wire _7446;
    wire _334;
    reg _2002;
    wire _2526;
    wire [2:0] _7450;
    wire [2:0] _7451;
    wire [2:0] _7453;
    wire [2:0] _7454;
    wire [2:0] _335;
    reg [2:0] f_pf_n;
    wire _2029;
    wire _2030;
    wire _2025;
    wire _2031;
    wire f_fetch_rd;
    wire _2033;
    wire _2040;
    wire _2525;
    wire _2527;
    wire _2592;
    wire _2595;
    wire _2597;
    wire _2598;
    wire _2599;
    wire _2600;
    wire _2603;
    wire _7448;
    wire _7456;
    wire _7457;
    wire _336;
    reg f_pf_infl;
    wire _7461;
    wire [127:0] _7462;
    wire [127:0] _337;
    reg [127:0] f_shadow0;
    wire [2:0] _5381;
    wire [2:0] _5380;
    wire [2:0] _5382;
    wire [2:0] _5378;
    wire [2:0] _5377;
    wire [2:0] _5376;
    wire [2:0] _5375;
    reg [2:0] _5379;
    wire [2:0] f_a_rst;
    wire _7463;
    wire _7464;
    wire [15:0] _7474;
    wire [15:0] _7476;
    wire [15:0] _338;
    reg [15:0] _452;
    wire [1:0] _953;
    reg [15:0] _954;
    wire _956;
    wire _1047;
    wire [1:0] _435;
    wire [3:0] _436;
    wire [7:0] _437;
    wire [111:0] _921;
    wire [7:0] f_chgmask3;
    wire [111:0] _915;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7483;
    wire [7:0] _7484;
    wire [7:0] _7485;
    wire [7:0] f_watch;
    wire [7:0] _7480;
    wire [7:0] _7481;
    wire [7:0] _7486;
    wire _7477;
    wire _7478;
    wire [7:0] _7487;
    reg [7:0] _7490;
    wire [7:0] f_kept;
    wire [7:0] _438;
    reg [7:0] _432;
    wire [7:0] f_chg_now;
    wire _7492;
    wire [7:0] _7494;
    wire _7491;
    wire [7:0] _7495;
    wire [7:0] _7497;
    wire [7:0] _340;
    reg [7:0] f_changed;
    wire [7:0] _434;
    wire [7:0] f_changed_all;
    wire [7:0] _947;
    wire _949;
    wire _950;
    wire [7:0] f_chgmask1;
    wire _946;
    wire _951;
    wire [7:0] _940;
    wire [7:0] _938;
    wire [7:0] _342;
    reg [7:0] _413;
    reg [7:0] f_pins_s;
    wire [7:0] _939;
    wire [7:0] _941;
    wire _943;
    wire [111:0] _909;
    wire f_valid1;
    wire _944;
    wire _952;
    wire _1048;
    wire _1058;
    wire _1097;
    wire _1098;
    wire _1102;
    wire f_fire1;
    wire [1:0] _1274;
    wire [1:0] f_winner;
    reg [5:0] _7507;
    wire _7508;
    wire _7509;
    wire [5:0] _7510;
    wire [5:0] _7501;
    wire [5:0] _343;
    reg [5:0] _7500;
    wire [1:0] f_policy;
    wire _7504;
    wire [5:0] _7505;
    wire [5:0] _7506;
    wire [5:0] _7511;
    wire _7502;
    wire [5:0] _7512;
    wire [5:0] _7513;
    wire [5:0] _344;
    reg [5:0] _1500;
    wire [5:0] _4380;
    wire _4381;
    wire _4382;
    wire _4383;
    wire _4388;
    wire _4393;
    wire _4398;
    wire _4379;
    wire _4399;
    wire _4426;
    wire _7515;
    wire _5484;
    wire _5485;
    wire _5483;
    wire _5486;
    wire _7517;
    wire _345;
    reg f_pf_on;
    wire _7518;
    wire _7519;
    wire _346;
    reg _2012;
    wire [1:0] _7532;
    wire [3:0] _7528;
    wire _7530;
    wire _7525;
    wire _7526;
    wire _7523;
    wire _7521;
    wire _7522;
    wire _7524;
    wire _7527;
    wire _7531;
    wire [1:0] _7533;
    wire [1:0] _347;
    reg [1:0] _2008;
    wire _2009;
    wire _2013;
    wire _2004;
    wire _2005;
    wire _2014;
    wire _2018;
    wire _2023;
    wire _2669;
    wire _2659;
    wire _2660;
    wire f_entry_now;
    wire f_act_en;
    wire _7535;
    wire [15:0] _7545;
    wire [15:0] _7547;
    wire [15:0] _348;
    reg [15:0] f_clk0;
    wire [1:0] _2911;
    reg [15:0] _2912;
    wire [15:0] _2910;
    wire _2913;
    wire [63:0] _507;
    wire _2908;
    wire _2906;
    wire _2907;
    wire _2909;
    wire _2914;
    wire _2919;
    wire _2941;
    wire f_viol_now;
    wire [2:0] _7553;
    wire [2:0] _7556;
    wire _7549;
    wire [2:0] _7557;
    wire _7548;
    wire [2:0] _7562;
    wire [2:0] _7564;
    wire [2:0] _349;
    reg [2:0] f_beat_r;
    wire _467;
    wire f_in_fetch;
    wire _468;
    wire [127:0] _7569;
    wire _7565;
    wire [127:0] _7570;
    wire [127:0] _350;
    reg [127:0] _398;
    wire [511:0] f_rec;
    wire [111:0] _409;
    wire f_valid0;
    wire _423;
    wire _445;
    wire _757;
    wire _847;
    wire _894;
    wire f_in_eval;
    wire _895;
    wire _904;
    wire f_fire0;
    wire _1373;
    wire _1374;
    wire _1488;
    wire [1:0] _7834;
    wire _7819;
    wire [1:0] _7821;
    wire _7817;
    wire [1:0] _7835;
    wire _7816;
    wire [1:0] _7838;
    wire _7573;
    wire _7572;
    wire _7574;
    wire _7575;
    wire _351;
    reg _2657;
    wire [1:0] _7840;
    wire [5:0] _7578;
    wire _7577;
    wire [5:0] _7579;
    wire [5:0] _7580;
    wire [5:0] _352;
    reg [5:0] _2650;
    wire [6:0] _2651;
    wire _2652;
    wire [5:0] _7583;
    wire _7582;
    wire [5:0] _7584;
    wire [5:0] _7585;
    wire [5:0] _353;
    reg [5:0] _2645;
    wire gnd;
    wire [6:0] _2646;
    wire _2647;
    wire _2653;
    wire [7:0] _7592;
    wire [7:0] _7593;
    wire [7:0] _354;
    reg [7:0] _7588;
    wire [7:0] _7600;
    wire [7:0] _7601;
    wire [7:0] _355;
    reg [7:0] _7596;
    wire [7:0] _7608;
    wire [7:0] _7609;
    wire [7:0] _356;
    reg [7:0] _7604;
    wire [7:0] _7616;
    wire [7:0] _7617;
    wire [7:0] _357;
    reg [7:0] _7612;
    wire [31:0] _7805;
    wire [31:0] _7803;
    wire [31:0] _7732;
    wire [30:0] _7730;
    wire [31:0] _7731;
    wire [31:0] _7733;
    wire [30:0] _7727;
    wire [31:0] _7728;
    wire [30:0] _7720;
    wire [31:0] _7721;
    wire [31:0] _7723;
    wire [30:0] _7717;
    wire [31:0] _7718;
    wire [30:0] _7710;
    wire [31:0] _7711;
    wire [31:0] _7713;
    wire [30:0] _7707;
    wire [31:0] _7708;
    wire [30:0] _7700;
    wire [31:0] _7701;
    wire [31:0] _7703;
    wire [30:0] _7697;
    wire [31:0] _7698;
    wire [30:0] _7690;
    wire [31:0] _7691;
    wire [31:0] _7693;
    wire [30:0] _7687;
    wire [31:0] _7688;
    wire [30:0] _7680;
    wire [31:0] _7681;
    wire [31:0] _7683;
    wire [30:0] _7677;
    wire [31:0] _7678;
    wire [30:0] _7670;
    wire [31:0] _7671;
    wire [31:0] _7673;
    wire [30:0] _7667;
    wire [31:0] _7668;
    wire [30:0] _7660;
    wire [31:0] _7661;
    wire [31:0] _7663;
    wire [30:0] _7657;
    wire [31:0] _7658;
    wire [7:0] _7651;
    wire [7:0] _7650;
    wire [7:0] _7649;
    wire [7:0] _7648;
    wire [7:0] _7647;
    wire [7:0] _7646;
    wire [7:0] _7645;
    wire [7:0] _7644;
    wire [7:0] _7643;
    wire [7:0] _7642;
    wire [7:0] _7641;
    wire [7:0] _7640;
    wire [7:0] _7639;
    wire [7:0] _7638;
    wire [7:0] _7637;
    wire [127:0] _359;
    wire [7:0] _7636;
    wire [3:0] _7633;
    wire [3:0] _7635;
    reg [7:0] _7652;
    wire [31:0] _7653;
    wire _7630;
    wire _7631;
    wire [31:0] _7735;
    wire [31:0] _7628;
    wire [31:0] _7736;
    wire [31:0] _360;
    reg [31:0] _7626;
    wire [31:0] _7654;
    wire _7655;
    wire [31:0] _7664;
    wire _7665;
    wire [31:0] _7674;
    wire _7675;
    wire [31:0] _7684;
    wire _7685;
    wire [31:0] _7694;
    wire _7695;
    wire [31:0] _7704;
    wire _7705;
    wire [31:0] _7714;
    wire _7715;
    wire [31:0] _7724;
    wire _7725;
    wire [31:0] _7734;
    wire [31:0] _7804;
    wire f_sw_match;
    wire _7807;
    wire _7809;
    wire _2038;
    wire _2037;
    wire f_store_we;
    wire _7797;
    wire _7798;
    wire _7800;
    wire _7802;
    wire [6:0] _1669;
    wire _7749;
    wire [6:0] _7743;
    wire [6:0] _7744;
    wire [6:0] _7745;
    wire [6:0] _361;
    reg [6:0] _7739;
    wire _7747;
    wire _7750;
    wire [6:0] _7752;
    wire [6:0] _7753;
    wire [6:0] _362;
    reg [6:0] _1670;
    wire [12:0] _1672;
    wire [12:0] _7756;
    wire [12:0] _7757;
    wire [12:0] _7755;
    wire [12:0] _7758;
    wire [12:0] _363;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7793;
    wire [3:0] _7740;
    wire _7742;
    wire _7761;
    wire _7762;
    wire _364;
    reg _4169;
    wire f_spec_we;
    wire [3:0] _7589;
    wire _7591;
    wire _7765;
    wire [3:0] _7597;
    wire _7599;
    wire _7767;
    wire [3:0] _7605;
    wire _7607;
    wire _7769;
    wire [3:0] _7613;
    wire _7615;
    wire _7771;
    wire _4011;
    wire _4008;
    wire _4009;
    wire _4006;
    wire _4007;
    wire _4010;
    wire _4012;
    wire _7772;
    wire _365;
    reg _7787;
    wire [3:0] _2608;
    wire _2610;
    wire _7775;
    wire _1643;
    wire _1644;
    wire _7776;
    wire _366;
    reg _2036;
    wire _7784;
    wire _7788;
    wire _7789;
    wire _7790;
    wire _7795;
    wire _7622;
    wire _7779;
    wire _7778;
    wire _7780;
    wire _7781;
    wire _367;
    reg _7620;
    wire _7621;
    wire _7623;
    wire _7783;
    wire _7796;
    wire _368;
    reg f_sweeping;
    wire _7810;
    wire _369;
    reg f_image_valid;
    wire _7813;
    wire [3:0] _3923;
    wire _7812;
    wire _7814;
    wire _3919;
    wire _3920;
    wire _3916;
    wire _3917;
    wire _3914;
    wire _1540;
    wire _1535;
    wire _1541;
    wire _3915;
    wire _3918;
    wire _3921;
    wire _7815;
    wire _370;
    reg _2638;
    wire _2642;
    wire _2654;
    wire [1:0] _7842;
    wire [1:0] _371;
    reg [1:0] _393;
    wire _1608;
    wire _2901;
    wire _372;
    wire [7:0] _7909;
    wire [3:0] _7906;
    reg [7:0] _7923;
    wire _7905;
    wire [7:0] _7941;
    wire _7904;
    wire [7:0] _7964;
    wire _7902;
    wire [12:0] _7861;
    wire [15:0] _7863;
    wire [15:0] _7860;
    wire [2:0] _7855;
    wire _7857;
    wire _7854;
    wire _7858;
    wire [15:0] _7864;
    wire [7:0] _7850;
    wire [15:0] _7851;
    wire [7:0] _7847;
    wire [15:0] _7848;
    wire _7846;
    wire [15:0] _7849;
    wire _7844;
    wire [15:0] _7852;
    wire [15:0] _7865;
    wire [15:0] _7866;
    wire [15:0] _373;
    reg [15:0] _1628;
    wire _7901;
    wire _7903;
    wire [7:0] _7986;
    wire [2:0] _1542;
    reg [7:0] _8010;
    wire _375;
    reg _1554;
    reg _1557;
    wire [6:0] _7867;
    wire [6:0] _7868;
    wire [6:0] _376;
    reg [6:0] _1551;
    wire [7:0] _1558;
    wire _7874;
    wire [7:0] _7875;
    wire [7:0] _7876;
    wire [7:0] _7878;
    wire [7:0] _377;
    reg [7:0] _1538;
    wire _1539;
    wire [1:0] _7883;
    wire _7880;
    wire _7881;
    wire [1:0] _7884;
    wire _1528;
    wire _1529;
    wire [1:0] _7885;
    wire [1:0] _7887;
    wire [1:0] _378;
    reg [1:0] _1532;
    wire _1534;
    wire _7899;
    wire [7:0] _8011;
    wire [6:0] _7896;
    wire [7:0] _7898;
    wire [2:0] _7889;
    wire _1522;
    wire _1518;
    wire _1523;
    wire [2:0] _7890;
    wire [2:0] _7892;
    wire [2:0] _379;
    reg [2:0] _1526;
    wire _4152;
    wire [7:0] _8012;
    reg _1521;
    wire _381;
    reg _1514;
    reg _1517;
    wire _4145;
    wire _4146;
    wire _4147;
    wire [7:0] _8013;
    wire _7871;
    reg _7870;
    wire _7872;
    wire [7:0] _8017;
    wire [7:0] _382;
    reg [7:0] _7895;
    wire _8018;
    wire vdd;
    wire _384;
    wire _386;
    wire _388;
    reg _1508;
    reg _1510;
    wire _1511;
    wire _8019;
    assign _1598 = _61[11:0];
    assign _1595 = _1588 < _1585;
    assign _1596 = _1570 & _1595;
    assign _1597 = _1596 ? _1585 : _1588;
    assign _1599 = _1597 < _1598;
    assign _1600 = _1599 ? _1598 : _1597;
    assign _1601 = _1581 ? _1597 : _1600;
    assign _1587 = 12'b000000000000;
    assign _1366 = 12'b111111111111;
    assign _1363 = _1361[11:0];
    assign _1360 = 13'b0000000000000;
    assign _1357 = 10'b0000000000;
    assign _1358 = { _1357,
                     _1354 };
    assign _1359 = _1350 - _1358;
    assign _1353 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1333 = f_adjage0;
        1:
            _1333 = f_adjage1;
        2:
            _1333 = f_adjage2;
        default:
            _1333 = f_adjage3;
        endcase
    end
    assign _1 = _1333;
    always @(posedge _386) begin
        if (_384)
            _1354 <= _1353;
        else
            _1354 <= _1;
    end
    assign _1355 = { _1357,
                     _1354 };
    assign _1340 = 13'b1111111111111;
    assign _1339 = _1337[12:0];
    assign _1334 = 16'b0001111111111111;
    assign _1338 = _1334 < _1337;
    assign _1341 = _1338 ? _1340 : _1339;
    assign _2 = _1341;
    always @(posedge _386) begin
        if (_384)
            _1350 <= _1360;
        else
            _1350 <= _2;
    end
    assign _1356 = _1350 < _1355;
    assign _1361 = _1356 ? _1360 : _1359;
    assign _1347 = 13'b0111111111111;
    assign _1362 = _1347 < _1361;
    assign _1365 = _1362 ? _1366 : _1363;
    assign _1345 = 1'b0;
    assign _1342 = 16'b1111111111111111;
    assign _1343 = _1337 == _1342;
    assign _3 = _1343;
    always @(posedge _386) begin
        if (_384)
            _1346 <= _1345;
        else
            _1346 <= _3;
    end
    assign _1367 = _1346 ? _1366 : _1365;
    assign _4 = _1367;
    always @(posedge _386) begin
        if (_384)
            _1588 <= _1587;
        else
            _1588 <= _4;
    end
    assign _1370 = _1337[11:0];
    always @* begin
        case (f_winner)
        0:
            _1336 = _446;
        1:
            _1336 = _953;
        2:
            _1336 = _1119;
        default:
            _1336 = _1335;
        endcase
    end
    always @* begin
        case (_1336)
        0:
            _1337 = f_clk0;
        1:
            _1337 = _452;
        2:
            _1337 = _455;
        default:
            _1337 = _455;
        endcase
    end
    assign _1368 = 16'b0000111111111111;
    assign _1369 = _1368 < _1337;
    assign _1372 = _1369 ? _1366 : _1370;
    assign _5 = _1372;
    always @(posedge _386) begin
        if (_384)
            _1585 <= _1587;
        else
            _1585 <= _5;
    end
    assign _1589 = _1585 < _1588;
    assign _1590 = _1570 & _1589;
    assign _1591 = _1590 ? _1585 : _1588;
    assign _1582 = _61[23:12];
    assign _1592 = _1582 < _1591;
    assign _1593 = _1592 ? _1582 : _1591;
    assign _1580 = 8'b00000000;
    assign _1581 = _1565 == _1580;
    assign _1594 = _1581 ? _1591 : _1593;
    assign _1578 = 8'b11111111;
    assign _1577 = _1575[7:0];
    assign _1572 = 2'b10;
    assign _1571 = 2'b01;
    assign _1505 = _1501 == _1504;
    assign _1497 = _1493 & _1496;
    assign _1506 = _1497 & _1505;
    assign _6 = _1506;
    always @(posedge _386) begin
        if (_384)
            _1570 <= _1345;
        else
            _1570 <= _6;
    end
    assign _1573 = _1570 ? _1572 : _1571;
    assign _1567 = 7'b0000000;
    assign _1574 = { _1567,
                     _1573 };
    assign _1565 = _61[31:24];
    assign _1566 = { gnd,
                     _1565 };
    assign _1575 = _1566 + _1574;
    assign _1576 = _1575[8:8];
    assign _1579 = _1576 ? _1578 : _1577;
    assign _1602 = { _1579,
                     _1594,
                     _1601 };
    assign _1547 = 32'b00000000000000000000000000000000;
    assign _1559 = _1548[31:8];
    assign _1560 = { _1558,
                     _1559 };
    assign _1561 = _1545 ? _1560 : _1548;
    assign _7 = _1561;
    always @(posedge _386) begin
        if (_384)
            _1548 <= _1547;
        else
            _1548 <= _7;
    end
    assign _1603 = _1564 ? _1602 : _1548;
    assign _1619 = _1564 | f_host_cov_we;
    assign _1617 = ~ f_sweeping;
    assign _1612 = ~ _1496;
    assign _1610 = ~ _1564;
    assign _1609 = _1606 & _1608;
    assign _1611 = _1609 & _1610;
    assign _1613 = _1611 & _1612;
    assign f_host_cov_we = _1613 & _1617;
    assign _1621 = ~ f_host_cov_we;
    assign _1620 = ~ _1564;
    assign _1622 = _1620 & _1621;
    assign _11 = _1504;
    always @(posedge _386) begin
        if (_384)
            _1640 <= _1580;
        else
            _1640 <= _11;
    end
    assign _1632 = _1628[9:2];
    assign _1633 = _1631 ? _1632 : _1625;
    assign _1634 = _1545 ? _1633 : _1625;
    assign _12 = _1634;
    always @(posedge _386) begin
        if (_384)
            _1625 <= _1580;
        else
            _1625 <= _12;
    end
    assign _1635 = _1628[9:2];
    assign _1636 = _1606 ? _1625 : _1635;
    assign _1637 = _1496 ? _1504 : _1636;
    assign _1641 = _1564 ? _1640 : _1637;
    assign _1646 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1648 = _1647[127:8];
    assign _1649 = { _1558,
                     _1648 };
    assign _1650 = _1644 ? _1649 : _1647;
    assign _14 = _1650;
    always @(posedge _386) begin
        if (_384)
            _1647 <= _1646;
        else
            _1647 <= _14;
    end
    assign _2519 = _359[7:0];
    assign _2517 = 4'b0000;
    assign _2516 = _2439[3:0];
    assign _2518 = _2516 == _2517;
    assign _2520 = _2518 ? _2444 : _2519;
    assign _2514 = _359[15:8];
    assign _2512 = 4'b0001;
    assign _2511 = _2439[3:0];
    assign _2513 = _2511 == _2512;
    assign _2515 = _2513 ? _2444 : _2514;
    assign _2509 = _359[23:16];
    assign _2507 = 4'b0010;
    assign _2506 = _2439[3:0];
    assign _2508 = _2506 == _2507;
    assign _2510 = _2508 ? _2444 : _2509;
    assign _2504 = _359[31:24];
    assign _2502 = 4'b0011;
    assign _2501 = _2439[3:0];
    assign _2503 = _2501 == _2502;
    assign _2505 = _2503 ? _2444 : _2504;
    assign _2499 = _359[39:32];
    assign _2497 = 4'b0100;
    assign _2496 = _2439[3:0];
    assign _2498 = _2496 == _2497;
    assign _2500 = _2498 ? _2444 : _2499;
    assign _2494 = _359[47:40];
    assign _2492 = 4'b0101;
    assign _2491 = _2439[3:0];
    assign _2493 = _2491 == _2492;
    assign _2495 = _2493 ? _2444 : _2494;
    assign _2489 = _359[55:48];
    assign _2487 = 4'b0110;
    assign _2486 = _2439[3:0];
    assign _2488 = _2486 == _2487;
    assign _2490 = _2488 ? _2444 : _2489;
    assign _2484 = _359[63:56];
    assign _2482 = 4'b0111;
    assign _2481 = _2439[3:0];
    assign _2483 = _2481 == _2482;
    assign _2485 = _2483 ? _2444 : _2484;
    assign _2479 = _359[71:64];
    assign _2477 = 4'b1000;
    assign _2476 = _2439[3:0];
    assign _2478 = _2476 == _2477;
    assign _2480 = _2478 ? _2444 : _2479;
    assign _2474 = _359[79:72];
    assign _2472 = 4'b1001;
    assign _2471 = _2439[3:0];
    assign _2473 = _2471 == _2472;
    assign _2475 = _2473 ? _2444 : _2474;
    assign _2469 = _359[87:80];
    assign _2467 = 4'b1010;
    assign _2466 = _2439[3:0];
    assign _2468 = _2466 == _2467;
    assign _2470 = _2468 ? _2444 : _2469;
    assign _2464 = _359[95:88];
    assign _2462 = 4'b1011;
    assign _2461 = _2439[3:0];
    assign _2463 = _2461 == _2462;
    assign _2465 = _2463 ? _2444 : _2464;
    assign _2459 = _359[103:96];
    assign _2457 = 4'b1100;
    assign _2456 = _2439[3:0];
    assign _2458 = _2456 == _2457;
    assign _2460 = _2458 ? _2444 : _2459;
    assign _2454 = _359[111:104];
    assign _2452 = 4'b1101;
    assign _2451 = _2439[3:0];
    assign _2453 = _2451 == _2452;
    assign _2455 = _2453 ? _2444 : _2454;
    assign _2449 = _359[119:112];
    assign _2447 = 4'b1110;
    assign _2446 = _2439[3:0];
    assign _2448 = _2446 == _2447;
    assign _2450 = _2448 ? _2444 : _2449;
    assign _1657 = _1653 ? _1558 : _1656;
    assign _15 = _1657;
    always @(posedge _386) begin
        if (_384)
            _1656 <= _1580;
        else
            _1656 <= _15;
    end
    assign _1684 = _1680 ? _1656 : _1683;
    assign _16 = _1684;
    always @(posedge _386) begin
        if (_384)
            _1683 <= _1580;
        else
            _1683 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2081 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _2081;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wd1 <= _1580;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2429 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2429;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wd0 <= _1580;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_2045)
        0:
            _2444 = f_pkt_wd0;
        1:
            _2444 = f_pkt_wd1;
        2:
            _2444 = _1683;
        default:
            _2444 = _1683;
        endcase
    end
    assign _2443 = _359[127:120];
    assign _2441 = 4'b1111;
    assign _2440 = _2439[3:0];
    assign _2442 = _2440 == _2441;
    assign _2445 = _2442 ? _2444 : _2443;
    assign _2521 = { _2445,
                     _2450,
                     _2455,
                     _2460,
                     _2465,
                     _2470,
                     _2475,
                     _2480,
                     _2485,
                     _2490,
                     _2495,
                     _2500,
                     _2505,
                     _2510,
                     _2515,
                     _2520 };
    assign _2522 = f_store_we ? _1647 : _2521;
    assign _2523 = f_store_we | f_rmw_go;
    assign _2577 = f_pkt_g0 | f_pkt_g1;
    assign _2588 = _2577 | f_pkt_gh;
    assign _2524 = f_fetch_rd | f_sweeping;
    assign _2589 = _2524 | _2588;
    assign _2604 = _2589 | _2603;
    assign _2632 = f_pf_n[1:0];
    assign _2631 = f_beat_r[1:0];
    assign f_beat = _2023 ? _2632 : _2631;
    assign _2634 = { _1500,
                     f_beat };
    assign _2629 = f_sw_cnt[11:4];
    assign _2611 = _1628[11:4];
    assign _2612 = _2610 ? _2611 : _2607;
    assign _2613 = _1644 ? _2612 : _2607;
    assign _24 = _2613;
    always @(posedge _386) begin
        if (_384)
            _2607 <= _1580;
        else
            _2607 <= _24;
    end
    assign _2622 = f_pf_n[1:0];
    assign _2623 = { f_pf_loc,
                     _2622 };
    assign _2621 = _2620[11:4];
    assign _2624 = _2603 ? _2623 : _2621;
    assign _2625 = f_store_we ? _2607 : _2624;
    assign _2630 = f_sweeping ? _2629 : _2625;
    assign _2635 = f_fetch_rd ? _2634 : _2630;
    assign _2849 = _2758 & _2848;
    assign _2850 = ~ _2849;
    assign _2696 = f_shadow0[23:16];
    assign _2695 = _507[23:16];
    assign _2697 = _2023 ? _2696 : _2695;
    assign _2693 = _921[86:79];
    assign _2692 = _915[86:79];
    assign _2691 = _909[86:79];
    assign _2690 = _409[86:79];
    always @* begin
        case (f_winner)
        0:
            _2694 = _2690;
        1:
            _2694 = _2691;
        2:
            _2694 = _2692;
        default:
            _2694 = _2693;
        endcase
    end
    assign _2698 = f_entry_now ? _2697 : _2694;
    assign _2699 = _2698 & f_a_mask;
    assign _2688 = ~ f_a_mask;
    assign _2689 = f_poe & _2688;
    assign _2700 = _2689 | _2699;
    assign _2750 = _2700 | _2749;
    assign _2751 = _2675 ? _2750 : f_poe;
    assign _2753 = _2657 ? _1580 : _2751;
    assign _2755 = _2654 ? _1580 : _2753;
    assign _26 = _2755;
    always @(posedge _386) begin
        if (_384)
            f_poe <= _1580;
        else
            f_poe <= _26;
    end
    assign _2851 = f_poe & _2850;
    assign _2887 = ~ _2758;
    assign _2846 = f_lane1_out & _2840;
    assign _2845 = ~ f_lane1_out;
    assign _2843 = ~ f_lane0_out;
    assign _2844 = _2843 & _2840;
    assign _2842 = f_lane0_out & _2840;
    assign _2841 = ~ f_lane0_out;
    assign _2840 = f_pout[0:0];
    assign _2839 = _2768[2:0];
    always @* begin
        case (_2839)
        0:
            _2847 = _2840;
        1:
            _2847 = f_lane0_out;
        2:
            _2847 = _2841;
        3:
            _2847 = _2842;
        4:
            _2847 = _2844;
        5:
            _2847 = f_lane1_out;
        6:
            _2847 = _2845;
        default:
            _2847 = _2846;
        endcase
    end
    assign _2837 = f_lane1_out & _2831;
    assign _2836 = ~ f_lane1_out;
    assign _2834 = ~ f_lane0_out;
    assign _2835 = _2834 & _2831;
    assign _2833 = f_lane0_out & _2831;
    assign _2832 = ~ f_lane0_out;
    assign _2831 = f_pout[1:1];
    assign _2830 = _2768[5:3];
    always @* begin
        case (_2830)
        0:
            _2838 = _2831;
        1:
            _2838 = f_lane0_out;
        2:
            _2838 = _2832;
        3:
            _2838 = _2833;
        4:
            _2838 = _2835;
        5:
            _2838 = f_lane1_out;
        6:
            _2838 = _2836;
        default:
            _2838 = _2837;
        endcase
    end
    assign _2828 = f_lane1_out & _2822;
    assign _2827 = ~ f_lane1_out;
    assign _2825 = ~ f_lane0_out;
    assign _2826 = _2825 & _2822;
    assign _2824 = f_lane0_out & _2822;
    assign _2823 = ~ f_lane0_out;
    assign _2822 = f_pout[2:2];
    assign _2821 = _2768[8:6];
    always @* begin
        case (_2821)
        0:
            _2829 = _2822;
        1:
            _2829 = f_lane0_out;
        2:
            _2829 = _2823;
        3:
            _2829 = _2824;
        4:
            _2829 = _2826;
        5:
            _2829 = f_lane1_out;
        6:
            _2829 = _2827;
        default:
            _2829 = _2828;
        endcase
    end
    assign _2819 = f_lane1_out & _2813;
    assign _2818 = ~ f_lane1_out;
    assign _2816 = ~ f_lane0_out;
    assign _2817 = _2816 & _2813;
    assign _2815 = f_lane0_out & _2813;
    assign _2814 = ~ f_lane0_out;
    assign _2813 = f_pout[3:3];
    assign _2812 = _2768[11:9];
    always @* begin
        case (_2812)
        0:
            _2820 = _2813;
        1:
            _2820 = f_lane0_out;
        2:
            _2820 = _2814;
        3:
            _2820 = _2815;
        4:
            _2820 = _2817;
        5:
            _2820 = f_lane1_out;
        6:
            _2820 = _2818;
        default:
            _2820 = _2819;
        endcase
    end
    assign _2810 = f_lane1_out & _2804;
    assign _2809 = ~ f_lane1_out;
    assign _2807 = ~ f_lane0_out;
    assign _2808 = _2807 & _2804;
    assign _2806 = f_lane0_out & _2804;
    assign _2805 = ~ f_lane0_out;
    assign _2804 = f_pout[4:4];
    assign _2803 = _2768[14:12];
    always @* begin
        case (_2803)
        0:
            _2811 = _2804;
        1:
            _2811 = f_lane0_out;
        2:
            _2811 = _2805;
        3:
            _2811 = _2806;
        4:
            _2811 = _2808;
        5:
            _2811 = f_lane1_out;
        6:
            _2811 = _2809;
        default:
            _2811 = _2810;
        endcase
    end
    assign _2801 = f_lane1_out & _2795;
    assign _2800 = ~ f_lane1_out;
    assign _2798 = ~ f_lane0_out;
    assign _2799 = _2798 & _2795;
    assign _2797 = f_lane0_out & _2795;
    assign _2796 = ~ f_lane0_out;
    assign _2795 = f_pout[5:5];
    assign _2794 = _2768[17:15];
    always @* begin
        case (_2794)
        0:
            _2802 = _2795;
        1:
            _2802 = f_lane0_out;
        2:
            _2802 = _2796;
        3:
            _2802 = _2797;
        4:
            _2802 = _2799;
        5:
            _2802 = f_lane1_out;
        6:
            _2802 = _2800;
        default:
            _2802 = _2801;
        endcase
    end
    assign _2792 = f_lane1_out & _2786;
    assign _2791 = ~ f_lane1_out;
    assign _2789 = ~ f_lane0_out;
    assign _2790 = _2789 & _2786;
    assign _2788 = f_lane0_out & _2786;
    assign _2787 = ~ f_lane0_out;
    assign _2786 = f_pout[6:6];
    assign _2785 = _2768[20:18];
    always @* begin
        case (_2785)
        0:
            _2793 = _2786;
        1:
            _2793 = f_lane0_out;
        2:
            _2793 = _2787;
        3:
            _2793 = _2788;
        4:
            _2793 = _2790;
        5:
            _2793 = f_lane1_out;
        6:
            _2793 = _2791;
        default:
            _2793 = _2792;
        endcase
    end
    assign _2783 = f_lane1_out & _2773;
    assign _2782 = ~ f_lane1_out;
    assign _2778 = ~ f_lane0_out;
    assign _2779 = _2778 & _2773;
    assign _2777 = f_lane0_out & _2773;
    assign _2776 = ~ f_lane0_out;
    assign _2878 = _2877[3:0];
    assign _2880 = { _2878,
                     _2517 };
    assign _2875 = 2'b00;
    assign _2874 = _2873[5:0];
    assign _2876 = { _2874,
                     _2875 };
    assign _2870 = f_tx_sr[6:0];
    assign _2872 = { _2870,
                     _1345 };
    assign _2869 = f_w_tx_pin[0:0];
    assign _2873 = _2869 ? _2872 : f_tx_sr;
    assign _2868 = f_w_tx_pin[1:1];
    assign _2877 = _2868 ? _2876 : _2873;
    assign _2867 = f_w_tx_pin[2:2];
    assign _2881 = _2867 ? _2880 : _2877;
    assign _2882 = _2881 & _2749;
    assign _2745 = _2744[3:0];
    assign _2747 = { _2745,
                     _2517 };
    assign _2741 = _2740[5:0];
    assign _2743 = { _2741,
                     _2875 };
    assign _2737 = _2736[6:0];
    assign _2739 = { _2737,
                     _1345 };
    assign _2734 = 8'b00001111;
    assign _2733 = 8'b00000011;
    assign _2732 = 8'b00000001;
    always @* begin
        case (_2731)
        0:
            _2736 = _2732;
        1:
            _2736 = _2733;
        2:
            _2736 = _2734;
        default:
            _2736 = _1578;
        endcase
    end
    assign _2716 = f_w_tx_pin[0:0];
    assign _2740 = _2716 ? _2739 : _2736;
    assign _2715 = f_w_tx_pin[1:1];
    assign _2744 = _2715 ? _2743 : _2740;
    assign _2714 = f_w_tx_pin[2:2];
    assign _2748 = _2714 ? _2747 : _2744;
    assign _2701 = ~ f_entry_now;
    assign f_a_tx_en = _2701 & _2706;
    assign _2749 = f_a_tx_en ? _2748 : _1580;
    assign _2865 = ~ _2749;
    assign _2860 = f_shadow0[15:8];
    assign _2859 = _507[15:8];
    assign _2861 = _2023 ? _2860 : _2859;
    assign _2857 = _921[78:71];
    assign _2856 = _915[78:71];
    assign _2855 = _909[78:71];
    assign _2854 = _409[78:71];
    always @* begin
        case (f_winner)
        0:
            _2858 = _2854;
        1:
            _2858 = _2855;
        2:
            _2858 = _2856;
        default:
            _2858 = _2857;
        endcase
    end
    assign _2862 = f_entry_now ? _2861 : _2858;
    assign _2863 = _2862 & f_a_mask;
    assign _2685 = f_shadow0[7:0];
    assign _2684 = _507[7:0];
    assign _2686 = _2023 ? _2685 : _2684;
    assign _2682 = _921[70:63];
    assign _2681 = _915[70:63];
    assign _2680 = _909[70:63];
    assign _2679 = _409[70:63];
    always @* begin
        case (f_winner)
        0:
            _2683 = _2679;
        1:
            _2683 = _2680;
        2:
            _2683 = _2681;
        default:
            _2683 = _2682;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2686 : _2683;
    assign _2852 = ~ f_a_mask;
    assign _2853 = f_pout & _2852;
    assign _2864 = _2853 | _2863;
    assign _2866 = _2864 & _2865;
    assign _2883 = _2866 | _2882;
    assign _2673 = _850 == _2875;
    assign f_drive = _2673 | _852;
    assign _2675 = f_act_en & f_drive;
    assign _2884 = _2675 ? _2883 : f_pout;
    assign _2886 = _2654 ? _1580 : _2884;
    assign _28 = _2886;
    always @(posedge _386) begin
        if (_384)
            f_pout <= _1580;
        else
            f_pout <= _28;
    end
    assign _2773 = f_pout[7:7];
    assign _2768 = { _2761,
                     _2764,
                     _2767 };
    assign _2769 = _2768[23:21];
    always @* begin
        case (_2769)
        0:
            _2784 = _2773;
        1:
            _2784 = f_lane0_out;
        2:
            _2784 = _2776;
        3:
            _2784 = _2777;
        4:
            _2784 = _2779;
        5:
            _2784 = f_lane1_out;
        6:
            _2784 = _2782;
        default:
            _2784 = _2783;
        endcase
    end
    assign _2848 = { _2784,
                     _2793,
                     _2802,
                     _2811,
                     _2820,
                     _2829,
                     _2838,
                     _2847 };
    assign _2888 = _2848 & _2887;
    always @(posedge _386) begin
        if (_384)
            _2932 <= _2875;
        else
            _2932 <= _2929;
    end
    assign _2939 = { _2932,
                     _2935,
                     _2938 };
    always @(posedge _386) begin
        if (_384)
            _2898 <= _1345;
        else
            _2898 <= _1488;
    end
    assign _2905 = { _2898,
                     _2900,
                     _2901,
                     _2904 };
    always @(posedge _386) begin
        if (_384)
            _2894 <= _2875;
        else
            _2894 <= f_winner;
    end
    assign _2891 = _1500[5:4];
    assign _2895 = { _2891,
                     _2894 };
    assign _2890 = _1500[3:0];
    assign _2889 = _1491[5:4];
    always @* begin
        case (_2889)
        0:
            _2940 = _2890;
        1:
            _2940 = _2895;
        2:
            _2940 = _2905;
        default:
            _2940 = _2939;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _2945 <= _1345;
        else
            _2945 <= f_viol_now;
    end
    assign _8015 = ~ _111;
    assign _8014 = ~ _112;
    assign _8016 = { _372,
                     _122,
                     _120,
                     _113,
                     _8014,
                     _8015,
                     _110,
                     _109 };
    assign _3001 = _2977 ? _3000 : _2980;
    assign _34 = _3001;
    always @(posedge _386) begin
        if (_384)
            _2980 <= _1580;
        else
            _2980 <= _34;
    end
    assign _35 = _2980;
    assign _8009 = _5960 ? _1580 : _35;
    assign _3216 = 5'b11111;
    assign _3217 = _36 == _3216;
    assign _3218 = _3005 & _3217;
    always @(posedge _386) begin
        if (_384)
            _3219 <= _1580;
        else
            if (_3218)
                _3219 <= _256;
    end
    assign _3210 = 5'b11110;
    assign _3211 = _36 == _3210;
    assign _3212 = _3005 & _3211;
    always @(posedge _386) begin
        if (_384)
            _3213 <= _1580;
        else
            if (_3212)
                _3213 <= _256;
    end
    assign _3204 = 5'b11101;
    assign _3205 = _36 == _3204;
    assign _3206 = _3005 & _3205;
    always @(posedge _386) begin
        if (_384)
            _3207 <= _1580;
        else
            if (_3206)
                _3207 <= _256;
    end
    assign _3198 = 5'b11100;
    assign _3199 = _36 == _3198;
    assign _3200 = _3005 & _3199;
    always @(posedge _386) begin
        if (_384)
            _3201 <= _1580;
        else
            if (_3200)
                _3201 <= _256;
    end
    assign _3192 = 5'b11011;
    assign _3193 = _36 == _3192;
    assign _3194 = _3005 & _3193;
    always @(posedge _386) begin
        if (_384)
            _3195 <= _1580;
        else
            if (_3194)
                _3195 <= _256;
    end
    assign _3186 = 5'b11010;
    assign _3187 = _36 == _3186;
    assign _3188 = _3005 & _3187;
    always @(posedge _386) begin
        if (_384)
            _3189 <= _1580;
        else
            if (_3188)
                _3189 <= _256;
    end
    assign _3180 = 5'b11001;
    assign _3181 = _36 == _3180;
    assign _3182 = _3005 & _3181;
    always @(posedge _386) begin
        if (_384)
            _3183 <= _1580;
        else
            if (_3182)
                _3183 <= _256;
    end
    assign _3174 = 5'b11000;
    assign _3175 = _36 == _3174;
    assign _3176 = _3005 & _3175;
    always @(posedge _386) begin
        if (_384)
            _3177 <= _1580;
        else
            if (_3176)
                _3177 <= _256;
    end
    assign _3168 = 5'b10111;
    assign _3169 = _36 == _3168;
    assign _3170 = _3005 & _3169;
    always @(posedge _386) begin
        if (_384)
            _3171 <= _1580;
        else
            if (_3170)
                _3171 <= _256;
    end
    assign _3162 = 5'b10110;
    assign _3163 = _36 == _3162;
    assign _3164 = _3005 & _3163;
    always @(posedge _386) begin
        if (_384)
            _3165 <= _1580;
        else
            if (_3164)
                _3165 <= _256;
    end
    assign _3156 = 5'b10101;
    assign _3157 = _36 == _3156;
    assign _3158 = _3005 & _3157;
    always @(posedge _386) begin
        if (_384)
            _3159 <= _1580;
        else
            if (_3158)
                _3159 <= _256;
    end
    assign _3150 = 5'b10100;
    assign _3151 = _36 == _3150;
    assign _3152 = _3005 & _3151;
    always @(posedge _386) begin
        if (_384)
            _3153 <= _1580;
        else
            if (_3152)
                _3153 <= _256;
    end
    assign _3144 = 5'b10011;
    assign _3145 = _36 == _3144;
    assign _3146 = _3005 & _3145;
    always @(posedge _386) begin
        if (_384)
            _3147 <= _1580;
        else
            if (_3146)
                _3147 <= _256;
    end
    assign _3138 = 5'b10010;
    assign _3139 = _36 == _3138;
    assign _3140 = _3005 & _3139;
    always @(posedge _386) begin
        if (_384)
            _3141 <= _1580;
        else
            if (_3140)
                _3141 <= _256;
    end
    assign _3132 = 5'b10001;
    assign _3133 = _36 == _3132;
    assign _3134 = _3005 & _3133;
    always @(posedge _386) begin
        if (_384)
            _3135 <= _1580;
        else
            if (_3134)
                _3135 <= _256;
    end
    assign _3126 = 5'b10000;
    assign _3127 = _36 == _3126;
    assign _3128 = _3005 & _3127;
    always @(posedge _386) begin
        if (_384)
            _3129 <= _1580;
        else
            if (_3128)
                _3129 <= _256;
    end
    assign _3120 = 5'b01111;
    assign _3121 = _36 == _3120;
    assign _3122 = _3005 & _3121;
    always @(posedge _386) begin
        if (_384)
            _3123 <= _1580;
        else
            if (_3122)
                _3123 <= _256;
    end
    assign _3114 = 5'b01110;
    assign _3115 = _36 == _3114;
    assign _3116 = _3005 & _3115;
    always @(posedge _386) begin
        if (_384)
            _3117 <= _1580;
        else
            if (_3116)
                _3117 <= _256;
    end
    assign _3108 = 5'b01101;
    assign _3109 = _36 == _3108;
    assign _3110 = _3005 & _3109;
    always @(posedge _386) begin
        if (_384)
            _3111 <= _1580;
        else
            if (_3110)
                _3111 <= _256;
    end
    assign _3102 = 5'b01100;
    assign _3103 = _36 == _3102;
    assign _3104 = _3005 & _3103;
    always @(posedge _386) begin
        if (_384)
            _3105 <= _1580;
        else
            if (_3104)
                _3105 <= _256;
    end
    assign _3096 = 5'b01011;
    assign _3097 = _36 == _3096;
    assign _3098 = _3005 & _3097;
    always @(posedge _386) begin
        if (_384)
            _3099 <= _1580;
        else
            if (_3098)
                _3099 <= _256;
    end
    assign _3090 = 5'b01010;
    assign _3091 = _36 == _3090;
    assign _3092 = _3005 & _3091;
    always @(posedge _386) begin
        if (_384)
            _3093 <= _1580;
        else
            if (_3092)
                _3093 <= _256;
    end
    assign _3084 = 5'b01001;
    assign _3085 = _36 == _3084;
    assign _3086 = _3005 & _3085;
    always @(posedge _386) begin
        if (_384)
            _3087 <= _1580;
        else
            if (_3086)
                _3087 <= _256;
    end
    assign _3078 = 5'b01000;
    assign _3079 = _36 == _3078;
    assign _3080 = _3005 & _3079;
    always @(posedge _386) begin
        if (_384)
            _3081 <= _1580;
        else
            if (_3080)
                _3081 <= _256;
    end
    assign _3072 = 5'b00111;
    assign _3073 = _36 == _3072;
    assign _3074 = _3005 & _3073;
    always @(posedge _386) begin
        if (_384)
            _3075 <= _1580;
        else
            if (_3074)
                _3075 <= _256;
    end
    assign _3066 = 5'b00110;
    assign _3067 = _36 == _3066;
    assign _3068 = _3005 & _3067;
    always @(posedge _386) begin
        if (_384)
            _3069 <= _1580;
        else
            if (_3068)
                _3069 <= _256;
    end
    assign _3060 = 5'b00101;
    assign _3061 = _36 == _3060;
    assign _3062 = _3005 & _3061;
    always @(posedge _386) begin
        if (_384)
            _3063 <= _1580;
        else
            if (_3062)
                _3063 <= _256;
    end
    assign _3054 = 5'b00100;
    assign _3055 = _36 == _3054;
    assign _3056 = _3005 & _3055;
    always @(posedge _386) begin
        if (_384)
            _3057 <= _1580;
        else
            if (_3056)
                _3057 <= _256;
    end
    assign _3048 = 5'b00011;
    assign _3049 = _36 == _3048;
    assign _3050 = _3005 & _3049;
    always @(posedge _386) begin
        if (_384)
            _3051 <= _1580;
        else
            if (_3050)
                _3051 <= _256;
    end
    assign _3042 = 5'b00010;
    assign _3043 = _36 == _3042;
    assign _3044 = _3005 & _3043;
    always @(posedge _386) begin
        if (_384)
            _3045 <= _1580;
        else
            if (_3044)
                _3045 <= _256;
    end
    assign _3036 = 5'b00001;
    assign _3037 = _36 == _3036;
    assign _3038 = _3005 & _3037;
    always @(posedge _386) begin
        if (_384)
            _3039 <= _1580;
        else
            if (_3038)
                _3039 <= _256;
    end
    assign _3030 = 5'b00000;
    assign _3012 = f_rx_rc[4:0];
    assign _3013 = _3011 + _3012;
    assign _3007 = _36 + _3036;
    assign _3008 = _3005 ? _3007 : _36;
    assign _3014 = _253 ? _3013 : _3008;
    always @(posedge _386) begin
        if (_384)
            _3017 <= _3030;
        else
            _3017 <= _3014;
    end
    assign _36 = _3017;
    assign _3031 = _36 == _3030;
    assign _3032 = _3005 & _3031;
    always @(posedge _386) begin
        if (_384)
            _3033 <= _1580;
        else
            if (_3032)
                _3033 <= _256;
    end
    assign _3026 = _3011 + _3036;
    assign _3027 = _3024 ? _3026 : _3011;
    assign _37 = _3027;
    always @(posedge _386) begin
        if (_384)
            _3011 <= _3030;
        else
            _3011 <= _37;
    end
    always @* begin
        case (_3011)
        0:
            _3220 = _3033;
        1:
            _3220 = _3039;
        2:
            _3220 = _3045;
        3:
            _3220 = _3051;
        4:
            _3220 = _3057;
        5:
            _3220 = _3063;
        6:
            _3220 = _3069;
        7:
            _3220 = _3075;
        8:
            _3220 = _3081;
        9:
            _3220 = _3087;
        10:
            _3220 = _3093;
        11:
            _3220 = _3099;
        12:
            _3220 = _3105;
        13:
            _3220 = _3111;
        14:
            _3220 = _3117;
        15:
            _3220 = _3123;
        16:
            _3220 = _3129;
        17:
            _3220 = _3135;
        18:
            _3220 = _3141;
        19:
            _3220 = _3147;
        20:
            _3220 = _3153;
        21:
            _3220 = _3159;
        22:
            _3220 = _3165;
        23:
            _3220 = _3171;
        24:
            _3220 = _3177;
        25:
            _3220 = _3183;
        26:
            _3220 = _3189;
        27:
            _3220 = _3195;
        28:
            _3220 = _3201;
        29:
            _3220 = _3207;
        30:
            _3220 = _3213;
        default:
            _3220 = _3219;
        endcase
    end
    assign _38 = _3220;
    assign _8006 = _112 ? _1580 : _38;
    assign _8000 = _59[47:40];
    assign _7999 = _59[39:32];
    assign _7998 = _59[31:24];
    assign _7997 = _59[23:16];
    assign _7996 = _59[15:8];
    assign _3760 = 3'b111;
    assign _3761 = _3227 == _3760;
    assign _3762 = _3224 & _3761;
    assign _3759 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _386) begin
        if (_384)
            _3763 <= _3759;
        else
            if (_3762)
                _3763 <= _57;
    end
    assign _3754 = 3'b110;
    assign _3755 = _3227 == _3754;
    assign _3756 = _3224 & _3755;
    always @(posedge _386) begin
        if (_384)
            _3757 <= _3759;
        else
            if (_3756)
                _3757 <= _57;
    end
    assign _3748 = 3'b101;
    assign _3749 = _3227 == _3748;
    assign _3750 = _3224 & _3749;
    always @(posedge _386) begin
        if (_384)
            _3751 <= _3759;
        else
            if (_3750)
                _3751 <= _57;
    end
    assign _3742 = 3'b100;
    assign _3743 = _3227 == _3742;
    assign _3744 = _3224 & _3743;
    always @(posedge _386) begin
        if (_384)
            _3745 <= _3759;
        else
            if (_3744)
                _3745 <= _57;
    end
    assign _3736 = 3'b011;
    assign _3737 = _3227 == _3736;
    assign _3738 = _3224 & _3737;
    always @(posedge _386) begin
        if (_384)
            _3739 <= _3759;
        else
            if (_3738)
                _3739 <= _57;
    end
    assign _3730 = 3'b010;
    assign _3731 = _3227 == _3730;
    assign _3732 = _3224 & _3731;
    always @(posedge _386) begin
        if (_384)
            _3733 <= _3759;
        else
            if (_3732)
                _3733 <= _57;
    end
    assign _3724 = 3'b001;
    assign _3725 = _3227 == _3724;
    assign _3726 = _3224 & _3725;
    always @(posedge _386) begin
        if (_384)
            _3727 <= _3759;
        else
            if (_3726)
                _3727 <= _57;
    end
    assign _3229 = _3227 + _3724;
    assign _3230 = _3224 ? _3229 : _3227;
    assign _39 = _3230;
    always @(posedge _386) begin
        if (_384)
            _3227 <= _1353;
        else
            _3227 <= _39;
    end
    assign _3719 = _3227 == _1353;
    assign _3720 = _3224 & _3719;
    assign _2927 = { _2919,
                     f_unexp_now };
    assign _2929 = f_amb_now ? _2875 : _2927;
    assign _3699 = _3589 - _3694;
    assign _3238 = 29'b00000000000000000000000000000;
    assign _3240 = 29'b00000000000000000000000000001;
    assign _3241 = ts_hi_m1_n - _3240;
    assign _3234 = ts_reg[2:0];
    assign _3236 = _3234 == _3760;
    assign _3242 = _3236 ? _3241 : ts_hi_m1_n;
    assign _40 = _3242;
    always @(posedge _386) begin
        if (_384)
            ts_hi_m1_n <= _3238;
        else
            ts_hi_m1_n <= _40;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3696 = ts_reg[31:3];
    assign _3260 = _3247 + _3724;
    assign _3256 = _3247 == _3760;
    assign _3257 = ~ _3256;
    assign _3254 = _898[0:0];
    assign _3258 = _3254 & _3257;
    assign _3261 = _3258 ? _3260 : _3247;
    assign _3251 = _898[0:0];
    assign _3252 = ~ _3251;
    assign _3249 = f_changed[0:0];
    assign _3248 = f_chg_now[0:0];
    assign _3250 = _3248 & _3249;
    assign _3253 = _3250 & _3252;
    assign _3263 = _3253 ? _3724 : _3261;
    assign _3244 = _393 == _1571;
    assign _3264 = _3244 ? _3263 : _3247;
    assign _41 = _3264;
    always @(posedge _386) begin
        if (_384)
            _3247 <= _1353;
        else
            _3247 <= _41;
    end
    assign _3687 = _898[0:0];
    assign _3689 = _3687 ? _3247 : _1353;
    assign _3281 = _3268 + _3724;
    assign _3277 = _3268 == _3760;
    assign _3278 = ~ _3277;
    assign _3275 = _898[1:1];
    assign _3279 = _3275 & _3278;
    assign _3282 = _3279 ? _3281 : _3268;
    assign _3272 = _898[1:1];
    assign _3273 = ~ _3272;
    assign _3270 = f_changed[1:1];
    assign _3269 = f_chg_now[1:1];
    assign _3271 = _3269 & _3270;
    assign _3274 = _3271 & _3273;
    assign _3284 = _3274 ? _3724 : _3282;
    assign _3265 = _393 == _1571;
    assign _3285 = _3265 ? _3284 : _3268;
    assign _42 = _3285;
    always @(posedge _386) begin
        if (_384)
            _3268 <= _1353;
        else
            _3268 <= _42;
    end
    assign _3684 = _898[1:1];
    assign _3686 = _3684 ? _3268 : _1353;
    assign _3690 = _3646 ? _3689 : _3686;
    assign _3302 = _3289 + _3724;
    assign _3298 = _3289 == _3760;
    assign _3299 = ~ _3298;
    assign _3296 = _898[2:2];
    assign _3300 = _3296 & _3299;
    assign _3303 = _3300 ? _3302 : _3289;
    assign _3293 = _898[2:2];
    assign _3294 = ~ _3293;
    assign _3291 = f_changed[2:2];
    assign _3290 = f_chg_now[2:2];
    assign _3292 = _3290 & _3291;
    assign _3295 = _3292 & _3294;
    assign _3305 = _3295 ? _3724 : _3303;
    assign _3286 = _393 == _1571;
    assign _3306 = _3286 ? _3305 : _3289;
    assign _43 = _3306;
    always @(posedge _386) begin
        if (_384)
            _3289 <= _1353;
        else
            _3289 <= _43;
    end
    assign _3680 = _898[2:2];
    assign _3682 = _3680 ? _3289 : _1353;
    assign _3323 = _3310 + _3724;
    assign _3319 = _3310 == _3760;
    assign _3320 = ~ _3319;
    assign _3317 = _898[3:3];
    assign _3321 = _3317 & _3320;
    assign _3324 = _3321 ? _3323 : _3310;
    assign _3314 = _898[3:3];
    assign _3315 = ~ _3314;
    assign _3312 = f_changed[3:3];
    assign _3311 = f_chg_now[3:3];
    assign _3313 = _3311 & _3312;
    assign _3316 = _3313 & _3315;
    assign _3326 = _3316 ? _3724 : _3324;
    assign _3307 = _393 == _1571;
    assign _3327 = _3307 ? _3326 : _3310;
    assign _44 = _3327;
    always @(posedge _386) begin
        if (_384)
            _3310 <= _1353;
        else
            _3310 <= _44;
    end
    assign _3677 = _898[3:3];
    assign _3679 = _3677 ? _3310 : _1353;
    assign _3683 = _3649 ? _3682 : _3679;
    assign _3691 = _3648 ? _3690 : _3683;
    assign _3344 = _3331 + _3724;
    assign _3340 = _3331 == _3760;
    assign _3341 = ~ _3340;
    assign _3338 = _898[4:4];
    assign _3342 = _3338 & _3341;
    assign _3345 = _3342 ? _3344 : _3331;
    assign _3335 = _898[4:4];
    assign _3336 = ~ _3335;
    assign _3333 = f_changed[4:4];
    assign _3332 = f_chg_now[4:4];
    assign _3334 = _3332 & _3333;
    assign _3337 = _3334 & _3336;
    assign _3347 = _3337 ? _3724 : _3345;
    assign _3328 = _393 == _1571;
    assign _3348 = _3328 ? _3347 : _3331;
    assign _45 = _3348;
    always @(posedge _386) begin
        if (_384)
            _3331 <= _1353;
        else
            _3331 <= _45;
    end
    assign _3672 = _898[4:4];
    assign _3674 = _3672 ? _3331 : _1353;
    assign _3365 = _3352 + _3724;
    assign _3361 = _3352 == _3760;
    assign _3362 = ~ _3361;
    assign _3359 = _898[5:5];
    assign _3363 = _3359 & _3362;
    assign _3366 = _3363 ? _3365 : _3352;
    assign _3356 = _898[5:5];
    assign _3357 = ~ _3356;
    assign _3354 = f_changed[5:5];
    assign _3353 = f_chg_now[5:5];
    assign _3355 = _3353 & _3354;
    assign _3358 = _3355 & _3357;
    assign _3368 = _3358 ? _3724 : _3366;
    assign _3349 = _393 == _1571;
    assign _3369 = _3349 ? _3368 : _3352;
    assign _46 = _3369;
    always @(posedge _386) begin
        if (_384)
            _3352 <= _1353;
        else
            _3352 <= _46;
    end
    assign _3669 = _898[5:5];
    assign _3671 = _3669 ? _3352 : _1353;
    assign _3675 = _3653 ? _3674 : _3671;
    assign _3386 = _3373 + _3724;
    assign _3382 = _3373 == _3760;
    assign _3383 = ~ _3382;
    assign _3380 = _898[6:6];
    assign _3384 = _3380 & _3383;
    assign _3387 = _3384 ? _3386 : _3373;
    assign _3377 = _898[6:6];
    assign _3378 = ~ _3377;
    assign _3375 = f_changed[6:6];
    assign _3374 = f_chg_now[6:6];
    assign _3376 = _3374 & _3375;
    assign _3379 = _3376 & _3378;
    assign _3389 = _3379 ? _3724 : _3387;
    assign _3370 = _393 == _1571;
    assign _3390 = _3370 ? _3389 : _3373;
    assign _47 = _3390;
    always @(posedge _386) begin
        if (_384)
            _3373 <= _1353;
        else
            _3373 <= _47;
    end
    assign _3665 = _898[6:6];
    assign _3667 = _3665 ? _3373 : _1353;
    assign _3407 = _3394 + _3724;
    assign _3403 = _3394 == _3760;
    assign _3404 = ~ _3403;
    assign _3401 = _898[7:7];
    assign _3405 = _3401 & _3404;
    assign _3408 = _3405 ? _3407 : _3394;
    assign _3398 = _898[7:7];
    assign _3399 = ~ _3398;
    assign _3396 = f_changed[7:7];
    assign _3395 = f_chg_now[7:7];
    assign _3397 = _3395 & _3396;
    assign _3400 = _3397 & _3399;
    assign _3410 = _3400 ? _3724 : _3408;
    assign _3391 = _393 == _1571;
    assign _3411 = _3391 ? _3410 : _3394;
    assign _48 = _3411;
    always @(posedge _386) begin
        if (_384)
            _3394 <= _1353;
        else
            _3394 <= _48;
    end
    assign _3662 = _898[7:7];
    assign _3664 = _3662 ? _3394 : _1353;
    assign _3668 = _3656 ? _3667 : _3664;
    assign _3676 = _3655 ? _3675 : _3668;
    assign _3692 = _3652 ? _3691 : _3676;
    assign _3657 = _927[7:7];
    assign _3656 = _927[6:6];
    assign _3658 = _3656 | _3657;
    assign _3654 = _927[5:5];
    assign _3653 = _927[4:4];
    assign _3655 = _3653 | _3654;
    assign _3659 = _3655 | _3658;
    assign _3650 = _927[3:3];
    assign _3649 = _927[2:2];
    assign _3651 = _3649 | _3650;
    assign _3647 = _927[1:1];
    assign _3646 = _927[0:0];
    assign _3648 = _3646 | _3647;
    assign _3652 = _3648 | _3651;
    assign _3660 = _3652 | _3659;
    assign _3693 = _3660 ? _3692 : _1353;
    assign _3430 = _3417 + _3724;
    assign _3426 = _3417 == _3760;
    assign _3427 = ~ _3426;
    assign _3424 = f_changed[0:0];
    assign _3428 = _3424 & _3427;
    assign _3431 = _3428 ? _3430 : _3417;
    assign _3421 = f_changed[0:0];
    assign _3422 = ~ _3421;
    assign _3420 = f_chg_now[0:0];
    assign _3423 = _3420 & _3422;
    assign _3433 = _3423 ? _3724 : _3431;
    assign _3414 = _393 == _1572;
    assign _3419 = _3414 ? _1353 : _3417;
    assign _3412 = _393 == _1571;
    assign _3434 = _3412 ? _3433 : _3419;
    assign _49 = _3434;
    always @(posedge _386) begin
        if (_384)
            _3417 <= _1353;
        else
            _3417 <= _49;
    end
    assign _3635 = f_watch[0:0];
    assign _3634 = f_changed[0:0];
    assign _3636 = _3634 & _3635;
    assign _3638 = _3636 ? _3417 : _1353;
    assign _3452 = _3439 + _3724;
    assign _3448 = _3439 == _3760;
    assign _3449 = ~ _3448;
    assign _3446 = f_changed[1:1];
    assign _3450 = _3446 & _3449;
    assign _3453 = _3450 ? _3452 : _3439;
    assign _3443 = f_changed[1:1];
    assign _3444 = ~ _3443;
    assign _3442 = f_chg_now[1:1];
    assign _3445 = _3442 & _3444;
    assign _3455 = _3445 ? _3724 : _3453;
    assign _3436 = _393 == _1572;
    assign _3441 = _3436 ? _1353 : _3439;
    assign _3435 = _393 == _1571;
    assign _3456 = _3435 ? _3455 : _3441;
    assign _50 = _3456;
    always @(posedge _386) begin
        if (_384)
            _3439 <= _1353;
        else
            _3439 <= _50;
    end
    assign _3630 = f_watch[1:1];
    assign _3629 = f_changed[1:1];
    assign _3631 = _3629 & _3630;
    assign _3633 = _3631 ? _3439 : _1353;
    assign _3639 = _3633 < _3638;
    assign _3640 = _3639 ? _3638 : _3633;
    assign _3474 = _3461 + _3724;
    assign _3470 = _3461 == _3760;
    assign _3471 = ~ _3470;
    assign _3468 = f_changed[2:2];
    assign _3472 = _3468 & _3471;
    assign _3475 = _3472 ? _3474 : _3461;
    assign _3465 = f_changed[2:2];
    assign _3466 = ~ _3465;
    assign _3464 = f_chg_now[2:2];
    assign _3467 = _3464 & _3466;
    assign _3477 = _3467 ? _3724 : _3475;
    assign _3458 = _393 == _1572;
    assign _3463 = _3458 ? _1353 : _3461;
    assign _3457 = _393 == _1571;
    assign _3478 = _3457 ? _3477 : _3463;
    assign _51 = _3478;
    always @(posedge _386) begin
        if (_384)
            _3461 <= _1353;
        else
            _3461 <= _51;
    end
    assign _3623 = f_watch[2:2];
    assign _3622 = f_changed[2:2];
    assign _3624 = _3622 & _3623;
    assign _3626 = _3624 ? _3461 : _1353;
    assign _3496 = _3483 + _3724;
    assign _3492 = _3483 == _3760;
    assign _3493 = ~ _3492;
    assign _3490 = f_changed[3:3];
    assign _3494 = _3490 & _3493;
    assign _3497 = _3494 ? _3496 : _3483;
    assign _3487 = f_changed[3:3];
    assign _3488 = ~ _3487;
    assign _3486 = f_chg_now[3:3];
    assign _3489 = _3486 & _3488;
    assign _3499 = _3489 ? _3724 : _3497;
    assign _3480 = _393 == _1572;
    assign _3485 = _3480 ? _1353 : _3483;
    assign _3479 = _393 == _1571;
    assign _3500 = _3479 ? _3499 : _3485;
    assign _52 = _3500;
    always @(posedge _386) begin
        if (_384)
            _3483 <= _1353;
        else
            _3483 <= _52;
    end
    assign _3618 = f_watch[3:3];
    assign _3617 = f_changed[3:3];
    assign _3619 = _3617 & _3618;
    assign _3621 = _3619 ? _3483 : _1353;
    assign _3627 = _3621 < _3626;
    assign _3628 = _3627 ? _3626 : _3621;
    assign _3641 = _3628 < _3640;
    assign _3642 = _3641 ? _3640 : _3628;
    assign _3518 = _3505 + _3724;
    assign _3514 = _3505 == _3760;
    assign _3515 = ~ _3514;
    assign _3512 = f_changed[4:4];
    assign _3516 = _3512 & _3515;
    assign _3519 = _3516 ? _3518 : _3505;
    assign _3509 = f_changed[4:4];
    assign _3510 = ~ _3509;
    assign _3508 = f_chg_now[4:4];
    assign _3511 = _3508 & _3510;
    assign _3521 = _3511 ? _3724 : _3519;
    assign _3502 = _393 == _1572;
    assign _3507 = _3502 ? _1353 : _3505;
    assign _3501 = _393 == _1571;
    assign _3522 = _3501 ? _3521 : _3507;
    assign _53 = _3522;
    always @(posedge _386) begin
        if (_384)
            _3505 <= _1353;
        else
            _3505 <= _53;
    end
    assign _3609 = f_watch[4:4];
    assign _3608 = f_changed[4:4];
    assign _3610 = _3608 & _3609;
    assign _3612 = _3610 ? _3505 : _1353;
    assign _3540 = _3527 + _3724;
    assign _3536 = _3527 == _3760;
    assign _3537 = ~ _3536;
    assign _3534 = f_changed[5:5];
    assign _3538 = _3534 & _3537;
    assign _3541 = _3538 ? _3540 : _3527;
    assign _3531 = f_changed[5:5];
    assign _3532 = ~ _3531;
    assign _3530 = f_chg_now[5:5];
    assign _3533 = _3530 & _3532;
    assign _3543 = _3533 ? _3724 : _3541;
    assign _3524 = _393 == _1572;
    assign _3529 = _3524 ? _1353 : _3527;
    assign _3523 = _393 == _1571;
    assign _3544 = _3523 ? _3543 : _3529;
    assign _54 = _3544;
    always @(posedge _386) begin
        if (_384)
            _3527 <= _1353;
        else
            _3527 <= _54;
    end
    assign _3604 = f_watch[5:5];
    assign _3603 = f_changed[5:5];
    assign _3605 = _3603 & _3604;
    assign _3607 = _3605 ? _3527 : _1353;
    assign _3613 = _3607 < _3612;
    assign _3614 = _3613 ? _3612 : _3607;
    assign _3562 = _3549 + _3724;
    assign _3558 = _3549 == _3760;
    assign _3559 = ~ _3558;
    assign _3556 = f_changed[6:6];
    assign _3560 = _3556 & _3559;
    assign _3563 = _3560 ? _3562 : _3549;
    assign _3553 = f_changed[6:6];
    assign _3554 = ~ _3553;
    assign _3552 = f_chg_now[6:6];
    assign _3555 = _3552 & _3554;
    assign _3565 = _3555 ? _3724 : _3563;
    assign _3546 = _393 == _1572;
    assign _3551 = _3546 ? _1353 : _3549;
    assign _3545 = _393 == _1571;
    assign _3566 = _3545 ? _3565 : _3551;
    assign _55 = _3566;
    always @(posedge _386) begin
        if (_384)
            _3549 <= _1353;
        else
            _3549 <= _55;
    end
    assign _3597 = f_watch[6:6];
    assign _3596 = f_changed[6:6];
    assign _3598 = _3596 & _3597;
    assign _3600 = _3598 ? _3549 : _1353;
    assign _3584 = _3571 + _3724;
    assign _3580 = _3571 == _3760;
    assign _3581 = ~ _3580;
    assign _3578 = f_changed[7:7];
    assign _3582 = _3578 & _3581;
    assign _3585 = _3582 ? _3584 : _3571;
    assign _3575 = f_changed[7:7];
    assign _3576 = ~ _3575;
    assign _3574 = f_chg_now[7:7];
    assign _3577 = _3574 & _3576;
    assign _3587 = _3577 ? _3724 : _3585;
    assign _3568 = _393 == _1572;
    assign _3573 = _3568 ? _1353 : _3571;
    assign _3567 = _393 == _1571;
    assign _3588 = _3567 ? _3587 : _3573;
    assign _56 = _3588;
    always @(posedge _386) begin
        if (_384)
            _3571 <= _1353;
        else
            _3571 <= _56;
    end
    assign _3592 = f_watch[7:7];
    assign _3591 = f_changed[7:7];
    assign _3593 = _3591 & _3592;
    assign _3595 = _3593 ? _3571 : _1353;
    assign _3601 = _3595 < _3600;
    assign _3602 = _3601 ? _3600 : _3595;
    assign _3615 = _3602 < _3614;
    assign _3616 = _3615 ? _3614 : _3602;
    assign _3643 = _3616 < _3642;
    assign _3644 = _3643 ? _3642 : _3616;
    assign _3645 = f_unexp_now ? _3644 : _1353;
    assign _3694 = f_amb_now ? _3693 : _3645;
    assign _3589 = ts_reg[2:0];
    assign _3695 = _3589 < _3694;
    assign _3698 = _3695 ? ts_hi_m1 : _3696;
    assign _3700 = { _3698,
                     _3699 };
    assign _3701 = { _3700,
                     _1500,
                     _2929,
                     f_pins_s };
    always @(posedge _386) begin
        if (_384)
            _3704 <= _3759;
        else
            _3704 <= _3701;
    end
    assign _57 = _3704;
    always @(posedge _386) begin
        if (_384)
            _3721 <= _3759;
        else
            if (_3720)
                _3721 <= _57;
    end
    assign _3714 = _3712 + _3724;
    assign _3715 = _3709 ? _3714 : _3712;
    assign _58 = _3715;
    always @(posedge _386) begin
        if (_384)
            _3712 <= _1353;
        else
            _3712 <= _58;
    end
    always @* begin
        case (_3712)
        0:
            _3764 = _3721;
        1:
            _3764 = _3727;
        2:
            _3764 = _3733;
        3:
            _3764 = _3739;
        4:
            _3764 = _3745;
        5:
            _3764 = _3751;
        6:
            _3764 = _3757;
        default:
            _3764 = _3763;
        endcase
    end
    assign _59 = _3764;
    assign _7995 = _59[7:0];
    assign _7994 = _1628[2:0];
    always @* begin
        case (_7994)
        0:
            _8001 = _7995;
        1:
            _8001 = _7996;
        2:
            _8001 = _7997;
        3:
            _8001 = _7998;
        4:
            _8001 = _7999;
        default:
            _8001 = _8000;
        endcase
    end
    assign _8003 = _111 ? _1580 : _8001;
    assign _7992 = _62[31:24];
    assign _7991 = _62[23:16];
    assign _7990 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3765 = ~ f_sweeping;
    assign _3766 = _1608 & _3765;
    assign _3768 = _3766 ? _61 : _1547;
    assign _62 = _3768;
    assign _7989 = _62[7:0];
    assign _7988 = _1628[1:0];
    always @* begin
        case (_7988)
        0:
            _7993 = _7989;
        1:
            _7993 = _7990;
        2:
            _7993 = _7991;
        default:
            _7993 = _7992;
        endcase
    end
    assign _7982 = { _1353,
                     _6185 };
    assign _7980 = { _1353,
                     _6188 };
    assign _7978 = { _1353,
                     _6191 };
    assign _7976 = { _1353,
                     _6194 };
    assign _7974 = { _1353,
                     _6197 };
    assign _7972 = { _1353,
                     _6200 };
    assign _7970 = { _1353,
                     _6203 };
    assign _7968 = { _1353,
                     _6206 };
    assign _7966 = _1628[2:0];
    always @* begin
        case (_7966)
        0:
            _7983 = _7968;
        1:
            _7983 = _7970;
        2:
            _7983 = _7972;
        3:
            _7983 = _7974;
        4:
            _7983 = _7976;
        5:
            _7983 = _7978;
        6:
            _7983 = _7980;
        default:
            _7983 = _7982;
        endcase
    end
    assign _7965 = _1628[3:3];
    assign _7985 = _7965 ? _1580 : _7983;
    assign _7960 = 6'b000000;
    assign _7961 = { _7960,
                     _2008 };
    assign _7959 = { _1353,
                     _6224 };
    assign _7957 = _63[15:8];
    assign _63 = _3771;
    assign _7956 = _63[7:0];
    assign _64 = _770;
    assign _7954 = _65[23:20];
    assign _7955 = { _2517,
                     _7954 };
    assign _7952 = _65[19:12];
    assign _7950 = _65[11:8];
    assign _7951 = { _2517,
                     _7950 };
    assign _3772 = { _2053,
                     _2401 };
    assign _65 = _3772;
    assign _7948 = _65[7:0];
    assign _7947 = _72[39:32];
    assign _7946 = _72[31:24];
    assign _7945 = _72[23:16];
    assign _7944 = _72[15:8];
    assign _3808 = _3802 + _2732;
    assign _3804 = _3802 == _1578;
    assign _3805 = ~ _3804;
    assign _3796 = ~ g_rx_push_0;
    assign _3793 = _2377 == _1353;
    assign _3794 = ~ _3793;
    assign _3790 = _2086 | _810;
    assign _3787 = ~ _2340;
    assign _3788 = _3786 & _3787;
    assign _3789 = _3788 & _2090;
    assign _3791 = _3789 & _3790;
    assign _3795 = _3791 & _3794;
    assign _3797 = _3795 & _3796;
    assign _3783 = _3778 & _3782;
    assign _3798 = _3783 | _3797;
    assign _3799 = _3798 | _104;
    assign _3806 = _3799 & _3805;
    assign _3809 = _3806 ? _3808 : _3802;
    assign _3811 = _3775 ? _1580 : _3809;
    assign _66 = _3811;
    always @(posedge _386) begin
        if (_384)
            _3802 <= _1580;
        else
            _3802 <= _66;
    end
    assign _3850 = _3844 + _2732;
    assign _3846 = _3844 == _1578;
    assign _3847 = ~ _3846;
    assign _3838 = ~ g_rx_push;
    assign _3835 = _1983 == _1353;
    assign _3836 = ~ _3835;
    assign _3832 = _1689 | _824;
    assign _3829 = ~ _1946;
    assign _3830 = _3828 & _3829;
    assign _3831 = _3830 & _1693;
    assign _3833 = _3831 & _3832;
    assign _3837 = _3833 & _3836;
    assign _3839 = _3837 & _3838;
    assign _3782 = _3779 ? _3781 : _784;
    assign _3824 = _3821 & _3782;
    assign _3825 = _3823 | _3824;
    assign _3840 = _3825 | _3839;
    assign _3841 = _3840 | _103;
    assign _3848 = _3841 & _3847;
    assign _3851 = _3848 ? _3850 : _3844;
    assign _3853 = _3775 ? _1580 : _3851;
    assign _67 = _3853;
    always @(posedge _386) begin
        if (_384)
            _3844 <= _1580;
        else
            _3844 <= _67;
    end
    assign _3896 = _3890 + _2732;
    assign _3892 = _3890 == _1578;
    assign _3893 = ~ _3892;
    assign _3886 = _3883 & _784;
    assign _3887 = _3885 | _3886;
    assign _3894 = _3887 & _3893;
    assign _3897 = _3894 ? _3896 : _3890;
    assign _3899 = _3775 ? _1580 : _3897;
    assign _68 = _3899;
    always @(posedge _386) begin
        if (_384)
            _3890 <= _1580;
        else
            _3890 <= _68;
    end
    assign _3909 = _3903 + _2732;
    assign _3905 = _3903 == _1578;
    assign _3906 = ~ _3905;
    assign _3907 = _3900 & _3906;
    assign _3910 = _3907 ? _3909 : _3903;
    assign _3912 = _3775 ? _1580 : _3910;
    assign _69 = _3912;
    always @(posedge _386) begin
        if (_384)
            _3903 <= _1580;
        else
            _3903 <= _69;
    end
    assign _3941 = _3935 + _2732;
    assign _3937 = _3935 == _1578;
    assign _3938 = ~ _3937;
    assign _3939 = _3932 & _3938;
    assign _3942 = _3939 ? _3941 : _3935;
    assign _3926 = _1558[5:5];
    assign _3925 = _3923 == _2517;
    assign _3927 = _3925 ? _3926 : _1345;
    assign _3928 = _3921 ? _3927 : _1345;
    assign _70 = _3928;
    always @(posedge _386) begin
        if (_384)
            _3775 <= _1345;
        else
            _3775 <= _70;
    end
    assign _3944 = _3775 ? _1580 : _3942;
    assign _71 = _3944;
    always @(posedge _386) begin
        if (_384)
            _3935 <= _1580;
        else
            _3935 <= _71;
    end
    assign _3945 = { _3935,
                     _3903,
                     _3890,
                     _3844,
                     _3802 };
    assign _72 = _3945;
    assign _7943 = _72[7:0];
    assign _7942 = _1628[3:0];
    always @* begin
        case (_7942)
        0:
            _7963 = _7943;
        1:
            _7963 = _7944;
        2:
            _7963 = _7945;
        3:
            _7963 = _7946;
        4:
            _7963 = _7947;
        5:
            _7963 = _7948;
        6:
            _7963 = _7951;
        7:
            _7963 = _7952;
        8:
            _7963 = _7955;
        9:
            _7963 = _64;
        10:
            _7963 = _7956;
        11:
            _7963 = _7957;
        12:
            _7963 = _7959;
        13:
            _7963 = _7961;
        default:
            _7963 = _1580;
        endcase
    end
    assign _7939 = { _3030,
                     _830 };
    assign _73 = _1670;
    assign _7937 = { gnd,
                     _73 };
    assign _7936 = { _1353,
                     _2960 };
    assign _7933 = _2948[4:0];
    assign _7931 = _2948[5:5];
    assign _7934 = { _7931,
                     _2875,
                     _7933 };
    assign _7930 = 8'b01000000;
    assign _7929 = 8'b00100000;
    assign _7928 = 8'b00100100;
    assign _7927 = 8'b00000010;
    assign _4001 = 1'b1;
    assign _3963 = f_act_en & _3962;
    assign _3997 = _3963 & _3996;
    assign _4002 = _3997 ? _4001 : _4000;
    assign _4004 = _3948 ? _1345 : _4002;
    assign _74 = _4004;
    always @(posedge _386) begin
        if (_384)
            _4000 <= _1345;
        else
            _4000 <= _74;
    end
    assign _75 = _4000;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7926 = { _77,
                     _76,
                     _75,
                     _3030 };
    assign _4013 = _1628[3:0];
    assign _4015 = _4013 == _2507;
    assign _4016 = _4015 ? _1558 : _2761;
    assign _4017 = _4012 ? _4016 : _2761;
    assign _78 = _4017;
    always @(posedge _386) begin
        if (_384)
            _2761 <= _1580;
        else
            _2761 <= _78;
    end
    assign _4018 = _1628[3:0];
    assign _4020 = _4018 == _2512;
    assign _4021 = _4020 ? _1558 : _2764;
    assign _4022 = _4012 ? _4021 : _2764;
    assign _79 = _4022;
    always @(posedge _386) begin
        if (_384)
            _2764 <= _1580;
        else
            _2764 <= _79;
    end
    assign _4023 = _1628[3:0];
    assign _4025 = _4023 == _2517;
    assign _4026 = _4025 ? _1558 : _2767;
    assign _4027 = _4012 ? _4026 : _2767;
    assign _80 = _4027;
    always @(posedge _386) begin
        if (_384)
            _2767 <= _1580;
        else
            _2767 <= _80;
    end
    assign _7924 = _1628[3:0];
    always @* begin
        case (_7924)
        0:
            _7940 = _2767;
        1:
            _7940 = _2764;
        2:
            _7940 = _2761;
        3:
            _7940 = _7926;
        4:
            _7940 = _7927;
        5:
            _7940 = _7928;
        6:
            _7940 = _7929;
        7:
            _7940 = _7930;
        8:
            _7940 = _7588;
        9:
            _7940 = _7596;
        10:
            _7940 = _7604;
        11:
            _7940 = _7612;
        12:
            _7940 = _7934;
        13:
            _7940 = _7936;
        14:
            _7940 = _7937;
        default:
            _7940 = _7939;
        endcase
    end
    assign _7922 = _83[15:8];
    assign _4079 = _4077 ? _3724 : _4050;
    assign _4049 = f_lane0_out ? _3742 : _3730;
    assign _4050 = _4043 ? _4049 : _4046;
    assign _4080 = _2280 ? _4079 : _4050;
    assign _4082 = _4029 ? _1353 : _4080;
    assign _4084 = _3786 ? _1353 : _4082;
    assign _81 = _4084;
    always @(posedge _386) begin
        if (_384)
            _4046 <= _1353;
        else
            _4046 <= _81;
    end
    assign _4143 = { _810,
                     _813,
                     _816,
                     _819,
                     gnd,
                     _4046 };
    assign _4136 = _4134 ? _3724 : _4107;
    assign _4106 = f_lane1_out ? _3742 : _3730;
    assign _4107 = _4100 ? _4106 : _4103;
    assign _4137 = _1886 ? _4136 : _4107;
    assign _4139 = _4086 ? _1353 : _4137;
    assign _4141 = _3828 ? _1353 : _4139;
    assign _82 = _4141;
    always @(posedge _386) begin
        if (_384)
            _4103 <= _1353;
        else
            _4103 <= _82;
    end
    assign _4142 = { _824,
                     _827,
                     _837,
                     _844,
                     gnd,
                     _4103 };
    assign _4144 = { _4142,
                     _4143 };
    assign _83 = _4144;
    assign _7921 = _83[7:0];
    assign _7920 = _4150[23:16];
    assign _7919 = _4150[15:8];
    assign _4149 = 24'b000000000000000000000000;
    assign _4161 = _86[31:8];
    assign _4157 = _1628[3:0];
    assign _4159 = _4157 == _2477;
    assign _4155 = _1542 == _1353;
    assign _4153 = _1534 & _1539;
    assign _4156 = _4153 & _4155;
    assign _4160 = _4156 & _4159;
    assign _4162 = _4160 ? _4161 : _4150;
    assign _4163 = _4152 ? _4162 : _4150;
    assign _4164 = _4147 ? _4163 : _4150;
    assign _84 = _4164;
    always @(posedge _386) begin
        if (_384)
            _4150 <= _4149;
        else
            _4150 <= _84;
    end
    assign _7918 = _4150[7:0];
    assign _4165 = 32'b00000000000000000000000000000001;
    assign _4166 = ts_reg + _4165;
    assign _85 = _4166;
    always @(posedge _386) begin
        if (_384)
            ts_reg <= _1547;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7917 = _86[7:0];
    assign _87 = _1500;
    assign _7916 = { _2875,
                     _87 };
    assign _4239 = _4235 ? _4227 : _4238;
    assign _4241 = _3948 ? _1353 : _4239;
    assign _88 = _4241;
    always @(posedge _386) begin
        if (_384)
            _4238 <= _1353;
        else
            _4238 <= _88;
    end
    assign _89 = _4238;
    assign _4234 = ~ _4233;
    assign _4224 = _4172 ? _3724 : _3730;
    assign _4221 = _4196 ? _3736 : _3742;
    assign _4225 = _4188 ? _4224 : _4221;
    assign _4217 = _4205 ? _3748 : _3754;
    assign _4218 = _4210 ? _4217 : _3760;
    assign _4226 = _4201 ? _4225 : _4218;
    assign _4209 = _4208 & _3779;
    assign _4202 = _2036 | _1606;
    assign _4203 = _4202 | _4180;
    assign _4204 = _4203 | _1660;
    assign _4205 = f_sweeping & _4204;
    assign _4210 = _4205 | _4209;
    assign _4211 = _4210 | _1676;
    assign _4197 = f_image_valid & _2653;
    assign _4198 = ~ _4197;
    assign _4199 = _2638 & _4198;
    assign _4194 = _4191[1:1];
    assign _4195 = _4194 & _2560;
    assign _4249 = _1628[5:5];
    assign _4251 = _4249 == _1345;
    assign _4253 = _4251 ? _1571 : _2875;
    assign _4246 = _1628[5:5];
    assign _4248 = _4246 == _4001;
    assign _4255 = _4248 ? _1572 : _4253;
    assign _4256 = _4244 ? _4255 : _2875;
    assign _90 = _4256;
    always @(posedge _386) begin
        if (_384)
            _4191 <= _2875;
        else
            _4191 <= _90;
    end
    assign _4192 = _4191[0:0];
    assign _4193 = _4192 & _2534;
    assign _4196 = _4193 | _4195;
    assign _4200 = _4196 | _4199;
    assign _91 = _1496;
    always @(posedge _386) begin
        if (_384)
            _1564 <= _1345;
        else
            _1564 <= _91;
    end
    assign _4185 = _1496 | _1564;
    assign _4184 = _1606 & _1608;
    assign _4186 = _4184 & _4185;
    assign _4182 = ~ _1608;
    assign _4179 = _1542 == _3730;
    assign _4174 = _1526 == _1353;
    assign _4175 = _4147 & _4174;
    assign _4176 = _4175 & _1534;
    assign _4177 = _4176 & _1539;
    assign _4180 = _4177 & _4179;
    assign _1630 = 2'b11;
    assign _1629 = _1628[1:0];
    assign _1631 = _1629 == _1630;
    assign _4259 = _1631 ? _4001 : _1345;
    assign _1544 = _1542 == _3730;
    assign _1545 = _1541 & _1544;
    assign _4260 = _1545 ? _4259 : _1345;
    assign _92 = _4260;
    always @(posedge _386) begin
        if (_384)
            _1606 <= _1345;
        else
            _1606 <= _92;
    end
    assign _4181 = _1606 | _4180;
    assign _4183 = _4181 & _4182;
    assign _4187 = _4183 | _4186;
    assign _4171 = ~ _1608;
    assign _4170 = _2036 | _4169;
    assign _4172 = _4170 & _4171;
    assign _4188 = _4172 | _4187;
    assign _4201 = _4188 | _4200;
    assign _4212 = _4201 | _4211;
    assign _4227 = _4212 ? _4226 : _1353;
    assign _4229 = _4227 == _1353;
    assign _4230 = ~ _4229;
    assign _4235 = _4230 & _4234;
    assign _4267 = _4235 ? _4001 : _4233;
    assign _4263 = _1558[3:3];
    assign _4262 = _3923 == _2517;
    assign _4264 = _4262 ? _4263 : _1345;
    assign _4265 = _3921 ? _4264 : _1345;
    assign _93 = _4265;
    always @(posedge _386) begin
        if (_384)
            _3948 <= _1345;
        else
            _3948 <= _93;
    end
    assign _4269 = _3948 ? _1345 : _4267;
    assign _94 = _4269;
    always @(posedge _386) begin
        if (_384)
            _4233 <= _1345;
        else
            _4233 <= _94;
    end
    assign _95 = _4233;
    assign _96 = f_tx_empty;
    assign _97 = _1501;
    always @(posedge _386) begin
        if (_384)
            _1504 <= _1580;
        else
            _1504 <= _97;
    end
    assign _1501 = { _1500,
                     f_winner };
    assign _3930 = _1501 == _1504;
    assign _3931 = ~ _3930;
    assign _4270 = ~ _1496;
    assign _4271 = _1493 & _4270;
    assign _98 = _4271;
    always @(posedge _386) begin
        if (_384)
            _1496 <= _1345;
        else
            _1496 <= _98;
    end
    assign _1492 = _1491[2:2];
    assign _1493 = _1488 & _1492;
    assign _3929 = _1493 & _1496;
    assign _3932 = _3929 & _3931;
    assign _4273 = _3932 ? _4001 : _2938;
    assign _4275 = _2654 ? _1345 : _4273;
    assign _99 = _4275;
    always @(posedge _386) begin
        if (_384)
            _2938 <= _1345;
        else
            _2938 <= _99;
    end
    assign _100 = _2938;
    assign _3900 = _252 & _3222;
    assign _4280 = _3900 ? _4001 : _4278;
    assign _4282 = _2654 ? _1345 : _4280;
    assign _101 = _4282;
    always @(posedge _386) begin
        if (_384)
            _4278 <= _1345;
        else
            _4278 <= _101;
    end
    assign _102 = _4278;
    assign _4283 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4283;
    assign _103 = f_pkt_drop1;
    assign _4285 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4285;
    assign _104 = f_pkt_drop0;
    assign _4292 = _104 | _103;
    assign _4290 = _295 & _3781;
    assign _3884 = ~ _3883;
    assign _3877 = f_eng_wait & f_eng_push;
    assign _3885 = _3877 & _3884;
    assign _3822 = ~ _3821;
    assign _3818 = _3814 & _3817;
    assign _3823 = _3818 & _3822;
    assign _4287 = _3823 | _3885;
    assign _105 = _4287;
    assign _4288 = f_rx_push & _784;
    assign _4289 = _4288 | _105;
    assign _4291 = _4289 | _4290;
    assign _4293 = _4291 | _4292;
    assign _4295 = _4293 ? _4001 : _2935;
    assign _4297 = _2654 ? _1345 : _4295;
    assign _106 = _4297;
    always @(posedge _386) begin
        if (_384)
            _2935 <= _1345;
        else
            _2935 <= _106;
    end
    assign _107 = _2935;
    assign _7914 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4299 = _3923 == _2497;
    assign _4300 = _4299 ? _1558 : _2758;
    assign _4301 = _3921 ? _4300 : _2758;
    assign _108 = _4301;
    always @(posedge _386) begin
        if (_384)
            _2758 <= _1580;
        else
            _2758 <= _108;
    end
    assign _7913 = { _2875,
                     _2650 };
    assign _7911 = { _2875,
                     _2645 };
    assign _109 = f_in_fetch;
    assign _110 = _3781;
    assign _111 = _2967;
    assign _7908 = ~ _111;
    assign _112 = _3022;
    assign _7907 = ~ _112;
    assign _2899 = _507[60:60];
    assign _2900 = f_in_eval & _2899;
    assign _113 = _2900;
    assign _4311 = f_shadow0[61:61];
    assign _4310 = _507[61:61];
    assign _4312 = _2023 ? _4311 : _4310;
    assign _4313 = f_entry_now & _4312;
    assign _4315 = _4313 ? _4001 : _2973;
    assign _4304 = _1558[2:2];
    assign _4303 = _3923 == _2517;
    assign _4305 = _4303 ? _4304 : _1345;
    assign _4306 = _3921 ? _4305 : _1345;
    assign _114 = _4306;
    always @(posedge _386) begin
        if (_384)
            _4309 <= _1345;
        else
            _4309 <= _114;
    end
    assign _4317 = _4309 ? _1345 : _4315;
    assign _4319 = _2654 ? _1345 : _4317;
    assign _115 = _4319;
    always @(posedge _386) begin
        if (_384)
            _2973 <= _1345;
        else
            _2973 <= _115;
    end
    assign _4336 = _117 + _2512;
    assign _4334 = _117 - _2512;
    assign _4337 = _3224 ? _4336 : _4334;
    assign _3708 = ~ _2967;
    assign _4325 = _1628[2:0];
    assign _4327 = _4325 == _3748;
    assign _4323 = _1542 == _3736;
    assign _4324 = _4321 & _4323;
    assign _4328 = _4324 & _4327;
    assign _4331 = _4328 ? _4001 : _1345;
    assign _116 = _4331;
    always @(posedge _386) begin
        if (_384)
            _3707 <= _1345;
        else
            _3707 <= _116;
    end
    assign _3709 = _3707 & _3708;
    assign _3222 = _117 == _2477;
    assign _3223 = ~ _3222;
    assign _3224 = _252 & _3223;
    assign _4332 = _3224 ^ _3709;
    assign _4338 = _4332 ? _4337 : _117;
    always @(posedge _386) begin
        if (_384)
            _4341 <= _2517;
        else
            _4341 <= _4338;
    end
    assign _117 = _4341;
    assign _2967 = _117 == _2517;
    assign _2968 = ~ _2967;
    assign _4345 = _1558[4:0];
    assign _4342 = _1628[3:0];
    assign _4344 = _4342 == _2452;
    assign _4346 = _4344 ? _4345 : _2960;
    assign _4347 = _4012 ? _4346 : _2960;
    assign _118 = _4347;
    always @(posedge _386) begin
        if (_384)
            _2960 <= _3030;
        else
            _2960 <= _118;
    end
    assign _2961 = { gnd,
                     _2960 };
    assign _2962 = _2961 < _296;
    assign _2963 = ~ _2962;
    assign _2957 = _2948[5:5];
    assign _2964 = _2957 & _2963;
    assign _4352 = _1558[4:0];
    assign _4351 = _1558[7:7];
    assign _4353 = { _4351,
                     _4352 };
    assign _4348 = _1628[3:0];
    assign _4350 = _4348 == _2457;
    assign _4354 = _4350 ? _4353 : _2948;
    assign _4355 = _4012 ? _4354 : _2948;
    assign _119 = _4355;
    always @(posedge _386) begin
        if (_384)
            _2948 <= _7960;
        else
            _2948 <= _119;
    end
    assign _2949 = _2948[4:0];
    assign _2951 = _2949 == _3030;
    assign _2953 = _2951 ? _3036 : _2949;
    assign _2954 = { gnd,
                     _2953 };
    assign _2955 = f_rx_rc < _2954;
    assign _2956 = ~ _2955;
    assign _2965 = _2956 | _2964;
    assign _2969 = _2965 | _2968;
    assign _2970 = _2969 | _2904;
    assign _2974 = _2970 | _2973;
    assign _120 = _2974;
    assign _4360 = f_policy == _1630;
    assign _4362 = _4360 ? _4001 : _2904;
    assign _4358 = f_policy == _2875;
    assign _4364 = _4358 ? _4001 : _4362;
    assign _4365 = f_viol_now ? _4364 : _2904;
    assign _4366 = _1488 ? _2904 : _4365;
    assign _4356 = _393 == _1572;
    assign _4367 = _4356 ? _4366 : _2904;
    assign _4369 = _2654 ? _1345 : _4367;
    assign _121 = _4369;
    always @(posedge _386) begin
        if (_384)
            _2904 <= _1345;
        else
            _2904 <= _121;
    end
    assign _122 = _2904;
    assign _7837 = f_entry_now ? _1572 : _393;
    assign _7833 = _7509 ? _1571 : _393;
    assign _7824 = f_policy == _1630;
    assign _7826 = _7824 ? _2875 : _393;
    assign _7823 = f_policy == _1572;
    assign _7828 = _7823 ? _1571 : _7826;
    assign _7822 = f_policy == _2875;
    assign _7830 = _7822 ? _2875 : _7828;
    assign _7831 = f_viol_now ? _7830 : _393;
    assign _1483 = f_chgmask3 & f_multi_eff;
    assign _1485 = _1483 == _1580;
    assign _1476 = _1431 == _1342;
    assign _1471 = 16'b0000000000000000;
    assign _1472 = _1431 == _1471;
    assign _1473 = _1472 & _1453;
    assign _1470 = _1393 == _1427;
    assign _1474 = _1470 | _1473;
    assign _1477 = _1392 ? _1476 : _1474;
    assign _1467 = _879[3:0];
    assign _1469 = _1467 == _2517;
    assign _1478 = _1469 | _1477;
    assign _1465 = _1431 == _1342;
    assign _1461 = _1431 == _1471;
    assign _1462 = _1461 & _1453;
    assign _1459 = _1393 == _1427;
    assign _1463 = _1459 | _1462;
    assign _1466 = _1392 ? _1465 : _1463;
    assign _1457 = _1411 == _1342;
    assign _1452 = { _1360,
                     f_adjage3 };
    assign _1453 = _1390 < _1452;
    assign _1450 = _1411 == _1471;
    assign _1454 = _1450 & _1453;
    assign _1448 = _1393 == _1408;
    assign _1455 = _1448 | _1454;
    assign _1458 = _1392 ? _1457 : _1455;
    assign _1447 = _921[104:103];
    always @* begin
        case (_1447)
        0:
            _1479 = vdd;
        1:
            _1479 = _1458;
        2:
            _1479 = _1466;
        default:
            _1479 = _1478;
        endcase
    end
    assign _1446 = ~ _852;
    assign _1480 = _1446 | _1479;
    assign _1431 = _921[57:42];
    assign _1433 = _1431 == _1342;
    assign _1426 = 17'b00000000000000000;
    assign _1421 = _1289[73:58];
    assign _1419 = _359[73:58];
    assign _1418 = _398[73:58];
    assign _1416 = f_beat_r == _3742;
    assign _1417 = f_in_fetch & _1416;
    assign _1420 = _1417 ? _1419 : _1418;
    assign _1422 = _468 ? _1421 : _1420;
    assign _1423 = { gnd,
                     _1422 };
    assign _1424 = _1423 + _1404;
    always @(posedge _386) begin
        if (_384)
            _1427 <= _1426;
        else
            _1427 <= _1424;
    end
    assign _1428 = _1427 < _1393;
    assign _1429 = ~ _1428;
    assign _1411 = _921[41:26];
    assign _1413 = _1411 == _1471;
    assign _1403 = 14'b00000000000000;
    assign _1404 = { _1403,
                     _1329 };
    assign _1400 = _1289[57:42];
    assign _1398 = _359[57:42];
    assign _1397 = _398[57:42];
    assign _1395 = f_beat_r == _3742;
    assign _1396 = f_in_fetch & _1395;
    assign _1399 = _1396 ? _1398 : _1397;
    assign _1401 = _468 ? _1400 : _1399;
    assign _1402 = { gnd,
                     _1401 };
    assign _1405 = _1402 + _1404;
    always @(posedge _386) begin
        if (_384)
            _1408 <= _1426;
        else
            _1408 <= _1405;
    end
    assign _1393 = { gnd,
                     _1390 };
    assign _1409 = _1393 < _1408;
    assign _1410 = ~ _1409;
    assign _1414 = _1410 | _1413;
    assign _1430 = _1414 & _1429;
    assign _1335 = _921[25:24];
    always @* begin
        case (_1335)
        0:
            _1390 = f_clk0;
        1:
            _1390 = _452;
        2:
            _1390 = _455;
        default:
            _1390 = _455;
        endcase
    end
    assign _1392 = _1390 == _1342;
    assign _1434 = _1392 ? _1433 : _1430;
    assign _1384 = f_changed_all & f_chgmask3;
    assign _1386 = _1384 == _1580;
    assign _1387 = ~ _1386;
    assign _1383 = f_chgmask3 == _1580;
    assign _1388 = _1383 | _1387;
    assign _1377 = _921[7:0];
    assign _1375 = _921[15:8];
    assign _1376 = f_pins_s ^ _1375;
    assign _1378 = _1376 & _1377;
    assign _1380 = _1378 == _1580;
    assign _1381 = f_valid3 & _1380;
    assign _1389 = _1381 & _1388;
    assign _1435 = _1389 & _1434;
    assign _1445 = _1435 & _1444;
    assign _1481 = _1445 & _1480;
    assign _1482 = f_in_eval & _1481;
    assign _1486 = _1482 & _1485;
    assign f_fire3 = _1486 & _936;
    assign _901 = f_chgmask0 & f_multi_eff;
    assign _903 = _901 == _1580;
    assign _889 = _753 == _1342;
    assign _885 = _753 == _1471;
    assign _886 = _885 & _863;
    assign _883 = _460 == _749;
    assign _887 = _883 | _886;
    assign _890 = _458 ? _889 : _887;
    assign _880 = _879[3:0];
    assign _882 = _880 == _2517;
    assign _891 = _882 | _890;
    assign _875 = _753 == _1342;
    assign _871 = _753 == _1471;
    assign _872 = _871 & _863;
    assign _869 = _460 == _749;
    assign _873 = _869 | _872;
    assign _876 = _458 ? _875 : _873;
    assign _867 = _733 == _1342;
    assign _862 = { _1360,
                    f_adjage0 };
    assign _863 = _456 < _862;
    assign _857 = _733 == _1471;
    assign _864 = _857 & _863;
    assign _855 = _460 == _730;
    assign _865 = _855 | _864;
    assign _868 = _458 ? _867 : _865;
    assign _854 = _409[104:103];
    always @* begin
        case (_854)
        0:
            _892 = vdd;
        1:
            _892 = _868;
        2:
            _892 = _876;
        default:
            _892 = _891;
        endcase
    end
    assign _853 = ~ _852;
    assign _893 = _853 | _892;
    assign _753 = _409[57:42];
    assign _755 = _753 == _1342;
    assign _743 = f_shadow0[121:106];
    assign _741 = _359[121:106];
    assign _740 = _407[121:106];
    assign _738 = f_beat_r == _3724;
    assign _739 = f_in_fetch & _738;
    assign _742 = _739 ? _741 : _740;
    assign _744 = _468 ? _743 : _742;
    assign _745 = { gnd,
                    _744 };
    assign _746 = _745 + _726;
    always @(posedge _386) begin
        if (_384)
            _749 <= _1426;
        else
            _749 <= _746;
    end
    assign _750 = _749 < _460;
    assign _751 = ~ _750;
    assign _733 = _409[41:26];
    assign _735 = _733 == _1471;
    assign _726 = { _1403,
                    _725 };
    assign _478 = f_shadow0[105:90];
    assign _473 = _359[105:90];
    assign _472 = _407[105:90];
    assign _470 = f_beat_r == _3724;
    assign _471 = f_in_fetch & _470;
    assign _474 = _471 ? _473 : _472;
    assign _479 = _468 ? _478 : _474;
    assign _480 = { gnd,
                    _479 };
    assign _727 = _480 + _726;
    always @(posedge _386) begin
        if (_384)
            _730 <= _1426;
        else
            _730 <= _727;
    end
    assign _460 = { gnd,
                    _456 };
    assign _731 = _460 < _730;
    assign _732 = ~ _731;
    assign _736 = _732 | _735;
    assign _752 = _736 & _751;
    assign _446 = _409[25:24];
    always @* begin
        case (_446)
        0:
            _456 = f_clk0;
        1:
            _456 = _452;
        2:
            _456 = _455;
        default:
            _456 = _455;
        endcase
    end
    assign _458 = _456 == _1342;
    assign _756 = _458 ? _755 : _752;
    assign _440 = f_changed_all & f_chgmask0;
    assign _442 = _440 == _1580;
    assign _443 = ~ _442;
    assign _426 = f_chgmask0 == _1580;
    assign _444 = _426 | _443;
    assign _419 = _409[7:0];
    assign _417 = _409[15:8];
    assign _418 = f_pins_s ^ _417;
    assign _420 = _418 & _419;
    assign _422 = _420 == _1580;
    assign _7567 = f_beat_r == _3742;
    assign _7568 = _7567 ? _359 : _398;
    assign _7559 = f_beat_r + _3724;
    assign _7561 = _2023 ? _1353 : _7559;
    assign _7555 = _7509 ? _1353 : f_beat_r;
    assign _7550 = f_policy == _1572;
    assign _7552 = _7550 ? _1353 : f_beat_r;
    assign _2922 = f_changed_all & f_watch;
    assign _2924 = _2922 == _1580;
    assign _2925 = ~ _2924;
    assign _2920 = ~ _1488;
    assign _2921 = f_in_eval & _2920;
    assign f_unexp_now = _2921 & _2925;
    assign _4373 = ~ f_amb_now;
    assign _4374 = _2919 & _4373;
    assign _4376 = _4374 ? _4001 : _4372;
    assign _4377 = _1488 ? _4372 : _4376;
    assign _4372 = f_act_en ? _1345 : _2917;
    assign _4370 = _393 == _1572;
    assign _4378 = _4370 ? _4377 : _4372;
    assign _123 = _4378;
    always @(posedge _386) begin
        if (_384)
            _2917 <= _1345;
        else
            _2917 <= _123;
    end
    assign _2918 = ~ _2917;
    assign _7544 = { _1360,
                     _5396 };
    assign _7540 = 16'b0000000000000001;
    assign _7541 = f_clk0 + _7540;
    assign _7537 = f_clk0 == _1342;
    assign _7538 = ~ _7537;
    assign _7539 = f_tick & _7538;
    assign _7542 = _7539 ? _7541 : f_clk0;
    assign _7534 = f_a_rst[0:0];
    assign _2666 = f_pf_got == _3736;
    assign _2667 = _2666 & f_pf_infl;
    assign _2664 = f_pf_got[2:2];
    assign _2668 = _2664 | _2667;
    assign _2022 = f_pf_loc == _1500;
    assign _4427 = _4426 ? _4422 : f_pf_loc;
    assign _124 = _4427;
    always @(posedge _386) begin
        if (_384)
            f_pf_loc <= _7960;
        else
            f_pf_loc <= _124;
    end
    assign _4419 = _4401 ? _4380 : _4384;
    assign _4418 = _4404 ? _4389 : _4394;
    assign _4420 = _4415 ? _4419 : _4418;
    assign _4416 = _4404 | _4406;
    assign _4415 = _4401 | _4402;
    assign _4417 = _4415 | _4416;
    assign _4421 = _4417 ? _4420 : _4394;
    assign _4412 = _4383 ? _4380 : _4384;
    assign _4411 = _4392 ? _4389 : _4394;
    assign _4413 = _4408 ? _4412 : _4411;
    assign _4409 = _4392 | _4397;
    assign _4408 = _4383 | _4387;
    assign _4410 = _4408 | _4409;
    assign _4414 = _4410 ? _4413 : _4394;
    assign _1439 = _921[62:62];
    assign _1438 = _1436 == _2517;
    assign _1440 = _1438 & _1439;
    assign _1441 = _1440 & f_tx_last;
    assign _1442 = ~ _1441;
    assign _1436 = _921[61:58];
    always @* begin
        case (_1436)
        0:
            _1443 = _1442;
        1:
            _1443 = _772;
        2:
            _1443 = _776;
        3:
            _1443 = _780;
        4:
            _1443 = f_tx_empty;
        5:
            _1443 = _784;
        6:
            _1443 = f_flag6;
        7:
            _1443 = _805;
        8:
            _1443 = _810;
        9:
            _1443 = _813;
        10:
            _1443 = _816;
        11:
            _1443 = _819;
        12:
            _1443 = _824;
        13:
            _1443 = _827;
        14:
            _1443 = _841;
        default:
            _1443 = _844;
        endcase
    end
    assign _1444 = _1443 ^ _1439;
    assign _4406 = _4397 & _1444;
    assign _4404 = _4392 & _1223;
    assign _4402 = _4387 & _1057;
    assign _761 = _409[62:62];
    assign _760 = _758 == _2517;
    assign _762 = _760 & _761;
    assign _766 = _762 & f_tx_last;
    assign _767 = ~ _766;
    assign _758 = _409[61:58];
    always @* begin
        case (_758)
        0:
            _845 = _767;
        1:
            _845 = _772;
        2:
            _845 = _776;
        3:
            _845 = _780;
        4:
            _845 = f_tx_empty;
        5:
            _845 = _784;
        6:
            _845 = f_flag6;
        7:
            _845 = _805;
        8:
            _845 = _810;
        9:
            _845 = _813;
        10:
            _845 = _816;
        11:
            _845 = _819;
        12:
            _845 = _824;
        13:
            _845 = _827;
        14:
            _845 = _841;
        default:
            _845 = _844;
        endcase
    end
    assign _846 = _845 ^ _761;
    assign _4401 = _4383 & _846;
    assign _4403 = _4401 | _4402;
    assign _4405 = _4403 | _4404;
    assign _4407 = _4405 | _4406;
    assign _4422 = _4407 ? _4421 : _4414;
    assign _4423 = _4422 == f_pf_loc;
    assign _4424 = ~ _4423;
    assign _4400 = ~ f_pf_on;
    assign _4425 = _4400 | _4424;
    assign _4395 = _4394 == _1500;
    assign _4396 = ~ _4395;
    assign _4397 = f_valid3 & _4396;
    assign _4390 = _4389 == _1500;
    assign _4391 = ~ _4390;
    assign _4392 = f_valid2 & _4391;
    assign _4385 = _4384 == _1500;
    assign _4386 = ~ _4385;
    assign _4387 = f_valid1 & _4386;
    assign _4394 = _921[110:105];
    assign _4389 = _915[110:105];
    assign _4384 = _909[110:105];
    assign _1265 = f_chgmask2 & f_multi_eff;
    assign _1267 = _1265 == _1580;
    assign _1258 = _1210 == _1342;
    assign _1254 = _1210 == _1471;
    assign _1255 = _1254 & _1235;
    assign _1252 = _1123 == _1206;
    assign _1256 = _1252 | _1255;
    assign _1259 = _1122 ? _1258 : _1256;
    assign _1249 = _879[3:0];
    assign _1251 = _1249 == _2517;
    assign _1260 = _1251 | _1259;
    assign _1247 = _1210 == _1342;
    assign _1243 = _1210 == _1471;
    assign _1244 = _1243 & _1235;
    assign _1241 = _1123 == _1206;
    assign _1245 = _1241 | _1244;
    assign _1248 = _1122 ? _1247 : _1245;
    assign _1239 = _1190 == _1342;
    assign _1234 = { _1360,
                     f_adjage2 };
    assign _1235 = _1120 < _1234;
    assign _1229 = _1190 == _1471;
    assign _1236 = _1229 & _1235;
    assign _1227 = _1123 == _1187;
    assign _1237 = _1227 | _1236;
    assign _1240 = _1122 ? _1239 : _1237;
    assign _1226 = _915[104:103];
    always @* begin
        case (_1226)
        0:
            _1261 = vdd;
        1:
            _1261 = _1240;
        2:
            _1261 = _1248;
        default:
            _1261 = _1260;
        endcase
    end
    assign _1225 = ~ _852;
    assign _1262 = _1225 | _1261;
    assign _1218 = _915[62:62];
    assign _1217 = _1215 == _2517;
    assign _1219 = _1217 & _1218;
    assign _1220 = _1219 & f_tx_last;
    assign _1221 = ~ _1220;
    assign _1215 = _915[61:58];
    always @* begin
        case (_1215)
        0:
            _1222 = _1221;
        1:
            _1222 = _772;
        2:
            _1222 = _776;
        3:
            _1222 = _780;
        4:
            _1222 = f_tx_empty;
        5:
            _1222 = _784;
        6:
            _1222 = f_flag6;
        7:
            _1222 = _805;
        8:
            _1222 = _810;
        9:
            _1222 = _813;
        10:
            _1222 = _816;
        11:
            _1222 = _819;
        12:
            _1222 = _824;
        13:
            _1222 = _827;
        14:
            _1222 = _841;
        default:
            _1222 = _844;
        endcase
    end
    assign _1223 = _1222 ^ _1218;
    assign _1210 = _915[57:42];
    assign _1212 = _1210 == _1342;
    assign _1200 = f_shadow2[89:74];
    assign _1198 = _359[89:74];
    assign _1197 = _401[89:74];
    assign _1195 = f_beat_r == _3736;
    assign _1196 = f_in_fetch & _1195;
    assign _1199 = _1196 ? _1198 : _1197;
    assign _1201 = _468 ? _1200 : _1199;
    assign _1202 = { gnd,
                     _1201 };
    assign _1203 = _1202 + _1183;
    always @(posedge _386) begin
        if (_384)
            _1206 <= _1426;
        else
            _1206 <= _1203;
    end
    assign _1207 = _1206 < _1123;
    assign _1208 = ~ _1207;
    assign _1190 = _915[41:26];
    assign _1192 = _1190 == _1471;
    assign _1183 = { _1403,
                     _1182 };
    assign _1133 = f_shadow2[73:58];
    assign _1128 = _359[73:58];
    assign _1127 = _401[73:58];
    assign _1125 = f_beat_r == _3736;
    assign _1126 = f_in_fetch & _1125;
    assign _1129 = _1126 ? _1128 : _1127;
    assign _1134 = _468 ? _1133 : _1129;
    assign _1135 = { gnd,
                     _1134 };
    assign _1184 = _1135 + _1183;
    always @(posedge _386) begin
        if (_384)
            _1187 <= _1426;
        else
            _1187 <= _1184;
    end
    assign _1123 = { gnd,
                     _1120 };
    assign _1188 = _1123 < _1187;
    assign _1189 = ~ _1188;
    assign _1193 = _1189 | _1192;
    assign _1209 = _1193 & _1208;
    assign _1119 = _915[25:24];
    always @* begin
        case (_1119)
        0:
            _1120 = f_clk0;
        1:
            _1120 = _452;
        2:
            _1120 = _455;
        default:
            _1120 = _455;
        endcase
    end
    assign _1122 = _1120 == _1342;
    assign _1213 = _1122 ? _1212 : _1209;
    assign _1113 = f_changed_all & f_chgmask2;
    assign _1115 = _1113 == _1580;
    assign _1116 = ~ _1115;
    assign _1112 = f_chgmask2 == _1580;
    assign _1117 = _1112 | _1116;
    assign _1106 = _915[7:0];
    assign _1104 = _915[15:8];
    assign _1105 = f_pins_s ^ _1104;
    assign _1107 = _1105 & _1106;
    assign _1109 = _1107 == _1580;
    assign _1110 = f_valid2 & _1109;
    assign _1118 = _1110 & _1117;
    assign _1214 = _1118 & _1213;
    assign _1224 = _1214 & _1223;
    assign _1263 = _1224 & _1262;
    assign _1264 = f_in_eval & _1263;
    assign _1268 = _1264 & _1267;
    assign f_fire2 = _1268 & _936;
    assign _1272 = f_fire2 ? _1572 : _1630;
    assign _935 = f_policy == _1571;
    assign f_valid3 = _921[111:111];
    assign _925 = f_valid3 ? f_chgmask3 : _1580;
    assign f_valid2 = _915[111:111];
    assign _919 = f_valid2 ? f_chgmask2 : _1580;
    assign _913 = f_valid1 ? f_chgmask1 : _1580;
    assign _907 = f_valid0 ? f_chgmask0 : _1580;
    assign _908 = f_watch | _907;
    assign _914 = _908 | _913;
    assign _920 = _914 | _919;
    assign f_relevant = _920 | _925;
    assign _927 = f_multi_eff & f_relevant;
    assign _929 = _927 == _1580;
    assign _930 = ~ _929;
    assign f_amb_now = f_in_eval & _930;
    assign _932 = ~ f_amb_now;
    assign _936 = _932 | _935;
    assign _899 = f_changed & f_chg_now;
    assign _4432 = f_changed & f_chg_now;
    assign _4433 = _898 | _4432;
    assign _4429 = _393 == _1572;
    assign _4431 = _4429 ? _1580 : _898;
    assign _4428 = _393 == _1571;
    assign _4434 = _4428 ? _4433 : _4431;
    assign _4436 = _2654 ? _1580 : _4434;
    assign _125 = _4436;
    always @(posedge _386) begin
        if (_384)
            _898 <= _1580;
        else
            _898 <= _125;
    end
    assign f_multi_eff = _898 | _899;
    assign _1099 = f_chgmask1 & f_multi_eff;
    assign _1101 = _1099 == _1580;
    assign _1092 = _1044 == _1342;
    assign _1088 = _1044 == _1471;
    assign _1089 = _1088 & _1069;
    assign _1086 = _957 == _1040;
    assign _1090 = _1086 | _1089;
    assign _1093 = _956 ? _1092 : _1090;
    assign _878 = 16'b1010110011100001;
    assign _4441 = _879[10:10];
    assign _4440 = _879[12:12];
    assign _4442 = _4440 ^ _4441;
    assign _4439 = _879[13:13];
    assign _4443 = _4439 ^ _4442;
    assign _4438 = _879[15:15];
    assign _4444 = _4438 ^ _4443;
    assign _4437 = _879[14:0];
    assign _4445 = { _4437,
                     _4444 };
    assign _126 = _4445;
    always @(posedge _386) begin
        if (_384)
            _879 <= _878;
        else
            _879 <= _126;
    end
    assign _1083 = _879[3:0];
    assign _1085 = _1083 == _2517;
    assign _1094 = _1085 | _1093;
    assign _1081 = _1044 == _1342;
    assign _1077 = _1044 == _1471;
    assign _1078 = _1077 & _1069;
    assign _1075 = _957 == _1040;
    assign _1079 = _1075 | _1078;
    assign _1082 = _956 ? _1081 : _1079;
    assign _1073 = _1024 == _1342;
    assign _1068 = { _1360,
                     f_adjage1 };
    assign _1069 = _954 < _1068;
    assign _1063 = _1024 == _1471;
    assign _1070 = _1063 & _1069;
    assign _1061 = _957 == _1021;
    assign _1071 = _1061 | _1070;
    assign _1074 = _956 ? _1073 : _1071;
    assign _1060 = _909[104:103];
    always @* begin
        case (_1060)
        0:
            _1095 = vdd;
        1:
            _1095 = _1074;
        2:
            _1095 = _1082;
        default:
            _1095 = _1094;
        endcase
    end
    assign _4446 = _1491[1:0];
    assign _4447 = _2654 ? _4446 : _850;
    assign _127 = _4447;
    always @(posedge _386) begin
        if (_384)
            _850 <= _2875;
        else
            _850 <= _127;
    end
    assign _852 = _850 == _1572;
    assign _1059 = ~ _852;
    assign _1096 = _1059 | _1095;
    assign _4451 = _4134 ? _4001 : _4449;
    assign _4449 = _4100 ? _4001 : _844;
    assign _4452 = _1886 ? _4451 : _4449;
    assign _4454 = _4086 ? _1345 : _4452;
    assign _4456 = _3828 ? _1345 : _4454;
    assign _128 = _4456;
    always @(posedge _386) begin
        if (_384)
            _844 <= _1345;
        else
            _844 <= _128;
    end
    assign _4960 = _4475[7:0];
    assign _4961 = _4960 == _4759;
    assign _4926 = _4475[7:0];
    assign _4927 = _4926 + _4759;
    assign _4928 = { _1580,
                     _4927 };
    assign _4922 = 16'b1010000000000001;
    assign _4920 = _4914[15:1];
    assign _4921 = { _1345,
                     _4920 };
    assign _4923 = _4921 ^ _4922;
    assign _4917 = _4914[15:1];
    assign _4918 = { _1345,
                     _4917 };
    assign _4910 = _4904[15:1];
    assign _4911 = { _1345,
                     _4910 };
    assign _4913 = _4911 ^ _4922;
    assign _4907 = _4904[15:1];
    assign _4908 = { _1345,
                     _4907 };
    assign _4900 = _4894[15:1];
    assign _4901 = { _1345,
                     _4900 };
    assign _4903 = _4901 ^ _4922;
    assign _4897 = _4894[15:1];
    assign _4898 = { _1345,
                     _4897 };
    assign _4890 = _4884[15:1];
    assign _4891 = { _1345,
                     _4890 };
    assign _4893 = _4891 ^ _4922;
    assign _4887 = _4884[15:1];
    assign _4888 = { _1345,
                     _4887 };
    assign _4880 = _4874[15:1];
    assign _4881 = { _1345,
                     _4880 };
    assign _4883 = _4881 ^ _4922;
    assign _4877 = _4874[15:1];
    assign _4878 = { _1345,
                     _4877 };
    assign _4870 = _4864[15:1];
    assign _4871 = { _1345,
                     _4870 };
    assign _4873 = _4871 ^ _4922;
    assign _4867 = _4864[15:1];
    assign _4868 = { _1345,
                     _4867 };
    assign _4860 = _4854[15:1];
    assign _4861 = { _1345,
                     _4860 };
    assign _4863 = _4861 ^ _4922;
    assign _4857 = _4854[15:1];
    assign _4858 = { _1345,
                     _4857 };
    assign _4850 = _4844[15:1];
    assign _4851 = { _1345,
                     _4850 };
    assign _4853 = _4851 ^ _4922;
    assign _4847 = _4844[15:1];
    assign _4848 = { _1345,
                     _4847 };
    assign _4843 = { _1580,
                     _4759 };
    assign _4844 = _4475 ^ _4843;
    assign _4845 = _4844[0:0];
    assign _4854 = _4845 ? _4853 : _4848;
    assign _4855 = _4854[0:0];
    assign _4864 = _4855 ? _4863 : _4858;
    assign _4865 = _4864[0:0];
    assign _4874 = _4865 ? _4873 : _4868;
    assign _4875 = _4874[0:0];
    assign _4884 = _4875 ? _4883 : _4878;
    assign _4885 = _4884[0:0];
    assign _4894 = _4885 ? _4893 : _4888;
    assign _4895 = _4894[0:0];
    assign _4904 = _4895 ? _4903 : _4898;
    assign _4905 = _4904[0:0];
    assign _4914 = _4905 ? _4913 : _4908;
    assign _4915 = _4914[0:0];
    assign _4924 = _4915 ? _4923 : _4918;
    assign _4838 = 8'b00000111;
    assign _4835 = _4830[6:0];
    assign _4837 = { _4835,
                     _1345 };
    assign _4839 = _4837 ^ _4838;
    assign _4832 = _4830[6:0];
    assign _4834 = { _4832,
                     _1345 };
    assign _4825 = _4820[6:0];
    assign _4827 = { _4825,
                     _1345 };
    assign _4829 = _4827 ^ _4838;
    assign _4822 = _4820[6:0];
    assign _4824 = { _4822,
                     _1345 };
    assign _4815 = _4810[6:0];
    assign _4817 = { _4815,
                     _1345 };
    assign _4819 = _4817 ^ _4838;
    assign _4812 = _4810[6:0];
    assign _4814 = { _4812,
                     _1345 };
    assign _4805 = _4800[6:0];
    assign _4807 = { _4805,
                     _1345 };
    assign _4809 = _4807 ^ _4838;
    assign _4802 = _4800[6:0];
    assign _4804 = { _4802,
                     _1345 };
    assign _4795 = _4790[6:0];
    assign _4797 = { _4795,
                     _1345 };
    assign _4799 = _4797 ^ _4838;
    assign _4792 = _4790[6:0];
    assign _4794 = { _4792,
                     _1345 };
    assign _4785 = _4780[6:0];
    assign _4787 = { _4785,
                     _1345 };
    assign _4789 = _4787 ^ _4838;
    assign _4782 = _4780[6:0];
    assign _4784 = { _4782,
                     _1345 };
    assign _4775 = _4770[6:0];
    assign _4777 = { _4775,
                     _1345 };
    assign _4779 = _4777 ^ _4838;
    assign _4772 = _4770[6:0];
    assign _4774 = { _4772,
                     _1345 };
    assign _4765 = _4760[6:0];
    assign _4767 = { _4765,
                     _1345 };
    assign _4769 = _4767 ^ _4838;
    assign _4762 = _4760[6:0];
    assign _4764 = { _4762,
                     _1345 };
    always @(posedge _386) begin
        if (_384)
            _4758 <= _1580;
        else
            _4758 <= _4755;
    end
    assign _4478 = _830[2:2];
    assign _4759 = _4478 ? _4758 : f_eng_d;
    assign _4477 = _4475[7:0];
    assign _4760 = _4477 ^ _4759;
    assign _4761 = _4760[7:7];
    assign _4770 = _4761 ? _4769 : _4764;
    assign _4771 = _4770[7:7];
    assign _4780 = _4771 ? _4779 : _4774;
    assign _4781 = _4780[7:7];
    assign _4790 = _4781 ? _4789 : _4784;
    assign _4791 = _4790[7:7];
    assign _4800 = _4791 ? _4799 : _4794;
    assign _4801 = _4800[7:7];
    assign _4810 = _4801 ? _4809 : _4804;
    assign _4811 = _4810[7:7];
    assign _4820 = _4811 ? _4819 : _4814;
    assign _4821 = _4820[7:7];
    assign _4830 = _4821 ? _4829 : _4824;
    assign _4831 = _4830[7:7];
    assign _4840 = _4831 ? _4839 : _4834;
    assign _4841 = { _1580,
                     _4840 };
    assign _4471 = _4457 == _1572;
    assign _4474 = _4471 ? _1342 : _1471;
    assign _4932 = _4457 == _2875;
    assign _4934 = _4932 ? _1471 : _4474;
    assign _4930 = _4466 ? _4929 : _3771;
    assign _4935 = _4460 ? _4934 : _4930;
    assign _129 = _4935;
    always @(posedge _386) begin
        if (_384)
            _3771 <= _1471;
        else
            _3771 <= _129;
    end
    assign _4951 = _4466 ? _1345 : _4469;
    assign _4947 = f_w_rx_pin[2:2];
    assign _4945 = f_w_rx_op == _2875;
    assign _4946 = _1488 & _4945;
    assign _4948 = _4946 & _4947;
    assign _4943 = _4942 | _253;
    assign _4949 = _4943 | _4948;
    assign _4953 = _4949 ? _4001 : _4951;
    assign _4955 = _4460 ? _1345 : _4953;
    assign _130 = _4955;
    always @(posedge _386) begin
        if (_384)
            _4469 <= _1345;
        else
            _4469 <= _130;
    end
    assign _4475 = _4469 ? _4474 : _3771;
    always @* begin
        case (_4457)
        0:
            _4929 = _4475;
        1:
            _4929 = _4841;
        2:
            _4929 = _4924;
        default:
            _4929 = _4928;
        endcase
    end
    assign _4959 = _4929 == _1471;
    assign _4957 = _4457 == _1630;
    assign _4962 = _4957 ? _4961 : _4959;
    assign _4462 = f_act_en & _3962;
    always @(posedge _386) begin
        if (_384)
            _4465 <= _1345;
        else
            _4465 <= _4462;
    end
    assign _4461 = _830[2:2];
    assign _4466 = _4461 ? _4465 : f_eng_push;
    assign _4963 = _4466 ? _4962 : _840;
    assign _4457 = _830[1:0];
    assign _4459 = _4457 == _2875;
    assign _4460 = _2654 | _4459;
    assign _4965 = _4460 ? _1345 : _4963;
    assign _131 = _4965;
    always @(posedge _386) begin
        if (_384)
            _840 <= _1345;
        else
            _840 <= _131;
    end
    assign _4980 = _4972 ^ _4979;
    assign _4988 = _4980 & _4987;
    assign _4990 = _4988 == _1471;
    assign _4967 = ~ _4966;
    assign _4991 = _4967 & _4990;
    assign _4993 = _4991 ? _4001 : _837;
    assign _4994 = _1900 ? _4993 : _837;
    assign _4995 = _4134 ? _837 : _4994;
    assign _4996 = _1886 ? _4995 : _837;
    assign _4998 = _4086 ? _1345 : _4996;
    assign _5000 = _3828 ? _1345 : _4998;
    assign _132 = _5000;
    always @(posedge _386) begin
        if (_384)
            _837 <= _1345;
        else
            _837 <= _132;
    end
    assign _5004 = _1558[2:0];
    assign _5001 = _1628[3:0];
    assign _5003 = _5001 == _2441;
    assign _5005 = _5003 ? _5004 : _830;
    assign _5006 = _4012 ? _5005 : _830;
    assign _133 = _5006;
    always @(posedge _386) begin
        if (_384)
            _830 <= _1353;
        else
            _830 <= _133;
    end
    assign _831 = _830[1:0];
    assign _833 = _831 == _2875;
    assign _834 = ~ _833;
    assign _841 = _834 ? _840 : _837;
    assign _5014 = _332[1:1];
    assign _5015 = ~ _5014;
    assign _5010 = _1628[4:0];
    assign _5012 = _5010 == _3138;
    assign _5007 = _1628[5:5];
    assign _5009 = _5007 == _4001;
    assign _5013 = _5009 & _5012;
    assign _5016 = _5013 & _5015;
    assign _5017 = _5016 ? _1558 : _4986;
    assign _5018 = _4244 ? _5017 : _4986;
    assign _134 = _5018;
    always @(posedge _386) begin
        if (_384)
            _4986 <= _1580;
        else
            _4986 <= _134;
    end
    assign _5026 = _332[1:1];
    assign _5027 = ~ _5026;
    assign _5022 = _1628[4:0];
    assign _5024 = _5022 == _3144;
    assign _5019 = _1628[5:5];
    assign _5021 = _5019 == _4001;
    assign _5025 = _5021 & _5024;
    assign _5028 = _5025 & _5027;
    assign _5029 = _5028 ? _1558 : _4983;
    assign _5030 = _4244 ? _5029 : _4983;
    assign _135 = _5030;
    always @(posedge _386) begin
        if (_384)
            _4983 <= _1580;
        else
            _4983 <= _135;
    end
    assign _4987 = { _4983,
                     _4986 };
    assign _5038 = _332[1:1];
    assign _5039 = ~ _5038;
    assign _5034 = _1628[4:0];
    assign _5036 = _5034 == _3126;
    assign _5031 = _1628[5:5];
    assign _5033 = _5031 == _4001;
    assign _5037 = _5033 & _5036;
    assign _5040 = _5037 & _5039;
    assign _5041 = _5040 ? _1558 : _4978;
    assign _5042 = _4244 ? _5041 : _4978;
    assign _136 = _5042;
    always @(posedge _386) begin
        if (_384)
            _4978 <= _1580;
        else
            _4978 <= _136;
    end
    assign _5050 = _332[1:1];
    assign _5051 = ~ _5050;
    assign _5046 = _1628[4:0];
    assign _5048 = _5046 == _3132;
    assign _5043 = _1628[5:5];
    assign _5045 = _5043 == _4001;
    assign _5049 = _5045 & _5048;
    assign _5052 = _5049 & _5051;
    assign _5053 = _5052 ? _1558 : _4975;
    assign _5054 = _4244 ? _5053 : _4975;
    assign _137 = _5054;
    always @(posedge _386) begin
        if (_384)
            _4975 <= _1580;
        else
            _4975 <= _137;
    end
    assign _4979 = { _4975,
                     _4978 };
    assign _5093 = g_crc_0[31:16];
    assign _5094 = _5093 ^ _4979;
    assign _5095 = _5094 & _4987;
    assign _5097 = _5095 == _1471;
    assign _5068 = _4125 == _5067;
    assign _5069 = ~ _5068;
    assign _5071 = _5061 ? _5070 : g_crc_bad;
    assign _5072 = _1900 ? _5071 : g_crc_bad;
    assign _5073 = _4134 ? g_crc_bad : _5072;
    assign _5074 = _1886 ? _5073 : g_crc_bad;
    assign _5076 = _4086 ? _1345 : _5074;
    assign _138 = _5076;
    always @(posedge _386) begin
        if (_384)
            g_crc_bad <= _1345;
        else
            g_crc_bad <= _138;
    end
    assign _5070 = g_crc_bad | _5069;
    assign _5087 = ~ _5070;
    assign _5085 = 6'b000001;
    assign _5086 = g_left_0 == _5085;
    assign _5088 = _5086 ? _5087 : _827;
    assign _5089 = _5061 ? _5088 : _827;
    assign _5090 = _1900 ? _5089 : _827;
    assign _5091 = _4134 ? _827 : _5090;
    assign _5092 = _1886 ? _5091 : _827;
    assign _5080 = ~ _3828;
    assign _5078 = ~ _4086;
    assign _5077 = g_rx_push & _4966;
    assign _5079 = _5077 & _5078;
    assign _5081 = _5079 & _5080;
    assign _139 = _5081;
    always @(posedge _386) begin
        if (_384)
            g_resid_chk <= _1345;
        else
            g_resid_chk <= _139;
    end
    assign _5098 = g_resid_chk ? _5097 : _5092;
    assign _5100 = _4086 ? _1345 : _5098;
    assign _5102 = _3828 ? _1345 : _5100;
    assign _140 = _5102;
    always @(posedge _386) begin
        if (_384)
            _827 <= _1345;
        else
            _827 <= _140;
    end
    assign _5106 = _4077 ? _4001 : _5104;
    assign _5104 = _4043 ? _4001 : _819;
    assign _5107 = _2280 ? _5106 : _5104;
    assign _5109 = _4029 ? _1345 : _5107;
    assign _5111 = _3786 ? _1345 : _5109;
    assign _141 = _5111;
    always @(posedge _386) begin
        if (_384)
            _819 <= _1345;
        else
            _819 <= _141;
    end
    assign _5126 = _5118 ^ _5125;
    assign _5134 = _5126 & _5133;
    assign _5136 = _5134 == _1471;
    assign _5113 = ~ _5112;
    assign _5137 = _5113 & _5136;
    assign _5139 = _5137 ? _4001 : _816;
    assign _5140 = _2294 ? _5139 : _816;
    assign _5141 = _4077 ? _816 : _5140;
    assign _5142 = _2280 ? _5141 : _816;
    assign _5144 = _4029 ? _1345 : _5142;
    assign _5146 = _3786 ? _1345 : _5144;
    assign _142 = _5146;
    always @(posedge _386) begin
        if (_384)
            _816 <= _1345;
        else
            _816 <= _142;
    end
    assign _5154 = _332[0:0];
    assign _5155 = ~ _5154;
    assign _5150 = _1628[4:0];
    assign _5152 = _5150 == _3138;
    assign _5147 = _1628[5:5];
    assign _5149 = _5147 == _1345;
    assign _5153 = _5149 & _5152;
    assign _5156 = _5153 & _5155;
    assign _5157 = _5156 ? _1558 : _5132;
    assign _5158 = _4244 ? _5157 : _5132;
    assign _143 = _5158;
    always @(posedge _386) begin
        if (_384)
            _5132 <= _1580;
        else
            _5132 <= _143;
    end
    assign _5166 = _332[0:0];
    assign _5167 = ~ _5166;
    assign _5162 = _1628[4:0];
    assign _5164 = _5162 == _3144;
    assign _5159 = _1628[5:5];
    assign _5161 = _5159 == _1345;
    assign _5165 = _5161 & _5164;
    assign _5168 = _5165 & _5167;
    assign _5169 = _5168 ? _1558 : _5129;
    assign _5170 = _4244 ? _5169 : _5129;
    assign _144 = _5170;
    always @(posedge _386) begin
        if (_384)
            _5129 <= _1580;
        else
            _5129 <= _144;
    end
    assign _5133 = { _5129,
                     _5132 };
    assign _5178 = _332[0:0];
    assign _5179 = ~ _5178;
    assign _5174 = _1628[4:0];
    assign _5176 = _5174 == _3126;
    assign _5171 = _1628[5:5];
    assign _5173 = _5171 == _1345;
    assign _5177 = _5173 & _5176;
    assign _5180 = _5177 & _5179;
    assign _5181 = _5180 ? _1558 : _5124;
    assign _5182 = _4244 ? _5181 : _5124;
    assign _145 = _5182;
    always @(posedge _386) begin
        if (_384)
            _5124 <= _1580;
        else
            _5124 <= _145;
    end
    assign _5190 = _332[0:0];
    assign _5191 = ~ _5190;
    assign _5186 = _1628[4:0];
    assign _5188 = _5186 == _3132;
    assign _5183 = _1628[5:5];
    assign _5185 = _5183 == _1345;
    assign _5189 = _5185 & _5188;
    assign _5192 = _5189 & _5191;
    assign _5193 = _5192 ? _1558 : _5121;
    assign _5194 = _4244 ? _5193 : _5121;
    assign _146 = _5194;
    always @(posedge _386) begin
        if (_384)
            _5121 <= _1580;
        else
            _5121 <= _146;
    end
    assign _5125 = { _5121,
                     _5124 };
    assign _5233 = g_crc[31:16];
    assign _5234 = _5233 ^ _5125;
    assign _5235 = _5234 & _5133;
    assign _5237 = _5235 == _1471;
    assign _5208 = _4068 == _5207;
    assign _5209 = ~ _5208;
    assign _5211 = _5201 ? _5210 : g_crc_bad_0;
    assign _5212 = _2294 ? _5211 : g_crc_bad_0;
    assign _5213 = _4077 ? g_crc_bad_0 : _5212;
    assign _5214 = _2280 ? _5213 : g_crc_bad_0;
    assign _5216 = _4029 ? _1345 : _5214;
    assign _147 = _5216;
    always @(posedge _386) begin
        if (_384)
            g_crc_bad_0 <= _1345;
        else
            g_crc_bad_0 <= _147;
    end
    assign _5210 = g_crc_bad_0 | _5209;
    assign _5227 = ~ _5210;
    assign _5226 = g_left == _5085;
    assign _5228 = _5226 ? _5227 : _813;
    assign _5229 = _5201 ? _5228 : _813;
    assign _5230 = _2294 ? _5229 : _813;
    assign _5231 = _4077 ? _813 : _5230;
    assign _5232 = _2280 ? _5231 : _813;
    assign _5220 = ~ _3786;
    assign _5218 = ~ _4029;
    assign _5217 = g_rx_push_0 & _5112;
    assign _5219 = _5217 & _5218;
    assign _5221 = _5219 & _5220;
    assign _148 = _5221;
    always @(posedge _386) begin
        if (_384)
            g_resid_chk_0 <= _1345;
        else
            g_resid_chk_0 <= _148;
    end
    assign _5238 = g_resid_chk_0 ? _5237 : _5232;
    assign _5240 = _4029 ? _1345 : _5238;
    assign _5242 = _3786 ? _1345 : _5240;
    assign _149 = _5242;
    always @(posedge _386) begin
        if (_384)
            _813 <= _1345;
        else
            _813 <= _149;
    end
    assign _5244 = _3923 == _2492;
    assign _5245 = _5244 ? _1558 : _803;
    assign _5246 = _3921 ? _5245 : _803;
    assign _150 = _5246;
    always @(posedge _386) begin
        if (_384)
            _803 <= _1580;
        else
            _803 <= _150;
    end
    assign _804 = _803[6:0];
    assign _800 = f_rx_sr[7:1];
    assign _805 = _800 == _804;
    assign _798 = f_rx_sr[7:7];
    assign _796 = f_rx_sr[6:6];
    assign _794 = f_rx_sr[5:5];
    assign _792 = f_rx_sr[4:4];
    assign _790 = f_rx_sr[3:3];
    assign _788 = f_rx_sr[2:2];
    assign _786 = f_rx_sr[1:1];
    assign _785 = f_rx_sr[0:0];
    assign _787 = _785 ^ _786;
    assign _789 = _787 ^ _788;
    assign _791 = _789 ^ _790;
    assign _793 = _791 ^ _792;
    assign _795 = _793 ^ _794;
    assign _797 = _795 ^ _796;
    assign f_flag6 = _797 ^ _798;
    assign _783 = 6'b100000;
    assign _5285 = f_rx_used + _5085;
    assign _5283 = f_rx_used - _5085;
    assign _5286 = _3005 ? _5285 : _5283;
    assign _5279 = f_rx_rc - _5085;
    assign _5280 = _3024 ? _5279 : f_rx_rc;
    assign _5275 = ~ _253;
    assign _5268 = ~ f_eng_push;
    assign _5269 = _4942 & _5268;
    assign _5257 = _4942 & f_eng_push;
    assign _5256 = _5255 | _4942;
    assign _5258 = _3883 ? _5257 : _5256;
    assign _5251 = ~ _3883;
    assign _5252 = _5251 & _4942;
    assign _5259 = f_eng_wait ? _5258 : _5252;
    assign _5248 = ~ f_eng_push;
    assign _5247 = ~ f_eng_wait;
    assign _5249 = _5247 & _5248;
    assign _5250 = _253 | _5249;
    assign _5261 = _5250 ? _1345 : _5259;
    assign _151 = _5261;
    always @(posedge _386) begin
        if (_384)
            _5255 <= _1345;
        else
            _5255 <= _151;
    end
    assign _5270 = _5255 | _5269;
    assign _5267 = f_eng_wait & _3883;
    assign _5271 = _5267 & _5270;
    assign _5264 = ~ f_eng_push;
    assign _5265 = _5264 | _3883;
    assign _4938 = f_w_rx_pin[1:1];
    assign _4936 = ~ f_entry_now;
    assign _4937 = _3861 & _4936;
    assign _4939 = _4937 & _4938;
    always @(posedge _386) begin
        if (_384)
            _4942 <= _1345;
        else
            _4942 <= _4939;
    end
    assign _5262 = ~ f_eng_wait;
    assign _5263 = _5262 & _4942;
    assign _5266 = _5263 & _5265;
    assign _5272 = _5266 | _5271;
    assign _152 = _5272;
    assign _5276 = _152 & _5275;
    assign _5274 = ~ _5273;
    assign _5277 = _5274 | _5276;
    assign _5288 = _5277 ? _5287 : _5280;
    always @(posedge _386) begin
        if (_384)
            _5291 <= _7960;
        else
            _5291 <= _5288;
    end
    assign f_rx_rc = _5291;
    assign _3022 = f_rx_rc == _7960;
    assign _3023 = ~ _3022;
    assign _5293 = _1542 == _3748;
    assign _4320 = _1529 & _1534;
    assign _4321 = _4320 & _1539;
    assign _5294 = _4321 & _5293;
    assign _5297 = _5294 ? _4001 : _1345;
    assign _154 = _5297;
    always @(posedge _386) begin
        if (_384)
            _3020 <= _1345;
        else
            _3020 <= _154;
    end
    assign _3024 = _3020 & _3023;
    assign _3004 = ~ _253;
    assign _3002 = ~ _784;
    assign _5304 = ~ _5303;
    assign _5300 = f_eng_wait | f_eng_push;
    assign _5298 = _3814 | _3817;
    assign _5299 = _3778 | _5298;
    assign _5301 = _5299 | _5300;
    assign _5305 = _5301 & _5304;
    assign f_rx_push = _5305;
    assign _3003 = f_rx_push & _3002;
    assign _3005 = _3003 & _3004;
    assign _5281 = _3005 ^ _3024;
    assign _5287 = _5281 ? _5286 : f_rx_used;
    assign _5306 = _253 ? _5280 : _5287;
    always @(posedge _386) begin
        if (_384)
            _5309 <= _7960;
        else
            _5309 <= _5306;
    end
    assign f_rx_used = _5309;
    assign _784 = f_rx_used == _783;
    assign _780 = f_rx_sr[0:0];
    assign _5329 = f_tx_sr[7:1];
    assign _5330 = { vdd,
                     _5329 };
    assign _5325 = f_tx_sr[7:4];
    assign _5326 = { _2441,
                     _5325 };
    assign _5322 = f_tx_sr[7:2];
    assign _5323 = { _1630,
                     _5322 };
    assign _5319 = f_tx_sr[7:1];
    assign _5320 = { vdd,
                     _5319 };
    assign _2730 = f_w_rx_pin[1:0];
    assign _2723 = f_w_rx_op == _2875;
    assign _2731 = _2723 ? _2730 : _2875;
    always @* begin
        case (_2731)
        0:
            _5328 = _5320;
        1:
            _5328 = _5323;
        2:
            _5328 = _5326;
        default:
            _5328 = _1578;
        endcase
    end
    assign _5331 = f_entry_now ? _5330 : _5328;
    assign _5317 = _4755[7:7];
    assign _5316 = _4755[6:6];
    assign _5315 = _4755[5:5];
    assign _5314 = _4755[4:4];
    assign _5313 = _4755[3:3];
    assign _5312 = _4755[2:2];
    assign _5311 = _4755[1:1];
    assign _5310 = _4755[0:0];
    assign _5318 = { _5310,
                     _5311,
                     _5312,
                     _5313,
                     _5314,
                     _5315,
                     _5316,
                     _5317 };
    assign _4755 = f_tx_empty ? _1578 : _4753;
    always @* begin
        case (f_a_tx_op)
        0:
            _5332 = f_tx_sr;
        1:
            _5332 = _4755;
        2:
            _5332 = _5318;
        default:
            _5332 = _5331;
        endcase
    end
    assign _5333 = f_act_en ? _5332 : f_tx_sr;
    assign _157 = _5333;
    always @(posedge _386) begin
        if (_384)
            f_tx_sr <= _1580;
        else
            f_tx_sr <= _157;
    end
    assign _776 = f_tx_sr[0:0];
    assign _5335 = 8'b00001000;
    assign _5338 = _3923 == _2441;
    assign _5339 = _5338 ? _1558 : _5336;
    assign _5340 = _3921 ? _5339 : _5336;
    assign _158 = _5340;
    always @(posedge _386) begin
        if (_384)
            _5336 <= _5335;
        else
            _5336 <= _158;
    end
    assign _5361 = _770 + _2732;
    assign _5345 = _3923 == _2447;
    assign _5346 = _5345 ? _1558 : _5343;
    assign _5347 = _3921 ? _5346 : _5343;
    assign _159 = _5347;
    always @(posedge _386) begin
        if (_384)
            _5343 <= _4838;
        else
            _5343 <= _159;
    end
    assign _5359 = _1491[7:7];
    assign _5362 = _5359 ? _5361 : _5343;
    assign _5358 = _770 - _2732;
    assign _5354 = f_shadow0[30:29];
    assign _5353 = _507[30:29];
    assign _5355 = _2023 ? _5354 : _5353;
    assign _5351 = _921[99:98];
    assign _5350 = _915[99:98];
    assign _5349 = _909[99:98];
    assign _5348 = _409[99:98];
    always @* begin
        case (f_winner)
        0:
            _5352 = _5348;
        1:
            _5352 = _5349;
        2:
            _5352 = _5350;
        default:
            _5352 = _5351;
        endcase
    end
    assign _5356 = f_entry_now ? _5355 : _5352;
    always @* begin
        case (_5356)
        0:
            _5363 = _770;
        1:
            _5363 = _5358;
        2:
            _5363 = _5362;
        default:
            _5363 = _5336;
        endcase
    end
    assign _5364 = f_act_en ? _5363 : _770;
    assign _160 = _5364;
    always @(posedge _386) begin
        if (_384)
            _770 <= _1580;
        else
            _770 <= _160;
    end
    assign _772 = _770 == _1580;
    assign f_tx_head_mark = _4752[8:8];
    assign _5371 = ~ f_tx_empty;
    assign _5373 = _5371 & f_tx_head_mark;
    assign _5368 = f_a_tx_op == _1572;
    assign _5366 = f_a_tx_op == _1571;
    assign _5369 = _5366 | _5368;
    assign _5370 = f_act_en & _5369;
    assign _5374 = _5370 ? _5373 : f_tx_last;
    assign _161 = _5374;
    always @(posedge _386) begin
        if (_384)
            f_tx_last <= _1345;
        else
            f_tx_last <= _161;
    end
    assign _1052 = _909[62:62];
    assign _1051 = _1049 == _2517;
    assign _1053 = _1051 & _1052;
    assign _1054 = _1053 & f_tx_last;
    assign _1055 = ~ _1054;
    assign _1049 = _909[61:58];
    always @* begin
        case (_1049)
        0:
            _1056 = _1055;
        1:
            _1056 = _772;
        2:
            _1056 = _776;
        3:
            _1056 = _780;
        4:
            _1056 = f_tx_empty;
        5:
            _1056 = _784;
        6:
            _1056 = f_flag6;
        7:
            _1056 = _805;
        8:
            _1056 = _810;
        9:
            _1056 = _813;
        10:
            _1056 = _816;
        11:
            _1056 = _819;
        12:
            _1056 = _824;
        13:
            _1056 = _827;
        14:
            _1056 = _841;
        default:
            _1056 = _844;
        endcase
    end
    assign _1057 = _1056 ^ _1052;
    assign _1044 = _909[57:42];
    assign _1046 = _1044 == _1342;
    assign _1034 = f_shadow1[105:90];
    assign _1032 = _359[105:90];
    assign _1031 = _404[105:90];
    assign _1029 = f_beat_r == _3730;
    assign _1030 = f_in_fetch & _1029;
    assign _1033 = _1030 ? _1032 : _1031;
    assign _1035 = _468 ? _1034 : _1033;
    assign _1036 = { gnd,
                     _1035 };
    assign _1037 = _1036 + _1017;
    always @(posedge _386) begin
        if (_384)
            _1040 <= _1426;
        else
            _1040 <= _1037;
    end
    assign _1041 = _1040 < _957;
    assign _1042 = ~ _1041;
    assign _1024 = _909[41:26];
    assign _1026 = _1024 == _1471;
    assign _1017 = { _1403,
                     _1016 };
    assign _967 = f_shadow1[89:74];
    assign _962 = _359[89:74];
    assign _961 = _404[89:74];
    assign _959 = f_beat_r == _3730;
    assign _960 = f_in_fetch & _959;
    assign _963 = _960 ? _962 : _961;
    assign _968 = _468 ? _967 : _963;
    assign _969 = { gnd,
                    _968 };
    assign _1018 = _969 + _1017;
    always @(posedge _386) begin
        if (_384)
            _1021 <= _1426;
        else
            _1021 <= _1018;
    end
    assign _957 = { gnd,
                    _954 };
    assign _1022 = _957 < _1021;
    assign _1023 = ~ _1022;
    assign _1027 = _1023 | _1026;
    assign _1043 = _1027 & _1042;
    assign _5397 = { _1360,
                     _5396 };
    assign _5391 = _455 + _7540;
    assign _5387 = _455 == _1342;
    assign _5388 = ~ _5387;
    assign _5389 = f_tick & _5388;
    assign _5392 = _5389 ? _5391 : _455;
    assign _5384 = f_a_rst[2:2];
    assign _5385 = f_act_en & _5384;
    assign _5398 = _5385 ? _5397 : _5392;
    assign _5400 = _2654 ? _1471 : _5398;
    assign _162 = _5400;
    always @(posedge _386) begin
        if (_384)
            _455 <= _1471;
        else
            _455 <= _162;
    end
    assign _1321 = _1291[0:0];
    assign _1323 = _1321 ? _718 : _1353;
    assign _1318 = _1291[1:1];
    assign _1320 = _1318 ? _692 : _1353;
    assign _1324 = _1320 < _1323;
    assign _1325 = _1324 ? _1323 : _1320;
    assign _1313 = _1291[2:2];
    assign _1315 = _1313 ? _664 : _1353;
    assign _1310 = _1291[3:3];
    assign _1312 = _1310 ? _638 : _1353;
    assign _1316 = _1312 < _1315;
    assign _1317 = _1316 ? _1315 : _1312;
    assign _1326 = _1317 < _1325;
    assign _1327 = _1326 ? _1325 : _1317;
    assign _1303 = _1291[4:4];
    assign _1305 = _1303 ? _608 : _1353;
    assign _1300 = _1291[5:5];
    assign _1302 = _1300 ? _582 : _1353;
    assign _1306 = _1302 < _1305;
    assign _1307 = _1306 ? _1305 : _1302;
    assign _1295 = _1291[6:6];
    assign _1297 = _1295 ? _554 : _1353;
    assign _5401 = f_pf_got[1:0];
    assign _5403 = _5401 == _1630;
    assign _5404 = f_pf_infl & _5403;
    assign _5405 = _5404 ? _359 : f_shadow3;
    assign _163 = _5405;
    always @(posedge _386) begin
        if (_384)
            f_shadow3 <= _1646;
        else
            f_shadow3 <= _163;
    end
    assign _1289 = f_pf_infl ? _359 : f_shadow3;
    assign _1290 = _1289[39:32];
    assign _1281 = _359[39:32];
    assign _1280 = _398[39:32];
    assign _1278 = f_beat_r == _3742;
    assign _1279 = f_in_fetch & _1278;
    assign _1282 = _1279 ? _1281 : _1280;
    assign _1291 = _468 ? _1290 : _1282;
    assign _1292 = _1291[7:7];
    assign _1294 = _1292 ? _528 : _1353;
    assign _1298 = _1294 < _1297;
    assign _1299 = _1298 ? _1297 : _1294;
    assign _1308 = _1299 < _1307;
    assign _1309 = _1308 ? _1307 : _1299;
    assign _1328 = _1309 < _1327;
    assign _1329 = _1328 ? _1327 : _1309;
    always @(posedge _386) begin
        if (_384)
            f_adjage3 <= _1353;
        else
            f_adjage3 <= _1329;
    end
    assign _1174 = _1144[0:0];
    assign _1176 = _1174 ? _718 : _1353;
    assign _1171 = _1144[1:1];
    assign _1173 = _1171 ? _692 : _1353;
    assign _1177 = _1173 < _1176;
    assign _1178 = _1177 ? _1176 : _1173;
    assign _1166 = _1144[2:2];
    assign _1168 = _1166 ? _664 : _1353;
    assign _1163 = _1144[3:3];
    assign _1165 = _1163 ? _638 : _1353;
    assign _1169 = _1165 < _1168;
    assign _1170 = _1169 ? _1168 : _1165;
    assign _1179 = _1170 < _1178;
    assign _1180 = _1179 ? _1178 : _1170;
    assign _1156 = _1144[4:4];
    assign _1158 = _1156 ? _608 : _1353;
    assign _1153 = _1144[5:5];
    assign _1155 = _1153 ? _582 : _1353;
    assign _1159 = _1155 < _1158;
    assign _1160 = _1159 ? _1158 : _1155;
    assign _1148 = _1144[6:6];
    assign _1150 = _1148 ? _554 : _1353;
    assign _1143 = f_shadow2[55:48];
    assign _1141 = _359[55:48];
    assign _5406 = f_pf_got[1:0];
    assign _5408 = _5406 == _1572;
    assign _5409 = f_pf_infl & _5408;
    assign _5410 = _5409 ? _359 : f_shadow2;
    assign _164 = _5410;
    always @(posedge _386) begin
        if (_384)
            f_shadow2 <= _1646;
        else
            f_shadow2 <= _164;
    end
    assign _5413 = f_beat_r == _3736;
    assign _5414 = _5413 ? _359 : _401;
    assign _5415 = _468 ? f_shadow2 : _5414;
    assign _5411 = _393 == _1571;
    assign _5416 = _5411 ? _5415 : _401;
    assign _165 = _5416;
    always @(posedge _386) begin
        if (_384)
            _401 <= _1646;
        else
            _401 <= _165;
    end
    assign _1140 = _401[55:48];
    assign _1138 = f_beat_r == _3736;
    assign _1139 = f_in_fetch & _1138;
    assign _1142 = _1139 ? _1141 : _1140;
    assign _1144 = _468 ? _1143 : _1142;
    assign _1145 = _1144[7:7];
    assign _1147 = _1145 ? _528 : _1353;
    assign _1151 = _1147 < _1150;
    assign _1152 = _1151 ? _1150 : _1147;
    assign _1161 = _1152 < _1160;
    assign _1162 = _1161 ? _1160 : _1152;
    assign _1181 = _1162 < _1180;
    assign _1182 = _1181 ? _1180 : _1162;
    always @(posedge _386) begin
        if (_384)
            f_adjage2 <= _1353;
        else
            f_adjage2 <= _1182;
    end
    assign _1008 = _978[0:0];
    assign _1010 = _1008 ? _718 : _1353;
    assign _1005 = _978[1:1];
    assign _1007 = _1005 ? _692 : _1353;
    assign _1011 = _1007 < _1010;
    assign _1012 = _1011 ? _1010 : _1007;
    assign _1000 = _978[2:2];
    assign _1002 = _1000 ? _664 : _1353;
    assign _997 = _978[3:3];
    assign _999 = _997 ? _638 : _1353;
    assign _1003 = _999 < _1002;
    assign _1004 = _1003 ? _1002 : _999;
    assign _1013 = _1004 < _1012;
    assign _1014 = _1013 ? _1012 : _1004;
    assign _990 = _978[4:4];
    assign _992 = _990 ? _608 : _1353;
    assign _987 = _978[5:5];
    assign _989 = _987 ? _582 : _1353;
    assign _993 = _989 < _992;
    assign _994 = _993 ? _992 : _989;
    assign _982 = _978[6:6];
    assign _984 = _982 ? _554 : _1353;
    assign _977 = f_shadow1[71:64];
    assign _975 = _359[71:64];
    assign _5417 = f_pf_got[1:0];
    assign _5419 = _5417 == _1571;
    assign _5420 = f_pf_infl & _5419;
    assign _5421 = _5420 ? _359 : f_shadow1;
    assign _166 = _5421;
    always @(posedge _386) begin
        if (_384)
            f_shadow1 <= _1646;
        else
            f_shadow1 <= _166;
    end
    assign _5424 = f_beat_r == _3730;
    assign _5425 = _5424 ? _359 : _404;
    assign _5426 = _468 ? f_shadow1 : _5425;
    assign _5422 = _393 == _1571;
    assign _5427 = _5422 ? _5426 : _404;
    assign _167 = _5427;
    always @(posedge _386) begin
        if (_384)
            _404 <= _1646;
        else
            _404 <= _167;
    end
    assign _974 = _404[71:64];
    assign _972 = f_beat_r == _3730;
    assign _973 = f_in_fetch & _972;
    assign _976 = _973 ? _975 : _974;
    assign _978 = _468 ? _977 : _976;
    assign _979 = _978[7:7];
    assign _981 = _979 ? _528 : _1353;
    assign _985 = _981 < _984;
    assign _986 = _985 ? _984 : _981;
    assign _995 = _986 < _994;
    assign _996 = _995 ? _994 : _986;
    assign _1015 = _996 < _1014;
    assign _1016 = _1015 ? _1014 : _996;
    always @(posedge _386) begin
        if (_384)
            f_adjage1 <= _1353;
        else
            f_adjage1 <= _1016;
    end
    assign _716 = { _2875,
                    f_tick };
    assign _713 = f_tage0 + _3724;
    assign _5429 = _393 == _1572;
    assign _5431 = _5429 ? _1353 : f_tage0;
    assign _5428 = _393 == _1571;
    assign _5432 = _5428 ? _717 : _5431;
    assign _168 = _5432;
    always @(posedge _386) begin
        if (_384)
            f_tage0 <= _1353;
        else
            f_tage0 <= _168;
    end
    assign _708 = f_tage0 == _3760;
    assign _709 = ~ _708;
    assign _703 = f_changed[0:0];
    assign _710 = _703 & _709;
    assign _711 = _710 & f_tick;
    assign _714 = _711 ? _713 : f_tage0;
    assign _700 = f_changed[0:0];
    assign _701 = ~ _700;
    assign _699 = f_chg_now[0:0];
    assign _702 = _699 & _701;
    assign _717 = _702 ? _716 : _714;
    assign _696 = f_changed_all[0:0];
    assign _697 = f_in_fetch & _696;
    assign _718 = _697 ? _717 : _1353;
    assign _694 = _489[0:0];
    assign _719 = _694 ? _718 : _1353;
    assign _690 = { _2875,
                    f_tick };
    assign _687 = f_tage1 + _3724;
    assign _5434 = _393 == _1572;
    assign _5436 = _5434 ? _1353 : f_tage1;
    assign _5433 = _393 == _1571;
    assign _5437 = _5433 ? _691 : _5436;
    assign _169 = _5437;
    always @(posedge _386) begin
        if (_384)
            f_tage1 <= _1353;
        else
            f_tage1 <= _169;
    end
    assign _682 = f_tage1 == _3760;
    assign _683 = ~ _682;
    assign _677 = f_changed[1:1];
    assign _684 = _677 & _683;
    assign _685 = _684 & f_tick;
    assign _688 = _685 ? _687 : f_tage1;
    assign _674 = f_changed[1:1];
    assign _675 = ~ _674;
    assign _673 = f_chg_now[1:1];
    assign _676 = _673 & _675;
    assign _691 = _676 ? _690 : _688;
    assign _670 = f_changed_all[1:1];
    assign _671 = f_in_fetch & _670;
    assign _692 = _671 ? _691 : _1353;
    assign _668 = _489[1:1];
    assign _693 = _668 ? _692 : _1353;
    assign _720 = _693 < _719;
    assign _721 = _720 ? _719 : _693;
    assign _662 = { _2875,
                    f_tick };
    assign _659 = f_tage2 + _3724;
    assign _5439 = _393 == _1572;
    assign _5441 = _5439 ? _1353 : f_tage2;
    assign _5438 = _393 == _1571;
    assign _5442 = _5438 ? _663 : _5441;
    assign _170 = _5442;
    always @(posedge _386) begin
        if (_384)
            f_tage2 <= _1353;
        else
            f_tage2 <= _170;
    end
    assign _654 = f_tage2 == _3760;
    assign _655 = ~ _654;
    assign _649 = f_changed[2:2];
    assign _656 = _649 & _655;
    assign _657 = _656 & f_tick;
    assign _660 = _657 ? _659 : f_tage2;
    assign _646 = f_changed[2:2];
    assign _647 = ~ _646;
    assign _645 = f_chg_now[2:2];
    assign _648 = _645 & _647;
    assign _663 = _648 ? _662 : _660;
    assign _642 = f_changed_all[2:2];
    assign _643 = f_in_fetch & _642;
    assign _664 = _643 ? _663 : _1353;
    assign _640 = _489[2:2];
    assign _665 = _640 ? _664 : _1353;
    assign _636 = { _2875,
                    f_tick };
    assign _633 = f_tage3 + _3724;
    assign _5444 = _393 == _1572;
    assign _5446 = _5444 ? _1353 : f_tage3;
    assign _5443 = _393 == _1571;
    assign _5447 = _5443 ? _637 : _5446;
    assign _171 = _5447;
    always @(posedge _386) begin
        if (_384)
            f_tage3 <= _1353;
        else
            f_tage3 <= _171;
    end
    assign _628 = f_tage3 == _3760;
    assign _629 = ~ _628;
    assign _623 = f_changed[3:3];
    assign _630 = _623 & _629;
    assign _631 = _630 & f_tick;
    assign _634 = _631 ? _633 : f_tage3;
    assign _620 = f_changed[3:3];
    assign _621 = ~ _620;
    assign _619 = f_chg_now[3:3];
    assign _622 = _619 & _621;
    assign _637 = _622 ? _636 : _634;
    assign _616 = f_changed_all[3:3];
    assign _617 = f_in_fetch & _616;
    assign _638 = _617 ? _637 : _1353;
    assign _614 = _489[3:3];
    assign _639 = _614 ? _638 : _1353;
    assign _666 = _639 < _665;
    assign _667 = _666 ? _665 : _639;
    assign _722 = _667 < _721;
    assign _723 = _722 ? _721 : _667;
    assign _606 = { _2875,
                    f_tick };
    assign _603 = f_tage4 + _3724;
    assign _5449 = _393 == _1572;
    assign _5451 = _5449 ? _1353 : f_tage4;
    assign _5448 = _393 == _1571;
    assign _5452 = _5448 ? _607 : _5451;
    assign _172 = _5452;
    always @(posedge _386) begin
        if (_384)
            f_tage4 <= _1353;
        else
            f_tage4 <= _172;
    end
    assign _598 = f_tage4 == _3760;
    assign _599 = ~ _598;
    assign _593 = f_changed[4:4];
    assign _600 = _593 & _599;
    assign _601 = _600 & f_tick;
    assign _604 = _601 ? _603 : f_tage4;
    assign _590 = f_changed[4:4];
    assign _591 = ~ _590;
    assign _589 = f_chg_now[4:4];
    assign _592 = _589 & _591;
    assign _607 = _592 ? _606 : _604;
    assign _586 = f_changed_all[4:4];
    assign _587 = f_in_fetch & _586;
    assign _608 = _587 ? _607 : _1353;
    assign _584 = _489[4:4];
    assign _609 = _584 ? _608 : _1353;
    assign _580 = { _2875,
                    f_tick };
    assign _577 = f_tage5 + _3724;
    assign _5454 = _393 == _1572;
    assign _5456 = _5454 ? _1353 : f_tage5;
    assign _5453 = _393 == _1571;
    assign _5457 = _5453 ? _581 : _5456;
    assign _173 = _5457;
    always @(posedge _386) begin
        if (_384)
            f_tage5 <= _1353;
        else
            f_tage5 <= _173;
    end
    assign _572 = f_tage5 == _3760;
    assign _573 = ~ _572;
    assign _567 = f_changed[5:5];
    assign _574 = _567 & _573;
    assign _575 = _574 & f_tick;
    assign _578 = _575 ? _577 : f_tage5;
    assign _564 = f_changed[5:5];
    assign _565 = ~ _564;
    assign _563 = f_chg_now[5:5];
    assign _566 = _563 & _565;
    assign _581 = _566 ? _580 : _578;
    assign _560 = f_changed_all[5:5];
    assign _561 = f_in_fetch & _560;
    assign _582 = _561 ? _581 : _1353;
    assign _558 = _489[5:5];
    assign _583 = _558 ? _582 : _1353;
    assign _610 = _583 < _609;
    assign _611 = _610 ? _609 : _583;
    assign _552 = { _2875,
                    f_tick };
    assign _549 = f_tage6 + _3724;
    assign _5459 = _393 == _1572;
    assign _5461 = _5459 ? _1353 : f_tage6;
    assign _5458 = _393 == _1571;
    assign _5462 = _5458 ? _553 : _5461;
    assign _174 = _5462;
    always @(posedge _386) begin
        if (_384)
            f_tage6 <= _1353;
        else
            f_tage6 <= _174;
    end
    assign _544 = f_tage6 == _3760;
    assign _545 = ~ _544;
    assign _539 = f_changed[6:6];
    assign _546 = _539 & _545;
    assign _547 = _546 & f_tick;
    assign _550 = _547 ? _549 : f_tage6;
    assign _536 = f_changed[6:6];
    assign _537 = ~ _536;
    assign _535 = f_chg_now[6:6];
    assign _538 = _535 & _537;
    assign _553 = _538 ? _552 : _550;
    assign _532 = f_changed_all[6:6];
    assign _533 = f_in_fetch & _532;
    assign _554 = _533 ? _553 : _1353;
    assign _530 = _489[6:6];
    assign _555 = _530 ? _554 : _1353;
    assign _526 = { _2875,
                    f_tick };
    assign _523 = f_tage7 + _3724;
    assign _5464 = _393 == _1572;
    assign _5466 = _5464 ? _1353 : f_tage7;
    assign _5463 = _393 == _1571;
    assign _5467 = _5463 ? _527 : _5466;
    assign _175 = _5467;
    always @(posedge _386) begin
        if (_384)
            f_tage7 <= _1353;
        else
            f_tage7 <= _175;
    end
    assign _504 = f_tage7 == _3760;
    assign _505 = ~ _504;
    assign _499 = f_changed[7:7];
    assign _506 = _499 & _505;
    assign _521 = _506 & f_tick;
    assign _524 = _521 ? _523 : f_tage7;
    assign _496 = f_changed[7:7];
    assign _497 = ~ _496;
    assign _495 = f_chg_now[7:7];
    assign _498 = _495 & _497;
    assign _527 = _498 ? _526 : _524;
    assign _492 = f_changed_all[7:7];
    assign _493 = f_in_fetch & _492;
    assign _528 = _493 ? _527 : _1353;
    assign _488 = f_shadow0[87:80];
    assign _486 = _359[87:80];
    assign _5474 = f_shadow0[63:0];
    assign _5473 = _407[63:0];
    assign _5475 = _2669 ? _5474 : _5473;
    assign _5472 = f_shadow0[127:64];
    assign _5476 = { _5472,
                     _5475 };
    assign _5470 = f_beat_r == _3724;
    assign _5471 = _5470 ? _359 : _407;
    assign _5477 = _468 ? _5476 : _5471;
    assign _5468 = _393 == _1571;
    assign _5478 = _5468 ? _5477 : _407;
    assign _176 = _5478;
    always @(posedge _386) begin
        if (_384)
            _407 <= _1646;
        else
            _407 <= _176;
    end
    assign _485 = _407[87:80];
    assign _483 = f_beat_r == _3724;
    assign _484 = f_in_fetch & _483;
    assign _487 = _484 ? _486 : _485;
    assign _489 = _468 ? _488 : _487;
    assign _490 = _489[7:7];
    assign _529 = _490 ? _528 : _1353;
    assign _556 = _529 < _555;
    assign _557 = _556 ? _555 : _529;
    assign _612 = _557 < _611;
    assign _613 = _612 ? _611 : _557;
    assign _724 = _613 < _723;
    assign _725 = _724 ? _723 : _613;
    always @(posedge _386) begin
        if (_384)
            f_adjage0 <= _1353;
        else
            f_adjage0 <= _725;
    end
    always @* begin
        case (f_winner)
        0:
            _5394 = f_adjage0;
        1:
            _5394 = f_adjage1;
        2:
            _5394 = f_adjage2;
        default:
            _5394 = f_adjage3;
        endcase
    end
    assign _5396 = f_entry_now ? _1353 : _5394;
    assign _7473 = { _1360,
                     _5396 };
    assign _7470 = _452 + _7540;
    assign _7466 = _452 == _1342;
    assign _7467 = ~ _7466;
    assign _518 = 9'b111111111;
    assign _519 = _511 == _518;
    assign _516 = 6'b111111;
    assign _515 = _511[5:0];
    assign _517 = _515 == _516;
    assign _510 = 9'b000000000;
    assign _5479 = 9'b000000001;
    assign _5480 = _511 + _5479;
    assign _5482 = _2654 ? _510 : _5480;
    assign _177 = _5482;
    always @(posedge _386) begin
        if (_384)
            _511 <= _510;
        else
            _511 <= _177;
    end
    assign _512 = _511[2:0];
    assign _514 = _512 == _3760;
    assign _508 = _507[63:62];
    always @* begin
        case (_508)
        0:
            f_tick = vdd;
        1:
            f_tick = _514;
        2:
            f_tick = _517;
        default:
            f_tick = _519;
        endcase
    end
    assign _7468 = f_tick & _7467;
    assign _7471 = _7468 ? _7470 : _452;
    assign _5488 = f_pf_got + _3724;
    assign _5489 = f_pf_infl ? _5488 : f_pf_got;
    assign _5491 = _4426 ? _1353 : _5489;
    assign _5492 = _5486 ? _1353 : _5491;
    assign _178 = _5492;
    always @(posedge _386) begin
        if (_384)
            f_pf_got <= _1353;
        else
            f_pf_got <= _178;
    end
    assign _7458 = f_pf_got[1:0];
    assign _7460 = _7458 == _2875;
    assign _7447 = _2023 & f_fetch_rd;
    assign _2601 = f_pf_n[2:2];
    assign _2602 = ~ _2601;
    assign _2596 = ~ _2586;
    assign _2593 = f_pkt_tx_req1 | _2574;
    assign _2594 = ~ _2593;
    assign _2590 = f_pkt_tx_req0 | _2548;
    assign _2591 = ~ _2590;
    assign _7443 = f_pkt_gh & _5976;
    assign _7441 = f_pkt_g1 & _2574;
    assign _2544 = ~ _2543;
    assign _2539 = ~ _2538;
    assign _5502 = _5500 ? _4001 : _2532;
    assign _5504 = _5498 ? _1345 : _5502;
    assign _179 = _5504;
    always @(posedge _386) begin
        if (_384)
            _2532 <= _1345;
        else
            _2532 <= _179;
    end
    assign _2528 = ~ _2090;
    assign _2534 = _2117 | _2086;
    assign _7418 = ~ _1695;
    assign _7419 = _1693 & _7418;
    assign _7420 = _7419 | _1953;
    assign _7423 = _7420 ? _1571 : _1572;
    assign _7411 = ~ _1975;
    assign _7412 = _1967 & _7411;
    assign _7413 = _824 | _7412;
    assign _7414 = _7413 | _7403;
    assign _7416 = _7414 ? _1572 : _7410;
    assign _7397 = g_run_0 + _3724;
    assign _7394 = g_run_0 + _3724;
    assign _7390 = vdd == g_last_0;
    assign _7388 = g_run_0 == _1353;
    assign _7389 = ~ _7388;
    assign _7391 = _7389 & _7390;
    assign _7395 = _7391 ? _7394 : _3724;
    assign _7386 = _1890 == _1572;
    assign _7398 = _7386 ? _7397 : _7395;
    assign _7399 = _7398 == _1897;
    assign _7380 = g_run_0 + _3724;
    assign _7376 = gnd == g_last_0;
    assign _7374 = g_run_0 == _1353;
    assign _7375 = ~ _7374;
    assign _7377 = _7375 & _7376;
    assign _7381 = _7377 ? _7380 : _3724;
    assign _7372 = _1890 == _1572;
    assign _7383 = _7372 ? _1353 : _7381;
    assign _7384 = _7383 == _1897;
    assign _7400 = _4125 ? _7399 : _7384;
    assign _7401 = _1893 & _7400;
    assign _7402 = ~ _7401;
    assign _7368 = g_left_0 == _5085;
    assign _7366 = g_left_0 == _7960;
    assign _7369 = _5061 ? _7368 : _7366;
    assign _7361 = g_cnt_0 + _7540;
    assign _7362 = _7361 == _1920;
    assign _7359 = g_cnt_0 == _1920;
    assign _7363 = _1922 ? _7362 : _7359;
    assign _7357 = ~ _4134;
    assign _7358 = _1886 & _7357;
    assign _7364 = _7358 & _7363;
    assign _7370 = _7364 & _7369;
    assign _7403 = _7370 & _7402;
    assign _7405 = _7403 ? _1630 : _7356;
    assign _7407 = _4134 ? _2875 : _7405;
    assign _7353 = _1975 ? _7351 : _1630;
    assign _7347 = _1720 & _1718;
    assign _7349 = _7347 ? _1572 : g_mode_0;
    assign _7351 = _1955 ? _1572 : _7349;
    assign _7354 = _1967 ? _7353 : _7351;
    assign _5536 = _1975 ? _5535 : _5507;
    assign _5537 = _1967 ? _5536 : _5507;
    assign _180 = _5537;
    always @(posedge _386) begin
        if (_384)
            _5507 <= _1345;
        else
            _5507 <= _180;
    end
    assign _5549 = ~ _5535;
    assign _5547 = ~ f_lane1_out;
    assign _5548 = _5535 ? f_lane1_out : _5547;
    always @* begin
        case (_1721)
        0:
            _5550 = _5535;
        1:
            _5550 = _5548;
        2:
            _5550 = _5549;
        default:
            _5550 = _5535;
        endcase
    end
    assign _5551 = _1975 ? _5550 : _4001;
    assign _5552 = _1967 ? _5551 : f_lane1_out;
    assign _5544 = ~ _1966;
    assign _5541 = _1721 == _1572;
    assign _5538 = ~ _1693;
    assign _5539 = _1689 & _5538;
    assign _5542 = _5539 & _5541;
    assign _5543 = _5542 & _1885;
    assign _5545 = _5543 & _5544;
    assign _5553 = _5545 ? _5507 : _5552;
    assign _5555 = _4100 ? _4001 : _5553;
    assign _5557 = _1946 ? _4001 : _5555;
    assign _5559 = _4086 ? _4001 : _5557;
    assign _5561 = _3828 ? _4001 : _5559;
    assign _181 = _5561;
    always @(posedge _386) begin
        if (_384)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _181;
    end
    assign _4098 = _1711 == f_lane1_out;
    assign _4099 = ~ _4098;
    assign _4094 = _1721 == _1572;
    assign _4095 = ~ _4094;
    assign _4091 = ~ _1695;
    assign _4089 = _1692[6:6];
    assign _4087 = ~ _1693;
    assign _4088 = _1689 & _4087;
    assign _4090 = _4088 & _4089;
    assign _4092 = _4090 & _4091;
    assign _4096 = _4092 & _4095;
    assign _4097 = _4096 & _1885;
    assign _4100 = _4097 & _4099;
    assign _7356 = _4100 ? _2875 : _7354;
    assign _1861 = _1855 == _1471;
    assign _1858 = _1776 == _1855;
    assign _1849 = _1737[15:2];
    assign _1850 = { _2875,
                     _1849 };
    assign _1846 = _1737[15:1];
    assign _1847 = { _1345,
                     _1846 };
    assign _1851 = _1847 + _1850;
    assign _1843 = _1737[15:1];
    assign _1844 = { _1345,
                     _1843 };
    assign _1841 = _1693 & _1723;
    assign _1852 = _1841 ? _1851 : _1844;
    always @(posedge _386) begin
        if (_384)
            _1855 <= _1471;
        else
            _1855 <= _1852;
    end
    assign _1856 = g_ph_0 == _1855;
    assign _1840 = ~ _1839;
    assign _1857 = _1840 & _1856;
    assign _1832 = ~ g_hoff_0;
    assign _1809 = _1806[17:0];
    assign _1805 = 19'b0000000000000000000;
    assign _1803 = _1740 + _1742;
    always @(posedge _386) begin
        if (_384)
            _1806 <= _1805;
        else
            _1806 <= _1803;
    end
    assign _1807 = _1806[18:18];
    assign _1808 = ~ _1807;
    assign _1810 = { _1808,
                     _1809 };
    assign _1801 = _1793[17:0];
    assign _1799 = _1793[18:18];
    assign _1800 = ~ _1799;
    assign _1802 = { _1800,
                     _1801 };
    assign _1811 = _1802 < _1810;
    assign _1796 = _1793[17:0];
    assign _1791 = ~ _1771;
    assign _1790 = ~ _1789;
    assign _1792 = _1790 & _1791;
    assign _1786 = { gnd,
                     g_ph_0 };
    assign _1779 = g_ph_0 == _1471;
    assign _1780 = { _1779,
                     _1779 };
    assign _1781 = { _1780,
                     _1780 };
    assign _1782 = { _1781,
                     _1781 };
    assign _1783 = { _1782,
                     _1782 };
    assign _1784 = { _1783,
                     _1779 };
    assign _1777 = { gnd,
                     _1776 };
    assign _1785 = _1777 | _1784;
    assign _1770 = ~ _1769;
    assign _7291 = ~ g_hoff_0;
    assign _7288 = _1720 & _1718;
    assign _7289 = _7288 & _1723;
    assign _7290 = _7289 ? _1769 : g_hoff_0;
    assign _1835 = _1819 < g_ph_0;
    assign _1836 = ~ _1835;
    assign _1776 = g_ph_0 - _7540;
    assign _7274 = g_ph_0 + _7540;
    assign _7275 = _1839 ? _7274 : g_ph_0;
    assign _7276 = _1833 ? _1776 : _7275;
    assign _7278 = _1726 ? _1471 : _7276;
    assign _7280 = _7278 + _7540;
    assign _5608 = _5604 == _1426;
    assign _5600 = { gnd,
                     _1737 };
    always @(posedge _386) begin
        if (_384)
            _5603 <= _1426;
        else
            _5603 <= _5600;
    end
    assign _5595 = 17'b00000000000000001;
    assign _5594 = { gnd,
                     _1737 };
    assign _5596 = _5594 - _5595;
    always @(posedge _386) begin
        if (_384)
            _5599 <= _1426;
        else
            _5599 <= _5596;
    end
    assign _5572 = _332[1:1];
    assign _5573 = ~ _5572;
    assign _5568 = _1628[4:0];
    assign _5570 = _5568 == _3042;
    assign _5565 = _1628[5:5];
    assign _5567 = _5565 == _4001;
    assign _5571 = _5567 & _5570;
    assign _5574 = _5571 & _5573;
    assign _5575 = _5574 ? _1558 : _5564;
    assign _5576 = _4244 ? _5575 : _5564;
    assign _182 = _5576;
    always @(posedge _386) begin
        if (_384)
            _5564 <= _1580;
        else
            _5564 <= _182;
    end
    assign _5612 = { gnd,
                     _5564 };
    assign _5614 = _5613[7:0];
    assign _5615 = _5610 ? _5614 : _5585;
    assign _5616 = _5582 ? _5615 : _5585;
    assign _5618 = _4086 ? _1580 : _5616;
    assign _183 = _5618;
    always @(posedge _386) begin
        if (_384)
            _5585 <= _1580;
        else
            _5585 <= _183;
    end
    assign _5611 = { gnd,
                     _5585 };
    assign _5613 = _5611 + _5612;
    assign _5619 = _5613[8:8];
    assign _5620 = _5610 ? _5619 : g_extra;
    assign _5621 = _5582 ? _5620 : g_extra;
    assign _5623 = _4086 ? _1345 : _5621;
    assign _184 = _5623;
    always @(posedge _386) begin
        if (_384)
            g_extra <= _1345;
        else
            g_extra <= _184;
    end
    assign _5604 = g_extra ? _5603 : _5599;
    assign _5590 = { gnd,
                     g_ph_0 };
    assign _5605 = _5590 == _5604;
    assign _5588 = ~ _1839;
    assign _5587 = ~ _1833;
    assign _5589 = _5587 & _5588;
    assign _5606 = _5589 & _5605;
    assign _5609 = _1726 ? _5608 : _5606;
    assign _5586 = ~ _1695;
    assign _5610 = _5586 & _5609;
    assign _7282 = _5610 ? _1471 : _7280;
    assign _5581 = ~ _1695;
    assign _7259 = ~ _2076;
    assign _7252 = _2569 ? _4001 : _2564;
    assign _3990 = ~ _3989;
    assign _3983 = g_bitpos_0 == _1353;
    assign _1897 = _1889[4:2];
    assign _7229 = g_run_0 + _3724;
    assign _7230 = _4125 ? _7229 : _1353;
    assign _7225 = g_run_0 + _3724;
    assign _7221 = _4125 == g_last_0;
    assign _7219 = g_run_0 == _1353;
    assign _7220 = ~ _7219;
    assign _7222 = _7220 & _7221;
    assign _7226 = _7222 ? _7225 : _3724;
    assign _7217 = _1890 == _1572;
    assign _7231 = _7217 ? _7230 : _7226;
    assign _7232 = _4134 ? _7215 : _7231;
    assign _7211 = g_run_0 + _3724;
    assign _7212 = _5535 ? _7211 : _1353;
    assign _7207 = g_run_0 + _3724;
    assign _7203 = _5535 == g_last_0;
    assign _7201 = g_run_0 == _1353;
    assign _7202 = ~ _7201;
    assign _7204 = _7202 & _7203;
    assign _7208 = _7204 ? _7207 : _3724;
    assign _7199 = _1890 == _1572;
    assign _7213 = _7199 ? _7212 : _7208;
    assign _5643 = _5642 ? _5640 : g_lim;
    assign _5644 = g_len_cap ? _5643 : g_lim;
    assign _185 = _5644;
    always @(posedge _386) begin
        if (_384)
            g_lim <= _1580;
        else
            g_lim <= _185;
    end
    assign _1919 = { _1580,
                     g_lim };
    assign _5652 = _332[1:1];
    assign _5653 = ~ _5652;
    assign _5648 = _1628[4:0];
    assign _5650 = _5648 == _3150;
    assign _5645 = _1628[5:5];
    assign _5647 = _5645 == _4001;
    assign _5651 = _5647 & _5650;
    assign _5654 = _5651 & _5653;
    assign _5655 = _5654 ? _1558 : _1913;
    assign _5656 = _4244 ? _5655 : _1913;
    assign _186 = _5656;
    always @(posedge _386) begin
        if (_384)
            _1913 <= _1580;
        else
            _1913 <= _186;
    end
    assign _5664 = _332[1:1];
    assign _5665 = ~ _5664;
    assign _5660 = _1628[4:0];
    assign _5662 = _5660 == _3156;
    assign _5657 = _1628[5:5];
    assign _5659 = _5657 == _4001;
    assign _5663 = _5659 & _5662;
    assign _5666 = _5663 & _5665;
    assign _5667 = _5666 ? _1558 : _1910;
    assign _5668 = _4244 ? _5667 : _1910;
    assign _187 = _5668;
    always @(posedge _386) begin
        if (_384)
            _1910 <= _1580;
        else
            _1910 <= _187;
    end
    assign _1914 = { _1910,
                     _1913 };
    assign _4971 = g_sr[14:0];
    assign _4972 = { _4971,
                     _4125 };
    assign _5669 = _1900 ? _4972 : g_sr;
    assign _5670 = _4134 ? g_sr : _5669;
    assign _5671 = _1886 ? _5670 : g_sr;
    assign _5673 = _4086 ? _1471 : _5671;
    assign _188 = _5673;
    always @(posedge _386) begin
        if (_384)
            g_sr <= _1471;
        else
            g_sr <= _188;
    end
    assign _5635 = g_sr[3:0];
    assign _5681 = _332[1:1];
    assign _5682 = ~ _5681;
    assign _5677 = _1628[4:0];
    assign _5679 = _5677 == _3168;
    assign _5674 = _1628[5:5];
    assign _5676 = _5674 == _4001;
    assign _5680 = _5676 & _5679;
    assign _5683 = _5680 & _5682;
    assign _5684 = _5683 ? _1558 : _5633;
    assign _5685 = _4244 ? _5684 : _5633;
    assign _189 = _5685;
    always @(posedge _386) begin
        if (_384)
            _5633 <= _1580;
        else
            _5633 <= _189;
    end
    assign _5634 = _5633[3:0];
    assign _5636 = _5634 < _5635;
    assign _5637 = _5636 ? _5634 : _5635;
    assign _5639 = { _1345,
                     _5637,
                     _1353 };
    assign _5629 = { _2875,
                     _1931 };
    assign _5640 = _5629 + _5639;
    assign _5641 = { _1580,
                     _5640 };
    assign _5642 = _5641 < _1914;
    assign _5711 = _5642 ? _4001 : g_len_known;
    assign _5693 = g_cnt_0[5:0];
    assign _5698 = _5693 == _5697;
    assign _5689 = g_cnt_0[15:6];
    assign _5691 = _5689 == _1357;
    assign _5687 = ~ _4966;
    assign _5686 = _1930[7:7];
    assign _5688 = _5686 & _5687;
    assign _5692 = _5688 & _5691;
    assign _5699 = _5692 & _5698;
    assign _5701 = _5699 ? _4001 : g_len_cap;
    assign _5702 = _1922 ? _5701 : g_len_cap;
    assign _5703 = _1900 ? _5702 : g_len_cap;
    assign _5704 = _4134 ? g_len_cap : _5703;
    assign _5705 = _1886 ? _5704 : g_len_cap;
    assign _5707 = g_len_cap ? _1345 : _5705;
    assign _5709 = _4086 ? _1345 : _5707;
    assign _190 = _5709;
    always @(posedge _386) begin
        if (_384)
            g_len_cap <= _1345;
        else
            g_len_cap <= _190;
    end
    assign _5712 = g_len_cap ? _5711 : g_len_known;
    assign _5714 = _4086 ? _1345 : _5712;
    assign _191 = _5714;
    always @(posedge _386) begin
        if (_384)
            g_len_known <= _1345;
        else
            g_len_known <= _191;
    end
    assign _1920 = g_len_known ? _1919 : _1914;
    assign _7191 = g_cnt_0 + _7540;
    assign _7192 = _1922 ? _7191 : _7189;
    assign _7193 = _1900 ? _7192 : _7189;
    assign _7166 = _4134 ? _7165 : _4125;
    assign _5532 = _5524[7:7];
    assign _5531 = _5524[6:6];
    assign _5530 = _5524[5:5];
    assign _5529 = _5524[4:4];
    assign _5528 = _5524[3:3];
    assign _5527 = _5524[2:2];
    assign _5526 = _5524[1:1];
    assign _5522 = _5514[7:7];
    assign _5521 = _5514[6:6];
    assign _5520 = _5514[5:5];
    assign _5519 = _5514[4:4];
    assign _5518 = _5514[3:3];
    assign _5517 = _5514[2:2];
    assign _5516 = _5514[1:1];
    assign _5718 = _2569 ? _3000 : _5717;
    assign _192 = _5718;
    always @(posedge _386) begin
        if (_384)
            _5717 <= _1580;
        else
            _5717 <= _192;
    end
    assign _193 = _5717;
    assign _5509 = ~ _1693;
    assign _5510 = _1951 & _5509;
    assign _5511 = _5510 ? _193 : _4753;
    assign _194 = _2564;
    assign _3988 = ~ _194;
    assign _6905 = _296 + _5085;
    assign _6903 = _296 - _5085;
    assign _6906 = _4558 ? _6905 : _6903;
    assign _3781 = _296 == _783;
    assign _4557 = ~ _3781;
    assign _4554 = ~ _3779;
    assign _5724 = _5721 ? _4001 : _1345;
    assign _195 = _5724;
    always @(posedge _386) begin
        if (_384)
            _4208 <= _1345;
        else
            _4208 <= _195;
    end
    assign _4555 = _4208 & _4554;
    assign _3776 = _2345 & _2090;
    assign _3777 = ~ _3776;
    assign _2382 = ~ g_rx_push_0;
    assign _2376 = g_bitpos + _3724;
    assign _2371 = ~ _2293;
    assign g_tx_bit = _2361 & _2369;
    assign _2372 = g_tx_bit & _2371;
    assign _2373 = _2372 & g_data_left;
    assign _2374 = _2329 | _2373;
    assign _2377 = _2374 ? _2376 : g_bitpos;
    assign _2379 = _2377 == _1353;
    assign _2380 = ~ _2379;
    assign _2341 = _2340 & _2090;
    assign _2381 = _2341 & _2380;
    assign _2383 = _2381 & _2382;
    always @(posedge _386) begin
        if (_384)
            _2386 <= _1345;
        else
            _2386 <= _2383;
    end
    assign _2334 = g_bitpos == _3760;
    assign _2321 = g_cnt[5:0];
    assign _2326 = _2321 < _2325;
    assign _2327 = ~ _2326;
    assign _2317 = g_cnt[15:6];
    assign _2319 = _2317 == _1357;
    assign _2320 = ~ _2319;
    assign _2328 = _2320 | _2327;
    assign _6888 = ~ _2092;
    assign _6889 = _2090 & _6888;
    assign _6890 = _6889 | _2347;
    assign _6893 = _6890 ? _1571 : _1572;
    assign _6881 = ~ _2369;
    assign _6882 = _2361 & _6881;
    assign _6883 = _810 | _6882;
    assign _6884 = _6883 | _6873;
    assign _6886 = _6884 ? _1572 : _6880;
    assign _6867 = g_run + _3724;
    assign _6864 = g_run + _3724;
    assign _6860 = vdd == g_last;
    assign _6858 = g_run == _1353;
    assign _6859 = ~ _6858;
    assign _6861 = _6859 & _6860;
    assign _6865 = _6861 ? _6864 : _3724;
    assign _6856 = _2284 == _1572;
    assign _6868 = _6856 ? _6867 : _6865;
    assign _6869 = _6868 == _2291;
    assign _6850 = g_run + _3724;
    assign _6846 = gnd == g_last;
    assign _6844 = g_run == _1353;
    assign _6845 = ~ _6844;
    assign _6847 = _6845 & _6846;
    assign _6851 = _6847 ? _6850 : _3724;
    assign _6842 = _2284 == _1572;
    assign _6853 = _6842 ? _1353 : _6851;
    assign _6854 = _6853 == _2291;
    assign _6870 = _4068 ? _6869 : _6854;
    assign _6871 = _2287 & _6870;
    assign _6872 = ~ _6871;
    assign _6838 = g_left == _5085;
    assign _6836 = g_left == _7960;
    assign _6839 = _5201 ? _6838 : _6836;
    assign _6831 = g_cnt + _7540;
    assign _6832 = _6831 == _2314;
    assign _6829 = g_cnt == _2314;
    assign _6833 = _2316 ? _6832 : _6829;
    assign _6827 = ~ _4077;
    assign _6828 = _2280 & _6827;
    assign _6834 = _6828 & _6833;
    assign _6840 = _6834 & _6839;
    assign _6873 = _6840 & _6872;
    assign _6875 = _6873 ? _1630 : _6826;
    assign _6877 = _4077 ? _2875 : _6875;
    assign _6823 = _2369 ? _6821 : _1630;
    assign _6817 = _2117 & _2115;
    assign _6819 = _6817 ? _1572 : g_mode;
    assign _6821 = _2349 ? _1572 : _6819;
    assign _6824 = _2361 ? _6823 : _6821;
    assign _5756 = _2369 ? _5755 : _5727;
    assign _5757 = _2361 ? _5756 : _5727;
    assign _196 = _5757;
    always @(posedge _386) begin
        if (_384)
            _5727 <= _1345;
        else
            _5727 <= _196;
    end
    assign _5769 = ~ _5755;
    assign _5767 = ~ f_lane0_out;
    assign _5768 = _5755 ? f_lane0_out : _5767;
    always @* begin
        case (_2118)
        0:
            _5770 = _5755;
        1:
            _5770 = _5768;
        2:
            _5770 = _5769;
        default:
            _5770 = _5755;
        endcase
    end
    assign _5771 = _2369 ? _5770 : _4001;
    assign _5772 = _2361 ? _5771 : f_lane0_out;
    assign _5764 = ~ _2360;
    assign _5761 = _2118 == _1572;
    assign _5758 = ~ _2090;
    assign _5759 = _2086 & _5758;
    assign _5762 = _5759 & _5761;
    assign _5763 = _5762 & _2279;
    assign _5765 = _5763 & _5764;
    assign _5773 = _5765 ? _5727 : _5772;
    assign _5775 = _4043 ? _4001 : _5773;
    assign _5777 = _2340 ? _4001 : _5775;
    assign _5779 = _4029 ? _4001 : _5777;
    assign _5781 = _3786 ? _4001 : _5779;
    assign _197 = _5781;
    always @(posedge _386) begin
        if (_384)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _197;
    end
    assign _4041 = _2108 == f_lane0_out;
    assign _4042 = ~ _4041;
    assign _2255 = _2249 == _1471;
    assign _2252 = _2170 == _2249;
    assign _2243 = _2134[15:2];
    assign _2244 = { _2875,
                     _2243 };
    assign _2240 = _2134[15:1];
    assign _2241 = { _1345,
                     _2240 };
    assign _2245 = _2241 + _2244;
    assign _2237 = _2134[15:1];
    assign _2238 = { _1345,
                     _2237 };
    assign _2235 = _2090 & _2120;
    assign _2246 = _2235 ? _2245 : _2238;
    always @(posedge _386) begin
        if (_384)
            _2249 <= _1471;
        else
            _2249 <= _2246;
    end
    assign _2250 = g_ph == _2249;
    assign _2234 = ~ _2233;
    assign _2251 = _2234 & _2250;
    assign _2226 = ~ g_hoff;
    assign _2203 = _2200[17:0];
    assign _2197 = _2137 + _2139;
    always @(posedge _386) begin
        if (_384)
            _2200 <= _1805;
        else
            _2200 <= _2197;
    end
    assign _2201 = _2200[18:18];
    assign _2202 = ~ _2201;
    assign _2204 = { _2202,
                     _2203 };
    assign _2195 = _2187[17:0];
    assign _2193 = _2187[18:18];
    assign _2194 = ~ _2193;
    assign _2196 = { _2194,
                     _2195 };
    assign _2205 = _2196 < _2204;
    assign _2190 = _2187[17:0];
    assign _2185 = ~ _2165;
    assign _2184 = ~ _2183;
    assign _2186 = _2184 & _2185;
    assign _2180 = { gnd,
                     g_ph };
    assign _2173 = g_ph == _1471;
    assign _2174 = { _2173,
                     _2173 };
    assign _2175 = { _2174,
                     _2174 };
    assign _2176 = { _2175,
                     _2175 };
    assign _2177 = { _2176,
                     _2176 };
    assign _2178 = { _2177,
                     _2173 };
    assign _2171 = { gnd,
                     _2170 };
    assign _2179 = _2171 | _2178;
    assign _2164 = ~ _2163;
    assign _6765 = ~ g_hoff;
    assign _6762 = _2117 & _2115;
    assign _6763 = _6762 & _2120;
    assign _6764 = _6763 ? _2163 : g_hoff;
    assign _2229 = _2213 < g_ph;
    assign _2230 = ~ _2229;
    assign _2170 = g_ph - _7540;
    assign _6748 = g_ph + _7540;
    assign _6749 = _2233 ? _6748 : g_ph;
    assign _6750 = _2227 ? _2170 : _6749;
    assign _6752 = _2123 ? _1471 : _6750;
    assign _6754 = _6752 + _7540;
    assign _5828 = _5824 == _1426;
    assign _5820 = { gnd,
                     _2134 };
    always @(posedge _386) begin
        if (_384)
            _5823 <= _1426;
        else
            _5823 <= _5820;
    end
    assign _5814 = { gnd,
                     _2134 };
    assign _5816 = _5814 - _5595;
    always @(posedge _386) begin
        if (_384)
            _5819 <= _1426;
        else
            _5819 <= _5816;
    end
    assign _5792 = _332[0:0];
    assign _5793 = ~ _5792;
    assign _5788 = _1628[4:0];
    assign _5790 = _5788 == _3042;
    assign _5785 = _1628[5:5];
    assign _5787 = _5785 == _1345;
    assign _5791 = _5787 & _5790;
    assign _5794 = _5791 & _5793;
    assign _5795 = _5794 ? _1558 : _5784;
    assign _5796 = _4244 ? _5795 : _5784;
    assign _198 = _5796;
    always @(posedge _386) begin
        if (_384)
            _5784 <= _1580;
        else
            _5784 <= _198;
    end
    assign _5832 = { gnd,
                     _5784 };
    assign _5834 = _5833[7:0];
    assign _5835 = _5830 ? _5834 : _5805;
    assign _5836 = _5802 ? _5835 : _5805;
    assign _5838 = _4029 ? _1580 : _5836;
    assign _199 = _5838;
    always @(posedge _386) begin
        if (_384)
            _5805 <= _1580;
        else
            _5805 <= _199;
    end
    assign _5831 = { gnd,
                     _5805 };
    assign _5833 = _5831 + _5832;
    assign _5839 = _5833[8:8];
    assign _5840 = _5830 ? _5839 : g_extra_0;
    assign _5841 = _5802 ? _5840 : g_extra_0;
    assign _5843 = _4029 ? _1345 : _5841;
    assign _200 = _5843;
    always @(posedge _386) begin
        if (_384)
            g_extra_0 <= _1345;
        else
            g_extra_0 <= _200;
    end
    assign _5824 = g_extra_0 ? _5823 : _5819;
    assign _5810 = { gnd,
                     g_ph };
    assign _5825 = _5810 == _5824;
    assign _5808 = ~ _2233;
    assign _5807 = ~ _2227;
    assign _5809 = _5807 & _5808;
    assign _5826 = _5809 & _5825;
    assign _5829 = _2123 ? _5828 : _5826;
    assign _5806 = ~ _2092;
    assign _5830 = _5806 & _5829;
    assign _6756 = _5830 ? _1471 : _6754;
    assign _5801 = ~ _2092;
    assign _6745 = ~ _2424;
    assign _6738 = _2543 ? _4001 : _2538;
    assign _3974 = ~ _3973;
    assign _3967 = g_bitpos == _1353;
    assign _2291 = _2283[4:2];
    assign _6715 = g_run + _3724;
    assign _6716 = _4068 ? _6715 : _1353;
    assign _6711 = g_run + _3724;
    assign _6707 = _4068 == g_last;
    assign _6705 = g_run == _1353;
    assign _6706 = ~ _6705;
    assign _6708 = _6706 & _6707;
    assign _6712 = _6708 ? _6711 : _3724;
    assign _6703 = _2284 == _1572;
    assign _6717 = _6703 ? _6716 : _6712;
    assign _6718 = _4077 ? _6701 : _6717;
    assign _6697 = g_run + _3724;
    assign _6698 = _5755 ? _6697 : _1353;
    assign _6693 = g_run + _3724;
    assign _6689 = _5755 == g_last;
    assign _6687 = g_run == _1353;
    assign _6688 = ~ _6687;
    assign _6690 = _6688 & _6689;
    assign _6694 = _6690 ? _6693 : _3724;
    assign _6685 = _2284 == _1572;
    assign _6699 = _6685 ? _6698 : _6694;
    assign _5863 = _5862 ? _5860 : g_lim_0;
    assign _5864 = g_len_cap_0 ? _5863 : g_lim_0;
    assign _201 = _5864;
    always @(posedge _386) begin
        if (_384)
            g_lim_0 <= _1580;
        else
            g_lim_0 <= _201;
    end
    assign _2313 = { _1580,
                     g_lim_0 };
    assign _5872 = _332[0:0];
    assign _5873 = ~ _5872;
    assign _5868 = _1628[4:0];
    assign _5870 = _5868 == _3150;
    assign _5865 = _1628[5:5];
    assign _5867 = _5865 == _1345;
    assign _5871 = _5867 & _5870;
    assign _5874 = _5871 & _5873;
    assign _5875 = _5874 ? _1558 : _2307;
    assign _5876 = _4244 ? _5875 : _2307;
    assign _202 = _5876;
    always @(posedge _386) begin
        if (_384)
            _2307 <= _1580;
        else
            _2307 <= _202;
    end
    assign _5884 = _332[0:0];
    assign _5885 = ~ _5884;
    assign _5880 = _1628[4:0];
    assign _5882 = _5880 == _3156;
    assign _5877 = _1628[5:5];
    assign _5879 = _5877 == _1345;
    assign _5883 = _5879 & _5882;
    assign _5886 = _5883 & _5885;
    assign _5887 = _5886 ? _1558 : _2304;
    assign _5888 = _4244 ? _5887 : _2304;
    assign _203 = _5888;
    always @(posedge _386) begin
        if (_384)
            _2304 <= _1580;
        else
            _2304 <= _203;
    end
    assign _2308 = { _2304,
                     _2307 };
    assign _5117 = g_sr_0[14:0];
    assign _5118 = { _5117,
                     _4068 };
    assign _5889 = _2294 ? _5118 : g_sr_0;
    assign _5890 = _4077 ? g_sr_0 : _5889;
    assign _5891 = _2280 ? _5890 : g_sr_0;
    assign _5893 = _4029 ? _1471 : _5891;
    assign _204 = _5893;
    always @(posedge _386) begin
        if (_384)
            g_sr_0 <= _1471;
        else
            g_sr_0 <= _204;
    end
    assign _5855 = g_sr_0[3:0];
    assign _5901 = _332[0:0];
    assign _5902 = ~ _5901;
    assign _5897 = _1628[4:0];
    assign _5899 = _5897 == _3168;
    assign _5894 = _1628[5:5];
    assign _5896 = _5894 == _1345;
    assign _5900 = _5896 & _5899;
    assign _5903 = _5900 & _5902;
    assign _5904 = _5903 ? _1558 : _5853;
    assign _5905 = _4244 ? _5904 : _5853;
    assign _205 = _5905;
    always @(posedge _386) begin
        if (_384)
            _5853 <= _1580;
        else
            _5853 <= _205;
    end
    assign _5854 = _5853[3:0];
    assign _5856 = _5854 < _5855;
    assign _5857 = _5856 ? _5854 : _5855;
    assign _5859 = { _1345,
                     _5857,
                     _1353 };
    assign _2325 = _2324[5:0];
    assign _5849 = { _2875,
                     _2325 };
    assign _5860 = _5849 + _5859;
    assign _5861 = { _1580,
                     _5860 };
    assign _5862 = _5861 < _2308;
    assign _5931 = _5862 ? _4001 : g_len_known_0;
    assign _5913 = g_cnt[5:0];
    assign _5918 = _5913 == _5917;
    assign _5909 = g_cnt[15:6];
    assign _5911 = _5909 == _1357;
    assign _5907 = ~ _5112;
    assign _5906 = _2324[7:7];
    assign _5908 = _5906 & _5907;
    assign _5912 = _5908 & _5911;
    assign _5919 = _5912 & _5918;
    assign _5921 = _5919 ? _4001 : g_len_cap_0;
    assign _5922 = _2316 ? _5921 : g_len_cap_0;
    assign _5923 = _2294 ? _5922 : g_len_cap_0;
    assign _5924 = _4077 ? g_len_cap_0 : _5923;
    assign _5925 = _2280 ? _5924 : g_len_cap_0;
    assign _5927 = g_len_cap_0 ? _1345 : _5925;
    assign _5929 = _4029 ? _1345 : _5927;
    assign _206 = _5929;
    always @(posedge _386) begin
        if (_384)
            g_len_cap_0 <= _1345;
        else
            g_len_cap_0 <= _206;
    end
    assign _5932 = g_len_cap_0 ? _5931 : g_len_known_0;
    assign _5934 = _4029 ? _1345 : _5932;
    assign _207 = _5934;
    always @(posedge _386) begin
        if (_384)
            g_len_known_0 <= _1345;
        else
            g_len_known_0 <= _207;
    end
    assign _2314 = g_len_known_0 ? _2313 : _2308;
    assign _6677 = g_cnt + _7540;
    assign _6678 = _2316 ? _6677 : _6675;
    assign _6679 = _2294 ? _6678 : _6675;
    assign _6652 = _4077 ? _6651 : _4068;
    assign _5752 = _5744[7:7];
    assign _5751 = _5744[6:6];
    assign _5750 = _5744[5:5];
    assign _5749 = _5744[4:4];
    assign _5748 = _5744[3:3];
    assign _5747 = _5744[2:2];
    assign _5746 = _5744[1:1];
    assign _5742 = _5734[7:7];
    assign _5741 = _5734[6:6];
    assign _5740 = _5734[5:5];
    assign _5739 = _5734[4:4];
    assign _5738 = _5734[3:3];
    assign _5737 = _5734[2:2];
    assign _5736 = _5734[1:1];
    assign _2999 = _359[127:120];
    assign _2998 = _359[119:112];
    assign _2997 = _359[111:104];
    assign _2996 = _359[103:96];
    assign _2995 = _359[95:88];
    assign _2994 = _359[87:80];
    assign _2993 = _359[79:72];
    assign _2992 = _359[71:64];
    assign _2991 = _359[63:56];
    assign _2990 = _359[55:48];
    assign _2989 = _359[47:40];
    assign _2988 = _359[39:32];
    assign _2987 = _359[31:24];
    assign _2986 = _359[23:16];
    assign _2985 = _359[15:8];
    assign _2984 = _359[7:0];
    always @* begin
        case (_2045)
        0:
            _2439 = f_pkt_wa0;
        1:
            _2439 = f_pkt_wa1;
        2:
            _2439 = _2438;
        default:
            _2439 = _2438;
        endcase
    end
    assign _2617 = f_pkt_addr0[11:0];
    assign _5935 = f_pkt_addr0[11:0];
    assign _5936 = f_pkt_acc0 ? _5935 : f_pkt_wa0;
    assign _208 = _5936;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wa0 <= _1587;
        else
            f_pkt_wa0 <= _208;
    end
    assign _2618 = f_pkt_tx_req0 ? _2617 : f_pkt_wa0;
    assign _2614 = f_pkt_addr1[11:0];
    assign _5937 = f_pkt_addr1[11:0];
    assign _5938 = f_pkt_acc1 ? _5937 : f_pkt_wa1;
    assign _209 = _5938;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wa1 <= _1587;
        else
            f_pkt_wa1 <= _209;
    end
    assign _2615 = f_pkt_tx_req1 ? _2614 : f_pkt_wa1;
    assign _1679 = ~ f_sweeping;
    assign _5963 = 12'b000000000001;
    assign _5964 = _5948 + _5963;
    assign _5965 = _5962 ? _5964 : _5953;
    assign _5966 = _4152 ? _5965 : _5953;
    assign _5952 = _5950 + _5963;
    assign _5953 = _5945 ? _5952 : _5948;
    assign _5967 = _4147 ? _5966 : _5953;
    assign _210 = _5967;
    always @(posedge _386) begin
        if (_384)
            _5948 <= _1587;
        else
            _5948 <= _210;
    end
    assign _5971 = _5962 ? _5948 : _5970;
    assign _5972 = _4152 ? _5971 : _5970;
    assign _5949 = _1628[11:8];
    assign _5950 = { _5949,
                     _1558 };
    assign _5968 = _1628[11:0];
    assign _5969 = _1653 ? _5968 : _1666;
    assign _5970 = _5945 ? _5950 : _5969;
    assign _5973 = _4147 ? _5972 : _5970;
    assign _211 = _5973;
    always @(posedge _386) begin
        if (_384)
            _1666 <= _1587;
        else
            _1666 <= _211;
    end
    assign _1667 = { gnd,
                     _1666 };
    assign _1673 = _1667 < _1672;
    assign _1674 = _1663 & _1673;
    assign _5977 = ~ _5976;
    assign _5978 = f_pkt_gh & _5977;
    assign _212 = _5978;
    always @(posedge _386) begin
        if (_384)
            _2977 <= _1345;
        else
            _2977 <= _212;
    end
    assign _5992 = _2045 == _1572;
    assign _5993 = f_rmw_go & _5992;
    assign _5984 = _5962 ? _1345 : _5982;
    assign _5985 = _4152 ? _5984 : _5982;
    assign _5980 = _1653 ? _4001 : _1663;
    assign _5982 = _5945 ? _1345 : _5980;
    assign _5986 = _4147 ? _5985 : _5982;
    assign _213 = _5986;
    always @(posedge _386) begin
        if (_384)
            _1663 <= _1345;
        else
            _1663 <= _213;
    end
    assign _5987 = _1680 ? _1663 : _5976;
    assign _214 = _5987;
    always @(posedge _386) begin
        if (_384)
            _5976 <= _1345;
        else
            _5976 <= _214;
    end
    assign _5989 = ~ _5976;
    assign _2581 = f_pkt_tx_req1 | _2574;
    assign _2582 = ~ _2581;
    assign _2578 = f_pkt_tx_req0 | _2548;
    assign _2579 = ~ _2578;
    assign _2580 = _2527 & _2579;
    assign _2583 = _2580 & _2582;
    assign f_pkt_gh = _2583 & _2586;
    assign _5990 = f_pkt_gh & _5989;
    assign _5994 = _5990 | _5993;
    assign _5996 = _5994 ? _1345 : _2586;
    assign _5998 = _1680 ? _4001 : _5996;
    assign _6000 = f_spec_we ? _1345 : _5998;
    assign _215 = _6000;
    always @(posedge _386) begin
        if (_384)
            _2586 <= _1345;
        else
            _2586 <= _215;
    end
    assign _6001 = _2586 | _2977;
    assign _216 = _6001;
    assign _1675 = _216 | _1674;
    assign _1676 = _1660 & _1675;
    assign _1677 = ~ _1676;
    assign _6005 = _1534 ? _1345 : _6003;
    assign _6006 = _4152 ? _6005 : _6003;
    assign _6003 = _5945 ? _4001 : _5960;
    assign _6007 = _4147 ? _6006 : _6003;
    assign _217 = _6007;
    always @(posedge _386) begin
        if (_384)
            _5960 <= _1345;
        else
            _5960 <= _217;
    end
    assign _5961 = ~ _5960;
    assign _5956 = _1542 == _3760;
    assign _5954 = _1534 & _1539;
    assign _5957 = _5954 & _5956;
    assign _5962 = _5957 & _5961;
    assign _6014 = _5962 ? _4001 : _6012;
    assign _6015 = _4152 ? _6014 : _6012;
    assign _1652 = _1542 == _3760;
    assign _1653 = _1541 & _1652;
    assign _6010 = _1653 ? _4001 : _1345;
    assign _5944 = _1542 == _3760;
    assign _5940 = _1532 == _1572;
    assign _5941 = _1529 & _5940;
    assign _5942 = _5941 & _1539;
    assign _5945 = _5942 & _5944;
    assign _6012 = _5945 ? _4001 : _6010;
    assign _6016 = _4147 ? _6015 : _6012;
    assign _218 = _6016;
    always @(posedge _386) begin
        if (_384)
            _1660 <= _1345;
        else
            _1660 <= _218;
    end
    assign _1678 = _1660 & _1677;
    assign _1680 = _1678 & _1679;
    assign _6017 = _1680 ? _1666 : _2438;
    assign _219 = _6017;
    always @(posedge _386) begin
        if (_384)
            _2438 <= _1587;
        else
            _2438 <= _219;
    end
    assign _2573 = _1951 & _1693;
    assign _2574 = _2573 & f_pkt_wv1;
    assign _2074 = f_pkt_addr1 < _1672;
    assign _2075 = ~ _2074;
    assign _2069 = { gnd,
                     _2053 };
    assign _6025 = _332[1:1];
    assign _6026 = ~ _6025;
    assign _6021 = _1628[4:0];
    assign _6023 = _6021 == _3174;
    assign _6018 = _1628[5:5];
    assign _6020 = _6018 == _4001;
    assign _6024 = _6020 & _6023;
    assign _6027 = _6024 & _6026;
    assign _6028 = _6027 ? _1558 : _2066;
    assign _6029 = _4244 ? _6028 : _2066;
    assign _220 = _6029;
    always @(posedge _386) begin
        if (_384)
            _2066 <= _1580;
        else
            _2066 <= _220;
    end
    assign _6037 = _332[1:1];
    assign _6038 = ~ _6037;
    assign _6033 = _1628[4:0];
    assign _6035 = _6033 == _3180;
    assign _6030 = _1628[5:5];
    assign _6032 = _6030 == _4001;
    assign _6036 = _6032 & _6035;
    assign _6039 = _6036 & _6038;
    assign _6040 = _6039 ? _1558 : _2062;
    assign _6041 = _4244 ? _6040 : _2062;
    assign _221 = _6041;
    always @(posedge _386) begin
        if (_384)
            _2062 <= _1580;
        else
            _2062 <= _221;
    end
    assign _2063 = _2062[3:0];
    assign _2067 = { _2063,
                     _2066 };
    assign _2068 = { gnd,
                     _2067 };
    assign f_pkt_addr1 = _2068 + _2069;
    assign _2071 = f_pkt_addr1[12:12];
    assign _2072 = ~ _2071;
    assign _6049 = _332[1:1];
    assign _6050 = ~ _6049;
    assign _6045 = _1628[4:0];
    assign _6047 = _6045 == _3186;
    assign _6042 = _1628[5:5];
    assign _6044 = _6042 == _4001;
    assign _6048 = _6044 & _6047;
    assign _6051 = _6048 & _6050;
    assign _6052 = _6051 ? _1558 : _2057;
    assign _6053 = _4244 ? _6052 : _2057;
    assign _222 = _6053;
    always @(posedge _386) begin
        if (_384)
            _2057 <= _1580;
        else
            _2057 <= _222;
    end
    assign _2054 = _1950[3:0];
    assign _2058 = { _2054,
                     _2057 };
    assign _6067 = _2053 + _5963;
    assign _6064 = _2053 + _5963;
    assign _6062 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6065 = _6062 ? _6064 : _2053;
    assign _2047 = _2045 == _1571;
    assign f_pkt_wr1 = f_rmw_go & _2047;
    assign _6055 = f_pkt_wr1 ? _1345 : f_pkt_wv1;
    assign _6057 = f_pkt_acc1 ? _4001 : _6055;
    assign _6059 = f_spec_we ? _1345 : _6057;
    assign _223 = _6059;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wv1 <= _1345;
        else
            f_pkt_wv1 <= _223;
    end
    assign _1999 = ~ f_pkt_wv1;
    assign _2049 = _1999 | f_pkt_wr1;
    assign _1994 = _1951 & _1693;
    assign f_pkt_push1 = _1993 & _1994;
    assign _2050 = f_pkt_push1 & _2049;
    assign f_pkt_acc1 = _2050 & _2076;
    assign _6068 = f_pkt_acc1 ? _6067 : _6065;
    assign _6070 = _6061 ? _1587 : _6068;
    assign _224 = _6070;
    always @(posedge _386) begin
        if (_384)
            _2053 <= _1587;
        else
            _2053 <= _224;
    end
    assign _2059 = _2053 < _2058;
    assign _2073 = _2059 & _2072;
    assign _2076 = _2073 & _2075;
    assign _6077 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6079 = _6061 ? _1345 : _6077;
    assign _6081 = _6076 ? _1345 : _6079;
    assign _225 = _6081;
    always @(posedge _386) begin
        if (_384)
            _2569 <= _1345;
        else
            _2569 <= _225;
    end
    assign _2570 = ~ _2569;
    assign _2565 = ~ _2564;
    assign _6083 = _6061 ? _4001 : _2558;
    assign _6085 = _6076 ? _1345 : _6083;
    assign _226 = _6085;
    always @(posedge _386) begin
        if (_384)
            _2558 <= _1345;
        else
            _2558 <= _226;
    end
    assign _2554 = ~ _1693;
    assign _2555 = _1951 & _2554;
    assign _2559 = _2555 & _2558;
    assign _2561 = _2559 & _2560;
    assign _2566 = _2561 & _2565;
    assign _2571 = _2566 & _2570;
    assign f_pkt_tx_req1 = _2571 & _2076;
    assign _2575 = f_pkt_tx_req1 | _2574;
    assign _6137 = f_pkt_wr0 ? _1345 : f_pkt_wv0;
    assign _2422 = f_pkt_addr0 < _1672;
    assign _2423 = ~ _2422;
    assign _2417 = { gnd,
                     _2401 };
    assign _6093 = _332[0:0];
    assign _6094 = ~ _6093;
    assign _6089 = _1628[4:0];
    assign _6091 = _6089 == _3174;
    assign _6086 = _1628[5:5];
    assign _6088 = _6086 == _1345;
    assign _6092 = _6088 & _6091;
    assign _6095 = _6092 & _6094;
    assign _6096 = _6095 ? _1558 : _2414;
    assign _6097 = _4244 ? _6096 : _2414;
    assign _227 = _6097;
    always @(posedge _386) begin
        if (_384)
            _2414 <= _1580;
        else
            _2414 <= _227;
    end
    assign _6105 = _332[0:0];
    assign _6106 = ~ _6105;
    assign _6101 = _1628[4:0];
    assign _6103 = _6101 == _3180;
    assign _6098 = _1628[5:5];
    assign _6100 = _6098 == _1345;
    assign _6104 = _6100 & _6103;
    assign _6107 = _6104 & _6106;
    assign _6108 = _6107 ? _1558 : _2410;
    assign _6109 = _4244 ? _6108 : _2410;
    assign _228 = _6109;
    always @(posedge _386) begin
        if (_384)
            _2410 <= _1580;
        else
            _2410 <= _228;
    end
    assign _2411 = _2410[3:0];
    assign _2415 = { _2411,
                     _2414 };
    assign _2416 = { gnd,
                     _2415 };
    assign f_pkt_addr0 = _2416 + _2417;
    assign _2419 = f_pkt_addr0[12:12];
    assign _2420 = ~ _2419;
    assign _6117 = _332[0:0];
    assign _6118 = ~ _6117;
    assign _6113 = _1628[4:0];
    assign _6115 = _6113 == _3186;
    assign _6110 = _1628[5:5];
    assign _6112 = _6110 == _1345;
    assign _6116 = _6112 & _6115;
    assign _6119 = _6116 & _6118;
    assign _6120 = _6119 ? _1558 : _2405;
    assign _6121 = _4244 ? _6120 : _2405;
    assign _229 = _6121;
    always @(posedge _386) begin
        if (_384)
            _2405 <= _1580;
        else
            _2405 <= _229;
    end
    assign _2402 = _2344[3:0];
    assign _2406 = { _2402,
                     _2405 };
    assign _6127 = _2401 + _5963;
    assign _6124 = _2401 + _5963;
    assign _6122 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6125 = _6122 ? _6124 : _2401;
    assign _6128 = f_pkt_acc0 ? _6127 : _6125;
    assign _6130 = _5500 ? _1587 : _6128;
    assign _230 = _6130;
    always @(posedge _386) begin
        if (_384)
            _2401 <= _1587;
        else
            _2401 <= _230;
    end
    assign _2407 = _2401 < _2406;
    assign _2421 = _2407 & _2420;
    assign _2424 = _2421 & _2423;
    assign _6133 = f_pkt_g1 ? _1571 : _1572;
    assign _6135 = f_pkt_g0 ? _2875 : _6133;
    assign _231 = _6135;
    always @(posedge _386) begin
        if (_384)
            _2045 <= _2875;
        else
            _2045 <= _231;
    end
    assign _2395 = _2045 == _2875;
    assign f_pkt_wr0 = f_rmw_go & _2395;
    assign _2393 = ~ f_pkt_wv0;
    assign _2397 = _2393 | f_pkt_wr0;
    assign _2388 = _2345 & _2090;
    assign f_pkt_push0 = _2387 & _2388;
    assign _2398 = f_pkt_push0 & _2397;
    assign f_pkt_acc0 = _2398 & _2424;
    assign _6139 = f_pkt_acc0 ? _4001 : _6137;
    assign _6141 = f_spec_we ? _1345 : _6139;
    assign _232 = _6141;
    always @(posedge _386) begin
        if (_384)
            f_pkt_wv0 <= _1345;
        else
            f_pkt_wv0 <= _232;
    end
    assign _2547 = _2345 & _2090;
    assign _2548 = _2547 & f_pkt_wv0;
    assign _2551 = f_pkt_tx_req0 | _2548;
    assign _2552 = ~ _2551;
    assign _2553 = _2527 & _2552;
    assign f_pkt_g1 = _2553 & _2575;
    assign _2616 = f_pkt_g1 ? _2615 : _2438;
    assign _2619 = f_pkt_g0 ? _2618 : _2616;
    assign _2041 = ~ _2040;
    assign f_rmw_go = _2002 & _2041;
    assign _2620 = f_rmw_go ? _2439 : _2619;
    assign _6142 = _2620[3:0];
    assign _233 = _6142;
    always @(posedge _386) begin
        if (_384)
            _2983 <= _2517;
        else
            _2983 <= _233;
    end
    always @* begin
        case (_2983)
        0:
            _3000 = _2984;
        1:
            _3000 = _2985;
        2:
            _3000 = _2986;
        3:
            _3000 = _2987;
        4:
            _3000 = _2988;
        5:
            _3000 = _2989;
        6:
            _3000 = _2990;
        7:
            _3000 = _2991;
        8:
            _3000 = _2992;
        9:
            _3000 = _2993;
        10:
            _3000 = _2994;
        11:
            _3000 = _2995;
        12:
            _3000 = _2996;
        13:
            _3000 = _2997;
        14:
            _3000 = _2998;
        default:
            _3000 = _2999;
        endcase
    end
    assign _6143 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6145 = _5500 ? _1345 : _6143;
    assign _6147 = _5498 ? _1345 : _6145;
    assign _234 = _6147;
    always @(posedge _386) begin
        if (_384)
            _2543 <= _1345;
        else
            _2543 <= _234;
    end
    assign _6151 = _2543 ? _3000 : _6150;
    assign _235 = _6151;
    always @(posedge _386) begin
        if (_384)
            _6150 <= _1580;
        else
            _6150 <= _235;
    end
    assign _236 = _6150;
    assign _4749 = _4561 == _3216;
    assign _4750 = _4558 & _4749;
    always @(posedge _386) begin
        if (_384)
            _4751 <= _510;
        else
            if (_4750)
                _4751 <= _4551;
    end
    assign _4743 = _4561 == _3210;
    assign _4744 = _4558 & _4743;
    always @(posedge _386) begin
        if (_384)
            _4745 <= _510;
        else
            if (_4744)
                _4745 <= _4551;
    end
    assign _4737 = _4561 == _3204;
    assign _4738 = _4558 & _4737;
    always @(posedge _386) begin
        if (_384)
            _4739 <= _510;
        else
            if (_4738)
                _4739 <= _4551;
    end
    assign _4731 = _4561 == _3198;
    assign _4732 = _4558 & _4731;
    always @(posedge _386) begin
        if (_384)
            _4733 <= _510;
        else
            if (_4732)
                _4733 <= _4551;
    end
    assign _4725 = _4561 == _3192;
    assign _4726 = _4558 & _4725;
    always @(posedge _386) begin
        if (_384)
            _4727 <= _510;
        else
            if (_4726)
                _4727 <= _4551;
    end
    assign _4719 = _4561 == _3186;
    assign _4720 = _4558 & _4719;
    always @(posedge _386) begin
        if (_384)
            _4721 <= _510;
        else
            if (_4720)
                _4721 <= _4551;
    end
    assign _4713 = _4561 == _3180;
    assign _4714 = _4558 & _4713;
    always @(posedge _386) begin
        if (_384)
            _4715 <= _510;
        else
            if (_4714)
                _4715 <= _4551;
    end
    assign _4707 = _4561 == _3174;
    assign _4708 = _4558 & _4707;
    always @(posedge _386) begin
        if (_384)
            _4709 <= _510;
        else
            if (_4708)
                _4709 <= _4551;
    end
    assign _4701 = _4561 == _3168;
    assign _4702 = _4558 & _4701;
    always @(posedge _386) begin
        if (_384)
            _4703 <= _510;
        else
            if (_4702)
                _4703 <= _4551;
    end
    assign _4695 = _4561 == _3162;
    assign _4696 = _4558 & _4695;
    always @(posedge _386) begin
        if (_384)
            _4697 <= _510;
        else
            if (_4696)
                _4697 <= _4551;
    end
    assign _4689 = _4561 == _3156;
    assign _4690 = _4558 & _4689;
    always @(posedge _386) begin
        if (_384)
            _4691 <= _510;
        else
            if (_4690)
                _4691 <= _4551;
    end
    assign _4683 = _4561 == _3150;
    assign _4684 = _4558 & _4683;
    always @(posedge _386) begin
        if (_384)
            _4685 <= _510;
        else
            if (_4684)
                _4685 <= _4551;
    end
    assign _4677 = _4561 == _3144;
    assign _4678 = _4558 & _4677;
    always @(posedge _386) begin
        if (_384)
            _4679 <= _510;
        else
            if (_4678)
                _4679 <= _4551;
    end
    assign _4671 = _4561 == _3138;
    assign _4672 = _4558 & _4671;
    always @(posedge _386) begin
        if (_384)
            _4673 <= _510;
        else
            if (_4672)
                _4673 <= _4551;
    end
    assign _4665 = _4561 == _3132;
    assign _4666 = _4558 & _4665;
    always @(posedge _386) begin
        if (_384)
            _4667 <= _510;
        else
            if (_4666)
                _4667 <= _4551;
    end
    assign _4659 = _4561 == _3126;
    assign _4660 = _4558 & _4659;
    always @(posedge _386) begin
        if (_384)
            _4661 <= _510;
        else
            if (_4660)
                _4661 <= _4551;
    end
    assign _4653 = _4561 == _3120;
    assign _4654 = _4558 & _4653;
    always @(posedge _386) begin
        if (_384)
            _4655 <= _510;
        else
            if (_4654)
                _4655 <= _4551;
    end
    assign _4647 = _4561 == _3114;
    assign _4648 = _4558 & _4647;
    always @(posedge _386) begin
        if (_384)
            _4649 <= _510;
        else
            if (_4648)
                _4649 <= _4551;
    end
    assign _4641 = _4561 == _3108;
    assign _4642 = _4558 & _4641;
    always @(posedge _386) begin
        if (_384)
            _4643 <= _510;
        else
            if (_4642)
                _4643 <= _4551;
    end
    assign _4635 = _4561 == _3102;
    assign _4636 = _4558 & _4635;
    always @(posedge _386) begin
        if (_384)
            _4637 <= _510;
        else
            if (_4636)
                _4637 <= _4551;
    end
    assign _4629 = _4561 == _3096;
    assign _4630 = _4558 & _4629;
    always @(posedge _386) begin
        if (_384)
            _4631 <= _510;
        else
            if (_4630)
                _4631 <= _4551;
    end
    assign _4623 = _4561 == _3090;
    assign _4624 = _4558 & _4623;
    always @(posedge _386) begin
        if (_384)
            _4625 <= _510;
        else
            if (_4624)
                _4625 <= _4551;
    end
    assign _4617 = _4561 == _3084;
    assign _4618 = _4558 & _4617;
    always @(posedge _386) begin
        if (_384)
            _4619 <= _510;
        else
            if (_4618)
                _4619 <= _4551;
    end
    assign _4611 = _4561 == _3078;
    assign _4612 = _4558 & _4611;
    always @(posedge _386) begin
        if (_384)
            _4613 <= _510;
        else
            if (_4612)
                _4613 <= _4551;
    end
    assign _4605 = _4561 == _3072;
    assign _4606 = _4558 & _4605;
    always @(posedge _386) begin
        if (_384)
            _4607 <= _510;
        else
            if (_4606)
                _4607 <= _4551;
    end
    assign _4599 = _4561 == _3066;
    assign _4600 = _4558 & _4599;
    always @(posedge _386) begin
        if (_384)
            _4601 <= _510;
        else
            if (_4600)
                _4601 <= _4551;
    end
    assign _4593 = _4561 == _3060;
    assign _4594 = _4558 & _4593;
    always @(posedge _386) begin
        if (_384)
            _4595 <= _510;
        else
            if (_4594)
                _4595 <= _4551;
    end
    assign _4587 = _4561 == _3054;
    assign _4588 = _4558 & _4587;
    always @(posedge _386) begin
        if (_384)
            _4589 <= _510;
        else
            if (_4588)
                _4589 <= _4551;
    end
    assign _4581 = _4561 == _3048;
    assign _4582 = _4558 & _4581;
    always @(posedge _386) begin
        if (_384)
            _4583 <= _510;
        else
            if (_4582)
                _4583 <= _4551;
    end
    assign _4575 = _4561 == _3042;
    assign _4576 = _4558 & _4575;
    always @(posedge _386) begin
        if (_384)
            _4577 <= _510;
        else
            if (_4576)
                _4577 <= _4551;
    end
    assign _4569 = _4561 == _3036;
    assign _4570 = _4558 & _4569;
    always @(posedge _386) begin
        if (_384)
            _4571 <= _510;
        else
            if (_4570)
                _4571 <= _4551;
    end
    assign _6153 = _4561 + _3036;
    assign _6154 = _4558 ? _6153 : _4561;
    assign _237 = _6154;
    always @(posedge _386) begin
        if (_384)
            _4561 <= _3030;
        else
            _4561 <= _237;
    end
    assign _4563 = _4561 == _3030;
    assign _4564 = _4558 & _4563;
    assign _6162 = _6161 ? g_byte_0 : _6159;
    assign _6160 = _6156 ? g_byte_0 : _6159;
    assign _6163 = _3821 ? _6162 : _6160;
    assign _238 = _6163;
    always @(posedge _386) begin
        if (_384)
            _6159 <= _1580;
        else
            _6159 <= _238;
    end
    assign _6384 = _3814 ? _6159 : g_byte_0;
    assign _6171 = _6170 ? f_eng_d : _6168;
    assign _6169 = _6165 ? f_eng_d : _6168;
    assign _6172 = _3883 ? _6171 : _6169;
    assign _6173 = _253 ? _6168 : _6172;
    assign _239 = _6173;
    always @(posedge _386) begin
        if (_384)
            _6168 <= _1580;
        else
            _6168 <= _239;
    end
    assign _4531 = f_rx_sr[0:0];
    assign _4533 = { _4531,
                     _1567 };
    assign _4529 = f_rx_sr[7:7];
    assign _4530 = { _1567,
                     _4529 };
    assign _4534 = f_rx_msb ? _4533 : _4530;
    assign _4524 = f_rx_sr[1:0];
    assign _4526 = { _4524,
                     _7960 };
    assign _4522 = f_rx_sr[7:6];
    assign _4523 = { _7960,
                     _4522 };
    assign _4527 = f_rx_msb ? _4526 : _4523;
    assign _4517 = f_rx_sr[2:0];
    assign _4519 = { _4517,
                     _3030 };
    assign _4515 = f_rx_sr[7:5];
    assign _4516 = { _3030,
                     _4515 };
    assign _4520 = f_rx_msb ? _4519 : _4516;
    assign _4510 = f_rx_sr[3:0];
    assign _4512 = { _4510,
                     _2517 };
    assign _4508 = f_rx_sr[7:4];
    assign _4509 = { _2517,
                     _4508 };
    assign _4513 = f_rx_msb ? _4512 : _4509;
    assign _4503 = f_rx_sr[4:0];
    assign _4505 = { _4503,
                     _1353 };
    assign _4501 = f_rx_sr[7:3];
    assign _4502 = { _1353,
                     _4501 };
    assign _4506 = f_rx_msb ? _4505 : _4502;
    assign _4496 = f_rx_sr[5:0];
    assign _4498 = { _4496,
                     _2875 };
    assign _4494 = f_rx_sr[7:2];
    assign _4495 = { _2875,
                     _4494 };
    assign _4499 = f_rx_msb ? _4498 : _4495;
    assign _4489 = f_rx_sr[6:0];
    assign _4491 = { _4489,
                     _1345 };
    assign _4487 = f_rx_sr[7:1];
    assign _4488 = { _1345,
                     _4487 };
    assign _4492 = f_rx_msb ? _4491 : _4488;
    assign _6177 = f_a_rx_op == _1572;
    assign _6179 = _6177 ? _4001 : f_rx_msb;
    assign _6175 = f_a_rx_op == _1571;
    assign _6181 = _6175 ? _1345 : _6179;
    assign _6182 = f_act_en ? _6181 : f_rx_msb;
    assign _240 = _6182;
    always @(posedge _386) begin
        if (_384)
            f_rx_msb <= _1345;
        else
            f_rx_msb <= _240;
    end
    assign _4485 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4480 = f_rx_n[2:0];
    assign _4481 = _1353 - _4480;
    always @* begin
        case (_4481)
        0:
            _4535 = _4485;
        1:
            _4535 = _4492;
        2:
            _4535 = _4499;
        3:
            _4535 = _4506;
        4:
            _4535 = _4513;
        5:
            _4535 = _4520;
        6:
            _4535 = _4527;
        default:
            _4535 = _4534;
        endcase
    end
    assign _6269 = _6251[3:0];
    assign _6268 = f_rx_sr[3:0];
    assign _6270 = { _6268,
                     _6269 };
    assign _6266 = _6251[1:0];
    assign _6265 = f_rx_sr[5:0];
    assign _6267 = { _6265,
                     _6266 };
    assign _6263 = _6251[0:0];
    assign _6262 = f_rx_sr[6:0];
    assign _6264 = { _6262,
                     _6263 };
    always @* begin
        case (_6230)
        0:
            _6271 = _6264;
        1:
            _6271 = _6267;
        2:
            _6271 = _6270;
        default:
            _6271 = _6251;
        endcase
    end
    assign _6259 = f_rx_sr[7:4];
    assign _6258 = _6251[3:0];
    assign _6260 = { _6258,
                     _6259 };
    assign _6256 = f_rx_sr[7:2];
    assign _6255 = _6251[1:0];
    assign _6257 = { _6255,
                     _6256 };
    assign _6253 = f_rx_sr[7:1];
    always @* begin
        case (_6230)
        0:
            _6250 = _2732;
        1:
            _6250 = _2733;
        2:
            _6250 = _2734;
        default:
            _6250 = _1578;
        endcase
    end
    assign _6243 = _6241[7:4];
    assign _6244 = { _2517,
                     _6243 };
    assign _6239 = _6237[7:2];
    assign _6240 = { _2875,
                     _6239 };
    assign _6235 = f_pins_s[7:1];
    assign _6236 = { _1345,
                     _6235 };
    assign _6233 = _6221[0:0];
    assign _6237 = _6233 ? _6236 : f_pins_s;
    assign _6232 = _6221[1:1];
    assign _6241 = _6232 ? _6240 : _6237;
    assign _6231 = _6221[2:2];
    assign _6245 = _6231 ? _6244 : _6241;
    assign _6251 = _6245 & _6250;
    assign _6252 = _6251[0:0];
    assign _6254 = { _6252,
                     _6253 };
    always @* begin
        case (_6230)
        0:
            _6261 = _6254;
        1:
            _6261 = _6257;
        2:
            _6261 = _6260;
        default:
            _6261 = _6251;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6272 = f_rx_sr;
        1:
            _6272 = _6261;
        2:
            _6272 = _6271;
        default:
            _6272 = f_rx_sr;
        endcase
    end
    assign _6273 = f_act_en ? _6272 : f_rx_sr;
    assign _241 = _6273;
    always @(posedge _386) begin
        if (_384)
            f_rx_sr <= _1580;
        else
            f_rx_sr <= _241;
    end
    assign _4536 = f_partial ? _4535 : f_rx_sr;
    always @(posedge _386) begin
        if (_384)
            f_eng_d <= _1580;
        else
            f_eng_d <= _4536;
    end
    assign _6170 = f_eng_wait & f_eng_push;
    assign _6374 = _6170 ? f_eng_wait : _1345;
    assign _6164 = ~ f_eng_wait;
    assign _6165 = _6164 & f_eng_push;
    assign _6372 = _6165 ? _4001 : f_eng_wait;
    assign _6361 = _6359[3:0];
    assign _6228 = _6224[4:3];
    assign _6286 = _1558[4:0];
    assign _6282 = _1628[3:0];
    assign _6284 = _6282 == _2457;
    assign _6279 = _1628[4:4];
    assign _6280 = ~ _6279;
    assign _6277 = _1628[5:5];
    assign _6275 = _1542 == _1353;
    assign _6276 = _1541 & _6275;
    assign _6278 = _6276 & _6277;
    assign _6281 = _6278 & _6280;
    assign _6285 = _6281 & _6284;
    assign _6287 = _6285 ? _6286 : _6224;
    assign _242 = _6287;
    always @(posedge _386) begin
        if (_384)
            _6224 <= _3030;
        else
            _6224 <= _242;
    end
    assign _6225 = _6224[2:0];
    assign _6221 = _6216[2:0];
    assign _6226 = _6221 == _6225;
    assign _6229 = _6226 ? _6228 : _2875;
    assign _6215 = _6207[39:35];
    assign _6214 = _6207[34:30];
    assign _6213 = _6207[29:25];
    assign _6212 = _6207[24:20];
    assign _6211 = _6207[19:15];
    assign _6210 = _6207[14:10];
    assign _6209 = _6207[9:5];
    assign _6301 = _1558[4:0];
    assign _6298 = _1628[2:0];
    assign _6300 = _6298 == _1353;
    assign _6302 = _6300 ? _6301 : _6206;
    assign _6303 = _6297 ? _6302 : _6206;
    assign _243 = _6303;
    always @(posedge _386) begin
        if (_384)
            _6206 <= _3030;
        else
            _6206 <= _243;
    end
    assign _6307 = _1558[4:0];
    assign _6304 = _1628[2:0];
    assign _6306 = _6304 == _3724;
    assign _6308 = _6306 ? _6307 : _6203;
    assign _6309 = _6297 ? _6308 : _6203;
    assign _244 = _6309;
    always @(posedge _386) begin
        if (_384)
            _6203 <= _3036;
        else
            _6203 <= _244;
    end
    assign _6313 = _1558[4:0];
    assign _6310 = _1628[2:0];
    assign _6312 = _6310 == _3730;
    assign _6314 = _6312 ? _6313 : _6200;
    assign _6315 = _6297 ? _6314 : _6200;
    assign _245 = _6315;
    always @(posedge _386) begin
        if (_384)
            _6200 <= _3042;
        else
            _6200 <= _245;
    end
    assign _6319 = _1558[4:0];
    assign _6316 = _1628[2:0];
    assign _6318 = _6316 == _3736;
    assign _6320 = _6318 ? _6319 : _6197;
    assign _6321 = _6297 ? _6320 : _6197;
    assign _246 = _6321;
    always @(posedge _386) begin
        if (_384)
            _6197 <= _3048;
        else
            _6197 <= _246;
    end
    assign _6325 = _1558[4:0];
    assign _6322 = _1628[2:0];
    assign _6324 = _6322 == _3742;
    assign _6326 = _6324 ? _6325 : _6194;
    assign _6327 = _6297 ? _6326 : _6194;
    assign _247 = _6327;
    always @(posedge _386) begin
        if (_384)
            _6194 <= _3054;
        else
            _6194 <= _247;
    end
    assign _6331 = _1558[4:0];
    assign _6328 = _1628[2:0];
    assign _6330 = _6328 == _3748;
    assign _6332 = _6330 ? _6331 : _6191;
    assign _6333 = _6297 ? _6332 : _6191;
    assign _248 = _6333;
    always @(posedge _386) begin
        if (_384)
            _6191 <= _3060;
        else
            _6191 <= _248;
    end
    assign _6337 = _1558[4:0];
    assign _6334 = _1628[2:0];
    assign _6336 = _6334 == _3754;
    assign _6338 = _6336 ? _6337 : _6188;
    assign _6339 = _6297 ? _6338 : _6188;
    assign _249 = _6339;
    always @(posedge _386) begin
        if (_384)
            _6188 <= _3066;
        else
            _6188 <= _249;
    end
    assign _6343 = _1558[4:0];
    assign _6340 = _1628[2:0];
    assign _6342 = _6340 == _3760;
    assign _6344 = _6342 ? _6343 : _6185;
    assign _6295 = _1628[3:3];
    assign _6296 = ~ _6295;
    assign _6293 = _1628[4:4];
    assign _6291 = _1628[5:5];
    assign _6289 = _1542 == _1353;
    assign _6290 = _1541 & _6289;
    assign _6292 = _6290 & _6291;
    assign _6294 = _6292 & _6293;
    assign _6297 = _6294 & _6296;
    assign _6345 = _6297 ? _6344 : _6185;
    assign _250 = _6345;
    always @(posedge _386) begin
        if (_384)
            _6185 <= _3072;
        else
            _6185 <= _250;
    end
    assign _6207 = { _6185,
                     _6188,
                     _6191,
                     _6194,
                     _6197,
                     _6200,
                     _6203,
                     _6206 };
    assign _6208 = _6207[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6216 = _6208;
        1:
            _6216 = _6209;
        2:
            _6216 = _6210;
        3:
            _6216 = _6211;
        4:
            _6216 = _6212;
        5:
            _6216 = _6213;
        6:
            _6216 = _6214;
        default:
            _6216 = _6215;
        endcase
    end
    assign _6217 = _6216[4:3];
    assign _6219 = _6217 == _2875;
    assign _6220 = ~ _6219;
    assign _6230 = _6220 ? _6217 : _6229;
    always @* begin
        case (_6230)
        0:
            _6358 = _3036;
        1:
            _6358 = _3042;
        2:
            _6358 = _3054;
        default:
            _6358 = _3078;
        endcase
    end
    assign _6353 = { gnd,
                     f_rx_n };
    assign _6359 = _6353 + _6358;
    assign _6360 = _3078 < _6359;
    assign _6363 = _6360 ? _2477 : _6361;
    assign _6349 = f_a_rx_op == _1630;
    assign _6351 = _6349 ? _2517 : f_rx_n;
    assign _6347 = f_a_rx_op == _1572;
    assign _6364 = _6347 ? _6363 : _6351;
    assign _6346 = f_a_rx_op == _1571;
    assign _6365 = _6346 ? _6363 : _6364;
    assign _6366 = f_act_en ? _6365 : f_rx_n;
    assign _251 = _6366;
    always @(posedge _386) begin
        if (_384)
            f_rx_n <= _2517;
        else
            f_rx_n <= _251;
    end
    assign _3870 = f_rx_n == _2517;
    assign _3871 = ~ _3870;
    assign _2728 = _921[102:100];
    assign _2727 = _915[102:100];
    assign _2726 = _909[102:100];
    assign _2725 = _409[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2725;
        1:
            f_w_rx_pin = _2726;
        2:
            f_w_rx_pin = _2727;
        default:
            f_w_rx_pin = _2728;
        endcase
    end
    assign _3863 = f_w_rx_pin[0:0];
    assign _3862 = ~ f_entry_now;
    assign f_partial = _3862 & _3863;
    assign _3865 = ~ f_partial;
    assign _3872 = _3865 | _3871;
    assign _2720 = _921[97:96];
    assign _2719 = _915[97:96];
    assign _2718 = _909[97:96];
    assign _2717 = _409[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2717;
        1:
            f_w_rx_op = _2718;
        2:
            f_w_rx_op = _2719;
        default:
            f_w_rx_op = _2720;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2875 : f_w_rx_op;
    assign _3860 = f_a_rx_op == _1630;
    assign _3861 = f_act_en & _3860;
    assign _3873 = _3861 & _3872;
    always @(posedge _386) begin
        if (_384)
            f_eng_push <= _1345;
        else
            f_eng_push <= _3873;
    end
    assign _3882 = f_eng_wait | f_eng_push;
    assign _3879 = _3814 | _3817;
    assign _3880 = ~ _3879;
    assign _3878 = ~ _3778;
    assign _3881 = _3878 & _3880;
    assign _3883 = _3881 & _3882;
    assign _6375 = _3883 ? _6374 : _6372;
    assign _5273 = _1491[6:6];
    always @(posedge _386) begin
        if (_384)
            _6369 <= _1345;
        else
            _6369 <= f_viol_now;
    end
    assign _252 = _6369;
    assign _6370 = _252 & _5273;
    assign _253 = _6370;
    assign _6377 = _253 ? _1345 : _6375;
    assign _254 = _6377;
    always @(posedge _386) begin
        if (_384)
            f_eng_wait <= _1345;
        else
            f_eng_wait <= _254;
    end
    assign _6383 = f_eng_wait ? _6168 : f_eng_d;
    assign _6161 = _3814 & _3817;
    assign _6381 = _6161 ? _3814 : _1345;
    assign _3815 = _1951 & _1693;
    assign _3816 = ~ _3815;
    assign _1988 = ~ g_rx_push;
    assign _1982 = g_bitpos_0 + _3724;
    assign _1977 = ~ _1899;
    assign g_tx_bit_0 = _1967 & _1975;
    assign _1978 = g_tx_bit_0 & _1977;
    assign _1979 = _1978 & g_data_left_0;
    assign _1980 = _1935 | _1979;
    assign _1983 = _1980 ? _1982 : g_bitpos_0;
    assign _1985 = _1983 == _1353;
    assign _1986 = ~ _1985;
    assign _1947 = _1946 & _1693;
    assign _1987 = _1947 & _1986;
    assign _1989 = _1987 & _1988;
    always @(posedge _386) begin
        if (_384)
            _1992 <= _1345;
        else
            _1992 <= _1989;
    end
    assign _1940 = g_bitpos_0 == _3760;
    assign g_rx_push = _1935 & _1940;
    always @(posedge _386) begin
        if (_384)
            g_push_r <= _1345;
        else
            g_push_r <= g_rx_push;
    end
    assign _1993 = g_push_r | _1992;
    assign _3817 = _1993 & _3816;
    assign _6155 = ~ _3814;
    assign _6156 = _6155 & _3817;
    assign _6379 = _6156 ? _4001 : _3814;
    assign _6382 = _3821 ? _6381 : _6379;
    assign _255 = _6382;
    always @(posedge _386) begin
        if (_384)
            _3814 <= _1345;
        else
            _3814 <= _255;
    end
    assign _3820 = _3814 | _3817;
    assign _3819 = ~ _3778;
    assign _3821 = _3819 & _3820;
    assign _6385 = _3821 ? _6384 : _6383;
    assign _6386 = _3778 ? g_byte : _6385;
    assign _256 = _6386;
    assign _257 = _256;
    assign _4550 = { gnd,
                     _257 };
    assign _6387 = _5721 ? _1558 : _4548;
    assign _258 = _6387;
    always @(posedge _386) begin
        if (_384)
            _4548 <= _1580;
        else
            _4548 <= _258;
    end
    assign _6388 = _1628[15:15];
    assign _5720 = _1542 == _3742;
    assign _5721 = _1541 & _5720;
    assign _6389 = _5721 ? _6388 : _4545;
    assign _259 = _6389;
    always @(posedge _386) begin
        if (_384)
            _4545 <= _1345;
        else
            _4545 <= _259;
    end
    assign _4549 = { _4545,
                     _4548 };
    assign _4551 = _295 ? _4550 : _4549;
    always @(posedge _386) begin
        if (_384)
            _4565 <= _510;
        else
            if (_4564)
                _4565 <= _4551;
    end
    assign _6395 = _4542 + _3036;
    assign _6392 = ~ f_tx_empty;
    assign _3992 = ~ _1693;
    assign _3993 = _1951 & _3992;
    assign _3994 = ~ _3993;
    assign _3995 = _3991 & _3994;
    assign _3976 = ~ _2090;
    assign _3977 = _2345 & _3976;
    assign _3978 = ~ _3977;
    assign _3979 = _3975 & _3978;
    assign _3996 = _3979 | _3995;
    assign _3961 = f_a_tx_op == _1572;
    assign _3955 = f_shadow0[28:27];
    assign _3954 = _507[28:27];
    assign _3956 = _2023 ? _3955 : _3954;
    assign _3952 = _921[95:94];
    assign _3951 = _915[95:94];
    assign _3950 = _909[95:94];
    assign _3949 = _409[95:94];
    always @* begin
        case (f_winner)
        0:
            _3953 = _3949;
        1:
            _3953 = _3950;
        2:
            _3953 = _3951;
        default:
            _3953 = _3952;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3956 : _3953;
    assign _3959 = f_a_tx_op == _1571;
    assign _3962 = _3959 | _3961;
    assign _6390 = f_act_en & _3962;
    assign _6391 = _6390 | _3996;
    assign _260 = _6391;
    assign _6393 = _260 & _6392;
    assign _6396 = _6393 ? _6395 : _4542;
    assign _261 = _6396;
    always @(posedge _386) begin
        if (_384)
            _4542 <= _3030;
        else
            _4542 <= _261;
    end
    always @* begin
        case (_4542)
        0:
            _4752 = _4565;
        1:
            _4752 = _4571;
        2:
            _4752 = _4577;
        3:
            _4752 = _4583;
        4:
            _4752 = _4589;
        5:
            _4752 = _4595;
        6:
            _4752 = _4601;
        7:
            _4752 = _4607;
        8:
            _4752 = _4613;
        9:
            _4752 = _4619;
        10:
            _4752 = _4625;
        11:
            _4752 = _4631;
        12:
            _4752 = _4637;
        13:
            _4752 = _4643;
        14:
            _4752 = _4649;
        15:
            _4752 = _4655;
        16:
            _4752 = _4661;
        17:
            _4752 = _4667;
        18:
            _4752 = _4673;
        19:
            _4752 = _4679;
        20:
            _4752 = _4685;
        21:
            _4752 = _4691;
        22:
            _4752 = _4697;
        23:
            _4752 = _4703;
        24:
            _4752 = _4709;
        25:
            _4752 = _4715;
        26:
            _4752 = _4721;
        27:
            _4752 = _4727;
        28:
            _4752 = _4733;
        29:
            _4752 = _4739;
        30:
            _4752 = _4745;
        default:
            _4752 = _4751;
        endcase
    end
    assign _4753 = _4752[7:0];
    assign _5729 = ~ _2090;
    assign _5730 = _2345 & _5729;
    assign _5731 = _5730 ? _236 : _4753;
    assign _262 = _2538;
    assign _3972 = ~ _262;
    assign _3970 = ~ _2090;
    assign _3971 = _2345 & _3970;
    assign _3973 = _3971 ? _3972 : f_tx_empty;
    assign _5733 = _3973 ? _1578 : _5731;
    assign _6403 = g_byte[7:1];
    assign _6404 = { _4068,
                     _6403 };
    assign _6401 = g_byte[6:0];
    assign _6402 = { _6401,
                     _4068 };
    assign _6405 = _5728 ? _6404 : _6402;
    assign _6406 = _2329 ? _6405 : _6400;
    assign _6407 = _2316 ? _6406 : _6400;
    assign _6408 = _2294 ? _6407 : _6400;
    assign _6409 = _4077 ? _6400 : _6408;
    assign _6397 = g_data_left ? _5734 : g_byte;
    assign _6398 = _2293 ? g_byte : _6397;
    assign _6399 = _2369 ? _6398 : g_byte;
    assign _6400 = _2361 ? _6399 : g_byte;
    assign _6410 = _2280 ? _6409 : _6400;
    assign _263 = _6410;
    always @(posedge _386) begin
        if (_384)
            g_byte <= _1580;
        else
            g_byte <= _263;
    end
    assign _5734 = _3968 ? _5733 : g_byte;
    assign _5735 = _5734[0:0];
    assign _5743 = { _5735,
                     _5736,
                     _5737,
                     _5738,
                     _5739,
                     _5740,
                     _5741,
                     _5742 };
    assign _5728 = _2089[5:5];
    assign _5744 = _5728 ? _5734 : _5743;
    assign _5745 = _5744[0:0];
    assign _6418 = g_bitpos + _3724;
    assign _6419 = _2329 ? _6418 : _6416;
    assign _6420 = _2316 ? _6419 : _6416;
    assign _6421 = _2294 ? _6420 : _6416;
    assign _6422 = _4077 ? _6416 : _6421;
    assign _6412 = g_bitpos + _3724;
    assign _6413 = g_data_left ? _6412 : g_bitpos;
    assign _6414 = _2293 ? g_bitpos : _6413;
    assign _6415 = _2369 ? _6414 : g_bitpos;
    assign _6416 = _2361 ? _6415 : g_bitpos;
    assign _6423 = _2280 ? _6422 : _6416;
    assign _6425 = _4029 ? _1353 : _6423;
    assign _264 = _6425;
    always @(posedge _386) begin
        if (_384)
            g_bitpos <= _1353;
        else
            g_bitpos <= _264;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5753 = _5745;
        1:
            _5753 = _5746;
        2:
            _5753 = _5747;
        3:
            _5753 = _5748;
        4:
            _5753 = _5749;
        5:
            _5753 = _5750;
        6:
            _5753 = _5751;
        default:
            _5753 = _5752;
        endcase
    end
    assign _5206 = _2089[7:7];
    assign _6436 = _332[0:0];
    assign _6437 = ~ _6436;
    assign _6432 = _1628[4:0];
    assign _6434 = _6432 == _3102;
    assign _6429 = _1628[5:5];
    assign _6431 = _6429 == _1345;
    assign _6435 = _6431 & _6434;
    assign _6438 = _6435 & _6437;
    assign _6439 = _6438 ? _1558 : _6428;
    assign _6440 = _4244 ? _6439 : _6428;
    assign _265 = _6440;
    always @(posedge _386) begin
        if (_384)
            _6428 <= _1580;
        else
            _6428 <= _265;
    end
    assign _6451 = _332[0:0];
    assign _6452 = ~ _6451;
    assign _6447 = _1628[4:0];
    assign _6449 = _6447 == _3108;
    assign _6444 = _1628[5:5];
    assign _6446 = _6444 == _1345;
    assign _6450 = _6446 & _6449;
    assign _6453 = _6450 & _6452;
    assign _6454 = _6453 ? _1558 : _6443;
    assign _6455 = _4244 ? _6454 : _6443;
    assign _266 = _6455;
    always @(posedge _386) begin
        if (_384)
            _6443 <= _1580;
        else
            _6443 <= _266;
    end
    assign _6466 = _332[0:0];
    assign _6467 = ~ _6466;
    assign _6462 = _1628[4:0];
    assign _6464 = _6462 == _3114;
    assign _6459 = _1628[5:5];
    assign _6461 = _6459 == _1345;
    assign _6465 = _6461 & _6464;
    assign _6468 = _6465 & _6467;
    assign _6469 = _6468 ? _1558 : _6458;
    assign _6470 = _4244 ? _6469 : _6458;
    assign _267 = _6470;
    always @(posedge _386) begin
        if (_384)
            _6458 <= _1580;
        else
            _6458 <= _267;
    end
    assign _6481 = _332[0:0];
    assign _6482 = ~ _6481;
    assign _6477 = _1628[4:0];
    assign _6479 = _6477 == _3120;
    assign _6474 = _1628[5:5];
    assign _6476 = _6474 == _1345;
    assign _6480 = _6476 & _6479;
    assign _6483 = _6480 & _6482;
    assign _6484 = _6483 ? _1558 : _6473;
    assign _6485 = _4244 ? _6484 : _6473;
    assign _268 = _6485;
    always @(posedge _386) begin
        if (_384)
            _6473 <= _1580;
        else
            _6473 <= _268;
    end
    assign _6646 = { _6473,
                     _6458,
                     _6443,
                     _6428 };
    assign _6639 = g_crc[30:0];
    assign _6641 = { _6639,
                     _1345 };
    assign _6632 = g_crc[31:31];
    assign _6633 = _4068 ^ _6632;
    assign _6635 = _6633 ? _6612 : _1547;
    assign _6629 = g_crc[30:0];
    assign _6631 = { _6629,
                     _1345 };
    assign _6636 = _6631 ^ _6635;
    assign _6493 = _332[0:0];
    assign _6494 = ~ _6493;
    assign _6489 = _1628[4:0];
    assign _6491 = _6489 == _3162;
    assign _6486 = _1628[5:5];
    assign _6488 = _6486 == _1345;
    assign _6492 = _6488 & _6491;
    assign _6495 = _6492 & _6494;
    assign _6496 = _6495 ? _1558 : _5916;
    assign _6497 = _4244 ? _6496 : _5916;
    assign _269 = _6497;
    always @(posedge _386) begin
        if (_384)
            _5916 <= _1580;
        else
            _5916 <= _269;
    end
    assign _5917 = _5916[5:0];
    assign _6625 = g_cnt[5:0];
    assign _6626 = _6625 < _5917;
    assign _6627 = ~ _6626;
    assign _6620 = g_cnt[15:6];
    assign _6622 = _6620 == _1357;
    assign _6623 = ~ _6622;
    assign _6505 = _332[0:0];
    assign _6506 = ~ _6505;
    assign _6501 = _1628[4:0];
    assign _6503 = _6501 == _3072;
    assign _6498 = _1628[5:5];
    assign _6500 = _6498 == _1345;
    assign _6504 = _6500 & _6503;
    assign _6507 = _6504 & _6506;
    assign _6508 = _6507 ? _1558 : _2324;
    assign _6509 = _4244 ? _6508 : _2324;
    assign _270 = _6509;
    always @(posedge _386) begin
        if (_384)
            _2324 <= _1580;
        else
            _2324 <= _270;
    end
    assign _5112 = _2324[6:6];
    assign _6619 = ~ _5112;
    assign _6624 = _6619 | _6623;
    assign _6628 = _6624 | _6627;
    assign _6637 = _6628 ? _6636 : _6618;
    assign _6638 = _2316 ? _6637 : _6618;
    assign _6520 = _332[0:0];
    assign _6521 = ~ _6520;
    assign _6516 = _1628[4:0];
    assign _6518 = _6516 == _3066;
    assign _6513 = _1628[5:5];
    assign _6515 = _6513 == _1345;
    assign _6519 = _6515 & _6518;
    assign _6522 = _6519 & _6521;
    assign _6523 = _6522 ? _1558 : _6512;
    assign _6524 = _4244 ? _6523 : _6512;
    assign _271 = _6524;
    always @(posedge _386) begin
        if (_384)
            _6512 <= _1580;
        else
            _6512 <= _271;
    end
    assign _6539 = _6512[5:0];
    assign _6534 = g_left - _5085;
    assign _6535 = _5201 ? _6534 : _6532;
    assign _6536 = _2294 ? _6535 : _6532;
    assign _6537 = _4077 ? _6532 : _6536;
    assign _6528 = g_left - _5085;
    assign _6529 = g_data_left ? g_left : _6528;
    assign _6530 = _2293 ? g_left : _6529;
    assign _6531 = _2369 ? _6530 : g_left;
    assign _6532 = _2361 ? _6531 : g_left;
    assign _6538 = _2280 ? _6537 : _6532;
    assign _6540 = _6526 ? _6539 : _6538;
    assign _6542 = _4029 ? _7960 : _6540;
    assign _272 = _6542;
    always @(posedge _386) begin
        if (_384)
            g_left <= _7960;
        else
            g_left <= _272;
    end
    assign _2367 = g_left == _7960;
    assign _2368 = ~ _2367;
    assign _5199 = ~ g_data_left;
    assign _5198 = _2280 & _2294;
    assign _5200 = _5198 & _5199;
    assign _5201 = _5200 & _2368;
    assign _6642 = _5201 ? _6641 : _6638;
    assign _2294 = ~ _2293;
    assign _6643 = _2294 ? _6642 : _6618;
    assign _6644 = _4077 ? _6618 : _6643;
    assign _6553 = _332[0:0];
    assign _6554 = ~ _6553;
    assign _6549 = _1628[4:0];
    assign _6551 = _6549 == _3078;
    assign _6546 = _1628[5:5];
    assign _6548 = _6546 == _1345;
    assign _6552 = _6548 & _6551;
    assign _6555 = _6552 & _6554;
    assign _6556 = _6555 ? _1558 : _6545;
    assign _6557 = _4244 ? _6556 : _6545;
    assign _273 = _6557;
    always @(posedge _386) begin
        if (_384)
            _6545 <= _1580;
        else
            _6545 <= _273;
    end
    assign _6568 = _332[0:0];
    assign _6569 = ~ _6568;
    assign _6564 = _1628[4:0];
    assign _6566 = _6564 == _3084;
    assign _6561 = _1628[5:5];
    assign _6563 = _6561 == _1345;
    assign _6567 = _6563 & _6566;
    assign _6570 = _6567 & _6569;
    assign _6571 = _6570 ? _1558 : _6560;
    assign _6572 = _4244 ? _6571 : _6560;
    assign _274 = _6572;
    always @(posedge _386) begin
        if (_384)
            _6560 <= _1580;
        else
            _6560 <= _274;
    end
    assign _6583 = _332[0:0];
    assign _6584 = ~ _6583;
    assign _6579 = _1628[4:0];
    assign _6581 = _6579 == _3090;
    assign _6576 = _1628[5:5];
    assign _6578 = _6576 == _1345;
    assign _6582 = _6578 & _6581;
    assign _6585 = _6582 & _6584;
    assign _6586 = _6585 ? _1558 : _6575;
    assign _6587 = _4244 ? _6586 : _6575;
    assign _275 = _6587;
    always @(posedge _386) begin
        if (_384)
            _6575 <= _1580;
        else
            _6575 <= _275;
    end
    assign _6598 = _332[0:0];
    assign _6599 = ~ _6598;
    assign _6594 = _1628[4:0];
    assign _6596 = _6594 == _3096;
    assign _6591 = _1628[5:5];
    assign _6593 = _6591 == _1345;
    assign _6597 = _6593 & _6596;
    assign _6600 = _6597 & _6599;
    assign _6601 = _6600 ? _1558 : _6590;
    assign _6602 = _4244 ? _6601 : _6590;
    assign _276 = _6602;
    always @(posedge _386) begin
        if (_384)
            _6590 <= _1580;
        else
            _6590 <= _276;
    end
    assign _6612 = { _6590,
                     _6575,
                     _6560,
                     _6545 };
    assign _6609 = g_crc[31:31];
    assign _6610 = _5755 ^ _6609;
    assign _6613 = _6610 ? _6612 : _1547;
    assign _6606 = g_crc[30:0];
    assign _6608 = { _6606,
                     _1345 };
    assign _6614 = _6608 ^ _6613;
    assign _6603 = g_crc[30:0];
    assign _6605 = { _6603,
                     _1345 };
    assign _6615 = g_data_left ? _6614 : _6605;
    assign _6616 = _2293 ? g_crc : _6615;
    assign _6617 = _2369 ? _6616 : g_crc;
    assign _6618 = _2361 ? _6617 : g_crc;
    assign _6645 = _2280 ? _6644 : _6618;
    assign _6647 = _4029 ? _6646 : _6645;
    assign _6649 = _3786 ? _1547 : _6647;
    assign _277 = _6649;
    always @(posedge _386) begin
        if (_384)
            g_crc <= _1547;
        else
            g_crc <= _277;
    end
    assign _5205 = g_crc[31:31];
    assign _5207 = _5205 ^ _5206;
    assign _5754 = g_data_left ? _5753 : _5207;
    assign _5755 = _2293 ? _4074 : _5754;
    assign _6650 = _2369 ? _5755 : g_last;
    assign _6651 = _2361 ? _6650 : g_last;
    assign _6653 = _2280 ? _6652 : _6651;
    assign _6655 = _4029 ? _4001 : _6653;
    assign _278 = _6655;
    always @(posedge _386) begin
        if (_384)
            g_last <= vdd;
        else
            g_last <= _278;
    end
    assign _4073 = ~ g_last;
    assign _4070 = _2284 == _1571;
    assign _4074 = _4070 ? _4073 : gnd;
    assign _6657 = _2118 == _1571;
    assign _6658 = _6657 ? _2108 : g_prev;
    assign _6659 = _2280 ? _6658 : g_prev;
    assign _6661 = _4029 ? _4001 : _6659;
    assign _279 = _6661;
    always @(posedge _386) begin
        if (_384)
            g_prev <= vdd;
        else
            g_prev <= _279;
    end
    assign _4067 = _2108 == g_prev;
    assign _6662 = _2207 ? _2108 : _4063;
    assign _6663 = _2280 ? _4063 : _6662;
    assign _280 = _6663;
    always @(posedge _386) begin
        if (_384)
            _4063 <= _1345;
        else
            _4063 <= _280;
    end
    assign _4059 = ~ _2207;
    assign _6665 = _2207 ? _4001 : _4057;
    assign _6667 = _2280 ? _1345 : _6665;
    assign _6669 = _4029 ? _1345 : _6667;
    assign _281 = _6669;
    always @(posedge _386) begin
        if (_384)
            _4057 <= _1345;
        else
            _4057 <= _281;
    end
    assign _4053 = ~ _2092;
    assign _4054 = _2120 & _4053;
    assign _4058 = _4054 & _4057;
    assign _4060 = _4058 & _4059;
    assign _4064 = _4060 ? _4063 : _2108;
    assign _4052 = _2118 == _1571;
    assign _4068 = _4052 ? _4067 : _4064;
    assign _4075 = _4068 == _4074;
    assign _4076 = ~ _4075;
    assign _4077 = _2293 & _4076;
    assign _6680 = _4077 ? _6675 : _6679;
    assign _6671 = g_cnt + _7540;
    assign _6672 = g_data_left ? _6671 : g_cnt;
    assign _6673 = _2293 ? g_cnt : _6672;
    assign _6674 = _2369 ? _6673 : g_cnt;
    assign _6675 = _2361 ? _6674 : g_cnt;
    assign _6681 = _2280 ? _6680 : _6675;
    assign _6683 = _4029 ? _1471 : _6681;
    assign _282 = _6683;
    always @(posedge _386) begin
        if (_384)
            g_cnt <= _1471;
        else
            g_cnt <= _282;
    end
    assign g_data_left = g_cnt < _2314;
    assign _2362 = _2293 | g_data_left;
    assign _2369 = _2362 | _2368;
    assign _6700 = _2369 ? _6699 : g_run;
    assign _6701 = _2361 ? _6700 : g_run;
    assign _6719 = _2280 ? _6718 : _6701;
    assign _6721 = _4029 ? _1353 : _6719;
    assign _283 = _6721;
    always @(posedge _386) begin
        if (_384)
            g_run <= _1353;
        else
            g_run <= _283;
    end
    assign _2292 = g_run == _2291;
    assign _6729 = _332[0:0];
    assign _6730 = ~ _6729;
    assign _6725 = _1628[4:0];
    assign _6727 = _6725 == _3060;
    assign _6722 = _1628[5:5];
    assign _6724 = _6722 == _1345;
    assign _6728 = _6724 & _6727;
    assign _6731 = _6728 & _6730;
    assign _6732 = _6731 ? _1558 : _2283;
    assign _6733 = _4244 ? _6732 : _2283;
    assign _284 = _6733;
    always @(posedge _386) begin
        if (_384)
            _2283 <= _1580;
        else
            _2283 <= _284;
    end
    assign _2284 = _2283[1:0];
    assign _2286 = _2284 == _2875;
    assign _2287 = ~ _2286;
    assign _2293 = _2287 & _2292;
    assign _3964 = ~ _2293;
    assign _3965 = _3964 & g_data_left;
    assign _3968 = _3965 & _3967;
    assign _2276 = ~ _2270;
    assign _2277 = _2273 & _2276;
    always @(posedge _386) begin
        if (_384)
            _2273 <= _1345;
        else
            _2273 <= _2270;
    end
    assign _2274 = ~ _2273;
    assign _2266 = _413[7:7];
    assign _2265 = _413[6:6];
    assign _2264 = _413[5:5];
    assign _2263 = _413[4:4];
    assign _2262 = _413[3:3];
    assign _2261 = _413[2:2];
    assign _2260 = _413[1:1];
    assign _2259 = _413[0:0];
    assign _2258 = _2095[2:0];
    always @* begin
        case (_2258)
        0:
            _2267 = _2259;
        1:
            _2267 = _2260;
        2:
            _2267 = _2261;
        3:
            _2267 = _2262;
        4:
            _2267 = _2263;
        5:
            _2267 = _2264;
        6:
            _2267 = _2265;
        default:
            _2267 = _2266;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _2270 <= _1345;
        else
            _2270 <= _2267;
    end
    assign _2275 = _2270 & _2274;
    assign _2257 = _2089[2:2];
    assign _2278 = _2257 ? _2277 : _2275;
    assign _2357 = g_ph == _1471;
    assign _2232 = _2207 & _2231;
    assign _2233 = _2232 & g_hoff;
    assign _2354 = ~ _2233;
    assign _2353 = ~ _2227;
    assign _2355 = _2353 & _2354;
    assign _2358 = _2355 & _2357;
    assign _2359 = _2123 ? vdd : _2358;
    assign _2360 = _2092 ? _2278 : _2359;
    assign _2351 = ~ _2090;
    assign _2350 = _2086 | _2349;
    assign _2352 = _2350 & _2351;
    assign _2361 = _2352 & _2360;
    assign _3969 = _2361 & _3968;
    assign _3975 = _3969 & _3974;
    assign _6734 = ~ _2090;
    assign _6735 = _2345 & _6734;
    assign _6736 = _6735 & _3975;
    assign _6740 = _6736 ? _1345 : _6738;
    assign _5500 = _330 == _3724;
    assign _6742 = _5500 ? _1345 : _6740;
    assign _5496 = _330 == _3742;
    assign _5494 = _330 == _3730;
    assign _5497 = _5494 | _5496;
    assign _5498 = _5497 | _2657;
    assign _6744 = _5498 ? _1345 : _6742;
    assign _285 = _6744;
    always @(posedge _386) begin
        if (_384)
            _2538 <= _1345;
        else
            _2538 <= _285;
    end
    assign _6746 = _2538 | _6745;
    assign _286 = _6746;
    assign _2346 = ~ _2090;
    assign _2347 = _2345 & _2346;
    assign _2348 = _2117 & _2347;
    assign _2349 = _2348 & _286;
    assign _5798 = _2117 & _2115;
    assign _5797 = _2086 | _810;
    assign _5799 = _5797 | _5798;
    assign _5800 = _5799 | _2349;
    assign _5802 = _5800 & _5801;
    assign _6757 = _5802 ? _6756 : g_ph;
    assign _6759 = _4029 ? _1471 : _6757;
    assign _287 = _6759;
    always @(posedge _386) begin
        if (_384)
            g_ph <= _1471;
        else
            g_ph <= _287;
    end
    assign _2228 = g_ph < _2213;
    assign _2158 = _1756[7:7];
    assign _2157 = _1756[6:6];
    assign _2156 = _1756[5:5];
    assign _2155 = _1756[4:4];
    assign _2154 = _1756[3:3];
    assign _2153 = _1756[2:2];
    assign _2152 = _1756[1:1];
    assign _2151 = _1756[0:0];
    always @* begin
        case (_2096)
        0:
            _2159 = _2151;
        1:
            _2159 = _2152;
        2:
            _2159 = _2153;
        3:
            _2159 = _2154;
        4:
            _2159 = _2155;
        5:
            _2159 = _2156;
        6:
            _2159 = _2157;
        default:
            _2159 = _2158;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _2162 <= _1345;
        else
            _2162 <= _2159;
    end
    assign _2163 = _2162 == _2108;
    assign _2182 = ~ g_hoff;
    assign _2183 = _2182 & _2163;
    assign _2231 = _2183 ? _2230 : _2228;
    assign _2222 = _2187[17:0];
    assign _2220 = _2187[18:18];
    assign _2221 = ~ _2220;
    assign _2223 = { _2221,
                     _2222 };
    assign _2218 = _2215[17:0];
    assign _2209 = _2134[15:1];
    assign _2210 = { _1345,
                     _2209 };
    always @(posedge _386) begin
        if (_384)
            _2213 <= _1471;
        else
            _2213 <= _2210;
    end
    assign _2215 = { gnd,
                     _2213,
                     _1571 };
    assign _2216 = _2215[18:18];
    assign _2217 = ~ _2216;
    assign _2219 = { _2217,
                     _2218 };
    assign _2224 = _2219 < _2223;
    assign _6760 = _2224 | _2231;
    assign _6761 = _2207 & _6760;
    assign _6766 = _6761 ? _6765 : _6764;
    assign _6768 = _4029 ? _1345 : _6766;
    assign _288 = _6768;
    always @(posedge _386) begin
        if (_384)
            g_hoff <= _1345;
        else
            g_hoff <= _288;
    end
    assign _2165 = g_hoff & _2164;
    assign _2181 = _2165 ? _2180 : _2179;
    assign _2187 = { _2181,
                     _2186,
                     vdd };
    assign _2188 = _2187[18:18];
    assign _2189 = ~ _2188;
    assign _2191 = { _2189,
                     _2190 };
    assign _2146 = _2143[17:0];
    assign _2139 = { _1353,
                     _2134 };
    assign _6776 = _332[0:0];
    assign _6777 = ~ _6776;
    assign _6772 = _1628[4:0];
    assign _6774 = _6772 == _3030;
    assign _6769 = _1628[5:5];
    assign _6771 = _6769 == _1345;
    assign _6775 = _6771 & _6774;
    assign _6778 = _6775 & _6777;
    assign _6779 = _6778 ? _1558 : _2133;
    assign _6780 = _4244 ? _6779 : _2133;
    assign _289 = _6780;
    always @(posedge _386) begin
        if (_384)
            _2133 <= _1580;
        else
            _2133 <= _289;
    end
    assign _6788 = _332[0:0];
    assign _6789 = ~ _6788;
    assign _6784 = _1628[4:0];
    assign _6786 = _6784 == _3036;
    assign _6781 = _1628[5:5];
    assign _6783 = _6781 == _1345;
    assign _6787 = _6783 & _6786;
    assign _6790 = _6787 & _6789;
    assign _6791 = _6790 ? _1558 : _2130;
    assign _6792 = _4244 ? _6791 : _2130;
    assign _290 = _6792;
    always @(posedge _386) begin
        if (_384)
            _2130 <= _1580;
        else
            _2130 <= _290;
    end
    assign _2134 = { _2130,
                     _2133 };
    assign _2135 = _2134[15:1];
    assign _2137 = { _2875,
                     _2135,
                     _2875 };
    assign _2140 = _2137 - _2139;
    always @(posedge _386) begin
        if (_384)
            _2143 <= _1805;
        else
            _2143 <= _2140;
    end
    assign _2144 = _2143[18:18];
    assign _2145 = ~ _2144;
    assign _2147 = { _2145,
                     _2146 };
    assign _2192 = _2147 < _2191;
    assign _2206 = _2192 & _2205;
    assign _810 = g_mode == _1630;
    assign _2125 = _2086 | _810;
    assign _2124 = _2115 & _2120;
    assign _2126 = _2124 & _2125;
    assign _2207 = _2126 & _2206;
    assign _2225 = _2207 & _2224;
    assign _2227 = _2225 & _2226;
    assign _2253 = _2227 ? _2252 : _2251;
    assign _2120 = _2118 == _1572;
    assign _2121 = ~ _2120;
    assign _2117 = g_mode == _1571;
    assign _2122 = _2117 | _2121;
    assign _2114 = ~ _2092;
    always @(posedge _386) begin
        if (_384)
            _2111 <= _1345;
        else
            _2111 <= _2108;
    end
    assign _2104 = _413[7:7];
    assign _2103 = _413[6:6];
    assign _2102 = _413[5:5];
    assign _2101 = _413[4:4];
    assign _2100 = _413[3:3];
    assign _2099 = _413[2:2];
    assign _2098 = _413[1:1];
    assign _2097 = _413[0:0];
    assign _6800 = _332[0:0];
    assign _6801 = ~ _6800;
    assign _6796 = _1628[4:0];
    assign _6798 = _6796 == _3054;
    assign _6793 = _1628[5:5];
    assign _6795 = _6793 == _1345;
    assign _6799 = _6795 & _6798;
    assign _6802 = _6799 & _6801;
    assign _6803 = _6802 ? _1558 : _2095;
    assign _6804 = _4244 ? _6803 : _2095;
    assign _291 = _6804;
    always @(posedge _386) begin
        if (_384)
            _2095 <= _1580;
        else
            _2095 <= _291;
    end
    assign _2096 = _2095[5:3];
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
    always @(posedge _386) begin
        if (_384)
            _2108 <= _1345;
        else
            _2108 <= _2105;
    end
    assign _2112 = _2108 ^ _2111;
    assign _2113 = _2090 & _2112;
    assign _2115 = _2113 & _2114;
    assign _2123 = _2115 & _2122;
    assign _2256 = _2123 ? _2255 : _2253;
    assign _2279 = _2092 ? _2278 : _2256;
    assign _2118 = _2089[4:3];
    assign _4037 = _2118 == _1572;
    assign _4038 = ~ _4037;
    assign _2092 = _2089[1:1];
    assign _4034 = ~ _2092;
    assign _4032 = _2089[6:6];
    assign _6812 = _332[0:0];
    assign _6813 = ~ _6812;
    assign _6808 = _1628[4:0];
    assign _6810 = _6808 == _3048;
    assign _6805 = _1628[5:5];
    assign _6807 = _6805 == _1345;
    assign _6811 = _6807 & _6810;
    assign _6814 = _6811 & _6813;
    assign _6815 = _6814 ? _1558 : _2089;
    assign _6816 = _4244 ? _6815 : _2089;
    assign _292 = _6816;
    always @(posedge _386) begin
        if (_384)
            _2089 <= _1580;
        else
            _2089 <= _292;
    end
    assign _2090 = _2089[0:0];
    assign _4030 = ~ _2090;
    assign _4031 = _2086 & _4030;
    assign _4033 = _4031 & _4032;
    assign _4035 = _4033 & _4034;
    assign _4039 = _4035 & _4038;
    assign _4040 = _4039 & _2279;
    assign _4043 = _4040 & _4042;
    assign _6826 = _4043 ? _2875 : _6824;
    assign _6878 = _2280 ? _6877 : _6826;
    assign _2340 = _330 == _3730;
    assign _6880 = _2340 ? _2875 : _6878;
    assign _6526 = _330 == _3736;
    assign _6887 = _6526 ? _6886 : _6880;
    assign _4029 = _330 == _3724;
    assign _6894 = _4029 ? _6893 : _6887;
    assign _3785 = _330 == _3742;
    assign _3786 = _3785 | _2657;
    assign _6896 = _3786 ? _2875 : _6894;
    assign _293 = _6896;
    always @(posedge _386) begin
        if (_384)
            g_mode <= _2875;
        else
            g_mode <= _293;
    end
    assign _2086 = g_mode == _1572;
    assign _2091 = _2086 & _2090;
    assign _2280 = _2091 & _2279;
    assign _2295 = _2280 & _2294;
    assign _2316 = _2295 & g_data_left;
    assign _2329 = _2316 & _2328;
    assign g_rx_push_0 = _2329 & _2334;
    always @(posedge _386) begin
        if (_384)
            g_push_r_0 <= _1345;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2387 = g_push_r_0 | _2386;
    assign _3778 = _2387 & _3777;
    assign _5302 = _3778 | _3821;
    assign _6898 = _3923 == _2512;
    assign _6899 = _6898 ? _1558 : _1491;
    assign _6900 = _3921 ? _6899 : _1491;
    assign _294 = _6900;
    always @(posedge _386) begin
        if (_384)
            _1491 <= _1580;
        else
            _1491 <= _294;
    end
    assign _3779 = _1491[3:3];
    assign _5303 = _3779 & _5302;
    assign _295 = _5303;
    assign _4556 = _295 | _4555;
    assign _4558 = _4556 & _4557;
    assign _6901 = _4558 ^ _6393;
    assign _6907 = _6901 ? _6906 : _296;
    always @(posedge _386) begin
        if (_384)
            _6910 <= _7960;
        else
            _6910 <= _6907;
    end
    assign _296 = _6910;
    assign f_tx_empty = _296 == _7960;
    assign _3986 = ~ _1693;
    assign _3987 = _1951 & _3986;
    assign _3989 = _3987 ? _3988 : f_tx_empty;
    assign _5513 = _3989 ? _1578 : _5511;
    assign _6917 = g_byte_0[7:1];
    assign _6918 = { _4125,
                     _6917 };
    assign _6915 = g_byte_0[6:0];
    assign _6916 = { _6915,
                     _4125 };
    assign _6919 = _5508 ? _6918 : _6916;
    assign _6920 = _1935 ? _6919 : _6914;
    assign _6921 = _1922 ? _6920 : _6914;
    assign _6922 = _1900 ? _6921 : _6914;
    assign _6923 = _4134 ? _6914 : _6922;
    assign _6911 = g_data_left_0 ? _5514 : g_byte_0;
    assign _6912 = _1899 ? g_byte_0 : _6911;
    assign _6913 = _1975 ? _6912 : g_byte_0;
    assign _6914 = _1967 ? _6913 : g_byte_0;
    assign _6924 = _1886 ? _6923 : _6914;
    assign _297 = _6924;
    always @(posedge _386) begin
        if (_384)
            g_byte_0 <= _1580;
        else
            g_byte_0 <= _297;
    end
    assign _5514 = _3984 ? _5513 : g_byte_0;
    assign _5515 = _5514[0:0];
    assign _5523 = { _5515,
                     _5516,
                     _5517,
                     _5518,
                     _5519,
                     _5520,
                     _5521,
                     _5522 };
    assign _5508 = _1692[5:5];
    assign _5524 = _5508 ? _5514 : _5523;
    assign _5525 = _5524[0:0];
    assign _6932 = g_bitpos_0 + _3724;
    assign _1931 = _1930[5:0];
    assign _1927 = g_cnt_0[5:0];
    assign _1932 = _1927 < _1931;
    assign _1933 = ~ _1932;
    assign _1923 = g_cnt_0[15:6];
    assign _1925 = _1923 == _1357;
    assign _1926 = ~ _1925;
    assign _1934 = _1926 | _1933;
    assign _1935 = _1922 & _1934;
    assign _6933 = _1935 ? _6932 : _6930;
    assign _6934 = _1922 ? _6933 : _6930;
    assign _6935 = _1900 ? _6934 : _6930;
    assign _6936 = _4134 ? _6930 : _6935;
    assign _6926 = g_bitpos_0 + _3724;
    assign _6927 = g_data_left_0 ? _6926 : g_bitpos_0;
    assign _6928 = _1899 ? g_bitpos_0 : _6927;
    assign _6929 = _1975 ? _6928 : g_bitpos_0;
    assign _6930 = _1967 ? _6929 : g_bitpos_0;
    assign _6937 = _1886 ? _6936 : _6930;
    assign _6939 = _4086 ? _1353 : _6937;
    assign _298 = _6939;
    always @(posedge _386) begin
        if (_384)
            g_bitpos_0 <= _1353;
        else
            g_bitpos_0 <= _298;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5533 = _5525;
        1:
            _5533 = _5526;
        2:
            _5533 = _5527;
        3:
            _5533 = _5528;
        4:
            _5533 = _5529;
        5:
            _5533 = _5530;
        6:
            _5533 = _5531;
        default:
            _5533 = _5532;
        endcase
    end
    assign _5066 = _1692[7:7];
    assign _6950 = _332[1:1];
    assign _6951 = ~ _6950;
    assign _6946 = _1628[4:0];
    assign _6948 = _6946 == _3102;
    assign _6943 = _1628[5:5];
    assign _6945 = _6943 == _4001;
    assign _6949 = _6945 & _6948;
    assign _6952 = _6949 & _6951;
    assign _6953 = _6952 ? _1558 : _6942;
    assign _6954 = _4244 ? _6953 : _6942;
    assign _299 = _6954;
    always @(posedge _386) begin
        if (_384)
            _6942 <= _1580;
        else
            _6942 <= _299;
    end
    assign _6965 = _332[1:1];
    assign _6966 = ~ _6965;
    assign _6961 = _1628[4:0];
    assign _6963 = _6961 == _3108;
    assign _6958 = _1628[5:5];
    assign _6960 = _6958 == _4001;
    assign _6964 = _6960 & _6963;
    assign _6967 = _6964 & _6966;
    assign _6968 = _6967 ? _1558 : _6957;
    assign _6969 = _4244 ? _6968 : _6957;
    assign _300 = _6969;
    always @(posedge _386) begin
        if (_384)
            _6957 <= _1580;
        else
            _6957 <= _300;
    end
    assign _6980 = _332[1:1];
    assign _6981 = ~ _6980;
    assign _6976 = _1628[4:0];
    assign _6978 = _6976 == _3114;
    assign _6973 = _1628[5:5];
    assign _6975 = _6973 == _4001;
    assign _6979 = _6975 & _6978;
    assign _6982 = _6979 & _6981;
    assign _6983 = _6982 ? _1558 : _6972;
    assign _6984 = _4244 ? _6983 : _6972;
    assign _301 = _6984;
    always @(posedge _386) begin
        if (_384)
            _6972 <= _1580;
        else
            _6972 <= _301;
    end
    assign _6995 = _332[1:1];
    assign _6996 = ~ _6995;
    assign _6991 = _1628[4:0];
    assign _6993 = _6991 == _3120;
    assign _6988 = _1628[5:5];
    assign _6990 = _6988 == _4001;
    assign _6994 = _6990 & _6993;
    assign _6997 = _6994 & _6996;
    assign _6998 = _6997 ? _1558 : _6987;
    assign _6999 = _4244 ? _6998 : _6987;
    assign _302 = _6999;
    always @(posedge _386) begin
        if (_384)
            _6987 <= _1580;
        else
            _6987 <= _302;
    end
    assign _7160 = { _6987,
                     _6972,
                     _6957,
                     _6942 };
    assign _7153 = g_crc_0[30:0];
    assign _7155 = { _7153,
                     _1345 };
    assign _7146 = g_crc_0[31:31];
    assign _7147 = _4125 ^ _7146;
    assign _7149 = _7147 ? _7126 : _1547;
    assign _7143 = g_crc_0[30:0];
    assign _7145 = { _7143,
                     _1345 };
    assign _7150 = _7145 ^ _7149;
    assign _7007 = _332[1:1];
    assign _7008 = ~ _7007;
    assign _7003 = _1628[4:0];
    assign _7005 = _7003 == _3162;
    assign _7000 = _1628[5:5];
    assign _7002 = _7000 == _4001;
    assign _7006 = _7002 & _7005;
    assign _7009 = _7006 & _7008;
    assign _7010 = _7009 ? _1558 : _5696;
    assign _7011 = _4244 ? _7010 : _5696;
    assign _303 = _7011;
    always @(posedge _386) begin
        if (_384)
            _5696 <= _1580;
        else
            _5696 <= _303;
    end
    assign _5697 = _5696[5:0];
    assign _7139 = g_cnt_0[5:0];
    assign _7140 = _7139 < _5697;
    assign _7141 = ~ _7140;
    assign _7134 = g_cnt_0[15:6];
    assign _7136 = _7134 == _1357;
    assign _7137 = ~ _7136;
    assign _7019 = _332[1:1];
    assign _7020 = ~ _7019;
    assign _7015 = _1628[4:0];
    assign _7017 = _7015 == _3072;
    assign _7012 = _1628[5:5];
    assign _7014 = _7012 == _4001;
    assign _7018 = _7014 & _7017;
    assign _7021 = _7018 & _7020;
    assign _7022 = _7021 ? _1558 : _1930;
    assign _7023 = _4244 ? _7022 : _1930;
    assign _304 = _7023;
    always @(posedge _386) begin
        if (_384)
            _1930 <= _1580;
        else
            _1930 <= _304;
    end
    assign _4966 = _1930[6:6];
    assign _7133 = ~ _4966;
    assign _7138 = _7133 | _7137;
    assign _7142 = _7138 | _7141;
    assign _7151 = _7142 ? _7150 : _7132;
    assign _1901 = _1886 & _1900;
    assign _1922 = _1901 & g_data_left_0;
    assign _7152 = _1922 ? _7151 : _7132;
    assign _7034 = _332[1:1];
    assign _7035 = ~ _7034;
    assign _7030 = _1628[4:0];
    assign _7032 = _7030 == _3066;
    assign _7027 = _1628[5:5];
    assign _7029 = _7027 == _4001;
    assign _7033 = _7029 & _7032;
    assign _7036 = _7033 & _7035;
    assign _7037 = _7036 ? _1558 : _7026;
    assign _7038 = _4244 ? _7037 : _7026;
    assign _305 = _7038;
    always @(posedge _386) begin
        if (_384)
            _7026 <= _1580;
        else
            _7026 <= _305;
    end
    assign _7053 = _7026[5:0];
    assign _7048 = g_left_0 - _5085;
    assign _7049 = _5061 ? _7048 : _7046;
    assign _7050 = _1900 ? _7049 : _7046;
    assign _7051 = _4134 ? _7046 : _7050;
    assign _7042 = g_left_0 - _5085;
    assign _7043 = g_data_left_0 ? g_left_0 : _7042;
    assign _7044 = _1899 ? g_left_0 : _7043;
    assign _7045 = _1975 ? _7044 : g_left_0;
    assign _7046 = _1967 ? _7045 : g_left_0;
    assign _7052 = _1886 ? _7051 : _7046;
    assign _7054 = _7040 ? _7053 : _7052;
    assign _7056 = _4086 ? _7960 : _7054;
    assign _306 = _7056;
    always @(posedge _386) begin
        if (_384)
            g_left_0 <= _7960;
        else
            g_left_0 <= _306;
    end
    assign _1973 = g_left_0 == _7960;
    assign _1974 = ~ _1973;
    assign _5059 = ~ g_data_left_0;
    assign _5058 = _1886 & _1900;
    assign _5060 = _5058 & _5059;
    assign _5061 = _5060 & _1974;
    assign _7156 = _5061 ? _7155 : _7152;
    assign _1900 = ~ _1899;
    assign _7157 = _1900 ? _7156 : _7132;
    assign _7158 = _4134 ? _7132 : _7157;
    assign _7067 = _332[1:1];
    assign _7068 = ~ _7067;
    assign _7063 = _1628[4:0];
    assign _7065 = _7063 == _3078;
    assign _7060 = _1628[5:5];
    assign _7062 = _7060 == _4001;
    assign _7066 = _7062 & _7065;
    assign _7069 = _7066 & _7068;
    assign _7070 = _7069 ? _1558 : _7059;
    assign _7071 = _4244 ? _7070 : _7059;
    assign _307 = _7071;
    always @(posedge _386) begin
        if (_384)
            _7059 <= _1580;
        else
            _7059 <= _307;
    end
    assign _7082 = _332[1:1];
    assign _7083 = ~ _7082;
    assign _7078 = _1628[4:0];
    assign _7080 = _7078 == _3084;
    assign _7075 = _1628[5:5];
    assign _7077 = _7075 == _4001;
    assign _7081 = _7077 & _7080;
    assign _7084 = _7081 & _7083;
    assign _7085 = _7084 ? _1558 : _7074;
    assign _7086 = _4244 ? _7085 : _7074;
    assign _308 = _7086;
    always @(posedge _386) begin
        if (_384)
            _7074 <= _1580;
        else
            _7074 <= _308;
    end
    assign _7097 = _332[1:1];
    assign _7098 = ~ _7097;
    assign _7093 = _1628[4:0];
    assign _7095 = _7093 == _3090;
    assign _7090 = _1628[5:5];
    assign _7092 = _7090 == _4001;
    assign _7096 = _7092 & _7095;
    assign _7099 = _7096 & _7098;
    assign _7100 = _7099 ? _1558 : _7089;
    assign _7101 = _4244 ? _7100 : _7089;
    assign _309 = _7101;
    always @(posedge _386) begin
        if (_384)
            _7089 <= _1580;
        else
            _7089 <= _309;
    end
    assign _7112 = _332[1:1];
    assign _7113 = ~ _7112;
    assign _7108 = _1628[4:0];
    assign _7110 = _7108 == _3096;
    assign _7105 = _1628[5:5];
    assign _7107 = _7105 == _4001;
    assign _7111 = _7107 & _7110;
    assign _7114 = _7111 & _7113;
    assign _7115 = _7114 ? _1558 : _7104;
    assign _7116 = _4244 ? _7115 : _7104;
    assign _310 = _7116;
    always @(posedge _386) begin
        if (_384)
            _7104 <= _1580;
        else
            _7104 <= _310;
    end
    assign _7126 = { _7104,
                     _7089,
                     _7074,
                     _7059 };
    assign _7123 = g_crc_0[31:31];
    assign _7124 = _5535 ^ _7123;
    assign _7127 = _7124 ? _7126 : _1547;
    assign _7120 = g_crc_0[30:0];
    assign _7122 = { _7120,
                     _1345 };
    assign _7128 = _7122 ^ _7127;
    assign _7117 = g_crc_0[30:0];
    assign _7119 = { _7117,
                     _1345 };
    assign _7129 = g_data_left_0 ? _7128 : _7119;
    assign _7130 = _1899 ? g_crc_0 : _7129;
    assign _7131 = _1975 ? _7130 : g_crc_0;
    assign _7132 = _1967 ? _7131 : g_crc_0;
    assign _7159 = _1886 ? _7158 : _7132;
    assign _7161 = _4086 ? _7160 : _7159;
    assign _7163 = _3828 ? _1547 : _7161;
    assign _311 = _7163;
    always @(posedge _386) begin
        if (_384)
            g_crc_0 <= _1547;
        else
            g_crc_0 <= _311;
    end
    assign _5065 = g_crc_0[31:31];
    assign _5067 = _5065 ^ _5066;
    assign _5534 = g_data_left_0 ? _5533 : _5067;
    assign _5535 = _1899 ? _4131 : _5534;
    assign _7164 = _1975 ? _5535 : g_last_0;
    assign _7165 = _1967 ? _7164 : g_last_0;
    assign _7167 = _1886 ? _7166 : _7165;
    assign _7169 = _4086 ? _4001 : _7167;
    assign _312 = _7169;
    always @(posedge _386) begin
        if (_384)
            g_last_0 <= vdd;
        else
            g_last_0 <= _312;
    end
    assign _4130 = ~ g_last_0;
    assign _4127 = _1890 == _1571;
    assign _4131 = _4127 ? _4130 : gnd;
    assign _7171 = _1721 == _1571;
    assign _7172 = _7171 ? _1711 : g_prev_0;
    assign _7173 = _1886 ? _7172 : g_prev_0;
    assign _7175 = _4086 ? _4001 : _7173;
    assign _313 = _7175;
    always @(posedge _386) begin
        if (_384)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _313;
    end
    assign _4124 = _1711 == g_prev_0;
    assign _7176 = _1813 ? _1711 : _4120;
    assign _7177 = _1886 ? _4120 : _7176;
    assign _314 = _7177;
    always @(posedge _386) begin
        if (_384)
            _4120 <= _1345;
        else
            _4120 <= _314;
    end
    assign _4116 = ~ _1813;
    assign _7179 = _1813 ? _4001 : _4114;
    assign _7181 = _1886 ? _1345 : _7179;
    assign _7183 = _4086 ? _1345 : _7181;
    assign _315 = _7183;
    always @(posedge _386) begin
        if (_384)
            _4114 <= _1345;
        else
            _4114 <= _315;
    end
    assign _4110 = ~ _1695;
    assign _4111 = _1723 & _4110;
    assign _4115 = _4111 & _4114;
    assign _4117 = _4115 & _4116;
    assign _4121 = _4117 ? _4120 : _1711;
    assign _4109 = _1721 == _1571;
    assign _4125 = _4109 ? _4124 : _4121;
    assign _4132 = _4125 == _4131;
    assign _4133 = ~ _4132;
    assign _4134 = _1899 & _4133;
    assign _7194 = _4134 ? _7189 : _7193;
    assign _7185 = g_cnt_0 + _7540;
    assign _7186 = g_data_left_0 ? _7185 : g_cnt_0;
    assign _7187 = _1899 ? g_cnt_0 : _7186;
    assign _7188 = _1975 ? _7187 : g_cnt_0;
    assign _7189 = _1967 ? _7188 : g_cnt_0;
    assign _7195 = _1886 ? _7194 : _7189;
    assign _7197 = _4086 ? _1471 : _7195;
    assign _316 = _7197;
    always @(posedge _386) begin
        if (_384)
            g_cnt_0 <= _1471;
        else
            g_cnt_0 <= _316;
    end
    assign g_data_left_0 = g_cnt_0 < _1920;
    assign _1968 = _1899 | g_data_left_0;
    assign _1975 = _1968 | _1974;
    assign _7214 = _1975 ? _7213 : g_run_0;
    assign _7215 = _1967 ? _7214 : g_run_0;
    assign _7233 = _1886 ? _7232 : _7215;
    assign _7235 = _4086 ? _1353 : _7233;
    assign _317 = _7235;
    always @(posedge _386) begin
        if (_384)
            g_run_0 <= _1353;
        else
            g_run_0 <= _317;
    end
    assign _1898 = g_run_0 == _1897;
    assign _7243 = _332[1:1];
    assign _7244 = ~ _7243;
    assign _7239 = _1628[4:0];
    assign _7241 = _7239 == _3060;
    assign _7236 = _1628[5:5];
    assign _7238 = _7236 == _4001;
    assign _7242 = _7238 & _7241;
    assign _7245 = _7242 & _7244;
    assign _7246 = _7245 ? _1558 : _1889;
    assign _7247 = _4244 ? _7246 : _1889;
    assign _318 = _7247;
    always @(posedge _386) begin
        if (_384)
            _1889 <= _1580;
        else
            _1889 <= _318;
    end
    assign _1890 = _1889[1:0];
    assign _1892 = _1890 == _2875;
    assign _1893 = ~ _1892;
    assign _1899 = _1893 & _1898;
    assign _3980 = ~ _1899;
    assign _3981 = _3980 & g_data_left_0;
    assign _3984 = _3981 & _3983;
    assign _1882 = ~ _1876;
    assign _1883 = _1879 & _1882;
    always @(posedge _386) begin
        if (_384)
            _1879 <= _1345;
        else
            _1879 <= _1876;
    end
    assign _1880 = ~ _1879;
    assign _1872 = _413[7:7];
    assign _1871 = _413[6:6];
    assign _1870 = _413[5:5];
    assign _1869 = _413[4:4];
    assign _1868 = _413[3:3];
    assign _1867 = _413[2:2];
    assign _1866 = _413[1:1];
    assign _1865 = _413[0:0];
    assign _1864 = _1698[2:0];
    always @* begin
        case (_1864)
        0:
            _1873 = _1865;
        1:
            _1873 = _1866;
        2:
            _1873 = _1867;
        3:
            _1873 = _1868;
        4:
            _1873 = _1869;
        5:
            _1873 = _1870;
        6:
            _1873 = _1871;
        default:
            _1873 = _1872;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _1876 <= _1345;
        else
            _1876 <= _1873;
    end
    assign _1881 = _1876 & _1880;
    assign _1863 = _1692[2:2];
    assign _1884 = _1863 ? _1883 : _1881;
    assign _1963 = g_ph_0 == _1471;
    assign _1838 = _1813 & _1837;
    assign _1839 = _1838 & g_hoff_0;
    assign _1960 = ~ _1839;
    assign _1959 = ~ _1833;
    assign _1961 = _1959 & _1960;
    assign _1964 = _1961 & _1963;
    assign _1965 = _1726 ? vdd : _1964;
    assign _1966 = _1695 ? _1884 : _1965;
    assign _1957 = ~ _1693;
    assign _1956 = _1689 | _1955;
    assign _1958 = _1956 & _1957;
    assign _1967 = _1958 & _1966;
    assign _3985 = _1967 & _3984;
    assign _3991 = _3985 & _3990;
    assign _7248 = ~ _1693;
    assign _7249 = _1951 & _7248;
    assign _7250 = _7249 & _3991;
    assign _7254 = _7250 ? _1345 : _7252;
    assign _6061 = _330 == _3748;
    assign _7256 = _6061 ? _1345 : _7254;
    assign _6074 = _330 == _3742;
    assign _6072 = _330 == _3754;
    assign _6075 = _6072 | _6074;
    assign _6076 = _6075 | _2657;
    assign _7258 = _6076 ? _1345 : _7256;
    assign _319 = _7258;
    always @(posedge _386) begin
        if (_384)
            _2564 <= _1345;
        else
            _2564 <= _319;
    end
    assign _7260 = _2564 | _7259;
    assign _320 = _7260;
    assign _1952 = ~ _1693;
    assign _7268 = _332[1:1];
    assign _7269 = ~ _7268;
    assign _7264 = _1628[4:0];
    assign _7266 = _7264 == _3192;
    assign _7261 = _1628[5:5];
    assign _7263 = _7261 == _4001;
    assign _7267 = _7263 & _7266;
    assign _7270 = _7267 & _7269;
    assign _7271 = _7270 ? _1558 : _1950;
    assign _7272 = _4244 ? _7271 : _1950;
    assign _321 = _7272;
    always @(posedge _386) begin
        if (_384)
            _1950 <= _1580;
        else
            _1950 <= _321;
    end
    assign _1951 = _1950[7:7];
    assign _1953 = _1951 & _1952;
    assign _1954 = _1720 & _1953;
    assign _1955 = _1954 & _320;
    assign _5578 = _1720 & _1718;
    assign _5577 = _1689 | _824;
    assign _5579 = _5577 | _5578;
    assign _5580 = _5579 | _1955;
    assign _5582 = _5580 & _5581;
    assign _7283 = _5582 ? _7282 : g_ph_0;
    assign _7285 = _4086 ? _1471 : _7283;
    assign _322 = _7285;
    always @(posedge _386) begin
        if (_384)
            g_ph_0 <= _1471;
        else
            g_ph_0 <= _322;
    end
    assign _1834 = g_ph_0 < _1819;
    assign _1764 = _1756[7:7];
    assign _1763 = _1756[6:6];
    assign _1762 = _1756[5:5];
    assign _1761 = _1756[4:4];
    assign _1760 = _1756[3:3];
    assign _1759 = _1756[2:2];
    assign _1758 = _1756[1:1];
    assign _324 = pins_hn;
    always @(posedge _386) begin
        if (_384)
            _1756 <= _1580;
        else
            _1756 <= _324;
    end
    assign _1757 = _1756[0:0];
    always @* begin
        case (_1699)
        0:
            _1765 = _1757;
        1:
            _1765 = _1758;
        2:
            _1765 = _1759;
        3:
            _1765 = _1760;
        4:
            _1765 = _1761;
        5:
            _1765 = _1762;
        6:
            _1765 = _1763;
        default:
            _1765 = _1764;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _1768 <= _1345;
        else
            _1768 <= _1765;
    end
    assign _1769 = _1768 == _1711;
    assign _1788 = ~ g_hoff_0;
    assign _1789 = _1788 & _1769;
    assign _1837 = _1789 ? _1836 : _1834;
    assign _1828 = _1793[17:0];
    assign _1826 = _1793[18:18];
    assign _1827 = ~ _1826;
    assign _1829 = { _1827,
                     _1828 };
    assign _1824 = _1821[17:0];
    assign _1815 = _1737[15:1];
    assign _1816 = { _1345,
                     _1815 };
    always @(posedge _386) begin
        if (_384)
            _1819 <= _1471;
        else
            _1819 <= _1816;
    end
    assign _1821 = { gnd,
                     _1819,
                     _1571 };
    assign _1822 = _1821[18:18];
    assign _1823 = ~ _1822;
    assign _1825 = { _1823,
                     _1824 };
    assign _1830 = _1825 < _1829;
    assign _7286 = _1830 | _1837;
    assign _7287 = _1813 & _7286;
    assign _7292 = _7287 ? _7291 : _7290;
    assign _7294 = _4086 ? _1345 : _7292;
    assign _325 = _7294;
    always @(posedge _386) begin
        if (_384)
            g_hoff_0 <= _1345;
        else
            g_hoff_0 <= _325;
    end
    assign _1771 = g_hoff_0 & _1770;
    assign _1787 = _1771 ? _1786 : _1785;
    assign _1793 = { _1787,
                     _1792,
                     vdd };
    assign _1794 = _1793[18:18];
    assign _1795 = ~ _1794;
    assign _1797 = { _1795,
                     _1796 };
    assign _1749 = _1746[17:0];
    assign _1742 = { _1353,
                     _1737 };
    assign _7302 = _332[1:1];
    assign _7303 = ~ _7302;
    assign _7298 = _1628[4:0];
    assign _7300 = _7298 == _3030;
    assign _7295 = _1628[5:5];
    assign _7297 = _7295 == _4001;
    assign _7301 = _7297 & _7300;
    assign _7304 = _7301 & _7303;
    assign _7305 = _7304 ? _1558 : _1736;
    assign _7306 = _4244 ? _7305 : _1736;
    assign _326 = _7306;
    always @(posedge _386) begin
        if (_384)
            _1736 <= _1580;
        else
            _1736 <= _326;
    end
    assign _7314 = _332[1:1];
    assign _7315 = ~ _7314;
    assign _7310 = _1628[4:0];
    assign _7312 = _7310 == _3036;
    assign _7307 = _1628[5:5];
    assign _7309 = _7307 == _4001;
    assign _7313 = _7309 & _7312;
    assign _7316 = _7313 & _7315;
    assign _7317 = _7316 ? _1558 : _1733;
    assign _7318 = _4244 ? _7317 : _1733;
    assign _327 = _7318;
    always @(posedge _386) begin
        if (_384)
            _1733 <= _1580;
        else
            _1733 <= _327;
    end
    assign _1737 = { _1733,
                     _1736 };
    assign _1738 = _1737[15:1];
    assign _1740 = { _2875,
                     _1738,
                     _2875 };
    assign _1743 = _1740 - _1742;
    always @(posedge _386) begin
        if (_384)
            _1746 <= _1805;
        else
            _1746 <= _1743;
    end
    assign _1747 = _1746[18:18];
    assign _1748 = ~ _1747;
    assign _1750 = { _1748,
                     _1749 };
    assign _1798 = _1750 < _1797;
    assign _1812 = _1798 & _1811;
    assign _824 = g_mode_0 == _1630;
    assign _1728 = _1689 | _824;
    assign _1727 = _1718 & _1723;
    assign _1729 = _1727 & _1728;
    assign _1813 = _1729 & _1812;
    assign _1831 = _1813 & _1830;
    assign _1833 = _1831 & _1832;
    assign _1859 = _1833 ? _1858 : _1857;
    assign _1721 = _1692[4:3];
    assign _1723 = _1721 == _1572;
    assign _1724 = ~ _1723;
    assign _1725 = _1720 | _1724;
    assign _1717 = ~ _1695;
    always @(posedge _386) begin
        if (_384)
            _1714 <= _1345;
        else
            _1714 <= _1711;
    end
    assign _1707 = _413[7:7];
    assign _1706 = _413[6:6];
    assign _1705 = _413[5:5];
    assign _1704 = _413[4:4];
    assign _1703 = _413[3:3];
    assign _1702 = _413[2:2];
    assign _1701 = _413[1:1];
    assign _1700 = _413[0:0];
    assign _7326 = _332[1:1];
    assign _7327 = ~ _7326;
    assign _7322 = _1628[4:0];
    assign _7324 = _7322 == _3054;
    assign _7319 = _1628[5:5];
    assign _7321 = _7319 == _4001;
    assign _7325 = _7321 & _7324;
    assign _7328 = _7325 & _7327;
    assign _7329 = _7328 ? _1558 : _1698;
    assign _7330 = _4244 ? _7329 : _1698;
    assign _328 = _7330;
    always @(posedge _386) begin
        if (_384)
            _1698 <= _1580;
        else
            _1698 <= _328;
    end
    assign _1699 = _1698[5:3];
    always @* begin
        case (_1699)
        0:
            _1708 = _1700;
        1:
            _1708 = _1701;
        2:
            _1708 = _1702;
        3:
            _1708 = _1703;
        4:
            _1708 = _1704;
        5:
            _1708 = _1705;
        6:
            _1708 = _1706;
        default:
            _1708 = _1707;
        endcase
    end
    always @(posedge _386) begin
        if (_384)
            _1711 <= _1345;
        else
            _1711 <= _1708;
    end
    assign _1715 = _1711 ^ _1714;
    assign _1716 = _1693 & _1715;
    assign _1718 = _1716 & _1717;
    assign _1726 = _1718 & _1725;
    assign _1862 = _1726 ? _1861 : _1859;
    assign _1695 = _1692[1:1];
    assign _1885 = _1695 ? _1884 : _1862;
    assign _7338 = _332[1:1];
    assign _7339 = ~ _7338;
    assign _7334 = _1628[4:0];
    assign _7336 = _7334 == _3048;
    assign _7331 = _1628[5:5];
    assign _7333 = _7331 == _4001;
    assign _7337 = _7333 & _7336;
    assign _7340 = _7337 & _7339;
    assign _7341 = _7340 ? _1558 : _1692;
    assign _7342 = _4244 ? _7341 : _1692;
    assign _329 = _7342;
    always @(posedge _386) begin
        if (_384)
            _1692 <= _1580;
        else
            _1692 <= _329;
    end
    assign _1693 = _1692[0:0];
    assign _1689 = g_mode_0 == _1572;
    assign _1694 = _1689 & _1693;
    assign _1886 = _1694 & _1885;
    assign _7408 = _1886 ? _7407 : _7356;
    assign _1946 = _330 == _3754;
    assign _7410 = _1946 ? _2875 : _7408;
    assign _7040 = _330 == _3760;
    assign _7417 = _7040 ? _7416 : _7410;
    assign _4086 = _330 == _3748;
    assign _7424 = _4086 ? _7423 : _7417;
    assign _2712 = _921[90:88];
    assign _2711 = _915[90:88];
    assign _2710 = _909[90:88];
    assign _2709 = _409[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2709;
        1:
            f_w_tx_pin = _2710;
        2:
            f_w_tx_pin = _2711;
        default:
            f_w_tx_pin = _2712;
        endcase
    end
    assign _2705 = _921[87:87];
    assign _2704 = _915[87:87];
    assign _2703 = _909[87:87];
    assign _2702 = _409[87:87];
    always @* begin
        case (f_winner)
        0:
            _2706 = _2702;
        1:
            _2706 = _2703;
        2:
            _2706 = _2704;
        default:
            _2706 = _2705;
        endcase
    end
    assign _7343 = ~ _2706;
    assign _7344 = _1488 & _7343;
    assign _7346 = _7344 ? f_w_tx_pin : _1353;
    assign _330 = _7346;
    assign _3827 = _330 == _3742;
    assign _3828 = _3827 | _2657;
    assign _7426 = _3828 ? _2875 : _7424;
    assign _331 = _7426;
    always @(posedge _386) begin
        if (_384)
            g_mode_0 <= _2875;
        else
            g_mode_0 <= _331;
    end
    assign _1720 = g_mode_0 == _1571;
    assign _2560 = _1720 | _1689;
    assign _7427 = { _2560,
                     _2534 };
    assign _332 = _7427;
    assign _7435 = _332[0:0];
    assign _7436 = ~ _7435;
    assign _7431 = _1628[4:0];
    assign _7433 = _7431 == _3192;
    assign _7428 = _1628[5:5];
    assign _7430 = _7428 == _1345;
    assign _7434 = _7430 & _7433;
    assign _7437 = _7434 & _7436;
    assign _7438 = _7437 ? _1558 : _2344;
    assign _4243 = _1542 == _3754;
    assign _4244 = _1541 & _4243;
    assign _7439 = _4244 ? _7438 : _2344;
    assign _333 = _7439;
    always @(posedge _386) begin
        if (_384)
            _2344 <= _1580;
        else
            _2344 <= _333;
    end
    assign _2345 = _2344[7:7];
    assign _2529 = _2345 & _2528;
    assign _2533 = _2529 & _2532;
    assign _2535 = _2533 & _2534;
    assign _2540 = _2535 & _2539;
    assign _2545 = _2540 & _2544;
    assign f_pkt_tx_req0 = _2545 & _2424;
    assign _2549 = f_pkt_tx_req0 | _2548;
    assign f_pkt_g0 = _2527 & _2549;
    assign _7440 = f_pkt_g0 & _2548;
    assign _7442 = _7440 | _7441;
    assign _7444 = _7442 | _7443;
    assign _7446 = f_spec_we ? _1345 : _7444;
    assign _334 = _7446;
    always @(posedge _386) begin
        if (_384)
            _2002 <= _1345;
        else
            _2002 <= _334;
    end
    assign _2526 = ~ _2002;
    assign _7450 = f_pf_n + _3724;
    assign _7451 = _7448 ? _7450 : f_pf_n;
    assign _7453 = _4426 ? _1353 : _7451;
    assign _7454 = _5486 ? _1353 : _7453;
    assign _335 = _7454;
    always @(posedge _386) begin
        if (_384)
            f_pf_n <= _1353;
        else
            f_pf_n <= _335;
    end
    assign _2029 = f_pf_n[2:2];
    assign _2030 = ~ _2029;
    assign _2025 = f_beat_r < _3742;
    assign _2031 = _2023 ? _2030 : _2025;
    assign f_fetch_rd = f_in_fetch & _2031;
    assign _2033 = f_fetch_rd | f_sweeping;
    assign _2040 = _2033 | f_store_we;
    assign _2525 = ~ _2040;
    assign _2527 = _2525 & _2526;
    assign _2592 = _2527 & _2591;
    assign _2595 = _2592 & _2594;
    assign _2597 = _2595 & _2596;
    assign _2598 = _2597 & f_in_eval;
    assign _2599 = _2598 & _2009;
    assign _2600 = _2599 & f_pf_on;
    assign _2603 = _2600 & _2602;
    assign _7448 = _2603 | _7447;
    assign _7456 = _4426 ? _1345 : _7448;
    assign _7457 = _5486 ? _1345 : _7456;
    assign _336 = _7457;
    always @(posedge _386) begin
        if (_384)
            f_pf_infl <= _1345;
        else
            f_pf_infl <= _336;
    end
    assign _7461 = f_pf_infl & _7460;
    assign _7462 = _7461 ? _359 : f_shadow0;
    assign _337 = _7462;
    always @(posedge _386) begin
        if (_384)
            f_shadow0 <= _1646;
        else
            f_shadow0 <= _337;
    end
    assign _5381 = f_shadow0[26:24];
    assign _5380 = _507[26:24];
    assign _5382 = _2023 ? _5381 : _5380;
    assign _5378 = _921[93:91];
    assign _5377 = _915[93:91];
    assign _5376 = _909[93:91];
    assign _5375 = _409[93:91];
    always @* begin
        case (f_winner)
        0:
            _5379 = _5375;
        1:
            _5379 = _5376;
        2:
            _5379 = _5377;
        default:
            _5379 = _5378;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5382 : _5379;
    assign _7463 = f_a_rst[1:1];
    assign _7464 = f_act_en & _7463;
    assign _7474 = _7464 ? _7473 : _7471;
    assign _7476 = _2654 ? _1471 : _7474;
    assign _338 = _7476;
    always @(posedge _386) begin
        if (_384)
            _452 <= _1471;
        else
            _452 <= _338;
    end
    assign _953 = _909[25:24];
    always @* begin
        case (_953)
        0:
            _954 = f_clk0;
        1:
            _954 = _452;
        2:
            _954 = _455;
        default:
            _954 = _455;
        endcase
    end
    assign _956 = _954 == _1342;
    assign _1047 = _956 ? _1046 : _1043;
    assign _435 = { f_in_eval,
                    f_in_eval };
    assign _436 = { _435,
                    _435 };
    assign _437 = { _436,
                    _436 };
    assign _921 = f_rec[511:400];
    assign f_chgmask3 = _921[23:16];
    assign _915 = f_rec[399:288];
    assign f_chgmask2 = _915[23:16];
    assign f_chgmask0 = _409[23:16];
    always @* begin
        case (f_winner)
        0:
            _7483 = f_chgmask0;
        1:
            _7483 = f_chgmask1;
        2:
            _7483 = f_chgmask2;
        default:
            _7483 = f_chgmask3;
        endcase
    end
    assign _7484 = _1488 ? _7483 : _1580;
    assign _7485 = ~ _7484;
    assign f_watch = _507[57:50];
    assign _7480 = ~ f_watch;
    assign _7481 = f_changed_all & _7480;
    assign _7486 = _7481 & _7485;
    assign _7477 = _2008[0:0];
    assign _7478 = f_in_eval & _7477;
    assign _7487 = _7478 ? _7486 : _1580;
    always @(posedge _386) begin
        if (_384)
            _7490 <= _1580;
        else
            _7490 <= _7487;
    end
    assign f_kept = _7490;
    assign _438 = f_kept & _437;
    always @(posedge _386) begin
        if (_384)
            _432 <= _1580;
        else
            _432 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _432;
    assign _7492 = _393 == _1572;
    assign _7494 = _7492 ? _1580 : f_changed;
    assign _7491 = _393 == _1571;
    assign _7495 = _7491 ? f_changed_all : _7494;
    assign _7497 = _2654 ? _1580 : _7495;
    assign _340 = _7497;
    always @(posedge _386) begin
        if (_384)
            f_changed <= _1580;
        else
            f_changed <= _340;
    end
    assign _434 = f_changed | f_chg_now;
    assign f_changed_all = _434 | _438;
    assign _947 = f_changed_all & f_chgmask1;
    assign _949 = _947 == _1580;
    assign _950 = ~ _949;
    assign f_chgmask1 = _909[23:16];
    assign _946 = f_chgmask1 == _1580;
    assign _951 = _946 | _950;
    assign _940 = _909[7:0];
    assign _938 = _909[15:8];
    assign _342 = pins_in;
    always @(posedge _386) begin
        if (_384)
            _413 <= _1580;
        else
            _413 <= _342;
    end
    always @(posedge _386) begin
        if (_384)
            f_pins_s <= _1580;
        else
            f_pins_s <= _413;
    end
    assign _939 = f_pins_s ^ _938;
    assign _941 = _939 & _940;
    assign _943 = _941 == _1580;
    assign _909 = f_rec[287:176];
    assign f_valid1 = _909[111:111];
    assign _944 = f_valid1 & _943;
    assign _952 = _944 & _951;
    assign _1048 = _952 & _1047;
    assign _1058 = _1048 & _1057;
    assign _1097 = _1058 & _1096;
    assign _1098 = f_in_eval & _1097;
    assign _1102 = _1098 & _1101;
    assign f_fire1 = _1102 & _936;
    assign _1274 = f_fire1 ? _1571 : _1272;
    assign f_winner = f_fire0 ? _2875 : _1274;
    always @* begin
        case (f_winner)
        0:
            _7507 = _4380;
        1:
            _7507 = _4384;
        2:
            _7507 = _4389;
        default:
            _7507 = _4394;
        endcase
    end
    assign _7508 = _7507 == _1500;
    assign _7509 = ~ _7508;
    assign _7510 = _7509 ? _7507 : _1500;
    assign _7501 = _2654 ? _2650 : _7500;
    assign _343 = _7501;
    always @(posedge _386) begin
        if (_384)
            _7500 <= _7960;
        else
            _7500 <= _343;
    end
    assign f_policy = _507[59:58];
    assign _7504 = f_policy == _1572;
    assign _7505 = _7504 ? _7500 : _1500;
    assign _7506 = f_viol_now ? _7505 : _1500;
    assign _7511 = _1488 ? _7510 : _7506;
    assign _7502 = _393 == _1572;
    assign _7512 = _7502 ? _7511 : _1500;
    assign _7513 = _2654 ? _2645 : _7512;
    assign _344 = _7513;
    always @(posedge _386) begin
        if (_384)
            _1500 <= _7960;
        else
            _1500 <= _344;
    end
    assign _4380 = _409[110:105];
    assign _4381 = _4380 == _1500;
    assign _4382 = ~ _4381;
    assign _4383 = f_valid0 & _4382;
    assign _4388 = _4383 | _4387;
    assign _4393 = _4388 | _4392;
    assign _4398 = _4393 | _4397;
    assign _4379 = f_in_eval & _2009;
    assign _4399 = _4379 & _4398;
    assign _4426 = _4399 & _4425;
    assign _7515 = _4426 ? _4001 : f_pf_on;
    assign _5484 = ~ _2023;
    assign _5485 = f_in_fetch & _5484;
    assign _5483 = _2654 | _2669;
    assign _5486 = _5483 | _5485;
    assign _7517 = _5486 ? _1345 : _7515;
    assign _345 = _7517;
    always @(posedge _386) begin
        if (_384)
            f_pf_on <= _1345;
        else
            f_pf_on <= _345;
    end
    assign _7518 = ~ _2669;
    assign _7519 = _2023 & _7518;
    assign _346 = _7519;
    always @(posedge _386) begin
        if (_384)
            _2012 <= _1345;
        else
            _2012 <= _346;
    end
    assign _7532 = _1558[1:0];
    assign _7528 = _1628[3:0];
    assign _7530 = _7528 == _2452;
    assign _7525 = _1628[4:4];
    assign _7526 = ~ _7525;
    assign _7523 = _1628[5:5];
    assign _7521 = _1542 == _1353;
    assign _7522 = _1541 & _7521;
    assign _7524 = _7522 & _7523;
    assign _7527 = _7524 & _7526;
    assign _7531 = _7527 & _7530;
    assign _7533 = _7531 ? _7532 : _2008;
    assign _347 = _7533;
    always @(posedge _386) begin
        if (_384)
            _2008 <= _2875;
        else
            _2008 <= _347;
    end
    assign _2009 = _2008[1:1];
    assign _2013 = _2009 | _2012;
    assign _2004 = f_beat_r == _1353;
    assign _2005 = f_in_fetch & _2004;
    assign _2014 = _2005 & _2013;
    assign _2018 = _2014 & f_pf_on;
    assign _2023 = _2018 & _2022;
    assign _2669 = _2023 & _2668;
    assign _2659 = f_beat_r == _3742;
    assign _2660 = f_in_fetch & _2659;
    assign f_entry_now = _2660 | _2669;
    assign f_act_en = f_entry_now | _1488;
    assign _7535 = f_act_en & _7534;
    assign _7545 = _7535 ? _7544 : _7542;
    assign _7547 = _2654 ? _1471 : _7545;
    assign _348 = _7547;
    always @(posedge _386) begin
        if (_384)
            f_clk0 <= _1471;
        else
            f_clk0 <= _348;
    end
    assign _2911 = _507[33:32];
    always @* begin
        case (_2911)
        0:
            _2912 = f_clk0;
        1:
            _2912 = _452;
        2:
            _2912 = _455;
        default:
            _2912 = _455;
        endcase
    end
    assign _2910 = _507[49:34];
    assign _2913 = _2910 < _2912;
    assign _507 = f_rec[63:0];
    assign _2908 = _507[31:31];
    assign _2906 = ~ _1488;
    assign _2907 = f_in_eval & _2906;
    assign _2909 = _2907 & _2908;
    assign _2914 = _2909 & _2913;
    assign _2919 = _2914 & _2918;
    assign _2941 = _2919 | f_unexp_now;
    assign f_viol_now = _2941 | f_amb_now;
    assign _7553 = f_viol_now ? _7552 : f_beat_r;
    assign _7556 = _1488 ? _7555 : _7553;
    assign _7549 = _393 == _1572;
    assign _7557 = _7549 ? _7556 : f_beat_r;
    assign _7548 = _393 == _1571;
    assign _7562 = _7548 ? _7561 : _7557;
    assign _7564 = _2654 ? _1353 : _7562;
    assign _349 = _7564;
    always @(posedge _386) begin
        if (_384)
            f_beat_r <= _1353;
        else
            f_beat_r <= _349;
    end
    assign _467 = f_beat_r == _1353;
    assign f_in_fetch = _393 == _1571;
    assign _468 = f_in_fetch & _467;
    assign _7569 = _468 ? _1289 : _7568;
    assign _7565 = _393 == _1571;
    assign _7570 = _7565 ? _7569 : _398;
    assign _350 = _7570;
    always @(posedge _386) begin
        if (_384)
            _398 <= _1646;
        else
            _398 <= _350;
    end
    assign f_rec = { _398,
                     _401,
                     _404,
                     _407 };
    assign _409 = f_rec[175:64];
    assign f_valid0 = _409[111:111];
    assign _423 = f_valid0 & _422;
    assign _445 = _423 & _444;
    assign _757 = _445 & _756;
    assign _847 = _757 & _846;
    assign _894 = _847 & _893;
    assign f_in_eval = _393 == _1572;
    assign _895 = f_in_eval & _894;
    assign _904 = _895 & _903;
    assign f_fire0 = _904 & _936;
    assign _1373 = f_fire0 | f_fire1;
    assign _1374 = _1373 | f_fire2;
    assign _1488 = _1374 | f_fire3;
    assign _7834 = _1488 ? _7833 : _7831;
    assign _7819 = _393 == _1630;
    assign _7821 = _7819 ? _2875 : _393;
    assign _7817 = _393 == _1572;
    assign _7835 = _7817 ? _7834 : _7821;
    assign _7816 = _393 == _1571;
    assign _7838 = _7816 ? _7837 : _7835;
    assign _7573 = _1558[1:1];
    assign _7572 = _3923 == _2517;
    assign _7574 = _7572 ? _7573 : _1345;
    assign _7575 = _3921 ? _7574 : _1345;
    assign _351 = _7575;
    always @(posedge _386) begin
        if (_384)
            _2657 <= _1345;
        else
            _2657 <= _351;
    end
    assign _7840 = _2657 ? _2875 : _7838;
    assign _7578 = _1558[5:0];
    assign _7577 = _3923 == _2502;
    assign _7579 = _7577 ? _7578 : _2650;
    assign _7580 = _3921 ? _7579 : _2650;
    assign _352 = _7580;
    always @(posedge _386) begin
        if (_384)
            _2650 <= _7960;
        else
            _2650 <= _352;
    end
    assign _2651 = { gnd,
                     _2650 };
    assign _2652 = _2651 < _1670;
    assign _7583 = _1558[5:0];
    assign _7582 = _3923 == _2507;
    assign _7584 = _7582 ? _7583 : _2645;
    assign _7585 = _3921 ? _7584 : _2645;
    assign _353 = _7585;
    always @(posedge _386) begin
        if (_384)
            _2645 <= _7960;
        else
            _2645 <= _353;
    end
    assign gnd = 1'b0;
    assign _2646 = { gnd,
                     _2645 };
    assign _2647 = _2646 < _1670;
    assign _2653 = _2647 & _2652;
    assign _7592 = _7591 ? _1558 : _7588;
    assign _7593 = _4012 ? _7592 : _7588;
    assign _354 = _7593;
    always @(posedge _386) begin
        if (_384)
            _7588 <= _1580;
        else
            _7588 <= _354;
    end
    assign _7600 = _7599 ? _1558 : _7596;
    assign _7601 = _4012 ? _7600 : _7596;
    assign _355 = _7601;
    always @(posedge _386) begin
        if (_384)
            _7596 <= _1580;
        else
            _7596 <= _355;
    end
    assign _7608 = _7607 ? _1558 : _7604;
    assign _7609 = _4012 ? _7608 : _7604;
    assign _356 = _7609;
    always @(posedge _386) begin
        if (_384)
            _7604 <= _1580;
        else
            _7604 <= _356;
    end
    assign _7616 = _7615 ? _1558 : _7612;
    assign _7617 = _4012 ? _7616 : _7612;
    assign _357 = _7617;
    always @(posedge _386) begin
        if (_384)
            _7612 <= _1580;
        else
            _7612 <= _357;
    end
    assign _7805 = { _7612,
                     _7604,
                     _7596,
                     _7588 };
    assign _7803 = 32'b11111111111111111111111111111111;
    assign _7732 = 32'b11101101101110001000001100100000;
    assign _7730 = _7724[31:1];
    assign _7731 = { _1345,
                     _7730 };
    assign _7733 = _7731 ^ _7732;
    assign _7727 = _7724[31:1];
    assign _7728 = { _1345,
                     _7727 };
    assign _7720 = _7714[31:1];
    assign _7721 = { _1345,
                     _7720 };
    assign _7723 = _7721 ^ _7732;
    assign _7717 = _7714[31:1];
    assign _7718 = { _1345,
                     _7717 };
    assign _7710 = _7704[31:1];
    assign _7711 = { _1345,
                     _7710 };
    assign _7713 = _7711 ^ _7732;
    assign _7707 = _7704[31:1];
    assign _7708 = { _1345,
                     _7707 };
    assign _7700 = _7694[31:1];
    assign _7701 = { _1345,
                     _7700 };
    assign _7703 = _7701 ^ _7732;
    assign _7697 = _7694[31:1];
    assign _7698 = { _1345,
                     _7697 };
    assign _7690 = _7684[31:1];
    assign _7691 = { _1345,
                     _7690 };
    assign _7693 = _7691 ^ _7732;
    assign _7687 = _7684[31:1];
    assign _7688 = { _1345,
                     _7687 };
    assign _7680 = _7674[31:1];
    assign _7681 = { _1345,
                     _7680 };
    assign _7683 = _7681 ^ _7732;
    assign _7677 = _7674[31:1];
    assign _7678 = { _1345,
                     _7677 };
    assign _7670 = _7664[31:1];
    assign _7671 = { _1345,
                     _7670 };
    assign _7673 = _7671 ^ _7732;
    assign _7667 = _7664[31:1];
    assign _7668 = { _1345,
                     _7667 };
    assign _7660 = _7654[31:1];
    assign _7661 = { _1345,
                     _7660 };
    assign _7663 = _7661 ^ _7732;
    assign _7657 = _7654[31:1];
    assign _7658 = { _1345,
                     _7657 };
    assign _7651 = _359[127:120];
    assign _7650 = _359[119:112];
    assign _7649 = _359[111:104];
    assign _7648 = _359[103:96];
    assign _7647 = _359[95:88];
    assign _7646 = _359[87:80];
    assign _7645 = _359[79:72];
    assign _7644 = _359[71:64];
    assign _7643 = _359[63:56];
    assign _7642 = _359[55:48];
    assign _7641 = _359[47:40];
    assign _7640 = _359[39:32];
    assign _7639 = _359[31:24];
    assign _7638 = _359[23:16];
    assign _7637 = _359[15:8];
    assign _359 = ram_rec_rdata;
    assign _7636 = _359[7:0];
    assign _7633 = f_sw_cnt[3:0];
    assign _7635 = _7633 - _2512;
    always @* begin
        case (_7635)
        0:
            _7652 = _7636;
        1:
            _7652 = _7637;
        2:
            _7652 = _7638;
        3:
            _7652 = _7639;
        4:
            _7652 = _7640;
        5:
            _7652 = _7641;
        6:
            _7652 = _7642;
        7:
            _7652 = _7643;
        8:
            _7652 = _7644;
        9:
            _7652 = _7645;
        10:
            _7652 = _7646;
        11:
            _7652 = _7647;
        12:
            _7652 = _7648;
        13:
            _7652 = _7649;
        14:
            _7652 = _7650;
        default:
            _7652 = _7651;
        endcase
    end
    assign _7653 = { _4149,
                     _7652 };
    assign _7630 = f_sw_cnt == _1360;
    assign _7631 = ~ _7630;
    assign _7735 = _7631 ? _7734 : _7628;
    assign _7628 = _7623 ? _7803 : _7626;
    assign _7736 = f_sweeping ? _7735 : _7628;
    assign _360 = _7736;
    always @(posedge _386) begin
        if (_384)
            _7626 <= _7803;
        else
            _7626 <= _360;
    end
    assign _7654 = _7626 ^ _7653;
    assign _7655 = _7654[0:0];
    assign _7664 = _7655 ? _7663 : _7658;
    assign _7665 = _7664[0:0];
    assign _7674 = _7665 ? _7673 : _7668;
    assign _7675 = _7674[0:0];
    assign _7684 = _7675 ? _7683 : _7678;
    assign _7685 = _7684[0:0];
    assign _7694 = _7685 ? _7693 : _7688;
    assign _7695 = _7694[0:0];
    assign _7704 = _7695 ? _7703 : _7698;
    assign _7705 = _7704[0:0];
    assign _7714 = _7705 ? _7713 : _7708;
    assign _7715 = _7714[0:0];
    assign _7724 = _7715 ? _7723 : _7718;
    assign _7725 = _7724[0:0];
    assign _7734 = _7725 ? _7733 : _7728;
    assign _7804 = _7734 ^ _7803;
    assign f_sw_match = _7804 == _7805;
    assign _7807 = f_sw_last ? f_sw_match : _7802;
    assign _7809 = _7790 ? _1345 : _7807;
    assign _2038 = ~ f_sweeping;
    assign _2037 = _2036 & _1608;
    assign f_store_we = _2037 & _2038;
    assign _7797 = f_store_we | _7787;
    assign _7798 = _7797 | f_spec_we;
    assign _7800 = _7798 ? _1345 : f_image_valid;
    assign _7802 = _7623 ? _1345 : _7800;
    assign _1669 = 7'b1000000;
    assign _7749 = _1669 < _7739;
    assign _7743 = _1558[6:0];
    assign _7744 = _7742 ? _7743 : _7739;
    assign _7745 = _4012 ? _7744 : _7739;
    assign _361 = _7745;
    always @(posedge _386) begin
        if (_384)
            _7739 <= _1567;
        else
            _7739 <= _361;
    end
    assign _7747 = _7739 == _1567;
    assign _7750 = _7747 | _7749;
    assign _7752 = _7750 ? _1669 : _7739;
    assign _7753 = f_spec_we ? _7752 : _1670;
    assign _362 = _7753;
    always @(posedge _386) begin
        if (_384)
            _1670 <= _1669;
        else
            _1670 <= _362;
    end
    assign _1672 = { _1670,
                     _7960 };
    assign _7756 = 13'b0000000000001;
    assign _7757 = f_sw_cnt + _7756;
    assign _7755 = _7623 ? _1360 : f_sw_cnt;
    assign _7758 = f_sweeping ? _7757 : _7755;
    assign _363 = _7758;
    always @(posedge _386) begin
        if (_384)
            f_sw_cnt <= _1360;
        else
            f_sw_cnt <= _363;
    end
    assign f_sw_last = f_sw_cnt == _1672;
    assign _7793 = f_sw_last ? _1345 : _7783;
    assign _7740 = _1628[3:0];
    assign _7742 = _7740 == _2447;
    assign _7761 = _7742 ? _4001 : _1345;
    assign _7762 = _4012 ? _7761 : _1345;
    assign _364 = _7762;
    always @(posedge _386) begin
        if (_384)
            _4169 <= _1345;
        else
            _4169 <= _364;
    end
    assign f_spec_we = _4169 & _1608;
    assign _7589 = _1628[3:0];
    assign _7591 = _7589 == _2477;
    assign _7765 = _7591 ? _4001 : _1345;
    assign _7597 = _1628[3:0];
    assign _7599 = _7597 == _2472;
    assign _7767 = _7599 ? _4001 : _7765;
    assign _7605 = _1628[3:0];
    assign _7607 = _7605 == _2467;
    assign _7769 = _7607 ? _4001 : _7767;
    assign _7613 = _1628[3:0];
    assign _7615 = _7613 == _2462;
    assign _7771 = _7615 ? _4001 : _7769;
    assign _4011 = _1628[4:4];
    assign _4008 = _1628[5:5];
    assign _4009 = ~ _4008;
    assign _4006 = _1542 == _1353;
    assign _4007 = _1541 & _4006;
    assign _4010 = _4007 & _4009;
    assign _4012 = _4010 & _4011;
    assign _7772 = _4012 ? _7771 : _1345;
    assign _365 = _7772;
    always @(posedge _386) begin
        if (_384)
            _7787 <= _1345;
        else
            _7787 <= _365;
    end
    assign _2608 = _1628[3:0];
    assign _2610 = _2608 == _2441;
    assign _7775 = _2610 ? _4001 : _1345;
    assign _1643 = _1542 == _3724;
    assign _1644 = _1541 & _1643;
    assign _7776 = _1644 ? _7775 : _1345;
    assign _366 = _7776;
    always @(posedge _386) begin
        if (_384)
            _2036 <= _1345;
        else
            _2036 <= _366;
    end
    assign _7784 = _2638 | _2036;
    assign _7788 = _7784 | _7787;
    assign _7789 = _7788 | f_spec_we;
    assign _7790 = f_sweeping & _7789;
    assign _7795 = _7790 ? _1345 : _7793;
    assign _7622 = ~ f_sweeping;
    assign _7779 = _1558[4:4];
    assign _7778 = _3923 == _2517;
    assign _7780 = _7778 ? _7779 : _1345;
    assign _7781 = _3921 ? _7780 : _1345;
    assign _367 = _7781;
    always @(posedge _386) begin
        if (_384)
            _7620 <= _1345;
        else
            _7620 <= _367;
    end
    assign _7621 = _7620 & _1608;
    assign _7623 = _7621 & _7622;
    assign _7783 = _7623 ? _4001 : f_sweeping;
    assign _7796 = f_sweeping ? _7795 : _7783;
    assign _368 = _7796;
    always @(posedge _386) begin
        if (_384)
            f_sweeping <= _1345;
        else
            f_sweeping <= _368;
    end
    assign _7810 = f_sweeping ? _7809 : _7802;
    assign _369 = _7810;
    always @(posedge _386) begin
        if (_384)
            f_image_valid <= _1345;
        else
            f_image_valid <= _369;
    end
    assign _7813 = _1558[0:0];
    assign _3923 = _1628[3:0];
    assign _7812 = _3923 == _2517;
    assign _7814 = _7812 ? _7813 : _1345;
    assign _3919 = _1628[4:4];
    assign _3920 = ~ _3919;
    assign _3916 = _1628[5:5];
    assign _3917 = ~ _3916;
    assign _3914 = _1542 == _1353;
    assign _1540 = ~ _1539;
    assign _1535 = _1529 & _1534;
    assign _1541 = _1535 & _1540;
    assign _3915 = _1541 & _3914;
    assign _3918 = _3915 & _3917;
    assign _3921 = _3918 & _3920;
    assign _7815 = _3921 ? _7814 : _1345;
    assign _370 = _7815;
    always @(posedge _386) begin
        if (_384)
            _2638 <= _1345;
        else
            _2638 <= _370;
    end
    assign _2642 = _2638 & f_image_valid;
    assign _2654 = _2642 & _2653;
    assign _7842 = _2654 ? _1571 : _7840;
    assign _371 = _7842;
    always @(posedge _386) begin
        if (_384)
            _393 <= _2875;
        else
            _393 <= _371;
    end
    assign _1608 = _393 == _2875;
    assign _2901 = ~ _1608;
    assign _372 = _2901;
    assign _7909 = { _372,
                     _122,
                     _120,
                     _113,
                     _7907,
                     _7908,
                     _110,
                     _109 };
    assign _7906 = _1628[3:0];
    always @* begin
        case (_7906)
        0:
            _7923 = _7909;
        1:
            _7923 = _1491;
        2:
            _7923 = _7911;
        3:
            _7923 = _7913;
        4:
            _7923 = _2758;
        5:
            _7923 = _803;
        6:
            _7923 = _7914;
        7:
            _7923 = _7916;
        8:
            _7923 = _7917;
        9:
            _7923 = _7918;
        10:
            _7923 = _7919;
        11:
            _7923 = _7920;
        12:
            _7923 = _7921;
        13:
            _7923 = _7922;
        14:
            _7923 = _5343;
        default:
            _7923 = _5336;
        endcase
    end
    assign _7905 = _1628[4:4];
    assign _7941 = _7905 ? _7940 : _7923;
    assign _7904 = _1628[5:5];
    assign _7964 = _7904 ? _7963 : _7941;
    assign _7902 = _1628[4:4];
    assign _7861 = _1628[15:3];
    assign _7863 = { _7861,
                     _1353 };
    assign _7860 = _1628 + _7540;
    assign _7855 = _1628[2:0];
    assign _7857 = _7855 == _3748;
    assign _7854 = _1542 == _3736;
    assign _7858 = _7854 & _7857;
    assign _7864 = _7858 ? _7863 : _7860;
    assign _7850 = _1628[15:8];
    assign _7851 = { _7850,
                     _1558 };
    assign _7847 = _1628[7:0];
    assign _7848 = { _1558,
                     _7847 };
    assign _7846 = _1532 == _1571;
    assign _7849 = _7846 ? _7848 : _1628;
    assign _7844 = _1532 == _1572;
    assign _7852 = _7844 ? _7851 : _7849;
    assign _7865 = _1534 ? _7864 : _7852;
    assign _7866 = _1529 ? _7865 : _1628;
    assign _373 = _7866;
    always @(posedge _386) begin
        if (_384)
            _1628 <= _1471;
        else
            _1628 <= _373;
    end
    assign _7901 = _1628[5:5];
    assign _7903 = _7901 & _7902;
    assign _7986 = _7903 ? _7985 : _7964;
    assign _1542 = _1538[2:0];
    always @* begin
        case (_1542)
        0:
            _8010 = _7986;
        1:
            _8010 = _1580;
        2:
            _8010 = _7993;
        3:
            _8010 = _8003;
        4:
            _8010 = _1580;
        5:
            _8010 = _8006;
        6:
            _8010 = _1580;
        default:
            _8010 = _8009;
        endcase
    end
    assign _375 = mosi;
    always @(posedge _386) begin
        if (_384)
            _1554 <= _1345;
        else
            _1554 <= _375;
    end
    always @(posedge _386) begin
        if (_384)
            _1557 <= _1345;
        else
            _1557 <= _1554;
    end
    assign _7867 = _1558[6:0];
    assign _7868 = _1523 ? _7867 : _1551;
    assign _376 = _7868;
    always @(posedge _386) begin
        if (_384)
            _1551 <= _1567;
        else
            _1551 <= _376;
    end
    assign _1558 = { _1551,
                     _1557 };
    assign _7874 = _1532 == _2875;
    assign _7875 = _7874 ? _1558 : _1538;
    assign _7876 = _1529 ? _7875 : _1538;
    assign _7878 = _7872 ? _1580 : _7876;
    assign _377 = _7878;
    always @(posedge _386) begin
        if (_384)
            _1538 <= _1580;
        else
            _1538 <= _377;
    end
    assign _1539 = _1538[7:7];
    assign _7883 = _1532 + _1571;
    assign _7880 = _1532 == _1630;
    assign _7881 = ~ _7880;
    assign _7884 = _7881 ? _7883 : _1532;
    assign _1528 = _1526 == _3760;
    assign _1529 = _1523 & _1528;
    assign _7885 = _1529 ? _7884 : _1532;
    assign _7887 = _7872 ? _2875 : _7885;
    assign _378 = _7887;
    always @(posedge _386) begin
        if (_384)
            _1532 <= _2875;
        else
            _1532 <= _378;
    end
    assign _1534 = _1532 == _1630;
    assign _7899 = _1534 & _1539;
    assign _8011 = _7899 ? _8010 : _1580;
    assign _7896 = _7895[6:0];
    assign _7898 = { _7896,
                     _1345 };
    assign _7889 = _1526 + _3724;
    assign _1522 = ~ _1521;
    assign _1518 = _1511 & _1517;
    assign _1523 = _1518 & _1522;
    assign _7890 = _1523 ? _7889 : _1526;
    assign _7892 = _7872 ? _1353 : _7890;
    assign _379 = _7892;
    always @(posedge _386) begin
        if (_384)
            _1526 <= _1353;
        else
            _1526 <= _379;
    end
    assign _4152 = _1526 == _1353;
    assign _8012 = _4152 ? _8011 : _7898;
    always @(posedge _386) begin
        if (_384)
            _1521 <= _1345;
        else
            _1521 <= _1517;
    end
    assign _381 = sck;
    always @(posedge _386) begin
        if (_384)
            _1514 <= _1345;
        else
            _1514 <= _381;
    end
    always @(posedge _386) begin
        if (_384)
            _1517 <= _1345;
        else
            _1517 <= _1514;
    end
    assign _4145 = ~ _1517;
    assign _4146 = _1511 & _4145;
    assign _4147 = _4146 & _1521;
    assign _8013 = _4147 ? _8012 : _7895;
    assign _7871 = ~ _1510;
    always @(posedge _386) begin
        if (_384)
            _7870 <= vdd;
        else
            _7870 <= _1510;
    end
    assign _7872 = _7870 & _7871;
    assign _8017 = _7872 ? _8016 : _8013;
    assign _382 = _8017;
    always @(posedge _386) begin
        if (_384)
            _7895 <= _1580;
        else
            _7895 <= _382;
    end
    assign _8018 = _7895[7:7];
    assign vdd = 1'b1;
    assign _384 = clear;
    assign _386 = clock;
    assign _388 = cs_n;
    always @(posedge _386) begin
        if (_384)
            _1508 <= vdd;
        else
            _1508 <= _388;
    end
    always @(posedge _386) begin
        if (_384)
            _1510 <= vdd;
        else
            _1510 <= _1508;
    end
    assign _1511 = ~ _1510;
    assign _8019 = _1511 & _8018;
    assign miso = _8019;
    assign irq = _2974;
    assign viol = _2945;
    assign entry = f_in_fetch;
    assign dbg = _2940;
    assign pins_out = _2888;
    assign pins_oe = _2851;
    assign ram_rec_addr = _2635;
    assign ram_rec_re = _2604;
    assign ram_rec_we = _2523;
    assign ram_rec_wdata = _2522;
    assign ram_cov_addr = _1641;
    assign ram_cov_re = _1622;
    assign ram_cov_we = _1619;
    assign ram_cov_wdata = _1603;

endmodule
