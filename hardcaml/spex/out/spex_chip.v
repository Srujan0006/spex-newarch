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

    wire [11:0] _1465;
    wire _1462;
    wire _1463;
    wire [11:0] _1464;
    wire _1466;
    wire [11:0] _1467;
    wire [11:0] _1468;
    wire [11:0] _1454;
    wire [11:0] _1247;
    wire [11:0] _1244;
    wire [12:0] _1241;
    wire [9:0] _1238;
    wire [12:0] _1239;
    wire [12:0] _1240;
    wire [2:0] _1234;
    reg [2:0] _1214;
    wire [2:0] _1;
    reg [2:0] _1235;
    wire [12:0] _1236;
    wire [12:0] _1221;
    wire [12:0] _1220;
    wire [15:0] _1215;
    wire _1219;
    wire [12:0] _1222;
    wire [12:0] _2;
    reg [12:0] _1231;
    wire _1237;
    wire [12:0] _1242;
    wire [12:0] _1228;
    wire _1243;
    wire [11:0] _1246;
    wire _1226;
    wire [15:0] _1223;
    wire _1224;
    wire _3;
    reg _1227;
    wire [11:0] _1248;
    wire [11:0] _4;
    reg [11:0] _1455;
    wire [11:0] _1251;
    reg [1:0] _1217;
    reg [15:0] _1218;
    wire [15:0] _1249;
    wire _1250;
    wire [11:0] _1253;
    wire [11:0] _5;
    reg [11:0] _1452;
    wire _1456;
    wire _1457;
    wire [11:0] _1458;
    wire [11:0] _1449;
    wire _1459;
    wire [11:0] _1460;
    wire [7:0] _1447;
    wire _1448;
    wire [11:0] _1461;
    wire [7:0] _1445;
    wire [7:0] _1444;
    wire [1:0] _1439;
    wire [1:0] _1438;
    wire _1372;
    wire _1364;
    wire _1373;
    wire _6;
    reg _1437;
    wire [1:0] _1440;
    wire [6:0] _1434;
    wire [8:0] _1441;
    wire [7:0] _1432;
    wire [8:0] _1433;
    wire [8:0] _1442;
    wire _1443;
    wire [7:0] _1446;
    wire [31:0] _1469;
    wire [31:0] _1414;
    wire [23:0] _1426;
    wire [31:0] _1427;
    wire [31:0] _1428;
    wire [31:0] _7;
    reg [31:0] _1415;
    wire [31:0] _1470;
    wire _1486;
    wire _1484;
    wire _1479;
    wire _1477;
    wire _1476;
    wire _1478;
    wire _1480;
    wire f_host_cov_we;
    wire _1488;
    wire _1487;
    wire _1489;
    wire [7:0] _11;
    reg [7:0] _1507;
    wire [7:0] _1499;
    wire [7:0] _1500;
    wire [7:0] _1501;
    wire [7:0] _12;
    reg [7:0] _1492;
    wire [7:0] _1502;
    wire [7:0] _1503;
    wire [7:0] _1504;
    wire [7:0] _1508;
    wire [127:0] _1513;
    wire [119:0] _1515;
    wire [127:0] _1516;
    wire [127:0] _1517;
    wire [127:0] _14;
    reg [127:0] _1514;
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
    wire [7:0] _2356;
    wire [3:0] _2354;
    wire [3:0] _2353;
    wire _2355;
    wire [7:0] _2357;
    wire [7:0] _2351;
    wire [3:0] _2349;
    wire [3:0] _2348;
    wire _2350;
    wire [7:0] _2352;
    wire [7:0] _2346;
    wire [3:0] _2344;
    wire [3:0] _2343;
    wire _2345;
    wire [7:0] _2347;
    wire [7:0] _2341;
    wire [3:0] _2339;
    wire [3:0] _2338;
    wire _2340;
    wire [7:0] _2342;
    wire [7:0] _1524;
    wire [7:0] _15;
    reg [7:0] _1523;
    wire [7:0] _1551;
    wire [7:0] _16;
    reg [7:0] _1550;
    wire [7:0] _1947;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2321;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2336;
    wire [7:0] _2335;
    wire [3:0] _2333;
    wire [3:0] _2332;
    wire _2334;
    wire [7:0] _2337;
    wire [127:0] _2413;
    wire [127:0] _2414;
    wire _2415;
    wire _2469;
    wire _2480;
    wire _2416;
    wire _2481;
    wire [1:0] _2505;
    wire [7:0] _2506;
    wire [7:0] _2503;
    wire [7:0] _2488;
    wire [7:0] _2489;
    wire [7:0] _2490;
    wire [7:0] _22;
    reg [7:0] _2484;
    wire [7:0] _2498;
    wire [7:0] _2499;
    wire [7:0] _2504;
    wire [7:0] _2507;
    wire [7:0] _2691;
    wire [7:0] _2692;
    wire [7:0] _2555;
    wire [7:0] _2553;
    wire [7:0] _2552;
    wire [7:0] _2551;
    wire [7:0] _2550;
    reg [7:0] _2554;
    wire [7:0] _2556;
    wire [7:0] _2557;
    wire [7:0] _2548;
    wire [7:0] _2549;
    wire [7:0] _2558;
    wire [7:0] _2592;
    wire [7:0] _2593;
    wire [7:0] _2595;
    wire [7:0] _2597;
    wire [7:0] _24;
    reg [7:0] f_poe;
    wire [7:0] _2693;
    wire [7:0] _2718;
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
    wire _2658;
    wire _2659;
    wire _2657;
    wire _2656;
    wire _2655;
    wire [2:0] _2654;
    reg _2662;
    wire _2652;
    wire _2651;
    wire _2649;
    wire _2650;
    wire _2648;
    wire _2647;
    wire _2646;
    wire [2:0] _2645;
    reg _2653;
    wire _2643;
    wire _2642;
    wire _2640;
    wire _2641;
    wire _2639;
    wire _2638;
    wire _2637;
    wire [2:0] _2636;
    reg _2644;
    wire _2634;
    wire _2633;
    wire _2631;
    wire _2632;
    wire _2630;
    wire _2629;
    wire _2628;
    wire [2:0] _2627;
    reg _2635;
    wire _2625;
    wire _2624;
    wire _2620;
    wire _2621;
    wire _2619;
    wire _2618;
    wire [2:0] _2710;
    wire _2707;
    wire [1:0] _2708;
    wire [3:0] _2709;
    wire [6:0] _2711;
    wire [7:0] _2712;
    wire [7:0] _2713;
    wire _2589;
    wire _2588;
    wire _2587;
    wire _2585;
    wire _2586;
    wire _2583;
    wire _2584;
    wire _2580;
    wire _2581;
    wire _2582;
    wire _2577;
    wire _2578;
    wire _2579;
    wire _2574;
    wire _2573;
    wire _2575;
    wire _2572;
    wire _2576;
    wire [7:0] _2590;
    wire _2559;
    wire _2565;
    wire [7:0] _2591;
    wire [7:0] _2705;
    wire [7:0] _2701;
    wire [7:0] _2699;
    wire [7:0] _2698;
    wire [7:0] _2697;
    wire [7:0] _2696;
    reg [7:0] _2700;
    wire [7:0] _2702;
    wire [7:0] _2703;
    wire [7:0] _2546;
    wire [7:0] _2544;
    wire [7:0] _2543;
    wire [7:0] _2542;
    wire [7:0] _2541;
    reg [7:0] _2545;
    wire [7:0] _2547;
    wire [7:0] _2694;
    wire [7:0] _2695;
    wire [7:0] _2704;
    wire [7:0] _2706;
    wire [7:0] _2714;
    wire [1:0] _2534;
    wire _2535;
    wire _2536;
    wire _2537;
    wire [7:0] _2715;
    wire [7:0] _2717;
    wire [7:0] _26;
    reg [7:0] f_pout;
    wire _2615;
    wire [23:0] _2610;
    wire [2:0] _2611;
    reg _2626;
    wire [7:0] _2690;
    wire [7:0] _2719;
    reg [1:0] _2763;
    wire [3:0] _2770;
    reg _2729;
    wire [3:0] _2736;
    reg [1:0] _2725;
    wire [1:0] _2722;
    wire [3:0] _2726;
    wire [3:0] _2721;
    wire [1:0] _2720;
    reg [3:0] _2771;
    reg _2776;
    wire _7178;
    wire _7177;
    wire [7:0] _7179;
    wire [7:0] _2832;
    wire [7:0] _32;
    reg [7:0] _2811;
    wire [7:0] _33;
    wire [7:0] _7172;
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
    wire _2869;
    wire _2870;
    reg [7:0] _2871;
    wire [4:0] _2862;
    wire _2863;
    wire _2864;
    reg [7:0] _2865;
    wire [4:0] _2856;
    wire [4:0] _2839;
    wire [4:0] _2840;
    wire [4:0] _34;
    reg [4:0] _2837;
    wire _2857;
    wire _2858;
    reg [7:0] _2859;
    wire [4:0] _2852;
    wire [4:0] _2853;
    wire [4:0] _35;
    reg [4:0] _2850;
    reg [7:0] _3046;
    wire [7:0] _36;
    wire [7:0] _7169;
    wire [7:0] _7163;
    wire [7:0] _7162;
    wire [7:0] _7161;
    wire [7:0] _7160;
    wire [7:0] _7159;
    wire [2:0] _3585;
    wire _3586;
    wire _3587;
    wire [47:0] _3584;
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
    wire [2:0] _3555;
    wire _3556;
    wire _3557;
    reg [47:0] _3558;
    wire [2:0] _3549;
    wire _3550;
    wire _3551;
    reg [47:0] _3552;
    wire [2:0] _3055;
    wire [2:0] _3056;
    wire [2:0] _37;
    reg [2:0] _3053;
    wire _3544;
    wire _3545;
    wire [1:0] _2758;
    wire [1:0] _2760;
    wire [2:0] _3524;
    wire [28:0] _3064;
    wire [28:0] _3063;
    wire [28:0] _3066;
    wire [28:0] _3067;
    wire [2:0] _3060;
    wire _3062;
    wire [28:0] _3068;
    wire [28:0] _38;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3522;
    wire [2:0] _3086;
    wire _3082;
    wire _3083;
    wire _3080;
    wire _3084;
    wire [2:0] _3087;
    wire _3077;
    wire _3078;
    wire _3075;
    wire _3074;
    wire _3076;
    wire _3079;
    wire [2:0] _3089;
    wire _3070;
    wire [2:0] _3090;
    wire [2:0] _39;
    reg [2:0] _3073;
    wire _3513;
    wire [2:0] _3515;
    wire [2:0] _3107;
    wire _3103;
    wire _3104;
    wire _3101;
    wire _3105;
    wire [2:0] _3108;
    wire _3098;
    wire _3099;
    wire _3096;
    wire _3095;
    wire _3097;
    wire _3100;
    wire [2:0] _3110;
    wire _3091;
    wire [2:0] _3111;
    wire [2:0] _40;
    reg [2:0] _3094;
    wire _3510;
    wire [2:0] _3512;
    wire [2:0] _3516;
    wire [2:0] _3128;
    wire _3124;
    wire _3125;
    wire _3122;
    wire _3126;
    wire [2:0] _3129;
    wire _3119;
    wire _3120;
    wire _3117;
    wire _3116;
    wire _3118;
    wire _3121;
    wire [2:0] _3131;
    wire _3112;
    wire [2:0] _3132;
    wire [2:0] _41;
    reg [2:0] _3115;
    wire _3506;
    wire [2:0] _3508;
    wire [2:0] _3149;
    wire _3145;
    wire _3146;
    wire _3143;
    wire _3147;
    wire [2:0] _3150;
    wire _3140;
    wire _3141;
    wire _3138;
    wire _3137;
    wire _3139;
    wire _3142;
    wire [2:0] _3152;
    wire _3133;
    wire [2:0] _3153;
    wire [2:0] _42;
    reg [2:0] _3136;
    wire _3503;
    wire [2:0] _3505;
    wire [2:0] _3509;
    wire [2:0] _3517;
    wire [2:0] _3170;
    wire _3166;
    wire _3167;
    wire _3164;
    wire _3168;
    wire [2:0] _3171;
    wire _3161;
    wire _3162;
    wire _3159;
    wire _3158;
    wire _3160;
    wire _3163;
    wire [2:0] _3173;
    wire _3154;
    wire [2:0] _3174;
    wire [2:0] _43;
    reg [2:0] _3157;
    wire _3498;
    wire [2:0] _3500;
    wire [2:0] _3191;
    wire _3187;
    wire _3188;
    wire _3185;
    wire _3189;
    wire [2:0] _3192;
    wire _3182;
    wire _3183;
    wire _3180;
    wire _3179;
    wire _3181;
    wire _3184;
    wire [2:0] _3194;
    wire _3175;
    wire [2:0] _3195;
    wire [2:0] _44;
    reg [2:0] _3178;
    wire _3495;
    wire [2:0] _3497;
    wire [2:0] _3501;
    wire [2:0] _3212;
    wire _3208;
    wire _3209;
    wire _3206;
    wire _3210;
    wire [2:0] _3213;
    wire _3203;
    wire _3204;
    wire _3201;
    wire _3200;
    wire _3202;
    wire _3205;
    wire [2:0] _3215;
    wire _3196;
    wire [2:0] _3216;
    wire [2:0] _45;
    reg [2:0] _3199;
    wire _3491;
    wire [2:0] _3493;
    wire [2:0] _3233;
    wire _3229;
    wire _3230;
    wire _3227;
    wire _3231;
    wire [2:0] _3234;
    wire _3224;
    wire _3225;
    wire _3222;
    wire _3221;
    wire _3223;
    wire _3226;
    wire [2:0] _3236;
    wire _3217;
    wire [2:0] _3237;
    wire [2:0] _46;
    reg [2:0] _3220;
    wire _3488;
    wire [2:0] _3490;
    wire [2:0] _3494;
    wire [2:0] _3502;
    wire [2:0] _3518;
    wire _3483;
    wire _3482;
    wire _3484;
    wire _3480;
    wire _3479;
    wire _3481;
    wire _3485;
    wire _3476;
    wire _3475;
    wire _3477;
    wire _3473;
    wire _3472;
    wire _3474;
    wire _3478;
    wire _3486;
    wire [2:0] _3519;
    wire [2:0] _3256;
    wire _3252;
    wire _3253;
    wire _3250;
    wire _3254;
    wire [2:0] _3257;
    wire _3247;
    wire _3248;
    wire _3246;
    wire _3249;
    wire [2:0] _3259;
    wire _3240;
    wire [2:0] _3245;
    wire _3238;
    wire [2:0] _3260;
    wire [2:0] _47;
    reg [2:0] _3243;
    wire _3461;
    wire _3460;
    wire _3462;
    wire [2:0] _3464;
    wire [2:0] _3278;
    wire _3274;
    wire _3275;
    wire _3272;
    wire _3276;
    wire [2:0] _3279;
    wire _3269;
    wire _3270;
    wire _3268;
    wire _3271;
    wire [2:0] _3281;
    wire _3262;
    wire [2:0] _3267;
    wire _3261;
    wire [2:0] _3282;
    wire [2:0] _48;
    reg [2:0] _3265;
    wire _3456;
    wire _3455;
    wire _3457;
    wire [2:0] _3459;
    wire _3465;
    wire [2:0] _3466;
    wire [2:0] _3300;
    wire _3296;
    wire _3297;
    wire _3294;
    wire _3298;
    wire [2:0] _3301;
    wire _3291;
    wire _3292;
    wire _3290;
    wire _3293;
    wire [2:0] _3303;
    wire _3284;
    wire [2:0] _3289;
    wire _3283;
    wire [2:0] _3304;
    wire [2:0] _49;
    reg [2:0] _3287;
    wire _3449;
    wire _3448;
    wire _3450;
    wire [2:0] _3452;
    wire [2:0] _3322;
    wire _3318;
    wire _3319;
    wire _3316;
    wire _3320;
    wire [2:0] _3323;
    wire _3313;
    wire _3314;
    wire _3312;
    wire _3315;
    wire [2:0] _3325;
    wire _3306;
    wire [2:0] _3311;
    wire _3305;
    wire [2:0] _3326;
    wire [2:0] _50;
    reg [2:0] _3309;
    wire _3444;
    wire _3443;
    wire _3445;
    wire [2:0] _3447;
    wire _3453;
    wire [2:0] _3454;
    wire _3467;
    wire [2:0] _3468;
    wire [2:0] _3344;
    wire _3340;
    wire _3341;
    wire _3338;
    wire _3342;
    wire [2:0] _3345;
    wire _3335;
    wire _3336;
    wire _3334;
    wire _3337;
    wire [2:0] _3347;
    wire _3328;
    wire [2:0] _3333;
    wire _3327;
    wire [2:0] _3348;
    wire [2:0] _51;
    reg [2:0] _3331;
    wire _3435;
    wire _3434;
    wire _3436;
    wire [2:0] _3438;
    wire [2:0] _3366;
    wire _3362;
    wire _3363;
    wire _3360;
    wire _3364;
    wire [2:0] _3367;
    wire _3357;
    wire _3358;
    wire _3356;
    wire _3359;
    wire [2:0] _3369;
    wire _3350;
    wire [2:0] _3355;
    wire _3349;
    wire [2:0] _3370;
    wire [2:0] _52;
    reg [2:0] _3353;
    wire _3430;
    wire _3429;
    wire _3431;
    wire [2:0] _3433;
    wire _3439;
    wire [2:0] _3440;
    wire [2:0] _3388;
    wire _3384;
    wire _3385;
    wire _3382;
    wire _3386;
    wire [2:0] _3389;
    wire _3379;
    wire _3380;
    wire _3378;
    wire _3381;
    wire [2:0] _3391;
    wire _3372;
    wire [2:0] _3377;
    wire _3371;
    wire [2:0] _3392;
    wire [2:0] _53;
    reg [2:0] _3375;
    wire _3423;
    wire _3422;
    wire _3424;
    wire [2:0] _3426;
    wire [2:0] _3410;
    wire _3406;
    wire _3407;
    wire _3404;
    wire _3408;
    wire [2:0] _3411;
    wire _3401;
    wire _3402;
    wire _3400;
    wire _3403;
    wire [2:0] _3413;
    wire _3394;
    wire [2:0] _3399;
    wire _3393;
    wire [2:0] _3414;
    wire [2:0] _54;
    reg [2:0] _3397;
    wire _3418;
    wire _3417;
    wire _3419;
    wire [2:0] _3421;
    wire _3427;
    wire [2:0] _3428;
    wire _3441;
    wire [2:0] _3442;
    wire _3469;
    wire [2:0] _3470;
    wire [2:0] _3471;
    wire [2:0] _3520;
    wire [2:0] _3415;
    wire _3521;
    wire [28:0] _3523;
    wire [31:0] _3525;
    wire [47:0] _3526;
    reg [47:0] _3529;
    wire [47:0] _55;
    reg [47:0] _3546;
    wire [2:0] _3539;
    wire [2:0] _3540;
    wire [2:0] _56;
    reg [2:0] _3537;
    reg [47:0] _3589;
    wire [47:0] _57;
    wire [7:0] _7158;
    wire [2:0] _7157;
    reg [7:0] _7164;
    wire [7:0] _7166;
    wire [7:0] _7155;
    wire [7:0] _7154;
    wire [7:0] _7153;
    wire [31:0] _59;
    wire _3590;
    wire _3591;
    wire [31:0] _3593;
    wire [31:0] _60;
    wire [7:0] _7152;
    wire [1:0] _7151;
    reg [7:0] _7156;
    wire [3:0] _7145;
    wire [7:0] _7146;
    wire [7:0] _7143;
    wire [3:0] _7141;
    wire [7:0] _7142;
    wire [23:0] _3594;
    wire [23:0] _61;
    wire [7:0] _7139;
    wire [7:0] _7138;
    wire [7:0] _7137;
    wire [7:0] _7136;
    wire [7:0] _7135;
    wire [7:0] _3629;
    wire [7:0] _3630;
    wire _3626;
    wire _3627;
    wire _3618;
    wire _3615;
    wire _3616;
    wire _3612;
    wire _3609;
    wire _3610;
    wire _3611;
    wire _3613;
    wire _3617;
    wire _3619;
    wire _3605;
    wire _3620;
    wire _3621;
    wire _3628;
    wire [7:0] _3631;
    wire [7:0] _3633;
    wire [7:0] _62;
    reg [7:0] _3624;
    wire [7:0] _3672;
    wire _3668;
    wire _3669;
    wire _3660;
    wire _3657;
    wire _3658;
    wire _3654;
    wire _3651;
    wire _3652;
    wire _3653;
    wire _3655;
    wire _3659;
    wire _3661;
    wire _3604;
    wire _3646;
    wire _3647;
    wire _3662;
    wire _3663;
    wire _3670;
    wire [7:0] _3673;
    wire [7:0] _3675;
    wire [7:0] _63;
    reg [7:0] _3666;
    wire [7:0] _3728;
    wire _3724;
    wire _3725;
    wire _3718;
    wire _3719;
    wire _3726;
    wire [7:0] _3729;
    wire [7:0] _3731;
    wire [7:0] _64;
    reg [7:0] _3722;
    wire [7:0] _3741;
    wire _3737;
    wire _3738;
    wire _3739;
    wire [7:0] _3742;
    wire [7:0] _3744;
    wire [7:0] _65;
    reg [7:0] _3735;
    wire [7:0] _3773;
    wire _3769;
    wire _3770;
    wire _3771;
    wire [7:0] _3774;
    wire _3758;
    wire _3757;
    wire _3759;
    wire _3760;
    wire _66;
    reg _3597;
    wire [7:0] _3776;
    wire [7:0] _67;
    reg [7:0] _3767;
    wire [39:0] _3777;
    wire [39:0] _68;
    wire [7:0] _7134;
    wire [3:0] _7133;
    reg [7:0] _7148;
    wire [6:0] _69;
    wire [7:0] _7129;
    wire [7:0] _7128;
    wire [4:0] _7125;
    wire _7123;
    wire [7:0] _7126;
    wire [7:0] _7122;
    wire [7:0] _7121;
    wire [7:0] _7120;
    wire [7:0] _7119;
    wire _3831;
    wire _3793;
    wire _3827;
    wire _3832;
    wire _3834;
    wire _70;
    reg _3830;
    wire _71;
    wire _72;
    wire _73;
    wire [7:0] _7118;
    wire [3:0] _3843;
    wire _3845;
    wire [7:0] _3846;
    wire [7:0] _3847;
    wire [7:0] _74;
    reg [7:0] _2603;
    wire [3:0] _3848;
    wire _3850;
    wire [7:0] _3851;
    wire [7:0] _3852;
    wire [7:0] _75;
    reg [7:0] _2606;
    wire [3:0] _3853;
    wire _3855;
    wire [7:0] _3856;
    wire [7:0] _3857;
    wire [7:0] _76;
    reg [7:0] _2609;
    wire [3:0] _7116;
    reg [7:0] _7131;
    wire [7:0] _7112;
    wire [2:0] _3891;
    wire [2:0] _3879;
    wire [2:0] _3880;
    wire [2:0] _3892;
    wire [2:0] _3894;
    wire [2:0] _3896;
    wire [2:0] _77;
    reg [2:0] _3876;
    wire [7:0] _3937;
    wire [2:0] _3930;
    wire [2:0] _3918;
    wire [2:0] _3919;
    wire [2:0] _3931;
    wire [2:0] _3933;
    wire [2:0] _3935;
    wire [2:0] _78;
    reg [2:0] _3915;
    wire [7:0] _3936;
    wire [15:0] _3938;
    wire [15:0] _79;
    wire [7:0] _7111;
    wire [7:0] _7110;
    wire [7:0] _7109;
    wire [23:0] _3943;
    wire [23:0] _3955;
    wire [3:0] _3951;
    wire _3953;
    wire _3949;
    wire _3947;
    wire _3950;
    wire _3954;
    wire [23:0] _3956;
    wire [23:0] _3957;
    wire [23:0] _3958;
    wire [23:0] _80;
    reg [23:0] _3944;
    wire [7:0] _7108;
    wire [31:0] _3959;
    wire [31:0] _3960;
    wire [31:0] _81;
    reg [31:0] ts_reg;
    wire [31:0] _82;
    wire [7:0] _7107;
    wire [5:0] _83;
    wire [7:0] _7106;
    wire [2:0] _4033;
    wire [2:0] _4035;
    wire [2:0] _84;
    reg [2:0] _4032;
    wire [2:0] _85;
    wire _4028;
    wire [2:0] _4018;
    wire [2:0] _4015;
    wire [2:0] _4019;
    wire [2:0] _4011;
    wire [2:0] _4012;
    wire [2:0] _4020;
    wire _4003;
    wire _3996;
    wire _3997;
    wire _3998;
    wire _3999;
    wire _4004;
    wire _4005;
    wire _3991;
    wire _3992;
    wire _3993;
    wire _3988;
    wire _3989;
    wire _4043;
    wire _4045;
    wire [1:0] _4047;
    wire _4040;
    wire _4042;
    wire [1:0] _4049;
    wire [1:0] _4050;
    wire [1:0] _86;
    reg [1:0] _3985;
    wire _3986;
    wire _3987;
    wire _3990;
    wire _3994;
    wire _87;
    reg _1431;
    wire _3979;
    wire _3978;
    wire _3980;
    wire _3976;
    wire _3973;
    wire _3968;
    wire _3969;
    wire _3970;
    wire _3971;
    wire _3974;
    wire [1:0] _1497;
    wire [1:0] _1496;
    wire _1498;
    wire _4053;
    wire _1411;
    wire _1412;
    wire _4054;
    wire _88;
    reg _1473;
    wire _3975;
    wire _3977;
    wire _3981;
    wire _3965;
    wire _3964;
    wire _3966;
    wire _3982;
    wire _3995;
    wire _4006;
    wire [2:0] _4021;
    wire _4023;
    wire _4024;
    wire _4029;
    wire _4061;
    wire _4057;
    wire _4056;
    wire _4058;
    wire _4059;
    wire _89;
    reg _3780;
    wire _4063;
    wire _90;
    reg _4027;
    wire _91;
    wire _92;
    wire [7:0] _93;
    reg [7:0] _1371;
    wire [7:0] _1368;
    wire _3762;
    wire _3763;
    wire _4064;
    wire _4065;
    wire _94;
    reg _1363;
    wire _1359;
    wire _1360;
    wire _3761;
    wire _3764;
    wire _4067;
    wire _4069;
    wire _95;
    reg _2769;
    wire _96;
    wire _3732;
    wire _4074;
    wire _4076;
    wire _97;
    reg _4072;
    wire _98;
    wire _4077;
    wire f_pkt_drop1;
    wire _99;
    wire _4079;
    wire f_pkt_drop0;
    wire _100;
    wire _4086;
    wire _4084;
    wire _3716;
    wire _3709;
    wire _3717;
    wire _3644;
    wire _3640;
    wire _3645;
    wire _4081;
    wire _101;
    wire _4082;
    wire _4083;
    wire _4085;
    wire _4087;
    wire _4089;
    wire _4091;
    wire _102;
    reg _2766;
    wire _103;
    wire [7:0] _7104;
    wire _4093;
    wire [7:0] _4094;
    wire [7:0] _4095;
    wire [7:0] _104;
    reg [7:0] _2600;
    wire [7:0] _7103;
    wire [7:0] _7101;
    wire [7:0] _7099;
    wire _105;
    wire _106;
    wire _107;
    wire _7096;
    wire _108;
    wire _7095;
    wire _2730;
    wire _2731;
    wire _109;
    wire _4104;
    wire _4105;
    wire _4107;
    wire _4098;
    wire _4097;
    wire _4099;
    wire _4100;
    wire _110;
    reg _4103;
    wire _4109;
    wire _4111;
    wire _111;
    reg _2804;
    wire [3:0] _4131;
    wire [3:0] _4129;
    wire [3:0] _4132;
    wire _3533;
    wire [2:0] _4117;
    wire _4119;
    wire _4115;
    wire _4116;
    wire _4120;
    wire _4123;
    wire _112;
    reg _3532;
    wire _3534;
    wire _3048;
    wire _3049;
    reg _4126;
    wire _113;
    wire _3050;
    wire _4127;
    wire [3:0] _4133;
    reg [3:0] _4136;
    wire [3:0] _114;
    wire _2798;
    wire _2799;
    wire [4:0] _4140;
    wire [3:0] _4137;
    wire _4139;
    wire [4:0] _4141;
    wire [4:0] _4142;
    wire [4:0] _115;
    reg [4:0] _2791;
    wire [5:0] _2792;
    wire _2793;
    wire _2794;
    wire _2788;
    wire _2795;
    wire [5:0] _2778;
    wire [4:0] _4147;
    wire _4146;
    wire [5:0] _4148;
    wire [3:0] _4143;
    wire _4145;
    wire [5:0] _4149;
    wire [5:0] _4150;
    wire [5:0] _116;
    reg [5:0] _2779;
    wire [4:0] _2780;
    wire _2782;
    wire [4:0] _2784;
    wire [5:0] _2785;
    wire _2786;
    wire _2787;
    wire _2796;
    wire _2800;
    wire _2801;
    wire _2805;
    wire _117;
    wire _4155;
    wire _4157;
    wire _4153;
    wire _4159;
    wire _4160;
    wire _4161;
    wire _4151;
    wire _4162;
    wire _4164;
    wire _118;
    reg _2735;
    wire _119;
    wire [1:0] _7028;
    wire [1:0] _7024;
    wire _7015;
    wire [1:0] _7017;
    wire _7014;
    wire [1:0] _7019;
    wire _7013;
    wire [1:0] _7021;
    wire [1:0] _7022;
    wire [7:0] _1350;
    wire _1352;
    wire _1343;
    wire [15:0] _1338;
    wire _1339;
    wire _1340;
    wire _1337;
    wire _1341;
    wire _1344;
    wire [3:0] _1334;
    wire _1336;
    wire _1345;
    wire _1332;
    wire _1328;
    wire _1329;
    wire _1326;
    wire _1330;
    wire _1333;
    wire _1324;
    wire [15:0] _1319;
    wire _1320;
    wire _1317;
    wire _1321;
    wire _1315;
    wire _1322;
    wire _1325;
    wire [1:0] _1314;
    reg _1346;
    wire _1313;
    wire _1347;
    wire _1306;
    wire _1305;
    wire _1307;
    wire _1308;
    wire _1309;
    wire [3:0] _1303;
    reg _1310;
    wire _1311;
    wire [15:0] _1298;
    wire _1300;
    wire [16:0] _1293;
    wire [15:0] _1289;
    wire [16:0] _1290;
    wire [16:0] _1291;
    reg [16:0] _1294;
    wire _1295;
    wire _1296;
    wire [15:0] _1285;
    wire _1287;
    wire [13:0] _1277;
    wire [16:0] _1278;
    wire [15:0] _1275;
    wire [16:0] _1276;
    wire [16:0] _1279;
    reg [16:0] _1282;
    wire [16:0] _1274;
    wire _1283;
    wire _1284;
    wire _1288;
    wire _1297;
    wire [1:0] _1216;
    reg [15:0] _1271;
    wire _1273;
    wire _1301;
    wire [7:0] _1265;
    wire _1267;
    wire _1268;
    wire _1264;
    wire _1269;
    wire [7:0] _1258;
    wire [7:0] _1256;
    wire [7:0] _1257;
    wire [7:0] _1259;
    wire _1261;
    wire _1262;
    wire _1270;
    wire _1302;
    wire _1312;
    wire _1348;
    wire _1349;
    wire _1353;
    wire f_fire3;
    wire [7:0] _841;
    wire _843;
    wire _829;
    wire _825;
    wire _826;
    wire _823;
    wire _827;
    wire _830;
    wire [3:0] _820;
    wire _822;
    wire _831;
    wire _815;
    wire _811;
    wire _812;
    wire _809;
    wire _813;
    wire _816;
    wire _807;
    wire [15:0] _802;
    wire _803;
    wire _797;
    wire _804;
    wire _795;
    wire _805;
    wire _808;
    wire [1:0] _794;
    reg _832;
    wire _793;
    wire _833;
    wire _712;
    wire _711;
    wire _713;
    wire _717;
    wire _718;
    wire [3:0] _709;
    reg _785;
    wire _786;
    wire [15:0] _704;
    wire _706;
    wire [15:0] _695;
    wire [16:0] _696;
    wire [16:0] _697;
    reg [16:0] _700;
    wire _701;
    wire _702;
    wire [15:0] _691;
    wire _693;
    wire [16:0] _684;
    wire [15:0] _444;
    wire [16:0] _445;
    wire [16:0] _685;
    reg [16:0] _688;
    wire [16:0] _420;
    wire _689;
    wire _690;
    wire _694;
    wire _703;
    wire [1:0] _406;
    reg [15:0] _416;
    wire _418;
    wire _707;
    wire [7:0] _400;
    wire _402;
    wire _403;
    wire _391;
    wire _404;
    wire [7:0] _384;
    wire [7:0] _382;
    wire [7:0] _383;
    wire [7:0] _385;
    wire _387;
    wire [2:0] _6753;
    wire [5:0] _4181;
    wire [5:0] _4168;
    wire [5:0] _120;
    reg [5:0] _4167;
    wire _4171;
    wire [5:0] _4172;
    wire [5:0] _4173;
    wire [5:0] _4182;
    wire _4169;
    wire [5:0] _4183;
    wire [5:0] _4184;
    wire [5:0] _121;
    reg [5:0] _1367;
    wire [5:0] _4177;
    wire [5:0] _4176;
    wire [5:0] _4175;
    wire [5:0] _4174;
    reg [5:0] _4178;
    wire _4179;
    wire _4180;
    wire [2:0] _6749;
    wire _6744;
    wire [2:0] _6746;
    wire [7:0] _2753;
    wire _2755;
    wire _2756;
    wire _2751;
    wire _2752;
    wire f_unexp_now;
    wire _4188;
    wire _4189;
    wire _4191;
    wire _4192;
    wire _4187;
    wire _4185;
    wire _4193;
    wire _122;
    reg _2748;
    wire _2749;
    wire [15:0] _6738;
    wire [15:0] _6734;
    wire [15:0] _6735;
    wire _6731;
    wire _6732;
    wire _6733;
    wire [15:0] _6736;
    wire [2:0] _6629;
    wire [2:0] _6627;
    wire [2:0] _6626;
    wire [2:0] _6625;
    wire [2:0] _6624;
    wire [7:0] _1159;
    wire _1161;
    wire _1152;
    wire _1148;
    wire _1149;
    wire _1146;
    wire _1150;
    wire _1153;
    wire [3:0] _1143;
    wire _1145;
    wire _1154;
    wire _1141;
    wire _1137;
    wire _1138;
    wire _1135;
    wire _1139;
    wire _1142;
    wire _1133;
    wire [15:0] _1128;
    wire _1129;
    wire _1123;
    wire _1130;
    wire _1121;
    wire _1131;
    wire _1134;
    wire [1:0] _1120;
    reg _1155;
    wire _1119;
    wire _1156;
    wire _1112;
    wire _1111;
    wire _1113;
    wire _1114;
    wire _1115;
    wire [3:0] _1109;
    reg _1116;
    wire _1117;
    wire [15:0] _1104;
    wire _1106;
    wire [15:0] _1095;
    wire [16:0] _1096;
    wire [16:0] _1097;
    reg [16:0] _1100;
    wire _1101;
    wire _1102;
    wire [15:0] _1091;
    wire _1093;
    wire [16:0] _1084;
    wire [15:0] _1042;
    wire [16:0] _1043;
    wire [16:0] _1085;
    reg [16:0] _1088;
    wire [16:0] _1040;
    wire _1089;
    wire _1090;
    wire _1094;
    wire _1103;
    wire [1:0] _1036;
    reg [15:0] _1037;
    wire _1039;
    wire _1107;
    wire [7:0] _1030;
    wire _1032;
    wire _1033;
    wire _1029;
    wire _1034;
    wire [7:0] _1023;
    wire [7:0] _1021;
    wire [7:0] _1022;
    wire [7:0] _1024;
    wire _1026;
    wire _1027;
    wire _1035;
    wire _1108;
    wire _1118;
    wire _1157;
    wire _1158;
    wire _1162;
    wire f_fire2;
    wire [1:0] _1166;
    wire [1:0] f_policy;
    wire _875;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _865;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _859;
    wire [7:0] _853;
    wire [7:0] f_chgmask0;
    wire [7:0] _847;
    wire [7:0] f_watch;
    wire [7:0] _848;
    wire [7:0] _854;
    wire [7:0] _860;
    wire [7:0] f_relevant;
    wire [7:0] _867;
    wire _869;
    wire _870;
    wire f_amb_now;
    wire _872;
    wire _876;
    wire [7:0] _839;
    wire [7:0] _4198;
    wire [7:0] _4199;
    wire _4195;
    wire [7:0] _4197;
    wire _4194;
    wire [7:0] _4200;
    wire [7:0] _4202;
    wire [7:0] _123;
    reg [7:0] _838;
    wire [7:0] f_multi_eff;
    wire [7:0] _1016;
    wire _1018;
    wire _1009;
    wire _1005;
    wire _1006;
    wire _1003;
    wire _1007;
    wire _1010;
    wire [15:0] _818;
    wire _4207;
    wire _4206;
    wire _4208;
    wire _4205;
    wire _4209;
    wire _4204;
    wire _4210;
    wire [14:0] _4203;
    wire [15:0] _4211;
    wire [15:0] _124;
    reg [15:0] _819;
    wire [3:0] _1000;
    wire _1002;
    wire _1011;
    wire _998;
    wire _994;
    wire _995;
    wire _992;
    wire _996;
    wire _999;
    wire _990;
    wire [15:0] _985;
    wire _986;
    wire _980;
    wire _987;
    wire _978;
    wire _988;
    wire _991;
    wire [1:0] _977;
    reg _1012;
    wire [1:0] _4212;
    wire [1:0] _4213;
    wire [1:0] _125;
    reg [1:0] _790;
    wire _792;
    wire _976;
    wire _1013;
    wire _4217;
    wire _4215;
    wire _4218;
    wire _4220;
    wire _4222;
    wire _126;
    reg _784;
    wire [15:0] _4237;
    wire [15:0] _4245;
    wire _4247;
    wire _4224;
    wire _4248;
    wire _4250;
    wire _4251;
    wire _4252;
    wire _4253;
    wire _4255;
    wire _4257;
    wire _127;
    reg _781;
    wire _4265;
    wire _4266;
    wire [4:0] _4261;
    wire _4263;
    wire _4258;
    wire _4260;
    wire _4264;
    wire _4267;
    wire [7:0] _4268;
    wire [7:0] _4269;
    wire [7:0] _128;
    reg [7:0] _4243;
    wire _4277;
    wire _4278;
    wire [4:0] _4273;
    wire _4275;
    wire _4270;
    wire _4272;
    wire _4276;
    wire _4279;
    wire [7:0] _4280;
    wire [7:0] _4281;
    wire [7:0] _129;
    reg [7:0] _4240;
    wire [15:0] _4244;
    wire _4289;
    wire _4290;
    wire [4:0] _4285;
    wire _4287;
    wire _4282;
    wire _4284;
    wire _4288;
    wire _4291;
    wire [7:0] _4292;
    wire [7:0] _4293;
    wire [7:0] _130;
    reg [7:0] _4235;
    wire _4301;
    wire _4302;
    wire [4:0] _4297;
    wire _4299;
    wire _4294;
    wire _4296;
    wire _4300;
    wire _4303;
    wire [7:0] _4304;
    wire [7:0] _4305;
    wire [7:0] _131;
    reg [7:0] _4232;
    wire [15:0] _4236;
    wire [15:0] _4344;
    wire [15:0] _4345;
    wire [15:0] _4346;
    wire _4348;
    wire _4319;
    wire _4320;
    wire _4322;
    wire _4323;
    wire _4324;
    wire _4325;
    wire _4327;
    wire _132;
    reg g_crc_bad;
    wire _4321;
    wire _4338;
    wire [5:0] _4336;
    wire _4337;
    wire _4339;
    wire _4340;
    wire _4341;
    wire _4342;
    wire _4343;
    wire _4331;
    wire _4329;
    wire _4328;
    wire _4330;
    wire _4332;
    wire _133;
    reg g_resid_chk;
    wire _4349;
    wire _4351;
    wire _4353;
    wire _134;
    reg _778;
    wire _4357;
    wire _4355;
    wire _4358;
    wire _4360;
    wire _4362;
    wire _135;
    reg _770;
    wire [15:0] _4377;
    wire [15:0] _4385;
    wire _4387;
    wire _4364;
    wire _4388;
    wire _4390;
    wire _4391;
    wire _4392;
    wire _4393;
    wire _4395;
    wire _4397;
    wire _136;
    reg _767;
    wire _4405;
    wire _4406;
    wire [4:0] _4401;
    wire _4403;
    wire _4398;
    wire _4400;
    wire _4404;
    wire _4407;
    wire [7:0] _4408;
    wire [7:0] _4409;
    wire [7:0] _137;
    reg [7:0] _4383;
    wire _4417;
    wire _4418;
    wire [4:0] _4413;
    wire _4415;
    wire _4410;
    wire _4412;
    wire _4416;
    wire _4419;
    wire [7:0] _4420;
    wire [7:0] _4421;
    wire [7:0] _138;
    reg [7:0] _4380;
    wire [15:0] _4384;
    wire _4429;
    wire _4430;
    wire [4:0] _4425;
    wire _4427;
    wire _4422;
    wire _4424;
    wire _4428;
    wire _4431;
    wire [7:0] _4432;
    wire [7:0] _4433;
    wire [7:0] _139;
    reg [7:0] _4375;
    wire _4441;
    wire _4442;
    wire [4:0] _4437;
    wire _4439;
    wire _4434;
    wire _4436;
    wire _4440;
    wire _4443;
    wire [7:0] _4444;
    wire [7:0] _4445;
    wire [7:0] _140;
    reg [7:0] _4372;
    wire [15:0] _4376;
    wire [15:0] _4484;
    wire [15:0] _4485;
    wire [15:0] _4486;
    wire _4488;
    wire _4459;
    wire _4460;
    wire _4462;
    wire _4463;
    wire _4464;
    wire _4465;
    wire _4467;
    wire _141;
    reg g_crc_bad_0;
    wire _4461;
    wire _4478;
    wire _4477;
    wire _4479;
    wire _4480;
    wire _4481;
    wire _4482;
    wire _4483;
    wire _4471;
    wire _4469;
    wire _4468;
    wire _4470;
    wire _4472;
    wire _142;
    reg g_resid_chk_0;
    wire _4489;
    wire _4491;
    wire _4493;
    wire _143;
    reg _764;
    wire _4495;
    wire [7:0] _4496;
    wire [7:0] _4497;
    wire [7:0] _144;
    reg [7:0] _754;
    wire [6:0] _755;
    wire [6:0] _751;
    wire _756;
    wire _749;
    wire _747;
    wire _745;
    wire _743;
    wire _741;
    wire _739;
    wire _737;
    wire _736;
    wire _738;
    wire _740;
    wire _742;
    wire _744;
    wire _746;
    wire _748;
    wire f_flag6;
    wire [5:0] _734;
    wire [5:0] _4516;
    wire [5:0] _4514;
    wire [5:0] _4517;
    wire _2845;
    wire _2846;
    wire _4499;
    wire _4112;
    wire _4113;
    wire _4500;
    wire _4503;
    wire _145;
    reg _2843;
    wire _2847;
    wire _2833;
    wire _4510;
    wire _4506;
    wire _4504;
    wire _4505;
    wire _4507;
    wire _4511;
    wire f_rx_push;
    wire _2834;
    wire _4512;
    wire [5:0] _4518;
    reg [5:0] _4521;
    wire [5:0] _147;
    wire _735;
    wire _731;
    wire [6:0] _4747;
    wire [7:0] _4748;
    wire _4745;
    wire _4744;
    wire _4743;
    wire _4742;
    wire _4741;
    wire _4740;
    wire _4739;
    wire _4738;
    wire [7:0] _4746;
    wire [7:0] _4737;
    reg [7:0] _4749;
    wire [7:0] _4750;
    wire [7:0] _148;
    reg [7:0] _726;
    wire _727;
    wire [7:0] _4761;
    wire [7:0] _4760;
    wire [7:0] _4759;
    wire [1:0] _4756;
    wire [1:0] _4754;
    wire [1:0] _4753;
    wire [1:0] _4752;
    wire [1:0] _4751;
    reg [1:0] _4755;
    wire [1:0] _4757;
    reg [7:0] _4762;
    wire [7:0] _4763;
    wire [7:0] _149;
    reg [7:0] _721;
    wire _723;
    wire f_tx_head_mark;
    wire [5:0] _6608;
    wire [5:0] _6606;
    wire [5:0] _6609;
    wire _3603;
    wire _4539;
    wire _4536;
    wire _4769;
    wire _150;
    reg _4002;
    wire _4537;
    wire _3598;
    wire _3599;
    wire _2246;
    wire [2:0] _2240;
    wire _2235;
    wire g_tx_bit;
    wire _2236;
    wire _2237;
    wire _2238;
    wire [2:0] _2241;
    wire _2243;
    wire _2244;
    wire _2205;
    wire _2245;
    wire _2247;
    reg _2250;
    wire _2201;
    wire [5:0] _2188;
    wire _2193;
    wire _2194;
    wire [9:0] _2184;
    wire _2186;
    wire _2187;
    wire _2195;
    wire _6590;
    wire _6591;
    wire _6592;
    wire [1:0] _6595;
    wire _6583;
    wire _6584;
    wire _6585;
    wire _6586;
    wire [1:0] _6588;
    wire [2:0] _6569;
    wire [2:0] _6566;
    wire _6562;
    wire _6560;
    wire _6561;
    wire _6563;
    wire [2:0] _6567;
    wire _6558;
    wire [2:0] _6570;
    wire _6571;
    wire [2:0] _6552;
    wire _6548;
    wire _6546;
    wire _6547;
    wire _6549;
    wire [2:0] _6553;
    wire _6544;
    wire [2:0] _6555;
    wire _6556;
    wire _6572;
    wire _6573;
    wire _6574;
    wire _6540;
    wire _6538;
    wire _6541;
    wire [15:0] _6533;
    wire _6534;
    wire _6531;
    wire _6535;
    wire _6529;
    wire _6530;
    wire _6536;
    wire _6542;
    wire _6575;
    wire [1:0] _6577;
    wire [1:0] _6579;
    wire [1:0] _6525;
    wire _6519;
    wire [1:0] _6521;
    wire [1:0] _6523;
    wire [1:0] _6526;
    wire _4800;
    wire _4801;
    wire _151;
    reg _4772;
    wire _4813;
    wire _4811;
    wire _4812;
    reg _4814;
    wire _4815;
    wire _4816;
    wire _4808;
    wire _4805;
    wire _4802;
    wire _4803;
    wire _4806;
    wire _4807;
    wire _4809;
    wire _4817;
    wire _4819;
    wire _4821;
    wire _4823;
    wire _4825;
    wire _152;
    reg f_lane0_out;
    wire _3871;
    wire _3872;
    wire _2122;
    wire _2119;
    wire [13:0] _2110;
    wire [15:0] _2111;
    wire [14:0] _2107;
    wire [15:0] _2108;
    wire [15:0] _2112;
    wire [14:0] _2104;
    wire [15:0] _2105;
    wire _2102;
    wire [15:0] _2113;
    reg [15:0] _2116;
    wire _2117;
    wire _2101;
    wire _2118;
    wire _2120;
    wire _2123;
    wire _2146;
    wire _3867;
    wire _3868;
    wire _3864;
    wire _3862;
    wire _6493;
    wire _6494;
    wire _6495;
    wire [1:0] _6498;
    wire _6486;
    wire _6487;
    wire _6488;
    wire _6489;
    wire [1:0] _6491;
    wire [2:0] _6472;
    wire [2:0] _6469;
    wire _6465;
    wire _6463;
    wire _6464;
    wire _6466;
    wire [2:0] _6470;
    wire _6461;
    wire [2:0] _6473;
    wire _6474;
    wire [2:0] _6455;
    wire _6451;
    wire _6449;
    wire _6450;
    wire _6452;
    wire [2:0] _6456;
    wire _6447;
    wire [2:0] _6458;
    wire _6459;
    wire _6475;
    wire _6476;
    wire _6477;
    wire _6443;
    wire _6441;
    wire _6444;
    wire [15:0] _6436;
    wire _6437;
    wire _6434;
    wire _6438;
    wire _6432;
    wire _6433;
    wire _6439;
    wire _6445;
    wire _6478;
    wire [1:0] _6480;
    wire [1:0] _6482;
    wire [1:0] _6428;
    wire _6422;
    wire [1:0] _6424;
    wire [1:0] _6426;
    wire [1:0] _6429;
    wire _4856;
    wire _4857;
    wire _153;
    reg _4828;
    wire _4869;
    wire _4867;
    wire _4868;
    reg _4870;
    wire _4871;
    wire _4872;
    wire _4864;
    wire _4861;
    wire _4858;
    wire _4859;
    wire _4862;
    wire _4863;
    wire _4865;
    wire _4873;
    wire _4875;
    wire _4877;
    wire _4879;
    wire _4881;
    wire _154;
    reg f_lane1_out;
    wire _3910;
    wire _3911;
    wire _3906;
    wire _3907;
    wire _3903;
    wire _3901;
    wire _3899;
    wire _3900;
    wire _3902;
    wire _3904;
    wire _3908;
    wire _3909;
    wire _3912;
    wire [1:0] _6431;
    wire _1729;
    wire _1726;
    wire [13:0] _1717;
    wire [15:0] _1718;
    wire [14:0] _1714;
    wire [15:0] _1715;
    wire [15:0] _1719;
    wire [14:0] _1711;
    wire [15:0] _1712;
    wire _1709;
    wire [15:0] _1720;
    reg [15:0] _1723;
    wire _1724;
    wire _1708;
    wire _1725;
    wire _1700;
    wire [17:0] _1677;
    wire [18:0] _1673;
    wire [18:0] _1671;
    reg [18:0] _1674;
    wire _1675;
    wire _1676;
    wire [18:0] _1678;
    wire [17:0] _1669;
    wire _1667;
    wire _1668;
    wire [18:0] _1670;
    wire _1679;
    wire [17:0] _1664;
    wire _1659;
    wire _1658;
    wire _1660;
    wire [16:0] _1654;
    wire _1647;
    wire [1:0] _1648;
    wire [3:0] _1649;
    wire [7:0] _1650;
    wire [15:0] _1651;
    wire [16:0] _1652;
    wire [16:0] _1645;
    wire [16:0] _1653;
    wire _1638;
    wire _6370;
    wire _6367;
    wire _6368;
    wire _6369;
    wire _1703;
    wire _1704;
    wire [15:0] _1644;
    wire [15:0] _6353;
    wire [15:0] _6354;
    wire [15:0] _6355;
    wire [15:0] _6357;
    wire [15:0] _6359;
    wire _4928;
    wire [16:0] _4920;
    reg [16:0] _4923;
    wire [16:0] _4915;
    wire [16:0] _4914;
    wire [16:0] _4916;
    reg [16:0] _4919;
    wire _4892;
    wire _4893;
    wire [4:0] _4888;
    wire _4890;
    wire _4885;
    wire _4887;
    wire _4891;
    wire _4894;
    wire [7:0] _4895;
    wire [7:0] _4896;
    wire [7:0] _155;
    reg [7:0] _4884;
    wire [8:0] _4932;
    wire [7:0] _4934;
    wire [7:0] _4935;
    wire [7:0] _4936;
    wire [7:0] _4938;
    wire [7:0] _156;
    reg [7:0] _4905;
    wire [8:0] _4931;
    wire [8:0] _4933;
    wire _4939;
    wire _4940;
    wire _4941;
    wire _4943;
    wire _157;
    reg g_extra;
    wire [16:0] _4924;
    wire [16:0] _4910;
    wire _4925;
    wire _4908;
    wire _4907;
    wire _4909;
    wire _4926;
    wire _4929;
    wire _4906;
    wire _4930;
    wire [15:0] _6361;
    wire _4901;
    wire _6338;
    wire _6331;
    wire _3820;
    wire _3813;
    wire [2:0] _1765;
    wire [2:0] _6308;
    wire [2:0] _6309;
    wire [2:0] _6304;
    wire _6300;
    wire _6298;
    wire _6299;
    wire _6301;
    wire [2:0] _6305;
    wire _6296;
    wire [2:0] _6310;
    wire [2:0] _6311;
    wire [2:0] _6290;
    wire [2:0] _6291;
    wire [2:0] _6286;
    wire _6282;
    wire _6280;
    wire _6281;
    wire _6283;
    wire [2:0] _6287;
    wire _6278;
    wire [2:0] _6292;
    wire [7:0] _4963;
    wire [7:0] _4964;
    wire [7:0] _158;
    reg [7:0] g_lim;
    wire [15:0] _1787;
    wire _4972;
    wire _4973;
    wire [4:0] _4968;
    wire _4970;
    wire _4965;
    wire _4967;
    wire _4971;
    wire _4974;
    wire [7:0] _4975;
    wire [7:0] _4976;
    wire [7:0] _159;
    reg [7:0] _1781;
    wire _4984;
    wire _4985;
    wire [4:0] _4980;
    wire _4982;
    wire _4977;
    wire _4979;
    wire _4983;
    wire _4986;
    wire [7:0] _4987;
    wire [7:0] _4988;
    wire [7:0] _160;
    reg [7:0] _1778;
    wire [15:0] _1782;
    wire [14:0] _4228;
    wire [15:0] _4229;
    wire [15:0] _4989;
    wire [15:0] _4990;
    wire [15:0] _4991;
    wire [15:0] _4993;
    wire [15:0] _161;
    reg [15:0] g_sr;
    wire [3:0] _4955;
    wire _5001;
    wire _5002;
    wire [4:0] _4997;
    wire _4999;
    wire _4994;
    wire _4996;
    wire _5000;
    wire _5003;
    wire [7:0] _5004;
    wire [7:0] _5005;
    wire [7:0] _162;
    reg [7:0] _4953;
    wire [3:0] _4954;
    wire _4956;
    wire [3:0] _4957;
    wire [7:0] _4959;
    wire [7:0] _4949;
    wire [7:0] _4960;
    wire [15:0] _4961;
    wire _4962;
    wire _5031;
    wire [5:0] _5013;
    wire _5018;
    wire [9:0] _5009;
    wire _5011;
    wire _5007;
    wire _5006;
    wire _5008;
    wire _5012;
    wire _5019;
    wire _5021;
    wire _5022;
    wire _5023;
    wire _5024;
    wire _5025;
    wire _5027;
    wire _5029;
    wire _163;
    reg g_len_cap;
    wire _5032;
    wire _5034;
    wire _164;
    reg g_len_known;
    wire [15:0] _1788;
    wire [15:0] _6270;
    wire [15:0] _6271;
    wire [15:0] _6272;
    wire _6245;
    wire _4852;
    wire _4851;
    wire _4850;
    wire _4849;
    wire _4848;
    wire _4847;
    wire _4846;
    wire _4842;
    wire _4841;
    wire _4840;
    wire _4839;
    wire _4838;
    wire _4837;
    wire _4836;
    wire [7:0] _5038;
    wire [7:0] _165;
    reg [7:0] _5037;
    wire [7:0] _166;
    wire _4731;
    wire _4732;
    wire [8:0] _4729;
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
    wire _4563;
    wire _4564;
    reg [8:0] _4565;
    wire _4557;
    wire _4558;
    reg [8:0] _4559;
    wire _4551;
    wire _4552;
    reg [8:0] _4553;
    wire [4:0] _5040;
    wire [4:0] _5041;
    wire [4:0] _167;
    reg [4:0] _4543;
    wire _4545;
    wire _4546;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5049;
    wire [7:0] _5047;
    wire [7:0] _5050;
    wire [7:0] _168;
    reg [7:0] _5046;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5177;
    wire [7:0] _5119;
    wire [7:0] _5117;
    wire [7:0] _5120;
    wire [7:0] _169;
    reg [7:0] _5055;
    wire _5108;
    wire [7:0] _5110;
    wire _5106;
    wire [7:0] _5107;
    wire [7:0] _5111;
    wire [1:0] _5101;
    wire [7:0] _5103;
    wire [1:0] _5099;
    wire [7:0] _5100;
    wire [7:0] _5104;
    wire [2:0] _5094;
    wire [7:0] _5096;
    wire [2:0] _5092;
    wire [7:0] _5093;
    wire [7:0] _5097;
    wire [3:0] _5087;
    wire [7:0] _5089;
    wire [3:0] _5085;
    wire [7:0] _5086;
    wire [7:0] _5090;
    wire [4:0] _5080;
    wire [7:0] _5082;
    wire [4:0] _5078;
    wire [7:0] _5079;
    wire [7:0] _5083;
    wire [5:0] _5073;
    wire [7:0] _5075;
    wire [5:0] _5071;
    wire [7:0] _5072;
    wire [7:0] _5076;
    wire [6:0] _5066;
    wire [7:0] _5068;
    wire [6:0] _5064;
    wire [7:0] _5065;
    wire [7:0] _5069;
    wire _5124;
    wire _5126;
    wire _5122;
    wire _5128;
    wire _5129;
    wire _170;
    reg f_rx_msb;
    wire [7:0] _5062;
    wire [3:0] _5057;
    wire [2:0] _5058;
    reg [7:0] _5112;
    wire [6:0] _5141;
    wire [7:0] _5142;
    wire [6:0] _5139;
    wire _5137;
    wire _5136;
    wire _5135;
    wire _5134;
    wire _5133;
    wire _5132;
    wire _5131;
    wire _5130;
    reg _5138;
    wire [7:0] _5140;
    reg [7:0] _5143;
    wire [7:0] _5144;
    wire [7:0] _171;
    reg [7:0] f_rx_sr;
    wire [7:0] _5113;
    reg [7:0] f_eng_d;
    wire _5118;
    wire _5169;
    wire _5051;
    wire _5052;
    wire _5167;
    wire [3:0] _5162;
    wire _5159;
    wire _5160;
    wire [3:0] _5163;
    wire [3:0] _5155;
    wire _5152;
    wire _5153;
    wire [3:0] _5156;
    wire _5148;
    wire [3:0] _5150;
    wire _5146;
    wire [3:0] _5157;
    wire _5145;
    wire [3:0] _5164;
    wire [3:0] _5165;
    wire [3:0] _172;
    reg [3:0] f_rx_n;
    wire _3702;
    wire _3703;
    wire [2:0] _3693;
    wire [2:0] _3692;
    wire [2:0] _3691;
    wire [2:0] _3690;
    reg [2:0] _3694;
    wire _3695;
    wire _3689;
    wire f_partial;
    wire _3697;
    wire _3704;
    wire [1:0] _3682;
    wire [1:0] _3681;
    wire [1:0] _3680;
    wire [1:0] _3679;
    reg [1:0] _3683;
    wire [1:0] f_a_rx_op;
    wire _3687;
    wire _3688;
    wire _3705;
    reg f_eng_push;
    wire _3714;
    wire _3711;
    wire _3712;
    wire _3710;
    wire _3713;
    wire _3715;
    wire _5170;
    wire _173;
    reg _3678;
    wire [7:0] _5176;
    wire _5048;
    wire _5174;
    wire _3637;
    wire _3638;
    wire _3639;
    wire _5042;
    wire _5043;
    wire _5172;
    wire _5175;
    wire _174;
    reg _3636;
    wire _3642;
    wire _3641;
    wire _3643;
    wire [7:0] _5178;
    wire [7:0] _5179;
    wire [7:0] _175;
    wire [7:0] _176;
    wire [8:0] _4532;
    wire [7:0] _5180;
    wire [7:0] _177;
    reg [7:0] _4530;
    wire _5181;
    wire _4765;
    wire _4766;
    wire _5182;
    wire _178;
    reg _4527;
    wire [8:0] _4531;
    wire [8:0] _4533;
    reg [8:0] _4547;
    wire [4:0] _5993;
    wire _5990;
    wire _3822;
    wire _3823;
    wire _3824;
    wire _3825;
    wire _3806;
    wire _3807;
    wire _3808;
    wire _3804;
    wire _3797;
    wire [2:0] _2158;
    wire [2:0] _5597;
    wire [2:0] _5598;
    wire [2:0] _5593;
    wire _5589;
    wire _5587;
    wire _5588;
    wire _5590;
    wire [2:0] _5594;
    wire _5585;
    wire [2:0] _5599;
    wire [2:0] _5600;
    wire [2:0] _5579;
    wire [2:0] _5580;
    wire [2:0] _5575;
    wire _5571;
    wire _5569;
    wire _5570;
    wire _5572;
    wire [2:0] _5576;
    wire _5567;
    wire [2:0] _5581;
    wire [7:0] _5202;
    wire [7:0] _5203;
    wire [7:0] _179;
    reg [7:0] g_lim_0;
    wire [15:0] _2180;
    wire _5211;
    wire _5212;
    wire [4:0] _5207;
    wire _5209;
    wire _5204;
    wire _5206;
    wire _5210;
    wire _5213;
    wire [7:0] _5214;
    wire [7:0] _5215;
    wire [7:0] _180;
    reg [7:0] _2174;
    wire _5223;
    wire _5224;
    wire [4:0] _5219;
    wire _5221;
    wire _5216;
    wire _5218;
    wire _5222;
    wire _5225;
    wire [7:0] _5226;
    wire [7:0] _5227;
    wire [7:0] _181;
    reg [7:0] _2171;
    wire [15:0] _2175;
    wire [14:0] _4368;
    wire [15:0] _4369;
    wire [15:0] _5228;
    wire [15:0] _5229;
    wire [15:0] _5230;
    wire [15:0] _5232;
    wire [15:0] _182;
    reg [15:0] g_sr_0;
    wire [3:0] _5194;
    wire _5240;
    wire _5241;
    wire [4:0] _5236;
    wire _5238;
    wire _5233;
    wire _5235;
    wire _5239;
    wire _5242;
    wire [7:0] _5243;
    wire [7:0] _5244;
    wire [7:0] _183;
    reg [7:0] _5192;
    wire [3:0] _5193;
    wire _5195;
    wire [3:0] _5196;
    wire [7:0] _5198;
    wire [5:0] _2192;
    wire [7:0] _5188;
    wire [7:0] _5199;
    wire [15:0] _5200;
    wire _5201;
    wire _5270;
    wire [5:0] _5252;
    wire _5257;
    wire [9:0] _5248;
    wire _5250;
    wire _5246;
    wire _5245;
    wire _5247;
    wire _5251;
    wire _5258;
    wire _5260;
    wire _5261;
    wire _5262;
    wire _5263;
    wire _5264;
    wire _5266;
    wire _5268;
    wire _184;
    reg g_len_cap_0;
    wire _5271;
    wire _5273;
    wire _185;
    reg g_len_known_0;
    wire [15:0] _2181;
    wire [15:0] _5559;
    wire [15:0] _5560;
    wire [15:0] _5561;
    wire _5534;
    wire _4796;
    wire _4795;
    wire _4794;
    wire _4793;
    wire _4792;
    wire _4791;
    wire _4790;
    wire _4786;
    wire _4785;
    wire _4784;
    wire _4783;
    wire _4782;
    wire _4781;
    wire _4780;
    wire [7:0] _2830;
    wire [7:0] _2829;
    wire [7:0] _2828;
    wire [7:0] _2827;
    wire [7:0] _2826;
    wire [7:0] _2825;
    wire [7:0] _2824;
    wire [7:0] _2823;
    wire [7:0] _2822;
    wire [7:0] _2821;
    wire [7:0] _2820;
    wire [7:0] _2819;
    wire [7:0] _2818;
    wire [7:0] _2817;
    wire [7:0] _2816;
    wire [7:0] _2815;
    reg [11:0] _2331;
    wire [11:0] _2494;
    wire [11:0] _5274;
    wire [11:0] _5275;
    wire [11:0] _186;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2495;
    wire [11:0] _2491;
    wire [11:0] _5276;
    wire [11:0] _5277;
    wire [11:0] _187;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2492;
    wire [11:0] _5278;
    wire [11:0] _188;
    reg [11:0] _2330;
    wire [11:0] _2493;
    wire [11:0] _2496;
    wire [11:0] _2497;
    wire [3:0] _5279;
    wire [3:0] _189;
    reg [3:0] _2814;
    reg [7:0] _2831;
    wire [7:0] _5283;
    wire [7:0] _190;
    reg [7:0] _5282;
    wire [7:0] _191;
    wire _4773;
    wire _4774;
    wire [7:0] _4775;
    wire _192;
    wire _3802;
    wire _3800;
    wire _3801;
    wire _3803;
    wire [7:0] _4777;
    wire [6:0] _2317;
    wire [7:0] _2318;
    wire [6:0] _2297;
    wire [7:0] _2316;
    wire [7:0] _2319;
    wire [7:0] _5288;
    wire [7:0] _5289;
    wire [7:0] _5290;
    wire [7:0] _5291;
    wire [7:0] _5284;
    wire [7:0] _5285;
    wire [7:0] _5286;
    wire [7:0] _5287;
    wire [7:0] _5292;
    wire [7:0] _193;
    reg [7:0] g_byte;
    wire [7:0] _4778;
    wire _4779;
    wire [7:0] _4787;
    wire _2296;
    wire [7:0] _4788;
    wire _4789;
    wire [2:0] _5300;
    wire [2:0] _5301;
    wire [2:0] _5302;
    wire [2:0] _5303;
    wire [2:0] _5304;
    wire [2:0] _5294;
    wire [2:0] _5295;
    wire [2:0] _5296;
    wire [2:0] _5297;
    wire [2:0] _5298;
    wire [2:0] _5305;
    wire [2:0] _5307;
    wire [2:0] _194;
    reg [2:0] g_bitpos;
    reg _4797;
    wire _4457;
    wire _5318;
    wire _5319;
    wire [4:0] _5314;
    wire _5316;
    wire _5311;
    wire _5313;
    wire _5317;
    wire _5320;
    wire [7:0] _5321;
    wire [7:0] _5322;
    wire [7:0] _195;
    reg [7:0] _5310;
    wire _5333;
    wire _5334;
    wire [4:0] _5329;
    wire _5331;
    wire _5326;
    wire _5328;
    wire _5332;
    wire _5335;
    wire [7:0] _5336;
    wire [7:0] _5337;
    wire [7:0] _196;
    reg [7:0] _5325;
    wire _5348;
    wire _5349;
    wire [4:0] _5344;
    wire _5346;
    wire _5341;
    wire _5343;
    wire _5347;
    wire _5350;
    wire [7:0] _5351;
    wire [7:0] _5352;
    wire [7:0] _197;
    reg [7:0] _5340;
    wire _5363;
    wire _5364;
    wire [4:0] _5359;
    wire _5361;
    wire _5356;
    wire _5358;
    wire _5362;
    wire _5365;
    wire [7:0] _5366;
    wire [7:0] _5367;
    wire [7:0] _198;
    reg [7:0] _5355;
    wire [31:0] _5528;
    wire [30:0] _5521;
    wire [31:0] _5523;
    wire _5514;
    wire _5515;
    wire [31:0] _5517;
    wire [30:0] _5511;
    wire [31:0] _5513;
    wire [31:0] _5518;
    wire _5375;
    wire _5376;
    wire [4:0] _5371;
    wire _5373;
    wire _5368;
    wire _5370;
    wire _5374;
    wire _5377;
    wire [7:0] _5378;
    wire [7:0] _5379;
    wire [7:0] _199;
    reg [7:0] _5255;
    wire [5:0] _5256;
    wire [5:0] _5507;
    wire _5508;
    wire _5509;
    wire [9:0] _5502;
    wire _5504;
    wire _5505;
    wire _5387;
    wire _5388;
    wire [4:0] _5383;
    wire _5385;
    wire _5380;
    wire _5382;
    wire _5386;
    wire _5389;
    wire [7:0] _5390;
    wire [7:0] _5391;
    wire [7:0] _200;
    reg [7:0] _2191;
    wire _4363;
    wire _5501;
    wire _5506;
    wire _5510;
    wire [31:0] _5519;
    wire [31:0] _5520;
    wire _5402;
    wire _5403;
    wire [4:0] _5398;
    wire _5400;
    wire _5395;
    wire _5397;
    wire _5401;
    wire _5404;
    wire [7:0] _5405;
    wire [7:0] _5406;
    wire [7:0] _201;
    reg [7:0] _5394;
    wire [5:0] _5421;
    wire [5:0] _5416;
    wire [5:0] _5417;
    wire [5:0] _5418;
    wire [5:0] _5419;
    wire [5:0] _5410;
    wire [5:0] _5411;
    wire [5:0] _5412;
    wire [5:0] _5413;
    wire [5:0] _5414;
    wire [5:0] _5420;
    wire [5:0] _5422;
    wire [5:0] _5424;
    wire [5:0] _202;
    reg [5:0] g_left;
    wire _2231;
    wire _2232;
    wire _4450;
    wire _4449;
    wire _4451;
    wire _4452;
    wire [31:0] _5524;
    wire _2161;
    wire [31:0] _5525;
    wire [31:0] _5526;
    wire _5435;
    wire _5436;
    wire [4:0] _5431;
    wire _5433;
    wire _5428;
    wire _5430;
    wire _5434;
    wire _5437;
    wire [7:0] _5438;
    wire [7:0] _5439;
    wire [7:0] _203;
    reg [7:0] _5427;
    wire _5450;
    wire _5451;
    wire [4:0] _5446;
    wire _5448;
    wire _5443;
    wire _5445;
    wire _5449;
    wire _5452;
    wire [7:0] _5453;
    wire [7:0] _5454;
    wire [7:0] _204;
    reg [7:0] _5442;
    wire _5465;
    wire _5466;
    wire [4:0] _5461;
    wire _5463;
    wire _5458;
    wire _5460;
    wire _5464;
    wire _5467;
    wire [7:0] _5468;
    wire [7:0] _5469;
    wire [7:0] _205;
    reg [7:0] _5457;
    wire _5480;
    wire _5481;
    wire [4:0] _5476;
    wire _5478;
    wire _5473;
    wire _5475;
    wire _5479;
    wire _5482;
    wire [7:0] _5483;
    wire [7:0] _5484;
    wire [7:0] _206;
    reg [7:0] _5472;
    wire [31:0] _5494;
    wire _5491;
    wire _5492;
    wire [31:0] _5495;
    wire [30:0] _5488;
    wire [31:0] _5490;
    wire [31:0] _5496;
    wire [30:0] _5485;
    wire [31:0] _5487;
    wire [31:0] _5497;
    wire [31:0] _5498;
    wire [31:0] _5499;
    wire [31:0] _5500;
    wire [31:0] _5527;
    wire [31:0] _5529;
    wire [31:0] _5531;
    wire [31:0] _207;
    reg [31:0] g_crc;
    wire _4456;
    wire _4458;
    wire _4798;
    wire _4799;
    wire _5532;
    wire _5533;
    wire _5535;
    wire _5537;
    wire _208;
    reg g_last;
    wire _3885;
    wire _3882;
    wire _3886;
    wire _5539;
    wire _5540;
    wire _5541;
    wire _5543;
    wire _209;
    reg g_prev;
    wire _2314;
    wire _5544;
    wire _5545;
    wire _210;
    reg _2310;
    wire _2306;
    wire _5547;
    wire _5549;
    wire _5551;
    wire _211;
    reg _2304;
    wire _2300;
    wire _2301;
    wire _2305;
    wire _2307;
    wire _2311;
    wire _2299;
    wire _2315;
    wire _3887;
    wire _3888;
    wire _3889;
    wire [15:0] _5562;
    wire [15:0] _5553;
    wire [15:0] _5554;
    wire [15:0] _5555;
    wire [15:0] _5556;
    wire [15:0] _5557;
    wire [15:0] _5563;
    wire [15:0] _5565;
    wire [15:0] _212;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2226;
    wire _2233;
    wire [2:0] _5582;
    wire [2:0] _5583;
    wire [2:0] _5601;
    wire [2:0] _5603;
    wire [2:0] _213;
    reg [2:0] g_run;
    wire _2159;
    wire _5611;
    wire _5612;
    wire [4:0] _5607;
    wire _5609;
    wire _5604;
    wire _5606;
    wire _5610;
    wire _5613;
    wire [7:0] _5614;
    wire [7:0] _5615;
    wire [7:0] _214;
    reg [7:0] _2150;
    wire [1:0] _2151;
    wire _2153;
    wire _2154;
    wire _2160;
    wire _3794;
    wire _3795;
    wire _3798;
    wire _2143;
    wire _2144;
    reg _2140;
    wire _2141;
    wire _2133;
    wire _2132;
    wire _2131;
    wire _2130;
    wire _2129;
    wire _2128;
    wire _2127;
    wire _2126;
    wire [2:0] _2125;
    reg _2134;
    reg _2137;
    wire _2142;
    wire _2124;
    wire _2145;
    wire _2221;
    wire _2218;
    wire _2093;
    wire [17:0] _2070;
    wire [18:0] _2064;
    reg [18:0] _2067;
    wire _2068;
    wire _2069;
    wire [18:0] _2071;
    wire [17:0] _2062;
    wire _2060;
    wire _2061;
    wire [18:0] _2063;
    wire _2072;
    wire [17:0] _2057;
    wire _2052;
    wire _2051;
    wire _2053;
    wire [16:0] _2047;
    wire _2040;
    wire [1:0] _2041;
    wire [3:0] _2042;
    wire [7:0] _2043;
    wire [15:0] _2044;
    wire [16:0] _2045;
    wire [16:0] _2038;
    wire [16:0] _2046;
    wire _2031;
    wire _5696;
    wire _5693;
    wire _5694;
    wire _5695;
    wire _2096;
    wire _2097;
    wire [15:0] _2037;
    wire [15:0] _5679;
    wire [15:0] _5680;
    wire [15:0] _5681;
    wire [15:0] _5683;
    wire [15:0] _5685;
    wire _5662;
    wire [16:0] _5654;
    reg [16:0] _5657;
    wire [16:0] _5648;
    wire [16:0] _5650;
    reg [16:0] _5653;
    wire _5626;
    wire _5627;
    wire [4:0] _5622;
    wire _5624;
    wire _5619;
    wire _5621;
    wire _5625;
    wire _5628;
    wire [7:0] _5629;
    wire [7:0] _5630;
    wire [7:0] _215;
    reg [7:0] _5618;
    wire [8:0] _5666;
    wire [7:0] _5668;
    wire [7:0] _5669;
    wire [7:0] _5670;
    wire [7:0] _5672;
    wire [7:0] _216;
    reg [7:0] _5639;
    wire [8:0] _5665;
    wire [8:0] _5667;
    wire _5673;
    wire _5674;
    wire _5675;
    wire _5677;
    wire _217;
    reg g_extra_0;
    wire [16:0] _5658;
    wire [16:0] _5644;
    wire _5659;
    wire _2099;
    wire _2100;
    wire _5642;
    wire _5641;
    wire _5643;
    wire _5660;
    wire _5663;
    wire _5640;
    wire _5664;
    wire [15:0] _5687;
    wire _5635;
    wire _5632;
    wire _5631;
    wire _5633;
    wire _5634;
    wire _5636;
    wire [15:0] _5688;
    wire [15:0] _5690;
    wire [15:0] _218;
    reg [15:0] g_ph;
    wire _2095;
    wire _2025;
    wire _2024;
    wire _2023;
    wire _2022;
    wire _2021;
    wire _2020;
    wire _2019;
    wire _2018;
    reg _2026;
    reg _2029;
    wire _2030;
    wire _2049;
    wire _2050;
    wire _2098;
    wire [17:0] _2089;
    wire _2087;
    wire _2088;
    wire [18:0] _2090;
    wire [17:0] _2085;
    wire [14:0] _2076;
    wire [15:0] _2077;
    reg [15:0] _2080;
    wire [18:0] _2082;
    wire _2083;
    wire _2084;
    wire [18:0] _2086;
    wire _2091;
    wire _5691;
    wire _5692;
    wire _5697;
    wire _5699;
    wire _219;
    reg g_hoff;
    wire _2032;
    wire [16:0] _2048;
    wire [18:0] _2054;
    wire _2055;
    wire _2056;
    wire [18:0] _2058;
    wire [17:0] _2013;
    wire [18:0] _2006;
    wire _5707;
    wire _5708;
    wire [4:0] _5703;
    wire _5705;
    wire _5700;
    wire _5702;
    wire _5706;
    wire _5709;
    wire [7:0] _5710;
    wire [7:0] _5711;
    wire [7:0] _220;
    reg [7:0] _1997;
    wire _5719;
    wire _5720;
    wire [4:0] _5715;
    wire _5717;
    wire _5712;
    wire _5714;
    wire _5718;
    wire _5721;
    wire [7:0] _5722;
    wire [7:0] _5723;
    wire [7:0] _221;
    reg [7:0] _1994;
    wire [15:0] _1998;
    wire [14:0] _1999;
    wire [15:0] _2000;
    wire [18:0] _2001;
    wire [16:0] _2002;
    wire [18:0] _2004;
    wire [18:0] _2007;
    reg [18:0] _2010;
    wire _2011;
    wire _2012;
    wire [18:0] _2014;
    wire _2059;
    wire _2073;
    wire _761;
    wire _1988;
    wire _1987;
    wire _1989;
    wire _2074;
    wire _2092;
    wire _2094;
    wire _2217;
    wire _2219;
    wire _2222;
    wire [1:0] _1981;
    wire _1983;
    wire _1984;
    wire _1985;
    wire _1977;
    reg _1974;
    wire _1967;
    wire _1966;
    wire _1965;
    wire _1964;
    wire _1963;
    wire _1962;
    wire _1961;
    wire _1960;
    wire _5731;
    wire _5732;
    wire [4:0] _5727;
    wire _5729;
    wire _5724;
    wire _5726;
    wire _5730;
    wire _5733;
    wire [7:0] _5734;
    wire [7:0] _5735;
    wire [7:0] _222;
    reg [7:0] _1958;
    wire [2:0] _1959;
    reg _1968;
    reg _1971;
    wire _1975;
    wire _1976;
    wire _1978;
    wire _1986;
    wire _2223;
    wire _1955;
    wire _2224;
    wire _2215;
    wire _5974;
    wire _2441;
    wire _5806;
    wire _5807;
    wire _5803;
    wire _5804;
    wire _5808;
    wire _5810;
    wire _1546;
    wire [11:0] _5761;
    wire [11:0] _5762;
    wire [11:0] _5763;
    wire [11:0] _5764;
    wire [11:0] _5750;
    wire [11:0] _5751;
    wire [11:0] _5765;
    wire [11:0] _223;
    reg [11:0] _5745;
    wire [11:0] _5769;
    wire [11:0] _5770;
    wire [7:0] _5746;
    wire [15:0] _5747;
    wire [11:0] _5748;
    wire [11:0] _5766;
    wire [11:0] _5767;
    wire [11:0] _5768;
    wire [11:0] _5771;
    wire [11:0] _224;
    reg [11:0] _1533;
    wire [12:0] _1534;
    wire _1540;
    wire _1541;
    wire _5777;
    wire _5778;
    wire _5773;
    wire _5775;
    wire _5779;
    wire _225;
    reg _1530;
    wire _5783;
    wire _226;
    reg _5782;
    wire _5784;
    wire _5785;
    wire _227;
    reg _2808;
    wire _5786;
    wire _228;
    wire _1542;
    wire _1543;
    wire _1544;
    wire _5790;
    wire _5791;
    wire _5788;
    wire _5792;
    wire _229;
    reg _5758;
    wire _5759;
    wire _5754;
    wire _5752;
    wire _5755;
    wire _5760;
    wire _5799;
    wire _5800;
    wire _1519;
    wire _1520;
    wire _5795;
    wire _5741;
    wire _5737;
    wire _5738;
    wire _5739;
    wire _5742;
    wire _5797;
    wire _5801;
    wire _230;
    reg _1527;
    wire _1545;
    wire _1547;
    wire _5812;
    wire _5814;
    wire _231;
    reg _2478;
    wire _2473;
    wire _2474;
    wire _2470;
    wire _2471;
    wire _2472;
    wire _2475;
    wire f_pkt_gh;
    wire _5954;
    wire _5952;
    wire _5946;
    wire _2465;
    wire _2466;
    wire _1912;
    wire _1913;
    wire [12:0] _1907;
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
    wire [7:0] _232;
    reg [7:0] _1903;
    wire _5834;
    wire _5835;
    wire [4:0] _5830;
    wire _5832;
    wire _5827;
    wire _5829;
    wire _5833;
    wire _5836;
    wire [7:0] _5837;
    wire [7:0] _5838;
    wire [7:0] _233;
    reg [7:0] _1900;
    wire [15:0] _1904;
    wire [11:0] _1905;
    wire [12:0] _1906;
    wire [12:0] f_pkt_addr1;
    wire _1909;
    wire _1910;
    wire _5846;
    wire _5847;
    wire [4:0] _5842;
    wire _5844;
    wire _5839;
    wire _5841;
    wire _5845;
    wire _5848;
    wire [7:0] _5849;
    wire [7:0] _5850;
    wire [7:0] _234;
    reg [7:0] _1894;
    wire [15:0] _1895;
    wire [11:0] _1896;
    wire [11:0] _5864;
    wire [11:0] _5861;
    wire _5859;
    wire [11:0] _5862;
    wire _1885;
    wire f_pkt_wr1;
    wire _5852;
    wire _5854;
    wire _5856;
    wire _235;
    reg f_pkt_wv1;
    wire _1864;
    wire _1887;
    wire _1859;
    wire _1853;
    wire [2:0] _1847;
    wire _1842;
    wire g_tx_bit_0;
    wire _1843;
    wire _1844;
    wire _1845;
    wire [2:0] _1848;
    wire _1850;
    wire _1851;
    wire _1812;
    wire _1852;
    wire _1854;
    reg _1857;
    wire _1808;
    wire _1809;
    wire _1858;
    wire f_pkt_push1;
    wire _1888;
    wire f_pkt_acc1;
    wire [11:0] _5865;
    wire [11:0] _5867;
    wire [11:0] _236;
    reg [11:0] _1891;
    wire _1897;
    wire _1911;
    wire _1914;
    wire _5874;
    wire _5876;
    wire _5878;
    wire _237;
    reg _2461;
    wire _2462;
    wire _2457;
    wire _5880;
    wire _5882;
    wire _238;
    reg _2450;
    wire _2446;
    wire _2447;
    wire _2451;
    wire _2453;
    wire _2458;
    wire _2463;
    wire f_pkt_tx_req1;
    wire _2467;
    wire _2286;
    wire _2287;
    wire [12:0] _2281;
    wire _5890;
    wire _5891;
    wire [4:0] _5886;
    wire _5888;
    wire _5883;
    wire _5885;
    wire _5889;
    wire _5892;
    wire [7:0] _5893;
    wire [7:0] _5894;
    wire [7:0] _239;
    reg [7:0] _2277;
    wire _5902;
    wire _5903;
    wire [4:0] _5898;
    wire _5900;
    wire _5895;
    wire _5897;
    wire _5901;
    wire _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _240;
    reg [7:0] _2274;
    wire [15:0] _2278;
    wire [11:0] _2279;
    wire [12:0] _2280;
    wire [12:0] f_pkt_addr0;
    wire _2283;
    wire _2284;
    wire _5914;
    wire _5915;
    wire [4:0] _5910;
    wire _5912;
    wire _5907;
    wire _5909;
    wire _5913;
    wire _5916;
    wire [7:0] _5917;
    wire [7:0] _5918;
    wire [7:0] _241;
    reg [7:0] _2268;
    wire [15:0] _2269;
    wire [11:0] _2270;
    wire [11:0] _5926;
    wire [11:0] _5923;
    wire _5921;
    wire [11:0] _5924;
    wire [11:0] _5927;
    wire [11:0] _5929;
    wire [11:0] _242;
    reg [11:0] _2265;
    wire _2271;
    wire _2285;
    wire _2288;
    wire _2436;
    wire _2431;
    wire _2426;
    wire _5937;
    wire _5939;
    wire _243;
    reg _2424;
    wire _2420;
    wire _2421;
    wire _2425;
    wire _2427;
    wire _2432;
    wire _2437;
    wire f_pkt_tx_req0;
    wire _2443;
    wire _2444;
    wire _2445;
    wire f_pkt_g1;
    wire [1:0] _5942;
    wire [1:0] _5944;
    wire [1:0] _244;
    reg [1:0] _1883;
    wire _2259;
    wire _1879;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2257;
    wire _2261;
    wire _2252;
    wire f_pkt_push0;
    wire _2262;
    wire f_pkt_acc0;
    wire _5948;
    wire _5950;
    wire _245;
    reg f_pkt_wv0;
    wire _2439;
    wire _2440;
    wire _5951;
    wire _5953;
    wire _5955;
    wire _5957;
    wire _246;
    reg _1867;
    wire _2418;
    wire _1869;
    wire f_fetch_rd;
    wire _1871;
    wire _1878;
    wire _2417;
    wire _2419;
    wire f_pkt_g0;
    wire _5958;
    wire _5960;
    wire _5962;
    wire _247;
    reg _2435;
    wire _5967;
    wire _5963;
    wire _5964;
    wire _5965;
    wire _5969;
    wire _5920;
    wire _5971;
    wire _5933;
    wire _5931;
    wire _5934;
    wire _5935;
    wire _5973;
    wire _248;
    reg _2430;
    wire _5975;
    wire _249;
    wire _2210;
    wire _5983;
    wire _5984;
    wire [4:0] _5979;
    wire _5981;
    wire _5976;
    wire _5978;
    wire _5982;
    wire _5985;
    wire [7:0] _5986;
    wire [7:0] _5987;
    wire [7:0] _250;
    reg [7:0] _2208;
    wire _2209;
    wire _2211;
    wire _1980;
    wire _2212;
    wire _2213;
    wire _2214;
    wire _2216;
    wire _2225;
    wire _3799;
    wire _3805;
    wire _3809;
    wire _3826;
    wire _3791;
    wire _3789;
    wire _3792;
    wire _5988;
    wire _5989;
    wire _251;
    wire _5991;
    wire [4:0] _5994;
    wire [4:0] _252;
    reg [4:0] _4524;
    reg [8:0] _4734;
    wire [7:0] _4735;
    wire _4829;
    wire _4830;
    wire [7:0] _4831;
    wire _253;
    wire _3818;
    wire _3816;
    wire _3817;
    wire _3819;
    wire [7:0] _4833;
    wire [6:0] _1943;
    wire [7:0] _1944;
    wire [6:0] _1923;
    wire [7:0] _1942;
    wire [7:0] _1945;
    wire [7:0] _5999;
    wire [7:0] _6000;
    wire [7:0] _6001;
    wire [7:0] _6002;
    wire [7:0] _5995;
    wire [7:0] _5996;
    wire [7:0] _5997;
    wire [7:0] _5998;
    wire [7:0] _6003;
    wire [7:0] _254;
    reg [7:0] g_byte_0;
    wire [7:0] _4834;
    wire _4835;
    wire [7:0] _4843;
    wire _1922;
    wire [7:0] _4844;
    wire _4845;
    wire [2:0] _6011;
    wire [5:0] _1799;
    wire [5:0] _1795;
    wire _1800;
    wire _1801;
    wire [9:0] _1791;
    wire _1793;
    wire _1794;
    wire _1802;
    wire _1803;
    wire [2:0] _6012;
    wire [2:0] _6013;
    wire [2:0] _6014;
    wire [2:0] _6015;
    wire [2:0] _6005;
    wire [2:0] _6006;
    wire [2:0] _6007;
    wire [2:0] _6008;
    wire [2:0] _6009;
    wire [2:0] _6016;
    wire [2:0] _6018;
    wire [2:0] _255;
    reg [2:0] g_bitpos_0;
    reg _4853;
    wire _4317;
    wire _6029;
    wire _6030;
    wire [4:0] _6025;
    wire _6027;
    wire _6022;
    wire _6024;
    wire _6028;
    wire _6031;
    wire [7:0] _6032;
    wire [7:0] _6033;
    wire [7:0] _256;
    reg [7:0] _6021;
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
    wire [7:0] _257;
    reg [7:0] _6036;
    wire _6059;
    wire _6060;
    wire [4:0] _6055;
    wire _6057;
    wire _6052;
    wire _6054;
    wire _6058;
    wire _6061;
    wire [7:0] _6062;
    wire [7:0] _6063;
    wire [7:0] _258;
    reg [7:0] _6051;
    wire _6074;
    wire _6075;
    wire [4:0] _6070;
    wire _6072;
    wire _6067;
    wire _6069;
    wire _6073;
    wire _6076;
    wire [7:0] _6077;
    wire [7:0] _6078;
    wire [7:0] _259;
    reg [7:0] _6066;
    wire [31:0] _6239;
    wire [30:0] _6232;
    wire [31:0] _6234;
    wire _6225;
    wire _6226;
    wire [31:0] _6228;
    wire [30:0] _6222;
    wire [31:0] _6224;
    wire [31:0] _6229;
    wire _6086;
    wire _6087;
    wire [4:0] _6082;
    wire _6084;
    wire _6079;
    wire _6081;
    wire _6085;
    wire _6088;
    wire [7:0] _6089;
    wire [7:0] _6090;
    wire [7:0] _260;
    reg [7:0] _5016;
    wire [5:0] _5017;
    wire [5:0] _6218;
    wire _6219;
    wire _6220;
    wire [9:0] _6213;
    wire _6215;
    wire _6216;
    wire _6098;
    wire _6099;
    wire [4:0] _6094;
    wire _6096;
    wire _6091;
    wire _6093;
    wire _6097;
    wire _6100;
    wire [7:0] _6101;
    wire [7:0] _6102;
    wire [7:0] _261;
    reg [7:0] _1798;
    wire _4223;
    wire _6212;
    wire _6217;
    wire _6221;
    wire [31:0] _6230;
    wire _1769;
    wire _1790;
    wire [31:0] _6231;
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
    wire [7:0] _262;
    reg [7:0] _6105;
    wire [5:0] _6132;
    wire [5:0] _6127;
    wire [5:0] _6128;
    wire [5:0] _6129;
    wire [5:0] _6130;
    wire [5:0] _6121;
    wire [5:0] _6122;
    wire [5:0] _6123;
    wire [5:0] _6124;
    wire [5:0] _6125;
    wire [5:0] _6131;
    wire [5:0] _6133;
    wire [5:0] _6135;
    wire [5:0] _263;
    reg [5:0] g_left_0;
    wire _1838;
    wire _1839;
    wire _4310;
    wire _4309;
    wire _4311;
    wire _4312;
    wire [31:0] _6235;
    wire _1768;
    wire [31:0] _6236;
    wire [31:0] _6237;
    wire _6146;
    wire _6147;
    wire [4:0] _6142;
    wire _6144;
    wire _6139;
    wire _6141;
    wire _6145;
    wire _6148;
    wire [7:0] _6149;
    wire [7:0] _6150;
    wire [7:0] _264;
    reg [7:0] _6138;
    wire _6161;
    wire _6162;
    wire [4:0] _6157;
    wire _6159;
    wire _6154;
    wire _6156;
    wire _6160;
    wire _6163;
    wire [7:0] _6164;
    wire [7:0] _6165;
    wire [7:0] _265;
    reg [7:0] _6153;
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
    wire [7:0] _266;
    reg [7:0] _6168;
    wire _6191;
    wire _6192;
    wire [4:0] _6187;
    wire _6189;
    wire _6184;
    wire _6186;
    wire _6190;
    wire _6193;
    wire [7:0] _6194;
    wire [7:0] _6195;
    wire [7:0] _267;
    reg [7:0] _6183;
    wire [31:0] _6205;
    wire _6202;
    wire _6203;
    wire [31:0] _6206;
    wire [30:0] _6199;
    wire [31:0] _6201;
    wire [31:0] _6207;
    wire [30:0] _6196;
    wire [31:0] _6198;
    wire [31:0] _6208;
    wire [31:0] _6209;
    wire [31:0] _6210;
    wire [31:0] _6211;
    wire [31:0] _6238;
    wire [31:0] _6240;
    wire [31:0] _6242;
    wire [31:0] _268;
    reg [31:0] g_crc_0;
    wire _4316;
    wire _4318;
    wire _4854;
    wire _4855;
    wire _6243;
    wire _6244;
    wire _6246;
    wire _6248;
    wire _269;
    reg g_last_0;
    wire _3924;
    wire _3921;
    wire _3925;
    wire _6250;
    wire _6251;
    wire _6252;
    wire _6254;
    wire _270;
    reg g_prev_0;
    wire _1940;
    wire _6255;
    wire _6256;
    wire _271;
    reg _1936;
    wire _1932;
    wire _6258;
    wire _6260;
    wire _6262;
    wire _272;
    reg _1930;
    wire _1926;
    wire _1927;
    wire _1931;
    wire _1933;
    wire _1937;
    wire _1925;
    wire _1941;
    wire _3926;
    wire _3927;
    wire _3928;
    wire [15:0] _6273;
    wire [15:0] _6264;
    wire [15:0] _6265;
    wire [15:0] _6266;
    wire [15:0] _6267;
    wire [15:0] _6268;
    wire [15:0] _6274;
    wire [15:0] _6276;
    wire [15:0] _273;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1833;
    wire _1840;
    wire [2:0] _6293;
    wire [2:0] _6294;
    wire [2:0] _6312;
    wire [2:0] _6314;
    wire [2:0] _274;
    reg [2:0] g_run_0;
    wire _1766;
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
    wire [7:0] _275;
    reg [7:0] _1757;
    wire [1:0] _1758;
    wire _1760;
    wire _1761;
    wire _1767;
    wire _3810;
    wire _3811;
    wire _3814;
    wire _1750;
    wire _1751;
    reg _1747;
    wire _1748;
    wire _1740;
    wire _1739;
    wire _1738;
    wire _1737;
    wire _1736;
    wire _1735;
    wire _1734;
    wire _1733;
    wire [2:0] _1732;
    reg _1741;
    reg _1744;
    wire _1749;
    wire _1731;
    wire _1752;
    wire _1828;
    wire _1706;
    wire _1707;
    wire _1825;
    wire _1824;
    wire _1826;
    wire _1829;
    wire _1830;
    wire _1831;
    wire _1822;
    wire _1821;
    wire _1823;
    wire _1832;
    wire _3815;
    wire _3821;
    wire _6327;
    wire _6328;
    wire _6329;
    wire _6333;
    wire _5858;
    wire _6335;
    wire _5871;
    wire _5869;
    wire _5872;
    wire _5873;
    wire _6337;
    wire _276;
    reg _2456;
    wire _6339;
    wire _277;
    wire _1817;
    wire _6347;
    wire _6348;
    wire [4:0] _6343;
    wire _6345;
    wire _6340;
    wire _6342;
    wire _6346;
    wire _6349;
    wire [7:0] _6350;
    wire [7:0] _6351;
    wire [7:0] _278;
    reg [7:0] _1815;
    wire _1816;
    wire _1818;
    wire _1819;
    wire _1820;
    wire _4898;
    wire _4897;
    wire _4899;
    wire _4900;
    wire _4902;
    wire [15:0] _6362;
    wire [15:0] _6364;
    wire [15:0] _279;
    reg [15:0] g_ph_0;
    wire _1702;
    wire _1632;
    wire _1631;
    wire _1630;
    wire _1629;
    wire _1628;
    wire _1627;
    wire _1626;
    wire [7:0] _281;
    reg [7:0] _1624;
    wire _1625;
    reg _1633;
    reg _1636;
    wire _1637;
    wire _1656;
    wire _1657;
    wire _1705;
    wire [17:0] _1696;
    wire _1694;
    wire _1695;
    wire [18:0] _1697;
    wire [17:0] _1692;
    wire [14:0] _1683;
    wire [15:0] _1684;
    reg [15:0] _1687;
    wire [18:0] _1689;
    wire _1690;
    wire _1691;
    wire [18:0] _1693;
    wire _1698;
    wire _6365;
    wire _6366;
    wire _6371;
    wire _6373;
    wire _282;
    reg g_hoff_0;
    wire _1639;
    wire [16:0] _1655;
    wire [18:0] _1661;
    wire _1662;
    wire _1663;
    wire [18:0] _1665;
    wire [17:0] _1617;
    wire [18:0] _1610;
    wire _6381;
    wire _6382;
    wire [4:0] _6377;
    wire _6379;
    wire _6374;
    wire _6376;
    wire _6380;
    wire _6383;
    wire [7:0] _6384;
    wire [7:0] _6385;
    wire [7:0] _283;
    reg [7:0] _1601;
    wire _6393;
    wire _6394;
    wire [4:0] _6389;
    wire _6391;
    wire _6386;
    wire _6388;
    wire _6392;
    wire _6395;
    wire [7:0] _6396;
    wire [7:0] _6397;
    wire [7:0] _284;
    reg [7:0] _1598;
    wire [15:0] _1602;
    wire [14:0] _1603;
    wire [15:0] _1604;
    wire [18:0] _1605;
    wire [16:0] _1606;
    wire [18:0] _1608;
    wire [18:0] _1611;
    reg [18:0] _1614;
    wire _1615;
    wire _1616;
    wire [18:0] _1618;
    wire _1666;
    wire _1680;
    wire _775;
    wire _1592;
    wire _1591;
    wire _1593;
    wire _1681;
    wire _1699;
    wire _1701;
    wire _1727;
    wire [1:0] _1585;
    wire _1587;
    wire _1588;
    wire _1589;
    wire _1581;
    reg _1578;
    wire _1571;
    wire _1570;
    wire _1569;
    wire _1568;
    wire _1567;
    wire _1566;
    wire _1565;
    wire _1564;
    wire _6405;
    wire _6406;
    wire [4:0] _6401;
    wire _6403;
    wire _6398;
    wire _6400;
    wire _6404;
    wire _6407;
    wire [7:0] _6408;
    wire [7:0] _6409;
    wire [7:0] _285;
    reg [7:0] _1562;
    wire [2:0] _1563;
    reg _1572;
    reg _1575;
    wire _1579;
    wire _1580;
    wire _1582;
    wire _1590;
    wire _1730;
    wire _1559;
    wire _1753;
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
    wire [7:0] _286;
    reg [7:0] _1556;
    wire _1557;
    wire _1553;
    wire _1558;
    wire _1754;
    wire [1:0] _6483;
    wire _1811;
    wire [1:0] _6485;
    wire _6119;
    wire [1:0] _6492;
    wire _3898;
    wire [1:0] _6499;
    wire _3649;
    wire _3650;
    wire [1:0] _6501;
    wire [1:0] _287;
    reg [1:0] g_mode;
    wire _1584;
    wire _2452;
    wire [1:0] _6502;
    wire [1:0] _288;
    wire _6510;
    wire _6511;
    wire [4:0] _6506;
    wire _6508;
    wire _6503;
    wire _6505;
    wire _6509;
    wire _6512;
    wire [7:0] _6513;
    wire _4037;
    wire _4038;
    wire [7:0] _6514;
    wire [7:0] _289;
    reg [7:0] _1952;
    wire _1953;
    wire _3860;
    wire _3861;
    wire _3863;
    wire _3865;
    wire _3869;
    wire _3870;
    wire _3873;
    wire [1:0] _6528;
    wire [1:0] _6580;
    wire _2204;
    wire [1:0] _6582;
    wire _5408;
    wire [1:0] _6589;
    wire _3859;
    wire [1:0] _6596;
    wire [2:0] _2570;
    wire [2:0] _2569;
    wire [2:0] _2568;
    wire [2:0] _2567;
    reg [2:0] _2571;
    wire _2563;
    wire _2562;
    wire _2561;
    wire _2560;
    reg _2564;
    wire _6515;
    wire _6516;
    wire [2:0] _6518;
    wire [2:0] _290;
    wire _3607;
    wire _3608;
    wire [1:0] _6598;
    wire [1:0] _291;
    reg [1:0] g_mode_0;
    wire _1949;
    wire _1954;
    wire _2147;
    wire _2162;
    wire _2183;
    wire _2196;
    wire _2202;
    wire _2251;
    wire _3600;
    wire _4508;
    wire [5:0] _6601;
    wire _6600;
    wire [5:0] _6602;
    wire [5:0] _6603;
    wire [5:0] _292;
    reg [5:0] _1358;
    wire _3601;
    wire _4509;
    wire _293;
    wire _4538;
    wire _4540;
    wire _6604;
    wire [5:0] _6610;
    reg [5:0] _6613;
    wire [5:0] _294;
    wire f_tx_empty;
    wire _6620;
    wire _6622;
    wire _6617;
    wire [1:0] _3786;
    wire [111:0] _861;
    wire [1:0] _3784;
    wire [111:0] _855;
    wire [1:0] _3783;
    wire [1:0] _3782;
    wire [1:0] _3781;
    reg [1:0] _3785;
    wire [1:0] f_a_tx_op;
    wire _6615;
    wire _6618;
    wire _6619;
    wire _6623;
    wire _295;
    reg f_tx_last;
    wire _969;
    wire _968;
    wire _970;
    wire _971;
    wire _972;
    wire [3:0] _966;
    reg _973;
    wire _974;
    wire [15:0] _961;
    wire _963;
    wire [15:0] _952;
    wire [16:0] _953;
    wire [16:0] _954;
    reg [16:0] _957;
    wire _958;
    wire _959;
    wire [15:0] _948;
    wire _950;
    wire [16:0] _941;
    wire [15:0] _899;
    wire [16:0] _900;
    wire [16:0] _942;
    reg [16:0] _945;
    wire [16:0] _897;
    wire _946;
    wire _947;
    wire _951;
    wire _960;
    wire [15:0] _6644;
    wire [15:0] _6638;
    wire _6634;
    wire _6635;
    wire _6636;
    wire [15:0] _6639;
    wire _6631;
    wire _6632;
    wire [15:0] _6645;
    wire [15:0] _6647;
    wire [15:0] _296;
    reg [15:0] _415;
    wire _1202;
    wire [2:0] _1204;
    wire _1199;
    wire [2:0] _1201;
    wire _1205;
    wire [2:0] _1206;
    wire _1194;
    wire [2:0] _1196;
    wire _1191;
    wire [2:0] _1193;
    wire _1197;
    wire [2:0] _1198;
    wire _1207;
    wire [2:0] _1208;
    wire _1184;
    wire [2:0] _1186;
    wire _1181;
    wire [2:0] _1183;
    wire _1187;
    wire [2:0] _1188;
    wire _1176;
    wire [2:0] _1178;
    wire [111:0] _1171;
    wire [7:0] _1172;
    wire _1173;
    wire [2:0] _1175;
    wire _1179;
    wire [2:0] _1180;
    wire _1189;
    wire [2:0] _1190;
    wire _1209;
    wire [2:0] _1210;
    reg [2:0] f_adjage3;
    wire _1075;
    wire [2:0] _1077;
    wire _1072;
    wire [2:0] _1074;
    wire _1078;
    wire [2:0] _1079;
    wire _1067;
    wire [2:0] _1069;
    wire _1064;
    wire [2:0] _1066;
    wire _1070;
    wire [2:0] _1071;
    wire _1080;
    wire [2:0] _1081;
    wire _1057;
    wire [2:0] _1059;
    wire _1054;
    wire [2:0] _1056;
    wire _1060;
    wire [2:0] _1061;
    wire _1049;
    wire [2:0] _1051;
    wire [111:0] _1041;
    wire [7:0] _1045;
    wire _1046;
    wire [2:0] _1048;
    wire _1052;
    wire [2:0] _1053;
    wire _1062;
    wire [2:0] _1063;
    wire _1082;
    wire [2:0] _1083;
    reg [2:0] f_adjage2;
    wire _932;
    wire [2:0] _934;
    wire _929;
    wire [2:0] _931;
    wire _935;
    wire [2:0] _936;
    wire _924;
    wire [2:0] _926;
    wire _921;
    wire [2:0] _923;
    wire _927;
    wire [2:0] _928;
    wire _937;
    wire [2:0] _938;
    wire _914;
    wire [2:0] _916;
    wire _911;
    wire [2:0] _913;
    wire _917;
    wire [2:0] _918;
    wire _906;
    wire [2:0] _908;
    wire [111:0] _898;
    wire [7:0] _902;
    wire _903;
    wire [2:0] _905;
    wire _909;
    wire [2:0] _910;
    wire _919;
    wire [2:0] _920;
    wire _939;
    wire [2:0] _940;
    reg [2:0] f_adjage1;
    wire [2:0] _674;
    wire [2:0] _671;
    wire _6649;
    wire [2:0] _6651;
    wire _6648;
    wire [2:0] _6652;
    wire [2:0] _297;
    reg [2:0] f_tage0;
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
    wire _6654;
    wire [2:0] _6656;
    wire _6653;
    wire [2:0] _6657;
    wire [2:0] _298;
    reg [2:0] f_tage1;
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
    wire [2:0] _620;
    wire [2:0] _617;
    wire _6659;
    wire [2:0] _6661;
    wire _6658;
    wire [2:0] _6662;
    wire [2:0] _299;
    reg [2:0] f_tage2;
    wire _612;
    wire _613;
    wire _607;
    wire _614;
    wire _615;
    wire [2:0] _618;
    wire _604;
    wire _605;
    wire _603;
    wire _606;
    wire [2:0] _621;
    wire _600;
    wire _601;
    wire [2:0] _622;
    wire _598;
    wire [2:0] _623;
    wire [2:0] _594;
    wire [2:0] _591;
    wire _6664;
    wire [2:0] _6666;
    wire _6663;
    wire [2:0] _6667;
    wire [2:0] _300;
    reg [2:0] f_tage3;
    wire _586;
    wire _587;
    wire _581;
    wire _588;
    wire _589;
    wire [2:0] _592;
    wire _578;
    wire _579;
    wire _577;
    wire _580;
    wire [2:0] _595;
    wire _574;
    wire _575;
    wire [2:0] _596;
    wire _572;
    wire [2:0] _597;
    wire _624;
    wire [2:0] _625;
    wire _680;
    wire [2:0] _681;
    wire [2:0] _564;
    wire [2:0] _561;
    wire _6669;
    wire [2:0] _6671;
    wire _6668;
    wire [2:0] _6672;
    wire [2:0] _301;
    reg [2:0] f_tage4;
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
    wire _6674;
    wire [2:0] _6676;
    wire _6673;
    wire [2:0] _6677;
    wire [2:0] _302;
    reg [2:0] f_tage5;
    wire _530;
    wire _531;
    wire _525;
    wire _532;
    wire _533;
    wire [2:0] _536;
    wire _522;
    wire _523;
    wire _521;
    wire _524;
    wire [2:0] _539;
    wire _518;
    wire _519;
    wire [2:0] _540;
    wire _516;
    wire [2:0] _541;
    wire _568;
    wire [2:0] _569;
    wire [2:0] _510;
    wire [2:0] _507;
    wire _6679;
    wire [2:0] _6681;
    wire _6678;
    wire [2:0] _6682;
    wire [2:0] _303;
    reg [2:0] f_tage6;
    wire _502;
    wire _503;
    wire _497;
    wire _504;
    wire _505;
    wire [2:0] _508;
    wire _494;
    wire _495;
    wire _493;
    wire _496;
    wire [2:0] _511;
    wire _490;
    wire _491;
    wire [2:0] _512;
    wire _488;
    wire [2:0] _513;
    wire [2:0] _484;
    wire [2:0] _481;
    wire _6684;
    wire [2:0] _6686;
    wire _6683;
    wire [2:0] _6687;
    wire [2:0] _304;
    reg [2:0] f_tage7;
    wire _462;
    wire _463;
    wire _457;
    wire _464;
    wire _479;
    wire [2:0] _482;
    wire _454;
    wire _455;
    wire _453;
    wire _456;
    wire [2:0] _485;
    wire _450;
    wire _451;
    wire [2:0] _486;
    wire _6690;
    wire [127:0] _6691;
    wire _6688;
    wire [127:0] _6692;
    wire [127:0] _305;
    reg [127:0] _372;
    wire _439;
    wire _440;
    wire [127:0] _441;
    wire _6695;
    wire [127:0] _6696;
    wire _6693;
    wire [127:0] _6697;
    wire [127:0] _306;
    reg [127:0] _369;
    wire _435;
    wire _436;
    wire [127:0] _437;
    wire _6700;
    wire [127:0] _6701;
    wire _6698;
    wire [127:0] _6702;
    wire [127:0] _307;
    reg [127:0] _366;
    wire _431;
    wire _432;
    wire [127:0] _433;
    wire _427;
    wire _428;
    wire [127:0] _429;
    wire [511:0] _442;
    wire [111:0] _443;
    wire [7:0] _447;
    wire _448;
    wire [2:0] _487;
    wire _514;
    wire [2:0] _515;
    wire _570;
    wire [2:0] _571;
    wire _682;
    wire [2:0] _683;
    reg [2:0] f_adjage0;
    reg [2:0] _6641;
    wire [2:0] _6643;
    wire [15:0] _6717;
    wire [15:0] _6714;
    wire _6710;
    wire _6711;
    wire [8:0] _476;
    wire _477;
    wire [5:0] _474;
    wire [5:0] _473;
    wire _475;
    wire [8:0] _6703;
    wire [8:0] _6704;
    wire [8:0] _6706;
    wire [8:0] _308;
    reg [8:0] _469;
    wire [2:0] _470;
    wire _472;
    wire [1:0] _466;
    reg f_tick;
    wire _6712;
    wire [15:0] _6715;
    wire _6707;
    wire _6708;
    wire [15:0] _6718;
    wire [15:0] _6720;
    wire [15:0] _309;
    reg [15:0] _412;
    wire [1:0] _893;
    reg [15:0] _894;
    wire _896;
    wire _964;
    reg [7:0] _397;
    wire [7:0] f_chg_now;
    wire _6722;
    wire [7:0] _6724;
    wire _6721;
    wire [7:0] _6725;
    wire [7:0] _6727;
    wire [7:0] _310;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _887;
    wire _889;
    wire _890;
    wire [7:0] f_chgmask1;
    wire _886;
    wire _891;
    wire [7:0] _880;
    wire [7:0] _878;
    wire [7:0] _312;
    reg [7:0] _378;
    reg [7:0] _381;
    wire [7:0] _879;
    wire [7:0] _881;
    wire _883;
    wire [111:0] _849;
    wire f_valid1;
    wire _884;
    wire _892;
    wire _965;
    wire _975;
    wire _1014;
    wire _1015;
    wire _1019;
    wire f_fire1;
    wire [1:0] _1168;
    wire [1:0] f_winner;
    reg [2:0] _6628;
    wire [2:0] f_a_rst;
    wire _6728;
    wire _2531;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6729;
    wire [15:0] _6739;
    wire [15:0] _6741;
    wire [15:0] _313;
    reg [15:0] f_clk0;
    wire [1:0] _2742;
    reg [15:0] _2743;
    wire [15:0] _2741;
    wire _2744;
    wire [63:0] _465;
    wire _2739;
    wire _2737;
    wire _2738;
    wire _2740;
    wire _2745;
    wire _2750;
    wire _2772;
    wire f_viol_now;
    wire [2:0] _6747;
    wire [2:0] _6750;
    wire _6743;
    wire [2:0] _6751;
    wire _6742;
    wire [2:0] _6754;
    wire [2:0] _6756;
    wire [2:0] _314;
    reg [2:0] f_beat;
    wire _6759;
    wire [127:0] _6760;
    wire _6757;
    wire [127:0] _6761;
    wire [127:0] _315;
    reg [127:0] _363;
    wire [511:0] _373;
    wire [111:0] _374;
    wire f_valid0;
    wire _388;
    wire _405;
    wire _708;
    wire _787;
    wire _834;
    wire f_in_eval;
    wire _835;
    wire _844;
    wire f_fire0;
    wire _1254;
    wire _1255;
    wire _1355;
    wire [1:0] _7025;
    wire _7010;
    wire [1:0] _7012;
    wire _7008;
    wire [1:0] _7026;
    wire _7007;
    wire [1:0] _7029;
    wire _6764;
    wire _6763;
    wire _6765;
    wire _6766;
    wire _316;
    reg _2529;
    wire [1:0] _7031;
    wire [5:0] _6769;
    wire _6768;
    wire [5:0] _6770;
    wire [5:0] _6771;
    wire [5:0] _317;
    reg [5:0] _2522;
    wire [6:0] _2523;
    wire _2524;
    wire [5:0] _6774;
    wire _6773;
    wire [5:0] _6775;
    wire [5:0] _6776;
    wire [5:0] _318;
    reg [5:0] _2517;
    wire gnd;
    wire [6:0] _2518;
    wire _2519;
    wire _2525;
    wire [7:0] _6783;
    wire [7:0] _6784;
    wire [7:0] _319;
    reg [7:0] _6779;
    wire [7:0] _6791;
    wire [7:0] _6792;
    wire [7:0] _320;
    reg [7:0] _6787;
    wire [7:0] _6799;
    wire [7:0] _6800;
    wire [7:0] _321;
    reg [7:0] _6795;
    wire [7:0] _6807;
    wire [7:0] _6808;
    wire [7:0] _322;
    reg [7:0] _6803;
    wire [31:0] _6996;
    wire [31:0] _6994;
    wire [31:0] _6923;
    wire [30:0] _6921;
    wire [31:0] _6922;
    wire [31:0] _6924;
    wire [30:0] _6918;
    wire [31:0] _6919;
    wire [30:0] _6911;
    wire [31:0] _6912;
    wire [31:0] _6914;
    wire [30:0] _6908;
    wire [31:0] _6909;
    wire [30:0] _6901;
    wire [31:0] _6902;
    wire [31:0] _6904;
    wire [30:0] _6898;
    wire [31:0] _6899;
    wire [30:0] _6891;
    wire [31:0] _6892;
    wire [31:0] _6894;
    wire [30:0] _6888;
    wire [31:0] _6889;
    wire [30:0] _6881;
    wire [31:0] _6882;
    wire [31:0] _6884;
    wire [30:0] _6878;
    wire [31:0] _6879;
    wire [30:0] _6871;
    wire [31:0] _6872;
    wire [31:0] _6874;
    wire [30:0] _6868;
    wire [31:0] _6869;
    wire [30:0] _6861;
    wire [31:0] _6862;
    wire [31:0] _6864;
    wire [30:0] _6858;
    wire [31:0] _6859;
    wire [30:0] _6851;
    wire [31:0] _6852;
    wire [31:0] _6854;
    wire [30:0] _6848;
    wire [31:0] _6849;
    wire [7:0] _6842;
    wire [7:0] _6841;
    wire [7:0] _6840;
    wire [7:0] _6839;
    wire [7:0] _6838;
    wire [7:0] _6837;
    wire [7:0] _6836;
    wire [7:0] _6835;
    wire [7:0] _6834;
    wire [7:0] _6833;
    wire [7:0] _6832;
    wire [7:0] _6831;
    wire [7:0] _6830;
    wire [7:0] _6829;
    wire [7:0] _6828;
    wire [127:0] _324;
    wire [7:0] _6827;
    wire [12:0] _6824;
    wire [12:0] _6825;
    wire [3:0] _6826;
    reg [7:0] _6843;
    wire [31:0] _6844;
    wire _6821;
    wire _6822;
    wire [31:0] _6926;
    wire [31:0] _6819;
    wire [31:0] _6927;
    wire [31:0] _325;
    reg [31:0] _6817;
    wire [31:0] _6845;
    wire _6846;
    wire [31:0] _6855;
    wire _6856;
    wire [31:0] _6865;
    wire _6866;
    wire [31:0] _6875;
    wire _6876;
    wire [31:0] _6885;
    wire _6886;
    wire [31:0] _6895;
    wire _6896;
    wire [31:0] _6905;
    wire _6906;
    wire [31:0] _6915;
    wire _6916;
    wire [31:0] _6925;
    wire [31:0] _6995;
    wire f_sw_match;
    wire _6998;
    wire _7000;
    wire _1876;
    wire _1875;
    wire f_store_we;
    wire _6988;
    wire _6989;
    wire _6991;
    wire _6993;
    wire [6:0] _1536;
    wire _6940;
    wire [6:0] _6934;
    wire [6:0] _6935;
    wire [6:0] _6936;
    wire [6:0] _326;
    reg [6:0] _6930;
    wire _6938;
    wire _6941;
    wire [6:0] _6943;
    wire [6:0] _6944;
    wire [6:0] _327;
    reg [6:0] _1537;
    wire [12:0] _1539;
    wire [12:0] _6948;
    wire [12:0] _6946;
    wire [12:0] _6949;
    wire [12:0] _328;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6984;
    wire [3:0] _6931;
    wire _6933;
    wire _6952;
    wire _6953;
    wire _329;
    reg _3963;
    wire f_spec_we;
    wire [3:0] _6780;
    wire _6782;
    wire _6956;
    wire [3:0] _6788;
    wire _6790;
    wire _6958;
    wire [3:0] _6796;
    wire _6798;
    wire _6960;
    wire [3:0] _6804;
    wire _6806;
    wire _6962;
    wire _3841;
    wire _3838;
    wire _3839;
    wire _3836;
    wire _3837;
    wire _3840;
    wire _3842;
    wire _6963;
    wire _330;
    reg _6978;
    wire [3:0] _2485;
    wire _2487;
    wire _6966;
    wire _1510;
    wire _1511;
    wire _6967;
    wire _331;
    reg _1874;
    wire _6975;
    wire _6979;
    wire _6980;
    wire _6981;
    wire _6986;
    wire _6813;
    wire _6970;
    wire _6969;
    wire _6971;
    wire _6972;
    wire _332;
    reg _6811;
    wire _6812;
    wire _6814;
    wire _6974;
    wire _6987;
    wire _333;
    reg f_sweeping;
    wire _7001;
    wire _334;
    reg f_image_valid;
    wire _7004;
    wire [3:0] _3755;
    wire _7003;
    wire _7005;
    wire _3751;
    wire _3752;
    wire _3748;
    wire _3749;
    wire _3746;
    wire _1407;
    wire _1402;
    wire _1408;
    wire _3747;
    wire _3750;
    wire _3753;
    wire _7006;
    wire _335;
    reg _2510;
    wire _2514;
    wire _2526;
    wire [1:0] _7033;
    wire [1:0] _336;
    reg [1:0] _358;
    wire _1475;
    wire _2732;
    wire _337;
    wire [7:0] _7097;
    wire [3:0] _7094;
    reg [7:0] _7115;
    wire _7093;
    wire [7:0] _7132;
    wire [12:0] _7052;
    wire [15:0] _7054;
    wire [15:0] _7051;
    wire [2:0] _7046;
    wire _7048;
    wire _7045;
    wire _7049;
    wire [15:0] _7055;
    wire [7:0] _7041;
    wire [15:0] _7042;
    wire [7:0] _7038;
    wire [15:0] _7039;
    wire _7037;
    wire [15:0] _7040;
    wire _7035;
    wire [15:0] _7043;
    wire [15:0] _7056;
    wire [15:0] _7057;
    wire [15:0] _338;
    reg [15:0] _1495;
    wire _7092;
    wire [7:0] _7149;
    wire [2:0] _1409;
    reg [7:0] _7173;
    wire _340;
    reg _1421;
    reg _1424;
    wire [6:0] _7058;
    wire [6:0] _7059;
    wire [6:0] _341;
    reg [6:0] _1418;
    wire [7:0] _1425;
    wire _7065;
    wire [7:0] _7066;
    wire [7:0] _7067;
    wire [7:0] _7069;
    wire [7:0] _342;
    reg [7:0] _1405;
    wire _1406;
    wire [1:0] _7074;
    wire _7071;
    wire _7072;
    wire [1:0] _7075;
    wire _1395;
    wire _1396;
    wire [1:0] _7076;
    wire [1:0] _7078;
    wire [1:0] _343;
    reg [1:0] _1399;
    wire _1401;
    wire _7090;
    wire [7:0] _7174;
    wire [6:0] _7087;
    wire [7:0] _7089;
    wire [2:0] _7080;
    wire _1389;
    wire _1385;
    wire _1390;
    wire [2:0] _7081;
    wire [2:0] _7083;
    wire [2:0] _344;
    reg [2:0] _1393;
    wire _3946;
    wire [7:0] _7175;
    reg _1388;
    wire _346;
    reg _1381;
    reg _1384;
    wire _3939;
    wire _3940;
    wire _3941;
    wire [7:0] _7176;
    wire _7062;
    reg _7061;
    wire _7063;
    wire [7:0] _7180;
    wire [7:0] _347;
    reg [7:0] _7086;
    wire _7181;
    wire vdd;
    wire _349;
    wire _351;
    wire _353;
    reg _1375;
    reg _1377;
    wire _1378;
    wire _7182;
    assign _1465 = _59[11:0];
    assign _1462 = _1455 < _1452;
    assign _1463 = _1437 & _1462;
    assign _1464 = _1463 ? _1452 : _1455;
    assign _1466 = _1464 < _1465;
    assign _1467 = _1466 ? _1465 : _1464;
    assign _1468 = _1448 ? _1464 : _1467;
    assign _1454 = 12'b000000000000;
    assign _1247 = 12'b111111111111;
    assign _1244 = _1242[11:0];
    assign _1241 = 13'b0000000000000;
    assign _1238 = 10'b0000000000;
    assign _1239 = { _1238,
                     _1235 };
    assign _1240 = _1231 - _1239;
    assign _1234 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1214 <= f_adjage0;
        1:
            _1214 <= f_adjage1;
        2:
            _1214 <= f_adjage2;
        default:
            _1214 <= f_adjage3;
        endcase
    end
    assign _1 = _1214;
    always @(posedge _351) begin
        if (_349)
            _1235 <= _1234;
        else
            _1235 <= _1;
    end
    assign _1236 = { _1238,
                     _1235 };
    assign _1221 = 13'b1111111111111;
    assign _1220 = _1218[12:0];
    assign _1215 = 16'b0001111111111111;
    assign _1219 = _1215 < _1218;
    assign _1222 = _1219 ? _1221 : _1220;
    assign _2 = _1222;
    always @(posedge _351) begin
        if (_349)
            _1231 <= _1241;
        else
            _1231 <= _2;
    end
    assign _1237 = _1231 < _1236;
    assign _1242 = _1237 ? _1241 : _1240;
    assign _1228 = 13'b0111111111111;
    assign _1243 = _1228 < _1242;
    assign _1246 = _1243 ? _1247 : _1244;
    assign _1226 = 1'b0;
    assign _1223 = 16'b1111111111111111;
    assign _1224 = _1218 == _1223;
    assign _3 = _1224;
    always @(posedge _351) begin
        if (_349)
            _1227 <= _1226;
        else
            _1227 <= _3;
    end
    assign _1248 = _1227 ? _1247 : _1246;
    assign _4 = _1248;
    always @(posedge _351) begin
        if (_349)
            _1455 <= _1454;
        else
            _1455 <= _4;
    end
    assign _1251 = _1218[11:0];
    always @* begin
        case (f_winner)
        0:
            _1217 <= _406;
        1:
            _1217 <= _893;
        2:
            _1217 <= _1036;
        default:
            _1217 <= _1216;
        endcase
    end
    always @* begin
        case (_1217)
        0:
            _1218 <= f_clk0;
        1:
            _1218 <= _412;
        2:
            _1218 <= _415;
        default:
            _1218 <= _415;
        endcase
    end
    assign _1249 = 16'b0000111111111111;
    assign _1250 = _1249 < _1218;
    assign _1253 = _1250 ? _1247 : _1251;
    assign _5 = _1253;
    always @(posedge _351) begin
        if (_349)
            _1452 <= _1454;
        else
            _1452 <= _5;
    end
    assign _1456 = _1452 < _1455;
    assign _1457 = _1437 & _1456;
    assign _1458 = _1457 ? _1452 : _1455;
    assign _1449 = _59[23:12];
    assign _1459 = _1449 < _1458;
    assign _1460 = _1459 ? _1449 : _1458;
    assign _1447 = 8'b00000000;
    assign _1448 = _1432 == _1447;
    assign _1461 = _1448 ? _1458 : _1460;
    assign _1445 = 8'b11111111;
    assign _1444 = _1442[7:0];
    assign _1439 = 2'b10;
    assign _1438 = 2'b01;
    assign _1372 = _1368 == _1371;
    assign _1364 = _1360 & _1363;
    assign _1373 = _1364 & _1372;
    assign _6 = _1373;
    always @(posedge _351) begin
        if (_349)
            _1437 <= _1226;
        else
            _1437 <= _6;
    end
    assign _1440 = _1437 ? _1439 : _1438;
    assign _1434 = 7'b0000000;
    assign _1441 = { _1434,
                     _1440 };
    assign _1432 = _59[31:24];
    assign _1433 = { gnd,
                     _1432 };
    assign _1442 = _1433 + _1441;
    assign _1443 = _1442[8:8];
    assign _1446 = _1443 ? _1445 : _1444;
    assign _1469 = { _1446,
                     _1461,
                     _1468 };
    assign _1414 = 32'b00000000000000000000000000000000;
    assign _1426 = _1415[31:8];
    assign _1427 = { _1425,
                     _1426 };
    assign _1428 = _1412 ? _1427 : _1415;
    assign _7 = _1428;
    always @(posedge _351) begin
        if (_349)
            _1415 <= _1414;
        else
            _1415 <= _7;
    end
    assign _1470 = _1431 ? _1469 : _1415;
    assign _1486 = _1431 | f_host_cov_we;
    assign _1484 = ~ f_sweeping;
    assign _1479 = ~ _1363;
    assign _1477 = ~ _1431;
    assign _1476 = _1473 & _1475;
    assign _1478 = _1476 & _1477;
    assign _1480 = _1478 & _1479;
    assign f_host_cov_we = _1480 & _1484;
    assign _1488 = ~ f_host_cov_we;
    assign _1487 = ~ _1431;
    assign _1489 = _1487 & _1488;
    assign _11 = _1371;
    always @(posedge _351) begin
        if (_349)
            _1507 <= _1447;
        else
            _1507 <= _11;
    end
    assign _1499 = _1495[9:2];
    assign _1500 = _1498 ? _1499 : _1492;
    assign _1501 = _1412 ? _1500 : _1492;
    assign _12 = _1501;
    always @(posedge _351) begin
        if (_349)
            _1492 <= _1447;
        else
            _1492 <= _12;
    end
    assign _1502 = _1495[9:2];
    assign _1503 = _1473 ? _1492 : _1502;
    assign _1504 = _1363 ? _1371 : _1503;
    assign _1508 = _1431 ? _1507 : _1504;
    assign _1513 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1515 = _1514[127:8];
    assign _1516 = { _1425,
                     _1515 };
    assign _1517 = _1511 ? _1516 : _1514;
    assign _14 = _1517;
    always @(posedge _351) begin
        if (_349)
            _1514 <= _1513;
        else
            _1514 <= _14;
    end
    assign _2411 = _324[7:0];
    assign _2409 = 4'b0000;
    assign _2408 = _2331[3:0];
    assign _2410 = _2408 == _2409;
    assign _2412 = _2410 ? _2336 : _2411;
    assign _2406 = _324[15:8];
    assign _2404 = 4'b0001;
    assign _2403 = _2331[3:0];
    assign _2405 = _2403 == _2404;
    assign _2407 = _2405 ? _2336 : _2406;
    assign _2401 = _324[23:16];
    assign _2399 = 4'b0010;
    assign _2398 = _2331[3:0];
    assign _2400 = _2398 == _2399;
    assign _2402 = _2400 ? _2336 : _2401;
    assign _2396 = _324[31:24];
    assign _2394 = 4'b0011;
    assign _2393 = _2331[3:0];
    assign _2395 = _2393 == _2394;
    assign _2397 = _2395 ? _2336 : _2396;
    assign _2391 = _324[39:32];
    assign _2389 = 4'b0100;
    assign _2388 = _2331[3:0];
    assign _2390 = _2388 == _2389;
    assign _2392 = _2390 ? _2336 : _2391;
    assign _2386 = _324[47:40];
    assign _2384 = 4'b0101;
    assign _2383 = _2331[3:0];
    assign _2385 = _2383 == _2384;
    assign _2387 = _2385 ? _2336 : _2386;
    assign _2381 = _324[55:48];
    assign _2379 = 4'b0110;
    assign _2378 = _2331[3:0];
    assign _2380 = _2378 == _2379;
    assign _2382 = _2380 ? _2336 : _2381;
    assign _2376 = _324[63:56];
    assign _2374 = 4'b0111;
    assign _2373 = _2331[3:0];
    assign _2375 = _2373 == _2374;
    assign _2377 = _2375 ? _2336 : _2376;
    assign _2371 = _324[71:64];
    assign _2369 = 4'b1000;
    assign _2368 = _2331[3:0];
    assign _2370 = _2368 == _2369;
    assign _2372 = _2370 ? _2336 : _2371;
    assign _2366 = _324[79:72];
    assign _2364 = 4'b1001;
    assign _2363 = _2331[3:0];
    assign _2365 = _2363 == _2364;
    assign _2367 = _2365 ? _2336 : _2366;
    assign _2361 = _324[87:80];
    assign _2359 = 4'b1010;
    assign _2358 = _2331[3:0];
    assign _2360 = _2358 == _2359;
    assign _2362 = _2360 ? _2336 : _2361;
    assign _2356 = _324[95:88];
    assign _2354 = 4'b1011;
    assign _2353 = _2331[3:0];
    assign _2355 = _2353 == _2354;
    assign _2357 = _2355 ? _2336 : _2356;
    assign _2351 = _324[103:96];
    assign _2349 = 4'b1100;
    assign _2348 = _2331[3:0];
    assign _2350 = _2348 == _2349;
    assign _2352 = _2350 ? _2336 : _2351;
    assign _2346 = _324[111:104];
    assign _2344 = 4'b1101;
    assign _2343 = _2331[3:0];
    assign _2345 = _2343 == _2344;
    assign _2347 = _2345 ? _2336 : _2346;
    assign _2341 = _324[119:112];
    assign _2339 = 4'b1110;
    assign _2338 = _2331[3:0];
    assign _2340 = _2338 == _2339;
    assign _2342 = _2340 ? _2336 : _2341;
    assign _1524 = _1520 ? _1425 : _1523;
    assign _15 = _1524;
    always @(posedge _351) begin
        if (_349)
            _1523 <= _1447;
        else
            _1523 <= _15;
    end
    assign _1551 = _1547 ? _1523 : _1550;
    assign _16 = _1551;
    always @(posedge _351) begin
        if (_349)
            _1550 <= _1447;
        else
            _1550 <= _16;
    end
    assign _1947 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1947;
    always @(posedge _351) begin
        if (_349)
            f_pkt_wd1 <= _1447;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2321 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2321;
    always @(posedge _351) begin
        if (_349)
            f_pkt_wd0 <= _1447;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1883)
        0:
            _2336 <= f_pkt_wd0;
        1:
            _2336 <= f_pkt_wd1;
        2:
            _2336 <= _1550;
        default:
            _2336 <= _1550;
        endcase
    end
    assign _2335 = _324[127:120];
    assign _2333 = 4'b1111;
    assign _2332 = _2331[3:0];
    assign _2334 = _2332 == _2333;
    assign _2337 = _2334 ? _2336 : _2335;
    assign _2413 = { _2337,
                     _2342,
                     _2347,
                     _2352,
                     _2357,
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
                     _2412 };
    assign _2414 = f_store_we ? _1514 : _2413;
    assign _2415 = f_store_we | f_rmw_go;
    assign _2469 = f_pkt_g0 | f_pkt_g1;
    assign _2480 = _2469 | f_pkt_gh;
    assign _2416 = f_fetch_rd | f_sweeping;
    assign _2481 = _2416 | _2480;
    assign _2505 = f_beat[1:0];
    assign _2506 = { _1367,
                     _2505 };
    assign _2503 = f_sw_cnt[11:4];
    assign _2488 = _1495[11:4];
    assign _2489 = _2487 ? _2488 : _2484;
    assign _2490 = _1511 ? _2489 : _2484;
    assign _22 = _2490;
    always @(posedge _351) begin
        if (_349)
            _2484 <= _1447;
        else
            _2484 <= _22;
    end
    assign _2498 = _2497[11:4];
    assign _2499 = f_store_we ? _2484 : _2498;
    assign _2504 = f_sweeping ? _2503 : _2499;
    assign _2507 = f_fetch_rd ? _2506 : _2504;
    assign _2691 = _2600 & _2690;
    assign _2692 = ~ _2691;
    assign _2555 = _465[23:16];
    assign _2553 = _861[86:79];
    assign _2552 = _855[86:79];
    assign _2551 = _849[86:79];
    assign _2550 = _374[86:79];
    always @* begin
        case (f_winner)
        0:
            _2554 <= _2550;
        1:
            _2554 <= _2551;
        2:
            _2554 <= _2552;
        default:
            _2554 <= _2553;
        endcase
    end
    assign _2556 = f_entry_now ? _2555 : _2554;
    assign _2557 = _2556 & _2547;
    assign _2548 = ~ _2547;
    assign _2549 = f_poe & _2548;
    assign _2558 = _2549 | _2557;
    assign _2592 = _2558 | _2591;
    assign _2593 = _2537 ? _2592 : f_poe;
    assign _2595 = _2529 ? _1447 : _2593;
    assign _2597 = _2526 ? _1447 : _2595;
    assign _24 = _2597;
    always @(posedge _351) begin
        if (_349)
            f_poe <= _1447;
        else
            f_poe <= _24;
    end
    assign _2693 = f_poe & _2692;
    assign _2718 = ~ _2600;
    assign _2688 = f_lane1_out & _2682;
    assign _2687 = ~ f_lane1_out;
    assign _2685 = ~ f_lane0_out;
    assign _2686 = _2685 & _2682;
    assign _2684 = f_lane0_out & _2682;
    assign _2683 = ~ f_lane0_out;
    assign _2682 = f_pout[0:0];
    assign _2681 = _2610[2:0];
    always @* begin
        case (_2681)
        0:
            _2689 <= _2682;
        1:
            _2689 <= f_lane0_out;
        2:
            _2689 <= _2683;
        3:
            _2689 <= _2684;
        4:
            _2689 <= _2686;
        5:
            _2689 <= f_lane1_out;
        6:
            _2689 <= _2687;
        default:
            _2689 <= _2688;
        endcase
    end
    assign _2679 = f_lane1_out & _2673;
    assign _2678 = ~ f_lane1_out;
    assign _2676 = ~ f_lane0_out;
    assign _2677 = _2676 & _2673;
    assign _2675 = f_lane0_out & _2673;
    assign _2674 = ~ f_lane0_out;
    assign _2673 = f_pout[1:1];
    assign _2672 = _2610[5:3];
    always @* begin
        case (_2672)
        0:
            _2680 <= _2673;
        1:
            _2680 <= f_lane0_out;
        2:
            _2680 <= _2674;
        3:
            _2680 <= _2675;
        4:
            _2680 <= _2677;
        5:
            _2680 <= f_lane1_out;
        6:
            _2680 <= _2678;
        default:
            _2680 <= _2679;
        endcase
    end
    assign _2670 = f_lane1_out & _2664;
    assign _2669 = ~ f_lane1_out;
    assign _2667 = ~ f_lane0_out;
    assign _2668 = _2667 & _2664;
    assign _2666 = f_lane0_out & _2664;
    assign _2665 = ~ f_lane0_out;
    assign _2664 = f_pout[2:2];
    assign _2663 = _2610[8:6];
    always @* begin
        case (_2663)
        0:
            _2671 <= _2664;
        1:
            _2671 <= f_lane0_out;
        2:
            _2671 <= _2665;
        3:
            _2671 <= _2666;
        4:
            _2671 <= _2668;
        5:
            _2671 <= f_lane1_out;
        6:
            _2671 <= _2669;
        default:
            _2671 <= _2670;
        endcase
    end
    assign _2661 = f_lane1_out & _2655;
    assign _2660 = ~ f_lane1_out;
    assign _2658 = ~ f_lane0_out;
    assign _2659 = _2658 & _2655;
    assign _2657 = f_lane0_out & _2655;
    assign _2656 = ~ f_lane0_out;
    assign _2655 = f_pout[3:3];
    assign _2654 = _2610[11:9];
    always @* begin
        case (_2654)
        0:
            _2662 <= _2655;
        1:
            _2662 <= f_lane0_out;
        2:
            _2662 <= _2656;
        3:
            _2662 <= _2657;
        4:
            _2662 <= _2659;
        5:
            _2662 <= f_lane1_out;
        6:
            _2662 <= _2660;
        default:
            _2662 <= _2661;
        endcase
    end
    assign _2652 = f_lane1_out & _2646;
    assign _2651 = ~ f_lane1_out;
    assign _2649 = ~ f_lane0_out;
    assign _2650 = _2649 & _2646;
    assign _2648 = f_lane0_out & _2646;
    assign _2647 = ~ f_lane0_out;
    assign _2646 = f_pout[4:4];
    assign _2645 = _2610[14:12];
    always @* begin
        case (_2645)
        0:
            _2653 <= _2646;
        1:
            _2653 <= f_lane0_out;
        2:
            _2653 <= _2647;
        3:
            _2653 <= _2648;
        4:
            _2653 <= _2650;
        5:
            _2653 <= f_lane1_out;
        6:
            _2653 <= _2651;
        default:
            _2653 <= _2652;
        endcase
    end
    assign _2643 = f_lane1_out & _2637;
    assign _2642 = ~ f_lane1_out;
    assign _2640 = ~ f_lane0_out;
    assign _2641 = _2640 & _2637;
    assign _2639 = f_lane0_out & _2637;
    assign _2638 = ~ f_lane0_out;
    assign _2637 = f_pout[5:5];
    assign _2636 = _2610[17:15];
    always @* begin
        case (_2636)
        0:
            _2644 <= _2637;
        1:
            _2644 <= f_lane0_out;
        2:
            _2644 <= _2638;
        3:
            _2644 <= _2639;
        4:
            _2644 <= _2641;
        5:
            _2644 <= f_lane1_out;
        6:
            _2644 <= _2642;
        default:
            _2644 <= _2643;
        endcase
    end
    assign _2634 = f_lane1_out & _2628;
    assign _2633 = ~ f_lane1_out;
    assign _2631 = ~ f_lane0_out;
    assign _2632 = _2631 & _2628;
    assign _2630 = f_lane0_out & _2628;
    assign _2629 = ~ f_lane0_out;
    assign _2628 = f_pout[6:6];
    assign _2627 = _2610[20:18];
    always @* begin
        case (_2627)
        0:
            _2635 <= _2628;
        1:
            _2635 <= f_lane0_out;
        2:
            _2635 <= _2629;
        3:
            _2635 <= _2630;
        4:
            _2635 <= _2632;
        5:
            _2635 <= f_lane1_out;
        6:
            _2635 <= _2633;
        default:
            _2635 <= _2634;
        endcase
    end
    assign _2625 = f_lane1_out & _2615;
    assign _2624 = ~ f_lane1_out;
    assign _2620 = ~ f_lane0_out;
    assign _2621 = _2620 & _2615;
    assign _2619 = f_lane0_out & _2615;
    assign _2618 = ~ f_lane0_out;
    assign _2710 = { _2708,
                     _2707 };
    assign _2707 = _726[0:0];
    assign _2708 = { _2707,
                     _2707 };
    assign _2709 = { _2708,
                     _2708 };
    assign _2711 = { _2709,
                     _2710 };
    assign _2712 = { _2711,
                     _2707 };
    assign _2713 = _2712 & _2591;
    assign _2589 = _2585 & _2583;
    assign _2588 = _2585 & _2581;
    assign _2587 = _2585 & _2578;
    assign _2585 = ~ _2572;
    assign _2586 = _2585 & _2575;
    assign _2583 = _2580 & _2577;
    assign _2584 = _2572 & _2583;
    assign _2580 = ~ _2573;
    assign _2581 = _2580 & _2574;
    assign _2582 = _2572 & _2581;
    assign _2577 = ~ _2574;
    assign _2578 = _2573 & _2577;
    assign _2579 = _2572 & _2578;
    assign _2574 = _2571[0:0];
    assign _2573 = _2571[1:1];
    assign _2575 = _2573 & _2574;
    assign _2572 = _2571[2:2];
    assign _2576 = _2572 & _2575;
    assign _2590 = { _2576,
                     _2579,
                     _2582,
                     _2584,
                     _2586,
                     _2587,
                     _2588,
                     _2589 };
    assign _2559 = ~ f_entry_now;
    assign _2565 = _2559 & _2564;
    assign _2591 = _2565 ? _2590 : _1447;
    assign _2705 = ~ _2591;
    assign _2701 = _465[15:8];
    assign _2699 = _861[78:71];
    assign _2698 = _855[78:71];
    assign _2697 = _849[78:71];
    assign _2696 = _374[78:71];
    always @* begin
        case (f_winner)
        0:
            _2700 <= _2696;
        1:
            _2700 <= _2697;
        2:
            _2700 <= _2698;
        default:
            _2700 <= _2699;
        endcase
    end
    assign _2702 = f_entry_now ? _2701 : _2700;
    assign _2703 = _2702 & _2547;
    assign _2546 = _465[7:0];
    assign _2544 = _861[70:63];
    assign _2543 = _855[70:63];
    assign _2542 = _849[70:63];
    assign _2541 = _374[70:63];
    always @* begin
        case (f_winner)
        0:
            _2545 <= _2541;
        1:
            _2545 <= _2542;
        2:
            _2545 <= _2543;
        default:
            _2545 <= _2544;
        endcase
    end
    assign _2547 = f_entry_now ? _2546 : _2545;
    assign _2694 = ~ _2547;
    assign _2695 = f_pout & _2694;
    assign _2704 = _2695 | _2703;
    assign _2706 = _2704 & _2705;
    assign _2714 = _2706 | _2713;
    assign _2534 = 2'b00;
    assign _2535 = _790 == _2534;
    assign _2536 = _2535 | _792;
    assign _2537 = f_act_en & _2536;
    assign _2715 = _2537 ? _2714 : f_pout;
    assign _2717 = _2526 ? _1447 : _2715;
    assign _26 = _2717;
    always @(posedge _351) begin
        if (_349)
            f_pout <= _1447;
        else
            f_pout <= _26;
    end
    assign _2615 = f_pout[7:7];
    assign _2610 = { _2603,
                     _2606,
                     _2609 };
    assign _2611 = _2610[23:21];
    always @* begin
        case (_2611)
        0:
            _2626 <= _2615;
        1:
            _2626 <= f_lane0_out;
        2:
            _2626 <= _2618;
        3:
            _2626 <= _2619;
        4:
            _2626 <= _2621;
        5:
            _2626 <= f_lane1_out;
        6:
            _2626 <= _2624;
        default:
            _2626 <= _2625;
        endcase
    end
    assign _2690 = { _2626,
                     _2635,
                     _2644,
                     _2653,
                     _2662,
                     _2671,
                     _2680,
                     _2689 };
    assign _2719 = _2690 & _2718;
    always @(posedge _351) begin
        if (_349)
            _2763 <= _2534;
        else
            _2763 <= _2760;
    end
    assign _2770 = { _2763,
                     _2766,
                     _2769 };
    always @(posedge _351) begin
        if (_349)
            _2729 <= _1226;
        else
            _2729 <= _1355;
    end
    assign _2736 = { _2729,
                     _2731,
                     _2732,
                     _2735 };
    always @(posedge _351) begin
        if (_349)
            _2725 <= _2534;
        else
            _2725 <= f_winner;
    end
    assign _2722 = _1367[5:4];
    assign _2726 = { _2722,
                     _2725 };
    assign _2721 = _1367[3:0];
    assign _2720 = _1358[5:4];
    always @* begin
        case (_2720)
        0:
            _2771 <= _2721;
        1:
            _2771 <= _2726;
        2:
            _2771 <= _2736;
        default:
            _2771 <= _2770;
        endcase
    end
    always @(posedge _351) begin
        if (_349)
            _2776 <= _1226;
        else
            _2776 <= f_viol_now;
    end
    assign _7178 = ~ _107;
    assign _7177 = ~ _108;
    assign _7179 = { _337,
                     _119,
                     _117,
                     _109,
                     _7177,
                     _7178,
                     _106,
                     _105 };
    assign _2832 = _2808 ? _2831 : _2811;
    assign _32 = _2832;
    always @(posedge _351) begin
        if (_349)
            _2811 <= _1447;
        else
            _2811 <= _32;
    end
    assign _33 = _2811;
    assign _7172 = _5758 ? _1447 : _33;
    assign _3042 = 5'b11111;
    assign _3043 = _2837 == _3042;
    assign _3044 = _2834 & _3043;
    always @(posedge _351) begin
        if (_349)
            _3045 <= _1447;
        else
            if (_3044)
                _3045 <= _175;
    end
    assign _3036 = 5'b11110;
    assign _3037 = _2837 == _3036;
    assign _3038 = _2834 & _3037;
    always @(posedge _351) begin
        if (_349)
            _3039 <= _1447;
        else
            if (_3038)
                _3039 <= _175;
    end
    assign _3030 = 5'b11101;
    assign _3031 = _2837 == _3030;
    assign _3032 = _2834 & _3031;
    always @(posedge _351) begin
        if (_349)
            _3033 <= _1447;
        else
            if (_3032)
                _3033 <= _175;
    end
    assign _3024 = 5'b11100;
    assign _3025 = _2837 == _3024;
    assign _3026 = _2834 & _3025;
    always @(posedge _351) begin
        if (_349)
            _3027 <= _1447;
        else
            if (_3026)
                _3027 <= _175;
    end
    assign _3018 = 5'b11011;
    assign _3019 = _2837 == _3018;
    assign _3020 = _2834 & _3019;
    always @(posedge _351) begin
        if (_349)
            _3021 <= _1447;
        else
            if (_3020)
                _3021 <= _175;
    end
    assign _3012 = 5'b11010;
    assign _3013 = _2837 == _3012;
    assign _3014 = _2834 & _3013;
    always @(posedge _351) begin
        if (_349)
            _3015 <= _1447;
        else
            if (_3014)
                _3015 <= _175;
    end
    assign _3006 = 5'b11001;
    assign _3007 = _2837 == _3006;
    assign _3008 = _2834 & _3007;
    always @(posedge _351) begin
        if (_349)
            _3009 <= _1447;
        else
            if (_3008)
                _3009 <= _175;
    end
    assign _3000 = 5'b11000;
    assign _3001 = _2837 == _3000;
    assign _3002 = _2834 & _3001;
    always @(posedge _351) begin
        if (_349)
            _3003 <= _1447;
        else
            if (_3002)
                _3003 <= _175;
    end
    assign _2994 = 5'b10111;
    assign _2995 = _2837 == _2994;
    assign _2996 = _2834 & _2995;
    always @(posedge _351) begin
        if (_349)
            _2997 <= _1447;
        else
            if (_2996)
                _2997 <= _175;
    end
    assign _2988 = 5'b10110;
    assign _2989 = _2837 == _2988;
    assign _2990 = _2834 & _2989;
    always @(posedge _351) begin
        if (_349)
            _2991 <= _1447;
        else
            if (_2990)
                _2991 <= _175;
    end
    assign _2982 = 5'b10101;
    assign _2983 = _2837 == _2982;
    assign _2984 = _2834 & _2983;
    always @(posedge _351) begin
        if (_349)
            _2985 <= _1447;
        else
            if (_2984)
                _2985 <= _175;
    end
    assign _2976 = 5'b10100;
    assign _2977 = _2837 == _2976;
    assign _2978 = _2834 & _2977;
    always @(posedge _351) begin
        if (_349)
            _2979 <= _1447;
        else
            if (_2978)
                _2979 <= _175;
    end
    assign _2970 = 5'b10011;
    assign _2971 = _2837 == _2970;
    assign _2972 = _2834 & _2971;
    always @(posedge _351) begin
        if (_349)
            _2973 <= _1447;
        else
            if (_2972)
                _2973 <= _175;
    end
    assign _2964 = 5'b10010;
    assign _2965 = _2837 == _2964;
    assign _2966 = _2834 & _2965;
    always @(posedge _351) begin
        if (_349)
            _2967 <= _1447;
        else
            if (_2966)
                _2967 <= _175;
    end
    assign _2958 = 5'b10001;
    assign _2959 = _2837 == _2958;
    assign _2960 = _2834 & _2959;
    always @(posedge _351) begin
        if (_349)
            _2961 <= _1447;
        else
            if (_2960)
                _2961 <= _175;
    end
    assign _2952 = 5'b10000;
    assign _2953 = _2837 == _2952;
    assign _2954 = _2834 & _2953;
    always @(posedge _351) begin
        if (_349)
            _2955 <= _1447;
        else
            if (_2954)
                _2955 <= _175;
    end
    assign _2946 = 5'b01111;
    assign _2947 = _2837 == _2946;
    assign _2948 = _2834 & _2947;
    always @(posedge _351) begin
        if (_349)
            _2949 <= _1447;
        else
            if (_2948)
                _2949 <= _175;
    end
    assign _2940 = 5'b01110;
    assign _2941 = _2837 == _2940;
    assign _2942 = _2834 & _2941;
    always @(posedge _351) begin
        if (_349)
            _2943 <= _1447;
        else
            if (_2942)
                _2943 <= _175;
    end
    assign _2934 = 5'b01101;
    assign _2935 = _2837 == _2934;
    assign _2936 = _2834 & _2935;
    always @(posedge _351) begin
        if (_349)
            _2937 <= _1447;
        else
            if (_2936)
                _2937 <= _175;
    end
    assign _2928 = 5'b01100;
    assign _2929 = _2837 == _2928;
    assign _2930 = _2834 & _2929;
    always @(posedge _351) begin
        if (_349)
            _2931 <= _1447;
        else
            if (_2930)
                _2931 <= _175;
    end
    assign _2922 = 5'b01011;
    assign _2923 = _2837 == _2922;
    assign _2924 = _2834 & _2923;
    always @(posedge _351) begin
        if (_349)
            _2925 <= _1447;
        else
            if (_2924)
                _2925 <= _175;
    end
    assign _2916 = 5'b01010;
    assign _2917 = _2837 == _2916;
    assign _2918 = _2834 & _2917;
    always @(posedge _351) begin
        if (_349)
            _2919 <= _1447;
        else
            if (_2918)
                _2919 <= _175;
    end
    assign _2910 = 5'b01001;
    assign _2911 = _2837 == _2910;
    assign _2912 = _2834 & _2911;
    always @(posedge _351) begin
        if (_349)
            _2913 <= _1447;
        else
            if (_2912)
                _2913 <= _175;
    end
    assign _2904 = 5'b01000;
    assign _2905 = _2837 == _2904;
    assign _2906 = _2834 & _2905;
    always @(posedge _351) begin
        if (_349)
            _2907 <= _1447;
        else
            if (_2906)
                _2907 <= _175;
    end
    assign _2898 = 5'b00111;
    assign _2899 = _2837 == _2898;
    assign _2900 = _2834 & _2899;
    always @(posedge _351) begin
        if (_349)
            _2901 <= _1447;
        else
            if (_2900)
                _2901 <= _175;
    end
    assign _2892 = 5'b00110;
    assign _2893 = _2837 == _2892;
    assign _2894 = _2834 & _2893;
    always @(posedge _351) begin
        if (_349)
            _2895 <= _1447;
        else
            if (_2894)
                _2895 <= _175;
    end
    assign _2886 = 5'b00101;
    assign _2887 = _2837 == _2886;
    assign _2888 = _2834 & _2887;
    always @(posedge _351) begin
        if (_349)
            _2889 <= _1447;
        else
            if (_2888)
                _2889 <= _175;
    end
    assign _2880 = 5'b00100;
    assign _2881 = _2837 == _2880;
    assign _2882 = _2834 & _2881;
    always @(posedge _351) begin
        if (_349)
            _2883 <= _1447;
        else
            if (_2882)
                _2883 <= _175;
    end
    assign _2874 = 5'b00011;
    assign _2875 = _2837 == _2874;
    assign _2876 = _2834 & _2875;
    always @(posedge _351) begin
        if (_349)
            _2877 <= _1447;
        else
            if (_2876)
                _2877 <= _175;
    end
    assign _2868 = 5'b00010;
    assign _2869 = _2837 == _2868;
    assign _2870 = _2834 & _2869;
    always @(posedge _351) begin
        if (_349)
            _2871 <= _1447;
        else
            if (_2870)
                _2871 <= _175;
    end
    assign _2862 = 5'b00001;
    assign _2863 = _2837 == _2862;
    assign _2864 = _2834 & _2863;
    always @(posedge _351) begin
        if (_349)
            _2865 <= _1447;
        else
            if (_2864)
                _2865 <= _175;
    end
    assign _2856 = 5'b00000;
    assign _2839 = _2837 + _2862;
    assign _2840 = _2834 ? _2839 : _2837;
    assign _34 = _2840;
    always @(posedge _351) begin
        if (_349)
            _2837 <= _2856;
        else
            _2837 <= _34;
    end
    assign _2857 = _2837 == _2856;
    assign _2858 = _2834 & _2857;
    always @(posedge _351) begin
        if (_349)
            _2859 <= _1447;
        else
            if (_2858)
                _2859 <= _175;
    end
    assign _2852 = _2850 + _2862;
    assign _2853 = _2847 ? _2852 : _2850;
    assign _35 = _2853;
    always @(posedge _351) begin
        if (_349)
            _2850 <= _2856;
        else
            _2850 <= _35;
    end
    always @* begin
        case (_2850)
        0:
            _3046 <= _2859;
        1:
            _3046 <= _2865;
        2:
            _3046 <= _2871;
        3:
            _3046 <= _2877;
        4:
            _3046 <= _2883;
        5:
            _3046 <= _2889;
        6:
            _3046 <= _2895;
        7:
            _3046 <= _2901;
        8:
            _3046 <= _2907;
        9:
            _3046 <= _2913;
        10:
            _3046 <= _2919;
        11:
            _3046 <= _2925;
        12:
            _3046 <= _2931;
        13:
            _3046 <= _2937;
        14:
            _3046 <= _2943;
        15:
            _3046 <= _2949;
        16:
            _3046 <= _2955;
        17:
            _3046 <= _2961;
        18:
            _3046 <= _2967;
        19:
            _3046 <= _2973;
        20:
            _3046 <= _2979;
        21:
            _3046 <= _2985;
        22:
            _3046 <= _2991;
        23:
            _3046 <= _2997;
        24:
            _3046 <= _3003;
        25:
            _3046 <= _3009;
        26:
            _3046 <= _3015;
        27:
            _3046 <= _3021;
        28:
            _3046 <= _3027;
        29:
            _3046 <= _3033;
        30:
            _3046 <= _3039;
        default:
            _3046 <= _3045;
        endcase
    end
    assign _36 = _3046;
    assign _7169 = _108 ? _1447 : _36;
    assign _7163 = _57[47:40];
    assign _7162 = _57[39:32];
    assign _7161 = _57[31:24];
    assign _7160 = _57[23:16];
    assign _7159 = _57[15:8];
    assign _3585 = 3'b111;
    assign _3586 = _3053 == _3585;
    assign _3587 = _3050 & _3586;
    assign _3584 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _351) begin
        if (_349)
            _3588 <= _3584;
        else
            if (_3587)
                _3588 <= _55;
    end
    assign _3579 = 3'b110;
    assign _3580 = _3053 == _3579;
    assign _3581 = _3050 & _3580;
    always @(posedge _351) begin
        if (_349)
            _3582 <= _3584;
        else
            if (_3581)
                _3582 <= _55;
    end
    assign _3573 = 3'b101;
    assign _3574 = _3053 == _3573;
    assign _3575 = _3050 & _3574;
    always @(posedge _351) begin
        if (_349)
            _3576 <= _3584;
        else
            if (_3575)
                _3576 <= _55;
    end
    assign _3567 = 3'b100;
    assign _3568 = _3053 == _3567;
    assign _3569 = _3050 & _3568;
    always @(posedge _351) begin
        if (_349)
            _3570 <= _3584;
        else
            if (_3569)
                _3570 <= _55;
    end
    assign _3561 = 3'b011;
    assign _3562 = _3053 == _3561;
    assign _3563 = _3050 & _3562;
    always @(posedge _351) begin
        if (_349)
            _3564 <= _3584;
        else
            if (_3563)
                _3564 <= _55;
    end
    assign _3555 = 3'b010;
    assign _3556 = _3053 == _3555;
    assign _3557 = _3050 & _3556;
    always @(posedge _351) begin
        if (_349)
            _3558 <= _3584;
        else
            if (_3557)
                _3558 <= _55;
    end
    assign _3549 = 3'b001;
    assign _3550 = _3053 == _3549;
    assign _3551 = _3050 & _3550;
    always @(posedge _351) begin
        if (_349)
            _3552 <= _3584;
        else
            if (_3551)
                _3552 <= _55;
    end
    assign _3055 = _3053 + _3549;
    assign _3056 = _3050 ? _3055 : _3053;
    assign _37 = _3056;
    always @(posedge _351) begin
        if (_349)
            _3053 <= _1234;
        else
            _3053 <= _37;
    end
    assign _3544 = _3053 == _1234;
    assign _3545 = _3050 & _3544;
    assign _2758 = { _2750,
                     f_unexp_now };
    assign _2760 = f_amb_now ? _2534 : _2758;
    assign _3524 = _3415 - _3520;
    assign _3064 = 29'b11111111111111111111111111111;
    assign _3063 = 29'b00000000000000000000000000000;
    assign _3066 = 29'b00000000000000000000000000001;
    assign _3067 = ts_hi_m1 + _3066;
    assign _3060 = ts_reg[2:0];
    assign _3062 = _3060 == _3585;
    assign _3068 = _3062 ? _3067 : ts_hi_m1;
    assign _38 = _3068;
    always @(posedge _351) begin
        if (_349)
            ts_hi_m1 <= _3064;
        else
            ts_hi_m1 <= _38;
    end
    assign _3522 = ts_reg[31:3];
    assign _3086 = _3073 + _3549;
    assign _3082 = _3073 == _3585;
    assign _3083 = ~ _3082;
    assign _3080 = _838[0:0];
    assign _3084 = _3080 & _3083;
    assign _3087 = _3084 ? _3086 : _3073;
    assign _3077 = _838[0:0];
    assign _3078 = ~ _3077;
    assign _3075 = f_changed[0:0];
    assign _3074 = f_chg_now[0:0];
    assign _3076 = _3074 & _3075;
    assign _3079 = _3076 & _3078;
    assign _3089 = _3079 ? _3549 : _3087;
    assign _3070 = _358 == _1438;
    assign _3090 = _3070 ? _3089 : _3073;
    assign _39 = _3090;
    always @(posedge _351) begin
        if (_349)
            _3073 <= _1234;
        else
            _3073 <= _39;
    end
    assign _3513 = _838[0:0];
    assign _3515 = _3513 ? _3073 : _1234;
    assign _3107 = _3094 + _3549;
    assign _3103 = _3094 == _3585;
    assign _3104 = ~ _3103;
    assign _3101 = _838[1:1];
    assign _3105 = _3101 & _3104;
    assign _3108 = _3105 ? _3107 : _3094;
    assign _3098 = _838[1:1];
    assign _3099 = ~ _3098;
    assign _3096 = f_changed[1:1];
    assign _3095 = f_chg_now[1:1];
    assign _3097 = _3095 & _3096;
    assign _3100 = _3097 & _3099;
    assign _3110 = _3100 ? _3549 : _3108;
    assign _3091 = _358 == _1438;
    assign _3111 = _3091 ? _3110 : _3094;
    assign _40 = _3111;
    always @(posedge _351) begin
        if (_349)
            _3094 <= _1234;
        else
            _3094 <= _40;
    end
    assign _3510 = _838[1:1];
    assign _3512 = _3510 ? _3094 : _1234;
    assign _3516 = _3472 ? _3515 : _3512;
    assign _3128 = _3115 + _3549;
    assign _3124 = _3115 == _3585;
    assign _3125 = ~ _3124;
    assign _3122 = _838[2:2];
    assign _3126 = _3122 & _3125;
    assign _3129 = _3126 ? _3128 : _3115;
    assign _3119 = _838[2:2];
    assign _3120 = ~ _3119;
    assign _3117 = f_changed[2:2];
    assign _3116 = f_chg_now[2:2];
    assign _3118 = _3116 & _3117;
    assign _3121 = _3118 & _3120;
    assign _3131 = _3121 ? _3549 : _3129;
    assign _3112 = _358 == _1438;
    assign _3132 = _3112 ? _3131 : _3115;
    assign _41 = _3132;
    always @(posedge _351) begin
        if (_349)
            _3115 <= _1234;
        else
            _3115 <= _41;
    end
    assign _3506 = _838[2:2];
    assign _3508 = _3506 ? _3115 : _1234;
    assign _3149 = _3136 + _3549;
    assign _3145 = _3136 == _3585;
    assign _3146 = ~ _3145;
    assign _3143 = _838[3:3];
    assign _3147 = _3143 & _3146;
    assign _3150 = _3147 ? _3149 : _3136;
    assign _3140 = _838[3:3];
    assign _3141 = ~ _3140;
    assign _3138 = f_changed[3:3];
    assign _3137 = f_chg_now[3:3];
    assign _3139 = _3137 & _3138;
    assign _3142 = _3139 & _3141;
    assign _3152 = _3142 ? _3549 : _3150;
    assign _3133 = _358 == _1438;
    assign _3153 = _3133 ? _3152 : _3136;
    assign _42 = _3153;
    always @(posedge _351) begin
        if (_349)
            _3136 <= _1234;
        else
            _3136 <= _42;
    end
    assign _3503 = _838[3:3];
    assign _3505 = _3503 ? _3136 : _1234;
    assign _3509 = _3475 ? _3508 : _3505;
    assign _3517 = _3474 ? _3516 : _3509;
    assign _3170 = _3157 + _3549;
    assign _3166 = _3157 == _3585;
    assign _3167 = ~ _3166;
    assign _3164 = _838[4:4];
    assign _3168 = _3164 & _3167;
    assign _3171 = _3168 ? _3170 : _3157;
    assign _3161 = _838[4:4];
    assign _3162 = ~ _3161;
    assign _3159 = f_changed[4:4];
    assign _3158 = f_chg_now[4:4];
    assign _3160 = _3158 & _3159;
    assign _3163 = _3160 & _3162;
    assign _3173 = _3163 ? _3549 : _3171;
    assign _3154 = _358 == _1438;
    assign _3174 = _3154 ? _3173 : _3157;
    assign _43 = _3174;
    always @(posedge _351) begin
        if (_349)
            _3157 <= _1234;
        else
            _3157 <= _43;
    end
    assign _3498 = _838[4:4];
    assign _3500 = _3498 ? _3157 : _1234;
    assign _3191 = _3178 + _3549;
    assign _3187 = _3178 == _3585;
    assign _3188 = ~ _3187;
    assign _3185 = _838[5:5];
    assign _3189 = _3185 & _3188;
    assign _3192 = _3189 ? _3191 : _3178;
    assign _3182 = _838[5:5];
    assign _3183 = ~ _3182;
    assign _3180 = f_changed[5:5];
    assign _3179 = f_chg_now[5:5];
    assign _3181 = _3179 & _3180;
    assign _3184 = _3181 & _3183;
    assign _3194 = _3184 ? _3549 : _3192;
    assign _3175 = _358 == _1438;
    assign _3195 = _3175 ? _3194 : _3178;
    assign _44 = _3195;
    always @(posedge _351) begin
        if (_349)
            _3178 <= _1234;
        else
            _3178 <= _44;
    end
    assign _3495 = _838[5:5];
    assign _3497 = _3495 ? _3178 : _1234;
    assign _3501 = _3479 ? _3500 : _3497;
    assign _3212 = _3199 + _3549;
    assign _3208 = _3199 == _3585;
    assign _3209 = ~ _3208;
    assign _3206 = _838[6:6];
    assign _3210 = _3206 & _3209;
    assign _3213 = _3210 ? _3212 : _3199;
    assign _3203 = _838[6:6];
    assign _3204 = ~ _3203;
    assign _3201 = f_changed[6:6];
    assign _3200 = f_chg_now[6:6];
    assign _3202 = _3200 & _3201;
    assign _3205 = _3202 & _3204;
    assign _3215 = _3205 ? _3549 : _3213;
    assign _3196 = _358 == _1438;
    assign _3216 = _3196 ? _3215 : _3199;
    assign _45 = _3216;
    always @(posedge _351) begin
        if (_349)
            _3199 <= _1234;
        else
            _3199 <= _45;
    end
    assign _3491 = _838[6:6];
    assign _3493 = _3491 ? _3199 : _1234;
    assign _3233 = _3220 + _3549;
    assign _3229 = _3220 == _3585;
    assign _3230 = ~ _3229;
    assign _3227 = _838[7:7];
    assign _3231 = _3227 & _3230;
    assign _3234 = _3231 ? _3233 : _3220;
    assign _3224 = _838[7:7];
    assign _3225 = ~ _3224;
    assign _3222 = f_changed[7:7];
    assign _3221 = f_chg_now[7:7];
    assign _3223 = _3221 & _3222;
    assign _3226 = _3223 & _3225;
    assign _3236 = _3226 ? _3549 : _3234;
    assign _3217 = _358 == _1438;
    assign _3237 = _3217 ? _3236 : _3220;
    assign _46 = _3237;
    always @(posedge _351) begin
        if (_349)
            _3220 <= _1234;
        else
            _3220 <= _46;
    end
    assign _3488 = _838[7:7];
    assign _3490 = _3488 ? _3220 : _1234;
    assign _3494 = _3482 ? _3493 : _3490;
    assign _3502 = _3481 ? _3501 : _3494;
    assign _3518 = _3478 ? _3517 : _3502;
    assign _3483 = _867[7:7];
    assign _3482 = _867[6:6];
    assign _3484 = _3482 | _3483;
    assign _3480 = _867[5:5];
    assign _3479 = _867[4:4];
    assign _3481 = _3479 | _3480;
    assign _3485 = _3481 | _3484;
    assign _3476 = _867[3:3];
    assign _3475 = _867[2:2];
    assign _3477 = _3475 | _3476;
    assign _3473 = _867[1:1];
    assign _3472 = _867[0:0];
    assign _3474 = _3472 | _3473;
    assign _3478 = _3474 | _3477;
    assign _3486 = _3478 | _3485;
    assign _3519 = _3486 ? _3518 : _1234;
    assign _3256 = _3243 + _3549;
    assign _3252 = _3243 == _3585;
    assign _3253 = ~ _3252;
    assign _3250 = f_changed[0:0];
    assign _3254 = _3250 & _3253;
    assign _3257 = _3254 ? _3256 : _3243;
    assign _3247 = f_changed[0:0];
    assign _3248 = ~ _3247;
    assign _3246 = f_chg_now[0:0];
    assign _3249 = _3246 & _3248;
    assign _3259 = _3249 ? _3549 : _3257;
    assign _3240 = _358 == _1439;
    assign _3245 = _3240 ? _1234 : _3243;
    assign _3238 = _358 == _1438;
    assign _3260 = _3238 ? _3259 : _3245;
    assign _47 = _3260;
    always @(posedge _351) begin
        if (_349)
            _3243 <= _1234;
        else
            _3243 <= _47;
    end
    assign _3461 = f_watch[0:0];
    assign _3460 = f_changed[0:0];
    assign _3462 = _3460 & _3461;
    assign _3464 = _3462 ? _3243 : _1234;
    assign _3278 = _3265 + _3549;
    assign _3274 = _3265 == _3585;
    assign _3275 = ~ _3274;
    assign _3272 = f_changed[1:1];
    assign _3276 = _3272 & _3275;
    assign _3279 = _3276 ? _3278 : _3265;
    assign _3269 = f_changed[1:1];
    assign _3270 = ~ _3269;
    assign _3268 = f_chg_now[1:1];
    assign _3271 = _3268 & _3270;
    assign _3281 = _3271 ? _3549 : _3279;
    assign _3262 = _358 == _1439;
    assign _3267 = _3262 ? _1234 : _3265;
    assign _3261 = _358 == _1438;
    assign _3282 = _3261 ? _3281 : _3267;
    assign _48 = _3282;
    always @(posedge _351) begin
        if (_349)
            _3265 <= _1234;
        else
            _3265 <= _48;
    end
    assign _3456 = f_watch[1:1];
    assign _3455 = f_changed[1:1];
    assign _3457 = _3455 & _3456;
    assign _3459 = _3457 ? _3265 : _1234;
    assign _3465 = _3459 < _3464;
    assign _3466 = _3465 ? _3464 : _3459;
    assign _3300 = _3287 + _3549;
    assign _3296 = _3287 == _3585;
    assign _3297 = ~ _3296;
    assign _3294 = f_changed[2:2];
    assign _3298 = _3294 & _3297;
    assign _3301 = _3298 ? _3300 : _3287;
    assign _3291 = f_changed[2:2];
    assign _3292 = ~ _3291;
    assign _3290 = f_chg_now[2:2];
    assign _3293 = _3290 & _3292;
    assign _3303 = _3293 ? _3549 : _3301;
    assign _3284 = _358 == _1439;
    assign _3289 = _3284 ? _1234 : _3287;
    assign _3283 = _358 == _1438;
    assign _3304 = _3283 ? _3303 : _3289;
    assign _49 = _3304;
    always @(posedge _351) begin
        if (_349)
            _3287 <= _1234;
        else
            _3287 <= _49;
    end
    assign _3449 = f_watch[2:2];
    assign _3448 = f_changed[2:2];
    assign _3450 = _3448 & _3449;
    assign _3452 = _3450 ? _3287 : _1234;
    assign _3322 = _3309 + _3549;
    assign _3318 = _3309 == _3585;
    assign _3319 = ~ _3318;
    assign _3316 = f_changed[3:3];
    assign _3320 = _3316 & _3319;
    assign _3323 = _3320 ? _3322 : _3309;
    assign _3313 = f_changed[3:3];
    assign _3314 = ~ _3313;
    assign _3312 = f_chg_now[3:3];
    assign _3315 = _3312 & _3314;
    assign _3325 = _3315 ? _3549 : _3323;
    assign _3306 = _358 == _1439;
    assign _3311 = _3306 ? _1234 : _3309;
    assign _3305 = _358 == _1438;
    assign _3326 = _3305 ? _3325 : _3311;
    assign _50 = _3326;
    always @(posedge _351) begin
        if (_349)
            _3309 <= _1234;
        else
            _3309 <= _50;
    end
    assign _3444 = f_watch[3:3];
    assign _3443 = f_changed[3:3];
    assign _3445 = _3443 & _3444;
    assign _3447 = _3445 ? _3309 : _1234;
    assign _3453 = _3447 < _3452;
    assign _3454 = _3453 ? _3452 : _3447;
    assign _3467 = _3454 < _3466;
    assign _3468 = _3467 ? _3466 : _3454;
    assign _3344 = _3331 + _3549;
    assign _3340 = _3331 == _3585;
    assign _3341 = ~ _3340;
    assign _3338 = f_changed[4:4];
    assign _3342 = _3338 & _3341;
    assign _3345 = _3342 ? _3344 : _3331;
    assign _3335 = f_changed[4:4];
    assign _3336 = ~ _3335;
    assign _3334 = f_chg_now[4:4];
    assign _3337 = _3334 & _3336;
    assign _3347 = _3337 ? _3549 : _3345;
    assign _3328 = _358 == _1439;
    assign _3333 = _3328 ? _1234 : _3331;
    assign _3327 = _358 == _1438;
    assign _3348 = _3327 ? _3347 : _3333;
    assign _51 = _3348;
    always @(posedge _351) begin
        if (_349)
            _3331 <= _1234;
        else
            _3331 <= _51;
    end
    assign _3435 = f_watch[4:4];
    assign _3434 = f_changed[4:4];
    assign _3436 = _3434 & _3435;
    assign _3438 = _3436 ? _3331 : _1234;
    assign _3366 = _3353 + _3549;
    assign _3362 = _3353 == _3585;
    assign _3363 = ~ _3362;
    assign _3360 = f_changed[5:5];
    assign _3364 = _3360 & _3363;
    assign _3367 = _3364 ? _3366 : _3353;
    assign _3357 = f_changed[5:5];
    assign _3358 = ~ _3357;
    assign _3356 = f_chg_now[5:5];
    assign _3359 = _3356 & _3358;
    assign _3369 = _3359 ? _3549 : _3367;
    assign _3350 = _358 == _1439;
    assign _3355 = _3350 ? _1234 : _3353;
    assign _3349 = _358 == _1438;
    assign _3370 = _3349 ? _3369 : _3355;
    assign _52 = _3370;
    always @(posedge _351) begin
        if (_349)
            _3353 <= _1234;
        else
            _3353 <= _52;
    end
    assign _3430 = f_watch[5:5];
    assign _3429 = f_changed[5:5];
    assign _3431 = _3429 & _3430;
    assign _3433 = _3431 ? _3353 : _1234;
    assign _3439 = _3433 < _3438;
    assign _3440 = _3439 ? _3438 : _3433;
    assign _3388 = _3375 + _3549;
    assign _3384 = _3375 == _3585;
    assign _3385 = ~ _3384;
    assign _3382 = f_changed[6:6];
    assign _3386 = _3382 & _3385;
    assign _3389 = _3386 ? _3388 : _3375;
    assign _3379 = f_changed[6:6];
    assign _3380 = ~ _3379;
    assign _3378 = f_chg_now[6:6];
    assign _3381 = _3378 & _3380;
    assign _3391 = _3381 ? _3549 : _3389;
    assign _3372 = _358 == _1439;
    assign _3377 = _3372 ? _1234 : _3375;
    assign _3371 = _358 == _1438;
    assign _3392 = _3371 ? _3391 : _3377;
    assign _53 = _3392;
    always @(posedge _351) begin
        if (_349)
            _3375 <= _1234;
        else
            _3375 <= _53;
    end
    assign _3423 = f_watch[6:6];
    assign _3422 = f_changed[6:6];
    assign _3424 = _3422 & _3423;
    assign _3426 = _3424 ? _3375 : _1234;
    assign _3410 = _3397 + _3549;
    assign _3406 = _3397 == _3585;
    assign _3407 = ~ _3406;
    assign _3404 = f_changed[7:7];
    assign _3408 = _3404 & _3407;
    assign _3411 = _3408 ? _3410 : _3397;
    assign _3401 = f_changed[7:7];
    assign _3402 = ~ _3401;
    assign _3400 = f_chg_now[7:7];
    assign _3403 = _3400 & _3402;
    assign _3413 = _3403 ? _3549 : _3411;
    assign _3394 = _358 == _1439;
    assign _3399 = _3394 ? _1234 : _3397;
    assign _3393 = _358 == _1438;
    assign _3414 = _3393 ? _3413 : _3399;
    assign _54 = _3414;
    always @(posedge _351) begin
        if (_349)
            _3397 <= _1234;
        else
            _3397 <= _54;
    end
    assign _3418 = f_watch[7:7];
    assign _3417 = f_changed[7:7];
    assign _3419 = _3417 & _3418;
    assign _3421 = _3419 ? _3397 : _1234;
    assign _3427 = _3421 < _3426;
    assign _3428 = _3427 ? _3426 : _3421;
    assign _3441 = _3428 < _3440;
    assign _3442 = _3441 ? _3440 : _3428;
    assign _3469 = _3442 < _3468;
    assign _3470 = _3469 ? _3468 : _3442;
    assign _3471 = f_unexp_now ? _3470 : _1234;
    assign _3520 = f_amb_now ? _3519 : _3471;
    assign _3415 = ts_reg[2:0];
    assign _3521 = _3415 < _3520;
    assign _3523 = _3521 ? ts_hi_m1 : _3522;
    assign _3525 = { _3523,
                     _3524 };
    assign _3526 = { _3525,
                     _1367,
                     _2760,
                     _381 };
    always @(posedge _351) begin
        if (_349)
            _3529 <= _3584;
        else
            _3529 <= _3526;
    end
    assign _55 = _3529;
    always @(posedge _351) begin
        if (_349)
            _3546 <= _3584;
        else
            if (_3545)
                _3546 <= _55;
    end
    assign _3539 = _3537 + _3549;
    assign _3540 = _3534 ? _3539 : _3537;
    assign _56 = _3540;
    always @(posedge _351) begin
        if (_349)
            _3537 <= _1234;
        else
            _3537 <= _56;
    end
    always @* begin
        case (_3537)
        0:
            _3589 <= _3546;
        1:
            _3589 <= _3552;
        2:
            _3589 <= _3558;
        3:
            _3589 <= _3564;
        4:
            _3589 <= _3570;
        5:
            _3589 <= _3576;
        6:
            _3589 <= _3582;
        default:
            _3589 <= _3588;
        endcase
    end
    assign _57 = _3589;
    assign _7158 = _57[7:0];
    assign _7157 = _1495[2:0];
    always @* begin
        case (_7157)
        0:
            _7164 <= _7158;
        1:
            _7164 <= _7159;
        2:
            _7164 <= _7160;
        3:
            _7164 <= _7161;
        4:
            _7164 <= _7162;
        default:
            _7164 <= _7163;
        endcase
    end
    assign _7166 = _107 ? _1447 : _7164;
    assign _7155 = _60[31:24];
    assign _7154 = _60[23:16];
    assign _7153 = _60[15:8];
    assign _59 = ram_cov_rdata;
    assign _3590 = ~ f_sweeping;
    assign _3591 = _1475 & _3590;
    assign _3593 = _3591 ? _59 : _1414;
    assign _60 = _3593;
    assign _7152 = _60[7:0];
    assign _7151 = _1495[1:0];
    always @* begin
        case (_7151)
        0:
            _7156 <= _7152;
        1:
            _7156 <= _7153;
        2:
            _7156 <= _7154;
        default:
            _7156 <= _7155;
        endcase
    end
    assign _7145 = _61[23:20];
    assign _7146 = { _2409,
                     _7145 };
    assign _7143 = _61[19:12];
    assign _7141 = _61[11:8];
    assign _7142 = { _2409,
                     _7141 };
    assign _3594 = { _1891,
                     _2265 };
    assign _61 = _3594;
    assign _7139 = _61[7:0];
    assign _7138 = _68[39:32];
    assign _7137 = _68[31:24];
    assign _7136 = _68[23:16];
    assign _7135 = _68[15:8];
    assign _3629 = 8'b00000001;
    assign _3630 = _3624 + _3629;
    assign _3626 = _3624 == _1445;
    assign _3627 = ~ _3626;
    assign _3618 = ~ _2202;
    assign _3615 = _2241 == _1234;
    assign _3616 = ~ _3615;
    assign _3612 = _1949 | _761;
    assign _3609 = ~ _2204;
    assign _3610 = _3608 & _3609;
    assign _3611 = _3610 & _1953;
    assign _3613 = _3611 & _3612;
    assign _3617 = _3613 & _3616;
    assign _3619 = _3617 & _3618;
    assign _3605 = _3600 & _3604;
    assign _3620 = _3605 | _3619;
    assign _3621 = _3620 | _100;
    assign _3628 = _3621 & _3627;
    assign _3631 = _3628 ? _3630 : _3624;
    assign _3633 = _3597 ? _1447 : _3631;
    assign _62 = _3633;
    always @(posedge _351) begin
        if (_349)
            _3624 <= _1447;
        else
            _3624 <= _62;
    end
    assign _3672 = _3666 + _3629;
    assign _3668 = _3666 == _1445;
    assign _3669 = ~ _3668;
    assign _3660 = ~ _1809;
    assign _3657 = _1848 == _1234;
    assign _3658 = ~ _3657;
    assign _3654 = _1553 | _775;
    assign _3651 = ~ _1811;
    assign _3652 = _3650 & _3651;
    assign _3653 = _3652 & _1557;
    assign _3655 = _3653 & _3654;
    assign _3659 = _3655 & _3658;
    assign _3661 = _3659 & _3660;
    assign _3604 = _3601 ? _3603 : _735;
    assign _3646 = _3643 & _3604;
    assign _3647 = _3645 | _3646;
    assign _3662 = _3647 | _3661;
    assign _3663 = _3662 | _99;
    assign _3670 = _3663 & _3669;
    assign _3673 = _3670 ? _3672 : _3666;
    assign _3675 = _3597 ? _1447 : _3673;
    assign _63 = _3675;
    always @(posedge _351) begin
        if (_349)
            _3666 <= _1447;
        else
            _3666 <= _63;
    end
    assign _3728 = _3722 + _3629;
    assign _3724 = _3722 == _1445;
    assign _3725 = ~ _3724;
    assign _3718 = _3715 & _735;
    assign _3719 = _3717 | _3718;
    assign _3726 = _3719 & _3725;
    assign _3729 = _3726 ? _3728 : _3722;
    assign _3731 = _3597 ? _1447 : _3729;
    assign _64 = _3731;
    always @(posedge _351) begin
        if (_349)
            _3722 <= _1447;
        else
            _3722 <= _64;
    end
    assign _3741 = _3735 + _3629;
    assign _3737 = _3735 == _1445;
    assign _3738 = ~ _3737;
    assign _3739 = _3732 & _3738;
    assign _3742 = _3739 ? _3741 : _3735;
    assign _3744 = _3597 ? _1447 : _3742;
    assign _65 = _3744;
    always @(posedge _351) begin
        if (_349)
            _3735 <= _1447;
        else
            _3735 <= _65;
    end
    assign _3773 = _3767 + _3629;
    assign _3769 = _3767 == _1445;
    assign _3770 = ~ _3769;
    assign _3771 = _3764 & _3770;
    assign _3774 = _3771 ? _3773 : _3767;
    assign _3758 = _1425[5:5];
    assign _3757 = _3755 == _2409;
    assign _3759 = _3757 ? _3758 : _1226;
    assign _3760 = _3753 ? _3759 : _1226;
    assign _66 = _3760;
    always @(posedge _351) begin
        if (_349)
            _3597 <= _1226;
        else
            _3597 <= _66;
    end
    assign _3776 = _3597 ? _1447 : _3774;
    assign _67 = _3776;
    always @(posedge _351) begin
        if (_349)
            _3767 <= _1447;
        else
            _3767 <= _67;
    end
    assign _3777 = { _3767,
                     _3735,
                     _3722,
                     _3666,
                     _3624 };
    assign _68 = _3777;
    assign _7134 = _68[7:0];
    assign _7133 = _1495[3:0];
    always @* begin
        case (_7133)
        0:
            _7148 <= _7134;
        1:
            _7148 <= _7135;
        2:
            _7148 <= _7136;
        3:
            _7148 <= _7137;
        4:
            _7148 <= _7138;
        5:
            _7148 <= _7139;
        6:
            _7148 <= _7142;
        7:
            _7148 <= _7143;
        8:
            _7148 <= _7146;
        default:
            _7148 <= _1447;
        endcase
    end
    assign _69 = _1537;
    assign _7129 = { gnd,
                     _69 };
    assign _7128 = { _1234,
                     _2791 };
    assign _7125 = _2779[4:0];
    assign _7123 = _2779[5:5];
    assign _7126 = { _7123,
                     _2534,
                     _7125 };
    assign _7122 = 8'b01000000;
    assign _7121 = 8'b00100000;
    assign _7120 = 8'b00100100;
    assign _7119 = 8'b00000010;
    assign _3831 = 1'b1;
    assign _3793 = f_act_en & _3792;
    assign _3827 = _3793 & _3826;
    assign _3832 = _3827 ? _3831 : _3830;
    assign _3834 = _3780 ? _1226 : _3832;
    assign _70 = _3834;
    always @(posedge _351) begin
        if (_349)
            _3830 <= _1226;
        else
            _3830 <= _70;
    end
    assign _71 = _3830;
    assign _72 = f_sweeping;
    assign _73 = f_image_valid;
    assign _7118 = { _73,
                     _72,
                     _71,
                     _2856 };
    assign _3843 = _1495[3:0];
    assign _3845 = _3843 == _2399;
    assign _3846 = _3845 ? _1425 : _2603;
    assign _3847 = _3842 ? _3846 : _2603;
    assign _74 = _3847;
    always @(posedge _351) begin
        if (_349)
            _2603 <= _1447;
        else
            _2603 <= _74;
    end
    assign _3848 = _1495[3:0];
    assign _3850 = _3848 == _2404;
    assign _3851 = _3850 ? _1425 : _2606;
    assign _3852 = _3842 ? _3851 : _2606;
    assign _75 = _3852;
    always @(posedge _351) begin
        if (_349)
            _2606 <= _1447;
        else
            _2606 <= _75;
    end
    assign _3853 = _1495[3:0];
    assign _3855 = _3853 == _2409;
    assign _3856 = _3855 ? _1425 : _2609;
    assign _3857 = _3842 ? _3856 : _2609;
    assign _76 = _3857;
    always @(posedge _351) begin
        if (_349)
            _2609 <= _1447;
        else
            _2609 <= _76;
    end
    assign _7116 = _1495[3:0];
    always @* begin
        case (_7116)
        0:
            _7131 <= _2609;
        1:
            _7131 <= _2606;
        2:
            _7131 <= _2603;
        3:
            _7131 <= _7118;
        4:
            _7131 <= _7119;
        5:
            _7131 <= _7120;
        6:
            _7131 <= _7121;
        7:
            _7131 <= _7122;
        8:
            _7131 <= _6779;
        9:
            _7131 <= _6787;
        10:
            _7131 <= _6795;
        11:
            _7131 <= _6803;
        12:
            _7131 <= _7126;
        13:
            _7131 <= _7128;
        14:
            _7131 <= _7129;
        default:
            _7131 <= _1447;
        endcase
    end
    assign _7112 = _79[15:8];
    assign _3891 = _3889 ? _3549 : _3880;
    assign _3879 = f_lane0_out ? _3567 : _3555;
    assign _3880 = _3873 ? _3879 : _3876;
    assign _3892 = _2147 ? _3891 : _3880;
    assign _3894 = _3859 ? _1234 : _3892;
    assign _3896 = _3608 ? _1234 : _3894;
    assign _77 = _3896;
    always @(posedge _351) begin
        if (_349)
            _3876 <= _1234;
        else
            _3876 <= _77;
    end
    assign _3937 = { _761,
                     _764,
                     _767,
                     _770,
                     gnd,
                     _3876 };
    assign _3930 = _3928 ? _3549 : _3919;
    assign _3918 = f_lane1_out ? _3567 : _3555;
    assign _3919 = _3912 ? _3918 : _3915;
    assign _3931 = _1754 ? _3930 : _3919;
    assign _3933 = _3898 ? _1234 : _3931;
    assign _3935 = _3650 ? _1234 : _3933;
    assign _78 = _3935;
    always @(posedge _351) begin
        if (_349)
            _3915 <= _1234;
        else
            _3915 <= _78;
    end
    assign _3936 = { _775,
                     _778,
                     _781,
                     _784,
                     gnd,
                     _3915 };
    assign _3938 = { _3936,
                     _3937 };
    assign _79 = _3938;
    assign _7111 = _79[7:0];
    assign _7110 = _3944[23:16];
    assign _7109 = _3944[15:8];
    assign _3943 = 24'b000000000000000000000000;
    assign _3955 = _82[31:8];
    assign _3951 = _1495[3:0];
    assign _3953 = _3951 == _2369;
    assign _3949 = _1409 == _1234;
    assign _3947 = _1401 & _1406;
    assign _3950 = _3947 & _3949;
    assign _3954 = _3950 & _3953;
    assign _3956 = _3954 ? _3955 : _3944;
    assign _3957 = _3946 ? _3956 : _3944;
    assign _3958 = _3941 ? _3957 : _3944;
    assign _80 = _3958;
    always @(posedge _351) begin
        if (_349)
            _3944 <= _3943;
        else
            _3944 <= _80;
    end
    assign _7108 = _3944[7:0];
    assign _3959 = 32'b00000000000000000000000000000001;
    assign _3960 = ts_reg + _3959;
    assign _81 = _3960;
    always @(posedge _351) begin
        if (_349)
            ts_reg <= _1414;
        else
            ts_reg <= _81;
    end
    assign _82 = ts_reg;
    assign _7107 = _82[7:0];
    assign _83 = _1367;
    assign _7106 = { _2534,
                     _83 };
    assign _4033 = _4029 ? _4021 : _4032;
    assign _4035 = _3780 ? _1234 : _4033;
    assign _84 = _4035;
    always @(posedge _351) begin
        if (_349)
            _4032 <= _1234;
        else
            _4032 <= _84;
    end
    assign _85 = _4032;
    assign _4028 = ~ _4027;
    assign _4018 = _3966 ? _3549 : _3555;
    assign _4015 = _3990 ? _3561 : _3567;
    assign _4019 = _3982 ? _4018 : _4015;
    assign _4011 = _3999 ? _3573 : _3579;
    assign _4012 = _4004 ? _4011 : _3585;
    assign _4020 = _3995 ? _4019 : _4012;
    assign _4003 = _4002 & _3601;
    assign _3996 = _1874 | _1473;
    assign _3997 = _3996 | _3974;
    assign _3998 = _3997 | _1527;
    assign _3999 = f_sweeping & _3998;
    assign _4004 = _3999 | _4003;
    assign _4005 = _4004 | _1543;
    assign _3991 = f_image_valid & _2525;
    assign _3992 = ~ _3991;
    assign _3993 = _2510 & _3992;
    assign _3988 = _3985[1:1];
    assign _3989 = _3988 & _2452;
    assign _4043 = _1495[5:5];
    assign _4045 = _4043 == _1226;
    assign _4047 = _4045 ? _1438 : _2534;
    assign _4040 = _1495[5:5];
    assign _4042 = _4040 == _3831;
    assign _4049 = _4042 ? _1439 : _4047;
    assign _4050 = _4038 ? _4049 : _2534;
    assign _86 = _4050;
    always @(posedge _351) begin
        if (_349)
            _3985 <= _2534;
        else
            _3985 <= _86;
    end
    assign _3986 = _3985[0:0];
    assign _3987 = _3986 & _2426;
    assign _3990 = _3987 | _3989;
    assign _3994 = _3990 | _3993;
    assign _87 = _1363;
    always @(posedge _351) begin
        if (_349)
            _1431 <= _1226;
        else
            _1431 <= _87;
    end
    assign _3979 = _1363 | _1431;
    assign _3978 = _1473 & _1475;
    assign _3980 = _3978 & _3979;
    assign _3976 = ~ _1475;
    assign _3973 = _1409 == _3555;
    assign _3968 = _1393 == _1234;
    assign _3969 = _3941 & _3968;
    assign _3970 = _3969 & _1401;
    assign _3971 = _3970 & _1406;
    assign _3974 = _3971 & _3973;
    assign _1497 = 2'b11;
    assign _1496 = _1495[1:0];
    assign _1498 = _1496 == _1497;
    assign _4053 = _1498 ? _3831 : _1226;
    assign _1411 = _1409 == _3555;
    assign _1412 = _1408 & _1411;
    assign _4054 = _1412 ? _4053 : _1226;
    assign _88 = _4054;
    always @(posedge _351) begin
        if (_349)
            _1473 <= _1226;
        else
            _1473 <= _88;
    end
    assign _3975 = _1473 | _3974;
    assign _3977 = _3975 & _3976;
    assign _3981 = _3977 | _3980;
    assign _3965 = ~ _1475;
    assign _3964 = _1874 | _3963;
    assign _3966 = _3964 & _3965;
    assign _3982 = _3966 | _3981;
    assign _3995 = _3982 | _3994;
    assign _4006 = _3995 | _4005;
    assign _4021 = _4006 ? _4020 : _1234;
    assign _4023 = _4021 == _1234;
    assign _4024 = ~ _4023;
    assign _4029 = _4024 & _4028;
    assign _4061 = _4029 ? _3831 : _4027;
    assign _4057 = _1425[3:3];
    assign _4056 = _3755 == _2409;
    assign _4058 = _4056 ? _4057 : _1226;
    assign _4059 = _3753 ? _4058 : _1226;
    assign _89 = _4059;
    always @(posedge _351) begin
        if (_349)
            _3780 <= _1226;
        else
            _3780 <= _89;
    end
    assign _4063 = _3780 ? _1226 : _4061;
    assign _90 = _4063;
    always @(posedge _351) begin
        if (_349)
            _4027 <= _1226;
        else
            _4027 <= _90;
    end
    assign _91 = _4027;
    assign _92 = f_tx_empty;
    assign _93 = _1368;
    always @(posedge _351) begin
        if (_349)
            _1371 <= _1447;
        else
            _1371 <= _93;
    end
    assign _1368 = { _1367,
                     f_winner };
    assign _3762 = _1368 == _1371;
    assign _3763 = ~ _3762;
    assign _4064 = ~ _1363;
    assign _4065 = _1360 & _4064;
    assign _94 = _4065;
    always @(posedge _351) begin
        if (_349)
            _1363 <= _1226;
        else
            _1363 <= _94;
    end
    assign _1359 = _1358[2:2];
    assign _1360 = _1355 & _1359;
    assign _3761 = _1360 & _1363;
    assign _3764 = _3761 & _3763;
    assign _4067 = _3764 ? _3831 : _2769;
    assign _4069 = _2526 ? _1226 : _4067;
    assign _95 = _4069;
    always @(posedge _351) begin
        if (_349)
            _2769 <= _1226;
        else
            _2769 <= _95;
    end
    assign _96 = _2769;
    assign _3732 = _113 & _3048;
    assign _4074 = _3732 ? _3831 : _4072;
    assign _4076 = _2526 ? _1226 : _4074;
    assign _97 = _4076;
    always @(posedge _351) begin
        if (_349)
            _4072 <= _1226;
        else
            _4072 <= _97;
    end
    assign _98 = _4072;
    assign _4077 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4077;
    assign _99 = f_pkt_drop1;
    assign _4079 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4079;
    assign _100 = f_pkt_drop0;
    assign _4086 = _100 | _99;
    assign _4084 = _293 & _3603;
    assign _3716 = ~ _3715;
    assign _3709 = _3678 & f_eng_push;
    assign _3717 = _3709 & _3716;
    assign _3644 = ~ _3643;
    assign _3640 = _3636 & _3639;
    assign _3645 = _3640 & _3644;
    assign _4081 = _3645 | _3717;
    assign _101 = _4081;
    assign _4082 = f_rx_push & _735;
    assign _4083 = _4082 | _101;
    assign _4085 = _4083 | _4084;
    assign _4087 = _4085 | _4086;
    assign _4089 = _4087 ? _3831 : _2766;
    assign _4091 = _2526 ? _1226 : _4089;
    assign _102 = _4091;
    always @(posedge _351) begin
        if (_349)
            _2766 <= _1226;
        else
            _2766 <= _102;
    end
    assign _103 = _2766;
    assign _7104 = { _103,
                     _98,
                     _96,
                     _92,
                     _91,
                     _85 };
    assign _4093 = _3755 == _2389;
    assign _4094 = _4093 ? _1425 : _2600;
    assign _4095 = _3753 ? _4094 : _2600;
    assign _104 = _4095;
    always @(posedge _351) begin
        if (_349)
            _2600 <= _1447;
        else
            _2600 <= _104;
    end
    assign _7103 = { _2534,
                     _2522 };
    assign _7101 = { _2534,
                     _2517 };
    assign _7099 = { _2534,
                     _1358 };
    assign _105 = f_in_fetch;
    assign _106 = _3603;
    assign _107 = _2798;
    assign _7096 = ~ _107;
    assign _108 = _2845;
    assign _7095 = ~ _108;
    assign _2730 = _465[60:60];
    assign _2731 = f_in_eval & _2730;
    assign _109 = _2731;
    assign _4104 = _465[61:61];
    assign _4105 = f_entry_now & _4104;
    assign _4107 = _4105 ? _3831 : _2804;
    assign _4098 = _1425[2:2];
    assign _4097 = _3755 == _2409;
    assign _4099 = _4097 ? _4098 : _1226;
    assign _4100 = _3753 ? _4099 : _1226;
    assign _110 = _4100;
    always @(posedge _351) begin
        if (_349)
            _4103 <= _1226;
        else
            _4103 <= _110;
    end
    assign _4109 = _4103 ? _1226 : _4107;
    assign _4111 = _2526 ? _1226 : _4109;
    assign _111 = _4111;
    always @(posedge _351) begin
        if (_349)
            _2804 <= _1226;
        else
            _2804 <= _111;
    end
    assign _4131 = _114 + _2404;
    assign _4129 = _114 - _2404;
    assign _4132 = _3050 ? _4131 : _4129;
    assign _3533 = ~ _2798;
    assign _4117 = _1495[2:0];
    assign _4119 = _4117 == _3573;
    assign _4115 = _1409 == _3561;
    assign _4116 = _4113 & _4115;
    assign _4120 = _4116 & _4119;
    assign _4123 = _4120 ? _3831 : _1226;
    assign _112 = _4123;
    always @(posedge _351) begin
        if (_349)
            _3532 <= _1226;
        else
            _3532 <= _112;
    end
    assign _3534 = _3532 & _3533;
    assign _3048 = _114 == _2369;
    assign _3049 = ~ _3048;
    always @(posedge _351) begin
        if (_349)
            _4126 <= _1226;
        else
            _4126 <= f_viol_now;
    end
    assign _113 = _4126;
    assign _3050 = _113 & _3049;
    assign _4127 = _3050 ^ _3534;
    assign _4133 = _4127 ? _4132 : _114;
    always @(posedge _351) begin
        if (_349)
            _4136 <= _2409;
        else
            _4136 <= _4133;
    end
    assign _114 = _4136;
    assign _2798 = _114 == _2409;
    assign _2799 = ~ _2798;
    assign _4140 = _1425[4:0];
    assign _4137 = _1495[3:0];
    assign _4139 = _4137 == _2344;
    assign _4141 = _4139 ? _4140 : _2791;
    assign _4142 = _3842 ? _4141 : _2791;
    assign _115 = _4142;
    always @(posedge _351) begin
        if (_349)
            _2791 <= _2856;
        else
            _2791 <= _115;
    end
    assign _2792 = { gnd,
                     _2791 };
    assign _2793 = _2792 < _294;
    assign _2794 = ~ _2793;
    assign _2788 = _2779[5:5];
    assign _2795 = _2788 & _2794;
    assign _2778 = 6'b000000;
    assign _4147 = _1425[4:0];
    assign _4146 = _1425[7:7];
    assign _4148 = { _4146,
                     _4147 };
    assign _4143 = _1495[3:0];
    assign _4145 = _4143 == _2349;
    assign _4149 = _4145 ? _4148 : _2779;
    assign _4150 = _3842 ? _4149 : _2779;
    assign _116 = _4150;
    always @(posedge _351) begin
        if (_349)
            _2779 <= _2778;
        else
            _2779 <= _116;
    end
    assign _2780 = _2779[4:0];
    assign _2782 = _2780 == _2856;
    assign _2784 = _2782 ? _2862 : _2780;
    assign _2785 = { gnd,
                     _2784 };
    assign _2786 = _147 < _2785;
    assign _2787 = ~ _2786;
    assign _2796 = _2787 | _2795;
    assign _2800 = _2796 | _2799;
    assign _2801 = _2800 | _2735;
    assign _2805 = _2801 | _2804;
    assign _117 = _2805;
    assign _4155 = f_policy == _1497;
    assign _4157 = _4155 ? _3831 : _2735;
    assign _4153 = f_policy == _2534;
    assign _4159 = _4153 ? _3831 : _4157;
    assign _4160 = f_viol_now ? _4159 : _2735;
    assign _4161 = _1355 ? _2735 : _4160;
    assign _4151 = _358 == _1439;
    assign _4162 = _4151 ? _4161 : _2735;
    assign _4164 = _2526 ? _1226 : _4162;
    assign _118 = _4164;
    always @(posedge _351) begin
        if (_349)
            _2735 <= _1226;
        else
            _2735 <= _118;
    end
    assign _119 = _2735;
    assign _7028 = f_entry_now ? _1439 : _358;
    assign _7024 = _4180 ? _1438 : _358;
    assign _7015 = f_policy == _1497;
    assign _7017 = _7015 ? _2534 : _358;
    assign _7014 = f_policy == _1439;
    assign _7019 = _7014 ? _1438 : _7017;
    assign _7013 = f_policy == _2534;
    assign _7021 = _7013 ? _2534 : _7019;
    assign _7022 = f_viol_now ? _7021 : _358;
    assign _1350 = f_chgmask3 & f_multi_eff;
    assign _1352 = _1350 == _1447;
    assign _1343 = _1298 == _1223;
    assign _1338 = 16'b0000000000000000;
    assign _1339 = _1298 == _1338;
    assign _1340 = _1339 & _1320;
    assign _1337 = _1274 == _1294;
    assign _1341 = _1337 | _1340;
    assign _1344 = _1273 ? _1343 : _1341;
    assign _1334 = _819[3:0];
    assign _1336 = _1334 == _2409;
    assign _1345 = _1336 | _1344;
    assign _1332 = _1298 == _1223;
    assign _1328 = _1298 == _1338;
    assign _1329 = _1328 & _1320;
    assign _1326 = _1274 == _1294;
    assign _1330 = _1326 | _1329;
    assign _1333 = _1273 ? _1332 : _1330;
    assign _1324 = _1285 == _1223;
    assign _1319 = { _1241,
                     f_adjage3 };
    assign _1320 = _1271 < _1319;
    assign _1317 = _1285 == _1338;
    assign _1321 = _1317 & _1320;
    assign _1315 = _1274 == _1282;
    assign _1322 = _1315 | _1321;
    assign _1325 = _1273 ? _1324 : _1322;
    assign _1314 = _861[104:103];
    always @* begin
        case (_1314)
        0:
            _1346 <= vdd;
        1:
            _1346 <= _1325;
        2:
            _1346 <= _1333;
        default:
            _1346 <= _1345;
        endcase
    end
    assign _1313 = ~ _792;
    assign _1347 = _1313 | _1346;
    assign _1306 = _861[62:62];
    assign _1305 = _1303 == _2409;
    assign _1307 = _1305 & _1306;
    assign _1308 = _1307 & f_tx_last;
    assign _1309 = ~ _1308;
    assign _1303 = _861[61:58];
    always @* begin
        case (_1303)
        0:
            _1310 <= _1309;
        1:
            _1310 <= _723;
        2:
            _1310 <= _727;
        3:
            _1310 <= _731;
        4:
            _1310 <= f_tx_empty;
        5:
            _1310 <= _735;
        6:
            _1310 <= f_flag6;
        7:
            _1310 <= _756;
        8:
            _1310 <= _761;
        9:
            _1310 <= _764;
        10:
            _1310 <= _767;
        11:
            _1310 <= _770;
        12:
            _1310 <= _775;
        13:
            _1310 <= _778;
        14:
            _1310 <= _781;
        default:
            _1310 <= _784;
        endcase
    end
    assign _1311 = _1310 ^ _1306;
    assign _1298 = _861[57:42];
    assign _1300 = _1298 == _1223;
    assign _1293 = 17'b00000000000000000;
    assign _1289 = _1171[57:42];
    assign _1290 = { gnd,
                     _1289 };
    assign _1291 = _1290 + _1278;
    always @(posedge _351) begin
        if (_349)
            _1294 <= _1293;
        else
            _1294 <= _1291;
    end
    assign _1295 = _1294 < _1274;
    assign _1296 = ~ _1295;
    assign _1285 = _861[41:26];
    assign _1287 = _1285 == _1338;
    assign _1277 = 14'b00000000000000;
    assign _1278 = { _1277,
                     _1210 };
    assign _1275 = _1171[41:26];
    assign _1276 = { gnd,
                     _1275 };
    assign _1279 = _1276 + _1278;
    always @(posedge _351) begin
        if (_349)
            _1282 <= _1293;
        else
            _1282 <= _1279;
    end
    assign _1274 = { gnd,
                     _1271 };
    assign _1283 = _1274 < _1282;
    assign _1284 = ~ _1283;
    assign _1288 = _1284 | _1287;
    assign _1297 = _1288 & _1296;
    assign _1216 = _861[25:24];
    always @* begin
        case (_1216)
        0:
            _1271 <= f_clk0;
        1:
            _1271 <= _412;
        2:
            _1271 <= _415;
        default:
            _1271 <= _415;
        endcase
    end
    assign _1273 = _1271 == _1223;
    assign _1301 = _1273 ? _1300 : _1297;
    assign _1265 = f_changed_all & f_chgmask3;
    assign _1267 = _1265 == _1447;
    assign _1268 = ~ _1267;
    assign _1264 = f_chgmask3 == _1447;
    assign _1269 = _1264 | _1268;
    assign _1258 = _861[7:0];
    assign _1256 = _861[15:8];
    assign _1257 = _381 ^ _1256;
    assign _1259 = _1257 & _1258;
    assign _1261 = _1259 == _1447;
    assign _1262 = f_valid3 & _1261;
    assign _1270 = _1262 & _1269;
    assign _1302 = _1270 & _1301;
    assign _1312 = _1302 & _1311;
    assign _1348 = _1312 & _1347;
    assign _1349 = f_in_eval & _1348;
    assign _1353 = _1349 & _1352;
    assign f_fire3 = _1353 & _876;
    assign _841 = f_chgmask0 & f_multi_eff;
    assign _843 = _841 == _1447;
    assign _829 = _704 == _1223;
    assign _825 = _704 == _1338;
    assign _826 = _825 & _803;
    assign _823 = _420 == _700;
    assign _827 = _823 | _826;
    assign _830 = _418 ? _829 : _827;
    assign _820 = _819[3:0];
    assign _822 = _820 == _2409;
    assign _831 = _822 | _830;
    assign _815 = _704 == _1223;
    assign _811 = _704 == _1338;
    assign _812 = _811 & _803;
    assign _809 = _420 == _700;
    assign _813 = _809 | _812;
    assign _816 = _418 ? _815 : _813;
    assign _807 = _691 == _1223;
    assign _802 = { _1241,
                    f_adjage0 };
    assign _803 = _416 < _802;
    assign _797 = _691 == _1338;
    assign _804 = _797 & _803;
    assign _795 = _420 == _688;
    assign _805 = _795 | _804;
    assign _808 = _418 ? _807 : _805;
    assign _794 = _374[104:103];
    always @* begin
        case (_794)
        0:
            _832 <= vdd;
        1:
            _832 <= _808;
        2:
            _832 <= _816;
        default:
            _832 <= _831;
        endcase
    end
    assign _793 = ~ _792;
    assign _833 = _793 | _832;
    assign _712 = _374[62:62];
    assign _711 = _709 == _2409;
    assign _713 = _711 & _712;
    assign _717 = _713 & f_tx_last;
    assign _718 = ~ _717;
    assign _709 = _374[61:58];
    always @* begin
        case (_709)
        0:
            _785 <= _718;
        1:
            _785 <= _723;
        2:
            _785 <= _727;
        3:
            _785 <= _731;
        4:
            _785 <= f_tx_empty;
        5:
            _785 <= _735;
        6:
            _785 <= f_flag6;
        7:
            _785 <= _756;
        8:
            _785 <= _761;
        9:
            _785 <= _764;
        10:
            _785 <= _767;
        11:
            _785 <= _770;
        12:
            _785 <= _775;
        13:
            _785 <= _778;
        14:
            _785 <= _781;
        default:
            _785 <= _784;
        endcase
    end
    assign _786 = _785 ^ _712;
    assign _704 = _374[57:42];
    assign _706 = _704 == _1223;
    assign _695 = _443[57:42];
    assign _696 = { gnd,
                    _695 };
    assign _697 = _696 + _684;
    always @(posedge _351) begin
        if (_349)
            _700 <= _1293;
        else
            _700 <= _697;
    end
    assign _701 = _700 < _420;
    assign _702 = ~ _701;
    assign _691 = _374[41:26];
    assign _693 = _691 == _1338;
    assign _684 = { _1277,
                    _683 };
    assign _444 = _443[41:26];
    assign _445 = { gnd,
                    _444 };
    assign _685 = _445 + _684;
    always @(posedge _351) begin
        if (_349)
            _688 <= _1293;
        else
            _688 <= _685;
    end
    assign _420 = { gnd,
                    _416 };
    assign _689 = _420 < _688;
    assign _690 = ~ _689;
    assign _694 = _690 | _693;
    assign _703 = _694 & _702;
    assign _406 = _374[25:24];
    always @* begin
        case (_406)
        0:
            _416 <= f_clk0;
        1:
            _416 <= _412;
        2:
            _416 <= _415;
        default:
            _416 <= _415;
        endcase
    end
    assign _418 = _416 == _1223;
    assign _707 = _418 ? _706 : _703;
    assign _400 = f_changed_all & f_chgmask0;
    assign _402 = _400 == _1447;
    assign _403 = ~ _402;
    assign _391 = f_chgmask0 == _1447;
    assign _404 = _391 | _403;
    assign _384 = _374[7:0];
    assign _382 = _374[15:8];
    assign _383 = _381 ^ _382;
    assign _385 = _383 & _384;
    assign _387 = _385 == _1447;
    assign _6753 = f_beat + _3549;
    assign _4181 = _4180 ? _4178 : _1367;
    assign _4168 = _2526 ? _2522 : _4167;
    assign _120 = _4168;
    always @(posedge _351) begin
        if (_349)
            _4167 <= _2778;
        else
            _4167 <= _120;
    end
    assign _4171 = f_policy == _1439;
    assign _4172 = _4171 ? _4167 : _1367;
    assign _4173 = f_viol_now ? _4172 : _1367;
    assign _4182 = _1355 ? _4181 : _4173;
    assign _4169 = _358 == _1439;
    assign _4183 = _4169 ? _4182 : _1367;
    assign _4184 = _2526 ? _2517 : _4183;
    assign _121 = _4184;
    always @(posedge _351) begin
        if (_349)
            _1367 <= _2778;
        else
            _1367 <= _121;
    end
    assign _4177 = _861[110:105];
    assign _4176 = _855[110:105];
    assign _4175 = _849[110:105];
    assign _4174 = _374[110:105];
    always @* begin
        case (f_winner)
        0:
            _4178 <= _4174;
        1:
            _4178 <= _4175;
        2:
            _4178 <= _4176;
        default:
            _4178 <= _4177;
        endcase
    end
    assign _4179 = _4178 == _1367;
    assign _4180 = ~ _4179;
    assign _6749 = _4180 ? _1234 : f_beat;
    assign _6744 = f_policy == _1439;
    assign _6746 = _6744 ? _1234 : f_beat;
    assign _2753 = f_changed_all & f_watch;
    assign _2755 = _2753 == _1447;
    assign _2756 = ~ _2755;
    assign _2751 = ~ _1355;
    assign _2752 = f_in_eval & _2751;
    assign f_unexp_now = _2752 & _2756;
    assign _4188 = ~ f_amb_now;
    assign _4189 = _2750 & _4188;
    assign _4191 = _4189 ? _3831 : _4187;
    assign _4192 = _1355 ? _4187 : _4191;
    assign _4187 = f_act_en ? _1226 : _2748;
    assign _4185 = _358 == _1439;
    assign _4193 = _4185 ? _4192 : _4187;
    assign _122 = _4193;
    always @(posedge _351) begin
        if (_349)
            _2748 <= _1226;
        else
            _2748 <= _122;
    end
    assign _2749 = ~ _2748;
    assign _6738 = { _1241,
                     _6643 };
    assign _6734 = 16'b0000000000000001;
    assign _6735 = f_clk0 + _6734;
    assign _6731 = f_clk0 == _1223;
    assign _6732 = ~ _6731;
    assign _6733 = f_tick & _6732;
    assign _6736 = _6733 ? _6735 : f_clk0;
    assign _6629 = _465[26:24];
    assign _6627 = _861[93:91];
    assign _6626 = _855[93:91];
    assign _6625 = _849[93:91];
    assign _6624 = _374[93:91];
    assign _1159 = f_chgmask2 & f_multi_eff;
    assign _1161 = _1159 == _1447;
    assign _1152 = _1104 == _1223;
    assign _1148 = _1104 == _1338;
    assign _1149 = _1148 & _1129;
    assign _1146 = _1040 == _1100;
    assign _1150 = _1146 | _1149;
    assign _1153 = _1039 ? _1152 : _1150;
    assign _1143 = _819[3:0];
    assign _1145 = _1143 == _2409;
    assign _1154 = _1145 | _1153;
    assign _1141 = _1104 == _1223;
    assign _1137 = _1104 == _1338;
    assign _1138 = _1137 & _1129;
    assign _1135 = _1040 == _1100;
    assign _1139 = _1135 | _1138;
    assign _1142 = _1039 ? _1141 : _1139;
    assign _1133 = _1091 == _1223;
    assign _1128 = { _1241,
                     f_adjage2 };
    assign _1129 = _1037 < _1128;
    assign _1123 = _1091 == _1338;
    assign _1130 = _1123 & _1129;
    assign _1121 = _1040 == _1088;
    assign _1131 = _1121 | _1130;
    assign _1134 = _1039 ? _1133 : _1131;
    assign _1120 = _855[104:103];
    always @* begin
        case (_1120)
        0:
            _1155 <= vdd;
        1:
            _1155 <= _1134;
        2:
            _1155 <= _1142;
        default:
            _1155 <= _1154;
        endcase
    end
    assign _1119 = ~ _792;
    assign _1156 = _1119 | _1155;
    assign _1112 = _855[62:62];
    assign _1111 = _1109 == _2409;
    assign _1113 = _1111 & _1112;
    assign _1114 = _1113 & f_tx_last;
    assign _1115 = ~ _1114;
    assign _1109 = _855[61:58];
    always @* begin
        case (_1109)
        0:
            _1116 <= _1115;
        1:
            _1116 <= _723;
        2:
            _1116 <= _727;
        3:
            _1116 <= _731;
        4:
            _1116 <= f_tx_empty;
        5:
            _1116 <= _735;
        6:
            _1116 <= f_flag6;
        7:
            _1116 <= _756;
        8:
            _1116 <= _761;
        9:
            _1116 <= _764;
        10:
            _1116 <= _767;
        11:
            _1116 <= _770;
        12:
            _1116 <= _775;
        13:
            _1116 <= _778;
        14:
            _1116 <= _781;
        default:
            _1116 <= _784;
        endcase
    end
    assign _1117 = _1116 ^ _1112;
    assign _1104 = _855[57:42];
    assign _1106 = _1104 == _1223;
    assign _1095 = _1041[57:42];
    assign _1096 = { gnd,
                     _1095 };
    assign _1097 = _1096 + _1084;
    always @(posedge _351) begin
        if (_349)
            _1100 <= _1293;
        else
            _1100 <= _1097;
    end
    assign _1101 = _1100 < _1040;
    assign _1102 = ~ _1101;
    assign _1091 = _855[41:26];
    assign _1093 = _1091 == _1338;
    assign _1084 = { _1277,
                     _1083 };
    assign _1042 = _1041[41:26];
    assign _1043 = { gnd,
                     _1042 };
    assign _1085 = _1043 + _1084;
    always @(posedge _351) begin
        if (_349)
            _1088 <= _1293;
        else
            _1088 <= _1085;
    end
    assign _1040 = { gnd,
                     _1037 };
    assign _1089 = _1040 < _1088;
    assign _1090 = ~ _1089;
    assign _1094 = _1090 | _1093;
    assign _1103 = _1094 & _1102;
    assign _1036 = _855[25:24];
    always @* begin
        case (_1036)
        0:
            _1037 <= f_clk0;
        1:
            _1037 <= _412;
        2:
            _1037 <= _415;
        default:
            _1037 <= _415;
        endcase
    end
    assign _1039 = _1037 == _1223;
    assign _1107 = _1039 ? _1106 : _1103;
    assign _1030 = f_changed_all & f_chgmask2;
    assign _1032 = _1030 == _1447;
    assign _1033 = ~ _1032;
    assign _1029 = f_chgmask2 == _1447;
    assign _1034 = _1029 | _1033;
    assign _1023 = _855[7:0];
    assign _1021 = _855[15:8];
    assign _1022 = _381 ^ _1021;
    assign _1024 = _1022 & _1023;
    assign _1026 = _1024 == _1447;
    assign _1027 = f_valid2 & _1026;
    assign _1035 = _1027 & _1034;
    assign _1108 = _1035 & _1107;
    assign _1118 = _1108 & _1117;
    assign _1157 = _1118 & _1156;
    assign _1158 = f_in_eval & _1157;
    assign _1162 = _1158 & _1161;
    assign f_fire2 = _1162 & _876;
    assign _1166 = f_fire2 ? _1439 : _1497;
    assign f_policy = _465[59:58];
    assign _875 = f_policy == _1438;
    assign f_chgmask3 = _861[23:16];
    assign f_valid3 = _861[111:111];
    assign _865 = f_valid3 ? f_chgmask3 : _1447;
    assign f_chgmask2 = _855[23:16];
    assign f_valid2 = _855[111:111];
    assign _859 = f_valid2 ? f_chgmask2 : _1447;
    assign _853 = f_valid1 ? f_chgmask1 : _1447;
    assign f_chgmask0 = _374[23:16];
    assign _847 = f_valid0 ? f_chgmask0 : _1447;
    assign f_watch = _465[57:50];
    assign _848 = f_watch | _847;
    assign _854 = _848 | _853;
    assign _860 = _854 | _859;
    assign f_relevant = _860 | _865;
    assign _867 = f_multi_eff & f_relevant;
    assign _869 = _867 == _1447;
    assign _870 = ~ _869;
    assign f_amb_now = f_in_eval & _870;
    assign _872 = ~ f_amb_now;
    assign _876 = _872 | _875;
    assign _839 = f_changed & f_chg_now;
    assign _4198 = f_changed & f_chg_now;
    assign _4199 = _838 | _4198;
    assign _4195 = _358 == _1439;
    assign _4197 = _4195 ? _1447 : _838;
    assign _4194 = _358 == _1438;
    assign _4200 = _4194 ? _4199 : _4197;
    assign _4202 = _2526 ? _1447 : _4200;
    assign _123 = _4202;
    always @(posedge _351) begin
        if (_349)
            _838 <= _1447;
        else
            _838 <= _123;
    end
    assign f_multi_eff = _838 | _839;
    assign _1016 = f_chgmask1 & f_multi_eff;
    assign _1018 = _1016 == _1447;
    assign _1009 = _961 == _1223;
    assign _1005 = _961 == _1338;
    assign _1006 = _1005 & _986;
    assign _1003 = _897 == _957;
    assign _1007 = _1003 | _1006;
    assign _1010 = _896 ? _1009 : _1007;
    assign _818 = 16'b1010110011100001;
    assign _4207 = _819[10:10];
    assign _4206 = _819[12:12];
    assign _4208 = _4206 ^ _4207;
    assign _4205 = _819[13:13];
    assign _4209 = _4205 ^ _4208;
    assign _4204 = _819[15:15];
    assign _4210 = _4204 ^ _4209;
    assign _4203 = _819[14:0];
    assign _4211 = { _4203,
                     _4210 };
    assign _124 = _4211;
    always @(posedge _351) begin
        if (_349)
            _819 <= _818;
        else
            _819 <= _124;
    end
    assign _1000 = _819[3:0];
    assign _1002 = _1000 == _2409;
    assign _1011 = _1002 | _1010;
    assign _998 = _961 == _1223;
    assign _994 = _961 == _1338;
    assign _995 = _994 & _986;
    assign _992 = _897 == _957;
    assign _996 = _992 | _995;
    assign _999 = _896 ? _998 : _996;
    assign _990 = _948 == _1223;
    assign _985 = { _1241,
                    f_adjage1 };
    assign _986 = _894 < _985;
    assign _980 = _948 == _1338;
    assign _987 = _980 & _986;
    assign _978 = _897 == _945;
    assign _988 = _978 | _987;
    assign _991 = _896 ? _990 : _988;
    assign _977 = _849[104:103];
    always @* begin
        case (_977)
        0:
            _1012 <= vdd;
        1:
            _1012 <= _991;
        2:
            _1012 <= _999;
        default:
            _1012 <= _1011;
        endcase
    end
    assign _4212 = _1358[1:0];
    assign _4213 = _2526 ? _4212 : _790;
    assign _125 = _4213;
    always @(posedge _351) begin
        if (_349)
            _790 <= _2534;
        else
            _790 <= _125;
    end
    assign _792 = _790 == _1439;
    assign _976 = ~ _792;
    assign _1013 = _976 | _1012;
    assign _4217 = _3928 ? _3831 : _4215;
    assign _4215 = _3912 ? _3831 : _784;
    assign _4218 = _1754 ? _4217 : _4215;
    assign _4220 = _3898 ? _1226 : _4218;
    assign _4222 = _3650 ? _1226 : _4220;
    assign _126 = _4222;
    always @(posedge _351) begin
        if (_349)
            _784 <= _1226;
        else
            _784 <= _126;
    end
    assign _4237 = _4229 ^ _4236;
    assign _4245 = _4237 & _4244;
    assign _4247 = _4245 == _1338;
    assign _4224 = ~ _4223;
    assign _4248 = _4224 & _4247;
    assign _4250 = _4248 ? _3831 : _781;
    assign _4251 = _1768 ? _4250 : _781;
    assign _4252 = _3928 ? _781 : _4251;
    assign _4253 = _1754 ? _4252 : _781;
    assign _4255 = _3898 ? _1226 : _4253;
    assign _4257 = _3650 ? _1226 : _4255;
    assign _127 = _4257;
    always @(posedge _351) begin
        if (_349)
            _781 <= _1226;
        else
            _781 <= _127;
    end
    assign _4265 = _288[1:1];
    assign _4266 = ~ _4265;
    assign _4261 = _1495[4:0];
    assign _4263 = _4261 == _2964;
    assign _4258 = _1495[5:5];
    assign _4260 = _4258 == _3831;
    assign _4264 = _4260 & _4263;
    assign _4267 = _4264 & _4266;
    assign _4268 = _4267 ? _1425 : _4243;
    assign _4269 = _4038 ? _4268 : _4243;
    assign _128 = _4269;
    always @(posedge _351) begin
        if (_349)
            _4243 <= _1447;
        else
            _4243 <= _128;
    end
    assign _4277 = _288[1:1];
    assign _4278 = ~ _4277;
    assign _4273 = _1495[4:0];
    assign _4275 = _4273 == _2970;
    assign _4270 = _1495[5:5];
    assign _4272 = _4270 == _3831;
    assign _4276 = _4272 & _4275;
    assign _4279 = _4276 & _4278;
    assign _4280 = _4279 ? _1425 : _4240;
    assign _4281 = _4038 ? _4280 : _4240;
    assign _129 = _4281;
    always @(posedge _351) begin
        if (_349)
            _4240 <= _1447;
        else
            _4240 <= _129;
    end
    assign _4244 = { _4240,
                     _4243 };
    assign _4289 = _288[1:1];
    assign _4290 = ~ _4289;
    assign _4285 = _1495[4:0];
    assign _4287 = _4285 == _2952;
    assign _4282 = _1495[5:5];
    assign _4284 = _4282 == _3831;
    assign _4288 = _4284 & _4287;
    assign _4291 = _4288 & _4290;
    assign _4292 = _4291 ? _1425 : _4235;
    assign _4293 = _4038 ? _4292 : _4235;
    assign _130 = _4293;
    always @(posedge _351) begin
        if (_349)
            _4235 <= _1447;
        else
            _4235 <= _130;
    end
    assign _4301 = _288[1:1];
    assign _4302 = ~ _4301;
    assign _4297 = _1495[4:0];
    assign _4299 = _4297 == _2958;
    assign _4294 = _1495[5:5];
    assign _4296 = _4294 == _3831;
    assign _4300 = _4296 & _4299;
    assign _4303 = _4300 & _4302;
    assign _4304 = _4303 ? _1425 : _4232;
    assign _4305 = _4038 ? _4304 : _4232;
    assign _131 = _4305;
    always @(posedge _351) begin
        if (_349)
            _4232 <= _1447;
        else
            _4232 <= _131;
    end
    assign _4236 = { _4232,
                     _4235 };
    assign _4344 = g_crc_0[31:16];
    assign _4345 = _4344 ^ _4236;
    assign _4346 = _4345 & _4244;
    assign _4348 = _4346 == _1338;
    assign _4319 = _1941 == _4318;
    assign _4320 = ~ _4319;
    assign _4322 = _4312 ? _4321 : g_crc_bad;
    assign _4323 = _1768 ? _4322 : g_crc_bad;
    assign _4324 = _3928 ? g_crc_bad : _4323;
    assign _4325 = _1754 ? _4324 : g_crc_bad;
    assign _4327 = _3898 ? _1226 : _4325;
    assign _132 = _4327;
    always @(posedge _351) begin
        if (_349)
            g_crc_bad <= _1226;
        else
            g_crc_bad <= _132;
    end
    assign _4321 = g_crc_bad | _4320;
    assign _4338 = ~ _4321;
    assign _4336 = 6'b000001;
    assign _4337 = g_left_0 == _4336;
    assign _4339 = _4337 ? _4338 : _778;
    assign _4340 = _4312 ? _4339 : _778;
    assign _4341 = _1768 ? _4340 : _778;
    assign _4342 = _3928 ? _778 : _4341;
    assign _4343 = _1754 ? _4342 : _778;
    assign _4331 = ~ _3650;
    assign _4329 = ~ _3898;
    assign _4328 = _1809 & _4223;
    assign _4330 = _4328 & _4329;
    assign _4332 = _4330 & _4331;
    assign _133 = _4332;
    always @(posedge _351) begin
        if (_349)
            g_resid_chk <= _1226;
        else
            g_resid_chk <= _133;
    end
    assign _4349 = g_resid_chk ? _4348 : _4343;
    assign _4351 = _3898 ? _1226 : _4349;
    assign _4353 = _3650 ? _1226 : _4351;
    assign _134 = _4353;
    always @(posedge _351) begin
        if (_349)
            _778 <= _1226;
        else
            _778 <= _134;
    end
    assign _4357 = _3889 ? _3831 : _4355;
    assign _4355 = _3873 ? _3831 : _770;
    assign _4358 = _2147 ? _4357 : _4355;
    assign _4360 = _3859 ? _1226 : _4358;
    assign _4362 = _3608 ? _1226 : _4360;
    assign _135 = _4362;
    always @(posedge _351) begin
        if (_349)
            _770 <= _1226;
        else
            _770 <= _135;
    end
    assign _4377 = _4369 ^ _4376;
    assign _4385 = _4377 & _4384;
    assign _4387 = _4385 == _1338;
    assign _4364 = ~ _4363;
    assign _4388 = _4364 & _4387;
    assign _4390 = _4388 ? _3831 : _767;
    assign _4391 = _2161 ? _4390 : _767;
    assign _4392 = _3889 ? _767 : _4391;
    assign _4393 = _2147 ? _4392 : _767;
    assign _4395 = _3859 ? _1226 : _4393;
    assign _4397 = _3608 ? _1226 : _4395;
    assign _136 = _4397;
    always @(posedge _351) begin
        if (_349)
            _767 <= _1226;
        else
            _767 <= _136;
    end
    assign _4405 = _288[0:0];
    assign _4406 = ~ _4405;
    assign _4401 = _1495[4:0];
    assign _4403 = _4401 == _2964;
    assign _4398 = _1495[5:5];
    assign _4400 = _4398 == _1226;
    assign _4404 = _4400 & _4403;
    assign _4407 = _4404 & _4406;
    assign _4408 = _4407 ? _1425 : _4383;
    assign _4409 = _4038 ? _4408 : _4383;
    assign _137 = _4409;
    always @(posedge _351) begin
        if (_349)
            _4383 <= _1447;
        else
            _4383 <= _137;
    end
    assign _4417 = _288[0:0];
    assign _4418 = ~ _4417;
    assign _4413 = _1495[4:0];
    assign _4415 = _4413 == _2970;
    assign _4410 = _1495[5:5];
    assign _4412 = _4410 == _1226;
    assign _4416 = _4412 & _4415;
    assign _4419 = _4416 & _4418;
    assign _4420 = _4419 ? _1425 : _4380;
    assign _4421 = _4038 ? _4420 : _4380;
    assign _138 = _4421;
    always @(posedge _351) begin
        if (_349)
            _4380 <= _1447;
        else
            _4380 <= _138;
    end
    assign _4384 = { _4380,
                     _4383 };
    assign _4429 = _288[0:0];
    assign _4430 = ~ _4429;
    assign _4425 = _1495[4:0];
    assign _4427 = _4425 == _2952;
    assign _4422 = _1495[5:5];
    assign _4424 = _4422 == _1226;
    assign _4428 = _4424 & _4427;
    assign _4431 = _4428 & _4430;
    assign _4432 = _4431 ? _1425 : _4375;
    assign _4433 = _4038 ? _4432 : _4375;
    assign _139 = _4433;
    always @(posedge _351) begin
        if (_349)
            _4375 <= _1447;
        else
            _4375 <= _139;
    end
    assign _4441 = _288[0:0];
    assign _4442 = ~ _4441;
    assign _4437 = _1495[4:0];
    assign _4439 = _4437 == _2958;
    assign _4434 = _1495[5:5];
    assign _4436 = _4434 == _1226;
    assign _4440 = _4436 & _4439;
    assign _4443 = _4440 & _4442;
    assign _4444 = _4443 ? _1425 : _4372;
    assign _4445 = _4038 ? _4444 : _4372;
    assign _140 = _4445;
    always @(posedge _351) begin
        if (_349)
            _4372 <= _1447;
        else
            _4372 <= _140;
    end
    assign _4376 = { _4372,
                     _4375 };
    assign _4484 = g_crc[31:16];
    assign _4485 = _4484 ^ _4376;
    assign _4486 = _4485 & _4384;
    assign _4488 = _4486 == _1338;
    assign _4459 = _2315 == _4458;
    assign _4460 = ~ _4459;
    assign _4462 = _4452 ? _4461 : g_crc_bad_0;
    assign _4463 = _2161 ? _4462 : g_crc_bad_0;
    assign _4464 = _3889 ? g_crc_bad_0 : _4463;
    assign _4465 = _2147 ? _4464 : g_crc_bad_0;
    assign _4467 = _3859 ? _1226 : _4465;
    assign _141 = _4467;
    always @(posedge _351) begin
        if (_349)
            g_crc_bad_0 <= _1226;
        else
            g_crc_bad_0 <= _141;
    end
    assign _4461 = g_crc_bad_0 | _4460;
    assign _4478 = ~ _4461;
    assign _4477 = g_left == _4336;
    assign _4479 = _4477 ? _4478 : _764;
    assign _4480 = _4452 ? _4479 : _764;
    assign _4481 = _2161 ? _4480 : _764;
    assign _4482 = _3889 ? _764 : _4481;
    assign _4483 = _2147 ? _4482 : _764;
    assign _4471 = ~ _3608;
    assign _4469 = ~ _3859;
    assign _4468 = _2202 & _4363;
    assign _4470 = _4468 & _4469;
    assign _4472 = _4470 & _4471;
    assign _142 = _4472;
    always @(posedge _351) begin
        if (_349)
            g_resid_chk_0 <= _1226;
        else
            g_resid_chk_0 <= _142;
    end
    assign _4489 = g_resid_chk_0 ? _4488 : _4483;
    assign _4491 = _3859 ? _1226 : _4489;
    assign _4493 = _3608 ? _1226 : _4491;
    assign _143 = _4493;
    always @(posedge _351) begin
        if (_349)
            _764 <= _1226;
        else
            _764 <= _143;
    end
    assign _4495 = _3755 == _2384;
    assign _4496 = _4495 ? _1425 : _754;
    assign _4497 = _3753 ? _4496 : _754;
    assign _144 = _4497;
    always @(posedge _351) begin
        if (_349)
            _754 <= _1447;
        else
            _754 <= _144;
    end
    assign _755 = _754[6:0];
    assign _751 = f_rx_sr[7:1];
    assign _756 = _751 == _755;
    assign _749 = f_rx_sr[7:7];
    assign _747 = f_rx_sr[6:6];
    assign _745 = f_rx_sr[5:5];
    assign _743 = f_rx_sr[4:4];
    assign _741 = f_rx_sr[3:3];
    assign _739 = f_rx_sr[2:2];
    assign _737 = f_rx_sr[1:1];
    assign _736 = f_rx_sr[0:0];
    assign _738 = _736 ^ _737;
    assign _740 = _738 ^ _739;
    assign _742 = _740 ^ _741;
    assign _744 = _742 ^ _743;
    assign _746 = _744 ^ _745;
    assign _748 = _746 ^ _747;
    assign f_flag6 = _748 ^ _749;
    assign _734 = 6'b100000;
    assign _4516 = _147 + _4336;
    assign _4514 = _147 - _4336;
    assign _4517 = _2834 ? _4516 : _4514;
    assign _2845 = _147 == _2778;
    assign _2846 = ~ _2845;
    assign _4499 = _1409 == _3573;
    assign _4112 = _1396 & _1401;
    assign _4113 = _4112 & _1406;
    assign _4500 = _4113 & _4499;
    assign _4503 = _4500 ? _3831 : _1226;
    assign _145 = _4503;
    always @(posedge _351) begin
        if (_349)
            _2843 <= _1226;
        else
            _2843 <= _145;
    end
    assign _2847 = _2843 & _2846;
    assign _2833 = ~ _735;
    assign _4510 = ~ _4509;
    assign _4506 = _3678 | f_eng_push;
    assign _4504 = _3636 | _3639;
    assign _4505 = _3600 | _4504;
    assign _4507 = _4505 | _4506;
    assign _4511 = _4507 & _4510;
    assign f_rx_push = _4511;
    assign _2834 = f_rx_push & _2833;
    assign _4512 = _2834 ^ _2847;
    assign _4518 = _4512 ? _4517 : _147;
    always @(posedge _351) begin
        if (_349)
            _4521 <= _2778;
        else
            _4521 <= _4518;
    end
    assign _147 = _4521;
    assign _735 = _147 == _734;
    assign _731 = f_rx_sr[0:0];
    assign _4747 = _726[7:1];
    assign _4748 = { vdd,
                     _4747 };
    assign _4745 = _4737[7:7];
    assign _4744 = _4737[6:6];
    assign _4743 = _4737[5:5];
    assign _4742 = _4737[4:4];
    assign _4741 = _4737[3:3];
    assign _4740 = _4737[2:2];
    assign _4739 = _4737[1:1];
    assign _4738 = _4737[0:0];
    assign _4746 = { _4738,
                     _4739,
                     _4740,
                     _4741,
                     _4742,
                     _4743,
                     _4744,
                     _4745 };
    assign _4737 = f_tx_empty ? _1445 : _4735;
    always @* begin
        case (f_a_tx_op)
        0:
            _4749 <= _726;
        1:
            _4749 <= _4737;
        2:
            _4749 <= _4746;
        default:
            _4749 <= _4748;
        endcase
    end
    assign _4750 = f_act_en ? _4749 : _726;
    assign _148 = _4750;
    always @(posedge _351) begin
        if (_349)
            _726 <= _1447;
        else
            _726 <= _148;
    end
    assign _727 = _726[0:0];
    assign _4761 = 8'b00001000;
    assign _4760 = 8'b00000111;
    assign _4759 = _721 - _3629;
    assign _4756 = _465[30:29];
    assign _4754 = _861[99:98];
    assign _4753 = _855[99:98];
    assign _4752 = _849[99:98];
    assign _4751 = _374[99:98];
    always @* begin
        case (f_winner)
        0:
            _4755 <= _4751;
        1:
            _4755 <= _4752;
        2:
            _4755 <= _4753;
        default:
            _4755 <= _4754;
        endcase
    end
    assign _4757 = f_entry_now ? _4756 : _4755;
    always @* begin
        case (_4757)
        0:
            _4762 <= _721;
        1:
            _4762 <= _4759;
        2:
            _4762 <= _4760;
        default:
            _4762 <= _4761;
        endcase
    end
    assign _4763 = f_act_en ? _4762 : _721;
    assign _149 = _4763;
    always @(posedge _351) begin
        if (_349)
            _721 <= _1447;
        else
            _721 <= _149;
    end
    assign _723 = _721 == _1447;
    assign f_tx_head_mark = _4734[8:8];
    assign _6608 = _294 + _4336;
    assign _6606 = _294 - _4336;
    assign _6609 = _4540 ? _6608 : _6606;
    assign _3603 = _294 == _734;
    assign _4539 = ~ _3603;
    assign _4536 = ~ _3601;
    assign _4769 = _4766 ? _3831 : _1226;
    assign _150 = _4769;
    always @(posedge _351) begin
        if (_349)
            _4002 <= _1226;
        else
            _4002 <= _150;
    end
    assign _4537 = _4002 & _4536;
    assign _3598 = _2209 & _1953;
    assign _3599 = ~ _3598;
    assign _2246 = ~ _2202;
    assign _2240 = g_bitpos + _3549;
    assign _2235 = ~ _2160;
    assign g_tx_bit = _2225 & _2233;
    assign _2236 = g_tx_bit & _2235;
    assign _2237 = _2236 & g_data_left;
    assign _2238 = _2196 | _2237;
    assign _2241 = _2238 ? _2240 : g_bitpos;
    assign _2243 = _2241 == _1234;
    assign _2244 = ~ _2243;
    assign _2205 = _2204 & _1953;
    assign _2245 = _2205 & _2244;
    assign _2247 = _2245 & _2246;
    always @(posedge _351) begin
        if (_349)
            _2250 <= _1226;
        else
            _2250 <= _2247;
    end
    assign _2201 = g_bitpos == _3585;
    assign _2188 = g_cnt[5:0];
    assign _2193 = _2188 < _2192;
    assign _2194 = ~ _2193;
    assign _2184 = g_cnt[15:6];
    assign _2186 = _2184 == _1238;
    assign _2187 = ~ _2186;
    assign _2195 = _2187 | _2194;
    assign _6590 = ~ _1955;
    assign _6591 = _1953 & _6590;
    assign _6592 = _6591 | _2211;
    assign _6595 = _6592 ? _1438 : _1439;
    assign _6583 = ~ _2233;
    assign _6584 = _2225 & _6583;
    assign _6585 = _761 | _6584;
    assign _6586 = _6585 | _6575;
    assign _6588 = _6586 ? _1439 : _6582;
    assign _6569 = g_run + _3549;
    assign _6566 = g_run + _3549;
    assign _6562 = vdd == g_last;
    assign _6560 = g_run == _1234;
    assign _6561 = ~ _6560;
    assign _6563 = _6561 & _6562;
    assign _6567 = _6563 ? _6566 : _3549;
    assign _6558 = _2151 == _1439;
    assign _6570 = _6558 ? _6569 : _6567;
    assign _6571 = _6570 == _2158;
    assign _6552 = g_run + _3549;
    assign _6548 = gnd == g_last;
    assign _6546 = g_run == _1234;
    assign _6547 = ~ _6546;
    assign _6549 = _6547 & _6548;
    assign _6553 = _6549 ? _6552 : _3549;
    assign _6544 = _2151 == _1439;
    assign _6555 = _6544 ? _1234 : _6553;
    assign _6556 = _6555 == _2158;
    assign _6572 = _2315 ? _6571 : _6556;
    assign _6573 = _2154 & _6572;
    assign _6574 = ~ _6573;
    assign _6540 = g_left == _4336;
    assign _6538 = g_left == _2778;
    assign _6541 = _4452 ? _6540 : _6538;
    assign _6533 = g_cnt + _6734;
    assign _6534 = _6533 == _2181;
    assign _6531 = g_cnt == _2181;
    assign _6535 = _2183 ? _6534 : _6531;
    assign _6529 = ~ _3889;
    assign _6530 = _2147 & _6529;
    assign _6536 = _6530 & _6535;
    assign _6542 = _6536 & _6541;
    assign _6575 = _6542 & _6574;
    assign _6577 = _6575 ? _1497 : _6528;
    assign _6579 = _3889 ? _2534 : _6577;
    assign _6525 = _2233 ? _6523 : _1497;
    assign _6519 = _1980 & _1978;
    assign _6521 = _6519 ? _1439 : g_mode_0;
    assign _6523 = _2213 ? _1439 : _6521;
    assign _6526 = _2225 ? _6525 : _6523;
    assign _4800 = _2233 ? _4799 : _4772;
    assign _4801 = _2225 ? _4800 : _4772;
    assign _151 = _4801;
    always @(posedge _351) begin
        if (_349)
            _4772 <= _1226;
        else
            _4772 <= _151;
    end
    assign _4813 = ~ _4799;
    assign _4811 = ~ f_lane0_out;
    assign _4812 = _4799 ? f_lane0_out : _4811;
    always @* begin
        case (_1981)
        0:
            _4814 <= _4799;
        1:
            _4814 <= _4812;
        2:
            _4814 <= _4813;
        default:
            _4814 <= _4799;
        endcase
    end
    assign _4815 = _2233 ? _4814 : _3831;
    assign _4816 = _2225 ? _4815 : f_lane0_out;
    assign _4808 = ~ _2224;
    assign _4805 = _1981 == _1439;
    assign _4802 = ~ _1953;
    assign _4803 = _1949 & _4802;
    assign _4806 = _4803 & _4805;
    assign _4807 = _4806 & _2146;
    assign _4809 = _4807 & _4808;
    assign _4817 = _4809 ? _4772 : _4816;
    assign _4819 = _3873 ? _3831 : _4817;
    assign _4821 = _2204 ? _3831 : _4819;
    assign _4823 = _3859 ? _3831 : _4821;
    assign _4825 = _3608 ? _3831 : _4823;
    assign _152 = _4825;
    always @(posedge _351) begin
        if (_349)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _152;
    end
    assign _3871 = _1971 == f_lane0_out;
    assign _3872 = ~ _3871;
    assign _2122 = _2116 == _1338;
    assign _2119 = _2037 == _2116;
    assign _2110 = _1998[15:2];
    assign _2111 = { _2534,
                     _2110 };
    assign _2107 = _1998[15:1];
    assign _2108 = { _1226,
                     _2107 };
    assign _2112 = _2108 + _2111;
    assign _2104 = _1998[15:1];
    assign _2105 = { _1226,
                     _2104 };
    assign _2102 = _1953 & _1983;
    assign _2113 = _2102 ? _2112 : _2105;
    always @(posedge _351) begin
        if (_349)
            _2116 <= _1338;
        else
            _2116 <= _2113;
    end
    assign _2117 = g_ph == _2116;
    assign _2101 = ~ _2100;
    assign _2118 = _2101 & _2117;
    assign _2120 = _2094 ? _2119 : _2118;
    assign _2123 = _1986 ? _2122 : _2120;
    assign _2146 = _1955 ? _2145 : _2123;
    assign _3867 = _1981 == _1439;
    assign _3868 = ~ _3867;
    assign _3864 = ~ _1955;
    assign _3862 = _1952[6:6];
    assign _6493 = ~ _1559;
    assign _6494 = _1557 & _6493;
    assign _6495 = _6494 | _1818;
    assign _6498 = _6495 ? _1438 : _1439;
    assign _6486 = ~ _1840;
    assign _6487 = _1832 & _6486;
    assign _6488 = _775 | _6487;
    assign _6489 = _6488 | _6478;
    assign _6491 = _6489 ? _1439 : _6485;
    assign _6472 = g_run_0 + _3549;
    assign _6469 = g_run_0 + _3549;
    assign _6465 = vdd == g_last_0;
    assign _6463 = g_run_0 == _1234;
    assign _6464 = ~ _6463;
    assign _6466 = _6464 & _6465;
    assign _6470 = _6466 ? _6469 : _3549;
    assign _6461 = _1758 == _1439;
    assign _6473 = _6461 ? _6472 : _6470;
    assign _6474 = _6473 == _1765;
    assign _6455 = g_run_0 + _3549;
    assign _6451 = gnd == g_last_0;
    assign _6449 = g_run_0 == _1234;
    assign _6450 = ~ _6449;
    assign _6452 = _6450 & _6451;
    assign _6456 = _6452 ? _6455 : _3549;
    assign _6447 = _1758 == _1439;
    assign _6458 = _6447 ? _1234 : _6456;
    assign _6459 = _6458 == _1765;
    assign _6475 = _1941 ? _6474 : _6459;
    assign _6476 = _1761 & _6475;
    assign _6477 = ~ _6476;
    assign _6443 = g_left_0 == _4336;
    assign _6441 = g_left_0 == _2778;
    assign _6444 = _4312 ? _6443 : _6441;
    assign _6436 = g_cnt_0 + _6734;
    assign _6437 = _6436 == _1788;
    assign _6434 = g_cnt_0 == _1788;
    assign _6438 = _1790 ? _6437 : _6434;
    assign _6432 = ~ _3928;
    assign _6433 = _1754 & _6432;
    assign _6439 = _6433 & _6438;
    assign _6445 = _6439 & _6444;
    assign _6478 = _6445 & _6477;
    assign _6480 = _6478 ? _1497 : _6431;
    assign _6482 = _3928 ? _2534 : _6480;
    assign _6428 = _1840 ? _6426 : _1497;
    assign _6422 = _1584 & _1582;
    assign _6424 = _6422 ? _1439 : g_mode;
    assign _6426 = _1820 ? _1439 : _6424;
    assign _6429 = _1832 ? _6428 : _6426;
    assign _4856 = _1840 ? _4855 : _4828;
    assign _4857 = _1832 ? _4856 : _4828;
    assign _153 = _4857;
    always @(posedge _351) begin
        if (_349)
            _4828 <= _1226;
        else
            _4828 <= _153;
    end
    assign _4869 = ~ _4855;
    assign _4867 = ~ f_lane1_out;
    assign _4868 = _4855 ? f_lane1_out : _4867;
    always @* begin
        case (_1585)
        0:
            _4870 <= _4855;
        1:
            _4870 <= _4868;
        2:
            _4870 <= _4869;
        default:
            _4870 <= _4855;
        endcase
    end
    assign _4871 = _1840 ? _4870 : _3831;
    assign _4872 = _1832 ? _4871 : f_lane1_out;
    assign _4864 = ~ _1831;
    assign _4861 = _1585 == _1439;
    assign _4858 = ~ _1557;
    assign _4859 = _1553 & _4858;
    assign _4862 = _4859 & _4861;
    assign _4863 = _4862 & _1753;
    assign _4865 = _4863 & _4864;
    assign _4873 = _4865 ? _4828 : _4872;
    assign _4875 = _3912 ? _3831 : _4873;
    assign _4877 = _1811 ? _3831 : _4875;
    assign _4879 = _3898 ? _3831 : _4877;
    assign _4881 = _3650 ? _3831 : _4879;
    assign _154 = _4881;
    always @(posedge _351) begin
        if (_349)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _154;
    end
    assign _3910 = _1575 == f_lane1_out;
    assign _3911 = ~ _3910;
    assign _3906 = _1585 == _1439;
    assign _3907 = ~ _3906;
    assign _3903 = ~ _1559;
    assign _3901 = _1556[6:6];
    assign _3899 = ~ _1557;
    assign _3900 = _1553 & _3899;
    assign _3902 = _3900 & _3901;
    assign _3904 = _3902 & _3903;
    assign _3908 = _3904 & _3907;
    assign _3909 = _3908 & _1753;
    assign _3912 = _3909 & _3911;
    assign _6431 = _3912 ? _2534 : _6429;
    assign _1729 = _1723 == _1338;
    assign _1726 = _1644 == _1723;
    assign _1717 = _1602[15:2];
    assign _1718 = { _2534,
                     _1717 };
    assign _1714 = _1602[15:1];
    assign _1715 = { _1226,
                     _1714 };
    assign _1719 = _1715 + _1718;
    assign _1711 = _1602[15:1];
    assign _1712 = { _1226,
                     _1711 };
    assign _1709 = _1557 & _1587;
    assign _1720 = _1709 ? _1719 : _1712;
    always @(posedge _351) begin
        if (_349)
            _1723 <= _1338;
        else
            _1723 <= _1720;
    end
    assign _1724 = g_ph_0 == _1723;
    assign _1708 = ~ _1707;
    assign _1725 = _1708 & _1724;
    assign _1700 = ~ g_hoff_0;
    assign _1677 = _1674[17:0];
    assign _1673 = 19'b0000000000000000000;
    assign _1671 = _1608 + _1610;
    always @(posedge _351) begin
        if (_349)
            _1674 <= _1673;
        else
            _1674 <= _1671;
    end
    assign _1675 = _1674[18:18];
    assign _1676 = ~ _1675;
    assign _1678 = { _1676,
                     _1677 };
    assign _1669 = _1661[17:0];
    assign _1667 = _1661[18:18];
    assign _1668 = ~ _1667;
    assign _1670 = { _1668,
                     _1669 };
    assign _1679 = _1670 < _1678;
    assign _1664 = _1661[17:0];
    assign _1659 = ~ _1639;
    assign _1658 = ~ _1657;
    assign _1660 = _1658 & _1659;
    assign _1654 = { gnd,
                     g_ph_0 };
    assign _1647 = g_ph_0 == _1338;
    assign _1648 = { _1647,
                     _1647 };
    assign _1649 = { _1648,
                     _1648 };
    assign _1650 = { _1649,
                     _1649 };
    assign _1651 = { _1650,
                     _1650 };
    assign _1652 = { _1651,
                     _1647 };
    assign _1645 = { gnd,
                     _1644 };
    assign _1653 = _1645 | _1652;
    assign _1638 = ~ _1637;
    assign _6370 = ~ g_hoff_0;
    assign _6367 = _1584 & _1582;
    assign _6368 = _6367 & _1587;
    assign _6369 = _6368 ? _1637 : g_hoff_0;
    assign _1703 = _1687 < g_ph_0;
    assign _1704 = ~ _1703;
    assign _1644 = g_ph_0 - _6734;
    assign _6353 = g_ph_0 + _6734;
    assign _6354 = _1707 ? _6353 : g_ph_0;
    assign _6355 = _1701 ? _1644 : _6354;
    assign _6357 = _1590 ? _1338 : _6355;
    assign _6359 = _6357 + _6734;
    assign _4928 = _4924 == _1293;
    assign _4920 = { gnd,
                     _1602 };
    always @(posedge _351) begin
        if (_349)
            _4923 <= _1293;
        else
            _4923 <= _4920;
    end
    assign _4915 = 17'b00000000000000001;
    assign _4914 = { gnd,
                     _1602 };
    assign _4916 = _4914 - _4915;
    always @(posedge _351) begin
        if (_349)
            _4919 <= _1293;
        else
            _4919 <= _4916;
    end
    assign _4892 = _288[1:1];
    assign _4893 = ~ _4892;
    assign _4888 = _1495[4:0];
    assign _4890 = _4888 == _2868;
    assign _4885 = _1495[5:5];
    assign _4887 = _4885 == _3831;
    assign _4891 = _4887 & _4890;
    assign _4894 = _4891 & _4893;
    assign _4895 = _4894 ? _1425 : _4884;
    assign _4896 = _4038 ? _4895 : _4884;
    assign _155 = _4896;
    always @(posedge _351) begin
        if (_349)
            _4884 <= _1447;
        else
            _4884 <= _155;
    end
    assign _4932 = { gnd,
                     _4884 };
    assign _4934 = _4933[7:0];
    assign _4935 = _4930 ? _4934 : _4905;
    assign _4936 = _4902 ? _4935 : _4905;
    assign _4938 = _3898 ? _1447 : _4936;
    assign _156 = _4938;
    always @(posedge _351) begin
        if (_349)
            _4905 <= _1447;
        else
            _4905 <= _156;
    end
    assign _4931 = { gnd,
                     _4905 };
    assign _4933 = _4931 + _4932;
    assign _4939 = _4933[8:8];
    assign _4940 = _4930 ? _4939 : g_extra;
    assign _4941 = _4902 ? _4940 : g_extra;
    assign _4943 = _3898 ? _1226 : _4941;
    assign _157 = _4943;
    always @(posedge _351) begin
        if (_349)
            g_extra <= _1226;
        else
            g_extra <= _157;
    end
    assign _4924 = g_extra ? _4923 : _4919;
    assign _4910 = { gnd,
                     g_ph_0 };
    assign _4925 = _4910 == _4924;
    assign _4908 = ~ _1707;
    assign _4907 = ~ _1701;
    assign _4909 = _4907 & _4908;
    assign _4926 = _4909 & _4925;
    assign _4929 = _1590 ? _4928 : _4926;
    assign _4906 = ~ _1559;
    assign _4930 = _4906 & _4929;
    assign _6361 = _4930 ? _1338 : _6359;
    assign _4901 = ~ _1559;
    assign _6338 = ~ _1914;
    assign _6331 = _2461 ? _3831 : _2456;
    assign _3820 = ~ _3819;
    assign _3813 = g_bitpos_0 == _1234;
    assign _1765 = _1757[4:2];
    assign _6308 = g_run_0 + _3549;
    assign _6309 = _1941 ? _6308 : _1234;
    assign _6304 = g_run_0 + _3549;
    assign _6300 = _1941 == g_last_0;
    assign _6298 = g_run_0 == _1234;
    assign _6299 = ~ _6298;
    assign _6301 = _6299 & _6300;
    assign _6305 = _6301 ? _6304 : _3549;
    assign _6296 = _1758 == _1439;
    assign _6310 = _6296 ? _6309 : _6305;
    assign _6311 = _3928 ? _6294 : _6310;
    assign _6290 = g_run_0 + _3549;
    assign _6291 = _4855 ? _6290 : _1234;
    assign _6286 = g_run_0 + _3549;
    assign _6282 = _4855 == g_last_0;
    assign _6280 = g_run_0 == _1234;
    assign _6281 = ~ _6280;
    assign _6283 = _6281 & _6282;
    assign _6287 = _6283 ? _6286 : _3549;
    assign _6278 = _1758 == _1439;
    assign _6292 = _6278 ? _6291 : _6287;
    assign _4963 = _4962 ? _4960 : g_lim;
    assign _4964 = g_len_cap ? _4963 : g_lim;
    assign _158 = _4964;
    always @(posedge _351) begin
        if (_349)
            g_lim <= _1447;
        else
            g_lim <= _158;
    end
    assign _1787 = { _1447,
                     g_lim };
    assign _4972 = _288[1:1];
    assign _4973 = ~ _4972;
    assign _4968 = _1495[4:0];
    assign _4970 = _4968 == _2976;
    assign _4965 = _1495[5:5];
    assign _4967 = _4965 == _3831;
    assign _4971 = _4967 & _4970;
    assign _4974 = _4971 & _4973;
    assign _4975 = _4974 ? _1425 : _1781;
    assign _4976 = _4038 ? _4975 : _1781;
    assign _159 = _4976;
    always @(posedge _351) begin
        if (_349)
            _1781 <= _1447;
        else
            _1781 <= _159;
    end
    assign _4984 = _288[1:1];
    assign _4985 = ~ _4984;
    assign _4980 = _1495[4:0];
    assign _4982 = _4980 == _2982;
    assign _4977 = _1495[5:5];
    assign _4979 = _4977 == _3831;
    assign _4983 = _4979 & _4982;
    assign _4986 = _4983 & _4985;
    assign _4987 = _4986 ? _1425 : _1778;
    assign _4988 = _4038 ? _4987 : _1778;
    assign _160 = _4988;
    always @(posedge _351) begin
        if (_349)
            _1778 <= _1447;
        else
            _1778 <= _160;
    end
    assign _1782 = { _1778,
                     _1781 };
    assign _4228 = g_sr[14:0];
    assign _4229 = { _4228,
                     _1941 };
    assign _4989 = _1768 ? _4229 : g_sr;
    assign _4990 = _3928 ? g_sr : _4989;
    assign _4991 = _1754 ? _4990 : g_sr;
    assign _4993 = _3898 ? _1338 : _4991;
    assign _161 = _4993;
    always @(posedge _351) begin
        if (_349)
            g_sr <= _1338;
        else
            g_sr <= _161;
    end
    assign _4955 = g_sr[3:0];
    assign _5001 = _288[1:1];
    assign _5002 = ~ _5001;
    assign _4997 = _1495[4:0];
    assign _4999 = _4997 == _2994;
    assign _4994 = _1495[5:5];
    assign _4996 = _4994 == _3831;
    assign _5000 = _4996 & _4999;
    assign _5003 = _5000 & _5002;
    assign _5004 = _5003 ? _1425 : _4953;
    assign _5005 = _4038 ? _5004 : _4953;
    assign _162 = _5005;
    always @(posedge _351) begin
        if (_349)
            _4953 <= _1447;
        else
            _4953 <= _162;
    end
    assign _4954 = _4953[3:0];
    assign _4956 = _4954 < _4955;
    assign _4957 = _4956 ? _4954 : _4955;
    assign _4959 = { _1226,
                     _4957,
                     _1234 };
    assign _4949 = { _2534,
                     _1799 };
    assign _4960 = _4949 + _4959;
    assign _4961 = { _1447,
                     _4960 };
    assign _4962 = _4961 < _1782;
    assign _5031 = _4962 ? _3831 : g_len_known;
    assign _5013 = g_cnt_0[5:0];
    assign _5018 = _5013 == _5017;
    assign _5009 = g_cnt_0[15:6];
    assign _5011 = _5009 == _1238;
    assign _5007 = ~ _4223;
    assign _5006 = _1798[7:7];
    assign _5008 = _5006 & _5007;
    assign _5012 = _5008 & _5011;
    assign _5019 = _5012 & _5018;
    assign _5021 = _5019 ? _3831 : g_len_cap;
    assign _5022 = _1790 ? _5021 : g_len_cap;
    assign _5023 = _1768 ? _5022 : g_len_cap;
    assign _5024 = _3928 ? g_len_cap : _5023;
    assign _5025 = _1754 ? _5024 : g_len_cap;
    assign _5027 = g_len_cap ? _1226 : _5025;
    assign _5029 = _3898 ? _1226 : _5027;
    assign _163 = _5029;
    always @(posedge _351) begin
        if (_349)
            g_len_cap <= _1226;
        else
            g_len_cap <= _163;
    end
    assign _5032 = g_len_cap ? _5031 : g_len_known;
    assign _5034 = _3898 ? _1226 : _5032;
    assign _164 = _5034;
    always @(posedge _351) begin
        if (_349)
            g_len_known <= _1226;
        else
            g_len_known <= _164;
    end
    assign _1788 = g_len_known ? _1787 : _1782;
    assign _6270 = g_cnt_0 + _6734;
    assign _6271 = _1790 ? _6270 : _6268;
    assign _6272 = _1768 ? _6271 : _6268;
    assign _6245 = _3928 ? _6244 : _1941;
    assign _4852 = _4844[7:7];
    assign _4851 = _4844[6:6];
    assign _4850 = _4844[5:5];
    assign _4849 = _4844[4:4];
    assign _4848 = _4844[3:3];
    assign _4847 = _4844[2:2];
    assign _4846 = _4844[1:1];
    assign _4842 = _4834[7:7];
    assign _4841 = _4834[6:6];
    assign _4840 = _4834[5:5];
    assign _4839 = _4834[4:4];
    assign _4838 = _4834[3:3];
    assign _4837 = _4834[2:2];
    assign _4836 = _4834[1:1];
    assign _5038 = _2461 ? _2831 : _5037;
    assign _165 = _5038;
    always @(posedge _351) begin
        if (_349)
            _5037 <= _1447;
        else
            _5037 <= _165;
    end
    assign _166 = _5037;
    assign _4731 = _4543 == _3042;
    assign _4732 = _4540 & _4731;
    assign _4729 = 9'b000000000;
    always @(posedge _351) begin
        if (_349)
            _4733 <= _4729;
        else
            if (_4732)
                _4733 <= _4533;
    end
    assign _4725 = _4543 == _3036;
    assign _4726 = _4540 & _4725;
    always @(posedge _351) begin
        if (_349)
            _4727 <= _4729;
        else
            if (_4726)
                _4727 <= _4533;
    end
    assign _4719 = _4543 == _3030;
    assign _4720 = _4540 & _4719;
    always @(posedge _351) begin
        if (_349)
            _4721 <= _4729;
        else
            if (_4720)
                _4721 <= _4533;
    end
    assign _4713 = _4543 == _3024;
    assign _4714 = _4540 & _4713;
    always @(posedge _351) begin
        if (_349)
            _4715 <= _4729;
        else
            if (_4714)
                _4715 <= _4533;
    end
    assign _4707 = _4543 == _3018;
    assign _4708 = _4540 & _4707;
    always @(posedge _351) begin
        if (_349)
            _4709 <= _4729;
        else
            if (_4708)
                _4709 <= _4533;
    end
    assign _4701 = _4543 == _3012;
    assign _4702 = _4540 & _4701;
    always @(posedge _351) begin
        if (_349)
            _4703 <= _4729;
        else
            if (_4702)
                _4703 <= _4533;
    end
    assign _4695 = _4543 == _3006;
    assign _4696 = _4540 & _4695;
    always @(posedge _351) begin
        if (_349)
            _4697 <= _4729;
        else
            if (_4696)
                _4697 <= _4533;
    end
    assign _4689 = _4543 == _3000;
    assign _4690 = _4540 & _4689;
    always @(posedge _351) begin
        if (_349)
            _4691 <= _4729;
        else
            if (_4690)
                _4691 <= _4533;
    end
    assign _4683 = _4543 == _2994;
    assign _4684 = _4540 & _4683;
    always @(posedge _351) begin
        if (_349)
            _4685 <= _4729;
        else
            if (_4684)
                _4685 <= _4533;
    end
    assign _4677 = _4543 == _2988;
    assign _4678 = _4540 & _4677;
    always @(posedge _351) begin
        if (_349)
            _4679 <= _4729;
        else
            if (_4678)
                _4679 <= _4533;
    end
    assign _4671 = _4543 == _2982;
    assign _4672 = _4540 & _4671;
    always @(posedge _351) begin
        if (_349)
            _4673 <= _4729;
        else
            if (_4672)
                _4673 <= _4533;
    end
    assign _4665 = _4543 == _2976;
    assign _4666 = _4540 & _4665;
    always @(posedge _351) begin
        if (_349)
            _4667 <= _4729;
        else
            if (_4666)
                _4667 <= _4533;
    end
    assign _4659 = _4543 == _2970;
    assign _4660 = _4540 & _4659;
    always @(posedge _351) begin
        if (_349)
            _4661 <= _4729;
        else
            if (_4660)
                _4661 <= _4533;
    end
    assign _4653 = _4543 == _2964;
    assign _4654 = _4540 & _4653;
    always @(posedge _351) begin
        if (_349)
            _4655 <= _4729;
        else
            if (_4654)
                _4655 <= _4533;
    end
    assign _4647 = _4543 == _2958;
    assign _4648 = _4540 & _4647;
    always @(posedge _351) begin
        if (_349)
            _4649 <= _4729;
        else
            if (_4648)
                _4649 <= _4533;
    end
    assign _4641 = _4543 == _2952;
    assign _4642 = _4540 & _4641;
    always @(posedge _351) begin
        if (_349)
            _4643 <= _4729;
        else
            if (_4642)
                _4643 <= _4533;
    end
    assign _4635 = _4543 == _2946;
    assign _4636 = _4540 & _4635;
    always @(posedge _351) begin
        if (_349)
            _4637 <= _4729;
        else
            if (_4636)
                _4637 <= _4533;
    end
    assign _4629 = _4543 == _2940;
    assign _4630 = _4540 & _4629;
    always @(posedge _351) begin
        if (_349)
            _4631 <= _4729;
        else
            if (_4630)
                _4631 <= _4533;
    end
    assign _4623 = _4543 == _2934;
    assign _4624 = _4540 & _4623;
    always @(posedge _351) begin
        if (_349)
            _4625 <= _4729;
        else
            if (_4624)
                _4625 <= _4533;
    end
    assign _4617 = _4543 == _2928;
    assign _4618 = _4540 & _4617;
    always @(posedge _351) begin
        if (_349)
            _4619 <= _4729;
        else
            if (_4618)
                _4619 <= _4533;
    end
    assign _4611 = _4543 == _2922;
    assign _4612 = _4540 & _4611;
    always @(posedge _351) begin
        if (_349)
            _4613 <= _4729;
        else
            if (_4612)
                _4613 <= _4533;
    end
    assign _4605 = _4543 == _2916;
    assign _4606 = _4540 & _4605;
    always @(posedge _351) begin
        if (_349)
            _4607 <= _4729;
        else
            if (_4606)
                _4607 <= _4533;
    end
    assign _4599 = _4543 == _2910;
    assign _4600 = _4540 & _4599;
    always @(posedge _351) begin
        if (_349)
            _4601 <= _4729;
        else
            if (_4600)
                _4601 <= _4533;
    end
    assign _4593 = _4543 == _2904;
    assign _4594 = _4540 & _4593;
    always @(posedge _351) begin
        if (_349)
            _4595 <= _4729;
        else
            if (_4594)
                _4595 <= _4533;
    end
    assign _4587 = _4543 == _2898;
    assign _4588 = _4540 & _4587;
    always @(posedge _351) begin
        if (_349)
            _4589 <= _4729;
        else
            if (_4588)
                _4589 <= _4533;
    end
    assign _4581 = _4543 == _2892;
    assign _4582 = _4540 & _4581;
    always @(posedge _351) begin
        if (_349)
            _4583 <= _4729;
        else
            if (_4582)
                _4583 <= _4533;
    end
    assign _4575 = _4543 == _2886;
    assign _4576 = _4540 & _4575;
    always @(posedge _351) begin
        if (_349)
            _4577 <= _4729;
        else
            if (_4576)
                _4577 <= _4533;
    end
    assign _4569 = _4543 == _2880;
    assign _4570 = _4540 & _4569;
    always @(posedge _351) begin
        if (_349)
            _4571 <= _4729;
        else
            if (_4570)
                _4571 <= _4533;
    end
    assign _4563 = _4543 == _2874;
    assign _4564 = _4540 & _4563;
    always @(posedge _351) begin
        if (_349)
            _4565 <= _4729;
        else
            if (_4564)
                _4565 <= _4533;
    end
    assign _4557 = _4543 == _2868;
    assign _4558 = _4540 & _4557;
    always @(posedge _351) begin
        if (_349)
            _4559 <= _4729;
        else
            if (_4558)
                _4559 <= _4533;
    end
    assign _4551 = _4543 == _2862;
    assign _4552 = _4540 & _4551;
    always @(posedge _351) begin
        if (_349)
            _4553 <= _4729;
        else
            if (_4552)
                _4553 <= _4533;
    end
    assign _5040 = _4543 + _2862;
    assign _5041 = _4540 ? _5040 : _4543;
    assign _167 = _5041;
    always @(posedge _351) begin
        if (_349)
            _4543 <= _2856;
        else
            _4543 <= _167;
    end
    assign _4545 = _4543 == _2856;
    assign _4546 = _4540 & _4545;
    assign f_pkt_pd0 = _2202 ? _2319 : g_byte;
    assign _5049 = _5048 ? f_pkt_pd1 : _5046;
    assign _5047 = _5043 ? f_pkt_pd1 : _5046;
    assign _5050 = _3643 ? _5049 : _5047;
    assign _168 = _5050;
    always @(posedge _351) begin
        if (_349)
            _5046 <= _1447;
        else
            _5046 <= _168;
    end
    assign f_pkt_pd1 = _1809 ? _1945 : g_byte_0;
    assign _5177 = _3636 ? _5046 : f_pkt_pd1;
    assign _5119 = _5118 ? f_eng_d : _5055;
    assign _5117 = _5052 ? f_eng_d : _5055;
    assign _5120 = _3715 ? _5119 : _5117;
    assign _169 = _5120;
    always @(posedge _351) begin
        if (_349)
            _5055 <= _1447;
        else
            _5055 <= _169;
    end
    assign _5108 = f_rx_sr[0:0];
    assign _5110 = { _5108,
                     _1434 };
    assign _5106 = f_rx_sr[7:7];
    assign _5107 = { _1434,
                     _5106 };
    assign _5111 = f_rx_msb ? _5110 : _5107;
    assign _5101 = f_rx_sr[1:0];
    assign _5103 = { _5101,
                     _2778 };
    assign _5099 = f_rx_sr[7:6];
    assign _5100 = { _2778,
                     _5099 };
    assign _5104 = f_rx_msb ? _5103 : _5100;
    assign _5094 = f_rx_sr[2:0];
    assign _5096 = { _5094,
                     _2856 };
    assign _5092 = f_rx_sr[7:5];
    assign _5093 = { _2856,
                     _5092 };
    assign _5097 = f_rx_msb ? _5096 : _5093;
    assign _5087 = f_rx_sr[3:0];
    assign _5089 = { _5087,
                     _2409 };
    assign _5085 = f_rx_sr[7:4];
    assign _5086 = { _2409,
                     _5085 };
    assign _5090 = f_rx_msb ? _5089 : _5086;
    assign _5080 = f_rx_sr[4:0];
    assign _5082 = { _5080,
                     _1234 };
    assign _5078 = f_rx_sr[7:3];
    assign _5079 = { _1234,
                     _5078 };
    assign _5083 = f_rx_msb ? _5082 : _5079;
    assign _5073 = f_rx_sr[5:0];
    assign _5075 = { _5073,
                     _2534 };
    assign _5071 = f_rx_sr[7:2];
    assign _5072 = { _2534,
                     _5071 };
    assign _5076 = f_rx_msb ? _5075 : _5072;
    assign _5066 = f_rx_sr[6:0];
    assign _5068 = { _5066,
                     _1226 };
    assign _5064 = f_rx_sr[7:1];
    assign _5065 = { _1226,
                     _5064 };
    assign _5069 = f_rx_msb ? _5068 : _5065;
    assign _5124 = f_a_rx_op == _1439;
    assign _5126 = _5124 ? _3831 : f_rx_msb;
    assign _5122 = f_a_rx_op == _1438;
    assign _5128 = _5122 ? _1226 : _5126;
    assign _5129 = f_act_en ? _5128 : f_rx_msb;
    assign _170 = _5129;
    always @(posedge _351) begin
        if (_349)
            f_rx_msb <= _1226;
        else
            f_rx_msb <= _170;
    end
    assign _5062 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5057 = _2369 - f_rx_n;
    assign _5058 = _5057[2:0];
    always @* begin
        case (_5058)
        0:
            _5112 <= _5062;
        1:
            _5112 <= _5069;
        2:
            _5112 <= _5076;
        3:
            _5112 <= _5083;
        4:
            _5112 <= _5090;
        5:
            _5112 <= _5097;
        6:
            _5112 <= _5104;
        default:
            _5112 <= _5111;
        endcase
    end
    assign _5141 = f_rx_sr[6:0];
    assign _5142 = { _5141,
                     _5138 };
    assign _5139 = f_rx_sr[7:1];
    assign _5137 = _381[7:7];
    assign _5136 = _381[6:6];
    assign _5135 = _381[5:5];
    assign _5134 = _381[4:4];
    assign _5133 = _381[3:3];
    assign _5132 = _381[2:2];
    assign _5131 = _381[1:1];
    assign _5130 = _381[0:0];
    always @* begin
        case (_3694)
        0:
            _5138 <= _5130;
        1:
            _5138 <= _5131;
        2:
            _5138 <= _5132;
        3:
            _5138 <= _5133;
        4:
            _5138 <= _5134;
        5:
            _5138 <= _5135;
        6:
            _5138 <= _5136;
        default:
            _5138 <= _5137;
        endcase
    end
    assign _5140 = { _5138,
                     _5139 };
    always @* begin
        case (f_a_rx_op)
        0:
            _5143 <= f_rx_sr;
        1:
            _5143 <= _5140;
        2:
            _5143 <= _5142;
        default:
            _5143 <= f_rx_sr;
        endcase
    end
    assign _5144 = f_act_en ? _5143 : f_rx_sr;
    assign _171 = _5144;
    always @(posedge _351) begin
        if (_349)
            f_rx_sr <= _1447;
        else
            f_rx_sr <= _171;
    end
    assign _5113 = f_partial ? _5112 : f_rx_sr;
    always @(posedge _351) begin
        if (_349)
            f_eng_d <= _1447;
        else
            f_eng_d <= _5113;
    end
    assign _5118 = _3678 & f_eng_push;
    assign _5169 = _5118 ? _3678 : _1226;
    assign _5051 = ~ _3678;
    assign _5052 = _5051 & f_eng_push;
    assign _5167 = _5052 ? _3831 : _3678;
    assign _5162 = f_rx_n + _2404;
    assign _5159 = f_rx_n == _2369;
    assign _5160 = ~ _5159;
    assign _5163 = _5160 ? _5162 : f_rx_n;
    assign _5155 = f_rx_n + _2404;
    assign _5152 = f_rx_n == _2369;
    assign _5153 = ~ _5152;
    assign _5156 = _5153 ? _5155 : f_rx_n;
    assign _5148 = f_a_rx_op == _1497;
    assign _5150 = _5148 ? _2409 : f_rx_n;
    assign _5146 = f_a_rx_op == _1439;
    assign _5157 = _5146 ? _5156 : _5150;
    assign _5145 = f_a_rx_op == _1438;
    assign _5164 = _5145 ? _5163 : _5157;
    assign _5165 = f_act_en ? _5164 : f_rx_n;
    assign _172 = _5165;
    always @(posedge _351) begin
        if (_349)
            f_rx_n <= _2409;
        else
            f_rx_n <= _172;
    end
    assign _3702 = f_rx_n == _2409;
    assign _3703 = ~ _3702;
    assign _3693 = _861[102:100];
    assign _3692 = _855[102:100];
    assign _3691 = _849[102:100];
    assign _3690 = _374[102:100];
    always @* begin
        case (f_winner)
        0:
            _3694 <= _3690;
        1:
            _3694 <= _3691;
        2:
            _3694 <= _3692;
        default:
            _3694 <= _3693;
        endcase
    end
    assign _3695 = _3694[0:0];
    assign _3689 = ~ f_entry_now;
    assign f_partial = _3689 & _3695;
    assign _3697 = ~ f_partial;
    assign _3704 = _3697 | _3703;
    assign _3682 = _861[97:96];
    assign _3681 = _855[97:96];
    assign _3680 = _849[97:96];
    assign _3679 = _374[97:96];
    always @* begin
        case (f_winner)
        0:
            _3683 <= _3679;
        1:
            _3683 <= _3680;
        2:
            _3683 <= _3681;
        default:
            _3683 <= _3682;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2534 : _3683;
    assign _3687 = f_a_rx_op == _1497;
    assign _3688 = f_act_en & _3687;
    assign _3705 = _3688 & _3704;
    always @(posedge _351) begin
        if (_349)
            f_eng_push <= _1226;
        else
            f_eng_push <= _3705;
    end
    assign _3714 = _3678 | f_eng_push;
    assign _3711 = _3636 | _3639;
    assign _3712 = ~ _3711;
    assign _3710 = ~ _3600;
    assign _3713 = _3710 & _3712;
    assign _3715 = _3713 & _3714;
    assign _5170 = _3715 ? _5169 : _5167;
    assign _173 = _5170;
    always @(posedge _351) begin
        if (_349)
            _3678 <= _1226;
        else
            _3678 <= _173;
    end
    assign _5176 = _3678 ? _5055 : f_eng_d;
    assign _5048 = _3636 & _3639;
    assign _5174 = _5048 ? _3636 : _1226;
    assign _3637 = _1816 & _1557;
    assign _3638 = ~ _3637;
    assign _3639 = _1858 & _3638;
    assign _5042 = ~ _3636;
    assign _5043 = _5042 & _3639;
    assign _5172 = _5043 ? _3831 : _3636;
    assign _5175 = _3643 ? _5174 : _5172;
    assign _174 = _5175;
    always @(posedge _351) begin
        if (_349)
            _3636 <= _1226;
        else
            _3636 <= _174;
    end
    assign _3642 = _3636 | _3639;
    assign _3641 = ~ _3600;
    assign _3643 = _3641 & _3642;
    assign _5178 = _3643 ? _5177 : _5176;
    assign _5179 = _3600 ? f_pkt_pd0 : _5178;
    assign _175 = _5179;
    assign _176 = _175;
    assign _4532 = { gnd,
                     _176 };
    assign _5180 = _4766 ? _1425 : _4530;
    assign _177 = _5180;
    always @(posedge _351) begin
        if (_349)
            _4530 <= _1447;
        else
            _4530 <= _177;
    end
    assign _5181 = _1495[15:15];
    assign _4765 = _1409 == _3567;
    assign _4766 = _1408 & _4765;
    assign _5182 = _4766 ? _5181 : _4527;
    assign _178 = _5182;
    always @(posedge _351) begin
        if (_349)
            _4527 <= _1226;
        else
            _4527 <= _178;
    end
    assign _4531 = { _4527,
                     _4530 };
    assign _4533 = _293 ? _4532 : _4531;
    always @(posedge _351) begin
        if (_349)
            _4547 <= _4729;
        else
            if (_4546)
                _4547 <= _4533;
    end
    assign _5993 = _4524 + _2862;
    assign _5990 = ~ f_tx_empty;
    assign _3822 = ~ _1557;
    assign _3823 = _1816 & _3822;
    assign _3824 = ~ _3823;
    assign _3825 = _3821 & _3824;
    assign _3806 = ~ _1953;
    assign _3807 = _2209 & _3806;
    assign _3808 = ~ _3807;
    assign _3804 = ~ _3803;
    assign _3797 = g_bitpos == _1234;
    assign _2158 = _2150[4:2];
    assign _5597 = g_run + _3549;
    assign _5598 = _2315 ? _5597 : _1234;
    assign _5593 = g_run + _3549;
    assign _5589 = _2315 == g_last;
    assign _5587 = g_run == _1234;
    assign _5588 = ~ _5587;
    assign _5590 = _5588 & _5589;
    assign _5594 = _5590 ? _5593 : _3549;
    assign _5585 = _2151 == _1439;
    assign _5599 = _5585 ? _5598 : _5594;
    assign _5600 = _3889 ? _5583 : _5599;
    assign _5579 = g_run + _3549;
    assign _5580 = _4799 ? _5579 : _1234;
    assign _5575 = g_run + _3549;
    assign _5571 = _4799 == g_last;
    assign _5569 = g_run == _1234;
    assign _5570 = ~ _5569;
    assign _5572 = _5570 & _5571;
    assign _5576 = _5572 ? _5575 : _3549;
    assign _5567 = _2151 == _1439;
    assign _5581 = _5567 ? _5580 : _5576;
    assign _5202 = _5201 ? _5199 : g_lim_0;
    assign _5203 = g_len_cap_0 ? _5202 : g_lim_0;
    assign _179 = _5203;
    always @(posedge _351) begin
        if (_349)
            g_lim_0 <= _1447;
        else
            g_lim_0 <= _179;
    end
    assign _2180 = { _1447,
                     g_lim_0 };
    assign _5211 = _288[0:0];
    assign _5212 = ~ _5211;
    assign _5207 = _1495[4:0];
    assign _5209 = _5207 == _2976;
    assign _5204 = _1495[5:5];
    assign _5206 = _5204 == _1226;
    assign _5210 = _5206 & _5209;
    assign _5213 = _5210 & _5212;
    assign _5214 = _5213 ? _1425 : _2174;
    assign _5215 = _4038 ? _5214 : _2174;
    assign _180 = _5215;
    always @(posedge _351) begin
        if (_349)
            _2174 <= _1447;
        else
            _2174 <= _180;
    end
    assign _5223 = _288[0:0];
    assign _5224 = ~ _5223;
    assign _5219 = _1495[4:0];
    assign _5221 = _5219 == _2982;
    assign _5216 = _1495[5:5];
    assign _5218 = _5216 == _1226;
    assign _5222 = _5218 & _5221;
    assign _5225 = _5222 & _5224;
    assign _5226 = _5225 ? _1425 : _2171;
    assign _5227 = _4038 ? _5226 : _2171;
    assign _181 = _5227;
    always @(posedge _351) begin
        if (_349)
            _2171 <= _1447;
        else
            _2171 <= _181;
    end
    assign _2175 = { _2171,
                     _2174 };
    assign _4368 = g_sr_0[14:0];
    assign _4369 = { _4368,
                     _2315 };
    assign _5228 = _2161 ? _4369 : g_sr_0;
    assign _5229 = _3889 ? g_sr_0 : _5228;
    assign _5230 = _2147 ? _5229 : g_sr_0;
    assign _5232 = _3859 ? _1338 : _5230;
    assign _182 = _5232;
    always @(posedge _351) begin
        if (_349)
            g_sr_0 <= _1338;
        else
            g_sr_0 <= _182;
    end
    assign _5194 = g_sr_0[3:0];
    assign _5240 = _288[0:0];
    assign _5241 = ~ _5240;
    assign _5236 = _1495[4:0];
    assign _5238 = _5236 == _2994;
    assign _5233 = _1495[5:5];
    assign _5235 = _5233 == _1226;
    assign _5239 = _5235 & _5238;
    assign _5242 = _5239 & _5241;
    assign _5243 = _5242 ? _1425 : _5192;
    assign _5244 = _4038 ? _5243 : _5192;
    assign _183 = _5244;
    always @(posedge _351) begin
        if (_349)
            _5192 <= _1447;
        else
            _5192 <= _183;
    end
    assign _5193 = _5192[3:0];
    assign _5195 = _5193 < _5194;
    assign _5196 = _5195 ? _5193 : _5194;
    assign _5198 = { _1226,
                     _5196,
                     _1234 };
    assign _2192 = _2191[5:0];
    assign _5188 = { _2534,
                     _2192 };
    assign _5199 = _5188 + _5198;
    assign _5200 = { _1447,
                     _5199 };
    assign _5201 = _5200 < _2175;
    assign _5270 = _5201 ? _3831 : g_len_known_0;
    assign _5252 = g_cnt[5:0];
    assign _5257 = _5252 == _5256;
    assign _5248 = g_cnt[15:6];
    assign _5250 = _5248 == _1238;
    assign _5246 = ~ _4363;
    assign _5245 = _2191[7:7];
    assign _5247 = _5245 & _5246;
    assign _5251 = _5247 & _5250;
    assign _5258 = _5251 & _5257;
    assign _5260 = _5258 ? _3831 : g_len_cap_0;
    assign _5261 = _2183 ? _5260 : g_len_cap_0;
    assign _5262 = _2161 ? _5261 : g_len_cap_0;
    assign _5263 = _3889 ? g_len_cap_0 : _5262;
    assign _5264 = _2147 ? _5263 : g_len_cap_0;
    assign _5266 = g_len_cap_0 ? _1226 : _5264;
    assign _5268 = _3859 ? _1226 : _5266;
    assign _184 = _5268;
    always @(posedge _351) begin
        if (_349)
            g_len_cap_0 <= _1226;
        else
            g_len_cap_0 <= _184;
    end
    assign _5271 = g_len_cap_0 ? _5270 : g_len_known_0;
    assign _5273 = _3859 ? _1226 : _5271;
    assign _185 = _5273;
    always @(posedge _351) begin
        if (_349)
            g_len_known_0 <= _1226;
        else
            g_len_known_0 <= _185;
    end
    assign _2181 = g_len_known_0 ? _2180 : _2175;
    assign _5559 = g_cnt + _6734;
    assign _5560 = _2183 ? _5559 : _5557;
    assign _5561 = _2161 ? _5560 : _5557;
    assign _5534 = _3889 ? _5533 : _2315;
    assign _4796 = _4788[7:7];
    assign _4795 = _4788[6:6];
    assign _4794 = _4788[5:5];
    assign _4793 = _4788[4:4];
    assign _4792 = _4788[3:3];
    assign _4791 = _4788[2:2];
    assign _4790 = _4788[1:1];
    assign _4786 = _4778[7:7];
    assign _4785 = _4778[6:6];
    assign _4784 = _4778[5:5];
    assign _4783 = _4778[4:4];
    assign _4782 = _4778[3:3];
    assign _4781 = _4778[2:2];
    assign _4780 = _4778[1:1];
    assign _2830 = _324[127:120];
    assign _2829 = _324[119:112];
    assign _2828 = _324[111:104];
    assign _2827 = _324[103:96];
    assign _2826 = _324[95:88];
    assign _2825 = _324[87:80];
    assign _2824 = _324[79:72];
    assign _2823 = _324[71:64];
    assign _2822 = _324[63:56];
    assign _2821 = _324[55:48];
    assign _2820 = _324[47:40];
    assign _2819 = _324[39:32];
    assign _2818 = _324[31:24];
    assign _2817 = _324[23:16];
    assign _2816 = _324[15:8];
    assign _2815 = _324[7:0];
    always @* begin
        case (_1883)
        0:
            _2331 <= f_pkt_wa0;
        1:
            _2331 <= f_pkt_wa1;
        2:
            _2331 <= _2330;
        default:
            _2331 <= _2330;
        endcase
    end
    assign _2494 = f_pkt_addr0[11:0];
    assign _5274 = f_pkt_addr0[11:0];
    assign _5275 = f_pkt_acc0 ? _5274 : f_pkt_wa0;
    assign _186 = _5275;
    always @(posedge _351) begin
        if (_349)
            f_pkt_wa0 <= _1454;
        else
            f_pkt_wa0 <= _186;
    end
    assign _2495 = f_pkt_tx_req0 ? _2494 : f_pkt_wa0;
    assign _2491 = f_pkt_addr1[11:0];
    assign _5276 = f_pkt_addr1[11:0];
    assign _5277 = f_pkt_acc1 ? _5276 : f_pkt_wa1;
    assign _187 = _5277;
    always @(posedge _351) begin
        if (_349)
            f_pkt_wa1 <= _1454;
        else
            f_pkt_wa1 <= _187;
    end
    assign _2492 = f_pkt_tx_req1 ? _2491 : f_pkt_wa1;
    assign _5278 = _1547 ? _1533 : _2330;
    assign _188 = _5278;
    always @(posedge _351) begin
        if (_349)
            _2330 <= _1454;
        else
            _2330 <= _188;
    end
    assign _2493 = f_pkt_g1 ? _2492 : _2330;
    assign _2496 = f_pkt_g0 ? _2495 : _2493;
    assign _2497 = f_rmw_go ? _2331 : _2496;
    assign _5279 = _2497[3:0];
    assign _189 = _5279;
    always @(posedge _351) begin
        if (_349)
            _2814 <= _2409;
        else
            _2814 <= _189;
    end
    always @* begin
        case (_2814)
        0:
            _2831 <= _2815;
        1:
            _2831 <= _2816;
        2:
            _2831 <= _2817;
        3:
            _2831 <= _2818;
        4:
            _2831 <= _2819;
        5:
            _2831 <= _2820;
        6:
            _2831 <= _2821;
        7:
            _2831 <= _2822;
        8:
            _2831 <= _2823;
        9:
            _2831 <= _2824;
        10:
            _2831 <= _2825;
        11:
            _2831 <= _2826;
        12:
            _2831 <= _2827;
        13:
            _2831 <= _2828;
        14:
            _2831 <= _2829;
        default:
            _2831 <= _2830;
        endcase
    end
    assign _5283 = _2435 ? _2831 : _5282;
    assign _190 = _5283;
    always @(posedge _351) begin
        if (_349)
            _5282 <= _1447;
        else
            _5282 <= _190;
    end
    assign _191 = _5282;
    assign _4773 = ~ _1953;
    assign _4774 = _2209 & _4773;
    assign _4775 = _4774 ? _191 : _4735;
    assign _192 = _2430;
    assign _3802 = ~ _192;
    assign _3800 = ~ _1953;
    assign _3801 = _2209 & _3800;
    assign _3803 = _3801 ? _3802 : f_tx_empty;
    assign _4777 = _3803 ? _1445 : _4775;
    assign _2317 = g_byte[7:1];
    assign _2318 = { _2315,
                     _2317 };
    assign _2297 = g_byte[6:0];
    assign _2316 = { _2297,
                     _2315 };
    assign _2319 = _2296 ? _2318 : _2316;
    assign _5288 = _2196 ? _2319 : _5287;
    assign _5289 = _2183 ? _5288 : _5287;
    assign _5290 = _2161 ? _5289 : _5287;
    assign _5291 = _3889 ? _5287 : _5290;
    assign _5284 = g_data_left ? _4778 : g_byte;
    assign _5285 = _2160 ? g_byte : _5284;
    assign _5286 = _2233 ? _5285 : g_byte;
    assign _5287 = _2225 ? _5286 : g_byte;
    assign _5292 = _2147 ? _5291 : _5287;
    assign _193 = _5292;
    always @(posedge _351) begin
        if (_349)
            g_byte <= _1447;
        else
            g_byte <= _193;
    end
    assign _4778 = _3798 ? _4777 : g_byte;
    assign _4779 = _4778[0:0];
    assign _4787 = { _4779,
                     _4780,
                     _4781,
                     _4782,
                     _4783,
                     _4784,
                     _4785,
                     _4786 };
    assign _2296 = _1952[5:5];
    assign _4788 = _2296 ? _4778 : _4787;
    assign _4789 = _4788[0:0];
    assign _5300 = g_bitpos + _3549;
    assign _5301 = _2196 ? _5300 : _5298;
    assign _5302 = _2183 ? _5301 : _5298;
    assign _5303 = _2161 ? _5302 : _5298;
    assign _5304 = _3889 ? _5298 : _5303;
    assign _5294 = g_bitpos + _3549;
    assign _5295 = g_data_left ? _5294 : g_bitpos;
    assign _5296 = _2160 ? g_bitpos : _5295;
    assign _5297 = _2233 ? _5296 : g_bitpos;
    assign _5298 = _2225 ? _5297 : g_bitpos;
    assign _5305 = _2147 ? _5304 : _5298;
    assign _5307 = _3859 ? _1234 : _5305;
    assign _194 = _5307;
    always @(posedge _351) begin
        if (_349)
            g_bitpos <= _1234;
        else
            g_bitpos <= _194;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4797 <= _4789;
        1:
            _4797 <= _4790;
        2:
            _4797 <= _4791;
        3:
            _4797 <= _4792;
        4:
            _4797 <= _4793;
        5:
            _4797 <= _4794;
        6:
            _4797 <= _4795;
        default:
            _4797 <= _4796;
        endcase
    end
    assign _4457 = _1952[7:7];
    assign _5318 = _288[0:0];
    assign _5319 = ~ _5318;
    assign _5314 = _1495[4:0];
    assign _5316 = _5314 == _2928;
    assign _5311 = _1495[5:5];
    assign _5313 = _5311 == _1226;
    assign _5317 = _5313 & _5316;
    assign _5320 = _5317 & _5319;
    assign _5321 = _5320 ? _1425 : _5310;
    assign _5322 = _4038 ? _5321 : _5310;
    assign _195 = _5322;
    always @(posedge _351) begin
        if (_349)
            _5310 <= _1447;
        else
            _5310 <= _195;
    end
    assign _5333 = _288[0:0];
    assign _5334 = ~ _5333;
    assign _5329 = _1495[4:0];
    assign _5331 = _5329 == _2934;
    assign _5326 = _1495[5:5];
    assign _5328 = _5326 == _1226;
    assign _5332 = _5328 & _5331;
    assign _5335 = _5332 & _5334;
    assign _5336 = _5335 ? _1425 : _5325;
    assign _5337 = _4038 ? _5336 : _5325;
    assign _196 = _5337;
    always @(posedge _351) begin
        if (_349)
            _5325 <= _1447;
        else
            _5325 <= _196;
    end
    assign _5348 = _288[0:0];
    assign _5349 = ~ _5348;
    assign _5344 = _1495[4:0];
    assign _5346 = _5344 == _2940;
    assign _5341 = _1495[5:5];
    assign _5343 = _5341 == _1226;
    assign _5347 = _5343 & _5346;
    assign _5350 = _5347 & _5349;
    assign _5351 = _5350 ? _1425 : _5340;
    assign _5352 = _4038 ? _5351 : _5340;
    assign _197 = _5352;
    always @(posedge _351) begin
        if (_349)
            _5340 <= _1447;
        else
            _5340 <= _197;
    end
    assign _5363 = _288[0:0];
    assign _5364 = ~ _5363;
    assign _5359 = _1495[4:0];
    assign _5361 = _5359 == _2946;
    assign _5356 = _1495[5:5];
    assign _5358 = _5356 == _1226;
    assign _5362 = _5358 & _5361;
    assign _5365 = _5362 & _5364;
    assign _5366 = _5365 ? _1425 : _5355;
    assign _5367 = _4038 ? _5366 : _5355;
    assign _198 = _5367;
    always @(posedge _351) begin
        if (_349)
            _5355 <= _1447;
        else
            _5355 <= _198;
    end
    assign _5528 = { _5355,
                     _5340,
                     _5325,
                     _5310 };
    assign _5521 = g_crc[30:0];
    assign _5523 = { _5521,
                     _1226 };
    assign _5514 = g_crc[31:31];
    assign _5515 = _2315 ^ _5514;
    assign _5517 = _5515 ? _5494 : _1414;
    assign _5511 = g_crc[30:0];
    assign _5513 = { _5511,
                     _1226 };
    assign _5518 = _5513 ^ _5517;
    assign _5375 = _288[0:0];
    assign _5376 = ~ _5375;
    assign _5371 = _1495[4:0];
    assign _5373 = _5371 == _2988;
    assign _5368 = _1495[5:5];
    assign _5370 = _5368 == _1226;
    assign _5374 = _5370 & _5373;
    assign _5377 = _5374 & _5376;
    assign _5378 = _5377 ? _1425 : _5255;
    assign _5379 = _4038 ? _5378 : _5255;
    assign _199 = _5379;
    always @(posedge _351) begin
        if (_349)
            _5255 <= _1447;
        else
            _5255 <= _199;
    end
    assign _5256 = _5255[5:0];
    assign _5507 = g_cnt[5:0];
    assign _5508 = _5507 < _5256;
    assign _5509 = ~ _5508;
    assign _5502 = g_cnt[15:6];
    assign _5504 = _5502 == _1238;
    assign _5505 = ~ _5504;
    assign _5387 = _288[0:0];
    assign _5388 = ~ _5387;
    assign _5383 = _1495[4:0];
    assign _5385 = _5383 == _2898;
    assign _5380 = _1495[5:5];
    assign _5382 = _5380 == _1226;
    assign _5386 = _5382 & _5385;
    assign _5389 = _5386 & _5388;
    assign _5390 = _5389 ? _1425 : _2191;
    assign _5391 = _4038 ? _5390 : _2191;
    assign _200 = _5391;
    always @(posedge _351) begin
        if (_349)
            _2191 <= _1447;
        else
            _2191 <= _200;
    end
    assign _4363 = _2191[6:6];
    assign _5501 = ~ _4363;
    assign _5506 = _5501 | _5505;
    assign _5510 = _5506 | _5509;
    assign _5519 = _5510 ? _5518 : _5500;
    assign _5520 = _2183 ? _5519 : _5500;
    assign _5402 = _288[0:0];
    assign _5403 = ~ _5402;
    assign _5398 = _1495[4:0];
    assign _5400 = _5398 == _2892;
    assign _5395 = _1495[5:5];
    assign _5397 = _5395 == _1226;
    assign _5401 = _5397 & _5400;
    assign _5404 = _5401 & _5403;
    assign _5405 = _5404 ? _1425 : _5394;
    assign _5406 = _4038 ? _5405 : _5394;
    assign _201 = _5406;
    always @(posedge _351) begin
        if (_349)
            _5394 <= _1447;
        else
            _5394 <= _201;
    end
    assign _5421 = _5394[5:0];
    assign _5416 = g_left - _4336;
    assign _5417 = _4452 ? _5416 : _5414;
    assign _5418 = _2161 ? _5417 : _5414;
    assign _5419 = _3889 ? _5414 : _5418;
    assign _5410 = g_left - _4336;
    assign _5411 = g_data_left ? g_left : _5410;
    assign _5412 = _2160 ? g_left : _5411;
    assign _5413 = _2233 ? _5412 : g_left;
    assign _5414 = _2225 ? _5413 : g_left;
    assign _5420 = _2147 ? _5419 : _5414;
    assign _5422 = _5408 ? _5421 : _5420;
    assign _5424 = _3859 ? _2778 : _5422;
    assign _202 = _5424;
    always @(posedge _351) begin
        if (_349)
            g_left <= _2778;
        else
            g_left <= _202;
    end
    assign _2231 = g_left == _2778;
    assign _2232 = ~ _2231;
    assign _4450 = ~ g_data_left;
    assign _4449 = _2147 & _2161;
    assign _4451 = _4449 & _4450;
    assign _4452 = _4451 & _2232;
    assign _5524 = _4452 ? _5523 : _5520;
    assign _2161 = ~ _2160;
    assign _5525 = _2161 ? _5524 : _5500;
    assign _5526 = _3889 ? _5500 : _5525;
    assign _5435 = _288[0:0];
    assign _5436 = ~ _5435;
    assign _5431 = _1495[4:0];
    assign _5433 = _5431 == _2904;
    assign _5428 = _1495[5:5];
    assign _5430 = _5428 == _1226;
    assign _5434 = _5430 & _5433;
    assign _5437 = _5434 & _5436;
    assign _5438 = _5437 ? _1425 : _5427;
    assign _5439 = _4038 ? _5438 : _5427;
    assign _203 = _5439;
    always @(posedge _351) begin
        if (_349)
            _5427 <= _1447;
        else
            _5427 <= _203;
    end
    assign _5450 = _288[0:0];
    assign _5451 = ~ _5450;
    assign _5446 = _1495[4:0];
    assign _5448 = _5446 == _2910;
    assign _5443 = _1495[5:5];
    assign _5445 = _5443 == _1226;
    assign _5449 = _5445 & _5448;
    assign _5452 = _5449 & _5451;
    assign _5453 = _5452 ? _1425 : _5442;
    assign _5454 = _4038 ? _5453 : _5442;
    assign _204 = _5454;
    always @(posedge _351) begin
        if (_349)
            _5442 <= _1447;
        else
            _5442 <= _204;
    end
    assign _5465 = _288[0:0];
    assign _5466 = ~ _5465;
    assign _5461 = _1495[4:0];
    assign _5463 = _5461 == _2916;
    assign _5458 = _1495[5:5];
    assign _5460 = _5458 == _1226;
    assign _5464 = _5460 & _5463;
    assign _5467 = _5464 & _5466;
    assign _5468 = _5467 ? _1425 : _5457;
    assign _5469 = _4038 ? _5468 : _5457;
    assign _205 = _5469;
    always @(posedge _351) begin
        if (_349)
            _5457 <= _1447;
        else
            _5457 <= _205;
    end
    assign _5480 = _288[0:0];
    assign _5481 = ~ _5480;
    assign _5476 = _1495[4:0];
    assign _5478 = _5476 == _2922;
    assign _5473 = _1495[5:5];
    assign _5475 = _5473 == _1226;
    assign _5479 = _5475 & _5478;
    assign _5482 = _5479 & _5481;
    assign _5483 = _5482 ? _1425 : _5472;
    assign _5484 = _4038 ? _5483 : _5472;
    assign _206 = _5484;
    always @(posedge _351) begin
        if (_349)
            _5472 <= _1447;
        else
            _5472 <= _206;
    end
    assign _5494 = { _5472,
                     _5457,
                     _5442,
                     _5427 };
    assign _5491 = g_crc[31:31];
    assign _5492 = _4799 ^ _5491;
    assign _5495 = _5492 ? _5494 : _1414;
    assign _5488 = g_crc[30:0];
    assign _5490 = { _5488,
                     _1226 };
    assign _5496 = _5490 ^ _5495;
    assign _5485 = g_crc[30:0];
    assign _5487 = { _5485,
                     _1226 };
    assign _5497 = g_data_left ? _5496 : _5487;
    assign _5498 = _2160 ? g_crc : _5497;
    assign _5499 = _2233 ? _5498 : g_crc;
    assign _5500 = _2225 ? _5499 : g_crc;
    assign _5527 = _2147 ? _5526 : _5500;
    assign _5529 = _3859 ? _5528 : _5527;
    assign _5531 = _3608 ? _1414 : _5529;
    assign _207 = _5531;
    always @(posedge _351) begin
        if (_349)
            g_crc <= _1414;
        else
            g_crc <= _207;
    end
    assign _4456 = g_crc[31:31];
    assign _4458 = _4456 ^ _4457;
    assign _4798 = g_data_left ? _4797 : _4458;
    assign _4799 = _2160 ? _3886 : _4798;
    assign _5532 = _2233 ? _4799 : g_last;
    assign _5533 = _2225 ? _5532 : g_last;
    assign _5535 = _2147 ? _5534 : _5533;
    assign _5537 = _3859 ? _3831 : _5535;
    assign _208 = _5537;
    always @(posedge _351) begin
        if (_349)
            g_last <= vdd;
        else
            g_last <= _208;
    end
    assign _3885 = ~ g_last;
    assign _3882 = _2151 == _1438;
    assign _3886 = _3882 ? _3885 : gnd;
    assign _5539 = _1981 == _1438;
    assign _5540 = _5539 ? _1971 : g_prev;
    assign _5541 = _2147 ? _5540 : g_prev;
    assign _5543 = _3859 ? _3831 : _5541;
    assign _209 = _5543;
    always @(posedge _351) begin
        if (_349)
            g_prev <= vdd;
        else
            g_prev <= _209;
    end
    assign _2314 = _1971 == g_prev;
    assign _5544 = _2074 ? _1971 : _2310;
    assign _5545 = _2147 ? _2310 : _5544;
    assign _210 = _5545;
    always @(posedge _351) begin
        if (_349)
            _2310 <= _1226;
        else
            _2310 <= _210;
    end
    assign _2306 = ~ _2074;
    assign _5547 = _2074 ? _3831 : _2304;
    assign _5549 = _2147 ? _1226 : _5547;
    assign _5551 = _3859 ? _1226 : _5549;
    assign _211 = _5551;
    always @(posedge _351) begin
        if (_349)
            _2304 <= _1226;
        else
            _2304 <= _211;
    end
    assign _2300 = ~ _1955;
    assign _2301 = _1983 & _2300;
    assign _2305 = _2301 & _2304;
    assign _2307 = _2305 & _2306;
    assign _2311 = _2307 ? _2310 : _1971;
    assign _2299 = _1981 == _1438;
    assign _2315 = _2299 ? _2314 : _2311;
    assign _3887 = _2315 == _3886;
    assign _3888 = ~ _3887;
    assign _3889 = _2160 & _3888;
    assign _5562 = _3889 ? _5557 : _5561;
    assign _5553 = g_cnt + _6734;
    assign _5554 = g_data_left ? _5553 : g_cnt;
    assign _5555 = _2160 ? g_cnt : _5554;
    assign _5556 = _2233 ? _5555 : g_cnt;
    assign _5557 = _2225 ? _5556 : g_cnt;
    assign _5563 = _2147 ? _5562 : _5557;
    assign _5565 = _3859 ? _1338 : _5563;
    assign _212 = _5565;
    always @(posedge _351) begin
        if (_349)
            g_cnt <= _1338;
        else
            g_cnt <= _212;
    end
    assign g_data_left = g_cnt < _2181;
    assign _2226 = _2160 | g_data_left;
    assign _2233 = _2226 | _2232;
    assign _5582 = _2233 ? _5581 : g_run;
    assign _5583 = _2225 ? _5582 : g_run;
    assign _5601 = _2147 ? _5600 : _5583;
    assign _5603 = _3859 ? _1234 : _5601;
    assign _213 = _5603;
    always @(posedge _351) begin
        if (_349)
            g_run <= _1234;
        else
            g_run <= _213;
    end
    assign _2159 = g_run == _2158;
    assign _5611 = _288[0:0];
    assign _5612 = ~ _5611;
    assign _5607 = _1495[4:0];
    assign _5609 = _5607 == _2886;
    assign _5604 = _1495[5:5];
    assign _5606 = _5604 == _1226;
    assign _5610 = _5606 & _5609;
    assign _5613 = _5610 & _5612;
    assign _5614 = _5613 ? _1425 : _2150;
    assign _5615 = _4038 ? _5614 : _2150;
    assign _214 = _5615;
    always @(posedge _351) begin
        if (_349)
            _2150 <= _1447;
        else
            _2150 <= _214;
    end
    assign _2151 = _2150[1:0];
    assign _2153 = _2151 == _2534;
    assign _2154 = ~ _2153;
    assign _2160 = _2154 & _2159;
    assign _3794 = ~ _2160;
    assign _3795 = _3794 & g_data_left;
    assign _3798 = _3795 & _3797;
    assign _2143 = ~ _2137;
    assign _2144 = _2140 & _2143;
    always @(posedge _351) begin
        if (_349)
            _2140 <= _1226;
        else
            _2140 <= _2137;
    end
    assign _2141 = ~ _2140;
    assign _2133 = _378[7:7];
    assign _2132 = _378[6:6];
    assign _2131 = _378[5:5];
    assign _2130 = _378[4:4];
    assign _2129 = _378[3:3];
    assign _2128 = _378[2:2];
    assign _2127 = _378[1:1];
    assign _2126 = _378[0:0];
    assign _2125 = _1958[2:0];
    always @* begin
        case (_2125)
        0:
            _2134 <= _2126;
        1:
            _2134 <= _2127;
        2:
            _2134 <= _2128;
        3:
            _2134 <= _2129;
        4:
            _2134 <= _2130;
        5:
            _2134 <= _2131;
        6:
            _2134 <= _2132;
        default:
            _2134 <= _2133;
        endcase
    end
    always @(posedge _351) begin
        if (_349)
            _2137 <= _1226;
        else
            _2137 <= _2134;
    end
    assign _2142 = _2137 & _2141;
    assign _2124 = _1952[2:2];
    assign _2145 = _2124 ? _2144 : _2142;
    assign _2221 = g_ph == _1338;
    assign _2218 = ~ _2100;
    assign _2093 = ~ g_hoff;
    assign _2070 = _2067[17:0];
    assign _2064 = _2004 + _2006;
    always @(posedge _351) begin
        if (_349)
            _2067 <= _1673;
        else
            _2067 <= _2064;
    end
    assign _2068 = _2067[18:18];
    assign _2069 = ~ _2068;
    assign _2071 = { _2069,
                     _2070 };
    assign _2062 = _2054[17:0];
    assign _2060 = _2054[18:18];
    assign _2061 = ~ _2060;
    assign _2063 = { _2061,
                     _2062 };
    assign _2072 = _2063 < _2071;
    assign _2057 = _2054[17:0];
    assign _2052 = ~ _2032;
    assign _2051 = ~ _2050;
    assign _2053 = _2051 & _2052;
    assign _2047 = { gnd,
                     g_ph };
    assign _2040 = g_ph == _1338;
    assign _2041 = { _2040,
                     _2040 };
    assign _2042 = { _2041,
                     _2041 };
    assign _2043 = { _2042,
                     _2042 };
    assign _2044 = { _2043,
                     _2043 };
    assign _2045 = { _2044,
                     _2040 };
    assign _2038 = { gnd,
                     _2037 };
    assign _2046 = _2038 | _2045;
    assign _2031 = ~ _2030;
    assign _5696 = ~ g_hoff;
    assign _5693 = _1980 & _1978;
    assign _5694 = _5693 & _1983;
    assign _5695 = _5694 ? _2030 : g_hoff;
    assign _2096 = _2080 < g_ph;
    assign _2097 = ~ _2096;
    assign _2037 = g_ph - _6734;
    assign _5679 = g_ph + _6734;
    assign _5680 = _2100 ? _5679 : g_ph;
    assign _5681 = _2094 ? _2037 : _5680;
    assign _5683 = _1986 ? _1338 : _5681;
    assign _5685 = _5683 + _6734;
    assign _5662 = _5658 == _1293;
    assign _5654 = { gnd,
                     _1998 };
    always @(posedge _351) begin
        if (_349)
            _5657 <= _1293;
        else
            _5657 <= _5654;
    end
    assign _5648 = { gnd,
                     _1998 };
    assign _5650 = _5648 - _4915;
    always @(posedge _351) begin
        if (_349)
            _5653 <= _1293;
        else
            _5653 <= _5650;
    end
    assign _5626 = _288[0:0];
    assign _5627 = ~ _5626;
    assign _5622 = _1495[4:0];
    assign _5624 = _5622 == _2868;
    assign _5619 = _1495[5:5];
    assign _5621 = _5619 == _1226;
    assign _5625 = _5621 & _5624;
    assign _5628 = _5625 & _5627;
    assign _5629 = _5628 ? _1425 : _5618;
    assign _5630 = _4038 ? _5629 : _5618;
    assign _215 = _5630;
    always @(posedge _351) begin
        if (_349)
            _5618 <= _1447;
        else
            _5618 <= _215;
    end
    assign _5666 = { gnd,
                     _5618 };
    assign _5668 = _5667[7:0];
    assign _5669 = _5664 ? _5668 : _5639;
    assign _5670 = _5636 ? _5669 : _5639;
    assign _5672 = _3859 ? _1447 : _5670;
    assign _216 = _5672;
    always @(posedge _351) begin
        if (_349)
            _5639 <= _1447;
        else
            _5639 <= _216;
    end
    assign _5665 = { gnd,
                     _5639 };
    assign _5667 = _5665 + _5666;
    assign _5673 = _5667[8:8];
    assign _5674 = _5664 ? _5673 : g_extra_0;
    assign _5675 = _5636 ? _5674 : g_extra_0;
    assign _5677 = _3859 ? _1226 : _5675;
    assign _217 = _5677;
    always @(posedge _351) begin
        if (_349)
            g_extra_0 <= _1226;
        else
            g_extra_0 <= _217;
    end
    assign _5658 = g_extra_0 ? _5657 : _5653;
    assign _5644 = { gnd,
                     g_ph };
    assign _5659 = _5644 == _5658;
    assign _2099 = _2074 & _2098;
    assign _2100 = _2099 & g_hoff;
    assign _5642 = ~ _2100;
    assign _5641 = ~ _2094;
    assign _5643 = _5641 & _5642;
    assign _5660 = _5643 & _5659;
    assign _5663 = _1986 ? _5662 : _5660;
    assign _5640 = ~ _1955;
    assign _5664 = _5640 & _5663;
    assign _5687 = _5664 ? _1338 : _5685;
    assign _5635 = ~ _1955;
    assign _5632 = _1980 & _1978;
    assign _5631 = _1949 | _761;
    assign _5633 = _5631 | _5632;
    assign _5634 = _5633 | _2213;
    assign _5636 = _5634 & _5635;
    assign _5688 = _5636 ? _5687 : g_ph;
    assign _5690 = _3859 ? _1338 : _5688;
    assign _218 = _5690;
    always @(posedge _351) begin
        if (_349)
            g_ph <= _1338;
        else
            g_ph <= _218;
    end
    assign _2095 = g_ph < _2080;
    assign _2025 = _1624[7:7];
    assign _2024 = _1624[6:6];
    assign _2023 = _1624[5:5];
    assign _2022 = _1624[4:4];
    assign _2021 = _1624[3:3];
    assign _2020 = _1624[2:2];
    assign _2019 = _1624[1:1];
    assign _2018 = _1624[0:0];
    always @* begin
        case (_1959)
        0:
            _2026 <= _2018;
        1:
            _2026 <= _2019;
        2:
            _2026 <= _2020;
        3:
            _2026 <= _2021;
        4:
            _2026 <= _2022;
        5:
            _2026 <= _2023;
        6:
            _2026 <= _2024;
        default:
            _2026 <= _2025;
        endcase
    end
    always @(posedge _351) begin
        if (_349)
            _2029 <= _1226;
        else
            _2029 <= _2026;
    end
    assign _2030 = _2029 == _1971;
    assign _2049 = ~ g_hoff;
    assign _2050 = _2049 & _2030;
    assign _2098 = _2050 ? _2097 : _2095;
    assign _2089 = _2054[17:0];
    assign _2087 = _2054[18:18];
    assign _2088 = ~ _2087;
    assign _2090 = { _2088,
                     _2089 };
    assign _2085 = _2082[17:0];
    assign _2076 = _1998[15:1];
    assign _2077 = { _1226,
                     _2076 };
    always @(posedge _351) begin
        if (_349)
            _2080 <= _1338;
        else
            _2080 <= _2077;
    end
    assign _2082 = { gnd,
                     _2080,
                     _1438 };
    assign _2083 = _2082[18:18];
    assign _2084 = ~ _2083;
    assign _2086 = { _2084,
                     _2085 };
    assign _2091 = _2086 < _2090;
    assign _5691 = _2091 | _2098;
    assign _5692 = _2074 & _5691;
    assign _5697 = _5692 ? _5696 : _5695;
    assign _5699 = _3859 ? _1226 : _5697;
    assign _219 = _5699;
    always @(posedge _351) begin
        if (_349)
            g_hoff <= _1226;
        else
            g_hoff <= _219;
    end
    assign _2032 = g_hoff & _2031;
    assign _2048 = _2032 ? _2047 : _2046;
    assign _2054 = { _2048,
                     _2053,
                     vdd };
    assign _2055 = _2054[18:18];
    assign _2056 = ~ _2055;
    assign _2058 = { _2056,
                     _2057 };
    assign _2013 = _2010[17:0];
    assign _2006 = { _1234,
                     _1998 };
    assign _5707 = _288[0:0];
    assign _5708 = ~ _5707;
    assign _5703 = _1495[4:0];
    assign _5705 = _5703 == _2856;
    assign _5700 = _1495[5:5];
    assign _5702 = _5700 == _1226;
    assign _5706 = _5702 & _5705;
    assign _5709 = _5706 & _5708;
    assign _5710 = _5709 ? _1425 : _1997;
    assign _5711 = _4038 ? _5710 : _1997;
    assign _220 = _5711;
    always @(posedge _351) begin
        if (_349)
            _1997 <= _1447;
        else
            _1997 <= _220;
    end
    assign _5719 = _288[0:0];
    assign _5720 = ~ _5719;
    assign _5715 = _1495[4:0];
    assign _5717 = _5715 == _2862;
    assign _5712 = _1495[5:5];
    assign _5714 = _5712 == _1226;
    assign _5718 = _5714 & _5717;
    assign _5721 = _5718 & _5720;
    assign _5722 = _5721 ? _1425 : _1994;
    assign _5723 = _4038 ? _5722 : _1994;
    assign _221 = _5723;
    always @(posedge _351) begin
        if (_349)
            _1994 <= _1447;
        else
            _1994 <= _221;
    end
    assign _1998 = { _1994,
                     _1997 };
    assign _1999 = _1998[15:1];
    assign _2000 = { _1226,
                     _1999 };
    assign _2001 = { _1234,
                     _2000 };
    assign _2002 = _2001[16:0];
    assign _2004 = { _2002,
                     _2534 };
    assign _2007 = _2004 - _2006;
    always @(posedge _351) begin
        if (_349)
            _2010 <= _1673;
        else
            _2010 <= _2007;
    end
    assign _2011 = _2010[18:18];
    assign _2012 = ~ _2011;
    assign _2014 = { _2012,
                     _2013 };
    assign _2059 = _2014 < _2058;
    assign _2073 = _2059 & _2072;
    assign _761 = g_mode_0 == _1497;
    assign _1988 = _1949 | _761;
    assign _1987 = _1978 & _1983;
    assign _1989 = _1987 & _1988;
    assign _2074 = _1989 & _2073;
    assign _2092 = _2074 & _2091;
    assign _2094 = _2092 & _2093;
    assign _2217 = ~ _2094;
    assign _2219 = _2217 & _2218;
    assign _2222 = _2219 & _2221;
    assign _1981 = _1952[4:3];
    assign _1983 = _1981 == _1439;
    assign _1984 = ~ _1983;
    assign _1985 = _1980 | _1984;
    assign _1977 = ~ _1955;
    always @(posedge _351) begin
        if (_349)
            _1974 <= _1226;
        else
            _1974 <= _1971;
    end
    assign _1967 = _378[7:7];
    assign _1966 = _378[6:6];
    assign _1965 = _378[5:5];
    assign _1964 = _378[4:4];
    assign _1963 = _378[3:3];
    assign _1962 = _378[2:2];
    assign _1961 = _378[1:1];
    assign _1960 = _378[0:0];
    assign _5731 = _288[0:0];
    assign _5732 = ~ _5731;
    assign _5727 = _1495[4:0];
    assign _5729 = _5727 == _2880;
    assign _5724 = _1495[5:5];
    assign _5726 = _5724 == _1226;
    assign _5730 = _5726 & _5729;
    assign _5733 = _5730 & _5732;
    assign _5734 = _5733 ? _1425 : _1958;
    assign _5735 = _4038 ? _5734 : _1958;
    assign _222 = _5735;
    always @(posedge _351) begin
        if (_349)
            _1958 <= _1447;
        else
            _1958 <= _222;
    end
    assign _1959 = _1958[5:3];
    always @* begin
        case (_1959)
        0:
            _1968 <= _1960;
        1:
            _1968 <= _1961;
        2:
            _1968 <= _1962;
        3:
            _1968 <= _1963;
        4:
            _1968 <= _1964;
        5:
            _1968 <= _1965;
        6:
            _1968 <= _1966;
        default:
            _1968 <= _1967;
        endcase
    end
    always @(posedge _351) begin
        if (_349)
            _1971 <= _1226;
        else
            _1971 <= _1968;
    end
    assign _1975 = _1971 ^ _1974;
    assign _1976 = _1953 & _1975;
    assign _1978 = _1976 & _1977;
    assign _1986 = _1978 & _1985;
    assign _2223 = _1986 ? vdd : _2222;
    assign _1955 = _1952[1:1];
    assign _2224 = _1955 ? _2145 : _2223;
    assign _2215 = ~ _1953;
    assign _5974 = ~ _2288;
    assign _2441 = f_pkt_tx_req0 | _2440;
    assign _5806 = _1883 == _1439;
    assign _5807 = f_rmw_go & _5806;
    assign _5803 = ~ _5782;
    assign _5804 = f_pkt_gh & _5803;
    assign _5808 = _5804 | _5807;
    assign _5810 = _5808 ? _1226 : _2478;
    assign _1546 = ~ f_sweeping;
    assign _5761 = 12'b000000000001;
    assign _5762 = _5745 + _5761;
    assign _5763 = _5760 ? _5762 : _5751;
    assign _5764 = _3946 ? _5763 : _5751;
    assign _5750 = _5748 + _5761;
    assign _5751 = _5742 ? _5750 : _5745;
    assign _5765 = _3941 ? _5764 : _5751;
    assign _223 = _5765;
    always @(posedge _351) begin
        if (_349)
            _5745 <= _1454;
        else
            _5745 <= _223;
    end
    assign _5769 = _5760 ? _5745 : _5768;
    assign _5770 = _3946 ? _5769 : _5768;
    assign _5746 = _1495[15:8];
    assign _5747 = { _5746,
                     _1425 };
    assign _5748 = _5747[11:0];
    assign _5766 = _1495[11:0];
    assign _5767 = _1520 ? _5766 : _1533;
    assign _5768 = _5742 ? _5748 : _5767;
    assign _5771 = _3941 ? _5770 : _5768;
    assign _224 = _5771;
    always @(posedge _351) begin
        if (_349)
            _1533 <= _1454;
        else
            _1533 <= _224;
    end
    assign _1534 = { gnd,
                     _1533 };
    assign _1540 = _1534 < _1539;
    assign _1541 = _1530 & _1540;
    assign _5777 = _5760 ? _1226 : _5775;
    assign _5778 = _3946 ? _5777 : _5775;
    assign _5773 = _1520 ? _3831 : _1530;
    assign _5775 = _5742 ? _1226 : _5773;
    assign _5779 = _3941 ? _5778 : _5775;
    assign _225 = _5779;
    always @(posedge _351) begin
        if (_349)
            _1530 <= _1226;
        else
            _1530 <= _225;
    end
    assign _5783 = _1547 ? _1530 : _5782;
    assign _226 = _5783;
    always @(posedge _351) begin
        if (_349)
            _5782 <= _1226;
        else
            _5782 <= _226;
    end
    assign _5784 = ~ _5782;
    assign _5785 = f_pkt_gh & _5784;
    assign _227 = _5785;
    always @(posedge _351) begin
        if (_349)
            _2808 <= _1226;
        else
            _2808 <= _227;
    end
    assign _5786 = _2478 | _2808;
    assign _228 = _5786;
    assign _1542 = _228 | _1541;
    assign _1543 = _1527 & _1542;
    assign _1544 = ~ _1543;
    assign _5790 = _1401 ? _1226 : _5788;
    assign _5791 = _3946 ? _5790 : _5788;
    assign _5788 = _5742 ? _3831 : _5758;
    assign _5792 = _3941 ? _5791 : _5788;
    assign _229 = _5792;
    always @(posedge _351) begin
        if (_349)
            _5758 <= _1226;
        else
            _5758 <= _229;
    end
    assign _5759 = ~ _5758;
    assign _5754 = _1409 == _3585;
    assign _5752 = _1401 & _1406;
    assign _5755 = _5752 & _5754;
    assign _5760 = _5755 & _5759;
    assign _5799 = _5760 ? _3831 : _5797;
    assign _5800 = _3946 ? _5799 : _5797;
    assign _1519 = _1409 == _3585;
    assign _1520 = _1408 & _1519;
    assign _5795 = _1520 ? _3831 : _1226;
    assign _5741 = _1409 == _3585;
    assign _5737 = _1399 == _1439;
    assign _5738 = _1396 & _5737;
    assign _5739 = _5738 & _1406;
    assign _5742 = _5739 & _5741;
    assign _5797 = _5742 ? _3831 : _5795;
    assign _5801 = _3941 ? _5800 : _5797;
    assign _230 = _5801;
    always @(posedge _351) begin
        if (_349)
            _1527 <= _1226;
        else
            _1527 <= _230;
    end
    assign _1545 = _1527 & _1544;
    assign _1547 = _1545 & _1546;
    assign _5812 = _1547 ? _3831 : _5810;
    assign _5814 = f_spec_we ? _1226 : _5812;
    assign _231 = _5814;
    always @(posedge _351) begin
        if (_349)
            _2478 <= _1226;
        else
            _2478 <= _231;
    end
    assign _2473 = f_pkt_tx_req1 | _2466;
    assign _2474 = ~ _2473;
    assign _2470 = f_pkt_tx_req0 | _2440;
    assign _2471 = ~ _2470;
    assign _2472 = _2419 & _2471;
    assign _2475 = _2472 & _2474;
    assign f_pkt_gh = _2475 & _2478;
    assign _5954 = f_pkt_gh & _5782;
    assign _5952 = f_pkt_g1 & _2466;
    assign _5946 = f_pkt_wr0 ? _1226 : f_pkt_wv0;
    assign _2465 = _1816 & _1557;
    assign _2466 = _2465 & f_pkt_wv1;
    assign _1912 = f_pkt_addr1 < _1539;
    assign _1913 = ~ _1912;
    assign _1907 = { gnd,
                     _1891 };
    assign _5822 = _288[1:1];
    assign _5823 = ~ _5822;
    assign _5818 = _1495[4:0];
    assign _5820 = _5818 == _3000;
    assign _5815 = _1495[5:5];
    assign _5817 = _5815 == _3831;
    assign _5821 = _5817 & _5820;
    assign _5824 = _5821 & _5823;
    assign _5825 = _5824 ? _1425 : _1903;
    assign _5826 = _4038 ? _5825 : _1903;
    assign _232 = _5826;
    always @(posedge _351) begin
        if (_349)
            _1903 <= _1447;
        else
            _1903 <= _232;
    end
    assign _5834 = _288[1:1];
    assign _5835 = ~ _5834;
    assign _5830 = _1495[4:0];
    assign _5832 = _5830 == _3006;
    assign _5827 = _1495[5:5];
    assign _5829 = _5827 == _3831;
    assign _5833 = _5829 & _5832;
    assign _5836 = _5833 & _5835;
    assign _5837 = _5836 ? _1425 : _1900;
    assign _5838 = _4038 ? _5837 : _1900;
    assign _233 = _5838;
    always @(posedge _351) begin
        if (_349)
            _1900 <= _1447;
        else
            _1900 <= _233;
    end
    assign _1904 = { _1900,
                     _1903 };
    assign _1905 = _1904[11:0];
    assign _1906 = { gnd,
                     _1905 };
    assign f_pkt_addr1 = _1906 + _1907;
    assign _1909 = f_pkt_addr1[12:12];
    assign _1910 = ~ _1909;
    assign _5846 = _288[1:1];
    assign _5847 = ~ _5846;
    assign _5842 = _1495[4:0];
    assign _5844 = _5842 == _3012;
    assign _5839 = _1495[5:5];
    assign _5841 = _5839 == _3831;
    assign _5845 = _5841 & _5844;
    assign _5848 = _5845 & _5847;
    assign _5849 = _5848 ? _1425 : _1894;
    assign _5850 = _4038 ? _5849 : _1894;
    assign _234 = _5850;
    always @(posedge _351) begin
        if (_349)
            _1894 <= _1447;
        else
            _1894 <= _234;
    end
    assign _1895 = { _1815,
                     _1894 };
    assign _1896 = _1895[11:0];
    assign _5864 = _1891 + _5761;
    assign _5861 = _1891 + _5761;
    assign _5859 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5862 = _5859 ? _5861 : _1891;
    assign _1885 = _1883 == _1438;
    assign f_pkt_wr1 = f_rmw_go & _1885;
    assign _5852 = f_pkt_wr1 ? _1226 : f_pkt_wv1;
    assign _5854 = f_pkt_acc1 ? _3831 : _5852;
    assign _5856 = f_spec_we ? _1226 : _5854;
    assign _235 = _5856;
    always @(posedge _351) begin
        if (_349)
            f_pkt_wv1 <= _1226;
        else
            f_pkt_wv1 <= _235;
    end
    assign _1864 = ~ f_pkt_wv1;
    assign _1887 = _1864 | f_pkt_wr1;
    assign _1859 = _1816 & _1557;
    assign _1853 = ~ _1809;
    assign _1847 = g_bitpos_0 + _3549;
    assign _1842 = ~ _1767;
    assign g_tx_bit_0 = _1832 & _1840;
    assign _1843 = g_tx_bit_0 & _1842;
    assign _1844 = _1843 & g_data_left_0;
    assign _1845 = _1803 | _1844;
    assign _1848 = _1845 ? _1847 : g_bitpos_0;
    assign _1850 = _1848 == _1234;
    assign _1851 = ~ _1850;
    assign _1812 = _1811 & _1557;
    assign _1852 = _1812 & _1851;
    assign _1854 = _1852 & _1853;
    always @(posedge _351) begin
        if (_349)
            _1857 <= _1226;
        else
            _1857 <= _1854;
    end
    assign _1808 = g_bitpos_0 == _3585;
    assign _1809 = _1803 & _1808;
    assign _1858 = _1809 | _1857;
    assign f_pkt_push1 = _1858 & _1859;
    assign _1888 = f_pkt_push1 & _1887;
    assign f_pkt_acc1 = _1888 & _1914;
    assign _5865 = f_pkt_acc1 ? _5864 : _5862;
    assign _5867 = _5858 ? _1454 : _5865;
    assign _236 = _5867;
    always @(posedge _351) begin
        if (_349)
            _1891 <= _1454;
        else
            _1891 <= _236;
    end
    assign _1897 = _1891 < _1896;
    assign _1911 = _1897 & _1910;
    assign _1914 = _1911 & _1913;
    assign _5874 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5876 = _5858 ? _1226 : _5874;
    assign _5878 = _5873 ? _1226 : _5876;
    assign _237 = _5878;
    always @(posedge _351) begin
        if (_349)
            _2461 <= _1226;
        else
            _2461 <= _237;
    end
    assign _2462 = ~ _2461;
    assign _2457 = ~ _2456;
    assign _5880 = _5858 ? _3831 : _2450;
    assign _5882 = _5873 ? _1226 : _5880;
    assign _238 = _5882;
    always @(posedge _351) begin
        if (_349)
            _2450 <= _1226;
        else
            _2450 <= _238;
    end
    assign _2446 = ~ _1557;
    assign _2447 = _1816 & _2446;
    assign _2451 = _2447 & _2450;
    assign _2453 = _2451 & _2452;
    assign _2458 = _2453 & _2457;
    assign _2463 = _2458 & _2462;
    assign f_pkt_tx_req1 = _2463 & _1914;
    assign _2467 = f_pkt_tx_req1 | _2466;
    assign _2286 = f_pkt_addr0 < _1539;
    assign _2287 = ~ _2286;
    assign _2281 = { gnd,
                     _2265 };
    assign _5890 = _288[0:0];
    assign _5891 = ~ _5890;
    assign _5886 = _1495[4:0];
    assign _5888 = _5886 == _3000;
    assign _5883 = _1495[5:5];
    assign _5885 = _5883 == _1226;
    assign _5889 = _5885 & _5888;
    assign _5892 = _5889 & _5891;
    assign _5893 = _5892 ? _1425 : _2277;
    assign _5894 = _4038 ? _5893 : _2277;
    assign _239 = _5894;
    always @(posedge _351) begin
        if (_349)
            _2277 <= _1447;
        else
            _2277 <= _239;
    end
    assign _5902 = _288[0:0];
    assign _5903 = ~ _5902;
    assign _5898 = _1495[4:0];
    assign _5900 = _5898 == _3006;
    assign _5895 = _1495[5:5];
    assign _5897 = _5895 == _1226;
    assign _5901 = _5897 & _5900;
    assign _5904 = _5901 & _5903;
    assign _5905 = _5904 ? _1425 : _2274;
    assign _5906 = _4038 ? _5905 : _2274;
    assign _240 = _5906;
    always @(posedge _351) begin
        if (_349)
            _2274 <= _1447;
        else
            _2274 <= _240;
    end
    assign _2278 = { _2274,
                     _2277 };
    assign _2279 = _2278[11:0];
    assign _2280 = { gnd,
                     _2279 };
    assign f_pkt_addr0 = _2280 + _2281;
    assign _2283 = f_pkt_addr0[12:12];
    assign _2284 = ~ _2283;
    assign _5914 = _288[0:0];
    assign _5915 = ~ _5914;
    assign _5910 = _1495[4:0];
    assign _5912 = _5910 == _3012;
    assign _5907 = _1495[5:5];
    assign _5909 = _5907 == _1226;
    assign _5913 = _5909 & _5912;
    assign _5916 = _5913 & _5915;
    assign _5917 = _5916 ? _1425 : _2268;
    assign _5918 = _4038 ? _5917 : _2268;
    assign _241 = _5918;
    always @(posedge _351) begin
        if (_349)
            _2268 <= _1447;
        else
            _2268 <= _241;
    end
    assign _2269 = { _2208,
                     _2268 };
    assign _2270 = _2269[11:0];
    assign _5926 = _2265 + _5761;
    assign _5923 = _2265 + _5761;
    assign _5921 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5924 = _5921 ? _5923 : _2265;
    assign _5927 = f_pkt_acc0 ? _5926 : _5924;
    assign _5929 = _5920 ? _1454 : _5927;
    assign _242 = _5929;
    always @(posedge _351) begin
        if (_349)
            _2265 <= _1454;
        else
            _2265 <= _242;
    end
    assign _2271 = _2265 < _2270;
    assign _2285 = _2271 & _2284;
    assign _2288 = _2285 & _2287;
    assign _2436 = ~ _2435;
    assign _2431 = ~ _2430;
    assign _2426 = _1980 | _1949;
    assign _5937 = _5920 ? _3831 : _2424;
    assign _5939 = _5935 ? _1226 : _5937;
    assign _243 = _5939;
    always @(posedge _351) begin
        if (_349)
            _2424 <= _1226;
        else
            _2424 <= _243;
    end
    assign _2420 = ~ _1953;
    assign _2421 = _2209 & _2420;
    assign _2425 = _2421 & _2424;
    assign _2427 = _2425 & _2426;
    assign _2432 = _2427 & _2431;
    assign _2437 = _2432 & _2436;
    assign f_pkt_tx_req0 = _2437 & _2288;
    assign _2443 = f_pkt_tx_req0 | _2440;
    assign _2444 = ~ _2443;
    assign _2445 = _2419 & _2444;
    assign f_pkt_g1 = _2445 & _2467;
    assign _5942 = f_pkt_g1 ? _1438 : _1439;
    assign _5944 = f_pkt_g0 ? _2534 : _5942;
    assign _244 = _5944;
    always @(posedge _351) begin
        if (_349)
            _1883 <= _2534;
        else
            _1883 <= _244;
    end
    assign _2259 = _1883 == _2534;
    assign _1879 = ~ _1878;
    assign f_rmw_go = _1867 & _1879;
    assign f_pkt_wr0 = f_rmw_go & _2259;
    assign _2257 = ~ f_pkt_wv0;
    assign _2261 = _2257 | f_pkt_wr0;
    assign _2252 = _2209 & _1953;
    assign f_pkt_push0 = _2251 & _2252;
    assign _2262 = f_pkt_push0 & _2261;
    assign f_pkt_acc0 = _2262 & _2288;
    assign _5948 = f_pkt_acc0 ? _3831 : _5946;
    assign _5950 = f_spec_we ? _1226 : _5948;
    assign _245 = _5950;
    always @(posedge _351) begin
        if (_349)
            f_pkt_wv0 <= _1226;
        else
            f_pkt_wv0 <= _245;
    end
    assign _2439 = _2209 & _1953;
    assign _2440 = _2439 & f_pkt_wv0;
    assign _5951 = f_pkt_g0 & _2440;
    assign _5953 = _5951 | _5952;
    assign _5955 = _5953 | _5954;
    assign _5957 = f_spec_we ? _1226 : _5955;
    assign _246 = _5957;
    always @(posedge _351) begin
        if (_349)
            _1867 <= _1226;
        else
            _1867 <= _246;
    end
    assign _2418 = ~ _1867;
    assign _1869 = f_beat < _3567;
    assign f_fetch_rd = f_in_fetch & _1869;
    assign _1871 = f_fetch_rd | f_sweeping;
    assign _1878 = _1871 | f_store_we;
    assign _2417 = ~ _1878;
    assign _2419 = _2417 & _2418;
    assign f_pkt_g0 = _2419 & _2441;
    assign _5958 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5960 = _5920 ? _1226 : _5958;
    assign _5962 = _5935 ? _1226 : _5960;
    assign _247 = _5962;
    always @(posedge _351) begin
        if (_349)
            _2435 <= _1226;
        else
            _2435 <= _247;
    end
    assign _5967 = _2435 ? _3831 : _2430;
    assign _5963 = ~ _1953;
    assign _5964 = _2209 & _5963;
    assign _5965 = _5964 & _3805;
    assign _5969 = _5965 ? _1226 : _5967;
    assign _5920 = _290 == _3549;
    assign _5971 = _5920 ? _1226 : _5969;
    assign _5933 = _290 == _3567;
    assign _5931 = _290 == _3555;
    assign _5934 = _5931 | _5933;
    assign _5935 = _5934 | _2529;
    assign _5973 = _5935 ? _1226 : _5971;
    assign _248 = _5973;
    always @(posedge _351) begin
        if (_349)
            _2430 <= _1226;
        else
            _2430 <= _248;
    end
    assign _5975 = _2430 | _5974;
    assign _249 = _5975;
    assign _2210 = ~ _1953;
    assign _5983 = _288[0:0];
    assign _5984 = ~ _5983;
    assign _5979 = _1495[4:0];
    assign _5981 = _5979 == _3018;
    assign _5976 = _1495[5:5];
    assign _5978 = _5976 == _1226;
    assign _5982 = _5978 & _5981;
    assign _5985 = _5982 & _5984;
    assign _5986 = _5985 ? _1425 : _2208;
    assign _5987 = _4038 ? _5986 : _2208;
    assign _250 = _5987;
    always @(posedge _351) begin
        if (_349)
            _2208 <= _1447;
        else
            _2208 <= _250;
    end
    assign _2209 = _2208[7:7];
    assign _2211 = _2209 & _2210;
    assign _1980 = g_mode_0 == _1438;
    assign _2212 = _1980 & _2211;
    assign _2213 = _2212 & _249;
    assign _2214 = _1949 | _2213;
    assign _2216 = _2214 & _2215;
    assign _2225 = _2216 & _2224;
    assign _3799 = _2225 & _3798;
    assign _3805 = _3799 & _3804;
    assign _3809 = _3805 & _3808;
    assign _3826 = _3809 | _3825;
    assign _3791 = f_a_tx_op == _1439;
    assign _3789 = f_a_tx_op == _1438;
    assign _3792 = _3789 | _3791;
    assign _5988 = f_act_en & _3792;
    assign _5989 = _5988 | _3826;
    assign _251 = _5989;
    assign _5991 = _251 & _5990;
    assign _5994 = _5991 ? _5993 : _4524;
    assign _252 = _5994;
    always @(posedge _351) begin
        if (_349)
            _4524 <= _2856;
        else
            _4524 <= _252;
    end
    always @* begin
        case (_4524)
        0:
            _4734 <= _4547;
        1:
            _4734 <= _4553;
        2:
            _4734 <= _4559;
        3:
            _4734 <= _4565;
        4:
            _4734 <= _4571;
        5:
            _4734 <= _4577;
        6:
            _4734 <= _4583;
        7:
            _4734 <= _4589;
        8:
            _4734 <= _4595;
        9:
            _4734 <= _4601;
        10:
            _4734 <= _4607;
        11:
            _4734 <= _4613;
        12:
            _4734 <= _4619;
        13:
            _4734 <= _4625;
        14:
            _4734 <= _4631;
        15:
            _4734 <= _4637;
        16:
            _4734 <= _4643;
        17:
            _4734 <= _4649;
        18:
            _4734 <= _4655;
        19:
            _4734 <= _4661;
        20:
            _4734 <= _4667;
        21:
            _4734 <= _4673;
        22:
            _4734 <= _4679;
        23:
            _4734 <= _4685;
        24:
            _4734 <= _4691;
        25:
            _4734 <= _4697;
        26:
            _4734 <= _4703;
        27:
            _4734 <= _4709;
        28:
            _4734 <= _4715;
        29:
            _4734 <= _4721;
        30:
            _4734 <= _4727;
        default:
            _4734 <= _4733;
        endcase
    end
    assign _4735 = _4734[7:0];
    assign _4829 = ~ _1557;
    assign _4830 = _1816 & _4829;
    assign _4831 = _4830 ? _166 : _4735;
    assign _253 = _2456;
    assign _3818 = ~ _253;
    assign _3816 = ~ _1557;
    assign _3817 = _1816 & _3816;
    assign _3819 = _3817 ? _3818 : f_tx_empty;
    assign _4833 = _3819 ? _1445 : _4831;
    assign _1943 = g_byte_0[7:1];
    assign _1944 = { _1941,
                     _1943 };
    assign _1923 = g_byte_0[6:0];
    assign _1942 = { _1923,
                     _1941 };
    assign _1945 = _1922 ? _1944 : _1942;
    assign _5999 = _1803 ? _1945 : _5998;
    assign _6000 = _1790 ? _5999 : _5998;
    assign _6001 = _1768 ? _6000 : _5998;
    assign _6002 = _3928 ? _5998 : _6001;
    assign _5995 = g_data_left_0 ? _4834 : g_byte_0;
    assign _5996 = _1767 ? g_byte_0 : _5995;
    assign _5997 = _1840 ? _5996 : g_byte_0;
    assign _5998 = _1832 ? _5997 : g_byte_0;
    assign _6003 = _1754 ? _6002 : _5998;
    assign _254 = _6003;
    always @(posedge _351) begin
        if (_349)
            g_byte_0 <= _1447;
        else
            g_byte_0 <= _254;
    end
    assign _4834 = _3814 ? _4833 : g_byte_0;
    assign _4835 = _4834[0:0];
    assign _4843 = { _4835,
                     _4836,
                     _4837,
                     _4838,
                     _4839,
                     _4840,
                     _4841,
                     _4842 };
    assign _1922 = _1556[5:5];
    assign _4844 = _1922 ? _4834 : _4843;
    assign _4845 = _4844[0:0];
    assign _6011 = g_bitpos_0 + _3549;
    assign _1799 = _1798[5:0];
    assign _1795 = g_cnt_0[5:0];
    assign _1800 = _1795 < _1799;
    assign _1801 = ~ _1800;
    assign _1791 = g_cnt_0[15:6];
    assign _1793 = _1791 == _1238;
    assign _1794 = ~ _1793;
    assign _1802 = _1794 | _1801;
    assign _1803 = _1790 & _1802;
    assign _6012 = _1803 ? _6011 : _6009;
    assign _6013 = _1790 ? _6012 : _6009;
    assign _6014 = _1768 ? _6013 : _6009;
    assign _6015 = _3928 ? _6009 : _6014;
    assign _6005 = g_bitpos_0 + _3549;
    assign _6006 = g_data_left_0 ? _6005 : g_bitpos_0;
    assign _6007 = _1767 ? g_bitpos_0 : _6006;
    assign _6008 = _1840 ? _6007 : g_bitpos_0;
    assign _6009 = _1832 ? _6008 : g_bitpos_0;
    assign _6016 = _1754 ? _6015 : _6009;
    assign _6018 = _3898 ? _1234 : _6016;
    assign _255 = _6018;
    always @(posedge _351) begin
        if (_349)
            g_bitpos_0 <= _1234;
        else
            g_bitpos_0 <= _255;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4853 <= _4845;
        1:
            _4853 <= _4846;
        2:
            _4853 <= _4847;
        3:
            _4853 <= _4848;
        4:
            _4853 <= _4849;
        5:
            _4853 <= _4850;
        6:
            _4853 <= _4851;
        default:
            _4853 <= _4852;
        endcase
    end
    assign _4317 = _1556[7:7];
    assign _6029 = _288[1:1];
    assign _6030 = ~ _6029;
    assign _6025 = _1495[4:0];
    assign _6027 = _6025 == _2928;
    assign _6022 = _1495[5:5];
    assign _6024 = _6022 == _3831;
    assign _6028 = _6024 & _6027;
    assign _6031 = _6028 & _6030;
    assign _6032 = _6031 ? _1425 : _6021;
    assign _6033 = _4038 ? _6032 : _6021;
    assign _256 = _6033;
    always @(posedge _351) begin
        if (_349)
            _6021 <= _1447;
        else
            _6021 <= _256;
    end
    assign _6044 = _288[1:1];
    assign _6045 = ~ _6044;
    assign _6040 = _1495[4:0];
    assign _6042 = _6040 == _2934;
    assign _6037 = _1495[5:5];
    assign _6039 = _6037 == _3831;
    assign _6043 = _6039 & _6042;
    assign _6046 = _6043 & _6045;
    assign _6047 = _6046 ? _1425 : _6036;
    assign _6048 = _4038 ? _6047 : _6036;
    assign _257 = _6048;
    always @(posedge _351) begin
        if (_349)
            _6036 <= _1447;
        else
            _6036 <= _257;
    end
    assign _6059 = _288[1:1];
    assign _6060 = ~ _6059;
    assign _6055 = _1495[4:0];
    assign _6057 = _6055 == _2940;
    assign _6052 = _1495[5:5];
    assign _6054 = _6052 == _3831;
    assign _6058 = _6054 & _6057;
    assign _6061 = _6058 & _6060;
    assign _6062 = _6061 ? _1425 : _6051;
    assign _6063 = _4038 ? _6062 : _6051;
    assign _258 = _6063;
    always @(posedge _351) begin
        if (_349)
            _6051 <= _1447;
        else
            _6051 <= _258;
    end
    assign _6074 = _288[1:1];
    assign _6075 = ~ _6074;
    assign _6070 = _1495[4:0];
    assign _6072 = _6070 == _2946;
    assign _6067 = _1495[5:5];
    assign _6069 = _6067 == _3831;
    assign _6073 = _6069 & _6072;
    assign _6076 = _6073 & _6075;
    assign _6077 = _6076 ? _1425 : _6066;
    assign _6078 = _4038 ? _6077 : _6066;
    assign _259 = _6078;
    always @(posedge _351) begin
        if (_349)
            _6066 <= _1447;
        else
            _6066 <= _259;
    end
    assign _6239 = { _6066,
                     _6051,
                     _6036,
                     _6021 };
    assign _6232 = g_crc_0[30:0];
    assign _6234 = { _6232,
                     _1226 };
    assign _6225 = g_crc_0[31:31];
    assign _6226 = _1941 ^ _6225;
    assign _6228 = _6226 ? _6205 : _1414;
    assign _6222 = g_crc_0[30:0];
    assign _6224 = { _6222,
                     _1226 };
    assign _6229 = _6224 ^ _6228;
    assign _6086 = _288[1:1];
    assign _6087 = ~ _6086;
    assign _6082 = _1495[4:0];
    assign _6084 = _6082 == _2988;
    assign _6079 = _1495[5:5];
    assign _6081 = _6079 == _3831;
    assign _6085 = _6081 & _6084;
    assign _6088 = _6085 & _6087;
    assign _6089 = _6088 ? _1425 : _5016;
    assign _6090 = _4038 ? _6089 : _5016;
    assign _260 = _6090;
    always @(posedge _351) begin
        if (_349)
            _5016 <= _1447;
        else
            _5016 <= _260;
    end
    assign _5017 = _5016[5:0];
    assign _6218 = g_cnt_0[5:0];
    assign _6219 = _6218 < _5017;
    assign _6220 = ~ _6219;
    assign _6213 = g_cnt_0[15:6];
    assign _6215 = _6213 == _1238;
    assign _6216 = ~ _6215;
    assign _6098 = _288[1:1];
    assign _6099 = ~ _6098;
    assign _6094 = _1495[4:0];
    assign _6096 = _6094 == _2898;
    assign _6091 = _1495[5:5];
    assign _6093 = _6091 == _3831;
    assign _6097 = _6093 & _6096;
    assign _6100 = _6097 & _6099;
    assign _6101 = _6100 ? _1425 : _1798;
    assign _6102 = _4038 ? _6101 : _1798;
    assign _261 = _6102;
    always @(posedge _351) begin
        if (_349)
            _1798 <= _1447;
        else
            _1798 <= _261;
    end
    assign _4223 = _1798[6:6];
    assign _6212 = ~ _4223;
    assign _6217 = _6212 | _6216;
    assign _6221 = _6217 | _6220;
    assign _6230 = _6221 ? _6229 : _6211;
    assign _1769 = _1754 & _1768;
    assign _1790 = _1769 & g_data_left_0;
    assign _6231 = _1790 ? _6230 : _6211;
    assign _6113 = _288[1:1];
    assign _6114 = ~ _6113;
    assign _6109 = _1495[4:0];
    assign _6111 = _6109 == _2892;
    assign _6106 = _1495[5:5];
    assign _6108 = _6106 == _3831;
    assign _6112 = _6108 & _6111;
    assign _6115 = _6112 & _6114;
    assign _6116 = _6115 ? _1425 : _6105;
    assign _6117 = _4038 ? _6116 : _6105;
    assign _262 = _6117;
    always @(posedge _351) begin
        if (_349)
            _6105 <= _1447;
        else
            _6105 <= _262;
    end
    assign _6132 = _6105[5:0];
    assign _6127 = g_left_0 - _4336;
    assign _6128 = _4312 ? _6127 : _6125;
    assign _6129 = _1768 ? _6128 : _6125;
    assign _6130 = _3928 ? _6125 : _6129;
    assign _6121 = g_left_0 - _4336;
    assign _6122 = g_data_left_0 ? g_left_0 : _6121;
    assign _6123 = _1767 ? g_left_0 : _6122;
    assign _6124 = _1840 ? _6123 : g_left_0;
    assign _6125 = _1832 ? _6124 : g_left_0;
    assign _6131 = _1754 ? _6130 : _6125;
    assign _6133 = _6119 ? _6132 : _6131;
    assign _6135 = _3898 ? _2778 : _6133;
    assign _263 = _6135;
    always @(posedge _351) begin
        if (_349)
            g_left_0 <= _2778;
        else
            g_left_0 <= _263;
    end
    assign _1838 = g_left_0 == _2778;
    assign _1839 = ~ _1838;
    assign _4310 = ~ g_data_left_0;
    assign _4309 = _1754 & _1768;
    assign _4311 = _4309 & _4310;
    assign _4312 = _4311 & _1839;
    assign _6235 = _4312 ? _6234 : _6231;
    assign _1768 = ~ _1767;
    assign _6236 = _1768 ? _6235 : _6211;
    assign _6237 = _3928 ? _6211 : _6236;
    assign _6146 = _288[1:1];
    assign _6147 = ~ _6146;
    assign _6142 = _1495[4:0];
    assign _6144 = _6142 == _2904;
    assign _6139 = _1495[5:5];
    assign _6141 = _6139 == _3831;
    assign _6145 = _6141 & _6144;
    assign _6148 = _6145 & _6147;
    assign _6149 = _6148 ? _1425 : _6138;
    assign _6150 = _4038 ? _6149 : _6138;
    assign _264 = _6150;
    always @(posedge _351) begin
        if (_349)
            _6138 <= _1447;
        else
            _6138 <= _264;
    end
    assign _6161 = _288[1:1];
    assign _6162 = ~ _6161;
    assign _6157 = _1495[4:0];
    assign _6159 = _6157 == _2910;
    assign _6154 = _1495[5:5];
    assign _6156 = _6154 == _3831;
    assign _6160 = _6156 & _6159;
    assign _6163 = _6160 & _6162;
    assign _6164 = _6163 ? _1425 : _6153;
    assign _6165 = _4038 ? _6164 : _6153;
    assign _265 = _6165;
    always @(posedge _351) begin
        if (_349)
            _6153 <= _1447;
        else
            _6153 <= _265;
    end
    assign _6176 = _288[1:1];
    assign _6177 = ~ _6176;
    assign _6172 = _1495[4:0];
    assign _6174 = _6172 == _2916;
    assign _6169 = _1495[5:5];
    assign _6171 = _6169 == _3831;
    assign _6175 = _6171 & _6174;
    assign _6178 = _6175 & _6177;
    assign _6179 = _6178 ? _1425 : _6168;
    assign _6180 = _4038 ? _6179 : _6168;
    assign _266 = _6180;
    always @(posedge _351) begin
        if (_349)
            _6168 <= _1447;
        else
            _6168 <= _266;
    end
    assign _6191 = _288[1:1];
    assign _6192 = ~ _6191;
    assign _6187 = _1495[4:0];
    assign _6189 = _6187 == _2922;
    assign _6184 = _1495[5:5];
    assign _6186 = _6184 == _3831;
    assign _6190 = _6186 & _6189;
    assign _6193 = _6190 & _6192;
    assign _6194 = _6193 ? _1425 : _6183;
    assign _6195 = _4038 ? _6194 : _6183;
    assign _267 = _6195;
    always @(posedge _351) begin
        if (_349)
            _6183 <= _1447;
        else
            _6183 <= _267;
    end
    assign _6205 = { _6183,
                     _6168,
                     _6153,
                     _6138 };
    assign _6202 = g_crc_0[31:31];
    assign _6203 = _4855 ^ _6202;
    assign _6206 = _6203 ? _6205 : _1414;
    assign _6199 = g_crc_0[30:0];
    assign _6201 = { _6199,
                     _1226 };
    assign _6207 = _6201 ^ _6206;
    assign _6196 = g_crc_0[30:0];
    assign _6198 = { _6196,
                     _1226 };
    assign _6208 = g_data_left_0 ? _6207 : _6198;
    assign _6209 = _1767 ? g_crc_0 : _6208;
    assign _6210 = _1840 ? _6209 : g_crc_0;
    assign _6211 = _1832 ? _6210 : g_crc_0;
    assign _6238 = _1754 ? _6237 : _6211;
    assign _6240 = _3898 ? _6239 : _6238;
    assign _6242 = _3650 ? _1414 : _6240;
    assign _268 = _6242;
    always @(posedge _351) begin
        if (_349)
            g_crc_0 <= _1414;
        else
            g_crc_0 <= _268;
    end
    assign _4316 = g_crc_0[31:31];
    assign _4318 = _4316 ^ _4317;
    assign _4854 = g_data_left_0 ? _4853 : _4318;
    assign _4855 = _1767 ? _3925 : _4854;
    assign _6243 = _1840 ? _4855 : g_last_0;
    assign _6244 = _1832 ? _6243 : g_last_0;
    assign _6246 = _1754 ? _6245 : _6244;
    assign _6248 = _3898 ? _3831 : _6246;
    assign _269 = _6248;
    always @(posedge _351) begin
        if (_349)
            g_last_0 <= vdd;
        else
            g_last_0 <= _269;
    end
    assign _3924 = ~ g_last_0;
    assign _3921 = _1758 == _1438;
    assign _3925 = _3921 ? _3924 : gnd;
    assign _6250 = _1585 == _1438;
    assign _6251 = _6250 ? _1575 : g_prev_0;
    assign _6252 = _1754 ? _6251 : g_prev_0;
    assign _6254 = _3898 ? _3831 : _6252;
    assign _270 = _6254;
    always @(posedge _351) begin
        if (_349)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _270;
    end
    assign _1940 = _1575 == g_prev_0;
    assign _6255 = _1681 ? _1575 : _1936;
    assign _6256 = _1754 ? _1936 : _6255;
    assign _271 = _6256;
    always @(posedge _351) begin
        if (_349)
            _1936 <= _1226;
        else
            _1936 <= _271;
    end
    assign _1932 = ~ _1681;
    assign _6258 = _1681 ? _3831 : _1930;
    assign _6260 = _1754 ? _1226 : _6258;
    assign _6262 = _3898 ? _1226 : _6260;
    assign _272 = _6262;
    always @(posedge _351) begin
        if (_349)
            _1930 <= _1226;
        else
            _1930 <= _272;
    end
    assign _1926 = ~ _1559;
    assign _1927 = _1587 & _1926;
    assign _1931 = _1927 & _1930;
    assign _1933 = _1931 & _1932;
    assign _1937 = _1933 ? _1936 : _1575;
    assign _1925 = _1585 == _1438;
    assign _1941 = _1925 ? _1940 : _1937;
    assign _3926 = _1941 == _3925;
    assign _3927 = ~ _3926;
    assign _3928 = _1767 & _3927;
    assign _6273 = _3928 ? _6268 : _6272;
    assign _6264 = g_cnt_0 + _6734;
    assign _6265 = g_data_left_0 ? _6264 : g_cnt_0;
    assign _6266 = _1767 ? g_cnt_0 : _6265;
    assign _6267 = _1840 ? _6266 : g_cnt_0;
    assign _6268 = _1832 ? _6267 : g_cnt_0;
    assign _6274 = _1754 ? _6273 : _6268;
    assign _6276 = _3898 ? _1338 : _6274;
    assign _273 = _6276;
    always @(posedge _351) begin
        if (_349)
            g_cnt_0 <= _1338;
        else
            g_cnt_0 <= _273;
    end
    assign g_data_left_0 = g_cnt_0 < _1788;
    assign _1833 = _1767 | g_data_left_0;
    assign _1840 = _1833 | _1839;
    assign _6293 = _1840 ? _6292 : g_run_0;
    assign _6294 = _1832 ? _6293 : g_run_0;
    assign _6312 = _1754 ? _6311 : _6294;
    assign _6314 = _3898 ? _1234 : _6312;
    assign _274 = _6314;
    always @(posedge _351) begin
        if (_349)
            g_run_0 <= _1234;
        else
            g_run_0 <= _274;
    end
    assign _1766 = g_run_0 == _1765;
    assign _6322 = _288[1:1];
    assign _6323 = ~ _6322;
    assign _6318 = _1495[4:0];
    assign _6320 = _6318 == _2886;
    assign _6315 = _1495[5:5];
    assign _6317 = _6315 == _3831;
    assign _6321 = _6317 & _6320;
    assign _6324 = _6321 & _6323;
    assign _6325 = _6324 ? _1425 : _1757;
    assign _6326 = _4038 ? _6325 : _1757;
    assign _275 = _6326;
    always @(posedge _351) begin
        if (_349)
            _1757 <= _1447;
        else
            _1757 <= _275;
    end
    assign _1758 = _1757[1:0];
    assign _1760 = _1758 == _2534;
    assign _1761 = ~ _1760;
    assign _1767 = _1761 & _1766;
    assign _3810 = ~ _1767;
    assign _3811 = _3810 & g_data_left_0;
    assign _3814 = _3811 & _3813;
    assign _1750 = ~ _1744;
    assign _1751 = _1747 & _1750;
    always @(posedge _351) begin
        if (_349)
            _1747 <= _1226;
        else
            _1747 <= _1744;
    end
    assign _1748 = ~ _1747;
    assign _1740 = _378[7:7];
    assign _1739 = _378[6:6];
    assign _1738 = _378[5:5];
    assign _1737 = _378[4:4];
    assign _1736 = _378[3:3];
    assign _1735 = _378[2:2];
    assign _1734 = _378[1:1];
    assign _1733 = _378[0:0];
    assign _1732 = _1562[2:0];
    always @* begin
        case (_1732)
        0:
            _1741 <= _1733;
        1:
            _1741 <= _1734;
        2:
            _1741 <= _1735;
        3:
            _1741 <= _1736;
        4:
            _1741 <= _1737;
        5:
            _1741 <= _1738;
        6:
            _1741 <= _1739;
        default:
            _1741 <= _1740;
        endcase
    end
    always @(posedge _351) begin
        if (_349)
            _1744 <= _1226;
        else
            _1744 <= _1741;
    end
    assign _1749 = _1744 & _1748;
    assign _1731 = _1556[2:2];
    assign _1752 = _1731 ? _1751 : _1749;
    assign _1828 = g_ph_0 == _1338;
    assign _1706 = _1681 & _1705;
    assign _1707 = _1706 & g_hoff_0;
    assign _1825 = ~ _1707;
    assign _1824 = ~ _1701;
    assign _1826 = _1824 & _1825;
    assign _1829 = _1826 & _1828;
    assign _1830 = _1590 ? vdd : _1829;
    assign _1831 = _1559 ? _1752 : _1830;
    assign _1822 = ~ _1557;
    assign _1821 = _1553 | _1820;
    assign _1823 = _1821 & _1822;
    assign _1832 = _1823 & _1831;
    assign _3815 = _1832 & _3814;
    assign _3821 = _3815 & _3820;
    assign _6327 = ~ _1557;
    assign _6328 = _1816 & _6327;
    assign _6329 = _6328 & _3821;
    assign _6333 = _6329 ? _1226 : _6331;
    assign _5858 = _290 == _3573;
    assign _6335 = _5858 ? _1226 : _6333;
    assign _5871 = _290 == _3567;
    assign _5869 = _290 == _3579;
    assign _5872 = _5869 | _5871;
    assign _5873 = _5872 | _2529;
    assign _6337 = _5873 ? _1226 : _6335;
    assign _276 = _6337;
    always @(posedge _351) begin
        if (_349)
            _2456 <= _1226;
        else
            _2456 <= _276;
    end
    assign _6339 = _2456 | _6338;
    assign _277 = _6339;
    assign _1817 = ~ _1557;
    assign _6347 = _288[1:1];
    assign _6348 = ~ _6347;
    assign _6343 = _1495[4:0];
    assign _6345 = _6343 == _3018;
    assign _6340 = _1495[5:5];
    assign _6342 = _6340 == _3831;
    assign _6346 = _6342 & _6345;
    assign _6349 = _6346 & _6348;
    assign _6350 = _6349 ? _1425 : _1815;
    assign _6351 = _4038 ? _6350 : _1815;
    assign _278 = _6351;
    always @(posedge _351) begin
        if (_349)
            _1815 <= _1447;
        else
            _1815 <= _278;
    end
    assign _1816 = _1815[7:7];
    assign _1818 = _1816 & _1817;
    assign _1819 = _1584 & _1818;
    assign _1820 = _1819 & _277;
    assign _4898 = _1584 & _1582;
    assign _4897 = _1553 | _775;
    assign _4899 = _4897 | _4898;
    assign _4900 = _4899 | _1820;
    assign _4902 = _4900 & _4901;
    assign _6362 = _4902 ? _6361 : g_ph_0;
    assign _6364 = _3898 ? _1338 : _6362;
    assign _279 = _6364;
    always @(posedge _351) begin
        if (_349)
            g_ph_0 <= _1338;
        else
            g_ph_0 <= _279;
    end
    assign _1702 = g_ph_0 < _1687;
    assign _1632 = _1624[7:7];
    assign _1631 = _1624[6:6];
    assign _1630 = _1624[5:5];
    assign _1629 = _1624[4:4];
    assign _1628 = _1624[3:3];
    assign _1627 = _1624[2:2];
    assign _1626 = _1624[1:1];
    assign _281 = pins_hn;
    always @(posedge _351) begin
        if (_349)
            _1624 <= _1447;
        else
            _1624 <= _281;
    end
    assign _1625 = _1624[0:0];
    always @* begin
        case (_1563)
        0:
            _1633 <= _1625;
        1:
            _1633 <= _1626;
        2:
            _1633 <= _1627;
        3:
            _1633 <= _1628;
        4:
            _1633 <= _1629;
        5:
            _1633 <= _1630;
        6:
            _1633 <= _1631;
        default:
            _1633 <= _1632;
        endcase
    end
    always @(posedge _351) begin
        if (_349)
            _1636 <= _1226;
        else
            _1636 <= _1633;
    end
    assign _1637 = _1636 == _1575;
    assign _1656 = ~ g_hoff_0;
    assign _1657 = _1656 & _1637;
    assign _1705 = _1657 ? _1704 : _1702;
    assign _1696 = _1661[17:0];
    assign _1694 = _1661[18:18];
    assign _1695 = ~ _1694;
    assign _1697 = { _1695,
                     _1696 };
    assign _1692 = _1689[17:0];
    assign _1683 = _1602[15:1];
    assign _1684 = { _1226,
                     _1683 };
    always @(posedge _351) begin
        if (_349)
            _1687 <= _1338;
        else
            _1687 <= _1684;
    end
    assign _1689 = { gnd,
                     _1687,
                     _1438 };
    assign _1690 = _1689[18:18];
    assign _1691 = ~ _1690;
    assign _1693 = { _1691,
                     _1692 };
    assign _1698 = _1693 < _1697;
    assign _6365 = _1698 | _1705;
    assign _6366 = _1681 & _6365;
    assign _6371 = _6366 ? _6370 : _6369;
    assign _6373 = _3898 ? _1226 : _6371;
    assign _282 = _6373;
    always @(posedge _351) begin
        if (_349)
            g_hoff_0 <= _1226;
        else
            g_hoff_0 <= _282;
    end
    assign _1639 = g_hoff_0 & _1638;
    assign _1655 = _1639 ? _1654 : _1653;
    assign _1661 = { _1655,
                     _1660,
                     vdd };
    assign _1662 = _1661[18:18];
    assign _1663 = ~ _1662;
    assign _1665 = { _1663,
                     _1664 };
    assign _1617 = _1614[17:0];
    assign _1610 = { _1234,
                     _1602 };
    assign _6381 = _288[1:1];
    assign _6382 = ~ _6381;
    assign _6377 = _1495[4:0];
    assign _6379 = _6377 == _2856;
    assign _6374 = _1495[5:5];
    assign _6376 = _6374 == _3831;
    assign _6380 = _6376 & _6379;
    assign _6383 = _6380 & _6382;
    assign _6384 = _6383 ? _1425 : _1601;
    assign _6385 = _4038 ? _6384 : _1601;
    assign _283 = _6385;
    always @(posedge _351) begin
        if (_349)
            _1601 <= _1447;
        else
            _1601 <= _283;
    end
    assign _6393 = _288[1:1];
    assign _6394 = ~ _6393;
    assign _6389 = _1495[4:0];
    assign _6391 = _6389 == _2862;
    assign _6386 = _1495[5:5];
    assign _6388 = _6386 == _3831;
    assign _6392 = _6388 & _6391;
    assign _6395 = _6392 & _6394;
    assign _6396 = _6395 ? _1425 : _1598;
    assign _6397 = _4038 ? _6396 : _1598;
    assign _284 = _6397;
    always @(posedge _351) begin
        if (_349)
            _1598 <= _1447;
        else
            _1598 <= _284;
    end
    assign _1602 = { _1598,
                     _1601 };
    assign _1603 = _1602[15:1];
    assign _1604 = { _1226,
                     _1603 };
    assign _1605 = { _1234,
                     _1604 };
    assign _1606 = _1605[16:0];
    assign _1608 = { _1606,
                     _2534 };
    assign _1611 = _1608 - _1610;
    always @(posedge _351) begin
        if (_349)
            _1614 <= _1673;
        else
            _1614 <= _1611;
    end
    assign _1615 = _1614[18:18];
    assign _1616 = ~ _1615;
    assign _1618 = { _1616,
                     _1617 };
    assign _1666 = _1618 < _1665;
    assign _1680 = _1666 & _1679;
    assign _775 = g_mode == _1497;
    assign _1592 = _1553 | _775;
    assign _1591 = _1582 & _1587;
    assign _1593 = _1591 & _1592;
    assign _1681 = _1593 & _1680;
    assign _1699 = _1681 & _1698;
    assign _1701 = _1699 & _1700;
    assign _1727 = _1701 ? _1726 : _1725;
    assign _1585 = _1556[4:3];
    assign _1587 = _1585 == _1439;
    assign _1588 = ~ _1587;
    assign _1589 = _1584 | _1588;
    assign _1581 = ~ _1559;
    always @(posedge _351) begin
        if (_349)
            _1578 <= _1226;
        else
            _1578 <= _1575;
    end
    assign _1571 = _378[7:7];
    assign _1570 = _378[6:6];
    assign _1569 = _378[5:5];
    assign _1568 = _378[4:4];
    assign _1567 = _378[3:3];
    assign _1566 = _378[2:2];
    assign _1565 = _378[1:1];
    assign _1564 = _378[0:0];
    assign _6405 = _288[1:1];
    assign _6406 = ~ _6405;
    assign _6401 = _1495[4:0];
    assign _6403 = _6401 == _2880;
    assign _6398 = _1495[5:5];
    assign _6400 = _6398 == _3831;
    assign _6404 = _6400 & _6403;
    assign _6407 = _6404 & _6406;
    assign _6408 = _6407 ? _1425 : _1562;
    assign _6409 = _4038 ? _6408 : _1562;
    assign _285 = _6409;
    always @(posedge _351) begin
        if (_349)
            _1562 <= _1447;
        else
            _1562 <= _285;
    end
    assign _1563 = _1562[5:3];
    always @* begin
        case (_1563)
        0:
            _1572 <= _1564;
        1:
            _1572 <= _1565;
        2:
            _1572 <= _1566;
        3:
            _1572 <= _1567;
        4:
            _1572 <= _1568;
        5:
            _1572 <= _1569;
        6:
            _1572 <= _1570;
        default:
            _1572 <= _1571;
        endcase
    end
    always @(posedge _351) begin
        if (_349)
            _1575 <= _1226;
        else
            _1575 <= _1572;
    end
    assign _1579 = _1575 ^ _1578;
    assign _1580 = _1557 & _1579;
    assign _1582 = _1580 & _1581;
    assign _1590 = _1582 & _1589;
    assign _1730 = _1590 ? _1729 : _1727;
    assign _1559 = _1556[1:1];
    assign _1753 = _1559 ? _1752 : _1730;
    assign _6417 = _288[1:1];
    assign _6418 = ~ _6417;
    assign _6413 = _1495[4:0];
    assign _6415 = _6413 == _2874;
    assign _6410 = _1495[5:5];
    assign _6412 = _6410 == _3831;
    assign _6416 = _6412 & _6415;
    assign _6419 = _6416 & _6418;
    assign _6420 = _6419 ? _1425 : _1556;
    assign _6421 = _4038 ? _6420 : _1556;
    assign _286 = _6421;
    always @(posedge _351) begin
        if (_349)
            _1556 <= _1447;
        else
            _1556 <= _286;
    end
    assign _1557 = _1556[0:0];
    assign _1553 = g_mode == _1439;
    assign _1558 = _1553 & _1557;
    assign _1754 = _1558 & _1753;
    assign _6483 = _1754 ? _6482 : _6431;
    assign _1811 = _290 == _3579;
    assign _6485 = _1811 ? _2534 : _6483;
    assign _6119 = _290 == _3585;
    assign _6492 = _6119 ? _6491 : _6485;
    assign _3898 = _290 == _3573;
    assign _6499 = _3898 ? _6498 : _6492;
    assign _3649 = _290 == _3567;
    assign _3650 = _3649 | _2529;
    assign _6501 = _3650 ? _2534 : _6499;
    assign _287 = _6501;
    always @(posedge _351) begin
        if (_349)
            g_mode <= _2534;
        else
            g_mode <= _287;
    end
    assign _1584 = g_mode == _1438;
    assign _2452 = _1584 | _1553;
    assign _6502 = { _2452,
                     _2426 };
    assign _288 = _6502;
    assign _6510 = _288[0:0];
    assign _6511 = ~ _6510;
    assign _6506 = _1495[4:0];
    assign _6508 = _6506 == _2874;
    assign _6503 = _1495[5:5];
    assign _6505 = _6503 == _1226;
    assign _6509 = _6505 & _6508;
    assign _6512 = _6509 & _6511;
    assign _6513 = _6512 ? _1425 : _1952;
    assign _4037 = _1409 == _3579;
    assign _4038 = _1408 & _4037;
    assign _6514 = _4038 ? _6513 : _1952;
    assign _289 = _6514;
    always @(posedge _351) begin
        if (_349)
            _1952 <= _1447;
        else
            _1952 <= _289;
    end
    assign _1953 = _1952[0:0];
    assign _3860 = ~ _1953;
    assign _3861 = _1949 & _3860;
    assign _3863 = _3861 & _3862;
    assign _3865 = _3863 & _3864;
    assign _3869 = _3865 & _3868;
    assign _3870 = _3869 & _2146;
    assign _3873 = _3870 & _3872;
    assign _6528 = _3873 ? _2534 : _6526;
    assign _6580 = _2147 ? _6579 : _6528;
    assign _2204 = _290 == _3555;
    assign _6582 = _2204 ? _2534 : _6580;
    assign _5408 = _290 == _3561;
    assign _6589 = _5408 ? _6588 : _6582;
    assign _3859 = _290 == _3549;
    assign _6596 = _3859 ? _6595 : _6589;
    assign _2570 = _861[90:88];
    assign _2569 = _855[90:88];
    assign _2568 = _849[90:88];
    assign _2567 = _374[90:88];
    always @* begin
        case (f_winner)
        0:
            _2571 <= _2567;
        1:
            _2571 <= _2568;
        2:
            _2571 <= _2569;
        default:
            _2571 <= _2570;
        endcase
    end
    assign _2563 = _861[87:87];
    assign _2562 = _855[87:87];
    assign _2561 = _849[87:87];
    assign _2560 = _374[87:87];
    always @* begin
        case (f_winner)
        0:
            _2564 <= _2560;
        1:
            _2564 <= _2561;
        2:
            _2564 <= _2562;
        default:
            _2564 <= _2563;
        endcase
    end
    assign _6515 = ~ _2564;
    assign _6516 = _1355 & _6515;
    assign _6518 = _6516 ? _2571 : _1234;
    assign _290 = _6518;
    assign _3607 = _290 == _3567;
    assign _3608 = _3607 | _2529;
    assign _6598 = _3608 ? _2534 : _6596;
    assign _291 = _6598;
    always @(posedge _351) begin
        if (_349)
            g_mode_0 <= _2534;
        else
            g_mode_0 <= _291;
    end
    assign _1949 = g_mode_0 == _1439;
    assign _1954 = _1949 & _1953;
    assign _2147 = _1954 & _2146;
    assign _2162 = _2147 & _2161;
    assign _2183 = _2162 & g_data_left;
    assign _2196 = _2183 & _2195;
    assign _2202 = _2196 & _2201;
    assign _2251 = _2202 | _2250;
    assign _3600 = _2251 & _3599;
    assign _4508 = _3600 | _3643;
    assign _6601 = _1425[5:0];
    assign _6600 = _3755 == _2404;
    assign _6602 = _6600 ? _6601 : _1358;
    assign _6603 = _3753 ? _6602 : _1358;
    assign _292 = _6603;
    always @(posedge _351) begin
        if (_349)
            _1358 <= _2778;
        else
            _1358 <= _292;
    end
    assign _3601 = _1358[3:3];
    assign _4509 = _3601 & _4508;
    assign _293 = _4509;
    assign _4538 = _293 | _4537;
    assign _4540 = _4538 & _4539;
    assign _6604 = _4540 ^ _5991;
    assign _6610 = _6604 ? _6609 : _294;
    always @(posedge _351) begin
        if (_349)
            _6613 <= _2778;
        else
            _6613 <= _6610;
    end
    assign _294 = _6613;
    assign f_tx_empty = _294 == _2778;
    assign _6620 = ~ f_tx_empty;
    assign _6622 = _6620 & f_tx_head_mark;
    assign _6617 = f_a_tx_op == _1439;
    assign _3786 = _465[28:27];
    assign _861 = _373[511:400];
    assign _3784 = _861[95:94];
    assign _855 = _373[399:288];
    assign _3783 = _855[95:94];
    assign _3782 = _849[95:94];
    assign _3781 = _374[95:94];
    always @* begin
        case (f_winner)
        0:
            _3785 <= _3781;
        1:
            _3785 <= _3782;
        2:
            _3785 <= _3783;
        default:
            _3785 <= _3784;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3786 : _3785;
    assign _6615 = f_a_tx_op == _1438;
    assign _6618 = _6615 | _6617;
    assign _6619 = f_act_en & _6618;
    assign _6623 = _6619 ? _6622 : f_tx_last;
    assign _295 = _6623;
    always @(posedge _351) begin
        if (_349)
            f_tx_last <= _1226;
        else
            f_tx_last <= _295;
    end
    assign _969 = _849[62:62];
    assign _968 = _966 == _2409;
    assign _970 = _968 & _969;
    assign _971 = _970 & f_tx_last;
    assign _972 = ~ _971;
    assign _966 = _849[61:58];
    always @* begin
        case (_966)
        0:
            _973 <= _972;
        1:
            _973 <= _723;
        2:
            _973 <= _727;
        3:
            _973 <= _731;
        4:
            _973 <= f_tx_empty;
        5:
            _973 <= _735;
        6:
            _973 <= f_flag6;
        7:
            _973 <= _756;
        8:
            _973 <= _761;
        9:
            _973 <= _764;
        10:
            _973 <= _767;
        11:
            _973 <= _770;
        12:
            _973 <= _775;
        13:
            _973 <= _778;
        14:
            _973 <= _781;
        default:
            _973 <= _784;
        endcase
    end
    assign _974 = _973 ^ _969;
    assign _961 = _849[57:42];
    assign _963 = _961 == _1223;
    assign _952 = _898[57:42];
    assign _953 = { gnd,
                    _952 };
    assign _954 = _953 + _941;
    always @(posedge _351) begin
        if (_349)
            _957 <= _1293;
        else
            _957 <= _954;
    end
    assign _958 = _957 < _897;
    assign _959 = ~ _958;
    assign _948 = _849[41:26];
    assign _950 = _948 == _1338;
    assign _941 = { _1277,
                    _940 };
    assign _899 = _898[41:26];
    assign _900 = { gnd,
                    _899 };
    assign _942 = _900 + _941;
    always @(posedge _351) begin
        if (_349)
            _945 <= _1293;
        else
            _945 <= _942;
    end
    assign _897 = { gnd,
                    _894 };
    assign _946 = _897 < _945;
    assign _947 = ~ _946;
    assign _951 = _947 | _950;
    assign _960 = _951 & _959;
    assign _6644 = { _1241,
                     _6643 };
    assign _6638 = _415 + _6734;
    assign _6634 = _415 == _1223;
    assign _6635 = ~ _6634;
    assign _6636 = f_tick & _6635;
    assign _6639 = _6636 ? _6638 : _415;
    assign _6631 = f_a_rst[2:2];
    assign _6632 = f_act_en & _6631;
    assign _6645 = _6632 ? _6644 : _6639;
    assign _6647 = _2526 ? _1338 : _6645;
    assign _296 = _6647;
    always @(posedge _351) begin
        if (_349)
            _415 <= _1338;
        else
            _415 <= _296;
    end
    assign _1202 = _1172[0:0];
    assign _1204 = _1202 ? _676 : _1234;
    assign _1199 = _1172[1:1];
    assign _1201 = _1199 ? _650 : _1234;
    assign _1205 = _1201 < _1204;
    assign _1206 = _1205 ? _1204 : _1201;
    assign _1194 = _1172[2:2];
    assign _1196 = _1194 ? _622 : _1234;
    assign _1191 = _1172[3:3];
    assign _1193 = _1191 ? _596 : _1234;
    assign _1197 = _1193 < _1196;
    assign _1198 = _1197 ? _1196 : _1193;
    assign _1207 = _1198 < _1206;
    assign _1208 = _1207 ? _1206 : _1198;
    assign _1184 = _1172[4:4];
    assign _1186 = _1184 ? _566 : _1234;
    assign _1181 = _1172[5:5];
    assign _1183 = _1181 ? _540 : _1234;
    assign _1187 = _1183 < _1186;
    assign _1188 = _1187 ? _1186 : _1183;
    assign _1176 = _1172[6:6];
    assign _1178 = _1176 ? _512 : _1234;
    assign _1171 = _442[511:400];
    assign _1172 = _1171[23:16];
    assign _1173 = _1172[7:7];
    assign _1175 = _1173 ? _486 : _1234;
    assign _1179 = _1175 < _1178;
    assign _1180 = _1179 ? _1178 : _1175;
    assign _1189 = _1180 < _1188;
    assign _1190 = _1189 ? _1188 : _1180;
    assign _1209 = _1190 < _1208;
    assign _1210 = _1209 ? _1208 : _1190;
    always @(posedge _351) begin
        if (_349)
            f_adjage3 <= _1234;
        else
            f_adjage3 <= _1210;
    end
    assign _1075 = _1045[0:0];
    assign _1077 = _1075 ? _676 : _1234;
    assign _1072 = _1045[1:1];
    assign _1074 = _1072 ? _650 : _1234;
    assign _1078 = _1074 < _1077;
    assign _1079 = _1078 ? _1077 : _1074;
    assign _1067 = _1045[2:2];
    assign _1069 = _1067 ? _622 : _1234;
    assign _1064 = _1045[3:3];
    assign _1066 = _1064 ? _596 : _1234;
    assign _1070 = _1066 < _1069;
    assign _1071 = _1070 ? _1069 : _1066;
    assign _1080 = _1071 < _1079;
    assign _1081 = _1080 ? _1079 : _1071;
    assign _1057 = _1045[4:4];
    assign _1059 = _1057 ? _566 : _1234;
    assign _1054 = _1045[5:5];
    assign _1056 = _1054 ? _540 : _1234;
    assign _1060 = _1056 < _1059;
    assign _1061 = _1060 ? _1059 : _1056;
    assign _1049 = _1045[6:6];
    assign _1051 = _1049 ? _512 : _1234;
    assign _1041 = _442[399:288];
    assign _1045 = _1041[23:16];
    assign _1046 = _1045[7:7];
    assign _1048 = _1046 ? _486 : _1234;
    assign _1052 = _1048 < _1051;
    assign _1053 = _1052 ? _1051 : _1048;
    assign _1062 = _1053 < _1061;
    assign _1063 = _1062 ? _1061 : _1053;
    assign _1082 = _1063 < _1081;
    assign _1083 = _1082 ? _1081 : _1063;
    always @(posedge _351) begin
        if (_349)
            f_adjage2 <= _1234;
        else
            f_adjage2 <= _1083;
    end
    assign _932 = _902[0:0];
    assign _934 = _932 ? _676 : _1234;
    assign _929 = _902[1:1];
    assign _931 = _929 ? _650 : _1234;
    assign _935 = _931 < _934;
    assign _936 = _935 ? _934 : _931;
    assign _924 = _902[2:2];
    assign _926 = _924 ? _622 : _1234;
    assign _921 = _902[3:3];
    assign _923 = _921 ? _596 : _1234;
    assign _927 = _923 < _926;
    assign _928 = _927 ? _926 : _923;
    assign _937 = _928 < _936;
    assign _938 = _937 ? _936 : _928;
    assign _914 = _902[4:4];
    assign _916 = _914 ? _566 : _1234;
    assign _911 = _902[5:5];
    assign _913 = _911 ? _540 : _1234;
    assign _917 = _913 < _916;
    assign _918 = _917 ? _916 : _913;
    assign _906 = _902[6:6];
    assign _908 = _906 ? _512 : _1234;
    assign _898 = _442[287:176];
    assign _902 = _898[23:16];
    assign _903 = _902[7:7];
    assign _905 = _903 ? _486 : _1234;
    assign _909 = _905 < _908;
    assign _910 = _909 ? _908 : _905;
    assign _919 = _910 < _918;
    assign _920 = _919 ? _918 : _910;
    assign _939 = _920 < _938;
    assign _940 = _939 ? _938 : _920;
    always @(posedge _351) begin
        if (_349)
            f_adjage1 <= _1234;
        else
            f_adjage1 <= _940;
    end
    assign _674 = { _2534,
                    f_tick };
    assign _671 = f_tage0 + _3549;
    assign _6649 = _358 == _1439;
    assign _6651 = _6649 ? _1234 : f_tage0;
    assign _6648 = _358 == _1438;
    assign _6652 = _6648 ? _675 : _6651;
    assign _297 = _6652;
    always @(posedge _351) begin
        if (_349)
            f_tage0 <= _1234;
        else
            f_tage0 <= _297;
    end
    assign _666 = f_tage0 == _3585;
    assign _667 = ~ _666;
    assign _661 = f_changed[0:0];
    assign _668 = _661 & _667;
    assign _669 = _668 & f_tick;
    assign _672 = _669 ? _671 : f_tage0;
    assign _658 = f_changed[0:0];
    assign _659 = ~ _658;
    assign _657 = f_chg_now[0:0];
    assign _660 = _657 & _659;
    assign _675 = _660 ? _674 : _672;
    assign _654 = f_changed_all[0:0];
    assign _655 = f_in_fetch & _654;
    assign _676 = _655 ? _675 : _1234;
    assign _652 = _447[0:0];
    assign _677 = _652 ? _676 : _1234;
    assign _648 = { _2534,
                    f_tick };
    assign _645 = f_tage1 + _3549;
    assign _6654 = _358 == _1439;
    assign _6656 = _6654 ? _1234 : f_tage1;
    assign _6653 = _358 == _1438;
    assign _6657 = _6653 ? _649 : _6656;
    assign _298 = _6657;
    always @(posedge _351) begin
        if (_349)
            f_tage1 <= _1234;
        else
            f_tage1 <= _298;
    end
    assign _640 = f_tage1 == _3585;
    assign _641 = ~ _640;
    assign _635 = f_changed[1:1];
    assign _642 = _635 & _641;
    assign _643 = _642 & f_tick;
    assign _646 = _643 ? _645 : f_tage1;
    assign _632 = f_changed[1:1];
    assign _633 = ~ _632;
    assign _631 = f_chg_now[1:1];
    assign _634 = _631 & _633;
    assign _649 = _634 ? _648 : _646;
    assign _628 = f_changed_all[1:1];
    assign _629 = f_in_fetch & _628;
    assign _650 = _629 ? _649 : _1234;
    assign _626 = _447[1:1];
    assign _651 = _626 ? _650 : _1234;
    assign _678 = _651 < _677;
    assign _679 = _678 ? _677 : _651;
    assign _620 = { _2534,
                    f_tick };
    assign _617 = f_tage2 + _3549;
    assign _6659 = _358 == _1439;
    assign _6661 = _6659 ? _1234 : f_tage2;
    assign _6658 = _358 == _1438;
    assign _6662 = _6658 ? _621 : _6661;
    assign _299 = _6662;
    always @(posedge _351) begin
        if (_349)
            f_tage2 <= _1234;
        else
            f_tage2 <= _299;
    end
    assign _612 = f_tage2 == _3585;
    assign _613 = ~ _612;
    assign _607 = f_changed[2:2];
    assign _614 = _607 & _613;
    assign _615 = _614 & f_tick;
    assign _618 = _615 ? _617 : f_tage2;
    assign _604 = f_changed[2:2];
    assign _605 = ~ _604;
    assign _603 = f_chg_now[2:2];
    assign _606 = _603 & _605;
    assign _621 = _606 ? _620 : _618;
    assign _600 = f_changed_all[2:2];
    assign _601 = f_in_fetch & _600;
    assign _622 = _601 ? _621 : _1234;
    assign _598 = _447[2:2];
    assign _623 = _598 ? _622 : _1234;
    assign _594 = { _2534,
                    f_tick };
    assign _591 = f_tage3 + _3549;
    assign _6664 = _358 == _1439;
    assign _6666 = _6664 ? _1234 : f_tage3;
    assign _6663 = _358 == _1438;
    assign _6667 = _6663 ? _595 : _6666;
    assign _300 = _6667;
    always @(posedge _351) begin
        if (_349)
            f_tage3 <= _1234;
        else
            f_tage3 <= _300;
    end
    assign _586 = f_tage3 == _3585;
    assign _587 = ~ _586;
    assign _581 = f_changed[3:3];
    assign _588 = _581 & _587;
    assign _589 = _588 & f_tick;
    assign _592 = _589 ? _591 : f_tage3;
    assign _578 = f_changed[3:3];
    assign _579 = ~ _578;
    assign _577 = f_chg_now[3:3];
    assign _580 = _577 & _579;
    assign _595 = _580 ? _594 : _592;
    assign _574 = f_changed_all[3:3];
    assign _575 = f_in_fetch & _574;
    assign _596 = _575 ? _595 : _1234;
    assign _572 = _447[3:3];
    assign _597 = _572 ? _596 : _1234;
    assign _624 = _597 < _623;
    assign _625 = _624 ? _623 : _597;
    assign _680 = _625 < _679;
    assign _681 = _680 ? _679 : _625;
    assign _564 = { _2534,
                    f_tick };
    assign _561 = f_tage4 + _3549;
    assign _6669 = _358 == _1439;
    assign _6671 = _6669 ? _1234 : f_tage4;
    assign _6668 = _358 == _1438;
    assign _6672 = _6668 ? _565 : _6671;
    assign _301 = _6672;
    always @(posedge _351) begin
        if (_349)
            f_tage4 <= _1234;
        else
            f_tage4 <= _301;
    end
    assign _556 = f_tage4 == _3585;
    assign _557 = ~ _556;
    assign _551 = f_changed[4:4];
    assign _558 = _551 & _557;
    assign _559 = _558 & f_tick;
    assign _562 = _559 ? _561 : f_tage4;
    assign _548 = f_changed[4:4];
    assign _549 = ~ _548;
    assign _547 = f_chg_now[4:4];
    assign _550 = _547 & _549;
    assign _565 = _550 ? _564 : _562;
    assign _544 = f_changed_all[4:4];
    assign _545 = f_in_fetch & _544;
    assign _566 = _545 ? _565 : _1234;
    assign _542 = _447[4:4];
    assign _567 = _542 ? _566 : _1234;
    assign _538 = { _2534,
                    f_tick };
    assign _535 = f_tage5 + _3549;
    assign _6674 = _358 == _1439;
    assign _6676 = _6674 ? _1234 : f_tage5;
    assign _6673 = _358 == _1438;
    assign _6677 = _6673 ? _539 : _6676;
    assign _302 = _6677;
    always @(posedge _351) begin
        if (_349)
            f_tage5 <= _1234;
        else
            f_tage5 <= _302;
    end
    assign _530 = f_tage5 == _3585;
    assign _531 = ~ _530;
    assign _525 = f_changed[5:5];
    assign _532 = _525 & _531;
    assign _533 = _532 & f_tick;
    assign _536 = _533 ? _535 : f_tage5;
    assign _522 = f_changed[5:5];
    assign _523 = ~ _522;
    assign _521 = f_chg_now[5:5];
    assign _524 = _521 & _523;
    assign _539 = _524 ? _538 : _536;
    assign _518 = f_changed_all[5:5];
    assign _519 = f_in_fetch & _518;
    assign _540 = _519 ? _539 : _1234;
    assign _516 = _447[5:5];
    assign _541 = _516 ? _540 : _1234;
    assign _568 = _541 < _567;
    assign _569 = _568 ? _567 : _541;
    assign _510 = { _2534,
                    f_tick };
    assign _507 = f_tage6 + _3549;
    assign _6679 = _358 == _1439;
    assign _6681 = _6679 ? _1234 : f_tage6;
    assign _6678 = _358 == _1438;
    assign _6682 = _6678 ? _511 : _6681;
    assign _303 = _6682;
    always @(posedge _351) begin
        if (_349)
            f_tage6 <= _1234;
        else
            f_tage6 <= _303;
    end
    assign _502 = f_tage6 == _3585;
    assign _503 = ~ _502;
    assign _497 = f_changed[6:6];
    assign _504 = _497 & _503;
    assign _505 = _504 & f_tick;
    assign _508 = _505 ? _507 : f_tage6;
    assign _494 = f_changed[6:6];
    assign _495 = ~ _494;
    assign _493 = f_chg_now[6:6];
    assign _496 = _493 & _495;
    assign _511 = _496 ? _510 : _508;
    assign _490 = f_changed_all[6:6];
    assign _491 = f_in_fetch & _490;
    assign _512 = _491 ? _511 : _1234;
    assign _488 = _447[6:6];
    assign _513 = _488 ? _512 : _1234;
    assign _484 = { _2534,
                    f_tick };
    assign _481 = f_tage7 + _3549;
    assign _6684 = _358 == _1439;
    assign _6686 = _6684 ? _1234 : f_tage7;
    assign _6683 = _358 == _1438;
    assign _6687 = _6683 ? _485 : _6686;
    assign _304 = _6687;
    always @(posedge _351) begin
        if (_349)
            f_tage7 <= _1234;
        else
            f_tage7 <= _304;
    end
    assign _462 = f_tage7 == _3585;
    assign _463 = ~ _462;
    assign _457 = f_changed[7:7];
    assign _464 = _457 & _463;
    assign _479 = _464 & f_tick;
    assign _482 = _479 ? _481 : f_tage7;
    assign _454 = f_changed[7:7];
    assign _455 = ~ _454;
    assign _453 = f_chg_now[7:7];
    assign _456 = _453 & _455;
    assign _485 = _456 ? _484 : _482;
    assign _450 = f_changed_all[7:7];
    assign _451 = f_in_fetch & _450;
    assign _486 = _451 ? _485 : _1234;
    assign _6690 = f_beat == _3549;
    assign _6691 = _6690 ? _324 : _372;
    assign _6688 = _358 == _1438;
    assign _6692 = _6688 ? _6691 : _372;
    assign _305 = _6692;
    always @(posedge _351) begin
        if (_349)
            _372 <= _1513;
        else
            _372 <= _305;
    end
    assign _439 = f_beat == _3549;
    assign _440 = f_in_fetch & _439;
    assign _441 = _440 ? _324 : _372;
    assign _6695 = f_beat == _3555;
    assign _6696 = _6695 ? _324 : _369;
    assign _6693 = _358 == _1438;
    assign _6697 = _6693 ? _6696 : _369;
    assign _306 = _6697;
    always @(posedge _351) begin
        if (_349)
            _369 <= _1513;
        else
            _369 <= _306;
    end
    assign _435 = f_beat == _3555;
    assign _436 = f_in_fetch & _435;
    assign _437 = _436 ? _324 : _369;
    assign _6700 = f_beat == _3561;
    assign _6701 = _6700 ? _324 : _366;
    assign _6698 = _358 == _1438;
    assign _6702 = _6698 ? _6701 : _366;
    assign _307 = _6702;
    always @(posedge _351) begin
        if (_349)
            _366 <= _1513;
        else
            _366 <= _307;
    end
    assign _431 = f_beat == _3561;
    assign _432 = f_in_fetch & _431;
    assign _433 = _432 ? _324 : _366;
    assign _427 = f_beat == _3567;
    assign _428 = f_in_fetch & _427;
    assign _429 = _428 ? _324 : _363;
    assign _442 = { _429,
                    _433,
                    _437,
                    _441 };
    assign _443 = _442[175:64];
    assign _447 = _443[23:16];
    assign _448 = _447[7:7];
    assign _487 = _448 ? _486 : _1234;
    assign _514 = _487 < _513;
    assign _515 = _514 ? _513 : _487;
    assign _570 = _515 < _569;
    assign _571 = _570 ? _569 : _515;
    assign _682 = _571 < _681;
    assign _683 = _682 ? _681 : _571;
    always @(posedge _351) begin
        if (_349)
            f_adjage0 <= _1234;
        else
            f_adjage0 <= _683;
    end
    always @* begin
        case (f_winner)
        0:
            _6641 <= f_adjage0;
        1:
            _6641 <= f_adjage1;
        2:
            _6641 <= f_adjage2;
        default:
            _6641 <= f_adjage3;
        endcase
    end
    assign _6643 = f_entry_now ? _1234 : _6641;
    assign _6717 = { _1241,
                     _6643 };
    assign _6714 = _412 + _6734;
    assign _6710 = _412 == _1223;
    assign _6711 = ~ _6710;
    assign _476 = 9'b111111111;
    assign _477 = _469 == _476;
    assign _474 = 6'b111111;
    assign _473 = _469[5:0];
    assign _475 = _473 == _474;
    assign _6703 = 9'b000000001;
    assign _6704 = _469 + _6703;
    assign _6706 = _2526 ? _4729 : _6704;
    assign _308 = _6706;
    always @(posedge _351) begin
        if (_349)
            _469 <= _4729;
        else
            _469 <= _308;
    end
    assign _470 = _469[2:0];
    assign _472 = _470 == _3585;
    assign _466 = _465[63:62];
    always @* begin
        case (_466)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _472;
        2:
            f_tick <= _475;
        default:
            f_tick <= _477;
        endcase
    end
    assign _6712 = f_tick & _6711;
    assign _6715 = _6712 ? _6714 : _412;
    assign _6707 = f_a_rst[1:1];
    assign _6708 = f_act_en & _6707;
    assign _6718 = _6708 ? _6717 : _6715;
    assign _6720 = _2526 ? _1338 : _6718;
    assign _309 = _6720;
    always @(posedge _351) begin
        if (_349)
            _412 <= _1338;
        else
            _412 <= _309;
    end
    assign _893 = _849[25:24];
    always @* begin
        case (_893)
        0:
            _894 <= f_clk0;
        1:
            _894 <= _412;
        2:
            _894 <= _415;
        default:
            _894 <= _415;
        endcase
    end
    assign _896 = _894 == _1223;
    assign _964 = _896 ? _963 : _960;
    always @(posedge _351) begin
        if (_349)
            _397 <= _1447;
        else
            _397 <= _381;
    end
    assign f_chg_now = _381 ^ _397;
    assign _6722 = _358 == _1439;
    assign _6724 = _6722 ? _1447 : f_changed;
    assign _6721 = _358 == _1438;
    assign _6725 = _6721 ? f_changed_all : _6724;
    assign _6727 = _2526 ? _1447 : _6725;
    assign _310 = _6727;
    always @(posedge _351) begin
        if (_349)
            f_changed <= _1447;
        else
            f_changed <= _310;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _887 = f_changed_all & f_chgmask1;
    assign _889 = _887 == _1447;
    assign _890 = ~ _889;
    assign f_chgmask1 = _849[23:16];
    assign _886 = f_chgmask1 == _1447;
    assign _891 = _886 | _890;
    assign _880 = _849[7:0];
    assign _878 = _849[15:8];
    assign _312 = pins_in;
    always @(posedge _351) begin
        if (_349)
            _378 <= _1447;
        else
            _378 <= _312;
    end
    always @(posedge _351) begin
        if (_349)
            _381 <= _1447;
        else
            _381 <= _378;
    end
    assign _879 = _381 ^ _878;
    assign _881 = _879 & _880;
    assign _883 = _881 == _1447;
    assign _849 = _373[287:176];
    assign f_valid1 = _849[111:111];
    assign _884 = f_valid1 & _883;
    assign _892 = _884 & _891;
    assign _965 = _892 & _964;
    assign _975 = _965 & _974;
    assign _1014 = _975 & _1013;
    assign _1015 = f_in_eval & _1014;
    assign _1019 = _1015 & _1018;
    assign f_fire1 = _1019 & _876;
    assign _1168 = f_fire1 ? _1438 : _1166;
    assign f_winner = f_fire0 ? _2534 : _1168;
    always @* begin
        case (f_winner)
        0:
            _6628 <= _6624;
        1:
            _6628 <= _6625;
        2:
            _6628 <= _6626;
        default:
            _6628 <= _6627;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6629 : _6628;
    assign _6728 = f_a_rst[0:0];
    assign _2531 = f_beat == _3567;
    assign f_in_fetch = _358 == _1438;
    assign f_entry_now = f_in_fetch & _2531;
    assign f_act_en = f_entry_now | _1355;
    assign _6729 = f_act_en & _6728;
    assign _6739 = _6729 ? _6738 : _6736;
    assign _6741 = _2526 ? _1338 : _6739;
    assign _313 = _6741;
    always @(posedge _351) begin
        if (_349)
            f_clk0 <= _1338;
        else
            f_clk0 <= _313;
    end
    assign _2742 = _465[33:32];
    always @* begin
        case (_2742)
        0:
            _2743 <= f_clk0;
        1:
            _2743 <= _412;
        2:
            _2743 <= _415;
        default:
            _2743 <= _415;
        endcase
    end
    assign _2741 = _465[49:34];
    assign _2744 = _2741 < _2743;
    assign _465 = _373[63:0];
    assign _2739 = _465[31:31];
    assign _2737 = ~ _1355;
    assign _2738 = f_in_eval & _2737;
    assign _2740 = _2738 & _2739;
    assign _2745 = _2740 & _2744;
    assign _2750 = _2745 & _2749;
    assign _2772 = _2750 | f_unexp_now;
    assign f_viol_now = _2772 | f_amb_now;
    assign _6747 = f_viol_now ? _6746 : f_beat;
    assign _6750 = _1355 ? _6749 : _6747;
    assign _6743 = _358 == _1439;
    assign _6751 = _6743 ? _6750 : f_beat;
    assign _6742 = _358 == _1438;
    assign _6754 = _6742 ? _6753 : _6751;
    assign _6756 = _2526 ? _1234 : _6754;
    assign _314 = _6756;
    always @(posedge _351) begin
        if (_349)
            f_beat <= _1234;
        else
            f_beat <= _314;
    end
    assign _6759 = f_beat == _3567;
    assign _6760 = _6759 ? _324 : _363;
    assign _6757 = _358 == _1438;
    assign _6761 = _6757 ? _6760 : _363;
    assign _315 = _6761;
    always @(posedge _351) begin
        if (_349)
            _363 <= _1513;
        else
            _363 <= _315;
    end
    assign _373 = { _363,
                    _366,
                    _369,
                    _372 };
    assign _374 = _373[175:64];
    assign f_valid0 = _374[111:111];
    assign _388 = f_valid0 & _387;
    assign _405 = _388 & _404;
    assign _708 = _405 & _707;
    assign _787 = _708 & _786;
    assign _834 = _787 & _833;
    assign f_in_eval = _358 == _1439;
    assign _835 = f_in_eval & _834;
    assign _844 = _835 & _843;
    assign f_fire0 = _844 & _876;
    assign _1254 = f_fire0 | f_fire1;
    assign _1255 = _1254 | f_fire2;
    assign _1355 = _1255 | f_fire3;
    assign _7025 = _1355 ? _7024 : _7022;
    assign _7010 = _358 == _1497;
    assign _7012 = _7010 ? _2534 : _358;
    assign _7008 = _358 == _1439;
    assign _7026 = _7008 ? _7025 : _7012;
    assign _7007 = _358 == _1438;
    assign _7029 = _7007 ? _7028 : _7026;
    assign _6764 = _1425[1:1];
    assign _6763 = _3755 == _2409;
    assign _6765 = _6763 ? _6764 : _1226;
    assign _6766 = _3753 ? _6765 : _1226;
    assign _316 = _6766;
    always @(posedge _351) begin
        if (_349)
            _2529 <= _1226;
        else
            _2529 <= _316;
    end
    assign _7031 = _2529 ? _2534 : _7029;
    assign _6769 = _1425[5:0];
    assign _6768 = _3755 == _2394;
    assign _6770 = _6768 ? _6769 : _2522;
    assign _6771 = _3753 ? _6770 : _2522;
    assign _317 = _6771;
    always @(posedge _351) begin
        if (_349)
            _2522 <= _2778;
        else
            _2522 <= _317;
    end
    assign _2523 = { gnd,
                     _2522 };
    assign _2524 = _2523 < _1537;
    assign _6774 = _1425[5:0];
    assign _6773 = _3755 == _2399;
    assign _6775 = _6773 ? _6774 : _2517;
    assign _6776 = _3753 ? _6775 : _2517;
    assign _318 = _6776;
    always @(posedge _351) begin
        if (_349)
            _2517 <= _2778;
        else
            _2517 <= _318;
    end
    assign gnd = 1'b0;
    assign _2518 = { gnd,
                     _2517 };
    assign _2519 = _2518 < _1537;
    assign _2525 = _2519 & _2524;
    assign _6783 = _6782 ? _1425 : _6779;
    assign _6784 = _3842 ? _6783 : _6779;
    assign _319 = _6784;
    always @(posedge _351) begin
        if (_349)
            _6779 <= _1447;
        else
            _6779 <= _319;
    end
    assign _6791 = _6790 ? _1425 : _6787;
    assign _6792 = _3842 ? _6791 : _6787;
    assign _320 = _6792;
    always @(posedge _351) begin
        if (_349)
            _6787 <= _1447;
        else
            _6787 <= _320;
    end
    assign _6799 = _6798 ? _1425 : _6795;
    assign _6800 = _3842 ? _6799 : _6795;
    assign _321 = _6800;
    always @(posedge _351) begin
        if (_349)
            _6795 <= _1447;
        else
            _6795 <= _321;
    end
    assign _6807 = _6806 ? _1425 : _6803;
    assign _6808 = _3842 ? _6807 : _6803;
    assign _322 = _6808;
    always @(posedge _351) begin
        if (_349)
            _6803 <= _1447;
        else
            _6803 <= _322;
    end
    assign _6996 = { _6803,
                     _6795,
                     _6787,
                     _6779 };
    assign _6994 = 32'b11111111111111111111111111111111;
    assign _6923 = 32'b11101101101110001000001100100000;
    assign _6921 = _6915[31:1];
    assign _6922 = { _1226,
                     _6921 };
    assign _6924 = _6922 ^ _6923;
    assign _6918 = _6915[31:1];
    assign _6919 = { _1226,
                     _6918 };
    assign _6911 = _6905[31:1];
    assign _6912 = { _1226,
                     _6911 };
    assign _6914 = _6912 ^ _6923;
    assign _6908 = _6905[31:1];
    assign _6909 = { _1226,
                     _6908 };
    assign _6901 = _6895[31:1];
    assign _6902 = { _1226,
                     _6901 };
    assign _6904 = _6902 ^ _6923;
    assign _6898 = _6895[31:1];
    assign _6899 = { _1226,
                     _6898 };
    assign _6891 = _6885[31:1];
    assign _6892 = { _1226,
                     _6891 };
    assign _6894 = _6892 ^ _6923;
    assign _6888 = _6885[31:1];
    assign _6889 = { _1226,
                     _6888 };
    assign _6881 = _6875[31:1];
    assign _6882 = { _1226,
                     _6881 };
    assign _6884 = _6882 ^ _6923;
    assign _6878 = _6875[31:1];
    assign _6879 = { _1226,
                     _6878 };
    assign _6871 = _6865[31:1];
    assign _6872 = { _1226,
                     _6871 };
    assign _6874 = _6872 ^ _6923;
    assign _6868 = _6865[31:1];
    assign _6869 = { _1226,
                     _6868 };
    assign _6861 = _6855[31:1];
    assign _6862 = { _1226,
                     _6861 };
    assign _6864 = _6862 ^ _6923;
    assign _6858 = _6855[31:1];
    assign _6859 = { _1226,
                     _6858 };
    assign _6851 = _6845[31:1];
    assign _6852 = { _1226,
                     _6851 };
    assign _6854 = _6852 ^ _6923;
    assign _6848 = _6845[31:1];
    assign _6849 = { _1226,
                     _6848 };
    assign _6842 = _324[127:120];
    assign _6841 = _324[119:112];
    assign _6840 = _324[111:104];
    assign _6839 = _324[103:96];
    assign _6838 = _324[95:88];
    assign _6837 = _324[87:80];
    assign _6836 = _324[79:72];
    assign _6835 = _324[71:64];
    assign _6834 = _324[63:56];
    assign _6833 = _324[55:48];
    assign _6832 = _324[47:40];
    assign _6831 = _324[39:32];
    assign _6830 = _324[31:24];
    assign _6829 = _324[23:16];
    assign _6828 = _324[15:8];
    assign _324 = ram_rec_rdata;
    assign _6827 = _324[7:0];
    assign _6824 = 13'b0000000000001;
    assign _6825 = f_sw_cnt - _6824;
    assign _6826 = _6825[3:0];
    always @* begin
        case (_6826)
        0:
            _6843 <= _6827;
        1:
            _6843 <= _6828;
        2:
            _6843 <= _6829;
        3:
            _6843 <= _6830;
        4:
            _6843 <= _6831;
        5:
            _6843 <= _6832;
        6:
            _6843 <= _6833;
        7:
            _6843 <= _6834;
        8:
            _6843 <= _6835;
        9:
            _6843 <= _6836;
        10:
            _6843 <= _6837;
        11:
            _6843 <= _6838;
        12:
            _6843 <= _6839;
        13:
            _6843 <= _6840;
        14:
            _6843 <= _6841;
        default:
            _6843 <= _6842;
        endcase
    end
    assign _6844 = { _3943,
                     _6843 };
    assign _6821 = f_sw_cnt == _1241;
    assign _6822 = ~ _6821;
    assign _6926 = _6822 ? _6925 : _6819;
    assign _6819 = _6814 ? _6994 : _6817;
    assign _6927 = f_sweeping ? _6926 : _6819;
    assign _325 = _6927;
    always @(posedge _351) begin
        if (_349)
            _6817 <= _6994;
        else
            _6817 <= _325;
    end
    assign _6845 = _6817 ^ _6844;
    assign _6846 = _6845[0:0];
    assign _6855 = _6846 ? _6854 : _6849;
    assign _6856 = _6855[0:0];
    assign _6865 = _6856 ? _6864 : _6859;
    assign _6866 = _6865[0:0];
    assign _6875 = _6866 ? _6874 : _6869;
    assign _6876 = _6875[0:0];
    assign _6885 = _6876 ? _6884 : _6879;
    assign _6886 = _6885[0:0];
    assign _6895 = _6886 ? _6894 : _6889;
    assign _6896 = _6895[0:0];
    assign _6905 = _6896 ? _6904 : _6899;
    assign _6906 = _6905[0:0];
    assign _6915 = _6906 ? _6914 : _6909;
    assign _6916 = _6915[0:0];
    assign _6925 = _6916 ? _6924 : _6919;
    assign _6995 = _6925 ^ _6994;
    assign f_sw_match = _6995 == _6996;
    assign _6998 = f_sw_last ? f_sw_match : _6993;
    assign _7000 = _6981 ? _1226 : _6998;
    assign _1876 = ~ f_sweeping;
    assign _1875 = _1874 & _1475;
    assign f_store_we = _1875 & _1876;
    assign _6988 = f_store_we | _6978;
    assign _6989 = _6988 | f_spec_we;
    assign _6991 = _6989 ? _1226 : f_image_valid;
    assign _6993 = _6814 ? _1226 : _6991;
    assign _1536 = 7'b1000000;
    assign _6940 = _1536 < _6930;
    assign _6934 = _1425[6:0];
    assign _6935 = _6933 ? _6934 : _6930;
    assign _6936 = _3842 ? _6935 : _6930;
    assign _326 = _6936;
    always @(posedge _351) begin
        if (_349)
            _6930 <= _1434;
        else
            _6930 <= _326;
    end
    assign _6938 = _6930 == _1434;
    assign _6941 = _6938 | _6940;
    assign _6943 = _6941 ? _1536 : _6930;
    assign _6944 = f_spec_we ? _6943 : _1537;
    assign _327 = _6944;
    always @(posedge _351) begin
        if (_349)
            _1537 <= _1536;
        else
            _1537 <= _327;
    end
    assign _1539 = { _1537,
                     _2778 };
    assign _6948 = f_sw_cnt + _6824;
    assign _6946 = _6814 ? _1241 : f_sw_cnt;
    assign _6949 = f_sweeping ? _6948 : _6946;
    assign _328 = _6949;
    always @(posedge _351) begin
        if (_349)
            f_sw_cnt <= _1241;
        else
            f_sw_cnt <= _328;
    end
    assign f_sw_last = f_sw_cnt == _1539;
    assign _6984 = f_sw_last ? _1226 : _6974;
    assign _6931 = _1495[3:0];
    assign _6933 = _6931 == _2339;
    assign _6952 = _6933 ? _3831 : _1226;
    assign _6953 = _3842 ? _6952 : _1226;
    assign _329 = _6953;
    always @(posedge _351) begin
        if (_349)
            _3963 <= _1226;
        else
            _3963 <= _329;
    end
    assign f_spec_we = _3963 & _1475;
    assign _6780 = _1495[3:0];
    assign _6782 = _6780 == _2369;
    assign _6956 = _6782 ? _3831 : _1226;
    assign _6788 = _1495[3:0];
    assign _6790 = _6788 == _2364;
    assign _6958 = _6790 ? _3831 : _6956;
    assign _6796 = _1495[3:0];
    assign _6798 = _6796 == _2359;
    assign _6960 = _6798 ? _3831 : _6958;
    assign _6804 = _1495[3:0];
    assign _6806 = _6804 == _2354;
    assign _6962 = _6806 ? _3831 : _6960;
    assign _3841 = _1495[4:4];
    assign _3838 = _1495[5:5];
    assign _3839 = ~ _3838;
    assign _3836 = _1409 == _1234;
    assign _3837 = _1408 & _3836;
    assign _3840 = _3837 & _3839;
    assign _3842 = _3840 & _3841;
    assign _6963 = _3842 ? _6962 : _1226;
    assign _330 = _6963;
    always @(posedge _351) begin
        if (_349)
            _6978 <= _1226;
        else
            _6978 <= _330;
    end
    assign _2485 = _1495[3:0];
    assign _2487 = _2485 == _2333;
    assign _6966 = _2487 ? _3831 : _1226;
    assign _1510 = _1409 == _3549;
    assign _1511 = _1408 & _1510;
    assign _6967 = _1511 ? _6966 : _1226;
    assign _331 = _6967;
    always @(posedge _351) begin
        if (_349)
            _1874 <= _1226;
        else
            _1874 <= _331;
    end
    assign _6975 = _2510 | _1874;
    assign _6979 = _6975 | _6978;
    assign _6980 = _6979 | f_spec_we;
    assign _6981 = f_sweeping & _6980;
    assign _6986 = _6981 ? _1226 : _6984;
    assign _6813 = ~ f_sweeping;
    assign _6970 = _1425[4:4];
    assign _6969 = _3755 == _2409;
    assign _6971 = _6969 ? _6970 : _1226;
    assign _6972 = _3753 ? _6971 : _1226;
    assign _332 = _6972;
    always @(posedge _351) begin
        if (_349)
            _6811 <= _1226;
        else
            _6811 <= _332;
    end
    assign _6812 = _6811 & _1475;
    assign _6814 = _6812 & _6813;
    assign _6974 = _6814 ? _3831 : f_sweeping;
    assign _6987 = f_sweeping ? _6986 : _6974;
    assign _333 = _6987;
    always @(posedge _351) begin
        if (_349)
            f_sweeping <= _1226;
        else
            f_sweeping <= _333;
    end
    assign _7001 = f_sweeping ? _7000 : _6993;
    assign _334 = _7001;
    always @(posedge _351) begin
        if (_349)
            f_image_valid <= _1226;
        else
            f_image_valid <= _334;
    end
    assign _7004 = _1425[0:0];
    assign _3755 = _1495[3:0];
    assign _7003 = _3755 == _2409;
    assign _7005 = _7003 ? _7004 : _1226;
    assign _3751 = _1495[4:4];
    assign _3752 = ~ _3751;
    assign _3748 = _1495[5:5];
    assign _3749 = ~ _3748;
    assign _3746 = _1409 == _1234;
    assign _1407 = ~ _1406;
    assign _1402 = _1396 & _1401;
    assign _1408 = _1402 & _1407;
    assign _3747 = _1408 & _3746;
    assign _3750 = _3747 & _3749;
    assign _3753 = _3750 & _3752;
    assign _7006 = _3753 ? _7005 : _1226;
    assign _335 = _7006;
    always @(posedge _351) begin
        if (_349)
            _2510 <= _1226;
        else
            _2510 <= _335;
    end
    assign _2514 = _2510 & f_image_valid;
    assign _2526 = _2514 & _2525;
    assign _7033 = _2526 ? _1438 : _7031;
    assign _336 = _7033;
    always @(posedge _351) begin
        if (_349)
            _358 <= _2534;
        else
            _358 <= _336;
    end
    assign _1475 = _358 == _2534;
    assign _2732 = ~ _1475;
    assign _337 = _2732;
    assign _7097 = { _337,
                     _119,
                     _117,
                     _109,
                     _7095,
                     _7096,
                     _106,
                     _105 };
    assign _7094 = _1495[3:0];
    always @* begin
        case (_7094)
        0:
            _7115 <= _7097;
        1:
            _7115 <= _7099;
        2:
            _7115 <= _7101;
        3:
            _7115 <= _7103;
        4:
            _7115 <= _2600;
        5:
            _7115 <= _754;
        6:
            _7115 <= _7104;
        7:
            _7115 <= _7106;
        8:
            _7115 <= _7107;
        9:
            _7115 <= _7108;
        10:
            _7115 <= _7109;
        11:
            _7115 <= _7110;
        12:
            _7115 <= _7111;
        13:
            _7115 <= _7112;
        14:
            _7115 <= _1447;
        default:
            _7115 <= _1447;
        endcase
    end
    assign _7093 = _1495[4:4];
    assign _7132 = _7093 ? _7131 : _7115;
    assign _7052 = _1495[15:3];
    assign _7054 = { _7052,
                     _1234 };
    assign _7051 = _1495 + _6734;
    assign _7046 = _1495[2:0];
    assign _7048 = _7046 == _3573;
    assign _7045 = _1409 == _3561;
    assign _7049 = _7045 & _7048;
    assign _7055 = _7049 ? _7054 : _7051;
    assign _7041 = _1495[15:8];
    assign _7042 = { _7041,
                     _1425 };
    assign _7038 = _1495[7:0];
    assign _7039 = { _1425,
                     _7038 };
    assign _7037 = _1399 == _1438;
    assign _7040 = _7037 ? _7039 : _1495;
    assign _7035 = _1399 == _1439;
    assign _7043 = _7035 ? _7042 : _7040;
    assign _7056 = _1401 ? _7055 : _7043;
    assign _7057 = _1396 ? _7056 : _1495;
    assign _338 = _7057;
    always @(posedge _351) begin
        if (_349)
            _1495 <= _1338;
        else
            _1495 <= _338;
    end
    assign _7092 = _1495[5:5];
    assign _7149 = _7092 ? _7148 : _7132;
    assign _1409 = _1405[2:0];
    always @* begin
        case (_1409)
        0:
            _7173 <= _7149;
        1:
            _7173 <= _1447;
        2:
            _7173 <= _7156;
        3:
            _7173 <= _7166;
        4:
            _7173 <= _1447;
        5:
            _7173 <= _7169;
        6:
            _7173 <= _1447;
        default:
            _7173 <= _7172;
        endcase
    end
    assign _340 = mosi;
    always @(posedge _351) begin
        if (_349)
            _1421 <= _1226;
        else
            _1421 <= _340;
    end
    always @(posedge _351) begin
        if (_349)
            _1424 <= _1226;
        else
            _1424 <= _1421;
    end
    assign _7058 = _1425[6:0];
    assign _7059 = _1390 ? _7058 : _1418;
    assign _341 = _7059;
    always @(posedge _351) begin
        if (_349)
            _1418 <= _1434;
        else
            _1418 <= _341;
    end
    assign _1425 = { _1418,
                     _1424 };
    assign _7065 = _1399 == _2534;
    assign _7066 = _7065 ? _1425 : _1405;
    assign _7067 = _1396 ? _7066 : _1405;
    assign _7069 = _7063 ? _1447 : _7067;
    assign _342 = _7069;
    always @(posedge _351) begin
        if (_349)
            _1405 <= _1447;
        else
            _1405 <= _342;
    end
    assign _1406 = _1405[7:7];
    assign _7074 = _1399 + _1438;
    assign _7071 = _1399 == _1497;
    assign _7072 = ~ _7071;
    assign _7075 = _7072 ? _7074 : _1399;
    assign _1395 = _1393 == _3585;
    assign _1396 = _1390 & _1395;
    assign _7076 = _1396 ? _7075 : _1399;
    assign _7078 = _7063 ? _2534 : _7076;
    assign _343 = _7078;
    always @(posedge _351) begin
        if (_349)
            _1399 <= _2534;
        else
            _1399 <= _343;
    end
    assign _1401 = _1399 == _1497;
    assign _7090 = _1401 & _1406;
    assign _7174 = _7090 ? _7173 : _1447;
    assign _7087 = _7086[6:0];
    assign _7089 = { _7087,
                     _1226 };
    assign _7080 = _1393 + _3549;
    assign _1389 = ~ _1388;
    assign _1385 = _1378 & _1384;
    assign _1390 = _1385 & _1389;
    assign _7081 = _1390 ? _7080 : _1393;
    assign _7083 = _7063 ? _1234 : _7081;
    assign _344 = _7083;
    always @(posedge _351) begin
        if (_349)
            _1393 <= _1234;
        else
            _1393 <= _344;
    end
    assign _3946 = _1393 == _1234;
    assign _7175 = _3946 ? _7174 : _7089;
    always @(posedge _351) begin
        if (_349)
            _1388 <= _1226;
        else
            _1388 <= _1384;
    end
    assign _346 = sck;
    always @(posedge _351) begin
        if (_349)
            _1381 <= _1226;
        else
            _1381 <= _346;
    end
    always @(posedge _351) begin
        if (_349)
            _1384 <= _1226;
        else
            _1384 <= _1381;
    end
    assign _3939 = ~ _1384;
    assign _3940 = _1378 & _3939;
    assign _3941 = _3940 & _1388;
    assign _7176 = _3941 ? _7175 : _7086;
    assign _7062 = ~ _1377;
    always @(posedge _351) begin
        if (_349)
            _7061 <= vdd;
        else
            _7061 <= _1377;
    end
    assign _7063 = _7061 & _7062;
    assign _7180 = _7063 ? _7179 : _7176;
    assign _347 = _7180;
    always @(posedge _351) begin
        if (_349)
            _7086 <= _1447;
        else
            _7086 <= _347;
    end
    assign _7181 = _7086[7:7];
    assign vdd = 1'b1;
    assign _349 = clear;
    assign _351 = clock;
    assign _353 = cs_n;
    always @(posedge _351) begin
        if (_349)
            _1375 <= vdd;
        else
            _1375 <= _353;
    end
    always @(posedge _351) begin
        if (_349)
            _1377 <= vdd;
        else
            _1377 <= _1375;
    end
    assign _1378 = ~ _1377;
    assign _7182 = _1378 & _7181;
    assign miso = _7182;
    assign irq = _2805;
    assign viol = _2776;
    assign entry = f_in_fetch;
    assign dbg = _2771;
    assign pins_out = _2719;
    assign pins_oe = _2693;
    assign ram_rec_addr = _2507;
    assign ram_rec_re = _2481;
    assign ram_rec_we = _2415;
    assign ram_rec_wdata = _2414;
    assign ram_cov_addr = _1508;
    assign ram_cov_re = _1489;
    assign ram_cov_we = _1486;
    assign ram_cov_wdata = _1470;

endmodule
