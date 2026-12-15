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

    wire [11:0] _1590;
    wire _1587;
    wire _1588;
    wire [11:0] _1589;
    wire _1591;
    wire [11:0] _1592;
    wire [11:0] _1593;
    wire [11:0] _1579;
    wire [11:0] _1358;
    wire [11:0] _1355;
    wire [12:0] _1352;
    wire [9:0] _1349;
    wire [12:0] _1350;
    wire [12:0] _1351;
    wire [2:0] _1345;
    reg [2:0] _1325;
    wire [2:0] _1;
    reg [2:0] _1346;
    wire [12:0] _1347;
    wire [12:0] _1332;
    wire [12:0] _1331;
    wire [15:0] _1326;
    wire _1330;
    wire [12:0] _1333;
    wire [12:0] _2;
    reg [12:0] _1342;
    wire _1348;
    wire [12:0] _1353;
    wire [12:0] _1339;
    wire _1354;
    wire [11:0] _1357;
    wire _1337;
    wire [15:0] _1334;
    wire _1335;
    wire _3;
    reg _1338;
    wire [11:0] _1359;
    wire [11:0] _4;
    reg [11:0] _1580;
    wire [11:0] _1362;
    reg [1:0] _1328;
    reg [15:0] _1329;
    wire [15:0] _1360;
    wire _1361;
    wire [11:0] _1364;
    wire [11:0] _5;
    reg [11:0] _1577;
    wire _1581;
    wire _1582;
    wire [11:0] _1583;
    wire [11:0] _1574;
    wire _1584;
    wire [11:0] _1585;
    wire [7:0] _1572;
    wire _1573;
    wire [11:0] _1586;
    wire [7:0] _1570;
    wire [7:0] _1569;
    wire [1:0] _1564;
    wire [1:0] _1563;
    wire _1497;
    wire _1489;
    wire _1498;
    wire _6;
    reg _1562;
    wire [1:0] _1565;
    wire [6:0] _1559;
    wire [8:0] _1566;
    wire [7:0] _1557;
    wire [8:0] _1558;
    wire [8:0] _1567;
    wire _1568;
    wire [7:0] _1571;
    wire [31:0] _1594;
    wire [31:0] _1539;
    wire [23:0] _1551;
    wire [31:0] _1552;
    wire [31:0] _1553;
    wire [31:0] _7;
    reg [31:0] _1540;
    wire [31:0] _1595;
    wire _1611;
    wire _1609;
    wire _1604;
    wire _1602;
    wire _1601;
    wire _1603;
    wire _1605;
    wire f_host_cov_we;
    wire _1613;
    wire _1612;
    wire _1614;
    wire [7:0] _11;
    reg [7:0] _1632;
    wire [7:0] _1624;
    wire [7:0] _1625;
    wire [7:0] _1626;
    wire [7:0] _12;
    reg [7:0] _1617;
    wire [7:0] _1627;
    wire [7:0] _1628;
    wire [7:0] _1629;
    wire [7:0] _1633;
    wire [127:0] _1638;
    wire [119:0] _1640;
    wire [127:0] _1641;
    wire [127:0] _1642;
    wire [127:0] _14;
    reg [127:0] _1639;
    wire [7:0] _2511;
    wire [3:0] _2509;
    wire [3:0] _2508;
    wire _2510;
    wire [7:0] _2512;
    wire [7:0] _2506;
    wire [3:0] _2504;
    wire [3:0] _2503;
    wire _2505;
    wire [7:0] _2507;
    wire [7:0] _2501;
    wire [3:0] _2499;
    wire [3:0] _2498;
    wire _2500;
    wire [7:0] _2502;
    wire [7:0] _2496;
    wire [3:0] _2494;
    wire [3:0] _2493;
    wire _2495;
    wire [7:0] _2497;
    wire [7:0] _2491;
    wire [3:0] _2489;
    wire [3:0] _2488;
    wire _2490;
    wire [7:0] _2492;
    wire [7:0] _2486;
    wire [3:0] _2484;
    wire [3:0] _2483;
    wire _2485;
    wire [7:0] _2487;
    wire [7:0] _2481;
    wire [3:0] _2479;
    wire [3:0] _2478;
    wire _2480;
    wire [7:0] _2482;
    wire [7:0] _2476;
    wire [3:0] _2474;
    wire [3:0] _2473;
    wire _2475;
    wire [7:0] _2477;
    wire [7:0] _2471;
    wire [3:0] _2469;
    wire [3:0] _2468;
    wire _2470;
    wire [7:0] _2472;
    wire [7:0] _2466;
    wire [3:0] _2464;
    wire [3:0] _2463;
    wire _2465;
    wire [7:0] _2467;
    wire [7:0] _2461;
    wire [3:0] _2459;
    wire [3:0] _2458;
    wire _2460;
    wire [7:0] _2462;
    wire [7:0] _2456;
    wire [3:0] _2454;
    wire [3:0] _2453;
    wire _2455;
    wire [7:0] _2457;
    wire [7:0] _2451;
    wire [3:0] _2449;
    wire [3:0] _2448;
    wire _2450;
    wire [7:0] _2452;
    wire [7:0] _2446;
    wire [3:0] _2444;
    wire [3:0] _2443;
    wire _2445;
    wire [7:0] _2447;
    wire [7:0] _2441;
    wire [3:0] _2439;
    wire [3:0] _2438;
    wire _2440;
    wire [7:0] _2442;
    wire [7:0] _1649;
    wire [7:0] _15;
    reg [7:0] _1648;
    wire [7:0] _1676;
    wire [7:0] _16;
    reg [7:0] _1675;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2073;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2421;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2436;
    wire [7:0] _2435;
    wire [3:0] _2433;
    wire [3:0] _2432;
    wire _2434;
    wire [7:0] _2437;
    wire [127:0] _2513;
    wire [127:0] _2514;
    wire _2515;
    wire _2569;
    wire _2580;
    wire _2516;
    wire _2581;
    wire _2596;
    wire [1:0] _2624;
    wire [1:0] _2623;
    wire [1:0] _2625;
    wire [2:0] f_beat;
    wire [1:0] _2627;
    wire [7:0] _2628;
    wire [7:0] _2621;
    wire [7:0] _2603;
    wire [7:0] _2604;
    wire [7:0] _2605;
    wire [7:0] _24;
    reg [7:0] _2599;
    wire [1:0] _2614;
    wire [7:0] _2615;
    wire [7:0] _2613;
    wire [7:0] _2616;
    wire [7:0] _2617;
    wire [7:0] _2622;
    wire [7:0] _2629;
    wire [7:0] _2844;
    wire [7:0] _2845;
    wire [7:0] _2691;
    wire [7:0] _2690;
    wire [7:0] _2692;
    wire [7:0] _2688;
    wire [7:0] _2687;
    wire [7:0] _2686;
    wire [7:0] _2685;
    reg [7:0] _2689;
    wire [7:0] _2693;
    wire [7:0] _2694;
    wire [7:0] _2683;
    wire [7:0] _2684;
    wire [7:0] _2695;
    wire [7:0] _2745;
    wire [7:0] _2746;
    wire [7:0] _2748;
    wire [7:0] _2750;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2846;
    wire [7:0] _2882;
    wire _2841;
    wire _2840;
    wire _2838;
    wire _2839;
    wire _2837;
    wire _2836;
    wire _2835;
    wire [2:0] _2834;
    reg _2842;
    wire _2832;
    wire _2831;
    wire _2829;
    wire _2830;
    wire _2828;
    wire _2827;
    wire _2826;
    wire [2:0] _2825;
    reg _2833;
    wire _2823;
    wire _2822;
    wire _2820;
    wire _2821;
    wire _2819;
    wire _2818;
    wire _2817;
    wire [2:0] _2816;
    reg _2824;
    wire _2814;
    wire _2813;
    wire _2811;
    wire _2812;
    wire _2810;
    wire _2809;
    wire _2808;
    wire [2:0] _2807;
    reg _2815;
    wire _2805;
    wire _2804;
    wire _2802;
    wire _2803;
    wire _2801;
    wire _2800;
    wire _2799;
    wire [2:0] _2798;
    reg _2806;
    wire _2796;
    wire _2795;
    wire _2793;
    wire _2794;
    wire _2792;
    wire _2791;
    wire _2790;
    wire [2:0] _2789;
    reg _2797;
    wire _2787;
    wire _2786;
    wire _2784;
    wire _2785;
    wire _2783;
    wire _2782;
    wire _2781;
    wire [2:0] _2780;
    reg _2788;
    wire _2778;
    wire _2777;
    wire _2773;
    wire _2774;
    wire _2772;
    wire _2771;
    wire [3:0] _2873;
    wire [7:0] _2875;
    wire [1:0] _2870;
    wire [5:0] _2869;
    wire [7:0] _2871;
    wire [6:0] _2865;
    wire [7:0] _2867;
    wire _2864;
    wire [7:0] _2868;
    wire _2863;
    wire [7:0] _2872;
    wire _2862;
    wire [7:0] _2876;
    wire [7:0] _2877;
    wire [3:0] _2740;
    wire [7:0] _2742;
    wire [5:0] _2736;
    wire [7:0] _2738;
    wire [6:0] _2732;
    wire [7:0] _2734;
    wire [7:0] _2729;
    wire [7:0] _2728;
    wire [7:0] _2727;
    reg [7:0] _2731;
    wire _2711;
    wire [7:0] _2735;
    wire _2710;
    wire [7:0] _2739;
    wire _2709;
    wire [7:0] _2743;
    wire _2696;
    wire f_a_tx_en;
    wire [7:0] _2744;
    wire [7:0] _2860;
    wire [7:0] _2855;
    wire [7:0] _2854;
    wire [7:0] _2856;
    wire [7:0] _2852;
    wire [7:0] _2851;
    wire [7:0] _2850;
    wire [7:0] _2849;
    reg [7:0] _2853;
    wire [7:0] _2857;
    wire [7:0] _2858;
    wire [7:0] _2680;
    wire [7:0] _2678;
    wire [7:0] _2681;
    wire [7:0] _2676;
    wire [7:0] _2675;
    wire [7:0] _2674;
    wire [7:0] _2673;
    reg [7:0] _2677;
    wire [7:0] f_a_mask;
    wire [7:0] _2847;
    wire [7:0] _2848;
    wire [7:0] _2859;
    wire [7:0] _2861;
    wire [7:0] _2878;
    wire _2667;
    wire f_drive;
    wire _2669;
    wire [7:0] _2879;
    wire [7:0] _2881;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2768;
    wire [23:0] _2763;
    wire [2:0] _2764;
    reg _2779;
    wire [7:0] _2843;
    wire [7:0] _2883;
    reg [1:0] _2927;
    wire [3:0] _2934;
    reg _2893;
    wire [3:0] _2900;
    reg [1:0] _2889;
    wire [1:0] _2886;
    wire [3:0] _2890;
    wire [3:0] _2885;
    wire [1:0] _2884;
    reg [3:0] _2935;
    reg _2940;
    wire _7887;
    wire _7886;
    wire [7:0] _7888;
    wire [7:0] _2996;
    wire [7:0] _34;
    reg [7:0] _2975;
    wire [7:0] _35;
    wire [7:0] _7881;
    wire [4:0] _3211;
    wire _3212;
    wire _3213;
    reg [7:0] _3214;
    wire [4:0] _3205;
    wire _3206;
    wire _3207;
    reg [7:0] _3208;
    wire [4:0] _3199;
    wire _3200;
    wire _3201;
    reg [7:0] _3202;
    wire [4:0] _3193;
    wire _3194;
    wire _3195;
    reg [7:0] _3196;
    wire [4:0] _3187;
    wire _3188;
    wire _3189;
    reg [7:0] _3190;
    wire [4:0] _3181;
    wire _3182;
    wire _3183;
    reg [7:0] _3184;
    wire [4:0] _3175;
    wire _3176;
    wire _3177;
    reg [7:0] _3178;
    wire [4:0] _3169;
    wire _3170;
    wire _3171;
    reg [7:0] _3172;
    wire [4:0] _3163;
    wire _3164;
    wire _3165;
    reg [7:0] _3166;
    wire [4:0] _3157;
    wire _3158;
    wire _3159;
    reg [7:0] _3160;
    wire [4:0] _3151;
    wire _3152;
    wire _3153;
    reg [7:0] _3154;
    wire [4:0] _3145;
    wire _3146;
    wire _3147;
    reg [7:0] _3148;
    wire [4:0] _3139;
    wire _3140;
    wire _3141;
    reg [7:0] _3142;
    wire [4:0] _3133;
    wire _3134;
    wire _3135;
    reg [7:0] _3136;
    wire [4:0] _3127;
    wire _3128;
    wire _3129;
    reg [7:0] _3130;
    wire [4:0] _3121;
    wire _3122;
    wire _3123;
    reg [7:0] _3124;
    wire [4:0] _3115;
    wire _3116;
    wire _3117;
    reg [7:0] _3118;
    wire [4:0] _3109;
    wire _3110;
    wire _3111;
    reg [7:0] _3112;
    wire [4:0] _3103;
    wire _3104;
    wire _3105;
    reg [7:0] _3106;
    wire [4:0] _3097;
    wire _3098;
    wire _3099;
    reg [7:0] _3100;
    wire [4:0] _3091;
    wire _3092;
    wire _3093;
    reg [7:0] _3094;
    wire [4:0] _3085;
    wire _3086;
    wire _3087;
    reg [7:0] _3088;
    wire [4:0] _3079;
    wire _3080;
    wire _3081;
    reg [7:0] _3082;
    wire [4:0] _3073;
    wire _3074;
    wire _3075;
    reg [7:0] _3076;
    wire [4:0] _3067;
    wire _3068;
    wire _3069;
    reg [7:0] _3070;
    wire [4:0] _3061;
    wire _3062;
    wire _3063;
    reg [7:0] _3064;
    wire [4:0] _3055;
    wire _3056;
    wire _3057;
    reg [7:0] _3058;
    wire [4:0] _3049;
    wire _3050;
    wire _3051;
    reg [7:0] _3052;
    wire [4:0] _3043;
    wire _3044;
    wire _3045;
    reg [7:0] _3046;
    wire [4:0] _3037;
    wire _3038;
    wire _3039;
    reg [7:0] _3040;
    wire [4:0] _3031;
    wire _3032;
    wire _3033;
    reg [7:0] _3034;
    wire [4:0] _3025;
    wire [4:0] _3007;
    wire [4:0] _3008;
    wire [4:0] _3002;
    wire [4:0] _3003;
    wire [4:0] _3009;
    reg [4:0] _3012;
    wire [4:0] _36;
    wire _3026;
    wire _3027;
    reg [7:0] _3028;
    wire [4:0] _3021;
    wire [4:0] _3022;
    wire [4:0] _37;
    reg [4:0] _3006;
    reg [7:0] _3215;
    wire [7:0] _38;
    wire [7:0] _7878;
    wire [7:0] _7872;
    wire [7:0] _7871;
    wire [7:0] _7870;
    wire [7:0] _7869;
    wire [7:0] _7868;
    wire [2:0] _3755;
    wire _3756;
    wire _3757;
    wire [47:0] _3754;
    reg [47:0] _3758;
    wire [2:0] _3749;
    wire _3750;
    wire _3751;
    reg [47:0] _3752;
    wire [2:0] _3743;
    wire _3744;
    wire _3745;
    reg [47:0] _3746;
    wire [2:0] _3737;
    wire _3738;
    wire _3739;
    reg [47:0] _3740;
    wire [2:0] _3731;
    wire _3732;
    wire _3733;
    reg [47:0] _3734;
    wire [2:0] _3725;
    wire _3726;
    wire _3727;
    reg [47:0] _3728;
    wire [2:0] _3719;
    wire _3720;
    wire _3721;
    reg [47:0] _3722;
    wire [2:0] _3224;
    wire [2:0] _3225;
    wire [2:0] _39;
    reg [2:0] _3222;
    wire _3714;
    wire _3715;
    wire [1:0] _2922;
    wire [1:0] _2924;
    wire [2:0] _3694;
    wire [28:0] _3233;
    wire [28:0] _3235;
    wire [28:0] _3236;
    wire [2:0] _3229;
    wire _3231;
    wire [28:0] _3237;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3691;
    wire [2:0] _3255;
    wire _3251;
    wire _3252;
    wire _3249;
    wire _3253;
    wire [2:0] _3256;
    wire _3246;
    wire _3247;
    wire _3244;
    wire _3243;
    wire _3245;
    wire _3248;
    wire [2:0] _3258;
    wire _3239;
    wire [2:0] _3259;
    wire [2:0] _41;
    reg [2:0] _3242;
    wire _3682;
    wire [2:0] _3684;
    wire [2:0] _3276;
    wire _3272;
    wire _3273;
    wire _3270;
    wire _3274;
    wire [2:0] _3277;
    wire _3267;
    wire _3268;
    wire _3265;
    wire _3264;
    wire _3266;
    wire _3269;
    wire [2:0] _3279;
    wire _3260;
    wire [2:0] _3280;
    wire [2:0] _42;
    reg [2:0] _3263;
    wire _3679;
    wire [2:0] _3681;
    wire [2:0] _3685;
    wire [2:0] _3297;
    wire _3293;
    wire _3294;
    wire _3291;
    wire _3295;
    wire [2:0] _3298;
    wire _3288;
    wire _3289;
    wire _3286;
    wire _3285;
    wire _3287;
    wire _3290;
    wire [2:0] _3300;
    wire _3281;
    wire [2:0] _3301;
    wire [2:0] _43;
    reg [2:0] _3284;
    wire _3675;
    wire [2:0] _3677;
    wire [2:0] _3318;
    wire _3314;
    wire _3315;
    wire _3312;
    wire _3316;
    wire [2:0] _3319;
    wire _3309;
    wire _3310;
    wire _3307;
    wire _3306;
    wire _3308;
    wire _3311;
    wire [2:0] _3321;
    wire _3302;
    wire [2:0] _3322;
    wire [2:0] _44;
    reg [2:0] _3305;
    wire _3672;
    wire [2:0] _3674;
    wire [2:0] _3678;
    wire [2:0] _3686;
    wire [2:0] _3339;
    wire _3335;
    wire _3336;
    wire _3333;
    wire _3337;
    wire [2:0] _3340;
    wire _3330;
    wire _3331;
    wire _3328;
    wire _3327;
    wire _3329;
    wire _3332;
    wire [2:0] _3342;
    wire _3323;
    wire [2:0] _3343;
    wire [2:0] _45;
    reg [2:0] _3326;
    wire _3667;
    wire [2:0] _3669;
    wire [2:0] _3360;
    wire _3356;
    wire _3357;
    wire _3354;
    wire _3358;
    wire [2:0] _3361;
    wire _3351;
    wire _3352;
    wire _3349;
    wire _3348;
    wire _3350;
    wire _3353;
    wire [2:0] _3363;
    wire _3344;
    wire [2:0] _3364;
    wire [2:0] _46;
    reg [2:0] _3347;
    wire _3664;
    wire [2:0] _3666;
    wire [2:0] _3670;
    wire [2:0] _3381;
    wire _3377;
    wire _3378;
    wire _3375;
    wire _3379;
    wire [2:0] _3382;
    wire _3372;
    wire _3373;
    wire _3370;
    wire _3369;
    wire _3371;
    wire _3374;
    wire [2:0] _3384;
    wire _3365;
    wire [2:0] _3385;
    wire [2:0] _47;
    reg [2:0] _3368;
    wire _3660;
    wire [2:0] _3662;
    wire [2:0] _3402;
    wire _3398;
    wire _3399;
    wire _3396;
    wire _3400;
    wire [2:0] _3403;
    wire _3393;
    wire _3394;
    wire _3391;
    wire _3390;
    wire _3392;
    wire _3395;
    wire [2:0] _3405;
    wire _3386;
    wire [2:0] _3406;
    wire [2:0] _48;
    reg [2:0] _3389;
    wire _3657;
    wire [2:0] _3659;
    wire [2:0] _3663;
    wire [2:0] _3671;
    wire [2:0] _3687;
    wire _3652;
    wire _3651;
    wire _3653;
    wire _3649;
    wire _3648;
    wire _3650;
    wire _3654;
    wire _3645;
    wire _3644;
    wire _3646;
    wire _3642;
    wire _3641;
    wire _3643;
    wire _3647;
    wire _3655;
    wire [2:0] _3688;
    wire [2:0] _3425;
    wire _3421;
    wire _3422;
    wire _3419;
    wire _3423;
    wire [2:0] _3426;
    wire _3416;
    wire _3417;
    wire _3415;
    wire _3418;
    wire [2:0] _3428;
    wire _3409;
    wire [2:0] _3414;
    wire _3407;
    wire [2:0] _3429;
    wire [2:0] _49;
    reg [2:0] _3412;
    wire _3630;
    wire _3629;
    wire _3631;
    wire [2:0] _3633;
    wire [2:0] _3447;
    wire _3443;
    wire _3444;
    wire _3441;
    wire _3445;
    wire [2:0] _3448;
    wire _3438;
    wire _3439;
    wire _3437;
    wire _3440;
    wire [2:0] _3450;
    wire _3431;
    wire [2:0] _3436;
    wire _3430;
    wire [2:0] _3451;
    wire [2:0] _50;
    reg [2:0] _3434;
    wire _3625;
    wire _3624;
    wire _3626;
    wire [2:0] _3628;
    wire _3634;
    wire [2:0] _3635;
    wire [2:0] _3469;
    wire _3465;
    wire _3466;
    wire _3463;
    wire _3467;
    wire [2:0] _3470;
    wire _3460;
    wire _3461;
    wire _3459;
    wire _3462;
    wire [2:0] _3472;
    wire _3453;
    wire [2:0] _3458;
    wire _3452;
    wire [2:0] _3473;
    wire [2:0] _51;
    reg [2:0] _3456;
    wire _3618;
    wire _3617;
    wire _3619;
    wire [2:0] _3621;
    wire [2:0] _3491;
    wire _3487;
    wire _3488;
    wire _3485;
    wire _3489;
    wire [2:0] _3492;
    wire _3482;
    wire _3483;
    wire _3481;
    wire _3484;
    wire [2:0] _3494;
    wire _3475;
    wire [2:0] _3480;
    wire _3474;
    wire [2:0] _3495;
    wire [2:0] _52;
    reg [2:0] _3478;
    wire _3613;
    wire _3612;
    wire _3614;
    wire [2:0] _3616;
    wire _3622;
    wire [2:0] _3623;
    wire _3636;
    wire [2:0] _3637;
    wire [2:0] _3513;
    wire _3509;
    wire _3510;
    wire _3507;
    wire _3511;
    wire [2:0] _3514;
    wire _3504;
    wire _3505;
    wire _3503;
    wire _3506;
    wire [2:0] _3516;
    wire _3497;
    wire [2:0] _3502;
    wire _3496;
    wire [2:0] _3517;
    wire [2:0] _53;
    reg [2:0] _3500;
    wire _3604;
    wire _3603;
    wire _3605;
    wire [2:0] _3607;
    wire [2:0] _3535;
    wire _3531;
    wire _3532;
    wire _3529;
    wire _3533;
    wire [2:0] _3536;
    wire _3526;
    wire _3527;
    wire _3525;
    wire _3528;
    wire [2:0] _3538;
    wire _3519;
    wire [2:0] _3524;
    wire _3518;
    wire [2:0] _3539;
    wire [2:0] _54;
    reg [2:0] _3522;
    wire _3599;
    wire _3598;
    wire _3600;
    wire [2:0] _3602;
    wire _3608;
    wire [2:0] _3609;
    wire [2:0] _3557;
    wire _3553;
    wire _3554;
    wire _3551;
    wire _3555;
    wire [2:0] _3558;
    wire _3548;
    wire _3549;
    wire _3547;
    wire _3550;
    wire [2:0] _3560;
    wire _3541;
    wire [2:0] _3546;
    wire _3540;
    wire [2:0] _3561;
    wire [2:0] _55;
    reg [2:0] _3544;
    wire _3592;
    wire _3591;
    wire _3593;
    wire [2:0] _3595;
    wire [2:0] _3579;
    wire _3575;
    wire _3576;
    wire _3573;
    wire _3577;
    wire [2:0] _3580;
    wire _3570;
    wire _3571;
    wire _3569;
    wire _3572;
    wire [2:0] _3582;
    wire _3563;
    wire [2:0] _3568;
    wire _3562;
    wire [2:0] _3583;
    wire [2:0] _56;
    reg [2:0] _3566;
    wire _3587;
    wire _3586;
    wire _3588;
    wire [2:0] _3590;
    wire _3596;
    wire [2:0] _3597;
    wire _3610;
    wire [2:0] _3611;
    wire _3638;
    wire [2:0] _3639;
    wire [2:0] _3640;
    wire [2:0] _3689;
    wire [2:0] _3584;
    wire _3690;
    wire [28:0] _3693;
    wire [31:0] _3695;
    wire [47:0] _3696;
    reg [47:0] _3699;
    wire [47:0] _57;
    reg [47:0] _3716;
    wire [2:0] _3709;
    wire [2:0] _3710;
    wire [2:0] _58;
    reg [2:0] _3707;
    reg [47:0] _3759;
    wire [47:0] _59;
    wire [7:0] _7867;
    wire [2:0] _7866;
    reg [7:0] _7873;
    wire [7:0] _7875;
    wire [7:0] _7864;
    wire [7:0] _7863;
    wire [7:0] _7862;
    wire [31:0] _61;
    wire _3760;
    wire _3761;
    wire [31:0] _3763;
    wire [31:0] _62;
    wire [7:0] _7861;
    wire [1:0] _7860;
    reg [7:0] _7865;
    wire [5:0] _7854;
    wire [7:0] _7855;
    wire [7:0] _7853;
    wire [7:0] _7851;
    wire [15:0] _63;
    wire [7:0] _7850;
    wire [7:0] _64;
    wire [3:0] _7848;
    wire [7:0] _7849;
    wire [7:0] _7846;
    wire [3:0] _7844;
    wire [7:0] _7845;
    wire [23:0] _3767;
    wire [23:0] _65;
    wire [7:0] _7842;
    wire [7:0] _7841;
    wire [7:0] _7840;
    wire [7:0] _7839;
    wire [7:0] _7838;
    wire [7:0] _3803;
    wire _3799;
    wire _3800;
    wire _3791;
    wire _3788;
    wire _3789;
    wire _3785;
    wire _3782;
    wire _3783;
    wire _3784;
    wire _3786;
    wire _3790;
    wire _3792;
    wire _3778;
    wire _3793;
    wire _3794;
    wire _3801;
    wire [7:0] _3804;
    wire [7:0] _3806;
    wire [7:0] _66;
    reg [7:0] _3797;
    wire [7:0] _3845;
    wire _3841;
    wire _3842;
    wire _3833;
    wire _3830;
    wire _3831;
    wire _3827;
    wire _3824;
    wire _3825;
    wire _3826;
    wire _3828;
    wire _3832;
    wire _3834;
    wire _3777;
    wire _3819;
    wire _3820;
    wire _3835;
    wire _3836;
    wire _3843;
    wire [7:0] _3846;
    wire [7:0] _3848;
    wire [7:0] _67;
    reg [7:0] _3839;
    wire [7:0] _3891;
    wire _3887;
    wire _3888;
    wire _3881;
    wire _3882;
    wire _3889;
    wire [7:0] _3892;
    wire [7:0] _3894;
    wire [7:0] _68;
    reg [7:0] _3885;
    wire [7:0] _3904;
    wire _3900;
    wire _3901;
    wire _3902;
    wire [7:0] _3905;
    wire [7:0] _3907;
    wire [7:0] _69;
    reg [7:0] _3898;
    wire [7:0] _3936;
    wire _3932;
    wire _3933;
    wire _3934;
    wire [7:0] _3937;
    wire _3921;
    wire _3920;
    wire _3922;
    wire _3923;
    wire _70;
    reg _3770;
    wire [7:0] _3939;
    wire [7:0] _71;
    reg [7:0] _3930;
    wire [39:0] _3940;
    wire [39:0] _72;
    wire [7:0] _7837;
    wire [3:0] _7836;
    reg [7:0] _7857;
    wire [7:0] _7833;
    wire [6:0] _73;
    wire [7:0] _7831;
    wire [7:0] _7830;
    wire [4:0] _7827;
    wire _7825;
    wire [7:0] _7828;
    wire [7:0] _7824;
    wire [7:0] _7823;
    wire [7:0] _7822;
    wire [7:0] _7821;
    wire _3996;
    wire _3958;
    wire _3992;
    wire _3997;
    wire _3999;
    wire _74;
    reg _3995;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7820;
    wire [3:0] _4008;
    wire _4010;
    wire [7:0] _4011;
    wire [7:0] _4012;
    wire [7:0] _78;
    reg [7:0] _2756;
    wire [3:0] _4013;
    wire _4015;
    wire [7:0] _4016;
    wire [7:0] _4017;
    wire [7:0] _79;
    reg [7:0] _2759;
    wire [3:0] _4018;
    wire _4020;
    wire [7:0] _4021;
    wire [7:0] _4022;
    wire [7:0] _80;
    reg [7:0] _2762;
    wire [3:0] _7818;
    reg [7:0] _7834;
    wire [7:0] _7816;
    wire [2:0] _4074;
    wire [2:0] _4044;
    wire [2:0] _4045;
    wire [2:0] _4075;
    wire [2:0] _4077;
    wire [2:0] _4079;
    wire [2:0] _81;
    reg [2:0] _4041;
    wire [7:0] _4138;
    wire [2:0] _4131;
    wire [2:0] _4101;
    wire [2:0] _4102;
    wire [2:0] _4132;
    wire [2:0] _4134;
    wire [2:0] _4136;
    wire [2:0] _82;
    reg [2:0] _4098;
    wire [7:0] _4137;
    wire [15:0] _4139;
    wire [15:0] _83;
    wire [7:0] _7815;
    wire [7:0] _7814;
    wire [7:0] _7813;
    wire [23:0] _4144;
    wire [23:0] _4156;
    wire [3:0] _4152;
    wire _4154;
    wire _4150;
    wire _4148;
    wire _4151;
    wire _4155;
    wire [23:0] _4157;
    wire [23:0] _4158;
    wire [23:0] _4159;
    wire [23:0] _84;
    reg [23:0] _4145;
    wire [7:0] _7812;
    wire [31:0] _4160;
    wire [31:0] _4161;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7811;
    wire [5:0] _87;
    wire [7:0] _7810;
    wire [2:0] _4234;
    wire [2:0] _4236;
    wire [2:0] _88;
    reg [2:0] _4233;
    wire [2:0] _89;
    wire _4229;
    wire [2:0] _4219;
    wire [2:0] _4216;
    wire [2:0] _4220;
    wire [2:0] _4212;
    wire [2:0] _4213;
    wire [2:0] _4221;
    wire _4204;
    wire _4197;
    wire _4198;
    wire _4199;
    wire _4200;
    wire _4205;
    wire _4206;
    wire _4192;
    wire _4193;
    wire _4194;
    wire _4189;
    wire _4190;
    wire _4244;
    wire _4246;
    wire [1:0] _4248;
    wire _4241;
    wire _4243;
    wire [1:0] _4250;
    wire [1:0] _4251;
    wire [1:0] _90;
    reg [1:0] _4186;
    wire _4187;
    wire _4188;
    wire _4191;
    wire _4195;
    wire _91;
    reg _1556;
    wire _4180;
    wire _4179;
    wire _4181;
    wire _4177;
    wire _4174;
    wire _4169;
    wire _4170;
    wire _4171;
    wire _4172;
    wire _4175;
    wire [1:0] _1622;
    wire [1:0] _1621;
    wire _1623;
    wire _4254;
    wire _1536;
    wire _1537;
    wire _4255;
    wire _92;
    reg _1598;
    wire _4176;
    wire _4178;
    wire _4182;
    wire _4166;
    wire _4165;
    wire _4167;
    wire _4183;
    wire _4196;
    wire _4207;
    wire [2:0] _4222;
    wire _4224;
    wire _4225;
    wire _4230;
    wire _4262;
    wire _4258;
    wire _4257;
    wire _4259;
    wire _4260;
    wire _93;
    reg _3943;
    wire _4264;
    wire _94;
    reg _4228;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1496;
    wire [7:0] _1493;
    wire _3925;
    wire _3926;
    wire _4265;
    wire _4266;
    wire _98;
    reg _1488;
    wire _1484;
    wire _1485;
    wire _3924;
    wire _3927;
    wire _4268;
    wire _4270;
    wire _99;
    reg _2933;
    wire _100;
    wire _3895;
    wire _4275;
    wire _4277;
    wire _101;
    reg _4273;
    wire _102;
    wire _4278;
    wire f_pkt_drop1;
    wire _103;
    wire _4280;
    wire f_pkt_drop0;
    wire _104;
    wire _4287;
    wire _4285;
    wire _3879;
    wire _3872;
    wire _3880;
    wire _3817;
    wire _3813;
    wire _3818;
    wire _4282;
    wire _105;
    wire _4283;
    wire _4284;
    wire _4286;
    wire _4288;
    wire _4290;
    wire _4292;
    wire _106;
    reg _2930;
    wire _107;
    wire [7:0] _7808;
    wire _4294;
    wire [7:0] _4295;
    wire [7:0] _4296;
    wire [7:0] _108;
    reg [7:0] _2753;
    wire [7:0] _7807;
    wire [7:0] _7805;
    wire _109;
    wire _110;
    wire _111;
    wire _7802;
    wire _112;
    wire _7801;
    wire _2894;
    wire _2895;
    wire _113;
    wire _4306;
    wire _4305;
    wire _4307;
    wire _4308;
    wire _4310;
    wire _4299;
    wire _4298;
    wire _4300;
    wire _4301;
    wire _114;
    reg _4304;
    wire _4312;
    wire _4314;
    wire _115;
    reg _2968;
    wire [3:0] _4331;
    wire [3:0] _4329;
    wire [3:0] _4332;
    wire _3703;
    wire [2:0] _4320;
    wire _4322;
    wire _4318;
    wire _4319;
    wire _4323;
    wire _4326;
    wire _116;
    reg _3702;
    wire _3704;
    wire _3217;
    wire _3218;
    wire _3219;
    wire _4327;
    wire [3:0] _4333;
    reg [3:0] _4336;
    wire [3:0] _117;
    wire _2962;
    wire _2963;
    wire [4:0] _4340;
    wire [3:0] _4337;
    wire _4339;
    wire [4:0] _4341;
    wire [4:0] _4342;
    wire [4:0] _118;
    reg [4:0] _2955;
    wire [5:0] _2956;
    wire _2957;
    wire _2958;
    wire _2952;
    wire _2959;
    wire [4:0] _4347;
    wire _4346;
    wire [5:0] _4348;
    wire [3:0] _4343;
    wire _4345;
    wire [5:0] _4349;
    wire [5:0] _4350;
    wire [5:0] _119;
    reg [5:0] _2943;
    wire [4:0] _2944;
    wire _2946;
    wire [4:0] _2948;
    wire [5:0] _2949;
    wire _2950;
    wire _2951;
    wire _2960;
    wire _2964;
    wire _2965;
    wire _2969;
    wire _120;
    wire _4355;
    wire _4357;
    wire _4353;
    wire _4359;
    wire _4360;
    wire _4361;
    wire _4351;
    wire _4362;
    wire _4364;
    wire _121;
    reg _2899;
    wire _122;
    wire [1:0] _7734;
    wire [1:0] _7730;
    wire _7721;
    wire [1:0] _7723;
    wire _7720;
    wire [1:0] _7725;
    wire _7719;
    wire [1:0] _7727;
    wire [1:0] _7728;
    wire [7:0] _1475;
    wire _1477;
    wire _1468;
    wire [15:0] _1463;
    wire _1464;
    wire _1465;
    wire _1462;
    wire _1466;
    wire _1469;
    wire [3:0] _1459;
    wire _1461;
    wire _1470;
    wire _1457;
    wire _1453;
    wire _1454;
    wire _1451;
    wire _1455;
    wire _1458;
    wire _1449;
    wire [15:0] _1444;
    wire _1445;
    wire _1442;
    wire _1446;
    wire _1440;
    wire _1447;
    wire _1450;
    wire [1:0] _1439;
    reg _1471;
    wire _1438;
    wire _1472;
    wire [15:0] _1423;
    wire _1425;
    wire [16:0] _1418;
    wire [15:0] _1413;
    wire [15:0] _1411;
    wire [15:0] _1410;
    wire _1408;
    wire _1409;
    wire [15:0] _1412;
    wire [15:0] _1414;
    wire [16:0] _1415;
    wire [16:0] _1416;
    reg [16:0] _1419;
    wire _1420;
    wire _1421;
    wire [15:0] _1403;
    wire _1405;
    wire [13:0] _1395;
    wire [16:0] _1396;
    wire [15:0] _1392;
    wire [15:0] _1390;
    wire [15:0] _1389;
    wire _1387;
    wire _1388;
    wire [15:0] _1391;
    wire [15:0] _1393;
    wire [16:0] _1394;
    wire [16:0] _1397;
    reg [16:0] _1400;
    wire [16:0] _1385;
    wire _1401;
    wire _1402;
    wire _1406;
    wire _1422;
    wire [1:0] _1327;
    reg [15:0] _1382;
    wire _1384;
    wire _1426;
    wire [7:0] _1376;
    wire _1378;
    wire _1379;
    wire _1375;
    wire _1380;
    wire [7:0] _1369;
    wire [7:0] _1367;
    wire [7:0] _1368;
    wire [7:0] _1370;
    wire _1372;
    wire _1373;
    wire _1381;
    wire _1427;
    wire _1437;
    wire _1473;
    wire _1474;
    wire _1478;
    wire f_fire3;
    wire [7:0] _893;
    wire _895;
    wire _881;
    wire _877;
    wire _878;
    wire _875;
    wire _879;
    wire _882;
    wire [3:0] _872;
    wire _874;
    wire _883;
    wire _867;
    wire _863;
    wire _864;
    wire _861;
    wire _865;
    wire _868;
    wire _859;
    wire [15:0] _854;
    wire _855;
    wire _849;
    wire _856;
    wire _847;
    wire _857;
    wire _860;
    wire [1:0] _846;
    reg _884;
    wire _845;
    wire _885;
    wire [15:0] _745;
    wire _747;
    wire [15:0] _735;
    wire [15:0] _733;
    wire [15:0] _732;
    wire _730;
    wire _731;
    wire [15:0] _734;
    wire [15:0] _736;
    wire [16:0] _737;
    wire [16:0] _738;
    reg [16:0] _741;
    wire _742;
    wire _743;
    wire [15:0] _725;
    wire _727;
    wire [16:0] _718;
    wire [15:0] _470;
    wire [15:0] _465;
    wire [15:0] _464;
    wire _462;
    wire _463;
    wire [15:0] _466;
    wire [15:0] _471;
    wire [16:0] _472;
    wire [16:0] _719;
    reg [16:0] _722;
    wire [16:0] _452;
    wire _723;
    wire _724;
    wire _728;
    wire _744;
    wire [1:0] _438;
    reg [15:0] _448;
    wire _450;
    wire _748;
    wire [7:0] _432;
    wire _434;
    wire _435;
    wire _418;
    wire _436;
    wire [7:0] _411;
    wire [7:0] _409;
    wire [7:0] _410;
    wire [7:0] _412;
    wire _414;
    wire _7464;
    wire [127:0] _7465;
    wire [2:0] _7456;
    wire [2:0] _7458;
    wire [2:0] _7452;
    wire _7447;
    wire [2:0] _7449;
    wire [7:0] _2917;
    wire _2919;
    wire _2920;
    wire _2915;
    wire _2916;
    wire f_unexp_now;
    wire _4368;
    wire _4369;
    wire _4371;
    wire _4372;
    wire _4367;
    wire _4365;
    wire _4373;
    wire _123;
    reg _2912;
    wire _2913;
    wire [15:0] _7441;
    wire [15:0] _7437;
    wire [15:0] _7438;
    wire _7434;
    wire _7435;
    wire _7436;
    wire [15:0] _7439;
    wire _7431;
    wire _2660;
    wire _2661;
    wire _2658;
    wire _2662;
    wire _2014;
    wire [5:0] _4422;
    wire [5:0] _124;
    reg [5:0] f_pf_loc;
    wire [5:0] _4414;
    wire [5:0] _4413;
    wire [5:0] _4415;
    wire _4411;
    wire _4410;
    wire _4412;
    wire [5:0] _4416;
    wire [5:0] _4407;
    wire [5:0] _4406;
    wire [5:0] _4408;
    wire _4404;
    wire _4403;
    wire _4405;
    wire [5:0] _4409;
    wire _1431;
    wire _1430;
    wire _1432;
    wire _1433;
    wire _1434;
    wire [3:0] _1428;
    reg _1435;
    wire _1436;
    wire _4401;
    wire _4399;
    wire _4397;
    wire _753;
    wire _752;
    wire _754;
    wire _758;
    wire _759;
    wire [3:0] _750;
    reg _837;
    wire _838;
    wire _4396;
    wire _4398;
    wire _4400;
    wire _4402;
    wire [5:0] _4417;
    wire _4418;
    wire _4419;
    wire _4395;
    wire _4420;
    wire _4390;
    wire _4391;
    wire _4392;
    wire _4385;
    wire _4386;
    wire _4387;
    wire _4380;
    wire _4381;
    wire _4382;
    wire [5:0] _4389;
    wire [5:0] _4384;
    wire [5:0] _4379;
    wire [7:0] _1257;
    wire _1259;
    wire _1250;
    wire _1246;
    wire _1247;
    wire _1244;
    wire _1248;
    wire _1251;
    wire [3:0] _1241;
    wire _1243;
    wire _1252;
    wire _1239;
    wire _1235;
    wire _1236;
    wire _1233;
    wire _1237;
    wire _1240;
    wire _1231;
    wire [15:0] _1226;
    wire _1227;
    wire _1221;
    wire _1228;
    wire _1219;
    wire _1229;
    wire _1232;
    wire [1:0] _1218;
    reg _1253;
    wire _1217;
    wire _1254;
    wire _1210;
    wire _1209;
    wire _1211;
    wire _1212;
    wire _1213;
    wire [3:0] _1207;
    reg _1214;
    wire _1215;
    wire [15:0] _1202;
    wire _1204;
    wire [15:0] _1192;
    wire [15:0] _1190;
    wire [15:0] _1189;
    wire _1187;
    wire _1188;
    wire [15:0] _1191;
    wire [15:0] _1193;
    wire [16:0] _1194;
    wire [16:0] _1195;
    reg [16:0] _1198;
    wire _1199;
    wire _1200;
    wire [15:0] _1182;
    wire _1184;
    wire [16:0] _1175;
    wire [15:0] _1125;
    wire [15:0] _1120;
    wire [15:0] _1119;
    wire _1117;
    wire _1118;
    wire [15:0] _1121;
    wire [15:0] _1126;
    wire [16:0] _1127;
    wire [16:0] _1176;
    reg [16:0] _1179;
    wire [16:0] _1115;
    wire _1180;
    wire _1181;
    wire _1185;
    wire _1201;
    wire [1:0] _1111;
    reg [15:0] _1112;
    wire _1114;
    wire _1205;
    wire [7:0] _1105;
    wire _1107;
    wire _1108;
    wire _1104;
    wire _1109;
    wire [7:0] _1098;
    wire [7:0] _1096;
    wire [7:0] _1097;
    wire [7:0] _1099;
    wire _1101;
    wire _1102;
    wire _1110;
    wire _1206;
    wire _1216;
    wire _1255;
    wire _1256;
    wire _1260;
    wire f_fire2;
    wire [1:0] _1264;
    wire _927;
    wire f_valid3;
    wire [7:0] _917;
    wire f_valid2;
    wire [7:0] _911;
    wire [7:0] _905;
    wire [7:0] _899;
    wire [7:0] _900;
    wire [7:0] _906;
    wire [7:0] _912;
    wire [7:0] f_relevant;
    wire [7:0] _919;
    wire _921;
    wire _922;
    wire f_amb_now;
    wire _924;
    wire _928;
    wire [7:0] _891;
    wire [7:0] _4427;
    wire [7:0] _4428;
    wire _4424;
    wire [7:0] _4426;
    wire _4423;
    wire [7:0] _4429;
    wire [7:0] _4431;
    wire [7:0] _125;
    reg [7:0] _890;
    wire [7:0] f_multi_eff;
    wire [7:0] _1091;
    wire _1093;
    wire _1084;
    wire _1080;
    wire _1081;
    wire _1078;
    wire _1082;
    wire _1085;
    wire [15:0] _869;
    wire _4436;
    wire _4435;
    wire _4437;
    wire _4434;
    wire _4438;
    wire _4433;
    wire _4439;
    wire [14:0] _4432;
    wire [15:0] _4440;
    wire [15:0] _126;
    reg [15:0] _871;
    wire [3:0] _1075;
    wire _1077;
    wire _1086;
    wire _1073;
    wire _1069;
    wire _1070;
    wire _1067;
    wire _1071;
    wire _1074;
    wire _1065;
    wire [15:0] _1060;
    wire _1061;
    wire _1055;
    wire _1062;
    wire _1053;
    wire _1063;
    wire _1066;
    wire [1:0] _1052;
    reg _1087;
    wire [1:0] _4441;
    wire [1:0] _4442;
    wire [1:0] _127;
    reg [1:0] _842;
    wire _844;
    wire _1051;
    wire _1088;
    wire _4446;
    wire _4444;
    wire _4447;
    wire _4449;
    wire _4451;
    wire _128;
    reg _836;
    wire [7:0] _4955;
    wire _4956;
    wire [7:0] _4921;
    wire [7:0] _4922;
    wire [15:0] _4923;
    wire [15:0] _4917;
    wire [14:0] _4915;
    wire [15:0] _4916;
    wire [15:0] _4918;
    wire [14:0] _4912;
    wire [15:0] _4913;
    wire [14:0] _4905;
    wire [15:0] _4906;
    wire [15:0] _4908;
    wire [14:0] _4902;
    wire [15:0] _4903;
    wire [14:0] _4895;
    wire [15:0] _4896;
    wire [15:0] _4898;
    wire [14:0] _4892;
    wire [15:0] _4893;
    wire [14:0] _4885;
    wire [15:0] _4886;
    wire [15:0] _4888;
    wire [14:0] _4882;
    wire [15:0] _4883;
    wire [14:0] _4875;
    wire [15:0] _4876;
    wire [15:0] _4878;
    wire [14:0] _4872;
    wire [15:0] _4873;
    wire [14:0] _4865;
    wire [15:0] _4866;
    wire [15:0] _4868;
    wire [14:0] _4862;
    wire [15:0] _4863;
    wire [14:0] _4855;
    wire [15:0] _4856;
    wire [15:0] _4858;
    wire [14:0] _4852;
    wire [15:0] _4853;
    wire [14:0] _4845;
    wire [15:0] _4846;
    wire [15:0] _4848;
    wire [14:0] _4842;
    wire [15:0] _4843;
    wire [15:0] _4838;
    wire [15:0] _4839;
    wire _4840;
    wire [15:0] _4849;
    wire _4850;
    wire [15:0] _4859;
    wire _4860;
    wire [15:0] _4869;
    wire _4870;
    wire [15:0] _4879;
    wire _4880;
    wire [15:0] _4889;
    wire _4890;
    wire [15:0] _4899;
    wire _4900;
    wire [15:0] _4909;
    wire _4910;
    wire [15:0] _4919;
    wire [7:0] _4833;
    wire [6:0] _4830;
    wire [7:0] _4832;
    wire [7:0] _4834;
    wire [6:0] _4827;
    wire [7:0] _4829;
    wire [6:0] _4820;
    wire [7:0] _4822;
    wire [7:0] _4824;
    wire [6:0] _4817;
    wire [7:0] _4819;
    wire [6:0] _4810;
    wire [7:0] _4812;
    wire [7:0] _4814;
    wire [6:0] _4807;
    wire [7:0] _4809;
    wire [6:0] _4800;
    wire [7:0] _4802;
    wire [7:0] _4804;
    wire [6:0] _4797;
    wire [7:0] _4799;
    wire [6:0] _4790;
    wire [7:0] _4792;
    wire [7:0] _4794;
    wire [6:0] _4787;
    wire [7:0] _4789;
    wire [6:0] _4780;
    wire [7:0] _4782;
    wire [7:0] _4784;
    wire [6:0] _4777;
    wire [7:0] _4779;
    wire [6:0] _4770;
    wire [7:0] _4772;
    wire [7:0] _4774;
    wire [6:0] _4767;
    wire [7:0] _4769;
    wire [6:0] _4760;
    wire [7:0] _4762;
    wire [7:0] _4764;
    wire [6:0] _4757;
    wire [7:0] _4759;
    reg [7:0] _4753;
    wire _4473;
    wire [7:0] _4754;
    wire [7:0] _4472;
    wire [7:0] _4755;
    wire _4756;
    wire [7:0] _4765;
    wire _4766;
    wire [7:0] _4775;
    wire _4776;
    wire [7:0] _4785;
    wire _4786;
    wire [7:0] _4795;
    wire _4796;
    wire [7:0] _4805;
    wire _4806;
    wire [7:0] _4815;
    wire _4816;
    wire [7:0] _4825;
    wire _4826;
    wire [7:0] _4835;
    wire [15:0] _4836;
    wire _4466;
    wire [15:0] _4469;
    wire _4927;
    wire [15:0] _4929;
    wire [15:0] _4925;
    wire [15:0] _4930;
    wire [15:0] _129;
    reg [15:0] _3766;
    wire _4946;
    wire _4942;
    wire _4940;
    wire _4941;
    wire _4943;
    wire _4938;
    wire _4944;
    wire _4948;
    wire _4950;
    wire _130;
    reg _4464;
    wire [15:0] _4470;
    reg [15:0] _4924;
    wire _4954;
    wire _4952;
    wire _4957;
    wire _4457;
    reg _4460;
    wire _4456;
    wire _4461;
    wire _4958;
    wire [1:0] _4452;
    wire _4454;
    wire _4455;
    wire _4960;
    wire _131;
    reg _832;
    wire [15:0] _4975;
    wire [15:0] _4983;
    wire _4985;
    wire _4962;
    wire _4986;
    wire _4988;
    wire _4989;
    wire _4990;
    wire _4991;
    wire _4993;
    wire _4995;
    wire _132;
    reg _829;
    wire [2:0] _4999;
    wire [3:0] _4996;
    wire _4998;
    wire [2:0] _5000;
    wire [2:0] _5001;
    wire [2:0] _133;
    reg [2:0] _822;
    wire [1:0] _823;
    wire _825;
    wire _826;
    wire _833;
    wire _5009;
    wire _5010;
    wire [4:0] _5005;
    wire _5007;
    wire _5002;
    wire _5004;
    wire _5008;
    wire _5011;
    wire [7:0] _5012;
    wire [7:0] _5013;
    wire [7:0] _134;
    reg [7:0] _4981;
    wire _5021;
    wire _5022;
    wire [4:0] _5017;
    wire _5019;
    wire _5014;
    wire _5016;
    wire _5020;
    wire _5023;
    wire [7:0] _5024;
    wire [7:0] _5025;
    wire [7:0] _135;
    reg [7:0] _4978;
    wire [15:0] _4982;
    wire _5033;
    wire _5034;
    wire [4:0] _5029;
    wire _5031;
    wire _5026;
    wire _5028;
    wire _5032;
    wire _5035;
    wire [7:0] _5036;
    wire [7:0] _5037;
    wire [7:0] _136;
    reg [7:0] _4973;
    wire _5045;
    wire _5046;
    wire [4:0] _5041;
    wire _5043;
    wire _5038;
    wire _5040;
    wire _5044;
    wire _5047;
    wire [7:0] _5048;
    wire [7:0] _5049;
    wire [7:0] _137;
    reg [7:0] _4970;
    wire [15:0] _4974;
    wire [15:0] _5088;
    wire [15:0] _5089;
    wire [15:0] _5090;
    wire _5092;
    wire _5063;
    wire _5064;
    wire _5066;
    wire _5067;
    wire _5068;
    wire _5069;
    wire _5071;
    wire _138;
    reg g_crc_bad;
    wire _5065;
    wire _5082;
    wire [5:0] _5080;
    wire _5081;
    wire _5083;
    wire _5084;
    wire _5085;
    wire _5086;
    wire _5087;
    wire _5075;
    wire _5073;
    wire _5072;
    wire _5074;
    wire _5076;
    wire _139;
    reg g_resid_chk;
    wire _5093;
    wire _5095;
    wire _5097;
    wire _140;
    reg _819;
    wire _5101;
    wire _5099;
    wire _5102;
    wire _5104;
    wire _5106;
    wire _141;
    reg _811;
    wire [15:0] _5121;
    wire [15:0] _5129;
    wire _5131;
    wire _5108;
    wire _5132;
    wire _5134;
    wire _5135;
    wire _5136;
    wire _5137;
    wire _5139;
    wire _5141;
    wire _142;
    reg _808;
    wire _5149;
    wire _5150;
    wire [4:0] _5145;
    wire _5147;
    wire _5142;
    wire _5144;
    wire _5148;
    wire _5151;
    wire [7:0] _5152;
    wire [7:0] _5153;
    wire [7:0] _143;
    reg [7:0] _5127;
    wire _5161;
    wire _5162;
    wire [4:0] _5157;
    wire _5159;
    wire _5154;
    wire _5156;
    wire _5160;
    wire _5163;
    wire [7:0] _5164;
    wire [7:0] _5165;
    wire [7:0] _144;
    reg [7:0] _5124;
    wire [15:0] _5128;
    wire _5173;
    wire _5174;
    wire [4:0] _5169;
    wire _5171;
    wire _5166;
    wire _5168;
    wire _5172;
    wire _5175;
    wire [7:0] _5176;
    wire [7:0] _5177;
    wire [7:0] _145;
    reg [7:0] _5119;
    wire _5185;
    wire _5186;
    wire [4:0] _5181;
    wire _5183;
    wire _5178;
    wire _5180;
    wire _5184;
    wire _5187;
    wire [7:0] _5188;
    wire [7:0] _5189;
    wire [7:0] _146;
    reg [7:0] _5116;
    wire [15:0] _5120;
    wire [15:0] _5228;
    wire [15:0] _5229;
    wire [15:0] _5230;
    wire _5232;
    wire _5203;
    wire _5204;
    wire _5206;
    wire _5207;
    wire _5208;
    wire _5209;
    wire _5211;
    wire _147;
    reg g_crc_bad_0;
    wire _5205;
    wire _5222;
    wire _5221;
    wire _5223;
    wire _5224;
    wire _5225;
    wire _5226;
    wire _5227;
    wire _5215;
    wire _5213;
    wire _5212;
    wire _5214;
    wire _5216;
    wire _148;
    reg g_resid_chk_0;
    wire _5233;
    wire _5235;
    wire _5237;
    wire _149;
    reg _805;
    wire _5239;
    wire [7:0] _5240;
    wire [7:0] _5241;
    wire [7:0] _150;
    reg [7:0] _795;
    wire [6:0] _796;
    wire [6:0] _792;
    wire _797;
    wire _790;
    wire _788;
    wire _786;
    wire _784;
    wire _782;
    wire _780;
    wire _778;
    wire _777;
    wire _779;
    wire _781;
    wire _783;
    wire _785;
    wire _787;
    wire _789;
    wire f_flag6;
    wire [5:0] _775;
    wire [5:0] _5280;
    wire [5:0] _5278;
    wire [5:0] _5281;
    wire [5:0] _5274;
    wire [5:0] _5275;
    wire _5270;
    wire _5263;
    wire _5264;
    wire _5252;
    wire _5251;
    wire _5253;
    wire _5246;
    wire _5247;
    wire _5254;
    wire _5243;
    wire _5242;
    wire _5244;
    wire _5245;
    wire _5256;
    wire _151;
    reg _5250;
    wire _5265;
    wire _5262;
    wire _5266;
    wire _5259;
    wire _5260;
    wire _4933;
    wire _4931;
    wire _4932;
    wire _4934;
    reg _4937;
    wire _5257;
    wire _5258;
    wire _5261;
    wire _5267;
    wire _152;
    wire _5271;
    wire _5269;
    wire _5272;
    wire [5:0] _5283;
    reg [5:0] _5286;
    wire [5:0] f_rx_rc;
    wire _3017;
    wire _3018;
    wire _5288;
    wire _4315;
    wire _4316;
    wire _5289;
    wire _5292;
    wire _154;
    reg _3015;
    wire _3019;
    wire _2999;
    wire _2997;
    wire _5299;
    wire _5295;
    wire _5293;
    wire _5294;
    wire _5296;
    wire _5300;
    wire f_rx_push;
    wire _2998;
    wire _3000;
    wire _5276;
    wire [5:0] _5282;
    wire [5:0] _5301;
    reg [5:0] _5304;
    wire [5:0] f_rx_used;
    wire _776;
    wire _772;
    wire [6:0] _5324;
    wire [7:0] _5325;
    wire [3:0] _5320;
    wire [7:0] _5321;
    wire [5:0] _5317;
    wire [7:0] _5318;
    wire [6:0] _5314;
    wire [7:0] _5315;
    wire [1:0] _2725;
    wire _2718;
    wire [1:0] _2726;
    reg [7:0] _5323;
    wire [7:0] _5326;
    wire _5312;
    wire _5311;
    wire _5310;
    wire _5309;
    wire _5308;
    wire _5307;
    wire _5306;
    wire _5305;
    wire [7:0] _5313;
    wire [7:0] _4750;
    reg [7:0] _5327;
    wire [7:0] _5328;
    wire [7:0] _157;
    reg [7:0] f_tx_sr;
    wire _768;
    wire [7:0] _5329;
    wire _5333;
    wire [7:0] _5334;
    wire [7:0] _5335;
    wire [7:0] _158;
    reg [7:0] _5331;
    wire [7:0] _5356;
    wire _5340;
    wire [7:0] _5341;
    wire [7:0] _5342;
    wire [7:0] _159;
    reg [7:0] _5338;
    wire _5354;
    wire [7:0] _5357;
    wire [7:0] _5353;
    wire [1:0] _5349;
    wire [1:0] _5348;
    wire [1:0] _5350;
    wire [1:0] _5346;
    wire [1:0] _5345;
    wire [1:0] _5344;
    wire [1:0] _5343;
    reg [1:0] _5347;
    wire [1:0] _5351;
    reg [7:0] _5358;
    wire [7:0] _5359;
    wire [7:0] _160;
    reg [7:0] _762;
    wire _764;
    wire f_tx_head_mark;
    wire _5366;
    wire _5368;
    wire _5363;
    wire _5361;
    wire _5364;
    wire _5365;
    wire _5369;
    wire _161;
    reg f_tx_last;
    wire _1044;
    wire _1043;
    wire _1045;
    wire _1046;
    wire _1047;
    wire [3:0] _1041;
    reg _1048;
    wire _1049;
    wire [15:0] _1036;
    wire _1038;
    wire [15:0] _1026;
    wire [15:0] _1024;
    wire [15:0] _1023;
    wire _1021;
    wire _1022;
    wire [15:0] _1025;
    wire [15:0] _1027;
    wire [16:0] _1028;
    wire [16:0] _1029;
    reg [16:0] _1032;
    wire _1033;
    wire _1034;
    wire [15:0] _1016;
    wire _1018;
    wire [16:0] _1009;
    wire [15:0] _959;
    wire [15:0] _954;
    wire [15:0] _953;
    wire _951;
    wire _952;
    wire [15:0] _955;
    wire [15:0] _960;
    wire [16:0] _961;
    wire [16:0] _1010;
    reg [16:0] _1013;
    wire [16:0] _949;
    wire _1014;
    wire _1015;
    wire _1019;
    wire _1035;
    wire [15:0] _5392;
    wire [15:0] _5386;
    wire _5382;
    wire _5383;
    wire _5384;
    wire [15:0] _5387;
    wire _5379;
    wire _5380;
    wire [15:0] _5393;
    wire [15:0] _5395;
    wire [15:0] _162;
    reg [15:0] _447;
    wire _1313;
    wire [2:0] _1315;
    wire _1310;
    wire [2:0] _1312;
    wire _1316;
    wire [2:0] _1317;
    wire _1305;
    wire [2:0] _1307;
    wire _1302;
    wire [2:0] _1304;
    wire _1308;
    wire [2:0] _1309;
    wire _1318;
    wire [2:0] _1319;
    wire _1295;
    wire [2:0] _1297;
    wire _1292;
    wire [2:0] _1294;
    wire _1298;
    wire [2:0] _1299;
    wire _1287;
    wire [2:0] _1289;
    wire [1:0] _5396;
    wire _5398;
    wire _5399;
    wire [127:0] _5400;
    wire [127:0] _163;
    reg [127:0] f_shadow3;
    wire [127:0] _1281;
    wire [7:0] _1282;
    wire [7:0] _1273;
    wire [7:0] _1272;
    wire _1270;
    wire _1271;
    wire [7:0] _1274;
    wire [7:0] _1283;
    wire _1284;
    wire [2:0] _1286;
    wire _1290;
    wire [2:0] _1291;
    wire _1300;
    wire [2:0] _1301;
    wire _1320;
    wire [2:0] _1321;
    reg [2:0] f_adjage3;
    wire _1166;
    wire [2:0] _1168;
    wire _1163;
    wire [2:0] _1165;
    wire _1169;
    wire [2:0] _1170;
    wire _1158;
    wire [2:0] _1160;
    wire _1155;
    wire [2:0] _1157;
    wire _1161;
    wire [2:0] _1162;
    wire _1171;
    wire [2:0] _1172;
    wire _1148;
    wire [2:0] _1150;
    wire _1145;
    wire [2:0] _1147;
    wire _1151;
    wire [2:0] _1152;
    wire _1140;
    wire [2:0] _1142;
    wire [7:0] _1135;
    wire [7:0] _1133;
    wire [1:0] _5401;
    wire _5403;
    wire _5404;
    wire [127:0] _5405;
    wire [127:0] _164;
    reg [127:0] f_shadow2;
    wire _5408;
    wire [127:0] _5409;
    wire [127:0] _5410;
    wire _5406;
    wire [127:0] _5411;
    wire [127:0] _165;
    reg [127:0] _393;
    wire [7:0] _1132;
    wire _1130;
    wire _1131;
    wire [7:0] _1134;
    wire [7:0] _1136;
    wire _1137;
    wire [2:0] _1139;
    wire _1143;
    wire [2:0] _1144;
    wire _1153;
    wire [2:0] _1154;
    wire _1173;
    wire [2:0] _1174;
    reg [2:0] f_adjage2;
    wire _1000;
    wire [2:0] _1002;
    wire _997;
    wire [2:0] _999;
    wire _1003;
    wire [2:0] _1004;
    wire _992;
    wire [2:0] _994;
    wire _989;
    wire [2:0] _991;
    wire _995;
    wire [2:0] _996;
    wire _1005;
    wire [2:0] _1006;
    wire _982;
    wire [2:0] _984;
    wire _979;
    wire [2:0] _981;
    wire _985;
    wire [2:0] _986;
    wire _974;
    wire [2:0] _976;
    wire [7:0] _969;
    wire [7:0] _967;
    wire [1:0] _5412;
    wire _5414;
    wire _5415;
    wire [127:0] _5416;
    wire [127:0] _166;
    reg [127:0] f_shadow1;
    wire _5419;
    wire [127:0] _5420;
    wire [127:0] _5421;
    wire _5417;
    wire [127:0] _5422;
    wire [127:0] _167;
    reg [127:0] _396;
    wire [7:0] _966;
    wire _964;
    wire _965;
    wire [7:0] _968;
    wire [7:0] _970;
    wire _971;
    wire [2:0] _973;
    wire _977;
    wire [2:0] _978;
    wire _987;
    wire [2:0] _988;
    wire _1007;
    wire [2:0] _1008;
    reg [2:0] f_adjage1;
    wire [2:0] _708;
    wire [2:0] _705;
    wire _5424;
    wire [2:0] _5426;
    wire _5423;
    wire [2:0] _5427;
    wire [2:0] _168;
    reg [2:0] f_tage0;
    wire _700;
    wire _701;
    wire _695;
    wire _702;
    wire _703;
    wire [2:0] _706;
    wire _692;
    wire _693;
    wire _691;
    wire _694;
    wire [2:0] _709;
    wire _688;
    wire _689;
    wire [2:0] _710;
    wire _686;
    wire [2:0] _711;
    wire [2:0] _682;
    wire [2:0] _679;
    wire _5429;
    wire [2:0] _5431;
    wire _5428;
    wire [2:0] _5432;
    wire [2:0] _169;
    reg [2:0] f_tage1;
    wire _674;
    wire _675;
    wire _669;
    wire _676;
    wire _677;
    wire [2:0] _680;
    wire _666;
    wire _667;
    wire _665;
    wire _668;
    wire [2:0] _683;
    wire _662;
    wire _663;
    wire [2:0] _684;
    wire _660;
    wire [2:0] _685;
    wire _712;
    wire [2:0] _713;
    wire [2:0] _654;
    wire [2:0] _651;
    wire _5434;
    wire [2:0] _5436;
    wire _5433;
    wire [2:0] _5437;
    wire [2:0] _170;
    reg [2:0] f_tage2;
    wire _646;
    wire _647;
    wire _641;
    wire _648;
    wire _649;
    wire [2:0] _652;
    wire _638;
    wire _639;
    wire _637;
    wire _640;
    wire [2:0] _655;
    wire _634;
    wire _635;
    wire [2:0] _656;
    wire _632;
    wire [2:0] _657;
    wire [2:0] _628;
    wire [2:0] _625;
    wire _5439;
    wire [2:0] _5441;
    wire _5438;
    wire [2:0] _5442;
    wire [2:0] _171;
    reg [2:0] f_tage3;
    wire _620;
    wire _621;
    wire _615;
    wire _622;
    wire _623;
    wire [2:0] _626;
    wire _612;
    wire _613;
    wire _611;
    wire _614;
    wire [2:0] _629;
    wire _608;
    wire _609;
    wire [2:0] _630;
    wire _606;
    wire [2:0] _631;
    wire _658;
    wire [2:0] _659;
    wire _714;
    wire [2:0] _715;
    wire [2:0] _598;
    wire [2:0] _595;
    wire _5444;
    wire [2:0] _5446;
    wire _5443;
    wire [2:0] _5447;
    wire [2:0] _172;
    reg [2:0] f_tage4;
    wire _590;
    wire _591;
    wire _585;
    wire _592;
    wire _593;
    wire [2:0] _596;
    wire _582;
    wire _583;
    wire _581;
    wire _584;
    wire [2:0] _599;
    wire _578;
    wire _579;
    wire [2:0] _600;
    wire _576;
    wire [2:0] _601;
    wire [2:0] _572;
    wire [2:0] _569;
    wire _5449;
    wire [2:0] _5451;
    wire _5448;
    wire [2:0] _5452;
    wire [2:0] _173;
    reg [2:0] f_tage5;
    wire _564;
    wire _565;
    wire _559;
    wire _566;
    wire _567;
    wire [2:0] _570;
    wire _556;
    wire _557;
    wire _555;
    wire _558;
    wire [2:0] _573;
    wire _552;
    wire _553;
    wire [2:0] _574;
    wire _550;
    wire [2:0] _575;
    wire _602;
    wire [2:0] _603;
    wire [2:0] _544;
    wire [2:0] _541;
    wire _5454;
    wire [2:0] _5456;
    wire _5453;
    wire [2:0] _5457;
    wire [2:0] _174;
    reg [2:0] f_tage6;
    wire _536;
    wire _537;
    wire _531;
    wire _538;
    wire _539;
    wire [2:0] _542;
    wire _528;
    wire _529;
    wire _527;
    wire _530;
    wire [2:0] _545;
    wire _524;
    wire _525;
    wire [2:0] _546;
    wire _522;
    wire [2:0] _547;
    wire [2:0] _518;
    wire [2:0] _515;
    wire _5459;
    wire [2:0] _5461;
    wire _5458;
    wire [2:0] _5462;
    wire [2:0] _175;
    reg [2:0] f_tage7;
    wire _496;
    wire _497;
    wire _491;
    wire _498;
    wire _513;
    wire [2:0] _516;
    wire _488;
    wire _489;
    wire _487;
    wire _490;
    wire [2:0] _519;
    wire _484;
    wire _485;
    wire [2:0] _520;
    wire [7:0] _480;
    wire [7:0] _478;
    wire [63:0] _5469;
    wire [63:0] _5468;
    wire [63:0] _5470;
    wire [63:0] _5467;
    wire [127:0] _5471;
    wire _5465;
    wire [127:0] _5466;
    wire [127:0] _5472;
    wire _5463;
    wire [127:0] _5473;
    wire [127:0] _176;
    reg [127:0] _399;
    wire [7:0] _477;
    wire _475;
    wire _476;
    wire [7:0] _479;
    wire [7:0] _481;
    wire _482;
    wire [2:0] _521;
    wire _548;
    wire [2:0] _549;
    wire _604;
    wire [2:0] _605;
    wire _716;
    wire [2:0] _717;
    reg [2:0] f_adjage0;
    reg [2:0] _5389;
    wire [2:0] _5391;
    wire [15:0] _7370;
    wire [15:0] _7367;
    wire _7363;
    wire _7364;
    wire [8:0] _510;
    wire _511;
    wire [5:0] _508;
    wire [5:0] _507;
    wire _509;
    wire [8:0] _502;
    wire [8:0] _5474;
    wire [8:0] _5475;
    wire [8:0] _5477;
    wire [8:0] _177;
    reg [8:0] _503;
    wire [2:0] _504;
    wire _506;
    wire [1:0] _500;
    reg f_tick;
    wire _7365;
    wire [15:0] _7368;
    wire [2:0] _5483;
    wire [2:0] _5484;
    wire [2:0] _5486;
    wire [2:0] _5487;
    wire [2:0] _178;
    reg [2:0] f_pf_got;
    wire [1:0] _7355;
    wire _7357;
    wire _7344;
    wire _2593;
    wire _2594;
    wire _2588;
    wire _2585;
    wire _2586;
    wire _2582;
    wire _2583;
    wire _7340;
    wire _7338;
    wire _2536;
    wire _2531;
    wire _5497;
    wire _5499;
    wire _179;
    reg _2524;
    wire _2520;
    wire _2526;
    wire _7315;
    wire _7316;
    wire _7317;
    wire [1:0] _7320;
    wire _7308;
    wire _7309;
    wire _7310;
    wire _7311;
    wire [1:0] _7313;
    wire [2:0] _7294;
    wire [2:0] _7291;
    wire _7287;
    wire _7285;
    wire _7286;
    wire _7288;
    wire [2:0] _7292;
    wire _7283;
    wire [2:0] _7295;
    wire _7296;
    wire [2:0] _7277;
    wire _7273;
    wire _7271;
    wire _7272;
    wire _7274;
    wire [2:0] _7278;
    wire _7269;
    wire [2:0] _7280;
    wire _7281;
    wire _7297;
    wire _7298;
    wire _7299;
    wire _7265;
    wire _7263;
    wire _7266;
    wire [15:0] _7258;
    wire _7259;
    wire _7256;
    wire _7260;
    wire _7254;
    wire _7255;
    wire _7261;
    wire _7267;
    wire _7300;
    wire [1:0] _7302;
    wire [1:0] _7304;
    wire [1:0] _7250;
    wire _7244;
    wire [1:0] _7246;
    wire [1:0] _7248;
    wire [1:0] _7251;
    wire _5531;
    wire _5532;
    wire _180;
    reg _5502;
    wire _5544;
    wire _5542;
    wire _5543;
    reg _5545;
    wire _5546;
    wire _5547;
    wire _5539;
    wire _5536;
    wire _5533;
    wire _5534;
    wire _5537;
    wire _5538;
    wire _5540;
    wire _5548;
    wire _5550;
    wire _5552;
    wire _5554;
    wire _5556;
    wire _181;
    reg f_lane1_out;
    wire _4093;
    wire _4094;
    wire _4089;
    wire _4090;
    wire _4086;
    wire _4084;
    wire _4082;
    wire _4083;
    wire _4085;
    wire _4087;
    wire _4091;
    wire _4092;
    wire _4095;
    wire [1:0] _7253;
    wire _1853;
    wire _1850;
    wire [13:0] _1841;
    wire [15:0] _1842;
    wire [14:0] _1838;
    wire [15:0] _1839;
    wire [15:0] _1843;
    wire [14:0] _1835;
    wire [15:0] _1836;
    wire _1833;
    wire [15:0] _1844;
    reg [15:0] _1847;
    wire _1848;
    wire _1832;
    wire _1849;
    wire _1824;
    wire [17:0] _1801;
    wire [18:0] _1797;
    wire [18:0] _1795;
    reg [18:0] _1798;
    wire _1799;
    wire _1800;
    wire [18:0] _1802;
    wire [17:0] _1793;
    wire _1791;
    wire _1792;
    wire [18:0] _1794;
    wire _1803;
    wire [17:0] _1788;
    wire _1783;
    wire _1782;
    wire _1784;
    wire [16:0] _1778;
    wire _1771;
    wire [1:0] _1772;
    wire [3:0] _1773;
    wire [7:0] _1774;
    wire [15:0] _1775;
    wire [16:0] _1776;
    wire [16:0] _1769;
    wire [16:0] _1777;
    wire _1762;
    wire _7188;
    wire _7185;
    wire _7186;
    wire _7187;
    wire _1827;
    wire _1828;
    wire [15:0] _1768;
    wire [15:0] _7171;
    wire [15:0] _7172;
    wire [15:0] _7173;
    wire [15:0] _7175;
    wire [15:0] _7177;
    wire _5603;
    wire [16:0] _5595;
    reg [16:0] _5598;
    wire [16:0] _5590;
    wire [16:0] _5589;
    wire [16:0] _5591;
    reg [16:0] _5594;
    wire _5567;
    wire _5568;
    wire [4:0] _5563;
    wire _5565;
    wire _5560;
    wire _5562;
    wire _5566;
    wire _5569;
    wire [7:0] _5570;
    wire [7:0] _5571;
    wire [7:0] _182;
    reg [7:0] _5559;
    wire [8:0] _5607;
    wire [7:0] _5609;
    wire [7:0] _5610;
    wire [7:0] _5611;
    wire [7:0] _5613;
    wire [7:0] _183;
    reg [7:0] _5580;
    wire [8:0] _5606;
    wire [8:0] _5608;
    wire _5614;
    wire _5615;
    wire _5616;
    wire _5618;
    wire _184;
    reg g_extra;
    wire [16:0] _5599;
    wire [16:0] _5585;
    wire _5600;
    wire _5583;
    wire _5582;
    wire _5584;
    wire _5601;
    wire _5604;
    wire _5581;
    wire _5605;
    wire [15:0] _7179;
    wire _5576;
    wire _7156;
    wire _7149;
    wire _3985;
    wire _3978;
    wire [2:0] _1889;
    wire [2:0] _7126;
    wire [2:0] _7127;
    wire [2:0] _7122;
    wire _7118;
    wire _7116;
    wire _7117;
    wire _7119;
    wire [2:0] _7123;
    wire _7114;
    wire [2:0] _7128;
    wire [2:0] _7129;
    wire [2:0] _7108;
    wire [2:0] _7109;
    wire [2:0] _7104;
    wire _7100;
    wire _7098;
    wire _7099;
    wire _7101;
    wire [2:0] _7105;
    wire _7096;
    wire [2:0] _7110;
    wire [7:0] _5638;
    wire [7:0] _5639;
    wire [7:0] _185;
    reg [7:0] g_lim;
    wire [15:0] _1911;
    wire _5647;
    wire _5648;
    wire [4:0] _5643;
    wire _5645;
    wire _5640;
    wire _5642;
    wire _5646;
    wire _5649;
    wire [7:0] _5650;
    wire [7:0] _5651;
    wire [7:0] _186;
    reg [7:0] _1905;
    wire _5659;
    wire _5660;
    wire [4:0] _5655;
    wire _5657;
    wire _5652;
    wire _5654;
    wire _5658;
    wire _5661;
    wire [7:0] _5662;
    wire [7:0] _5663;
    wire [7:0] _187;
    reg [7:0] _1902;
    wire [15:0] _1906;
    wire [14:0] _4966;
    wire [15:0] _4967;
    wire [15:0] _5664;
    wire [15:0] _5665;
    wire [15:0] _5666;
    wire [15:0] _5668;
    wire [15:0] _188;
    reg [15:0] g_sr;
    wire [3:0] _5630;
    wire _5676;
    wire _5677;
    wire [4:0] _5672;
    wire _5674;
    wire _5669;
    wire _5671;
    wire _5675;
    wire _5678;
    wire [7:0] _5679;
    wire [7:0] _5680;
    wire [7:0] _189;
    reg [7:0] _5628;
    wire [3:0] _5629;
    wire _5631;
    wire [3:0] _5632;
    wire [7:0] _5634;
    wire [7:0] _5624;
    wire [7:0] _5635;
    wire [15:0] _5636;
    wire _5637;
    wire _5706;
    wire [5:0] _5688;
    wire _5693;
    wire [9:0] _5684;
    wire _5686;
    wire _5682;
    wire _5681;
    wire _5683;
    wire _5687;
    wire _5694;
    wire _5696;
    wire _5697;
    wire _5698;
    wire _5699;
    wire _5700;
    wire _5702;
    wire _5704;
    wire _190;
    reg g_len_cap;
    wire _5707;
    wire _5709;
    wire _191;
    reg g_len_known;
    wire [15:0] _1912;
    wire [15:0] _7088;
    wire [15:0] _7089;
    wire [15:0] _7090;
    wire _7063;
    wire _5527;
    wire _5526;
    wire _5525;
    wire _5524;
    wire _5523;
    wire _5522;
    wire _5521;
    wire _5517;
    wire _5516;
    wire _5515;
    wire _5514;
    wire _5513;
    wire _5512;
    wire _5511;
    wire [7:0] _5713;
    wire [7:0] _192;
    reg [7:0] _5712;
    wire [7:0] _193;
    wire _5504;
    wire _5505;
    wire [7:0] _5506;
    wire _194;
    wire _3983;
    wire [5:0] _6802;
    wire [5:0] _6800;
    wire [5:0] _6803;
    wire _3776;
    wire _4552;
    wire _4549;
    wire _5719;
    wire _195;
    reg _4203;
    wire _4550;
    wire _3771;
    wire _3772;
    wire _2374;
    wire [2:0] _2368;
    wire _2363;
    wire g_tx_bit;
    wire _2364;
    wire _2365;
    wire _2366;
    wire [2:0] _2369;
    wire _2371;
    wire _2372;
    wire _2333;
    wire _2373;
    wire _2375;
    reg _2378;
    wire _2326;
    wire [5:0] _2313;
    wire _2318;
    wire _2319;
    wire [9:0] _2309;
    wire _2311;
    wire _2312;
    wire _2320;
    wire _6785;
    wire _6786;
    wire _6787;
    wire [1:0] _6790;
    wire _6778;
    wire _6779;
    wire _6780;
    wire _6781;
    wire [1:0] _6783;
    wire [2:0] _6764;
    wire [2:0] _6761;
    wire _6757;
    wire _6755;
    wire _6756;
    wire _6758;
    wire [2:0] _6762;
    wire _6753;
    wire [2:0] _6765;
    wire _6766;
    wire [2:0] _6747;
    wire _6743;
    wire _6741;
    wire _6742;
    wire _6744;
    wire [2:0] _6748;
    wire _6739;
    wire [2:0] _6750;
    wire _6751;
    wire _6767;
    wire _6768;
    wire _6769;
    wire _6735;
    wire _6733;
    wire _6736;
    wire [15:0] _6728;
    wire _6729;
    wire _6726;
    wire _6730;
    wire _6724;
    wire _6725;
    wire _6731;
    wire _6737;
    wire _6770;
    wire [1:0] _6772;
    wire [1:0] _6774;
    wire [1:0] _6720;
    wire _6714;
    wire [1:0] _6716;
    wire [1:0] _6718;
    wire [1:0] _6721;
    wire _5751;
    wire _5752;
    wire _196;
    reg _5722;
    wire _5764;
    wire _5762;
    wire _5763;
    reg _5765;
    wire _5766;
    wire _5767;
    wire _5759;
    wire _5756;
    wire _5753;
    wire _5754;
    wire _5757;
    wire _5758;
    wire _5760;
    wire _5768;
    wire _5770;
    wire _5772;
    wire _5774;
    wire _5776;
    wire _197;
    reg f_lane0_out;
    wire _4036;
    wire _4037;
    wire _2247;
    wire _2244;
    wire [13:0] _2235;
    wire [15:0] _2236;
    wire [14:0] _2232;
    wire [15:0] _2233;
    wire [15:0] _2237;
    wire [14:0] _2229;
    wire [15:0] _2230;
    wire _2227;
    wire [15:0] _2238;
    reg [15:0] _2241;
    wire _2242;
    wire _2226;
    wire _2243;
    wire _2218;
    wire [17:0] _2195;
    wire [18:0] _2189;
    reg [18:0] _2192;
    wire _2193;
    wire _2194;
    wire [18:0] _2196;
    wire [17:0] _2187;
    wire _2185;
    wire _2186;
    wire [18:0] _2188;
    wire _2197;
    wire [17:0] _2182;
    wire _2177;
    wire _2176;
    wire _2178;
    wire [16:0] _2172;
    wire _2165;
    wire [1:0] _2166;
    wire [3:0] _2167;
    wire [7:0] _2168;
    wire [15:0] _2169;
    wire [16:0] _2170;
    wire [16:0] _2163;
    wire [16:0] _2171;
    wire _2156;
    wire _6662;
    wire _6659;
    wire _6660;
    wire _6661;
    wire _2221;
    wire _2222;
    wire [15:0] _2162;
    wire [15:0] _6645;
    wire [15:0] _6646;
    wire [15:0] _6647;
    wire [15:0] _6649;
    wire [15:0] _6651;
    wire _5823;
    wire [16:0] _5815;
    reg [16:0] _5818;
    wire [16:0] _5809;
    wire [16:0] _5811;
    reg [16:0] _5814;
    wire _5787;
    wire _5788;
    wire [4:0] _5783;
    wire _5785;
    wire _5780;
    wire _5782;
    wire _5786;
    wire _5789;
    wire [7:0] _5790;
    wire [7:0] _5791;
    wire [7:0] _198;
    reg [7:0] _5779;
    wire [8:0] _5827;
    wire [7:0] _5829;
    wire [7:0] _5830;
    wire [7:0] _5831;
    wire [7:0] _5833;
    wire [7:0] _199;
    reg [7:0] _5800;
    wire [8:0] _5826;
    wire [8:0] _5828;
    wire _5834;
    wire _5835;
    wire _5836;
    wire _5838;
    wire _200;
    reg g_extra_0;
    wire [16:0] _5819;
    wire [16:0] _5805;
    wire _5820;
    wire _5803;
    wire _5802;
    wire _5804;
    wire _5821;
    wire _5824;
    wire _5801;
    wire _5825;
    wire [15:0] _6653;
    wire _5796;
    wire _6642;
    wire _6635;
    wire _3969;
    wire _3962;
    wire [2:0] _2283;
    wire [2:0] _6612;
    wire [2:0] _6613;
    wire [2:0] _6608;
    wire _6604;
    wire _6602;
    wire _6603;
    wire _6605;
    wire [2:0] _6609;
    wire _6600;
    wire [2:0] _6614;
    wire [2:0] _6615;
    wire [2:0] _6594;
    wire [2:0] _6595;
    wire [2:0] _6590;
    wire _6586;
    wire _6584;
    wire _6585;
    wire _6587;
    wire [2:0] _6591;
    wire _6582;
    wire [2:0] _6596;
    wire [7:0] _5858;
    wire [7:0] _5859;
    wire [7:0] _201;
    reg [7:0] g_lim_0;
    wire [15:0] _2305;
    wire _5867;
    wire _5868;
    wire [4:0] _5863;
    wire _5865;
    wire _5860;
    wire _5862;
    wire _5866;
    wire _5869;
    wire [7:0] _5870;
    wire [7:0] _5871;
    wire [7:0] _202;
    reg [7:0] _2299;
    wire _5879;
    wire _5880;
    wire [4:0] _5875;
    wire _5877;
    wire _5872;
    wire _5874;
    wire _5878;
    wire _5881;
    wire [7:0] _5882;
    wire [7:0] _5883;
    wire [7:0] _203;
    reg [7:0] _2296;
    wire [15:0] _2300;
    wire [14:0] _5112;
    wire [15:0] _5113;
    wire [15:0] _5884;
    wire [15:0] _5885;
    wire [15:0] _5886;
    wire [15:0] _5888;
    wire [15:0] _204;
    reg [15:0] g_sr_0;
    wire [3:0] _5850;
    wire _5896;
    wire _5897;
    wire [4:0] _5892;
    wire _5894;
    wire _5889;
    wire _5891;
    wire _5895;
    wire _5898;
    wire [7:0] _5899;
    wire [7:0] _5900;
    wire [7:0] _205;
    reg [7:0] _5848;
    wire [3:0] _5849;
    wire _5851;
    wire [3:0] _5852;
    wire [7:0] _5854;
    wire [5:0] _2317;
    wire [7:0] _5844;
    wire [7:0] _5855;
    wire [15:0] _5856;
    wire _5857;
    wire _5926;
    wire [5:0] _5908;
    wire _5913;
    wire [9:0] _5904;
    wire _5906;
    wire _5902;
    wire _5901;
    wire _5903;
    wire _5907;
    wire _5914;
    wire _5916;
    wire _5917;
    wire _5918;
    wire _5919;
    wire _5920;
    wire _5922;
    wire _5924;
    wire _206;
    reg g_len_cap_0;
    wire _5927;
    wire _5929;
    wire _207;
    reg g_len_known_0;
    wire [15:0] _2306;
    wire [15:0] _6574;
    wire [15:0] _6575;
    wire [15:0] _6576;
    wire _6549;
    wire _5747;
    wire _5746;
    wire _5745;
    wire _5744;
    wire _5743;
    wire _5742;
    wire _5741;
    wire _5737;
    wire _5736;
    wire _5735;
    wire _5734;
    wire _5733;
    wire _5732;
    wire _5731;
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
    wire [7:0] _2983;
    wire [7:0] _2982;
    wire [7:0] _2981;
    wire [7:0] _2980;
    wire [7:0] _2979;
    reg [11:0] _2431;
    wire [11:0] _2609;
    wire [11:0] _5930;
    wire [11:0] _5931;
    wire [11:0] _208;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2610;
    wire [11:0] _2606;
    wire [11:0] _5932;
    wire [11:0] _5933;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2607;
    wire _1671;
    wire [11:0] _5958;
    wire [11:0] _5959;
    wire [11:0] _5960;
    wire [11:0] _5961;
    wire [11:0] _5947;
    wire [11:0] _5948;
    wire [11:0] _5962;
    wire [11:0] _210;
    reg [11:0] _5943;
    wire [11:0] _5966;
    wire [11:0] _5967;
    wire [3:0] _5944;
    wire [11:0] _5945;
    wire [11:0] _5963;
    wire [11:0] _5964;
    wire [11:0] _5965;
    wire [11:0] _5968;
    wire [11:0] _211;
    reg [11:0] _1658;
    wire [12:0] _1659;
    wire _1665;
    wire _1666;
    wire _5972;
    wire _5973;
    wire _212;
    reg _2972;
    wire _5987;
    wire _5988;
    wire _5979;
    wire _5980;
    wire _5975;
    wire _5977;
    wire _5981;
    wire _213;
    reg _1655;
    wire _5982;
    wire _214;
    reg _5971;
    wire _5984;
    wire _2573;
    wire _2574;
    wire _2570;
    wire _2571;
    wire _2572;
    wire _2575;
    wire f_pkt_gh;
    wire _5985;
    wire _5989;
    wire _5991;
    wire _5993;
    wire _5995;
    wire _215;
    reg _2578;
    wire _5996;
    wire _216;
    wire _1667;
    wire _1668;
    wire _1669;
    wire _6000;
    wire _6001;
    wire _5998;
    wire _6002;
    wire _217;
    reg _5955;
    wire _5956;
    wire _5951;
    wire _5949;
    wire _5952;
    wire _5957;
    wire _6009;
    wire _6010;
    wire _1644;
    wire _1645;
    wire _6005;
    wire _5939;
    wire _5935;
    wire _5936;
    wire _5937;
    wire _5940;
    wire _6007;
    wire _6011;
    wire _218;
    reg _1652;
    wire _1670;
    wire _1672;
    wire [11:0] _6012;
    wire [11:0] _219;
    reg [11:0] _2430;
    wire _2565;
    wire _2566;
    wire _2066;
    wire _2067;
    wire [12:0] _2061;
    wire _6020;
    wire _6021;
    wire [4:0] _6016;
    wire _6018;
    wire _6013;
    wire _6015;
    wire _6019;
    wire _6022;
    wire [7:0] _6023;
    wire [7:0] _6024;
    wire [7:0] _220;
    reg [7:0] _2058;
    wire _6032;
    wire _6033;
    wire [4:0] _6028;
    wire _6030;
    wire _6025;
    wire _6027;
    wire _6031;
    wire _6034;
    wire [7:0] _6035;
    wire [7:0] _6036;
    wire [7:0] _221;
    reg [7:0] _2054;
    wire [3:0] _2055;
    wire [11:0] _2059;
    wire [12:0] _2060;
    wire [12:0] f_pkt_addr1;
    wire _2063;
    wire _2064;
    wire _6044;
    wire _6045;
    wire [4:0] _6040;
    wire _6042;
    wire _6037;
    wire _6039;
    wire _6043;
    wire _6046;
    wire [7:0] _6047;
    wire [7:0] _6048;
    wire [7:0] _222;
    reg [7:0] _2049;
    wire [3:0] _2046;
    wire [11:0] _2050;
    wire [11:0] _6062;
    wire [11:0] _6059;
    wire _6057;
    wire [11:0] _6060;
    wire _2039;
    wire f_pkt_wr1;
    wire _6050;
    wire _6052;
    wire _6054;
    wire _223;
    reg f_pkt_wv1;
    wire _1991;
    wire _2041;
    wire _1986;
    wire f_pkt_push1;
    wire _2042;
    wire f_pkt_acc1;
    wire [11:0] _6063;
    wire [11:0] _6065;
    wire [11:0] _224;
    reg [11:0] _2045;
    wire _2051;
    wire _2065;
    wire _2068;
    wire _6072;
    wire _6074;
    wire _6076;
    wire _225;
    reg _2561;
    wire _2562;
    wire _2557;
    wire _6078;
    wire _6080;
    wire _226;
    reg _2550;
    wire _2546;
    wire _2547;
    wire _2551;
    wire _2553;
    wire _2558;
    wire _2563;
    wire f_pkt_tx_req1;
    wire _2567;
    wire _6132;
    wire _2414;
    wire _2415;
    wire [12:0] _2409;
    wire _6088;
    wire _6089;
    wire [4:0] _6084;
    wire _6086;
    wire _6081;
    wire _6083;
    wire _6087;
    wire _6090;
    wire [7:0] _6091;
    wire [7:0] _6092;
    wire [7:0] _227;
    reg [7:0] _2406;
    wire _6100;
    wire _6101;
    wire [4:0] _6096;
    wire _6098;
    wire _6093;
    wire _6095;
    wire _6099;
    wire _6102;
    wire [7:0] _6103;
    wire [7:0] _6104;
    wire [7:0] _228;
    reg [7:0] _2402;
    wire [3:0] _2403;
    wire [11:0] _2407;
    wire [12:0] _2408;
    wire [12:0] f_pkt_addr0;
    wire _2411;
    wire _2412;
    wire _6112;
    wire _6113;
    wire [4:0] _6108;
    wire _6110;
    wire _6105;
    wire _6107;
    wire _6111;
    wire _6114;
    wire [7:0] _6115;
    wire [7:0] _6116;
    wire [7:0] _229;
    reg [7:0] _2397;
    wire [3:0] _2394;
    wire [11:0] _2398;
    wire [11:0] _6122;
    wire [11:0] _6119;
    wire _6117;
    wire [11:0] _6120;
    wire [11:0] _6123;
    wire [11:0] _6125;
    wire [11:0] _230;
    reg [11:0] _2393;
    wire _2399;
    wire _2413;
    wire _2416;
    wire [1:0] _6128;
    wire [1:0] _6130;
    wire [1:0] _231;
    reg [1:0] _2037;
    wire _2387;
    wire f_pkt_wr0;
    wire _2385;
    wire _2389;
    wire _2380;
    wire f_pkt_push0;
    wire _2390;
    wire f_pkt_acc0;
    wire _6134;
    wire _6136;
    wire _232;
    reg f_pkt_wv0;
    wire _2539;
    wire _2540;
    wire _2543;
    wire _2544;
    wire _2545;
    wire f_pkt_g1;
    wire [11:0] _2608;
    wire [11:0] _2611;
    wire _2033;
    wire f_rmw_go;
    wire [11:0] _2612;
    wire [3:0] _6137;
    wire [3:0] _233;
    reg [3:0] _2978;
    reg [7:0] _2995;
    wire _6138;
    wire _6140;
    wire _6142;
    wire _234;
    reg _2535;
    wire [7:0] _6146;
    wire [7:0] _235;
    reg [7:0] _6145;
    wire [7:0] _236;
    wire _4744;
    wire _4745;
    reg [8:0] _4746;
    wire _4738;
    wire _4739;
    reg [8:0] _4740;
    wire _4732;
    wire _4733;
    reg [8:0] _4734;
    wire _4726;
    wire _4727;
    reg [8:0] _4728;
    wire _4720;
    wire _4721;
    reg [8:0] _4722;
    wire _4714;
    wire _4715;
    reg [8:0] _4716;
    wire _4708;
    wire _4709;
    reg [8:0] _4710;
    wire _4702;
    wire _4703;
    reg [8:0] _4704;
    wire _4696;
    wire _4697;
    reg [8:0] _4698;
    wire _4690;
    wire _4691;
    reg [8:0] _4692;
    wire _4684;
    wire _4685;
    reg [8:0] _4686;
    wire _4678;
    wire _4679;
    reg [8:0] _4680;
    wire _4672;
    wire _4673;
    reg [8:0] _4674;
    wire _4666;
    wire _4667;
    reg [8:0] _4668;
    wire _4660;
    wire _4661;
    reg [8:0] _4662;
    wire _4654;
    wire _4655;
    reg [8:0] _4656;
    wire _4648;
    wire _4649;
    reg [8:0] _4650;
    wire _4642;
    wire _4643;
    reg [8:0] _4644;
    wire _4636;
    wire _4637;
    reg [8:0] _4638;
    wire _4630;
    wire _4631;
    reg [8:0] _4632;
    wire _4624;
    wire _4625;
    reg [8:0] _4626;
    wire _4618;
    wire _4619;
    reg [8:0] _4620;
    wire _4612;
    wire _4613;
    reg [8:0] _4614;
    wire _4606;
    wire _4607;
    reg [8:0] _4608;
    wire _4600;
    wire _4601;
    reg [8:0] _4602;
    wire _4594;
    wire _4595;
    reg [8:0] _4596;
    wire _4588;
    wire _4589;
    reg [8:0] _4590;
    wire _4582;
    wire _4583;
    reg [8:0] _4584;
    wire _4576;
    wire _4577;
    reg [8:0] _4578;
    wire _4570;
    wire _4571;
    reg [8:0] _4572;
    wire _4564;
    wire _4565;
    reg [8:0] _4566;
    wire [4:0] _6148;
    wire [4:0] _6149;
    wire [4:0] _237;
    reg [4:0] _4556;
    wire _4558;
    wire _4559;
    wire [7:0] _6157;
    wire [7:0] _6155;
    wire [7:0] _6158;
    wire [7:0] _238;
    reg [7:0] _6154;
    wire [7:0] _6281;
    wire [7:0] _6166;
    wire [7:0] _6164;
    wire [7:0] _6167;
    wire [7:0] _6168;
    wire [7:0] _239;
    reg [7:0] _6163;
    wire _4526;
    wire [7:0] _4528;
    wire _4524;
    wire [7:0] _4525;
    wire [7:0] _4529;
    wire [1:0] _4519;
    wire [7:0] _4521;
    wire [1:0] _4517;
    wire [7:0] _4518;
    wire [7:0] _4522;
    wire [2:0] _4512;
    wire [7:0] _4514;
    wire [2:0] _4510;
    wire [7:0] _4511;
    wire [7:0] _4515;
    wire [3:0] _4505;
    wire [7:0] _4507;
    wire [3:0] _4503;
    wire [7:0] _4504;
    wire [7:0] _4508;
    wire [4:0] _4498;
    wire [7:0] _4500;
    wire [4:0] _4496;
    wire [7:0] _4497;
    wire [7:0] _4501;
    wire [5:0] _4491;
    wire [7:0] _4493;
    wire [5:0] _4489;
    wire [7:0] _4490;
    wire [7:0] _4494;
    wire [6:0] _4484;
    wire [7:0] _4486;
    wire [6:0] _4482;
    wire [7:0] _4483;
    wire [7:0] _4487;
    wire _6172;
    wire _6174;
    wire _6170;
    wire _6176;
    wire _6177;
    wire _240;
    reg f_rx_msb;
    wire [7:0] _4480;
    wire [2:0] _4475;
    wire [2:0] _4476;
    reg [7:0] _4530;
    wire [3:0] _6224;
    wire [3:0] _6223;
    wire [7:0] _6225;
    wire [1:0] _6221;
    wire [5:0] _6220;
    wire [7:0] _6222;
    wire _6218;
    wire [6:0] _6217;
    wire [7:0] _6219;
    reg [7:0] _6226;
    wire [3:0] _6214;
    wire [3:0] _6213;
    wire [7:0] _6215;
    wire [5:0] _6211;
    wire [1:0] _6210;
    wire [7:0] _6212;
    wire [6:0] _6208;
    reg [7:0] _6205;
    wire [3:0] _6198;
    wire [7:0] _6199;
    wire [5:0] _6194;
    wire [7:0] _6195;
    wire [6:0] _6190;
    wire [7:0] _6191;
    wire _6188;
    wire [7:0] _6192;
    wire _6187;
    wire [7:0] _6196;
    wire _6186;
    wire [7:0] _6200;
    wire [7:0] _6206;
    wire _6207;
    wire [7:0] _6209;
    reg [7:0] _6216;
    reg [7:0] _6227;
    wire [7:0] _6228;
    wire [7:0] _241;
    reg [7:0] f_rx_sr;
    wire [7:0] _4531;
    reg [7:0] f_eng_d;
    wire _6165;
    wire _6271;
    wire _6159;
    wire _6160;
    wire _6269;
    wire [3:0] _6258;
    wire [1:0] _6184;
    wire [4:0] _6241;
    wire [3:0] _6237;
    wire _6239;
    wire _6234;
    wire _6235;
    wire _6232;
    wire _6230;
    wire _6231;
    wire _6233;
    wire _6236;
    wire _6240;
    wire [4:0] _6242;
    wire [4:0] _242;
    reg [4:0] _6180;
    wire [2:0] _6181;
    wire _6182;
    wire [1:0] _6185;
    reg [4:0] _6255;
    wire [4:0] _6250;
    wire [4:0] _6256;
    wire _6257;
    wire [3:0] _6260;
    wire _6246;
    wire [3:0] _6248;
    wire _6244;
    wire [3:0] _6261;
    wire _6243;
    wire [3:0] _6262;
    wire [3:0] _6263;
    wire [3:0] _243;
    reg [3:0] f_rx_n;
    wire _3865;
    wire _3866;
    wire [2:0] _2723;
    wire [2:0] _2722;
    wire [2:0] _2721;
    wire [2:0] _2720;
    reg [2:0] f_w_rx_pin;
    wire _3858;
    wire _3857;
    wire f_partial;
    wire _3860;
    wire _3867;
    wire [1:0] _2715;
    wire [1:0] _2714;
    wire [1:0] _2713;
    wire [1:0] _2712;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3855;
    wire _3856;
    wire _3868;
    reg f_eng_push;
    wire _3877;
    wire _3874;
    wire _3875;
    wire _3873;
    wire _3876;
    wire _3878;
    wire _6272;
    wire _5268;
    reg _6266;
    wire _244;
    wire _6267;
    wire _245;
    wire _6274;
    wire _246;
    reg f_eng_wait;
    wire [7:0] _6280;
    wire _6156;
    wire _6278;
    wire _3810;
    wire _3811;
    wire _1980;
    wire [2:0] _1974;
    wire _1969;
    wire g_tx_bit_0;
    wire _1970;
    wire _1971;
    wire _1972;
    wire [2:0] _1975;
    wire _1977;
    wire _1978;
    wire _1939;
    wire _1979;
    wire _1981;
    reg _1984;
    wire _1932;
    wire g_rx_push;
    reg g_push_r;
    wire _1985;
    wire _3812;
    wire _6150;
    wire _6151;
    wire _6276;
    wire _6279;
    wire _247;
    reg _3809;
    wire _3815;
    wire _3814;
    wire _3816;
    wire [7:0] _6282;
    wire [7:0] _6283;
    wire [7:0] _248;
    wire [7:0] _249;
    wire [8:0] _4545;
    wire [7:0] _6284;
    wire [7:0] _250;
    reg [7:0] _4543;
    wire _6285;
    wire _5715;
    wire _5716;
    wire _6286;
    wire _251;
    reg _4540;
    wire [8:0] _4544;
    wire [8:0] _4546;
    reg [8:0] _4560;
    wire [4:0] _6292;
    wire _6289;
    wire _3987;
    wire _3988;
    wire _3989;
    wire _3990;
    wire _3971;
    wire _3972;
    wire _3973;
    wire _3974;
    wire _3991;
    wire _3956;
    wire [1:0] _3950;
    wire [1:0] _3949;
    wire [1:0] _3951;
    wire [1:0] _3947;
    wire [1:0] _3946;
    wire [1:0] _3945;
    wire [1:0] _3944;
    reg [1:0] _3948;
    wire [1:0] f_a_tx_op;
    wire _3954;
    wire _3957;
    wire _6287;
    wire _6288;
    wire _252;
    wire _6290;
    wire [4:0] _6293;
    wire [4:0] _253;
    reg [4:0] _4537;
    reg [8:0] _4747;
    wire [7:0] _4748;
    wire _5724;
    wire _5725;
    wire [7:0] _5726;
    wire _254;
    wire _3967;
    wire _3965;
    wire _3966;
    wire _3968;
    wire [7:0] _5728;
    wire [6:0] _6300;
    wire [7:0] _6301;
    wire [6:0] _6298;
    wire [7:0] _6299;
    wire [7:0] _6302;
    wire [7:0] _6303;
    wire [7:0] _6304;
    wire [7:0] _6305;
    wire [7:0] _6306;
    wire [7:0] _6294;
    wire [7:0] _6295;
    wire [7:0] _6296;
    wire [7:0] _6297;
    wire [7:0] _6307;
    wire [7:0] _255;
    reg [7:0] g_byte;
    wire [7:0] _5729;
    wire _5730;
    wire [7:0] _5738;
    wire _5723;
    wire [7:0] _5739;
    wire _5740;
    wire [2:0] _6315;
    wire [2:0] _6316;
    wire [2:0] _6317;
    wire [2:0] _6318;
    wire [2:0] _6319;
    wire [2:0] _6309;
    wire [2:0] _6310;
    wire [2:0] _6311;
    wire [2:0] _6312;
    wire [2:0] _6313;
    wire [2:0] _6320;
    wire [2:0] _6322;
    wire [2:0] _256;
    reg [2:0] g_bitpos;
    reg _5748;
    wire _5201;
    wire _6333;
    wire _6334;
    wire [4:0] _6329;
    wire _6331;
    wire _6326;
    wire _6328;
    wire _6332;
    wire _6335;
    wire [7:0] _6336;
    wire [7:0] _6337;
    wire [7:0] _257;
    reg [7:0] _6325;
    wire _6348;
    wire _6349;
    wire [4:0] _6344;
    wire _6346;
    wire _6341;
    wire _6343;
    wire _6347;
    wire _6350;
    wire [7:0] _6351;
    wire [7:0] _6352;
    wire [7:0] _258;
    reg [7:0] _6340;
    wire _6363;
    wire _6364;
    wire [4:0] _6359;
    wire _6361;
    wire _6356;
    wire _6358;
    wire _6362;
    wire _6365;
    wire [7:0] _6366;
    wire [7:0] _6367;
    wire [7:0] _259;
    reg [7:0] _6355;
    wire _6378;
    wire _6379;
    wire [4:0] _6374;
    wire _6376;
    wire _6371;
    wire _6373;
    wire _6377;
    wire _6380;
    wire [7:0] _6381;
    wire [7:0] _6382;
    wire [7:0] _260;
    reg [7:0] _6370;
    wire [31:0] _6543;
    wire [30:0] _6536;
    wire [31:0] _6538;
    wire _6529;
    wire _6530;
    wire [31:0] _6532;
    wire [30:0] _6526;
    wire [31:0] _6528;
    wire [31:0] _6533;
    wire _6390;
    wire _6391;
    wire [4:0] _6386;
    wire _6388;
    wire _6383;
    wire _6385;
    wire _6389;
    wire _6392;
    wire [7:0] _6393;
    wire [7:0] _6394;
    wire [7:0] _261;
    reg [7:0] _5911;
    wire [5:0] _5912;
    wire [5:0] _6522;
    wire _6523;
    wire _6524;
    wire [9:0] _6517;
    wire _6519;
    wire _6520;
    wire _6402;
    wire _6403;
    wire [4:0] _6398;
    wire _6400;
    wire _6395;
    wire _6397;
    wire _6401;
    wire _6404;
    wire [7:0] _6405;
    wire [7:0] _6406;
    wire [7:0] _262;
    reg [7:0] _2316;
    wire _5107;
    wire _6516;
    wire _6521;
    wire _6525;
    wire [31:0] _6534;
    wire [31:0] _6535;
    wire _6417;
    wire _6418;
    wire [4:0] _6413;
    wire _6415;
    wire _6410;
    wire _6412;
    wire _6416;
    wire _6419;
    wire [7:0] _6420;
    wire [7:0] _6421;
    wire [7:0] _263;
    reg [7:0] _6409;
    wire [5:0] _6436;
    wire [5:0] _6431;
    wire [5:0] _6432;
    wire [5:0] _6433;
    wire [5:0] _6434;
    wire [5:0] _6425;
    wire [5:0] _6426;
    wire [5:0] _6427;
    wire [5:0] _6428;
    wire [5:0] _6429;
    wire [5:0] _6435;
    wire [5:0] _6437;
    wire [5:0] _6439;
    wire [5:0] _264;
    reg [5:0] g_left;
    wire _2359;
    wire _2360;
    wire _5194;
    wire _5193;
    wire _5195;
    wire _5196;
    wire [31:0] _6539;
    wire _2286;
    wire [31:0] _6540;
    wire [31:0] _6541;
    wire _6450;
    wire _6451;
    wire [4:0] _6446;
    wire _6448;
    wire _6443;
    wire _6445;
    wire _6449;
    wire _6452;
    wire [7:0] _6453;
    wire [7:0] _6454;
    wire [7:0] _265;
    reg [7:0] _6442;
    wire _6465;
    wire _6466;
    wire [4:0] _6461;
    wire _6463;
    wire _6458;
    wire _6460;
    wire _6464;
    wire _6467;
    wire [7:0] _6468;
    wire [7:0] _6469;
    wire [7:0] _266;
    reg [7:0] _6457;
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
    wire [7:0] _267;
    reg [7:0] _6472;
    wire _6495;
    wire _6496;
    wire [4:0] _6491;
    wire _6493;
    wire _6488;
    wire _6490;
    wire _6494;
    wire _6497;
    wire [7:0] _6498;
    wire [7:0] _6499;
    wire [7:0] _268;
    reg [7:0] _6487;
    wire [31:0] _6509;
    wire _6506;
    wire _6507;
    wire [31:0] _6510;
    wire [30:0] _6503;
    wire [31:0] _6505;
    wire [31:0] _6511;
    wire [30:0] _6500;
    wire [31:0] _6502;
    wire [31:0] _6512;
    wire [31:0] _6513;
    wire [31:0] _6514;
    wire [31:0] _6515;
    wire [31:0] _6542;
    wire [31:0] _6544;
    wire [31:0] _6546;
    wire [31:0] _269;
    reg [31:0] g_crc;
    wire _5200;
    wire _5202;
    wire _5749;
    wire _5750;
    wire _6547;
    wire _6548;
    wire _6550;
    wire _6552;
    wire _270;
    reg g_last;
    wire _4068;
    wire _4065;
    wire _4069;
    wire _6554;
    wire _6555;
    wire _6556;
    wire _6558;
    wire _271;
    reg g_prev;
    wire _4062;
    wire _6559;
    wire _6560;
    wire _272;
    reg _4058;
    wire _4054;
    wire _6562;
    wire _6564;
    wire _6566;
    wire _273;
    reg _4052;
    wire _4048;
    wire _4049;
    wire _4053;
    wire _4055;
    wire _4059;
    wire _4047;
    wire _4063;
    wire _4070;
    wire _4071;
    wire _4072;
    wire [15:0] _6577;
    wire [15:0] _6568;
    wire [15:0] _6569;
    wire [15:0] _6570;
    wire [15:0] _6571;
    wire [15:0] _6572;
    wire [15:0] _6578;
    wire [15:0] _6580;
    wire [15:0] _274;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2354;
    wire _2361;
    wire [2:0] _6597;
    wire [2:0] _6598;
    wire [2:0] _6616;
    wire [2:0] _6618;
    wire [2:0] _275;
    reg [2:0] g_run;
    wire _2284;
    wire _6626;
    wire _6627;
    wire [4:0] _6622;
    wire _6624;
    wire _6619;
    wire _6621;
    wire _6625;
    wire _6628;
    wire [7:0] _6629;
    wire [7:0] _6630;
    wire [7:0] _276;
    reg [7:0] _2275;
    wire [1:0] _2276;
    wire _2278;
    wire _2279;
    wire _2285;
    wire _3959;
    wire _3960;
    wire _3963;
    wire _2268;
    wire _2269;
    reg _2265;
    wire _2266;
    wire _2258;
    wire _2257;
    wire _2256;
    wire _2255;
    wire _2254;
    wire _2253;
    wire _2252;
    wire _2251;
    wire [2:0] _2250;
    reg _2259;
    reg _2262;
    wire _2267;
    wire _2249;
    wire _2270;
    wire _2349;
    wire _2224;
    wire _2225;
    wire _2346;
    wire _2345;
    wire _2347;
    wire _2350;
    wire _2351;
    wire _2352;
    wire _2343;
    wire _2342;
    wire _2344;
    wire _2353;
    wire _3964;
    wire _3970;
    wire _6631;
    wire _6632;
    wire _6633;
    wire _6637;
    wire _5495;
    wire _6639;
    wire _5491;
    wire _5489;
    wire _5492;
    wire _5493;
    wire _6641;
    wire _277;
    reg _2530;
    wire _6643;
    wire _278;
    wire _2338;
    wire _2339;
    wire _2340;
    wire _2341;
    wire _5793;
    wire _5792;
    wire _5794;
    wire _5795;
    wire _5797;
    wire [15:0] _6654;
    wire [15:0] _6656;
    wire [15:0] _279;
    reg [15:0] g_ph;
    wire _2220;
    wire _2150;
    wire _2149;
    wire _2148;
    wire _2147;
    wire _2146;
    wire _2145;
    wire _2144;
    wire _2143;
    reg _2151;
    reg _2154;
    wire _2155;
    wire _2174;
    wire _2175;
    wire _2223;
    wire [17:0] _2214;
    wire _2212;
    wire _2213;
    wire [18:0] _2215;
    wire [17:0] _2210;
    wire [14:0] _2201;
    wire [15:0] _2202;
    reg [15:0] _2205;
    wire [18:0] _2207;
    wire _2208;
    wire _2209;
    wire [18:0] _2211;
    wire _2216;
    wire _6657;
    wire _6658;
    wire _6663;
    wire _6665;
    wire _280;
    reg g_hoff;
    wire _2157;
    wire [16:0] _2173;
    wire [18:0] _2179;
    wire _2180;
    wire _2181;
    wire [18:0] _2183;
    wire [17:0] _2138;
    wire [18:0] _2131;
    wire _6673;
    wire _6674;
    wire [4:0] _6669;
    wire _6671;
    wire _6666;
    wire _6668;
    wire _6672;
    wire _6675;
    wire [7:0] _6676;
    wire [7:0] _6677;
    wire [7:0] _281;
    reg [7:0] _2125;
    wire _6685;
    wire _6686;
    wire [4:0] _6681;
    wire _6683;
    wire _6678;
    wire _6680;
    wire _6684;
    wire _6687;
    wire [7:0] _6688;
    wire [7:0] _6689;
    wire [7:0] _282;
    reg [7:0] _2122;
    wire [15:0] _2126;
    wire [14:0] _2127;
    wire [18:0] _2129;
    wire [18:0] _2132;
    reg [18:0] _2135;
    wire _2136;
    wire _2137;
    wire [18:0] _2139;
    wire _2184;
    wire _2198;
    wire _802;
    wire _2117;
    wire _2116;
    wire _2118;
    wire _2199;
    wire _2217;
    wire _2219;
    wire _2245;
    wire _2112;
    wire _2113;
    wire _2109;
    wire _2114;
    wire _2106;
    reg _2103;
    wire _2096;
    wire _2095;
    wire _2094;
    wire _2093;
    wire _2092;
    wire _2091;
    wire _2090;
    wire _2089;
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
    wire [7:0] _283;
    reg [7:0] _2087;
    wire [2:0] _2088;
    reg _2097;
    reg _2100;
    wire _2104;
    wire _2105;
    wire _2107;
    wire _2115;
    wire _2248;
    wire _2271;
    wire [1:0] _2110;
    wire _4032;
    wire _4033;
    wire _2084;
    wire _4029;
    wire _4027;
    wire _6709;
    wire _6710;
    wire [4:0] _6705;
    wire _6707;
    wire _6702;
    wire _6704;
    wire _6708;
    wire _6711;
    wire [7:0] _6712;
    wire [7:0] _6713;
    wire [7:0] _284;
    reg [7:0] _2081;
    wire _2082;
    wire _4025;
    wire _4026;
    wire _4028;
    wire _4030;
    wire _4034;
    wire _4035;
    wire _4038;
    wire [1:0] _6723;
    wire [1:0] _6775;
    wire _2332;
    wire [1:0] _6777;
    wire _6423;
    wire [1:0] _6784;
    wire _4024;
    wire [1:0] _6791;
    wire _3780;
    wire _3781;
    wire [1:0] _6793;
    wire [1:0] _285;
    reg [1:0] g_mode;
    wire _2078;
    wire _2083;
    wire _2272;
    wire _2287;
    wire _2308;
    wire _2321;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2379;
    wire _3773;
    wire _5297;
    wire _6795;
    wire [7:0] _6796;
    wire [7:0] _6797;
    wire [7:0] _286;
    reg [7:0] _1483;
    wire _3774;
    wire _5298;
    wire _287;
    wire _4551;
    wire _4553;
    wire _6798;
    wire [5:0] _6804;
    reg [5:0] _6807;
    wire [5:0] _288;
    wire f_tx_empty;
    wire _3981;
    wire _3982;
    wire _3984;
    wire [7:0] _5508;
    wire [6:0] _6814;
    wire [7:0] _6815;
    wire [6:0] _6812;
    wire [7:0] _6813;
    wire [7:0] _6816;
    wire [7:0] _6817;
    wire [7:0] _6818;
    wire [7:0] _6819;
    wire [7:0] _6820;
    wire [7:0] _6808;
    wire [7:0] _6809;
    wire [7:0] _6810;
    wire [7:0] _6811;
    wire [7:0] _6821;
    wire [7:0] _289;
    reg [7:0] g_byte_0;
    wire [7:0] _5509;
    wire _5510;
    wire [7:0] _5518;
    wire _5503;
    wire [7:0] _5519;
    wire _5520;
    wire [2:0] _6829;
    wire [5:0] _1923;
    wire [5:0] _1919;
    wire _1924;
    wire _1925;
    wire [9:0] _1915;
    wire _1917;
    wire _1918;
    wire _1926;
    wire _1927;
    wire [2:0] _6830;
    wire [2:0] _6831;
    wire [2:0] _6832;
    wire [2:0] _6833;
    wire [2:0] _6823;
    wire [2:0] _6824;
    wire [2:0] _6825;
    wire [2:0] _6826;
    wire [2:0] _6827;
    wire [2:0] _6834;
    wire [2:0] _6836;
    wire [2:0] _290;
    reg [2:0] g_bitpos_0;
    reg _5528;
    wire _5061;
    wire _6847;
    wire _6848;
    wire [4:0] _6843;
    wire _6845;
    wire _6840;
    wire _6842;
    wire _6846;
    wire _6849;
    wire [7:0] _6850;
    wire [7:0] _6851;
    wire [7:0] _291;
    reg [7:0] _6839;
    wire _6862;
    wire _6863;
    wire [4:0] _6858;
    wire _6860;
    wire _6855;
    wire _6857;
    wire _6861;
    wire _6864;
    wire [7:0] _6865;
    wire [7:0] _6866;
    wire [7:0] _292;
    reg [7:0] _6854;
    wire _6877;
    wire _6878;
    wire [4:0] _6873;
    wire _6875;
    wire _6870;
    wire _6872;
    wire _6876;
    wire _6879;
    wire [7:0] _6880;
    wire [7:0] _6881;
    wire [7:0] _293;
    reg [7:0] _6869;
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
    wire [7:0] _294;
    reg [7:0] _6884;
    wire [31:0] _7057;
    wire [30:0] _7050;
    wire [31:0] _7052;
    wire _7043;
    wire _7044;
    wire [31:0] _7046;
    wire [30:0] _7040;
    wire [31:0] _7042;
    wire [31:0] _7047;
    wire _6904;
    wire _6905;
    wire [4:0] _6900;
    wire _6902;
    wire _6897;
    wire _6899;
    wire _6903;
    wire _6906;
    wire [7:0] _6907;
    wire [7:0] _6908;
    wire [7:0] _295;
    reg [7:0] _5691;
    wire [5:0] _5692;
    wire [5:0] _7036;
    wire _7037;
    wire _7038;
    wire [9:0] _7031;
    wire _7033;
    wire _7034;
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
    wire [7:0] _296;
    reg [7:0] _1922;
    wire _4961;
    wire _7030;
    wire _7035;
    wire _7039;
    wire [31:0] _7048;
    wire _1893;
    wire _1914;
    wire [31:0] _7049;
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
    wire [7:0] _297;
    reg [7:0] _6923;
    wire [5:0] _6950;
    wire [5:0] _6945;
    wire [5:0] _6946;
    wire [5:0] _6947;
    wire [5:0] _6948;
    wire [5:0] _6939;
    wire [5:0] _6940;
    wire [5:0] _6941;
    wire [5:0] _6942;
    wire [5:0] _6943;
    wire [5:0] _6949;
    wire [5:0] _6951;
    wire [5:0] _6953;
    wire [5:0] _298;
    reg [5:0] g_left_0;
    wire _1965;
    wire _1966;
    wire _5054;
    wire _5053;
    wire _5055;
    wire _5056;
    wire [31:0] _7053;
    wire _1892;
    wire [31:0] _7054;
    wire [31:0] _7055;
    wire _6964;
    wire _6965;
    wire [4:0] _6960;
    wire _6962;
    wire _6957;
    wire _6959;
    wire _6963;
    wire _6966;
    wire [7:0] _6967;
    wire [7:0] _6968;
    wire [7:0] _299;
    reg [7:0] _6956;
    wire _6979;
    wire _6980;
    wire [4:0] _6975;
    wire _6977;
    wire _6972;
    wire _6974;
    wire _6978;
    wire _6981;
    wire [7:0] _6982;
    wire [7:0] _6983;
    wire [7:0] _300;
    reg [7:0] _6971;
    wire _6994;
    wire _6995;
    wire [4:0] _6990;
    wire _6992;
    wire _6987;
    wire _6989;
    wire _6993;
    wire _6996;
    wire [7:0] _6997;
    wire [7:0] _6998;
    wire [7:0] _301;
    reg [7:0] _6986;
    wire _7009;
    wire _7010;
    wire [4:0] _7005;
    wire _7007;
    wire _7002;
    wire _7004;
    wire _7008;
    wire _7011;
    wire [7:0] _7012;
    wire [7:0] _7013;
    wire [7:0] _302;
    reg [7:0] _7001;
    wire [31:0] _7023;
    wire _7020;
    wire _7021;
    wire [31:0] _7024;
    wire [30:0] _7017;
    wire [31:0] _7019;
    wire [31:0] _7025;
    wire [30:0] _7014;
    wire [31:0] _7016;
    wire [31:0] _7026;
    wire [31:0] _7027;
    wire [31:0] _7028;
    wire [31:0] _7029;
    wire [31:0] _7056;
    wire [31:0] _7058;
    wire [31:0] _7060;
    wire [31:0] _303;
    reg [31:0] g_crc_0;
    wire _5060;
    wire _5062;
    wire _5529;
    wire _5530;
    wire _7061;
    wire _7062;
    wire _7064;
    wire _7066;
    wire _304;
    reg g_last_0;
    wire _4125;
    wire _4122;
    wire _4126;
    wire _7068;
    wire _7069;
    wire _7070;
    wire _7072;
    wire _305;
    reg g_prev_0;
    wire _4119;
    wire _7073;
    wire _7074;
    wire _306;
    reg _4115;
    wire _4111;
    wire _7076;
    wire _7078;
    wire _7080;
    wire _307;
    reg _4109;
    wire _4105;
    wire _4106;
    wire _4110;
    wire _4112;
    wire _4116;
    wire _4104;
    wire _4120;
    wire _4127;
    wire _4128;
    wire _4129;
    wire [15:0] _7091;
    wire [15:0] _7082;
    wire [15:0] _7083;
    wire [15:0] _7084;
    wire [15:0] _7085;
    wire [15:0] _7086;
    wire [15:0] _7092;
    wire [15:0] _7094;
    wire [15:0] _308;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1960;
    wire _1967;
    wire [2:0] _7111;
    wire [2:0] _7112;
    wire [2:0] _7130;
    wire [2:0] _7132;
    wire [2:0] _309;
    reg [2:0] g_run_0;
    wire _1890;
    wire _7140;
    wire _7141;
    wire [4:0] _7136;
    wire _7138;
    wire _7133;
    wire _7135;
    wire _7139;
    wire _7142;
    wire [7:0] _7143;
    wire [7:0] _7144;
    wire [7:0] _310;
    reg [7:0] _1881;
    wire [1:0] _1882;
    wire _1884;
    wire _1885;
    wire _1891;
    wire _3975;
    wire _3976;
    wire _3979;
    wire _1874;
    wire _1875;
    reg _1871;
    wire _1872;
    wire _1864;
    wire _1863;
    wire _1862;
    wire _1861;
    wire _1860;
    wire _1859;
    wire _1858;
    wire _1857;
    wire [2:0] _1856;
    reg _1865;
    reg _1868;
    wire _1873;
    wire _1855;
    wire _1876;
    wire _1955;
    wire _1830;
    wire _1831;
    wire _1952;
    wire _1951;
    wire _1953;
    wire _1956;
    wire _1957;
    wire _1958;
    wire _1949;
    wire _1948;
    wire _1950;
    wire _1959;
    wire _3980;
    wire _3986;
    wire _7145;
    wire _7146;
    wire _7147;
    wire _7151;
    wire _6056;
    wire _7153;
    wire _6069;
    wire _6067;
    wire _6070;
    wire _6071;
    wire _7155;
    wire _311;
    reg _2556;
    wire _7157;
    wire _312;
    wire _1944;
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
    wire [7:0] _313;
    reg [7:0] _1942;
    wire _1943;
    wire _1945;
    wire _1946;
    wire _1947;
    wire _5573;
    wire _5572;
    wire _5574;
    wire _5575;
    wire _5577;
    wire [15:0] _7180;
    wire [15:0] _7182;
    wire [15:0] _314;
    reg [15:0] g_ph_0;
    wire _1826;
    wire _1756;
    wire _1755;
    wire _1754;
    wire _1753;
    wire _1752;
    wire _1751;
    wire _1750;
    wire [7:0] _316;
    reg [7:0] _1748;
    wire _1749;
    reg _1757;
    reg _1760;
    wire _1761;
    wire _1780;
    wire _1781;
    wire _1829;
    wire [17:0] _1820;
    wire _1818;
    wire _1819;
    wire [18:0] _1821;
    wire [17:0] _1816;
    wire [14:0] _1807;
    wire [15:0] _1808;
    reg [15:0] _1811;
    wire [18:0] _1813;
    wire _1814;
    wire _1815;
    wire [18:0] _1817;
    wire _1822;
    wire _7183;
    wire _7184;
    wire _7189;
    wire _7191;
    wire _317;
    reg g_hoff_0;
    wire _1763;
    wire [16:0] _1779;
    wire [18:0] _1785;
    wire _1786;
    wire _1787;
    wire [18:0] _1789;
    wire [17:0] _1741;
    wire [18:0] _1734;
    wire _7199;
    wire _7200;
    wire [4:0] _7195;
    wire _7197;
    wire _7192;
    wire _7194;
    wire _7198;
    wire _7201;
    wire [7:0] _7202;
    wire [7:0] _7203;
    wire [7:0] _318;
    reg [7:0] _1728;
    wire _7211;
    wire _7212;
    wire [4:0] _7207;
    wire _7209;
    wire _7204;
    wire _7206;
    wire _7210;
    wire _7213;
    wire [7:0] _7214;
    wire [7:0] _7215;
    wire [7:0] _319;
    reg [7:0] _1725;
    wire [15:0] _1729;
    wire [14:0] _1730;
    wire [18:0] _1732;
    wire [18:0] _1735;
    reg [18:0] _1738;
    wire _1739;
    wire _1740;
    wire [18:0] _1742;
    wire _1790;
    wire _1804;
    wire _816;
    wire _1720;
    wire _1719;
    wire _1721;
    wire _1805;
    wire _1823;
    wire _1825;
    wire _1851;
    wire [1:0] _1713;
    wire _1715;
    wire _1716;
    wire _1717;
    wire _1709;
    reg _1706;
    wire _1699;
    wire _1698;
    wire _1697;
    wire _1696;
    wire _1695;
    wire _1694;
    wire _1693;
    wire _1692;
    wire _7223;
    wire _7224;
    wire [4:0] _7219;
    wire _7221;
    wire _7216;
    wire _7218;
    wire _7222;
    wire _7225;
    wire [7:0] _7226;
    wire [7:0] _7227;
    wire [7:0] _320;
    reg [7:0] _1690;
    wire [2:0] _1691;
    reg _1700;
    reg _1703;
    wire _1707;
    wire _1708;
    wire _1710;
    wire _1718;
    wire _1854;
    wire _1687;
    wire _1877;
    wire _7235;
    wire _7236;
    wire [4:0] _7231;
    wire _7233;
    wire _7228;
    wire _7230;
    wire _7234;
    wire _7237;
    wire [7:0] _7238;
    wire [7:0] _7239;
    wire [7:0] _321;
    reg [7:0] _1684;
    wire _1685;
    wire _1681;
    wire _1686;
    wire _1878;
    wire [1:0] _7305;
    wire _1938;
    wire [1:0] _7307;
    wire _6937;
    wire [1:0] _7314;
    wire _4081;
    wire [1:0] _7321;
    wire [2:0] _2707;
    wire [2:0] _2706;
    wire [2:0] _2705;
    wire [2:0] _2704;
    reg [2:0] f_w_tx_pin;
    wire _2700;
    wire _2699;
    wire _2698;
    wire _2697;
    reg _2701;
    wire _7240;
    wire _7241;
    wire [2:0] _7243;
    wire [2:0] _322;
    wire _3822;
    wire _3823;
    wire [1:0] _7323;
    wire [1:0] _323;
    reg [1:0] g_mode_0;
    wire _1712;
    wire _2552;
    wire [1:0] _7324;
    wire [1:0] _324;
    wire _7332;
    wire _7333;
    wire [4:0] _7328;
    wire _7330;
    wire _7325;
    wire _7327;
    wire _7331;
    wire _7334;
    wire [7:0] _7335;
    wire _4238;
    wire _4239;
    wire [7:0] _7336;
    wire [7:0] _325;
    reg [7:0] _2336;
    wire _2337;
    wire _2521;
    wire _2525;
    wire _2527;
    wire _2532;
    wire _2537;
    wire f_pkt_tx_req0;
    wire _2541;
    wire f_pkt_g0;
    wire _7337;
    wire _7339;
    wire _7341;
    wire _7343;
    wire _326;
    reg _1994;
    wire _2518;
    wire [2:0] _7347;
    wire [2:0] _7348;
    wire [2:0] _7350;
    wire [2:0] _7351;
    wire [2:0] _327;
    reg [2:0] f_pf_n;
    wire _2021;
    wire _2022;
    wire _2017;
    wire _2023;
    wire f_fetch_rd;
    wire _2025;
    wire _2032;
    wire _2517;
    wire _2519;
    wire _2584;
    wire _2587;
    wire _2589;
    wire _2590;
    wire _2591;
    wire _2592;
    wire _2595;
    wire _7345;
    wire _7353;
    wire _7354;
    wire _328;
    reg f_pf_infl;
    wire _7358;
    wire [127:0] _7359;
    wire [127:0] _329;
    reg [127:0] f_shadow0;
    wire [63:0] _2679;
    wire [2:0] _5376;
    wire [2:0] _5375;
    wire [2:0] _5377;
    wire [2:0] _5373;
    wire [2:0] _5372;
    wire [2:0] _5371;
    wire [2:0] _5370;
    reg [2:0] _5374;
    wire [2:0] f_a_rst;
    wire _7360;
    wire _7361;
    wire [15:0] _7371;
    wire [15:0] _7373;
    wire [15:0] _330;
    reg [15:0] _444;
    wire [1:0] _945;
    reg [15:0] _946;
    wire _948;
    wire _1039;
    wire [1:0] _427;
    wire [3:0] _428;
    wire [7:0] _429;
    wire [111:0] _913;
    wire [7:0] f_chgmask3;
    wire [111:0] _907;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7380;
    wire [7:0] _7381;
    wire [7:0] _7382;
    wire [7:0] f_watch;
    wire [7:0] _7377;
    wire [7:0] _7378;
    wire [7:0] _7383;
    wire _7374;
    wire _7375;
    wire [7:0] _7384;
    reg [7:0] _7387;
    wire [7:0] f_kept;
    wire [7:0] _430;
    reg [7:0] _424;
    wire [7:0] f_chg_now;
    wire _7389;
    wire [7:0] _7391;
    wire _7388;
    wire [7:0] _7392;
    wire [7:0] _7394;
    wire [7:0] _332;
    reg [7:0] f_changed;
    wire [7:0] _426;
    wire [7:0] f_changed_all;
    wire [7:0] _939;
    wire _941;
    wire _942;
    wire [7:0] f_chgmask1;
    wire _938;
    wire _943;
    wire [7:0] _932;
    wire [7:0] _930;
    wire [7:0] _334;
    reg [7:0] _405;
    reg [7:0] _408;
    wire [7:0] _931;
    wire [7:0] _933;
    wire _935;
    wire [111:0] _901;
    wire f_valid1;
    wire _936;
    wire _944;
    wire _1040;
    wire _1050;
    wire _1089;
    wire _1090;
    wire _1094;
    wire f_fire1;
    wire [1:0] _1266;
    wire [1:0] f_winner;
    reg [5:0] _7404;
    wire _7405;
    wire _7406;
    wire [5:0] _7407;
    wire [5:0] _7398;
    wire [5:0] _335;
    reg [5:0] _7397;
    wire [1:0] f_policy;
    wire _7401;
    wire [5:0] _7402;
    wire [5:0] _7403;
    wire [5:0] _7408;
    wire _7399;
    wire [5:0] _7409;
    wire [5:0] _7410;
    wire [5:0] _336;
    reg [5:0] _1492;
    wire [5:0] _4375;
    wire _4376;
    wire _4377;
    wire _4378;
    wire _4383;
    wire _4388;
    wire _4393;
    wire _4374;
    wire _4394;
    wire _4421;
    wire _7412;
    wire _5479;
    wire _5480;
    wire _5478;
    wire _5481;
    wire _7414;
    wire _337;
    reg f_pf_on;
    wire _7415;
    wire _7416;
    wire _338;
    reg _2004;
    wire [1:0] _7429;
    wire [3:0] _7425;
    wire _7427;
    wire _7422;
    wire _7423;
    wire _7420;
    wire _7418;
    wire _7419;
    wire _7421;
    wire _7424;
    wire _7428;
    wire [1:0] _7430;
    wire [1:0] _339;
    reg [1:0] _2000;
    wire _2001;
    wire _2005;
    wire _1996;
    wire _1997;
    wire _2006;
    wire _2010;
    wire _2015;
    wire _2663;
    wire _2653;
    wire _2654;
    wire f_entry_now;
    wire f_act_en;
    wire _7432;
    wire [15:0] _7442;
    wire [15:0] _7444;
    wire [15:0] _340;
    reg [15:0] f_clk0;
    wire [1:0] _2906;
    reg [15:0] _2907;
    wire [15:0] _2905;
    wire _2908;
    wire [63:0] _499;
    wire _2903;
    wire _2901;
    wire _2902;
    wire _2904;
    wire _2909;
    wire _2914;
    wire _2936;
    wire f_viol_now;
    wire [2:0] _7450;
    wire [2:0] _7453;
    wire _7446;
    wire [2:0] _7454;
    wire _7445;
    wire [2:0] _7459;
    wire [2:0] _7461;
    wire [2:0] _341;
    reg [2:0] f_beat_r;
    wire _459;
    wire f_in_fetch;
    wire _460;
    wire [127:0] _7466;
    wire _7462;
    wire [127:0] _7467;
    wire [127:0] _342;
    reg [127:0] _390;
    wire [511:0] f_rec;
    wire [111:0] _401;
    wire f_valid0;
    wire _415;
    wire _437;
    wire _749;
    wire _839;
    wire _886;
    wire f_in_eval;
    wire _887;
    wire _896;
    wire f_fire0;
    wire _1365;
    wire _1366;
    wire _1480;
    wire [1:0] _7731;
    wire _7716;
    wire [1:0] _7718;
    wire _7714;
    wire [1:0] _7732;
    wire _7713;
    wire [1:0] _7735;
    wire _7470;
    wire _7469;
    wire _7471;
    wire _7472;
    wire _343;
    reg _2651;
    wire [1:0] _7737;
    wire [5:0] _7475;
    wire _7474;
    wire [5:0] _7476;
    wire [5:0] _7477;
    wire [5:0] _344;
    reg [5:0] _2644;
    wire [6:0] _2645;
    wire _2646;
    wire [5:0] _7480;
    wire _7479;
    wire [5:0] _7481;
    wire [5:0] _7482;
    wire [5:0] _345;
    reg [5:0] _2639;
    wire gnd;
    wire [6:0] _2640;
    wire _2641;
    wire _2647;
    wire [7:0] _7489;
    wire [7:0] _7490;
    wire [7:0] _346;
    reg [7:0] _7485;
    wire [7:0] _7497;
    wire [7:0] _7498;
    wire [7:0] _347;
    reg [7:0] _7493;
    wire [7:0] _7505;
    wire [7:0] _7506;
    wire [7:0] _348;
    reg [7:0] _7501;
    wire [7:0] _7513;
    wire [7:0] _7514;
    wire [7:0] _349;
    reg [7:0] _7509;
    wire [31:0] _7702;
    wire [31:0] _7700;
    wire [31:0] _7629;
    wire [30:0] _7627;
    wire [31:0] _7628;
    wire [31:0] _7630;
    wire [30:0] _7624;
    wire [31:0] _7625;
    wire [30:0] _7617;
    wire [31:0] _7618;
    wire [31:0] _7620;
    wire [30:0] _7614;
    wire [31:0] _7615;
    wire [30:0] _7607;
    wire [31:0] _7608;
    wire [31:0] _7610;
    wire [30:0] _7604;
    wire [31:0] _7605;
    wire [30:0] _7597;
    wire [31:0] _7598;
    wire [31:0] _7600;
    wire [30:0] _7594;
    wire [31:0] _7595;
    wire [30:0] _7587;
    wire [31:0] _7588;
    wire [31:0] _7590;
    wire [30:0] _7584;
    wire [31:0] _7585;
    wire [30:0] _7577;
    wire [31:0] _7578;
    wire [31:0] _7580;
    wire [30:0] _7574;
    wire [31:0] _7575;
    wire [30:0] _7567;
    wire [31:0] _7568;
    wire [31:0] _7570;
    wire [30:0] _7564;
    wire [31:0] _7565;
    wire [30:0] _7557;
    wire [31:0] _7558;
    wire [31:0] _7560;
    wire [30:0] _7554;
    wire [31:0] _7555;
    wire [7:0] _7548;
    wire [7:0] _7547;
    wire [7:0] _7546;
    wire [7:0] _7545;
    wire [7:0] _7544;
    wire [7:0] _7543;
    wire [7:0] _7542;
    wire [7:0] _7541;
    wire [7:0] _7540;
    wire [7:0] _7539;
    wire [7:0] _7538;
    wire [7:0] _7537;
    wire [7:0] _7536;
    wire [7:0] _7535;
    wire [7:0] _7534;
    wire [127:0] _351;
    wire [7:0] _7533;
    wire [3:0] _7530;
    wire [3:0] _7532;
    reg [7:0] _7549;
    wire [31:0] _7550;
    wire _7527;
    wire _7528;
    wire [31:0] _7632;
    wire [31:0] _7525;
    wire [31:0] _7633;
    wire [31:0] _352;
    reg [31:0] _7523;
    wire [31:0] _7551;
    wire _7552;
    wire [31:0] _7561;
    wire _7562;
    wire [31:0] _7571;
    wire _7572;
    wire [31:0] _7581;
    wire _7582;
    wire [31:0] _7591;
    wire _7592;
    wire [31:0] _7601;
    wire _7602;
    wire [31:0] _7611;
    wire _7612;
    wire [31:0] _7621;
    wire _7622;
    wire [31:0] _7631;
    wire [31:0] _7701;
    wire f_sw_match;
    wire _7704;
    wire _7706;
    wire _2030;
    wire _2029;
    wire f_store_we;
    wire _7694;
    wire _7695;
    wire _7697;
    wire _7699;
    wire [6:0] _1660;
    wire _7646;
    wire [6:0] _7640;
    wire [6:0] _7641;
    wire [6:0] _7642;
    wire [6:0] _353;
    reg [6:0] _7636;
    wire _7644;
    wire _7647;
    wire [6:0] _7649;
    wire [6:0] _7650;
    wire [6:0] _354;
    reg [6:0] _1662;
    wire [12:0] _1664;
    wire [12:0] _7653;
    wire [12:0] _7654;
    wire [12:0] _7652;
    wire [12:0] _7655;
    wire [12:0] _355;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7690;
    wire [3:0] _7637;
    wire _7639;
    wire _7658;
    wire _7659;
    wire _356;
    reg _4164;
    wire f_spec_we;
    wire [3:0] _7486;
    wire _7488;
    wire _7662;
    wire [3:0] _7494;
    wire _7496;
    wire _7664;
    wire [3:0] _7502;
    wire _7504;
    wire _7666;
    wire [3:0] _7510;
    wire _7512;
    wire _7668;
    wire _4006;
    wire _4003;
    wire _4004;
    wire _4001;
    wire _4002;
    wire _4005;
    wire _4007;
    wire _7669;
    wire _357;
    reg _7684;
    wire [3:0] _2600;
    wire _2602;
    wire _7672;
    wire _1635;
    wire _1636;
    wire _7673;
    wire _358;
    reg _2028;
    wire _7681;
    wire _7685;
    wire _7686;
    wire _7687;
    wire _7692;
    wire _7519;
    wire _7676;
    wire _7675;
    wire _7677;
    wire _7678;
    wire _359;
    reg _7517;
    wire _7518;
    wire _7520;
    wire _7680;
    wire _7693;
    wire _360;
    reg f_sweeping;
    wire _7707;
    wire _361;
    reg f_image_valid;
    wire _7710;
    wire [3:0] _3918;
    wire _7709;
    wire _7711;
    wire _3914;
    wire _3915;
    wire _3911;
    wire _3912;
    wire _3909;
    wire _1532;
    wire _1527;
    wire _1533;
    wire _3910;
    wire _3913;
    wire _3916;
    wire _7712;
    wire _362;
    reg _2632;
    wire _2636;
    wire _2648;
    wire [1:0] _7739;
    wire [1:0] _363;
    reg [1:0] _385;
    wire _1600;
    wire _2896;
    wire _364;
    wire [7:0] _7803;
    wire [3:0] _7800;
    reg [7:0] _7817;
    wire _7799;
    wire [7:0] _7835;
    wire [12:0] _7758;
    wire [15:0] _7760;
    wire [15:0] _7757;
    wire [2:0] _7752;
    wire _7754;
    wire _7751;
    wire _7755;
    wire [15:0] _7761;
    wire [7:0] _7747;
    wire [15:0] _7748;
    wire [7:0] _7744;
    wire [15:0] _7745;
    wire _7743;
    wire [15:0] _7746;
    wire _7741;
    wire [15:0] _7749;
    wire [15:0] _7762;
    wire [15:0] _7763;
    wire [15:0] _365;
    reg [15:0] _1620;
    wire _7798;
    wire [7:0] _7858;
    wire [2:0] _1534;
    reg [7:0] _7882;
    wire _367;
    reg _1546;
    reg _1549;
    wire [6:0] _7764;
    wire [6:0] _7765;
    wire [6:0] _368;
    reg [6:0] _1543;
    wire [7:0] _1550;
    wire _7771;
    wire [7:0] _7772;
    wire [7:0] _7773;
    wire [7:0] _7775;
    wire [7:0] _369;
    reg [7:0] _1530;
    wire _1531;
    wire [1:0] _7780;
    wire _7777;
    wire _7778;
    wire [1:0] _7781;
    wire _1520;
    wire _1521;
    wire [1:0] _7782;
    wire [1:0] _7784;
    wire [1:0] _370;
    reg [1:0] _1524;
    wire _1526;
    wire _7796;
    wire [7:0] _7883;
    wire [6:0] _7793;
    wire [7:0] _7795;
    wire [2:0] _7786;
    wire _1514;
    wire _1510;
    wire _1515;
    wire [2:0] _7787;
    wire [2:0] _7789;
    wire [2:0] _371;
    reg [2:0] _1518;
    wire _4147;
    wire [7:0] _7884;
    reg _1513;
    wire _373;
    reg _1506;
    reg _1509;
    wire _4140;
    wire _4141;
    wire _4142;
    wire [7:0] _7885;
    wire _7768;
    reg _7767;
    wire _7769;
    wire [7:0] _7889;
    wire [7:0] _374;
    reg [7:0] _7792;
    wire _7890;
    wire vdd;
    wire _376;
    wire _378;
    wire _380;
    reg _1500;
    reg _1502;
    wire _1503;
    wire _7891;
    assign _1590 = _61[11:0];
    assign _1587 = _1580 < _1577;
    assign _1588 = _1562 & _1587;
    assign _1589 = _1588 ? _1577 : _1580;
    assign _1591 = _1589 < _1590;
    assign _1592 = _1591 ? _1590 : _1589;
    assign _1593 = _1573 ? _1589 : _1592;
    assign _1579 = 12'b000000000000;
    assign _1358 = 12'b111111111111;
    assign _1355 = _1353[11:0];
    assign _1352 = 13'b0000000000000;
    assign _1349 = 10'b0000000000;
    assign _1350 = { _1349,
                     _1346 };
    assign _1351 = _1342 - _1350;
    assign _1345 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1325 = f_adjage0;
        1:
            _1325 = f_adjage1;
        2:
            _1325 = f_adjage2;
        default:
            _1325 = f_adjage3;
        endcase
    end
    assign _1 = _1325;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1346 <= _1345;
        else
            _1346 <= _1;
    end
    assign _1347 = { _1349,
                     _1346 };
    assign _1332 = 13'b1111111111111;
    assign _1331 = _1329[12:0];
    assign _1326 = 16'b0001111111111111;
    assign _1330 = _1326 < _1329;
    assign _1333 = _1330 ? _1332 : _1331;
    assign _2 = _1333;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1342 <= _1352;
        else
            _1342 <= _2;
    end
    assign _1348 = _1342 < _1347;
    assign _1353 = _1348 ? _1352 : _1351;
    assign _1339 = 13'b0111111111111;
    assign _1354 = _1339 < _1353;
    assign _1357 = _1354 ? _1358 : _1355;
    assign _1337 = 1'b0;
    assign _1334 = 16'b1111111111111111;
    assign _1335 = _1329 == _1334;
    assign _3 = _1335;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1338 <= _1337;
        else
            _1338 <= _3;
    end
    assign _1359 = _1338 ? _1358 : _1357;
    assign _4 = _1359;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1580 <= _1579;
        else
            _1580 <= _4;
    end
    assign _1362 = _1329[11:0];
    always @* begin
        case (f_winner)
        0:
            _1328 = _438;
        1:
            _1328 = _945;
        2:
            _1328 = _1111;
        default:
            _1328 = _1327;
        endcase
    end
    always @* begin
        case (_1328)
        0:
            _1329 = f_clk0;
        1:
            _1329 = _444;
        2:
            _1329 = _447;
        default:
            _1329 = _447;
        endcase
    end
    assign _1360 = 16'b0000111111111111;
    assign _1361 = _1360 < _1329;
    assign _1364 = _1361 ? _1358 : _1362;
    assign _5 = _1364;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1577 <= _1579;
        else
            _1577 <= _5;
    end
    assign _1581 = _1577 < _1580;
    assign _1582 = _1562 & _1581;
    assign _1583 = _1582 ? _1577 : _1580;
    assign _1574 = _61[23:12];
    assign _1584 = _1574 < _1583;
    assign _1585 = _1584 ? _1574 : _1583;
    assign _1572 = 8'b00000000;
    assign _1573 = _1557 == _1572;
    assign _1586 = _1573 ? _1583 : _1585;
    assign _1570 = 8'b11111111;
    assign _1569 = _1567[7:0];
    assign _1564 = 2'b10;
    assign _1563 = 2'b01;
    assign _1497 = _1493 == _1496;
    assign _1489 = _1485 & _1488;
    assign _1498 = _1489 & _1497;
    assign _6 = _1498;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1562 <= _1337;
        else
            _1562 <= _6;
    end
    assign _1565 = _1562 ? _1564 : _1563;
    assign _1559 = 7'b0000000;
    assign _1566 = { _1559,
                     _1565 };
    assign _1557 = _61[31:24];
    assign _1558 = { gnd,
                     _1557 };
    assign _1567 = _1558 + _1566;
    assign _1568 = _1567[8:8];
    assign _1571 = _1568 ? _1570 : _1569;
    assign _1594 = { _1571,
                     _1586,
                     _1593 };
    assign _1539 = 32'b00000000000000000000000000000000;
    assign _1551 = _1540[31:8];
    assign _1552 = { _1550,
                     _1551 };
    assign _1553 = _1537 ? _1552 : _1540;
    assign _7 = _1553;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1540 <= _1539;
        else
            _1540 <= _7;
    end
    assign _1595 = _1556 ? _1594 : _1540;
    assign _1611 = _1556 | f_host_cov_we;
    assign _1609 = ~ f_sweeping;
    assign _1604 = ~ _1488;
    assign _1602 = ~ _1556;
    assign _1601 = _1598 & _1600;
    assign _1603 = _1601 & _1602;
    assign _1605 = _1603 & _1604;
    assign f_host_cov_we = _1605 & _1609;
    assign _1613 = ~ f_host_cov_we;
    assign _1612 = ~ _1556;
    assign _1614 = _1612 & _1613;
    assign _11 = _1496;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1632 <= _1572;
        else
            _1632 <= _11;
    end
    assign _1624 = _1620[9:2];
    assign _1625 = _1623 ? _1624 : _1617;
    assign _1626 = _1537 ? _1625 : _1617;
    assign _12 = _1626;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1617 <= _1572;
        else
            _1617 <= _12;
    end
    assign _1627 = _1620[9:2];
    assign _1628 = _1598 ? _1617 : _1627;
    assign _1629 = _1488 ? _1496 : _1628;
    assign _1633 = _1556 ? _1632 : _1629;
    assign _1638 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1640 = _1639[127:8];
    assign _1641 = { _1550,
                     _1640 };
    assign _1642 = _1636 ? _1641 : _1639;
    assign _14 = _1642;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1639 <= _1638;
        else
            _1639 <= _14;
    end
    assign _2511 = _351[7:0];
    assign _2509 = 4'b0000;
    assign _2508 = _2431[3:0];
    assign _2510 = _2508 == _2509;
    assign _2512 = _2510 ? _2436 : _2511;
    assign _2506 = _351[15:8];
    assign _2504 = 4'b0001;
    assign _2503 = _2431[3:0];
    assign _2505 = _2503 == _2504;
    assign _2507 = _2505 ? _2436 : _2506;
    assign _2501 = _351[23:16];
    assign _2499 = 4'b0010;
    assign _2498 = _2431[3:0];
    assign _2500 = _2498 == _2499;
    assign _2502 = _2500 ? _2436 : _2501;
    assign _2496 = _351[31:24];
    assign _2494 = 4'b0011;
    assign _2493 = _2431[3:0];
    assign _2495 = _2493 == _2494;
    assign _2497 = _2495 ? _2436 : _2496;
    assign _2491 = _351[39:32];
    assign _2489 = 4'b0100;
    assign _2488 = _2431[3:0];
    assign _2490 = _2488 == _2489;
    assign _2492 = _2490 ? _2436 : _2491;
    assign _2486 = _351[47:40];
    assign _2484 = 4'b0101;
    assign _2483 = _2431[3:0];
    assign _2485 = _2483 == _2484;
    assign _2487 = _2485 ? _2436 : _2486;
    assign _2481 = _351[55:48];
    assign _2479 = 4'b0110;
    assign _2478 = _2431[3:0];
    assign _2480 = _2478 == _2479;
    assign _2482 = _2480 ? _2436 : _2481;
    assign _2476 = _351[63:56];
    assign _2474 = 4'b0111;
    assign _2473 = _2431[3:0];
    assign _2475 = _2473 == _2474;
    assign _2477 = _2475 ? _2436 : _2476;
    assign _2471 = _351[71:64];
    assign _2469 = 4'b1000;
    assign _2468 = _2431[3:0];
    assign _2470 = _2468 == _2469;
    assign _2472 = _2470 ? _2436 : _2471;
    assign _2466 = _351[79:72];
    assign _2464 = 4'b1001;
    assign _2463 = _2431[3:0];
    assign _2465 = _2463 == _2464;
    assign _2467 = _2465 ? _2436 : _2466;
    assign _2461 = _351[87:80];
    assign _2459 = 4'b1010;
    assign _2458 = _2431[3:0];
    assign _2460 = _2458 == _2459;
    assign _2462 = _2460 ? _2436 : _2461;
    assign _2456 = _351[95:88];
    assign _2454 = 4'b1011;
    assign _2453 = _2431[3:0];
    assign _2455 = _2453 == _2454;
    assign _2457 = _2455 ? _2436 : _2456;
    assign _2451 = _351[103:96];
    assign _2449 = 4'b1100;
    assign _2448 = _2431[3:0];
    assign _2450 = _2448 == _2449;
    assign _2452 = _2450 ? _2436 : _2451;
    assign _2446 = _351[111:104];
    assign _2444 = 4'b1101;
    assign _2443 = _2431[3:0];
    assign _2445 = _2443 == _2444;
    assign _2447 = _2445 ? _2436 : _2446;
    assign _2441 = _351[119:112];
    assign _2439 = 4'b1110;
    assign _2438 = _2431[3:0];
    assign _2440 = _2438 == _2439;
    assign _2442 = _2440 ? _2436 : _2441;
    assign _1649 = _1645 ? _1550 : _1648;
    assign _15 = _1649;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1648 <= _1572;
        else
            _1648 <= _15;
    end
    assign _1676 = _1672 ? _1648 : _1675;
    assign _16 = _1676;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1675 <= _1572;
        else
            _1675 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2073 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _2073;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pkt_wd1 <= _1572;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2421 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2421;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pkt_wd0 <= _1572;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_2037)
        0:
            _2436 = f_pkt_wd0;
        1:
            _2436 = f_pkt_wd1;
        2:
            _2436 = _1675;
        default:
            _2436 = _1675;
        endcase
    end
    assign _2435 = _351[127:120];
    assign _2433 = 4'b1111;
    assign _2432 = _2431[3:0];
    assign _2434 = _2432 == _2433;
    assign _2437 = _2434 ? _2436 : _2435;
    assign _2513 = { _2437,
                     _2442,
                     _2447,
                     _2452,
                     _2457,
                     _2462,
                     _2467,
                     _2472,
                     _2477,
                     _2482,
                     _2487,
                     _2492,
                     _2497,
                     _2502,
                     _2507,
                     _2512 };
    assign _2514 = f_store_we ? _1639 : _2513;
    assign _2515 = f_store_we | f_rmw_go;
    assign _2569 = f_pkt_g0 | f_pkt_g1;
    assign _2580 = _2569 | f_pkt_gh;
    assign _2516 = f_fetch_rd | f_sweeping;
    assign _2581 = _2516 | _2580;
    assign _2596 = _2581 | _2595;
    assign _2624 = f_pf_n[1:0];
    assign _2623 = f_beat_r[1:0];
    assign _2625 = _2015 ? _2624 : _2623;
    assign f_beat = { gnd,
                      _2625 };
    assign _2627 = f_beat[1:0];
    assign _2628 = { _1492,
                     _2627 };
    assign _2621 = f_sw_cnt[11:4];
    assign _2603 = _1620[11:4];
    assign _2604 = _2602 ? _2603 : _2599;
    assign _2605 = _1636 ? _2604 : _2599;
    assign _24 = _2605;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2599 <= _1572;
        else
            _2599 <= _24;
    end
    assign _2614 = f_pf_n[1:0];
    assign _2615 = { f_pf_loc,
                     _2614 };
    assign _2613 = _2612[11:4];
    assign _2616 = _2595 ? _2615 : _2613;
    assign _2617 = f_store_we ? _2599 : _2616;
    assign _2622 = f_sweeping ? _2621 : _2617;
    assign _2629 = f_fetch_rd ? _2628 : _2622;
    assign _2844 = _2753 & _2843;
    assign _2845 = ~ _2844;
    assign _2691 = _2679[23:16];
    assign _2690 = _499[23:16];
    assign _2692 = _2015 ? _2691 : _2690;
    assign _2688 = _913[86:79];
    assign _2687 = _907[86:79];
    assign _2686 = _901[86:79];
    assign _2685 = _401[86:79];
    always @* begin
        case (f_winner)
        0:
            _2689 = _2685;
        1:
            _2689 = _2686;
        2:
            _2689 = _2687;
        default:
            _2689 = _2688;
        endcase
    end
    assign _2693 = f_entry_now ? _2692 : _2689;
    assign _2694 = _2693 & f_a_mask;
    assign _2683 = ~ f_a_mask;
    assign _2684 = f_poe & _2683;
    assign _2695 = _2684 | _2694;
    assign _2745 = _2695 | _2744;
    assign _2746 = _2669 ? _2745 : f_poe;
    assign _2748 = _2651 ? _1572 : _2746;
    assign _2750 = _2648 ? _1572 : _2748;
    assign _26 = _2750;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_poe <= _1572;
        else
            f_poe <= _26;
    end
    assign _2846 = f_poe & _2845;
    assign _2882 = ~ _2753;
    assign _2841 = f_lane1_out & _2835;
    assign _2840 = ~ f_lane1_out;
    assign _2838 = ~ f_lane0_out;
    assign _2839 = _2838 & _2835;
    assign _2837 = f_lane0_out & _2835;
    assign _2836 = ~ f_lane0_out;
    assign _2835 = f_pout[0:0];
    assign _2834 = _2763[2:0];
    always @* begin
        case (_2834)
        0:
            _2842 = _2835;
        1:
            _2842 = f_lane0_out;
        2:
            _2842 = _2836;
        3:
            _2842 = _2837;
        4:
            _2842 = _2839;
        5:
            _2842 = f_lane1_out;
        6:
            _2842 = _2840;
        default:
            _2842 = _2841;
        endcase
    end
    assign _2832 = f_lane1_out & _2826;
    assign _2831 = ~ f_lane1_out;
    assign _2829 = ~ f_lane0_out;
    assign _2830 = _2829 & _2826;
    assign _2828 = f_lane0_out & _2826;
    assign _2827 = ~ f_lane0_out;
    assign _2826 = f_pout[1:1];
    assign _2825 = _2763[5:3];
    always @* begin
        case (_2825)
        0:
            _2833 = _2826;
        1:
            _2833 = f_lane0_out;
        2:
            _2833 = _2827;
        3:
            _2833 = _2828;
        4:
            _2833 = _2830;
        5:
            _2833 = f_lane1_out;
        6:
            _2833 = _2831;
        default:
            _2833 = _2832;
        endcase
    end
    assign _2823 = f_lane1_out & _2817;
    assign _2822 = ~ f_lane1_out;
    assign _2820 = ~ f_lane0_out;
    assign _2821 = _2820 & _2817;
    assign _2819 = f_lane0_out & _2817;
    assign _2818 = ~ f_lane0_out;
    assign _2817 = f_pout[2:2];
    assign _2816 = _2763[8:6];
    always @* begin
        case (_2816)
        0:
            _2824 = _2817;
        1:
            _2824 = f_lane0_out;
        2:
            _2824 = _2818;
        3:
            _2824 = _2819;
        4:
            _2824 = _2821;
        5:
            _2824 = f_lane1_out;
        6:
            _2824 = _2822;
        default:
            _2824 = _2823;
        endcase
    end
    assign _2814 = f_lane1_out & _2808;
    assign _2813 = ~ f_lane1_out;
    assign _2811 = ~ f_lane0_out;
    assign _2812 = _2811 & _2808;
    assign _2810 = f_lane0_out & _2808;
    assign _2809 = ~ f_lane0_out;
    assign _2808 = f_pout[3:3];
    assign _2807 = _2763[11:9];
    always @* begin
        case (_2807)
        0:
            _2815 = _2808;
        1:
            _2815 = f_lane0_out;
        2:
            _2815 = _2809;
        3:
            _2815 = _2810;
        4:
            _2815 = _2812;
        5:
            _2815 = f_lane1_out;
        6:
            _2815 = _2813;
        default:
            _2815 = _2814;
        endcase
    end
    assign _2805 = f_lane1_out & _2799;
    assign _2804 = ~ f_lane1_out;
    assign _2802 = ~ f_lane0_out;
    assign _2803 = _2802 & _2799;
    assign _2801 = f_lane0_out & _2799;
    assign _2800 = ~ f_lane0_out;
    assign _2799 = f_pout[4:4];
    assign _2798 = _2763[14:12];
    always @* begin
        case (_2798)
        0:
            _2806 = _2799;
        1:
            _2806 = f_lane0_out;
        2:
            _2806 = _2800;
        3:
            _2806 = _2801;
        4:
            _2806 = _2803;
        5:
            _2806 = f_lane1_out;
        6:
            _2806 = _2804;
        default:
            _2806 = _2805;
        endcase
    end
    assign _2796 = f_lane1_out & _2790;
    assign _2795 = ~ f_lane1_out;
    assign _2793 = ~ f_lane0_out;
    assign _2794 = _2793 & _2790;
    assign _2792 = f_lane0_out & _2790;
    assign _2791 = ~ f_lane0_out;
    assign _2790 = f_pout[5:5];
    assign _2789 = _2763[17:15];
    always @* begin
        case (_2789)
        0:
            _2797 = _2790;
        1:
            _2797 = f_lane0_out;
        2:
            _2797 = _2791;
        3:
            _2797 = _2792;
        4:
            _2797 = _2794;
        5:
            _2797 = f_lane1_out;
        6:
            _2797 = _2795;
        default:
            _2797 = _2796;
        endcase
    end
    assign _2787 = f_lane1_out & _2781;
    assign _2786 = ~ f_lane1_out;
    assign _2784 = ~ f_lane0_out;
    assign _2785 = _2784 & _2781;
    assign _2783 = f_lane0_out & _2781;
    assign _2782 = ~ f_lane0_out;
    assign _2781 = f_pout[6:6];
    assign _2780 = _2763[20:18];
    always @* begin
        case (_2780)
        0:
            _2788 = _2781;
        1:
            _2788 = f_lane0_out;
        2:
            _2788 = _2782;
        3:
            _2788 = _2783;
        4:
            _2788 = _2785;
        5:
            _2788 = f_lane1_out;
        6:
            _2788 = _2786;
        default:
            _2788 = _2787;
        endcase
    end
    assign _2778 = f_lane1_out & _2768;
    assign _2777 = ~ f_lane1_out;
    assign _2773 = ~ f_lane0_out;
    assign _2774 = _2773 & _2768;
    assign _2772 = f_lane0_out & _2768;
    assign _2771 = ~ f_lane0_out;
    assign _2873 = _2872[3:0];
    assign _2875 = { _2873,
                     _2509 };
    assign _2870 = 2'b00;
    assign _2869 = _2868[5:0];
    assign _2871 = { _2869,
                     _2870 };
    assign _2865 = f_tx_sr[6:0];
    assign _2867 = { _2865,
                     _1337 };
    assign _2864 = f_w_tx_pin[0:0];
    assign _2868 = _2864 ? _2867 : f_tx_sr;
    assign _2863 = f_w_tx_pin[1:1];
    assign _2872 = _2863 ? _2871 : _2868;
    assign _2862 = f_w_tx_pin[2:2];
    assign _2876 = _2862 ? _2875 : _2872;
    assign _2877 = _2876 & _2744;
    assign _2740 = _2739[3:0];
    assign _2742 = { _2740,
                     _2509 };
    assign _2736 = _2735[5:0];
    assign _2738 = { _2736,
                     _2870 };
    assign _2732 = _2731[6:0];
    assign _2734 = { _2732,
                     _1337 };
    assign _2729 = 8'b00001111;
    assign _2728 = 8'b00000011;
    assign _2727 = 8'b00000001;
    always @* begin
        case (_2726)
        0:
            _2731 = _2727;
        1:
            _2731 = _2728;
        2:
            _2731 = _2729;
        default:
            _2731 = _1570;
        endcase
    end
    assign _2711 = f_w_tx_pin[0:0];
    assign _2735 = _2711 ? _2734 : _2731;
    assign _2710 = f_w_tx_pin[1:1];
    assign _2739 = _2710 ? _2738 : _2735;
    assign _2709 = f_w_tx_pin[2:2];
    assign _2743 = _2709 ? _2742 : _2739;
    assign _2696 = ~ f_entry_now;
    assign f_a_tx_en = _2696 & _2701;
    assign _2744 = f_a_tx_en ? _2743 : _1572;
    assign _2860 = ~ _2744;
    assign _2855 = _2679[15:8];
    assign _2854 = _499[15:8];
    assign _2856 = _2015 ? _2855 : _2854;
    assign _2852 = _913[78:71];
    assign _2851 = _907[78:71];
    assign _2850 = _901[78:71];
    assign _2849 = _401[78:71];
    always @* begin
        case (f_winner)
        0:
            _2853 = _2849;
        1:
            _2853 = _2850;
        2:
            _2853 = _2851;
        default:
            _2853 = _2852;
        endcase
    end
    assign _2857 = f_entry_now ? _2856 : _2853;
    assign _2858 = _2857 & f_a_mask;
    assign _2680 = _2679[7:0];
    assign _2678 = _499[7:0];
    assign _2681 = _2015 ? _2680 : _2678;
    assign _2676 = _913[70:63];
    assign _2675 = _907[70:63];
    assign _2674 = _901[70:63];
    assign _2673 = _401[70:63];
    always @* begin
        case (f_winner)
        0:
            _2677 = _2673;
        1:
            _2677 = _2674;
        2:
            _2677 = _2675;
        default:
            _2677 = _2676;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2681 : _2677;
    assign _2847 = ~ f_a_mask;
    assign _2848 = f_pout & _2847;
    assign _2859 = _2848 | _2858;
    assign _2861 = _2859 & _2860;
    assign _2878 = _2861 | _2877;
    assign _2667 = _842 == _2870;
    assign f_drive = _2667 | _844;
    assign _2669 = f_act_en & f_drive;
    assign _2879 = _2669 ? _2878 : f_pout;
    assign _2881 = _2648 ? _1572 : _2879;
    assign _28 = _2881;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pout <= _1572;
        else
            f_pout <= _28;
    end
    assign _2768 = f_pout[7:7];
    assign _2763 = { _2756,
                     _2759,
                     _2762 };
    assign _2764 = _2763[23:21];
    always @* begin
        case (_2764)
        0:
            _2779 = _2768;
        1:
            _2779 = f_lane0_out;
        2:
            _2779 = _2771;
        3:
            _2779 = _2772;
        4:
            _2779 = _2774;
        5:
            _2779 = f_lane1_out;
        6:
            _2779 = _2777;
        default:
            _2779 = _2778;
        endcase
    end
    assign _2843 = { _2779,
                     _2788,
                     _2797,
                     _2806,
                     _2815,
                     _2824,
                     _2833,
                     _2842 };
    assign _2883 = _2843 & _2882;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2927 <= _2870;
        else
            _2927 <= _2924;
    end
    assign _2934 = { _2927,
                     _2930,
                     _2933 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2893 <= _1337;
        else
            _2893 <= _1480;
    end
    assign _2900 = { _2893,
                     _2895,
                     _2896,
                     _2899 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2889 <= _2870;
        else
            _2889 <= f_winner;
    end
    assign _2886 = _1492[5:4];
    assign _2890 = { _2886,
                     _2889 };
    assign _2885 = _1492[3:0];
    assign _2884 = _1483[5:4];
    always @* begin
        case (_2884)
        0:
            _2935 = _2885;
        1:
            _2935 = _2890;
        2:
            _2935 = _2900;
        default:
            _2935 = _2934;
        endcase
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2940 <= _1337;
        else
            _2940 <= f_viol_now;
    end
    assign _7887 = ~ _111;
    assign _7886 = ~ _112;
    assign _7888 = { _364,
                     _122,
                     _120,
                     _113,
                     _7886,
                     _7887,
                     _110,
                     _109 };
    assign _2996 = _2972 ? _2995 : _2975;
    assign _34 = _2996;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2975 <= _1572;
        else
            _2975 <= _34;
    end
    assign _35 = _2975;
    assign _7881 = _5955 ? _1572 : _35;
    assign _3211 = 5'b11111;
    assign _3212 = _36 == _3211;
    assign _3213 = _3000 & _3212;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3214 <= _1572;
        else
            if (_3213)
                _3214 <= _248;
    end
    assign _3205 = 5'b11110;
    assign _3206 = _36 == _3205;
    assign _3207 = _3000 & _3206;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3208 <= _1572;
        else
            if (_3207)
                _3208 <= _248;
    end
    assign _3199 = 5'b11101;
    assign _3200 = _36 == _3199;
    assign _3201 = _3000 & _3200;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3202 <= _1572;
        else
            if (_3201)
                _3202 <= _248;
    end
    assign _3193 = 5'b11100;
    assign _3194 = _36 == _3193;
    assign _3195 = _3000 & _3194;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3196 <= _1572;
        else
            if (_3195)
                _3196 <= _248;
    end
    assign _3187 = 5'b11011;
    assign _3188 = _36 == _3187;
    assign _3189 = _3000 & _3188;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3190 <= _1572;
        else
            if (_3189)
                _3190 <= _248;
    end
    assign _3181 = 5'b11010;
    assign _3182 = _36 == _3181;
    assign _3183 = _3000 & _3182;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3184 <= _1572;
        else
            if (_3183)
                _3184 <= _248;
    end
    assign _3175 = 5'b11001;
    assign _3176 = _36 == _3175;
    assign _3177 = _3000 & _3176;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3178 <= _1572;
        else
            if (_3177)
                _3178 <= _248;
    end
    assign _3169 = 5'b11000;
    assign _3170 = _36 == _3169;
    assign _3171 = _3000 & _3170;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3172 <= _1572;
        else
            if (_3171)
                _3172 <= _248;
    end
    assign _3163 = 5'b10111;
    assign _3164 = _36 == _3163;
    assign _3165 = _3000 & _3164;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3166 <= _1572;
        else
            if (_3165)
                _3166 <= _248;
    end
    assign _3157 = 5'b10110;
    assign _3158 = _36 == _3157;
    assign _3159 = _3000 & _3158;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3160 <= _1572;
        else
            if (_3159)
                _3160 <= _248;
    end
    assign _3151 = 5'b10101;
    assign _3152 = _36 == _3151;
    assign _3153 = _3000 & _3152;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3154 <= _1572;
        else
            if (_3153)
                _3154 <= _248;
    end
    assign _3145 = 5'b10100;
    assign _3146 = _36 == _3145;
    assign _3147 = _3000 & _3146;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3148 <= _1572;
        else
            if (_3147)
                _3148 <= _248;
    end
    assign _3139 = 5'b10011;
    assign _3140 = _36 == _3139;
    assign _3141 = _3000 & _3140;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3142 <= _1572;
        else
            if (_3141)
                _3142 <= _248;
    end
    assign _3133 = 5'b10010;
    assign _3134 = _36 == _3133;
    assign _3135 = _3000 & _3134;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3136 <= _1572;
        else
            if (_3135)
                _3136 <= _248;
    end
    assign _3127 = 5'b10001;
    assign _3128 = _36 == _3127;
    assign _3129 = _3000 & _3128;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3130 <= _1572;
        else
            if (_3129)
                _3130 <= _248;
    end
    assign _3121 = 5'b10000;
    assign _3122 = _36 == _3121;
    assign _3123 = _3000 & _3122;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3124 <= _1572;
        else
            if (_3123)
                _3124 <= _248;
    end
    assign _3115 = 5'b01111;
    assign _3116 = _36 == _3115;
    assign _3117 = _3000 & _3116;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3118 <= _1572;
        else
            if (_3117)
                _3118 <= _248;
    end
    assign _3109 = 5'b01110;
    assign _3110 = _36 == _3109;
    assign _3111 = _3000 & _3110;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3112 <= _1572;
        else
            if (_3111)
                _3112 <= _248;
    end
    assign _3103 = 5'b01101;
    assign _3104 = _36 == _3103;
    assign _3105 = _3000 & _3104;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3106 <= _1572;
        else
            if (_3105)
                _3106 <= _248;
    end
    assign _3097 = 5'b01100;
    assign _3098 = _36 == _3097;
    assign _3099 = _3000 & _3098;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3100 <= _1572;
        else
            if (_3099)
                _3100 <= _248;
    end
    assign _3091 = 5'b01011;
    assign _3092 = _36 == _3091;
    assign _3093 = _3000 & _3092;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3094 <= _1572;
        else
            if (_3093)
                _3094 <= _248;
    end
    assign _3085 = 5'b01010;
    assign _3086 = _36 == _3085;
    assign _3087 = _3000 & _3086;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3088 <= _1572;
        else
            if (_3087)
                _3088 <= _248;
    end
    assign _3079 = 5'b01001;
    assign _3080 = _36 == _3079;
    assign _3081 = _3000 & _3080;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3082 <= _1572;
        else
            if (_3081)
                _3082 <= _248;
    end
    assign _3073 = 5'b01000;
    assign _3074 = _36 == _3073;
    assign _3075 = _3000 & _3074;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3076 <= _1572;
        else
            if (_3075)
                _3076 <= _248;
    end
    assign _3067 = 5'b00111;
    assign _3068 = _36 == _3067;
    assign _3069 = _3000 & _3068;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3070 <= _1572;
        else
            if (_3069)
                _3070 <= _248;
    end
    assign _3061 = 5'b00110;
    assign _3062 = _36 == _3061;
    assign _3063 = _3000 & _3062;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3064 <= _1572;
        else
            if (_3063)
                _3064 <= _248;
    end
    assign _3055 = 5'b00101;
    assign _3056 = _36 == _3055;
    assign _3057 = _3000 & _3056;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3058 <= _1572;
        else
            if (_3057)
                _3058 <= _248;
    end
    assign _3049 = 5'b00100;
    assign _3050 = _36 == _3049;
    assign _3051 = _3000 & _3050;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3052 <= _1572;
        else
            if (_3051)
                _3052 <= _248;
    end
    assign _3043 = 5'b00011;
    assign _3044 = _36 == _3043;
    assign _3045 = _3000 & _3044;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3046 <= _1572;
        else
            if (_3045)
                _3046 <= _248;
    end
    assign _3037 = 5'b00010;
    assign _3038 = _36 == _3037;
    assign _3039 = _3000 & _3038;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3040 <= _1572;
        else
            if (_3039)
                _3040 <= _248;
    end
    assign _3031 = 5'b00001;
    assign _3032 = _36 == _3031;
    assign _3033 = _3000 & _3032;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3034 <= _1572;
        else
            if (_3033)
                _3034 <= _248;
    end
    assign _3025 = 5'b00000;
    assign _3007 = f_rx_rc[4:0];
    assign _3008 = _3006 + _3007;
    assign _3002 = _36 + _3031;
    assign _3003 = _3000 ? _3002 : _36;
    assign _3009 = _245 ? _3008 : _3003;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3012 <= _3025;
        else
            _3012 <= _3009;
    end
    assign _36 = _3012;
    assign _3026 = _36 == _3025;
    assign _3027 = _3000 & _3026;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3028 <= _1572;
        else
            if (_3027)
                _3028 <= _248;
    end
    assign _3021 = _3006 + _3031;
    assign _3022 = _3019 ? _3021 : _3006;
    assign _37 = _3022;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3006 <= _3025;
        else
            _3006 <= _37;
    end
    always @* begin
        case (_3006)
        0:
            _3215 = _3028;
        1:
            _3215 = _3034;
        2:
            _3215 = _3040;
        3:
            _3215 = _3046;
        4:
            _3215 = _3052;
        5:
            _3215 = _3058;
        6:
            _3215 = _3064;
        7:
            _3215 = _3070;
        8:
            _3215 = _3076;
        9:
            _3215 = _3082;
        10:
            _3215 = _3088;
        11:
            _3215 = _3094;
        12:
            _3215 = _3100;
        13:
            _3215 = _3106;
        14:
            _3215 = _3112;
        15:
            _3215 = _3118;
        16:
            _3215 = _3124;
        17:
            _3215 = _3130;
        18:
            _3215 = _3136;
        19:
            _3215 = _3142;
        20:
            _3215 = _3148;
        21:
            _3215 = _3154;
        22:
            _3215 = _3160;
        23:
            _3215 = _3166;
        24:
            _3215 = _3172;
        25:
            _3215 = _3178;
        26:
            _3215 = _3184;
        27:
            _3215 = _3190;
        28:
            _3215 = _3196;
        29:
            _3215 = _3202;
        30:
            _3215 = _3208;
        default:
            _3215 = _3214;
        endcase
    end
    assign _38 = _3215;
    assign _7878 = _112 ? _1572 : _38;
    assign _7872 = _59[47:40];
    assign _7871 = _59[39:32];
    assign _7870 = _59[31:24];
    assign _7869 = _59[23:16];
    assign _7868 = _59[15:8];
    assign _3755 = 3'b111;
    assign _3756 = _3222 == _3755;
    assign _3757 = _3219 & _3756;
    assign _3754 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3758 <= _3754;
        else
            if (_3757)
                _3758 <= _57;
    end
    assign _3749 = 3'b110;
    assign _3750 = _3222 == _3749;
    assign _3751 = _3219 & _3750;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3752 <= _3754;
        else
            if (_3751)
                _3752 <= _57;
    end
    assign _3743 = 3'b101;
    assign _3744 = _3222 == _3743;
    assign _3745 = _3219 & _3744;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3746 <= _3754;
        else
            if (_3745)
                _3746 <= _57;
    end
    assign _3737 = 3'b100;
    assign _3738 = _3222 == _3737;
    assign _3739 = _3219 & _3738;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3740 <= _3754;
        else
            if (_3739)
                _3740 <= _57;
    end
    assign _3731 = 3'b011;
    assign _3732 = _3222 == _3731;
    assign _3733 = _3219 & _3732;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3734 <= _3754;
        else
            if (_3733)
                _3734 <= _57;
    end
    assign _3725 = 3'b010;
    assign _3726 = _3222 == _3725;
    assign _3727 = _3219 & _3726;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3728 <= _3754;
        else
            if (_3727)
                _3728 <= _57;
    end
    assign _3719 = 3'b001;
    assign _3720 = _3222 == _3719;
    assign _3721 = _3219 & _3720;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3722 <= _3754;
        else
            if (_3721)
                _3722 <= _57;
    end
    assign _3224 = _3222 + _3719;
    assign _3225 = _3219 ? _3224 : _3222;
    assign _39 = _3225;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3222 <= _1345;
        else
            _3222 <= _39;
    end
    assign _3714 = _3222 == _1345;
    assign _3715 = _3219 & _3714;
    assign _2922 = { _2914,
                     f_unexp_now };
    assign _2924 = f_amb_now ? _2870 : _2922;
    assign _3694 = _3584 - _3689;
    assign _3233 = 29'b00000000000000000000000000000;
    assign _3235 = 29'b00000000000000000000000000001;
    assign _3236 = ts_hi_m1_n - _3235;
    assign _3229 = ts_reg[2:0];
    assign _3231 = _3229 == _3755;
    assign _3237 = _3231 ? _3236 : ts_hi_m1_n;
    assign _40 = _3237;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            ts_hi_m1_n <= _3233;
        else
            ts_hi_m1_n <= _40;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3691 = ts_reg[31:3];
    assign _3255 = _3242 + _3719;
    assign _3251 = _3242 == _3755;
    assign _3252 = ~ _3251;
    assign _3249 = _890[0:0];
    assign _3253 = _3249 & _3252;
    assign _3256 = _3253 ? _3255 : _3242;
    assign _3246 = _890[0:0];
    assign _3247 = ~ _3246;
    assign _3244 = f_changed[0:0];
    assign _3243 = f_chg_now[0:0];
    assign _3245 = _3243 & _3244;
    assign _3248 = _3245 & _3247;
    assign _3258 = _3248 ? _3719 : _3256;
    assign _3239 = _385 == _1563;
    assign _3259 = _3239 ? _3258 : _3242;
    assign _41 = _3259;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3242 <= _1345;
        else
            _3242 <= _41;
    end
    assign _3682 = _890[0:0];
    assign _3684 = _3682 ? _3242 : _1345;
    assign _3276 = _3263 + _3719;
    assign _3272 = _3263 == _3755;
    assign _3273 = ~ _3272;
    assign _3270 = _890[1:1];
    assign _3274 = _3270 & _3273;
    assign _3277 = _3274 ? _3276 : _3263;
    assign _3267 = _890[1:1];
    assign _3268 = ~ _3267;
    assign _3265 = f_changed[1:1];
    assign _3264 = f_chg_now[1:1];
    assign _3266 = _3264 & _3265;
    assign _3269 = _3266 & _3268;
    assign _3279 = _3269 ? _3719 : _3277;
    assign _3260 = _385 == _1563;
    assign _3280 = _3260 ? _3279 : _3263;
    assign _42 = _3280;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3263 <= _1345;
        else
            _3263 <= _42;
    end
    assign _3679 = _890[1:1];
    assign _3681 = _3679 ? _3263 : _1345;
    assign _3685 = _3641 ? _3684 : _3681;
    assign _3297 = _3284 + _3719;
    assign _3293 = _3284 == _3755;
    assign _3294 = ~ _3293;
    assign _3291 = _890[2:2];
    assign _3295 = _3291 & _3294;
    assign _3298 = _3295 ? _3297 : _3284;
    assign _3288 = _890[2:2];
    assign _3289 = ~ _3288;
    assign _3286 = f_changed[2:2];
    assign _3285 = f_chg_now[2:2];
    assign _3287 = _3285 & _3286;
    assign _3290 = _3287 & _3289;
    assign _3300 = _3290 ? _3719 : _3298;
    assign _3281 = _385 == _1563;
    assign _3301 = _3281 ? _3300 : _3284;
    assign _43 = _3301;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3284 <= _1345;
        else
            _3284 <= _43;
    end
    assign _3675 = _890[2:2];
    assign _3677 = _3675 ? _3284 : _1345;
    assign _3318 = _3305 + _3719;
    assign _3314 = _3305 == _3755;
    assign _3315 = ~ _3314;
    assign _3312 = _890[3:3];
    assign _3316 = _3312 & _3315;
    assign _3319 = _3316 ? _3318 : _3305;
    assign _3309 = _890[3:3];
    assign _3310 = ~ _3309;
    assign _3307 = f_changed[3:3];
    assign _3306 = f_chg_now[3:3];
    assign _3308 = _3306 & _3307;
    assign _3311 = _3308 & _3310;
    assign _3321 = _3311 ? _3719 : _3319;
    assign _3302 = _385 == _1563;
    assign _3322 = _3302 ? _3321 : _3305;
    assign _44 = _3322;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3305 <= _1345;
        else
            _3305 <= _44;
    end
    assign _3672 = _890[3:3];
    assign _3674 = _3672 ? _3305 : _1345;
    assign _3678 = _3644 ? _3677 : _3674;
    assign _3686 = _3643 ? _3685 : _3678;
    assign _3339 = _3326 + _3719;
    assign _3335 = _3326 == _3755;
    assign _3336 = ~ _3335;
    assign _3333 = _890[4:4];
    assign _3337 = _3333 & _3336;
    assign _3340 = _3337 ? _3339 : _3326;
    assign _3330 = _890[4:4];
    assign _3331 = ~ _3330;
    assign _3328 = f_changed[4:4];
    assign _3327 = f_chg_now[4:4];
    assign _3329 = _3327 & _3328;
    assign _3332 = _3329 & _3331;
    assign _3342 = _3332 ? _3719 : _3340;
    assign _3323 = _385 == _1563;
    assign _3343 = _3323 ? _3342 : _3326;
    assign _45 = _3343;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3326 <= _1345;
        else
            _3326 <= _45;
    end
    assign _3667 = _890[4:4];
    assign _3669 = _3667 ? _3326 : _1345;
    assign _3360 = _3347 + _3719;
    assign _3356 = _3347 == _3755;
    assign _3357 = ~ _3356;
    assign _3354 = _890[5:5];
    assign _3358 = _3354 & _3357;
    assign _3361 = _3358 ? _3360 : _3347;
    assign _3351 = _890[5:5];
    assign _3352 = ~ _3351;
    assign _3349 = f_changed[5:5];
    assign _3348 = f_chg_now[5:5];
    assign _3350 = _3348 & _3349;
    assign _3353 = _3350 & _3352;
    assign _3363 = _3353 ? _3719 : _3361;
    assign _3344 = _385 == _1563;
    assign _3364 = _3344 ? _3363 : _3347;
    assign _46 = _3364;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3347 <= _1345;
        else
            _3347 <= _46;
    end
    assign _3664 = _890[5:5];
    assign _3666 = _3664 ? _3347 : _1345;
    assign _3670 = _3648 ? _3669 : _3666;
    assign _3381 = _3368 + _3719;
    assign _3377 = _3368 == _3755;
    assign _3378 = ~ _3377;
    assign _3375 = _890[6:6];
    assign _3379 = _3375 & _3378;
    assign _3382 = _3379 ? _3381 : _3368;
    assign _3372 = _890[6:6];
    assign _3373 = ~ _3372;
    assign _3370 = f_changed[6:6];
    assign _3369 = f_chg_now[6:6];
    assign _3371 = _3369 & _3370;
    assign _3374 = _3371 & _3373;
    assign _3384 = _3374 ? _3719 : _3382;
    assign _3365 = _385 == _1563;
    assign _3385 = _3365 ? _3384 : _3368;
    assign _47 = _3385;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3368 <= _1345;
        else
            _3368 <= _47;
    end
    assign _3660 = _890[6:6];
    assign _3662 = _3660 ? _3368 : _1345;
    assign _3402 = _3389 + _3719;
    assign _3398 = _3389 == _3755;
    assign _3399 = ~ _3398;
    assign _3396 = _890[7:7];
    assign _3400 = _3396 & _3399;
    assign _3403 = _3400 ? _3402 : _3389;
    assign _3393 = _890[7:7];
    assign _3394 = ~ _3393;
    assign _3391 = f_changed[7:7];
    assign _3390 = f_chg_now[7:7];
    assign _3392 = _3390 & _3391;
    assign _3395 = _3392 & _3394;
    assign _3405 = _3395 ? _3719 : _3403;
    assign _3386 = _385 == _1563;
    assign _3406 = _3386 ? _3405 : _3389;
    assign _48 = _3406;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3389 <= _1345;
        else
            _3389 <= _48;
    end
    assign _3657 = _890[7:7];
    assign _3659 = _3657 ? _3389 : _1345;
    assign _3663 = _3651 ? _3662 : _3659;
    assign _3671 = _3650 ? _3670 : _3663;
    assign _3687 = _3647 ? _3686 : _3671;
    assign _3652 = _919[7:7];
    assign _3651 = _919[6:6];
    assign _3653 = _3651 | _3652;
    assign _3649 = _919[5:5];
    assign _3648 = _919[4:4];
    assign _3650 = _3648 | _3649;
    assign _3654 = _3650 | _3653;
    assign _3645 = _919[3:3];
    assign _3644 = _919[2:2];
    assign _3646 = _3644 | _3645;
    assign _3642 = _919[1:1];
    assign _3641 = _919[0:0];
    assign _3643 = _3641 | _3642;
    assign _3647 = _3643 | _3646;
    assign _3655 = _3647 | _3654;
    assign _3688 = _3655 ? _3687 : _1345;
    assign _3425 = _3412 + _3719;
    assign _3421 = _3412 == _3755;
    assign _3422 = ~ _3421;
    assign _3419 = f_changed[0:0];
    assign _3423 = _3419 & _3422;
    assign _3426 = _3423 ? _3425 : _3412;
    assign _3416 = f_changed[0:0];
    assign _3417 = ~ _3416;
    assign _3415 = f_chg_now[0:0];
    assign _3418 = _3415 & _3417;
    assign _3428 = _3418 ? _3719 : _3426;
    assign _3409 = _385 == _1564;
    assign _3414 = _3409 ? _1345 : _3412;
    assign _3407 = _385 == _1563;
    assign _3429 = _3407 ? _3428 : _3414;
    assign _49 = _3429;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3412 <= _1345;
        else
            _3412 <= _49;
    end
    assign _3630 = f_watch[0:0];
    assign _3629 = f_changed[0:0];
    assign _3631 = _3629 & _3630;
    assign _3633 = _3631 ? _3412 : _1345;
    assign _3447 = _3434 + _3719;
    assign _3443 = _3434 == _3755;
    assign _3444 = ~ _3443;
    assign _3441 = f_changed[1:1];
    assign _3445 = _3441 & _3444;
    assign _3448 = _3445 ? _3447 : _3434;
    assign _3438 = f_changed[1:1];
    assign _3439 = ~ _3438;
    assign _3437 = f_chg_now[1:1];
    assign _3440 = _3437 & _3439;
    assign _3450 = _3440 ? _3719 : _3448;
    assign _3431 = _385 == _1564;
    assign _3436 = _3431 ? _1345 : _3434;
    assign _3430 = _385 == _1563;
    assign _3451 = _3430 ? _3450 : _3436;
    assign _50 = _3451;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3434 <= _1345;
        else
            _3434 <= _50;
    end
    assign _3625 = f_watch[1:1];
    assign _3624 = f_changed[1:1];
    assign _3626 = _3624 & _3625;
    assign _3628 = _3626 ? _3434 : _1345;
    assign _3634 = _3628 < _3633;
    assign _3635 = _3634 ? _3633 : _3628;
    assign _3469 = _3456 + _3719;
    assign _3465 = _3456 == _3755;
    assign _3466 = ~ _3465;
    assign _3463 = f_changed[2:2];
    assign _3467 = _3463 & _3466;
    assign _3470 = _3467 ? _3469 : _3456;
    assign _3460 = f_changed[2:2];
    assign _3461 = ~ _3460;
    assign _3459 = f_chg_now[2:2];
    assign _3462 = _3459 & _3461;
    assign _3472 = _3462 ? _3719 : _3470;
    assign _3453 = _385 == _1564;
    assign _3458 = _3453 ? _1345 : _3456;
    assign _3452 = _385 == _1563;
    assign _3473 = _3452 ? _3472 : _3458;
    assign _51 = _3473;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3456 <= _1345;
        else
            _3456 <= _51;
    end
    assign _3618 = f_watch[2:2];
    assign _3617 = f_changed[2:2];
    assign _3619 = _3617 & _3618;
    assign _3621 = _3619 ? _3456 : _1345;
    assign _3491 = _3478 + _3719;
    assign _3487 = _3478 == _3755;
    assign _3488 = ~ _3487;
    assign _3485 = f_changed[3:3];
    assign _3489 = _3485 & _3488;
    assign _3492 = _3489 ? _3491 : _3478;
    assign _3482 = f_changed[3:3];
    assign _3483 = ~ _3482;
    assign _3481 = f_chg_now[3:3];
    assign _3484 = _3481 & _3483;
    assign _3494 = _3484 ? _3719 : _3492;
    assign _3475 = _385 == _1564;
    assign _3480 = _3475 ? _1345 : _3478;
    assign _3474 = _385 == _1563;
    assign _3495 = _3474 ? _3494 : _3480;
    assign _52 = _3495;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3478 <= _1345;
        else
            _3478 <= _52;
    end
    assign _3613 = f_watch[3:3];
    assign _3612 = f_changed[3:3];
    assign _3614 = _3612 & _3613;
    assign _3616 = _3614 ? _3478 : _1345;
    assign _3622 = _3616 < _3621;
    assign _3623 = _3622 ? _3621 : _3616;
    assign _3636 = _3623 < _3635;
    assign _3637 = _3636 ? _3635 : _3623;
    assign _3513 = _3500 + _3719;
    assign _3509 = _3500 == _3755;
    assign _3510 = ~ _3509;
    assign _3507 = f_changed[4:4];
    assign _3511 = _3507 & _3510;
    assign _3514 = _3511 ? _3513 : _3500;
    assign _3504 = f_changed[4:4];
    assign _3505 = ~ _3504;
    assign _3503 = f_chg_now[4:4];
    assign _3506 = _3503 & _3505;
    assign _3516 = _3506 ? _3719 : _3514;
    assign _3497 = _385 == _1564;
    assign _3502 = _3497 ? _1345 : _3500;
    assign _3496 = _385 == _1563;
    assign _3517 = _3496 ? _3516 : _3502;
    assign _53 = _3517;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3500 <= _1345;
        else
            _3500 <= _53;
    end
    assign _3604 = f_watch[4:4];
    assign _3603 = f_changed[4:4];
    assign _3605 = _3603 & _3604;
    assign _3607 = _3605 ? _3500 : _1345;
    assign _3535 = _3522 + _3719;
    assign _3531 = _3522 == _3755;
    assign _3532 = ~ _3531;
    assign _3529 = f_changed[5:5];
    assign _3533 = _3529 & _3532;
    assign _3536 = _3533 ? _3535 : _3522;
    assign _3526 = f_changed[5:5];
    assign _3527 = ~ _3526;
    assign _3525 = f_chg_now[5:5];
    assign _3528 = _3525 & _3527;
    assign _3538 = _3528 ? _3719 : _3536;
    assign _3519 = _385 == _1564;
    assign _3524 = _3519 ? _1345 : _3522;
    assign _3518 = _385 == _1563;
    assign _3539 = _3518 ? _3538 : _3524;
    assign _54 = _3539;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3522 <= _1345;
        else
            _3522 <= _54;
    end
    assign _3599 = f_watch[5:5];
    assign _3598 = f_changed[5:5];
    assign _3600 = _3598 & _3599;
    assign _3602 = _3600 ? _3522 : _1345;
    assign _3608 = _3602 < _3607;
    assign _3609 = _3608 ? _3607 : _3602;
    assign _3557 = _3544 + _3719;
    assign _3553 = _3544 == _3755;
    assign _3554 = ~ _3553;
    assign _3551 = f_changed[6:6];
    assign _3555 = _3551 & _3554;
    assign _3558 = _3555 ? _3557 : _3544;
    assign _3548 = f_changed[6:6];
    assign _3549 = ~ _3548;
    assign _3547 = f_chg_now[6:6];
    assign _3550 = _3547 & _3549;
    assign _3560 = _3550 ? _3719 : _3558;
    assign _3541 = _385 == _1564;
    assign _3546 = _3541 ? _1345 : _3544;
    assign _3540 = _385 == _1563;
    assign _3561 = _3540 ? _3560 : _3546;
    assign _55 = _3561;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3544 <= _1345;
        else
            _3544 <= _55;
    end
    assign _3592 = f_watch[6:6];
    assign _3591 = f_changed[6:6];
    assign _3593 = _3591 & _3592;
    assign _3595 = _3593 ? _3544 : _1345;
    assign _3579 = _3566 + _3719;
    assign _3575 = _3566 == _3755;
    assign _3576 = ~ _3575;
    assign _3573 = f_changed[7:7];
    assign _3577 = _3573 & _3576;
    assign _3580 = _3577 ? _3579 : _3566;
    assign _3570 = f_changed[7:7];
    assign _3571 = ~ _3570;
    assign _3569 = f_chg_now[7:7];
    assign _3572 = _3569 & _3571;
    assign _3582 = _3572 ? _3719 : _3580;
    assign _3563 = _385 == _1564;
    assign _3568 = _3563 ? _1345 : _3566;
    assign _3562 = _385 == _1563;
    assign _3583 = _3562 ? _3582 : _3568;
    assign _56 = _3583;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3566 <= _1345;
        else
            _3566 <= _56;
    end
    assign _3587 = f_watch[7:7];
    assign _3586 = f_changed[7:7];
    assign _3588 = _3586 & _3587;
    assign _3590 = _3588 ? _3566 : _1345;
    assign _3596 = _3590 < _3595;
    assign _3597 = _3596 ? _3595 : _3590;
    assign _3610 = _3597 < _3609;
    assign _3611 = _3610 ? _3609 : _3597;
    assign _3638 = _3611 < _3637;
    assign _3639 = _3638 ? _3637 : _3611;
    assign _3640 = f_unexp_now ? _3639 : _1345;
    assign _3689 = f_amb_now ? _3688 : _3640;
    assign _3584 = ts_reg[2:0];
    assign _3690 = _3584 < _3689;
    assign _3693 = _3690 ? ts_hi_m1 : _3691;
    assign _3695 = { _3693,
                     _3694 };
    assign _3696 = { _3695,
                     _1492,
                     _2924,
                     _408 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3699 <= _3754;
        else
            _3699 <= _3696;
    end
    assign _57 = _3699;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3716 <= _3754;
        else
            if (_3715)
                _3716 <= _57;
    end
    assign _3709 = _3707 + _3719;
    assign _3710 = _3704 ? _3709 : _3707;
    assign _58 = _3710;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3707 <= _1345;
        else
            _3707 <= _58;
    end
    always @* begin
        case (_3707)
        0:
            _3759 = _3716;
        1:
            _3759 = _3722;
        2:
            _3759 = _3728;
        3:
            _3759 = _3734;
        4:
            _3759 = _3740;
        5:
            _3759 = _3746;
        6:
            _3759 = _3752;
        default:
            _3759 = _3758;
        endcase
    end
    assign _59 = _3759;
    assign _7867 = _59[7:0];
    assign _7866 = _1620[2:0];
    always @* begin
        case (_7866)
        0:
            _7873 = _7867;
        1:
            _7873 = _7868;
        2:
            _7873 = _7869;
        3:
            _7873 = _7870;
        4:
            _7873 = _7871;
        default:
            _7873 = _7872;
        endcase
    end
    assign _7875 = _111 ? _1572 : _7873;
    assign _7864 = _62[31:24];
    assign _7863 = _62[23:16];
    assign _7862 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3760 = ~ f_sweeping;
    assign _3761 = _1600 & _3760;
    assign _3763 = _3761 ? _61 : _1539;
    assign _62 = _3763;
    assign _7861 = _62[7:0];
    assign _7860 = _1620[1:0];
    always @* begin
        case (_7860)
        0:
            _7865 = _7861;
        1:
            _7865 = _7862;
        2:
            _7865 = _7863;
        default:
            _7865 = _7864;
        endcase
    end
    assign _7854 = 6'b000000;
    assign _7855 = { _7854,
                     _2000 };
    assign _7853 = { _1345,
                     _6180 };
    assign _7851 = _63[15:8];
    assign _63 = _3766;
    assign _7850 = _63[7:0];
    assign _64 = _762;
    assign _7848 = _65[23:20];
    assign _7849 = { _2509,
                     _7848 };
    assign _7846 = _65[19:12];
    assign _7844 = _65[11:8];
    assign _7845 = { _2509,
                     _7844 };
    assign _3767 = { _2045,
                     _2393 };
    assign _65 = _3767;
    assign _7842 = _65[7:0];
    assign _7841 = _72[39:32];
    assign _7840 = _72[31:24];
    assign _7839 = _72[23:16];
    assign _7838 = _72[15:8];
    assign _3803 = _3797 + _2727;
    assign _3799 = _3797 == _1570;
    assign _3800 = ~ _3799;
    assign _3791 = ~ g_rx_push_0;
    assign _3788 = _2369 == _1345;
    assign _3789 = ~ _3788;
    assign _3785 = _2078 | _802;
    assign _3782 = ~ _2332;
    assign _3783 = _3781 & _3782;
    assign _3784 = _3783 & _2082;
    assign _3786 = _3784 & _3785;
    assign _3790 = _3786 & _3789;
    assign _3792 = _3790 & _3791;
    assign _3778 = _3773 & _3777;
    assign _3793 = _3778 | _3792;
    assign _3794 = _3793 | _104;
    assign _3801 = _3794 & _3800;
    assign _3804 = _3801 ? _3803 : _3797;
    assign _3806 = _3770 ? _1572 : _3804;
    assign _66 = _3806;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3797 <= _1572;
        else
            _3797 <= _66;
    end
    assign _3845 = _3839 + _2727;
    assign _3841 = _3839 == _1570;
    assign _3842 = ~ _3841;
    assign _3833 = ~ g_rx_push;
    assign _3830 = _1975 == _1345;
    assign _3831 = ~ _3830;
    assign _3827 = _1681 | _816;
    assign _3824 = ~ _1938;
    assign _3825 = _3823 & _3824;
    assign _3826 = _3825 & _1685;
    assign _3828 = _3826 & _3827;
    assign _3832 = _3828 & _3831;
    assign _3834 = _3832 & _3833;
    assign _3777 = _3774 ? _3776 : _776;
    assign _3819 = _3816 & _3777;
    assign _3820 = _3818 | _3819;
    assign _3835 = _3820 | _3834;
    assign _3836 = _3835 | _103;
    assign _3843 = _3836 & _3842;
    assign _3846 = _3843 ? _3845 : _3839;
    assign _3848 = _3770 ? _1572 : _3846;
    assign _67 = _3848;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3839 <= _1572;
        else
            _3839 <= _67;
    end
    assign _3891 = _3885 + _2727;
    assign _3887 = _3885 == _1570;
    assign _3888 = ~ _3887;
    assign _3881 = _3878 & _776;
    assign _3882 = _3880 | _3881;
    assign _3889 = _3882 & _3888;
    assign _3892 = _3889 ? _3891 : _3885;
    assign _3894 = _3770 ? _1572 : _3892;
    assign _68 = _3894;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3885 <= _1572;
        else
            _3885 <= _68;
    end
    assign _3904 = _3898 + _2727;
    assign _3900 = _3898 == _1570;
    assign _3901 = ~ _3900;
    assign _3902 = _3895 & _3901;
    assign _3905 = _3902 ? _3904 : _3898;
    assign _3907 = _3770 ? _1572 : _3905;
    assign _69 = _3907;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3898 <= _1572;
        else
            _3898 <= _69;
    end
    assign _3936 = _3930 + _2727;
    assign _3932 = _3930 == _1570;
    assign _3933 = ~ _3932;
    assign _3934 = _3927 & _3933;
    assign _3937 = _3934 ? _3936 : _3930;
    assign _3921 = _1550[5:5];
    assign _3920 = _3918 == _2509;
    assign _3922 = _3920 ? _3921 : _1337;
    assign _3923 = _3916 ? _3922 : _1337;
    assign _70 = _3923;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3770 <= _1337;
        else
            _3770 <= _70;
    end
    assign _3939 = _3770 ? _1572 : _3937;
    assign _71 = _3939;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3930 <= _1572;
        else
            _3930 <= _71;
    end
    assign _3940 = { _3930,
                     _3898,
                     _3885,
                     _3839,
                     _3797 };
    assign _72 = _3940;
    assign _7837 = _72[7:0];
    assign _7836 = _1620[3:0];
    always @* begin
        case (_7836)
        0:
            _7857 = _7837;
        1:
            _7857 = _7838;
        2:
            _7857 = _7839;
        3:
            _7857 = _7840;
        4:
            _7857 = _7841;
        5:
            _7857 = _7842;
        6:
            _7857 = _7845;
        7:
            _7857 = _7846;
        8:
            _7857 = _7849;
        9:
            _7857 = _64;
        10:
            _7857 = _7850;
        11:
            _7857 = _7851;
        12:
            _7857 = _7853;
        13:
            _7857 = _7855;
        default:
            _7857 = _1572;
        endcase
    end
    assign _7833 = { _3025,
                     _822 };
    assign _73 = _1662;
    assign _7831 = { gnd,
                     _73 };
    assign _7830 = { _1345,
                     _2955 };
    assign _7827 = _2943[4:0];
    assign _7825 = _2943[5:5];
    assign _7828 = { _7825,
                     _2870,
                     _7827 };
    assign _7824 = 8'b01000000;
    assign _7823 = 8'b00100000;
    assign _7822 = 8'b00100100;
    assign _7821 = 8'b00000010;
    assign _3996 = 1'b1;
    assign _3958 = f_act_en & _3957;
    assign _3992 = _3958 & _3991;
    assign _3997 = _3992 ? _3996 : _3995;
    assign _3999 = _3943 ? _1337 : _3997;
    assign _74 = _3999;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3995 <= _1337;
        else
            _3995 <= _74;
    end
    assign _75 = _3995;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7820 = { _77,
                     _76,
                     _75,
                     _3025 };
    assign _4008 = _1620[3:0];
    assign _4010 = _4008 == _2499;
    assign _4011 = _4010 ? _1550 : _2756;
    assign _4012 = _4007 ? _4011 : _2756;
    assign _78 = _4012;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2756 <= _1572;
        else
            _2756 <= _78;
    end
    assign _4013 = _1620[3:0];
    assign _4015 = _4013 == _2504;
    assign _4016 = _4015 ? _1550 : _2759;
    assign _4017 = _4007 ? _4016 : _2759;
    assign _79 = _4017;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2759 <= _1572;
        else
            _2759 <= _79;
    end
    assign _4018 = _1620[3:0];
    assign _4020 = _4018 == _2509;
    assign _4021 = _4020 ? _1550 : _2762;
    assign _4022 = _4007 ? _4021 : _2762;
    assign _80 = _4022;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2762 <= _1572;
        else
            _2762 <= _80;
    end
    assign _7818 = _1620[3:0];
    always @* begin
        case (_7818)
        0:
            _7834 = _2762;
        1:
            _7834 = _2759;
        2:
            _7834 = _2756;
        3:
            _7834 = _7820;
        4:
            _7834 = _7821;
        5:
            _7834 = _7822;
        6:
            _7834 = _7823;
        7:
            _7834 = _7824;
        8:
            _7834 = _7485;
        9:
            _7834 = _7493;
        10:
            _7834 = _7501;
        11:
            _7834 = _7509;
        12:
            _7834 = _7828;
        13:
            _7834 = _7830;
        14:
            _7834 = _7831;
        default:
            _7834 = _7833;
        endcase
    end
    assign _7816 = _83[15:8];
    assign _4074 = _4072 ? _3719 : _4045;
    assign _4044 = f_lane0_out ? _3737 : _3725;
    assign _4045 = _4038 ? _4044 : _4041;
    assign _4075 = _2272 ? _4074 : _4045;
    assign _4077 = _4024 ? _1345 : _4075;
    assign _4079 = _3781 ? _1345 : _4077;
    assign _81 = _4079;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4041 <= _1345;
        else
            _4041 <= _81;
    end
    assign _4138 = { _802,
                     _805,
                     _808,
                     _811,
                     gnd,
                     _4041 };
    assign _4131 = _4129 ? _3719 : _4102;
    assign _4101 = f_lane1_out ? _3737 : _3725;
    assign _4102 = _4095 ? _4101 : _4098;
    assign _4132 = _1878 ? _4131 : _4102;
    assign _4134 = _4081 ? _1345 : _4132;
    assign _4136 = _3823 ? _1345 : _4134;
    assign _82 = _4136;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4098 <= _1345;
        else
            _4098 <= _82;
    end
    assign _4137 = { _816,
                     _819,
                     _829,
                     _836,
                     gnd,
                     _4098 };
    assign _4139 = { _4137,
                     _4138 };
    assign _83 = _4139;
    assign _7815 = _83[7:0];
    assign _7814 = _4145[23:16];
    assign _7813 = _4145[15:8];
    assign _4144 = 24'b000000000000000000000000;
    assign _4156 = _86[31:8];
    assign _4152 = _1620[3:0];
    assign _4154 = _4152 == _2469;
    assign _4150 = _1534 == _1345;
    assign _4148 = _1526 & _1531;
    assign _4151 = _4148 & _4150;
    assign _4155 = _4151 & _4154;
    assign _4157 = _4155 ? _4156 : _4145;
    assign _4158 = _4147 ? _4157 : _4145;
    assign _4159 = _4142 ? _4158 : _4145;
    assign _84 = _4159;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4145 <= _4144;
        else
            _4145 <= _84;
    end
    assign _7812 = _4145[7:0];
    assign _4160 = 32'b00000000000000000000000000000001;
    assign _4161 = ts_reg + _4160;
    assign _85 = _4161;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            ts_reg <= _1539;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7811 = _86[7:0];
    assign _87 = _1492;
    assign _7810 = { _2870,
                     _87 };
    assign _4234 = _4230 ? _4222 : _4233;
    assign _4236 = _3943 ? _1345 : _4234;
    assign _88 = _4236;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4233 <= _1345;
        else
            _4233 <= _88;
    end
    assign _89 = _4233;
    assign _4229 = ~ _4228;
    assign _4219 = _4167 ? _3719 : _3725;
    assign _4216 = _4191 ? _3731 : _3737;
    assign _4220 = _4183 ? _4219 : _4216;
    assign _4212 = _4200 ? _3743 : _3749;
    assign _4213 = _4205 ? _4212 : _3755;
    assign _4221 = _4196 ? _4220 : _4213;
    assign _4204 = _4203 & _3774;
    assign _4197 = _2028 | _1598;
    assign _4198 = _4197 | _4175;
    assign _4199 = _4198 | _1652;
    assign _4200 = f_sweeping & _4199;
    assign _4205 = _4200 | _4204;
    assign _4206 = _4205 | _1668;
    assign _4192 = f_image_valid & _2647;
    assign _4193 = ~ _4192;
    assign _4194 = _2632 & _4193;
    assign _4189 = _4186[1:1];
    assign _4190 = _4189 & _2552;
    assign _4244 = _1620[5:5];
    assign _4246 = _4244 == _1337;
    assign _4248 = _4246 ? _1563 : _2870;
    assign _4241 = _1620[5:5];
    assign _4243 = _4241 == _3996;
    assign _4250 = _4243 ? _1564 : _4248;
    assign _4251 = _4239 ? _4250 : _2870;
    assign _90 = _4251;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4186 <= _2870;
        else
            _4186 <= _90;
    end
    assign _4187 = _4186[0:0];
    assign _4188 = _4187 & _2526;
    assign _4191 = _4188 | _4190;
    assign _4195 = _4191 | _4194;
    assign _91 = _1488;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1556 <= _1337;
        else
            _1556 <= _91;
    end
    assign _4180 = _1488 | _1556;
    assign _4179 = _1598 & _1600;
    assign _4181 = _4179 & _4180;
    assign _4177 = ~ _1600;
    assign _4174 = _1534 == _3725;
    assign _4169 = _1518 == _1345;
    assign _4170 = _4142 & _4169;
    assign _4171 = _4170 & _1526;
    assign _4172 = _4171 & _1531;
    assign _4175 = _4172 & _4174;
    assign _1622 = 2'b11;
    assign _1621 = _1620[1:0];
    assign _1623 = _1621 == _1622;
    assign _4254 = _1623 ? _3996 : _1337;
    assign _1536 = _1534 == _3725;
    assign _1537 = _1533 & _1536;
    assign _4255 = _1537 ? _4254 : _1337;
    assign _92 = _4255;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1598 <= _1337;
        else
            _1598 <= _92;
    end
    assign _4176 = _1598 | _4175;
    assign _4178 = _4176 & _4177;
    assign _4182 = _4178 | _4181;
    assign _4166 = ~ _1600;
    assign _4165 = _2028 | _4164;
    assign _4167 = _4165 & _4166;
    assign _4183 = _4167 | _4182;
    assign _4196 = _4183 | _4195;
    assign _4207 = _4196 | _4206;
    assign _4222 = _4207 ? _4221 : _1345;
    assign _4224 = _4222 == _1345;
    assign _4225 = ~ _4224;
    assign _4230 = _4225 & _4229;
    assign _4262 = _4230 ? _3996 : _4228;
    assign _4258 = _1550[3:3];
    assign _4257 = _3918 == _2509;
    assign _4259 = _4257 ? _4258 : _1337;
    assign _4260 = _3916 ? _4259 : _1337;
    assign _93 = _4260;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3943 <= _1337;
        else
            _3943 <= _93;
    end
    assign _4264 = _3943 ? _1337 : _4262;
    assign _94 = _4264;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4228 <= _1337;
        else
            _4228 <= _94;
    end
    assign _95 = _4228;
    assign _96 = f_tx_empty;
    assign _97 = _1493;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1496 <= _1572;
        else
            _1496 <= _97;
    end
    assign _1493 = { _1492,
                     f_winner };
    assign _3925 = _1493 == _1496;
    assign _3926 = ~ _3925;
    assign _4265 = ~ _1488;
    assign _4266 = _1485 & _4265;
    assign _98 = _4266;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1488 <= _1337;
        else
            _1488 <= _98;
    end
    assign _1484 = _1483[2:2];
    assign _1485 = _1480 & _1484;
    assign _3924 = _1485 & _1488;
    assign _3927 = _3924 & _3926;
    assign _4268 = _3927 ? _3996 : _2933;
    assign _4270 = _2648 ? _1337 : _4268;
    assign _99 = _4270;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2933 <= _1337;
        else
            _2933 <= _99;
    end
    assign _100 = _2933;
    assign _3895 = _244 & _3217;
    assign _4275 = _3895 ? _3996 : _4273;
    assign _4277 = _2648 ? _1337 : _4275;
    assign _101 = _4277;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4273 <= _1337;
        else
            _4273 <= _101;
    end
    assign _102 = _4273;
    assign _4278 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4278;
    assign _103 = f_pkt_drop1;
    assign _4280 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4280;
    assign _104 = f_pkt_drop0;
    assign _4287 = _104 | _103;
    assign _4285 = _287 & _3776;
    assign _3879 = ~ _3878;
    assign _3872 = f_eng_wait & f_eng_push;
    assign _3880 = _3872 & _3879;
    assign _3817 = ~ _3816;
    assign _3813 = _3809 & _3812;
    assign _3818 = _3813 & _3817;
    assign _4282 = _3818 | _3880;
    assign _105 = _4282;
    assign _4283 = f_rx_push & _776;
    assign _4284 = _4283 | _105;
    assign _4286 = _4284 | _4285;
    assign _4288 = _4286 | _4287;
    assign _4290 = _4288 ? _3996 : _2930;
    assign _4292 = _2648 ? _1337 : _4290;
    assign _106 = _4292;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2930 <= _1337;
        else
            _2930 <= _106;
    end
    assign _107 = _2930;
    assign _7808 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4294 = _3918 == _2489;
    assign _4295 = _4294 ? _1550 : _2753;
    assign _4296 = _3916 ? _4295 : _2753;
    assign _108 = _4296;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2753 <= _1572;
        else
            _2753 <= _108;
    end
    assign _7807 = { _2870,
                     _2644 };
    assign _7805 = { _2870,
                     _2639 };
    assign _109 = f_in_fetch;
    assign _110 = _3776;
    assign _111 = _2962;
    assign _7802 = ~ _111;
    assign _112 = _3017;
    assign _7801 = ~ _112;
    assign _2894 = _499[60:60];
    assign _2895 = f_in_eval & _2894;
    assign _113 = _2895;
    assign _4306 = _2679[61:61];
    assign _4305 = _499[61:61];
    assign _4307 = _2015 ? _4306 : _4305;
    assign _4308 = f_entry_now & _4307;
    assign _4310 = _4308 ? _3996 : _2968;
    assign _4299 = _1550[2:2];
    assign _4298 = _3918 == _2509;
    assign _4300 = _4298 ? _4299 : _1337;
    assign _4301 = _3916 ? _4300 : _1337;
    assign _114 = _4301;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4304 <= _1337;
        else
            _4304 <= _114;
    end
    assign _4312 = _4304 ? _1337 : _4310;
    assign _4314 = _2648 ? _1337 : _4312;
    assign _115 = _4314;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2968 <= _1337;
        else
            _2968 <= _115;
    end
    assign _4331 = _117 + _2504;
    assign _4329 = _117 - _2504;
    assign _4332 = _3219 ? _4331 : _4329;
    assign _3703 = ~ _2962;
    assign _4320 = _1620[2:0];
    assign _4322 = _4320 == _3743;
    assign _4318 = _1534 == _3731;
    assign _4319 = _4316 & _4318;
    assign _4323 = _4319 & _4322;
    assign _4326 = _4323 ? _3996 : _1337;
    assign _116 = _4326;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3702 <= _1337;
        else
            _3702 <= _116;
    end
    assign _3704 = _3702 & _3703;
    assign _3217 = _117 == _2469;
    assign _3218 = ~ _3217;
    assign _3219 = _244 & _3218;
    assign _4327 = _3219 ^ _3704;
    assign _4333 = _4327 ? _4332 : _117;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4336 <= _2509;
        else
            _4336 <= _4333;
    end
    assign _117 = _4336;
    assign _2962 = _117 == _2509;
    assign _2963 = ~ _2962;
    assign _4340 = _1550[4:0];
    assign _4337 = _1620[3:0];
    assign _4339 = _4337 == _2444;
    assign _4341 = _4339 ? _4340 : _2955;
    assign _4342 = _4007 ? _4341 : _2955;
    assign _118 = _4342;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2955 <= _3025;
        else
            _2955 <= _118;
    end
    assign _2956 = { gnd,
                     _2955 };
    assign _2957 = _2956 < _288;
    assign _2958 = ~ _2957;
    assign _2952 = _2943[5:5];
    assign _2959 = _2952 & _2958;
    assign _4347 = _1550[4:0];
    assign _4346 = _1550[7:7];
    assign _4348 = { _4346,
                     _4347 };
    assign _4343 = _1620[3:0];
    assign _4345 = _4343 == _2449;
    assign _4349 = _4345 ? _4348 : _2943;
    assign _4350 = _4007 ? _4349 : _2943;
    assign _119 = _4350;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2943 <= _7854;
        else
            _2943 <= _119;
    end
    assign _2944 = _2943[4:0];
    assign _2946 = _2944 == _3025;
    assign _2948 = _2946 ? _3031 : _2944;
    assign _2949 = { gnd,
                     _2948 };
    assign _2950 = f_rx_rc < _2949;
    assign _2951 = ~ _2950;
    assign _2960 = _2951 | _2959;
    assign _2964 = _2960 | _2963;
    assign _2965 = _2964 | _2899;
    assign _2969 = _2965 | _2968;
    assign _120 = _2969;
    assign _4355 = f_policy == _1622;
    assign _4357 = _4355 ? _3996 : _2899;
    assign _4353 = f_policy == _2870;
    assign _4359 = _4353 ? _3996 : _4357;
    assign _4360 = f_viol_now ? _4359 : _2899;
    assign _4361 = _1480 ? _2899 : _4360;
    assign _4351 = _385 == _1564;
    assign _4362 = _4351 ? _4361 : _2899;
    assign _4364 = _2648 ? _1337 : _4362;
    assign _121 = _4364;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2899 <= _1337;
        else
            _2899 <= _121;
    end
    assign _122 = _2899;
    assign _7734 = f_entry_now ? _1564 : _385;
    assign _7730 = _7406 ? _1563 : _385;
    assign _7721 = f_policy == _1622;
    assign _7723 = _7721 ? _2870 : _385;
    assign _7720 = f_policy == _1564;
    assign _7725 = _7720 ? _1563 : _7723;
    assign _7719 = f_policy == _2870;
    assign _7727 = _7719 ? _2870 : _7725;
    assign _7728 = f_viol_now ? _7727 : _385;
    assign _1475 = f_chgmask3 & f_multi_eff;
    assign _1477 = _1475 == _1572;
    assign _1468 = _1423 == _1334;
    assign _1463 = 16'b0000000000000000;
    assign _1464 = _1423 == _1463;
    assign _1465 = _1464 & _1445;
    assign _1462 = _1385 == _1419;
    assign _1466 = _1462 | _1465;
    assign _1469 = _1384 ? _1468 : _1466;
    assign _1459 = _871[3:0];
    assign _1461 = _1459 == _2509;
    assign _1470 = _1461 | _1469;
    assign _1457 = _1423 == _1334;
    assign _1453 = _1423 == _1463;
    assign _1454 = _1453 & _1445;
    assign _1451 = _1385 == _1419;
    assign _1455 = _1451 | _1454;
    assign _1458 = _1384 ? _1457 : _1455;
    assign _1449 = _1403 == _1334;
    assign _1444 = { _1352,
                     f_adjage3 };
    assign _1445 = _1382 < _1444;
    assign _1442 = _1403 == _1463;
    assign _1446 = _1442 & _1445;
    assign _1440 = _1385 == _1400;
    assign _1447 = _1440 | _1446;
    assign _1450 = _1384 ? _1449 : _1447;
    assign _1439 = _913[104:103];
    always @* begin
        case (_1439)
        0:
            _1471 = vdd;
        1:
            _1471 = _1450;
        2:
            _1471 = _1458;
        default:
            _1471 = _1470;
        endcase
    end
    assign _1438 = ~ _844;
    assign _1472 = _1438 | _1471;
    assign _1423 = _913[57:42];
    assign _1425 = _1423 == _1334;
    assign _1418 = 17'b00000000000000000;
    assign _1413 = _1281[73:58];
    assign _1411 = _351[73:58];
    assign _1410 = _390[73:58];
    assign _1408 = f_beat_r == _3737;
    assign _1409 = f_in_fetch & _1408;
    assign _1412 = _1409 ? _1411 : _1410;
    assign _1414 = _460 ? _1413 : _1412;
    assign _1415 = { gnd,
                     _1414 };
    assign _1416 = _1415 + _1396;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1419 <= _1418;
        else
            _1419 <= _1416;
    end
    assign _1420 = _1419 < _1385;
    assign _1421 = ~ _1420;
    assign _1403 = _913[41:26];
    assign _1405 = _1403 == _1463;
    assign _1395 = 14'b00000000000000;
    assign _1396 = { _1395,
                     _1321 };
    assign _1392 = _1281[57:42];
    assign _1390 = _351[57:42];
    assign _1389 = _390[57:42];
    assign _1387 = f_beat_r == _3737;
    assign _1388 = f_in_fetch & _1387;
    assign _1391 = _1388 ? _1390 : _1389;
    assign _1393 = _460 ? _1392 : _1391;
    assign _1394 = { gnd,
                     _1393 };
    assign _1397 = _1394 + _1396;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1400 <= _1418;
        else
            _1400 <= _1397;
    end
    assign _1385 = { gnd,
                     _1382 };
    assign _1401 = _1385 < _1400;
    assign _1402 = ~ _1401;
    assign _1406 = _1402 | _1405;
    assign _1422 = _1406 & _1421;
    assign _1327 = _913[25:24];
    always @* begin
        case (_1327)
        0:
            _1382 = f_clk0;
        1:
            _1382 = _444;
        2:
            _1382 = _447;
        default:
            _1382 = _447;
        endcase
    end
    assign _1384 = _1382 == _1334;
    assign _1426 = _1384 ? _1425 : _1422;
    assign _1376 = f_changed_all & f_chgmask3;
    assign _1378 = _1376 == _1572;
    assign _1379 = ~ _1378;
    assign _1375 = f_chgmask3 == _1572;
    assign _1380 = _1375 | _1379;
    assign _1369 = _913[7:0];
    assign _1367 = _913[15:8];
    assign _1368 = _408 ^ _1367;
    assign _1370 = _1368 & _1369;
    assign _1372 = _1370 == _1572;
    assign _1373 = f_valid3 & _1372;
    assign _1381 = _1373 & _1380;
    assign _1427 = _1381 & _1426;
    assign _1437 = _1427 & _1436;
    assign _1473 = _1437 & _1472;
    assign _1474 = f_in_eval & _1473;
    assign _1478 = _1474 & _1477;
    assign f_fire3 = _1478 & _928;
    assign _893 = f_chgmask0 & f_multi_eff;
    assign _895 = _893 == _1572;
    assign _881 = _745 == _1334;
    assign _877 = _745 == _1463;
    assign _878 = _877 & _855;
    assign _875 = _452 == _741;
    assign _879 = _875 | _878;
    assign _882 = _450 ? _881 : _879;
    assign _872 = _871[3:0];
    assign _874 = _872 == _2509;
    assign _883 = _874 | _882;
    assign _867 = _745 == _1334;
    assign _863 = _745 == _1463;
    assign _864 = _863 & _855;
    assign _861 = _452 == _741;
    assign _865 = _861 | _864;
    assign _868 = _450 ? _867 : _865;
    assign _859 = _725 == _1334;
    assign _854 = { _1352,
                    f_adjage0 };
    assign _855 = _448 < _854;
    assign _849 = _725 == _1463;
    assign _856 = _849 & _855;
    assign _847 = _452 == _722;
    assign _857 = _847 | _856;
    assign _860 = _450 ? _859 : _857;
    assign _846 = _401[104:103];
    always @* begin
        case (_846)
        0:
            _884 = vdd;
        1:
            _884 = _860;
        2:
            _884 = _868;
        default:
            _884 = _883;
        endcase
    end
    assign _845 = ~ _844;
    assign _885 = _845 | _884;
    assign _745 = _401[57:42];
    assign _747 = _745 == _1334;
    assign _735 = f_shadow0[121:106];
    assign _733 = _351[121:106];
    assign _732 = _399[121:106];
    assign _730 = f_beat_r == _3719;
    assign _731 = f_in_fetch & _730;
    assign _734 = _731 ? _733 : _732;
    assign _736 = _460 ? _735 : _734;
    assign _737 = { gnd,
                    _736 };
    assign _738 = _737 + _718;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _741 <= _1418;
        else
            _741 <= _738;
    end
    assign _742 = _741 < _452;
    assign _743 = ~ _742;
    assign _725 = _401[41:26];
    assign _727 = _725 == _1463;
    assign _718 = { _1395,
                    _717 };
    assign _470 = f_shadow0[105:90];
    assign _465 = _351[105:90];
    assign _464 = _399[105:90];
    assign _462 = f_beat_r == _3719;
    assign _463 = f_in_fetch & _462;
    assign _466 = _463 ? _465 : _464;
    assign _471 = _460 ? _470 : _466;
    assign _472 = { gnd,
                    _471 };
    assign _719 = _472 + _718;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _722 <= _1418;
        else
            _722 <= _719;
    end
    assign _452 = { gnd,
                    _448 };
    assign _723 = _452 < _722;
    assign _724 = ~ _723;
    assign _728 = _724 | _727;
    assign _744 = _728 & _743;
    assign _438 = _401[25:24];
    always @* begin
        case (_438)
        0:
            _448 = f_clk0;
        1:
            _448 = _444;
        2:
            _448 = _447;
        default:
            _448 = _447;
        endcase
    end
    assign _450 = _448 == _1334;
    assign _748 = _450 ? _747 : _744;
    assign _432 = f_changed_all & f_chgmask0;
    assign _434 = _432 == _1572;
    assign _435 = ~ _434;
    assign _418 = f_chgmask0 == _1572;
    assign _436 = _418 | _435;
    assign _411 = _401[7:0];
    assign _409 = _401[15:8];
    assign _410 = _408 ^ _409;
    assign _412 = _410 & _411;
    assign _414 = _412 == _1572;
    assign _7464 = f_beat_r == _3737;
    assign _7465 = _7464 ? _351 : _390;
    assign _7456 = f_beat_r + _3719;
    assign _7458 = _2015 ? _1345 : _7456;
    assign _7452 = _7406 ? _1345 : f_beat_r;
    assign _7447 = f_policy == _1564;
    assign _7449 = _7447 ? _1345 : f_beat_r;
    assign _2917 = f_changed_all & f_watch;
    assign _2919 = _2917 == _1572;
    assign _2920 = ~ _2919;
    assign _2915 = ~ _1480;
    assign _2916 = f_in_eval & _2915;
    assign f_unexp_now = _2916 & _2920;
    assign _4368 = ~ f_amb_now;
    assign _4369 = _2914 & _4368;
    assign _4371 = _4369 ? _3996 : _4367;
    assign _4372 = _1480 ? _4367 : _4371;
    assign _4367 = f_act_en ? _1337 : _2912;
    assign _4365 = _385 == _1564;
    assign _4373 = _4365 ? _4372 : _4367;
    assign _123 = _4373;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2912 <= _1337;
        else
            _2912 <= _123;
    end
    assign _2913 = ~ _2912;
    assign _7441 = { _1352,
                     _5391 };
    assign _7437 = 16'b0000000000000001;
    assign _7438 = f_clk0 + _7437;
    assign _7434 = f_clk0 == _1334;
    assign _7435 = ~ _7434;
    assign _7436 = f_tick & _7435;
    assign _7439 = _7436 ? _7438 : f_clk0;
    assign _7431 = f_a_rst[0:0];
    assign _2660 = f_pf_got == _3731;
    assign _2661 = _2660 & f_pf_infl;
    assign _2658 = f_pf_got[2:2];
    assign _2662 = _2658 | _2661;
    assign _2014 = f_pf_loc == _1492;
    assign _4422 = _4421 ? _4417 : f_pf_loc;
    assign _124 = _4422;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pf_loc <= _7854;
        else
            f_pf_loc <= _124;
    end
    assign _4414 = _4396 ? _4375 : _4379;
    assign _4413 = _4399 ? _4384 : _4389;
    assign _4415 = _4410 ? _4414 : _4413;
    assign _4411 = _4399 | _4401;
    assign _4410 = _4396 | _4397;
    assign _4412 = _4410 | _4411;
    assign _4416 = _4412 ? _4415 : _4389;
    assign _4407 = _4378 ? _4375 : _4379;
    assign _4406 = _4387 ? _4384 : _4389;
    assign _4408 = _4403 ? _4407 : _4406;
    assign _4404 = _4387 | _4392;
    assign _4403 = _4378 | _4382;
    assign _4405 = _4403 | _4404;
    assign _4409 = _4405 ? _4408 : _4389;
    assign _1431 = _913[62:62];
    assign _1430 = _1428 == _2509;
    assign _1432 = _1430 & _1431;
    assign _1433 = _1432 & f_tx_last;
    assign _1434 = ~ _1433;
    assign _1428 = _913[61:58];
    always @* begin
        case (_1428)
        0:
            _1435 = _1434;
        1:
            _1435 = _764;
        2:
            _1435 = _768;
        3:
            _1435 = _772;
        4:
            _1435 = f_tx_empty;
        5:
            _1435 = _776;
        6:
            _1435 = f_flag6;
        7:
            _1435 = _797;
        8:
            _1435 = _802;
        9:
            _1435 = _805;
        10:
            _1435 = _808;
        11:
            _1435 = _811;
        12:
            _1435 = _816;
        13:
            _1435 = _819;
        14:
            _1435 = _833;
        default:
            _1435 = _836;
        endcase
    end
    assign _1436 = _1435 ^ _1431;
    assign _4401 = _4392 & _1436;
    assign _4399 = _4387 & _1215;
    assign _4397 = _4382 & _1049;
    assign _753 = _401[62:62];
    assign _752 = _750 == _2509;
    assign _754 = _752 & _753;
    assign _758 = _754 & f_tx_last;
    assign _759 = ~ _758;
    assign _750 = _401[61:58];
    always @* begin
        case (_750)
        0:
            _837 = _759;
        1:
            _837 = _764;
        2:
            _837 = _768;
        3:
            _837 = _772;
        4:
            _837 = f_tx_empty;
        5:
            _837 = _776;
        6:
            _837 = f_flag6;
        7:
            _837 = _797;
        8:
            _837 = _802;
        9:
            _837 = _805;
        10:
            _837 = _808;
        11:
            _837 = _811;
        12:
            _837 = _816;
        13:
            _837 = _819;
        14:
            _837 = _833;
        default:
            _837 = _836;
        endcase
    end
    assign _838 = _837 ^ _753;
    assign _4396 = _4378 & _838;
    assign _4398 = _4396 | _4397;
    assign _4400 = _4398 | _4399;
    assign _4402 = _4400 | _4401;
    assign _4417 = _4402 ? _4416 : _4409;
    assign _4418 = _4417 == f_pf_loc;
    assign _4419 = ~ _4418;
    assign _4395 = ~ f_pf_on;
    assign _4420 = _4395 | _4419;
    assign _4390 = _4389 == _1492;
    assign _4391 = ~ _4390;
    assign _4392 = f_valid3 & _4391;
    assign _4385 = _4384 == _1492;
    assign _4386 = ~ _4385;
    assign _4387 = f_valid2 & _4386;
    assign _4380 = _4379 == _1492;
    assign _4381 = ~ _4380;
    assign _4382 = f_valid1 & _4381;
    assign _4389 = _913[110:105];
    assign _4384 = _907[110:105];
    assign _4379 = _901[110:105];
    assign _1257 = f_chgmask2 & f_multi_eff;
    assign _1259 = _1257 == _1572;
    assign _1250 = _1202 == _1334;
    assign _1246 = _1202 == _1463;
    assign _1247 = _1246 & _1227;
    assign _1244 = _1115 == _1198;
    assign _1248 = _1244 | _1247;
    assign _1251 = _1114 ? _1250 : _1248;
    assign _1241 = _871[3:0];
    assign _1243 = _1241 == _2509;
    assign _1252 = _1243 | _1251;
    assign _1239 = _1202 == _1334;
    assign _1235 = _1202 == _1463;
    assign _1236 = _1235 & _1227;
    assign _1233 = _1115 == _1198;
    assign _1237 = _1233 | _1236;
    assign _1240 = _1114 ? _1239 : _1237;
    assign _1231 = _1182 == _1334;
    assign _1226 = { _1352,
                     f_adjage2 };
    assign _1227 = _1112 < _1226;
    assign _1221 = _1182 == _1463;
    assign _1228 = _1221 & _1227;
    assign _1219 = _1115 == _1179;
    assign _1229 = _1219 | _1228;
    assign _1232 = _1114 ? _1231 : _1229;
    assign _1218 = _907[104:103];
    always @* begin
        case (_1218)
        0:
            _1253 = vdd;
        1:
            _1253 = _1232;
        2:
            _1253 = _1240;
        default:
            _1253 = _1252;
        endcase
    end
    assign _1217 = ~ _844;
    assign _1254 = _1217 | _1253;
    assign _1210 = _907[62:62];
    assign _1209 = _1207 == _2509;
    assign _1211 = _1209 & _1210;
    assign _1212 = _1211 & f_tx_last;
    assign _1213 = ~ _1212;
    assign _1207 = _907[61:58];
    always @* begin
        case (_1207)
        0:
            _1214 = _1213;
        1:
            _1214 = _764;
        2:
            _1214 = _768;
        3:
            _1214 = _772;
        4:
            _1214 = f_tx_empty;
        5:
            _1214 = _776;
        6:
            _1214 = f_flag6;
        7:
            _1214 = _797;
        8:
            _1214 = _802;
        9:
            _1214 = _805;
        10:
            _1214 = _808;
        11:
            _1214 = _811;
        12:
            _1214 = _816;
        13:
            _1214 = _819;
        14:
            _1214 = _833;
        default:
            _1214 = _836;
        endcase
    end
    assign _1215 = _1214 ^ _1210;
    assign _1202 = _907[57:42];
    assign _1204 = _1202 == _1334;
    assign _1192 = f_shadow2[89:74];
    assign _1190 = _351[89:74];
    assign _1189 = _393[89:74];
    assign _1187 = f_beat_r == _3731;
    assign _1188 = f_in_fetch & _1187;
    assign _1191 = _1188 ? _1190 : _1189;
    assign _1193 = _460 ? _1192 : _1191;
    assign _1194 = { gnd,
                     _1193 };
    assign _1195 = _1194 + _1175;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1198 <= _1418;
        else
            _1198 <= _1195;
    end
    assign _1199 = _1198 < _1115;
    assign _1200 = ~ _1199;
    assign _1182 = _907[41:26];
    assign _1184 = _1182 == _1463;
    assign _1175 = { _1395,
                     _1174 };
    assign _1125 = f_shadow2[73:58];
    assign _1120 = _351[73:58];
    assign _1119 = _393[73:58];
    assign _1117 = f_beat_r == _3731;
    assign _1118 = f_in_fetch & _1117;
    assign _1121 = _1118 ? _1120 : _1119;
    assign _1126 = _460 ? _1125 : _1121;
    assign _1127 = { gnd,
                     _1126 };
    assign _1176 = _1127 + _1175;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1179 <= _1418;
        else
            _1179 <= _1176;
    end
    assign _1115 = { gnd,
                     _1112 };
    assign _1180 = _1115 < _1179;
    assign _1181 = ~ _1180;
    assign _1185 = _1181 | _1184;
    assign _1201 = _1185 & _1200;
    assign _1111 = _907[25:24];
    always @* begin
        case (_1111)
        0:
            _1112 = f_clk0;
        1:
            _1112 = _444;
        2:
            _1112 = _447;
        default:
            _1112 = _447;
        endcase
    end
    assign _1114 = _1112 == _1334;
    assign _1205 = _1114 ? _1204 : _1201;
    assign _1105 = f_changed_all & f_chgmask2;
    assign _1107 = _1105 == _1572;
    assign _1108 = ~ _1107;
    assign _1104 = f_chgmask2 == _1572;
    assign _1109 = _1104 | _1108;
    assign _1098 = _907[7:0];
    assign _1096 = _907[15:8];
    assign _1097 = _408 ^ _1096;
    assign _1099 = _1097 & _1098;
    assign _1101 = _1099 == _1572;
    assign _1102 = f_valid2 & _1101;
    assign _1110 = _1102 & _1109;
    assign _1206 = _1110 & _1205;
    assign _1216 = _1206 & _1215;
    assign _1255 = _1216 & _1254;
    assign _1256 = f_in_eval & _1255;
    assign _1260 = _1256 & _1259;
    assign f_fire2 = _1260 & _928;
    assign _1264 = f_fire2 ? _1564 : _1622;
    assign _927 = f_policy == _1563;
    assign f_valid3 = _913[111:111];
    assign _917 = f_valid3 ? f_chgmask3 : _1572;
    assign f_valid2 = _907[111:111];
    assign _911 = f_valid2 ? f_chgmask2 : _1572;
    assign _905 = f_valid1 ? f_chgmask1 : _1572;
    assign _899 = f_valid0 ? f_chgmask0 : _1572;
    assign _900 = f_watch | _899;
    assign _906 = _900 | _905;
    assign _912 = _906 | _911;
    assign f_relevant = _912 | _917;
    assign _919 = f_multi_eff & f_relevant;
    assign _921 = _919 == _1572;
    assign _922 = ~ _921;
    assign f_amb_now = f_in_eval & _922;
    assign _924 = ~ f_amb_now;
    assign _928 = _924 | _927;
    assign _891 = f_changed & f_chg_now;
    assign _4427 = f_changed & f_chg_now;
    assign _4428 = _890 | _4427;
    assign _4424 = _385 == _1564;
    assign _4426 = _4424 ? _1572 : _890;
    assign _4423 = _385 == _1563;
    assign _4429 = _4423 ? _4428 : _4426;
    assign _4431 = _2648 ? _1572 : _4429;
    assign _125 = _4431;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _890 <= _1572;
        else
            _890 <= _125;
    end
    assign f_multi_eff = _890 | _891;
    assign _1091 = f_chgmask1 & f_multi_eff;
    assign _1093 = _1091 == _1572;
    assign _1084 = _1036 == _1334;
    assign _1080 = _1036 == _1463;
    assign _1081 = _1080 & _1061;
    assign _1078 = _949 == _1032;
    assign _1082 = _1078 | _1081;
    assign _1085 = _948 ? _1084 : _1082;
    assign _869 = 16'b1010110011100001;
    assign _4436 = _871[10:10];
    assign _4435 = _871[12:12];
    assign _4437 = _4435 ^ _4436;
    assign _4434 = _871[13:13];
    assign _4438 = _4434 ^ _4437;
    assign _4433 = _871[15:15];
    assign _4439 = _4433 ^ _4438;
    assign _4432 = _871[14:0];
    assign _4440 = { _4432,
                     _4439 };
    assign _126 = _4440;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _871 <= _869;
        else
            _871 <= _126;
    end
    assign _1075 = _871[3:0];
    assign _1077 = _1075 == _2509;
    assign _1086 = _1077 | _1085;
    assign _1073 = _1036 == _1334;
    assign _1069 = _1036 == _1463;
    assign _1070 = _1069 & _1061;
    assign _1067 = _949 == _1032;
    assign _1071 = _1067 | _1070;
    assign _1074 = _948 ? _1073 : _1071;
    assign _1065 = _1016 == _1334;
    assign _1060 = { _1352,
                     f_adjage1 };
    assign _1061 = _946 < _1060;
    assign _1055 = _1016 == _1463;
    assign _1062 = _1055 & _1061;
    assign _1053 = _949 == _1013;
    assign _1063 = _1053 | _1062;
    assign _1066 = _948 ? _1065 : _1063;
    assign _1052 = _901[104:103];
    always @* begin
        case (_1052)
        0:
            _1087 = vdd;
        1:
            _1087 = _1066;
        2:
            _1087 = _1074;
        default:
            _1087 = _1086;
        endcase
    end
    assign _4441 = _1483[1:0];
    assign _4442 = _2648 ? _4441 : _842;
    assign _127 = _4442;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _842 <= _2870;
        else
            _842 <= _127;
    end
    assign _844 = _842 == _1564;
    assign _1051 = ~ _844;
    assign _1088 = _1051 | _1087;
    assign _4446 = _4129 ? _3996 : _4444;
    assign _4444 = _4095 ? _3996 : _836;
    assign _4447 = _1878 ? _4446 : _4444;
    assign _4449 = _4081 ? _1337 : _4447;
    assign _4451 = _3823 ? _1337 : _4449;
    assign _128 = _4451;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _836 <= _1337;
        else
            _836 <= _128;
    end
    assign _4955 = _4470[7:0];
    assign _4956 = _4955 == _4754;
    assign _4921 = _4470[7:0];
    assign _4922 = _4921 + _4754;
    assign _4923 = { _1572,
                     _4922 };
    assign _4917 = 16'b1010000000000001;
    assign _4915 = _4909[15:1];
    assign _4916 = { _1337,
                     _4915 };
    assign _4918 = _4916 ^ _4917;
    assign _4912 = _4909[15:1];
    assign _4913 = { _1337,
                     _4912 };
    assign _4905 = _4899[15:1];
    assign _4906 = { _1337,
                     _4905 };
    assign _4908 = _4906 ^ _4917;
    assign _4902 = _4899[15:1];
    assign _4903 = { _1337,
                     _4902 };
    assign _4895 = _4889[15:1];
    assign _4896 = { _1337,
                     _4895 };
    assign _4898 = _4896 ^ _4917;
    assign _4892 = _4889[15:1];
    assign _4893 = { _1337,
                     _4892 };
    assign _4885 = _4879[15:1];
    assign _4886 = { _1337,
                     _4885 };
    assign _4888 = _4886 ^ _4917;
    assign _4882 = _4879[15:1];
    assign _4883 = { _1337,
                     _4882 };
    assign _4875 = _4869[15:1];
    assign _4876 = { _1337,
                     _4875 };
    assign _4878 = _4876 ^ _4917;
    assign _4872 = _4869[15:1];
    assign _4873 = { _1337,
                     _4872 };
    assign _4865 = _4859[15:1];
    assign _4866 = { _1337,
                     _4865 };
    assign _4868 = _4866 ^ _4917;
    assign _4862 = _4859[15:1];
    assign _4863 = { _1337,
                     _4862 };
    assign _4855 = _4849[15:1];
    assign _4856 = { _1337,
                     _4855 };
    assign _4858 = _4856 ^ _4917;
    assign _4852 = _4849[15:1];
    assign _4853 = { _1337,
                     _4852 };
    assign _4845 = _4839[15:1];
    assign _4846 = { _1337,
                     _4845 };
    assign _4848 = _4846 ^ _4917;
    assign _4842 = _4839[15:1];
    assign _4843 = { _1337,
                     _4842 };
    assign _4838 = { _1572,
                     _4754 };
    assign _4839 = _4470 ^ _4838;
    assign _4840 = _4839[0:0];
    assign _4849 = _4840 ? _4848 : _4843;
    assign _4850 = _4849[0:0];
    assign _4859 = _4850 ? _4858 : _4853;
    assign _4860 = _4859[0:0];
    assign _4869 = _4860 ? _4868 : _4863;
    assign _4870 = _4869[0:0];
    assign _4879 = _4870 ? _4878 : _4873;
    assign _4880 = _4879[0:0];
    assign _4889 = _4880 ? _4888 : _4883;
    assign _4890 = _4889[0:0];
    assign _4899 = _4890 ? _4898 : _4893;
    assign _4900 = _4899[0:0];
    assign _4909 = _4900 ? _4908 : _4903;
    assign _4910 = _4909[0:0];
    assign _4919 = _4910 ? _4918 : _4913;
    assign _4833 = 8'b00000111;
    assign _4830 = _4825[6:0];
    assign _4832 = { _4830,
                     _1337 };
    assign _4834 = _4832 ^ _4833;
    assign _4827 = _4825[6:0];
    assign _4829 = { _4827,
                     _1337 };
    assign _4820 = _4815[6:0];
    assign _4822 = { _4820,
                     _1337 };
    assign _4824 = _4822 ^ _4833;
    assign _4817 = _4815[6:0];
    assign _4819 = { _4817,
                     _1337 };
    assign _4810 = _4805[6:0];
    assign _4812 = { _4810,
                     _1337 };
    assign _4814 = _4812 ^ _4833;
    assign _4807 = _4805[6:0];
    assign _4809 = { _4807,
                     _1337 };
    assign _4800 = _4795[6:0];
    assign _4802 = { _4800,
                     _1337 };
    assign _4804 = _4802 ^ _4833;
    assign _4797 = _4795[6:0];
    assign _4799 = { _4797,
                     _1337 };
    assign _4790 = _4785[6:0];
    assign _4792 = { _4790,
                     _1337 };
    assign _4794 = _4792 ^ _4833;
    assign _4787 = _4785[6:0];
    assign _4789 = { _4787,
                     _1337 };
    assign _4780 = _4775[6:0];
    assign _4782 = { _4780,
                     _1337 };
    assign _4784 = _4782 ^ _4833;
    assign _4777 = _4775[6:0];
    assign _4779 = { _4777,
                     _1337 };
    assign _4770 = _4765[6:0];
    assign _4772 = { _4770,
                     _1337 };
    assign _4774 = _4772 ^ _4833;
    assign _4767 = _4765[6:0];
    assign _4769 = { _4767,
                     _1337 };
    assign _4760 = _4755[6:0];
    assign _4762 = { _4760,
                     _1337 };
    assign _4764 = _4762 ^ _4833;
    assign _4757 = _4755[6:0];
    assign _4759 = { _4757,
                     _1337 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4753 <= _1572;
        else
            _4753 <= _4750;
    end
    assign _4473 = _822[2:2];
    assign _4754 = _4473 ? _4753 : f_eng_d;
    assign _4472 = _4470[7:0];
    assign _4755 = _4472 ^ _4754;
    assign _4756 = _4755[7:7];
    assign _4765 = _4756 ? _4764 : _4759;
    assign _4766 = _4765[7:7];
    assign _4775 = _4766 ? _4774 : _4769;
    assign _4776 = _4775[7:7];
    assign _4785 = _4776 ? _4784 : _4779;
    assign _4786 = _4785[7:7];
    assign _4795 = _4786 ? _4794 : _4789;
    assign _4796 = _4795[7:7];
    assign _4805 = _4796 ? _4804 : _4799;
    assign _4806 = _4805[7:7];
    assign _4815 = _4806 ? _4814 : _4809;
    assign _4816 = _4815[7:7];
    assign _4825 = _4816 ? _4824 : _4819;
    assign _4826 = _4825[7:7];
    assign _4835 = _4826 ? _4834 : _4829;
    assign _4836 = { _1572,
                     _4835 };
    assign _4466 = _4452 == _1564;
    assign _4469 = _4466 ? _1334 : _1463;
    assign _4927 = _4452 == _2870;
    assign _4929 = _4927 ? _1463 : _4469;
    assign _4925 = _4461 ? _4924 : _3766;
    assign _4930 = _4455 ? _4929 : _4925;
    assign _129 = _4930;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3766 <= _1463;
        else
            _3766 <= _129;
    end
    assign _4946 = _4461 ? _1337 : _4464;
    assign _4942 = f_w_rx_pin[2:2];
    assign _4940 = f_w_rx_op == _2870;
    assign _4941 = _1480 & _4940;
    assign _4943 = _4941 & _4942;
    assign _4938 = _4937 | _245;
    assign _4944 = _4938 | _4943;
    assign _4948 = _4944 ? _3996 : _4946;
    assign _4950 = _4455 ? _1337 : _4948;
    assign _130 = _4950;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4464 <= _1337;
        else
            _4464 <= _130;
    end
    assign _4470 = _4464 ? _4469 : _3766;
    always @* begin
        case (_4452)
        0:
            _4924 = _4470;
        1:
            _4924 = _4836;
        2:
            _4924 = _4919;
        default:
            _4924 = _4923;
        endcase
    end
    assign _4954 = _4924 == _1463;
    assign _4952 = _4452 == _1622;
    assign _4957 = _4952 ? _4956 : _4954;
    assign _4457 = f_act_en & _3957;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4460 <= _1337;
        else
            _4460 <= _4457;
    end
    assign _4456 = _822[2:2];
    assign _4461 = _4456 ? _4460 : f_eng_push;
    assign _4958 = _4461 ? _4957 : _832;
    assign _4452 = _822[1:0];
    assign _4454 = _4452 == _2870;
    assign _4455 = _2648 | _4454;
    assign _4960 = _4455 ? _1337 : _4958;
    assign _131 = _4960;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _832 <= _1337;
        else
            _832 <= _131;
    end
    assign _4975 = _4967 ^ _4974;
    assign _4983 = _4975 & _4982;
    assign _4985 = _4983 == _1463;
    assign _4962 = ~ _4961;
    assign _4986 = _4962 & _4985;
    assign _4988 = _4986 ? _3996 : _829;
    assign _4989 = _1892 ? _4988 : _829;
    assign _4990 = _4129 ? _829 : _4989;
    assign _4991 = _1878 ? _4990 : _829;
    assign _4993 = _4081 ? _1337 : _4991;
    assign _4995 = _3823 ? _1337 : _4993;
    assign _132 = _4995;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _829 <= _1337;
        else
            _829 <= _132;
    end
    assign _4999 = _1550[2:0];
    assign _4996 = _1620[3:0];
    assign _4998 = _4996 == _2433;
    assign _5000 = _4998 ? _4999 : _822;
    assign _5001 = _4007 ? _5000 : _822;
    assign _133 = _5001;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _822 <= _1345;
        else
            _822 <= _133;
    end
    assign _823 = _822[1:0];
    assign _825 = _823 == _2870;
    assign _826 = ~ _825;
    assign _833 = _826 ? _832 : _829;
    assign _5009 = _324[1:1];
    assign _5010 = ~ _5009;
    assign _5005 = _1620[4:0];
    assign _5007 = _5005 == _3133;
    assign _5002 = _1620[5:5];
    assign _5004 = _5002 == _3996;
    assign _5008 = _5004 & _5007;
    assign _5011 = _5008 & _5010;
    assign _5012 = _5011 ? _1550 : _4981;
    assign _5013 = _4239 ? _5012 : _4981;
    assign _134 = _5013;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4981 <= _1572;
        else
            _4981 <= _134;
    end
    assign _5021 = _324[1:1];
    assign _5022 = ~ _5021;
    assign _5017 = _1620[4:0];
    assign _5019 = _5017 == _3139;
    assign _5014 = _1620[5:5];
    assign _5016 = _5014 == _3996;
    assign _5020 = _5016 & _5019;
    assign _5023 = _5020 & _5022;
    assign _5024 = _5023 ? _1550 : _4978;
    assign _5025 = _4239 ? _5024 : _4978;
    assign _135 = _5025;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4978 <= _1572;
        else
            _4978 <= _135;
    end
    assign _4982 = { _4978,
                     _4981 };
    assign _5033 = _324[1:1];
    assign _5034 = ~ _5033;
    assign _5029 = _1620[4:0];
    assign _5031 = _5029 == _3121;
    assign _5026 = _1620[5:5];
    assign _5028 = _5026 == _3996;
    assign _5032 = _5028 & _5031;
    assign _5035 = _5032 & _5034;
    assign _5036 = _5035 ? _1550 : _4973;
    assign _5037 = _4239 ? _5036 : _4973;
    assign _136 = _5037;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4973 <= _1572;
        else
            _4973 <= _136;
    end
    assign _5045 = _324[1:1];
    assign _5046 = ~ _5045;
    assign _5041 = _1620[4:0];
    assign _5043 = _5041 == _3127;
    assign _5038 = _1620[5:5];
    assign _5040 = _5038 == _3996;
    assign _5044 = _5040 & _5043;
    assign _5047 = _5044 & _5046;
    assign _5048 = _5047 ? _1550 : _4970;
    assign _5049 = _4239 ? _5048 : _4970;
    assign _137 = _5049;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4970 <= _1572;
        else
            _4970 <= _137;
    end
    assign _4974 = { _4970,
                     _4973 };
    assign _5088 = g_crc_0[31:16];
    assign _5089 = _5088 ^ _4974;
    assign _5090 = _5089 & _4982;
    assign _5092 = _5090 == _1463;
    assign _5063 = _4120 == _5062;
    assign _5064 = ~ _5063;
    assign _5066 = _5056 ? _5065 : g_crc_bad;
    assign _5067 = _1892 ? _5066 : g_crc_bad;
    assign _5068 = _4129 ? g_crc_bad : _5067;
    assign _5069 = _1878 ? _5068 : g_crc_bad;
    assign _5071 = _4081 ? _1337 : _5069;
    assign _138 = _5071;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_crc_bad <= _1337;
        else
            g_crc_bad <= _138;
    end
    assign _5065 = g_crc_bad | _5064;
    assign _5082 = ~ _5065;
    assign _5080 = 6'b000001;
    assign _5081 = g_left_0 == _5080;
    assign _5083 = _5081 ? _5082 : _819;
    assign _5084 = _5056 ? _5083 : _819;
    assign _5085 = _1892 ? _5084 : _819;
    assign _5086 = _4129 ? _819 : _5085;
    assign _5087 = _1878 ? _5086 : _819;
    assign _5075 = ~ _3823;
    assign _5073 = ~ _4081;
    assign _5072 = g_rx_push & _4961;
    assign _5074 = _5072 & _5073;
    assign _5076 = _5074 & _5075;
    assign _139 = _5076;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_resid_chk <= _1337;
        else
            g_resid_chk <= _139;
    end
    assign _5093 = g_resid_chk ? _5092 : _5087;
    assign _5095 = _4081 ? _1337 : _5093;
    assign _5097 = _3823 ? _1337 : _5095;
    assign _140 = _5097;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _819 <= _1337;
        else
            _819 <= _140;
    end
    assign _5101 = _4072 ? _3996 : _5099;
    assign _5099 = _4038 ? _3996 : _811;
    assign _5102 = _2272 ? _5101 : _5099;
    assign _5104 = _4024 ? _1337 : _5102;
    assign _5106 = _3781 ? _1337 : _5104;
    assign _141 = _5106;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _811 <= _1337;
        else
            _811 <= _141;
    end
    assign _5121 = _5113 ^ _5120;
    assign _5129 = _5121 & _5128;
    assign _5131 = _5129 == _1463;
    assign _5108 = ~ _5107;
    assign _5132 = _5108 & _5131;
    assign _5134 = _5132 ? _3996 : _808;
    assign _5135 = _2286 ? _5134 : _808;
    assign _5136 = _4072 ? _808 : _5135;
    assign _5137 = _2272 ? _5136 : _808;
    assign _5139 = _4024 ? _1337 : _5137;
    assign _5141 = _3781 ? _1337 : _5139;
    assign _142 = _5141;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _808 <= _1337;
        else
            _808 <= _142;
    end
    assign _5149 = _324[0:0];
    assign _5150 = ~ _5149;
    assign _5145 = _1620[4:0];
    assign _5147 = _5145 == _3133;
    assign _5142 = _1620[5:5];
    assign _5144 = _5142 == _1337;
    assign _5148 = _5144 & _5147;
    assign _5151 = _5148 & _5150;
    assign _5152 = _5151 ? _1550 : _5127;
    assign _5153 = _4239 ? _5152 : _5127;
    assign _143 = _5153;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5127 <= _1572;
        else
            _5127 <= _143;
    end
    assign _5161 = _324[0:0];
    assign _5162 = ~ _5161;
    assign _5157 = _1620[4:0];
    assign _5159 = _5157 == _3139;
    assign _5154 = _1620[5:5];
    assign _5156 = _5154 == _1337;
    assign _5160 = _5156 & _5159;
    assign _5163 = _5160 & _5162;
    assign _5164 = _5163 ? _1550 : _5124;
    assign _5165 = _4239 ? _5164 : _5124;
    assign _144 = _5165;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5124 <= _1572;
        else
            _5124 <= _144;
    end
    assign _5128 = { _5124,
                     _5127 };
    assign _5173 = _324[0:0];
    assign _5174 = ~ _5173;
    assign _5169 = _1620[4:0];
    assign _5171 = _5169 == _3121;
    assign _5166 = _1620[5:5];
    assign _5168 = _5166 == _1337;
    assign _5172 = _5168 & _5171;
    assign _5175 = _5172 & _5174;
    assign _5176 = _5175 ? _1550 : _5119;
    assign _5177 = _4239 ? _5176 : _5119;
    assign _145 = _5177;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5119 <= _1572;
        else
            _5119 <= _145;
    end
    assign _5185 = _324[0:0];
    assign _5186 = ~ _5185;
    assign _5181 = _1620[4:0];
    assign _5183 = _5181 == _3127;
    assign _5178 = _1620[5:5];
    assign _5180 = _5178 == _1337;
    assign _5184 = _5180 & _5183;
    assign _5187 = _5184 & _5186;
    assign _5188 = _5187 ? _1550 : _5116;
    assign _5189 = _4239 ? _5188 : _5116;
    assign _146 = _5189;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5116 <= _1572;
        else
            _5116 <= _146;
    end
    assign _5120 = { _5116,
                     _5119 };
    assign _5228 = g_crc[31:16];
    assign _5229 = _5228 ^ _5120;
    assign _5230 = _5229 & _5128;
    assign _5232 = _5230 == _1463;
    assign _5203 = _4063 == _5202;
    assign _5204 = ~ _5203;
    assign _5206 = _5196 ? _5205 : g_crc_bad_0;
    assign _5207 = _2286 ? _5206 : g_crc_bad_0;
    assign _5208 = _4072 ? g_crc_bad_0 : _5207;
    assign _5209 = _2272 ? _5208 : g_crc_bad_0;
    assign _5211 = _4024 ? _1337 : _5209;
    assign _147 = _5211;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_crc_bad_0 <= _1337;
        else
            g_crc_bad_0 <= _147;
    end
    assign _5205 = g_crc_bad_0 | _5204;
    assign _5222 = ~ _5205;
    assign _5221 = g_left == _5080;
    assign _5223 = _5221 ? _5222 : _805;
    assign _5224 = _5196 ? _5223 : _805;
    assign _5225 = _2286 ? _5224 : _805;
    assign _5226 = _4072 ? _805 : _5225;
    assign _5227 = _2272 ? _5226 : _805;
    assign _5215 = ~ _3781;
    assign _5213 = ~ _4024;
    assign _5212 = g_rx_push_0 & _5107;
    assign _5214 = _5212 & _5213;
    assign _5216 = _5214 & _5215;
    assign _148 = _5216;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_resid_chk_0 <= _1337;
        else
            g_resid_chk_0 <= _148;
    end
    assign _5233 = g_resid_chk_0 ? _5232 : _5227;
    assign _5235 = _4024 ? _1337 : _5233;
    assign _5237 = _3781 ? _1337 : _5235;
    assign _149 = _5237;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _805 <= _1337;
        else
            _805 <= _149;
    end
    assign _5239 = _3918 == _2484;
    assign _5240 = _5239 ? _1550 : _795;
    assign _5241 = _3916 ? _5240 : _795;
    assign _150 = _5241;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _795 <= _1572;
        else
            _795 <= _150;
    end
    assign _796 = _795[6:0];
    assign _792 = f_rx_sr[7:1];
    assign _797 = _792 == _796;
    assign _790 = f_rx_sr[7:7];
    assign _788 = f_rx_sr[6:6];
    assign _786 = f_rx_sr[5:5];
    assign _784 = f_rx_sr[4:4];
    assign _782 = f_rx_sr[3:3];
    assign _780 = f_rx_sr[2:2];
    assign _778 = f_rx_sr[1:1];
    assign _777 = f_rx_sr[0:0];
    assign _779 = _777 ^ _778;
    assign _781 = _779 ^ _780;
    assign _783 = _781 ^ _782;
    assign _785 = _783 ^ _784;
    assign _787 = _785 ^ _786;
    assign _789 = _787 ^ _788;
    assign f_flag6 = _789 ^ _790;
    assign _775 = 6'b100000;
    assign _5280 = f_rx_used + _5080;
    assign _5278 = f_rx_used - _5080;
    assign _5281 = _3000 ? _5280 : _5278;
    assign _5274 = f_rx_rc - _5080;
    assign _5275 = _3019 ? _5274 : f_rx_rc;
    assign _5270 = ~ _245;
    assign _5263 = ~ f_eng_push;
    assign _5264 = _4937 & _5263;
    assign _5252 = _4937 & f_eng_push;
    assign _5251 = _5250 | _4937;
    assign _5253 = _3878 ? _5252 : _5251;
    assign _5246 = ~ _3878;
    assign _5247 = _5246 & _4937;
    assign _5254 = f_eng_wait ? _5253 : _5247;
    assign _5243 = ~ f_eng_push;
    assign _5242 = ~ f_eng_wait;
    assign _5244 = _5242 & _5243;
    assign _5245 = _245 | _5244;
    assign _5256 = _5245 ? _1337 : _5254;
    assign _151 = _5256;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5250 <= _1337;
        else
            _5250 <= _151;
    end
    assign _5265 = _5250 | _5264;
    assign _5262 = f_eng_wait & _3878;
    assign _5266 = _5262 & _5265;
    assign _5259 = ~ f_eng_push;
    assign _5260 = _5259 | _3878;
    assign _4933 = f_w_rx_pin[1:1];
    assign _4931 = ~ f_entry_now;
    assign _4932 = _3856 & _4931;
    assign _4934 = _4932 & _4933;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4937 <= _1337;
        else
            _4937 <= _4934;
    end
    assign _5257 = ~ f_eng_wait;
    assign _5258 = _5257 & _4937;
    assign _5261 = _5258 & _5260;
    assign _5267 = _5261 | _5266;
    assign _152 = _5267;
    assign _5271 = _152 & _5270;
    assign _5269 = ~ _5268;
    assign _5272 = _5269 | _5271;
    assign _5283 = _5272 ? _5282 : _5275;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5286 <= _7854;
        else
            _5286 <= _5283;
    end
    assign f_rx_rc = _5286;
    assign _3017 = f_rx_rc == _7854;
    assign _3018 = ~ _3017;
    assign _5288 = _1534 == _3743;
    assign _4315 = _1521 & _1526;
    assign _4316 = _4315 & _1531;
    assign _5289 = _4316 & _5288;
    assign _5292 = _5289 ? _3996 : _1337;
    assign _154 = _5292;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3015 <= _1337;
        else
            _3015 <= _154;
    end
    assign _3019 = _3015 & _3018;
    assign _2999 = ~ _245;
    assign _2997 = ~ _776;
    assign _5299 = ~ _5298;
    assign _5295 = f_eng_wait | f_eng_push;
    assign _5293 = _3809 | _3812;
    assign _5294 = _3773 | _5293;
    assign _5296 = _5294 | _5295;
    assign _5300 = _5296 & _5299;
    assign f_rx_push = _5300;
    assign _2998 = f_rx_push & _2997;
    assign _3000 = _2998 & _2999;
    assign _5276 = _3000 ^ _3019;
    assign _5282 = _5276 ? _5281 : f_rx_used;
    assign _5301 = _245 ? _5275 : _5282;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5304 <= _7854;
        else
            _5304 <= _5301;
    end
    assign f_rx_used = _5304;
    assign _776 = f_rx_used == _775;
    assign _772 = f_rx_sr[0:0];
    assign _5324 = f_tx_sr[7:1];
    assign _5325 = { vdd,
                     _5324 };
    assign _5320 = f_tx_sr[7:4];
    assign _5321 = { _2433,
                     _5320 };
    assign _5317 = f_tx_sr[7:2];
    assign _5318 = { _1622,
                     _5317 };
    assign _5314 = f_tx_sr[7:1];
    assign _5315 = { vdd,
                     _5314 };
    assign _2725 = f_w_rx_pin[1:0];
    assign _2718 = f_w_rx_op == _2870;
    assign _2726 = _2718 ? _2725 : _2870;
    always @* begin
        case (_2726)
        0:
            _5323 = _5315;
        1:
            _5323 = _5318;
        2:
            _5323 = _5321;
        default:
            _5323 = _1570;
        endcase
    end
    assign _5326 = f_entry_now ? _5325 : _5323;
    assign _5312 = _4750[7:7];
    assign _5311 = _4750[6:6];
    assign _5310 = _4750[5:5];
    assign _5309 = _4750[4:4];
    assign _5308 = _4750[3:3];
    assign _5307 = _4750[2:2];
    assign _5306 = _4750[1:1];
    assign _5305 = _4750[0:0];
    assign _5313 = { _5305,
                     _5306,
                     _5307,
                     _5308,
                     _5309,
                     _5310,
                     _5311,
                     _5312 };
    assign _4750 = f_tx_empty ? _1570 : _4748;
    always @* begin
        case (f_a_tx_op)
        0:
            _5327 = f_tx_sr;
        1:
            _5327 = _4750;
        2:
            _5327 = _5313;
        default:
            _5327 = _5326;
        endcase
    end
    assign _5328 = f_act_en ? _5327 : f_tx_sr;
    assign _157 = _5328;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tx_sr <= _1572;
        else
            f_tx_sr <= _157;
    end
    assign _768 = f_tx_sr[0:0];
    assign _5329 = 8'b00001000;
    assign _5333 = _3918 == _2433;
    assign _5334 = _5333 ? _1550 : _5331;
    assign _5335 = _3916 ? _5334 : _5331;
    assign _158 = _5335;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5331 <= _5329;
        else
            _5331 <= _158;
    end
    assign _5356 = _762 + _2727;
    assign _5340 = _3918 == _2439;
    assign _5341 = _5340 ? _1550 : _5338;
    assign _5342 = _3916 ? _5341 : _5338;
    assign _159 = _5342;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5338 <= _4833;
        else
            _5338 <= _159;
    end
    assign _5354 = _1483[7:7];
    assign _5357 = _5354 ? _5356 : _5338;
    assign _5353 = _762 - _2727;
    assign _5349 = _2679[30:29];
    assign _5348 = _499[30:29];
    assign _5350 = _2015 ? _5349 : _5348;
    assign _5346 = _913[99:98];
    assign _5345 = _907[99:98];
    assign _5344 = _901[99:98];
    assign _5343 = _401[99:98];
    always @* begin
        case (f_winner)
        0:
            _5347 = _5343;
        1:
            _5347 = _5344;
        2:
            _5347 = _5345;
        default:
            _5347 = _5346;
        endcase
    end
    assign _5351 = f_entry_now ? _5350 : _5347;
    always @* begin
        case (_5351)
        0:
            _5358 = _762;
        1:
            _5358 = _5353;
        2:
            _5358 = _5357;
        default:
            _5358 = _5331;
        endcase
    end
    assign _5359 = f_act_en ? _5358 : _762;
    assign _160 = _5359;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _762 <= _1572;
        else
            _762 <= _160;
    end
    assign _764 = _762 == _1572;
    assign f_tx_head_mark = _4747[8:8];
    assign _5366 = ~ f_tx_empty;
    assign _5368 = _5366 & f_tx_head_mark;
    assign _5363 = f_a_tx_op == _1564;
    assign _5361 = f_a_tx_op == _1563;
    assign _5364 = _5361 | _5363;
    assign _5365 = f_act_en & _5364;
    assign _5369 = _5365 ? _5368 : f_tx_last;
    assign _161 = _5369;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tx_last <= _1337;
        else
            f_tx_last <= _161;
    end
    assign _1044 = _901[62:62];
    assign _1043 = _1041 == _2509;
    assign _1045 = _1043 & _1044;
    assign _1046 = _1045 & f_tx_last;
    assign _1047 = ~ _1046;
    assign _1041 = _901[61:58];
    always @* begin
        case (_1041)
        0:
            _1048 = _1047;
        1:
            _1048 = _764;
        2:
            _1048 = _768;
        3:
            _1048 = _772;
        4:
            _1048 = f_tx_empty;
        5:
            _1048 = _776;
        6:
            _1048 = f_flag6;
        7:
            _1048 = _797;
        8:
            _1048 = _802;
        9:
            _1048 = _805;
        10:
            _1048 = _808;
        11:
            _1048 = _811;
        12:
            _1048 = _816;
        13:
            _1048 = _819;
        14:
            _1048 = _833;
        default:
            _1048 = _836;
        endcase
    end
    assign _1049 = _1048 ^ _1044;
    assign _1036 = _901[57:42];
    assign _1038 = _1036 == _1334;
    assign _1026 = f_shadow1[105:90];
    assign _1024 = _351[105:90];
    assign _1023 = _396[105:90];
    assign _1021 = f_beat_r == _3725;
    assign _1022 = f_in_fetch & _1021;
    assign _1025 = _1022 ? _1024 : _1023;
    assign _1027 = _460 ? _1026 : _1025;
    assign _1028 = { gnd,
                     _1027 };
    assign _1029 = _1028 + _1009;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1032 <= _1418;
        else
            _1032 <= _1029;
    end
    assign _1033 = _1032 < _949;
    assign _1034 = ~ _1033;
    assign _1016 = _901[41:26];
    assign _1018 = _1016 == _1463;
    assign _1009 = { _1395,
                     _1008 };
    assign _959 = f_shadow1[89:74];
    assign _954 = _351[89:74];
    assign _953 = _396[89:74];
    assign _951 = f_beat_r == _3725;
    assign _952 = f_in_fetch & _951;
    assign _955 = _952 ? _954 : _953;
    assign _960 = _460 ? _959 : _955;
    assign _961 = { gnd,
                    _960 };
    assign _1010 = _961 + _1009;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1013 <= _1418;
        else
            _1013 <= _1010;
    end
    assign _949 = { gnd,
                    _946 };
    assign _1014 = _949 < _1013;
    assign _1015 = ~ _1014;
    assign _1019 = _1015 | _1018;
    assign _1035 = _1019 & _1034;
    assign _5392 = { _1352,
                     _5391 };
    assign _5386 = _447 + _7437;
    assign _5382 = _447 == _1334;
    assign _5383 = ~ _5382;
    assign _5384 = f_tick & _5383;
    assign _5387 = _5384 ? _5386 : _447;
    assign _5379 = f_a_rst[2:2];
    assign _5380 = f_act_en & _5379;
    assign _5393 = _5380 ? _5392 : _5387;
    assign _5395 = _2648 ? _1463 : _5393;
    assign _162 = _5395;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _447 <= _1463;
        else
            _447 <= _162;
    end
    assign _1313 = _1283[0:0];
    assign _1315 = _1313 ? _710 : _1345;
    assign _1310 = _1283[1:1];
    assign _1312 = _1310 ? _684 : _1345;
    assign _1316 = _1312 < _1315;
    assign _1317 = _1316 ? _1315 : _1312;
    assign _1305 = _1283[2:2];
    assign _1307 = _1305 ? _656 : _1345;
    assign _1302 = _1283[3:3];
    assign _1304 = _1302 ? _630 : _1345;
    assign _1308 = _1304 < _1307;
    assign _1309 = _1308 ? _1307 : _1304;
    assign _1318 = _1309 < _1317;
    assign _1319 = _1318 ? _1317 : _1309;
    assign _1295 = _1283[4:4];
    assign _1297 = _1295 ? _600 : _1345;
    assign _1292 = _1283[5:5];
    assign _1294 = _1292 ? _574 : _1345;
    assign _1298 = _1294 < _1297;
    assign _1299 = _1298 ? _1297 : _1294;
    assign _1287 = _1283[6:6];
    assign _1289 = _1287 ? _546 : _1345;
    assign _5396 = f_pf_got[1:0];
    assign _5398 = _5396 == _1622;
    assign _5399 = f_pf_infl & _5398;
    assign _5400 = _5399 ? _351 : f_shadow3;
    assign _163 = _5400;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_shadow3 <= _1638;
        else
            f_shadow3 <= _163;
    end
    assign _1281 = f_pf_infl ? _351 : f_shadow3;
    assign _1282 = _1281[39:32];
    assign _1273 = _351[39:32];
    assign _1272 = _390[39:32];
    assign _1270 = f_beat_r == _3737;
    assign _1271 = f_in_fetch & _1270;
    assign _1274 = _1271 ? _1273 : _1272;
    assign _1283 = _460 ? _1282 : _1274;
    assign _1284 = _1283[7:7];
    assign _1286 = _1284 ? _520 : _1345;
    assign _1290 = _1286 < _1289;
    assign _1291 = _1290 ? _1289 : _1286;
    assign _1300 = _1291 < _1299;
    assign _1301 = _1300 ? _1299 : _1291;
    assign _1320 = _1301 < _1319;
    assign _1321 = _1320 ? _1319 : _1301;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_adjage3 <= _1345;
        else
            f_adjage3 <= _1321;
    end
    assign _1166 = _1136[0:0];
    assign _1168 = _1166 ? _710 : _1345;
    assign _1163 = _1136[1:1];
    assign _1165 = _1163 ? _684 : _1345;
    assign _1169 = _1165 < _1168;
    assign _1170 = _1169 ? _1168 : _1165;
    assign _1158 = _1136[2:2];
    assign _1160 = _1158 ? _656 : _1345;
    assign _1155 = _1136[3:3];
    assign _1157 = _1155 ? _630 : _1345;
    assign _1161 = _1157 < _1160;
    assign _1162 = _1161 ? _1160 : _1157;
    assign _1171 = _1162 < _1170;
    assign _1172 = _1171 ? _1170 : _1162;
    assign _1148 = _1136[4:4];
    assign _1150 = _1148 ? _600 : _1345;
    assign _1145 = _1136[5:5];
    assign _1147 = _1145 ? _574 : _1345;
    assign _1151 = _1147 < _1150;
    assign _1152 = _1151 ? _1150 : _1147;
    assign _1140 = _1136[6:6];
    assign _1142 = _1140 ? _546 : _1345;
    assign _1135 = f_shadow2[55:48];
    assign _1133 = _351[55:48];
    assign _5401 = f_pf_got[1:0];
    assign _5403 = _5401 == _1564;
    assign _5404 = f_pf_infl & _5403;
    assign _5405 = _5404 ? _351 : f_shadow2;
    assign _164 = _5405;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_shadow2 <= _1638;
        else
            f_shadow2 <= _164;
    end
    assign _5408 = f_beat_r == _3731;
    assign _5409 = _5408 ? _351 : _393;
    assign _5410 = _460 ? f_shadow2 : _5409;
    assign _5406 = _385 == _1563;
    assign _5411 = _5406 ? _5410 : _393;
    assign _165 = _5411;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _393 <= _1638;
        else
            _393 <= _165;
    end
    assign _1132 = _393[55:48];
    assign _1130 = f_beat_r == _3731;
    assign _1131 = f_in_fetch & _1130;
    assign _1134 = _1131 ? _1133 : _1132;
    assign _1136 = _460 ? _1135 : _1134;
    assign _1137 = _1136[7:7];
    assign _1139 = _1137 ? _520 : _1345;
    assign _1143 = _1139 < _1142;
    assign _1144 = _1143 ? _1142 : _1139;
    assign _1153 = _1144 < _1152;
    assign _1154 = _1153 ? _1152 : _1144;
    assign _1173 = _1154 < _1172;
    assign _1174 = _1173 ? _1172 : _1154;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_adjage2 <= _1345;
        else
            f_adjage2 <= _1174;
    end
    assign _1000 = _970[0:0];
    assign _1002 = _1000 ? _710 : _1345;
    assign _997 = _970[1:1];
    assign _999 = _997 ? _684 : _1345;
    assign _1003 = _999 < _1002;
    assign _1004 = _1003 ? _1002 : _999;
    assign _992 = _970[2:2];
    assign _994 = _992 ? _656 : _1345;
    assign _989 = _970[3:3];
    assign _991 = _989 ? _630 : _1345;
    assign _995 = _991 < _994;
    assign _996 = _995 ? _994 : _991;
    assign _1005 = _996 < _1004;
    assign _1006 = _1005 ? _1004 : _996;
    assign _982 = _970[4:4];
    assign _984 = _982 ? _600 : _1345;
    assign _979 = _970[5:5];
    assign _981 = _979 ? _574 : _1345;
    assign _985 = _981 < _984;
    assign _986 = _985 ? _984 : _981;
    assign _974 = _970[6:6];
    assign _976 = _974 ? _546 : _1345;
    assign _969 = f_shadow1[71:64];
    assign _967 = _351[71:64];
    assign _5412 = f_pf_got[1:0];
    assign _5414 = _5412 == _1563;
    assign _5415 = f_pf_infl & _5414;
    assign _5416 = _5415 ? _351 : f_shadow1;
    assign _166 = _5416;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_shadow1 <= _1638;
        else
            f_shadow1 <= _166;
    end
    assign _5419 = f_beat_r == _3725;
    assign _5420 = _5419 ? _351 : _396;
    assign _5421 = _460 ? f_shadow1 : _5420;
    assign _5417 = _385 == _1563;
    assign _5422 = _5417 ? _5421 : _396;
    assign _167 = _5422;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _396 <= _1638;
        else
            _396 <= _167;
    end
    assign _966 = _396[71:64];
    assign _964 = f_beat_r == _3725;
    assign _965 = f_in_fetch & _964;
    assign _968 = _965 ? _967 : _966;
    assign _970 = _460 ? _969 : _968;
    assign _971 = _970[7:7];
    assign _973 = _971 ? _520 : _1345;
    assign _977 = _973 < _976;
    assign _978 = _977 ? _976 : _973;
    assign _987 = _978 < _986;
    assign _988 = _987 ? _986 : _978;
    assign _1007 = _988 < _1006;
    assign _1008 = _1007 ? _1006 : _988;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_adjage1 <= _1345;
        else
            f_adjage1 <= _1008;
    end
    assign _708 = { _2870,
                    f_tick };
    assign _705 = f_tage0 + _3719;
    assign _5424 = _385 == _1564;
    assign _5426 = _5424 ? _1345 : f_tage0;
    assign _5423 = _385 == _1563;
    assign _5427 = _5423 ? _709 : _5426;
    assign _168 = _5427;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage0 <= _1345;
        else
            f_tage0 <= _168;
    end
    assign _700 = f_tage0 == _3755;
    assign _701 = ~ _700;
    assign _695 = f_changed[0:0];
    assign _702 = _695 & _701;
    assign _703 = _702 & f_tick;
    assign _706 = _703 ? _705 : f_tage0;
    assign _692 = f_changed[0:0];
    assign _693 = ~ _692;
    assign _691 = f_chg_now[0:0];
    assign _694 = _691 & _693;
    assign _709 = _694 ? _708 : _706;
    assign _688 = f_changed_all[0:0];
    assign _689 = f_in_fetch & _688;
    assign _710 = _689 ? _709 : _1345;
    assign _686 = _481[0:0];
    assign _711 = _686 ? _710 : _1345;
    assign _682 = { _2870,
                    f_tick };
    assign _679 = f_tage1 + _3719;
    assign _5429 = _385 == _1564;
    assign _5431 = _5429 ? _1345 : f_tage1;
    assign _5428 = _385 == _1563;
    assign _5432 = _5428 ? _683 : _5431;
    assign _169 = _5432;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage1 <= _1345;
        else
            f_tage1 <= _169;
    end
    assign _674 = f_tage1 == _3755;
    assign _675 = ~ _674;
    assign _669 = f_changed[1:1];
    assign _676 = _669 & _675;
    assign _677 = _676 & f_tick;
    assign _680 = _677 ? _679 : f_tage1;
    assign _666 = f_changed[1:1];
    assign _667 = ~ _666;
    assign _665 = f_chg_now[1:1];
    assign _668 = _665 & _667;
    assign _683 = _668 ? _682 : _680;
    assign _662 = f_changed_all[1:1];
    assign _663 = f_in_fetch & _662;
    assign _684 = _663 ? _683 : _1345;
    assign _660 = _481[1:1];
    assign _685 = _660 ? _684 : _1345;
    assign _712 = _685 < _711;
    assign _713 = _712 ? _711 : _685;
    assign _654 = { _2870,
                    f_tick };
    assign _651 = f_tage2 + _3719;
    assign _5434 = _385 == _1564;
    assign _5436 = _5434 ? _1345 : f_tage2;
    assign _5433 = _385 == _1563;
    assign _5437 = _5433 ? _655 : _5436;
    assign _170 = _5437;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage2 <= _1345;
        else
            f_tage2 <= _170;
    end
    assign _646 = f_tage2 == _3755;
    assign _647 = ~ _646;
    assign _641 = f_changed[2:2];
    assign _648 = _641 & _647;
    assign _649 = _648 & f_tick;
    assign _652 = _649 ? _651 : f_tage2;
    assign _638 = f_changed[2:2];
    assign _639 = ~ _638;
    assign _637 = f_chg_now[2:2];
    assign _640 = _637 & _639;
    assign _655 = _640 ? _654 : _652;
    assign _634 = f_changed_all[2:2];
    assign _635 = f_in_fetch & _634;
    assign _656 = _635 ? _655 : _1345;
    assign _632 = _481[2:2];
    assign _657 = _632 ? _656 : _1345;
    assign _628 = { _2870,
                    f_tick };
    assign _625 = f_tage3 + _3719;
    assign _5439 = _385 == _1564;
    assign _5441 = _5439 ? _1345 : f_tage3;
    assign _5438 = _385 == _1563;
    assign _5442 = _5438 ? _629 : _5441;
    assign _171 = _5442;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage3 <= _1345;
        else
            f_tage3 <= _171;
    end
    assign _620 = f_tage3 == _3755;
    assign _621 = ~ _620;
    assign _615 = f_changed[3:3];
    assign _622 = _615 & _621;
    assign _623 = _622 & f_tick;
    assign _626 = _623 ? _625 : f_tage3;
    assign _612 = f_changed[3:3];
    assign _613 = ~ _612;
    assign _611 = f_chg_now[3:3];
    assign _614 = _611 & _613;
    assign _629 = _614 ? _628 : _626;
    assign _608 = f_changed_all[3:3];
    assign _609 = f_in_fetch & _608;
    assign _630 = _609 ? _629 : _1345;
    assign _606 = _481[3:3];
    assign _631 = _606 ? _630 : _1345;
    assign _658 = _631 < _657;
    assign _659 = _658 ? _657 : _631;
    assign _714 = _659 < _713;
    assign _715 = _714 ? _713 : _659;
    assign _598 = { _2870,
                    f_tick };
    assign _595 = f_tage4 + _3719;
    assign _5444 = _385 == _1564;
    assign _5446 = _5444 ? _1345 : f_tage4;
    assign _5443 = _385 == _1563;
    assign _5447 = _5443 ? _599 : _5446;
    assign _172 = _5447;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage4 <= _1345;
        else
            f_tage4 <= _172;
    end
    assign _590 = f_tage4 == _3755;
    assign _591 = ~ _590;
    assign _585 = f_changed[4:4];
    assign _592 = _585 & _591;
    assign _593 = _592 & f_tick;
    assign _596 = _593 ? _595 : f_tage4;
    assign _582 = f_changed[4:4];
    assign _583 = ~ _582;
    assign _581 = f_chg_now[4:4];
    assign _584 = _581 & _583;
    assign _599 = _584 ? _598 : _596;
    assign _578 = f_changed_all[4:4];
    assign _579 = f_in_fetch & _578;
    assign _600 = _579 ? _599 : _1345;
    assign _576 = _481[4:4];
    assign _601 = _576 ? _600 : _1345;
    assign _572 = { _2870,
                    f_tick };
    assign _569 = f_tage5 + _3719;
    assign _5449 = _385 == _1564;
    assign _5451 = _5449 ? _1345 : f_tage5;
    assign _5448 = _385 == _1563;
    assign _5452 = _5448 ? _573 : _5451;
    assign _173 = _5452;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage5 <= _1345;
        else
            f_tage5 <= _173;
    end
    assign _564 = f_tage5 == _3755;
    assign _565 = ~ _564;
    assign _559 = f_changed[5:5];
    assign _566 = _559 & _565;
    assign _567 = _566 & f_tick;
    assign _570 = _567 ? _569 : f_tage5;
    assign _556 = f_changed[5:5];
    assign _557 = ~ _556;
    assign _555 = f_chg_now[5:5];
    assign _558 = _555 & _557;
    assign _573 = _558 ? _572 : _570;
    assign _552 = f_changed_all[5:5];
    assign _553 = f_in_fetch & _552;
    assign _574 = _553 ? _573 : _1345;
    assign _550 = _481[5:5];
    assign _575 = _550 ? _574 : _1345;
    assign _602 = _575 < _601;
    assign _603 = _602 ? _601 : _575;
    assign _544 = { _2870,
                    f_tick };
    assign _541 = f_tage6 + _3719;
    assign _5454 = _385 == _1564;
    assign _5456 = _5454 ? _1345 : f_tage6;
    assign _5453 = _385 == _1563;
    assign _5457 = _5453 ? _545 : _5456;
    assign _174 = _5457;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage6 <= _1345;
        else
            f_tage6 <= _174;
    end
    assign _536 = f_tage6 == _3755;
    assign _537 = ~ _536;
    assign _531 = f_changed[6:6];
    assign _538 = _531 & _537;
    assign _539 = _538 & f_tick;
    assign _542 = _539 ? _541 : f_tage6;
    assign _528 = f_changed[6:6];
    assign _529 = ~ _528;
    assign _527 = f_chg_now[6:6];
    assign _530 = _527 & _529;
    assign _545 = _530 ? _544 : _542;
    assign _524 = f_changed_all[6:6];
    assign _525 = f_in_fetch & _524;
    assign _546 = _525 ? _545 : _1345;
    assign _522 = _481[6:6];
    assign _547 = _522 ? _546 : _1345;
    assign _518 = { _2870,
                    f_tick };
    assign _515 = f_tage7 + _3719;
    assign _5459 = _385 == _1564;
    assign _5461 = _5459 ? _1345 : f_tage7;
    assign _5458 = _385 == _1563;
    assign _5462 = _5458 ? _519 : _5461;
    assign _175 = _5462;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_tage7 <= _1345;
        else
            f_tage7 <= _175;
    end
    assign _496 = f_tage7 == _3755;
    assign _497 = ~ _496;
    assign _491 = f_changed[7:7];
    assign _498 = _491 & _497;
    assign _513 = _498 & f_tick;
    assign _516 = _513 ? _515 : f_tage7;
    assign _488 = f_changed[7:7];
    assign _489 = ~ _488;
    assign _487 = f_chg_now[7:7];
    assign _490 = _487 & _489;
    assign _519 = _490 ? _518 : _516;
    assign _484 = f_changed_all[7:7];
    assign _485 = f_in_fetch & _484;
    assign _520 = _485 ? _519 : _1345;
    assign _480 = f_shadow0[87:80];
    assign _478 = _351[87:80];
    assign _5469 = f_shadow0[63:0];
    assign _5468 = _399[63:0];
    assign _5470 = _2663 ? _5469 : _5468;
    assign _5467 = f_shadow0[127:64];
    assign _5471 = { _5467,
                     _5470 };
    assign _5465 = f_beat_r == _3719;
    assign _5466 = _5465 ? _351 : _399;
    assign _5472 = _460 ? _5471 : _5466;
    assign _5463 = _385 == _1563;
    assign _5473 = _5463 ? _5472 : _399;
    assign _176 = _5473;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _399 <= _1638;
        else
            _399 <= _176;
    end
    assign _477 = _399[87:80];
    assign _475 = f_beat_r == _3719;
    assign _476 = f_in_fetch & _475;
    assign _479 = _476 ? _478 : _477;
    assign _481 = _460 ? _480 : _479;
    assign _482 = _481[7:7];
    assign _521 = _482 ? _520 : _1345;
    assign _548 = _521 < _547;
    assign _549 = _548 ? _547 : _521;
    assign _604 = _549 < _603;
    assign _605 = _604 ? _603 : _549;
    assign _716 = _605 < _715;
    assign _717 = _716 ? _715 : _605;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_adjage0 <= _1345;
        else
            f_adjage0 <= _717;
    end
    always @* begin
        case (f_winner)
        0:
            _5389 = f_adjage0;
        1:
            _5389 = f_adjage1;
        2:
            _5389 = f_adjage2;
        default:
            _5389 = f_adjage3;
        endcase
    end
    assign _5391 = f_entry_now ? _1345 : _5389;
    assign _7370 = { _1352,
                     _5391 };
    assign _7367 = _444 + _7437;
    assign _7363 = _444 == _1334;
    assign _7364 = ~ _7363;
    assign _510 = 9'b111111111;
    assign _511 = _503 == _510;
    assign _508 = 6'b111111;
    assign _507 = _503[5:0];
    assign _509 = _507 == _508;
    assign _502 = 9'b000000000;
    assign _5474 = 9'b000000001;
    assign _5475 = _503 + _5474;
    assign _5477 = _2648 ? _502 : _5475;
    assign _177 = _5477;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _503 <= _502;
        else
            _503 <= _177;
    end
    assign _504 = _503[2:0];
    assign _506 = _504 == _3755;
    assign _500 = _499[63:62];
    always @* begin
        case (_500)
        0:
            f_tick = vdd;
        1:
            f_tick = _506;
        2:
            f_tick = _509;
        default:
            f_tick = _511;
        endcase
    end
    assign _7365 = f_tick & _7364;
    assign _7368 = _7365 ? _7367 : _444;
    assign _5483 = f_pf_got + _3719;
    assign _5484 = f_pf_infl ? _5483 : f_pf_got;
    assign _5486 = _4421 ? _1345 : _5484;
    assign _5487 = _5481 ? _1345 : _5486;
    assign _178 = _5487;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pf_got <= _1345;
        else
            f_pf_got <= _178;
    end
    assign _7355 = f_pf_got[1:0];
    assign _7357 = _7355 == _2870;
    assign _7344 = _2015 & f_fetch_rd;
    assign _2593 = f_pf_n[2:2];
    assign _2594 = ~ _2593;
    assign _2588 = ~ _2578;
    assign _2585 = f_pkt_tx_req1 | _2566;
    assign _2586 = ~ _2585;
    assign _2582 = f_pkt_tx_req0 | _2540;
    assign _2583 = ~ _2582;
    assign _7340 = f_pkt_gh & _5971;
    assign _7338 = f_pkt_g1 & _2566;
    assign _2536 = ~ _2535;
    assign _2531 = ~ _2530;
    assign _5497 = _5495 ? _3996 : _2524;
    assign _5499 = _5493 ? _1337 : _5497;
    assign _179 = _5499;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2524 <= _1337;
        else
            _2524 <= _179;
    end
    assign _2520 = ~ _2082;
    assign _2526 = _2109 | _2078;
    assign _7315 = ~ _1687;
    assign _7316 = _1685 & _7315;
    assign _7317 = _7316 | _1945;
    assign _7320 = _7317 ? _1563 : _1564;
    assign _7308 = ~ _1967;
    assign _7309 = _1959 & _7308;
    assign _7310 = _816 | _7309;
    assign _7311 = _7310 | _7300;
    assign _7313 = _7311 ? _1564 : _7307;
    assign _7294 = g_run_0 + _3719;
    assign _7291 = g_run_0 + _3719;
    assign _7287 = vdd == g_last_0;
    assign _7285 = g_run_0 == _1345;
    assign _7286 = ~ _7285;
    assign _7288 = _7286 & _7287;
    assign _7292 = _7288 ? _7291 : _3719;
    assign _7283 = _1882 == _1564;
    assign _7295 = _7283 ? _7294 : _7292;
    assign _7296 = _7295 == _1889;
    assign _7277 = g_run_0 + _3719;
    assign _7273 = gnd == g_last_0;
    assign _7271 = g_run_0 == _1345;
    assign _7272 = ~ _7271;
    assign _7274 = _7272 & _7273;
    assign _7278 = _7274 ? _7277 : _3719;
    assign _7269 = _1882 == _1564;
    assign _7280 = _7269 ? _1345 : _7278;
    assign _7281 = _7280 == _1889;
    assign _7297 = _4120 ? _7296 : _7281;
    assign _7298 = _1885 & _7297;
    assign _7299 = ~ _7298;
    assign _7265 = g_left_0 == _5080;
    assign _7263 = g_left_0 == _7854;
    assign _7266 = _5056 ? _7265 : _7263;
    assign _7258 = g_cnt_0 + _7437;
    assign _7259 = _7258 == _1912;
    assign _7256 = g_cnt_0 == _1912;
    assign _7260 = _1914 ? _7259 : _7256;
    assign _7254 = ~ _4129;
    assign _7255 = _1878 & _7254;
    assign _7261 = _7255 & _7260;
    assign _7267 = _7261 & _7266;
    assign _7300 = _7267 & _7299;
    assign _7302 = _7300 ? _1622 : _7253;
    assign _7304 = _4129 ? _2870 : _7302;
    assign _7250 = _1967 ? _7248 : _1622;
    assign _7244 = _1712 & _1710;
    assign _7246 = _7244 ? _1564 : g_mode_0;
    assign _7248 = _1947 ? _1564 : _7246;
    assign _7251 = _1959 ? _7250 : _7248;
    assign _5531 = _1967 ? _5530 : _5502;
    assign _5532 = _1959 ? _5531 : _5502;
    assign _180 = _5532;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5502 <= _1337;
        else
            _5502 <= _180;
    end
    assign _5544 = ~ _5530;
    assign _5542 = ~ f_lane1_out;
    assign _5543 = _5530 ? f_lane1_out : _5542;
    always @* begin
        case (_1713)
        0:
            _5545 = _5530;
        1:
            _5545 = _5543;
        2:
            _5545 = _5544;
        default:
            _5545 = _5530;
        endcase
    end
    assign _5546 = _1967 ? _5545 : _3996;
    assign _5547 = _1959 ? _5546 : f_lane1_out;
    assign _5539 = ~ _1958;
    assign _5536 = _1713 == _1564;
    assign _5533 = ~ _1685;
    assign _5534 = _1681 & _5533;
    assign _5537 = _5534 & _5536;
    assign _5538 = _5537 & _1877;
    assign _5540 = _5538 & _5539;
    assign _5548 = _5540 ? _5502 : _5547;
    assign _5550 = _4095 ? _3996 : _5548;
    assign _5552 = _1938 ? _3996 : _5550;
    assign _5554 = _4081 ? _3996 : _5552;
    assign _5556 = _3823 ? _3996 : _5554;
    assign _181 = _5556;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _181;
    end
    assign _4093 = _1703 == f_lane1_out;
    assign _4094 = ~ _4093;
    assign _4089 = _1713 == _1564;
    assign _4090 = ~ _4089;
    assign _4086 = ~ _1687;
    assign _4084 = _1684[6:6];
    assign _4082 = ~ _1685;
    assign _4083 = _1681 & _4082;
    assign _4085 = _4083 & _4084;
    assign _4087 = _4085 & _4086;
    assign _4091 = _4087 & _4090;
    assign _4092 = _4091 & _1877;
    assign _4095 = _4092 & _4094;
    assign _7253 = _4095 ? _2870 : _7251;
    assign _1853 = _1847 == _1463;
    assign _1850 = _1768 == _1847;
    assign _1841 = _1729[15:2];
    assign _1842 = { _2870,
                     _1841 };
    assign _1838 = _1729[15:1];
    assign _1839 = { _1337,
                     _1838 };
    assign _1843 = _1839 + _1842;
    assign _1835 = _1729[15:1];
    assign _1836 = { _1337,
                     _1835 };
    assign _1833 = _1685 & _1715;
    assign _1844 = _1833 ? _1843 : _1836;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1847 <= _1463;
        else
            _1847 <= _1844;
    end
    assign _1848 = g_ph_0 == _1847;
    assign _1832 = ~ _1831;
    assign _1849 = _1832 & _1848;
    assign _1824 = ~ g_hoff_0;
    assign _1801 = _1798[17:0];
    assign _1797 = 19'b0000000000000000000;
    assign _1795 = _1732 + _1734;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1798 <= _1797;
        else
            _1798 <= _1795;
    end
    assign _1799 = _1798[18:18];
    assign _1800 = ~ _1799;
    assign _1802 = { _1800,
                     _1801 };
    assign _1793 = _1785[17:0];
    assign _1791 = _1785[18:18];
    assign _1792 = ~ _1791;
    assign _1794 = { _1792,
                     _1793 };
    assign _1803 = _1794 < _1802;
    assign _1788 = _1785[17:0];
    assign _1783 = ~ _1763;
    assign _1782 = ~ _1781;
    assign _1784 = _1782 & _1783;
    assign _1778 = { gnd,
                     g_ph_0 };
    assign _1771 = g_ph_0 == _1463;
    assign _1772 = { _1771,
                     _1771 };
    assign _1773 = { _1772,
                     _1772 };
    assign _1774 = { _1773,
                     _1773 };
    assign _1775 = { _1774,
                     _1774 };
    assign _1776 = { _1775,
                     _1771 };
    assign _1769 = { gnd,
                     _1768 };
    assign _1777 = _1769 | _1776;
    assign _1762 = ~ _1761;
    assign _7188 = ~ g_hoff_0;
    assign _7185 = _1712 & _1710;
    assign _7186 = _7185 & _1715;
    assign _7187 = _7186 ? _1761 : g_hoff_0;
    assign _1827 = _1811 < g_ph_0;
    assign _1828 = ~ _1827;
    assign _1768 = g_ph_0 - _7437;
    assign _7171 = g_ph_0 + _7437;
    assign _7172 = _1831 ? _7171 : g_ph_0;
    assign _7173 = _1825 ? _1768 : _7172;
    assign _7175 = _1718 ? _1463 : _7173;
    assign _7177 = _7175 + _7437;
    assign _5603 = _5599 == _1418;
    assign _5595 = { gnd,
                     _1729 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5598 <= _1418;
        else
            _5598 <= _5595;
    end
    assign _5590 = 17'b00000000000000001;
    assign _5589 = { gnd,
                     _1729 };
    assign _5591 = _5589 - _5590;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5594 <= _1418;
        else
            _5594 <= _5591;
    end
    assign _5567 = _324[1:1];
    assign _5568 = ~ _5567;
    assign _5563 = _1620[4:0];
    assign _5565 = _5563 == _3037;
    assign _5560 = _1620[5:5];
    assign _5562 = _5560 == _3996;
    assign _5566 = _5562 & _5565;
    assign _5569 = _5566 & _5568;
    assign _5570 = _5569 ? _1550 : _5559;
    assign _5571 = _4239 ? _5570 : _5559;
    assign _182 = _5571;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5559 <= _1572;
        else
            _5559 <= _182;
    end
    assign _5607 = { gnd,
                     _5559 };
    assign _5609 = _5608[7:0];
    assign _5610 = _5605 ? _5609 : _5580;
    assign _5611 = _5577 ? _5610 : _5580;
    assign _5613 = _4081 ? _1572 : _5611;
    assign _183 = _5613;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5580 <= _1572;
        else
            _5580 <= _183;
    end
    assign _5606 = { gnd,
                     _5580 };
    assign _5608 = _5606 + _5607;
    assign _5614 = _5608[8:8];
    assign _5615 = _5605 ? _5614 : g_extra;
    assign _5616 = _5577 ? _5615 : g_extra;
    assign _5618 = _4081 ? _1337 : _5616;
    assign _184 = _5618;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_extra <= _1337;
        else
            g_extra <= _184;
    end
    assign _5599 = g_extra ? _5598 : _5594;
    assign _5585 = { gnd,
                     g_ph_0 };
    assign _5600 = _5585 == _5599;
    assign _5583 = ~ _1831;
    assign _5582 = ~ _1825;
    assign _5584 = _5582 & _5583;
    assign _5601 = _5584 & _5600;
    assign _5604 = _1718 ? _5603 : _5601;
    assign _5581 = ~ _1687;
    assign _5605 = _5581 & _5604;
    assign _7179 = _5605 ? _1463 : _7177;
    assign _5576 = ~ _1687;
    assign _7156 = ~ _2068;
    assign _7149 = _2561 ? _3996 : _2556;
    assign _3985 = ~ _3984;
    assign _3978 = g_bitpos_0 == _1345;
    assign _1889 = _1881[4:2];
    assign _7126 = g_run_0 + _3719;
    assign _7127 = _4120 ? _7126 : _1345;
    assign _7122 = g_run_0 + _3719;
    assign _7118 = _4120 == g_last_0;
    assign _7116 = g_run_0 == _1345;
    assign _7117 = ~ _7116;
    assign _7119 = _7117 & _7118;
    assign _7123 = _7119 ? _7122 : _3719;
    assign _7114 = _1882 == _1564;
    assign _7128 = _7114 ? _7127 : _7123;
    assign _7129 = _4129 ? _7112 : _7128;
    assign _7108 = g_run_0 + _3719;
    assign _7109 = _5530 ? _7108 : _1345;
    assign _7104 = g_run_0 + _3719;
    assign _7100 = _5530 == g_last_0;
    assign _7098 = g_run_0 == _1345;
    assign _7099 = ~ _7098;
    assign _7101 = _7099 & _7100;
    assign _7105 = _7101 ? _7104 : _3719;
    assign _7096 = _1882 == _1564;
    assign _7110 = _7096 ? _7109 : _7105;
    assign _5638 = _5637 ? _5635 : g_lim;
    assign _5639 = g_len_cap ? _5638 : g_lim;
    assign _185 = _5639;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_lim <= _1572;
        else
            g_lim <= _185;
    end
    assign _1911 = { _1572,
                     g_lim };
    assign _5647 = _324[1:1];
    assign _5648 = ~ _5647;
    assign _5643 = _1620[4:0];
    assign _5645 = _5643 == _3145;
    assign _5640 = _1620[5:5];
    assign _5642 = _5640 == _3996;
    assign _5646 = _5642 & _5645;
    assign _5649 = _5646 & _5648;
    assign _5650 = _5649 ? _1550 : _1905;
    assign _5651 = _4239 ? _5650 : _1905;
    assign _186 = _5651;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1905 <= _1572;
        else
            _1905 <= _186;
    end
    assign _5659 = _324[1:1];
    assign _5660 = ~ _5659;
    assign _5655 = _1620[4:0];
    assign _5657 = _5655 == _3151;
    assign _5652 = _1620[5:5];
    assign _5654 = _5652 == _3996;
    assign _5658 = _5654 & _5657;
    assign _5661 = _5658 & _5660;
    assign _5662 = _5661 ? _1550 : _1902;
    assign _5663 = _4239 ? _5662 : _1902;
    assign _187 = _5663;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1902 <= _1572;
        else
            _1902 <= _187;
    end
    assign _1906 = { _1902,
                     _1905 };
    assign _4966 = g_sr[14:0];
    assign _4967 = { _4966,
                     _4120 };
    assign _5664 = _1892 ? _4967 : g_sr;
    assign _5665 = _4129 ? g_sr : _5664;
    assign _5666 = _1878 ? _5665 : g_sr;
    assign _5668 = _4081 ? _1463 : _5666;
    assign _188 = _5668;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_sr <= _1463;
        else
            g_sr <= _188;
    end
    assign _5630 = g_sr[3:0];
    assign _5676 = _324[1:1];
    assign _5677 = ~ _5676;
    assign _5672 = _1620[4:0];
    assign _5674 = _5672 == _3163;
    assign _5669 = _1620[5:5];
    assign _5671 = _5669 == _3996;
    assign _5675 = _5671 & _5674;
    assign _5678 = _5675 & _5677;
    assign _5679 = _5678 ? _1550 : _5628;
    assign _5680 = _4239 ? _5679 : _5628;
    assign _189 = _5680;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5628 <= _1572;
        else
            _5628 <= _189;
    end
    assign _5629 = _5628[3:0];
    assign _5631 = _5629 < _5630;
    assign _5632 = _5631 ? _5629 : _5630;
    assign _5634 = { _1337,
                     _5632,
                     _1345 };
    assign _5624 = { _2870,
                     _1923 };
    assign _5635 = _5624 + _5634;
    assign _5636 = { _1572,
                     _5635 };
    assign _5637 = _5636 < _1906;
    assign _5706 = _5637 ? _3996 : g_len_known;
    assign _5688 = g_cnt_0[5:0];
    assign _5693 = _5688 == _5692;
    assign _5684 = g_cnt_0[15:6];
    assign _5686 = _5684 == _1349;
    assign _5682 = ~ _4961;
    assign _5681 = _1922[7:7];
    assign _5683 = _5681 & _5682;
    assign _5687 = _5683 & _5686;
    assign _5694 = _5687 & _5693;
    assign _5696 = _5694 ? _3996 : g_len_cap;
    assign _5697 = _1914 ? _5696 : g_len_cap;
    assign _5698 = _1892 ? _5697 : g_len_cap;
    assign _5699 = _4129 ? g_len_cap : _5698;
    assign _5700 = _1878 ? _5699 : g_len_cap;
    assign _5702 = g_len_cap ? _1337 : _5700;
    assign _5704 = _4081 ? _1337 : _5702;
    assign _190 = _5704;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_len_cap <= _1337;
        else
            g_len_cap <= _190;
    end
    assign _5707 = g_len_cap ? _5706 : g_len_known;
    assign _5709 = _4081 ? _1337 : _5707;
    assign _191 = _5709;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_len_known <= _1337;
        else
            g_len_known <= _191;
    end
    assign _1912 = g_len_known ? _1911 : _1906;
    assign _7088 = g_cnt_0 + _7437;
    assign _7089 = _1914 ? _7088 : _7086;
    assign _7090 = _1892 ? _7089 : _7086;
    assign _7063 = _4129 ? _7062 : _4120;
    assign _5527 = _5519[7:7];
    assign _5526 = _5519[6:6];
    assign _5525 = _5519[5:5];
    assign _5524 = _5519[4:4];
    assign _5523 = _5519[3:3];
    assign _5522 = _5519[2:2];
    assign _5521 = _5519[1:1];
    assign _5517 = _5509[7:7];
    assign _5516 = _5509[6:6];
    assign _5515 = _5509[5:5];
    assign _5514 = _5509[4:4];
    assign _5513 = _5509[3:3];
    assign _5512 = _5509[2:2];
    assign _5511 = _5509[1:1];
    assign _5713 = _2561 ? _2995 : _5712;
    assign _192 = _5713;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5712 <= _1572;
        else
            _5712 <= _192;
    end
    assign _193 = _5712;
    assign _5504 = ~ _1685;
    assign _5505 = _1943 & _5504;
    assign _5506 = _5505 ? _193 : _4748;
    assign _194 = _2556;
    assign _3983 = ~ _194;
    assign _6802 = _288 + _5080;
    assign _6800 = _288 - _5080;
    assign _6803 = _4553 ? _6802 : _6800;
    assign _3776 = _288 == _775;
    assign _4552 = ~ _3776;
    assign _4549 = ~ _3774;
    assign _5719 = _5716 ? _3996 : _1337;
    assign _195 = _5719;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4203 <= _1337;
        else
            _4203 <= _195;
    end
    assign _4550 = _4203 & _4549;
    assign _3771 = _2337 & _2082;
    assign _3772 = ~ _3771;
    assign _2374 = ~ g_rx_push_0;
    assign _2368 = g_bitpos + _3719;
    assign _2363 = ~ _2285;
    assign g_tx_bit = _2353 & _2361;
    assign _2364 = g_tx_bit & _2363;
    assign _2365 = _2364 & g_data_left;
    assign _2366 = _2321 | _2365;
    assign _2369 = _2366 ? _2368 : g_bitpos;
    assign _2371 = _2369 == _1345;
    assign _2372 = ~ _2371;
    assign _2333 = _2332 & _2082;
    assign _2373 = _2333 & _2372;
    assign _2375 = _2373 & _2374;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2378 <= _1337;
        else
            _2378 <= _2375;
    end
    assign _2326 = g_bitpos == _3755;
    assign _2313 = g_cnt[5:0];
    assign _2318 = _2313 < _2317;
    assign _2319 = ~ _2318;
    assign _2309 = g_cnt[15:6];
    assign _2311 = _2309 == _1349;
    assign _2312 = ~ _2311;
    assign _2320 = _2312 | _2319;
    assign _6785 = ~ _2084;
    assign _6786 = _2082 & _6785;
    assign _6787 = _6786 | _2339;
    assign _6790 = _6787 ? _1563 : _1564;
    assign _6778 = ~ _2361;
    assign _6779 = _2353 & _6778;
    assign _6780 = _802 | _6779;
    assign _6781 = _6780 | _6770;
    assign _6783 = _6781 ? _1564 : _6777;
    assign _6764 = g_run + _3719;
    assign _6761 = g_run + _3719;
    assign _6757 = vdd == g_last;
    assign _6755 = g_run == _1345;
    assign _6756 = ~ _6755;
    assign _6758 = _6756 & _6757;
    assign _6762 = _6758 ? _6761 : _3719;
    assign _6753 = _2276 == _1564;
    assign _6765 = _6753 ? _6764 : _6762;
    assign _6766 = _6765 == _2283;
    assign _6747 = g_run + _3719;
    assign _6743 = gnd == g_last;
    assign _6741 = g_run == _1345;
    assign _6742 = ~ _6741;
    assign _6744 = _6742 & _6743;
    assign _6748 = _6744 ? _6747 : _3719;
    assign _6739 = _2276 == _1564;
    assign _6750 = _6739 ? _1345 : _6748;
    assign _6751 = _6750 == _2283;
    assign _6767 = _4063 ? _6766 : _6751;
    assign _6768 = _2279 & _6767;
    assign _6769 = ~ _6768;
    assign _6735 = g_left == _5080;
    assign _6733 = g_left == _7854;
    assign _6736 = _5196 ? _6735 : _6733;
    assign _6728 = g_cnt + _7437;
    assign _6729 = _6728 == _2306;
    assign _6726 = g_cnt == _2306;
    assign _6730 = _2308 ? _6729 : _6726;
    assign _6724 = ~ _4072;
    assign _6725 = _2272 & _6724;
    assign _6731 = _6725 & _6730;
    assign _6737 = _6731 & _6736;
    assign _6770 = _6737 & _6769;
    assign _6772 = _6770 ? _1622 : _6723;
    assign _6774 = _4072 ? _2870 : _6772;
    assign _6720 = _2361 ? _6718 : _1622;
    assign _6714 = _2109 & _2107;
    assign _6716 = _6714 ? _1564 : g_mode;
    assign _6718 = _2341 ? _1564 : _6716;
    assign _6721 = _2353 ? _6720 : _6718;
    assign _5751 = _2361 ? _5750 : _5722;
    assign _5752 = _2353 ? _5751 : _5722;
    assign _196 = _5752;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5722 <= _1337;
        else
            _5722 <= _196;
    end
    assign _5764 = ~ _5750;
    assign _5762 = ~ f_lane0_out;
    assign _5763 = _5750 ? f_lane0_out : _5762;
    always @* begin
        case (_2110)
        0:
            _5765 = _5750;
        1:
            _5765 = _5763;
        2:
            _5765 = _5764;
        default:
            _5765 = _5750;
        endcase
    end
    assign _5766 = _2361 ? _5765 : _3996;
    assign _5767 = _2353 ? _5766 : f_lane0_out;
    assign _5759 = ~ _2352;
    assign _5756 = _2110 == _1564;
    assign _5753 = ~ _2082;
    assign _5754 = _2078 & _5753;
    assign _5757 = _5754 & _5756;
    assign _5758 = _5757 & _2271;
    assign _5760 = _5758 & _5759;
    assign _5768 = _5760 ? _5722 : _5767;
    assign _5770 = _4038 ? _3996 : _5768;
    assign _5772 = _2332 ? _3996 : _5770;
    assign _5774 = _4024 ? _3996 : _5772;
    assign _5776 = _3781 ? _3996 : _5774;
    assign _197 = _5776;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _197;
    end
    assign _4036 = _2100 == f_lane0_out;
    assign _4037 = ~ _4036;
    assign _2247 = _2241 == _1463;
    assign _2244 = _2162 == _2241;
    assign _2235 = _2126[15:2];
    assign _2236 = { _2870,
                     _2235 };
    assign _2232 = _2126[15:1];
    assign _2233 = { _1337,
                     _2232 };
    assign _2237 = _2233 + _2236;
    assign _2229 = _2126[15:1];
    assign _2230 = { _1337,
                     _2229 };
    assign _2227 = _2082 & _2112;
    assign _2238 = _2227 ? _2237 : _2230;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2241 <= _1463;
        else
            _2241 <= _2238;
    end
    assign _2242 = g_ph == _2241;
    assign _2226 = ~ _2225;
    assign _2243 = _2226 & _2242;
    assign _2218 = ~ g_hoff;
    assign _2195 = _2192[17:0];
    assign _2189 = _2129 + _2131;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2192 <= _1797;
        else
            _2192 <= _2189;
    end
    assign _2193 = _2192[18:18];
    assign _2194 = ~ _2193;
    assign _2196 = { _2194,
                     _2195 };
    assign _2187 = _2179[17:0];
    assign _2185 = _2179[18:18];
    assign _2186 = ~ _2185;
    assign _2188 = { _2186,
                     _2187 };
    assign _2197 = _2188 < _2196;
    assign _2182 = _2179[17:0];
    assign _2177 = ~ _2157;
    assign _2176 = ~ _2175;
    assign _2178 = _2176 & _2177;
    assign _2172 = { gnd,
                     g_ph };
    assign _2165 = g_ph == _1463;
    assign _2166 = { _2165,
                     _2165 };
    assign _2167 = { _2166,
                     _2166 };
    assign _2168 = { _2167,
                     _2167 };
    assign _2169 = { _2168,
                     _2168 };
    assign _2170 = { _2169,
                     _2165 };
    assign _2163 = { gnd,
                     _2162 };
    assign _2171 = _2163 | _2170;
    assign _2156 = ~ _2155;
    assign _6662 = ~ g_hoff;
    assign _6659 = _2109 & _2107;
    assign _6660 = _6659 & _2112;
    assign _6661 = _6660 ? _2155 : g_hoff;
    assign _2221 = _2205 < g_ph;
    assign _2222 = ~ _2221;
    assign _2162 = g_ph - _7437;
    assign _6645 = g_ph + _7437;
    assign _6646 = _2225 ? _6645 : g_ph;
    assign _6647 = _2219 ? _2162 : _6646;
    assign _6649 = _2115 ? _1463 : _6647;
    assign _6651 = _6649 + _7437;
    assign _5823 = _5819 == _1418;
    assign _5815 = { gnd,
                     _2126 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5818 <= _1418;
        else
            _5818 <= _5815;
    end
    assign _5809 = { gnd,
                     _2126 };
    assign _5811 = _5809 - _5590;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5814 <= _1418;
        else
            _5814 <= _5811;
    end
    assign _5787 = _324[0:0];
    assign _5788 = ~ _5787;
    assign _5783 = _1620[4:0];
    assign _5785 = _5783 == _3037;
    assign _5780 = _1620[5:5];
    assign _5782 = _5780 == _1337;
    assign _5786 = _5782 & _5785;
    assign _5789 = _5786 & _5788;
    assign _5790 = _5789 ? _1550 : _5779;
    assign _5791 = _4239 ? _5790 : _5779;
    assign _198 = _5791;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5779 <= _1572;
        else
            _5779 <= _198;
    end
    assign _5827 = { gnd,
                     _5779 };
    assign _5829 = _5828[7:0];
    assign _5830 = _5825 ? _5829 : _5800;
    assign _5831 = _5797 ? _5830 : _5800;
    assign _5833 = _4024 ? _1572 : _5831;
    assign _199 = _5833;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5800 <= _1572;
        else
            _5800 <= _199;
    end
    assign _5826 = { gnd,
                     _5800 };
    assign _5828 = _5826 + _5827;
    assign _5834 = _5828[8:8];
    assign _5835 = _5825 ? _5834 : g_extra_0;
    assign _5836 = _5797 ? _5835 : g_extra_0;
    assign _5838 = _4024 ? _1337 : _5836;
    assign _200 = _5838;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_extra_0 <= _1337;
        else
            g_extra_0 <= _200;
    end
    assign _5819 = g_extra_0 ? _5818 : _5814;
    assign _5805 = { gnd,
                     g_ph };
    assign _5820 = _5805 == _5819;
    assign _5803 = ~ _2225;
    assign _5802 = ~ _2219;
    assign _5804 = _5802 & _5803;
    assign _5821 = _5804 & _5820;
    assign _5824 = _2115 ? _5823 : _5821;
    assign _5801 = ~ _2084;
    assign _5825 = _5801 & _5824;
    assign _6653 = _5825 ? _1463 : _6651;
    assign _5796 = ~ _2084;
    assign _6642 = ~ _2416;
    assign _6635 = _2535 ? _3996 : _2530;
    assign _3969 = ~ _3968;
    assign _3962 = g_bitpos == _1345;
    assign _2283 = _2275[4:2];
    assign _6612 = g_run + _3719;
    assign _6613 = _4063 ? _6612 : _1345;
    assign _6608 = g_run + _3719;
    assign _6604 = _4063 == g_last;
    assign _6602 = g_run == _1345;
    assign _6603 = ~ _6602;
    assign _6605 = _6603 & _6604;
    assign _6609 = _6605 ? _6608 : _3719;
    assign _6600 = _2276 == _1564;
    assign _6614 = _6600 ? _6613 : _6609;
    assign _6615 = _4072 ? _6598 : _6614;
    assign _6594 = g_run + _3719;
    assign _6595 = _5750 ? _6594 : _1345;
    assign _6590 = g_run + _3719;
    assign _6586 = _5750 == g_last;
    assign _6584 = g_run == _1345;
    assign _6585 = ~ _6584;
    assign _6587 = _6585 & _6586;
    assign _6591 = _6587 ? _6590 : _3719;
    assign _6582 = _2276 == _1564;
    assign _6596 = _6582 ? _6595 : _6591;
    assign _5858 = _5857 ? _5855 : g_lim_0;
    assign _5859 = g_len_cap_0 ? _5858 : g_lim_0;
    assign _201 = _5859;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_lim_0 <= _1572;
        else
            g_lim_0 <= _201;
    end
    assign _2305 = { _1572,
                     g_lim_0 };
    assign _5867 = _324[0:0];
    assign _5868 = ~ _5867;
    assign _5863 = _1620[4:0];
    assign _5865 = _5863 == _3145;
    assign _5860 = _1620[5:5];
    assign _5862 = _5860 == _1337;
    assign _5866 = _5862 & _5865;
    assign _5869 = _5866 & _5868;
    assign _5870 = _5869 ? _1550 : _2299;
    assign _5871 = _4239 ? _5870 : _2299;
    assign _202 = _5871;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2299 <= _1572;
        else
            _2299 <= _202;
    end
    assign _5879 = _324[0:0];
    assign _5880 = ~ _5879;
    assign _5875 = _1620[4:0];
    assign _5877 = _5875 == _3151;
    assign _5872 = _1620[5:5];
    assign _5874 = _5872 == _1337;
    assign _5878 = _5874 & _5877;
    assign _5881 = _5878 & _5880;
    assign _5882 = _5881 ? _1550 : _2296;
    assign _5883 = _4239 ? _5882 : _2296;
    assign _203 = _5883;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2296 <= _1572;
        else
            _2296 <= _203;
    end
    assign _2300 = { _2296,
                     _2299 };
    assign _5112 = g_sr_0[14:0];
    assign _5113 = { _5112,
                     _4063 };
    assign _5884 = _2286 ? _5113 : g_sr_0;
    assign _5885 = _4072 ? g_sr_0 : _5884;
    assign _5886 = _2272 ? _5885 : g_sr_0;
    assign _5888 = _4024 ? _1463 : _5886;
    assign _204 = _5888;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_sr_0 <= _1463;
        else
            g_sr_0 <= _204;
    end
    assign _5850 = g_sr_0[3:0];
    assign _5896 = _324[0:0];
    assign _5897 = ~ _5896;
    assign _5892 = _1620[4:0];
    assign _5894 = _5892 == _3163;
    assign _5889 = _1620[5:5];
    assign _5891 = _5889 == _1337;
    assign _5895 = _5891 & _5894;
    assign _5898 = _5895 & _5897;
    assign _5899 = _5898 ? _1550 : _5848;
    assign _5900 = _4239 ? _5899 : _5848;
    assign _205 = _5900;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5848 <= _1572;
        else
            _5848 <= _205;
    end
    assign _5849 = _5848[3:0];
    assign _5851 = _5849 < _5850;
    assign _5852 = _5851 ? _5849 : _5850;
    assign _5854 = { _1337,
                     _5852,
                     _1345 };
    assign _2317 = _2316[5:0];
    assign _5844 = { _2870,
                     _2317 };
    assign _5855 = _5844 + _5854;
    assign _5856 = { _1572,
                     _5855 };
    assign _5857 = _5856 < _2300;
    assign _5926 = _5857 ? _3996 : g_len_known_0;
    assign _5908 = g_cnt[5:0];
    assign _5913 = _5908 == _5912;
    assign _5904 = g_cnt[15:6];
    assign _5906 = _5904 == _1349;
    assign _5902 = ~ _5107;
    assign _5901 = _2316[7:7];
    assign _5903 = _5901 & _5902;
    assign _5907 = _5903 & _5906;
    assign _5914 = _5907 & _5913;
    assign _5916 = _5914 ? _3996 : g_len_cap_0;
    assign _5917 = _2308 ? _5916 : g_len_cap_0;
    assign _5918 = _2286 ? _5917 : g_len_cap_0;
    assign _5919 = _4072 ? g_len_cap_0 : _5918;
    assign _5920 = _2272 ? _5919 : g_len_cap_0;
    assign _5922 = g_len_cap_0 ? _1337 : _5920;
    assign _5924 = _4024 ? _1337 : _5922;
    assign _206 = _5924;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_len_cap_0 <= _1337;
        else
            g_len_cap_0 <= _206;
    end
    assign _5927 = g_len_cap_0 ? _5926 : g_len_known_0;
    assign _5929 = _4024 ? _1337 : _5927;
    assign _207 = _5929;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_len_known_0 <= _1337;
        else
            g_len_known_0 <= _207;
    end
    assign _2306 = g_len_known_0 ? _2305 : _2300;
    assign _6574 = g_cnt + _7437;
    assign _6575 = _2308 ? _6574 : _6572;
    assign _6576 = _2286 ? _6575 : _6572;
    assign _6549 = _4072 ? _6548 : _4063;
    assign _5747 = _5739[7:7];
    assign _5746 = _5739[6:6];
    assign _5745 = _5739[5:5];
    assign _5744 = _5739[4:4];
    assign _5743 = _5739[3:3];
    assign _5742 = _5739[2:2];
    assign _5741 = _5739[1:1];
    assign _5737 = _5729[7:7];
    assign _5736 = _5729[6:6];
    assign _5735 = _5729[5:5];
    assign _5734 = _5729[4:4];
    assign _5733 = _5729[3:3];
    assign _5732 = _5729[2:2];
    assign _5731 = _5729[1:1];
    assign _2994 = _351[127:120];
    assign _2993 = _351[119:112];
    assign _2992 = _351[111:104];
    assign _2991 = _351[103:96];
    assign _2990 = _351[95:88];
    assign _2989 = _351[87:80];
    assign _2988 = _351[79:72];
    assign _2987 = _351[71:64];
    assign _2986 = _351[63:56];
    assign _2985 = _351[55:48];
    assign _2984 = _351[47:40];
    assign _2983 = _351[39:32];
    assign _2982 = _351[31:24];
    assign _2981 = _351[23:16];
    assign _2980 = _351[15:8];
    assign _2979 = _351[7:0];
    always @* begin
        case (_2037)
        0:
            _2431 = f_pkt_wa0;
        1:
            _2431 = f_pkt_wa1;
        2:
            _2431 = _2430;
        default:
            _2431 = _2430;
        endcase
    end
    assign _2609 = f_pkt_addr0[11:0];
    assign _5930 = f_pkt_addr0[11:0];
    assign _5931 = f_pkt_acc0 ? _5930 : f_pkt_wa0;
    assign _208 = _5931;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pkt_wa0 <= _1579;
        else
            f_pkt_wa0 <= _208;
    end
    assign _2610 = f_pkt_tx_req0 ? _2609 : f_pkt_wa0;
    assign _2606 = f_pkt_addr1[11:0];
    assign _5932 = f_pkt_addr1[11:0];
    assign _5933 = f_pkt_acc1 ? _5932 : f_pkt_wa1;
    assign _209 = _5933;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pkt_wa1 <= _1579;
        else
            f_pkt_wa1 <= _209;
    end
    assign _2607 = f_pkt_tx_req1 ? _2606 : f_pkt_wa1;
    assign _1671 = ~ f_sweeping;
    assign _5958 = 12'b000000000001;
    assign _5959 = _5943 + _5958;
    assign _5960 = _5957 ? _5959 : _5948;
    assign _5961 = _4147 ? _5960 : _5948;
    assign _5947 = _5945 + _5958;
    assign _5948 = _5940 ? _5947 : _5943;
    assign _5962 = _4142 ? _5961 : _5948;
    assign _210 = _5962;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5943 <= _1579;
        else
            _5943 <= _210;
    end
    assign _5966 = _5957 ? _5943 : _5965;
    assign _5967 = _4147 ? _5966 : _5965;
    assign _5944 = _1620[11:8];
    assign _5945 = { _5944,
                     _1550 };
    assign _5963 = _1620[11:0];
    assign _5964 = _1645 ? _5963 : _1658;
    assign _5965 = _5940 ? _5945 : _5964;
    assign _5968 = _4142 ? _5967 : _5965;
    assign _211 = _5968;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1658 <= _1579;
        else
            _1658 <= _211;
    end
    assign _1659 = { gnd,
                     _1658 };
    assign _1665 = _1659 < _1664;
    assign _1666 = _1655 & _1665;
    assign _5972 = ~ _5971;
    assign _5973 = f_pkt_gh & _5972;
    assign _212 = _5973;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2972 <= _1337;
        else
            _2972 <= _212;
    end
    assign _5987 = _2037 == _1564;
    assign _5988 = f_rmw_go & _5987;
    assign _5979 = _5957 ? _1337 : _5977;
    assign _5980 = _4147 ? _5979 : _5977;
    assign _5975 = _1645 ? _3996 : _1655;
    assign _5977 = _5940 ? _1337 : _5975;
    assign _5981 = _4142 ? _5980 : _5977;
    assign _213 = _5981;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1655 <= _1337;
        else
            _1655 <= _213;
    end
    assign _5982 = _1672 ? _1655 : _5971;
    assign _214 = _5982;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5971 <= _1337;
        else
            _5971 <= _214;
    end
    assign _5984 = ~ _5971;
    assign _2573 = f_pkt_tx_req1 | _2566;
    assign _2574 = ~ _2573;
    assign _2570 = f_pkt_tx_req0 | _2540;
    assign _2571 = ~ _2570;
    assign _2572 = _2519 & _2571;
    assign _2575 = _2572 & _2574;
    assign f_pkt_gh = _2575 & _2578;
    assign _5985 = f_pkt_gh & _5984;
    assign _5989 = _5985 | _5988;
    assign _5991 = _5989 ? _1337 : _2578;
    assign _5993 = _1672 ? _3996 : _5991;
    assign _5995 = f_spec_we ? _1337 : _5993;
    assign _215 = _5995;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2578 <= _1337;
        else
            _2578 <= _215;
    end
    assign _5996 = _2578 | _2972;
    assign _216 = _5996;
    assign _1667 = _216 | _1666;
    assign _1668 = _1652 & _1667;
    assign _1669 = ~ _1668;
    assign _6000 = _1526 ? _1337 : _5998;
    assign _6001 = _4147 ? _6000 : _5998;
    assign _5998 = _5940 ? _3996 : _5955;
    assign _6002 = _4142 ? _6001 : _5998;
    assign _217 = _6002;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5955 <= _1337;
        else
            _5955 <= _217;
    end
    assign _5956 = ~ _5955;
    assign _5951 = _1534 == _3755;
    assign _5949 = _1526 & _1531;
    assign _5952 = _5949 & _5951;
    assign _5957 = _5952 & _5956;
    assign _6009 = _5957 ? _3996 : _6007;
    assign _6010 = _4147 ? _6009 : _6007;
    assign _1644 = _1534 == _3755;
    assign _1645 = _1533 & _1644;
    assign _6005 = _1645 ? _3996 : _1337;
    assign _5939 = _1534 == _3755;
    assign _5935 = _1524 == _1564;
    assign _5936 = _1521 & _5935;
    assign _5937 = _5936 & _1531;
    assign _5940 = _5937 & _5939;
    assign _6007 = _5940 ? _3996 : _6005;
    assign _6011 = _4142 ? _6010 : _6007;
    assign _218 = _6011;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1652 <= _1337;
        else
            _1652 <= _218;
    end
    assign _1670 = _1652 & _1669;
    assign _1672 = _1670 & _1671;
    assign _6012 = _1672 ? _1658 : _2430;
    assign _219 = _6012;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2430 <= _1579;
        else
            _2430 <= _219;
    end
    assign _2565 = _1943 & _1685;
    assign _2566 = _2565 & f_pkt_wv1;
    assign _2066 = f_pkt_addr1 < _1664;
    assign _2067 = ~ _2066;
    assign _2061 = { gnd,
                     _2045 };
    assign _6020 = _324[1:1];
    assign _6021 = ~ _6020;
    assign _6016 = _1620[4:0];
    assign _6018 = _6016 == _3169;
    assign _6013 = _1620[5:5];
    assign _6015 = _6013 == _3996;
    assign _6019 = _6015 & _6018;
    assign _6022 = _6019 & _6021;
    assign _6023 = _6022 ? _1550 : _2058;
    assign _6024 = _4239 ? _6023 : _2058;
    assign _220 = _6024;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2058 <= _1572;
        else
            _2058 <= _220;
    end
    assign _6032 = _324[1:1];
    assign _6033 = ~ _6032;
    assign _6028 = _1620[4:0];
    assign _6030 = _6028 == _3175;
    assign _6025 = _1620[5:5];
    assign _6027 = _6025 == _3996;
    assign _6031 = _6027 & _6030;
    assign _6034 = _6031 & _6033;
    assign _6035 = _6034 ? _1550 : _2054;
    assign _6036 = _4239 ? _6035 : _2054;
    assign _221 = _6036;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2054 <= _1572;
        else
            _2054 <= _221;
    end
    assign _2055 = _2054[3:0];
    assign _2059 = { _2055,
                     _2058 };
    assign _2060 = { gnd,
                     _2059 };
    assign f_pkt_addr1 = _2060 + _2061;
    assign _2063 = f_pkt_addr1[12:12];
    assign _2064 = ~ _2063;
    assign _6044 = _324[1:1];
    assign _6045 = ~ _6044;
    assign _6040 = _1620[4:0];
    assign _6042 = _6040 == _3181;
    assign _6037 = _1620[5:5];
    assign _6039 = _6037 == _3996;
    assign _6043 = _6039 & _6042;
    assign _6046 = _6043 & _6045;
    assign _6047 = _6046 ? _1550 : _2049;
    assign _6048 = _4239 ? _6047 : _2049;
    assign _222 = _6048;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2049 <= _1572;
        else
            _2049 <= _222;
    end
    assign _2046 = _1942[3:0];
    assign _2050 = { _2046,
                     _2049 };
    assign _6062 = _2045 + _5958;
    assign _6059 = _2045 + _5958;
    assign _6057 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6060 = _6057 ? _6059 : _2045;
    assign _2039 = _2037 == _1563;
    assign f_pkt_wr1 = f_rmw_go & _2039;
    assign _6050 = f_pkt_wr1 ? _1337 : f_pkt_wv1;
    assign _6052 = f_pkt_acc1 ? _3996 : _6050;
    assign _6054 = f_spec_we ? _1337 : _6052;
    assign _223 = _6054;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pkt_wv1 <= _1337;
        else
            f_pkt_wv1 <= _223;
    end
    assign _1991 = ~ f_pkt_wv1;
    assign _2041 = _1991 | f_pkt_wr1;
    assign _1986 = _1943 & _1685;
    assign f_pkt_push1 = _1985 & _1986;
    assign _2042 = f_pkt_push1 & _2041;
    assign f_pkt_acc1 = _2042 & _2068;
    assign _6063 = f_pkt_acc1 ? _6062 : _6060;
    assign _6065 = _6056 ? _1579 : _6063;
    assign _224 = _6065;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2045 <= _1579;
        else
            _2045 <= _224;
    end
    assign _2051 = _2045 < _2050;
    assign _2065 = _2051 & _2064;
    assign _2068 = _2065 & _2067;
    assign _6072 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6074 = _6056 ? _1337 : _6072;
    assign _6076 = _6071 ? _1337 : _6074;
    assign _225 = _6076;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2561 <= _1337;
        else
            _2561 <= _225;
    end
    assign _2562 = ~ _2561;
    assign _2557 = ~ _2556;
    assign _6078 = _6056 ? _3996 : _2550;
    assign _6080 = _6071 ? _1337 : _6078;
    assign _226 = _6080;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2550 <= _1337;
        else
            _2550 <= _226;
    end
    assign _2546 = ~ _1685;
    assign _2547 = _1943 & _2546;
    assign _2551 = _2547 & _2550;
    assign _2553 = _2551 & _2552;
    assign _2558 = _2553 & _2557;
    assign _2563 = _2558 & _2562;
    assign f_pkt_tx_req1 = _2563 & _2068;
    assign _2567 = f_pkt_tx_req1 | _2566;
    assign _6132 = f_pkt_wr0 ? _1337 : f_pkt_wv0;
    assign _2414 = f_pkt_addr0 < _1664;
    assign _2415 = ~ _2414;
    assign _2409 = { gnd,
                     _2393 };
    assign _6088 = _324[0:0];
    assign _6089 = ~ _6088;
    assign _6084 = _1620[4:0];
    assign _6086 = _6084 == _3169;
    assign _6081 = _1620[5:5];
    assign _6083 = _6081 == _1337;
    assign _6087 = _6083 & _6086;
    assign _6090 = _6087 & _6089;
    assign _6091 = _6090 ? _1550 : _2406;
    assign _6092 = _4239 ? _6091 : _2406;
    assign _227 = _6092;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2406 <= _1572;
        else
            _2406 <= _227;
    end
    assign _6100 = _324[0:0];
    assign _6101 = ~ _6100;
    assign _6096 = _1620[4:0];
    assign _6098 = _6096 == _3175;
    assign _6093 = _1620[5:5];
    assign _6095 = _6093 == _1337;
    assign _6099 = _6095 & _6098;
    assign _6102 = _6099 & _6101;
    assign _6103 = _6102 ? _1550 : _2402;
    assign _6104 = _4239 ? _6103 : _2402;
    assign _228 = _6104;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2402 <= _1572;
        else
            _2402 <= _228;
    end
    assign _2403 = _2402[3:0];
    assign _2407 = { _2403,
                     _2406 };
    assign _2408 = { gnd,
                     _2407 };
    assign f_pkt_addr0 = _2408 + _2409;
    assign _2411 = f_pkt_addr0[12:12];
    assign _2412 = ~ _2411;
    assign _6112 = _324[0:0];
    assign _6113 = ~ _6112;
    assign _6108 = _1620[4:0];
    assign _6110 = _6108 == _3181;
    assign _6105 = _1620[5:5];
    assign _6107 = _6105 == _1337;
    assign _6111 = _6107 & _6110;
    assign _6114 = _6111 & _6113;
    assign _6115 = _6114 ? _1550 : _2397;
    assign _6116 = _4239 ? _6115 : _2397;
    assign _229 = _6116;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2397 <= _1572;
        else
            _2397 <= _229;
    end
    assign _2394 = _2336[3:0];
    assign _2398 = { _2394,
                     _2397 };
    assign _6122 = _2393 + _5958;
    assign _6119 = _2393 + _5958;
    assign _6117 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6120 = _6117 ? _6119 : _2393;
    assign _6123 = f_pkt_acc0 ? _6122 : _6120;
    assign _6125 = _5495 ? _1579 : _6123;
    assign _230 = _6125;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2393 <= _1579;
        else
            _2393 <= _230;
    end
    assign _2399 = _2393 < _2398;
    assign _2413 = _2399 & _2412;
    assign _2416 = _2413 & _2415;
    assign _6128 = f_pkt_g1 ? _1563 : _1564;
    assign _6130 = f_pkt_g0 ? _2870 : _6128;
    assign _231 = _6130;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2037 <= _2870;
        else
            _2037 <= _231;
    end
    assign _2387 = _2037 == _2870;
    assign f_pkt_wr0 = f_rmw_go & _2387;
    assign _2385 = ~ f_pkt_wv0;
    assign _2389 = _2385 | f_pkt_wr0;
    assign _2380 = _2337 & _2082;
    assign f_pkt_push0 = _2379 & _2380;
    assign _2390 = f_pkt_push0 & _2389;
    assign f_pkt_acc0 = _2390 & _2416;
    assign _6134 = f_pkt_acc0 ? _3996 : _6132;
    assign _6136 = f_spec_we ? _1337 : _6134;
    assign _232 = _6136;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pkt_wv0 <= _1337;
        else
            f_pkt_wv0 <= _232;
    end
    assign _2539 = _2337 & _2082;
    assign _2540 = _2539 & f_pkt_wv0;
    assign _2543 = f_pkt_tx_req0 | _2540;
    assign _2544 = ~ _2543;
    assign _2545 = _2519 & _2544;
    assign f_pkt_g1 = _2545 & _2567;
    assign _2608 = f_pkt_g1 ? _2607 : _2430;
    assign _2611 = f_pkt_g0 ? _2610 : _2608;
    assign _2033 = ~ _2032;
    assign f_rmw_go = _1994 & _2033;
    assign _2612 = f_rmw_go ? _2431 : _2611;
    assign _6137 = _2612[3:0];
    assign _233 = _6137;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2978 <= _2509;
        else
            _2978 <= _233;
    end
    always @* begin
        case (_2978)
        0:
            _2995 = _2979;
        1:
            _2995 = _2980;
        2:
            _2995 = _2981;
        3:
            _2995 = _2982;
        4:
            _2995 = _2983;
        5:
            _2995 = _2984;
        6:
            _2995 = _2985;
        7:
            _2995 = _2986;
        8:
            _2995 = _2987;
        9:
            _2995 = _2988;
        10:
            _2995 = _2989;
        11:
            _2995 = _2990;
        12:
            _2995 = _2991;
        13:
            _2995 = _2992;
        14:
            _2995 = _2993;
        default:
            _2995 = _2994;
        endcase
    end
    assign _6138 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6140 = _5495 ? _1337 : _6138;
    assign _6142 = _5493 ? _1337 : _6140;
    assign _234 = _6142;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2535 <= _1337;
        else
            _2535 <= _234;
    end
    assign _6146 = _2535 ? _2995 : _6145;
    assign _235 = _6146;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6145 <= _1572;
        else
            _6145 <= _235;
    end
    assign _236 = _6145;
    assign _4744 = _4556 == _3211;
    assign _4745 = _4553 & _4744;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4746 <= _502;
        else
            if (_4745)
                _4746 <= _4546;
    end
    assign _4738 = _4556 == _3205;
    assign _4739 = _4553 & _4738;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4740 <= _502;
        else
            if (_4739)
                _4740 <= _4546;
    end
    assign _4732 = _4556 == _3199;
    assign _4733 = _4553 & _4732;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4734 <= _502;
        else
            if (_4733)
                _4734 <= _4546;
    end
    assign _4726 = _4556 == _3193;
    assign _4727 = _4553 & _4726;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4728 <= _502;
        else
            if (_4727)
                _4728 <= _4546;
    end
    assign _4720 = _4556 == _3187;
    assign _4721 = _4553 & _4720;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4722 <= _502;
        else
            if (_4721)
                _4722 <= _4546;
    end
    assign _4714 = _4556 == _3181;
    assign _4715 = _4553 & _4714;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4716 <= _502;
        else
            if (_4715)
                _4716 <= _4546;
    end
    assign _4708 = _4556 == _3175;
    assign _4709 = _4553 & _4708;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4710 <= _502;
        else
            if (_4709)
                _4710 <= _4546;
    end
    assign _4702 = _4556 == _3169;
    assign _4703 = _4553 & _4702;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4704 <= _502;
        else
            if (_4703)
                _4704 <= _4546;
    end
    assign _4696 = _4556 == _3163;
    assign _4697 = _4553 & _4696;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4698 <= _502;
        else
            if (_4697)
                _4698 <= _4546;
    end
    assign _4690 = _4556 == _3157;
    assign _4691 = _4553 & _4690;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4692 <= _502;
        else
            if (_4691)
                _4692 <= _4546;
    end
    assign _4684 = _4556 == _3151;
    assign _4685 = _4553 & _4684;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4686 <= _502;
        else
            if (_4685)
                _4686 <= _4546;
    end
    assign _4678 = _4556 == _3145;
    assign _4679 = _4553 & _4678;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4680 <= _502;
        else
            if (_4679)
                _4680 <= _4546;
    end
    assign _4672 = _4556 == _3139;
    assign _4673 = _4553 & _4672;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4674 <= _502;
        else
            if (_4673)
                _4674 <= _4546;
    end
    assign _4666 = _4556 == _3133;
    assign _4667 = _4553 & _4666;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4668 <= _502;
        else
            if (_4667)
                _4668 <= _4546;
    end
    assign _4660 = _4556 == _3127;
    assign _4661 = _4553 & _4660;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4662 <= _502;
        else
            if (_4661)
                _4662 <= _4546;
    end
    assign _4654 = _4556 == _3121;
    assign _4655 = _4553 & _4654;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4656 <= _502;
        else
            if (_4655)
                _4656 <= _4546;
    end
    assign _4648 = _4556 == _3115;
    assign _4649 = _4553 & _4648;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4650 <= _502;
        else
            if (_4649)
                _4650 <= _4546;
    end
    assign _4642 = _4556 == _3109;
    assign _4643 = _4553 & _4642;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4644 <= _502;
        else
            if (_4643)
                _4644 <= _4546;
    end
    assign _4636 = _4556 == _3103;
    assign _4637 = _4553 & _4636;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4638 <= _502;
        else
            if (_4637)
                _4638 <= _4546;
    end
    assign _4630 = _4556 == _3097;
    assign _4631 = _4553 & _4630;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4632 <= _502;
        else
            if (_4631)
                _4632 <= _4546;
    end
    assign _4624 = _4556 == _3091;
    assign _4625 = _4553 & _4624;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4626 <= _502;
        else
            if (_4625)
                _4626 <= _4546;
    end
    assign _4618 = _4556 == _3085;
    assign _4619 = _4553 & _4618;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4620 <= _502;
        else
            if (_4619)
                _4620 <= _4546;
    end
    assign _4612 = _4556 == _3079;
    assign _4613 = _4553 & _4612;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4614 <= _502;
        else
            if (_4613)
                _4614 <= _4546;
    end
    assign _4606 = _4556 == _3073;
    assign _4607 = _4553 & _4606;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4608 <= _502;
        else
            if (_4607)
                _4608 <= _4546;
    end
    assign _4600 = _4556 == _3067;
    assign _4601 = _4553 & _4600;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4602 <= _502;
        else
            if (_4601)
                _4602 <= _4546;
    end
    assign _4594 = _4556 == _3061;
    assign _4595 = _4553 & _4594;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4596 <= _502;
        else
            if (_4595)
                _4596 <= _4546;
    end
    assign _4588 = _4556 == _3055;
    assign _4589 = _4553 & _4588;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4590 <= _502;
        else
            if (_4589)
                _4590 <= _4546;
    end
    assign _4582 = _4556 == _3049;
    assign _4583 = _4553 & _4582;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4584 <= _502;
        else
            if (_4583)
                _4584 <= _4546;
    end
    assign _4576 = _4556 == _3043;
    assign _4577 = _4553 & _4576;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4578 <= _502;
        else
            if (_4577)
                _4578 <= _4546;
    end
    assign _4570 = _4556 == _3037;
    assign _4571 = _4553 & _4570;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4572 <= _502;
        else
            if (_4571)
                _4572 <= _4546;
    end
    assign _4564 = _4556 == _3031;
    assign _4565 = _4553 & _4564;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4566 <= _502;
        else
            if (_4565)
                _4566 <= _4546;
    end
    assign _6148 = _4556 + _3031;
    assign _6149 = _4553 ? _6148 : _4556;
    assign _237 = _6149;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4556 <= _3025;
        else
            _4556 <= _237;
    end
    assign _4558 = _4556 == _3025;
    assign _4559 = _4553 & _4558;
    assign _6157 = _6156 ? g_byte_0 : _6154;
    assign _6155 = _6151 ? g_byte_0 : _6154;
    assign _6158 = _3816 ? _6157 : _6155;
    assign _238 = _6158;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6154 <= _1572;
        else
            _6154 <= _238;
    end
    assign _6281 = _3809 ? _6154 : g_byte_0;
    assign _6166 = _6165 ? f_eng_d : _6163;
    assign _6164 = _6160 ? f_eng_d : _6163;
    assign _6167 = _3878 ? _6166 : _6164;
    assign _6168 = _245 ? _6163 : _6167;
    assign _239 = _6168;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6163 <= _1572;
        else
            _6163 <= _239;
    end
    assign _4526 = f_rx_sr[0:0];
    assign _4528 = { _4526,
                     _1559 };
    assign _4524 = f_rx_sr[7:7];
    assign _4525 = { _1559,
                     _4524 };
    assign _4529 = f_rx_msb ? _4528 : _4525;
    assign _4519 = f_rx_sr[1:0];
    assign _4521 = { _4519,
                     _7854 };
    assign _4517 = f_rx_sr[7:6];
    assign _4518 = { _7854,
                     _4517 };
    assign _4522 = f_rx_msb ? _4521 : _4518;
    assign _4512 = f_rx_sr[2:0];
    assign _4514 = { _4512,
                     _3025 };
    assign _4510 = f_rx_sr[7:5];
    assign _4511 = { _3025,
                     _4510 };
    assign _4515 = f_rx_msb ? _4514 : _4511;
    assign _4505 = f_rx_sr[3:0];
    assign _4507 = { _4505,
                     _2509 };
    assign _4503 = f_rx_sr[7:4];
    assign _4504 = { _2509,
                     _4503 };
    assign _4508 = f_rx_msb ? _4507 : _4504;
    assign _4498 = f_rx_sr[4:0];
    assign _4500 = { _4498,
                     _1345 };
    assign _4496 = f_rx_sr[7:3];
    assign _4497 = { _1345,
                     _4496 };
    assign _4501 = f_rx_msb ? _4500 : _4497;
    assign _4491 = f_rx_sr[5:0];
    assign _4493 = { _4491,
                     _2870 };
    assign _4489 = f_rx_sr[7:2];
    assign _4490 = { _2870,
                     _4489 };
    assign _4494 = f_rx_msb ? _4493 : _4490;
    assign _4484 = f_rx_sr[6:0];
    assign _4486 = { _4484,
                     _1337 };
    assign _4482 = f_rx_sr[7:1];
    assign _4483 = { _1337,
                     _4482 };
    assign _4487 = f_rx_msb ? _4486 : _4483;
    assign _6172 = f_a_rx_op == _1564;
    assign _6174 = _6172 ? _3996 : f_rx_msb;
    assign _6170 = f_a_rx_op == _1563;
    assign _6176 = _6170 ? _1337 : _6174;
    assign _6177 = f_act_en ? _6176 : f_rx_msb;
    assign _240 = _6177;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_rx_msb <= _1337;
        else
            f_rx_msb <= _240;
    end
    assign _4480 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4475 = f_rx_n[2:0];
    assign _4476 = _1345 - _4475;
    always @* begin
        case (_4476)
        0:
            _4530 = _4480;
        1:
            _4530 = _4487;
        2:
            _4530 = _4494;
        3:
            _4530 = _4501;
        4:
            _4530 = _4508;
        5:
            _4530 = _4515;
        6:
            _4530 = _4522;
        default:
            _4530 = _4529;
        endcase
    end
    assign _6224 = _6206[3:0];
    assign _6223 = f_rx_sr[3:0];
    assign _6225 = { _6223,
                     _6224 };
    assign _6221 = _6206[1:0];
    assign _6220 = f_rx_sr[5:0];
    assign _6222 = { _6220,
                     _6221 };
    assign _6218 = _6206[0:0];
    assign _6217 = f_rx_sr[6:0];
    assign _6219 = { _6217,
                     _6218 };
    always @* begin
        case (_6185)
        0:
            _6226 = _6219;
        1:
            _6226 = _6222;
        2:
            _6226 = _6225;
        default:
            _6226 = _6206;
        endcase
    end
    assign _6214 = f_rx_sr[7:4];
    assign _6213 = _6206[3:0];
    assign _6215 = { _6213,
                     _6214 };
    assign _6211 = f_rx_sr[7:2];
    assign _6210 = _6206[1:0];
    assign _6212 = { _6210,
                     _6211 };
    assign _6208 = f_rx_sr[7:1];
    always @* begin
        case (_6185)
        0:
            _6205 = _2727;
        1:
            _6205 = _2728;
        2:
            _6205 = _2729;
        default:
            _6205 = _1570;
        endcase
    end
    assign _6198 = _6196[7:4];
    assign _6199 = { _2509,
                     _6198 };
    assign _6194 = _6192[7:2];
    assign _6195 = { _2870,
                     _6194 };
    assign _6190 = _408[7:1];
    assign _6191 = { _1337,
                     _6190 };
    assign _6188 = f_w_rx_pin[0:0];
    assign _6192 = _6188 ? _6191 : _408;
    assign _6187 = f_w_rx_pin[1:1];
    assign _6196 = _6187 ? _6195 : _6192;
    assign _6186 = f_w_rx_pin[2:2];
    assign _6200 = _6186 ? _6199 : _6196;
    assign _6206 = _6200 & _6205;
    assign _6207 = _6206[0:0];
    assign _6209 = { _6207,
                     _6208 };
    always @* begin
        case (_6185)
        0:
            _6216 = _6209;
        1:
            _6216 = _6212;
        2:
            _6216 = _6215;
        default:
            _6216 = _6206;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6227 = f_rx_sr;
        1:
            _6227 = _6216;
        2:
            _6227 = _6226;
        default:
            _6227 = f_rx_sr;
        endcase
    end
    assign _6228 = f_act_en ? _6227 : f_rx_sr;
    assign _241 = _6228;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_rx_sr <= _1572;
        else
            f_rx_sr <= _241;
    end
    assign _4531 = f_partial ? _4530 : f_rx_sr;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_eng_d <= _1572;
        else
            f_eng_d <= _4531;
    end
    assign _6165 = f_eng_wait & f_eng_push;
    assign _6271 = _6165 ? f_eng_wait : _1337;
    assign _6159 = ~ f_eng_wait;
    assign _6160 = _6159 & f_eng_push;
    assign _6269 = _6160 ? _3996 : f_eng_wait;
    assign _6258 = _6256[3:0];
    assign _6184 = _6180[4:3];
    assign _6241 = _1550[4:0];
    assign _6237 = _1620[3:0];
    assign _6239 = _6237 == _2449;
    assign _6234 = _1620[4:4];
    assign _6235 = ~ _6234;
    assign _6232 = _1620[5:5];
    assign _6230 = _1534 == _1345;
    assign _6231 = _1533 & _6230;
    assign _6233 = _6231 & _6232;
    assign _6236 = _6233 & _6235;
    assign _6240 = _6236 & _6239;
    assign _6242 = _6240 ? _6241 : _6180;
    assign _242 = _6242;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6180 <= _3025;
        else
            _6180 <= _242;
    end
    assign _6181 = _6180[2:0];
    assign _6182 = f_w_rx_pin == _6181;
    assign _6185 = _6182 ? _6184 : _2870;
    always @* begin
        case (_6185)
        0:
            _6255 = _3031;
        1:
            _6255 = _3037;
        2:
            _6255 = _3049;
        default:
            _6255 = _3073;
        endcase
    end
    assign _6250 = { gnd,
                     f_rx_n };
    assign _6256 = _6250 + _6255;
    assign _6257 = _3073 < _6256;
    assign _6260 = _6257 ? _2469 : _6258;
    assign _6246 = f_a_rx_op == _1622;
    assign _6248 = _6246 ? _2509 : f_rx_n;
    assign _6244 = f_a_rx_op == _1564;
    assign _6261 = _6244 ? _6260 : _6248;
    assign _6243 = f_a_rx_op == _1563;
    assign _6262 = _6243 ? _6260 : _6261;
    assign _6263 = f_act_en ? _6262 : f_rx_n;
    assign _243 = _6263;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_rx_n <= _2509;
        else
            f_rx_n <= _243;
    end
    assign _3865 = f_rx_n == _2509;
    assign _3866 = ~ _3865;
    assign _2723 = _913[102:100];
    assign _2722 = _907[102:100];
    assign _2721 = _901[102:100];
    assign _2720 = _401[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2720;
        1:
            f_w_rx_pin = _2721;
        2:
            f_w_rx_pin = _2722;
        default:
            f_w_rx_pin = _2723;
        endcase
    end
    assign _3858 = f_w_rx_pin[0:0];
    assign _3857 = ~ f_entry_now;
    assign f_partial = _3857 & _3858;
    assign _3860 = ~ f_partial;
    assign _3867 = _3860 | _3866;
    assign _2715 = _913[97:96];
    assign _2714 = _907[97:96];
    assign _2713 = _901[97:96];
    assign _2712 = _401[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2712;
        1:
            f_w_rx_op = _2713;
        2:
            f_w_rx_op = _2714;
        default:
            f_w_rx_op = _2715;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2870 : f_w_rx_op;
    assign _3855 = f_a_rx_op == _1622;
    assign _3856 = f_act_en & _3855;
    assign _3868 = _3856 & _3867;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_eng_push <= _1337;
        else
            f_eng_push <= _3868;
    end
    assign _3877 = f_eng_wait | f_eng_push;
    assign _3874 = _3809 | _3812;
    assign _3875 = ~ _3874;
    assign _3873 = ~ _3773;
    assign _3876 = _3873 & _3875;
    assign _3878 = _3876 & _3877;
    assign _6272 = _3878 ? _6271 : _6269;
    assign _5268 = _1483[6:6];
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6266 <= _1337;
        else
            _6266 <= f_viol_now;
    end
    assign _244 = _6266;
    assign _6267 = _244 & _5268;
    assign _245 = _6267;
    assign _6274 = _245 ? _1337 : _6272;
    assign _246 = _6274;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_eng_wait <= _1337;
        else
            f_eng_wait <= _246;
    end
    assign _6280 = f_eng_wait ? _6163 : f_eng_d;
    assign _6156 = _3809 & _3812;
    assign _6278 = _6156 ? _3809 : _1337;
    assign _3810 = _1943 & _1685;
    assign _3811 = ~ _3810;
    assign _1980 = ~ g_rx_push;
    assign _1974 = g_bitpos_0 + _3719;
    assign _1969 = ~ _1891;
    assign g_tx_bit_0 = _1959 & _1967;
    assign _1970 = g_tx_bit_0 & _1969;
    assign _1971 = _1970 & g_data_left_0;
    assign _1972 = _1927 | _1971;
    assign _1975 = _1972 ? _1974 : g_bitpos_0;
    assign _1977 = _1975 == _1345;
    assign _1978 = ~ _1977;
    assign _1939 = _1938 & _1685;
    assign _1979 = _1939 & _1978;
    assign _1981 = _1979 & _1980;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1984 <= _1337;
        else
            _1984 <= _1981;
    end
    assign _1932 = g_bitpos_0 == _3755;
    assign g_rx_push = _1927 & _1932;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_push_r <= _1337;
        else
            g_push_r <= g_rx_push;
    end
    assign _1985 = g_push_r | _1984;
    assign _3812 = _1985 & _3811;
    assign _6150 = ~ _3809;
    assign _6151 = _6150 & _3812;
    assign _6276 = _6151 ? _3996 : _3809;
    assign _6279 = _3816 ? _6278 : _6276;
    assign _247 = _6279;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _3809 <= _1337;
        else
            _3809 <= _247;
    end
    assign _3815 = _3809 | _3812;
    assign _3814 = ~ _3773;
    assign _3816 = _3814 & _3815;
    assign _6282 = _3816 ? _6281 : _6280;
    assign _6283 = _3773 ? g_byte : _6282;
    assign _248 = _6283;
    assign _249 = _248;
    assign _4545 = { gnd,
                     _249 };
    assign _6284 = _5716 ? _1550 : _4543;
    assign _250 = _6284;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4543 <= _1572;
        else
            _4543 <= _250;
    end
    assign _6285 = _1620[15:15];
    assign _5715 = _1534 == _3737;
    assign _5716 = _1533 & _5715;
    assign _6286 = _5716 ? _6285 : _4540;
    assign _251 = _6286;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4540 <= _1337;
        else
            _4540 <= _251;
    end
    assign _4544 = { _4540,
                     _4543 };
    assign _4546 = _287 ? _4545 : _4544;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4560 <= _502;
        else
            if (_4559)
                _4560 <= _4546;
    end
    assign _6292 = _4537 + _3031;
    assign _6289 = ~ f_tx_empty;
    assign _3987 = ~ _1685;
    assign _3988 = _1943 & _3987;
    assign _3989 = ~ _3988;
    assign _3990 = _3986 & _3989;
    assign _3971 = ~ _2082;
    assign _3972 = _2337 & _3971;
    assign _3973 = ~ _3972;
    assign _3974 = _3970 & _3973;
    assign _3991 = _3974 | _3990;
    assign _3956 = f_a_tx_op == _1564;
    assign _3950 = _2679[28:27];
    assign _3949 = _499[28:27];
    assign _3951 = _2015 ? _3950 : _3949;
    assign _3947 = _913[95:94];
    assign _3946 = _907[95:94];
    assign _3945 = _901[95:94];
    assign _3944 = _401[95:94];
    always @* begin
        case (f_winner)
        0:
            _3948 = _3944;
        1:
            _3948 = _3945;
        2:
            _3948 = _3946;
        default:
            _3948 = _3947;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3951 : _3948;
    assign _3954 = f_a_tx_op == _1563;
    assign _3957 = _3954 | _3956;
    assign _6287 = f_act_en & _3957;
    assign _6288 = _6287 | _3991;
    assign _252 = _6288;
    assign _6290 = _252 & _6289;
    assign _6293 = _6290 ? _6292 : _4537;
    assign _253 = _6293;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4537 <= _3025;
        else
            _4537 <= _253;
    end
    always @* begin
        case (_4537)
        0:
            _4747 = _4560;
        1:
            _4747 = _4566;
        2:
            _4747 = _4572;
        3:
            _4747 = _4578;
        4:
            _4747 = _4584;
        5:
            _4747 = _4590;
        6:
            _4747 = _4596;
        7:
            _4747 = _4602;
        8:
            _4747 = _4608;
        9:
            _4747 = _4614;
        10:
            _4747 = _4620;
        11:
            _4747 = _4626;
        12:
            _4747 = _4632;
        13:
            _4747 = _4638;
        14:
            _4747 = _4644;
        15:
            _4747 = _4650;
        16:
            _4747 = _4656;
        17:
            _4747 = _4662;
        18:
            _4747 = _4668;
        19:
            _4747 = _4674;
        20:
            _4747 = _4680;
        21:
            _4747 = _4686;
        22:
            _4747 = _4692;
        23:
            _4747 = _4698;
        24:
            _4747 = _4704;
        25:
            _4747 = _4710;
        26:
            _4747 = _4716;
        27:
            _4747 = _4722;
        28:
            _4747 = _4728;
        29:
            _4747 = _4734;
        30:
            _4747 = _4740;
        default:
            _4747 = _4746;
        endcase
    end
    assign _4748 = _4747[7:0];
    assign _5724 = ~ _2082;
    assign _5725 = _2337 & _5724;
    assign _5726 = _5725 ? _236 : _4748;
    assign _254 = _2530;
    assign _3967 = ~ _254;
    assign _3965 = ~ _2082;
    assign _3966 = _2337 & _3965;
    assign _3968 = _3966 ? _3967 : f_tx_empty;
    assign _5728 = _3968 ? _1570 : _5726;
    assign _6300 = g_byte[7:1];
    assign _6301 = { _4063,
                     _6300 };
    assign _6298 = g_byte[6:0];
    assign _6299 = { _6298,
                     _4063 };
    assign _6302 = _5723 ? _6301 : _6299;
    assign _6303 = _2321 ? _6302 : _6297;
    assign _6304 = _2308 ? _6303 : _6297;
    assign _6305 = _2286 ? _6304 : _6297;
    assign _6306 = _4072 ? _6297 : _6305;
    assign _6294 = g_data_left ? _5729 : g_byte;
    assign _6295 = _2285 ? g_byte : _6294;
    assign _6296 = _2361 ? _6295 : g_byte;
    assign _6297 = _2353 ? _6296 : g_byte;
    assign _6307 = _2272 ? _6306 : _6297;
    assign _255 = _6307;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_byte <= _1572;
        else
            g_byte <= _255;
    end
    assign _5729 = _3963 ? _5728 : g_byte;
    assign _5730 = _5729[0:0];
    assign _5738 = { _5730,
                     _5731,
                     _5732,
                     _5733,
                     _5734,
                     _5735,
                     _5736,
                     _5737 };
    assign _5723 = _2081[5:5];
    assign _5739 = _5723 ? _5729 : _5738;
    assign _5740 = _5739[0:0];
    assign _6315 = g_bitpos + _3719;
    assign _6316 = _2321 ? _6315 : _6313;
    assign _6317 = _2308 ? _6316 : _6313;
    assign _6318 = _2286 ? _6317 : _6313;
    assign _6319 = _4072 ? _6313 : _6318;
    assign _6309 = g_bitpos + _3719;
    assign _6310 = g_data_left ? _6309 : g_bitpos;
    assign _6311 = _2285 ? g_bitpos : _6310;
    assign _6312 = _2361 ? _6311 : g_bitpos;
    assign _6313 = _2353 ? _6312 : g_bitpos;
    assign _6320 = _2272 ? _6319 : _6313;
    assign _6322 = _4024 ? _1345 : _6320;
    assign _256 = _6322;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_bitpos <= _1345;
        else
            g_bitpos <= _256;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5748 = _5740;
        1:
            _5748 = _5741;
        2:
            _5748 = _5742;
        3:
            _5748 = _5743;
        4:
            _5748 = _5744;
        5:
            _5748 = _5745;
        6:
            _5748 = _5746;
        default:
            _5748 = _5747;
        endcase
    end
    assign _5201 = _2081[7:7];
    assign _6333 = _324[0:0];
    assign _6334 = ~ _6333;
    assign _6329 = _1620[4:0];
    assign _6331 = _6329 == _3097;
    assign _6326 = _1620[5:5];
    assign _6328 = _6326 == _1337;
    assign _6332 = _6328 & _6331;
    assign _6335 = _6332 & _6334;
    assign _6336 = _6335 ? _1550 : _6325;
    assign _6337 = _4239 ? _6336 : _6325;
    assign _257 = _6337;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6325 <= _1572;
        else
            _6325 <= _257;
    end
    assign _6348 = _324[0:0];
    assign _6349 = ~ _6348;
    assign _6344 = _1620[4:0];
    assign _6346 = _6344 == _3103;
    assign _6341 = _1620[5:5];
    assign _6343 = _6341 == _1337;
    assign _6347 = _6343 & _6346;
    assign _6350 = _6347 & _6349;
    assign _6351 = _6350 ? _1550 : _6340;
    assign _6352 = _4239 ? _6351 : _6340;
    assign _258 = _6352;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6340 <= _1572;
        else
            _6340 <= _258;
    end
    assign _6363 = _324[0:0];
    assign _6364 = ~ _6363;
    assign _6359 = _1620[4:0];
    assign _6361 = _6359 == _3109;
    assign _6356 = _1620[5:5];
    assign _6358 = _6356 == _1337;
    assign _6362 = _6358 & _6361;
    assign _6365 = _6362 & _6364;
    assign _6366 = _6365 ? _1550 : _6355;
    assign _6367 = _4239 ? _6366 : _6355;
    assign _259 = _6367;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6355 <= _1572;
        else
            _6355 <= _259;
    end
    assign _6378 = _324[0:0];
    assign _6379 = ~ _6378;
    assign _6374 = _1620[4:0];
    assign _6376 = _6374 == _3115;
    assign _6371 = _1620[5:5];
    assign _6373 = _6371 == _1337;
    assign _6377 = _6373 & _6376;
    assign _6380 = _6377 & _6379;
    assign _6381 = _6380 ? _1550 : _6370;
    assign _6382 = _4239 ? _6381 : _6370;
    assign _260 = _6382;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6370 <= _1572;
        else
            _6370 <= _260;
    end
    assign _6543 = { _6370,
                     _6355,
                     _6340,
                     _6325 };
    assign _6536 = g_crc[30:0];
    assign _6538 = { _6536,
                     _1337 };
    assign _6529 = g_crc[31:31];
    assign _6530 = _4063 ^ _6529;
    assign _6532 = _6530 ? _6509 : _1539;
    assign _6526 = g_crc[30:0];
    assign _6528 = { _6526,
                     _1337 };
    assign _6533 = _6528 ^ _6532;
    assign _6390 = _324[0:0];
    assign _6391 = ~ _6390;
    assign _6386 = _1620[4:0];
    assign _6388 = _6386 == _3157;
    assign _6383 = _1620[5:5];
    assign _6385 = _6383 == _1337;
    assign _6389 = _6385 & _6388;
    assign _6392 = _6389 & _6391;
    assign _6393 = _6392 ? _1550 : _5911;
    assign _6394 = _4239 ? _6393 : _5911;
    assign _261 = _6394;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5911 <= _1572;
        else
            _5911 <= _261;
    end
    assign _5912 = _5911[5:0];
    assign _6522 = g_cnt[5:0];
    assign _6523 = _6522 < _5912;
    assign _6524 = ~ _6523;
    assign _6517 = g_cnt[15:6];
    assign _6519 = _6517 == _1349;
    assign _6520 = ~ _6519;
    assign _6402 = _324[0:0];
    assign _6403 = ~ _6402;
    assign _6398 = _1620[4:0];
    assign _6400 = _6398 == _3067;
    assign _6395 = _1620[5:5];
    assign _6397 = _6395 == _1337;
    assign _6401 = _6397 & _6400;
    assign _6404 = _6401 & _6403;
    assign _6405 = _6404 ? _1550 : _2316;
    assign _6406 = _4239 ? _6405 : _2316;
    assign _262 = _6406;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2316 <= _1572;
        else
            _2316 <= _262;
    end
    assign _5107 = _2316[6:6];
    assign _6516 = ~ _5107;
    assign _6521 = _6516 | _6520;
    assign _6525 = _6521 | _6524;
    assign _6534 = _6525 ? _6533 : _6515;
    assign _6535 = _2308 ? _6534 : _6515;
    assign _6417 = _324[0:0];
    assign _6418 = ~ _6417;
    assign _6413 = _1620[4:0];
    assign _6415 = _6413 == _3061;
    assign _6410 = _1620[5:5];
    assign _6412 = _6410 == _1337;
    assign _6416 = _6412 & _6415;
    assign _6419 = _6416 & _6418;
    assign _6420 = _6419 ? _1550 : _6409;
    assign _6421 = _4239 ? _6420 : _6409;
    assign _263 = _6421;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6409 <= _1572;
        else
            _6409 <= _263;
    end
    assign _6436 = _6409[5:0];
    assign _6431 = g_left - _5080;
    assign _6432 = _5196 ? _6431 : _6429;
    assign _6433 = _2286 ? _6432 : _6429;
    assign _6434 = _4072 ? _6429 : _6433;
    assign _6425 = g_left - _5080;
    assign _6426 = g_data_left ? g_left : _6425;
    assign _6427 = _2285 ? g_left : _6426;
    assign _6428 = _2361 ? _6427 : g_left;
    assign _6429 = _2353 ? _6428 : g_left;
    assign _6435 = _2272 ? _6434 : _6429;
    assign _6437 = _6423 ? _6436 : _6435;
    assign _6439 = _4024 ? _7854 : _6437;
    assign _264 = _6439;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_left <= _7854;
        else
            g_left <= _264;
    end
    assign _2359 = g_left == _7854;
    assign _2360 = ~ _2359;
    assign _5194 = ~ g_data_left;
    assign _5193 = _2272 & _2286;
    assign _5195 = _5193 & _5194;
    assign _5196 = _5195 & _2360;
    assign _6539 = _5196 ? _6538 : _6535;
    assign _2286 = ~ _2285;
    assign _6540 = _2286 ? _6539 : _6515;
    assign _6541 = _4072 ? _6515 : _6540;
    assign _6450 = _324[0:0];
    assign _6451 = ~ _6450;
    assign _6446 = _1620[4:0];
    assign _6448 = _6446 == _3073;
    assign _6443 = _1620[5:5];
    assign _6445 = _6443 == _1337;
    assign _6449 = _6445 & _6448;
    assign _6452 = _6449 & _6451;
    assign _6453 = _6452 ? _1550 : _6442;
    assign _6454 = _4239 ? _6453 : _6442;
    assign _265 = _6454;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6442 <= _1572;
        else
            _6442 <= _265;
    end
    assign _6465 = _324[0:0];
    assign _6466 = ~ _6465;
    assign _6461 = _1620[4:0];
    assign _6463 = _6461 == _3079;
    assign _6458 = _1620[5:5];
    assign _6460 = _6458 == _1337;
    assign _6464 = _6460 & _6463;
    assign _6467 = _6464 & _6466;
    assign _6468 = _6467 ? _1550 : _6457;
    assign _6469 = _4239 ? _6468 : _6457;
    assign _266 = _6469;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6457 <= _1572;
        else
            _6457 <= _266;
    end
    assign _6480 = _324[0:0];
    assign _6481 = ~ _6480;
    assign _6476 = _1620[4:0];
    assign _6478 = _6476 == _3085;
    assign _6473 = _1620[5:5];
    assign _6475 = _6473 == _1337;
    assign _6479 = _6475 & _6478;
    assign _6482 = _6479 & _6481;
    assign _6483 = _6482 ? _1550 : _6472;
    assign _6484 = _4239 ? _6483 : _6472;
    assign _267 = _6484;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6472 <= _1572;
        else
            _6472 <= _267;
    end
    assign _6495 = _324[0:0];
    assign _6496 = ~ _6495;
    assign _6491 = _1620[4:0];
    assign _6493 = _6491 == _3091;
    assign _6488 = _1620[5:5];
    assign _6490 = _6488 == _1337;
    assign _6494 = _6490 & _6493;
    assign _6497 = _6494 & _6496;
    assign _6498 = _6497 ? _1550 : _6487;
    assign _6499 = _4239 ? _6498 : _6487;
    assign _268 = _6499;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6487 <= _1572;
        else
            _6487 <= _268;
    end
    assign _6509 = { _6487,
                     _6472,
                     _6457,
                     _6442 };
    assign _6506 = g_crc[31:31];
    assign _6507 = _5750 ^ _6506;
    assign _6510 = _6507 ? _6509 : _1539;
    assign _6503 = g_crc[30:0];
    assign _6505 = { _6503,
                     _1337 };
    assign _6511 = _6505 ^ _6510;
    assign _6500 = g_crc[30:0];
    assign _6502 = { _6500,
                     _1337 };
    assign _6512 = g_data_left ? _6511 : _6502;
    assign _6513 = _2285 ? g_crc : _6512;
    assign _6514 = _2361 ? _6513 : g_crc;
    assign _6515 = _2353 ? _6514 : g_crc;
    assign _6542 = _2272 ? _6541 : _6515;
    assign _6544 = _4024 ? _6543 : _6542;
    assign _6546 = _3781 ? _1539 : _6544;
    assign _269 = _6546;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_crc <= _1539;
        else
            g_crc <= _269;
    end
    assign _5200 = g_crc[31:31];
    assign _5202 = _5200 ^ _5201;
    assign _5749 = g_data_left ? _5748 : _5202;
    assign _5750 = _2285 ? _4069 : _5749;
    assign _6547 = _2361 ? _5750 : g_last;
    assign _6548 = _2353 ? _6547 : g_last;
    assign _6550 = _2272 ? _6549 : _6548;
    assign _6552 = _4024 ? _3996 : _6550;
    assign _270 = _6552;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_last <= vdd;
        else
            g_last <= _270;
    end
    assign _4068 = ~ g_last;
    assign _4065 = _2276 == _1563;
    assign _4069 = _4065 ? _4068 : gnd;
    assign _6554 = _2110 == _1563;
    assign _6555 = _6554 ? _2100 : g_prev;
    assign _6556 = _2272 ? _6555 : g_prev;
    assign _6558 = _4024 ? _3996 : _6556;
    assign _271 = _6558;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_prev <= vdd;
        else
            g_prev <= _271;
    end
    assign _4062 = _2100 == g_prev;
    assign _6559 = _2199 ? _2100 : _4058;
    assign _6560 = _2272 ? _4058 : _6559;
    assign _272 = _6560;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4058 <= _1337;
        else
            _4058 <= _272;
    end
    assign _4054 = ~ _2199;
    assign _6562 = _2199 ? _3996 : _4052;
    assign _6564 = _2272 ? _1337 : _6562;
    assign _6566 = _4024 ? _1337 : _6564;
    assign _273 = _6566;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4052 <= _1337;
        else
            _4052 <= _273;
    end
    assign _4048 = ~ _2084;
    assign _4049 = _2112 & _4048;
    assign _4053 = _4049 & _4052;
    assign _4055 = _4053 & _4054;
    assign _4059 = _4055 ? _4058 : _2100;
    assign _4047 = _2110 == _1563;
    assign _4063 = _4047 ? _4062 : _4059;
    assign _4070 = _4063 == _4069;
    assign _4071 = ~ _4070;
    assign _4072 = _2285 & _4071;
    assign _6577 = _4072 ? _6572 : _6576;
    assign _6568 = g_cnt + _7437;
    assign _6569 = g_data_left ? _6568 : g_cnt;
    assign _6570 = _2285 ? g_cnt : _6569;
    assign _6571 = _2361 ? _6570 : g_cnt;
    assign _6572 = _2353 ? _6571 : g_cnt;
    assign _6578 = _2272 ? _6577 : _6572;
    assign _6580 = _4024 ? _1463 : _6578;
    assign _274 = _6580;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_cnt <= _1463;
        else
            g_cnt <= _274;
    end
    assign g_data_left = g_cnt < _2306;
    assign _2354 = _2285 | g_data_left;
    assign _2361 = _2354 | _2360;
    assign _6597 = _2361 ? _6596 : g_run;
    assign _6598 = _2353 ? _6597 : g_run;
    assign _6616 = _2272 ? _6615 : _6598;
    assign _6618 = _4024 ? _1345 : _6616;
    assign _275 = _6618;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_run <= _1345;
        else
            g_run <= _275;
    end
    assign _2284 = g_run == _2283;
    assign _6626 = _324[0:0];
    assign _6627 = ~ _6626;
    assign _6622 = _1620[4:0];
    assign _6624 = _6622 == _3055;
    assign _6619 = _1620[5:5];
    assign _6621 = _6619 == _1337;
    assign _6625 = _6621 & _6624;
    assign _6628 = _6625 & _6627;
    assign _6629 = _6628 ? _1550 : _2275;
    assign _6630 = _4239 ? _6629 : _2275;
    assign _276 = _6630;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2275 <= _1572;
        else
            _2275 <= _276;
    end
    assign _2276 = _2275[1:0];
    assign _2278 = _2276 == _2870;
    assign _2279 = ~ _2278;
    assign _2285 = _2279 & _2284;
    assign _3959 = ~ _2285;
    assign _3960 = _3959 & g_data_left;
    assign _3963 = _3960 & _3962;
    assign _2268 = ~ _2262;
    assign _2269 = _2265 & _2268;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2265 <= _1337;
        else
            _2265 <= _2262;
    end
    assign _2266 = ~ _2265;
    assign _2258 = _405[7:7];
    assign _2257 = _405[6:6];
    assign _2256 = _405[5:5];
    assign _2255 = _405[4:4];
    assign _2254 = _405[3:3];
    assign _2253 = _405[2:2];
    assign _2252 = _405[1:1];
    assign _2251 = _405[0:0];
    assign _2250 = _2087[2:0];
    always @* begin
        case (_2250)
        0:
            _2259 = _2251;
        1:
            _2259 = _2252;
        2:
            _2259 = _2253;
        3:
            _2259 = _2254;
        4:
            _2259 = _2255;
        5:
            _2259 = _2256;
        6:
            _2259 = _2257;
        default:
            _2259 = _2258;
        endcase
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2262 <= _1337;
        else
            _2262 <= _2259;
    end
    assign _2267 = _2262 & _2266;
    assign _2249 = _2081[2:2];
    assign _2270 = _2249 ? _2269 : _2267;
    assign _2349 = g_ph == _1463;
    assign _2224 = _2199 & _2223;
    assign _2225 = _2224 & g_hoff;
    assign _2346 = ~ _2225;
    assign _2345 = ~ _2219;
    assign _2347 = _2345 & _2346;
    assign _2350 = _2347 & _2349;
    assign _2351 = _2115 ? vdd : _2350;
    assign _2352 = _2084 ? _2270 : _2351;
    assign _2343 = ~ _2082;
    assign _2342 = _2078 | _2341;
    assign _2344 = _2342 & _2343;
    assign _2353 = _2344 & _2352;
    assign _3964 = _2353 & _3963;
    assign _3970 = _3964 & _3969;
    assign _6631 = ~ _2082;
    assign _6632 = _2337 & _6631;
    assign _6633 = _6632 & _3970;
    assign _6637 = _6633 ? _1337 : _6635;
    assign _5495 = _322 == _3719;
    assign _6639 = _5495 ? _1337 : _6637;
    assign _5491 = _322 == _3737;
    assign _5489 = _322 == _3725;
    assign _5492 = _5489 | _5491;
    assign _5493 = _5492 | _2651;
    assign _6641 = _5493 ? _1337 : _6639;
    assign _277 = _6641;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2530 <= _1337;
        else
            _2530 <= _277;
    end
    assign _6643 = _2530 | _6642;
    assign _278 = _6643;
    assign _2338 = ~ _2082;
    assign _2339 = _2337 & _2338;
    assign _2340 = _2109 & _2339;
    assign _2341 = _2340 & _278;
    assign _5793 = _2109 & _2107;
    assign _5792 = _2078 | _802;
    assign _5794 = _5792 | _5793;
    assign _5795 = _5794 | _2341;
    assign _5797 = _5795 & _5796;
    assign _6654 = _5797 ? _6653 : g_ph;
    assign _6656 = _4024 ? _1463 : _6654;
    assign _279 = _6656;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_ph <= _1463;
        else
            g_ph <= _279;
    end
    assign _2220 = g_ph < _2205;
    assign _2150 = _1748[7:7];
    assign _2149 = _1748[6:6];
    assign _2148 = _1748[5:5];
    assign _2147 = _1748[4:4];
    assign _2146 = _1748[3:3];
    assign _2145 = _1748[2:2];
    assign _2144 = _1748[1:1];
    assign _2143 = _1748[0:0];
    always @* begin
        case (_2088)
        0:
            _2151 = _2143;
        1:
            _2151 = _2144;
        2:
            _2151 = _2145;
        3:
            _2151 = _2146;
        4:
            _2151 = _2147;
        5:
            _2151 = _2148;
        6:
            _2151 = _2149;
        default:
            _2151 = _2150;
        endcase
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2154 <= _1337;
        else
            _2154 <= _2151;
    end
    assign _2155 = _2154 == _2100;
    assign _2174 = ~ g_hoff;
    assign _2175 = _2174 & _2155;
    assign _2223 = _2175 ? _2222 : _2220;
    assign _2214 = _2179[17:0];
    assign _2212 = _2179[18:18];
    assign _2213 = ~ _2212;
    assign _2215 = { _2213,
                     _2214 };
    assign _2210 = _2207[17:0];
    assign _2201 = _2126[15:1];
    assign _2202 = { _1337,
                     _2201 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2205 <= _1463;
        else
            _2205 <= _2202;
    end
    assign _2207 = { gnd,
                     _2205,
                     _1563 };
    assign _2208 = _2207[18:18];
    assign _2209 = ~ _2208;
    assign _2211 = { _2209,
                     _2210 };
    assign _2216 = _2211 < _2215;
    assign _6657 = _2216 | _2223;
    assign _6658 = _2199 & _6657;
    assign _6663 = _6658 ? _6662 : _6661;
    assign _6665 = _4024 ? _1337 : _6663;
    assign _280 = _6665;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_hoff <= _1337;
        else
            g_hoff <= _280;
    end
    assign _2157 = g_hoff & _2156;
    assign _2173 = _2157 ? _2172 : _2171;
    assign _2179 = { _2173,
                     _2178,
                     vdd };
    assign _2180 = _2179[18:18];
    assign _2181 = ~ _2180;
    assign _2183 = { _2181,
                     _2182 };
    assign _2138 = _2135[17:0];
    assign _2131 = { _1345,
                     _2126 };
    assign _6673 = _324[0:0];
    assign _6674 = ~ _6673;
    assign _6669 = _1620[4:0];
    assign _6671 = _6669 == _3025;
    assign _6666 = _1620[5:5];
    assign _6668 = _6666 == _1337;
    assign _6672 = _6668 & _6671;
    assign _6675 = _6672 & _6674;
    assign _6676 = _6675 ? _1550 : _2125;
    assign _6677 = _4239 ? _6676 : _2125;
    assign _281 = _6677;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2125 <= _1572;
        else
            _2125 <= _281;
    end
    assign _6685 = _324[0:0];
    assign _6686 = ~ _6685;
    assign _6681 = _1620[4:0];
    assign _6683 = _6681 == _3031;
    assign _6678 = _1620[5:5];
    assign _6680 = _6678 == _1337;
    assign _6684 = _6680 & _6683;
    assign _6687 = _6684 & _6686;
    assign _6688 = _6687 ? _1550 : _2122;
    assign _6689 = _4239 ? _6688 : _2122;
    assign _282 = _6689;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2122 <= _1572;
        else
            _2122 <= _282;
    end
    assign _2126 = { _2122,
                     _2125 };
    assign _2127 = _2126[15:1];
    assign _2129 = { _2870,
                     _2127,
                     _2870 };
    assign _2132 = _2129 - _2131;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2135 <= _1797;
        else
            _2135 <= _2132;
    end
    assign _2136 = _2135[18:18];
    assign _2137 = ~ _2136;
    assign _2139 = { _2137,
                     _2138 };
    assign _2184 = _2139 < _2183;
    assign _2198 = _2184 & _2197;
    assign _802 = g_mode == _1622;
    assign _2117 = _2078 | _802;
    assign _2116 = _2107 & _2112;
    assign _2118 = _2116 & _2117;
    assign _2199 = _2118 & _2198;
    assign _2217 = _2199 & _2216;
    assign _2219 = _2217 & _2218;
    assign _2245 = _2219 ? _2244 : _2243;
    assign _2112 = _2110 == _1564;
    assign _2113 = ~ _2112;
    assign _2109 = g_mode == _1563;
    assign _2114 = _2109 | _2113;
    assign _2106 = ~ _2084;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2103 <= _1337;
        else
            _2103 <= _2100;
    end
    assign _2096 = _405[7:7];
    assign _2095 = _405[6:6];
    assign _2094 = _405[5:5];
    assign _2093 = _405[4:4];
    assign _2092 = _405[3:3];
    assign _2091 = _405[2:2];
    assign _2090 = _405[1:1];
    assign _2089 = _405[0:0];
    assign _6697 = _324[0:0];
    assign _6698 = ~ _6697;
    assign _6693 = _1620[4:0];
    assign _6695 = _6693 == _3049;
    assign _6690 = _1620[5:5];
    assign _6692 = _6690 == _1337;
    assign _6696 = _6692 & _6695;
    assign _6699 = _6696 & _6698;
    assign _6700 = _6699 ? _1550 : _2087;
    assign _6701 = _4239 ? _6700 : _2087;
    assign _283 = _6701;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2087 <= _1572;
        else
            _2087 <= _283;
    end
    assign _2088 = _2087[5:3];
    always @* begin
        case (_2088)
        0:
            _2097 = _2089;
        1:
            _2097 = _2090;
        2:
            _2097 = _2091;
        3:
            _2097 = _2092;
        4:
            _2097 = _2093;
        5:
            _2097 = _2094;
        6:
            _2097 = _2095;
        default:
            _2097 = _2096;
        endcase
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2100 <= _1337;
        else
            _2100 <= _2097;
    end
    assign _2104 = _2100 ^ _2103;
    assign _2105 = _2082 & _2104;
    assign _2107 = _2105 & _2106;
    assign _2115 = _2107 & _2114;
    assign _2248 = _2115 ? _2247 : _2245;
    assign _2271 = _2084 ? _2270 : _2248;
    assign _2110 = _2081[4:3];
    assign _4032 = _2110 == _1564;
    assign _4033 = ~ _4032;
    assign _2084 = _2081[1:1];
    assign _4029 = ~ _2084;
    assign _4027 = _2081[6:6];
    assign _6709 = _324[0:0];
    assign _6710 = ~ _6709;
    assign _6705 = _1620[4:0];
    assign _6707 = _6705 == _3043;
    assign _6702 = _1620[5:5];
    assign _6704 = _6702 == _1337;
    assign _6708 = _6704 & _6707;
    assign _6711 = _6708 & _6710;
    assign _6712 = _6711 ? _1550 : _2081;
    assign _6713 = _4239 ? _6712 : _2081;
    assign _284 = _6713;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2081 <= _1572;
        else
            _2081 <= _284;
    end
    assign _2082 = _2081[0:0];
    assign _4025 = ~ _2082;
    assign _4026 = _2078 & _4025;
    assign _4028 = _4026 & _4027;
    assign _4030 = _4028 & _4029;
    assign _4034 = _4030 & _4033;
    assign _4035 = _4034 & _2271;
    assign _4038 = _4035 & _4037;
    assign _6723 = _4038 ? _2870 : _6721;
    assign _6775 = _2272 ? _6774 : _6723;
    assign _2332 = _322 == _3725;
    assign _6777 = _2332 ? _2870 : _6775;
    assign _6423 = _322 == _3731;
    assign _6784 = _6423 ? _6783 : _6777;
    assign _4024 = _322 == _3719;
    assign _6791 = _4024 ? _6790 : _6784;
    assign _3780 = _322 == _3737;
    assign _3781 = _3780 | _2651;
    assign _6793 = _3781 ? _2870 : _6791;
    assign _285 = _6793;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_mode <= _2870;
        else
            g_mode <= _285;
    end
    assign _2078 = g_mode == _1564;
    assign _2083 = _2078 & _2082;
    assign _2272 = _2083 & _2271;
    assign _2287 = _2272 & _2286;
    assign _2308 = _2287 & g_data_left;
    assign _2321 = _2308 & _2320;
    assign g_rx_push_0 = _2321 & _2326;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_push_r_0 <= _1337;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2379 = g_push_r_0 | _2378;
    assign _3773 = _2379 & _3772;
    assign _5297 = _3773 | _3816;
    assign _6795 = _3918 == _2504;
    assign _6796 = _6795 ? _1550 : _1483;
    assign _6797 = _3916 ? _6796 : _1483;
    assign _286 = _6797;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1483 <= _1572;
        else
            _1483 <= _286;
    end
    assign _3774 = _1483[3:3];
    assign _5298 = _3774 & _5297;
    assign _287 = _5298;
    assign _4551 = _287 | _4550;
    assign _4553 = _4551 & _4552;
    assign _6798 = _4553 ^ _6290;
    assign _6804 = _6798 ? _6803 : _288;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6807 <= _7854;
        else
            _6807 <= _6804;
    end
    assign _288 = _6807;
    assign f_tx_empty = _288 == _7854;
    assign _3981 = ~ _1685;
    assign _3982 = _1943 & _3981;
    assign _3984 = _3982 ? _3983 : f_tx_empty;
    assign _5508 = _3984 ? _1570 : _5506;
    assign _6814 = g_byte_0[7:1];
    assign _6815 = { _4120,
                     _6814 };
    assign _6812 = g_byte_0[6:0];
    assign _6813 = { _6812,
                     _4120 };
    assign _6816 = _5503 ? _6815 : _6813;
    assign _6817 = _1927 ? _6816 : _6811;
    assign _6818 = _1914 ? _6817 : _6811;
    assign _6819 = _1892 ? _6818 : _6811;
    assign _6820 = _4129 ? _6811 : _6819;
    assign _6808 = g_data_left_0 ? _5509 : g_byte_0;
    assign _6809 = _1891 ? g_byte_0 : _6808;
    assign _6810 = _1967 ? _6809 : g_byte_0;
    assign _6811 = _1959 ? _6810 : g_byte_0;
    assign _6821 = _1878 ? _6820 : _6811;
    assign _289 = _6821;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_byte_0 <= _1572;
        else
            g_byte_0 <= _289;
    end
    assign _5509 = _3979 ? _5508 : g_byte_0;
    assign _5510 = _5509[0:0];
    assign _5518 = { _5510,
                     _5511,
                     _5512,
                     _5513,
                     _5514,
                     _5515,
                     _5516,
                     _5517 };
    assign _5503 = _1684[5:5];
    assign _5519 = _5503 ? _5509 : _5518;
    assign _5520 = _5519[0:0];
    assign _6829 = g_bitpos_0 + _3719;
    assign _1923 = _1922[5:0];
    assign _1919 = g_cnt_0[5:0];
    assign _1924 = _1919 < _1923;
    assign _1925 = ~ _1924;
    assign _1915 = g_cnt_0[15:6];
    assign _1917 = _1915 == _1349;
    assign _1918 = ~ _1917;
    assign _1926 = _1918 | _1925;
    assign _1927 = _1914 & _1926;
    assign _6830 = _1927 ? _6829 : _6827;
    assign _6831 = _1914 ? _6830 : _6827;
    assign _6832 = _1892 ? _6831 : _6827;
    assign _6833 = _4129 ? _6827 : _6832;
    assign _6823 = g_bitpos_0 + _3719;
    assign _6824 = g_data_left_0 ? _6823 : g_bitpos_0;
    assign _6825 = _1891 ? g_bitpos_0 : _6824;
    assign _6826 = _1967 ? _6825 : g_bitpos_0;
    assign _6827 = _1959 ? _6826 : g_bitpos_0;
    assign _6834 = _1878 ? _6833 : _6827;
    assign _6836 = _4081 ? _1345 : _6834;
    assign _290 = _6836;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_bitpos_0 <= _1345;
        else
            g_bitpos_0 <= _290;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5528 = _5520;
        1:
            _5528 = _5521;
        2:
            _5528 = _5522;
        3:
            _5528 = _5523;
        4:
            _5528 = _5524;
        5:
            _5528 = _5525;
        6:
            _5528 = _5526;
        default:
            _5528 = _5527;
        endcase
    end
    assign _5061 = _1684[7:7];
    assign _6847 = _324[1:1];
    assign _6848 = ~ _6847;
    assign _6843 = _1620[4:0];
    assign _6845 = _6843 == _3097;
    assign _6840 = _1620[5:5];
    assign _6842 = _6840 == _3996;
    assign _6846 = _6842 & _6845;
    assign _6849 = _6846 & _6848;
    assign _6850 = _6849 ? _1550 : _6839;
    assign _6851 = _4239 ? _6850 : _6839;
    assign _291 = _6851;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6839 <= _1572;
        else
            _6839 <= _291;
    end
    assign _6862 = _324[1:1];
    assign _6863 = ~ _6862;
    assign _6858 = _1620[4:0];
    assign _6860 = _6858 == _3103;
    assign _6855 = _1620[5:5];
    assign _6857 = _6855 == _3996;
    assign _6861 = _6857 & _6860;
    assign _6864 = _6861 & _6863;
    assign _6865 = _6864 ? _1550 : _6854;
    assign _6866 = _4239 ? _6865 : _6854;
    assign _292 = _6866;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6854 <= _1572;
        else
            _6854 <= _292;
    end
    assign _6877 = _324[1:1];
    assign _6878 = ~ _6877;
    assign _6873 = _1620[4:0];
    assign _6875 = _6873 == _3109;
    assign _6870 = _1620[5:5];
    assign _6872 = _6870 == _3996;
    assign _6876 = _6872 & _6875;
    assign _6879 = _6876 & _6878;
    assign _6880 = _6879 ? _1550 : _6869;
    assign _6881 = _4239 ? _6880 : _6869;
    assign _293 = _6881;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6869 <= _1572;
        else
            _6869 <= _293;
    end
    assign _6892 = _324[1:1];
    assign _6893 = ~ _6892;
    assign _6888 = _1620[4:0];
    assign _6890 = _6888 == _3115;
    assign _6885 = _1620[5:5];
    assign _6887 = _6885 == _3996;
    assign _6891 = _6887 & _6890;
    assign _6894 = _6891 & _6893;
    assign _6895 = _6894 ? _1550 : _6884;
    assign _6896 = _4239 ? _6895 : _6884;
    assign _294 = _6896;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6884 <= _1572;
        else
            _6884 <= _294;
    end
    assign _7057 = { _6884,
                     _6869,
                     _6854,
                     _6839 };
    assign _7050 = g_crc_0[30:0];
    assign _7052 = { _7050,
                     _1337 };
    assign _7043 = g_crc_0[31:31];
    assign _7044 = _4120 ^ _7043;
    assign _7046 = _7044 ? _7023 : _1539;
    assign _7040 = g_crc_0[30:0];
    assign _7042 = { _7040,
                     _1337 };
    assign _7047 = _7042 ^ _7046;
    assign _6904 = _324[1:1];
    assign _6905 = ~ _6904;
    assign _6900 = _1620[4:0];
    assign _6902 = _6900 == _3157;
    assign _6897 = _1620[5:5];
    assign _6899 = _6897 == _3996;
    assign _6903 = _6899 & _6902;
    assign _6906 = _6903 & _6905;
    assign _6907 = _6906 ? _1550 : _5691;
    assign _6908 = _4239 ? _6907 : _5691;
    assign _295 = _6908;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _5691 <= _1572;
        else
            _5691 <= _295;
    end
    assign _5692 = _5691[5:0];
    assign _7036 = g_cnt_0[5:0];
    assign _7037 = _7036 < _5692;
    assign _7038 = ~ _7037;
    assign _7031 = g_cnt_0[15:6];
    assign _7033 = _7031 == _1349;
    assign _7034 = ~ _7033;
    assign _6916 = _324[1:1];
    assign _6917 = ~ _6916;
    assign _6912 = _1620[4:0];
    assign _6914 = _6912 == _3067;
    assign _6909 = _1620[5:5];
    assign _6911 = _6909 == _3996;
    assign _6915 = _6911 & _6914;
    assign _6918 = _6915 & _6917;
    assign _6919 = _6918 ? _1550 : _1922;
    assign _6920 = _4239 ? _6919 : _1922;
    assign _296 = _6920;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1922 <= _1572;
        else
            _1922 <= _296;
    end
    assign _4961 = _1922[6:6];
    assign _7030 = ~ _4961;
    assign _7035 = _7030 | _7034;
    assign _7039 = _7035 | _7038;
    assign _7048 = _7039 ? _7047 : _7029;
    assign _1893 = _1878 & _1892;
    assign _1914 = _1893 & g_data_left_0;
    assign _7049 = _1914 ? _7048 : _7029;
    assign _6931 = _324[1:1];
    assign _6932 = ~ _6931;
    assign _6927 = _1620[4:0];
    assign _6929 = _6927 == _3061;
    assign _6924 = _1620[5:5];
    assign _6926 = _6924 == _3996;
    assign _6930 = _6926 & _6929;
    assign _6933 = _6930 & _6932;
    assign _6934 = _6933 ? _1550 : _6923;
    assign _6935 = _4239 ? _6934 : _6923;
    assign _297 = _6935;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6923 <= _1572;
        else
            _6923 <= _297;
    end
    assign _6950 = _6923[5:0];
    assign _6945 = g_left_0 - _5080;
    assign _6946 = _5056 ? _6945 : _6943;
    assign _6947 = _1892 ? _6946 : _6943;
    assign _6948 = _4129 ? _6943 : _6947;
    assign _6939 = g_left_0 - _5080;
    assign _6940 = g_data_left_0 ? g_left_0 : _6939;
    assign _6941 = _1891 ? g_left_0 : _6940;
    assign _6942 = _1967 ? _6941 : g_left_0;
    assign _6943 = _1959 ? _6942 : g_left_0;
    assign _6949 = _1878 ? _6948 : _6943;
    assign _6951 = _6937 ? _6950 : _6949;
    assign _6953 = _4081 ? _7854 : _6951;
    assign _298 = _6953;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_left_0 <= _7854;
        else
            g_left_0 <= _298;
    end
    assign _1965 = g_left_0 == _7854;
    assign _1966 = ~ _1965;
    assign _5054 = ~ g_data_left_0;
    assign _5053 = _1878 & _1892;
    assign _5055 = _5053 & _5054;
    assign _5056 = _5055 & _1966;
    assign _7053 = _5056 ? _7052 : _7049;
    assign _1892 = ~ _1891;
    assign _7054 = _1892 ? _7053 : _7029;
    assign _7055 = _4129 ? _7029 : _7054;
    assign _6964 = _324[1:1];
    assign _6965 = ~ _6964;
    assign _6960 = _1620[4:0];
    assign _6962 = _6960 == _3073;
    assign _6957 = _1620[5:5];
    assign _6959 = _6957 == _3996;
    assign _6963 = _6959 & _6962;
    assign _6966 = _6963 & _6965;
    assign _6967 = _6966 ? _1550 : _6956;
    assign _6968 = _4239 ? _6967 : _6956;
    assign _299 = _6968;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6956 <= _1572;
        else
            _6956 <= _299;
    end
    assign _6979 = _324[1:1];
    assign _6980 = ~ _6979;
    assign _6975 = _1620[4:0];
    assign _6977 = _6975 == _3079;
    assign _6972 = _1620[5:5];
    assign _6974 = _6972 == _3996;
    assign _6978 = _6974 & _6977;
    assign _6981 = _6978 & _6980;
    assign _6982 = _6981 ? _1550 : _6971;
    assign _6983 = _4239 ? _6982 : _6971;
    assign _300 = _6983;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6971 <= _1572;
        else
            _6971 <= _300;
    end
    assign _6994 = _324[1:1];
    assign _6995 = ~ _6994;
    assign _6990 = _1620[4:0];
    assign _6992 = _6990 == _3085;
    assign _6987 = _1620[5:5];
    assign _6989 = _6987 == _3996;
    assign _6993 = _6989 & _6992;
    assign _6996 = _6993 & _6995;
    assign _6997 = _6996 ? _1550 : _6986;
    assign _6998 = _4239 ? _6997 : _6986;
    assign _301 = _6998;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _6986 <= _1572;
        else
            _6986 <= _301;
    end
    assign _7009 = _324[1:1];
    assign _7010 = ~ _7009;
    assign _7005 = _1620[4:0];
    assign _7007 = _7005 == _3091;
    assign _7002 = _1620[5:5];
    assign _7004 = _7002 == _3996;
    assign _7008 = _7004 & _7007;
    assign _7011 = _7008 & _7010;
    assign _7012 = _7011 ? _1550 : _7001;
    assign _7013 = _4239 ? _7012 : _7001;
    assign _302 = _7013;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7001 <= _1572;
        else
            _7001 <= _302;
    end
    assign _7023 = { _7001,
                     _6986,
                     _6971,
                     _6956 };
    assign _7020 = g_crc_0[31:31];
    assign _7021 = _5530 ^ _7020;
    assign _7024 = _7021 ? _7023 : _1539;
    assign _7017 = g_crc_0[30:0];
    assign _7019 = { _7017,
                     _1337 };
    assign _7025 = _7019 ^ _7024;
    assign _7014 = g_crc_0[30:0];
    assign _7016 = { _7014,
                     _1337 };
    assign _7026 = g_data_left_0 ? _7025 : _7016;
    assign _7027 = _1891 ? g_crc_0 : _7026;
    assign _7028 = _1967 ? _7027 : g_crc_0;
    assign _7029 = _1959 ? _7028 : g_crc_0;
    assign _7056 = _1878 ? _7055 : _7029;
    assign _7058 = _4081 ? _7057 : _7056;
    assign _7060 = _3823 ? _1539 : _7058;
    assign _303 = _7060;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_crc_0 <= _1539;
        else
            g_crc_0 <= _303;
    end
    assign _5060 = g_crc_0[31:31];
    assign _5062 = _5060 ^ _5061;
    assign _5529 = g_data_left_0 ? _5528 : _5062;
    assign _5530 = _1891 ? _4126 : _5529;
    assign _7061 = _1967 ? _5530 : g_last_0;
    assign _7062 = _1959 ? _7061 : g_last_0;
    assign _7064 = _1878 ? _7063 : _7062;
    assign _7066 = _4081 ? _3996 : _7064;
    assign _304 = _7066;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_last_0 <= vdd;
        else
            g_last_0 <= _304;
    end
    assign _4125 = ~ g_last_0;
    assign _4122 = _1882 == _1563;
    assign _4126 = _4122 ? _4125 : gnd;
    assign _7068 = _1713 == _1563;
    assign _7069 = _7068 ? _1703 : g_prev_0;
    assign _7070 = _1878 ? _7069 : g_prev_0;
    assign _7072 = _4081 ? _3996 : _7070;
    assign _305 = _7072;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _305;
    end
    assign _4119 = _1703 == g_prev_0;
    assign _7073 = _1805 ? _1703 : _4115;
    assign _7074 = _1878 ? _4115 : _7073;
    assign _306 = _7074;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4115 <= _1337;
        else
            _4115 <= _306;
    end
    assign _4111 = ~ _1805;
    assign _7076 = _1805 ? _3996 : _4109;
    assign _7078 = _1878 ? _1337 : _7076;
    assign _7080 = _4081 ? _1337 : _7078;
    assign _307 = _7080;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4109 <= _1337;
        else
            _4109 <= _307;
    end
    assign _4105 = ~ _1687;
    assign _4106 = _1715 & _4105;
    assign _4110 = _4106 & _4109;
    assign _4112 = _4110 & _4111;
    assign _4116 = _4112 ? _4115 : _1703;
    assign _4104 = _1713 == _1563;
    assign _4120 = _4104 ? _4119 : _4116;
    assign _4127 = _4120 == _4126;
    assign _4128 = ~ _4127;
    assign _4129 = _1891 & _4128;
    assign _7091 = _4129 ? _7086 : _7090;
    assign _7082 = g_cnt_0 + _7437;
    assign _7083 = g_data_left_0 ? _7082 : g_cnt_0;
    assign _7084 = _1891 ? g_cnt_0 : _7083;
    assign _7085 = _1967 ? _7084 : g_cnt_0;
    assign _7086 = _1959 ? _7085 : g_cnt_0;
    assign _7092 = _1878 ? _7091 : _7086;
    assign _7094 = _4081 ? _1463 : _7092;
    assign _308 = _7094;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_cnt_0 <= _1463;
        else
            g_cnt_0 <= _308;
    end
    assign g_data_left_0 = g_cnt_0 < _1912;
    assign _1960 = _1891 | g_data_left_0;
    assign _1967 = _1960 | _1966;
    assign _7111 = _1967 ? _7110 : g_run_0;
    assign _7112 = _1959 ? _7111 : g_run_0;
    assign _7130 = _1878 ? _7129 : _7112;
    assign _7132 = _4081 ? _1345 : _7130;
    assign _309 = _7132;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_run_0 <= _1345;
        else
            g_run_0 <= _309;
    end
    assign _1890 = g_run_0 == _1889;
    assign _7140 = _324[1:1];
    assign _7141 = ~ _7140;
    assign _7136 = _1620[4:0];
    assign _7138 = _7136 == _3055;
    assign _7133 = _1620[5:5];
    assign _7135 = _7133 == _3996;
    assign _7139 = _7135 & _7138;
    assign _7142 = _7139 & _7141;
    assign _7143 = _7142 ? _1550 : _1881;
    assign _7144 = _4239 ? _7143 : _1881;
    assign _310 = _7144;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1881 <= _1572;
        else
            _1881 <= _310;
    end
    assign _1882 = _1881[1:0];
    assign _1884 = _1882 == _2870;
    assign _1885 = ~ _1884;
    assign _1891 = _1885 & _1890;
    assign _3975 = ~ _1891;
    assign _3976 = _3975 & g_data_left_0;
    assign _3979 = _3976 & _3978;
    assign _1874 = ~ _1868;
    assign _1875 = _1871 & _1874;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1871 <= _1337;
        else
            _1871 <= _1868;
    end
    assign _1872 = ~ _1871;
    assign _1864 = _405[7:7];
    assign _1863 = _405[6:6];
    assign _1862 = _405[5:5];
    assign _1861 = _405[4:4];
    assign _1860 = _405[3:3];
    assign _1859 = _405[2:2];
    assign _1858 = _405[1:1];
    assign _1857 = _405[0:0];
    assign _1856 = _1690[2:0];
    always @* begin
        case (_1856)
        0:
            _1865 = _1857;
        1:
            _1865 = _1858;
        2:
            _1865 = _1859;
        3:
            _1865 = _1860;
        4:
            _1865 = _1861;
        5:
            _1865 = _1862;
        6:
            _1865 = _1863;
        default:
            _1865 = _1864;
        endcase
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1868 <= _1337;
        else
            _1868 <= _1865;
    end
    assign _1873 = _1868 & _1872;
    assign _1855 = _1684[2:2];
    assign _1876 = _1855 ? _1875 : _1873;
    assign _1955 = g_ph_0 == _1463;
    assign _1830 = _1805 & _1829;
    assign _1831 = _1830 & g_hoff_0;
    assign _1952 = ~ _1831;
    assign _1951 = ~ _1825;
    assign _1953 = _1951 & _1952;
    assign _1956 = _1953 & _1955;
    assign _1957 = _1718 ? vdd : _1956;
    assign _1958 = _1687 ? _1876 : _1957;
    assign _1949 = ~ _1685;
    assign _1948 = _1681 | _1947;
    assign _1950 = _1948 & _1949;
    assign _1959 = _1950 & _1958;
    assign _3980 = _1959 & _3979;
    assign _3986 = _3980 & _3985;
    assign _7145 = ~ _1685;
    assign _7146 = _1943 & _7145;
    assign _7147 = _7146 & _3986;
    assign _7151 = _7147 ? _1337 : _7149;
    assign _6056 = _322 == _3743;
    assign _7153 = _6056 ? _1337 : _7151;
    assign _6069 = _322 == _3737;
    assign _6067 = _322 == _3749;
    assign _6070 = _6067 | _6069;
    assign _6071 = _6070 | _2651;
    assign _7155 = _6071 ? _1337 : _7153;
    assign _311 = _7155;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2556 <= _1337;
        else
            _2556 <= _311;
    end
    assign _7157 = _2556 | _7156;
    assign _312 = _7157;
    assign _1944 = ~ _1685;
    assign _7165 = _324[1:1];
    assign _7166 = ~ _7165;
    assign _7161 = _1620[4:0];
    assign _7163 = _7161 == _3187;
    assign _7158 = _1620[5:5];
    assign _7160 = _7158 == _3996;
    assign _7164 = _7160 & _7163;
    assign _7167 = _7164 & _7166;
    assign _7168 = _7167 ? _1550 : _1942;
    assign _7169 = _4239 ? _7168 : _1942;
    assign _313 = _7169;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1942 <= _1572;
        else
            _1942 <= _313;
    end
    assign _1943 = _1942[7:7];
    assign _1945 = _1943 & _1944;
    assign _1946 = _1712 & _1945;
    assign _1947 = _1946 & _312;
    assign _5573 = _1712 & _1710;
    assign _5572 = _1681 | _816;
    assign _5574 = _5572 | _5573;
    assign _5575 = _5574 | _1947;
    assign _5577 = _5575 & _5576;
    assign _7180 = _5577 ? _7179 : g_ph_0;
    assign _7182 = _4081 ? _1463 : _7180;
    assign _314 = _7182;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_ph_0 <= _1463;
        else
            g_ph_0 <= _314;
    end
    assign _1826 = g_ph_0 < _1811;
    assign _1756 = _1748[7:7];
    assign _1755 = _1748[6:6];
    assign _1754 = _1748[5:5];
    assign _1753 = _1748[4:4];
    assign _1752 = _1748[3:3];
    assign _1751 = _1748[2:2];
    assign _1750 = _1748[1:1];
    assign _316 = pins_hn;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1748 <= _1572;
        else
            _1748 <= _316;
    end
    assign _1749 = _1748[0:0];
    always @* begin
        case (_1691)
        0:
            _1757 = _1749;
        1:
            _1757 = _1750;
        2:
            _1757 = _1751;
        3:
            _1757 = _1752;
        4:
            _1757 = _1753;
        5:
            _1757 = _1754;
        6:
            _1757 = _1755;
        default:
            _1757 = _1756;
        endcase
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1760 <= _1337;
        else
            _1760 <= _1757;
    end
    assign _1761 = _1760 == _1703;
    assign _1780 = ~ g_hoff_0;
    assign _1781 = _1780 & _1761;
    assign _1829 = _1781 ? _1828 : _1826;
    assign _1820 = _1785[17:0];
    assign _1818 = _1785[18:18];
    assign _1819 = ~ _1818;
    assign _1821 = { _1819,
                     _1820 };
    assign _1816 = _1813[17:0];
    assign _1807 = _1729[15:1];
    assign _1808 = { _1337,
                     _1807 };
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1811 <= _1463;
        else
            _1811 <= _1808;
    end
    assign _1813 = { gnd,
                     _1811,
                     _1563 };
    assign _1814 = _1813[18:18];
    assign _1815 = ~ _1814;
    assign _1817 = { _1815,
                     _1816 };
    assign _1822 = _1817 < _1821;
    assign _7183 = _1822 | _1829;
    assign _7184 = _1805 & _7183;
    assign _7189 = _7184 ? _7188 : _7187;
    assign _7191 = _4081 ? _1337 : _7189;
    assign _317 = _7191;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_hoff_0 <= _1337;
        else
            g_hoff_0 <= _317;
    end
    assign _1763 = g_hoff_0 & _1762;
    assign _1779 = _1763 ? _1778 : _1777;
    assign _1785 = { _1779,
                     _1784,
                     vdd };
    assign _1786 = _1785[18:18];
    assign _1787 = ~ _1786;
    assign _1789 = { _1787,
                     _1788 };
    assign _1741 = _1738[17:0];
    assign _1734 = { _1345,
                     _1729 };
    assign _7199 = _324[1:1];
    assign _7200 = ~ _7199;
    assign _7195 = _1620[4:0];
    assign _7197 = _7195 == _3025;
    assign _7192 = _1620[5:5];
    assign _7194 = _7192 == _3996;
    assign _7198 = _7194 & _7197;
    assign _7201 = _7198 & _7200;
    assign _7202 = _7201 ? _1550 : _1728;
    assign _7203 = _4239 ? _7202 : _1728;
    assign _318 = _7203;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1728 <= _1572;
        else
            _1728 <= _318;
    end
    assign _7211 = _324[1:1];
    assign _7212 = ~ _7211;
    assign _7207 = _1620[4:0];
    assign _7209 = _7207 == _3031;
    assign _7204 = _1620[5:5];
    assign _7206 = _7204 == _3996;
    assign _7210 = _7206 & _7209;
    assign _7213 = _7210 & _7212;
    assign _7214 = _7213 ? _1550 : _1725;
    assign _7215 = _4239 ? _7214 : _1725;
    assign _319 = _7215;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1725 <= _1572;
        else
            _1725 <= _319;
    end
    assign _1729 = { _1725,
                     _1728 };
    assign _1730 = _1729[15:1];
    assign _1732 = { _2870,
                     _1730,
                     _2870 };
    assign _1735 = _1732 - _1734;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1738 <= _1797;
        else
            _1738 <= _1735;
    end
    assign _1739 = _1738[18:18];
    assign _1740 = ~ _1739;
    assign _1742 = { _1740,
                     _1741 };
    assign _1790 = _1742 < _1789;
    assign _1804 = _1790 & _1803;
    assign _816 = g_mode_0 == _1622;
    assign _1720 = _1681 | _816;
    assign _1719 = _1710 & _1715;
    assign _1721 = _1719 & _1720;
    assign _1805 = _1721 & _1804;
    assign _1823 = _1805 & _1822;
    assign _1825 = _1823 & _1824;
    assign _1851 = _1825 ? _1850 : _1849;
    assign _1713 = _1684[4:3];
    assign _1715 = _1713 == _1564;
    assign _1716 = ~ _1715;
    assign _1717 = _1712 | _1716;
    assign _1709 = ~ _1687;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1706 <= _1337;
        else
            _1706 <= _1703;
    end
    assign _1699 = _405[7:7];
    assign _1698 = _405[6:6];
    assign _1697 = _405[5:5];
    assign _1696 = _405[4:4];
    assign _1695 = _405[3:3];
    assign _1694 = _405[2:2];
    assign _1693 = _405[1:1];
    assign _1692 = _405[0:0];
    assign _7223 = _324[1:1];
    assign _7224 = ~ _7223;
    assign _7219 = _1620[4:0];
    assign _7221 = _7219 == _3049;
    assign _7216 = _1620[5:5];
    assign _7218 = _7216 == _3996;
    assign _7222 = _7218 & _7221;
    assign _7225 = _7222 & _7224;
    assign _7226 = _7225 ? _1550 : _1690;
    assign _7227 = _4239 ? _7226 : _1690;
    assign _320 = _7227;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1690 <= _1572;
        else
            _1690 <= _320;
    end
    assign _1691 = _1690[5:3];
    always @* begin
        case (_1691)
        0:
            _1700 = _1692;
        1:
            _1700 = _1693;
        2:
            _1700 = _1694;
        3:
            _1700 = _1695;
        4:
            _1700 = _1696;
        5:
            _1700 = _1697;
        6:
            _1700 = _1698;
        default:
            _1700 = _1699;
        endcase
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1703 <= _1337;
        else
            _1703 <= _1700;
    end
    assign _1707 = _1703 ^ _1706;
    assign _1708 = _1685 & _1707;
    assign _1710 = _1708 & _1709;
    assign _1718 = _1710 & _1717;
    assign _1854 = _1718 ? _1853 : _1851;
    assign _1687 = _1684[1:1];
    assign _1877 = _1687 ? _1876 : _1854;
    assign _7235 = _324[1:1];
    assign _7236 = ~ _7235;
    assign _7231 = _1620[4:0];
    assign _7233 = _7231 == _3043;
    assign _7228 = _1620[5:5];
    assign _7230 = _7228 == _3996;
    assign _7234 = _7230 & _7233;
    assign _7237 = _7234 & _7236;
    assign _7238 = _7237 ? _1550 : _1684;
    assign _7239 = _4239 ? _7238 : _1684;
    assign _321 = _7239;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1684 <= _1572;
        else
            _1684 <= _321;
    end
    assign _1685 = _1684[0:0];
    assign _1681 = g_mode_0 == _1564;
    assign _1686 = _1681 & _1685;
    assign _1878 = _1686 & _1877;
    assign _7305 = _1878 ? _7304 : _7253;
    assign _1938 = _322 == _3749;
    assign _7307 = _1938 ? _2870 : _7305;
    assign _6937 = _322 == _3755;
    assign _7314 = _6937 ? _7313 : _7307;
    assign _4081 = _322 == _3743;
    assign _7321 = _4081 ? _7320 : _7314;
    assign _2707 = _913[90:88];
    assign _2706 = _907[90:88];
    assign _2705 = _901[90:88];
    assign _2704 = _401[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2704;
        1:
            f_w_tx_pin = _2705;
        2:
            f_w_tx_pin = _2706;
        default:
            f_w_tx_pin = _2707;
        endcase
    end
    assign _2700 = _913[87:87];
    assign _2699 = _907[87:87];
    assign _2698 = _901[87:87];
    assign _2697 = _401[87:87];
    always @* begin
        case (f_winner)
        0:
            _2701 = _2697;
        1:
            _2701 = _2698;
        2:
            _2701 = _2699;
        default:
            _2701 = _2700;
        endcase
    end
    assign _7240 = ~ _2701;
    assign _7241 = _1480 & _7240;
    assign _7243 = _7241 ? f_w_tx_pin : _1345;
    assign _322 = _7243;
    assign _3822 = _322 == _3737;
    assign _3823 = _3822 | _2651;
    assign _7323 = _3823 ? _2870 : _7321;
    assign _323 = _7323;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            g_mode_0 <= _2870;
        else
            g_mode_0 <= _323;
    end
    assign _1712 = g_mode_0 == _1563;
    assign _2552 = _1712 | _1681;
    assign _7324 = { _2552,
                     _2526 };
    assign _324 = _7324;
    assign _7332 = _324[0:0];
    assign _7333 = ~ _7332;
    assign _7328 = _1620[4:0];
    assign _7330 = _7328 == _3187;
    assign _7325 = _1620[5:5];
    assign _7327 = _7325 == _1337;
    assign _7331 = _7327 & _7330;
    assign _7334 = _7331 & _7333;
    assign _7335 = _7334 ? _1550 : _2336;
    assign _4238 = _1534 == _3749;
    assign _4239 = _1533 & _4238;
    assign _7336 = _4239 ? _7335 : _2336;
    assign _325 = _7336;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2336 <= _1572;
        else
            _2336 <= _325;
    end
    assign _2337 = _2336[7:7];
    assign _2521 = _2337 & _2520;
    assign _2525 = _2521 & _2524;
    assign _2527 = _2525 & _2526;
    assign _2532 = _2527 & _2531;
    assign _2537 = _2532 & _2536;
    assign f_pkt_tx_req0 = _2537 & _2416;
    assign _2541 = f_pkt_tx_req0 | _2540;
    assign f_pkt_g0 = _2519 & _2541;
    assign _7337 = f_pkt_g0 & _2540;
    assign _7339 = _7337 | _7338;
    assign _7341 = _7339 | _7340;
    assign _7343 = f_spec_we ? _1337 : _7341;
    assign _326 = _7343;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1994 <= _1337;
        else
            _1994 <= _326;
    end
    assign _2518 = ~ _1994;
    assign _7347 = f_pf_n + _3719;
    assign _7348 = _7345 ? _7347 : f_pf_n;
    assign _7350 = _4421 ? _1345 : _7348;
    assign _7351 = _5481 ? _1345 : _7350;
    assign _327 = _7351;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pf_n <= _1345;
        else
            f_pf_n <= _327;
    end
    assign _2021 = f_pf_n[2:2];
    assign _2022 = ~ _2021;
    assign _2017 = f_beat_r < _3737;
    assign _2023 = _2015 ? _2022 : _2017;
    assign f_fetch_rd = f_in_fetch & _2023;
    assign _2025 = f_fetch_rd | f_sweeping;
    assign _2032 = _2025 | f_store_we;
    assign _2517 = ~ _2032;
    assign _2519 = _2517 & _2518;
    assign _2584 = _2519 & _2583;
    assign _2587 = _2584 & _2586;
    assign _2589 = _2587 & _2588;
    assign _2590 = _2589 & f_in_eval;
    assign _2591 = _2590 & _2001;
    assign _2592 = _2591 & f_pf_on;
    assign _2595 = _2592 & _2594;
    assign _7345 = _2595 | _7344;
    assign _7353 = _4421 ? _1337 : _7345;
    assign _7354 = _5481 ? _1337 : _7353;
    assign _328 = _7354;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pf_infl <= _1337;
        else
            f_pf_infl <= _328;
    end
    assign _7358 = f_pf_infl & _7357;
    assign _7359 = _7358 ? _351 : f_shadow0;
    assign _329 = _7359;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_shadow0 <= _1638;
        else
            f_shadow0 <= _329;
    end
    assign _2679 = f_shadow0[63:0];
    assign _5376 = _2679[26:24];
    assign _5375 = _499[26:24];
    assign _5377 = _2015 ? _5376 : _5375;
    assign _5373 = _913[93:91];
    assign _5372 = _907[93:91];
    assign _5371 = _901[93:91];
    assign _5370 = _401[93:91];
    always @* begin
        case (f_winner)
        0:
            _5374 = _5370;
        1:
            _5374 = _5371;
        2:
            _5374 = _5372;
        default:
            _5374 = _5373;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5377 : _5374;
    assign _7360 = f_a_rst[1:1];
    assign _7361 = f_act_en & _7360;
    assign _7371 = _7361 ? _7370 : _7368;
    assign _7373 = _2648 ? _1463 : _7371;
    assign _330 = _7373;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _444 <= _1463;
        else
            _444 <= _330;
    end
    assign _945 = _901[25:24];
    always @* begin
        case (_945)
        0:
            _946 = f_clk0;
        1:
            _946 = _444;
        2:
            _946 = _447;
        default:
            _946 = _447;
        endcase
    end
    assign _948 = _946 == _1334;
    assign _1039 = _948 ? _1038 : _1035;
    assign _427 = { f_in_eval,
                    f_in_eval };
    assign _428 = { _427,
                    _427 };
    assign _429 = { _428,
                    _428 };
    assign _913 = f_rec[511:400];
    assign f_chgmask3 = _913[23:16];
    assign _907 = f_rec[399:288];
    assign f_chgmask2 = _907[23:16];
    assign f_chgmask0 = _401[23:16];
    always @* begin
        case (f_winner)
        0:
            _7380 = f_chgmask0;
        1:
            _7380 = f_chgmask1;
        2:
            _7380 = f_chgmask2;
        default:
            _7380 = f_chgmask3;
        endcase
    end
    assign _7381 = _1480 ? _7380 : _1572;
    assign _7382 = ~ _7381;
    assign f_watch = _499[57:50];
    assign _7377 = ~ f_watch;
    assign _7378 = f_changed_all & _7377;
    assign _7383 = _7378 & _7382;
    assign _7374 = _2000[0:0];
    assign _7375 = f_in_eval & _7374;
    assign _7384 = _7375 ? _7383 : _1572;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7387 <= _1572;
        else
            _7387 <= _7384;
    end
    assign f_kept = _7387;
    assign _430 = f_kept & _429;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _424 <= _1572;
        else
            _424 <= _408;
    end
    assign f_chg_now = _408 ^ _424;
    assign _7389 = _385 == _1564;
    assign _7391 = _7389 ? _1572 : f_changed;
    assign _7388 = _385 == _1563;
    assign _7392 = _7388 ? f_changed_all : _7391;
    assign _7394 = _2648 ? _1572 : _7392;
    assign _332 = _7394;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_changed <= _1572;
        else
            f_changed <= _332;
    end
    assign _426 = f_changed | f_chg_now;
    assign f_changed_all = _426 | _430;
    assign _939 = f_changed_all & f_chgmask1;
    assign _941 = _939 == _1572;
    assign _942 = ~ _941;
    assign f_chgmask1 = _901[23:16];
    assign _938 = f_chgmask1 == _1572;
    assign _943 = _938 | _942;
    assign _932 = _901[7:0];
    assign _930 = _901[15:8];
    assign _334 = pins_in;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _405 <= _1572;
        else
            _405 <= _334;
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _408 <= _1572;
        else
            _408 <= _405;
    end
    assign _931 = _408 ^ _930;
    assign _933 = _931 & _932;
    assign _935 = _933 == _1572;
    assign _901 = f_rec[287:176];
    assign f_valid1 = _901[111:111];
    assign _936 = f_valid1 & _935;
    assign _944 = _936 & _943;
    assign _1040 = _944 & _1039;
    assign _1050 = _1040 & _1049;
    assign _1089 = _1050 & _1088;
    assign _1090 = f_in_eval & _1089;
    assign _1094 = _1090 & _1093;
    assign f_fire1 = _1094 & _928;
    assign _1266 = f_fire1 ? _1563 : _1264;
    assign f_winner = f_fire0 ? _2870 : _1266;
    always @* begin
        case (f_winner)
        0:
            _7404 = _4375;
        1:
            _7404 = _4379;
        2:
            _7404 = _4384;
        default:
            _7404 = _4389;
        endcase
    end
    assign _7405 = _7404 == _1492;
    assign _7406 = ~ _7405;
    assign _7407 = _7406 ? _7404 : _1492;
    assign _7398 = _2648 ? _2644 : _7397;
    assign _335 = _7398;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7397 <= _7854;
        else
            _7397 <= _335;
    end
    assign f_policy = _499[59:58];
    assign _7401 = f_policy == _1564;
    assign _7402 = _7401 ? _7397 : _1492;
    assign _7403 = f_viol_now ? _7402 : _1492;
    assign _7408 = _1480 ? _7407 : _7403;
    assign _7399 = _385 == _1564;
    assign _7409 = _7399 ? _7408 : _1492;
    assign _7410 = _2648 ? _2639 : _7409;
    assign _336 = _7410;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1492 <= _7854;
        else
            _1492 <= _336;
    end
    assign _4375 = _401[110:105];
    assign _4376 = _4375 == _1492;
    assign _4377 = ~ _4376;
    assign _4378 = f_valid0 & _4377;
    assign _4383 = _4378 | _4382;
    assign _4388 = _4383 | _4387;
    assign _4393 = _4388 | _4392;
    assign _4374 = f_in_eval & _2001;
    assign _4394 = _4374 & _4393;
    assign _4421 = _4394 & _4420;
    assign _7412 = _4421 ? _3996 : f_pf_on;
    assign _5479 = ~ _2015;
    assign _5480 = f_in_fetch & _5479;
    assign _5478 = _2648 | _2663;
    assign _5481 = _5478 | _5480;
    assign _7414 = _5481 ? _1337 : _7412;
    assign _337 = _7414;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_pf_on <= _1337;
        else
            f_pf_on <= _337;
    end
    assign _7415 = ~ _2663;
    assign _7416 = _2015 & _7415;
    assign _338 = _7416;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2004 <= _1337;
        else
            _2004 <= _338;
    end
    assign _7429 = _1550[1:0];
    assign _7425 = _1620[3:0];
    assign _7427 = _7425 == _2444;
    assign _7422 = _1620[4:4];
    assign _7423 = ~ _7422;
    assign _7420 = _1620[5:5];
    assign _7418 = _1534 == _1345;
    assign _7419 = _1533 & _7418;
    assign _7421 = _7419 & _7420;
    assign _7424 = _7421 & _7423;
    assign _7428 = _7424 & _7427;
    assign _7430 = _7428 ? _7429 : _2000;
    assign _339 = _7430;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2000 <= _2870;
        else
            _2000 <= _339;
    end
    assign _2001 = _2000[1:1];
    assign _2005 = _2001 | _2004;
    assign _1996 = f_beat_r == _1345;
    assign _1997 = f_in_fetch & _1996;
    assign _2006 = _1997 & _2005;
    assign _2010 = _2006 & f_pf_on;
    assign _2015 = _2010 & _2014;
    assign _2663 = _2015 & _2662;
    assign _2653 = f_beat_r == _3737;
    assign _2654 = f_in_fetch & _2653;
    assign f_entry_now = _2654 | _2663;
    assign f_act_en = f_entry_now | _1480;
    assign _7432 = f_act_en & _7431;
    assign _7442 = _7432 ? _7441 : _7439;
    assign _7444 = _2648 ? _1463 : _7442;
    assign _340 = _7444;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_clk0 <= _1463;
        else
            f_clk0 <= _340;
    end
    assign _2906 = _499[33:32];
    always @* begin
        case (_2906)
        0:
            _2907 = f_clk0;
        1:
            _2907 = _444;
        2:
            _2907 = _447;
        default:
            _2907 = _447;
        endcase
    end
    assign _2905 = _499[49:34];
    assign _2908 = _2905 < _2907;
    assign _499 = f_rec[63:0];
    assign _2903 = _499[31:31];
    assign _2901 = ~ _1480;
    assign _2902 = f_in_eval & _2901;
    assign _2904 = _2902 & _2903;
    assign _2909 = _2904 & _2908;
    assign _2914 = _2909 & _2913;
    assign _2936 = _2914 | f_unexp_now;
    assign f_viol_now = _2936 | f_amb_now;
    assign _7450 = f_viol_now ? _7449 : f_beat_r;
    assign _7453 = _1480 ? _7452 : _7450;
    assign _7446 = _385 == _1564;
    assign _7454 = _7446 ? _7453 : f_beat_r;
    assign _7445 = _385 == _1563;
    assign _7459 = _7445 ? _7458 : _7454;
    assign _7461 = _2648 ? _1345 : _7459;
    assign _341 = _7461;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_beat_r <= _1345;
        else
            f_beat_r <= _341;
    end
    assign _459 = f_beat_r == _1345;
    assign f_in_fetch = _385 == _1563;
    assign _460 = f_in_fetch & _459;
    assign _7466 = _460 ? _1281 : _7465;
    assign _7462 = _385 == _1563;
    assign _7467 = _7462 ? _7466 : _390;
    assign _342 = _7467;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _390 <= _1638;
        else
            _390 <= _342;
    end
    assign f_rec = { _390,
                     _393,
                     _396,
                     _399 };
    assign _401 = f_rec[175:64];
    assign f_valid0 = _401[111:111];
    assign _415 = f_valid0 & _414;
    assign _437 = _415 & _436;
    assign _749 = _437 & _748;
    assign _839 = _749 & _838;
    assign _886 = _839 & _885;
    assign f_in_eval = _385 == _1564;
    assign _887 = f_in_eval & _886;
    assign _896 = _887 & _895;
    assign f_fire0 = _896 & _928;
    assign _1365 = f_fire0 | f_fire1;
    assign _1366 = _1365 | f_fire2;
    assign _1480 = _1366 | f_fire3;
    assign _7731 = _1480 ? _7730 : _7728;
    assign _7716 = _385 == _1622;
    assign _7718 = _7716 ? _2870 : _385;
    assign _7714 = _385 == _1564;
    assign _7732 = _7714 ? _7731 : _7718;
    assign _7713 = _385 == _1563;
    assign _7735 = _7713 ? _7734 : _7732;
    assign _7470 = _1550[1:1];
    assign _7469 = _3918 == _2509;
    assign _7471 = _7469 ? _7470 : _1337;
    assign _7472 = _3916 ? _7471 : _1337;
    assign _343 = _7472;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2651 <= _1337;
        else
            _2651 <= _343;
    end
    assign _7737 = _2651 ? _2870 : _7735;
    assign _7475 = _1550[5:0];
    assign _7474 = _3918 == _2494;
    assign _7476 = _7474 ? _7475 : _2644;
    assign _7477 = _3916 ? _7476 : _2644;
    assign _344 = _7477;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2644 <= _7854;
        else
            _2644 <= _344;
    end
    assign _2645 = { gnd,
                     _2644 };
    assign _2646 = _2645 < _1662;
    assign _7480 = _1550[5:0];
    assign _7479 = _3918 == _2499;
    assign _7481 = _7479 ? _7480 : _2639;
    assign _7482 = _3916 ? _7481 : _2639;
    assign _345 = _7482;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2639 <= _7854;
        else
            _2639 <= _345;
    end
    assign gnd = 1'b0;
    assign _2640 = { gnd,
                     _2639 };
    assign _2641 = _2640 < _1662;
    assign _2647 = _2641 & _2646;
    assign _7489 = _7488 ? _1550 : _7485;
    assign _7490 = _4007 ? _7489 : _7485;
    assign _346 = _7490;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7485 <= _1572;
        else
            _7485 <= _346;
    end
    assign _7497 = _7496 ? _1550 : _7493;
    assign _7498 = _4007 ? _7497 : _7493;
    assign _347 = _7498;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7493 <= _1572;
        else
            _7493 <= _347;
    end
    assign _7505 = _7504 ? _1550 : _7501;
    assign _7506 = _4007 ? _7505 : _7501;
    assign _348 = _7506;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7501 <= _1572;
        else
            _7501 <= _348;
    end
    assign _7513 = _7512 ? _1550 : _7509;
    assign _7514 = _4007 ? _7513 : _7509;
    assign _349 = _7514;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7509 <= _1572;
        else
            _7509 <= _349;
    end
    assign _7702 = { _7509,
                     _7501,
                     _7493,
                     _7485 };
    assign _7700 = 32'b11111111111111111111111111111111;
    assign _7629 = 32'b11101101101110001000001100100000;
    assign _7627 = _7621[31:1];
    assign _7628 = { _1337,
                     _7627 };
    assign _7630 = _7628 ^ _7629;
    assign _7624 = _7621[31:1];
    assign _7625 = { _1337,
                     _7624 };
    assign _7617 = _7611[31:1];
    assign _7618 = { _1337,
                     _7617 };
    assign _7620 = _7618 ^ _7629;
    assign _7614 = _7611[31:1];
    assign _7615 = { _1337,
                     _7614 };
    assign _7607 = _7601[31:1];
    assign _7608 = { _1337,
                     _7607 };
    assign _7610 = _7608 ^ _7629;
    assign _7604 = _7601[31:1];
    assign _7605 = { _1337,
                     _7604 };
    assign _7597 = _7591[31:1];
    assign _7598 = { _1337,
                     _7597 };
    assign _7600 = _7598 ^ _7629;
    assign _7594 = _7591[31:1];
    assign _7595 = { _1337,
                     _7594 };
    assign _7587 = _7581[31:1];
    assign _7588 = { _1337,
                     _7587 };
    assign _7590 = _7588 ^ _7629;
    assign _7584 = _7581[31:1];
    assign _7585 = { _1337,
                     _7584 };
    assign _7577 = _7571[31:1];
    assign _7578 = { _1337,
                     _7577 };
    assign _7580 = _7578 ^ _7629;
    assign _7574 = _7571[31:1];
    assign _7575 = { _1337,
                     _7574 };
    assign _7567 = _7561[31:1];
    assign _7568 = { _1337,
                     _7567 };
    assign _7570 = _7568 ^ _7629;
    assign _7564 = _7561[31:1];
    assign _7565 = { _1337,
                     _7564 };
    assign _7557 = _7551[31:1];
    assign _7558 = { _1337,
                     _7557 };
    assign _7560 = _7558 ^ _7629;
    assign _7554 = _7551[31:1];
    assign _7555 = { _1337,
                     _7554 };
    assign _7548 = _351[127:120];
    assign _7547 = _351[119:112];
    assign _7546 = _351[111:104];
    assign _7545 = _351[103:96];
    assign _7544 = _351[95:88];
    assign _7543 = _351[87:80];
    assign _7542 = _351[79:72];
    assign _7541 = _351[71:64];
    assign _7540 = _351[63:56];
    assign _7539 = _351[55:48];
    assign _7538 = _351[47:40];
    assign _7537 = _351[39:32];
    assign _7536 = _351[31:24];
    assign _7535 = _351[23:16];
    assign _7534 = _351[15:8];
    assign _351 = ram_rec_rdata;
    assign _7533 = _351[7:0];
    assign _7530 = f_sw_cnt[3:0];
    assign _7532 = _7530 - _2504;
    always @* begin
        case (_7532)
        0:
            _7549 = _7533;
        1:
            _7549 = _7534;
        2:
            _7549 = _7535;
        3:
            _7549 = _7536;
        4:
            _7549 = _7537;
        5:
            _7549 = _7538;
        6:
            _7549 = _7539;
        7:
            _7549 = _7540;
        8:
            _7549 = _7541;
        9:
            _7549 = _7542;
        10:
            _7549 = _7543;
        11:
            _7549 = _7544;
        12:
            _7549 = _7545;
        13:
            _7549 = _7546;
        14:
            _7549 = _7547;
        default:
            _7549 = _7548;
        endcase
    end
    assign _7550 = { _4144,
                     _7549 };
    assign _7527 = f_sw_cnt == _1352;
    assign _7528 = ~ _7527;
    assign _7632 = _7528 ? _7631 : _7525;
    assign _7525 = _7520 ? _7700 : _7523;
    assign _7633 = f_sweeping ? _7632 : _7525;
    assign _352 = _7633;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7523 <= _7700;
        else
            _7523 <= _352;
    end
    assign _7551 = _7523 ^ _7550;
    assign _7552 = _7551[0:0];
    assign _7561 = _7552 ? _7560 : _7555;
    assign _7562 = _7561[0:0];
    assign _7571 = _7562 ? _7570 : _7565;
    assign _7572 = _7571[0:0];
    assign _7581 = _7572 ? _7580 : _7575;
    assign _7582 = _7581[0:0];
    assign _7591 = _7582 ? _7590 : _7585;
    assign _7592 = _7591[0:0];
    assign _7601 = _7592 ? _7600 : _7595;
    assign _7602 = _7601[0:0];
    assign _7611 = _7602 ? _7610 : _7605;
    assign _7612 = _7611[0:0];
    assign _7621 = _7612 ? _7620 : _7615;
    assign _7622 = _7621[0:0];
    assign _7631 = _7622 ? _7630 : _7625;
    assign _7701 = _7631 ^ _7700;
    assign f_sw_match = _7701 == _7702;
    assign _7704 = f_sw_last ? f_sw_match : _7699;
    assign _7706 = _7687 ? _1337 : _7704;
    assign _2030 = ~ f_sweeping;
    assign _2029 = _2028 & _1600;
    assign f_store_we = _2029 & _2030;
    assign _7694 = f_store_we | _7684;
    assign _7695 = _7694 | f_spec_we;
    assign _7697 = _7695 ? _1337 : f_image_valid;
    assign _7699 = _7520 ? _1337 : _7697;
    assign _1660 = 7'b1000000;
    assign _7646 = _1660 < _7636;
    assign _7640 = _1550[6:0];
    assign _7641 = _7639 ? _7640 : _7636;
    assign _7642 = _4007 ? _7641 : _7636;
    assign _353 = _7642;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7636 <= _1559;
        else
            _7636 <= _353;
    end
    assign _7644 = _7636 == _1559;
    assign _7647 = _7644 | _7646;
    assign _7649 = _7647 ? _1660 : _7636;
    assign _7650 = f_spec_we ? _7649 : _1662;
    assign _354 = _7650;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1662 <= _1660;
        else
            _1662 <= _354;
    end
    assign _1664 = { _1662,
                     _7854 };
    assign _7653 = 13'b0000000000001;
    assign _7654 = f_sw_cnt + _7653;
    assign _7652 = _7520 ? _1352 : f_sw_cnt;
    assign _7655 = f_sweeping ? _7654 : _7652;
    assign _355 = _7655;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_sw_cnt <= _1352;
        else
            f_sw_cnt <= _355;
    end
    assign f_sw_last = f_sw_cnt == _1664;
    assign _7690 = f_sw_last ? _1337 : _7680;
    assign _7637 = _1620[3:0];
    assign _7639 = _7637 == _2439;
    assign _7658 = _7639 ? _3996 : _1337;
    assign _7659 = _4007 ? _7658 : _1337;
    assign _356 = _7659;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _4164 <= _1337;
        else
            _4164 <= _356;
    end
    assign f_spec_we = _4164 & _1600;
    assign _7486 = _1620[3:0];
    assign _7488 = _7486 == _2469;
    assign _7662 = _7488 ? _3996 : _1337;
    assign _7494 = _1620[3:0];
    assign _7496 = _7494 == _2464;
    assign _7664 = _7496 ? _3996 : _7662;
    assign _7502 = _1620[3:0];
    assign _7504 = _7502 == _2459;
    assign _7666 = _7504 ? _3996 : _7664;
    assign _7510 = _1620[3:0];
    assign _7512 = _7510 == _2454;
    assign _7668 = _7512 ? _3996 : _7666;
    assign _4006 = _1620[4:4];
    assign _4003 = _1620[5:5];
    assign _4004 = ~ _4003;
    assign _4001 = _1534 == _1345;
    assign _4002 = _1533 & _4001;
    assign _4005 = _4002 & _4004;
    assign _4007 = _4005 & _4006;
    assign _7669 = _4007 ? _7668 : _1337;
    assign _357 = _7669;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7684 <= _1337;
        else
            _7684 <= _357;
    end
    assign _2600 = _1620[3:0];
    assign _2602 = _2600 == _2433;
    assign _7672 = _2602 ? _3996 : _1337;
    assign _1635 = _1534 == _3719;
    assign _1636 = _1533 & _1635;
    assign _7673 = _1636 ? _7672 : _1337;
    assign _358 = _7673;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2028 <= _1337;
        else
            _2028 <= _358;
    end
    assign _7681 = _2632 | _2028;
    assign _7685 = _7681 | _7684;
    assign _7686 = _7685 | f_spec_we;
    assign _7687 = f_sweeping & _7686;
    assign _7692 = _7687 ? _1337 : _7690;
    assign _7519 = ~ f_sweeping;
    assign _7676 = _1550[4:4];
    assign _7675 = _3918 == _2509;
    assign _7677 = _7675 ? _7676 : _1337;
    assign _7678 = _3916 ? _7677 : _1337;
    assign _359 = _7678;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7517 <= _1337;
        else
            _7517 <= _359;
    end
    assign _7518 = _7517 & _1600;
    assign _7520 = _7518 & _7519;
    assign _7680 = _7520 ? _3996 : f_sweeping;
    assign _7693 = f_sweeping ? _7692 : _7680;
    assign _360 = _7693;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_sweeping <= _1337;
        else
            f_sweeping <= _360;
    end
    assign _7707 = f_sweeping ? _7706 : _7699;
    assign _361 = _7707;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            f_image_valid <= _1337;
        else
            f_image_valid <= _361;
    end
    assign _7710 = _1550[0:0];
    assign _3918 = _1620[3:0];
    assign _7709 = _3918 == _2509;
    assign _7711 = _7709 ? _7710 : _1337;
    assign _3914 = _1620[4:4];
    assign _3915 = ~ _3914;
    assign _3911 = _1620[5:5];
    assign _3912 = ~ _3911;
    assign _3909 = _1534 == _1345;
    assign _1532 = ~ _1531;
    assign _1527 = _1521 & _1526;
    assign _1533 = _1527 & _1532;
    assign _3910 = _1533 & _3909;
    assign _3913 = _3910 & _3912;
    assign _3916 = _3913 & _3915;
    assign _7712 = _3916 ? _7711 : _1337;
    assign _362 = _7712;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _2632 <= _1337;
        else
            _2632 <= _362;
    end
    assign _2636 = _2632 & f_image_valid;
    assign _2648 = _2636 & _2647;
    assign _7739 = _2648 ? _1563 : _7737;
    assign _363 = _7739;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _385 <= _2870;
        else
            _385 <= _363;
    end
    assign _1600 = _385 == _2870;
    assign _2896 = ~ _1600;
    assign _364 = _2896;
    assign _7803 = { _364,
                     _122,
                     _120,
                     _113,
                     _7801,
                     _7802,
                     _110,
                     _109 };
    assign _7800 = _1620[3:0];
    always @* begin
        case (_7800)
        0:
            _7817 = _7803;
        1:
            _7817 = _1483;
        2:
            _7817 = _7805;
        3:
            _7817 = _7807;
        4:
            _7817 = _2753;
        5:
            _7817 = _795;
        6:
            _7817 = _7808;
        7:
            _7817 = _7810;
        8:
            _7817 = _7811;
        9:
            _7817 = _7812;
        10:
            _7817 = _7813;
        11:
            _7817 = _7814;
        12:
            _7817 = _7815;
        13:
            _7817 = _7816;
        14:
            _7817 = _5338;
        default:
            _7817 = _5331;
        endcase
    end
    assign _7799 = _1620[4:4];
    assign _7835 = _7799 ? _7834 : _7817;
    assign _7758 = _1620[15:3];
    assign _7760 = { _7758,
                     _1345 };
    assign _7757 = _1620 + _7437;
    assign _7752 = _1620[2:0];
    assign _7754 = _7752 == _3743;
    assign _7751 = _1534 == _3731;
    assign _7755 = _7751 & _7754;
    assign _7761 = _7755 ? _7760 : _7757;
    assign _7747 = _1620[15:8];
    assign _7748 = { _7747,
                     _1550 };
    assign _7744 = _1620[7:0];
    assign _7745 = { _1550,
                     _7744 };
    assign _7743 = _1524 == _1563;
    assign _7746 = _7743 ? _7745 : _1620;
    assign _7741 = _1524 == _1564;
    assign _7749 = _7741 ? _7748 : _7746;
    assign _7762 = _1526 ? _7761 : _7749;
    assign _7763 = _1521 ? _7762 : _1620;
    assign _365 = _7763;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1620 <= _1463;
        else
            _1620 <= _365;
    end
    assign _7798 = _1620[5:5];
    assign _7858 = _7798 ? _7857 : _7835;
    assign _1534 = _1530[2:0];
    always @* begin
        case (_1534)
        0:
            _7882 = _7858;
        1:
            _7882 = _1572;
        2:
            _7882 = _7865;
        3:
            _7882 = _7875;
        4:
            _7882 = _1572;
        5:
            _7882 = _7878;
        6:
            _7882 = _1572;
        default:
            _7882 = _7881;
        endcase
    end
    assign _367 = mosi;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1546 <= _1337;
        else
            _1546 <= _367;
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1549 <= _1337;
        else
            _1549 <= _1546;
    end
    assign _7764 = _1550[6:0];
    assign _7765 = _1515 ? _7764 : _1543;
    assign _368 = _7765;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1543 <= _1559;
        else
            _1543 <= _368;
    end
    assign _1550 = { _1543,
                     _1549 };
    assign _7771 = _1524 == _2870;
    assign _7772 = _7771 ? _1550 : _1530;
    assign _7773 = _1521 ? _7772 : _1530;
    assign _7775 = _7769 ? _1572 : _7773;
    assign _369 = _7775;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1530 <= _1572;
        else
            _1530 <= _369;
    end
    assign _1531 = _1530[7:7];
    assign _7780 = _1524 + _1563;
    assign _7777 = _1524 == _1622;
    assign _7778 = ~ _7777;
    assign _7781 = _7778 ? _7780 : _1524;
    assign _1520 = _1518 == _3755;
    assign _1521 = _1515 & _1520;
    assign _7782 = _1521 ? _7781 : _1524;
    assign _7784 = _7769 ? _2870 : _7782;
    assign _370 = _7784;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1524 <= _2870;
        else
            _1524 <= _370;
    end
    assign _1526 = _1524 == _1622;
    assign _7796 = _1526 & _1531;
    assign _7883 = _7796 ? _7882 : _1572;
    assign _7793 = _7792[6:0];
    assign _7795 = { _7793,
                     _1337 };
    assign _7786 = _1518 + _3719;
    assign _1514 = ~ _1513;
    assign _1510 = _1503 & _1509;
    assign _1515 = _1510 & _1514;
    assign _7787 = _1515 ? _7786 : _1518;
    assign _7789 = _7769 ? _1345 : _7787;
    assign _371 = _7789;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1518 <= _1345;
        else
            _1518 <= _371;
    end
    assign _4147 = _1518 == _1345;
    assign _7884 = _4147 ? _7883 : _7795;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1513 <= _1337;
        else
            _1513 <= _1509;
    end
    assign _373 = sck;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1506 <= _1337;
        else
            _1506 <= _373;
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1509 <= _1337;
        else
            _1509 <= _1506;
    end
    assign _4140 = ~ _1509;
    assign _4141 = _1503 & _4140;
    assign _4142 = _4141 & _1513;
    assign _7885 = _4142 ? _7884 : _7792;
    assign _7768 = ~ _1502;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7767 <= vdd;
        else
            _7767 <= _1502;
    end
    assign _7769 = _7767 & _7768;
    assign _7889 = _7769 ? _7888 : _7885;
    assign _374 = _7889;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _7792 <= _1572;
        else
            _7792 <= _374;
    end
    assign _7890 = _7792[7:7];
    assign vdd = 1'b1;
    assign _376 = clear;
    assign _378 = clock;
    assign _380 = cs_n;
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1500 <= vdd;
        else
            _1500 <= _380;
    end
    always @(posedge _378 or posedge _376) begin
        if (_376)
            _1502 <= vdd;
        else
            _1502 <= _1500;
    end
    assign _1503 = ~ _1502;
    assign _7891 = _1503 & _7890;
    assign miso = _7891;
    assign irq = _2969;
    assign viol = _2940;
    assign entry = f_in_fetch;
    assign dbg = _2935;
    assign pins_out = _2883;
    assign pins_oe = _2846;
    assign ram_rec_addr = _2629;
    assign ram_rec_re = _2596;
    assign ram_rec_we = _2515;
    assign ram_rec_wdata = _2514;
    assign ram_cov_addr = _1633;
    assign ram_cov_re = _1614;
    assign ram_cov_we = _1611;
    assign ram_cov_wdata = _1595;

endmodule
