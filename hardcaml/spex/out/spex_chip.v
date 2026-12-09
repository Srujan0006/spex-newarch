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

    wire [11:0] _1491;
    wire _1488;
    wire _1489;
    wire [11:0] _1490;
    wire _1492;
    wire [11:0] _1493;
    wire [11:0] _1494;
    wire [11:0] _1480;
    wire [11:0] _1273;
    wire [11:0] _1270;
    wire [12:0] _1267;
    wire [9:0] _1264;
    wire [12:0] _1265;
    wire [12:0] _1266;
    wire [2:0] _1260;
    reg [2:0] _1240;
    wire [2:0] _1;
    reg [2:0] _1261;
    wire [12:0] _1262;
    wire [12:0] _1247;
    wire [12:0] _1246;
    wire [15:0] _1241;
    wire _1245;
    wire [12:0] _1248;
    wire [12:0] _2;
    reg [12:0] _1257;
    wire _1263;
    wire [12:0] _1268;
    wire [12:0] _1254;
    wire _1269;
    wire [11:0] _1272;
    wire _1252;
    wire [15:0] _1249;
    wire _1250;
    wire _3;
    reg _1253;
    wire [11:0] _1274;
    wire [11:0] _4;
    reg [11:0] _1481;
    wire [11:0] _1277;
    reg [1:0] _1243;
    reg [15:0] _1244;
    wire [15:0] _1275;
    wire _1276;
    wire [11:0] _1279;
    wire [11:0] _5;
    reg [11:0] _1478;
    wire _1482;
    wire _1483;
    wire [11:0] _1484;
    wire [11:0] _1475;
    wire _1485;
    wire [11:0] _1486;
    wire [7:0] _1473;
    wire _1474;
    wire [11:0] _1487;
    wire [7:0] _1471;
    wire [7:0] _1470;
    wire [1:0] _1465;
    wire [1:0] _1464;
    wire _1398;
    wire _1390;
    wire _1399;
    wire _6;
    reg _1463;
    wire [1:0] _1466;
    wire [6:0] _1460;
    wire [8:0] _1467;
    wire [7:0] _1458;
    wire [8:0] _1459;
    wire [8:0] _1468;
    wire _1469;
    wire [7:0] _1472;
    wire [31:0] _1495;
    wire [31:0] _1440;
    wire [23:0] _1452;
    wire [31:0] _1453;
    wire [31:0] _1454;
    wire [31:0] _7;
    reg [31:0] _1441;
    wire [31:0] _1496;
    wire _1512;
    wire _1510;
    wire _1505;
    wire _1503;
    wire _1502;
    wire _1504;
    wire _1506;
    wire f_host_cov_we;
    wire _1514;
    wire _1513;
    wire _1515;
    wire [7:0] _11;
    reg [7:0] _1533;
    wire [7:0] _1525;
    wire [7:0] _1526;
    wire [7:0] _1527;
    wire [7:0] _12;
    reg [7:0] _1518;
    wire [7:0] _1528;
    wire [7:0] _1529;
    wire [7:0] _1530;
    wire [7:0] _1534;
    wire [127:0] _1539;
    wire [119:0] _1541;
    wire [127:0] _1542;
    wire [127:0] _1543;
    wire [127:0] _14;
    reg [127:0] _1540;
    wire [7:0] _2393;
    wire [3:0] _2391;
    wire [3:0] _2390;
    wire _2392;
    wire [7:0] _2394;
    wire [7:0] _2388;
    wire [3:0] _2386;
    wire [3:0] _2385;
    wire _2387;
    wire [7:0] _2389;
    wire [7:0] _2383;
    wire [3:0] _2381;
    wire [3:0] _2380;
    wire _2382;
    wire [7:0] _2384;
    wire [7:0] _2378;
    wire [3:0] _2376;
    wire [3:0] _2375;
    wire _2377;
    wire [7:0] _2379;
    wire [7:0] _2373;
    wire [3:0] _2371;
    wire [3:0] _2370;
    wire _2372;
    wire [7:0] _2374;
    wire [7:0] _2368;
    wire [3:0] _2366;
    wire [3:0] _2365;
    wire _2367;
    wire [7:0] _2369;
    wire [7:0] _2363;
    wire [3:0] _2361;
    wire [3:0] _2360;
    wire _2362;
    wire [7:0] _2364;
    wire [7:0] _2358;
    wire [3:0] _2356;
    wire [3:0] _2355;
    wire _2357;
    wire [7:0] _2359;
    wire [7:0] _2353;
    wire [3:0] _2351;
    wire [3:0] _2350;
    wire _2352;
    wire [7:0] _2354;
    wire [7:0] _2348;
    wire [3:0] _2346;
    wire [3:0] _2345;
    wire _2347;
    wire [7:0] _2349;
    wire [7:0] _2343;
    wire [3:0] _2341;
    wire [3:0] _2340;
    wire _2342;
    wire [7:0] _2344;
    wire [7:0] _2338;
    wire [3:0] _2336;
    wire [3:0] _2335;
    wire _2337;
    wire [7:0] _2339;
    wire [7:0] _2333;
    wire [3:0] _2331;
    wire [3:0] _2330;
    wire _2332;
    wire [7:0] _2334;
    wire [7:0] _2328;
    wire [3:0] _2326;
    wire [3:0] _2325;
    wire _2327;
    wire [7:0] _2329;
    wire [7:0] _2323;
    wire [3:0] _2321;
    wire [3:0] _2320;
    wire _2322;
    wire [7:0] _2324;
    wire [7:0] _1550;
    wire [7:0] _15;
    reg [7:0] _1549;
    wire [7:0] _1577;
    wire [7:0] _16;
    reg [7:0] _1576;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1951;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2303;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2318;
    wire [7:0] _2317;
    wire [3:0] _2315;
    wire [3:0] _2314;
    wire _2316;
    wire [7:0] _2319;
    wire [127:0] _2395;
    wire [127:0] _2396;
    wire _2397;
    wire _2451;
    wire _2462;
    wire _2398;
    wire _2463;
    wire [1:0] _2487;
    wire [7:0] _2488;
    wire [7:0] _2485;
    wire [7:0] _2470;
    wire [7:0] _2471;
    wire [7:0] _2472;
    wire [7:0] _24;
    reg [7:0] _2466;
    wire [7:0] _2480;
    wire [7:0] _2481;
    wire [7:0] _2486;
    wire [7:0] _2489;
    wire [7:0] _2689;
    wire [7:0] _2690;
    wire [7:0] _2537;
    wire [7:0] _2535;
    wire [7:0] _2534;
    wire [7:0] _2533;
    wire [7:0] _2532;
    reg [7:0] _2536;
    wire [7:0] _2538;
    wire [7:0] _2539;
    wire [7:0] _2530;
    wire [7:0] _2531;
    wire [7:0] _2540;
    wire [7:0] _2590;
    wire [7:0] _2591;
    wire [7:0] _2593;
    wire [7:0] _2595;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2691;
    wire [7:0] _2725;
    wire _2686;
    wire _2685;
    wire _2683;
    wire _2684;
    wire _2682;
    wire _2681;
    wire _2680;
    wire [2:0] _2679;
    reg _2687;
    wire _2677;
    wire _2676;
    wire _2674;
    wire _2675;
    wire _2673;
    wire _2672;
    wire _2671;
    wire [2:0] _2670;
    reg _2678;
    wire _2668;
    wire _2667;
    wire _2665;
    wire _2666;
    wire _2664;
    wire _2663;
    wire _2662;
    wire [2:0] _2661;
    reg _2669;
    wire _2659;
    wire _2658;
    wire _2656;
    wire _2657;
    wire _2655;
    wire _2654;
    wire _2653;
    wire [2:0] _2652;
    reg _2660;
    wire _2650;
    wire _2649;
    wire _2647;
    wire _2648;
    wire _2646;
    wire _2645;
    wire _2644;
    wire [2:0] _2643;
    reg _2651;
    wire _2641;
    wire _2640;
    wire _2638;
    wire _2639;
    wire _2637;
    wire _2636;
    wire _2635;
    wire [2:0] _2634;
    reg _2642;
    wire _2632;
    wire _2631;
    wire _2629;
    wire _2630;
    wire _2628;
    wire _2627;
    wire _2626;
    wire [2:0] _2625;
    reg _2633;
    wire _2623;
    wire _2622;
    wire _2618;
    wire _2619;
    wire _2617;
    wire _2616;
    wire [3:0] _2716;
    wire [7:0] _2718;
    wire [1:0] _2713;
    wire [5:0] _2712;
    wire [7:0] _2714;
    wire [6:0] _2708;
    wire [7:0] _2710;
    wire _2707;
    wire [7:0] _2711;
    wire _2706;
    wire [7:0] _2715;
    wire _2705;
    wire [7:0] _2719;
    wire [7:0] _2720;
    wire [3:0] _2585;
    wire [7:0] _2587;
    wire [5:0] _2581;
    wire [7:0] _2583;
    wire [6:0] _2577;
    wire [7:0] _2579;
    wire [7:0] _2574;
    wire [7:0] _2573;
    wire [7:0] _2572;
    reg [7:0] _2576;
    wire _2556;
    wire [7:0] _2580;
    wire _2555;
    wire [7:0] _2584;
    wire _2554;
    wire [7:0] _2588;
    wire _2541;
    wire f_a_tx_en;
    wire [7:0] _2589;
    wire [7:0] _2703;
    wire [7:0] _2699;
    wire [7:0] _2697;
    wire [7:0] _2696;
    wire [7:0] _2695;
    wire [7:0] _2694;
    reg [7:0] _2698;
    wire [7:0] _2700;
    wire [7:0] _2701;
    wire [7:0] _2528;
    wire [7:0] _2526;
    wire [7:0] _2525;
    wire [7:0] _2524;
    wire [7:0] _2523;
    reg [7:0] _2527;
    wire [7:0] f_a_mask;
    wire [7:0] _2692;
    wire [7:0] _2693;
    wire [7:0] _2702;
    wire [7:0] _2704;
    wire [7:0] _2721;
    wire _2517;
    wire f_drive;
    wire _2519;
    wire [7:0] _2722;
    wire [7:0] _2724;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2613;
    wire [23:0] _2608;
    wire [2:0] _2609;
    reg _2624;
    wire [7:0] _2688;
    wire [7:0] _2726;
    reg [1:0] _2770;
    wire [3:0] _2777;
    reg _2736;
    wire [3:0] _2743;
    reg [1:0] _2732;
    wire [1:0] _2729;
    wire [3:0] _2733;
    wire [3:0] _2728;
    wire [1:0] _2727;
    reg [3:0] _2778;
    reg _2783;
    wire _7589;
    wire _7588;
    wire [7:0] _7590;
    wire [7:0] _2839;
    wire [7:0] _34;
    reg [7:0] _2818;
    wire [7:0] _35;
    wire [7:0] _7583;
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
    wire _3031;
    wire _3032;
    reg [7:0] _3033;
    wire [4:0] _3024;
    wire _3025;
    wire _3026;
    reg [7:0] _3027;
    wire [4:0] _3018;
    wire _3019;
    wire _3020;
    reg [7:0] _3021;
    wire [4:0] _3012;
    wire _3013;
    wire _3014;
    reg [7:0] _3015;
    wire [4:0] _3006;
    wire _3007;
    wire _3008;
    reg [7:0] _3009;
    wire [4:0] _3000;
    wire _3001;
    wire _3002;
    reg [7:0] _3003;
    wire [4:0] _2994;
    wire _2995;
    wire _2996;
    reg [7:0] _2997;
    wire [4:0] _2988;
    wire _2989;
    wire _2990;
    reg [7:0] _2991;
    wire [4:0] _2982;
    wire _2983;
    wire _2984;
    reg [7:0] _2985;
    wire [4:0] _2976;
    wire _2977;
    wire _2978;
    reg [7:0] _2979;
    wire [4:0] _2970;
    wire _2971;
    wire _2972;
    reg [7:0] _2973;
    wire [4:0] _2964;
    wire _2965;
    wire _2966;
    reg [7:0] _2967;
    wire [4:0] _2958;
    wire _2959;
    wire _2960;
    reg [7:0] _2961;
    wire [4:0] _2952;
    wire _2953;
    wire _2954;
    reg [7:0] _2955;
    wire [4:0] _2946;
    wire _2947;
    wire _2948;
    reg [7:0] _2949;
    wire [4:0] _2940;
    wire _2941;
    wire _2942;
    reg [7:0] _2943;
    wire [4:0] _2934;
    wire _2935;
    wire _2936;
    reg [7:0] _2937;
    wire [4:0] _2928;
    wire _2929;
    wire _2930;
    reg [7:0] _2931;
    wire [4:0] _2922;
    wire _2923;
    wire _2924;
    reg [7:0] _2925;
    wire [4:0] _2916;
    wire _2917;
    wire _2918;
    reg [7:0] _2919;
    wire [4:0] _2910;
    wire _2911;
    wire _2912;
    reg [7:0] _2913;
    wire [4:0] _2904;
    wire _2905;
    wire _2906;
    reg [7:0] _2907;
    wire [4:0] _2898;
    wire _2899;
    wire _2900;
    reg [7:0] _2901;
    wire [4:0] _2892;
    wire _2893;
    wire _2894;
    reg [7:0] _2895;
    wire [4:0] _2886;
    wire _2887;
    wire _2888;
    reg [7:0] _2889;
    wire [4:0] _2880;
    wire _2881;
    wire _2882;
    reg [7:0] _2883;
    wire [4:0] _2874;
    wire _2875;
    wire _2876;
    reg [7:0] _2877;
    wire [4:0] _2868;
    wire [4:0] _2850;
    wire [4:0] _2851;
    wire [4:0] _2845;
    wire [4:0] _2846;
    wire [4:0] _2852;
    reg [4:0] _2855;
    wire [4:0] _36;
    wire _2869;
    wire _2870;
    reg [7:0] _2871;
    wire [4:0] _2864;
    wire [4:0] _2865;
    wire [4:0] _37;
    reg [4:0] _2849;
    reg [7:0] _3058;
    wire [7:0] _38;
    wire [7:0] _7580;
    wire [7:0] _7574;
    wire [7:0] _7573;
    wire [7:0] _7572;
    wire [7:0] _7571;
    wire [7:0] _7570;
    wire [2:0] _3597;
    wire _3598;
    wire _3599;
    wire [47:0] _3596;
    reg [47:0] _3600;
    wire [2:0] _3591;
    wire _3592;
    wire _3593;
    reg [47:0] _3594;
    wire [2:0] _3585;
    wire _3586;
    wire _3587;
    reg [47:0] _3588;
    wire [2:0] _3579;
    wire _3580;
    wire _3581;
    reg [47:0] _3582;
    wire [2:0] _3573;
    wire _3574;
    wire _3575;
    reg [47:0] _3576;
    wire [2:0] _3567;
    wire _3568;
    wire _3569;
    reg [47:0] _3570;
    wire [2:0] _3561;
    wire _3562;
    wire _3563;
    reg [47:0] _3564;
    wire [2:0] _3067;
    wire [2:0] _3068;
    wire [2:0] _39;
    reg [2:0] _3065;
    wire _3556;
    wire _3557;
    wire [1:0] _2765;
    wire [1:0] _2767;
    wire [2:0] _3536;
    wire [28:0] _3076;
    wire [28:0] _3075;
    wire [28:0] _3078;
    wire [28:0] _3079;
    wire [2:0] _3072;
    wire _3074;
    wire [28:0] _3080;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3534;
    wire [2:0] _3098;
    wire _3094;
    wire _3095;
    wire _3092;
    wire _3096;
    wire [2:0] _3099;
    wire _3089;
    wire _3090;
    wire _3087;
    wire _3086;
    wire _3088;
    wire _3091;
    wire [2:0] _3101;
    wire _3082;
    wire [2:0] _3102;
    wire [2:0] _41;
    reg [2:0] _3085;
    wire _3525;
    wire [2:0] _3527;
    wire [2:0] _3119;
    wire _3115;
    wire _3116;
    wire _3113;
    wire _3117;
    wire [2:0] _3120;
    wire _3110;
    wire _3111;
    wire _3108;
    wire _3107;
    wire _3109;
    wire _3112;
    wire [2:0] _3122;
    wire _3103;
    wire [2:0] _3123;
    wire [2:0] _42;
    reg [2:0] _3106;
    wire _3522;
    wire [2:0] _3524;
    wire [2:0] _3528;
    wire [2:0] _3140;
    wire _3136;
    wire _3137;
    wire _3134;
    wire _3138;
    wire [2:0] _3141;
    wire _3131;
    wire _3132;
    wire _3129;
    wire _3128;
    wire _3130;
    wire _3133;
    wire [2:0] _3143;
    wire _3124;
    wire [2:0] _3144;
    wire [2:0] _43;
    reg [2:0] _3127;
    wire _3518;
    wire [2:0] _3520;
    wire [2:0] _3161;
    wire _3157;
    wire _3158;
    wire _3155;
    wire _3159;
    wire [2:0] _3162;
    wire _3152;
    wire _3153;
    wire _3150;
    wire _3149;
    wire _3151;
    wire _3154;
    wire [2:0] _3164;
    wire _3145;
    wire [2:0] _3165;
    wire [2:0] _44;
    reg [2:0] _3148;
    wire _3515;
    wire [2:0] _3517;
    wire [2:0] _3521;
    wire [2:0] _3529;
    wire [2:0] _3182;
    wire _3178;
    wire _3179;
    wire _3176;
    wire _3180;
    wire [2:0] _3183;
    wire _3173;
    wire _3174;
    wire _3171;
    wire _3170;
    wire _3172;
    wire _3175;
    wire [2:0] _3185;
    wire _3166;
    wire [2:0] _3186;
    wire [2:0] _45;
    reg [2:0] _3169;
    wire _3510;
    wire [2:0] _3512;
    wire [2:0] _3203;
    wire _3199;
    wire _3200;
    wire _3197;
    wire _3201;
    wire [2:0] _3204;
    wire _3194;
    wire _3195;
    wire _3192;
    wire _3191;
    wire _3193;
    wire _3196;
    wire [2:0] _3206;
    wire _3187;
    wire [2:0] _3207;
    wire [2:0] _46;
    reg [2:0] _3190;
    wire _3507;
    wire [2:0] _3509;
    wire [2:0] _3513;
    wire [2:0] _3224;
    wire _3220;
    wire _3221;
    wire _3218;
    wire _3222;
    wire [2:0] _3225;
    wire _3215;
    wire _3216;
    wire _3213;
    wire _3212;
    wire _3214;
    wire _3217;
    wire [2:0] _3227;
    wire _3208;
    wire [2:0] _3228;
    wire [2:0] _47;
    reg [2:0] _3211;
    wire _3503;
    wire [2:0] _3505;
    wire [2:0] _3245;
    wire _3241;
    wire _3242;
    wire _3239;
    wire _3243;
    wire [2:0] _3246;
    wire _3236;
    wire _3237;
    wire _3234;
    wire _3233;
    wire _3235;
    wire _3238;
    wire [2:0] _3248;
    wire _3229;
    wire [2:0] _3249;
    wire [2:0] _48;
    reg [2:0] _3232;
    wire _3500;
    wire [2:0] _3502;
    wire [2:0] _3506;
    wire [2:0] _3514;
    wire [2:0] _3530;
    wire _3495;
    wire _3494;
    wire _3496;
    wire _3492;
    wire _3491;
    wire _3493;
    wire _3497;
    wire _3488;
    wire _3487;
    wire _3489;
    wire _3485;
    wire _3484;
    wire _3486;
    wire _3490;
    wire _3498;
    wire [2:0] _3531;
    wire [2:0] _3268;
    wire _3264;
    wire _3265;
    wire _3262;
    wire _3266;
    wire [2:0] _3269;
    wire _3259;
    wire _3260;
    wire _3258;
    wire _3261;
    wire [2:0] _3271;
    wire _3252;
    wire [2:0] _3257;
    wire _3250;
    wire [2:0] _3272;
    wire [2:0] _49;
    reg [2:0] _3255;
    wire _3473;
    wire _3472;
    wire _3474;
    wire [2:0] _3476;
    wire [2:0] _3290;
    wire _3286;
    wire _3287;
    wire _3284;
    wire _3288;
    wire [2:0] _3291;
    wire _3281;
    wire _3282;
    wire _3280;
    wire _3283;
    wire [2:0] _3293;
    wire _3274;
    wire [2:0] _3279;
    wire _3273;
    wire [2:0] _3294;
    wire [2:0] _50;
    reg [2:0] _3277;
    wire _3468;
    wire _3467;
    wire _3469;
    wire [2:0] _3471;
    wire _3477;
    wire [2:0] _3478;
    wire [2:0] _3312;
    wire _3308;
    wire _3309;
    wire _3306;
    wire _3310;
    wire [2:0] _3313;
    wire _3303;
    wire _3304;
    wire _3302;
    wire _3305;
    wire [2:0] _3315;
    wire _3296;
    wire [2:0] _3301;
    wire _3295;
    wire [2:0] _3316;
    wire [2:0] _51;
    reg [2:0] _3299;
    wire _3461;
    wire _3460;
    wire _3462;
    wire [2:0] _3464;
    wire [2:0] _3334;
    wire _3330;
    wire _3331;
    wire _3328;
    wire _3332;
    wire [2:0] _3335;
    wire _3325;
    wire _3326;
    wire _3324;
    wire _3327;
    wire [2:0] _3337;
    wire _3318;
    wire [2:0] _3323;
    wire _3317;
    wire [2:0] _3338;
    wire [2:0] _52;
    reg [2:0] _3321;
    wire _3456;
    wire _3455;
    wire _3457;
    wire [2:0] _3459;
    wire _3465;
    wire [2:0] _3466;
    wire _3479;
    wire [2:0] _3480;
    wire [2:0] _3356;
    wire _3352;
    wire _3353;
    wire _3350;
    wire _3354;
    wire [2:0] _3357;
    wire _3347;
    wire _3348;
    wire _3346;
    wire _3349;
    wire [2:0] _3359;
    wire _3340;
    wire [2:0] _3345;
    wire _3339;
    wire [2:0] _3360;
    wire [2:0] _53;
    reg [2:0] _3343;
    wire _3447;
    wire _3446;
    wire _3448;
    wire [2:0] _3450;
    wire [2:0] _3378;
    wire _3374;
    wire _3375;
    wire _3372;
    wire _3376;
    wire [2:0] _3379;
    wire _3369;
    wire _3370;
    wire _3368;
    wire _3371;
    wire [2:0] _3381;
    wire _3362;
    wire [2:0] _3367;
    wire _3361;
    wire [2:0] _3382;
    wire [2:0] _54;
    reg [2:0] _3365;
    wire _3442;
    wire _3441;
    wire _3443;
    wire [2:0] _3445;
    wire _3451;
    wire [2:0] _3452;
    wire [2:0] _3400;
    wire _3396;
    wire _3397;
    wire _3394;
    wire _3398;
    wire [2:0] _3401;
    wire _3391;
    wire _3392;
    wire _3390;
    wire _3393;
    wire [2:0] _3403;
    wire _3384;
    wire [2:0] _3389;
    wire _3383;
    wire [2:0] _3404;
    wire [2:0] _55;
    reg [2:0] _3387;
    wire _3435;
    wire _3434;
    wire _3436;
    wire [2:0] _3438;
    wire [2:0] _3422;
    wire _3418;
    wire _3419;
    wire _3416;
    wire _3420;
    wire [2:0] _3423;
    wire _3413;
    wire _3414;
    wire _3412;
    wire _3415;
    wire [2:0] _3425;
    wire _3406;
    wire [2:0] _3411;
    wire _3405;
    wire [2:0] _3426;
    wire [2:0] _56;
    reg [2:0] _3409;
    wire _3430;
    wire _3429;
    wire _3431;
    wire [2:0] _3433;
    wire _3439;
    wire [2:0] _3440;
    wire _3453;
    wire [2:0] _3454;
    wire _3481;
    wire [2:0] _3482;
    wire [2:0] _3483;
    wire [2:0] _3532;
    wire [2:0] _3427;
    wire _3533;
    wire [28:0] _3535;
    wire [31:0] _3537;
    wire [47:0] _3538;
    reg [47:0] _3541;
    wire [47:0] _57;
    reg [47:0] _3558;
    wire [2:0] _3551;
    wire [2:0] _3552;
    wire [2:0] _58;
    reg [2:0] _3549;
    reg [47:0] _3601;
    wire [47:0] _59;
    wire [7:0] _7569;
    wire [2:0] _7568;
    reg [7:0] _7575;
    wire [7:0] _7577;
    wire [7:0] _7566;
    wire [7:0] _7565;
    wire [7:0] _7564;
    wire [31:0] _61;
    wire _3602;
    wire _3603;
    wire [31:0] _3605;
    wire [31:0] _62;
    wire [7:0] _7563;
    wire [1:0] _7562;
    reg [7:0] _7567;
    wire [7:0] _7557;
    wire [7:0] _7555;
    wire [15:0] _63;
    wire [7:0] _7554;
    wire [7:0] _64;
    wire [3:0] _7552;
    wire [7:0] _7553;
    wire [7:0] _7550;
    wire [3:0] _7548;
    wire [7:0] _7549;
    wire [23:0] _3609;
    wire [23:0] _65;
    wire [7:0] _7546;
    wire [7:0] _7545;
    wire [7:0] _7544;
    wire [7:0] _7543;
    wire [7:0] _7542;
    wire [7:0] _3645;
    wire _3641;
    wire _3642;
    wire _3633;
    wire _3630;
    wire _3631;
    wire _3627;
    wire _3624;
    wire _3625;
    wire _3626;
    wire _3628;
    wire _3632;
    wire _3634;
    wire _3620;
    wire _3635;
    wire _3636;
    wire _3643;
    wire [7:0] _3646;
    wire [7:0] _3648;
    wire [7:0] _66;
    reg [7:0] _3639;
    wire [7:0] _3687;
    wire _3683;
    wire _3684;
    wire _3675;
    wire _3672;
    wire _3673;
    wire _3669;
    wire _3666;
    wire _3667;
    wire _3668;
    wire _3670;
    wire _3674;
    wire _3676;
    wire _3619;
    wire _3661;
    wire _3662;
    wire _3677;
    wire _3678;
    wire _3685;
    wire [7:0] _3688;
    wire [7:0] _3690;
    wire [7:0] _67;
    reg [7:0] _3681;
    wire [7:0] _3733;
    wire _3729;
    wire _3730;
    wire _3723;
    wire _3724;
    wire _3731;
    wire [7:0] _3734;
    wire [7:0] _3736;
    wire [7:0] _68;
    reg [7:0] _3727;
    wire [7:0] _3746;
    wire _3742;
    wire _3743;
    wire _3744;
    wire [7:0] _3747;
    wire [7:0] _3749;
    wire [7:0] _69;
    reg [7:0] _3740;
    wire [7:0] _3778;
    wire _3774;
    wire _3775;
    wire _3776;
    wire [7:0] _3779;
    wire _3763;
    wire _3762;
    wire _3764;
    wire _3765;
    wire _70;
    reg _3612;
    wire [7:0] _3781;
    wire [7:0] _71;
    reg [7:0] _3772;
    wire [39:0] _3782;
    wire [39:0] _72;
    wire [7:0] _7541;
    wire [3:0] _7540;
    reg [7:0] _7559;
    wire [7:0] _7537;
    wire [6:0] _73;
    wire [7:0] _7535;
    wire [7:0] _7534;
    wire [4:0] _7531;
    wire _7529;
    wire [7:0] _7532;
    wire [7:0] _7528;
    wire [7:0] _7527;
    wire [7:0] _7526;
    wire [7:0] _7525;
    wire _3836;
    wire _3798;
    wire _3832;
    wire _3837;
    wire _3839;
    wire _74;
    reg _3835;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7524;
    wire [3:0] _3848;
    wire _3850;
    wire [7:0] _3851;
    wire [7:0] _3852;
    wire [7:0] _78;
    reg [7:0] _2601;
    wire [3:0] _3853;
    wire _3855;
    wire [7:0] _3856;
    wire [7:0] _3857;
    wire [7:0] _79;
    reg [7:0] _2604;
    wire [3:0] _3858;
    wire _3860;
    wire [7:0] _3861;
    wire [7:0] _3862;
    wire [7:0] _80;
    reg [7:0] _2607;
    wire [3:0] _7522;
    reg [7:0] _7538;
    wire [7:0] _7520;
    wire [2:0] _3914;
    wire [2:0] _3884;
    wire [2:0] _3885;
    wire [2:0] _3915;
    wire [2:0] _3917;
    wire [2:0] _3919;
    wire [2:0] _81;
    reg [2:0] _3881;
    wire [7:0] _3978;
    wire [2:0] _3971;
    wire [2:0] _3941;
    wire [2:0] _3942;
    wire [2:0] _3972;
    wire [2:0] _3974;
    wire [2:0] _3976;
    wire [2:0] _82;
    reg [2:0] _3938;
    wire [7:0] _3977;
    wire [15:0] _3979;
    wire [15:0] _83;
    wire [7:0] _7519;
    wire [7:0] _7518;
    wire [7:0] _7517;
    wire [23:0] _3984;
    wire [23:0] _3996;
    wire [3:0] _3992;
    wire _3994;
    wire _3990;
    wire _3988;
    wire _3991;
    wire _3995;
    wire [23:0] _3997;
    wire [23:0] _3998;
    wire [23:0] _3999;
    wire [23:0] _84;
    reg [23:0] _3985;
    wire [7:0] _7516;
    wire [31:0] _4000;
    wire [31:0] _4001;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7515;
    wire [5:0] _87;
    wire [7:0] _7514;
    wire [2:0] _4074;
    wire [2:0] _4076;
    wire [2:0] _88;
    reg [2:0] _4073;
    wire [2:0] _89;
    wire _4069;
    wire [2:0] _4059;
    wire [2:0] _4056;
    wire [2:0] _4060;
    wire [2:0] _4052;
    wire [2:0] _4053;
    wire [2:0] _4061;
    wire _4044;
    wire _4037;
    wire _4038;
    wire _4039;
    wire _4040;
    wire _4045;
    wire _4046;
    wire _4032;
    wire _4033;
    wire _4034;
    wire _4029;
    wire _4030;
    wire _4084;
    wire _4086;
    wire [1:0] _4088;
    wire _4081;
    wire _4083;
    wire [1:0] _4090;
    wire [1:0] _4091;
    wire [1:0] _90;
    reg [1:0] _4026;
    wire _4027;
    wire _4028;
    wire _4031;
    wire _4035;
    wire _91;
    reg _1457;
    wire _4020;
    wire _4019;
    wire _4021;
    wire _4017;
    wire _4014;
    wire _4009;
    wire _4010;
    wire _4011;
    wire _4012;
    wire _4015;
    wire [1:0] _1523;
    wire [1:0] _1522;
    wire _1524;
    wire _4094;
    wire _1437;
    wire _1438;
    wire _4095;
    wire _92;
    reg _1499;
    wire _4016;
    wire _4018;
    wire _4022;
    wire _4006;
    wire _4005;
    wire _4007;
    wire _4023;
    wire _4036;
    wire _4047;
    wire [2:0] _4062;
    wire _4064;
    wire _4065;
    wire _4070;
    wire _4102;
    wire _4098;
    wire _4097;
    wire _4099;
    wire _4100;
    wire _93;
    reg _3785;
    wire _4104;
    wire _94;
    reg _4068;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1397;
    wire [7:0] _1394;
    wire _3767;
    wire _3768;
    wire _4105;
    wire _4106;
    wire _98;
    reg _1389;
    wire _1385;
    wire _1386;
    wire _3766;
    wire _3769;
    wire _4108;
    wire _4110;
    wire _99;
    reg _2776;
    wire _100;
    wire _3737;
    wire _4115;
    wire _4117;
    wire _101;
    reg _4113;
    wire _102;
    wire _4118;
    wire f_pkt_drop1;
    wire _103;
    wire _4120;
    wire f_pkt_drop0;
    wire _104;
    wire _4127;
    wire _4125;
    wire _3721;
    wire _3714;
    wire _3722;
    wire _3659;
    wire _3655;
    wire _3660;
    wire _4122;
    wire _105;
    wire _4123;
    wire _4124;
    wire _4126;
    wire _4128;
    wire _4130;
    wire _4132;
    wire _106;
    reg _2773;
    wire _107;
    wire [7:0] _7512;
    wire _4134;
    wire [7:0] _4135;
    wire [7:0] _4136;
    wire [7:0] _108;
    reg [7:0] _2598;
    wire [7:0] _7511;
    wire [7:0] _7509;
    wire _109;
    wire _110;
    wire _111;
    wire _7506;
    wire _112;
    wire _7505;
    wire _2737;
    wire _2738;
    wire _113;
    wire _4145;
    wire _4146;
    wire _4148;
    wire _4139;
    wire _4138;
    wire _4140;
    wire _4141;
    wire _114;
    reg _4144;
    wire _4150;
    wire _4152;
    wire _115;
    reg _2811;
    wire [3:0] _4169;
    wire [3:0] _4167;
    wire [3:0] _4170;
    wire _3545;
    wire [2:0] _4158;
    wire _4160;
    wire _4156;
    wire _4157;
    wire _4161;
    wire _4164;
    wire _116;
    reg _3544;
    wire _3546;
    wire _3060;
    wire _3061;
    wire _3062;
    wire _4165;
    wire [3:0] _4171;
    reg [3:0] _4174;
    wire [3:0] _117;
    wire _2805;
    wire _2806;
    wire [4:0] _4178;
    wire [3:0] _4175;
    wire _4177;
    wire [4:0] _4179;
    wire [4:0] _4180;
    wire [4:0] _118;
    reg [4:0] _2798;
    wire [5:0] _2799;
    wire _2800;
    wire _2801;
    wire _2795;
    wire _2802;
    wire [5:0] _2785;
    wire [4:0] _4185;
    wire _4184;
    wire [5:0] _4186;
    wire [3:0] _4181;
    wire _4183;
    wire [5:0] _4187;
    wire [5:0] _4188;
    wire [5:0] _119;
    reg [5:0] _2786;
    wire [4:0] _2787;
    wire _2789;
    wire [4:0] _2791;
    wire [5:0] _2792;
    wire _2793;
    wire _2794;
    wire _2803;
    wire _2807;
    wire _2808;
    wire _2812;
    wire _120;
    wire _4193;
    wire _4195;
    wire _4191;
    wire _4197;
    wire _4198;
    wire _4199;
    wire _4189;
    wire _4200;
    wire _4202;
    wire _121;
    reg _2742;
    wire _122;
    wire [1:0] _7438;
    wire [1:0] _7434;
    wire _7425;
    wire [1:0] _7427;
    wire _7424;
    wire [1:0] _7429;
    wire _7423;
    wire [1:0] _7431;
    wire [1:0] _7432;
    wire [7:0] _1376;
    wire _1378;
    wire _1369;
    wire [15:0] _1364;
    wire _1365;
    wire _1366;
    wire _1363;
    wire _1367;
    wire _1370;
    wire [3:0] _1360;
    wire _1362;
    wire _1371;
    wire _1358;
    wire _1354;
    wire _1355;
    wire _1352;
    wire _1356;
    wire _1359;
    wire _1350;
    wire [15:0] _1345;
    wire _1346;
    wire _1343;
    wire _1347;
    wire _1341;
    wire _1348;
    wire _1351;
    wire [1:0] _1340;
    reg _1372;
    wire _1339;
    wire _1373;
    wire _1332;
    wire _1331;
    wire _1333;
    wire _1334;
    wire _1335;
    wire [3:0] _1329;
    reg _1336;
    wire _1337;
    wire [15:0] _1324;
    wire _1326;
    wire [16:0] _1319;
    wire [15:0] _1315;
    wire [16:0] _1316;
    wire [16:0] _1317;
    reg [16:0] _1320;
    wire _1321;
    wire _1322;
    wire [15:0] _1311;
    wire _1313;
    wire [13:0] _1303;
    wire [16:0] _1304;
    wire [15:0] _1301;
    wire [16:0] _1302;
    wire [16:0] _1305;
    reg [16:0] _1308;
    wire [16:0] _1300;
    wire _1309;
    wire _1310;
    wire _1314;
    wire _1323;
    wire [1:0] _1242;
    reg [15:0] _1297;
    wire _1299;
    wire _1327;
    wire [7:0] _1291;
    wire _1293;
    wire _1294;
    wire _1290;
    wire _1295;
    wire [7:0] _1284;
    wire [7:0] _1282;
    wire [7:0] _1283;
    wire [7:0] _1285;
    wire _1287;
    wire _1288;
    wire _1296;
    wire _1328;
    wire _1338;
    wire _1374;
    wire _1375;
    wire _1379;
    wire f_fire3;
    wire [7:0] _867;
    wire _869;
    wire _855;
    wire _851;
    wire _852;
    wire _849;
    wire _853;
    wire _856;
    wire [3:0] _846;
    wire _848;
    wire _857;
    wire _841;
    wire _837;
    wire _838;
    wire _835;
    wire _839;
    wire _842;
    wire _833;
    wire [15:0] _828;
    wire _829;
    wire _823;
    wire _830;
    wire _821;
    wire _831;
    wire _834;
    wire [1:0] _820;
    reg _858;
    wire _819;
    wire _859;
    wire _727;
    wire _726;
    wire _728;
    wire _732;
    wire _733;
    wire [3:0] _724;
    reg _811;
    wire _812;
    wire [15:0] _719;
    wire _721;
    wire [15:0] _710;
    wire [16:0] _711;
    wire [16:0] _712;
    reg [16:0] _715;
    wire _716;
    wire _717;
    wire [15:0] _706;
    wire _708;
    wire [16:0] _699;
    wire [15:0] _459;
    wire [16:0] _460;
    wire [16:0] _700;
    reg [16:0] _703;
    wire [16:0] _435;
    wire _704;
    wire _705;
    wire _709;
    wire _718;
    wire [1:0] _421;
    reg [15:0] _431;
    wire _433;
    wire _722;
    wire [7:0] _415;
    wire _417;
    wire _418;
    wire _406;
    wire _419;
    wire [7:0] _399;
    wire [7:0] _397;
    wire [7:0] _398;
    wire [7:0] _400;
    wire _402;
    wire [2:0] _7163;
    wire [5:0] _4219;
    wire [5:0] _4206;
    wire [5:0] _123;
    reg [5:0] _4205;
    wire _4209;
    wire [5:0] _4210;
    wire [5:0] _4211;
    wire [5:0] _4220;
    wire _4207;
    wire [5:0] _4221;
    wire [5:0] _4222;
    wire [5:0] _124;
    reg [5:0] _1393;
    wire [5:0] _4215;
    wire [5:0] _4214;
    wire [5:0] _4213;
    wire [5:0] _4212;
    reg [5:0] _4216;
    wire _4217;
    wire _4218;
    wire [2:0] _7159;
    wire _7154;
    wire [2:0] _7156;
    wire [7:0] _2760;
    wire _2762;
    wire _2763;
    wire _2758;
    wire _2759;
    wire f_unexp_now;
    wire _4226;
    wire _4227;
    wire _4229;
    wire _4230;
    wire _4225;
    wire _4223;
    wire _4231;
    wire _125;
    reg _2755;
    wire _2756;
    wire [15:0] _7148;
    wire [15:0] _7144;
    wire [15:0] _7145;
    wire _7141;
    wire _7142;
    wire _7143;
    wire [15:0] _7146;
    wire [2:0] _7039;
    wire [2:0] _7037;
    wire [2:0] _7036;
    wire [2:0] _7035;
    wire [2:0] _7034;
    wire [7:0] _1185;
    wire _1187;
    wire _1178;
    wire _1174;
    wire _1175;
    wire _1172;
    wire _1176;
    wire _1179;
    wire [3:0] _1169;
    wire _1171;
    wire _1180;
    wire _1167;
    wire _1163;
    wire _1164;
    wire _1161;
    wire _1165;
    wire _1168;
    wire _1159;
    wire [15:0] _1154;
    wire _1155;
    wire _1149;
    wire _1156;
    wire _1147;
    wire _1157;
    wire _1160;
    wire [1:0] _1146;
    reg _1181;
    wire _1145;
    wire _1182;
    wire _1138;
    wire _1137;
    wire _1139;
    wire _1140;
    wire _1141;
    wire [3:0] _1135;
    reg _1142;
    wire _1143;
    wire [15:0] _1130;
    wire _1132;
    wire [15:0] _1121;
    wire [16:0] _1122;
    wire [16:0] _1123;
    reg [16:0] _1126;
    wire _1127;
    wire _1128;
    wire [15:0] _1117;
    wire _1119;
    wire [16:0] _1110;
    wire [15:0] _1068;
    wire [16:0] _1069;
    wire [16:0] _1111;
    reg [16:0] _1114;
    wire [16:0] _1066;
    wire _1115;
    wire _1116;
    wire _1120;
    wire _1129;
    wire [1:0] _1062;
    reg [15:0] _1063;
    wire _1065;
    wire _1133;
    wire [7:0] _1056;
    wire _1058;
    wire _1059;
    wire _1055;
    wire _1060;
    wire [7:0] _1049;
    wire [7:0] _1047;
    wire [7:0] _1048;
    wire [7:0] _1050;
    wire _1052;
    wire _1053;
    wire _1061;
    wire _1134;
    wire _1144;
    wire _1183;
    wire _1184;
    wire _1188;
    wire f_fire2;
    wire [1:0] _1192;
    wire [1:0] f_policy;
    wire _901;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _891;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _885;
    wire [7:0] _879;
    wire [7:0] f_chgmask0;
    wire [7:0] _873;
    wire [7:0] f_watch;
    wire [7:0] _874;
    wire [7:0] _880;
    wire [7:0] _886;
    wire [7:0] f_relevant;
    wire [7:0] _893;
    wire _895;
    wire _896;
    wire f_amb_now;
    wire _898;
    wire _902;
    wire [7:0] _865;
    wire [7:0] _4236;
    wire [7:0] _4237;
    wire _4233;
    wire [7:0] _4235;
    wire _4232;
    wire [7:0] _4238;
    wire [7:0] _4240;
    wire [7:0] _126;
    reg [7:0] _864;
    wire [7:0] f_multi_eff;
    wire [7:0] _1042;
    wire _1044;
    wire _1035;
    wire _1031;
    wire _1032;
    wire _1029;
    wire _1033;
    wire _1036;
    wire [15:0] _844;
    wire _4245;
    wire _4244;
    wire _4246;
    wire _4243;
    wire _4247;
    wire _4242;
    wire _4248;
    wire [14:0] _4241;
    wire [15:0] _4249;
    wire [15:0] _127;
    reg [15:0] _845;
    wire [3:0] _1026;
    wire _1028;
    wire _1037;
    wire _1024;
    wire _1020;
    wire _1021;
    wire _1018;
    wire _1022;
    wire _1025;
    wire _1016;
    wire [15:0] _1011;
    wire _1012;
    wire _1006;
    wire _1013;
    wire _1004;
    wire _1014;
    wire _1017;
    wire [1:0] _1003;
    reg _1038;
    wire [1:0] _4250;
    wire [1:0] _4251;
    wire [1:0] _128;
    reg [1:0] _816;
    wire _818;
    wire _1002;
    wire _1039;
    wire _4255;
    wire _4253;
    wire _4256;
    wire _4258;
    wire _4260;
    wire _129;
    reg _810;
    wire [7:0] _4764;
    wire _4765;
    wire [7:0] _4730;
    wire [7:0] _4731;
    wire [15:0] _4732;
    wire [15:0] _4726;
    wire [14:0] _4724;
    wire [15:0] _4725;
    wire [15:0] _4727;
    wire [14:0] _4721;
    wire [15:0] _4722;
    wire [14:0] _4714;
    wire [15:0] _4715;
    wire [15:0] _4717;
    wire [14:0] _4711;
    wire [15:0] _4712;
    wire [14:0] _4704;
    wire [15:0] _4705;
    wire [15:0] _4707;
    wire [14:0] _4701;
    wire [15:0] _4702;
    wire [14:0] _4694;
    wire [15:0] _4695;
    wire [15:0] _4697;
    wire [14:0] _4691;
    wire [15:0] _4692;
    wire [14:0] _4684;
    wire [15:0] _4685;
    wire [15:0] _4687;
    wire [14:0] _4681;
    wire [15:0] _4682;
    wire [14:0] _4674;
    wire [15:0] _4675;
    wire [15:0] _4677;
    wire [14:0] _4671;
    wire [15:0] _4672;
    wire [14:0] _4664;
    wire [15:0] _4665;
    wire [15:0] _4667;
    wire [14:0] _4661;
    wire [15:0] _4662;
    wire [14:0] _4654;
    wire [15:0] _4655;
    wire [15:0] _4657;
    wire [14:0] _4651;
    wire [15:0] _4652;
    wire [15:0] _4647;
    wire [15:0] _4648;
    wire _4649;
    wire [15:0] _4658;
    wire _4659;
    wire [15:0] _4668;
    wire _4669;
    wire [15:0] _4678;
    wire _4679;
    wire [15:0] _4688;
    wire _4689;
    wire [15:0] _4698;
    wire _4699;
    wire [15:0] _4708;
    wire _4709;
    wire [15:0] _4718;
    wire _4719;
    wire [15:0] _4728;
    wire [7:0] _4642;
    wire [6:0] _4639;
    wire [7:0] _4641;
    wire [7:0] _4643;
    wire [6:0] _4636;
    wire [7:0] _4638;
    wire [6:0] _4629;
    wire [7:0] _4631;
    wire [7:0] _4633;
    wire [6:0] _4626;
    wire [7:0] _4628;
    wire [6:0] _4619;
    wire [7:0] _4621;
    wire [7:0] _4623;
    wire [6:0] _4616;
    wire [7:0] _4618;
    wire [6:0] _4609;
    wire [7:0] _4611;
    wire [7:0] _4613;
    wire [6:0] _4606;
    wire [7:0] _4608;
    wire [6:0] _4599;
    wire [7:0] _4601;
    wire [7:0] _4603;
    wire [6:0] _4596;
    wire [7:0] _4598;
    wire [6:0] _4589;
    wire [7:0] _4591;
    wire [7:0] _4593;
    wire [6:0] _4586;
    wire [7:0] _4588;
    wire [6:0] _4579;
    wire [7:0] _4581;
    wire [7:0] _4583;
    wire [6:0] _4576;
    wire [7:0] _4578;
    wire [6:0] _4569;
    wire [7:0] _4571;
    wire [7:0] _4573;
    wire [6:0] _4566;
    wire [7:0] _4568;
    reg [7:0] _4562;
    wire _4282;
    wire [7:0] _4563;
    wire [7:0] _4281;
    wire [7:0] _4564;
    wire _4565;
    wire [7:0] _4574;
    wire _4575;
    wire [7:0] _4584;
    wire _4585;
    wire [7:0] _4594;
    wire _4595;
    wire [7:0] _4604;
    wire _4605;
    wire [7:0] _4614;
    wire _4615;
    wire [7:0] _4624;
    wire _4625;
    wire [7:0] _4634;
    wire _4635;
    wire [7:0] _4644;
    wire [15:0] _4645;
    wire _4275;
    wire [15:0] _4278;
    wire _4736;
    wire [15:0] _4738;
    wire [15:0] _4734;
    wire [15:0] _4739;
    wire [15:0] _130;
    reg [15:0] _3608;
    wire _4755;
    wire _4751;
    wire _4749;
    wire _4750;
    wire _4752;
    wire _4747;
    wire _4753;
    wire _4757;
    wire _4759;
    wire _131;
    reg _4273;
    wire [15:0] _4279;
    reg [15:0] _4733;
    wire _4763;
    wire _4761;
    wire _4766;
    wire _4266;
    reg _4269;
    wire _4265;
    wire _4270;
    wire _4767;
    wire [1:0] _4261;
    wire _4263;
    wire _4264;
    wire _4769;
    wire _132;
    reg _806;
    wire [15:0] _4784;
    wire [15:0] _4792;
    wire _4794;
    wire _4771;
    wire _4795;
    wire _4797;
    wire _4798;
    wire _4799;
    wire _4800;
    wire _4802;
    wire _4804;
    wire _133;
    reg _803;
    wire [2:0] _4808;
    wire [3:0] _4805;
    wire _4807;
    wire [2:0] _4809;
    wire [2:0] _4810;
    wire [2:0] _134;
    reg [2:0] _796;
    wire [1:0] _797;
    wire _799;
    wire _800;
    wire _807;
    wire _4818;
    wire _4819;
    wire [4:0] _4814;
    wire _4816;
    wire _4811;
    wire _4813;
    wire _4817;
    wire _4820;
    wire [7:0] _4821;
    wire [7:0] _4822;
    wire [7:0] _135;
    reg [7:0] _4790;
    wire _4830;
    wire _4831;
    wire [4:0] _4826;
    wire _4828;
    wire _4823;
    wire _4825;
    wire _4829;
    wire _4832;
    wire [7:0] _4833;
    wire [7:0] _4834;
    wire [7:0] _136;
    reg [7:0] _4787;
    wire [15:0] _4791;
    wire _4842;
    wire _4843;
    wire [4:0] _4838;
    wire _4840;
    wire _4835;
    wire _4837;
    wire _4841;
    wire _4844;
    wire [7:0] _4845;
    wire [7:0] _4846;
    wire [7:0] _137;
    reg [7:0] _4782;
    wire _4854;
    wire _4855;
    wire [4:0] _4850;
    wire _4852;
    wire _4847;
    wire _4849;
    wire _4853;
    wire _4856;
    wire [7:0] _4857;
    wire [7:0] _4858;
    wire [7:0] _138;
    reg [7:0] _4779;
    wire [15:0] _4783;
    wire [15:0] _4897;
    wire [15:0] _4898;
    wire [15:0] _4899;
    wire _4901;
    wire _4872;
    wire _4873;
    wire _4875;
    wire _4876;
    wire _4877;
    wire _4878;
    wire _4880;
    wire _139;
    reg g_crc_bad;
    wire _4874;
    wire _4891;
    wire [5:0] _4889;
    wire _4890;
    wire _4892;
    wire _4893;
    wire _4894;
    wire _4895;
    wire _4896;
    wire _4884;
    wire _4882;
    wire _4881;
    wire _4883;
    wire _4885;
    wire _140;
    reg g_resid_chk;
    wire _4902;
    wire _4904;
    wire _4906;
    wire _141;
    reg _793;
    wire _4910;
    wire _4908;
    wire _4911;
    wire _4913;
    wire _4915;
    wire _142;
    reg _785;
    wire [15:0] _4930;
    wire [15:0] _4938;
    wire _4940;
    wire _4917;
    wire _4941;
    wire _4943;
    wire _4944;
    wire _4945;
    wire _4946;
    wire _4948;
    wire _4950;
    wire _143;
    reg _782;
    wire _4958;
    wire _4959;
    wire [4:0] _4954;
    wire _4956;
    wire _4951;
    wire _4953;
    wire _4957;
    wire _4960;
    wire [7:0] _4961;
    wire [7:0] _4962;
    wire [7:0] _144;
    reg [7:0] _4936;
    wire _4970;
    wire _4971;
    wire [4:0] _4966;
    wire _4968;
    wire _4963;
    wire _4965;
    wire _4969;
    wire _4972;
    wire [7:0] _4973;
    wire [7:0] _4974;
    wire [7:0] _145;
    reg [7:0] _4933;
    wire [15:0] _4937;
    wire _4982;
    wire _4983;
    wire [4:0] _4978;
    wire _4980;
    wire _4975;
    wire _4977;
    wire _4981;
    wire _4984;
    wire [7:0] _4985;
    wire [7:0] _4986;
    wire [7:0] _146;
    reg [7:0] _4928;
    wire _4994;
    wire _4995;
    wire [4:0] _4990;
    wire _4992;
    wire _4987;
    wire _4989;
    wire _4993;
    wire _4996;
    wire [7:0] _4997;
    wire [7:0] _4998;
    wire [7:0] _147;
    reg [7:0] _4925;
    wire [15:0] _4929;
    wire [15:0] _5037;
    wire [15:0] _5038;
    wire [15:0] _5039;
    wire _5041;
    wire _5012;
    wire _5013;
    wire _5015;
    wire _5016;
    wire _5017;
    wire _5018;
    wire _5020;
    wire _148;
    reg g_crc_bad_0;
    wire _5014;
    wire _5031;
    wire _5030;
    wire _5032;
    wire _5033;
    wire _5034;
    wire _5035;
    wire _5036;
    wire _5024;
    wire _5022;
    wire _5021;
    wire _5023;
    wire _5025;
    wire _149;
    reg g_resid_chk_0;
    wire _5042;
    wire _5044;
    wire _5046;
    wire _150;
    reg _779;
    wire _5048;
    wire [7:0] _5049;
    wire [7:0] _5050;
    wire [7:0] _151;
    reg [7:0] _769;
    wire [6:0] _770;
    wire [6:0] _766;
    wire _771;
    wire _764;
    wire _762;
    wire _760;
    wire _758;
    wire _756;
    wire _754;
    wire _752;
    wire _751;
    wire _753;
    wire _755;
    wire _757;
    wire _759;
    wire _761;
    wire _763;
    wire f_flag6;
    wire [5:0] _749;
    wire [5:0] _5089;
    wire [5:0] _5087;
    wire [5:0] _5090;
    wire [5:0] _5083;
    wire [5:0] _5084;
    wire _5079;
    wire _5072;
    wire _5073;
    wire _5061;
    wire _5060;
    wire _5062;
    wire _5055;
    wire _5056;
    wire _5063;
    wire _5052;
    wire _5051;
    wire _5053;
    wire _5054;
    wire _5065;
    wire _152;
    reg _5059;
    wire _5074;
    wire _5071;
    wire _5075;
    wire _5068;
    wire _5069;
    wire _4742;
    wire _4740;
    wire _4741;
    wire _4743;
    reg _4746;
    wire _5066;
    wire _5067;
    wire _5070;
    wire _5076;
    wire _153;
    wire _5080;
    wire _5078;
    wire _5081;
    wire [5:0] _5092;
    reg [5:0] _5095;
    wire [5:0] f_rx_rc;
    wire _2860;
    wire _2861;
    wire _5097;
    wire _4153;
    wire _4154;
    wire _5098;
    wire _5101;
    wire _155;
    reg _2858;
    wire _2862;
    wire _2842;
    wire _2840;
    wire _5108;
    wire _5104;
    wire _5102;
    wire _5103;
    wire _5105;
    wire _5109;
    wire f_rx_push;
    wire _2841;
    wire _2843;
    wire _5085;
    wire [5:0] _5091;
    wire [5:0] _5110;
    reg [5:0] _5113;
    wire [5:0] f_rx_used;
    wire _750;
    wire _746;
    wire [6:0] _5133;
    wire [7:0] _5134;
    wire [3:0] _5129;
    wire [7:0] _5130;
    wire [5:0] _5126;
    wire [7:0] _5127;
    wire [6:0] _5123;
    wire [7:0] _5124;
    wire [1:0] _2570;
    wire _2563;
    wire [1:0] _2571;
    reg [7:0] _5132;
    wire [7:0] _5135;
    wire _5121;
    wire _5120;
    wire _5119;
    wire _5118;
    wire _5117;
    wire _5116;
    wire _5115;
    wire _5114;
    wire [7:0] _5122;
    wire [7:0] _4559;
    reg [7:0] _5136;
    wire [7:0] _5137;
    wire [7:0] _158;
    reg [7:0] f_tx_sr;
    wire _742;
    wire [7:0] _5139;
    wire _5142;
    wire [7:0] _5143;
    wire [7:0] _5144;
    wire [7:0] _159;
    reg [7:0] _5140;
    wire [7:0] _5163;
    wire _5149;
    wire [7:0] _5150;
    wire [7:0] _5151;
    wire [7:0] _160;
    reg [7:0] _5147;
    wire _5161;
    wire [7:0] _5164;
    wire [7:0] _5160;
    wire [1:0] _5157;
    wire [1:0] _5155;
    wire [1:0] _5154;
    wire [1:0] _5153;
    wire [1:0] _5152;
    reg [1:0] _5156;
    wire [1:0] _5158;
    reg [7:0] _5165;
    wire [7:0] _5166;
    wire [7:0] _161;
    reg [7:0] _736;
    wire _738;
    wire f_tx_head_mark;
    wire [5:0] _7018;
    wire [5:0] _7016;
    wire [5:0] _7019;
    wire _3618;
    wire _4361;
    wire _4358;
    wire _5172;
    wire _162;
    reg _4043;
    wire _4359;
    wire _3613;
    wire _3614;
    wire _2256;
    wire [2:0] _2250;
    wire _2245;
    wire g_tx_bit;
    wire _2246;
    wire _2247;
    wire _2248;
    wire [2:0] _2251;
    wire _2253;
    wire _2254;
    wire _2215;
    wire _2255;
    wire _2257;
    reg _2260;
    wire _2208;
    wire [5:0] _2195;
    wire _2200;
    wire _2201;
    wire [9:0] _2191;
    wire _2193;
    wire _2194;
    wire _2202;
    wire _7001;
    wire _7002;
    wire _7003;
    wire [1:0] _7006;
    wire _6994;
    wire _6995;
    wire _6996;
    wire _6997;
    wire [1:0] _6999;
    wire [2:0] _6980;
    wire [2:0] _6977;
    wire _6973;
    wire _6971;
    wire _6972;
    wire _6974;
    wire [2:0] _6978;
    wire _6969;
    wire [2:0] _6981;
    wire _6982;
    wire [2:0] _6963;
    wire _6959;
    wire _6957;
    wire _6958;
    wire _6960;
    wire [2:0] _6964;
    wire _6955;
    wire [2:0] _6966;
    wire _6967;
    wire _6983;
    wire _6984;
    wire _6985;
    wire _6951;
    wire _6949;
    wire _6952;
    wire [15:0] _6944;
    wire _6945;
    wire _6942;
    wire _6946;
    wire _6940;
    wire _6941;
    wire _6947;
    wire _6953;
    wire _6986;
    wire [1:0] _6988;
    wire [1:0] _6990;
    wire [1:0] _6936;
    wire _6930;
    wire [1:0] _6932;
    wire [1:0] _6934;
    wire [1:0] _6937;
    wire _5204;
    wire _5205;
    wire _163;
    reg _5175;
    wire _5217;
    wire _5215;
    wire _5216;
    reg _5218;
    wire _5219;
    wire _5220;
    wire _5212;
    wire _5209;
    wire _5206;
    wire _5207;
    wire _5210;
    wire _5211;
    wire _5213;
    wire _5221;
    wire _5223;
    wire _5225;
    wire _5227;
    wire _5229;
    wire _164;
    reg f_lane0_out;
    wire _3876;
    wire _3877;
    wire _2129;
    wire _2126;
    wire [13:0] _2117;
    wire [15:0] _2118;
    wire [14:0] _2114;
    wire [15:0] _2115;
    wire [15:0] _2119;
    wire [14:0] _2111;
    wire [15:0] _2112;
    wire _2109;
    wire [15:0] _2120;
    reg [15:0] _2123;
    wire _2124;
    wire _2108;
    wire _2125;
    wire _2127;
    wire _2130;
    wire _2153;
    wire _3872;
    wire _3873;
    wire _3869;
    wire _3867;
    wire _6904;
    wire _6905;
    wire _6906;
    wire [1:0] _6909;
    wire _6897;
    wire _6898;
    wire _6899;
    wire _6900;
    wire [1:0] _6902;
    wire [2:0] _6883;
    wire [2:0] _6880;
    wire _6876;
    wire _6874;
    wire _6875;
    wire _6877;
    wire [2:0] _6881;
    wire _6872;
    wire [2:0] _6884;
    wire _6885;
    wire [2:0] _6866;
    wire _6862;
    wire _6860;
    wire _6861;
    wire _6863;
    wire [2:0] _6867;
    wire _6858;
    wire [2:0] _6869;
    wire _6870;
    wire _6886;
    wire _6887;
    wire _6888;
    wire _6854;
    wire _6852;
    wire _6855;
    wire [15:0] _6847;
    wire _6848;
    wire _6845;
    wire _6849;
    wire _6843;
    wire _6844;
    wire _6850;
    wire _6856;
    wire _6889;
    wire [1:0] _6891;
    wire [1:0] _6893;
    wire [1:0] _6839;
    wire _6833;
    wire [1:0] _6835;
    wire [1:0] _6837;
    wire [1:0] _6840;
    wire _5261;
    wire _5262;
    wire _165;
    reg _5232;
    wire _5274;
    wire _5272;
    wire _5273;
    reg _5275;
    wire _5276;
    wire _5277;
    wire _5269;
    wire _5266;
    wire _5263;
    wire _5264;
    wire _5267;
    wire _5268;
    wire _5270;
    wire _5278;
    wire _5280;
    wire _5282;
    wire _5284;
    wire _5286;
    wire _166;
    reg f_lane1_out;
    wire _3933;
    wire _3934;
    wire _3929;
    wire _3930;
    wire _3926;
    wire _3924;
    wire _3922;
    wire _3923;
    wire _3925;
    wire _3927;
    wire _3931;
    wire _3932;
    wire _3935;
    wire [1:0] _6842;
    wire _1758;
    wire _1755;
    wire [13:0] _1746;
    wire [15:0] _1747;
    wire [14:0] _1743;
    wire [15:0] _1744;
    wire [15:0] _1748;
    wire [14:0] _1740;
    wire [15:0] _1741;
    wire _1738;
    wire [15:0] _1749;
    reg [15:0] _1752;
    wire _1753;
    wire _1737;
    wire _1754;
    wire _1729;
    wire [17:0] _1706;
    wire [18:0] _1702;
    wire [18:0] _1700;
    reg [18:0] _1703;
    wire _1704;
    wire _1705;
    wire [18:0] _1707;
    wire [17:0] _1698;
    wire _1696;
    wire _1697;
    wire [18:0] _1699;
    wire _1708;
    wire [17:0] _1693;
    wire _1688;
    wire _1687;
    wire _1689;
    wire [16:0] _1683;
    wire _1676;
    wire [1:0] _1677;
    wire [3:0] _1678;
    wire [7:0] _1679;
    wire [15:0] _1680;
    wire [16:0] _1681;
    wire [16:0] _1674;
    wire [16:0] _1682;
    wire _1667;
    wire _6781;
    wire _6778;
    wire _6779;
    wire _6780;
    wire _1732;
    wire _1733;
    wire [15:0] _1673;
    wire [15:0] _6764;
    wire [15:0] _6765;
    wire [15:0] _6766;
    wire [15:0] _6768;
    wire [15:0] _6770;
    wire _5333;
    wire [16:0] _5325;
    reg [16:0] _5328;
    wire [16:0] _5320;
    wire [16:0] _5319;
    wire [16:0] _5321;
    reg [16:0] _5324;
    wire _5297;
    wire _5298;
    wire [4:0] _5293;
    wire _5295;
    wire _5290;
    wire _5292;
    wire _5296;
    wire _5299;
    wire [7:0] _5300;
    wire [7:0] _5301;
    wire [7:0] _167;
    reg [7:0] _5289;
    wire [8:0] _5337;
    wire [7:0] _5339;
    wire [7:0] _5340;
    wire [7:0] _5341;
    wire [7:0] _5343;
    wire [7:0] _168;
    reg [7:0] _5310;
    wire [8:0] _5336;
    wire [8:0] _5338;
    wire _5344;
    wire _5345;
    wire _5346;
    wire _5348;
    wire _169;
    reg g_extra;
    wire [16:0] _5329;
    wire [16:0] _5315;
    wire _5330;
    wire _5313;
    wire _5312;
    wire _5314;
    wire _5331;
    wire _5334;
    wire _5311;
    wire _5335;
    wire [15:0] _6772;
    wire _5306;
    wire _6749;
    wire _6742;
    wire _3825;
    wire _3818;
    wire [2:0] _1794;
    wire [2:0] _6719;
    wire [2:0] _6720;
    wire [2:0] _6715;
    wire _6711;
    wire _6709;
    wire _6710;
    wire _6712;
    wire [2:0] _6716;
    wire _6707;
    wire [2:0] _6721;
    wire [2:0] _6722;
    wire [2:0] _6701;
    wire [2:0] _6702;
    wire [2:0] _6697;
    wire _6693;
    wire _6691;
    wire _6692;
    wire _6694;
    wire [2:0] _6698;
    wire _6689;
    wire [2:0] _6703;
    wire [7:0] _5368;
    wire [7:0] _5369;
    wire [7:0] _170;
    reg [7:0] g_lim;
    wire [15:0] _1816;
    wire _5377;
    wire _5378;
    wire [4:0] _5373;
    wire _5375;
    wire _5370;
    wire _5372;
    wire _5376;
    wire _5379;
    wire [7:0] _5380;
    wire [7:0] _5381;
    wire [7:0] _171;
    reg [7:0] _1810;
    wire _5389;
    wire _5390;
    wire [4:0] _5385;
    wire _5387;
    wire _5382;
    wire _5384;
    wire _5388;
    wire _5391;
    wire [7:0] _5392;
    wire [7:0] _5393;
    wire [7:0] _172;
    reg [7:0] _1807;
    wire [15:0] _1811;
    wire [14:0] _4775;
    wire [15:0] _4776;
    wire [15:0] _5394;
    wire [15:0] _5395;
    wire [15:0] _5396;
    wire [15:0] _5398;
    wire [15:0] _173;
    reg [15:0] g_sr;
    wire [3:0] _5360;
    wire _5406;
    wire _5407;
    wire [4:0] _5402;
    wire _5404;
    wire _5399;
    wire _5401;
    wire _5405;
    wire _5408;
    wire [7:0] _5409;
    wire [7:0] _5410;
    wire [7:0] _174;
    reg [7:0] _5358;
    wire [3:0] _5359;
    wire _5361;
    wire [3:0] _5362;
    wire [7:0] _5364;
    wire [7:0] _5354;
    wire [7:0] _5365;
    wire [15:0] _5366;
    wire _5367;
    wire _5436;
    wire [5:0] _5418;
    wire _5423;
    wire [9:0] _5414;
    wire _5416;
    wire _5412;
    wire _5411;
    wire _5413;
    wire _5417;
    wire _5424;
    wire _5426;
    wire _5427;
    wire _5428;
    wire _5429;
    wire _5430;
    wire _5432;
    wire _5434;
    wire _175;
    reg g_len_cap;
    wire _5437;
    wire _5439;
    wire _176;
    reg g_len_known;
    wire [15:0] _1817;
    wire [15:0] _6681;
    wire [15:0] _6682;
    wire [15:0] _6683;
    wire _6656;
    wire _5257;
    wire _5256;
    wire _5255;
    wire _5254;
    wire _5253;
    wire _5252;
    wire _5251;
    wire _5247;
    wire _5246;
    wire _5245;
    wire _5244;
    wire _5243;
    wire _5242;
    wire _5241;
    wire [7:0] _5443;
    wire [7:0] _177;
    reg [7:0] _5442;
    wire [7:0] _178;
    wire _4553;
    wire _4554;
    wire [8:0] _4551;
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
    wire _4499;
    wire _4500;
    reg [8:0] _4501;
    wire _4493;
    wire _4494;
    reg [8:0] _4495;
    wire _4487;
    wire _4488;
    reg [8:0] _4489;
    wire _4481;
    wire _4482;
    reg [8:0] _4483;
    wire _4475;
    wire _4476;
    reg [8:0] _4477;
    wire _4469;
    wire _4470;
    reg [8:0] _4471;
    wire _4463;
    wire _4464;
    reg [8:0] _4465;
    wire _4457;
    wire _4458;
    reg [8:0] _4459;
    wire _4451;
    wire _4452;
    reg [8:0] _4453;
    wire _4445;
    wire _4446;
    reg [8:0] _4447;
    wire _4439;
    wire _4440;
    reg [8:0] _4441;
    wire _4433;
    wire _4434;
    reg [8:0] _4435;
    wire _4427;
    wire _4428;
    reg [8:0] _4429;
    wire _4421;
    wire _4422;
    reg [8:0] _4423;
    wire _4415;
    wire _4416;
    reg [8:0] _4417;
    wire _4409;
    wire _4410;
    reg [8:0] _4411;
    wire _4403;
    wire _4404;
    reg [8:0] _4405;
    wire _4397;
    wire _4398;
    reg [8:0] _4399;
    wire _4391;
    wire _4392;
    reg [8:0] _4393;
    wire _4385;
    wire _4386;
    reg [8:0] _4387;
    wire _4379;
    wire _4380;
    reg [8:0] _4381;
    wire _4373;
    wire _4374;
    reg [8:0] _4375;
    wire [4:0] _5445;
    wire [4:0] _5446;
    wire [4:0] _179;
    reg [4:0] _4365;
    wire _4367;
    wire _4368;
    wire [7:0] _5454;
    wire [7:0] _5452;
    wire [7:0] _5455;
    wire [7:0] _180;
    reg [7:0] _5451;
    wire [7:0] _5578;
    wire [7:0] _5463;
    wire [7:0] _5461;
    wire [7:0] _5464;
    wire [7:0] _5465;
    wire [7:0] _181;
    reg [7:0] _5460;
    wire _4335;
    wire [7:0] _4337;
    wire _4333;
    wire [7:0] _4334;
    wire [7:0] _4338;
    wire [1:0] _4328;
    wire [7:0] _4330;
    wire [1:0] _4326;
    wire [7:0] _4327;
    wire [7:0] _4331;
    wire [2:0] _4321;
    wire [7:0] _4323;
    wire [2:0] _4319;
    wire [7:0] _4320;
    wire [7:0] _4324;
    wire [3:0] _4314;
    wire [7:0] _4316;
    wire [3:0] _4312;
    wire [7:0] _4313;
    wire [7:0] _4317;
    wire [4:0] _4307;
    wire [7:0] _4309;
    wire [4:0] _4305;
    wire [7:0] _4306;
    wire [7:0] _4310;
    wire [5:0] _4300;
    wire [7:0] _4302;
    wire [5:0] _4298;
    wire [7:0] _4299;
    wire [7:0] _4303;
    wire [6:0] _4293;
    wire [7:0] _4295;
    wire [6:0] _4291;
    wire [7:0] _4292;
    wire [7:0] _4296;
    wire _5469;
    wire _5471;
    wire _5467;
    wire _5473;
    wire _5474;
    wire _182;
    reg f_rx_msb;
    wire [7:0] _4289;
    wire [3:0] _4284;
    wire [2:0] _4285;
    reg [7:0] _4339;
    wire [3:0] _5521;
    wire [3:0] _5520;
    wire [7:0] _5522;
    wire [1:0] _5518;
    wire [5:0] _5517;
    wire [7:0] _5519;
    wire _5515;
    wire [6:0] _5514;
    wire [7:0] _5516;
    reg [7:0] _5523;
    wire [3:0] _5511;
    wire [3:0] _5510;
    wire [7:0] _5512;
    wire [5:0] _5508;
    wire [1:0] _5507;
    wire [7:0] _5509;
    wire [6:0] _5505;
    reg [7:0] _5502;
    wire [3:0] _5495;
    wire [7:0] _5496;
    wire [5:0] _5491;
    wire [7:0] _5492;
    wire [6:0] _5487;
    wire [7:0] _5488;
    wire _5485;
    wire [7:0] _5489;
    wire _5484;
    wire [7:0] _5493;
    wire _5483;
    wire [7:0] _5497;
    wire [7:0] _5503;
    wire _5504;
    wire [7:0] _5506;
    reg [7:0] _5513;
    reg [7:0] _5524;
    wire [7:0] _5525;
    wire [7:0] _183;
    reg [7:0] f_rx_sr;
    wire [7:0] _4340;
    reg [7:0] f_eng_d;
    wire _5462;
    wire _5568;
    wire _5456;
    wire _5457;
    wire _5566;
    wire [3:0] _5555;
    wire [1:0] _5481;
    wire [4:0] _5538;
    wire [3:0] _5534;
    wire _5536;
    wire _5531;
    wire _5532;
    wire _5529;
    wire _5527;
    wire _5528;
    wire _5530;
    wire _5533;
    wire _5537;
    wire [4:0] _5539;
    wire [4:0] _184;
    reg [4:0] _5477;
    wire [2:0] _5478;
    wire _5479;
    wire [1:0] _5482;
    reg [4:0] _5552;
    wire [4:0] _5547;
    wire [4:0] _5553;
    wire _5554;
    wire [3:0] _5557;
    wire _5543;
    wire [3:0] _5545;
    wire _5541;
    wire [3:0] _5558;
    wire _5540;
    wire [3:0] _5559;
    wire [3:0] _5560;
    wire [3:0] _185;
    reg [3:0] f_rx_n;
    wire _3707;
    wire _3708;
    wire [2:0] _2568;
    wire [2:0] _2567;
    wire [2:0] _2566;
    wire [2:0] _2565;
    reg [2:0] f_w_rx_pin;
    wire _3700;
    wire _3699;
    wire f_partial;
    wire _3702;
    wire _3709;
    wire [1:0] _2560;
    wire [1:0] _2559;
    wire [1:0] _2558;
    wire [1:0] _2557;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3697;
    wire _3698;
    wire _3710;
    reg f_eng_push;
    wire _3719;
    wire _3716;
    wire _3717;
    wire _3715;
    wire _3718;
    wire _3720;
    wire _5569;
    wire _5077;
    reg _5563;
    wire _186;
    wire _5564;
    wire _187;
    wire _5571;
    wire _188;
    reg f_eng_wait;
    wire [7:0] _5577;
    wire _5453;
    wire _5575;
    wire _3652;
    wire _3653;
    wire _3654;
    wire _5447;
    wire _5448;
    wire _5573;
    wire _5576;
    wire _189;
    reg _3651;
    wire _3657;
    wire _3656;
    wire _3658;
    wire [7:0] _5579;
    wire [7:0] _5580;
    wire [7:0] _190;
    wire [7:0] _191;
    wire [8:0] _4354;
    wire [7:0] _5581;
    wire [7:0] _192;
    reg [7:0] _4352;
    wire _5582;
    wire _5168;
    wire _5169;
    wire _5583;
    wire _193;
    reg _4349;
    wire [8:0] _4353;
    wire [8:0] _4355;
    reg [8:0] _4369;
    wire [4:0] _6399;
    wire _6396;
    wire _3827;
    wire _3828;
    wire _3829;
    wire _3830;
    wire _3811;
    wire _3812;
    wire _3813;
    wire _3809;
    wire _3802;
    wire [2:0] _2165;
    wire [2:0] _6003;
    wire [2:0] _6004;
    wire [2:0] _5999;
    wire _5995;
    wire _5993;
    wire _5994;
    wire _5996;
    wire [2:0] _6000;
    wire _5991;
    wire [2:0] _6005;
    wire [2:0] _6006;
    wire [2:0] _5985;
    wire [2:0] _5986;
    wire [2:0] _5981;
    wire _5977;
    wire _5975;
    wire _5976;
    wire _5978;
    wire [2:0] _5982;
    wire _5973;
    wire [2:0] _5987;
    wire [7:0] _5603;
    wire [7:0] _5604;
    wire [7:0] _194;
    reg [7:0] g_lim_0;
    wire [15:0] _2187;
    wire _5612;
    wire _5613;
    wire [4:0] _5608;
    wire _5610;
    wire _5605;
    wire _5607;
    wire _5611;
    wire _5614;
    wire [7:0] _5615;
    wire [7:0] _5616;
    wire [7:0] _195;
    reg [7:0] _2181;
    wire _5624;
    wire _5625;
    wire [4:0] _5620;
    wire _5622;
    wire _5617;
    wire _5619;
    wire _5623;
    wire _5626;
    wire [7:0] _5627;
    wire [7:0] _5628;
    wire [7:0] _196;
    reg [7:0] _2178;
    wire [15:0] _2182;
    wire [14:0] _4921;
    wire [15:0] _4922;
    wire [15:0] _5629;
    wire [15:0] _5630;
    wire [15:0] _5631;
    wire [15:0] _5633;
    wire [15:0] _197;
    reg [15:0] g_sr_0;
    wire [3:0] _5595;
    wire _5641;
    wire _5642;
    wire [4:0] _5637;
    wire _5639;
    wire _5634;
    wire _5636;
    wire _5640;
    wire _5643;
    wire [7:0] _5644;
    wire [7:0] _5645;
    wire [7:0] _198;
    reg [7:0] _5593;
    wire [3:0] _5594;
    wire _5596;
    wire [3:0] _5597;
    wire [7:0] _5599;
    wire [5:0] _2199;
    wire [7:0] _5589;
    wire [7:0] _5600;
    wire [15:0] _5601;
    wire _5602;
    wire _5671;
    wire [5:0] _5653;
    wire _5658;
    wire [9:0] _5649;
    wire _5651;
    wire _5647;
    wire _5646;
    wire _5648;
    wire _5652;
    wire _5659;
    wire _5661;
    wire _5662;
    wire _5663;
    wire _5664;
    wire _5665;
    wire _5667;
    wire _5669;
    wire _199;
    reg g_len_cap_0;
    wire _5672;
    wire _5674;
    wire _200;
    reg g_len_known_0;
    wire [15:0] _2188;
    wire [15:0] _5965;
    wire [15:0] _5966;
    wire [15:0] _5967;
    wire _5940;
    wire _5200;
    wire _5199;
    wire _5198;
    wire _5197;
    wire _5196;
    wire _5195;
    wire _5194;
    wire _5190;
    wire _5189;
    wire _5188;
    wire _5187;
    wire _5186;
    wire _5185;
    wire _5184;
    wire [7:0] _2837;
    wire [7:0] _2836;
    wire [7:0] _2835;
    wire [7:0] _2834;
    wire [7:0] _2833;
    wire [7:0] _2832;
    wire [7:0] _2831;
    wire [7:0] _2830;
    wire [7:0] _2829;
    wire [7:0] _2828;
    wire [7:0] _2827;
    wire [7:0] _2826;
    wire [7:0] _2825;
    wire [7:0] _2824;
    wire [7:0] _2823;
    wire [7:0] _2822;
    reg [11:0] _2313;
    wire [11:0] _2476;
    wire [11:0] _5675;
    wire [11:0] _5676;
    wire [11:0] _201;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2477;
    wire [11:0] _2473;
    wire [11:0] _5677;
    wire [11:0] _5678;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2474;
    wire [11:0] _5679;
    wire [11:0] _203;
    reg [11:0] _2312;
    wire [11:0] _2475;
    wire [11:0] _2478;
    wire [11:0] _2479;
    wire [3:0] _5680;
    wire [3:0] _204;
    reg [3:0] _2821;
    reg [7:0] _2838;
    wire [7:0] _5684;
    wire [7:0] _205;
    reg [7:0] _5683;
    wire [7:0] _206;
    wire _5177;
    wire _5178;
    wire [7:0] _5179;
    wire _207;
    wire _3807;
    wire _3805;
    wire _3806;
    wire _3808;
    wire [7:0] _5181;
    wire [6:0] _5691;
    wire [7:0] _5692;
    wire [6:0] _5689;
    wire [7:0] _5690;
    wire [7:0] _5693;
    wire [7:0] _5694;
    wire [7:0] _5695;
    wire [7:0] _5696;
    wire [7:0] _5697;
    wire [7:0] _5685;
    wire [7:0] _5686;
    wire [7:0] _5687;
    wire [7:0] _5688;
    wire [7:0] _5698;
    wire [7:0] _208;
    reg [7:0] g_byte;
    wire [7:0] _5182;
    wire _5183;
    wire [7:0] _5191;
    wire _5176;
    wire [7:0] _5192;
    wire _5193;
    wire [2:0] _5706;
    wire [2:0] _5707;
    wire [2:0] _5708;
    wire [2:0] _5709;
    wire [2:0] _5710;
    wire [2:0] _5700;
    wire [2:0] _5701;
    wire [2:0] _5702;
    wire [2:0] _5703;
    wire [2:0] _5704;
    wire [2:0] _5711;
    wire [2:0] _5713;
    wire [2:0] _209;
    reg [2:0] g_bitpos;
    reg _5201;
    wire _5010;
    wire _5724;
    wire _5725;
    wire [4:0] _5720;
    wire _5722;
    wire _5717;
    wire _5719;
    wire _5723;
    wire _5726;
    wire [7:0] _5727;
    wire [7:0] _5728;
    wire [7:0] _210;
    reg [7:0] _5716;
    wire _5739;
    wire _5740;
    wire [4:0] _5735;
    wire _5737;
    wire _5732;
    wire _5734;
    wire _5738;
    wire _5741;
    wire [7:0] _5742;
    wire [7:0] _5743;
    wire [7:0] _211;
    reg [7:0] _5731;
    wire _5754;
    wire _5755;
    wire [4:0] _5750;
    wire _5752;
    wire _5747;
    wire _5749;
    wire _5753;
    wire _5756;
    wire [7:0] _5757;
    wire [7:0] _5758;
    wire [7:0] _212;
    reg [7:0] _5746;
    wire _5769;
    wire _5770;
    wire [4:0] _5765;
    wire _5767;
    wire _5762;
    wire _5764;
    wire _5768;
    wire _5771;
    wire [7:0] _5772;
    wire [7:0] _5773;
    wire [7:0] _213;
    reg [7:0] _5761;
    wire [31:0] _5934;
    wire [30:0] _5927;
    wire [31:0] _5929;
    wire _5920;
    wire _5921;
    wire [31:0] _5923;
    wire [30:0] _5917;
    wire [31:0] _5919;
    wire [31:0] _5924;
    wire _5781;
    wire _5782;
    wire [4:0] _5777;
    wire _5779;
    wire _5774;
    wire _5776;
    wire _5780;
    wire _5783;
    wire [7:0] _5784;
    wire [7:0] _5785;
    wire [7:0] _214;
    reg [7:0] _5656;
    wire [5:0] _5657;
    wire [5:0] _5913;
    wire _5914;
    wire _5915;
    wire [9:0] _5908;
    wire _5910;
    wire _5911;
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
    wire [7:0] _215;
    reg [7:0] _2198;
    wire _4916;
    wire _5907;
    wire _5912;
    wire _5916;
    wire [31:0] _5925;
    wire [31:0] _5926;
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
    wire [7:0] _216;
    reg [7:0] _5800;
    wire [5:0] _5827;
    wire [5:0] _5822;
    wire [5:0] _5823;
    wire [5:0] _5824;
    wire [5:0] _5825;
    wire [5:0] _5816;
    wire [5:0] _5817;
    wire [5:0] _5818;
    wire [5:0] _5819;
    wire [5:0] _5820;
    wire [5:0] _5826;
    wire [5:0] _5828;
    wire [5:0] _5830;
    wire [5:0] _217;
    reg [5:0] g_left;
    wire _2241;
    wire _2242;
    wire _5003;
    wire _5002;
    wire _5004;
    wire _5005;
    wire [31:0] _5930;
    wire _2168;
    wire [31:0] _5931;
    wire [31:0] _5932;
    wire _5841;
    wire _5842;
    wire [4:0] _5837;
    wire _5839;
    wire _5834;
    wire _5836;
    wire _5840;
    wire _5843;
    wire [7:0] _5844;
    wire [7:0] _5845;
    wire [7:0] _218;
    reg [7:0] _5833;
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
    wire [7:0] _219;
    reg [7:0] _5848;
    wire _5871;
    wire _5872;
    wire [4:0] _5867;
    wire _5869;
    wire _5864;
    wire _5866;
    wire _5870;
    wire _5873;
    wire [7:0] _5874;
    wire [7:0] _5875;
    wire [7:0] _220;
    reg [7:0] _5863;
    wire _5886;
    wire _5887;
    wire [4:0] _5882;
    wire _5884;
    wire _5879;
    wire _5881;
    wire _5885;
    wire _5888;
    wire [7:0] _5889;
    wire [7:0] _5890;
    wire [7:0] _221;
    reg [7:0] _5878;
    wire [31:0] _5900;
    wire _5897;
    wire _5898;
    wire [31:0] _5901;
    wire [30:0] _5894;
    wire [31:0] _5896;
    wire [31:0] _5902;
    wire [30:0] _5891;
    wire [31:0] _5893;
    wire [31:0] _5903;
    wire [31:0] _5904;
    wire [31:0] _5905;
    wire [31:0] _5906;
    wire [31:0] _5933;
    wire [31:0] _5935;
    wire [31:0] _5937;
    wire [31:0] _222;
    reg [31:0] g_crc;
    wire _5009;
    wire _5011;
    wire _5202;
    wire _5203;
    wire _5938;
    wire _5939;
    wire _5941;
    wire _5943;
    wire _223;
    reg g_last;
    wire _3908;
    wire _3905;
    wire _3909;
    wire _5945;
    wire _5946;
    wire _5947;
    wire _5949;
    wire _224;
    reg g_prev;
    wire _3902;
    wire _5950;
    wire _5951;
    wire _225;
    reg _3898;
    wire _3894;
    wire _5953;
    wire _5955;
    wire _5957;
    wire _226;
    reg _3892;
    wire _3888;
    wire _3889;
    wire _3893;
    wire _3895;
    wire _3899;
    wire _3887;
    wire _3903;
    wire _3910;
    wire _3911;
    wire _3912;
    wire [15:0] _5968;
    wire [15:0] _5959;
    wire [15:0] _5960;
    wire [15:0] _5961;
    wire [15:0] _5962;
    wire [15:0] _5963;
    wire [15:0] _5969;
    wire [15:0] _5971;
    wire [15:0] _227;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2236;
    wire _2243;
    wire [2:0] _5988;
    wire [2:0] _5989;
    wire [2:0] _6007;
    wire [2:0] _6009;
    wire [2:0] _228;
    reg [2:0] g_run;
    wire _2166;
    wire _6017;
    wire _6018;
    wire [4:0] _6013;
    wire _6015;
    wire _6010;
    wire _6012;
    wire _6016;
    wire _6019;
    wire [7:0] _6020;
    wire [7:0] _6021;
    wire [7:0] _229;
    reg [7:0] _2157;
    wire [1:0] _2158;
    wire _2160;
    wire _2161;
    wire _2167;
    wire _3799;
    wire _3800;
    wire _3803;
    wire _2150;
    wire _2151;
    reg _2147;
    wire _2148;
    wire _2140;
    wire _2139;
    wire _2138;
    wire _2137;
    wire _2136;
    wire _2135;
    wire _2134;
    wire _2133;
    wire [2:0] _2132;
    reg _2141;
    reg _2144;
    wire _2149;
    wire _2131;
    wire _2152;
    wire _2231;
    wire _2228;
    wire _2100;
    wire [17:0] _2077;
    wire [18:0] _2071;
    reg [18:0] _2074;
    wire _2075;
    wire _2076;
    wire [18:0] _2078;
    wire [17:0] _2069;
    wire _2067;
    wire _2068;
    wire [18:0] _2070;
    wire _2079;
    wire [17:0] _2064;
    wire _2059;
    wire _2058;
    wire _2060;
    wire [16:0] _2054;
    wire _2047;
    wire [1:0] _2048;
    wire [3:0] _2049;
    wire [7:0] _2050;
    wire [15:0] _2051;
    wire [16:0] _2052;
    wire [16:0] _2045;
    wire [16:0] _2053;
    wire _2038;
    wire _6102;
    wire _6099;
    wire _6100;
    wire _6101;
    wire _2103;
    wire _2104;
    wire [15:0] _2044;
    wire [15:0] _6085;
    wire [15:0] _6086;
    wire [15:0] _6087;
    wire [15:0] _6089;
    wire [15:0] _6091;
    wire _6068;
    wire [16:0] _6060;
    reg [16:0] _6063;
    wire [16:0] _6054;
    wire [16:0] _6056;
    reg [16:0] _6059;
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
    wire [7:0] _230;
    reg [7:0] _6024;
    wire [8:0] _6072;
    wire [7:0] _6074;
    wire [7:0] _6075;
    wire [7:0] _6076;
    wire [7:0] _6078;
    wire [7:0] _231;
    reg [7:0] _6045;
    wire [8:0] _6071;
    wire [8:0] _6073;
    wire _6079;
    wire _6080;
    wire _6081;
    wire _6083;
    wire _232;
    reg g_extra_0;
    wire [16:0] _6064;
    wire [16:0] _6050;
    wire _6065;
    wire _2106;
    wire _2107;
    wire _6048;
    wire _6047;
    wire _6049;
    wire _6066;
    wire _6069;
    wire _6046;
    wire _6070;
    wire [15:0] _6093;
    wire _6041;
    wire _6038;
    wire _6037;
    wire _6039;
    wire _6040;
    wire _6042;
    wire [15:0] _6094;
    wire [15:0] _6096;
    wire [15:0] _233;
    reg [15:0] g_ph;
    wire _2102;
    wire _2032;
    wire _2031;
    wire _2030;
    wire _2029;
    wire _2028;
    wire _2027;
    wire _2026;
    wire _2025;
    reg _2033;
    reg _2036;
    wire _2037;
    wire _2056;
    wire _2057;
    wire _2105;
    wire [17:0] _2096;
    wire _2094;
    wire _2095;
    wire [18:0] _2097;
    wire [17:0] _2092;
    wire [14:0] _2083;
    wire [15:0] _2084;
    reg [15:0] _2087;
    wire [18:0] _2089;
    wire _2090;
    wire _2091;
    wire [18:0] _2093;
    wire _2098;
    wire _6097;
    wire _6098;
    wire _6103;
    wire _6105;
    wire _234;
    reg g_hoff;
    wire _2039;
    wire [16:0] _2055;
    wire [18:0] _2061;
    wire _2062;
    wire _2063;
    wire [18:0] _2065;
    wire [17:0] _2020;
    wire [18:0] _2013;
    wire _6113;
    wire _6114;
    wire [4:0] _6109;
    wire _6111;
    wire _6106;
    wire _6108;
    wire _6112;
    wire _6115;
    wire [7:0] _6116;
    wire [7:0] _6117;
    wire [7:0] _235;
    reg [7:0] _2004;
    wire _6125;
    wire _6126;
    wire [4:0] _6121;
    wire _6123;
    wire _6118;
    wire _6120;
    wire _6124;
    wire _6127;
    wire [7:0] _6128;
    wire [7:0] _6129;
    wire [7:0] _236;
    reg [7:0] _2001;
    wire [15:0] _2005;
    wire [14:0] _2006;
    wire [15:0] _2007;
    wire [18:0] _2008;
    wire [16:0] _2009;
    wire [18:0] _2011;
    wire [18:0] _2014;
    reg [18:0] _2017;
    wire _2018;
    wire _2019;
    wire [18:0] _2021;
    wire _2066;
    wire _2080;
    wire _776;
    wire _1995;
    wire _1994;
    wire _1996;
    wire _2081;
    wire _2099;
    wire _2101;
    wire _2227;
    wire _2229;
    wire _2232;
    wire [1:0] _1988;
    wire _1990;
    wire _1991;
    wire _1992;
    wire _1984;
    reg _1981;
    wire _1974;
    wire _1973;
    wire _1972;
    wire _1971;
    wire _1970;
    wire _1969;
    wire _1968;
    wire _1967;
    wire _6137;
    wire _6138;
    wire [4:0] _6133;
    wire _6135;
    wire _6130;
    wire _6132;
    wire _6136;
    wire _6139;
    wire [7:0] _6140;
    wire [7:0] _6141;
    wire [7:0] _237;
    reg [7:0] _1965;
    wire [2:0] _1966;
    reg _1975;
    reg _1978;
    wire _1982;
    wire _1983;
    wire _1985;
    wire _1993;
    wire _2233;
    wire _1962;
    wire _2234;
    wire _2225;
    wire _6380;
    wire _2423;
    wire _6212;
    wire _6213;
    wire _6209;
    wire _6210;
    wire _6214;
    wire _6216;
    wire _1572;
    wire [11:0] _6167;
    wire [11:0] _6168;
    wire [11:0] _6169;
    wire [11:0] _6170;
    wire [11:0] _6156;
    wire [11:0] _6157;
    wire [11:0] _6171;
    wire [11:0] _238;
    reg [11:0] _6151;
    wire [11:0] _6175;
    wire [11:0] _6176;
    wire [7:0] _6152;
    wire [15:0] _6153;
    wire [11:0] _6154;
    wire [11:0] _6172;
    wire [11:0] _6173;
    wire [11:0] _6174;
    wire [11:0] _6177;
    wire [11:0] _239;
    reg [11:0] _1559;
    wire [12:0] _1560;
    wire _1566;
    wire _1567;
    wire _6183;
    wire _6184;
    wire _6179;
    wire _6181;
    wire _6185;
    wire _240;
    reg _1556;
    wire _6189;
    wire _241;
    reg _6188;
    wire _6190;
    wire _6191;
    wire _242;
    reg _2815;
    wire _6192;
    wire _243;
    wire _1568;
    wire _1569;
    wire _1570;
    wire _6196;
    wire _6197;
    wire _6194;
    wire _6198;
    wire _244;
    reg _6164;
    wire _6165;
    wire _6160;
    wire _6158;
    wire _6161;
    wire _6166;
    wire _6205;
    wire _6206;
    wire _1545;
    wire _1546;
    wire _6201;
    wire _6147;
    wire _6143;
    wire _6144;
    wire _6145;
    wire _6148;
    wire _6203;
    wire _6207;
    wire _245;
    reg _1553;
    wire _1571;
    wire _1573;
    wire _6218;
    wire _6220;
    wire _246;
    reg _2460;
    wire _2455;
    wire _2456;
    wire _2452;
    wire _2453;
    wire _2454;
    wire _2457;
    wire f_pkt_gh;
    wire _6360;
    wire _6358;
    wire _6352;
    wire _2447;
    wire _2448;
    wire _1944;
    wire _1945;
    wire [12:0] _1939;
    wire _6228;
    wire _6229;
    wire [4:0] _6224;
    wire _6226;
    wire _6221;
    wire _6223;
    wire _6227;
    wire _6230;
    wire [7:0] _6231;
    wire [7:0] _6232;
    wire [7:0] _247;
    reg [7:0] _1935;
    wire _6240;
    wire _6241;
    wire [4:0] _6236;
    wire _6238;
    wire _6233;
    wire _6235;
    wire _6239;
    wire _6242;
    wire [7:0] _6243;
    wire [7:0] _6244;
    wire [7:0] _248;
    reg [7:0] _1932;
    wire [15:0] _1936;
    wire [11:0] _1937;
    wire [12:0] _1938;
    wire [12:0] f_pkt_addr1;
    wire _1941;
    wire _1942;
    wire _6252;
    wire _6253;
    wire [4:0] _6248;
    wire _6250;
    wire _6245;
    wire _6247;
    wire _6251;
    wire _6254;
    wire [7:0] _6255;
    wire [7:0] _6256;
    wire [7:0] _249;
    reg [7:0] _1926;
    wire [15:0] _1927;
    wire [11:0] _1928;
    wire [11:0] _6270;
    wire [11:0] _6267;
    wire _6265;
    wire [11:0] _6268;
    wire _1917;
    wire f_pkt_wr1;
    wire _6258;
    wire _6260;
    wire _6262;
    wire _250;
    reg f_pkt_wv1;
    wire _1896;
    wire _1919;
    wire _1891;
    wire _1885;
    wire [2:0] _1879;
    wire _1874;
    wire g_tx_bit_0;
    wire _1875;
    wire _1876;
    wire _1877;
    wire [2:0] _1880;
    wire _1882;
    wire _1883;
    wire _1844;
    wire _1884;
    wire _1886;
    reg _1889;
    wire _1837;
    wire g_rx_push;
    reg _1841;
    wire _1890;
    wire f_pkt_push1;
    wire _1920;
    wire f_pkt_acc1;
    wire [11:0] _6271;
    wire [11:0] _6273;
    wire [11:0] _251;
    reg [11:0] _1923;
    wire _1929;
    wire _1943;
    wire _1946;
    wire _6280;
    wire _6282;
    wire _6284;
    wire _252;
    reg _2443;
    wire _2444;
    wire _2439;
    wire _6286;
    wire _6288;
    wire _253;
    reg _2432;
    wire _2428;
    wire _2429;
    wire _2433;
    wire _2435;
    wire _2440;
    wire _2445;
    wire f_pkt_tx_req1;
    wire _2449;
    wire _2296;
    wire _2297;
    wire [12:0] _2291;
    wire _6296;
    wire _6297;
    wire [4:0] _6292;
    wire _6294;
    wire _6289;
    wire _6291;
    wire _6295;
    wire _6298;
    wire [7:0] _6299;
    wire [7:0] _6300;
    wire [7:0] _254;
    reg [7:0] _2287;
    wire _6308;
    wire _6309;
    wire [4:0] _6304;
    wire _6306;
    wire _6301;
    wire _6303;
    wire _6307;
    wire _6310;
    wire [7:0] _6311;
    wire [7:0] _6312;
    wire [7:0] _255;
    reg [7:0] _2284;
    wire [15:0] _2288;
    wire [11:0] _2289;
    wire [12:0] _2290;
    wire [12:0] f_pkt_addr0;
    wire _2293;
    wire _2294;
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
    wire [7:0] _256;
    reg [7:0] _2278;
    wire [15:0] _2279;
    wire [11:0] _2280;
    wire [11:0] _6332;
    wire [11:0] _6329;
    wire _6327;
    wire [11:0] _6330;
    wire [11:0] _6333;
    wire [11:0] _6335;
    wire [11:0] _257;
    reg [11:0] _2275;
    wire _2281;
    wire _2295;
    wire _2298;
    wire _2418;
    wire _2413;
    wire _2408;
    wire _6343;
    wire _6345;
    wire _258;
    reg _2406;
    wire _2402;
    wire _2403;
    wire _2407;
    wire _2409;
    wire _2414;
    wire _2419;
    wire f_pkt_tx_req0;
    wire _2425;
    wire _2426;
    wire _2427;
    wire f_pkt_g1;
    wire [1:0] _6348;
    wire [1:0] _6350;
    wire [1:0] _259;
    reg [1:0] _1915;
    wire _2269;
    wire _1911;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2267;
    wire _2271;
    wire _2262;
    wire f_pkt_push0;
    wire _2272;
    wire f_pkt_acc0;
    wire _6354;
    wire _6356;
    wire _260;
    reg f_pkt_wv0;
    wire _2421;
    wire _2422;
    wire _6357;
    wire _6359;
    wire _6361;
    wire _6363;
    wire _261;
    reg _1899;
    wire _2400;
    wire _1901;
    wire f_fetch_rd;
    wire _1903;
    wire _1910;
    wire _2399;
    wire _2401;
    wire f_pkt_g0;
    wire _6364;
    wire _6366;
    wire _6368;
    wire _262;
    reg _2417;
    wire _6373;
    wire _6369;
    wire _6370;
    wire _6371;
    wire _6375;
    wire _6326;
    wire _6377;
    wire _6339;
    wire _6337;
    wire _6340;
    wire _6341;
    wire _6379;
    wire _263;
    reg _2412;
    wire _6381;
    wire _264;
    wire _2220;
    wire _6389;
    wire _6390;
    wire [4:0] _6385;
    wire _6387;
    wire _6382;
    wire _6384;
    wire _6388;
    wire _6391;
    wire [7:0] _6392;
    wire [7:0] _6393;
    wire [7:0] _265;
    reg [7:0] _2218;
    wire _2219;
    wire _2221;
    wire _1987;
    wire _2222;
    wire _2223;
    wire _2224;
    wire _2226;
    wire _2235;
    wire _3804;
    wire _3810;
    wire _3814;
    wire _3831;
    wire _3796;
    wire _3794;
    wire _3797;
    wire _6394;
    wire _6395;
    wire _266;
    wire _6397;
    wire [4:0] _6400;
    wire [4:0] _267;
    reg [4:0] _4346;
    reg [8:0] _4556;
    wire [7:0] _4557;
    wire _5234;
    wire _5235;
    wire [7:0] _5236;
    wire _268;
    wire _3823;
    wire _3821;
    wire _3822;
    wire _3824;
    wire [7:0] _5238;
    wire [6:0] _6407;
    wire [7:0] _6408;
    wire [6:0] _6405;
    wire [7:0] _6406;
    wire [7:0] _6409;
    wire [7:0] _6410;
    wire [7:0] _6411;
    wire [7:0] _6412;
    wire [7:0] _6413;
    wire [7:0] _6401;
    wire [7:0] _6402;
    wire [7:0] _6403;
    wire [7:0] _6404;
    wire [7:0] _6414;
    wire [7:0] _269;
    reg [7:0] g_byte_0;
    wire [7:0] _5239;
    wire _5240;
    wire [7:0] _5248;
    wire _5233;
    wire [7:0] _5249;
    wire _5250;
    wire [2:0] _6422;
    wire [5:0] _1828;
    wire [5:0] _1824;
    wire _1829;
    wire _1830;
    wire [9:0] _1820;
    wire _1822;
    wire _1823;
    wire _1831;
    wire _1832;
    wire [2:0] _6423;
    wire [2:0] _6424;
    wire [2:0] _6425;
    wire [2:0] _6426;
    wire [2:0] _6416;
    wire [2:0] _6417;
    wire [2:0] _6418;
    wire [2:0] _6419;
    wire [2:0] _6420;
    wire [2:0] _6427;
    wire [2:0] _6429;
    wire [2:0] _270;
    reg [2:0] g_bitpos_0;
    reg _5258;
    wire _4870;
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
    wire [7:0] _271;
    reg [7:0] _6432;
    wire _6455;
    wire _6456;
    wire [4:0] _6451;
    wire _6453;
    wire _6448;
    wire _6450;
    wire _6454;
    wire _6457;
    wire [7:0] _6458;
    wire [7:0] _6459;
    wire [7:0] _272;
    reg [7:0] _6447;
    wire _6470;
    wire _6471;
    wire [4:0] _6466;
    wire _6468;
    wire _6463;
    wire _6465;
    wire _6469;
    wire _6472;
    wire [7:0] _6473;
    wire [7:0] _6474;
    wire [7:0] _273;
    reg [7:0] _6462;
    wire _6485;
    wire _6486;
    wire [4:0] _6481;
    wire _6483;
    wire _6478;
    wire _6480;
    wire _6484;
    wire _6487;
    wire [7:0] _6488;
    wire [7:0] _6489;
    wire [7:0] _274;
    reg [7:0] _6477;
    wire [31:0] _6650;
    wire [30:0] _6643;
    wire [31:0] _6645;
    wire _6636;
    wire _6637;
    wire [31:0] _6639;
    wire [30:0] _6633;
    wire [31:0] _6635;
    wire [31:0] _6640;
    wire _6497;
    wire _6498;
    wire [4:0] _6493;
    wire _6495;
    wire _6490;
    wire _6492;
    wire _6496;
    wire _6499;
    wire [7:0] _6500;
    wire [7:0] _6501;
    wire [7:0] _275;
    reg [7:0] _5421;
    wire [5:0] _5422;
    wire [5:0] _6629;
    wire _6630;
    wire _6631;
    wire [9:0] _6624;
    wire _6626;
    wire _6627;
    wire _6509;
    wire _6510;
    wire [4:0] _6505;
    wire _6507;
    wire _6502;
    wire _6504;
    wire _6508;
    wire _6511;
    wire [7:0] _6512;
    wire [7:0] _6513;
    wire [7:0] _276;
    reg [7:0] _1827;
    wire _4770;
    wire _6623;
    wire _6628;
    wire _6632;
    wire [31:0] _6641;
    wire _1798;
    wire _1819;
    wire [31:0] _6642;
    wire _6524;
    wire _6525;
    wire [4:0] _6520;
    wire _6522;
    wire _6517;
    wire _6519;
    wire _6523;
    wire _6526;
    wire [7:0] _6527;
    wire [7:0] _6528;
    wire [7:0] _277;
    reg [7:0] _6516;
    wire [5:0] _6543;
    wire [5:0] _6538;
    wire [5:0] _6539;
    wire [5:0] _6540;
    wire [5:0] _6541;
    wire [5:0] _6532;
    wire [5:0] _6533;
    wire [5:0] _6534;
    wire [5:0] _6535;
    wire [5:0] _6536;
    wire [5:0] _6542;
    wire [5:0] _6544;
    wire [5:0] _6546;
    wire [5:0] _278;
    reg [5:0] g_left_0;
    wire _1870;
    wire _1871;
    wire _4863;
    wire _4862;
    wire _4864;
    wire _4865;
    wire [31:0] _6646;
    wire _1797;
    wire [31:0] _6647;
    wire [31:0] _6648;
    wire _6557;
    wire _6558;
    wire [4:0] _6553;
    wire _6555;
    wire _6550;
    wire _6552;
    wire _6556;
    wire _6559;
    wire [7:0] _6560;
    wire [7:0] _6561;
    wire [7:0] _279;
    reg [7:0] _6549;
    wire _6572;
    wire _6573;
    wire [4:0] _6568;
    wire _6570;
    wire _6565;
    wire _6567;
    wire _6571;
    wire _6574;
    wire [7:0] _6575;
    wire [7:0] _6576;
    wire [7:0] _280;
    reg [7:0] _6564;
    wire _6587;
    wire _6588;
    wire [4:0] _6583;
    wire _6585;
    wire _6580;
    wire _6582;
    wire _6586;
    wire _6589;
    wire [7:0] _6590;
    wire [7:0] _6591;
    wire [7:0] _281;
    reg [7:0] _6579;
    wire _6602;
    wire _6603;
    wire [4:0] _6598;
    wire _6600;
    wire _6595;
    wire _6597;
    wire _6601;
    wire _6604;
    wire [7:0] _6605;
    wire [7:0] _6606;
    wire [7:0] _282;
    reg [7:0] _6594;
    wire [31:0] _6616;
    wire _6613;
    wire _6614;
    wire [31:0] _6617;
    wire [30:0] _6610;
    wire [31:0] _6612;
    wire [31:0] _6618;
    wire [30:0] _6607;
    wire [31:0] _6609;
    wire [31:0] _6619;
    wire [31:0] _6620;
    wire [31:0] _6621;
    wire [31:0] _6622;
    wire [31:0] _6649;
    wire [31:0] _6651;
    wire [31:0] _6653;
    wire [31:0] _283;
    reg [31:0] g_crc_0;
    wire _4869;
    wire _4871;
    wire _5259;
    wire _5260;
    wire _6654;
    wire _6655;
    wire _6657;
    wire _6659;
    wire _284;
    reg g_last_0;
    wire _3965;
    wire _3962;
    wire _3966;
    wire _6661;
    wire _6662;
    wire _6663;
    wire _6665;
    wire _285;
    reg g_prev_0;
    wire _3959;
    wire _6666;
    wire _6667;
    wire _286;
    reg _3955;
    wire _3951;
    wire _6669;
    wire _6671;
    wire _6673;
    wire _287;
    reg _3949;
    wire _3945;
    wire _3946;
    wire _3950;
    wire _3952;
    wire _3956;
    wire _3944;
    wire _3960;
    wire _3967;
    wire _3968;
    wire _3969;
    wire [15:0] _6684;
    wire [15:0] _6675;
    wire [15:0] _6676;
    wire [15:0] _6677;
    wire [15:0] _6678;
    wire [15:0] _6679;
    wire [15:0] _6685;
    wire [15:0] _6687;
    wire [15:0] _288;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1865;
    wire _1872;
    wire [2:0] _6704;
    wire [2:0] _6705;
    wire [2:0] _6723;
    wire [2:0] _6725;
    wire [2:0] _289;
    reg [2:0] g_run_0;
    wire _1795;
    wire _6733;
    wire _6734;
    wire [4:0] _6729;
    wire _6731;
    wire _6726;
    wire _6728;
    wire _6732;
    wire _6735;
    wire [7:0] _6736;
    wire [7:0] _6737;
    wire [7:0] _290;
    reg [7:0] _1786;
    wire [1:0] _1787;
    wire _1789;
    wire _1790;
    wire _1796;
    wire _3815;
    wire _3816;
    wire _3819;
    wire _1779;
    wire _1780;
    reg _1776;
    wire _1777;
    wire _1769;
    wire _1768;
    wire _1767;
    wire _1766;
    wire _1765;
    wire _1764;
    wire _1763;
    wire _1762;
    wire [2:0] _1761;
    reg _1770;
    reg _1773;
    wire _1778;
    wire _1760;
    wire _1781;
    wire _1860;
    wire _1735;
    wire _1736;
    wire _1857;
    wire _1856;
    wire _1858;
    wire _1861;
    wire _1862;
    wire _1863;
    wire _1854;
    wire _1853;
    wire _1855;
    wire _1864;
    wire _3820;
    wire _3826;
    wire _6738;
    wire _6739;
    wire _6740;
    wire _6744;
    wire _6264;
    wire _6746;
    wire _6277;
    wire _6275;
    wire _6278;
    wire _6279;
    wire _6748;
    wire _291;
    reg _2438;
    wire _6750;
    wire _292;
    wire _1849;
    wire _6758;
    wire _6759;
    wire [4:0] _6754;
    wire _6756;
    wire _6751;
    wire _6753;
    wire _6757;
    wire _6760;
    wire [7:0] _6761;
    wire [7:0] _6762;
    wire [7:0] _293;
    reg [7:0] _1847;
    wire _1848;
    wire _1850;
    wire _1851;
    wire _1852;
    wire _5303;
    wire _5302;
    wire _5304;
    wire _5305;
    wire _5307;
    wire [15:0] _6773;
    wire [15:0] _6775;
    wire [15:0] _294;
    reg [15:0] g_ph_0;
    wire _1731;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire _1655;
    wire [7:0] _296;
    reg [7:0] _1653;
    wire _1654;
    reg _1662;
    reg _1665;
    wire _1666;
    wire _1685;
    wire _1686;
    wire _1734;
    wire [17:0] _1725;
    wire _1723;
    wire _1724;
    wire [18:0] _1726;
    wire [17:0] _1721;
    wire [14:0] _1712;
    wire [15:0] _1713;
    reg [15:0] _1716;
    wire [18:0] _1718;
    wire _1719;
    wire _1720;
    wire [18:0] _1722;
    wire _1727;
    wire _6776;
    wire _6777;
    wire _6782;
    wire _6784;
    wire _297;
    reg g_hoff_0;
    wire _1668;
    wire [16:0] _1684;
    wire [18:0] _1690;
    wire _1691;
    wire _1692;
    wire [18:0] _1694;
    wire [17:0] _1646;
    wire [18:0] _1639;
    wire _6792;
    wire _6793;
    wire [4:0] _6788;
    wire _6790;
    wire _6785;
    wire _6787;
    wire _6791;
    wire _6794;
    wire [7:0] _6795;
    wire [7:0] _6796;
    wire [7:0] _298;
    reg [7:0] _1630;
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
    wire [7:0] _299;
    reg [7:0] _1627;
    wire [15:0] _1631;
    wire [14:0] _1632;
    wire [15:0] _1633;
    wire [18:0] _1634;
    wire [16:0] _1635;
    wire [18:0] _1637;
    wire [18:0] _1640;
    reg [18:0] _1643;
    wire _1644;
    wire _1645;
    wire [18:0] _1647;
    wire _1695;
    wire _1709;
    wire _790;
    wire _1621;
    wire _1620;
    wire _1622;
    wire _1710;
    wire _1728;
    wire _1730;
    wire _1756;
    wire [1:0] _1614;
    wire _1616;
    wire _1617;
    wire _1618;
    wire _1610;
    reg _1607;
    wire _1600;
    wire _1599;
    wire _1598;
    wire _1597;
    wire _1596;
    wire _1595;
    wire _1594;
    wire _1593;
    wire _6816;
    wire _6817;
    wire [4:0] _6812;
    wire _6814;
    wire _6809;
    wire _6811;
    wire _6815;
    wire _6818;
    wire [7:0] _6819;
    wire [7:0] _6820;
    wire [7:0] _300;
    reg [7:0] _1591;
    wire [2:0] _1592;
    reg _1601;
    reg _1604;
    wire _1608;
    wire _1609;
    wire _1611;
    wire _1619;
    wire _1759;
    wire _1588;
    wire _1782;
    wire _6828;
    wire _6829;
    wire [4:0] _6824;
    wire _6826;
    wire _6821;
    wire _6823;
    wire _6827;
    wire _6830;
    wire [7:0] _6831;
    wire [7:0] _6832;
    wire [7:0] _301;
    reg [7:0] _1585;
    wire _1586;
    wire _1582;
    wire _1587;
    wire _1783;
    wire [1:0] _6894;
    wire _1843;
    wire [1:0] _6896;
    wire _6530;
    wire [1:0] _6903;
    wire _3921;
    wire [1:0] _6910;
    wire _3664;
    wire _3665;
    wire [1:0] _6912;
    wire [1:0] _302;
    reg [1:0] g_mode;
    wire _1613;
    wire _2434;
    wire [1:0] _6913;
    wire [1:0] _303;
    wire _6921;
    wire _6922;
    wire [4:0] _6917;
    wire _6919;
    wire _6914;
    wire _6916;
    wire _6920;
    wire _6923;
    wire [7:0] _6924;
    wire _4078;
    wire _4079;
    wire [7:0] _6925;
    wire [7:0] _304;
    reg [7:0] _1959;
    wire _1960;
    wire _3865;
    wire _3866;
    wire _3868;
    wire _3870;
    wire _3874;
    wire _3875;
    wire _3878;
    wire [1:0] _6939;
    wire [1:0] _6991;
    wire _2214;
    wire [1:0] _6993;
    wire _5814;
    wire [1:0] _7000;
    wire _3864;
    wire [1:0] _7007;
    wire [2:0] _2552;
    wire [2:0] _2551;
    wire [2:0] _2550;
    wire [2:0] _2549;
    reg [2:0] f_w_tx_pin;
    wire _2545;
    wire _2544;
    wire _2543;
    wire _2542;
    reg _2546;
    wire _6926;
    wire _6927;
    wire [2:0] _6929;
    wire [2:0] _305;
    wire _3622;
    wire _3623;
    wire [1:0] _7009;
    wire [1:0] _306;
    reg [1:0] g_mode_0;
    wire _1956;
    wire _1961;
    wire _2154;
    wire _2169;
    wire _2190;
    wire _2203;
    wire g_rx_push_0;
    reg _2212;
    wire _2261;
    wire _3615;
    wire _5106;
    wire _7011;
    wire [7:0] _7012;
    wire [7:0] _7013;
    wire [7:0] _307;
    reg [7:0] _1384;
    wire _3616;
    wire _5107;
    wire _308;
    wire _4360;
    wire _4362;
    wire _7014;
    wire [5:0] _7020;
    reg [5:0] _7023;
    wire [5:0] _309;
    wire f_tx_empty;
    wire _7030;
    wire _7032;
    wire _7027;
    wire [1:0] _3791;
    wire [111:0] _887;
    wire [1:0] _3789;
    wire [111:0] _881;
    wire [1:0] _3788;
    wire [1:0] _3787;
    wire [1:0] _3786;
    reg [1:0] _3790;
    wire [1:0] f_a_tx_op;
    wire _7025;
    wire _7028;
    wire _7029;
    wire _7033;
    wire _310;
    reg f_tx_last;
    wire _995;
    wire _994;
    wire _996;
    wire _997;
    wire _998;
    wire [3:0] _992;
    reg _999;
    wire _1000;
    wire [15:0] _987;
    wire _989;
    wire [15:0] _978;
    wire [16:0] _979;
    wire [16:0] _980;
    reg [16:0] _983;
    wire _984;
    wire _985;
    wire [15:0] _974;
    wire _976;
    wire [16:0] _967;
    wire [15:0] _925;
    wire [16:0] _926;
    wire [16:0] _968;
    reg [16:0] _971;
    wire [16:0] _923;
    wire _972;
    wire _973;
    wire _977;
    wire _986;
    wire [15:0] _7054;
    wire [15:0] _7048;
    wire _7044;
    wire _7045;
    wire _7046;
    wire [15:0] _7049;
    wire _7041;
    wire _7042;
    wire [15:0] _7055;
    wire [15:0] _7057;
    wire [15:0] _311;
    reg [15:0] _430;
    wire _1228;
    wire [2:0] _1230;
    wire _1225;
    wire [2:0] _1227;
    wire _1231;
    wire [2:0] _1232;
    wire _1220;
    wire [2:0] _1222;
    wire _1217;
    wire [2:0] _1219;
    wire _1223;
    wire [2:0] _1224;
    wire _1233;
    wire [2:0] _1234;
    wire _1210;
    wire [2:0] _1212;
    wire _1207;
    wire [2:0] _1209;
    wire _1213;
    wire [2:0] _1214;
    wire _1202;
    wire [2:0] _1204;
    wire [111:0] _1197;
    wire [7:0] _1198;
    wire _1199;
    wire [2:0] _1201;
    wire _1205;
    wire [2:0] _1206;
    wire _1215;
    wire [2:0] _1216;
    wire _1235;
    wire [2:0] _1236;
    reg [2:0] f_adjage3;
    wire _1101;
    wire [2:0] _1103;
    wire _1098;
    wire [2:0] _1100;
    wire _1104;
    wire [2:0] _1105;
    wire _1093;
    wire [2:0] _1095;
    wire _1090;
    wire [2:0] _1092;
    wire _1096;
    wire [2:0] _1097;
    wire _1106;
    wire [2:0] _1107;
    wire _1083;
    wire [2:0] _1085;
    wire _1080;
    wire [2:0] _1082;
    wire _1086;
    wire [2:0] _1087;
    wire _1075;
    wire [2:0] _1077;
    wire [111:0] _1067;
    wire [7:0] _1071;
    wire _1072;
    wire [2:0] _1074;
    wire _1078;
    wire [2:0] _1079;
    wire _1088;
    wire [2:0] _1089;
    wire _1108;
    wire [2:0] _1109;
    reg [2:0] f_adjage2;
    wire _958;
    wire [2:0] _960;
    wire _955;
    wire [2:0] _957;
    wire _961;
    wire [2:0] _962;
    wire _950;
    wire [2:0] _952;
    wire _947;
    wire [2:0] _949;
    wire _953;
    wire [2:0] _954;
    wire _963;
    wire [2:0] _964;
    wire _940;
    wire [2:0] _942;
    wire _937;
    wire [2:0] _939;
    wire _943;
    wire [2:0] _944;
    wire _932;
    wire [2:0] _934;
    wire [111:0] _924;
    wire [7:0] _928;
    wire _929;
    wire [2:0] _931;
    wire _935;
    wire [2:0] _936;
    wire _945;
    wire [2:0] _946;
    wire _965;
    wire [2:0] _966;
    reg [2:0] f_adjage1;
    wire [2:0] _689;
    wire [2:0] _686;
    wire _7059;
    wire [2:0] _7061;
    wire _7058;
    wire [2:0] _7062;
    wire [2:0] _312;
    reg [2:0] f_tage0;
    wire _681;
    wire _682;
    wire _676;
    wire _683;
    wire _684;
    wire [2:0] _687;
    wire _673;
    wire _674;
    wire _672;
    wire _675;
    wire [2:0] _690;
    wire _669;
    wire _670;
    wire [2:0] _691;
    wire _667;
    wire [2:0] _692;
    wire [2:0] _663;
    wire [2:0] _660;
    wire _7064;
    wire [2:0] _7066;
    wire _7063;
    wire [2:0] _7067;
    wire [2:0] _313;
    reg [2:0] f_tage1;
    wire _655;
    wire _656;
    wire _650;
    wire _657;
    wire _658;
    wire [2:0] _661;
    wire _647;
    wire _648;
    wire _646;
    wire _649;
    wire [2:0] _664;
    wire _643;
    wire _644;
    wire [2:0] _665;
    wire _641;
    wire [2:0] _666;
    wire _693;
    wire [2:0] _694;
    wire [2:0] _635;
    wire [2:0] _632;
    wire _7069;
    wire [2:0] _7071;
    wire _7068;
    wire [2:0] _7072;
    wire [2:0] _314;
    reg [2:0] f_tage2;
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
    wire _616;
    wire [2:0] _637;
    wire _613;
    wire [2:0] _638;
    wire [2:0] _609;
    wire [2:0] _606;
    wire _7074;
    wire [2:0] _7076;
    wire _7073;
    wire [2:0] _7077;
    wire [2:0] _315;
    reg [2:0] f_tage3;
    wire _601;
    wire _602;
    wire _596;
    wire _603;
    wire _604;
    wire [2:0] _607;
    wire _593;
    wire _594;
    wire _592;
    wire _595;
    wire [2:0] _610;
    wire _589;
    wire _590;
    wire [2:0] _611;
    wire _587;
    wire [2:0] _612;
    wire _639;
    wire [2:0] _640;
    wire _695;
    wire [2:0] _696;
    wire [2:0] _579;
    wire [2:0] _576;
    wire _7079;
    wire [2:0] _7081;
    wire _7078;
    wire [2:0] _7082;
    wire [2:0] _316;
    reg [2:0] f_tage4;
    wire _571;
    wire _572;
    wire _566;
    wire _573;
    wire _574;
    wire [2:0] _577;
    wire _563;
    wire _564;
    wire _562;
    wire _565;
    wire [2:0] _580;
    wire _559;
    wire _560;
    wire [2:0] _581;
    wire _557;
    wire [2:0] _582;
    wire [2:0] _553;
    wire [2:0] _550;
    wire _7084;
    wire [2:0] _7086;
    wire _7083;
    wire [2:0] _7087;
    wire [2:0] _317;
    reg [2:0] f_tage5;
    wire _545;
    wire _546;
    wire _540;
    wire _547;
    wire _548;
    wire [2:0] _551;
    wire _537;
    wire _538;
    wire _536;
    wire _539;
    wire [2:0] _554;
    wire _533;
    wire _534;
    wire [2:0] _555;
    wire _531;
    wire [2:0] _556;
    wire _583;
    wire [2:0] _584;
    wire [2:0] _525;
    wire [2:0] _522;
    wire _7089;
    wire [2:0] _7091;
    wire _7088;
    wire [2:0] _7092;
    wire [2:0] _318;
    reg [2:0] f_tage6;
    wire _517;
    wire _518;
    wire _512;
    wire _519;
    wire _520;
    wire [2:0] _523;
    wire _509;
    wire _510;
    wire _508;
    wire _511;
    wire [2:0] _526;
    wire _505;
    wire _506;
    wire [2:0] _527;
    wire _503;
    wire [2:0] _528;
    wire [2:0] _499;
    wire [2:0] _496;
    wire _7094;
    wire [2:0] _7096;
    wire _7093;
    wire [2:0] _7097;
    wire [2:0] _319;
    reg [2:0] f_tage7;
    wire _477;
    wire _478;
    wire _472;
    wire _479;
    wire _494;
    wire [2:0] _497;
    wire _469;
    wire _470;
    wire _468;
    wire _471;
    wire [2:0] _500;
    wire _465;
    wire _466;
    wire [2:0] _501;
    wire _7100;
    wire [127:0] _7101;
    wire _7098;
    wire [127:0] _7102;
    wire [127:0] _320;
    reg [127:0] _387;
    wire _454;
    wire _455;
    wire [127:0] _456;
    wire _7105;
    wire [127:0] _7106;
    wire _7103;
    wire [127:0] _7107;
    wire [127:0] _321;
    reg [127:0] _384;
    wire _450;
    wire _451;
    wire [127:0] _452;
    wire _7110;
    wire [127:0] _7111;
    wire _7108;
    wire [127:0] _7112;
    wire [127:0] _322;
    reg [127:0] _381;
    wire _446;
    wire _447;
    wire [127:0] _448;
    wire _442;
    wire _443;
    wire [127:0] _444;
    wire [511:0] _457;
    wire [111:0] _458;
    wire [7:0] _462;
    wire _463;
    wire [2:0] _502;
    wire _529;
    wire [2:0] _530;
    wire _585;
    wire [2:0] _586;
    wire _697;
    wire [2:0] _698;
    reg [2:0] f_adjage0;
    reg [2:0] _7051;
    wire [2:0] _7053;
    wire [15:0] _7127;
    wire [15:0] _7124;
    wire _7120;
    wire _7121;
    wire [8:0] _491;
    wire _492;
    wire [5:0] _489;
    wire [5:0] _488;
    wire _490;
    wire [8:0] _7113;
    wire [8:0] _7114;
    wire [8:0] _7116;
    wire [8:0] _323;
    reg [8:0] _484;
    wire [2:0] _485;
    wire _487;
    wire [1:0] _481;
    reg f_tick;
    wire _7122;
    wire [15:0] _7125;
    wire _7117;
    wire _7118;
    wire [15:0] _7128;
    wire [15:0] _7130;
    wire [15:0] _324;
    reg [15:0] _427;
    wire [1:0] _919;
    reg [15:0] _920;
    wire _922;
    wire _990;
    reg [7:0] _412;
    wire [7:0] f_chg_now;
    wire _7132;
    wire [7:0] _7134;
    wire _7131;
    wire [7:0] _7135;
    wire [7:0] _7137;
    wire [7:0] _325;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _913;
    wire _915;
    wire _916;
    wire [7:0] f_chgmask1;
    wire _912;
    wire _917;
    wire [7:0] _906;
    wire [7:0] _904;
    wire [7:0] _327;
    reg [7:0] _393;
    reg [7:0] _396;
    wire [7:0] _905;
    wire [7:0] _907;
    wire _909;
    wire [111:0] _875;
    wire f_valid1;
    wire _910;
    wire _918;
    wire _991;
    wire _1001;
    wire _1040;
    wire _1041;
    wire _1045;
    wire f_fire1;
    wire [1:0] _1194;
    wire [1:0] f_winner;
    reg [2:0] _7038;
    wire [2:0] f_a_rst;
    wire _7138;
    wire _2513;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7139;
    wire [15:0] _7149;
    wire [15:0] _7151;
    wire [15:0] _328;
    reg [15:0] f_clk0;
    wire [1:0] _2749;
    reg [15:0] _2750;
    wire [15:0] _2748;
    wire _2751;
    wire [63:0] _480;
    wire _2746;
    wire _2744;
    wire _2745;
    wire _2747;
    wire _2752;
    wire _2757;
    wire _2779;
    wire f_viol_now;
    wire [2:0] _7157;
    wire [2:0] _7160;
    wire _7153;
    wire [2:0] _7161;
    wire _7152;
    wire [2:0] _7164;
    wire [2:0] _7166;
    wire [2:0] _329;
    reg [2:0] f_beat;
    wire _7169;
    wire [127:0] _7170;
    wire _7167;
    wire [127:0] _7171;
    wire [127:0] _330;
    reg [127:0] _378;
    wire [511:0] _388;
    wire [111:0] _389;
    wire f_valid0;
    wire _403;
    wire _420;
    wire _723;
    wire _813;
    wire _860;
    wire f_in_eval;
    wire _861;
    wire _870;
    wire f_fire0;
    wire _1280;
    wire _1281;
    wire _1381;
    wire [1:0] _7435;
    wire _7420;
    wire [1:0] _7422;
    wire _7418;
    wire [1:0] _7436;
    wire _7417;
    wire [1:0] _7439;
    wire _7174;
    wire _7173;
    wire _7175;
    wire _7176;
    wire _331;
    reg _2511;
    wire [1:0] _7441;
    wire [5:0] _7179;
    wire _7178;
    wire [5:0] _7180;
    wire [5:0] _7181;
    wire [5:0] _332;
    reg [5:0] _2504;
    wire [6:0] _2505;
    wire _2506;
    wire [5:0] _7184;
    wire _7183;
    wire [5:0] _7185;
    wire [5:0] _7186;
    wire [5:0] _333;
    reg [5:0] _2499;
    wire gnd;
    wire [6:0] _2500;
    wire _2501;
    wire _2507;
    wire [7:0] _7193;
    wire [7:0] _7194;
    wire [7:0] _334;
    reg [7:0] _7189;
    wire [7:0] _7201;
    wire [7:0] _7202;
    wire [7:0] _335;
    reg [7:0] _7197;
    wire [7:0] _7209;
    wire [7:0] _7210;
    wire [7:0] _336;
    reg [7:0] _7205;
    wire [7:0] _7217;
    wire [7:0] _7218;
    wire [7:0] _337;
    reg [7:0] _7213;
    wire [31:0] _7406;
    wire [31:0] _7404;
    wire [31:0] _7333;
    wire [30:0] _7331;
    wire [31:0] _7332;
    wire [31:0] _7334;
    wire [30:0] _7328;
    wire [31:0] _7329;
    wire [30:0] _7321;
    wire [31:0] _7322;
    wire [31:0] _7324;
    wire [30:0] _7318;
    wire [31:0] _7319;
    wire [30:0] _7311;
    wire [31:0] _7312;
    wire [31:0] _7314;
    wire [30:0] _7308;
    wire [31:0] _7309;
    wire [30:0] _7301;
    wire [31:0] _7302;
    wire [31:0] _7304;
    wire [30:0] _7298;
    wire [31:0] _7299;
    wire [30:0] _7291;
    wire [31:0] _7292;
    wire [31:0] _7294;
    wire [30:0] _7288;
    wire [31:0] _7289;
    wire [30:0] _7281;
    wire [31:0] _7282;
    wire [31:0] _7284;
    wire [30:0] _7278;
    wire [31:0] _7279;
    wire [30:0] _7271;
    wire [31:0] _7272;
    wire [31:0] _7274;
    wire [30:0] _7268;
    wire [31:0] _7269;
    wire [30:0] _7261;
    wire [31:0] _7262;
    wire [31:0] _7264;
    wire [30:0] _7258;
    wire [31:0] _7259;
    wire [7:0] _7252;
    wire [7:0] _7251;
    wire [7:0] _7250;
    wire [7:0] _7249;
    wire [7:0] _7248;
    wire [7:0] _7247;
    wire [7:0] _7246;
    wire [7:0] _7245;
    wire [7:0] _7244;
    wire [7:0] _7243;
    wire [7:0] _7242;
    wire [7:0] _7241;
    wire [7:0] _7240;
    wire [7:0] _7239;
    wire [7:0] _7238;
    wire [127:0] _339;
    wire [7:0] _7237;
    wire [12:0] _7234;
    wire [12:0] _7235;
    wire [3:0] _7236;
    reg [7:0] _7253;
    wire [31:0] _7254;
    wire _7231;
    wire _7232;
    wire [31:0] _7336;
    wire [31:0] _7229;
    wire [31:0] _7337;
    wire [31:0] _340;
    reg [31:0] _7227;
    wire [31:0] _7255;
    wire _7256;
    wire [31:0] _7265;
    wire _7266;
    wire [31:0] _7275;
    wire _7276;
    wire [31:0] _7285;
    wire _7286;
    wire [31:0] _7295;
    wire _7296;
    wire [31:0] _7305;
    wire _7306;
    wire [31:0] _7315;
    wire _7316;
    wire [31:0] _7325;
    wire _7326;
    wire [31:0] _7335;
    wire [31:0] _7405;
    wire f_sw_match;
    wire _7408;
    wire _7410;
    wire _1908;
    wire _1907;
    wire f_store_we;
    wire _7398;
    wire _7399;
    wire _7401;
    wire _7403;
    wire [6:0] _1562;
    wire _7350;
    wire [6:0] _7344;
    wire [6:0] _7345;
    wire [6:0] _7346;
    wire [6:0] _341;
    reg [6:0] _7340;
    wire _7348;
    wire _7351;
    wire [6:0] _7353;
    wire [6:0] _7354;
    wire [6:0] _342;
    reg [6:0] _1563;
    wire [12:0] _1565;
    wire [12:0] _7358;
    wire [12:0] _7356;
    wire [12:0] _7359;
    wire [12:0] _343;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7394;
    wire [3:0] _7341;
    wire _7343;
    wire _7362;
    wire _7363;
    wire _344;
    reg _4004;
    wire f_spec_we;
    wire [3:0] _7190;
    wire _7192;
    wire _7366;
    wire [3:0] _7198;
    wire _7200;
    wire _7368;
    wire [3:0] _7206;
    wire _7208;
    wire _7370;
    wire [3:0] _7214;
    wire _7216;
    wire _7372;
    wire _3846;
    wire _3843;
    wire _3844;
    wire _3841;
    wire _3842;
    wire _3845;
    wire _3847;
    wire _7373;
    wire _345;
    reg _7388;
    wire [3:0] _2467;
    wire _2469;
    wire _7376;
    wire _1536;
    wire _1537;
    wire _7377;
    wire _346;
    reg _1906;
    wire _7385;
    wire _7389;
    wire _7390;
    wire _7391;
    wire _7396;
    wire _7223;
    wire _7380;
    wire _7379;
    wire _7381;
    wire _7382;
    wire _347;
    reg _7221;
    wire _7222;
    wire _7224;
    wire _7384;
    wire _7397;
    wire _348;
    reg f_sweeping;
    wire _7411;
    wire _349;
    reg f_image_valid;
    wire _7414;
    wire [3:0] _3760;
    wire _7413;
    wire _7415;
    wire _3756;
    wire _3757;
    wire _3753;
    wire _3754;
    wire _3751;
    wire _1433;
    wire _1428;
    wire _1434;
    wire _3752;
    wire _3755;
    wire _3758;
    wire _7416;
    wire _350;
    reg _2492;
    wire _2496;
    wire _2508;
    wire [1:0] _7443;
    wire [1:0] _351;
    reg [1:0] _373;
    wire _1501;
    wire _2739;
    wire _352;
    wire [7:0] _7507;
    wire [3:0] _7504;
    reg [7:0] _7521;
    wire _7503;
    wire [7:0] _7539;
    wire [12:0] _7462;
    wire [15:0] _7464;
    wire [15:0] _7461;
    wire [2:0] _7456;
    wire _7458;
    wire _7455;
    wire _7459;
    wire [15:0] _7465;
    wire [7:0] _7451;
    wire [15:0] _7452;
    wire [7:0] _7448;
    wire [15:0] _7449;
    wire _7447;
    wire [15:0] _7450;
    wire _7445;
    wire [15:0] _7453;
    wire [15:0] _7466;
    wire [15:0] _7467;
    wire [15:0] _353;
    reg [15:0] _1521;
    wire _7502;
    wire [7:0] _7560;
    wire [2:0] _1435;
    reg [7:0] _7584;
    wire _355;
    reg _1447;
    reg _1450;
    wire [6:0] _7468;
    wire [6:0] _7469;
    wire [6:0] _356;
    reg [6:0] _1444;
    wire [7:0] _1451;
    wire _7475;
    wire [7:0] _7476;
    wire [7:0] _7477;
    wire [7:0] _7479;
    wire [7:0] _357;
    reg [7:0] _1431;
    wire _1432;
    wire [1:0] _7484;
    wire _7481;
    wire _7482;
    wire [1:0] _7485;
    wire _1421;
    wire _1422;
    wire [1:0] _7486;
    wire [1:0] _7488;
    wire [1:0] _358;
    reg [1:0] _1425;
    wire _1427;
    wire _7500;
    wire [7:0] _7585;
    wire [6:0] _7497;
    wire [7:0] _7499;
    wire [2:0] _7490;
    wire _1415;
    wire _1411;
    wire _1416;
    wire [2:0] _7491;
    wire [2:0] _7493;
    wire [2:0] _359;
    reg [2:0] _1419;
    wire _3987;
    wire [7:0] _7586;
    reg _1414;
    wire _361;
    reg _1407;
    reg _1410;
    wire _3980;
    wire _3981;
    wire _3982;
    wire [7:0] _7587;
    wire _7472;
    reg _7471;
    wire _7473;
    wire [7:0] _7591;
    wire [7:0] _362;
    reg [7:0] _7496;
    wire _7592;
    wire vdd;
    wire _364;
    wire _366;
    wire _368;
    reg _1401;
    reg _1403;
    wire _1404;
    wire _7593;
    assign _1491 = _61[11:0];
    assign _1488 = _1481 < _1478;
    assign _1489 = _1463 & _1488;
    assign _1490 = _1489 ? _1478 : _1481;
    assign _1492 = _1490 < _1491;
    assign _1493 = _1492 ? _1491 : _1490;
    assign _1494 = _1474 ? _1490 : _1493;
    assign _1480 = 12'b000000000000;
    assign _1273 = 12'b111111111111;
    assign _1270 = _1268[11:0];
    assign _1267 = 13'b0000000000000;
    assign _1264 = 10'b0000000000;
    assign _1265 = { _1264,
                     _1261 };
    assign _1266 = _1257 - _1265;
    assign _1260 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1240 <= f_adjage0;
        1:
            _1240 <= f_adjage1;
        2:
            _1240 <= f_adjage2;
        default:
            _1240 <= f_adjage3;
        endcase
    end
    assign _1 = _1240;
    always @(posedge _366) begin
        if (_364)
            _1261 <= _1260;
        else
            _1261 <= _1;
    end
    assign _1262 = { _1264,
                     _1261 };
    assign _1247 = 13'b1111111111111;
    assign _1246 = _1244[12:0];
    assign _1241 = 16'b0001111111111111;
    assign _1245 = _1241 < _1244;
    assign _1248 = _1245 ? _1247 : _1246;
    assign _2 = _1248;
    always @(posedge _366) begin
        if (_364)
            _1257 <= _1267;
        else
            _1257 <= _2;
    end
    assign _1263 = _1257 < _1262;
    assign _1268 = _1263 ? _1267 : _1266;
    assign _1254 = 13'b0111111111111;
    assign _1269 = _1254 < _1268;
    assign _1272 = _1269 ? _1273 : _1270;
    assign _1252 = 1'b0;
    assign _1249 = 16'b1111111111111111;
    assign _1250 = _1244 == _1249;
    assign _3 = _1250;
    always @(posedge _366) begin
        if (_364)
            _1253 <= _1252;
        else
            _1253 <= _3;
    end
    assign _1274 = _1253 ? _1273 : _1272;
    assign _4 = _1274;
    always @(posedge _366) begin
        if (_364)
            _1481 <= _1480;
        else
            _1481 <= _4;
    end
    assign _1277 = _1244[11:0];
    always @* begin
        case (f_winner)
        0:
            _1243 <= _421;
        1:
            _1243 <= _919;
        2:
            _1243 <= _1062;
        default:
            _1243 <= _1242;
        endcase
    end
    always @* begin
        case (_1243)
        0:
            _1244 <= f_clk0;
        1:
            _1244 <= _427;
        2:
            _1244 <= _430;
        default:
            _1244 <= _430;
        endcase
    end
    assign _1275 = 16'b0000111111111111;
    assign _1276 = _1275 < _1244;
    assign _1279 = _1276 ? _1273 : _1277;
    assign _5 = _1279;
    always @(posedge _366) begin
        if (_364)
            _1478 <= _1480;
        else
            _1478 <= _5;
    end
    assign _1482 = _1478 < _1481;
    assign _1483 = _1463 & _1482;
    assign _1484 = _1483 ? _1478 : _1481;
    assign _1475 = _61[23:12];
    assign _1485 = _1475 < _1484;
    assign _1486 = _1485 ? _1475 : _1484;
    assign _1473 = 8'b00000000;
    assign _1474 = _1458 == _1473;
    assign _1487 = _1474 ? _1484 : _1486;
    assign _1471 = 8'b11111111;
    assign _1470 = _1468[7:0];
    assign _1465 = 2'b10;
    assign _1464 = 2'b01;
    assign _1398 = _1394 == _1397;
    assign _1390 = _1386 & _1389;
    assign _1399 = _1390 & _1398;
    assign _6 = _1399;
    always @(posedge _366) begin
        if (_364)
            _1463 <= _1252;
        else
            _1463 <= _6;
    end
    assign _1466 = _1463 ? _1465 : _1464;
    assign _1460 = 7'b0000000;
    assign _1467 = { _1460,
                     _1466 };
    assign _1458 = _61[31:24];
    assign _1459 = { gnd,
                     _1458 };
    assign _1468 = _1459 + _1467;
    assign _1469 = _1468[8:8];
    assign _1472 = _1469 ? _1471 : _1470;
    assign _1495 = { _1472,
                     _1487,
                     _1494 };
    assign _1440 = 32'b00000000000000000000000000000000;
    assign _1452 = _1441[31:8];
    assign _1453 = { _1451,
                     _1452 };
    assign _1454 = _1438 ? _1453 : _1441;
    assign _7 = _1454;
    always @(posedge _366) begin
        if (_364)
            _1441 <= _1440;
        else
            _1441 <= _7;
    end
    assign _1496 = _1457 ? _1495 : _1441;
    assign _1512 = _1457 | f_host_cov_we;
    assign _1510 = ~ f_sweeping;
    assign _1505 = ~ _1389;
    assign _1503 = ~ _1457;
    assign _1502 = _1499 & _1501;
    assign _1504 = _1502 & _1503;
    assign _1506 = _1504 & _1505;
    assign f_host_cov_we = _1506 & _1510;
    assign _1514 = ~ f_host_cov_we;
    assign _1513 = ~ _1457;
    assign _1515 = _1513 & _1514;
    assign _11 = _1397;
    always @(posedge _366) begin
        if (_364)
            _1533 <= _1473;
        else
            _1533 <= _11;
    end
    assign _1525 = _1521[9:2];
    assign _1526 = _1524 ? _1525 : _1518;
    assign _1527 = _1438 ? _1526 : _1518;
    assign _12 = _1527;
    always @(posedge _366) begin
        if (_364)
            _1518 <= _1473;
        else
            _1518 <= _12;
    end
    assign _1528 = _1521[9:2];
    assign _1529 = _1499 ? _1518 : _1528;
    assign _1530 = _1389 ? _1397 : _1529;
    assign _1534 = _1457 ? _1533 : _1530;
    assign _1539 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1541 = _1540[127:8];
    assign _1542 = { _1451,
                     _1541 };
    assign _1543 = _1537 ? _1542 : _1540;
    assign _14 = _1543;
    always @(posedge _366) begin
        if (_364)
            _1540 <= _1539;
        else
            _1540 <= _14;
    end
    assign _2393 = _339[7:0];
    assign _2391 = 4'b0000;
    assign _2390 = _2313[3:0];
    assign _2392 = _2390 == _2391;
    assign _2394 = _2392 ? _2318 : _2393;
    assign _2388 = _339[15:8];
    assign _2386 = 4'b0001;
    assign _2385 = _2313[3:0];
    assign _2387 = _2385 == _2386;
    assign _2389 = _2387 ? _2318 : _2388;
    assign _2383 = _339[23:16];
    assign _2381 = 4'b0010;
    assign _2380 = _2313[3:0];
    assign _2382 = _2380 == _2381;
    assign _2384 = _2382 ? _2318 : _2383;
    assign _2378 = _339[31:24];
    assign _2376 = 4'b0011;
    assign _2375 = _2313[3:0];
    assign _2377 = _2375 == _2376;
    assign _2379 = _2377 ? _2318 : _2378;
    assign _2373 = _339[39:32];
    assign _2371 = 4'b0100;
    assign _2370 = _2313[3:0];
    assign _2372 = _2370 == _2371;
    assign _2374 = _2372 ? _2318 : _2373;
    assign _2368 = _339[47:40];
    assign _2366 = 4'b0101;
    assign _2365 = _2313[3:0];
    assign _2367 = _2365 == _2366;
    assign _2369 = _2367 ? _2318 : _2368;
    assign _2363 = _339[55:48];
    assign _2361 = 4'b0110;
    assign _2360 = _2313[3:0];
    assign _2362 = _2360 == _2361;
    assign _2364 = _2362 ? _2318 : _2363;
    assign _2358 = _339[63:56];
    assign _2356 = 4'b0111;
    assign _2355 = _2313[3:0];
    assign _2357 = _2355 == _2356;
    assign _2359 = _2357 ? _2318 : _2358;
    assign _2353 = _339[71:64];
    assign _2351 = 4'b1000;
    assign _2350 = _2313[3:0];
    assign _2352 = _2350 == _2351;
    assign _2354 = _2352 ? _2318 : _2353;
    assign _2348 = _339[79:72];
    assign _2346 = 4'b1001;
    assign _2345 = _2313[3:0];
    assign _2347 = _2345 == _2346;
    assign _2349 = _2347 ? _2318 : _2348;
    assign _2343 = _339[87:80];
    assign _2341 = 4'b1010;
    assign _2340 = _2313[3:0];
    assign _2342 = _2340 == _2341;
    assign _2344 = _2342 ? _2318 : _2343;
    assign _2338 = _339[95:88];
    assign _2336 = 4'b1011;
    assign _2335 = _2313[3:0];
    assign _2337 = _2335 == _2336;
    assign _2339 = _2337 ? _2318 : _2338;
    assign _2333 = _339[103:96];
    assign _2331 = 4'b1100;
    assign _2330 = _2313[3:0];
    assign _2332 = _2330 == _2331;
    assign _2334 = _2332 ? _2318 : _2333;
    assign _2328 = _339[111:104];
    assign _2326 = 4'b1101;
    assign _2325 = _2313[3:0];
    assign _2327 = _2325 == _2326;
    assign _2329 = _2327 ? _2318 : _2328;
    assign _2323 = _339[119:112];
    assign _2321 = 4'b1110;
    assign _2320 = _2313[3:0];
    assign _2322 = _2320 == _2321;
    assign _2324 = _2322 ? _2318 : _2323;
    assign _1550 = _1546 ? _1451 : _1549;
    assign _15 = _1550;
    always @(posedge _366) begin
        if (_364)
            _1549 <= _1473;
        else
            _1549 <= _15;
    end
    assign _1577 = _1573 ? _1549 : _1576;
    assign _16 = _1577;
    always @(posedge _366) begin
        if (_364)
            _1576 <= _1473;
        else
            _1576 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _1951 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _1951;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wd1 <= _1473;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2303 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2303;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wd0 <= _1473;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_1915)
        0:
            _2318 <= f_pkt_wd0;
        1:
            _2318 <= f_pkt_wd1;
        2:
            _2318 <= _1576;
        default:
            _2318 <= _1576;
        endcase
    end
    assign _2317 = _339[127:120];
    assign _2315 = 4'b1111;
    assign _2314 = _2313[3:0];
    assign _2316 = _2314 == _2315;
    assign _2319 = _2316 ? _2318 : _2317;
    assign _2395 = { _2319,
                     _2324,
                     _2329,
                     _2334,
                     _2339,
                     _2344,
                     _2349,
                     _2354,
                     _2359,
                     _2364,
                     _2369,
                     _2374,
                     _2379,
                     _2384,
                     _2389,
                     _2394 };
    assign _2396 = f_store_we ? _1540 : _2395;
    assign _2397 = f_store_we | f_rmw_go;
    assign _2451 = f_pkt_g0 | f_pkt_g1;
    assign _2462 = _2451 | f_pkt_gh;
    assign _2398 = f_fetch_rd | f_sweeping;
    assign _2463 = _2398 | _2462;
    assign _2487 = f_beat[1:0];
    assign _2488 = { _1393,
                     _2487 };
    assign _2485 = f_sw_cnt[11:4];
    assign _2470 = _1521[11:4];
    assign _2471 = _2469 ? _2470 : _2466;
    assign _2472 = _1537 ? _2471 : _2466;
    assign _24 = _2472;
    always @(posedge _366) begin
        if (_364)
            _2466 <= _1473;
        else
            _2466 <= _24;
    end
    assign _2480 = _2479[11:4];
    assign _2481 = f_store_we ? _2466 : _2480;
    assign _2486 = f_sweeping ? _2485 : _2481;
    assign _2489 = f_fetch_rd ? _2488 : _2486;
    assign _2689 = _2598 & _2688;
    assign _2690 = ~ _2689;
    assign _2537 = _480[23:16];
    assign _2535 = _887[86:79];
    assign _2534 = _881[86:79];
    assign _2533 = _875[86:79];
    assign _2532 = _389[86:79];
    always @* begin
        case (f_winner)
        0:
            _2536 <= _2532;
        1:
            _2536 <= _2533;
        2:
            _2536 <= _2534;
        default:
            _2536 <= _2535;
        endcase
    end
    assign _2538 = f_entry_now ? _2537 : _2536;
    assign _2539 = _2538 & f_a_mask;
    assign _2530 = ~ f_a_mask;
    assign _2531 = f_poe & _2530;
    assign _2540 = _2531 | _2539;
    assign _2590 = _2540 | _2589;
    assign _2591 = _2519 ? _2590 : f_poe;
    assign _2593 = _2511 ? _1473 : _2591;
    assign _2595 = _2508 ? _1473 : _2593;
    assign _26 = _2595;
    always @(posedge _366) begin
        if (_364)
            f_poe <= _1473;
        else
            f_poe <= _26;
    end
    assign _2691 = f_poe & _2690;
    assign _2725 = ~ _2598;
    assign _2686 = f_lane1_out & _2680;
    assign _2685 = ~ f_lane1_out;
    assign _2683 = ~ f_lane0_out;
    assign _2684 = _2683 & _2680;
    assign _2682 = f_lane0_out & _2680;
    assign _2681 = ~ f_lane0_out;
    assign _2680 = f_pout[0:0];
    assign _2679 = _2608[2:0];
    always @* begin
        case (_2679)
        0:
            _2687 <= _2680;
        1:
            _2687 <= f_lane0_out;
        2:
            _2687 <= _2681;
        3:
            _2687 <= _2682;
        4:
            _2687 <= _2684;
        5:
            _2687 <= f_lane1_out;
        6:
            _2687 <= _2685;
        default:
            _2687 <= _2686;
        endcase
    end
    assign _2677 = f_lane1_out & _2671;
    assign _2676 = ~ f_lane1_out;
    assign _2674 = ~ f_lane0_out;
    assign _2675 = _2674 & _2671;
    assign _2673 = f_lane0_out & _2671;
    assign _2672 = ~ f_lane0_out;
    assign _2671 = f_pout[1:1];
    assign _2670 = _2608[5:3];
    always @* begin
        case (_2670)
        0:
            _2678 <= _2671;
        1:
            _2678 <= f_lane0_out;
        2:
            _2678 <= _2672;
        3:
            _2678 <= _2673;
        4:
            _2678 <= _2675;
        5:
            _2678 <= f_lane1_out;
        6:
            _2678 <= _2676;
        default:
            _2678 <= _2677;
        endcase
    end
    assign _2668 = f_lane1_out & _2662;
    assign _2667 = ~ f_lane1_out;
    assign _2665 = ~ f_lane0_out;
    assign _2666 = _2665 & _2662;
    assign _2664 = f_lane0_out & _2662;
    assign _2663 = ~ f_lane0_out;
    assign _2662 = f_pout[2:2];
    assign _2661 = _2608[8:6];
    always @* begin
        case (_2661)
        0:
            _2669 <= _2662;
        1:
            _2669 <= f_lane0_out;
        2:
            _2669 <= _2663;
        3:
            _2669 <= _2664;
        4:
            _2669 <= _2666;
        5:
            _2669 <= f_lane1_out;
        6:
            _2669 <= _2667;
        default:
            _2669 <= _2668;
        endcase
    end
    assign _2659 = f_lane1_out & _2653;
    assign _2658 = ~ f_lane1_out;
    assign _2656 = ~ f_lane0_out;
    assign _2657 = _2656 & _2653;
    assign _2655 = f_lane0_out & _2653;
    assign _2654 = ~ f_lane0_out;
    assign _2653 = f_pout[3:3];
    assign _2652 = _2608[11:9];
    always @* begin
        case (_2652)
        0:
            _2660 <= _2653;
        1:
            _2660 <= f_lane0_out;
        2:
            _2660 <= _2654;
        3:
            _2660 <= _2655;
        4:
            _2660 <= _2657;
        5:
            _2660 <= f_lane1_out;
        6:
            _2660 <= _2658;
        default:
            _2660 <= _2659;
        endcase
    end
    assign _2650 = f_lane1_out & _2644;
    assign _2649 = ~ f_lane1_out;
    assign _2647 = ~ f_lane0_out;
    assign _2648 = _2647 & _2644;
    assign _2646 = f_lane0_out & _2644;
    assign _2645 = ~ f_lane0_out;
    assign _2644 = f_pout[4:4];
    assign _2643 = _2608[14:12];
    always @* begin
        case (_2643)
        0:
            _2651 <= _2644;
        1:
            _2651 <= f_lane0_out;
        2:
            _2651 <= _2645;
        3:
            _2651 <= _2646;
        4:
            _2651 <= _2648;
        5:
            _2651 <= f_lane1_out;
        6:
            _2651 <= _2649;
        default:
            _2651 <= _2650;
        endcase
    end
    assign _2641 = f_lane1_out & _2635;
    assign _2640 = ~ f_lane1_out;
    assign _2638 = ~ f_lane0_out;
    assign _2639 = _2638 & _2635;
    assign _2637 = f_lane0_out & _2635;
    assign _2636 = ~ f_lane0_out;
    assign _2635 = f_pout[5:5];
    assign _2634 = _2608[17:15];
    always @* begin
        case (_2634)
        0:
            _2642 <= _2635;
        1:
            _2642 <= f_lane0_out;
        2:
            _2642 <= _2636;
        3:
            _2642 <= _2637;
        4:
            _2642 <= _2639;
        5:
            _2642 <= f_lane1_out;
        6:
            _2642 <= _2640;
        default:
            _2642 <= _2641;
        endcase
    end
    assign _2632 = f_lane1_out & _2626;
    assign _2631 = ~ f_lane1_out;
    assign _2629 = ~ f_lane0_out;
    assign _2630 = _2629 & _2626;
    assign _2628 = f_lane0_out & _2626;
    assign _2627 = ~ f_lane0_out;
    assign _2626 = f_pout[6:6];
    assign _2625 = _2608[20:18];
    always @* begin
        case (_2625)
        0:
            _2633 <= _2626;
        1:
            _2633 <= f_lane0_out;
        2:
            _2633 <= _2627;
        3:
            _2633 <= _2628;
        4:
            _2633 <= _2630;
        5:
            _2633 <= f_lane1_out;
        6:
            _2633 <= _2631;
        default:
            _2633 <= _2632;
        endcase
    end
    assign _2623 = f_lane1_out & _2613;
    assign _2622 = ~ f_lane1_out;
    assign _2618 = ~ f_lane0_out;
    assign _2619 = _2618 & _2613;
    assign _2617 = f_lane0_out & _2613;
    assign _2616 = ~ f_lane0_out;
    assign _2716 = _2715[3:0];
    assign _2718 = { _2716,
                     _2391 };
    assign _2713 = 2'b00;
    assign _2712 = _2711[5:0];
    assign _2714 = { _2712,
                     _2713 };
    assign _2708 = f_tx_sr[6:0];
    assign _2710 = { _2708,
                     _1252 };
    assign _2707 = f_w_tx_pin[0:0];
    assign _2711 = _2707 ? _2710 : f_tx_sr;
    assign _2706 = f_w_tx_pin[1:1];
    assign _2715 = _2706 ? _2714 : _2711;
    assign _2705 = f_w_tx_pin[2:2];
    assign _2719 = _2705 ? _2718 : _2715;
    assign _2720 = _2719 & _2589;
    assign _2585 = _2584[3:0];
    assign _2587 = { _2585,
                     _2391 };
    assign _2581 = _2580[5:0];
    assign _2583 = { _2581,
                     _2713 };
    assign _2577 = _2576[6:0];
    assign _2579 = { _2577,
                     _1252 };
    assign _2574 = 8'b00001111;
    assign _2573 = 8'b00000011;
    assign _2572 = 8'b00000001;
    always @* begin
        case (_2571)
        0:
            _2576 <= _2572;
        1:
            _2576 <= _2573;
        2:
            _2576 <= _2574;
        default:
            _2576 <= _1471;
        endcase
    end
    assign _2556 = f_w_tx_pin[0:0];
    assign _2580 = _2556 ? _2579 : _2576;
    assign _2555 = f_w_tx_pin[1:1];
    assign _2584 = _2555 ? _2583 : _2580;
    assign _2554 = f_w_tx_pin[2:2];
    assign _2588 = _2554 ? _2587 : _2584;
    assign _2541 = ~ f_entry_now;
    assign f_a_tx_en = _2541 & _2546;
    assign _2589 = f_a_tx_en ? _2588 : _1473;
    assign _2703 = ~ _2589;
    assign _2699 = _480[15:8];
    assign _2697 = _887[78:71];
    assign _2696 = _881[78:71];
    assign _2695 = _875[78:71];
    assign _2694 = _389[78:71];
    always @* begin
        case (f_winner)
        0:
            _2698 <= _2694;
        1:
            _2698 <= _2695;
        2:
            _2698 <= _2696;
        default:
            _2698 <= _2697;
        endcase
    end
    assign _2700 = f_entry_now ? _2699 : _2698;
    assign _2701 = _2700 & f_a_mask;
    assign _2528 = _480[7:0];
    assign _2526 = _887[70:63];
    assign _2525 = _881[70:63];
    assign _2524 = _875[70:63];
    assign _2523 = _389[70:63];
    always @* begin
        case (f_winner)
        0:
            _2527 <= _2523;
        1:
            _2527 <= _2524;
        2:
            _2527 <= _2525;
        default:
            _2527 <= _2526;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2528 : _2527;
    assign _2692 = ~ f_a_mask;
    assign _2693 = f_pout & _2692;
    assign _2702 = _2693 | _2701;
    assign _2704 = _2702 & _2703;
    assign _2721 = _2704 | _2720;
    assign _2517 = _816 == _2713;
    assign f_drive = _2517 | _818;
    assign _2519 = f_act_en & f_drive;
    assign _2722 = _2519 ? _2721 : f_pout;
    assign _2724 = _2508 ? _1473 : _2722;
    assign _28 = _2724;
    always @(posedge _366) begin
        if (_364)
            f_pout <= _1473;
        else
            f_pout <= _28;
    end
    assign _2613 = f_pout[7:7];
    assign _2608 = { _2601,
                     _2604,
                     _2607 };
    assign _2609 = _2608[23:21];
    always @* begin
        case (_2609)
        0:
            _2624 <= _2613;
        1:
            _2624 <= f_lane0_out;
        2:
            _2624 <= _2616;
        3:
            _2624 <= _2617;
        4:
            _2624 <= _2619;
        5:
            _2624 <= f_lane1_out;
        6:
            _2624 <= _2622;
        default:
            _2624 <= _2623;
        endcase
    end
    assign _2688 = { _2624,
                     _2633,
                     _2642,
                     _2651,
                     _2660,
                     _2669,
                     _2678,
                     _2687 };
    assign _2726 = _2688 & _2725;
    always @(posedge _366) begin
        if (_364)
            _2770 <= _2713;
        else
            _2770 <= _2767;
    end
    assign _2777 = { _2770,
                     _2773,
                     _2776 };
    always @(posedge _366) begin
        if (_364)
            _2736 <= _1252;
        else
            _2736 <= _1381;
    end
    assign _2743 = { _2736,
                     _2738,
                     _2739,
                     _2742 };
    always @(posedge _366) begin
        if (_364)
            _2732 <= _2713;
        else
            _2732 <= f_winner;
    end
    assign _2729 = _1393[5:4];
    assign _2733 = { _2729,
                     _2732 };
    assign _2728 = _1393[3:0];
    assign _2727 = _1384[5:4];
    always @* begin
        case (_2727)
        0:
            _2778 <= _2728;
        1:
            _2778 <= _2733;
        2:
            _2778 <= _2743;
        default:
            _2778 <= _2777;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _2783 <= _1252;
        else
            _2783 <= f_viol_now;
    end
    assign _7589 = ~ _111;
    assign _7588 = ~ _112;
    assign _7590 = { _352,
                     _122,
                     _120,
                     _113,
                     _7588,
                     _7589,
                     _110,
                     _109 };
    assign _2839 = _2815 ? _2838 : _2818;
    assign _34 = _2839;
    always @(posedge _366) begin
        if (_364)
            _2818 <= _1473;
        else
            _2818 <= _34;
    end
    assign _35 = _2818;
    assign _7583 = _6164 ? _1473 : _35;
    assign _3054 = 5'b11111;
    assign _3055 = _36 == _3054;
    assign _3056 = _2843 & _3055;
    always @(posedge _366) begin
        if (_364)
            _3057 <= _1473;
        else
            if (_3056)
                _3057 <= _190;
    end
    assign _3048 = 5'b11110;
    assign _3049 = _36 == _3048;
    assign _3050 = _2843 & _3049;
    always @(posedge _366) begin
        if (_364)
            _3051 <= _1473;
        else
            if (_3050)
                _3051 <= _190;
    end
    assign _3042 = 5'b11101;
    assign _3043 = _36 == _3042;
    assign _3044 = _2843 & _3043;
    always @(posedge _366) begin
        if (_364)
            _3045 <= _1473;
        else
            if (_3044)
                _3045 <= _190;
    end
    assign _3036 = 5'b11100;
    assign _3037 = _36 == _3036;
    assign _3038 = _2843 & _3037;
    always @(posedge _366) begin
        if (_364)
            _3039 <= _1473;
        else
            if (_3038)
                _3039 <= _190;
    end
    assign _3030 = 5'b11011;
    assign _3031 = _36 == _3030;
    assign _3032 = _2843 & _3031;
    always @(posedge _366) begin
        if (_364)
            _3033 <= _1473;
        else
            if (_3032)
                _3033 <= _190;
    end
    assign _3024 = 5'b11010;
    assign _3025 = _36 == _3024;
    assign _3026 = _2843 & _3025;
    always @(posedge _366) begin
        if (_364)
            _3027 <= _1473;
        else
            if (_3026)
                _3027 <= _190;
    end
    assign _3018 = 5'b11001;
    assign _3019 = _36 == _3018;
    assign _3020 = _2843 & _3019;
    always @(posedge _366) begin
        if (_364)
            _3021 <= _1473;
        else
            if (_3020)
                _3021 <= _190;
    end
    assign _3012 = 5'b11000;
    assign _3013 = _36 == _3012;
    assign _3014 = _2843 & _3013;
    always @(posedge _366) begin
        if (_364)
            _3015 <= _1473;
        else
            if (_3014)
                _3015 <= _190;
    end
    assign _3006 = 5'b10111;
    assign _3007 = _36 == _3006;
    assign _3008 = _2843 & _3007;
    always @(posedge _366) begin
        if (_364)
            _3009 <= _1473;
        else
            if (_3008)
                _3009 <= _190;
    end
    assign _3000 = 5'b10110;
    assign _3001 = _36 == _3000;
    assign _3002 = _2843 & _3001;
    always @(posedge _366) begin
        if (_364)
            _3003 <= _1473;
        else
            if (_3002)
                _3003 <= _190;
    end
    assign _2994 = 5'b10101;
    assign _2995 = _36 == _2994;
    assign _2996 = _2843 & _2995;
    always @(posedge _366) begin
        if (_364)
            _2997 <= _1473;
        else
            if (_2996)
                _2997 <= _190;
    end
    assign _2988 = 5'b10100;
    assign _2989 = _36 == _2988;
    assign _2990 = _2843 & _2989;
    always @(posedge _366) begin
        if (_364)
            _2991 <= _1473;
        else
            if (_2990)
                _2991 <= _190;
    end
    assign _2982 = 5'b10011;
    assign _2983 = _36 == _2982;
    assign _2984 = _2843 & _2983;
    always @(posedge _366) begin
        if (_364)
            _2985 <= _1473;
        else
            if (_2984)
                _2985 <= _190;
    end
    assign _2976 = 5'b10010;
    assign _2977 = _36 == _2976;
    assign _2978 = _2843 & _2977;
    always @(posedge _366) begin
        if (_364)
            _2979 <= _1473;
        else
            if (_2978)
                _2979 <= _190;
    end
    assign _2970 = 5'b10001;
    assign _2971 = _36 == _2970;
    assign _2972 = _2843 & _2971;
    always @(posedge _366) begin
        if (_364)
            _2973 <= _1473;
        else
            if (_2972)
                _2973 <= _190;
    end
    assign _2964 = 5'b10000;
    assign _2965 = _36 == _2964;
    assign _2966 = _2843 & _2965;
    always @(posedge _366) begin
        if (_364)
            _2967 <= _1473;
        else
            if (_2966)
                _2967 <= _190;
    end
    assign _2958 = 5'b01111;
    assign _2959 = _36 == _2958;
    assign _2960 = _2843 & _2959;
    always @(posedge _366) begin
        if (_364)
            _2961 <= _1473;
        else
            if (_2960)
                _2961 <= _190;
    end
    assign _2952 = 5'b01110;
    assign _2953 = _36 == _2952;
    assign _2954 = _2843 & _2953;
    always @(posedge _366) begin
        if (_364)
            _2955 <= _1473;
        else
            if (_2954)
                _2955 <= _190;
    end
    assign _2946 = 5'b01101;
    assign _2947 = _36 == _2946;
    assign _2948 = _2843 & _2947;
    always @(posedge _366) begin
        if (_364)
            _2949 <= _1473;
        else
            if (_2948)
                _2949 <= _190;
    end
    assign _2940 = 5'b01100;
    assign _2941 = _36 == _2940;
    assign _2942 = _2843 & _2941;
    always @(posedge _366) begin
        if (_364)
            _2943 <= _1473;
        else
            if (_2942)
                _2943 <= _190;
    end
    assign _2934 = 5'b01011;
    assign _2935 = _36 == _2934;
    assign _2936 = _2843 & _2935;
    always @(posedge _366) begin
        if (_364)
            _2937 <= _1473;
        else
            if (_2936)
                _2937 <= _190;
    end
    assign _2928 = 5'b01010;
    assign _2929 = _36 == _2928;
    assign _2930 = _2843 & _2929;
    always @(posedge _366) begin
        if (_364)
            _2931 <= _1473;
        else
            if (_2930)
                _2931 <= _190;
    end
    assign _2922 = 5'b01001;
    assign _2923 = _36 == _2922;
    assign _2924 = _2843 & _2923;
    always @(posedge _366) begin
        if (_364)
            _2925 <= _1473;
        else
            if (_2924)
                _2925 <= _190;
    end
    assign _2916 = 5'b01000;
    assign _2917 = _36 == _2916;
    assign _2918 = _2843 & _2917;
    always @(posedge _366) begin
        if (_364)
            _2919 <= _1473;
        else
            if (_2918)
                _2919 <= _190;
    end
    assign _2910 = 5'b00111;
    assign _2911 = _36 == _2910;
    assign _2912 = _2843 & _2911;
    always @(posedge _366) begin
        if (_364)
            _2913 <= _1473;
        else
            if (_2912)
                _2913 <= _190;
    end
    assign _2904 = 5'b00110;
    assign _2905 = _36 == _2904;
    assign _2906 = _2843 & _2905;
    always @(posedge _366) begin
        if (_364)
            _2907 <= _1473;
        else
            if (_2906)
                _2907 <= _190;
    end
    assign _2898 = 5'b00101;
    assign _2899 = _36 == _2898;
    assign _2900 = _2843 & _2899;
    always @(posedge _366) begin
        if (_364)
            _2901 <= _1473;
        else
            if (_2900)
                _2901 <= _190;
    end
    assign _2892 = 5'b00100;
    assign _2893 = _36 == _2892;
    assign _2894 = _2843 & _2893;
    always @(posedge _366) begin
        if (_364)
            _2895 <= _1473;
        else
            if (_2894)
                _2895 <= _190;
    end
    assign _2886 = 5'b00011;
    assign _2887 = _36 == _2886;
    assign _2888 = _2843 & _2887;
    always @(posedge _366) begin
        if (_364)
            _2889 <= _1473;
        else
            if (_2888)
                _2889 <= _190;
    end
    assign _2880 = 5'b00010;
    assign _2881 = _36 == _2880;
    assign _2882 = _2843 & _2881;
    always @(posedge _366) begin
        if (_364)
            _2883 <= _1473;
        else
            if (_2882)
                _2883 <= _190;
    end
    assign _2874 = 5'b00001;
    assign _2875 = _36 == _2874;
    assign _2876 = _2843 & _2875;
    always @(posedge _366) begin
        if (_364)
            _2877 <= _1473;
        else
            if (_2876)
                _2877 <= _190;
    end
    assign _2868 = 5'b00000;
    assign _2850 = f_rx_rc[4:0];
    assign _2851 = _2849 + _2850;
    assign _2845 = _36 + _2874;
    assign _2846 = _2843 ? _2845 : _36;
    assign _2852 = _187 ? _2851 : _2846;
    always @(posedge _366) begin
        if (_364)
            _2855 <= _2868;
        else
            _2855 <= _2852;
    end
    assign _36 = _2855;
    assign _2869 = _36 == _2868;
    assign _2870 = _2843 & _2869;
    always @(posedge _366) begin
        if (_364)
            _2871 <= _1473;
        else
            if (_2870)
                _2871 <= _190;
    end
    assign _2864 = _2849 + _2874;
    assign _2865 = _2862 ? _2864 : _2849;
    assign _37 = _2865;
    always @(posedge _366) begin
        if (_364)
            _2849 <= _2868;
        else
            _2849 <= _37;
    end
    always @* begin
        case (_2849)
        0:
            _3058 <= _2871;
        1:
            _3058 <= _2877;
        2:
            _3058 <= _2883;
        3:
            _3058 <= _2889;
        4:
            _3058 <= _2895;
        5:
            _3058 <= _2901;
        6:
            _3058 <= _2907;
        7:
            _3058 <= _2913;
        8:
            _3058 <= _2919;
        9:
            _3058 <= _2925;
        10:
            _3058 <= _2931;
        11:
            _3058 <= _2937;
        12:
            _3058 <= _2943;
        13:
            _3058 <= _2949;
        14:
            _3058 <= _2955;
        15:
            _3058 <= _2961;
        16:
            _3058 <= _2967;
        17:
            _3058 <= _2973;
        18:
            _3058 <= _2979;
        19:
            _3058 <= _2985;
        20:
            _3058 <= _2991;
        21:
            _3058 <= _2997;
        22:
            _3058 <= _3003;
        23:
            _3058 <= _3009;
        24:
            _3058 <= _3015;
        25:
            _3058 <= _3021;
        26:
            _3058 <= _3027;
        27:
            _3058 <= _3033;
        28:
            _3058 <= _3039;
        29:
            _3058 <= _3045;
        30:
            _3058 <= _3051;
        default:
            _3058 <= _3057;
        endcase
    end
    assign _38 = _3058;
    assign _7580 = _112 ? _1473 : _38;
    assign _7574 = _59[47:40];
    assign _7573 = _59[39:32];
    assign _7572 = _59[31:24];
    assign _7571 = _59[23:16];
    assign _7570 = _59[15:8];
    assign _3597 = 3'b111;
    assign _3598 = _3065 == _3597;
    assign _3599 = _3062 & _3598;
    assign _3596 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _366) begin
        if (_364)
            _3600 <= _3596;
        else
            if (_3599)
                _3600 <= _57;
    end
    assign _3591 = 3'b110;
    assign _3592 = _3065 == _3591;
    assign _3593 = _3062 & _3592;
    always @(posedge _366) begin
        if (_364)
            _3594 <= _3596;
        else
            if (_3593)
                _3594 <= _57;
    end
    assign _3585 = 3'b101;
    assign _3586 = _3065 == _3585;
    assign _3587 = _3062 & _3586;
    always @(posedge _366) begin
        if (_364)
            _3588 <= _3596;
        else
            if (_3587)
                _3588 <= _57;
    end
    assign _3579 = 3'b100;
    assign _3580 = _3065 == _3579;
    assign _3581 = _3062 & _3580;
    always @(posedge _366) begin
        if (_364)
            _3582 <= _3596;
        else
            if (_3581)
                _3582 <= _57;
    end
    assign _3573 = 3'b011;
    assign _3574 = _3065 == _3573;
    assign _3575 = _3062 & _3574;
    always @(posedge _366) begin
        if (_364)
            _3576 <= _3596;
        else
            if (_3575)
                _3576 <= _57;
    end
    assign _3567 = 3'b010;
    assign _3568 = _3065 == _3567;
    assign _3569 = _3062 & _3568;
    always @(posedge _366) begin
        if (_364)
            _3570 <= _3596;
        else
            if (_3569)
                _3570 <= _57;
    end
    assign _3561 = 3'b001;
    assign _3562 = _3065 == _3561;
    assign _3563 = _3062 & _3562;
    always @(posedge _366) begin
        if (_364)
            _3564 <= _3596;
        else
            if (_3563)
                _3564 <= _57;
    end
    assign _3067 = _3065 + _3561;
    assign _3068 = _3062 ? _3067 : _3065;
    assign _39 = _3068;
    always @(posedge _366) begin
        if (_364)
            _3065 <= _1260;
        else
            _3065 <= _39;
    end
    assign _3556 = _3065 == _1260;
    assign _3557 = _3062 & _3556;
    assign _2765 = { _2757,
                     f_unexp_now };
    assign _2767 = f_amb_now ? _2713 : _2765;
    assign _3536 = _3427 - _3532;
    assign _3076 = 29'b11111111111111111111111111111;
    assign _3075 = 29'b00000000000000000000000000000;
    assign _3078 = 29'b00000000000000000000000000001;
    assign _3079 = ts_hi_m1 + _3078;
    assign _3072 = ts_reg[2:0];
    assign _3074 = _3072 == _3597;
    assign _3080 = _3074 ? _3079 : ts_hi_m1;
    assign _40 = _3080;
    always @(posedge _366) begin
        if (_364)
            ts_hi_m1 <= _3076;
        else
            ts_hi_m1 <= _40;
    end
    assign _3534 = ts_reg[31:3];
    assign _3098 = _3085 + _3561;
    assign _3094 = _3085 == _3597;
    assign _3095 = ~ _3094;
    assign _3092 = _864[0:0];
    assign _3096 = _3092 & _3095;
    assign _3099 = _3096 ? _3098 : _3085;
    assign _3089 = _864[0:0];
    assign _3090 = ~ _3089;
    assign _3087 = f_changed[0:0];
    assign _3086 = f_chg_now[0:0];
    assign _3088 = _3086 & _3087;
    assign _3091 = _3088 & _3090;
    assign _3101 = _3091 ? _3561 : _3099;
    assign _3082 = _373 == _1464;
    assign _3102 = _3082 ? _3101 : _3085;
    assign _41 = _3102;
    always @(posedge _366) begin
        if (_364)
            _3085 <= _1260;
        else
            _3085 <= _41;
    end
    assign _3525 = _864[0:0];
    assign _3527 = _3525 ? _3085 : _1260;
    assign _3119 = _3106 + _3561;
    assign _3115 = _3106 == _3597;
    assign _3116 = ~ _3115;
    assign _3113 = _864[1:1];
    assign _3117 = _3113 & _3116;
    assign _3120 = _3117 ? _3119 : _3106;
    assign _3110 = _864[1:1];
    assign _3111 = ~ _3110;
    assign _3108 = f_changed[1:1];
    assign _3107 = f_chg_now[1:1];
    assign _3109 = _3107 & _3108;
    assign _3112 = _3109 & _3111;
    assign _3122 = _3112 ? _3561 : _3120;
    assign _3103 = _373 == _1464;
    assign _3123 = _3103 ? _3122 : _3106;
    assign _42 = _3123;
    always @(posedge _366) begin
        if (_364)
            _3106 <= _1260;
        else
            _3106 <= _42;
    end
    assign _3522 = _864[1:1];
    assign _3524 = _3522 ? _3106 : _1260;
    assign _3528 = _3484 ? _3527 : _3524;
    assign _3140 = _3127 + _3561;
    assign _3136 = _3127 == _3597;
    assign _3137 = ~ _3136;
    assign _3134 = _864[2:2];
    assign _3138 = _3134 & _3137;
    assign _3141 = _3138 ? _3140 : _3127;
    assign _3131 = _864[2:2];
    assign _3132 = ~ _3131;
    assign _3129 = f_changed[2:2];
    assign _3128 = f_chg_now[2:2];
    assign _3130 = _3128 & _3129;
    assign _3133 = _3130 & _3132;
    assign _3143 = _3133 ? _3561 : _3141;
    assign _3124 = _373 == _1464;
    assign _3144 = _3124 ? _3143 : _3127;
    assign _43 = _3144;
    always @(posedge _366) begin
        if (_364)
            _3127 <= _1260;
        else
            _3127 <= _43;
    end
    assign _3518 = _864[2:2];
    assign _3520 = _3518 ? _3127 : _1260;
    assign _3161 = _3148 + _3561;
    assign _3157 = _3148 == _3597;
    assign _3158 = ~ _3157;
    assign _3155 = _864[3:3];
    assign _3159 = _3155 & _3158;
    assign _3162 = _3159 ? _3161 : _3148;
    assign _3152 = _864[3:3];
    assign _3153 = ~ _3152;
    assign _3150 = f_changed[3:3];
    assign _3149 = f_chg_now[3:3];
    assign _3151 = _3149 & _3150;
    assign _3154 = _3151 & _3153;
    assign _3164 = _3154 ? _3561 : _3162;
    assign _3145 = _373 == _1464;
    assign _3165 = _3145 ? _3164 : _3148;
    assign _44 = _3165;
    always @(posedge _366) begin
        if (_364)
            _3148 <= _1260;
        else
            _3148 <= _44;
    end
    assign _3515 = _864[3:3];
    assign _3517 = _3515 ? _3148 : _1260;
    assign _3521 = _3487 ? _3520 : _3517;
    assign _3529 = _3486 ? _3528 : _3521;
    assign _3182 = _3169 + _3561;
    assign _3178 = _3169 == _3597;
    assign _3179 = ~ _3178;
    assign _3176 = _864[4:4];
    assign _3180 = _3176 & _3179;
    assign _3183 = _3180 ? _3182 : _3169;
    assign _3173 = _864[4:4];
    assign _3174 = ~ _3173;
    assign _3171 = f_changed[4:4];
    assign _3170 = f_chg_now[4:4];
    assign _3172 = _3170 & _3171;
    assign _3175 = _3172 & _3174;
    assign _3185 = _3175 ? _3561 : _3183;
    assign _3166 = _373 == _1464;
    assign _3186 = _3166 ? _3185 : _3169;
    assign _45 = _3186;
    always @(posedge _366) begin
        if (_364)
            _3169 <= _1260;
        else
            _3169 <= _45;
    end
    assign _3510 = _864[4:4];
    assign _3512 = _3510 ? _3169 : _1260;
    assign _3203 = _3190 + _3561;
    assign _3199 = _3190 == _3597;
    assign _3200 = ~ _3199;
    assign _3197 = _864[5:5];
    assign _3201 = _3197 & _3200;
    assign _3204 = _3201 ? _3203 : _3190;
    assign _3194 = _864[5:5];
    assign _3195 = ~ _3194;
    assign _3192 = f_changed[5:5];
    assign _3191 = f_chg_now[5:5];
    assign _3193 = _3191 & _3192;
    assign _3196 = _3193 & _3195;
    assign _3206 = _3196 ? _3561 : _3204;
    assign _3187 = _373 == _1464;
    assign _3207 = _3187 ? _3206 : _3190;
    assign _46 = _3207;
    always @(posedge _366) begin
        if (_364)
            _3190 <= _1260;
        else
            _3190 <= _46;
    end
    assign _3507 = _864[5:5];
    assign _3509 = _3507 ? _3190 : _1260;
    assign _3513 = _3491 ? _3512 : _3509;
    assign _3224 = _3211 + _3561;
    assign _3220 = _3211 == _3597;
    assign _3221 = ~ _3220;
    assign _3218 = _864[6:6];
    assign _3222 = _3218 & _3221;
    assign _3225 = _3222 ? _3224 : _3211;
    assign _3215 = _864[6:6];
    assign _3216 = ~ _3215;
    assign _3213 = f_changed[6:6];
    assign _3212 = f_chg_now[6:6];
    assign _3214 = _3212 & _3213;
    assign _3217 = _3214 & _3216;
    assign _3227 = _3217 ? _3561 : _3225;
    assign _3208 = _373 == _1464;
    assign _3228 = _3208 ? _3227 : _3211;
    assign _47 = _3228;
    always @(posedge _366) begin
        if (_364)
            _3211 <= _1260;
        else
            _3211 <= _47;
    end
    assign _3503 = _864[6:6];
    assign _3505 = _3503 ? _3211 : _1260;
    assign _3245 = _3232 + _3561;
    assign _3241 = _3232 == _3597;
    assign _3242 = ~ _3241;
    assign _3239 = _864[7:7];
    assign _3243 = _3239 & _3242;
    assign _3246 = _3243 ? _3245 : _3232;
    assign _3236 = _864[7:7];
    assign _3237 = ~ _3236;
    assign _3234 = f_changed[7:7];
    assign _3233 = f_chg_now[7:7];
    assign _3235 = _3233 & _3234;
    assign _3238 = _3235 & _3237;
    assign _3248 = _3238 ? _3561 : _3246;
    assign _3229 = _373 == _1464;
    assign _3249 = _3229 ? _3248 : _3232;
    assign _48 = _3249;
    always @(posedge _366) begin
        if (_364)
            _3232 <= _1260;
        else
            _3232 <= _48;
    end
    assign _3500 = _864[7:7];
    assign _3502 = _3500 ? _3232 : _1260;
    assign _3506 = _3494 ? _3505 : _3502;
    assign _3514 = _3493 ? _3513 : _3506;
    assign _3530 = _3490 ? _3529 : _3514;
    assign _3495 = _893[7:7];
    assign _3494 = _893[6:6];
    assign _3496 = _3494 | _3495;
    assign _3492 = _893[5:5];
    assign _3491 = _893[4:4];
    assign _3493 = _3491 | _3492;
    assign _3497 = _3493 | _3496;
    assign _3488 = _893[3:3];
    assign _3487 = _893[2:2];
    assign _3489 = _3487 | _3488;
    assign _3485 = _893[1:1];
    assign _3484 = _893[0:0];
    assign _3486 = _3484 | _3485;
    assign _3490 = _3486 | _3489;
    assign _3498 = _3490 | _3497;
    assign _3531 = _3498 ? _3530 : _1260;
    assign _3268 = _3255 + _3561;
    assign _3264 = _3255 == _3597;
    assign _3265 = ~ _3264;
    assign _3262 = f_changed[0:0];
    assign _3266 = _3262 & _3265;
    assign _3269 = _3266 ? _3268 : _3255;
    assign _3259 = f_changed[0:0];
    assign _3260 = ~ _3259;
    assign _3258 = f_chg_now[0:0];
    assign _3261 = _3258 & _3260;
    assign _3271 = _3261 ? _3561 : _3269;
    assign _3252 = _373 == _1465;
    assign _3257 = _3252 ? _1260 : _3255;
    assign _3250 = _373 == _1464;
    assign _3272 = _3250 ? _3271 : _3257;
    assign _49 = _3272;
    always @(posedge _366) begin
        if (_364)
            _3255 <= _1260;
        else
            _3255 <= _49;
    end
    assign _3473 = f_watch[0:0];
    assign _3472 = f_changed[0:0];
    assign _3474 = _3472 & _3473;
    assign _3476 = _3474 ? _3255 : _1260;
    assign _3290 = _3277 + _3561;
    assign _3286 = _3277 == _3597;
    assign _3287 = ~ _3286;
    assign _3284 = f_changed[1:1];
    assign _3288 = _3284 & _3287;
    assign _3291 = _3288 ? _3290 : _3277;
    assign _3281 = f_changed[1:1];
    assign _3282 = ~ _3281;
    assign _3280 = f_chg_now[1:1];
    assign _3283 = _3280 & _3282;
    assign _3293 = _3283 ? _3561 : _3291;
    assign _3274 = _373 == _1465;
    assign _3279 = _3274 ? _1260 : _3277;
    assign _3273 = _373 == _1464;
    assign _3294 = _3273 ? _3293 : _3279;
    assign _50 = _3294;
    always @(posedge _366) begin
        if (_364)
            _3277 <= _1260;
        else
            _3277 <= _50;
    end
    assign _3468 = f_watch[1:1];
    assign _3467 = f_changed[1:1];
    assign _3469 = _3467 & _3468;
    assign _3471 = _3469 ? _3277 : _1260;
    assign _3477 = _3471 < _3476;
    assign _3478 = _3477 ? _3476 : _3471;
    assign _3312 = _3299 + _3561;
    assign _3308 = _3299 == _3597;
    assign _3309 = ~ _3308;
    assign _3306 = f_changed[2:2];
    assign _3310 = _3306 & _3309;
    assign _3313 = _3310 ? _3312 : _3299;
    assign _3303 = f_changed[2:2];
    assign _3304 = ~ _3303;
    assign _3302 = f_chg_now[2:2];
    assign _3305 = _3302 & _3304;
    assign _3315 = _3305 ? _3561 : _3313;
    assign _3296 = _373 == _1465;
    assign _3301 = _3296 ? _1260 : _3299;
    assign _3295 = _373 == _1464;
    assign _3316 = _3295 ? _3315 : _3301;
    assign _51 = _3316;
    always @(posedge _366) begin
        if (_364)
            _3299 <= _1260;
        else
            _3299 <= _51;
    end
    assign _3461 = f_watch[2:2];
    assign _3460 = f_changed[2:2];
    assign _3462 = _3460 & _3461;
    assign _3464 = _3462 ? _3299 : _1260;
    assign _3334 = _3321 + _3561;
    assign _3330 = _3321 == _3597;
    assign _3331 = ~ _3330;
    assign _3328 = f_changed[3:3];
    assign _3332 = _3328 & _3331;
    assign _3335 = _3332 ? _3334 : _3321;
    assign _3325 = f_changed[3:3];
    assign _3326 = ~ _3325;
    assign _3324 = f_chg_now[3:3];
    assign _3327 = _3324 & _3326;
    assign _3337 = _3327 ? _3561 : _3335;
    assign _3318 = _373 == _1465;
    assign _3323 = _3318 ? _1260 : _3321;
    assign _3317 = _373 == _1464;
    assign _3338 = _3317 ? _3337 : _3323;
    assign _52 = _3338;
    always @(posedge _366) begin
        if (_364)
            _3321 <= _1260;
        else
            _3321 <= _52;
    end
    assign _3456 = f_watch[3:3];
    assign _3455 = f_changed[3:3];
    assign _3457 = _3455 & _3456;
    assign _3459 = _3457 ? _3321 : _1260;
    assign _3465 = _3459 < _3464;
    assign _3466 = _3465 ? _3464 : _3459;
    assign _3479 = _3466 < _3478;
    assign _3480 = _3479 ? _3478 : _3466;
    assign _3356 = _3343 + _3561;
    assign _3352 = _3343 == _3597;
    assign _3353 = ~ _3352;
    assign _3350 = f_changed[4:4];
    assign _3354 = _3350 & _3353;
    assign _3357 = _3354 ? _3356 : _3343;
    assign _3347 = f_changed[4:4];
    assign _3348 = ~ _3347;
    assign _3346 = f_chg_now[4:4];
    assign _3349 = _3346 & _3348;
    assign _3359 = _3349 ? _3561 : _3357;
    assign _3340 = _373 == _1465;
    assign _3345 = _3340 ? _1260 : _3343;
    assign _3339 = _373 == _1464;
    assign _3360 = _3339 ? _3359 : _3345;
    assign _53 = _3360;
    always @(posedge _366) begin
        if (_364)
            _3343 <= _1260;
        else
            _3343 <= _53;
    end
    assign _3447 = f_watch[4:4];
    assign _3446 = f_changed[4:4];
    assign _3448 = _3446 & _3447;
    assign _3450 = _3448 ? _3343 : _1260;
    assign _3378 = _3365 + _3561;
    assign _3374 = _3365 == _3597;
    assign _3375 = ~ _3374;
    assign _3372 = f_changed[5:5];
    assign _3376 = _3372 & _3375;
    assign _3379 = _3376 ? _3378 : _3365;
    assign _3369 = f_changed[5:5];
    assign _3370 = ~ _3369;
    assign _3368 = f_chg_now[5:5];
    assign _3371 = _3368 & _3370;
    assign _3381 = _3371 ? _3561 : _3379;
    assign _3362 = _373 == _1465;
    assign _3367 = _3362 ? _1260 : _3365;
    assign _3361 = _373 == _1464;
    assign _3382 = _3361 ? _3381 : _3367;
    assign _54 = _3382;
    always @(posedge _366) begin
        if (_364)
            _3365 <= _1260;
        else
            _3365 <= _54;
    end
    assign _3442 = f_watch[5:5];
    assign _3441 = f_changed[5:5];
    assign _3443 = _3441 & _3442;
    assign _3445 = _3443 ? _3365 : _1260;
    assign _3451 = _3445 < _3450;
    assign _3452 = _3451 ? _3450 : _3445;
    assign _3400 = _3387 + _3561;
    assign _3396 = _3387 == _3597;
    assign _3397 = ~ _3396;
    assign _3394 = f_changed[6:6];
    assign _3398 = _3394 & _3397;
    assign _3401 = _3398 ? _3400 : _3387;
    assign _3391 = f_changed[6:6];
    assign _3392 = ~ _3391;
    assign _3390 = f_chg_now[6:6];
    assign _3393 = _3390 & _3392;
    assign _3403 = _3393 ? _3561 : _3401;
    assign _3384 = _373 == _1465;
    assign _3389 = _3384 ? _1260 : _3387;
    assign _3383 = _373 == _1464;
    assign _3404 = _3383 ? _3403 : _3389;
    assign _55 = _3404;
    always @(posedge _366) begin
        if (_364)
            _3387 <= _1260;
        else
            _3387 <= _55;
    end
    assign _3435 = f_watch[6:6];
    assign _3434 = f_changed[6:6];
    assign _3436 = _3434 & _3435;
    assign _3438 = _3436 ? _3387 : _1260;
    assign _3422 = _3409 + _3561;
    assign _3418 = _3409 == _3597;
    assign _3419 = ~ _3418;
    assign _3416 = f_changed[7:7];
    assign _3420 = _3416 & _3419;
    assign _3423 = _3420 ? _3422 : _3409;
    assign _3413 = f_changed[7:7];
    assign _3414 = ~ _3413;
    assign _3412 = f_chg_now[7:7];
    assign _3415 = _3412 & _3414;
    assign _3425 = _3415 ? _3561 : _3423;
    assign _3406 = _373 == _1465;
    assign _3411 = _3406 ? _1260 : _3409;
    assign _3405 = _373 == _1464;
    assign _3426 = _3405 ? _3425 : _3411;
    assign _56 = _3426;
    always @(posedge _366) begin
        if (_364)
            _3409 <= _1260;
        else
            _3409 <= _56;
    end
    assign _3430 = f_watch[7:7];
    assign _3429 = f_changed[7:7];
    assign _3431 = _3429 & _3430;
    assign _3433 = _3431 ? _3409 : _1260;
    assign _3439 = _3433 < _3438;
    assign _3440 = _3439 ? _3438 : _3433;
    assign _3453 = _3440 < _3452;
    assign _3454 = _3453 ? _3452 : _3440;
    assign _3481 = _3454 < _3480;
    assign _3482 = _3481 ? _3480 : _3454;
    assign _3483 = f_unexp_now ? _3482 : _1260;
    assign _3532 = f_amb_now ? _3531 : _3483;
    assign _3427 = ts_reg[2:0];
    assign _3533 = _3427 < _3532;
    assign _3535 = _3533 ? ts_hi_m1 : _3534;
    assign _3537 = { _3535,
                     _3536 };
    assign _3538 = { _3537,
                     _1393,
                     _2767,
                     _396 };
    always @(posedge _366) begin
        if (_364)
            _3541 <= _3596;
        else
            _3541 <= _3538;
    end
    assign _57 = _3541;
    always @(posedge _366) begin
        if (_364)
            _3558 <= _3596;
        else
            if (_3557)
                _3558 <= _57;
    end
    assign _3551 = _3549 + _3561;
    assign _3552 = _3546 ? _3551 : _3549;
    assign _58 = _3552;
    always @(posedge _366) begin
        if (_364)
            _3549 <= _1260;
        else
            _3549 <= _58;
    end
    always @* begin
        case (_3549)
        0:
            _3601 <= _3558;
        1:
            _3601 <= _3564;
        2:
            _3601 <= _3570;
        3:
            _3601 <= _3576;
        4:
            _3601 <= _3582;
        5:
            _3601 <= _3588;
        6:
            _3601 <= _3594;
        default:
            _3601 <= _3600;
        endcase
    end
    assign _59 = _3601;
    assign _7569 = _59[7:0];
    assign _7568 = _1521[2:0];
    always @* begin
        case (_7568)
        0:
            _7575 <= _7569;
        1:
            _7575 <= _7570;
        2:
            _7575 <= _7571;
        3:
            _7575 <= _7572;
        4:
            _7575 <= _7573;
        default:
            _7575 <= _7574;
        endcase
    end
    assign _7577 = _111 ? _1473 : _7575;
    assign _7566 = _62[31:24];
    assign _7565 = _62[23:16];
    assign _7564 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3602 = ~ f_sweeping;
    assign _3603 = _1501 & _3602;
    assign _3605 = _3603 ? _61 : _1440;
    assign _62 = _3605;
    assign _7563 = _62[7:0];
    assign _7562 = _1521[1:0];
    always @* begin
        case (_7562)
        0:
            _7567 <= _7563;
        1:
            _7567 <= _7564;
        2:
            _7567 <= _7565;
        default:
            _7567 <= _7566;
        endcase
    end
    assign _7557 = { _1260,
                     _5477 };
    assign _7555 = _63[15:8];
    assign _63 = _3608;
    assign _7554 = _63[7:0];
    assign _64 = _736;
    assign _7552 = _65[23:20];
    assign _7553 = { _2391,
                     _7552 };
    assign _7550 = _65[19:12];
    assign _7548 = _65[11:8];
    assign _7549 = { _2391,
                     _7548 };
    assign _3609 = { _1923,
                     _2275 };
    assign _65 = _3609;
    assign _7546 = _65[7:0];
    assign _7545 = _72[39:32];
    assign _7544 = _72[31:24];
    assign _7543 = _72[23:16];
    assign _7542 = _72[15:8];
    assign _3645 = _3639 + _2572;
    assign _3641 = _3639 == _1471;
    assign _3642 = ~ _3641;
    assign _3633 = ~ g_rx_push_0;
    assign _3630 = _2251 == _1260;
    assign _3631 = ~ _3630;
    assign _3627 = _1956 | _776;
    assign _3624 = ~ _2214;
    assign _3625 = _3623 & _3624;
    assign _3626 = _3625 & _1960;
    assign _3628 = _3626 & _3627;
    assign _3632 = _3628 & _3631;
    assign _3634 = _3632 & _3633;
    assign _3620 = _3615 & _3619;
    assign _3635 = _3620 | _3634;
    assign _3636 = _3635 | _104;
    assign _3643 = _3636 & _3642;
    assign _3646 = _3643 ? _3645 : _3639;
    assign _3648 = _3612 ? _1473 : _3646;
    assign _66 = _3648;
    always @(posedge _366) begin
        if (_364)
            _3639 <= _1473;
        else
            _3639 <= _66;
    end
    assign _3687 = _3681 + _2572;
    assign _3683 = _3681 == _1471;
    assign _3684 = ~ _3683;
    assign _3675 = ~ g_rx_push;
    assign _3672 = _1880 == _1260;
    assign _3673 = ~ _3672;
    assign _3669 = _1582 | _790;
    assign _3666 = ~ _1843;
    assign _3667 = _3665 & _3666;
    assign _3668 = _3667 & _1586;
    assign _3670 = _3668 & _3669;
    assign _3674 = _3670 & _3673;
    assign _3676 = _3674 & _3675;
    assign _3619 = _3616 ? _3618 : _750;
    assign _3661 = _3658 & _3619;
    assign _3662 = _3660 | _3661;
    assign _3677 = _3662 | _3676;
    assign _3678 = _3677 | _103;
    assign _3685 = _3678 & _3684;
    assign _3688 = _3685 ? _3687 : _3681;
    assign _3690 = _3612 ? _1473 : _3688;
    assign _67 = _3690;
    always @(posedge _366) begin
        if (_364)
            _3681 <= _1473;
        else
            _3681 <= _67;
    end
    assign _3733 = _3727 + _2572;
    assign _3729 = _3727 == _1471;
    assign _3730 = ~ _3729;
    assign _3723 = _3720 & _750;
    assign _3724 = _3722 | _3723;
    assign _3731 = _3724 & _3730;
    assign _3734 = _3731 ? _3733 : _3727;
    assign _3736 = _3612 ? _1473 : _3734;
    assign _68 = _3736;
    always @(posedge _366) begin
        if (_364)
            _3727 <= _1473;
        else
            _3727 <= _68;
    end
    assign _3746 = _3740 + _2572;
    assign _3742 = _3740 == _1471;
    assign _3743 = ~ _3742;
    assign _3744 = _3737 & _3743;
    assign _3747 = _3744 ? _3746 : _3740;
    assign _3749 = _3612 ? _1473 : _3747;
    assign _69 = _3749;
    always @(posedge _366) begin
        if (_364)
            _3740 <= _1473;
        else
            _3740 <= _69;
    end
    assign _3778 = _3772 + _2572;
    assign _3774 = _3772 == _1471;
    assign _3775 = ~ _3774;
    assign _3776 = _3769 & _3775;
    assign _3779 = _3776 ? _3778 : _3772;
    assign _3763 = _1451[5:5];
    assign _3762 = _3760 == _2391;
    assign _3764 = _3762 ? _3763 : _1252;
    assign _3765 = _3758 ? _3764 : _1252;
    assign _70 = _3765;
    always @(posedge _366) begin
        if (_364)
            _3612 <= _1252;
        else
            _3612 <= _70;
    end
    assign _3781 = _3612 ? _1473 : _3779;
    assign _71 = _3781;
    always @(posedge _366) begin
        if (_364)
            _3772 <= _1473;
        else
            _3772 <= _71;
    end
    assign _3782 = { _3772,
                     _3740,
                     _3727,
                     _3681,
                     _3639 };
    assign _72 = _3782;
    assign _7541 = _72[7:0];
    assign _7540 = _1521[3:0];
    always @* begin
        case (_7540)
        0:
            _7559 <= _7541;
        1:
            _7559 <= _7542;
        2:
            _7559 <= _7543;
        3:
            _7559 <= _7544;
        4:
            _7559 <= _7545;
        5:
            _7559 <= _7546;
        6:
            _7559 <= _7549;
        7:
            _7559 <= _7550;
        8:
            _7559 <= _7553;
        9:
            _7559 <= _64;
        10:
            _7559 <= _7554;
        11:
            _7559 <= _7555;
        12:
            _7559 <= _7557;
        default:
            _7559 <= _1473;
        endcase
    end
    assign _7537 = { _2868,
                     _796 };
    assign _73 = _1563;
    assign _7535 = { gnd,
                     _73 };
    assign _7534 = { _1260,
                     _2798 };
    assign _7531 = _2786[4:0];
    assign _7529 = _2786[5:5];
    assign _7532 = { _7529,
                     _2713,
                     _7531 };
    assign _7528 = 8'b01000000;
    assign _7527 = 8'b00100000;
    assign _7526 = 8'b00100100;
    assign _7525 = 8'b00000010;
    assign _3836 = 1'b1;
    assign _3798 = f_act_en & _3797;
    assign _3832 = _3798 & _3831;
    assign _3837 = _3832 ? _3836 : _3835;
    assign _3839 = _3785 ? _1252 : _3837;
    assign _74 = _3839;
    always @(posedge _366) begin
        if (_364)
            _3835 <= _1252;
        else
            _3835 <= _74;
    end
    assign _75 = _3835;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7524 = { _77,
                     _76,
                     _75,
                     _2868 };
    assign _3848 = _1521[3:0];
    assign _3850 = _3848 == _2381;
    assign _3851 = _3850 ? _1451 : _2601;
    assign _3852 = _3847 ? _3851 : _2601;
    assign _78 = _3852;
    always @(posedge _366) begin
        if (_364)
            _2601 <= _1473;
        else
            _2601 <= _78;
    end
    assign _3853 = _1521[3:0];
    assign _3855 = _3853 == _2386;
    assign _3856 = _3855 ? _1451 : _2604;
    assign _3857 = _3847 ? _3856 : _2604;
    assign _79 = _3857;
    always @(posedge _366) begin
        if (_364)
            _2604 <= _1473;
        else
            _2604 <= _79;
    end
    assign _3858 = _1521[3:0];
    assign _3860 = _3858 == _2391;
    assign _3861 = _3860 ? _1451 : _2607;
    assign _3862 = _3847 ? _3861 : _2607;
    assign _80 = _3862;
    always @(posedge _366) begin
        if (_364)
            _2607 <= _1473;
        else
            _2607 <= _80;
    end
    assign _7522 = _1521[3:0];
    always @* begin
        case (_7522)
        0:
            _7538 <= _2607;
        1:
            _7538 <= _2604;
        2:
            _7538 <= _2601;
        3:
            _7538 <= _7524;
        4:
            _7538 <= _7525;
        5:
            _7538 <= _7526;
        6:
            _7538 <= _7527;
        7:
            _7538 <= _7528;
        8:
            _7538 <= _7189;
        9:
            _7538 <= _7197;
        10:
            _7538 <= _7205;
        11:
            _7538 <= _7213;
        12:
            _7538 <= _7532;
        13:
            _7538 <= _7534;
        14:
            _7538 <= _7535;
        default:
            _7538 <= _7537;
        endcase
    end
    assign _7520 = _83[15:8];
    assign _3914 = _3912 ? _3561 : _3885;
    assign _3884 = f_lane0_out ? _3579 : _3567;
    assign _3885 = _3878 ? _3884 : _3881;
    assign _3915 = _2154 ? _3914 : _3885;
    assign _3917 = _3864 ? _1260 : _3915;
    assign _3919 = _3623 ? _1260 : _3917;
    assign _81 = _3919;
    always @(posedge _366) begin
        if (_364)
            _3881 <= _1260;
        else
            _3881 <= _81;
    end
    assign _3978 = { _776,
                     _779,
                     _782,
                     _785,
                     gnd,
                     _3881 };
    assign _3971 = _3969 ? _3561 : _3942;
    assign _3941 = f_lane1_out ? _3579 : _3567;
    assign _3942 = _3935 ? _3941 : _3938;
    assign _3972 = _1783 ? _3971 : _3942;
    assign _3974 = _3921 ? _1260 : _3972;
    assign _3976 = _3665 ? _1260 : _3974;
    assign _82 = _3976;
    always @(posedge _366) begin
        if (_364)
            _3938 <= _1260;
        else
            _3938 <= _82;
    end
    assign _3977 = { _790,
                     _793,
                     _803,
                     _810,
                     gnd,
                     _3938 };
    assign _3979 = { _3977,
                     _3978 };
    assign _83 = _3979;
    assign _7519 = _83[7:0];
    assign _7518 = _3985[23:16];
    assign _7517 = _3985[15:8];
    assign _3984 = 24'b000000000000000000000000;
    assign _3996 = _86[31:8];
    assign _3992 = _1521[3:0];
    assign _3994 = _3992 == _2351;
    assign _3990 = _1435 == _1260;
    assign _3988 = _1427 & _1432;
    assign _3991 = _3988 & _3990;
    assign _3995 = _3991 & _3994;
    assign _3997 = _3995 ? _3996 : _3985;
    assign _3998 = _3987 ? _3997 : _3985;
    assign _3999 = _3982 ? _3998 : _3985;
    assign _84 = _3999;
    always @(posedge _366) begin
        if (_364)
            _3985 <= _3984;
        else
            _3985 <= _84;
    end
    assign _7516 = _3985[7:0];
    assign _4000 = 32'b00000000000000000000000000000001;
    assign _4001 = ts_reg + _4000;
    assign _85 = _4001;
    always @(posedge _366) begin
        if (_364)
            ts_reg <= _1440;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7515 = _86[7:0];
    assign _87 = _1393;
    assign _7514 = { _2713,
                     _87 };
    assign _4074 = _4070 ? _4062 : _4073;
    assign _4076 = _3785 ? _1260 : _4074;
    assign _88 = _4076;
    always @(posedge _366) begin
        if (_364)
            _4073 <= _1260;
        else
            _4073 <= _88;
    end
    assign _89 = _4073;
    assign _4069 = ~ _4068;
    assign _4059 = _4007 ? _3561 : _3567;
    assign _4056 = _4031 ? _3573 : _3579;
    assign _4060 = _4023 ? _4059 : _4056;
    assign _4052 = _4040 ? _3585 : _3591;
    assign _4053 = _4045 ? _4052 : _3597;
    assign _4061 = _4036 ? _4060 : _4053;
    assign _4044 = _4043 & _3616;
    assign _4037 = _1906 | _1499;
    assign _4038 = _4037 | _4015;
    assign _4039 = _4038 | _1553;
    assign _4040 = f_sweeping & _4039;
    assign _4045 = _4040 | _4044;
    assign _4046 = _4045 | _1569;
    assign _4032 = f_image_valid & _2507;
    assign _4033 = ~ _4032;
    assign _4034 = _2492 & _4033;
    assign _4029 = _4026[1:1];
    assign _4030 = _4029 & _2434;
    assign _4084 = _1521[5:5];
    assign _4086 = _4084 == _1252;
    assign _4088 = _4086 ? _1464 : _2713;
    assign _4081 = _1521[5:5];
    assign _4083 = _4081 == _3836;
    assign _4090 = _4083 ? _1465 : _4088;
    assign _4091 = _4079 ? _4090 : _2713;
    assign _90 = _4091;
    always @(posedge _366) begin
        if (_364)
            _4026 <= _2713;
        else
            _4026 <= _90;
    end
    assign _4027 = _4026[0:0];
    assign _4028 = _4027 & _2408;
    assign _4031 = _4028 | _4030;
    assign _4035 = _4031 | _4034;
    assign _91 = _1389;
    always @(posedge _366) begin
        if (_364)
            _1457 <= _1252;
        else
            _1457 <= _91;
    end
    assign _4020 = _1389 | _1457;
    assign _4019 = _1499 & _1501;
    assign _4021 = _4019 & _4020;
    assign _4017 = ~ _1501;
    assign _4014 = _1435 == _3567;
    assign _4009 = _1419 == _1260;
    assign _4010 = _3982 & _4009;
    assign _4011 = _4010 & _1427;
    assign _4012 = _4011 & _1432;
    assign _4015 = _4012 & _4014;
    assign _1523 = 2'b11;
    assign _1522 = _1521[1:0];
    assign _1524 = _1522 == _1523;
    assign _4094 = _1524 ? _3836 : _1252;
    assign _1437 = _1435 == _3567;
    assign _1438 = _1434 & _1437;
    assign _4095 = _1438 ? _4094 : _1252;
    assign _92 = _4095;
    always @(posedge _366) begin
        if (_364)
            _1499 <= _1252;
        else
            _1499 <= _92;
    end
    assign _4016 = _1499 | _4015;
    assign _4018 = _4016 & _4017;
    assign _4022 = _4018 | _4021;
    assign _4006 = ~ _1501;
    assign _4005 = _1906 | _4004;
    assign _4007 = _4005 & _4006;
    assign _4023 = _4007 | _4022;
    assign _4036 = _4023 | _4035;
    assign _4047 = _4036 | _4046;
    assign _4062 = _4047 ? _4061 : _1260;
    assign _4064 = _4062 == _1260;
    assign _4065 = ~ _4064;
    assign _4070 = _4065 & _4069;
    assign _4102 = _4070 ? _3836 : _4068;
    assign _4098 = _1451[3:3];
    assign _4097 = _3760 == _2391;
    assign _4099 = _4097 ? _4098 : _1252;
    assign _4100 = _3758 ? _4099 : _1252;
    assign _93 = _4100;
    always @(posedge _366) begin
        if (_364)
            _3785 <= _1252;
        else
            _3785 <= _93;
    end
    assign _4104 = _3785 ? _1252 : _4102;
    assign _94 = _4104;
    always @(posedge _366) begin
        if (_364)
            _4068 <= _1252;
        else
            _4068 <= _94;
    end
    assign _95 = _4068;
    assign _96 = f_tx_empty;
    assign _97 = _1394;
    always @(posedge _366) begin
        if (_364)
            _1397 <= _1473;
        else
            _1397 <= _97;
    end
    assign _1394 = { _1393,
                     f_winner };
    assign _3767 = _1394 == _1397;
    assign _3768 = ~ _3767;
    assign _4105 = ~ _1389;
    assign _4106 = _1386 & _4105;
    assign _98 = _4106;
    always @(posedge _366) begin
        if (_364)
            _1389 <= _1252;
        else
            _1389 <= _98;
    end
    assign _1385 = _1384[2:2];
    assign _1386 = _1381 & _1385;
    assign _3766 = _1386 & _1389;
    assign _3769 = _3766 & _3768;
    assign _4108 = _3769 ? _3836 : _2776;
    assign _4110 = _2508 ? _1252 : _4108;
    assign _99 = _4110;
    always @(posedge _366) begin
        if (_364)
            _2776 <= _1252;
        else
            _2776 <= _99;
    end
    assign _100 = _2776;
    assign _3737 = _186 & _3060;
    assign _4115 = _3737 ? _3836 : _4113;
    assign _4117 = _2508 ? _1252 : _4115;
    assign _101 = _4117;
    always @(posedge _366) begin
        if (_364)
            _4113 <= _1252;
        else
            _4113 <= _101;
    end
    assign _102 = _4113;
    assign _4118 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4118;
    assign _103 = f_pkt_drop1;
    assign _4120 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4120;
    assign _104 = f_pkt_drop0;
    assign _4127 = _104 | _103;
    assign _4125 = _308 & _3618;
    assign _3721 = ~ _3720;
    assign _3714 = f_eng_wait & f_eng_push;
    assign _3722 = _3714 & _3721;
    assign _3659 = ~ _3658;
    assign _3655 = _3651 & _3654;
    assign _3660 = _3655 & _3659;
    assign _4122 = _3660 | _3722;
    assign _105 = _4122;
    assign _4123 = f_rx_push & _750;
    assign _4124 = _4123 | _105;
    assign _4126 = _4124 | _4125;
    assign _4128 = _4126 | _4127;
    assign _4130 = _4128 ? _3836 : _2773;
    assign _4132 = _2508 ? _1252 : _4130;
    assign _106 = _4132;
    always @(posedge _366) begin
        if (_364)
            _2773 <= _1252;
        else
            _2773 <= _106;
    end
    assign _107 = _2773;
    assign _7512 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4134 = _3760 == _2371;
    assign _4135 = _4134 ? _1451 : _2598;
    assign _4136 = _3758 ? _4135 : _2598;
    assign _108 = _4136;
    always @(posedge _366) begin
        if (_364)
            _2598 <= _1473;
        else
            _2598 <= _108;
    end
    assign _7511 = { _2713,
                     _2504 };
    assign _7509 = { _2713,
                     _2499 };
    assign _109 = f_in_fetch;
    assign _110 = _3618;
    assign _111 = _2805;
    assign _7506 = ~ _111;
    assign _112 = _2860;
    assign _7505 = ~ _112;
    assign _2737 = _480[60:60];
    assign _2738 = f_in_eval & _2737;
    assign _113 = _2738;
    assign _4145 = _480[61:61];
    assign _4146 = f_entry_now & _4145;
    assign _4148 = _4146 ? _3836 : _2811;
    assign _4139 = _1451[2:2];
    assign _4138 = _3760 == _2391;
    assign _4140 = _4138 ? _4139 : _1252;
    assign _4141 = _3758 ? _4140 : _1252;
    assign _114 = _4141;
    always @(posedge _366) begin
        if (_364)
            _4144 <= _1252;
        else
            _4144 <= _114;
    end
    assign _4150 = _4144 ? _1252 : _4148;
    assign _4152 = _2508 ? _1252 : _4150;
    assign _115 = _4152;
    always @(posedge _366) begin
        if (_364)
            _2811 <= _1252;
        else
            _2811 <= _115;
    end
    assign _4169 = _117 + _2386;
    assign _4167 = _117 - _2386;
    assign _4170 = _3062 ? _4169 : _4167;
    assign _3545 = ~ _2805;
    assign _4158 = _1521[2:0];
    assign _4160 = _4158 == _3585;
    assign _4156 = _1435 == _3573;
    assign _4157 = _4154 & _4156;
    assign _4161 = _4157 & _4160;
    assign _4164 = _4161 ? _3836 : _1252;
    assign _116 = _4164;
    always @(posedge _366) begin
        if (_364)
            _3544 <= _1252;
        else
            _3544 <= _116;
    end
    assign _3546 = _3544 & _3545;
    assign _3060 = _117 == _2351;
    assign _3061 = ~ _3060;
    assign _3062 = _186 & _3061;
    assign _4165 = _3062 ^ _3546;
    assign _4171 = _4165 ? _4170 : _117;
    always @(posedge _366) begin
        if (_364)
            _4174 <= _2391;
        else
            _4174 <= _4171;
    end
    assign _117 = _4174;
    assign _2805 = _117 == _2391;
    assign _2806 = ~ _2805;
    assign _4178 = _1451[4:0];
    assign _4175 = _1521[3:0];
    assign _4177 = _4175 == _2326;
    assign _4179 = _4177 ? _4178 : _2798;
    assign _4180 = _3847 ? _4179 : _2798;
    assign _118 = _4180;
    always @(posedge _366) begin
        if (_364)
            _2798 <= _2868;
        else
            _2798 <= _118;
    end
    assign _2799 = { gnd,
                     _2798 };
    assign _2800 = _2799 < _309;
    assign _2801 = ~ _2800;
    assign _2795 = _2786[5:5];
    assign _2802 = _2795 & _2801;
    assign _2785 = 6'b000000;
    assign _4185 = _1451[4:0];
    assign _4184 = _1451[7:7];
    assign _4186 = { _4184,
                     _4185 };
    assign _4181 = _1521[3:0];
    assign _4183 = _4181 == _2331;
    assign _4187 = _4183 ? _4186 : _2786;
    assign _4188 = _3847 ? _4187 : _2786;
    assign _119 = _4188;
    always @(posedge _366) begin
        if (_364)
            _2786 <= _2785;
        else
            _2786 <= _119;
    end
    assign _2787 = _2786[4:0];
    assign _2789 = _2787 == _2868;
    assign _2791 = _2789 ? _2874 : _2787;
    assign _2792 = { gnd,
                     _2791 };
    assign _2793 = f_rx_rc < _2792;
    assign _2794 = ~ _2793;
    assign _2803 = _2794 | _2802;
    assign _2807 = _2803 | _2806;
    assign _2808 = _2807 | _2742;
    assign _2812 = _2808 | _2811;
    assign _120 = _2812;
    assign _4193 = f_policy == _1523;
    assign _4195 = _4193 ? _3836 : _2742;
    assign _4191 = f_policy == _2713;
    assign _4197 = _4191 ? _3836 : _4195;
    assign _4198 = f_viol_now ? _4197 : _2742;
    assign _4199 = _1381 ? _2742 : _4198;
    assign _4189 = _373 == _1465;
    assign _4200 = _4189 ? _4199 : _2742;
    assign _4202 = _2508 ? _1252 : _4200;
    assign _121 = _4202;
    always @(posedge _366) begin
        if (_364)
            _2742 <= _1252;
        else
            _2742 <= _121;
    end
    assign _122 = _2742;
    assign _7438 = f_entry_now ? _1465 : _373;
    assign _7434 = _4218 ? _1464 : _373;
    assign _7425 = f_policy == _1523;
    assign _7427 = _7425 ? _2713 : _373;
    assign _7424 = f_policy == _1465;
    assign _7429 = _7424 ? _1464 : _7427;
    assign _7423 = f_policy == _2713;
    assign _7431 = _7423 ? _2713 : _7429;
    assign _7432 = f_viol_now ? _7431 : _373;
    assign _1376 = f_chgmask3 & f_multi_eff;
    assign _1378 = _1376 == _1473;
    assign _1369 = _1324 == _1249;
    assign _1364 = 16'b0000000000000000;
    assign _1365 = _1324 == _1364;
    assign _1366 = _1365 & _1346;
    assign _1363 = _1300 == _1320;
    assign _1367 = _1363 | _1366;
    assign _1370 = _1299 ? _1369 : _1367;
    assign _1360 = _845[3:0];
    assign _1362 = _1360 == _2391;
    assign _1371 = _1362 | _1370;
    assign _1358 = _1324 == _1249;
    assign _1354 = _1324 == _1364;
    assign _1355 = _1354 & _1346;
    assign _1352 = _1300 == _1320;
    assign _1356 = _1352 | _1355;
    assign _1359 = _1299 ? _1358 : _1356;
    assign _1350 = _1311 == _1249;
    assign _1345 = { _1267,
                     f_adjage3 };
    assign _1346 = _1297 < _1345;
    assign _1343 = _1311 == _1364;
    assign _1347 = _1343 & _1346;
    assign _1341 = _1300 == _1308;
    assign _1348 = _1341 | _1347;
    assign _1351 = _1299 ? _1350 : _1348;
    assign _1340 = _887[104:103];
    always @* begin
        case (_1340)
        0:
            _1372 <= vdd;
        1:
            _1372 <= _1351;
        2:
            _1372 <= _1359;
        default:
            _1372 <= _1371;
        endcase
    end
    assign _1339 = ~ _818;
    assign _1373 = _1339 | _1372;
    assign _1332 = _887[62:62];
    assign _1331 = _1329 == _2391;
    assign _1333 = _1331 & _1332;
    assign _1334 = _1333 & f_tx_last;
    assign _1335 = ~ _1334;
    assign _1329 = _887[61:58];
    always @* begin
        case (_1329)
        0:
            _1336 <= _1335;
        1:
            _1336 <= _738;
        2:
            _1336 <= _742;
        3:
            _1336 <= _746;
        4:
            _1336 <= f_tx_empty;
        5:
            _1336 <= _750;
        6:
            _1336 <= f_flag6;
        7:
            _1336 <= _771;
        8:
            _1336 <= _776;
        9:
            _1336 <= _779;
        10:
            _1336 <= _782;
        11:
            _1336 <= _785;
        12:
            _1336 <= _790;
        13:
            _1336 <= _793;
        14:
            _1336 <= _807;
        default:
            _1336 <= _810;
        endcase
    end
    assign _1337 = _1336 ^ _1332;
    assign _1324 = _887[57:42];
    assign _1326 = _1324 == _1249;
    assign _1319 = 17'b00000000000000000;
    assign _1315 = _1197[57:42];
    assign _1316 = { gnd,
                     _1315 };
    assign _1317 = _1316 + _1304;
    always @(posedge _366) begin
        if (_364)
            _1320 <= _1319;
        else
            _1320 <= _1317;
    end
    assign _1321 = _1320 < _1300;
    assign _1322 = ~ _1321;
    assign _1311 = _887[41:26];
    assign _1313 = _1311 == _1364;
    assign _1303 = 14'b00000000000000;
    assign _1304 = { _1303,
                     _1236 };
    assign _1301 = _1197[41:26];
    assign _1302 = { gnd,
                     _1301 };
    assign _1305 = _1302 + _1304;
    always @(posedge _366) begin
        if (_364)
            _1308 <= _1319;
        else
            _1308 <= _1305;
    end
    assign _1300 = { gnd,
                     _1297 };
    assign _1309 = _1300 < _1308;
    assign _1310 = ~ _1309;
    assign _1314 = _1310 | _1313;
    assign _1323 = _1314 & _1322;
    assign _1242 = _887[25:24];
    always @* begin
        case (_1242)
        0:
            _1297 <= f_clk0;
        1:
            _1297 <= _427;
        2:
            _1297 <= _430;
        default:
            _1297 <= _430;
        endcase
    end
    assign _1299 = _1297 == _1249;
    assign _1327 = _1299 ? _1326 : _1323;
    assign _1291 = f_changed_all & f_chgmask3;
    assign _1293 = _1291 == _1473;
    assign _1294 = ~ _1293;
    assign _1290 = f_chgmask3 == _1473;
    assign _1295 = _1290 | _1294;
    assign _1284 = _887[7:0];
    assign _1282 = _887[15:8];
    assign _1283 = _396 ^ _1282;
    assign _1285 = _1283 & _1284;
    assign _1287 = _1285 == _1473;
    assign _1288 = f_valid3 & _1287;
    assign _1296 = _1288 & _1295;
    assign _1328 = _1296 & _1327;
    assign _1338 = _1328 & _1337;
    assign _1374 = _1338 & _1373;
    assign _1375 = f_in_eval & _1374;
    assign _1379 = _1375 & _1378;
    assign f_fire3 = _1379 & _902;
    assign _867 = f_chgmask0 & f_multi_eff;
    assign _869 = _867 == _1473;
    assign _855 = _719 == _1249;
    assign _851 = _719 == _1364;
    assign _852 = _851 & _829;
    assign _849 = _435 == _715;
    assign _853 = _849 | _852;
    assign _856 = _433 ? _855 : _853;
    assign _846 = _845[3:0];
    assign _848 = _846 == _2391;
    assign _857 = _848 | _856;
    assign _841 = _719 == _1249;
    assign _837 = _719 == _1364;
    assign _838 = _837 & _829;
    assign _835 = _435 == _715;
    assign _839 = _835 | _838;
    assign _842 = _433 ? _841 : _839;
    assign _833 = _706 == _1249;
    assign _828 = { _1267,
                    f_adjage0 };
    assign _829 = _431 < _828;
    assign _823 = _706 == _1364;
    assign _830 = _823 & _829;
    assign _821 = _435 == _703;
    assign _831 = _821 | _830;
    assign _834 = _433 ? _833 : _831;
    assign _820 = _389[104:103];
    always @* begin
        case (_820)
        0:
            _858 <= vdd;
        1:
            _858 <= _834;
        2:
            _858 <= _842;
        default:
            _858 <= _857;
        endcase
    end
    assign _819 = ~ _818;
    assign _859 = _819 | _858;
    assign _727 = _389[62:62];
    assign _726 = _724 == _2391;
    assign _728 = _726 & _727;
    assign _732 = _728 & f_tx_last;
    assign _733 = ~ _732;
    assign _724 = _389[61:58];
    always @* begin
        case (_724)
        0:
            _811 <= _733;
        1:
            _811 <= _738;
        2:
            _811 <= _742;
        3:
            _811 <= _746;
        4:
            _811 <= f_tx_empty;
        5:
            _811 <= _750;
        6:
            _811 <= f_flag6;
        7:
            _811 <= _771;
        8:
            _811 <= _776;
        9:
            _811 <= _779;
        10:
            _811 <= _782;
        11:
            _811 <= _785;
        12:
            _811 <= _790;
        13:
            _811 <= _793;
        14:
            _811 <= _807;
        default:
            _811 <= _810;
        endcase
    end
    assign _812 = _811 ^ _727;
    assign _719 = _389[57:42];
    assign _721 = _719 == _1249;
    assign _710 = _458[57:42];
    assign _711 = { gnd,
                    _710 };
    assign _712 = _711 + _699;
    always @(posedge _366) begin
        if (_364)
            _715 <= _1319;
        else
            _715 <= _712;
    end
    assign _716 = _715 < _435;
    assign _717 = ~ _716;
    assign _706 = _389[41:26];
    assign _708 = _706 == _1364;
    assign _699 = { _1303,
                    _698 };
    assign _459 = _458[41:26];
    assign _460 = { gnd,
                    _459 };
    assign _700 = _460 + _699;
    always @(posedge _366) begin
        if (_364)
            _703 <= _1319;
        else
            _703 <= _700;
    end
    assign _435 = { gnd,
                    _431 };
    assign _704 = _435 < _703;
    assign _705 = ~ _704;
    assign _709 = _705 | _708;
    assign _718 = _709 & _717;
    assign _421 = _389[25:24];
    always @* begin
        case (_421)
        0:
            _431 <= f_clk0;
        1:
            _431 <= _427;
        2:
            _431 <= _430;
        default:
            _431 <= _430;
        endcase
    end
    assign _433 = _431 == _1249;
    assign _722 = _433 ? _721 : _718;
    assign _415 = f_changed_all & f_chgmask0;
    assign _417 = _415 == _1473;
    assign _418 = ~ _417;
    assign _406 = f_chgmask0 == _1473;
    assign _419 = _406 | _418;
    assign _399 = _389[7:0];
    assign _397 = _389[15:8];
    assign _398 = _396 ^ _397;
    assign _400 = _398 & _399;
    assign _402 = _400 == _1473;
    assign _7163 = f_beat + _3561;
    assign _4219 = _4218 ? _4216 : _1393;
    assign _4206 = _2508 ? _2504 : _4205;
    assign _123 = _4206;
    always @(posedge _366) begin
        if (_364)
            _4205 <= _2785;
        else
            _4205 <= _123;
    end
    assign _4209 = f_policy == _1465;
    assign _4210 = _4209 ? _4205 : _1393;
    assign _4211 = f_viol_now ? _4210 : _1393;
    assign _4220 = _1381 ? _4219 : _4211;
    assign _4207 = _373 == _1465;
    assign _4221 = _4207 ? _4220 : _1393;
    assign _4222 = _2508 ? _2499 : _4221;
    assign _124 = _4222;
    always @(posedge _366) begin
        if (_364)
            _1393 <= _2785;
        else
            _1393 <= _124;
    end
    assign _4215 = _887[110:105];
    assign _4214 = _881[110:105];
    assign _4213 = _875[110:105];
    assign _4212 = _389[110:105];
    always @* begin
        case (f_winner)
        0:
            _4216 <= _4212;
        1:
            _4216 <= _4213;
        2:
            _4216 <= _4214;
        default:
            _4216 <= _4215;
        endcase
    end
    assign _4217 = _4216 == _1393;
    assign _4218 = ~ _4217;
    assign _7159 = _4218 ? _1260 : f_beat;
    assign _7154 = f_policy == _1465;
    assign _7156 = _7154 ? _1260 : f_beat;
    assign _2760 = f_changed_all & f_watch;
    assign _2762 = _2760 == _1473;
    assign _2763 = ~ _2762;
    assign _2758 = ~ _1381;
    assign _2759 = f_in_eval & _2758;
    assign f_unexp_now = _2759 & _2763;
    assign _4226 = ~ f_amb_now;
    assign _4227 = _2757 & _4226;
    assign _4229 = _4227 ? _3836 : _4225;
    assign _4230 = _1381 ? _4225 : _4229;
    assign _4225 = f_act_en ? _1252 : _2755;
    assign _4223 = _373 == _1465;
    assign _4231 = _4223 ? _4230 : _4225;
    assign _125 = _4231;
    always @(posedge _366) begin
        if (_364)
            _2755 <= _1252;
        else
            _2755 <= _125;
    end
    assign _2756 = ~ _2755;
    assign _7148 = { _1267,
                     _7053 };
    assign _7144 = 16'b0000000000000001;
    assign _7145 = f_clk0 + _7144;
    assign _7141 = f_clk0 == _1249;
    assign _7142 = ~ _7141;
    assign _7143 = f_tick & _7142;
    assign _7146 = _7143 ? _7145 : f_clk0;
    assign _7039 = _480[26:24];
    assign _7037 = _887[93:91];
    assign _7036 = _881[93:91];
    assign _7035 = _875[93:91];
    assign _7034 = _389[93:91];
    assign _1185 = f_chgmask2 & f_multi_eff;
    assign _1187 = _1185 == _1473;
    assign _1178 = _1130 == _1249;
    assign _1174 = _1130 == _1364;
    assign _1175 = _1174 & _1155;
    assign _1172 = _1066 == _1126;
    assign _1176 = _1172 | _1175;
    assign _1179 = _1065 ? _1178 : _1176;
    assign _1169 = _845[3:0];
    assign _1171 = _1169 == _2391;
    assign _1180 = _1171 | _1179;
    assign _1167 = _1130 == _1249;
    assign _1163 = _1130 == _1364;
    assign _1164 = _1163 & _1155;
    assign _1161 = _1066 == _1126;
    assign _1165 = _1161 | _1164;
    assign _1168 = _1065 ? _1167 : _1165;
    assign _1159 = _1117 == _1249;
    assign _1154 = { _1267,
                     f_adjage2 };
    assign _1155 = _1063 < _1154;
    assign _1149 = _1117 == _1364;
    assign _1156 = _1149 & _1155;
    assign _1147 = _1066 == _1114;
    assign _1157 = _1147 | _1156;
    assign _1160 = _1065 ? _1159 : _1157;
    assign _1146 = _881[104:103];
    always @* begin
        case (_1146)
        0:
            _1181 <= vdd;
        1:
            _1181 <= _1160;
        2:
            _1181 <= _1168;
        default:
            _1181 <= _1180;
        endcase
    end
    assign _1145 = ~ _818;
    assign _1182 = _1145 | _1181;
    assign _1138 = _881[62:62];
    assign _1137 = _1135 == _2391;
    assign _1139 = _1137 & _1138;
    assign _1140 = _1139 & f_tx_last;
    assign _1141 = ~ _1140;
    assign _1135 = _881[61:58];
    always @* begin
        case (_1135)
        0:
            _1142 <= _1141;
        1:
            _1142 <= _738;
        2:
            _1142 <= _742;
        3:
            _1142 <= _746;
        4:
            _1142 <= f_tx_empty;
        5:
            _1142 <= _750;
        6:
            _1142 <= f_flag6;
        7:
            _1142 <= _771;
        8:
            _1142 <= _776;
        9:
            _1142 <= _779;
        10:
            _1142 <= _782;
        11:
            _1142 <= _785;
        12:
            _1142 <= _790;
        13:
            _1142 <= _793;
        14:
            _1142 <= _807;
        default:
            _1142 <= _810;
        endcase
    end
    assign _1143 = _1142 ^ _1138;
    assign _1130 = _881[57:42];
    assign _1132 = _1130 == _1249;
    assign _1121 = _1067[57:42];
    assign _1122 = { gnd,
                     _1121 };
    assign _1123 = _1122 + _1110;
    always @(posedge _366) begin
        if (_364)
            _1126 <= _1319;
        else
            _1126 <= _1123;
    end
    assign _1127 = _1126 < _1066;
    assign _1128 = ~ _1127;
    assign _1117 = _881[41:26];
    assign _1119 = _1117 == _1364;
    assign _1110 = { _1303,
                     _1109 };
    assign _1068 = _1067[41:26];
    assign _1069 = { gnd,
                     _1068 };
    assign _1111 = _1069 + _1110;
    always @(posedge _366) begin
        if (_364)
            _1114 <= _1319;
        else
            _1114 <= _1111;
    end
    assign _1066 = { gnd,
                     _1063 };
    assign _1115 = _1066 < _1114;
    assign _1116 = ~ _1115;
    assign _1120 = _1116 | _1119;
    assign _1129 = _1120 & _1128;
    assign _1062 = _881[25:24];
    always @* begin
        case (_1062)
        0:
            _1063 <= f_clk0;
        1:
            _1063 <= _427;
        2:
            _1063 <= _430;
        default:
            _1063 <= _430;
        endcase
    end
    assign _1065 = _1063 == _1249;
    assign _1133 = _1065 ? _1132 : _1129;
    assign _1056 = f_changed_all & f_chgmask2;
    assign _1058 = _1056 == _1473;
    assign _1059 = ~ _1058;
    assign _1055 = f_chgmask2 == _1473;
    assign _1060 = _1055 | _1059;
    assign _1049 = _881[7:0];
    assign _1047 = _881[15:8];
    assign _1048 = _396 ^ _1047;
    assign _1050 = _1048 & _1049;
    assign _1052 = _1050 == _1473;
    assign _1053 = f_valid2 & _1052;
    assign _1061 = _1053 & _1060;
    assign _1134 = _1061 & _1133;
    assign _1144 = _1134 & _1143;
    assign _1183 = _1144 & _1182;
    assign _1184 = f_in_eval & _1183;
    assign _1188 = _1184 & _1187;
    assign f_fire2 = _1188 & _902;
    assign _1192 = f_fire2 ? _1465 : _1523;
    assign f_policy = _480[59:58];
    assign _901 = f_policy == _1464;
    assign f_chgmask3 = _887[23:16];
    assign f_valid3 = _887[111:111];
    assign _891 = f_valid3 ? f_chgmask3 : _1473;
    assign f_chgmask2 = _881[23:16];
    assign f_valid2 = _881[111:111];
    assign _885 = f_valid2 ? f_chgmask2 : _1473;
    assign _879 = f_valid1 ? f_chgmask1 : _1473;
    assign f_chgmask0 = _389[23:16];
    assign _873 = f_valid0 ? f_chgmask0 : _1473;
    assign f_watch = _480[57:50];
    assign _874 = f_watch | _873;
    assign _880 = _874 | _879;
    assign _886 = _880 | _885;
    assign f_relevant = _886 | _891;
    assign _893 = f_multi_eff & f_relevant;
    assign _895 = _893 == _1473;
    assign _896 = ~ _895;
    assign f_amb_now = f_in_eval & _896;
    assign _898 = ~ f_amb_now;
    assign _902 = _898 | _901;
    assign _865 = f_changed & f_chg_now;
    assign _4236 = f_changed & f_chg_now;
    assign _4237 = _864 | _4236;
    assign _4233 = _373 == _1465;
    assign _4235 = _4233 ? _1473 : _864;
    assign _4232 = _373 == _1464;
    assign _4238 = _4232 ? _4237 : _4235;
    assign _4240 = _2508 ? _1473 : _4238;
    assign _126 = _4240;
    always @(posedge _366) begin
        if (_364)
            _864 <= _1473;
        else
            _864 <= _126;
    end
    assign f_multi_eff = _864 | _865;
    assign _1042 = f_chgmask1 & f_multi_eff;
    assign _1044 = _1042 == _1473;
    assign _1035 = _987 == _1249;
    assign _1031 = _987 == _1364;
    assign _1032 = _1031 & _1012;
    assign _1029 = _923 == _983;
    assign _1033 = _1029 | _1032;
    assign _1036 = _922 ? _1035 : _1033;
    assign _844 = 16'b1010110011100001;
    assign _4245 = _845[10:10];
    assign _4244 = _845[12:12];
    assign _4246 = _4244 ^ _4245;
    assign _4243 = _845[13:13];
    assign _4247 = _4243 ^ _4246;
    assign _4242 = _845[15:15];
    assign _4248 = _4242 ^ _4247;
    assign _4241 = _845[14:0];
    assign _4249 = { _4241,
                     _4248 };
    assign _127 = _4249;
    always @(posedge _366) begin
        if (_364)
            _845 <= _844;
        else
            _845 <= _127;
    end
    assign _1026 = _845[3:0];
    assign _1028 = _1026 == _2391;
    assign _1037 = _1028 | _1036;
    assign _1024 = _987 == _1249;
    assign _1020 = _987 == _1364;
    assign _1021 = _1020 & _1012;
    assign _1018 = _923 == _983;
    assign _1022 = _1018 | _1021;
    assign _1025 = _922 ? _1024 : _1022;
    assign _1016 = _974 == _1249;
    assign _1011 = { _1267,
                     f_adjage1 };
    assign _1012 = _920 < _1011;
    assign _1006 = _974 == _1364;
    assign _1013 = _1006 & _1012;
    assign _1004 = _923 == _971;
    assign _1014 = _1004 | _1013;
    assign _1017 = _922 ? _1016 : _1014;
    assign _1003 = _875[104:103];
    always @* begin
        case (_1003)
        0:
            _1038 <= vdd;
        1:
            _1038 <= _1017;
        2:
            _1038 <= _1025;
        default:
            _1038 <= _1037;
        endcase
    end
    assign _4250 = _1384[1:0];
    assign _4251 = _2508 ? _4250 : _816;
    assign _128 = _4251;
    always @(posedge _366) begin
        if (_364)
            _816 <= _2713;
        else
            _816 <= _128;
    end
    assign _818 = _816 == _1465;
    assign _1002 = ~ _818;
    assign _1039 = _1002 | _1038;
    assign _4255 = _3969 ? _3836 : _4253;
    assign _4253 = _3935 ? _3836 : _810;
    assign _4256 = _1783 ? _4255 : _4253;
    assign _4258 = _3921 ? _1252 : _4256;
    assign _4260 = _3665 ? _1252 : _4258;
    assign _129 = _4260;
    always @(posedge _366) begin
        if (_364)
            _810 <= _1252;
        else
            _810 <= _129;
    end
    assign _4764 = _4279[7:0];
    assign _4765 = _4764 == _4563;
    assign _4730 = _4279[7:0];
    assign _4731 = _4730 + _4563;
    assign _4732 = { _1473,
                     _4731 };
    assign _4726 = 16'b1010000000000001;
    assign _4724 = _4718[15:1];
    assign _4725 = { _1252,
                     _4724 };
    assign _4727 = _4725 ^ _4726;
    assign _4721 = _4718[15:1];
    assign _4722 = { _1252,
                     _4721 };
    assign _4714 = _4708[15:1];
    assign _4715 = { _1252,
                     _4714 };
    assign _4717 = _4715 ^ _4726;
    assign _4711 = _4708[15:1];
    assign _4712 = { _1252,
                     _4711 };
    assign _4704 = _4698[15:1];
    assign _4705 = { _1252,
                     _4704 };
    assign _4707 = _4705 ^ _4726;
    assign _4701 = _4698[15:1];
    assign _4702 = { _1252,
                     _4701 };
    assign _4694 = _4688[15:1];
    assign _4695 = { _1252,
                     _4694 };
    assign _4697 = _4695 ^ _4726;
    assign _4691 = _4688[15:1];
    assign _4692 = { _1252,
                     _4691 };
    assign _4684 = _4678[15:1];
    assign _4685 = { _1252,
                     _4684 };
    assign _4687 = _4685 ^ _4726;
    assign _4681 = _4678[15:1];
    assign _4682 = { _1252,
                     _4681 };
    assign _4674 = _4668[15:1];
    assign _4675 = { _1252,
                     _4674 };
    assign _4677 = _4675 ^ _4726;
    assign _4671 = _4668[15:1];
    assign _4672 = { _1252,
                     _4671 };
    assign _4664 = _4658[15:1];
    assign _4665 = { _1252,
                     _4664 };
    assign _4667 = _4665 ^ _4726;
    assign _4661 = _4658[15:1];
    assign _4662 = { _1252,
                     _4661 };
    assign _4654 = _4648[15:1];
    assign _4655 = { _1252,
                     _4654 };
    assign _4657 = _4655 ^ _4726;
    assign _4651 = _4648[15:1];
    assign _4652 = { _1252,
                     _4651 };
    assign _4647 = { _1473,
                     _4563 };
    assign _4648 = _4279 ^ _4647;
    assign _4649 = _4648[0:0];
    assign _4658 = _4649 ? _4657 : _4652;
    assign _4659 = _4658[0:0];
    assign _4668 = _4659 ? _4667 : _4662;
    assign _4669 = _4668[0:0];
    assign _4678 = _4669 ? _4677 : _4672;
    assign _4679 = _4678[0:0];
    assign _4688 = _4679 ? _4687 : _4682;
    assign _4689 = _4688[0:0];
    assign _4698 = _4689 ? _4697 : _4692;
    assign _4699 = _4698[0:0];
    assign _4708 = _4699 ? _4707 : _4702;
    assign _4709 = _4708[0:0];
    assign _4718 = _4709 ? _4717 : _4712;
    assign _4719 = _4718[0:0];
    assign _4728 = _4719 ? _4727 : _4722;
    assign _4642 = 8'b00000111;
    assign _4639 = _4634[6:0];
    assign _4641 = { _4639,
                     _1252 };
    assign _4643 = _4641 ^ _4642;
    assign _4636 = _4634[6:0];
    assign _4638 = { _4636,
                     _1252 };
    assign _4629 = _4624[6:0];
    assign _4631 = { _4629,
                     _1252 };
    assign _4633 = _4631 ^ _4642;
    assign _4626 = _4624[6:0];
    assign _4628 = { _4626,
                     _1252 };
    assign _4619 = _4614[6:0];
    assign _4621 = { _4619,
                     _1252 };
    assign _4623 = _4621 ^ _4642;
    assign _4616 = _4614[6:0];
    assign _4618 = { _4616,
                     _1252 };
    assign _4609 = _4604[6:0];
    assign _4611 = { _4609,
                     _1252 };
    assign _4613 = _4611 ^ _4642;
    assign _4606 = _4604[6:0];
    assign _4608 = { _4606,
                     _1252 };
    assign _4599 = _4594[6:0];
    assign _4601 = { _4599,
                     _1252 };
    assign _4603 = _4601 ^ _4642;
    assign _4596 = _4594[6:0];
    assign _4598 = { _4596,
                     _1252 };
    assign _4589 = _4584[6:0];
    assign _4591 = { _4589,
                     _1252 };
    assign _4593 = _4591 ^ _4642;
    assign _4586 = _4584[6:0];
    assign _4588 = { _4586,
                     _1252 };
    assign _4579 = _4574[6:0];
    assign _4581 = { _4579,
                     _1252 };
    assign _4583 = _4581 ^ _4642;
    assign _4576 = _4574[6:0];
    assign _4578 = { _4576,
                     _1252 };
    assign _4569 = _4564[6:0];
    assign _4571 = { _4569,
                     _1252 };
    assign _4573 = _4571 ^ _4642;
    assign _4566 = _4564[6:0];
    assign _4568 = { _4566,
                     _1252 };
    always @(posedge _366) begin
        if (_364)
            _4562 <= _1473;
        else
            _4562 <= _4559;
    end
    assign _4282 = _796[2:2];
    assign _4563 = _4282 ? _4562 : f_eng_d;
    assign _4281 = _4279[7:0];
    assign _4564 = _4281 ^ _4563;
    assign _4565 = _4564[7:7];
    assign _4574 = _4565 ? _4573 : _4568;
    assign _4575 = _4574[7:7];
    assign _4584 = _4575 ? _4583 : _4578;
    assign _4585 = _4584[7:7];
    assign _4594 = _4585 ? _4593 : _4588;
    assign _4595 = _4594[7:7];
    assign _4604 = _4595 ? _4603 : _4598;
    assign _4605 = _4604[7:7];
    assign _4614 = _4605 ? _4613 : _4608;
    assign _4615 = _4614[7:7];
    assign _4624 = _4615 ? _4623 : _4618;
    assign _4625 = _4624[7:7];
    assign _4634 = _4625 ? _4633 : _4628;
    assign _4635 = _4634[7:7];
    assign _4644 = _4635 ? _4643 : _4638;
    assign _4645 = { _1473,
                     _4644 };
    assign _4275 = _4261 == _1465;
    assign _4278 = _4275 ? _1249 : _1364;
    assign _4736 = _4261 == _2713;
    assign _4738 = _4736 ? _1364 : _4278;
    assign _4734 = _4270 ? _4733 : _3608;
    assign _4739 = _4264 ? _4738 : _4734;
    assign _130 = _4739;
    always @(posedge _366) begin
        if (_364)
            _3608 <= _1364;
        else
            _3608 <= _130;
    end
    assign _4755 = _4270 ? _1252 : _4273;
    assign _4751 = f_w_rx_pin[2:2];
    assign _4749 = f_w_rx_op == _2713;
    assign _4750 = _1381 & _4749;
    assign _4752 = _4750 & _4751;
    assign _4747 = _4746 | _187;
    assign _4753 = _4747 | _4752;
    assign _4757 = _4753 ? _3836 : _4755;
    assign _4759 = _4264 ? _1252 : _4757;
    assign _131 = _4759;
    always @(posedge _366) begin
        if (_364)
            _4273 <= _1252;
        else
            _4273 <= _131;
    end
    assign _4279 = _4273 ? _4278 : _3608;
    always @* begin
        case (_4261)
        0:
            _4733 <= _4279;
        1:
            _4733 <= _4645;
        2:
            _4733 <= _4728;
        default:
            _4733 <= _4732;
        endcase
    end
    assign _4763 = _4733 == _1364;
    assign _4761 = _4261 == _1523;
    assign _4766 = _4761 ? _4765 : _4763;
    assign _4266 = f_act_en & _3797;
    always @(posedge _366) begin
        if (_364)
            _4269 <= _1252;
        else
            _4269 <= _4266;
    end
    assign _4265 = _796[2:2];
    assign _4270 = _4265 ? _4269 : f_eng_push;
    assign _4767 = _4270 ? _4766 : _806;
    assign _4261 = _796[1:0];
    assign _4263 = _4261 == _2713;
    assign _4264 = _2508 | _4263;
    assign _4769 = _4264 ? _1252 : _4767;
    assign _132 = _4769;
    always @(posedge _366) begin
        if (_364)
            _806 <= _1252;
        else
            _806 <= _132;
    end
    assign _4784 = _4776 ^ _4783;
    assign _4792 = _4784 & _4791;
    assign _4794 = _4792 == _1364;
    assign _4771 = ~ _4770;
    assign _4795 = _4771 & _4794;
    assign _4797 = _4795 ? _3836 : _803;
    assign _4798 = _1797 ? _4797 : _803;
    assign _4799 = _3969 ? _803 : _4798;
    assign _4800 = _1783 ? _4799 : _803;
    assign _4802 = _3921 ? _1252 : _4800;
    assign _4804 = _3665 ? _1252 : _4802;
    assign _133 = _4804;
    always @(posedge _366) begin
        if (_364)
            _803 <= _1252;
        else
            _803 <= _133;
    end
    assign _4808 = _1451[2:0];
    assign _4805 = _1521[3:0];
    assign _4807 = _4805 == _2315;
    assign _4809 = _4807 ? _4808 : _796;
    assign _4810 = _3847 ? _4809 : _796;
    assign _134 = _4810;
    always @(posedge _366) begin
        if (_364)
            _796 <= _1260;
        else
            _796 <= _134;
    end
    assign _797 = _796[1:0];
    assign _799 = _797 == _2713;
    assign _800 = ~ _799;
    assign _807 = _800 ? _806 : _803;
    assign _4818 = _303[1:1];
    assign _4819 = ~ _4818;
    assign _4814 = _1521[4:0];
    assign _4816 = _4814 == _2976;
    assign _4811 = _1521[5:5];
    assign _4813 = _4811 == _3836;
    assign _4817 = _4813 & _4816;
    assign _4820 = _4817 & _4819;
    assign _4821 = _4820 ? _1451 : _4790;
    assign _4822 = _4079 ? _4821 : _4790;
    assign _135 = _4822;
    always @(posedge _366) begin
        if (_364)
            _4790 <= _1473;
        else
            _4790 <= _135;
    end
    assign _4830 = _303[1:1];
    assign _4831 = ~ _4830;
    assign _4826 = _1521[4:0];
    assign _4828 = _4826 == _2982;
    assign _4823 = _1521[5:5];
    assign _4825 = _4823 == _3836;
    assign _4829 = _4825 & _4828;
    assign _4832 = _4829 & _4831;
    assign _4833 = _4832 ? _1451 : _4787;
    assign _4834 = _4079 ? _4833 : _4787;
    assign _136 = _4834;
    always @(posedge _366) begin
        if (_364)
            _4787 <= _1473;
        else
            _4787 <= _136;
    end
    assign _4791 = { _4787,
                     _4790 };
    assign _4842 = _303[1:1];
    assign _4843 = ~ _4842;
    assign _4838 = _1521[4:0];
    assign _4840 = _4838 == _2964;
    assign _4835 = _1521[5:5];
    assign _4837 = _4835 == _3836;
    assign _4841 = _4837 & _4840;
    assign _4844 = _4841 & _4843;
    assign _4845 = _4844 ? _1451 : _4782;
    assign _4846 = _4079 ? _4845 : _4782;
    assign _137 = _4846;
    always @(posedge _366) begin
        if (_364)
            _4782 <= _1473;
        else
            _4782 <= _137;
    end
    assign _4854 = _303[1:1];
    assign _4855 = ~ _4854;
    assign _4850 = _1521[4:0];
    assign _4852 = _4850 == _2970;
    assign _4847 = _1521[5:5];
    assign _4849 = _4847 == _3836;
    assign _4853 = _4849 & _4852;
    assign _4856 = _4853 & _4855;
    assign _4857 = _4856 ? _1451 : _4779;
    assign _4858 = _4079 ? _4857 : _4779;
    assign _138 = _4858;
    always @(posedge _366) begin
        if (_364)
            _4779 <= _1473;
        else
            _4779 <= _138;
    end
    assign _4783 = { _4779,
                     _4782 };
    assign _4897 = g_crc_0[31:16];
    assign _4898 = _4897 ^ _4783;
    assign _4899 = _4898 & _4791;
    assign _4901 = _4899 == _1364;
    assign _4872 = _3960 == _4871;
    assign _4873 = ~ _4872;
    assign _4875 = _4865 ? _4874 : g_crc_bad;
    assign _4876 = _1797 ? _4875 : g_crc_bad;
    assign _4877 = _3969 ? g_crc_bad : _4876;
    assign _4878 = _1783 ? _4877 : g_crc_bad;
    assign _4880 = _3921 ? _1252 : _4878;
    assign _139 = _4880;
    always @(posedge _366) begin
        if (_364)
            g_crc_bad <= _1252;
        else
            g_crc_bad <= _139;
    end
    assign _4874 = g_crc_bad | _4873;
    assign _4891 = ~ _4874;
    assign _4889 = 6'b000001;
    assign _4890 = g_left_0 == _4889;
    assign _4892 = _4890 ? _4891 : _793;
    assign _4893 = _4865 ? _4892 : _793;
    assign _4894 = _1797 ? _4893 : _793;
    assign _4895 = _3969 ? _793 : _4894;
    assign _4896 = _1783 ? _4895 : _793;
    assign _4884 = ~ _3665;
    assign _4882 = ~ _3921;
    assign _4881 = g_rx_push & _4770;
    assign _4883 = _4881 & _4882;
    assign _4885 = _4883 & _4884;
    assign _140 = _4885;
    always @(posedge _366) begin
        if (_364)
            g_resid_chk <= _1252;
        else
            g_resid_chk <= _140;
    end
    assign _4902 = g_resid_chk ? _4901 : _4896;
    assign _4904 = _3921 ? _1252 : _4902;
    assign _4906 = _3665 ? _1252 : _4904;
    assign _141 = _4906;
    always @(posedge _366) begin
        if (_364)
            _793 <= _1252;
        else
            _793 <= _141;
    end
    assign _4910 = _3912 ? _3836 : _4908;
    assign _4908 = _3878 ? _3836 : _785;
    assign _4911 = _2154 ? _4910 : _4908;
    assign _4913 = _3864 ? _1252 : _4911;
    assign _4915 = _3623 ? _1252 : _4913;
    assign _142 = _4915;
    always @(posedge _366) begin
        if (_364)
            _785 <= _1252;
        else
            _785 <= _142;
    end
    assign _4930 = _4922 ^ _4929;
    assign _4938 = _4930 & _4937;
    assign _4940 = _4938 == _1364;
    assign _4917 = ~ _4916;
    assign _4941 = _4917 & _4940;
    assign _4943 = _4941 ? _3836 : _782;
    assign _4944 = _2168 ? _4943 : _782;
    assign _4945 = _3912 ? _782 : _4944;
    assign _4946 = _2154 ? _4945 : _782;
    assign _4948 = _3864 ? _1252 : _4946;
    assign _4950 = _3623 ? _1252 : _4948;
    assign _143 = _4950;
    always @(posedge _366) begin
        if (_364)
            _782 <= _1252;
        else
            _782 <= _143;
    end
    assign _4958 = _303[0:0];
    assign _4959 = ~ _4958;
    assign _4954 = _1521[4:0];
    assign _4956 = _4954 == _2976;
    assign _4951 = _1521[5:5];
    assign _4953 = _4951 == _1252;
    assign _4957 = _4953 & _4956;
    assign _4960 = _4957 & _4959;
    assign _4961 = _4960 ? _1451 : _4936;
    assign _4962 = _4079 ? _4961 : _4936;
    assign _144 = _4962;
    always @(posedge _366) begin
        if (_364)
            _4936 <= _1473;
        else
            _4936 <= _144;
    end
    assign _4970 = _303[0:0];
    assign _4971 = ~ _4970;
    assign _4966 = _1521[4:0];
    assign _4968 = _4966 == _2982;
    assign _4963 = _1521[5:5];
    assign _4965 = _4963 == _1252;
    assign _4969 = _4965 & _4968;
    assign _4972 = _4969 & _4971;
    assign _4973 = _4972 ? _1451 : _4933;
    assign _4974 = _4079 ? _4973 : _4933;
    assign _145 = _4974;
    always @(posedge _366) begin
        if (_364)
            _4933 <= _1473;
        else
            _4933 <= _145;
    end
    assign _4937 = { _4933,
                     _4936 };
    assign _4982 = _303[0:0];
    assign _4983 = ~ _4982;
    assign _4978 = _1521[4:0];
    assign _4980 = _4978 == _2964;
    assign _4975 = _1521[5:5];
    assign _4977 = _4975 == _1252;
    assign _4981 = _4977 & _4980;
    assign _4984 = _4981 & _4983;
    assign _4985 = _4984 ? _1451 : _4928;
    assign _4986 = _4079 ? _4985 : _4928;
    assign _146 = _4986;
    always @(posedge _366) begin
        if (_364)
            _4928 <= _1473;
        else
            _4928 <= _146;
    end
    assign _4994 = _303[0:0];
    assign _4995 = ~ _4994;
    assign _4990 = _1521[4:0];
    assign _4992 = _4990 == _2970;
    assign _4987 = _1521[5:5];
    assign _4989 = _4987 == _1252;
    assign _4993 = _4989 & _4992;
    assign _4996 = _4993 & _4995;
    assign _4997 = _4996 ? _1451 : _4925;
    assign _4998 = _4079 ? _4997 : _4925;
    assign _147 = _4998;
    always @(posedge _366) begin
        if (_364)
            _4925 <= _1473;
        else
            _4925 <= _147;
    end
    assign _4929 = { _4925,
                     _4928 };
    assign _5037 = g_crc[31:16];
    assign _5038 = _5037 ^ _4929;
    assign _5039 = _5038 & _4937;
    assign _5041 = _5039 == _1364;
    assign _5012 = _3903 == _5011;
    assign _5013 = ~ _5012;
    assign _5015 = _5005 ? _5014 : g_crc_bad_0;
    assign _5016 = _2168 ? _5015 : g_crc_bad_0;
    assign _5017 = _3912 ? g_crc_bad_0 : _5016;
    assign _5018 = _2154 ? _5017 : g_crc_bad_0;
    assign _5020 = _3864 ? _1252 : _5018;
    assign _148 = _5020;
    always @(posedge _366) begin
        if (_364)
            g_crc_bad_0 <= _1252;
        else
            g_crc_bad_0 <= _148;
    end
    assign _5014 = g_crc_bad_0 | _5013;
    assign _5031 = ~ _5014;
    assign _5030 = g_left == _4889;
    assign _5032 = _5030 ? _5031 : _779;
    assign _5033 = _5005 ? _5032 : _779;
    assign _5034 = _2168 ? _5033 : _779;
    assign _5035 = _3912 ? _779 : _5034;
    assign _5036 = _2154 ? _5035 : _779;
    assign _5024 = ~ _3623;
    assign _5022 = ~ _3864;
    assign _5021 = g_rx_push_0 & _4916;
    assign _5023 = _5021 & _5022;
    assign _5025 = _5023 & _5024;
    assign _149 = _5025;
    always @(posedge _366) begin
        if (_364)
            g_resid_chk_0 <= _1252;
        else
            g_resid_chk_0 <= _149;
    end
    assign _5042 = g_resid_chk_0 ? _5041 : _5036;
    assign _5044 = _3864 ? _1252 : _5042;
    assign _5046 = _3623 ? _1252 : _5044;
    assign _150 = _5046;
    always @(posedge _366) begin
        if (_364)
            _779 <= _1252;
        else
            _779 <= _150;
    end
    assign _5048 = _3760 == _2366;
    assign _5049 = _5048 ? _1451 : _769;
    assign _5050 = _3758 ? _5049 : _769;
    assign _151 = _5050;
    always @(posedge _366) begin
        if (_364)
            _769 <= _1473;
        else
            _769 <= _151;
    end
    assign _770 = _769[6:0];
    assign _766 = f_rx_sr[7:1];
    assign _771 = _766 == _770;
    assign _764 = f_rx_sr[7:7];
    assign _762 = f_rx_sr[6:6];
    assign _760 = f_rx_sr[5:5];
    assign _758 = f_rx_sr[4:4];
    assign _756 = f_rx_sr[3:3];
    assign _754 = f_rx_sr[2:2];
    assign _752 = f_rx_sr[1:1];
    assign _751 = f_rx_sr[0:0];
    assign _753 = _751 ^ _752;
    assign _755 = _753 ^ _754;
    assign _757 = _755 ^ _756;
    assign _759 = _757 ^ _758;
    assign _761 = _759 ^ _760;
    assign _763 = _761 ^ _762;
    assign f_flag6 = _763 ^ _764;
    assign _749 = 6'b100000;
    assign _5089 = f_rx_used + _4889;
    assign _5087 = f_rx_used - _4889;
    assign _5090 = _2843 ? _5089 : _5087;
    assign _5083 = f_rx_rc - _4889;
    assign _5084 = _2862 ? _5083 : f_rx_rc;
    assign _5079 = ~ _187;
    assign _5072 = ~ f_eng_push;
    assign _5073 = _4746 & _5072;
    assign _5061 = _4746 & f_eng_push;
    assign _5060 = _5059 | _4746;
    assign _5062 = _3720 ? _5061 : _5060;
    assign _5055 = ~ _3720;
    assign _5056 = _5055 & _4746;
    assign _5063 = f_eng_wait ? _5062 : _5056;
    assign _5052 = ~ f_eng_push;
    assign _5051 = ~ f_eng_wait;
    assign _5053 = _5051 & _5052;
    assign _5054 = _187 | _5053;
    assign _5065 = _5054 ? _1252 : _5063;
    assign _152 = _5065;
    always @(posedge _366) begin
        if (_364)
            _5059 <= _1252;
        else
            _5059 <= _152;
    end
    assign _5074 = _5059 | _5073;
    assign _5071 = f_eng_wait & _3720;
    assign _5075 = _5071 & _5074;
    assign _5068 = ~ f_eng_push;
    assign _5069 = _5068 | _3720;
    assign _4742 = f_w_rx_pin[1:1];
    assign _4740 = ~ f_entry_now;
    assign _4741 = _3698 & _4740;
    assign _4743 = _4741 & _4742;
    always @(posedge _366) begin
        if (_364)
            _4746 <= _1252;
        else
            _4746 <= _4743;
    end
    assign _5066 = ~ f_eng_wait;
    assign _5067 = _5066 & _4746;
    assign _5070 = _5067 & _5069;
    assign _5076 = _5070 | _5075;
    assign _153 = _5076;
    assign _5080 = _153 & _5079;
    assign _5078 = ~ _5077;
    assign _5081 = _5078 | _5080;
    assign _5092 = _5081 ? _5091 : _5084;
    always @(posedge _366) begin
        if (_364)
            _5095 <= _2785;
        else
            _5095 <= _5092;
    end
    assign f_rx_rc = _5095;
    assign _2860 = f_rx_rc == _2785;
    assign _2861 = ~ _2860;
    assign _5097 = _1435 == _3585;
    assign _4153 = _1422 & _1427;
    assign _4154 = _4153 & _1432;
    assign _5098 = _4154 & _5097;
    assign _5101 = _5098 ? _3836 : _1252;
    assign _155 = _5101;
    always @(posedge _366) begin
        if (_364)
            _2858 <= _1252;
        else
            _2858 <= _155;
    end
    assign _2862 = _2858 & _2861;
    assign _2842 = ~ _187;
    assign _2840 = ~ _750;
    assign _5108 = ~ _5107;
    assign _5104 = f_eng_wait | f_eng_push;
    assign _5102 = _3651 | _3654;
    assign _5103 = _3615 | _5102;
    assign _5105 = _5103 | _5104;
    assign _5109 = _5105 & _5108;
    assign f_rx_push = _5109;
    assign _2841 = f_rx_push & _2840;
    assign _2843 = _2841 & _2842;
    assign _5085 = _2843 ^ _2862;
    assign _5091 = _5085 ? _5090 : f_rx_used;
    assign _5110 = _187 ? _5084 : _5091;
    always @(posedge _366) begin
        if (_364)
            _5113 <= _2785;
        else
            _5113 <= _5110;
    end
    assign f_rx_used = _5113;
    assign _750 = f_rx_used == _749;
    assign _746 = f_rx_sr[0:0];
    assign _5133 = f_tx_sr[7:1];
    assign _5134 = { vdd,
                     _5133 };
    assign _5129 = f_tx_sr[7:4];
    assign _5130 = { _2315,
                     _5129 };
    assign _5126 = f_tx_sr[7:2];
    assign _5127 = { _1523,
                     _5126 };
    assign _5123 = f_tx_sr[7:1];
    assign _5124 = { vdd,
                     _5123 };
    assign _2570 = f_w_rx_pin[1:0];
    assign _2563 = f_w_rx_op == _2713;
    assign _2571 = _2563 ? _2570 : _2713;
    always @* begin
        case (_2571)
        0:
            _5132 <= _5124;
        1:
            _5132 <= _5127;
        2:
            _5132 <= _5130;
        default:
            _5132 <= _1471;
        endcase
    end
    assign _5135 = f_entry_now ? _5134 : _5132;
    assign _5121 = _4559[7:7];
    assign _5120 = _4559[6:6];
    assign _5119 = _4559[5:5];
    assign _5118 = _4559[4:4];
    assign _5117 = _4559[3:3];
    assign _5116 = _4559[2:2];
    assign _5115 = _4559[1:1];
    assign _5114 = _4559[0:0];
    assign _5122 = { _5114,
                     _5115,
                     _5116,
                     _5117,
                     _5118,
                     _5119,
                     _5120,
                     _5121 };
    assign _4559 = f_tx_empty ? _1471 : _4557;
    always @* begin
        case (f_a_tx_op)
        0:
            _5136 <= f_tx_sr;
        1:
            _5136 <= _4559;
        2:
            _5136 <= _5122;
        default:
            _5136 <= _5135;
        endcase
    end
    assign _5137 = f_act_en ? _5136 : f_tx_sr;
    assign _158 = _5137;
    always @(posedge _366) begin
        if (_364)
            f_tx_sr <= _1473;
        else
            f_tx_sr <= _158;
    end
    assign _742 = f_tx_sr[0:0];
    assign _5139 = 8'b00001000;
    assign _5142 = _3760 == _2315;
    assign _5143 = _5142 ? _1451 : _5140;
    assign _5144 = _3758 ? _5143 : _5140;
    assign _159 = _5144;
    always @(posedge _366) begin
        if (_364)
            _5140 <= _5139;
        else
            _5140 <= _159;
    end
    assign _5163 = _736 + _2572;
    assign _5149 = _3760 == _2321;
    assign _5150 = _5149 ? _1451 : _5147;
    assign _5151 = _3758 ? _5150 : _5147;
    assign _160 = _5151;
    always @(posedge _366) begin
        if (_364)
            _5147 <= _4642;
        else
            _5147 <= _160;
    end
    assign _5161 = _1384[7:7];
    assign _5164 = _5161 ? _5163 : _5147;
    assign _5160 = _736 - _2572;
    assign _5157 = _480[30:29];
    assign _5155 = _887[99:98];
    assign _5154 = _881[99:98];
    assign _5153 = _875[99:98];
    assign _5152 = _389[99:98];
    always @* begin
        case (f_winner)
        0:
            _5156 <= _5152;
        1:
            _5156 <= _5153;
        2:
            _5156 <= _5154;
        default:
            _5156 <= _5155;
        endcase
    end
    assign _5158 = f_entry_now ? _5157 : _5156;
    always @* begin
        case (_5158)
        0:
            _5165 <= _736;
        1:
            _5165 <= _5160;
        2:
            _5165 <= _5164;
        default:
            _5165 <= _5140;
        endcase
    end
    assign _5166 = f_act_en ? _5165 : _736;
    assign _161 = _5166;
    always @(posedge _366) begin
        if (_364)
            _736 <= _1473;
        else
            _736 <= _161;
    end
    assign _738 = _736 == _1473;
    assign f_tx_head_mark = _4556[8:8];
    assign _7018 = _309 + _4889;
    assign _7016 = _309 - _4889;
    assign _7019 = _4362 ? _7018 : _7016;
    assign _3618 = _309 == _749;
    assign _4361 = ~ _3618;
    assign _4358 = ~ _3616;
    assign _5172 = _5169 ? _3836 : _1252;
    assign _162 = _5172;
    always @(posedge _366) begin
        if (_364)
            _4043 <= _1252;
        else
            _4043 <= _162;
    end
    assign _4359 = _4043 & _4358;
    assign _3613 = _2219 & _1960;
    assign _3614 = ~ _3613;
    assign _2256 = ~ g_rx_push_0;
    assign _2250 = g_bitpos + _3561;
    assign _2245 = ~ _2167;
    assign g_tx_bit = _2235 & _2243;
    assign _2246 = g_tx_bit & _2245;
    assign _2247 = _2246 & g_data_left;
    assign _2248 = _2203 | _2247;
    assign _2251 = _2248 ? _2250 : g_bitpos;
    assign _2253 = _2251 == _1260;
    assign _2254 = ~ _2253;
    assign _2215 = _2214 & _1960;
    assign _2255 = _2215 & _2254;
    assign _2257 = _2255 & _2256;
    always @(posedge _366) begin
        if (_364)
            _2260 <= _1252;
        else
            _2260 <= _2257;
    end
    assign _2208 = g_bitpos == _3597;
    assign _2195 = g_cnt[5:0];
    assign _2200 = _2195 < _2199;
    assign _2201 = ~ _2200;
    assign _2191 = g_cnt[15:6];
    assign _2193 = _2191 == _1264;
    assign _2194 = ~ _2193;
    assign _2202 = _2194 | _2201;
    assign _7001 = ~ _1962;
    assign _7002 = _1960 & _7001;
    assign _7003 = _7002 | _2221;
    assign _7006 = _7003 ? _1464 : _1465;
    assign _6994 = ~ _2243;
    assign _6995 = _2235 & _6994;
    assign _6996 = _776 | _6995;
    assign _6997 = _6996 | _6986;
    assign _6999 = _6997 ? _1465 : _6993;
    assign _6980 = g_run + _3561;
    assign _6977 = g_run + _3561;
    assign _6973 = vdd == g_last;
    assign _6971 = g_run == _1260;
    assign _6972 = ~ _6971;
    assign _6974 = _6972 & _6973;
    assign _6978 = _6974 ? _6977 : _3561;
    assign _6969 = _2158 == _1465;
    assign _6981 = _6969 ? _6980 : _6978;
    assign _6982 = _6981 == _2165;
    assign _6963 = g_run + _3561;
    assign _6959 = gnd == g_last;
    assign _6957 = g_run == _1260;
    assign _6958 = ~ _6957;
    assign _6960 = _6958 & _6959;
    assign _6964 = _6960 ? _6963 : _3561;
    assign _6955 = _2158 == _1465;
    assign _6966 = _6955 ? _1260 : _6964;
    assign _6967 = _6966 == _2165;
    assign _6983 = _3903 ? _6982 : _6967;
    assign _6984 = _2161 & _6983;
    assign _6985 = ~ _6984;
    assign _6951 = g_left == _4889;
    assign _6949 = g_left == _2785;
    assign _6952 = _5005 ? _6951 : _6949;
    assign _6944 = g_cnt + _7144;
    assign _6945 = _6944 == _2188;
    assign _6942 = g_cnt == _2188;
    assign _6946 = _2190 ? _6945 : _6942;
    assign _6940 = ~ _3912;
    assign _6941 = _2154 & _6940;
    assign _6947 = _6941 & _6946;
    assign _6953 = _6947 & _6952;
    assign _6986 = _6953 & _6985;
    assign _6988 = _6986 ? _1523 : _6939;
    assign _6990 = _3912 ? _2713 : _6988;
    assign _6936 = _2243 ? _6934 : _1523;
    assign _6930 = _1987 & _1985;
    assign _6932 = _6930 ? _1465 : g_mode_0;
    assign _6934 = _2223 ? _1465 : _6932;
    assign _6937 = _2235 ? _6936 : _6934;
    assign _5204 = _2243 ? _5203 : _5175;
    assign _5205 = _2235 ? _5204 : _5175;
    assign _163 = _5205;
    always @(posedge _366) begin
        if (_364)
            _5175 <= _1252;
        else
            _5175 <= _163;
    end
    assign _5217 = ~ _5203;
    assign _5215 = ~ f_lane0_out;
    assign _5216 = _5203 ? f_lane0_out : _5215;
    always @* begin
        case (_1988)
        0:
            _5218 <= _5203;
        1:
            _5218 <= _5216;
        2:
            _5218 <= _5217;
        default:
            _5218 <= _5203;
        endcase
    end
    assign _5219 = _2243 ? _5218 : _3836;
    assign _5220 = _2235 ? _5219 : f_lane0_out;
    assign _5212 = ~ _2234;
    assign _5209 = _1988 == _1465;
    assign _5206 = ~ _1960;
    assign _5207 = _1956 & _5206;
    assign _5210 = _5207 & _5209;
    assign _5211 = _5210 & _2153;
    assign _5213 = _5211 & _5212;
    assign _5221 = _5213 ? _5175 : _5220;
    assign _5223 = _3878 ? _3836 : _5221;
    assign _5225 = _2214 ? _3836 : _5223;
    assign _5227 = _3864 ? _3836 : _5225;
    assign _5229 = _3623 ? _3836 : _5227;
    assign _164 = _5229;
    always @(posedge _366) begin
        if (_364)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _164;
    end
    assign _3876 = _1978 == f_lane0_out;
    assign _3877 = ~ _3876;
    assign _2129 = _2123 == _1364;
    assign _2126 = _2044 == _2123;
    assign _2117 = _2005[15:2];
    assign _2118 = { _2713,
                     _2117 };
    assign _2114 = _2005[15:1];
    assign _2115 = { _1252,
                     _2114 };
    assign _2119 = _2115 + _2118;
    assign _2111 = _2005[15:1];
    assign _2112 = { _1252,
                     _2111 };
    assign _2109 = _1960 & _1990;
    assign _2120 = _2109 ? _2119 : _2112;
    always @(posedge _366) begin
        if (_364)
            _2123 <= _1364;
        else
            _2123 <= _2120;
    end
    assign _2124 = g_ph == _2123;
    assign _2108 = ~ _2107;
    assign _2125 = _2108 & _2124;
    assign _2127 = _2101 ? _2126 : _2125;
    assign _2130 = _1993 ? _2129 : _2127;
    assign _2153 = _1962 ? _2152 : _2130;
    assign _3872 = _1988 == _1465;
    assign _3873 = ~ _3872;
    assign _3869 = ~ _1962;
    assign _3867 = _1959[6:6];
    assign _6904 = ~ _1588;
    assign _6905 = _1586 & _6904;
    assign _6906 = _6905 | _1850;
    assign _6909 = _6906 ? _1464 : _1465;
    assign _6897 = ~ _1872;
    assign _6898 = _1864 & _6897;
    assign _6899 = _790 | _6898;
    assign _6900 = _6899 | _6889;
    assign _6902 = _6900 ? _1465 : _6896;
    assign _6883 = g_run_0 + _3561;
    assign _6880 = g_run_0 + _3561;
    assign _6876 = vdd == g_last_0;
    assign _6874 = g_run_0 == _1260;
    assign _6875 = ~ _6874;
    assign _6877 = _6875 & _6876;
    assign _6881 = _6877 ? _6880 : _3561;
    assign _6872 = _1787 == _1465;
    assign _6884 = _6872 ? _6883 : _6881;
    assign _6885 = _6884 == _1794;
    assign _6866 = g_run_0 + _3561;
    assign _6862 = gnd == g_last_0;
    assign _6860 = g_run_0 == _1260;
    assign _6861 = ~ _6860;
    assign _6863 = _6861 & _6862;
    assign _6867 = _6863 ? _6866 : _3561;
    assign _6858 = _1787 == _1465;
    assign _6869 = _6858 ? _1260 : _6867;
    assign _6870 = _6869 == _1794;
    assign _6886 = _3960 ? _6885 : _6870;
    assign _6887 = _1790 & _6886;
    assign _6888 = ~ _6887;
    assign _6854 = g_left_0 == _4889;
    assign _6852 = g_left_0 == _2785;
    assign _6855 = _4865 ? _6854 : _6852;
    assign _6847 = g_cnt_0 + _7144;
    assign _6848 = _6847 == _1817;
    assign _6845 = g_cnt_0 == _1817;
    assign _6849 = _1819 ? _6848 : _6845;
    assign _6843 = ~ _3969;
    assign _6844 = _1783 & _6843;
    assign _6850 = _6844 & _6849;
    assign _6856 = _6850 & _6855;
    assign _6889 = _6856 & _6888;
    assign _6891 = _6889 ? _1523 : _6842;
    assign _6893 = _3969 ? _2713 : _6891;
    assign _6839 = _1872 ? _6837 : _1523;
    assign _6833 = _1613 & _1611;
    assign _6835 = _6833 ? _1465 : g_mode;
    assign _6837 = _1852 ? _1465 : _6835;
    assign _6840 = _1864 ? _6839 : _6837;
    assign _5261 = _1872 ? _5260 : _5232;
    assign _5262 = _1864 ? _5261 : _5232;
    assign _165 = _5262;
    always @(posedge _366) begin
        if (_364)
            _5232 <= _1252;
        else
            _5232 <= _165;
    end
    assign _5274 = ~ _5260;
    assign _5272 = ~ f_lane1_out;
    assign _5273 = _5260 ? f_lane1_out : _5272;
    always @* begin
        case (_1614)
        0:
            _5275 <= _5260;
        1:
            _5275 <= _5273;
        2:
            _5275 <= _5274;
        default:
            _5275 <= _5260;
        endcase
    end
    assign _5276 = _1872 ? _5275 : _3836;
    assign _5277 = _1864 ? _5276 : f_lane1_out;
    assign _5269 = ~ _1863;
    assign _5266 = _1614 == _1465;
    assign _5263 = ~ _1586;
    assign _5264 = _1582 & _5263;
    assign _5267 = _5264 & _5266;
    assign _5268 = _5267 & _1782;
    assign _5270 = _5268 & _5269;
    assign _5278 = _5270 ? _5232 : _5277;
    assign _5280 = _3935 ? _3836 : _5278;
    assign _5282 = _1843 ? _3836 : _5280;
    assign _5284 = _3921 ? _3836 : _5282;
    assign _5286 = _3665 ? _3836 : _5284;
    assign _166 = _5286;
    always @(posedge _366) begin
        if (_364)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _166;
    end
    assign _3933 = _1604 == f_lane1_out;
    assign _3934 = ~ _3933;
    assign _3929 = _1614 == _1465;
    assign _3930 = ~ _3929;
    assign _3926 = ~ _1588;
    assign _3924 = _1585[6:6];
    assign _3922 = ~ _1586;
    assign _3923 = _1582 & _3922;
    assign _3925 = _3923 & _3924;
    assign _3927 = _3925 & _3926;
    assign _3931 = _3927 & _3930;
    assign _3932 = _3931 & _1782;
    assign _3935 = _3932 & _3934;
    assign _6842 = _3935 ? _2713 : _6840;
    assign _1758 = _1752 == _1364;
    assign _1755 = _1673 == _1752;
    assign _1746 = _1631[15:2];
    assign _1747 = { _2713,
                     _1746 };
    assign _1743 = _1631[15:1];
    assign _1744 = { _1252,
                     _1743 };
    assign _1748 = _1744 + _1747;
    assign _1740 = _1631[15:1];
    assign _1741 = { _1252,
                     _1740 };
    assign _1738 = _1586 & _1616;
    assign _1749 = _1738 ? _1748 : _1741;
    always @(posedge _366) begin
        if (_364)
            _1752 <= _1364;
        else
            _1752 <= _1749;
    end
    assign _1753 = g_ph_0 == _1752;
    assign _1737 = ~ _1736;
    assign _1754 = _1737 & _1753;
    assign _1729 = ~ g_hoff_0;
    assign _1706 = _1703[17:0];
    assign _1702 = 19'b0000000000000000000;
    assign _1700 = _1637 + _1639;
    always @(posedge _366) begin
        if (_364)
            _1703 <= _1702;
        else
            _1703 <= _1700;
    end
    assign _1704 = _1703[18:18];
    assign _1705 = ~ _1704;
    assign _1707 = { _1705,
                     _1706 };
    assign _1698 = _1690[17:0];
    assign _1696 = _1690[18:18];
    assign _1697 = ~ _1696;
    assign _1699 = { _1697,
                     _1698 };
    assign _1708 = _1699 < _1707;
    assign _1693 = _1690[17:0];
    assign _1688 = ~ _1668;
    assign _1687 = ~ _1686;
    assign _1689 = _1687 & _1688;
    assign _1683 = { gnd,
                     g_ph_0 };
    assign _1676 = g_ph_0 == _1364;
    assign _1677 = { _1676,
                     _1676 };
    assign _1678 = { _1677,
                     _1677 };
    assign _1679 = { _1678,
                     _1678 };
    assign _1680 = { _1679,
                     _1679 };
    assign _1681 = { _1680,
                     _1676 };
    assign _1674 = { gnd,
                     _1673 };
    assign _1682 = _1674 | _1681;
    assign _1667 = ~ _1666;
    assign _6781 = ~ g_hoff_0;
    assign _6778 = _1613 & _1611;
    assign _6779 = _6778 & _1616;
    assign _6780 = _6779 ? _1666 : g_hoff_0;
    assign _1732 = _1716 < g_ph_0;
    assign _1733 = ~ _1732;
    assign _1673 = g_ph_0 - _7144;
    assign _6764 = g_ph_0 + _7144;
    assign _6765 = _1736 ? _6764 : g_ph_0;
    assign _6766 = _1730 ? _1673 : _6765;
    assign _6768 = _1619 ? _1364 : _6766;
    assign _6770 = _6768 + _7144;
    assign _5333 = _5329 == _1319;
    assign _5325 = { gnd,
                     _1631 };
    always @(posedge _366) begin
        if (_364)
            _5328 <= _1319;
        else
            _5328 <= _5325;
    end
    assign _5320 = 17'b00000000000000001;
    assign _5319 = { gnd,
                     _1631 };
    assign _5321 = _5319 - _5320;
    always @(posedge _366) begin
        if (_364)
            _5324 <= _1319;
        else
            _5324 <= _5321;
    end
    assign _5297 = _303[1:1];
    assign _5298 = ~ _5297;
    assign _5293 = _1521[4:0];
    assign _5295 = _5293 == _2880;
    assign _5290 = _1521[5:5];
    assign _5292 = _5290 == _3836;
    assign _5296 = _5292 & _5295;
    assign _5299 = _5296 & _5298;
    assign _5300 = _5299 ? _1451 : _5289;
    assign _5301 = _4079 ? _5300 : _5289;
    assign _167 = _5301;
    always @(posedge _366) begin
        if (_364)
            _5289 <= _1473;
        else
            _5289 <= _167;
    end
    assign _5337 = { gnd,
                     _5289 };
    assign _5339 = _5338[7:0];
    assign _5340 = _5335 ? _5339 : _5310;
    assign _5341 = _5307 ? _5340 : _5310;
    assign _5343 = _3921 ? _1473 : _5341;
    assign _168 = _5343;
    always @(posedge _366) begin
        if (_364)
            _5310 <= _1473;
        else
            _5310 <= _168;
    end
    assign _5336 = { gnd,
                     _5310 };
    assign _5338 = _5336 + _5337;
    assign _5344 = _5338[8:8];
    assign _5345 = _5335 ? _5344 : g_extra;
    assign _5346 = _5307 ? _5345 : g_extra;
    assign _5348 = _3921 ? _1252 : _5346;
    assign _169 = _5348;
    always @(posedge _366) begin
        if (_364)
            g_extra <= _1252;
        else
            g_extra <= _169;
    end
    assign _5329 = g_extra ? _5328 : _5324;
    assign _5315 = { gnd,
                     g_ph_0 };
    assign _5330 = _5315 == _5329;
    assign _5313 = ~ _1736;
    assign _5312 = ~ _1730;
    assign _5314 = _5312 & _5313;
    assign _5331 = _5314 & _5330;
    assign _5334 = _1619 ? _5333 : _5331;
    assign _5311 = ~ _1588;
    assign _5335 = _5311 & _5334;
    assign _6772 = _5335 ? _1364 : _6770;
    assign _5306 = ~ _1588;
    assign _6749 = ~ _1946;
    assign _6742 = _2443 ? _3836 : _2438;
    assign _3825 = ~ _3824;
    assign _3818 = g_bitpos_0 == _1260;
    assign _1794 = _1786[4:2];
    assign _6719 = g_run_0 + _3561;
    assign _6720 = _3960 ? _6719 : _1260;
    assign _6715 = g_run_0 + _3561;
    assign _6711 = _3960 == g_last_0;
    assign _6709 = g_run_0 == _1260;
    assign _6710 = ~ _6709;
    assign _6712 = _6710 & _6711;
    assign _6716 = _6712 ? _6715 : _3561;
    assign _6707 = _1787 == _1465;
    assign _6721 = _6707 ? _6720 : _6716;
    assign _6722 = _3969 ? _6705 : _6721;
    assign _6701 = g_run_0 + _3561;
    assign _6702 = _5260 ? _6701 : _1260;
    assign _6697 = g_run_0 + _3561;
    assign _6693 = _5260 == g_last_0;
    assign _6691 = g_run_0 == _1260;
    assign _6692 = ~ _6691;
    assign _6694 = _6692 & _6693;
    assign _6698 = _6694 ? _6697 : _3561;
    assign _6689 = _1787 == _1465;
    assign _6703 = _6689 ? _6702 : _6698;
    assign _5368 = _5367 ? _5365 : g_lim;
    assign _5369 = g_len_cap ? _5368 : g_lim;
    assign _170 = _5369;
    always @(posedge _366) begin
        if (_364)
            g_lim <= _1473;
        else
            g_lim <= _170;
    end
    assign _1816 = { _1473,
                     g_lim };
    assign _5377 = _303[1:1];
    assign _5378 = ~ _5377;
    assign _5373 = _1521[4:0];
    assign _5375 = _5373 == _2988;
    assign _5370 = _1521[5:5];
    assign _5372 = _5370 == _3836;
    assign _5376 = _5372 & _5375;
    assign _5379 = _5376 & _5378;
    assign _5380 = _5379 ? _1451 : _1810;
    assign _5381 = _4079 ? _5380 : _1810;
    assign _171 = _5381;
    always @(posedge _366) begin
        if (_364)
            _1810 <= _1473;
        else
            _1810 <= _171;
    end
    assign _5389 = _303[1:1];
    assign _5390 = ~ _5389;
    assign _5385 = _1521[4:0];
    assign _5387 = _5385 == _2994;
    assign _5382 = _1521[5:5];
    assign _5384 = _5382 == _3836;
    assign _5388 = _5384 & _5387;
    assign _5391 = _5388 & _5390;
    assign _5392 = _5391 ? _1451 : _1807;
    assign _5393 = _4079 ? _5392 : _1807;
    assign _172 = _5393;
    always @(posedge _366) begin
        if (_364)
            _1807 <= _1473;
        else
            _1807 <= _172;
    end
    assign _1811 = { _1807,
                     _1810 };
    assign _4775 = g_sr[14:0];
    assign _4776 = { _4775,
                     _3960 };
    assign _5394 = _1797 ? _4776 : g_sr;
    assign _5395 = _3969 ? g_sr : _5394;
    assign _5396 = _1783 ? _5395 : g_sr;
    assign _5398 = _3921 ? _1364 : _5396;
    assign _173 = _5398;
    always @(posedge _366) begin
        if (_364)
            g_sr <= _1364;
        else
            g_sr <= _173;
    end
    assign _5360 = g_sr[3:0];
    assign _5406 = _303[1:1];
    assign _5407 = ~ _5406;
    assign _5402 = _1521[4:0];
    assign _5404 = _5402 == _3006;
    assign _5399 = _1521[5:5];
    assign _5401 = _5399 == _3836;
    assign _5405 = _5401 & _5404;
    assign _5408 = _5405 & _5407;
    assign _5409 = _5408 ? _1451 : _5358;
    assign _5410 = _4079 ? _5409 : _5358;
    assign _174 = _5410;
    always @(posedge _366) begin
        if (_364)
            _5358 <= _1473;
        else
            _5358 <= _174;
    end
    assign _5359 = _5358[3:0];
    assign _5361 = _5359 < _5360;
    assign _5362 = _5361 ? _5359 : _5360;
    assign _5364 = { _1252,
                     _5362,
                     _1260 };
    assign _5354 = { _2713,
                     _1828 };
    assign _5365 = _5354 + _5364;
    assign _5366 = { _1473,
                     _5365 };
    assign _5367 = _5366 < _1811;
    assign _5436 = _5367 ? _3836 : g_len_known;
    assign _5418 = g_cnt_0[5:0];
    assign _5423 = _5418 == _5422;
    assign _5414 = g_cnt_0[15:6];
    assign _5416 = _5414 == _1264;
    assign _5412 = ~ _4770;
    assign _5411 = _1827[7:7];
    assign _5413 = _5411 & _5412;
    assign _5417 = _5413 & _5416;
    assign _5424 = _5417 & _5423;
    assign _5426 = _5424 ? _3836 : g_len_cap;
    assign _5427 = _1819 ? _5426 : g_len_cap;
    assign _5428 = _1797 ? _5427 : g_len_cap;
    assign _5429 = _3969 ? g_len_cap : _5428;
    assign _5430 = _1783 ? _5429 : g_len_cap;
    assign _5432 = g_len_cap ? _1252 : _5430;
    assign _5434 = _3921 ? _1252 : _5432;
    assign _175 = _5434;
    always @(posedge _366) begin
        if (_364)
            g_len_cap <= _1252;
        else
            g_len_cap <= _175;
    end
    assign _5437 = g_len_cap ? _5436 : g_len_known;
    assign _5439 = _3921 ? _1252 : _5437;
    assign _176 = _5439;
    always @(posedge _366) begin
        if (_364)
            g_len_known <= _1252;
        else
            g_len_known <= _176;
    end
    assign _1817 = g_len_known ? _1816 : _1811;
    assign _6681 = g_cnt_0 + _7144;
    assign _6682 = _1819 ? _6681 : _6679;
    assign _6683 = _1797 ? _6682 : _6679;
    assign _6656 = _3969 ? _6655 : _3960;
    assign _5257 = _5249[7:7];
    assign _5256 = _5249[6:6];
    assign _5255 = _5249[5:5];
    assign _5254 = _5249[4:4];
    assign _5253 = _5249[3:3];
    assign _5252 = _5249[2:2];
    assign _5251 = _5249[1:1];
    assign _5247 = _5239[7:7];
    assign _5246 = _5239[6:6];
    assign _5245 = _5239[5:5];
    assign _5244 = _5239[4:4];
    assign _5243 = _5239[3:3];
    assign _5242 = _5239[2:2];
    assign _5241 = _5239[1:1];
    assign _5443 = _2443 ? _2838 : _5442;
    assign _177 = _5443;
    always @(posedge _366) begin
        if (_364)
            _5442 <= _1473;
        else
            _5442 <= _177;
    end
    assign _178 = _5442;
    assign _4553 = _4365 == _3054;
    assign _4554 = _4362 & _4553;
    assign _4551 = 9'b000000000;
    always @(posedge _366) begin
        if (_364)
            _4555 <= _4551;
        else
            if (_4554)
                _4555 <= _4355;
    end
    assign _4547 = _4365 == _3048;
    assign _4548 = _4362 & _4547;
    always @(posedge _366) begin
        if (_364)
            _4549 <= _4551;
        else
            if (_4548)
                _4549 <= _4355;
    end
    assign _4541 = _4365 == _3042;
    assign _4542 = _4362 & _4541;
    always @(posedge _366) begin
        if (_364)
            _4543 <= _4551;
        else
            if (_4542)
                _4543 <= _4355;
    end
    assign _4535 = _4365 == _3036;
    assign _4536 = _4362 & _4535;
    always @(posedge _366) begin
        if (_364)
            _4537 <= _4551;
        else
            if (_4536)
                _4537 <= _4355;
    end
    assign _4529 = _4365 == _3030;
    assign _4530 = _4362 & _4529;
    always @(posedge _366) begin
        if (_364)
            _4531 <= _4551;
        else
            if (_4530)
                _4531 <= _4355;
    end
    assign _4523 = _4365 == _3024;
    assign _4524 = _4362 & _4523;
    always @(posedge _366) begin
        if (_364)
            _4525 <= _4551;
        else
            if (_4524)
                _4525 <= _4355;
    end
    assign _4517 = _4365 == _3018;
    assign _4518 = _4362 & _4517;
    always @(posedge _366) begin
        if (_364)
            _4519 <= _4551;
        else
            if (_4518)
                _4519 <= _4355;
    end
    assign _4511 = _4365 == _3012;
    assign _4512 = _4362 & _4511;
    always @(posedge _366) begin
        if (_364)
            _4513 <= _4551;
        else
            if (_4512)
                _4513 <= _4355;
    end
    assign _4505 = _4365 == _3006;
    assign _4506 = _4362 & _4505;
    always @(posedge _366) begin
        if (_364)
            _4507 <= _4551;
        else
            if (_4506)
                _4507 <= _4355;
    end
    assign _4499 = _4365 == _3000;
    assign _4500 = _4362 & _4499;
    always @(posedge _366) begin
        if (_364)
            _4501 <= _4551;
        else
            if (_4500)
                _4501 <= _4355;
    end
    assign _4493 = _4365 == _2994;
    assign _4494 = _4362 & _4493;
    always @(posedge _366) begin
        if (_364)
            _4495 <= _4551;
        else
            if (_4494)
                _4495 <= _4355;
    end
    assign _4487 = _4365 == _2988;
    assign _4488 = _4362 & _4487;
    always @(posedge _366) begin
        if (_364)
            _4489 <= _4551;
        else
            if (_4488)
                _4489 <= _4355;
    end
    assign _4481 = _4365 == _2982;
    assign _4482 = _4362 & _4481;
    always @(posedge _366) begin
        if (_364)
            _4483 <= _4551;
        else
            if (_4482)
                _4483 <= _4355;
    end
    assign _4475 = _4365 == _2976;
    assign _4476 = _4362 & _4475;
    always @(posedge _366) begin
        if (_364)
            _4477 <= _4551;
        else
            if (_4476)
                _4477 <= _4355;
    end
    assign _4469 = _4365 == _2970;
    assign _4470 = _4362 & _4469;
    always @(posedge _366) begin
        if (_364)
            _4471 <= _4551;
        else
            if (_4470)
                _4471 <= _4355;
    end
    assign _4463 = _4365 == _2964;
    assign _4464 = _4362 & _4463;
    always @(posedge _366) begin
        if (_364)
            _4465 <= _4551;
        else
            if (_4464)
                _4465 <= _4355;
    end
    assign _4457 = _4365 == _2958;
    assign _4458 = _4362 & _4457;
    always @(posedge _366) begin
        if (_364)
            _4459 <= _4551;
        else
            if (_4458)
                _4459 <= _4355;
    end
    assign _4451 = _4365 == _2952;
    assign _4452 = _4362 & _4451;
    always @(posedge _366) begin
        if (_364)
            _4453 <= _4551;
        else
            if (_4452)
                _4453 <= _4355;
    end
    assign _4445 = _4365 == _2946;
    assign _4446 = _4362 & _4445;
    always @(posedge _366) begin
        if (_364)
            _4447 <= _4551;
        else
            if (_4446)
                _4447 <= _4355;
    end
    assign _4439 = _4365 == _2940;
    assign _4440 = _4362 & _4439;
    always @(posedge _366) begin
        if (_364)
            _4441 <= _4551;
        else
            if (_4440)
                _4441 <= _4355;
    end
    assign _4433 = _4365 == _2934;
    assign _4434 = _4362 & _4433;
    always @(posedge _366) begin
        if (_364)
            _4435 <= _4551;
        else
            if (_4434)
                _4435 <= _4355;
    end
    assign _4427 = _4365 == _2928;
    assign _4428 = _4362 & _4427;
    always @(posedge _366) begin
        if (_364)
            _4429 <= _4551;
        else
            if (_4428)
                _4429 <= _4355;
    end
    assign _4421 = _4365 == _2922;
    assign _4422 = _4362 & _4421;
    always @(posedge _366) begin
        if (_364)
            _4423 <= _4551;
        else
            if (_4422)
                _4423 <= _4355;
    end
    assign _4415 = _4365 == _2916;
    assign _4416 = _4362 & _4415;
    always @(posedge _366) begin
        if (_364)
            _4417 <= _4551;
        else
            if (_4416)
                _4417 <= _4355;
    end
    assign _4409 = _4365 == _2910;
    assign _4410 = _4362 & _4409;
    always @(posedge _366) begin
        if (_364)
            _4411 <= _4551;
        else
            if (_4410)
                _4411 <= _4355;
    end
    assign _4403 = _4365 == _2904;
    assign _4404 = _4362 & _4403;
    always @(posedge _366) begin
        if (_364)
            _4405 <= _4551;
        else
            if (_4404)
                _4405 <= _4355;
    end
    assign _4397 = _4365 == _2898;
    assign _4398 = _4362 & _4397;
    always @(posedge _366) begin
        if (_364)
            _4399 <= _4551;
        else
            if (_4398)
                _4399 <= _4355;
    end
    assign _4391 = _4365 == _2892;
    assign _4392 = _4362 & _4391;
    always @(posedge _366) begin
        if (_364)
            _4393 <= _4551;
        else
            if (_4392)
                _4393 <= _4355;
    end
    assign _4385 = _4365 == _2886;
    assign _4386 = _4362 & _4385;
    always @(posedge _366) begin
        if (_364)
            _4387 <= _4551;
        else
            if (_4386)
                _4387 <= _4355;
    end
    assign _4379 = _4365 == _2880;
    assign _4380 = _4362 & _4379;
    always @(posedge _366) begin
        if (_364)
            _4381 <= _4551;
        else
            if (_4380)
                _4381 <= _4355;
    end
    assign _4373 = _4365 == _2874;
    assign _4374 = _4362 & _4373;
    always @(posedge _366) begin
        if (_364)
            _4375 <= _4551;
        else
            if (_4374)
                _4375 <= _4355;
    end
    assign _5445 = _4365 + _2874;
    assign _5446 = _4362 ? _5445 : _4365;
    assign _179 = _5446;
    always @(posedge _366) begin
        if (_364)
            _4365 <= _2868;
        else
            _4365 <= _179;
    end
    assign _4367 = _4365 == _2868;
    assign _4368 = _4362 & _4367;
    assign _5454 = _5453 ? g_byte_0 : _5451;
    assign _5452 = _5448 ? g_byte_0 : _5451;
    assign _5455 = _3658 ? _5454 : _5452;
    assign _180 = _5455;
    always @(posedge _366) begin
        if (_364)
            _5451 <= _1473;
        else
            _5451 <= _180;
    end
    assign _5578 = _3651 ? _5451 : g_byte_0;
    assign _5463 = _5462 ? f_eng_d : _5460;
    assign _5461 = _5457 ? f_eng_d : _5460;
    assign _5464 = _3720 ? _5463 : _5461;
    assign _5465 = _187 ? _5460 : _5464;
    assign _181 = _5465;
    always @(posedge _366) begin
        if (_364)
            _5460 <= _1473;
        else
            _5460 <= _181;
    end
    assign _4335 = f_rx_sr[0:0];
    assign _4337 = { _4335,
                     _1460 };
    assign _4333 = f_rx_sr[7:7];
    assign _4334 = { _1460,
                     _4333 };
    assign _4338 = f_rx_msb ? _4337 : _4334;
    assign _4328 = f_rx_sr[1:0];
    assign _4330 = { _4328,
                     _2785 };
    assign _4326 = f_rx_sr[7:6];
    assign _4327 = { _2785,
                     _4326 };
    assign _4331 = f_rx_msb ? _4330 : _4327;
    assign _4321 = f_rx_sr[2:0];
    assign _4323 = { _4321,
                     _2868 };
    assign _4319 = f_rx_sr[7:5];
    assign _4320 = { _2868,
                     _4319 };
    assign _4324 = f_rx_msb ? _4323 : _4320;
    assign _4314 = f_rx_sr[3:0];
    assign _4316 = { _4314,
                     _2391 };
    assign _4312 = f_rx_sr[7:4];
    assign _4313 = { _2391,
                     _4312 };
    assign _4317 = f_rx_msb ? _4316 : _4313;
    assign _4307 = f_rx_sr[4:0];
    assign _4309 = { _4307,
                     _1260 };
    assign _4305 = f_rx_sr[7:3];
    assign _4306 = { _1260,
                     _4305 };
    assign _4310 = f_rx_msb ? _4309 : _4306;
    assign _4300 = f_rx_sr[5:0];
    assign _4302 = { _4300,
                     _2713 };
    assign _4298 = f_rx_sr[7:2];
    assign _4299 = { _2713,
                     _4298 };
    assign _4303 = f_rx_msb ? _4302 : _4299;
    assign _4293 = f_rx_sr[6:0];
    assign _4295 = { _4293,
                     _1252 };
    assign _4291 = f_rx_sr[7:1];
    assign _4292 = { _1252,
                     _4291 };
    assign _4296 = f_rx_msb ? _4295 : _4292;
    assign _5469 = f_a_rx_op == _1465;
    assign _5471 = _5469 ? _3836 : f_rx_msb;
    assign _5467 = f_a_rx_op == _1464;
    assign _5473 = _5467 ? _1252 : _5471;
    assign _5474 = f_act_en ? _5473 : f_rx_msb;
    assign _182 = _5474;
    always @(posedge _366) begin
        if (_364)
            f_rx_msb <= _1252;
        else
            f_rx_msb <= _182;
    end
    assign _4289 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4284 = _2351 - f_rx_n;
    assign _4285 = _4284[2:0];
    always @* begin
        case (_4285)
        0:
            _4339 <= _4289;
        1:
            _4339 <= _4296;
        2:
            _4339 <= _4303;
        3:
            _4339 <= _4310;
        4:
            _4339 <= _4317;
        5:
            _4339 <= _4324;
        6:
            _4339 <= _4331;
        default:
            _4339 <= _4338;
        endcase
    end
    assign _5521 = _5503[3:0];
    assign _5520 = f_rx_sr[3:0];
    assign _5522 = { _5520,
                     _5521 };
    assign _5518 = _5503[1:0];
    assign _5517 = f_rx_sr[5:0];
    assign _5519 = { _5517,
                     _5518 };
    assign _5515 = _5503[0:0];
    assign _5514 = f_rx_sr[6:0];
    assign _5516 = { _5514,
                     _5515 };
    always @* begin
        case (_5482)
        0:
            _5523 <= _5516;
        1:
            _5523 <= _5519;
        2:
            _5523 <= _5522;
        default:
            _5523 <= _5503;
        endcase
    end
    assign _5511 = f_rx_sr[7:4];
    assign _5510 = _5503[3:0];
    assign _5512 = { _5510,
                     _5511 };
    assign _5508 = f_rx_sr[7:2];
    assign _5507 = _5503[1:0];
    assign _5509 = { _5507,
                     _5508 };
    assign _5505 = f_rx_sr[7:1];
    always @* begin
        case (_5482)
        0:
            _5502 <= _2572;
        1:
            _5502 <= _2573;
        2:
            _5502 <= _2574;
        default:
            _5502 <= _1471;
        endcase
    end
    assign _5495 = _5493[7:4];
    assign _5496 = { _2391,
                     _5495 };
    assign _5491 = _5489[7:2];
    assign _5492 = { _2713,
                     _5491 };
    assign _5487 = _396[7:1];
    assign _5488 = { _1252,
                     _5487 };
    assign _5485 = f_w_rx_pin[0:0];
    assign _5489 = _5485 ? _5488 : _396;
    assign _5484 = f_w_rx_pin[1:1];
    assign _5493 = _5484 ? _5492 : _5489;
    assign _5483 = f_w_rx_pin[2:2];
    assign _5497 = _5483 ? _5496 : _5493;
    assign _5503 = _5497 & _5502;
    assign _5504 = _5503[0:0];
    assign _5506 = { _5504,
                     _5505 };
    always @* begin
        case (_5482)
        0:
            _5513 <= _5506;
        1:
            _5513 <= _5509;
        2:
            _5513 <= _5512;
        default:
            _5513 <= _5503;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5524 <= f_rx_sr;
        1:
            _5524 <= _5513;
        2:
            _5524 <= _5523;
        default:
            _5524 <= f_rx_sr;
        endcase
    end
    assign _5525 = f_act_en ? _5524 : f_rx_sr;
    assign _183 = _5525;
    always @(posedge _366) begin
        if (_364)
            f_rx_sr <= _1473;
        else
            f_rx_sr <= _183;
    end
    assign _4340 = f_partial ? _4339 : f_rx_sr;
    always @(posedge _366) begin
        if (_364)
            f_eng_d <= _1473;
        else
            f_eng_d <= _4340;
    end
    assign _5462 = f_eng_wait & f_eng_push;
    assign _5568 = _5462 ? f_eng_wait : _1252;
    assign _5456 = ~ f_eng_wait;
    assign _5457 = _5456 & f_eng_push;
    assign _5566 = _5457 ? _3836 : f_eng_wait;
    assign _5555 = _5553[3:0];
    assign _5481 = _5477[4:3];
    assign _5538 = _1451[4:0];
    assign _5534 = _1521[3:0];
    assign _5536 = _5534 == _2331;
    assign _5531 = _1521[4:4];
    assign _5532 = ~ _5531;
    assign _5529 = _1521[5:5];
    assign _5527 = _1435 == _1260;
    assign _5528 = _1434 & _5527;
    assign _5530 = _5528 & _5529;
    assign _5533 = _5530 & _5532;
    assign _5537 = _5533 & _5536;
    assign _5539 = _5537 ? _5538 : _5477;
    assign _184 = _5539;
    always @(posedge _366) begin
        if (_364)
            _5477 <= _2868;
        else
            _5477 <= _184;
    end
    assign _5478 = _5477[2:0];
    assign _5479 = f_w_rx_pin == _5478;
    assign _5482 = _5479 ? _5481 : _2713;
    always @* begin
        case (_5482)
        0:
            _5552 <= _2874;
        1:
            _5552 <= _2880;
        2:
            _5552 <= _2892;
        default:
            _5552 <= _2916;
        endcase
    end
    assign _5547 = { gnd,
                     f_rx_n };
    assign _5553 = _5547 + _5552;
    assign _5554 = _2916 < _5553;
    assign _5557 = _5554 ? _2351 : _5555;
    assign _5543 = f_a_rx_op == _1523;
    assign _5545 = _5543 ? _2391 : f_rx_n;
    assign _5541 = f_a_rx_op == _1465;
    assign _5558 = _5541 ? _5557 : _5545;
    assign _5540 = f_a_rx_op == _1464;
    assign _5559 = _5540 ? _5557 : _5558;
    assign _5560 = f_act_en ? _5559 : f_rx_n;
    assign _185 = _5560;
    always @(posedge _366) begin
        if (_364)
            f_rx_n <= _2391;
        else
            f_rx_n <= _185;
    end
    assign _3707 = f_rx_n == _2391;
    assign _3708 = ~ _3707;
    assign _2568 = _887[102:100];
    assign _2567 = _881[102:100];
    assign _2566 = _875[102:100];
    assign _2565 = _389[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2565;
        1:
            f_w_rx_pin <= _2566;
        2:
            f_w_rx_pin <= _2567;
        default:
            f_w_rx_pin <= _2568;
        endcase
    end
    assign _3700 = f_w_rx_pin[0:0];
    assign _3699 = ~ f_entry_now;
    assign f_partial = _3699 & _3700;
    assign _3702 = ~ f_partial;
    assign _3709 = _3702 | _3708;
    assign _2560 = _887[97:96];
    assign _2559 = _881[97:96];
    assign _2558 = _875[97:96];
    assign _2557 = _389[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2557;
        1:
            f_w_rx_op <= _2558;
        2:
            f_w_rx_op <= _2559;
        default:
            f_w_rx_op <= _2560;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2713 : f_w_rx_op;
    assign _3697 = f_a_rx_op == _1523;
    assign _3698 = f_act_en & _3697;
    assign _3710 = _3698 & _3709;
    always @(posedge _366) begin
        if (_364)
            f_eng_push <= _1252;
        else
            f_eng_push <= _3710;
    end
    assign _3719 = f_eng_wait | f_eng_push;
    assign _3716 = _3651 | _3654;
    assign _3717 = ~ _3716;
    assign _3715 = ~ _3615;
    assign _3718 = _3715 & _3717;
    assign _3720 = _3718 & _3719;
    assign _5569 = _3720 ? _5568 : _5566;
    assign _5077 = _1384[6:6];
    always @(posedge _366) begin
        if (_364)
            _5563 <= _1252;
        else
            _5563 <= f_viol_now;
    end
    assign _186 = _5563;
    assign _5564 = _186 & _5077;
    assign _187 = _5564;
    assign _5571 = _187 ? _1252 : _5569;
    assign _188 = _5571;
    always @(posedge _366) begin
        if (_364)
            f_eng_wait <= _1252;
        else
            f_eng_wait <= _188;
    end
    assign _5577 = f_eng_wait ? _5460 : f_eng_d;
    assign _5453 = _3651 & _3654;
    assign _5575 = _5453 ? _3651 : _1252;
    assign _3652 = _1848 & _1586;
    assign _3653 = ~ _3652;
    assign _3654 = _1890 & _3653;
    assign _5447 = ~ _3651;
    assign _5448 = _5447 & _3654;
    assign _5573 = _5448 ? _3836 : _3651;
    assign _5576 = _3658 ? _5575 : _5573;
    assign _189 = _5576;
    always @(posedge _366) begin
        if (_364)
            _3651 <= _1252;
        else
            _3651 <= _189;
    end
    assign _3657 = _3651 | _3654;
    assign _3656 = ~ _3615;
    assign _3658 = _3656 & _3657;
    assign _5579 = _3658 ? _5578 : _5577;
    assign _5580 = _3615 ? g_byte : _5579;
    assign _190 = _5580;
    assign _191 = _190;
    assign _4354 = { gnd,
                     _191 };
    assign _5581 = _5169 ? _1451 : _4352;
    assign _192 = _5581;
    always @(posedge _366) begin
        if (_364)
            _4352 <= _1473;
        else
            _4352 <= _192;
    end
    assign _5582 = _1521[15:15];
    assign _5168 = _1435 == _3579;
    assign _5169 = _1434 & _5168;
    assign _5583 = _5169 ? _5582 : _4349;
    assign _193 = _5583;
    always @(posedge _366) begin
        if (_364)
            _4349 <= _1252;
        else
            _4349 <= _193;
    end
    assign _4353 = { _4349,
                     _4352 };
    assign _4355 = _308 ? _4354 : _4353;
    always @(posedge _366) begin
        if (_364)
            _4369 <= _4551;
        else
            if (_4368)
                _4369 <= _4355;
    end
    assign _6399 = _4346 + _2874;
    assign _6396 = ~ f_tx_empty;
    assign _3827 = ~ _1586;
    assign _3828 = _1848 & _3827;
    assign _3829 = ~ _3828;
    assign _3830 = _3826 & _3829;
    assign _3811 = ~ _1960;
    assign _3812 = _2219 & _3811;
    assign _3813 = ~ _3812;
    assign _3809 = ~ _3808;
    assign _3802 = g_bitpos == _1260;
    assign _2165 = _2157[4:2];
    assign _6003 = g_run + _3561;
    assign _6004 = _3903 ? _6003 : _1260;
    assign _5999 = g_run + _3561;
    assign _5995 = _3903 == g_last;
    assign _5993 = g_run == _1260;
    assign _5994 = ~ _5993;
    assign _5996 = _5994 & _5995;
    assign _6000 = _5996 ? _5999 : _3561;
    assign _5991 = _2158 == _1465;
    assign _6005 = _5991 ? _6004 : _6000;
    assign _6006 = _3912 ? _5989 : _6005;
    assign _5985 = g_run + _3561;
    assign _5986 = _5203 ? _5985 : _1260;
    assign _5981 = g_run + _3561;
    assign _5977 = _5203 == g_last;
    assign _5975 = g_run == _1260;
    assign _5976 = ~ _5975;
    assign _5978 = _5976 & _5977;
    assign _5982 = _5978 ? _5981 : _3561;
    assign _5973 = _2158 == _1465;
    assign _5987 = _5973 ? _5986 : _5982;
    assign _5603 = _5602 ? _5600 : g_lim_0;
    assign _5604 = g_len_cap_0 ? _5603 : g_lim_0;
    assign _194 = _5604;
    always @(posedge _366) begin
        if (_364)
            g_lim_0 <= _1473;
        else
            g_lim_0 <= _194;
    end
    assign _2187 = { _1473,
                     g_lim_0 };
    assign _5612 = _303[0:0];
    assign _5613 = ~ _5612;
    assign _5608 = _1521[4:0];
    assign _5610 = _5608 == _2988;
    assign _5605 = _1521[5:5];
    assign _5607 = _5605 == _1252;
    assign _5611 = _5607 & _5610;
    assign _5614 = _5611 & _5613;
    assign _5615 = _5614 ? _1451 : _2181;
    assign _5616 = _4079 ? _5615 : _2181;
    assign _195 = _5616;
    always @(posedge _366) begin
        if (_364)
            _2181 <= _1473;
        else
            _2181 <= _195;
    end
    assign _5624 = _303[0:0];
    assign _5625 = ~ _5624;
    assign _5620 = _1521[4:0];
    assign _5622 = _5620 == _2994;
    assign _5617 = _1521[5:5];
    assign _5619 = _5617 == _1252;
    assign _5623 = _5619 & _5622;
    assign _5626 = _5623 & _5625;
    assign _5627 = _5626 ? _1451 : _2178;
    assign _5628 = _4079 ? _5627 : _2178;
    assign _196 = _5628;
    always @(posedge _366) begin
        if (_364)
            _2178 <= _1473;
        else
            _2178 <= _196;
    end
    assign _2182 = { _2178,
                     _2181 };
    assign _4921 = g_sr_0[14:0];
    assign _4922 = { _4921,
                     _3903 };
    assign _5629 = _2168 ? _4922 : g_sr_0;
    assign _5630 = _3912 ? g_sr_0 : _5629;
    assign _5631 = _2154 ? _5630 : g_sr_0;
    assign _5633 = _3864 ? _1364 : _5631;
    assign _197 = _5633;
    always @(posedge _366) begin
        if (_364)
            g_sr_0 <= _1364;
        else
            g_sr_0 <= _197;
    end
    assign _5595 = g_sr_0[3:0];
    assign _5641 = _303[0:0];
    assign _5642 = ~ _5641;
    assign _5637 = _1521[4:0];
    assign _5639 = _5637 == _3006;
    assign _5634 = _1521[5:5];
    assign _5636 = _5634 == _1252;
    assign _5640 = _5636 & _5639;
    assign _5643 = _5640 & _5642;
    assign _5644 = _5643 ? _1451 : _5593;
    assign _5645 = _4079 ? _5644 : _5593;
    assign _198 = _5645;
    always @(posedge _366) begin
        if (_364)
            _5593 <= _1473;
        else
            _5593 <= _198;
    end
    assign _5594 = _5593[3:0];
    assign _5596 = _5594 < _5595;
    assign _5597 = _5596 ? _5594 : _5595;
    assign _5599 = { _1252,
                     _5597,
                     _1260 };
    assign _2199 = _2198[5:0];
    assign _5589 = { _2713,
                     _2199 };
    assign _5600 = _5589 + _5599;
    assign _5601 = { _1473,
                     _5600 };
    assign _5602 = _5601 < _2182;
    assign _5671 = _5602 ? _3836 : g_len_known_0;
    assign _5653 = g_cnt[5:0];
    assign _5658 = _5653 == _5657;
    assign _5649 = g_cnt[15:6];
    assign _5651 = _5649 == _1264;
    assign _5647 = ~ _4916;
    assign _5646 = _2198[7:7];
    assign _5648 = _5646 & _5647;
    assign _5652 = _5648 & _5651;
    assign _5659 = _5652 & _5658;
    assign _5661 = _5659 ? _3836 : g_len_cap_0;
    assign _5662 = _2190 ? _5661 : g_len_cap_0;
    assign _5663 = _2168 ? _5662 : g_len_cap_0;
    assign _5664 = _3912 ? g_len_cap_0 : _5663;
    assign _5665 = _2154 ? _5664 : g_len_cap_0;
    assign _5667 = g_len_cap_0 ? _1252 : _5665;
    assign _5669 = _3864 ? _1252 : _5667;
    assign _199 = _5669;
    always @(posedge _366) begin
        if (_364)
            g_len_cap_0 <= _1252;
        else
            g_len_cap_0 <= _199;
    end
    assign _5672 = g_len_cap_0 ? _5671 : g_len_known_0;
    assign _5674 = _3864 ? _1252 : _5672;
    assign _200 = _5674;
    always @(posedge _366) begin
        if (_364)
            g_len_known_0 <= _1252;
        else
            g_len_known_0 <= _200;
    end
    assign _2188 = g_len_known_0 ? _2187 : _2182;
    assign _5965 = g_cnt + _7144;
    assign _5966 = _2190 ? _5965 : _5963;
    assign _5967 = _2168 ? _5966 : _5963;
    assign _5940 = _3912 ? _5939 : _3903;
    assign _5200 = _5192[7:7];
    assign _5199 = _5192[6:6];
    assign _5198 = _5192[5:5];
    assign _5197 = _5192[4:4];
    assign _5196 = _5192[3:3];
    assign _5195 = _5192[2:2];
    assign _5194 = _5192[1:1];
    assign _5190 = _5182[7:7];
    assign _5189 = _5182[6:6];
    assign _5188 = _5182[5:5];
    assign _5187 = _5182[4:4];
    assign _5186 = _5182[3:3];
    assign _5185 = _5182[2:2];
    assign _5184 = _5182[1:1];
    assign _2837 = _339[127:120];
    assign _2836 = _339[119:112];
    assign _2835 = _339[111:104];
    assign _2834 = _339[103:96];
    assign _2833 = _339[95:88];
    assign _2832 = _339[87:80];
    assign _2831 = _339[79:72];
    assign _2830 = _339[71:64];
    assign _2829 = _339[63:56];
    assign _2828 = _339[55:48];
    assign _2827 = _339[47:40];
    assign _2826 = _339[39:32];
    assign _2825 = _339[31:24];
    assign _2824 = _339[23:16];
    assign _2823 = _339[15:8];
    assign _2822 = _339[7:0];
    always @* begin
        case (_1915)
        0:
            _2313 <= f_pkt_wa0;
        1:
            _2313 <= f_pkt_wa1;
        2:
            _2313 <= _2312;
        default:
            _2313 <= _2312;
        endcase
    end
    assign _2476 = f_pkt_addr0[11:0];
    assign _5675 = f_pkt_addr0[11:0];
    assign _5676 = f_pkt_acc0 ? _5675 : f_pkt_wa0;
    assign _201 = _5676;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wa0 <= _1480;
        else
            f_pkt_wa0 <= _201;
    end
    assign _2477 = f_pkt_tx_req0 ? _2476 : f_pkt_wa0;
    assign _2473 = f_pkt_addr1[11:0];
    assign _5677 = f_pkt_addr1[11:0];
    assign _5678 = f_pkt_acc1 ? _5677 : f_pkt_wa1;
    assign _202 = _5678;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wa1 <= _1480;
        else
            f_pkt_wa1 <= _202;
    end
    assign _2474 = f_pkt_tx_req1 ? _2473 : f_pkt_wa1;
    assign _5679 = _1573 ? _1559 : _2312;
    assign _203 = _5679;
    always @(posedge _366) begin
        if (_364)
            _2312 <= _1480;
        else
            _2312 <= _203;
    end
    assign _2475 = f_pkt_g1 ? _2474 : _2312;
    assign _2478 = f_pkt_g0 ? _2477 : _2475;
    assign _2479 = f_rmw_go ? _2313 : _2478;
    assign _5680 = _2479[3:0];
    assign _204 = _5680;
    always @(posedge _366) begin
        if (_364)
            _2821 <= _2391;
        else
            _2821 <= _204;
    end
    always @* begin
        case (_2821)
        0:
            _2838 <= _2822;
        1:
            _2838 <= _2823;
        2:
            _2838 <= _2824;
        3:
            _2838 <= _2825;
        4:
            _2838 <= _2826;
        5:
            _2838 <= _2827;
        6:
            _2838 <= _2828;
        7:
            _2838 <= _2829;
        8:
            _2838 <= _2830;
        9:
            _2838 <= _2831;
        10:
            _2838 <= _2832;
        11:
            _2838 <= _2833;
        12:
            _2838 <= _2834;
        13:
            _2838 <= _2835;
        14:
            _2838 <= _2836;
        default:
            _2838 <= _2837;
        endcase
    end
    assign _5684 = _2417 ? _2838 : _5683;
    assign _205 = _5684;
    always @(posedge _366) begin
        if (_364)
            _5683 <= _1473;
        else
            _5683 <= _205;
    end
    assign _206 = _5683;
    assign _5177 = ~ _1960;
    assign _5178 = _2219 & _5177;
    assign _5179 = _5178 ? _206 : _4557;
    assign _207 = _2412;
    assign _3807 = ~ _207;
    assign _3805 = ~ _1960;
    assign _3806 = _2219 & _3805;
    assign _3808 = _3806 ? _3807 : f_tx_empty;
    assign _5181 = _3808 ? _1471 : _5179;
    assign _5691 = g_byte[7:1];
    assign _5692 = { _3903,
                     _5691 };
    assign _5689 = g_byte[6:0];
    assign _5690 = { _5689,
                     _3903 };
    assign _5693 = _5176 ? _5692 : _5690;
    assign _5694 = _2203 ? _5693 : _5688;
    assign _5695 = _2190 ? _5694 : _5688;
    assign _5696 = _2168 ? _5695 : _5688;
    assign _5697 = _3912 ? _5688 : _5696;
    assign _5685 = g_data_left ? _5182 : g_byte;
    assign _5686 = _2167 ? g_byte : _5685;
    assign _5687 = _2243 ? _5686 : g_byte;
    assign _5688 = _2235 ? _5687 : g_byte;
    assign _5698 = _2154 ? _5697 : _5688;
    assign _208 = _5698;
    always @(posedge _366) begin
        if (_364)
            g_byte <= _1473;
        else
            g_byte <= _208;
    end
    assign _5182 = _3803 ? _5181 : g_byte;
    assign _5183 = _5182[0:0];
    assign _5191 = { _5183,
                     _5184,
                     _5185,
                     _5186,
                     _5187,
                     _5188,
                     _5189,
                     _5190 };
    assign _5176 = _1959[5:5];
    assign _5192 = _5176 ? _5182 : _5191;
    assign _5193 = _5192[0:0];
    assign _5706 = g_bitpos + _3561;
    assign _5707 = _2203 ? _5706 : _5704;
    assign _5708 = _2190 ? _5707 : _5704;
    assign _5709 = _2168 ? _5708 : _5704;
    assign _5710 = _3912 ? _5704 : _5709;
    assign _5700 = g_bitpos + _3561;
    assign _5701 = g_data_left ? _5700 : g_bitpos;
    assign _5702 = _2167 ? g_bitpos : _5701;
    assign _5703 = _2243 ? _5702 : g_bitpos;
    assign _5704 = _2235 ? _5703 : g_bitpos;
    assign _5711 = _2154 ? _5710 : _5704;
    assign _5713 = _3864 ? _1260 : _5711;
    assign _209 = _5713;
    always @(posedge _366) begin
        if (_364)
            g_bitpos <= _1260;
        else
            g_bitpos <= _209;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5201 <= _5193;
        1:
            _5201 <= _5194;
        2:
            _5201 <= _5195;
        3:
            _5201 <= _5196;
        4:
            _5201 <= _5197;
        5:
            _5201 <= _5198;
        6:
            _5201 <= _5199;
        default:
            _5201 <= _5200;
        endcase
    end
    assign _5010 = _1959[7:7];
    assign _5724 = _303[0:0];
    assign _5725 = ~ _5724;
    assign _5720 = _1521[4:0];
    assign _5722 = _5720 == _2940;
    assign _5717 = _1521[5:5];
    assign _5719 = _5717 == _1252;
    assign _5723 = _5719 & _5722;
    assign _5726 = _5723 & _5725;
    assign _5727 = _5726 ? _1451 : _5716;
    assign _5728 = _4079 ? _5727 : _5716;
    assign _210 = _5728;
    always @(posedge _366) begin
        if (_364)
            _5716 <= _1473;
        else
            _5716 <= _210;
    end
    assign _5739 = _303[0:0];
    assign _5740 = ~ _5739;
    assign _5735 = _1521[4:0];
    assign _5737 = _5735 == _2946;
    assign _5732 = _1521[5:5];
    assign _5734 = _5732 == _1252;
    assign _5738 = _5734 & _5737;
    assign _5741 = _5738 & _5740;
    assign _5742 = _5741 ? _1451 : _5731;
    assign _5743 = _4079 ? _5742 : _5731;
    assign _211 = _5743;
    always @(posedge _366) begin
        if (_364)
            _5731 <= _1473;
        else
            _5731 <= _211;
    end
    assign _5754 = _303[0:0];
    assign _5755 = ~ _5754;
    assign _5750 = _1521[4:0];
    assign _5752 = _5750 == _2952;
    assign _5747 = _1521[5:5];
    assign _5749 = _5747 == _1252;
    assign _5753 = _5749 & _5752;
    assign _5756 = _5753 & _5755;
    assign _5757 = _5756 ? _1451 : _5746;
    assign _5758 = _4079 ? _5757 : _5746;
    assign _212 = _5758;
    always @(posedge _366) begin
        if (_364)
            _5746 <= _1473;
        else
            _5746 <= _212;
    end
    assign _5769 = _303[0:0];
    assign _5770 = ~ _5769;
    assign _5765 = _1521[4:0];
    assign _5767 = _5765 == _2958;
    assign _5762 = _1521[5:5];
    assign _5764 = _5762 == _1252;
    assign _5768 = _5764 & _5767;
    assign _5771 = _5768 & _5770;
    assign _5772 = _5771 ? _1451 : _5761;
    assign _5773 = _4079 ? _5772 : _5761;
    assign _213 = _5773;
    always @(posedge _366) begin
        if (_364)
            _5761 <= _1473;
        else
            _5761 <= _213;
    end
    assign _5934 = { _5761,
                     _5746,
                     _5731,
                     _5716 };
    assign _5927 = g_crc[30:0];
    assign _5929 = { _5927,
                     _1252 };
    assign _5920 = g_crc[31:31];
    assign _5921 = _3903 ^ _5920;
    assign _5923 = _5921 ? _5900 : _1440;
    assign _5917 = g_crc[30:0];
    assign _5919 = { _5917,
                     _1252 };
    assign _5924 = _5919 ^ _5923;
    assign _5781 = _303[0:0];
    assign _5782 = ~ _5781;
    assign _5777 = _1521[4:0];
    assign _5779 = _5777 == _3000;
    assign _5774 = _1521[5:5];
    assign _5776 = _5774 == _1252;
    assign _5780 = _5776 & _5779;
    assign _5783 = _5780 & _5782;
    assign _5784 = _5783 ? _1451 : _5656;
    assign _5785 = _4079 ? _5784 : _5656;
    assign _214 = _5785;
    always @(posedge _366) begin
        if (_364)
            _5656 <= _1473;
        else
            _5656 <= _214;
    end
    assign _5657 = _5656[5:0];
    assign _5913 = g_cnt[5:0];
    assign _5914 = _5913 < _5657;
    assign _5915 = ~ _5914;
    assign _5908 = g_cnt[15:6];
    assign _5910 = _5908 == _1264;
    assign _5911 = ~ _5910;
    assign _5793 = _303[0:0];
    assign _5794 = ~ _5793;
    assign _5789 = _1521[4:0];
    assign _5791 = _5789 == _2910;
    assign _5786 = _1521[5:5];
    assign _5788 = _5786 == _1252;
    assign _5792 = _5788 & _5791;
    assign _5795 = _5792 & _5794;
    assign _5796 = _5795 ? _1451 : _2198;
    assign _5797 = _4079 ? _5796 : _2198;
    assign _215 = _5797;
    always @(posedge _366) begin
        if (_364)
            _2198 <= _1473;
        else
            _2198 <= _215;
    end
    assign _4916 = _2198[6:6];
    assign _5907 = ~ _4916;
    assign _5912 = _5907 | _5911;
    assign _5916 = _5912 | _5915;
    assign _5925 = _5916 ? _5924 : _5906;
    assign _5926 = _2190 ? _5925 : _5906;
    assign _5808 = _303[0:0];
    assign _5809 = ~ _5808;
    assign _5804 = _1521[4:0];
    assign _5806 = _5804 == _2904;
    assign _5801 = _1521[5:5];
    assign _5803 = _5801 == _1252;
    assign _5807 = _5803 & _5806;
    assign _5810 = _5807 & _5809;
    assign _5811 = _5810 ? _1451 : _5800;
    assign _5812 = _4079 ? _5811 : _5800;
    assign _216 = _5812;
    always @(posedge _366) begin
        if (_364)
            _5800 <= _1473;
        else
            _5800 <= _216;
    end
    assign _5827 = _5800[5:0];
    assign _5822 = g_left - _4889;
    assign _5823 = _5005 ? _5822 : _5820;
    assign _5824 = _2168 ? _5823 : _5820;
    assign _5825 = _3912 ? _5820 : _5824;
    assign _5816 = g_left - _4889;
    assign _5817 = g_data_left ? g_left : _5816;
    assign _5818 = _2167 ? g_left : _5817;
    assign _5819 = _2243 ? _5818 : g_left;
    assign _5820 = _2235 ? _5819 : g_left;
    assign _5826 = _2154 ? _5825 : _5820;
    assign _5828 = _5814 ? _5827 : _5826;
    assign _5830 = _3864 ? _2785 : _5828;
    assign _217 = _5830;
    always @(posedge _366) begin
        if (_364)
            g_left <= _2785;
        else
            g_left <= _217;
    end
    assign _2241 = g_left == _2785;
    assign _2242 = ~ _2241;
    assign _5003 = ~ g_data_left;
    assign _5002 = _2154 & _2168;
    assign _5004 = _5002 & _5003;
    assign _5005 = _5004 & _2242;
    assign _5930 = _5005 ? _5929 : _5926;
    assign _2168 = ~ _2167;
    assign _5931 = _2168 ? _5930 : _5906;
    assign _5932 = _3912 ? _5906 : _5931;
    assign _5841 = _303[0:0];
    assign _5842 = ~ _5841;
    assign _5837 = _1521[4:0];
    assign _5839 = _5837 == _2916;
    assign _5834 = _1521[5:5];
    assign _5836 = _5834 == _1252;
    assign _5840 = _5836 & _5839;
    assign _5843 = _5840 & _5842;
    assign _5844 = _5843 ? _1451 : _5833;
    assign _5845 = _4079 ? _5844 : _5833;
    assign _218 = _5845;
    always @(posedge _366) begin
        if (_364)
            _5833 <= _1473;
        else
            _5833 <= _218;
    end
    assign _5856 = _303[0:0];
    assign _5857 = ~ _5856;
    assign _5852 = _1521[4:0];
    assign _5854 = _5852 == _2922;
    assign _5849 = _1521[5:5];
    assign _5851 = _5849 == _1252;
    assign _5855 = _5851 & _5854;
    assign _5858 = _5855 & _5857;
    assign _5859 = _5858 ? _1451 : _5848;
    assign _5860 = _4079 ? _5859 : _5848;
    assign _219 = _5860;
    always @(posedge _366) begin
        if (_364)
            _5848 <= _1473;
        else
            _5848 <= _219;
    end
    assign _5871 = _303[0:0];
    assign _5872 = ~ _5871;
    assign _5867 = _1521[4:0];
    assign _5869 = _5867 == _2928;
    assign _5864 = _1521[5:5];
    assign _5866 = _5864 == _1252;
    assign _5870 = _5866 & _5869;
    assign _5873 = _5870 & _5872;
    assign _5874 = _5873 ? _1451 : _5863;
    assign _5875 = _4079 ? _5874 : _5863;
    assign _220 = _5875;
    always @(posedge _366) begin
        if (_364)
            _5863 <= _1473;
        else
            _5863 <= _220;
    end
    assign _5886 = _303[0:0];
    assign _5887 = ~ _5886;
    assign _5882 = _1521[4:0];
    assign _5884 = _5882 == _2934;
    assign _5879 = _1521[5:5];
    assign _5881 = _5879 == _1252;
    assign _5885 = _5881 & _5884;
    assign _5888 = _5885 & _5887;
    assign _5889 = _5888 ? _1451 : _5878;
    assign _5890 = _4079 ? _5889 : _5878;
    assign _221 = _5890;
    always @(posedge _366) begin
        if (_364)
            _5878 <= _1473;
        else
            _5878 <= _221;
    end
    assign _5900 = { _5878,
                     _5863,
                     _5848,
                     _5833 };
    assign _5897 = g_crc[31:31];
    assign _5898 = _5203 ^ _5897;
    assign _5901 = _5898 ? _5900 : _1440;
    assign _5894 = g_crc[30:0];
    assign _5896 = { _5894,
                     _1252 };
    assign _5902 = _5896 ^ _5901;
    assign _5891 = g_crc[30:0];
    assign _5893 = { _5891,
                     _1252 };
    assign _5903 = g_data_left ? _5902 : _5893;
    assign _5904 = _2167 ? g_crc : _5903;
    assign _5905 = _2243 ? _5904 : g_crc;
    assign _5906 = _2235 ? _5905 : g_crc;
    assign _5933 = _2154 ? _5932 : _5906;
    assign _5935 = _3864 ? _5934 : _5933;
    assign _5937 = _3623 ? _1440 : _5935;
    assign _222 = _5937;
    always @(posedge _366) begin
        if (_364)
            g_crc <= _1440;
        else
            g_crc <= _222;
    end
    assign _5009 = g_crc[31:31];
    assign _5011 = _5009 ^ _5010;
    assign _5202 = g_data_left ? _5201 : _5011;
    assign _5203 = _2167 ? _3909 : _5202;
    assign _5938 = _2243 ? _5203 : g_last;
    assign _5939 = _2235 ? _5938 : g_last;
    assign _5941 = _2154 ? _5940 : _5939;
    assign _5943 = _3864 ? _3836 : _5941;
    assign _223 = _5943;
    always @(posedge _366) begin
        if (_364)
            g_last <= vdd;
        else
            g_last <= _223;
    end
    assign _3908 = ~ g_last;
    assign _3905 = _2158 == _1464;
    assign _3909 = _3905 ? _3908 : gnd;
    assign _5945 = _1988 == _1464;
    assign _5946 = _5945 ? _1978 : g_prev;
    assign _5947 = _2154 ? _5946 : g_prev;
    assign _5949 = _3864 ? _3836 : _5947;
    assign _224 = _5949;
    always @(posedge _366) begin
        if (_364)
            g_prev <= vdd;
        else
            g_prev <= _224;
    end
    assign _3902 = _1978 == g_prev;
    assign _5950 = _2081 ? _1978 : _3898;
    assign _5951 = _2154 ? _3898 : _5950;
    assign _225 = _5951;
    always @(posedge _366) begin
        if (_364)
            _3898 <= _1252;
        else
            _3898 <= _225;
    end
    assign _3894 = ~ _2081;
    assign _5953 = _2081 ? _3836 : _3892;
    assign _5955 = _2154 ? _1252 : _5953;
    assign _5957 = _3864 ? _1252 : _5955;
    assign _226 = _5957;
    always @(posedge _366) begin
        if (_364)
            _3892 <= _1252;
        else
            _3892 <= _226;
    end
    assign _3888 = ~ _1962;
    assign _3889 = _1990 & _3888;
    assign _3893 = _3889 & _3892;
    assign _3895 = _3893 & _3894;
    assign _3899 = _3895 ? _3898 : _1978;
    assign _3887 = _1988 == _1464;
    assign _3903 = _3887 ? _3902 : _3899;
    assign _3910 = _3903 == _3909;
    assign _3911 = ~ _3910;
    assign _3912 = _2167 & _3911;
    assign _5968 = _3912 ? _5963 : _5967;
    assign _5959 = g_cnt + _7144;
    assign _5960 = g_data_left ? _5959 : g_cnt;
    assign _5961 = _2167 ? g_cnt : _5960;
    assign _5962 = _2243 ? _5961 : g_cnt;
    assign _5963 = _2235 ? _5962 : g_cnt;
    assign _5969 = _2154 ? _5968 : _5963;
    assign _5971 = _3864 ? _1364 : _5969;
    assign _227 = _5971;
    always @(posedge _366) begin
        if (_364)
            g_cnt <= _1364;
        else
            g_cnt <= _227;
    end
    assign g_data_left = g_cnt < _2188;
    assign _2236 = _2167 | g_data_left;
    assign _2243 = _2236 | _2242;
    assign _5988 = _2243 ? _5987 : g_run;
    assign _5989 = _2235 ? _5988 : g_run;
    assign _6007 = _2154 ? _6006 : _5989;
    assign _6009 = _3864 ? _1260 : _6007;
    assign _228 = _6009;
    always @(posedge _366) begin
        if (_364)
            g_run <= _1260;
        else
            g_run <= _228;
    end
    assign _2166 = g_run == _2165;
    assign _6017 = _303[0:0];
    assign _6018 = ~ _6017;
    assign _6013 = _1521[4:0];
    assign _6015 = _6013 == _2898;
    assign _6010 = _1521[5:5];
    assign _6012 = _6010 == _1252;
    assign _6016 = _6012 & _6015;
    assign _6019 = _6016 & _6018;
    assign _6020 = _6019 ? _1451 : _2157;
    assign _6021 = _4079 ? _6020 : _2157;
    assign _229 = _6021;
    always @(posedge _366) begin
        if (_364)
            _2157 <= _1473;
        else
            _2157 <= _229;
    end
    assign _2158 = _2157[1:0];
    assign _2160 = _2158 == _2713;
    assign _2161 = ~ _2160;
    assign _2167 = _2161 & _2166;
    assign _3799 = ~ _2167;
    assign _3800 = _3799 & g_data_left;
    assign _3803 = _3800 & _3802;
    assign _2150 = ~ _2144;
    assign _2151 = _2147 & _2150;
    always @(posedge _366) begin
        if (_364)
            _2147 <= _1252;
        else
            _2147 <= _2144;
    end
    assign _2148 = ~ _2147;
    assign _2140 = _393[7:7];
    assign _2139 = _393[6:6];
    assign _2138 = _393[5:5];
    assign _2137 = _393[4:4];
    assign _2136 = _393[3:3];
    assign _2135 = _393[2:2];
    assign _2134 = _393[1:1];
    assign _2133 = _393[0:0];
    assign _2132 = _1965[2:0];
    always @* begin
        case (_2132)
        0:
            _2141 <= _2133;
        1:
            _2141 <= _2134;
        2:
            _2141 <= _2135;
        3:
            _2141 <= _2136;
        4:
            _2141 <= _2137;
        5:
            _2141 <= _2138;
        6:
            _2141 <= _2139;
        default:
            _2141 <= _2140;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _2144 <= _1252;
        else
            _2144 <= _2141;
    end
    assign _2149 = _2144 & _2148;
    assign _2131 = _1959[2:2];
    assign _2152 = _2131 ? _2151 : _2149;
    assign _2231 = g_ph == _1364;
    assign _2228 = ~ _2107;
    assign _2100 = ~ g_hoff;
    assign _2077 = _2074[17:0];
    assign _2071 = _2011 + _2013;
    always @(posedge _366) begin
        if (_364)
            _2074 <= _1702;
        else
            _2074 <= _2071;
    end
    assign _2075 = _2074[18:18];
    assign _2076 = ~ _2075;
    assign _2078 = { _2076,
                     _2077 };
    assign _2069 = _2061[17:0];
    assign _2067 = _2061[18:18];
    assign _2068 = ~ _2067;
    assign _2070 = { _2068,
                     _2069 };
    assign _2079 = _2070 < _2078;
    assign _2064 = _2061[17:0];
    assign _2059 = ~ _2039;
    assign _2058 = ~ _2057;
    assign _2060 = _2058 & _2059;
    assign _2054 = { gnd,
                     g_ph };
    assign _2047 = g_ph == _1364;
    assign _2048 = { _2047,
                     _2047 };
    assign _2049 = { _2048,
                     _2048 };
    assign _2050 = { _2049,
                     _2049 };
    assign _2051 = { _2050,
                     _2050 };
    assign _2052 = { _2051,
                     _2047 };
    assign _2045 = { gnd,
                     _2044 };
    assign _2053 = _2045 | _2052;
    assign _2038 = ~ _2037;
    assign _6102 = ~ g_hoff;
    assign _6099 = _1987 & _1985;
    assign _6100 = _6099 & _1990;
    assign _6101 = _6100 ? _2037 : g_hoff;
    assign _2103 = _2087 < g_ph;
    assign _2104 = ~ _2103;
    assign _2044 = g_ph - _7144;
    assign _6085 = g_ph + _7144;
    assign _6086 = _2107 ? _6085 : g_ph;
    assign _6087 = _2101 ? _2044 : _6086;
    assign _6089 = _1993 ? _1364 : _6087;
    assign _6091 = _6089 + _7144;
    assign _6068 = _6064 == _1319;
    assign _6060 = { gnd,
                     _2005 };
    always @(posedge _366) begin
        if (_364)
            _6063 <= _1319;
        else
            _6063 <= _6060;
    end
    assign _6054 = { gnd,
                     _2005 };
    assign _6056 = _6054 - _5320;
    always @(posedge _366) begin
        if (_364)
            _6059 <= _1319;
        else
            _6059 <= _6056;
    end
    assign _6032 = _303[0:0];
    assign _6033 = ~ _6032;
    assign _6028 = _1521[4:0];
    assign _6030 = _6028 == _2880;
    assign _6025 = _1521[5:5];
    assign _6027 = _6025 == _1252;
    assign _6031 = _6027 & _6030;
    assign _6034 = _6031 & _6033;
    assign _6035 = _6034 ? _1451 : _6024;
    assign _6036 = _4079 ? _6035 : _6024;
    assign _230 = _6036;
    always @(posedge _366) begin
        if (_364)
            _6024 <= _1473;
        else
            _6024 <= _230;
    end
    assign _6072 = { gnd,
                     _6024 };
    assign _6074 = _6073[7:0];
    assign _6075 = _6070 ? _6074 : _6045;
    assign _6076 = _6042 ? _6075 : _6045;
    assign _6078 = _3864 ? _1473 : _6076;
    assign _231 = _6078;
    always @(posedge _366) begin
        if (_364)
            _6045 <= _1473;
        else
            _6045 <= _231;
    end
    assign _6071 = { gnd,
                     _6045 };
    assign _6073 = _6071 + _6072;
    assign _6079 = _6073[8:8];
    assign _6080 = _6070 ? _6079 : g_extra_0;
    assign _6081 = _6042 ? _6080 : g_extra_0;
    assign _6083 = _3864 ? _1252 : _6081;
    assign _232 = _6083;
    always @(posedge _366) begin
        if (_364)
            g_extra_0 <= _1252;
        else
            g_extra_0 <= _232;
    end
    assign _6064 = g_extra_0 ? _6063 : _6059;
    assign _6050 = { gnd,
                     g_ph };
    assign _6065 = _6050 == _6064;
    assign _2106 = _2081 & _2105;
    assign _2107 = _2106 & g_hoff;
    assign _6048 = ~ _2107;
    assign _6047 = ~ _2101;
    assign _6049 = _6047 & _6048;
    assign _6066 = _6049 & _6065;
    assign _6069 = _1993 ? _6068 : _6066;
    assign _6046 = ~ _1962;
    assign _6070 = _6046 & _6069;
    assign _6093 = _6070 ? _1364 : _6091;
    assign _6041 = ~ _1962;
    assign _6038 = _1987 & _1985;
    assign _6037 = _1956 | _776;
    assign _6039 = _6037 | _6038;
    assign _6040 = _6039 | _2223;
    assign _6042 = _6040 & _6041;
    assign _6094 = _6042 ? _6093 : g_ph;
    assign _6096 = _3864 ? _1364 : _6094;
    assign _233 = _6096;
    always @(posedge _366) begin
        if (_364)
            g_ph <= _1364;
        else
            g_ph <= _233;
    end
    assign _2102 = g_ph < _2087;
    assign _2032 = _1653[7:7];
    assign _2031 = _1653[6:6];
    assign _2030 = _1653[5:5];
    assign _2029 = _1653[4:4];
    assign _2028 = _1653[3:3];
    assign _2027 = _1653[2:2];
    assign _2026 = _1653[1:1];
    assign _2025 = _1653[0:0];
    always @* begin
        case (_1966)
        0:
            _2033 <= _2025;
        1:
            _2033 <= _2026;
        2:
            _2033 <= _2027;
        3:
            _2033 <= _2028;
        4:
            _2033 <= _2029;
        5:
            _2033 <= _2030;
        6:
            _2033 <= _2031;
        default:
            _2033 <= _2032;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _2036 <= _1252;
        else
            _2036 <= _2033;
    end
    assign _2037 = _2036 == _1978;
    assign _2056 = ~ g_hoff;
    assign _2057 = _2056 & _2037;
    assign _2105 = _2057 ? _2104 : _2102;
    assign _2096 = _2061[17:0];
    assign _2094 = _2061[18:18];
    assign _2095 = ~ _2094;
    assign _2097 = { _2095,
                     _2096 };
    assign _2092 = _2089[17:0];
    assign _2083 = _2005[15:1];
    assign _2084 = { _1252,
                     _2083 };
    always @(posedge _366) begin
        if (_364)
            _2087 <= _1364;
        else
            _2087 <= _2084;
    end
    assign _2089 = { gnd,
                     _2087,
                     _1464 };
    assign _2090 = _2089[18:18];
    assign _2091 = ~ _2090;
    assign _2093 = { _2091,
                     _2092 };
    assign _2098 = _2093 < _2097;
    assign _6097 = _2098 | _2105;
    assign _6098 = _2081 & _6097;
    assign _6103 = _6098 ? _6102 : _6101;
    assign _6105 = _3864 ? _1252 : _6103;
    assign _234 = _6105;
    always @(posedge _366) begin
        if (_364)
            g_hoff <= _1252;
        else
            g_hoff <= _234;
    end
    assign _2039 = g_hoff & _2038;
    assign _2055 = _2039 ? _2054 : _2053;
    assign _2061 = { _2055,
                     _2060,
                     vdd };
    assign _2062 = _2061[18:18];
    assign _2063 = ~ _2062;
    assign _2065 = { _2063,
                     _2064 };
    assign _2020 = _2017[17:0];
    assign _2013 = { _1260,
                     _2005 };
    assign _6113 = _303[0:0];
    assign _6114 = ~ _6113;
    assign _6109 = _1521[4:0];
    assign _6111 = _6109 == _2868;
    assign _6106 = _1521[5:5];
    assign _6108 = _6106 == _1252;
    assign _6112 = _6108 & _6111;
    assign _6115 = _6112 & _6114;
    assign _6116 = _6115 ? _1451 : _2004;
    assign _6117 = _4079 ? _6116 : _2004;
    assign _235 = _6117;
    always @(posedge _366) begin
        if (_364)
            _2004 <= _1473;
        else
            _2004 <= _235;
    end
    assign _6125 = _303[0:0];
    assign _6126 = ~ _6125;
    assign _6121 = _1521[4:0];
    assign _6123 = _6121 == _2874;
    assign _6118 = _1521[5:5];
    assign _6120 = _6118 == _1252;
    assign _6124 = _6120 & _6123;
    assign _6127 = _6124 & _6126;
    assign _6128 = _6127 ? _1451 : _2001;
    assign _6129 = _4079 ? _6128 : _2001;
    assign _236 = _6129;
    always @(posedge _366) begin
        if (_364)
            _2001 <= _1473;
        else
            _2001 <= _236;
    end
    assign _2005 = { _2001,
                     _2004 };
    assign _2006 = _2005[15:1];
    assign _2007 = { _1252,
                     _2006 };
    assign _2008 = { _1260,
                     _2007 };
    assign _2009 = _2008[16:0];
    assign _2011 = { _2009,
                     _2713 };
    assign _2014 = _2011 - _2013;
    always @(posedge _366) begin
        if (_364)
            _2017 <= _1702;
        else
            _2017 <= _2014;
    end
    assign _2018 = _2017[18:18];
    assign _2019 = ~ _2018;
    assign _2021 = { _2019,
                     _2020 };
    assign _2066 = _2021 < _2065;
    assign _2080 = _2066 & _2079;
    assign _776 = g_mode_0 == _1523;
    assign _1995 = _1956 | _776;
    assign _1994 = _1985 & _1990;
    assign _1996 = _1994 & _1995;
    assign _2081 = _1996 & _2080;
    assign _2099 = _2081 & _2098;
    assign _2101 = _2099 & _2100;
    assign _2227 = ~ _2101;
    assign _2229 = _2227 & _2228;
    assign _2232 = _2229 & _2231;
    assign _1988 = _1959[4:3];
    assign _1990 = _1988 == _1465;
    assign _1991 = ~ _1990;
    assign _1992 = _1987 | _1991;
    assign _1984 = ~ _1962;
    always @(posedge _366) begin
        if (_364)
            _1981 <= _1252;
        else
            _1981 <= _1978;
    end
    assign _1974 = _393[7:7];
    assign _1973 = _393[6:6];
    assign _1972 = _393[5:5];
    assign _1971 = _393[4:4];
    assign _1970 = _393[3:3];
    assign _1969 = _393[2:2];
    assign _1968 = _393[1:1];
    assign _1967 = _393[0:0];
    assign _6137 = _303[0:0];
    assign _6138 = ~ _6137;
    assign _6133 = _1521[4:0];
    assign _6135 = _6133 == _2892;
    assign _6130 = _1521[5:5];
    assign _6132 = _6130 == _1252;
    assign _6136 = _6132 & _6135;
    assign _6139 = _6136 & _6138;
    assign _6140 = _6139 ? _1451 : _1965;
    assign _6141 = _4079 ? _6140 : _1965;
    assign _237 = _6141;
    always @(posedge _366) begin
        if (_364)
            _1965 <= _1473;
        else
            _1965 <= _237;
    end
    assign _1966 = _1965[5:3];
    always @* begin
        case (_1966)
        0:
            _1975 <= _1967;
        1:
            _1975 <= _1968;
        2:
            _1975 <= _1969;
        3:
            _1975 <= _1970;
        4:
            _1975 <= _1971;
        5:
            _1975 <= _1972;
        6:
            _1975 <= _1973;
        default:
            _1975 <= _1974;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _1978 <= _1252;
        else
            _1978 <= _1975;
    end
    assign _1982 = _1978 ^ _1981;
    assign _1983 = _1960 & _1982;
    assign _1985 = _1983 & _1984;
    assign _1993 = _1985 & _1992;
    assign _2233 = _1993 ? vdd : _2232;
    assign _1962 = _1959[1:1];
    assign _2234 = _1962 ? _2152 : _2233;
    assign _2225 = ~ _1960;
    assign _6380 = ~ _2298;
    assign _2423 = f_pkt_tx_req0 | _2422;
    assign _6212 = _1915 == _1465;
    assign _6213 = f_rmw_go & _6212;
    assign _6209 = ~ _6188;
    assign _6210 = f_pkt_gh & _6209;
    assign _6214 = _6210 | _6213;
    assign _6216 = _6214 ? _1252 : _2460;
    assign _1572 = ~ f_sweeping;
    assign _6167 = 12'b000000000001;
    assign _6168 = _6151 + _6167;
    assign _6169 = _6166 ? _6168 : _6157;
    assign _6170 = _3987 ? _6169 : _6157;
    assign _6156 = _6154 + _6167;
    assign _6157 = _6148 ? _6156 : _6151;
    assign _6171 = _3982 ? _6170 : _6157;
    assign _238 = _6171;
    always @(posedge _366) begin
        if (_364)
            _6151 <= _1480;
        else
            _6151 <= _238;
    end
    assign _6175 = _6166 ? _6151 : _6174;
    assign _6176 = _3987 ? _6175 : _6174;
    assign _6152 = _1521[15:8];
    assign _6153 = { _6152,
                     _1451 };
    assign _6154 = _6153[11:0];
    assign _6172 = _1521[11:0];
    assign _6173 = _1546 ? _6172 : _1559;
    assign _6174 = _6148 ? _6154 : _6173;
    assign _6177 = _3982 ? _6176 : _6174;
    assign _239 = _6177;
    always @(posedge _366) begin
        if (_364)
            _1559 <= _1480;
        else
            _1559 <= _239;
    end
    assign _1560 = { gnd,
                     _1559 };
    assign _1566 = _1560 < _1565;
    assign _1567 = _1556 & _1566;
    assign _6183 = _6166 ? _1252 : _6181;
    assign _6184 = _3987 ? _6183 : _6181;
    assign _6179 = _1546 ? _3836 : _1556;
    assign _6181 = _6148 ? _1252 : _6179;
    assign _6185 = _3982 ? _6184 : _6181;
    assign _240 = _6185;
    always @(posedge _366) begin
        if (_364)
            _1556 <= _1252;
        else
            _1556 <= _240;
    end
    assign _6189 = _1573 ? _1556 : _6188;
    assign _241 = _6189;
    always @(posedge _366) begin
        if (_364)
            _6188 <= _1252;
        else
            _6188 <= _241;
    end
    assign _6190 = ~ _6188;
    assign _6191 = f_pkt_gh & _6190;
    assign _242 = _6191;
    always @(posedge _366) begin
        if (_364)
            _2815 <= _1252;
        else
            _2815 <= _242;
    end
    assign _6192 = _2460 | _2815;
    assign _243 = _6192;
    assign _1568 = _243 | _1567;
    assign _1569 = _1553 & _1568;
    assign _1570 = ~ _1569;
    assign _6196 = _1427 ? _1252 : _6194;
    assign _6197 = _3987 ? _6196 : _6194;
    assign _6194 = _6148 ? _3836 : _6164;
    assign _6198 = _3982 ? _6197 : _6194;
    assign _244 = _6198;
    always @(posedge _366) begin
        if (_364)
            _6164 <= _1252;
        else
            _6164 <= _244;
    end
    assign _6165 = ~ _6164;
    assign _6160 = _1435 == _3597;
    assign _6158 = _1427 & _1432;
    assign _6161 = _6158 & _6160;
    assign _6166 = _6161 & _6165;
    assign _6205 = _6166 ? _3836 : _6203;
    assign _6206 = _3987 ? _6205 : _6203;
    assign _1545 = _1435 == _3597;
    assign _1546 = _1434 & _1545;
    assign _6201 = _1546 ? _3836 : _1252;
    assign _6147 = _1435 == _3597;
    assign _6143 = _1425 == _1465;
    assign _6144 = _1422 & _6143;
    assign _6145 = _6144 & _1432;
    assign _6148 = _6145 & _6147;
    assign _6203 = _6148 ? _3836 : _6201;
    assign _6207 = _3982 ? _6206 : _6203;
    assign _245 = _6207;
    always @(posedge _366) begin
        if (_364)
            _1553 <= _1252;
        else
            _1553 <= _245;
    end
    assign _1571 = _1553 & _1570;
    assign _1573 = _1571 & _1572;
    assign _6218 = _1573 ? _3836 : _6216;
    assign _6220 = f_spec_we ? _1252 : _6218;
    assign _246 = _6220;
    always @(posedge _366) begin
        if (_364)
            _2460 <= _1252;
        else
            _2460 <= _246;
    end
    assign _2455 = f_pkt_tx_req1 | _2448;
    assign _2456 = ~ _2455;
    assign _2452 = f_pkt_tx_req0 | _2422;
    assign _2453 = ~ _2452;
    assign _2454 = _2401 & _2453;
    assign _2457 = _2454 & _2456;
    assign f_pkt_gh = _2457 & _2460;
    assign _6360 = f_pkt_gh & _6188;
    assign _6358 = f_pkt_g1 & _2448;
    assign _6352 = f_pkt_wr0 ? _1252 : f_pkt_wv0;
    assign _2447 = _1848 & _1586;
    assign _2448 = _2447 & f_pkt_wv1;
    assign _1944 = f_pkt_addr1 < _1565;
    assign _1945 = ~ _1944;
    assign _1939 = { gnd,
                     _1923 };
    assign _6228 = _303[1:1];
    assign _6229 = ~ _6228;
    assign _6224 = _1521[4:0];
    assign _6226 = _6224 == _3012;
    assign _6221 = _1521[5:5];
    assign _6223 = _6221 == _3836;
    assign _6227 = _6223 & _6226;
    assign _6230 = _6227 & _6229;
    assign _6231 = _6230 ? _1451 : _1935;
    assign _6232 = _4079 ? _6231 : _1935;
    assign _247 = _6232;
    always @(posedge _366) begin
        if (_364)
            _1935 <= _1473;
        else
            _1935 <= _247;
    end
    assign _6240 = _303[1:1];
    assign _6241 = ~ _6240;
    assign _6236 = _1521[4:0];
    assign _6238 = _6236 == _3018;
    assign _6233 = _1521[5:5];
    assign _6235 = _6233 == _3836;
    assign _6239 = _6235 & _6238;
    assign _6242 = _6239 & _6241;
    assign _6243 = _6242 ? _1451 : _1932;
    assign _6244 = _4079 ? _6243 : _1932;
    assign _248 = _6244;
    always @(posedge _366) begin
        if (_364)
            _1932 <= _1473;
        else
            _1932 <= _248;
    end
    assign _1936 = { _1932,
                     _1935 };
    assign _1937 = _1936[11:0];
    assign _1938 = { gnd,
                     _1937 };
    assign f_pkt_addr1 = _1938 + _1939;
    assign _1941 = f_pkt_addr1[12:12];
    assign _1942 = ~ _1941;
    assign _6252 = _303[1:1];
    assign _6253 = ~ _6252;
    assign _6248 = _1521[4:0];
    assign _6250 = _6248 == _3024;
    assign _6245 = _1521[5:5];
    assign _6247 = _6245 == _3836;
    assign _6251 = _6247 & _6250;
    assign _6254 = _6251 & _6253;
    assign _6255 = _6254 ? _1451 : _1926;
    assign _6256 = _4079 ? _6255 : _1926;
    assign _249 = _6256;
    always @(posedge _366) begin
        if (_364)
            _1926 <= _1473;
        else
            _1926 <= _249;
    end
    assign _1927 = { _1847,
                     _1926 };
    assign _1928 = _1927[11:0];
    assign _6270 = _1923 + _6167;
    assign _6267 = _1923 + _6167;
    assign _6265 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6268 = _6265 ? _6267 : _1923;
    assign _1917 = _1915 == _1464;
    assign f_pkt_wr1 = f_rmw_go & _1917;
    assign _6258 = f_pkt_wr1 ? _1252 : f_pkt_wv1;
    assign _6260 = f_pkt_acc1 ? _3836 : _6258;
    assign _6262 = f_spec_we ? _1252 : _6260;
    assign _250 = _6262;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wv1 <= _1252;
        else
            f_pkt_wv1 <= _250;
    end
    assign _1896 = ~ f_pkt_wv1;
    assign _1919 = _1896 | f_pkt_wr1;
    assign _1891 = _1848 & _1586;
    assign _1885 = ~ g_rx_push;
    assign _1879 = g_bitpos_0 + _3561;
    assign _1874 = ~ _1796;
    assign g_tx_bit_0 = _1864 & _1872;
    assign _1875 = g_tx_bit_0 & _1874;
    assign _1876 = _1875 & g_data_left_0;
    assign _1877 = _1832 | _1876;
    assign _1880 = _1877 ? _1879 : g_bitpos_0;
    assign _1882 = _1880 == _1260;
    assign _1883 = ~ _1882;
    assign _1844 = _1843 & _1586;
    assign _1884 = _1844 & _1883;
    assign _1886 = _1884 & _1885;
    always @(posedge _366) begin
        if (_364)
            _1889 <= _1252;
        else
            _1889 <= _1886;
    end
    assign _1837 = g_bitpos_0 == _3597;
    assign g_rx_push = _1832 & _1837;
    always @(posedge _366) begin
        if (_364)
            _1841 <= _1252;
        else
            _1841 <= g_rx_push;
    end
    assign _1890 = _1841 | _1889;
    assign f_pkt_push1 = _1890 & _1891;
    assign _1920 = f_pkt_push1 & _1919;
    assign f_pkt_acc1 = _1920 & _1946;
    assign _6271 = f_pkt_acc1 ? _6270 : _6268;
    assign _6273 = _6264 ? _1480 : _6271;
    assign _251 = _6273;
    always @(posedge _366) begin
        if (_364)
            _1923 <= _1480;
        else
            _1923 <= _251;
    end
    assign _1929 = _1923 < _1928;
    assign _1943 = _1929 & _1942;
    assign _1946 = _1943 & _1945;
    assign _6280 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6282 = _6264 ? _1252 : _6280;
    assign _6284 = _6279 ? _1252 : _6282;
    assign _252 = _6284;
    always @(posedge _366) begin
        if (_364)
            _2443 <= _1252;
        else
            _2443 <= _252;
    end
    assign _2444 = ~ _2443;
    assign _2439 = ~ _2438;
    assign _6286 = _6264 ? _3836 : _2432;
    assign _6288 = _6279 ? _1252 : _6286;
    assign _253 = _6288;
    always @(posedge _366) begin
        if (_364)
            _2432 <= _1252;
        else
            _2432 <= _253;
    end
    assign _2428 = ~ _1586;
    assign _2429 = _1848 & _2428;
    assign _2433 = _2429 & _2432;
    assign _2435 = _2433 & _2434;
    assign _2440 = _2435 & _2439;
    assign _2445 = _2440 & _2444;
    assign f_pkt_tx_req1 = _2445 & _1946;
    assign _2449 = f_pkt_tx_req1 | _2448;
    assign _2296 = f_pkt_addr0 < _1565;
    assign _2297 = ~ _2296;
    assign _2291 = { gnd,
                     _2275 };
    assign _6296 = _303[0:0];
    assign _6297 = ~ _6296;
    assign _6292 = _1521[4:0];
    assign _6294 = _6292 == _3012;
    assign _6289 = _1521[5:5];
    assign _6291 = _6289 == _1252;
    assign _6295 = _6291 & _6294;
    assign _6298 = _6295 & _6297;
    assign _6299 = _6298 ? _1451 : _2287;
    assign _6300 = _4079 ? _6299 : _2287;
    assign _254 = _6300;
    always @(posedge _366) begin
        if (_364)
            _2287 <= _1473;
        else
            _2287 <= _254;
    end
    assign _6308 = _303[0:0];
    assign _6309 = ~ _6308;
    assign _6304 = _1521[4:0];
    assign _6306 = _6304 == _3018;
    assign _6301 = _1521[5:5];
    assign _6303 = _6301 == _1252;
    assign _6307 = _6303 & _6306;
    assign _6310 = _6307 & _6309;
    assign _6311 = _6310 ? _1451 : _2284;
    assign _6312 = _4079 ? _6311 : _2284;
    assign _255 = _6312;
    always @(posedge _366) begin
        if (_364)
            _2284 <= _1473;
        else
            _2284 <= _255;
    end
    assign _2288 = { _2284,
                     _2287 };
    assign _2289 = _2288[11:0];
    assign _2290 = { gnd,
                     _2289 };
    assign f_pkt_addr0 = _2290 + _2291;
    assign _2293 = f_pkt_addr0[12:12];
    assign _2294 = ~ _2293;
    assign _6320 = _303[0:0];
    assign _6321 = ~ _6320;
    assign _6316 = _1521[4:0];
    assign _6318 = _6316 == _3024;
    assign _6313 = _1521[5:5];
    assign _6315 = _6313 == _1252;
    assign _6319 = _6315 & _6318;
    assign _6322 = _6319 & _6321;
    assign _6323 = _6322 ? _1451 : _2278;
    assign _6324 = _4079 ? _6323 : _2278;
    assign _256 = _6324;
    always @(posedge _366) begin
        if (_364)
            _2278 <= _1473;
        else
            _2278 <= _256;
    end
    assign _2279 = { _2218,
                     _2278 };
    assign _2280 = _2279[11:0];
    assign _6332 = _2275 + _6167;
    assign _6329 = _2275 + _6167;
    assign _6327 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6330 = _6327 ? _6329 : _2275;
    assign _6333 = f_pkt_acc0 ? _6332 : _6330;
    assign _6335 = _6326 ? _1480 : _6333;
    assign _257 = _6335;
    always @(posedge _366) begin
        if (_364)
            _2275 <= _1480;
        else
            _2275 <= _257;
    end
    assign _2281 = _2275 < _2280;
    assign _2295 = _2281 & _2294;
    assign _2298 = _2295 & _2297;
    assign _2418 = ~ _2417;
    assign _2413 = ~ _2412;
    assign _2408 = _1987 | _1956;
    assign _6343 = _6326 ? _3836 : _2406;
    assign _6345 = _6341 ? _1252 : _6343;
    assign _258 = _6345;
    always @(posedge _366) begin
        if (_364)
            _2406 <= _1252;
        else
            _2406 <= _258;
    end
    assign _2402 = ~ _1960;
    assign _2403 = _2219 & _2402;
    assign _2407 = _2403 & _2406;
    assign _2409 = _2407 & _2408;
    assign _2414 = _2409 & _2413;
    assign _2419 = _2414 & _2418;
    assign f_pkt_tx_req0 = _2419 & _2298;
    assign _2425 = f_pkt_tx_req0 | _2422;
    assign _2426 = ~ _2425;
    assign _2427 = _2401 & _2426;
    assign f_pkt_g1 = _2427 & _2449;
    assign _6348 = f_pkt_g1 ? _1464 : _1465;
    assign _6350 = f_pkt_g0 ? _2713 : _6348;
    assign _259 = _6350;
    always @(posedge _366) begin
        if (_364)
            _1915 <= _2713;
        else
            _1915 <= _259;
    end
    assign _2269 = _1915 == _2713;
    assign _1911 = ~ _1910;
    assign f_rmw_go = _1899 & _1911;
    assign f_pkt_wr0 = f_rmw_go & _2269;
    assign _2267 = ~ f_pkt_wv0;
    assign _2271 = _2267 | f_pkt_wr0;
    assign _2262 = _2219 & _1960;
    assign f_pkt_push0 = _2261 & _2262;
    assign _2272 = f_pkt_push0 & _2271;
    assign f_pkt_acc0 = _2272 & _2298;
    assign _6354 = f_pkt_acc0 ? _3836 : _6352;
    assign _6356 = f_spec_we ? _1252 : _6354;
    assign _260 = _6356;
    always @(posedge _366) begin
        if (_364)
            f_pkt_wv0 <= _1252;
        else
            f_pkt_wv0 <= _260;
    end
    assign _2421 = _2219 & _1960;
    assign _2422 = _2421 & f_pkt_wv0;
    assign _6357 = f_pkt_g0 & _2422;
    assign _6359 = _6357 | _6358;
    assign _6361 = _6359 | _6360;
    assign _6363 = f_spec_we ? _1252 : _6361;
    assign _261 = _6363;
    always @(posedge _366) begin
        if (_364)
            _1899 <= _1252;
        else
            _1899 <= _261;
    end
    assign _2400 = ~ _1899;
    assign _1901 = f_beat < _3579;
    assign f_fetch_rd = f_in_fetch & _1901;
    assign _1903 = f_fetch_rd | f_sweeping;
    assign _1910 = _1903 | f_store_we;
    assign _2399 = ~ _1910;
    assign _2401 = _2399 & _2400;
    assign f_pkt_g0 = _2401 & _2423;
    assign _6364 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6366 = _6326 ? _1252 : _6364;
    assign _6368 = _6341 ? _1252 : _6366;
    assign _262 = _6368;
    always @(posedge _366) begin
        if (_364)
            _2417 <= _1252;
        else
            _2417 <= _262;
    end
    assign _6373 = _2417 ? _3836 : _2412;
    assign _6369 = ~ _1960;
    assign _6370 = _2219 & _6369;
    assign _6371 = _6370 & _3810;
    assign _6375 = _6371 ? _1252 : _6373;
    assign _6326 = _305 == _3561;
    assign _6377 = _6326 ? _1252 : _6375;
    assign _6339 = _305 == _3579;
    assign _6337 = _305 == _3567;
    assign _6340 = _6337 | _6339;
    assign _6341 = _6340 | _2511;
    assign _6379 = _6341 ? _1252 : _6377;
    assign _263 = _6379;
    always @(posedge _366) begin
        if (_364)
            _2412 <= _1252;
        else
            _2412 <= _263;
    end
    assign _6381 = _2412 | _6380;
    assign _264 = _6381;
    assign _2220 = ~ _1960;
    assign _6389 = _303[0:0];
    assign _6390 = ~ _6389;
    assign _6385 = _1521[4:0];
    assign _6387 = _6385 == _3030;
    assign _6382 = _1521[5:5];
    assign _6384 = _6382 == _1252;
    assign _6388 = _6384 & _6387;
    assign _6391 = _6388 & _6390;
    assign _6392 = _6391 ? _1451 : _2218;
    assign _6393 = _4079 ? _6392 : _2218;
    assign _265 = _6393;
    always @(posedge _366) begin
        if (_364)
            _2218 <= _1473;
        else
            _2218 <= _265;
    end
    assign _2219 = _2218[7:7];
    assign _2221 = _2219 & _2220;
    assign _1987 = g_mode_0 == _1464;
    assign _2222 = _1987 & _2221;
    assign _2223 = _2222 & _264;
    assign _2224 = _1956 | _2223;
    assign _2226 = _2224 & _2225;
    assign _2235 = _2226 & _2234;
    assign _3804 = _2235 & _3803;
    assign _3810 = _3804 & _3809;
    assign _3814 = _3810 & _3813;
    assign _3831 = _3814 | _3830;
    assign _3796 = f_a_tx_op == _1465;
    assign _3794 = f_a_tx_op == _1464;
    assign _3797 = _3794 | _3796;
    assign _6394 = f_act_en & _3797;
    assign _6395 = _6394 | _3831;
    assign _266 = _6395;
    assign _6397 = _266 & _6396;
    assign _6400 = _6397 ? _6399 : _4346;
    assign _267 = _6400;
    always @(posedge _366) begin
        if (_364)
            _4346 <= _2868;
        else
            _4346 <= _267;
    end
    always @* begin
        case (_4346)
        0:
            _4556 <= _4369;
        1:
            _4556 <= _4375;
        2:
            _4556 <= _4381;
        3:
            _4556 <= _4387;
        4:
            _4556 <= _4393;
        5:
            _4556 <= _4399;
        6:
            _4556 <= _4405;
        7:
            _4556 <= _4411;
        8:
            _4556 <= _4417;
        9:
            _4556 <= _4423;
        10:
            _4556 <= _4429;
        11:
            _4556 <= _4435;
        12:
            _4556 <= _4441;
        13:
            _4556 <= _4447;
        14:
            _4556 <= _4453;
        15:
            _4556 <= _4459;
        16:
            _4556 <= _4465;
        17:
            _4556 <= _4471;
        18:
            _4556 <= _4477;
        19:
            _4556 <= _4483;
        20:
            _4556 <= _4489;
        21:
            _4556 <= _4495;
        22:
            _4556 <= _4501;
        23:
            _4556 <= _4507;
        24:
            _4556 <= _4513;
        25:
            _4556 <= _4519;
        26:
            _4556 <= _4525;
        27:
            _4556 <= _4531;
        28:
            _4556 <= _4537;
        29:
            _4556 <= _4543;
        30:
            _4556 <= _4549;
        default:
            _4556 <= _4555;
        endcase
    end
    assign _4557 = _4556[7:0];
    assign _5234 = ~ _1586;
    assign _5235 = _1848 & _5234;
    assign _5236 = _5235 ? _178 : _4557;
    assign _268 = _2438;
    assign _3823 = ~ _268;
    assign _3821 = ~ _1586;
    assign _3822 = _1848 & _3821;
    assign _3824 = _3822 ? _3823 : f_tx_empty;
    assign _5238 = _3824 ? _1471 : _5236;
    assign _6407 = g_byte_0[7:1];
    assign _6408 = { _3960,
                     _6407 };
    assign _6405 = g_byte_0[6:0];
    assign _6406 = { _6405,
                     _3960 };
    assign _6409 = _5233 ? _6408 : _6406;
    assign _6410 = _1832 ? _6409 : _6404;
    assign _6411 = _1819 ? _6410 : _6404;
    assign _6412 = _1797 ? _6411 : _6404;
    assign _6413 = _3969 ? _6404 : _6412;
    assign _6401 = g_data_left_0 ? _5239 : g_byte_0;
    assign _6402 = _1796 ? g_byte_0 : _6401;
    assign _6403 = _1872 ? _6402 : g_byte_0;
    assign _6404 = _1864 ? _6403 : g_byte_0;
    assign _6414 = _1783 ? _6413 : _6404;
    assign _269 = _6414;
    always @(posedge _366) begin
        if (_364)
            g_byte_0 <= _1473;
        else
            g_byte_0 <= _269;
    end
    assign _5239 = _3819 ? _5238 : g_byte_0;
    assign _5240 = _5239[0:0];
    assign _5248 = { _5240,
                     _5241,
                     _5242,
                     _5243,
                     _5244,
                     _5245,
                     _5246,
                     _5247 };
    assign _5233 = _1585[5:5];
    assign _5249 = _5233 ? _5239 : _5248;
    assign _5250 = _5249[0:0];
    assign _6422 = g_bitpos_0 + _3561;
    assign _1828 = _1827[5:0];
    assign _1824 = g_cnt_0[5:0];
    assign _1829 = _1824 < _1828;
    assign _1830 = ~ _1829;
    assign _1820 = g_cnt_0[15:6];
    assign _1822 = _1820 == _1264;
    assign _1823 = ~ _1822;
    assign _1831 = _1823 | _1830;
    assign _1832 = _1819 & _1831;
    assign _6423 = _1832 ? _6422 : _6420;
    assign _6424 = _1819 ? _6423 : _6420;
    assign _6425 = _1797 ? _6424 : _6420;
    assign _6426 = _3969 ? _6420 : _6425;
    assign _6416 = g_bitpos_0 + _3561;
    assign _6417 = g_data_left_0 ? _6416 : g_bitpos_0;
    assign _6418 = _1796 ? g_bitpos_0 : _6417;
    assign _6419 = _1872 ? _6418 : g_bitpos_0;
    assign _6420 = _1864 ? _6419 : g_bitpos_0;
    assign _6427 = _1783 ? _6426 : _6420;
    assign _6429 = _3921 ? _1260 : _6427;
    assign _270 = _6429;
    always @(posedge _366) begin
        if (_364)
            g_bitpos_0 <= _1260;
        else
            g_bitpos_0 <= _270;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5258 <= _5250;
        1:
            _5258 <= _5251;
        2:
            _5258 <= _5252;
        3:
            _5258 <= _5253;
        4:
            _5258 <= _5254;
        5:
            _5258 <= _5255;
        6:
            _5258 <= _5256;
        default:
            _5258 <= _5257;
        endcase
    end
    assign _4870 = _1585[7:7];
    assign _6440 = _303[1:1];
    assign _6441 = ~ _6440;
    assign _6436 = _1521[4:0];
    assign _6438 = _6436 == _2940;
    assign _6433 = _1521[5:5];
    assign _6435 = _6433 == _3836;
    assign _6439 = _6435 & _6438;
    assign _6442 = _6439 & _6441;
    assign _6443 = _6442 ? _1451 : _6432;
    assign _6444 = _4079 ? _6443 : _6432;
    assign _271 = _6444;
    always @(posedge _366) begin
        if (_364)
            _6432 <= _1473;
        else
            _6432 <= _271;
    end
    assign _6455 = _303[1:1];
    assign _6456 = ~ _6455;
    assign _6451 = _1521[4:0];
    assign _6453 = _6451 == _2946;
    assign _6448 = _1521[5:5];
    assign _6450 = _6448 == _3836;
    assign _6454 = _6450 & _6453;
    assign _6457 = _6454 & _6456;
    assign _6458 = _6457 ? _1451 : _6447;
    assign _6459 = _4079 ? _6458 : _6447;
    assign _272 = _6459;
    always @(posedge _366) begin
        if (_364)
            _6447 <= _1473;
        else
            _6447 <= _272;
    end
    assign _6470 = _303[1:1];
    assign _6471 = ~ _6470;
    assign _6466 = _1521[4:0];
    assign _6468 = _6466 == _2952;
    assign _6463 = _1521[5:5];
    assign _6465 = _6463 == _3836;
    assign _6469 = _6465 & _6468;
    assign _6472 = _6469 & _6471;
    assign _6473 = _6472 ? _1451 : _6462;
    assign _6474 = _4079 ? _6473 : _6462;
    assign _273 = _6474;
    always @(posedge _366) begin
        if (_364)
            _6462 <= _1473;
        else
            _6462 <= _273;
    end
    assign _6485 = _303[1:1];
    assign _6486 = ~ _6485;
    assign _6481 = _1521[4:0];
    assign _6483 = _6481 == _2958;
    assign _6478 = _1521[5:5];
    assign _6480 = _6478 == _3836;
    assign _6484 = _6480 & _6483;
    assign _6487 = _6484 & _6486;
    assign _6488 = _6487 ? _1451 : _6477;
    assign _6489 = _4079 ? _6488 : _6477;
    assign _274 = _6489;
    always @(posedge _366) begin
        if (_364)
            _6477 <= _1473;
        else
            _6477 <= _274;
    end
    assign _6650 = { _6477,
                     _6462,
                     _6447,
                     _6432 };
    assign _6643 = g_crc_0[30:0];
    assign _6645 = { _6643,
                     _1252 };
    assign _6636 = g_crc_0[31:31];
    assign _6637 = _3960 ^ _6636;
    assign _6639 = _6637 ? _6616 : _1440;
    assign _6633 = g_crc_0[30:0];
    assign _6635 = { _6633,
                     _1252 };
    assign _6640 = _6635 ^ _6639;
    assign _6497 = _303[1:1];
    assign _6498 = ~ _6497;
    assign _6493 = _1521[4:0];
    assign _6495 = _6493 == _3000;
    assign _6490 = _1521[5:5];
    assign _6492 = _6490 == _3836;
    assign _6496 = _6492 & _6495;
    assign _6499 = _6496 & _6498;
    assign _6500 = _6499 ? _1451 : _5421;
    assign _6501 = _4079 ? _6500 : _5421;
    assign _275 = _6501;
    always @(posedge _366) begin
        if (_364)
            _5421 <= _1473;
        else
            _5421 <= _275;
    end
    assign _5422 = _5421[5:0];
    assign _6629 = g_cnt_0[5:0];
    assign _6630 = _6629 < _5422;
    assign _6631 = ~ _6630;
    assign _6624 = g_cnt_0[15:6];
    assign _6626 = _6624 == _1264;
    assign _6627 = ~ _6626;
    assign _6509 = _303[1:1];
    assign _6510 = ~ _6509;
    assign _6505 = _1521[4:0];
    assign _6507 = _6505 == _2910;
    assign _6502 = _1521[5:5];
    assign _6504 = _6502 == _3836;
    assign _6508 = _6504 & _6507;
    assign _6511 = _6508 & _6510;
    assign _6512 = _6511 ? _1451 : _1827;
    assign _6513 = _4079 ? _6512 : _1827;
    assign _276 = _6513;
    always @(posedge _366) begin
        if (_364)
            _1827 <= _1473;
        else
            _1827 <= _276;
    end
    assign _4770 = _1827[6:6];
    assign _6623 = ~ _4770;
    assign _6628 = _6623 | _6627;
    assign _6632 = _6628 | _6631;
    assign _6641 = _6632 ? _6640 : _6622;
    assign _1798 = _1783 & _1797;
    assign _1819 = _1798 & g_data_left_0;
    assign _6642 = _1819 ? _6641 : _6622;
    assign _6524 = _303[1:1];
    assign _6525 = ~ _6524;
    assign _6520 = _1521[4:0];
    assign _6522 = _6520 == _2904;
    assign _6517 = _1521[5:5];
    assign _6519 = _6517 == _3836;
    assign _6523 = _6519 & _6522;
    assign _6526 = _6523 & _6525;
    assign _6527 = _6526 ? _1451 : _6516;
    assign _6528 = _4079 ? _6527 : _6516;
    assign _277 = _6528;
    always @(posedge _366) begin
        if (_364)
            _6516 <= _1473;
        else
            _6516 <= _277;
    end
    assign _6543 = _6516[5:0];
    assign _6538 = g_left_0 - _4889;
    assign _6539 = _4865 ? _6538 : _6536;
    assign _6540 = _1797 ? _6539 : _6536;
    assign _6541 = _3969 ? _6536 : _6540;
    assign _6532 = g_left_0 - _4889;
    assign _6533 = g_data_left_0 ? g_left_0 : _6532;
    assign _6534 = _1796 ? g_left_0 : _6533;
    assign _6535 = _1872 ? _6534 : g_left_0;
    assign _6536 = _1864 ? _6535 : g_left_0;
    assign _6542 = _1783 ? _6541 : _6536;
    assign _6544 = _6530 ? _6543 : _6542;
    assign _6546 = _3921 ? _2785 : _6544;
    assign _278 = _6546;
    always @(posedge _366) begin
        if (_364)
            g_left_0 <= _2785;
        else
            g_left_0 <= _278;
    end
    assign _1870 = g_left_0 == _2785;
    assign _1871 = ~ _1870;
    assign _4863 = ~ g_data_left_0;
    assign _4862 = _1783 & _1797;
    assign _4864 = _4862 & _4863;
    assign _4865 = _4864 & _1871;
    assign _6646 = _4865 ? _6645 : _6642;
    assign _1797 = ~ _1796;
    assign _6647 = _1797 ? _6646 : _6622;
    assign _6648 = _3969 ? _6622 : _6647;
    assign _6557 = _303[1:1];
    assign _6558 = ~ _6557;
    assign _6553 = _1521[4:0];
    assign _6555 = _6553 == _2916;
    assign _6550 = _1521[5:5];
    assign _6552 = _6550 == _3836;
    assign _6556 = _6552 & _6555;
    assign _6559 = _6556 & _6558;
    assign _6560 = _6559 ? _1451 : _6549;
    assign _6561 = _4079 ? _6560 : _6549;
    assign _279 = _6561;
    always @(posedge _366) begin
        if (_364)
            _6549 <= _1473;
        else
            _6549 <= _279;
    end
    assign _6572 = _303[1:1];
    assign _6573 = ~ _6572;
    assign _6568 = _1521[4:0];
    assign _6570 = _6568 == _2922;
    assign _6565 = _1521[5:5];
    assign _6567 = _6565 == _3836;
    assign _6571 = _6567 & _6570;
    assign _6574 = _6571 & _6573;
    assign _6575 = _6574 ? _1451 : _6564;
    assign _6576 = _4079 ? _6575 : _6564;
    assign _280 = _6576;
    always @(posedge _366) begin
        if (_364)
            _6564 <= _1473;
        else
            _6564 <= _280;
    end
    assign _6587 = _303[1:1];
    assign _6588 = ~ _6587;
    assign _6583 = _1521[4:0];
    assign _6585 = _6583 == _2928;
    assign _6580 = _1521[5:5];
    assign _6582 = _6580 == _3836;
    assign _6586 = _6582 & _6585;
    assign _6589 = _6586 & _6588;
    assign _6590 = _6589 ? _1451 : _6579;
    assign _6591 = _4079 ? _6590 : _6579;
    assign _281 = _6591;
    always @(posedge _366) begin
        if (_364)
            _6579 <= _1473;
        else
            _6579 <= _281;
    end
    assign _6602 = _303[1:1];
    assign _6603 = ~ _6602;
    assign _6598 = _1521[4:0];
    assign _6600 = _6598 == _2934;
    assign _6595 = _1521[5:5];
    assign _6597 = _6595 == _3836;
    assign _6601 = _6597 & _6600;
    assign _6604 = _6601 & _6603;
    assign _6605 = _6604 ? _1451 : _6594;
    assign _6606 = _4079 ? _6605 : _6594;
    assign _282 = _6606;
    always @(posedge _366) begin
        if (_364)
            _6594 <= _1473;
        else
            _6594 <= _282;
    end
    assign _6616 = { _6594,
                     _6579,
                     _6564,
                     _6549 };
    assign _6613 = g_crc_0[31:31];
    assign _6614 = _5260 ^ _6613;
    assign _6617 = _6614 ? _6616 : _1440;
    assign _6610 = g_crc_0[30:0];
    assign _6612 = { _6610,
                     _1252 };
    assign _6618 = _6612 ^ _6617;
    assign _6607 = g_crc_0[30:0];
    assign _6609 = { _6607,
                     _1252 };
    assign _6619 = g_data_left_0 ? _6618 : _6609;
    assign _6620 = _1796 ? g_crc_0 : _6619;
    assign _6621 = _1872 ? _6620 : g_crc_0;
    assign _6622 = _1864 ? _6621 : g_crc_0;
    assign _6649 = _1783 ? _6648 : _6622;
    assign _6651 = _3921 ? _6650 : _6649;
    assign _6653 = _3665 ? _1440 : _6651;
    assign _283 = _6653;
    always @(posedge _366) begin
        if (_364)
            g_crc_0 <= _1440;
        else
            g_crc_0 <= _283;
    end
    assign _4869 = g_crc_0[31:31];
    assign _4871 = _4869 ^ _4870;
    assign _5259 = g_data_left_0 ? _5258 : _4871;
    assign _5260 = _1796 ? _3966 : _5259;
    assign _6654 = _1872 ? _5260 : g_last_0;
    assign _6655 = _1864 ? _6654 : g_last_0;
    assign _6657 = _1783 ? _6656 : _6655;
    assign _6659 = _3921 ? _3836 : _6657;
    assign _284 = _6659;
    always @(posedge _366) begin
        if (_364)
            g_last_0 <= vdd;
        else
            g_last_0 <= _284;
    end
    assign _3965 = ~ g_last_0;
    assign _3962 = _1787 == _1464;
    assign _3966 = _3962 ? _3965 : gnd;
    assign _6661 = _1614 == _1464;
    assign _6662 = _6661 ? _1604 : g_prev_0;
    assign _6663 = _1783 ? _6662 : g_prev_0;
    assign _6665 = _3921 ? _3836 : _6663;
    assign _285 = _6665;
    always @(posedge _366) begin
        if (_364)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _285;
    end
    assign _3959 = _1604 == g_prev_0;
    assign _6666 = _1710 ? _1604 : _3955;
    assign _6667 = _1783 ? _3955 : _6666;
    assign _286 = _6667;
    always @(posedge _366) begin
        if (_364)
            _3955 <= _1252;
        else
            _3955 <= _286;
    end
    assign _3951 = ~ _1710;
    assign _6669 = _1710 ? _3836 : _3949;
    assign _6671 = _1783 ? _1252 : _6669;
    assign _6673 = _3921 ? _1252 : _6671;
    assign _287 = _6673;
    always @(posedge _366) begin
        if (_364)
            _3949 <= _1252;
        else
            _3949 <= _287;
    end
    assign _3945 = ~ _1588;
    assign _3946 = _1616 & _3945;
    assign _3950 = _3946 & _3949;
    assign _3952 = _3950 & _3951;
    assign _3956 = _3952 ? _3955 : _1604;
    assign _3944 = _1614 == _1464;
    assign _3960 = _3944 ? _3959 : _3956;
    assign _3967 = _3960 == _3966;
    assign _3968 = ~ _3967;
    assign _3969 = _1796 & _3968;
    assign _6684 = _3969 ? _6679 : _6683;
    assign _6675 = g_cnt_0 + _7144;
    assign _6676 = g_data_left_0 ? _6675 : g_cnt_0;
    assign _6677 = _1796 ? g_cnt_0 : _6676;
    assign _6678 = _1872 ? _6677 : g_cnt_0;
    assign _6679 = _1864 ? _6678 : g_cnt_0;
    assign _6685 = _1783 ? _6684 : _6679;
    assign _6687 = _3921 ? _1364 : _6685;
    assign _288 = _6687;
    always @(posedge _366) begin
        if (_364)
            g_cnt_0 <= _1364;
        else
            g_cnt_0 <= _288;
    end
    assign g_data_left_0 = g_cnt_0 < _1817;
    assign _1865 = _1796 | g_data_left_0;
    assign _1872 = _1865 | _1871;
    assign _6704 = _1872 ? _6703 : g_run_0;
    assign _6705 = _1864 ? _6704 : g_run_0;
    assign _6723 = _1783 ? _6722 : _6705;
    assign _6725 = _3921 ? _1260 : _6723;
    assign _289 = _6725;
    always @(posedge _366) begin
        if (_364)
            g_run_0 <= _1260;
        else
            g_run_0 <= _289;
    end
    assign _1795 = g_run_0 == _1794;
    assign _6733 = _303[1:1];
    assign _6734 = ~ _6733;
    assign _6729 = _1521[4:0];
    assign _6731 = _6729 == _2898;
    assign _6726 = _1521[5:5];
    assign _6728 = _6726 == _3836;
    assign _6732 = _6728 & _6731;
    assign _6735 = _6732 & _6734;
    assign _6736 = _6735 ? _1451 : _1786;
    assign _6737 = _4079 ? _6736 : _1786;
    assign _290 = _6737;
    always @(posedge _366) begin
        if (_364)
            _1786 <= _1473;
        else
            _1786 <= _290;
    end
    assign _1787 = _1786[1:0];
    assign _1789 = _1787 == _2713;
    assign _1790 = ~ _1789;
    assign _1796 = _1790 & _1795;
    assign _3815 = ~ _1796;
    assign _3816 = _3815 & g_data_left_0;
    assign _3819 = _3816 & _3818;
    assign _1779 = ~ _1773;
    assign _1780 = _1776 & _1779;
    always @(posedge _366) begin
        if (_364)
            _1776 <= _1252;
        else
            _1776 <= _1773;
    end
    assign _1777 = ~ _1776;
    assign _1769 = _393[7:7];
    assign _1768 = _393[6:6];
    assign _1767 = _393[5:5];
    assign _1766 = _393[4:4];
    assign _1765 = _393[3:3];
    assign _1764 = _393[2:2];
    assign _1763 = _393[1:1];
    assign _1762 = _393[0:0];
    assign _1761 = _1591[2:0];
    always @* begin
        case (_1761)
        0:
            _1770 <= _1762;
        1:
            _1770 <= _1763;
        2:
            _1770 <= _1764;
        3:
            _1770 <= _1765;
        4:
            _1770 <= _1766;
        5:
            _1770 <= _1767;
        6:
            _1770 <= _1768;
        default:
            _1770 <= _1769;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _1773 <= _1252;
        else
            _1773 <= _1770;
    end
    assign _1778 = _1773 & _1777;
    assign _1760 = _1585[2:2];
    assign _1781 = _1760 ? _1780 : _1778;
    assign _1860 = g_ph_0 == _1364;
    assign _1735 = _1710 & _1734;
    assign _1736 = _1735 & g_hoff_0;
    assign _1857 = ~ _1736;
    assign _1856 = ~ _1730;
    assign _1858 = _1856 & _1857;
    assign _1861 = _1858 & _1860;
    assign _1862 = _1619 ? vdd : _1861;
    assign _1863 = _1588 ? _1781 : _1862;
    assign _1854 = ~ _1586;
    assign _1853 = _1582 | _1852;
    assign _1855 = _1853 & _1854;
    assign _1864 = _1855 & _1863;
    assign _3820 = _1864 & _3819;
    assign _3826 = _3820 & _3825;
    assign _6738 = ~ _1586;
    assign _6739 = _1848 & _6738;
    assign _6740 = _6739 & _3826;
    assign _6744 = _6740 ? _1252 : _6742;
    assign _6264 = _305 == _3585;
    assign _6746 = _6264 ? _1252 : _6744;
    assign _6277 = _305 == _3579;
    assign _6275 = _305 == _3591;
    assign _6278 = _6275 | _6277;
    assign _6279 = _6278 | _2511;
    assign _6748 = _6279 ? _1252 : _6746;
    assign _291 = _6748;
    always @(posedge _366) begin
        if (_364)
            _2438 <= _1252;
        else
            _2438 <= _291;
    end
    assign _6750 = _2438 | _6749;
    assign _292 = _6750;
    assign _1849 = ~ _1586;
    assign _6758 = _303[1:1];
    assign _6759 = ~ _6758;
    assign _6754 = _1521[4:0];
    assign _6756 = _6754 == _3030;
    assign _6751 = _1521[5:5];
    assign _6753 = _6751 == _3836;
    assign _6757 = _6753 & _6756;
    assign _6760 = _6757 & _6759;
    assign _6761 = _6760 ? _1451 : _1847;
    assign _6762 = _4079 ? _6761 : _1847;
    assign _293 = _6762;
    always @(posedge _366) begin
        if (_364)
            _1847 <= _1473;
        else
            _1847 <= _293;
    end
    assign _1848 = _1847[7:7];
    assign _1850 = _1848 & _1849;
    assign _1851 = _1613 & _1850;
    assign _1852 = _1851 & _292;
    assign _5303 = _1613 & _1611;
    assign _5302 = _1582 | _790;
    assign _5304 = _5302 | _5303;
    assign _5305 = _5304 | _1852;
    assign _5307 = _5305 & _5306;
    assign _6773 = _5307 ? _6772 : g_ph_0;
    assign _6775 = _3921 ? _1364 : _6773;
    assign _294 = _6775;
    always @(posedge _366) begin
        if (_364)
            g_ph_0 <= _1364;
        else
            g_ph_0 <= _294;
    end
    assign _1731 = g_ph_0 < _1716;
    assign _1661 = _1653[7:7];
    assign _1660 = _1653[6:6];
    assign _1659 = _1653[5:5];
    assign _1658 = _1653[4:4];
    assign _1657 = _1653[3:3];
    assign _1656 = _1653[2:2];
    assign _1655 = _1653[1:1];
    assign _296 = pins_hn;
    always @(posedge _366) begin
        if (_364)
            _1653 <= _1473;
        else
            _1653 <= _296;
    end
    assign _1654 = _1653[0:0];
    always @* begin
        case (_1592)
        0:
            _1662 <= _1654;
        1:
            _1662 <= _1655;
        2:
            _1662 <= _1656;
        3:
            _1662 <= _1657;
        4:
            _1662 <= _1658;
        5:
            _1662 <= _1659;
        6:
            _1662 <= _1660;
        default:
            _1662 <= _1661;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _1665 <= _1252;
        else
            _1665 <= _1662;
    end
    assign _1666 = _1665 == _1604;
    assign _1685 = ~ g_hoff_0;
    assign _1686 = _1685 & _1666;
    assign _1734 = _1686 ? _1733 : _1731;
    assign _1725 = _1690[17:0];
    assign _1723 = _1690[18:18];
    assign _1724 = ~ _1723;
    assign _1726 = { _1724,
                     _1725 };
    assign _1721 = _1718[17:0];
    assign _1712 = _1631[15:1];
    assign _1713 = { _1252,
                     _1712 };
    always @(posedge _366) begin
        if (_364)
            _1716 <= _1364;
        else
            _1716 <= _1713;
    end
    assign _1718 = { gnd,
                     _1716,
                     _1464 };
    assign _1719 = _1718[18:18];
    assign _1720 = ~ _1719;
    assign _1722 = { _1720,
                     _1721 };
    assign _1727 = _1722 < _1726;
    assign _6776 = _1727 | _1734;
    assign _6777 = _1710 & _6776;
    assign _6782 = _6777 ? _6781 : _6780;
    assign _6784 = _3921 ? _1252 : _6782;
    assign _297 = _6784;
    always @(posedge _366) begin
        if (_364)
            g_hoff_0 <= _1252;
        else
            g_hoff_0 <= _297;
    end
    assign _1668 = g_hoff_0 & _1667;
    assign _1684 = _1668 ? _1683 : _1682;
    assign _1690 = { _1684,
                     _1689,
                     vdd };
    assign _1691 = _1690[18:18];
    assign _1692 = ~ _1691;
    assign _1694 = { _1692,
                     _1693 };
    assign _1646 = _1643[17:0];
    assign _1639 = { _1260,
                     _1631 };
    assign _6792 = _303[1:1];
    assign _6793 = ~ _6792;
    assign _6788 = _1521[4:0];
    assign _6790 = _6788 == _2868;
    assign _6785 = _1521[5:5];
    assign _6787 = _6785 == _3836;
    assign _6791 = _6787 & _6790;
    assign _6794 = _6791 & _6793;
    assign _6795 = _6794 ? _1451 : _1630;
    assign _6796 = _4079 ? _6795 : _1630;
    assign _298 = _6796;
    always @(posedge _366) begin
        if (_364)
            _1630 <= _1473;
        else
            _1630 <= _298;
    end
    assign _6804 = _303[1:1];
    assign _6805 = ~ _6804;
    assign _6800 = _1521[4:0];
    assign _6802 = _6800 == _2874;
    assign _6797 = _1521[5:5];
    assign _6799 = _6797 == _3836;
    assign _6803 = _6799 & _6802;
    assign _6806 = _6803 & _6805;
    assign _6807 = _6806 ? _1451 : _1627;
    assign _6808 = _4079 ? _6807 : _1627;
    assign _299 = _6808;
    always @(posedge _366) begin
        if (_364)
            _1627 <= _1473;
        else
            _1627 <= _299;
    end
    assign _1631 = { _1627,
                     _1630 };
    assign _1632 = _1631[15:1];
    assign _1633 = { _1252,
                     _1632 };
    assign _1634 = { _1260,
                     _1633 };
    assign _1635 = _1634[16:0];
    assign _1637 = { _1635,
                     _2713 };
    assign _1640 = _1637 - _1639;
    always @(posedge _366) begin
        if (_364)
            _1643 <= _1702;
        else
            _1643 <= _1640;
    end
    assign _1644 = _1643[18:18];
    assign _1645 = ~ _1644;
    assign _1647 = { _1645,
                     _1646 };
    assign _1695 = _1647 < _1694;
    assign _1709 = _1695 & _1708;
    assign _790 = g_mode == _1523;
    assign _1621 = _1582 | _790;
    assign _1620 = _1611 & _1616;
    assign _1622 = _1620 & _1621;
    assign _1710 = _1622 & _1709;
    assign _1728 = _1710 & _1727;
    assign _1730 = _1728 & _1729;
    assign _1756 = _1730 ? _1755 : _1754;
    assign _1614 = _1585[4:3];
    assign _1616 = _1614 == _1465;
    assign _1617 = ~ _1616;
    assign _1618 = _1613 | _1617;
    assign _1610 = ~ _1588;
    always @(posedge _366) begin
        if (_364)
            _1607 <= _1252;
        else
            _1607 <= _1604;
    end
    assign _1600 = _393[7:7];
    assign _1599 = _393[6:6];
    assign _1598 = _393[5:5];
    assign _1597 = _393[4:4];
    assign _1596 = _393[3:3];
    assign _1595 = _393[2:2];
    assign _1594 = _393[1:1];
    assign _1593 = _393[0:0];
    assign _6816 = _303[1:1];
    assign _6817 = ~ _6816;
    assign _6812 = _1521[4:0];
    assign _6814 = _6812 == _2892;
    assign _6809 = _1521[5:5];
    assign _6811 = _6809 == _3836;
    assign _6815 = _6811 & _6814;
    assign _6818 = _6815 & _6817;
    assign _6819 = _6818 ? _1451 : _1591;
    assign _6820 = _4079 ? _6819 : _1591;
    assign _300 = _6820;
    always @(posedge _366) begin
        if (_364)
            _1591 <= _1473;
        else
            _1591 <= _300;
    end
    assign _1592 = _1591[5:3];
    always @* begin
        case (_1592)
        0:
            _1601 <= _1593;
        1:
            _1601 <= _1594;
        2:
            _1601 <= _1595;
        3:
            _1601 <= _1596;
        4:
            _1601 <= _1597;
        5:
            _1601 <= _1598;
        6:
            _1601 <= _1599;
        default:
            _1601 <= _1600;
        endcase
    end
    always @(posedge _366) begin
        if (_364)
            _1604 <= _1252;
        else
            _1604 <= _1601;
    end
    assign _1608 = _1604 ^ _1607;
    assign _1609 = _1586 & _1608;
    assign _1611 = _1609 & _1610;
    assign _1619 = _1611 & _1618;
    assign _1759 = _1619 ? _1758 : _1756;
    assign _1588 = _1585[1:1];
    assign _1782 = _1588 ? _1781 : _1759;
    assign _6828 = _303[1:1];
    assign _6829 = ~ _6828;
    assign _6824 = _1521[4:0];
    assign _6826 = _6824 == _2886;
    assign _6821 = _1521[5:5];
    assign _6823 = _6821 == _3836;
    assign _6827 = _6823 & _6826;
    assign _6830 = _6827 & _6829;
    assign _6831 = _6830 ? _1451 : _1585;
    assign _6832 = _4079 ? _6831 : _1585;
    assign _301 = _6832;
    always @(posedge _366) begin
        if (_364)
            _1585 <= _1473;
        else
            _1585 <= _301;
    end
    assign _1586 = _1585[0:0];
    assign _1582 = g_mode == _1465;
    assign _1587 = _1582 & _1586;
    assign _1783 = _1587 & _1782;
    assign _6894 = _1783 ? _6893 : _6842;
    assign _1843 = _305 == _3591;
    assign _6896 = _1843 ? _2713 : _6894;
    assign _6530 = _305 == _3597;
    assign _6903 = _6530 ? _6902 : _6896;
    assign _3921 = _305 == _3585;
    assign _6910 = _3921 ? _6909 : _6903;
    assign _3664 = _305 == _3579;
    assign _3665 = _3664 | _2511;
    assign _6912 = _3665 ? _2713 : _6910;
    assign _302 = _6912;
    always @(posedge _366) begin
        if (_364)
            g_mode <= _2713;
        else
            g_mode <= _302;
    end
    assign _1613 = g_mode == _1464;
    assign _2434 = _1613 | _1582;
    assign _6913 = { _2434,
                     _2408 };
    assign _303 = _6913;
    assign _6921 = _303[0:0];
    assign _6922 = ~ _6921;
    assign _6917 = _1521[4:0];
    assign _6919 = _6917 == _2886;
    assign _6914 = _1521[5:5];
    assign _6916 = _6914 == _1252;
    assign _6920 = _6916 & _6919;
    assign _6923 = _6920 & _6922;
    assign _6924 = _6923 ? _1451 : _1959;
    assign _4078 = _1435 == _3591;
    assign _4079 = _1434 & _4078;
    assign _6925 = _4079 ? _6924 : _1959;
    assign _304 = _6925;
    always @(posedge _366) begin
        if (_364)
            _1959 <= _1473;
        else
            _1959 <= _304;
    end
    assign _1960 = _1959[0:0];
    assign _3865 = ~ _1960;
    assign _3866 = _1956 & _3865;
    assign _3868 = _3866 & _3867;
    assign _3870 = _3868 & _3869;
    assign _3874 = _3870 & _3873;
    assign _3875 = _3874 & _2153;
    assign _3878 = _3875 & _3877;
    assign _6939 = _3878 ? _2713 : _6937;
    assign _6991 = _2154 ? _6990 : _6939;
    assign _2214 = _305 == _3567;
    assign _6993 = _2214 ? _2713 : _6991;
    assign _5814 = _305 == _3573;
    assign _7000 = _5814 ? _6999 : _6993;
    assign _3864 = _305 == _3561;
    assign _7007 = _3864 ? _7006 : _7000;
    assign _2552 = _887[90:88];
    assign _2551 = _881[90:88];
    assign _2550 = _875[90:88];
    assign _2549 = _389[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _2549;
        1:
            f_w_tx_pin <= _2550;
        2:
            f_w_tx_pin <= _2551;
        default:
            f_w_tx_pin <= _2552;
        endcase
    end
    assign _2545 = _887[87:87];
    assign _2544 = _881[87:87];
    assign _2543 = _875[87:87];
    assign _2542 = _389[87:87];
    always @* begin
        case (f_winner)
        0:
            _2546 <= _2542;
        1:
            _2546 <= _2543;
        2:
            _2546 <= _2544;
        default:
            _2546 <= _2545;
        endcase
    end
    assign _6926 = ~ _2546;
    assign _6927 = _1381 & _6926;
    assign _6929 = _6927 ? f_w_tx_pin : _1260;
    assign _305 = _6929;
    assign _3622 = _305 == _3579;
    assign _3623 = _3622 | _2511;
    assign _7009 = _3623 ? _2713 : _7007;
    assign _306 = _7009;
    always @(posedge _366) begin
        if (_364)
            g_mode_0 <= _2713;
        else
            g_mode_0 <= _306;
    end
    assign _1956 = g_mode_0 == _1465;
    assign _1961 = _1956 & _1960;
    assign _2154 = _1961 & _2153;
    assign _2169 = _2154 & _2168;
    assign _2190 = _2169 & g_data_left;
    assign _2203 = _2190 & _2202;
    assign g_rx_push_0 = _2203 & _2208;
    always @(posedge _366) begin
        if (_364)
            _2212 <= _1252;
        else
            _2212 <= g_rx_push_0;
    end
    assign _2261 = _2212 | _2260;
    assign _3615 = _2261 & _3614;
    assign _5106 = _3615 | _3658;
    assign _7011 = _3760 == _2386;
    assign _7012 = _7011 ? _1451 : _1384;
    assign _7013 = _3758 ? _7012 : _1384;
    assign _307 = _7013;
    always @(posedge _366) begin
        if (_364)
            _1384 <= _1473;
        else
            _1384 <= _307;
    end
    assign _3616 = _1384[3:3];
    assign _5107 = _3616 & _5106;
    assign _308 = _5107;
    assign _4360 = _308 | _4359;
    assign _4362 = _4360 & _4361;
    assign _7014 = _4362 ^ _6397;
    assign _7020 = _7014 ? _7019 : _309;
    always @(posedge _366) begin
        if (_364)
            _7023 <= _2785;
        else
            _7023 <= _7020;
    end
    assign _309 = _7023;
    assign f_tx_empty = _309 == _2785;
    assign _7030 = ~ f_tx_empty;
    assign _7032 = _7030 & f_tx_head_mark;
    assign _7027 = f_a_tx_op == _1465;
    assign _3791 = _480[28:27];
    assign _887 = _388[511:400];
    assign _3789 = _887[95:94];
    assign _881 = _388[399:288];
    assign _3788 = _881[95:94];
    assign _3787 = _875[95:94];
    assign _3786 = _389[95:94];
    always @* begin
        case (f_winner)
        0:
            _3790 <= _3786;
        1:
            _3790 <= _3787;
        2:
            _3790 <= _3788;
        default:
            _3790 <= _3789;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3791 : _3790;
    assign _7025 = f_a_tx_op == _1464;
    assign _7028 = _7025 | _7027;
    assign _7029 = f_act_en & _7028;
    assign _7033 = _7029 ? _7032 : f_tx_last;
    assign _310 = _7033;
    always @(posedge _366) begin
        if (_364)
            f_tx_last <= _1252;
        else
            f_tx_last <= _310;
    end
    assign _995 = _875[62:62];
    assign _994 = _992 == _2391;
    assign _996 = _994 & _995;
    assign _997 = _996 & f_tx_last;
    assign _998 = ~ _997;
    assign _992 = _875[61:58];
    always @* begin
        case (_992)
        0:
            _999 <= _998;
        1:
            _999 <= _738;
        2:
            _999 <= _742;
        3:
            _999 <= _746;
        4:
            _999 <= f_tx_empty;
        5:
            _999 <= _750;
        6:
            _999 <= f_flag6;
        7:
            _999 <= _771;
        8:
            _999 <= _776;
        9:
            _999 <= _779;
        10:
            _999 <= _782;
        11:
            _999 <= _785;
        12:
            _999 <= _790;
        13:
            _999 <= _793;
        14:
            _999 <= _807;
        default:
            _999 <= _810;
        endcase
    end
    assign _1000 = _999 ^ _995;
    assign _987 = _875[57:42];
    assign _989 = _987 == _1249;
    assign _978 = _924[57:42];
    assign _979 = { gnd,
                    _978 };
    assign _980 = _979 + _967;
    always @(posedge _366) begin
        if (_364)
            _983 <= _1319;
        else
            _983 <= _980;
    end
    assign _984 = _983 < _923;
    assign _985 = ~ _984;
    assign _974 = _875[41:26];
    assign _976 = _974 == _1364;
    assign _967 = { _1303,
                    _966 };
    assign _925 = _924[41:26];
    assign _926 = { gnd,
                    _925 };
    assign _968 = _926 + _967;
    always @(posedge _366) begin
        if (_364)
            _971 <= _1319;
        else
            _971 <= _968;
    end
    assign _923 = { gnd,
                    _920 };
    assign _972 = _923 < _971;
    assign _973 = ~ _972;
    assign _977 = _973 | _976;
    assign _986 = _977 & _985;
    assign _7054 = { _1267,
                     _7053 };
    assign _7048 = _430 + _7144;
    assign _7044 = _430 == _1249;
    assign _7045 = ~ _7044;
    assign _7046 = f_tick & _7045;
    assign _7049 = _7046 ? _7048 : _430;
    assign _7041 = f_a_rst[2:2];
    assign _7042 = f_act_en & _7041;
    assign _7055 = _7042 ? _7054 : _7049;
    assign _7057 = _2508 ? _1364 : _7055;
    assign _311 = _7057;
    always @(posedge _366) begin
        if (_364)
            _430 <= _1364;
        else
            _430 <= _311;
    end
    assign _1228 = _1198[0:0];
    assign _1230 = _1228 ? _691 : _1260;
    assign _1225 = _1198[1:1];
    assign _1227 = _1225 ? _665 : _1260;
    assign _1231 = _1227 < _1230;
    assign _1232 = _1231 ? _1230 : _1227;
    assign _1220 = _1198[2:2];
    assign _1222 = _1220 ? _637 : _1260;
    assign _1217 = _1198[3:3];
    assign _1219 = _1217 ? _611 : _1260;
    assign _1223 = _1219 < _1222;
    assign _1224 = _1223 ? _1222 : _1219;
    assign _1233 = _1224 < _1232;
    assign _1234 = _1233 ? _1232 : _1224;
    assign _1210 = _1198[4:4];
    assign _1212 = _1210 ? _581 : _1260;
    assign _1207 = _1198[5:5];
    assign _1209 = _1207 ? _555 : _1260;
    assign _1213 = _1209 < _1212;
    assign _1214 = _1213 ? _1212 : _1209;
    assign _1202 = _1198[6:6];
    assign _1204 = _1202 ? _527 : _1260;
    assign _1197 = _457[511:400];
    assign _1198 = _1197[23:16];
    assign _1199 = _1198[7:7];
    assign _1201 = _1199 ? _501 : _1260;
    assign _1205 = _1201 < _1204;
    assign _1206 = _1205 ? _1204 : _1201;
    assign _1215 = _1206 < _1214;
    assign _1216 = _1215 ? _1214 : _1206;
    assign _1235 = _1216 < _1234;
    assign _1236 = _1235 ? _1234 : _1216;
    always @(posedge _366) begin
        if (_364)
            f_adjage3 <= _1260;
        else
            f_adjage3 <= _1236;
    end
    assign _1101 = _1071[0:0];
    assign _1103 = _1101 ? _691 : _1260;
    assign _1098 = _1071[1:1];
    assign _1100 = _1098 ? _665 : _1260;
    assign _1104 = _1100 < _1103;
    assign _1105 = _1104 ? _1103 : _1100;
    assign _1093 = _1071[2:2];
    assign _1095 = _1093 ? _637 : _1260;
    assign _1090 = _1071[3:3];
    assign _1092 = _1090 ? _611 : _1260;
    assign _1096 = _1092 < _1095;
    assign _1097 = _1096 ? _1095 : _1092;
    assign _1106 = _1097 < _1105;
    assign _1107 = _1106 ? _1105 : _1097;
    assign _1083 = _1071[4:4];
    assign _1085 = _1083 ? _581 : _1260;
    assign _1080 = _1071[5:5];
    assign _1082 = _1080 ? _555 : _1260;
    assign _1086 = _1082 < _1085;
    assign _1087 = _1086 ? _1085 : _1082;
    assign _1075 = _1071[6:6];
    assign _1077 = _1075 ? _527 : _1260;
    assign _1067 = _457[399:288];
    assign _1071 = _1067[23:16];
    assign _1072 = _1071[7:7];
    assign _1074 = _1072 ? _501 : _1260;
    assign _1078 = _1074 < _1077;
    assign _1079 = _1078 ? _1077 : _1074;
    assign _1088 = _1079 < _1087;
    assign _1089 = _1088 ? _1087 : _1079;
    assign _1108 = _1089 < _1107;
    assign _1109 = _1108 ? _1107 : _1089;
    always @(posedge _366) begin
        if (_364)
            f_adjage2 <= _1260;
        else
            f_adjage2 <= _1109;
    end
    assign _958 = _928[0:0];
    assign _960 = _958 ? _691 : _1260;
    assign _955 = _928[1:1];
    assign _957 = _955 ? _665 : _1260;
    assign _961 = _957 < _960;
    assign _962 = _961 ? _960 : _957;
    assign _950 = _928[2:2];
    assign _952 = _950 ? _637 : _1260;
    assign _947 = _928[3:3];
    assign _949 = _947 ? _611 : _1260;
    assign _953 = _949 < _952;
    assign _954 = _953 ? _952 : _949;
    assign _963 = _954 < _962;
    assign _964 = _963 ? _962 : _954;
    assign _940 = _928[4:4];
    assign _942 = _940 ? _581 : _1260;
    assign _937 = _928[5:5];
    assign _939 = _937 ? _555 : _1260;
    assign _943 = _939 < _942;
    assign _944 = _943 ? _942 : _939;
    assign _932 = _928[6:6];
    assign _934 = _932 ? _527 : _1260;
    assign _924 = _457[287:176];
    assign _928 = _924[23:16];
    assign _929 = _928[7:7];
    assign _931 = _929 ? _501 : _1260;
    assign _935 = _931 < _934;
    assign _936 = _935 ? _934 : _931;
    assign _945 = _936 < _944;
    assign _946 = _945 ? _944 : _936;
    assign _965 = _946 < _964;
    assign _966 = _965 ? _964 : _946;
    always @(posedge _366) begin
        if (_364)
            f_adjage1 <= _1260;
        else
            f_adjage1 <= _966;
    end
    assign _689 = { _2713,
                    f_tick };
    assign _686 = f_tage0 + _3561;
    assign _7059 = _373 == _1465;
    assign _7061 = _7059 ? _1260 : f_tage0;
    assign _7058 = _373 == _1464;
    assign _7062 = _7058 ? _690 : _7061;
    assign _312 = _7062;
    always @(posedge _366) begin
        if (_364)
            f_tage0 <= _1260;
        else
            f_tage0 <= _312;
    end
    assign _681 = f_tage0 == _3597;
    assign _682 = ~ _681;
    assign _676 = f_changed[0:0];
    assign _683 = _676 & _682;
    assign _684 = _683 & f_tick;
    assign _687 = _684 ? _686 : f_tage0;
    assign _673 = f_changed[0:0];
    assign _674 = ~ _673;
    assign _672 = f_chg_now[0:0];
    assign _675 = _672 & _674;
    assign _690 = _675 ? _689 : _687;
    assign _669 = f_changed_all[0:0];
    assign _670 = f_in_fetch & _669;
    assign _691 = _670 ? _690 : _1260;
    assign _667 = _462[0:0];
    assign _692 = _667 ? _691 : _1260;
    assign _663 = { _2713,
                    f_tick };
    assign _660 = f_tage1 + _3561;
    assign _7064 = _373 == _1465;
    assign _7066 = _7064 ? _1260 : f_tage1;
    assign _7063 = _373 == _1464;
    assign _7067 = _7063 ? _664 : _7066;
    assign _313 = _7067;
    always @(posedge _366) begin
        if (_364)
            f_tage1 <= _1260;
        else
            f_tage1 <= _313;
    end
    assign _655 = f_tage1 == _3597;
    assign _656 = ~ _655;
    assign _650 = f_changed[1:1];
    assign _657 = _650 & _656;
    assign _658 = _657 & f_tick;
    assign _661 = _658 ? _660 : f_tage1;
    assign _647 = f_changed[1:1];
    assign _648 = ~ _647;
    assign _646 = f_chg_now[1:1];
    assign _649 = _646 & _648;
    assign _664 = _649 ? _663 : _661;
    assign _643 = f_changed_all[1:1];
    assign _644 = f_in_fetch & _643;
    assign _665 = _644 ? _664 : _1260;
    assign _641 = _462[1:1];
    assign _666 = _641 ? _665 : _1260;
    assign _693 = _666 < _692;
    assign _694 = _693 ? _692 : _666;
    assign _635 = { _2713,
                    f_tick };
    assign _632 = f_tage2 + _3561;
    assign _7069 = _373 == _1465;
    assign _7071 = _7069 ? _1260 : f_tage2;
    assign _7068 = _373 == _1464;
    assign _7072 = _7068 ? _636 : _7071;
    assign _314 = _7072;
    always @(posedge _366) begin
        if (_364)
            f_tage2 <= _1260;
        else
            f_tage2 <= _314;
    end
    assign _627 = f_tage2 == _3597;
    assign _628 = ~ _627;
    assign _622 = f_changed[2:2];
    assign _629 = _622 & _628;
    assign _630 = _629 & f_tick;
    assign _633 = _630 ? _632 : f_tage2;
    assign _619 = f_changed[2:2];
    assign _620 = ~ _619;
    assign _618 = f_chg_now[2:2];
    assign _621 = _618 & _620;
    assign _636 = _621 ? _635 : _633;
    assign _615 = f_changed_all[2:2];
    assign _616 = f_in_fetch & _615;
    assign _637 = _616 ? _636 : _1260;
    assign _613 = _462[2:2];
    assign _638 = _613 ? _637 : _1260;
    assign _609 = { _2713,
                    f_tick };
    assign _606 = f_tage3 + _3561;
    assign _7074 = _373 == _1465;
    assign _7076 = _7074 ? _1260 : f_tage3;
    assign _7073 = _373 == _1464;
    assign _7077 = _7073 ? _610 : _7076;
    assign _315 = _7077;
    always @(posedge _366) begin
        if (_364)
            f_tage3 <= _1260;
        else
            f_tage3 <= _315;
    end
    assign _601 = f_tage3 == _3597;
    assign _602 = ~ _601;
    assign _596 = f_changed[3:3];
    assign _603 = _596 & _602;
    assign _604 = _603 & f_tick;
    assign _607 = _604 ? _606 : f_tage3;
    assign _593 = f_changed[3:3];
    assign _594 = ~ _593;
    assign _592 = f_chg_now[3:3];
    assign _595 = _592 & _594;
    assign _610 = _595 ? _609 : _607;
    assign _589 = f_changed_all[3:3];
    assign _590 = f_in_fetch & _589;
    assign _611 = _590 ? _610 : _1260;
    assign _587 = _462[3:3];
    assign _612 = _587 ? _611 : _1260;
    assign _639 = _612 < _638;
    assign _640 = _639 ? _638 : _612;
    assign _695 = _640 < _694;
    assign _696 = _695 ? _694 : _640;
    assign _579 = { _2713,
                    f_tick };
    assign _576 = f_tage4 + _3561;
    assign _7079 = _373 == _1465;
    assign _7081 = _7079 ? _1260 : f_tage4;
    assign _7078 = _373 == _1464;
    assign _7082 = _7078 ? _580 : _7081;
    assign _316 = _7082;
    always @(posedge _366) begin
        if (_364)
            f_tage4 <= _1260;
        else
            f_tage4 <= _316;
    end
    assign _571 = f_tage4 == _3597;
    assign _572 = ~ _571;
    assign _566 = f_changed[4:4];
    assign _573 = _566 & _572;
    assign _574 = _573 & f_tick;
    assign _577 = _574 ? _576 : f_tage4;
    assign _563 = f_changed[4:4];
    assign _564 = ~ _563;
    assign _562 = f_chg_now[4:4];
    assign _565 = _562 & _564;
    assign _580 = _565 ? _579 : _577;
    assign _559 = f_changed_all[4:4];
    assign _560 = f_in_fetch & _559;
    assign _581 = _560 ? _580 : _1260;
    assign _557 = _462[4:4];
    assign _582 = _557 ? _581 : _1260;
    assign _553 = { _2713,
                    f_tick };
    assign _550 = f_tage5 + _3561;
    assign _7084 = _373 == _1465;
    assign _7086 = _7084 ? _1260 : f_tage5;
    assign _7083 = _373 == _1464;
    assign _7087 = _7083 ? _554 : _7086;
    assign _317 = _7087;
    always @(posedge _366) begin
        if (_364)
            f_tage5 <= _1260;
        else
            f_tage5 <= _317;
    end
    assign _545 = f_tage5 == _3597;
    assign _546 = ~ _545;
    assign _540 = f_changed[5:5];
    assign _547 = _540 & _546;
    assign _548 = _547 & f_tick;
    assign _551 = _548 ? _550 : f_tage5;
    assign _537 = f_changed[5:5];
    assign _538 = ~ _537;
    assign _536 = f_chg_now[5:5];
    assign _539 = _536 & _538;
    assign _554 = _539 ? _553 : _551;
    assign _533 = f_changed_all[5:5];
    assign _534 = f_in_fetch & _533;
    assign _555 = _534 ? _554 : _1260;
    assign _531 = _462[5:5];
    assign _556 = _531 ? _555 : _1260;
    assign _583 = _556 < _582;
    assign _584 = _583 ? _582 : _556;
    assign _525 = { _2713,
                    f_tick };
    assign _522 = f_tage6 + _3561;
    assign _7089 = _373 == _1465;
    assign _7091 = _7089 ? _1260 : f_tage6;
    assign _7088 = _373 == _1464;
    assign _7092 = _7088 ? _526 : _7091;
    assign _318 = _7092;
    always @(posedge _366) begin
        if (_364)
            f_tage6 <= _1260;
        else
            f_tage6 <= _318;
    end
    assign _517 = f_tage6 == _3597;
    assign _518 = ~ _517;
    assign _512 = f_changed[6:6];
    assign _519 = _512 & _518;
    assign _520 = _519 & f_tick;
    assign _523 = _520 ? _522 : f_tage6;
    assign _509 = f_changed[6:6];
    assign _510 = ~ _509;
    assign _508 = f_chg_now[6:6];
    assign _511 = _508 & _510;
    assign _526 = _511 ? _525 : _523;
    assign _505 = f_changed_all[6:6];
    assign _506 = f_in_fetch & _505;
    assign _527 = _506 ? _526 : _1260;
    assign _503 = _462[6:6];
    assign _528 = _503 ? _527 : _1260;
    assign _499 = { _2713,
                    f_tick };
    assign _496 = f_tage7 + _3561;
    assign _7094 = _373 == _1465;
    assign _7096 = _7094 ? _1260 : f_tage7;
    assign _7093 = _373 == _1464;
    assign _7097 = _7093 ? _500 : _7096;
    assign _319 = _7097;
    always @(posedge _366) begin
        if (_364)
            f_tage7 <= _1260;
        else
            f_tage7 <= _319;
    end
    assign _477 = f_tage7 == _3597;
    assign _478 = ~ _477;
    assign _472 = f_changed[7:7];
    assign _479 = _472 & _478;
    assign _494 = _479 & f_tick;
    assign _497 = _494 ? _496 : f_tage7;
    assign _469 = f_changed[7:7];
    assign _470 = ~ _469;
    assign _468 = f_chg_now[7:7];
    assign _471 = _468 & _470;
    assign _500 = _471 ? _499 : _497;
    assign _465 = f_changed_all[7:7];
    assign _466 = f_in_fetch & _465;
    assign _501 = _466 ? _500 : _1260;
    assign _7100 = f_beat == _3561;
    assign _7101 = _7100 ? _339 : _387;
    assign _7098 = _373 == _1464;
    assign _7102 = _7098 ? _7101 : _387;
    assign _320 = _7102;
    always @(posedge _366) begin
        if (_364)
            _387 <= _1539;
        else
            _387 <= _320;
    end
    assign _454 = f_beat == _3561;
    assign _455 = f_in_fetch & _454;
    assign _456 = _455 ? _339 : _387;
    assign _7105 = f_beat == _3567;
    assign _7106 = _7105 ? _339 : _384;
    assign _7103 = _373 == _1464;
    assign _7107 = _7103 ? _7106 : _384;
    assign _321 = _7107;
    always @(posedge _366) begin
        if (_364)
            _384 <= _1539;
        else
            _384 <= _321;
    end
    assign _450 = f_beat == _3567;
    assign _451 = f_in_fetch & _450;
    assign _452 = _451 ? _339 : _384;
    assign _7110 = f_beat == _3573;
    assign _7111 = _7110 ? _339 : _381;
    assign _7108 = _373 == _1464;
    assign _7112 = _7108 ? _7111 : _381;
    assign _322 = _7112;
    always @(posedge _366) begin
        if (_364)
            _381 <= _1539;
        else
            _381 <= _322;
    end
    assign _446 = f_beat == _3573;
    assign _447 = f_in_fetch & _446;
    assign _448 = _447 ? _339 : _381;
    assign _442 = f_beat == _3579;
    assign _443 = f_in_fetch & _442;
    assign _444 = _443 ? _339 : _378;
    assign _457 = { _444,
                    _448,
                    _452,
                    _456 };
    assign _458 = _457[175:64];
    assign _462 = _458[23:16];
    assign _463 = _462[7:7];
    assign _502 = _463 ? _501 : _1260;
    assign _529 = _502 < _528;
    assign _530 = _529 ? _528 : _502;
    assign _585 = _530 < _584;
    assign _586 = _585 ? _584 : _530;
    assign _697 = _586 < _696;
    assign _698 = _697 ? _696 : _586;
    always @(posedge _366) begin
        if (_364)
            f_adjage0 <= _1260;
        else
            f_adjage0 <= _698;
    end
    always @* begin
        case (f_winner)
        0:
            _7051 <= f_adjage0;
        1:
            _7051 <= f_adjage1;
        2:
            _7051 <= f_adjage2;
        default:
            _7051 <= f_adjage3;
        endcase
    end
    assign _7053 = f_entry_now ? _1260 : _7051;
    assign _7127 = { _1267,
                     _7053 };
    assign _7124 = _427 + _7144;
    assign _7120 = _427 == _1249;
    assign _7121 = ~ _7120;
    assign _491 = 9'b111111111;
    assign _492 = _484 == _491;
    assign _489 = 6'b111111;
    assign _488 = _484[5:0];
    assign _490 = _488 == _489;
    assign _7113 = 9'b000000001;
    assign _7114 = _484 + _7113;
    assign _7116 = _2508 ? _4551 : _7114;
    assign _323 = _7116;
    always @(posedge _366) begin
        if (_364)
            _484 <= _4551;
        else
            _484 <= _323;
    end
    assign _485 = _484[2:0];
    assign _487 = _485 == _3597;
    assign _481 = _480[63:62];
    always @* begin
        case (_481)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _487;
        2:
            f_tick <= _490;
        default:
            f_tick <= _492;
        endcase
    end
    assign _7122 = f_tick & _7121;
    assign _7125 = _7122 ? _7124 : _427;
    assign _7117 = f_a_rst[1:1];
    assign _7118 = f_act_en & _7117;
    assign _7128 = _7118 ? _7127 : _7125;
    assign _7130 = _2508 ? _1364 : _7128;
    assign _324 = _7130;
    always @(posedge _366) begin
        if (_364)
            _427 <= _1364;
        else
            _427 <= _324;
    end
    assign _919 = _875[25:24];
    always @* begin
        case (_919)
        0:
            _920 <= f_clk0;
        1:
            _920 <= _427;
        2:
            _920 <= _430;
        default:
            _920 <= _430;
        endcase
    end
    assign _922 = _920 == _1249;
    assign _990 = _922 ? _989 : _986;
    always @(posedge _366) begin
        if (_364)
            _412 <= _1473;
        else
            _412 <= _396;
    end
    assign f_chg_now = _396 ^ _412;
    assign _7132 = _373 == _1465;
    assign _7134 = _7132 ? _1473 : f_changed;
    assign _7131 = _373 == _1464;
    assign _7135 = _7131 ? f_changed_all : _7134;
    assign _7137 = _2508 ? _1473 : _7135;
    assign _325 = _7137;
    always @(posedge _366) begin
        if (_364)
            f_changed <= _1473;
        else
            f_changed <= _325;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _913 = f_changed_all & f_chgmask1;
    assign _915 = _913 == _1473;
    assign _916 = ~ _915;
    assign f_chgmask1 = _875[23:16];
    assign _912 = f_chgmask1 == _1473;
    assign _917 = _912 | _916;
    assign _906 = _875[7:0];
    assign _904 = _875[15:8];
    assign _327 = pins_in;
    always @(posedge _366) begin
        if (_364)
            _393 <= _1473;
        else
            _393 <= _327;
    end
    always @(posedge _366) begin
        if (_364)
            _396 <= _1473;
        else
            _396 <= _393;
    end
    assign _905 = _396 ^ _904;
    assign _907 = _905 & _906;
    assign _909 = _907 == _1473;
    assign _875 = _388[287:176];
    assign f_valid1 = _875[111:111];
    assign _910 = f_valid1 & _909;
    assign _918 = _910 & _917;
    assign _991 = _918 & _990;
    assign _1001 = _991 & _1000;
    assign _1040 = _1001 & _1039;
    assign _1041 = f_in_eval & _1040;
    assign _1045 = _1041 & _1044;
    assign f_fire1 = _1045 & _902;
    assign _1194 = f_fire1 ? _1464 : _1192;
    assign f_winner = f_fire0 ? _2713 : _1194;
    always @* begin
        case (f_winner)
        0:
            _7038 <= _7034;
        1:
            _7038 <= _7035;
        2:
            _7038 <= _7036;
        default:
            _7038 <= _7037;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7039 : _7038;
    assign _7138 = f_a_rst[0:0];
    assign _2513 = f_beat == _3579;
    assign f_in_fetch = _373 == _1464;
    assign f_entry_now = f_in_fetch & _2513;
    assign f_act_en = f_entry_now | _1381;
    assign _7139 = f_act_en & _7138;
    assign _7149 = _7139 ? _7148 : _7146;
    assign _7151 = _2508 ? _1364 : _7149;
    assign _328 = _7151;
    always @(posedge _366) begin
        if (_364)
            f_clk0 <= _1364;
        else
            f_clk0 <= _328;
    end
    assign _2749 = _480[33:32];
    always @* begin
        case (_2749)
        0:
            _2750 <= f_clk0;
        1:
            _2750 <= _427;
        2:
            _2750 <= _430;
        default:
            _2750 <= _430;
        endcase
    end
    assign _2748 = _480[49:34];
    assign _2751 = _2748 < _2750;
    assign _480 = _388[63:0];
    assign _2746 = _480[31:31];
    assign _2744 = ~ _1381;
    assign _2745 = f_in_eval & _2744;
    assign _2747 = _2745 & _2746;
    assign _2752 = _2747 & _2751;
    assign _2757 = _2752 & _2756;
    assign _2779 = _2757 | f_unexp_now;
    assign f_viol_now = _2779 | f_amb_now;
    assign _7157 = f_viol_now ? _7156 : f_beat;
    assign _7160 = _1381 ? _7159 : _7157;
    assign _7153 = _373 == _1465;
    assign _7161 = _7153 ? _7160 : f_beat;
    assign _7152 = _373 == _1464;
    assign _7164 = _7152 ? _7163 : _7161;
    assign _7166 = _2508 ? _1260 : _7164;
    assign _329 = _7166;
    always @(posedge _366) begin
        if (_364)
            f_beat <= _1260;
        else
            f_beat <= _329;
    end
    assign _7169 = f_beat == _3579;
    assign _7170 = _7169 ? _339 : _378;
    assign _7167 = _373 == _1464;
    assign _7171 = _7167 ? _7170 : _378;
    assign _330 = _7171;
    always @(posedge _366) begin
        if (_364)
            _378 <= _1539;
        else
            _378 <= _330;
    end
    assign _388 = { _378,
                    _381,
                    _384,
                    _387 };
    assign _389 = _388[175:64];
    assign f_valid0 = _389[111:111];
    assign _403 = f_valid0 & _402;
    assign _420 = _403 & _419;
    assign _723 = _420 & _722;
    assign _813 = _723 & _812;
    assign _860 = _813 & _859;
    assign f_in_eval = _373 == _1465;
    assign _861 = f_in_eval & _860;
    assign _870 = _861 & _869;
    assign f_fire0 = _870 & _902;
    assign _1280 = f_fire0 | f_fire1;
    assign _1281 = _1280 | f_fire2;
    assign _1381 = _1281 | f_fire3;
    assign _7435 = _1381 ? _7434 : _7432;
    assign _7420 = _373 == _1523;
    assign _7422 = _7420 ? _2713 : _373;
    assign _7418 = _373 == _1465;
    assign _7436 = _7418 ? _7435 : _7422;
    assign _7417 = _373 == _1464;
    assign _7439 = _7417 ? _7438 : _7436;
    assign _7174 = _1451[1:1];
    assign _7173 = _3760 == _2391;
    assign _7175 = _7173 ? _7174 : _1252;
    assign _7176 = _3758 ? _7175 : _1252;
    assign _331 = _7176;
    always @(posedge _366) begin
        if (_364)
            _2511 <= _1252;
        else
            _2511 <= _331;
    end
    assign _7441 = _2511 ? _2713 : _7439;
    assign _7179 = _1451[5:0];
    assign _7178 = _3760 == _2376;
    assign _7180 = _7178 ? _7179 : _2504;
    assign _7181 = _3758 ? _7180 : _2504;
    assign _332 = _7181;
    always @(posedge _366) begin
        if (_364)
            _2504 <= _2785;
        else
            _2504 <= _332;
    end
    assign _2505 = { gnd,
                     _2504 };
    assign _2506 = _2505 < _1563;
    assign _7184 = _1451[5:0];
    assign _7183 = _3760 == _2381;
    assign _7185 = _7183 ? _7184 : _2499;
    assign _7186 = _3758 ? _7185 : _2499;
    assign _333 = _7186;
    always @(posedge _366) begin
        if (_364)
            _2499 <= _2785;
        else
            _2499 <= _333;
    end
    assign gnd = 1'b0;
    assign _2500 = { gnd,
                     _2499 };
    assign _2501 = _2500 < _1563;
    assign _2507 = _2501 & _2506;
    assign _7193 = _7192 ? _1451 : _7189;
    assign _7194 = _3847 ? _7193 : _7189;
    assign _334 = _7194;
    always @(posedge _366) begin
        if (_364)
            _7189 <= _1473;
        else
            _7189 <= _334;
    end
    assign _7201 = _7200 ? _1451 : _7197;
    assign _7202 = _3847 ? _7201 : _7197;
    assign _335 = _7202;
    always @(posedge _366) begin
        if (_364)
            _7197 <= _1473;
        else
            _7197 <= _335;
    end
    assign _7209 = _7208 ? _1451 : _7205;
    assign _7210 = _3847 ? _7209 : _7205;
    assign _336 = _7210;
    always @(posedge _366) begin
        if (_364)
            _7205 <= _1473;
        else
            _7205 <= _336;
    end
    assign _7217 = _7216 ? _1451 : _7213;
    assign _7218 = _3847 ? _7217 : _7213;
    assign _337 = _7218;
    always @(posedge _366) begin
        if (_364)
            _7213 <= _1473;
        else
            _7213 <= _337;
    end
    assign _7406 = { _7213,
                     _7205,
                     _7197,
                     _7189 };
    assign _7404 = 32'b11111111111111111111111111111111;
    assign _7333 = 32'b11101101101110001000001100100000;
    assign _7331 = _7325[31:1];
    assign _7332 = { _1252,
                     _7331 };
    assign _7334 = _7332 ^ _7333;
    assign _7328 = _7325[31:1];
    assign _7329 = { _1252,
                     _7328 };
    assign _7321 = _7315[31:1];
    assign _7322 = { _1252,
                     _7321 };
    assign _7324 = _7322 ^ _7333;
    assign _7318 = _7315[31:1];
    assign _7319 = { _1252,
                     _7318 };
    assign _7311 = _7305[31:1];
    assign _7312 = { _1252,
                     _7311 };
    assign _7314 = _7312 ^ _7333;
    assign _7308 = _7305[31:1];
    assign _7309 = { _1252,
                     _7308 };
    assign _7301 = _7295[31:1];
    assign _7302 = { _1252,
                     _7301 };
    assign _7304 = _7302 ^ _7333;
    assign _7298 = _7295[31:1];
    assign _7299 = { _1252,
                     _7298 };
    assign _7291 = _7285[31:1];
    assign _7292 = { _1252,
                     _7291 };
    assign _7294 = _7292 ^ _7333;
    assign _7288 = _7285[31:1];
    assign _7289 = { _1252,
                     _7288 };
    assign _7281 = _7275[31:1];
    assign _7282 = { _1252,
                     _7281 };
    assign _7284 = _7282 ^ _7333;
    assign _7278 = _7275[31:1];
    assign _7279 = { _1252,
                     _7278 };
    assign _7271 = _7265[31:1];
    assign _7272 = { _1252,
                     _7271 };
    assign _7274 = _7272 ^ _7333;
    assign _7268 = _7265[31:1];
    assign _7269 = { _1252,
                     _7268 };
    assign _7261 = _7255[31:1];
    assign _7262 = { _1252,
                     _7261 };
    assign _7264 = _7262 ^ _7333;
    assign _7258 = _7255[31:1];
    assign _7259 = { _1252,
                     _7258 };
    assign _7252 = _339[127:120];
    assign _7251 = _339[119:112];
    assign _7250 = _339[111:104];
    assign _7249 = _339[103:96];
    assign _7248 = _339[95:88];
    assign _7247 = _339[87:80];
    assign _7246 = _339[79:72];
    assign _7245 = _339[71:64];
    assign _7244 = _339[63:56];
    assign _7243 = _339[55:48];
    assign _7242 = _339[47:40];
    assign _7241 = _339[39:32];
    assign _7240 = _339[31:24];
    assign _7239 = _339[23:16];
    assign _7238 = _339[15:8];
    assign _339 = ram_rec_rdata;
    assign _7237 = _339[7:0];
    assign _7234 = 13'b0000000000001;
    assign _7235 = f_sw_cnt - _7234;
    assign _7236 = _7235[3:0];
    always @* begin
        case (_7236)
        0:
            _7253 <= _7237;
        1:
            _7253 <= _7238;
        2:
            _7253 <= _7239;
        3:
            _7253 <= _7240;
        4:
            _7253 <= _7241;
        5:
            _7253 <= _7242;
        6:
            _7253 <= _7243;
        7:
            _7253 <= _7244;
        8:
            _7253 <= _7245;
        9:
            _7253 <= _7246;
        10:
            _7253 <= _7247;
        11:
            _7253 <= _7248;
        12:
            _7253 <= _7249;
        13:
            _7253 <= _7250;
        14:
            _7253 <= _7251;
        default:
            _7253 <= _7252;
        endcase
    end
    assign _7254 = { _3984,
                     _7253 };
    assign _7231 = f_sw_cnt == _1267;
    assign _7232 = ~ _7231;
    assign _7336 = _7232 ? _7335 : _7229;
    assign _7229 = _7224 ? _7404 : _7227;
    assign _7337 = f_sweeping ? _7336 : _7229;
    assign _340 = _7337;
    always @(posedge _366) begin
        if (_364)
            _7227 <= _7404;
        else
            _7227 <= _340;
    end
    assign _7255 = _7227 ^ _7254;
    assign _7256 = _7255[0:0];
    assign _7265 = _7256 ? _7264 : _7259;
    assign _7266 = _7265[0:0];
    assign _7275 = _7266 ? _7274 : _7269;
    assign _7276 = _7275[0:0];
    assign _7285 = _7276 ? _7284 : _7279;
    assign _7286 = _7285[0:0];
    assign _7295 = _7286 ? _7294 : _7289;
    assign _7296 = _7295[0:0];
    assign _7305 = _7296 ? _7304 : _7299;
    assign _7306 = _7305[0:0];
    assign _7315 = _7306 ? _7314 : _7309;
    assign _7316 = _7315[0:0];
    assign _7325 = _7316 ? _7324 : _7319;
    assign _7326 = _7325[0:0];
    assign _7335 = _7326 ? _7334 : _7329;
    assign _7405 = _7335 ^ _7404;
    assign f_sw_match = _7405 == _7406;
    assign _7408 = f_sw_last ? f_sw_match : _7403;
    assign _7410 = _7391 ? _1252 : _7408;
    assign _1908 = ~ f_sweeping;
    assign _1907 = _1906 & _1501;
    assign f_store_we = _1907 & _1908;
    assign _7398 = f_store_we | _7388;
    assign _7399 = _7398 | f_spec_we;
    assign _7401 = _7399 ? _1252 : f_image_valid;
    assign _7403 = _7224 ? _1252 : _7401;
    assign _1562 = 7'b1000000;
    assign _7350 = _1562 < _7340;
    assign _7344 = _1451[6:0];
    assign _7345 = _7343 ? _7344 : _7340;
    assign _7346 = _3847 ? _7345 : _7340;
    assign _341 = _7346;
    always @(posedge _366) begin
        if (_364)
            _7340 <= _1460;
        else
            _7340 <= _341;
    end
    assign _7348 = _7340 == _1460;
    assign _7351 = _7348 | _7350;
    assign _7353 = _7351 ? _1562 : _7340;
    assign _7354 = f_spec_we ? _7353 : _1563;
    assign _342 = _7354;
    always @(posedge _366) begin
        if (_364)
            _1563 <= _1562;
        else
            _1563 <= _342;
    end
    assign _1565 = { _1563,
                     _2785 };
    assign _7358 = f_sw_cnt + _7234;
    assign _7356 = _7224 ? _1267 : f_sw_cnt;
    assign _7359 = f_sweeping ? _7358 : _7356;
    assign _343 = _7359;
    always @(posedge _366) begin
        if (_364)
            f_sw_cnt <= _1267;
        else
            f_sw_cnt <= _343;
    end
    assign f_sw_last = f_sw_cnt == _1565;
    assign _7394 = f_sw_last ? _1252 : _7384;
    assign _7341 = _1521[3:0];
    assign _7343 = _7341 == _2321;
    assign _7362 = _7343 ? _3836 : _1252;
    assign _7363 = _3847 ? _7362 : _1252;
    assign _344 = _7363;
    always @(posedge _366) begin
        if (_364)
            _4004 <= _1252;
        else
            _4004 <= _344;
    end
    assign f_spec_we = _4004 & _1501;
    assign _7190 = _1521[3:0];
    assign _7192 = _7190 == _2351;
    assign _7366 = _7192 ? _3836 : _1252;
    assign _7198 = _1521[3:0];
    assign _7200 = _7198 == _2346;
    assign _7368 = _7200 ? _3836 : _7366;
    assign _7206 = _1521[3:0];
    assign _7208 = _7206 == _2341;
    assign _7370 = _7208 ? _3836 : _7368;
    assign _7214 = _1521[3:0];
    assign _7216 = _7214 == _2336;
    assign _7372 = _7216 ? _3836 : _7370;
    assign _3846 = _1521[4:4];
    assign _3843 = _1521[5:5];
    assign _3844 = ~ _3843;
    assign _3841 = _1435 == _1260;
    assign _3842 = _1434 & _3841;
    assign _3845 = _3842 & _3844;
    assign _3847 = _3845 & _3846;
    assign _7373 = _3847 ? _7372 : _1252;
    assign _345 = _7373;
    always @(posedge _366) begin
        if (_364)
            _7388 <= _1252;
        else
            _7388 <= _345;
    end
    assign _2467 = _1521[3:0];
    assign _2469 = _2467 == _2315;
    assign _7376 = _2469 ? _3836 : _1252;
    assign _1536 = _1435 == _3561;
    assign _1537 = _1434 & _1536;
    assign _7377 = _1537 ? _7376 : _1252;
    assign _346 = _7377;
    always @(posedge _366) begin
        if (_364)
            _1906 <= _1252;
        else
            _1906 <= _346;
    end
    assign _7385 = _2492 | _1906;
    assign _7389 = _7385 | _7388;
    assign _7390 = _7389 | f_spec_we;
    assign _7391 = f_sweeping & _7390;
    assign _7396 = _7391 ? _1252 : _7394;
    assign _7223 = ~ f_sweeping;
    assign _7380 = _1451[4:4];
    assign _7379 = _3760 == _2391;
    assign _7381 = _7379 ? _7380 : _1252;
    assign _7382 = _3758 ? _7381 : _1252;
    assign _347 = _7382;
    always @(posedge _366) begin
        if (_364)
            _7221 <= _1252;
        else
            _7221 <= _347;
    end
    assign _7222 = _7221 & _1501;
    assign _7224 = _7222 & _7223;
    assign _7384 = _7224 ? _3836 : f_sweeping;
    assign _7397 = f_sweeping ? _7396 : _7384;
    assign _348 = _7397;
    always @(posedge _366) begin
        if (_364)
            f_sweeping <= _1252;
        else
            f_sweeping <= _348;
    end
    assign _7411 = f_sweeping ? _7410 : _7403;
    assign _349 = _7411;
    always @(posedge _366) begin
        if (_364)
            f_image_valid <= _1252;
        else
            f_image_valid <= _349;
    end
    assign _7414 = _1451[0:0];
    assign _3760 = _1521[3:0];
    assign _7413 = _3760 == _2391;
    assign _7415 = _7413 ? _7414 : _1252;
    assign _3756 = _1521[4:4];
    assign _3757 = ~ _3756;
    assign _3753 = _1521[5:5];
    assign _3754 = ~ _3753;
    assign _3751 = _1435 == _1260;
    assign _1433 = ~ _1432;
    assign _1428 = _1422 & _1427;
    assign _1434 = _1428 & _1433;
    assign _3752 = _1434 & _3751;
    assign _3755 = _3752 & _3754;
    assign _3758 = _3755 & _3757;
    assign _7416 = _3758 ? _7415 : _1252;
    assign _350 = _7416;
    always @(posedge _366) begin
        if (_364)
            _2492 <= _1252;
        else
            _2492 <= _350;
    end
    assign _2496 = _2492 & f_image_valid;
    assign _2508 = _2496 & _2507;
    assign _7443 = _2508 ? _1464 : _7441;
    assign _351 = _7443;
    always @(posedge _366) begin
        if (_364)
            _373 <= _2713;
        else
            _373 <= _351;
    end
    assign _1501 = _373 == _2713;
    assign _2739 = ~ _1501;
    assign _352 = _2739;
    assign _7507 = { _352,
                     _122,
                     _120,
                     _113,
                     _7505,
                     _7506,
                     _110,
                     _109 };
    assign _7504 = _1521[3:0];
    always @* begin
        case (_7504)
        0:
            _7521 <= _7507;
        1:
            _7521 <= _1384;
        2:
            _7521 <= _7509;
        3:
            _7521 <= _7511;
        4:
            _7521 <= _2598;
        5:
            _7521 <= _769;
        6:
            _7521 <= _7512;
        7:
            _7521 <= _7514;
        8:
            _7521 <= _7515;
        9:
            _7521 <= _7516;
        10:
            _7521 <= _7517;
        11:
            _7521 <= _7518;
        12:
            _7521 <= _7519;
        13:
            _7521 <= _7520;
        14:
            _7521 <= _5147;
        default:
            _7521 <= _5140;
        endcase
    end
    assign _7503 = _1521[4:4];
    assign _7539 = _7503 ? _7538 : _7521;
    assign _7462 = _1521[15:3];
    assign _7464 = { _7462,
                     _1260 };
    assign _7461 = _1521 + _7144;
    assign _7456 = _1521[2:0];
    assign _7458 = _7456 == _3585;
    assign _7455 = _1435 == _3573;
    assign _7459 = _7455 & _7458;
    assign _7465 = _7459 ? _7464 : _7461;
    assign _7451 = _1521[15:8];
    assign _7452 = { _7451,
                     _1451 };
    assign _7448 = _1521[7:0];
    assign _7449 = { _1451,
                     _7448 };
    assign _7447 = _1425 == _1464;
    assign _7450 = _7447 ? _7449 : _1521;
    assign _7445 = _1425 == _1465;
    assign _7453 = _7445 ? _7452 : _7450;
    assign _7466 = _1427 ? _7465 : _7453;
    assign _7467 = _1422 ? _7466 : _1521;
    assign _353 = _7467;
    always @(posedge _366) begin
        if (_364)
            _1521 <= _1364;
        else
            _1521 <= _353;
    end
    assign _7502 = _1521[5:5];
    assign _7560 = _7502 ? _7559 : _7539;
    assign _1435 = _1431[2:0];
    always @* begin
        case (_1435)
        0:
            _7584 <= _7560;
        1:
            _7584 <= _1473;
        2:
            _7584 <= _7567;
        3:
            _7584 <= _7577;
        4:
            _7584 <= _1473;
        5:
            _7584 <= _7580;
        6:
            _7584 <= _1473;
        default:
            _7584 <= _7583;
        endcase
    end
    assign _355 = mosi;
    always @(posedge _366) begin
        if (_364)
            _1447 <= _1252;
        else
            _1447 <= _355;
    end
    always @(posedge _366) begin
        if (_364)
            _1450 <= _1252;
        else
            _1450 <= _1447;
    end
    assign _7468 = _1451[6:0];
    assign _7469 = _1416 ? _7468 : _1444;
    assign _356 = _7469;
    always @(posedge _366) begin
        if (_364)
            _1444 <= _1460;
        else
            _1444 <= _356;
    end
    assign _1451 = { _1444,
                     _1450 };
    assign _7475 = _1425 == _2713;
    assign _7476 = _7475 ? _1451 : _1431;
    assign _7477 = _1422 ? _7476 : _1431;
    assign _7479 = _7473 ? _1473 : _7477;
    assign _357 = _7479;
    always @(posedge _366) begin
        if (_364)
            _1431 <= _1473;
        else
            _1431 <= _357;
    end
    assign _1432 = _1431[7:7];
    assign _7484 = _1425 + _1464;
    assign _7481 = _1425 == _1523;
    assign _7482 = ~ _7481;
    assign _7485 = _7482 ? _7484 : _1425;
    assign _1421 = _1419 == _3597;
    assign _1422 = _1416 & _1421;
    assign _7486 = _1422 ? _7485 : _1425;
    assign _7488 = _7473 ? _2713 : _7486;
    assign _358 = _7488;
    always @(posedge _366) begin
        if (_364)
            _1425 <= _2713;
        else
            _1425 <= _358;
    end
    assign _1427 = _1425 == _1523;
    assign _7500 = _1427 & _1432;
    assign _7585 = _7500 ? _7584 : _1473;
    assign _7497 = _7496[6:0];
    assign _7499 = { _7497,
                     _1252 };
    assign _7490 = _1419 + _3561;
    assign _1415 = ~ _1414;
    assign _1411 = _1404 & _1410;
    assign _1416 = _1411 & _1415;
    assign _7491 = _1416 ? _7490 : _1419;
    assign _7493 = _7473 ? _1260 : _7491;
    assign _359 = _7493;
    always @(posedge _366) begin
        if (_364)
            _1419 <= _1260;
        else
            _1419 <= _359;
    end
    assign _3987 = _1419 == _1260;
    assign _7586 = _3987 ? _7585 : _7499;
    always @(posedge _366) begin
        if (_364)
            _1414 <= _1252;
        else
            _1414 <= _1410;
    end
    assign _361 = sck;
    always @(posedge _366) begin
        if (_364)
            _1407 <= _1252;
        else
            _1407 <= _361;
    end
    always @(posedge _366) begin
        if (_364)
            _1410 <= _1252;
        else
            _1410 <= _1407;
    end
    assign _3980 = ~ _1410;
    assign _3981 = _1404 & _3980;
    assign _3982 = _3981 & _1414;
    assign _7587 = _3982 ? _7586 : _7496;
    assign _7472 = ~ _1403;
    always @(posedge _366) begin
        if (_364)
            _7471 <= vdd;
        else
            _7471 <= _1403;
    end
    assign _7473 = _7471 & _7472;
    assign _7591 = _7473 ? _7590 : _7587;
    assign _362 = _7591;
    always @(posedge _366) begin
        if (_364)
            _7496 <= _1473;
        else
            _7496 <= _362;
    end
    assign _7592 = _7496[7:7];
    assign vdd = 1'b1;
    assign _364 = clear;
    assign _366 = clock;
    assign _368 = cs_n;
    always @(posedge _366) begin
        if (_364)
            _1401 <= vdd;
        else
            _1401 <= _368;
    end
    always @(posedge _366) begin
        if (_364)
            _1403 <= vdd;
        else
            _1403 <= _1401;
    end
    assign _1404 = ~ _1403;
    assign _7593 = _1404 & _7592;
    assign miso = _7593;
    assign irq = _2812;
    assign viol = _2783;
    assign entry = f_in_fetch;
    assign dbg = _2778;
    assign pins_out = _2726;
    assign pins_oe = _2691;
    assign ram_rec_addr = _2489;
    assign ram_rec_re = _2463;
    assign ram_rec_we = _2397;
    assign ram_rec_wdata = _2396;
    assign ram_cov_addr = _1534;
    assign ram_cov_re = _1515;
    assign ram_cov_we = _1512;
    assign ram_cov_wdata = _1496;

endmodule
