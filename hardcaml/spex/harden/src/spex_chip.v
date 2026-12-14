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

    wire [11:0] _1537;
    wire _1534;
    wire _1535;
    wire [11:0] _1536;
    wire _1538;
    wire [11:0] _1539;
    wire [11:0] _1540;
    wire [11:0] _1526;
    wire [11:0] _1309;
    wire [11:0] _1306;
    wire [12:0] _1303;
    wire [9:0] _1300;
    wire [12:0] _1301;
    wire [12:0] _1302;
    wire [2:0] _1296;
    reg [2:0] _1276;
    wire [2:0] _1;
    reg [2:0] _1297;
    wire [12:0] _1298;
    wire [12:0] _1283;
    wire [12:0] _1282;
    wire [15:0] _1277;
    wire _1281;
    wire [12:0] _1284;
    wire [12:0] _2;
    reg [12:0] _1293;
    wire _1299;
    wire [12:0] _1304;
    wire [12:0] _1290;
    wire _1305;
    wire [11:0] _1308;
    wire _1288;
    wire [15:0] _1285;
    wire _1286;
    wire _3;
    reg _1289;
    wire [11:0] _1310;
    wire [11:0] _4;
    reg [11:0] _1527;
    wire [11:0] _1313;
    reg [1:0] _1279;
    reg [15:0] _1280;
    wire [15:0] _1311;
    wire _1312;
    wire [11:0] _1315;
    wire [11:0] _5;
    reg [11:0] _1524;
    wire _1528;
    wire _1529;
    wire [11:0] _1530;
    wire [11:0] _1521;
    wire _1531;
    wire [11:0] _1532;
    wire [7:0] _1519;
    wire _1520;
    wire [11:0] _1533;
    wire [7:0] _1517;
    wire [7:0] _1516;
    wire [1:0] _1511;
    wire [1:0] _1510;
    wire _1444;
    wire _1436;
    wire _1445;
    wire _6;
    reg _1509;
    wire [1:0] _1512;
    wire [6:0] _1506;
    wire [8:0] _1513;
    wire [7:0] _1504;
    wire [8:0] _1505;
    wire [8:0] _1514;
    wire _1515;
    wire [7:0] _1518;
    wire [31:0] _1541;
    wire [31:0] _1486;
    wire [23:0] _1498;
    wire [31:0] _1499;
    wire [31:0] _1500;
    wire [31:0] _7;
    reg [31:0] _1487;
    wire [31:0] _1542;
    wire _1558;
    wire _1556;
    wire _1551;
    wire _1549;
    wire _1548;
    wire _1550;
    wire _1552;
    wire f_host_cov_we;
    wire _1560;
    wire _1559;
    wire _1561;
    wire [7:0] _11;
    reg [7:0] _1579;
    wire [7:0] _1571;
    wire [7:0] _1572;
    wire [7:0] _1573;
    wire [7:0] _12;
    reg [7:0] _1564;
    wire [7:0] _1574;
    wire [7:0] _1575;
    wire [7:0] _1576;
    wire [7:0] _1580;
    wire [127:0] _1585;
    wire [119:0] _1587;
    wire [127:0] _1588;
    wire [127:0] _1589;
    wire [127:0] _14;
    reg [127:0] _1586;
    wire [7:0] _2431;
    wire [3:0] _2429;
    wire [3:0] _2428;
    wire _2430;
    wire [7:0] _2432;
    wire [7:0] _2426;
    wire [3:0] _2424;
    wire [3:0] _2423;
    wire _2425;
    wire [7:0] _2427;
    wire [7:0] _2421;
    wire [3:0] _2419;
    wire [3:0] _2418;
    wire _2420;
    wire [7:0] _2422;
    wire [7:0] _2416;
    wire [3:0] _2414;
    wire [3:0] _2413;
    wire _2415;
    wire [7:0] _2417;
    wire [7:0] _2411;
    wire [3:0] _2409;
    wire [3:0] _2408;
    wire _2410;
    wire [7:0] _2412;
    wire [7:0] _2406;
    wire [3:0] _2404;
    wire [3:0] _2403;
    wire _2405;
    wire [7:0] _2407;
    wire [7:0] _2401;
    wire [3:0] _2399;
    wire [3:0] _2398;
    wire _2400;
    wire [7:0] _2402;
    wire [7:0] _2396;
    wire [3:0] _2394;
    wire [3:0] _2393;
    wire _2395;
    wire [7:0] _2397;
    wire [7:0] _2391;
    wire [3:0] _2389;
    wire [3:0] _2388;
    wire _2390;
    wire [7:0] _2392;
    wire [7:0] _2386;
    wire [3:0] _2384;
    wire [3:0] _2383;
    wire _2385;
    wire [7:0] _2387;
    wire [7:0] _2381;
    wire [3:0] _2379;
    wire [3:0] _2378;
    wire _2380;
    wire [7:0] _2382;
    wire [7:0] _2376;
    wire [3:0] _2374;
    wire [3:0] _2373;
    wire _2375;
    wire [7:0] _2377;
    wire [7:0] _2371;
    wire [3:0] _2369;
    wire [3:0] _2368;
    wire _2370;
    wire [7:0] _2372;
    wire [7:0] _2366;
    wire [3:0] _2364;
    wire [3:0] _2363;
    wire _2365;
    wire [7:0] _2367;
    wire [7:0] _2361;
    wire [3:0] _2359;
    wire [3:0] _2358;
    wire _2360;
    wire [7:0] _2362;
    wire [7:0] _1596;
    wire [7:0] _15;
    reg [7:0] _1595;
    wire [7:0] _1623;
    wire [7:0] _16;
    reg [7:0] _1622;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1993;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2341;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2356;
    wire [7:0] _2355;
    wire [3:0] _2353;
    wire [3:0] _2352;
    wire _2354;
    wire [7:0] _2357;
    wire [127:0] _2433;
    wire [127:0] _2434;
    wire _2435;
    wire _2489;
    wire _2500;
    wire _2436;
    wire _2501;
    wire [1:0] _2525;
    wire [7:0] _2526;
    wire [7:0] _2523;
    wire [7:0] _2508;
    wire [7:0] _2509;
    wire [7:0] _2510;
    wire [7:0] _24;
    reg [7:0] _2504;
    wire [7:0] _2518;
    wire [7:0] _2519;
    wire [7:0] _2524;
    wire [7:0] _2527;
    wire [7:0] _2727;
    wire [7:0] _2728;
    wire [7:0] _2575;
    wire [7:0] _2573;
    wire [7:0] _2572;
    wire [7:0] _2571;
    wire [7:0] _2570;
    reg [7:0] _2574;
    wire [7:0] _2576;
    wire [7:0] _2577;
    wire [7:0] _2568;
    wire [7:0] _2569;
    wire [7:0] _2578;
    wire [7:0] _2628;
    wire [7:0] _2629;
    wire [7:0] _2631;
    wire [7:0] _2633;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2729;
    wire [7:0] _2763;
    wire _2724;
    wire _2723;
    wire _2721;
    wire _2722;
    wire _2720;
    wire _2719;
    wire _2718;
    wire [2:0] _2717;
    reg _2725;
    wire _2715;
    wire _2714;
    wire _2712;
    wire _2713;
    wire _2711;
    wire _2710;
    wire _2709;
    wire [2:0] _2708;
    reg _2716;
    wire _2706;
    wire _2705;
    wire _2703;
    wire _2704;
    wire _2702;
    wire _2701;
    wire _2700;
    wire [2:0] _2699;
    reg _2707;
    wire _2697;
    wire _2696;
    wire _2694;
    wire _2695;
    wire _2693;
    wire _2692;
    wire _2691;
    wire [2:0] _2690;
    reg _2698;
    wire _2688;
    wire _2687;
    wire _2685;
    wire _2686;
    wire _2684;
    wire _2683;
    wire _2682;
    wire [2:0] _2681;
    reg _2689;
    wire _2679;
    wire _2678;
    wire _2676;
    wire _2677;
    wire _2675;
    wire _2674;
    wire _2673;
    wire [2:0] _2672;
    reg _2680;
    wire _2670;
    wire _2669;
    wire _2667;
    wire _2668;
    wire _2666;
    wire _2665;
    wire _2664;
    wire [2:0] _2663;
    reg _2671;
    wire _2661;
    wire _2660;
    wire _2656;
    wire _2657;
    wire _2655;
    wire _2654;
    wire [3:0] _2754;
    wire [7:0] _2756;
    wire [1:0] _2751;
    wire [5:0] _2750;
    wire [7:0] _2752;
    wire [6:0] _2746;
    wire [7:0] _2748;
    wire _2745;
    wire [7:0] _2749;
    wire _2744;
    wire [7:0] _2753;
    wire _2743;
    wire [7:0] _2757;
    wire [7:0] _2758;
    wire [3:0] _2623;
    wire [7:0] _2625;
    wire [5:0] _2619;
    wire [7:0] _2621;
    wire [6:0] _2615;
    wire [7:0] _2617;
    wire [7:0] _2612;
    wire [7:0] _2611;
    wire [7:0] _2610;
    reg [7:0] _2614;
    wire _2594;
    wire [7:0] _2618;
    wire _2593;
    wire [7:0] _2622;
    wire _2592;
    wire [7:0] _2626;
    wire _2579;
    wire f_a_tx_en;
    wire [7:0] _2627;
    wire [7:0] _2741;
    wire [7:0] _2737;
    wire [7:0] _2735;
    wire [7:0] _2734;
    wire [7:0] _2733;
    wire [7:0] _2732;
    reg [7:0] _2736;
    wire [7:0] _2738;
    wire [7:0] _2739;
    wire [7:0] _2566;
    wire [7:0] _2564;
    wire [7:0] _2563;
    wire [7:0] _2562;
    wire [7:0] _2561;
    reg [7:0] _2565;
    wire [7:0] f_a_mask;
    wire [7:0] _2730;
    wire [7:0] _2731;
    wire [7:0] _2740;
    wire [7:0] _2742;
    wire [7:0] _2759;
    wire _2555;
    wire f_drive;
    wire _2557;
    wire [7:0] _2760;
    wire [7:0] _2762;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2651;
    wire [23:0] _2646;
    wire [2:0] _2647;
    reg _2662;
    wire [7:0] _2726;
    wire [7:0] _2764;
    reg [1:0] _2808;
    wire [3:0] _2815;
    reg _2774;
    wire [3:0] _2781;
    reg [1:0] _2770;
    wire [1:0] _2767;
    wire [3:0] _2771;
    wire [3:0] _2766;
    wire [1:0] _2765;
    reg [3:0] _2816;
    reg _2821;
    wire _7659;
    wire _7658;
    wire [7:0] _7660;
    wire [7:0] _2877;
    wire [7:0] _34;
    reg [7:0] _2856;
    wire [7:0] _35;
    wire [7:0] _7653;
    wire [4:0] _3092;
    wire _3093;
    wire _3094;
    reg [7:0] _3095;
    wire [4:0] _3086;
    wire _3087;
    wire _3088;
    reg [7:0] _3089;
    wire [4:0] _3080;
    wire _3081;
    wire _3082;
    reg [7:0] _3083;
    wire [4:0] _3074;
    wire _3075;
    wire _3076;
    reg [7:0] _3077;
    wire [4:0] _3068;
    wire _3069;
    wire _3070;
    reg [7:0] _3071;
    wire [4:0] _3062;
    wire _3063;
    wire _3064;
    reg [7:0] _3065;
    wire [4:0] _3056;
    wire _3057;
    wire _3058;
    reg [7:0] _3059;
    wire [4:0] _3050;
    wire _3051;
    wire _3052;
    reg [7:0] _3053;
    wire [4:0] _3044;
    wire _3045;
    wire _3046;
    reg [7:0] _3047;
    wire [4:0] _3038;
    wire _3039;
    wire _3040;
    reg [7:0] _3041;
    wire [4:0] _3032;
    wire _3033;
    wire _3034;
    reg [7:0] _3035;
    wire [4:0] _3026;
    wire _3027;
    wire _3028;
    reg [7:0] _3029;
    wire [4:0] _3020;
    wire _3021;
    wire _3022;
    reg [7:0] _3023;
    wire [4:0] _3014;
    wire _3015;
    wire _3016;
    reg [7:0] _3017;
    wire [4:0] _3008;
    wire _3009;
    wire _3010;
    reg [7:0] _3011;
    wire [4:0] _3002;
    wire _3003;
    wire _3004;
    reg [7:0] _3005;
    wire [4:0] _2996;
    wire _2997;
    wire _2998;
    reg [7:0] _2999;
    wire [4:0] _2990;
    wire _2991;
    wire _2992;
    reg [7:0] _2993;
    wire [4:0] _2984;
    wire _2985;
    wire _2986;
    reg [7:0] _2987;
    wire [4:0] _2978;
    wire _2979;
    wire _2980;
    reg [7:0] _2981;
    wire [4:0] _2972;
    wire _2973;
    wire _2974;
    reg [7:0] _2975;
    wire [4:0] _2966;
    wire _2967;
    wire _2968;
    reg [7:0] _2969;
    wire [4:0] _2960;
    wire _2961;
    wire _2962;
    reg [7:0] _2963;
    wire [4:0] _2954;
    wire _2955;
    wire _2956;
    reg [7:0] _2957;
    wire [4:0] _2948;
    wire _2949;
    wire _2950;
    reg [7:0] _2951;
    wire [4:0] _2942;
    wire _2943;
    wire _2944;
    reg [7:0] _2945;
    wire [4:0] _2936;
    wire _2937;
    wire _2938;
    reg [7:0] _2939;
    wire [4:0] _2930;
    wire _2931;
    wire _2932;
    reg [7:0] _2933;
    wire [4:0] _2924;
    wire _2925;
    wire _2926;
    reg [7:0] _2927;
    wire [4:0] _2918;
    wire _2919;
    wire _2920;
    reg [7:0] _2921;
    wire [4:0] _2912;
    wire _2913;
    wire _2914;
    reg [7:0] _2915;
    wire [4:0] _2906;
    wire [4:0] _2888;
    wire [4:0] _2889;
    wire [4:0] _2883;
    wire [4:0] _2884;
    wire [4:0] _2890;
    reg [4:0] _2893;
    wire [4:0] _36;
    wire _2907;
    wire _2908;
    reg [7:0] _2909;
    wire [4:0] _2902;
    wire [4:0] _2903;
    wire [4:0] _37;
    reg [4:0] _2887;
    reg [7:0] _3096;
    wire [7:0] _38;
    wire [7:0] _7650;
    wire [7:0] _7644;
    wire [7:0] _7643;
    wire [7:0] _7642;
    wire [7:0] _7641;
    wire [7:0] _7640;
    wire [2:0] _3636;
    wire _3637;
    wire _3638;
    wire [47:0] _3635;
    reg [47:0] _3639;
    wire [2:0] _3630;
    wire _3631;
    wire _3632;
    reg [47:0] _3633;
    wire [2:0] _3624;
    wire _3625;
    wire _3626;
    reg [47:0] _3627;
    wire [2:0] _3618;
    wire _3619;
    wire _3620;
    reg [47:0] _3621;
    wire [2:0] _3612;
    wire _3613;
    wire _3614;
    reg [47:0] _3615;
    wire [2:0] _3606;
    wire _3607;
    wire _3608;
    reg [47:0] _3609;
    wire [2:0] _3600;
    wire _3601;
    wire _3602;
    reg [47:0] _3603;
    wire [2:0] _3105;
    wire [2:0] _3106;
    wire [2:0] _39;
    reg [2:0] _3103;
    wire _3595;
    wire _3596;
    wire [1:0] _2803;
    wire [1:0] _2805;
    wire [2:0] _3575;
    wire [28:0] _3114;
    wire [28:0] _3116;
    wire [28:0] _3117;
    wire [2:0] _3110;
    wire _3112;
    wire [28:0] _3118;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3572;
    wire [2:0] _3136;
    wire _3132;
    wire _3133;
    wire _3130;
    wire _3134;
    wire [2:0] _3137;
    wire _3127;
    wire _3128;
    wire _3125;
    wire _3124;
    wire _3126;
    wire _3129;
    wire [2:0] _3139;
    wire _3120;
    wire [2:0] _3140;
    wire [2:0] _41;
    reg [2:0] _3123;
    wire _3563;
    wire [2:0] _3565;
    wire [2:0] _3157;
    wire _3153;
    wire _3154;
    wire _3151;
    wire _3155;
    wire [2:0] _3158;
    wire _3148;
    wire _3149;
    wire _3146;
    wire _3145;
    wire _3147;
    wire _3150;
    wire [2:0] _3160;
    wire _3141;
    wire [2:0] _3161;
    wire [2:0] _42;
    reg [2:0] _3144;
    wire _3560;
    wire [2:0] _3562;
    wire [2:0] _3566;
    wire [2:0] _3178;
    wire _3174;
    wire _3175;
    wire _3172;
    wire _3176;
    wire [2:0] _3179;
    wire _3169;
    wire _3170;
    wire _3167;
    wire _3166;
    wire _3168;
    wire _3171;
    wire [2:0] _3181;
    wire _3162;
    wire [2:0] _3182;
    wire [2:0] _43;
    reg [2:0] _3165;
    wire _3556;
    wire [2:0] _3558;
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
    wire [2:0] _44;
    reg [2:0] _3186;
    wire _3553;
    wire [2:0] _3555;
    wire [2:0] _3559;
    wire [2:0] _3567;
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
    wire [2:0] _45;
    reg [2:0] _3207;
    wire _3548;
    wire [2:0] _3550;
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
    wire [2:0] _46;
    reg [2:0] _3228;
    wire _3545;
    wire [2:0] _3547;
    wire [2:0] _3551;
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
    wire [2:0] _47;
    reg [2:0] _3249;
    wire _3541;
    wire [2:0] _3543;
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
    wire [2:0] _48;
    reg [2:0] _3270;
    wire _3538;
    wire [2:0] _3540;
    wire [2:0] _3544;
    wire [2:0] _3552;
    wire [2:0] _3568;
    wire _3533;
    wire _3532;
    wire _3534;
    wire _3530;
    wire _3529;
    wire _3531;
    wire _3535;
    wire _3526;
    wire _3525;
    wire _3527;
    wire _3523;
    wire _3522;
    wire _3524;
    wire _3528;
    wire _3536;
    wire [2:0] _3569;
    wire [2:0] _3306;
    wire _3302;
    wire _3303;
    wire _3300;
    wire _3304;
    wire [2:0] _3307;
    wire _3297;
    wire _3298;
    wire _3296;
    wire _3299;
    wire [2:0] _3309;
    wire _3290;
    wire [2:0] _3295;
    wire _3288;
    wire [2:0] _3310;
    wire [2:0] _49;
    reg [2:0] _3293;
    wire _3511;
    wire _3510;
    wire _3512;
    wire [2:0] _3514;
    wire [2:0] _3328;
    wire _3324;
    wire _3325;
    wire _3322;
    wire _3326;
    wire [2:0] _3329;
    wire _3319;
    wire _3320;
    wire _3318;
    wire _3321;
    wire [2:0] _3331;
    wire _3312;
    wire [2:0] _3317;
    wire _3311;
    wire [2:0] _3332;
    wire [2:0] _50;
    reg [2:0] _3315;
    wire _3506;
    wire _3505;
    wire _3507;
    wire [2:0] _3509;
    wire _3515;
    wire [2:0] _3516;
    wire [2:0] _3350;
    wire _3346;
    wire _3347;
    wire _3344;
    wire _3348;
    wire [2:0] _3351;
    wire _3341;
    wire _3342;
    wire _3340;
    wire _3343;
    wire [2:0] _3353;
    wire _3334;
    wire [2:0] _3339;
    wire _3333;
    wire [2:0] _3354;
    wire [2:0] _51;
    reg [2:0] _3337;
    wire _3499;
    wire _3498;
    wire _3500;
    wire [2:0] _3502;
    wire [2:0] _3372;
    wire _3368;
    wire _3369;
    wire _3366;
    wire _3370;
    wire [2:0] _3373;
    wire _3363;
    wire _3364;
    wire _3362;
    wire _3365;
    wire [2:0] _3375;
    wire _3356;
    wire [2:0] _3361;
    wire _3355;
    wire [2:0] _3376;
    wire [2:0] _52;
    reg [2:0] _3359;
    wire _3494;
    wire _3493;
    wire _3495;
    wire [2:0] _3497;
    wire _3503;
    wire [2:0] _3504;
    wire _3517;
    wire [2:0] _3518;
    wire [2:0] _3394;
    wire _3390;
    wire _3391;
    wire _3388;
    wire _3392;
    wire [2:0] _3395;
    wire _3385;
    wire _3386;
    wire _3384;
    wire _3387;
    wire [2:0] _3397;
    wire _3378;
    wire [2:0] _3383;
    wire _3377;
    wire [2:0] _3398;
    wire [2:0] _53;
    reg [2:0] _3381;
    wire _3485;
    wire _3484;
    wire _3486;
    wire [2:0] _3488;
    wire [2:0] _3416;
    wire _3412;
    wire _3413;
    wire _3410;
    wire _3414;
    wire [2:0] _3417;
    wire _3407;
    wire _3408;
    wire _3406;
    wire _3409;
    wire [2:0] _3419;
    wire _3400;
    wire [2:0] _3405;
    wire _3399;
    wire [2:0] _3420;
    wire [2:0] _54;
    reg [2:0] _3403;
    wire _3480;
    wire _3479;
    wire _3481;
    wire [2:0] _3483;
    wire _3489;
    wire [2:0] _3490;
    wire [2:0] _3438;
    wire _3434;
    wire _3435;
    wire _3432;
    wire _3436;
    wire [2:0] _3439;
    wire _3429;
    wire _3430;
    wire _3428;
    wire _3431;
    wire [2:0] _3441;
    wire _3422;
    wire [2:0] _3427;
    wire _3421;
    wire [2:0] _3442;
    wire [2:0] _55;
    reg [2:0] _3425;
    wire _3473;
    wire _3472;
    wire _3474;
    wire [2:0] _3476;
    wire [2:0] _3460;
    wire _3456;
    wire _3457;
    wire _3454;
    wire _3458;
    wire [2:0] _3461;
    wire _3451;
    wire _3452;
    wire _3450;
    wire _3453;
    wire [2:0] _3463;
    wire _3444;
    wire [2:0] _3449;
    wire _3443;
    wire [2:0] _3464;
    wire [2:0] _56;
    reg [2:0] _3447;
    wire _3468;
    wire _3467;
    wire _3469;
    wire [2:0] _3471;
    wire _3477;
    wire [2:0] _3478;
    wire _3491;
    wire [2:0] _3492;
    wire _3519;
    wire [2:0] _3520;
    wire [2:0] _3521;
    wire [2:0] _3570;
    wire [2:0] _3465;
    wire _3571;
    wire [28:0] _3574;
    wire [31:0] _3576;
    wire [47:0] _3577;
    reg [47:0] _3580;
    wire [47:0] _57;
    reg [47:0] _3597;
    wire [2:0] _3590;
    wire [2:0] _3591;
    wire [2:0] _58;
    reg [2:0] _3588;
    reg [47:0] _3640;
    wire [47:0] _59;
    wire [7:0] _7639;
    wire [2:0] _7638;
    reg [7:0] _7645;
    wire [7:0] _7647;
    wire [7:0] _7636;
    wire [7:0] _7635;
    wire [7:0] _7634;
    wire [31:0] _61;
    wire _3641;
    wire _3642;
    wire [31:0] _3644;
    wire [31:0] _62;
    wire [7:0] _7633;
    wire [1:0] _7632;
    reg [7:0] _7637;
    wire [7:0] _7627;
    wire [7:0] _7625;
    wire [7:0] _7623;
    wire [15:0] _63;
    wire [7:0] _7622;
    wire [7:0] _64;
    wire [3:0] _7620;
    wire [7:0] _7621;
    wire [7:0] _7618;
    wire [3:0] _7616;
    wire [7:0] _7617;
    wire [23:0] _3648;
    wire [23:0] _65;
    wire [7:0] _7614;
    wire [7:0] _7613;
    wire [7:0] _7612;
    wire [7:0] _7611;
    wire [7:0] _7610;
    wire [7:0] _3684;
    wire _3680;
    wire _3681;
    wire _3672;
    wire _3669;
    wire _3670;
    wire _3666;
    wire _3663;
    wire _3664;
    wire _3665;
    wire _3667;
    wire _3671;
    wire _3673;
    wire _3659;
    wire _3674;
    wire _3675;
    wire _3682;
    wire [7:0] _3685;
    wire [7:0] _3687;
    wire [7:0] _66;
    reg [7:0] _3678;
    wire [7:0] _3726;
    wire _3722;
    wire _3723;
    wire _3714;
    wire _3711;
    wire _3712;
    wire _3708;
    wire _3705;
    wire _3706;
    wire _3707;
    wire _3709;
    wire _3713;
    wire _3715;
    wire _3658;
    wire _3700;
    wire _3701;
    wire _3716;
    wire _3717;
    wire _3724;
    wire [7:0] _3727;
    wire [7:0] _3729;
    wire [7:0] _67;
    reg [7:0] _3720;
    wire [7:0] _3772;
    wire _3768;
    wire _3769;
    wire _3762;
    wire _3763;
    wire _3770;
    wire [7:0] _3773;
    wire [7:0] _3775;
    wire [7:0] _68;
    reg [7:0] _3766;
    wire [7:0] _3785;
    wire _3781;
    wire _3782;
    wire _3783;
    wire [7:0] _3786;
    wire [7:0] _3788;
    wire [7:0] _69;
    reg [7:0] _3779;
    wire [7:0] _3817;
    wire _3813;
    wire _3814;
    wire _3815;
    wire [7:0] _3818;
    wire _3802;
    wire _3801;
    wire _3803;
    wire _3804;
    wire _70;
    reg _3651;
    wire [7:0] _3820;
    wire [7:0] _71;
    reg [7:0] _3811;
    wire [39:0] _3821;
    wire [39:0] _72;
    wire [7:0] _7609;
    wire [3:0] _7608;
    reg [7:0] _7629;
    wire [7:0] _7605;
    wire [6:0] _73;
    wire [7:0] _7603;
    wire [7:0] _7602;
    wire [4:0] _7599;
    wire _7597;
    wire [7:0] _7600;
    wire [7:0] _7596;
    wire [7:0] _7595;
    wire [7:0] _7594;
    wire [7:0] _7593;
    wire _3875;
    wire _3837;
    wire _3871;
    wire _3876;
    wire _3878;
    wire _74;
    reg _3874;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7592;
    wire [3:0] _3887;
    wire _3889;
    wire [7:0] _3890;
    wire [7:0] _3891;
    wire [7:0] _78;
    reg [7:0] _2639;
    wire [3:0] _3892;
    wire _3894;
    wire [7:0] _3895;
    wire [7:0] _3896;
    wire [7:0] _79;
    reg [7:0] _2642;
    wire [3:0] _3897;
    wire _3899;
    wire [7:0] _3900;
    wire [7:0] _3901;
    wire [7:0] _80;
    reg [7:0] _2645;
    wire [3:0] _7590;
    reg [7:0] _7606;
    wire [7:0] _7588;
    wire [2:0] _3953;
    wire [2:0] _3923;
    wire [2:0] _3924;
    wire [2:0] _3954;
    wire [2:0] _3956;
    wire [2:0] _3958;
    wire [2:0] _81;
    reg [2:0] _3920;
    wire [7:0] _4017;
    wire [2:0] _4010;
    wire [2:0] _3980;
    wire [2:0] _3981;
    wire [2:0] _4011;
    wire [2:0] _4013;
    wire [2:0] _4015;
    wire [2:0] _82;
    reg [2:0] _3977;
    wire [7:0] _4016;
    wire [15:0] _4018;
    wire [15:0] _83;
    wire [7:0] _7587;
    wire [7:0] _7586;
    wire [7:0] _7585;
    wire [23:0] _4023;
    wire [23:0] _4035;
    wire [3:0] _4031;
    wire _4033;
    wire _4029;
    wire _4027;
    wire _4030;
    wire _4034;
    wire [23:0] _4036;
    wire [23:0] _4037;
    wire [23:0] _4038;
    wire [23:0] _84;
    reg [23:0] _4024;
    wire [7:0] _7584;
    wire [31:0] _4039;
    wire [31:0] _4040;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7583;
    wire [5:0] _87;
    wire [7:0] _7582;
    wire [2:0] _4113;
    wire [2:0] _4115;
    wire [2:0] _88;
    reg [2:0] _4112;
    wire [2:0] _89;
    wire _4108;
    wire [2:0] _4098;
    wire [2:0] _4095;
    wire [2:0] _4099;
    wire [2:0] _4091;
    wire [2:0] _4092;
    wire [2:0] _4100;
    wire _4083;
    wire _4076;
    wire _4077;
    wire _4078;
    wire _4079;
    wire _4084;
    wire _4085;
    wire _4071;
    wire _4072;
    wire _4073;
    wire _4068;
    wire _4069;
    wire _4123;
    wire _4125;
    wire [1:0] _4127;
    wire _4120;
    wire _4122;
    wire [1:0] _4129;
    wire [1:0] _4130;
    wire [1:0] _90;
    reg [1:0] _4065;
    wire _4066;
    wire _4067;
    wire _4070;
    wire _4074;
    wire _91;
    reg _1503;
    wire _4059;
    wire _4058;
    wire _4060;
    wire _4056;
    wire _4053;
    wire _4048;
    wire _4049;
    wire _4050;
    wire _4051;
    wire _4054;
    wire [1:0] _1569;
    wire [1:0] _1568;
    wire _1570;
    wire _4133;
    wire _1483;
    wire _1484;
    wire _4134;
    wire _92;
    reg _1545;
    wire _4055;
    wire _4057;
    wire _4061;
    wire _4045;
    wire _4044;
    wire _4046;
    wire _4062;
    wire _4075;
    wire _4086;
    wire [2:0] _4101;
    wire _4103;
    wire _4104;
    wire _4109;
    wire _4141;
    wire _4137;
    wire _4136;
    wire _4138;
    wire _4139;
    wire _93;
    reg _3824;
    wire _4143;
    wire _94;
    reg _4107;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1443;
    wire [7:0] _1440;
    wire _3806;
    wire _3807;
    wire _4144;
    wire _4145;
    wire _98;
    reg _1435;
    wire _1431;
    wire _1432;
    wire _3805;
    wire _3808;
    wire _4147;
    wire _4149;
    wire _99;
    reg _2814;
    wire _100;
    wire _3776;
    wire _4154;
    wire _4156;
    wire _101;
    reg _4152;
    wire _102;
    wire _4157;
    wire f_pkt_drop1;
    wire _103;
    wire _4159;
    wire f_pkt_drop0;
    wire _104;
    wire _4166;
    wire _4164;
    wire _3760;
    wire _3753;
    wire _3761;
    wire _3698;
    wire _3694;
    wire _3699;
    wire _4161;
    wire _105;
    wire _4162;
    wire _4163;
    wire _4165;
    wire _4167;
    wire _4169;
    wire _4171;
    wire _106;
    reg _2811;
    wire _107;
    wire [7:0] _7580;
    wire _4173;
    wire [7:0] _4174;
    wire [7:0] _4175;
    wire [7:0] _108;
    reg [7:0] _2636;
    wire [7:0] _7579;
    wire [7:0] _7577;
    wire _109;
    wire _110;
    wire _111;
    wire _7574;
    wire _112;
    wire _7573;
    wire _2775;
    wire _2776;
    wire _113;
    wire _4184;
    wire _4185;
    wire _4187;
    wire _4178;
    wire _4177;
    wire _4179;
    wire _4180;
    wire _114;
    reg _4183;
    wire _4189;
    wire _4191;
    wire _115;
    reg _2849;
    wire [3:0] _4208;
    wire [3:0] _4206;
    wire [3:0] _4209;
    wire _3584;
    wire [2:0] _4197;
    wire _4199;
    wire _4195;
    wire _4196;
    wire _4200;
    wire _4203;
    wire _116;
    reg _3583;
    wire _3585;
    wire _3098;
    wire _3099;
    wire _3100;
    wire _4204;
    wire [3:0] _4210;
    reg [3:0] _4213;
    wire [3:0] _117;
    wire _2843;
    wire _2844;
    wire [4:0] _4217;
    wire [3:0] _4214;
    wire _4216;
    wire [4:0] _4218;
    wire [4:0] _4219;
    wire [4:0] _118;
    reg [4:0] _2836;
    wire [5:0] _2837;
    wire _2838;
    wire _2839;
    wire _2833;
    wire _2840;
    wire [5:0] _2823;
    wire [4:0] _4224;
    wire _4223;
    wire [5:0] _4225;
    wire [3:0] _4220;
    wire _4222;
    wire [5:0] _4226;
    wire [5:0] _4227;
    wire [5:0] _119;
    reg [5:0] _2824;
    wire [4:0] _2825;
    wire _2827;
    wire [4:0] _2829;
    wire [5:0] _2830;
    wire _2831;
    wire _2832;
    wire _2841;
    wire _2845;
    wire _2846;
    wire _2850;
    wire _120;
    wire _4232;
    wire _4234;
    wire _4230;
    wire _4236;
    wire _4237;
    wire _4238;
    wire _4228;
    wire _4239;
    wire _4241;
    wire _121;
    reg _2780;
    wire _122;
    wire [1:0] _7506;
    wire [1:0] _7502;
    wire _7493;
    wire [1:0] _7495;
    wire _7492;
    wire [1:0] _7497;
    wire _7491;
    wire [1:0] _7499;
    wire [1:0] _7500;
    wire [7:0] _1422;
    wire _1424;
    wire _1415;
    wire [15:0] _1410;
    wire _1411;
    wire _1412;
    wire _1409;
    wire _1413;
    wire _1416;
    wire [3:0] _1406;
    wire _1408;
    wire _1417;
    wire _1404;
    wire _1400;
    wire _1401;
    wire _1398;
    wire _1402;
    wire _1405;
    wire _1396;
    wire [15:0] _1391;
    wire _1392;
    wire _1389;
    wire _1393;
    wire _1387;
    wire _1394;
    wire _1397;
    wire [1:0] _1386;
    reg _1418;
    wire _1385;
    wire _1419;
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
    wire [16:0] _1365;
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
    wire [13:0] _1344;
    wire [16:0] _1345;
    wire [15:0] _1341;
    wire [15:0] _1340;
    wire _1338;
    wire _1339;
    wire [15:0] _1342;
    wire [16:0] _1343;
    wire [16:0] _1346;
    reg [16:0] _1349;
    wire [16:0] _1336;
    wire _1350;
    wire _1351;
    wire _1355;
    wire _1369;
    wire [1:0] _1278;
    reg [15:0] _1333;
    wire _1335;
    wire _1373;
    wire [7:0] _1327;
    wire _1329;
    wire _1330;
    wire _1326;
    wire _1331;
    wire [7:0] _1320;
    wire [7:0] _1318;
    wire [7:0] _1319;
    wire [7:0] _1321;
    wire _1323;
    wire _1324;
    wire _1332;
    wire _1374;
    wire _1384;
    wire _1420;
    wire _1421;
    wire _1425;
    wire f_fire3;
    wire [7:0] _871;
    wire _873;
    wire _859;
    wire _855;
    wire _856;
    wire _853;
    wire _857;
    wire _860;
    wire [3:0] _850;
    wire _852;
    wire _861;
    wire _845;
    wire _841;
    wire _842;
    wire _839;
    wire _843;
    wire _846;
    wire _837;
    wire [15:0] _832;
    wire _833;
    wire _827;
    wire _834;
    wire _825;
    wire _835;
    wire _838;
    wire [1:0] _824;
    reg _862;
    wire _823;
    wire _863;
    wire _731;
    wire _730;
    wire _732;
    wire _736;
    wire _737;
    wire [3:0] _728;
    reg _815;
    wire _816;
    wire [15:0] _723;
    wire _725;
    wire [15:0] _713;
    wire [15:0] _712;
    wire _710;
    wire _711;
    wire [15:0] _714;
    wire [16:0] _715;
    wire [16:0] _716;
    reg [16:0] _719;
    wire _720;
    wire _721;
    wire [15:0] _705;
    wire _707;
    wire [16:0] _698;
    wire [15:0] _452;
    wire [15:0] _451;
    wire _449;
    wire _450;
    wire [15:0] _453;
    wire [16:0] _454;
    wire [16:0] _699;
    reg [16:0] _702;
    wire [16:0] _442;
    wire _703;
    wire _704;
    wire _708;
    wire _722;
    wire [1:0] _428;
    reg [15:0] _438;
    wire _440;
    wire _726;
    wire [7:0] _422;
    wire _424;
    wire _425;
    wire _408;
    wire _426;
    wire [7:0] _401;
    wire [7:0] _399;
    wire [7:0] _400;
    wire [7:0] _402;
    wire _404;
    wire [2:0] _7231;
    wire [5:0] _4258;
    wire [5:0] _4245;
    wire [5:0] _123;
    reg [5:0] _4244;
    wire _4248;
    wire [5:0] _4249;
    wire [5:0] _4250;
    wire [5:0] _4259;
    wire _4246;
    wire [5:0] _4260;
    wire [5:0] _4261;
    wire [5:0] _124;
    reg [5:0] _1439;
    wire [5:0] _4254;
    wire [5:0] _4253;
    wire [5:0] _4252;
    wire [5:0] _4251;
    reg [5:0] _4255;
    wire _4256;
    wire _4257;
    wire [2:0] _7227;
    wire _7222;
    wire [2:0] _7224;
    wire [7:0] _2798;
    wire _2800;
    wire _2801;
    wire _2796;
    wire _2797;
    wire f_unexp_now;
    wire _4265;
    wire _4266;
    wire _4268;
    wire _4269;
    wire _4264;
    wire _4262;
    wire _4270;
    wire _125;
    reg _2793;
    wire _2794;
    wire [15:0] _7216;
    wire [15:0] _7212;
    wire [15:0] _7213;
    wire _7209;
    wire _7210;
    wire _7211;
    wire [15:0] _7214;
    wire [2:0] _7077;
    wire [2:0] _7075;
    wire [2:0] _7074;
    wire [2:0] _7073;
    wire [2:0] _7072;
    wire [7:0] _1217;
    wire _1219;
    wire _1210;
    wire _1206;
    wire _1207;
    wire _1204;
    wire _1208;
    wire _1211;
    wire [3:0] _1201;
    wire _1203;
    wire _1212;
    wire _1199;
    wire _1195;
    wire _1196;
    wire _1193;
    wire _1197;
    wire _1200;
    wire _1191;
    wire [15:0] _1186;
    wire _1187;
    wire _1181;
    wire _1188;
    wire _1179;
    wire _1189;
    wire _1192;
    wire [1:0] _1178;
    reg _1213;
    wire _1177;
    wire _1214;
    wire _1170;
    wire _1169;
    wire _1171;
    wire _1172;
    wire _1173;
    wire [3:0] _1167;
    reg _1174;
    wire _1175;
    wire [15:0] _1162;
    wire _1164;
    wire [15:0] _1152;
    wire [15:0] _1151;
    wire _1149;
    wire _1150;
    wire [15:0] _1153;
    wire [16:0] _1154;
    wire [16:0] _1155;
    reg [16:0] _1158;
    wire _1159;
    wire _1160;
    wire [15:0] _1144;
    wire _1146;
    wire [16:0] _1137;
    wire [15:0] _1089;
    wire [15:0] _1088;
    wire _1086;
    wire _1087;
    wire [15:0] _1090;
    wire [16:0] _1091;
    wire [16:0] _1138;
    reg [16:0] _1141;
    wire [16:0] _1084;
    wire _1142;
    wire _1143;
    wire _1147;
    wire _1161;
    wire [1:0] _1080;
    reg [15:0] _1081;
    wire _1083;
    wire _1165;
    wire [7:0] _1074;
    wire _1076;
    wire _1077;
    wire _1073;
    wire _1078;
    wire [7:0] _1067;
    wire [7:0] _1065;
    wire [7:0] _1066;
    wire [7:0] _1068;
    wire _1070;
    wire _1071;
    wire _1079;
    wire _1166;
    wire _1176;
    wire _1215;
    wire _1216;
    wire _1220;
    wire f_fire2;
    wire [1:0] _1224;
    wire [1:0] f_policy;
    wire _905;
    wire f_valid3;
    wire [7:0] _895;
    wire f_valid2;
    wire [7:0] _889;
    wire [7:0] _883;
    wire [7:0] _877;
    wire [7:0] _878;
    wire [7:0] _884;
    wire [7:0] _890;
    wire [7:0] f_relevant;
    wire [7:0] _897;
    wire _899;
    wire _900;
    wire f_amb_now;
    wire _902;
    wire _906;
    wire [7:0] _869;
    wire [7:0] _4275;
    wire [7:0] _4276;
    wire _4272;
    wire [7:0] _4274;
    wire _4271;
    wire [7:0] _4277;
    wire [7:0] _4279;
    wire [7:0] _126;
    reg [7:0] _868;
    wire [7:0] f_multi_eff;
    wire [7:0] _1060;
    wire _1062;
    wire _1053;
    wire _1049;
    wire _1050;
    wire _1047;
    wire _1051;
    wire _1054;
    wire [15:0] _847;
    wire _4284;
    wire _4283;
    wire _4285;
    wire _4282;
    wire _4286;
    wire _4281;
    wire _4287;
    wire [14:0] _4280;
    wire [15:0] _4288;
    wire [15:0] _127;
    reg [15:0] _849;
    wire [3:0] _1044;
    wire _1046;
    wire _1055;
    wire _1042;
    wire _1038;
    wire _1039;
    wire _1036;
    wire _1040;
    wire _1043;
    wire _1034;
    wire [15:0] _1029;
    wire _1030;
    wire _1024;
    wire _1031;
    wire _1022;
    wire _1032;
    wire _1035;
    wire [1:0] _1021;
    reg _1056;
    wire [1:0] _4289;
    wire [1:0] _4290;
    wire [1:0] _128;
    reg [1:0] _820;
    wire _822;
    wire _1020;
    wire _1057;
    wire _4294;
    wire _4292;
    wire _4295;
    wire _4297;
    wire _4299;
    wire _129;
    reg _814;
    wire [7:0] _4803;
    wire _4804;
    wire [7:0] _4769;
    wire [7:0] _4770;
    wire [15:0] _4771;
    wire [15:0] _4765;
    wire [14:0] _4763;
    wire [15:0] _4764;
    wire [15:0] _4766;
    wire [14:0] _4760;
    wire [15:0] _4761;
    wire [14:0] _4753;
    wire [15:0] _4754;
    wire [15:0] _4756;
    wire [14:0] _4750;
    wire [15:0] _4751;
    wire [14:0] _4743;
    wire [15:0] _4744;
    wire [15:0] _4746;
    wire [14:0] _4740;
    wire [15:0] _4741;
    wire [14:0] _4733;
    wire [15:0] _4734;
    wire [15:0] _4736;
    wire [14:0] _4730;
    wire [15:0] _4731;
    wire [14:0] _4723;
    wire [15:0] _4724;
    wire [15:0] _4726;
    wire [14:0] _4720;
    wire [15:0] _4721;
    wire [14:0] _4713;
    wire [15:0] _4714;
    wire [15:0] _4716;
    wire [14:0] _4710;
    wire [15:0] _4711;
    wire [14:0] _4703;
    wire [15:0] _4704;
    wire [15:0] _4706;
    wire [14:0] _4700;
    wire [15:0] _4701;
    wire [14:0] _4693;
    wire [15:0] _4694;
    wire [15:0] _4696;
    wire [14:0] _4690;
    wire [15:0] _4691;
    wire [15:0] _4686;
    wire [15:0] _4687;
    wire _4688;
    wire [15:0] _4697;
    wire _4698;
    wire [15:0] _4707;
    wire _4708;
    wire [15:0] _4717;
    wire _4718;
    wire [15:0] _4727;
    wire _4728;
    wire [15:0] _4737;
    wire _4738;
    wire [15:0] _4747;
    wire _4748;
    wire [15:0] _4757;
    wire _4758;
    wire [15:0] _4767;
    wire [7:0] _4681;
    wire [6:0] _4678;
    wire [7:0] _4680;
    wire [7:0] _4682;
    wire [6:0] _4675;
    wire [7:0] _4677;
    wire [6:0] _4668;
    wire [7:0] _4670;
    wire [7:0] _4672;
    wire [6:0] _4665;
    wire [7:0] _4667;
    wire [6:0] _4658;
    wire [7:0] _4660;
    wire [7:0] _4662;
    wire [6:0] _4655;
    wire [7:0] _4657;
    wire [6:0] _4648;
    wire [7:0] _4650;
    wire [7:0] _4652;
    wire [6:0] _4645;
    wire [7:0] _4647;
    wire [6:0] _4638;
    wire [7:0] _4640;
    wire [7:0] _4642;
    wire [6:0] _4635;
    wire [7:0] _4637;
    wire [6:0] _4628;
    wire [7:0] _4630;
    wire [7:0] _4632;
    wire [6:0] _4625;
    wire [7:0] _4627;
    wire [6:0] _4618;
    wire [7:0] _4620;
    wire [7:0] _4622;
    wire [6:0] _4615;
    wire [7:0] _4617;
    wire [6:0] _4608;
    wire [7:0] _4610;
    wire [7:0] _4612;
    wire [6:0] _4605;
    wire [7:0] _4607;
    reg [7:0] _4601;
    wire _4321;
    wire [7:0] _4602;
    wire [7:0] _4320;
    wire [7:0] _4603;
    wire _4604;
    wire [7:0] _4613;
    wire _4614;
    wire [7:0] _4623;
    wire _4624;
    wire [7:0] _4633;
    wire _4634;
    wire [7:0] _4643;
    wire _4644;
    wire [7:0] _4653;
    wire _4654;
    wire [7:0] _4663;
    wire _4664;
    wire [7:0] _4673;
    wire _4674;
    wire [7:0] _4683;
    wire [15:0] _4684;
    wire _4314;
    wire [15:0] _4317;
    wire _4775;
    wire [15:0] _4777;
    wire [15:0] _4773;
    wire [15:0] _4778;
    wire [15:0] _130;
    reg [15:0] _3647;
    wire _4794;
    wire _4790;
    wire _4788;
    wire _4789;
    wire _4791;
    wire _4786;
    wire _4792;
    wire _4796;
    wire _4798;
    wire _131;
    reg _4312;
    wire [15:0] _4318;
    reg [15:0] _4772;
    wire _4802;
    wire _4800;
    wire _4805;
    wire _4305;
    reg _4308;
    wire _4304;
    wire _4309;
    wire _4806;
    wire [1:0] _4300;
    wire _4302;
    wire _4303;
    wire _4808;
    wire _132;
    reg _810;
    wire [15:0] _4823;
    wire [15:0] _4831;
    wire _4833;
    wire _4810;
    wire _4834;
    wire _4836;
    wire _4837;
    wire _4838;
    wire _4839;
    wire _4841;
    wire _4843;
    wire _133;
    reg _807;
    wire [2:0] _4847;
    wire [3:0] _4844;
    wire _4846;
    wire [2:0] _4848;
    wire [2:0] _4849;
    wire [2:0] _134;
    reg [2:0] _800;
    wire [1:0] _801;
    wire _803;
    wire _804;
    wire _811;
    wire _4857;
    wire _4858;
    wire [4:0] _4853;
    wire _4855;
    wire _4850;
    wire _4852;
    wire _4856;
    wire _4859;
    wire [7:0] _4860;
    wire [7:0] _4861;
    wire [7:0] _135;
    reg [7:0] _4829;
    wire _4869;
    wire _4870;
    wire [4:0] _4865;
    wire _4867;
    wire _4862;
    wire _4864;
    wire _4868;
    wire _4871;
    wire [7:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _136;
    reg [7:0] _4826;
    wire [15:0] _4830;
    wire _4881;
    wire _4882;
    wire [4:0] _4877;
    wire _4879;
    wire _4874;
    wire _4876;
    wire _4880;
    wire _4883;
    wire [7:0] _4884;
    wire [7:0] _4885;
    wire [7:0] _137;
    reg [7:0] _4821;
    wire _4893;
    wire _4894;
    wire [4:0] _4889;
    wire _4891;
    wire _4886;
    wire _4888;
    wire _4892;
    wire _4895;
    wire [7:0] _4896;
    wire [7:0] _4897;
    wire [7:0] _138;
    reg [7:0] _4818;
    wire [15:0] _4822;
    wire [15:0] _4936;
    wire [15:0] _4937;
    wire [15:0] _4938;
    wire _4940;
    wire _4911;
    wire _4912;
    wire _4914;
    wire _4915;
    wire _4916;
    wire _4917;
    wire _4919;
    wire _139;
    reg g_crc_bad;
    wire _4913;
    wire _4930;
    wire [5:0] _4928;
    wire _4929;
    wire _4931;
    wire _4932;
    wire _4933;
    wire _4934;
    wire _4935;
    wire _4923;
    wire _4921;
    wire _4920;
    wire _4922;
    wire _4924;
    wire _140;
    reg g_resid_chk;
    wire _4941;
    wire _4943;
    wire _4945;
    wire _141;
    reg _797;
    wire _4949;
    wire _4947;
    wire _4950;
    wire _4952;
    wire _4954;
    wire _142;
    reg _789;
    wire [15:0] _4969;
    wire [15:0] _4977;
    wire _4979;
    wire _4956;
    wire _4980;
    wire _4982;
    wire _4983;
    wire _4984;
    wire _4985;
    wire _4987;
    wire _4989;
    wire _143;
    reg _786;
    wire _4997;
    wire _4998;
    wire [4:0] _4993;
    wire _4995;
    wire _4990;
    wire _4992;
    wire _4996;
    wire _4999;
    wire [7:0] _5000;
    wire [7:0] _5001;
    wire [7:0] _144;
    reg [7:0] _4975;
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
    wire [7:0] _145;
    reg [7:0] _4972;
    wire [15:0] _4976;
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
    wire [7:0] _146;
    reg [7:0] _4967;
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
    wire [7:0] _147;
    reg [7:0] _4964;
    wire [15:0] _4968;
    wire [15:0] _5076;
    wire [15:0] _5077;
    wire [15:0] _5078;
    wire _5080;
    wire _5051;
    wire _5052;
    wire _5054;
    wire _5055;
    wire _5056;
    wire _5057;
    wire _5059;
    wire _148;
    reg g_crc_bad_0;
    wire _5053;
    wire _5070;
    wire _5069;
    wire _5071;
    wire _5072;
    wire _5073;
    wire _5074;
    wire _5075;
    wire _5063;
    wire _5061;
    wire _5060;
    wire _5062;
    wire _5064;
    wire _149;
    reg g_resid_chk_0;
    wire _5081;
    wire _5083;
    wire _5085;
    wire _150;
    reg _783;
    wire _5087;
    wire [7:0] _5088;
    wire [7:0] _5089;
    wire [7:0] _151;
    reg [7:0] _773;
    wire [6:0] _774;
    wire [6:0] _770;
    wire _775;
    wire _768;
    wire _766;
    wire _764;
    wire _762;
    wire _760;
    wire _758;
    wire _756;
    wire _755;
    wire _757;
    wire _759;
    wire _761;
    wire _763;
    wire _765;
    wire _767;
    wire f_flag6;
    wire [5:0] _753;
    wire [5:0] _5128;
    wire [5:0] _5126;
    wire [5:0] _5129;
    wire [5:0] _5122;
    wire [5:0] _5123;
    wire _5118;
    wire _5111;
    wire _5112;
    wire _5100;
    wire _5099;
    wire _5101;
    wire _5094;
    wire _5095;
    wire _5102;
    wire _5091;
    wire _5090;
    wire _5092;
    wire _5093;
    wire _5104;
    wire _152;
    reg _5098;
    wire _5113;
    wire _5110;
    wire _5114;
    wire _5107;
    wire _5108;
    wire _4781;
    wire _4779;
    wire _4780;
    wire _4782;
    reg _4785;
    wire _5105;
    wire _5106;
    wire _5109;
    wire _5115;
    wire _153;
    wire _5119;
    wire _5117;
    wire _5120;
    wire [5:0] _5131;
    reg [5:0] _5134;
    wire [5:0] f_rx_rc;
    wire _2898;
    wire _2899;
    wire _5136;
    wire _4192;
    wire _4193;
    wire _5137;
    wire _5140;
    wire _155;
    reg _2896;
    wire _2900;
    wire _2880;
    wire _2878;
    wire _5147;
    wire _5143;
    wire _5141;
    wire _5142;
    wire _5144;
    wire _5148;
    wire f_rx_push;
    wire _2879;
    wire _2881;
    wire _5124;
    wire [5:0] _5130;
    wire [5:0] _5149;
    reg [5:0] _5152;
    wire [5:0] f_rx_used;
    wire _754;
    wire _750;
    wire [6:0] _5172;
    wire [7:0] _5173;
    wire [3:0] _5168;
    wire [7:0] _5169;
    wire [5:0] _5165;
    wire [7:0] _5166;
    wire [6:0] _5162;
    wire [7:0] _5163;
    wire [1:0] _2608;
    wire _2601;
    wire [1:0] _2609;
    reg [7:0] _5171;
    wire [7:0] _5174;
    wire _5160;
    wire _5159;
    wire _5158;
    wire _5157;
    wire _5156;
    wire _5155;
    wire _5154;
    wire _5153;
    wire [7:0] _5161;
    wire [7:0] _4598;
    reg [7:0] _5175;
    wire [7:0] _5176;
    wire [7:0] _158;
    reg [7:0] f_tx_sr;
    wire _746;
    wire [7:0] _5177;
    wire _5181;
    wire [7:0] _5182;
    wire [7:0] _5183;
    wire [7:0] _159;
    reg [7:0] _5179;
    wire [7:0] _5202;
    wire _5188;
    wire [7:0] _5189;
    wire [7:0] _5190;
    wire [7:0] _160;
    reg [7:0] _5186;
    wire _5200;
    wire [7:0] _5203;
    wire [7:0] _5199;
    wire [1:0] _5196;
    wire [1:0] _5194;
    wire [1:0] _5193;
    wire [1:0] _5192;
    wire [1:0] _5191;
    reg [1:0] _5195;
    wire [1:0] _5197;
    reg [7:0] _5204;
    wire [7:0] _5205;
    wire [7:0] _161;
    reg [7:0] _740;
    wire _742;
    wire f_tx_head_mark;
    wire [5:0] _7056;
    wire [5:0] _7054;
    wire [5:0] _7057;
    wire _3657;
    wire _4400;
    wire _4397;
    wire _5211;
    wire _162;
    reg _4082;
    wire _4398;
    wire _3652;
    wire _3653;
    wire _2294;
    wire [2:0] _2288;
    wire _2283;
    wire g_tx_bit;
    wire _2284;
    wire _2285;
    wire _2286;
    wire [2:0] _2289;
    wire _2291;
    wire _2292;
    wire _2253;
    wire _2293;
    wire _2295;
    reg _2298;
    wire _2246;
    wire [5:0] _2233;
    wire _2238;
    wire _2239;
    wire [9:0] _2229;
    wire _2231;
    wire _2232;
    wire _2240;
    wire _7039;
    wire _7040;
    wire _7041;
    wire [1:0] _7044;
    wire _7032;
    wire _7033;
    wire _7034;
    wire _7035;
    wire [1:0] _7037;
    wire [2:0] _7018;
    wire [2:0] _7015;
    wire _7011;
    wire _7009;
    wire _7010;
    wire _7012;
    wire [2:0] _7016;
    wire _7007;
    wire [2:0] _7019;
    wire _7020;
    wire [2:0] _7001;
    wire _6997;
    wire _6995;
    wire _6996;
    wire _6998;
    wire [2:0] _7002;
    wire _6993;
    wire [2:0] _7004;
    wire _7005;
    wire _7021;
    wire _7022;
    wire _7023;
    wire _6989;
    wire _6987;
    wire _6990;
    wire [15:0] _6982;
    wire _6983;
    wire _6980;
    wire _6984;
    wire _6978;
    wire _6979;
    wire _6985;
    wire _6991;
    wire _7024;
    wire [1:0] _7026;
    wire [1:0] _7028;
    wire [1:0] _6974;
    wire _6968;
    wire [1:0] _6970;
    wire [1:0] _6972;
    wire [1:0] _6975;
    wire _5243;
    wire _5244;
    wire _163;
    reg _5214;
    wire _5256;
    wire _5254;
    wire _5255;
    reg _5257;
    wire _5258;
    wire _5259;
    wire _5251;
    wire _5248;
    wire _5245;
    wire _5246;
    wire _5249;
    wire _5250;
    wire _5252;
    wire _5260;
    wire _5262;
    wire _5264;
    wire _5266;
    wire _5268;
    wire _164;
    reg f_lane0_out;
    wire _3915;
    wire _3916;
    wire _2167;
    wire _2164;
    wire [13:0] _2155;
    wire [15:0] _2156;
    wire [14:0] _2152;
    wire [15:0] _2153;
    wire [15:0] _2157;
    wire [14:0] _2149;
    wire [15:0] _2150;
    wire _2147;
    wire [15:0] _2158;
    reg [15:0] _2161;
    wire _2162;
    wire _2146;
    wire _2163;
    wire _2165;
    wire _2168;
    wire _2191;
    wire _3911;
    wire _3912;
    wire _3908;
    wire _3906;
    wire _6942;
    wire _6943;
    wire _6944;
    wire [1:0] _6947;
    wire _6935;
    wire _6936;
    wire _6937;
    wire _6938;
    wire [1:0] _6940;
    wire [2:0] _6921;
    wire [2:0] _6918;
    wire _6914;
    wire _6912;
    wire _6913;
    wire _6915;
    wire [2:0] _6919;
    wire _6910;
    wire [2:0] _6922;
    wire _6923;
    wire [2:0] _6904;
    wire _6900;
    wire _6898;
    wire _6899;
    wire _6901;
    wire [2:0] _6905;
    wire _6896;
    wire [2:0] _6907;
    wire _6908;
    wire _6924;
    wire _6925;
    wire _6926;
    wire _6892;
    wire _6890;
    wire _6893;
    wire [15:0] _6885;
    wire _6886;
    wire _6883;
    wire _6887;
    wire _6881;
    wire _6882;
    wire _6888;
    wire _6894;
    wire _6927;
    wire [1:0] _6929;
    wire [1:0] _6931;
    wire [1:0] _6877;
    wire _6871;
    wire [1:0] _6873;
    wire [1:0] _6875;
    wire [1:0] _6878;
    wire _5300;
    wire _5301;
    wire _165;
    reg _5271;
    wire _5313;
    wire _5311;
    wire _5312;
    reg _5314;
    wire _5315;
    wire _5316;
    wire _5308;
    wire _5305;
    wire _5302;
    wire _5303;
    wire _5306;
    wire _5307;
    wire _5309;
    wire _5317;
    wire _5319;
    wire _5321;
    wire _5323;
    wire _5325;
    wire _166;
    reg f_lane1_out;
    wire _3972;
    wire _3973;
    wire _3968;
    wire _3969;
    wire _3965;
    wire _3963;
    wire _3961;
    wire _3962;
    wire _3964;
    wire _3966;
    wire _3970;
    wire _3971;
    wire _3974;
    wire [1:0] _6880;
    wire _1800;
    wire _1797;
    wire [13:0] _1788;
    wire [15:0] _1789;
    wire [14:0] _1785;
    wire [15:0] _1786;
    wire [15:0] _1790;
    wire [14:0] _1782;
    wire [15:0] _1783;
    wire _1780;
    wire [15:0] _1791;
    reg [15:0] _1794;
    wire _1795;
    wire _1779;
    wire _1796;
    wire _1771;
    wire [17:0] _1748;
    wire [18:0] _1744;
    wire [18:0] _1742;
    reg [18:0] _1745;
    wire _1746;
    wire _1747;
    wire [18:0] _1749;
    wire [17:0] _1740;
    wire _1738;
    wire _1739;
    wire [18:0] _1741;
    wire _1750;
    wire [17:0] _1735;
    wire _1730;
    wire _1729;
    wire _1731;
    wire [16:0] _1725;
    wire _1718;
    wire [1:0] _1719;
    wire [3:0] _1720;
    wire [7:0] _1721;
    wire [15:0] _1722;
    wire [16:0] _1723;
    wire [16:0] _1716;
    wire [16:0] _1724;
    wire _1709;
    wire _6819;
    wire _6816;
    wire _6817;
    wire _6818;
    wire _1774;
    wire _1775;
    wire [15:0] _1715;
    wire [15:0] _6802;
    wire [15:0] _6803;
    wire [15:0] _6804;
    wire [15:0] _6806;
    wire [15:0] _6808;
    wire _5372;
    wire [16:0] _5364;
    reg [16:0] _5367;
    wire [16:0] _5359;
    wire [16:0] _5358;
    wire [16:0] _5360;
    reg [16:0] _5363;
    wire _5336;
    wire _5337;
    wire [4:0] _5332;
    wire _5334;
    wire _5329;
    wire _5331;
    wire _5335;
    wire _5338;
    wire [7:0] _5339;
    wire [7:0] _5340;
    wire [7:0] _167;
    reg [7:0] _5328;
    wire [8:0] _5376;
    wire [7:0] _5378;
    wire [7:0] _5379;
    wire [7:0] _5380;
    wire [7:0] _5382;
    wire [7:0] _168;
    reg [7:0] _5349;
    wire [8:0] _5375;
    wire [8:0] _5377;
    wire _5383;
    wire _5384;
    wire _5385;
    wire _5387;
    wire _169;
    reg g_extra;
    wire [16:0] _5368;
    wire [16:0] _5354;
    wire _5369;
    wire _5352;
    wire _5351;
    wire _5353;
    wire _5370;
    wire _5373;
    wire _5350;
    wire _5374;
    wire [15:0] _6810;
    wire _5345;
    wire _6787;
    wire _6780;
    wire _3864;
    wire _3857;
    wire [2:0] _1836;
    wire [2:0] _6757;
    wire [2:0] _6758;
    wire [2:0] _6753;
    wire _6749;
    wire _6747;
    wire _6748;
    wire _6750;
    wire [2:0] _6754;
    wire _6745;
    wire [2:0] _6759;
    wire [2:0] _6760;
    wire [2:0] _6739;
    wire [2:0] _6740;
    wire [2:0] _6735;
    wire _6731;
    wire _6729;
    wire _6730;
    wire _6732;
    wire [2:0] _6736;
    wire _6727;
    wire [2:0] _6741;
    wire [7:0] _5407;
    wire [7:0] _5408;
    wire [7:0] _170;
    reg [7:0] g_lim;
    wire [15:0] _1858;
    wire _5416;
    wire _5417;
    wire [4:0] _5412;
    wire _5414;
    wire _5409;
    wire _5411;
    wire _5415;
    wire _5418;
    wire [7:0] _5419;
    wire [7:0] _5420;
    wire [7:0] _171;
    reg [7:0] _1852;
    wire _5428;
    wire _5429;
    wire [4:0] _5424;
    wire _5426;
    wire _5421;
    wire _5423;
    wire _5427;
    wire _5430;
    wire [7:0] _5431;
    wire [7:0] _5432;
    wire [7:0] _172;
    reg [7:0] _1849;
    wire [15:0] _1853;
    wire [14:0] _4814;
    wire [15:0] _4815;
    wire [15:0] _5433;
    wire [15:0] _5434;
    wire [15:0] _5435;
    wire [15:0] _5437;
    wire [15:0] _173;
    reg [15:0] g_sr;
    wire [3:0] _5399;
    wire _5445;
    wire _5446;
    wire [4:0] _5441;
    wire _5443;
    wire _5438;
    wire _5440;
    wire _5444;
    wire _5447;
    wire [7:0] _5448;
    wire [7:0] _5449;
    wire [7:0] _174;
    reg [7:0] _5397;
    wire [3:0] _5398;
    wire _5400;
    wire [3:0] _5401;
    wire [7:0] _5403;
    wire [7:0] _5393;
    wire [7:0] _5404;
    wire [15:0] _5405;
    wire _5406;
    wire _5475;
    wire [5:0] _5457;
    wire _5462;
    wire [9:0] _5453;
    wire _5455;
    wire _5451;
    wire _5450;
    wire _5452;
    wire _5456;
    wire _5463;
    wire _5465;
    wire _5466;
    wire _5467;
    wire _5468;
    wire _5469;
    wire _5471;
    wire _5473;
    wire _175;
    reg g_len_cap;
    wire _5476;
    wire _5478;
    wire _176;
    reg g_len_known;
    wire [15:0] _1859;
    wire [15:0] _6719;
    wire [15:0] _6720;
    wire [15:0] _6721;
    wire _6694;
    wire _5296;
    wire _5295;
    wire _5294;
    wire _5293;
    wire _5292;
    wire _5291;
    wire _5290;
    wire _5286;
    wire _5285;
    wire _5284;
    wire _5283;
    wire _5282;
    wire _5281;
    wire _5280;
    wire [7:0] _5482;
    wire [7:0] _177;
    reg [7:0] _5481;
    wire [7:0] _178;
    wire _4592;
    wire _4593;
    wire [8:0] _4590;
    reg [8:0] _4594;
    wire _4586;
    wire _4587;
    reg [8:0] _4588;
    wire _4580;
    wire _4581;
    reg [8:0] _4582;
    wire _4574;
    wire _4575;
    reg [8:0] _4576;
    wire _4568;
    wire _4569;
    reg [8:0] _4570;
    wire _4562;
    wire _4563;
    reg [8:0] _4564;
    wire _4556;
    wire _4557;
    reg [8:0] _4558;
    wire _4550;
    wire _4551;
    reg [8:0] _4552;
    wire _4544;
    wire _4545;
    reg [8:0] _4546;
    wire _4538;
    wire _4539;
    reg [8:0] _4540;
    wire _4532;
    wire _4533;
    reg [8:0] _4534;
    wire _4526;
    wire _4527;
    reg [8:0] _4528;
    wire _4520;
    wire _4521;
    reg [8:0] _4522;
    wire _4514;
    wire _4515;
    reg [8:0] _4516;
    wire _4508;
    wire _4509;
    reg [8:0] _4510;
    wire _4502;
    wire _4503;
    reg [8:0] _4504;
    wire _4496;
    wire _4497;
    reg [8:0] _4498;
    wire _4490;
    wire _4491;
    reg [8:0] _4492;
    wire _4484;
    wire _4485;
    reg [8:0] _4486;
    wire _4478;
    wire _4479;
    reg [8:0] _4480;
    wire _4472;
    wire _4473;
    reg [8:0] _4474;
    wire _4466;
    wire _4467;
    reg [8:0] _4468;
    wire _4460;
    wire _4461;
    reg [8:0] _4462;
    wire _4454;
    wire _4455;
    reg [8:0] _4456;
    wire _4448;
    wire _4449;
    reg [8:0] _4450;
    wire _4442;
    wire _4443;
    reg [8:0] _4444;
    wire _4436;
    wire _4437;
    reg [8:0] _4438;
    wire _4430;
    wire _4431;
    reg [8:0] _4432;
    wire _4424;
    wire _4425;
    reg [8:0] _4426;
    wire _4418;
    wire _4419;
    reg [8:0] _4420;
    wire _4412;
    wire _4413;
    reg [8:0] _4414;
    wire [4:0] _5484;
    wire [4:0] _5485;
    wire [4:0] _179;
    reg [4:0] _4404;
    wire _4406;
    wire _4407;
    wire [7:0] _5493;
    wire [7:0] _5491;
    wire [7:0] _5494;
    wire [7:0] _180;
    reg [7:0] _5490;
    wire [7:0] _5617;
    wire [7:0] _5502;
    wire [7:0] _5500;
    wire [7:0] _5503;
    wire [7:0] _5504;
    wire [7:0] _181;
    reg [7:0] _5499;
    wire _4374;
    wire [7:0] _4376;
    wire _4372;
    wire [7:0] _4373;
    wire [7:0] _4377;
    wire [1:0] _4367;
    wire [7:0] _4369;
    wire [1:0] _4365;
    wire [7:0] _4366;
    wire [7:0] _4370;
    wire [2:0] _4360;
    wire [7:0] _4362;
    wire [2:0] _4358;
    wire [7:0] _4359;
    wire [7:0] _4363;
    wire [3:0] _4353;
    wire [7:0] _4355;
    wire [3:0] _4351;
    wire [7:0] _4352;
    wire [7:0] _4356;
    wire [4:0] _4346;
    wire [7:0] _4348;
    wire [4:0] _4344;
    wire [7:0] _4345;
    wire [7:0] _4349;
    wire [5:0] _4339;
    wire [7:0] _4341;
    wire [5:0] _4337;
    wire [7:0] _4338;
    wire [7:0] _4342;
    wire [6:0] _4332;
    wire [7:0] _4334;
    wire [6:0] _4330;
    wire [7:0] _4331;
    wire [7:0] _4335;
    wire _5508;
    wire _5510;
    wire _5506;
    wire _5512;
    wire _5513;
    wire _182;
    reg f_rx_msb;
    wire [7:0] _4328;
    wire [2:0] _4323;
    wire [2:0] _4324;
    reg [7:0] _4378;
    wire [3:0] _5560;
    wire [3:0] _5559;
    wire [7:0] _5561;
    wire [1:0] _5557;
    wire [5:0] _5556;
    wire [7:0] _5558;
    wire _5554;
    wire [6:0] _5553;
    wire [7:0] _5555;
    reg [7:0] _5562;
    wire [3:0] _5550;
    wire [3:0] _5549;
    wire [7:0] _5551;
    wire [5:0] _5547;
    wire [1:0] _5546;
    wire [7:0] _5548;
    wire [6:0] _5544;
    reg [7:0] _5541;
    wire [3:0] _5534;
    wire [7:0] _5535;
    wire [5:0] _5530;
    wire [7:0] _5531;
    wire [6:0] _5526;
    wire [7:0] _5527;
    wire _5524;
    wire [7:0] _5528;
    wire _5523;
    wire [7:0] _5532;
    wire _5522;
    wire [7:0] _5536;
    wire [7:0] _5542;
    wire _5543;
    wire [7:0] _5545;
    reg [7:0] _5552;
    reg [7:0] _5563;
    wire [7:0] _5564;
    wire [7:0] _183;
    reg [7:0] f_rx_sr;
    wire [7:0] _4379;
    reg [7:0] f_eng_d;
    wire _5501;
    wire _5607;
    wire _5495;
    wire _5496;
    wire _5605;
    wire [3:0] _5594;
    wire [1:0] _5520;
    wire [4:0] _5577;
    wire [3:0] _5573;
    wire _5575;
    wire _5570;
    wire _5571;
    wire _5568;
    wire _5566;
    wire _5567;
    wire _5569;
    wire _5572;
    wire _5576;
    wire [4:0] _5578;
    wire [4:0] _184;
    reg [4:0] _5516;
    wire [2:0] _5517;
    wire _5518;
    wire [1:0] _5521;
    reg [4:0] _5591;
    wire [4:0] _5586;
    wire [4:0] _5592;
    wire _5593;
    wire [3:0] _5596;
    wire _5582;
    wire [3:0] _5584;
    wire _5580;
    wire [3:0] _5597;
    wire _5579;
    wire [3:0] _5598;
    wire [3:0] _5599;
    wire [3:0] _185;
    reg [3:0] f_rx_n;
    wire _3746;
    wire _3747;
    wire [2:0] _2606;
    wire [2:0] _2605;
    wire [2:0] _2604;
    wire [2:0] _2603;
    reg [2:0] f_w_rx_pin;
    wire _3739;
    wire _3738;
    wire f_partial;
    wire _3741;
    wire _3748;
    wire [1:0] _2598;
    wire [1:0] _2597;
    wire [1:0] _2596;
    wire [1:0] _2595;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3736;
    wire _3737;
    wire _3749;
    reg f_eng_push;
    wire _3758;
    wire _3755;
    wire _3756;
    wire _3754;
    wire _3757;
    wire _3759;
    wire _5608;
    wire _5116;
    reg _5602;
    wire _186;
    wire _5603;
    wire _187;
    wire _5610;
    wire _188;
    reg f_eng_wait;
    wire [7:0] _5616;
    wire _5492;
    wire _5614;
    wire _3691;
    wire _3692;
    wire _3693;
    wire _5486;
    wire _5487;
    wire _5612;
    wire _5615;
    wire _189;
    reg _3690;
    wire _3696;
    wire _3695;
    wire _3697;
    wire [7:0] _5618;
    wire [7:0] _5619;
    wire [7:0] _190;
    wire [7:0] _191;
    wire [8:0] _4393;
    wire [7:0] _5620;
    wire [7:0] _192;
    reg [7:0] _4391;
    wire _5621;
    wire _5207;
    wire _5208;
    wire _5622;
    wire _193;
    reg _4388;
    wire [8:0] _4392;
    wire [8:0] _4394;
    reg [8:0] _4408;
    wire [4:0] _6437;
    wire _6434;
    wire _3866;
    wire _3867;
    wire _3868;
    wire _3869;
    wire _3850;
    wire _3851;
    wire _3852;
    wire _3848;
    wire _3841;
    wire [2:0] _2203;
    wire [2:0] _6042;
    wire [2:0] _6043;
    wire [2:0] _6038;
    wire _6034;
    wire _6032;
    wire _6033;
    wire _6035;
    wire [2:0] _6039;
    wire _6030;
    wire [2:0] _6044;
    wire [2:0] _6045;
    wire [2:0] _6024;
    wire [2:0] _6025;
    wire [2:0] _6020;
    wire _6016;
    wire _6014;
    wire _6015;
    wire _6017;
    wire [2:0] _6021;
    wire _6012;
    wire [2:0] _6026;
    wire [7:0] _5642;
    wire [7:0] _5643;
    wire [7:0] _194;
    reg [7:0] g_lim_0;
    wire [15:0] _2225;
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
    wire [7:0] _195;
    reg [7:0] _2219;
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
    wire [7:0] _196;
    reg [7:0] _2216;
    wire [15:0] _2220;
    wire [14:0] _4960;
    wire [15:0] _4961;
    wire [15:0] _5668;
    wire [15:0] _5669;
    wire [15:0] _5670;
    wire [15:0] _5672;
    wire [15:0] _197;
    reg [15:0] g_sr_0;
    wire [3:0] _5634;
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
    wire [7:0] _198;
    reg [7:0] _5632;
    wire [3:0] _5633;
    wire _5635;
    wire [3:0] _5636;
    wire [7:0] _5638;
    wire [5:0] _2237;
    wire [7:0] _5628;
    wire [7:0] _5639;
    wire [15:0] _5640;
    wire _5641;
    wire _5710;
    wire [5:0] _5692;
    wire _5697;
    wire [9:0] _5688;
    wire _5690;
    wire _5686;
    wire _5685;
    wire _5687;
    wire _5691;
    wire _5698;
    wire _5700;
    wire _5701;
    wire _5702;
    wire _5703;
    wire _5704;
    wire _5706;
    wire _5708;
    wire _199;
    reg g_len_cap_0;
    wire _5711;
    wire _5713;
    wire _200;
    reg g_len_known_0;
    wire [15:0] _2226;
    wire [15:0] _6004;
    wire [15:0] _6005;
    wire [15:0] _6006;
    wire _5979;
    wire _5239;
    wire _5238;
    wire _5237;
    wire _5236;
    wire _5235;
    wire _5234;
    wire _5233;
    wire _5229;
    wire _5228;
    wire _5227;
    wire _5226;
    wire _5225;
    wire _5224;
    wire _5223;
    wire [7:0] _2875;
    wire [7:0] _2874;
    wire [7:0] _2873;
    wire [7:0] _2872;
    wire [7:0] _2871;
    wire [7:0] _2870;
    wire [7:0] _2869;
    wire [7:0] _2868;
    wire [7:0] _2867;
    wire [7:0] _2866;
    wire [7:0] _2865;
    wire [7:0] _2864;
    wire [7:0] _2863;
    wire [7:0] _2862;
    wire [7:0] _2861;
    wire [7:0] _2860;
    reg [11:0] _2351;
    wire [11:0] _2514;
    wire [11:0] _5714;
    wire [11:0] _5715;
    wire [11:0] _201;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2515;
    wire [11:0] _2511;
    wire [11:0] _5716;
    wire [11:0] _5717;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2512;
    wire [11:0] _5718;
    wire [11:0] _203;
    reg [11:0] _2350;
    wire [11:0] _2513;
    wire [11:0] _2516;
    wire [11:0] _2517;
    wire [3:0] _5719;
    wire [3:0] _204;
    reg [3:0] _2859;
    reg [7:0] _2876;
    wire [7:0] _5723;
    wire [7:0] _205;
    reg [7:0] _5722;
    wire [7:0] _206;
    wire _5216;
    wire _5217;
    wire [7:0] _5218;
    wire _207;
    wire _3846;
    wire _3844;
    wire _3845;
    wire _3847;
    wire [7:0] _5220;
    wire [6:0] _5730;
    wire [7:0] _5731;
    wire [6:0] _5728;
    wire [7:0] _5729;
    wire [7:0] _5732;
    wire [7:0] _5733;
    wire [7:0] _5734;
    wire [7:0] _5735;
    wire [7:0] _5736;
    wire [7:0] _5724;
    wire [7:0] _5725;
    wire [7:0] _5726;
    wire [7:0] _5727;
    wire [7:0] _5737;
    wire [7:0] _208;
    reg [7:0] g_byte;
    wire [7:0] _5221;
    wire _5222;
    wire [7:0] _5230;
    wire _5215;
    wire [7:0] _5231;
    wire _5232;
    wire [2:0] _5745;
    wire [2:0] _5746;
    wire [2:0] _5747;
    wire [2:0] _5748;
    wire [2:0] _5749;
    wire [2:0] _5739;
    wire [2:0] _5740;
    wire [2:0] _5741;
    wire [2:0] _5742;
    wire [2:0] _5743;
    wire [2:0] _5750;
    wire [2:0] _5752;
    wire [2:0] _209;
    reg [2:0] g_bitpos;
    reg _5240;
    wire _5049;
    wire _5763;
    wire _5764;
    wire [4:0] _5759;
    wire _5761;
    wire _5756;
    wire _5758;
    wire _5762;
    wire _5765;
    wire [7:0] _5766;
    wire [7:0] _5767;
    wire [7:0] _210;
    reg [7:0] _5755;
    wire _5778;
    wire _5779;
    wire [4:0] _5774;
    wire _5776;
    wire _5771;
    wire _5773;
    wire _5777;
    wire _5780;
    wire [7:0] _5781;
    wire [7:0] _5782;
    wire [7:0] _211;
    reg [7:0] _5770;
    wire _5793;
    wire _5794;
    wire [4:0] _5789;
    wire _5791;
    wire _5786;
    wire _5788;
    wire _5792;
    wire _5795;
    wire [7:0] _5796;
    wire [7:0] _5797;
    wire [7:0] _212;
    reg [7:0] _5785;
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
    wire [7:0] _213;
    reg [7:0] _5800;
    wire [31:0] _5973;
    wire [30:0] _5966;
    wire [31:0] _5968;
    wire _5959;
    wire _5960;
    wire [31:0] _5962;
    wire [30:0] _5956;
    wire [31:0] _5958;
    wire [31:0] _5963;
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
    wire [7:0] _214;
    reg [7:0] _5695;
    wire [5:0] _5696;
    wire [5:0] _5952;
    wire _5953;
    wire _5954;
    wire [9:0] _5947;
    wire _5949;
    wire _5950;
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
    wire [7:0] _215;
    reg [7:0] _2236;
    wire _4955;
    wire _5946;
    wire _5951;
    wire _5955;
    wire [31:0] _5964;
    wire [31:0] _5965;
    wire _5847;
    wire _5848;
    wire [4:0] _5843;
    wire _5845;
    wire _5840;
    wire _5842;
    wire _5846;
    wire _5849;
    wire [7:0] _5850;
    wire [7:0] _5851;
    wire [7:0] _216;
    reg [7:0] _5839;
    wire [5:0] _5866;
    wire [5:0] _5861;
    wire [5:0] _5862;
    wire [5:0] _5863;
    wire [5:0] _5864;
    wire [5:0] _5855;
    wire [5:0] _5856;
    wire [5:0] _5857;
    wire [5:0] _5858;
    wire [5:0] _5859;
    wire [5:0] _5865;
    wire [5:0] _5867;
    wire [5:0] _5869;
    wire [5:0] _217;
    reg [5:0] g_left;
    wire _2279;
    wire _2280;
    wire _5042;
    wire _5041;
    wire _5043;
    wire _5044;
    wire [31:0] _5969;
    wire _2206;
    wire [31:0] _5970;
    wire [31:0] _5971;
    wire _5880;
    wire _5881;
    wire [4:0] _5876;
    wire _5878;
    wire _5873;
    wire _5875;
    wire _5879;
    wire _5882;
    wire [7:0] _5883;
    wire [7:0] _5884;
    wire [7:0] _218;
    reg [7:0] _5872;
    wire _5895;
    wire _5896;
    wire [4:0] _5891;
    wire _5893;
    wire _5888;
    wire _5890;
    wire _5894;
    wire _5897;
    wire [7:0] _5898;
    wire [7:0] _5899;
    wire [7:0] _219;
    reg [7:0] _5887;
    wire _5910;
    wire _5911;
    wire [4:0] _5906;
    wire _5908;
    wire _5903;
    wire _5905;
    wire _5909;
    wire _5912;
    wire [7:0] _5913;
    wire [7:0] _5914;
    wire [7:0] _220;
    reg [7:0] _5902;
    wire _5925;
    wire _5926;
    wire [4:0] _5921;
    wire _5923;
    wire _5918;
    wire _5920;
    wire _5924;
    wire _5927;
    wire [7:0] _5928;
    wire [7:0] _5929;
    wire [7:0] _221;
    reg [7:0] _5917;
    wire [31:0] _5939;
    wire _5936;
    wire _5937;
    wire [31:0] _5940;
    wire [30:0] _5933;
    wire [31:0] _5935;
    wire [31:0] _5941;
    wire [30:0] _5930;
    wire [31:0] _5932;
    wire [31:0] _5942;
    wire [31:0] _5943;
    wire [31:0] _5944;
    wire [31:0] _5945;
    wire [31:0] _5972;
    wire [31:0] _5974;
    wire [31:0] _5976;
    wire [31:0] _222;
    reg [31:0] g_crc;
    wire _5048;
    wire _5050;
    wire _5241;
    wire _5242;
    wire _5977;
    wire _5978;
    wire _5980;
    wire _5982;
    wire _223;
    reg g_last;
    wire _3947;
    wire _3944;
    wire _3948;
    wire _5984;
    wire _5985;
    wire _5986;
    wire _5988;
    wire _224;
    reg g_prev;
    wire _3941;
    wire _5989;
    wire _5990;
    wire _225;
    reg _3937;
    wire _3933;
    wire _5992;
    wire _5994;
    wire _5996;
    wire _226;
    reg _3931;
    wire _3927;
    wire _3928;
    wire _3932;
    wire _3934;
    wire _3938;
    wire _3926;
    wire _3942;
    wire _3949;
    wire _3950;
    wire _3951;
    wire [15:0] _6007;
    wire [15:0] _5998;
    wire [15:0] _5999;
    wire [15:0] _6000;
    wire [15:0] _6001;
    wire [15:0] _6002;
    wire [15:0] _6008;
    wire [15:0] _6010;
    wire [15:0] _227;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2274;
    wire _2281;
    wire [2:0] _6027;
    wire [2:0] _6028;
    wire [2:0] _6046;
    wire [2:0] _6048;
    wire [2:0] _228;
    reg [2:0] g_run;
    wire _2204;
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
    reg [7:0] _2195;
    wire [1:0] _2196;
    wire _2198;
    wire _2199;
    wire _2205;
    wire _3838;
    wire _3839;
    wire _3842;
    wire _2188;
    wire _2189;
    reg _2185;
    wire _2186;
    wire _2178;
    wire _2177;
    wire _2176;
    wire _2175;
    wire _2174;
    wire _2173;
    wire _2172;
    wire _2171;
    wire [2:0] _2170;
    reg _2179;
    reg _2182;
    wire _2187;
    wire _2169;
    wire _2190;
    wire _2269;
    wire _2266;
    wire _2138;
    wire [17:0] _2115;
    wire [18:0] _2109;
    reg [18:0] _2112;
    wire _2113;
    wire _2114;
    wire [18:0] _2116;
    wire [17:0] _2107;
    wire _2105;
    wire _2106;
    wire [18:0] _2108;
    wire _2117;
    wire [17:0] _2102;
    wire _2097;
    wire _2096;
    wire _2098;
    wire [16:0] _2092;
    wire _2085;
    wire [1:0] _2086;
    wire [3:0] _2087;
    wire [7:0] _2088;
    wire [15:0] _2089;
    wire [16:0] _2090;
    wire [16:0] _2083;
    wire [16:0] _2091;
    wire _2076;
    wire _6141;
    wire _6138;
    wire _6139;
    wire _6140;
    wire _2141;
    wire _2142;
    wire [15:0] _2082;
    wire [15:0] _6124;
    wire [15:0] _6125;
    wire [15:0] _6126;
    wire [15:0] _6128;
    wire [15:0] _6130;
    wire _6107;
    wire [16:0] _6099;
    reg [16:0] _6102;
    wire [16:0] _6093;
    wire [16:0] _6095;
    reg [16:0] _6098;
    wire _6071;
    wire _6072;
    wire [4:0] _6067;
    wire _6069;
    wire _6064;
    wire _6066;
    wire _6070;
    wire _6073;
    wire [7:0] _6074;
    wire [7:0] _6075;
    wire [7:0] _230;
    reg [7:0] _6063;
    wire [8:0] _6111;
    wire [7:0] _6113;
    wire [7:0] _6114;
    wire [7:0] _6115;
    wire [7:0] _6117;
    wire [7:0] _231;
    reg [7:0] _6084;
    wire [8:0] _6110;
    wire [8:0] _6112;
    wire _6118;
    wire _6119;
    wire _6120;
    wire _6122;
    wire _232;
    reg g_extra_0;
    wire [16:0] _6103;
    wire [16:0] _6089;
    wire _6104;
    wire _2144;
    wire _2145;
    wire _6087;
    wire _6086;
    wire _6088;
    wire _6105;
    wire _6108;
    wire _6085;
    wire _6109;
    wire [15:0] _6132;
    wire _6080;
    wire _6077;
    wire _6076;
    wire _6078;
    wire _6079;
    wire _6081;
    wire [15:0] _6133;
    wire [15:0] _6135;
    wire [15:0] _233;
    reg [15:0] g_ph;
    wire _2140;
    wire _2070;
    wire _2069;
    wire _2068;
    wire _2067;
    wire _2066;
    wire _2065;
    wire _2064;
    wire _2063;
    reg _2071;
    reg _2074;
    wire _2075;
    wire _2094;
    wire _2095;
    wire _2143;
    wire [17:0] _2134;
    wire _2132;
    wire _2133;
    wire [18:0] _2135;
    wire [17:0] _2130;
    wire [14:0] _2121;
    wire [15:0] _2122;
    reg [15:0] _2125;
    wire [18:0] _2127;
    wire _2128;
    wire _2129;
    wire [18:0] _2131;
    wire _2136;
    wire _6136;
    wire _6137;
    wire _6142;
    wire _6144;
    wire _234;
    reg g_hoff;
    wire _2077;
    wire [16:0] _2093;
    wire [18:0] _2099;
    wire _2100;
    wire _2101;
    wire [18:0] _2103;
    wire [17:0] _2058;
    wire [18:0] _2051;
    wire _6152;
    wire _6153;
    wire [4:0] _6148;
    wire _6150;
    wire _6145;
    wire _6147;
    wire _6151;
    wire _6154;
    wire [7:0] _6155;
    wire [7:0] _6156;
    wire [7:0] _235;
    reg [7:0] _2045;
    wire _6164;
    wire _6165;
    wire [4:0] _6160;
    wire _6162;
    wire _6157;
    wire _6159;
    wire _6163;
    wire _6166;
    wire [7:0] _6167;
    wire [7:0] _6168;
    wire [7:0] _236;
    reg [7:0] _2042;
    wire [15:0] _2046;
    wire [14:0] _2047;
    wire [18:0] _2049;
    wire [18:0] _2052;
    reg [18:0] _2055;
    wire _2056;
    wire _2057;
    wire [18:0] _2059;
    wire _2104;
    wire _2118;
    wire _780;
    wire _2037;
    wire _2036;
    wire _2038;
    wire _2119;
    wire _2137;
    wire _2139;
    wire _2265;
    wire _2267;
    wire _2270;
    wire [1:0] _2030;
    wire _2032;
    wire _2033;
    wire _2034;
    wire _2026;
    reg _2023;
    wire _2016;
    wire _2015;
    wire _2014;
    wire _2013;
    wire _2012;
    wire _2011;
    wire _2010;
    wire _2009;
    wire _6176;
    wire _6177;
    wire [4:0] _6172;
    wire _6174;
    wire _6169;
    wire _6171;
    wire _6175;
    wire _6178;
    wire [7:0] _6179;
    wire [7:0] _6180;
    wire [7:0] _237;
    reg [7:0] _2007;
    wire [2:0] _2008;
    reg _2017;
    reg _2020;
    wire _2024;
    wire _2025;
    wire _2027;
    wire _2035;
    wire _2271;
    wire _2004;
    wire _2272;
    wire _2263;
    wire _6418;
    wire _2461;
    wire _6250;
    wire _6251;
    wire _6247;
    wire _6248;
    wire _6252;
    wire _6254;
    wire _1618;
    wire [11:0] _6205;
    wire [11:0] _6206;
    wire [11:0] _6207;
    wire [11:0] _6208;
    wire [11:0] _6194;
    wire [11:0] _6195;
    wire [11:0] _6209;
    wire [11:0] _238;
    reg [11:0] _6190;
    wire [11:0] _6213;
    wire [11:0] _6214;
    wire [3:0] _6191;
    wire [11:0] _6192;
    wire [11:0] _6210;
    wire [11:0] _6211;
    wire [11:0] _6212;
    wire [11:0] _6215;
    wire [11:0] _239;
    reg [11:0] _1605;
    wire [12:0] _1606;
    wire _1612;
    wire _1613;
    wire _6221;
    wire _6222;
    wire _6217;
    wire _6219;
    wire _6223;
    wire _240;
    reg _1602;
    wire _6227;
    wire _241;
    reg _6226;
    wire _6228;
    wire _6229;
    wire _242;
    reg _2853;
    wire _6230;
    wire _243;
    wire _1614;
    wire _1615;
    wire _1616;
    wire _6234;
    wire _6235;
    wire _6232;
    wire _6236;
    wire _244;
    reg _6202;
    wire _6203;
    wire _6198;
    wire _6196;
    wire _6199;
    wire _6204;
    wire _6243;
    wire _6244;
    wire _1591;
    wire _1592;
    wire _6239;
    wire _6186;
    wire _6182;
    wire _6183;
    wire _6184;
    wire _6187;
    wire _6241;
    wire _6245;
    wire _245;
    reg _1599;
    wire _1617;
    wire _1619;
    wire _6256;
    wire _6258;
    wire _246;
    reg _2498;
    wire _2493;
    wire _2494;
    wire _2490;
    wire _2491;
    wire _2492;
    wire _2495;
    wire f_pkt_gh;
    wire _6398;
    wire _6396;
    wire _6390;
    wire _2485;
    wire _2486;
    wire _1986;
    wire _1987;
    wire [12:0] _1981;
    wire _6266;
    wire _6267;
    wire [4:0] _6262;
    wire _6264;
    wire _6259;
    wire _6261;
    wire _6265;
    wire _6268;
    wire [7:0] _6269;
    wire [7:0] _6270;
    wire [7:0] _247;
    reg [7:0] _1978;
    wire _6278;
    wire _6279;
    wire [4:0] _6274;
    wire _6276;
    wire _6271;
    wire _6273;
    wire _6277;
    wire _6280;
    wire [7:0] _6281;
    wire [7:0] _6282;
    wire [7:0] _248;
    reg [7:0] _1974;
    wire [3:0] _1975;
    wire [11:0] _1979;
    wire [12:0] _1980;
    wire [12:0] f_pkt_addr1;
    wire _1983;
    wire _1984;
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
    wire [7:0] _249;
    reg [7:0] _1969;
    wire [3:0] _1966;
    wire [11:0] _1970;
    wire [11:0] _6308;
    wire [11:0] _6305;
    wire _6303;
    wire [11:0] _6306;
    wire _1959;
    wire f_pkt_wr1;
    wire _6296;
    wire _6298;
    wire _6300;
    wire _250;
    reg f_pkt_wv1;
    wire _1938;
    wire _1961;
    wire _1933;
    wire _1927;
    wire [2:0] _1921;
    wire _1916;
    wire g_tx_bit_0;
    wire _1917;
    wire _1918;
    wire _1919;
    wire [2:0] _1922;
    wire _1924;
    wire _1925;
    wire _1886;
    wire _1926;
    wire _1928;
    reg _1931;
    wire _1879;
    wire g_rx_push;
    reg g_push_r;
    wire _1932;
    wire f_pkt_push1;
    wire _1962;
    wire f_pkt_acc1;
    wire [11:0] _6309;
    wire [11:0] _6311;
    wire [11:0] _251;
    reg [11:0] _1965;
    wire _1971;
    wire _1985;
    wire _1988;
    wire _6318;
    wire _6320;
    wire _6322;
    wire _252;
    reg _2481;
    wire _2482;
    wire _2477;
    wire _6324;
    wire _6326;
    wire _253;
    reg _2470;
    wire _2466;
    wire _2467;
    wire _2471;
    wire _2473;
    wire _2478;
    wire _2483;
    wire f_pkt_tx_req1;
    wire _2487;
    wire _2334;
    wire _2335;
    wire [12:0] _2329;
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
    wire [7:0] _254;
    reg [7:0] _2326;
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
    wire [7:0] _255;
    reg [7:0] _2322;
    wire [3:0] _2323;
    wire [11:0] _2327;
    wire [12:0] _2328;
    wire [12:0] f_pkt_addr0;
    wire _2331;
    wire _2332;
    wire _6358;
    wire _6359;
    wire [4:0] _6354;
    wire _6356;
    wire _6351;
    wire _6353;
    wire _6357;
    wire _6360;
    wire [7:0] _6361;
    wire [7:0] _6362;
    wire [7:0] _256;
    reg [7:0] _2317;
    wire [3:0] _2314;
    wire [11:0] _2318;
    wire [11:0] _6370;
    wire [11:0] _6367;
    wire _6365;
    wire [11:0] _6368;
    wire [11:0] _6371;
    wire [11:0] _6373;
    wire [11:0] _257;
    reg [11:0] _2313;
    wire _2319;
    wire _2333;
    wire _2336;
    wire _2456;
    wire _2451;
    wire _2446;
    wire _6381;
    wire _6383;
    wire _258;
    reg _2444;
    wire _2440;
    wire _2441;
    wire _2445;
    wire _2447;
    wire _2452;
    wire _2457;
    wire f_pkt_tx_req0;
    wire _2463;
    wire _2464;
    wire _2465;
    wire f_pkt_g1;
    wire [1:0] _6386;
    wire [1:0] _6388;
    wire [1:0] _259;
    reg [1:0] _1957;
    wire _2307;
    wire _1953;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2305;
    wire _2309;
    wire _2300;
    wire f_pkt_push0;
    wire _2310;
    wire f_pkt_acc0;
    wire _6392;
    wire _6394;
    wire _260;
    reg f_pkt_wv0;
    wire _2459;
    wire _2460;
    wire _6395;
    wire _6397;
    wire _6399;
    wire _6401;
    wire _261;
    reg _1941;
    wire _2438;
    wire _1943;
    wire f_fetch_rd;
    wire _1945;
    wire _1952;
    wire _2437;
    wire _2439;
    wire f_pkt_g0;
    wire _6402;
    wire _6404;
    wire _6406;
    wire _262;
    reg _2455;
    wire _6411;
    wire _6407;
    wire _6408;
    wire _6409;
    wire _6413;
    wire _6364;
    wire _6415;
    wire _6377;
    wire _6375;
    wire _6378;
    wire _6379;
    wire _6417;
    wire _263;
    reg _2450;
    wire _6419;
    wire _264;
    wire _2258;
    wire _6427;
    wire _6428;
    wire [4:0] _6423;
    wire _6425;
    wire _6420;
    wire _6422;
    wire _6426;
    wire _6429;
    wire [7:0] _6430;
    wire [7:0] _6431;
    wire [7:0] _265;
    reg [7:0] _2256;
    wire _2257;
    wire _2259;
    wire _2029;
    wire _2260;
    wire _2261;
    wire _2262;
    wire _2264;
    wire _2273;
    wire _3843;
    wire _3849;
    wire _3853;
    wire _3870;
    wire _3835;
    wire _3833;
    wire _3836;
    wire _6432;
    wire _6433;
    wire _266;
    wire _6435;
    wire [4:0] _6438;
    wire [4:0] _267;
    reg [4:0] _4385;
    reg [8:0] _4595;
    wire [7:0] _4596;
    wire _5273;
    wire _5274;
    wire [7:0] _5275;
    wire _268;
    wire _3862;
    wire _3860;
    wire _3861;
    wire _3863;
    wire [7:0] _5277;
    wire [6:0] _6445;
    wire [7:0] _6446;
    wire [6:0] _6443;
    wire [7:0] _6444;
    wire [7:0] _6447;
    wire [7:0] _6448;
    wire [7:0] _6449;
    wire [7:0] _6450;
    wire [7:0] _6451;
    wire [7:0] _6439;
    wire [7:0] _6440;
    wire [7:0] _6441;
    wire [7:0] _6442;
    wire [7:0] _6452;
    wire [7:0] _269;
    reg [7:0] g_byte_0;
    wire [7:0] _5278;
    wire _5279;
    wire [7:0] _5287;
    wire _5272;
    wire [7:0] _5288;
    wire _5289;
    wire [2:0] _6460;
    wire [5:0] _1870;
    wire [5:0] _1866;
    wire _1871;
    wire _1872;
    wire [9:0] _1862;
    wire _1864;
    wire _1865;
    wire _1873;
    wire _1874;
    wire [2:0] _6461;
    wire [2:0] _6462;
    wire [2:0] _6463;
    wire [2:0] _6464;
    wire [2:0] _6454;
    wire [2:0] _6455;
    wire [2:0] _6456;
    wire [2:0] _6457;
    wire [2:0] _6458;
    wire [2:0] _6465;
    wire [2:0] _6467;
    wire [2:0] _270;
    reg [2:0] g_bitpos_0;
    reg _5297;
    wire _4909;
    wire _6478;
    wire _6479;
    wire [4:0] _6474;
    wire _6476;
    wire _6471;
    wire _6473;
    wire _6477;
    wire _6480;
    wire [7:0] _6481;
    wire [7:0] _6482;
    wire [7:0] _271;
    reg [7:0] _6470;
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
    wire [7:0] _272;
    reg [7:0] _6485;
    wire _6508;
    wire _6509;
    wire [4:0] _6504;
    wire _6506;
    wire _6501;
    wire _6503;
    wire _6507;
    wire _6510;
    wire [7:0] _6511;
    wire [7:0] _6512;
    wire [7:0] _273;
    reg [7:0] _6500;
    wire _6523;
    wire _6524;
    wire [4:0] _6519;
    wire _6521;
    wire _6516;
    wire _6518;
    wire _6522;
    wire _6525;
    wire [7:0] _6526;
    wire [7:0] _6527;
    wire [7:0] _274;
    reg [7:0] _6515;
    wire [31:0] _6688;
    wire [30:0] _6681;
    wire [31:0] _6683;
    wire _6674;
    wire _6675;
    wire [31:0] _6677;
    wire [30:0] _6671;
    wire [31:0] _6673;
    wire [31:0] _6678;
    wire _6535;
    wire _6536;
    wire [4:0] _6531;
    wire _6533;
    wire _6528;
    wire _6530;
    wire _6534;
    wire _6537;
    wire [7:0] _6538;
    wire [7:0] _6539;
    wire [7:0] _275;
    reg [7:0] _5460;
    wire [5:0] _5461;
    wire [5:0] _6667;
    wire _6668;
    wire _6669;
    wire [9:0] _6662;
    wire _6664;
    wire _6665;
    wire _6547;
    wire _6548;
    wire [4:0] _6543;
    wire _6545;
    wire _6540;
    wire _6542;
    wire _6546;
    wire _6549;
    wire [7:0] _6550;
    wire [7:0] _6551;
    wire [7:0] _276;
    reg [7:0] _1869;
    wire _4809;
    wire _6661;
    wire _6666;
    wire _6670;
    wire [31:0] _6679;
    wire _1840;
    wire _1861;
    wire [31:0] _6680;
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
    wire [7:0] _277;
    reg [7:0] _6554;
    wire [5:0] _6581;
    wire [5:0] _6576;
    wire [5:0] _6577;
    wire [5:0] _6578;
    wire [5:0] _6579;
    wire [5:0] _6570;
    wire [5:0] _6571;
    wire [5:0] _6572;
    wire [5:0] _6573;
    wire [5:0] _6574;
    wire [5:0] _6580;
    wire [5:0] _6582;
    wire [5:0] _6584;
    wire [5:0] _278;
    reg [5:0] g_left_0;
    wire _1912;
    wire _1913;
    wire _4902;
    wire _4901;
    wire _4903;
    wire _4904;
    wire [31:0] _6684;
    wire _1839;
    wire [31:0] _6685;
    wire [31:0] _6686;
    wire _6595;
    wire _6596;
    wire [4:0] _6591;
    wire _6593;
    wire _6588;
    wire _6590;
    wire _6594;
    wire _6597;
    wire [7:0] _6598;
    wire [7:0] _6599;
    wire [7:0] _279;
    reg [7:0] _6587;
    wire _6610;
    wire _6611;
    wire [4:0] _6606;
    wire _6608;
    wire _6603;
    wire _6605;
    wire _6609;
    wire _6612;
    wire [7:0] _6613;
    wire [7:0] _6614;
    wire [7:0] _280;
    reg [7:0] _6602;
    wire _6625;
    wire _6626;
    wire [4:0] _6621;
    wire _6623;
    wire _6618;
    wire _6620;
    wire _6624;
    wire _6627;
    wire [7:0] _6628;
    wire [7:0] _6629;
    wire [7:0] _281;
    reg [7:0] _6617;
    wire _6640;
    wire _6641;
    wire [4:0] _6636;
    wire _6638;
    wire _6633;
    wire _6635;
    wire _6639;
    wire _6642;
    wire [7:0] _6643;
    wire [7:0] _6644;
    wire [7:0] _282;
    reg [7:0] _6632;
    wire [31:0] _6654;
    wire _6651;
    wire _6652;
    wire [31:0] _6655;
    wire [30:0] _6648;
    wire [31:0] _6650;
    wire [31:0] _6656;
    wire [30:0] _6645;
    wire [31:0] _6647;
    wire [31:0] _6657;
    wire [31:0] _6658;
    wire [31:0] _6659;
    wire [31:0] _6660;
    wire [31:0] _6687;
    wire [31:0] _6689;
    wire [31:0] _6691;
    wire [31:0] _283;
    reg [31:0] g_crc_0;
    wire _4908;
    wire _4910;
    wire _5298;
    wire _5299;
    wire _6692;
    wire _6693;
    wire _6695;
    wire _6697;
    wire _284;
    reg g_last_0;
    wire _4004;
    wire _4001;
    wire _4005;
    wire _6699;
    wire _6700;
    wire _6701;
    wire _6703;
    wire _285;
    reg g_prev_0;
    wire _3998;
    wire _6704;
    wire _6705;
    wire _286;
    reg _3994;
    wire _3990;
    wire _6707;
    wire _6709;
    wire _6711;
    wire _287;
    reg _3988;
    wire _3984;
    wire _3985;
    wire _3989;
    wire _3991;
    wire _3995;
    wire _3983;
    wire _3999;
    wire _4006;
    wire _4007;
    wire _4008;
    wire [15:0] _6722;
    wire [15:0] _6713;
    wire [15:0] _6714;
    wire [15:0] _6715;
    wire [15:0] _6716;
    wire [15:0] _6717;
    wire [15:0] _6723;
    wire [15:0] _6725;
    wire [15:0] _288;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1907;
    wire _1914;
    wire [2:0] _6742;
    wire [2:0] _6743;
    wire [2:0] _6761;
    wire [2:0] _6763;
    wire [2:0] _289;
    reg [2:0] g_run_0;
    wire _1837;
    wire _6771;
    wire _6772;
    wire [4:0] _6767;
    wire _6769;
    wire _6764;
    wire _6766;
    wire _6770;
    wire _6773;
    wire [7:0] _6774;
    wire [7:0] _6775;
    wire [7:0] _290;
    reg [7:0] _1828;
    wire [1:0] _1829;
    wire _1831;
    wire _1832;
    wire _1838;
    wire _3854;
    wire _3855;
    wire _3858;
    wire _1821;
    wire _1822;
    reg _1818;
    wire _1819;
    wire _1811;
    wire _1810;
    wire _1809;
    wire _1808;
    wire _1807;
    wire _1806;
    wire _1805;
    wire _1804;
    wire [2:0] _1803;
    reg _1812;
    reg _1815;
    wire _1820;
    wire _1802;
    wire _1823;
    wire _1902;
    wire _1777;
    wire _1778;
    wire _1899;
    wire _1898;
    wire _1900;
    wire _1903;
    wire _1904;
    wire _1905;
    wire _1896;
    wire _1895;
    wire _1897;
    wire _1906;
    wire _3859;
    wire _3865;
    wire _6776;
    wire _6777;
    wire _6778;
    wire _6782;
    wire _6302;
    wire _6784;
    wire _6315;
    wire _6313;
    wire _6316;
    wire _6317;
    wire _6786;
    wire _291;
    reg _2476;
    wire _6788;
    wire _292;
    wire _1891;
    wire _6796;
    wire _6797;
    wire [4:0] _6792;
    wire _6794;
    wire _6789;
    wire _6791;
    wire _6795;
    wire _6798;
    wire [7:0] _6799;
    wire [7:0] _6800;
    wire [7:0] _293;
    reg [7:0] _1889;
    wire _1890;
    wire _1892;
    wire _1893;
    wire _1894;
    wire _5342;
    wire _5341;
    wire _5343;
    wire _5344;
    wire _5346;
    wire [15:0] _6811;
    wire [15:0] _6813;
    wire [15:0] _294;
    reg [15:0] g_ph_0;
    wire _1773;
    wire _1703;
    wire _1702;
    wire _1701;
    wire _1700;
    wire _1699;
    wire _1698;
    wire _1697;
    wire [7:0] _296;
    reg [7:0] _1695;
    wire _1696;
    reg _1704;
    reg _1707;
    wire _1708;
    wire _1727;
    wire _1728;
    wire _1776;
    wire [17:0] _1767;
    wire _1765;
    wire _1766;
    wire [18:0] _1768;
    wire [17:0] _1763;
    wire [14:0] _1754;
    wire [15:0] _1755;
    reg [15:0] _1758;
    wire [18:0] _1760;
    wire _1761;
    wire _1762;
    wire [18:0] _1764;
    wire _1769;
    wire _6814;
    wire _6815;
    wire _6820;
    wire _6822;
    wire _297;
    reg g_hoff_0;
    wire _1710;
    wire [16:0] _1726;
    wire [18:0] _1732;
    wire _1733;
    wire _1734;
    wire [18:0] _1736;
    wire [17:0] _1688;
    wire [18:0] _1681;
    wire _6830;
    wire _6831;
    wire [4:0] _6826;
    wire _6828;
    wire _6823;
    wire _6825;
    wire _6829;
    wire _6832;
    wire [7:0] _6833;
    wire [7:0] _6834;
    wire [7:0] _298;
    reg [7:0] _1675;
    wire _6842;
    wire _6843;
    wire [4:0] _6838;
    wire _6840;
    wire _6835;
    wire _6837;
    wire _6841;
    wire _6844;
    wire [7:0] _6845;
    wire [7:0] _6846;
    wire [7:0] _299;
    reg [7:0] _1672;
    wire [15:0] _1676;
    wire [14:0] _1677;
    wire [18:0] _1679;
    wire [18:0] _1682;
    reg [18:0] _1685;
    wire _1686;
    wire _1687;
    wire [18:0] _1689;
    wire _1737;
    wire _1751;
    wire _794;
    wire _1667;
    wire _1666;
    wire _1668;
    wire _1752;
    wire _1770;
    wire _1772;
    wire _1798;
    wire [1:0] _1660;
    wire _1662;
    wire _1663;
    wire _1664;
    wire _1656;
    reg _1653;
    wire _1646;
    wire _1645;
    wire _1644;
    wire _1643;
    wire _1642;
    wire _1641;
    wire _1640;
    wire _1639;
    wire _6854;
    wire _6855;
    wire [4:0] _6850;
    wire _6852;
    wire _6847;
    wire _6849;
    wire _6853;
    wire _6856;
    wire [7:0] _6857;
    wire [7:0] _6858;
    wire [7:0] _300;
    reg [7:0] _1637;
    wire [2:0] _1638;
    reg _1647;
    reg _1650;
    wire _1654;
    wire _1655;
    wire _1657;
    wire _1665;
    wire _1801;
    wire _1634;
    wire _1824;
    wire _6866;
    wire _6867;
    wire [4:0] _6862;
    wire _6864;
    wire _6859;
    wire _6861;
    wire _6865;
    wire _6868;
    wire [7:0] _6869;
    wire [7:0] _6870;
    wire [7:0] _301;
    reg [7:0] _1631;
    wire _1632;
    wire _1628;
    wire _1633;
    wire _1825;
    wire [1:0] _6932;
    wire _1885;
    wire [1:0] _6934;
    wire _6568;
    wire [1:0] _6941;
    wire _3960;
    wire [1:0] _6948;
    wire _3703;
    wire _3704;
    wire [1:0] _6950;
    wire [1:0] _302;
    reg [1:0] g_mode;
    wire _1659;
    wire _2472;
    wire [1:0] _6951;
    wire [1:0] _303;
    wire _6959;
    wire _6960;
    wire [4:0] _6955;
    wire _6957;
    wire _6952;
    wire _6954;
    wire _6958;
    wire _6961;
    wire [7:0] _6962;
    wire _4117;
    wire _4118;
    wire [7:0] _6963;
    wire [7:0] _304;
    reg [7:0] _2001;
    wire _2002;
    wire _3904;
    wire _3905;
    wire _3907;
    wire _3909;
    wire _3913;
    wire _3914;
    wire _3917;
    wire [1:0] _6977;
    wire [1:0] _7029;
    wire _2252;
    wire [1:0] _7031;
    wire _5853;
    wire [1:0] _7038;
    wire _3903;
    wire [1:0] _7045;
    wire [2:0] _2590;
    wire [2:0] _2589;
    wire [2:0] _2588;
    wire [2:0] _2587;
    reg [2:0] f_w_tx_pin;
    wire _2583;
    wire _2582;
    wire _2581;
    wire _2580;
    reg _2584;
    wire _6964;
    wire _6965;
    wire [2:0] _6967;
    wire [2:0] _305;
    wire _3661;
    wire _3662;
    wire [1:0] _7047;
    wire [1:0] _306;
    reg [1:0] g_mode_0;
    wire _1998;
    wire _2003;
    wire _2192;
    wire _2207;
    wire _2228;
    wire _2241;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2299;
    wire _3654;
    wire _5145;
    wire _7049;
    wire [7:0] _7050;
    wire [7:0] _7051;
    wire [7:0] _307;
    reg [7:0] _1430;
    wire _3655;
    wire _5146;
    wire _308;
    wire _4399;
    wire _4401;
    wire _7052;
    wire [5:0] _7058;
    reg [5:0] _7061;
    wire [5:0] _309;
    wire f_tx_empty;
    wire _7068;
    wire _7070;
    wire _7065;
    wire [1:0] _3830;
    wire [1:0] _3828;
    wire [1:0] _3827;
    wire [1:0] _3826;
    wire [1:0] _3825;
    reg [1:0] _3829;
    wire [1:0] f_a_tx_op;
    wire _7063;
    wire _7066;
    wire _7067;
    wire _7071;
    wire _310;
    reg f_tx_last;
    wire _1013;
    wire _1012;
    wire _1014;
    wire _1015;
    wire _1016;
    wire [3:0] _1010;
    reg _1017;
    wire _1018;
    wire [15:0] _1005;
    wire _1007;
    wire [15:0] _995;
    wire [15:0] _994;
    wire _992;
    wire _993;
    wire [15:0] _996;
    wire [16:0] _997;
    wire [16:0] _998;
    reg [16:0] _1001;
    wire _1002;
    wire _1003;
    wire [15:0] _987;
    wire _989;
    wire [16:0] _980;
    wire [15:0] _932;
    wire [15:0] _931;
    wire _929;
    wire _930;
    wire [15:0] _933;
    wire [16:0] _934;
    wire [16:0] _981;
    reg [16:0] _984;
    wire [16:0] _927;
    wire _985;
    wire _986;
    wire _990;
    wire _1004;
    wire [15:0] _7092;
    wire [15:0] _7086;
    wire _7082;
    wire _7083;
    wire _7084;
    wire [15:0] _7087;
    wire _7079;
    wire _7080;
    wire [15:0] _7093;
    wire [15:0] _7095;
    wire [15:0] _311;
    reg [15:0] _437;
    wire _1264;
    wire [2:0] _1266;
    wire _1261;
    wire [2:0] _1263;
    wire _1267;
    wire [2:0] _1268;
    wire _1256;
    wire [2:0] _1258;
    wire _1253;
    wire [2:0] _1255;
    wire _1259;
    wire [2:0] _1260;
    wire _1269;
    wire [2:0] _1270;
    wire _1246;
    wire [2:0] _1248;
    wire _1243;
    wire [2:0] _1245;
    wire _1249;
    wire [2:0] _1250;
    wire _1238;
    wire [2:0] _1240;
    wire [7:0] _1233;
    wire [7:0] _1232;
    wire _1230;
    wire _1231;
    wire [7:0] _1234;
    wire _1235;
    wire [2:0] _1237;
    wire _1241;
    wire [2:0] _1242;
    wire _1251;
    wire [2:0] _1252;
    wire _1271;
    wire [2:0] _1272;
    reg [2:0] f_adjage3;
    wire _1128;
    wire [2:0] _1130;
    wire _1125;
    wire [2:0] _1127;
    wire _1131;
    wire [2:0] _1132;
    wire _1120;
    wire [2:0] _1122;
    wire _1117;
    wire [2:0] _1119;
    wire _1123;
    wire [2:0] _1124;
    wire _1133;
    wire [2:0] _1134;
    wire _1110;
    wire [2:0] _1112;
    wire _1107;
    wire [2:0] _1109;
    wire _1113;
    wire [2:0] _1114;
    wire _1102;
    wire [2:0] _1104;
    wire [7:0] _1097;
    wire _7098;
    wire [127:0] _7099;
    wire _7096;
    wire [127:0] _7100;
    wire [127:0] _312;
    reg [127:0] _383;
    wire [7:0] _1096;
    wire _1094;
    wire _1095;
    wire [7:0] _1098;
    wire _1099;
    wire [2:0] _1101;
    wire _1105;
    wire [2:0] _1106;
    wire _1115;
    wire [2:0] _1116;
    wire _1135;
    wire [2:0] _1136;
    reg [2:0] f_adjage2;
    wire _971;
    wire [2:0] _973;
    wire _968;
    wire [2:0] _970;
    wire _974;
    wire [2:0] _975;
    wire _963;
    wire [2:0] _965;
    wire _960;
    wire [2:0] _962;
    wire _966;
    wire [2:0] _967;
    wire _976;
    wire [2:0] _977;
    wire _953;
    wire [2:0] _955;
    wire _950;
    wire [2:0] _952;
    wire _956;
    wire [2:0] _957;
    wire _945;
    wire [2:0] _947;
    wire [7:0] _940;
    wire _7103;
    wire [127:0] _7104;
    wire _7101;
    wire [127:0] _7105;
    wire [127:0] _313;
    reg [127:0] _386;
    wire [7:0] _939;
    wire _937;
    wire _938;
    wire [7:0] _941;
    wire _942;
    wire [2:0] _944;
    wire _948;
    wire [2:0] _949;
    wire _958;
    wire [2:0] _959;
    wire _978;
    wire [2:0] _979;
    reg [2:0] f_adjage1;
    wire [2:0] _688;
    wire [2:0] _685;
    wire _7107;
    wire [2:0] _7109;
    wire _7106;
    wire [2:0] _7110;
    wire [2:0] _314;
    reg [2:0] f_tage0;
    wire _680;
    wire _681;
    wire _675;
    wire _682;
    wire _683;
    wire [2:0] _686;
    wire _672;
    wire _673;
    wire _671;
    wire _674;
    wire [2:0] _689;
    wire _668;
    wire _669;
    wire [2:0] _690;
    wire _666;
    wire [2:0] _691;
    wire [2:0] _662;
    wire [2:0] _659;
    wire _7112;
    wire [2:0] _7114;
    wire _7111;
    wire [2:0] _7115;
    wire [2:0] _315;
    reg [2:0] f_tage1;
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
    wire _692;
    wire [2:0] _693;
    wire [2:0] _634;
    wire [2:0] _631;
    wire _7117;
    wire [2:0] _7119;
    wire _7116;
    wire [2:0] _7120;
    wire [2:0] _316;
    reg [2:0] f_tage2;
    wire _626;
    wire _627;
    wire _621;
    wire _628;
    wire _629;
    wire [2:0] _632;
    wire _618;
    wire _619;
    wire _617;
    wire _620;
    wire [2:0] _635;
    wire _614;
    wire _615;
    wire [2:0] _636;
    wire _612;
    wire [2:0] _637;
    wire [2:0] _608;
    wire [2:0] _605;
    wire _7122;
    wire [2:0] _7124;
    wire _7121;
    wire [2:0] _7125;
    wire [2:0] _317;
    reg [2:0] f_tage3;
    wire _600;
    wire _601;
    wire _595;
    wire _602;
    wire _603;
    wire [2:0] _606;
    wire _592;
    wire _593;
    wire _591;
    wire _594;
    wire [2:0] _609;
    wire _588;
    wire _589;
    wire [2:0] _610;
    wire _586;
    wire [2:0] _611;
    wire _638;
    wire [2:0] _639;
    wire _694;
    wire [2:0] _695;
    wire [2:0] _578;
    wire [2:0] _575;
    wire _7127;
    wire [2:0] _7129;
    wire _7126;
    wire [2:0] _7130;
    wire [2:0] _318;
    reg [2:0] f_tage4;
    wire _570;
    wire _571;
    wire _565;
    wire _572;
    wire _573;
    wire [2:0] _576;
    wire _562;
    wire _563;
    wire _561;
    wire _564;
    wire [2:0] _579;
    wire _558;
    wire _559;
    wire [2:0] _580;
    wire _556;
    wire [2:0] _581;
    wire [2:0] _552;
    wire [2:0] _549;
    wire _7132;
    wire [2:0] _7134;
    wire _7131;
    wire [2:0] _7135;
    wire [2:0] _319;
    reg [2:0] f_tage5;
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
    wire _582;
    wire [2:0] _583;
    wire [2:0] _524;
    wire [2:0] _521;
    wire _7137;
    wire [2:0] _7139;
    wire _7136;
    wire [2:0] _7140;
    wire [2:0] _320;
    reg [2:0] f_tage6;
    wire _516;
    wire _517;
    wire _511;
    wire _518;
    wire _519;
    wire [2:0] _522;
    wire _508;
    wire _509;
    wire _507;
    wire _510;
    wire [2:0] _525;
    wire _504;
    wire _505;
    wire [2:0] _526;
    wire _502;
    wire [2:0] _527;
    wire [2:0] _498;
    wire [2:0] _495;
    wire _7142;
    wire [2:0] _7144;
    wire _7141;
    wire [2:0] _7145;
    wire [2:0] _321;
    reg [2:0] f_tage7;
    wire _476;
    wire _477;
    wire _471;
    wire _478;
    wire _493;
    wire [2:0] _496;
    wire _468;
    wire _469;
    wire _467;
    wire _470;
    wire [2:0] _499;
    wire _464;
    wire _465;
    wire [2:0] _500;
    wire [7:0] _460;
    wire _7148;
    wire [127:0] _7149;
    wire _7146;
    wire [127:0] _7150;
    wire [127:0] _322;
    reg [127:0] _389;
    wire [7:0] _459;
    wire _457;
    wire _458;
    wire [7:0] _461;
    wire _462;
    wire [2:0] _501;
    wire _528;
    wire [2:0] _529;
    wire _584;
    wire [2:0] _585;
    wire _696;
    wire [2:0] _697;
    reg [2:0] f_adjage0;
    reg [2:0] _7089;
    wire [2:0] _7091;
    wire [15:0] _7165;
    wire [15:0] _7162;
    wire _7158;
    wire _7159;
    wire [8:0] _490;
    wire _491;
    wire [5:0] _488;
    wire [5:0] _487;
    wire _489;
    wire [8:0] _7151;
    wire [8:0] _7152;
    wire [8:0] _7154;
    wire [8:0] _323;
    reg [8:0] _483;
    wire [2:0] _484;
    wire _486;
    wire [1:0] _480;
    reg f_tick;
    wire _7160;
    wire [15:0] _7163;
    wire _7155;
    wire _7156;
    wire [15:0] _7166;
    wire [15:0] _7168;
    wire [15:0] _324;
    reg [15:0] _434;
    wire [1:0] _923;
    reg [15:0] _924;
    wire _926;
    wire _1008;
    wire [1:0] _417;
    wire [3:0] _418;
    wire [7:0] _419;
    wire [111:0] _891;
    wire [7:0] f_chgmask3;
    wire [111:0] _885;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7191;
    wire [7:0] _7192;
    wire [7:0] _7193;
    wire [7:0] f_watch;
    wire [7:0] _7188;
    wire [7:0] _7189;
    wire [7:0] _7194;
    wire _7184;
    wire [3:0] _7177;
    wire _7179;
    wire _7174;
    wire _7175;
    wire _7172;
    wire _7170;
    wire _7171;
    wire _7173;
    wire _7176;
    wire _7180;
    wire _7185;
    wire _325;
    reg _7183;
    wire _7186;
    wire [7:0] _7195;
    reg [7:0] _7198;
    wire [7:0] f_kept;
    wire [7:0] _420;
    reg [7:0] _414;
    wire [7:0] f_chg_now;
    wire _7200;
    wire [7:0] _7202;
    wire _7199;
    wire [7:0] _7203;
    wire [7:0] _7205;
    wire [7:0] _327;
    reg [7:0] f_changed;
    wire [7:0] _416;
    wire [7:0] f_changed_all;
    wire [7:0] _917;
    wire _919;
    wire _920;
    wire [7:0] f_chgmask1;
    wire _916;
    wire _921;
    wire [7:0] _910;
    wire [7:0] _908;
    wire [7:0] _329;
    reg [7:0] _395;
    reg [7:0] _398;
    wire [7:0] _909;
    wire [7:0] _911;
    wire _913;
    wire [111:0] _879;
    wire f_valid1;
    wire _914;
    wire _922;
    wire _1009;
    wire _1019;
    wire _1058;
    wire _1059;
    wire _1063;
    wire f_fire1;
    wire [1:0] _1226;
    wire [1:0] f_winner;
    reg [2:0] _7076;
    wire [2:0] f_a_rst;
    wire _7206;
    wire _2551;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7207;
    wire [15:0] _7217;
    wire [15:0] _7219;
    wire [15:0] _330;
    reg [15:0] f_clk0;
    wire [1:0] _2787;
    reg [15:0] _2788;
    wire [15:0] _2786;
    wire _2789;
    wire [63:0] _479;
    wire _2784;
    wire _2782;
    wire _2783;
    wire _2785;
    wire _2790;
    wire _2795;
    wire _2817;
    wire f_viol_now;
    wire [2:0] _7225;
    wire [2:0] _7228;
    wire _7221;
    wire [2:0] _7229;
    wire _7220;
    wire [2:0] _7232;
    wire [2:0] _7234;
    wire [2:0] _331;
    reg [2:0] f_beat;
    wire _7237;
    wire [127:0] _7238;
    wire _7235;
    wire [127:0] _7239;
    wire [127:0] _332;
    reg [127:0] _380;
    wire [511:0] _390;
    wire [111:0] _391;
    wire f_valid0;
    wire _405;
    wire _427;
    wire _727;
    wire _817;
    wire _864;
    wire f_in_eval;
    wire _865;
    wire _874;
    wire f_fire0;
    wire _1316;
    wire _1317;
    wire _1427;
    wire [1:0] _7503;
    wire _7488;
    wire [1:0] _7490;
    wire _7486;
    wire [1:0] _7504;
    wire _7485;
    wire [1:0] _7507;
    wire _7242;
    wire _7241;
    wire _7243;
    wire _7244;
    wire _333;
    reg _2549;
    wire [1:0] _7509;
    wire [5:0] _7247;
    wire _7246;
    wire [5:0] _7248;
    wire [5:0] _7249;
    wire [5:0] _334;
    reg [5:0] _2542;
    wire [6:0] _2543;
    wire _2544;
    wire [5:0] _7252;
    wire _7251;
    wire [5:0] _7253;
    wire [5:0] _7254;
    wire [5:0] _335;
    reg [5:0] _2537;
    wire gnd;
    wire [6:0] _2538;
    wire _2539;
    wire _2545;
    wire [7:0] _7261;
    wire [7:0] _7262;
    wire [7:0] _336;
    reg [7:0] _7257;
    wire [7:0] _7269;
    wire [7:0] _7270;
    wire [7:0] _337;
    reg [7:0] _7265;
    wire [7:0] _7277;
    wire [7:0] _7278;
    wire [7:0] _338;
    reg [7:0] _7273;
    wire [7:0] _7285;
    wire [7:0] _7286;
    wire [7:0] _339;
    reg [7:0] _7281;
    wire [31:0] _7474;
    wire [31:0] _7472;
    wire [31:0] _7401;
    wire [30:0] _7399;
    wire [31:0] _7400;
    wire [31:0] _7402;
    wire [30:0] _7396;
    wire [31:0] _7397;
    wire [30:0] _7389;
    wire [31:0] _7390;
    wire [31:0] _7392;
    wire [30:0] _7386;
    wire [31:0] _7387;
    wire [30:0] _7379;
    wire [31:0] _7380;
    wire [31:0] _7382;
    wire [30:0] _7376;
    wire [31:0] _7377;
    wire [30:0] _7369;
    wire [31:0] _7370;
    wire [31:0] _7372;
    wire [30:0] _7366;
    wire [31:0] _7367;
    wire [30:0] _7359;
    wire [31:0] _7360;
    wire [31:0] _7362;
    wire [30:0] _7356;
    wire [31:0] _7357;
    wire [30:0] _7349;
    wire [31:0] _7350;
    wire [31:0] _7352;
    wire [30:0] _7346;
    wire [31:0] _7347;
    wire [30:0] _7339;
    wire [31:0] _7340;
    wire [31:0] _7342;
    wire [30:0] _7336;
    wire [31:0] _7337;
    wire [30:0] _7329;
    wire [31:0] _7330;
    wire [31:0] _7332;
    wire [30:0] _7326;
    wire [31:0] _7327;
    wire [7:0] _7320;
    wire [7:0] _7319;
    wire [7:0] _7318;
    wire [7:0] _7317;
    wire [7:0] _7316;
    wire [7:0] _7315;
    wire [7:0] _7314;
    wire [7:0] _7313;
    wire [7:0] _7312;
    wire [7:0] _7311;
    wire [7:0] _7310;
    wire [7:0] _7309;
    wire [7:0] _7308;
    wire [7:0] _7307;
    wire [7:0] _7306;
    wire [127:0] _341;
    wire [7:0] _7305;
    wire [3:0] _7302;
    wire [3:0] _7304;
    reg [7:0] _7321;
    wire [31:0] _7322;
    wire _7299;
    wire _7300;
    wire [31:0] _7404;
    wire [31:0] _7297;
    wire [31:0] _7405;
    wire [31:0] _342;
    reg [31:0] _7295;
    wire [31:0] _7323;
    wire _7324;
    wire [31:0] _7333;
    wire _7334;
    wire [31:0] _7343;
    wire _7344;
    wire [31:0] _7353;
    wire _7354;
    wire [31:0] _7363;
    wire _7364;
    wire [31:0] _7373;
    wire _7374;
    wire [31:0] _7383;
    wire _7384;
    wire [31:0] _7393;
    wire _7394;
    wire [31:0] _7403;
    wire [31:0] _7473;
    wire f_sw_match;
    wire _7476;
    wire _7478;
    wire _1950;
    wire _1949;
    wire f_store_we;
    wire _7466;
    wire _7467;
    wire _7469;
    wire _7471;
    wire [6:0] _1607;
    wire _7418;
    wire [6:0] _7412;
    wire [6:0] _7413;
    wire [6:0] _7414;
    wire [6:0] _343;
    reg [6:0] _7408;
    wire _7416;
    wire _7419;
    wire [6:0] _7421;
    wire [6:0] _7422;
    wire [6:0] _344;
    reg [6:0] _1609;
    wire [12:0] _1611;
    wire [12:0] _7425;
    wire [12:0] _7426;
    wire [12:0] _7424;
    wire [12:0] _7427;
    wire [12:0] _345;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7462;
    wire [3:0] _7409;
    wire _7411;
    wire _7430;
    wire _7431;
    wire _346;
    reg _4043;
    wire f_spec_we;
    wire [3:0] _7258;
    wire _7260;
    wire _7434;
    wire [3:0] _7266;
    wire _7268;
    wire _7436;
    wire [3:0] _7274;
    wire _7276;
    wire _7438;
    wire [3:0] _7282;
    wire _7284;
    wire _7440;
    wire _3885;
    wire _3882;
    wire _3883;
    wire _3880;
    wire _3881;
    wire _3884;
    wire _3886;
    wire _7441;
    wire _347;
    reg _7456;
    wire [3:0] _2505;
    wire _2507;
    wire _7444;
    wire _1582;
    wire _1583;
    wire _7445;
    wire _348;
    reg _1948;
    wire _7453;
    wire _7457;
    wire _7458;
    wire _7459;
    wire _7464;
    wire _7291;
    wire _7448;
    wire _7447;
    wire _7449;
    wire _7450;
    wire _349;
    reg _7289;
    wire _7290;
    wire _7292;
    wire _7452;
    wire _7465;
    wire _350;
    reg f_sweeping;
    wire _7479;
    wire _351;
    reg f_image_valid;
    wire _7482;
    wire [3:0] _3799;
    wire _7481;
    wire _7483;
    wire _3795;
    wire _3796;
    wire _3792;
    wire _3793;
    wire _3790;
    wire _1479;
    wire _1474;
    wire _1480;
    wire _3791;
    wire _3794;
    wire _3797;
    wire _7484;
    wire _352;
    reg _2530;
    wire _2534;
    wire _2546;
    wire [1:0] _7511;
    wire [1:0] _353;
    reg [1:0] _375;
    wire _1547;
    wire _2777;
    wire _354;
    wire [7:0] _7575;
    wire [3:0] _7572;
    reg [7:0] _7589;
    wire _7571;
    wire [7:0] _7607;
    wire [12:0] _7530;
    wire [15:0] _7532;
    wire [15:0] _7529;
    wire [2:0] _7524;
    wire _7526;
    wire _7523;
    wire _7527;
    wire [15:0] _7533;
    wire [7:0] _7519;
    wire [15:0] _7520;
    wire [7:0] _7516;
    wire [15:0] _7517;
    wire _7515;
    wire [15:0] _7518;
    wire _7513;
    wire [15:0] _7521;
    wire [15:0] _7534;
    wire [15:0] _7535;
    wire [15:0] _355;
    reg [15:0] _1567;
    wire _7570;
    wire [7:0] _7630;
    wire [2:0] _1481;
    reg [7:0] _7654;
    wire _357;
    reg _1493;
    reg _1496;
    wire [6:0] _7536;
    wire [6:0] _7537;
    wire [6:0] _358;
    reg [6:0] _1490;
    wire [7:0] _1497;
    wire _7543;
    wire [7:0] _7544;
    wire [7:0] _7545;
    wire [7:0] _7547;
    wire [7:0] _359;
    reg [7:0] _1477;
    wire _1478;
    wire [1:0] _7552;
    wire _7549;
    wire _7550;
    wire [1:0] _7553;
    wire _1467;
    wire _1468;
    wire [1:0] _7554;
    wire [1:0] _7556;
    wire [1:0] _360;
    reg [1:0] _1471;
    wire _1473;
    wire _7568;
    wire [7:0] _7655;
    wire [6:0] _7565;
    wire [7:0] _7567;
    wire [2:0] _7558;
    wire _1461;
    wire _1457;
    wire _1462;
    wire [2:0] _7559;
    wire [2:0] _7561;
    wire [2:0] _361;
    reg [2:0] _1465;
    wire _4026;
    wire [7:0] _7656;
    reg _1460;
    wire _363;
    reg _1453;
    reg _1456;
    wire _4019;
    wire _4020;
    wire _4021;
    wire [7:0] _7657;
    wire _7540;
    reg _7539;
    wire _7541;
    wire [7:0] _7661;
    wire [7:0] _364;
    reg [7:0] _7564;
    wire _7662;
    wire vdd;
    wire _366;
    wire _368;
    wire _370;
    reg _1447;
    reg _1449;
    wire _1450;
    wire _7663;
    assign _1537 = _61[11:0];
    assign _1534 = _1527 < _1524;
    assign _1535 = _1509 & _1534;
    assign _1536 = _1535 ? _1524 : _1527;
    assign _1538 = _1536 < _1537;
    assign _1539 = _1538 ? _1537 : _1536;
    assign _1540 = _1520 ? _1536 : _1539;
    assign _1526 = 12'b000000000000;
    assign _1309 = 12'b111111111111;
    assign _1306 = _1304[11:0];
    assign _1303 = 13'b0000000000000;
    assign _1300 = 10'b0000000000;
    assign _1301 = { _1300,
                     _1297 };
    assign _1302 = _1293 - _1301;
    assign _1296 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1276 = f_adjage0;
        1:
            _1276 = f_adjage1;
        2:
            _1276 = f_adjage2;
        default:
            _1276 = f_adjage3;
        endcase
    end
    assign _1 = _1276;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1297 <= _1296;
        else
            _1297 <= _1;
    end
    assign _1298 = { _1300,
                     _1297 };
    assign _1283 = 13'b1111111111111;
    assign _1282 = _1280[12:0];
    assign _1277 = 16'b0001111111111111;
    assign _1281 = _1277 < _1280;
    assign _1284 = _1281 ? _1283 : _1282;
    assign _2 = _1284;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1293 <= _1303;
        else
            _1293 <= _2;
    end
    assign _1299 = _1293 < _1298;
    assign _1304 = _1299 ? _1303 : _1302;
    assign _1290 = 13'b0111111111111;
    assign _1305 = _1290 < _1304;
    assign _1308 = _1305 ? _1309 : _1306;
    assign _1288 = 1'b0;
    assign _1285 = 16'b1111111111111111;
    assign _1286 = _1280 == _1285;
    assign _3 = _1286;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1289 <= _1288;
        else
            _1289 <= _3;
    end
    assign _1310 = _1289 ? _1309 : _1308;
    assign _4 = _1310;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1527 <= _1526;
        else
            _1527 <= _4;
    end
    assign _1313 = _1280[11:0];
    always @* begin
        case (f_winner)
        0:
            _1279 = _428;
        1:
            _1279 = _923;
        2:
            _1279 = _1080;
        default:
            _1279 = _1278;
        endcase
    end
    always @* begin
        case (_1279)
        0:
            _1280 = f_clk0;
        1:
            _1280 = _434;
        2:
            _1280 = _437;
        default:
            _1280 = _437;
        endcase
    end
    assign _1311 = 16'b0000111111111111;
    assign _1312 = _1311 < _1280;
    assign _1315 = _1312 ? _1309 : _1313;
    assign _5 = _1315;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1524 <= _1526;
        else
            _1524 <= _5;
    end
    assign _1528 = _1524 < _1527;
    assign _1529 = _1509 & _1528;
    assign _1530 = _1529 ? _1524 : _1527;
    assign _1521 = _61[23:12];
    assign _1531 = _1521 < _1530;
    assign _1532 = _1531 ? _1521 : _1530;
    assign _1519 = 8'b00000000;
    assign _1520 = _1504 == _1519;
    assign _1533 = _1520 ? _1530 : _1532;
    assign _1517 = 8'b11111111;
    assign _1516 = _1514[7:0];
    assign _1511 = 2'b10;
    assign _1510 = 2'b01;
    assign _1444 = _1440 == _1443;
    assign _1436 = _1432 & _1435;
    assign _1445 = _1436 & _1444;
    assign _6 = _1445;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1509 <= _1288;
        else
            _1509 <= _6;
    end
    assign _1512 = _1509 ? _1511 : _1510;
    assign _1506 = 7'b0000000;
    assign _1513 = { _1506,
                     _1512 };
    assign _1504 = _61[31:24];
    assign _1505 = { gnd,
                     _1504 };
    assign _1514 = _1505 + _1513;
    assign _1515 = _1514[8:8];
    assign _1518 = _1515 ? _1517 : _1516;
    assign _1541 = { _1518,
                     _1533,
                     _1540 };
    assign _1486 = 32'b00000000000000000000000000000000;
    assign _1498 = _1487[31:8];
    assign _1499 = { _1497,
                     _1498 };
    assign _1500 = _1484 ? _1499 : _1487;
    assign _7 = _1500;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1487 <= _1486;
        else
            _1487 <= _7;
    end
    assign _1542 = _1503 ? _1541 : _1487;
    assign _1558 = _1503 | f_host_cov_we;
    assign _1556 = ~ f_sweeping;
    assign _1551 = ~ _1435;
    assign _1549 = ~ _1503;
    assign _1548 = _1545 & _1547;
    assign _1550 = _1548 & _1549;
    assign _1552 = _1550 & _1551;
    assign f_host_cov_we = _1552 & _1556;
    assign _1560 = ~ f_host_cov_we;
    assign _1559 = ~ _1503;
    assign _1561 = _1559 & _1560;
    assign _11 = _1443;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1579 <= _1519;
        else
            _1579 <= _11;
    end
    assign _1571 = _1567[9:2];
    assign _1572 = _1570 ? _1571 : _1564;
    assign _1573 = _1484 ? _1572 : _1564;
    assign _12 = _1573;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1564 <= _1519;
        else
            _1564 <= _12;
    end
    assign _1574 = _1567[9:2];
    assign _1575 = _1545 ? _1564 : _1574;
    assign _1576 = _1435 ? _1443 : _1575;
    assign _1580 = _1503 ? _1579 : _1576;
    assign _1585 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1587 = _1586[127:8];
    assign _1588 = { _1497,
                     _1587 };
    assign _1589 = _1583 ? _1588 : _1586;
    assign _14 = _1589;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1586 <= _1585;
        else
            _1586 <= _14;
    end
    assign _2431 = _341[7:0];
    assign _2429 = 4'b0000;
    assign _2428 = _2351[3:0];
    assign _2430 = _2428 == _2429;
    assign _2432 = _2430 ? _2356 : _2431;
    assign _2426 = _341[15:8];
    assign _2424 = 4'b0001;
    assign _2423 = _2351[3:0];
    assign _2425 = _2423 == _2424;
    assign _2427 = _2425 ? _2356 : _2426;
    assign _2421 = _341[23:16];
    assign _2419 = 4'b0010;
    assign _2418 = _2351[3:0];
    assign _2420 = _2418 == _2419;
    assign _2422 = _2420 ? _2356 : _2421;
    assign _2416 = _341[31:24];
    assign _2414 = 4'b0011;
    assign _2413 = _2351[3:0];
    assign _2415 = _2413 == _2414;
    assign _2417 = _2415 ? _2356 : _2416;
    assign _2411 = _341[39:32];
    assign _2409 = 4'b0100;
    assign _2408 = _2351[3:0];
    assign _2410 = _2408 == _2409;
    assign _2412 = _2410 ? _2356 : _2411;
    assign _2406 = _341[47:40];
    assign _2404 = 4'b0101;
    assign _2403 = _2351[3:0];
    assign _2405 = _2403 == _2404;
    assign _2407 = _2405 ? _2356 : _2406;
    assign _2401 = _341[55:48];
    assign _2399 = 4'b0110;
    assign _2398 = _2351[3:0];
    assign _2400 = _2398 == _2399;
    assign _2402 = _2400 ? _2356 : _2401;
    assign _2396 = _341[63:56];
    assign _2394 = 4'b0111;
    assign _2393 = _2351[3:0];
    assign _2395 = _2393 == _2394;
    assign _2397 = _2395 ? _2356 : _2396;
    assign _2391 = _341[71:64];
    assign _2389 = 4'b1000;
    assign _2388 = _2351[3:0];
    assign _2390 = _2388 == _2389;
    assign _2392 = _2390 ? _2356 : _2391;
    assign _2386 = _341[79:72];
    assign _2384 = 4'b1001;
    assign _2383 = _2351[3:0];
    assign _2385 = _2383 == _2384;
    assign _2387 = _2385 ? _2356 : _2386;
    assign _2381 = _341[87:80];
    assign _2379 = 4'b1010;
    assign _2378 = _2351[3:0];
    assign _2380 = _2378 == _2379;
    assign _2382 = _2380 ? _2356 : _2381;
    assign _2376 = _341[95:88];
    assign _2374 = 4'b1011;
    assign _2373 = _2351[3:0];
    assign _2375 = _2373 == _2374;
    assign _2377 = _2375 ? _2356 : _2376;
    assign _2371 = _341[103:96];
    assign _2369 = 4'b1100;
    assign _2368 = _2351[3:0];
    assign _2370 = _2368 == _2369;
    assign _2372 = _2370 ? _2356 : _2371;
    assign _2366 = _341[111:104];
    assign _2364 = 4'b1101;
    assign _2363 = _2351[3:0];
    assign _2365 = _2363 == _2364;
    assign _2367 = _2365 ? _2356 : _2366;
    assign _2361 = _341[119:112];
    assign _2359 = 4'b1110;
    assign _2358 = _2351[3:0];
    assign _2360 = _2358 == _2359;
    assign _2362 = _2360 ? _2356 : _2361;
    assign _1596 = _1592 ? _1497 : _1595;
    assign _15 = _1596;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1595 <= _1519;
        else
            _1595 <= _15;
    end
    assign _1623 = _1619 ? _1595 : _1622;
    assign _16 = _1623;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1622 <= _1519;
        else
            _1622 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _1993 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _1993;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_pkt_wd1 <= _1519;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2341 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2341;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_pkt_wd0 <= _1519;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_1957)
        0:
            _2356 = f_pkt_wd0;
        1:
            _2356 = f_pkt_wd1;
        2:
            _2356 = _1622;
        default:
            _2356 = _1622;
        endcase
    end
    assign _2355 = _341[127:120];
    assign _2353 = 4'b1111;
    assign _2352 = _2351[3:0];
    assign _2354 = _2352 == _2353;
    assign _2357 = _2354 ? _2356 : _2355;
    assign _2433 = { _2357,
                     _2362,
                     _2367,
                     _2372,
                     _2377,
                     _2382,
                     _2387,
                     _2392,
                     _2397,
                     _2402,
                     _2407,
                     _2412,
                     _2417,
                     _2422,
                     _2427,
                     _2432 };
    assign _2434 = f_store_we ? _1586 : _2433;
    assign _2435 = f_store_we | f_rmw_go;
    assign _2489 = f_pkt_g0 | f_pkt_g1;
    assign _2500 = _2489 | f_pkt_gh;
    assign _2436 = f_fetch_rd | f_sweeping;
    assign _2501 = _2436 | _2500;
    assign _2525 = f_beat[1:0];
    assign _2526 = { _1439,
                     _2525 };
    assign _2523 = f_sw_cnt[11:4];
    assign _2508 = _1567[11:4];
    assign _2509 = _2507 ? _2508 : _2504;
    assign _2510 = _1583 ? _2509 : _2504;
    assign _24 = _2510;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2504 <= _1519;
        else
            _2504 <= _24;
    end
    assign _2518 = _2517[11:4];
    assign _2519 = f_store_we ? _2504 : _2518;
    assign _2524 = f_sweeping ? _2523 : _2519;
    assign _2527 = f_fetch_rd ? _2526 : _2524;
    assign _2727 = _2636 & _2726;
    assign _2728 = ~ _2727;
    assign _2575 = _479[23:16];
    assign _2573 = _891[86:79];
    assign _2572 = _885[86:79];
    assign _2571 = _879[86:79];
    assign _2570 = _391[86:79];
    always @* begin
        case (f_winner)
        0:
            _2574 = _2570;
        1:
            _2574 = _2571;
        2:
            _2574 = _2572;
        default:
            _2574 = _2573;
        endcase
    end
    assign _2576 = f_entry_now ? _2575 : _2574;
    assign _2577 = _2576 & f_a_mask;
    assign _2568 = ~ f_a_mask;
    assign _2569 = f_poe & _2568;
    assign _2578 = _2569 | _2577;
    assign _2628 = _2578 | _2627;
    assign _2629 = _2557 ? _2628 : f_poe;
    assign _2631 = _2549 ? _1519 : _2629;
    assign _2633 = _2546 ? _1519 : _2631;
    assign _26 = _2633;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_poe <= _1519;
        else
            f_poe <= _26;
    end
    assign _2729 = f_poe & _2728;
    assign _2763 = ~ _2636;
    assign _2724 = f_lane1_out & _2718;
    assign _2723 = ~ f_lane1_out;
    assign _2721 = ~ f_lane0_out;
    assign _2722 = _2721 & _2718;
    assign _2720 = f_lane0_out & _2718;
    assign _2719 = ~ f_lane0_out;
    assign _2718 = f_pout[0:0];
    assign _2717 = _2646[2:0];
    always @* begin
        case (_2717)
        0:
            _2725 = _2718;
        1:
            _2725 = f_lane0_out;
        2:
            _2725 = _2719;
        3:
            _2725 = _2720;
        4:
            _2725 = _2722;
        5:
            _2725 = f_lane1_out;
        6:
            _2725 = _2723;
        default:
            _2725 = _2724;
        endcase
    end
    assign _2715 = f_lane1_out & _2709;
    assign _2714 = ~ f_lane1_out;
    assign _2712 = ~ f_lane0_out;
    assign _2713 = _2712 & _2709;
    assign _2711 = f_lane0_out & _2709;
    assign _2710 = ~ f_lane0_out;
    assign _2709 = f_pout[1:1];
    assign _2708 = _2646[5:3];
    always @* begin
        case (_2708)
        0:
            _2716 = _2709;
        1:
            _2716 = f_lane0_out;
        2:
            _2716 = _2710;
        3:
            _2716 = _2711;
        4:
            _2716 = _2713;
        5:
            _2716 = f_lane1_out;
        6:
            _2716 = _2714;
        default:
            _2716 = _2715;
        endcase
    end
    assign _2706 = f_lane1_out & _2700;
    assign _2705 = ~ f_lane1_out;
    assign _2703 = ~ f_lane0_out;
    assign _2704 = _2703 & _2700;
    assign _2702 = f_lane0_out & _2700;
    assign _2701 = ~ f_lane0_out;
    assign _2700 = f_pout[2:2];
    assign _2699 = _2646[8:6];
    always @* begin
        case (_2699)
        0:
            _2707 = _2700;
        1:
            _2707 = f_lane0_out;
        2:
            _2707 = _2701;
        3:
            _2707 = _2702;
        4:
            _2707 = _2704;
        5:
            _2707 = f_lane1_out;
        6:
            _2707 = _2705;
        default:
            _2707 = _2706;
        endcase
    end
    assign _2697 = f_lane1_out & _2691;
    assign _2696 = ~ f_lane1_out;
    assign _2694 = ~ f_lane0_out;
    assign _2695 = _2694 & _2691;
    assign _2693 = f_lane0_out & _2691;
    assign _2692 = ~ f_lane0_out;
    assign _2691 = f_pout[3:3];
    assign _2690 = _2646[11:9];
    always @* begin
        case (_2690)
        0:
            _2698 = _2691;
        1:
            _2698 = f_lane0_out;
        2:
            _2698 = _2692;
        3:
            _2698 = _2693;
        4:
            _2698 = _2695;
        5:
            _2698 = f_lane1_out;
        6:
            _2698 = _2696;
        default:
            _2698 = _2697;
        endcase
    end
    assign _2688 = f_lane1_out & _2682;
    assign _2687 = ~ f_lane1_out;
    assign _2685 = ~ f_lane0_out;
    assign _2686 = _2685 & _2682;
    assign _2684 = f_lane0_out & _2682;
    assign _2683 = ~ f_lane0_out;
    assign _2682 = f_pout[4:4];
    assign _2681 = _2646[14:12];
    always @* begin
        case (_2681)
        0:
            _2689 = _2682;
        1:
            _2689 = f_lane0_out;
        2:
            _2689 = _2683;
        3:
            _2689 = _2684;
        4:
            _2689 = _2686;
        5:
            _2689 = f_lane1_out;
        6:
            _2689 = _2687;
        default:
            _2689 = _2688;
        endcase
    end
    assign _2679 = f_lane1_out & _2673;
    assign _2678 = ~ f_lane1_out;
    assign _2676 = ~ f_lane0_out;
    assign _2677 = _2676 & _2673;
    assign _2675 = f_lane0_out & _2673;
    assign _2674 = ~ f_lane0_out;
    assign _2673 = f_pout[5:5];
    assign _2672 = _2646[17:15];
    always @* begin
        case (_2672)
        0:
            _2680 = _2673;
        1:
            _2680 = f_lane0_out;
        2:
            _2680 = _2674;
        3:
            _2680 = _2675;
        4:
            _2680 = _2677;
        5:
            _2680 = f_lane1_out;
        6:
            _2680 = _2678;
        default:
            _2680 = _2679;
        endcase
    end
    assign _2670 = f_lane1_out & _2664;
    assign _2669 = ~ f_lane1_out;
    assign _2667 = ~ f_lane0_out;
    assign _2668 = _2667 & _2664;
    assign _2666 = f_lane0_out & _2664;
    assign _2665 = ~ f_lane0_out;
    assign _2664 = f_pout[6:6];
    assign _2663 = _2646[20:18];
    always @* begin
        case (_2663)
        0:
            _2671 = _2664;
        1:
            _2671 = f_lane0_out;
        2:
            _2671 = _2665;
        3:
            _2671 = _2666;
        4:
            _2671 = _2668;
        5:
            _2671 = f_lane1_out;
        6:
            _2671 = _2669;
        default:
            _2671 = _2670;
        endcase
    end
    assign _2661 = f_lane1_out & _2651;
    assign _2660 = ~ f_lane1_out;
    assign _2656 = ~ f_lane0_out;
    assign _2657 = _2656 & _2651;
    assign _2655 = f_lane0_out & _2651;
    assign _2654 = ~ f_lane0_out;
    assign _2754 = _2753[3:0];
    assign _2756 = { _2754,
                     _2429 };
    assign _2751 = 2'b00;
    assign _2750 = _2749[5:0];
    assign _2752 = { _2750,
                     _2751 };
    assign _2746 = f_tx_sr[6:0];
    assign _2748 = { _2746,
                     _1288 };
    assign _2745 = f_w_tx_pin[0:0];
    assign _2749 = _2745 ? _2748 : f_tx_sr;
    assign _2744 = f_w_tx_pin[1:1];
    assign _2753 = _2744 ? _2752 : _2749;
    assign _2743 = f_w_tx_pin[2:2];
    assign _2757 = _2743 ? _2756 : _2753;
    assign _2758 = _2757 & _2627;
    assign _2623 = _2622[3:0];
    assign _2625 = { _2623,
                     _2429 };
    assign _2619 = _2618[5:0];
    assign _2621 = { _2619,
                     _2751 };
    assign _2615 = _2614[6:0];
    assign _2617 = { _2615,
                     _1288 };
    assign _2612 = 8'b00001111;
    assign _2611 = 8'b00000011;
    assign _2610 = 8'b00000001;
    always @* begin
        case (_2609)
        0:
            _2614 = _2610;
        1:
            _2614 = _2611;
        2:
            _2614 = _2612;
        default:
            _2614 = _1517;
        endcase
    end
    assign _2594 = f_w_tx_pin[0:0];
    assign _2618 = _2594 ? _2617 : _2614;
    assign _2593 = f_w_tx_pin[1:1];
    assign _2622 = _2593 ? _2621 : _2618;
    assign _2592 = f_w_tx_pin[2:2];
    assign _2626 = _2592 ? _2625 : _2622;
    assign _2579 = ~ f_entry_now;
    assign f_a_tx_en = _2579 & _2584;
    assign _2627 = f_a_tx_en ? _2626 : _1519;
    assign _2741 = ~ _2627;
    assign _2737 = _479[15:8];
    assign _2735 = _891[78:71];
    assign _2734 = _885[78:71];
    assign _2733 = _879[78:71];
    assign _2732 = _391[78:71];
    always @* begin
        case (f_winner)
        0:
            _2736 = _2732;
        1:
            _2736 = _2733;
        2:
            _2736 = _2734;
        default:
            _2736 = _2735;
        endcase
    end
    assign _2738 = f_entry_now ? _2737 : _2736;
    assign _2739 = _2738 & f_a_mask;
    assign _2566 = _479[7:0];
    assign _2564 = _891[70:63];
    assign _2563 = _885[70:63];
    assign _2562 = _879[70:63];
    assign _2561 = _391[70:63];
    always @* begin
        case (f_winner)
        0:
            _2565 = _2561;
        1:
            _2565 = _2562;
        2:
            _2565 = _2563;
        default:
            _2565 = _2564;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2566 : _2565;
    assign _2730 = ~ f_a_mask;
    assign _2731 = f_pout & _2730;
    assign _2740 = _2731 | _2739;
    assign _2742 = _2740 & _2741;
    assign _2759 = _2742 | _2758;
    assign _2555 = _820 == _2751;
    assign f_drive = _2555 | _822;
    assign _2557 = f_act_en & f_drive;
    assign _2760 = _2557 ? _2759 : f_pout;
    assign _2762 = _2546 ? _1519 : _2760;
    assign _28 = _2762;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_pout <= _1519;
        else
            f_pout <= _28;
    end
    assign _2651 = f_pout[7:7];
    assign _2646 = { _2639,
                     _2642,
                     _2645 };
    assign _2647 = _2646[23:21];
    always @* begin
        case (_2647)
        0:
            _2662 = _2651;
        1:
            _2662 = f_lane0_out;
        2:
            _2662 = _2654;
        3:
            _2662 = _2655;
        4:
            _2662 = _2657;
        5:
            _2662 = f_lane1_out;
        6:
            _2662 = _2660;
        default:
            _2662 = _2661;
        endcase
    end
    assign _2726 = { _2662,
                     _2671,
                     _2680,
                     _2689,
                     _2698,
                     _2707,
                     _2716,
                     _2725 };
    assign _2764 = _2726 & _2763;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2808 <= _2751;
        else
            _2808 <= _2805;
    end
    assign _2815 = { _2808,
                     _2811,
                     _2814 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2774 <= _1288;
        else
            _2774 <= _1427;
    end
    assign _2781 = { _2774,
                     _2776,
                     _2777,
                     _2780 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2770 <= _2751;
        else
            _2770 <= f_winner;
    end
    assign _2767 = _1439[5:4];
    assign _2771 = { _2767,
                     _2770 };
    assign _2766 = _1439[3:0];
    assign _2765 = _1430[5:4];
    always @* begin
        case (_2765)
        0:
            _2816 = _2766;
        1:
            _2816 = _2771;
        2:
            _2816 = _2781;
        default:
            _2816 = _2815;
        endcase
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2821 <= _1288;
        else
            _2821 <= f_viol_now;
    end
    assign _7659 = ~ _111;
    assign _7658 = ~ _112;
    assign _7660 = { _354,
                     _122,
                     _120,
                     _113,
                     _7658,
                     _7659,
                     _110,
                     _109 };
    assign _2877 = _2853 ? _2876 : _2856;
    assign _34 = _2877;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2856 <= _1519;
        else
            _2856 <= _34;
    end
    assign _35 = _2856;
    assign _7653 = _6202 ? _1519 : _35;
    assign _3092 = 5'b11111;
    assign _3093 = _36 == _3092;
    assign _3094 = _2881 & _3093;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3095 <= _1519;
        else
            if (_3094)
                _3095 <= _190;
    end
    assign _3086 = 5'b11110;
    assign _3087 = _36 == _3086;
    assign _3088 = _2881 & _3087;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3089 <= _1519;
        else
            if (_3088)
                _3089 <= _190;
    end
    assign _3080 = 5'b11101;
    assign _3081 = _36 == _3080;
    assign _3082 = _2881 & _3081;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3083 <= _1519;
        else
            if (_3082)
                _3083 <= _190;
    end
    assign _3074 = 5'b11100;
    assign _3075 = _36 == _3074;
    assign _3076 = _2881 & _3075;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3077 <= _1519;
        else
            if (_3076)
                _3077 <= _190;
    end
    assign _3068 = 5'b11011;
    assign _3069 = _36 == _3068;
    assign _3070 = _2881 & _3069;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3071 <= _1519;
        else
            if (_3070)
                _3071 <= _190;
    end
    assign _3062 = 5'b11010;
    assign _3063 = _36 == _3062;
    assign _3064 = _2881 & _3063;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3065 <= _1519;
        else
            if (_3064)
                _3065 <= _190;
    end
    assign _3056 = 5'b11001;
    assign _3057 = _36 == _3056;
    assign _3058 = _2881 & _3057;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3059 <= _1519;
        else
            if (_3058)
                _3059 <= _190;
    end
    assign _3050 = 5'b11000;
    assign _3051 = _36 == _3050;
    assign _3052 = _2881 & _3051;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3053 <= _1519;
        else
            if (_3052)
                _3053 <= _190;
    end
    assign _3044 = 5'b10111;
    assign _3045 = _36 == _3044;
    assign _3046 = _2881 & _3045;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3047 <= _1519;
        else
            if (_3046)
                _3047 <= _190;
    end
    assign _3038 = 5'b10110;
    assign _3039 = _36 == _3038;
    assign _3040 = _2881 & _3039;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3041 <= _1519;
        else
            if (_3040)
                _3041 <= _190;
    end
    assign _3032 = 5'b10101;
    assign _3033 = _36 == _3032;
    assign _3034 = _2881 & _3033;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3035 <= _1519;
        else
            if (_3034)
                _3035 <= _190;
    end
    assign _3026 = 5'b10100;
    assign _3027 = _36 == _3026;
    assign _3028 = _2881 & _3027;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3029 <= _1519;
        else
            if (_3028)
                _3029 <= _190;
    end
    assign _3020 = 5'b10011;
    assign _3021 = _36 == _3020;
    assign _3022 = _2881 & _3021;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3023 <= _1519;
        else
            if (_3022)
                _3023 <= _190;
    end
    assign _3014 = 5'b10010;
    assign _3015 = _36 == _3014;
    assign _3016 = _2881 & _3015;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3017 <= _1519;
        else
            if (_3016)
                _3017 <= _190;
    end
    assign _3008 = 5'b10001;
    assign _3009 = _36 == _3008;
    assign _3010 = _2881 & _3009;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3011 <= _1519;
        else
            if (_3010)
                _3011 <= _190;
    end
    assign _3002 = 5'b10000;
    assign _3003 = _36 == _3002;
    assign _3004 = _2881 & _3003;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3005 <= _1519;
        else
            if (_3004)
                _3005 <= _190;
    end
    assign _2996 = 5'b01111;
    assign _2997 = _36 == _2996;
    assign _2998 = _2881 & _2997;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2999 <= _1519;
        else
            if (_2998)
                _2999 <= _190;
    end
    assign _2990 = 5'b01110;
    assign _2991 = _36 == _2990;
    assign _2992 = _2881 & _2991;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2993 <= _1519;
        else
            if (_2992)
                _2993 <= _190;
    end
    assign _2984 = 5'b01101;
    assign _2985 = _36 == _2984;
    assign _2986 = _2881 & _2985;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2987 <= _1519;
        else
            if (_2986)
                _2987 <= _190;
    end
    assign _2978 = 5'b01100;
    assign _2979 = _36 == _2978;
    assign _2980 = _2881 & _2979;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2981 <= _1519;
        else
            if (_2980)
                _2981 <= _190;
    end
    assign _2972 = 5'b01011;
    assign _2973 = _36 == _2972;
    assign _2974 = _2881 & _2973;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2975 <= _1519;
        else
            if (_2974)
                _2975 <= _190;
    end
    assign _2966 = 5'b01010;
    assign _2967 = _36 == _2966;
    assign _2968 = _2881 & _2967;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2969 <= _1519;
        else
            if (_2968)
                _2969 <= _190;
    end
    assign _2960 = 5'b01001;
    assign _2961 = _36 == _2960;
    assign _2962 = _2881 & _2961;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2963 <= _1519;
        else
            if (_2962)
                _2963 <= _190;
    end
    assign _2954 = 5'b01000;
    assign _2955 = _36 == _2954;
    assign _2956 = _2881 & _2955;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2957 <= _1519;
        else
            if (_2956)
                _2957 <= _190;
    end
    assign _2948 = 5'b00111;
    assign _2949 = _36 == _2948;
    assign _2950 = _2881 & _2949;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2951 <= _1519;
        else
            if (_2950)
                _2951 <= _190;
    end
    assign _2942 = 5'b00110;
    assign _2943 = _36 == _2942;
    assign _2944 = _2881 & _2943;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2945 <= _1519;
        else
            if (_2944)
                _2945 <= _190;
    end
    assign _2936 = 5'b00101;
    assign _2937 = _36 == _2936;
    assign _2938 = _2881 & _2937;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2939 <= _1519;
        else
            if (_2938)
                _2939 <= _190;
    end
    assign _2930 = 5'b00100;
    assign _2931 = _36 == _2930;
    assign _2932 = _2881 & _2931;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2933 <= _1519;
        else
            if (_2932)
                _2933 <= _190;
    end
    assign _2924 = 5'b00011;
    assign _2925 = _36 == _2924;
    assign _2926 = _2881 & _2925;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2927 <= _1519;
        else
            if (_2926)
                _2927 <= _190;
    end
    assign _2918 = 5'b00010;
    assign _2919 = _36 == _2918;
    assign _2920 = _2881 & _2919;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2921 <= _1519;
        else
            if (_2920)
                _2921 <= _190;
    end
    assign _2912 = 5'b00001;
    assign _2913 = _36 == _2912;
    assign _2914 = _2881 & _2913;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2915 <= _1519;
        else
            if (_2914)
                _2915 <= _190;
    end
    assign _2906 = 5'b00000;
    assign _2888 = f_rx_rc[4:0];
    assign _2889 = _2887 + _2888;
    assign _2883 = _36 + _2912;
    assign _2884 = _2881 ? _2883 : _36;
    assign _2890 = _187 ? _2889 : _2884;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2893 <= _2906;
        else
            _2893 <= _2890;
    end
    assign _36 = _2893;
    assign _2907 = _36 == _2906;
    assign _2908 = _2881 & _2907;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2909 <= _1519;
        else
            if (_2908)
                _2909 <= _190;
    end
    assign _2902 = _2887 + _2912;
    assign _2903 = _2900 ? _2902 : _2887;
    assign _37 = _2903;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2887 <= _2906;
        else
            _2887 <= _37;
    end
    always @* begin
        case (_2887)
        0:
            _3096 = _2909;
        1:
            _3096 = _2915;
        2:
            _3096 = _2921;
        3:
            _3096 = _2927;
        4:
            _3096 = _2933;
        5:
            _3096 = _2939;
        6:
            _3096 = _2945;
        7:
            _3096 = _2951;
        8:
            _3096 = _2957;
        9:
            _3096 = _2963;
        10:
            _3096 = _2969;
        11:
            _3096 = _2975;
        12:
            _3096 = _2981;
        13:
            _3096 = _2987;
        14:
            _3096 = _2993;
        15:
            _3096 = _2999;
        16:
            _3096 = _3005;
        17:
            _3096 = _3011;
        18:
            _3096 = _3017;
        19:
            _3096 = _3023;
        20:
            _3096 = _3029;
        21:
            _3096 = _3035;
        22:
            _3096 = _3041;
        23:
            _3096 = _3047;
        24:
            _3096 = _3053;
        25:
            _3096 = _3059;
        26:
            _3096 = _3065;
        27:
            _3096 = _3071;
        28:
            _3096 = _3077;
        29:
            _3096 = _3083;
        30:
            _3096 = _3089;
        default:
            _3096 = _3095;
        endcase
    end
    assign _38 = _3096;
    assign _7650 = _112 ? _1519 : _38;
    assign _7644 = _59[47:40];
    assign _7643 = _59[39:32];
    assign _7642 = _59[31:24];
    assign _7641 = _59[23:16];
    assign _7640 = _59[15:8];
    assign _3636 = 3'b111;
    assign _3637 = _3103 == _3636;
    assign _3638 = _3100 & _3637;
    assign _3635 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3639 <= _3635;
        else
            if (_3638)
                _3639 <= _57;
    end
    assign _3630 = 3'b110;
    assign _3631 = _3103 == _3630;
    assign _3632 = _3100 & _3631;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3633 <= _3635;
        else
            if (_3632)
                _3633 <= _57;
    end
    assign _3624 = 3'b101;
    assign _3625 = _3103 == _3624;
    assign _3626 = _3100 & _3625;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3627 <= _3635;
        else
            if (_3626)
                _3627 <= _57;
    end
    assign _3618 = 3'b100;
    assign _3619 = _3103 == _3618;
    assign _3620 = _3100 & _3619;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3621 <= _3635;
        else
            if (_3620)
                _3621 <= _57;
    end
    assign _3612 = 3'b011;
    assign _3613 = _3103 == _3612;
    assign _3614 = _3100 & _3613;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3615 <= _3635;
        else
            if (_3614)
                _3615 <= _57;
    end
    assign _3606 = 3'b010;
    assign _3607 = _3103 == _3606;
    assign _3608 = _3100 & _3607;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3609 <= _3635;
        else
            if (_3608)
                _3609 <= _57;
    end
    assign _3600 = 3'b001;
    assign _3601 = _3103 == _3600;
    assign _3602 = _3100 & _3601;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3603 <= _3635;
        else
            if (_3602)
                _3603 <= _57;
    end
    assign _3105 = _3103 + _3600;
    assign _3106 = _3100 ? _3105 : _3103;
    assign _39 = _3106;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3103 <= _1296;
        else
            _3103 <= _39;
    end
    assign _3595 = _3103 == _1296;
    assign _3596 = _3100 & _3595;
    assign _2803 = { _2795,
                     f_unexp_now };
    assign _2805 = f_amb_now ? _2751 : _2803;
    assign _3575 = _3465 - _3570;
    assign _3114 = 29'b00000000000000000000000000000;
    assign _3116 = 29'b00000000000000000000000000001;
    assign _3117 = ts_hi_m1_n - _3116;
    assign _3110 = ts_reg[2:0];
    assign _3112 = _3110 == _3636;
    assign _3118 = _3112 ? _3117 : ts_hi_m1_n;
    assign _40 = _3118;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            ts_hi_m1_n <= _3114;
        else
            ts_hi_m1_n <= _40;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3572 = ts_reg[31:3];
    assign _3136 = _3123 + _3600;
    assign _3132 = _3123 == _3636;
    assign _3133 = ~ _3132;
    assign _3130 = _868[0:0];
    assign _3134 = _3130 & _3133;
    assign _3137 = _3134 ? _3136 : _3123;
    assign _3127 = _868[0:0];
    assign _3128 = ~ _3127;
    assign _3125 = f_changed[0:0];
    assign _3124 = f_chg_now[0:0];
    assign _3126 = _3124 & _3125;
    assign _3129 = _3126 & _3128;
    assign _3139 = _3129 ? _3600 : _3137;
    assign _3120 = _375 == _1510;
    assign _3140 = _3120 ? _3139 : _3123;
    assign _41 = _3140;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3123 <= _1296;
        else
            _3123 <= _41;
    end
    assign _3563 = _868[0:0];
    assign _3565 = _3563 ? _3123 : _1296;
    assign _3157 = _3144 + _3600;
    assign _3153 = _3144 == _3636;
    assign _3154 = ~ _3153;
    assign _3151 = _868[1:1];
    assign _3155 = _3151 & _3154;
    assign _3158 = _3155 ? _3157 : _3144;
    assign _3148 = _868[1:1];
    assign _3149 = ~ _3148;
    assign _3146 = f_changed[1:1];
    assign _3145 = f_chg_now[1:1];
    assign _3147 = _3145 & _3146;
    assign _3150 = _3147 & _3149;
    assign _3160 = _3150 ? _3600 : _3158;
    assign _3141 = _375 == _1510;
    assign _3161 = _3141 ? _3160 : _3144;
    assign _42 = _3161;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3144 <= _1296;
        else
            _3144 <= _42;
    end
    assign _3560 = _868[1:1];
    assign _3562 = _3560 ? _3144 : _1296;
    assign _3566 = _3522 ? _3565 : _3562;
    assign _3178 = _3165 + _3600;
    assign _3174 = _3165 == _3636;
    assign _3175 = ~ _3174;
    assign _3172 = _868[2:2];
    assign _3176 = _3172 & _3175;
    assign _3179 = _3176 ? _3178 : _3165;
    assign _3169 = _868[2:2];
    assign _3170 = ~ _3169;
    assign _3167 = f_changed[2:2];
    assign _3166 = f_chg_now[2:2];
    assign _3168 = _3166 & _3167;
    assign _3171 = _3168 & _3170;
    assign _3181 = _3171 ? _3600 : _3179;
    assign _3162 = _375 == _1510;
    assign _3182 = _3162 ? _3181 : _3165;
    assign _43 = _3182;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3165 <= _1296;
        else
            _3165 <= _43;
    end
    assign _3556 = _868[2:2];
    assign _3558 = _3556 ? _3165 : _1296;
    assign _3199 = _3186 + _3600;
    assign _3195 = _3186 == _3636;
    assign _3196 = ~ _3195;
    assign _3193 = _868[3:3];
    assign _3197 = _3193 & _3196;
    assign _3200 = _3197 ? _3199 : _3186;
    assign _3190 = _868[3:3];
    assign _3191 = ~ _3190;
    assign _3188 = f_changed[3:3];
    assign _3187 = f_chg_now[3:3];
    assign _3189 = _3187 & _3188;
    assign _3192 = _3189 & _3191;
    assign _3202 = _3192 ? _3600 : _3200;
    assign _3183 = _375 == _1510;
    assign _3203 = _3183 ? _3202 : _3186;
    assign _44 = _3203;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3186 <= _1296;
        else
            _3186 <= _44;
    end
    assign _3553 = _868[3:3];
    assign _3555 = _3553 ? _3186 : _1296;
    assign _3559 = _3525 ? _3558 : _3555;
    assign _3567 = _3524 ? _3566 : _3559;
    assign _3220 = _3207 + _3600;
    assign _3216 = _3207 == _3636;
    assign _3217 = ~ _3216;
    assign _3214 = _868[4:4];
    assign _3218 = _3214 & _3217;
    assign _3221 = _3218 ? _3220 : _3207;
    assign _3211 = _868[4:4];
    assign _3212 = ~ _3211;
    assign _3209 = f_changed[4:4];
    assign _3208 = f_chg_now[4:4];
    assign _3210 = _3208 & _3209;
    assign _3213 = _3210 & _3212;
    assign _3223 = _3213 ? _3600 : _3221;
    assign _3204 = _375 == _1510;
    assign _3224 = _3204 ? _3223 : _3207;
    assign _45 = _3224;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3207 <= _1296;
        else
            _3207 <= _45;
    end
    assign _3548 = _868[4:4];
    assign _3550 = _3548 ? _3207 : _1296;
    assign _3241 = _3228 + _3600;
    assign _3237 = _3228 == _3636;
    assign _3238 = ~ _3237;
    assign _3235 = _868[5:5];
    assign _3239 = _3235 & _3238;
    assign _3242 = _3239 ? _3241 : _3228;
    assign _3232 = _868[5:5];
    assign _3233 = ~ _3232;
    assign _3230 = f_changed[5:5];
    assign _3229 = f_chg_now[5:5];
    assign _3231 = _3229 & _3230;
    assign _3234 = _3231 & _3233;
    assign _3244 = _3234 ? _3600 : _3242;
    assign _3225 = _375 == _1510;
    assign _3245 = _3225 ? _3244 : _3228;
    assign _46 = _3245;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3228 <= _1296;
        else
            _3228 <= _46;
    end
    assign _3545 = _868[5:5];
    assign _3547 = _3545 ? _3228 : _1296;
    assign _3551 = _3529 ? _3550 : _3547;
    assign _3262 = _3249 + _3600;
    assign _3258 = _3249 == _3636;
    assign _3259 = ~ _3258;
    assign _3256 = _868[6:6];
    assign _3260 = _3256 & _3259;
    assign _3263 = _3260 ? _3262 : _3249;
    assign _3253 = _868[6:6];
    assign _3254 = ~ _3253;
    assign _3251 = f_changed[6:6];
    assign _3250 = f_chg_now[6:6];
    assign _3252 = _3250 & _3251;
    assign _3255 = _3252 & _3254;
    assign _3265 = _3255 ? _3600 : _3263;
    assign _3246 = _375 == _1510;
    assign _3266 = _3246 ? _3265 : _3249;
    assign _47 = _3266;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3249 <= _1296;
        else
            _3249 <= _47;
    end
    assign _3541 = _868[6:6];
    assign _3543 = _3541 ? _3249 : _1296;
    assign _3283 = _3270 + _3600;
    assign _3279 = _3270 == _3636;
    assign _3280 = ~ _3279;
    assign _3277 = _868[7:7];
    assign _3281 = _3277 & _3280;
    assign _3284 = _3281 ? _3283 : _3270;
    assign _3274 = _868[7:7];
    assign _3275 = ~ _3274;
    assign _3272 = f_changed[7:7];
    assign _3271 = f_chg_now[7:7];
    assign _3273 = _3271 & _3272;
    assign _3276 = _3273 & _3275;
    assign _3286 = _3276 ? _3600 : _3284;
    assign _3267 = _375 == _1510;
    assign _3287 = _3267 ? _3286 : _3270;
    assign _48 = _3287;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3270 <= _1296;
        else
            _3270 <= _48;
    end
    assign _3538 = _868[7:7];
    assign _3540 = _3538 ? _3270 : _1296;
    assign _3544 = _3532 ? _3543 : _3540;
    assign _3552 = _3531 ? _3551 : _3544;
    assign _3568 = _3528 ? _3567 : _3552;
    assign _3533 = _897[7:7];
    assign _3532 = _897[6:6];
    assign _3534 = _3532 | _3533;
    assign _3530 = _897[5:5];
    assign _3529 = _897[4:4];
    assign _3531 = _3529 | _3530;
    assign _3535 = _3531 | _3534;
    assign _3526 = _897[3:3];
    assign _3525 = _897[2:2];
    assign _3527 = _3525 | _3526;
    assign _3523 = _897[1:1];
    assign _3522 = _897[0:0];
    assign _3524 = _3522 | _3523;
    assign _3528 = _3524 | _3527;
    assign _3536 = _3528 | _3535;
    assign _3569 = _3536 ? _3568 : _1296;
    assign _3306 = _3293 + _3600;
    assign _3302 = _3293 == _3636;
    assign _3303 = ~ _3302;
    assign _3300 = f_changed[0:0];
    assign _3304 = _3300 & _3303;
    assign _3307 = _3304 ? _3306 : _3293;
    assign _3297 = f_changed[0:0];
    assign _3298 = ~ _3297;
    assign _3296 = f_chg_now[0:0];
    assign _3299 = _3296 & _3298;
    assign _3309 = _3299 ? _3600 : _3307;
    assign _3290 = _375 == _1511;
    assign _3295 = _3290 ? _1296 : _3293;
    assign _3288 = _375 == _1510;
    assign _3310 = _3288 ? _3309 : _3295;
    assign _49 = _3310;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3293 <= _1296;
        else
            _3293 <= _49;
    end
    assign _3511 = f_watch[0:0];
    assign _3510 = f_changed[0:0];
    assign _3512 = _3510 & _3511;
    assign _3514 = _3512 ? _3293 : _1296;
    assign _3328 = _3315 + _3600;
    assign _3324 = _3315 == _3636;
    assign _3325 = ~ _3324;
    assign _3322 = f_changed[1:1];
    assign _3326 = _3322 & _3325;
    assign _3329 = _3326 ? _3328 : _3315;
    assign _3319 = f_changed[1:1];
    assign _3320 = ~ _3319;
    assign _3318 = f_chg_now[1:1];
    assign _3321 = _3318 & _3320;
    assign _3331 = _3321 ? _3600 : _3329;
    assign _3312 = _375 == _1511;
    assign _3317 = _3312 ? _1296 : _3315;
    assign _3311 = _375 == _1510;
    assign _3332 = _3311 ? _3331 : _3317;
    assign _50 = _3332;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3315 <= _1296;
        else
            _3315 <= _50;
    end
    assign _3506 = f_watch[1:1];
    assign _3505 = f_changed[1:1];
    assign _3507 = _3505 & _3506;
    assign _3509 = _3507 ? _3315 : _1296;
    assign _3515 = _3509 < _3514;
    assign _3516 = _3515 ? _3514 : _3509;
    assign _3350 = _3337 + _3600;
    assign _3346 = _3337 == _3636;
    assign _3347 = ~ _3346;
    assign _3344 = f_changed[2:2];
    assign _3348 = _3344 & _3347;
    assign _3351 = _3348 ? _3350 : _3337;
    assign _3341 = f_changed[2:2];
    assign _3342 = ~ _3341;
    assign _3340 = f_chg_now[2:2];
    assign _3343 = _3340 & _3342;
    assign _3353 = _3343 ? _3600 : _3351;
    assign _3334 = _375 == _1511;
    assign _3339 = _3334 ? _1296 : _3337;
    assign _3333 = _375 == _1510;
    assign _3354 = _3333 ? _3353 : _3339;
    assign _51 = _3354;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3337 <= _1296;
        else
            _3337 <= _51;
    end
    assign _3499 = f_watch[2:2];
    assign _3498 = f_changed[2:2];
    assign _3500 = _3498 & _3499;
    assign _3502 = _3500 ? _3337 : _1296;
    assign _3372 = _3359 + _3600;
    assign _3368 = _3359 == _3636;
    assign _3369 = ~ _3368;
    assign _3366 = f_changed[3:3];
    assign _3370 = _3366 & _3369;
    assign _3373 = _3370 ? _3372 : _3359;
    assign _3363 = f_changed[3:3];
    assign _3364 = ~ _3363;
    assign _3362 = f_chg_now[3:3];
    assign _3365 = _3362 & _3364;
    assign _3375 = _3365 ? _3600 : _3373;
    assign _3356 = _375 == _1511;
    assign _3361 = _3356 ? _1296 : _3359;
    assign _3355 = _375 == _1510;
    assign _3376 = _3355 ? _3375 : _3361;
    assign _52 = _3376;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3359 <= _1296;
        else
            _3359 <= _52;
    end
    assign _3494 = f_watch[3:3];
    assign _3493 = f_changed[3:3];
    assign _3495 = _3493 & _3494;
    assign _3497 = _3495 ? _3359 : _1296;
    assign _3503 = _3497 < _3502;
    assign _3504 = _3503 ? _3502 : _3497;
    assign _3517 = _3504 < _3516;
    assign _3518 = _3517 ? _3516 : _3504;
    assign _3394 = _3381 + _3600;
    assign _3390 = _3381 == _3636;
    assign _3391 = ~ _3390;
    assign _3388 = f_changed[4:4];
    assign _3392 = _3388 & _3391;
    assign _3395 = _3392 ? _3394 : _3381;
    assign _3385 = f_changed[4:4];
    assign _3386 = ~ _3385;
    assign _3384 = f_chg_now[4:4];
    assign _3387 = _3384 & _3386;
    assign _3397 = _3387 ? _3600 : _3395;
    assign _3378 = _375 == _1511;
    assign _3383 = _3378 ? _1296 : _3381;
    assign _3377 = _375 == _1510;
    assign _3398 = _3377 ? _3397 : _3383;
    assign _53 = _3398;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3381 <= _1296;
        else
            _3381 <= _53;
    end
    assign _3485 = f_watch[4:4];
    assign _3484 = f_changed[4:4];
    assign _3486 = _3484 & _3485;
    assign _3488 = _3486 ? _3381 : _1296;
    assign _3416 = _3403 + _3600;
    assign _3412 = _3403 == _3636;
    assign _3413 = ~ _3412;
    assign _3410 = f_changed[5:5];
    assign _3414 = _3410 & _3413;
    assign _3417 = _3414 ? _3416 : _3403;
    assign _3407 = f_changed[5:5];
    assign _3408 = ~ _3407;
    assign _3406 = f_chg_now[5:5];
    assign _3409 = _3406 & _3408;
    assign _3419 = _3409 ? _3600 : _3417;
    assign _3400 = _375 == _1511;
    assign _3405 = _3400 ? _1296 : _3403;
    assign _3399 = _375 == _1510;
    assign _3420 = _3399 ? _3419 : _3405;
    assign _54 = _3420;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3403 <= _1296;
        else
            _3403 <= _54;
    end
    assign _3480 = f_watch[5:5];
    assign _3479 = f_changed[5:5];
    assign _3481 = _3479 & _3480;
    assign _3483 = _3481 ? _3403 : _1296;
    assign _3489 = _3483 < _3488;
    assign _3490 = _3489 ? _3488 : _3483;
    assign _3438 = _3425 + _3600;
    assign _3434 = _3425 == _3636;
    assign _3435 = ~ _3434;
    assign _3432 = f_changed[6:6];
    assign _3436 = _3432 & _3435;
    assign _3439 = _3436 ? _3438 : _3425;
    assign _3429 = f_changed[6:6];
    assign _3430 = ~ _3429;
    assign _3428 = f_chg_now[6:6];
    assign _3431 = _3428 & _3430;
    assign _3441 = _3431 ? _3600 : _3439;
    assign _3422 = _375 == _1511;
    assign _3427 = _3422 ? _1296 : _3425;
    assign _3421 = _375 == _1510;
    assign _3442 = _3421 ? _3441 : _3427;
    assign _55 = _3442;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3425 <= _1296;
        else
            _3425 <= _55;
    end
    assign _3473 = f_watch[6:6];
    assign _3472 = f_changed[6:6];
    assign _3474 = _3472 & _3473;
    assign _3476 = _3474 ? _3425 : _1296;
    assign _3460 = _3447 + _3600;
    assign _3456 = _3447 == _3636;
    assign _3457 = ~ _3456;
    assign _3454 = f_changed[7:7];
    assign _3458 = _3454 & _3457;
    assign _3461 = _3458 ? _3460 : _3447;
    assign _3451 = f_changed[7:7];
    assign _3452 = ~ _3451;
    assign _3450 = f_chg_now[7:7];
    assign _3453 = _3450 & _3452;
    assign _3463 = _3453 ? _3600 : _3461;
    assign _3444 = _375 == _1511;
    assign _3449 = _3444 ? _1296 : _3447;
    assign _3443 = _375 == _1510;
    assign _3464 = _3443 ? _3463 : _3449;
    assign _56 = _3464;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3447 <= _1296;
        else
            _3447 <= _56;
    end
    assign _3468 = f_watch[7:7];
    assign _3467 = f_changed[7:7];
    assign _3469 = _3467 & _3468;
    assign _3471 = _3469 ? _3447 : _1296;
    assign _3477 = _3471 < _3476;
    assign _3478 = _3477 ? _3476 : _3471;
    assign _3491 = _3478 < _3490;
    assign _3492 = _3491 ? _3490 : _3478;
    assign _3519 = _3492 < _3518;
    assign _3520 = _3519 ? _3518 : _3492;
    assign _3521 = f_unexp_now ? _3520 : _1296;
    assign _3570 = f_amb_now ? _3569 : _3521;
    assign _3465 = ts_reg[2:0];
    assign _3571 = _3465 < _3570;
    assign _3574 = _3571 ? ts_hi_m1 : _3572;
    assign _3576 = { _3574,
                     _3575 };
    assign _3577 = { _3576,
                     _1439,
                     _2805,
                     _398 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3580 <= _3635;
        else
            _3580 <= _3577;
    end
    assign _57 = _3580;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3597 <= _3635;
        else
            if (_3596)
                _3597 <= _57;
    end
    assign _3590 = _3588 + _3600;
    assign _3591 = _3585 ? _3590 : _3588;
    assign _58 = _3591;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3588 <= _1296;
        else
            _3588 <= _58;
    end
    always @* begin
        case (_3588)
        0:
            _3640 = _3597;
        1:
            _3640 = _3603;
        2:
            _3640 = _3609;
        3:
            _3640 = _3615;
        4:
            _3640 = _3621;
        5:
            _3640 = _3627;
        6:
            _3640 = _3633;
        default:
            _3640 = _3639;
        endcase
    end
    assign _59 = _3640;
    assign _7639 = _59[7:0];
    assign _7638 = _1567[2:0];
    always @* begin
        case (_7638)
        0:
            _7645 = _7639;
        1:
            _7645 = _7640;
        2:
            _7645 = _7641;
        3:
            _7645 = _7642;
        4:
            _7645 = _7643;
        default:
            _7645 = _7644;
        endcase
    end
    assign _7647 = _111 ? _1519 : _7645;
    assign _7636 = _62[31:24];
    assign _7635 = _62[23:16];
    assign _7634 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3641 = ~ f_sweeping;
    assign _3642 = _1547 & _3641;
    assign _3644 = _3642 ? _61 : _1486;
    assign _62 = _3644;
    assign _7633 = _62[7:0];
    assign _7632 = _1567[1:0];
    always @* begin
        case (_7632)
        0:
            _7637 = _7633;
        1:
            _7637 = _7634;
        2:
            _7637 = _7635;
        default:
            _7637 = _7636;
        endcase
    end
    assign _7627 = { _1506,
                     _7183 };
    assign _7625 = { _1296,
                     _5516 };
    assign _7623 = _63[15:8];
    assign _63 = _3647;
    assign _7622 = _63[7:0];
    assign _64 = _740;
    assign _7620 = _65[23:20];
    assign _7621 = { _2429,
                     _7620 };
    assign _7618 = _65[19:12];
    assign _7616 = _65[11:8];
    assign _7617 = { _2429,
                     _7616 };
    assign _3648 = { _1965,
                     _2313 };
    assign _65 = _3648;
    assign _7614 = _65[7:0];
    assign _7613 = _72[39:32];
    assign _7612 = _72[31:24];
    assign _7611 = _72[23:16];
    assign _7610 = _72[15:8];
    assign _3684 = _3678 + _2610;
    assign _3680 = _3678 == _1517;
    assign _3681 = ~ _3680;
    assign _3672 = ~ g_rx_push_0;
    assign _3669 = _2289 == _1296;
    assign _3670 = ~ _3669;
    assign _3666 = _1998 | _780;
    assign _3663 = ~ _2252;
    assign _3664 = _3662 & _3663;
    assign _3665 = _3664 & _2002;
    assign _3667 = _3665 & _3666;
    assign _3671 = _3667 & _3670;
    assign _3673 = _3671 & _3672;
    assign _3659 = _3654 & _3658;
    assign _3674 = _3659 | _3673;
    assign _3675 = _3674 | _104;
    assign _3682 = _3675 & _3681;
    assign _3685 = _3682 ? _3684 : _3678;
    assign _3687 = _3651 ? _1519 : _3685;
    assign _66 = _3687;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3678 <= _1519;
        else
            _3678 <= _66;
    end
    assign _3726 = _3720 + _2610;
    assign _3722 = _3720 == _1517;
    assign _3723 = ~ _3722;
    assign _3714 = ~ g_rx_push;
    assign _3711 = _1922 == _1296;
    assign _3712 = ~ _3711;
    assign _3708 = _1628 | _794;
    assign _3705 = ~ _1885;
    assign _3706 = _3704 & _3705;
    assign _3707 = _3706 & _1632;
    assign _3709 = _3707 & _3708;
    assign _3713 = _3709 & _3712;
    assign _3715 = _3713 & _3714;
    assign _3658 = _3655 ? _3657 : _754;
    assign _3700 = _3697 & _3658;
    assign _3701 = _3699 | _3700;
    assign _3716 = _3701 | _3715;
    assign _3717 = _3716 | _103;
    assign _3724 = _3717 & _3723;
    assign _3727 = _3724 ? _3726 : _3720;
    assign _3729 = _3651 ? _1519 : _3727;
    assign _67 = _3729;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3720 <= _1519;
        else
            _3720 <= _67;
    end
    assign _3772 = _3766 + _2610;
    assign _3768 = _3766 == _1517;
    assign _3769 = ~ _3768;
    assign _3762 = _3759 & _754;
    assign _3763 = _3761 | _3762;
    assign _3770 = _3763 & _3769;
    assign _3773 = _3770 ? _3772 : _3766;
    assign _3775 = _3651 ? _1519 : _3773;
    assign _68 = _3775;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3766 <= _1519;
        else
            _3766 <= _68;
    end
    assign _3785 = _3779 + _2610;
    assign _3781 = _3779 == _1517;
    assign _3782 = ~ _3781;
    assign _3783 = _3776 & _3782;
    assign _3786 = _3783 ? _3785 : _3779;
    assign _3788 = _3651 ? _1519 : _3786;
    assign _69 = _3788;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3779 <= _1519;
        else
            _3779 <= _69;
    end
    assign _3817 = _3811 + _2610;
    assign _3813 = _3811 == _1517;
    assign _3814 = ~ _3813;
    assign _3815 = _3808 & _3814;
    assign _3818 = _3815 ? _3817 : _3811;
    assign _3802 = _1497[5:5];
    assign _3801 = _3799 == _2429;
    assign _3803 = _3801 ? _3802 : _1288;
    assign _3804 = _3797 ? _3803 : _1288;
    assign _70 = _3804;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3651 <= _1288;
        else
            _3651 <= _70;
    end
    assign _3820 = _3651 ? _1519 : _3818;
    assign _71 = _3820;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3811 <= _1519;
        else
            _3811 <= _71;
    end
    assign _3821 = { _3811,
                     _3779,
                     _3766,
                     _3720,
                     _3678 };
    assign _72 = _3821;
    assign _7609 = _72[7:0];
    assign _7608 = _1567[3:0];
    always @* begin
        case (_7608)
        0:
            _7629 = _7609;
        1:
            _7629 = _7610;
        2:
            _7629 = _7611;
        3:
            _7629 = _7612;
        4:
            _7629 = _7613;
        5:
            _7629 = _7614;
        6:
            _7629 = _7617;
        7:
            _7629 = _7618;
        8:
            _7629 = _7621;
        9:
            _7629 = _64;
        10:
            _7629 = _7622;
        11:
            _7629 = _7623;
        12:
            _7629 = _7625;
        13:
            _7629 = _7627;
        default:
            _7629 = _1519;
        endcase
    end
    assign _7605 = { _2906,
                     _800 };
    assign _73 = _1609;
    assign _7603 = { gnd,
                     _73 };
    assign _7602 = { _1296,
                     _2836 };
    assign _7599 = _2824[4:0];
    assign _7597 = _2824[5:5];
    assign _7600 = { _7597,
                     _2751,
                     _7599 };
    assign _7596 = 8'b01000000;
    assign _7595 = 8'b00100000;
    assign _7594 = 8'b00100100;
    assign _7593 = 8'b00000010;
    assign _3875 = 1'b1;
    assign _3837 = f_act_en & _3836;
    assign _3871 = _3837 & _3870;
    assign _3876 = _3871 ? _3875 : _3874;
    assign _3878 = _3824 ? _1288 : _3876;
    assign _74 = _3878;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3874 <= _1288;
        else
            _3874 <= _74;
    end
    assign _75 = _3874;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7592 = { _77,
                     _76,
                     _75,
                     _2906 };
    assign _3887 = _1567[3:0];
    assign _3889 = _3887 == _2419;
    assign _3890 = _3889 ? _1497 : _2639;
    assign _3891 = _3886 ? _3890 : _2639;
    assign _78 = _3891;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2639 <= _1519;
        else
            _2639 <= _78;
    end
    assign _3892 = _1567[3:0];
    assign _3894 = _3892 == _2424;
    assign _3895 = _3894 ? _1497 : _2642;
    assign _3896 = _3886 ? _3895 : _2642;
    assign _79 = _3896;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2642 <= _1519;
        else
            _2642 <= _79;
    end
    assign _3897 = _1567[3:0];
    assign _3899 = _3897 == _2429;
    assign _3900 = _3899 ? _1497 : _2645;
    assign _3901 = _3886 ? _3900 : _2645;
    assign _80 = _3901;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2645 <= _1519;
        else
            _2645 <= _80;
    end
    assign _7590 = _1567[3:0];
    always @* begin
        case (_7590)
        0:
            _7606 = _2645;
        1:
            _7606 = _2642;
        2:
            _7606 = _2639;
        3:
            _7606 = _7592;
        4:
            _7606 = _7593;
        5:
            _7606 = _7594;
        6:
            _7606 = _7595;
        7:
            _7606 = _7596;
        8:
            _7606 = _7257;
        9:
            _7606 = _7265;
        10:
            _7606 = _7273;
        11:
            _7606 = _7281;
        12:
            _7606 = _7600;
        13:
            _7606 = _7602;
        14:
            _7606 = _7603;
        default:
            _7606 = _7605;
        endcase
    end
    assign _7588 = _83[15:8];
    assign _3953 = _3951 ? _3600 : _3924;
    assign _3923 = f_lane0_out ? _3618 : _3606;
    assign _3924 = _3917 ? _3923 : _3920;
    assign _3954 = _2192 ? _3953 : _3924;
    assign _3956 = _3903 ? _1296 : _3954;
    assign _3958 = _3662 ? _1296 : _3956;
    assign _81 = _3958;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3920 <= _1296;
        else
            _3920 <= _81;
    end
    assign _4017 = { _780,
                     _783,
                     _786,
                     _789,
                     gnd,
                     _3920 };
    assign _4010 = _4008 ? _3600 : _3981;
    assign _3980 = f_lane1_out ? _3618 : _3606;
    assign _3981 = _3974 ? _3980 : _3977;
    assign _4011 = _1825 ? _4010 : _3981;
    assign _4013 = _3960 ? _1296 : _4011;
    assign _4015 = _3704 ? _1296 : _4013;
    assign _82 = _4015;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3977 <= _1296;
        else
            _3977 <= _82;
    end
    assign _4016 = { _794,
                     _797,
                     _807,
                     _814,
                     gnd,
                     _3977 };
    assign _4018 = { _4016,
                     _4017 };
    assign _83 = _4018;
    assign _7587 = _83[7:0];
    assign _7586 = _4024[23:16];
    assign _7585 = _4024[15:8];
    assign _4023 = 24'b000000000000000000000000;
    assign _4035 = _86[31:8];
    assign _4031 = _1567[3:0];
    assign _4033 = _4031 == _2389;
    assign _4029 = _1481 == _1296;
    assign _4027 = _1473 & _1478;
    assign _4030 = _4027 & _4029;
    assign _4034 = _4030 & _4033;
    assign _4036 = _4034 ? _4035 : _4024;
    assign _4037 = _4026 ? _4036 : _4024;
    assign _4038 = _4021 ? _4037 : _4024;
    assign _84 = _4038;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4024 <= _4023;
        else
            _4024 <= _84;
    end
    assign _7584 = _4024[7:0];
    assign _4039 = 32'b00000000000000000000000000000001;
    assign _4040 = ts_reg + _4039;
    assign _85 = _4040;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            ts_reg <= _1486;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7583 = _86[7:0];
    assign _87 = _1439;
    assign _7582 = { _2751,
                     _87 };
    assign _4113 = _4109 ? _4101 : _4112;
    assign _4115 = _3824 ? _1296 : _4113;
    assign _88 = _4115;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4112 <= _1296;
        else
            _4112 <= _88;
    end
    assign _89 = _4112;
    assign _4108 = ~ _4107;
    assign _4098 = _4046 ? _3600 : _3606;
    assign _4095 = _4070 ? _3612 : _3618;
    assign _4099 = _4062 ? _4098 : _4095;
    assign _4091 = _4079 ? _3624 : _3630;
    assign _4092 = _4084 ? _4091 : _3636;
    assign _4100 = _4075 ? _4099 : _4092;
    assign _4083 = _4082 & _3655;
    assign _4076 = _1948 | _1545;
    assign _4077 = _4076 | _4054;
    assign _4078 = _4077 | _1599;
    assign _4079 = f_sweeping & _4078;
    assign _4084 = _4079 | _4083;
    assign _4085 = _4084 | _1615;
    assign _4071 = f_image_valid & _2545;
    assign _4072 = ~ _4071;
    assign _4073 = _2530 & _4072;
    assign _4068 = _4065[1:1];
    assign _4069 = _4068 & _2472;
    assign _4123 = _1567[5:5];
    assign _4125 = _4123 == _1288;
    assign _4127 = _4125 ? _1510 : _2751;
    assign _4120 = _1567[5:5];
    assign _4122 = _4120 == _3875;
    assign _4129 = _4122 ? _1511 : _4127;
    assign _4130 = _4118 ? _4129 : _2751;
    assign _90 = _4130;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4065 <= _2751;
        else
            _4065 <= _90;
    end
    assign _4066 = _4065[0:0];
    assign _4067 = _4066 & _2446;
    assign _4070 = _4067 | _4069;
    assign _4074 = _4070 | _4073;
    assign _91 = _1435;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1503 <= _1288;
        else
            _1503 <= _91;
    end
    assign _4059 = _1435 | _1503;
    assign _4058 = _1545 & _1547;
    assign _4060 = _4058 & _4059;
    assign _4056 = ~ _1547;
    assign _4053 = _1481 == _3606;
    assign _4048 = _1465 == _1296;
    assign _4049 = _4021 & _4048;
    assign _4050 = _4049 & _1473;
    assign _4051 = _4050 & _1478;
    assign _4054 = _4051 & _4053;
    assign _1569 = 2'b11;
    assign _1568 = _1567[1:0];
    assign _1570 = _1568 == _1569;
    assign _4133 = _1570 ? _3875 : _1288;
    assign _1483 = _1481 == _3606;
    assign _1484 = _1480 & _1483;
    assign _4134 = _1484 ? _4133 : _1288;
    assign _92 = _4134;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1545 <= _1288;
        else
            _1545 <= _92;
    end
    assign _4055 = _1545 | _4054;
    assign _4057 = _4055 & _4056;
    assign _4061 = _4057 | _4060;
    assign _4045 = ~ _1547;
    assign _4044 = _1948 | _4043;
    assign _4046 = _4044 & _4045;
    assign _4062 = _4046 | _4061;
    assign _4075 = _4062 | _4074;
    assign _4086 = _4075 | _4085;
    assign _4101 = _4086 ? _4100 : _1296;
    assign _4103 = _4101 == _1296;
    assign _4104 = ~ _4103;
    assign _4109 = _4104 & _4108;
    assign _4141 = _4109 ? _3875 : _4107;
    assign _4137 = _1497[3:3];
    assign _4136 = _3799 == _2429;
    assign _4138 = _4136 ? _4137 : _1288;
    assign _4139 = _3797 ? _4138 : _1288;
    assign _93 = _4139;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3824 <= _1288;
        else
            _3824 <= _93;
    end
    assign _4143 = _3824 ? _1288 : _4141;
    assign _94 = _4143;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4107 <= _1288;
        else
            _4107 <= _94;
    end
    assign _95 = _4107;
    assign _96 = f_tx_empty;
    assign _97 = _1440;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1443 <= _1519;
        else
            _1443 <= _97;
    end
    assign _1440 = { _1439,
                     f_winner };
    assign _3806 = _1440 == _1443;
    assign _3807 = ~ _3806;
    assign _4144 = ~ _1435;
    assign _4145 = _1432 & _4144;
    assign _98 = _4145;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1435 <= _1288;
        else
            _1435 <= _98;
    end
    assign _1431 = _1430[2:2];
    assign _1432 = _1427 & _1431;
    assign _3805 = _1432 & _1435;
    assign _3808 = _3805 & _3807;
    assign _4147 = _3808 ? _3875 : _2814;
    assign _4149 = _2546 ? _1288 : _4147;
    assign _99 = _4149;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2814 <= _1288;
        else
            _2814 <= _99;
    end
    assign _100 = _2814;
    assign _3776 = _186 & _3098;
    assign _4154 = _3776 ? _3875 : _4152;
    assign _4156 = _2546 ? _1288 : _4154;
    assign _101 = _4156;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4152 <= _1288;
        else
            _4152 <= _101;
    end
    assign _102 = _4152;
    assign _4157 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4157;
    assign _103 = f_pkt_drop1;
    assign _4159 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4159;
    assign _104 = f_pkt_drop0;
    assign _4166 = _104 | _103;
    assign _4164 = _308 & _3657;
    assign _3760 = ~ _3759;
    assign _3753 = f_eng_wait & f_eng_push;
    assign _3761 = _3753 & _3760;
    assign _3698 = ~ _3697;
    assign _3694 = _3690 & _3693;
    assign _3699 = _3694 & _3698;
    assign _4161 = _3699 | _3761;
    assign _105 = _4161;
    assign _4162 = f_rx_push & _754;
    assign _4163 = _4162 | _105;
    assign _4165 = _4163 | _4164;
    assign _4167 = _4165 | _4166;
    assign _4169 = _4167 ? _3875 : _2811;
    assign _4171 = _2546 ? _1288 : _4169;
    assign _106 = _4171;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2811 <= _1288;
        else
            _2811 <= _106;
    end
    assign _107 = _2811;
    assign _7580 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4173 = _3799 == _2409;
    assign _4174 = _4173 ? _1497 : _2636;
    assign _4175 = _3797 ? _4174 : _2636;
    assign _108 = _4175;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2636 <= _1519;
        else
            _2636 <= _108;
    end
    assign _7579 = { _2751,
                     _2542 };
    assign _7577 = { _2751,
                     _2537 };
    assign _109 = f_in_fetch;
    assign _110 = _3657;
    assign _111 = _2843;
    assign _7574 = ~ _111;
    assign _112 = _2898;
    assign _7573 = ~ _112;
    assign _2775 = _479[60:60];
    assign _2776 = f_in_eval & _2775;
    assign _113 = _2776;
    assign _4184 = _479[61:61];
    assign _4185 = f_entry_now & _4184;
    assign _4187 = _4185 ? _3875 : _2849;
    assign _4178 = _1497[2:2];
    assign _4177 = _3799 == _2429;
    assign _4179 = _4177 ? _4178 : _1288;
    assign _4180 = _3797 ? _4179 : _1288;
    assign _114 = _4180;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4183 <= _1288;
        else
            _4183 <= _114;
    end
    assign _4189 = _4183 ? _1288 : _4187;
    assign _4191 = _2546 ? _1288 : _4189;
    assign _115 = _4191;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2849 <= _1288;
        else
            _2849 <= _115;
    end
    assign _4208 = _117 + _2424;
    assign _4206 = _117 - _2424;
    assign _4209 = _3100 ? _4208 : _4206;
    assign _3584 = ~ _2843;
    assign _4197 = _1567[2:0];
    assign _4199 = _4197 == _3624;
    assign _4195 = _1481 == _3612;
    assign _4196 = _4193 & _4195;
    assign _4200 = _4196 & _4199;
    assign _4203 = _4200 ? _3875 : _1288;
    assign _116 = _4203;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3583 <= _1288;
        else
            _3583 <= _116;
    end
    assign _3585 = _3583 & _3584;
    assign _3098 = _117 == _2389;
    assign _3099 = ~ _3098;
    assign _3100 = _186 & _3099;
    assign _4204 = _3100 ^ _3585;
    assign _4210 = _4204 ? _4209 : _117;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4213 <= _2429;
        else
            _4213 <= _4210;
    end
    assign _117 = _4213;
    assign _2843 = _117 == _2429;
    assign _2844 = ~ _2843;
    assign _4217 = _1497[4:0];
    assign _4214 = _1567[3:0];
    assign _4216 = _4214 == _2364;
    assign _4218 = _4216 ? _4217 : _2836;
    assign _4219 = _3886 ? _4218 : _2836;
    assign _118 = _4219;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2836 <= _2906;
        else
            _2836 <= _118;
    end
    assign _2837 = { gnd,
                     _2836 };
    assign _2838 = _2837 < _309;
    assign _2839 = ~ _2838;
    assign _2833 = _2824[5:5];
    assign _2840 = _2833 & _2839;
    assign _2823 = 6'b000000;
    assign _4224 = _1497[4:0];
    assign _4223 = _1497[7:7];
    assign _4225 = { _4223,
                     _4224 };
    assign _4220 = _1567[3:0];
    assign _4222 = _4220 == _2369;
    assign _4226 = _4222 ? _4225 : _2824;
    assign _4227 = _3886 ? _4226 : _2824;
    assign _119 = _4227;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2824 <= _2823;
        else
            _2824 <= _119;
    end
    assign _2825 = _2824[4:0];
    assign _2827 = _2825 == _2906;
    assign _2829 = _2827 ? _2912 : _2825;
    assign _2830 = { gnd,
                     _2829 };
    assign _2831 = f_rx_rc < _2830;
    assign _2832 = ~ _2831;
    assign _2841 = _2832 | _2840;
    assign _2845 = _2841 | _2844;
    assign _2846 = _2845 | _2780;
    assign _2850 = _2846 | _2849;
    assign _120 = _2850;
    assign _4232 = f_policy == _1569;
    assign _4234 = _4232 ? _3875 : _2780;
    assign _4230 = f_policy == _2751;
    assign _4236 = _4230 ? _3875 : _4234;
    assign _4237 = f_viol_now ? _4236 : _2780;
    assign _4238 = _1427 ? _2780 : _4237;
    assign _4228 = _375 == _1511;
    assign _4239 = _4228 ? _4238 : _2780;
    assign _4241 = _2546 ? _1288 : _4239;
    assign _121 = _4241;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2780 <= _1288;
        else
            _2780 <= _121;
    end
    assign _122 = _2780;
    assign _7506 = f_entry_now ? _1511 : _375;
    assign _7502 = _4257 ? _1510 : _375;
    assign _7493 = f_policy == _1569;
    assign _7495 = _7493 ? _2751 : _375;
    assign _7492 = f_policy == _1511;
    assign _7497 = _7492 ? _1510 : _7495;
    assign _7491 = f_policy == _2751;
    assign _7499 = _7491 ? _2751 : _7497;
    assign _7500 = f_viol_now ? _7499 : _375;
    assign _1422 = f_chgmask3 & f_multi_eff;
    assign _1424 = _1422 == _1519;
    assign _1415 = _1370 == _1285;
    assign _1410 = 16'b0000000000000000;
    assign _1411 = _1370 == _1410;
    assign _1412 = _1411 & _1392;
    assign _1409 = _1336 == _1366;
    assign _1413 = _1409 | _1412;
    assign _1416 = _1335 ? _1415 : _1413;
    assign _1406 = _849[3:0];
    assign _1408 = _1406 == _2429;
    assign _1417 = _1408 | _1416;
    assign _1404 = _1370 == _1285;
    assign _1400 = _1370 == _1410;
    assign _1401 = _1400 & _1392;
    assign _1398 = _1336 == _1366;
    assign _1402 = _1398 | _1401;
    assign _1405 = _1335 ? _1404 : _1402;
    assign _1396 = _1352 == _1285;
    assign _1391 = { _1303,
                     f_adjage3 };
    assign _1392 = _1333 < _1391;
    assign _1389 = _1352 == _1410;
    assign _1393 = _1389 & _1392;
    assign _1387 = _1336 == _1349;
    assign _1394 = _1387 | _1393;
    assign _1397 = _1335 ? _1396 : _1394;
    assign _1386 = _891[104:103];
    always @* begin
        case (_1386)
        0:
            _1418 = vdd;
        1:
            _1418 = _1397;
        2:
            _1418 = _1405;
        default:
            _1418 = _1417;
        endcase
    end
    assign _1385 = ~ _822;
    assign _1419 = _1385 | _1418;
    assign _1378 = _891[62:62];
    assign _1377 = _1375 == _2429;
    assign _1379 = _1377 & _1378;
    assign _1380 = _1379 & f_tx_last;
    assign _1381 = ~ _1380;
    assign _1375 = _891[61:58];
    always @* begin
        case (_1375)
        0:
            _1382 = _1381;
        1:
            _1382 = _742;
        2:
            _1382 = _746;
        3:
            _1382 = _750;
        4:
            _1382 = f_tx_empty;
        5:
            _1382 = _754;
        6:
            _1382 = f_flag6;
        7:
            _1382 = _775;
        8:
            _1382 = _780;
        9:
            _1382 = _783;
        10:
            _1382 = _786;
        11:
            _1382 = _789;
        12:
            _1382 = _794;
        13:
            _1382 = _797;
        14:
            _1382 = _811;
        default:
            _1382 = _814;
        endcase
    end
    assign _1383 = _1382 ^ _1378;
    assign _1370 = _891[57:42];
    assign _1372 = _1370 == _1285;
    assign _1365 = 17'b00000000000000000;
    assign _1360 = _341[73:58];
    assign _1359 = _380[73:58];
    assign _1357 = f_beat == _3618;
    assign _1358 = f_in_fetch & _1357;
    assign _1361 = _1358 ? _1360 : _1359;
    assign _1362 = { gnd,
                     _1361 };
    assign _1363 = _1362 + _1345;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1366 <= _1365;
        else
            _1366 <= _1363;
    end
    assign _1367 = _1366 < _1336;
    assign _1368 = ~ _1367;
    assign _1352 = _891[41:26];
    assign _1354 = _1352 == _1410;
    assign _1344 = 14'b00000000000000;
    assign _1345 = { _1344,
                     _1272 };
    assign _1341 = _341[57:42];
    assign _1340 = _380[57:42];
    assign _1338 = f_beat == _3618;
    assign _1339 = f_in_fetch & _1338;
    assign _1342 = _1339 ? _1341 : _1340;
    assign _1343 = { gnd,
                     _1342 };
    assign _1346 = _1343 + _1345;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1349 <= _1365;
        else
            _1349 <= _1346;
    end
    assign _1336 = { gnd,
                     _1333 };
    assign _1350 = _1336 < _1349;
    assign _1351 = ~ _1350;
    assign _1355 = _1351 | _1354;
    assign _1369 = _1355 & _1368;
    assign _1278 = _891[25:24];
    always @* begin
        case (_1278)
        0:
            _1333 = f_clk0;
        1:
            _1333 = _434;
        2:
            _1333 = _437;
        default:
            _1333 = _437;
        endcase
    end
    assign _1335 = _1333 == _1285;
    assign _1373 = _1335 ? _1372 : _1369;
    assign _1327 = f_changed_all & f_chgmask3;
    assign _1329 = _1327 == _1519;
    assign _1330 = ~ _1329;
    assign _1326 = f_chgmask3 == _1519;
    assign _1331 = _1326 | _1330;
    assign _1320 = _891[7:0];
    assign _1318 = _891[15:8];
    assign _1319 = _398 ^ _1318;
    assign _1321 = _1319 & _1320;
    assign _1323 = _1321 == _1519;
    assign _1324 = f_valid3 & _1323;
    assign _1332 = _1324 & _1331;
    assign _1374 = _1332 & _1373;
    assign _1384 = _1374 & _1383;
    assign _1420 = _1384 & _1419;
    assign _1421 = f_in_eval & _1420;
    assign _1425 = _1421 & _1424;
    assign f_fire3 = _1425 & _906;
    assign _871 = f_chgmask0 & f_multi_eff;
    assign _873 = _871 == _1519;
    assign _859 = _723 == _1285;
    assign _855 = _723 == _1410;
    assign _856 = _855 & _833;
    assign _853 = _442 == _719;
    assign _857 = _853 | _856;
    assign _860 = _440 ? _859 : _857;
    assign _850 = _849[3:0];
    assign _852 = _850 == _2429;
    assign _861 = _852 | _860;
    assign _845 = _723 == _1285;
    assign _841 = _723 == _1410;
    assign _842 = _841 & _833;
    assign _839 = _442 == _719;
    assign _843 = _839 | _842;
    assign _846 = _440 ? _845 : _843;
    assign _837 = _705 == _1285;
    assign _832 = { _1303,
                    f_adjage0 };
    assign _833 = _438 < _832;
    assign _827 = _705 == _1410;
    assign _834 = _827 & _833;
    assign _825 = _442 == _702;
    assign _835 = _825 | _834;
    assign _838 = _440 ? _837 : _835;
    assign _824 = _391[104:103];
    always @* begin
        case (_824)
        0:
            _862 = vdd;
        1:
            _862 = _838;
        2:
            _862 = _846;
        default:
            _862 = _861;
        endcase
    end
    assign _823 = ~ _822;
    assign _863 = _823 | _862;
    assign _731 = _391[62:62];
    assign _730 = _728 == _2429;
    assign _732 = _730 & _731;
    assign _736 = _732 & f_tx_last;
    assign _737 = ~ _736;
    assign _728 = _391[61:58];
    always @* begin
        case (_728)
        0:
            _815 = _737;
        1:
            _815 = _742;
        2:
            _815 = _746;
        3:
            _815 = _750;
        4:
            _815 = f_tx_empty;
        5:
            _815 = _754;
        6:
            _815 = f_flag6;
        7:
            _815 = _775;
        8:
            _815 = _780;
        9:
            _815 = _783;
        10:
            _815 = _786;
        11:
            _815 = _789;
        12:
            _815 = _794;
        13:
            _815 = _797;
        14:
            _815 = _811;
        default:
            _815 = _814;
        endcase
    end
    assign _816 = _815 ^ _731;
    assign _723 = _391[57:42];
    assign _725 = _723 == _1285;
    assign _713 = _341[121:106];
    assign _712 = _389[121:106];
    assign _710 = f_beat == _3600;
    assign _711 = f_in_fetch & _710;
    assign _714 = _711 ? _713 : _712;
    assign _715 = { gnd,
                    _714 };
    assign _716 = _715 + _698;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _719 <= _1365;
        else
            _719 <= _716;
    end
    assign _720 = _719 < _442;
    assign _721 = ~ _720;
    assign _705 = _391[41:26];
    assign _707 = _705 == _1410;
    assign _698 = { _1344,
                    _697 };
    assign _452 = _341[105:90];
    assign _451 = _389[105:90];
    assign _449 = f_beat == _3600;
    assign _450 = f_in_fetch & _449;
    assign _453 = _450 ? _452 : _451;
    assign _454 = { gnd,
                    _453 };
    assign _699 = _454 + _698;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _702 <= _1365;
        else
            _702 <= _699;
    end
    assign _442 = { gnd,
                    _438 };
    assign _703 = _442 < _702;
    assign _704 = ~ _703;
    assign _708 = _704 | _707;
    assign _722 = _708 & _721;
    assign _428 = _391[25:24];
    always @* begin
        case (_428)
        0:
            _438 = f_clk0;
        1:
            _438 = _434;
        2:
            _438 = _437;
        default:
            _438 = _437;
        endcase
    end
    assign _440 = _438 == _1285;
    assign _726 = _440 ? _725 : _722;
    assign _422 = f_changed_all & f_chgmask0;
    assign _424 = _422 == _1519;
    assign _425 = ~ _424;
    assign _408 = f_chgmask0 == _1519;
    assign _426 = _408 | _425;
    assign _401 = _391[7:0];
    assign _399 = _391[15:8];
    assign _400 = _398 ^ _399;
    assign _402 = _400 & _401;
    assign _404 = _402 == _1519;
    assign _7231 = f_beat + _3600;
    assign _4258 = _4257 ? _4255 : _1439;
    assign _4245 = _2546 ? _2542 : _4244;
    assign _123 = _4245;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4244 <= _2823;
        else
            _4244 <= _123;
    end
    assign _4248 = f_policy == _1511;
    assign _4249 = _4248 ? _4244 : _1439;
    assign _4250 = f_viol_now ? _4249 : _1439;
    assign _4259 = _1427 ? _4258 : _4250;
    assign _4246 = _375 == _1511;
    assign _4260 = _4246 ? _4259 : _1439;
    assign _4261 = _2546 ? _2537 : _4260;
    assign _124 = _4261;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1439 <= _2823;
        else
            _1439 <= _124;
    end
    assign _4254 = _891[110:105];
    assign _4253 = _885[110:105];
    assign _4252 = _879[110:105];
    assign _4251 = _391[110:105];
    always @* begin
        case (f_winner)
        0:
            _4255 = _4251;
        1:
            _4255 = _4252;
        2:
            _4255 = _4253;
        default:
            _4255 = _4254;
        endcase
    end
    assign _4256 = _4255 == _1439;
    assign _4257 = ~ _4256;
    assign _7227 = _4257 ? _1296 : f_beat;
    assign _7222 = f_policy == _1511;
    assign _7224 = _7222 ? _1296 : f_beat;
    assign _2798 = f_changed_all & f_watch;
    assign _2800 = _2798 == _1519;
    assign _2801 = ~ _2800;
    assign _2796 = ~ _1427;
    assign _2797 = f_in_eval & _2796;
    assign f_unexp_now = _2797 & _2801;
    assign _4265 = ~ f_amb_now;
    assign _4266 = _2795 & _4265;
    assign _4268 = _4266 ? _3875 : _4264;
    assign _4269 = _1427 ? _4264 : _4268;
    assign _4264 = f_act_en ? _1288 : _2793;
    assign _4262 = _375 == _1511;
    assign _4270 = _4262 ? _4269 : _4264;
    assign _125 = _4270;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2793 <= _1288;
        else
            _2793 <= _125;
    end
    assign _2794 = ~ _2793;
    assign _7216 = { _1303,
                     _7091 };
    assign _7212 = 16'b0000000000000001;
    assign _7213 = f_clk0 + _7212;
    assign _7209 = f_clk0 == _1285;
    assign _7210 = ~ _7209;
    assign _7211 = f_tick & _7210;
    assign _7214 = _7211 ? _7213 : f_clk0;
    assign _7077 = _479[26:24];
    assign _7075 = _891[93:91];
    assign _7074 = _885[93:91];
    assign _7073 = _879[93:91];
    assign _7072 = _391[93:91];
    assign _1217 = f_chgmask2 & f_multi_eff;
    assign _1219 = _1217 == _1519;
    assign _1210 = _1162 == _1285;
    assign _1206 = _1162 == _1410;
    assign _1207 = _1206 & _1187;
    assign _1204 = _1084 == _1158;
    assign _1208 = _1204 | _1207;
    assign _1211 = _1083 ? _1210 : _1208;
    assign _1201 = _849[3:0];
    assign _1203 = _1201 == _2429;
    assign _1212 = _1203 | _1211;
    assign _1199 = _1162 == _1285;
    assign _1195 = _1162 == _1410;
    assign _1196 = _1195 & _1187;
    assign _1193 = _1084 == _1158;
    assign _1197 = _1193 | _1196;
    assign _1200 = _1083 ? _1199 : _1197;
    assign _1191 = _1144 == _1285;
    assign _1186 = { _1303,
                     f_adjage2 };
    assign _1187 = _1081 < _1186;
    assign _1181 = _1144 == _1410;
    assign _1188 = _1181 & _1187;
    assign _1179 = _1084 == _1141;
    assign _1189 = _1179 | _1188;
    assign _1192 = _1083 ? _1191 : _1189;
    assign _1178 = _885[104:103];
    always @* begin
        case (_1178)
        0:
            _1213 = vdd;
        1:
            _1213 = _1192;
        2:
            _1213 = _1200;
        default:
            _1213 = _1212;
        endcase
    end
    assign _1177 = ~ _822;
    assign _1214 = _1177 | _1213;
    assign _1170 = _885[62:62];
    assign _1169 = _1167 == _2429;
    assign _1171 = _1169 & _1170;
    assign _1172 = _1171 & f_tx_last;
    assign _1173 = ~ _1172;
    assign _1167 = _885[61:58];
    always @* begin
        case (_1167)
        0:
            _1174 = _1173;
        1:
            _1174 = _742;
        2:
            _1174 = _746;
        3:
            _1174 = _750;
        4:
            _1174 = f_tx_empty;
        5:
            _1174 = _754;
        6:
            _1174 = f_flag6;
        7:
            _1174 = _775;
        8:
            _1174 = _780;
        9:
            _1174 = _783;
        10:
            _1174 = _786;
        11:
            _1174 = _789;
        12:
            _1174 = _794;
        13:
            _1174 = _797;
        14:
            _1174 = _811;
        default:
            _1174 = _814;
        endcase
    end
    assign _1175 = _1174 ^ _1170;
    assign _1162 = _885[57:42];
    assign _1164 = _1162 == _1285;
    assign _1152 = _341[89:74];
    assign _1151 = _383[89:74];
    assign _1149 = f_beat == _3612;
    assign _1150 = f_in_fetch & _1149;
    assign _1153 = _1150 ? _1152 : _1151;
    assign _1154 = { gnd,
                     _1153 };
    assign _1155 = _1154 + _1137;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1158 <= _1365;
        else
            _1158 <= _1155;
    end
    assign _1159 = _1158 < _1084;
    assign _1160 = ~ _1159;
    assign _1144 = _885[41:26];
    assign _1146 = _1144 == _1410;
    assign _1137 = { _1344,
                     _1136 };
    assign _1089 = _341[73:58];
    assign _1088 = _383[73:58];
    assign _1086 = f_beat == _3612;
    assign _1087 = f_in_fetch & _1086;
    assign _1090 = _1087 ? _1089 : _1088;
    assign _1091 = { gnd,
                     _1090 };
    assign _1138 = _1091 + _1137;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1141 <= _1365;
        else
            _1141 <= _1138;
    end
    assign _1084 = { gnd,
                     _1081 };
    assign _1142 = _1084 < _1141;
    assign _1143 = ~ _1142;
    assign _1147 = _1143 | _1146;
    assign _1161 = _1147 & _1160;
    assign _1080 = _885[25:24];
    always @* begin
        case (_1080)
        0:
            _1081 = f_clk0;
        1:
            _1081 = _434;
        2:
            _1081 = _437;
        default:
            _1081 = _437;
        endcase
    end
    assign _1083 = _1081 == _1285;
    assign _1165 = _1083 ? _1164 : _1161;
    assign _1074 = f_changed_all & f_chgmask2;
    assign _1076 = _1074 == _1519;
    assign _1077 = ~ _1076;
    assign _1073 = f_chgmask2 == _1519;
    assign _1078 = _1073 | _1077;
    assign _1067 = _885[7:0];
    assign _1065 = _885[15:8];
    assign _1066 = _398 ^ _1065;
    assign _1068 = _1066 & _1067;
    assign _1070 = _1068 == _1519;
    assign _1071 = f_valid2 & _1070;
    assign _1079 = _1071 & _1078;
    assign _1166 = _1079 & _1165;
    assign _1176 = _1166 & _1175;
    assign _1215 = _1176 & _1214;
    assign _1216 = f_in_eval & _1215;
    assign _1220 = _1216 & _1219;
    assign f_fire2 = _1220 & _906;
    assign _1224 = f_fire2 ? _1511 : _1569;
    assign f_policy = _479[59:58];
    assign _905 = f_policy == _1510;
    assign f_valid3 = _891[111:111];
    assign _895 = f_valid3 ? f_chgmask3 : _1519;
    assign f_valid2 = _885[111:111];
    assign _889 = f_valid2 ? f_chgmask2 : _1519;
    assign _883 = f_valid1 ? f_chgmask1 : _1519;
    assign _877 = f_valid0 ? f_chgmask0 : _1519;
    assign _878 = f_watch | _877;
    assign _884 = _878 | _883;
    assign _890 = _884 | _889;
    assign f_relevant = _890 | _895;
    assign _897 = f_multi_eff & f_relevant;
    assign _899 = _897 == _1519;
    assign _900 = ~ _899;
    assign f_amb_now = f_in_eval & _900;
    assign _902 = ~ f_amb_now;
    assign _906 = _902 | _905;
    assign _869 = f_changed & f_chg_now;
    assign _4275 = f_changed & f_chg_now;
    assign _4276 = _868 | _4275;
    assign _4272 = _375 == _1511;
    assign _4274 = _4272 ? _1519 : _868;
    assign _4271 = _375 == _1510;
    assign _4277 = _4271 ? _4276 : _4274;
    assign _4279 = _2546 ? _1519 : _4277;
    assign _126 = _4279;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _868 <= _1519;
        else
            _868 <= _126;
    end
    assign f_multi_eff = _868 | _869;
    assign _1060 = f_chgmask1 & f_multi_eff;
    assign _1062 = _1060 == _1519;
    assign _1053 = _1005 == _1285;
    assign _1049 = _1005 == _1410;
    assign _1050 = _1049 & _1030;
    assign _1047 = _927 == _1001;
    assign _1051 = _1047 | _1050;
    assign _1054 = _926 ? _1053 : _1051;
    assign _847 = 16'b1010110011100001;
    assign _4284 = _849[10:10];
    assign _4283 = _849[12:12];
    assign _4285 = _4283 ^ _4284;
    assign _4282 = _849[13:13];
    assign _4286 = _4282 ^ _4285;
    assign _4281 = _849[15:15];
    assign _4287 = _4281 ^ _4286;
    assign _4280 = _849[14:0];
    assign _4288 = { _4280,
                     _4287 };
    assign _127 = _4288;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _849 <= _847;
        else
            _849 <= _127;
    end
    assign _1044 = _849[3:0];
    assign _1046 = _1044 == _2429;
    assign _1055 = _1046 | _1054;
    assign _1042 = _1005 == _1285;
    assign _1038 = _1005 == _1410;
    assign _1039 = _1038 & _1030;
    assign _1036 = _927 == _1001;
    assign _1040 = _1036 | _1039;
    assign _1043 = _926 ? _1042 : _1040;
    assign _1034 = _987 == _1285;
    assign _1029 = { _1303,
                     f_adjage1 };
    assign _1030 = _924 < _1029;
    assign _1024 = _987 == _1410;
    assign _1031 = _1024 & _1030;
    assign _1022 = _927 == _984;
    assign _1032 = _1022 | _1031;
    assign _1035 = _926 ? _1034 : _1032;
    assign _1021 = _879[104:103];
    always @* begin
        case (_1021)
        0:
            _1056 = vdd;
        1:
            _1056 = _1035;
        2:
            _1056 = _1043;
        default:
            _1056 = _1055;
        endcase
    end
    assign _4289 = _1430[1:0];
    assign _4290 = _2546 ? _4289 : _820;
    assign _128 = _4290;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _820 <= _2751;
        else
            _820 <= _128;
    end
    assign _822 = _820 == _1511;
    assign _1020 = ~ _822;
    assign _1057 = _1020 | _1056;
    assign _4294 = _4008 ? _3875 : _4292;
    assign _4292 = _3974 ? _3875 : _814;
    assign _4295 = _1825 ? _4294 : _4292;
    assign _4297 = _3960 ? _1288 : _4295;
    assign _4299 = _3704 ? _1288 : _4297;
    assign _129 = _4299;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _814 <= _1288;
        else
            _814 <= _129;
    end
    assign _4803 = _4318[7:0];
    assign _4804 = _4803 == _4602;
    assign _4769 = _4318[7:0];
    assign _4770 = _4769 + _4602;
    assign _4771 = { _1519,
                     _4770 };
    assign _4765 = 16'b1010000000000001;
    assign _4763 = _4757[15:1];
    assign _4764 = { _1288,
                     _4763 };
    assign _4766 = _4764 ^ _4765;
    assign _4760 = _4757[15:1];
    assign _4761 = { _1288,
                     _4760 };
    assign _4753 = _4747[15:1];
    assign _4754 = { _1288,
                     _4753 };
    assign _4756 = _4754 ^ _4765;
    assign _4750 = _4747[15:1];
    assign _4751 = { _1288,
                     _4750 };
    assign _4743 = _4737[15:1];
    assign _4744 = { _1288,
                     _4743 };
    assign _4746 = _4744 ^ _4765;
    assign _4740 = _4737[15:1];
    assign _4741 = { _1288,
                     _4740 };
    assign _4733 = _4727[15:1];
    assign _4734 = { _1288,
                     _4733 };
    assign _4736 = _4734 ^ _4765;
    assign _4730 = _4727[15:1];
    assign _4731 = { _1288,
                     _4730 };
    assign _4723 = _4717[15:1];
    assign _4724 = { _1288,
                     _4723 };
    assign _4726 = _4724 ^ _4765;
    assign _4720 = _4717[15:1];
    assign _4721 = { _1288,
                     _4720 };
    assign _4713 = _4707[15:1];
    assign _4714 = { _1288,
                     _4713 };
    assign _4716 = _4714 ^ _4765;
    assign _4710 = _4707[15:1];
    assign _4711 = { _1288,
                     _4710 };
    assign _4703 = _4697[15:1];
    assign _4704 = { _1288,
                     _4703 };
    assign _4706 = _4704 ^ _4765;
    assign _4700 = _4697[15:1];
    assign _4701 = { _1288,
                     _4700 };
    assign _4693 = _4687[15:1];
    assign _4694 = { _1288,
                     _4693 };
    assign _4696 = _4694 ^ _4765;
    assign _4690 = _4687[15:1];
    assign _4691 = { _1288,
                     _4690 };
    assign _4686 = { _1519,
                     _4602 };
    assign _4687 = _4318 ^ _4686;
    assign _4688 = _4687[0:0];
    assign _4697 = _4688 ? _4696 : _4691;
    assign _4698 = _4697[0:0];
    assign _4707 = _4698 ? _4706 : _4701;
    assign _4708 = _4707[0:0];
    assign _4717 = _4708 ? _4716 : _4711;
    assign _4718 = _4717[0:0];
    assign _4727 = _4718 ? _4726 : _4721;
    assign _4728 = _4727[0:0];
    assign _4737 = _4728 ? _4736 : _4731;
    assign _4738 = _4737[0:0];
    assign _4747 = _4738 ? _4746 : _4741;
    assign _4748 = _4747[0:0];
    assign _4757 = _4748 ? _4756 : _4751;
    assign _4758 = _4757[0:0];
    assign _4767 = _4758 ? _4766 : _4761;
    assign _4681 = 8'b00000111;
    assign _4678 = _4673[6:0];
    assign _4680 = { _4678,
                     _1288 };
    assign _4682 = _4680 ^ _4681;
    assign _4675 = _4673[6:0];
    assign _4677 = { _4675,
                     _1288 };
    assign _4668 = _4663[6:0];
    assign _4670 = { _4668,
                     _1288 };
    assign _4672 = _4670 ^ _4681;
    assign _4665 = _4663[6:0];
    assign _4667 = { _4665,
                     _1288 };
    assign _4658 = _4653[6:0];
    assign _4660 = { _4658,
                     _1288 };
    assign _4662 = _4660 ^ _4681;
    assign _4655 = _4653[6:0];
    assign _4657 = { _4655,
                     _1288 };
    assign _4648 = _4643[6:0];
    assign _4650 = { _4648,
                     _1288 };
    assign _4652 = _4650 ^ _4681;
    assign _4645 = _4643[6:0];
    assign _4647 = { _4645,
                     _1288 };
    assign _4638 = _4633[6:0];
    assign _4640 = { _4638,
                     _1288 };
    assign _4642 = _4640 ^ _4681;
    assign _4635 = _4633[6:0];
    assign _4637 = { _4635,
                     _1288 };
    assign _4628 = _4623[6:0];
    assign _4630 = { _4628,
                     _1288 };
    assign _4632 = _4630 ^ _4681;
    assign _4625 = _4623[6:0];
    assign _4627 = { _4625,
                     _1288 };
    assign _4618 = _4613[6:0];
    assign _4620 = { _4618,
                     _1288 };
    assign _4622 = _4620 ^ _4681;
    assign _4615 = _4613[6:0];
    assign _4617 = { _4615,
                     _1288 };
    assign _4608 = _4603[6:0];
    assign _4610 = { _4608,
                     _1288 };
    assign _4612 = _4610 ^ _4681;
    assign _4605 = _4603[6:0];
    assign _4607 = { _4605,
                     _1288 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4601 <= _1519;
        else
            _4601 <= _4598;
    end
    assign _4321 = _800[2:2];
    assign _4602 = _4321 ? _4601 : f_eng_d;
    assign _4320 = _4318[7:0];
    assign _4603 = _4320 ^ _4602;
    assign _4604 = _4603[7:7];
    assign _4613 = _4604 ? _4612 : _4607;
    assign _4614 = _4613[7:7];
    assign _4623 = _4614 ? _4622 : _4617;
    assign _4624 = _4623[7:7];
    assign _4633 = _4624 ? _4632 : _4627;
    assign _4634 = _4633[7:7];
    assign _4643 = _4634 ? _4642 : _4637;
    assign _4644 = _4643[7:7];
    assign _4653 = _4644 ? _4652 : _4647;
    assign _4654 = _4653[7:7];
    assign _4663 = _4654 ? _4662 : _4657;
    assign _4664 = _4663[7:7];
    assign _4673 = _4664 ? _4672 : _4667;
    assign _4674 = _4673[7:7];
    assign _4683 = _4674 ? _4682 : _4677;
    assign _4684 = { _1519,
                     _4683 };
    assign _4314 = _4300 == _1511;
    assign _4317 = _4314 ? _1285 : _1410;
    assign _4775 = _4300 == _2751;
    assign _4777 = _4775 ? _1410 : _4317;
    assign _4773 = _4309 ? _4772 : _3647;
    assign _4778 = _4303 ? _4777 : _4773;
    assign _130 = _4778;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3647 <= _1410;
        else
            _3647 <= _130;
    end
    assign _4794 = _4309 ? _1288 : _4312;
    assign _4790 = f_w_rx_pin[2:2];
    assign _4788 = f_w_rx_op == _2751;
    assign _4789 = _1427 & _4788;
    assign _4791 = _4789 & _4790;
    assign _4786 = _4785 | _187;
    assign _4792 = _4786 | _4791;
    assign _4796 = _4792 ? _3875 : _4794;
    assign _4798 = _4303 ? _1288 : _4796;
    assign _131 = _4798;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4312 <= _1288;
        else
            _4312 <= _131;
    end
    assign _4318 = _4312 ? _4317 : _3647;
    always @* begin
        case (_4300)
        0:
            _4772 = _4318;
        1:
            _4772 = _4684;
        2:
            _4772 = _4767;
        default:
            _4772 = _4771;
        endcase
    end
    assign _4802 = _4772 == _1410;
    assign _4800 = _4300 == _1569;
    assign _4805 = _4800 ? _4804 : _4802;
    assign _4305 = f_act_en & _3836;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4308 <= _1288;
        else
            _4308 <= _4305;
    end
    assign _4304 = _800[2:2];
    assign _4309 = _4304 ? _4308 : f_eng_push;
    assign _4806 = _4309 ? _4805 : _810;
    assign _4300 = _800[1:0];
    assign _4302 = _4300 == _2751;
    assign _4303 = _2546 | _4302;
    assign _4808 = _4303 ? _1288 : _4806;
    assign _132 = _4808;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _810 <= _1288;
        else
            _810 <= _132;
    end
    assign _4823 = _4815 ^ _4822;
    assign _4831 = _4823 & _4830;
    assign _4833 = _4831 == _1410;
    assign _4810 = ~ _4809;
    assign _4834 = _4810 & _4833;
    assign _4836 = _4834 ? _3875 : _807;
    assign _4837 = _1839 ? _4836 : _807;
    assign _4838 = _4008 ? _807 : _4837;
    assign _4839 = _1825 ? _4838 : _807;
    assign _4841 = _3960 ? _1288 : _4839;
    assign _4843 = _3704 ? _1288 : _4841;
    assign _133 = _4843;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _807 <= _1288;
        else
            _807 <= _133;
    end
    assign _4847 = _1497[2:0];
    assign _4844 = _1567[3:0];
    assign _4846 = _4844 == _2353;
    assign _4848 = _4846 ? _4847 : _800;
    assign _4849 = _3886 ? _4848 : _800;
    assign _134 = _4849;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _800 <= _1296;
        else
            _800 <= _134;
    end
    assign _801 = _800[1:0];
    assign _803 = _801 == _2751;
    assign _804 = ~ _803;
    assign _811 = _804 ? _810 : _807;
    assign _4857 = _303[1:1];
    assign _4858 = ~ _4857;
    assign _4853 = _1567[4:0];
    assign _4855 = _4853 == _3014;
    assign _4850 = _1567[5:5];
    assign _4852 = _4850 == _3875;
    assign _4856 = _4852 & _4855;
    assign _4859 = _4856 & _4858;
    assign _4860 = _4859 ? _1497 : _4829;
    assign _4861 = _4118 ? _4860 : _4829;
    assign _135 = _4861;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4829 <= _1519;
        else
            _4829 <= _135;
    end
    assign _4869 = _303[1:1];
    assign _4870 = ~ _4869;
    assign _4865 = _1567[4:0];
    assign _4867 = _4865 == _3020;
    assign _4862 = _1567[5:5];
    assign _4864 = _4862 == _3875;
    assign _4868 = _4864 & _4867;
    assign _4871 = _4868 & _4870;
    assign _4872 = _4871 ? _1497 : _4826;
    assign _4873 = _4118 ? _4872 : _4826;
    assign _136 = _4873;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4826 <= _1519;
        else
            _4826 <= _136;
    end
    assign _4830 = { _4826,
                     _4829 };
    assign _4881 = _303[1:1];
    assign _4882 = ~ _4881;
    assign _4877 = _1567[4:0];
    assign _4879 = _4877 == _3002;
    assign _4874 = _1567[5:5];
    assign _4876 = _4874 == _3875;
    assign _4880 = _4876 & _4879;
    assign _4883 = _4880 & _4882;
    assign _4884 = _4883 ? _1497 : _4821;
    assign _4885 = _4118 ? _4884 : _4821;
    assign _137 = _4885;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4821 <= _1519;
        else
            _4821 <= _137;
    end
    assign _4893 = _303[1:1];
    assign _4894 = ~ _4893;
    assign _4889 = _1567[4:0];
    assign _4891 = _4889 == _3008;
    assign _4886 = _1567[5:5];
    assign _4888 = _4886 == _3875;
    assign _4892 = _4888 & _4891;
    assign _4895 = _4892 & _4894;
    assign _4896 = _4895 ? _1497 : _4818;
    assign _4897 = _4118 ? _4896 : _4818;
    assign _138 = _4897;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4818 <= _1519;
        else
            _4818 <= _138;
    end
    assign _4822 = { _4818,
                     _4821 };
    assign _4936 = g_crc_0[31:16];
    assign _4937 = _4936 ^ _4822;
    assign _4938 = _4937 & _4830;
    assign _4940 = _4938 == _1410;
    assign _4911 = _3999 == _4910;
    assign _4912 = ~ _4911;
    assign _4914 = _4904 ? _4913 : g_crc_bad;
    assign _4915 = _1839 ? _4914 : g_crc_bad;
    assign _4916 = _4008 ? g_crc_bad : _4915;
    assign _4917 = _1825 ? _4916 : g_crc_bad;
    assign _4919 = _3960 ? _1288 : _4917;
    assign _139 = _4919;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_crc_bad <= _1288;
        else
            g_crc_bad <= _139;
    end
    assign _4913 = g_crc_bad | _4912;
    assign _4930 = ~ _4913;
    assign _4928 = 6'b000001;
    assign _4929 = g_left_0 == _4928;
    assign _4931 = _4929 ? _4930 : _797;
    assign _4932 = _4904 ? _4931 : _797;
    assign _4933 = _1839 ? _4932 : _797;
    assign _4934 = _4008 ? _797 : _4933;
    assign _4935 = _1825 ? _4934 : _797;
    assign _4923 = ~ _3704;
    assign _4921 = ~ _3960;
    assign _4920 = g_rx_push & _4809;
    assign _4922 = _4920 & _4921;
    assign _4924 = _4922 & _4923;
    assign _140 = _4924;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_resid_chk <= _1288;
        else
            g_resid_chk <= _140;
    end
    assign _4941 = g_resid_chk ? _4940 : _4935;
    assign _4943 = _3960 ? _1288 : _4941;
    assign _4945 = _3704 ? _1288 : _4943;
    assign _141 = _4945;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _797 <= _1288;
        else
            _797 <= _141;
    end
    assign _4949 = _3951 ? _3875 : _4947;
    assign _4947 = _3917 ? _3875 : _789;
    assign _4950 = _2192 ? _4949 : _4947;
    assign _4952 = _3903 ? _1288 : _4950;
    assign _4954 = _3662 ? _1288 : _4952;
    assign _142 = _4954;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _789 <= _1288;
        else
            _789 <= _142;
    end
    assign _4969 = _4961 ^ _4968;
    assign _4977 = _4969 & _4976;
    assign _4979 = _4977 == _1410;
    assign _4956 = ~ _4955;
    assign _4980 = _4956 & _4979;
    assign _4982 = _4980 ? _3875 : _786;
    assign _4983 = _2206 ? _4982 : _786;
    assign _4984 = _3951 ? _786 : _4983;
    assign _4985 = _2192 ? _4984 : _786;
    assign _4987 = _3903 ? _1288 : _4985;
    assign _4989 = _3662 ? _1288 : _4987;
    assign _143 = _4989;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _786 <= _1288;
        else
            _786 <= _143;
    end
    assign _4997 = _303[0:0];
    assign _4998 = ~ _4997;
    assign _4993 = _1567[4:0];
    assign _4995 = _4993 == _3014;
    assign _4990 = _1567[5:5];
    assign _4992 = _4990 == _1288;
    assign _4996 = _4992 & _4995;
    assign _4999 = _4996 & _4998;
    assign _5000 = _4999 ? _1497 : _4975;
    assign _5001 = _4118 ? _5000 : _4975;
    assign _144 = _5001;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4975 <= _1519;
        else
            _4975 <= _144;
    end
    assign _5009 = _303[0:0];
    assign _5010 = ~ _5009;
    assign _5005 = _1567[4:0];
    assign _5007 = _5005 == _3020;
    assign _5002 = _1567[5:5];
    assign _5004 = _5002 == _1288;
    assign _5008 = _5004 & _5007;
    assign _5011 = _5008 & _5010;
    assign _5012 = _5011 ? _1497 : _4972;
    assign _5013 = _4118 ? _5012 : _4972;
    assign _145 = _5013;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4972 <= _1519;
        else
            _4972 <= _145;
    end
    assign _4976 = { _4972,
                     _4975 };
    assign _5021 = _303[0:0];
    assign _5022 = ~ _5021;
    assign _5017 = _1567[4:0];
    assign _5019 = _5017 == _3002;
    assign _5014 = _1567[5:5];
    assign _5016 = _5014 == _1288;
    assign _5020 = _5016 & _5019;
    assign _5023 = _5020 & _5022;
    assign _5024 = _5023 ? _1497 : _4967;
    assign _5025 = _4118 ? _5024 : _4967;
    assign _146 = _5025;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4967 <= _1519;
        else
            _4967 <= _146;
    end
    assign _5033 = _303[0:0];
    assign _5034 = ~ _5033;
    assign _5029 = _1567[4:0];
    assign _5031 = _5029 == _3008;
    assign _5026 = _1567[5:5];
    assign _5028 = _5026 == _1288;
    assign _5032 = _5028 & _5031;
    assign _5035 = _5032 & _5034;
    assign _5036 = _5035 ? _1497 : _4964;
    assign _5037 = _4118 ? _5036 : _4964;
    assign _147 = _5037;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4964 <= _1519;
        else
            _4964 <= _147;
    end
    assign _4968 = { _4964,
                     _4967 };
    assign _5076 = g_crc[31:16];
    assign _5077 = _5076 ^ _4968;
    assign _5078 = _5077 & _4976;
    assign _5080 = _5078 == _1410;
    assign _5051 = _3942 == _5050;
    assign _5052 = ~ _5051;
    assign _5054 = _5044 ? _5053 : g_crc_bad_0;
    assign _5055 = _2206 ? _5054 : g_crc_bad_0;
    assign _5056 = _3951 ? g_crc_bad_0 : _5055;
    assign _5057 = _2192 ? _5056 : g_crc_bad_0;
    assign _5059 = _3903 ? _1288 : _5057;
    assign _148 = _5059;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_crc_bad_0 <= _1288;
        else
            g_crc_bad_0 <= _148;
    end
    assign _5053 = g_crc_bad_0 | _5052;
    assign _5070 = ~ _5053;
    assign _5069 = g_left == _4928;
    assign _5071 = _5069 ? _5070 : _783;
    assign _5072 = _5044 ? _5071 : _783;
    assign _5073 = _2206 ? _5072 : _783;
    assign _5074 = _3951 ? _783 : _5073;
    assign _5075 = _2192 ? _5074 : _783;
    assign _5063 = ~ _3662;
    assign _5061 = ~ _3903;
    assign _5060 = g_rx_push_0 & _4955;
    assign _5062 = _5060 & _5061;
    assign _5064 = _5062 & _5063;
    assign _149 = _5064;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_resid_chk_0 <= _1288;
        else
            g_resid_chk_0 <= _149;
    end
    assign _5081 = g_resid_chk_0 ? _5080 : _5075;
    assign _5083 = _3903 ? _1288 : _5081;
    assign _5085 = _3662 ? _1288 : _5083;
    assign _150 = _5085;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _783 <= _1288;
        else
            _783 <= _150;
    end
    assign _5087 = _3799 == _2404;
    assign _5088 = _5087 ? _1497 : _773;
    assign _5089 = _3797 ? _5088 : _773;
    assign _151 = _5089;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _773 <= _1519;
        else
            _773 <= _151;
    end
    assign _774 = _773[6:0];
    assign _770 = f_rx_sr[7:1];
    assign _775 = _770 == _774;
    assign _768 = f_rx_sr[7:7];
    assign _766 = f_rx_sr[6:6];
    assign _764 = f_rx_sr[5:5];
    assign _762 = f_rx_sr[4:4];
    assign _760 = f_rx_sr[3:3];
    assign _758 = f_rx_sr[2:2];
    assign _756 = f_rx_sr[1:1];
    assign _755 = f_rx_sr[0:0];
    assign _757 = _755 ^ _756;
    assign _759 = _757 ^ _758;
    assign _761 = _759 ^ _760;
    assign _763 = _761 ^ _762;
    assign _765 = _763 ^ _764;
    assign _767 = _765 ^ _766;
    assign f_flag6 = _767 ^ _768;
    assign _753 = 6'b100000;
    assign _5128 = f_rx_used + _4928;
    assign _5126 = f_rx_used - _4928;
    assign _5129 = _2881 ? _5128 : _5126;
    assign _5122 = f_rx_rc - _4928;
    assign _5123 = _2900 ? _5122 : f_rx_rc;
    assign _5118 = ~ _187;
    assign _5111 = ~ f_eng_push;
    assign _5112 = _4785 & _5111;
    assign _5100 = _4785 & f_eng_push;
    assign _5099 = _5098 | _4785;
    assign _5101 = _3759 ? _5100 : _5099;
    assign _5094 = ~ _3759;
    assign _5095 = _5094 & _4785;
    assign _5102 = f_eng_wait ? _5101 : _5095;
    assign _5091 = ~ f_eng_push;
    assign _5090 = ~ f_eng_wait;
    assign _5092 = _5090 & _5091;
    assign _5093 = _187 | _5092;
    assign _5104 = _5093 ? _1288 : _5102;
    assign _152 = _5104;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5098 <= _1288;
        else
            _5098 <= _152;
    end
    assign _5113 = _5098 | _5112;
    assign _5110 = f_eng_wait & _3759;
    assign _5114 = _5110 & _5113;
    assign _5107 = ~ f_eng_push;
    assign _5108 = _5107 | _3759;
    assign _4781 = f_w_rx_pin[1:1];
    assign _4779 = ~ f_entry_now;
    assign _4780 = _3737 & _4779;
    assign _4782 = _4780 & _4781;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4785 <= _1288;
        else
            _4785 <= _4782;
    end
    assign _5105 = ~ f_eng_wait;
    assign _5106 = _5105 & _4785;
    assign _5109 = _5106 & _5108;
    assign _5115 = _5109 | _5114;
    assign _153 = _5115;
    assign _5119 = _153 & _5118;
    assign _5117 = ~ _5116;
    assign _5120 = _5117 | _5119;
    assign _5131 = _5120 ? _5130 : _5123;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5134 <= _2823;
        else
            _5134 <= _5131;
    end
    assign f_rx_rc = _5134;
    assign _2898 = f_rx_rc == _2823;
    assign _2899 = ~ _2898;
    assign _5136 = _1481 == _3624;
    assign _4192 = _1468 & _1473;
    assign _4193 = _4192 & _1478;
    assign _5137 = _4193 & _5136;
    assign _5140 = _5137 ? _3875 : _1288;
    assign _155 = _5140;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2896 <= _1288;
        else
            _2896 <= _155;
    end
    assign _2900 = _2896 & _2899;
    assign _2880 = ~ _187;
    assign _2878 = ~ _754;
    assign _5147 = ~ _5146;
    assign _5143 = f_eng_wait | f_eng_push;
    assign _5141 = _3690 | _3693;
    assign _5142 = _3654 | _5141;
    assign _5144 = _5142 | _5143;
    assign _5148 = _5144 & _5147;
    assign f_rx_push = _5148;
    assign _2879 = f_rx_push & _2878;
    assign _2881 = _2879 & _2880;
    assign _5124 = _2881 ^ _2900;
    assign _5130 = _5124 ? _5129 : f_rx_used;
    assign _5149 = _187 ? _5123 : _5130;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5152 <= _2823;
        else
            _5152 <= _5149;
    end
    assign f_rx_used = _5152;
    assign _754 = f_rx_used == _753;
    assign _750 = f_rx_sr[0:0];
    assign _5172 = f_tx_sr[7:1];
    assign _5173 = { vdd,
                     _5172 };
    assign _5168 = f_tx_sr[7:4];
    assign _5169 = { _2353,
                     _5168 };
    assign _5165 = f_tx_sr[7:2];
    assign _5166 = { _1569,
                     _5165 };
    assign _5162 = f_tx_sr[7:1];
    assign _5163 = { vdd,
                     _5162 };
    assign _2608 = f_w_rx_pin[1:0];
    assign _2601 = f_w_rx_op == _2751;
    assign _2609 = _2601 ? _2608 : _2751;
    always @* begin
        case (_2609)
        0:
            _5171 = _5163;
        1:
            _5171 = _5166;
        2:
            _5171 = _5169;
        default:
            _5171 = _1517;
        endcase
    end
    assign _5174 = f_entry_now ? _5173 : _5171;
    assign _5160 = _4598[7:7];
    assign _5159 = _4598[6:6];
    assign _5158 = _4598[5:5];
    assign _5157 = _4598[4:4];
    assign _5156 = _4598[3:3];
    assign _5155 = _4598[2:2];
    assign _5154 = _4598[1:1];
    assign _5153 = _4598[0:0];
    assign _5161 = { _5153,
                     _5154,
                     _5155,
                     _5156,
                     _5157,
                     _5158,
                     _5159,
                     _5160 };
    assign _4598 = f_tx_empty ? _1517 : _4596;
    always @* begin
        case (f_a_tx_op)
        0:
            _5175 = f_tx_sr;
        1:
            _5175 = _4598;
        2:
            _5175 = _5161;
        default:
            _5175 = _5174;
        endcase
    end
    assign _5176 = f_act_en ? _5175 : f_tx_sr;
    assign _158 = _5176;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tx_sr <= _1519;
        else
            f_tx_sr <= _158;
    end
    assign _746 = f_tx_sr[0:0];
    assign _5177 = 8'b00001000;
    assign _5181 = _3799 == _2353;
    assign _5182 = _5181 ? _1497 : _5179;
    assign _5183 = _3797 ? _5182 : _5179;
    assign _159 = _5183;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5179 <= _5177;
        else
            _5179 <= _159;
    end
    assign _5202 = _740 + _2610;
    assign _5188 = _3799 == _2359;
    assign _5189 = _5188 ? _1497 : _5186;
    assign _5190 = _3797 ? _5189 : _5186;
    assign _160 = _5190;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5186 <= _4681;
        else
            _5186 <= _160;
    end
    assign _5200 = _1430[7:7];
    assign _5203 = _5200 ? _5202 : _5186;
    assign _5199 = _740 - _2610;
    assign _5196 = _479[30:29];
    assign _5194 = _891[99:98];
    assign _5193 = _885[99:98];
    assign _5192 = _879[99:98];
    assign _5191 = _391[99:98];
    always @* begin
        case (f_winner)
        0:
            _5195 = _5191;
        1:
            _5195 = _5192;
        2:
            _5195 = _5193;
        default:
            _5195 = _5194;
        endcase
    end
    assign _5197 = f_entry_now ? _5196 : _5195;
    always @* begin
        case (_5197)
        0:
            _5204 = _740;
        1:
            _5204 = _5199;
        2:
            _5204 = _5203;
        default:
            _5204 = _5179;
        endcase
    end
    assign _5205 = f_act_en ? _5204 : _740;
    assign _161 = _5205;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _740 <= _1519;
        else
            _740 <= _161;
    end
    assign _742 = _740 == _1519;
    assign f_tx_head_mark = _4595[8:8];
    assign _7056 = _309 + _4928;
    assign _7054 = _309 - _4928;
    assign _7057 = _4401 ? _7056 : _7054;
    assign _3657 = _309 == _753;
    assign _4400 = ~ _3657;
    assign _4397 = ~ _3655;
    assign _5211 = _5208 ? _3875 : _1288;
    assign _162 = _5211;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4082 <= _1288;
        else
            _4082 <= _162;
    end
    assign _4398 = _4082 & _4397;
    assign _3652 = _2257 & _2002;
    assign _3653 = ~ _3652;
    assign _2294 = ~ g_rx_push_0;
    assign _2288 = g_bitpos + _3600;
    assign _2283 = ~ _2205;
    assign g_tx_bit = _2273 & _2281;
    assign _2284 = g_tx_bit & _2283;
    assign _2285 = _2284 & g_data_left;
    assign _2286 = _2241 | _2285;
    assign _2289 = _2286 ? _2288 : g_bitpos;
    assign _2291 = _2289 == _1296;
    assign _2292 = ~ _2291;
    assign _2253 = _2252 & _2002;
    assign _2293 = _2253 & _2292;
    assign _2295 = _2293 & _2294;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2298 <= _1288;
        else
            _2298 <= _2295;
    end
    assign _2246 = g_bitpos == _3636;
    assign _2233 = g_cnt[5:0];
    assign _2238 = _2233 < _2237;
    assign _2239 = ~ _2238;
    assign _2229 = g_cnt[15:6];
    assign _2231 = _2229 == _1300;
    assign _2232 = ~ _2231;
    assign _2240 = _2232 | _2239;
    assign _7039 = ~ _2004;
    assign _7040 = _2002 & _7039;
    assign _7041 = _7040 | _2259;
    assign _7044 = _7041 ? _1510 : _1511;
    assign _7032 = ~ _2281;
    assign _7033 = _2273 & _7032;
    assign _7034 = _780 | _7033;
    assign _7035 = _7034 | _7024;
    assign _7037 = _7035 ? _1511 : _7031;
    assign _7018 = g_run + _3600;
    assign _7015 = g_run + _3600;
    assign _7011 = vdd == g_last;
    assign _7009 = g_run == _1296;
    assign _7010 = ~ _7009;
    assign _7012 = _7010 & _7011;
    assign _7016 = _7012 ? _7015 : _3600;
    assign _7007 = _2196 == _1511;
    assign _7019 = _7007 ? _7018 : _7016;
    assign _7020 = _7019 == _2203;
    assign _7001 = g_run + _3600;
    assign _6997 = gnd == g_last;
    assign _6995 = g_run == _1296;
    assign _6996 = ~ _6995;
    assign _6998 = _6996 & _6997;
    assign _7002 = _6998 ? _7001 : _3600;
    assign _6993 = _2196 == _1511;
    assign _7004 = _6993 ? _1296 : _7002;
    assign _7005 = _7004 == _2203;
    assign _7021 = _3942 ? _7020 : _7005;
    assign _7022 = _2199 & _7021;
    assign _7023 = ~ _7022;
    assign _6989 = g_left == _4928;
    assign _6987 = g_left == _2823;
    assign _6990 = _5044 ? _6989 : _6987;
    assign _6982 = g_cnt + _7212;
    assign _6983 = _6982 == _2226;
    assign _6980 = g_cnt == _2226;
    assign _6984 = _2228 ? _6983 : _6980;
    assign _6978 = ~ _3951;
    assign _6979 = _2192 & _6978;
    assign _6985 = _6979 & _6984;
    assign _6991 = _6985 & _6990;
    assign _7024 = _6991 & _7023;
    assign _7026 = _7024 ? _1569 : _6977;
    assign _7028 = _3951 ? _2751 : _7026;
    assign _6974 = _2281 ? _6972 : _1569;
    assign _6968 = _2029 & _2027;
    assign _6970 = _6968 ? _1511 : g_mode_0;
    assign _6972 = _2261 ? _1511 : _6970;
    assign _6975 = _2273 ? _6974 : _6972;
    assign _5243 = _2281 ? _5242 : _5214;
    assign _5244 = _2273 ? _5243 : _5214;
    assign _163 = _5244;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5214 <= _1288;
        else
            _5214 <= _163;
    end
    assign _5256 = ~ _5242;
    assign _5254 = ~ f_lane0_out;
    assign _5255 = _5242 ? f_lane0_out : _5254;
    always @* begin
        case (_2030)
        0:
            _5257 = _5242;
        1:
            _5257 = _5255;
        2:
            _5257 = _5256;
        default:
            _5257 = _5242;
        endcase
    end
    assign _5258 = _2281 ? _5257 : _3875;
    assign _5259 = _2273 ? _5258 : f_lane0_out;
    assign _5251 = ~ _2272;
    assign _5248 = _2030 == _1511;
    assign _5245 = ~ _2002;
    assign _5246 = _1998 & _5245;
    assign _5249 = _5246 & _5248;
    assign _5250 = _5249 & _2191;
    assign _5252 = _5250 & _5251;
    assign _5260 = _5252 ? _5214 : _5259;
    assign _5262 = _3917 ? _3875 : _5260;
    assign _5264 = _2252 ? _3875 : _5262;
    assign _5266 = _3903 ? _3875 : _5264;
    assign _5268 = _3662 ? _3875 : _5266;
    assign _164 = _5268;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _164;
    end
    assign _3915 = _2020 == f_lane0_out;
    assign _3916 = ~ _3915;
    assign _2167 = _2161 == _1410;
    assign _2164 = _2082 == _2161;
    assign _2155 = _2046[15:2];
    assign _2156 = { _2751,
                     _2155 };
    assign _2152 = _2046[15:1];
    assign _2153 = { _1288,
                     _2152 };
    assign _2157 = _2153 + _2156;
    assign _2149 = _2046[15:1];
    assign _2150 = { _1288,
                     _2149 };
    assign _2147 = _2002 & _2032;
    assign _2158 = _2147 ? _2157 : _2150;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2161 <= _1410;
        else
            _2161 <= _2158;
    end
    assign _2162 = g_ph == _2161;
    assign _2146 = ~ _2145;
    assign _2163 = _2146 & _2162;
    assign _2165 = _2139 ? _2164 : _2163;
    assign _2168 = _2035 ? _2167 : _2165;
    assign _2191 = _2004 ? _2190 : _2168;
    assign _3911 = _2030 == _1511;
    assign _3912 = ~ _3911;
    assign _3908 = ~ _2004;
    assign _3906 = _2001[6:6];
    assign _6942 = ~ _1634;
    assign _6943 = _1632 & _6942;
    assign _6944 = _6943 | _1892;
    assign _6947 = _6944 ? _1510 : _1511;
    assign _6935 = ~ _1914;
    assign _6936 = _1906 & _6935;
    assign _6937 = _794 | _6936;
    assign _6938 = _6937 | _6927;
    assign _6940 = _6938 ? _1511 : _6934;
    assign _6921 = g_run_0 + _3600;
    assign _6918 = g_run_0 + _3600;
    assign _6914 = vdd == g_last_0;
    assign _6912 = g_run_0 == _1296;
    assign _6913 = ~ _6912;
    assign _6915 = _6913 & _6914;
    assign _6919 = _6915 ? _6918 : _3600;
    assign _6910 = _1829 == _1511;
    assign _6922 = _6910 ? _6921 : _6919;
    assign _6923 = _6922 == _1836;
    assign _6904 = g_run_0 + _3600;
    assign _6900 = gnd == g_last_0;
    assign _6898 = g_run_0 == _1296;
    assign _6899 = ~ _6898;
    assign _6901 = _6899 & _6900;
    assign _6905 = _6901 ? _6904 : _3600;
    assign _6896 = _1829 == _1511;
    assign _6907 = _6896 ? _1296 : _6905;
    assign _6908 = _6907 == _1836;
    assign _6924 = _3999 ? _6923 : _6908;
    assign _6925 = _1832 & _6924;
    assign _6926 = ~ _6925;
    assign _6892 = g_left_0 == _4928;
    assign _6890 = g_left_0 == _2823;
    assign _6893 = _4904 ? _6892 : _6890;
    assign _6885 = g_cnt_0 + _7212;
    assign _6886 = _6885 == _1859;
    assign _6883 = g_cnt_0 == _1859;
    assign _6887 = _1861 ? _6886 : _6883;
    assign _6881 = ~ _4008;
    assign _6882 = _1825 & _6881;
    assign _6888 = _6882 & _6887;
    assign _6894 = _6888 & _6893;
    assign _6927 = _6894 & _6926;
    assign _6929 = _6927 ? _1569 : _6880;
    assign _6931 = _4008 ? _2751 : _6929;
    assign _6877 = _1914 ? _6875 : _1569;
    assign _6871 = _1659 & _1657;
    assign _6873 = _6871 ? _1511 : g_mode;
    assign _6875 = _1894 ? _1511 : _6873;
    assign _6878 = _1906 ? _6877 : _6875;
    assign _5300 = _1914 ? _5299 : _5271;
    assign _5301 = _1906 ? _5300 : _5271;
    assign _165 = _5301;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5271 <= _1288;
        else
            _5271 <= _165;
    end
    assign _5313 = ~ _5299;
    assign _5311 = ~ f_lane1_out;
    assign _5312 = _5299 ? f_lane1_out : _5311;
    always @* begin
        case (_1660)
        0:
            _5314 = _5299;
        1:
            _5314 = _5312;
        2:
            _5314 = _5313;
        default:
            _5314 = _5299;
        endcase
    end
    assign _5315 = _1914 ? _5314 : _3875;
    assign _5316 = _1906 ? _5315 : f_lane1_out;
    assign _5308 = ~ _1905;
    assign _5305 = _1660 == _1511;
    assign _5302 = ~ _1632;
    assign _5303 = _1628 & _5302;
    assign _5306 = _5303 & _5305;
    assign _5307 = _5306 & _1824;
    assign _5309 = _5307 & _5308;
    assign _5317 = _5309 ? _5271 : _5316;
    assign _5319 = _3974 ? _3875 : _5317;
    assign _5321 = _1885 ? _3875 : _5319;
    assign _5323 = _3960 ? _3875 : _5321;
    assign _5325 = _3704 ? _3875 : _5323;
    assign _166 = _5325;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _166;
    end
    assign _3972 = _1650 == f_lane1_out;
    assign _3973 = ~ _3972;
    assign _3968 = _1660 == _1511;
    assign _3969 = ~ _3968;
    assign _3965 = ~ _1634;
    assign _3963 = _1631[6:6];
    assign _3961 = ~ _1632;
    assign _3962 = _1628 & _3961;
    assign _3964 = _3962 & _3963;
    assign _3966 = _3964 & _3965;
    assign _3970 = _3966 & _3969;
    assign _3971 = _3970 & _1824;
    assign _3974 = _3971 & _3973;
    assign _6880 = _3974 ? _2751 : _6878;
    assign _1800 = _1794 == _1410;
    assign _1797 = _1715 == _1794;
    assign _1788 = _1676[15:2];
    assign _1789 = { _2751,
                     _1788 };
    assign _1785 = _1676[15:1];
    assign _1786 = { _1288,
                     _1785 };
    assign _1790 = _1786 + _1789;
    assign _1782 = _1676[15:1];
    assign _1783 = { _1288,
                     _1782 };
    assign _1780 = _1632 & _1662;
    assign _1791 = _1780 ? _1790 : _1783;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1794 <= _1410;
        else
            _1794 <= _1791;
    end
    assign _1795 = g_ph_0 == _1794;
    assign _1779 = ~ _1778;
    assign _1796 = _1779 & _1795;
    assign _1771 = ~ g_hoff_0;
    assign _1748 = _1745[17:0];
    assign _1744 = 19'b0000000000000000000;
    assign _1742 = _1679 + _1681;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1745 <= _1744;
        else
            _1745 <= _1742;
    end
    assign _1746 = _1745[18:18];
    assign _1747 = ~ _1746;
    assign _1749 = { _1747,
                     _1748 };
    assign _1740 = _1732[17:0];
    assign _1738 = _1732[18:18];
    assign _1739 = ~ _1738;
    assign _1741 = { _1739,
                     _1740 };
    assign _1750 = _1741 < _1749;
    assign _1735 = _1732[17:0];
    assign _1730 = ~ _1710;
    assign _1729 = ~ _1728;
    assign _1731 = _1729 & _1730;
    assign _1725 = { gnd,
                     g_ph_0 };
    assign _1718 = g_ph_0 == _1410;
    assign _1719 = { _1718,
                     _1718 };
    assign _1720 = { _1719,
                     _1719 };
    assign _1721 = { _1720,
                     _1720 };
    assign _1722 = { _1721,
                     _1721 };
    assign _1723 = { _1722,
                     _1718 };
    assign _1716 = { gnd,
                     _1715 };
    assign _1724 = _1716 | _1723;
    assign _1709 = ~ _1708;
    assign _6819 = ~ g_hoff_0;
    assign _6816 = _1659 & _1657;
    assign _6817 = _6816 & _1662;
    assign _6818 = _6817 ? _1708 : g_hoff_0;
    assign _1774 = _1758 < g_ph_0;
    assign _1775 = ~ _1774;
    assign _1715 = g_ph_0 - _7212;
    assign _6802 = g_ph_0 + _7212;
    assign _6803 = _1778 ? _6802 : g_ph_0;
    assign _6804 = _1772 ? _1715 : _6803;
    assign _6806 = _1665 ? _1410 : _6804;
    assign _6808 = _6806 + _7212;
    assign _5372 = _5368 == _1365;
    assign _5364 = { gnd,
                     _1676 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5367 <= _1365;
        else
            _5367 <= _5364;
    end
    assign _5359 = 17'b00000000000000001;
    assign _5358 = { gnd,
                     _1676 };
    assign _5360 = _5358 - _5359;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5363 <= _1365;
        else
            _5363 <= _5360;
    end
    assign _5336 = _303[1:1];
    assign _5337 = ~ _5336;
    assign _5332 = _1567[4:0];
    assign _5334 = _5332 == _2918;
    assign _5329 = _1567[5:5];
    assign _5331 = _5329 == _3875;
    assign _5335 = _5331 & _5334;
    assign _5338 = _5335 & _5337;
    assign _5339 = _5338 ? _1497 : _5328;
    assign _5340 = _4118 ? _5339 : _5328;
    assign _167 = _5340;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5328 <= _1519;
        else
            _5328 <= _167;
    end
    assign _5376 = { gnd,
                     _5328 };
    assign _5378 = _5377[7:0];
    assign _5379 = _5374 ? _5378 : _5349;
    assign _5380 = _5346 ? _5379 : _5349;
    assign _5382 = _3960 ? _1519 : _5380;
    assign _168 = _5382;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5349 <= _1519;
        else
            _5349 <= _168;
    end
    assign _5375 = { gnd,
                     _5349 };
    assign _5377 = _5375 + _5376;
    assign _5383 = _5377[8:8];
    assign _5384 = _5374 ? _5383 : g_extra;
    assign _5385 = _5346 ? _5384 : g_extra;
    assign _5387 = _3960 ? _1288 : _5385;
    assign _169 = _5387;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_extra <= _1288;
        else
            g_extra <= _169;
    end
    assign _5368 = g_extra ? _5367 : _5363;
    assign _5354 = { gnd,
                     g_ph_0 };
    assign _5369 = _5354 == _5368;
    assign _5352 = ~ _1778;
    assign _5351 = ~ _1772;
    assign _5353 = _5351 & _5352;
    assign _5370 = _5353 & _5369;
    assign _5373 = _1665 ? _5372 : _5370;
    assign _5350 = ~ _1634;
    assign _5374 = _5350 & _5373;
    assign _6810 = _5374 ? _1410 : _6808;
    assign _5345 = ~ _1634;
    assign _6787 = ~ _1988;
    assign _6780 = _2481 ? _3875 : _2476;
    assign _3864 = ~ _3863;
    assign _3857 = g_bitpos_0 == _1296;
    assign _1836 = _1828[4:2];
    assign _6757 = g_run_0 + _3600;
    assign _6758 = _3999 ? _6757 : _1296;
    assign _6753 = g_run_0 + _3600;
    assign _6749 = _3999 == g_last_0;
    assign _6747 = g_run_0 == _1296;
    assign _6748 = ~ _6747;
    assign _6750 = _6748 & _6749;
    assign _6754 = _6750 ? _6753 : _3600;
    assign _6745 = _1829 == _1511;
    assign _6759 = _6745 ? _6758 : _6754;
    assign _6760 = _4008 ? _6743 : _6759;
    assign _6739 = g_run_0 + _3600;
    assign _6740 = _5299 ? _6739 : _1296;
    assign _6735 = g_run_0 + _3600;
    assign _6731 = _5299 == g_last_0;
    assign _6729 = g_run_0 == _1296;
    assign _6730 = ~ _6729;
    assign _6732 = _6730 & _6731;
    assign _6736 = _6732 ? _6735 : _3600;
    assign _6727 = _1829 == _1511;
    assign _6741 = _6727 ? _6740 : _6736;
    assign _5407 = _5406 ? _5404 : g_lim;
    assign _5408 = g_len_cap ? _5407 : g_lim;
    assign _170 = _5408;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_lim <= _1519;
        else
            g_lim <= _170;
    end
    assign _1858 = { _1519,
                     g_lim };
    assign _5416 = _303[1:1];
    assign _5417 = ~ _5416;
    assign _5412 = _1567[4:0];
    assign _5414 = _5412 == _3026;
    assign _5409 = _1567[5:5];
    assign _5411 = _5409 == _3875;
    assign _5415 = _5411 & _5414;
    assign _5418 = _5415 & _5417;
    assign _5419 = _5418 ? _1497 : _1852;
    assign _5420 = _4118 ? _5419 : _1852;
    assign _171 = _5420;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1852 <= _1519;
        else
            _1852 <= _171;
    end
    assign _5428 = _303[1:1];
    assign _5429 = ~ _5428;
    assign _5424 = _1567[4:0];
    assign _5426 = _5424 == _3032;
    assign _5421 = _1567[5:5];
    assign _5423 = _5421 == _3875;
    assign _5427 = _5423 & _5426;
    assign _5430 = _5427 & _5429;
    assign _5431 = _5430 ? _1497 : _1849;
    assign _5432 = _4118 ? _5431 : _1849;
    assign _172 = _5432;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1849 <= _1519;
        else
            _1849 <= _172;
    end
    assign _1853 = { _1849,
                     _1852 };
    assign _4814 = g_sr[14:0];
    assign _4815 = { _4814,
                     _3999 };
    assign _5433 = _1839 ? _4815 : g_sr;
    assign _5434 = _4008 ? g_sr : _5433;
    assign _5435 = _1825 ? _5434 : g_sr;
    assign _5437 = _3960 ? _1410 : _5435;
    assign _173 = _5437;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_sr <= _1410;
        else
            g_sr <= _173;
    end
    assign _5399 = g_sr[3:0];
    assign _5445 = _303[1:1];
    assign _5446 = ~ _5445;
    assign _5441 = _1567[4:0];
    assign _5443 = _5441 == _3044;
    assign _5438 = _1567[5:5];
    assign _5440 = _5438 == _3875;
    assign _5444 = _5440 & _5443;
    assign _5447 = _5444 & _5446;
    assign _5448 = _5447 ? _1497 : _5397;
    assign _5449 = _4118 ? _5448 : _5397;
    assign _174 = _5449;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5397 <= _1519;
        else
            _5397 <= _174;
    end
    assign _5398 = _5397[3:0];
    assign _5400 = _5398 < _5399;
    assign _5401 = _5400 ? _5398 : _5399;
    assign _5403 = { _1288,
                     _5401,
                     _1296 };
    assign _5393 = { _2751,
                     _1870 };
    assign _5404 = _5393 + _5403;
    assign _5405 = { _1519,
                     _5404 };
    assign _5406 = _5405 < _1853;
    assign _5475 = _5406 ? _3875 : g_len_known;
    assign _5457 = g_cnt_0[5:0];
    assign _5462 = _5457 == _5461;
    assign _5453 = g_cnt_0[15:6];
    assign _5455 = _5453 == _1300;
    assign _5451 = ~ _4809;
    assign _5450 = _1869[7:7];
    assign _5452 = _5450 & _5451;
    assign _5456 = _5452 & _5455;
    assign _5463 = _5456 & _5462;
    assign _5465 = _5463 ? _3875 : g_len_cap;
    assign _5466 = _1861 ? _5465 : g_len_cap;
    assign _5467 = _1839 ? _5466 : g_len_cap;
    assign _5468 = _4008 ? g_len_cap : _5467;
    assign _5469 = _1825 ? _5468 : g_len_cap;
    assign _5471 = g_len_cap ? _1288 : _5469;
    assign _5473 = _3960 ? _1288 : _5471;
    assign _175 = _5473;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_len_cap <= _1288;
        else
            g_len_cap <= _175;
    end
    assign _5476 = g_len_cap ? _5475 : g_len_known;
    assign _5478 = _3960 ? _1288 : _5476;
    assign _176 = _5478;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_len_known <= _1288;
        else
            g_len_known <= _176;
    end
    assign _1859 = g_len_known ? _1858 : _1853;
    assign _6719 = g_cnt_0 + _7212;
    assign _6720 = _1861 ? _6719 : _6717;
    assign _6721 = _1839 ? _6720 : _6717;
    assign _6694 = _4008 ? _6693 : _3999;
    assign _5296 = _5288[7:7];
    assign _5295 = _5288[6:6];
    assign _5294 = _5288[5:5];
    assign _5293 = _5288[4:4];
    assign _5292 = _5288[3:3];
    assign _5291 = _5288[2:2];
    assign _5290 = _5288[1:1];
    assign _5286 = _5278[7:7];
    assign _5285 = _5278[6:6];
    assign _5284 = _5278[5:5];
    assign _5283 = _5278[4:4];
    assign _5282 = _5278[3:3];
    assign _5281 = _5278[2:2];
    assign _5280 = _5278[1:1];
    assign _5482 = _2481 ? _2876 : _5481;
    assign _177 = _5482;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5481 <= _1519;
        else
            _5481 <= _177;
    end
    assign _178 = _5481;
    assign _4592 = _4404 == _3092;
    assign _4593 = _4401 & _4592;
    assign _4590 = 9'b000000000;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4594 <= _4590;
        else
            if (_4593)
                _4594 <= _4394;
    end
    assign _4586 = _4404 == _3086;
    assign _4587 = _4401 & _4586;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4588 <= _4590;
        else
            if (_4587)
                _4588 <= _4394;
    end
    assign _4580 = _4404 == _3080;
    assign _4581 = _4401 & _4580;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4582 <= _4590;
        else
            if (_4581)
                _4582 <= _4394;
    end
    assign _4574 = _4404 == _3074;
    assign _4575 = _4401 & _4574;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4576 <= _4590;
        else
            if (_4575)
                _4576 <= _4394;
    end
    assign _4568 = _4404 == _3068;
    assign _4569 = _4401 & _4568;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4570 <= _4590;
        else
            if (_4569)
                _4570 <= _4394;
    end
    assign _4562 = _4404 == _3062;
    assign _4563 = _4401 & _4562;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4564 <= _4590;
        else
            if (_4563)
                _4564 <= _4394;
    end
    assign _4556 = _4404 == _3056;
    assign _4557 = _4401 & _4556;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4558 <= _4590;
        else
            if (_4557)
                _4558 <= _4394;
    end
    assign _4550 = _4404 == _3050;
    assign _4551 = _4401 & _4550;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4552 <= _4590;
        else
            if (_4551)
                _4552 <= _4394;
    end
    assign _4544 = _4404 == _3044;
    assign _4545 = _4401 & _4544;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4546 <= _4590;
        else
            if (_4545)
                _4546 <= _4394;
    end
    assign _4538 = _4404 == _3038;
    assign _4539 = _4401 & _4538;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4540 <= _4590;
        else
            if (_4539)
                _4540 <= _4394;
    end
    assign _4532 = _4404 == _3032;
    assign _4533 = _4401 & _4532;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4534 <= _4590;
        else
            if (_4533)
                _4534 <= _4394;
    end
    assign _4526 = _4404 == _3026;
    assign _4527 = _4401 & _4526;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4528 <= _4590;
        else
            if (_4527)
                _4528 <= _4394;
    end
    assign _4520 = _4404 == _3020;
    assign _4521 = _4401 & _4520;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4522 <= _4590;
        else
            if (_4521)
                _4522 <= _4394;
    end
    assign _4514 = _4404 == _3014;
    assign _4515 = _4401 & _4514;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4516 <= _4590;
        else
            if (_4515)
                _4516 <= _4394;
    end
    assign _4508 = _4404 == _3008;
    assign _4509 = _4401 & _4508;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4510 <= _4590;
        else
            if (_4509)
                _4510 <= _4394;
    end
    assign _4502 = _4404 == _3002;
    assign _4503 = _4401 & _4502;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4504 <= _4590;
        else
            if (_4503)
                _4504 <= _4394;
    end
    assign _4496 = _4404 == _2996;
    assign _4497 = _4401 & _4496;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4498 <= _4590;
        else
            if (_4497)
                _4498 <= _4394;
    end
    assign _4490 = _4404 == _2990;
    assign _4491 = _4401 & _4490;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4492 <= _4590;
        else
            if (_4491)
                _4492 <= _4394;
    end
    assign _4484 = _4404 == _2984;
    assign _4485 = _4401 & _4484;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4486 <= _4590;
        else
            if (_4485)
                _4486 <= _4394;
    end
    assign _4478 = _4404 == _2978;
    assign _4479 = _4401 & _4478;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4480 <= _4590;
        else
            if (_4479)
                _4480 <= _4394;
    end
    assign _4472 = _4404 == _2972;
    assign _4473 = _4401 & _4472;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4474 <= _4590;
        else
            if (_4473)
                _4474 <= _4394;
    end
    assign _4466 = _4404 == _2966;
    assign _4467 = _4401 & _4466;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4468 <= _4590;
        else
            if (_4467)
                _4468 <= _4394;
    end
    assign _4460 = _4404 == _2960;
    assign _4461 = _4401 & _4460;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4462 <= _4590;
        else
            if (_4461)
                _4462 <= _4394;
    end
    assign _4454 = _4404 == _2954;
    assign _4455 = _4401 & _4454;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4456 <= _4590;
        else
            if (_4455)
                _4456 <= _4394;
    end
    assign _4448 = _4404 == _2948;
    assign _4449 = _4401 & _4448;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4450 <= _4590;
        else
            if (_4449)
                _4450 <= _4394;
    end
    assign _4442 = _4404 == _2942;
    assign _4443 = _4401 & _4442;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4444 <= _4590;
        else
            if (_4443)
                _4444 <= _4394;
    end
    assign _4436 = _4404 == _2936;
    assign _4437 = _4401 & _4436;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4438 <= _4590;
        else
            if (_4437)
                _4438 <= _4394;
    end
    assign _4430 = _4404 == _2930;
    assign _4431 = _4401 & _4430;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4432 <= _4590;
        else
            if (_4431)
                _4432 <= _4394;
    end
    assign _4424 = _4404 == _2924;
    assign _4425 = _4401 & _4424;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4426 <= _4590;
        else
            if (_4425)
                _4426 <= _4394;
    end
    assign _4418 = _4404 == _2918;
    assign _4419 = _4401 & _4418;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4420 <= _4590;
        else
            if (_4419)
                _4420 <= _4394;
    end
    assign _4412 = _4404 == _2912;
    assign _4413 = _4401 & _4412;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4414 <= _4590;
        else
            if (_4413)
                _4414 <= _4394;
    end
    assign _5484 = _4404 + _2912;
    assign _5485 = _4401 ? _5484 : _4404;
    assign _179 = _5485;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4404 <= _2906;
        else
            _4404 <= _179;
    end
    assign _4406 = _4404 == _2906;
    assign _4407 = _4401 & _4406;
    assign _5493 = _5492 ? g_byte_0 : _5490;
    assign _5491 = _5487 ? g_byte_0 : _5490;
    assign _5494 = _3697 ? _5493 : _5491;
    assign _180 = _5494;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5490 <= _1519;
        else
            _5490 <= _180;
    end
    assign _5617 = _3690 ? _5490 : g_byte_0;
    assign _5502 = _5501 ? f_eng_d : _5499;
    assign _5500 = _5496 ? f_eng_d : _5499;
    assign _5503 = _3759 ? _5502 : _5500;
    assign _5504 = _187 ? _5499 : _5503;
    assign _181 = _5504;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5499 <= _1519;
        else
            _5499 <= _181;
    end
    assign _4374 = f_rx_sr[0:0];
    assign _4376 = { _4374,
                     _1506 };
    assign _4372 = f_rx_sr[7:7];
    assign _4373 = { _1506,
                     _4372 };
    assign _4377 = f_rx_msb ? _4376 : _4373;
    assign _4367 = f_rx_sr[1:0];
    assign _4369 = { _4367,
                     _2823 };
    assign _4365 = f_rx_sr[7:6];
    assign _4366 = { _2823,
                     _4365 };
    assign _4370 = f_rx_msb ? _4369 : _4366;
    assign _4360 = f_rx_sr[2:0];
    assign _4362 = { _4360,
                     _2906 };
    assign _4358 = f_rx_sr[7:5];
    assign _4359 = { _2906,
                     _4358 };
    assign _4363 = f_rx_msb ? _4362 : _4359;
    assign _4353 = f_rx_sr[3:0];
    assign _4355 = { _4353,
                     _2429 };
    assign _4351 = f_rx_sr[7:4];
    assign _4352 = { _2429,
                     _4351 };
    assign _4356 = f_rx_msb ? _4355 : _4352;
    assign _4346 = f_rx_sr[4:0];
    assign _4348 = { _4346,
                     _1296 };
    assign _4344 = f_rx_sr[7:3];
    assign _4345 = { _1296,
                     _4344 };
    assign _4349 = f_rx_msb ? _4348 : _4345;
    assign _4339 = f_rx_sr[5:0];
    assign _4341 = { _4339,
                     _2751 };
    assign _4337 = f_rx_sr[7:2];
    assign _4338 = { _2751,
                     _4337 };
    assign _4342 = f_rx_msb ? _4341 : _4338;
    assign _4332 = f_rx_sr[6:0];
    assign _4334 = { _4332,
                     _1288 };
    assign _4330 = f_rx_sr[7:1];
    assign _4331 = { _1288,
                     _4330 };
    assign _4335 = f_rx_msb ? _4334 : _4331;
    assign _5508 = f_a_rx_op == _1511;
    assign _5510 = _5508 ? _3875 : f_rx_msb;
    assign _5506 = f_a_rx_op == _1510;
    assign _5512 = _5506 ? _1288 : _5510;
    assign _5513 = f_act_en ? _5512 : f_rx_msb;
    assign _182 = _5513;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_rx_msb <= _1288;
        else
            f_rx_msb <= _182;
    end
    assign _4328 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4323 = f_rx_n[2:0];
    assign _4324 = _1296 - _4323;
    always @* begin
        case (_4324)
        0:
            _4378 = _4328;
        1:
            _4378 = _4335;
        2:
            _4378 = _4342;
        3:
            _4378 = _4349;
        4:
            _4378 = _4356;
        5:
            _4378 = _4363;
        6:
            _4378 = _4370;
        default:
            _4378 = _4377;
        endcase
    end
    assign _5560 = _5542[3:0];
    assign _5559 = f_rx_sr[3:0];
    assign _5561 = { _5559,
                     _5560 };
    assign _5557 = _5542[1:0];
    assign _5556 = f_rx_sr[5:0];
    assign _5558 = { _5556,
                     _5557 };
    assign _5554 = _5542[0:0];
    assign _5553 = f_rx_sr[6:0];
    assign _5555 = { _5553,
                     _5554 };
    always @* begin
        case (_5521)
        0:
            _5562 = _5555;
        1:
            _5562 = _5558;
        2:
            _5562 = _5561;
        default:
            _5562 = _5542;
        endcase
    end
    assign _5550 = f_rx_sr[7:4];
    assign _5549 = _5542[3:0];
    assign _5551 = { _5549,
                     _5550 };
    assign _5547 = f_rx_sr[7:2];
    assign _5546 = _5542[1:0];
    assign _5548 = { _5546,
                     _5547 };
    assign _5544 = f_rx_sr[7:1];
    always @* begin
        case (_5521)
        0:
            _5541 = _2610;
        1:
            _5541 = _2611;
        2:
            _5541 = _2612;
        default:
            _5541 = _1517;
        endcase
    end
    assign _5534 = _5532[7:4];
    assign _5535 = { _2429,
                     _5534 };
    assign _5530 = _5528[7:2];
    assign _5531 = { _2751,
                     _5530 };
    assign _5526 = _398[7:1];
    assign _5527 = { _1288,
                     _5526 };
    assign _5524 = f_w_rx_pin[0:0];
    assign _5528 = _5524 ? _5527 : _398;
    assign _5523 = f_w_rx_pin[1:1];
    assign _5532 = _5523 ? _5531 : _5528;
    assign _5522 = f_w_rx_pin[2:2];
    assign _5536 = _5522 ? _5535 : _5532;
    assign _5542 = _5536 & _5541;
    assign _5543 = _5542[0:0];
    assign _5545 = { _5543,
                     _5544 };
    always @* begin
        case (_5521)
        0:
            _5552 = _5545;
        1:
            _5552 = _5548;
        2:
            _5552 = _5551;
        default:
            _5552 = _5542;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5563 = f_rx_sr;
        1:
            _5563 = _5552;
        2:
            _5563 = _5562;
        default:
            _5563 = f_rx_sr;
        endcase
    end
    assign _5564 = f_act_en ? _5563 : f_rx_sr;
    assign _183 = _5564;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_rx_sr <= _1519;
        else
            f_rx_sr <= _183;
    end
    assign _4379 = f_partial ? _4378 : f_rx_sr;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_eng_d <= _1519;
        else
            f_eng_d <= _4379;
    end
    assign _5501 = f_eng_wait & f_eng_push;
    assign _5607 = _5501 ? f_eng_wait : _1288;
    assign _5495 = ~ f_eng_wait;
    assign _5496 = _5495 & f_eng_push;
    assign _5605 = _5496 ? _3875 : f_eng_wait;
    assign _5594 = _5592[3:0];
    assign _5520 = _5516[4:3];
    assign _5577 = _1497[4:0];
    assign _5573 = _1567[3:0];
    assign _5575 = _5573 == _2369;
    assign _5570 = _1567[4:4];
    assign _5571 = ~ _5570;
    assign _5568 = _1567[5:5];
    assign _5566 = _1481 == _1296;
    assign _5567 = _1480 & _5566;
    assign _5569 = _5567 & _5568;
    assign _5572 = _5569 & _5571;
    assign _5576 = _5572 & _5575;
    assign _5578 = _5576 ? _5577 : _5516;
    assign _184 = _5578;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5516 <= _2906;
        else
            _5516 <= _184;
    end
    assign _5517 = _5516[2:0];
    assign _5518 = f_w_rx_pin == _5517;
    assign _5521 = _5518 ? _5520 : _2751;
    always @* begin
        case (_5521)
        0:
            _5591 = _2912;
        1:
            _5591 = _2918;
        2:
            _5591 = _2930;
        default:
            _5591 = _2954;
        endcase
    end
    assign _5586 = { gnd,
                     f_rx_n };
    assign _5592 = _5586 + _5591;
    assign _5593 = _2954 < _5592;
    assign _5596 = _5593 ? _2389 : _5594;
    assign _5582 = f_a_rx_op == _1569;
    assign _5584 = _5582 ? _2429 : f_rx_n;
    assign _5580 = f_a_rx_op == _1511;
    assign _5597 = _5580 ? _5596 : _5584;
    assign _5579 = f_a_rx_op == _1510;
    assign _5598 = _5579 ? _5596 : _5597;
    assign _5599 = f_act_en ? _5598 : f_rx_n;
    assign _185 = _5599;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_rx_n <= _2429;
        else
            f_rx_n <= _185;
    end
    assign _3746 = f_rx_n == _2429;
    assign _3747 = ~ _3746;
    assign _2606 = _891[102:100];
    assign _2605 = _885[102:100];
    assign _2604 = _879[102:100];
    assign _2603 = _391[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2603;
        1:
            f_w_rx_pin = _2604;
        2:
            f_w_rx_pin = _2605;
        default:
            f_w_rx_pin = _2606;
        endcase
    end
    assign _3739 = f_w_rx_pin[0:0];
    assign _3738 = ~ f_entry_now;
    assign f_partial = _3738 & _3739;
    assign _3741 = ~ f_partial;
    assign _3748 = _3741 | _3747;
    assign _2598 = _891[97:96];
    assign _2597 = _885[97:96];
    assign _2596 = _879[97:96];
    assign _2595 = _391[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2595;
        1:
            f_w_rx_op = _2596;
        2:
            f_w_rx_op = _2597;
        default:
            f_w_rx_op = _2598;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2751 : f_w_rx_op;
    assign _3736 = f_a_rx_op == _1569;
    assign _3737 = f_act_en & _3736;
    assign _3749 = _3737 & _3748;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_eng_push <= _1288;
        else
            f_eng_push <= _3749;
    end
    assign _3758 = f_eng_wait | f_eng_push;
    assign _3755 = _3690 | _3693;
    assign _3756 = ~ _3755;
    assign _3754 = ~ _3654;
    assign _3757 = _3754 & _3756;
    assign _3759 = _3757 & _3758;
    assign _5608 = _3759 ? _5607 : _5605;
    assign _5116 = _1430[6:6];
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5602 <= _1288;
        else
            _5602 <= f_viol_now;
    end
    assign _186 = _5602;
    assign _5603 = _186 & _5116;
    assign _187 = _5603;
    assign _5610 = _187 ? _1288 : _5608;
    assign _188 = _5610;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_eng_wait <= _1288;
        else
            f_eng_wait <= _188;
    end
    assign _5616 = f_eng_wait ? _5499 : f_eng_d;
    assign _5492 = _3690 & _3693;
    assign _5614 = _5492 ? _3690 : _1288;
    assign _3691 = _1890 & _1632;
    assign _3692 = ~ _3691;
    assign _3693 = _1932 & _3692;
    assign _5486 = ~ _3690;
    assign _5487 = _5486 & _3693;
    assign _5612 = _5487 ? _3875 : _3690;
    assign _5615 = _3697 ? _5614 : _5612;
    assign _189 = _5615;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3690 <= _1288;
        else
            _3690 <= _189;
    end
    assign _3696 = _3690 | _3693;
    assign _3695 = ~ _3654;
    assign _3697 = _3695 & _3696;
    assign _5618 = _3697 ? _5617 : _5616;
    assign _5619 = _3654 ? g_byte : _5618;
    assign _190 = _5619;
    assign _191 = _190;
    assign _4393 = { gnd,
                     _191 };
    assign _5620 = _5208 ? _1497 : _4391;
    assign _192 = _5620;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4391 <= _1519;
        else
            _4391 <= _192;
    end
    assign _5621 = _1567[15:15];
    assign _5207 = _1481 == _3618;
    assign _5208 = _1480 & _5207;
    assign _5622 = _5208 ? _5621 : _4388;
    assign _193 = _5622;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4388 <= _1288;
        else
            _4388 <= _193;
    end
    assign _4392 = { _4388,
                     _4391 };
    assign _4394 = _308 ? _4393 : _4392;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4408 <= _4590;
        else
            if (_4407)
                _4408 <= _4394;
    end
    assign _6437 = _4385 + _2912;
    assign _6434 = ~ f_tx_empty;
    assign _3866 = ~ _1632;
    assign _3867 = _1890 & _3866;
    assign _3868 = ~ _3867;
    assign _3869 = _3865 & _3868;
    assign _3850 = ~ _2002;
    assign _3851 = _2257 & _3850;
    assign _3852 = ~ _3851;
    assign _3848 = ~ _3847;
    assign _3841 = g_bitpos == _1296;
    assign _2203 = _2195[4:2];
    assign _6042 = g_run + _3600;
    assign _6043 = _3942 ? _6042 : _1296;
    assign _6038 = g_run + _3600;
    assign _6034 = _3942 == g_last;
    assign _6032 = g_run == _1296;
    assign _6033 = ~ _6032;
    assign _6035 = _6033 & _6034;
    assign _6039 = _6035 ? _6038 : _3600;
    assign _6030 = _2196 == _1511;
    assign _6044 = _6030 ? _6043 : _6039;
    assign _6045 = _3951 ? _6028 : _6044;
    assign _6024 = g_run + _3600;
    assign _6025 = _5242 ? _6024 : _1296;
    assign _6020 = g_run + _3600;
    assign _6016 = _5242 == g_last;
    assign _6014 = g_run == _1296;
    assign _6015 = ~ _6014;
    assign _6017 = _6015 & _6016;
    assign _6021 = _6017 ? _6020 : _3600;
    assign _6012 = _2196 == _1511;
    assign _6026 = _6012 ? _6025 : _6021;
    assign _5642 = _5641 ? _5639 : g_lim_0;
    assign _5643 = g_len_cap_0 ? _5642 : g_lim_0;
    assign _194 = _5643;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_lim_0 <= _1519;
        else
            g_lim_0 <= _194;
    end
    assign _2225 = { _1519,
                     g_lim_0 };
    assign _5651 = _303[0:0];
    assign _5652 = ~ _5651;
    assign _5647 = _1567[4:0];
    assign _5649 = _5647 == _3026;
    assign _5644 = _1567[5:5];
    assign _5646 = _5644 == _1288;
    assign _5650 = _5646 & _5649;
    assign _5653 = _5650 & _5652;
    assign _5654 = _5653 ? _1497 : _2219;
    assign _5655 = _4118 ? _5654 : _2219;
    assign _195 = _5655;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2219 <= _1519;
        else
            _2219 <= _195;
    end
    assign _5663 = _303[0:0];
    assign _5664 = ~ _5663;
    assign _5659 = _1567[4:0];
    assign _5661 = _5659 == _3032;
    assign _5656 = _1567[5:5];
    assign _5658 = _5656 == _1288;
    assign _5662 = _5658 & _5661;
    assign _5665 = _5662 & _5664;
    assign _5666 = _5665 ? _1497 : _2216;
    assign _5667 = _4118 ? _5666 : _2216;
    assign _196 = _5667;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2216 <= _1519;
        else
            _2216 <= _196;
    end
    assign _2220 = { _2216,
                     _2219 };
    assign _4960 = g_sr_0[14:0];
    assign _4961 = { _4960,
                     _3942 };
    assign _5668 = _2206 ? _4961 : g_sr_0;
    assign _5669 = _3951 ? g_sr_0 : _5668;
    assign _5670 = _2192 ? _5669 : g_sr_0;
    assign _5672 = _3903 ? _1410 : _5670;
    assign _197 = _5672;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_sr_0 <= _1410;
        else
            g_sr_0 <= _197;
    end
    assign _5634 = g_sr_0[3:0];
    assign _5680 = _303[0:0];
    assign _5681 = ~ _5680;
    assign _5676 = _1567[4:0];
    assign _5678 = _5676 == _3044;
    assign _5673 = _1567[5:5];
    assign _5675 = _5673 == _1288;
    assign _5679 = _5675 & _5678;
    assign _5682 = _5679 & _5681;
    assign _5683 = _5682 ? _1497 : _5632;
    assign _5684 = _4118 ? _5683 : _5632;
    assign _198 = _5684;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5632 <= _1519;
        else
            _5632 <= _198;
    end
    assign _5633 = _5632[3:0];
    assign _5635 = _5633 < _5634;
    assign _5636 = _5635 ? _5633 : _5634;
    assign _5638 = { _1288,
                     _5636,
                     _1296 };
    assign _2237 = _2236[5:0];
    assign _5628 = { _2751,
                     _2237 };
    assign _5639 = _5628 + _5638;
    assign _5640 = { _1519,
                     _5639 };
    assign _5641 = _5640 < _2220;
    assign _5710 = _5641 ? _3875 : g_len_known_0;
    assign _5692 = g_cnt[5:0];
    assign _5697 = _5692 == _5696;
    assign _5688 = g_cnt[15:6];
    assign _5690 = _5688 == _1300;
    assign _5686 = ~ _4955;
    assign _5685 = _2236[7:7];
    assign _5687 = _5685 & _5686;
    assign _5691 = _5687 & _5690;
    assign _5698 = _5691 & _5697;
    assign _5700 = _5698 ? _3875 : g_len_cap_0;
    assign _5701 = _2228 ? _5700 : g_len_cap_0;
    assign _5702 = _2206 ? _5701 : g_len_cap_0;
    assign _5703 = _3951 ? g_len_cap_0 : _5702;
    assign _5704 = _2192 ? _5703 : g_len_cap_0;
    assign _5706 = g_len_cap_0 ? _1288 : _5704;
    assign _5708 = _3903 ? _1288 : _5706;
    assign _199 = _5708;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_len_cap_0 <= _1288;
        else
            g_len_cap_0 <= _199;
    end
    assign _5711 = g_len_cap_0 ? _5710 : g_len_known_0;
    assign _5713 = _3903 ? _1288 : _5711;
    assign _200 = _5713;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_len_known_0 <= _1288;
        else
            g_len_known_0 <= _200;
    end
    assign _2226 = g_len_known_0 ? _2225 : _2220;
    assign _6004 = g_cnt + _7212;
    assign _6005 = _2228 ? _6004 : _6002;
    assign _6006 = _2206 ? _6005 : _6002;
    assign _5979 = _3951 ? _5978 : _3942;
    assign _5239 = _5231[7:7];
    assign _5238 = _5231[6:6];
    assign _5237 = _5231[5:5];
    assign _5236 = _5231[4:4];
    assign _5235 = _5231[3:3];
    assign _5234 = _5231[2:2];
    assign _5233 = _5231[1:1];
    assign _5229 = _5221[7:7];
    assign _5228 = _5221[6:6];
    assign _5227 = _5221[5:5];
    assign _5226 = _5221[4:4];
    assign _5225 = _5221[3:3];
    assign _5224 = _5221[2:2];
    assign _5223 = _5221[1:1];
    assign _2875 = _341[127:120];
    assign _2874 = _341[119:112];
    assign _2873 = _341[111:104];
    assign _2872 = _341[103:96];
    assign _2871 = _341[95:88];
    assign _2870 = _341[87:80];
    assign _2869 = _341[79:72];
    assign _2868 = _341[71:64];
    assign _2867 = _341[63:56];
    assign _2866 = _341[55:48];
    assign _2865 = _341[47:40];
    assign _2864 = _341[39:32];
    assign _2863 = _341[31:24];
    assign _2862 = _341[23:16];
    assign _2861 = _341[15:8];
    assign _2860 = _341[7:0];
    always @* begin
        case (_1957)
        0:
            _2351 = f_pkt_wa0;
        1:
            _2351 = f_pkt_wa1;
        2:
            _2351 = _2350;
        default:
            _2351 = _2350;
        endcase
    end
    assign _2514 = f_pkt_addr0[11:0];
    assign _5714 = f_pkt_addr0[11:0];
    assign _5715 = f_pkt_acc0 ? _5714 : f_pkt_wa0;
    assign _201 = _5715;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_pkt_wa0 <= _1526;
        else
            f_pkt_wa0 <= _201;
    end
    assign _2515 = f_pkt_tx_req0 ? _2514 : f_pkt_wa0;
    assign _2511 = f_pkt_addr1[11:0];
    assign _5716 = f_pkt_addr1[11:0];
    assign _5717 = f_pkt_acc1 ? _5716 : f_pkt_wa1;
    assign _202 = _5717;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_pkt_wa1 <= _1526;
        else
            f_pkt_wa1 <= _202;
    end
    assign _2512 = f_pkt_tx_req1 ? _2511 : f_pkt_wa1;
    assign _5718 = _1619 ? _1605 : _2350;
    assign _203 = _5718;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2350 <= _1526;
        else
            _2350 <= _203;
    end
    assign _2513 = f_pkt_g1 ? _2512 : _2350;
    assign _2516 = f_pkt_g0 ? _2515 : _2513;
    assign _2517 = f_rmw_go ? _2351 : _2516;
    assign _5719 = _2517[3:0];
    assign _204 = _5719;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2859 <= _2429;
        else
            _2859 <= _204;
    end
    always @* begin
        case (_2859)
        0:
            _2876 = _2860;
        1:
            _2876 = _2861;
        2:
            _2876 = _2862;
        3:
            _2876 = _2863;
        4:
            _2876 = _2864;
        5:
            _2876 = _2865;
        6:
            _2876 = _2866;
        7:
            _2876 = _2867;
        8:
            _2876 = _2868;
        9:
            _2876 = _2869;
        10:
            _2876 = _2870;
        11:
            _2876 = _2871;
        12:
            _2876 = _2872;
        13:
            _2876 = _2873;
        14:
            _2876 = _2874;
        default:
            _2876 = _2875;
        endcase
    end
    assign _5723 = _2455 ? _2876 : _5722;
    assign _205 = _5723;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5722 <= _1519;
        else
            _5722 <= _205;
    end
    assign _206 = _5722;
    assign _5216 = ~ _2002;
    assign _5217 = _2257 & _5216;
    assign _5218 = _5217 ? _206 : _4596;
    assign _207 = _2450;
    assign _3846 = ~ _207;
    assign _3844 = ~ _2002;
    assign _3845 = _2257 & _3844;
    assign _3847 = _3845 ? _3846 : f_tx_empty;
    assign _5220 = _3847 ? _1517 : _5218;
    assign _5730 = g_byte[7:1];
    assign _5731 = { _3942,
                     _5730 };
    assign _5728 = g_byte[6:0];
    assign _5729 = { _5728,
                     _3942 };
    assign _5732 = _5215 ? _5731 : _5729;
    assign _5733 = _2241 ? _5732 : _5727;
    assign _5734 = _2228 ? _5733 : _5727;
    assign _5735 = _2206 ? _5734 : _5727;
    assign _5736 = _3951 ? _5727 : _5735;
    assign _5724 = g_data_left ? _5221 : g_byte;
    assign _5725 = _2205 ? g_byte : _5724;
    assign _5726 = _2281 ? _5725 : g_byte;
    assign _5727 = _2273 ? _5726 : g_byte;
    assign _5737 = _2192 ? _5736 : _5727;
    assign _208 = _5737;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_byte <= _1519;
        else
            g_byte <= _208;
    end
    assign _5221 = _3842 ? _5220 : g_byte;
    assign _5222 = _5221[0:0];
    assign _5230 = { _5222,
                     _5223,
                     _5224,
                     _5225,
                     _5226,
                     _5227,
                     _5228,
                     _5229 };
    assign _5215 = _2001[5:5];
    assign _5231 = _5215 ? _5221 : _5230;
    assign _5232 = _5231[0:0];
    assign _5745 = g_bitpos + _3600;
    assign _5746 = _2241 ? _5745 : _5743;
    assign _5747 = _2228 ? _5746 : _5743;
    assign _5748 = _2206 ? _5747 : _5743;
    assign _5749 = _3951 ? _5743 : _5748;
    assign _5739 = g_bitpos + _3600;
    assign _5740 = g_data_left ? _5739 : g_bitpos;
    assign _5741 = _2205 ? g_bitpos : _5740;
    assign _5742 = _2281 ? _5741 : g_bitpos;
    assign _5743 = _2273 ? _5742 : g_bitpos;
    assign _5750 = _2192 ? _5749 : _5743;
    assign _5752 = _3903 ? _1296 : _5750;
    assign _209 = _5752;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_bitpos <= _1296;
        else
            g_bitpos <= _209;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5240 = _5232;
        1:
            _5240 = _5233;
        2:
            _5240 = _5234;
        3:
            _5240 = _5235;
        4:
            _5240 = _5236;
        5:
            _5240 = _5237;
        6:
            _5240 = _5238;
        default:
            _5240 = _5239;
        endcase
    end
    assign _5049 = _2001[7:7];
    assign _5763 = _303[0:0];
    assign _5764 = ~ _5763;
    assign _5759 = _1567[4:0];
    assign _5761 = _5759 == _2978;
    assign _5756 = _1567[5:5];
    assign _5758 = _5756 == _1288;
    assign _5762 = _5758 & _5761;
    assign _5765 = _5762 & _5764;
    assign _5766 = _5765 ? _1497 : _5755;
    assign _5767 = _4118 ? _5766 : _5755;
    assign _210 = _5767;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5755 <= _1519;
        else
            _5755 <= _210;
    end
    assign _5778 = _303[0:0];
    assign _5779 = ~ _5778;
    assign _5774 = _1567[4:0];
    assign _5776 = _5774 == _2984;
    assign _5771 = _1567[5:5];
    assign _5773 = _5771 == _1288;
    assign _5777 = _5773 & _5776;
    assign _5780 = _5777 & _5779;
    assign _5781 = _5780 ? _1497 : _5770;
    assign _5782 = _4118 ? _5781 : _5770;
    assign _211 = _5782;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5770 <= _1519;
        else
            _5770 <= _211;
    end
    assign _5793 = _303[0:0];
    assign _5794 = ~ _5793;
    assign _5789 = _1567[4:0];
    assign _5791 = _5789 == _2990;
    assign _5786 = _1567[5:5];
    assign _5788 = _5786 == _1288;
    assign _5792 = _5788 & _5791;
    assign _5795 = _5792 & _5794;
    assign _5796 = _5795 ? _1497 : _5785;
    assign _5797 = _4118 ? _5796 : _5785;
    assign _212 = _5797;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5785 <= _1519;
        else
            _5785 <= _212;
    end
    assign _5808 = _303[0:0];
    assign _5809 = ~ _5808;
    assign _5804 = _1567[4:0];
    assign _5806 = _5804 == _2996;
    assign _5801 = _1567[5:5];
    assign _5803 = _5801 == _1288;
    assign _5807 = _5803 & _5806;
    assign _5810 = _5807 & _5809;
    assign _5811 = _5810 ? _1497 : _5800;
    assign _5812 = _4118 ? _5811 : _5800;
    assign _213 = _5812;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5800 <= _1519;
        else
            _5800 <= _213;
    end
    assign _5973 = { _5800,
                     _5785,
                     _5770,
                     _5755 };
    assign _5966 = g_crc[30:0];
    assign _5968 = { _5966,
                     _1288 };
    assign _5959 = g_crc[31:31];
    assign _5960 = _3942 ^ _5959;
    assign _5962 = _5960 ? _5939 : _1486;
    assign _5956 = g_crc[30:0];
    assign _5958 = { _5956,
                     _1288 };
    assign _5963 = _5958 ^ _5962;
    assign _5820 = _303[0:0];
    assign _5821 = ~ _5820;
    assign _5816 = _1567[4:0];
    assign _5818 = _5816 == _3038;
    assign _5813 = _1567[5:5];
    assign _5815 = _5813 == _1288;
    assign _5819 = _5815 & _5818;
    assign _5822 = _5819 & _5821;
    assign _5823 = _5822 ? _1497 : _5695;
    assign _5824 = _4118 ? _5823 : _5695;
    assign _214 = _5824;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5695 <= _1519;
        else
            _5695 <= _214;
    end
    assign _5696 = _5695[5:0];
    assign _5952 = g_cnt[5:0];
    assign _5953 = _5952 < _5696;
    assign _5954 = ~ _5953;
    assign _5947 = g_cnt[15:6];
    assign _5949 = _5947 == _1300;
    assign _5950 = ~ _5949;
    assign _5832 = _303[0:0];
    assign _5833 = ~ _5832;
    assign _5828 = _1567[4:0];
    assign _5830 = _5828 == _2948;
    assign _5825 = _1567[5:5];
    assign _5827 = _5825 == _1288;
    assign _5831 = _5827 & _5830;
    assign _5834 = _5831 & _5833;
    assign _5835 = _5834 ? _1497 : _2236;
    assign _5836 = _4118 ? _5835 : _2236;
    assign _215 = _5836;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2236 <= _1519;
        else
            _2236 <= _215;
    end
    assign _4955 = _2236[6:6];
    assign _5946 = ~ _4955;
    assign _5951 = _5946 | _5950;
    assign _5955 = _5951 | _5954;
    assign _5964 = _5955 ? _5963 : _5945;
    assign _5965 = _2228 ? _5964 : _5945;
    assign _5847 = _303[0:0];
    assign _5848 = ~ _5847;
    assign _5843 = _1567[4:0];
    assign _5845 = _5843 == _2942;
    assign _5840 = _1567[5:5];
    assign _5842 = _5840 == _1288;
    assign _5846 = _5842 & _5845;
    assign _5849 = _5846 & _5848;
    assign _5850 = _5849 ? _1497 : _5839;
    assign _5851 = _4118 ? _5850 : _5839;
    assign _216 = _5851;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5839 <= _1519;
        else
            _5839 <= _216;
    end
    assign _5866 = _5839[5:0];
    assign _5861 = g_left - _4928;
    assign _5862 = _5044 ? _5861 : _5859;
    assign _5863 = _2206 ? _5862 : _5859;
    assign _5864 = _3951 ? _5859 : _5863;
    assign _5855 = g_left - _4928;
    assign _5856 = g_data_left ? g_left : _5855;
    assign _5857 = _2205 ? g_left : _5856;
    assign _5858 = _2281 ? _5857 : g_left;
    assign _5859 = _2273 ? _5858 : g_left;
    assign _5865 = _2192 ? _5864 : _5859;
    assign _5867 = _5853 ? _5866 : _5865;
    assign _5869 = _3903 ? _2823 : _5867;
    assign _217 = _5869;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_left <= _2823;
        else
            g_left <= _217;
    end
    assign _2279 = g_left == _2823;
    assign _2280 = ~ _2279;
    assign _5042 = ~ g_data_left;
    assign _5041 = _2192 & _2206;
    assign _5043 = _5041 & _5042;
    assign _5044 = _5043 & _2280;
    assign _5969 = _5044 ? _5968 : _5965;
    assign _2206 = ~ _2205;
    assign _5970 = _2206 ? _5969 : _5945;
    assign _5971 = _3951 ? _5945 : _5970;
    assign _5880 = _303[0:0];
    assign _5881 = ~ _5880;
    assign _5876 = _1567[4:0];
    assign _5878 = _5876 == _2954;
    assign _5873 = _1567[5:5];
    assign _5875 = _5873 == _1288;
    assign _5879 = _5875 & _5878;
    assign _5882 = _5879 & _5881;
    assign _5883 = _5882 ? _1497 : _5872;
    assign _5884 = _4118 ? _5883 : _5872;
    assign _218 = _5884;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5872 <= _1519;
        else
            _5872 <= _218;
    end
    assign _5895 = _303[0:0];
    assign _5896 = ~ _5895;
    assign _5891 = _1567[4:0];
    assign _5893 = _5891 == _2960;
    assign _5888 = _1567[5:5];
    assign _5890 = _5888 == _1288;
    assign _5894 = _5890 & _5893;
    assign _5897 = _5894 & _5896;
    assign _5898 = _5897 ? _1497 : _5887;
    assign _5899 = _4118 ? _5898 : _5887;
    assign _219 = _5899;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5887 <= _1519;
        else
            _5887 <= _219;
    end
    assign _5910 = _303[0:0];
    assign _5911 = ~ _5910;
    assign _5906 = _1567[4:0];
    assign _5908 = _5906 == _2966;
    assign _5903 = _1567[5:5];
    assign _5905 = _5903 == _1288;
    assign _5909 = _5905 & _5908;
    assign _5912 = _5909 & _5911;
    assign _5913 = _5912 ? _1497 : _5902;
    assign _5914 = _4118 ? _5913 : _5902;
    assign _220 = _5914;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5902 <= _1519;
        else
            _5902 <= _220;
    end
    assign _5925 = _303[0:0];
    assign _5926 = ~ _5925;
    assign _5921 = _1567[4:0];
    assign _5923 = _5921 == _2972;
    assign _5918 = _1567[5:5];
    assign _5920 = _5918 == _1288;
    assign _5924 = _5920 & _5923;
    assign _5927 = _5924 & _5926;
    assign _5928 = _5927 ? _1497 : _5917;
    assign _5929 = _4118 ? _5928 : _5917;
    assign _221 = _5929;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5917 <= _1519;
        else
            _5917 <= _221;
    end
    assign _5939 = { _5917,
                     _5902,
                     _5887,
                     _5872 };
    assign _5936 = g_crc[31:31];
    assign _5937 = _5242 ^ _5936;
    assign _5940 = _5937 ? _5939 : _1486;
    assign _5933 = g_crc[30:0];
    assign _5935 = { _5933,
                     _1288 };
    assign _5941 = _5935 ^ _5940;
    assign _5930 = g_crc[30:0];
    assign _5932 = { _5930,
                     _1288 };
    assign _5942 = g_data_left ? _5941 : _5932;
    assign _5943 = _2205 ? g_crc : _5942;
    assign _5944 = _2281 ? _5943 : g_crc;
    assign _5945 = _2273 ? _5944 : g_crc;
    assign _5972 = _2192 ? _5971 : _5945;
    assign _5974 = _3903 ? _5973 : _5972;
    assign _5976 = _3662 ? _1486 : _5974;
    assign _222 = _5976;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_crc <= _1486;
        else
            g_crc <= _222;
    end
    assign _5048 = g_crc[31:31];
    assign _5050 = _5048 ^ _5049;
    assign _5241 = g_data_left ? _5240 : _5050;
    assign _5242 = _2205 ? _3948 : _5241;
    assign _5977 = _2281 ? _5242 : g_last;
    assign _5978 = _2273 ? _5977 : g_last;
    assign _5980 = _2192 ? _5979 : _5978;
    assign _5982 = _3903 ? _3875 : _5980;
    assign _223 = _5982;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_last <= vdd;
        else
            g_last <= _223;
    end
    assign _3947 = ~ g_last;
    assign _3944 = _2196 == _1510;
    assign _3948 = _3944 ? _3947 : gnd;
    assign _5984 = _2030 == _1510;
    assign _5985 = _5984 ? _2020 : g_prev;
    assign _5986 = _2192 ? _5985 : g_prev;
    assign _5988 = _3903 ? _3875 : _5986;
    assign _224 = _5988;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_prev <= vdd;
        else
            g_prev <= _224;
    end
    assign _3941 = _2020 == g_prev;
    assign _5989 = _2119 ? _2020 : _3937;
    assign _5990 = _2192 ? _3937 : _5989;
    assign _225 = _5990;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3937 <= _1288;
        else
            _3937 <= _225;
    end
    assign _3933 = ~ _2119;
    assign _5992 = _2119 ? _3875 : _3931;
    assign _5994 = _2192 ? _1288 : _5992;
    assign _5996 = _3903 ? _1288 : _5994;
    assign _226 = _5996;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3931 <= _1288;
        else
            _3931 <= _226;
    end
    assign _3927 = ~ _2004;
    assign _3928 = _2032 & _3927;
    assign _3932 = _3928 & _3931;
    assign _3934 = _3932 & _3933;
    assign _3938 = _3934 ? _3937 : _2020;
    assign _3926 = _2030 == _1510;
    assign _3942 = _3926 ? _3941 : _3938;
    assign _3949 = _3942 == _3948;
    assign _3950 = ~ _3949;
    assign _3951 = _2205 & _3950;
    assign _6007 = _3951 ? _6002 : _6006;
    assign _5998 = g_cnt + _7212;
    assign _5999 = g_data_left ? _5998 : g_cnt;
    assign _6000 = _2205 ? g_cnt : _5999;
    assign _6001 = _2281 ? _6000 : g_cnt;
    assign _6002 = _2273 ? _6001 : g_cnt;
    assign _6008 = _2192 ? _6007 : _6002;
    assign _6010 = _3903 ? _1410 : _6008;
    assign _227 = _6010;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_cnt <= _1410;
        else
            g_cnt <= _227;
    end
    assign g_data_left = g_cnt < _2226;
    assign _2274 = _2205 | g_data_left;
    assign _2281 = _2274 | _2280;
    assign _6027 = _2281 ? _6026 : g_run;
    assign _6028 = _2273 ? _6027 : g_run;
    assign _6046 = _2192 ? _6045 : _6028;
    assign _6048 = _3903 ? _1296 : _6046;
    assign _228 = _6048;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_run <= _1296;
        else
            g_run <= _228;
    end
    assign _2204 = g_run == _2203;
    assign _6056 = _303[0:0];
    assign _6057 = ~ _6056;
    assign _6052 = _1567[4:0];
    assign _6054 = _6052 == _2936;
    assign _6049 = _1567[5:5];
    assign _6051 = _6049 == _1288;
    assign _6055 = _6051 & _6054;
    assign _6058 = _6055 & _6057;
    assign _6059 = _6058 ? _1497 : _2195;
    assign _6060 = _4118 ? _6059 : _2195;
    assign _229 = _6060;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2195 <= _1519;
        else
            _2195 <= _229;
    end
    assign _2196 = _2195[1:0];
    assign _2198 = _2196 == _2751;
    assign _2199 = ~ _2198;
    assign _2205 = _2199 & _2204;
    assign _3838 = ~ _2205;
    assign _3839 = _3838 & g_data_left;
    assign _3842 = _3839 & _3841;
    assign _2188 = ~ _2182;
    assign _2189 = _2185 & _2188;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2185 <= _1288;
        else
            _2185 <= _2182;
    end
    assign _2186 = ~ _2185;
    assign _2178 = _395[7:7];
    assign _2177 = _395[6:6];
    assign _2176 = _395[5:5];
    assign _2175 = _395[4:4];
    assign _2174 = _395[3:3];
    assign _2173 = _395[2:2];
    assign _2172 = _395[1:1];
    assign _2171 = _395[0:0];
    assign _2170 = _2007[2:0];
    always @* begin
        case (_2170)
        0:
            _2179 = _2171;
        1:
            _2179 = _2172;
        2:
            _2179 = _2173;
        3:
            _2179 = _2174;
        4:
            _2179 = _2175;
        5:
            _2179 = _2176;
        6:
            _2179 = _2177;
        default:
            _2179 = _2178;
        endcase
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2182 <= _1288;
        else
            _2182 <= _2179;
    end
    assign _2187 = _2182 & _2186;
    assign _2169 = _2001[2:2];
    assign _2190 = _2169 ? _2189 : _2187;
    assign _2269 = g_ph == _1410;
    assign _2266 = ~ _2145;
    assign _2138 = ~ g_hoff;
    assign _2115 = _2112[17:0];
    assign _2109 = _2049 + _2051;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2112 <= _1744;
        else
            _2112 <= _2109;
    end
    assign _2113 = _2112[18:18];
    assign _2114 = ~ _2113;
    assign _2116 = { _2114,
                     _2115 };
    assign _2107 = _2099[17:0];
    assign _2105 = _2099[18:18];
    assign _2106 = ~ _2105;
    assign _2108 = { _2106,
                     _2107 };
    assign _2117 = _2108 < _2116;
    assign _2102 = _2099[17:0];
    assign _2097 = ~ _2077;
    assign _2096 = ~ _2095;
    assign _2098 = _2096 & _2097;
    assign _2092 = { gnd,
                     g_ph };
    assign _2085 = g_ph == _1410;
    assign _2086 = { _2085,
                     _2085 };
    assign _2087 = { _2086,
                     _2086 };
    assign _2088 = { _2087,
                     _2087 };
    assign _2089 = { _2088,
                     _2088 };
    assign _2090 = { _2089,
                     _2085 };
    assign _2083 = { gnd,
                     _2082 };
    assign _2091 = _2083 | _2090;
    assign _2076 = ~ _2075;
    assign _6141 = ~ g_hoff;
    assign _6138 = _2029 & _2027;
    assign _6139 = _6138 & _2032;
    assign _6140 = _6139 ? _2075 : g_hoff;
    assign _2141 = _2125 < g_ph;
    assign _2142 = ~ _2141;
    assign _2082 = g_ph - _7212;
    assign _6124 = g_ph + _7212;
    assign _6125 = _2145 ? _6124 : g_ph;
    assign _6126 = _2139 ? _2082 : _6125;
    assign _6128 = _2035 ? _1410 : _6126;
    assign _6130 = _6128 + _7212;
    assign _6107 = _6103 == _1365;
    assign _6099 = { gnd,
                     _2046 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6102 <= _1365;
        else
            _6102 <= _6099;
    end
    assign _6093 = { gnd,
                     _2046 };
    assign _6095 = _6093 - _5359;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6098 <= _1365;
        else
            _6098 <= _6095;
    end
    assign _6071 = _303[0:0];
    assign _6072 = ~ _6071;
    assign _6067 = _1567[4:0];
    assign _6069 = _6067 == _2918;
    assign _6064 = _1567[5:5];
    assign _6066 = _6064 == _1288;
    assign _6070 = _6066 & _6069;
    assign _6073 = _6070 & _6072;
    assign _6074 = _6073 ? _1497 : _6063;
    assign _6075 = _4118 ? _6074 : _6063;
    assign _230 = _6075;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6063 <= _1519;
        else
            _6063 <= _230;
    end
    assign _6111 = { gnd,
                     _6063 };
    assign _6113 = _6112[7:0];
    assign _6114 = _6109 ? _6113 : _6084;
    assign _6115 = _6081 ? _6114 : _6084;
    assign _6117 = _3903 ? _1519 : _6115;
    assign _231 = _6117;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6084 <= _1519;
        else
            _6084 <= _231;
    end
    assign _6110 = { gnd,
                     _6084 };
    assign _6112 = _6110 + _6111;
    assign _6118 = _6112[8:8];
    assign _6119 = _6109 ? _6118 : g_extra_0;
    assign _6120 = _6081 ? _6119 : g_extra_0;
    assign _6122 = _3903 ? _1288 : _6120;
    assign _232 = _6122;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_extra_0 <= _1288;
        else
            g_extra_0 <= _232;
    end
    assign _6103 = g_extra_0 ? _6102 : _6098;
    assign _6089 = { gnd,
                     g_ph };
    assign _6104 = _6089 == _6103;
    assign _2144 = _2119 & _2143;
    assign _2145 = _2144 & g_hoff;
    assign _6087 = ~ _2145;
    assign _6086 = ~ _2139;
    assign _6088 = _6086 & _6087;
    assign _6105 = _6088 & _6104;
    assign _6108 = _2035 ? _6107 : _6105;
    assign _6085 = ~ _2004;
    assign _6109 = _6085 & _6108;
    assign _6132 = _6109 ? _1410 : _6130;
    assign _6080 = ~ _2004;
    assign _6077 = _2029 & _2027;
    assign _6076 = _1998 | _780;
    assign _6078 = _6076 | _6077;
    assign _6079 = _6078 | _2261;
    assign _6081 = _6079 & _6080;
    assign _6133 = _6081 ? _6132 : g_ph;
    assign _6135 = _3903 ? _1410 : _6133;
    assign _233 = _6135;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_ph <= _1410;
        else
            g_ph <= _233;
    end
    assign _2140 = g_ph < _2125;
    assign _2070 = _1695[7:7];
    assign _2069 = _1695[6:6];
    assign _2068 = _1695[5:5];
    assign _2067 = _1695[4:4];
    assign _2066 = _1695[3:3];
    assign _2065 = _1695[2:2];
    assign _2064 = _1695[1:1];
    assign _2063 = _1695[0:0];
    always @* begin
        case (_2008)
        0:
            _2071 = _2063;
        1:
            _2071 = _2064;
        2:
            _2071 = _2065;
        3:
            _2071 = _2066;
        4:
            _2071 = _2067;
        5:
            _2071 = _2068;
        6:
            _2071 = _2069;
        default:
            _2071 = _2070;
        endcase
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2074 <= _1288;
        else
            _2074 <= _2071;
    end
    assign _2075 = _2074 == _2020;
    assign _2094 = ~ g_hoff;
    assign _2095 = _2094 & _2075;
    assign _2143 = _2095 ? _2142 : _2140;
    assign _2134 = _2099[17:0];
    assign _2132 = _2099[18:18];
    assign _2133 = ~ _2132;
    assign _2135 = { _2133,
                     _2134 };
    assign _2130 = _2127[17:0];
    assign _2121 = _2046[15:1];
    assign _2122 = { _1288,
                     _2121 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2125 <= _1410;
        else
            _2125 <= _2122;
    end
    assign _2127 = { gnd,
                     _2125,
                     _1510 };
    assign _2128 = _2127[18:18];
    assign _2129 = ~ _2128;
    assign _2131 = { _2129,
                     _2130 };
    assign _2136 = _2131 < _2135;
    assign _6136 = _2136 | _2143;
    assign _6137 = _2119 & _6136;
    assign _6142 = _6137 ? _6141 : _6140;
    assign _6144 = _3903 ? _1288 : _6142;
    assign _234 = _6144;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_hoff <= _1288;
        else
            g_hoff <= _234;
    end
    assign _2077 = g_hoff & _2076;
    assign _2093 = _2077 ? _2092 : _2091;
    assign _2099 = { _2093,
                     _2098,
                     vdd };
    assign _2100 = _2099[18:18];
    assign _2101 = ~ _2100;
    assign _2103 = { _2101,
                     _2102 };
    assign _2058 = _2055[17:0];
    assign _2051 = { _1296,
                     _2046 };
    assign _6152 = _303[0:0];
    assign _6153 = ~ _6152;
    assign _6148 = _1567[4:0];
    assign _6150 = _6148 == _2906;
    assign _6145 = _1567[5:5];
    assign _6147 = _6145 == _1288;
    assign _6151 = _6147 & _6150;
    assign _6154 = _6151 & _6153;
    assign _6155 = _6154 ? _1497 : _2045;
    assign _6156 = _4118 ? _6155 : _2045;
    assign _235 = _6156;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2045 <= _1519;
        else
            _2045 <= _235;
    end
    assign _6164 = _303[0:0];
    assign _6165 = ~ _6164;
    assign _6160 = _1567[4:0];
    assign _6162 = _6160 == _2912;
    assign _6157 = _1567[5:5];
    assign _6159 = _6157 == _1288;
    assign _6163 = _6159 & _6162;
    assign _6166 = _6163 & _6165;
    assign _6167 = _6166 ? _1497 : _2042;
    assign _6168 = _4118 ? _6167 : _2042;
    assign _236 = _6168;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2042 <= _1519;
        else
            _2042 <= _236;
    end
    assign _2046 = { _2042,
                     _2045 };
    assign _2047 = _2046[15:1];
    assign _2049 = { _2751,
                     _2047,
                     _2751 };
    assign _2052 = _2049 - _2051;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2055 <= _1744;
        else
            _2055 <= _2052;
    end
    assign _2056 = _2055[18:18];
    assign _2057 = ~ _2056;
    assign _2059 = { _2057,
                     _2058 };
    assign _2104 = _2059 < _2103;
    assign _2118 = _2104 & _2117;
    assign _780 = g_mode_0 == _1569;
    assign _2037 = _1998 | _780;
    assign _2036 = _2027 & _2032;
    assign _2038 = _2036 & _2037;
    assign _2119 = _2038 & _2118;
    assign _2137 = _2119 & _2136;
    assign _2139 = _2137 & _2138;
    assign _2265 = ~ _2139;
    assign _2267 = _2265 & _2266;
    assign _2270 = _2267 & _2269;
    assign _2030 = _2001[4:3];
    assign _2032 = _2030 == _1511;
    assign _2033 = ~ _2032;
    assign _2034 = _2029 | _2033;
    assign _2026 = ~ _2004;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2023 <= _1288;
        else
            _2023 <= _2020;
    end
    assign _2016 = _395[7:7];
    assign _2015 = _395[6:6];
    assign _2014 = _395[5:5];
    assign _2013 = _395[4:4];
    assign _2012 = _395[3:3];
    assign _2011 = _395[2:2];
    assign _2010 = _395[1:1];
    assign _2009 = _395[0:0];
    assign _6176 = _303[0:0];
    assign _6177 = ~ _6176;
    assign _6172 = _1567[4:0];
    assign _6174 = _6172 == _2930;
    assign _6169 = _1567[5:5];
    assign _6171 = _6169 == _1288;
    assign _6175 = _6171 & _6174;
    assign _6178 = _6175 & _6177;
    assign _6179 = _6178 ? _1497 : _2007;
    assign _6180 = _4118 ? _6179 : _2007;
    assign _237 = _6180;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2007 <= _1519;
        else
            _2007 <= _237;
    end
    assign _2008 = _2007[5:3];
    always @* begin
        case (_2008)
        0:
            _2017 = _2009;
        1:
            _2017 = _2010;
        2:
            _2017 = _2011;
        3:
            _2017 = _2012;
        4:
            _2017 = _2013;
        5:
            _2017 = _2014;
        6:
            _2017 = _2015;
        default:
            _2017 = _2016;
        endcase
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2020 <= _1288;
        else
            _2020 <= _2017;
    end
    assign _2024 = _2020 ^ _2023;
    assign _2025 = _2002 & _2024;
    assign _2027 = _2025 & _2026;
    assign _2035 = _2027 & _2034;
    assign _2271 = _2035 ? vdd : _2270;
    assign _2004 = _2001[1:1];
    assign _2272 = _2004 ? _2190 : _2271;
    assign _2263 = ~ _2002;
    assign _6418 = ~ _2336;
    assign _2461 = f_pkt_tx_req0 | _2460;
    assign _6250 = _1957 == _1511;
    assign _6251 = f_rmw_go & _6250;
    assign _6247 = ~ _6226;
    assign _6248 = f_pkt_gh & _6247;
    assign _6252 = _6248 | _6251;
    assign _6254 = _6252 ? _1288 : _2498;
    assign _1618 = ~ f_sweeping;
    assign _6205 = 12'b000000000001;
    assign _6206 = _6190 + _6205;
    assign _6207 = _6204 ? _6206 : _6195;
    assign _6208 = _4026 ? _6207 : _6195;
    assign _6194 = _6192 + _6205;
    assign _6195 = _6187 ? _6194 : _6190;
    assign _6209 = _4021 ? _6208 : _6195;
    assign _238 = _6209;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6190 <= _1526;
        else
            _6190 <= _238;
    end
    assign _6213 = _6204 ? _6190 : _6212;
    assign _6214 = _4026 ? _6213 : _6212;
    assign _6191 = _1567[11:8];
    assign _6192 = { _6191,
                     _1497 };
    assign _6210 = _1567[11:0];
    assign _6211 = _1592 ? _6210 : _1605;
    assign _6212 = _6187 ? _6192 : _6211;
    assign _6215 = _4021 ? _6214 : _6212;
    assign _239 = _6215;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1605 <= _1526;
        else
            _1605 <= _239;
    end
    assign _1606 = { gnd,
                     _1605 };
    assign _1612 = _1606 < _1611;
    assign _1613 = _1602 & _1612;
    assign _6221 = _6204 ? _1288 : _6219;
    assign _6222 = _4026 ? _6221 : _6219;
    assign _6217 = _1592 ? _3875 : _1602;
    assign _6219 = _6187 ? _1288 : _6217;
    assign _6223 = _4021 ? _6222 : _6219;
    assign _240 = _6223;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1602 <= _1288;
        else
            _1602 <= _240;
    end
    assign _6227 = _1619 ? _1602 : _6226;
    assign _241 = _6227;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6226 <= _1288;
        else
            _6226 <= _241;
    end
    assign _6228 = ~ _6226;
    assign _6229 = f_pkt_gh & _6228;
    assign _242 = _6229;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2853 <= _1288;
        else
            _2853 <= _242;
    end
    assign _6230 = _2498 | _2853;
    assign _243 = _6230;
    assign _1614 = _243 | _1613;
    assign _1615 = _1599 & _1614;
    assign _1616 = ~ _1615;
    assign _6234 = _1473 ? _1288 : _6232;
    assign _6235 = _4026 ? _6234 : _6232;
    assign _6232 = _6187 ? _3875 : _6202;
    assign _6236 = _4021 ? _6235 : _6232;
    assign _244 = _6236;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6202 <= _1288;
        else
            _6202 <= _244;
    end
    assign _6203 = ~ _6202;
    assign _6198 = _1481 == _3636;
    assign _6196 = _1473 & _1478;
    assign _6199 = _6196 & _6198;
    assign _6204 = _6199 & _6203;
    assign _6243 = _6204 ? _3875 : _6241;
    assign _6244 = _4026 ? _6243 : _6241;
    assign _1591 = _1481 == _3636;
    assign _1592 = _1480 & _1591;
    assign _6239 = _1592 ? _3875 : _1288;
    assign _6186 = _1481 == _3636;
    assign _6182 = _1471 == _1511;
    assign _6183 = _1468 & _6182;
    assign _6184 = _6183 & _1478;
    assign _6187 = _6184 & _6186;
    assign _6241 = _6187 ? _3875 : _6239;
    assign _6245 = _4021 ? _6244 : _6241;
    assign _245 = _6245;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1599 <= _1288;
        else
            _1599 <= _245;
    end
    assign _1617 = _1599 & _1616;
    assign _1619 = _1617 & _1618;
    assign _6256 = _1619 ? _3875 : _6254;
    assign _6258 = f_spec_we ? _1288 : _6256;
    assign _246 = _6258;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2498 <= _1288;
        else
            _2498 <= _246;
    end
    assign _2493 = f_pkt_tx_req1 | _2486;
    assign _2494 = ~ _2493;
    assign _2490 = f_pkt_tx_req0 | _2460;
    assign _2491 = ~ _2490;
    assign _2492 = _2439 & _2491;
    assign _2495 = _2492 & _2494;
    assign f_pkt_gh = _2495 & _2498;
    assign _6398 = f_pkt_gh & _6226;
    assign _6396 = f_pkt_g1 & _2486;
    assign _6390 = f_pkt_wr0 ? _1288 : f_pkt_wv0;
    assign _2485 = _1890 & _1632;
    assign _2486 = _2485 & f_pkt_wv1;
    assign _1986 = f_pkt_addr1 < _1611;
    assign _1987 = ~ _1986;
    assign _1981 = { gnd,
                     _1965 };
    assign _6266 = _303[1:1];
    assign _6267 = ~ _6266;
    assign _6262 = _1567[4:0];
    assign _6264 = _6262 == _3050;
    assign _6259 = _1567[5:5];
    assign _6261 = _6259 == _3875;
    assign _6265 = _6261 & _6264;
    assign _6268 = _6265 & _6267;
    assign _6269 = _6268 ? _1497 : _1978;
    assign _6270 = _4118 ? _6269 : _1978;
    assign _247 = _6270;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1978 <= _1519;
        else
            _1978 <= _247;
    end
    assign _6278 = _303[1:1];
    assign _6279 = ~ _6278;
    assign _6274 = _1567[4:0];
    assign _6276 = _6274 == _3056;
    assign _6271 = _1567[5:5];
    assign _6273 = _6271 == _3875;
    assign _6277 = _6273 & _6276;
    assign _6280 = _6277 & _6279;
    assign _6281 = _6280 ? _1497 : _1974;
    assign _6282 = _4118 ? _6281 : _1974;
    assign _248 = _6282;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1974 <= _1519;
        else
            _1974 <= _248;
    end
    assign _1975 = _1974[3:0];
    assign _1979 = { _1975,
                     _1978 };
    assign _1980 = { gnd,
                     _1979 };
    assign f_pkt_addr1 = _1980 + _1981;
    assign _1983 = f_pkt_addr1[12:12];
    assign _1984 = ~ _1983;
    assign _6290 = _303[1:1];
    assign _6291 = ~ _6290;
    assign _6286 = _1567[4:0];
    assign _6288 = _6286 == _3062;
    assign _6283 = _1567[5:5];
    assign _6285 = _6283 == _3875;
    assign _6289 = _6285 & _6288;
    assign _6292 = _6289 & _6291;
    assign _6293 = _6292 ? _1497 : _1969;
    assign _6294 = _4118 ? _6293 : _1969;
    assign _249 = _6294;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1969 <= _1519;
        else
            _1969 <= _249;
    end
    assign _1966 = _1889[3:0];
    assign _1970 = { _1966,
                     _1969 };
    assign _6308 = _1965 + _6205;
    assign _6305 = _1965 + _6205;
    assign _6303 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6306 = _6303 ? _6305 : _1965;
    assign _1959 = _1957 == _1510;
    assign f_pkt_wr1 = f_rmw_go & _1959;
    assign _6296 = f_pkt_wr1 ? _1288 : f_pkt_wv1;
    assign _6298 = f_pkt_acc1 ? _3875 : _6296;
    assign _6300 = f_spec_we ? _1288 : _6298;
    assign _250 = _6300;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_pkt_wv1 <= _1288;
        else
            f_pkt_wv1 <= _250;
    end
    assign _1938 = ~ f_pkt_wv1;
    assign _1961 = _1938 | f_pkt_wr1;
    assign _1933 = _1890 & _1632;
    assign _1927 = ~ g_rx_push;
    assign _1921 = g_bitpos_0 + _3600;
    assign _1916 = ~ _1838;
    assign g_tx_bit_0 = _1906 & _1914;
    assign _1917 = g_tx_bit_0 & _1916;
    assign _1918 = _1917 & g_data_left_0;
    assign _1919 = _1874 | _1918;
    assign _1922 = _1919 ? _1921 : g_bitpos_0;
    assign _1924 = _1922 == _1296;
    assign _1925 = ~ _1924;
    assign _1886 = _1885 & _1632;
    assign _1926 = _1886 & _1925;
    assign _1928 = _1926 & _1927;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1931 <= _1288;
        else
            _1931 <= _1928;
    end
    assign _1879 = g_bitpos_0 == _3636;
    assign g_rx_push = _1874 & _1879;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_push_r <= _1288;
        else
            g_push_r <= g_rx_push;
    end
    assign _1932 = g_push_r | _1931;
    assign f_pkt_push1 = _1932 & _1933;
    assign _1962 = f_pkt_push1 & _1961;
    assign f_pkt_acc1 = _1962 & _1988;
    assign _6309 = f_pkt_acc1 ? _6308 : _6306;
    assign _6311 = _6302 ? _1526 : _6309;
    assign _251 = _6311;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1965 <= _1526;
        else
            _1965 <= _251;
    end
    assign _1971 = _1965 < _1970;
    assign _1985 = _1971 & _1984;
    assign _1988 = _1985 & _1987;
    assign _6318 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6320 = _6302 ? _1288 : _6318;
    assign _6322 = _6317 ? _1288 : _6320;
    assign _252 = _6322;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2481 <= _1288;
        else
            _2481 <= _252;
    end
    assign _2482 = ~ _2481;
    assign _2477 = ~ _2476;
    assign _6324 = _6302 ? _3875 : _2470;
    assign _6326 = _6317 ? _1288 : _6324;
    assign _253 = _6326;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2470 <= _1288;
        else
            _2470 <= _253;
    end
    assign _2466 = ~ _1632;
    assign _2467 = _1890 & _2466;
    assign _2471 = _2467 & _2470;
    assign _2473 = _2471 & _2472;
    assign _2478 = _2473 & _2477;
    assign _2483 = _2478 & _2482;
    assign f_pkt_tx_req1 = _2483 & _1988;
    assign _2487 = f_pkt_tx_req1 | _2486;
    assign _2334 = f_pkt_addr0 < _1611;
    assign _2335 = ~ _2334;
    assign _2329 = { gnd,
                     _2313 };
    assign _6334 = _303[0:0];
    assign _6335 = ~ _6334;
    assign _6330 = _1567[4:0];
    assign _6332 = _6330 == _3050;
    assign _6327 = _1567[5:5];
    assign _6329 = _6327 == _1288;
    assign _6333 = _6329 & _6332;
    assign _6336 = _6333 & _6335;
    assign _6337 = _6336 ? _1497 : _2326;
    assign _6338 = _4118 ? _6337 : _2326;
    assign _254 = _6338;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2326 <= _1519;
        else
            _2326 <= _254;
    end
    assign _6346 = _303[0:0];
    assign _6347 = ~ _6346;
    assign _6342 = _1567[4:0];
    assign _6344 = _6342 == _3056;
    assign _6339 = _1567[5:5];
    assign _6341 = _6339 == _1288;
    assign _6345 = _6341 & _6344;
    assign _6348 = _6345 & _6347;
    assign _6349 = _6348 ? _1497 : _2322;
    assign _6350 = _4118 ? _6349 : _2322;
    assign _255 = _6350;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2322 <= _1519;
        else
            _2322 <= _255;
    end
    assign _2323 = _2322[3:0];
    assign _2327 = { _2323,
                     _2326 };
    assign _2328 = { gnd,
                     _2327 };
    assign f_pkt_addr0 = _2328 + _2329;
    assign _2331 = f_pkt_addr0[12:12];
    assign _2332 = ~ _2331;
    assign _6358 = _303[0:0];
    assign _6359 = ~ _6358;
    assign _6354 = _1567[4:0];
    assign _6356 = _6354 == _3062;
    assign _6351 = _1567[5:5];
    assign _6353 = _6351 == _1288;
    assign _6357 = _6353 & _6356;
    assign _6360 = _6357 & _6359;
    assign _6361 = _6360 ? _1497 : _2317;
    assign _6362 = _4118 ? _6361 : _2317;
    assign _256 = _6362;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2317 <= _1519;
        else
            _2317 <= _256;
    end
    assign _2314 = _2256[3:0];
    assign _2318 = { _2314,
                     _2317 };
    assign _6370 = _2313 + _6205;
    assign _6367 = _2313 + _6205;
    assign _6365 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6368 = _6365 ? _6367 : _2313;
    assign _6371 = f_pkt_acc0 ? _6370 : _6368;
    assign _6373 = _6364 ? _1526 : _6371;
    assign _257 = _6373;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2313 <= _1526;
        else
            _2313 <= _257;
    end
    assign _2319 = _2313 < _2318;
    assign _2333 = _2319 & _2332;
    assign _2336 = _2333 & _2335;
    assign _2456 = ~ _2455;
    assign _2451 = ~ _2450;
    assign _2446 = _2029 | _1998;
    assign _6381 = _6364 ? _3875 : _2444;
    assign _6383 = _6379 ? _1288 : _6381;
    assign _258 = _6383;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2444 <= _1288;
        else
            _2444 <= _258;
    end
    assign _2440 = ~ _2002;
    assign _2441 = _2257 & _2440;
    assign _2445 = _2441 & _2444;
    assign _2447 = _2445 & _2446;
    assign _2452 = _2447 & _2451;
    assign _2457 = _2452 & _2456;
    assign f_pkt_tx_req0 = _2457 & _2336;
    assign _2463 = f_pkt_tx_req0 | _2460;
    assign _2464 = ~ _2463;
    assign _2465 = _2439 & _2464;
    assign f_pkt_g1 = _2465 & _2487;
    assign _6386 = f_pkt_g1 ? _1510 : _1511;
    assign _6388 = f_pkt_g0 ? _2751 : _6386;
    assign _259 = _6388;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1957 <= _2751;
        else
            _1957 <= _259;
    end
    assign _2307 = _1957 == _2751;
    assign _1953 = ~ _1952;
    assign f_rmw_go = _1941 & _1953;
    assign f_pkt_wr0 = f_rmw_go & _2307;
    assign _2305 = ~ f_pkt_wv0;
    assign _2309 = _2305 | f_pkt_wr0;
    assign _2300 = _2257 & _2002;
    assign f_pkt_push0 = _2299 & _2300;
    assign _2310 = f_pkt_push0 & _2309;
    assign f_pkt_acc0 = _2310 & _2336;
    assign _6392 = f_pkt_acc0 ? _3875 : _6390;
    assign _6394 = f_spec_we ? _1288 : _6392;
    assign _260 = _6394;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_pkt_wv0 <= _1288;
        else
            f_pkt_wv0 <= _260;
    end
    assign _2459 = _2257 & _2002;
    assign _2460 = _2459 & f_pkt_wv0;
    assign _6395 = f_pkt_g0 & _2460;
    assign _6397 = _6395 | _6396;
    assign _6399 = _6397 | _6398;
    assign _6401 = f_spec_we ? _1288 : _6399;
    assign _261 = _6401;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1941 <= _1288;
        else
            _1941 <= _261;
    end
    assign _2438 = ~ _1941;
    assign _1943 = f_beat < _3618;
    assign f_fetch_rd = f_in_fetch & _1943;
    assign _1945 = f_fetch_rd | f_sweeping;
    assign _1952 = _1945 | f_store_we;
    assign _2437 = ~ _1952;
    assign _2439 = _2437 & _2438;
    assign f_pkt_g0 = _2439 & _2461;
    assign _6402 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6404 = _6364 ? _1288 : _6402;
    assign _6406 = _6379 ? _1288 : _6404;
    assign _262 = _6406;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2455 <= _1288;
        else
            _2455 <= _262;
    end
    assign _6411 = _2455 ? _3875 : _2450;
    assign _6407 = ~ _2002;
    assign _6408 = _2257 & _6407;
    assign _6409 = _6408 & _3849;
    assign _6413 = _6409 ? _1288 : _6411;
    assign _6364 = _305 == _3600;
    assign _6415 = _6364 ? _1288 : _6413;
    assign _6377 = _305 == _3618;
    assign _6375 = _305 == _3606;
    assign _6378 = _6375 | _6377;
    assign _6379 = _6378 | _2549;
    assign _6417 = _6379 ? _1288 : _6415;
    assign _263 = _6417;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2450 <= _1288;
        else
            _2450 <= _263;
    end
    assign _6419 = _2450 | _6418;
    assign _264 = _6419;
    assign _2258 = ~ _2002;
    assign _6427 = _303[0:0];
    assign _6428 = ~ _6427;
    assign _6423 = _1567[4:0];
    assign _6425 = _6423 == _3068;
    assign _6420 = _1567[5:5];
    assign _6422 = _6420 == _1288;
    assign _6426 = _6422 & _6425;
    assign _6429 = _6426 & _6428;
    assign _6430 = _6429 ? _1497 : _2256;
    assign _6431 = _4118 ? _6430 : _2256;
    assign _265 = _6431;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2256 <= _1519;
        else
            _2256 <= _265;
    end
    assign _2257 = _2256[7:7];
    assign _2259 = _2257 & _2258;
    assign _2029 = g_mode_0 == _1510;
    assign _2260 = _2029 & _2259;
    assign _2261 = _2260 & _264;
    assign _2262 = _1998 | _2261;
    assign _2264 = _2262 & _2263;
    assign _2273 = _2264 & _2272;
    assign _3843 = _2273 & _3842;
    assign _3849 = _3843 & _3848;
    assign _3853 = _3849 & _3852;
    assign _3870 = _3853 | _3869;
    assign _3835 = f_a_tx_op == _1511;
    assign _3833 = f_a_tx_op == _1510;
    assign _3836 = _3833 | _3835;
    assign _6432 = f_act_en & _3836;
    assign _6433 = _6432 | _3870;
    assign _266 = _6433;
    assign _6435 = _266 & _6434;
    assign _6438 = _6435 ? _6437 : _4385;
    assign _267 = _6438;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4385 <= _2906;
        else
            _4385 <= _267;
    end
    always @* begin
        case (_4385)
        0:
            _4595 = _4408;
        1:
            _4595 = _4414;
        2:
            _4595 = _4420;
        3:
            _4595 = _4426;
        4:
            _4595 = _4432;
        5:
            _4595 = _4438;
        6:
            _4595 = _4444;
        7:
            _4595 = _4450;
        8:
            _4595 = _4456;
        9:
            _4595 = _4462;
        10:
            _4595 = _4468;
        11:
            _4595 = _4474;
        12:
            _4595 = _4480;
        13:
            _4595 = _4486;
        14:
            _4595 = _4492;
        15:
            _4595 = _4498;
        16:
            _4595 = _4504;
        17:
            _4595 = _4510;
        18:
            _4595 = _4516;
        19:
            _4595 = _4522;
        20:
            _4595 = _4528;
        21:
            _4595 = _4534;
        22:
            _4595 = _4540;
        23:
            _4595 = _4546;
        24:
            _4595 = _4552;
        25:
            _4595 = _4558;
        26:
            _4595 = _4564;
        27:
            _4595 = _4570;
        28:
            _4595 = _4576;
        29:
            _4595 = _4582;
        30:
            _4595 = _4588;
        default:
            _4595 = _4594;
        endcase
    end
    assign _4596 = _4595[7:0];
    assign _5273 = ~ _1632;
    assign _5274 = _1890 & _5273;
    assign _5275 = _5274 ? _178 : _4596;
    assign _268 = _2476;
    assign _3862 = ~ _268;
    assign _3860 = ~ _1632;
    assign _3861 = _1890 & _3860;
    assign _3863 = _3861 ? _3862 : f_tx_empty;
    assign _5277 = _3863 ? _1517 : _5275;
    assign _6445 = g_byte_0[7:1];
    assign _6446 = { _3999,
                     _6445 };
    assign _6443 = g_byte_0[6:0];
    assign _6444 = { _6443,
                     _3999 };
    assign _6447 = _5272 ? _6446 : _6444;
    assign _6448 = _1874 ? _6447 : _6442;
    assign _6449 = _1861 ? _6448 : _6442;
    assign _6450 = _1839 ? _6449 : _6442;
    assign _6451 = _4008 ? _6442 : _6450;
    assign _6439 = g_data_left_0 ? _5278 : g_byte_0;
    assign _6440 = _1838 ? g_byte_0 : _6439;
    assign _6441 = _1914 ? _6440 : g_byte_0;
    assign _6442 = _1906 ? _6441 : g_byte_0;
    assign _6452 = _1825 ? _6451 : _6442;
    assign _269 = _6452;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_byte_0 <= _1519;
        else
            g_byte_0 <= _269;
    end
    assign _5278 = _3858 ? _5277 : g_byte_0;
    assign _5279 = _5278[0:0];
    assign _5287 = { _5279,
                     _5280,
                     _5281,
                     _5282,
                     _5283,
                     _5284,
                     _5285,
                     _5286 };
    assign _5272 = _1631[5:5];
    assign _5288 = _5272 ? _5278 : _5287;
    assign _5289 = _5288[0:0];
    assign _6460 = g_bitpos_0 + _3600;
    assign _1870 = _1869[5:0];
    assign _1866 = g_cnt_0[5:0];
    assign _1871 = _1866 < _1870;
    assign _1872 = ~ _1871;
    assign _1862 = g_cnt_0[15:6];
    assign _1864 = _1862 == _1300;
    assign _1865 = ~ _1864;
    assign _1873 = _1865 | _1872;
    assign _1874 = _1861 & _1873;
    assign _6461 = _1874 ? _6460 : _6458;
    assign _6462 = _1861 ? _6461 : _6458;
    assign _6463 = _1839 ? _6462 : _6458;
    assign _6464 = _4008 ? _6458 : _6463;
    assign _6454 = g_bitpos_0 + _3600;
    assign _6455 = g_data_left_0 ? _6454 : g_bitpos_0;
    assign _6456 = _1838 ? g_bitpos_0 : _6455;
    assign _6457 = _1914 ? _6456 : g_bitpos_0;
    assign _6458 = _1906 ? _6457 : g_bitpos_0;
    assign _6465 = _1825 ? _6464 : _6458;
    assign _6467 = _3960 ? _1296 : _6465;
    assign _270 = _6467;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_bitpos_0 <= _1296;
        else
            g_bitpos_0 <= _270;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5297 = _5289;
        1:
            _5297 = _5290;
        2:
            _5297 = _5291;
        3:
            _5297 = _5292;
        4:
            _5297 = _5293;
        5:
            _5297 = _5294;
        6:
            _5297 = _5295;
        default:
            _5297 = _5296;
        endcase
    end
    assign _4909 = _1631[7:7];
    assign _6478 = _303[1:1];
    assign _6479 = ~ _6478;
    assign _6474 = _1567[4:0];
    assign _6476 = _6474 == _2978;
    assign _6471 = _1567[5:5];
    assign _6473 = _6471 == _3875;
    assign _6477 = _6473 & _6476;
    assign _6480 = _6477 & _6479;
    assign _6481 = _6480 ? _1497 : _6470;
    assign _6482 = _4118 ? _6481 : _6470;
    assign _271 = _6482;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6470 <= _1519;
        else
            _6470 <= _271;
    end
    assign _6493 = _303[1:1];
    assign _6494 = ~ _6493;
    assign _6489 = _1567[4:0];
    assign _6491 = _6489 == _2984;
    assign _6486 = _1567[5:5];
    assign _6488 = _6486 == _3875;
    assign _6492 = _6488 & _6491;
    assign _6495 = _6492 & _6494;
    assign _6496 = _6495 ? _1497 : _6485;
    assign _6497 = _4118 ? _6496 : _6485;
    assign _272 = _6497;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6485 <= _1519;
        else
            _6485 <= _272;
    end
    assign _6508 = _303[1:1];
    assign _6509 = ~ _6508;
    assign _6504 = _1567[4:0];
    assign _6506 = _6504 == _2990;
    assign _6501 = _1567[5:5];
    assign _6503 = _6501 == _3875;
    assign _6507 = _6503 & _6506;
    assign _6510 = _6507 & _6509;
    assign _6511 = _6510 ? _1497 : _6500;
    assign _6512 = _4118 ? _6511 : _6500;
    assign _273 = _6512;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6500 <= _1519;
        else
            _6500 <= _273;
    end
    assign _6523 = _303[1:1];
    assign _6524 = ~ _6523;
    assign _6519 = _1567[4:0];
    assign _6521 = _6519 == _2996;
    assign _6516 = _1567[5:5];
    assign _6518 = _6516 == _3875;
    assign _6522 = _6518 & _6521;
    assign _6525 = _6522 & _6524;
    assign _6526 = _6525 ? _1497 : _6515;
    assign _6527 = _4118 ? _6526 : _6515;
    assign _274 = _6527;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6515 <= _1519;
        else
            _6515 <= _274;
    end
    assign _6688 = { _6515,
                     _6500,
                     _6485,
                     _6470 };
    assign _6681 = g_crc_0[30:0];
    assign _6683 = { _6681,
                     _1288 };
    assign _6674 = g_crc_0[31:31];
    assign _6675 = _3999 ^ _6674;
    assign _6677 = _6675 ? _6654 : _1486;
    assign _6671 = g_crc_0[30:0];
    assign _6673 = { _6671,
                     _1288 };
    assign _6678 = _6673 ^ _6677;
    assign _6535 = _303[1:1];
    assign _6536 = ~ _6535;
    assign _6531 = _1567[4:0];
    assign _6533 = _6531 == _3038;
    assign _6528 = _1567[5:5];
    assign _6530 = _6528 == _3875;
    assign _6534 = _6530 & _6533;
    assign _6537 = _6534 & _6536;
    assign _6538 = _6537 ? _1497 : _5460;
    assign _6539 = _4118 ? _6538 : _5460;
    assign _275 = _6539;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _5460 <= _1519;
        else
            _5460 <= _275;
    end
    assign _5461 = _5460[5:0];
    assign _6667 = g_cnt_0[5:0];
    assign _6668 = _6667 < _5461;
    assign _6669 = ~ _6668;
    assign _6662 = g_cnt_0[15:6];
    assign _6664 = _6662 == _1300;
    assign _6665 = ~ _6664;
    assign _6547 = _303[1:1];
    assign _6548 = ~ _6547;
    assign _6543 = _1567[4:0];
    assign _6545 = _6543 == _2948;
    assign _6540 = _1567[5:5];
    assign _6542 = _6540 == _3875;
    assign _6546 = _6542 & _6545;
    assign _6549 = _6546 & _6548;
    assign _6550 = _6549 ? _1497 : _1869;
    assign _6551 = _4118 ? _6550 : _1869;
    assign _276 = _6551;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1869 <= _1519;
        else
            _1869 <= _276;
    end
    assign _4809 = _1869[6:6];
    assign _6661 = ~ _4809;
    assign _6666 = _6661 | _6665;
    assign _6670 = _6666 | _6669;
    assign _6679 = _6670 ? _6678 : _6660;
    assign _1840 = _1825 & _1839;
    assign _1861 = _1840 & g_data_left_0;
    assign _6680 = _1861 ? _6679 : _6660;
    assign _6562 = _303[1:1];
    assign _6563 = ~ _6562;
    assign _6558 = _1567[4:0];
    assign _6560 = _6558 == _2942;
    assign _6555 = _1567[5:5];
    assign _6557 = _6555 == _3875;
    assign _6561 = _6557 & _6560;
    assign _6564 = _6561 & _6563;
    assign _6565 = _6564 ? _1497 : _6554;
    assign _6566 = _4118 ? _6565 : _6554;
    assign _277 = _6566;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6554 <= _1519;
        else
            _6554 <= _277;
    end
    assign _6581 = _6554[5:0];
    assign _6576 = g_left_0 - _4928;
    assign _6577 = _4904 ? _6576 : _6574;
    assign _6578 = _1839 ? _6577 : _6574;
    assign _6579 = _4008 ? _6574 : _6578;
    assign _6570 = g_left_0 - _4928;
    assign _6571 = g_data_left_0 ? g_left_0 : _6570;
    assign _6572 = _1838 ? g_left_0 : _6571;
    assign _6573 = _1914 ? _6572 : g_left_0;
    assign _6574 = _1906 ? _6573 : g_left_0;
    assign _6580 = _1825 ? _6579 : _6574;
    assign _6582 = _6568 ? _6581 : _6580;
    assign _6584 = _3960 ? _2823 : _6582;
    assign _278 = _6584;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_left_0 <= _2823;
        else
            g_left_0 <= _278;
    end
    assign _1912 = g_left_0 == _2823;
    assign _1913 = ~ _1912;
    assign _4902 = ~ g_data_left_0;
    assign _4901 = _1825 & _1839;
    assign _4903 = _4901 & _4902;
    assign _4904 = _4903 & _1913;
    assign _6684 = _4904 ? _6683 : _6680;
    assign _1839 = ~ _1838;
    assign _6685 = _1839 ? _6684 : _6660;
    assign _6686 = _4008 ? _6660 : _6685;
    assign _6595 = _303[1:1];
    assign _6596 = ~ _6595;
    assign _6591 = _1567[4:0];
    assign _6593 = _6591 == _2954;
    assign _6588 = _1567[5:5];
    assign _6590 = _6588 == _3875;
    assign _6594 = _6590 & _6593;
    assign _6597 = _6594 & _6596;
    assign _6598 = _6597 ? _1497 : _6587;
    assign _6599 = _4118 ? _6598 : _6587;
    assign _279 = _6599;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6587 <= _1519;
        else
            _6587 <= _279;
    end
    assign _6610 = _303[1:1];
    assign _6611 = ~ _6610;
    assign _6606 = _1567[4:0];
    assign _6608 = _6606 == _2960;
    assign _6603 = _1567[5:5];
    assign _6605 = _6603 == _3875;
    assign _6609 = _6605 & _6608;
    assign _6612 = _6609 & _6611;
    assign _6613 = _6612 ? _1497 : _6602;
    assign _6614 = _4118 ? _6613 : _6602;
    assign _280 = _6614;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6602 <= _1519;
        else
            _6602 <= _280;
    end
    assign _6625 = _303[1:1];
    assign _6626 = ~ _6625;
    assign _6621 = _1567[4:0];
    assign _6623 = _6621 == _2966;
    assign _6618 = _1567[5:5];
    assign _6620 = _6618 == _3875;
    assign _6624 = _6620 & _6623;
    assign _6627 = _6624 & _6626;
    assign _6628 = _6627 ? _1497 : _6617;
    assign _6629 = _4118 ? _6628 : _6617;
    assign _281 = _6629;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6617 <= _1519;
        else
            _6617 <= _281;
    end
    assign _6640 = _303[1:1];
    assign _6641 = ~ _6640;
    assign _6636 = _1567[4:0];
    assign _6638 = _6636 == _2972;
    assign _6633 = _1567[5:5];
    assign _6635 = _6633 == _3875;
    assign _6639 = _6635 & _6638;
    assign _6642 = _6639 & _6641;
    assign _6643 = _6642 ? _1497 : _6632;
    assign _6644 = _4118 ? _6643 : _6632;
    assign _282 = _6644;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _6632 <= _1519;
        else
            _6632 <= _282;
    end
    assign _6654 = { _6632,
                     _6617,
                     _6602,
                     _6587 };
    assign _6651 = g_crc_0[31:31];
    assign _6652 = _5299 ^ _6651;
    assign _6655 = _6652 ? _6654 : _1486;
    assign _6648 = g_crc_0[30:0];
    assign _6650 = { _6648,
                     _1288 };
    assign _6656 = _6650 ^ _6655;
    assign _6645 = g_crc_0[30:0];
    assign _6647 = { _6645,
                     _1288 };
    assign _6657 = g_data_left_0 ? _6656 : _6647;
    assign _6658 = _1838 ? g_crc_0 : _6657;
    assign _6659 = _1914 ? _6658 : g_crc_0;
    assign _6660 = _1906 ? _6659 : g_crc_0;
    assign _6687 = _1825 ? _6686 : _6660;
    assign _6689 = _3960 ? _6688 : _6687;
    assign _6691 = _3704 ? _1486 : _6689;
    assign _283 = _6691;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_crc_0 <= _1486;
        else
            g_crc_0 <= _283;
    end
    assign _4908 = g_crc_0[31:31];
    assign _4910 = _4908 ^ _4909;
    assign _5298 = g_data_left_0 ? _5297 : _4910;
    assign _5299 = _1838 ? _4005 : _5298;
    assign _6692 = _1914 ? _5299 : g_last_0;
    assign _6693 = _1906 ? _6692 : g_last_0;
    assign _6695 = _1825 ? _6694 : _6693;
    assign _6697 = _3960 ? _3875 : _6695;
    assign _284 = _6697;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_last_0 <= vdd;
        else
            g_last_0 <= _284;
    end
    assign _4004 = ~ g_last_0;
    assign _4001 = _1829 == _1510;
    assign _4005 = _4001 ? _4004 : gnd;
    assign _6699 = _1660 == _1510;
    assign _6700 = _6699 ? _1650 : g_prev_0;
    assign _6701 = _1825 ? _6700 : g_prev_0;
    assign _6703 = _3960 ? _3875 : _6701;
    assign _285 = _6703;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _285;
    end
    assign _3998 = _1650 == g_prev_0;
    assign _6704 = _1752 ? _1650 : _3994;
    assign _6705 = _1825 ? _3994 : _6704;
    assign _286 = _6705;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3994 <= _1288;
        else
            _3994 <= _286;
    end
    assign _3990 = ~ _1752;
    assign _6707 = _1752 ? _3875 : _3988;
    assign _6709 = _1825 ? _1288 : _6707;
    assign _6711 = _3960 ? _1288 : _6709;
    assign _287 = _6711;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _3988 <= _1288;
        else
            _3988 <= _287;
    end
    assign _3984 = ~ _1634;
    assign _3985 = _1662 & _3984;
    assign _3989 = _3985 & _3988;
    assign _3991 = _3989 & _3990;
    assign _3995 = _3991 ? _3994 : _1650;
    assign _3983 = _1660 == _1510;
    assign _3999 = _3983 ? _3998 : _3995;
    assign _4006 = _3999 == _4005;
    assign _4007 = ~ _4006;
    assign _4008 = _1838 & _4007;
    assign _6722 = _4008 ? _6717 : _6721;
    assign _6713 = g_cnt_0 + _7212;
    assign _6714 = g_data_left_0 ? _6713 : g_cnt_0;
    assign _6715 = _1838 ? g_cnt_0 : _6714;
    assign _6716 = _1914 ? _6715 : g_cnt_0;
    assign _6717 = _1906 ? _6716 : g_cnt_0;
    assign _6723 = _1825 ? _6722 : _6717;
    assign _6725 = _3960 ? _1410 : _6723;
    assign _288 = _6725;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_cnt_0 <= _1410;
        else
            g_cnt_0 <= _288;
    end
    assign g_data_left_0 = g_cnt_0 < _1859;
    assign _1907 = _1838 | g_data_left_0;
    assign _1914 = _1907 | _1913;
    assign _6742 = _1914 ? _6741 : g_run_0;
    assign _6743 = _1906 ? _6742 : g_run_0;
    assign _6761 = _1825 ? _6760 : _6743;
    assign _6763 = _3960 ? _1296 : _6761;
    assign _289 = _6763;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_run_0 <= _1296;
        else
            g_run_0 <= _289;
    end
    assign _1837 = g_run_0 == _1836;
    assign _6771 = _303[1:1];
    assign _6772 = ~ _6771;
    assign _6767 = _1567[4:0];
    assign _6769 = _6767 == _2936;
    assign _6764 = _1567[5:5];
    assign _6766 = _6764 == _3875;
    assign _6770 = _6766 & _6769;
    assign _6773 = _6770 & _6772;
    assign _6774 = _6773 ? _1497 : _1828;
    assign _6775 = _4118 ? _6774 : _1828;
    assign _290 = _6775;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1828 <= _1519;
        else
            _1828 <= _290;
    end
    assign _1829 = _1828[1:0];
    assign _1831 = _1829 == _2751;
    assign _1832 = ~ _1831;
    assign _1838 = _1832 & _1837;
    assign _3854 = ~ _1838;
    assign _3855 = _3854 & g_data_left_0;
    assign _3858 = _3855 & _3857;
    assign _1821 = ~ _1815;
    assign _1822 = _1818 & _1821;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1818 <= _1288;
        else
            _1818 <= _1815;
    end
    assign _1819 = ~ _1818;
    assign _1811 = _395[7:7];
    assign _1810 = _395[6:6];
    assign _1809 = _395[5:5];
    assign _1808 = _395[4:4];
    assign _1807 = _395[3:3];
    assign _1806 = _395[2:2];
    assign _1805 = _395[1:1];
    assign _1804 = _395[0:0];
    assign _1803 = _1637[2:0];
    always @* begin
        case (_1803)
        0:
            _1812 = _1804;
        1:
            _1812 = _1805;
        2:
            _1812 = _1806;
        3:
            _1812 = _1807;
        4:
            _1812 = _1808;
        5:
            _1812 = _1809;
        6:
            _1812 = _1810;
        default:
            _1812 = _1811;
        endcase
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1815 <= _1288;
        else
            _1815 <= _1812;
    end
    assign _1820 = _1815 & _1819;
    assign _1802 = _1631[2:2];
    assign _1823 = _1802 ? _1822 : _1820;
    assign _1902 = g_ph_0 == _1410;
    assign _1777 = _1752 & _1776;
    assign _1778 = _1777 & g_hoff_0;
    assign _1899 = ~ _1778;
    assign _1898 = ~ _1772;
    assign _1900 = _1898 & _1899;
    assign _1903 = _1900 & _1902;
    assign _1904 = _1665 ? vdd : _1903;
    assign _1905 = _1634 ? _1823 : _1904;
    assign _1896 = ~ _1632;
    assign _1895 = _1628 | _1894;
    assign _1897 = _1895 & _1896;
    assign _1906 = _1897 & _1905;
    assign _3859 = _1906 & _3858;
    assign _3865 = _3859 & _3864;
    assign _6776 = ~ _1632;
    assign _6777 = _1890 & _6776;
    assign _6778 = _6777 & _3865;
    assign _6782 = _6778 ? _1288 : _6780;
    assign _6302 = _305 == _3624;
    assign _6784 = _6302 ? _1288 : _6782;
    assign _6315 = _305 == _3618;
    assign _6313 = _305 == _3630;
    assign _6316 = _6313 | _6315;
    assign _6317 = _6316 | _2549;
    assign _6786 = _6317 ? _1288 : _6784;
    assign _291 = _6786;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2476 <= _1288;
        else
            _2476 <= _291;
    end
    assign _6788 = _2476 | _6787;
    assign _292 = _6788;
    assign _1891 = ~ _1632;
    assign _6796 = _303[1:1];
    assign _6797 = ~ _6796;
    assign _6792 = _1567[4:0];
    assign _6794 = _6792 == _3068;
    assign _6789 = _1567[5:5];
    assign _6791 = _6789 == _3875;
    assign _6795 = _6791 & _6794;
    assign _6798 = _6795 & _6797;
    assign _6799 = _6798 ? _1497 : _1889;
    assign _6800 = _4118 ? _6799 : _1889;
    assign _293 = _6800;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1889 <= _1519;
        else
            _1889 <= _293;
    end
    assign _1890 = _1889[7:7];
    assign _1892 = _1890 & _1891;
    assign _1893 = _1659 & _1892;
    assign _1894 = _1893 & _292;
    assign _5342 = _1659 & _1657;
    assign _5341 = _1628 | _794;
    assign _5343 = _5341 | _5342;
    assign _5344 = _5343 | _1894;
    assign _5346 = _5344 & _5345;
    assign _6811 = _5346 ? _6810 : g_ph_0;
    assign _6813 = _3960 ? _1410 : _6811;
    assign _294 = _6813;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_ph_0 <= _1410;
        else
            g_ph_0 <= _294;
    end
    assign _1773 = g_ph_0 < _1758;
    assign _1703 = _1695[7:7];
    assign _1702 = _1695[6:6];
    assign _1701 = _1695[5:5];
    assign _1700 = _1695[4:4];
    assign _1699 = _1695[3:3];
    assign _1698 = _1695[2:2];
    assign _1697 = _1695[1:1];
    assign _296 = pins_hn;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1695 <= _1519;
        else
            _1695 <= _296;
    end
    assign _1696 = _1695[0:0];
    always @* begin
        case (_1638)
        0:
            _1704 = _1696;
        1:
            _1704 = _1697;
        2:
            _1704 = _1698;
        3:
            _1704 = _1699;
        4:
            _1704 = _1700;
        5:
            _1704 = _1701;
        6:
            _1704 = _1702;
        default:
            _1704 = _1703;
        endcase
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1707 <= _1288;
        else
            _1707 <= _1704;
    end
    assign _1708 = _1707 == _1650;
    assign _1727 = ~ g_hoff_0;
    assign _1728 = _1727 & _1708;
    assign _1776 = _1728 ? _1775 : _1773;
    assign _1767 = _1732[17:0];
    assign _1765 = _1732[18:18];
    assign _1766 = ~ _1765;
    assign _1768 = { _1766,
                     _1767 };
    assign _1763 = _1760[17:0];
    assign _1754 = _1676[15:1];
    assign _1755 = { _1288,
                     _1754 };
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1758 <= _1410;
        else
            _1758 <= _1755;
    end
    assign _1760 = { gnd,
                     _1758,
                     _1510 };
    assign _1761 = _1760[18:18];
    assign _1762 = ~ _1761;
    assign _1764 = { _1762,
                     _1763 };
    assign _1769 = _1764 < _1768;
    assign _6814 = _1769 | _1776;
    assign _6815 = _1752 & _6814;
    assign _6820 = _6815 ? _6819 : _6818;
    assign _6822 = _3960 ? _1288 : _6820;
    assign _297 = _6822;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_hoff_0 <= _1288;
        else
            g_hoff_0 <= _297;
    end
    assign _1710 = g_hoff_0 & _1709;
    assign _1726 = _1710 ? _1725 : _1724;
    assign _1732 = { _1726,
                     _1731,
                     vdd };
    assign _1733 = _1732[18:18];
    assign _1734 = ~ _1733;
    assign _1736 = { _1734,
                     _1735 };
    assign _1688 = _1685[17:0];
    assign _1681 = { _1296,
                     _1676 };
    assign _6830 = _303[1:1];
    assign _6831 = ~ _6830;
    assign _6826 = _1567[4:0];
    assign _6828 = _6826 == _2906;
    assign _6823 = _1567[5:5];
    assign _6825 = _6823 == _3875;
    assign _6829 = _6825 & _6828;
    assign _6832 = _6829 & _6831;
    assign _6833 = _6832 ? _1497 : _1675;
    assign _6834 = _4118 ? _6833 : _1675;
    assign _298 = _6834;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1675 <= _1519;
        else
            _1675 <= _298;
    end
    assign _6842 = _303[1:1];
    assign _6843 = ~ _6842;
    assign _6838 = _1567[4:0];
    assign _6840 = _6838 == _2912;
    assign _6835 = _1567[5:5];
    assign _6837 = _6835 == _3875;
    assign _6841 = _6837 & _6840;
    assign _6844 = _6841 & _6843;
    assign _6845 = _6844 ? _1497 : _1672;
    assign _6846 = _4118 ? _6845 : _1672;
    assign _299 = _6846;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1672 <= _1519;
        else
            _1672 <= _299;
    end
    assign _1676 = { _1672,
                     _1675 };
    assign _1677 = _1676[15:1];
    assign _1679 = { _2751,
                     _1677,
                     _2751 };
    assign _1682 = _1679 - _1681;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1685 <= _1744;
        else
            _1685 <= _1682;
    end
    assign _1686 = _1685[18:18];
    assign _1687 = ~ _1686;
    assign _1689 = { _1687,
                     _1688 };
    assign _1737 = _1689 < _1736;
    assign _1751 = _1737 & _1750;
    assign _794 = g_mode == _1569;
    assign _1667 = _1628 | _794;
    assign _1666 = _1657 & _1662;
    assign _1668 = _1666 & _1667;
    assign _1752 = _1668 & _1751;
    assign _1770 = _1752 & _1769;
    assign _1772 = _1770 & _1771;
    assign _1798 = _1772 ? _1797 : _1796;
    assign _1660 = _1631[4:3];
    assign _1662 = _1660 == _1511;
    assign _1663 = ~ _1662;
    assign _1664 = _1659 | _1663;
    assign _1656 = ~ _1634;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1653 <= _1288;
        else
            _1653 <= _1650;
    end
    assign _1646 = _395[7:7];
    assign _1645 = _395[6:6];
    assign _1644 = _395[5:5];
    assign _1643 = _395[4:4];
    assign _1642 = _395[3:3];
    assign _1641 = _395[2:2];
    assign _1640 = _395[1:1];
    assign _1639 = _395[0:0];
    assign _6854 = _303[1:1];
    assign _6855 = ~ _6854;
    assign _6850 = _1567[4:0];
    assign _6852 = _6850 == _2930;
    assign _6847 = _1567[5:5];
    assign _6849 = _6847 == _3875;
    assign _6853 = _6849 & _6852;
    assign _6856 = _6853 & _6855;
    assign _6857 = _6856 ? _1497 : _1637;
    assign _6858 = _4118 ? _6857 : _1637;
    assign _300 = _6858;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1637 <= _1519;
        else
            _1637 <= _300;
    end
    assign _1638 = _1637[5:3];
    always @* begin
        case (_1638)
        0:
            _1647 = _1639;
        1:
            _1647 = _1640;
        2:
            _1647 = _1641;
        3:
            _1647 = _1642;
        4:
            _1647 = _1643;
        5:
            _1647 = _1644;
        6:
            _1647 = _1645;
        default:
            _1647 = _1646;
        endcase
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1650 <= _1288;
        else
            _1650 <= _1647;
    end
    assign _1654 = _1650 ^ _1653;
    assign _1655 = _1632 & _1654;
    assign _1657 = _1655 & _1656;
    assign _1665 = _1657 & _1664;
    assign _1801 = _1665 ? _1800 : _1798;
    assign _1634 = _1631[1:1];
    assign _1824 = _1634 ? _1823 : _1801;
    assign _6866 = _303[1:1];
    assign _6867 = ~ _6866;
    assign _6862 = _1567[4:0];
    assign _6864 = _6862 == _2924;
    assign _6859 = _1567[5:5];
    assign _6861 = _6859 == _3875;
    assign _6865 = _6861 & _6864;
    assign _6868 = _6865 & _6867;
    assign _6869 = _6868 ? _1497 : _1631;
    assign _6870 = _4118 ? _6869 : _1631;
    assign _301 = _6870;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1631 <= _1519;
        else
            _1631 <= _301;
    end
    assign _1632 = _1631[0:0];
    assign _1628 = g_mode == _1511;
    assign _1633 = _1628 & _1632;
    assign _1825 = _1633 & _1824;
    assign _6932 = _1825 ? _6931 : _6880;
    assign _1885 = _305 == _3630;
    assign _6934 = _1885 ? _2751 : _6932;
    assign _6568 = _305 == _3636;
    assign _6941 = _6568 ? _6940 : _6934;
    assign _3960 = _305 == _3624;
    assign _6948 = _3960 ? _6947 : _6941;
    assign _3703 = _305 == _3618;
    assign _3704 = _3703 | _2549;
    assign _6950 = _3704 ? _2751 : _6948;
    assign _302 = _6950;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_mode <= _2751;
        else
            g_mode <= _302;
    end
    assign _1659 = g_mode == _1510;
    assign _2472 = _1659 | _1628;
    assign _6951 = { _2472,
                     _2446 };
    assign _303 = _6951;
    assign _6959 = _303[0:0];
    assign _6960 = ~ _6959;
    assign _6955 = _1567[4:0];
    assign _6957 = _6955 == _2924;
    assign _6952 = _1567[5:5];
    assign _6954 = _6952 == _1288;
    assign _6958 = _6954 & _6957;
    assign _6961 = _6958 & _6960;
    assign _6962 = _6961 ? _1497 : _2001;
    assign _4117 = _1481 == _3630;
    assign _4118 = _1480 & _4117;
    assign _6963 = _4118 ? _6962 : _2001;
    assign _304 = _6963;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2001 <= _1519;
        else
            _2001 <= _304;
    end
    assign _2002 = _2001[0:0];
    assign _3904 = ~ _2002;
    assign _3905 = _1998 & _3904;
    assign _3907 = _3905 & _3906;
    assign _3909 = _3907 & _3908;
    assign _3913 = _3909 & _3912;
    assign _3914 = _3913 & _2191;
    assign _3917 = _3914 & _3916;
    assign _6977 = _3917 ? _2751 : _6975;
    assign _7029 = _2192 ? _7028 : _6977;
    assign _2252 = _305 == _3606;
    assign _7031 = _2252 ? _2751 : _7029;
    assign _5853 = _305 == _3612;
    assign _7038 = _5853 ? _7037 : _7031;
    assign _3903 = _305 == _3600;
    assign _7045 = _3903 ? _7044 : _7038;
    assign _2590 = _891[90:88];
    assign _2589 = _885[90:88];
    assign _2588 = _879[90:88];
    assign _2587 = _391[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2587;
        1:
            f_w_tx_pin = _2588;
        2:
            f_w_tx_pin = _2589;
        default:
            f_w_tx_pin = _2590;
        endcase
    end
    assign _2583 = _891[87:87];
    assign _2582 = _885[87:87];
    assign _2581 = _879[87:87];
    assign _2580 = _391[87:87];
    always @* begin
        case (f_winner)
        0:
            _2584 = _2580;
        1:
            _2584 = _2581;
        2:
            _2584 = _2582;
        default:
            _2584 = _2583;
        endcase
    end
    assign _6964 = ~ _2584;
    assign _6965 = _1427 & _6964;
    assign _6967 = _6965 ? f_w_tx_pin : _1296;
    assign _305 = _6967;
    assign _3661 = _305 == _3618;
    assign _3662 = _3661 | _2549;
    assign _7047 = _3662 ? _2751 : _7045;
    assign _306 = _7047;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_mode_0 <= _2751;
        else
            g_mode_0 <= _306;
    end
    assign _1998 = g_mode_0 == _1511;
    assign _2003 = _1998 & _2002;
    assign _2192 = _2003 & _2191;
    assign _2207 = _2192 & _2206;
    assign _2228 = _2207 & g_data_left;
    assign _2241 = _2228 & _2240;
    assign g_rx_push_0 = _2241 & _2246;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            g_push_r_0 <= _1288;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2299 = g_push_r_0 | _2298;
    assign _3654 = _2299 & _3653;
    assign _5145 = _3654 | _3697;
    assign _7049 = _3799 == _2424;
    assign _7050 = _7049 ? _1497 : _1430;
    assign _7051 = _3797 ? _7050 : _1430;
    assign _307 = _7051;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1430 <= _1519;
        else
            _1430 <= _307;
    end
    assign _3655 = _1430[3:3];
    assign _5146 = _3655 & _5145;
    assign _308 = _5146;
    assign _4399 = _308 | _4398;
    assign _4401 = _4399 & _4400;
    assign _7052 = _4401 ^ _6435;
    assign _7058 = _7052 ? _7057 : _309;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7061 <= _2823;
        else
            _7061 <= _7058;
    end
    assign _309 = _7061;
    assign f_tx_empty = _309 == _2823;
    assign _7068 = ~ f_tx_empty;
    assign _7070 = _7068 & f_tx_head_mark;
    assign _7065 = f_a_tx_op == _1511;
    assign _3830 = _479[28:27];
    assign _3828 = _891[95:94];
    assign _3827 = _885[95:94];
    assign _3826 = _879[95:94];
    assign _3825 = _391[95:94];
    always @* begin
        case (f_winner)
        0:
            _3829 = _3825;
        1:
            _3829 = _3826;
        2:
            _3829 = _3827;
        default:
            _3829 = _3828;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3830 : _3829;
    assign _7063 = f_a_tx_op == _1510;
    assign _7066 = _7063 | _7065;
    assign _7067 = f_act_en & _7066;
    assign _7071 = _7067 ? _7070 : f_tx_last;
    assign _310 = _7071;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tx_last <= _1288;
        else
            f_tx_last <= _310;
    end
    assign _1013 = _879[62:62];
    assign _1012 = _1010 == _2429;
    assign _1014 = _1012 & _1013;
    assign _1015 = _1014 & f_tx_last;
    assign _1016 = ~ _1015;
    assign _1010 = _879[61:58];
    always @* begin
        case (_1010)
        0:
            _1017 = _1016;
        1:
            _1017 = _742;
        2:
            _1017 = _746;
        3:
            _1017 = _750;
        4:
            _1017 = f_tx_empty;
        5:
            _1017 = _754;
        6:
            _1017 = f_flag6;
        7:
            _1017 = _775;
        8:
            _1017 = _780;
        9:
            _1017 = _783;
        10:
            _1017 = _786;
        11:
            _1017 = _789;
        12:
            _1017 = _794;
        13:
            _1017 = _797;
        14:
            _1017 = _811;
        default:
            _1017 = _814;
        endcase
    end
    assign _1018 = _1017 ^ _1013;
    assign _1005 = _879[57:42];
    assign _1007 = _1005 == _1285;
    assign _995 = _341[105:90];
    assign _994 = _386[105:90];
    assign _992 = f_beat == _3606;
    assign _993 = f_in_fetch & _992;
    assign _996 = _993 ? _995 : _994;
    assign _997 = { gnd,
                    _996 };
    assign _998 = _997 + _980;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1001 <= _1365;
        else
            _1001 <= _998;
    end
    assign _1002 = _1001 < _927;
    assign _1003 = ~ _1002;
    assign _987 = _879[41:26];
    assign _989 = _987 == _1410;
    assign _980 = { _1344,
                    _979 };
    assign _932 = _341[89:74];
    assign _931 = _386[89:74];
    assign _929 = f_beat == _3606;
    assign _930 = f_in_fetch & _929;
    assign _933 = _930 ? _932 : _931;
    assign _934 = { gnd,
                    _933 };
    assign _981 = _934 + _980;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _984 <= _1365;
        else
            _984 <= _981;
    end
    assign _927 = { gnd,
                    _924 };
    assign _985 = _927 < _984;
    assign _986 = ~ _985;
    assign _990 = _986 | _989;
    assign _1004 = _990 & _1003;
    assign _7092 = { _1303,
                     _7091 };
    assign _7086 = _437 + _7212;
    assign _7082 = _437 == _1285;
    assign _7083 = ~ _7082;
    assign _7084 = f_tick & _7083;
    assign _7087 = _7084 ? _7086 : _437;
    assign _7079 = f_a_rst[2:2];
    assign _7080 = f_act_en & _7079;
    assign _7093 = _7080 ? _7092 : _7087;
    assign _7095 = _2546 ? _1410 : _7093;
    assign _311 = _7095;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _437 <= _1410;
        else
            _437 <= _311;
    end
    assign _1264 = _1234[0:0];
    assign _1266 = _1264 ? _690 : _1296;
    assign _1261 = _1234[1:1];
    assign _1263 = _1261 ? _664 : _1296;
    assign _1267 = _1263 < _1266;
    assign _1268 = _1267 ? _1266 : _1263;
    assign _1256 = _1234[2:2];
    assign _1258 = _1256 ? _636 : _1296;
    assign _1253 = _1234[3:3];
    assign _1255 = _1253 ? _610 : _1296;
    assign _1259 = _1255 < _1258;
    assign _1260 = _1259 ? _1258 : _1255;
    assign _1269 = _1260 < _1268;
    assign _1270 = _1269 ? _1268 : _1260;
    assign _1246 = _1234[4:4];
    assign _1248 = _1246 ? _580 : _1296;
    assign _1243 = _1234[5:5];
    assign _1245 = _1243 ? _554 : _1296;
    assign _1249 = _1245 < _1248;
    assign _1250 = _1249 ? _1248 : _1245;
    assign _1238 = _1234[6:6];
    assign _1240 = _1238 ? _526 : _1296;
    assign _1233 = _341[39:32];
    assign _1232 = _380[39:32];
    assign _1230 = f_beat == _3618;
    assign _1231 = f_in_fetch & _1230;
    assign _1234 = _1231 ? _1233 : _1232;
    assign _1235 = _1234[7:7];
    assign _1237 = _1235 ? _500 : _1296;
    assign _1241 = _1237 < _1240;
    assign _1242 = _1241 ? _1240 : _1237;
    assign _1251 = _1242 < _1250;
    assign _1252 = _1251 ? _1250 : _1242;
    assign _1271 = _1252 < _1270;
    assign _1272 = _1271 ? _1270 : _1252;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_adjage3 <= _1296;
        else
            f_adjage3 <= _1272;
    end
    assign _1128 = _1098[0:0];
    assign _1130 = _1128 ? _690 : _1296;
    assign _1125 = _1098[1:1];
    assign _1127 = _1125 ? _664 : _1296;
    assign _1131 = _1127 < _1130;
    assign _1132 = _1131 ? _1130 : _1127;
    assign _1120 = _1098[2:2];
    assign _1122 = _1120 ? _636 : _1296;
    assign _1117 = _1098[3:3];
    assign _1119 = _1117 ? _610 : _1296;
    assign _1123 = _1119 < _1122;
    assign _1124 = _1123 ? _1122 : _1119;
    assign _1133 = _1124 < _1132;
    assign _1134 = _1133 ? _1132 : _1124;
    assign _1110 = _1098[4:4];
    assign _1112 = _1110 ? _580 : _1296;
    assign _1107 = _1098[5:5];
    assign _1109 = _1107 ? _554 : _1296;
    assign _1113 = _1109 < _1112;
    assign _1114 = _1113 ? _1112 : _1109;
    assign _1102 = _1098[6:6];
    assign _1104 = _1102 ? _526 : _1296;
    assign _1097 = _341[55:48];
    assign _7098 = f_beat == _3612;
    assign _7099 = _7098 ? _341 : _383;
    assign _7096 = _375 == _1510;
    assign _7100 = _7096 ? _7099 : _383;
    assign _312 = _7100;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _383 <= _1585;
        else
            _383 <= _312;
    end
    assign _1096 = _383[55:48];
    assign _1094 = f_beat == _3612;
    assign _1095 = f_in_fetch & _1094;
    assign _1098 = _1095 ? _1097 : _1096;
    assign _1099 = _1098[7:7];
    assign _1101 = _1099 ? _500 : _1296;
    assign _1105 = _1101 < _1104;
    assign _1106 = _1105 ? _1104 : _1101;
    assign _1115 = _1106 < _1114;
    assign _1116 = _1115 ? _1114 : _1106;
    assign _1135 = _1116 < _1134;
    assign _1136 = _1135 ? _1134 : _1116;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_adjage2 <= _1296;
        else
            f_adjage2 <= _1136;
    end
    assign _971 = _941[0:0];
    assign _973 = _971 ? _690 : _1296;
    assign _968 = _941[1:1];
    assign _970 = _968 ? _664 : _1296;
    assign _974 = _970 < _973;
    assign _975 = _974 ? _973 : _970;
    assign _963 = _941[2:2];
    assign _965 = _963 ? _636 : _1296;
    assign _960 = _941[3:3];
    assign _962 = _960 ? _610 : _1296;
    assign _966 = _962 < _965;
    assign _967 = _966 ? _965 : _962;
    assign _976 = _967 < _975;
    assign _977 = _976 ? _975 : _967;
    assign _953 = _941[4:4];
    assign _955 = _953 ? _580 : _1296;
    assign _950 = _941[5:5];
    assign _952 = _950 ? _554 : _1296;
    assign _956 = _952 < _955;
    assign _957 = _956 ? _955 : _952;
    assign _945 = _941[6:6];
    assign _947 = _945 ? _526 : _1296;
    assign _940 = _341[71:64];
    assign _7103 = f_beat == _3606;
    assign _7104 = _7103 ? _341 : _386;
    assign _7101 = _375 == _1510;
    assign _7105 = _7101 ? _7104 : _386;
    assign _313 = _7105;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _386 <= _1585;
        else
            _386 <= _313;
    end
    assign _939 = _386[71:64];
    assign _937 = f_beat == _3606;
    assign _938 = f_in_fetch & _937;
    assign _941 = _938 ? _940 : _939;
    assign _942 = _941[7:7];
    assign _944 = _942 ? _500 : _1296;
    assign _948 = _944 < _947;
    assign _949 = _948 ? _947 : _944;
    assign _958 = _949 < _957;
    assign _959 = _958 ? _957 : _949;
    assign _978 = _959 < _977;
    assign _979 = _978 ? _977 : _959;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_adjage1 <= _1296;
        else
            f_adjage1 <= _979;
    end
    assign _688 = { _2751,
                    f_tick };
    assign _685 = f_tage0 + _3600;
    assign _7107 = _375 == _1511;
    assign _7109 = _7107 ? _1296 : f_tage0;
    assign _7106 = _375 == _1510;
    assign _7110 = _7106 ? _689 : _7109;
    assign _314 = _7110;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage0 <= _1296;
        else
            f_tage0 <= _314;
    end
    assign _680 = f_tage0 == _3636;
    assign _681 = ~ _680;
    assign _675 = f_changed[0:0];
    assign _682 = _675 & _681;
    assign _683 = _682 & f_tick;
    assign _686 = _683 ? _685 : f_tage0;
    assign _672 = f_changed[0:0];
    assign _673 = ~ _672;
    assign _671 = f_chg_now[0:0];
    assign _674 = _671 & _673;
    assign _689 = _674 ? _688 : _686;
    assign _668 = f_changed_all[0:0];
    assign _669 = f_in_fetch & _668;
    assign _690 = _669 ? _689 : _1296;
    assign _666 = _461[0:0];
    assign _691 = _666 ? _690 : _1296;
    assign _662 = { _2751,
                    f_tick };
    assign _659 = f_tage1 + _3600;
    assign _7112 = _375 == _1511;
    assign _7114 = _7112 ? _1296 : f_tage1;
    assign _7111 = _375 == _1510;
    assign _7115 = _7111 ? _663 : _7114;
    assign _315 = _7115;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage1 <= _1296;
        else
            f_tage1 <= _315;
    end
    assign _654 = f_tage1 == _3636;
    assign _655 = ~ _654;
    assign _649 = f_changed[1:1];
    assign _656 = _649 & _655;
    assign _657 = _656 & f_tick;
    assign _660 = _657 ? _659 : f_tage1;
    assign _646 = f_changed[1:1];
    assign _647 = ~ _646;
    assign _645 = f_chg_now[1:1];
    assign _648 = _645 & _647;
    assign _663 = _648 ? _662 : _660;
    assign _642 = f_changed_all[1:1];
    assign _643 = f_in_fetch & _642;
    assign _664 = _643 ? _663 : _1296;
    assign _640 = _461[1:1];
    assign _665 = _640 ? _664 : _1296;
    assign _692 = _665 < _691;
    assign _693 = _692 ? _691 : _665;
    assign _634 = { _2751,
                    f_tick };
    assign _631 = f_tage2 + _3600;
    assign _7117 = _375 == _1511;
    assign _7119 = _7117 ? _1296 : f_tage2;
    assign _7116 = _375 == _1510;
    assign _7120 = _7116 ? _635 : _7119;
    assign _316 = _7120;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage2 <= _1296;
        else
            f_tage2 <= _316;
    end
    assign _626 = f_tage2 == _3636;
    assign _627 = ~ _626;
    assign _621 = f_changed[2:2];
    assign _628 = _621 & _627;
    assign _629 = _628 & f_tick;
    assign _632 = _629 ? _631 : f_tage2;
    assign _618 = f_changed[2:2];
    assign _619 = ~ _618;
    assign _617 = f_chg_now[2:2];
    assign _620 = _617 & _619;
    assign _635 = _620 ? _634 : _632;
    assign _614 = f_changed_all[2:2];
    assign _615 = f_in_fetch & _614;
    assign _636 = _615 ? _635 : _1296;
    assign _612 = _461[2:2];
    assign _637 = _612 ? _636 : _1296;
    assign _608 = { _2751,
                    f_tick };
    assign _605 = f_tage3 + _3600;
    assign _7122 = _375 == _1511;
    assign _7124 = _7122 ? _1296 : f_tage3;
    assign _7121 = _375 == _1510;
    assign _7125 = _7121 ? _609 : _7124;
    assign _317 = _7125;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage3 <= _1296;
        else
            f_tage3 <= _317;
    end
    assign _600 = f_tage3 == _3636;
    assign _601 = ~ _600;
    assign _595 = f_changed[3:3];
    assign _602 = _595 & _601;
    assign _603 = _602 & f_tick;
    assign _606 = _603 ? _605 : f_tage3;
    assign _592 = f_changed[3:3];
    assign _593 = ~ _592;
    assign _591 = f_chg_now[3:3];
    assign _594 = _591 & _593;
    assign _609 = _594 ? _608 : _606;
    assign _588 = f_changed_all[3:3];
    assign _589 = f_in_fetch & _588;
    assign _610 = _589 ? _609 : _1296;
    assign _586 = _461[3:3];
    assign _611 = _586 ? _610 : _1296;
    assign _638 = _611 < _637;
    assign _639 = _638 ? _637 : _611;
    assign _694 = _639 < _693;
    assign _695 = _694 ? _693 : _639;
    assign _578 = { _2751,
                    f_tick };
    assign _575 = f_tage4 + _3600;
    assign _7127 = _375 == _1511;
    assign _7129 = _7127 ? _1296 : f_tage4;
    assign _7126 = _375 == _1510;
    assign _7130 = _7126 ? _579 : _7129;
    assign _318 = _7130;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage4 <= _1296;
        else
            f_tage4 <= _318;
    end
    assign _570 = f_tage4 == _3636;
    assign _571 = ~ _570;
    assign _565 = f_changed[4:4];
    assign _572 = _565 & _571;
    assign _573 = _572 & f_tick;
    assign _576 = _573 ? _575 : f_tage4;
    assign _562 = f_changed[4:4];
    assign _563 = ~ _562;
    assign _561 = f_chg_now[4:4];
    assign _564 = _561 & _563;
    assign _579 = _564 ? _578 : _576;
    assign _558 = f_changed_all[4:4];
    assign _559 = f_in_fetch & _558;
    assign _580 = _559 ? _579 : _1296;
    assign _556 = _461[4:4];
    assign _581 = _556 ? _580 : _1296;
    assign _552 = { _2751,
                    f_tick };
    assign _549 = f_tage5 + _3600;
    assign _7132 = _375 == _1511;
    assign _7134 = _7132 ? _1296 : f_tage5;
    assign _7131 = _375 == _1510;
    assign _7135 = _7131 ? _553 : _7134;
    assign _319 = _7135;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage5 <= _1296;
        else
            f_tage5 <= _319;
    end
    assign _544 = f_tage5 == _3636;
    assign _545 = ~ _544;
    assign _539 = f_changed[5:5];
    assign _546 = _539 & _545;
    assign _547 = _546 & f_tick;
    assign _550 = _547 ? _549 : f_tage5;
    assign _536 = f_changed[5:5];
    assign _537 = ~ _536;
    assign _535 = f_chg_now[5:5];
    assign _538 = _535 & _537;
    assign _553 = _538 ? _552 : _550;
    assign _532 = f_changed_all[5:5];
    assign _533 = f_in_fetch & _532;
    assign _554 = _533 ? _553 : _1296;
    assign _530 = _461[5:5];
    assign _555 = _530 ? _554 : _1296;
    assign _582 = _555 < _581;
    assign _583 = _582 ? _581 : _555;
    assign _524 = { _2751,
                    f_tick };
    assign _521 = f_tage6 + _3600;
    assign _7137 = _375 == _1511;
    assign _7139 = _7137 ? _1296 : f_tage6;
    assign _7136 = _375 == _1510;
    assign _7140 = _7136 ? _525 : _7139;
    assign _320 = _7140;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage6 <= _1296;
        else
            f_tage6 <= _320;
    end
    assign _516 = f_tage6 == _3636;
    assign _517 = ~ _516;
    assign _511 = f_changed[6:6];
    assign _518 = _511 & _517;
    assign _519 = _518 & f_tick;
    assign _522 = _519 ? _521 : f_tage6;
    assign _508 = f_changed[6:6];
    assign _509 = ~ _508;
    assign _507 = f_chg_now[6:6];
    assign _510 = _507 & _509;
    assign _525 = _510 ? _524 : _522;
    assign _504 = f_changed_all[6:6];
    assign _505 = f_in_fetch & _504;
    assign _526 = _505 ? _525 : _1296;
    assign _502 = _461[6:6];
    assign _527 = _502 ? _526 : _1296;
    assign _498 = { _2751,
                    f_tick };
    assign _495 = f_tage7 + _3600;
    assign _7142 = _375 == _1511;
    assign _7144 = _7142 ? _1296 : f_tage7;
    assign _7141 = _375 == _1510;
    assign _7145 = _7141 ? _499 : _7144;
    assign _321 = _7145;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_tage7 <= _1296;
        else
            f_tage7 <= _321;
    end
    assign _476 = f_tage7 == _3636;
    assign _477 = ~ _476;
    assign _471 = f_changed[7:7];
    assign _478 = _471 & _477;
    assign _493 = _478 & f_tick;
    assign _496 = _493 ? _495 : f_tage7;
    assign _468 = f_changed[7:7];
    assign _469 = ~ _468;
    assign _467 = f_chg_now[7:7];
    assign _470 = _467 & _469;
    assign _499 = _470 ? _498 : _496;
    assign _464 = f_changed_all[7:7];
    assign _465 = f_in_fetch & _464;
    assign _500 = _465 ? _499 : _1296;
    assign _460 = _341[87:80];
    assign _7148 = f_beat == _3600;
    assign _7149 = _7148 ? _341 : _389;
    assign _7146 = _375 == _1510;
    assign _7150 = _7146 ? _7149 : _389;
    assign _322 = _7150;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _389 <= _1585;
        else
            _389 <= _322;
    end
    assign _459 = _389[87:80];
    assign _457 = f_beat == _3600;
    assign _458 = f_in_fetch & _457;
    assign _461 = _458 ? _460 : _459;
    assign _462 = _461[7:7];
    assign _501 = _462 ? _500 : _1296;
    assign _528 = _501 < _527;
    assign _529 = _528 ? _527 : _501;
    assign _584 = _529 < _583;
    assign _585 = _584 ? _583 : _529;
    assign _696 = _585 < _695;
    assign _697 = _696 ? _695 : _585;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_adjage0 <= _1296;
        else
            f_adjage0 <= _697;
    end
    always @* begin
        case (f_winner)
        0:
            _7089 = f_adjage0;
        1:
            _7089 = f_adjage1;
        2:
            _7089 = f_adjage2;
        default:
            _7089 = f_adjage3;
        endcase
    end
    assign _7091 = f_entry_now ? _1296 : _7089;
    assign _7165 = { _1303,
                     _7091 };
    assign _7162 = _434 + _7212;
    assign _7158 = _434 == _1285;
    assign _7159 = ~ _7158;
    assign _490 = 9'b111111111;
    assign _491 = _483 == _490;
    assign _488 = 6'b111111;
    assign _487 = _483[5:0];
    assign _489 = _487 == _488;
    assign _7151 = 9'b000000001;
    assign _7152 = _483 + _7151;
    assign _7154 = _2546 ? _4590 : _7152;
    assign _323 = _7154;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _483 <= _4590;
        else
            _483 <= _323;
    end
    assign _484 = _483[2:0];
    assign _486 = _484 == _3636;
    assign _480 = _479[63:62];
    always @* begin
        case (_480)
        0:
            f_tick = vdd;
        1:
            f_tick = _486;
        2:
            f_tick = _489;
        default:
            f_tick = _491;
        endcase
    end
    assign _7160 = f_tick & _7159;
    assign _7163 = _7160 ? _7162 : _434;
    assign _7155 = f_a_rst[1:1];
    assign _7156 = f_act_en & _7155;
    assign _7166 = _7156 ? _7165 : _7163;
    assign _7168 = _2546 ? _1410 : _7166;
    assign _324 = _7168;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _434 <= _1410;
        else
            _434 <= _324;
    end
    assign _923 = _879[25:24];
    always @* begin
        case (_923)
        0:
            _924 = f_clk0;
        1:
            _924 = _434;
        2:
            _924 = _437;
        default:
            _924 = _437;
        endcase
    end
    assign _926 = _924 == _1285;
    assign _1008 = _926 ? _1007 : _1004;
    assign _417 = { f_in_eval,
                    f_in_eval };
    assign _418 = { _417,
                    _417 };
    assign _419 = { _418,
                    _418 };
    assign _891 = _390[511:400];
    assign f_chgmask3 = _891[23:16];
    assign _885 = _390[399:288];
    assign f_chgmask2 = _885[23:16];
    assign f_chgmask0 = _391[23:16];
    always @* begin
        case (f_winner)
        0:
            _7191 = f_chgmask0;
        1:
            _7191 = f_chgmask1;
        2:
            _7191 = f_chgmask2;
        default:
            _7191 = f_chgmask3;
        endcase
    end
    assign _7192 = _1427 ? _7191 : _1519;
    assign _7193 = ~ _7192;
    assign f_watch = _479[57:50];
    assign _7188 = ~ f_watch;
    assign _7189 = f_changed_all & _7188;
    assign _7194 = _7189 & _7193;
    assign _7184 = _1497[0:0];
    assign _7177 = _1567[3:0];
    assign _7179 = _7177 == _2364;
    assign _7174 = _1567[4:4];
    assign _7175 = ~ _7174;
    assign _7172 = _1567[5:5];
    assign _7170 = _1481 == _1296;
    assign _7171 = _1480 & _7170;
    assign _7173 = _7171 & _7172;
    assign _7176 = _7173 & _7175;
    assign _7180 = _7176 & _7179;
    assign _7185 = _7180 ? _7184 : _7183;
    assign _325 = _7185;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7183 <= _1288;
        else
            _7183 <= _325;
    end
    assign _7186 = f_in_eval & _7183;
    assign _7195 = _7186 ? _7194 : _1519;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7198 <= _1519;
        else
            _7198 <= _7195;
    end
    assign f_kept = _7198;
    assign _420 = f_kept & _419;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _414 <= _1519;
        else
            _414 <= _398;
    end
    assign f_chg_now = _398 ^ _414;
    assign _7200 = _375 == _1511;
    assign _7202 = _7200 ? _1519 : f_changed;
    assign _7199 = _375 == _1510;
    assign _7203 = _7199 ? f_changed_all : _7202;
    assign _7205 = _2546 ? _1519 : _7203;
    assign _327 = _7205;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_changed <= _1519;
        else
            f_changed <= _327;
    end
    assign _416 = f_changed | f_chg_now;
    assign f_changed_all = _416 | _420;
    assign _917 = f_changed_all & f_chgmask1;
    assign _919 = _917 == _1519;
    assign _920 = ~ _919;
    assign f_chgmask1 = _879[23:16];
    assign _916 = f_chgmask1 == _1519;
    assign _921 = _916 | _920;
    assign _910 = _879[7:0];
    assign _908 = _879[15:8];
    assign _329 = pins_in;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _395 <= _1519;
        else
            _395 <= _329;
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _398 <= _1519;
        else
            _398 <= _395;
    end
    assign _909 = _398 ^ _908;
    assign _911 = _909 & _910;
    assign _913 = _911 == _1519;
    assign _879 = _390[287:176];
    assign f_valid1 = _879[111:111];
    assign _914 = f_valid1 & _913;
    assign _922 = _914 & _921;
    assign _1009 = _922 & _1008;
    assign _1019 = _1009 & _1018;
    assign _1058 = _1019 & _1057;
    assign _1059 = f_in_eval & _1058;
    assign _1063 = _1059 & _1062;
    assign f_fire1 = _1063 & _906;
    assign _1226 = f_fire1 ? _1510 : _1224;
    assign f_winner = f_fire0 ? _2751 : _1226;
    always @* begin
        case (f_winner)
        0:
            _7076 = _7072;
        1:
            _7076 = _7073;
        2:
            _7076 = _7074;
        default:
            _7076 = _7075;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7077 : _7076;
    assign _7206 = f_a_rst[0:0];
    assign _2551 = f_beat == _3618;
    assign f_in_fetch = _375 == _1510;
    assign f_entry_now = f_in_fetch & _2551;
    assign f_act_en = f_entry_now | _1427;
    assign _7207 = f_act_en & _7206;
    assign _7217 = _7207 ? _7216 : _7214;
    assign _7219 = _2546 ? _1410 : _7217;
    assign _330 = _7219;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_clk0 <= _1410;
        else
            f_clk0 <= _330;
    end
    assign _2787 = _479[33:32];
    always @* begin
        case (_2787)
        0:
            _2788 = f_clk0;
        1:
            _2788 = _434;
        2:
            _2788 = _437;
        default:
            _2788 = _437;
        endcase
    end
    assign _2786 = _479[49:34];
    assign _2789 = _2786 < _2788;
    assign _479 = _390[63:0];
    assign _2784 = _479[31:31];
    assign _2782 = ~ _1427;
    assign _2783 = f_in_eval & _2782;
    assign _2785 = _2783 & _2784;
    assign _2790 = _2785 & _2789;
    assign _2795 = _2790 & _2794;
    assign _2817 = _2795 | f_unexp_now;
    assign f_viol_now = _2817 | f_amb_now;
    assign _7225 = f_viol_now ? _7224 : f_beat;
    assign _7228 = _1427 ? _7227 : _7225;
    assign _7221 = _375 == _1511;
    assign _7229 = _7221 ? _7228 : f_beat;
    assign _7220 = _375 == _1510;
    assign _7232 = _7220 ? _7231 : _7229;
    assign _7234 = _2546 ? _1296 : _7232;
    assign _331 = _7234;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_beat <= _1296;
        else
            f_beat <= _331;
    end
    assign _7237 = f_beat == _3618;
    assign _7238 = _7237 ? _341 : _380;
    assign _7235 = _375 == _1510;
    assign _7239 = _7235 ? _7238 : _380;
    assign _332 = _7239;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _380 <= _1585;
        else
            _380 <= _332;
    end
    assign _390 = { _380,
                    _383,
                    _386,
                    _389 };
    assign _391 = _390[175:64];
    assign f_valid0 = _391[111:111];
    assign _405 = f_valid0 & _404;
    assign _427 = _405 & _426;
    assign _727 = _427 & _726;
    assign _817 = _727 & _816;
    assign _864 = _817 & _863;
    assign f_in_eval = _375 == _1511;
    assign _865 = f_in_eval & _864;
    assign _874 = _865 & _873;
    assign f_fire0 = _874 & _906;
    assign _1316 = f_fire0 | f_fire1;
    assign _1317 = _1316 | f_fire2;
    assign _1427 = _1317 | f_fire3;
    assign _7503 = _1427 ? _7502 : _7500;
    assign _7488 = _375 == _1569;
    assign _7490 = _7488 ? _2751 : _375;
    assign _7486 = _375 == _1511;
    assign _7504 = _7486 ? _7503 : _7490;
    assign _7485 = _375 == _1510;
    assign _7507 = _7485 ? _7506 : _7504;
    assign _7242 = _1497[1:1];
    assign _7241 = _3799 == _2429;
    assign _7243 = _7241 ? _7242 : _1288;
    assign _7244 = _3797 ? _7243 : _1288;
    assign _333 = _7244;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2549 <= _1288;
        else
            _2549 <= _333;
    end
    assign _7509 = _2549 ? _2751 : _7507;
    assign _7247 = _1497[5:0];
    assign _7246 = _3799 == _2414;
    assign _7248 = _7246 ? _7247 : _2542;
    assign _7249 = _3797 ? _7248 : _2542;
    assign _334 = _7249;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2542 <= _2823;
        else
            _2542 <= _334;
    end
    assign _2543 = { gnd,
                     _2542 };
    assign _2544 = _2543 < _1609;
    assign _7252 = _1497[5:0];
    assign _7251 = _3799 == _2419;
    assign _7253 = _7251 ? _7252 : _2537;
    assign _7254 = _3797 ? _7253 : _2537;
    assign _335 = _7254;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2537 <= _2823;
        else
            _2537 <= _335;
    end
    assign gnd = 1'b0;
    assign _2538 = { gnd,
                     _2537 };
    assign _2539 = _2538 < _1609;
    assign _2545 = _2539 & _2544;
    assign _7261 = _7260 ? _1497 : _7257;
    assign _7262 = _3886 ? _7261 : _7257;
    assign _336 = _7262;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7257 <= _1519;
        else
            _7257 <= _336;
    end
    assign _7269 = _7268 ? _1497 : _7265;
    assign _7270 = _3886 ? _7269 : _7265;
    assign _337 = _7270;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7265 <= _1519;
        else
            _7265 <= _337;
    end
    assign _7277 = _7276 ? _1497 : _7273;
    assign _7278 = _3886 ? _7277 : _7273;
    assign _338 = _7278;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7273 <= _1519;
        else
            _7273 <= _338;
    end
    assign _7285 = _7284 ? _1497 : _7281;
    assign _7286 = _3886 ? _7285 : _7281;
    assign _339 = _7286;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7281 <= _1519;
        else
            _7281 <= _339;
    end
    assign _7474 = { _7281,
                     _7273,
                     _7265,
                     _7257 };
    assign _7472 = 32'b11111111111111111111111111111111;
    assign _7401 = 32'b11101101101110001000001100100000;
    assign _7399 = _7393[31:1];
    assign _7400 = { _1288,
                     _7399 };
    assign _7402 = _7400 ^ _7401;
    assign _7396 = _7393[31:1];
    assign _7397 = { _1288,
                     _7396 };
    assign _7389 = _7383[31:1];
    assign _7390 = { _1288,
                     _7389 };
    assign _7392 = _7390 ^ _7401;
    assign _7386 = _7383[31:1];
    assign _7387 = { _1288,
                     _7386 };
    assign _7379 = _7373[31:1];
    assign _7380 = { _1288,
                     _7379 };
    assign _7382 = _7380 ^ _7401;
    assign _7376 = _7373[31:1];
    assign _7377 = { _1288,
                     _7376 };
    assign _7369 = _7363[31:1];
    assign _7370 = { _1288,
                     _7369 };
    assign _7372 = _7370 ^ _7401;
    assign _7366 = _7363[31:1];
    assign _7367 = { _1288,
                     _7366 };
    assign _7359 = _7353[31:1];
    assign _7360 = { _1288,
                     _7359 };
    assign _7362 = _7360 ^ _7401;
    assign _7356 = _7353[31:1];
    assign _7357 = { _1288,
                     _7356 };
    assign _7349 = _7343[31:1];
    assign _7350 = { _1288,
                     _7349 };
    assign _7352 = _7350 ^ _7401;
    assign _7346 = _7343[31:1];
    assign _7347 = { _1288,
                     _7346 };
    assign _7339 = _7333[31:1];
    assign _7340 = { _1288,
                     _7339 };
    assign _7342 = _7340 ^ _7401;
    assign _7336 = _7333[31:1];
    assign _7337 = { _1288,
                     _7336 };
    assign _7329 = _7323[31:1];
    assign _7330 = { _1288,
                     _7329 };
    assign _7332 = _7330 ^ _7401;
    assign _7326 = _7323[31:1];
    assign _7327 = { _1288,
                     _7326 };
    assign _7320 = _341[127:120];
    assign _7319 = _341[119:112];
    assign _7318 = _341[111:104];
    assign _7317 = _341[103:96];
    assign _7316 = _341[95:88];
    assign _7315 = _341[87:80];
    assign _7314 = _341[79:72];
    assign _7313 = _341[71:64];
    assign _7312 = _341[63:56];
    assign _7311 = _341[55:48];
    assign _7310 = _341[47:40];
    assign _7309 = _341[39:32];
    assign _7308 = _341[31:24];
    assign _7307 = _341[23:16];
    assign _7306 = _341[15:8];
    assign _341 = ram_rec_rdata;
    assign _7305 = _341[7:0];
    assign _7302 = f_sw_cnt[3:0];
    assign _7304 = _7302 - _2424;
    always @* begin
        case (_7304)
        0:
            _7321 = _7305;
        1:
            _7321 = _7306;
        2:
            _7321 = _7307;
        3:
            _7321 = _7308;
        4:
            _7321 = _7309;
        5:
            _7321 = _7310;
        6:
            _7321 = _7311;
        7:
            _7321 = _7312;
        8:
            _7321 = _7313;
        9:
            _7321 = _7314;
        10:
            _7321 = _7315;
        11:
            _7321 = _7316;
        12:
            _7321 = _7317;
        13:
            _7321 = _7318;
        14:
            _7321 = _7319;
        default:
            _7321 = _7320;
        endcase
    end
    assign _7322 = { _4023,
                     _7321 };
    assign _7299 = f_sw_cnt == _1303;
    assign _7300 = ~ _7299;
    assign _7404 = _7300 ? _7403 : _7297;
    assign _7297 = _7292 ? _7472 : _7295;
    assign _7405 = f_sweeping ? _7404 : _7297;
    assign _342 = _7405;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7295 <= _7472;
        else
            _7295 <= _342;
    end
    assign _7323 = _7295 ^ _7322;
    assign _7324 = _7323[0:0];
    assign _7333 = _7324 ? _7332 : _7327;
    assign _7334 = _7333[0:0];
    assign _7343 = _7334 ? _7342 : _7337;
    assign _7344 = _7343[0:0];
    assign _7353 = _7344 ? _7352 : _7347;
    assign _7354 = _7353[0:0];
    assign _7363 = _7354 ? _7362 : _7357;
    assign _7364 = _7363[0:0];
    assign _7373 = _7364 ? _7372 : _7367;
    assign _7374 = _7373[0:0];
    assign _7383 = _7374 ? _7382 : _7377;
    assign _7384 = _7383[0:0];
    assign _7393 = _7384 ? _7392 : _7387;
    assign _7394 = _7393[0:0];
    assign _7403 = _7394 ? _7402 : _7397;
    assign _7473 = _7403 ^ _7472;
    assign f_sw_match = _7473 == _7474;
    assign _7476 = f_sw_last ? f_sw_match : _7471;
    assign _7478 = _7459 ? _1288 : _7476;
    assign _1950 = ~ f_sweeping;
    assign _1949 = _1948 & _1547;
    assign f_store_we = _1949 & _1950;
    assign _7466 = f_store_we | _7456;
    assign _7467 = _7466 | f_spec_we;
    assign _7469 = _7467 ? _1288 : f_image_valid;
    assign _7471 = _7292 ? _1288 : _7469;
    assign _1607 = 7'b1000000;
    assign _7418 = _1607 < _7408;
    assign _7412 = _1497[6:0];
    assign _7413 = _7411 ? _7412 : _7408;
    assign _7414 = _3886 ? _7413 : _7408;
    assign _343 = _7414;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7408 <= _1506;
        else
            _7408 <= _343;
    end
    assign _7416 = _7408 == _1506;
    assign _7419 = _7416 | _7418;
    assign _7421 = _7419 ? _1607 : _7408;
    assign _7422 = f_spec_we ? _7421 : _1609;
    assign _344 = _7422;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1609 <= _1607;
        else
            _1609 <= _344;
    end
    assign _1611 = { _1609,
                     _2823 };
    assign _7425 = 13'b0000000000001;
    assign _7426 = f_sw_cnt + _7425;
    assign _7424 = _7292 ? _1303 : f_sw_cnt;
    assign _7427 = f_sweeping ? _7426 : _7424;
    assign _345 = _7427;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_sw_cnt <= _1303;
        else
            f_sw_cnt <= _345;
    end
    assign f_sw_last = f_sw_cnt == _1611;
    assign _7462 = f_sw_last ? _1288 : _7452;
    assign _7409 = _1567[3:0];
    assign _7411 = _7409 == _2359;
    assign _7430 = _7411 ? _3875 : _1288;
    assign _7431 = _3886 ? _7430 : _1288;
    assign _346 = _7431;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _4043 <= _1288;
        else
            _4043 <= _346;
    end
    assign f_spec_we = _4043 & _1547;
    assign _7258 = _1567[3:0];
    assign _7260 = _7258 == _2389;
    assign _7434 = _7260 ? _3875 : _1288;
    assign _7266 = _1567[3:0];
    assign _7268 = _7266 == _2384;
    assign _7436 = _7268 ? _3875 : _7434;
    assign _7274 = _1567[3:0];
    assign _7276 = _7274 == _2379;
    assign _7438 = _7276 ? _3875 : _7436;
    assign _7282 = _1567[3:0];
    assign _7284 = _7282 == _2374;
    assign _7440 = _7284 ? _3875 : _7438;
    assign _3885 = _1567[4:4];
    assign _3882 = _1567[5:5];
    assign _3883 = ~ _3882;
    assign _3880 = _1481 == _1296;
    assign _3881 = _1480 & _3880;
    assign _3884 = _3881 & _3883;
    assign _3886 = _3884 & _3885;
    assign _7441 = _3886 ? _7440 : _1288;
    assign _347 = _7441;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7456 <= _1288;
        else
            _7456 <= _347;
    end
    assign _2505 = _1567[3:0];
    assign _2507 = _2505 == _2353;
    assign _7444 = _2507 ? _3875 : _1288;
    assign _1582 = _1481 == _3600;
    assign _1583 = _1480 & _1582;
    assign _7445 = _1583 ? _7444 : _1288;
    assign _348 = _7445;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1948 <= _1288;
        else
            _1948 <= _348;
    end
    assign _7453 = _2530 | _1948;
    assign _7457 = _7453 | _7456;
    assign _7458 = _7457 | f_spec_we;
    assign _7459 = f_sweeping & _7458;
    assign _7464 = _7459 ? _1288 : _7462;
    assign _7291 = ~ f_sweeping;
    assign _7448 = _1497[4:4];
    assign _7447 = _3799 == _2429;
    assign _7449 = _7447 ? _7448 : _1288;
    assign _7450 = _3797 ? _7449 : _1288;
    assign _349 = _7450;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7289 <= _1288;
        else
            _7289 <= _349;
    end
    assign _7290 = _7289 & _1547;
    assign _7292 = _7290 & _7291;
    assign _7452 = _7292 ? _3875 : f_sweeping;
    assign _7465 = f_sweeping ? _7464 : _7452;
    assign _350 = _7465;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_sweeping <= _1288;
        else
            f_sweeping <= _350;
    end
    assign _7479 = f_sweeping ? _7478 : _7471;
    assign _351 = _7479;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            f_image_valid <= _1288;
        else
            f_image_valid <= _351;
    end
    assign _7482 = _1497[0:0];
    assign _3799 = _1567[3:0];
    assign _7481 = _3799 == _2429;
    assign _7483 = _7481 ? _7482 : _1288;
    assign _3795 = _1567[4:4];
    assign _3796 = ~ _3795;
    assign _3792 = _1567[5:5];
    assign _3793 = ~ _3792;
    assign _3790 = _1481 == _1296;
    assign _1479 = ~ _1478;
    assign _1474 = _1468 & _1473;
    assign _1480 = _1474 & _1479;
    assign _3791 = _1480 & _3790;
    assign _3794 = _3791 & _3793;
    assign _3797 = _3794 & _3796;
    assign _7484 = _3797 ? _7483 : _1288;
    assign _352 = _7484;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _2530 <= _1288;
        else
            _2530 <= _352;
    end
    assign _2534 = _2530 & f_image_valid;
    assign _2546 = _2534 & _2545;
    assign _7511 = _2546 ? _1510 : _7509;
    assign _353 = _7511;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _375 <= _2751;
        else
            _375 <= _353;
    end
    assign _1547 = _375 == _2751;
    assign _2777 = ~ _1547;
    assign _354 = _2777;
    assign _7575 = { _354,
                     _122,
                     _120,
                     _113,
                     _7573,
                     _7574,
                     _110,
                     _109 };
    assign _7572 = _1567[3:0];
    always @* begin
        case (_7572)
        0:
            _7589 = _7575;
        1:
            _7589 = _1430;
        2:
            _7589 = _7577;
        3:
            _7589 = _7579;
        4:
            _7589 = _2636;
        5:
            _7589 = _773;
        6:
            _7589 = _7580;
        7:
            _7589 = _7582;
        8:
            _7589 = _7583;
        9:
            _7589 = _7584;
        10:
            _7589 = _7585;
        11:
            _7589 = _7586;
        12:
            _7589 = _7587;
        13:
            _7589 = _7588;
        14:
            _7589 = _5186;
        default:
            _7589 = _5179;
        endcase
    end
    assign _7571 = _1567[4:4];
    assign _7607 = _7571 ? _7606 : _7589;
    assign _7530 = _1567[15:3];
    assign _7532 = { _7530,
                     _1296 };
    assign _7529 = _1567 + _7212;
    assign _7524 = _1567[2:0];
    assign _7526 = _7524 == _3624;
    assign _7523 = _1481 == _3612;
    assign _7527 = _7523 & _7526;
    assign _7533 = _7527 ? _7532 : _7529;
    assign _7519 = _1567[15:8];
    assign _7520 = { _7519,
                     _1497 };
    assign _7516 = _1567[7:0];
    assign _7517 = { _1497,
                     _7516 };
    assign _7515 = _1471 == _1510;
    assign _7518 = _7515 ? _7517 : _1567;
    assign _7513 = _1471 == _1511;
    assign _7521 = _7513 ? _7520 : _7518;
    assign _7534 = _1473 ? _7533 : _7521;
    assign _7535 = _1468 ? _7534 : _1567;
    assign _355 = _7535;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1567 <= _1410;
        else
            _1567 <= _355;
    end
    assign _7570 = _1567[5:5];
    assign _7630 = _7570 ? _7629 : _7607;
    assign _1481 = _1477[2:0];
    always @* begin
        case (_1481)
        0:
            _7654 = _7630;
        1:
            _7654 = _1519;
        2:
            _7654 = _7637;
        3:
            _7654 = _7647;
        4:
            _7654 = _1519;
        5:
            _7654 = _7650;
        6:
            _7654 = _1519;
        default:
            _7654 = _7653;
        endcase
    end
    assign _357 = mosi;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1493 <= _1288;
        else
            _1493 <= _357;
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1496 <= _1288;
        else
            _1496 <= _1493;
    end
    assign _7536 = _1497[6:0];
    assign _7537 = _1462 ? _7536 : _1490;
    assign _358 = _7537;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1490 <= _1506;
        else
            _1490 <= _358;
    end
    assign _1497 = { _1490,
                     _1496 };
    assign _7543 = _1471 == _2751;
    assign _7544 = _7543 ? _1497 : _1477;
    assign _7545 = _1468 ? _7544 : _1477;
    assign _7547 = _7541 ? _1519 : _7545;
    assign _359 = _7547;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1477 <= _1519;
        else
            _1477 <= _359;
    end
    assign _1478 = _1477[7:7];
    assign _7552 = _1471 + _1510;
    assign _7549 = _1471 == _1569;
    assign _7550 = ~ _7549;
    assign _7553 = _7550 ? _7552 : _1471;
    assign _1467 = _1465 == _3636;
    assign _1468 = _1462 & _1467;
    assign _7554 = _1468 ? _7553 : _1471;
    assign _7556 = _7541 ? _2751 : _7554;
    assign _360 = _7556;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1471 <= _2751;
        else
            _1471 <= _360;
    end
    assign _1473 = _1471 == _1569;
    assign _7568 = _1473 & _1478;
    assign _7655 = _7568 ? _7654 : _1519;
    assign _7565 = _7564[6:0];
    assign _7567 = { _7565,
                     _1288 };
    assign _7558 = _1465 + _3600;
    assign _1461 = ~ _1460;
    assign _1457 = _1450 & _1456;
    assign _1462 = _1457 & _1461;
    assign _7559 = _1462 ? _7558 : _1465;
    assign _7561 = _7541 ? _1296 : _7559;
    assign _361 = _7561;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1465 <= _1296;
        else
            _1465 <= _361;
    end
    assign _4026 = _1465 == _1296;
    assign _7656 = _4026 ? _7655 : _7567;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1460 <= _1288;
        else
            _1460 <= _1456;
    end
    assign _363 = sck;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1453 <= _1288;
        else
            _1453 <= _363;
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1456 <= _1288;
        else
            _1456 <= _1453;
    end
    assign _4019 = ~ _1456;
    assign _4020 = _1450 & _4019;
    assign _4021 = _4020 & _1460;
    assign _7657 = _4021 ? _7656 : _7564;
    assign _7540 = ~ _1449;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7539 <= vdd;
        else
            _7539 <= _1449;
    end
    assign _7541 = _7539 & _7540;
    assign _7661 = _7541 ? _7660 : _7657;
    assign _364 = _7661;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _7564 <= _1519;
        else
            _7564 <= _364;
    end
    assign _7662 = _7564[7:7];
    assign vdd = 1'b1;
    assign _366 = clear;
    assign _368 = clock;
    assign _370 = cs_n;
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1447 <= vdd;
        else
            _1447 <= _370;
    end
    always @(posedge _368 or posedge _366) begin
        if (_366)
            _1449 <= vdd;
        else
            _1449 <= _1447;
    end
    assign _1450 = ~ _1449;
    assign _7663 = _1450 & _7662;
    assign miso = _7663;
    assign irq = _2850;
    assign viol = _2821;
    assign entry = f_in_fetch;
    assign dbg = _2816;
    assign pins_out = _2764;
    assign pins_oe = _2729;
    assign ram_rec_addr = _2527;
    assign ram_rec_re = _2501;
    assign ram_rec_we = _2435;
    assign ram_rec_wdata = _2434;
    assign ram_cov_addr = _1580;
    assign ram_cov_re = _1561;
    assign ram_cov_we = _1558;
    assign ram_cov_wdata = _1542;

endmodule
