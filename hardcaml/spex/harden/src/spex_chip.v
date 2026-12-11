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

    wire [11:0] _1530;
    wire _1527;
    wire _1528;
    wire [11:0] _1529;
    wire _1531;
    wire [11:0] _1532;
    wire [11:0] _1533;
    wire [11:0] _1519;
    wire [11:0] _1312;
    wire [11:0] _1309;
    wire [12:0] _1306;
    wire [9:0] _1303;
    wire [12:0] _1304;
    wire [12:0] _1305;
    wire [2:0] _1299;
    reg [2:0] _1279;
    wire [2:0] _1;
    reg [2:0] _1300;
    wire [12:0] _1301;
    wire [12:0] _1286;
    wire [12:0] _1285;
    wire [15:0] _1280;
    wire _1284;
    wire [12:0] _1287;
    wire [12:0] _2;
    reg [12:0] _1296;
    wire _1302;
    wire [12:0] _1307;
    wire [12:0] _1293;
    wire _1308;
    wire [11:0] _1311;
    wire _1291;
    wire [15:0] _1288;
    wire _1289;
    wire _3;
    reg _1292;
    wire [11:0] _1313;
    wire [11:0] _4;
    reg [11:0] _1520;
    wire [11:0] _1316;
    reg [1:0] _1282;
    reg [15:0] _1283;
    wire [15:0] _1314;
    wire _1315;
    wire [11:0] _1318;
    wire [11:0] _5;
    reg [11:0] _1517;
    wire _1521;
    wire _1522;
    wire [11:0] _1523;
    wire [11:0] _1514;
    wire _1524;
    wire [11:0] _1525;
    wire [7:0] _1512;
    wire _1513;
    wire [11:0] _1526;
    wire [7:0] _1510;
    wire [7:0] _1509;
    wire [1:0] _1504;
    wire [1:0] _1503;
    wire _1437;
    wire _1429;
    wire _1438;
    wire _6;
    reg _1502;
    wire [1:0] _1505;
    wire [6:0] _1499;
    wire [8:0] _1506;
    wire [7:0] _1497;
    wire [8:0] _1498;
    wire [8:0] _1507;
    wire _1508;
    wire [7:0] _1511;
    wire [31:0] _1534;
    wire [31:0] _1479;
    wire [23:0] _1491;
    wire [31:0] _1492;
    wire [31:0] _1493;
    wire [31:0] _7;
    reg [31:0] _1480;
    wire [31:0] _1535;
    wire _1551;
    wire _1549;
    wire _1544;
    wire _1542;
    wire _1541;
    wire _1543;
    wire _1545;
    wire f_host_cov_we;
    wire _1553;
    wire _1552;
    wire _1554;
    wire [7:0] _11;
    reg [7:0] _1572;
    wire [7:0] _1564;
    wire [7:0] _1565;
    wire [7:0] _1566;
    wire [7:0] _12;
    reg [7:0] _1557;
    wire [7:0] _1567;
    wire [7:0] _1568;
    wire [7:0] _1569;
    wire [7:0] _1573;
    wire [127:0] _1578;
    wire [119:0] _1580;
    wire [127:0] _1581;
    wire [127:0] _1582;
    wire [127:0] _14;
    reg [127:0] _1579;
    wire [7:0] _2455;
    wire [3:0] _2453;
    wire [3:0] _2452;
    wire _2454;
    wire [7:0] _2456;
    wire [7:0] _2450;
    wire [3:0] _2448;
    wire [3:0] _2447;
    wire _2449;
    wire [7:0] _2451;
    wire [7:0] _2445;
    wire [3:0] _2443;
    wire [3:0] _2442;
    wire _2444;
    wire [7:0] _2446;
    wire [7:0] _2440;
    wire [3:0] _2438;
    wire [3:0] _2437;
    wire _2439;
    wire [7:0] _2441;
    wire [7:0] _2435;
    wire [3:0] _2433;
    wire [3:0] _2432;
    wire _2434;
    wire [7:0] _2436;
    wire [7:0] _2430;
    wire [3:0] _2428;
    wire [3:0] _2427;
    wire _2429;
    wire [7:0] _2431;
    wire [7:0] _2425;
    wire [3:0] _2423;
    wire [3:0] _2422;
    wire _2424;
    wire [7:0] _2426;
    wire [7:0] _2420;
    wire [3:0] _2418;
    wire [3:0] _2417;
    wire _2419;
    wire [7:0] _2421;
    wire [7:0] _2415;
    wire [3:0] _2413;
    wire [3:0] _2412;
    wire _2414;
    wire [7:0] _2416;
    wire [7:0] _2410;
    wire [3:0] _2408;
    wire [3:0] _2407;
    wire _2409;
    wire [7:0] _2411;
    wire [7:0] _2405;
    wire [3:0] _2403;
    wire [3:0] _2402;
    wire _2404;
    wire [7:0] _2406;
    wire [7:0] _2400;
    wire [3:0] _2398;
    wire [3:0] _2397;
    wire _2399;
    wire [7:0] _2401;
    wire [7:0] _2395;
    wire [3:0] _2393;
    wire [3:0] _2392;
    wire _2394;
    wire [7:0] _2396;
    wire [7:0] _2390;
    wire [3:0] _2388;
    wire [3:0] _2387;
    wire _2389;
    wire [7:0] _2391;
    wire [7:0] _2385;
    wire [3:0] _2383;
    wire [3:0] _2382;
    wire _2384;
    wire [7:0] _2386;
    wire [7:0] _1589;
    wire [7:0] _15;
    reg [7:0] _1588;
    wire [7:0] _1616;
    wire [7:0] _16;
    reg [7:0] _1615;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2013;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2365;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2380;
    wire [7:0] _2379;
    wire [3:0] _2377;
    wire [3:0] _2376;
    wire _2378;
    wire [7:0] _2381;
    wire [127:0] _2457;
    wire [127:0] _2458;
    wire _2459;
    wire _2513;
    wire _2524;
    wire _2460;
    wire _2525;
    wire _2540;
    wire [1:0] _2568;
    wire [1:0] _2567;
    wire [1:0] _2569;
    wire [7:0] _2570;
    wire [7:0] _2565;
    wire [7:0] _2547;
    wire [7:0] _2548;
    wire [7:0] _2549;
    wire [7:0] _24;
    reg [7:0] _2543;
    wire [1:0] _2558;
    wire [7:0] _2559;
    wire [7:0] _2557;
    wire [7:0] _2560;
    wire [7:0] _2561;
    wire [7:0] _2566;
    wire [7:0] _2571;
    wire [7:0] _2786;
    wire [7:0] _2787;
    wire [7:0] _2633;
    wire [7:0] _2632;
    wire [7:0] _2634;
    wire [7:0] _2630;
    wire [7:0] _2629;
    wire [7:0] _2628;
    wire [7:0] _2627;
    reg [7:0] _2631;
    wire [7:0] _2635;
    wire [7:0] _2636;
    wire [7:0] _2625;
    wire [7:0] _2626;
    wire [7:0] _2637;
    wire [7:0] _2687;
    wire [7:0] _2688;
    wire [7:0] _2690;
    wire [7:0] _2692;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2788;
    wire [7:0] _2824;
    wire _2783;
    wire _2782;
    wire _2780;
    wire _2781;
    wire _2779;
    wire _2778;
    wire _2777;
    wire [2:0] _2776;
    reg _2784;
    wire _2774;
    wire _2773;
    wire _2771;
    wire _2772;
    wire _2770;
    wire _2769;
    wire _2768;
    wire [2:0] _2767;
    reg _2775;
    wire _2765;
    wire _2764;
    wire _2762;
    wire _2763;
    wire _2761;
    wire _2760;
    wire _2759;
    wire [2:0] _2758;
    reg _2766;
    wire _2756;
    wire _2755;
    wire _2753;
    wire _2754;
    wire _2752;
    wire _2751;
    wire _2750;
    wire [2:0] _2749;
    reg _2757;
    wire _2747;
    wire _2746;
    wire _2744;
    wire _2745;
    wire _2743;
    wire _2742;
    wire _2741;
    wire [2:0] _2740;
    reg _2748;
    wire _2738;
    wire _2737;
    wire _2735;
    wire _2736;
    wire _2734;
    wire _2733;
    wire _2732;
    wire [2:0] _2731;
    reg _2739;
    wire _2729;
    wire _2728;
    wire _2726;
    wire _2727;
    wire _2725;
    wire _2724;
    wire _2723;
    wire [2:0] _2722;
    reg _2730;
    wire _2720;
    wire _2719;
    wire _2715;
    wire _2716;
    wire _2714;
    wire _2713;
    wire [3:0] _2815;
    wire [7:0] _2817;
    wire [1:0] _2812;
    wire [5:0] _2811;
    wire [7:0] _2813;
    wire [6:0] _2807;
    wire [7:0] _2809;
    wire _2806;
    wire [7:0] _2810;
    wire _2805;
    wire [7:0] _2814;
    wire _2804;
    wire [7:0] _2818;
    wire [7:0] _2819;
    wire [3:0] _2682;
    wire [7:0] _2684;
    wire [5:0] _2678;
    wire [7:0] _2680;
    wire [6:0] _2674;
    wire [7:0] _2676;
    wire [7:0] _2671;
    wire [7:0] _2670;
    wire [7:0] _2669;
    reg [7:0] _2673;
    wire _2653;
    wire [7:0] _2677;
    wire _2652;
    wire [7:0] _2681;
    wire _2651;
    wire [7:0] _2685;
    wire _2638;
    wire f_a_tx_en;
    wire [7:0] _2686;
    wire [7:0] _2802;
    wire [7:0] _2797;
    wire [7:0] _2796;
    wire [7:0] _2798;
    wire [7:0] _2794;
    wire [7:0] _2793;
    wire [7:0] _2792;
    wire [7:0] _2791;
    reg [7:0] _2795;
    wire [7:0] _2799;
    wire [7:0] _2800;
    wire [7:0] _2622;
    wire [7:0] _2620;
    wire [7:0] _2623;
    wire [7:0] _2618;
    wire [7:0] _2617;
    wire [7:0] _2616;
    wire [7:0] _2615;
    reg [7:0] _2619;
    wire [7:0] f_a_mask;
    wire [7:0] _2789;
    wire [7:0] _2790;
    wire [7:0] _2801;
    wire [7:0] _2803;
    wire [7:0] _2820;
    wire _2609;
    wire f_drive;
    wire _2611;
    wire [7:0] _2821;
    wire [7:0] _2823;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2710;
    wire [23:0] _2705;
    wire [2:0] _2706;
    reg _2721;
    wire [7:0] _2785;
    wire [7:0] _2825;
    reg [1:0] _2869;
    wire [3:0] _2876;
    reg _2835;
    wire [3:0] _2842;
    reg [1:0] _2831;
    wire [1:0] _2828;
    wire [3:0] _2832;
    wire [3:0] _2827;
    wire [1:0] _2826;
    reg [3:0] _2877;
    reg _2882;
    wire _7827;
    wire _7826;
    wire [7:0] _7828;
    wire [7:0] _2938;
    wire [7:0] _34;
    reg [7:0] _2917;
    wire [7:0] _35;
    wire [7:0] _7821;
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
    wire _3076;
    wire _3077;
    reg [7:0] _3078;
    wire [4:0] _3069;
    wire _3070;
    wire _3071;
    reg [7:0] _3072;
    wire [4:0] _3063;
    wire _3064;
    wire _3065;
    reg [7:0] _3066;
    wire [4:0] _3057;
    wire _3058;
    wire _3059;
    reg [7:0] _3060;
    wire [4:0] _3051;
    wire _3052;
    wire _3053;
    reg [7:0] _3054;
    wire [4:0] _3045;
    wire _3046;
    wire _3047;
    reg [7:0] _3048;
    wire [4:0] _3039;
    wire _3040;
    wire _3041;
    reg [7:0] _3042;
    wire [4:0] _3033;
    wire _3034;
    wire _3035;
    reg [7:0] _3036;
    wire [4:0] _3027;
    wire _3028;
    wire _3029;
    reg [7:0] _3030;
    wire [4:0] _3021;
    wire _3022;
    wire _3023;
    reg [7:0] _3024;
    wire [4:0] _3015;
    wire _3016;
    wire _3017;
    reg [7:0] _3018;
    wire [4:0] _3009;
    wire _3010;
    wire _3011;
    reg [7:0] _3012;
    wire [4:0] _3003;
    wire _3004;
    wire _3005;
    reg [7:0] _3006;
    wire [4:0] _2997;
    wire _2998;
    wire _2999;
    reg [7:0] _3000;
    wire [4:0] _2991;
    wire _2992;
    wire _2993;
    reg [7:0] _2994;
    wire [4:0] _2985;
    wire _2986;
    wire _2987;
    reg [7:0] _2988;
    wire [4:0] _2979;
    wire _2980;
    wire _2981;
    reg [7:0] _2982;
    wire [4:0] _2973;
    wire _2974;
    wire _2975;
    reg [7:0] _2976;
    wire [4:0] _2967;
    wire [4:0] _2949;
    wire [4:0] _2950;
    wire [4:0] _2944;
    wire [4:0] _2945;
    wire [4:0] _2951;
    reg [4:0] _2954;
    wire [4:0] _36;
    wire _2968;
    wire _2969;
    reg [7:0] _2970;
    wire [4:0] _2963;
    wire [4:0] _2964;
    wire [4:0] _37;
    reg [4:0] _2948;
    reg [7:0] _3157;
    wire [7:0] _38;
    wire [7:0] _7818;
    wire [7:0] _7812;
    wire [7:0] _7811;
    wire [7:0] _7810;
    wire [7:0] _7809;
    wire [7:0] _7808;
    wire [2:0] _3696;
    wire _3697;
    wire _3698;
    wire [47:0] _3695;
    reg [47:0] _3699;
    wire [2:0] _3690;
    wire _3691;
    wire _3692;
    reg [47:0] _3693;
    wire [2:0] _3684;
    wire _3685;
    wire _3686;
    reg [47:0] _3687;
    wire [2:0] _3678;
    wire _3679;
    wire _3680;
    reg [47:0] _3681;
    wire [2:0] _3672;
    wire _3673;
    wire _3674;
    reg [47:0] _3675;
    wire [2:0] _3666;
    wire _3667;
    wire _3668;
    reg [47:0] _3669;
    wire [2:0] _3660;
    wire _3661;
    wire _3662;
    reg [47:0] _3663;
    wire [2:0] _3166;
    wire [2:0] _3167;
    wire [2:0] _39;
    reg [2:0] _3164;
    wire _3655;
    wire _3656;
    wire [1:0] _2864;
    wire [1:0] _2866;
    wire [2:0] _3635;
    wire [28:0] _3175;
    wire [28:0] _3174;
    wire [28:0] _3177;
    wire [28:0] _3178;
    wire [2:0] _3171;
    wire _3173;
    wire [28:0] _3179;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3633;
    wire [2:0] _3197;
    wire _3193;
    wire _3194;
    wire _3191;
    wire _3195;
    wire [2:0] _3198;
    wire _3188;
    wire _3189;
    wire _3186;
    wire _3185;
    wire _3187;
    wire _3190;
    wire [2:0] _3200;
    wire _3181;
    wire [2:0] _3201;
    wire [2:0] _41;
    reg [2:0] _3184;
    wire _3624;
    wire [2:0] _3626;
    wire [2:0] _3218;
    wire _3214;
    wire _3215;
    wire _3212;
    wire _3216;
    wire [2:0] _3219;
    wire _3209;
    wire _3210;
    wire _3207;
    wire _3206;
    wire _3208;
    wire _3211;
    wire [2:0] _3221;
    wire _3202;
    wire [2:0] _3222;
    wire [2:0] _42;
    reg [2:0] _3205;
    wire _3621;
    wire [2:0] _3623;
    wire [2:0] _3627;
    wire [2:0] _3239;
    wire _3235;
    wire _3236;
    wire _3233;
    wire _3237;
    wire [2:0] _3240;
    wire _3230;
    wire _3231;
    wire _3228;
    wire _3227;
    wire _3229;
    wire _3232;
    wire [2:0] _3242;
    wire _3223;
    wire [2:0] _3243;
    wire [2:0] _43;
    reg [2:0] _3226;
    wire _3617;
    wire [2:0] _3619;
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
    wire [2:0] _44;
    reg [2:0] _3247;
    wire _3614;
    wire [2:0] _3616;
    wire [2:0] _3620;
    wire [2:0] _3628;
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
    wire [2:0] _45;
    reg [2:0] _3268;
    wire _3609;
    wire [2:0] _3611;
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
    wire [2:0] _46;
    reg [2:0] _3289;
    wire _3606;
    wire [2:0] _3608;
    wire [2:0] _3612;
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
    wire [2:0] _47;
    reg [2:0] _3310;
    wire _3602;
    wire [2:0] _3604;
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
    wire [2:0] _48;
    reg [2:0] _3331;
    wire _3599;
    wire [2:0] _3601;
    wire [2:0] _3605;
    wire [2:0] _3613;
    wire [2:0] _3629;
    wire _3594;
    wire _3593;
    wire _3595;
    wire _3591;
    wire _3590;
    wire _3592;
    wire _3596;
    wire _3587;
    wire _3586;
    wire _3588;
    wire _3584;
    wire _3583;
    wire _3585;
    wire _3589;
    wire _3597;
    wire [2:0] _3630;
    wire [2:0] _3367;
    wire _3363;
    wire _3364;
    wire _3361;
    wire _3365;
    wire [2:0] _3368;
    wire _3358;
    wire _3359;
    wire _3357;
    wire _3360;
    wire [2:0] _3370;
    wire _3351;
    wire [2:0] _3356;
    wire _3349;
    wire [2:0] _3371;
    wire [2:0] _49;
    reg [2:0] _3354;
    wire _3572;
    wire _3571;
    wire _3573;
    wire [2:0] _3575;
    wire [2:0] _3389;
    wire _3385;
    wire _3386;
    wire _3383;
    wire _3387;
    wire [2:0] _3390;
    wire _3380;
    wire _3381;
    wire _3379;
    wire _3382;
    wire [2:0] _3392;
    wire _3373;
    wire [2:0] _3378;
    wire _3372;
    wire [2:0] _3393;
    wire [2:0] _50;
    reg [2:0] _3376;
    wire _3567;
    wire _3566;
    wire _3568;
    wire [2:0] _3570;
    wire _3576;
    wire [2:0] _3577;
    wire [2:0] _3411;
    wire _3407;
    wire _3408;
    wire _3405;
    wire _3409;
    wire [2:0] _3412;
    wire _3402;
    wire _3403;
    wire _3401;
    wire _3404;
    wire [2:0] _3414;
    wire _3395;
    wire [2:0] _3400;
    wire _3394;
    wire [2:0] _3415;
    wire [2:0] _51;
    reg [2:0] _3398;
    wire _3560;
    wire _3559;
    wire _3561;
    wire [2:0] _3563;
    wire [2:0] _3433;
    wire _3429;
    wire _3430;
    wire _3427;
    wire _3431;
    wire [2:0] _3434;
    wire _3424;
    wire _3425;
    wire _3423;
    wire _3426;
    wire [2:0] _3436;
    wire _3417;
    wire [2:0] _3422;
    wire _3416;
    wire [2:0] _3437;
    wire [2:0] _52;
    reg [2:0] _3420;
    wire _3555;
    wire _3554;
    wire _3556;
    wire [2:0] _3558;
    wire _3564;
    wire [2:0] _3565;
    wire _3578;
    wire [2:0] _3579;
    wire [2:0] _3455;
    wire _3451;
    wire _3452;
    wire _3449;
    wire _3453;
    wire [2:0] _3456;
    wire _3446;
    wire _3447;
    wire _3445;
    wire _3448;
    wire [2:0] _3458;
    wire _3439;
    wire [2:0] _3444;
    wire _3438;
    wire [2:0] _3459;
    wire [2:0] _53;
    reg [2:0] _3442;
    wire _3546;
    wire _3545;
    wire _3547;
    wire [2:0] _3549;
    wire [2:0] _3477;
    wire _3473;
    wire _3474;
    wire _3471;
    wire _3475;
    wire [2:0] _3478;
    wire _3468;
    wire _3469;
    wire _3467;
    wire _3470;
    wire [2:0] _3480;
    wire _3461;
    wire [2:0] _3466;
    wire _3460;
    wire [2:0] _3481;
    wire [2:0] _54;
    reg [2:0] _3464;
    wire _3541;
    wire _3540;
    wire _3542;
    wire [2:0] _3544;
    wire _3550;
    wire [2:0] _3551;
    wire [2:0] _3499;
    wire _3495;
    wire _3496;
    wire _3493;
    wire _3497;
    wire [2:0] _3500;
    wire _3490;
    wire _3491;
    wire _3489;
    wire _3492;
    wire [2:0] _3502;
    wire _3483;
    wire [2:0] _3488;
    wire _3482;
    wire [2:0] _3503;
    wire [2:0] _55;
    reg [2:0] _3486;
    wire _3534;
    wire _3533;
    wire _3535;
    wire [2:0] _3537;
    wire [2:0] _3521;
    wire _3517;
    wire _3518;
    wire _3515;
    wire _3519;
    wire [2:0] _3522;
    wire _3512;
    wire _3513;
    wire _3511;
    wire _3514;
    wire [2:0] _3524;
    wire _3505;
    wire [2:0] _3510;
    wire _3504;
    wire [2:0] _3525;
    wire [2:0] _56;
    reg [2:0] _3508;
    wire _3529;
    wire _3528;
    wire _3530;
    wire [2:0] _3532;
    wire _3538;
    wire [2:0] _3539;
    wire _3552;
    wire [2:0] _3553;
    wire _3580;
    wire [2:0] _3581;
    wire [2:0] _3582;
    wire [2:0] _3631;
    wire [2:0] _3526;
    wire _3632;
    wire [28:0] _3634;
    wire [31:0] _3636;
    wire [47:0] _3637;
    reg [47:0] _3640;
    wire [47:0] _57;
    reg [47:0] _3657;
    wire [2:0] _3650;
    wire [2:0] _3651;
    wire [2:0] _58;
    reg [2:0] _3648;
    reg [47:0] _3700;
    wire [47:0] _59;
    wire [7:0] _7807;
    wire [2:0] _7806;
    reg [7:0] _7813;
    wire [7:0] _7815;
    wire [7:0] _7804;
    wire [7:0] _7803;
    wire [7:0] _7802;
    wire [31:0] _61;
    wire _3701;
    wire _3702;
    wire [31:0] _3704;
    wire [31:0] _62;
    wire [7:0] _7801;
    wire [1:0] _7800;
    reg [7:0] _7805;
    wire [5:0] _7794;
    wire [7:0] _7795;
    wire [7:0] _7793;
    wire [7:0] _7791;
    wire [15:0] _63;
    wire [7:0] _7790;
    wire [7:0] _64;
    wire [3:0] _7788;
    wire [7:0] _7789;
    wire [7:0] _7786;
    wire [3:0] _7784;
    wire [7:0] _7785;
    wire [23:0] _3708;
    wire [23:0] _65;
    wire [7:0] _7782;
    wire [7:0] _7781;
    wire [7:0] _7780;
    wire [7:0] _7779;
    wire [7:0] _7778;
    wire [7:0] _3744;
    wire _3740;
    wire _3741;
    wire _3732;
    wire _3729;
    wire _3730;
    wire _3726;
    wire _3723;
    wire _3724;
    wire _3725;
    wire _3727;
    wire _3731;
    wire _3733;
    wire _3719;
    wire _3734;
    wire _3735;
    wire _3742;
    wire [7:0] _3745;
    wire [7:0] _3747;
    wire [7:0] _66;
    reg [7:0] _3738;
    wire [7:0] _3786;
    wire _3782;
    wire _3783;
    wire _3774;
    wire _3771;
    wire _3772;
    wire _3768;
    wire _3765;
    wire _3766;
    wire _3767;
    wire _3769;
    wire _3773;
    wire _3775;
    wire _3718;
    wire _3760;
    wire _3761;
    wire _3776;
    wire _3777;
    wire _3784;
    wire [7:0] _3787;
    wire [7:0] _3789;
    wire [7:0] _67;
    reg [7:0] _3780;
    wire [7:0] _3832;
    wire _3828;
    wire _3829;
    wire _3822;
    wire _3823;
    wire _3830;
    wire [7:0] _3833;
    wire [7:0] _3835;
    wire [7:0] _68;
    reg [7:0] _3826;
    wire [7:0] _3845;
    wire _3841;
    wire _3842;
    wire _3843;
    wire [7:0] _3846;
    wire [7:0] _3848;
    wire [7:0] _69;
    reg [7:0] _3839;
    wire [7:0] _3877;
    wire _3873;
    wire _3874;
    wire _3875;
    wire [7:0] _3878;
    wire _3862;
    wire _3861;
    wire _3863;
    wire _3864;
    wire _70;
    reg _3711;
    wire [7:0] _3880;
    wire [7:0] _71;
    reg [7:0] _3871;
    wire [39:0] _3881;
    wire [39:0] _72;
    wire [7:0] _7777;
    wire [3:0] _7776;
    reg [7:0] _7797;
    wire [7:0] _7773;
    wire [6:0] _73;
    wire [7:0] _7771;
    wire [7:0] _7770;
    wire [4:0] _7767;
    wire _7765;
    wire [7:0] _7768;
    wire [7:0] _7764;
    wire [7:0] _7763;
    wire [7:0] _7762;
    wire [7:0] _7761;
    wire _3937;
    wire _3899;
    wire _3933;
    wire _3938;
    wire _3940;
    wire _74;
    reg _3936;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7760;
    wire [3:0] _3949;
    wire _3951;
    wire [7:0] _3952;
    wire [7:0] _3953;
    wire [7:0] _78;
    reg [7:0] _2698;
    wire [3:0] _3954;
    wire _3956;
    wire [7:0] _3957;
    wire [7:0] _3958;
    wire [7:0] _79;
    reg [7:0] _2701;
    wire [3:0] _3959;
    wire _3961;
    wire [7:0] _3962;
    wire [7:0] _3963;
    wire [7:0] _80;
    reg [7:0] _2704;
    wire [3:0] _7758;
    reg [7:0] _7774;
    wire [7:0] _7756;
    wire [2:0] _4015;
    wire [2:0] _3985;
    wire [2:0] _3986;
    wire [2:0] _4016;
    wire [2:0] _4018;
    wire [2:0] _4020;
    wire [2:0] _81;
    reg [2:0] _3982;
    wire [7:0] _4079;
    wire [2:0] _4072;
    wire [2:0] _4042;
    wire [2:0] _4043;
    wire [2:0] _4073;
    wire [2:0] _4075;
    wire [2:0] _4077;
    wire [2:0] _82;
    reg [2:0] _4039;
    wire [7:0] _4078;
    wire [15:0] _4080;
    wire [15:0] _83;
    wire [7:0] _7755;
    wire [7:0] _7754;
    wire [7:0] _7753;
    wire [23:0] _4085;
    wire [23:0] _4097;
    wire [3:0] _4093;
    wire _4095;
    wire _4091;
    wire _4089;
    wire _4092;
    wire _4096;
    wire [23:0] _4098;
    wire [23:0] _4099;
    wire [23:0] _4100;
    wire [23:0] _84;
    reg [23:0] _4086;
    wire [7:0] _7752;
    wire [31:0] _4101;
    wire [31:0] _4102;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7751;
    wire [5:0] _87;
    wire [7:0] _7750;
    wire [2:0] _4175;
    wire [2:0] _4177;
    wire [2:0] _88;
    reg [2:0] _4174;
    wire [2:0] _89;
    wire _4170;
    wire [2:0] _4160;
    wire [2:0] _4157;
    wire [2:0] _4161;
    wire [2:0] _4153;
    wire [2:0] _4154;
    wire [2:0] _4162;
    wire _4145;
    wire _4138;
    wire _4139;
    wire _4140;
    wire _4141;
    wire _4146;
    wire _4147;
    wire _4133;
    wire _4134;
    wire _4135;
    wire _4130;
    wire _4131;
    wire _4185;
    wire _4187;
    wire [1:0] _4189;
    wire _4182;
    wire _4184;
    wire [1:0] _4191;
    wire [1:0] _4192;
    wire [1:0] _90;
    reg [1:0] _4127;
    wire _4128;
    wire _4129;
    wire _4132;
    wire _4136;
    wire _91;
    reg _1496;
    wire _4121;
    wire _4120;
    wire _4122;
    wire _4118;
    wire _4115;
    wire _4110;
    wire _4111;
    wire _4112;
    wire _4113;
    wire _4116;
    wire [1:0] _1562;
    wire [1:0] _1561;
    wire _1563;
    wire _4195;
    wire _1476;
    wire _1477;
    wire _4196;
    wire _92;
    reg _1538;
    wire _4117;
    wire _4119;
    wire _4123;
    wire _4107;
    wire _4106;
    wire _4108;
    wire _4124;
    wire _4137;
    wire _4148;
    wire [2:0] _4163;
    wire _4165;
    wire _4166;
    wire _4171;
    wire _4203;
    wire _4199;
    wire _4198;
    wire _4200;
    wire _4201;
    wire _93;
    reg _3884;
    wire _4205;
    wire _94;
    reg _4169;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1436;
    wire [7:0] _1433;
    wire _3866;
    wire _3867;
    wire _4206;
    wire _4207;
    wire _98;
    reg _1428;
    wire _1424;
    wire _1425;
    wire _3865;
    wire _3868;
    wire _4209;
    wire _4211;
    wire _99;
    reg _2875;
    wire _100;
    wire _3836;
    wire _4216;
    wire _4218;
    wire _101;
    reg _4214;
    wire _102;
    wire _4219;
    wire f_pkt_drop1;
    wire _103;
    wire _4221;
    wire f_pkt_drop0;
    wire _104;
    wire _4228;
    wire _4226;
    wire _3820;
    wire _3813;
    wire _3821;
    wire _3758;
    wire _3754;
    wire _3759;
    wire _4223;
    wire _105;
    wire _4224;
    wire _4225;
    wire _4227;
    wire _4229;
    wire _4231;
    wire _4233;
    wire _106;
    reg _2872;
    wire _107;
    wire [7:0] _7748;
    wire _4235;
    wire [7:0] _4236;
    wire [7:0] _4237;
    wire [7:0] _108;
    reg [7:0] _2695;
    wire [7:0] _7747;
    wire [7:0] _7745;
    wire _109;
    wire _110;
    wire _111;
    wire _7742;
    wire _112;
    wire _7741;
    wire _2836;
    wire _2837;
    wire _113;
    wire _4247;
    wire _4246;
    wire _4248;
    wire _4249;
    wire _4251;
    wire _4240;
    wire _4239;
    wire _4241;
    wire _4242;
    wire _114;
    reg _4245;
    wire _4253;
    wire _4255;
    wire _115;
    reg _2910;
    wire [3:0] _4272;
    wire [3:0] _4270;
    wire [3:0] _4273;
    wire _3644;
    wire [2:0] _4261;
    wire _4263;
    wire _4259;
    wire _4260;
    wire _4264;
    wire _4267;
    wire _116;
    reg _3643;
    wire _3645;
    wire _3159;
    wire _3160;
    wire _3161;
    wire _4268;
    wire [3:0] _4274;
    reg [3:0] _4277;
    wire [3:0] _117;
    wire _2904;
    wire _2905;
    wire [4:0] _4281;
    wire [3:0] _4278;
    wire _4280;
    wire [4:0] _4282;
    wire [4:0] _4283;
    wire [4:0] _118;
    reg [4:0] _2897;
    wire [5:0] _2898;
    wire _2899;
    wire _2900;
    wire _2894;
    wire _2901;
    wire [4:0] _4288;
    wire _4287;
    wire [5:0] _4289;
    wire [3:0] _4284;
    wire _4286;
    wire [5:0] _4290;
    wire [5:0] _4291;
    wire [5:0] _119;
    reg [5:0] _2885;
    wire [4:0] _2886;
    wire _2888;
    wire [4:0] _2890;
    wire [5:0] _2891;
    wire _2892;
    wire _2893;
    wire _2902;
    wire _2906;
    wire _2907;
    wire _2911;
    wire _120;
    wire _4296;
    wire _4298;
    wire _4294;
    wire _4300;
    wire _4301;
    wire _4302;
    wire _4292;
    wire _4303;
    wire _4305;
    wire _121;
    reg _2841;
    wire _122;
    wire [1:0] _7674;
    wire [1:0] _7670;
    wire _7661;
    wire [1:0] _7663;
    wire _7660;
    wire [1:0] _7665;
    wire _7659;
    wire [1:0] _7667;
    wire [1:0] _7668;
    wire [7:0] _1415;
    wire _1417;
    wire _1408;
    wire [15:0] _1403;
    wire _1404;
    wire _1405;
    wire _1402;
    wire _1406;
    wire _1409;
    wire [3:0] _1399;
    wire _1401;
    wire _1410;
    wire _1397;
    wire _1393;
    wire _1394;
    wire _1391;
    wire _1395;
    wire _1398;
    wire _1389;
    wire [15:0] _1384;
    wire _1385;
    wire _1382;
    wire _1386;
    wire _1380;
    wire _1387;
    wire _1390;
    wire [1:0] _1379;
    reg _1411;
    wire _1378;
    wire _1412;
    wire [15:0] _1363;
    wire _1365;
    wire [16:0] _1358;
    wire [15:0] _1354;
    wire [16:0] _1355;
    wire [16:0] _1356;
    reg [16:0] _1359;
    wire _1360;
    wire _1361;
    wire [15:0] _1350;
    wire _1352;
    wire [13:0] _1342;
    wire [16:0] _1343;
    wire [15:0] _1340;
    wire [16:0] _1341;
    wire [16:0] _1344;
    reg [16:0] _1347;
    wire [16:0] _1339;
    wire _1348;
    wire _1349;
    wire _1353;
    wire _1362;
    wire [1:0] _1281;
    reg [15:0] _1336;
    wire _1338;
    wire _1366;
    wire [7:0] _1330;
    wire _1332;
    wire _1333;
    wire _1329;
    wire _1334;
    wire [7:0] _1323;
    wire [7:0] _1321;
    wire [7:0] _1322;
    wire [7:0] _1324;
    wire _1326;
    wire _1327;
    wire _1335;
    wire _1367;
    wire _1377;
    wire _1413;
    wire _1414;
    wire _1418;
    wire f_fire3;
    wire [7:0] _906;
    wire _908;
    wire _894;
    wire _890;
    wire _891;
    wire _888;
    wire _892;
    wire _895;
    wire [3:0] _885;
    wire _887;
    wire _896;
    wire _880;
    wire _876;
    wire _877;
    wire _874;
    wire _878;
    wire _881;
    wire _872;
    wire [15:0] _867;
    wire _868;
    wire _862;
    wire _869;
    wire _860;
    wire _870;
    wire _873;
    wire [1:0] _859;
    reg _897;
    wire _858;
    wire _898;
    wire [15:0] _758;
    wire _760;
    wire [15:0] _749;
    wire [16:0] _750;
    wire [16:0] _751;
    reg [16:0] _754;
    wire _755;
    wire _756;
    wire [15:0] _745;
    wire _747;
    wire [16:0] _738;
    wire [15:0] _498;
    wire [16:0] _499;
    wire [16:0] _739;
    reg [16:0] _742;
    wire [16:0] _451;
    wire _743;
    wire _744;
    wire _748;
    wire _757;
    wire [1:0] _437;
    reg [15:0] _447;
    wire _449;
    wire _761;
    wire [7:0] _431;
    wire _433;
    wire _434;
    wire _417;
    wire _435;
    wire [7:0] _410;
    wire [7:0] _408;
    wire [7:0] _409;
    wire [7:0] _411;
    wire _413;
    wire _7404;
    wire [127:0] _7405;
    wire [2:0] _7396;
    wire [2:0] _7398;
    wire [2:0] _7392;
    wire _7387;
    wire [2:0] _7389;
    wire [7:0] _2859;
    wire _2861;
    wire _2862;
    wire _2857;
    wire _2858;
    wire f_unexp_now;
    wire _4309;
    wire _4310;
    wire _4312;
    wire _4313;
    wire _4308;
    wire _4306;
    wire _4314;
    wire _123;
    reg _2854;
    wire _2855;
    wire [15:0] _7381;
    wire [15:0] _7377;
    wire [15:0] _7378;
    wire _7374;
    wire _7375;
    wire _7376;
    wire [15:0] _7379;
    wire _7371;
    wire _2602;
    wire _2603;
    wire _2600;
    wire _2604;
    wire _1954;
    wire [5:0] _4363;
    wire [5:0] _124;
    reg [5:0] _1953;
    wire [5:0] _4355;
    wire [5:0] _4354;
    wire [5:0] _4356;
    wire _4352;
    wire _4351;
    wire _4353;
    wire [5:0] _4357;
    wire [5:0] _4348;
    wire [5:0] _4347;
    wire [5:0] _4349;
    wire _4345;
    wire _4344;
    wire _4346;
    wire [5:0] _4350;
    wire _1371;
    wire _1370;
    wire _1372;
    wire _1373;
    wire _1374;
    wire [3:0] _1368;
    reg _1375;
    wire _1376;
    wire _4342;
    wire _4340;
    wire _4338;
    wire _766;
    wire _765;
    wire _767;
    wire _771;
    wire _772;
    wire [3:0] _763;
    reg _850;
    wire _851;
    wire _4337;
    wire _4339;
    wire _4341;
    wire _4343;
    wire [5:0] _4358;
    wire _4359;
    wire _4360;
    wire _4336;
    wire _4361;
    wire _4331;
    wire _4332;
    wire _4333;
    wire _4326;
    wire _4327;
    wire _4328;
    wire _4321;
    wire _4322;
    wire _4323;
    wire [5:0] _4330;
    wire [5:0] _4325;
    wire [5:0] _4320;
    wire [7:0] _1224;
    wire _1226;
    wire _1217;
    wire _1213;
    wire _1214;
    wire _1211;
    wire _1215;
    wire _1218;
    wire [3:0] _1208;
    wire _1210;
    wire _1219;
    wire _1206;
    wire _1202;
    wire _1203;
    wire _1200;
    wire _1204;
    wire _1207;
    wire _1198;
    wire [15:0] _1193;
    wire _1194;
    wire _1188;
    wire _1195;
    wire _1186;
    wire _1196;
    wire _1199;
    wire [1:0] _1185;
    reg _1220;
    wire _1184;
    wire _1221;
    wire _1177;
    wire _1176;
    wire _1178;
    wire _1179;
    wire _1180;
    wire [3:0] _1174;
    reg _1181;
    wire _1182;
    wire [15:0] _1169;
    wire _1171;
    wire [15:0] _1160;
    wire [16:0] _1161;
    wire [16:0] _1162;
    reg [16:0] _1165;
    wire _1166;
    wire _1167;
    wire [15:0] _1156;
    wire _1158;
    wire [16:0] _1149;
    wire [15:0] _1107;
    wire [16:0] _1108;
    wire [16:0] _1150;
    reg [16:0] _1153;
    wire [16:0] _1105;
    wire _1154;
    wire _1155;
    wire _1159;
    wire _1168;
    wire [1:0] _1101;
    reg [15:0] _1102;
    wire _1104;
    wire _1172;
    wire [7:0] _1095;
    wire _1097;
    wire _1098;
    wire _1094;
    wire _1099;
    wire [7:0] _1088;
    wire [7:0] _1086;
    wire [7:0] _1087;
    wire [7:0] _1089;
    wire _1091;
    wire _1092;
    wire _1100;
    wire _1173;
    wire _1183;
    wire _1222;
    wire _1223;
    wire _1227;
    wire f_fire2;
    wire [1:0] _1231;
    wire _940;
    wire f_valid3;
    wire [7:0] _930;
    wire f_valid2;
    wire [7:0] _924;
    wire [7:0] _918;
    wire [7:0] _912;
    wire [7:0] _913;
    wire [7:0] _919;
    wire [7:0] _925;
    wire [7:0] f_relevant;
    wire [7:0] _932;
    wire _934;
    wire _935;
    wire f_amb_now;
    wire _937;
    wire _941;
    wire [7:0] _904;
    wire [7:0] _4368;
    wire [7:0] _4369;
    wire _4365;
    wire [7:0] _4367;
    wire _4364;
    wire [7:0] _4370;
    wire [7:0] _4372;
    wire [7:0] _125;
    reg [7:0] _903;
    wire [7:0] f_multi_eff;
    wire [7:0] _1081;
    wire _1083;
    wire _1074;
    wire _1070;
    wire _1071;
    wire _1068;
    wire _1072;
    wire _1075;
    wire [15:0] _883;
    wire _4377;
    wire _4376;
    wire _4378;
    wire _4375;
    wire _4379;
    wire _4374;
    wire _4380;
    wire [14:0] _4373;
    wire [15:0] _4381;
    wire [15:0] _126;
    reg [15:0] _884;
    wire [3:0] _1065;
    wire _1067;
    wire _1076;
    wire _1063;
    wire _1059;
    wire _1060;
    wire _1057;
    wire _1061;
    wire _1064;
    wire _1055;
    wire [15:0] _1050;
    wire _1051;
    wire _1045;
    wire _1052;
    wire _1043;
    wire _1053;
    wire _1056;
    wire [1:0] _1042;
    reg _1077;
    wire [1:0] _4382;
    wire [1:0] _4383;
    wire [1:0] _127;
    reg [1:0] _855;
    wire _857;
    wire _1041;
    wire _1078;
    wire _4387;
    wire _4385;
    wire _4388;
    wire _4390;
    wire _4392;
    wire _128;
    reg _849;
    wire [7:0] _4896;
    wire _4897;
    wire [7:0] _4862;
    wire [7:0] _4863;
    wire [15:0] _4864;
    wire [15:0] _4858;
    wire [14:0] _4856;
    wire [15:0] _4857;
    wire [15:0] _4859;
    wire [14:0] _4853;
    wire [15:0] _4854;
    wire [14:0] _4846;
    wire [15:0] _4847;
    wire [15:0] _4849;
    wire [14:0] _4843;
    wire [15:0] _4844;
    wire [14:0] _4836;
    wire [15:0] _4837;
    wire [15:0] _4839;
    wire [14:0] _4833;
    wire [15:0] _4834;
    wire [14:0] _4826;
    wire [15:0] _4827;
    wire [15:0] _4829;
    wire [14:0] _4823;
    wire [15:0] _4824;
    wire [14:0] _4816;
    wire [15:0] _4817;
    wire [15:0] _4819;
    wire [14:0] _4813;
    wire [15:0] _4814;
    wire [14:0] _4806;
    wire [15:0] _4807;
    wire [15:0] _4809;
    wire [14:0] _4803;
    wire [15:0] _4804;
    wire [14:0] _4796;
    wire [15:0] _4797;
    wire [15:0] _4799;
    wire [14:0] _4793;
    wire [15:0] _4794;
    wire [14:0] _4786;
    wire [15:0] _4787;
    wire [15:0] _4789;
    wire [14:0] _4783;
    wire [15:0] _4784;
    wire [15:0] _4779;
    wire [15:0] _4780;
    wire _4781;
    wire [15:0] _4790;
    wire _4791;
    wire [15:0] _4800;
    wire _4801;
    wire [15:0] _4810;
    wire _4811;
    wire [15:0] _4820;
    wire _4821;
    wire [15:0] _4830;
    wire _4831;
    wire [15:0] _4840;
    wire _4841;
    wire [15:0] _4850;
    wire _4851;
    wire [15:0] _4860;
    wire [7:0] _4774;
    wire [6:0] _4771;
    wire [7:0] _4773;
    wire [7:0] _4775;
    wire [6:0] _4768;
    wire [7:0] _4770;
    wire [6:0] _4761;
    wire [7:0] _4763;
    wire [7:0] _4765;
    wire [6:0] _4758;
    wire [7:0] _4760;
    wire [6:0] _4751;
    wire [7:0] _4753;
    wire [7:0] _4755;
    wire [6:0] _4748;
    wire [7:0] _4750;
    wire [6:0] _4741;
    wire [7:0] _4743;
    wire [7:0] _4745;
    wire [6:0] _4738;
    wire [7:0] _4740;
    wire [6:0] _4731;
    wire [7:0] _4733;
    wire [7:0] _4735;
    wire [6:0] _4728;
    wire [7:0] _4730;
    wire [6:0] _4721;
    wire [7:0] _4723;
    wire [7:0] _4725;
    wire [6:0] _4718;
    wire [7:0] _4720;
    wire [6:0] _4711;
    wire [7:0] _4713;
    wire [7:0] _4715;
    wire [6:0] _4708;
    wire [7:0] _4710;
    wire [6:0] _4701;
    wire [7:0] _4703;
    wire [7:0] _4705;
    wire [6:0] _4698;
    wire [7:0] _4700;
    reg [7:0] _4694;
    wire _4414;
    wire [7:0] _4695;
    wire [7:0] _4413;
    wire [7:0] _4696;
    wire _4697;
    wire [7:0] _4706;
    wire _4707;
    wire [7:0] _4716;
    wire _4717;
    wire [7:0] _4726;
    wire _4727;
    wire [7:0] _4736;
    wire _4737;
    wire [7:0] _4746;
    wire _4747;
    wire [7:0] _4756;
    wire _4757;
    wire [7:0] _4766;
    wire _4767;
    wire [7:0] _4776;
    wire [15:0] _4777;
    wire _4407;
    wire [15:0] _4410;
    wire _4868;
    wire [15:0] _4870;
    wire [15:0] _4866;
    wire [15:0] _4871;
    wire [15:0] _129;
    reg [15:0] _3707;
    wire _4887;
    wire _4883;
    wire _4881;
    wire _4882;
    wire _4884;
    wire _4879;
    wire _4885;
    wire _4889;
    wire _4891;
    wire _130;
    reg _4405;
    wire [15:0] _4411;
    reg [15:0] _4865;
    wire _4895;
    wire _4893;
    wire _4898;
    wire _4398;
    reg _4401;
    wire _4397;
    wire _4402;
    wire _4899;
    wire [1:0] _4393;
    wire _4395;
    wire _4396;
    wire _4901;
    wire _131;
    reg _845;
    wire [15:0] _4916;
    wire [15:0] _4924;
    wire _4926;
    wire _4903;
    wire _4927;
    wire _4929;
    wire _4930;
    wire _4931;
    wire _4932;
    wire _4934;
    wire _4936;
    wire _132;
    reg _842;
    wire [2:0] _4940;
    wire [3:0] _4937;
    wire _4939;
    wire [2:0] _4941;
    wire [2:0] _4942;
    wire [2:0] _133;
    reg [2:0] _835;
    wire [1:0] _836;
    wire _838;
    wire _839;
    wire _846;
    wire _4950;
    wire _4951;
    wire [4:0] _4946;
    wire _4948;
    wire _4943;
    wire _4945;
    wire _4949;
    wire _4952;
    wire [7:0] _4953;
    wire [7:0] _4954;
    wire [7:0] _134;
    reg [7:0] _4922;
    wire _4962;
    wire _4963;
    wire [4:0] _4958;
    wire _4960;
    wire _4955;
    wire _4957;
    wire _4961;
    wire _4964;
    wire [7:0] _4965;
    wire [7:0] _4966;
    wire [7:0] _135;
    reg [7:0] _4919;
    wire [15:0] _4923;
    wire _4974;
    wire _4975;
    wire [4:0] _4970;
    wire _4972;
    wire _4967;
    wire _4969;
    wire _4973;
    wire _4976;
    wire [7:0] _4977;
    wire [7:0] _4978;
    wire [7:0] _136;
    reg [7:0] _4914;
    wire _4986;
    wire _4987;
    wire [4:0] _4982;
    wire _4984;
    wire _4979;
    wire _4981;
    wire _4985;
    wire _4988;
    wire [7:0] _4989;
    wire [7:0] _4990;
    wire [7:0] _137;
    reg [7:0] _4911;
    wire [15:0] _4915;
    wire [15:0] _5029;
    wire [15:0] _5030;
    wire [15:0] _5031;
    wire _5033;
    wire _5004;
    wire _5005;
    wire _5007;
    wire _5008;
    wire _5009;
    wire _5010;
    wire _5012;
    wire _138;
    reg g_crc_bad;
    wire _5006;
    wire _5023;
    wire [5:0] _5021;
    wire _5022;
    wire _5024;
    wire _5025;
    wire _5026;
    wire _5027;
    wire _5028;
    wire _5016;
    wire _5014;
    wire _5013;
    wire _5015;
    wire _5017;
    wire _139;
    reg g_resid_chk;
    wire _5034;
    wire _5036;
    wire _5038;
    wire _140;
    reg _832;
    wire _5042;
    wire _5040;
    wire _5043;
    wire _5045;
    wire _5047;
    wire _141;
    reg _824;
    wire [15:0] _5062;
    wire [15:0] _5070;
    wire _5072;
    wire _5049;
    wire _5073;
    wire _5075;
    wire _5076;
    wire _5077;
    wire _5078;
    wire _5080;
    wire _5082;
    wire _142;
    reg _821;
    wire _5090;
    wire _5091;
    wire [4:0] _5086;
    wire _5088;
    wire _5083;
    wire _5085;
    wire _5089;
    wire _5092;
    wire [7:0] _5093;
    wire [7:0] _5094;
    wire [7:0] _143;
    reg [7:0] _5068;
    wire _5102;
    wire _5103;
    wire [4:0] _5098;
    wire _5100;
    wire _5095;
    wire _5097;
    wire _5101;
    wire _5104;
    wire [7:0] _5105;
    wire [7:0] _5106;
    wire [7:0] _144;
    reg [7:0] _5065;
    wire [15:0] _5069;
    wire _5114;
    wire _5115;
    wire [4:0] _5110;
    wire _5112;
    wire _5107;
    wire _5109;
    wire _5113;
    wire _5116;
    wire [7:0] _5117;
    wire [7:0] _5118;
    wire [7:0] _145;
    reg [7:0] _5060;
    wire _5126;
    wire _5127;
    wire [4:0] _5122;
    wire _5124;
    wire _5119;
    wire _5121;
    wire _5125;
    wire _5128;
    wire [7:0] _5129;
    wire [7:0] _5130;
    wire [7:0] _146;
    reg [7:0] _5057;
    wire [15:0] _5061;
    wire [15:0] _5169;
    wire [15:0] _5170;
    wire [15:0] _5171;
    wire _5173;
    wire _5144;
    wire _5145;
    wire _5147;
    wire _5148;
    wire _5149;
    wire _5150;
    wire _5152;
    wire _147;
    reg g_crc_bad_0;
    wire _5146;
    wire _5163;
    wire _5162;
    wire _5164;
    wire _5165;
    wire _5166;
    wire _5167;
    wire _5168;
    wire _5156;
    wire _5154;
    wire _5153;
    wire _5155;
    wire _5157;
    wire _148;
    reg g_resid_chk_0;
    wire _5174;
    wire _5176;
    wire _5178;
    wire _149;
    reg _818;
    wire _5180;
    wire [7:0] _5181;
    wire [7:0] _5182;
    wire [7:0] _150;
    reg [7:0] _808;
    wire [6:0] _809;
    wire [6:0] _805;
    wire _810;
    wire _803;
    wire _801;
    wire _799;
    wire _797;
    wire _795;
    wire _793;
    wire _791;
    wire _790;
    wire _792;
    wire _794;
    wire _796;
    wire _798;
    wire _800;
    wire _802;
    wire f_flag6;
    wire [5:0] _788;
    wire [5:0] _5221;
    wire [5:0] _5219;
    wire [5:0] _5222;
    wire [5:0] _5215;
    wire [5:0] _5216;
    wire _5211;
    wire _5204;
    wire _5205;
    wire _5193;
    wire _5192;
    wire _5194;
    wire _5187;
    wire _5188;
    wire _5195;
    wire _5184;
    wire _5183;
    wire _5185;
    wire _5186;
    wire _5197;
    wire _151;
    reg _5191;
    wire _5206;
    wire _5203;
    wire _5207;
    wire _5200;
    wire _5201;
    wire _4874;
    wire _4872;
    wire _4873;
    wire _4875;
    reg _4878;
    wire _5198;
    wire _5199;
    wire _5202;
    wire _5208;
    wire _152;
    wire _5212;
    wire _5210;
    wire _5213;
    wire [5:0] _5224;
    reg [5:0] _5227;
    wire [5:0] f_rx_rc;
    wire _2959;
    wire _2960;
    wire _5229;
    wire _4256;
    wire _4257;
    wire _5230;
    wire _5233;
    wire _154;
    reg _2957;
    wire _2961;
    wire _2941;
    wire _2939;
    wire _5240;
    wire _5236;
    wire _5234;
    wire _5235;
    wire _5237;
    wire _5241;
    wire f_rx_push;
    wire _2940;
    wire _2942;
    wire _5217;
    wire [5:0] _5223;
    wire [5:0] _5242;
    reg [5:0] _5245;
    wire [5:0] f_rx_used;
    wire _789;
    wire _785;
    wire [6:0] _5265;
    wire [7:0] _5266;
    wire [3:0] _5261;
    wire [7:0] _5262;
    wire [5:0] _5258;
    wire [7:0] _5259;
    wire [6:0] _5255;
    wire [7:0] _5256;
    wire [1:0] _2667;
    wire _2660;
    wire [1:0] _2668;
    reg [7:0] _5264;
    wire [7:0] _5267;
    wire _5253;
    wire _5252;
    wire _5251;
    wire _5250;
    wire _5249;
    wire _5248;
    wire _5247;
    wire _5246;
    wire [7:0] _5254;
    wire [7:0] _4691;
    reg [7:0] _5268;
    wire [7:0] _5269;
    wire [7:0] _157;
    reg [7:0] f_tx_sr;
    wire _781;
    wire [7:0] _5271;
    wire _5274;
    wire [7:0] _5275;
    wire [7:0] _5276;
    wire [7:0] _158;
    reg [7:0] _5272;
    wire [7:0] _5297;
    wire _5281;
    wire [7:0] _5282;
    wire [7:0] _5283;
    wire [7:0] _159;
    reg [7:0] _5279;
    wire _5295;
    wire [7:0] _5298;
    wire [7:0] _5294;
    wire [1:0] _5290;
    wire [1:0] _5289;
    wire [1:0] _5291;
    wire [1:0] _5287;
    wire [1:0] _5286;
    wire [1:0] _5285;
    wire [1:0] _5284;
    reg [1:0] _5288;
    wire [1:0] _5292;
    reg [7:0] _5299;
    wire [7:0] _5300;
    wire [7:0] _160;
    reg [7:0] _775;
    wire _777;
    wire f_tx_head_mark;
    wire _5307;
    wire _5309;
    wire _5304;
    wire _5302;
    wire _5305;
    wire _5306;
    wire _5310;
    wire _161;
    reg f_tx_last;
    wire _1034;
    wire _1033;
    wire _1035;
    wire _1036;
    wire _1037;
    wire [3:0] _1031;
    reg _1038;
    wire _1039;
    wire [15:0] _1026;
    wire _1028;
    wire [15:0] _1017;
    wire [16:0] _1018;
    wire [16:0] _1019;
    reg [16:0] _1022;
    wire _1023;
    wire _1024;
    wire [15:0] _1013;
    wire _1015;
    wire [16:0] _1006;
    wire [15:0] _964;
    wire [16:0] _965;
    wire [16:0] _1007;
    reg [16:0] _1010;
    wire [16:0] _962;
    wire _1011;
    wire _1012;
    wire _1016;
    wire _1025;
    wire [15:0] _5333;
    wire [15:0] _5327;
    wire _5323;
    wire _5324;
    wire _5325;
    wire [15:0] _5328;
    wire _5320;
    wire _5321;
    wire [15:0] _5334;
    wire [15:0] _5336;
    wire [15:0] _162;
    reg [15:0] _446;
    wire _1267;
    wire [2:0] _1269;
    wire _1264;
    wire [2:0] _1266;
    wire _1270;
    wire [2:0] _1271;
    wire _1259;
    wire [2:0] _1261;
    wire _1256;
    wire [2:0] _1258;
    wire _1262;
    wire [2:0] _1263;
    wire _1272;
    wire [2:0] _1273;
    wire _1249;
    wire [2:0] _1251;
    wire _1246;
    wire [2:0] _1248;
    wire _1252;
    wire [2:0] _1253;
    wire _1241;
    wire [2:0] _1243;
    wire [111:0] _1236;
    wire [7:0] _1237;
    wire _1238;
    wire [2:0] _1240;
    wire _1244;
    wire [2:0] _1245;
    wire _1254;
    wire [2:0] _1255;
    wire _1274;
    wire [2:0] _1275;
    reg [2:0] f_adjage3;
    wire _1140;
    wire [2:0] _1142;
    wire _1137;
    wire [2:0] _1139;
    wire _1143;
    wire [2:0] _1144;
    wire _1132;
    wire [2:0] _1134;
    wire _1129;
    wire [2:0] _1131;
    wire _1135;
    wire [2:0] _1136;
    wire _1145;
    wire [2:0] _1146;
    wire _1122;
    wire [2:0] _1124;
    wire _1119;
    wire [2:0] _1121;
    wire _1125;
    wire [2:0] _1126;
    wire _1114;
    wire [2:0] _1116;
    wire [111:0] _1106;
    wire [7:0] _1110;
    wire _1111;
    wire [2:0] _1113;
    wire _1117;
    wire [2:0] _1118;
    wire _1127;
    wire [2:0] _1128;
    wire _1147;
    wire [2:0] _1148;
    reg [2:0] f_adjage2;
    wire _997;
    wire [2:0] _999;
    wire _994;
    wire [2:0] _996;
    wire _1000;
    wire [2:0] _1001;
    wire _989;
    wire [2:0] _991;
    wire _986;
    wire [2:0] _988;
    wire _992;
    wire [2:0] _993;
    wire _1002;
    wire [2:0] _1003;
    wire _979;
    wire [2:0] _981;
    wire _976;
    wire [2:0] _978;
    wire _982;
    wire [2:0] _983;
    wire _971;
    wire [2:0] _973;
    wire [111:0] _963;
    wire [7:0] _967;
    wire _968;
    wire [2:0] _970;
    wire _974;
    wire [2:0] _975;
    wire _984;
    wire [2:0] _985;
    wire _1004;
    wire [2:0] _1005;
    reg [2:0] f_adjage1;
    wire [2:0] _728;
    wire [2:0] _725;
    wire _5338;
    wire [2:0] _5340;
    wire _5337;
    wire [2:0] _5341;
    wire [2:0] _163;
    reg [2:0] f_tage0;
    wire _720;
    wire _721;
    wire _715;
    wire _722;
    wire _723;
    wire [2:0] _726;
    wire _712;
    wire _713;
    wire _711;
    wire _714;
    wire [2:0] _729;
    wire _708;
    wire _709;
    wire [2:0] _730;
    wire _706;
    wire [2:0] _731;
    wire [2:0] _702;
    wire [2:0] _699;
    wire _5343;
    wire [2:0] _5345;
    wire _5342;
    wire [2:0] _5346;
    wire [2:0] _164;
    reg [2:0] f_tage1;
    wire _694;
    wire _695;
    wire _689;
    wire _696;
    wire _697;
    wire [2:0] _700;
    wire _686;
    wire _687;
    wire _685;
    wire _688;
    wire [2:0] _703;
    wire _682;
    wire _683;
    wire [2:0] _704;
    wire _680;
    wire [2:0] _705;
    wire _732;
    wire [2:0] _733;
    wire [2:0] _674;
    wire [2:0] _671;
    wire _5348;
    wire [2:0] _5350;
    wire _5347;
    wire [2:0] _5351;
    wire [2:0] _165;
    reg [2:0] f_tage2;
    wire _666;
    wire _667;
    wire _661;
    wire _668;
    wire _669;
    wire [2:0] _672;
    wire _658;
    wire _659;
    wire _657;
    wire _660;
    wire [2:0] _675;
    wire _654;
    wire _655;
    wire [2:0] _676;
    wire _652;
    wire [2:0] _677;
    wire [2:0] _648;
    wire [2:0] _645;
    wire _5353;
    wire [2:0] _5355;
    wire _5352;
    wire [2:0] _5356;
    wire [2:0] _166;
    reg [2:0] f_tage3;
    wire _640;
    wire _641;
    wire _635;
    wire _642;
    wire _643;
    wire [2:0] _646;
    wire _632;
    wire _633;
    wire _631;
    wire _634;
    wire [2:0] _649;
    wire _628;
    wire _629;
    wire [2:0] _650;
    wire _626;
    wire [2:0] _651;
    wire _678;
    wire [2:0] _679;
    wire _734;
    wire [2:0] _735;
    wire [2:0] _618;
    wire [2:0] _615;
    wire _5358;
    wire [2:0] _5360;
    wire _5357;
    wire [2:0] _5361;
    wire [2:0] _167;
    reg [2:0] f_tage4;
    wire _610;
    wire _611;
    wire _605;
    wire _612;
    wire _613;
    wire [2:0] _616;
    wire _602;
    wire _603;
    wire _601;
    wire _604;
    wire [2:0] _619;
    wire _598;
    wire _599;
    wire [2:0] _620;
    wire _596;
    wire [2:0] _621;
    wire [2:0] _592;
    wire [2:0] _589;
    wire _5363;
    wire [2:0] _5365;
    wire _5362;
    wire [2:0] _5366;
    wire [2:0] _168;
    reg [2:0] f_tage5;
    wire _584;
    wire _585;
    wire _579;
    wire _586;
    wire _587;
    wire [2:0] _590;
    wire _576;
    wire _577;
    wire _575;
    wire _578;
    wire [2:0] _593;
    wire _572;
    wire _573;
    wire [2:0] _594;
    wire _570;
    wire [2:0] _595;
    wire _622;
    wire [2:0] _623;
    wire [2:0] _564;
    wire [2:0] _561;
    wire _5368;
    wire [2:0] _5370;
    wire _5367;
    wire [2:0] _5371;
    wire [2:0] _169;
    reg [2:0] f_tage6;
    wire _556;
    wire _557;
    wire _551;
    wire _558;
    wire _559;
    wire [2:0] _562;
    wire _548;
    wire _549;
    wire _547;
    wire _550;
    wire [2:0] _565;
    wire _544;
    wire _545;
    wire [2:0] _566;
    wire _542;
    wire [2:0] _567;
    wire [2:0] _538;
    wire [2:0] _535;
    wire _5373;
    wire [2:0] _5375;
    wire _5372;
    wire [2:0] _5376;
    wire [2:0] _170;
    reg [2:0] f_tage7;
    wire _516;
    wire _517;
    wire _511;
    wire _518;
    wire _533;
    wire [2:0] _536;
    wire _508;
    wire _509;
    wire _507;
    wire _510;
    wire [2:0] _539;
    wire _504;
    wire _505;
    wire [2:0] _540;
    wire [63:0] _5383;
    wire [63:0] _5382;
    wire [63:0] _5384;
    wire [63:0] _5381;
    wire [127:0] _5385;
    wire _5379;
    wire [127:0] _5380;
    wire [127:0] _5386;
    wire _5377;
    wire [127:0] _5387;
    wire [127:0] _171;
    reg [127:0] _398;
    wire _489;
    wire _490;
    wire [127:0] _491;
    wire [127:0] _495;
    wire [1:0] _5388;
    wire _5390;
    wire _5391;
    wire [127:0] _5392;
    wire [127:0] _172;
    reg [127:0] _486;
    wire _5395;
    wire [127:0] _5396;
    wire [127:0] _5397;
    wire _5393;
    wire [127:0] _5398;
    wire [127:0] _173;
    reg [127:0] _395;
    wire _481;
    wire _482;
    wire [127:0] _483;
    wire [127:0] _487;
    wire [1:0] _5399;
    wire _5401;
    wire _5402;
    wire [127:0] _5403;
    wire [127:0] _174;
    reg [127:0] _478;
    wire _5406;
    wire [127:0] _5407;
    wire [127:0] _5408;
    wire _5404;
    wire [127:0] _5409;
    wire [127:0] _175;
    reg [127:0] _392;
    wire _473;
    wire _474;
    wire [127:0] _475;
    wire [127:0] _479;
    wire [1:0] _5410;
    wire _5412;
    wire _5413;
    wire [127:0] _5414;
    wire [127:0] _176;
    reg [127:0] _469;
    wire [127:0] _470;
    wire _461;
    wire _462;
    wire [127:0] _463;
    wire [127:0] _471;
    wire [511:0] _496;
    wire [111:0] _497;
    wire [7:0] _501;
    wire _502;
    wire [2:0] _541;
    wire _568;
    wire [2:0] _569;
    wire _624;
    wire [2:0] _625;
    wire _736;
    wire [2:0] _737;
    reg [2:0] f_adjage0;
    reg [2:0] _5330;
    wire [2:0] _5332;
    wire [15:0] _7312;
    wire [15:0] _7309;
    wire _7305;
    wire _7306;
    wire [8:0] _530;
    wire _531;
    wire [5:0] _528;
    wire [5:0] _527;
    wire _529;
    wire [8:0] _522;
    wire [8:0] _5415;
    wire [8:0] _5416;
    wire [8:0] _5418;
    wire [8:0] _177;
    reg [8:0] _523;
    wire [2:0] _524;
    wire _526;
    wire [1:0] _520;
    reg f_tick;
    wire _7307;
    wire [15:0] _7310;
    wire [2:0] _5424;
    wire [2:0] _5425;
    wire [2:0] _5427;
    wire [2:0] _5428;
    wire [2:0] _178;
    reg [2:0] _2599;
    wire [1:0] _7297;
    wire _7299;
    wire _7286;
    wire _2537;
    wire _2538;
    wire _2532;
    wire _2529;
    wire _2530;
    wire _2526;
    wire _2527;
    wire _7282;
    wire _7280;
    wire _2480;
    wire _2475;
    wire _5438;
    wire _5440;
    wire _179;
    reg _2468;
    wire _2464;
    wire _2470;
    wire _7257;
    wire _7258;
    wire _7259;
    wire [1:0] _7262;
    wire _7250;
    wire _7251;
    wire _7252;
    wire _7253;
    wire [1:0] _7255;
    wire [2:0] _7236;
    wire [2:0] _7233;
    wire _7229;
    wire _7227;
    wire _7228;
    wire _7230;
    wire [2:0] _7234;
    wire _7225;
    wire [2:0] _7237;
    wire _7238;
    wire [2:0] _7219;
    wire _7215;
    wire _7213;
    wire _7214;
    wire _7216;
    wire [2:0] _7220;
    wire _7211;
    wire [2:0] _7222;
    wire _7223;
    wire _7239;
    wire _7240;
    wire _7241;
    wire _7207;
    wire _7205;
    wire _7208;
    wire [15:0] _7200;
    wire _7201;
    wire _7198;
    wire _7202;
    wire _7196;
    wire _7197;
    wire _7203;
    wire _7209;
    wire _7242;
    wire [1:0] _7244;
    wire [1:0] _7246;
    wire [1:0] _7192;
    wire _7186;
    wire [1:0] _7188;
    wire [1:0] _7190;
    wire [1:0] _7193;
    wire _5472;
    wire _5473;
    wire _180;
    reg _5443;
    wire _5485;
    wire _5483;
    wire _5484;
    reg _5486;
    wire _5487;
    wire _5488;
    wire _5480;
    wire _5477;
    wire _5474;
    wire _5475;
    wire _5478;
    wire _5479;
    wire _5481;
    wire _5489;
    wire _5491;
    wire _5493;
    wire _5495;
    wire _5497;
    wire _181;
    reg f_lane1_out;
    wire _4034;
    wire _4035;
    wire _4030;
    wire _4031;
    wire _4027;
    wire _4025;
    wire _4023;
    wire _4024;
    wire _4026;
    wire _4028;
    wire _4032;
    wire _4033;
    wire _4036;
    wire [1:0] _7195;
    wire _1797;
    wire _1794;
    wire [13:0] _1785;
    wire [15:0] _1786;
    wire [14:0] _1782;
    wire [15:0] _1783;
    wire [15:0] _1787;
    wire [14:0] _1779;
    wire [15:0] _1780;
    wire _1777;
    wire [15:0] _1788;
    reg [15:0] _1791;
    wire _1792;
    wire _1776;
    wire _1793;
    wire _1768;
    wire [17:0] _1745;
    wire [18:0] _1741;
    wire [18:0] _1739;
    reg [18:0] _1742;
    wire _1743;
    wire _1744;
    wire [18:0] _1746;
    wire [17:0] _1737;
    wire _1735;
    wire _1736;
    wire [18:0] _1738;
    wire _1747;
    wire [17:0] _1732;
    wire _1727;
    wire _1726;
    wire _1728;
    wire [16:0] _1722;
    wire _1715;
    wire [1:0] _1716;
    wire [3:0] _1717;
    wire [7:0] _1718;
    wire [15:0] _1719;
    wire [16:0] _1720;
    wire [16:0] _1713;
    wire [16:0] _1721;
    wire _1706;
    wire _7130;
    wire _7127;
    wire _7128;
    wire _7129;
    wire _1771;
    wire _1772;
    wire [15:0] _1712;
    wire [15:0] _7113;
    wire [15:0] _7114;
    wire [15:0] _7115;
    wire [15:0] _7117;
    wire [15:0] _7119;
    wire _5544;
    wire [16:0] _5536;
    reg [16:0] _5539;
    wire [16:0] _5531;
    wire [16:0] _5530;
    wire [16:0] _5532;
    reg [16:0] _5535;
    wire _5508;
    wire _5509;
    wire [4:0] _5504;
    wire _5506;
    wire _5501;
    wire _5503;
    wire _5507;
    wire _5510;
    wire [7:0] _5511;
    wire [7:0] _5512;
    wire [7:0] _182;
    reg [7:0] _5500;
    wire [8:0] _5548;
    wire [7:0] _5550;
    wire [7:0] _5551;
    wire [7:0] _5552;
    wire [7:0] _5554;
    wire [7:0] _183;
    reg [7:0] _5521;
    wire [8:0] _5547;
    wire [8:0] _5549;
    wire _5555;
    wire _5556;
    wire _5557;
    wire _5559;
    wire _184;
    reg g_extra;
    wire [16:0] _5540;
    wire [16:0] _5526;
    wire _5541;
    wire _5524;
    wire _5523;
    wire _5525;
    wire _5542;
    wire _5545;
    wire _5522;
    wire _5546;
    wire [15:0] _7121;
    wire _5517;
    wire _7098;
    wire _7091;
    wire _3926;
    wire _3919;
    wire [2:0] _1833;
    wire [2:0] _7068;
    wire [2:0] _7069;
    wire [2:0] _7064;
    wire _7060;
    wire _7058;
    wire _7059;
    wire _7061;
    wire [2:0] _7065;
    wire _7056;
    wire [2:0] _7070;
    wire [2:0] _7071;
    wire [2:0] _7050;
    wire [2:0] _7051;
    wire [2:0] _7046;
    wire _7042;
    wire _7040;
    wire _7041;
    wire _7043;
    wire [2:0] _7047;
    wire _7038;
    wire [2:0] _7052;
    wire [7:0] _5579;
    wire [7:0] _5580;
    wire [7:0] _185;
    reg [7:0] g_lim;
    wire [15:0] _1855;
    wire _5588;
    wire _5589;
    wire [4:0] _5584;
    wire _5586;
    wire _5581;
    wire _5583;
    wire _5587;
    wire _5590;
    wire [7:0] _5591;
    wire [7:0] _5592;
    wire [7:0] _186;
    reg [7:0] _1849;
    wire _5600;
    wire _5601;
    wire [4:0] _5596;
    wire _5598;
    wire _5593;
    wire _5595;
    wire _5599;
    wire _5602;
    wire [7:0] _5603;
    wire [7:0] _5604;
    wire [7:0] _187;
    reg [7:0] _1846;
    wire [15:0] _1850;
    wire [14:0] _4907;
    wire [15:0] _4908;
    wire [15:0] _5605;
    wire [15:0] _5606;
    wire [15:0] _5607;
    wire [15:0] _5609;
    wire [15:0] _188;
    reg [15:0] g_sr;
    wire [3:0] _5571;
    wire _5617;
    wire _5618;
    wire [4:0] _5613;
    wire _5615;
    wire _5610;
    wire _5612;
    wire _5616;
    wire _5619;
    wire [7:0] _5620;
    wire [7:0] _5621;
    wire [7:0] _189;
    reg [7:0] _5569;
    wire [3:0] _5570;
    wire _5572;
    wire [3:0] _5573;
    wire [7:0] _5575;
    wire [7:0] _5565;
    wire [7:0] _5576;
    wire [15:0] _5577;
    wire _5578;
    wire _5647;
    wire [5:0] _5629;
    wire _5634;
    wire [9:0] _5625;
    wire _5627;
    wire _5623;
    wire _5622;
    wire _5624;
    wire _5628;
    wire _5635;
    wire _5637;
    wire _5638;
    wire _5639;
    wire _5640;
    wire _5641;
    wire _5643;
    wire _5645;
    wire _190;
    reg g_len_cap;
    wire _5648;
    wire _5650;
    wire _191;
    reg g_len_known;
    wire [15:0] _1856;
    wire [15:0] _7030;
    wire [15:0] _7031;
    wire [15:0] _7032;
    wire _7005;
    wire _5468;
    wire _5467;
    wire _5466;
    wire _5465;
    wire _5464;
    wire _5463;
    wire _5462;
    wire _5458;
    wire _5457;
    wire _5456;
    wire _5455;
    wire _5454;
    wire _5453;
    wire _5452;
    wire [7:0] _5654;
    wire [7:0] _192;
    reg [7:0] _5653;
    wire [7:0] _193;
    wire _5445;
    wire _5446;
    wire [7:0] _5447;
    wire _194;
    wire _3924;
    wire [5:0] _6744;
    wire [5:0] _6742;
    wire [5:0] _6745;
    wire _3717;
    wire _4493;
    wire _4490;
    wire _5660;
    wire _195;
    reg _4144;
    wire _4491;
    wire _3712;
    wire _3713;
    wire _2318;
    wire [2:0] _2312;
    wire _2307;
    wire g_tx_bit;
    wire _2308;
    wire _2309;
    wire _2310;
    wire [2:0] _2313;
    wire _2315;
    wire _2316;
    wire _2277;
    wire _2317;
    wire _2319;
    reg _2322;
    wire _2270;
    wire [5:0] _2257;
    wire _2262;
    wire _2263;
    wire [9:0] _2253;
    wire _2255;
    wire _2256;
    wire _2264;
    wire _6727;
    wire _6728;
    wire _6729;
    wire [1:0] _6732;
    wire _6720;
    wire _6721;
    wire _6722;
    wire _6723;
    wire [1:0] _6725;
    wire [2:0] _6706;
    wire [2:0] _6703;
    wire _6699;
    wire _6697;
    wire _6698;
    wire _6700;
    wire [2:0] _6704;
    wire _6695;
    wire [2:0] _6707;
    wire _6708;
    wire [2:0] _6689;
    wire _6685;
    wire _6683;
    wire _6684;
    wire _6686;
    wire [2:0] _6690;
    wire _6681;
    wire [2:0] _6692;
    wire _6693;
    wire _6709;
    wire _6710;
    wire _6711;
    wire _6677;
    wire _6675;
    wire _6678;
    wire [15:0] _6670;
    wire _6671;
    wire _6668;
    wire _6672;
    wire _6666;
    wire _6667;
    wire _6673;
    wire _6679;
    wire _6712;
    wire [1:0] _6714;
    wire [1:0] _6716;
    wire [1:0] _6662;
    wire _6656;
    wire [1:0] _6658;
    wire [1:0] _6660;
    wire [1:0] _6663;
    wire _5692;
    wire _5693;
    wire _196;
    reg _5663;
    wire _5705;
    wire _5703;
    wire _5704;
    reg _5706;
    wire _5707;
    wire _5708;
    wire _5700;
    wire _5697;
    wire _5694;
    wire _5695;
    wire _5698;
    wire _5699;
    wire _5701;
    wire _5709;
    wire _5711;
    wire _5713;
    wire _5715;
    wire _5717;
    wire _197;
    reg f_lane0_out;
    wire _3977;
    wire _3978;
    wire _2191;
    wire _2188;
    wire [13:0] _2179;
    wire [15:0] _2180;
    wire [14:0] _2176;
    wire [15:0] _2177;
    wire [15:0] _2181;
    wire [14:0] _2173;
    wire [15:0] _2174;
    wire _2171;
    wire [15:0] _2182;
    reg [15:0] _2185;
    wire _2186;
    wire _2170;
    wire _2187;
    wire _2162;
    wire [17:0] _2139;
    wire [18:0] _2133;
    reg [18:0] _2136;
    wire _2137;
    wire _2138;
    wire [18:0] _2140;
    wire [17:0] _2131;
    wire _2129;
    wire _2130;
    wire [18:0] _2132;
    wire _2141;
    wire [17:0] _2126;
    wire _2121;
    wire _2120;
    wire _2122;
    wire [16:0] _2116;
    wire _2109;
    wire [1:0] _2110;
    wire [3:0] _2111;
    wire [7:0] _2112;
    wire [15:0] _2113;
    wire [16:0] _2114;
    wire [16:0] _2107;
    wire [16:0] _2115;
    wire _2100;
    wire _6604;
    wire _6601;
    wire _6602;
    wire _6603;
    wire _2165;
    wire _2166;
    wire [15:0] _2106;
    wire [15:0] _6587;
    wire [15:0] _6588;
    wire [15:0] _6589;
    wire [15:0] _6591;
    wire [15:0] _6593;
    wire _5764;
    wire [16:0] _5756;
    reg [16:0] _5759;
    wire [16:0] _5750;
    wire [16:0] _5752;
    reg [16:0] _5755;
    wire _5728;
    wire _5729;
    wire [4:0] _5724;
    wire _5726;
    wire _5721;
    wire _5723;
    wire _5727;
    wire _5730;
    wire [7:0] _5731;
    wire [7:0] _5732;
    wire [7:0] _198;
    reg [7:0] _5720;
    wire [8:0] _5768;
    wire [7:0] _5770;
    wire [7:0] _5771;
    wire [7:0] _5772;
    wire [7:0] _5774;
    wire [7:0] _199;
    reg [7:0] _5741;
    wire [8:0] _5767;
    wire [8:0] _5769;
    wire _5775;
    wire _5776;
    wire _5777;
    wire _5779;
    wire _200;
    reg g_extra_0;
    wire [16:0] _5760;
    wire [16:0] _5746;
    wire _5761;
    wire _5744;
    wire _5743;
    wire _5745;
    wire _5762;
    wire _5765;
    wire _5742;
    wire _5766;
    wire [15:0] _6595;
    wire _5737;
    wire _6584;
    wire _6577;
    wire _3910;
    wire _3903;
    wire [2:0] _2227;
    wire [2:0] _6554;
    wire [2:0] _6555;
    wire [2:0] _6550;
    wire _6546;
    wire _6544;
    wire _6545;
    wire _6547;
    wire [2:0] _6551;
    wire _6542;
    wire [2:0] _6556;
    wire [2:0] _6557;
    wire [2:0] _6536;
    wire [2:0] _6537;
    wire [2:0] _6532;
    wire _6528;
    wire _6526;
    wire _6527;
    wire _6529;
    wire [2:0] _6533;
    wire _6524;
    wire [2:0] _6538;
    wire [7:0] _5799;
    wire [7:0] _5800;
    wire [7:0] _201;
    reg [7:0] g_lim_0;
    wire [15:0] _2249;
    wire _5808;
    wire _5809;
    wire [4:0] _5804;
    wire _5806;
    wire _5801;
    wire _5803;
    wire _5807;
    wire _5810;
    wire [7:0] _5811;
    wire [7:0] _5812;
    wire [7:0] _202;
    reg [7:0] _2243;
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
    wire [7:0] _203;
    reg [7:0] _2240;
    wire [15:0] _2244;
    wire [14:0] _5053;
    wire [15:0] _5054;
    wire [15:0] _5825;
    wire [15:0] _5826;
    wire [15:0] _5827;
    wire [15:0] _5829;
    wire [15:0] _204;
    reg [15:0] g_sr_0;
    wire [3:0] _5791;
    wire _5837;
    wire _5838;
    wire [4:0] _5833;
    wire _5835;
    wire _5830;
    wire _5832;
    wire _5836;
    wire _5839;
    wire [7:0] _5840;
    wire [7:0] _5841;
    wire [7:0] _205;
    reg [7:0] _5789;
    wire [3:0] _5790;
    wire _5792;
    wire [3:0] _5793;
    wire [7:0] _5795;
    wire [5:0] _2261;
    wire [7:0] _5785;
    wire [7:0] _5796;
    wire [15:0] _5797;
    wire _5798;
    wire _5867;
    wire [5:0] _5849;
    wire _5854;
    wire [9:0] _5845;
    wire _5847;
    wire _5843;
    wire _5842;
    wire _5844;
    wire _5848;
    wire _5855;
    wire _5857;
    wire _5858;
    wire _5859;
    wire _5860;
    wire _5861;
    wire _5863;
    wire _5865;
    wire _206;
    reg g_len_cap_0;
    wire _5868;
    wire _5870;
    wire _207;
    reg g_len_known_0;
    wire [15:0] _2250;
    wire [15:0] _6516;
    wire [15:0] _6517;
    wire [15:0] _6518;
    wire _6491;
    wire _5688;
    wire _5687;
    wire _5686;
    wire _5685;
    wire _5684;
    wire _5683;
    wire _5682;
    wire _5678;
    wire _5677;
    wire _5676;
    wire _5675;
    wire _5674;
    wire _5673;
    wire _5672;
    wire [7:0] _2936;
    wire [7:0] _2935;
    wire [7:0] _2934;
    wire [7:0] _2933;
    wire [7:0] _2932;
    wire [7:0] _2931;
    wire [7:0] _2930;
    wire [7:0] _2929;
    wire [7:0] _2928;
    wire [7:0] _2927;
    wire [7:0] _2926;
    wire [7:0] _2925;
    wire [7:0] _2924;
    wire [7:0] _2923;
    wire [7:0] _2922;
    wire [7:0] _2921;
    reg [11:0] _2375;
    wire [11:0] _2553;
    wire [11:0] _5871;
    wire [11:0] _5872;
    wire [11:0] _208;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2554;
    wire [11:0] _2550;
    wire [11:0] _5873;
    wire [11:0] _5874;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2551;
    wire _1611;
    wire [11:0] _5900;
    wire [11:0] _5901;
    wire [11:0] _5902;
    wire [11:0] _5903;
    wire [11:0] _5889;
    wire [11:0] _5890;
    wire [11:0] _5904;
    wire [11:0] _210;
    reg [11:0] _5884;
    wire [11:0] _5908;
    wire [11:0] _5909;
    wire [7:0] _5885;
    wire [15:0] _5886;
    wire [11:0] _5887;
    wire [11:0] _5905;
    wire [11:0] _5906;
    wire [11:0] _5907;
    wire [11:0] _5910;
    wire [11:0] _211;
    reg [11:0] _1598;
    wire [12:0] _1599;
    wire _1605;
    wire _1606;
    wire _5914;
    wire _5915;
    wire _212;
    reg _2914;
    wire _5929;
    wire _5930;
    wire _5921;
    wire _5922;
    wire _5917;
    wire _5919;
    wire _5923;
    wire _213;
    reg _1595;
    wire _5924;
    wire _214;
    reg _5913;
    wire _5926;
    wire _2517;
    wire _2518;
    wire _2514;
    wire _2515;
    wire _2516;
    wire _2519;
    wire f_pkt_gh;
    wire _5927;
    wire _5931;
    wire _5933;
    wire _5935;
    wire _5937;
    wire _215;
    reg _2522;
    wire _5938;
    wire _216;
    wire _1607;
    wire _1608;
    wire _1609;
    wire _5942;
    wire _5943;
    wire _5940;
    wire _5944;
    wire _217;
    reg _5897;
    wire _5898;
    wire _5893;
    wire _5891;
    wire _5894;
    wire _5899;
    wire _5951;
    wire _5952;
    wire _1584;
    wire _1585;
    wire _5947;
    wire _5880;
    wire _5876;
    wire _5877;
    wire _5878;
    wire _5881;
    wire _5949;
    wire _5953;
    wire _218;
    reg _1592;
    wire _1610;
    wire _1612;
    wire [11:0] _5954;
    wire [11:0] _219;
    reg [11:0] _2374;
    wire _2509;
    wire _2510;
    wire _2006;
    wire _2007;
    wire [12:0] _2001;
    wire _5962;
    wire _5963;
    wire [4:0] _5958;
    wire _5960;
    wire _5955;
    wire _5957;
    wire _5961;
    wire _5964;
    wire [7:0] _5965;
    wire [7:0] _5966;
    wire [7:0] _220;
    reg [7:0] _1997;
    wire _5974;
    wire _5975;
    wire [4:0] _5970;
    wire _5972;
    wire _5967;
    wire _5969;
    wire _5973;
    wire _5976;
    wire [7:0] _5977;
    wire [7:0] _5978;
    wire [7:0] _221;
    reg [7:0] _1994;
    wire [15:0] _1998;
    wire [11:0] _1999;
    wire [12:0] _2000;
    wire [12:0] f_pkt_addr1;
    wire _2003;
    wire _2004;
    wire _5986;
    wire _5987;
    wire [4:0] _5982;
    wire _5984;
    wire _5979;
    wire _5981;
    wire _5985;
    wire _5988;
    wire [7:0] _5989;
    wire [7:0] _5990;
    wire [7:0] _222;
    reg [7:0] _1988;
    wire [15:0] _1989;
    wire [11:0] _1990;
    wire [11:0] _6004;
    wire [11:0] _6001;
    wire _5999;
    wire [11:0] _6002;
    wire _1979;
    wire f_pkt_wr1;
    wire _5992;
    wire _5994;
    wire _5996;
    wire _223;
    reg f_pkt_wv1;
    wire _1935;
    wire _1981;
    wire _1930;
    wire f_pkt_push1;
    wire _1982;
    wire f_pkt_acc1;
    wire [11:0] _6005;
    wire [11:0] _6007;
    wire [11:0] _224;
    reg [11:0] _1985;
    wire _1991;
    wire _2005;
    wire _2008;
    wire _6014;
    wire _6016;
    wire _6018;
    wire _225;
    reg _2505;
    wire _2506;
    wire _2501;
    wire _6020;
    wire _6022;
    wire _226;
    reg _2494;
    wire _2490;
    wire _2491;
    wire _2495;
    wire _2497;
    wire _2502;
    wire _2507;
    wire f_pkt_tx_req1;
    wire _2511;
    wire _6074;
    wire _2358;
    wire _2359;
    wire [12:0] _2353;
    wire _6030;
    wire _6031;
    wire [4:0] _6026;
    wire _6028;
    wire _6023;
    wire _6025;
    wire _6029;
    wire _6032;
    wire [7:0] _6033;
    wire [7:0] _6034;
    wire [7:0] _227;
    reg [7:0] _2349;
    wire _6042;
    wire _6043;
    wire [4:0] _6038;
    wire _6040;
    wire _6035;
    wire _6037;
    wire _6041;
    wire _6044;
    wire [7:0] _6045;
    wire [7:0] _6046;
    wire [7:0] _228;
    reg [7:0] _2346;
    wire [15:0] _2350;
    wire [11:0] _2351;
    wire [12:0] _2352;
    wire [12:0] f_pkt_addr0;
    wire _2355;
    wire _2356;
    wire _6054;
    wire _6055;
    wire [4:0] _6050;
    wire _6052;
    wire _6047;
    wire _6049;
    wire _6053;
    wire _6056;
    wire [7:0] _6057;
    wire [7:0] _6058;
    wire [7:0] _229;
    reg [7:0] _2340;
    wire [15:0] _2341;
    wire [11:0] _2342;
    wire [11:0] _6064;
    wire [11:0] _6061;
    wire _6059;
    wire [11:0] _6062;
    wire [11:0] _6065;
    wire [11:0] _6067;
    wire [11:0] _230;
    reg [11:0] _2337;
    wire _2343;
    wire _2357;
    wire _2360;
    wire [1:0] _6070;
    wire [1:0] _6072;
    wire [1:0] _231;
    reg [1:0] _1977;
    wire _2331;
    wire f_pkt_wr0;
    wire _2329;
    wire _2333;
    wire _2324;
    wire f_pkt_push0;
    wire _2334;
    wire f_pkt_acc0;
    wire _6076;
    wire _6078;
    wire _232;
    reg f_pkt_wv0;
    wire _2483;
    wire _2484;
    wire _2487;
    wire _2488;
    wire _2489;
    wire f_pkt_g1;
    wire [11:0] _2552;
    wire [11:0] _2555;
    wire _1973;
    wire f_rmw_go;
    wire [11:0] _2556;
    wire [3:0] _6079;
    wire [3:0] _233;
    reg [3:0] _2920;
    reg [7:0] _2937;
    wire _6080;
    wire _6082;
    wire _6084;
    wire _234;
    reg _2479;
    wire [7:0] _6088;
    wire [7:0] _235;
    reg [7:0] _6087;
    wire [7:0] _236;
    wire _4685;
    wire _4686;
    reg [8:0] _4687;
    wire _4679;
    wire _4680;
    reg [8:0] _4681;
    wire _4673;
    wire _4674;
    reg [8:0] _4675;
    wire _4667;
    wire _4668;
    reg [8:0] _4669;
    wire _4661;
    wire _4662;
    reg [8:0] _4663;
    wire _4655;
    wire _4656;
    reg [8:0] _4657;
    wire _4649;
    wire _4650;
    reg [8:0] _4651;
    wire _4643;
    wire _4644;
    reg [8:0] _4645;
    wire _4637;
    wire _4638;
    reg [8:0] _4639;
    wire _4631;
    wire _4632;
    reg [8:0] _4633;
    wire _4625;
    wire _4626;
    reg [8:0] _4627;
    wire _4619;
    wire _4620;
    reg [8:0] _4621;
    wire _4613;
    wire _4614;
    reg [8:0] _4615;
    wire _4607;
    wire _4608;
    reg [8:0] _4609;
    wire _4601;
    wire _4602;
    reg [8:0] _4603;
    wire _4595;
    wire _4596;
    reg [8:0] _4597;
    wire _4589;
    wire _4590;
    reg [8:0] _4591;
    wire _4583;
    wire _4584;
    reg [8:0] _4585;
    wire _4577;
    wire _4578;
    reg [8:0] _4579;
    wire _4571;
    wire _4572;
    reg [8:0] _4573;
    wire _4565;
    wire _4566;
    reg [8:0] _4567;
    wire _4559;
    wire _4560;
    reg [8:0] _4561;
    wire _4553;
    wire _4554;
    reg [8:0] _4555;
    wire _4547;
    wire _4548;
    reg [8:0] _4549;
    wire _4541;
    wire _4542;
    reg [8:0] _4543;
    wire _4535;
    wire _4536;
    reg [8:0] _4537;
    wire _4529;
    wire _4530;
    reg [8:0] _4531;
    wire _4523;
    wire _4524;
    reg [8:0] _4525;
    wire _4517;
    wire _4518;
    reg [8:0] _4519;
    wire _4511;
    wire _4512;
    reg [8:0] _4513;
    wire _4505;
    wire _4506;
    reg [8:0] _4507;
    wire [4:0] _6090;
    wire [4:0] _6091;
    wire [4:0] _237;
    reg [4:0] _4497;
    wire _4499;
    wire _4500;
    wire [7:0] _6099;
    wire [7:0] _6097;
    wire [7:0] _6100;
    wire [7:0] _238;
    reg [7:0] _6096;
    wire [7:0] _6223;
    wire [7:0] _6108;
    wire [7:0] _6106;
    wire [7:0] _6109;
    wire [7:0] _6110;
    wire [7:0] _239;
    reg [7:0] _6105;
    wire _4467;
    wire [7:0] _4469;
    wire _4465;
    wire [7:0] _4466;
    wire [7:0] _4470;
    wire [1:0] _4460;
    wire [7:0] _4462;
    wire [1:0] _4458;
    wire [7:0] _4459;
    wire [7:0] _4463;
    wire [2:0] _4453;
    wire [7:0] _4455;
    wire [2:0] _4451;
    wire [7:0] _4452;
    wire [7:0] _4456;
    wire [3:0] _4446;
    wire [7:0] _4448;
    wire [3:0] _4444;
    wire [7:0] _4445;
    wire [7:0] _4449;
    wire [4:0] _4439;
    wire [7:0] _4441;
    wire [4:0] _4437;
    wire [7:0] _4438;
    wire [7:0] _4442;
    wire [5:0] _4432;
    wire [7:0] _4434;
    wire [5:0] _4430;
    wire [7:0] _4431;
    wire [7:0] _4435;
    wire [6:0] _4425;
    wire [7:0] _4427;
    wire [6:0] _4423;
    wire [7:0] _4424;
    wire [7:0] _4428;
    wire _6114;
    wire _6116;
    wire _6112;
    wire _6118;
    wire _6119;
    wire _240;
    reg f_rx_msb;
    wire [7:0] _4421;
    wire [3:0] _4416;
    wire [2:0] _4417;
    reg [7:0] _4471;
    wire [3:0] _6166;
    wire [3:0] _6165;
    wire [7:0] _6167;
    wire [1:0] _6163;
    wire [5:0] _6162;
    wire [7:0] _6164;
    wire _6160;
    wire [6:0] _6159;
    wire [7:0] _6161;
    reg [7:0] _6168;
    wire [3:0] _6156;
    wire [3:0] _6155;
    wire [7:0] _6157;
    wire [5:0] _6153;
    wire [1:0] _6152;
    wire [7:0] _6154;
    wire [6:0] _6150;
    reg [7:0] _6147;
    wire [3:0] _6140;
    wire [7:0] _6141;
    wire [5:0] _6136;
    wire [7:0] _6137;
    wire [6:0] _6132;
    wire [7:0] _6133;
    wire _6130;
    wire [7:0] _6134;
    wire _6129;
    wire [7:0] _6138;
    wire _6128;
    wire [7:0] _6142;
    wire [7:0] _6148;
    wire _6149;
    wire [7:0] _6151;
    reg [7:0] _6158;
    reg [7:0] _6169;
    wire [7:0] _6170;
    wire [7:0] _241;
    reg [7:0] f_rx_sr;
    wire [7:0] _4472;
    reg [7:0] f_eng_d;
    wire _6107;
    wire _6213;
    wire _6101;
    wire _6102;
    wire _6211;
    wire [3:0] _6200;
    wire [1:0] _6126;
    wire [4:0] _6183;
    wire [3:0] _6179;
    wire _6181;
    wire _6176;
    wire _6177;
    wire _6174;
    wire _6172;
    wire _6173;
    wire _6175;
    wire _6178;
    wire _6182;
    wire [4:0] _6184;
    wire [4:0] _242;
    reg [4:0] _6122;
    wire [2:0] _6123;
    wire _6124;
    wire [1:0] _6127;
    reg [4:0] _6197;
    wire [4:0] _6192;
    wire [4:0] _6198;
    wire _6199;
    wire [3:0] _6202;
    wire _6188;
    wire [3:0] _6190;
    wire _6186;
    wire [3:0] _6203;
    wire _6185;
    wire [3:0] _6204;
    wire [3:0] _6205;
    wire [3:0] _243;
    reg [3:0] f_rx_n;
    wire _3806;
    wire _3807;
    wire [2:0] _2665;
    wire [2:0] _2664;
    wire [2:0] _2663;
    wire [2:0] _2662;
    reg [2:0] f_w_rx_pin;
    wire _3799;
    wire _3798;
    wire f_partial;
    wire _3801;
    wire _3808;
    wire [1:0] _2657;
    wire [1:0] _2656;
    wire [1:0] _2655;
    wire [1:0] _2654;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3796;
    wire _3797;
    wire _3809;
    reg f_eng_push;
    wire _3818;
    wire _3815;
    wire _3816;
    wire _3814;
    wire _3817;
    wire _3819;
    wire _6214;
    wire _5209;
    reg _6208;
    wire _244;
    wire _6209;
    wire _245;
    wire _6216;
    wire _246;
    reg f_eng_wait;
    wire [7:0] _6222;
    wire _6098;
    wire _6220;
    wire _3751;
    wire _3752;
    wire _1924;
    wire [2:0] _1918;
    wire _1913;
    wire g_tx_bit_0;
    wire _1914;
    wire _1915;
    wire _1916;
    wire [2:0] _1919;
    wire _1921;
    wire _1922;
    wire _1883;
    wire _1923;
    wire _1925;
    reg _1928;
    wire _1876;
    wire g_rx_push;
    reg g_push_r;
    wire _1929;
    wire _3753;
    wire _6092;
    wire _6093;
    wire _6218;
    wire _6221;
    wire _247;
    reg _3750;
    wire _3756;
    wire _3755;
    wire _3757;
    wire [7:0] _6224;
    wire [7:0] _6225;
    wire [7:0] _248;
    wire [7:0] _249;
    wire [8:0] _4486;
    wire [7:0] _6226;
    wire [7:0] _250;
    reg [7:0] _4484;
    wire _6227;
    wire _5656;
    wire _5657;
    wire _6228;
    wire _251;
    reg _4481;
    wire [8:0] _4485;
    wire [8:0] _4487;
    reg [8:0] _4501;
    wire [4:0] _6234;
    wire _6231;
    wire _3928;
    wire _3929;
    wire _3930;
    wire _3931;
    wire _3912;
    wire _3913;
    wire _3914;
    wire _3915;
    wire _3932;
    wire _3897;
    wire [1:0] _3891;
    wire [1:0] _3890;
    wire [1:0] _3892;
    wire [1:0] _3888;
    wire [1:0] _3887;
    wire [1:0] _3886;
    wire [1:0] _3885;
    reg [1:0] _3889;
    wire [1:0] f_a_tx_op;
    wire _3895;
    wire _3898;
    wire _6229;
    wire _6230;
    wire _252;
    wire _6232;
    wire [4:0] _6235;
    wire [4:0] _253;
    reg [4:0] _4478;
    reg [8:0] _4688;
    wire [7:0] _4689;
    wire _5665;
    wire _5666;
    wire [7:0] _5667;
    wire _254;
    wire _3908;
    wire _3906;
    wire _3907;
    wire _3909;
    wire [7:0] _5669;
    wire [6:0] _6242;
    wire [7:0] _6243;
    wire [6:0] _6240;
    wire [7:0] _6241;
    wire [7:0] _6244;
    wire [7:0] _6245;
    wire [7:0] _6246;
    wire [7:0] _6247;
    wire [7:0] _6248;
    wire [7:0] _6236;
    wire [7:0] _6237;
    wire [7:0] _6238;
    wire [7:0] _6239;
    wire [7:0] _6249;
    wire [7:0] _255;
    reg [7:0] g_byte;
    wire [7:0] _5670;
    wire _5671;
    wire [7:0] _5679;
    wire _5664;
    wire [7:0] _5680;
    wire _5681;
    wire [2:0] _6257;
    wire [2:0] _6258;
    wire [2:0] _6259;
    wire [2:0] _6260;
    wire [2:0] _6261;
    wire [2:0] _6251;
    wire [2:0] _6252;
    wire [2:0] _6253;
    wire [2:0] _6254;
    wire [2:0] _6255;
    wire [2:0] _6262;
    wire [2:0] _6264;
    wire [2:0] _256;
    reg [2:0] g_bitpos;
    reg _5689;
    wire _5142;
    wire _6275;
    wire _6276;
    wire [4:0] _6271;
    wire _6273;
    wire _6268;
    wire _6270;
    wire _6274;
    wire _6277;
    wire [7:0] _6278;
    wire [7:0] _6279;
    wire [7:0] _257;
    reg [7:0] _6267;
    wire _6290;
    wire _6291;
    wire [4:0] _6286;
    wire _6288;
    wire _6283;
    wire _6285;
    wire _6289;
    wire _6292;
    wire [7:0] _6293;
    wire [7:0] _6294;
    wire [7:0] _258;
    reg [7:0] _6282;
    wire _6305;
    wire _6306;
    wire [4:0] _6301;
    wire _6303;
    wire _6298;
    wire _6300;
    wire _6304;
    wire _6307;
    wire [7:0] _6308;
    wire [7:0] _6309;
    wire [7:0] _259;
    reg [7:0] _6297;
    wire _6320;
    wire _6321;
    wire [4:0] _6316;
    wire _6318;
    wire _6313;
    wire _6315;
    wire _6319;
    wire _6322;
    wire [7:0] _6323;
    wire [7:0] _6324;
    wire [7:0] _260;
    reg [7:0] _6312;
    wire [31:0] _6485;
    wire [30:0] _6478;
    wire [31:0] _6480;
    wire _6471;
    wire _6472;
    wire [31:0] _6474;
    wire [30:0] _6468;
    wire [31:0] _6470;
    wire [31:0] _6475;
    wire _6332;
    wire _6333;
    wire [4:0] _6328;
    wire _6330;
    wire _6325;
    wire _6327;
    wire _6331;
    wire _6334;
    wire [7:0] _6335;
    wire [7:0] _6336;
    wire [7:0] _261;
    reg [7:0] _5852;
    wire [5:0] _5853;
    wire [5:0] _6464;
    wire _6465;
    wire _6466;
    wire [9:0] _6459;
    wire _6461;
    wire _6462;
    wire _6344;
    wire _6345;
    wire [4:0] _6340;
    wire _6342;
    wire _6337;
    wire _6339;
    wire _6343;
    wire _6346;
    wire [7:0] _6347;
    wire [7:0] _6348;
    wire [7:0] _262;
    reg [7:0] _2260;
    wire _5048;
    wire _6458;
    wire _6463;
    wire _6467;
    wire [31:0] _6476;
    wire [31:0] _6477;
    wire _6359;
    wire _6360;
    wire [4:0] _6355;
    wire _6357;
    wire _6352;
    wire _6354;
    wire _6358;
    wire _6361;
    wire [7:0] _6362;
    wire [7:0] _6363;
    wire [7:0] _263;
    reg [7:0] _6351;
    wire [5:0] _6378;
    wire [5:0] _6373;
    wire [5:0] _6374;
    wire [5:0] _6375;
    wire [5:0] _6376;
    wire [5:0] _6367;
    wire [5:0] _6368;
    wire [5:0] _6369;
    wire [5:0] _6370;
    wire [5:0] _6371;
    wire [5:0] _6377;
    wire [5:0] _6379;
    wire [5:0] _6381;
    wire [5:0] _264;
    reg [5:0] g_left;
    wire _2303;
    wire _2304;
    wire _5135;
    wire _5134;
    wire _5136;
    wire _5137;
    wire [31:0] _6481;
    wire _2230;
    wire [31:0] _6482;
    wire [31:0] _6483;
    wire _6392;
    wire _6393;
    wire [4:0] _6388;
    wire _6390;
    wire _6385;
    wire _6387;
    wire _6391;
    wire _6394;
    wire [7:0] _6395;
    wire [7:0] _6396;
    wire [7:0] _265;
    reg [7:0] _6384;
    wire _6407;
    wire _6408;
    wire [4:0] _6403;
    wire _6405;
    wire _6400;
    wire _6402;
    wire _6406;
    wire _6409;
    wire [7:0] _6410;
    wire [7:0] _6411;
    wire [7:0] _266;
    reg [7:0] _6399;
    wire _6422;
    wire _6423;
    wire [4:0] _6418;
    wire _6420;
    wire _6415;
    wire _6417;
    wire _6421;
    wire _6424;
    wire [7:0] _6425;
    wire [7:0] _6426;
    wire [7:0] _267;
    reg [7:0] _6414;
    wire _6437;
    wire _6438;
    wire [4:0] _6433;
    wire _6435;
    wire _6430;
    wire _6432;
    wire _6436;
    wire _6439;
    wire [7:0] _6440;
    wire [7:0] _6441;
    wire [7:0] _268;
    reg [7:0] _6429;
    wire [31:0] _6451;
    wire _6448;
    wire _6449;
    wire [31:0] _6452;
    wire [30:0] _6445;
    wire [31:0] _6447;
    wire [31:0] _6453;
    wire [30:0] _6442;
    wire [31:0] _6444;
    wire [31:0] _6454;
    wire [31:0] _6455;
    wire [31:0] _6456;
    wire [31:0] _6457;
    wire [31:0] _6484;
    wire [31:0] _6486;
    wire [31:0] _6488;
    wire [31:0] _269;
    reg [31:0] g_crc;
    wire _5141;
    wire _5143;
    wire _5690;
    wire _5691;
    wire _6489;
    wire _6490;
    wire _6492;
    wire _6494;
    wire _270;
    reg g_last;
    wire _4009;
    wire _4006;
    wire _4010;
    wire _6496;
    wire _6497;
    wire _6498;
    wire _6500;
    wire _271;
    reg g_prev;
    wire _4003;
    wire _6501;
    wire _6502;
    wire _272;
    reg _3999;
    wire _3995;
    wire _6504;
    wire _6506;
    wire _6508;
    wire _273;
    reg _3993;
    wire _3989;
    wire _3990;
    wire _3994;
    wire _3996;
    wire _4000;
    wire _3988;
    wire _4004;
    wire _4011;
    wire _4012;
    wire _4013;
    wire [15:0] _6519;
    wire [15:0] _6510;
    wire [15:0] _6511;
    wire [15:0] _6512;
    wire [15:0] _6513;
    wire [15:0] _6514;
    wire [15:0] _6520;
    wire [15:0] _6522;
    wire [15:0] _274;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2298;
    wire _2305;
    wire [2:0] _6539;
    wire [2:0] _6540;
    wire [2:0] _6558;
    wire [2:0] _6560;
    wire [2:0] _275;
    reg [2:0] g_run;
    wire _2228;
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
    wire [7:0] _276;
    reg [7:0] _2219;
    wire [1:0] _2220;
    wire _2222;
    wire _2223;
    wire _2229;
    wire _3900;
    wire _3901;
    wire _3904;
    wire _2212;
    wire _2213;
    reg _2209;
    wire _2210;
    wire _2202;
    wire _2201;
    wire _2200;
    wire _2199;
    wire _2198;
    wire _2197;
    wire _2196;
    wire _2195;
    wire [2:0] _2194;
    reg _2203;
    reg _2206;
    wire _2211;
    wire _2193;
    wire _2214;
    wire _2293;
    wire _2168;
    wire _2169;
    wire _2290;
    wire _2289;
    wire _2291;
    wire _2294;
    wire _2295;
    wire _2296;
    wire _2287;
    wire _2286;
    wire _2288;
    wire _2297;
    wire _3905;
    wire _3911;
    wire _6573;
    wire _6574;
    wire _6575;
    wire _6579;
    wire _5436;
    wire _6581;
    wire _5432;
    wire _5430;
    wire _5433;
    wire _5434;
    wire _6583;
    wire _277;
    reg _2474;
    wire _6585;
    wire _278;
    wire _2282;
    wire _2283;
    wire _2284;
    wire _2285;
    wire _5734;
    wire _5733;
    wire _5735;
    wire _5736;
    wire _5738;
    wire [15:0] _6596;
    wire [15:0] _6598;
    wire [15:0] _279;
    reg [15:0] g_ph;
    wire _2164;
    wire _2094;
    wire _2093;
    wire _2092;
    wire _2091;
    wire _2090;
    wire _2089;
    wire _2088;
    wire _2087;
    reg _2095;
    reg _2098;
    wire _2099;
    wire _2118;
    wire _2119;
    wire _2167;
    wire [17:0] _2158;
    wire _2156;
    wire _2157;
    wire [18:0] _2159;
    wire [17:0] _2154;
    wire [14:0] _2145;
    wire [15:0] _2146;
    reg [15:0] _2149;
    wire [18:0] _2151;
    wire _2152;
    wire _2153;
    wire [18:0] _2155;
    wire _2160;
    wire _6599;
    wire _6600;
    wire _6605;
    wire _6607;
    wire _280;
    reg g_hoff;
    wire _2101;
    wire [16:0] _2117;
    wire [18:0] _2123;
    wire _2124;
    wire _2125;
    wire [18:0] _2127;
    wire [17:0] _2082;
    wire [18:0] _2075;
    wire _6615;
    wire _6616;
    wire [4:0] _6611;
    wire _6613;
    wire _6608;
    wire _6610;
    wire _6614;
    wire _6617;
    wire [7:0] _6618;
    wire [7:0] _6619;
    wire [7:0] _281;
    reg [7:0] _2066;
    wire _6627;
    wire _6628;
    wire [4:0] _6623;
    wire _6625;
    wire _6620;
    wire _6622;
    wire _6626;
    wire _6629;
    wire [7:0] _6630;
    wire [7:0] _6631;
    wire [7:0] _282;
    reg [7:0] _2063;
    wire [15:0] _2067;
    wire [14:0] _2068;
    wire [15:0] _2069;
    wire [18:0] _2070;
    wire [16:0] _2071;
    wire [18:0] _2073;
    wire [18:0] _2076;
    reg [18:0] _2079;
    wire _2080;
    wire _2081;
    wire [18:0] _2083;
    wire _2128;
    wire _2142;
    wire _815;
    wire _2057;
    wire _2056;
    wire _2058;
    wire _2143;
    wire _2161;
    wire _2163;
    wire _2189;
    wire _2052;
    wire _2053;
    wire _2049;
    wire _2054;
    wire _2046;
    reg _2043;
    wire _2036;
    wire _2035;
    wire _2034;
    wire _2033;
    wire _2032;
    wire _2031;
    wire _2030;
    wire _2029;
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
    wire [7:0] _283;
    reg [7:0] _2027;
    wire [2:0] _2028;
    reg _2037;
    reg _2040;
    wire _2044;
    wire _2045;
    wire _2047;
    wire _2055;
    wire _2192;
    wire _2215;
    wire [1:0] _2050;
    wire _3973;
    wire _3974;
    wire _2024;
    wire _3970;
    wire _3968;
    wire _6651;
    wire _6652;
    wire [4:0] _6647;
    wire _6649;
    wire _6644;
    wire _6646;
    wire _6650;
    wire _6653;
    wire [7:0] _6654;
    wire [7:0] _6655;
    wire [7:0] _284;
    reg [7:0] _2021;
    wire _2022;
    wire _3966;
    wire _3967;
    wire _3969;
    wire _3971;
    wire _3975;
    wire _3976;
    wire _3979;
    wire [1:0] _6665;
    wire [1:0] _6717;
    wire _2276;
    wire [1:0] _6719;
    wire _6365;
    wire [1:0] _6726;
    wire _3965;
    wire [1:0] _6733;
    wire _3721;
    wire _3722;
    wire [1:0] _6735;
    wire [1:0] _285;
    reg [1:0] g_mode;
    wire _2018;
    wire _2023;
    wire _2216;
    wire _2231;
    wire _2252;
    wire _2265;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2323;
    wire _3714;
    wire _5238;
    wire _6737;
    wire [7:0] _6738;
    wire [7:0] _6739;
    wire [7:0] _286;
    reg [7:0] _1423;
    wire _3715;
    wire _5239;
    wire _287;
    wire _4492;
    wire _4494;
    wire _6740;
    wire [5:0] _6746;
    reg [5:0] _6749;
    wire [5:0] _288;
    wire f_tx_empty;
    wire _3922;
    wire _3923;
    wire _3925;
    wire [7:0] _5449;
    wire [6:0] _6756;
    wire [7:0] _6757;
    wire [6:0] _6754;
    wire [7:0] _6755;
    wire [7:0] _6758;
    wire [7:0] _6759;
    wire [7:0] _6760;
    wire [7:0] _6761;
    wire [7:0] _6762;
    wire [7:0] _6750;
    wire [7:0] _6751;
    wire [7:0] _6752;
    wire [7:0] _6753;
    wire [7:0] _6763;
    wire [7:0] _289;
    reg [7:0] g_byte_0;
    wire [7:0] _5450;
    wire _5451;
    wire [7:0] _5459;
    wire _5444;
    wire [7:0] _5460;
    wire _5461;
    wire [2:0] _6771;
    wire [5:0] _1867;
    wire [5:0] _1863;
    wire _1868;
    wire _1869;
    wire [9:0] _1859;
    wire _1861;
    wire _1862;
    wire _1870;
    wire _1871;
    wire [2:0] _6772;
    wire [2:0] _6773;
    wire [2:0] _6774;
    wire [2:0] _6775;
    wire [2:0] _6765;
    wire [2:0] _6766;
    wire [2:0] _6767;
    wire [2:0] _6768;
    wire [2:0] _6769;
    wire [2:0] _6776;
    wire [2:0] _6778;
    wire [2:0] _290;
    reg [2:0] g_bitpos_0;
    reg _5469;
    wire _5002;
    wire _6789;
    wire _6790;
    wire [4:0] _6785;
    wire _6787;
    wire _6782;
    wire _6784;
    wire _6788;
    wire _6791;
    wire [7:0] _6792;
    wire [7:0] _6793;
    wire [7:0] _291;
    reg [7:0] _6781;
    wire _6804;
    wire _6805;
    wire [4:0] _6800;
    wire _6802;
    wire _6797;
    wire _6799;
    wire _6803;
    wire _6806;
    wire [7:0] _6807;
    wire [7:0] _6808;
    wire [7:0] _292;
    reg [7:0] _6796;
    wire _6819;
    wire _6820;
    wire [4:0] _6815;
    wire _6817;
    wire _6812;
    wire _6814;
    wire _6818;
    wire _6821;
    wire [7:0] _6822;
    wire [7:0] _6823;
    wire [7:0] _293;
    reg [7:0] _6811;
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
    wire [7:0] _294;
    reg [7:0] _6826;
    wire [31:0] _6999;
    wire [30:0] _6992;
    wire [31:0] _6994;
    wire _6985;
    wire _6986;
    wire [31:0] _6988;
    wire [30:0] _6982;
    wire [31:0] _6984;
    wire [31:0] _6989;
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
    wire [7:0] _295;
    reg [7:0] _5632;
    wire [5:0] _5633;
    wire [5:0] _6978;
    wire _6979;
    wire _6980;
    wire [9:0] _6973;
    wire _6975;
    wire _6976;
    wire _6858;
    wire _6859;
    wire [4:0] _6854;
    wire _6856;
    wire _6851;
    wire _6853;
    wire _6857;
    wire _6860;
    wire [7:0] _6861;
    wire [7:0] _6862;
    wire [7:0] _296;
    reg [7:0] _1866;
    wire _4902;
    wire _6972;
    wire _6977;
    wire _6981;
    wire [31:0] _6990;
    wire _1837;
    wire _1858;
    wire [31:0] _6991;
    wire _6873;
    wire _6874;
    wire [4:0] _6869;
    wire _6871;
    wire _6866;
    wire _6868;
    wire _6872;
    wire _6875;
    wire [7:0] _6876;
    wire [7:0] _6877;
    wire [7:0] _297;
    reg [7:0] _6865;
    wire [5:0] _6892;
    wire [5:0] _6887;
    wire [5:0] _6888;
    wire [5:0] _6889;
    wire [5:0] _6890;
    wire [5:0] _6881;
    wire [5:0] _6882;
    wire [5:0] _6883;
    wire [5:0] _6884;
    wire [5:0] _6885;
    wire [5:0] _6891;
    wire [5:0] _6893;
    wire [5:0] _6895;
    wire [5:0] _298;
    reg [5:0] g_left_0;
    wire _1909;
    wire _1910;
    wire _4995;
    wire _4994;
    wire _4996;
    wire _4997;
    wire [31:0] _6995;
    wire _1836;
    wire [31:0] _6996;
    wire [31:0] _6997;
    wire _6906;
    wire _6907;
    wire [4:0] _6902;
    wire _6904;
    wire _6899;
    wire _6901;
    wire _6905;
    wire _6908;
    wire [7:0] _6909;
    wire [7:0] _6910;
    wire [7:0] _299;
    reg [7:0] _6898;
    wire _6921;
    wire _6922;
    wire [4:0] _6917;
    wire _6919;
    wire _6914;
    wire _6916;
    wire _6920;
    wire _6923;
    wire [7:0] _6924;
    wire [7:0] _6925;
    wire [7:0] _300;
    reg [7:0] _6913;
    wire _6936;
    wire _6937;
    wire [4:0] _6932;
    wire _6934;
    wire _6929;
    wire _6931;
    wire _6935;
    wire _6938;
    wire [7:0] _6939;
    wire [7:0] _6940;
    wire [7:0] _301;
    reg [7:0] _6928;
    wire _6951;
    wire _6952;
    wire [4:0] _6947;
    wire _6949;
    wire _6944;
    wire _6946;
    wire _6950;
    wire _6953;
    wire [7:0] _6954;
    wire [7:0] _6955;
    wire [7:0] _302;
    reg [7:0] _6943;
    wire [31:0] _6965;
    wire _6962;
    wire _6963;
    wire [31:0] _6966;
    wire [30:0] _6959;
    wire [31:0] _6961;
    wire [31:0] _6967;
    wire [30:0] _6956;
    wire [31:0] _6958;
    wire [31:0] _6968;
    wire [31:0] _6969;
    wire [31:0] _6970;
    wire [31:0] _6971;
    wire [31:0] _6998;
    wire [31:0] _7000;
    wire [31:0] _7002;
    wire [31:0] _303;
    reg [31:0] g_crc_0;
    wire _5001;
    wire _5003;
    wire _5470;
    wire _5471;
    wire _7003;
    wire _7004;
    wire _7006;
    wire _7008;
    wire _304;
    reg g_last_0;
    wire _4066;
    wire _4063;
    wire _4067;
    wire _7010;
    wire _7011;
    wire _7012;
    wire _7014;
    wire _305;
    reg g_prev_0;
    wire _4060;
    wire _7015;
    wire _7016;
    wire _306;
    reg _4056;
    wire _4052;
    wire _7018;
    wire _7020;
    wire _7022;
    wire _307;
    reg _4050;
    wire _4046;
    wire _4047;
    wire _4051;
    wire _4053;
    wire _4057;
    wire _4045;
    wire _4061;
    wire _4068;
    wire _4069;
    wire _4070;
    wire [15:0] _7033;
    wire [15:0] _7024;
    wire [15:0] _7025;
    wire [15:0] _7026;
    wire [15:0] _7027;
    wire [15:0] _7028;
    wire [15:0] _7034;
    wire [15:0] _7036;
    wire [15:0] _308;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1904;
    wire _1911;
    wire [2:0] _7053;
    wire [2:0] _7054;
    wire [2:0] _7072;
    wire [2:0] _7074;
    wire [2:0] _309;
    reg [2:0] g_run_0;
    wire _1834;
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
    wire [7:0] _310;
    reg [7:0] _1825;
    wire [1:0] _1826;
    wire _1828;
    wire _1829;
    wire _1835;
    wire _3916;
    wire _3917;
    wire _3920;
    wire _1818;
    wire _1819;
    reg _1815;
    wire _1816;
    wire _1808;
    wire _1807;
    wire _1806;
    wire _1805;
    wire _1804;
    wire _1803;
    wire _1802;
    wire _1801;
    wire [2:0] _1800;
    reg _1809;
    reg _1812;
    wire _1817;
    wire _1799;
    wire _1820;
    wire _1899;
    wire _1774;
    wire _1775;
    wire _1896;
    wire _1895;
    wire _1897;
    wire _1900;
    wire _1901;
    wire _1902;
    wire _1893;
    wire _1892;
    wire _1894;
    wire _1903;
    wire _3921;
    wire _3927;
    wire _7087;
    wire _7088;
    wire _7089;
    wire _7093;
    wire _5998;
    wire _7095;
    wire _6011;
    wire _6009;
    wire _6012;
    wire _6013;
    wire _7097;
    wire _311;
    reg _2500;
    wire _7099;
    wire _312;
    wire _1888;
    wire _7107;
    wire _7108;
    wire [4:0] _7103;
    wire _7105;
    wire _7100;
    wire _7102;
    wire _7106;
    wire _7109;
    wire [7:0] _7110;
    wire [7:0] _7111;
    wire [7:0] _313;
    reg [7:0] _1886;
    wire _1887;
    wire _1889;
    wire _1890;
    wire _1891;
    wire _5514;
    wire _5513;
    wire _5515;
    wire _5516;
    wire _5518;
    wire [15:0] _7122;
    wire [15:0] _7124;
    wire [15:0] _314;
    reg [15:0] g_ph_0;
    wire _1770;
    wire _1700;
    wire _1699;
    wire _1698;
    wire _1697;
    wire _1696;
    wire _1695;
    wire _1694;
    wire [7:0] _316;
    reg [7:0] _1692;
    wire _1693;
    reg _1701;
    reg _1704;
    wire _1705;
    wire _1724;
    wire _1725;
    wire _1773;
    wire [17:0] _1764;
    wire _1762;
    wire _1763;
    wire [18:0] _1765;
    wire [17:0] _1760;
    wire [14:0] _1751;
    wire [15:0] _1752;
    reg [15:0] _1755;
    wire [18:0] _1757;
    wire _1758;
    wire _1759;
    wire [18:0] _1761;
    wire _1766;
    wire _7125;
    wire _7126;
    wire _7131;
    wire _7133;
    wire _317;
    reg g_hoff_0;
    wire _1707;
    wire [16:0] _1723;
    wire [18:0] _1729;
    wire _1730;
    wire _1731;
    wire [18:0] _1733;
    wire [17:0] _1685;
    wire [18:0] _1678;
    wire _7141;
    wire _7142;
    wire [4:0] _7137;
    wire _7139;
    wire _7134;
    wire _7136;
    wire _7140;
    wire _7143;
    wire [7:0] _7144;
    wire [7:0] _7145;
    wire [7:0] _318;
    reg [7:0] _1669;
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
    wire [7:0] _319;
    reg [7:0] _1666;
    wire [15:0] _1670;
    wire [14:0] _1671;
    wire [15:0] _1672;
    wire [18:0] _1673;
    wire [16:0] _1674;
    wire [18:0] _1676;
    wire [18:0] _1679;
    reg [18:0] _1682;
    wire _1683;
    wire _1684;
    wire [18:0] _1686;
    wire _1734;
    wire _1748;
    wire _829;
    wire _1660;
    wire _1659;
    wire _1661;
    wire _1749;
    wire _1767;
    wire _1769;
    wire _1795;
    wire [1:0] _1653;
    wire _1655;
    wire _1656;
    wire _1657;
    wire _1649;
    reg _1646;
    wire _1639;
    wire _1638;
    wire _1637;
    wire _1636;
    wire _1635;
    wire _1634;
    wire _1633;
    wire _1632;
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
    wire [7:0] _320;
    reg [7:0] _1630;
    wire [2:0] _1631;
    reg _1640;
    reg _1643;
    wire _1647;
    wire _1648;
    wire _1650;
    wire _1658;
    wire _1798;
    wire _1627;
    wire _1821;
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
    wire [7:0] _321;
    reg [7:0] _1624;
    wire _1625;
    wire _1621;
    wire _1626;
    wire _1822;
    wire [1:0] _7247;
    wire _1882;
    wire [1:0] _7249;
    wire _6879;
    wire [1:0] _7256;
    wire _4022;
    wire [1:0] _7263;
    wire [2:0] _2649;
    wire [2:0] _2648;
    wire [2:0] _2647;
    wire [2:0] _2646;
    reg [2:0] f_w_tx_pin;
    wire _2642;
    wire _2641;
    wire _2640;
    wire _2639;
    reg _2643;
    wire _7182;
    wire _7183;
    wire [2:0] _7185;
    wire [2:0] _322;
    wire _3763;
    wire _3764;
    wire [1:0] _7265;
    wire [1:0] _323;
    reg [1:0] g_mode_0;
    wire _1652;
    wire _2496;
    wire [1:0] _7266;
    wire [1:0] _324;
    wire _7274;
    wire _7275;
    wire [4:0] _7270;
    wire _7272;
    wire _7267;
    wire _7269;
    wire _7273;
    wire _7276;
    wire [7:0] _7277;
    wire _4179;
    wire _4180;
    wire [7:0] _7278;
    wire [7:0] _325;
    reg [7:0] _2280;
    wire _2281;
    wire _2465;
    wire _2469;
    wire _2471;
    wire _2476;
    wire _2481;
    wire f_pkt_tx_req0;
    wire _2485;
    wire f_pkt_g0;
    wire _7279;
    wire _7281;
    wire _7283;
    wire _7285;
    wire _326;
    reg _1938;
    wire _2462;
    wire [2:0] _7289;
    wire [2:0] _7290;
    wire [2:0] _7292;
    wire [2:0] _7293;
    wire [2:0] _327;
    reg [2:0] _1960;
    wire _1961;
    wire _1962;
    wire _1957;
    wire _1963;
    wire f_fetch_rd;
    wire _1965;
    wire _1972;
    wire _2461;
    wire _2463;
    wire _2528;
    wire _2531;
    wire _2533;
    wire _2534;
    wire _2535;
    wire _2536;
    wire _2539;
    wire _7287;
    wire _7295;
    wire _7296;
    wire _328;
    reg _466;
    wire _7300;
    wire [127:0] _7301;
    wire [127:0] _329;
    reg [127:0] _494;
    wire [63:0] _2621;
    wire [2:0] _5317;
    wire [2:0] _5316;
    wire [2:0] _5318;
    wire [2:0] _5314;
    wire [2:0] _5313;
    wire [2:0] _5312;
    wire [2:0] _5311;
    reg [2:0] _5315;
    wire [2:0] f_a_rst;
    wire _7302;
    wire _7303;
    wire [15:0] _7313;
    wire [15:0] _7315;
    wire [15:0] _330;
    reg [15:0] _443;
    wire [1:0] _958;
    reg [15:0] _959;
    wire _961;
    wire _1029;
    wire [1:0] _426;
    wire [3:0] _427;
    wire [7:0] _428;
    wire [111:0] _926;
    wire [7:0] f_chgmask3;
    wire [111:0] _920;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7322;
    wire [7:0] _7323;
    wire [7:0] _7324;
    wire [7:0] f_watch;
    wire [7:0] _7319;
    wire [7:0] _7320;
    wire [7:0] _7325;
    wire _7316;
    wire _7317;
    wire [7:0] _7326;
    reg [7:0] _7329;
    wire [7:0] f_kept;
    wire [7:0] _429;
    reg [7:0] _423;
    wire [7:0] f_chg_now;
    wire _7331;
    wire [7:0] _7333;
    wire _7330;
    wire [7:0] _7334;
    wire [7:0] _7336;
    wire [7:0] _332;
    reg [7:0] f_changed;
    wire [7:0] _425;
    wire [7:0] f_changed_all;
    wire [7:0] _952;
    wire _954;
    wire _955;
    wire [7:0] f_chgmask1;
    wire _951;
    wire _956;
    wire [7:0] _945;
    wire [7:0] _943;
    wire [7:0] _334;
    reg [7:0] _404;
    reg [7:0] _407;
    wire [7:0] _944;
    wire [7:0] _946;
    wire _948;
    wire [111:0] _914;
    wire f_valid1;
    wire _949;
    wire _957;
    wire _1030;
    wire _1040;
    wire _1079;
    wire _1080;
    wire _1084;
    wire f_fire1;
    wire [1:0] _1233;
    wire [1:0] f_winner;
    reg [5:0] _7346;
    wire _7347;
    wire _7348;
    wire [5:0] _7349;
    wire [5:0] _7340;
    wire [5:0] _335;
    reg [5:0] _7339;
    wire [1:0] f_policy;
    wire _7343;
    wire [5:0] _7344;
    wire [5:0] _7345;
    wire [5:0] _7350;
    wire _7341;
    wire [5:0] _7351;
    wire [5:0] _7352;
    wire [5:0] _336;
    reg [5:0] _1432;
    wire [5:0] _4316;
    wire _4317;
    wire _4318;
    wire _4319;
    wire _4324;
    wire _4329;
    wire _4334;
    wire _4315;
    wire _4335;
    wire _4362;
    wire _7354;
    wire _5420;
    wire _5421;
    wire _5419;
    wire _5422;
    wire _7356;
    wire _337;
    reg _1949;
    wire [1:0] _7369;
    wire [3:0] _7365;
    wire _7367;
    wire _7362;
    wire _7363;
    wire _7360;
    wire _7358;
    wire _7359;
    wire _7361;
    wire _7364;
    wire _7368;
    wire [1:0] _7370;
    wire [1:0] _338;
    reg [1:0] _1944;
    wire _1945;
    wire _1940;
    wire _1941;
    wire _1946;
    wire _1950;
    wire _1955;
    wire _2605;
    wire _2595;
    wire _2596;
    wire f_entry_now;
    wire f_act_en;
    wire _7372;
    wire [15:0] _7382;
    wire [15:0] _7384;
    wire [15:0] _339;
    reg [15:0] f_clk0;
    wire [1:0] _2848;
    reg [15:0] _2849;
    wire [15:0] _2847;
    wire _2850;
    wire [63:0] _519;
    wire _2845;
    wire _2843;
    wire _2844;
    wire _2846;
    wire _2851;
    wire _2856;
    wire _2878;
    wire f_viol_now;
    wire [2:0] _7390;
    wire [2:0] _7393;
    wire _7386;
    wire [2:0] _7394;
    wire _7385;
    wire [2:0] _7399;
    wire [2:0] _7401;
    wire [2:0] _340;
    reg [2:0] _456;
    wire _458;
    wire f_in_fetch;
    wire _459;
    wire [127:0] _7406;
    wire _7402;
    wire [127:0] _7407;
    wire [127:0] _341;
    reg [127:0] _389;
    wire [511:0] _399;
    wire [111:0] _400;
    wire f_valid0;
    wire _414;
    wire _436;
    wire _762;
    wire _852;
    wire _899;
    wire f_in_eval;
    wire _900;
    wire _909;
    wire f_fire0;
    wire _1319;
    wire _1320;
    wire _1420;
    wire [1:0] _7671;
    wire _7656;
    wire [1:0] _7658;
    wire _7654;
    wire [1:0] _7672;
    wire _7653;
    wire [1:0] _7675;
    wire _7410;
    wire _7409;
    wire _7411;
    wire _7412;
    wire _342;
    reg _2593;
    wire [1:0] _7677;
    wire [5:0] _7415;
    wire _7414;
    wire [5:0] _7416;
    wire [5:0] _7417;
    wire [5:0] _343;
    reg [5:0] _2586;
    wire [6:0] _2587;
    wire _2588;
    wire [5:0] _7420;
    wire _7419;
    wire [5:0] _7421;
    wire [5:0] _7422;
    wire [5:0] _344;
    reg [5:0] _2581;
    wire gnd;
    wire [6:0] _2582;
    wire _2583;
    wire _2589;
    wire [7:0] _7429;
    wire [7:0] _7430;
    wire [7:0] _345;
    reg [7:0] _7425;
    wire [7:0] _7437;
    wire [7:0] _7438;
    wire [7:0] _346;
    reg [7:0] _7433;
    wire [7:0] _7445;
    wire [7:0] _7446;
    wire [7:0] _347;
    reg [7:0] _7441;
    wire [7:0] _7453;
    wire [7:0] _7454;
    wire [7:0] _348;
    reg [7:0] _7449;
    wire [31:0] _7642;
    wire [31:0] _7640;
    wire [31:0] _7569;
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
    wire [30:0] _7547;
    wire [31:0] _7548;
    wire [31:0] _7550;
    wire [30:0] _7544;
    wire [31:0] _7545;
    wire [30:0] _7537;
    wire [31:0] _7538;
    wire [31:0] _7540;
    wire [30:0] _7534;
    wire [31:0] _7535;
    wire [30:0] _7527;
    wire [31:0] _7528;
    wire [31:0] _7530;
    wire [30:0] _7524;
    wire [31:0] _7525;
    wire [30:0] _7517;
    wire [31:0] _7518;
    wire [31:0] _7520;
    wire [30:0] _7514;
    wire [31:0] _7515;
    wire [30:0] _7507;
    wire [31:0] _7508;
    wire [31:0] _7510;
    wire [30:0] _7504;
    wire [31:0] _7505;
    wire [30:0] _7497;
    wire [31:0] _7498;
    wire [31:0] _7500;
    wire [30:0] _7494;
    wire [31:0] _7495;
    wire [7:0] _7488;
    wire [7:0] _7487;
    wire [7:0] _7486;
    wire [7:0] _7485;
    wire [7:0] _7484;
    wire [7:0] _7483;
    wire [7:0] _7482;
    wire [7:0] _7481;
    wire [7:0] _7480;
    wire [7:0] _7479;
    wire [7:0] _7478;
    wire [7:0] _7477;
    wire [7:0] _7476;
    wire [7:0] _7475;
    wire [7:0] _7474;
    wire [127:0] _350;
    wire [7:0] _7473;
    wire [12:0] _7470;
    wire [12:0] _7471;
    wire [3:0] _7472;
    reg [7:0] _7489;
    wire [31:0] _7490;
    wire _7467;
    wire _7468;
    wire [31:0] _7572;
    wire [31:0] _7465;
    wire [31:0] _7573;
    wire [31:0] _351;
    reg [31:0] _7463;
    wire [31:0] _7491;
    wire _7492;
    wire [31:0] _7501;
    wire _7502;
    wire [31:0] _7511;
    wire _7512;
    wire [31:0] _7521;
    wire _7522;
    wire [31:0] _7531;
    wire _7532;
    wire [31:0] _7541;
    wire _7542;
    wire [31:0] _7551;
    wire _7552;
    wire [31:0] _7561;
    wire _7562;
    wire [31:0] _7571;
    wire [31:0] _7641;
    wire f_sw_match;
    wire _7644;
    wire _7646;
    wire _1970;
    wire _1969;
    wire f_store_we;
    wire _7634;
    wire _7635;
    wire _7637;
    wire _7639;
    wire [6:0] _1601;
    wire _7586;
    wire [6:0] _7580;
    wire [6:0] _7581;
    wire [6:0] _7582;
    wire [6:0] _352;
    reg [6:0] _7576;
    wire _7584;
    wire _7587;
    wire [6:0] _7589;
    wire [6:0] _7590;
    wire [6:0] _353;
    reg [6:0] _1602;
    wire [12:0] _1604;
    wire [12:0] _7594;
    wire [12:0] _7592;
    wire [12:0] _7595;
    wire [12:0] _354;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7630;
    wire [3:0] _7577;
    wire _7579;
    wire _7598;
    wire _7599;
    wire _355;
    reg _4105;
    wire f_spec_we;
    wire [3:0] _7426;
    wire _7428;
    wire _7602;
    wire [3:0] _7434;
    wire _7436;
    wire _7604;
    wire [3:0] _7442;
    wire _7444;
    wire _7606;
    wire [3:0] _7450;
    wire _7452;
    wire _7608;
    wire _3947;
    wire _3944;
    wire _3945;
    wire _3942;
    wire _3943;
    wire _3946;
    wire _3948;
    wire _7609;
    wire _356;
    reg _7624;
    wire [3:0] _2544;
    wire _2546;
    wire _7612;
    wire _1575;
    wire _1576;
    wire _7613;
    wire _357;
    reg _1968;
    wire _7621;
    wire _7625;
    wire _7626;
    wire _7627;
    wire _7632;
    wire _7459;
    wire _7616;
    wire _7615;
    wire _7617;
    wire _7618;
    wire _358;
    reg _7457;
    wire _7458;
    wire _7460;
    wire _7620;
    wire _7633;
    wire _359;
    reg f_sweeping;
    wire _7647;
    wire _360;
    reg f_image_valid;
    wire _7650;
    wire [3:0] _3859;
    wire _7649;
    wire _7651;
    wire _3855;
    wire _3856;
    wire _3852;
    wire _3853;
    wire _3850;
    wire _1472;
    wire _1467;
    wire _1473;
    wire _3851;
    wire _3854;
    wire _3857;
    wire _7652;
    wire _361;
    reg _2574;
    wire _2578;
    wire _2590;
    wire [1:0] _7679;
    wire [1:0] _362;
    reg [1:0] _384;
    wire _1540;
    wire _2838;
    wire _363;
    wire [7:0] _7743;
    wire [3:0] _7740;
    reg [7:0] _7757;
    wire _7739;
    wire [7:0] _7775;
    wire [12:0] _7698;
    wire [15:0] _7700;
    wire [15:0] _7697;
    wire [2:0] _7692;
    wire _7694;
    wire _7691;
    wire _7695;
    wire [15:0] _7701;
    wire [7:0] _7687;
    wire [15:0] _7688;
    wire [7:0] _7684;
    wire [15:0] _7685;
    wire _7683;
    wire [15:0] _7686;
    wire _7681;
    wire [15:0] _7689;
    wire [15:0] _7702;
    wire [15:0] _7703;
    wire [15:0] _364;
    reg [15:0] _1560;
    wire _7738;
    wire [7:0] _7798;
    wire [2:0] _1474;
    reg [7:0] _7822;
    wire _366;
    reg _1486;
    reg _1489;
    wire [6:0] _7704;
    wire [6:0] _7705;
    wire [6:0] _367;
    reg [6:0] _1483;
    wire [7:0] _1490;
    wire _7711;
    wire [7:0] _7712;
    wire [7:0] _7713;
    wire [7:0] _7715;
    wire [7:0] _368;
    reg [7:0] _1470;
    wire _1471;
    wire [1:0] _7720;
    wire _7717;
    wire _7718;
    wire [1:0] _7721;
    wire _1460;
    wire _1461;
    wire [1:0] _7722;
    wire [1:0] _7724;
    wire [1:0] _369;
    reg [1:0] _1464;
    wire _1466;
    wire _7736;
    wire [7:0] _7823;
    wire [6:0] _7733;
    wire [7:0] _7735;
    wire [2:0] _7726;
    wire _1454;
    wire _1450;
    wire _1455;
    wire [2:0] _7727;
    wire [2:0] _7729;
    wire [2:0] _370;
    reg [2:0] _1458;
    wire _4088;
    wire [7:0] _7824;
    reg _1453;
    wire _372;
    reg _1446;
    reg _1449;
    wire _4081;
    wire _4082;
    wire _4083;
    wire [7:0] _7825;
    wire _7708;
    reg _7707;
    wire _7709;
    wire [7:0] _7829;
    wire [7:0] _373;
    reg [7:0] _7732;
    wire _7830;
    wire vdd;
    wire _375;
    wire _377;
    wire _379;
    reg _1440;
    reg _1442;
    wire _1443;
    wire _7831;
    assign _1530 = _61[11:0];
    assign _1527 = _1520 < _1517;
    assign _1528 = _1502 & _1527;
    assign _1529 = _1528 ? _1517 : _1520;
    assign _1531 = _1529 < _1530;
    assign _1532 = _1531 ? _1530 : _1529;
    assign _1533 = _1513 ? _1529 : _1532;
    assign _1519 = 12'b000000000000;
    assign _1312 = 12'b111111111111;
    assign _1309 = _1307[11:0];
    assign _1306 = 13'b0000000000000;
    assign _1303 = 10'b0000000000;
    assign _1304 = { _1303,
                     _1300 };
    assign _1305 = _1296 - _1304;
    assign _1299 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1279 <= f_adjage0;
        1:
            _1279 <= f_adjage1;
        2:
            _1279 <= f_adjage2;
        default:
            _1279 <= f_adjage3;
        endcase
    end
    assign _1 = _1279;
    always @(posedge _377) begin
        if (_375)
            _1300 <= _1299;
        else
            _1300 <= _1;
    end
    assign _1301 = { _1303,
                     _1300 };
    assign _1286 = 13'b1111111111111;
    assign _1285 = _1283[12:0];
    assign _1280 = 16'b0001111111111111;
    assign _1284 = _1280 < _1283;
    assign _1287 = _1284 ? _1286 : _1285;
    assign _2 = _1287;
    always @(posedge _377) begin
        if (_375)
            _1296 <= _1306;
        else
            _1296 <= _2;
    end
    assign _1302 = _1296 < _1301;
    assign _1307 = _1302 ? _1306 : _1305;
    assign _1293 = 13'b0111111111111;
    assign _1308 = _1293 < _1307;
    assign _1311 = _1308 ? _1312 : _1309;
    assign _1291 = 1'b0;
    assign _1288 = 16'b1111111111111111;
    assign _1289 = _1283 == _1288;
    assign _3 = _1289;
    always @(posedge _377) begin
        if (_375)
            _1292 <= _1291;
        else
            _1292 <= _3;
    end
    assign _1313 = _1292 ? _1312 : _1311;
    assign _4 = _1313;
    always @(posedge _377) begin
        if (_375)
            _1520 <= _1519;
        else
            _1520 <= _4;
    end
    assign _1316 = _1283[11:0];
    always @* begin
        case (f_winner)
        0:
            _1282 <= _437;
        1:
            _1282 <= _958;
        2:
            _1282 <= _1101;
        default:
            _1282 <= _1281;
        endcase
    end
    always @* begin
        case (_1282)
        0:
            _1283 <= f_clk0;
        1:
            _1283 <= _443;
        2:
            _1283 <= _446;
        default:
            _1283 <= _446;
        endcase
    end
    assign _1314 = 16'b0000111111111111;
    assign _1315 = _1314 < _1283;
    assign _1318 = _1315 ? _1312 : _1316;
    assign _5 = _1318;
    always @(posedge _377) begin
        if (_375)
            _1517 <= _1519;
        else
            _1517 <= _5;
    end
    assign _1521 = _1517 < _1520;
    assign _1522 = _1502 & _1521;
    assign _1523 = _1522 ? _1517 : _1520;
    assign _1514 = _61[23:12];
    assign _1524 = _1514 < _1523;
    assign _1525 = _1524 ? _1514 : _1523;
    assign _1512 = 8'b00000000;
    assign _1513 = _1497 == _1512;
    assign _1526 = _1513 ? _1523 : _1525;
    assign _1510 = 8'b11111111;
    assign _1509 = _1507[7:0];
    assign _1504 = 2'b10;
    assign _1503 = 2'b01;
    assign _1437 = _1433 == _1436;
    assign _1429 = _1425 & _1428;
    assign _1438 = _1429 & _1437;
    assign _6 = _1438;
    always @(posedge _377) begin
        if (_375)
            _1502 <= _1291;
        else
            _1502 <= _6;
    end
    assign _1505 = _1502 ? _1504 : _1503;
    assign _1499 = 7'b0000000;
    assign _1506 = { _1499,
                     _1505 };
    assign _1497 = _61[31:24];
    assign _1498 = { gnd,
                     _1497 };
    assign _1507 = _1498 + _1506;
    assign _1508 = _1507[8:8];
    assign _1511 = _1508 ? _1510 : _1509;
    assign _1534 = { _1511,
                     _1526,
                     _1533 };
    assign _1479 = 32'b00000000000000000000000000000000;
    assign _1491 = _1480[31:8];
    assign _1492 = { _1490,
                     _1491 };
    assign _1493 = _1477 ? _1492 : _1480;
    assign _7 = _1493;
    always @(posedge _377) begin
        if (_375)
            _1480 <= _1479;
        else
            _1480 <= _7;
    end
    assign _1535 = _1496 ? _1534 : _1480;
    assign _1551 = _1496 | f_host_cov_we;
    assign _1549 = ~ f_sweeping;
    assign _1544 = ~ _1428;
    assign _1542 = ~ _1496;
    assign _1541 = _1538 & _1540;
    assign _1543 = _1541 & _1542;
    assign _1545 = _1543 & _1544;
    assign f_host_cov_we = _1545 & _1549;
    assign _1553 = ~ f_host_cov_we;
    assign _1552 = ~ _1496;
    assign _1554 = _1552 & _1553;
    assign _11 = _1436;
    always @(posedge _377) begin
        if (_375)
            _1572 <= _1512;
        else
            _1572 <= _11;
    end
    assign _1564 = _1560[9:2];
    assign _1565 = _1563 ? _1564 : _1557;
    assign _1566 = _1477 ? _1565 : _1557;
    assign _12 = _1566;
    always @(posedge _377) begin
        if (_375)
            _1557 <= _1512;
        else
            _1557 <= _12;
    end
    assign _1567 = _1560[9:2];
    assign _1568 = _1538 ? _1557 : _1567;
    assign _1569 = _1428 ? _1436 : _1568;
    assign _1573 = _1496 ? _1572 : _1569;
    assign _1578 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1580 = _1579[127:8];
    assign _1581 = { _1490,
                     _1580 };
    assign _1582 = _1576 ? _1581 : _1579;
    assign _14 = _1582;
    always @(posedge _377) begin
        if (_375)
            _1579 <= _1578;
        else
            _1579 <= _14;
    end
    assign _2455 = _350[7:0];
    assign _2453 = 4'b0000;
    assign _2452 = _2375[3:0];
    assign _2454 = _2452 == _2453;
    assign _2456 = _2454 ? _2380 : _2455;
    assign _2450 = _350[15:8];
    assign _2448 = 4'b0001;
    assign _2447 = _2375[3:0];
    assign _2449 = _2447 == _2448;
    assign _2451 = _2449 ? _2380 : _2450;
    assign _2445 = _350[23:16];
    assign _2443 = 4'b0010;
    assign _2442 = _2375[3:0];
    assign _2444 = _2442 == _2443;
    assign _2446 = _2444 ? _2380 : _2445;
    assign _2440 = _350[31:24];
    assign _2438 = 4'b0011;
    assign _2437 = _2375[3:0];
    assign _2439 = _2437 == _2438;
    assign _2441 = _2439 ? _2380 : _2440;
    assign _2435 = _350[39:32];
    assign _2433 = 4'b0100;
    assign _2432 = _2375[3:0];
    assign _2434 = _2432 == _2433;
    assign _2436 = _2434 ? _2380 : _2435;
    assign _2430 = _350[47:40];
    assign _2428 = 4'b0101;
    assign _2427 = _2375[3:0];
    assign _2429 = _2427 == _2428;
    assign _2431 = _2429 ? _2380 : _2430;
    assign _2425 = _350[55:48];
    assign _2423 = 4'b0110;
    assign _2422 = _2375[3:0];
    assign _2424 = _2422 == _2423;
    assign _2426 = _2424 ? _2380 : _2425;
    assign _2420 = _350[63:56];
    assign _2418 = 4'b0111;
    assign _2417 = _2375[3:0];
    assign _2419 = _2417 == _2418;
    assign _2421 = _2419 ? _2380 : _2420;
    assign _2415 = _350[71:64];
    assign _2413 = 4'b1000;
    assign _2412 = _2375[3:0];
    assign _2414 = _2412 == _2413;
    assign _2416 = _2414 ? _2380 : _2415;
    assign _2410 = _350[79:72];
    assign _2408 = 4'b1001;
    assign _2407 = _2375[3:0];
    assign _2409 = _2407 == _2408;
    assign _2411 = _2409 ? _2380 : _2410;
    assign _2405 = _350[87:80];
    assign _2403 = 4'b1010;
    assign _2402 = _2375[3:0];
    assign _2404 = _2402 == _2403;
    assign _2406 = _2404 ? _2380 : _2405;
    assign _2400 = _350[95:88];
    assign _2398 = 4'b1011;
    assign _2397 = _2375[3:0];
    assign _2399 = _2397 == _2398;
    assign _2401 = _2399 ? _2380 : _2400;
    assign _2395 = _350[103:96];
    assign _2393 = 4'b1100;
    assign _2392 = _2375[3:0];
    assign _2394 = _2392 == _2393;
    assign _2396 = _2394 ? _2380 : _2395;
    assign _2390 = _350[111:104];
    assign _2388 = 4'b1101;
    assign _2387 = _2375[3:0];
    assign _2389 = _2387 == _2388;
    assign _2391 = _2389 ? _2380 : _2390;
    assign _2385 = _350[119:112];
    assign _2383 = 4'b1110;
    assign _2382 = _2375[3:0];
    assign _2384 = _2382 == _2383;
    assign _2386 = _2384 ? _2380 : _2385;
    assign _1589 = _1585 ? _1490 : _1588;
    assign _15 = _1589;
    always @(posedge _377) begin
        if (_375)
            _1588 <= _1512;
        else
            _1588 <= _15;
    end
    assign _1616 = _1612 ? _1588 : _1615;
    assign _16 = _1616;
    always @(posedge _377) begin
        if (_375)
            _1615 <= _1512;
        else
            _1615 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2013 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _2013;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wd1 <= _1512;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2365 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2365;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wd0 <= _1512;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_1977)
        0:
            _2380 <= f_pkt_wd0;
        1:
            _2380 <= f_pkt_wd1;
        2:
            _2380 <= _1615;
        default:
            _2380 <= _1615;
        endcase
    end
    assign _2379 = _350[127:120];
    assign _2377 = 4'b1111;
    assign _2376 = _2375[3:0];
    assign _2378 = _2376 == _2377;
    assign _2381 = _2378 ? _2380 : _2379;
    assign _2457 = { _2381,
                     _2386,
                     _2391,
                     _2396,
                     _2401,
                     _2406,
                     _2411,
                     _2416,
                     _2421,
                     _2426,
                     _2431,
                     _2436,
                     _2441,
                     _2446,
                     _2451,
                     _2456 };
    assign _2458 = f_store_we ? _1579 : _2457;
    assign _2459 = f_store_we | f_rmw_go;
    assign _2513 = f_pkt_g0 | f_pkt_g1;
    assign _2524 = _2513 | f_pkt_gh;
    assign _2460 = f_fetch_rd | f_sweeping;
    assign _2525 = _2460 | _2524;
    assign _2540 = _2525 | _2539;
    assign _2568 = _1960[1:0];
    assign _2567 = _456[1:0];
    assign _2569 = _1955 ? _2568 : _2567;
    assign _2570 = { _1432,
                     _2569 };
    assign _2565 = f_sw_cnt[11:4];
    assign _2547 = _1560[11:4];
    assign _2548 = _2546 ? _2547 : _2543;
    assign _2549 = _1576 ? _2548 : _2543;
    assign _24 = _2549;
    always @(posedge _377) begin
        if (_375)
            _2543 <= _1512;
        else
            _2543 <= _24;
    end
    assign _2558 = _1960[1:0];
    assign _2559 = { _1953,
                     _2558 };
    assign _2557 = _2556[11:4];
    assign _2560 = _2539 ? _2559 : _2557;
    assign _2561 = f_store_we ? _2543 : _2560;
    assign _2566 = f_sweeping ? _2565 : _2561;
    assign _2571 = f_fetch_rd ? _2570 : _2566;
    assign _2786 = _2695 & _2785;
    assign _2787 = ~ _2786;
    assign _2633 = _2621[23:16];
    assign _2632 = _519[23:16];
    assign _2634 = _1955 ? _2633 : _2632;
    assign _2630 = _926[86:79];
    assign _2629 = _920[86:79];
    assign _2628 = _914[86:79];
    assign _2627 = _400[86:79];
    always @* begin
        case (f_winner)
        0:
            _2631 <= _2627;
        1:
            _2631 <= _2628;
        2:
            _2631 <= _2629;
        default:
            _2631 <= _2630;
        endcase
    end
    assign _2635 = f_entry_now ? _2634 : _2631;
    assign _2636 = _2635 & f_a_mask;
    assign _2625 = ~ f_a_mask;
    assign _2626 = f_poe & _2625;
    assign _2637 = _2626 | _2636;
    assign _2687 = _2637 | _2686;
    assign _2688 = _2611 ? _2687 : f_poe;
    assign _2690 = _2593 ? _1512 : _2688;
    assign _2692 = _2590 ? _1512 : _2690;
    assign _26 = _2692;
    always @(posedge _377) begin
        if (_375)
            f_poe <= _1512;
        else
            f_poe <= _26;
    end
    assign _2788 = f_poe & _2787;
    assign _2824 = ~ _2695;
    assign _2783 = f_lane1_out & _2777;
    assign _2782 = ~ f_lane1_out;
    assign _2780 = ~ f_lane0_out;
    assign _2781 = _2780 & _2777;
    assign _2779 = f_lane0_out & _2777;
    assign _2778 = ~ f_lane0_out;
    assign _2777 = f_pout[0:0];
    assign _2776 = _2705[2:0];
    always @* begin
        case (_2776)
        0:
            _2784 <= _2777;
        1:
            _2784 <= f_lane0_out;
        2:
            _2784 <= _2778;
        3:
            _2784 <= _2779;
        4:
            _2784 <= _2781;
        5:
            _2784 <= f_lane1_out;
        6:
            _2784 <= _2782;
        default:
            _2784 <= _2783;
        endcase
    end
    assign _2774 = f_lane1_out & _2768;
    assign _2773 = ~ f_lane1_out;
    assign _2771 = ~ f_lane0_out;
    assign _2772 = _2771 & _2768;
    assign _2770 = f_lane0_out & _2768;
    assign _2769 = ~ f_lane0_out;
    assign _2768 = f_pout[1:1];
    assign _2767 = _2705[5:3];
    always @* begin
        case (_2767)
        0:
            _2775 <= _2768;
        1:
            _2775 <= f_lane0_out;
        2:
            _2775 <= _2769;
        3:
            _2775 <= _2770;
        4:
            _2775 <= _2772;
        5:
            _2775 <= f_lane1_out;
        6:
            _2775 <= _2773;
        default:
            _2775 <= _2774;
        endcase
    end
    assign _2765 = f_lane1_out & _2759;
    assign _2764 = ~ f_lane1_out;
    assign _2762 = ~ f_lane0_out;
    assign _2763 = _2762 & _2759;
    assign _2761 = f_lane0_out & _2759;
    assign _2760 = ~ f_lane0_out;
    assign _2759 = f_pout[2:2];
    assign _2758 = _2705[8:6];
    always @* begin
        case (_2758)
        0:
            _2766 <= _2759;
        1:
            _2766 <= f_lane0_out;
        2:
            _2766 <= _2760;
        3:
            _2766 <= _2761;
        4:
            _2766 <= _2763;
        5:
            _2766 <= f_lane1_out;
        6:
            _2766 <= _2764;
        default:
            _2766 <= _2765;
        endcase
    end
    assign _2756 = f_lane1_out & _2750;
    assign _2755 = ~ f_lane1_out;
    assign _2753 = ~ f_lane0_out;
    assign _2754 = _2753 & _2750;
    assign _2752 = f_lane0_out & _2750;
    assign _2751 = ~ f_lane0_out;
    assign _2750 = f_pout[3:3];
    assign _2749 = _2705[11:9];
    always @* begin
        case (_2749)
        0:
            _2757 <= _2750;
        1:
            _2757 <= f_lane0_out;
        2:
            _2757 <= _2751;
        3:
            _2757 <= _2752;
        4:
            _2757 <= _2754;
        5:
            _2757 <= f_lane1_out;
        6:
            _2757 <= _2755;
        default:
            _2757 <= _2756;
        endcase
    end
    assign _2747 = f_lane1_out & _2741;
    assign _2746 = ~ f_lane1_out;
    assign _2744 = ~ f_lane0_out;
    assign _2745 = _2744 & _2741;
    assign _2743 = f_lane0_out & _2741;
    assign _2742 = ~ f_lane0_out;
    assign _2741 = f_pout[4:4];
    assign _2740 = _2705[14:12];
    always @* begin
        case (_2740)
        0:
            _2748 <= _2741;
        1:
            _2748 <= f_lane0_out;
        2:
            _2748 <= _2742;
        3:
            _2748 <= _2743;
        4:
            _2748 <= _2745;
        5:
            _2748 <= f_lane1_out;
        6:
            _2748 <= _2746;
        default:
            _2748 <= _2747;
        endcase
    end
    assign _2738 = f_lane1_out & _2732;
    assign _2737 = ~ f_lane1_out;
    assign _2735 = ~ f_lane0_out;
    assign _2736 = _2735 & _2732;
    assign _2734 = f_lane0_out & _2732;
    assign _2733 = ~ f_lane0_out;
    assign _2732 = f_pout[5:5];
    assign _2731 = _2705[17:15];
    always @* begin
        case (_2731)
        0:
            _2739 <= _2732;
        1:
            _2739 <= f_lane0_out;
        2:
            _2739 <= _2733;
        3:
            _2739 <= _2734;
        4:
            _2739 <= _2736;
        5:
            _2739 <= f_lane1_out;
        6:
            _2739 <= _2737;
        default:
            _2739 <= _2738;
        endcase
    end
    assign _2729 = f_lane1_out & _2723;
    assign _2728 = ~ f_lane1_out;
    assign _2726 = ~ f_lane0_out;
    assign _2727 = _2726 & _2723;
    assign _2725 = f_lane0_out & _2723;
    assign _2724 = ~ f_lane0_out;
    assign _2723 = f_pout[6:6];
    assign _2722 = _2705[20:18];
    always @* begin
        case (_2722)
        0:
            _2730 <= _2723;
        1:
            _2730 <= f_lane0_out;
        2:
            _2730 <= _2724;
        3:
            _2730 <= _2725;
        4:
            _2730 <= _2727;
        5:
            _2730 <= f_lane1_out;
        6:
            _2730 <= _2728;
        default:
            _2730 <= _2729;
        endcase
    end
    assign _2720 = f_lane1_out & _2710;
    assign _2719 = ~ f_lane1_out;
    assign _2715 = ~ f_lane0_out;
    assign _2716 = _2715 & _2710;
    assign _2714 = f_lane0_out & _2710;
    assign _2713 = ~ f_lane0_out;
    assign _2815 = _2814[3:0];
    assign _2817 = { _2815,
                     _2453 };
    assign _2812 = 2'b00;
    assign _2811 = _2810[5:0];
    assign _2813 = { _2811,
                     _2812 };
    assign _2807 = f_tx_sr[6:0];
    assign _2809 = { _2807,
                     _1291 };
    assign _2806 = f_w_tx_pin[0:0];
    assign _2810 = _2806 ? _2809 : f_tx_sr;
    assign _2805 = f_w_tx_pin[1:1];
    assign _2814 = _2805 ? _2813 : _2810;
    assign _2804 = f_w_tx_pin[2:2];
    assign _2818 = _2804 ? _2817 : _2814;
    assign _2819 = _2818 & _2686;
    assign _2682 = _2681[3:0];
    assign _2684 = { _2682,
                     _2453 };
    assign _2678 = _2677[5:0];
    assign _2680 = { _2678,
                     _2812 };
    assign _2674 = _2673[6:0];
    assign _2676 = { _2674,
                     _1291 };
    assign _2671 = 8'b00001111;
    assign _2670 = 8'b00000011;
    assign _2669 = 8'b00000001;
    always @* begin
        case (_2668)
        0:
            _2673 <= _2669;
        1:
            _2673 <= _2670;
        2:
            _2673 <= _2671;
        default:
            _2673 <= _1510;
        endcase
    end
    assign _2653 = f_w_tx_pin[0:0];
    assign _2677 = _2653 ? _2676 : _2673;
    assign _2652 = f_w_tx_pin[1:1];
    assign _2681 = _2652 ? _2680 : _2677;
    assign _2651 = f_w_tx_pin[2:2];
    assign _2685 = _2651 ? _2684 : _2681;
    assign _2638 = ~ f_entry_now;
    assign f_a_tx_en = _2638 & _2643;
    assign _2686 = f_a_tx_en ? _2685 : _1512;
    assign _2802 = ~ _2686;
    assign _2797 = _2621[15:8];
    assign _2796 = _519[15:8];
    assign _2798 = _1955 ? _2797 : _2796;
    assign _2794 = _926[78:71];
    assign _2793 = _920[78:71];
    assign _2792 = _914[78:71];
    assign _2791 = _400[78:71];
    always @* begin
        case (f_winner)
        0:
            _2795 <= _2791;
        1:
            _2795 <= _2792;
        2:
            _2795 <= _2793;
        default:
            _2795 <= _2794;
        endcase
    end
    assign _2799 = f_entry_now ? _2798 : _2795;
    assign _2800 = _2799 & f_a_mask;
    assign _2622 = _2621[7:0];
    assign _2620 = _519[7:0];
    assign _2623 = _1955 ? _2622 : _2620;
    assign _2618 = _926[70:63];
    assign _2617 = _920[70:63];
    assign _2616 = _914[70:63];
    assign _2615 = _400[70:63];
    always @* begin
        case (f_winner)
        0:
            _2619 <= _2615;
        1:
            _2619 <= _2616;
        2:
            _2619 <= _2617;
        default:
            _2619 <= _2618;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2623 : _2619;
    assign _2789 = ~ f_a_mask;
    assign _2790 = f_pout & _2789;
    assign _2801 = _2790 | _2800;
    assign _2803 = _2801 & _2802;
    assign _2820 = _2803 | _2819;
    assign _2609 = _855 == _2812;
    assign f_drive = _2609 | _857;
    assign _2611 = f_act_en & f_drive;
    assign _2821 = _2611 ? _2820 : f_pout;
    assign _2823 = _2590 ? _1512 : _2821;
    assign _28 = _2823;
    always @(posedge _377) begin
        if (_375)
            f_pout <= _1512;
        else
            f_pout <= _28;
    end
    assign _2710 = f_pout[7:7];
    assign _2705 = { _2698,
                     _2701,
                     _2704 };
    assign _2706 = _2705[23:21];
    always @* begin
        case (_2706)
        0:
            _2721 <= _2710;
        1:
            _2721 <= f_lane0_out;
        2:
            _2721 <= _2713;
        3:
            _2721 <= _2714;
        4:
            _2721 <= _2716;
        5:
            _2721 <= f_lane1_out;
        6:
            _2721 <= _2719;
        default:
            _2721 <= _2720;
        endcase
    end
    assign _2785 = { _2721,
                     _2730,
                     _2739,
                     _2748,
                     _2757,
                     _2766,
                     _2775,
                     _2784 };
    assign _2825 = _2785 & _2824;
    always @(posedge _377) begin
        if (_375)
            _2869 <= _2812;
        else
            _2869 <= _2866;
    end
    assign _2876 = { _2869,
                     _2872,
                     _2875 };
    always @(posedge _377) begin
        if (_375)
            _2835 <= _1291;
        else
            _2835 <= _1420;
    end
    assign _2842 = { _2835,
                     _2837,
                     _2838,
                     _2841 };
    always @(posedge _377) begin
        if (_375)
            _2831 <= _2812;
        else
            _2831 <= f_winner;
    end
    assign _2828 = _1432[5:4];
    assign _2832 = { _2828,
                     _2831 };
    assign _2827 = _1432[3:0];
    assign _2826 = _1423[5:4];
    always @* begin
        case (_2826)
        0:
            _2877 <= _2827;
        1:
            _2877 <= _2832;
        2:
            _2877 <= _2842;
        default:
            _2877 <= _2876;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _2882 <= _1291;
        else
            _2882 <= f_viol_now;
    end
    assign _7827 = ~ _111;
    assign _7826 = ~ _112;
    assign _7828 = { _363,
                     _122,
                     _120,
                     _113,
                     _7826,
                     _7827,
                     _110,
                     _109 };
    assign _2938 = _2914 ? _2937 : _2917;
    assign _34 = _2938;
    always @(posedge _377) begin
        if (_375)
            _2917 <= _1512;
        else
            _2917 <= _34;
    end
    assign _35 = _2917;
    assign _7821 = _5897 ? _1512 : _35;
    assign _3153 = 5'b11111;
    assign _3154 = _36 == _3153;
    assign _3155 = _2942 & _3154;
    always @(posedge _377) begin
        if (_375)
            _3156 <= _1512;
        else
            if (_3155)
                _3156 <= _248;
    end
    assign _3147 = 5'b11110;
    assign _3148 = _36 == _3147;
    assign _3149 = _2942 & _3148;
    always @(posedge _377) begin
        if (_375)
            _3150 <= _1512;
        else
            if (_3149)
                _3150 <= _248;
    end
    assign _3141 = 5'b11101;
    assign _3142 = _36 == _3141;
    assign _3143 = _2942 & _3142;
    always @(posedge _377) begin
        if (_375)
            _3144 <= _1512;
        else
            if (_3143)
                _3144 <= _248;
    end
    assign _3135 = 5'b11100;
    assign _3136 = _36 == _3135;
    assign _3137 = _2942 & _3136;
    always @(posedge _377) begin
        if (_375)
            _3138 <= _1512;
        else
            if (_3137)
                _3138 <= _248;
    end
    assign _3129 = 5'b11011;
    assign _3130 = _36 == _3129;
    assign _3131 = _2942 & _3130;
    always @(posedge _377) begin
        if (_375)
            _3132 <= _1512;
        else
            if (_3131)
                _3132 <= _248;
    end
    assign _3123 = 5'b11010;
    assign _3124 = _36 == _3123;
    assign _3125 = _2942 & _3124;
    always @(posedge _377) begin
        if (_375)
            _3126 <= _1512;
        else
            if (_3125)
                _3126 <= _248;
    end
    assign _3117 = 5'b11001;
    assign _3118 = _36 == _3117;
    assign _3119 = _2942 & _3118;
    always @(posedge _377) begin
        if (_375)
            _3120 <= _1512;
        else
            if (_3119)
                _3120 <= _248;
    end
    assign _3111 = 5'b11000;
    assign _3112 = _36 == _3111;
    assign _3113 = _2942 & _3112;
    always @(posedge _377) begin
        if (_375)
            _3114 <= _1512;
        else
            if (_3113)
                _3114 <= _248;
    end
    assign _3105 = 5'b10111;
    assign _3106 = _36 == _3105;
    assign _3107 = _2942 & _3106;
    always @(posedge _377) begin
        if (_375)
            _3108 <= _1512;
        else
            if (_3107)
                _3108 <= _248;
    end
    assign _3099 = 5'b10110;
    assign _3100 = _36 == _3099;
    assign _3101 = _2942 & _3100;
    always @(posedge _377) begin
        if (_375)
            _3102 <= _1512;
        else
            if (_3101)
                _3102 <= _248;
    end
    assign _3093 = 5'b10101;
    assign _3094 = _36 == _3093;
    assign _3095 = _2942 & _3094;
    always @(posedge _377) begin
        if (_375)
            _3096 <= _1512;
        else
            if (_3095)
                _3096 <= _248;
    end
    assign _3087 = 5'b10100;
    assign _3088 = _36 == _3087;
    assign _3089 = _2942 & _3088;
    always @(posedge _377) begin
        if (_375)
            _3090 <= _1512;
        else
            if (_3089)
                _3090 <= _248;
    end
    assign _3081 = 5'b10011;
    assign _3082 = _36 == _3081;
    assign _3083 = _2942 & _3082;
    always @(posedge _377) begin
        if (_375)
            _3084 <= _1512;
        else
            if (_3083)
                _3084 <= _248;
    end
    assign _3075 = 5'b10010;
    assign _3076 = _36 == _3075;
    assign _3077 = _2942 & _3076;
    always @(posedge _377) begin
        if (_375)
            _3078 <= _1512;
        else
            if (_3077)
                _3078 <= _248;
    end
    assign _3069 = 5'b10001;
    assign _3070 = _36 == _3069;
    assign _3071 = _2942 & _3070;
    always @(posedge _377) begin
        if (_375)
            _3072 <= _1512;
        else
            if (_3071)
                _3072 <= _248;
    end
    assign _3063 = 5'b10000;
    assign _3064 = _36 == _3063;
    assign _3065 = _2942 & _3064;
    always @(posedge _377) begin
        if (_375)
            _3066 <= _1512;
        else
            if (_3065)
                _3066 <= _248;
    end
    assign _3057 = 5'b01111;
    assign _3058 = _36 == _3057;
    assign _3059 = _2942 & _3058;
    always @(posedge _377) begin
        if (_375)
            _3060 <= _1512;
        else
            if (_3059)
                _3060 <= _248;
    end
    assign _3051 = 5'b01110;
    assign _3052 = _36 == _3051;
    assign _3053 = _2942 & _3052;
    always @(posedge _377) begin
        if (_375)
            _3054 <= _1512;
        else
            if (_3053)
                _3054 <= _248;
    end
    assign _3045 = 5'b01101;
    assign _3046 = _36 == _3045;
    assign _3047 = _2942 & _3046;
    always @(posedge _377) begin
        if (_375)
            _3048 <= _1512;
        else
            if (_3047)
                _3048 <= _248;
    end
    assign _3039 = 5'b01100;
    assign _3040 = _36 == _3039;
    assign _3041 = _2942 & _3040;
    always @(posedge _377) begin
        if (_375)
            _3042 <= _1512;
        else
            if (_3041)
                _3042 <= _248;
    end
    assign _3033 = 5'b01011;
    assign _3034 = _36 == _3033;
    assign _3035 = _2942 & _3034;
    always @(posedge _377) begin
        if (_375)
            _3036 <= _1512;
        else
            if (_3035)
                _3036 <= _248;
    end
    assign _3027 = 5'b01010;
    assign _3028 = _36 == _3027;
    assign _3029 = _2942 & _3028;
    always @(posedge _377) begin
        if (_375)
            _3030 <= _1512;
        else
            if (_3029)
                _3030 <= _248;
    end
    assign _3021 = 5'b01001;
    assign _3022 = _36 == _3021;
    assign _3023 = _2942 & _3022;
    always @(posedge _377) begin
        if (_375)
            _3024 <= _1512;
        else
            if (_3023)
                _3024 <= _248;
    end
    assign _3015 = 5'b01000;
    assign _3016 = _36 == _3015;
    assign _3017 = _2942 & _3016;
    always @(posedge _377) begin
        if (_375)
            _3018 <= _1512;
        else
            if (_3017)
                _3018 <= _248;
    end
    assign _3009 = 5'b00111;
    assign _3010 = _36 == _3009;
    assign _3011 = _2942 & _3010;
    always @(posedge _377) begin
        if (_375)
            _3012 <= _1512;
        else
            if (_3011)
                _3012 <= _248;
    end
    assign _3003 = 5'b00110;
    assign _3004 = _36 == _3003;
    assign _3005 = _2942 & _3004;
    always @(posedge _377) begin
        if (_375)
            _3006 <= _1512;
        else
            if (_3005)
                _3006 <= _248;
    end
    assign _2997 = 5'b00101;
    assign _2998 = _36 == _2997;
    assign _2999 = _2942 & _2998;
    always @(posedge _377) begin
        if (_375)
            _3000 <= _1512;
        else
            if (_2999)
                _3000 <= _248;
    end
    assign _2991 = 5'b00100;
    assign _2992 = _36 == _2991;
    assign _2993 = _2942 & _2992;
    always @(posedge _377) begin
        if (_375)
            _2994 <= _1512;
        else
            if (_2993)
                _2994 <= _248;
    end
    assign _2985 = 5'b00011;
    assign _2986 = _36 == _2985;
    assign _2987 = _2942 & _2986;
    always @(posedge _377) begin
        if (_375)
            _2988 <= _1512;
        else
            if (_2987)
                _2988 <= _248;
    end
    assign _2979 = 5'b00010;
    assign _2980 = _36 == _2979;
    assign _2981 = _2942 & _2980;
    always @(posedge _377) begin
        if (_375)
            _2982 <= _1512;
        else
            if (_2981)
                _2982 <= _248;
    end
    assign _2973 = 5'b00001;
    assign _2974 = _36 == _2973;
    assign _2975 = _2942 & _2974;
    always @(posedge _377) begin
        if (_375)
            _2976 <= _1512;
        else
            if (_2975)
                _2976 <= _248;
    end
    assign _2967 = 5'b00000;
    assign _2949 = f_rx_rc[4:0];
    assign _2950 = _2948 + _2949;
    assign _2944 = _36 + _2973;
    assign _2945 = _2942 ? _2944 : _36;
    assign _2951 = _245 ? _2950 : _2945;
    always @(posedge _377) begin
        if (_375)
            _2954 <= _2967;
        else
            _2954 <= _2951;
    end
    assign _36 = _2954;
    assign _2968 = _36 == _2967;
    assign _2969 = _2942 & _2968;
    always @(posedge _377) begin
        if (_375)
            _2970 <= _1512;
        else
            if (_2969)
                _2970 <= _248;
    end
    assign _2963 = _2948 + _2973;
    assign _2964 = _2961 ? _2963 : _2948;
    assign _37 = _2964;
    always @(posedge _377) begin
        if (_375)
            _2948 <= _2967;
        else
            _2948 <= _37;
    end
    always @* begin
        case (_2948)
        0:
            _3157 <= _2970;
        1:
            _3157 <= _2976;
        2:
            _3157 <= _2982;
        3:
            _3157 <= _2988;
        4:
            _3157 <= _2994;
        5:
            _3157 <= _3000;
        6:
            _3157 <= _3006;
        7:
            _3157 <= _3012;
        8:
            _3157 <= _3018;
        9:
            _3157 <= _3024;
        10:
            _3157 <= _3030;
        11:
            _3157 <= _3036;
        12:
            _3157 <= _3042;
        13:
            _3157 <= _3048;
        14:
            _3157 <= _3054;
        15:
            _3157 <= _3060;
        16:
            _3157 <= _3066;
        17:
            _3157 <= _3072;
        18:
            _3157 <= _3078;
        19:
            _3157 <= _3084;
        20:
            _3157 <= _3090;
        21:
            _3157 <= _3096;
        22:
            _3157 <= _3102;
        23:
            _3157 <= _3108;
        24:
            _3157 <= _3114;
        25:
            _3157 <= _3120;
        26:
            _3157 <= _3126;
        27:
            _3157 <= _3132;
        28:
            _3157 <= _3138;
        29:
            _3157 <= _3144;
        30:
            _3157 <= _3150;
        default:
            _3157 <= _3156;
        endcase
    end
    assign _38 = _3157;
    assign _7818 = _112 ? _1512 : _38;
    assign _7812 = _59[47:40];
    assign _7811 = _59[39:32];
    assign _7810 = _59[31:24];
    assign _7809 = _59[23:16];
    assign _7808 = _59[15:8];
    assign _3696 = 3'b111;
    assign _3697 = _3164 == _3696;
    assign _3698 = _3161 & _3697;
    assign _3695 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _377) begin
        if (_375)
            _3699 <= _3695;
        else
            if (_3698)
                _3699 <= _57;
    end
    assign _3690 = 3'b110;
    assign _3691 = _3164 == _3690;
    assign _3692 = _3161 & _3691;
    always @(posedge _377) begin
        if (_375)
            _3693 <= _3695;
        else
            if (_3692)
                _3693 <= _57;
    end
    assign _3684 = 3'b101;
    assign _3685 = _3164 == _3684;
    assign _3686 = _3161 & _3685;
    always @(posedge _377) begin
        if (_375)
            _3687 <= _3695;
        else
            if (_3686)
                _3687 <= _57;
    end
    assign _3678 = 3'b100;
    assign _3679 = _3164 == _3678;
    assign _3680 = _3161 & _3679;
    always @(posedge _377) begin
        if (_375)
            _3681 <= _3695;
        else
            if (_3680)
                _3681 <= _57;
    end
    assign _3672 = 3'b011;
    assign _3673 = _3164 == _3672;
    assign _3674 = _3161 & _3673;
    always @(posedge _377) begin
        if (_375)
            _3675 <= _3695;
        else
            if (_3674)
                _3675 <= _57;
    end
    assign _3666 = 3'b010;
    assign _3667 = _3164 == _3666;
    assign _3668 = _3161 & _3667;
    always @(posedge _377) begin
        if (_375)
            _3669 <= _3695;
        else
            if (_3668)
                _3669 <= _57;
    end
    assign _3660 = 3'b001;
    assign _3661 = _3164 == _3660;
    assign _3662 = _3161 & _3661;
    always @(posedge _377) begin
        if (_375)
            _3663 <= _3695;
        else
            if (_3662)
                _3663 <= _57;
    end
    assign _3166 = _3164 + _3660;
    assign _3167 = _3161 ? _3166 : _3164;
    assign _39 = _3167;
    always @(posedge _377) begin
        if (_375)
            _3164 <= _1299;
        else
            _3164 <= _39;
    end
    assign _3655 = _3164 == _1299;
    assign _3656 = _3161 & _3655;
    assign _2864 = { _2856,
                     f_unexp_now };
    assign _2866 = f_amb_now ? _2812 : _2864;
    assign _3635 = _3526 - _3631;
    assign _3175 = 29'b11111111111111111111111111111;
    assign _3174 = 29'b00000000000000000000000000000;
    assign _3177 = 29'b00000000000000000000000000001;
    assign _3178 = ts_hi_m1 + _3177;
    assign _3171 = ts_reg[2:0];
    assign _3173 = _3171 == _3696;
    assign _3179 = _3173 ? _3178 : ts_hi_m1;
    assign _40 = _3179;
    always @(posedge _377) begin
        if (_375)
            ts_hi_m1 <= _3175;
        else
            ts_hi_m1 <= _40;
    end
    assign _3633 = ts_reg[31:3];
    assign _3197 = _3184 + _3660;
    assign _3193 = _3184 == _3696;
    assign _3194 = ~ _3193;
    assign _3191 = _903[0:0];
    assign _3195 = _3191 & _3194;
    assign _3198 = _3195 ? _3197 : _3184;
    assign _3188 = _903[0:0];
    assign _3189 = ~ _3188;
    assign _3186 = f_changed[0:0];
    assign _3185 = f_chg_now[0:0];
    assign _3187 = _3185 & _3186;
    assign _3190 = _3187 & _3189;
    assign _3200 = _3190 ? _3660 : _3198;
    assign _3181 = _384 == _1503;
    assign _3201 = _3181 ? _3200 : _3184;
    assign _41 = _3201;
    always @(posedge _377) begin
        if (_375)
            _3184 <= _1299;
        else
            _3184 <= _41;
    end
    assign _3624 = _903[0:0];
    assign _3626 = _3624 ? _3184 : _1299;
    assign _3218 = _3205 + _3660;
    assign _3214 = _3205 == _3696;
    assign _3215 = ~ _3214;
    assign _3212 = _903[1:1];
    assign _3216 = _3212 & _3215;
    assign _3219 = _3216 ? _3218 : _3205;
    assign _3209 = _903[1:1];
    assign _3210 = ~ _3209;
    assign _3207 = f_changed[1:1];
    assign _3206 = f_chg_now[1:1];
    assign _3208 = _3206 & _3207;
    assign _3211 = _3208 & _3210;
    assign _3221 = _3211 ? _3660 : _3219;
    assign _3202 = _384 == _1503;
    assign _3222 = _3202 ? _3221 : _3205;
    assign _42 = _3222;
    always @(posedge _377) begin
        if (_375)
            _3205 <= _1299;
        else
            _3205 <= _42;
    end
    assign _3621 = _903[1:1];
    assign _3623 = _3621 ? _3205 : _1299;
    assign _3627 = _3583 ? _3626 : _3623;
    assign _3239 = _3226 + _3660;
    assign _3235 = _3226 == _3696;
    assign _3236 = ~ _3235;
    assign _3233 = _903[2:2];
    assign _3237 = _3233 & _3236;
    assign _3240 = _3237 ? _3239 : _3226;
    assign _3230 = _903[2:2];
    assign _3231 = ~ _3230;
    assign _3228 = f_changed[2:2];
    assign _3227 = f_chg_now[2:2];
    assign _3229 = _3227 & _3228;
    assign _3232 = _3229 & _3231;
    assign _3242 = _3232 ? _3660 : _3240;
    assign _3223 = _384 == _1503;
    assign _3243 = _3223 ? _3242 : _3226;
    assign _43 = _3243;
    always @(posedge _377) begin
        if (_375)
            _3226 <= _1299;
        else
            _3226 <= _43;
    end
    assign _3617 = _903[2:2];
    assign _3619 = _3617 ? _3226 : _1299;
    assign _3260 = _3247 + _3660;
    assign _3256 = _3247 == _3696;
    assign _3257 = ~ _3256;
    assign _3254 = _903[3:3];
    assign _3258 = _3254 & _3257;
    assign _3261 = _3258 ? _3260 : _3247;
    assign _3251 = _903[3:3];
    assign _3252 = ~ _3251;
    assign _3249 = f_changed[3:3];
    assign _3248 = f_chg_now[3:3];
    assign _3250 = _3248 & _3249;
    assign _3253 = _3250 & _3252;
    assign _3263 = _3253 ? _3660 : _3261;
    assign _3244 = _384 == _1503;
    assign _3264 = _3244 ? _3263 : _3247;
    assign _44 = _3264;
    always @(posedge _377) begin
        if (_375)
            _3247 <= _1299;
        else
            _3247 <= _44;
    end
    assign _3614 = _903[3:3];
    assign _3616 = _3614 ? _3247 : _1299;
    assign _3620 = _3586 ? _3619 : _3616;
    assign _3628 = _3585 ? _3627 : _3620;
    assign _3281 = _3268 + _3660;
    assign _3277 = _3268 == _3696;
    assign _3278 = ~ _3277;
    assign _3275 = _903[4:4];
    assign _3279 = _3275 & _3278;
    assign _3282 = _3279 ? _3281 : _3268;
    assign _3272 = _903[4:4];
    assign _3273 = ~ _3272;
    assign _3270 = f_changed[4:4];
    assign _3269 = f_chg_now[4:4];
    assign _3271 = _3269 & _3270;
    assign _3274 = _3271 & _3273;
    assign _3284 = _3274 ? _3660 : _3282;
    assign _3265 = _384 == _1503;
    assign _3285 = _3265 ? _3284 : _3268;
    assign _45 = _3285;
    always @(posedge _377) begin
        if (_375)
            _3268 <= _1299;
        else
            _3268 <= _45;
    end
    assign _3609 = _903[4:4];
    assign _3611 = _3609 ? _3268 : _1299;
    assign _3302 = _3289 + _3660;
    assign _3298 = _3289 == _3696;
    assign _3299 = ~ _3298;
    assign _3296 = _903[5:5];
    assign _3300 = _3296 & _3299;
    assign _3303 = _3300 ? _3302 : _3289;
    assign _3293 = _903[5:5];
    assign _3294 = ~ _3293;
    assign _3291 = f_changed[5:5];
    assign _3290 = f_chg_now[5:5];
    assign _3292 = _3290 & _3291;
    assign _3295 = _3292 & _3294;
    assign _3305 = _3295 ? _3660 : _3303;
    assign _3286 = _384 == _1503;
    assign _3306 = _3286 ? _3305 : _3289;
    assign _46 = _3306;
    always @(posedge _377) begin
        if (_375)
            _3289 <= _1299;
        else
            _3289 <= _46;
    end
    assign _3606 = _903[5:5];
    assign _3608 = _3606 ? _3289 : _1299;
    assign _3612 = _3590 ? _3611 : _3608;
    assign _3323 = _3310 + _3660;
    assign _3319 = _3310 == _3696;
    assign _3320 = ~ _3319;
    assign _3317 = _903[6:6];
    assign _3321 = _3317 & _3320;
    assign _3324 = _3321 ? _3323 : _3310;
    assign _3314 = _903[6:6];
    assign _3315 = ~ _3314;
    assign _3312 = f_changed[6:6];
    assign _3311 = f_chg_now[6:6];
    assign _3313 = _3311 & _3312;
    assign _3316 = _3313 & _3315;
    assign _3326 = _3316 ? _3660 : _3324;
    assign _3307 = _384 == _1503;
    assign _3327 = _3307 ? _3326 : _3310;
    assign _47 = _3327;
    always @(posedge _377) begin
        if (_375)
            _3310 <= _1299;
        else
            _3310 <= _47;
    end
    assign _3602 = _903[6:6];
    assign _3604 = _3602 ? _3310 : _1299;
    assign _3344 = _3331 + _3660;
    assign _3340 = _3331 == _3696;
    assign _3341 = ~ _3340;
    assign _3338 = _903[7:7];
    assign _3342 = _3338 & _3341;
    assign _3345 = _3342 ? _3344 : _3331;
    assign _3335 = _903[7:7];
    assign _3336 = ~ _3335;
    assign _3333 = f_changed[7:7];
    assign _3332 = f_chg_now[7:7];
    assign _3334 = _3332 & _3333;
    assign _3337 = _3334 & _3336;
    assign _3347 = _3337 ? _3660 : _3345;
    assign _3328 = _384 == _1503;
    assign _3348 = _3328 ? _3347 : _3331;
    assign _48 = _3348;
    always @(posedge _377) begin
        if (_375)
            _3331 <= _1299;
        else
            _3331 <= _48;
    end
    assign _3599 = _903[7:7];
    assign _3601 = _3599 ? _3331 : _1299;
    assign _3605 = _3593 ? _3604 : _3601;
    assign _3613 = _3592 ? _3612 : _3605;
    assign _3629 = _3589 ? _3628 : _3613;
    assign _3594 = _932[7:7];
    assign _3593 = _932[6:6];
    assign _3595 = _3593 | _3594;
    assign _3591 = _932[5:5];
    assign _3590 = _932[4:4];
    assign _3592 = _3590 | _3591;
    assign _3596 = _3592 | _3595;
    assign _3587 = _932[3:3];
    assign _3586 = _932[2:2];
    assign _3588 = _3586 | _3587;
    assign _3584 = _932[1:1];
    assign _3583 = _932[0:0];
    assign _3585 = _3583 | _3584;
    assign _3589 = _3585 | _3588;
    assign _3597 = _3589 | _3596;
    assign _3630 = _3597 ? _3629 : _1299;
    assign _3367 = _3354 + _3660;
    assign _3363 = _3354 == _3696;
    assign _3364 = ~ _3363;
    assign _3361 = f_changed[0:0];
    assign _3365 = _3361 & _3364;
    assign _3368 = _3365 ? _3367 : _3354;
    assign _3358 = f_changed[0:0];
    assign _3359 = ~ _3358;
    assign _3357 = f_chg_now[0:0];
    assign _3360 = _3357 & _3359;
    assign _3370 = _3360 ? _3660 : _3368;
    assign _3351 = _384 == _1504;
    assign _3356 = _3351 ? _1299 : _3354;
    assign _3349 = _384 == _1503;
    assign _3371 = _3349 ? _3370 : _3356;
    assign _49 = _3371;
    always @(posedge _377) begin
        if (_375)
            _3354 <= _1299;
        else
            _3354 <= _49;
    end
    assign _3572 = f_watch[0:0];
    assign _3571 = f_changed[0:0];
    assign _3573 = _3571 & _3572;
    assign _3575 = _3573 ? _3354 : _1299;
    assign _3389 = _3376 + _3660;
    assign _3385 = _3376 == _3696;
    assign _3386 = ~ _3385;
    assign _3383 = f_changed[1:1];
    assign _3387 = _3383 & _3386;
    assign _3390 = _3387 ? _3389 : _3376;
    assign _3380 = f_changed[1:1];
    assign _3381 = ~ _3380;
    assign _3379 = f_chg_now[1:1];
    assign _3382 = _3379 & _3381;
    assign _3392 = _3382 ? _3660 : _3390;
    assign _3373 = _384 == _1504;
    assign _3378 = _3373 ? _1299 : _3376;
    assign _3372 = _384 == _1503;
    assign _3393 = _3372 ? _3392 : _3378;
    assign _50 = _3393;
    always @(posedge _377) begin
        if (_375)
            _3376 <= _1299;
        else
            _3376 <= _50;
    end
    assign _3567 = f_watch[1:1];
    assign _3566 = f_changed[1:1];
    assign _3568 = _3566 & _3567;
    assign _3570 = _3568 ? _3376 : _1299;
    assign _3576 = _3570 < _3575;
    assign _3577 = _3576 ? _3575 : _3570;
    assign _3411 = _3398 + _3660;
    assign _3407 = _3398 == _3696;
    assign _3408 = ~ _3407;
    assign _3405 = f_changed[2:2];
    assign _3409 = _3405 & _3408;
    assign _3412 = _3409 ? _3411 : _3398;
    assign _3402 = f_changed[2:2];
    assign _3403 = ~ _3402;
    assign _3401 = f_chg_now[2:2];
    assign _3404 = _3401 & _3403;
    assign _3414 = _3404 ? _3660 : _3412;
    assign _3395 = _384 == _1504;
    assign _3400 = _3395 ? _1299 : _3398;
    assign _3394 = _384 == _1503;
    assign _3415 = _3394 ? _3414 : _3400;
    assign _51 = _3415;
    always @(posedge _377) begin
        if (_375)
            _3398 <= _1299;
        else
            _3398 <= _51;
    end
    assign _3560 = f_watch[2:2];
    assign _3559 = f_changed[2:2];
    assign _3561 = _3559 & _3560;
    assign _3563 = _3561 ? _3398 : _1299;
    assign _3433 = _3420 + _3660;
    assign _3429 = _3420 == _3696;
    assign _3430 = ~ _3429;
    assign _3427 = f_changed[3:3];
    assign _3431 = _3427 & _3430;
    assign _3434 = _3431 ? _3433 : _3420;
    assign _3424 = f_changed[3:3];
    assign _3425 = ~ _3424;
    assign _3423 = f_chg_now[3:3];
    assign _3426 = _3423 & _3425;
    assign _3436 = _3426 ? _3660 : _3434;
    assign _3417 = _384 == _1504;
    assign _3422 = _3417 ? _1299 : _3420;
    assign _3416 = _384 == _1503;
    assign _3437 = _3416 ? _3436 : _3422;
    assign _52 = _3437;
    always @(posedge _377) begin
        if (_375)
            _3420 <= _1299;
        else
            _3420 <= _52;
    end
    assign _3555 = f_watch[3:3];
    assign _3554 = f_changed[3:3];
    assign _3556 = _3554 & _3555;
    assign _3558 = _3556 ? _3420 : _1299;
    assign _3564 = _3558 < _3563;
    assign _3565 = _3564 ? _3563 : _3558;
    assign _3578 = _3565 < _3577;
    assign _3579 = _3578 ? _3577 : _3565;
    assign _3455 = _3442 + _3660;
    assign _3451 = _3442 == _3696;
    assign _3452 = ~ _3451;
    assign _3449 = f_changed[4:4];
    assign _3453 = _3449 & _3452;
    assign _3456 = _3453 ? _3455 : _3442;
    assign _3446 = f_changed[4:4];
    assign _3447 = ~ _3446;
    assign _3445 = f_chg_now[4:4];
    assign _3448 = _3445 & _3447;
    assign _3458 = _3448 ? _3660 : _3456;
    assign _3439 = _384 == _1504;
    assign _3444 = _3439 ? _1299 : _3442;
    assign _3438 = _384 == _1503;
    assign _3459 = _3438 ? _3458 : _3444;
    assign _53 = _3459;
    always @(posedge _377) begin
        if (_375)
            _3442 <= _1299;
        else
            _3442 <= _53;
    end
    assign _3546 = f_watch[4:4];
    assign _3545 = f_changed[4:4];
    assign _3547 = _3545 & _3546;
    assign _3549 = _3547 ? _3442 : _1299;
    assign _3477 = _3464 + _3660;
    assign _3473 = _3464 == _3696;
    assign _3474 = ~ _3473;
    assign _3471 = f_changed[5:5];
    assign _3475 = _3471 & _3474;
    assign _3478 = _3475 ? _3477 : _3464;
    assign _3468 = f_changed[5:5];
    assign _3469 = ~ _3468;
    assign _3467 = f_chg_now[5:5];
    assign _3470 = _3467 & _3469;
    assign _3480 = _3470 ? _3660 : _3478;
    assign _3461 = _384 == _1504;
    assign _3466 = _3461 ? _1299 : _3464;
    assign _3460 = _384 == _1503;
    assign _3481 = _3460 ? _3480 : _3466;
    assign _54 = _3481;
    always @(posedge _377) begin
        if (_375)
            _3464 <= _1299;
        else
            _3464 <= _54;
    end
    assign _3541 = f_watch[5:5];
    assign _3540 = f_changed[5:5];
    assign _3542 = _3540 & _3541;
    assign _3544 = _3542 ? _3464 : _1299;
    assign _3550 = _3544 < _3549;
    assign _3551 = _3550 ? _3549 : _3544;
    assign _3499 = _3486 + _3660;
    assign _3495 = _3486 == _3696;
    assign _3496 = ~ _3495;
    assign _3493 = f_changed[6:6];
    assign _3497 = _3493 & _3496;
    assign _3500 = _3497 ? _3499 : _3486;
    assign _3490 = f_changed[6:6];
    assign _3491 = ~ _3490;
    assign _3489 = f_chg_now[6:6];
    assign _3492 = _3489 & _3491;
    assign _3502 = _3492 ? _3660 : _3500;
    assign _3483 = _384 == _1504;
    assign _3488 = _3483 ? _1299 : _3486;
    assign _3482 = _384 == _1503;
    assign _3503 = _3482 ? _3502 : _3488;
    assign _55 = _3503;
    always @(posedge _377) begin
        if (_375)
            _3486 <= _1299;
        else
            _3486 <= _55;
    end
    assign _3534 = f_watch[6:6];
    assign _3533 = f_changed[6:6];
    assign _3535 = _3533 & _3534;
    assign _3537 = _3535 ? _3486 : _1299;
    assign _3521 = _3508 + _3660;
    assign _3517 = _3508 == _3696;
    assign _3518 = ~ _3517;
    assign _3515 = f_changed[7:7];
    assign _3519 = _3515 & _3518;
    assign _3522 = _3519 ? _3521 : _3508;
    assign _3512 = f_changed[7:7];
    assign _3513 = ~ _3512;
    assign _3511 = f_chg_now[7:7];
    assign _3514 = _3511 & _3513;
    assign _3524 = _3514 ? _3660 : _3522;
    assign _3505 = _384 == _1504;
    assign _3510 = _3505 ? _1299 : _3508;
    assign _3504 = _384 == _1503;
    assign _3525 = _3504 ? _3524 : _3510;
    assign _56 = _3525;
    always @(posedge _377) begin
        if (_375)
            _3508 <= _1299;
        else
            _3508 <= _56;
    end
    assign _3529 = f_watch[7:7];
    assign _3528 = f_changed[7:7];
    assign _3530 = _3528 & _3529;
    assign _3532 = _3530 ? _3508 : _1299;
    assign _3538 = _3532 < _3537;
    assign _3539 = _3538 ? _3537 : _3532;
    assign _3552 = _3539 < _3551;
    assign _3553 = _3552 ? _3551 : _3539;
    assign _3580 = _3553 < _3579;
    assign _3581 = _3580 ? _3579 : _3553;
    assign _3582 = f_unexp_now ? _3581 : _1299;
    assign _3631 = f_amb_now ? _3630 : _3582;
    assign _3526 = ts_reg[2:0];
    assign _3632 = _3526 < _3631;
    assign _3634 = _3632 ? ts_hi_m1 : _3633;
    assign _3636 = { _3634,
                     _3635 };
    assign _3637 = { _3636,
                     _1432,
                     _2866,
                     _407 };
    always @(posedge _377) begin
        if (_375)
            _3640 <= _3695;
        else
            _3640 <= _3637;
    end
    assign _57 = _3640;
    always @(posedge _377) begin
        if (_375)
            _3657 <= _3695;
        else
            if (_3656)
                _3657 <= _57;
    end
    assign _3650 = _3648 + _3660;
    assign _3651 = _3645 ? _3650 : _3648;
    assign _58 = _3651;
    always @(posedge _377) begin
        if (_375)
            _3648 <= _1299;
        else
            _3648 <= _58;
    end
    always @* begin
        case (_3648)
        0:
            _3700 <= _3657;
        1:
            _3700 <= _3663;
        2:
            _3700 <= _3669;
        3:
            _3700 <= _3675;
        4:
            _3700 <= _3681;
        5:
            _3700 <= _3687;
        6:
            _3700 <= _3693;
        default:
            _3700 <= _3699;
        endcase
    end
    assign _59 = _3700;
    assign _7807 = _59[7:0];
    assign _7806 = _1560[2:0];
    always @* begin
        case (_7806)
        0:
            _7813 <= _7807;
        1:
            _7813 <= _7808;
        2:
            _7813 <= _7809;
        3:
            _7813 <= _7810;
        4:
            _7813 <= _7811;
        default:
            _7813 <= _7812;
        endcase
    end
    assign _7815 = _111 ? _1512 : _7813;
    assign _7804 = _62[31:24];
    assign _7803 = _62[23:16];
    assign _7802 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3701 = ~ f_sweeping;
    assign _3702 = _1540 & _3701;
    assign _3704 = _3702 ? _61 : _1479;
    assign _62 = _3704;
    assign _7801 = _62[7:0];
    assign _7800 = _1560[1:0];
    always @* begin
        case (_7800)
        0:
            _7805 <= _7801;
        1:
            _7805 <= _7802;
        2:
            _7805 <= _7803;
        default:
            _7805 <= _7804;
        endcase
    end
    assign _7794 = 6'b000000;
    assign _7795 = { _7794,
                     _1944 };
    assign _7793 = { _1299,
                     _6122 };
    assign _7791 = _63[15:8];
    assign _63 = _3707;
    assign _7790 = _63[7:0];
    assign _64 = _775;
    assign _7788 = _65[23:20];
    assign _7789 = { _2453,
                     _7788 };
    assign _7786 = _65[19:12];
    assign _7784 = _65[11:8];
    assign _7785 = { _2453,
                     _7784 };
    assign _3708 = { _1985,
                     _2337 };
    assign _65 = _3708;
    assign _7782 = _65[7:0];
    assign _7781 = _72[39:32];
    assign _7780 = _72[31:24];
    assign _7779 = _72[23:16];
    assign _7778 = _72[15:8];
    assign _3744 = _3738 + _2669;
    assign _3740 = _3738 == _1510;
    assign _3741 = ~ _3740;
    assign _3732 = ~ g_rx_push_0;
    assign _3729 = _2313 == _1299;
    assign _3730 = ~ _3729;
    assign _3726 = _2018 | _815;
    assign _3723 = ~ _2276;
    assign _3724 = _3722 & _3723;
    assign _3725 = _3724 & _2022;
    assign _3727 = _3725 & _3726;
    assign _3731 = _3727 & _3730;
    assign _3733 = _3731 & _3732;
    assign _3719 = _3714 & _3718;
    assign _3734 = _3719 | _3733;
    assign _3735 = _3734 | _104;
    assign _3742 = _3735 & _3741;
    assign _3745 = _3742 ? _3744 : _3738;
    assign _3747 = _3711 ? _1512 : _3745;
    assign _66 = _3747;
    always @(posedge _377) begin
        if (_375)
            _3738 <= _1512;
        else
            _3738 <= _66;
    end
    assign _3786 = _3780 + _2669;
    assign _3782 = _3780 == _1510;
    assign _3783 = ~ _3782;
    assign _3774 = ~ g_rx_push;
    assign _3771 = _1919 == _1299;
    assign _3772 = ~ _3771;
    assign _3768 = _1621 | _829;
    assign _3765 = ~ _1882;
    assign _3766 = _3764 & _3765;
    assign _3767 = _3766 & _1625;
    assign _3769 = _3767 & _3768;
    assign _3773 = _3769 & _3772;
    assign _3775 = _3773 & _3774;
    assign _3718 = _3715 ? _3717 : _789;
    assign _3760 = _3757 & _3718;
    assign _3761 = _3759 | _3760;
    assign _3776 = _3761 | _3775;
    assign _3777 = _3776 | _103;
    assign _3784 = _3777 & _3783;
    assign _3787 = _3784 ? _3786 : _3780;
    assign _3789 = _3711 ? _1512 : _3787;
    assign _67 = _3789;
    always @(posedge _377) begin
        if (_375)
            _3780 <= _1512;
        else
            _3780 <= _67;
    end
    assign _3832 = _3826 + _2669;
    assign _3828 = _3826 == _1510;
    assign _3829 = ~ _3828;
    assign _3822 = _3819 & _789;
    assign _3823 = _3821 | _3822;
    assign _3830 = _3823 & _3829;
    assign _3833 = _3830 ? _3832 : _3826;
    assign _3835 = _3711 ? _1512 : _3833;
    assign _68 = _3835;
    always @(posedge _377) begin
        if (_375)
            _3826 <= _1512;
        else
            _3826 <= _68;
    end
    assign _3845 = _3839 + _2669;
    assign _3841 = _3839 == _1510;
    assign _3842 = ~ _3841;
    assign _3843 = _3836 & _3842;
    assign _3846 = _3843 ? _3845 : _3839;
    assign _3848 = _3711 ? _1512 : _3846;
    assign _69 = _3848;
    always @(posedge _377) begin
        if (_375)
            _3839 <= _1512;
        else
            _3839 <= _69;
    end
    assign _3877 = _3871 + _2669;
    assign _3873 = _3871 == _1510;
    assign _3874 = ~ _3873;
    assign _3875 = _3868 & _3874;
    assign _3878 = _3875 ? _3877 : _3871;
    assign _3862 = _1490[5:5];
    assign _3861 = _3859 == _2453;
    assign _3863 = _3861 ? _3862 : _1291;
    assign _3864 = _3857 ? _3863 : _1291;
    assign _70 = _3864;
    always @(posedge _377) begin
        if (_375)
            _3711 <= _1291;
        else
            _3711 <= _70;
    end
    assign _3880 = _3711 ? _1512 : _3878;
    assign _71 = _3880;
    always @(posedge _377) begin
        if (_375)
            _3871 <= _1512;
        else
            _3871 <= _71;
    end
    assign _3881 = { _3871,
                     _3839,
                     _3826,
                     _3780,
                     _3738 };
    assign _72 = _3881;
    assign _7777 = _72[7:0];
    assign _7776 = _1560[3:0];
    always @* begin
        case (_7776)
        0:
            _7797 <= _7777;
        1:
            _7797 <= _7778;
        2:
            _7797 <= _7779;
        3:
            _7797 <= _7780;
        4:
            _7797 <= _7781;
        5:
            _7797 <= _7782;
        6:
            _7797 <= _7785;
        7:
            _7797 <= _7786;
        8:
            _7797 <= _7789;
        9:
            _7797 <= _64;
        10:
            _7797 <= _7790;
        11:
            _7797 <= _7791;
        12:
            _7797 <= _7793;
        13:
            _7797 <= _7795;
        default:
            _7797 <= _1512;
        endcase
    end
    assign _7773 = { _2967,
                     _835 };
    assign _73 = _1602;
    assign _7771 = { gnd,
                     _73 };
    assign _7770 = { _1299,
                     _2897 };
    assign _7767 = _2885[4:0];
    assign _7765 = _2885[5:5];
    assign _7768 = { _7765,
                     _2812,
                     _7767 };
    assign _7764 = 8'b01000000;
    assign _7763 = 8'b00100000;
    assign _7762 = 8'b00100100;
    assign _7761 = 8'b00000010;
    assign _3937 = 1'b1;
    assign _3899 = f_act_en & _3898;
    assign _3933 = _3899 & _3932;
    assign _3938 = _3933 ? _3937 : _3936;
    assign _3940 = _3884 ? _1291 : _3938;
    assign _74 = _3940;
    always @(posedge _377) begin
        if (_375)
            _3936 <= _1291;
        else
            _3936 <= _74;
    end
    assign _75 = _3936;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7760 = { _77,
                     _76,
                     _75,
                     _2967 };
    assign _3949 = _1560[3:0];
    assign _3951 = _3949 == _2443;
    assign _3952 = _3951 ? _1490 : _2698;
    assign _3953 = _3948 ? _3952 : _2698;
    assign _78 = _3953;
    always @(posedge _377) begin
        if (_375)
            _2698 <= _1512;
        else
            _2698 <= _78;
    end
    assign _3954 = _1560[3:0];
    assign _3956 = _3954 == _2448;
    assign _3957 = _3956 ? _1490 : _2701;
    assign _3958 = _3948 ? _3957 : _2701;
    assign _79 = _3958;
    always @(posedge _377) begin
        if (_375)
            _2701 <= _1512;
        else
            _2701 <= _79;
    end
    assign _3959 = _1560[3:0];
    assign _3961 = _3959 == _2453;
    assign _3962 = _3961 ? _1490 : _2704;
    assign _3963 = _3948 ? _3962 : _2704;
    assign _80 = _3963;
    always @(posedge _377) begin
        if (_375)
            _2704 <= _1512;
        else
            _2704 <= _80;
    end
    assign _7758 = _1560[3:0];
    always @* begin
        case (_7758)
        0:
            _7774 <= _2704;
        1:
            _7774 <= _2701;
        2:
            _7774 <= _2698;
        3:
            _7774 <= _7760;
        4:
            _7774 <= _7761;
        5:
            _7774 <= _7762;
        6:
            _7774 <= _7763;
        7:
            _7774 <= _7764;
        8:
            _7774 <= _7425;
        9:
            _7774 <= _7433;
        10:
            _7774 <= _7441;
        11:
            _7774 <= _7449;
        12:
            _7774 <= _7768;
        13:
            _7774 <= _7770;
        14:
            _7774 <= _7771;
        default:
            _7774 <= _7773;
        endcase
    end
    assign _7756 = _83[15:8];
    assign _4015 = _4013 ? _3660 : _3986;
    assign _3985 = f_lane0_out ? _3678 : _3666;
    assign _3986 = _3979 ? _3985 : _3982;
    assign _4016 = _2216 ? _4015 : _3986;
    assign _4018 = _3965 ? _1299 : _4016;
    assign _4020 = _3722 ? _1299 : _4018;
    assign _81 = _4020;
    always @(posedge _377) begin
        if (_375)
            _3982 <= _1299;
        else
            _3982 <= _81;
    end
    assign _4079 = { _815,
                     _818,
                     _821,
                     _824,
                     gnd,
                     _3982 };
    assign _4072 = _4070 ? _3660 : _4043;
    assign _4042 = f_lane1_out ? _3678 : _3666;
    assign _4043 = _4036 ? _4042 : _4039;
    assign _4073 = _1822 ? _4072 : _4043;
    assign _4075 = _4022 ? _1299 : _4073;
    assign _4077 = _3764 ? _1299 : _4075;
    assign _82 = _4077;
    always @(posedge _377) begin
        if (_375)
            _4039 <= _1299;
        else
            _4039 <= _82;
    end
    assign _4078 = { _829,
                     _832,
                     _842,
                     _849,
                     gnd,
                     _4039 };
    assign _4080 = { _4078,
                     _4079 };
    assign _83 = _4080;
    assign _7755 = _83[7:0];
    assign _7754 = _4086[23:16];
    assign _7753 = _4086[15:8];
    assign _4085 = 24'b000000000000000000000000;
    assign _4097 = _86[31:8];
    assign _4093 = _1560[3:0];
    assign _4095 = _4093 == _2413;
    assign _4091 = _1474 == _1299;
    assign _4089 = _1466 & _1471;
    assign _4092 = _4089 & _4091;
    assign _4096 = _4092 & _4095;
    assign _4098 = _4096 ? _4097 : _4086;
    assign _4099 = _4088 ? _4098 : _4086;
    assign _4100 = _4083 ? _4099 : _4086;
    assign _84 = _4100;
    always @(posedge _377) begin
        if (_375)
            _4086 <= _4085;
        else
            _4086 <= _84;
    end
    assign _7752 = _4086[7:0];
    assign _4101 = 32'b00000000000000000000000000000001;
    assign _4102 = ts_reg + _4101;
    assign _85 = _4102;
    always @(posedge _377) begin
        if (_375)
            ts_reg <= _1479;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7751 = _86[7:0];
    assign _87 = _1432;
    assign _7750 = { _2812,
                     _87 };
    assign _4175 = _4171 ? _4163 : _4174;
    assign _4177 = _3884 ? _1299 : _4175;
    assign _88 = _4177;
    always @(posedge _377) begin
        if (_375)
            _4174 <= _1299;
        else
            _4174 <= _88;
    end
    assign _89 = _4174;
    assign _4170 = ~ _4169;
    assign _4160 = _4108 ? _3660 : _3666;
    assign _4157 = _4132 ? _3672 : _3678;
    assign _4161 = _4124 ? _4160 : _4157;
    assign _4153 = _4141 ? _3684 : _3690;
    assign _4154 = _4146 ? _4153 : _3696;
    assign _4162 = _4137 ? _4161 : _4154;
    assign _4145 = _4144 & _3715;
    assign _4138 = _1968 | _1538;
    assign _4139 = _4138 | _4116;
    assign _4140 = _4139 | _1592;
    assign _4141 = f_sweeping & _4140;
    assign _4146 = _4141 | _4145;
    assign _4147 = _4146 | _1608;
    assign _4133 = f_image_valid & _2589;
    assign _4134 = ~ _4133;
    assign _4135 = _2574 & _4134;
    assign _4130 = _4127[1:1];
    assign _4131 = _4130 & _2496;
    assign _4185 = _1560[5:5];
    assign _4187 = _4185 == _1291;
    assign _4189 = _4187 ? _1503 : _2812;
    assign _4182 = _1560[5:5];
    assign _4184 = _4182 == _3937;
    assign _4191 = _4184 ? _1504 : _4189;
    assign _4192 = _4180 ? _4191 : _2812;
    assign _90 = _4192;
    always @(posedge _377) begin
        if (_375)
            _4127 <= _2812;
        else
            _4127 <= _90;
    end
    assign _4128 = _4127[0:0];
    assign _4129 = _4128 & _2470;
    assign _4132 = _4129 | _4131;
    assign _4136 = _4132 | _4135;
    assign _91 = _1428;
    always @(posedge _377) begin
        if (_375)
            _1496 <= _1291;
        else
            _1496 <= _91;
    end
    assign _4121 = _1428 | _1496;
    assign _4120 = _1538 & _1540;
    assign _4122 = _4120 & _4121;
    assign _4118 = ~ _1540;
    assign _4115 = _1474 == _3666;
    assign _4110 = _1458 == _1299;
    assign _4111 = _4083 & _4110;
    assign _4112 = _4111 & _1466;
    assign _4113 = _4112 & _1471;
    assign _4116 = _4113 & _4115;
    assign _1562 = 2'b11;
    assign _1561 = _1560[1:0];
    assign _1563 = _1561 == _1562;
    assign _4195 = _1563 ? _3937 : _1291;
    assign _1476 = _1474 == _3666;
    assign _1477 = _1473 & _1476;
    assign _4196 = _1477 ? _4195 : _1291;
    assign _92 = _4196;
    always @(posedge _377) begin
        if (_375)
            _1538 <= _1291;
        else
            _1538 <= _92;
    end
    assign _4117 = _1538 | _4116;
    assign _4119 = _4117 & _4118;
    assign _4123 = _4119 | _4122;
    assign _4107 = ~ _1540;
    assign _4106 = _1968 | _4105;
    assign _4108 = _4106 & _4107;
    assign _4124 = _4108 | _4123;
    assign _4137 = _4124 | _4136;
    assign _4148 = _4137 | _4147;
    assign _4163 = _4148 ? _4162 : _1299;
    assign _4165 = _4163 == _1299;
    assign _4166 = ~ _4165;
    assign _4171 = _4166 & _4170;
    assign _4203 = _4171 ? _3937 : _4169;
    assign _4199 = _1490[3:3];
    assign _4198 = _3859 == _2453;
    assign _4200 = _4198 ? _4199 : _1291;
    assign _4201 = _3857 ? _4200 : _1291;
    assign _93 = _4201;
    always @(posedge _377) begin
        if (_375)
            _3884 <= _1291;
        else
            _3884 <= _93;
    end
    assign _4205 = _3884 ? _1291 : _4203;
    assign _94 = _4205;
    always @(posedge _377) begin
        if (_375)
            _4169 <= _1291;
        else
            _4169 <= _94;
    end
    assign _95 = _4169;
    assign _96 = f_tx_empty;
    assign _97 = _1433;
    always @(posedge _377) begin
        if (_375)
            _1436 <= _1512;
        else
            _1436 <= _97;
    end
    assign _1433 = { _1432,
                     f_winner };
    assign _3866 = _1433 == _1436;
    assign _3867 = ~ _3866;
    assign _4206 = ~ _1428;
    assign _4207 = _1425 & _4206;
    assign _98 = _4207;
    always @(posedge _377) begin
        if (_375)
            _1428 <= _1291;
        else
            _1428 <= _98;
    end
    assign _1424 = _1423[2:2];
    assign _1425 = _1420 & _1424;
    assign _3865 = _1425 & _1428;
    assign _3868 = _3865 & _3867;
    assign _4209 = _3868 ? _3937 : _2875;
    assign _4211 = _2590 ? _1291 : _4209;
    assign _99 = _4211;
    always @(posedge _377) begin
        if (_375)
            _2875 <= _1291;
        else
            _2875 <= _99;
    end
    assign _100 = _2875;
    assign _3836 = _244 & _3159;
    assign _4216 = _3836 ? _3937 : _4214;
    assign _4218 = _2590 ? _1291 : _4216;
    assign _101 = _4218;
    always @(posedge _377) begin
        if (_375)
            _4214 <= _1291;
        else
            _4214 <= _101;
    end
    assign _102 = _4214;
    assign _4219 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4219;
    assign _103 = f_pkt_drop1;
    assign _4221 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4221;
    assign _104 = f_pkt_drop0;
    assign _4228 = _104 | _103;
    assign _4226 = _287 & _3717;
    assign _3820 = ~ _3819;
    assign _3813 = f_eng_wait & f_eng_push;
    assign _3821 = _3813 & _3820;
    assign _3758 = ~ _3757;
    assign _3754 = _3750 & _3753;
    assign _3759 = _3754 & _3758;
    assign _4223 = _3759 | _3821;
    assign _105 = _4223;
    assign _4224 = f_rx_push & _789;
    assign _4225 = _4224 | _105;
    assign _4227 = _4225 | _4226;
    assign _4229 = _4227 | _4228;
    assign _4231 = _4229 ? _3937 : _2872;
    assign _4233 = _2590 ? _1291 : _4231;
    assign _106 = _4233;
    always @(posedge _377) begin
        if (_375)
            _2872 <= _1291;
        else
            _2872 <= _106;
    end
    assign _107 = _2872;
    assign _7748 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4235 = _3859 == _2433;
    assign _4236 = _4235 ? _1490 : _2695;
    assign _4237 = _3857 ? _4236 : _2695;
    assign _108 = _4237;
    always @(posedge _377) begin
        if (_375)
            _2695 <= _1512;
        else
            _2695 <= _108;
    end
    assign _7747 = { _2812,
                     _2586 };
    assign _7745 = { _2812,
                     _2581 };
    assign _109 = f_in_fetch;
    assign _110 = _3717;
    assign _111 = _2904;
    assign _7742 = ~ _111;
    assign _112 = _2959;
    assign _7741 = ~ _112;
    assign _2836 = _519[60:60];
    assign _2837 = f_in_eval & _2836;
    assign _113 = _2837;
    assign _4247 = _2621[61:61];
    assign _4246 = _519[61:61];
    assign _4248 = _1955 ? _4247 : _4246;
    assign _4249 = f_entry_now & _4248;
    assign _4251 = _4249 ? _3937 : _2910;
    assign _4240 = _1490[2:2];
    assign _4239 = _3859 == _2453;
    assign _4241 = _4239 ? _4240 : _1291;
    assign _4242 = _3857 ? _4241 : _1291;
    assign _114 = _4242;
    always @(posedge _377) begin
        if (_375)
            _4245 <= _1291;
        else
            _4245 <= _114;
    end
    assign _4253 = _4245 ? _1291 : _4251;
    assign _4255 = _2590 ? _1291 : _4253;
    assign _115 = _4255;
    always @(posedge _377) begin
        if (_375)
            _2910 <= _1291;
        else
            _2910 <= _115;
    end
    assign _4272 = _117 + _2448;
    assign _4270 = _117 - _2448;
    assign _4273 = _3161 ? _4272 : _4270;
    assign _3644 = ~ _2904;
    assign _4261 = _1560[2:0];
    assign _4263 = _4261 == _3684;
    assign _4259 = _1474 == _3672;
    assign _4260 = _4257 & _4259;
    assign _4264 = _4260 & _4263;
    assign _4267 = _4264 ? _3937 : _1291;
    assign _116 = _4267;
    always @(posedge _377) begin
        if (_375)
            _3643 <= _1291;
        else
            _3643 <= _116;
    end
    assign _3645 = _3643 & _3644;
    assign _3159 = _117 == _2413;
    assign _3160 = ~ _3159;
    assign _3161 = _244 & _3160;
    assign _4268 = _3161 ^ _3645;
    assign _4274 = _4268 ? _4273 : _117;
    always @(posedge _377) begin
        if (_375)
            _4277 <= _2453;
        else
            _4277 <= _4274;
    end
    assign _117 = _4277;
    assign _2904 = _117 == _2453;
    assign _2905 = ~ _2904;
    assign _4281 = _1490[4:0];
    assign _4278 = _1560[3:0];
    assign _4280 = _4278 == _2388;
    assign _4282 = _4280 ? _4281 : _2897;
    assign _4283 = _3948 ? _4282 : _2897;
    assign _118 = _4283;
    always @(posedge _377) begin
        if (_375)
            _2897 <= _2967;
        else
            _2897 <= _118;
    end
    assign _2898 = { gnd,
                     _2897 };
    assign _2899 = _2898 < _288;
    assign _2900 = ~ _2899;
    assign _2894 = _2885[5:5];
    assign _2901 = _2894 & _2900;
    assign _4288 = _1490[4:0];
    assign _4287 = _1490[7:7];
    assign _4289 = { _4287,
                     _4288 };
    assign _4284 = _1560[3:0];
    assign _4286 = _4284 == _2393;
    assign _4290 = _4286 ? _4289 : _2885;
    assign _4291 = _3948 ? _4290 : _2885;
    assign _119 = _4291;
    always @(posedge _377) begin
        if (_375)
            _2885 <= _7794;
        else
            _2885 <= _119;
    end
    assign _2886 = _2885[4:0];
    assign _2888 = _2886 == _2967;
    assign _2890 = _2888 ? _2973 : _2886;
    assign _2891 = { gnd,
                     _2890 };
    assign _2892 = f_rx_rc < _2891;
    assign _2893 = ~ _2892;
    assign _2902 = _2893 | _2901;
    assign _2906 = _2902 | _2905;
    assign _2907 = _2906 | _2841;
    assign _2911 = _2907 | _2910;
    assign _120 = _2911;
    assign _4296 = f_policy == _1562;
    assign _4298 = _4296 ? _3937 : _2841;
    assign _4294 = f_policy == _2812;
    assign _4300 = _4294 ? _3937 : _4298;
    assign _4301 = f_viol_now ? _4300 : _2841;
    assign _4302 = _1420 ? _2841 : _4301;
    assign _4292 = _384 == _1504;
    assign _4303 = _4292 ? _4302 : _2841;
    assign _4305 = _2590 ? _1291 : _4303;
    assign _121 = _4305;
    always @(posedge _377) begin
        if (_375)
            _2841 <= _1291;
        else
            _2841 <= _121;
    end
    assign _122 = _2841;
    assign _7674 = f_entry_now ? _1504 : _384;
    assign _7670 = _7348 ? _1503 : _384;
    assign _7661 = f_policy == _1562;
    assign _7663 = _7661 ? _2812 : _384;
    assign _7660 = f_policy == _1504;
    assign _7665 = _7660 ? _1503 : _7663;
    assign _7659 = f_policy == _2812;
    assign _7667 = _7659 ? _2812 : _7665;
    assign _7668 = f_viol_now ? _7667 : _384;
    assign _1415 = f_chgmask3 & f_multi_eff;
    assign _1417 = _1415 == _1512;
    assign _1408 = _1363 == _1288;
    assign _1403 = 16'b0000000000000000;
    assign _1404 = _1363 == _1403;
    assign _1405 = _1404 & _1385;
    assign _1402 = _1339 == _1359;
    assign _1406 = _1402 | _1405;
    assign _1409 = _1338 ? _1408 : _1406;
    assign _1399 = _884[3:0];
    assign _1401 = _1399 == _2453;
    assign _1410 = _1401 | _1409;
    assign _1397 = _1363 == _1288;
    assign _1393 = _1363 == _1403;
    assign _1394 = _1393 & _1385;
    assign _1391 = _1339 == _1359;
    assign _1395 = _1391 | _1394;
    assign _1398 = _1338 ? _1397 : _1395;
    assign _1389 = _1350 == _1288;
    assign _1384 = { _1306,
                     f_adjage3 };
    assign _1385 = _1336 < _1384;
    assign _1382 = _1350 == _1403;
    assign _1386 = _1382 & _1385;
    assign _1380 = _1339 == _1347;
    assign _1387 = _1380 | _1386;
    assign _1390 = _1338 ? _1389 : _1387;
    assign _1379 = _926[104:103];
    always @* begin
        case (_1379)
        0:
            _1411 <= vdd;
        1:
            _1411 <= _1390;
        2:
            _1411 <= _1398;
        default:
            _1411 <= _1410;
        endcase
    end
    assign _1378 = ~ _857;
    assign _1412 = _1378 | _1411;
    assign _1363 = _926[57:42];
    assign _1365 = _1363 == _1288;
    assign _1358 = 17'b00000000000000000;
    assign _1354 = _1236[57:42];
    assign _1355 = { gnd,
                     _1354 };
    assign _1356 = _1355 + _1343;
    always @(posedge _377) begin
        if (_375)
            _1359 <= _1358;
        else
            _1359 <= _1356;
    end
    assign _1360 = _1359 < _1339;
    assign _1361 = ~ _1360;
    assign _1350 = _926[41:26];
    assign _1352 = _1350 == _1403;
    assign _1342 = 14'b00000000000000;
    assign _1343 = { _1342,
                     _1275 };
    assign _1340 = _1236[41:26];
    assign _1341 = { gnd,
                     _1340 };
    assign _1344 = _1341 + _1343;
    always @(posedge _377) begin
        if (_375)
            _1347 <= _1358;
        else
            _1347 <= _1344;
    end
    assign _1339 = { gnd,
                     _1336 };
    assign _1348 = _1339 < _1347;
    assign _1349 = ~ _1348;
    assign _1353 = _1349 | _1352;
    assign _1362 = _1353 & _1361;
    assign _1281 = _926[25:24];
    always @* begin
        case (_1281)
        0:
            _1336 <= f_clk0;
        1:
            _1336 <= _443;
        2:
            _1336 <= _446;
        default:
            _1336 <= _446;
        endcase
    end
    assign _1338 = _1336 == _1288;
    assign _1366 = _1338 ? _1365 : _1362;
    assign _1330 = f_changed_all & f_chgmask3;
    assign _1332 = _1330 == _1512;
    assign _1333 = ~ _1332;
    assign _1329 = f_chgmask3 == _1512;
    assign _1334 = _1329 | _1333;
    assign _1323 = _926[7:0];
    assign _1321 = _926[15:8];
    assign _1322 = _407 ^ _1321;
    assign _1324 = _1322 & _1323;
    assign _1326 = _1324 == _1512;
    assign _1327 = f_valid3 & _1326;
    assign _1335 = _1327 & _1334;
    assign _1367 = _1335 & _1366;
    assign _1377 = _1367 & _1376;
    assign _1413 = _1377 & _1412;
    assign _1414 = f_in_eval & _1413;
    assign _1418 = _1414 & _1417;
    assign f_fire3 = _1418 & _941;
    assign _906 = f_chgmask0 & f_multi_eff;
    assign _908 = _906 == _1512;
    assign _894 = _758 == _1288;
    assign _890 = _758 == _1403;
    assign _891 = _890 & _868;
    assign _888 = _451 == _754;
    assign _892 = _888 | _891;
    assign _895 = _449 ? _894 : _892;
    assign _885 = _884[3:0];
    assign _887 = _885 == _2453;
    assign _896 = _887 | _895;
    assign _880 = _758 == _1288;
    assign _876 = _758 == _1403;
    assign _877 = _876 & _868;
    assign _874 = _451 == _754;
    assign _878 = _874 | _877;
    assign _881 = _449 ? _880 : _878;
    assign _872 = _745 == _1288;
    assign _867 = { _1306,
                    f_adjage0 };
    assign _868 = _447 < _867;
    assign _862 = _745 == _1403;
    assign _869 = _862 & _868;
    assign _860 = _451 == _742;
    assign _870 = _860 | _869;
    assign _873 = _449 ? _872 : _870;
    assign _859 = _400[104:103];
    always @* begin
        case (_859)
        0:
            _897 <= vdd;
        1:
            _897 <= _873;
        2:
            _897 <= _881;
        default:
            _897 <= _896;
        endcase
    end
    assign _858 = ~ _857;
    assign _898 = _858 | _897;
    assign _758 = _400[57:42];
    assign _760 = _758 == _1288;
    assign _749 = _497[57:42];
    assign _750 = { gnd,
                    _749 };
    assign _751 = _750 + _738;
    always @(posedge _377) begin
        if (_375)
            _754 <= _1358;
        else
            _754 <= _751;
    end
    assign _755 = _754 < _451;
    assign _756 = ~ _755;
    assign _745 = _400[41:26];
    assign _747 = _745 == _1403;
    assign _738 = { _1342,
                    _737 };
    assign _498 = _497[41:26];
    assign _499 = { gnd,
                    _498 };
    assign _739 = _499 + _738;
    always @(posedge _377) begin
        if (_375)
            _742 <= _1358;
        else
            _742 <= _739;
    end
    assign _451 = { gnd,
                    _447 };
    assign _743 = _451 < _742;
    assign _744 = ~ _743;
    assign _748 = _744 | _747;
    assign _757 = _748 & _756;
    assign _437 = _400[25:24];
    always @* begin
        case (_437)
        0:
            _447 <= f_clk0;
        1:
            _447 <= _443;
        2:
            _447 <= _446;
        default:
            _447 <= _446;
        endcase
    end
    assign _449 = _447 == _1288;
    assign _761 = _449 ? _760 : _757;
    assign _431 = f_changed_all & f_chgmask0;
    assign _433 = _431 == _1512;
    assign _434 = ~ _433;
    assign _417 = f_chgmask0 == _1512;
    assign _435 = _417 | _434;
    assign _410 = _400[7:0];
    assign _408 = _400[15:8];
    assign _409 = _407 ^ _408;
    assign _411 = _409 & _410;
    assign _413 = _411 == _1512;
    assign _7404 = _456 == _3678;
    assign _7405 = _7404 ? _350 : _389;
    assign _7396 = _456 + _3660;
    assign _7398 = _1955 ? _1299 : _7396;
    assign _7392 = _7348 ? _1299 : _456;
    assign _7387 = f_policy == _1504;
    assign _7389 = _7387 ? _1299 : _456;
    assign _2859 = f_changed_all & f_watch;
    assign _2861 = _2859 == _1512;
    assign _2862 = ~ _2861;
    assign _2857 = ~ _1420;
    assign _2858 = f_in_eval & _2857;
    assign f_unexp_now = _2858 & _2862;
    assign _4309 = ~ f_amb_now;
    assign _4310 = _2856 & _4309;
    assign _4312 = _4310 ? _3937 : _4308;
    assign _4313 = _1420 ? _4308 : _4312;
    assign _4308 = f_act_en ? _1291 : _2854;
    assign _4306 = _384 == _1504;
    assign _4314 = _4306 ? _4313 : _4308;
    assign _123 = _4314;
    always @(posedge _377) begin
        if (_375)
            _2854 <= _1291;
        else
            _2854 <= _123;
    end
    assign _2855 = ~ _2854;
    assign _7381 = { _1306,
                     _5332 };
    assign _7377 = 16'b0000000000000001;
    assign _7378 = f_clk0 + _7377;
    assign _7374 = f_clk0 == _1288;
    assign _7375 = ~ _7374;
    assign _7376 = f_tick & _7375;
    assign _7379 = _7376 ? _7378 : f_clk0;
    assign _7371 = f_a_rst[0:0];
    assign _2602 = _2599 == _3672;
    assign _2603 = _2602 & _466;
    assign _2600 = _2599[2:2];
    assign _2604 = _2600 | _2603;
    assign _1954 = _1953 == _1432;
    assign _4363 = _4362 ? _4358 : _1953;
    assign _124 = _4363;
    always @(posedge _377) begin
        if (_375)
            _1953 <= _7794;
        else
            _1953 <= _124;
    end
    assign _4355 = _4337 ? _4316 : _4320;
    assign _4354 = _4340 ? _4325 : _4330;
    assign _4356 = _4351 ? _4355 : _4354;
    assign _4352 = _4340 | _4342;
    assign _4351 = _4337 | _4338;
    assign _4353 = _4351 | _4352;
    assign _4357 = _4353 ? _4356 : _4330;
    assign _4348 = _4319 ? _4316 : _4320;
    assign _4347 = _4328 ? _4325 : _4330;
    assign _4349 = _4344 ? _4348 : _4347;
    assign _4345 = _4328 | _4333;
    assign _4344 = _4319 | _4323;
    assign _4346 = _4344 | _4345;
    assign _4350 = _4346 ? _4349 : _4330;
    assign _1371 = _926[62:62];
    assign _1370 = _1368 == _2453;
    assign _1372 = _1370 & _1371;
    assign _1373 = _1372 & f_tx_last;
    assign _1374 = ~ _1373;
    assign _1368 = _926[61:58];
    always @* begin
        case (_1368)
        0:
            _1375 <= _1374;
        1:
            _1375 <= _777;
        2:
            _1375 <= _781;
        3:
            _1375 <= _785;
        4:
            _1375 <= f_tx_empty;
        5:
            _1375 <= _789;
        6:
            _1375 <= f_flag6;
        7:
            _1375 <= _810;
        8:
            _1375 <= _815;
        9:
            _1375 <= _818;
        10:
            _1375 <= _821;
        11:
            _1375 <= _824;
        12:
            _1375 <= _829;
        13:
            _1375 <= _832;
        14:
            _1375 <= _846;
        default:
            _1375 <= _849;
        endcase
    end
    assign _1376 = _1375 ^ _1371;
    assign _4342 = _4333 & _1376;
    assign _4340 = _4328 & _1182;
    assign _4338 = _4323 & _1039;
    assign _766 = _400[62:62];
    assign _765 = _763 == _2453;
    assign _767 = _765 & _766;
    assign _771 = _767 & f_tx_last;
    assign _772 = ~ _771;
    assign _763 = _400[61:58];
    always @* begin
        case (_763)
        0:
            _850 <= _772;
        1:
            _850 <= _777;
        2:
            _850 <= _781;
        3:
            _850 <= _785;
        4:
            _850 <= f_tx_empty;
        5:
            _850 <= _789;
        6:
            _850 <= f_flag6;
        7:
            _850 <= _810;
        8:
            _850 <= _815;
        9:
            _850 <= _818;
        10:
            _850 <= _821;
        11:
            _850 <= _824;
        12:
            _850 <= _829;
        13:
            _850 <= _832;
        14:
            _850 <= _846;
        default:
            _850 <= _849;
        endcase
    end
    assign _851 = _850 ^ _766;
    assign _4337 = _4319 & _851;
    assign _4339 = _4337 | _4338;
    assign _4341 = _4339 | _4340;
    assign _4343 = _4341 | _4342;
    assign _4358 = _4343 ? _4357 : _4350;
    assign _4359 = _4358 == _1953;
    assign _4360 = ~ _4359;
    assign _4336 = ~ _1949;
    assign _4361 = _4336 | _4360;
    assign _4331 = _4330 == _1432;
    assign _4332 = ~ _4331;
    assign _4333 = f_valid3 & _4332;
    assign _4326 = _4325 == _1432;
    assign _4327 = ~ _4326;
    assign _4328 = f_valid2 & _4327;
    assign _4321 = _4320 == _1432;
    assign _4322 = ~ _4321;
    assign _4323 = f_valid1 & _4322;
    assign _4330 = _926[110:105];
    assign _4325 = _920[110:105];
    assign _4320 = _914[110:105];
    assign _1224 = f_chgmask2 & f_multi_eff;
    assign _1226 = _1224 == _1512;
    assign _1217 = _1169 == _1288;
    assign _1213 = _1169 == _1403;
    assign _1214 = _1213 & _1194;
    assign _1211 = _1105 == _1165;
    assign _1215 = _1211 | _1214;
    assign _1218 = _1104 ? _1217 : _1215;
    assign _1208 = _884[3:0];
    assign _1210 = _1208 == _2453;
    assign _1219 = _1210 | _1218;
    assign _1206 = _1169 == _1288;
    assign _1202 = _1169 == _1403;
    assign _1203 = _1202 & _1194;
    assign _1200 = _1105 == _1165;
    assign _1204 = _1200 | _1203;
    assign _1207 = _1104 ? _1206 : _1204;
    assign _1198 = _1156 == _1288;
    assign _1193 = { _1306,
                     f_adjage2 };
    assign _1194 = _1102 < _1193;
    assign _1188 = _1156 == _1403;
    assign _1195 = _1188 & _1194;
    assign _1186 = _1105 == _1153;
    assign _1196 = _1186 | _1195;
    assign _1199 = _1104 ? _1198 : _1196;
    assign _1185 = _920[104:103];
    always @* begin
        case (_1185)
        0:
            _1220 <= vdd;
        1:
            _1220 <= _1199;
        2:
            _1220 <= _1207;
        default:
            _1220 <= _1219;
        endcase
    end
    assign _1184 = ~ _857;
    assign _1221 = _1184 | _1220;
    assign _1177 = _920[62:62];
    assign _1176 = _1174 == _2453;
    assign _1178 = _1176 & _1177;
    assign _1179 = _1178 & f_tx_last;
    assign _1180 = ~ _1179;
    assign _1174 = _920[61:58];
    always @* begin
        case (_1174)
        0:
            _1181 <= _1180;
        1:
            _1181 <= _777;
        2:
            _1181 <= _781;
        3:
            _1181 <= _785;
        4:
            _1181 <= f_tx_empty;
        5:
            _1181 <= _789;
        6:
            _1181 <= f_flag6;
        7:
            _1181 <= _810;
        8:
            _1181 <= _815;
        9:
            _1181 <= _818;
        10:
            _1181 <= _821;
        11:
            _1181 <= _824;
        12:
            _1181 <= _829;
        13:
            _1181 <= _832;
        14:
            _1181 <= _846;
        default:
            _1181 <= _849;
        endcase
    end
    assign _1182 = _1181 ^ _1177;
    assign _1169 = _920[57:42];
    assign _1171 = _1169 == _1288;
    assign _1160 = _1106[57:42];
    assign _1161 = { gnd,
                     _1160 };
    assign _1162 = _1161 + _1149;
    always @(posedge _377) begin
        if (_375)
            _1165 <= _1358;
        else
            _1165 <= _1162;
    end
    assign _1166 = _1165 < _1105;
    assign _1167 = ~ _1166;
    assign _1156 = _920[41:26];
    assign _1158 = _1156 == _1403;
    assign _1149 = { _1342,
                     _1148 };
    assign _1107 = _1106[41:26];
    assign _1108 = { gnd,
                     _1107 };
    assign _1150 = _1108 + _1149;
    always @(posedge _377) begin
        if (_375)
            _1153 <= _1358;
        else
            _1153 <= _1150;
    end
    assign _1105 = { gnd,
                     _1102 };
    assign _1154 = _1105 < _1153;
    assign _1155 = ~ _1154;
    assign _1159 = _1155 | _1158;
    assign _1168 = _1159 & _1167;
    assign _1101 = _920[25:24];
    always @* begin
        case (_1101)
        0:
            _1102 <= f_clk0;
        1:
            _1102 <= _443;
        2:
            _1102 <= _446;
        default:
            _1102 <= _446;
        endcase
    end
    assign _1104 = _1102 == _1288;
    assign _1172 = _1104 ? _1171 : _1168;
    assign _1095 = f_changed_all & f_chgmask2;
    assign _1097 = _1095 == _1512;
    assign _1098 = ~ _1097;
    assign _1094 = f_chgmask2 == _1512;
    assign _1099 = _1094 | _1098;
    assign _1088 = _920[7:0];
    assign _1086 = _920[15:8];
    assign _1087 = _407 ^ _1086;
    assign _1089 = _1087 & _1088;
    assign _1091 = _1089 == _1512;
    assign _1092 = f_valid2 & _1091;
    assign _1100 = _1092 & _1099;
    assign _1173 = _1100 & _1172;
    assign _1183 = _1173 & _1182;
    assign _1222 = _1183 & _1221;
    assign _1223 = f_in_eval & _1222;
    assign _1227 = _1223 & _1226;
    assign f_fire2 = _1227 & _941;
    assign _1231 = f_fire2 ? _1504 : _1562;
    assign _940 = f_policy == _1503;
    assign f_valid3 = _926[111:111];
    assign _930 = f_valid3 ? f_chgmask3 : _1512;
    assign f_valid2 = _920[111:111];
    assign _924 = f_valid2 ? f_chgmask2 : _1512;
    assign _918 = f_valid1 ? f_chgmask1 : _1512;
    assign _912 = f_valid0 ? f_chgmask0 : _1512;
    assign _913 = f_watch | _912;
    assign _919 = _913 | _918;
    assign _925 = _919 | _924;
    assign f_relevant = _925 | _930;
    assign _932 = f_multi_eff & f_relevant;
    assign _934 = _932 == _1512;
    assign _935 = ~ _934;
    assign f_amb_now = f_in_eval & _935;
    assign _937 = ~ f_amb_now;
    assign _941 = _937 | _940;
    assign _904 = f_changed & f_chg_now;
    assign _4368 = f_changed & f_chg_now;
    assign _4369 = _903 | _4368;
    assign _4365 = _384 == _1504;
    assign _4367 = _4365 ? _1512 : _903;
    assign _4364 = _384 == _1503;
    assign _4370 = _4364 ? _4369 : _4367;
    assign _4372 = _2590 ? _1512 : _4370;
    assign _125 = _4372;
    always @(posedge _377) begin
        if (_375)
            _903 <= _1512;
        else
            _903 <= _125;
    end
    assign f_multi_eff = _903 | _904;
    assign _1081 = f_chgmask1 & f_multi_eff;
    assign _1083 = _1081 == _1512;
    assign _1074 = _1026 == _1288;
    assign _1070 = _1026 == _1403;
    assign _1071 = _1070 & _1051;
    assign _1068 = _962 == _1022;
    assign _1072 = _1068 | _1071;
    assign _1075 = _961 ? _1074 : _1072;
    assign _883 = 16'b1010110011100001;
    assign _4377 = _884[10:10];
    assign _4376 = _884[12:12];
    assign _4378 = _4376 ^ _4377;
    assign _4375 = _884[13:13];
    assign _4379 = _4375 ^ _4378;
    assign _4374 = _884[15:15];
    assign _4380 = _4374 ^ _4379;
    assign _4373 = _884[14:0];
    assign _4381 = { _4373,
                     _4380 };
    assign _126 = _4381;
    always @(posedge _377) begin
        if (_375)
            _884 <= _883;
        else
            _884 <= _126;
    end
    assign _1065 = _884[3:0];
    assign _1067 = _1065 == _2453;
    assign _1076 = _1067 | _1075;
    assign _1063 = _1026 == _1288;
    assign _1059 = _1026 == _1403;
    assign _1060 = _1059 & _1051;
    assign _1057 = _962 == _1022;
    assign _1061 = _1057 | _1060;
    assign _1064 = _961 ? _1063 : _1061;
    assign _1055 = _1013 == _1288;
    assign _1050 = { _1306,
                     f_adjage1 };
    assign _1051 = _959 < _1050;
    assign _1045 = _1013 == _1403;
    assign _1052 = _1045 & _1051;
    assign _1043 = _962 == _1010;
    assign _1053 = _1043 | _1052;
    assign _1056 = _961 ? _1055 : _1053;
    assign _1042 = _914[104:103];
    always @* begin
        case (_1042)
        0:
            _1077 <= vdd;
        1:
            _1077 <= _1056;
        2:
            _1077 <= _1064;
        default:
            _1077 <= _1076;
        endcase
    end
    assign _4382 = _1423[1:0];
    assign _4383 = _2590 ? _4382 : _855;
    assign _127 = _4383;
    always @(posedge _377) begin
        if (_375)
            _855 <= _2812;
        else
            _855 <= _127;
    end
    assign _857 = _855 == _1504;
    assign _1041 = ~ _857;
    assign _1078 = _1041 | _1077;
    assign _4387 = _4070 ? _3937 : _4385;
    assign _4385 = _4036 ? _3937 : _849;
    assign _4388 = _1822 ? _4387 : _4385;
    assign _4390 = _4022 ? _1291 : _4388;
    assign _4392 = _3764 ? _1291 : _4390;
    assign _128 = _4392;
    always @(posedge _377) begin
        if (_375)
            _849 <= _1291;
        else
            _849 <= _128;
    end
    assign _4896 = _4411[7:0];
    assign _4897 = _4896 == _4695;
    assign _4862 = _4411[7:0];
    assign _4863 = _4862 + _4695;
    assign _4864 = { _1512,
                     _4863 };
    assign _4858 = 16'b1010000000000001;
    assign _4856 = _4850[15:1];
    assign _4857 = { _1291,
                     _4856 };
    assign _4859 = _4857 ^ _4858;
    assign _4853 = _4850[15:1];
    assign _4854 = { _1291,
                     _4853 };
    assign _4846 = _4840[15:1];
    assign _4847 = { _1291,
                     _4846 };
    assign _4849 = _4847 ^ _4858;
    assign _4843 = _4840[15:1];
    assign _4844 = { _1291,
                     _4843 };
    assign _4836 = _4830[15:1];
    assign _4837 = { _1291,
                     _4836 };
    assign _4839 = _4837 ^ _4858;
    assign _4833 = _4830[15:1];
    assign _4834 = { _1291,
                     _4833 };
    assign _4826 = _4820[15:1];
    assign _4827 = { _1291,
                     _4826 };
    assign _4829 = _4827 ^ _4858;
    assign _4823 = _4820[15:1];
    assign _4824 = { _1291,
                     _4823 };
    assign _4816 = _4810[15:1];
    assign _4817 = { _1291,
                     _4816 };
    assign _4819 = _4817 ^ _4858;
    assign _4813 = _4810[15:1];
    assign _4814 = { _1291,
                     _4813 };
    assign _4806 = _4800[15:1];
    assign _4807 = { _1291,
                     _4806 };
    assign _4809 = _4807 ^ _4858;
    assign _4803 = _4800[15:1];
    assign _4804 = { _1291,
                     _4803 };
    assign _4796 = _4790[15:1];
    assign _4797 = { _1291,
                     _4796 };
    assign _4799 = _4797 ^ _4858;
    assign _4793 = _4790[15:1];
    assign _4794 = { _1291,
                     _4793 };
    assign _4786 = _4780[15:1];
    assign _4787 = { _1291,
                     _4786 };
    assign _4789 = _4787 ^ _4858;
    assign _4783 = _4780[15:1];
    assign _4784 = { _1291,
                     _4783 };
    assign _4779 = { _1512,
                     _4695 };
    assign _4780 = _4411 ^ _4779;
    assign _4781 = _4780[0:0];
    assign _4790 = _4781 ? _4789 : _4784;
    assign _4791 = _4790[0:0];
    assign _4800 = _4791 ? _4799 : _4794;
    assign _4801 = _4800[0:0];
    assign _4810 = _4801 ? _4809 : _4804;
    assign _4811 = _4810[0:0];
    assign _4820 = _4811 ? _4819 : _4814;
    assign _4821 = _4820[0:0];
    assign _4830 = _4821 ? _4829 : _4824;
    assign _4831 = _4830[0:0];
    assign _4840 = _4831 ? _4839 : _4834;
    assign _4841 = _4840[0:0];
    assign _4850 = _4841 ? _4849 : _4844;
    assign _4851 = _4850[0:0];
    assign _4860 = _4851 ? _4859 : _4854;
    assign _4774 = 8'b00000111;
    assign _4771 = _4766[6:0];
    assign _4773 = { _4771,
                     _1291 };
    assign _4775 = _4773 ^ _4774;
    assign _4768 = _4766[6:0];
    assign _4770 = { _4768,
                     _1291 };
    assign _4761 = _4756[6:0];
    assign _4763 = { _4761,
                     _1291 };
    assign _4765 = _4763 ^ _4774;
    assign _4758 = _4756[6:0];
    assign _4760 = { _4758,
                     _1291 };
    assign _4751 = _4746[6:0];
    assign _4753 = { _4751,
                     _1291 };
    assign _4755 = _4753 ^ _4774;
    assign _4748 = _4746[6:0];
    assign _4750 = { _4748,
                     _1291 };
    assign _4741 = _4736[6:0];
    assign _4743 = { _4741,
                     _1291 };
    assign _4745 = _4743 ^ _4774;
    assign _4738 = _4736[6:0];
    assign _4740 = { _4738,
                     _1291 };
    assign _4731 = _4726[6:0];
    assign _4733 = { _4731,
                     _1291 };
    assign _4735 = _4733 ^ _4774;
    assign _4728 = _4726[6:0];
    assign _4730 = { _4728,
                     _1291 };
    assign _4721 = _4716[6:0];
    assign _4723 = { _4721,
                     _1291 };
    assign _4725 = _4723 ^ _4774;
    assign _4718 = _4716[6:0];
    assign _4720 = { _4718,
                     _1291 };
    assign _4711 = _4706[6:0];
    assign _4713 = { _4711,
                     _1291 };
    assign _4715 = _4713 ^ _4774;
    assign _4708 = _4706[6:0];
    assign _4710 = { _4708,
                     _1291 };
    assign _4701 = _4696[6:0];
    assign _4703 = { _4701,
                     _1291 };
    assign _4705 = _4703 ^ _4774;
    assign _4698 = _4696[6:0];
    assign _4700 = { _4698,
                     _1291 };
    always @(posedge _377) begin
        if (_375)
            _4694 <= _1512;
        else
            _4694 <= _4691;
    end
    assign _4414 = _835[2:2];
    assign _4695 = _4414 ? _4694 : f_eng_d;
    assign _4413 = _4411[7:0];
    assign _4696 = _4413 ^ _4695;
    assign _4697 = _4696[7:7];
    assign _4706 = _4697 ? _4705 : _4700;
    assign _4707 = _4706[7:7];
    assign _4716 = _4707 ? _4715 : _4710;
    assign _4717 = _4716[7:7];
    assign _4726 = _4717 ? _4725 : _4720;
    assign _4727 = _4726[7:7];
    assign _4736 = _4727 ? _4735 : _4730;
    assign _4737 = _4736[7:7];
    assign _4746 = _4737 ? _4745 : _4740;
    assign _4747 = _4746[7:7];
    assign _4756 = _4747 ? _4755 : _4750;
    assign _4757 = _4756[7:7];
    assign _4766 = _4757 ? _4765 : _4760;
    assign _4767 = _4766[7:7];
    assign _4776 = _4767 ? _4775 : _4770;
    assign _4777 = { _1512,
                     _4776 };
    assign _4407 = _4393 == _1504;
    assign _4410 = _4407 ? _1288 : _1403;
    assign _4868 = _4393 == _2812;
    assign _4870 = _4868 ? _1403 : _4410;
    assign _4866 = _4402 ? _4865 : _3707;
    assign _4871 = _4396 ? _4870 : _4866;
    assign _129 = _4871;
    always @(posedge _377) begin
        if (_375)
            _3707 <= _1403;
        else
            _3707 <= _129;
    end
    assign _4887 = _4402 ? _1291 : _4405;
    assign _4883 = f_w_rx_pin[2:2];
    assign _4881 = f_w_rx_op == _2812;
    assign _4882 = _1420 & _4881;
    assign _4884 = _4882 & _4883;
    assign _4879 = _4878 | _245;
    assign _4885 = _4879 | _4884;
    assign _4889 = _4885 ? _3937 : _4887;
    assign _4891 = _4396 ? _1291 : _4889;
    assign _130 = _4891;
    always @(posedge _377) begin
        if (_375)
            _4405 <= _1291;
        else
            _4405 <= _130;
    end
    assign _4411 = _4405 ? _4410 : _3707;
    always @* begin
        case (_4393)
        0:
            _4865 <= _4411;
        1:
            _4865 <= _4777;
        2:
            _4865 <= _4860;
        default:
            _4865 <= _4864;
        endcase
    end
    assign _4895 = _4865 == _1403;
    assign _4893 = _4393 == _1562;
    assign _4898 = _4893 ? _4897 : _4895;
    assign _4398 = f_act_en & _3898;
    always @(posedge _377) begin
        if (_375)
            _4401 <= _1291;
        else
            _4401 <= _4398;
    end
    assign _4397 = _835[2:2];
    assign _4402 = _4397 ? _4401 : f_eng_push;
    assign _4899 = _4402 ? _4898 : _845;
    assign _4393 = _835[1:0];
    assign _4395 = _4393 == _2812;
    assign _4396 = _2590 | _4395;
    assign _4901 = _4396 ? _1291 : _4899;
    assign _131 = _4901;
    always @(posedge _377) begin
        if (_375)
            _845 <= _1291;
        else
            _845 <= _131;
    end
    assign _4916 = _4908 ^ _4915;
    assign _4924 = _4916 & _4923;
    assign _4926 = _4924 == _1403;
    assign _4903 = ~ _4902;
    assign _4927 = _4903 & _4926;
    assign _4929 = _4927 ? _3937 : _842;
    assign _4930 = _1836 ? _4929 : _842;
    assign _4931 = _4070 ? _842 : _4930;
    assign _4932 = _1822 ? _4931 : _842;
    assign _4934 = _4022 ? _1291 : _4932;
    assign _4936 = _3764 ? _1291 : _4934;
    assign _132 = _4936;
    always @(posedge _377) begin
        if (_375)
            _842 <= _1291;
        else
            _842 <= _132;
    end
    assign _4940 = _1490[2:0];
    assign _4937 = _1560[3:0];
    assign _4939 = _4937 == _2377;
    assign _4941 = _4939 ? _4940 : _835;
    assign _4942 = _3948 ? _4941 : _835;
    assign _133 = _4942;
    always @(posedge _377) begin
        if (_375)
            _835 <= _1299;
        else
            _835 <= _133;
    end
    assign _836 = _835[1:0];
    assign _838 = _836 == _2812;
    assign _839 = ~ _838;
    assign _846 = _839 ? _845 : _842;
    assign _4950 = _324[1:1];
    assign _4951 = ~ _4950;
    assign _4946 = _1560[4:0];
    assign _4948 = _4946 == _3075;
    assign _4943 = _1560[5:5];
    assign _4945 = _4943 == _3937;
    assign _4949 = _4945 & _4948;
    assign _4952 = _4949 & _4951;
    assign _4953 = _4952 ? _1490 : _4922;
    assign _4954 = _4180 ? _4953 : _4922;
    assign _134 = _4954;
    always @(posedge _377) begin
        if (_375)
            _4922 <= _1512;
        else
            _4922 <= _134;
    end
    assign _4962 = _324[1:1];
    assign _4963 = ~ _4962;
    assign _4958 = _1560[4:0];
    assign _4960 = _4958 == _3081;
    assign _4955 = _1560[5:5];
    assign _4957 = _4955 == _3937;
    assign _4961 = _4957 & _4960;
    assign _4964 = _4961 & _4963;
    assign _4965 = _4964 ? _1490 : _4919;
    assign _4966 = _4180 ? _4965 : _4919;
    assign _135 = _4966;
    always @(posedge _377) begin
        if (_375)
            _4919 <= _1512;
        else
            _4919 <= _135;
    end
    assign _4923 = { _4919,
                     _4922 };
    assign _4974 = _324[1:1];
    assign _4975 = ~ _4974;
    assign _4970 = _1560[4:0];
    assign _4972 = _4970 == _3063;
    assign _4967 = _1560[5:5];
    assign _4969 = _4967 == _3937;
    assign _4973 = _4969 & _4972;
    assign _4976 = _4973 & _4975;
    assign _4977 = _4976 ? _1490 : _4914;
    assign _4978 = _4180 ? _4977 : _4914;
    assign _136 = _4978;
    always @(posedge _377) begin
        if (_375)
            _4914 <= _1512;
        else
            _4914 <= _136;
    end
    assign _4986 = _324[1:1];
    assign _4987 = ~ _4986;
    assign _4982 = _1560[4:0];
    assign _4984 = _4982 == _3069;
    assign _4979 = _1560[5:5];
    assign _4981 = _4979 == _3937;
    assign _4985 = _4981 & _4984;
    assign _4988 = _4985 & _4987;
    assign _4989 = _4988 ? _1490 : _4911;
    assign _4990 = _4180 ? _4989 : _4911;
    assign _137 = _4990;
    always @(posedge _377) begin
        if (_375)
            _4911 <= _1512;
        else
            _4911 <= _137;
    end
    assign _4915 = { _4911,
                     _4914 };
    assign _5029 = g_crc_0[31:16];
    assign _5030 = _5029 ^ _4915;
    assign _5031 = _5030 & _4923;
    assign _5033 = _5031 == _1403;
    assign _5004 = _4061 == _5003;
    assign _5005 = ~ _5004;
    assign _5007 = _4997 ? _5006 : g_crc_bad;
    assign _5008 = _1836 ? _5007 : g_crc_bad;
    assign _5009 = _4070 ? g_crc_bad : _5008;
    assign _5010 = _1822 ? _5009 : g_crc_bad;
    assign _5012 = _4022 ? _1291 : _5010;
    assign _138 = _5012;
    always @(posedge _377) begin
        if (_375)
            g_crc_bad <= _1291;
        else
            g_crc_bad <= _138;
    end
    assign _5006 = g_crc_bad | _5005;
    assign _5023 = ~ _5006;
    assign _5021 = 6'b000001;
    assign _5022 = g_left_0 == _5021;
    assign _5024 = _5022 ? _5023 : _832;
    assign _5025 = _4997 ? _5024 : _832;
    assign _5026 = _1836 ? _5025 : _832;
    assign _5027 = _4070 ? _832 : _5026;
    assign _5028 = _1822 ? _5027 : _832;
    assign _5016 = ~ _3764;
    assign _5014 = ~ _4022;
    assign _5013 = g_rx_push & _4902;
    assign _5015 = _5013 & _5014;
    assign _5017 = _5015 & _5016;
    assign _139 = _5017;
    always @(posedge _377) begin
        if (_375)
            g_resid_chk <= _1291;
        else
            g_resid_chk <= _139;
    end
    assign _5034 = g_resid_chk ? _5033 : _5028;
    assign _5036 = _4022 ? _1291 : _5034;
    assign _5038 = _3764 ? _1291 : _5036;
    assign _140 = _5038;
    always @(posedge _377) begin
        if (_375)
            _832 <= _1291;
        else
            _832 <= _140;
    end
    assign _5042 = _4013 ? _3937 : _5040;
    assign _5040 = _3979 ? _3937 : _824;
    assign _5043 = _2216 ? _5042 : _5040;
    assign _5045 = _3965 ? _1291 : _5043;
    assign _5047 = _3722 ? _1291 : _5045;
    assign _141 = _5047;
    always @(posedge _377) begin
        if (_375)
            _824 <= _1291;
        else
            _824 <= _141;
    end
    assign _5062 = _5054 ^ _5061;
    assign _5070 = _5062 & _5069;
    assign _5072 = _5070 == _1403;
    assign _5049 = ~ _5048;
    assign _5073 = _5049 & _5072;
    assign _5075 = _5073 ? _3937 : _821;
    assign _5076 = _2230 ? _5075 : _821;
    assign _5077 = _4013 ? _821 : _5076;
    assign _5078 = _2216 ? _5077 : _821;
    assign _5080 = _3965 ? _1291 : _5078;
    assign _5082 = _3722 ? _1291 : _5080;
    assign _142 = _5082;
    always @(posedge _377) begin
        if (_375)
            _821 <= _1291;
        else
            _821 <= _142;
    end
    assign _5090 = _324[0:0];
    assign _5091 = ~ _5090;
    assign _5086 = _1560[4:0];
    assign _5088 = _5086 == _3075;
    assign _5083 = _1560[5:5];
    assign _5085 = _5083 == _1291;
    assign _5089 = _5085 & _5088;
    assign _5092 = _5089 & _5091;
    assign _5093 = _5092 ? _1490 : _5068;
    assign _5094 = _4180 ? _5093 : _5068;
    assign _143 = _5094;
    always @(posedge _377) begin
        if (_375)
            _5068 <= _1512;
        else
            _5068 <= _143;
    end
    assign _5102 = _324[0:0];
    assign _5103 = ~ _5102;
    assign _5098 = _1560[4:0];
    assign _5100 = _5098 == _3081;
    assign _5095 = _1560[5:5];
    assign _5097 = _5095 == _1291;
    assign _5101 = _5097 & _5100;
    assign _5104 = _5101 & _5103;
    assign _5105 = _5104 ? _1490 : _5065;
    assign _5106 = _4180 ? _5105 : _5065;
    assign _144 = _5106;
    always @(posedge _377) begin
        if (_375)
            _5065 <= _1512;
        else
            _5065 <= _144;
    end
    assign _5069 = { _5065,
                     _5068 };
    assign _5114 = _324[0:0];
    assign _5115 = ~ _5114;
    assign _5110 = _1560[4:0];
    assign _5112 = _5110 == _3063;
    assign _5107 = _1560[5:5];
    assign _5109 = _5107 == _1291;
    assign _5113 = _5109 & _5112;
    assign _5116 = _5113 & _5115;
    assign _5117 = _5116 ? _1490 : _5060;
    assign _5118 = _4180 ? _5117 : _5060;
    assign _145 = _5118;
    always @(posedge _377) begin
        if (_375)
            _5060 <= _1512;
        else
            _5060 <= _145;
    end
    assign _5126 = _324[0:0];
    assign _5127 = ~ _5126;
    assign _5122 = _1560[4:0];
    assign _5124 = _5122 == _3069;
    assign _5119 = _1560[5:5];
    assign _5121 = _5119 == _1291;
    assign _5125 = _5121 & _5124;
    assign _5128 = _5125 & _5127;
    assign _5129 = _5128 ? _1490 : _5057;
    assign _5130 = _4180 ? _5129 : _5057;
    assign _146 = _5130;
    always @(posedge _377) begin
        if (_375)
            _5057 <= _1512;
        else
            _5057 <= _146;
    end
    assign _5061 = { _5057,
                     _5060 };
    assign _5169 = g_crc[31:16];
    assign _5170 = _5169 ^ _5061;
    assign _5171 = _5170 & _5069;
    assign _5173 = _5171 == _1403;
    assign _5144 = _4004 == _5143;
    assign _5145 = ~ _5144;
    assign _5147 = _5137 ? _5146 : g_crc_bad_0;
    assign _5148 = _2230 ? _5147 : g_crc_bad_0;
    assign _5149 = _4013 ? g_crc_bad_0 : _5148;
    assign _5150 = _2216 ? _5149 : g_crc_bad_0;
    assign _5152 = _3965 ? _1291 : _5150;
    assign _147 = _5152;
    always @(posedge _377) begin
        if (_375)
            g_crc_bad_0 <= _1291;
        else
            g_crc_bad_0 <= _147;
    end
    assign _5146 = g_crc_bad_0 | _5145;
    assign _5163 = ~ _5146;
    assign _5162 = g_left == _5021;
    assign _5164 = _5162 ? _5163 : _818;
    assign _5165 = _5137 ? _5164 : _818;
    assign _5166 = _2230 ? _5165 : _818;
    assign _5167 = _4013 ? _818 : _5166;
    assign _5168 = _2216 ? _5167 : _818;
    assign _5156 = ~ _3722;
    assign _5154 = ~ _3965;
    assign _5153 = g_rx_push_0 & _5048;
    assign _5155 = _5153 & _5154;
    assign _5157 = _5155 & _5156;
    assign _148 = _5157;
    always @(posedge _377) begin
        if (_375)
            g_resid_chk_0 <= _1291;
        else
            g_resid_chk_0 <= _148;
    end
    assign _5174 = g_resid_chk_0 ? _5173 : _5168;
    assign _5176 = _3965 ? _1291 : _5174;
    assign _5178 = _3722 ? _1291 : _5176;
    assign _149 = _5178;
    always @(posedge _377) begin
        if (_375)
            _818 <= _1291;
        else
            _818 <= _149;
    end
    assign _5180 = _3859 == _2428;
    assign _5181 = _5180 ? _1490 : _808;
    assign _5182 = _3857 ? _5181 : _808;
    assign _150 = _5182;
    always @(posedge _377) begin
        if (_375)
            _808 <= _1512;
        else
            _808 <= _150;
    end
    assign _809 = _808[6:0];
    assign _805 = f_rx_sr[7:1];
    assign _810 = _805 == _809;
    assign _803 = f_rx_sr[7:7];
    assign _801 = f_rx_sr[6:6];
    assign _799 = f_rx_sr[5:5];
    assign _797 = f_rx_sr[4:4];
    assign _795 = f_rx_sr[3:3];
    assign _793 = f_rx_sr[2:2];
    assign _791 = f_rx_sr[1:1];
    assign _790 = f_rx_sr[0:0];
    assign _792 = _790 ^ _791;
    assign _794 = _792 ^ _793;
    assign _796 = _794 ^ _795;
    assign _798 = _796 ^ _797;
    assign _800 = _798 ^ _799;
    assign _802 = _800 ^ _801;
    assign f_flag6 = _802 ^ _803;
    assign _788 = 6'b100000;
    assign _5221 = f_rx_used + _5021;
    assign _5219 = f_rx_used - _5021;
    assign _5222 = _2942 ? _5221 : _5219;
    assign _5215 = f_rx_rc - _5021;
    assign _5216 = _2961 ? _5215 : f_rx_rc;
    assign _5211 = ~ _245;
    assign _5204 = ~ f_eng_push;
    assign _5205 = _4878 & _5204;
    assign _5193 = _4878 & f_eng_push;
    assign _5192 = _5191 | _4878;
    assign _5194 = _3819 ? _5193 : _5192;
    assign _5187 = ~ _3819;
    assign _5188 = _5187 & _4878;
    assign _5195 = f_eng_wait ? _5194 : _5188;
    assign _5184 = ~ f_eng_push;
    assign _5183 = ~ f_eng_wait;
    assign _5185 = _5183 & _5184;
    assign _5186 = _245 | _5185;
    assign _5197 = _5186 ? _1291 : _5195;
    assign _151 = _5197;
    always @(posedge _377) begin
        if (_375)
            _5191 <= _1291;
        else
            _5191 <= _151;
    end
    assign _5206 = _5191 | _5205;
    assign _5203 = f_eng_wait & _3819;
    assign _5207 = _5203 & _5206;
    assign _5200 = ~ f_eng_push;
    assign _5201 = _5200 | _3819;
    assign _4874 = f_w_rx_pin[1:1];
    assign _4872 = ~ f_entry_now;
    assign _4873 = _3797 & _4872;
    assign _4875 = _4873 & _4874;
    always @(posedge _377) begin
        if (_375)
            _4878 <= _1291;
        else
            _4878 <= _4875;
    end
    assign _5198 = ~ f_eng_wait;
    assign _5199 = _5198 & _4878;
    assign _5202 = _5199 & _5201;
    assign _5208 = _5202 | _5207;
    assign _152 = _5208;
    assign _5212 = _152 & _5211;
    assign _5210 = ~ _5209;
    assign _5213 = _5210 | _5212;
    assign _5224 = _5213 ? _5223 : _5216;
    always @(posedge _377) begin
        if (_375)
            _5227 <= _7794;
        else
            _5227 <= _5224;
    end
    assign f_rx_rc = _5227;
    assign _2959 = f_rx_rc == _7794;
    assign _2960 = ~ _2959;
    assign _5229 = _1474 == _3684;
    assign _4256 = _1461 & _1466;
    assign _4257 = _4256 & _1471;
    assign _5230 = _4257 & _5229;
    assign _5233 = _5230 ? _3937 : _1291;
    assign _154 = _5233;
    always @(posedge _377) begin
        if (_375)
            _2957 <= _1291;
        else
            _2957 <= _154;
    end
    assign _2961 = _2957 & _2960;
    assign _2941 = ~ _245;
    assign _2939 = ~ _789;
    assign _5240 = ~ _5239;
    assign _5236 = f_eng_wait | f_eng_push;
    assign _5234 = _3750 | _3753;
    assign _5235 = _3714 | _5234;
    assign _5237 = _5235 | _5236;
    assign _5241 = _5237 & _5240;
    assign f_rx_push = _5241;
    assign _2940 = f_rx_push & _2939;
    assign _2942 = _2940 & _2941;
    assign _5217 = _2942 ^ _2961;
    assign _5223 = _5217 ? _5222 : f_rx_used;
    assign _5242 = _245 ? _5216 : _5223;
    always @(posedge _377) begin
        if (_375)
            _5245 <= _7794;
        else
            _5245 <= _5242;
    end
    assign f_rx_used = _5245;
    assign _789 = f_rx_used == _788;
    assign _785 = f_rx_sr[0:0];
    assign _5265 = f_tx_sr[7:1];
    assign _5266 = { vdd,
                     _5265 };
    assign _5261 = f_tx_sr[7:4];
    assign _5262 = { _2377,
                     _5261 };
    assign _5258 = f_tx_sr[7:2];
    assign _5259 = { _1562,
                     _5258 };
    assign _5255 = f_tx_sr[7:1];
    assign _5256 = { vdd,
                     _5255 };
    assign _2667 = f_w_rx_pin[1:0];
    assign _2660 = f_w_rx_op == _2812;
    assign _2668 = _2660 ? _2667 : _2812;
    always @* begin
        case (_2668)
        0:
            _5264 <= _5256;
        1:
            _5264 <= _5259;
        2:
            _5264 <= _5262;
        default:
            _5264 <= _1510;
        endcase
    end
    assign _5267 = f_entry_now ? _5266 : _5264;
    assign _5253 = _4691[7:7];
    assign _5252 = _4691[6:6];
    assign _5251 = _4691[5:5];
    assign _5250 = _4691[4:4];
    assign _5249 = _4691[3:3];
    assign _5248 = _4691[2:2];
    assign _5247 = _4691[1:1];
    assign _5246 = _4691[0:0];
    assign _5254 = { _5246,
                     _5247,
                     _5248,
                     _5249,
                     _5250,
                     _5251,
                     _5252,
                     _5253 };
    assign _4691 = f_tx_empty ? _1510 : _4689;
    always @* begin
        case (f_a_tx_op)
        0:
            _5268 <= f_tx_sr;
        1:
            _5268 <= _4691;
        2:
            _5268 <= _5254;
        default:
            _5268 <= _5267;
        endcase
    end
    assign _5269 = f_act_en ? _5268 : f_tx_sr;
    assign _157 = _5269;
    always @(posedge _377) begin
        if (_375)
            f_tx_sr <= _1512;
        else
            f_tx_sr <= _157;
    end
    assign _781 = f_tx_sr[0:0];
    assign _5271 = 8'b00001000;
    assign _5274 = _3859 == _2377;
    assign _5275 = _5274 ? _1490 : _5272;
    assign _5276 = _3857 ? _5275 : _5272;
    assign _158 = _5276;
    always @(posedge _377) begin
        if (_375)
            _5272 <= _5271;
        else
            _5272 <= _158;
    end
    assign _5297 = _775 + _2669;
    assign _5281 = _3859 == _2383;
    assign _5282 = _5281 ? _1490 : _5279;
    assign _5283 = _3857 ? _5282 : _5279;
    assign _159 = _5283;
    always @(posedge _377) begin
        if (_375)
            _5279 <= _4774;
        else
            _5279 <= _159;
    end
    assign _5295 = _1423[7:7];
    assign _5298 = _5295 ? _5297 : _5279;
    assign _5294 = _775 - _2669;
    assign _5290 = _2621[30:29];
    assign _5289 = _519[30:29];
    assign _5291 = _1955 ? _5290 : _5289;
    assign _5287 = _926[99:98];
    assign _5286 = _920[99:98];
    assign _5285 = _914[99:98];
    assign _5284 = _400[99:98];
    always @* begin
        case (f_winner)
        0:
            _5288 <= _5284;
        1:
            _5288 <= _5285;
        2:
            _5288 <= _5286;
        default:
            _5288 <= _5287;
        endcase
    end
    assign _5292 = f_entry_now ? _5291 : _5288;
    always @* begin
        case (_5292)
        0:
            _5299 <= _775;
        1:
            _5299 <= _5294;
        2:
            _5299 <= _5298;
        default:
            _5299 <= _5272;
        endcase
    end
    assign _5300 = f_act_en ? _5299 : _775;
    assign _160 = _5300;
    always @(posedge _377) begin
        if (_375)
            _775 <= _1512;
        else
            _775 <= _160;
    end
    assign _777 = _775 == _1512;
    assign f_tx_head_mark = _4688[8:8];
    assign _5307 = ~ f_tx_empty;
    assign _5309 = _5307 & f_tx_head_mark;
    assign _5304 = f_a_tx_op == _1504;
    assign _5302 = f_a_tx_op == _1503;
    assign _5305 = _5302 | _5304;
    assign _5306 = f_act_en & _5305;
    assign _5310 = _5306 ? _5309 : f_tx_last;
    assign _161 = _5310;
    always @(posedge _377) begin
        if (_375)
            f_tx_last <= _1291;
        else
            f_tx_last <= _161;
    end
    assign _1034 = _914[62:62];
    assign _1033 = _1031 == _2453;
    assign _1035 = _1033 & _1034;
    assign _1036 = _1035 & f_tx_last;
    assign _1037 = ~ _1036;
    assign _1031 = _914[61:58];
    always @* begin
        case (_1031)
        0:
            _1038 <= _1037;
        1:
            _1038 <= _777;
        2:
            _1038 <= _781;
        3:
            _1038 <= _785;
        4:
            _1038 <= f_tx_empty;
        5:
            _1038 <= _789;
        6:
            _1038 <= f_flag6;
        7:
            _1038 <= _810;
        8:
            _1038 <= _815;
        9:
            _1038 <= _818;
        10:
            _1038 <= _821;
        11:
            _1038 <= _824;
        12:
            _1038 <= _829;
        13:
            _1038 <= _832;
        14:
            _1038 <= _846;
        default:
            _1038 <= _849;
        endcase
    end
    assign _1039 = _1038 ^ _1034;
    assign _1026 = _914[57:42];
    assign _1028 = _1026 == _1288;
    assign _1017 = _963[57:42];
    assign _1018 = { gnd,
                     _1017 };
    assign _1019 = _1018 + _1006;
    always @(posedge _377) begin
        if (_375)
            _1022 <= _1358;
        else
            _1022 <= _1019;
    end
    assign _1023 = _1022 < _962;
    assign _1024 = ~ _1023;
    assign _1013 = _914[41:26];
    assign _1015 = _1013 == _1403;
    assign _1006 = { _1342,
                     _1005 };
    assign _964 = _963[41:26];
    assign _965 = { gnd,
                    _964 };
    assign _1007 = _965 + _1006;
    always @(posedge _377) begin
        if (_375)
            _1010 <= _1358;
        else
            _1010 <= _1007;
    end
    assign _962 = { gnd,
                    _959 };
    assign _1011 = _962 < _1010;
    assign _1012 = ~ _1011;
    assign _1016 = _1012 | _1015;
    assign _1025 = _1016 & _1024;
    assign _5333 = { _1306,
                     _5332 };
    assign _5327 = _446 + _7377;
    assign _5323 = _446 == _1288;
    assign _5324 = ~ _5323;
    assign _5325 = f_tick & _5324;
    assign _5328 = _5325 ? _5327 : _446;
    assign _5320 = f_a_rst[2:2];
    assign _5321 = f_act_en & _5320;
    assign _5334 = _5321 ? _5333 : _5328;
    assign _5336 = _2590 ? _1403 : _5334;
    assign _162 = _5336;
    always @(posedge _377) begin
        if (_375)
            _446 <= _1403;
        else
            _446 <= _162;
    end
    assign _1267 = _1237[0:0];
    assign _1269 = _1267 ? _730 : _1299;
    assign _1264 = _1237[1:1];
    assign _1266 = _1264 ? _704 : _1299;
    assign _1270 = _1266 < _1269;
    assign _1271 = _1270 ? _1269 : _1266;
    assign _1259 = _1237[2:2];
    assign _1261 = _1259 ? _676 : _1299;
    assign _1256 = _1237[3:3];
    assign _1258 = _1256 ? _650 : _1299;
    assign _1262 = _1258 < _1261;
    assign _1263 = _1262 ? _1261 : _1258;
    assign _1272 = _1263 < _1271;
    assign _1273 = _1272 ? _1271 : _1263;
    assign _1249 = _1237[4:4];
    assign _1251 = _1249 ? _620 : _1299;
    assign _1246 = _1237[5:5];
    assign _1248 = _1246 ? _594 : _1299;
    assign _1252 = _1248 < _1251;
    assign _1253 = _1252 ? _1251 : _1248;
    assign _1241 = _1237[6:6];
    assign _1243 = _1241 ? _566 : _1299;
    assign _1236 = _496[511:400];
    assign _1237 = _1236[23:16];
    assign _1238 = _1237[7:7];
    assign _1240 = _1238 ? _540 : _1299;
    assign _1244 = _1240 < _1243;
    assign _1245 = _1244 ? _1243 : _1240;
    assign _1254 = _1245 < _1253;
    assign _1255 = _1254 ? _1253 : _1245;
    assign _1274 = _1255 < _1273;
    assign _1275 = _1274 ? _1273 : _1255;
    always @(posedge _377) begin
        if (_375)
            f_adjage3 <= _1299;
        else
            f_adjage3 <= _1275;
    end
    assign _1140 = _1110[0:0];
    assign _1142 = _1140 ? _730 : _1299;
    assign _1137 = _1110[1:1];
    assign _1139 = _1137 ? _704 : _1299;
    assign _1143 = _1139 < _1142;
    assign _1144 = _1143 ? _1142 : _1139;
    assign _1132 = _1110[2:2];
    assign _1134 = _1132 ? _676 : _1299;
    assign _1129 = _1110[3:3];
    assign _1131 = _1129 ? _650 : _1299;
    assign _1135 = _1131 < _1134;
    assign _1136 = _1135 ? _1134 : _1131;
    assign _1145 = _1136 < _1144;
    assign _1146 = _1145 ? _1144 : _1136;
    assign _1122 = _1110[4:4];
    assign _1124 = _1122 ? _620 : _1299;
    assign _1119 = _1110[5:5];
    assign _1121 = _1119 ? _594 : _1299;
    assign _1125 = _1121 < _1124;
    assign _1126 = _1125 ? _1124 : _1121;
    assign _1114 = _1110[6:6];
    assign _1116 = _1114 ? _566 : _1299;
    assign _1106 = _496[399:288];
    assign _1110 = _1106[23:16];
    assign _1111 = _1110[7:7];
    assign _1113 = _1111 ? _540 : _1299;
    assign _1117 = _1113 < _1116;
    assign _1118 = _1117 ? _1116 : _1113;
    assign _1127 = _1118 < _1126;
    assign _1128 = _1127 ? _1126 : _1118;
    assign _1147 = _1128 < _1146;
    assign _1148 = _1147 ? _1146 : _1128;
    always @(posedge _377) begin
        if (_375)
            f_adjage2 <= _1299;
        else
            f_adjage2 <= _1148;
    end
    assign _997 = _967[0:0];
    assign _999 = _997 ? _730 : _1299;
    assign _994 = _967[1:1];
    assign _996 = _994 ? _704 : _1299;
    assign _1000 = _996 < _999;
    assign _1001 = _1000 ? _999 : _996;
    assign _989 = _967[2:2];
    assign _991 = _989 ? _676 : _1299;
    assign _986 = _967[3:3];
    assign _988 = _986 ? _650 : _1299;
    assign _992 = _988 < _991;
    assign _993 = _992 ? _991 : _988;
    assign _1002 = _993 < _1001;
    assign _1003 = _1002 ? _1001 : _993;
    assign _979 = _967[4:4];
    assign _981 = _979 ? _620 : _1299;
    assign _976 = _967[5:5];
    assign _978 = _976 ? _594 : _1299;
    assign _982 = _978 < _981;
    assign _983 = _982 ? _981 : _978;
    assign _971 = _967[6:6];
    assign _973 = _971 ? _566 : _1299;
    assign _963 = _496[287:176];
    assign _967 = _963[23:16];
    assign _968 = _967[7:7];
    assign _970 = _968 ? _540 : _1299;
    assign _974 = _970 < _973;
    assign _975 = _974 ? _973 : _970;
    assign _984 = _975 < _983;
    assign _985 = _984 ? _983 : _975;
    assign _1004 = _985 < _1003;
    assign _1005 = _1004 ? _1003 : _985;
    always @(posedge _377) begin
        if (_375)
            f_adjage1 <= _1299;
        else
            f_adjage1 <= _1005;
    end
    assign _728 = { _2812,
                    f_tick };
    assign _725 = f_tage0 + _3660;
    assign _5338 = _384 == _1504;
    assign _5340 = _5338 ? _1299 : f_tage0;
    assign _5337 = _384 == _1503;
    assign _5341 = _5337 ? _729 : _5340;
    assign _163 = _5341;
    always @(posedge _377) begin
        if (_375)
            f_tage0 <= _1299;
        else
            f_tage0 <= _163;
    end
    assign _720 = f_tage0 == _3696;
    assign _721 = ~ _720;
    assign _715 = f_changed[0:0];
    assign _722 = _715 & _721;
    assign _723 = _722 & f_tick;
    assign _726 = _723 ? _725 : f_tage0;
    assign _712 = f_changed[0:0];
    assign _713 = ~ _712;
    assign _711 = f_chg_now[0:0];
    assign _714 = _711 & _713;
    assign _729 = _714 ? _728 : _726;
    assign _708 = f_changed_all[0:0];
    assign _709 = f_in_fetch & _708;
    assign _730 = _709 ? _729 : _1299;
    assign _706 = _501[0:0];
    assign _731 = _706 ? _730 : _1299;
    assign _702 = { _2812,
                    f_tick };
    assign _699 = f_tage1 + _3660;
    assign _5343 = _384 == _1504;
    assign _5345 = _5343 ? _1299 : f_tage1;
    assign _5342 = _384 == _1503;
    assign _5346 = _5342 ? _703 : _5345;
    assign _164 = _5346;
    always @(posedge _377) begin
        if (_375)
            f_tage1 <= _1299;
        else
            f_tage1 <= _164;
    end
    assign _694 = f_tage1 == _3696;
    assign _695 = ~ _694;
    assign _689 = f_changed[1:1];
    assign _696 = _689 & _695;
    assign _697 = _696 & f_tick;
    assign _700 = _697 ? _699 : f_tage1;
    assign _686 = f_changed[1:1];
    assign _687 = ~ _686;
    assign _685 = f_chg_now[1:1];
    assign _688 = _685 & _687;
    assign _703 = _688 ? _702 : _700;
    assign _682 = f_changed_all[1:1];
    assign _683 = f_in_fetch & _682;
    assign _704 = _683 ? _703 : _1299;
    assign _680 = _501[1:1];
    assign _705 = _680 ? _704 : _1299;
    assign _732 = _705 < _731;
    assign _733 = _732 ? _731 : _705;
    assign _674 = { _2812,
                    f_tick };
    assign _671 = f_tage2 + _3660;
    assign _5348 = _384 == _1504;
    assign _5350 = _5348 ? _1299 : f_tage2;
    assign _5347 = _384 == _1503;
    assign _5351 = _5347 ? _675 : _5350;
    assign _165 = _5351;
    always @(posedge _377) begin
        if (_375)
            f_tage2 <= _1299;
        else
            f_tage2 <= _165;
    end
    assign _666 = f_tage2 == _3696;
    assign _667 = ~ _666;
    assign _661 = f_changed[2:2];
    assign _668 = _661 & _667;
    assign _669 = _668 & f_tick;
    assign _672 = _669 ? _671 : f_tage2;
    assign _658 = f_changed[2:2];
    assign _659 = ~ _658;
    assign _657 = f_chg_now[2:2];
    assign _660 = _657 & _659;
    assign _675 = _660 ? _674 : _672;
    assign _654 = f_changed_all[2:2];
    assign _655 = f_in_fetch & _654;
    assign _676 = _655 ? _675 : _1299;
    assign _652 = _501[2:2];
    assign _677 = _652 ? _676 : _1299;
    assign _648 = { _2812,
                    f_tick };
    assign _645 = f_tage3 + _3660;
    assign _5353 = _384 == _1504;
    assign _5355 = _5353 ? _1299 : f_tage3;
    assign _5352 = _384 == _1503;
    assign _5356 = _5352 ? _649 : _5355;
    assign _166 = _5356;
    always @(posedge _377) begin
        if (_375)
            f_tage3 <= _1299;
        else
            f_tage3 <= _166;
    end
    assign _640 = f_tage3 == _3696;
    assign _641 = ~ _640;
    assign _635 = f_changed[3:3];
    assign _642 = _635 & _641;
    assign _643 = _642 & f_tick;
    assign _646 = _643 ? _645 : f_tage3;
    assign _632 = f_changed[3:3];
    assign _633 = ~ _632;
    assign _631 = f_chg_now[3:3];
    assign _634 = _631 & _633;
    assign _649 = _634 ? _648 : _646;
    assign _628 = f_changed_all[3:3];
    assign _629 = f_in_fetch & _628;
    assign _650 = _629 ? _649 : _1299;
    assign _626 = _501[3:3];
    assign _651 = _626 ? _650 : _1299;
    assign _678 = _651 < _677;
    assign _679 = _678 ? _677 : _651;
    assign _734 = _679 < _733;
    assign _735 = _734 ? _733 : _679;
    assign _618 = { _2812,
                    f_tick };
    assign _615 = f_tage4 + _3660;
    assign _5358 = _384 == _1504;
    assign _5360 = _5358 ? _1299 : f_tage4;
    assign _5357 = _384 == _1503;
    assign _5361 = _5357 ? _619 : _5360;
    assign _167 = _5361;
    always @(posedge _377) begin
        if (_375)
            f_tage4 <= _1299;
        else
            f_tage4 <= _167;
    end
    assign _610 = f_tage4 == _3696;
    assign _611 = ~ _610;
    assign _605 = f_changed[4:4];
    assign _612 = _605 & _611;
    assign _613 = _612 & f_tick;
    assign _616 = _613 ? _615 : f_tage4;
    assign _602 = f_changed[4:4];
    assign _603 = ~ _602;
    assign _601 = f_chg_now[4:4];
    assign _604 = _601 & _603;
    assign _619 = _604 ? _618 : _616;
    assign _598 = f_changed_all[4:4];
    assign _599 = f_in_fetch & _598;
    assign _620 = _599 ? _619 : _1299;
    assign _596 = _501[4:4];
    assign _621 = _596 ? _620 : _1299;
    assign _592 = { _2812,
                    f_tick };
    assign _589 = f_tage5 + _3660;
    assign _5363 = _384 == _1504;
    assign _5365 = _5363 ? _1299 : f_tage5;
    assign _5362 = _384 == _1503;
    assign _5366 = _5362 ? _593 : _5365;
    assign _168 = _5366;
    always @(posedge _377) begin
        if (_375)
            f_tage5 <= _1299;
        else
            f_tage5 <= _168;
    end
    assign _584 = f_tage5 == _3696;
    assign _585 = ~ _584;
    assign _579 = f_changed[5:5];
    assign _586 = _579 & _585;
    assign _587 = _586 & f_tick;
    assign _590 = _587 ? _589 : f_tage5;
    assign _576 = f_changed[5:5];
    assign _577 = ~ _576;
    assign _575 = f_chg_now[5:5];
    assign _578 = _575 & _577;
    assign _593 = _578 ? _592 : _590;
    assign _572 = f_changed_all[5:5];
    assign _573 = f_in_fetch & _572;
    assign _594 = _573 ? _593 : _1299;
    assign _570 = _501[5:5];
    assign _595 = _570 ? _594 : _1299;
    assign _622 = _595 < _621;
    assign _623 = _622 ? _621 : _595;
    assign _564 = { _2812,
                    f_tick };
    assign _561 = f_tage6 + _3660;
    assign _5368 = _384 == _1504;
    assign _5370 = _5368 ? _1299 : f_tage6;
    assign _5367 = _384 == _1503;
    assign _5371 = _5367 ? _565 : _5370;
    assign _169 = _5371;
    always @(posedge _377) begin
        if (_375)
            f_tage6 <= _1299;
        else
            f_tage6 <= _169;
    end
    assign _556 = f_tage6 == _3696;
    assign _557 = ~ _556;
    assign _551 = f_changed[6:6];
    assign _558 = _551 & _557;
    assign _559 = _558 & f_tick;
    assign _562 = _559 ? _561 : f_tage6;
    assign _548 = f_changed[6:6];
    assign _549 = ~ _548;
    assign _547 = f_chg_now[6:6];
    assign _550 = _547 & _549;
    assign _565 = _550 ? _564 : _562;
    assign _544 = f_changed_all[6:6];
    assign _545 = f_in_fetch & _544;
    assign _566 = _545 ? _565 : _1299;
    assign _542 = _501[6:6];
    assign _567 = _542 ? _566 : _1299;
    assign _538 = { _2812,
                    f_tick };
    assign _535 = f_tage7 + _3660;
    assign _5373 = _384 == _1504;
    assign _5375 = _5373 ? _1299 : f_tage7;
    assign _5372 = _384 == _1503;
    assign _5376 = _5372 ? _539 : _5375;
    assign _170 = _5376;
    always @(posedge _377) begin
        if (_375)
            f_tage7 <= _1299;
        else
            f_tage7 <= _170;
    end
    assign _516 = f_tage7 == _3696;
    assign _517 = ~ _516;
    assign _511 = f_changed[7:7];
    assign _518 = _511 & _517;
    assign _533 = _518 & f_tick;
    assign _536 = _533 ? _535 : f_tage7;
    assign _508 = f_changed[7:7];
    assign _509 = ~ _508;
    assign _507 = f_chg_now[7:7];
    assign _510 = _507 & _509;
    assign _539 = _510 ? _538 : _536;
    assign _504 = f_changed_all[7:7];
    assign _505 = f_in_fetch & _504;
    assign _540 = _505 ? _539 : _1299;
    assign _5383 = _494[63:0];
    assign _5382 = _398[63:0];
    assign _5384 = _2605 ? _5383 : _5382;
    assign _5381 = _494[127:64];
    assign _5385 = { _5381,
                     _5384 };
    assign _5379 = _456 == _3660;
    assign _5380 = _5379 ? _350 : _398;
    assign _5386 = _459 ? _5385 : _5380;
    assign _5377 = _384 == _1503;
    assign _5387 = _5377 ? _5386 : _398;
    assign _171 = _5387;
    always @(posedge _377) begin
        if (_375)
            _398 <= _1578;
        else
            _398 <= _171;
    end
    assign _489 = _456 == _3660;
    assign _490 = f_in_fetch & _489;
    assign _491 = _490 ? _350 : _398;
    assign _495 = _459 ? _494 : _491;
    assign _5388 = _2599[1:0];
    assign _5390 = _5388 == _1503;
    assign _5391 = _466 & _5390;
    assign _5392 = _5391 ? _350 : _486;
    assign _172 = _5392;
    always @(posedge _377) begin
        if (_375)
            _486 <= _1578;
        else
            _486 <= _172;
    end
    assign _5395 = _456 == _3666;
    assign _5396 = _5395 ? _350 : _395;
    assign _5397 = _459 ? _486 : _5396;
    assign _5393 = _384 == _1503;
    assign _5398 = _5393 ? _5397 : _395;
    assign _173 = _5398;
    always @(posedge _377) begin
        if (_375)
            _395 <= _1578;
        else
            _395 <= _173;
    end
    assign _481 = _456 == _3666;
    assign _482 = f_in_fetch & _481;
    assign _483 = _482 ? _350 : _395;
    assign _487 = _459 ? _486 : _483;
    assign _5399 = _2599[1:0];
    assign _5401 = _5399 == _1504;
    assign _5402 = _466 & _5401;
    assign _5403 = _5402 ? _350 : _478;
    assign _174 = _5403;
    always @(posedge _377) begin
        if (_375)
            _478 <= _1578;
        else
            _478 <= _174;
    end
    assign _5406 = _456 == _3672;
    assign _5407 = _5406 ? _350 : _392;
    assign _5408 = _459 ? _478 : _5407;
    assign _5404 = _384 == _1503;
    assign _5409 = _5404 ? _5408 : _392;
    assign _175 = _5409;
    always @(posedge _377) begin
        if (_375)
            _392 <= _1578;
        else
            _392 <= _175;
    end
    assign _473 = _456 == _3672;
    assign _474 = f_in_fetch & _473;
    assign _475 = _474 ? _350 : _392;
    assign _479 = _459 ? _478 : _475;
    assign _5410 = _2599[1:0];
    assign _5412 = _5410 == _1562;
    assign _5413 = _466 & _5412;
    assign _5414 = _5413 ? _350 : _469;
    assign _176 = _5414;
    always @(posedge _377) begin
        if (_375)
            _469 <= _1578;
        else
            _469 <= _176;
    end
    assign _470 = _466 ? _350 : _469;
    assign _461 = _456 == _3678;
    assign _462 = f_in_fetch & _461;
    assign _463 = _462 ? _350 : _389;
    assign _471 = _459 ? _470 : _463;
    assign _496 = { _471,
                    _479,
                    _487,
                    _495 };
    assign _497 = _496[175:64];
    assign _501 = _497[23:16];
    assign _502 = _501[7:7];
    assign _541 = _502 ? _540 : _1299;
    assign _568 = _541 < _567;
    assign _569 = _568 ? _567 : _541;
    assign _624 = _569 < _623;
    assign _625 = _624 ? _623 : _569;
    assign _736 = _625 < _735;
    assign _737 = _736 ? _735 : _625;
    always @(posedge _377) begin
        if (_375)
            f_adjage0 <= _1299;
        else
            f_adjage0 <= _737;
    end
    always @* begin
        case (f_winner)
        0:
            _5330 <= f_adjage0;
        1:
            _5330 <= f_adjage1;
        2:
            _5330 <= f_adjage2;
        default:
            _5330 <= f_adjage3;
        endcase
    end
    assign _5332 = f_entry_now ? _1299 : _5330;
    assign _7312 = { _1306,
                     _5332 };
    assign _7309 = _443 + _7377;
    assign _7305 = _443 == _1288;
    assign _7306 = ~ _7305;
    assign _530 = 9'b111111111;
    assign _531 = _523 == _530;
    assign _528 = 6'b111111;
    assign _527 = _523[5:0];
    assign _529 = _527 == _528;
    assign _522 = 9'b000000000;
    assign _5415 = 9'b000000001;
    assign _5416 = _523 + _5415;
    assign _5418 = _2590 ? _522 : _5416;
    assign _177 = _5418;
    always @(posedge _377) begin
        if (_375)
            _523 <= _522;
        else
            _523 <= _177;
    end
    assign _524 = _523[2:0];
    assign _526 = _524 == _3696;
    assign _520 = _519[63:62];
    always @* begin
        case (_520)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _526;
        2:
            f_tick <= _529;
        default:
            f_tick <= _531;
        endcase
    end
    assign _7307 = f_tick & _7306;
    assign _7310 = _7307 ? _7309 : _443;
    assign _5424 = _2599 + _3660;
    assign _5425 = _466 ? _5424 : _2599;
    assign _5427 = _4362 ? _1299 : _5425;
    assign _5428 = _5422 ? _1299 : _5427;
    assign _178 = _5428;
    always @(posedge _377) begin
        if (_375)
            _2599 <= _1299;
        else
            _2599 <= _178;
    end
    assign _7297 = _2599[1:0];
    assign _7299 = _7297 == _2812;
    assign _7286 = _1955 & f_fetch_rd;
    assign _2537 = _1960[2:2];
    assign _2538 = ~ _2537;
    assign _2532 = ~ _2522;
    assign _2529 = f_pkt_tx_req1 | _2510;
    assign _2530 = ~ _2529;
    assign _2526 = f_pkt_tx_req0 | _2484;
    assign _2527 = ~ _2526;
    assign _7282 = f_pkt_gh & _5913;
    assign _7280 = f_pkt_g1 & _2510;
    assign _2480 = ~ _2479;
    assign _2475 = ~ _2474;
    assign _5438 = _5436 ? _3937 : _2468;
    assign _5440 = _5434 ? _1291 : _5438;
    assign _179 = _5440;
    always @(posedge _377) begin
        if (_375)
            _2468 <= _1291;
        else
            _2468 <= _179;
    end
    assign _2464 = ~ _2022;
    assign _2470 = _2049 | _2018;
    assign _7257 = ~ _1627;
    assign _7258 = _1625 & _7257;
    assign _7259 = _7258 | _1889;
    assign _7262 = _7259 ? _1503 : _1504;
    assign _7250 = ~ _1911;
    assign _7251 = _1903 & _7250;
    assign _7252 = _829 | _7251;
    assign _7253 = _7252 | _7242;
    assign _7255 = _7253 ? _1504 : _7249;
    assign _7236 = g_run_0 + _3660;
    assign _7233 = g_run_0 + _3660;
    assign _7229 = vdd == g_last_0;
    assign _7227 = g_run_0 == _1299;
    assign _7228 = ~ _7227;
    assign _7230 = _7228 & _7229;
    assign _7234 = _7230 ? _7233 : _3660;
    assign _7225 = _1826 == _1504;
    assign _7237 = _7225 ? _7236 : _7234;
    assign _7238 = _7237 == _1833;
    assign _7219 = g_run_0 + _3660;
    assign _7215 = gnd == g_last_0;
    assign _7213 = g_run_0 == _1299;
    assign _7214 = ~ _7213;
    assign _7216 = _7214 & _7215;
    assign _7220 = _7216 ? _7219 : _3660;
    assign _7211 = _1826 == _1504;
    assign _7222 = _7211 ? _1299 : _7220;
    assign _7223 = _7222 == _1833;
    assign _7239 = _4061 ? _7238 : _7223;
    assign _7240 = _1829 & _7239;
    assign _7241 = ~ _7240;
    assign _7207 = g_left_0 == _5021;
    assign _7205 = g_left_0 == _7794;
    assign _7208 = _4997 ? _7207 : _7205;
    assign _7200 = g_cnt_0 + _7377;
    assign _7201 = _7200 == _1856;
    assign _7198 = g_cnt_0 == _1856;
    assign _7202 = _1858 ? _7201 : _7198;
    assign _7196 = ~ _4070;
    assign _7197 = _1822 & _7196;
    assign _7203 = _7197 & _7202;
    assign _7209 = _7203 & _7208;
    assign _7242 = _7209 & _7241;
    assign _7244 = _7242 ? _1562 : _7195;
    assign _7246 = _4070 ? _2812 : _7244;
    assign _7192 = _1911 ? _7190 : _1562;
    assign _7186 = _1652 & _1650;
    assign _7188 = _7186 ? _1504 : g_mode_0;
    assign _7190 = _1891 ? _1504 : _7188;
    assign _7193 = _1903 ? _7192 : _7190;
    assign _5472 = _1911 ? _5471 : _5443;
    assign _5473 = _1903 ? _5472 : _5443;
    assign _180 = _5473;
    always @(posedge _377) begin
        if (_375)
            _5443 <= _1291;
        else
            _5443 <= _180;
    end
    assign _5485 = ~ _5471;
    assign _5483 = ~ f_lane1_out;
    assign _5484 = _5471 ? f_lane1_out : _5483;
    always @* begin
        case (_1653)
        0:
            _5486 <= _5471;
        1:
            _5486 <= _5484;
        2:
            _5486 <= _5485;
        default:
            _5486 <= _5471;
        endcase
    end
    assign _5487 = _1911 ? _5486 : _3937;
    assign _5488 = _1903 ? _5487 : f_lane1_out;
    assign _5480 = ~ _1902;
    assign _5477 = _1653 == _1504;
    assign _5474 = ~ _1625;
    assign _5475 = _1621 & _5474;
    assign _5478 = _5475 & _5477;
    assign _5479 = _5478 & _1821;
    assign _5481 = _5479 & _5480;
    assign _5489 = _5481 ? _5443 : _5488;
    assign _5491 = _4036 ? _3937 : _5489;
    assign _5493 = _1882 ? _3937 : _5491;
    assign _5495 = _4022 ? _3937 : _5493;
    assign _5497 = _3764 ? _3937 : _5495;
    assign _181 = _5497;
    always @(posedge _377) begin
        if (_375)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _181;
    end
    assign _4034 = _1643 == f_lane1_out;
    assign _4035 = ~ _4034;
    assign _4030 = _1653 == _1504;
    assign _4031 = ~ _4030;
    assign _4027 = ~ _1627;
    assign _4025 = _1624[6:6];
    assign _4023 = ~ _1625;
    assign _4024 = _1621 & _4023;
    assign _4026 = _4024 & _4025;
    assign _4028 = _4026 & _4027;
    assign _4032 = _4028 & _4031;
    assign _4033 = _4032 & _1821;
    assign _4036 = _4033 & _4035;
    assign _7195 = _4036 ? _2812 : _7193;
    assign _1797 = _1791 == _1403;
    assign _1794 = _1712 == _1791;
    assign _1785 = _1670[15:2];
    assign _1786 = { _2812,
                     _1785 };
    assign _1782 = _1670[15:1];
    assign _1783 = { _1291,
                     _1782 };
    assign _1787 = _1783 + _1786;
    assign _1779 = _1670[15:1];
    assign _1780 = { _1291,
                     _1779 };
    assign _1777 = _1625 & _1655;
    assign _1788 = _1777 ? _1787 : _1780;
    always @(posedge _377) begin
        if (_375)
            _1791 <= _1403;
        else
            _1791 <= _1788;
    end
    assign _1792 = g_ph_0 == _1791;
    assign _1776 = ~ _1775;
    assign _1793 = _1776 & _1792;
    assign _1768 = ~ g_hoff_0;
    assign _1745 = _1742[17:0];
    assign _1741 = 19'b0000000000000000000;
    assign _1739 = _1676 + _1678;
    always @(posedge _377) begin
        if (_375)
            _1742 <= _1741;
        else
            _1742 <= _1739;
    end
    assign _1743 = _1742[18:18];
    assign _1744 = ~ _1743;
    assign _1746 = { _1744,
                     _1745 };
    assign _1737 = _1729[17:0];
    assign _1735 = _1729[18:18];
    assign _1736 = ~ _1735;
    assign _1738 = { _1736,
                     _1737 };
    assign _1747 = _1738 < _1746;
    assign _1732 = _1729[17:0];
    assign _1727 = ~ _1707;
    assign _1726 = ~ _1725;
    assign _1728 = _1726 & _1727;
    assign _1722 = { gnd,
                     g_ph_0 };
    assign _1715 = g_ph_0 == _1403;
    assign _1716 = { _1715,
                     _1715 };
    assign _1717 = { _1716,
                     _1716 };
    assign _1718 = { _1717,
                     _1717 };
    assign _1719 = { _1718,
                     _1718 };
    assign _1720 = { _1719,
                     _1715 };
    assign _1713 = { gnd,
                     _1712 };
    assign _1721 = _1713 | _1720;
    assign _1706 = ~ _1705;
    assign _7130 = ~ g_hoff_0;
    assign _7127 = _1652 & _1650;
    assign _7128 = _7127 & _1655;
    assign _7129 = _7128 ? _1705 : g_hoff_0;
    assign _1771 = _1755 < g_ph_0;
    assign _1772 = ~ _1771;
    assign _1712 = g_ph_0 - _7377;
    assign _7113 = g_ph_0 + _7377;
    assign _7114 = _1775 ? _7113 : g_ph_0;
    assign _7115 = _1769 ? _1712 : _7114;
    assign _7117 = _1658 ? _1403 : _7115;
    assign _7119 = _7117 + _7377;
    assign _5544 = _5540 == _1358;
    assign _5536 = { gnd,
                     _1670 };
    always @(posedge _377) begin
        if (_375)
            _5539 <= _1358;
        else
            _5539 <= _5536;
    end
    assign _5531 = 17'b00000000000000001;
    assign _5530 = { gnd,
                     _1670 };
    assign _5532 = _5530 - _5531;
    always @(posedge _377) begin
        if (_375)
            _5535 <= _1358;
        else
            _5535 <= _5532;
    end
    assign _5508 = _324[1:1];
    assign _5509 = ~ _5508;
    assign _5504 = _1560[4:0];
    assign _5506 = _5504 == _2979;
    assign _5501 = _1560[5:5];
    assign _5503 = _5501 == _3937;
    assign _5507 = _5503 & _5506;
    assign _5510 = _5507 & _5509;
    assign _5511 = _5510 ? _1490 : _5500;
    assign _5512 = _4180 ? _5511 : _5500;
    assign _182 = _5512;
    always @(posedge _377) begin
        if (_375)
            _5500 <= _1512;
        else
            _5500 <= _182;
    end
    assign _5548 = { gnd,
                     _5500 };
    assign _5550 = _5549[7:0];
    assign _5551 = _5546 ? _5550 : _5521;
    assign _5552 = _5518 ? _5551 : _5521;
    assign _5554 = _4022 ? _1512 : _5552;
    assign _183 = _5554;
    always @(posedge _377) begin
        if (_375)
            _5521 <= _1512;
        else
            _5521 <= _183;
    end
    assign _5547 = { gnd,
                     _5521 };
    assign _5549 = _5547 + _5548;
    assign _5555 = _5549[8:8];
    assign _5556 = _5546 ? _5555 : g_extra;
    assign _5557 = _5518 ? _5556 : g_extra;
    assign _5559 = _4022 ? _1291 : _5557;
    assign _184 = _5559;
    always @(posedge _377) begin
        if (_375)
            g_extra <= _1291;
        else
            g_extra <= _184;
    end
    assign _5540 = g_extra ? _5539 : _5535;
    assign _5526 = { gnd,
                     g_ph_0 };
    assign _5541 = _5526 == _5540;
    assign _5524 = ~ _1775;
    assign _5523 = ~ _1769;
    assign _5525 = _5523 & _5524;
    assign _5542 = _5525 & _5541;
    assign _5545 = _1658 ? _5544 : _5542;
    assign _5522 = ~ _1627;
    assign _5546 = _5522 & _5545;
    assign _7121 = _5546 ? _1403 : _7119;
    assign _5517 = ~ _1627;
    assign _7098 = ~ _2008;
    assign _7091 = _2505 ? _3937 : _2500;
    assign _3926 = ~ _3925;
    assign _3919 = g_bitpos_0 == _1299;
    assign _1833 = _1825[4:2];
    assign _7068 = g_run_0 + _3660;
    assign _7069 = _4061 ? _7068 : _1299;
    assign _7064 = g_run_0 + _3660;
    assign _7060 = _4061 == g_last_0;
    assign _7058 = g_run_0 == _1299;
    assign _7059 = ~ _7058;
    assign _7061 = _7059 & _7060;
    assign _7065 = _7061 ? _7064 : _3660;
    assign _7056 = _1826 == _1504;
    assign _7070 = _7056 ? _7069 : _7065;
    assign _7071 = _4070 ? _7054 : _7070;
    assign _7050 = g_run_0 + _3660;
    assign _7051 = _5471 ? _7050 : _1299;
    assign _7046 = g_run_0 + _3660;
    assign _7042 = _5471 == g_last_0;
    assign _7040 = g_run_0 == _1299;
    assign _7041 = ~ _7040;
    assign _7043 = _7041 & _7042;
    assign _7047 = _7043 ? _7046 : _3660;
    assign _7038 = _1826 == _1504;
    assign _7052 = _7038 ? _7051 : _7047;
    assign _5579 = _5578 ? _5576 : g_lim;
    assign _5580 = g_len_cap ? _5579 : g_lim;
    assign _185 = _5580;
    always @(posedge _377) begin
        if (_375)
            g_lim <= _1512;
        else
            g_lim <= _185;
    end
    assign _1855 = { _1512,
                     g_lim };
    assign _5588 = _324[1:1];
    assign _5589 = ~ _5588;
    assign _5584 = _1560[4:0];
    assign _5586 = _5584 == _3087;
    assign _5581 = _1560[5:5];
    assign _5583 = _5581 == _3937;
    assign _5587 = _5583 & _5586;
    assign _5590 = _5587 & _5589;
    assign _5591 = _5590 ? _1490 : _1849;
    assign _5592 = _4180 ? _5591 : _1849;
    assign _186 = _5592;
    always @(posedge _377) begin
        if (_375)
            _1849 <= _1512;
        else
            _1849 <= _186;
    end
    assign _5600 = _324[1:1];
    assign _5601 = ~ _5600;
    assign _5596 = _1560[4:0];
    assign _5598 = _5596 == _3093;
    assign _5593 = _1560[5:5];
    assign _5595 = _5593 == _3937;
    assign _5599 = _5595 & _5598;
    assign _5602 = _5599 & _5601;
    assign _5603 = _5602 ? _1490 : _1846;
    assign _5604 = _4180 ? _5603 : _1846;
    assign _187 = _5604;
    always @(posedge _377) begin
        if (_375)
            _1846 <= _1512;
        else
            _1846 <= _187;
    end
    assign _1850 = { _1846,
                     _1849 };
    assign _4907 = g_sr[14:0];
    assign _4908 = { _4907,
                     _4061 };
    assign _5605 = _1836 ? _4908 : g_sr;
    assign _5606 = _4070 ? g_sr : _5605;
    assign _5607 = _1822 ? _5606 : g_sr;
    assign _5609 = _4022 ? _1403 : _5607;
    assign _188 = _5609;
    always @(posedge _377) begin
        if (_375)
            g_sr <= _1403;
        else
            g_sr <= _188;
    end
    assign _5571 = g_sr[3:0];
    assign _5617 = _324[1:1];
    assign _5618 = ~ _5617;
    assign _5613 = _1560[4:0];
    assign _5615 = _5613 == _3105;
    assign _5610 = _1560[5:5];
    assign _5612 = _5610 == _3937;
    assign _5616 = _5612 & _5615;
    assign _5619 = _5616 & _5618;
    assign _5620 = _5619 ? _1490 : _5569;
    assign _5621 = _4180 ? _5620 : _5569;
    assign _189 = _5621;
    always @(posedge _377) begin
        if (_375)
            _5569 <= _1512;
        else
            _5569 <= _189;
    end
    assign _5570 = _5569[3:0];
    assign _5572 = _5570 < _5571;
    assign _5573 = _5572 ? _5570 : _5571;
    assign _5575 = { _1291,
                     _5573,
                     _1299 };
    assign _5565 = { _2812,
                     _1867 };
    assign _5576 = _5565 + _5575;
    assign _5577 = { _1512,
                     _5576 };
    assign _5578 = _5577 < _1850;
    assign _5647 = _5578 ? _3937 : g_len_known;
    assign _5629 = g_cnt_0[5:0];
    assign _5634 = _5629 == _5633;
    assign _5625 = g_cnt_0[15:6];
    assign _5627 = _5625 == _1303;
    assign _5623 = ~ _4902;
    assign _5622 = _1866[7:7];
    assign _5624 = _5622 & _5623;
    assign _5628 = _5624 & _5627;
    assign _5635 = _5628 & _5634;
    assign _5637 = _5635 ? _3937 : g_len_cap;
    assign _5638 = _1858 ? _5637 : g_len_cap;
    assign _5639 = _1836 ? _5638 : g_len_cap;
    assign _5640 = _4070 ? g_len_cap : _5639;
    assign _5641 = _1822 ? _5640 : g_len_cap;
    assign _5643 = g_len_cap ? _1291 : _5641;
    assign _5645 = _4022 ? _1291 : _5643;
    assign _190 = _5645;
    always @(posedge _377) begin
        if (_375)
            g_len_cap <= _1291;
        else
            g_len_cap <= _190;
    end
    assign _5648 = g_len_cap ? _5647 : g_len_known;
    assign _5650 = _4022 ? _1291 : _5648;
    assign _191 = _5650;
    always @(posedge _377) begin
        if (_375)
            g_len_known <= _1291;
        else
            g_len_known <= _191;
    end
    assign _1856 = g_len_known ? _1855 : _1850;
    assign _7030 = g_cnt_0 + _7377;
    assign _7031 = _1858 ? _7030 : _7028;
    assign _7032 = _1836 ? _7031 : _7028;
    assign _7005 = _4070 ? _7004 : _4061;
    assign _5468 = _5460[7:7];
    assign _5467 = _5460[6:6];
    assign _5466 = _5460[5:5];
    assign _5465 = _5460[4:4];
    assign _5464 = _5460[3:3];
    assign _5463 = _5460[2:2];
    assign _5462 = _5460[1:1];
    assign _5458 = _5450[7:7];
    assign _5457 = _5450[6:6];
    assign _5456 = _5450[5:5];
    assign _5455 = _5450[4:4];
    assign _5454 = _5450[3:3];
    assign _5453 = _5450[2:2];
    assign _5452 = _5450[1:1];
    assign _5654 = _2505 ? _2937 : _5653;
    assign _192 = _5654;
    always @(posedge _377) begin
        if (_375)
            _5653 <= _1512;
        else
            _5653 <= _192;
    end
    assign _193 = _5653;
    assign _5445 = ~ _1625;
    assign _5446 = _1887 & _5445;
    assign _5447 = _5446 ? _193 : _4689;
    assign _194 = _2500;
    assign _3924 = ~ _194;
    assign _6744 = _288 + _5021;
    assign _6742 = _288 - _5021;
    assign _6745 = _4494 ? _6744 : _6742;
    assign _3717 = _288 == _788;
    assign _4493 = ~ _3717;
    assign _4490 = ~ _3715;
    assign _5660 = _5657 ? _3937 : _1291;
    assign _195 = _5660;
    always @(posedge _377) begin
        if (_375)
            _4144 <= _1291;
        else
            _4144 <= _195;
    end
    assign _4491 = _4144 & _4490;
    assign _3712 = _2281 & _2022;
    assign _3713 = ~ _3712;
    assign _2318 = ~ g_rx_push_0;
    assign _2312 = g_bitpos + _3660;
    assign _2307 = ~ _2229;
    assign g_tx_bit = _2297 & _2305;
    assign _2308 = g_tx_bit & _2307;
    assign _2309 = _2308 & g_data_left;
    assign _2310 = _2265 | _2309;
    assign _2313 = _2310 ? _2312 : g_bitpos;
    assign _2315 = _2313 == _1299;
    assign _2316 = ~ _2315;
    assign _2277 = _2276 & _2022;
    assign _2317 = _2277 & _2316;
    assign _2319 = _2317 & _2318;
    always @(posedge _377) begin
        if (_375)
            _2322 <= _1291;
        else
            _2322 <= _2319;
    end
    assign _2270 = g_bitpos == _3696;
    assign _2257 = g_cnt[5:0];
    assign _2262 = _2257 < _2261;
    assign _2263 = ~ _2262;
    assign _2253 = g_cnt[15:6];
    assign _2255 = _2253 == _1303;
    assign _2256 = ~ _2255;
    assign _2264 = _2256 | _2263;
    assign _6727 = ~ _2024;
    assign _6728 = _2022 & _6727;
    assign _6729 = _6728 | _2283;
    assign _6732 = _6729 ? _1503 : _1504;
    assign _6720 = ~ _2305;
    assign _6721 = _2297 & _6720;
    assign _6722 = _815 | _6721;
    assign _6723 = _6722 | _6712;
    assign _6725 = _6723 ? _1504 : _6719;
    assign _6706 = g_run + _3660;
    assign _6703 = g_run + _3660;
    assign _6699 = vdd == g_last;
    assign _6697 = g_run == _1299;
    assign _6698 = ~ _6697;
    assign _6700 = _6698 & _6699;
    assign _6704 = _6700 ? _6703 : _3660;
    assign _6695 = _2220 == _1504;
    assign _6707 = _6695 ? _6706 : _6704;
    assign _6708 = _6707 == _2227;
    assign _6689 = g_run + _3660;
    assign _6685 = gnd == g_last;
    assign _6683 = g_run == _1299;
    assign _6684 = ~ _6683;
    assign _6686 = _6684 & _6685;
    assign _6690 = _6686 ? _6689 : _3660;
    assign _6681 = _2220 == _1504;
    assign _6692 = _6681 ? _1299 : _6690;
    assign _6693 = _6692 == _2227;
    assign _6709 = _4004 ? _6708 : _6693;
    assign _6710 = _2223 & _6709;
    assign _6711 = ~ _6710;
    assign _6677 = g_left == _5021;
    assign _6675 = g_left == _7794;
    assign _6678 = _5137 ? _6677 : _6675;
    assign _6670 = g_cnt + _7377;
    assign _6671 = _6670 == _2250;
    assign _6668 = g_cnt == _2250;
    assign _6672 = _2252 ? _6671 : _6668;
    assign _6666 = ~ _4013;
    assign _6667 = _2216 & _6666;
    assign _6673 = _6667 & _6672;
    assign _6679 = _6673 & _6678;
    assign _6712 = _6679 & _6711;
    assign _6714 = _6712 ? _1562 : _6665;
    assign _6716 = _4013 ? _2812 : _6714;
    assign _6662 = _2305 ? _6660 : _1562;
    assign _6656 = _2049 & _2047;
    assign _6658 = _6656 ? _1504 : g_mode;
    assign _6660 = _2285 ? _1504 : _6658;
    assign _6663 = _2297 ? _6662 : _6660;
    assign _5692 = _2305 ? _5691 : _5663;
    assign _5693 = _2297 ? _5692 : _5663;
    assign _196 = _5693;
    always @(posedge _377) begin
        if (_375)
            _5663 <= _1291;
        else
            _5663 <= _196;
    end
    assign _5705 = ~ _5691;
    assign _5703 = ~ f_lane0_out;
    assign _5704 = _5691 ? f_lane0_out : _5703;
    always @* begin
        case (_2050)
        0:
            _5706 <= _5691;
        1:
            _5706 <= _5704;
        2:
            _5706 <= _5705;
        default:
            _5706 <= _5691;
        endcase
    end
    assign _5707 = _2305 ? _5706 : _3937;
    assign _5708 = _2297 ? _5707 : f_lane0_out;
    assign _5700 = ~ _2296;
    assign _5697 = _2050 == _1504;
    assign _5694 = ~ _2022;
    assign _5695 = _2018 & _5694;
    assign _5698 = _5695 & _5697;
    assign _5699 = _5698 & _2215;
    assign _5701 = _5699 & _5700;
    assign _5709 = _5701 ? _5663 : _5708;
    assign _5711 = _3979 ? _3937 : _5709;
    assign _5713 = _2276 ? _3937 : _5711;
    assign _5715 = _3965 ? _3937 : _5713;
    assign _5717 = _3722 ? _3937 : _5715;
    assign _197 = _5717;
    always @(posedge _377) begin
        if (_375)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _197;
    end
    assign _3977 = _2040 == f_lane0_out;
    assign _3978 = ~ _3977;
    assign _2191 = _2185 == _1403;
    assign _2188 = _2106 == _2185;
    assign _2179 = _2067[15:2];
    assign _2180 = { _2812,
                     _2179 };
    assign _2176 = _2067[15:1];
    assign _2177 = { _1291,
                     _2176 };
    assign _2181 = _2177 + _2180;
    assign _2173 = _2067[15:1];
    assign _2174 = { _1291,
                     _2173 };
    assign _2171 = _2022 & _2052;
    assign _2182 = _2171 ? _2181 : _2174;
    always @(posedge _377) begin
        if (_375)
            _2185 <= _1403;
        else
            _2185 <= _2182;
    end
    assign _2186 = g_ph == _2185;
    assign _2170 = ~ _2169;
    assign _2187 = _2170 & _2186;
    assign _2162 = ~ g_hoff;
    assign _2139 = _2136[17:0];
    assign _2133 = _2073 + _2075;
    always @(posedge _377) begin
        if (_375)
            _2136 <= _1741;
        else
            _2136 <= _2133;
    end
    assign _2137 = _2136[18:18];
    assign _2138 = ~ _2137;
    assign _2140 = { _2138,
                     _2139 };
    assign _2131 = _2123[17:0];
    assign _2129 = _2123[18:18];
    assign _2130 = ~ _2129;
    assign _2132 = { _2130,
                     _2131 };
    assign _2141 = _2132 < _2140;
    assign _2126 = _2123[17:0];
    assign _2121 = ~ _2101;
    assign _2120 = ~ _2119;
    assign _2122 = _2120 & _2121;
    assign _2116 = { gnd,
                     g_ph };
    assign _2109 = g_ph == _1403;
    assign _2110 = { _2109,
                     _2109 };
    assign _2111 = { _2110,
                     _2110 };
    assign _2112 = { _2111,
                     _2111 };
    assign _2113 = { _2112,
                     _2112 };
    assign _2114 = { _2113,
                     _2109 };
    assign _2107 = { gnd,
                     _2106 };
    assign _2115 = _2107 | _2114;
    assign _2100 = ~ _2099;
    assign _6604 = ~ g_hoff;
    assign _6601 = _2049 & _2047;
    assign _6602 = _6601 & _2052;
    assign _6603 = _6602 ? _2099 : g_hoff;
    assign _2165 = _2149 < g_ph;
    assign _2166 = ~ _2165;
    assign _2106 = g_ph - _7377;
    assign _6587 = g_ph + _7377;
    assign _6588 = _2169 ? _6587 : g_ph;
    assign _6589 = _2163 ? _2106 : _6588;
    assign _6591 = _2055 ? _1403 : _6589;
    assign _6593 = _6591 + _7377;
    assign _5764 = _5760 == _1358;
    assign _5756 = { gnd,
                     _2067 };
    always @(posedge _377) begin
        if (_375)
            _5759 <= _1358;
        else
            _5759 <= _5756;
    end
    assign _5750 = { gnd,
                     _2067 };
    assign _5752 = _5750 - _5531;
    always @(posedge _377) begin
        if (_375)
            _5755 <= _1358;
        else
            _5755 <= _5752;
    end
    assign _5728 = _324[0:0];
    assign _5729 = ~ _5728;
    assign _5724 = _1560[4:0];
    assign _5726 = _5724 == _2979;
    assign _5721 = _1560[5:5];
    assign _5723 = _5721 == _1291;
    assign _5727 = _5723 & _5726;
    assign _5730 = _5727 & _5729;
    assign _5731 = _5730 ? _1490 : _5720;
    assign _5732 = _4180 ? _5731 : _5720;
    assign _198 = _5732;
    always @(posedge _377) begin
        if (_375)
            _5720 <= _1512;
        else
            _5720 <= _198;
    end
    assign _5768 = { gnd,
                     _5720 };
    assign _5770 = _5769[7:0];
    assign _5771 = _5766 ? _5770 : _5741;
    assign _5772 = _5738 ? _5771 : _5741;
    assign _5774 = _3965 ? _1512 : _5772;
    assign _199 = _5774;
    always @(posedge _377) begin
        if (_375)
            _5741 <= _1512;
        else
            _5741 <= _199;
    end
    assign _5767 = { gnd,
                     _5741 };
    assign _5769 = _5767 + _5768;
    assign _5775 = _5769[8:8];
    assign _5776 = _5766 ? _5775 : g_extra_0;
    assign _5777 = _5738 ? _5776 : g_extra_0;
    assign _5779 = _3965 ? _1291 : _5777;
    assign _200 = _5779;
    always @(posedge _377) begin
        if (_375)
            g_extra_0 <= _1291;
        else
            g_extra_0 <= _200;
    end
    assign _5760 = g_extra_0 ? _5759 : _5755;
    assign _5746 = { gnd,
                     g_ph };
    assign _5761 = _5746 == _5760;
    assign _5744 = ~ _2169;
    assign _5743 = ~ _2163;
    assign _5745 = _5743 & _5744;
    assign _5762 = _5745 & _5761;
    assign _5765 = _2055 ? _5764 : _5762;
    assign _5742 = ~ _2024;
    assign _5766 = _5742 & _5765;
    assign _6595 = _5766 ? _1403 : _6593;
    assign _5737 = ~ _2024;
    assign _6584 = ~ _2360;
    assign _6577 = _2479 ? _3937 : _2474;
    assign _3910 = ~ _3909;
    assign _3903 = g_bitpos == _1299;
    assign _2227 = _2219[4:2];
    assign _6554 = g_run + _3660;
    assign _6555 = _4004 ? _6554 : _1299;
    assign _6550 = g_run + _3660;
    assign _6546 = _4004 == g_last;
    assign _6544 = g_run == _1299;
    assign _6545 = ~ _6544;
    assign _6547 = _6545 & _6546;
    assign _6551 = _6547 ? _6550 : _3660;
    assign _6542 = _2220 == _1504;
    assign _6556 = _6542 ? _6555 : _6551;
    assign _6557 = _4013 ? _6540 : _6556;
    assign _6536 = g_run + _3660;
    assign _6537 = _5691 ? _6536 : _1299;
    assign _6532 = g_run + _3660;
    assign _6528 = _5691 == g_last;
    assign _6526 = g_run == _1299;
    assign _6527 = ~ _6526;
    assign _6529 = _6527 & _6528;
    assign _6533 = _6529 ? _6532 : _3660;
    assign _6524 = _2220 == _1504;
    assign _6538 = _6524 ? _6537 : _6533;
    assign _5799 = _5798 ? _5796 : g_lim_0;
    assign _5800 = g_len_cap_0 ? _5799 : g_lim_0;
    assign _201 = _5800;
    always @(posedge _377) begin
        if (_375)
            g_lim_0 <= _1512;
        else
            g_lim_0 <= _201;
    end
    assign _2249 = { _1512,
                     g_lim_0 };
    assign _5808 = _324[0:0];
    assign _5809 = ~ _5808;
    assign _5804 = _1560[4:0];
    assign _5806 = _5804 == _3087;
    assign _5801 = _1560[5:5];
    assign _5803 = _5801 == _1291;
    assign _5807 = _5803 & _5806;
    assign _5810 = _5807 & _5809;
    assign _5811 = _5810 ? _1490 : _2243;
    assign _5812 = _4180 ? _5811 : _2243;
    assign _202 = _5812;
    always @(posedge _377) begin
        if (_375)
            _2243 <= _1512;
        else
            _2243 <= _202;
    end
    assign _5820 = _324[0:0];
    assign _5821 = ~ _5820;
    assign _5816 = _1560[4:0];
    assign _5818 = _5816 == _3093;
    assign _5813 = _1560[5:5];
    assign _5815 = _5813 == _1291;
    assign _5819 = _5815 & _5818;
    assign _5822 = _5819 & _5821;
    assign _5823 = _5822 ? _1490 : _2240;
    assign _5824 = _4180 ? _5823 : _2240;
    assign _203 = _5824;
    always @(posedge _377) begin
        if (_375)
            _2240 <= _1512;
        else
            _2240 <= _203;
    end
    assign _2244 = { _2240,
                     _2243 };
    assign _5053 = g_sr_0[14:0];
    assign _5054 = { _5053,
                     _4004 };
    assign _5825 = _2230 ? _5054 : g_sr_0;
    assign _5826 = _4013 ? g_sr_0 : _5825;
    assign _5827 = _2216 ? _5826 : g_sr_0;
    assign _5829 = _3965 ? _1403 : _5827;
    assign _204 = _5829;
    always @(posedge _377) begin
        if (_375)
            g_sr_0 <= _1403;
        else
            g_sr_0 <= _204;
    end
    assign _5791 = g_sr_0[3:0];
    assign _5837 = _324[0:0];
    assign _5838 = ~ _5837;
    assign _5833 = _1560[4:0];
    assign _5835 = _5833 == _3105;
    assign _5830 = _1560[5:5];
    assign _5832 = _5830 == _1291;
    assign _5836 = _5832 & _5835;
    assign _5839 = _5836 & _5838;
    assign _5840 = _5839 ? _1490 : _5789;
    assign _5841 = _4180 ? _5840 : _5789;
    assign _205 = _5841;
    always @(posedge _377) begin
        if (_375)
            _5789 <= _1512;
        else
            _5789 <= _205;
    end
    assign _5790 = _5789[3:0];
    assign _5792 = _5790 < _5791;
    assign _5793 = _5792 ? _5790 : _5791;
    assign _5795 = { _1291,
                     _5793,
                     _1299 };
    assign _2261 = _2260[5:0];
    assign _5785 = { _2812,
                     _2261 };
    assign _5796 = _5785 + _5795;
    assign _5797 = { _1512,
                     _5796 };
    assign _5798 = _5797 < _2244;
    assign _5867 = _5798 ? _3937 : g_len_known_0;
    assign _5849 = g_cnt[5:0];
    assign _5854 = _5849 == _5853;
    assign _5845 = g_cnt[15:6];
    assign _5847 = _5845 == _1303;
    assign _5843 = ~ _5048;
    assign _5842 = _2260[7:7];
    assign _5844 = _5842 & _5843;
    assign _5848 = _5844 & _5847;
    assign _5855 = _5848 & _5854;
    assign _5857 = _5855 ? _3937 : g_len_cap_0;
    assign _5858 = _2252 ? _5857 : g_len_cap_0;
    assign _5859 = _2230 ? _5858 : g_len_cap_0;
    assign _5860 = _4013 ? g_len_cap_0 : _5859;
    assign _5861 = _2216 ? _5860 : g_len_cap_0;
    assign _5863 = g_len_cap_0 ? _1291 : _5861;
    assign _5865 = _3965 ? _1291 : _5863;
    assign _206 = _5865;
    always @(posedge _377) begin
        if (_375)
            g_len_cap_0 <= _1291;
        else
            g_len_cap_0 <= _206;
    end
    assign _5868 = g_len_cap_0 ? _5867 : g_len_known_0;
    assign _5870 = _3965 ? _1291 : _5868;
    assign _207 = _5870;
    always @(posedge _377) begin
        if (_375)
            g_len_known_0 <= _1291;
        else
            g_len_known_0 <= _207;
    end
    assign _2250 = g_len_known_0 ? _2249 : _2244;
    assign _6516 = g_cnt + _7377;
    assign _6517 = _2252 ? _6516 : _6514;
    assign _6518 = _2230 ? _6517 : _6514;
    assign _6491 = _4013 ? _6490 : _4004;
    assign _5688 = _5680[7:7];
    assign _5687 = _5680[6:6];
    assign _5686 = _5680[5:5];
    assign _5685 = _5680[4:4];
    assign _5684 = _5680[3:3];
    assign _5683 = _5680[2:2];
    assign _5682 = _5680[1:1];
    assign _5678 = _5670[7:7];
    assign _5677 = _5670[6:6];
    assign _5676 = _5670[5:5];
    assign _5675 = _5670[4:4];
    assign _5674 = _5670[3:3];
    assign _5673 = _5670[2:2];
    assign _5672 = _5670[1:1];
    assign _2936 = _350[127:120];
    assign _2935 = _350[119:112];
    assign _2934 = _350[111:104];
    assign _2933 = _350[103:96];
    assign _2932 = _350[95:88];
    assign _2931 = _350[87:80];
    assign _2930 = _350[79:72];
    assign _2929 = _350[71:64];
    assign _2928 = _350[63:56];
    assign _2927 = _350[55:48];
    assign _2926 = _350[47:40];
    assign _2925 = _350[39:32];
    assign _2924 = _350[31:24];
    assign _2923 = _350[23:16];
    assign _2922 = _350[15:8];
    assign _2921 = _350[7:0];
    always @* begin
        case (_1977)
        0:
            _2375 <= f_pkt_wa0;
        1:
            _2375 <= f_pkt_wa1;
        2:
            _2375 <= _2374;
        default:
            _2375 <= _2374;
        endcase
    end
    assign _2553 = f_pkt_addr0[11:0];
    assign _5871 = f_pkt_addr0[11:0];
    assign _5872 = f_pkt_acc0 ? _5871 : f_pkt_wa0;
    assign _208 = _5872;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wa0 <= _1519;
        else
            f_pkt_wa0 <= _208;
    end
    assign _2554 = f_pkt_tx_req0 ? _2553 : f_pkt_wa0;
    assign _2550 = f_pkt_addr1[11:0];
    assign _5873 = f_pkt_addr1[11:0];
    assign _5874 = f_pkt_acc1 ? _5873 : f_pkt_wa1;
    assign _209 = _5874;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wa1 <= _1519;
        else
            f_pkt_wa1 <= _209;
    end
    assign _2551 = f_pkt_tx_req1 ? _2550 : f_pkt_wa1;
    assign _1611 = ~ f_sweeping;
    assign _5900 = 12'b000000000001;
    assign _5901 = _5884 + _5900;
    assign _5902 = _5899 ? _5901 : _5890;
    assign _5903 = _4088 ? _5902 : _5890;
    assign _5889 = _5887 + _5900;
    assign _5890 = _5881 ? _5889 : _5884;
    assign _5904 = _4083 ? _5903 : _5890;
    assign _210 = _5904;
    always @(posedge _377) begin
        if (_375)
            _5884 <= _1519;
        else
            _5884 <= _210;
    end
    assign _5908 = _5899 ? _5884 : _5907;
    assign _5909 = _4088 ? _5908 : _5907;
    assign _5885 = _1560[15:8];
    assign _5886 = { _5885,
                     _1490 };
    assign _5887 = _5886[11:0];
    assign _5905 = _1560[11:0];
    assign _5906 = _1585 ? _5905 : _1598;
    assign _5907 = _5881 ? _5887 : _5906;
    assign _5910 = _4083 ? _5909 : _5907;
    assign _211 = _5910;
    always @(posedge _377) begin
        if (_375)
            _1598 <= _1519;
        else
            _1598 <= _211;
    end
    assign _1599 = { gnd,
                     _1598 };
    assign _1605 = _1599 < _1604;
    assign _1606 = _1595 & _1605;
    assign _5914 = ~ _5913;
    assign _5915 = f_pkt_gh & _5914;
    assign _212 = _5915;
    always @(posedge _377) begin
        if (_375)
            _2914 <= _1291;
        else
            _2914 <= _212;
    end
    assign _5929 = _1977 == _1504;
    assign _5930 = f_rmw_go & _5929;
    assign _5921 = _5899 ? _1291 : _5919;
    assign _5922 = _4088 ? _5921 : _5919;
    assign _5917 = _1585 ? _3937 : _1595;
    assign _5919 = _5881 ? _1291 : _5917;
    assign _5923 = _4083 ? _5922 : _5919;
    assign _213 = _5923;
    always @(posedge _377) begin
        if (_375)
            _1595 <= _1291;
        else
            _1595 <= _213;
    end
    assign _5924 = _1612 ? _1595 : _5913;
    assign _214 = _5924;
    always @(posedge _377) begin
        if (_375)
            _5913 <= _1291;
        else
            _5913 <= _214;
    end
    assign _5926 = ~ _5913;
    assign _2517 = f_pkt_tx_req1 | _2510;
    assign _2518 = ~ _2517;
    assign _2514 = f_pkt_tx_req0 | _2484;
    assign _2515 = ~ _2514;
    assign _2516 = _2463 & _2515;
    assign _2519 = _2516 & _2518;
    assign f_pkt_gh = _2519 & _2522;
    assign _5927 = f_pkt_gh & _5926;
    assign _5931 = _5927 | _5930;
    assign _5933 = _5931 ? _1291 : _2522;
    assign _5935 = _1612 ? _3937 : _5933;
    assign _5937 = f_spec_we ? _1291 : _5935;
    assign _215 = _5937;
    always @(posedge _377) begin
        if (_375)
            _2522 <= _1291;
        else
            _2522 <= _215;
    end
    assign _5938 = _2522 | _2914;
    assign _216 = _5938;
    assign _1607 = _216 | _1606;
    assign _1608 = _1592 & _1607;
    assign _1609 = ~ _1608;
    assign _5942 = _1466 ? _1291 : _5940;
    assign _5943 = _4088 ? _5942 : _5940;
    assign _5940 = _5881 ? _3937 : _5897;
    assign _5944 = _4083 ? _5943 : _5940;
    assign _217 = _5944;
    always @(posedge _377) begin
        if (_375)
            _5897 <= _1291;
        else
            _5897 <= _217;
    end
    assign _5898 = ~ _5897;
    assign _5893 = _1474 == _3696;
    assign _5891 = _1466 & _1471;
    assign _5894 = _5891 & _5893;
    assign _5899 = _5894 & _5898;
    assign _5951 = _5899 ? _3937 : _5949;
    assign _5952 = _4088 ? _5951 : _5949;
    assign _1584 = _1474 == _3696;
    assign _1585 = _1473 & _1584;
    assign _5947 = _1585 ? _3937 : _1291;
    assign _5880 = _1474 == _3696;
    assign _5876 = _1464 == _1504;
    assign _5877 = _1461 & _5876;
    assign _5878 = _5877 & _1471;
    assign _5881 = _5878 & _5880;
    assign _5949 = _5881 ? _3937 : _5947;
    assign _5953 = _4083 ? _5952 : _5949;
    assign _218 = _5953;
    always @(posedge _377) begin
        if (_375)
            _1592 <= _1291;
        else
            _1592 <= _218;
    end
    assign _1610 = _1592 & _1609;
    assign _1612 = _1610 & _1611;
    assign _5954 = _1612 ? _1598 : _2374;
    assign _219 = _5954;
    always @(posedge _377) begin
        if (_375)
            _2374 <= _1519;
        else
            _2374 <= _219;
    end
    assign _2509 = _1887 & _1625;
    assign _2510 = _2509 & f_pkt_wv1;
    assign _2006 = f_pkt_addr1 < _1604;
    assign _2007 = ~ _2006;
    assign _2001 = { gnd,
                     _1985 };
    assign _5962 = _324[1:1];
    assign _5963 = ~ _5962;
    assign _5958 = _1560[4:0];
    assign _5960 = _5958 == _3111;
    assign _5955 = _1560[5:5];
    assign _5957 = _5955 == _3937;
    assign _5961 = _5957 & _5960;
    assign _5964 = _5961 & _5963;
    assign _5965 = _5964 ? _1490 : _1997;
    assign _5966 = _4180 ? _5965 : _1997;
    assign _220 = _5966;
    always @(posedge _377) begin
        if (_375)
            _1997 <= _1512;
        else
            _1997 <= _220;
    end
    assign _5974 = _324[1:1];
    assign _5975 = ~ _5974;
    assign _5970 = _1560[4:0];
    assign _5972 = _5970 == _3117;
    assign _5967 = _1560[5:5];
    assign _5969 = _5967 == _3937;
    assign _5973 = _5969 & _5972;
    assign _5976 = _5973 & _5975;
    assign _5977 = _5976 ? _1490 : _1994;
    assign _5978 = _4180 ? _5977 : _1994;
    assign _221 = _5978;
    always @(posedge _377) begin
        if (_375)
            _1994 <= _1512;
        else
            _1994 <= _221;
    end
    assign _1998 = { _1994,
                     _1997 };
    assign _1999 = _1998[11:0];
    assign _2000 = { gnd,
                     _1999 };
    assign f_pkt_addr1 = _2000 + _2001;
    assign _2003 = f_pkt_addr1[12:12];
    assign _2004 = ~ _2003;
    assign _5986 = _324[1:1];
    assign _5987 = ~ _5986;
    assign _5982 = _1560[4:0];
    assign _5984 = _5982 == _3123;
    assign _5979 = _1560[5:5];
    assign _5981 = _5979 == _3937;
    assign _5985 = _5981 & _5984;
    assign _5988 = _5985 & _5987;
    assign _5989 = _5988 ? _1490 : _1988;
    assign _5990 = _4180 ? _5989 : _1988;
    assign _222 = _5990;
    always @(posedge _377) begin
        if (_375)
            _1988 <= _1512;
        else
            _1988 <= _222;
    end
    assign _1989 = { _1886,
                     _1988 };
    assign _1990 = _1989[11:0];
    assign _6004 = _1985 + _5900;
    assign _6001 = _1985 + _5900;
    assign _5999 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6002 = _5999 ? _6001 : _1985;
    assign _1979 = _1977 == _1503;
    assign f_pkt_wr1 = f_rmw_go & _1979;
    assign _5992 = f_pkt_wr1 ? _1291 : f_pkt_wv1;
    assign _5994 = f_pkt_acc1 ? _3937 : _5992;
    assign _5996 = f_spec_we ? _1291 : _5994;
    assign _223 = _5996;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wv1 <= _1291;
        else
            f_pkt_wv1 <= _223;
    end
    assign _1935 = ~ f_pkt_wv1;
    assign _1981 = _1935 | f_pkt_wr1;
    assign _1930 = _1887 & _1625;
    assign f_pkt_push1 = _1929 & _1930;
    assign _1982 = f_pkt_push1 & _1981;
    assign f_pkt_acc1 = _1982 & _2008;
    assign _6005 = f_pkt_acc1 ? _6004 : _6002;
    assign _6007 = _5998 ? _1519 : _6005;
    assign _224 = _6007;
    always @(posedge _377) begin
        if (_375)
            _1985 <= _1519;
        else
            _1985 <= _224;
    end
    assign _1991 = _1985 < _1990;
    assign _2005 = _1991 & _2004;
    assign _2008 = _2005 & _2007;
    assign _6014 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6016 = _5998 ? _1291 : _6014;
    assign _6018 = _6013 ? _1291 : _6016;
    assign _225 = _6018;
    always @(posedge _377) begin
        if (_375)
            _2505 <= _1291;
        else
            _2505 <= _225;
    end
    assign _2506 = ~ _2505;
    assign _2501 = ~ _2500;
    assign _6020 = _5998 ? _3937 : _2494;
    assign _6022 = _6013 ? _1291 : _6020;
    assign _226 = _6022;
    always @(posedge _377) begin
        if (_375)
            _2494 <= _1291;
        else
            _2494 <= _226;
    end
    assign _2490 = ~ _1625;
    assign _2491 = _1887 & _2490;
    assign _2495 = _2491 & _2494;
    assign _2497 = _2495 & _2496;
    assign _2502 = _2497 & _2501;
    assign _2507 = _2502 & _2506;
    assign f_pkt_tx_req1 = _2507 & _2008;
    assign _2511 = f_pkt_tx_req1 | _2510;
    assign _6074 = f_pkt_wr0 ? _1291 : f_pkt_wv0;
    assign _2358 = f_pkt_addr0 < _1604;
    assign _2359 = ~ _2358;
    assign _2353 = { gnd,
                     _2337 };
    assign _6030 = _324[0:0];
    assign _6031 = ~ _6030;
    assign _6026 = _1560[4:0];
    assign _6028 = _6026 == _3111;
    assign _6023 = _1560[5:5];
    assign _6025 = _6023 == _1291;
    assign _6029 = _6025 & _6028;
    assign _6032 = _6029 & _6031;
    assign _6033 = _6032 ? _1490 : _2349;
    assign _6034 = _4180 ? _6033 : _2349;
    assign _227 = _6034;
    always @(posedge _377) begin
        if (_375)
            _2349 <= _1512;
        else
            _2349 <= _227;
    end
    assign _6042 = _324[0:0];
    assign _6043 = ~ _6042;
    assign _6038 = _1560[4:0];
    assign _6040 = _6038 == _3117;
    assign _6035 = _1560[5:5];
    assign _6037 = _6035 == _1291;
    assign _6041 = _6037 & _6040;
    assign _6044 = _6041 & _6043;
    assign _6045 = _6044 ? _1490 : _2346;
    assign _6046 = _4180 ? _6045 : _2346;
    assign _228 = _6046;
    always @(posedge _377) begin
        if (_375)
            _2346 <= _1512;
        else
            _2346 <= _228;
    end
    assign _2350 = { _2346,
                     _2349 };
    assign _2351 = _2350[11:0];
    assign _2352 = { gnd,
                     _2351 };
    assign f_pkt_addr0 = _2352 + _2353;
    assign _2355 = f_pkt_addr0[12:12];
    assign _2356 = ~ _2355;
    assign _6054 = _324[0:0];
    assign _6055 = ~ _6054;
    assign _6050 = _1560[4:0];
    assign _6052 = _6050 == _3123;
    assign _6047 = _1560[5:5];
    assign _6049 = _6047 == _1291;
    assign _6053 = _6049 & _6052;
    assign _6056 = _6053 & _6055;
    assign _6057 = _6056 ? _1490 : _2340;
    assign _6058 = _4180 ? _6057 : _2340;
    assign _229 = _6058;
    always @(posedge _377) begin
        if (_375)
            _2340 <= _1512;
        else
            _2340 <= _229;
    end
    assign _2341 = { _2280,
                     _2340 };
    assign _2342 = _2341[11:0];
    assign _6064 = _2337 + _5900;
    assign _6061 = _2337 + _5900;
    assign _6059 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6062 = _6059 ? _6061 : _2337;
    assign _6065 = f_pkt_acc0 ? _6064 : _6062;
    assign _6067 = _5436 ? _1519 : _6065;
    assign _230 = _6067;
    always @(posedge _377) begin
        if (_375)
            _2337 <= _1519;
        else
            _2337 <= _230;
    end
    assign _2343 = _2337 < _2342;
    assign _2357 = _2343 & _2356;
    assign _2360 = _2357 & _2359;
    assign _6070 = f_pkt_g1 ? _1503 : _1504;
    assign _6072 = f_pkt_g0 ? _2812 : _6070;
    assign _231 = _6072;
    always @(posedge _377) begin
        if (_375)
            _1977 <= _2812;
        else
            _1977 <= _231;
    end
    assign _2331 = _1977 == _2812;
    assign f_pkt_wr0 = f_rmw_go & _2331;
    assign _2329 = ~ f_pkt_wv0;
    assign _2333 = _2329 | f_pkt_wr0;
    assign _2324 = _2281 & _2022;
    assign f_pkt_push0 = _2323 & _2324;
    assign _2334 = f_pkt_push0 & _2333;
    assign f_pkt_acc0 = _2334 & _2360;
    assign _6076 = f_pkt_acc0 ? _3937 : _6074;
    assign _6078 = f_spec_we ? _1291 : _6076;
    assign _232 = _6078;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wv0 <= _1291;
        else
            f_pkt_wv0 <= _232;
    end
    assign _2483 = _2281 & _2022;
    assign _2484 = _2483 & f_pkt_wv0;
    assign _2487 = f_pkt_tx_req0 | _2484;
    assign _2488 = ~ _2487;
    assign _2489 = _2463 & _2488;
    assign f_pkt_g1 = _2489 & _2511;
    assign _2552 = f_pkt_g1 ? _2551 : _2374;
    assign _2555 = f_pkt_g0 ? _2554 : _2552;
    assign _1973 = ~ _1972;
    assign f_rmw_go = _1938 & _1973;
    assign _2556 = f_rmw_go ? _2375 : _2555;
    assign _6079 = _2556[3:0];
    assign _233 = _6079;
    always @(posedge _377) begin
        if (_375)
            _2920 <= _2453;
        else
            _2920 <= _233;
    end
    always @* begin
        case (_2920)
        0:
            _2937 <= _2921;
        1:
            _2937 <= _2922;
        2:
            _2937 <= _2923;
        3:
            _2937 <= _2924;
        4:
            _2937 <= _2925;
        5:
            _2937 <= _2926;
        6:
            _2937 <= _2927;
        7:
            _2937 <= _2928;
        8:
            _2937 <= _2929;
        9:
            _2937 <= _2930;
        10:
            _2937 <= _2931;
        11:
            _2937 <= _2932;
        12:
            _2937 <= _2933;
        13:
            _2937 <= _2934;
        14:
            _2937 <= _2935;
        default:
            _2937 <= _2936;
        endcase
    end
    assign _6080 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6082 = _5436 ? _1291 : _6080;
    assign _6084 = _5434 ? _1291 : _6082;
    assign _234 = _6084;
    always @(posedge _377) begin
        if (_375)
            _2479 <= _1291;
        else
            _2479 <= _234;
    end
    assign _6088 = _2479 ? _2937 : _6087;
    assign _235 = _6088;
    always @(posedge _377) begin
        if (_375)
            _6087 <= _1512;
        else
            _6087 <= _235;
    end
    assign _236 = _6087;
    assign _4685 = _4497 == _3153;
    assign _4686 = _4494 & _4685;
    always @(posedge _377) begin
        if (_375)
            _4687 <= _522;
        else
            if (_4686)
                _4687 <= _4487;
    end
    assign _4679 = _4497 == _3147;
    assign _4680 = _4494 & _4679;
    always @(posedge _377) begin
        if (_375)
            _4681 <= _522;
        else
            if (_4680)
                _4681 <= _4487;
    end
    assign _4673 = _4497 == _3141;
    assign _4674 = _4494 & _4673;
    always @(posedge _377) begin
        if (_375)
            _4675 <= _522;
        else
            if (_4674)
                _4675 <= _4487;
    end
    assign _4667 = _4497 == _3135;
    assign _4668 = _4494 & _4667;
    always @(posedge _377) begin
        if (_375)
            _4669 <= _522;
        else
            if (_4668)
                _4669 <= _4487;
    end
    assign _4661 = _4497 == _3129;
    assign _4662 = _4494 & _4661;
    always @(posedge _377) begin
        if (_375)
            _4663 <= _522;
        else
            if (_4662)
                _4663 <= _4487;
    end
    assign _4655 = _4497 == _3123;
    assign _4656 = _4494 & _4655;
    always @(posedge _377) begin
        if (_375)
            _4657 <= _522;
        else
            if (_4656)
                _4657 <= _4487;
    end
    assign _4649 = _4497 == _3117;
    assign _4650 = _4494 & _4649;
    always @(posedge _377) begin
        if (_375)
            _4651 <= _522;
        else
            if (_4650)
                _4651 <= _4487;
    end
    assign _4643 = _4497 == _3111;
    assign _4644 = _4494 & _4643;
    always @(posedge _377) begin
        if (_375)
            _4645 <= _522;
        else
            if (_4644)
                _4645 <= _4487;
    end
    assign _4637 = _4497 == _3105;
    assign _4638 = _4494 & _4637;
    always @(posedge _377) begin
        if (_375)
            _4639 <= _522;
        else
            if (_4638)
                _4639 <= _4487;
    end
    assign _4631 = _4497 == _3099;
    assign _4632 = _4494 & _4631;
    always @(posedge _377) begin
        if (_375)
            _4633 <= _522;
        else
            if (_4632)
                _4633 <= _4487;
    end
    assign _4625 = _4497 == _3093;
    assign _4626 = _4494 & _4625;
    always @(posedge _377) begin
        if (_375)
            _4627 <= _522;
        else
            if (_4626)
                _4627 <= _4487;
    end
    assign _4619 = _4497 == _3087;
    assign _4620 = _4494 & _4619;
    always @(posedge _377) begin
        if (_375)
            _4621 <= _522;
        else
            if (_4620)
                _4621 <= _4487;
    end
    assign _4613 = _4497 == _3081;
    assign _4614 = _4494 & _4613;
    always @(posedge _377) begin
        if (_375)
            _4615 <= _522;
        else
            if (_4614)
                _4615 <= _4487;
    end
    assign _4607 = _4497 == _3075;
    assign _4608 = _4494 & _4607;
    always @(posedge _377) begin
        if (_375)
            _4609 <= _522;
        else
            if (_4608)
                _4609 <= _4487;
    end
    assign _4601 = _4497 == _3069;
    assign _4602 = _4494 & _4601;
    always @(posedge _377) begin
        if (_375)
            _4603 <= _522;
        else
            if (_4602)
                _4603 <= _4487;
    end
    assign _4595 = _4497 == _3063;
    assign _4596 = _4494 & _4595;
    always @(posedge _377) begin
        if (_375)
            _4597 <= _522;
        else
            if (_4596)
                _4597 <= _4487;
    end
    assign _4589 = _4497 == _3057;
    assign _4590 = _4494 & _4589;
    always @(posedge _377) begin
        if (_375)
            _4591 <= _522;
        else
            if (_4590)
                _4591 <= _4487;
    end
    assign _4583 = _4497 == _3051;
    assign _4584 = _4494 & _4583;
    always @(posedge _377) begin
        if (_375)
            _4585 <= _522;
        else
            if (_4584)
                _4585 <= _4487;
    end
    assign _4577 = _4497 == _3045;
    assign _4578 = _4494 & _4577;
    always @(posedge _377) begin
        if (_375)
            _4579 <= _522;
        else
            if (_4578)
                _4579 <= _4487;
    end
    assign _4571 = _4497 == _3039;
    assign _4572 = _4494 & _4571;
    always @(posedge _377) begin
        if (_375)
            _4573 <= _522;
        else
            if (_4572)
                _4573 <= _4487;
    end
    assign _4565 = _4497 == _3033;
    assign _4566 = _4494 & _4565;
    always @(posedge _377) begin
        if (_375)
            _4567 <= _522;
        else
            if (_4566)
                _4567 <= _4487;
    end
    assign _4559 = _4497 == _3027;
    assign _4560 = _4494 & _4559;
    always @(posedge _377) begin
        if (_375)
            _4561 <= _522;
        else
            if (_4560)
                _4561 <= _4487;
    end
    assign _4553 = _4497 == _3021;
    assign _4554 = _4494 & _4553;
    always @(posedge _377) begin
        if (_375)
            _4555 <= _522;
        else
            if (_4554)
                _4555 <= _4487;
    end
    assign _4547 = _4497 == _3015;
    assign _4548 = _4494 & _4547;
    always @(posedge _377) begin
        if (_375)
            _4549 <= _522;
        else
            if (_4548)
                _4549 <= _4487;
    end
    assign _4541 = _4497 == _3009;
    assign _4542 = _4494 & _4541;
    always @(posedge _377) begin
        if (_375)
            _4543 <= _522;
        else
            if (_4542)
                _4543 <= _4487;
    end
    assign _4535 = _4497 == _3003;
    assign _4536 = _4494 & _4535;
    always @(posedge _377) begin
        if (_375)
            _4537 <= _522;
        else
            if (_4536)
                _4537 <= _4487;
    end
    assign _4529 = _4497 == _2997;
    assign _4530 = _4494 & _4529;
    always @(posedge _377) begin
        if (_375)
            _4531 <= _522;
        else
            if (_4530)
                _4531 <= _4487;
    end
    assign _4523 = _4497 == _2991;
    assign _4524 = _4494 & _4523;
    always @(posedge _377) begin
        if (_375)
            _4525 <= _522;
        else
            if (_4524)
                _4525 <= _4487;
    end
    assign _4517 = _4497 == _2985;
    assign _4518 = _4494 & _4517;
    always @(posedge _377) begin
        if (_375)
            _4519 <= _522;
        else
            if (_4518)
                _4519 <= _4487;
    end
    assign _4511 = _4497 == _2979;
    assign _4512 = _4494 & _4511;
    always @(posedge _377) begin
        if (_375)
            _4513 <= _522;
        else
            if (_4512)
                _4513 <= _4487;
    end
    assign _4505 = _4497 == _2973;
    assign _4506 = _4494 & _4505;
    always @(posedge _377) begin
        if (_375)
            _4507 <= _522;
        else
            if (_4506)
                _4507 <= _4487;
    end
    assign _6090 = _4497 + _2973;
    assign _6091 = _4494 ? _6090 : _4497;
    assign _237 = _6091;
    always @(posedge _377) begin
        if (_375)
            _4497 <= _2967;
        else
            _4497 <= _237;
    end
    assign _4499 = _4497 == _2967;
    assign _4500 = _4494 & _4499;
    assign _6099 = _6098 ? g_byte_0 : _6096;
    assign _6097 = _6093 ? g_byte_0 : _6096;
    assign _6100 = _3757 ? _6099 : _6097;
    assign _238 = _6100;
    always @(posedge _377) begin
        if (_375)
            _6096 <= _1512;
        else
            _6096 <= _238;
    end
    assign _6223 = _3750 ? _6096 : g_byte_0;
    assign _6108 = _6107 ? f_eng_d : _6105;
    assign _6106 = _6102 ? f_eng_d : _6105;
    assign _6109 = _3819 ? _6108 : _6106;
    assign _6110 = _245 ? _6105 : _6109;
    assign _239 = _6110;
    always @(posedge _377) begin
        if (_375)
            _6105 <= _1512;
        else
            _6105 <= _239;
    end
    assign _4467 = f_rx_sr[0:0];
    assign _4469 = { _4467,
                     _1499 };
    assign _4465 = f_rx_sr[7:7];
    assign _4466 = { _1499,
                     _4465 };
    assign _4470 = f_rx_msb ? _4469 : _4466;
    assign _4460 = f_rx_sr[1:0];
    assign _4462 = { _4460,
                     _7794 };
    assign _4458 = f_rx_sr[7:6];
    assign _4459 = { _7794,
                     _4458 };
    assign _4463 = f_rx_msb ? _4462 : _4459;
    assign _4453 = f_rx_sr[2:0];
    assign _4455 = { _4453,
                     _2967 };
    assign _4451 = f_rx_sr[7:5];
    assign _4452 = { _2967,
                     _4451 };
    assign _4456 = f_rx_msb ? _4455 : _4452;
    assign _4446 = f_rx_sr[3:0];
    assign _4448 = { _4446,
                     _2453 };
    assign _4444 = f_rx_sr[7:4];
    assign _4445 = { _2453,
                     _4444 };
    assign _4449 = f_rx_msb ? _4448 : _4445;
    assign _4439 = f_rx_sr[4:0];
    assign _4441 = { _4439,
                     _1299 };
    assign _4437 = f_rx_sr[7:3];
    assign _4438 = { _1299,
                     _4437 };
    assign _4442 = f_rx_msb ? _4441 : _4438;
    assign _4432 = f_rx_sr[5:0];
    assign _4434 = { _4432,
                     _2812 };
    assign _4430 = f_rx_sr[7:2];
    assign _4431 = { _2812,
                     _4430 };
    assign _4435 = f_rx_msb ? _4434 : _4431;
    assign _4425 = f_rx_sr[6:0];
    assign _4427 = { _4425,
                     _1291 };
    assign _4423 = f_rx_sr[7:1];
    assign _4424 = { _1291,
                     _4423 };
    assign _4428 = f_rx_msb ? _4427 : _4424;
    assign _6114 = f_a_rx_op == _1504;
    assign _6116 = _6114 ? _3937 : f_rx_msb;
    assign _6112 = f_a_rx_op == _1503;
    assign _6118 = _6112 ? _1291 : _6116;
    assign _6119 = f_act_en ? _6118 : f_rx_msb;
    assign _240 = _6119;
    always @(posedge _377) begin
        if (_375)
            f_rx_msb <= _1291;
        else
            f_rx_msb <= _240;
    end
    assign _4421 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4416 = _2413 - f_rx_n;
    assign _4417 = _4416[2:0];
    always @* begin
        case (_4417)
        0:
            _4471 <= _4421;
        1:
            _4471 <= _4428;
        2:
            _4471 <= _4435;
        3:
            _4471 <= _4442;
        4:
            _4471 <= _4449;
        5:
            _4471 <= _4456;
        6:
            _4471 <= _4463;
        default:
            _4471 <= _4470;
        endcase
    end
    assign _6166 = _6148[3:0];
    assign _6165 = f_rx_sr[3:0];
    assign _6167 = { _6165,
                     _6166 };
    assign _6163 = _6148[1:0];
    assign _6162 = f_rx_sr[5:0];
    assign _6164 = { _6162,
                     _6163 };
    assign _6160 = _6148[0:0];
    assign _6159 = f_rx_sr[6:0];
    assign _6161 = { _6159,
                     _6160 };
    always @* begin
        case (_6127)
        0:
            _6168 <= _6161;
        1:
            _6168 <= _6164;
        2:
            _6168 <= _6167;
        default:
            _6168 <= _6148;
        endcase
    end
    assign _6156 = f_rx_sr[7:4];
    assign _6155 = _6148[3:0];
    assign _6157 = { _6155,
                     _6156 };
    assign _6153 = f_rx_sr[7:2];
    assign _6152 = _6148[1:0];
    assign _6154 = { _6152,
                     _6153 };
    assign _6150 = f_rx_sr[7:1];
    always @* begin
        case (_6127)
        0:
            _6147 <= _2669;
        1:
            _6147 <= _2670;
        2:
            _6147 <= _2671;
        default:
            _6147 <= _1510;
        endcase
    end
    assign _6140 = _6138[7:4];
    assign _6141 = { _2453,
                     _6140 };
    assign _6136 = _6134[7:2];
    assign _6137 = { _2812,
                     _6136 };
    assign _6132 = _407[7:1];
    assign _6133 = { _1291,
                     _6132 };
    assign _6130 = f_w_rx_pin[0:0];
    assign _6134 = _6130 ? _6133 : _407;
    assign _6129 = f_w_rx_pin[1:1];
    assign _6138 = _6129 ? _6137 : _6134;
    assign _6128 = f_w_rx_pin[2:2];
    assign _6142 = _6128 ? _6141 : _6138;
    assign _6148 = _6142 & _6147;
    assign _6149 = _6148[0:0];
    assign _6151 = { _6149,
                     _6150 };
    always @* begin
        case (_6127)
        0:
            _6158 <= _6151;
        1:
            _6158 <= _6154;
        2:
            _6158 <= _6157;
        default:
            _6158 <= _6148;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6169 <= f_rx_sr;
        1:
            _6169 <= _6158;
        2:
            _6169 <= _6168;
        default:
            _6169 <= f_rx_sr;
        endcase
    end
    assign _6170 = f_act_en ? _6169 : f_rx_sr;
    assign _241 = _6170;
    always @(posedge _377) begin
        if (_375)
            f_rx_sr <= _1512;
        else
            f_rx_sr <= _241;
    end
    assign _4472 = f_partial ? _4471 : f_rx_sr;
    always @(posedge _377) begin
        if (_375)
            f_eng_d <= _1512;
        else
            f_eng_d <= _4472;
    end
    assign _6107 = f_eng_wait & f_eng_push;
    assign _6213 = _6107 ? f_eng_wait : _1291;
    assign _6101 = ~ f_eng_wait;
    assign _6102 = _6101 & f_eng_push;
    assign _6211 = _6102 ? _3937 : f_eng_wait;
    assign _6200 = _6198[3:0];
    assign _6126 = _6122[4:3];
    assign _6183 = _1490[4:0];
    assign _6179 = _1560[3:0];
    assign _6181 = _6179 == _2393;
    assign _6176 = _1560[4:4];
    assign _6177 = ~ _6176;
    assign _6174 = _1560[5:5];
    assign _6172 = _1474 == _1299;
    assign _6173 = _1473 & _6172;
    assign _6175 = _6173 & _6174;
    assign _6178 = _6175 & _6177;
    assign _6182 = _6178 & _6181;
    assign _6184 = _6182 ? _6183 : _6122;
    assign _242 = _6184;
    always @(posedge _377) begin
        if (_375)
            _6122 <= _2967;
        else
            _6122 <= _242;
    end
    assign _6123 = _6122[2:0];
    assign _6124 = f_w_rx_pin == _6123;
    assign _6127 = _6124 ? _6126 : _2812;
    always @* begin
        case (_6127)
        0:
            _6197 <= _2973;
        1:
            _6197 <= _2979;
        2:
            _6197 <= _2991;
        default:
            _6197 <= _3015;
        endcase
    end
    assign _6192 = { gnd,
                     f_rx_n };
    assign _6198 = _6192 + _6197;
    assign _6199 = _3015 < _6198;
    assign _6202 = _6199 ? _2413 : _6200;
    assign _6188 = f_a_rx_op == _1562;
    assign _6190 = _6188 ? _2453 : f_rx_n;
    assign _6186 = f_a_rx_op == _1504;
    assign _6203 = _6186 ? _6202 : _6190;
    assign _6185 = f_a_rx_op == _1503;
    assign _6204 = _6185 ? _6202 : _6203;
    assign _6205 = f_act_en ? _6204 : f_rx_n;
    assign _243 = _6205;
    always @(posedge _377) begin
        if (_375)
            f_rx_n <= _2453;
        else
            f_rx_n <= _243;
    end
    assign _3806 = f_rx_n == _2453;
    assign _3807 = ~ _3806;
    assign _2665 = _926[102:100];
    assign _2664 = _920[102:100];
    assign _2663 = _914[102:100];
    assign _2662 = _400[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2662;
        1:
            f_w_rx_pin <= _2663;
        2:
            f_w_rx_pin <= _2664;
        default:
            f_w_rx_pin <= _2665;
        endcase
    end
    assign _3799 = f_w_rx_pin[0:0];
    assign _3798 = ~ f_entry_now;
    assign f_partial = _3798 & _3799;
    assign _3801 = ~ f_partial;
    assign _3808 = _3801 | _3807;
    assign _2657 = _926[97:96];
    assign _2656 = _920[97:96];
    assign _2655 = _914[97:96];
    assign _2654 = _400[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2654;
        1:
            f_w_rx_op <= _2655;
        2:
            f_w_rx_op <= _2656;
        default:
            f_w_rx_op <= _2657;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2812 : f_w_rx_op;
    assign _3796 = f_a_rx_op == _1562;
    assign _3797 = f_act_en & _3796;
    assign _3809 = _3797 & _3808;
    always @(posedge _377) begin
        if (_375)
            f_eng_push <= _1291;
        else
            f_eng_push <= _3809;
    end
    assign _3818 = f_eng_wait | f_eng_push;
    assign _3815 = _3750 | _3753;
    assign _3816 = ~ _3815;
    assign _3814 = ~ _3714;
    assign _3817 = _3814 & _3816;
    assign _3819 = _3817 & _3818;
    assign _6214 = _3819 ? _6213 : _6211;
    assign _5209 = _1423[6:6];
    always @(posedge _377) begin
        if (_375)
            _6208 <= _1291;
        else
            _6208 <= f_viol_now;
    end
    assign _244 = _6208;
    assign _6209 = _244 & _5209;
    assign _245 = _6209;
    assign _6216 = _245 ? _1291 : _6214;
    assign _246 = _6216;
    always @(posedge _377) begin
        if (_375)
            f_eng_wait <= _1291;
        else
            f_eng_wait <= _246;
    end
    assign _6222 = f_eng_wait ? _6105 : f_eng_d;
    assign _6098 = _3750 & _3753;
    assign _6220 = _6098 ? _3750 : _1291;
    assign _3751 = _1887 & _1625;
    assign _3752 = ~ _3751;
    assign _1924 = ~ g_rx_push;
    assign _1918 = g_bitpos_0 + _3660;
    assign _1913 = ~ _1835;
    assign g_tx_bit_0 = _1903 & _1911;
    assign _1914 = g_tx_bit_0 & _1913;
    assign _1915 = _1914 & g_data_left_0;
    assign _1916 = _1871 | _1915;
    assign _1919 = _1916 ? _1918 : g_bitpos_0;
    assign _1921 = _1919 == _1299;
    assign _1922 = ~ _1921;
    assign _1883 = _1882 & _1625;
    assign _1923 = _1883 & _1922;
    assign _1925 = _1923 & _1924;
    always @(posedge _377) begin
        if (_375)
            _1928 <= _1291;
        else
            _1928 <= _1925;
    end
    assign _1876 = g_bitpos_0 == _3696;
    assign g_rx_push = _1871 & _1876;
    always @(posedge _377) begin
        if (_375)
            g_push_r <= _1291;
        else
            g_push_r <= g_rx_push;
    end
    assign _1929 = g_push_r | _1928;
    assign _3753 = _1929 & _3752;
    assign _6092 = ~ _3750;
    assign _6093 = _6092 & _3753;
    assign _6218 = _6093 ? _3937 : _3750;
    assign _6221 = _3757 ? _6220 : _6218;
    assign _247 = _6221;
    always @(posedge _377) begin
        if (_375)
            _3750 <= _1291;
        else
            _3750 <= _247;
    end
    assign _3756 = _3750 | _3753;
    assign _3755 = ~ _3714;
    assign _3757 = _3755 & _3756;
    assign _6224 = _3757 ? _6223 : _6222;
    assign _6225 = _3714 ? g_byte : _6224;
    assign _248 = _6225;
    assign _249 = _248;
    assign _4486 = { gnd,
                     _249 };
    assign _6226 = _5657 ? _1490 : _4484;
    assign _250 = _6226;
    always @(posedge _377) begin
        if (_375)
            _4484 <= _1512;
        else
            _4484 <= _250;
    end
    assign _6227 = _1560[15:15];
    assign _5656 = _1474 == _3678;
    assign _5657 = _1473 & _5656;
    assign _6228 = _5657 ? _6227 : _4481;
    assign _251 = _6228;
    always @(posedge _377) begin
        if (_375)
            _4481 <= _1291;
        else
            _4481 <= _251;
    end
    assign _4485 = { _4481,
                     _4484 };
    assign _4487 = _287 ? _4486 : _4485;
    always @(posedge _377) begin
        if (_375)
            _4501 <= _522;
        else
            if (_4500)
                _4501 <= _4487;
    end
    assign _6234 = _4478 + _2973;
    assign _6231 = ~ f_tx_empty;
    assign _3928 = ~ _1625;
    assign _3929 = _1887 & _3928;
    assign _3930 = ~ _3929;
    assign _3931 = _3927 & _3930;
    assign _3912 = ~ _2022;
    assign _3913 = _2281 & _3912;
    assign _3914 = ~ _3913;
    assign _3915 = _3911 & _3914;
    assign _3932 = _3915 | _3931;
    assign _3897 = f_a_tx_op == _1504;
    assign _3891 = _2621[28:27];
    assign _3890 = _519[28:27];
    assign _3892 = _1955 ? _3891 : _3890;
    assign _3888 = _926[95:94];
    assign _3887 = _920[95:94];
    assign _3886 = _914[95:94];
    assign _3885 = _400[95:94];
    always @* begin
        case (f_winner)
        0:
            _3889 <= _3885;
        1:
            _3889 <= _3886;
        2:
            _3889 <= _3887;
        default:
            _3889 <= _3888;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3892 : _3889;
    assign _3895 = f_a_tx_op == _1503;
    assign _3898 = _3895 | _3897;
    assign _6229 = f_act_en & _3898;
    assign _6230 = _6229 | _3932;
    assign _252 = _6230;
    assign _6232 = _252 & _6231;
    assign _6235 = _6232 ? _6234 : _4478;
    assign _253 = _6235;
    always @(posedge _377) begin
        if (_375)
            _4478 <= _2967;
        else
            _4478 <= _253;
    end
    always @* begin
        case (_4478)
        0:
            _4688 <= _4501;
        1:
            _4688 <= _4507;
        2:
            _4688 <= _4513;
        3:
            _4688 <= _4519;
        4:
            _4688 <= _4525;
        5:
            _4688 <= _4531;
        6:
            _4688 <= _4537;
        7:
            _4688 <= _4543;
        8:
            _4688 <= _4549;
        9:
            _4688 <= _4555;
        10:
            _4688 <= _4561;
        11:
            _4688 <= _4567;
        12:
            _4688 <= _4573;
        13:
            _4688 <= _4579;
        14:
            _4688 <= _4585;
        15:
            _4688 <= _4591;
        16:
            _4688 <= _4597;
        17:
            _4688 <= _4603;
        18:
            _4688 <= _4609;
        19:
            _4688 <= _4615;
        20:
            _4688 <= _4621;
        21:
            _4688 <= _4627;
        22:
            _4688 <= _4633;
        23:
            _4688 <= _4639;
        24:
            _4688 <= _4645;
        25:
            _4688 <= _4651;
        26:
            _4688 <= _4657;
        27:
            _4688 <= _4663;
        28:
            _4688 <= _4669;
        29:
            _4688 <= _4675;
        30:
            _4688 <= _4681;
        default:
            _4688 <= _4687;
        endcase
    end
    assign _4689 = _4688[7:0];
    assign _5665 = ~ _2022;
    assign _5666 = _2281 & _5665;
    assign _5667 = _5666 ? _236 : _4689;
    assign _254 = _2474;
    assign _3908 = ~ _254;
    assign _3906 = ~ _2022;
    assign _3907 = _2281 & _3906;
    assign _3909 = _3907 ? _3908 : f_tx_empty;
    assign _5669 = _3909 ? _1510 : _5667;
    assign _6242 = g_byte[7:1];
    assign _6243 = { _4004,
                     _6242 };
    assign _6240 = g_byte[6:0];
    assign _6241 = { _6240,
                     _4004 };
    assign _6244 = _5664 ? _6243 : _6241;
    assign _6245 = _2265 ? _6244 : _6239;
    assign _6246 = _2252 ? _6245 : _6239;
    assign _6247 = _2230 ? _6246 : _6239;
    assign _6248 = _4013 ? _6239 : _6247;
    assign _6236 = g_data_left ? _5670 : g_byte;
    assign _6237 = _2229 ? g_byte : _6236;
    assign _6238 = _2305 ? _6237 : g_byte;
    assign _6239 = _2297 ? _6238 : g_byte;
    assign _6249 = _2216 ? _6248 : _6239;
    assign _255 = _6249;
    always @(posedge _377) begin
        if (_375)
            g_byte <= _1512;
        else
            g_byte <= _255;
    end
    assign _5670 = _3904 ? _5669 : g_byte;
    assign _5671 = _5670[0:0];
    assign _5679 = { _5671,
                     _5672,
                     _5673,
                     _5674,
                     _5675,
                     _5676,
                     _5677,
                     _5678 };
    assign _5664 = _2021[5:5];
    assign _5680 = _5664 ? _5670 : _5679;
    assign _5681 = _5680[0:0];
    assign _6257 = g_bitpos + _3660;
    assign _6258 = _2265 ? _6257 : _6255;
    assign _6259 = _2252 ? _6258 : _6255;
    assign _6260 = _2230 ? _6259 : _6255;
    assign _6261 = _4013 ? _6255 : _6260;
    assign _6251 = g_bitpos + _3660;
    assign _6252 = g_data_left ? _6251 : g_bitpos;
    assign _6253 = _2229 ? g_bitpos : _6252;
    assign _6254 = _2305 ? _6253 : g_bitpos;
    assign _6255 = _2297 ? _6254 : g_bitpos;
    assign _6262 = _2216 ? _6261 : _6255;
    assign _6264 = _3965 ? _1299 : _6262;
    assign _256 = _6264;
    always @(posedge _377) begin
        if (_375)
            g_bitpos <= _1299;
        else
            g_bitpos <= _256;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5689 <= _5681;
        1:
            _5689 <= _5682;
        2:
            _5689 <= _5683;
        3:
            _5689 <= _5684;
        4:
            _5689 <= _5685;
        5:
            _5689 <= _5686;
        6:
            _5689 <= _5687;
        default:
            _5689 <= _5688;
        endcase
    end
    assign _5142 = _2021[7:7];
    assign _6275 = _324[0:0];
    assign _6276 = ~ _6275;
    assign _6271 = _1560[4:0];
    assign _6273 = _6271 == _3039;
    assign _6268 = _1560[5:5];
    assign _6270 = _6268 == _1291;
    assign _6274 = _6270 & _6273;
    assign _6277 = _6274 & _6276;
    assign _6278 = _6277 ? _1490 : _6267;
    assign _6279 = _4180 ? _6278 : _6267;
    assign _257 = _6279;
    always @(posedge _377) begin
        if (_375)
            _6267 <= _1512;
        else
            _6267 <= _257;
    end
    assign _6290 = _324[0:0];
    assign _6291 = ~ _6290;
    assign _6286 = _1560[4:0];
    assign _6288 = _6286 == _3045;
    assign _6283 = _1560[5:5];
    assign _6285 = _6283 == _1291;
    assign _6289 = _6285 & _6288;
    assign _6292 = _6289 & _6291;
    assign _6293 = _6292 ? _1490 : _6282;
    assign _6294 = _4180 ? _6293 : _6282;
    assign _258 = _6294;
    always @(posedge _377) begin
        if (_375)
            _6282 <= _1512;
        else
            _6282 <= _258;
    end
    assign _6305 = _324[0:0];
    assign _6306 = ~ _6305;
    assign _6301 = _1560[4:0];
    assign _6303 = _6301 == _3051;
    assign _6298 = _1560[5:5];
    assign _6300 = _6298 == _1291;
    assign _6304 = _6300 & _6303;
    assign _6307 = _6304 & _6306;
    assign _6308 = _6307 ? _1490 : _6297;
    assign _6309 = _4180 ? _6308 : _6297;
    assign _259 = _6309;
    always @(posedge _377) begin
        if (_375)
            _6297 <= _1512;
        else
            _6297 <= _259;
    end
    assign _6320 = _324[0:0];
    assign _6321 = ~ _6320;
    assign _6316 = _1560[4:0];
    assign _6318 = _6316 == _3057;
    assign _6313 = _1560[5:5];
    assign _6315 = _6313 == _1291;
    assign _6319 = _6315 & _6318;
    assign _6322 = _6319 & _6321;
    assign _6323 = _6322 ? _1490 : _6312;
    assign _6324 = _4180 ? _6323 : _6312;
    assign _260 = _6324;
    always @(posedge _377) begin
        if (_375)
            _6312 <= _1512;
        else
            _6312 <= _260;
    end
    assign _6485 = { _6312,
                     _6297,
                     _6282,
                     _6267 };
    assign _6478 = g_crc[30:0];
    assign _6480 = { _6478,
                     _1291 };
    assign _6471 = g_crc[31:31];
    assign _6472 = _4004 ^ _6471;
    assign _6474 = _6472 ? _6451 : _1479;
    assign _6468 = g_crc[30:0];
    assign _6470 = { _6468,
                     _1291 };
    assign _6475 = _6470 ^ _6474;
    assign _6332 = _324[0:0];
    assign _6333 = ~ _6332;
    assign _6328 = _1560[4:0];
    assign _6330 = _6328 == _3099;
    assign _6325 = _1560[5:5];
    assign _6327 = _6325 == _1291;
    assign _6331 = _6327 & _6330;
    assign _6334 = _6331 & _6333;
    assign _6335 = _6334 ? _1490 : _5852;
    assign _6336 = _4180 ? _6335 : _5852;
    assign _261 = _6336;
    always @(posedge _377) begin
        if (_375)
            _5852 <= _1512;
        else
            _5852 <= _261;
    end
    assign _5853 = _5852[5:0];
    assign _6464 = g_cnt[5:0];
    assign _6465 = _6464 < _5853;
    assign _6466 = ~ _6465;
    assign _6459 = g_cnt[15:6];
    assign _6461 = _6459 == _1303;
    assign _6462 = ~ _6461;
    assign _6344 = _324[0:0];
    assign _6345 = ~ _6344;
    assign _6340 = _1560[4:0];
    assign _6342 = _6340 == _3009;
    assign _6337 = _1560[5:5];
    assign _6339 = _6337 == _1291;
    assign _6343 = _6339 & _6342;
    assign _6346 = _6343 & _6345;
    assign _6347 = _6346 ? _1490 : _2260;
    assign _6348 = _4180 ? _6347 : _2260;
    assign _262 = _6348;
    always @(posedge _377) begin
        if (_375)
            _2260 <= _1512;
        else
            _2260 <= _262;
    end
    assign _5048 = _2260[6:6];
    assign _6458 = ~ _5048;
    assign _6463 = _6458 | _6462;
    assign _6467 = _6463 | _6466;
    assign _6476 = _6467 ? _6475 : _6457;
    assign _6477 = _2252 ? _6476 : _6457;
    assign _6359 = _324[0:0];
    assign _6360 = ~ _6359;
    assign _6355 = _1560[4:0];
    assign _6357 = _6355 == _3003;
    assign _6352 = _1560[5:5];
    assign _6354 = _6352 == _1291;
    assign _6358 = _6354 & _6357;
    assign _6361 = _6358 & _6360;
    assign _6362 = _6361 ? _1490 : _6351;
    assign _6363 = _4180 ? _6362 : _6351;
    assign _263 = _6363;
    always @(posedge _377) begin
        if (_375)
            _6351 <= _1512;
        else
            _6351 <= _263;
    end
    assign _6378 = _6351[5:0];
    assign _6373 = g_left - _5021;
    assign _6374 = _5137 ? _6373 : _6371;
    assign _6375 = _2230 ? _6374 : _6371;
    assign _6376 = _4013 ? _6371 : _6375;
    assign _6367 = g_left - _5021;
    assign _6368 = g_data_left ? g_left : _6367;
    assign _6369 = _2229 ? g_left : _6368;
    assign _6370 = _2305 ? _6369 : g_left;
    assign _6371 = _2297 ? _6370 : g_left;
    assign _6377 = _2216 ? _6376 : _6371;
    assign _6379 = _6365 ? _6378 : _6377;
    assign _6381 = _3965 ? _7794 : _6379;
    assign _264 = _6381;
    always @(posedge _377) begin
        if (_375)
            g_left <= _7794;
        else
            g_left <= _264;
    end
    assign _2303 = g_left == _7794;
    assign _2304 = ~ _2303;
    assign _5135 = ~ g_data_left;
    assign _5134 = _2216 & _2230;
    assign _5136 = _5134 & _5135;
    assign _5137 = _5136 & _2304;
    assign _6481 = _5137 ? _6480 : _6477;
    assign _2230 = ~ _2229;
    assign _6482 = _2230 ? _6481 : _6457;
    assign _6483 = _4013 ? _6457 : _6482;
    assign _6392 = _324[0:0];
    assign _6393 = ~ _6392;
    assign _6388 = _1560[4:0];
    assign _6390 = _6388 == _3015;
    assign _6385 = _1560[5:5];
    assign _6387 = _6385 == _1291;
    assign _6391 = _6387 & _6390;
    assign _6394 = _6391 & _6393;
    assign _6395 = _6394 ? _1490 : _6384;
    assign _6396 = _4180 ? _6395 : _6384;
    assign _265 = _6396;
    always @(posedge _377) begin
        if (_375)
            _6384 <= _1512;
        else
            _6384 <= _265;
    end
    assign _6407 = _324[0:0];
    assign _6408 = ~ _6407;
    assign _6403 = _1560[4:0];
    assign _6405 = _6403 == _3021;
    assign _6400 = _1560[5:5];
    assign _6402 = _6400 == _1291;
    assign _6406 = _6402 & _6405;
    assign _6409 = _6406 & _6408;
    assign _6410 = _6409 ? _1490 : _6399;
    assign _6411 = _4180 ? _6410 : _6399;
    assign _266 = _6411;
    always @(posedge _377) begin
        if (_375)
            _6399 <= _1512;
        else
            _6399 <= _266;
    end
    assign _6422 = _324[0:0];
    assign _6423 = ~ _6422;
    assign _6418 = _1560[4:0];
    assign _6420 = _6418 == _3027;
    assign _6415 = _1560[5:5];
    assign _6417 = _6415 == _1291;
    assign _6421 = _6417 & _6420;
    assign _6424 = _6421 & _6423;
    assign _6425 = _6424 ? _1490 : _6414;
    assign _6426 = _4180 ? _6425 : _6414;
    assign _267 = _6426;
    always @(posedge _377) begin
        if (_375)
            _6414 <= _1512;
        else
            _6414 <= _267;
    end
    assign _6437 = _324[0:0];
    assign _6438 = ~ _6437;
    assign _6433 = _1560[4:0];
    assign _6435 = _6433 == _3033;
    assign _6430 = _1560[5:5];
    assign _6432 = _6430 == _1291;
    assign _6436 = _6432 & _6435;
    assign _6439 = _6436 & _6438;
    assign _6440 = _6439 ? _1490 : _6429;
    assign _6441 = _4180 ? _6440 : _6429;
    assign _268 = _6441;
    always @(posedge _377) begin
        if (_375)
            _6429 <= _1512;
        else
            _6429 <= _268;
    end
    assign _6451 = { _6429,
                     _6414,
                     _6399,
                     _6384 };
    assign _6448 = g_crc[31:31];
    assign _6449 = _5691 ^ _6448;
    assign _6452 = _6449 ? _6451 : _1479;
    assign _6445 = g_crc[30:0];
    assign _6447 = { _6445,
                     _1291 };
    assign _6453 = _6447 ^ _6452;
    assign _6442 = g_crc[30:0];
    assign _6444 = { _6442,
                     _1291 };
    assign _6454 = g_data_left ? _6453 : _6444;
    assign _6455 = _2229 ? g_crc : _6454;
    assign _6456 = _2305 ? _6455 : g_crc;
    assign _6457 = _2297 ? _6456 : g_crc;
    assign _6484 = _2216 ? _6483 : _6457;
    assign _6486 = _3965 ? _6485 : _6484;
    assign _6488 = _3722 ? _1479 : _6486;
    assign _269 = _6488;
    always @(posedge _377) begin
        if (_375)
            g_crc <= _1479;
        else
            g_crc <= _269;
    end
    assign _5141 = g_crc[31:31];
    assign _5143 = _5141 ^ _5142;
    assign _5690 = g_data_left ? _5689 : _5143;
    assign _5691 = _2229 ? _4010 : _5690;
    assign _6489 = _2305 ? _5691 : g_last;
    assign _6490 = _2297 ? _6489 : g_last;
    assign _6492 = _2216 ? _6491 : _6490;
    assign _6494 = _3965 ? _3937 : _6492;
    assign _270 = _6494;
    always @(posedge _377) begin
        if (_375)
            g_last <= vdd;
        else
            g_last <= _270;
    end
    assign _4009 = ~ g_last;
    assign _4006 = _2220 == _1503;
    assign _4010 = _4006 ? _4009 : gnd;
    assign _6496 = _2050 == _1503;
    assign _6497 = _6496 ? _2040 : g_prev;
    assign _6498 = _2216 ? _6497 : g_prev;
    assign _6500 = _3965 ? _3937 : _6498;
    assign _271 = _6500;
    always @(posedge _377) begin
        if (_375)
            g_prev <= vdd;
        else
            g_prev <= _271;
    end
    assign _4003 = _2040 == g_prev;
    assign _6501 = _2143 ? _2040 : _3999;
    assign _6502 = _2216 ? _3999 : _6501;
    assign _272 = _6502;
    always @(posedge _377) begin
        if (_375)
            _3999 <= _1291;
        else
            _3999 <= _272;
    end
    assign _3995 = ~ _2143;
    assign _6504 = _2143 ? _3937 : _3993;
    assign _6506 = _2216 ? _1291 : _6504;
    assign _6508 = _3965 ? _1291 : _6506;
    assign _273 = _6508;
    always @(posedge _377) begin
        if (_375)
            _3993 <= _1291;
        else
            _3993 <= _273;
    end
    assign _3989 = ~ _2024;
    assign _3990 = _2052 & _3989;
    assign _3994 = _3990 & _3993;
    assign _3996 = _3994 & _3995;
    assign _4000 = _3996 ? _3999 : _2040;
    assign _3988 = _2050 == _1503;
    assign _4004 = _3988 ? _4003 : _4000;
    assign _4011 = _4004 == _4010;
    assign _4012 = ~ _4011;
    assign _4013 = _2229 & _4012;
    assign _6519 = _4013 ? _6514 : _6518;
    assign _6510 = g_cnt + _7377;
    assign _6511 = g_data_left ? _6510 : g_cnt;
    assign _6512 = _2229 ? g_cnt : _6511;
    assign _6513 = _2305 ? _6512 : g_cnt;
    assign _6514 = _2297 ? _6513 : g_cnt;
    assign _6520 = _2216 ? _6519 : _6514;
    assign _6522 = _3965 ? _1403 : _6520;
    assign _274 = _6522;
    always @(posedge _377) begin
        if (_375)
            g_cnt <= _1403;
        else
            g_cnt <= _274;
    end
    assign g_data_left = g_cnt < _2250;
    assign _2298 = _2229 | g_data_left;
    assign _2305 = _2298 | _2304;
    assign _6539 = _2305 ? _6538 : g_run;
    assign _6540 = _2297 ? _6539 : g_run;
    assign _6558 = _2216 ? _6557 : _6540;
    assign _6560 = _3965 ? _1299 : _6558;
    assign _275 = _6560;
    always @(posedge _377) begin
        if (_375)
            g_run <= _1299;
        else
            g_run <= _275;
    end
    assign _2228 = g_run == _2227;
    assign _6568 = _324[0:0];
    assign _6569 = ~ _6568;
    assign _6564 = _1560[4:0];
    assign _6566 = _6564 == _2997;
    assign _6561 = _1560[5:5];
    assign _6563 = _6561 == _1291;
    assign _6567 = _6563 & _6566;
    assign _6570 = _6567 & _6569;
    assign _6571 = _6570 ? _1490 : _2219;
    assign _6572 = _4180 ? _6571 : _2219;
    assign _276 = _6572;
    always @(posedge _377) begin
        if (_375)
            _2219 <= _1512;
        else
            _2219 <= _276;
    end
    assign _2220 = _2219[1:0];
    assign _2222 = _2220 == _2812;
    assign _2223 = ~ _2222;
    assign _2229 = _2223 & _2228;
    assign _3900 = ~ _2229;
    assign _3901 = _3900 & g_data_left;
    assign _3904 = _3901 & _3903;
    assign _2212 = ~ _2206;
    assign _2213 = _2209 & _2212;
    always @(posedge _377) begin
        if (_375)
            _2209 <= _1291;
        else
            _2209 <= _2206;
    end
    assign _2210 = ~ _2209;
    assign _2202 = _404[7:7];
    assign _2201 = _404[6:6];
    assign _2200 = _404[5:5];
    assign _2199 = _404[4:4];
    assign _2198 = _404[3:3];
    assign _2197 = _404[2:2];
    assign _2196 = _404[1:1];
    assign _2195 = _404[0:0];
    assign _2194 = _2027[2:0];
    always @* begin
        case (_2194)
        0:
            _2203 <= _2195;
        1:
            _2203 <= _2196;
        2:
            _2203 <= _2197;
        3:
            _2203 <= _2198;
        4:
            _2203 <= _2199;
        5:
            _2203 <= _2200;
        6:
            _2203 <= _2201;
        default:
            _2203 <= _2202;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _2206 <= _1291;
        else
            _2206 <= _2203;
    end
    assign _2211 = _2206 & _2210;
    assign _2193 = _2021[2:2];
    assign _2214 = _2193 ? _2213 : _2211;
    assign _2293 = g_ph == _1403;
    assign _2168 = _2143 & _2167;
    assign _2169 = _2168 & g_hoff;
    assign _2290 = ~ _2169;
    assign _2289 = ~ _2163;
    assign _2291 = _2289 & _2290;
    assign _2294 = _2291 & _2293;
    assign _2295 = _2055 ? vdd : _2294;
    assign _2296 = _2024 ? _2214 : _2295;
    assign _2287 = ~ _2022;
    assign _2286 = _2018 | _2285;
    assign _2288 = _2286 & _2287;
    assign _2297 = _2288 & _2296;
    assign _3905 = _2297 & _3904;
    assign _3911 = _3905 & _3910;
    assign _6573 = ~ _2022;
    assign _6574 = _2281 & _6573;
    assign _6575 = _6574 & _3911;
    assign _6579 = _6575 ? _1291 : _6577;
    assign _5436 = _322 == _3660;
    assign _6581 = _5436 ? _1291 : _6579;
    assign _5432 = _322 == _3678;
    assign _5430 = _322 == _3666;
    assign _5433 = _5430 | _5432;
    assign _5434 = _5433 | _2593;
    assign _6583 = _5434 ? _1291 : _6581;
    assign _277 = _6583;
    always @(posedge _377) begin
        if (_375)
            _2474 <= _1291;
        else
            _2474 <= _277;
    end
    assign _6585 = _2474 | _6584;
    assign _278 = _6585;
    assign _2282 = ~ _2022;
    assign _2283 = _2281 & _2282;
    assign _2284 = _2049 & _2283;
    assign _2285 = _2284 & _278;
    assign _5734 = _2049 & _2047;
    assign _5733 = _2018 | _815;
    assign _5735 = _5733 | _5734;
    assign _5736 = _5735 | _2285;
    assign _5738 = _5736 & _5737;
    assign _6596 = _5738 ? _6595 : g_ph;
    assign _6598 = _3965 ? _1403 : _6596;
    assign _279 = _6598;
    always @(posedge _377) begin
        if (_375)
            g_ph <= _1403;
        else
            g_ph <= _279;
    end
    assign _2164 = g_ph < _2149;
    assign _2094 = _1692[7:7];
    assign _2093 = _1692[6:6];
    assign _2092 = _1692[5:5];
    assign _2091 = _1692[4:4];
    assign _2090 = _1692[3:3];
    assign _2089 = _1692[2:2];
    assign _2088 = _1692[1:1];
    assign _2087 = _1692[0:0];
    always @* begin
        case (_2028)
        0:
            _2095 <= _2087;
        1:
            _2095 <= _2088;
        2:
            _2095 <= _2089;
        3:
            _2095 <= _2090;
        4:
            _2095 <= _2091;
        5:
            _2095 <= _2092;
        6:
            _2095 <= _2093;
        default:
            _2095 <= _2094;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _2098 <= _1291;
        else
            _2098 <= _2095;
    end
    assign _2099 = _2098 == _2040;
    assign _2118 = ~ g_hoff;
    assign _2119 = _2118 & _2099;
    assign _2167 = _2119 ? _2166 : _2164;
    assign _2158 = _2123[17:0];
    assign _2156 = _2123[18:18];
    assign _2157 = ~ _2156;
    assign _2159 = { _2157,
                     _2158 };
    assign _2154 = _2151[17:0];
    assign _2145 = _2067[15:1];
    assign _2146 = { _1291,
                     _2145 };
    always @(posedge _377) begin
        if (_375)
            _2149 <= _1403;
        else
            _2149 <= _2146;
    end
    assign _2151 = { gnd,
                     _2149,
                     _1503 };
    assign _2152 = _2151[18:18];
    assign _2153 = ~ _2152;
    assign _2155 = { _2153,
                     _2154 };
    assign _2160 = _2155 < _2159;
    assign _6599 = _2160 | _2167;
    assign _6600 = _2143 & _6599;
    assign _6605 = _6600 ? _6604 : _6603;
    assign _6607 = _3965 ? _1291 : _6605;
    assign _280 = _6607;
    always @(posedge _377) begin
        if (_375)
            g_hoff <= _1291;
        else
            g_hoff <= _280;
    end
    assign _2101 = g_hoff & _2100;
    assign _2117 = _2101 ? _2116 : _2115;
    assign _2123 = { _2117,
                     _2122,
                     vdd };
    assign _2124 = _2123[18:18];
    assign _2125 = ~ _2124;
    assign _2127 = { _2125,
                     _2126 };
    assign _2082 = _2079[17:0];
    assign _2075 = { _1299,
                     _2067 };
    assign _6615 = _324[0:0];
    assign _6616 = ~ _6615;
    assign _6611 = _1560[4:0];
    assign _6613 = _6611 == _2967;
    assign _6608 = _1560[5:5];
    assign _6610 = _6608 == _1291;
    assign _6614 = _6610 & _6613;
    assign _6617 = _6614 & _6616;
    assign _6618 = _6617 ? _1490 : _2066;
    assign _6619 = _4180 ? _6618 : _2066;
    assign _281 = _6619;
    always @(posedge _377) begin
        if (_375)
            _2066 <= _1512;
        else
            _2066 <= _281;
    end
    assign _6627 = _324[0:0];
    assign _6628 = ~ _6627;
    assign _6623 = _1560[4:0];
    assign _6625 = _6623 == _2973;
    assign _6620 = _1560[5:5];
    assign _6622 = _6620 == _1291;
    assign _6626 = _6622 & _6625;
    assign _6629 = _6626 & _6628;
    assign _6630 = _6629 ? _1490 : _2063;
    assign _6631 = _4180 ? _6630 : _2063;
    assign _282 = _6631;
    always @(posedge _377) begin
        if (_375)
            _2063 <= _1512;
        else
            _2063 <= _282;
    end
    assign _2067 = { _2063,
                     _2066 };
    assign _2068 = _2067[15:1];
    assign _2069 = { _1291,
                     _2068 };
    assign _2070 = { _1299,
                     _2069 };
    assign _2071 = _2070[16:0];
    assign _2073 = { _2071,
                     _2812 };
    assign _2076 = _2073 - _2075;
    always @(posedge _377) begin
        if (_375)
            _2079 <= _1741;
        else
            _2079 <= _2076;
    end
    assign _2080 = _2079[18:18];
    assign _2081 = ~ _2080;
    assign _2083 = { _2081,
                     _2082 };
    assign _2128 = _2083 < _2127;
    assign _2142 = _2128 & _2141;
    assign _815 = g_mode == _1562;
    assign _2057 = _2018 | _815;
    assign _2056 = _2047 & _2052;
    assign _2058 = _2056 & _2057;
    assign _2143 = _2058 & _2142;
    assign _2161 = _2143 & _2160;
    assign _2163 = _2161 & _2162;
    assign _2189 = _2163 ? _2188 : _2187;
    assign _2052 = _2050 == _1504;
    assign _2053 = ~ _2052;
    assign _2049 = g_mode == _1503;
    assign _2054 = _2049 | _2053;
    assign _2046 = ~ _2024;
    always @(posedge _377) begin
        if (_375)
            _2043 <= _1291;
        else
            _2043 <= _2040;
    end
    assign _2036 = _404[7:7];
    assign _2035 = _404[6:6];
    assign _2034 = _404[5:5];
    assign _2033 = _404[4:4];
    assign _2032 = _404[3:3];
    assign _2031 = _404[2:2];
    assign _2030 = _404[1:1];
    assign _2029 = _404[0:0];
    assign _6639 = _324[0:0];
    assign _6640 = ~ _6639;
    assign _6635 = _1560[4:0];
    assign _6637 = _6635 == _2991;
    assign _6632 = _1560[5:5];
    assign _6634 = _6632 == _1291;
    assign _6638 = _6634 & _6637;
    assign _6641 = _6638 & _6640;
    assign _6642 = _6641 ? _1490 : _2027;
    assign _6643 = _4180 ? _6642 : _2027;
    assign _283 = _6643;
    always @(posedge _377) begin
        if (_375)
            _2027 <= _1512;
        else
            _2027 <= _283;
    end
    assign _2028 = _2027[5:3];
    always @* begin
        case (_2028)
        0:
            _2037 <= _2029;
        1:
            _2037 <= _2030;
        2:
            _2037 <= _2031;
        3:
            _2037 <= _2032;
        4:
            _2037 <= _2033;
        5:
            _2037 <= _2034;
        6:
            _2037 <= _2035;
        default:
            _2037 <= _2036;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _2040 <= _1291;
        else
            _2040 <= _2037;
    end
    assign _2044 = _2040 ^ _2043;
    assign _2045 = _2022 & _2044;
    assign _2047 = _2045 & _2046;
    assign _2055 = _2047 & _2054;
    assign _2192 = _2055 ? _2191 : _2189;
    assign _2215 = _2024 ? _2214 : _2192;
    assign _2050 = _2021[4:3];
    assign _3973 = _2050 == _1504;
    assign _3974 = ~ _3973;
    assign _2024 = _2021[1:1];
    assign _3970 = ~ _2024;
    assign _3968 = _2021[6:6];
    assign _6651 = _324[0:0];
    assign _6652 = ~ _6651;
    assign _6647 = _1560[4:0];
    assign _6649 = _6647 == _2985;
    assign _6644 = _1560[5:5];
    assign _6646 = _6644 == _1291;
    assign _6650 = _6646 & _6649;
    assign _6653 = _6650 & _6652;
    assign _6654 = _6653 ? _1490 : _2021;
    assign _6655 = _4180 ? _6654 : _2021;
    assign _284 = _6655;
    always @(posedge _377) begin
        if (_375)
            _2021 <= _1512;
        else
            _2021 <= _284;
    end
    assign _2022 = _2021[0:0];
    assign _3966 = ~ _2022;
    assign _3967 = _2018 & _3966;
    assign _3969 = _3967 & _3968;
    assign _3971 = _3969 & _3970;
    assign _3975 = _3971 & _3974;
    assign _3976 = _3975 & _2215;
    assign _3979 = _3976 & _3978;
    assign _6665 = _3979 ? _2812 : _6663;
    assign _6717 = _2216 ? _6716 : _6665;
    assign _2276 = _322 == _3666;
    assign _6719 = _2276 ? _2812 : _6717;
    assign _6365 = _322 == _3672;
    assign _6726 = _6365 ? _6725 : _6719;
    assign _3965 = _322 == _3660;
    assign _6733 = _3965 ? _6732 : _6726;
    assign _3721 = _322 == _3678;
    assign _3722 = _3721 | _2593;
    assign _6735 = _3722 ? _2812 : _6733;
    assign _285 = _6735;
    always @(posedge _377) begin
        if (_375)
            g_mode <= _2812;
        else
            g_mode <= _285;
    end
    assign _2018 = g_mode == _1504;
    assign _2023 = _2018 & _2022;
    assign _2216 = _2023 & _2215;
    assign _2231 = _2216 & _2230;
    assign _2252 = _2231 & g_data_left;
    assign _2265 = _2252 & _2264;
    assign g_rx_push_0 = _2265 & _2270;
    always @(posedge _377) begin
        if (_375)
            g_push_r_0 <= _1291;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2323 = g_push_r_0 | _2322;
    assign _3714 = _2323 & _3713;
    assign _5238 = _3714 | _3757;
    assign _6737 = _3859 == _2448;
    assign _6738 = _6737 ? _1490 : _1423;
    assign _6739 = _3857 ? _6738 : _1423;
    assign _286 = _6739;
    always @(posedge _377) begin
        if (_375)
            _1423 <= _1512;
        else
            _1423 <= _286;
    end
    assign _3715 = _1423[3:3];
    assign _5239 = _3715 & _5238;
    assign _287 = _5239;
    assign _4492 = _287 | _4491;
    assign _4494 = _4492 & _4493;
    assign _6740 = _4494 ^ _6232;
    assign _6746 = _6740 ? _6745 : _288;
    always @(posedge _377) begin
        if (_375)
            _6749 <= _7794;
        else
            _6749 <= _6746;
    end
    assign _288 = _6749;
    assign f_tx_empty = _288 == _7794;
    assign _3922 = ~ _1625;
    assign _3923 = _1887 & _3922;
    assign _3925 = _3923 ? _3924 : f_tx_empty;
    assign _5449 = _3925 ? _1510 : _5447;
    assign _6756 = g_byte_0[7:1];
    assign _6757 = { _4061,
                     _6756 };
    assign _6754 = g_byte_0[6:0];
    assign _6755 = { _6754,
                     _4061 };
    assign _6758 = _5444 ? _6757 : _6755;
    assign _6759 = _1871 ? _6758 : _6753;
    assign _6760 = _1858 ? _6759 : _6753;
    assign _6761 = _1836 ? _6760 : _6753;
    assign _6762 = _4070 ? _6753 : _6761;
    assign _6750 = g_data_left_0 ? _5450 : g_byte_0;
    assign _6751 = _1835 ? g_byte_0 : _6750;
    assign _6752 = _1911 ? _6751 : g_byte_0;
    assign _6753 = _1903 ? _6752 : g_byte_0;
    assign _6763 = _1822 ? _6762 : _6753;
    assign _289 = _6763;
    always @(posedge _377) begin
        if (_375)
            g_byte_0 <= _1512;
        else
            g_byte_0 <= _289;
    end
    assign _5450 = _3920 ? _5449 : g_byte_0;
    assign _5451 = _5450[0:0];
    assign _5459 = { _5451,
                     _5452,
                     _5453,
                     _5454,
                     _5455,
                     _5456,
                     _5457,
                     _5458 };
    assign _5444 = _1624[5:5];
    assign _5460 = _5444 ? _5450 : _5459;
    assign _5461 = _5460[0:0];
    assign _6771 = g_bitpos_0 + _3660;
    assign _1867 = _1866[5:0];
    assign _1863 = g_cnt_0[5:0];
    assign _1868 = _1863 < _1867;
    assign _1869 = ~ _1868;
    assign _1859 = g_cnt_0[15:6];
    assign _1861 = _1859 == _1303;
    assign _1862 = ~ _1861;
    assign _1870 = _1862 | _1869;
    assign _1871 = _1858 & _1870;
    assign _6772 = _1871 ? _6771 : _6769;
    assign _6773 = _1858 ? _6772 : _6769;
    assign _6774 = _1836 ? _6773 : _6769;
    assign _6775 = _4070 ? _6769 : _6774;
    assign _6765 = g_bitpos_0 + _3660;
    assign _6766 = g_data_left_0 ? _6765 : g_bitpos_0;
    assign _6767 = _1835 ? g_bitpos_0 : _6766;
    assign _6768 = _1911 ? _6767 : g_bitpos_0;
    assign _6769 = _1903 ? _6768 : g_bitpos_0;
    assign _6776 = _1822 ? _6775 : _6769;
    assign _6778 = _4022 ? _1299 : _6776;
    assign _290 = _6778;
    always @(posedge _377) begin
        if (_375)
            g_bitpos_0 <= _1299;
        else
            g_bitpos_0 <= _290;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5469 <= _5461;
        1:
            _5469 <= _5462;
        2:
            _5469 <= _5463;
        3:
            _5469 <= _5464;
        4:
            _5469 <= _5465;
        5:
            _5469 <= _5466;
        6:
            _5469 <= _5467;
        default:
            _5469 <= _5468;
        endcase
    end
    assign _5002 = _1624[7:7];
    assign _6789 = _324[1:1];
    assign _6790 = ~ _6789;
    assign _6785 = _1560[4:0];
    assign _6787 = _6785 == _3039;
    assign _6782 = _1560[5:5];
    assign _6784 = _6782 == _3937;
    assign _6788 = _6784 & _6787;
    assign _6791 = _6788 & _6790;
    assign _6792 = _6791 ? _1490 : _6781;
    assign _6793 = _4180 ? _6792 : _6781;
    assign _291 = _6793;
    always @(posedge _377) begin
        if (_375)
            _6781 <= _1512;
        else
            _6781 <= _291;
    end
    assign _6804 = _324[1:1];
    assign _6805 = ~ _6804;
    assign _6800 = _1560[4:0];
    assign _6802 = _6800 == _3045;
    assign _6797 = _1560[5:5];
    assign _6799 = _6797 == _3937;
    assign _6803 = _6799 & _6802;
    assign _6806 = _6803 & _6805;
    assign _6807 = _6806 ? _1490 : _6796;
    assign _6808 = _4180 ? _6807 : _6796;
    assign _292 = _6808;
    always @(posedge _377) begin
        if (_375)
            _6796 <= _1512;
        else
            _6796 <= _292;
    end
    assign _6819 = _324[1:1];
    assign _6820 = ~ _6819;
    assign _6815 = _1560[4:0];
    assign _6817 = _6815 == _3051;
    assign _6812 = _1560[5:5];
    assign _6814 = _6812 == _3937;
    assign _6818 = _6814 & _6817;
    assign _6821 = _6818 & _6820;
    assign _6822 = _6821 ? _1490 : _6811;
    assign _6823 = _4180 ? _6822 : _6811;
    assign _293 = _6823;
    always @(posedge _377) begin
        if (_375)
            _6811 <= _1512;
        else
            _6811 <= _293;
    end
    assign _6834 = _324[1:1];
    assign _6835 = ~ _6834;
    assign _6830 = _1560[4:0];
    assign _6832 = _6830 == _3057;
    assign _6827 = _1560[5:5];
    assign _6829 = _6827 == _3937;
    assign _6833 = _6829 & _6832;
    assign _6836 = _6833 & _6835;
    assign _6837 = _6836 ? _1490 : _6826;
    assign _6838 = _4180 ? _6837 : _6826;
    assign _294 = _6838;
    always @(posedge _377) begin
        if (_375)
            _6826 <= _1512;
        else
            _6826 <= _294;
    end
    assign _6999 = { _6826,
                     _6811,
                     _6796,
                     _6781 };
    assign _6992 = g_crc_0[30:0];
    assign _6994 = { _6992,
                     _1291 };
    assign _6985 = g_crc_0[31:31];
    assign _6986 = _4061 ^ _6985;
    assign _6988 = _6986 ? _6965 : _1479;
    assign _6982 = g_crc_0[30:0];
    assign _6984 = { _6982,
                     _1291 };
    assign _6989 = _6984 ^ _6988;
    assign _6846 = _324[1:1];
    assign _6847 = ~ _6846;
    assign _6842 = _1560[4:0];
    assign _6844 = _6842 == _3099;
    assign _6839 = _1560[5:5];
    assign _6841 = _6839 == _3937;
    assign _6845 = _6841 & _6844;
    assign _6848 = _6845 & _6847;
    assign _6849 = _6848 ? _1490 : _5632;
    assign _6850 = _4180 ? _6849 : _5632;
    assign _295 = _6850;
    always @(posedge _377) begin
        if (_375)
            _5632 <= _1512;
        else
            _5632 <= _295;
    end
    assign _5633 = _5632[5:0];
    assign _6978 = g_cnt_0[5:0];
    assign _6979 = _6978 < _5633;
    assign _6980 = ~ _6979;
    assign _6973 = g_cnt_0[15:6];
    assign _6975 = _6973 == _1303;
    assign _6976 = ~ _6975;
    assign _6858 = _324[1:1];
    assign _6859 = ~ _6858;
    assign _6854 = _1560[4:0];
    assign _6856 = _6854 == _3009;
    assign _6851 = _1560[5:5];
    assign _6853 = _6851 == _3937;
    assign _6857 = _6853 & _6856;
    assign _6860 = _6857 & _6859;
    assign _6861 = _6860 ? _1490 : _1866;
    assign _6862 = _4180 ? _6861 : _1866;
    assign _296 = _6862;
    always @(posedge _377) begin
        if (_375)
            _1866 <= _1512;
        else
            _1866 <= _296;
    end
    assign _4902 = _1866[6:6];
    assign _6972 = ~ _4902;
    assign _6977 = _6972 | _6976;
    assign _6981 = _6977 | _6980;
    assign _6990 = _6981 ? _6989 : _6971;
    assign _1837 = _1822 & _1836;
    assign _1858 = _1837 & g_data_left_0;
    assign _6991 = _1858 ? _6990 : _6971;
    assign _6873 = _324[1:1];
    assign _6874 = ~ _6873;
    assign _6869 = _1560[4:0];
    assign _6871 = _6869 == _3003;
    assign _6866 = _1560[5:5];
    assign _6868 = _6866 == _3937;
    assign _6872 = _6868 & _6871;
    assign _6875 = _6872 & _6874;
    assign _6876 = _6875 ? _1490 : _6865;
    assign _6877 = _4180 ? _6876 : _6865;
    assign _297 = _6877;
    always @(posedge _377) begin
        if (_375)
            _6865 <= _1512;
        else
            _6865 <= _297;
    end
    assign _6892 = _6865[5:0];
    assign _6887 = g_left_0 - _5021;
    assign _6888 = _4997 ? _6887 : _6885;
    assign _6889 = _1836 ? _6888 : _6885;
    assign _6890 = _4070 ? _6885 : _6889;
    assign _6881 = g_left_0 - _5021;
    assign _6882 = g_data_left_0 ? g_left_0 : _6881;
    assign _6883 = _1835 ? g_left_0 : _6882;
    assign _6884 = _1911 ? _6883 : g_left_0;
    assign _6885 = _1903 ? _6884 : g_left_0;
    assign _6891 = _1822 ? _6890 : _6885;
    assign _6893 = _6879 ? _6892 : _6891;
    assign _6895 = _4022 ? _7794 : _6893;
    assign _298 = _6895;
    always @(posedge _377) begin
        if (_375)
            g_left_0 <= _7794;
        else
            g_left_0 <= _298;
    end
    assign _1909 = g_left_0 == _7794;
    assign _1910 = ~ _1909;
    assign _4995 = ~ g_data_left_0;
    assign _4994 = _1822 & _1836;
    assign _4996 = _4994 & _4995;
    assign _4997 = _4996 & _1910;
    assign _6995 = _4997 ? _6994 : _6991;
    assign _1836 = ~ _1835;
    assign _6996 = _1836 ? _6995 : _6971;
    assign _6997 = _4070 ? _6971 : _6996;
    assign _6906 = _324[1:1];
    assign _6907 = ~ _6906;
    assign _6902 = _1560[4:0];
    assign _6904 = _6902 == _3015;
    assign _6899 = _1560[5:5];
    assign _6901 = _6899 == _3937;
    assign _6905 = _6901 & _6904;
    assign _6908 = _6905 & _6907;
    assign _6909 = _6908 ? _1490 : _6898;
    assign _6910 = _4180 ? _6909 : _6898;
    assign _299 = _6910;
    always @(posedge _377) begin
        if (_375)
            _6898 <= _1512;
        else
            _6898 <= _299;
    end
    assign _6921 = _324[1:1];
    assign _6922 = ~ _6921;
    assign _6917 = _1560[4:0];
    assign _6919 = _6917 == _3021;
    assign _6914 = _1560[5:5];
    assign _6916 = _6914 == _3937;
    assign _6920 = _6916 & _6919;
    assign _6923 = _6920 & _6922;
    assign _6924 = _6923 ? _1490 : _6913;
    assign _6925 = _4180 ? _6924 : _6913;
    assign _300 = _6925;
    always @(posedge _377) begin
        if (_375)
            _6913 <= _1512;
        else
            _6913 <= _300;
    end
    assign _6936 = _324[1:1];
    assign _6937 = ~ _6936;
    assign _6932 = _1560[4:0];
    assign _6934 = _6932 == _3027;
    assign _6929 = _1560[5:5];
    assign _6931 = _6929 == _3937;
    assign _6935 = _6931 & _6934;
    assign _6938 = _6935 & _6937;
    assign _6939 = _6938 ? _1490 : _6928;
    assign _6940 = _4180 ? _6939 : _6928;
    assign _301 = _6940;
    always @(posedge _377) begin
        if (_375)
            _6928 <= _1512;
        else
            _6928 <= _301;
    end
    assign _6951 = _324[1:1];
    assign _6952 = ~ _6951;
    assign _6947 = _1560[4:0];
    assign _6949 = _6947 == _3033;
    assign _6944 = _1560[5:5];
    assign _6946 = _6944 == _3937;
    assign _6950 = _6946 & _6949;
    assign _6953 = _6950 & _6952;
    assign _6954 = _6953 ? _1490 : _6943;
    assign _6955 = _4180 ? _6954 : _6943;
    assign _302 = _6955;
    always @(posedge _377) begin
        if (_375)
            _6943 <= _1512;
        else
            _6943 <= _302;
    end
    assign _6965 = { _6943,
                     _6928,
                     _6913,
                     _6898 };
    assign _6962 = g_crc_0[31:31];
    assign _6963 = _5471 ^ _6962;
    assign _6966 = _6963 ? _6965 : _1479;
    assign _6959 = g_crc_0[30:0];
    assign _6961 = { _6959,
                     _1291 };
    assign _6967 = _6961 ^ _6966;
    assign _6956 = g_crc_0[30:0];
    assign _6958 = { _6956,
                     _1291 };
    assign _6968 = g_data_left_0 ? _6967 : _6958;
    assign _6969 = _1835 ? g_crc_0 : _6968;
    assign _6970 = _1911 ? _6969 : g_crc_0;
    assign _6971 = _1903 ? _6970 : g_crc_0;
    assign _6998 = _1822 ? _6997 : _6971;
    assign _7000 = _4022 ? _6999 : _6998;
    assign _7002 = _3764 ? _1479 : _7000;
    assign _303 = _7002;
    always @(posedge _377) begin
        if (_375)
            g_crc_0 <= _1479;
        else
            g_crc_0 <= _303;
    end
    assign _5001 = g_crc_0[31:31];
    assign _5003 = _5001 ^ _5002;
    assign _5470 = g_data_left_0 ? _5469 : _5003;
    assign _5471 = _1835 ? _4067 : _5470;
    assign _7003 = _1911 ? _5471 : g_last_0;
    assign _7004 = _1903 ? _7003 : g_last_0;
    assign _7006 = _1822 ? _7005 : _7004;
    assign _7008 = _4022 ? _3937 : _7006;
    assign _304 = _7008;
    always @(posedge _377) begin
        if (_375)
            g_last_0 <= vdd;
        else
            g_last_0 <= _304;
    end
    assign _4066 = ~ g_last_0;
    assign _4063 = _1826 == _1503;
    assign _4067 = _4063 ? _4066 : gnd;
    assign _7010 = _1653 == _1503;
    assign _7011 = _7010 ? _1643 : g_prev_0;
    assign _7012 = _1822 ? _7011 : g_prev_0;
    assign _7014 = _4022 ? _3937 : _7012;
    assign _305 = _7014;
    always @(posedge _377) begin
        if (_375)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _305;
    end
    assign _4060 = _1643 == g_prev_0;
    assign _7015 = _1749 ? _1643 : _4056;
    assign _7016 = _1822 ? _4056 : _7015;
    assign _306 = _7016;
    always @(posedge _377) begin
        if (_375)
            _4056 <= _1291;
        else
            _4056 <= _306;
    end
    assign _4052 = ~ _1749;
    assign _7018 = _1749 ? _3937 : _4050;
    assign _7020 = _1822 ? _1291 : _7018;
    assign _7022 = _4022 ? _1291 : _7020;
    assign _307 = _7022;
    always @(posedge _377) begin
        if (_375)
            _4050 <= _1291;
        else
            _4050 <= _307;
    end
    assign _4046 = ~ _1627;
    assign _4047 = _1655 & _4046;
    assign _4051 = _4047 & _4050;
    assign _4053 = _4051 & _4052;
    assign _4057 = _4053 ? _4056 : _1643;
    assign _4045 = _1653 == _1503;
    assign _4061 = _4045 ? _4060 : _4057;
    assign _4068 = _4061 == _4067;
    assign _4069 = ~ _4068;
    assign _4070 = _1835 & _4069;
    assign _7033 = _4070 ? _7028 : _7032;
    assign _7024 = g_cnt_0 + _7377;
    assign _7025 = g_data_left_0 ? _7024 : g_cnt_0;
    assign _7026 = _1835 ? g_cnt_0 : _7025;
    assign _7027 = _1911 ? _7026 : g_cnt_0;
    assign _7028 = _1903 ? _7027 : g_cnt_0;
    assign _7034 = _1822 ? _7033 : _7028;
    assign _7036 = _4022 ? _1403 : _7034;
    assign _308 = _7036;
    always @(posedge _377) begin
        if (_375)
            g_cnt_0 <= _1403;
        else
            g_cnt_0 <= _308;
    end
    assign g_data_left_0 = g_cnt_0 < _1856;
    assign _1904 = _1835 | g_data_left_0;
    assign _1911 = _1904 | _1910;
    assign _7053 = _1911 ? _7052 : g_run_0;
    assign _7054 = _1903 ? _7053 : g_run_0;
    assign _7072 = _1822 ? _7071 : _7054;
    assign _7074 = _4022 ? _1299 : _7072;
    assign _309 = _7074;
    always @(posedge _377) begin
        if (_375)
            g_run_0 <= _1299;
        else
            g_run_0 <= _309;
    end
    assign _1834 = g_run_0 == _1833;
    assign _7082 = _324[1:1];
    assign _7083 = ~ _7082;
    assign _7078 = _1560[4:0];
    assign _7080 = _7078 == _2997;
    assign _7075 = _1560[5:5];
    assign _7077 = _7075 == _3937;
    assign _7081 = _7077 & _7080;
    assign _7084 = _7081 & _7083;
    assign _7085 = _7084 ? _1490 : _1825;
    assign _7086 = _4180 ? _7085 : _1825;
    assign _310 = _7086;
    always @(posedge _377) begin
        if (_375)
            _1825 <= _1512;
        else
            _1825 <= _310;
    end
    assign _1826 = _1825[1:0];
    assign _1828 = _1826 == _2812;
    assign _1829 = ~ _1828;
    assign _1835 = _1829 & _1834;
    assign _3916 = ~ _1835;
    assign _3917 = _3916 & g_data_left_0;
    assign _3920 = _3917 & _3919;
    assign _1818 = ~ _1812;
    assign _1819 = _1815 & _1818;
    always @(posedge _377) begin
        if (_375)
            _1815 <= _1291;
        else
            _1815 <= _1812;
    end
    assign _1816 = ~ _1815;
    assign _1808 = _404[7:7];
    assign _1807 = _404[6:6];
    assign _1806 = _404[5:5];
    assign _1805 = _404[4:4];
    assign _1804 = _404[3:3];
    assign _1803 = _404[2:2];
    assign _1802 = _404[1:1];
    assign _1801 = _404[0:0];
    assign _1800 = _1630[2:0];
    always @* begin
        case (_1800)
        0:
            _1809 <= _1801;
        1:
            _1809 <= _1802;
        2:
            _1809 <= _1803;
        3:
            _1809 <= _1804;
        4:
            _1809 <= _1805;
        5:
            _1809 <= _1806;
        6:
            _1809 <= _1807;
        default:
            _1809 <= _1808;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _1812 <= _1291;
        else
            _1812 <= _1809;
    end
    assign _1817 = _1812 & _1816;
    assign _1799 = _1624[2:2];
    assign _1820 = _1799 ? _1819 : _1817;
    assign _1899 = g_ph_0 == _1403;
    assign _1774 = _1749 & _1773;
    assign _1775 = _1774 & g_hoff_0;
    assign _1896 = ~ _1775;
    assign _1895 = ~ _1769;
    assign _1897 = _1895 & _1896;
    assign _1900 = _1897 & _1899;
    assign _1901 = _1658 ? vdd : _1900;
    assign _1902 = _1627 ? _1820 : _1901;
    assign _1893 = ~ _1625;
    assign _1892 = _1621 | _1891;
    assign _1894 = _1892 & _1893;
    assign _1903 = _1894 & _1902;
    assign _3921 = _1903 & _3920;
    assign _3927 = _3921 & _3926;
    assign _7087 = ~ _1625;
    assign _7088 = _1887 & _7087;
    assign _7089 = _7088 & _3927;
    assign _7093 = _7089 ? _1291 : _7091;
    assign _5998 = _322 == _3684;
    assign _7095 = _5998 ? _1291 : _7093;
    assign _6011 = _322 == _3678;
    assign _6009 = _322 == _3690;
    assign _6012 = _6009 | _6011;
    assign _6013 = _6012 | _2593;
    assign _7097 = _6013 ? _1291 : _7095;
    assign _311 = _7097;
    always @(posedge _377) begin
        if (_375)
            _2500 <= _1291;
        else
            _2500 <= _311;
    end
    assign _7099 = _2500 | _7098;
    assign _312 = _7099;
    assign _1888 = ~ _1625;
    assign _7107 = _324[1:1];
    assign _7108 = ~ _7107;
    assign _7103 = _1560[4:0];
    assign _7105 = _7103 == _3129;
    assign _7100 = _1560[5:5];
    assign _7102 = _7100 == _3937;
    assign _7106 = _7102 & _7105;
    assign _7109 = _7106 & _7108;
    assign _7110 = _7109 ? _1490 : _1886;
    assign _7111 = _4180 ? _7110 : _1886;
    assign _313 = _7111;
    always @(posedge _377) begin
        if (_375)
            _1886 <= _1512;
        else
            _1886 <= _313;
    end
    assign _1887 = _1886[7:7];
    assign _1889 = _1887 & _1888;
    assign _1890 = _1652 & _1889;
    assign _1891 = _1890 & _312;
    assign _5514 = _1652 & _1650;
    assign _5513 = _1621 | _829;
    assign _5515 = _5513 | _5514;
    assign _5516 = _5515 | _1891;
    assign _5518 = _5516 & _5517;
    assign _7122 = _5518 ? _7121 : g_ph_0;
    assign _7124 = _4022 ? _1403 : _7122;
    assign _314 = _7124;
    always @(posedge _377) begin
        if (_375)
            g_ph_0 <= _1403;
        else
            g_ph_0 <= _314;
    end
    assign _1770 = g_ph_0 < _1755;
    assign _1700 = _1692[7:7];
    assign _1699 = _1692[6:6];
    assign _1698 = _1692[5:5];
    assign _1697 = _1692[4:4];
    assign _1696 = _1692[3:3];
    assign _1695 = _1692[2:2];
    assign _1694 = _1692[1:1];
    assign _316 = pins_hn;
    always @(posedge _377) begin
        if (_375)
            _1692 <= _1512;
        else
            _1692 <= _316;
    end
    assign _1693 = _1692[0:0];
    always @* begin
        case (_1631)
        0:
            _1701 <= _1693;
        1:
            _1701 <= _1694;
        2:
            _1701 <= _1695;
        3:
            _1701 <= _1696;
        4:
            _1701 <= _1697;
        5:
            _1701 <= _1698;
        6:
            _1701 <= _1699;
        default:
            _1701 <= _1700;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _1704 <= _1291;
        else
            _1704 <= _1701;
    end
    assign _1705 = _1704 == _1643;
    assign _1724 = ~ g_hoff_0;
    assign _1725 = _1724 & _1705;
    assign _1773 = _1725 ? _1772 : _1770;
    assign _1764 = _1729[17:0];
    assign _1762 = _1729[18:18];
    assign _1763 = ~ _1762;
    assign _1765 = { _1763,
                     _1764 };
    assign _1760 = _1757[17:0];
    assign _1751 = _1670[15:1];
    assign _1752 = { _1291,
                     _1751 };
    always @(posedge _377) begin
        if (_375)
            _1755 <= _1403;
        else
            _1755 <= _1752;
    end
    assign _1757 = { gnd,
                     _1755,
                     _1503 };
    assign _1758 = _1757[18:18];
    assign _1759 = ~ _1758;
    assign _1761 = { _1759,
                     _1760 };
    assign _1766 = _1761 < _1765;
    assign _7125 = _1766 | _1773;
    assign _7126 = _1749 & _7125;
    assign _7131 = _7126 ? _7130 : _7129;
    assign _7133 = _4022 ? _1291 : _7131;
    assign _317 = _7133;
    always @(posedge _377) begin
        if (_375)
            g_hoff_0 <= _1291;
        else
            g_hoff_0 <= _317;
    end
    assign _1707 = g_hoff_0 & _1706;
    assign _1723 = _1707 ? _1722 : _1721;
    assign _1729 = { _1723,
                     _1728,
                     vdd };
    assign _1730 = _1729[18:18];
    assign _1731 = ~ _1730;
    assign _1733 = { _1731,
                     _1732 };
    assign _1685 = _1682[17:0];
    assign _1678 = { _1299,
                     _1670 };
    assign _7141 = _324[1:1];
    assign _7142 = ~ _7141;
    assign _7137 = _1560[4:0];
    assign _7139 = _7137 == _2967;
    assign _7134 = _1560[5:5];
    assign _7136 = _7134 == _3937;
    assign _7140 = _7136 & _7139;
    assign _7143 = _7140 & _7142;
    assign _7144 = _7143 ? _1490 : _1669;
    assign _7145 = _4180 ? _7144 : _1669;
    assign _318 = _7145;
    always @(posedge _377) begin
        if (_375)
            _1669 <= _1512;
        else
            _1669 <= _318;
    end
    assign _7153 = _324[1:1];
    assign _7154 = ~ _7153;
    assign _7149 = _1560[4:0];
    assign _7151 = _7149 == _2973;
    assign _7146 = _1560[5:5];
    assign _7148 = _7146 == _3937;
    assign _7152 = _7148 & _7151;
    assign _7155 = _7152 & _7154;
    assign _7156 = _7155 ? _1490 : _1666;
    assign _7157 = _4180 ? _7156 : _1666;
    assign _319 = _7157;
    always @(posedge _377) begin
        if (_375)
            _1666 <= _1512;
        else
            _1666 <= _319;
    end
    assign _1670 = { _1666,
                     _1669 };
    assign _1671 = _1670[15:1];
    assign _1672 = { _1291,
                     _1671 };
    assign _1673 = { _1299,
                     _1672 };
    assign _1674 = _1673[16:0];
    assign _1676 = { _1674,
                     _2812 };
    assign _1679 = _1676 - _1678;
    always @(posedge _377) begin
        if (_375)
            _1682 <= _1741;
        else
            _1682 <= _1679;
    end
    assign _1683 = _1682[18:18];
    assign _1684 = ~ _1683;
    assign _1686 = { _1684,
                     _1685 };
    assign _1734 = _1686 < _1733;
    assign _1748 = _1734 & _1747;
    assign _829 = g_mode_0 == _1562;
    assign _1660 = _1621 | _829;
    assign _1659 = _1650 & _1655;
    assign _1661 = _1659 & _1660;
    assign _1749 = _1661 & _1748;
    assign _1767 = _1749 & _1766;
    assign _1769 = _1767 & _1768;
    assign _1795 = _1769 ? _1794 : _1793;
    assign _1653 = _1624[4:3];
    assign _1655 = _1653 == _1504;
    assign _1656 = ~ _1655;
    assign _1657 = _1652 | _1656;
    assign _1649 = ~ _1627;
    always @(posedge _377) begin
        if (_375)
            _1646 <= _1291;
        else
            _1646 <= _1643;
    end
    assign _1639 = _404[7:7];
    assign _1638 = _404[6:6];
    assign _1637 = _404[5:5];
    assign _1636 = _404[4:4];
    assign _1635 = _404[3:3];
    assign _1634 = _404[2:2];
    assign _1633 = _404[1:1];
    assign _1632 = _404[0:0];
    assign _7165 = _324[1:1];
    assign _7166 = ~ _7165;
    assign _7161 = _1560[4:0];
    assign _7163 = _7161 == _2991;
    assign _7158 = _1560[5:5];
    assign _7160 = _7158 == _3937;
    assign _7164 = _7160 & _7163;
    assign _7167 = _7164 & _7166;
    assign _7168 = _7167 ? _1490 : _1630;
    assign _7169 = _4180 ? _7168 : _1630;
    assign _320 = _7169;
    always @(posedge _377) begin
        if (_375)
            _1630 <= _1512;
        else
            _1630 <= _320;
    end
    assign _1631 = _1630[5:3];
    always @* begin
        case (_1631)
        0:
            _1640 <= _1632;
        1:
            _1640 <= _1633;
        2:
            _1640 <= _1634;
        3:
            _1640 <= _1635;
        4:
            _1640 <= _1636;
        5:
            _1640 <= _1637;
        6:
            _1640 <= _1638;
        default:
            _1640 <= _1639;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _1643 <= _1291;
        else
            _1643 <= _1640;
    end
    assign _1647 = _1643 ^ _1646;
    assign _1648 = _1625 & _1647;
    assign _1650 = _1648 & _1649;
    assign _1658 = _1650 & _1657;
    assign _1798 = _1658 ? _1797 : _1795;
    assign _1627 = _1624[1:1];
    assign _1821 = _1627 ? _1820 : _1798;
    assign _7177 = _324[1:1];
    assign _7178 = ~ _7177;
    assign _7173 = _1560[4:0];
    assign _7175 = _7173 == _2985;
    assign _7170 = _1560[5:5];
    assign _7172 = _7170 == _3937;
    assign _7176 = _7172 & _7175;
    assign _7179 = _7176 & _7178;
    assign _7180 = _7179 ? _1490 : _1624;
    assign _7181 = _4180 ? _7180 : _1624;
    assign _321 = _7181;
    always @(posedge _377) begin
        if (_375)
            _1624 <= _1512;
        else
            _1624 <= _321;
    end
    assign _1625 = _1624[0:0];
    assign _1621 = g_mode_0 == _1504;
    assign _1626 = _1621 & _1625;
    assign _1822 = _1626 & _1821;
    assign _7247 = _1822 ? _7246 : _7195;
    assign _1882 = _322 == _3690;
    assign _7249 = _1882 ? _2812 : _7247;
    assign _6879 = _322 == _3696;
    assign _7256 = _6879 ? _7255 : _7249;
    assign _4022 = _322 == _3684;
    assign _7263 = _4022 ? _7262 : _7256;
    assign _2649 = _926[90:88];
    assign _2648 = _920[90:88];
    assign _2647 = _914[90:88];
    assign _2646 = _400[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _2646;
        1:
            f_w_tx_pin <= _2647;
        2:
            f_w_tx_pin <= _2648;
        default:
            f_w_tx_pin <= _2649;
        endcase
    end
    assign _2642 = _926[87:87];
    assign _2641 = _920[87:87];
    assign _2640 = _914[87:87];
    assign _2639 = _400[87:87];
    always @* begin
        case (f_winner)
        0:
            _2643 <= _2639;
        1:
            _2643 <= _2640;
        2:
            _2643 <= _2641;
        default:
            _2643 <= _2642;
        endcase
    end
    assign _7182 = ~ _2643;
    assign _7183 = _1420 & _7182;
    assign _7185 = _7183 ? f_w_tx_pin : _1299;
    assign _322 = _7185;
    assign _3763 = _322 == _3678;
    assign _3764 = _3763 | _2593;
    assign _7265 = _3764 ? _2812 : _7263;
    assign _323 = _7265;
    always @(posedge _377) begin
        if (_375)
            g_mode_0 <= _2812;
        else
            g_mode_0 <= _323;
    end
    assign _1652 = g_mode_0 == _1503;
    assign _2496 = _1652 | _1621;
    assign _7266 = { _2496,
                     _2470 };
    assign _324 = _7266;
    assign _7274 = _324[0:0];
    assign _7275 = ~ _7274;
    assign _7270 = _1560[4:0];
    assign _7272 = _7270 == _3129;
    assign _7267 = _1560[5:5];
    assign _7269 = _7267 == _1291;
    assign _7273 = _7269 & _7272;
    assign _7276 = _7273 & _7275;
    assign _7277 = _7276 ? _1490 : _2280;
    assign _4179 = _1474 == _3690;
    assign _4180 = _1473 & _4179;
    assign _7278 = _4180 ? _7277 : _2280;
    assign _325 = _7278;
    always @(posedge _377) begin
        if (_375)
            _2280 <= _1512;
        else
            _2280 <= _325;
    end
    assign _2281 = _2280[7:7];
    assign _2465 = _2281 & _2464;
    assign _2469 = _2465 & _2468;
    assign _2471 = _2469 & _2470;
    assign _2476 = _2471 & _2475;
    assign _2481 = _2476 & _2480;
    assign f_pkt_tx_req0 = _2481 & _2360;
    assign _2485 = f_pkt_tx_req0 | _2484;
    assign f_pkt_g0 = _2463 & _2485;
    assign _7279 = f_pkt_g0 & _2484;
    assign _7281 = _7279 | _7280;
    assign _7283 = _7281 | _7282;
    assign _7285 = f_spec_we ? _1291 : _7283;
    assign _326 = _7285;
    always @(posedge _377) begin
        if (_375)
            _1938 <= _1291;
        else
            _1938 <= _326;
    end
    assign _2462 = ~ _1938;
    assign _7289 = _1960 + _3660;
    assign _7290 = _7287 ? _7289 : _1960;
    assign _7292 = _4362 ? _1299 : _7290;
    assign _7293 = _5422 ? _1299 : _7292;
    assign _327 = _7293;
    always @(posedge _377) begin
        if (_375)
            _1960 <= _1299;
        else
            _1960 <= _327;
    end
    assign _1961 = _1960[2:2];
    assign _1962 = ~ _1961;
    assign _1957 = _456 < _3678;
    assign _1963 = _1955 ? _1962 : _1957;
    assign f_fetch_rd = f_in_fetch & _1963;
    assign _1965 = f_fetch_rd | f_sweeping;
    assign _1972 = _1965 | f_store_we;
    assign _2461 = ~ _1972;
    assign _2463 = _2461 & _2462;
    assign _2528 = _2463 & _2527;
    assign _2531 = _2528 & _2530;
    assign _2533 = _2531 & _2532;
    assign _2534 = _2533 & f_in_eval;
    assign _2535 = _2534 & _1945;
    assign _2536 = _2535 & _1949;
    assign _2539 = _2536 & _2538;
    assign _7287 = _2539 | _7286;
    assign _7295 = _4362 ? _1291 : _7287;
    assign _7296 = _5422 ? _1291 : _7295;
    assign _328 = _7296;
    always @(posedge _377) begin
        if (_375)
            _466 <= _1291;
        else
            _466 <= _328;
    end
    assign _7300 = _466 & _7299;
    assign _7301 = _7300 ? _350 : _494;
    assign _329 = _7301;
    always @(posedge _377) begin
        if (_375)
            _494 <= _1578;
        else
            _494 <= _329;
    end
    assign _2621 = _494[63:0];
    assign _5317 = _2621[26:24];
    assign _5316 = _519[26:24];
    assign _5318 = _1955 ? _5317 : _5316;
    assign _5314 = _926[93:91];
    assign _5313 = _920[93:91];
    assign _5312 = _914[93:91];
    assign _5311 = _400[93:91];
    always @* begin
        case (f_winner)
        0:
            _5315 <= _5311;
        1:
            _5315 <= _5312;
        2:
            _5315 <= _5313;
        default:
            _5315 <= _5314;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5318 : _5315;
    assign _7302 = f_a_rst[1:1];
    assign _7303 = f_act_en & _7302;
    assign _7313 = _7303 ? _7312 : _7310;
    assign _7315 = _2590 ? _1403 : _7313;
    assign _330 = _7315;
    always @(posedge _377) begin
        if (_375)
            _443 <= _1403;
        else
            _443 <= _330;
    end
    assign _958 = _914[25:24];
    always @* begin
        case (_958)
        0:
            _959 <= f_clk0;
        1:
            _959 <= _443;
        2:
            _959 <= _446;
        default:
            _959 <= _446;
        endcase
    end
    assign _961 = _959 == _1288;
    assign _1029 = _961 ? _1028 : _1025;
    assign _426 = { f_in_eval,
                    f_in_eval };
    assign _427 = { _426,
                    _426 };
    assign _428 = { _427,
                    _427 };
    assign _926 = _399[511:400];
    assign f_chgmask3 = _926[23:16];
    assign _920 = _399[399:288];
    assign f_chgmask2 = _920[23:16];
    assign f_chgmask0 = _400[23:16];
    always @* begin
        case (f_winner)
        0:
            _7322 <= f_chgmask0;
        1:
            _7322 <= f_chgmask1;
        2:
            _7322 <= f_chgmask2;
        default:
            _7322 <= f_chgmask3;
        endcase
    end
    assign _7323 = _1420 ? _7322 : _1512;
    assign _7324 = ~ _7323;
    assign f_watch = _519[57:50];
    assign _7319 = ~ f_watch;
    assign _7320 = f_changed_all & _7319;
    assign _7325 = _7320 & _7324;
    assign _7316 = _1944[0:0];
    assign _7317 = f_in_eval & _7316;
    assign _7326 = _7317 ? _7325 : _1512;
    always @(posedge _377) begin
        if (_375)
            _7329 <= _1512;
        else
            _7329 <= _7326;
    end
    assign f_kept = _7329;
    assign _429 = f_kept & _428;
    always @(posedge _377) begin
        if (_375)
            _423 <= _1512;
        else
            _423 <= _407;
    end
    assign f_chg_now = _407 ^ _423;
    assign _7331 = _384 == _1504;
    assign _7333 = _7331 ? _1512 : f_changed;
    assign _7330 = _384 == _1503;
    assign _7334 = _7330 ? f_changed_all : _7333;
    assign _7336 = _2590 ? _1512 : _7334;
    assign _332 = _7336;
    always @(posedge _377) begin
        if (_375)
            f_changed <= _1512;
        else
            f_changed <= _332;
    end
    assign _425 = f_changed | f_chg_now;
    assign f_changed_all = _425 | _429;
    assign _952 = f_changed_all & f_chgmask1;
    assign _954 = _952 == _1512;
    assign _955 = ~ _954;
    assign f_chgmask1 = _914[23:16];
    assign _951 = f_chgmask1 == _1512;
    assign _956 = _951 | _955;
    assign _945 = _914[7:0];
    assign _943 = _914[15:8];
    assign _334 = pins_in;
    always @(posedge _377) begin
        if (_375)
            _404 <= _1512;
        else
            _404 <= _334;
    end
    always @(posedge _377) begin
        if (_375)
            _407 <= _1512;
        else
            _407 <= _404;
    end
    assign _944 = _407 ^ _943;
    assign _946 = _944 & _945;
    assign _948 = _946 == _1512;
    assign _914 = _399[287:176];
    assign f_valid1 = _914[111:111];
    assign _949 = f_valid1 & _948;
    assign _957 = _949 & _956;
    assign _1030 = _957 & _1029;
    assign _1040 = _1030 & _1039;
    assign _1079 = _1040 & _1078;
    assign _1080 = f_in_eval & _1079;
    assign _1084 = _1080 & _1083;
    assign f_fire1 = _1084 & _941;
    assign _1233 = f_fire1 ? _1503 : _1231;
    assign f_winner = f_fire0 ? _2812 : _1233;
    always @* begin
        case (f_winner)
        0:
            _7346 <= _4316;
        1:
            _7346 <= _4320;
        2:
            _7346 <= _4325;
        default:
            _7346 <= _4330;
        endcase
    end
    assign _7347 = _7346 == _1432;
    assign _7348 = ~ _7347;
    assign _7349 = _7348 ? _7346 : _1432;
    assign _7340 = _2590 ? _2586 : _7339;
    assign _335 = _7340;
    always @(posedge _377) begin
        if (_375)
            _7339 <= _7794;
        else
            _7339 <= _335;
    end
    assign f_policy = _519[59:58];
    assign _7343 = f_policy == _1504;
    assign _7344 = _7343 ? _7339 : _1432;
    assign _7345 = f_viol_now ? _7344 : _1432;
    assign _7350 = _1420 ? _7349 : _7345;
    assign _7341 = _384 == _1504;
    assign _7351 = _7341 ? _7350 : _1432;
    assign _7352 = _2590 ? _2581 : _7351;
    assign _336 = _7352;
    always @(posedge _377) begin
        if (_375)
            _1432 <= _7794;
        else
            _1432 <= _336;
    end
    assign _4316 = _400[110:105];
    assign _4317 = _4316 == _1432;
    assign _4318 = ~ _4317;
    assign _4319 = f_valid0 & _4318;
    assign _4324 = _4319 | _4323;
    assign _4329 = _4324 | _4328;
    assign _4334 = _4329 | _4333;
    assign _4315 = f_in_eval & _1945;
    assign _4335 = _4315 & _4334;
    assign _4362 = _4335 & _4361;
    assign _7354 = _4362 ? _3937 : _1949;
    assign _5420 = ~ _1955;
    assign _5421 = f_in_fetch & _5420;
    assign _5419 = _2590 | _2605;
    assign _5422 = _5419 | _5421;
    assign _7356 = _5422 ? _1291 : _7354;
    assign _337 = _7356;
    always @(posedge _377) begin
        if (_375)
            _1949 <= _1291;
        else
            _1949 <= _337;
    end
    assign _7369 = _1490[1:0];
    assign _7365 = _1560[3:0];
    assign _7367 = _7365 == _2388;
    assign _7362 = _1560[4:4];
    assign _7363 = ~ _7362;
    assign _7360 = _1560[5:5];
    assign _7358 = _1474 == _1299;
    assign _7359 = _1473 & _7358;
    assign _7361 = _7359 & _7360;
    assign _7364 = _7361 & _7363;
    assign _7368 = _7364 & _7367;
    assign _7370 = _7368 ? _7369 : _1944;
    assign _338 = _7370;
    always @(posedge _377) begin
        if (_375)
            _1944 <= _2812;
        else
            _1944 <= _338;
    end
    assign _1945 = _1944[1:1];
    assign _1940 = _456 == _1299;
    assign _1941 = f_in_fetch & _1940;
    assign _1946 = _1941 & _1945;
    assign _1950 = _1946 & _1949;
    assign _1955 = _1950 & _1954;
    assign _2605 = _1955 & _2604;
    assign _2595 = _456 == _3678;
    assign _2596 = f_in_fetch & _2595;
    assign f_entry_now = _2596 | _2605;
    assign f_act_en = f_entry_now | _1420;
    assign _7372 = f_act_en & _7371;
    assign _7382 = _7372 ? _7381 : _7379;
    assign _7384 = _2590 ? _1403 : _7382;
    assign _339 = _7384;
    always @(posedge _377) begin
        if (_375)
            f_clk0 <= _1403;
        else
            f_clk0 <= _339;
    end
    assign _2848 = _519[33:32];
    always @* begin
        case (_2848)
        0:
            _2849 <= f_clk0;
        1:
            _2849 <= _443;
        2:
            _2849 <= _446;
        default:
            _2849 <= _446;
        endcase
    end
    assign _2847 = _519[49:34];
    assign _2850 = _2847 < _2849;
    assign _519 = _399[63:0];
    assign _2845 = _519[31:31];
    assign _2843 = ~ _1420;
    assign _2844 = f_in_eval & _2843;
    assign _2846 = _2844 & _2845;
    assign _2851 = _2846 & _2850;
    assign _2856 = _2851 & _2855;
    assign _2878 = _2856 | f_unexp_now;
    assign f_viol_now = _2878 | f_amb_now;
    assign _7390 = f_viol_now ? _7389 : _456;
    assign _7393 = _1420 ? _7392 : _7390;
    assign _7386 = _384 == _1504;
    assign _7394 = _7386 ? _7393 : _456;
    assign _7385 = _384 == _1503;
    assign _7399 = _7385 ? _7398 : _7394;
    assign _7401 = _2590 ? _1299 : _7399;
    assign _340 = _7401;
    always @(posedge _377) begin
        if (_375)
            _456 <= _1299;
        else
            _456 <= _340;
    end
    assign _458 = _456 == _1299;
    assign f_in_fetch = _384 == _1503;
    assign _459 = f_in_fetch & _458;
    assign _7406 = _459 ? _470 : _7405;
    assign _7402 = _384 == _1503;
    assign _7407 = _7402 ? _7406 : _389;
    assign _341 = _7407;
    always @(posedge _377) begin
        if (_375)
            _389 <= _1578;
        else
            _389 <= _341;
    end
    assign _399 = { _389,
                    _392,
                    _395,
                    _398 };
    assign _400 = _399[175:64];
    assign f_valid0 = _400[111:111];
    assign _414 = f_valid0 & _413;
    assign _436 = _414 & _435;
    assign _762 = _436 & _761;
    assign _852 = _762 & _851;
    assign _899 = _852 & _898;
    assign f_in_eval = _384 == _1504;
    assign _900 = f_in_eval & _899;
    assign _909 = _900 & _908;
    assign f_fire0 = _909 & _941;
    assign _1319 = f_fire0 | f_fire1;
    assign _1320 = _1319 | f_fire2;
    assign _1420 = _1320 | f_fire3;
    assign _7671 = _1420 ? _7670 : _7668;
    assign _7656 = _384 == _1562;
    assign _7658 = _7656 ? _2812 : _384;
    assign _7654 = _384 == _1504;
    assign _7672 = _7654 ? _7671 : _7658;
    assign _7653 = _384 == _1503;
    assign _7675 = _7653 ? _7674 : _7672;
    assign _7410 = _1490[1:1];
    assign _7409 = _3859 == _2453;
    assign _7411 = _7409 ? _7410 : _1291;
    assign _7412 = _3857 ? _7411 : _1291;
    assign _342 = _7412;
    always @(posedge _377) begin
        if (_375)
            _2593 <= _1291;
        else
            _2593 <= _342;
    end
    assign _7677 = _2593 ? _2812 : _7675;
    assign _7415 = _1490[5:0];
    assign _7414 = _3859 == _2438;
    assign _7416 = _7414 ? _7415 : _2586;
    assign _7417 = _3857 ? _7416 : _2586;
    assign _343 = _7417;
    always @(posedge _377) begin
        if (_375)
            _2586 <= _7794;
        else
            _2586 <= _343;
    end
    assign _2587 = { gnd,
                     _2586 };
    assign _2588 = _2587 < _1602;
    assign _7420 = _1490[5:0];
    assign _7419 = _3859 == _2443;
    assign _7421 = _7419 ? _7420 : _2581;
    assign _7422 = _3857 ? _7421 : _2581;
    assign _344 = _7422;
    always @(posedge _377) begin
        if (_375)
            _2581 <= _7794;
        else
            _2581 <= _344;
    end
    assign gnd = 1'b0;
    assign _2582 = { gnd,
                     _2581 };
    assign _2583 = _2582 < _1602;
    assign _2589 = _2583 & _2588;
    assign _7429 = _7428 ? _1490 : _7425;
    assign _7430 = _3948 ? _7429 : _7425;
    assign _345 = _7430;
    always @(posedge _377) begin
        if (_375)
            _7425 <= _1512;
        else
            _7425 <= _345;
    end
    assign _7437 = _7436 ? _1490 : _7433;
    assign _7438 = _3948 ? _7437 : _7433;
    assign _346 = _7438;
    always @(posedge _377) begin
        if (_375)
            _7433 <= _1512;
        else
            _7433 <= _346;
    end
    assign _7445 = _7444 ? _1490 : _7441;
    assign _7446 = _3948 ? _7445 : _7441;
    assign _347 = _7446;
    always @(posedge _377) begin
        if (_375)
            _7441 <= _1512;
        else
            _7441 <= _347;
    end
    assign _7453 = _7452 ? _1490 : _7449;
    assign _7454 = _3948 ? _7453 : _7449;
    assign _348 = _7454;
    always @(posedge _377) begin
        if (_375)
            _7449 <= _1512;
        else
            _7449 <= _348;
    end
    assign _7642 = { _7449,
                     _7441,
                     _7433,
                     _7425 };
    assign _7640 = 32'b11111111111111111111111111111111;
    assign _7569 = 32'b11101101101110001000001100100000;
    assign _7567 = _7561[31:1];
    assign _7568 = { _1291,
                     _7567 };
    assign _7570 = _7568 ^ _7569;
    assign _7564 = _7561[31:1];
    assign _7565 = { _1291,
                     _7564 };
    assign _7557 = _7551[31:1];
    assign _7558 = { _1291,
                     _7557 };
    assign _7560 = _7558 ^ _7569;
    assign _7554 = _7551[31:1];
    assign _7555 = { _1291,
                     _7554 };
    assign _7547 = _7541[31:1];
    assign _7548 = { _1291,
                     _7547 };
    assign _7550 = _7548 ^ _7569;
    assign _7544 = _7541[31:1];
    assign _7545 = { _1291,
                     _7544 };
    assign _7537 = _7531[31:1];
    assign _7538 = { _1291,
                     _7537 };
    assign _7540 = _7538 ^ _7569;
    assign _7534 = _7531[31:1];
    assign _7535 = { _1291,
                     _7534 };
    assign _7527 = _7521[31:1];
    assign _7528 = { _1291,
                     _7527 };
    assign _7530 = _7528 ^ _7569;
    assign _7524 = _7521[31:1];
    assign _7525 = { _1291,
                     _7524 };
    assign _7517 = _7511[31:1];
    assign _7518 = { _1291,
                     _7517 };
    assign _7520 = _7518 ^ _7569;
    assign _7514 = _7511[31:1];
    assign _7515 = { _1291,
                     _7514 };
    assign _7507 = _7501[31:1];
    assign _7508 = { _1291,
                     _7507 };
    assign _7510 = _7508 ^ _7569;
    assign _7504 = _7501[31:1];
    assign _7505 = { _1291,
                     _7504 };
    assign _7497 = _7491[31:1];
    assign _7498 = { _1291,
                     _7497 };
    assign _7500 = _7498 ^ _7569;
    assign _7494 = _7491[31:1];
    assign _7495 = { _1291,
                     _7494 };
    assign _7488 = _350[127:120];
    assign _7487 = _350[119:112];
    assign _7486 = _350[111:104];
    assign _7485 = _350[103:96];
    assign _7484 = _350[95:88];
    assign _7483 = _350[87:80];
    assign _7482 = _350[79:72];
    assign _7481 = _350[71:64];
    assign _7480 = _350[63:56];
    assign _7479 = _350[55:48];
    assign _7478 = _350[47:40];
    assign _7477 = _350[39:32];
    assign _7476 = _350[31:24];
    assign _7475 = _350[23:16];
    assign _7474 = _350[15:8];
    assign _350 = ram_rec_rdata;
    assign _7473 = _350[7:0];
    assign _7470 = 13'b0000000000001;
    assign _7471 = f_sw_cnt - _7470;
    assign _7472 = _7471[3:0];
    always @* begin
        case (_7472)
        0:
            _7489 <= _7473;
        1:
            _7489 <= _7474;
        2:
            _7489 <= _7475;
        3:
            _7489 <= _7476;
        4:
            _7489 <= _7477;
        5:
            _7489 <= _7478;
        6:
            _7489 <= _7479;
        7:
            _7489 <= _7480;
        8:
            _7489 <= _7481;
        9:
            _7489 <= _7482;
        10:
            _7489 <= _7483;
        11:
            _7489 <= _7484;
        12:
            _7489 <= _7485;
        13:
            _7489 <= _7486;
        14:
            _7489 <= _7487;
        default:
            _7489 <= _7488;
        endcase
    end
    assign _7490 = { _4085,
                     _7489 };
    assign _7467 = f_sw_cnt == _1306;
    assign _7468 = ~ _7467;
    assign _7572 = _7468 ? _7571 : _7465;
    assign _7465 = _7460 ? _7640 : _7463;
    assign _7573 = f_sweeping ? _7572 : _7465;
    assign _351 = _7573;
    always @(posedge _377) begin
        if (_375)
            _7463 <= _7640;
        else
            _7463 <= _351;
    end
    assign _7491 = _7463 ^ _7490;
    assign _7492 = _7491[0:0];
    assign _7501 = _7492 ? _7500 : _7495;
    assign _7502 = _7501[0:0];
    assign _7511 = _7502 ? _7510 : _7505;
    assign _7512 = _7511[0:0];
    assign _7521 = _7512 ? _7520 : _7515;
    assign _7522 = _7521[0:0];
    assign _7531 = _7522 ? _7530 : _7525;
    assign _7532 = _7531[0:0];
    assign _7541 = _7532 ? _7540 : _7535;
    assign _7542 = _7541[0:0];
    assign _7551 = _7542 ? _7550 : _7545;
    assign _7552 = _7551[0:0];
    assign _7561 = _7552 ? _7560 : _7555;
    assign _7562 = _7561[0:0];
    assign _7571 = _7562 ? _7570 : _7565;
    assign _7641 = _7571 ^ _7640;
    assign f_sw_match = _7641 == _7642;
    assign _7644 = f_sw_last ? f_sw_match : _7639;
    assign _7646 = _7627 ? _1291 : _7644;
    assign _1970 = ~ f_sweeping;
    assign _1969 = _1968 & _1540;
    assign f_store_we = _1969 & _1970;
    assign _7634 = f_store_we | _7624;
    assign _7635 = _7634 | f_spec_we;
    assign _7637 = _7635 ? _1291 : f_image_valid;
    assign _7639 = _7460 ? _1291 : _7637;
    assign _1601 = 7'b1000000;
    assign _7586 = _1601 < _7576;
    assign _7580 = _1490[6:0];
    assign _7581 = _7579 ? _7580 : _7576;
    assign _7582 = _3948 ? _7581 : _7576;
    assign _352 = _7582;
    always @(posedge _377) begin
        if (_375)
            _7576 <= _1499;
        else
            _7576 <= _352;
    end
    assign _7584 = _7576 == _1499;
    assign _7587 = _7584 | _7586;
    assign _7589 = _7587 ? _1601 : _7576;
    assign _7590 = f_spec_we ? _7589 : _1602;
    assign _353 = _7590;
    always @(posedge _377) begin
        if (_375)
            _1602 <= _1601;
        else
            _1602 <= _353;
    end
    assign _1604 = { _1602,
                     _7794 };
    assign _7594 = f_sw_cnt + _7470;
    assign _7592 = _7460 ? _1306 : f_sw_cnt;
    assign _7595 = f_sweeping ? _7594 : _7592;
    assign _354 = _7595;
    always @(posedge _377) begin
        if (_375)
            f_sw_cnt <= _1306;
        else
            f_sw_cnt <= _354;
    end
    assign f_sw_last = f_sw_cnt == _1604;
    assign _7630 = f_sw_last ? _1291 : _7620;
    assign _7577 = _1560[3:0];
    assign _7579 = _7577 == _2383;
    assign _7598 = _7579 ? _3937 : _1291;
    assign _7599 = _3948 ? _7598 : _1291;
    assign _355 = _7599;
    always @(posedge _377) begin
        if (_375)
            _4105 <= _1291;
        else
            _4105 <= _355;
    end
    assign f_spec_we = _4105 & _1540;
    assign _7426 = _1560[3:0];
    assign _7428 = _7426 == _2413;
    assign _7602 = _7428 ? _3937 : _1291;
    assign _7434 = _1560[3:0];
    assign _7436 = _7434 == _2408;
    assign _7604 = _7436 ? _3937 : _7602;
    assign _7442 = _1560[3:0];
    assign _7444 = _7442 == _2403;
    assign _7606 = _7444 ? _3937 : _7604;
    assign _7450 = _1560[3:0];
    assign _7452 = _7450 == _2398;
    assign _7608 = _7452 ? _3937 : _7606;
    assign _3947 = _1560[4:4];
    assign _3944 = _1560[5:5];
    assign _3945 = ~ _3944;
    assign _3942 = _1474 == _1299;
    assign _3943 = _1473 & _3942;
    assign _3946 = _3943 & _3945;
    assign _3948 = _3946 & _3947;
    assign _7609 = _3948 ? _7608 : _1291;
    assign _356 = _7609;
    always @(posedge _377) begin
        if (_375)
            _7624 <= _1291;
        else
            _7624 <= _356;
    end
    assign _2544 = _1560[3:0];
    assign _2546 = _2544 == _2377;
    assign _7612 = _2546 ? _3937 : _1291;
    assign _1575 = _1474 == _3660;
    assign _1576 = _1473 & _1575;
    assign _7613 = _1576 ? _7612 : _1291;
    assign _357 = _7613;
    always @(posedge _377) begin
        if (_375)
            _1968 <= _1291;
        else
            _1968 <= _357;
    end
    assign _7621 = _2574 | _1968;
    assign _7625 = _7621 | _7624;
    assign _7626 = _7625 | f_spec_we;
    assign _7627 = f_sweeping & _7626;
    assign _7632 = _7627 ? _1291 : _7630;
    assign _7459 = ~ f_sweeping;
    assign _7616 = _1490[4:4];
    assign _7615 = _3859 == _2453;
    assign _7617 = _7615 ? _7616 : _1291;
    assign _7618 = _3857 ? _7617 : _1291;
    assign _358 = _7618;
    always @(posedge _377) begin
        if (_375)
            _7457 <= _1291;
        else
            _7457 <= _358;
    end
    assign _7458 = _7457 & _1540;
    assign _7460 = _7458 & _7459;
    assign _7620 = _7460 ? _3937 : f_sweeping;
    assign _7633 = f_sweeping ? _7632 : _7620;
    assign _359 = _7633;
    always @(posedge _377) begin
        if (_375)
            f_sweeping <= _1291;
        else
            f_sweeping <= _359;
    end
    assign _7647 = f_sweeping ? _7646 : _7639;
    assign _360 = _7647;
    always @(posedge _377) begin
        if (_375)
            f_image_valid <= _1291;
        else
            f_image_valid <= _360;
    end
    assign _7650 = _1490[0:0];
    assign _3859 = _1560[3:0];
    assign _7649 = _3859 == _2453;
    assign _7651 = _7649 ? _7650 : _1291;
    assign _3855 = _1560[4:4];
    assign _3856 = ~ _3855;
    assign _3852 = _1560[5:5];
    assign _3853 = ~ _3852;
    assign _3850 = _1474 == _1299;
    assign _1472 = ~ _1471;
    assign _1467 = _1461 & _1466;
    assign _1473 = _1467 & _1472;
    assign _3851 = _1473 & _3850;
    assign _3854 = _3851 & _3853;
    assign _3857 = _3854 & _3856;
    assign _7652 = _3857 ? _7651 : _1291;
    assign _361 = _7652;
    always @(posedge _377) begin
        if (_375)
            _2574 <= _1291;
        else
            _2574 <= _361;
    end
    assign _2578 = _2574 & f_image_valid;
    assign _2590 = _2578 & _2589;
    assign _7679 = _2590 ? _1503 : _7677;
    assign _362 = _7679;
    always @(posedge _377) begin
        if (_375)
            _384 <= _2812;
        else
            _384 <= _362;
    end
    assign _1540 = _384 == _2812;
    assign _2838 = ~ _1540;
    assign _363 = _2838;
    assign _7743 = { _363,
                     _122,
                     _120,
                     _113,
                     _7741,
                     _7742,
                     _110,
                     _109 };
    assign _7740 = _1560[3:0];
    always @* begin
        case (_7740)
        0:
            _7757 <= _7743;
        1:
            _7757 <= _1423;
        2:
            _7757 <= _7745;
        3:
            _7757 <= _7747;
        4:
            _7757 <= _2695;
        5:
            _7757 <= _808;
        6:
            _7757 <= _7748;
        7:
            _7757 <= _7750;
        8:
            _7757 <= _7751;
        9:
            _7757 <= _7752;
        10:
            _7757 <= _7753;
        11:
            _7757 <= _7754;
        12:
            _7757 <= _7755;
        13:
            _7757 <= _7756;
        14:
            _7757 <= _5279;
        default:
            _7757 <= _5272;
        endcase
    end
    assign _7739 = _1560[4:4];
    assign _7775 = _7739 ? _7774 : _7757;
    assign _7698 = _1560[15:3];
    assign _7700 = { _7698,
                     _1299 };
    assign _7697 = _1560 + _7377;
    assign _7692 = _1560[2:0];
    assign _7694 = _7692 == _3684;
    assign _7691 = _1474 == _3672;
    assign _7695 = _7691 & _7694;
    assign _7701 = _7695 ? _7700 : _7697;
    assign _7687 = _1560[15:8];
    assign _7688 = { _7687,
                     _1490 };
    assign _7684 = _1560[7:0];
    assign _7685 = { _1490,
                     _7684 };
    assign _7683 = _1464 == _1503;
    assign _7686 = _7683 ? _7685 : _1560;
    assign _7681 = _1464 == _1504;
    assign _7689 = _7681 ? _7688 : _7686;
    assign _7702 = _1466 ? _7701 : _7689;
    assign _7703 = _1461 ? _7702 : _1560;
    assign _364 = _7703;
    always @(posedge _377) begin
        if (_375)
            _1560 <= _1403;
        else
            _1560 <= _364;
    end
    assign _7738 = _1560[5:5];
    assign _7798 = _7738 ? _7797 : _7775;
    assign _1474 = _1470[2:0];
    always @* begin
        case (_1474)
        0:
            _7822 <= _7798;
        1:
            _7822 <= _1512;
        2:
            _7822 <= _7805;
        3:
            _7822 <= _7815;
        4:
            _7822 <= _1512;
        5:
            _7822 <= _7818;
        6:
            _7822 <= _1512;
        default:
            _7822 <= _7821;
        endcase
    end
    assign _366 = mosi;
    always @(posedge _377) begin
        if (_375)
            _1486 <= _1291;
        else
            _1486 <= _366;
    end
    always @(posedge _377) begin
        if (_375)
            _1489 <= _1291;
        else
            _1489 <= _1486;
    end
    assign _7704 = _1490[6:0];
    assign _7705 = _1455 ? _7704 : _1483;
    assign _367 = _7705;
    always @(posedge _377) begin
        if (_375)
            _1483 <= _1499;
        else
            _1483 <= _367;
    end
    assign _1490 = { _1483,
                     _1489 };
    assign _7711 = _1464 == _2812;
    assign _7712 = _7711 ? _1490 : _1470;
    assign _7713 = _1461 ? _7712 : _1470;
    assign _7715 = _7709 ? _1512 : _7713;
    assign _368 = _7715;
    always @(posedge _377) begin
        if (_375)
            _1470 <= _1512;
        else
            _1470 <= _368;
    end
    assign _1471 = _1470[7:7];
    assign _7720 = _1464 + _1503;
    assign _7717 = _1464 == _1562;
    assign _7718 = ~ _7717;
    assign _7721 = _7718 ? _7720 : _1464;
    assign _1460 = _1458 == _3696;
    assign _1461 = _1455 & _1460;
    assign _7722 = _1461 ? _7721 : _1464;
    assign _7724 = _7709 ? _2812 : _7722;
    assign _369 = _7724;
    always @(posedge _377) begin
        if (_375)
            _1464 <= _2812;
        else
            _1464 <= _369;
    end
    assign _1466 = _1464 == _1562;
    assign _7736 = _1466 & _1471;
    assign _7823 = _7736 ? _7822 : _1512;
    assign _7733 = _7732[6:0];
    assign _7735 = { _7733,
                     _1291 };
    assign _7726 = _1458 + _3660;
    assign _1454 = ~ _1453;
    assign _1450 = _1443 & _1449;
    assign _1455 = _1450 & _1454;
    assign _7727 = _1455 ? _7726 : _1458;
    assign _7729 = _7709 ? _1299 : _7727;
    assign _370 = _7729;
    always @(posedge _377) begin
        if (_375)
            _1458 <= _1299;
        else
            _1458 <= _370;
    end
    assign _4088 = _1458 == _1299;
    assign _7824 = _4088 ? _7823 : _7735;
    always @(posedge _377) begin
        if (_375)
            _1453 <= _1291;
        else
            _1453 <= _1449;
    end
    assign _372 = sck;
    always @(posedge _377) begin
        if (_375)
            _1446 <= _1291;
        else
            _1446 <= _372;
    end
    always @(posedge _377) begin
        if (_375)
            _1449 <= _1291;
        else
            _1449 <= _1446;
    end
    assign _4081 = ~ _1449;
    assign _4082 = _1443 & _4081;
    assign _4083 = _4082 & _1453;
    assign _7825 = _4083 ? _7824 : _7732;
    assign _7708 = ~ _1442;
    always @(posedge _377) begin
        if (_375)
            _7707 <= vdd;
        else
            _7707 <= _1442;
    end
    assign _7709 = _7707 & _7708;
    assign _7829 = _7709 ? _7828 : _7825;
    assign _373 = _7829;
    always @(posedge _377) begin
        if (_375)
            _7732 <= _1512;
        else
            _7732 <= _373;
    end
    assign _7830 = _7732[7:7];
    assign vdd = 1'b1;
    assign _375 = clear;
    assign _377 = clock;
    assign _379 = cs_n;
    always @(posedge _377) begin
        if (_375)
            _1440 <= vdd;
        else
            _1440 <= _379;
    end
    always @(posedge _377) begin
        if (_375)
            _1442 <= vdd;
        else
            _1442 <= _1440;
    end
    assign _1443 = ~ _1442;
    assign _7831 = _1443 & _7830;
    assign miso = _7831;
    assign irq = _2911;
    assign viol = _2882;
    assign entry = f_in_fetch;
    assign dbg = _2877;
    assign pins_out = _2825;
    assign pins_oe = _2788;
    assign ram_rec_addr = _2571;
    assign ram_rec_re = _2540;
    assign ram_rec_we = _2459;
    assign ram_rec_wdata = _2458;
    assign ram_cov_addr = _1573;
    assign ram_cov_re = _1554;
    assign ram_cov_we = _1551;
    assign ram_cov_wdata = _1535;

endmodule
