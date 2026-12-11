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
    wire [2:0] f_beat;
    wire [1:0] _2571;
    wire [7:0] _2572;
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
    wire [7:0] _2573;
    wire [7:0] _2788;
    wire [7:0] _2789;
    wire [7:0] _2635;
    wire [7:0] _2634;
    wire [7:0] _2636;
    wire [7:0] _2632;
    wire [7:0] _2631;
    wire [7:0] _2630;
    wire [7:0] _2629;
    reg [7:0] _2633;
    wire [7:0] _2637;
    wire [7:0] _2638;
    wire [7:0] _2627;
    wire [7:0] _2628;
    wire [7:0] _2639;
    wire [7:0] _2689;
    wire [7:0] _2690;
    wire [7:0] _2692;
    wire [7:0] _2694;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2790;
    wire [7:0] _2826;
    wire _2785;
    wire _2784;
    wire _2782;
    wire _2783;
    wire _2781;
    wire _2780;
    wire _2779;
    wire [2:0] _2778;
    reg _2786;
    wire _2776;
    wire _2775;
    wire _2773;
    wire _2774;
    wire _2772;
    wire _2771;
    wire _2770;
    wire [2:0] _2769;
    reg _2777;
    wire _2767;
    wire _2766;
    wire _2764;
    wire _2765;
    wire _2763;
    wire _2762;
    wire _2761;
    wire [2:0] _2760;
    reg _2768;
    wire _2758;
    wire _2757;
    wire _2755;
    wire _2756;
    wire _2754;
    wire _2753;
    wire _2752;
    wire [2:0] _2751;
    reg _2759;
    wire _2749;
    wire _2748;
    wire _2746;
    wire _2747;
    wire _2745;
    wire _2744;
    wire _2743;
    wire [2:0] _2742;
    reg _2750;
    wire _2740;
    wire _2739;
    wire _2737;
    wire _2738;
    wire _2736;
    wire _2735;
    wire _2734;
    wire [2:0] _2733;
    reg _2741;
    wire _2731;
    wire _2730;
    wire _2728;
    wire _2729;
    wire _2727;
    wire _2726;
    wire _2725;
    wire [2:0] _2724;
    reg _2732;
    wire _2722;
    wire _2721;
    wire _2717;
    wire _2718;
    wire _2716;
    wire _2715;
    wire [3:0] _2817;
    wire [7:0] _2819;
    wire [1:0] _2814;
    wire [5:0] _2813;
    wire [7:0] _2815;
    wire [6:0] _2809;
    wire [7:0] _2811;
    wire _2808;
    wire [7:0] _2812;
    wire _2807;
    wire [7:0] _2816;
    wire _2806;
    wire [7:0] _2820;
    wire [7:0] _2821;
    wire [3:0] _2684;
    wire [7:0] _2686;
    wire [5:0] _2680;
    wire [7:0] _2682;
    wire [6:0] _2676;
    wire [7:0] _2678;
    wire [7:0] _2673;
    wire [7:0] _2672;
    wire [7:0] _2671;
    reg [7:0] _2675;
    wire _2655;
    wire [7:0] _2679;
    wire _2654;
    wire [7:0] _2683;
    wire _2653;
    wire [7:0] _2687;
    wire _2640;
    wire f_a_tx_en;
    wire [7:0] _2688;
    wire [7:0] _2804;
    wire [7:0] _2799;
    wire [7:0] _2798;
    wire [7:0] _2800;
    wire [7:0] _2796;
    wire [7:0] _2795;
    wire [7:0] _2794;
    wire [7:0] _2793;
    reg [7:0] _2797;
    wire [7:0] _2801;
    wire [7:0] _2802;
    wire [7:0] _2624;
    wire [7:0] _2622;
    wire [7:0] _2625;
    wire [7:0] _2620;
    wire [7:0] _2619;
    wire [7:0] _2618;
    wire [7:0] _2617;
    reg [7:0] _2621;
    wire [7:0] f_a_mask;
    wire [7:0] _2791;
    wire [7:0] _2792;
    wire [7:0] _2803;
    wire [7:0] _2805;
    wire [7:0] _2822;
    wire _2611;
    wire f_drive;
    wire _2613;
    wire [7:0] _2823;
    wire [7:0] _2825;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2712;
    wire [23:0] _2707;
    wire [2:0] _2708;
    reg _2723;
    wire [7:0] _2787;
    wire [7:0] _2827;
    reg [1:0] _2871;
    wire [3:0] _2878;
    reg _2837;
    wire [3:0] _2844;
    reg [1:0] _2833;
    wire [1:0] _2830;
    wire [3:0] _2834;
    wire [3:0] _2829;
    wire [1:0] _2828;
    reg [3:0] _2879;
    reg _2884;
    wire _7829;
    wire _7828;
    wire [7:0] _7830;
    wire [7:0] _2940;
    wire [7:0] _34;
    reg [7:0] _2919;
    wire [7:0] _35;
    wire [7:0] _7823;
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
    wire _3072;
    wire _3073;
    reg [7:0] _3074;
    wire [4:0] _3065;
    wire _3066;
    wire _3067;
    reg [7:0] _3068;
    wire [4:0] _3059;
    wire _3060;
    wire _3061;
    reg [7:0] _3062;
    wire [4:0] _3053;
    wire _3054;
    wire _3055;
    reg [7:0] _3056;
    wire [4:0] _3047;
    wire _3048;
    wire _3049;
    reg [7:0] _3050;
    wire [4:0] _3041;
    wire _3042;
    wire _3043;
    reg [7:0] _3044;
    wire [4:0] _3035;
    wire _3036;
    wire _3037;
    reg [7:0] _3038;
    wire [4:0] _3029;
    wire _3030;
    wire _3031;
    reg [7:0] _3032;
    wire [4:0] _3023;
    wire _3024;
    wire _3025;
    reg [7:0] _3026;
    wire [4:0] _3017;
    wire _3018;
    wire _3019;
    reg [7:0] _3020;
    wire [4:0] _3011;
    wire _3012;
    wire _3013;
    reg [7:0] _3014;
    wire [4:0] _3005;
    wire _3006;
    wire _3007;
    reg [7:0] _3008;
    wire [4:0] _2999;
    wire _3000;
    wire _3001;
    reg [7:0] _3002;
    wire [4:0] _2993;
    wire _2994;
    wire _2995;
    reg [7:0] _2996;
    wire [4:0] _2987;
    wire _2988;
    wire _2989;
    reg [7:0] _2990;
    wire [4:0] _2981;
    wire _2982;
    wire _2983;
    reg [7:0] _2984;
    wire [4:0] _2975;
    wire _2976;
    wire _2977;
    reg [7:0] _2978;
    wire [4:0] _2969;
    wire [4:0] _2951;
    wire [4:0] _2952;
    wire [4:0] _2946;
    wire [4:0] _2947;
    wire [4:0] _2953;
    reg [4:0] _2956;
    wire [4:0] _36;
    wire _2970;
    wire _2971;
    reg [7:0] _2972;
    wire [4:0] _2965;
    wire [4:0] _2966;
    wire [4:0] _37;
    reg [4:0] _2950;
    reg [7:0] _3159;
    wire [7:0] _38;
    wire [7:0] _7820;
    wire [7:0] _7814;
    wire [7:0] _7813;
    wire [7:0] _7812;
    wire [7:0] _7811;
    wire [7:0] _7810;
    wire [2:0] _3698;
    wire _3699;
    wire _3700;
    wire [47:0] _3697;
    reg [47:0] _3701;
    wire [2:0] _3692;
    wire _3693;
    wire _3694;
    reg [47:0] _3695;
    wire [2:0] _3686;
    wire _3687;
    wire _3688;
    reg [47:0] _3689;
    wire [2:0] _3680;
    wire _3681;
    wire _3682;
    reg [47:0] _3683;
    wire [2:0] _3674;
    wire _3675;
    wire _3676;
    reg [47:0] _3677;
    wire [2:0] _3668;
    wire _3669;
    wire _3670;
    reg [47:0] _3671;
    wire [2:0] _3662;
    wire _3663;
    wire _3664;
    reg [47:0] _3665;
    wire [2:0] _3168;
    wire [2:0] _3169;
    wire [2:0] _39;
    reg [2:0] _3166;
    wire _3657;
    wire _3658;
    wire [1:0] _2866;
    wire [1:0] _2868;
    wire [2:0] _3637;
    wire [28:0] _3177;
    wire [28:0] _3176;
    wire [28:0] _3179;
    wire [28:0] _3180;
    wire [2:0] _3173;
    wire _3175;
    wire [28:0] _3181;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3635;
    wire [2:0] _3199;
    wire _3195;
    wire _3196;
    wire _3193;
    wire _3197;
    wire [2:0] _3200;
    wire _3190;
    wire _3191;
    wire _3188;
    wire _3187;
    wire _3189;
    wire _3192;
    wire [2:0] _3202;
    wire _3183;
    wire [2:0] _3203;
    wire [2:0] _41;
    reg [2:0] _3186;
    wire _3626;
    wire [2:0] _3628;
    wire [2:0] _3220;
    wire _3216;
    wire _3217;
    wire _3214;
    wire _3218;
    wire [2:0] _3221;
    wire _3211;
    wire _3212;
    wire _3209;
    wire _3208;
    wire _3210;
    wire _3213;
    wire [2:0] _3223;
    wire _3204;
    wire [2:0] _3224;
    wire [2:0] _42;
    reg [2:0] _3207;
    wire _3623;
    wire [2:0] _3625;
    wire [2:0] _3629;
    wire [2:0] _3241;
    wire _3237;
    wire _3238;
    wire _3235;
    wire _3239;
    wire [2:0] _3242;
    wire _3232;
    wire _3233;
    wire _3230;
    wire _3229;
    wire _3231;
    wire _3234;
    wire [2:0] _3244;
    wire _3225;
    wire [2:0] _3245;
    wire [2:0] _43;
    reg [2:0] _3228;
    wire _3619;
    wire [2:0] _3621;
    wire [2:0] _3262;
    wire _3258;
    wire _3259;
    wire _3256;
    wire _3260;
    wire [2:0] _3263;
    wire _3253;
    wire _3254;
    wire _3251;
    wire _3250;
    wire _3252;
    wire _3255;
    wire [2:0] _3265;
    wire _3246;
    wire [2:0] _3266;
    wire [2:0] _44;
    reg [2:0] _3249;
    wire _3616;
    wire [2:0] _3618;
    wire [2:0] _3622;
    wire [2:0] _3630;
    wire [2:0] _3283;
    wire _3279;
    wire _3280;
    wire _3277;
    wire _3281;
    wire [2:0] _3284;
    wire _3274;
    wire _3275;
    wire _3272;
    wire _3271;
    wire _3273;
    wire _3276;
    wire [2:0] _3286;
    wire _3267;
    wire [2:0] _3287;
    wire [2:0] _45;
    reg [2:0] _3270;
    wire _3611;
    wire [2:0] _3613;
    wire [2:0] _3304;
    wire _3300;
    wire _3301;
    wire _3298;
    wire _3302;
    wire [2:0] _3305;
    wire _3295;
    wire _3296;
    wire _3293;
    wire _3292;
    wire _3294;
    wire _3297;
    wire [2:0] _3307;
    wire _3288;
    wire [2:0] _3308;
    wire [2:0] _46;
    reg [2:0] _3291;
    wire _3608;
    wire [2:0] _3610;
    wire [2:0] _3614;
    wire [2:0] _3325;
    wire _3321;
    wire _3322;
    wire _3319;
    wire _3323;
    wire [2:0] _3326;
    wire _3316;
    wire _3317;
    wire _3314;
    wire _3313;
    wire _3315;
    wire _3318;
    wire [2:0] _3328;
    wire _3309;
    wire [2:0] _3329;
    wire [2:0] _47;
    reg [2:0] _3312;
    wire _3604;
    wire [2:0] _3606;
    wire [2:0] _3346;
    wire _3342;
    wire _3343;
    wire _3340;
    wire _3344;
    wire [2:0] _3347;
    wire _3337;
    wire _3338;
    wire _3335;
    wire _3334;
    wire _3336;
    wire _3339;
    wire [2:0] _3349;
    wire _3330;
    wire [2:0] _3350;
    wire [2:0] _48;
    reg [2:0] _3333;
    wire _3601;
    wire [2:0] _3603;
    wire [2:0] _3607;
    wire [2:0] _3615;
    wire [2:0] _3631;
    wire _3596;
    wire _3595;
    wire _3597;
    wire _3593;
    wire _3592;
    wire _3594;
    wire _3598;
    wire _3589;
    wire _3588;
    wire _3590;
    wire _3586;
    wire _3585;
    wire _3587;
    wire _3591;
    wire _3599;
    wire [2:0] _3632;
    wire [2:0] _3369;
    wire _3365;
    wire _3366;
    wire _3363;
    wire _3367;
    wire [2:0] _3370;
    wire _3360;
    wire _3361;
    wire _3359;
    wire _3362;
    wire [2:0] _3372;
    wire _3353;
    wire [2:0] _3358;
    wire _3351;
    wire [2:0] _3373;
    wire [2:0] _49;
    reg [2:0] _3356;
    wire _3574;
    wire _3573;
    wire _3575;
    wire [2:0] _3577;
    wire [2:0] _3391;
    wire _3387;
    wire _3388;
    wire _3385;
    wire _3389;
    wire [2:0] _3392;
    wire _3382;
    wire _3383;
    wire _3381;
    wire _3384;
    wire [2:0] _3394;
    wire _3375;
    wire [2:0] _3380;
    wire _3374;
    wire [2:0] _3395;
    wire [2:0] _50;
    reg [2:0] _3378;
    wire _3569;
    wire _3568;
    wire _3570;
    wire [2:0] _3572;
    wire _3578;
    wire [2:0] _3579;
    wire [2:0] _3413;
    wire _3409;
    wire _3410;
    wire _3407;
    wire _3411;
    wire [2:0] _3414;
    wire _3404;
    wire _3405;
    wire _3403;
    wire _3406;
    wire [2:0] _3416;
    wire _3397;
    wire [2:0] _3402;
    wire _3396;
    wire [2:0] _3417;
    wire [2:0] _51;
    reg [2:0] _3400;
    wire _3562;
    wire _3561;
    wire _3563;
    wire [2:0] _3565;
    wire [2:0] _3435;
    wire _3431;
    wire _3432;
    wire _3429;
    wire _3433;
    wire [2:0] _3436;
    wire _3426;
    wire _3427;
    wire _3425;
    wire _3428;
    wire [2:0] _3438;
    wire _3419;
    wire [2:0] _3424;
    wire _3418;
    wire [2:0] _3439;
    wire [2:0] _52;
    reg [2:0] _3422;
    wire _3557;
    wire _3556;
    wire _3558;
    wire [2:0] _3560;
    wire _3566;
    wire [2:0] _3567;
    wire _3580;
    wire [2:0] _3581;
    wire [2:0] _3457;
    wire _3453;
    wire _3454;
    wire _3451;
    wire _3455;
    wire [2:0] _3458;
    wire _3448;
    wire _3449;
    wire _3447;
    wire _3450;
    wire [2:0] _3460;
    wire _3441;
    wire [2:0] _3446;
    wire _3440;
    wire [2:0] _3461;
    wire [2:0] _53;
    reg [2:0] _3444;
    wire _3548;
    wire _3547;
    wire _3549;
    wire [2:0] _3551;
    wire [2:0] _3479;
    wire _3475;
    wire _3476;
    wire _3473;
    wire _3477;
    wire [2:0] _3480;
    wire _3470;
    wire _3471;
    wire _3469;
    wire _3472;
    wire [2:0] _3482;
    wire _3463;
    wire [2:0] _3468;
    wire _3462;
    wire [2:0] _3483;
    wire [2:0] _54;
    reg [2:0] _3466;
    wire _3543;
    wire _3542;
    wire _3544;
    wire [2:0] _3546;
    wire _3552;
    wire [2:0] _3553;
    wire [2:0] _3501;
    wire _3497;
    wire _3498;
    wire _3495;
    wire _3499;
    wire [2:0] _3502;
    wire _3492;
    wire _3493;
    wire _3491;
    wire _3494;
    wire [2:0] _3504;
    wire _3485;
    wire [2:0] _3490;
    wire _3484;
    wire [2:0] _3505;
    wire [2:0] _55;
    reg [2:0] _3488;
    wire _3536;
    wire _3535;
    wire _3537;
    wire [2:0] _3539;
    wire [2:0] _3523;
    wire _3519;
    wire _3520;
    wire _3517;
    wire _3521;
    wire [2:0] _3524;
    wire _3514;
    wire _3515;
    wire _3513;
    wire _3516;
    wire [2:0] _3526;
    wire _3507;
    wire [2:0] _3512;
    wire _3506;
    wire [2:0] _3527;
    wire [2:0] _56;
    reg [2:0] _3510;
    wire _3531;
    wire _3530;
    wire _3532;
    wire [2:0] _3534;
    wire _3540;
    wire [2:0] _3541;
    wire _3554;
    wire [2:0] _3555;
    wire _3582;
    wire [2:0] _3583;
    wire [2:0] _3584;
    wire [2:0] _3633;
    wire [2:0] _3528;
    wire _3634;
    wire [28:0] _3636;
    wire [31:0] _3638;
    wire [47:0] _3639;
    reg [47:0] _3642;
    wire [47:0] _57;
    reg [47:0] _3659;
    wire [2:0] _3652;
    wire [2:0] _3653;
    wire [2:0] _58;
    reg [2:0] _3650;
    reg [47:0] _3702;
    wire [47:0] _59;
    wire [7:0] _7809;
    wire [2:0] _7808;
    reg [7:0] _7815;
    wire [7:0] _7817;
    wire [7:0] _7806;
    wire [7:0] _7805;
    wire [7:0] _7804;
    wire [31:0] _61;
    wire _3703;
    wire _3704;
    wire [31:0] _3706;
    wire [31:0] _62;
    wire [7:0] _7803;
    wire [1:0] _7802;
    reg [7:0] _7807;
    wire [5:0] _7796;
    wire [7:0] _7797;
    wire [7:0] _7795;
    wire [7:0] _7793;
    wire [15:0] _63;
    wire [7:0] _7792;
    wire [7:0] _64;
    wire [3:0] _7790;
    wire [7:0] _7791;
    wire [7:0] _7788;
    wire [3:0] _7786;
    wire [7:0] _7787;
    wire [23:0] _3710;
    wire [23:0] _65;
    wire [7:0] _7784;
    wire [7:0] _7783;
    wire [7:0] _7782;
    wire [7:0] _7781;
    wire [7:0] _7780;
    wire [7:0] _3746;
    wire _3742;
    wire _3743;
    wire _3734;
    wire _3731;
    wire _3732;
    wire _3728;
    wire _3725;
    wire _3726;
    wire _3727;
    wire _3729;
    wire _3733;
    wire _3735;
    wire _3721;
    wire _3736;
    wire _3737;
    wire _3744;
    wire [7:0] _3747;
    wire [7:0] _3749;
    wire [7:0] _66;
    reg [7:0] _3740;
    wire [7:0] _3788;
    wire _3784;
    wire _3785;
    wire _3776;
    wire _3773;
    wire _3774;
    wire _3770;
    wire _3767;
    wire _3768;
    wire _3769;
    wire _3771;
    wire _3775;
    wire _3777;
    wire _3720;
    wire _3762;
    wire _3763;
    wire _3778;
    wire _3779;
    wire _3786;
    wire [7:0] _3789;
    wire [7:0] _3791;
    wire [7:0] _67;
    reg [7:0] _3782;
    wire [7:0] _3834;
    wire _3830;
    wire _3831;
    wire _3824;
    wire _3825;
    wire _3832;
    wire [7:0] _3835;
    wire [7:0] _3837;
    wire [7:0] _68;
    reg [7:0] _3828;
    wire [7:0] _3847;
    wire _3843;
    wire _3844;
    wire _3845;
    wire [7:0] _3848;
    wire [7:0] _3850;
    wire [7:0] _69;
    reg [7:0] _3841;
    wire [7:0] _3879;
    wire _3875;
    wire _3876;
    wire _3877;
    wire [7:0] _3880;
    wire _3864;
    wire _3863;
    wire _3865;
    wire _3866;
    wire _70;
    reg _3713;
    wire [7:0] _3882;
    wire [7:0] _71;
    reg [7:0] _3873;
    wire [39:0] _3883;
    wire [39:0] _72;
    wire [7:0] _7779;
    wire [3:0] _7778;
    reg [7:0] _7799;
    wire [7:0] _7775;
    wire [6:0] _73;
    wire [7:0] _7773;
    wire [7:0] _7772;
    wire [4:0] _7769;
    wire _7767;
    wire [7:0] _7770;
    wire [7:0] _7766;
    wire [7:0] _7765;
    wire [7:0] _7764;
    wire [7:0] _7763;
    wire _3939;
    wire _3901;
    wire _3935;
    wire _3940;
    wire _3942;
    wire _74;
    reg _3938;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7762;
    wire [3:0] _3951;
    wire _3953;
    wire [7:0] _3954;
    wire [7:0] _3955;
    wire [7:0] _78;
    reg [7:0] _2700;
    wire [3:0] _3956;
    wire _3958;
    wire [7:0] _3959;
    wire [7:0] _3960;
    wire [7:0] _79;
    reg [7:0] _2703;
    wire [3:0] _3961;
    wire _3963;
    wire [7:0] _3964;
    wire [7:0] _3965;
    wire [7:0] _80;
    reg [7:0] _2706;
    wire [3:0] _7760;
    reg [7:0] _7776;
    wire [7:0] _7758;
    wire [2:0] _4017;
    wire [2:0] _3987;
    wire [2:0] _3988;
    wire [2:0] _4018;
    wire [2:0] _4020;
    wire [2:0] _4022;
    wire [2:0] _81;
    reg [2:0] _3984;
    wire [7:0] _4081;
    wire [2:0] _4074;
    wire [2:0] _4044;
    wire [2:0] _4045;
    wire [2:0] _4075;
    wire [2:0] _4077;
    wire [2:0] _4079;
    wire [2:0] _82;
    reg [2:0] _4041;
    wire [7:0] _4080;
    wire [15:0] _4082;
    wire [15:0] _83;
    wire [7:0] _7757;
    wire [7:0] _7756;
    wire [7:0] _7755;
    wire [23:0] _4087;
    wire [23:0] _4099;
    wire [3:0] _4095;
    wire _4097;
    wire _4093;
    wire _4091;
    wire _4094;
    wire _4098;
    wire [23:0] _4100;
    wire [23:0] _4101;
    wire [23:0] _4102;
    wire [23:0] _84;
    reg [23:0] _4088;
    wire [7:0] _7754;
    wire [31:0] _4103;
    wire [31:0] _4104;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7753;
    wire [5:0] _87;
    wire [7:0] _7752;
    wire [2:0] _4177;
    wire [2:0] _4179;
    wire [2:0] _88;
    reg [2:0] _4176;
    wire [2:0] _89;
    wire _4172;
    wire [2:0] _4162;
    wire [2:0] _4159;
    wire [2:0] _4163;
    wire [2:0] _4155;
    wire [2:0] _4156;
    wire [2:0] _4164;
    wire _4147;
    wire _4140;
    wire _4141;
    wire _4142;
    wire _4143;
    wire _4148;
    wire _4149;
    wire _4135;
    wire _4136;
    wire _4137;
    wire _4132;
    wire _4133;
    wire _4187;
    wire _4189;
    wire [1:0] _4191;
    wire _4184;
    wire _4186;
    wire [1:0] _4193;
    wire [1:0] _4194;
    wire [1:0] _90;
    reg [1:0] _4129;
    wire _4130;
    wire _4131;
    wire _4134;
    wire _4138;
    wire _91;
    reg _1496;
    wire _4123;
    wire _4122;
    wire _4124;
    wire _4120;
    wire _4117;
    wire _4112;
    wire _4113;
    wire _4114;
    wire _4115;
    wire _4118;
    wire [1:0] _1562;
    wire [1:0] _1561;
    wire _1563;
    wire _4197;
    wire _1476;
    wire _1477;
    wire _4198;
    wire _92;
    reg _1538;
    wire _4119;
    wire _4121;
    wire _4125;
    wire _4109;
    wire _4108;
    wire _4110;
    wire _4126;
    wire _4139;
    wire _4150;
    wire [2:0] _4165;
    wire _4167;
    wire _4168;
    wire _4173;
    wire _4205;
    wire _4201;
    wire _4200;
    wire _4202;
    wire _4203;
    wire _93;
    reg _3886;
    wire _4207;
    wire _94;
    reg _4171;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1436;
    wire [7:0] _1433;
    wire _3868;
    wire _3869;
    wire _4208;
    wire _4209;
    wire _98;
    reg _1428;
    wire _1424;
    wire _1425;
    wire _3867;
    wire _3870;
    wire _4211;
    wire _4213;
    wire _99;
    reg _2877;
    wire _100;
    wire _3838;
    wire _4218;
    wire _4220;
    wire _101;
    reg _4216;
    wire _102;
    wire _4221;
    wire f_pkt_drop1;
    wire _103;
    wire _4223;
    wire f_pkt_drop0;
    wire _104;
    wire _4230;
    wire _4228;
    wire _3822;
    wire _3815;
    wire _3823;
    wire _3760;
    wire _3756;
    wire _3761;
    wire _4225;
    wire _105;
    wire _4226;
    wire _4227;
    wire _4229;
    wire _4231;
    wire _4233;
    wire _4235;
    wire _106;
    reg _2874;
    wire _107;
    wire [7:0] _7750;
    wire _4237;
    wire [7:0] _4238;
    wire [7:0] _4239;
    wire [7:0] _108;
    reg [7:0] _2697;
    wire [7:0] _7749;
    wire [7:0] _7747;
    wire _109;
    wire _110;
    wire _111;
    wire _7744;
    wire _112;
    wire _7743;
    wire _2838;
    wire _2839;
    wire _113;
    wire _4249;
    wire _4248;
    wire _4250;
    wire _4251;
    wire _4253;
    wire _4242;
    wire _4241;
    wire _4243;
    wire _4244;
    wire _114;
    reg _4247;
    wire _4255;
    wire _4257;
    wire _115;
    reg _2912;
    wire [3:0] _4274;
    wire [3:0] _4272;
    wire [3:0] _4275;
    wire _3646;
    wire [2:0] _4263;
    wire _4265;
    wire _4261;
    wire _4262;
    wire _4266;
    wire _4269;
    wire _116;
    reg _3645;
    wire _3647;
    wire _3161;
    wire _3162;
    wire _3163;
    wire _4270;
    wire [3:0] _4276;
    reg [3:0] _4279;
    wire [3:0] _117;
    wire _2906;
    wire _2907;
    wire [4:0] _4283;
    wire [3:0] _4280;
    wire _4282;
    wire [4:0] _4284;
    wire [4:0] _4285;
    wire [4:0] _118;
    reg [4:0] _2899;
    wire [5:0] _2900;
    wire _2901;
    wire _2902;
    wire _2896;
    wire _2903;
    wire [4:0] _4290;
    wire _4289;
    wire [5:0] _4291;
    wire [3:0] _4286;
    wire _4288;
    wire [5:0] _4292;
    wire [5:0] _4293;
    wire [5:0] _119;
    reg [5:0] _2887;
    wire [4:0] _2888;
    wire _2890;
    wire [4:0] _2892;
    wire [5:0] _2893;
    wire _2894;
    wire _2895;
    wire _2904;
    wire _2908;
    wire _2909;
    wire _2913;
    wire _120;
    wire _4298;
    wire _4300;
    wire _4296;
    wire _4302;
    wire _4303;
    wire _4304;
    wire _4294;
    wire _4305;
    wire _4307;
    wire _121;
    reg _2843;
    wire _122;
    wire [1:0] _7676;
    wire [1:0] _7672;
    wire _7663;
    wire [1:0] _7665;
    wire _7662;
    wire [1:0] _7667;
    wire _7661;
    wire [1:0] _7669;
    wire [1:0] _7670;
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
    wire _7406;
    wire [127:0] _7407;
    wire [2:0] _7398;
    wire [2:0] _7400;
    wire [2:0] _7394;
    wire _7389;
    wire [2:0] _7391;
    wire [7:0] _2861;
    wire _2863;
    wire _2864;
    wire _2859;
    wire _2860;
    wire f_unexp_now;
    wire _4311;
    wire _4312;
    wire _4314;
    wire _4315;
    wire _4310;
    wire _4308;
    wire _4316;
    wire _123;
    reg _2856;
    wire _2857;
    wire [15:0] _7383;
    wire [15:0] _7379;
    wire [15:0] _7380;
    wire _7376;
    wire _7377;
    wire _7378;
    wire [15:0] _7381;
    wire _7373;
    wire _2604;
    wire _2605;
    wire _2602;
    wire _2606;
    wire _1954;
    wire [5:0] _4365;
    wire [5:0] _124;
    reg [5:0] f_pf_loc;
    wire [5:0] _4357;
    wire [5:0] _4356;
    wire [5:0] _4358;
    wire _4354;
    wire _4353;
    wire _4355;
    wire [5:0] _4359;
    wire [5:0] _4350;
    wire [5:0] _4349;
    wire [5:0] _4351;
    wire _4347;
    wire _4346;
    wire _4348;
    wire [5:0] _4352;
    wire _1371;
    wire _1370;
    wire _1372;
    wire _1373;
    wire _1374;
    wire [3:0] _1368;
    reg _1375;
    wire _1376;
    wire _4344;
    wire _4342;
    wire _4340;
    wire _766;
    wire _765;
    wire _767;
    wire _771;
    wire _772;
    wire [3:0] _763;
    reg _850;
    wire _851;
    wire _4339;
    wire _4341;
    wire _4343;
    wire _4345;
    wire [5:0] _4360;
    wire _4361;
    wire _4362;
    wire _4338;
    wire _4363;
    wire _4333;
    wire _4334;
    wire _4335;
    wire _4328;
    wire _4329;
    wire _4330;
    wire _4323;
    wire _4324;
    wire _4325;
    wire [5:0] _4332;
    wire [5:0] _4327;
    wire [5:0] _4322;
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
    wire [7:0] _4370;
    wire [7:0] _4371;
    wire _4367;
    wire [7:0] _4369;
    wire _4366;
    wire [7:0] _4372;
    wire [7:0] _4374;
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
    wire _4379;
    wire _4378;
    wire _4380;
    wire _4377;
    wire _4381;
    wire _4376;
    wire _4382;
    wire [14:0] _4375;
    wire [15:0] _4383;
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
    wire [1:0] _4384;
    wire [1:0] _4385;
    wire [1:0] _127;
    reg [1:0] _855;
    wire _857;
    wire _1041;
    wire _1078;
    wire _4389;
    wire _4387;
    wire _4390;
    wire _4392;
    wire _4394;
    wire _128;
    reg _849;
    wire [7:0] _4898;
    wire _4899;
    wire [7:0] _4864;
    wire [7:0] _4865;
    wire [15:0] _4866;
    wire [15:0] _4860;
    wire [14:0] _4858;
    wire [15:0] _4859;
    wire [15:0] _4861;
    wire [14:0] _4855;
    wire [15:0] _4856;
    wire [14:0] _4848;
    wire [15:0] _4849;
    wire [15:0] _4851;
    wire [14:0] _4845;
    wire [15:0] _4846;
    wire [14:0] _4838;
    wire [15:0] _4839;
    wire [15:0] _4841;
    wire [14:0] _4835;
    wire [15:0] _4836;
    wire [14:0] _4828;
    wire [15:0] _4829;
    wire [15:0] _4831;
    wire [14:0] _4825;
    wire [15:0] _4826;
    wire [14:0] _4818;
    wire [15:0] _4819;
    wire [15:0] _4821;
    wire [14:0] _4815;
    wire [15:0] _4816;
    wire [14:0] _4808;
    wire [15:0] _4809;
    wire [15:0] _4811;
    wire [14:0] _4805;
    wire [15:0] _4806;
    wire [14:0] _4798;
    wire [15:0] _4799;
    wire [15:0] _4801;
    wire [14:0] _4795;
    wire [15:0] _4796;
    wire [14:0] _4788;
    wire [15:0] _4789;
    wire [15:0] _4791;
    wire [14:0] _4785;
    wire [15:0] _4786;
    wire [15:0] _4781;
    wire [15:0] _4782;
    wire _4783;
    wire [15:0] _4792;
    wire _4793;
    wire [15:0] _4802;
    wire _4803;
    wire [15:0] _4812;
    wire _4813;
    wire [15:0] _4822;
    wire _4823;
    wire [15:0] _4832;
    wire _4833;
    wire [15:0] _4842;
    wire _4843;
    wire [15:0] _4852;
    wire _4853;
    wire [15:0] _4862;
    wire [7:0] _4776;
    wire [6:0] _4773;
    wire [7:0] _4775;
    wire [7:0] _4777;
    wire [6:0] _4770;
    wire [7:0] _4772;
    wire [6:0] _4763;
    wire [7:0] _4765;
    wire [7:0] _4767;
    wire [6:0] _4760;
    wire [7:0] _4762;
    wire [6:0] _4753;
    wire [7:0] _4755;
    wire [7:0] _4757;
    wire [6:0] _4750;
    wire [7:0] _4752;
    wire [6:0] _4743;
    wire [7:0] _4745;
    wire [7:0] _4747;
    wire [6:0] _4740;
    wire [7:0] _4742;
    wire [6:0] _4733;
    wire [7:0] _4735;
    wire [7:0] _4737;
    wire [6:0] _4730;
    wire [7:0] _4732;
    wire [6:0] _4723;
    wire [7:0] _4725;
    wire [7:0] _4727;
    wire [6:0] _4720;
    wire [7:0] _4722;
    wire [6:0] _4713;
    wire [7:0] _4715;
    wire [7:0] _4717;
    wire [6:0] _4710;
    wire [7:0] _4712;
    wire [6:0] _4703;
    wire [7:0] _4705;
    wire [7:0] _4707;
    wire [6:0] _4700;
    wire [7:0] _4702;
    reg [7:0] _4696;
    wire _4416;
    wire [7:0] _4697;
    wire [7:0] _4415;
    wire [7:0] _4698;
    wire _4699;
    wire [7:0] _4708;
    wire _4709;
    wire [7:0] _4718;
    wire _4719;
    wire [7:0] _4728;
    wire _4729;
    wire [7:0] _4738;
    wire _4739;
    wire [7:0] _4748;
    wire _4749;
    wire [7:0] _4758;
    wire _4759;
    wire [7:0] _4768;
    wire _4769;
    wire [7:0] _4778;
    wire [15:0] _4779;
    wire _4409;
    wire [15:0] _4412;
    wire _4870;
    wire [15:0] _4872;
    wire [15:0] _4868;
    wire [15:0] _4873;
    wire [15:0] _129;
    reg [15:0] _3709;
    wire _4889;
    wire _4885;
    wire _4883;
    wire _4884;
    wire _4886;
    wire _4881;
    wire _4887;
    wire _4891;
    wire _4893;
    wire _130;
    reg _4407;
    wire [15:0] _4413;
    reg [15:0] _4867;
    wire _4897;
    wire _4895;
    wire _4900;
    wire _4400;
    reg _4403;
    wire _4399;
    wire _4404;
    wire _4901;
    wire [1:0] _4395;
    wire _4397;
    wire _4398;
    wire _4903;
    wire _131;
    reg _845;
    wire [15:0] _4918;
    wire [15:0] _4926;
    wire _4928;
    wire _4905;
    wire _4929;
    wire _4931;
    wire _4932;
    wire _4933;
    wire _4934;
    wire _4936;
    wire _4938;
    wire _132;
    reg _842;
    wire [2:0] _4942;
    wire [3:0] _4939;
    wire _4941;
    wire [2:0] _4943;
    wire [2:0] _4944;
    wire [2:0] _133;
    reg [2:0] _835;
    wire [1:0] _836;
    wire _838;
    wire _839;
    wire _846;
    wire _4952;
    wire _4953;
    wire [4:0] _4948;
    wire _4950;
    wire _4945;
    wire _4947;
    wire _4951;
    wire _4954;
    wire [7:0] _4955;
    wire [7:0] _4956;
    wire [7:0] _134;
    reg [7:0] _4924;
    wire _4964;
    wire _4965;
    wire [4:0] _4960;
    wire _4962;
    wire _4957;
    wire _4959;
    wire _4963;
    wire _4966;
    wire [7:0] _4967;
    wire [7:0] _4968;
    wire [7:0] _135;
    reg [7:0] _4921;
    wire [15:0] _4925;
    wire _4976;
    wire _4977;
    wire [4:0] _4972;
    wire _4974;
    wire _4969;
    wire _4971;
    wire _4975;
    wire _4978;
    wire [7:0] _4979;
    wire [7:0] _4980;
    wire [7:0] _136;
    reg [7:0] _4916;
    wire _4988;
    wire _4989;
    wire [4:0] _4984;
    wire _4986;
    wire _4981;
    wire _4983;
    wire _4987;
    wire _4990;
    wire [7:0] _4991;
    wire [7:0] _4992;
    wire [7:0] _137;
    reg [7:0] _4913;
    wire [15:0] _4917;
    wire [15:0] _5031;
    wire [15:0] _5032;
    wire [15:0] _5033;
    wire _5035;
    wire _5006;
    wire _5007;
    wire _5009;
    wire _5010;
    wire _5011;
    wire _5012;
    wire _5014;
    wire _138;
    reg g_crc_bad;
    wire _5008;
    wire _5025;
    wire [5:0] _5023;
    wire _5024;
    wire _5026;
    wire _5027;
    wire _5028;
    wire _5029;
    wire _5030;
    wire _5018;
    wire _5016;
    wire _5015;
    wire _5017;
    wire _5019;
    wire _139;
    reg g_resid_chk;
    wire _5036;
    wire _5038;
    wire _5040;
    wire _140;
    reg _832;
    wire _5044;
    wire _5042;
    wire _5045;
    wire _5047;
    wire _5049;
    wire _141;
    reg _824;
    wire [15:0] _5064;
    wire [15:0] _5072;
    wire _5074;
    wire _5051;
    wire _5075;
    wire _5077;
    wire _5078;
    wire _5079;
    wire _5080;
    wire _5082;
    wire _5084;
    wire _142;
    reg _821;
    wire _5092;
    wire _5093;
    wire [4:0] _5088;
    wire _5090;
    wire _5085;
    wire _5087;
    wire _5091;
    wire _5094;
    wire [7:0] _5095;
    wire [7:0] _5096;
    wire [7:0] _143;
    reg [7:0] _5070;
    wire _5104;
    wire _5105;
    wire [4:0] _5100;
    wire _5102;
    wire _5097;
    wire _5099;
    wire _5103;
    wire _5106;
    wire [7:0] _5107;
    wire [7:0] _5108;
    wire [7:0] _144;
    reg [7:0] _5067;
    wire [15:0] _5071;
    wire _5116;
    wire _5117;
    wire [4:0] _5112;
    wire _5114;
    wire _5109;
    wire _5111;
    wire _5115;
    wire _5118;
    wire [7:0] _5119;
    wire [7:0] _5120;
    wire [7:0] _145;
    reg [7:0] _5062;
    wire _5128;
    wire _5129;
    wire [4:0] _5124;
    wire _5126;
    wire _5121;
    wire _5123;
    wire _5127;
    wire _5130;
    wire [7:0] _5131;
    wire [7:0] _5132;
    wire [7:0] _146;
    reg [7:0] _5059;
    wire [15:0] _5063;
    wire [15:0] _5171;
    wire [15:0] _5172;
    wire [15:0] _5173;
    wire _5175;
    wire _5146;
    wire _5147;
    wire _5149;
    wire _5150;
    wire _5151;
    wire _5152;
    wire _5154;
    wire _147;
    reg g_crc_bad_0;
    wire _5148;
    wire _5165;
    wire _5164;
    wire _5166;
    wire _5167;
    wire _5168;
    wire _5169;
    wire _5170;
    wire _5158;
    wire _5156;
    wire _5155;
    wire _5157;
    wire _5159;
    wire _148;
    reg g_resid_chk_0;
    wire _5176;
    wire _5178;
    wire _5180;
    wire _149;
    reg _818;
    wire _5182;
    wire [7:0] _5183;
    wire [7:0] _5184;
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
    wire [5:0] _5223;
    wire [5:0] _5221;
    wire [5:0] _5224;
    wire [5:0] _5217;
    wire [5:0] _5218;
    wire _5213;
    wire _5206;
    wire _5207;
    wire _5195;
    wire _5194;
    wire _5196;
    wire _5189;
    wire _5190;
    wire _5197;
    wire _5186;
    wire _5185;
    wire _5187;
    wire _5188;
    wire _5199;
    wire _151;
    reg _5193;
    wire _5208;
    wire _5205;
    wire _5209;
    wire _5202;
    wire _5203;
    wire _4876;
    wire _4874;
    wire _4875;
    wire _4877;
    reg _4880;
    wire _5200;
    wire _5201;
    wire _5204;
    wire _5210;
    wire _152;
    wire _5214;
    wire _5212;
    wire _5215;
    wire [5:0] _5226;
    reg [5:0] _5229;
    wire [5:0] f_rx_rc;
    wire _2961;
    wire _2962;
    wire _5231;
    wire _4258;
    wire _4259;
    wire _5232;
    wire _5235;
    wire _154;
    reg _2959;
    wire _2963;
    wire _2943;
    wire _2941;
    wire _5242;
    wire _5238;
    wire _5236;
    wire _5237;
    wire _5239;
    wire _5243;
    wire f_rx_push;
    wire _2942;
    wire _2944;
    wire _5219;
    wire [5:0] _5225;
    wire [5:0] _5244;
    reg [5:0] _5247;
    wire [5:0] f_rx_used;
    wire _789;
    wire _785;
    wire [6:0] _5267;
    wire [7:0] _5268;
    wire [3:0] _5263;
    wire [7:0] _5264;
    wire [5:0] _5260;
    wire [7:0] _5261;
    wire [6:0] _5257;
    wire [7:0] _5258;
    wire [1:0] _2669;
    wire _2662;
    wire [1:0] _2670;
    reg [7:0] _5266;
    wire [7:0] _5269;
    wire _5255;
    wire _5254;
    wire _5253;
    wire _5252;
    wire _5251;
    wire _5250;
    wire _5249;
    wire _5248;
    wire [7:0] _5256;
    wire [7:0] _4693;
    reg [7:0] _5270;
    wire [7:0] _5271;
    wire [7:0] _157;
    reg [7:0] f_tx_sr;
    wire _781;
    wire [7:0] _5273;
    wire _5276;
    wire [7:0] _5277;
    wire [7:0] _5278;
    wire [7:0] _158;
    reg [7:0] _5274;
    wire [7:0] _5299;
    wire _5283;
    wire [7:0] _5284;
    wire [7:0] _5285;
    wire [7:0] _159;
    reg [7:0] _5281;
    wire _5297;
    wire [7:0] _5300;
    wire [7:0] _5296;
    wire [1:0] _5292;
    wire [1:0] _5291;
    wire [1:0] _5293;
    wire [1:0] _5289;
    wire [1:0] _5288;
    wire [1:0] _5287;
    wire [1:0] _5286;
    reg [1:0] _5290;
    wire [1:0] _5294;
    reg [7:0] _5301;
    wire [7:0] _5302;
    wire [7:0] _160;
    reg [7:0] _775;
    wire _777;
    wire f_tx_head_mark;
    wire _5309;
    wire _5311;
    wire _5306;
    wire _5304;
    wire _5307;
    wire _5308;
    wire _5312;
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
    wire [15:0] _5335;
    wire [15:0] _5329;
    wire _5325;
    wire _5326;
    wire _5327;
    wire [15:0] _5330;
    wire _5322;
    wire _5323;
    wire [15:0] _5336;
    wire [15:0] _5338;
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
    wire _5340;
    wire [2:0] _5342;
    wire _5339;
    wire [2:0] _5343;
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
    wire _5345;
    wire [2:0] _5347;
    wire _5344;
    wire [2:0] _5348;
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
    wire _5350;
    wire [2:0] _5352;
    wire _5349;
    wire [2:0] _5353;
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
    wire _5355;
    wire [2:0] _5357;
    wire _5354;
    wire [2:0] _5358;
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
    wire _5360;
    wire [2:0] _5362;
    wire _5359;
    wire [2:0] _5363;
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
    wire _5365;
    wire [2:0] _5367;
    wire _5364;
    wire [2:0] _5368;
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
    wire _5370;
    wire [2:0] _5372;
    wire _5369;
    wire [2:0] _5373;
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
    wire _5375;
    wire [2:0] _5377;
    wire _5374;
    wire [2:0] _5378;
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
    wire [63:0] _5385;
    wire [63:0] _5384;
    wire [63:0] _5386;
    wire [63:0] _5383;
    wire [127:0] _5387;
    wire _5381;
    wire [127:0] _5382;
    wire [127:0] _5388;
    wire _5379;
    wire [127:0] _5389;
    wire [127:0] _171;
    reg [127:0] _398;
    wire _489;
    wire _490;
    wire [127:0] _491;
    wire [127:0] _495;
    wire [1:0] _5390;
    wire _5392;
    wire _5393;
    wire [127:0] _5394;
    wire [127:0] _172;
    reg [127:0] f_shadow1;
    wire _5397;
    wire [127:0] _5398;
    wire [127:0] _5399;
    wire _5395;
    wire [127:0] _5400;
    wire [127:0] _173;
    reg [127:0] _395;
    wire _481;
    wire _482;
    wire [127:0] _483;
    wire [127:0] _487;
    wire [1:0] _5401;
    wire _5403;
    wire _5404;
    wire [127:0] _5405;
    wire [127:0] _174;
    reg [127:0] f_shadow2;
    wire _5408;
    wire [127:0] _5409;
    wire [127:0] _5410;
    wire _5406;
    wire [127:0] _5411;
    wire [127:0] _175;
    reg [127:0] _392;
    wire _473;
    wire _474;
    wire [127:0] _475;
    wire [127:0] _479;
    wire [1:0] _5412;
    wire _5414;
    wire _5415;
    wire [127:0] _5416;
    wire [127:0] _176;
    reg [127:0] f_shadow3;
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
    reg [2:0] _5332;
    wire [2:0] _5334;
    wire [15:0] _7314;
    wire [15:0] _7311;
    wire _7307;
    wire _7308;
    wire [8:0] _530;
    wire _531;
    wire [5:0] _528;
    wire [5:0] _527;
    wire _529;
    wire [8:0] _522;
    wire [8:0] _5417;
    wire [8:0] _5418;
    wire [8:0] _5420;
    wire [8:0] _177;
    reg [8:0] _523;
    wire [2:0] _524;
    wire _526;
    wire [1:0] _520;
    reg f_tick;
    wire _7309;
    wire [15:0] _7312;
    wire [2:0] _5426;
    wire [2:0] _5427;
    wire [2:0] _5429;
    wire [2:0] _5430;
    wire [2:0] _178;
    reg [2:0] f_pf_got;
    wire [1:0] _7299;
    wire _7301;
    wire _7288;
    wire _2537;
    wire _2538;
    wire _2532;
    wire _2529;
    wire _2530;
    wire _2526;
    wire _2527;
    wire _7284;
    wire _7282;
    wire _2480;
    wire _2475;
    wire _5440;
    wire _5442;
    wire _179;
    reg _2468;
    wire _2464;
    wire _2470;
    wire _7259;
    wire _7260;
    wire _7261;
    wire [1:0] _7264;
    wire _7252;
    wire _7253;
    wire _7254;
    wire _7255;
    wire [1:0] _7257;
    wire [2:0] _7238;
    wire [2:0] _7235;
    wire _7231;
    wire _7229;
    wire _7230;
    wire _7232;
    wire [2:0] _7236;
    wire _7227;
    wire [2:0] _7239;
    wire _7240;
    wire [2:0] _7221;
    wire _7217;
    wire _7215;
    wire _7216;
    wire _7218;
    wire [2:0] _7222;
    wire _7213;
    wire [2:0] _7224;
    wire _7225;
    wire _7241;
    wire _7242;
    wire _7243;
    wire _7209;
    wire _7207;
    wire _7210;
    wire [15:0] _7202;
    wire _7203;
    wire _7200;
    wire _7204;
    wire _7198;
    wire _7199;
    wire _7205;
    wire _7211;
    wire _7244;
    wire [1:0] _7246;
    wire [1:0] _7248;
    wire [1:0] _7194;
    wire _7188;
    wire [1:0] _7190;
    wire [1:0] _7192;
    wire [1:0] _7195;
    wire _5474;
    wire _5475;
    wire _180;
    reg _5445;
    wire _5487;
    wire _5485;
    wire _5486;
    reg _5488;
    wire _5489;
    wire _5490;
    wire _5482;
    wire _5479;
    wire _5476;
    wire _5477;
    wire _5480;
    wire _5481;
    wire _5483;
    wire _5491;
    wire _5493;
    wire _5495;
    wire _5497;
    wire _5499;
    wire _181;
    reg f_lane1_out;
    wire _4036;
    wire _4037;
    wire _4032;
    wire _4033;
    wire _4029;
    wire _4027;
    wire _4025;
    wire _4026;
    wire _4028;
    wire _4030;
    wire _4034;
    wire _4035;
    wire _4038;
    wire [1:0] _7197;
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
    wire _7132;
    wire _7129;
    wire _7130;
    wire _7131;
    wire _1771;
    wire _1772;
    wire [15:0] _1712;
    wire [15:0] _7115;
    wire [15:0] _7116;
    wire [15:0] _7117;
    wire [15:0] _7119;
    wire [15:0] _7121;
    wire _5546;
    wire [16:0] _5538;
    reg [16:0] _5541;
    wire [16:0] _5533;
    wire [16:0] _5532;
    wire [16:0] _5534;
    reg [16:0] _5537;
    wire _5510;
    wire _5511;
    wire [4:0] _5506;
    wire _5508;
    wire _5503;
    wire _5505;
    wire _5509;
    wire _5512;
    wire [7:0] _5513;
    wire [7:0] _5514;
    wire [7:0] _182;
    reg [7:0] _5502;
    wire [8:0] _5550;
    wire [7:0] _5552;
    wire [7:0] _5553;
    wire [7:0] _5554;
    wire [7:0] _5556;
    wire [7:0] _183;
    reg [7:0] _5523;
    wire [8:0] _5549;
    wire [8:0] _5551;
    wire _5557;
    wire _5558;
    wire _5559;
    wire _5561;
    wire _184;
    reg g_extra;
    wire [16:0] _5542;
    wire [16:0] _5528;
    wire _5543;
    wire _5526;
    wire _5525;
    wire _5527;
    wire _5544;
    wire _5547;
    wire _5524;
    wire _5548;
    wire [15:0] _7123;
    wire _5519;
    wire _7100;
    wire _7093;
    wire _3928;
    wire _3921;
    wire [2:0] _1833;
    wire [2:0] _7070;
    wire [2:0] _7071;
    wire [2:0] _7066;
    wire _7062;
    wire _7060;
    wire _7061;
    wire _7063;
    wire [2:0] _7067;
    wire _7058;
    wire [2:0] _7072;
    wire [2:0] _7073;
    wire [2:0] _7052;
    wire [2:0] _7053;
    wire [2:0] _7048;
    wire _7044;
    wire _7042;
    wire _7043;
    wire _7045;
    wire [2:0] _7049;
    wire _7040;
    wire [2:0] _7054;
    wire [7:0] _5581;
    wire [7:0] _5582;
    wire [7:0] _185;
    reg [7:0] g_lim;
    wire [15:0] _1855;
    wire _5590;
    wire _5591;
    wire [4:0] _5586;
    wire _5588;
    wire _5583;
    wire _5585;
    wire _5589;
    wire _5592;
    wire [7:0] _5593;
    wire [7:0] _5594;
    wire [7:0] _186;
    reg [7:0] _1849;
    wire _5602;
    wire _5603;
    wire [4:0] _5598;
    wire _5600;
    wire _5595;
    wire _5597;
    wire _5601;
    wire _5604;
    wire [7:0] _5605;
    wire [7:0] _5606;
    wire [7:0] _187;
    reg [7:0] _1846;
    wire [15:0] _1850;
    wire [14:0] _4909;
    wire [15:0] _4910;
    wire [15:0] _5607;
    wire [15:0] _5608;
    wire [15:0] _5609;
    wire [15:0] _5611;
    wire [15:0] _188;
    reg [15:0] g_sr;
    wire [3:0] _5573;
    wire _5619;
    wire _5620;
    wire [4:0] _5615;
    wire _5617;
    wire _5612;
    wire _5614;
    wire _5618;
    wire _5621;
    wire [7:0] _5622;
    wire [7:0] _5623;
    wire [7:0] _189;
    reg [7:0] _5571;
    wire [3:0] _5572;
    wire _5574;
    wire [3:0] _5575;
    wire [7:0] _5577;
    wire [7:0] _5567;
    wire [7:0] _5578;
    wire [15:0] _5579;
    wire _5580;
    wire _5649;
    wire [5:0] _5631;
    wire _5636;
    wire [9:0] _5627;
    wire _5629;
    wire _5625;
    wire _5624;
    wire _5626;
    wire _5630;
    wire _5637;
    wire _5639;
    wire _5640;
    wire _5641;
    wire _5642;
    wire _5643;
    wire _5645;
    wire _5647;
    wire _190;
    reg g_len_cap;
    wire _5650;
    wire _5652;
    wire _191;
    reg g_len_known;
    wire [15:0] _1856;
    wire [15:0] _7032;
    wire [15:0] _7033;
    wire [15:0] _7034;
    wire _7007;
    wire _5470;
    wire _5469;
    wire _5468;
    wire _5467;
    wire _5466;
    wire _5465;
    wire _5464;
    wire _5460;
    wire _5459;
    wire _5458;
    wire _5457;
    wire _5456;
    wire _5455;
    wire _5454;
    wire [7:0] _5656;
    wire [7:0] _192;
    reg [7:0] _5655;
    wire [7:0] _193;
    wire _5447;
    wire _5448;
    wire [7:0] _5449;
    wire _194;
    wire _3926;
    wire [5:0] _6746;
    wire [5:0] _6744;
    wire [5:0] _6747;
    wire _3719;
    wire _4495;
    wire _4492;
    wire _5662;
    wire _195;
    reg _4146;
    wire _4493;
    wire _3714;
    wire _3715;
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
    wire _6729;
    wire _6730;
    wire _6731;
    wire [1:0] _6734;
    wire _6722;
    wire _6723;
    wire _6724;
    wire _6725;
    wire [1:0] _6727;
    wire [2:0] _6708;
    wire [2:0] _6705;
    wire _6701;
    wire _6699;
    wire _6700;
    wire _6702;
    wire [2:0] _6706;
    wire _6697;
    wire [2:0] _6709;
    wire _6710;
    wire [2:0] _6691;
    wire _6687;
    wire _6685;
    wire _6686;
    wire _6688;
    wire [2:0] _6692;
    wire _6683;
    wire [2:0] _6694;
    wire _6695;
    wire _6711;
    wire _6712;
    wire _6713;
    wire _6679;
    wire _6677;
    wire _6680;
    wire [15:0] _6672;
    wire _6673;
    wire _6670;
    wire _6674;
    wire _6668;
    wire _6669;
    wire _6675;
    wire _6681;
    wire _6714;
    wire [1:0] _6716;
    wire [1:0] _6718;
    wire [1:0] _6664;
    wire _6658;
    wire [1:0] _6660;
    wire [1:0] _6662;
    wire [1:0] _6665;
    wire _5694;
    wire _5695;
    wire _196;
    reg _5665;
    wire _5707;
    wire _5705;
    wire _5706;
    reg _5708;
    wire _5709;
    wire _5710;
    wire _5702;
    wire _5699;
    wire _5696;
    wire _5697;
    wire _5700;
    wire _5701;
    wire _5703;
    wire _5711;
    wire _5713;
    wire _5715;
    wire _5717;
    wire _5719;
    wire _197;
    reg f_lane0_out;
    wire _3979;
    wire _3980;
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
    wire _6606;
    wire _6603;
    wire _6604;
    wire _6605;
    wire _2165;
    wire _2166;
    wire [15:0] _2106;
    wire [15:0] _6589;
    wire [15:0] _6590;
    wire [15:0] _6591;
    wire [15:0] _6593;
    wire [15:0] _6595;
    wire _5766;
    wire [16:0] _5758;
    reg [16:0] _5761;
    wire [16:0] _5752;
    wire [16:0] _5754;
    reg [16:0] _5757;
    wire _5730;
    wire _5731;
    wire [4:0] _5726;
    wire _5728;
    wire _5723;
    wire _5725;
    wire _5729;
    wire _5732;
    wire [7:0] _5733;
    wire [7:0] _5734;
    wire [7:0] _198;
    reg [7:0] _5722;
    wire [8:0] _5770;
    wire [7:0] _5772;
    wire [7:0] _5773;
    wire [7:0] _5774;
    wire [7:0] _5776;
    wire [7:0] _199;
    reg [7:0] _5743;
    wire [8:0] _5769;
    wire [8:0] _5771;
    wire _5777;
    wire _5778;
    wire _5779;
    wire _5781;
    wire _200;
    reg g_extra_0;
    wire [16:0] _5762;
    wire [16:0] _5748;
    wire _5763;
    wire _5746;
    wire _5745;
    wire _5747;
    wire _5764;
    wire _5767;
    wire _5744;
    wire _5768;
    wire [15:0] _6597;
    wire _5739;
    wire _6586;
    wire _6579;
    wire _3912;
    wire _3905;
    wire [2:0] _2227;
    wire [2:0] _6556;
    wire [2:0] _6557;
    wire [2:0] _6552;
    wire _6548;
    wire _6546;
    wire _6547;
    wire _6549;
    wire [2:0] _6553;
    wire _6544;
    wire [2:0] _6558;
    wire [2:0] _6559;
    wire [2:0] _6538;
    wire [2:0] _6539;
    wire [2:0] _6534;
    wire _6530;
    wire _6528;
    wire _6529;
    wire _6531;
    wire [2:0] _6535;
    wire _6526;
    wire [2:0] _6540;
    wire [7:0] _5801;
    wire [7:0] _5802;
    wire [7:0] _201;
    reg [7:0] g_lim_0;
    wire [15:0] _2249;
    wire _5810;
    wire _5811;
    wire [4:0] _5806;
    wire _5808;
    wire _5803;
    wire _5805;
    wire _5809;
    wire _5812;
    wire [7:0] _5813;
    wire [7:0] _5814;
    wire [7:0] _202;
    reg [7:0] _2243;
    wire _5822;
    wire _5823;
    wire [4:0] _5818;
    wire _5820;
    wire _5815;
    wire _5817;
    wire _5821;
    wire _5824;
    wire [7:0] _5825;
    wire [7:0] _5826;
    wire [7:0] _203;
    reg [7:0] _2240;
    wire [15:0] _2244;
    wire [14:0] _5055;
    wire [15:0] _5056;
    wire [15:0] _5827;
    wire [15:0] _5828;
    wire [15:0] _5829;
    wire [15:0] _5831;
    wire [15:0] _204;
    reg [15:0] g_sr_0;
    wire [3:0] _5793;
    wire _5839;
    wire _5840;
    wire [4:0] _5835;
    wire _5837;
    wire _5832;
    wire _5834;
    wire _5838;
    wire _5841;
    wire [7:0] _5842;
    wire [7:0] _5843;
    wire [7:0] _205;
    reg [7:0] _5791;
    wire [3:0] _5792;
    wire _5794;
    wire [3:0] _5795;
    wire [7:0] _5797;
    wire [5:0] _2261;
    wire [7:0] _5787;
    wire [7:0] _5798;
    wire [15:0] _5799;
    wire _5800;
    wire _5869;
    wire [5:0] _5851;
    wire _5856;
    wire [9:0] _5847;
    wire _5849;
    wire _5845;
    wire _5844;
    wire _5846;
    wire _5850;
    wire _5857;
    wire _5859;
    wire _5860;
    wire _5861;
    wire _5862;
    wire _5863;
    wire _5865;
    wire _5867;
    wire _206;
    reg g_len_cap_0;
    wire _5870;
    wire _5872;
    wire _207;
    reg g_len_known_0;
    wire [15:0] _2250;
    wire [15:0] _6518;
    wire [15:0] _6519;
    wire [15:0] _6520;
    wire _6493;
    wire _5690;
    wire _5689;
    wire _5688;
    wire _5687;
    wire _5686;
    wire _5685;
    wire _5684;
    wire _5680;
    wire _5679;
    wire _5678;
    wire _5677;
    wire _5676;
    wire _5675;
    wire _5674;
    wire [7:0] _2938;
    wire [7:0] _2937;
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
    reg [11:0] _2375;
    wire [11:0] _2553;
    wire [11:0] _5873;
    wire [11:0] _5874;
    wire [11:0] _208;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2554;
    wire [11:0] _2550;
    wire [11:0] _5875;
    wire [11:0] _5876;
    wire [11:0] _209;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2551;
    wire _1611;
    wire [11:0] _5902;
    wire [11:0] _5903;
    wire [11:0] _5904;
    wire [11:0] _5905;
    wire [11:0] _5891;
    wire [11:0] _5892;
    wire [11:0] _5906;
    wire [11:0] _210;
    reg [11:0] _5886;
    wire [11:0] _5910;
    wire [11:0] _5911;
    wire [7:0] _5887;
    wire [15:0] _5888;
    wire [11:0] _5889;
    wire [11:0] _5907;
    wire [11:0] _5908;
    wire [11:0] _5909;
    wire [11:0] _5912;
    wire [11:0] _211;
    reg [11:0] _1598;
    wire [12:0] _1599;
    wire _1605;
    wire _1606;
    wire _5916;
    wire _5917;
    wire _212;
    reg _2916;
    wire _5931;
    wire _5932;
    wire _5923;
    wire _5924;
    wire _5919;
    wire _5921;
    wire _5925;
    wire _213;
    reg _1595;
    wire _5926;
    wire _214;
    reg _5915;
    wire _5928;
    wire _2517;
    wire _2518;
    wire _2514;
    wire _2515;
    wire _2516;
    wire _2519;
    wire f_pkt_gh;
    wire _5929;
    wire _5933;
    wire _5935;
    wire _5937;
    wire _5939;
    wire _215;
    reg _2522;
    wire _5940;
    wire _216;
    wire _1607;
    wire _1608;
    wire _1609;
    wire _5944;
    wire _5945;
    wire _5942;
    wire _5946;
    wire _217;
    reg _5899;
    wire _5900;
    wire _5895;
    wire _5893;
    wire _5896;
    wire _5901;
    wire _5953;
    wire _5954;
    wire _1584;
    wire _1585;
    wire _5949;
    wire _5882;
    wire _5878;
    wire _5879;
    wire _5880;
    wire _5883;
    wire _5951;
    wire _5955;
    wire _218;
    reg _1592;
    wire _1610;
    wire _1612;
    wire [11:0] _5956;
    wire [11:0] _219;
    reg [11:0] _2374;
    wire _2509;
    wire _2510;
    wire _2006;
    wire _2007;
    wire [12:0] _2001;
    wire _5964;
    wire _5965;
    wire [4:0] _5960;
    wire _5962;
    wire _5957;
    wire _5959;
    wire _5963;
    wire _5966;
    wire [7:0] _5967;
    wire [7:0] _5968;
    wire [7:0] _220;
    reg [7:0] _1997;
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
    wire [7:0] _221;
    reg [7:0] _1994;
    wire [15:0] _1998;
    wire [11:0] _1999;
    wire [12:0] _2000;
    wire [12:0] f_pkt_addr1;
    wire _2003;
    wire _2004;
    wire _5988;
    wire _5989;
    wire [4:0] _5984;
    wire _5986;
    wire _5981;
    wire _5983;
    wire _5987;
    wire _5990;
    wire [7:0] _5991;
    wire [7:0] _5992;
    wire [7:0] _222;
    reg [7:0] _1988;
    wire [15:0] _1989;
    wire [11:0] _1990;
    wire [11:0] _6006;
    wire [11:0] _6003;
    wire _6001;
    wire [11:0] _6004;
    wire _1979;
    wire f_pkt_wr1;
    wire _5994;
    wire _5996;
    wire _5998;
    wire _223;
    reg f_pkt_wv1;
    wire _1935;
    wire _1981;
    wire _1930;
    wire f_pkt_push1;
    wire _1982;
    wire f_pkt_acc1;
    wire [11:0] _6007;
    wire [11:0] _6009;
    wire [11:0] _224;
    reg [11:0] _1985;
    wire _1991;
    wire _2005;
    wire _2008;
    wire _6016;
    wire _6018;
    wire _6020;
    wire _225;
    reg _2505;
    wire _2506;
    wire _2501;
    wire _6022;
    wire _6024;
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
    wire _6076;
    wire _2358;
    wire _2359;
    wire [12:0] _2353;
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
    wire [7:0] _227;
    reg [7:0] _2349;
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
    wire [7:0] _228;
    reg [7:0] _2346;
    wire [15:0] _2350;
    wire [11:0] _2351;
    wire [12:0] _2352;
    wire [12:0] f_pkt_addr0;
    wire _2355;
    wire _2356;
    wire _6056;
    wire _6057;
    wire [4:0] _6052;
    wire _6054;
    wire _6049;
    wire _6051;
    wire _6055;
    wire _6058;
    wire [7:0] _6059;
    wire [7:0] _6060;
    wire [7:0] _229;
    reg [7:0] _2340;
    wire [15:0] _2341;
    wire [11:0] _2342;
    wire [11:0] _6066;
    wire [11:0] _6063;
    wire _6061;
    wire [11:0] _6064;
    wire [11:0] _6067;
    wire [11:0] _6069;
    wire [11:0] _230;
    reg [11:0] _2337;
    wire _2343;
    wire _2357;
    wire _2360;
    wire [1:0] _6072;
    wire [1:0] _6074;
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
    wire _6078;
    wire _6080;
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
    wire [3:0] _6081;
    wire [3:0] _233;
    reg [3:0] _2922;
    reg [7:0] _2939;
    wire _6082;
    wire _6084;
    wire _6086;
    wire _234;
    reg _2479;
    wire [7:0] _6090;
    wire [7:0] _235;
    reg [7:0] _6089;
    wire [7:0] _236;
    wire _4687;
    wire _4688;
    reg [8:0] _4689;
    wire _4681;
    wire _4682;
    reg [8:0] _4683;
    wire _4675;
    wire _4676;
    reg [8:0] _4677;
    wire _4669;
    wire _4670;
    reg [8:0] _4671;
    wire _4663;
    wire _4664;
    reg [8:0] _4665;
    wire _4657;
    wire _4658;
    reg [8:0] _4659;
    wire _4651;
    wire _4652;
    reg [8:0] _4653;
    wire _4645;
    wire _4646;
    reg [8:0] _4647;
    wire _4639;
    wire _4640;
    reg [8:0] _4641;
    wire _4633;
    wire _4634;
    reg [8:0] _4635;
    wire _4627;
    wire _4628;
    reg [8:0] _4629;
    wire _4621;
    wire _4622;
    reg [8:0] _4623;
    wire _4615;
    wire _4616;
    reg [8:0] _4617;
    wire _4609;
    wire _4610;
    reg [8:0] _4611;
    wire _4603;
    wire _4604;
    reg [8:0] _4605;
    wire _4597;
    wire _4598;
    reg [8:0] _4599;
    wire _4591;
    wire _4592;
    reg [8:0] _4593;
    wire _4585;
    wire _4586;
    reg [8:0] _4587;
    wire _4579;
    wire _4580;
    reg [8:0] _4581;
    wire _4573;
    wire _4574;
    reg [8:0] _4575;
    wire _4567;
    wire _4568;
    reg [8:0] _4569;
    wire _4561;
    wire _4562;
    reg [8:0] _4563;
    wire _4555;
    wire _4556;
    reg [8:0] _4557;
    wire _4549;
    wire _4550;
    reg [8:0] _4551;
    wire _4543;
    wire _4544;
    reg [8:0] _4545;
    wire _4537;
    wire _4538;
    reg [8:0] _4539;
    wire _4531;
    wire _4532;
    reg [8:0] _4533;
    wire _4525;
    wire _4526;
    reg [8:0] _4527;
    wire _4519;
    wire _4520;
    reg [8:0] _4521;
    wire _4513;
    wire _4514;
    reg [8:0] _4515;
    wire _4507;
    wire _4508;
    reg [8:0] _4509;
    wire [4:0] _6092;
    wire [4:0] _6093;
    wire [4:0] _237;
    reg [4:0] _4499;
    wire _4501;
    wire _4502;
    wire [7:0] _6101;
    wire [7:0] _6099;
    wire [7:0] _6102;
    wire [7:0] _238;
    reg [7:0] _6098;
    wire [7:0] _6225;
    wire [7:0] _6110;
    wire [7:0] _6108;
    wire [7:0] _6111;
    wire [7:0] _6112;
    wire [7:0] _239;
    reg [7:0] _6107;
    wire _4469;
    wire [7:0] _4471;
    wire _4467;
    wire [7:0] _4468;
    wire [7:0] _4472;
    wire [1:0] _4462;
    wire [7:0] _4464;
    wire [1:0] _4460;
    wire [7:0] _4461;
    wire [7:0] _4465;
    wire [2:0] _4455;
    wire [7:0] _4457;
    wire [2:0] _4453;
    wire [7:0] _4454;
    wire [7:0] _4458;
    wire [3:0] _4448;
    wire [7:0] _4450;
    wire [3:0] _4446;
    wire [7:0] _4447;
    wire [7:0] _4451;
    wire [4:0] _4441;
    wire [7:0] _4443;
    wire [4:0] _4439;
    wire [7:0] _4440;
    wire [7:0] _4444;
    wire [5:0] _4434;
    wire [7:0] _4436;
    wire [5:0] _4432;
    wire [7:0] _4433;
    wire [7:0] _4437;
    wire [6:0] _4427;
    wire [7:0] _4429;
    wire [6:0] _4425;
    wire [7:0] _4426;
    wire [7:0] _4430;
    wire _6116;
    wire _6118;
    wire _6114;
    wire _6120;
    wire _6121;
    wire _240;
    reg f_rx_msb;
    wire [7:0] _4423;
    wire [3:0] _4418;
    wire [2:0] _4419;
    reg [7:0] _4473;
    wire [3:0] _6168;
    wire [3:0] _6167;
    wire [7:0] _6169;
    wire [1:0] _6165;
    wire [5:0] _6164;
    wire [7:0] _6166;
    wire _6162;
    wire [6:0] _6161;
    wire [7:0] _6163;
    reg [7:0] _6170;
    wire [3:0] _6158;
    wire [3:0] _6157;
    wire [7:0] _6159;
    wire [5:0] _6155;
    wire [1:0] _6154;
    wire [7:0] _6156;
    wire [6:0] _6152;
    reg [7:0] _6149;
    wire [3:0] _6142;
    wire [7:0] _6143;
    wire [5:0] _6138;
    wire [7:0] _6139;
    wire [6:0] _6134;
    wire [7:0] _6135;
    wire _6132;
    wire [7:0] _6136;
    wire _6131;
    wire [7:0] _6140;
    wire _6130;
    wire [7:0] _6144;
    wire [7:0] _6150;
    wire _6151;
    wire [7:0] _6153;
    reg [7:0] _6160;
    reg [7:0] _6171;
    wire [7:0] _6172;
    wire [7:0] _241;
    reg [7:0] f_rx_sr;
    wire [7:0] _4474;
    reg [7:0] f_eng_d;
    wire _6109;
    wire _6215;
    wire _6103;
    wire _6104;
    wire _6213;
    wire [3:0] _6202;
    wire [1:0] _6128;
    wire [4:0] _6185;
    wire [3:0] _6181;
    wire _6183;
    wire _6178;
    wire _6179;
    wire _6176;
    wire _6174;
    wire _6175;
    wire _6177;
    wire _6180;
    wire _6184;
    wire [4:0] _6186;
    wire [4:0] _242;
    reg [4:0] _6124;
    wire [2:0] _6125;
    wire _6126;
    wire [1:0] _6129;
    reg [4:0] _6199;
    wire [4:0] _6194;
    wire [4:0] _6200;
    wire _6201;
    wire [3:0] _6204;
    wire _6190;
    wire [3:0] _6192;
    wire _6188;
    wire [3:0] _6205;
    wire _6187;
    wire [3:0] _6206;
    wire [3:0] _6207;
    wire [3:0] _243;
    reg [3:0] f_rx_n;
    wire _3808;
    wire _3809;
    wire [2:0] _2667;
    wire [2:0] _2666;
    wire [2:0] _2665;
    wire [2:0] _2664;
    reg [2:0] f_w_rx_pin;
    wire _3801;
    wire _3800;
    wire f_partial;
    wire _3803;
    wire _3810;
    wire [1:0] _2659;
    wire [1:0] _2658;
    wire [1:0] _2657;
    wire [1:0] _2656;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3798;
    wire _3799;
    wire _3811;
    reg f_eng_push;
    wire _3820;
    wire _3817;
    wire _3818;
    wire _3816;
    wire _3819;
    wire _3821;
    wire _6216;
    wire _5211;
    reg _6210;
    wire _244;
    wire _6211;
    wire _245;
    wire _6218;
    wire _246;
    reg f_eng_wait;
    wire [7:0] _6224;
    wire _6100;
    wire _6222;
    wire _3753;
    wire _3754;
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
    wire _3755;
    wire _6094;
    wire _6095;
    wire _6220;
    wire _6223;
    wire _247;
    reg _3752;
    wire _3758;
    wire _3757;
    wire _3759;
    wire [7:0] _6226;
    wire [7:0] _6227;
    wire [7:0] _248;
    wire [7:0] _249;
    wire [8:0] _4488;
    wire [7:0] _6228;
    wire [7:0] _250;
    reg [7:0] _4486;
    wire _6229;
    wire _5658;
    wire _5659;
    wire _6230;
    wire _251;
    reg _4483;
    wire [8:0] _4487;
    wire [8:0] _4489;
    reg [8:0] _4503;
    wire [4:0] _6236;
    wire _6233;
    wire _3930;
    wire _3931;
    wire _3932;
    wire _3933;
    wire _3914;
    wire _3915;
    wire _3916;
    wire _3917;
    wire _3934;
    wire _3899;
    wire [1:0] _3893;
    wire [1:0] _3892;
    wire [1:0] _3894;
    wire [1:0] _3890;
    wire [1:0] _3889;
    wire [1:0] _3888;
    wire [1:0] _3887;
    reg [1:0] _3891;
    wire [1:0] f_a_tx_op;
    wire _3897;
    wire _3900;
    wire _6231;
    wire _6232;
    wire _252;
    wire _6234;
    wire [4:0] _6237;
    wire [4:0] _253;
    reg [4:0] _4480;
    reg [8:0] _4690;
    wire [7:0] _4691;
    wire _5667;
    wire _5668;
    wire [7:0] _5669;
    wire _254;
    wire _3910;
    wire _3908;
    wire _3909;
    wire _3911;
    wire [7:0] _5671;
    wire [6:0] _6244;
    wire [7:0] _6245;
    wire [6:0] _6242;
    wire [7:0] _6243;
    wire [7:0] _6246;
    wire [7:0] _6247;
    wire [7:0] _6248;
    wire [7:0] _6249;
    wire [7:0] _6250;
    wire [7:0] _6238;
    wire [7:0] _6239;
    wire [7:0] _6240;
    wire [7:0] _6241;
    wire [7:0] _6251;
    wire [7:0] _255;
    reg [7:0] g_byte;
    wire [7:0] _5672;
    wire _5673;
    wire [7:0] _5681;
    wire _5666;
    wire [7:0] _5682;
    wire _5683;
    wire [2:0] _6259;
    wire [2:0] _6260;
    wire [2:0] _6261;
    wire [2:0] _6262;
    wire [2:0] _6263;
    wire [2:0] _6253;
    wire [2:0] _6254;
    wire [2:0] _6255;
    wire [2:0] _6256;
    wire [2:0] _6257;
    wire [2:0] _6264;
    wire [2:0] _6266;
    wire [2:0] _256;
    reg [2:0] g_bitpos;
    reg _5691;
    wire _5144;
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
    wire [7:0] _257;
    reg [7:0] _6269;
    wire _6292;
    wire _6293;
    wire [4:0] _6288;
    wire _6290;
    wire _6285;
    wire _6287;
    wire _6291;
    wire _6294;
    wire [7:0] _6295;
    wire [7:0] _6296;
    wire [7:0] _258;
    reg [7:0] _6284;
    wire _6307;
    wire _6308;
    wire [4:0] _6303;
    wire _6305;
    wire _6300;
    wire _6302;
    wire _6306;
    wire _6309;
    wire [7:0] _6310;
    wire [7:0] _6311;
    wire [7:0] _259;
    reg [7:0] _6299;
    wire _6322;
    wire _6323;
    wire [4:0] _6318;
    wire _6320;
    wire _6315;
    wire _6317;
    wire _6321;
    wire _6324;
    wire [7:0] _6325;
    wire [7:0] _6326;
    wire [7:0] _260;
    reg [7:0] _6314;
    wire [31:0] _6487;
    wire [30:0] _6480;
    wire [31:0] _6482;
    wire _6473;
    wire _6474;
    wire [31:0] _6476;
    wire [30:0] _6470;
    wire [31:0] _6472;
    wire [31:0] _6477;
    wire _6334;
    wire _6335;
    wire [4:0] _6330;
    wire _6332;
    wire _6327;
    wire _6329;
    wire _6333;
    wire _6336;
    wire [7:0] _6337;
    wire [7:0] _6338;
    wire [7:0] _261;
    reg [7:0] _5854;
    wire [5:0] _5855;
    wire [5:0] _6466;
    wire _6467;
    wire _6468;
    wire [9:0] _6461;
    wire _6463;
    wire _6464;
    wire _6346;
    wire _6347;
    wire [4:0] _6342;
    wire _6344;
    wire _6339;
    wire _6341;
    wire _6345;
    wire _6348;
    wire [7:0] _6349;
    wire [7:0] _6350;
    wire [7:0] _262;
    reg [7:0] _2260;
    wire _5050;
    wire _6460;
    wire _6465;
    wire _6469;
    wire [31:0] _6478;
    wire [31:0] _6479;
    wire _6361;
    wire _6362;
    wire [4:0] _6357;
    wire _6359;
    wire _6354;
    wire _6356;
    wire _6360;
    wire _6363;
    wire [7:0] _6364;
    wire [7:0] _6365;
    wire [7:0] _263;
    reg [7:0] _6353;
    wire [5:0] _6380;
    wire [5:0] _6375;
    wire [5:0] _6376;
    wire [5:0] _6377;
    wire [5:0] _6378;
    wire [5:0] _6369;
    wire [5:0] _6370;
    wire [5:0] _6371;
    wire [5:0] _6372;
    wire [5:0] _6373;
    wire [5:0] _6379;
    wire [5:0] _6381;
    wire [5:0] _6383;
    wire [5:0] _264;
    reg [5:0] g_left;
    wire _2303;
    wire _2304;
    wire _5137;
    wire _5136;
    wire _5138;
    wire _5139;
    wire [31:0] _6483;
    wire _2230;
    wire [31:0] _6484;
    wire [31:0] _6485;
    wire _6394;
    wire _6395;
    wire [4:0] _6390;
    wire _6392;
    wire _6387;
    wire _6389;
    wire _6393;
    wire _6396;
    wire [7:0] _6397;
    wire [7:0] _6398;
    wire [7:0] _265;
    reg [7:0] _6386;
    wire _6409;
    wire _6410;
    wire [4:0] _6405;
    wire _6407;
    wire _6402;
    wire _6404;
    wire _6408;
    wire _6411;
    wire [7:0] _6412;
    wire [7:0] _6413;
    wire [7:0] _266;
    reg [7:0] _6401;
    wire _6424;
    wire _6425;
    wire [4:0] _6420;
    wire _6422;
    wire _6417;
    wire _6419;
    wire _6423;
    wire _6426;
    wire [7:0] _6427;
    wire [7:0] _6428;
    wire [7:0] _267;
    reg [7:0] _6416;
    wire _6439;
    wire _6440;
    wire [4:0] _6435;
    wire _6437;
    wire _6432;
    wire _6434;
    wire _6438;
    wire _6441;
    wire [7:0] _6442;
    wire [7:0] _6443;
    wire [7:0] _268;
    reg [7:0] _6431;
    wire [31:0] _6453;
    wire _6450;
    wire _6451;
    wire [31:0] _6454;
    wire [30:0] _6447;
    wire [31:0] _6449;
    wire [31:0] _6455;
    wire [30:0] _6444;
    wire [31:0] _6446;
    wire [31:0] _6456;
    wire [31:0] _6457;
    wire [31:0] _6458;
    wire [31:0] _6459;
    wire [31:0] _6486;
    wire [31:0] _6488;
    wire [31:0] _6490;
    wire [31:0] _269;
    reg [31:0] g_crc;
    wire _5143;
    wire _5145;
    wire _5692;
    wire _5693;
    wire _6491;
    wire _6492;
    wire _6494;
    wire _6496;
    wire _270;
    reg g_last;
    wire _4011;
    wire _4008;
    wire _4012;
    wire _6498;
    wire _6499;
    wire _6500;
    wire _6502;
    wire _271;
    reg g_prev;
    wire _4005;
    wire _6503;
    wire _6504;
    wire _272;
    reg _4001;
    wire _3997;
    wire _6506;
    wire _6508;
    wire _6510;
    wire _273;
    reg _3995;
    wire _3991;
    wire _3992;
    wire _3996;
    wire _3998;
    wire _4002;
    wire _3990;
    wire _4006;
    wire _4013;
    wire _4014;
    wire _4015;
    wire [15:0] _6521;
    wire [15:0] _6512;
    wire [15:0] _6513;
    wire [15:0] _6514;
    wire [15:0] _6515;
    wire [15:0] _6516;
    wire [15:0] _6522;
    wire [15:0] _6524;
    wire [15:0] _274;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2298;
    wire _2305;
    wire [2:0] _6541;
    wire [2:0] _6542;
    wire [2:0] _6560;
    wire [2:0] _6562;
    wire [2:0] _275;
    reg [2:0] g_run;
    wire _2228;
    wire _6570;
    wire _6571;
    wire [4:0] _6566;
    wire _6568;
    wire _6563;
    wire _6565;
    wire _6569;
    wire _6572;
    wire [7:0] _6573;
    wire [7:0] _6574;
    wire [7:0] _276;
    reg [7:0] _2219;
    wire [1:0] _2220;
    wire _2222;
    wire _2223;
    wire _2229;
    wire _3902;
    wire _3903;
    wire _3906;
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
    wire _3907;
    wire _3913;
    wire _6575;
    wire _6576;
    wire _6577;
    wire _6581;
    wire _5438;
    wire _6583;
    wire _5434;
    wire _5432;
    wire _5435;
    wire _5436;
    wire _6585;
    wire _277;
    reg _2474;
    wire _6587;
    wire _278;
    wire _2282;
    wire _2283;
    wire _2284;
    wire _2285;
    wire _5736;
    wire _5735;
    wire _5737;
    wire _5738;
    wire _5740;
    wire [15:0] _6598;
    wire [15:0] _6600;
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
    wire _6601;
    wire _6602;
    wire _6607;
    wire _6609;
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
    wire _6617;
    wire _6618;
    wire [4:0] _6613;
    wire _6615;
    wire _6610;
    wire _6612;
    wire _6616;
    wire _6619;
    wire [7:0] _6620;
    wire [7:0] _6621;
    wire [7:0] _281;
    reg [7:0] _2066;
    wire _6629;
    wire _6630;
    wire [4:0] _6625;
    wire _6627;
    wire _6622;
    wire _6624;
    wire _6628;
    wire _6631;
    wire [7:0] _6632;
    wire [7:0] _6633;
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
    wire _6641;
    wire _6642;
    wire [4:0] _6637;
    wire _6639;
    wire _6634;
    wire _6636;
    wire _6640;
    wire _6643;
    wire [7:0] _6644;
    wire [7:0] _6645;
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
    wire _3975;
    wire _3976;
    wire _2024;
    wire _3972;
    wire _3970;
    wire _6653;
    wire _6654;
    wire [4:0] _6649;
    wire _6651;
    wire _6646;
    wire _6648;
    wire _6652;
    wire _6655;
    wire [7:0] _6656;
    wire [7:0] _6657;
    wire [7:0] _284;
    reg [7:0] _2021;
    wire _2022;
    wire _3968;
    wire _3969;
    wire _3971;
    wire _3973;
    wire _3977;
    wire _3978;
    wire _3981;
    wire [1:0] _6667;
    wire [1:0] _6719;
    wire _2276;
    wire [1:0] _6721;
    wire _6367;
    wire [1:0] _6728;
    wire _3967;
    wire [1:0] _6735;
    wire _3723;
    wire _3724;
    wire [1:0] _6737;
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
    wire _3716;
    wire _5240;
    wire _6739;
    wire [7:0] _6740;
    wire [7:0] _6741;
    wire [7:0] _286;
    reg [7:0] _1423;
    wire _3717;
    wire _5241;
    wire _287;
    wire _4494;
    wire _4496;
    wire _6742;
    wire [5:0] _6748;
    reg [5:0] _6751;
    wire [5:0] _288;
    wire f_tx_empty;
    wire _3924;
    wire _3925;
    wire _3927;
    wire [7:0] _5451;
    wire [6:0] _6758;
    wire [7:0] _6759;
    wire [6:0] _6756;
    wire [7:0] _6757;
    wire [7:0] _6760;
    wire [7:0] _6761;
    wire [7:0] _6762;
    wire [7:0] _6763;
    wire [7:0] _6764;
    wire [7:0] _6752;
    wire [7:0] _6753;
    wire [7:0] _6754;
    wire [7:0] _6755;
    wire [7:0] _6765;
    wire [7:0] _289;
    reg [7:0] g_byte_0;
    wire [7:0] _5452;
    wire _5453;
    wire [7:0] _5461;
    wire _5446;
    wire [7:0] _5462;
    wire _5463;
    wire [2:0] _6773;
    wire [5:0] _1867;
    wire [5:0] _1863;
    wire _1868;
    wire _1869;
    wire [9:0] _1859;
    wire _1861;
    wire _1862;
    wire _1870;
    wire _1871;
    wire [2:0] _6774;
    wire [2:0] _6775;
    wire [2:0] _6776;
    wire [2:0] _6777;
    wire [2:0] _6767;
    wire [2:0] _6768;
    wire [2:0] _6769;
    wire [2:0] _6770;
    wire [2:0] _6771;
    wire [2:0] _6778;
    wire [2:0] _6780;
    wire [2:0] _290;
    reg [2:0] g_bitpos_0;
    reg _5471;
    wire _5004;
    wire _6791;
    wire _6792;
    wire [4:0] _6787;
    wire _6789;
    wire _6784;
    wire _6786;
    wire _6790;
    wire _6793;
    wire [7:0] _6794;
    wire [7:0] _6795;
    wire [7:0] _291;
    reg [7:0] _6783;
    wire _6806;
    wire _6807;
    wire [4:0] _6802;
    wire _6804;
    wire _6799;
    wire _6801;
    wire _6805;
    wire _6808;
    wire [7:0] _6809;
    wire [7:0] _6810;
    wire [7:0] _292;
    reg [7:0] _6798;
    wire _6821;
    wire _6822;
    wire [4:0] _6817;
    wire _6819;
    wire _6814;
    wire _6816;
    wire _6820;
    wire _6823;
    wire [7:0] _6824;
    wire [7:0] _6825;
    wire [7:0] _293;
    reg [7:0] _6813;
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
    wire [7:0] _294;
    reg [7:0] _6828;
    wire [31:0] _7001;
    wire [30:0] _6994;
    wire [31:0] _6996;
    wire _6987;
    wire _6988;
    wire [31:0] _6990;
    wire [30:0] _6984;
    wire [31:0] _6986;
    wire [31:0] _6991;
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
    wire [7:0] _295;
    reg [7:0] _5634;
    wire [5:0] _5635;
    wire [5:0] _6980;
    wire _6981;
    wire _6982;
    wire [9:0] _6975;
    wire _6977;
    wire _6978;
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
    wire [7:0] _296;
    reg [7:0] _1866;
    wire _4904;
    wire _6974;
    wire _6979;
    wire _6983;
    wire [31:0] _6992;
    wire _1837;
    wire _1858;
    wire [31:0] _6993;
    wire _6875;
    wire _6876;
    wire [4:0] _6871;
    wire _6873;
    wire _6868;
    wire _6870;
    wire _6874;
    wire _6877;
    wire [7:0] _6878;
    wire [7:0] _6879;
    wire [7:0] _297;
    reg [7:0] _6867;
    wire [5:0] _6894;
    wire [5:0] _6889;
    wire [5:0] _6890;
    wire [5:0] _6891;
    wire [5:0] _6892;
    wire [5:0] _6883;
    wire [5:0] _6884;
    wire [5:0] _6885;
    wire [5:0] _6886;
    wire [5:0] _6887;
    wire [5:0] _6893;
    wire [5:0] _6895;
    wire [5:0] _6897;
    wire [5:0] _298;
    reg [5:0] g_left_0;
    wire _1909;
    wire _1910;
    wire _4997;
    wire _4996;
    wire _4998;
    wire _4999;
    wire [31:0] _6997;
    wire _1836;
    wire [31:0] _6998;
    wire [31:0] _6999;
    wire _6908;
    wire _6909;
    wire [4:0] _6904;
    wire _6906;
    wire _6901;
    wire _6903;
    wire _6907;
    wire _6910;
    wire [7:0] _6911;
    wire [7:0] _6912;
    wire [7:0] _299;
    reg [7:0] _6900;
    wire _6923;
    wire _6924;
    wire [4:0] _6919;
    wire _6921;
    wire _6916;
    wire _6918;
    wire _6922;
    wire _6925;
    wire [7:0] _6926;
    wire [7:0] _6927;
    wire [7:0] _300;
    reg [7:0] _6915;
    wire _6938;
    wire _6939;
    wire [4:0] _6934;
    wire _6936;
    wire _6931;
    wire _6933;
    wire _6937;
    wire _6940;
    wire [7:0] _6941;
    wire [7:0] _6942;
    wire [7:0] _301;
    reg [7:0] _6930;
    wire _6953;
    wire _6954;
    wire [4:0] _6949;
    wire _6951;
    wire _6946;
    wire _6948;
    wire _6952;
    wire _6955;
    wire [7:0] _6956;
    wire [7:0] _6957;
    wire [7:0] _302;
    reg [7:0] _6945;
    wire [31:0] _6967;
    wire _6964;
    wire _6965;
    wire [31:0] _6968;
    wire [30:0] _6961;
    wire [31:0] _6963;
    wire [31:0] _6969;
    wire [30:0] _6958;
    wire [31:0] _6960;
    wire [31:0] _6970;
    wire [31:0] _6971;
    wire [31:0] _6972;
    wire [31:0] _6973;
    wire [31:0] _7000;
    wire [31:0] _7002;
    wire [31:0] _7004;
    wire [31:0] _303;
    reg [31:0] g_crc_0;
    wire _5003;
    wire _5005;
    wire _5472;
    wire _5473;
    wire _7005;
    wire _7006;
    wire _7008;
    wire _7010;
    wire _304;
    reg g_last_0;
    wire _4068;
    wire _4065;
    wire _4069;
    wire _7012;
    wire _7013;
    wire _7014;
    wire _7016;
    wire _305;
    reg g_prev_0;
    wire _4062;
    wire _7017;
    wire _7018;
    wire _306;
    reg _4058;
    wire _4054;
    wire _7020;
    wire _7022;
    wire _7024;
    wire _307;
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
    wire [15:0] _7035;
    wire [15:0] _7026;
    wire [15:0] _7027;
    wire [15:0] _7028;
    wire [15:0] _7029;
    wire [15:0] _7030;
    wire [15:0] _7036;
    wire [15:0] _7038;
    wire [15:0] _308;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1904;
    wire _1911;
    wire [2:0] _7055;
    wire [2:0] _7056;
    wire [2:0] _7074;
    wire [2:0] _7076;
    wire [2:0] _309;
    reg [2:0] g_run_0;
    wire _1834;
    wire _7084;
    wire _7085;
    wire [4:0] _7080;
    wire _7082;
    wire _7077;
    wire _7079;
    wire _7083;
    wire _7086;
    wire [7:0] _7087;
    wire [7:0] _7088;
    wire [7:0] _310;
    reg [7:0] _1825;
    wire [1:0] _1826;
    wire _1828;
    wire _1829;
    wire _1835;
    wire _3918;
    wire _3919;
    wire _3922;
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
    wire _3923;
    wire _3929;
    wire _7089;
    wire _7090;
    wire _7091;
    wire _7095;
    wire _6000;
    wire _7097;
    wire _6013;
    wire _6011;
    wire _6014;
    wire _6015;
    wire _7099;
    wire _311;
    reg _2500;
    wire _7101;
    wire _312;
    wire _1888;
    wire _7109;
    wire _7110;
    wire [4:0] _7105;
    wire _7107;
    wire _7102;
    wire _7104;
    wire _7108;
    wire _7111;
    wire [7:0] _7112;
    wire [7:0] _7113;
    wire [7:0] _313;
    reg [7:0] _1886;
    wire _1887;
    wire _1889;
    wire _1890;
    wire _1891;
    wire _5516;
    wire _5515;
    wire _5517;
    wire _5518;
    wire _5520;
    wire [15:0] _7124;
    wire [15:0] _7126;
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
    wire _7127;
    wire _7128;
    wire _7133;
    wire _7135;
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
    wire _7143;
    wire _7144;
    wire [4:0] _7139;
    wire _7141;
    wire _7136;
    wire _7138;
    wire _7142;
    wire _7145;
    wire [7:0] _7146;
    wire [7:0] _7147;
    wire [7:0] _318;
    reg [7:0] _1669;
    wire _7155;
    wire _7156;
    wire [4:0] _7151;
    wire _7153;
    wire _7148;
    wire _7150;
    wire _7154;
    wire _7157;
    wire [7:0] _7158;
    wire [7:0] _7159;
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
    wire _7167;
    wire _7168;
    wire [4:0] _7163;
    wire _7165;
    wire _7160;
    wire _7162;
    wire _7166;
    wire _7169;
    wire [7:0] _7170;
    wire [7:0] _7171;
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
    wire _7179;
    wire _7180;
    wire [4:0] _7175;
    wire _7177;
    wire _7172;
    wire _7174;
    wire _7178;
    wire _7181;
    wire [7:0] _7182;
    wire [7:0] _7183;
    wire [7:0] _321;
    reg [7:0] _1624;
    wire _1625;
    wire _1621;
    wire _1626;
    wire _1822;
    wire [1:0] _7249;
    wire _1882;
    wire [1:0] _7251;
    wire _6881;
    wire [1:0] _7258;
    wire _4024;
    wire [1:0] _7265;
    wire [2:0] _2651;
    wire [2:0] _2650;
    wire [2:0] _2649;
    wire [2:0] _2648;
    reg [2:0] f_w_tx_pin;
    wire _2644;
    wire _2643;
    wire _2642;
    wire _2641;
    reg _2645;
    wire _7184;
    wire _7185;
    wire [2:0] _7187;
    wire [2:0] _322;
    wire _3765;
    wire _3766;
    wire [1:0] _7267;
    wire [1:0] _323;
    reg [1:0] g_mode_0;
    wire _1652;
    wire _2496;
    wire [1:0] _7268;
    wire [1:0] _324;
    wire _7276;
    wire _7277;
    wire [4:0] _7272;
    wire _7274;
    wire _7269;
    wire _7271;
    wire _7275;
    wire _7278;
    wire [7:0] _7279;
    wire _4181;
    wire _4182;
    wire [7:0] _7280;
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
    wire _7281;
    wire _7283;
    wire _7285;
    wire _7287;
    wire _326;
    reg _1938;
    wire _2462;
    wire [2:0] _7291;
    wire [2:0] _7292;
    wire [2:0] _7294;
    wire [2:0] _7295;
    wire [2:0] _327;
    reg [2:0] f_pf_n;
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
    wire _7289;
    wire _7297;
    wire _7298;
    wire _328;
    reg f_pf_infl;
    wire _7302;
    wire [127:0] _7303;
    wire [127:0] _329;
    reg [127:0] f_shadow0;
    wire [63:0] _2623;
    wire [2:0] _5319;
    wire [2:0] _5318;
    wire [2:0] _5320;
    wire [2:0] _5316;
    wire [2:0] _5315;
    wire [2:0] _5314;
    wire [2:0] _5313;
    reg [2:0] _5317;
    wire [2:0] f_a_rst;
    wire _7304;
    wire _7305;
    wire [15:0] _7315;
    wire [15:0] _7317;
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
    reg [7:0] _7324;
    wire [7:0] _7325;
    wire [7:0] _7326;
    wire [7:0] f_watch;
    wire [7:0] _7321;
    wire [7:0] _7322;
    wire [7:0] _7327;
    wire _7318;
    wire _7319;
    wire [7:0] _7328;
    reg [7:0] _7331;
    wire [7:0] f_kept;
    wire [7:0] _429;
    reg [7:0] _423;
    wire [7:0] f_chg_now;
    wire _7333;
    wire [7:0] _7335;
    wire _7332;
    wire [7:0] _7336;
    wire [7:0] _7338;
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
    reg [5:0] _7348;
    wire _7349;
    wire _7350;
    wire [5:0] _7351;
    wire [5:0] _7342;
    wire [5:0] _335;
    reg [5:0] _7341;
    wire [1:0] f_policy;
    wire _7345;
    wire [5:0] _7346;
    wire [5:0] _7347;
    wire [5:0] _7352;
    wire _7343;
    wire [5:0] _7353;
    wire [5:0] _7354;
    wire [5:0] _336;
    reg [5:0] _1432;
    wire [5:0] _4318;
    wire _4319;
    wire _4320;
    wire _4321;
    wire _4326;
    wire _4331;
    wire _4336;
    wire _4317;
    wire _4337;
    wire _4364;
    wire _7356;
    wire _5422;
    wire _5423;
    wire _5421;
    wire _5424;
    wire _7358;
    wire _337;
    reg f_pf_on;
    wire [1:0] _7371;
    wire [3:0] _7367;
    wire _7369;
    wire _7364;
    wire _7365;
    wire _7362;
    wire _7360;
    wire _7361;
    wire _7363;
    wire _7366;
    wire _7370;
    wire [1:0] _7372;
    wire [1:0] _338;
    reg [1:0] _1944;
    wire _1945;
    wire _1940;
    wire _1941;
    wire _1946;
    wire _1950;
    wire _1955;
    wire _2607;
    wire _2597;
    wire _2598;
    wire f_entry_now;
    wire f_act_en;
    wire _7374;
    wire [15:0] _7384;
    wire [15:0] _7386;
    wire [15:0] _339;
    reg [15:0] f_clk0;
    wire [1:0] _2850;
    reg [15:0] _2851;
    wire [15:0] _2849;
    wire _2852;
    wire [63:0] _519;
    wire _2847;
    wire _2845;
    wire _2846;
    wire _2848;
    wire _2853;
    wire _2858;
    wire _2880;
    wire f_viol_now;
    wire [2:0] _7392;
    wire [2:0] _7395;
    wire _7388;
    wire [2:0] _7396;
    wire _7387;
    wire [2:0] _7401;
    wire [2:0] _7403;
    wire [2:0] _340;
    reg [2:0] f_beat_r;
    wire _458;
    wire f_in_fetch;
    wire _459;
    wire [127:0] _7408;
    wire _7404;
    wire [127:0] _7409;
    wire [127:0] _341;
    reg [127:0] _389;
    wire [511:0] f_rec;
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
    wire [1:0] _7673;
    wire _7658;
    wire [1:0] _7660;
    wire _7656;
    wire [1:0] _7674;
    wire _7655;
    wire [1:0] _7677;
    wire _7412;
    wire _7411;
    wire _7413;
    wire _7414;
    wire _342;
    reg _2595;
    wire [1:0] _7679;
    wire [5:0] _7417;
    wire _7416;
    wire [5:0] _7418;
    wire [5:0] _7419;
    wire [5:0] _343;
    reg [5:0] _2588;
    wire [6:0] _2589;
    wire _2590;
    wire [5:0] _7422;
    wire _7421;
    wire [5:0] _7423;
    wire [5:0] _7424;
    wire [5:0] _344;
    reg [5:0] _2583;
    wire gnd;
    wire [6:0] _2584;
    wire _2585;
    wire _2591;
    wire [7:0] _7431;
    wire [7:0] _7432;
    wire [7:0] _345;
    reg [7:0] _7427;
    wire [7:0] _7439;
    wire [7:0] _7440;
    wire [7:0] _346;
    reg [7:0] _7435;
    wire [7:0] _7447;
    wire [7:0] _7448;
    wire [7:0] _347;
    reg [7:0] _7443;
    wire [7:0] _7455;
    wire [7:0] _7456;
    wire [7:0] _348;
    reg [7:0] _7451;
    wire [31:0] _7644;
    wire [31:0] _7642;
    wire [31:0] _7571;
    wire [30:0] _7569;
    wire [31:0] _7570;
    wire [31:0] _7572;
    wire [30:0] _7566;
    wire [31:0] _7567;
    wire [30:0] _7559;
    wire [31:0] _7560;
    wire [31:0] _7562;
    wire [30:0] _7556;
    wire [31:0] _7557;
    wire [30:0] _7549;
    wire [31:0] _7550;
    wire [31:0] _7552;
    wire [30:0] _7546;
    wire [31:0] _7547;
    wire [30:0] _7539;
    wire [31:0] _7540;
    wire [31:0] _7542;
    wire [30:0] _7536;
    wire [31:0] _7537;
    wire [30:0] _7529;
    wire [31:0] _7530;
    wire [31:0] _7532;
    wire [30:0] _7526;
    wire [31:0] _7527;
    wire [30:0] _7519;
    wire [31:0] _7520;
    wire [31:0] _7522;
    wire [30:0] _7516;
    wire [31:0] _7517;
    wire [30:0] _7509;
    wire [31:0] _7510;
    wire [31:0] _7512;
    wire [30:0] _7506;
    wire [31:0] _7507;
    wire [30:0] _7499;
    wire [31:0] _7500;
    wire [31:0] _7502;
    wire [30:0] _7496;
    wire [31:0] _7497;
    wire [7:0] _7490;
    wire [7:0] _7489;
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
    wire [127:0] _350;
    wire [7:0] _7475;
    wire [12:0] _7472;
    wire [12:0] _7473;
    wire [3:0] _7474;
    reg [7:0] _7491;
    wire [31:0] _7492;
    wire _7469;
    wire _7470;
    wire [31:0] _7574;
    wire [31:0] _7467;
    wire [31:0] _7575;
    wire [31:0] _351;
    reg [31:0] _7465;
    wire [31:0] _7493;
    wire _7494;
    wire [31:0] _7503;
    wire _7504;
    wire [31:0] _7513;
    wire _7514;
    wire [31:0] _7523;
    wire _7524;
    wire [31:0] _7533;
    wire _7534;
    wire [31:0] _7543;
    wire _7544;
    wire [31:0] _7553;
    wire _7554;
    wire [31:0] _7563;
    wire _7564;
    wire [31:0] _7573;
    wire [31:0] _7643;
    wire f_sw_match;
    wire _7646;
    wire _7648;
    wire _1970;
    wire _1969;
    wire f_store_we;
    wire _7636;
    wire _7637;
    wire _7639;
    wire _7641;
    wire [6:0] _1601;
    wire _7588;
    wire [6:0] _7582;
    wire [6:0] _7583;
    wire [6:0] _7584;
    wire [6:0] _352;
    reg [6:0] _7578;
    wire _7586;
    wire _7589;
    wire [6:0] _7591;
    wire [6:0] _7592;
    wire [6:0] _353;
    reg [6:0] _1602;
    wire [12:0] _1604;
    wire [12:0] _7596;
    wire [12:0] _7594;
    wire [12:0] _7597;
    wire [12:0] _354;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7632;
    wire [3:0] _7579;
    wire _7581;
    wire _7600;
    wire _7601;
    wire _355;
    reg _4107;
    wire f_spec_we;
    wire [3:0] _7428;
    wire _7430;
    wire _7604;
    wire [3:0] _7436;
    wire _7438;
    wire _7606;
    wire [3:0] _7444;
    wire _7446;
    wire _7608;
    wire [3:0] _7452;
    wire _7454;
    wire _7610;
    wire _3949;
    wire _3946;
    wire _3947;
    wire _3944;
    wire _3945;
    wire _3948;
    wire _3950;
    wire _7611;
    wire _356;
    reg _7626;
    wire [3:0] _2544;
    wire _2546;
    wire _7614;
    wire _1575;
    wire _1576;
    wire _7615;
    wire _357;
    reg _1968;
    wire _7623;
    wire _7627;
    wire _7628;
    wire _7629;
    wire _7634;
    wire _7461;
    wire _7618;
    wire _7617;
    wire _7619;
    wire _7620;
    wire _358;
    reg _7459;
    wire _7460;
    wire _7462;
    wire _7622;
    wire _7635;
    wire _359;
    reg f_sweeping;
    wire _7649;
    wire _360;
    reg f_image_valid;
    wire _7652;
    wire [3:0] _3861;
    wire _7651;
    wire _7653;
    wire _3857;
    wire _3858;
    wire _3854;
    wire _3855;
    wire _3852;
    wire _1472;
    wire _1467;
    wire _1473;
    wire _3853;
    wire _3856;
    wire _3859;
    wire _7654;
    wire _361;
    reg _2576;
    wire _2580;
    wire _2592;
    wire [1:0] _7681;
    wire [1:0] _362;
    reg [1:0] _384;
    wire _1540;
    wire _2840;
    wire _363;
    wire [7:0] _7745;
    wire [3:0] _7742;
    reg [7:0] _7759;
    wire _7741;
    wire [7:0] _7777;
    wire [12:0] _7700;
    wire [15:0] _7702;
    wire [15:0] _7699;
    wire [2:0] _7694;
    wire _7696;
    wire _7693;
    wire _7697;
    wire [15:0] _7703;
    wire [7:0] _7689;
    wire [15:0] _7690;
    wire [7:0] _7686;
    wire [15:0] _7687;
    wire _7685;
    wire [15:0] _7688;
    wire _7683;
    wire [15:0] _7691;
    wire [15:0] _7704;
    wire [15:0] _7705;
    wire [15:0] _364;
    reg [15:0] _1560;
    wire _7740;
    wire [7:0] _7800;
    wire [2:0] _1474;
    reg [7:0] _7824;
    wire _366;
    reg _1486;
    reg _1489;
    wire [6:0] _7706;
    wire [6:0] _7707;
    wire [6:0] _367;
    reg [6:0] _1483;
    wire [7:0] _1490;
    wire _7713;
    wire [7:0] _7714;
    wire [7:0] _7715;
    wire [7:0] _7717;
    wire [7:0] _368;
    reg [7:0] _1470;
    wire _1471;
    wire [1:0] _7722;
    wire _7719;
    wire _7720;
    wire [1:0] _7723;
    wire _1460;
    wire _1461;
    wire [1:0] _7724;
    wire [1:0] _7726;
    wire [1:0] _369;
    reg [1:0] _1464;
    wire _1466;
    wire _7738;
    wire [7:0] _7825;
    wire [6:0] _7735;
    wire [7:0] _7737;
    wire [2:0] _7728;
    wire _1454;
    wire _1450;
    wire _1455;
    wire [2:0] _7729;
    wire [2:0] _7731;
    wire [2:0] _370;
    reg [2:0] _1458;
    wire _4090;
    wire [7:0] _7826;
    reg _1453;
    wire _372;
    reg _1446;
    reg _1449;
    wire _4083;
    wire _4084;
    wire _4085;
    wire [7:0] _7827;
    wire _7710;
    reg _7709;
    wire _7711;
    wire [7:0] _7831;
    wire [7:0] _373;
    reg [7:0] _7734;
    wire _7832;
    wire vdd;
    wire _375;
    wire _377;
    wire _379;
    reg _1440;
    reg _1442;
    wire _1443;
    wire _7833;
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
    assign _2568 = f_pf_n[1:0];
    assign _2567 = f_beat_r[1:0];
    assign _2569 = _1955 ? _2568 : _2567;
    assign f_beat = { gnd,
                      _2569 };
    assign _2571 = f_beat[1:0];
    assign _2572 = { _1432,
                     _2571 };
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
    assign _2558 = f_pf_n[1:0];
    assign _2559 = { f_pf_loc,
                     _2558 };
    assign _2557 = _2556[11:4];
    assign _2560 = _2539 ? _2559 : _2557;
    assign _2561 = f_store_we ? _2543 : _2560;
    assign _2566 = f_sweeping ? _2565 : _2561;
    assign _2573 = f_fetch_rd ? _2572 : _2566;
    assign _2788 = _2697 & _2787;
    assign _2789 = ~ _2788;
    assign _2635 = _2623[23:16];
    assign _2634 = _519[23:16];
    assign _2636 = _1955 ? _2635 : _2634;
    assign _2632 = _926[86:79];
    assign _2631 = _920[86:79];
    assign _2630 = _914[86:79];
    assign _2629 = _400[86:79];
    always @* begin
        case (f_winner)
        0:
            _2633 <= _2629;
        1:
            _2633 <= _2630;
        2:
            _2633 <= _2631;
        default:
            _2633 <= _2632;
        endcase
    end
    assign _2637 = f_entry_now ? _2636 : _2633;
    assign _2638 = _2637 & f_a_mask;
    assign _2627 = ~ f_a_mask;
    assign _2628 = f_poe & _2627;
    assign _2639 = _2628 | _2638;
    assign _2689 = _2639 | _2688;
    assign _2690 = _2613 ? _2689 : f_poe;
    assign _2692 = _2595 ? _1512 : _2690;
    assign _2694 = _2592 ? _1512 : _2692;
    assign _26 = _2694;
    always @(posedge _377) begin
        if (_375)
            f_poe <= _1512;
        else
            f_poe <= _26;
    end
    assign _2790 = f_poe & _2789;
    assign _2826 = ~ _2697;
    assign _2785 = f_lane1_out & _2779;
    assign _2784 = ~ f_lane1_out;
    assign _2782 = ~ f_lane0_out;
    assign _2783 = _2782 & _2779;
    assign _2781 = f_lane0_out & _2779;
    assign _2780 = ~ f_lane0_out;
    assign _2779 = f_pout[0:0];
    assign _2778 = _2707[2:0];
    always @* begin
        case (_2778)
        0:
            _2786 <= _2779;
        1:
            _2786 <= f_lane0_out;
        2:
            _2786 <= _2780;
        3:
            _2786 <= _2781;
        4:
            _2786 <= _2783;
        5:
            _2786 <= f_lane1_out;
        6:
            _2786 <= _2784;
        default:
            _2786 <= _2785;
        endcase
    end
    assign _2776 = f_lane1_out & _2770;
    assign _2775 = ~ f_lane1_out;
    assign _2773 = ~ f_lane0_out;
    assign _2774 = _2773 & _2770;
    assign _2772 = f_lane0_out & _2770;
    assign _2771 = ~ f_lane0_out;
    assign _2770 = f_pout[1:1];
    assign _2769 = _2707[5:3];
    always @* begin
        case (_2769)
        0:
            _2777 <= _2770;
        1:
            _2777 <= f_lane0_out;
        2:
            _2777 <= _2771;
        3:
            _2777 <= _2772;
        4:
            _2777 <= _2774;
        5:
            _2777 <= f_lane1_out;
        6:
            _2777 <= _2775;
        default:
            _2777 <= _2776;
        endcase
    end
    assign _2767 = f_lane1_out & _2761;
    assign _2766 = ~ f_lane1_out;
    assign _2764 = ~ f_lane0_out;
    assign _2765 = _2764 & _2761;
    assign _2763 = f_lane0_out & _2761;
    assign _2762 = ~ f_lane0_out;
    assign _2761 = f_pout[2:2];
    assign _2760 = _2707[8:6];
    always @* begin
        case (_2760)
        0:
            _2768 <= _2761;
        1:
            _2768 <= f_lane0_out;
        2:
            _2768 <= _2762;
        3:
            _2768 <= _2763;
        4:
            _2768 <= _2765;
        5:
            _2768 <= f_lane1_out;
        6:
            _2768 <= _2766;
        default:
            _2768 <= _2767;
        endcase
    end
    assign _2758 = f_lane1_out & _2752;
    assign _2757 = ~ f_lane1_out;
    assign _2755 = ~ f_lane0_out;
    assign _2756 = _2755 & _2752;
    assign _2754 = f_lane0_out & _2752;
    assign _2753 = ~ f_lane0_out;
    assign _2752 = f_pout[3:3];
    assign _2751 = _2707[11:9];
    always @* begin
        case (_2751)
        0:
            _2759 <= _2752;
        1:
            _2759 <= f_lane0_out;
        2:
            _2759 <= _2753;
        3:
            _2759 <= _2754;
        4:
            _2759 <= _2756;
        5:
            _2759 <= f_lane1_out;
        6:
            _2759 <= _2757;
        default:
            _2759 <= _2758;
        endcase
    end
    assign _2749 = f_lane1_out & _2743;
    assign _2748 = ~ f_lane1_out;
    assign _2746 = ~ f_lane0_out;
    assign _2747 = _2746 & _2743;
    assign _2745 = f_lane0_out & _2743;
    assign _2744 = ~ f_lane0_out;
    assign _2743 = f_pout[4:4];
    assign _2742 = _2707[14:12];
    always @* begin
        case (_2742)
        0:
            _2750 <= _2743;
        1:
            _2750 <= f_lane0_out;
        2:
            _2750 <= _2744;
        3:
            _2750 <= _2745;
        4:
            _2750 <= _2747;
        5:
            _2750 <= f_lane1_out;
        6:
            _2750 <= _2748;
        default:
            _2750 <= _2749;
        endcase
    end
    assign _2740 = f_lane1_out & _2734;
    assign _2739 = ~ f_lane1_out;
    assign _2737 = ~ f_lane0_out;
    assign _2738 = _2737 & _2734;
    assign _2736 = f_lane0_out & _2734;
    assign _2735 = ~ f_lane0_out;
    assign _2734 = f_pout[5:5];
    assign _2733 = _2707[17:15];
    always @* begin
        case (_2733)
        0:
            _2741 <= _2734;
        1:
            _2741 <= f_lane0_out;
        2:
            _2741 <= _2735;
        3:
            _2741 <= _2736;
        4:
            _2741 <= _2738;
        5:
            _2741 <= f_lane1_out;
        6:
            _2741 <= _2739;
        default:
            _2741 <= _2740;
        endcase
    end
    assign _2731 = f_lane1_out & _2725;
    assign _2730 = ~ f_lane1_out;
    assign _2728 = ~ f_lane0_out;
    assign _2729 = _2728 & _2725;
    assign _2727 = f_lane0_out & _2725;
    assign _2726 = ~ f_lane0_out;
    assign _2725 = f_pout[6:6];
    assign _2724 = _2707[20:18];
    always @* begin
        case (_2724)
        0:
            _2732 <= _2725;
        1:
            _2732 <= f_lane0_out;
        2:
            _2732 <= _2726;
        3:
            _2732 <= _2727;
        4:
            _2732 <= _2729;
        5:
            _2732 <= f_lane1_out;
        6:
            _2732 <= _2730;
        default:
            _2732 <= _2731;
        endcase
    end
    assign _2722 = f_lane1_out & _2712;
    assign _2721 = ~ f_lane1_out;
    assign _2717 = ~ f_lane0_out;
    assign _2718 = _2717 & _2712;
    assign _2716 = f_lane0_out & _2712;
    assign _2715 = ~ f_lane0_out;
    assign _2817 = _2816[3:0];
    assign _2819 = { _2817,
                     _2453 };
    assign _2814 = 2'b00;
    assign _2813 = _2812[5:0];
    assign _2815 = { _2813,
                     _2814 };
    assign _2809 = f_tx_sr[6:0];
    assign _2811 = { _2809,
                     _1291 };
    assign _2808 = f_w_tx_pin[0:0];
    assign _2812 = _2808 ? _2811 : f_tx_sr;
    assign _2807 = f_w_tx_pin[1:1];
    assign _2816 = _2807 ? _2815 : _2812;
    assign _2806 = f_w_tx_pin[2:2];
    assign _2820 = _2806 ? _2819 : _2816;
    assign _2821 = _2820 & _2688;
    assign _2684 = _2683[3:0];
    assign _2686 = { _2684,
                     _2453 };
    assign _2680 = _2679[5:0];
    assign _2682 = { _2680,
                     _2814 };
    assign _2676 = _2675[6:0];
    assign _2678 = { _2676,
                     _1291 };
    assign _2673 = 8'b00001111;
    assign _2672 = 8'b00000011;
    assign _2671 = 8'b00000001;
    always @* begin
        case (_2670)
        0:
            _2675 <= _2671;
        1:
            _2675 <= _2672;
        2:
            _2675 <= _2673;
        default:
            _2675 <= _1510;
        endcase
    end
    assign _2655 = f_w_tx_pin[0:0];
    assign _2679 = _2655 ? _2678 : _2675;
    assign _2654 = f_w_tx_pin[1:1];
    assign _2683 = _2654 ? _2682 : _2679;
    assign _2653 = f_w_tx_pin[2:2];
    assign _2687 = _2653 ? _2686 : _2683;
    assign _2640 = ~ f_entry_now;
    assign f_a_tx_en = _2640 & _2645;
    assign _2688 = f_a_tx_en ? _2687 : _1512;
    assign _2804 = ~ _2688;
    assign _2799 = _2623[15:8];
    assign _2798 = _519[15:8];
    assign _2800 = _1955 ? _2799 : _2798;
    assign _2796 = _926[78:71];
    assign _2795 = _920[78:71];
    assign _2794 = _914[78:71];
    assign _2793 = _400[78:71];
    always @* begin
        case (f_winner)
        0:
            _2797 <= _2793;
        1:
            _2797 <= _2794;
        2:
            _2797 <= _2795;
        default:
            _2797 <= _2796;
        endcase
    end
    assign _2801 = f_entry_now ? _2800 : _2797;
    assign _2802 = _2801 & f_a_mask;
    assign _2624 = _2623[7:0];
    assign _2622 = _519[7:0];
    assign _2625 = _1955 ? _2624 : _2622;
    assign _2620 = _926[70:63];
    assign _2619 = _920[70:63];
    assign _2618 = _914[70:63];
    assign _2617 = _400[70:63];
    always @* begin
        case (f_winner)
        0:
            _2621 <= _2617;
        1:
            _2621 <= _2618;
        2:
            _2621 <= _2619;
        default:
            _2621 <= _2620;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2625 : _2621;
    assign _2791 = ~ f_a_mask;
    assign _2792 = f_pout & _2791;
    assign _2803 = _2792 | _2802;
    assign _2805 = _2803 & _2804;
    assign _2822 = _2805 | _2821;
    assign _2611 = _855 == _2814;
    assign f_drive = _2611 | _857;
    assign _2613 = f_act_en & f_drive;
    assign _2823 = _2613 ? _2822 : f_pout;
    assign _2825 = _2592 ? _1512 : _2823;
    assign _28 = _2825;
    always @(posedge _377) begin
        if (_375)
            f_pout <= _1512;
        else
            f_pout <= _28;
    end
    assign _2712 = f_pout[7:7];
    assign _2707 = { _2700,
                     _2703,
                     _2706 };
    assign _2708 = _2707[23:21];
    always @* begin
        case (_2708)
        0:
            _2723 <= _2712;
        1:
            _2723 <= f_lane0_out;
        2:
            _2723 <= _2715;
        3:
            _2723 <= _2716;
        4:
            _2723 <= _2718;
        5:
            _2723 <= f_lane1_out;
        6:
            _2723 <= _2721;
        default:
            _2723 <= _2722;
        endcase
    end
    assign _2787 = { _2723,
                     _2732,
                     _2741,
                     _2750,
                     _2759,
                     _2768,
                     _2777,
                     _2786 };
    assign _2827 = _2787 & _2826;
    always @(posedge _377) begin
        if (_375)
            _2871 <= _2814;
        else
            _2871 <= _2868;
    end
    assign _2878 = { _2871,
                     _2874,
                     _2877 };
    always @(posedge _377) begin
        if (_375)
            _2837 <= _1291;
        else
            _2837 <= _1420;
    end
    assign _2844 = { _2837,
                     _2839,
                     _2840,
                     _2843 };
    always @(posedge _377) begin
        if (_375)
            _2833 <= _2814;
        else
            _2833 <= f_winner;
    end
    assign _2830 = _1432[5:4];
    assign _2834 = { _2830,
                     _2833 };
    assign _2829 = _1432[3:0];
    assign _2828 = _1423[5:4];
    always @* begin
        case (_2828)
        0:
            _2879 <= _2829;
        1:
            _2879 <= _2834;
        2:
            _2879 <= _2844;
        default:
            _2879 <= _2878;
        endcase
    end
    always @(posedge _377) begin
        if (_375)
            _2884 <= _1291;
        else
            _2884 <= f_viol_now;
    end
    assign _7829 = ~ _111;
    assign _7828 = ~ _112;
    assign _7830 = { _363,
                     _122,
                     _120,
                     _113,
                     _7828,
                     _7829,
                     _110,
                     _109 };
    assign _2940 = _2916 ? _2939 : _2919;
    assign _34 = _2940;
    always @(posedge _377) begin
        if (_375)
            _2919 <= _1512;
        else
            _2919 <= _34;
    end
    assign _35 = _2919;
    assign _7823 = _5899 ? _1512 : _35;
    assign _3155 = 5'b11111;
    assign _3156 = _36 == _3155;
    assign _3157 = _2944 & _3156;
    always @(posedge _377) begin
        if (_375)
            _3158 <= _1512;
        else
            if (_3157)
                _3158 <= _248;
    end
    assign _3149 = 5'b11110;
    assign _3150 = _36 == _3149;
    assign _3151 = _2944 & _3150;
    always @(posedge _377) begin
        if (_375)
            _3152 <= _1512;
        else
            if (_3151)
                _3152 <= _248;
    end
    assign _3143 = 5'b11101;
    assign _3144 = _36 == _3143;
    assign _3145 = _2944 & _3144;
    always @(posedge _377) begin
        if (_375)
            _3146 <= _1512;
        else
            if (_3145)
                _3146 <= _248;
    end
    assign _3137 = 5'b11100;
    assign _3138 = _36 == _3137;
    assign _3139 = _2944 & _3138;
    always @(posedge _377) begin
        if (_375)
            _3140 <= _1512;
        else
            if (_3139)
                _3140 <= _248;
    end
    assign _3131 = 5'b11011;
    assign _3132 = _36 == _3131;
    assign _3133 = _2944 & _3132;
    always @(posedge _377) begin
        if (_375)
            _3134 <= _1512;
        else
            if (_3133)
                _3134 <= _248;
    end
    assign _3125 = 5'b11010;
    assign _3126 = _36 == _3125;
    assign _3127 = _2944 & _3126;
    always @(posedge _377) begin
        if (_375)
            _3128 <= _1512;
        else
            if (_3127)
                _3128 <= _248;
    end
    assign _3119 = 5'b11001;
    assign _3120 = _36 == _3119;
    assign _3121 = _2944 & _3120;
    always @(posedge _377) begin
        if (_375)
            _3122 <= _1512;
        else
            if (_3121)
                _3122 <= _248;
    end
    assign _3113 = 5'b11000;
    assign _3114 = _36 == _3113;
    assign _3115 = _2944 & _3114;
    always @(posedge _377) begin
        if (_375)
            _3116 <= _1512;
        else
            if (_3115)
                _3116 <= _248;
    end
    assign _3107 = 5'b10111;
    assign _3108 = _36 == _3107;
    assign _3109 = _2944 & _3108;
    always @(posedge _377) begin
        if (_375)
            _3110 <= _1512;
        else
            if (_3109)
                _3110 <= _248;
    end
    assign _3101 = 5'b10110;
    assign _3102 = _36 == _3101;
    assign _3103 = _2944 & _3102;
    always @(posedge _377) begin
        if (_375)
            _3104 <= _1512;
        else
            if (_3103)
                _3104 <= _248;
    end
    assign _3095 = 5'b10101;
    assign _3096 = _36 == _3095;
    assign _3097 = _2944 & _3096;
    always @(posedge _377) begin
        if (_375)
            _3098 <= _1512;
        else
            if (_3097)
                _3098 <= _248;
    end
    assign _3089 = 5'b10100;
    assign _3090 = _36 == _3089;
    assign _3091 = _2944 & _3090;
    always @(posedge _377) begin
        if (_375)
            _3092 <= _1512;
        else
            if (_3091)
                _3092 <= _248;
    end
    assign _3083 = 5'b10011;
    assign _3084 = _36 == _3083;
    assign _3085 = _2944 & _3084;
    always @(posedge _377) begin
        if (_375)
            _3086 <= _1512;
        else
            if (_3085)
                _3086 <= _248;
    end
    assign _3077 = 5'b10010;
    assign _3078 = _36 == _3077;
    assign _3079 = _2944 & _3078;
    always @(posedge _377) begin
        if (_375)
            _3080 <= _1512;
        else
            if (_3079)
                _3080 <= _248;
    end
    assign _3071 = 5'b10001;
    assign _3072 = _36 == _3071;
    assign _3073 = _2944 & _3072;
    always @(posedge _377) begin
        if (_375)
            _3074 <= _1512;
        else
            if (_3073)
                _3074 <= _248;
    end
    assign _3065 = 5'b10000;
    assign _3066 = _36 == _3065;
    assign _3067 = _2944 & _3066;
    always @(posedge _377) begin
        if (_375)
            _3068 <= _1512;
        else
            if (_3067)
                _3068 <= _248;
    end
    assign _3059 = 5'b01111;
    assign _3060 = _36 == _3059;
    assign _3061 = _2944 & _3060;
    always @(posedge _377) begin
        if (_375)
            _3062 <= _1512;
        else
            if (_3061)
                _3062 <= _248;
    end
    assign _3053 = 5'b01110;
    assign _3054 = _36 == _3053;
    assign _3055 = _2944 & _3054;
    always @(posedge _377) begin
        if (_375)
            _3056 <= _1512;
        else
            if (_3055)
                _3056 <= _248;
    end
    assign _3047 = 5'b01101;
    assign _3048 = _36 == _3047;
    assign _3049 = _2944 & _3048;
    always @(posedge _377) begin
        if (_375)
            _3050 <= _1512;
        else
            if (_3049)
                _3050 <= _248;
    end
    assign _3041 = 5'b01100;
    assign _3042 = _36 == _3041;
    assign _3043 = _2944 & _3042;
    always @(posedge _377) begin
        if (_375)
            _3044 <= _1512;
        else
            if (_3043)
                _3044 <= _248;
    end
    assign _3035 = 5'b01011;
    assign _3036 = _36 == _3035;
    assign _3037 = _2944 & _3036;
    always @(posedge _377) begin
        if (_375)
            _3038 <= _1512;
        else
            if (_3037)
                _3038 <= _248;
    end
    assign _3029 = 5'b01010;
    assign _3030 = _36 == _3029;
    assign _3031 = _2944 & _3030;
    always @(posedge _377) begin
        if (_375)
            _3032 <= _1512;
        else
            if (_3031)
                _3032 <= _248;
    end
    assign _3023 = 5'b01001;
    assign _3024 = _36 == _3023;
    assign _3025 = _2944 & _3024;
    always @(posedge _377) begin
        if (_375)
            _3026 <= _1512;
        else
            if (_3025)
                _3026 <= _248;
    end
    assign _3017 = 5'b01000;
    assign _3018 = _36 == _3017;
    assign _3019 = _2944 & _3018;
    always @(posedge _377) begin
        if (_375)
            _3020 <= _1512;
        else
            if (_3019)
                _3020 <= _248;
    end
    assign _3011 = 5'b00111;
    assign _3012 = _36 == _3011;
    assign _3013 = _2944 & _3012;
    always @(posedge _377) begin
        if (_375)
            _3014 <= _1512;
        else
            if (_3013)
                _3014 <= _248;
    end
    assign _3005 = 5'b00110;
    assign _3006 = _36 == _3005;
    assign _3007 = _2944 & _3006;
    always @(posedge _377) begin
        if (_375)
            _3008 <= _1512;
        else
            if (_3007)
                _3008 <= _248;
    end
    assign _2999 = 5'b00101;
    assign _3000 = _36 == _2999;
    assign _3001 = _2944 & _3000;
    always @(posedge _377) begin
        if (_375)
            _3002 <= _1512;
        else
            if (_3001)
                _3002 <= _248;
    end
    assign _2993 = 5'b00100;
    assign _2994 = _36 == _2993;
    assign _2995 = _2944 & _2994;
    always @(posedge _377) begin
        if (_375)
            _2996 <= _1512;
        else
            if (_2995)
                _2996 <= _248;
    end
    assign _2987 = 5'b00011;
    assign _2988 = _36 == _2987;
    assign _2989 = _2944 & _2988;
    always @(posedge _377) begin
        if (_375)
            _2990 <= _1512;
        else
            if (_2989)
                _2990 <= _248;
    end
    assign _2981 = 5'b00010;
    assign _2982 = _36 == _2981;
    assign _2983 = _2944 & _2982;
    always @(posedge _377) begin
        if (_375)
            _2984 <= _1512;
        else
            if (_2983)
                _2984 <= _248;
    end
    assign _2975 = 5'b00001;
    assign _2976 = _36 == _2975;
    assign _2977 = _2944 & _2976;
    always @(posedge _377) begin
        if (_375)
            _2978 <= _1512;
        else
            if (_2977)
                _2978 <= _248;
    end
    assign _2969 = 5'b00000;
    assign _2951 = f_rx_rc[4:0];
    assign _2952 = _2950 + _2951;
    assign _2946 = _36 + _2975;
    assign _2947 = _2944 ? _2946 : _36;
    assign _2953 = _245 ? _2952 : _2947;
    always @(posedge _377) begin
        if (_375)
            _2956 <= _2969;
        else
            _2956 <= _2953;
    end
    assign _36 = _2956;
    assign _2970 = _36 == _2969;
    assign _2971 = _2944 & _2970;
    always @(posedge _377) begin
        if (_375)
            _2972 <= _1512;
        else
            if (_2971)
                _2972 <= _248;
    end
    assign _2965 = _2950 + _2975;
    assign _2966 = _2963 ? _2965 : _2950;
    assign _37 = _2966;
    always @(posedge _377) begin
        if (_375)
            _2950 <= _2969;
        else
            _2950 <= _37;
    end
    always @* begin
        case (_2950)
        0:
            _3159 <= _2972;
        1:
            _3159 <= _2978;
        2:
            _3159 <= _2984;
        3:
            _3159 <= _2990;
        4:
            _3159 <= _2996;
        5:
            _3159 <= _3002;
        6:
            _3159 <= _3008;
        7:
            _3159 <= _3014;
        8:
            _3159 <= _3020;
        9:
            _3159 <= _3026;
        10:
            _3159 <= _3032;
        11:
            _3159 <= _3038;
        12:
            _3159 <= _3044;
        13:
            _3159 <= _3050;
        14:
            _3159 <= _3056;
        15:
            _3159 <= _3062;
        16:
            _3159 <= _3068;
        17:
            _3159 <= _3074;
        18:
            _3159 <= _3080;
        19:
            _3159 <= _3086;
        20:
            _3159 <= _3092;
        21:
            _3159 <= _3098;
        22:
            _3159 <= _3104;
        23:
            _3159 <= _3110;
        24:
            _3159 <= _3116;
        25:
            _3159 <= _3122;
        26:
            _3159 <= _3128;
        27:
            _3159 <= _3134;
        28:
            _3159 <= _3140;
        29:
            _3159 <= _3146;
        30:
            _3159 <= _3152;
        default:
            _3159 <= _3158;
        endcase
    end
    assign _38 = _3159;
    assign _7820 = _112 ? _1512 : _38;
    assign _7814 = _59[47:40];
    assign _7813 = _59[39:32];
    assign _7812 = _59[31:24];
    assign _7811 = _59[23:16];
    assign _7810 = _59[15:8];
    assign _3698 = 3'b111;
    assign _3699 = _3166 == _3698;
    assign _3700 = _3163 & _3699;
    assign _3697 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _377) begin
        if (_375)
            _3701 <= _3697;
        else
            if (_3700)
                _3701 <= _57;
    end
    assign _3692 = 3'b110;
    assign _3693 = _3166 == _3692;
    assign _3694 = _3163 & _3693;
    always @(posedge _377) begin
        if (_375)
            _3695 <= _3697;
        else
            if (_3694)
                _3695 <= _57;
    end
    assign _3686 = 3'b101;
    assign _3687 = _3166 == _3686;
    assign _3688 = _3163 & _3687;
    always @(posedge _377) begin
        if (_375)
            _3689 <= _3697;
        else
            if (_3688)
                _3689 <= _57;
    end
    assign _3680 = 3'b100;
    assign _3681 = _3166 == _3680;
    assign _3682 = _3163 & _3681;
    always @(posedge _377) begin
        if (_375)
            _3683 <= _3697;
        else
            if (_3682)
                _3683 <= _57;
    end
    assign _3674 = 3'b011;
    assign _3675 = _3166 == _3674;
    assign _3676 = _3163 & _3675;
    always @(posedge _377) begin
        if (_375)
            _3677 <= _3697;
        else
            if (_3676)
                _3677 <= _57;
    end
    assign _3668 = 3'b010;
    assign _3669 = _3166 == _3668;
    assign _3670 = _3163 & _3669;
    always @(posedge _377) begin
        if (_375)
            _3671 <= _3697;
        else
            if (_3670)
                _3671 <= _57;
    end
    assign _3662 = 3'b001;
    assign _3663 = _3166 == _3662;
    assign _3664 = _3163 & _3663;
    always @(posedge _377) begin
        if (_375)
            _3665 <= _3697;
        else
            if (_3664)
                _3665 <= _57;
    end
    assign _3168 = _3166 + _3662;
    assign _3169 = _3163 ? _3168 : _3166;
    assign _39 = _3169;
    always @(posedge _377) begin
        if (_375)
            _3166 <= _1299;
        else
            _3166 <= _39;
    end
    assign _3657 = _3166 == _1299;
    assign _3658 = _3163 & _3657;
    assign _2866 = { _2858,
                     f_unexp_now };
    assign _2868 = f_amb_now ? _2814 : _2866;
    assign _3637 = _3528 - _3633;
    assign _3177 = 29'b11111111111111111111111111111;
    assign _3176 = 29'b00000000000000000000000000000;
    assign _3179 = 29'b00000000000000000000000000001;
    assign _3180 = ts_hi_m1 + _3179;
    assign _3173 = ts_reg[2:0];
    assign _3175 = _3173 == _3698;
    assign _3181 = _3175 ? _3180 : ts_hi_m1;
    assign _40 = _3181;
    always @(posedge _377) begin
        if (_375)
            ts_hi_m1 <= _3177;
        else
            ts_hi_m1 <= _40;
    end
    assign _3635 = ts_reg[31:3];
    assign _3199 = _3186 + _3662;
    assign _3195 = _3186 == _3698;
    assign _3196 = ~ _3195;
    assign _3193 = _903[0:0];
    assign _3197 = _3193 & _3196;
    assign _3200 = _3197 ? _3199 : _3186;
    assign _3190 = _903[0:0];
    assign _3191 = ~ _3190;
    assign _3188 = f_changed[0:0];
    assign _3187 = f_chg_now[0:0];
    assign _3189 = _3187 & _3188;
    assign _3192 = _3189 & _3191;
    assign _3202 = _3192 ? _3662 : _3200;
    assign _3183 = _384 == _1503;
    assign _3203 = _3183 ? _3202 : _3186;
    assign _41 = _3203;
    always @(posedge _377) begin
        if (_375)
            _3186 <= _1299;
        else
            _3186 <= _41;
    end
    assign _3626 = _903[0:0];
    assign _3628 = _3626 ? _3186 : _1299;
    assign _3220 = _3207 + _3662;
    assign _3216 = _3207 == _3698;
    assign _3217 = ~ _3216;
    assign _3214 = _903[1:1];
    assign _3218 = _3214 & _3217;
    assign _3221 = _3218 ? _3220 : _3207;
    assign _3211 = _903[1:1];
    assign _3212 = ~ _3211;
    assign _3209 = f_changed[1:1];
    assign _3208 = f_chg_now[1:1];
    assign _3210 = _3208 & _3209;
    assign _3213 = _3210 & _3212;
    assign _3223 = _3213 ? _3662 : _3221;
    assign _3204 = _384 == _1503;
    assign _3224 = _3204 ? _3223 : _3207;
    assign _42 = _3224;
    always @(posedge _377) begin
        if (_375)
            _3207 <= _1299;
        else
            _3207 <= _42;
    end
    assign _3623 = _903[1:1];
    assign _3625 = _3623 ? _3207 : _1299;
    assign _3629 = _3585 ? _3628 : _3625;
    assign _3241 = _3228 + _3662;
    assign _3237 = _3228 == _3698;
    assign _3238 = ~ _3237;
    assign _3235 = _903[2:2];
    assign _3239 = _3235 & _3238;
    assign _3242 = _3239 ? _3241 : _3228;
    assign _3232 = _903[2:2];
    assign _3233 = ~ _3232;
    assign _3230 = f_changed[2:2];
    assign _3229 = f_chg_now[2:2];
    assign _3231 = _3229 & _3230;
    assign _3234 = _3231 & _3233;
    assign _3244 = _3234 ? _3662 : _3242;
    assign _3225 = _384 == _1503;
    assign _3245 = _3225 ? _3244 : _3228;
    assign _43 = _3245;
    always @(posedge _377) begin
        if (_375)
            _3228 <= _1299;
        else
            _3228 <= _43;
    end
    assign _3619 = _903[2:2];
    assign _3621 = _3619 ? _3228 : _1299;
    assign _3262 = _3249 + _3662;
    assign _3258 = _3249 == _3698;
    assign _3259 = ~ _3258;
    assign _3256 = _903[3:3];
    assign _3260 = _3256 & _3259;
    assign _3263 = _3260 ? _3262 : _3249;
    assign _3253 = _903[3:3];
    assign _3254 = ~ _3253;
    assign _3251 = f_changed[3:3];
    assign _3250 = f_chg_now[3:3];
    assign _3252 = _3250 & _3251;
    assign _3255 = _3252 & _3254;
    assign _3265 = _3255 ? _3662 : _3263;
    assign _3246 = _384 == _1503;
    assign _3266 = _3246 ? _3265 : _3249;
    assign _44 = _3266;
    always @(posedge _377) begin
        if (_375)
            _3249 <= _1299;
        else
            _3249 <= _44;
    end
    assign _3616 = _903[3:3];
    assign _3618 = _3616 ? _3249 : _1299;
    assign _3622 = _3588 ? _3621 : _3618;
    assign _3630 = _3587 ? _3629 : _3622;
    assign _3283 = _3270 + _3662;
    assign _3279 = _3270 == _3698;
    assign _3280 = ~ _3279;
    assign _3277 = _903[4:4];
    assign _3281 = _3277 & _3280;
    assign _3284 = _3281 ? _3283 : _3270;
    assign _3274 = _903[4:4];
    assign _3275 = ~ _3274;
    assign _3272 = f_changed[4:4];
    assign _3271 = f_chg_now[4:4];
    assign _3273 = _3271 & _3272;
    assign _3276 = _3273 & _3275;
    assign _3286 = _3276 ? _3662 : _3284;
    assign _3267 = _384 == _1503;
    assign _3287 = _3267 ? _3286 : _3270;
    assign _45 = _3287;
    always @(posedge _377) begin
        if (_375)
            _3270 <= _1299;
        else
            _3270 <= _45;
    end
    assign _3611 = _903[4:4];
    assign _3613 = _3611 ? _3270 : _1299;
    assign _3304 = _3291 + _3662;
    assign _3300 = _3291 == _3698;
    assign _3301 = ~ _3300;
    assign _3298 = _903[5:5];
    assign _3302 = _3298 & _3301;
    assign _3305 = _3302 ? _3304 : _3291;
    assign _3295 = _903[5:5];
    assign _3296 = ~ _3295;
    assign _3293 = f_changed[5:5];
    assign _3292 = f_chg_now[5:5];
    assign _3294 = _3292 & _3293;
    assign _3297 = _3294 & _3296;
    assign _3307 = _3297 ? _3662 : _3305;
    assign _3288 = _384 == _1503;
    assign _3308 = _3288 ? _3307 : _3291;
    assign _46 = _3308;
    always @(posedge _377) begin
        if (_375)
            _3291 <= _1299;
        else
            _3291 <= _46;
    end
    assign _3608 = _903[5:5];
    assign _3610 = _3608 ? _3291 : _1299;
    assign _3614 = _3592 ? _3613 : _3610;
    assign _3325 = _3312 + _3662;
    assign _3321 = _3312 == _3698;
    assign _3322 = ~ _3321;
    assign _3319 = _903[6:6];
    assign _3323 = _3319 & _3322;
    assign _3326 = _3323 ? _3325 : _3312;
    assign _3316 = _903[6:6];
    assign _3317 = ~ _3316;
    assign _3314 = f_changed[6:6];
    assign _3313 = f_chg_now[6:6];
    assign _3315 = _3313 & _3314;
    assign _3318 = _3315 & _3317;
    assign _3328 = _3318 ? _3662 : _3326;
    assign _3309 = _384 == _1503;
    assign _3329 = _3309 ? _3328 : _3312;
    assign _47 = _3329;
    always @(posedge _377) begin
        if (_375)
            _3312 <= _1299;
        else
            _3312 <= _47;
    end
    assign _3604 = _903[6:6];
    assign _3606 = _3604 ? _3312 : _1299;
    assign _3346 = _3333 + _3662;
    assign _3342 = _3333 == _3698;
    assign _3343 = ~ _3342;
    assign _3340 = _903[7:7];
    assign _3344 = _3340 & _3343;
    assign _3347 = _3344 ? _3346 : _3333;
    assign _3337 = _903[7:7];
    assign _3338 = ~ _3337;
    assign _3335 = f_changed[7:7];
    assign _3334 = f_chg_now[7:7];
    assign _3336 = _3334 & _3335;
    assign _3339 = _3336 & _3338;
    assign _3349 = _3339 ? _3662 : _3347;
    assign _3330 = _384 == _1503;
    assign _3350 = _3330 ? _3349 : _3333;
    assign _48 = _3350;
    always @(posedge _377) begin
        if (_375)
            _3333 <= _1299;
        else
            _3333 <= _48;
    end
    assign _3601 = _903[7:7];
    assign _3603 = _3601 ? _3333 : _1299;
    assign _3607 = _3595 ? _3606 : _3603;
    assign _3615 = _3594 ? _3614 : _3607;
    assign _3631 = _3591 ? _3630 : _3615;
    assign _3596 = _932[7:7];
    assign _3595 = _932[6:6];
    assign _3597 = _3595 | _3596;
    assign _3593 = _932[5:5];
    assign _3592 = _932[4:4];
    assign _3594 = _3592 | _3593;
    assign _3598 = _3594 | _3597;
    assign _3589 = _932[3:3];
    assign _3588 = _932[2:2];
    assign _3590 = _3588 | _3589;
    assign _3586 = _932[1:1];
    assign _3585 = _932[0:0];
    assign _3587 = _3585 | _3586;
    assign _3591 = _3587 | _3590;
    assign _3599 = _3591 | _3598;
    assign _3632 = _3599 ? _3631 : _1299;
    assign _3369 = _3356 + _3662;
    assign _3365 = _3356 == _3698;
    assign _3366 = ~ _3365;
    assign _3363 = f_changed[0:0];
    assign _3367 = _3363 & _3366;
    assign _3370 = _3367 ? _3369 : _3356;
    assign _3360 = f_changed[0:0];
    assign _3361 = ~ _3360;
    assign _3359 = f_chg_now[0:0];
    assign _3362 = _3359 & _3361;
    assign _3372 = _3362 ? _3662 : _3370;
    assign _3353 = _384 == _1504;
    assign _3358 = _3353 ? _1299 : _3356;
    assign _3351 = _384 == _1503;
    assign _3373 = _3351 ? _3372 : _3358;
    assign _49 = _3373;
    always @(posedge _377) begin
        if (_375)
            _3356 <= _1299;
        else
            _3356 <= _49;
    end
    assign _3574 = f_watch[0:0];
    assign _3573 = f_changed[0:0];
    assign _3575 = _3573 & _3574;
    assign _3577 = _3575 ? _3356 : _1299;
    assign _3391 = _3378 + _3662;
    assign _3387 = _3378 == _3698;
    assign _3388 = ~ _3387;
    assign _3385 = f_changed[1:1];
    assign _3389 = _3385 & _3388;
    assign _3392 = _3389 ? _3391 : _3378;
    assign _3382 = f_changed[1:1];
    assign _3383 = ~ _3382;
    assign _3381 = f_chg_now[1:1];
    assign _3384 = _3381 & _3383;
    assign _3394 = _3384 ? _3662 : _3392;
    assign _3375 = _384 == _1504;
    assign _3380 = _3375 ? _1299 : _3378;
    assign _3374 = _384 == _1503;
    assign _3395 = _3374 ? _3394 : _3380;
    assign _50 = _3395;
    always @(posedge _377) begin
        if (_375)
            _3378 <= _1299;
        else
            _3378 <= _50;
    end
    assign _3569 = f_watch[1:1];
    assign _3568 = f_changed[1:1];
    assign _3570 = _3568 & _3569;
    assign _3572 = _3570 ? _3378 : _1299;
    assign _3578 = _3572 < _3577;
    assign _3579 = _3578 ? _3577 : _3572;
    assign _3413 = _3400 + _3662;
    assign _3409 = _3400 == _3698;
    assign _3410 = ~ _3409;
    assign _3407 = f_changed[2:2];
    assign _3411 = _3407 & _3410;
    assign _3414 = _3411 ? _3413 : _3400;
    assign _3404 = f_changed[2:2];
    assign _3405 = ~ _3404;
    assign _3403 = f_chg_now[2:2];
    assign _3406 = _3403 & _3405;
    assign _3416 = _3406 ? _3662 : _3414;
    assign _3397 = _384 == _1504;
    assign _3402 = _3397 ? _1299 : _3400;
    assign _3396 = _384 == _1503;
    assign _3417 = _3396 ? _3416 : _3402;
    assign _51 = _3417;
    always @(posedge _377) begin
        if (_375)
            _3400 <= _1299;
        else
            _3400 <= _51;
    end
    assign _3562 = f_watch[2:2];
    assign _3561 = f_changed[2:2];
    assign _3563 = _3561 & _3562;
    assign _3565 = _3563 ? _3400 : _1299;
    assign _3435 = _3422 + _3662;
    assign _3431 = _3422 == _3698;
    assign _3432 = ~ _3431;
    assign _3429 = f_changed[3:3];
    assign _3433 = _3429 & _3432;
    assign _3436 = _3433 ? _3435 : _3422;
    assign _3426 = f_changed[3:3];
    assign _3427 = ~ _3426;
    assign _3425 = f_chg_now[3:3];
    assign _3428 = _3425 & _3427;
    assign _3438 = _3428 ? _3662 : _3436;
    assign _3419 = _384 == _1504;
    assign _3424 = _3419 ? _1299 : _3422;
    assign _3418 = _384 == _1503;
    assign _3439 = _3418 ? _3438 : _3424;
    assign _52 = _3439;
    always @(posedge _377) begin
        if (_375)
            _3422 <= _1299;
        else
            _3422 <= _52;
    end
    assign _3557 = f_watch[3:3];
    assign _3556 = f_changed[3:3];
    assign _3558 = _3556 & _3557;
    assign _3560 = _3558 ? _3422 : _1299;
    assign _3566 = _3560 < _3565;
    assign _3567 = _3566 ? _3565 : _3560;
    assign _3580 = _3567 < _3579;
    assign _3581 = _3580 ? _3579 : _3567;
    assign _3457 = _3444 + _3662;
    assign _3453 = _3444 == _3698;
    assign _3454 = ~ _3453;
    assign _3451 = f_changed[4:4];
    assign _3455 = _3451 & _3454;
    assign _3458 = _3455 ? _3457 : _3444;
    assign _3448 = f_changed[4:4];
    assign _3449 = ~ _3448;
    assign _3447 = f_chg_now[4:4];
    assign _3450 = _3447 & _3449;
    assign _3460 = _3450 ? _3662 : _3458;
    assign _3441 = _384 == _1504;
    assign _3446 = _3441 ? _1299 : _3444;
    assign _3440 = _384 == _1503;
    assign _3461 = _3440 ? _3460 : _3446;
    assign _53 = _3461;
    always @(posedge _377) begin
        if (_375)
            _3444 <= _1299;
        else
            _3444 <= _53;
    end
    assign _3548 = f_watch[4:4];
    assign _3547 = f_changed[4:4];
    assign _3549 = _3547 & _3548;
    assign _3551 = _3549 ? _3444 : _1299;
    assign _3479 = _3466 + _3662;
    assign _3475 = _3466 == _3698;
    assign _3476 = ~ _3475;
    assign _3473 = f_changed[5:5];
    assign _3477 = _3473 & _3476;
    assign _3480 = _3477 ? _3479 : _3466;
    assign _3470 = f_changed[5:5];
    assign _3471 = ~ _3470;
    assign _3469 = f_chg_now[5:5];
    assign _3472 = _3469 & _3471;
    assign _3482 = _3472 ? _3662 : _3480;
    assign _3463 = _384 == _1504;
    assign _3468 = _3463 ? _1299 : _3466;
    assign _3462 = _384 == _1503;
    assign _3483 = _3462 ? _3482 : _3468;
    assign _54 = _3483;
    always @(posedge _377) begin
        if (_375)
            _3466 <= _1299;
        else
            _3466 <= _54;
    end
    assign _3543 = f_watch[5:5];
    assign _3542 = f_changed[5:5];
    assign _3544 = _3542 & _3543;
    assign _3546 = _3544 ? _3466 : _1299;
    assign _3552 = _3546 < _3551;
    assign _3553 = _3552 ? _3551 : _3546;
    assign _3501 = _3488 + _3662;
    assign _3497 = _3488 == _3698;
    assign _3498 = ~ _3497;
    assign _3495 = f_changed[6:6];
    assign _3499 = _3495 & _3498;
    assign _3502 = _3499 ? _3501 : _3488;
    assign _3492 = f_changed[6:6];
    assign _3493 = ~ _3492;
    assign _3491 = f_chg_now[6:6];
    assign _3494 = _3491 & _3493;
    assign _3504 = _3494 ? _3662 : _3502;
    assign _3485 = _384 == _1504;
    assign _3490 = _3485 ? _1299 : _3488;
    assign _3484 = _384 == _1503;
    assign _3505 = _3484 ? _3504 : _3490;
    assign _55 = _3505;
    always @(posedge _377) begin
        if (_375)
            _3488 <= _1299;
        else
            _3488 <= _55;
    end
    assign _3536 = f_watch[6:6];
    assign _3535 = f_changed[6:6];
    assign _3537 = _3535 & _3536;
    assign _3539 = _3537 ? _3488 : _1299;
    assign _3523 = _3510 + _3662;
    assign _3519 = _3510 == _3698;
    assign _3520 = ~ _3519;
    assign _3517 = f_changed[7:7];
    assign _3521 = _3517 & _3520;
    assign _3524 = _3521 ? _3523 : _3510;
    assign _3514 = f_changed[7:7];
    assign _3515 = ~ _3514;
    assign _3513 = f_chg_now[7:7];
    assign _3516 = _3513 & _3515;
    assign _3526 = _3516 ? _3662 : _3524;
    assign _3507 = _384 == _1504;
    assign _3512 = _3507 ? _1299 : _3510;
    assign _3506 = _384 == _1503;
    assign _3527 = _3506 ? _3526 : _3512;
    assign _56 = _3527;
    always @(posedge _377) begin
        if (_375)
            _3510 <= _1299;
        else
            _3510 <= _56;
    end
    assign _3531 = f_watch[7:7];
    assign _3530 = f_changed[7:7];
    assign _3532 = _3530 & _3531;
    assign _3534 = _3532 ? _3510 : _1299;
    assign _3540 = _3534 < _3539;
    assign _3541 = _3540 ? _3539 : _3534;
    assign _3554 = _3541 < _3553;
    assign _3555 = _3554 ? _3553 : _3541;
    assign _3582 = _3555 < _3581;
    assign _3583 = _3582 ? _3581 : _3555;
    assign _3584 = f_unexp_now ? _3583 : _1299;
    assign _3633 = f_amb_now ? _3632 : _3584;
    assign _3528 = ts_reg[2:0];
    assign _3634 = _3528 < _3633;
    assign _3636 = _3634 ? ts_hi_m1 : _3635;
    assign _3638 = { _3636,
                     _3637 };
    assign _3639 = { _3638,
                     _1432,
                     _2868,
                     _407 };
    always @(posedge _377) begin
        if (_375)
            _3642 <= _3697;
        else
            _3642 <= _3639;
    end
    assign _57 = _3642;
    always @(posedge _377) begin
        if (_375)
            _3659 <= _3697;
        else
            if (_3658)
                _3659 <= _57;
    end
    assign _3652 = _3650 + _3662;
    assign _3653 = _3647 ? _3652 : _3650;
    assign _58 = _3653;
    always @(posedge _377) begin
        if (_375)
            _3650 <= _1299;
        else
            _3650 <= _58;
    end
    always @* begin
        case (_3650)
        0:
            _3702 <= _3659;
        1:
            _3702 <= _3665;
        2:
            _3702 <= _3671;
        3:
            _3702 <= _3677;
        4:
            _3702 <= _3683;
        5:
            _3702 <= _3689;
        6:
            _3702 <= _3695;
        default:
            _3702 <= _3701;
        endcase
    end
    assign _59 = _3702;
    assign _7809 = _59[7:0];
    assign _7808 = _1560[2:0];
    always @* begin
        case (_7808)
        0:
            _7815 <= _7809;
        1:
            _7815 <= _7810;
        2:
            _7815 <= _7811;
        3:
            _7815 <= _7812;
        4:
            _7815 <= _7813;
        default:
            _7815 <= _7814;
        endcase
    end
    assign _7817 = _111 ? _1512 : _7815;
    assign _7806 = _62[31:24];
    assign _7805 = _62[23:16];
    assign _7804 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3703 = ~ f_sweeping;
    assign _3704 = _1540 & _3703;
    assign _3706 = _3704 ? _61 : _1479;
    assign _62 = _3706;
    assign _7803 = _62[7:0];
    assign _7802 = _1560[1:0];
    always @* begin
        case (_7802)
        0:
            _7807 <= _7803;
        1:
            _7807 <= _7804;
        2:
            _7807 <= _7805;
        default:
            _7807 <= _7806;
        endcase
    end
    assign _7796 = 6'b000000;
    assign _7797 = { _7796,
                     _1944 };
    assign _7795 = { _1299,
                     _6124 };
    assign _7793 = _63[15:8];
    assign _63 = _3709;
    assign _7792 = _63[7:0];
    assign _64 = _775;
    assign _7790 = _65[23:20];
    assign _7791 = { _2453,
                     _7790 };
    assign _7788 = _65[19:12];
    assign _7786 = _65[11:8];
    assign _7787 = { _2453,
                     _7786 };
    assign _3710 = { _1985,
                     _2337 };
    assign _65 = _3710;
    assign _7784 = _65[7:0];
    assign _7783 = _72[39:32];
    assign _7782 = _72[31:24];
    assign _7781 = _72[23:16];
    assign _7780 = _72[15:8];
    assign _3746 = _3740 + _2671;
    assign _3742 = _3740 == _1510;
    assign _3743 = ~ _3742;
    assign _3734 = ~ g_rx_push_0;
    assign _3731 = _2313 == _1299;
    assign _3732 = ~ _3731;
    assign _3728 = _2018 | _815;
    assign _3725 = ~ _2276;
    assign _3726 = _3724 & _3725;
    assign _3727 = _3726 & _2022;
    assign _3729 = _3727 & _3728;
    assign _3733 = _3729 & _3732;
    assign _3735 = _3733 & _3734;
    assign _3721 = _3716 & _3720;
    assign _3736 = _3721 | _3735;
    assign _3737 = _3736 | _104;
    assign _3744 = _3737 & _3743;
    assign _3747 = _3744 ? _3746 : _3740;
    assign _3749 = _3713 ? _1512 : _3747;
    assign _66 = _3749;
    always @(posedge _377) begin
        if (_375)
            _3740 <= _1512;
        else
            _3740 <= _66;
    end
    assign _3788 = _3782 + _2671;
    assign _3784 = _3782 == _1510;
    assign _3785 = ~ _3784;
    assign _3776 = ~ g_rx_push;
    assign _3773 = _1919 == _1299;
    assign _3774 = ~ _3773;
    assign _3770 = _1621 | _829;
    assign _3767 = ~ _1882;
    assign _3768 = _3766 & _3767;
    assign _3769 = _3768 & _1625;
    assign _3771 = _3769 & _3770;
    assign _3775 = _3771 & _3774;
    assign _3777 = _3775 & _3776;
    assign _3720 = _3717 ? _3719 : _789;
    assign _3762 = _3759 & _3720;
    assign _3763 = _3761 | _3762;
    assign _3778 = _3763 | _3777;
    assign _3779 = _3778 | _103;
    assign _3786 = _3779 & _3785;
    assign _3789 = _3786 ? _3788 : _3782;
    assign _3791 = _3713 ? _1512 : _3789;
    assign _67 = _3791;
    always @(posedge _377) begin
        if (_375)
            _3782 <= _1512;
        else
            _3782 <= _67;
    end
    assign _3834 = _3828 + _2671;
    assign _3830 = _3828 == _1510;
    assign _3831 = ~ _3830;
    assign _3824 = _3821 & _789;
    assign _3825 = _3823 | _3824;
    assign _3832 = _3825 & _3831;
    assign _3835 = _3832 ? _3834 : _3828;
    assign _3837 = _3713 ? _1512 : _3835;
    assign _68 = _3837;
    always @(posedge _377) begin
        if (_375)
            _3828 <= _1512;
        else
            _3828 <= _68;
    end
    assign _3847 = _3841 + _2671;
    assign _3843 = _3841 == _1510;
    assign _3844 = ~ _3843;
    assign _3845 = _3838 & _3844;
    assign _3848 = _3845 ? _3847 : _3841;
    assign _3850 = _3713 ? _1512 : _3848;
    assign _69 = _3850;
    always @(posedge _377) begin
        if (_375)
            _3841 <= _1512;
        else
            _3841 <= _69;
    end
    assign _3879 = _3873 + _2671;
    assign _3875 = _3873 == _1510;
    assign _3876 = ~ _3875;
    assign _3877 = _3870 & _3876;
    assign _3880 = _3877 ? _3879 : _3873;
    assign _3864 = _1490[5:5];
    assign _3863 = _3861 == _2453;
    assign _3865 = _3863 ? _3864 : _1291;
    assign _3866 = _3859 ? _3865 : _1291;
    assign _70 = _3866;
    always @(posedge _377) begin
        if (_375)
            _3713 <= _1291;
        else
            _3713 <= _70;
    end
    assign _3882 = _3713 ? _1512 : _3880;
    assign _71 = _3882;
    always @(posedge _377) begin
        if (_375)
            _3873 <= _1512;
        else
            _3873 <= _71;
    end
    assign _3883 = { _3873,
                     _3841,
                     _3828,
                     _3782,
                     _3740 };
    assign _72 = _3883;
    assign _7779 = _72[7:0];
    assign _7778 = _1560[3:0];
    always @* begin
        case (_7778)
        0:
            _7799 <= _7779;
        1:
            _7799 <= _7780;
        2:
            _7799 <= _7781;
        3:
            _7799 <= _7782;
        4:
            _7799 <= _7783;
        5:
            _7799 <= _7784;
        6:
            _7799 <= _7787;
        7:
            _7799 <= _7788;
        8:
            _7799 <= _7791;
        9:
            _7799 <= _64;
        10:
            _7799 <= _7792;
        11:
            _7799 <= _7793;
        12:
            _7799 <= _7795;
        13:
            _7799 <= _7797;
        default:
            _7799 <= _1512;
        endcase
    end
    assign _7775 = { _2969,
                     _835 };
    assign _73 = _1602;
    assign _7773 = { gnd,
                     _73 };
    assign _7772 = { _1299,
                     _2899 };
    assign _7769 = _2887[4:0];
    assign _7767 = _2887[5:5];
    assign _7770 = { _7767,
                     _2814,
                     _7769 };
    assign _7766 = 8'b01000000;
    assign _7765 = 8'b00100000;
    assign _7764 = 8'b00100100;
    assign _7763 = 8'b00000010;
    assign _3939 = 1'b1;
    assign _3901 = f_act_en & _3900;
    assign _3935 = _3901 & _3934;
    assign _3940 = _3935 ? _3939 : _3938;
    assign _3942 = _3886 ? _1291 : _3940;
    assign _74 = _3942;
    always @(posedge _377) begin
        if (_375)
            _3938 <= _1291;
        else
            _3938 <= _74;
    end
    assign _75 = _3938;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7762 = { _77,
                     _76,
                     _75,
                     _2969 };
    assign _3951 = _1560[3:0];
    assign _3953 = _3951 == _2443;
    assign _3954 = _3953 ? _1490 : _2700;
    assign _3955 = _3950 ? _3954 : _2700;
    assign _78 = _3955;
    always @(posedge _377) begin
        if (_375)
            _2700 <= _1512;
        else
            _2700 <= _78;
    end
    assign _3956 = _1560[3:0];
    assign _3958 = _3956 == _2448;
    assign _3959 = _3958 ? _1490 : _2703;
    assign _3960 = _3950 ? _3959 : _2703;
    assign _79 = _3960;
    always @(posedge _377) begin
        if (_375)
            _2703 <= _1512;
        else
            _2703 <= _79;
    end
    assign _3961 = _1560[3:0];
    assign _3963 = _3961 == _2453;
    assign _3964 = _3963 ? _1490 : _2706;
    assign _3965 = _3950 ? _3964 : _2706;
    assign _80 = _3965;
    always @(posedge _377) begin
        if (_375)
            _2706 <= _1512;
        else
            _2706 <= _80;
    end
    assign _7760 = _1560[3:0];
    always @* begin
        case (_7760)
        0:
            _7776 <= _2706;
        1:
            _7776 <= _2703;
        2:
            _7776 <= _2700;
        3:
            _7776 <= _7762;
        4:
            _7776 <= _7763;
        5:
            _7776 <= _7764;
        6:
            _7776 <= _7765;
        7:
            _7776 <= _7766;
        8:
            _7776 <= _7427;
        9:
            _7776 <= _7435;
        10:
            _7776 <= _7443;
        11:
            _7776 <= _7451;
        12:
            _7776 <= _7770;
        13:
            _7776 <= _7772;
        14:
            _7776 <= _7773;
        default:
            _7776 <= _7775;
        endcase
    end
    assign _7758 = _83[15:8];
    assign _4017 = _4015 ? _3662 : _3988;
    assign _3987 = f_lane0_out ? _3680 : _3668;
    assign _3988 = _3981 ? _3987 : _3984;
    assign _4018 = _2216 ? _4017 : _3988;
    assign _4020 = _3967 ? _1299 : _4018;
    assign _4022 = _3724 ? _1299 : _4020;
    assign _81 = _4022;
    always @(posedge _377) begin
        if (_375)
            _3984 <= _1299;
        else
            _3984 <= _81;
    end
    assign _4081 = { _815,
                     _818,
                     _821,
                     _824,
                     gnd,
                     _3984 };
    assign _4074 = _4072 ? _3662 : _4045;
    assign _4044 = f_lane1_out ? _3680 : _3668;
    assign _4045 = _4038 ? _4044 : _4041;
    assign _4075 = _1822 ? _4074 : _4045;
    assign _4077 = _4024 ? _1299 : _4075;
    assign _4079 = _3766 ? _1299 : _4077;
    assign _82 = _4079;
    always @(posedge _377) begin
        if (_375)
            _4041 <= _1299;
        else
            _4041 <= _82;
    end
    assign _4080 = { _829,
                     _832,
                     _842,
                     _849,
                     gnd,
                     _4041 };
    assign _4082 = { _4080,
                     _4081 };
    assign _83 = _4082;
    assign _7757 = _83[7:0];
    assign _7756 = _4088[23:16];
    assign _7755 = _4088[15:8];
    assign _4087 = 24'b000000000000000000000000;
    assign _4099 = _86[31:8];
    assign _4095 = _1560[3:0];
    assign _4097 = _4095 == _2413;
    assign _4093 = _1474 == _1299;
    assign _4091 = _1466 & _1471;
    assign _4094 = _4091 & _4093;
    assign _4098 = _4094 & _4097;
    assign _4100 = _4098 ? _4099 : _4088;
    assign _4101 = _4090 ? _4100 : _4088;
    assign _4102 = _4085 ? _4101 : _4088;
    assign _84 = _4102;
    always @(posedge _377) begin
        if (_375)
            _4088 <= _4087;
        else
            _4088 <= _84;
    end
    assign _7754 = _4088[7:0];
    assign _4103 = 32'b00000000000000000000000000000001;
    assign _4104 = ts_reg + _4103;
    assign _85 = _4104;
    always @(posedge _377) begin
        if (_375)
            ts_reg <= _1479;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7753 = _86[7:0];
    assign _87 = _1432;
    assign _7752 = { _2814,
                     _87 };
    assign _4177 = _4173 ? _4165 : _4176;
    assign _4179 = _3886 ? _1299 : _4177;
    assign _88 = _4179;
    always @(posedge _377) begin
        if (_375)
            _4176 <= _1299;
        else
            _4176 <= _88;
    end
    assign _89 = _4176;
    assign _4172 = ~ _4171;
    assign _4162 = _4110 ? _3662 : _3668;
    assign _4159 = _4134 ? _3674 : _3680;
    assign _4163 = _4126 ? _4162 : _4159;
    assign _4155 = _4143 ? _3686 : _3692;
    assign _4156 = _4148 ? _4155 : _3698;
    assign _4164 = _4139 ? _4163 : _4156;
    assign _4147 = _4146 & _3717;
    assign _4140 = _1968 | _1538;
    assign _4141 = _4140 | _4118;
    assign _4142 = _4141 | _1592;
    assign _4143 = f_sweeping & _4142;
    assign _4148 = _4143 | _4147;
    assign _4149 = _4148 | _1608;
    assign _4135 = f_image_valid & _2591;
    assign _4136 = ~ _4135;
    assign _4137 = _2576 & _4136;
    assign _4132 = _4129[1:1];
    assign _4133 = _4132 & _2496;
    assign _4187 = _1560[5:5];
    assign _4189 = _4187 == _1291;
    assign _4191 = _4189 ? _1503 : _2814;
    assign _4184 = _1560[5:5];
    assign _4186 = _4184 == _3939;
    assign _4193 = _4186 ? _1504 : _4191;
    assign _4194 = _4182 ? _4193 : _2814;
    assign _90 = _4194;
    always @(posedge _377) begin
        if (_375)
            _4129 <= _2814;
        else
            _4129 <= _90;
    end
    assign _4130 = _4129[0:0];
    assign _4131 = _4130 & _2470;
    assign _4134 = _4131 | _4133;
    assign _4138 = _4134 | _4137;
    assign _91 = _1428;
    always @(posedge _377) begin
        if (_375)
            _1496 <= _1291;
        else
            _1496 <= _91;
    end
    assign _4123 = _1428 | _1496;
    assign _4122 = _1538 & _1540;
    assign _4124 = _4122 & _4123;
    assign _4120 = ~ _1540;
    assign _4117 = _1474 == _3668;
    assign _4112 = _1458 == _1299;
    assign _4113 = _4085 & _4112;
    assign _4114 = _4113 & _1466;
    assign _4115 = _4114 & _1471;
    assign _4118 = _4115 & _4117;
    assign _1562 = 2'b11;
    assign _1561 = _1560[1:0];
    assign _1563 = _1561 == _1562;
    assign _4197 = _1563 ? _3939 : _1291;
    assign _1476 = _1474 == _3668;
    assign _1477 = _1473 & _1476;
    assign _4198 = _1477 ? _4197 : _1291;
    assign _92 = _4198;
    always @(posedge _377) begin
        if (_375)
            _1538 <= _1291;
        else
            _1538 <= _92;
    end
    assign _4119 = _1538 | _4118;
    assign _4121 = _4119 & _4120;
    assign _4125 = _4121 | _4124;
    assign _4109 = ~ _1540;
    assign _4108 = _1968 | _4107;
    assign _4110 = _4108 & _4109;
    assign _4126 = _4110 | _4125;
    assign _4139 = _4126 | _4138;
    assign _4150 = _4139 | _4149;
    assign _4165 = _4150 ? _4164 : _1299;
    assign _4167 = _4165 == _1299;
    assign _4168 = ~ _4167;
    assign _4173 = _4168 & _4172;
    assign _4205 = _4173 ? _3939 : _4171;
    assign _4201 = _1490[3:3];
    assign _4200 = _3861 == _2453;
    assign _4202 = _4200 ? _4201 : _1291;
    assign _4203 = _3859 ? _4202 : _1291;
    assign _93 = _4203;
    always @(posedge _377) begin
        if (_375)
            _3886 <= _1291;
        else
            _3886 <= _93;
    end
    assign _4207 = _3886 ? _1291 : _4205;
    assign _94 = _4207;
    always @(posedge _377) begin
        if (_375)
            _4171 <= _1291;
        else
            _4171 <= _94;
    end
    assign _95 = _4171;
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
    assign _3868 = _1433 == _1436;
    assign _3869 = ~ _3868;
    assign _4208 = ~ _1428;
    assign _4209 = _1425 & _4208;
    assign _98 = _4209;
    always @(posedge _377) begin
        if (_375)
            _1428 <= _1291;
        else
            _1428 <= _98;
    end
    assign _1424 = _1423[2:2];
    assign _1425 = _1420 & _1424;
    assign _3867 = _1425 & _1428;
    assign _3870 = _3867 & _3869;
    assign _4211 = _3870 ? _3939 : _2877;
    assign _4213 = _2592 ? _1291 : _4211;
    assign _99 = _4213;
    always @(posedge _377) begin
        if (_375)
            _2877 <= _1291;
        else
            _2877 <= _99;
    end
    assign _100 = _2877;
    assign _3838 = _244 & _3161;
    assign _4218 = _3838 ? _3939 : _4216;
    assign _4220 = _2592 ? _1291 : _4218;
    assign _101 = _4220;
    always @(posedge _377) begin
        if (_375)
            _4216 <= _1291;
        else
            _4216 <= _101;
    end
    assign _102 = _4216;
    assign _4221 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4221;
    assign _103 = f_pkt_drop1;
    assign _4223 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4223;
    assign _104 = f_pkt_drop0;
    assign _4230 = _104 | _103;
    assign _4228 = _287 & _3719;
    assign _3822 = ~ _3821;
    assign _3815 = f_eng_wait & f_eng_push;
    assign _3823 = _3815 & _3822;
    assign _3760 = ~ _3759;
    assign _3756 = _3752 & _3755;
    assign _3761 = _3756 & _3760;
    assign _4225 = _3761 | _3823;
    assign _105 = _4225;
    assign _4226 = f_rx_push & _789;
    assign _4227 = _4226 | _105;
    assign _4229 = _4227 | _4228;
    assign _4231 = _4229 | _4230;
    assign _4233 = _4231 ? _3939 : _2874;
    assign _4235 = _2592 ? _1291 : _4233;
    assign _106 = _4235;
    always @(posedge _377) begin
        if (_375)
            _2874 <= _1291;
        else
            _2874 <= _106;
    end
    assign _107 = _2874;
    assign _7750 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4237 = _3861 == _2433;
    assign _4238 = _4237 ? _1490 : _2697;
    assign _4239 = _3859 ? _4238 : _2697;
    assign _108 = _4239;
    always @(posedge _377) begin
        if (_375)
            _2697 <= _1512;
        else
            _2697 <= _108;
    end
    assign _7749 = { _2814,
                     _2588 };
    assign _7747 = { _2814,
                     _2583 };
    assign _109 = f_in_fetch;
    assign _110 = _3719;
    assign _111 = _2906;
    assign _7744 = ~ _111;
    assign _112 = _2961;
    assign _7743 = ~ _112;
    assign _2838 = _519[60:60];
    assign _2839 = f_in_eval & _2838;
    assign _113 = _2839;
    assign _4249 = _2623[61:61];
    assign _4248 = _519[61:61];
    assign _4250 = _1955 ? _4249 : _4248;
    assign _4251 = f_entry_now & _4250;
    assign _4253 = _4251 ? _3939 : _2912;
    assign _4242 = _1490[2:2];
    assign _4241 = _3861 == _2453;
    assign _4243 = _4241 ? _4242 : _1291;
    assign _4244 = _3859 ? _4243 : _1291;
    assign _114 = _4244;
    always @(posedge _377) begin
        if (_375)
            _4247 <= _1291;
        else
            _4247 <= _114;
    end
    assign _4255 = _4247 ? _1291 : _4253;
    assign _4257 = _2592 ? _1291 : _4255;
    assign _115 = _4257;
    always @(posedge _377) begin
        if (_375)
            _2912 <= _1291;
        else
            _2912 <= _115;
    end
    assign _4274 = _117 + _2448;
    assign _4272 = _117 - _2448;
    assign _4275 = _3163 ? _4274 : _4272;
    assign _3646 = ~ _2906;
    assign _4263 = _1560[2:0];
    assign _4265 = _4263 == _3686;
    assign _4261 = _1474 == _3674;
    assign _4262 = _4259 & _4261;
    assign _4266 = _4262 & _4265;
    assign _4269 = _4266 ? _3939 : _1291;
    assign _116 = _4269;
    always @(posedge _377) begin
        if (_375)
            _3645 <= _1291;
        else
            _3645 <= _116;
    end
    assign _3647 = _3645 & _3646;
    assign _3161 = _117 == _2413;
    assign _3162 = ~ _3161;
    assign _3163 = _244 & _3162;
    assign _4270 = _3163 ^ _3647;
    assign _4276 = _4270 ? _4275 : _117;
    always @(posedge _377) begin
        if (_375)
            _4279 <= _2453;
        else
            _4279 <= _4276;
    end
    assign _117 = _4279;
    assign _2906 = _117 == _2453;
    assign _2907 = ~ _2906;
    assign _4283 = _1490[4:0];
    assign _4280 = _1560[3:0];
    assign _4282 = _4280 == _2388;
    assign _4284 = _4282 ? _4283 : _2899;
    assign _4285 = _3950 ? _4284 : _2899;
    assign _118 = _4285;
    always @(posedge _377) begin
        if (_375)
            _2899 <= _2969;
        else
            _2899 <= _118;
    end
    assign _2900 = { gnd,
                     _2899 };
    assign _2901 = _2900 < _288;
    assign _2902 = ~ _2901;
    assign _2896 = _2887[5:5];
    assign _2903 = _2896 & _2902;
    assign _4290 = _1490[4:0];
    assign _4289 = _1490[7:7];
    assign _4291 = { _4289,
                     _4290 };
    assign _4286 = _1560[3:0];
    assign _4288 = _4286 == _2393;
    assign _4292 = _4288 ? _4291 : _2887;
    assign _4293 = _3950 ? _4292 : _2887;
    assign _119 = _4293;
    always @(posedge _377) begin
        if (_375)
            _2887 <= _7796;
        else
            _2887 <= _119;
    end
    assign _2888 = _2887[4:0];
    assign _2890 = _2888 == _2969;
    assign _2892 = _2890 ? _2975 : _2888;
    assign _2893 = { gnd,
                     _2892 };
    assign _2894 = f_rx_rc < _2893;
    assign _2895 = ~ _2894;
    assign _2904 = _2895 | _2903;
    assign _2908 = _2904 | _2907;
    assign _2909 = _2908 | _2843;
    assign _2913 = _2909 | _2912;
    assign _120 = _2913;
    assign _4298 = f_policy == _1562;
    assign _4300 = _4298 ? _3939 : _2843;
    assign _4296 = f_policy == _2814;
    assign _4302 = _4296 ? _3939 : _4300;
    assign _4303 = f_viol_now ? _4302 : _2843;
    assign _4304 = _1420 ? _2843 : _4303;
    assign _4294 = _384 == _1504;
    assign _4305 = _4294 ? _4304 : _2843;
    assign _4307 = _2592 ? _1291 : _4305;
    assign _121 = _4307;
    always @(posedge _377) begin
        if (_375)
            _2843 <= _1291;
        else
            _2843 <= _121;
    end
    assign _122 = _2843;
    assign _7676 = f_entry_now ? _1504 : _384;
    assign _7672 = _7350 ? _1503 : _384;
    assign _7663 = f_policy == _1562;
    assign _7665 = _7663 ? _2814 : _384;
    assign _7662 = f_policy == _1504;
    assign _7667 = _7662 ? _1503 : _7665;
    assign _7661 = f_policy == _2814;
    assign _7669 = _7661 ? _2814 : _7667;
    assign _7670 = f_viol_now ? _7669 : _384;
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
    assign _7406 = f_beat_r == _3680;
    assign _7407 = _7406 ? _350 : _389;
    assign _7398 = f_beat_r + _3662;
    assign _7400 = _1955 ? _1299 : _7398;
    assign _7394 = _7350 ? _1299 : f_beat_r;
    assign _7389 = f_policy == _1504;
    assign _7391 = _7389 ? _1299 : f_beat_r;
    assign _2861 = f_changed_all & f_watch;
    assign _2863 = _2861 == _1512;
    assign _2864 = ~ _2863;
    assign _2859 = ~ _1420;
    assign _2860 = f_in_eval & _2859;
    assign f_unexp_now = _2860 & _2864;
    assign _4311 = ~ f_amb_now;
    assign _4312 = _2858 & _4311;
    assign _4314 = _4312 ? _3939 : _4310;
    assign _4315 = _1420 ? _4310 : _4314;
    assign _4310 = f_act_en ? _1291 : _2856;
    assign _4308 = _384 == _1504;
    assign _4316 = _4308 ? _4315 : _4310;
    assign _123 = _4316;
    always @(posedge _377) begin
        if (_375)
            _2856 <= _1291;
        else
            _2856 <= _123;
    end
    assign _2857 = ~ _2856;
    assign _7383 = { _1306,
                     _5334 };
    assign _7379 = 16'b0000000000000001;
    assign _7380 = f_clk0 + _7379;
    assign _7376 = f_clk0 == _1288;
    assign _7377 = ~ _7376;
    assign _7378 = f_tick & _7377;
    assign _7381 = _7378 ? _7380 : f_clk0;
    assign _7373 = f_a_rst[0:0];
    assign _2604 = f_pf_got == _3674;
    assign _2605 = _2604 & f_pf_infl;
    assign _2602 = f_pf_got[2:2];
    assign _2606 = _2602 | _2605;
    assign _1954 = f_pf_loc == _1432;
    assign _4365 = _4364 ? _4360 : f_pf_loc;
    assign _124 = _4365;
    always @(posedge _377) begin
        if (_375)
            f_pf_loc <= _7796;
        else
            f_pf_loc <= _124;
    end
    assign _4357 = _4339 ? _4318 : _4322;
    assign _4356 = _4342 ? _4327 : _4332;
    assign _4358 = _4353 ? _4357 : _4356;
    assign _4354 = _4342 | _4344;
    assign _4353 = _4339 | _4340;
    assign _4355 = _4353 | _4354;
    assign _4359 = _4355 ? _4358 : _4332;
    assign _4350 = _4321 ? _4318 : _4322;
    assign _4349 = _4330 ? _4327 : _4332;
    assign _4351 = _4346 ? _4350 : _4349;
    assign _4347 = _4330 | _4335;
    assign _4346 = _4321 | _4325;
    assign _4348 = _4346 | _4347;
    assign _4352 = _4348 ? _4351 : _4332;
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
    assign _4344 = _4335 & _1376;
    assign _4342 = _4330 & _1182;
    assign _4340 = _4325 & _1039;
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
    assign _4339 = _4321 & _851;
    assign _4341 = _4339 | _4340;
    assign _4343 = _4341 | _4342;
    assign _4345 = _4343 | _4344;
    assign _4360 = _4345 ? _4359 : _4352;
    assign _4361 = _4360 == f_pf_loc;
    assign _4362 = ~ _4361;
    assign _4338 = ~ f_pf_on;
    assign _4363 = _4338 | _4362;
    assign _4333 = _4332 == _1432;
    assign _4334 = ~ _4333;
    assign _4335 = f_valid3 & _4334;
    assign _4328 = _4327 == _1432;
    assign _4329 = ~ _4328;
    assign _4330 = f_valid2 & _4329;
    assign _4323 = _4322 == _1432;
    assign _4324 = ~ _4323;
    assign _4325 = f_valid1 & _4324;
    assign _4332 = _926[110:105];
    assign _4327 = _920[110:105];
    assign _4322 = _914[110:105];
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
    assign _4370 = f_changed & f_chg_now;
    assign _4371 = _903 | _4370;
    assign _4367 = _384 == _1504;
    assign _4369 = _4367 ? _1512 : _903;
    assign _4366 = _384 == _1503;
    assign _4372 = _4366 ? _4371 : _4369;
    assign _4374 = _2592 ? _1512 : _4372;
    assign _125 = _4374;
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
    assign _4379 = _884[10:10];
    assign _4378 = _884[12:12];
    assign _4380 = _4378 ^ _4379;
    assign _4377 = _884[13:13];
    assign _4381 = _4377 ^ _4380;
    assign _4376 = _884[15:15];
    assign _4382 = _4376 ^ _4381;
    assign _4375 = _884[14:0];
    assign _4383 = { _4375,
                     _4382 };
    assign _126 = _4383;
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
    assign _4384 = _1423[1:0];
    assign _4385 = _2592 ? _4384 : _855;
    assign _127 = _4385;
    always @(posedge _377) begin
        if (_375)
            _855 <= _2814;
        else
            _855 <= _127;
    end
    assign _857 = _855 == _1504;
    assign _1041 = ~ _857;
    assign _1078 = _1041 | _1077;
    assign _4389 = _4072 ? _3939 : _4387;
    assign _4387 = _4038 ? _3939 : _849;
    assign _4390 = _1822 ? _4389 : _4387;
    assign _4392 = _4024 ? _1291 : _4390;
    assign _4394 = _3766 ? _1291 : _4392;
    assign _128 = _4394;
    always @(posedge _377) begin
        if (_375)
            _849 <= _1291;
        else
            _849 <= _128;
    end
    assign _4898 = _4413[7:0];
    assign _4899 = _4898 == _4697;
    assign _4864 = _4413[7:0];
    assign _4865 = _4864 + _4697;
    assign _4866 = { _1512,
                     _4865 };
    assign _4860 = 16'b1010000000000001;
    assign _4858 = _4852[15:1];
    assign _4859 = { _1291,
                     _4858 };
    assign _4861 = _4859 ^ _4860;
    assign _4855 = _4852[15:1];
    assign _4856 = { _1291,
                     _4855 };
    assign _4848 = _4842[15:1];
    assign _4849 = { _1291,
                     _4848 };
    assign _4851 = _4849 ^ _4860;
    assign _4845 = _4842[15:1];
    assign _4846 = { _1291,
                     _4845 };
    assign _4838 = _4832[15:1];
    assign _4839 = { _1291,
                     _4838 };
    assign _4841 = _4839 ^ _4860;
    assign _4835 = _4832[15:1];
    assign _4836 = { _1291,
                     _4835 };
    assign _4828 = _4822[15:1];
    assign _4829 = { _1291,
                     _4828 };
    assign _4831 = _4829 ^ _4860;
    assign _4825 = _4822[15:1];
    assign _4826 = { _1291,
                     _4825 };
    assign _4818 = _4812[15:1];
    assign _4819 = { _1291,
                     _4818 };
    assign _4821 = _4819 ^ _4860;
    assign _4815 = _4812[15:1];
    assign _4816 = { _1291,
                     _4815 };
    assign _4808 = _4802[15:1];
    assign _4809 = { _1291,
                     _4808 };
    assign _4811 = _4809 ^ _4860;
    assign _4805 = _4802[15:1];
    assign _4806 = { _1291,
                     _4805 };
    assign _4798 = _4792[15:1];
    assign _4799 = { _1291,
                     _4798 };
    assign _4801 = _4799 ^ _4860;
    assign _4795 = _4792[15:1];
    assign _4796 = { _1291,
                     _4795 };
    assign _4788 = _4782[15:1];
    assign _4789 = { _1291,
                     _4788 };
    assign _4791 = _4789 ^ _4860;
    assign _4785 = _4782[15:1];
    assign _4786 = { _1291,
                     _4785 };
    assign _4781 = { _1512,
                     _4697 };
    assign _4782 = _4413 ^ _4781;
    assign _4783 = _4782[0:0];
    assign _4792 = _4783 ? _4791 : _4786;
    assign _4793 = _4792[0:0];
    assign _4802 = _4793 ? _4801 : _4796;
    assign _4803 = _4802[0:0];
    assign _4812 = _4803 ? _4811 : _4806;
    assign _4813 = _4812[0:0];
    assign _4822 = _4813 ? _4821 : _4816;
    assign _4823 = _4822[0:0];
    assign _4832 = _4823 ? _4831 : _4826;
    assign _4833 = _4832[0:0];
    assign _4842 = _4833 ? _4841 : _4836;
    assign _4843 = _4842[0:0];
    assign _4852 = _4843 ? _4851 : _4846;
    assign _4853 = _4852[0:0];
    assign _4862 = _4853 ? _4861 : _4856;
    assign _4776 = 8'b00000111;
    assign _4773 = _4768[6:0];
    assign _4775 = { _4773,
                     _1291 };
    assign _4777 = _4775 ^ _4776;
    assign _4770 = _4768[6:0];
    assign _4772 = { _4770,
                     _1291 };
    assign _4763 = _4758[6:0];
    assign _4765 = { _4763,
                     _1291 };
    assign _4767 = _4765 ^ _4776;
    assign _4760 = _4758[6:0];
    assign _4762 = { _4760,
                     _1291 };
    assign _4753 = _4748[6:0];
    assign _4755 = { _4753,
                     _1291 };
    assign _4757 = _4755 ^ _4776;
    assign _4750 = _4748[6:0];
    assign _4752 = { _4750,
                     _1291 };
    assign _4743 = _4738[6:0];
    assign _4745 = { _4743,
                     _1291 };
    assign _4747 = _4745 ^ _4776;
    assign _4740 = _4738[6:0];
    assign _4742 = { _4740,
                     _1291 };
    assign _4733 = _4728[6:0];
    assign _4735 = { _4733,
                     _1291 };
    assign _4737 = _4735 ^ _4776;
    assign _4730 = _4728[6:0];
    assign _4732 = { _4730,
                     _1291 };
    assign _4723 = _4718[6:0];
    assign _4725 = { _4723,
                     _1291 };
    assign _4727 = _4725 ^ _4776;
    assign _4720 = _4718[6:0];
    assign _4722 = { _4720,
                     _1291 };
    assign _4713 = _4708[6:0];
    assign _4715 = { _4713,
                     _1291 };
    assign _4717 = _4715 ^ _4776;
    assign _4710 = _4708[6:0];
    assign _4712 = { _4710,
                     _1291 };
    assign _4703 = _4698[6:0];
    assign _4705 = { _4703,
                     _1291 };
    assign _4707 = _4705 ^ _4776;
    assign _4700 = _4698[6:0];
    assign _4702 = { _4700,
                     _1291 };
    always @(posedge _377) begin
        if (_375)
            _4696 <= _1512;
        else
            _4696 <= _4693;
    end
    assign _4416 = _835[2:2];
    assign _4697 = _4416 ? _4696 : f_eng_d;
    assign _4415 = _4413[7:0];
    assign _4698 = _4415 ^ _4697;
    assign _4699 = _4698[7:7];
    assign _4708 = _4699 ? _4707 : _4702;
    assign _4709 = _4708[7:7];
    assign _4718 = _4709 ? _4717 : _4712;
    assign _4719 = _4718[7:7];
    assign _4728 = _4719 ? _4727 : _4722;
    assign _4729 = _4728[7:7];
    assign _4738 = _4729 ? _4737 : _4732;
    assign _4739 = _4738[7:7];
    assign _4748 = _4739 ? _4747 : _4742;
    assign _4749 = _4748[7:7];
    assign _4758 = _4749 ? _4757 : _4752;
    assign _4759 = _4758[7:7];
    assign _4768 = _4759 ? _4767 : _4762;
    assign _4769 = _4768[7:7];
    assign _4778 = _4769 ? _4777 : _4772;
    assign _4779 = { _1512,
                     _4778 };
    assign _4409 = _4395 == _1504;
    assign _4412 = _4409 ? _1288 : _1403;
    assign _4870 = _4395 == _2814;
    assign _4872 = _4870 ? _1403 : _4412;
    assign _4868 = _4404 ? _4867 : _3709;
    assign _4873 = _4398 ? _4872 : _4868;
    assign _129 = _4873;
    always @(posedge _377) begin
        if (_375)
            _3709 <= _1403;
        else
            _3709 <= _129;
    end
    assign _4889 = _4404 ? _1291 : _4407;
    assign _4885 = f_w_rx_pin[2:2];
    assign _4883 = f_w_rx_op == _2814;
    assign _4884 = _1420 & _4883;
    assign _4886 = _4884 & _4885;
    assign _4881 = _4880 | _245;
    assign _4887 = _4881 | _4886;
    assign _4891 = _4887 ? _3939 : _4889;
    assign _4893 = _4398 ? _1291 : _4891;
    assign _130 = _4893;
    always @(posedge _377) begin
        if (_375)
            _4407 <= _1291;
        else
            _4407 <= _130;
    end
    assign _4413 = _4407 ? _4412 : _3709;
    always @* begin
        case (_4395)
        0:
            _4867 <= _4413;
        1:
            _4867 <= _4779;
        2:
            _4867 <= _4862;
        default:
            _4867 <= _4866;
        endcase
    end
    assign _4897 = _4867 == _1403;
    assign _4895 = _4395 == _1562;
    assign _4900 = _4895 ? _4899 : _4897;
    assign _4400 = f_act_en & _3900;
    always @(posedge _377) begin
        if (_375)
            _4403 <= _1291;
        else
            _4403 <= _4400;
    end
    assign _4399 = _835[2:2];
    assign _4404 = _4399 ? _4403 : f_eng_push;
    assign _4901 = _4404 ? _4900 : _845;
    assign _4395 = _835[1:0];
    assign _4397 = _4395 == _2814;
    assign _4398 = _2592 | _4397;
    assign _4903 = _4398 ? _1291 : _4901;
    assign _131 = _4903;
    always @(posedge _377) begin
        if (_375)
            _845 <= _1291;
        else
            _845 <= _131;
    end
    assign _4918 = _4910 ^ _4917;
    assign _4926 = _4918 & _4925;
    assign _4928 = _4926 == _1403;
    assign _4905 = ~ _4904;
    assign _4929 = _4905 & _4928;
    assign _4931 = _4929 ? _3939 : _842;
    assign _4932 = _1836 ? _4931 : _842;
    assign _4933 = _4072 ? _842 : _4932;
    assign _4934 = _1822 ? _4933 : _842;
    assign _4936 = _4024 ? _1291 : _4934;
    assign _4938 = _3766 ? _1291 : _4936;
    assign _132 = _4938;
    always @(posedge _377) begin
        if (_375)
            _842 <= _1291;
        else
            _842 <= _132;
    end
    assign _4942 = _1490[2:0];
    assign _4939 = _1560[3:0];
    assign _4941 = _4939 == _2377;
    assign _4943 = _4941 ? _4942 : _835;
    assign _4944 = _3950 ? _4943 : _835;
    assign _133 = _4944;
    always @(posedge _377) begin
        if (_375)
            _835 <= _1299;
        else
            _835 <= _133;
    end
    assign _836 = _835[1:0];
    assign _838 = _836 == _2814;
    assign _839 = ~ _838;
    assign _846 = _839 ? _845 : _842;
    assign _4952 = _324[1:1];
    assign _4953 = ~ _4952;
    assign _4948 = _1560[4:0];
    assign _4950 = _4948 == _3077;
    assign _4945 = _1560[5:5];
    assign _4947 = _4945 == _3939;
    assign _4951 = _4947 & _4950;
    assign _4954 = _4951 & _4953;
    assign _4955 = _4954 ? _1490 : _4924;
    assign _4956 = _4182 ? _4955 : _4924;
    assign _134 = _4956;
    always @(posedge _377) begin
        if (_375)
            _4924 <= _1512;
        else
            _4924 <= _134;
    end
    assign _4964 = _324[1:1];
    assign _4965 = ~ _4964;
    assign _4960 = _1560[4:0];
    assign _4962 = _4960 == _3083;
    assign _4957 = _1560[5:5];
    assign _4959 = _4957 == _3939;
    assign _4963 = _4959 & _4962;
    assign _4966 = _4963 & _4965;
    assign _4967 = _4966 ? _1490 : _4921;
    assign _4968 = _4182 ? _4967 : _4921;
    assign _135 = _4968;
    always @(posedge _377) begin
        if (_375)
            _4921 <= _1512;
        else
            _4921 <= _135;
    end
    assign _4925 = { _4921,
                     _4924 };
    assign _4976 = _324[1:1];
    assign _4977 = ~ _4976;
    assign _4972 = _1560[4:0];
    assign _4974 = _4972 == _3065;
    assign _4969 = _1560[5:5];
    assign _4971 = _4969 == _3939;
    assign _4975 = _4971 & _4974;
    assign _4978 = _4975 & _4977;
    assign _4979 = _4978 ? _1490 : _4916;
    assign _4980 = _4182 ? _4979 : _4916;
    assign _136 = _4980;
    always @(posedge _377) begin
        if (_375)
            _4916 <= _1512;
        else
            _4916 <= _136;
    end
    assign _4988 = _324[1:1];
    assign _4989 = ~ _4988;
    assign _4984 = _1560[4:0];
    assign _4986 = _4984 == _3071;
    assign _4981 = _1560[5:5];
    assign _4983 = _4981 == _3939;
    assign _4987 = _4983 & _4986;
    assign _4990 = _4987 & _4989;
    assign _4991 = _4990 ? _1490 : _4913;
    assign _4992 = _4182 ? _4991 : _4913;
    assign _137 = _4992;
    always @(posedge _377) begin
        if (_375)
            _4913 <= _1512;
        else
            _4913 <= _137;
    end
    assign _4917 = { _4913,
                     _4916 };
    assign _5031 = g_crc_0[31:16];
    assign _5032 = _5031 ^ _4917;
    assign _5033 = _5032 & _4925;
    assign _5035 = _5033 == _1403;
    assign _5006 = _4063 == _5005;
    assign _5007 = ~ _5006;
    assign _5009 = _4999 ? _5008 : g_crc_bad;
    assign _5010 = _1836 ? _5009 : g_crc_bad;
    assign _5011 = _4072 ? g_crc_bad : _5010;
    assign _5012 = _1822 ? _5011 : g_crc_bad;
    assign _5014 = _4024 ? _1291 : _5012;
    assign _138 = _5014;
    always @(posedge _377) begin
        if (_375)
            g_crc_bad <= _1291;
        else
            g_crc_bad <= _138;
    end
    assign _5008 = g_crc_bad | _5007;
    assign _5025 = ~ _5008;
    assign _5023 = 6'b000001;
    assign _5024 = g_left_0 == _5023;
    assign _5026 = _5024 ? _5025 : _832;
    assign _5027 = _4999 ? _5026 : _832;
    assign _5028 = _1836 ? _5027 : _832;
    assign _5029 = _4072 ? _832 : _5028;
    assign _5030 = _1822 ? _5029 : _832;
    assign _5018 = ~ _3766;
    assign _5016 = ~ _4024;
    assign _5015 = g_rx_push & _4904;
    assign _5017 = _5015 & _5016;
    assign _5019 = _5017 & _5018;
    assign _139 = _5019;
    always @(posedge _377) begin
        if (_375)
            g_resid_chk <= _1291;
        else
            g_resid_chk <= _139;
    end
    assign _5036 = g_resid_chk ? _5035 : _5030;
    assign _5038 = _4024 ? _1291 : _5036;
    assign _5040 = _3766 ? _1291 : _5038;
    assign _140 = _5040;
    always @(posedge _377) begin
        if (_375)
            _832 <= _1291;
        else
            _832 <= _140;
    end
    assign _5044 = _4015 ? _3939 : _5042;
    assign _5042 = _3981 ? _3939 : _824;
    assign _5045 = _2216 ? _5044 : _5042;
    assign _5047 = _3967 ? _1291 : _5045;
    assign _5049 = _3724 ? _1291 : _5047;
    assign _141 = _5049;
    always @(posedge _377) begin
        if (_375)
            _824 <= _1291;
        else
            _824 <= _141;
    end
    assign _5064 = _5056 ^ _5063;
    assign _5072 = _5064 & _5071;
    assign _5074 = _5072 == _1403;
    assign _5051 = ~ _5050;
    assign _5075 = _5051 & _5074;
    assign _5077 = _5075 ? _3939 : _821;
    assign _5078 = _2230 ? _5077 : _821;
    assign _5079 = _4015 ? _821 : _5078;
    assign _5080 = _2216 ? _5079 : _821;
    assign _5082 = _3967 ? _1291 : _5080;
    assign _5084 = _3724 ? _1291 : _5082;
    assign _142 = _5084;
    always @(posedge _377) begin
        if (_375)
            _821 <= _1291;
        else
            _821 <= _142;
    end
    assign _5092 = _324[0:0];
    assign _5093 = ~ _5092;
    assign _5088 = _1560[4:0];
    assign _5090 = _5088 == _3077;
    assign _5085 = _1560[5:5];
    assign _5087 = _5085 == _1291;
    assign _5091 = _5087 & _5090;
    assign _5094 = _5091 & _5093;
    assign _5095 = _5094 ? _1490 : _5070;
    assign _5096 = _4182 ? _5095 : _5070;
    assign _143 = _5096;
    always @(posedge _377) begin
        if (_375)
            _5070 <= _1512;
        else
            _5070 <= _143;
    end
    assign _5104 = _324[0:0];
    assign _5105 = ~ _5104;
    assign _5100 = _1560[4:0];
    assign _5102 = _5100 == _3083;
    assign _5097 = _1560[5:5];
    assign _5099 = _5097 == _1291;
    assign _5103 = _5099 & _5102;
    assign _5106 = _5103 & _5105;
    assign _5107 = _5106 ? _1490 : _5067;
    assign _5108 = _4182 ? _5107 : _5067;
    assign _144 = _5108;
    always @(posedge _377) begin
        if (_375)
            _5067 <= _1512;
        else
            _5067 <= _144;
    end
    assign _5071 = { _5067,
                     _5070 };
    assign _5116 = _324[0:0];
    assign _5117 = ~ _5116;
    assign _5112 = _1560[4:0];
    assign _5114 = _5112 == _3065;
    assign _5109 = _1560[5:5];
    assign _5111 = _5109 == _1291;
    assign _5115 = _5111 & _5114;
    assign _5118 = _5115 & _5117;
    assign _5119 = _5118 ? _1490 : _5062;
    assign _5120 = _4182 ? _5119 : _5062;
    assign _145 = _5120;
    always @(posedge _377) begin
        if (_375)
            _5062 <= _1512;
        else
            _5062 <= _145;
    end
    assign _5128 = _324[0:0];
    assign _5129 = ~ _5128;
    assign _5124 = _1560[4:0];
    assign _5126 = _5124 == _3071;
    assign _5121 = _1560[5:5];
    assign _5123 = _5121 == _1291;
    assign _5127 = _5123 & _5126;
    assign _5130 = _5127 & _5129;
    assign _5131 = _5130 ? _1490 : _5059;
    assign _5132 = _4182 ? _5131 : _5059;
    assign _146 = _5132;
    always @(posedge _377) begin
        if (_375)
            _5059 <= _1512;
        else
            _5059 <= _146;
    end
    assign _5063 = { _5059,
                     _5062 };
    assign _5171 = g_crc[31:16];
    assign _5172 = _5171 ^ _5063;
    assign _5173 = _5172 & _5071;
    assign _5175 = _5173 == _1403;
    assign _5146 = _4006 == _5145;
    assign _5147 = ~ _5146;
    assign _5149 = _5139 ? _5148 : g_crc_bad_0;
    assign _5150 = _2230 ? _5149 : g_crc_bad_0;
    assign _5151 = _4015 ? g_crc_bad_0 : _5150;
    assign _5152 = _2216 ? _5151 : g_crc_bad_0;
    assign _5154 = _3967 ? _1291 : _5152;
    assign _147 = _5154;
    always @(posedge _377) begin
        if (_375)
            g_crc_bad_0 <= _1291;
        else
            g_crc_bad_0 <= _147;
    end
    assign _5148 = g_crc_bad_0 | _5147;
    assign _5165 = ~ _5148;
    assign _5164 = g_left == _5023;
    assign _5166 = _5164 ? _5165 : _818;
    assign _5167 = _5139 ? _5166 : _818;
    assign _5168 = _2230 ? _5167 : _818;
    assign _5169 = _4015 ? _818 : _5168;
    assign _5170 = _2216 ? _5169 : _818;
    assign _5158 = ~ _3724;
    assign _5156 = ~ _3967;
    assign _5155 = g_rx_push_0 & _5050;
    assign _5157 = _5155 & _5156;
    assign _5159 = _5157 & _5158;
    assign _148 = _5159;
    always @(posedge _377) begin
        if (_375)
            g_resid_chk_0 <= _1291;
        else
            g_resid_chk_0 <= _148;
    end
    assign _5176 = g_resid_chk_0 ? _5175 : _5170;
    assign _5178 = _3967 ? _1291 : _5176;
    assign _5180 = _3724 ? _1291 : _5178;
    assign _149 = _5180;
    always @(posedge _377) begin
        if (_375)
            _818 <= _1291;
        else
            _818 <= _149;
    end
    assign _5182 = _3861 == _2428;
    assign _5183 = _5182 ? _1490 : _808;
    assign _5184 = _3859 ? _5183 : _808;
    assign _150 = _5184;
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
    assign _5223 = f_rx_used + _5023;
    assign _5221 = f_rx_used - _5023;
    assign _5224 = _2944 ? _5223 : _5221;
    assign _5217 = f_rx_rc - _5023;
    assign _5218 = _2963 ? _5217 : f_rx_rc;
    assign _5213 = ~ _245;
    assign _5206 = ~ f_eng_push;
    assign _5207 = _4880 & _5206;
    assign _5195 = _4880 & f_eng_push;
    assign _5194 = _5193 | _4880;
    assign _5196 = _3821 ? _5195 : _5194;
    assign _5189 = ~ _3821;
    assign _5190 = _5189 & _4880;
    assign _5197 = f_eng_wait ? _5196 : _5190;
    assign _5186 = ~ f_eng_push;
    assign _5185 = ~ f_eng_wait;
    assign _5187 = _5185 & _5186;
    assign _5188 = _245 | _5187;
    assign _5199 = _5188 ? _1291 : _5197;
    assign _151 = _5199;
    always @(posedge _377) begin
        if (_375)
            _5193 <= _1291;
        else
            _5193 <= _151;
    end
    assign _5208 = _5193 | _5207;
    assign _5205 = f_eng_wait & _3821;
    assign _5209 = _5205 & _5208;
    assign _5202 = ~ f_eng_push;
    assign _5203 = _5202 | _3821;
    assign _4876 = f_w_rx_pin[1:1];
    assign _4874 = ~ f_entry_now;
    assign _4875 = _3799 & _4874;
    assign _4877 = _4875 & _4876;
    always @(posedge _377) begin
        if (_375)
            _4880 <= _1291;
        else
            _4880 <= _4877;
    end
    assign _5200 = ~ f_eng_wait;
    assign _5201 = _5200 & _4880;
    assign _5204 = _5201 & _5203;
    assign _5210 = _5204 | _5209;
    assign _152 = _5210;
    assign _5214 = _152 & _5213;
    assign _5212 = ~ _5211;
    assign _5215 = _5212 | _5214;
    assign _5226 = _5215 ? _5225 : _5218;
    always @(posedge _377) begin
        if (_375)
            _5229 <= _7796;
        else
            _5229 <= _5226;
    end
    assign f_rx_rc = _5229;
    assign _2961 = f_rx_rc == _7796;
    assign _2962 = ~ _2961;
    assign _5231 = _1474 == _3686;
    assign _4258 = _1461 & _1466;
    assign _4259 = _4258 & _1471;
    assign _5232 = _4259 & _5231;
    assign _5235 = _5232 ? _3939 : _1291;
    assign _154 = _5235;
    always @(posedge _377) begin
        if (_375)
            _2959 <= _1291;
        else
            _2959 <= _154;
    end
    assign _2963 = _2959 & _2962;
    assign _2943 = ~ _245;
    assign _2941 = ~ _789;
    assign _5242 = ~ _5241;
    assign _5238 = f_eng_wait | f_eng_push;
    assign _5236 = _3752 | _3755;
    assign _5237 = _3716 | _5236;
    assign _5239 = _5237 | _5238;
    assign _5243 = _5239 & _5242;
    assign f_rx_push = _5243;
    assign _2942 = f_rx_push & _2941;
    assign _2944 = _2942 & _2943;
    assign _5219 = _2944 ^ _2963;
    assign _5225 = _5219 ? _5224 : f_rx_used;
    assign _5244 = _245 ? _5218 : _5225;
    always @(posedge _377) begin
        if (_375)
            _5247 <= _7796;
        else
            _5247 <= _5244;
    end
    assign f_rx_used = _5247;
    assign _789 = f_rx_used == _788;
    assign _785 = f_rx_sr[0:0];
    assign _5267 = f_tx_sr[7:1];
    assign _5268 = { vdd,
                     _5267 };
    assign _5263 = f_tx_sr[7:4];
    assign _5264 = { _2377,
                     _5263 };
    assign _5260 = f_tx_sr[7:2];
    assign _5261 = { _1562,
                     _5260 };
    assign _5257 = f_tx_sr[7:1];
    assign _5258 = { vdd,
                     _5257 };
    assign _2669 = f_w_rx_pin[1:0];
    assign _2662 = f_w_rx_op == _2814;
    assign _2670 = _2662 ? _2669 : _2814;
    always @* begin
        case (_2670)
        0:
            _5266 <= _5258;
        1:
            _5266 <= _5261;
        2:
            _5266 <= _5264;
        default:
            _5266 <= _1510;
        endcase
    end
    assign _5269 = f_entry_now ? _5268 : _5266;
    assign _5255 = _4693[7:7];
    assign _5254 = _4693[6:6];
    assign _5253 = _4693[5:5];
    assign _5252 = _4693[4:4];
    assign _5251 = _4693[3:3];
    assign _5250 = _4693[2:2];
    assign _5249 = _4693[1:1];
    assign _5248 = _4693[0:0];
    assign _5256 = { _5248,
                     _5249,
                     _5250,
                     _5251,
                     _5252,
                     _5253,
                     _5254,
                     _5255 };
    assign _4693 = f_tx_empty ? _1510 : _4691;
    always @* begin
        case (f_a_tx_op)
        0:
            _5270 <= f_tx_sr;
        1:
            _5270 <= _4693;
        2:
            _5270 <= _5256;
        default:
            _5270 <= _5269;
        endcase
    end
    assign _5271 = f_act_en ? _5270 : f_tx_sr;
    assign _157 = _5271;
    always @(posedge _377) begin
        if (_375)
            f_tx_sr <= _1512;
        else
            f_tx_sr <= _157;
    end
    assign _781 = f_tx_sr[0:0];
    assign _5273 = 8'b00001000;
    assign _5276 = _3861 == _2377;
    assign _5277 = _5276 ? _1490 : _5274;
    assign _5278 = _3859 ? _5277 : _5274;
    assign _158 = _5278;
    always @(posedge _377) begin
        if (_375)
            _5274 <= _5273;
        else
            _5274 <= _158;
    end
    assign _5299 = _775 + _2671;
    assign _5283 = _3861 == _2383;
    assign _5284 = _5283 ? _1490 : _5281;
    assign _5285 = _3859 ? _5284 : _5281;
    assign _159 = _5285;
    always @(posedge _377) begin
        if (_375)
            _5281 <= _4776;
        else
            _5281 <= _159;
    end
    assign _5297 = _1423[7:7];
    assign _5300 = _5297 ? _5299 : _5281;
    assign _5296 = _775 - _2671;
    assign _5292 = _2623[30:29];
    assign _5291 = _519[30:29];
    assign _5293 = _1955 ? _5292 : _5291;
    assign _5289 = _926[99:98];
    assign _5288 = _920[99:98];
    assign _5287 = _914[99:98];
    assign _5286 = _400[99:98];
    always @* begin
        case (f_winner)
        0:
            _5290 <= _5286;
        1:
            _5290 <= _5287;
        2:
            _5290 <= _5288;
        default:
            _5290 <= _5289;
        endcase
    end
    assign _5294 = f_entry_now ? _5293 : _5290;
    always @* begin
        case (_5294)
        0:
            _5301 <= _775;
        1:
            _5301 <= _5296;
        2:
            _5301 <= _5300;
        default:
            _5301 <= _5274;
        endcase
    end
    assign _5302 = f_act_en ? _5301 : _775;
    assign _160 = _5302;
    always @(posedge _377) begin
        if (_375)
            _775 <= _1512;
        else
            _775 <= _160;
    end
    assign _777 = _775 == _1512;
    assign f_tx_head_mark = _4690[8:8];
    assign _5309 = ~ f_tx_empty;
    assign _5311 = _5309 & f_tx_head_mark;
    assign _5306 = f_a_tx_op == _1504;
    assign _5304 = f_a_tx_op == _1503;
    assign _5307 = _5304 | _5306;
    assign _5308 = f_act_en & _5307;
    assign _5312 = _5308 ? _5311 : f_tx_last;
    assign _161 = _5312;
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
    assign _5335 = { _1306,
                     _5334 };
    assign _5329 = _446 + _7379;
    assign _5325 = _446 == _1288;
    assign _5326 = ~ _5325;
    assign _5327 = f_tick & _5326;
    assign _5330 = _5327 ? _5329 : _446;
    assign _5322 = f_a_rst[2:2];
    assign _5323 = f_act_en & _5322;
    assign _5336 = _5323 ? _5335 : _5330;
    assign _5338 = _2592 ? _1403 : _5336;
    assign _162 = _5338;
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
    assign _728 = { _2814,
                    f_tick };
    assign _725 = f_tage0 + _3662;
    assign _5340 = _384 == _1504;
    assign _5342 = _5340 ? _1299 : f_tage0;
    assign _5339 = _384 == _1503;
    assign _5343 = _5339 ? _729 : _5342;
    assign _163 = _5343;
    always @(posedge _377) begin
        if (_375)
            f_tage0 <= _1299;
        else
            f_tage0 <= _163;
    end
    assign _720 = f_tage0 == _3698;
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
    assign _702 = { _2814,
                    f_tick };
    assign _699 = f_tage1 + _3662;
    assign _5345 = _384 == _1504;
    assign _5347 = _5345 ? _1299 : f_tage1;
    assign _5344 = _384 == _1503;
    assign _5348 = _5344 ? _703 : _5347;
    assign _164 = _5348;
    always @(posedge _377) begin
        if (_375)
            f_tage1 <= _1299;
        else
            f_tage1 <= _164;
    end
    assign _694 = f_tage1 == _3698;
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
    assign _674 = { _2814,
                    f_tick };
    assign _671 = f_tage2 + _3662;
    assign _5350 = _384 == _1504;
    assign _5352 = _5350 ? _1299 : f_tage2;
    assign _5349 = _384 == _1503;
    assign _5353 = _5349 ? _675 : _5352;
    assign _165 = _5353;
    always @(posedge _377) begin
        if (_375)
            f_tage2 <= _1299;
        else
            f_tage2 <= _165;
    end
    assign _666 = f_tage2 == _3698;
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
    assign _648 = { _2814,
                    f_tick };
    assign _645 = f_tage3 + _3662;
    assign _5355 = _384 == _1504;
    assign _5357 = _5355 ? _1299 : f_tage3;
    assign _5354 = _384 == _1503;
    assign _5358 = _5354 ? _649 : _5357;
    assign _166 = _5358;
    always @(posedge _377) begin
        if (_375)
            f_tage3 <= _1299;
        else
            f_tage3 <= _166;
    end
    assign _640 = f_tage3 == _3698;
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
    assign _618 = { _2814,
                    f_tick };
    assign _615 = f_tage4 + _3662;
    assign _5360 = _384 == _1504;
    assign _5362 = _5360 ? _1299 : f_tage4;
    assign _5359 = _384 == _1503;
    assign _5363 = _5359 ? _619 : _5362;
    assign _167 = _5363;
    always @(posedge _377) begin
        if (_375)
            f_tage4 <= _1299;
        else
            f_tage4 <= _167;
    end
    assign _610 = f_tage4 == _3698;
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
    assign _592 = { _2814,
                    f_tick };
    assign _589 = f_tage5 + _3662;
    assign _5365 = _384 == _1504;
    assign _5367 = _5365 ? _1299 : f_tage5;
    assign _5364 = _384 == _1503;
    assign _5368 = _5364 ? _593 : _5367;
    assign _168 = _5368;
    always @(posedge _377) begin
        if (_375)
            f_tage5 <= _1299;
        else
            f_tage5 <= _168;
    end
    assign _584 = f_tage5 == _3698;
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
    assign _564 = { _2814,
                    f_tick };
    assign _561 = f_tage6 + _3662;
    assign _5370 = _384 == _1504;
    assign _5372 = _5370 ? _1299 : f_tage6;
    assign _5369 = _384 == _1503;
    assign _5373 = _5369 ? _565 : _5372;
    assign _169 = _5373;
    always @(posedge _377) begin
        if (_375)
            f_tage6 <= _1299;
        else
            f_tage6 <= _169;
    end
    assign _556 = f_tage6 == _3698;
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
    assign _538 = { _2814,
                    f_tick };
    assign _535 = f_tage7 + _3662;
    assign _5375 = _384 == _1504;
    assign _5377 = _5375 ? _1299 : f_tage7;
    assign _5374 = _384 == _1503;
    assign _5378 = _5374 ? _539 : _5377;
    assign _170 = _5378;
    always @(posedge _377) begin
        if (_375)
            f_tage7 <= _1299;
        else
            f_tage7 <= _170;
    end
    assign _516 = f_tage7 == _3698;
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
    assign _5385 = f_shadow0[63:0];
    assign _5384 = _398[63:0];
    assign _5386 = _2607 ? _5385 : _5384;
    assign _5383 = f_shadow0[127:64];
    assign _5387 = { _5383,
                     _5386 };
    assign _5381 = f_beat_r == _3662;
    assign _5382 = _5381 ? _350 : _398;
    assign _5388 = _459 ? _5387 : _5382;
    assign _5379 = _384 == _1503;
    assign _5389 = _5379 ? _5388 : _398;
    assign _171 = _5389;
    always @(posedge _377) begin
        if (_375)
            _398 <= _1578;
        else
            _398 <= _171;
    end
    assign _489 = f_beat_r == _3662;
    assign _490 = f_in_fetch & _489;
    assign _491 = _490 ? _350 : _398;
    assign _495 = _459 ? f_shadow0 : _491;
    assign _5390 = f_pf_got[1:0];
    assign _5392 = _5390 == _1503;
    assign _5393 = f_pf_infl & _5392;
    assign _5394 = _5393 ? _350 : f_shadow1;
    assign _172 = _5394;
    always @(posedge _377) begin
        if (_375)
            f_shadow1 <= _1578;
        else
            f_shadow1 <= _172;
    end
    assign _5397 = f_beat_r == _3668;
    assign _5398 = _5397 ? _350 : _395;
    assign _5399 = _459 ? f_shadow1 : _5398;
    assign _5395 = _384 == _1503;
    assign _5400 = _5395 ? _5399 : _395;
    assign _173 = _5400;
    always @(posedge _377) begin
        if (_375)
            _395 <= _1578;
        else
            _395 <= _173;
    end
    assign _481 = f_beat_r == _3668;
    assign _482 = f_in_fetch & _481;
    assign _483 = _482 ? _350 : _395;
    assign _487 = _459 ? f_shadow1 : _483;
    assign _5401 = f_pf_got[1:0];
    assign _5403 = _5401 == _1504;
    assign _5404 = f_pf_infl & _5403;
    assign _5405 = _5404 ? _350 : f_shadow2;
    assign _174 = _5405;
    always @(posedge _377) begin
        if (_375)
            f_shadow2 <= _1578;
        else
            f_shadow2 <= _174;
    end
    assign _5408 = f_beat_r == _3674;
    assign _5409 = _5408 ? _350 : _392;
    assign _5410 = _459 ? f_shadow2 : _5409;
    assign _5406 = _384 == _1503;
    assign _5411 = _5406 ? _5410 : _392;
    assign _175 = _5411;
    always @(posedge _377) begin
        if (_375)
            _392 <= _1578;
        else
            _392 <= _175;
    end
    assign _473 = f_beat_r == _3674;
    assign _474 = f_in_fetch & _473;
    assign _475 = _474 ? _350 : _392;
    assign _479 = _459 ? f_shadow2 : _475;
    assign _5412 = f_pf_got[1:0];
    assign _5414 = _5412 == _1562;
    assign _5415 = f_pf_infl & _5414;
    assign _5416 = _5415 ? _350 : f_shadow3;
    assign _176 = _5416;
    always @(posedge _377) begin
        if (_375)
            f_shadow3 <= _1578;
        else
            f_shadow3 <= _176;
    end
    assign _470 = f_pf_infl ? _350 : f_shadow3;
    assign _461 = f_beat_r == _3680;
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
            _5332 <= f_adjage0;
        1:
            _5332 <= f_adjage1;
        2:
            _5332 <= f_adjage2;
        default:
            _5332 <= f_adjage3;
        endcase
    end
    assign _5334 = f_entry_now ? _1299 : _5332;
    assign _7314 = { _1306,
                     _5334 };
    assign _7311 = _443 + _7379;
    assign _7307 = _443 == _1288;
    assign _7308 = ~ _7307;
    assign _530 = 9'b111111111;
    assign _531 = _523 == _530;
    assign _528 = 6'b111111;
    assign _527 = _523[5:0];
    assign _529 = _527 == _528;
    assign _522 = 9'b000000000;
    assign _5417 = 9'b000000001;
    assign _5418 = _523 + _5417;
    assign _5420 = _2592 ? _522 : _5418;
    assign _177 = _5420;
    always @(posedge _377) begin
        if (_375)
            _523 <= _522;
        else
            _523 <= _177;
    end
    assign _524 = _523[2:0];
    assign _526 = _524 == _3698;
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
    assign _7309 = f_tick & _7308;
    assign _7312 = _7309 ? _7311 : _443;
    assign _5426 = f_pf_got + _3662;
    assign _5427 = f_pf_infl ? _5426 : f_pf_got;
    assign _5429 = _4364 ? _1299 : _5427;
    assign _5430 = _5424 ? _1299 : _5429;
    assign _178 = _5430;
    always @(posedge _377) begin
        if (_375)
            f_pf_got <= _1299;
        else
            f_pf_got <= _178;
    end
    assign _7299 = f_pf_got[1:0];
    assign _7301 = _7299 == _2814;
    assign _7288 = _1955 & f_fetch_rd;
    assign _2537 = f_pf_n[2:2];
    assign _2538 = ~ _2537;
    assign _2532 = ~ _2522;
    assign _2529 = f_pkt_tx_req1 | _2510;
    assign _2530 = ~ _2529;
    assign _2526 = f_pkt_tx_req0 | _2484;
    assign _2527 = ~ _2526;
    assign _7284 = f_pkt_gh & _5915;
    assign _7282 = f_pkt_g1 & _2510;
    assign _2480 = ~ _2479;
    assign _2475 = ~ _2474;
    assign _5440 = _5438 ? _3939 : _2468;
    assign _5442 = _5436 ? _1291 : _5440;
    assign _179 = _5442;
    always @(posedge _377) begin
        if (_375)
            _2468 <= _1291;
        else
            _2468 <= _179;
    end
    assign _2464 = ~ _2022;
    assign _2470 = _2049 | _2018;
    assign _7259 = ~ _1627;
    assign _7260 = _1625 & _7259;
    assign _7261 = _7260 | _1889;
    assign _7264 = _7261 ? _1503 : _1504;
    assign _7252 = ~ _1911;
    assign _7253 = _1903 & _7252;
    assign _7254 = _829 | _7253;
    assign _7255 = _7254 | _7244;
    assign _7257 = _7255 ? _1504 : _7251;
    assign _7238 = g_run_0 + _3662;
    assign _7235 = g_run_0 + _3662;
    assign _7231 = vdd == g_last_0;
    assign _7229 = g_run_0 == _1299;
    assign _7230 = ~ _7229;
    assign _7232 = _7230 & _7231;
    assign _7236 = _7232 ? _7235 : _3662;
    assign _7227 = _1826 == _1504;
    assign _7239 = _7227 ? _7238 : _7236;
    assign _7240 = _7239 == _1833;
    assign _7221 = g_run_0 + _3662;
    assign _7217 = gnd == g_last_0;
    assign _7215 = g_run_0 == _1299;
    assign _7216 = ~ _7215;
    assign _7218 = _7216 & _7217;
    assign _7222 = _7218 ? _7221 : _3662;
    assign _7213 = _1826 == _1504;
    assign _7224 = _7213 ? _1299 : _7222;
    assign _7225 = _7224 == _1833;
    assign _7241 = _4063 ? _7240 : _7225;
    assign _7242 = _1829 & _7241;
    assign _7243 = ~ _7242;
    assign _7209 = g_left_0 == _5023;
    assign _7207 = g_left_0 == _7796;
    assign _7210 = _4999 ? _7209 : _7207;
    assign _7202 = g_cnt_0 + _7379;
    assign _7203 = _7202 == _1856;
    assign _7200 = g_cnt_0 == _1856;
    assign _7204 = _1858 ? _7203 : _7200;
    assign _7198 = ~ _4072;
    assign _7199 = _1822 & _7198;
    assign _7205 = _7199 & _7204;
    assign _7211 = _7205 & _7210;
    assign _7244 = _7211 & _7243;
    assign _7246 = _7244 ? _1562 : _7197;
    assign _7248 = _4072 ? _2814 : _7246;
    assign _7194 = _1911 ? _7192 : _1562;
    assign _7188 = _1652 & _1650;
    assign _7190 = _7188 ? _1504 : g_mode_0;
    assign _7192 = _1891 ? _1504 : _7190;
    assign _7195 = _1903 ? _7194 : _7192;
    assign _5474 = _1911 ? _5473 : _5445;
    assign _5475 = _1903 ? _5474 : _5445;
    assign _180 = _5475;
    always @(posedge _377) begin
        if (_375)
            _5445 <= _1291;
        else
            _5445 <= _180;
    end
    assign _5487 = ~ _5473;
    assign _5485 = ~ f_lane1_out;
    assign _5486 = _5473 ? f_lane1_out : _5485;
    always @* begin
        case (_1653)
        0:
            _5488 <= _5473;
        1:
            _5488 <= _5486;
        2:
            _5488 <= _5487;
        default:
            _5488 <= _5473;
        endcase
    end
    assign _5489 = _1911 ? _5488 : _3939;
    assign _5490 = _1903 ? _5489 : f_lane1_out;
    assign _5482 = ~ _1902;
    assign _5479 = _1653 == _1504;
    assign _5476 = ~ _1625;
    assign _5477 = _1621 & _5476;
    assign _5480 = _5477 & _5479;
    assign _5481 = _5480 & _1821;
    assign _5483 = _5481 & _5482;
    assign _5491 = _5483 ? _5445 : _5490;
    assign _5493 = _4038 ? _3939 : _5491;
    assign _5495 = _1882 ? _3939 : _5493;
    assign _5497 = _4024 ? _3939 : _5495;
    assign _5499 = _3766 ? _3939 : _5497;
    assign _181 = _5499;
    always @(posedge _377) begin
        if (_375)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _181;
    end
    assign _4036 = _1643 == f_lane1_out;
    assign _4037 = ~ _4036;
    assign _4032 = _1653 == _1504;
    assign _4033 = ~ _4032;
    assign _4029 = ~ _1627;
    assign _4027 = _1624[6:6];
    assign _4025 = ~ _1625;
    assign _4026 = _1621 & _4025;
    assign _4028 = _4026 & _4027;
    assign _4030 = _4028 & _4029;
    assign _4034 = _4030 & _4033;
    assign _4035 = _4034 & _1821;
    assign _4038 = _4035 & _4037;
    assign _7197 = _4038 ? _2814 : _7195;
    assign _1797 = _1791 == _1403;
    assign _1794 = _1712 == _1791;
    assign _1785 = _1670[15:2];
    assign _1786 = { _2814,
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
    assign _7132 = ~ g_hoff_0;
    assign _7129 = _1652 & _1650;
    assign _7130 = _7129 & _1655;
    assign _7131 = _7130 ? _1705 : g_hoff_0;
    assign _1771 = _1755 < g_ph_0;
    assign _1772 = ~ _1771;
    assign _1712 = g_ph_0 - _7379;
    assign _7115 = g_ph_0 + _7379;
    assign _7116 = _1775 ? _7115 : g_ph_0;
    assign _7117 = _1769 ? _1712 : _7116;
    assign _7119 = _1658 ? _1403 : _7117;
    assign _7121 = _7119 + _7379;
    assign _5546 = _5542 == _1358;
    assign _5538 = { gnd,
                     _1670 };
    always @(posedge _377) begin
        if (_375)
            _5541 <= _1358;
        else
            _5541 <= _5538;
    end
    assign _5533 = 17'b00000000000000001;
    assign _5532 = { gnd,
                     _1670 };
    assign _5534 = _5532 - _5533;
    always @(posedge _377) begin
        if (_375)
            _5537 <= _1358;
        else
            _5537 <= _5534;
    end
    assign _5510 = _324[1:1];
    assign _5511 = ~ _5510;
    assign _5506 = _1560[4:0];
    assign _5508 = _5506 == _2981;
    assign _5503 = _1560[5:5];
    assign _5505 = _5503 == _3939;
    assign _5509 = _5505 & _5508;
    assign _5512 = _5509 & _5511;
    assign _5513 = _5512 ? _1490 : _5502;
    assign _5514 = _4182 ? _5513 : _5502;
    assign _182 = _5514;
    always @(posedge _377) begin
        if (_375)
            _5502 <= _1512;
        else
            _5502 <= _182;
    end
    assign _5550 = { gnd,
                     _5502 };
    assign _5552 = _5551[7:0];
    assign _5553 = _5548 ? _5552 : _5523;
    assign _5554 = _5520 ? _5553 : _5523;
    assign _5556 = _4024 ? _1512 : _5554;
    assign _183 = _5556;
    always @(posedge _377) begin
        if (_375)
            _5523 <= _1512;
        else
            _5523 <= _183;
    end
    assign _5549 = { gnd,
                     _5523 };
    assign _5551 = _5549 + _5550;
    assign _5557 = _5551[8:8];
    assign _5558 = _5548 ? _5557 : g_extra;
    assign _5559 = _5520 ? _5558 : g_extra;
    assign _5561 = _4024 ? _1291 : _5559;
    assign _184 = _5561;
    always @(posedge _377) begin
        if (_375)
            g_extra <= _1291;
        else
            g_extra <= _184;
    end
    assign _5542 = g_extra ? _5541 : _5537;
    assign _5528 = { gnd,
                     g_ph_0 };
    assign _5543 = _5528 == _5542;
    assign _5526 = ~ _1775;
    assign _5525 = ~ _1769;
    assign _5527 = _5525 & _5526;
    assign _5544 = _5527 & _5543;
    assign _5547 = _1658 ? _5546 : _5544;
    assign _5524 = ~ _1627;
    assign _5548 = _5524 & _5547;
    assign _7123 = _5548 ? _1403 : _7121;
    assign _5519 = ~ _1627;
    assign _7100 = ~ _2008;
    assign _7093 = _2505 ? _3939 : _2500;
    assign _3928 = ~ _3927;
    assign _3921 = g_bitpos_0 == _1299;
    assign _1833 = _1825[4:2];
    assign _7070 = g_run_0 + _3662;
    assign _7071 = _4063 ? _7070 : _1299;
    assign _7066 = g_run_0 + _3662;
    assign _7062 = _4063 == g_last_0;
    assign _7060 = g_run_0 == _1299;
    assign _7061 = ~ _7060;
    assign _7063 = _7061 & _7062;
    assign _7067 = _7063 ? _7066 : _3662;
    assign _7058 = _1826 == _1504;
    assign _7072 = _7058 ? _7071 : _7067;
    assign _7073 = _4072 ? _7056 : _7072;
    assign _7052 = g_run_0 + _3662;
    assign _7053 = _5473 ? _7052 : _1299;
    assign _7048 = g_run_0 + _3662;
    assign _7044 = _5473 == g_last_0;
    assign _7042 = g_run_0 == _1299;
    assign _7043 = ~ _7042;
    assign _7045 = _7043 & _7044;
    assign _7049 = _7045 ? _7048 : _3662;
    assign _7040 = _1826 == _1504;
    assign _7054 = _7040 ? _7053 : _7049;
    assign _5581 = _5580 ? _5578 : g_lim;
    assign _5582 = g_len_cap ? _5581 : g_lim;
    assign _185 = _5582;
    always @(posedge _377) begin
        if (_375)
            g_lim <= _1512;
        else
            g_lim <= _185;
    end
    assign _1855 = { _1512,
                     g_lim };
    assign _5590 = _324[1:1];
    assign _5591 = ~ _5590;
    assign _5586 = _1560[4:0];
    assign _5588 = _5586 == _3089;
    assign _5583 = _1560[5:5];
    assign _5585 = _5583 == _3939;
    assign _5589 = _5585 & _5588;
    assign _5592 = _5589 & _5591;
    assign _5593 = _5592 ? _1490 : _1849;
    assign _5594 = _4182 ? _5593 : _1849;
    assign _186 = _5594;
    always @(posedge _377) begin
        if (_375)
            _1849 <= _1512;
        else
            _1849 <= _186;
    end
    assign _5602 = _324[1:1];
    assign _5603 = ~ _5602;
    assign _5598 = _1560[4:0];
    assign _5600 = _5598 == _3095;
    assign _5595 = _1560[5:5];
    assign _5597 = _5595 == _3939;
    assign _5601 = _5597 & _5600;
    assign _5604 = _5601 & _5603;
    assign _5605 = _5604 ? _1490 : _1846;
    assign _5606 = _4182 ? _5605 : _1846;
    assign _187 = _5606;
    always @(posedge _377) begin
        if (_375)
            _1846 <= _1512;
        else
            _1846 <= _187;
    end
    assign _1850 = { _1846,
                     _1849 };
    assign _4909 = g_sr[14:0];
    assign _4910 = { _4909,
                     _4063 };
    assign _5607 = _1836 ? _4910 : g_sr;
    assign _5608 = _4072 ? g_sr : _5607;
    assign _5609 = _1822 ? _5608 : g_sr;
    assign _5611 = _4024 ? _1403 : _5609;
    assign _188 = _5611;
    always @(posedge _377) begin
        if (_375)
            g_sr <= _1403;
        else
            g_sr <= _188;
    end
    assign _5573 = g_sr[3:0];
    assign _5619 = _324[1:1];
    assign _5620 = ~ _5619;
    assign _5615 = _1560[4:0];
    assign _5617 = _5615 == _3107;
    assign _5612 = _1560[5:5];
    assign _5614 = _5612 == _3939;
    assign _5618 = _5614 & _5617;
    assign _5621 = _5618 & _5620;
    assign _5622 = _5621 ? _1490 : _5571;
    assign _5623 = _4182 ? _5622 : _5571;
    assign _189 = _5623;
    always @(posedge _377) begin
        if (_375)
            _5571 <= _1512;
        else
            _5571 <= _189;
    end
    assign _5572 = _5571[3:0];
    assign _5574 = _5572 < _5573;
    assign _5575 = _5574 ? _5572 : _5573;
    assign _5577 = { _1291,
                     _5575,
                     _1299 };
    assign _5567 = { _2814,
                     _1867 };
    assign _5578 = _5567 + _5577;
    assign _5579 = { _1512,
                     _5578 };
    assign _5580 = _5579 < _1850;
    assign _5649 = _5580 ? _3939 : g_len_known;
    assign _5631 = g_cnt_0[5:0];
    assign _5636 = _5631 == _5635;
    assign _5627 = g_cnt_0[15:6];
    assign _5629 = _5627 == _1303;
    assign _5625 = ~ _4904;
    assign _5624 = _1866[7:7];
    assign _5626 = _5624 & _5625;
    assign _5630 = _5626 & _5629;
    assign _5637 = _5630 & _5636;
    assign _5639 = _5637 ? _3939 : g_len_cap;
    assign _5640 = _1858 ? _5639 : g_len_cap;
    assign _5641 = _1836 ? _5640 : g_len_cap;
    assign _5642 = _4072 ? g_len_cap : _5641;
    assign _5643 = _1822 ? _5642 : g_len_cap;
    assign _5645 = g_len_cap ? _1291 : _5643;
    assign _5647 = _4024 ? _1291 : _5645;
    assign _190 = _5647;
    always @(posedge _377) begin
        if (_375)
            g_len_cap <= _1291;
        else
            g_len_cap <= _190;
    end
    assign _5650 = g_len_cap ? _5649 : g_len_known;
    assign _5652 = _4024 ? _1291 : _5650;
    assign _191 = _5652;
    always @(posedge _377) begin
        if (_375)
            g_len_known <= _1291;
        else
            g_len_known <= _191;
    end
    assign _1856 = g_len_known ? _1855 : _1850;
    assign _7032 = g_cnt_0 + _7379;
    assign _7033 = _1858 ? _7032 : _7030;
    assign _7034 = _1836 ? _7033 : _7030;
    assign _7007 = _4072 ? _7006 : _4063;
    assign _5470 = _5462[7:7];
    assign _5469 = _5462[6:6];
    assign _5468 = _5462[5:5];
    assign _5467 = _5462[4:4];
    assign _5466 = _5462[3:3];
    assign _5465 = _5462[2:2];
    assign _5464 = _5462[1:1];
    assign _5460 = _5452[7:7];
    assign _5459 = _5452[6:6];
    assign _5458 = _5452[5:5];
    assign _5457 = _5452[4:4];
    assign _5456 = _5452[3:3];
    assign _5455 = _5452[2:2];
    assign _5454 = _5452[1:1];
    assign _5656 = _2505 ? _2939 : _5655;
    assign _192 = _5656;
    always @(posedge _377) begin
        if (_375)
            _5655 <= _1512;
        else
            _5655 <= _192;
    end
    assign _193 = _5655;
    assign _5447 = ~ _1625;
    assign _5448 = _1887 & _5447;
    assign _5449 = _5448 ? _193 : _4691;
    assign _194 = _2500;
    assign _3926 = ~ _194;
    assign _6746 = _288 + _5023;
    assign _6744 = _288 - _5023;
    assign _6747 = _4496 ? _6746 : _6744;
    assign _3719 = _288 == _788;
    assign _4495 = ~ _3719;
    assign _4492 = ~ _3717;
    assign _5662 = _5659 ? _3939 : _1291;
    assign _195 = _5662;
    always @(posedge _377) begin
        if (_375)
            _4146 <= _1291;
        else
            _4146 <= _195;
    end
    assign _4493 = _4146 & _4492;
    assign _3714 = _2281 & _2022;
    assign _3715 = ~ _3714;
    assign _2318 = ~ g_rx_push_0;
    assign _2312 = g_bitpos + _3662;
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
    assign _2270 = g_bitpos == _3698;
    assign _2257 = g_cnt[5:0];
    assign _2262 = _2257 < _2261;
    assign _2263 = ~ _2262;
    assign _2253 = g_cnt[15:6];
    assign _2255 = _2253 == _1303;
    assign _2256 = ~ _2255;
    assign _2264 = _2256 | _2263;
    assign _6729 = ~ _2024;
    assign _6730 = _2022 & _6729;
    assign _6731 = _6730 | _2283;
    assign _6734 = _6731 ? _1503 : _1504;
    assign _6722 = ~ _2305;
    assign _6723 = _2297 & _6722;
    assign _6724 = _815 | _6723;
    assign _6725 = _6724 | _6714;
    assign _6727 = _6725 ? _1504 : _6721;
    assign _6708 = g_run + _3662;
    assign _6705 = g_run + _3662;
    assign _6701 = vdd == g_last;
    assign _6699 = g_run == _1299;
    assign _6700 = ~ _6699;
    assign _6702 = _6700 & _6701;
    assign _6706 = _6702 ? _6705 : _3662;
    assign _6697 = _2220 == _1504;
    assign _6709 = _6697 ? _6708 : _6706;
    assign _6710 = _6709 == _2227;
    assign _6691 = g_run + _3662;
    assign _6687 = gnd == g_last;
    assign _6685 = g_run == _1299;
    assign _6686 = ~ _6685;
    assign _6688 = _6686 & _6687;
    assign _6692 = _6688 ? _6691 : _3662;
    assign _6683 = _2220 == _1504;
    assign _6694 = _6683 ? _1299 : _6692;
    assign _6695 = _6694 == _2227;
    assign _6711 = _4006 ? _6710 : _6695;
    assign _6712 = _2223 & _6711;
    assign _6713 = ~ _6712;
    assign _6679 = g_left == _5023;
    assign _6677 = g_left == _7796;
    assign _6680 = _5139 ? _6679 : _6677;
    assign _6672 = g_cnt + _7379;
    assign _6673 = _6672 == _2250;
    assign _6670 = g_cnt == _2250;
    assign _6674 = _2252 ? _6673 : _6670;
    assign _6668 = ~ _4015;
    assign _6669 = _2216 & _6668;
    assign _6675 = _6669 & _6674;
    assign _6681 = _6675 & _6680;
    assign _6714 = _6681 & _6713;
    assign _6716 = _6714 ? _1562 : _6667;
    assign _6718 = _4015 ? _2814 : _6716;
    assign _6664 = _2305 ? _6662 : _1562;
    assign _6658 = _2049 & _2047;
    assign _6660 = _6658 ? _1504 : g_mode;
    assign _6662 = _2285 ? _1504 : _6660;
    assign _6665 = _2297 ? _6664 : _6662;
    assign _5694 = _2305 ? _5693 : _5665;
    assign _5695 = _2297 ? _5694 : _5665;
    assign _196 = _5695;
    always @(posedge _377) begin
        if (_375)
            _5665 <= _1291;
        else
            _5665 <= _196;
    end
    assign _5707 = ~ _5693;
    assign _5705 = ~ f_lane0_out;
    assign _5706 = _5693 ? f_lane0_out : _5705;
    always @* begin
        case (_2050)
        0:
            _5708 <= _5693;
        1:
            _5708 <= _5706;
        2:
            _5708 <= _5707;
        default:
            _5708 <= _5693;
        endcase
    end
    assign _5709 = _2305 ? _5708 : _3939;
    assign _5710 = _2297 ? _5709 : f_lane0_out;
    assign _5702 = ~ _2296;
    assign _5699 = _2050 == _1504;
    assign _5696 = ~ _2022;
    assign _5697 = _2018 & _5696;
    assign _5700 = _5697 & _5699;
    assign _5701 = _5700 & _2215;
    assign _5703 = _5701 & _5702;
    assign _5711 = _5703 ? _5665 : _5710;
    assign _5713 = _3981 ? _3939 : _5711;
    assign _5715 = _2276 ? _3939 : _5713;
    assign _5717 = _3967 ? _3939 : _5715;
    assign _5719 = _3724 ? _3939 : _5717;
    assign _197 = _5719;
    always @(posedge _377) begin
        if (_375)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _197;
    end
    assign _3979 = _2040 == f_lane0_out;
    assign _3980 = ~ _3979;
    assign _2191 = _2185 == _1403;
    assign _2188 = _2106 == _2185;
    assign _2179 = _2067[15:2];
    assign _2180 = { _2814,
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
    assign _6606 = ~ g_hoff;
    assign _6603 = _2049 & _2047;
    assign _6604 = _6603 & _2052;
    assign _6605 = _6604 ? _2099 : g_hoff;
    assign _2165 = _2149 < g_ph;
    assign _2166 = ~ _2165;
    assign _2106 = g_ph - _7379;
    assign _6589 = g_ph + _7379;
    assign _6590 = _2169 ? _6589 : g_ph;
    assign _6591 = _2163 ? _2106 : _6590;
    assign _6593 = _2055 ? _1403 : _6591;
    assign _6595 = _6593 + _7379;
    assign _5766 = _5762 == _1358;
    assign _5758 = { gnd,
                     _2067 };
    always @(posedge _377) begin
        if (_375)
            _5761 <= _1358;
        else
            _5761 <= _5758;
    end
    assign _5752 = { gnd,
                     _2067 };
    assign _5754 = _5752 - _5533;
    always @(posedge _377) begin
        if (_375)
            _5757 <= _1358;
        else
            _5757 <= _5754;
    end
    assign _5730 = _324[0:0];
    assign _5731 = ~ _5730;
    assign _5726 = _1560[4:0];
    assign _5728 = _5726 == _2981;
    assign _5723 = _1560[5:5];
    assign _5725 = _5723 == _1291;
    assign _5729 = _5725 & _5728;
    assign _5732 = _5729 & _5731;
    assign _5733 = _5732 ? _1490 : _5722;
    assign _5734 = _4182 ? _5733 : _5722;
    assign _198 = _5734;
    always @(posedge _377) begin
        if (_375)
            _5722 <= _1512;
        else
            _5722 <= _198;
    end
    assign _5770 = { gnd,
                     _5722 };
    assign _5772 = _5771[7:0];
    assign _5773 = _5768 ? _5772 : _5743;
    assign _5774 = _5740 ? _5773 : _5743;
    assign _5776 = _3967 ? _1512 : _5774;
    assign _199 = _5776;
    always @(posedge _377) begin
        if (_375)
            _5743 <= _1512;
        else
            _5743 <= _199;
    end
    assign _5769 = { gnd,
                     _5743 };
    assign _5771 = _5769 + _5770;
    assign _5777 = _5771[8:8];
    assign _5778 = _5768 ? _5777 : g_extra_0;
    assign _5779 = _5740 ? _5778 : g_extra_0;
    assign _5781 = _3967 ? _1291 : _5779;
    assign _200 = _5781;
    always @(posedge _377) begin
        if (_375)
            g_extra_0 <= _1291;
        else
            g_extra_0 <= _200;
    end
    assign _5762 = g_extra_0 ? _5761 : _5757;
    assign _5748 = { gnd,
                     g_ph };
    assign _5763 = _5748 == _5762;
    assign _5746 = ~ _2169;
    assign _5745 = ~ _2163;
    assign _5747 = _5745 & _5746;
    assign _5764 = _5747 & _5763;
    assign _5767 = _2055 ? _5766 : _5764;
    assign _5744 = ~ _2024;
    assign _5768 = _5744 & _5767;
    assign _6597 = _5768 ? _1403 : _6595;
    assign _5739 = ~ _2024;
    assign _6586 = ~ _2360;
    assign _6579 = _2479 ? _3939 : _2474;
    assign _3912 = ~ _3911;
    assign _3905 = g_bitpos == _1299;
    assign _2227 = _2219[4:2];
    assign _6556 = g_run + _3662;
    assign _6557 = _4006 ? _6556 : _1299;
    assign _6552 = g_run + _3662;
    assign _6548 = _4006 == g_last;
    assign _6546 = g_run == _1299;
    assign _6547 = ~ _6546;
    assign _6549 = _6547 & _6548;
    assign _6553 = _6549 ? _6552 : _3662;
    assign _6544 = _2220 == _1504;
    assign _6558 = _6544 ? _6557 : _6553;
    assign _6559 = _4015 ? _6542 : _6558;
    assign _6538 = g_run + _3662;
    assign _6539 = _5693 ? _6538 : _1299;
    assign _6534 = g_run + _3662;
    assign _6530 = _5693 == g_last;
    assign _6528 = g_run == _1299;
    assign _6529 = ~ _6528;
    assign _6531 = _6529 & _6530;
    assign _6535 = _6531 ? _6534 : _3662;
    assign _6526 = _2220 == _1504;
    assign _6540 = _6526 ? _6539 : _6535;
    assign _5801 = _5800 ? _5798 : g_lim_0;
    assign _5802 = g_len_cap_0 ? _5801 : g_lim_0;
    assign _201 = _5802;
    always @(posedge _377) begin
        if (_375)
            g_lim_0 <= _1512;
        else
            g_lim_0 <= _201;
    end
    assign _2249 = { _1512,
                     g_lim_0 };
    assign _5810 = _324[0:0];
    assign _5811 = ~ _5810;
    assign _5806 = _1560[4:0];
    assign _5808 = _5806 == _3089;
    assign _5803 = _1560[5:5];
    assign _5805 = _5803 == _1291;
    assign _5809 = _5805 & _5808;
    assign _5812 = _5809 & _5811;
    assign _5813 = _5812 ? _1490 : _2243;
    assign _5814 = _4182 ? _5813 : _2243;
    assign _202 = _5814;
    always @(posedge _377) begin
        if (_375)
            _2243 <= _1512;
        else
            _2243 <= _202;
    end
    assign _5822 = _324[0:0];
    assign _5823 = ~ _5822;
    assign _5818 = _1560[4:0];
    assign _5820 = _5818 == _3095;
    assign _5815 = _1560[5:5];
    assign _5817 = _5815 == _1291;
    assign _5821 = _5817 & _5820;
    assign _5824 = _5821 & _5823;
    assign _5825 = _5824 ? _1490 : _2240;
    assign _5826 = _4182 ? _5825 : _2240;
    assign _203 = _5826;
    always @(posedge _377) begin
        if (_375)
            _2240 <= _1512;
        else
            _2240 <= _203;
    end
    assign _2244 = { _2240,
                     _2243 };
    assign _5055 = g_sr_0[14:0];
    assign _5056 = { _5055,
                     _4006 };
    assign _5827 = _2230 ? _5056 : g_sr_0;
    assign _5828 = _4015 ? g_sr_0 : _5827;
    assign _5829 = _2216 ? _5828 : g_sr_0;
    assign _5831 = _3967 ? _1403 : _5829;
    assign _204 = _5831;
    always @(posedge _377) begin
        if (_375)
            g_sr_0 <= _1403;
        else
            g_sr_0 <= _204;
    end
    assign _5793 = g_sr_0[3:0];
    assign _5839 = _324[0:0];
    assign _5840 = ~ _5839;
    assign _5835 = _1560[4:0];
    assign _5837 = _5835 == _3107;
    assign _5832 = _1560[5:5];
    assign _5834 = _5832 == _1291;
    assign _5838 = _5834 & _5837;
    assign _5841 = _5838 & _5840;
    assign _5842 = _5841 ? _1490 : _5791;
    assign _5843 = _4182 ? _5842 : _5791;
    assign _205 = _5843;
    always @(posedge _377) begin
        if (_375)
            _5791 <= _1512;
        else
            _5791 <= _205;
    end
    assign _5792 = _5791[3:0];
    assign _5794 = _5792 < _5793;
    assign _5795 = _5794 ? _5792 : _5793;
    assign _5797 = { _1291,
                     _5795,
                     _1299 };
    assign _2261 = _2260[5:0];
    assign _5787 = { _2814,
                     _2261 };
    assign _5798 = _5787 + _5797;
    assign _5799 = { _1512,
                     _5798 };
    assign _5800 = _5799 < _2244;
    assign _5869 = _5800 ? _3939 : g_len_known_0;
    assign _5851 = g_cnt[5:0];
    assign _5856 = _5851 == _5855;
    assign _5847 = g_cnt[15:6];
    assign _5849 = _5847 == _1303;
    assign _5845 = ~ _5050;
    assign _5844 = _2260[7:7];
    assign _5846 = _5844 & _5845;
    assign _5850 = _5846 & _5849;
    assign _5857 = _5850 & _5856;
    assign _5859 = _5857 ? _3939 : g_len_cap_0;
    assign _5860 = _2252 ? _5859 : g_len_cap_0;
    assign _5861 = _2230 ? _5860 : g_len_cap_0;
    assign _5862 = _4015 ? g_len_cap_0 : _5861;
    assign _5863 = _2216 ? _5862 : g_len_cap_0;
    assign _5865 = g_len_cap_0 ? _1291 : _5863;
    assign _5867 = _3967 ? _1291 : _5865;
    assign _206 = _5867;
    always @(posedge _377) begin
        if (_375)
            g_len_cap_0 <= _1291;
        else
            g_len_cap_0 <= _206;
    end
    assign _5870 = g_len_cap_0 ? _5869 : g_len_known_0;
    assign _5872 = _3967 ? _1291 : _5870;
    assign _207 = _5872;
    always @(posedge _377) begin
        if (_375)
            g_len_known_0 <= _1291;
        else
            g_len_known_0 <= _207;
    end
    assign _2250 = g_len_known_0 ? _2249 : _2244;
    assign _6518 = g_cnt + _7379;
    assign _6519 = _2252 ? _6518 : _6516;
    assign _6520 = _2230 ? _6519 : _6516;
    assign _6493 = _4015 ? _6492 : _4006;
    assign _5690 = _5682[7:7];
    assign _5689 = _5682[6:6];
    assign _5688 = _5682[5:5];
    assign _5687 = _5682[4:4];
    assign _5686 = _5682[3:3];
    assign _5685 = _5682[2:2];
    assign _5684 = _5682[1:1];
    assign _5680 = _5672[7:7];
    assign _5679 = _5672[6:6];
    assign _5678 = _5672[5:5];
    assign _5677 = _5672[4:4];
    assign _5676 = _5672[3:3];
    assign _5675 = _5672[2:2];
    assign _5674 = _5672[1:1];
    assign _2938 = _350[127:120];
    assign _2937 = _350[119:112];
    assign _2936 = _350[111:104];
    assign _2935 = _350[103:96];
    assign _2934 = _350[95:88];
    assign _2933 = _350[87:80];
    assign _2932 = _350[79:72];
    assign _2931 = _350[71:64];
    assign _2930 = _350[63:56];
    assign _2929 = _350[55:48];
    assign _2928 = _350[47:40];
    assign _2927 = _350[39:32];
    assign _2926 = _350[31:24];
    assign _2925 = _350[23:16];
    assign _2924 = _350[15:8];
    assign _2923 = _350[7:0];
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
    assign _5873 = f_pkt_addr0[11:0];
    assign _5874 = f_pkt_acc0 ? _5873 : f_pkt_wa0;
    assign _208 = _5874;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wa0 <= _1519;
        else
            f_pkt_wa0 <= _208;
    end
    assign _2554 = f_pkt_tx_req0 ? _2553 : f_pkt_wa0;
    assign _2550 = f_pkt_addr1[11:0];
    assign _5875 = f_pkt_addr1[11:0];
    assign _5876 = f_pkt_acc1 ? _5875 : f_pkt_wa1;
    assign _209 = _5876;
    always @(posedge _377) begin
        if (_375)
            f_pkt_wa1 <= _1519;
        else
            f_pkt_wa1 <= _209;
    end
    assign _2551 = f_pkt_tx_req1 ? _2550 : f_pkt_wa1;
    assign _1611 = ~ f_sweeping;
    assign _5902 = 12'b000000000001;
    assign _5903 = _5886 + _5902;
    assign _5904 = _5901 ? _5903 : _5892;
    assign _5905 = _4090 ? _5904 : _5892;
    assign _5891 = _5889 + _5902;
    assign _5892 = _5883 ? _5891 : _5886;
    assign _5906 = _4085 ? _5905 : _5892;
    assign _210 = _5906;
    always @(posedge _377) begin
        if (_375)
            _5886 <= _1519;
        else
            _5886 <= _210;
    end
    assign _5910 = _5901 ? _5886 : _5909;
    assign _5911 = _4090 ? _5910 : _5909;
    assign _5887 = _1560[15:8];
    assign _5888 = { _5887,
                     _1490 };
    assign _5889 = _5888[11:0];
    assign _5907 = _1560[11:0];
    assign _5908 = _1585 ? _5907 : _1598;
    assign _5909 = _5883 ? _5889 : _5908;
    assign _5912 = _4085 ? _5911 : _5909;
    assign _211 = _5912;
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
    assign _5916 = ~ _5915;
    assign _5917 = f_pkt_gh & _5916;
    assign _212 = _5917;
    always @(posedge _377) begin
        if (_375)
            _2916 <= _1291;
        else
            _2916 <= _212;
    end
    assign _5931 = _1977 == _1504;
    assign _5932 = f_rmw_go & _5931;
    assign _5923 = _5901 ? _1291 : _5921;
    assign _5924 = _4090 ? _5923 : _5921;
    assign _5919 = _1585 ? _3939 : _1595;
    assign _5921 = _5883 ? _1291 : _5919;
    assign _5925 = _4085 ? _5924 : _5921;
    assign _213 = _5925;
    always @(posedge _377) begin
        if (_375)
            _1595 <= _1291;
        else
            _1595 <= _213;
    end
    assign _5926 = _1612 ? _1595 : _5915;
    assign _214 = _5926;
    always @(posedge _377) begin
        if (_375)
            _5915 <= _1291;
        else
            _5915 <= _214;
    end
    assign _5928 = ~ _5915;
    assign _2517 = f_pkt_tx_req1 | _2510;
    assign _2518 = ~ _2517;
    assign _2514 = f_pkt_tx_req0 | _2484;
    assign _2515 = ~ _2514;
    assign _2516 = _2463 & _2515;
    assign _2519 = _2516 & _2518;
    assign f_pkt_gh = _2519 & _2522;
    assign _5929 = f_pkt_gh & _5928;
    assign _5933 = _5929 | _5932;
    assign _5935 = _5933 ? _1291 : _2522;
    assign _5937 = _1612 ? _3939 : _5935;
    assign _5939 = f_spec_we ? _1291 : _5937;
    assign _215 = _5939;
    always @(posedge _377) begin
        if (_375)
            _2522 <= _1291;
        else
            _2522 <= _215;
    end
    assign _5940 = _2522 | _2916;
    assign _216 = _5940;
    assign _1607 = _216 | _1606;
    assign _1608 = _1592 & _1607;
    assign _1609 = ~ _1608;
    assign _5944 = _1466 ? _1291 : _5942;
    assign _5945 = _4090 ? _5944 : _5942;
    assign _5942 = _5883 ? _3939 : _5899;
    assign _5946 = _4085 ? _5945 : _5942;
    assign _217 = _5946;
    always @(posedge _377) begin
        if (_375)
            _5899 <= _1291;
        else
            _5899 <= _217;
    end
    assign _5900 = ~ _5899;
    assign _5895 = _1474 == _3698;
    assign _5893 = _1466 & _1471;
    assign _5896 = _5893 & _5895;
    assign _5901 = _5896 & _5900;
    assign _5953 = _5901 ? _3939 : _5951;
    assign _5954 = _4090 ? _5953 : _5951;
    assign _1584 = _1474 == _3698;
    assign _1585 = _1473 & _1584;
    assign _5949 = _1585 ? _3939 : _1291;
    assign _5882 = _1474 == _3698;
    assign _5878 = _1464 == _1504;
    assign _5879 = _1461 & _5878;
    assign _5880 = _5879 & _1471;
    assign _5883 = _5880 & _5882;
    assign _5951 = _5883 ? _3939 : _5949;
    assign _5955 = _4085 ? _5954 : _5951;
    assign _218 = _5955;
    always @(posedge _377) begin
        if (_375)
            _1592 <= _1291;
        else
            _1592 <= _218;
    end
    assign _1610 = _1592 & _1609;
    assign _1612 = _1610 & _1611;
    assign _5956 = _1612 ? _1598 : _2374;
    assign _219 = _5956;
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
    assign _5964 = _324[1:1];
    assign _5965 = ~ _5964;
    assign _5960 = _1560[4:0];
    assign _5962 = _5960 == _3113;
    assign _5957 = _1560[5:5];
    assign _5959 = _5957 == _3939;
    assign _5963 = _5959 & _5962;
    assign _5966 = _5963 & _5965;
    assign _5967 = _5966 ? _1490 : _1997;
    assign _5968 = _4182 ? _5967 : _1997;
    assign _220 = _5968;
    always @(posedge _377) begin
        if (_375)
            _1997 <= _1512;
        else
            _1997 <= _220;
    end
    assign _5976 = _324[1:1];
    assign _5977 = ~ _5976;
    assign _5972 = _1560[4:0];
    assign _5974 = _5972 == _3119;
    assign _5969 = _1560[5:5];
    assign _5971 = _5969 == _3939;
    assign _5975 = _5971 & _5974;
    assign _5978 = _5975 & _5977;
    assign _5979 = _5978 ? _1490 : _1994;
    assign _5980 = _4182 ? _5979 : _1994;
    assign _221 = _5980;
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
    assign _5988 = _324[1:1];
    assign _5989 = ~ _5988;
    assign _5984 = _1560[4:0];
    assign _5986 = _5984 == _3125;
    assign _5981 = _1560[5:5];
    assign _5983 = _5981 == _3939;
    assign _5987 = _5983 & _5986;
    assign _5990 = _5987 & _5989;
    assign _5991 = _5990 ? _1490 : _1988;
    assign _5992 = _4182 ? _5991 : _1988;
    assign _222 = _5992;
    always @(posedge _377) begin
        if (_375)
            _1988 <= _1512;
        else
            _1988 <= _222;
    end
    assign _1989 = { _1886,
                     _1988 };
    assign _1990 = _1989[11:0];
    assign _6006 = _1985 + _5902;
    assign _6003 = _1985 + _5902;
    assign _6001 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6004 = _6001 ? _6003 : _1985;
    assign _1979 = _1977 == _1503;
    assign f_pkt_wr1 = f_rmw_go & _1979;
    assign _5994 = f_pkt_wr1 ? _1291 : f_pkt_wv1;
    assign _5996 = f_pkt_acc1 ? _3939 : _5994;
    assign _5998 = f_spec_we ? _1291 : _5996;
    assign _223 = _5998;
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
    assign _6007 = f_pkt_acc1 ? _6006 : _6004;
    assign _6009 = _6000 ? _1519 : _6007;
    assign _224 = _6009;
    always @(posedge _377) begin
        if (_375)
            _1985 <= _1519;
        else
            _1985 <= _224;
    end
    assign _1991 = _1985 < _1990;
    assign _2005 = _1991 & _2004;
    assign _2008 = _2005 & _2007;
    assign _6016 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6018 = _6000 ? _1291 : _6016;
    assign _6020 = _6015 ? _1291 : _6018;
    assign _225 = _6020;
    always @(posedge _377) begin
        if (_375)
            _2505 <= _1291;
        else
            _2505 <= _225;
    end
    assign _2506 = ~ _2505;
    assign _2501 = ~ _2500;
    assign _6022 = _6000 ? _3939 : _2494;
    assign _6024 = _6015 ? _1291 : _6022;
    assign _226 = _6024;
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
    assign _6076 = f_pkt_wr0 ? _1291 : f_pkt_wv0;
    assign _2358 = f_pkt_addr0 < _1604;
    assign _2359 = ~ _2358;
    assign _2353 = { gnd,
                     _2337 };
    assign _6032 = _324[0:0];
    assign _6033 = ~ _6032;
    assign _6028 = _1560[4:0];
    assign _6030 = _6028 == _3113;
    assign _6025 = _1560[5:5];
    assign _6027 = _6025 == _1291;
    assign _6031 = _6027 & _6030;
    assign _6034 = _6031 & _6033;
    assign _6035 = _6034 ? _1490 : _2349;
    assign _6036 = _4182 ? _6035 : _2349;
    assign _227 = _6036;
    always @(posedge _377) begin
        if (_375)
            _2349 <= _1512;
        else
            _2349 <= _227;
    end
    assign _6044 = _324[0:0];
    assign _6045 = ~ _6044;
    assign _6040 = _1560[4:0];
    assign _6042 = _6040 == _3119;
    assign _6037 = _1560[5:5];
    assign _6039 = _6037 == _1291;
    assign _6043 = _6039 & _6042;
    assign _6046 = _6043 & _6045;
    assign _6047 = _6046 ? _1490 : _2346;
    assign _6048 = _4182 ? _6047 : _2346;
    assign _228 = _6048;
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
    assign _6056 = _324[0:0];
    assign _6057 = ~ _6056;
    assign _6052 = _1560[4:0];
    assign _6054 = _6052 == _3125;
    assign _6049 = _1560[5:5];
    assign _6051 = _6049 == _1291;
    assign _6055 = _6051 & _6054;
    assign _6058 = _6055 & _6057;
    assign _6059 = _6058 ? _1490 : _2340;
    assign _6060 = _4182 ? _6059 : _2340;
    assign _229 = _6060;
    always @(posedge _377) begin
        if (_375)
            _2340 <= _1512;
        else
            _2340 <= _229;
    end
    assign _2341 = { _2280,
                     _2340 };
    assign _2342 = _2341[11:0];
    assign _6066 = _2337 + _5902;
    assign _6063 = _2337 + _5902;
    assign _6061 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6064 = _6061 ? _6063 : _2337;
    assign _6067 = f_pkt_acc0 ? _6066 : _6064;
    assign _6069 = _5438 ? _1519 : _6067;
    assign _230 = _6069;
    always @(posedge _377) begin
        if (_375)
            _2337 <= _1519;
        else
            _2337 <= _230;
    end
    assign _2343 = _2337 < _2342;
    assign _2357 = _2343 & _2356;
    assign _2360 = _2357 & _2359;
    assign _6072 = f_pkt_g1 ? _1503 : _1504;
    assign _6074 = f_pkt_g0 ? _2814 : _6072;
    assign _231 = _6074;
    always @(posedge _377) begin
        if (_375)
            _1977 <= _2814;
        else
            _1977 <= _231;
    end
    assign _2331 = _1977 == _2814;
    assign f_pkt_wr0 = f_rmw_go & _2331;
    assign _2329 = ~ f_pkt_wv0;
    assign _2333 = _2329 | f_pkt_wr0;
    assign _2324 = _2281 & _2022;
    assign f_pkt_push0 = _2323 & _2324;
    assign _2334 = f_pkt_push0 & _2333;
    assign f_pkt_acc0 = _2334 & _2360;
    assign _6078 = f_pkt_acc0 ? _3939 : _6076;
    assign _6080 = f_spec_we ? _1291 : _6078;
    assign _232 = _6080;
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
    assign _6081 = _2556[3:0];
    assign _233 = _6081;
    always @(posedge _377) begin
        if (_375)
            _2922 <= _2453;
        else
            _2922 <= _233;
    end
    always @* begin
        case (_2922)
        0:
            _2939 <= _2923;
        1:
            _2939 <= _2924;
        2:
            _2939 <= _2925;
        3:
            _2939 <= _2926;
        4:
            _2939 <= _2927;
        5:
            _2939 <= _2928;
        6:
            _2939 <= _2929;
        7:
            _2939 <= _2930;
        8:
            _2939 <= _2931;
        9:
            _2939 <= _2932;
        10:
            _2939 <= _2933;
        11:
            _2939 <= _2934;
        12:
            _2939 <= _2935;
        13:
            _2939 <= _2936;
        14:
            _2939 <= _2937;
        default:
            _2939 <= _2938;
        endcase
    end
    assign _6082 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6084 = _5438 ? _1291 : _6082;
    assign _6086 = _5436 ? _1291 : _6084;
    assign _234 = _6086;
    always @(posedge _377) begin
        if (_375)
            _2479 <= _1291;
        else
            _2479 <= _234;
    end
    assign _6090 = _2479 ? _2939 : _6089;
    assign _235 = _6090;
    always @(posedge _377) begin
        if (_375)
            _6089 <= _1512;
        else
            _6089 <= _235;
    end
    assign _236 = _6089;
    assign _4687 = _4499 == _3155;
    assign _4688 = _4496 & _4687;
    always @(posedge _377) begin
        if (_375)
            _4689 <= _522;
        else
            if (_4688)
                _4689 <= _4489;
    end
    assign _4681 = _4499 == _3149;
    assign _4682 = _4496 & _4681;
    always @(posedge _377) begin
        if (_375)
            _4683 <= _522;
        else
            if (_4682)
                _4683 <= _4489;
    end
    assign _4675 = _4499 == _3143;
    assign _4676 = _4496 & _4675;
    always @(posedge _377) begin
        if (_375)
            _4677 <= _522;
        else
            if (_4676)
                _4677 <= _4489;
    end
    assign _4669 = _4499 == _3137;
    assign _4670 = _4496 & _4669;
    always @(posedge _377) begin
        if (_375)
            _4671 <= _522;
        else
            if (_4670)
                _4671 <= _4489;
    end
    assign _4663 = _4499 == _3131;
    assign _4664 = _4496 & _4663;
    always @(posedge _377) begin
        if (_375)
            _4665 <= _522;
        else
            if (_4664)
                _4665 <= _4489;
    end
    assign _4657 = _4499 == _3125;
    assign _4658 = _4496 & _4657;
    always @(posedge _377) begin
        if (_375)
            _4659 <= _522;
        else
            if (_4658)
                _4659 <= _4489;
    end
    assign _4651 = _4499 == _3119;
    assign _4652 = _4496 & _4651;
    always @(posedge _377) begin
        if (_375)
            _4653 <= _522;
        else
            if (_4652)
                _4653 <= _4489;
    end
    assign _4645 = _4499 == _3113;
    assign _4646 = _4496 & _4645;
    always @(posedge _377) begin
        if (_375)
            _4647 <= _522;
        else
            if (_4646)
                _4647 <= _4489;
    end
    assign _4639 = _4499 == _3107;
    assign _4640 = _4496 & _4639;
    always @(posedge _377) begin
        if (_375)
            _4641 <= _522;
        else
            if (_4640)
                _4641 <= _4489;
    end
    assign _4633 = _4499 == _3101;
    assign _4634 = _4496 & _4633;
    always @(posedge _377) begin
        if (_375)
            _4635 <= _522;
        else
            if (_4634)
                _4635 <= _4489;
    end
    assign _4627 = _4499 == _3095;
    assign _4628 = _4496 & _4627;
    always @(posedge _377) begin
        if (_375)
            _4629 <= _522;
        else
            if (_4628)
                _4629 <= _4489;
    end
    assign _4621 = _4499 == _3089;
    assign _4622 = _4496 & _4621;
    always @(posedge _377) begin
        if (_375)
            _4623 <= _522;
        else
            if (_4622)
                _4623 <= _4489;
    end
    assign _4615 = _4499 == _3083;
    assign _4616 = _4496 & _4615;
    always @(posedge _377) begin
        if (_375)
            _4617 <= _522;
        else
            if (_4616)
                _4617 <= _4489;
    end
    assign _4609 = _4499 == _3077;
    assign _4610 = _4496 & _4609;
    always @(posedge _377) begin
        if (_375)
            _4611 <= _522;
        else
            if (_4610)
                _4611 <= _4489;
    end
    assign _4603 = _4499 == _3071;
    assign _4604 = _4496 & _4603;
    always @(posedge _377) begin
        if (_375)
            _4605 <= _522;
        else
            if (_4604)
                _4605 <= _4489;
    end
    assign _4597 = _4499 == _3065;
    assign _4598 = _4496 & _4597;
    always @(posedge _377) begin
        if (_375)
            _4599 <= _522;
        else
            if (_4598)
                _4599 <= _4489;
    end
    assign _4591 = _4499 == _3059;
    assign _4592 = _4496 & _4591;
    always @(posedge _377) begin
        if (_375)
            _4593 <= _522;
        else
            if (_4592)
                _4593 <= _4489;
    end
    assign _4585 = _4499 == _3053;
    assign _4586 = _4496 & _4585;
    always @(posedge _377) begin
        if (_375)
            _4587 <= _522;
        else
            if (_4586)
                _4587 <= _4489;
    end
    assign _4579 = _4499 == _3047;
    assign _4580 = _4496 & _4579;
    always @(posedge _377) begin
        if (_375)
            _4581 <= _522;
        else
            if (_4580)
                _4581 <= _4489;
    end
    assign _4573 = _4499 == _3041;
    assign _4574 = _4496 & _4573;
    always @(posedge _377) begin
        if (_375)
            _4575 <= _522;
        else
            if (_4574)
                _4575 <= _4489;
    end
    assign _4567 = _4499 == _3035;
    assign _4568 = _4496 & _4567;
    always @(posedge _377) begin
        if (_375)
            _4569 <= _522;
        else
            if (_4568)
                _4569 <= _4489;
    end
    assign _4561 = _4499 == _3029;
    assign _4562 = _4496 & _4561;
    always @(posedge _377) begin
        if (_375)
            _4563 <= _522;
        else
            if (_4562)
                _4563 <= _4489;
    end
    assign _4555 = _4499 == _3023;
    assign _4556 = _4496 & _4555;
    always @(posedge _377) begin
        if (_375)
            _4557 <= _522;
        else
            if (_4556)
                _4557 <= _4489;
    end
    assign _4549 = _4499 == _3017;
    assign _4550 = _4496 & _4549;
    always @(posedge _377) begin
        if (_375)
            _4551 <= _522;
        else
            if (_4550)
                _4551 <= _4489;
    end
    assign _4543 = _4499 == _3011;
    assign _4544 = _4496 & _4543;
    always @(posedge _377) begin
        if (_375)
            _4545 <= _522;
        else
            if (_4544)
                _4545 <= _4489;
    end
    assign _4537 = _4499 == _3005;
    assign _4538 = _4496 & _4537;
    always @(posedge _377) begin
        if (_375)
            _4539 <= _522;
        else
            if (_4538)
                _4539 <= _4489;
    end
    assign _4531 = _4499 == _2999;
    assign _4532 = _4496 & _4531;
    always @(posedge _377) begin
        if (_375)
            _4533 <= _522;
        else
            if (_4532)
                _4533 <= _4489;
    end
    assign _4525 = _4499 == _2993;
    assign _4526 = _4496 & _4525;
    always @(posedge _377) begin
        if (_375)
            _4527 <= _522;
        else
            if (_4526)
                _4527 <= _4489;
    end
    assign _4519 = _4499 == _2987;
    assign _4520 = _4496 & _4519;
    always @(posedge _377) begin
        if (_375)
            _4521 <= _522;
        else
            if (_4520)
                _4521 <= _4489;
    end
    assign _4513 = _4499 == _2981;
    assign _4514 = _4496 & _4513;
    always @(posedge _377) begin
        if (_375)
            _4515 <= _522;
        else
            if (_4514)
                _4515 <= _4489;
    end
    assign _4507 = _4499 == _2975;
    assign _4508 = _4496 & _4507;
    always @(posedge _377) begin
        if (_375)
            _4509 <= _522;
        else
            if (_4508)
                _4509 <= _4489;
    end
    assign _6092 = _4499 + _2975;
    assign _6093 = _4496 ? _6092 : _4499;
    assign _237 = _6093;
    always @(posedge _377) begin
        if (_375)
            _4499 <= _2969;
        else
            _4499 <= _237;
    end
    assign _4501 = _4499 == _2969;
    assign _4502 = _4496 & _4501;
    assign _6101 = _6100 ? g_byte_0 : _6098;
    assign _6099 = _6095 ? g_byte_0 : _6098;
    assign _6102 = _3759 ? _6101 : _6099;
    assign _238 = _6102;
    always @(posedge _377) begin
        if (_375)
            _6098 <= _1512;
        else
            _6098 <= _238;
    end
    assign _6225 = _3752 ? _6098 : g_byte_0;
    assign _6110 = _6109 ? f_eng_d : _6107;
    assign _6108 = _6104 ? f_eng_d : _6107;
    assign _6111 = _3821 ? _6110 : _6108;
    assign _6112 = _245 ? _6107 : _6111;
    assign _239 = _6112;
    always @(posedge _377) begin
        if (_375)
            _6107 <= _1512;
        else
            _6107 <= _239;
    end
    assign _4469 = f_rx_sr[0:0];
    assign _4471 = { _4469,
                     _1499 };
    assign _4467 = f_rx_sr[7:7];
    assign _4468 = { _1499,
                     _4467 };
    assign _4472 = f_rx_msb ? _4471 : _4468;
    assign _4462 = f_rx_sr[1:0];
    assign _4464 = { _4462,
                     _7796 };
    assign _4460 = f_rx_sr[7:6];
    assign _4461 = { _7796,
                     _4460 };
    assign _4465 = f_rx_msb ? _4464 : _4461;
    assign _4455 = f_rx_sr[2:0];
    assign _4457 = { _4455,
                     _2969 };
    assign _4453 = f_rx_sr[7:5];
    assign _4454 = { _2969,
                     _4453 };
    assign _4458 = f_rx_msb ? _4457 : _4454;
    assign _4448 = f_rx_sr[3:0];
    assign _4450 = { _4448,
                     _2453 };
    assign _4446 = f_rx_sr[7:4];
    assign _4447 = { _2453,
                     _4446 };
    assign _4451 = f_rx_msb ? _4450 : _4447;
    assign _4441 = f_rx_sr[4:0];
    assign _4443 = { _4441,
                     _1299 };
    assign _4439 = f_rx_sr[7:3];
    assign _4440 = { _1299,
                     _4439 };
    assign _4444 = f_rx_msb ? _4443 : _4440;
    assign _4434 = f_rx_sr[5:0];
    assign _4436 = { _4434,
                     _2814 };
    assign _4432 = f_rx_sr[7:2];
    assign _4433 = { _2814,
                     _4432 };
    assign _4437 = f_rx_msb ? _4436 : _4433;
    assign _4427 = f_rx_sr[6:0];
    assign _4429 = { _4427,
                     _1291 };
    assign _4425 = f_rx_sr[7:1];
    assign _4426 = { _1291,
                     _4425 };
    assign _4430 = f_rx_msb ? _4429 : _4426;
    assign _6116 = f_a_rx_op == _1504;
    assign _6118 = _6116 ? _3939 : f_rx_msb;
    assign _6114 = f_a_rx_op == _1503;
    assign _6120 = _6114 ? _1291 : _6118;
    assign _6121 = f_act_en ? _6120 : f_rx_msb;
    assign _240 = _6121;
    always @(posedge _377) begin
        if (_375)
            f_rx_msb <= _1291;
        else
            f_rx_msb <= _240;
    end
    assign _4423 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4418 = _2413 - f_rx_n;
    assign _4419 = _4418[2:0];
    always @* begin
        case (_4419)
        0:
            _4473 <= _4423;
        1:
            _4473 <= _4430;
        2:
            _4473 <= _4437;
        3:
            _4473 <= _4444;
        4:
            _4473 <= _4451;
        5:
            _4473 <= _4458;
        6:
            _4473 <= _4465;
        default:
            _4473 <= _4472;
        endcase
    end
    assign _6168 = _6150[3:0];
    assign _6167 = f_rx_sr[3:0];
    assign _6169 = { _6167,
                     _6168 };
    assign _6165 = _6150[1:0];
    assign _6164 = f_rx_sr[5:0];
    assign _6166 = { _6164,
                     _6165 };
    assign _6162 = _6150[0:0];
    assign _6161 = f_rx_sr[6:0];
    assign _6163 = { _6161,
                     _6162 };
    always @* begin
        case (_6129)
        0:
            _6170 <= _6163;
        1:
            _6170 <= _6166;
        2:
            _6170 <= _6169;
        default:
            _6170 <= _6150;
        endcase
    end
    assign _6158 = f_rx_sr[7:4];
    assign _6157 = _6150[3:0];
    assign _6159 = { _6157,
                     _6158 };
    assign _6155 = f_rx_sr[7:2];
    assign _6154 = _6150[1:0];
    assign _6156 = { _6154,
                     _6155 };
    assign _6152 = f_rx_sr[7:1];
    always @* begin
        case (_6129)
        0:
            _6149 <= _2671;
        1:
            _6149 <= _2672;
        2:
            _6149 <= _2673;
        default:
            _6149 <= _1510;
        endcase
    end
    assign _6142 = _6140[7:4];
    assign _6143 = { _2453,
                     _6142 };
    assign _6138 = _6136[7:2];
    assign _6139 = { _2814,
                     _6138 };
    assign _6134 = _407[7:1];
    assign _6135 = { _1291,
                     _6134 };
    assign _6132 = f_w_rx_pin[0:0];
    assign _6136 = _6132 ? _6135 : _407;
    assign _6131 = f_w_rx_pin[1:1];
    assign _6140 = _6131 ? _6139 : _6136;
    assign _6130 = f_w_rx_pin[2:2];
    assign _6144 = _6130 ? _6143 : _6140;
    assign _6150 = _6144 & _6149;
    assign _6151 = _6150[0:0];
    assign _6153 = { _6151,
                     _6152 };
    always @* begin
        case (_6129)
        0:
            _6160 <= _6153;
        1:
            _6160 <= _6156;
        2:
            _6160 <= _6159;
        default:
            _6160 <= _6150;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6171 <= f_rx_sr;
        1:
            _6171 <= _6160;
        2:
            _6171 <= _6170;
        default:
            _6171 <= f_rx_sr;
        endcase
    end
    assign _6172 = f_act_en ? _6171 : f_rx_sr;
    assign _241 = _6172;
    always @(posedge _377) begin
        if (_375)
            f_rx_sr <= _1512;
        else
            f_rx_sr <= _241;
    end
    assign _4474 = f_partial ? _4473 : f_rx_sr;
    always @(posedge _377) begin
        if (_375)
            f_eng_d <= _1512;
        else
            f_eng_d <= _4474;
    end
    assign _6109 = f_eng_wait & f_eng_push;
    assign _6215 = _6109 ? f_eng_wait : _1291;
    assign _6103 = ~ f_eng_wait;
    assign _6104 = _6103 & f_eng_push;
    assign _6213 = _6104 ? _3939 : f_eng_wait;
    assign _6202 = _6200[3:0];
    assign _6128 = _6124[4:3];
    assign _6185 = _1490[4:0];
    assign _6181 = _1560[3:0];
    assign _6183 = _6181 == _2393;
    assign _6178 = _1560[4:4];
    assign _6179 = ~ _6178;
    assign _6176 = _1560[5:5];
    assign _6174 = _1474 == _1299;
    assign _6175 = _1473 & _6174;
    assign _6177 = _6175 & _6176;
    assign _6180 = _6177 & _6179;
    assign _6184 = _6180 & _6183;
    assign _6186 = _6184 ? _6185 : _6124;
    assign _242 = _6186;
    always @(posedge _377) begin
        if (_375)
            _6124 <= _2969;
        else
            _6124 <= _242;
    end
    assign _6125 = _6124[2:0];
    assign _6126 = f_w_rx_pin == _6125;
    assign _6129 = _6126 ? _6128 : _2814;
    always @* begin
        case (_6129)
        0:
            _6199 <= _2975;
        1:
            _6199 <= _2981;
        2:
            _6199 <= _2993;
        default:
            _6199 <= _3017;
        endcase
    end
    assign _6194 = { gnd,
                     f_rx_n };
    assign _6200 = _6194 + _6199;
    assign _6201 = _3017 < _6200;
    assign _6204 = _6201 ? _2413 : _6202;
    assign _6190 = f_a_rx_op == _1562;
    assign _6192 = _6190 ? _2453 : f_rx_n;
    assign _6188 = f_a_rx_op == _1504;
    assign _6205 = _6188 ? _6204 : _6192;
    assign _6187 = f_a_rx_op == _1503;
    assign _6206 = _6187 ? _6204 : _6205;
    assign _6207 = f_act_en ? _6206 : f_rx_n;
    assign _243 = _6207;
    always @(posedge _377) begin
        if (_375)
            f_rx_n <= _2453;
        else
            f_rx_n <= _243;
    end
    assign _3808 = f_rx_n == _2453;
    assign _3809 = ~ _3808;
    assign _2667 = _926[102:100];
    assign _2666 = _920[102:100];
    assign _2665 = _914[102:100];
    assign _2664 = _400[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2664;
        1:
            f_w_rx_pin <= _2665;
        2:
            f_w_rx_pin <= _2666;
        default:
            f_w_rx_pin <= _2667;
        endcase
    end
    assign _3801 = f_w_rx_pin[0:0];
    assign _3800 = ~ f_entry_now;
    assign f_partial = _3800 & _3801;
    assign _3803 = ~ f_partial;
    assign _3810 = _3803 | _3809;
    assign _2659 = _926[97:96];
    assign _2658 = _920[97:96];
    assign _2657 = _914[97:96];
    assign _2656 = _400[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2656;
        1:
            f_w_rx_op <= _2657;
        2:
            f_w_rx_op <= _2658;
        default:
            f_w_rx_op <= _2659;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2814 : f_w_rx_op;
    assign _3798 = f_a_rx_op == _1562;
    assign _3799 = f_act_en & _3798;
    assign _3811 = _3799 & _3810;
    always @(posedge _377) begin
        if (_375)
            f_eng_push <= _1291;
        else
            f_eng_push <= _3811;
    end
    assign _3820 = f_eng_wait | f_eng_push;
    assign _3817 = _3752 | _3755;
    assign _3818 = ~ _3817;
    assign _3816 = ~ _3716;
    assign _3819 = _3816 & _3818;
    assign _3821 = _3819 & _3820;
    assign _6216 = _3821 ? _6215 : _6213;
    assign _5211 = _1423[6:6];
    always @(posedge _377) begin
        if (_375)
            _6210 <= _1291;
        else
            _6210 <= f_viol_now;
    end
    assign _244 = _6210;
    assign _6211 = _244 & _5211;
    assign _245 = _6211;
    assign _6218 = _245 ? _1291 : _6216;
    assign _246 = _6218;
    always @(posedge _377) begin
        if (_375)
            f_eng_wait <= _1291;
        else
            f_eng_wait <= _246;
    end
    assign _6224 = f_eng_wait ? _6107 : f_eng_d;
    assign _6100 = _3752 & _3755;
    assign _6222 = _6100 ? _3752 : _1291;
    assign _3753 = _1887 & _1625;
    assign _3754 = ~ _3753;
    assign _1924 = ~ g_rx_push;
    assign _1918 = g_bitpos_0 + _3662;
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
    assign _1876 = g_bitpos_0 == _3698;
    assign g_rx_push = _1871 & _1876;
    always @(posedge _377) begin
        if (_375)
            g_push_r <= _1291;
        else
            g_push_r <= g_rx_push;
    end
    assign _1929 = g_push_r | _1928;
    assign _3755 = _1929 & _3754;
    assign _6094 = ~ _3752;
    assign _6095 = _6094 & _3755;
    assign _6220 = _6095 ? _3939 : _3752;
    assign _6223 = _3759 ? _6222 : _6220;
    assign _247 = _6223;
    always @(posedge _377) begin
        if (_375)
            _3752 <= _1291;
        else
            _3752 <= _247;
    end
    assign _3758 = _3752 | _3755;
    assign _3757 = ~ _3716;
    assign _3759 = _3757 & _3758;
    assign _6226 = _3759 ? _6225 : _6224;
    assign _6227 = _3716 ? g_byte : _6226;
    assign _248 = _6227;
    assign _249 = _248;
    assign _4488 = { gnd,
                     _249 };
    assign _6228 = _5659 ? _1490 : _4486;
    assign _250 = _6228;
    always @(posedge _377) begin
        if (_375)
            _4486 <= _1512;
        else
            _4486 <= _250;
    end
    assign _6229 = _1560[15:15];
    assign _5658 = _1474 == _3680;
    assign _5659 = _1473 & _5658;
    assign _6230 = _5659 ? _6229 : _4483;
    assign _251 = _6230;
    always @(posedge _377) begin
        if (_375)
            _4483 <= _1291;
        else
            _4483 <= _251;
    end
    assign _4487 = { _4483,
                     _4486 };
    assign _4489 = _287 ? _4488 : _4487;
    always @(posedge _377) begin
        if (_375)
            _4503 <= _522;
        else
            if (_4502)
                _4503 <= _4489;
    end
    assign _6236 = _4480 + _2975;
    assign _6233 = ~ f_tx_empty;
    assign _3930 = ~ _1625;
    assign _3931 = _1887 & _3930;
    assign _3932 = ~ _3931;
    assign _3933 = _3929 & _3932;
    assign _3914 = ~ _2022;
    assign _3915 = _2281 & _3914;
    assign _3916 = ~ _3915;
    assign _3917 = _3913 & _3916;
    assign _3934 = _3917 | _3933;
    assign _3899 = f_a_tx_op == _1504;
    assign _3893 = _2623[28:27];
    assign _3892 = _519[28:27];
    assign _3894 = _1955 ? _3893 : _3892;
    assign _3890 = _926[95:94];
    assign _3889 = _920[95:94];
    assign _3888 = _914[95:94];
    assign _3887 = _400[95:94];
    always @* begin
        case (f_winner)
        0:
            _3891 <= _3887;
        1:
            _3891 <= _3888;
        2:
            _3891 <= _3889;
        default:
            _3891 <= _3890;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3894 : _3891;
    assign _3897 = f_a_tx_op == _1503;
    assign _3900 = _3897 | _3899;
    assign _6231 = f_act_en & _3900;
    assign _6232 = _6231 | _3934;
    assign _252 = _6232;
    assign _6234 = _252 & _6233;
    assign _6237 = _6234 ? _6236 : _4480;
    assign _253 = _6237;
    always @(posedge _377) begin
        if (_375)
            _4480 <= _2969;
        else
            _4480 <= _253;
    end
    always @* begin
        case (_4480)
        0:
            _4690 <= _4503;
        1:
            _4690 <= _4509;
        2:
            _4690 <= _4515;
        3:
            _4690 <= _4521;
        4:
            _4690 <= _4527;
        5:
            _4690 <= _4533;
        6:
            _4690 <= _4539;
        7:
            _4690 <= _4545;
        8:
            _4690 <= _4551;
        9:
            _4690 <= _4557;
        10:
            _4690 <= _4563;
        11:
            _4690 <= _4569;
        12:
            _4690 <= _4575;
        13:
            _4690 <= _4581;
        14:
            _4690 <= _4587;
        15:
            _4690 <= _4593;
        16:
            _4690 <= _4599;
        17:
            _4690 <= _4605;
        18:
            _4690 <= _4611;
        19:
            _4690 <= _4617;
        20:
            _4690 <= _4623;
        21:
            _4690 <= _4629;
        22:
            _4690 <= _4635;
        23:
            _4690 <= _4641;
        24:
            _4690 <= _4647;
        25:
            _4690 <= _4653;
        26:
            _4690 <= _4659;
        27:
            _4690 <= _4665;
        28:
            _4690 <= _4671;
        29:
            _4690 <= _4677;
        30:
            _4690 <= _4683;
        default:
            _4690 <= _4689;
        endcase
    end
    assign _4691 = _4690[7:0];
    assign _5667 = ~ _2022;
    assign _5668 = _2281 & _5667;
    assign _5669 = _5668 ? _236 : _4691;
    assign _254 = _2474;
    assign _3910 = ~ _254;
    assign _3908 = ~ _2022;
    assign _3909 = _2281 & _3908;
    assign _3911 = _3909 ? _3910 : f_tx_empty;
    assign _5671 = _3911 ? _1510 : _5669;
    assign _6244 = g_byte[7:1];
    assign _6245 = { _4006,
                     _6244 };
    assign _6242 = g_byte[6:0];
    assign _6243 = { _6242,
                     _4006 };
    assign _6246 = _5666 ? _6245 : _6243;
    assign _6247 = _2265 ? _6246 : _6241;
    assign _6248 = _2252 ? _6247 : _6241;
    assign _6249 = _2230 ? _6248 : _6241;
    assign _6250 = _4015 ? _6241 : _6249;
    assign _6238 = g_data_left ? _5672 : g_byte;
    assign _6239 = _2229 ? g_byte : _6238;
    assign _6240 = _2305 ? _6239 : g_byte;
    assign _6241 = _2297 ? _6240 : g_byte;
    assign _6251 = _2216 ? _6250 : _6241;
    assign _255 = _6251;
    always @(posedge _377) begin
        if (_375)
            g_byte <= _1512;
        else
            g_byte <= _255;
    end
    assign _5672 = _3906 ? _5671 : g_byte;
    assign _5673 = _5672[0:0];
    assign _5681 = { _5673,
                     _5674,
                     _5675,
                     _5676,
                     _5677,
                     _5678,
                     _5679,
                     _5680 };
    assign _5666 = _2021[5:5];
    assign _5682 = _5666 ? _5672 : _5681;
    assign _5683 = _5682[0:0];
    assign _6259 = g_bitpos + _3662;
    assign _6260 = _2265 ? _6259 : _6257;
    assign _6261 = _2252 ? _6260 : _6257;
    assign _6262 = _2230 ? _6261 : _6257;
    assign _6263 = _4015 ? _6257 : _6262;
    assign _6253 = g_bitpos + _3662;
    assign _6254 = g_data_left ? _6253 : g_bitpos;
    assign _6255 = _2229 ? g_bitpos : _6254;
    assign _6256 = _2305 ? _6255 : g_bitpos;
    assign _6257 = _2297 ? _6256 : g_bitpos;
    assign _6264 = _2216 ? _6263 : _6257;
    assign _6266 = _3967 ? _1299 : _6264;
    assign _256 = _6266;
    always @(posedge _377) begin
        if (_375)
            g_bitpos <= _1299;
        else
            g_bitpos <= _256;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5691 <= _5683;
        1:
            _5691 <= _5684;
        2:
            _5691 <= _5685;
        3:
            _5691 <= _5686;
        4:
            _5691 <= _5687;
        5:
            _5691 <= _5688;
        6:
            _5691 <= _5689;
        default:
            _5691 <= _5690;
        endcase
    end
    assign _5144 = _2021[7:7];
    assign _6277 = _324[0:0];
    assign _6278 = ~ _6277;
    assign _6273 = _1560[4:0];
    assign _6275 = _6273 == _3041;
    assign _6270 = _1560[5:5];
    assign _6272 = _6270 == _1291;
    assign _6276 = _6272 & _6275;
    assign _6279 = _6276 & _6278;
    assign _6280 = _6279 ? _1490 : _6269;
    assign _6281 = _4182 ? _6280 : _6269;
    assign _257 = _6281;
    always @(posedge _377) begin
        if (_375)
            _6269 <= _1512;
        else
            _6269 <= _257;
    end
    assign _6292 = _324[0:0];
    assign _6293 = ~ _6292;
    assign _6288 = _1560[4:0];
    assign _6290 = _6288 == _3047;
    assign _6285 = _1560[5:5];
    assign _6287 = _6285 == _1291;
    assign _6291 = _6287 & _6290;
    assign _6294 = _6291 & _6293;
    assign _6295 = _6294 ? _1490 : _6284;
    assign _6296 = _4182 ? _6295 : _6284;
    assign _258 = _6296;
    always @(posedge _377) begin
        if (_375)
            _6284 <= _1512;
        else
            _6284 <= _258;
    end
    assign _6307 = _324[0:0];
    assign _6308 = ~ _6307;
    assign _6303 = _1560[4:0];
    assign _6305 = _6303 == _3053;
    assign _6300 = _1560[5:5];
    assign _6302 = _6300 == _1291;
    assign _6306 = _6302 & _6305;
    assign _6309 = _6306 & _6308;
    assign _6310 = _6309 ? _1490 : _6299;
    assign _6311 = _4182 ? _6310 : _6299;
    assign _259 = _6311;
    always @(posedge _377) begin
        if (_375)
            _6299 <= _1512;
        else
            _6299 <= _259;
    end
    assign _6322 = _324[0:0];
    assign _6323 = ~ _6322;
    assign _6318 = _1560[4:0];
    assign _6320 = _6318 == _3059;
    assign _6315 = _1560[5:5];
    assign _6317 = _6315 == _1291;
    assign _6321 = _6317 & _6320;
    assign _6324 = _6321 & _6323;
    assign _6325 = _6324 ? _1490 : _6314;
    assign _6326 = _4182 ? _6325 : _6314;
    assign _260 = _6326;
    always @(posedge _377) begin
        if (_375)
            _6314 <= _1512;
        else
            _6314 <= _260;
    end
    assign _6487 = { _6314,
                     _6299,
                     _6284,
                     _6269 };
    assign _6480 = g_crc[30:0];
    assign _6482 = { _6480,
                     _1291 };
    assign _6473 = g_crc[31:31];
    assign _6474 = _4006 ^ _6473;
    assign _6476 = _6474 ? _6453 : _1479;
    assign _6470 = g_crc[30:0];
    assign _6472 = { _6470,
                     _1291 };
    assign _6477 = _6472 ^ _6476;
    assign _6334 = _324[0:0];
    assign _6335 = ~ _6334;
    assign _6330 = _1560[4:0];
    assign _6332 = _6330 == _3101;
    assign _6327 = _1560[5:5];
    assign _6329 = _6327 == _1291;
    assign _6333 = _6329 & _6332;
    assign _6336 = _6333 & _6335;
    assign _6337 = _6336 ? _1490 : _5854;
    assign _6338 = _4182 ? _6337 : _5854;
    assign _261 = _6338;
    always @(posedge _377) begin
        if (_375)
            _5854 <= _1512;
        else
            _5854 <= _261;
    end
    assign _5855 = _5854[5:0];
    assign _6466 = g_cnt[5:0];
    assign _6467 = _6466 < _5855;
    assign _6468 = ~ _6467;
    assign _6461 = g_cnt[15:6];
    assign _6463 = _6461 == _1303;
    assign _6464 = ~ _6463;
    assign _6346 = _324[0:0];
    assign _6347 = ~ _6346;
    assign _6342 = _1560[4:0];
    assign _6344 = _6342 == _3011;
    assign _6339 = _1560[5:5];
    assign _6341 = _6339 == _1291;
    assign _6345 = _6341 & _6344;
    assign _6348 = _6345 & _6347;
    assign _6349 = _6348 ? _1490 : _2260;
    assign _6350 = _4182 ? _6349 : _2260;
    assign _262 = _6350;
    always @(posedge _377) begin
        if (_375)
            _2260 <= _1512;
        else
            _2260 <= _262;
    end
    assign _5050 = _2260[6:6];
    assign _6460 = ~ _5050;
    assign _6465 = _6460 | _6464;
    assign _6469 = _6465 | _6468;
    assign _6478 = _6469 ? _6477 : _6459;
    assign _6479 = _2252 ? _6478 : _6459;
    assign _6361 = _324[0:0];
    assign _6362 = ~ _6361;
    assign _6357 = _1560[4:0];
    assign _6359 = _6357 == _3005;
    assign _6354 = _1560[5:5];
    assign _6356 = _6354 == _1291;
    assign _6360 = _6356 & _6359;
    assign _6363 = _6360 & _6362;
    assign _6364 = _6363 ? _1490 : _6353;
    assign _6365 = _4182 ? _6364 : _6353;
    assign _263 = _6365;
    always @(posedge _377) begin
        if (_375)
            _6353 <= _1512;
        else
            _6353 <= _263;
    end
    assign _6380 = _6353[5:0];
    assign _6375 = g_left - _5023;
    assign _6376 = _5139 ? _6375 : _6373;
    assign _6377 = _2230 ? _6376 : _6373;
    assign _6378 = _4015 ? _6373 : _6377;
    assign _6369 = g_left - _5023;
    assign _6370 = g_data_left ? g_left : _6369;
    assign _6371 = _2229 ? g_left : _6370;
    assign _6372 = _2305 ? _6371 : g_left;
    assign _6373 = _2297 ? _6372 : g_left;
    assign _6379 = _2216 ? _6378 : _6373;
    assign _6381 = _6367 ? _6380 : _6379;
    assign _6383 = _3967 ? _7796 : _6381;
    assign _264 = _6383;
    always @(posedge _377) begin
        if (_375)
            g_left <= _7796;
        else
            g_left <= _264;
    end
    assign _2303 = g_left == _7796;
    assign _2304 = ~ _2303;
    assign _5137 = ~ g_data_left;
    assign _5136 = _2216 & _2230;
    assign _5138 = _5136 & _5137;
    assign _5139 = _5138 & _2304;
    assign _6483 = _5139 ? _6482 : _6479;
    assign _2230 = ~ _2229;
    assign _6484 = _2230 ? _6483 : _6459;
    assign _6485 = _4015 ? _6459 : _6484;
    assign _6394 = _324[0:0];
    assign _6395 = ~ _6394;
    assign _6390 = _1560[4:0];
    assign _6392 = _6390 == _3017;
    assign _6387 = _1560[5:5];
    assign _6389 = _6387 == _1291;
    assign _6393 = _6389 & _6392;
    assign _6396 = _6393 & _6395;
    assign _6397 = _6396 ? _1490 : _6386;
    assign _6398 = _4182 ? _6397 : _6386;
    assign _265 = _6398;
    always @(posedge _377) begin
        if (_375)
            _6386 <= _1512;
        else
            _6386 <= _265;
    end
    assign _6409 = _324[0:0];
    assign _6410 = ~ _6409;
    assign _6405 = _1560[4:0];
    assign _6407 = _6405 == _3023;
    assign _6402 = _1560[5:5];
    assign _6404 = _6402 == _1291;
    assign _6408 = _6404 & _6407;
    assign _6411 = _6408 & _6410;
    assign _6412 = _6411 ? _1490 : _6401;
    assign _6413 = _4182 ? _6412 : _6401;
    assign _266 = _6413;
    always @(posedge _377) begin
        if (_375)
            _6401 <= _1512;
        else
            _6401 <= _266;
    end
    assign _6424 = _324[0:0];
    assign _6425 = ~ _6424;
    assign _6420 = _1560[4:0];
    assign _6422 = _6420 == _3029;
    assign _6417 = _1560[5:5];
    assign _6419 = _6417 == _1291;
    assign _6423 = _6419 & _6422;
    assign _6426 = _6423 & _6425;
    assign _6427 = _6426 ? _1490 : _6416;
    assign _6428 = _4182 ? _6427 : _6416;
    assign _267 = _6428;
    always @(posedge _377) begin
        if (_375)
            _6416 <= _1512;
        else
            _6416 <= _267;
    end
    assign _6439 = _324[0:0];
    assign _6440 = ~ _6439;
    assign _6435 = _1560[4:0];
    assign _6437 = _6435 == _3035;
    assign _6432 = _1560[5:5];
    assign _6434 = _6432 == _1291;
    assign _6438 = _6434 & _6437;
    assign _6441 = _6438 & _6440;
    assign _6442 = _6441 ? _1490 : _6431;
    assign _6443 = _4182 ? _6442 : _6431;
    assign _268 = _6443;
    always @(posedge _377) begin
        if (_375)
            _6431 <= _1512;
        else
            _6431 <= _268;
    end
    assign _6453 = { _6431,
                     _6416,
                     _6401,
                     _6386 };
    assign _6450 = g_crc[31:31];
    assign _6451 = _5693 ^ _6450;
    assign _6454 = _6451 ? _6453 : _1479;
    assign _6447 = g_crc[30:0];
    assign _6449 = { _6447,
                     _1291 };
    assign _6455 = _6449 ^ _6454;
    assign _6444 = g_crc[30:0];
    assign _6446 = { _6444,
                     _1291 };
    assign _6456 = g_data_left ? _6455 : _6446;
    assign _6457 = _2229 ? g_crc : _6456;
    assign _6458 = _2305 ? _6457 : g_crc;
    assign _6459 = _2297 ? _6458 : g_crc;
    assign _6486 = _2216 ? _6485 : _6459;
    assign _6488 = _3967 ? _6487 : _6486;
    assign _6490 = _3724 ? _1479 : _6488;
    assign _269 = _6490;
    always @(posedge _377) begin
        if (_375)
            g_crc <= _1479;
        else
            g_crc <= _269;
    end
    assign _5143 = g_crc[31:31];
    assign _5145 = _5143 ^ _5144;
    assign _5692 = g_data_left ? _5691 : _5145;
    assign _5693 = _2229 ? _4012 : _5692;
    assign _6491 = _2305 ? _5693 : g_last;
    assign _6492 = _2297 ? _6491 : g_last;
    assign _6494 = _2216 ? _6493 : _6492;
    assign _6496 = _3967 ? _3939 : _6494;
    assign _270 = _6496;
    always @(posedge _377) begin
        if (_375)
            g_last <= vdd;
        else
            g_last <= _270;
    end
    assign _4011 = ~ g_last;
    assign _4008 = _2220 == _1503;
    assign _4012 = _4008 ? _4011 : gnd;
    assign _6498 = _2050 == _1503;
    assign _6499 = _6498 ? _2040 : g_prev;
    assign _6500 = _2216 ? _6499 : g_prev;
    assign _6502 = _3967 ? _3939 : _6500;
    assign _271 = _6502;
    always @(posedge _377) begin
        if (_375)
            g_prev <= vdd;
        else
            g_prev <= _271;
    end
    assign _4005 = _2040 == g_prev;
    assign _6503 = _2143 ? _2040 : _4001;
    assign _6504 = _2216 ? _4001 : _6503;
    assign _272 = _6504;
    always @(posedge _377) begin
        if (_375)
            _4001 <= _1291;
        else
            _4001 <= _272;
    end
    assign _3997 = ~ _2143;
    assign _6506 = _2143 ? _3939 : _3995;
    assign _6508 = _2216 ? _1291 : _6506;
    assign _6510 = _3967 ? _1291 : _6508;
    assign _273 = _6510;
    always @(posedge _377) begin
        if (_375)
            _3995 <= _1291;
        else
            _3995 <= _273;
    end
    assign _3991 = ~ _2024;
    assign _3992 = _2052 & _3991;
    assign _3996 = _3992 & _3995;
    assign _3998 = _3996 & _3997;
    assign _4002 = _3998 ? _4001 : _2040;
    assign _3990 = _2050 == _1503;
    assign _4006 = _3990 ? _4005 : _4002;
    assign _4013 = _4006 == _4012;
    assign _4014 = ~ _4013;
    assign _4015 = _2229 & _4014;
    assign _6521 = _4015 ? _6516 : _6520;
    assign _6512 = g_cnt + _7379;
    assign _6513 = g_data_left ? _6512 : g_cnt;
    assign _6514 = _2229 ? g_cnt : _6513;
    assign _6515 = _2305 ? _6514 : g_cnt;
    assign _6516 = _2297 ? _6515 : g_cnt;
    assign _6522 = _2216 ? _6521 : _6516;
    assign _6524 = _3967 ? _1403 : _6522;
    assign _274 = _6524;
    always @(posedge _377) begin
        if (_375)
            g_cnt <= _1403;
        else
            g_cnt <= _274;
    end
    assign g_data_left = g_cnt < _2250;
    assign _2298 = _2229 | g_data_left;
    assign _2305 = _2298 | _2304;
    assign _6541 = _2305 ? _6540 : g_run;
    assign _6542 = _2297 ? _6541 : g_run;
    assign _6560 = _2216 ? _6559 : _6542;
    assign _6562 = _3967 ? _1299 : _6560;
    assign _275 = _6562;
    always @(posedge _377) begin
        if (_375)
            g_run <= _1299;
        else
            g_run <= _275;
    end
    assign _2228 = g_run == _2227;
    assign _6570 = _324[0:0];
    assign _6571 = ~ _6570;
    assign _6566 = _1560[4:0];
    assign _6568 = _6566 == _2999;
    assign _6563 = _1560[5:5];
    assign _6565 = _6563 == _1291;
    assign _6569 = _6565 & _6568;
    assign _6572 = _6569 & _6571;
    assign _6573 = _6572 ? _1490 : _2219;
    assign _6574 = _4182 ? _6573 : _2219;
    assign _276 = _6574;
    always @(posedge _377) begin
        if (_375)
            _2219 <= _1512;
        else
            _2219 <= _276;
    end
    assign _2220 = _2219[1:0];
    assign _2222 = _2220 == _2814;
    assign _2223 = ~ _2222;
    assign _2229 = _2223 & _2228;
    assign _3902 = ~ _2229;
    assign _3903 = _3902 & g_data_left;
    assign _3906 = _3903 & _3905;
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
    assign _3907 = _2297 & _3906;
    assign _3913 = _3907 & _3912;
    assign _6575 = ~ _2022;
    assign _6576 = _2281 & _6575;
    assign _6577 = _6576 & _3913;
    assign _6581 = _6577 ? _1291 : _6579;
    assign _5438 = _322 == _3662;
    assign _6583 = _5438 ? _1291 : _6581;
    assign _5434 = _322 == _3680;
    assign _5432 = _322 == _3668;
    assign _5435 = _5432 | _5434;
    assign _5436 = _5435 | _2595;
    assign _6585 = _5436 ? _1291 : _6583;
    assign _277 = _6585;
    always @(posedge _377) begin
        if (_375)
            _2474 <= _1291;
        else
            _2474 <= _277;
    end
    assign _6587 = _2474 | _6586;
    assign _278 = _6587;
    assign _2282 = ~ _2022;
    assign _2283 = _2281 & _2282;
    assign _2284 = _2049 & _2283;
    assign _2285 = _2284 & _278;
    assign _5736 = _2049 & _2047;
    assign _5735 = _2018 | _815;
    assign _5737 = _5735 | _5736;
    assign _5738 = _5737 | _2285;
    assign _5740 = _5738 & _5739;
    assign _6598 = _5740 ? _6597 : g_ph;
    assign _6600 = _3967 ? _1403 : _6598;
    assign _279 = _6600;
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
    assign _6601 = _2160 | _2167;
    assign _6602 = _2143 & _6601;
    assign _6607 = _6602 ? _6606 : _6605;
    assign _6609 = _3967 ? _1291 : _6607;
    assign _280 = _6609;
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
    assign _6617 = _324[0:0];
    assign _6618 = ~ _6617;
    assign _6613 = _1560[4:0];
    assign _6615 = _6613 == _2969;
    assign _6610 = _1560[5:5];
    assign _6612 = _6610 == _1291;
    assign _6616 = _6612 & _6615;
    assign _6619 = _6616 & _6618;
    assign _6620 = _6619 ? _1490 : _2066;
    assign _6621 = _4182 ? _6620 : _2066;
    assign _281 = _6621;
    always @(posedge _377) begin
        if (_375)
            _2066 <= _1512;
        else
            _2066 <= _281;
    end
    assign _6629 = _324[0:0];
    assign _6630 = ~ _6629;
    assign _6625 = _1560[4:0];
    assign _6627 = _6625 == _2975;
    assign _6622 = _1560[5:5];
    assign _6624 = _6622 == _1291;
    assign _6628 = _6624 & _6627;
    assign _6631 = _6628 & _6630;
    assign _6632 = _6631 ? _1490 : _2063;
    assign _6633 = _4182 ? _6632 : _2063;
    assign _282 = _6633;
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
                     _2814 };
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
    assign _6641 = _324[0:0];
    assign _6642 = ~ _6641;
    assign _6637 = _1560[4:0];
    assign _6639 = _6637 == _2993;
    assign _6634 = _1560[5:5];
    assign _6636 = _6634 == _1291;
    assign _6640 = _6636 & _6639;
    assign _6643 = _6640 & _6642;
    assign _6644 = _6643 ? _1490 : _2027;
    assign _6645 = _4182 ? _6644 : _2027;
    assign _283 = _6645;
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
    assign _3975 = _2050 == _1504;
    assign _3976 = ~ _3975;
    assign _2024 = _2021[1:1];
    assign _3972 = ~ _2024;
    assign _3970 = _2021[6:6];
    assign _6653 = _324[0:0];
    assign _6654 = ~ _6653;
    assign _6649 = _1560[4:0];
    assign _6651 = _6649 == _2987;
    assign _6646 = _1560[5:5];
    assign _6648 = _6646 == _1291;
    assign _6652 = _6648 & _6651;
    assign _6655 = _6652 & _6654;
    assign _6656 = _6655 ? _1490 : _2021;
    assign _6657 = _4182 ? _6656 : _2021;
    assign _284 = _6657;
    always @(posedge _377) begin
        if (_375)
            _2021 <= _1512;
        else
            _2021 <= _284;
    end
    assign _2022 = _2021[0:0];
    assign _3968 = ~ _2022;
    assign _3969 = _2018 & _3968;
    assign _3971 = _3969 & _3970;
    assign _3973 = _3971 & _3972;
    assign _3977 = _3973 & _3976;
    assign _3978 = _3977 & _2215;
    assign _3981 = _3978 & _3980;
    assign _6667 = _3981 ? _2814 : _6665;
    assign _6719 = _2216 ? _6718 : _6667;
    assign _2276 = _322 == _3668;
    assign _6721 = _2276 ? _2814 : _6719;
    assign _6367 = _322 == _3674;
    assign _6728 = _6367 ? _6727 : _6721;
    assign _3967 = _322 == _3662;
    assign _6735 = _3967 ? _6734 : _6728;
    assign _3723 = _322 == _3680;
    assign _3724 = _3723 | _2595;
    assign _6737 = _3724 ? _2814 : _6735;
    assign _285 = _6737;
    always @(posedge _377) begin
        if (_375)
            g_mode <= _2814;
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
    assign _3716 = _2323 & _3715;
    assign _5240 = _3716 | _3759;
    assign _6739 = _3861 == _2448;
    assign _6740 = _6739 ? _1490 : _1423;
    assign _6741 = _3859 ? _6740 : _1423;
    assign _286 = _6741;
    always @(posedge _377) begin
        if (_375)
            _1423 <= _1512;
        else
            _1423 <= _286;
    end
    assign _3717 = _1423[3:3];
    assign _5241 = _3717 & _5240;
    assign _287 = _5241;
    assign _4494 = _287 | _4493;
    assign _4496 = _4494 & _4495;
    assign _6742 = _4496 ^ _6234;
    assign _6748 = _6742 ? _6747 : _288;
    always @(posedge _377) begin
        if (_375)
            _6751 <= _7796;
        else
            _6751 <= _6748;
    end
    assign _288 = _6751;
    assign f_tx_empty = _288 == _7796;
    assign _3924 = ~ _1625;
    assign _3925 = _1887 & _3924;
    assign _3927 = _3925 ? _3926 : f_tx_empty;
    assign _5451 = _3927 ? _1510 : _5449;
    assign _6758 = g_byte_0[7:1];
    assign _6759 = { _4063,
                     _6758 };
    assign _6756 = g_byte_0[6:0];
    assign _6757 = { _6756,
                     _4063 };
    assign _6760 = _5446 ? _6759 : _6757;
    assign _6761 = _1871 ? _6760 : _6755;
    assign _6762 = _1858 ? _6761 : _6755;
    assign _6763 = _1836 ? _6762 : _6755;
    assign _6764 = _4072 ? _6755 : _6763;
    assign _6752 = g_data_left_0 ? _5452 : g_byte_0;
    assign _6753 = _1835 ? g_byte_0 : _6752;
    assign _6754 = _1911 ? _6753 : g_byte_0;
    assign _6755 = _1903 ? _6754 : g_byte_0;
    assign _6765 = _1822 ? _6764 : _6755;
    assign _289 = _6765;
    always @(posedge _377) begin
        if (_375)
            g_byte_0 <= _1512;
        else
            g_byte_0 <= _289;
    end
    assign _5452 = _3922 ? _5451 : g_byte_0;
    assign _5453 = _5452[0:0];
    assign _5461 = { _5453,
                     _5454,
                     _5455,
                     _5456,
                     _5457,
                     _5458,
                     _5459,
                     _5460 };
    assign _5446 = _1624[5:5];
    assign _5462 = _5446 ? _5452 : _5461;
    assign _5463 = _5462[0:0];
    assign _6773 = g_bitpos_0 + _3662;
    assign _1867 = _1866[5:0];
    assign _1863 = g_cnt_0[5:0];
    assign _1868 = _1863 < _1867;
    assign _1869 = ~ _1868;
    assign _1859 = g_cnt_0[15:6];
    assign _1861 = _1859 == _1303;
    assign _1862 = ~ _1861;
    assign _1870 = _1862 | _1869;
    assign _1871 = _1858 & _1870;
    assign _6774 = _1871 ? _6773 : _6771;
    assign _6775 = _1858 ? _6774 : _6771;
    assign _6776 = _1836 ? _6775 : _6771;
    assign _6777 = _4072 ? _6771 : _6776;
    assign _6767 = g_bitpos_0 + _3662;
    assign _6768 = g_data_left_0 ? _6767 : g_bitpos_0;
    assign _6769 = _1835 ? g_bitpos_0 : _6768;
    assign _6770 = _1911 ? _6769 : g_bitpos_0;
    assign _6771 = _1903 ? _6770 : g_bitpos_0;
    assign _6778 = _1822 ? _6777 : _6771;
    assign _6780 = _4024 ? _1299 : _6778;
    assign _290 = _6780;
    always @(posedge _377) begin
        if (_375)
            g_bitpos_0 <= _1299;
        else
            g_bitpos_0 <= _290;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5471 <= _5463;
        1:
            _5471 <= _5464;
        2:
            _5471 <= _5465;
        3:
            _5471 <= _5466;
        4:
            _5471 <= _5467;
        5:
            _5471 <= _5468;
        6:
            _5471 <= _5469;
        default:
            _5471 <= _5470;
        endcase
    end
    assign _5004 = _1624[7:7];
    assign _6791 = _324[1:1];
    assign _6792 = ~ _6791;
    assign _6787 = _1560[4:0];
    assign _6789 = _6787 == _3041;
    assign _6784 = _1560[5:5];
    assign _6786 = _6784 == _3939;
    assign _6790 = _6786 & _6789;
    assign _6793 = _6790 & _6792;
    assign _6794 = _6793 ? _1490 : _6783;
    assign _6795 = _4182 ? _6794 : _6783;
    assign _291 = _6795;
    always @(posedge _377) begin
        if (_375)
            _6783 <= _1512;
        else
            _6783 <= _291;
    end
    assign _6806 = _324[1:1];
    assign _6807 = ~ _6806;
    assign _6802 = _1560[4:0];
    assign _6804 = _6802 == _3047;
    assign _6799 = _1560[5:5];
    assign _6801 = _6799 == _3939;
    assign _6805 = _6801 & _6804;
    assign _6808 = _6805 & _6807;
    assign _6809 = _6808 ? _1490 : _6798;
    assign _6810 = _4182 ? _6809 : _6798;
    assign _292 = _6810;
    always @(posedge _377) begin
        if (_375)
            _6798 <= _1512;
        else
            _6798 <= _292;
    end
    assign _6821 = _324[1:1];
    assign _6822 = ~ _6821;
    assign _6817 = _1560[4:0];
    assign _6819 = _6817 == _3053;
    assign _6814 = _1560[5:5];
    assign _6816 = _6814 == _3939;
    assign _6820 = _6816 & _6819;
    assign _6823 = _6820 & _6822;
    assign _6824 = _6823 ? _1490 : _6813;
    assign _6825 = _4182 ? _6824 : _6813;
    assign _293 = _6825;
    always @(posedge _377) begin
        if (_375)
            _6813 <= _1512;
        else
            _6813 <= _293;
    end
    assign _6836 = _324[1:1];
    assign _6837 = ~ _6836;
    assign _6832 = _1560[4:0];
    assign _6834 = _6832 == _3059;
    assign _6829 = _1560[5:5];
    assign _6831 = _6829 == _3939;
    assign _6835 = _6831 & _6834;
    assign _6838 = _6835 & _6837;
    assign _6839 = _6838 ? _1490 : _6828;
    assign _6840 = _4182 ? _6839 : _6828;
    assign _294 = _6840;
    always @(posedge _377) begin
        if (_375)
            _6828 <= _1512;
        else
            _6828 <= _294;
    end
    assign _7001 = { _6828,
                     _6813,
                     _6798,
                     _6783 };
    assign _6994 = g_crc_0[30:0];
    assign _6996 = { _6994,
                     _1291 };
    assign _6987 = g_crc_0[31:31];
    assign _6988 = _4063 ^ _6987;
    assign _6990 = _6988 ? _6967 : _1479;
    assign _6984 = g_crc_0[30:0];
    assign _6986 = { _6984,
                     _1291 };
    assign _6991 = _6986 ^ _6990;
    assign _6848 = _324[1:1];
    assign _6849 = ~ _6848;
    assign _6844 = _1560[4:0];
    assign _6846 = _6844 == _3101;
    assign _6841 = _1560[5:5];
    assign _6843 = _6841 == _3939;
    assign _6847 = _6843 & _6846;
    assign _6850 = _6847 & _6849;
    assign _6851 = _6850 ? _1490 : _5634;
    assign _6852 = _4182 ? _6851 : _5634;
    assign _295 = _6852;
    always @(posedge _377) begin
        if (_375)
            _5634 <= _1512;
        else
            _5634 <= _295;
    end
    assign _5635 = _5634[5:0];
    assign _6980 = g_cnt_0[5:0];
    assign _6981 = _6980 < _5635;
    assign _6982 = ~ _6981;
    assign _6975 = g_cnt_0[15:6];
    assign _6977 = _6975 == _1303;
    assign _6978 = ~ _6977;
    assign _6860 = _324[1:1];
    assign _6861 = ~ _6860;
    assign _6856 = _1560[4:0];
    assign _6858 = _6856 == _3011;
    assign _6853 = _1560[5:5];
    assign _6855 = _6853 == _3939;
    assign _6859 = _6855 & _6858;
    assign _6862 = _6859 & _6861;
    assign _6863 = _6862 ? _1490 : _1866;
    assign _6864 = _4182 ? _6863 : _1866;
    assign _296 = _6864;
    always @(posedge _377) begin
        if (_375)
            _1866 <= _1512;
        else
            _1866 <= _296;
    end
    assign _4904 = _1866[6:6];
    assign _6974 = ~ _4904;
    assign _6979 = _6974 | _6978;
    assign _6983 = _6979 | _6982;
    assign _6992 = _6983 ? _6991 : _6973;
    assign _1837 = _1822 & _1836;
    assign _1858 = _1837 & g_data_left_0;
    assign _6993 = _1858 ? _6992 : _6973;
    assign _6875 = _324[1:1];
    assign _6876 = ~ _6875;
    assign _6871 = _1560[4:0];
    assign _6873 = _6871 == _3005;
    assign _6868 = _1560[5:5];
    assign _6870 = _6868 == _3939;
    assign _6874 = _6870 & _6873;
    assign _6877 = _6874 & _6876;
    assign _6878 = _6877 ? _1490 : _6867;
    assign _6879 = _4182 ? _6878 : _6867;
    assign _297 = _6879;
    always @(posedge _377) begin
        if (_375)
            _6867 <= _1512;
        else
            _6867 <= _297;
    end
    assign _6894 = _6867[5:0];
    assign _6889 = g_left_0 - _5023;
    assign _6890 = _4999 ? _6889 : _6887;
    assign _6891 = _1836 ? _6890 : _6887;
    assign _6892 = _4072 ? _6887 : _6891;
    assign _6883 = g_left_0 - _5023;
    assign _6884 = g_data_left_0 ? g_left_0 : _6883;
    assign _6885 = _1835 ? g_left_0 : _6884;
    assign _6886 = _1911 ? _6885 : g_left_0;
    assign _6887 = _1903 ? _6886 : g_left_0;
    assign _6893 = _1822 ? _6892 : _6887;
    assign _6895 = _6881 ? _6894 : _6893;
    assign _6897 = _4024 ? _7796 : _6895;
    assign _298 = _6897;
    always @(posedge _377) begin
        if (_375)
            g_left_0 <= _7796;
        else
            g_left_0 <= _298;
    end
    assign _1909 = g_left_0 == _7796;
    assign _1910 = ~ _1909;
    assign _4997 = ~ g_data_left_0;
    assign _4996 = _1822 & _1836;
    assign _4998 = _4996 & _4997;
    assign _4999 = _4998 & _1910;
    assign _6997 = _4999 ? _6996 : _6993;
    assign _1836 = ~ _1835;
    assign _6998 = _1836 ? _6997 : _6973;
    assign _6999 = _4072 ? _6973 : _6998;
    assign _6908 = _324[1:1];
    assign _6909 = ~ _6908;
    assign _6904 = _1560[4:0];
    assign _6906 = _6904 == _3017;
    assign _6901 = _1560[5:5];
    assign _6903 = _6901 == _3939;
    assign _6907 = _6903 & _6906;
    assign _6910 = _6907 & _6909;
    assign _6911 = _6910 ? _1490 : _6900;
    assign _6912 = _4182 ? _6911 : _6900;
    assign _299 = _6912;
    always @(posedge _377) begin
        if (_375)
            _6900 <= _1512;
        else
            _6900 <= _299;
    end
    assign _6923 = _324[1:1];
    assign _6924 = ~ _6923;
    assign _6919 = _1560[4:0];
    assign _6921 = _6919 == _3023;
    assign _6916 = _1560[5:5];
    assign _6918 = _6916 == _3939;
    assign _6922 = _6918 & _6921;
    assign _6925 = _6922 & _6924;
    assign _6926 = _6925 ? _1490 : _6915;
    assign _6927 = _4182 ? _6926 : _6915;
    assign _300 = _6927;
    always @(posedge _377) begin
        if (_375)
            _6915 <= _1512;
        else
            _6915 <= _300;
    end
    assign _6938 = _324[1:1];
    assign _6939 = ~ _6938;
    assign _6934 = _1560[4:0];
    assign _6936 = _6934 == _3029;
    assign _6931 = _1560[5:5];
    assign _6933 = _6931 == _3939;
    assign _6937 = _6933 & _6936;
    assign _6940 = _6937 & _6939;
    assign _6941 = _6940 ? _1490 : _6930;
    assign _6942 = _4182 ? _6941 : _6930;
    assign _301 = _6942;
    always @(posedge _377) begin
        if (_375)
            _6930 <= _1512;
        else
            _6930 <= _301;
    end
    assign _6953 = _324[1:1];
    assign _6954 = ~ _6953;
    assign _6949 = _1560[4:0];
    assign _6951 = _6949 == _3035;
    assign _6946 = _1560[5:5];
    assign _6948 = _6946 == _3939;
    assign _6952 = _6948 & _6951;
    assign _6955 = _6952 & _6954;
    assign _6956 = _6955 ? _1490 : _6945;
    assign _6957 = _4182 ? _6956 : _6945;
    assign _302 = _6957;
    always @(posedge _377) begin
        if (_375)
            _6945 <= _1512;
        else
            _6945 <= _302;
    end
    assign _6967 = { _6945,
                     _6930,
                     _6915,
                     _6900 };
    assign _6964 = g_crc_0[31:31];
    assign _6965 = _5473 ^ _6964;
    assign _6968 = _6965 ? _6967 : _1479;
    assign _6961 = g_crc_0[30:0];
    assign _6963 = { _6961,
                     _1291 };
    assign _6969 = _6963 ^ _6968;
    assign _6958 = g_crc_0[30:0];
    assign _6960 = { _6958,
                     _1291 };
    assign _6970 = g_data_left_0 ? _6969 : _6960;
    assign _6971 = _1835 ? g_crc_0 : _6970;
    assign _6972 = _1911 ? _6971 : g_crc_0;
    assign _6973 = _1903 ? _6972 : g_crc_0;
    assign _7000 = _1822 ? _6999 : _6973;
    assign _7002 = _4024 ? _7001 : _7000;
    assign _7004 = _3766 ? _1479 : _7002;
    assign _303 = _7004;
    always @(posedge _377) begin
        if (_375)
            g_crc_0 <= _1479;
        else
            g_crc_0 <= _303;
    end
    assign _5003 = g_crc_0[31:31];
    assign _5005 = _5003 ^ _5004;
    assign _5472 = g_data_left_0 ? _5471 : _5005;
    assign _5473 = _1835 ? _4069 : _5472;
    assign _7005 = _1911 ? _5473 : g_last_0;
    assign _7006 = _1903 ? _7005 : g_last_0;
    assign _7008 = _1822 ? _7007 : _7006;
    assign _7010 = _4024 ? _3939 : _7008;
    assign _304 = _7010;
    always @(posedge _377) begin
        if (_375)
            g_last_0 <= vdd;
        else
            g_last_0 <= _304;
    end
    assign _4068 = ~ g_last_0;
    assign _4065 = _1826 == _1503;
    assign _4069 = _4065 ? _4068 : gnd;
    assign _7012 = _1653 == _1503;
    assign _7013 = _7012 ? _1643 : g_prev_0;
    assign _7014 = _1822 ? _7013 : g_prev_0;
    assign _7016 = _4024 ? _3939 : _7014;
    assign _305 = _7016;
    always @(posedge _377) begin
        if (_375)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _305;
    end
    assign _4062 = _1643 == g_prev_0;
    assign _7017 = _1749 ? _1643 : _4058;
    assign _7018 = _1822 ? _4058 : _7017;
    assign _306 = _7018;
    always @(posedge _377) begin
        if (_375)
            _4058 <= _1291;
        else
            _4058 <= _306;
    end
    assign _4054 = ~ _1749;
    assign _7020 = _1749 ? _3939 : _4052;
    assign _7022 = _1822 ? _1291 : _7020;
    assign _7024 = _4024 ? _1291 : _7022;
    assign _307 = _7024;
    always @(posedge _377) begin
        if (_375)
            _4052 <= _1291;
        else
            _4052 <= _307;
    end
    assign _4048 = ~ _1627;
    assign _4049 = _1655 & _4048;
    assign _4053 = _4049 & _4052;
    assign _4055 = _4053 & _4054;
    assign _4059 = _4055 ? _4058 : _1643;
    assign _4047 = _1653 == _1503;
    assign _4063 = _4047 ? _4062 : _4059;
    assign _4070 = _4063 == _4069;
    assign _4071 = ~ _4070;
    assign _4072 = _1835 & _4071;
    assign _7035 = _4072 ? _7030 : _7034;
    assign _7026 = g_cnt_0 + _7379;
    assign _7027 = g_data_left_0 ? _7026 : g_cnt_0;
    assign _7028 = _1835 ? g_cnt_0 : _7027;
    assign _7029 = _1911 ? _7028 : g_cnt_0;
    assign _7030 = _1903 ? _7029 : g_cnt_0;
    assign _7036 = _1822 ? _7035 : _7030;
    assign _7038 = _4024 ? _1403 : _7036;
    assign _308 = _7038;
    always @(posedge _377) begin
        if (_375)
            g_cnt_0 <= _1403;
        else
            g_cnt_0 <= _308;
    end
    assign g_data_left_0 = g_cnt_0 < _1856;
    assign _1904 = _1835 | g_data_left_0;
    assign _1911 = _1904 | _1910;
    assign _7055 = _1911 ? _7054 : g_run_0;
    assign _7056 = _1903 ? _7055 : g_run_0;
    assign _7074 = _1822 ? _7073 : _7056;
    assign _7076 = _4024 ? _1299 : _7074;
    assign _309 = _7076;
    always @(posedge _377) begin
        if (_375)
            g_run_0 <= _1299;
        else
            g_run_0 <= _309;
    end
    assign _1834 = g_run_0 == _1833;
    assign _7084 = _324[1:1];
    assign _7085 = ~ _7084;
    assign _7080 = _1560[4:0];
    assign _7082 = _7080 == _2999;
    assign _7077 = _1560[5:5];
    assign _7079 = _7077 == _3939;
    assign _7083 = _7079 & _7082;
    assign _7086 = _7083 & _7085;
    assign _7087 = _7086 ? _1490 : _1825;
    assign _7088 = _4182 ? _7087 : _1825;
    assign _310 = _7088;
    always @(posedge _377) begin
        if (_375)
            _1825 <= _1512;
        else
            _1825 <= _310;
    end
    assign _1826 = _1825[1:0];
    assign _1828 = _1826 == _2814;
    assign _1829 = ~ _1828;
    assign _1835 = _1829 & _1834;
    assign _3918 = ~ _1835;
    assign _3919 = _3918 & g_data_left_0;
    assign _3922 = _3919 & _3921;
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
    assign _3923 = _1903 & _3922;
    assign _3929 = _3923 & _3928;
    assign _7089 = ~ _1625;
    assign _7090 = _1887 & _7089;
    assign _7091 = _7090 & _3929;
    assign _7095 = _7091 ? _1291 : _7093;
    assign _6000 = _322 == _3686;
    assign _7097 = _6000 ? _1291 : _7095;
    assign _6013 = _322 == _3680;
    assign _6011 = _322 == _3692;
    assign _6014 = _6011 | _6013;
    assign _6015 = _6014 | _2595;
    assign _7099 = _6015 ? _1291 : _7097;
    assign _311 = _7099;
    always @(posedge _377) begin
        if (_375)
            _2500 <= _1291;
        else
            _2500 <= _311;
    end
    assign _7101 = _2500 | _7100;
    assign _312 = _7101;
    assign _1888 = ~ _1625;
    assign _7109 = _324[1:1];
    assign _7110 = ~ _7109;
    assign _7105 = _1560[4:0];
    assign _7107 = _7105 == _3131;
    assign _7102 = _1560[5:5];
    assign _7104 = _7102 == _3939;
    assign _7108 = _7104 & _7107;
    assign _7111 = _7108 & _7110;
    assign _7112 = _7111 ? _1490 : _1886;
    assign _7113 = _4182 ? _7112 : _1886;
    assign _313 = _7113;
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
    assign _5516 = _1652 & _1650;
    assign _5515 = _1621 | _829;
    assign _5517 = _5515 | _5516;
    assign _5518 = _5517 | _1891;
    assign _5520 = _5518 & _5519;
    assign _7124 = _5520 ? _7123 : g_ph_0;
    assign _7126 = _4024 ? _1403 : _7124;
    assign _314 = _7126;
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
    assign _7127 = _1766 | _1773;
    assign _7128 = _1749 & _7127;
    assign _7133 = _7128 ? _7132 : _7131;
    assign _7135 = _4024 ? _1291 : _7133;
    assign _317 = _7135;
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
    assign _7143 = _324[1:1];
    assign _7144 = ~ _7143;
    assign _7139 = _1560[4:0];
    assign _7141 = _7139 == _2969;
    assign _7136 = _1560[5:5];
    assign _7138 = _7136 == _3939;
    assign _7142 = _7138 & _7141;
    assign _7145 = _7142 & _7144;
    assign _7146 = _7145 ? _1490 : _1669;
    assign _7147 = _4182 ? _7146 : _1669;
    assign _318 = _7147;
    always @(posedge _377) begin
        if (_375)
            _1669 <= _1512;
        else
            _1669 <= _318;
    end
    assign _7155 = _324[1:1];
    assign _7156 = ~ _7155;
    assign _7151 = _1560[4:0];
    assign _7153 = _7151 == _2975;
    assign _7148 = _1560[5:5];
    assign _7150 = _7148 == _3939;
    assign _7154 = _7150 & _7153;
    assign _7157 = _7154 & _7156;
    assign _7158 = _7157 ? _1490 : _1666;
    assign _7159 = _4182 ? _7158 : _1666;
    assign _319 = _7159;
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
                     _2814 };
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
    assign _7167 = _324[1:1];
    assign _7168 = ~ _7167;
    assign _7163 = _1560[4:0];
    assign _7165 = _7163 == _2993;
    assign _7160 = _1560[5:5];
    assign _7162 = _7160 == _3939;
    assign _7166 = _7162 & _7165;
    assign _7169 = _7166 & _7168;
    assign _7170 = _7169 ? _1490 : _1630;
    assign _7171 = _4182 ? _7170 : _1630;
    assign _320 = _7171;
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
    assign _7179 = _324[1:1];
    assign _7180 = ~ _7179;
    assign _7175 = _1560[4:0];
    assign _7177 = _7175 == _2987;
    assign _7172 = _1560[5:5];
    assign _7174 = _7172 == _3939;
    assign _7178 = _7174 & _7177;
    assign _7181 = _7178 & _7180;
    assign _7182 = _7181 ? _1490 : _1624;
    assign _7183 = _4182 ? _7182 : _1624;
    assign _321 = _7183;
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
    assign _7249 = _1822 ? _7248 : _7197;
    assign _1882 = _322 == _3692;
    assign _7251 = _1882 ? _2814 : _7249;
    assign _6881 = _322 == _3698;
    assign _7258 = _6881 ? _7257 : _7251;
    assign _4024 = _322 == _3686;
    assign _7265 = _4024 ? _7264 : _7258;
    assign _2651 = _926[90:88];
    assign _2650 = _920[90:88];
    assign _2649 = _914[90:88];
    assign _2648 = _400[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _2648;
        1:
            f_w_tx_pin <= _2649;
        2:
            f_w_tx_pin <= _2650;
        default:
            f_w_tx_pin <= _2651;
        endcase
    end
    assign _2644 = _926[87:87];
    assign _2643 = _920[87:87];
    assign _2642 = _914[87:87];
    assign _2641 = _400[87:87];
    always @* begin
        case (f_winner)
        0:
            _2645 <= _2641;
        1:
            _2645 <= _2642;
        2:
            _2645 <= _2643;
        default:
            _2645 <= _2644;
        endcase
    end
    assign _7184 = ~ _2645;
    assign _7185 = _1420 & _7184;
    assign _7187 = _7185 ? f_w_tx_pin : _1299;
    assign _322 = _7187;
    assign _3765 = _322 == _3680;
    assign _3766 = _3765 | _2595;
    assign _7267 = _3766 ? _2814 : _7265;
    assign _323 = _7267;
    always @(posedge _377) begin
        if (_375)
            g_mode_0 <= _2814;
        else
            g_mode_0 <= _323;
    end
    assign _1652 = g_mode_0 == _1503;
    assign _2496 = _1652 | _1621;
    assign _7268 = { _2496,
                     _2470 };
    assign _324 = _7268;
    assign _7276 = _324[0:0];
    assign _7277 = ~ _7276;
    assign _7272 = _1560[4:0];
    assign _7274 = _7272 == _3131;
    assign _7269 = _1560[5:5];
    assign _7271 = _7269 == _1291;
    assign _7275 = _7271 & _7274;
    assign _7278 = _7275 & _7277;
    assign _7279 = _7278 ? _1490 : _2280;
    assign _4181 = _1474 == _3692;
    assign _4182 = _1473 & _4181;
    assign _7280 = _4182 ? _7279 : _2280;
    assign _325 = _7280;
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
    assign _7281 = f_pkt_g0 & _2484;
    assign _7283 = _7281 | _7282;
    assign _7285 = _7283 | _7284;
    assign _7287 = f_spec_we ? _1291 : _7285;
    assign _326 = _7287;
    always @(posedge _377) begin
        if (_375)
            _1938 <= _1291;
        else
            _1938 <= _326;
    end
    assign _2462 = ~ _1938;
    assign _7291 = f_pf_n + _3662;
    assign _7292 = _7289 ? _7291 : f_pf_n;
    assign _7294 = _4364 ? _1299 : _7292;
    assign _7295 = _5424 ? _1299 : _7294;
    assign _327 = _7295;
    always @(posedge _377) begin
        if (_375)
            f_pf_n <= _1299;
        else
            f_pf_n <= _327;
    end
    assign _1961 = f_pf_n[2:2];
    assign _1962 = ~ _1961;
    assign _1957 = f_beat_r < _3680;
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
    assign _2536 = _2535 & f_pf_on;
    assign _2539 = _2536 & _2538;
    assign _7289 = _2539 | _7288;
    assign _7297 = _4364 ? _1291 : _7289;
    assign _7298 = _5424 ? _1291 : _7297;
    assign _328 = _7298;
    always @(posedge _377) begin
        if (_375)
            f_pf_infl <= _1291;
        else
            f_pf_infl <= _328;
    end
    assign _7302 = f_pf_infl & _7301;
    assign _7303 = _7302 ? _350 : f_shadow0;
    assign _329 = _7303;
    always @(posedge _377) begin
        if (_375)
            f_shadow0 <= _1578;
        else
            f_shadow0 <= _329;
    end
    assign _2623 = f_shadow0[63:0];
    assign _5319 = _2623[26:24];
    assign _5318 = _519[26:24];
    assign _5320 = _1955 ? _5319 : _5318;
    assign _5316 = _926[93:91];
    assign _5315 = _920[93:91];
    assign _5314 = _914[93:91];
    assign _5313 = _400[93:91];
    always @* begin
        case (f_winner)
        0:
            _5317 <= _5313;
        1:
            _5317 <= _5314;
        2:
            _5317 <= _5315;
        default:
            _5317 <= _5316;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5320 : _5317;
    assign _7304 = f_a_rst[1:1];
    assign _7305 = f_act_en & _7304;
    assign _7315 = _7305 ? _7314 : _7312;
    assign _7317 = _2592 ? _1403 : _7315;
    assign _330 = _7317;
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
    assign _926 = f_rec[511:400];
    assign f_chgmask3 = _926[23:16];
    assign _920 = f_rec[399:288];
    assign f_chgmask2 = _920[23:16];
    assign f_chgmask0 = _400[23:16];
    always @* begin
        case (f_winner)
        0:
            _7324 <= f_chgmask0;
        1:
            _7324 <= f_chgmask1;
        2:
            _7324 <= f_chgmask2;
        default:
            _7324 <= f_chgmask3;
        endcase
    end
    assign _7325 = _1420 ? _7324 : _1512;
    assign _7326 = ~ _7325;
    assign f_watch = _519[57:50];
    assign _7321 = ~ f_watch;
    assign _7322 = f_changed_all & _7321;
    assign _7327 = _7322 & _7326;
    assign _7318 = _1944[0:0];
    assign _7319 = f_in_eval & _7318;
    assign _7328 = _7319 ? _7327 : _1512;
    always @(posedge _377) begin
        if (_375)
            _7331 <= _1512;
        else
            _7331 <= _7328;
    end
    assign f_kept = _7331;
    assign _429 = f_kept & _428;
    always @(posedge _377) begin
        if (_375)
            _423 <= _1512;
        else
            _423 <= _407;
    end
    assign f_chg_now = _407 ^ _423;
    assign _7333 = _384 == _1504;
    assign _7335 = _7333 ? _1512 : f_changed;
    assign _7332 = _384 == _1503;
    assign _7336 = _7332 ? f_changed_all : _7335;
    assign _7338 = _2592 ? _1512 : _7336;
    assign _332 = _7338;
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
    assign _914 = f_rec[287:176];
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
    assign f_winner = f_fire0 ? _2814 : _1233;
    always @* begin
        case (f_winner)
        0:
            _7348 <= _4318;
        1:
            _7348 <= _4322;
        2:
            _7348 <= _4327;
        default:
            _7348 <= _4332;
        endcase
    end
    assign _7349 = _7348 == _1432;
    assign _7350 = ~ _7349;
    assign _7351 = _7350 ? _7348 : _1432;
    assign _7342 = _2592 ? _2588 : _7341;
    assign _335 = _7342;
    always @(posedge _377) begin
        if (_375)
            _7341 <= _7796;
        else
            _7341 <= _335;
    end
    assign f_policy = _519[59:58];
    assign _7345 = f_policy == _1504;
    assign _7346 = _7345 ? _7341 : _1432;
    assign _7347 = f_viol_now ? _7346 : _1432;
    assign _7352 = _1420 ? _7351 : _7347;
    assign _7343 = _384 == _1504;
    assign _7353 = _7343 ? _7352 : _1432;
    assign _7354 = _2592 ? _2583 : _7353;
    assign _336 = _7354;
    always @(posedge _377) begin
        if (_375)
            _1432 <= _7796;
        else
            _1432 <= _336;
    end
    assign _4318 = _400[110:105];
    assign _4319 = _4318 == _1432;
    assign _4320 = ~ _4319;
    assign _4321 = f_valid0 & _4320;
    assign _4326 = _4321 | _4325;
    assign _4331 = _4326 | _4330;
    assign _4336 = _4331 | _4335;
    assign _4317 = f_in_eval & _1945;
    assign _4337 = _4317 & _4336;
    assign _4364 = _4337 & _4363;
    assign _7356 = _4364 ? _3939 : f_pf_on;
    assign _5422 = ~ _1955;
    assign _5423 = f_in_fetch & _5422;
    assign _5421 = _2592 | _2607;
    assign _5424 = _5421 | _5423;
    assign _7358 = _5424 ? _1291 : _7356;
    assign _337 = _7358;
    always @(posedge _377) begin
        if (_375)
            f_pf_on <= _1291;
        else
            f_pf_on <= _337;
    end
    assign _7371 = _1490[1:0];
    assign _7367 = _1560[3:0];
    assign _7369 = _7367 == _2388;
    assign _7364 = _1560[4:4];
    assign _7365 = ~ _7364;
    assign _7362 = _1560[5:5];
    assign _7360 = _1474 == _1299;
    assign _7361 = _1473 & _7360;
    assign _7363 = _7361 & _7362;
    assign _7366 = _7363 & _7365;
    assign _7370 = _7366 & _7369;
    assign _7372 = _7370 ? _7371 : _1944;
    assign _338 = _7372;
    always @(posedge _377) begin
        if (_375)
            _1944 <= _2814;
        else
            _1944 <= _338;
    end
    assign _1945 = _1944[1:1];
    assign _1940 = f_beat_r == _1299;
    assign _1941 = f_in_fetch & _1940;
    assign _1946 = _1941 & _1945;
    assign _1950 = _1946 & f_pf_on;
    assign _1955 = _1950 & _1954;
    assign _2607 = _1955 & _2606;
    assign _2597 = f_beat_r == _3680;
    assign _2598 = f_in_fetch & _2597;
    assign f_entry_now = _2598 | _2607;
    assign f_act_en = f_entry_now | _1420;
    assign _7374 = f_act_en & _7373;
    assign _7384 = _7374 ? _7383 : _7381;
    assign _7386 = _2592 ? _1403 : _7384;
    assign _339 = _7386;
    always @(posedge _377) begin
        if (_375)
            f_clk0 <= _1403;
        else
            f_clk0 <= _339;
    end
    assign _2850 = _519[33:32];
    always @* begin
        case (_2850)
        0:
            _2851 <= f_clk0;
        1:
            _2851 <= _443;
        2:
            _2851 <= _446;
        default:
            _2851 <= _446;
        endcase
    end
    assign _2849 = _519[49:34];
    assign _2852 = _2849 < _2851;
    assign _519 = f_rec[63:0];
    assign _2847 = _519[31:31];
    assign _2845 = ~ _1420;
    assign _2846 = f_in_eval & _2845;
    assign _2848 = _2846 & _2847;
    assign _2853 = _2848 & _2852;
    assign _2858 = _2853 & _2857;
    assign _2880 = _2858 | f_unexp_now;
    assign f_viol_now = _2880 | f_amb_now;
    assign _7392 = f_viol_now ? _7391 : f_beat_r;
    assign _7395 = _1420 ? _7394 : _7392;
    assign _7388 = _384 == _1504;
    assign _7396 = _7388 ? _7395 : f_beat_r;
    assign _7387 = _384 == _1503;
    assign _7401 = _7387 ? _7400 : _7396;
    assign _7403 = _2592 ? _1299 : _7401;
    assign _340 = _7403;
    always @(posedge _377) begin
        if (_375)
            f_beat_r <= _1299;
        else
            f_beat_r <= _340;
    end
    assign _458 = f_beat_r == _1299;
    assign f_in_fetch = _384 == _1503;
    assign _459 = f_in_fetch & _458;
    assign _7408 = _459 ? _470 : _7407;
    assign _7404 = _384 == _1503;
    assign _7409 = _7404 ? _7408 : _389;
    assign _341 = _7409;
    always @(posedge _377) begin
        if (_375)
            _389 <= _1578;
        else
            _389 <= _341;
    end
    assign f_rec = { _389,
                     _392,
                     _395,
                     _398 };
    assign _400 = f_rec[175:64];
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
    assign _7673 = _1420 ? _7672 : _7670;
    assign _7658 = _384 == _1562;
    assign _7660 = _7658 ? _2814 : _384;
    assign _7656 = _384 == _1504;
    assign _7674 = _7656 ? _7673 : _7660;
    assign _7655 = _384 == _1503;
    assign _7677 = _7655 ? _7676 : _7674;
    assign _7412 = _1490[1:1];
    assign _7411 = _3861 == _2453;
    assign _7413 = _7411 ? _7412 : _1291;
    assign _7414 = _3859 ? _7413 : _1291;
    assign _342 = _7414;
    always @(posedge _377) begin
        if (_375)
            _2595 <= _1291;
        else
            _2595 <= _342;
    end
    assign _7679 = _2595 ? _2814 : _7677;
    assign _7417 = _1490[5:0];
    assign _7416 = _3861 == _2438;
    assign _7418 = _7416 ? _7417 : _2588;
    assign _7419 = _3859 ? _7418 : _2588;
    assign _343 = _7419;
    always @(posedge _377) begin
        if (_375)
            _2588 <= _7796;
        else
            _2588 <= _343;
    end
    assign _2589 = { gnd,
                     _2588 };
    assign _2590 = _2589 < _1602;
    assign _7422 = _1490[5:0];
    assign _7421 = _3861 == _2443;
    assign _7423 = _7421 ? _7422 : _2583;
    assign _7424 = _3859 ? _7423 : _2583;
    assign _344 = _7424;
    always @(posedge _377) begin
        if (_375)
            _2583 <= _7796;
        else
            _2583 <= _344;
    end
    assign gnd = 1'b0;
    assign _2584 = { gnd,
                     _2583 };
    assign _2585 = _2584 < _1602;
    assign _2591 = _2585 & _2590;
    assign _7431 = _7430 ? _1490 : _7427;
    assign _7432 = _3950 ? _7431 : _7427;
    assign _345 = _7432;
    always @(posedge _377) begin
        if (_375)
            _7427 <= _1512;
        else
            _7427 <= _345;
    end
    assign _7439 = _7438 ? _1490 : _7435;
    assign _7440 = _3950 ? _7439 : _7435;
    assign _346 = _7440;
    always @(posedge _377) begin
        if (_375)
            _7435 <= _1512;
        else
            _7435 <= _346;
    end
    assign _7447 = _7446 ? _1490 : _7443;
    assign _7448 = _3950 ? _7447 : _7443;
    assign _347 = _7448;
    always @(posedge _377) begin
        if (_375)
            _7443 <= _1512;
        else
            _7443 <= _347;
    end
    assign _7455 = _7454 ? _1490 : _7451;
    assign _7456 = _3950 ? _7455 : _7451;
    assign _348 = _7456;
    always @(posedge _377) begin
        if (_375)
            _7451 <= _1512;
        else
            _7451 <= _348;
    end
    assign _7644 = { _7451,
                     _7443,
                     _7435,
                     _7427 };
    assign _7642 = 32'b11111111111111111111111111111111;
    assign _7571 = 32'b11101101101110001000001100100000;
    assign _7569 = _7563[31:1];
    assign _7570 = { _1291,
                     _7569 };
    assign _7572 = _7570 ^ _7571;
    assign _7566 = _7563[31:1];
    assign _7567 = { _1291,
                     _7566 };
    assign _7559 = _7553[31:1];
    assign _7560 = { _1291,
                     _7559 };
    assign _7562 = _7560 ^ _7571;
    assign _7556 = _7553[31:1];
    assign _7557 = { _1291,
                     _7556 };
    assign _7549 = _7543[31:1];
    assign _7550 = { _1291,
                     _7549 };
    assign _7552 = _7550 ^ _7571;
    assign _7546 = _7543[31:1];
    assign _7547 = { _1291,
                     _7546 };
    assign _7539 = _7533[31:1];
    assign _7540 = { _1291,
                     _7539 };
    assign _7542 = _7540 ^ _7571;
    assign _7536 = _7533[31:1];
    assign _7537 = { _1291,
                     _7536 };
    assign _7529 = _7523[31:1];
    assign _7530 = { _1291,
                     _7529 };
    assign _7532 = _7530 ^ _7571;
    assign _7526 = _7523[31:1];
    assign _7527 = { _1291,
                     _7526 };
    assign _7519 = _7513[31:1];
    assign _7520 = { _1291,
                     _7519 };
    assign _7522 = _7520 ^ _7571;
    assign _7516 = _7513[31:1];
    assign _7517 = { _1291,
                     _7516 };
    assign _7509 = _7503[31:1];
    assign _7510 = { _1291,
                     _7509 };
    assign _7512 = _7510 ^ _7571;
    assign _7506 = _7503[31:1];
    assign _7507 = { _1291,
                     _7506 };
    assign _7499 = _7493[31:1];
    assign _7500 = { _1291,
                     _7499 };
    assign _7502 = _7500 ^ _7571;
    assign _7496 = _7493[31:1];
    assign _7497 = { _1291,
                     _7496 };
    assign _7490 = _350[127:120];
    assign _7489 = _350[119:112];
    assign _7488 = _350[111:104];
    assign _7487 = _350[103:96];
    assign _7486 = _350[95:88];
    assign _7485 = _350[87:80];
    assign _7484 = _350[79:72];
    assign _7483 = _350[71:64];
    assign _7482 = _350[63:56];
    assign _7481 = _350[55:48];
    assign _7480 = _350[47:40];
    assign _7479 = _350[39:32];
    assign _7478 = _350[31:24];
    assign _7477 = _350[23:16];
    assign _7476 = _350[15:8];
    assign _350 = ram_rec_rdata;
    assign _7475 = _350[7:0];
    assign _7472 = 13'b0000000000001;
    assign _7473 = f_sw_cnt - _7472;
    assign _7474 = _7473[3:0];
    always @* begin
        case (_7474)
        0:
            _7491 <= _7475;
        1:
            _7491 <= _7476;
        2:
            _7491 <= _7477;
        3:
            _7491 <= _7478;
        4:
            _7491 <= _7479;
        5:
            _7491 <= _7480;
        6:
            _7491 <= _7481;
        7:
            _7491 <= _7482;
        8:
            _7491 <= _7483;
        9:
            _7491 <= _7484;
        10:
            _7491 <= _7485;
        11:
            _7491 <= _7486;
        12:
            _7491 <= _7487;
        13:
            _7491 <= _7488;
        14:
            _7491 <= _7489;
        default:
            _7491 <= _7490;
        endcase
    end
    assign _7492 = { _4087,
                     _7491 };
    assign _7469 = f_sw_cnt == _1306;
    assign _7470 = ~ _7469;
    assign _7574 = _7470 ? _7573 : _7467;
    assign _7467 = _7462 ? _7642 : _7465;
    assign _7575 = f_sweeping ? _7574 : _7467;
    assign _351 = _7575;
    always @(posedge _377) begin
        if (_375)
            _7465 <= _7642;
        else
            _7465 <= _351;
    end
    assign _7493 = _7465 ^ _7492;
    assign _7494 = _7493[0:0];
    assign _7503 = _7494 ? _7502 : _7497;
    assign _7504 = _7503[0:0];
    assign _7513 = _7504 ? _7512 : _7507;
    assign _7514 = _7513[0:0];
    assign _7523 = _7514 ? _7522 : _7517;
    assign _7524 = _7523[0:0];
    assign _7533 = _7524 ? _7532 : _7527;
    assign _7534 = _7533[0:0];
    assign _7543 = _7534 ? _7542 : _7537;
    assign _7544 = _7543[0:0];
    assign _7553 = _7544 ? _7552 : _7547;
    assign _7554 = _7553[0:0];
    assign _7563 = _7554 ? _7562 : _7557;
    assign _7564 = _7563[0:0];
    assign _7573 = _7564 ? _7572 : _7567;
    assign _7643 = _7573 ^ _7642;
    assign f_sw_match = _7643 == _7644;
    assign _7646 = f_sw_last ? f_sw_match : _7641;
    assign _7648 = _7629 ? _1291 : _7646;
    assign _1970 = ~ f_sweeping;
    assign _1969 = _1968 & _1540;
    assign f_store_we = _1969 & _1970;
    assign _7636 = f_store_we | _7626;
    assign _7637 = _7636 | f_spec_we;
    assign _7639 = _7637 ? _1291 : f_image_valid;
    assign _7641 = _7462 ? _1291 : _7639;
    assign _1601 = 7'b1000000;
    assign _7588 = _1601 < _7578;
    assign _7582 = _1490[6:0];
    assign _7583 = _7581 ? _7582 : _7578;
    assign _7584 = _3950 ? _7583 : _7578;
    assign _352 = _7584;
    always @(posedge _377) begin
        if (_375)
            _7578 <= _1499;
        else
            _7578 <= _352;
    end
    assign _7586 = _7578 == _1499;
    assign _7589 = _7586 | _7588;
    assign _7591 = _7589 ? _1601 : _7578;
    assign _7592 = f_spec_we ? _7591 : _1602;
    assign _353 = _7592;
    always @(posedge _377) begin
        if (_375)
            _1602 <= _1601;
        else
            _1602 <= _353;
    end
    assign _1604 = { _1602,
                     _7796 };
    assign _7596 = f_sw_cnt + _7472;
    assign _7594 = _7462 ? _1306 : f_sw_cnt;
    assign _7597 = f_sweeping ? _7596 : _7594;
    assign _354 = _7597;
    always @(posedge _377) begin
        if (_375)
            f_sw_cnt <= _1306;
        else
            f_sw_cnt <= _354;
    end
    assign f_sw_last = f_sw_cnt == _1604;
    assign _7632 = f_sw_last ? _1291 : _7622;
    assign _7579 = _1560[3:0];
    assign _7581 = _7579 == _2383;
    assign _7600 = _7581 ? _3939 : _1291;
    assign _7601 = _3950 ? _7600 : _1291;
    assign _355 = _7601;
    always @(posedge _377) begin
        if (_375)
            _4107 <= _1291;
        else
            _4107 <= _355;
    end
    assign f_spec_we = _4107 & _1540;
    assign _7428 = _1560[3:0];
    assign _7430 = _7428 == _2413;
    assign _7604 = _7430 ? _3939 : _1291;
    assign _7436 = _1560[3:0];
    assign _7438 = _7436 == _2408;
    assign _7606 = _7438 ? _3939 : _7604;
    assign _7444 = _1560[3:0];
    assign _7446 = _7444 == _2403;
    assign _7608 = _7446 ? _3939 : _7606;
    assign _7452 = _1560[3:0];
    assign _7454 = _7452 == _2398;
    assign _7610 = _7454 ? _3939 : _7608;
    assign _3949 = _1560[4:4];
    assign _3946 = _1560[5:5];
    assign _3947 = ~ _3946;
    assign _3944 = _1474 == _1299;
    assign _3945 = _1473 & _3944;
    assign _3948 = _3945 & _3947;
    assign _3950 = _3948 & _3949;
    assign _7611 = _3950 ? _7610 : _1291;
    assign _356 = _7611;
    always @(posedge _377) begin
        if (_375)
            _7626 <= _1291;
        else
            _7626 <= _356;
    end
    assign _2544 = _1560[3:0];
    assign _2546 = _2544 == _2377;
    assign _7614 = _2546 ? _3939 : _1291;
    assign _1575 = _1474 == _3662;
    assign _1576 = _1473 & _1575;
    assign _7615 = _1576 ? _7614 : _1291;
    assign _357 = _7615;
    always @(posedge _377) begin
        if (_375)
            _1968 <= _1291;
        else
            _1968 <= _357;
    end
    assign _7623 = _2576 | _1968;
    assign _7627 = _7623 | _7626;
    assign _7628 = _7627 | f_spec_we;
    assign _7629 = f_sweeping & _7628;
    assign _7634 = _7629 ? _1291 : _7632;
    assign _7461 = ~ f_sweeping;
    assign _7618 = _1490[4:4];
    assign _7617 = _3861 == _2453;
    assign _7619 = _7617 ? _7618 : _1291;
    assign _7620 = _3859 ? _7619 : _1291;
    assign _358 = _7620;
    always @(posedge _377) begin
        if (_375)
            _7459 <= _1291;
        else
            _7459 <= _358;
    end
    assign _7460 = _7459 & _1540;
    assign _7462 = _7460 & _7461;
    assign _7622 = _7462 ? _3939 : f_sweeping;
    assign _7635 = f_sweeping ? _7634 : _7622;
    assign _359 = _7635;
    always @(posedge _377) begin
        if (_375)
            f_sweeping <= _1291;
        else
            f_sweeping <= _359;
    end
    assign _7649 = f_sweeping ? _7648 : _7641;
    assign _360 = _7649;
    always @(posedge _377) begin
        if (_375)
            f_image_valid <= _1291;
        else
            f_image_valid <= _360;
    end
    assign _7652 = _1490[0:0];
    assign _3861 = _1560[3:0];
    assign _7651 = _3861 == _2453;
    assign _7653 = _7651 ? _7652 : _1291;
    assign _3857 = _1560[4:4];
    assign _3858 = ~ _3857;
    assign _3854 = _1560[5:5];
    assign _3855 = ~ _3854;
    assign _3852 = _1474 == _1299;
    assign _1472 = ~ _1471;
    assign _1467 = _1461 & _1466;
    assign _1473 = _1467 & _1472;
    assign _3853 = _1473 & _3852;
    assign _3856 = _3853 & _3855;
    assign _3859 = _3856 & _3858;
    assign _7654 = _3859 ? _7653 : _1291;
    assign _361 = _7654;
    always @(posedge _377) begin
        if (_375)
            _2576 <= _1291;
        else
            _2576 <= _361;
    end
    assign _2580 = _2576 & f_image_valid;
    assign _2592 = _2580 & _2591;
    assign _7681 = _2592 ? _1503 : _7679;
    assign _362 = _7681;
    always @(posedge _377) begin
        if (_375)
            _384 <= _2814;
        else
            _384 <= _362;
    end
    assign _1540 = _384 == _2814;
    assign _2840 = ~ _1540;
    assign _363 = _2840;
    assign _7745 = { _363,
                     _122,
                     _120,
                     _113,
                     _7743,
                     _7744,
                     _110,
                     _109 };
    assign _7742 = _1560[3:0];
    always @* begin
        case (_7742)
        0:
            _7759 <= _7745;
        1:
            _7759 <= _1423;
        2:
            _7759 <= _7747;
        3:
            _7759 <= _7749;
        4:
            _7759 <= _2697;
        5:
            _7759 <= _808;
        6:
            _7759 <= _7750;
        7:
            _7759 <= _7752;
        8:
            _7759 <= _7753;
        9:
            _7759 <= _7754;
        10:
            _7759 <= _7755;
        11:
            _7759 <= _7756;
        12:
            _7759 <= _7757;
        13:
            _7759 <= _7758;
        14:
            _7759 <= _5281;
        default:
            _7759 <= _5274;
        endcase
    end
    assign _7741 = _1560[4:4];
    assign _7777 = _7741 ? _7776 : _7759;
    assign _7700 = _1560[15:3];
    assign _7702 = { _7700,
                     _1299 };
    assign _7699 = _1560 + _7379;
    assign _7694 = _1560[2:0];
    assign _7696 = _7694 == _3686;
    assign _7693 = _1474 == _3674;
    assign _7697 = _7693 & _7696;
    assign _7703 = _7697 ? _7702 : _7699;
    assign _7689 = _1560[15:8];
    assign _7690 = { _7689,
                     _1490 };
    assign _7686 = _1560[7:0];
    assign _7687 = { _1490,
                     _7686 };
    assign _7685 = _1464 == _1503;
    assign _7688 = _7685 ? _7687 : _1560;
    assign _7683 = _1464 == _1504;
    assign _7691 = _7683 ? _7690 : _7688;
    assign _7704 = _1466 ? _7703 : _7691;
    assign _7705 = _1461 ? _7704 : _1560;
    assign _364 = _7705;
    always @(posedge _377) begin
        if (_375)
            _1560 <= _1403;
        else
            _1560 <= _364;
    end
    assign _7740 = _1560[5:5];
    assign _7800 = _7740 ? _7799 : _7777;
    assign _1474 = _1470[2:0];
    always @* begin
        case (_1474)
        0:
            _7824 <= _7800;
        1:
            _7824 <= _1512;
        2:
            _7824 <= _7807;
        3:
            _7824 <= _7817;
        4:
            _7824 <= _1512;
        5:
            _7824 <= _7820;
        6:
            _7824 <= _1512;
        default:
            _7824 <= _7823;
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
    assign _7706 = _1490[6:0];
    assign _7707 = _1455 ? _7706 : _1483;
    assign _367 = _7707;
    always @(posedge _377) begin
        if (_375)
            _1483 <= _1499;
        else
            _1483 <= _367;
    end
    assign _1490 = { _1483,
                     _1489 };
    assign _7713 = _1464 == _2814;
    assign _7714 = _7713 ? _1490 : _1470;
    assign _7715 = _1461 ? _7714 : _1470;
    assign _7717 = _7711 ? _1512 : _7715;
    assign _368 = _7717;
    always @(posedge _377) begin
        if (_375)
            _1470 <= _1512;
        else
            _1470 <= _368;
    end
    assign _1471 = _1470[7:7];
    assign _7722 = _1464 + _1503;
    assign _7719 = _1464 == _1562;
    assign _7720 = ~ _7719;
    assign _7723 = _7720 ? _7722 : _1464;
    assign _1460 = _1458 == _3698;
    assign _1461 = _1455 & _1460;
    assign _7724 = _1461 ? _7723 : _1464;
    assign _7726 = _7711 ? _2814 : _7724;
    assign _369 = _7726;
    always @(posedge _377) begin
        if (_375)
            _1464 <= _2814;
        else
            _1464 <= _369;
    end
    assign _1466 = _1464 == _1562;
    assign _7738 = _1466 & _1471;
    assign _7825 = _7738 ? _7824 : _1512;
    assign _7735 = _7734[6:0];
    assign _7737 = { _7735,
                     _1291 };
    assign _7728 = _1458 + _3662;
    assign _1454 = ~ _1453;
    assign _1450 = _1443 & _1449;
    assign _1455 = _1450 & _1454;
    assign _7729 = _1455 ? _7728 : _1458;
    assign _7731 = _7711 ? _1299 : _7729;
    assign _370 = _7731;
    always @(posedge _377) begin
        if (_375)
            _1458 <= _1299;
        else
            _1458 <= _370;
    end
    assign _4090 = _1458 == _1299;
    assign _7826 = _4090 ? _7825 : _7737;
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
    assign _4083 = ~ _1449;
    assign _4084 = _1443 & _4083;
    assign _4085 = _4084 & _1453;
    assign _7827 = _4085 ? _7826 : _7734;
    assign _7710 = ~ _1442;
    always @(posedge _377) begin
        if (_375)
            _7709 <= vdd;
        else
            _7709 <= _1442;
    end
    assign _7711 = _7709 & _7710;
    assign _7831 = _7711 ? _7830 : _7827;
    assign _373 = _7831;
    always @(posedge _377) begin
        if (_375)
            _7734 <= _1512;
        else
            _7734 <= _373;
    end
    assign _7832 = _7734[7:7];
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
    assign _7833 = _1443 & _7832;
    assign miso = _7833;
    assign irq = _2913;
    assign viol = _2884;
    assign entry = f_in_fetch;
    assign dbg = _2879;
    assign pins_out = _2827;
    assign pins_oe = _2790;
    assign ram_rec_addr = _2573;
    assign ram_rec_re = _2540;
    assign ram_rec_we = _2459;
    assign ram_rec_wdata = _2458;
    assign ram_cov_addr = _1573;
    assign ram_cov_re = _1554;
    assign ram_cov_we = _1551;
    assign ram_cov_wdata = _1535;

endmodule
