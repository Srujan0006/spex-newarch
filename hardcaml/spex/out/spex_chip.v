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

    wire [11:0] _1467;
    wire _1464;
    wire _1465;
    wire [11:0] _1466;
    wire _1468;
    wire [11:0] _1469;
    wire [11:0] _1470;
    wire [11:0] _1456;
    wire [11:0] _1249;
    wire [11:0] _1246;
    wire [12:0] _1243;
    wire [9:0] _1240;
    wire [12:0] _1241;
    wire [12:0] _1242;
    wire [2:0] _1236;
    reg [2:0] _1216;
    wire [2:0] _1;
    reg [2:0] _1237;
    wire [12:0] _1238;
    wire [12:0] _1223;
    wire [12:0] _1222;
    wire [15:0] _1217;
    wire _1221;
    wire [12:0] _1224;
    wire [12:0] _2;
    reg [12:0] _1233;
    wire _1239;
    wire [12:0] _1244;
    wire [12:0] _1230;
    wire _1245;
    wire [11:0] _1248;
    wire _1228;
    wire [15:0] _1225;
    wire _1226;
    wire _3;
    reg _1229;
    wire [11:0] _1250;
    wire [11:0] _4;
    reg [11:0] _1457;
    wire [11:0] _1253;
    reg [1:0] _1219;
    reg [15:0] _1220;
    wire [15:0] _1251;
    wire _1252;
    wire [11:0] _1255;
    wire [11:0] _5;
    reg [11:0] _1454;
    wire _1458;
    wire _1459;
    wire [11:0] _1460;
    wire [11:0] _1451;
    wire _1461;
    wire [11:0] _1462;
    wire [7:0] _1449;
    wire _1450;
    wire [11:0] _1463;
    wire [7:0] _1447;
    wire [7:0] _1446;
    wire [1:0] _1441;
    wire [1:0] _1440;
    wire _1374;
    wire _1366;
    wire _1375;
    wire _6;
    reg _1439;
    wire [1:0] _1442;
    wire [6:0] _1436;
    wire [8:0] _1443;
    wire [7:0] _1434;
    wire [8:0] _1435;
    wire [8:0] _1444;
    wire _1445;
    wire [7:0] _1448;
    wire [31:0] _1471;
    wire [31:0] _1416;
    wire [23:0] _1428;
    wire [31:0] _1429;
    wire [31:0] _1430;
    wire [31:0] _7;
    reg [31:0] _1417;
    wire [31:0] _1472;
    wire _1488;
    wire _1486;
    wire _1481;
    wire _1479;
    wire _1478;
    wire _1480;
    wire _1482;
    wire f_host_cov_we;
    wire _1490;
    wire _1489;
    wire _1491;
    wire [7:0] _11;
    reg [7:0] _1509;
    wire [7:0] _1501;
    wire [7:0] _1502;
    wire [7:0] _1503;
    wire [7:0] _12;
    reg [7:0] _1494;
    wire [7:0] _1504;
    wire [7:0] _1505;
    wire [7:0] _1506;
    wire [7:0] _1510;
    wire [127:0] _1515;
    wire [119:0] _1517;
    wire [127:0] _1518;
    wire [127:0] _1519;
    wire [127:0] _14;
    reg [127:0] _1516;
    wire [7:0] _2369;
    wire [3:0] _2367;
    wire [3:0] _2366;
    wire _2368;
    wire [7:0] _2370;
    wire [7:0] _2364;
    wire [3:0] _2362;
    wire [3:0] _2361;
    wire _2363;
    wire [7:0] _2365;
    wire [7:0] _2359;
    wire [3:0] _2357;
    wire [3:0] _2356;
    wire _2358;
    wire [7:0] _2360;
    wire [7:0] _2354;
    wire [3:0] _2352;
    wire [3:0] _2351;
    wire _2353;
    wire [7:0] _2355;
    wire [7:0] _2349;
    wire [3:0] _2347;
    wire [3:0] _2346;
    wire _2348;
    wire [7:0] _2350;
    wire [7:0] _2344;
    wire [3:0] _2342;
    wire [3:0] _2341;
    wire _2343;
    wire [7:0] _2345;
    wire [7:0] _2339;
    wire [3:0] _2337;
    wire [3:0] _2336;
    wire _2338;
    wire [7:0] _2340;
    wire [7:0] _2334;
    wire [3:0] _2332;
    wire [3:0] _2331;
    wire _2333;
    wire [7:0] _2335;
    wire [7:0] _2329;
    wire [3:0] _2327;
    wire [3:0] _2326;
    wire _2328;
    wire [7:0] _2330;
    wire [7:0] _2324;
    wire [3:0] _2322;
    wire [3:0] _2321;
    wire _2323;
    wire [7:0] _2325;
    wire [7:0] _2319;
    wire [3:0] _2317;
    wire [3:0] _2316;
    wire _2318;
    wire [7:0] _2320;
    wire [7:0] _2314;
    wire [3:0] _2312;
    wire [3:0] _2311;
    wire _2313;
    wire [7:0] _2315;
    wire [7:0] _2309;
    wire [3:0] _2307;
    wire [3:0] _2306;
    wire _2308;
    wire [7:0] _2310;
    wire [7:0] _2304;
    wire [3:0] _2302;
    wire [3:0] _2301;
    wire _2303;
    wire [7:0] _2305;
    wire [7:0] _2299;
    wire [3:0] _2297;
    wire [3:0] _2296;
    wire _2298;
    wire [7:0] _2300;
    wire [7:0] _1526;
    wire [7:0] _15;
    reg [7:0] _1525;
    wire [7:0] _1553;
    wire [7:0] _16;
    reg [7:0] _1552;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1927;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2279;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2294;
    wire [7:0] _2293;
    wire [3:0] _2291;
    wire [3:0] _2290;
    wire _2292;
    wire [7:0] _2295;
    wire [127:0] _2371;
    wire [127:0] _2372;
    wire _2373;
    wire _2427;
    wire _2438;
    wire _2374;
    wire _2439;
    wire [1:0] _2463;
    wire [7:0] _2464;
    wire [7:0] _2461;
    wire [7:0] _2446;
    wire [7:0] _2447;
    wire [7:0] _2448;
    wire [7:0] _24;
    reg [7:0] _2442;
    wire [7:0] _2456;
    wire [7:0] _2457;
    wire [7:0] _2462;
    wire [7:0] _2465;
    wire [7:0] _2649;
    wire [7:0] _2650;
    wire [7:0] _2513;
    wire [7:0] _2511;
    wire [7:0] _2510;
    wire [7:0] _2509;
    wire [7:0] _2508;
    reg [7:0] _2512;
    wire [7:0] _2514;
    wire [7:0] _2515;
    wire [7:0] _2506;
    wire [7:0] _2507;
    wire [7:0] _2516;
    wire [7:0] _2550;
    wire [7:0] _2551;
    wire [7:0] _2553;
    wire [7:0] _2555;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2651;
    wire [7:0] _2676;
    wire _2646;
    wire _2645;
    wire _2643;
    wire _2644;
    wire _2642;
    wire _2641;
    wire _2640;
    wire [2:0] _2639;
    reg _2647;
    wire _2637;
    wire _2636;
    wire _2634;
    wire _2635;
    wire _2633;
    wire _2632;
    wire _2631;
    wire [2:0] _2630;
    reg _2638;
    wire _2628;
    wire _2627;
    wire _2625;
    wire _2626;
    wire _2624;
    wire _2623;
    wire _2622;
    wire [2:0] _2621;
    reg _2629;
    wire _2619;
    wire _2618;
    wire _2616;
    wire _2617;
    wire _2615;
    wire _2614;
    wire _2613;
    wire [2:0] _2612;
    reg _2620;
    wire _2610;
    wire _2609;
    wire _2607;
    wire _2608;
    wire _2606;
    wire _2605;
    wire _2604;
    wire [2:0] _2603;
    reg _2611;
    wire _2601;
    wire _2600;
    wire _2598;
    wire _2599;
    wire _2597;
    wire _2596;
    wire _2595;
    wire [2:0] _2594;
    reg _2602;
    wire _2592;
    wire _2591;
    wire _2589;
    wire _2590;
    wire _2588;
    wire _2587;
    wire _2586;
    wire [2:0] _2585;
    reg _2593;
    wire _2583;
    wire _2582;
    wire _2578;
    wire _2579;
    wire _2577;
    wire _2576;
    wire [2:0] _2668;
    wire _2665;
    wire [1:0] _2666;
    wire [3:0] _2667;
    wire [6:0] _2669;
    wire [7:0] _2670;
    wire [7:0] _2671;
    wire _2547;
    wire _2546;
    wire _2545;
    wire _2543;
    wire _2544;
    wire _2541;
    wire _2542;
    wire _2538;
    wire _2539;
    wire _2540;
    wire _2535;
    wire _2536;
    wire _2537;
    wire _2532;
    wire _2531;
    wire _2533;
    wire _2530;
    wire _2534;
    wire [7:0] _2548;
    wire _2517;
    wire _2523;
    wire [7:0] _2549;
    wire [7:0] _2663;
    wire [7:0] _2659;
    wire [7:0] _2657;
    wire [7:0] _2656;
    wire [7:0] _2655;
    wire [7:0] _2654;
    reg [7:0] _2658;
    wire [7:0] _2660;
    wire [7:0] _2661;
    wire [7:0] _2504;
    wire [7:0] _2502;
    wire [7:0] _2501;
    wire [7:0] _2500;
    wire [7:0] _2499;
    reg [7:0] _2503;
    wire [7:0] _2505;
    wire [7:0] _2652;
    wire [7:0] _2653;
    wire [7:0] _2662;
    wire [7:0] _2664;
    wire [7:0] _2672;
    wire [1:0] _2492;
    wire _2493;
    wire _2494;
    wire _2495;
    wire [7:0] _2673;
    wire [7:0] _2675;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2573;
    wire [23:0] _2568;
    wire [2:0] _2569;
    reg _2584;
    wire [7:0] _2648;
    wire [7:0] _2677;
    reg [1:0] _2721;
    wire [3:0] _2728;
    reg _2687;
    wire [3:0] _2694;
    reg [1:0] _2683;
    wire [1:0] _2680;
    wire [3:0] _2684;
    wire [3:0] _2679;
    wire [1:0] _2678;
    reg [3:0] _2729;
    reg _2734;
    wire _7184;
    wire _7183;
    wire [7:0] _7185;
    wire [7:0] _2790;
    wire [7:0] _34;
    reg [7:0] _2769;
    wire [7:0] _35;
    wire [7:0] _7178;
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
    wire _2857;
    wire _2858;
    reg [7:0] _2859;
    wire [4:0] _2850;
    wire _2851;
    wire _2852;
    reg [7:0] _2853;
    wire [4:0] _2844;
    wire _2845;
    wire _2846;
    reg [7:0] _2847;
    wire [4:0] _2838;
    wire _2839;
    wire _2840;
    reg [7:0] _2841;
    wire [4:0] _2832;
    wire _2833;
    wire _2834;
    reg [7:0] _2835;
    wire [4:0] _2826;
    wire _2827;
    wire _2828;
    reg [7:0] _2829;
    wire [4:0] _2820;
    wire _2821;
    wire _2822;
    reg [7:0] _2823;
    wire [4:0] _2814;
    wire [4:0] _2797;
    wire [4:0] _2798;
    wire [4:0] _36;
    reg [4:0] _2795;
    wire _2815;
    wire _2816;
    reg [7:0] _2817;
    wire [4:0] _2810;
    wire [4:0] _2811;
    wire [4:0] _37;
    reg [4:0] _2808;
    reg [7:0] _3004;
    wire [7:0] _38;
    wire [7:0] _7175;
    wire [7:0] _7169;
    wire [7:0] _7168;
    wire [7:0] _7167;
    wire [7:0] _7166;
    wire [7:0] _7165;
    wire [2:0] _3543;
    wire _3544;
    wire _3545;
    wire [47:0] _3542;
    reg [47:0] _3546;
    wire [2:0] _3537;
    wire _3538;
    wire _3539;
    reg [47:0] _3540;
    wire [2:0] _3531;
    wire _3532;
    wire _3533;
    reg [47:0] _3534;
    wire [2:0] _3525;
    wire _3526;
    wire _3527;
    reg [47:0] _3528;
    wire [2:0] _3519;
    wire _3520;
    wire _3521;
    reg [47:0] _3522;
    wire [2:0] _3513;
    wire _3514;
    wire _3515;
    reg [47:0] _3516;
    wire [2:0] _3507;
    wire _3508;
    wire _3509;
    reg [47:0] _3510;
    wire [2:0] _3013;
    wire [2:0] _3014;
    wire [2:0] _39;
    reg [2:0] _3011;
    wire _3502;
    wire _3503;
    wire [1:0] _2716;
    wire [1:0] _2718;
    wire [2:0] _3482;
    wire [28:0] _3022;
    wire [28:0] _3021;
    wire [28:0] _3024;
    wire [28:0] _3025;
    wire [2:0] _3018;
    wire _3020;
    wire [28:0] _3026;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3480;
    wire [2:0] _3044;
    wire _3040;
    wire _3041;
    wire _3038;
    wire _3042;
    wire [2:0] _3045;
    wire _3035;
    wire _3036;
    wire _3033;
    wire _3032;
    wire _3034;
    wire _3037;
    wire [2:0] _3047;
    wire _3028;
    wire [2:0] _3048;
    wire [2:0] _41;
    reg [2:0] _3031;
    wire _3471;
    wire [2:0] _3473;
    wire [2:0] _3065;
    wire _3061;
    wire _3062;
    wire _3059;
    wire _3063;
    wire [2:0] _3066;
    wire _3056;
    wire _3057;
    wire _3054;
    wire _3053;
    wire _3055;
    wire _3058;
    wire [2:0] _3068;
    wire _3049;
    wire [2:0] _3069;
    wire [2:0] _42;
    reg [2:0] _3052;
    wire _3468;
    wire [2:0] _3470;
    wire [2:0] _3474;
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
    wire [2:0] _43;
    reg [2:0] _3073;
    wire _3464;
    wire [2:0] _3466;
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
    wire [2:0] _44;
    reg [2:0] _3094;
    wire _3461;
    wire [2:0] _3463;
    wire [2:0] _3467;
    wire [2:0] _3475;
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
    wire [2:0] _45;
    reg [2:0] _3115;
    wire _3456;
    wire [2:0] _3458;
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
    wire [2:0] _46;
    reg [2:0] _3136;
    wire _3453;
    wire [2:0] _3455;
    wire [2:0] _3459;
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
    wire [2:0] _47;
    reg [2:0] _3157;
    wire _3449;
    wire [2:0] _3451;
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
    wire [2:0] _48;
    reg [2:0] _3178;
    wire _3446;
    wire [2:0] _3448;
    wire [2:0] _3452;
    wire [2:0] _3460;
    wire [2:0] _3476;
    wire _3441;
    wire _3440;
    wire _3442;
    wire _3438;
    wire _3437;
    wire _3439;
    wire _3443;
    wire _3434;
    wire _3433;
    wire _3435;
    wire _3431;
    wire _3430;
    wire _3432;
    wire _3436;
    wire _3444;
    wire [2:0] _3477;
    wire [2:0] _3214;
    wire _3210;
    wire _3211;
    wire _3208;
    wire _3212;
    wire [2:0] _3215;
    wire _3205;
    wire _3206;
    wire _3204;
    wire _3207;
    wire [2:0] _3217;
    wire _3198;
    wire [2:0] _3203;
    wire _3196;
    wire [2:0] _3218;
    wire [2:0] _49;
    reg [2:0] _3201;
    wire _3419;
    wire _3418;
    wire _3420;
    wire [2:0] _3422;
    wire [2:0] _3236;
    wire _3232;
    wire _3233;
    wire _3230;
    wire _3234;
    wire [2:0] _3237;
    wire _3227;
    wire _3228;
    wire _3226;
    wire _3229;
    wire [2:0] _3239;
    wire _3220;
    wire [2:0] _3225;
    wire _3219;
    wire [2:0] _3240;
    wire [2:0] _50;
    reg [2:0] _3223;
    wire _3414;
    wire _3413;
    wire _3415;
    wire [2:0] _3417;
    wire _3423;
    wire [2:0] _3424;
    wire [2:0] _3258;
    wire _3254;
    wire _3255;
    wire _3252;
    wire _3256;
    wire [2:0] _3259;
    wire _3249;
    wire _3250;
    wire _3248;
    wire _3251;
    wire [2:0] _3261;
    wire _3242;
    wire [2:0] _3247;
    wire _3241;
    wire [2:0] _3262;
    wire [2:0] _51;
    reg [2:0] _3245;
    wire _3407;
    wire _3406;
    wire _3408;
    wire [2:0] _3410;
    wire [2:0] _3280;
    wire _3276;
    wire _3277;
    wire _3274;
    wire _3278;
    wire [2:0] _3281;
    wire _3271;
    wire _3272;
    wire _3270;
    wire _3273;
    wire [2:0] _3283;
    wire _3264;
    wire [2:0] _3269;
    wire _3263;
    wire [2:0] _3284;
    wire [2:0] _52;
    reg [2:0] _3267;
    wire _3402;
    wire _3401;
    wire _3403;
    wire [2:0] _3405;
    wire _3411;
    wire [2:0] _3412;
    wire _3425;
    wire [2:0] _3426;
    wire [2:0] _3302;
    wire _3298;
    wire _3299;
    wire _3296;
    wire _3300;
    wire [2:0] _3303;
    wire _3293;
    wire _3294;
    wire _3292;
    wire _3295;
    wire [2:0] _3305;
    wire _3286;
    wire [2:0] _3291;
    wire _3285;
    wire [2:0] _3306;
    wire [2:0] _53;
    reg [2:0] _3289;
    wire _3393;
    wire _3392;
    wire _3394;
    wire [2:0] _3396;
    wire [2:0] _3324;
    wire _3320;
    wire _3321;
    wire _3318;
    wire _3322;
    wire [2:0] _3325;
    wire _3315;
    wire _3316;
    wire _3314;
    wire _3317;
    wire [2:0] _3327;
    wire _3308;
    wire [2:0] _3313;
    wire _3307;
    wire [2:0] _3328;
    wire [2:0] _54;
    reg [2:0] _3311;
    wire _3388;
    wire _3387;
    wire _3389;
    wire [2:0] _3391;
    wire _3397;
    wire [2:0] _3398;
    wire [2:0] _3346;
    wire _3342;
    wire _3343;
    wire _3340;
    wire _3344;
    wire [2:0] _3347;
    wire _3337;
    wire _3338;
    wire _3336;
    wire _3339;
    wire [2:0] _3349;
    wire _3330;
    wire [2:0] _3335;
    wire _3329;
    wire [2:0] _3350;
    wire [2:0] _55;
    reg [2:0] _3333;
    wire _3381;
    wire _3380;
    wire _3382;
    wire [2:0] _3384;
    wire [2:0] _3368;
    wire _3364;
    wire _3365;
    wire _3362;
    wire _3366;
    wire [2:0] _3369;
    wire _3359;
    wire _3360;
    wire _3358;
    wire _3361;
    wire [2:0] _3371;
    wire _3352;
    wire [2:0] _3357;
    wire _3351;
    wire [2:0] _3372;
    wire [2:0] _56;
    reg [2:0] _3355;
    wire _3376;
    wire _3375;
    wire _3377;
    wire [2:0] _3379;
    wire _3385;
    wire [2:0] _3386;
    wire _3399;
    wire [2:0] _3400;
    wire _3427;
    wire [2:0] _3428;
    wire [2:0] _3429;
    wire [2:0] _3478;
    wire [2:0] _3373;
    wire _3479;
    wire [28:0] _3481;
    wire [31:0] _3483;
    wire [47:0] _3484;
    reg [47:0] _3487;
    wire [47:0] _57;
    reg [47:0] _3504;
    wire [2:0] _3497;
    wire [2:0] _3498;
    wire [2:0] _58;
    reg [2:0] _3495;
    reg [47:0] _3547;
    wire [47:0] _59;
    wire [7:0] _7164;
    wire [2:0] _7163;
    reg [7:0] _7170;
    wire [7:0] _7172;
    wire [7:0] _7161;
    wire [7:0] _7160;
    wire [7:0] _7159;
    wire [31:0] _61;
    wire _3548;
    wire _3549;
    wire [31:0] _3551;
    wire [31:0] _62;
    wire [7:0] _7158;
    wire [1:0] _7157;
    reg [7:0] _7162;
    wire [3:0] _7151;
    wire [7:0] _7152;
    wire [7:0] _7149;
    wire [3:0] _7147;
    wire [7:0] _7148;
    wire [23:0] _3552;
    wire [23:0] _63;
    wire [7:0] _7145;
    wire [7:0] _7144;
    wire [7:0] _7143;
    wire [7:0] _7142;
    wire [7:0] _7141;
    wire [7:0] _3587;
    wire [7:0] _3588;
    wire _3584;
    wire _3585;
    wire _3576;
    wire _3573;
    wire _3574;
    wire _3570;
    wire _3567;
    wire _3568;
    wire _3569;
    wire _3571;
    wire _3575;
    wire _3577;
    wire _3563;
    wire _3578;
    wire _3579;
    wire _3586;
    wire [7:0] _3589;
    wire [7:0] _3591;
    wire [7:0] _64;
    reg [7:0] _3582;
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
    wire _3562;
    wire _3604;
    wire _3605;
    wire _3620;
    wire _3621;
    wire _3628;
    wire [7:0] _3631;
    wire [7:0] _3633;
    wire [7:0] _65;
    reg [7:0] _3624;
    wire [7:0] _3686;
    wire _3682;
    wire _3683;
    wire _3676;
    wire _3677;
    wire _3684;
    wire [7:0] _3687;
    wire [7:0] _3689;
    wire [7:0] _66;
    reg [7:0] _3680;
    wire [7:0] _3699;
    wire _3695;
    wire _3696;
    wire _3697;
    wire [7:0] _3700;
    wire [7:0] _3702;
    wire [7:0] _67;
    reg [7:0] _3693;
    wire [7:0] _3731;
    wire _3727;
    wire _3728;
    wire _3729;
    wire [7:0] _3732;
    wire _3716;
    wire _3715;
    wire _3717;
    wire _3718;
    wire _68;
    reg _3555;
    wire [7:0] _3734;
    wire [7:0] _69;
    reg [7:0] _3725;
    wire [39:0] _3735;
    wire [39:0] _70;
    wire [7:0] _7140;
    wire [3:0] _7139;
    reg [7:0] _7154;
    wire [6:0] _71;
    wire [7:0] _7135;
    wire [7:0] _7134;
    wire [4:0] _7131;
    wire _7129;
    wire [7:0] _7132;
    wire [7:0] _7128;
    wire [7:0] _7127;
    wire [7:0] _7126;
    wire [7:0] _7125;
    wire _3789;
    wire _3751;
    wire _3785;
    wire _3790;
    wire _3792;
    wire _72;
    reg _3788;
    wire _73;
    wire _74;
    wire _75;
    wire [7:0] _7124;
    wire [3:0] _3801;
    wire _3803;
    wire [7:0] _3804;
    wire [7:0] _3805;
    wire [7:0] _76;
    reg [7:0] _2561;
    wire [3:0] _3806;
    wire _3808;
    wire [7:0] _3809;
    wire [7:0] _3810;
    wire [7:0] _77;
    reg [7:0] _2564;
    wire [3:0] _3811;
    wire _3813;
    wire [7:0] _3814;
    wire [7:0] _3815;
    wire [7:0] _78;
    reg [7:0] _2567;
    wire [3:0] _7122;
    reg [7:0] _7137;
    wire [7:0] _7118;
    wire [2:0] _3867;
    wire [2:0] _3837;
    wire [2:0] _3838;
    wire [2:0] _3868;
    wire [2:0] _3870;
    wire [2:0] _3872;
    wire [2:0] _79;
    reg [2:0] _3834;
    wire [7:0] _3931;
    wire [2:0] _3924;
    wire [2:0] _3894;
    wire [2:0] _3895;
    wire [2:0] _3925;
    wire [2:0] _3927;
    wire [2:0] _3929;
    wire [2:0] _80;
    reg [2:0] _3891;
    wire [7:0] _3930;
    wire [15:0] _3932;
    wire [15:0] _81;
    wire [7:0] _7117;
    wire [7:0] _7116;
    wire [7:0] _7115;
    wire [23:0] _3937;
    wire [23:0] _3949;
    wire [3:0] _3945;
    wire _3947;
    wire _3943;
    wire _3941;
    wire _3944;
    wire _3948;
    wire [23:0] _3950;
    wire [23:0] _3951;
    wire [23:0] _3952;
    wire [23:0] _82;
    reg [23:0] _3938;
    wire [7:0] _7114;
    wire [31:0] _3953;
    wire [31:0] _3954;
    wire [31:0] _83;
    reg [31:0] ts_reg;
    wire [31:0] _84;
    wire [7:0] _7113;
    wire [5:0] _85;
    wire [7:0] _7112;
    wire [2:0] _4027;
    wire [2:0] _4029;
    wire [2:0] _86;
    reg [2:0] _4026;
    wire [2:0] _87;
    wire _4022;
    wire [2:0] _4012;
    wire [2:0] _4009;
    wire [2:0] _4013;
    wire [2:0] _4005;
    wire [2:0] _4006;
    wire [2:0] _4014;
    wire _3997;
    wire _3990;
    wire _3991;
    wire _3992;
    wire _3993;
    wire _3998;
    wire _3999;
    wire _3985;
    wire _3986;
    wire _3987;
    wire _3982;
    wire _3983;
    wire _4037;
    wire _4039;
    wire [1:0] _4041;
    wire _4034;
    wire _4036;
    wire [1:0] _4043;
    wire [1:0] _4044;
    wire [1:0] _88;
    reg [1:0] _3979;
    wire _3980;
    wire _3981;
    wire _3984;
    wire _3988;
    wire _89;
    reg _1433;
    wire _3973;
    wire _3972;
    wire _3974;
    wire _3970;
    wire _3967;
    wire _3962;
    wire _3963;
    wire _3964;
    wire _3965;
    wire _3968;
    wire [1:0] _1499;
    wire [1:0] _1498;
    wire _1500;
    wire _4047;
    wire _1413;
    wire _1414;
    wire _4048;
    wire _90;
    reg _1475;
    wire _3969;
    wire _3971;
    wire _3975;
    wire _3959;
    wire _3958;
    wire _3960;
    wire _3976;
    wire _3989;
    wire _4000;
    wire [2:0] _4015;
    wire _4017;
    wire _4018;
    wire _4023;
    wire _4055;
    wire _4051;
    wire _4050;
    wire _4052;
    wire _4053;
    wire _91;
    reg _3738;
    wire _4057;
    wire _92;
    reg _4021;
    wire _93;
    wire _94;
    wire [7:0] _95;
    reg [7:0] _1373;
    wire [7:0] _1370;
    wire _3720;
    wire _3721;
    wire _4058;
    wire _4059;
    wire _96;
    reg _1365;
    wire _1361;
    wire _1362;
    wire _3719;
    wire _3722;
    wire _4061;
    wire _4063;
    wire _97;
    reg _2727;
    wire _98;
    wire _3690;
    wire _4068;
    wire _4070;
    wire _99;
    reg _4066;
    wire _100;
    wire _4071;
    wire f_pkt_drop1;
    wire _101;
    wire _4073;
    wire f_pkt_drop0;
    wire _102;
    wire _4080;
    wire _4078;
    wire _3674;
    wire _3667;
    wire _3675;
    wire _3602;
    wire _3598;
    wire _3603;
    wire _4075;
    wire _103;
    wire _4076;
    wire _4077;
    wire _4079;
    wire _4081;
    wire _4083;
    wire _4085;
    wire _104;
    reg _2724;
    wire _105;
    wire [7:0] _7110;
    wire _4087;
    wire [7:0] _4088;
    wire [7:0] _4089;
    wire [7:0] _106;
    reg [7:0] _2558;
    wire [7:0] _7109;
    wire [7:0] _7107;
    wire [7:0] _7105;
    wire _107;
    wire _108;
    wire _109;
    wire _7102;
    wire _110;
    wire _7101;
    wire _2688;
    wire _2689;
    wire _111;
    wire _4098;
    wire _4099;
    wire _4101;
    wire _4092;
    wire _4091;
    wire _4093;
    wire _4094;
    wire _112;
    reg _4097;
    wire _4103;
    wire _4105;
    wire _113;
    reg _2762;
    wire [3:0] _4125;
    wire [3:0] _4123;
    wire [3:0] _4126;
    wire _3491;
    wire [2:0] _4111;
    wire _4113;
    wire _4109;
    wire _4110;
    wire _4114;
    wire _4117;
    wire _114;
    reg _3490;
    wire _3492;
    wire _3006;
    wire _3007;
    reg _4120;
    wire _115;
    wire _3008;
    wire _4121;
    wire [3:0] _4127;
    reg [3:0] _4130;
    wire [3:0] _116;
    wire _2756;
    wire _2757;
    wire [4:0] _4134;
    wire [3:0] _4131;
    wire _4133;
    wire [4:0] _4135;
    wire [4:0] _4136;
    wire [4:0] _117;
    reg [4:0] _2749;
    wire [5:0] _2750;
    wire _2751;
    wire _2752;
    wire _2746;
    wire _2753;
    wire [5:0] _2736;
    wire [4:0] _4141;
    wire _4140;
    wire [5:0] _4142;
    wire [3:0] _4137;
    wire _4139;
    wire [5:0] _4143;
    wire [5:0] _4144;
    wire [5:0] _118;
    reg [5:0] _2737;
    wire [4:0] _2738;
    wire _2740;
    wire [4:0] _2742;
    wire [5:0] _2743;
    wire _2744;
    wire _2745;
    wire _2754;
    wire _2758;
    wire _2759;
    wire _2763;
    wire _119;
    wire _4149;
    wire _4151;
    wire _4147;
    wire _4153;
    wire _4154;
    wire _4155;
    wire _4145;
    wire _4156;
    wire _4158;
    wire _120;
    reg _2693;
    wire _121;
    wire [1:0] _7034;
    wire [1:0] _7030;
    wire _7021;
    wire [1:0] _7023;
    wire _7020;
    wire [1:0] _7025;
    wire _7019;
    wire [1:0] _7027;
    wire [1:0] _7028;
    wire [7:0] _1352;
    wire _1354;
    wire _1345;
    wire [15:0] _1340;
    wire _1341;
    wire _1342;
    wire _1339;
    wire _1343;
    wire _1346;
    wire [3:0] _1336;
    wire _1338;
    wire _1347;
    wire _1334;
    wire _1330;
    wire _1331;
    wire _1328;
    wire _1332;
    wire _1335;
    wire _1326;
    wire [15:0] _1321;
    wire _1322;
    wire _1319;
    wire _1323;
    wire _1317;
    wire _1324;
    wire _1327;
    wire [1:0] _1316;
    reg _1348;
    wire _1315;
    wire _1349;
    wire _1308;
    wire _1307;
    wire _1309;
    wire _1310;
    wire _1311;
    wire [3:0] _1305;
    reg _1312;
    wire _1313;
    wire [15:0] _1300;
    wire _1302;
    wire [16:0] _1295;
    wire [15:0] _1291;
    wire [16:0] _1292;
    wire [16:0] _1293;
    reg [16:0] _1296;
    wire _1297;
    wire _1298;
    wire [15:0] _1287;
    wire _1289;
    wire [13:0] _1279;
    wire [16:0] _1280;
    wire [15:0] _1277;
    wire [16:0] _1278;
    wire [16:0] _1281;
    reg [16:0] _1284;
    wire [16:0] _1276;
    wire _1285;
    wire _1286;
    wire _1290;
    wire _1299;
    wire [1:0] _1218;
    reg [15:0] _1273;
    wire _1275;
    wire _1303;
    wire [7:0] _1267;
    wire _1269;
    wire _1270;
    wire _1266;
    wire _1271;
    wire [7:0] _1260;
    wire [7:0] _1258;
    wire [7:0] _1259;
    wire [7:0] _1261;
    wire _1263;
    wire _1264;
    wire _1272;
    wire _1304;
    wire _1314;
    wire _1350;
    wire _1351;
    wire _1355;
    wire f_fire3;
    wire [7:0] _843;
    wire _845;
    wire _831;
    wire _827;
    wire _828;
    wire _825;
    wire _829;
    wire _832;
    wire [3:0] _822;
    wire _824;
    wire _833;
    wire _817;
    wire _813;
    wire _814;
    wire _811;
    wire _815;
    wire _818;
    wire _809;
    wire [15:0] _804;
    wire _805;
    wire _799;
    wire _806;
    wire _797;
    wire _807;
    wire _810;
    wire [1:0] _796;
    reg _834;
    wire _795;
    wire _835;
    wire _714;
    wire _713;
    wire _715;
    wire _719;
    wire _720;
    wire [3:0] _711;
    reg _787;
    wire _788;
    wire [15:0] _706;
    wire _708;
    wire [15:0] _697;
    wire [16:0] _698;
    wire [16:0] _699;
    reg [16:0] _702;
    wire _703;
    wire _704;
    wire [15:0] _693;
    wire _695;
    wire [16:0] _686;
    wire [15:0] _446;
    wire [16:0] _447;
    wire [16:0] _687;
    reg [16:0] _690;
    wire [16:0] _422;
    wire _691;
    wire _692;
    wire _696;
    wire _705;
    wire [1:0] _408;
    reg [15:0] _418;
    wire _420;
    wire _709;
    wire [7:0] _402;
    wire _404;
    wire _405;
    wire _393;
    wire _406;
    wire [7:0] _386;
    wire [7:0] _384;
    wire [7:0] _385;
    wire [7:0] _387;
    wire _389;
    wire [2:0] _6759;
    wire [5:0] _4175;
    wire [5:0] _4162;
    wire [5:0] _122;
    reg [5:0] _4161;
    wire _4165;
    wire [5:0] _4166;
    wire [5:0] _4167;
    wire [5:0] _4176;
    wire _4163;
    wire [5:0] _4177;
    wire [5:0] _4178;
    wire [5:0] _123;
    reg [5:0] _1369;
    wire [5:0] _4171;
    wire [5:0] _4170;
    wire [5:0] _4169;
    wire [5:0] _4168;
    reg [5:0] _4172;
    wire _4173;
    wire _4174;
    wire [2:0] _6755;
    wire _6750;
    wire [2:0] _6752;
    wire [7:0] _2711;
    wire _2713;
    wire _2714;
    wire _2709;
    wire _2710;
    wire f_unexp_now;
    wire _4182;
    wire _4183;
    wire _4185;
    wire _4186;
    wire _4181;
    wire _4179;
    wire _4187;
    wire _124;
    reg _2706;
    wire _2707;
    wire [15:0] _6744;
    wire [15:0] _6740;
    wire [15:0] _6741;
    wire _6737;
    wire _6738;
    wire _6739;
    wire [15:0] _6742;
    wire [2:0] _6635;
    wire [2:0] _6633;
    wire [2:0] _6632;
    wire [2:0] _6631;
    wire [2:0] _6630;
    wire [7:0] _1161;
    wire _1163;
    wire _1154;
    wire _1150;
    wire _1151;
    wire _1148;
    wire _1152;
    wire _1155;
    wire [3:0] _1145;
    wire _1147;
    wire _1156;
    wire _1143;
    wire _1139;
    wire _1140;
    wire _1137;
    wire _1141;
    wire _1144;
    wire _1135;
    wire [15:0] _1130;
    wire _1131;
    wire _1125;
    wire _1132;
    wire _1123;
    wire _1133;
    wire _1136;
    wire [1:0] _1122;
    reg _1157;
    wire _1121;
    wire _1158;
    wire _1114;
    wire _1113;
    wire _1115;
    wire _1116;
    wire _1117;
    wire [3:0] _1111;
    reg _1118;
    wire _1119;
    wire [15:0] _1106;
    wire _1108;
    wire [15:0] _1097;
    wire [16:0] _1098;
    wire [16:0] _1099;
    reg [16:0] _1102;
    wire _1103;
    wire _1104;
    wire [15:0] _1093;
    wire _1095;
    wire [16:0] _1086;
    wire [15:0] _1044;
    wire [16:0] _1045;
    wire [16:0] _1087;
    reg [16:0] _1090;
    wire [16:0] _1042;
    wire _1091;
    wire _1092;
    wire _1096;
    wire _1105;
    wire [1:0] _1038;
    reg [15:0] _1039;
    wire _1041;
    wire _1109;
    wire [7:0] _1032;
    wire _1034;
    wire _1035;
    wire _1031;
    wire _1036;
    wire [7:0] _1025;
    wire [7:0] _1023;
    wire [7:0] _1024;
    wire [7:0] _1026;
    wire _1028;
    wire _1029;
    wire _1037;
    wire _1110;
    wire _1120;
    wire _1159;
    wire _1160;
    wire _1164;
    wire f_fire2;
    wire [1:0] _1168;
    wire [1:0] f_policy;
    wire _877;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _867;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _861;
    wire [7:0] _855;
    wire [7:0] f_chgmask0;
    wire [7:0] _849;
    wire [7:0] f_watch;
    wire [7:0] _850;
    wire [7:0] _856;
    wire [7:0] _862;
    wire [7:0] f_relevant;
    wire [7:0] _869;
    wire _871;
    wire _872;
    wire f_amb_now;
    wire _874;
    wire _878;
    wire [7:0] _841;
    wire [7:0] _4192;
    wire [7:0] _4193;
    wire _4189;
    wire [7:0] _4191;
    wire _4188;
    wire [7:0] _4194;
    wire [7:0] _4196;
    wire [7:0] _125;
    reg [7:0] _840;
    wire [7:0] f_multi_eff;
    wire [7:0] _1018;
    wire _1020;
    wire _1011;
    wire _1007;
    wire _1008;
    wire _1005;
    wire _1009;
    wire _1012;
    wire [15:0] _820;
    wire _4201;
    wire _4200;
    wire _4202;
    wire _4199;
    wire _4203;
    wire _4198;
    wire _4204;
    wire [14:0] _4197;
    wire [15:0] _4205;
    wire [15:0] _126;
    reg [15:0] _821;
    wire [3:0] _1002;
    wire _1004;
    wire _1013;
    wire _1000;
    wire _996;
    wire _997;
    wire _994;
    wire _998;
    wire _1001;
    wire _992;
    wire [15:0] _987;
    wire _988;
    wire _982;
    wire _989;
    wire _980;
    wire _990;
    wire _993;
    wire [1:0] _979;
    reg _1014;
    wire [1:0] _4206;
    wire [1:0] _4207;
    wire [1:0] _127;
    reg [1:0] _792;
    wire _794;
    wire _978;
    wire _1015;
    wire _4211;
    wire _4209;
    wire _4212;
    wire _4214;
    wire _4216;
    wire _128;
    reg _786;
    wire [15:0] _4231;
    wire [15:0] _4239;
    wire _4241;
    wire _4218;
    wire _4242;
    wire _4244;
    wire _4245;
    wire _4246;
    wire _4247;
    wire _4249;
    wire _4251;
    wire _129;
    reg _783;
    wire _4259;
    wire _4260;
    wire [4:0] _4255;
    wire _4257;
    wire _4252;
    wire _4254;
    wire _4258;
    wire _4261;
    wire [7:0] _4262;
    wire [7:0] _4263;
    wire [7:0] _130;
    reg [7:0] _4237;
    wire _4271;
    wire _4272;
    wire [4:0] _4267;
    wire _4269;
    wire _4264;
    wire _4266;
    wire _4270;
    wire _4273;
    wire [7:0] _4274;
    wire [7:0] _4275;
    wire [7:0] _131;
    reg [7:0] _4234;
    wire [15:0] _4238;
    wire _4283;
    wire _4284;
    wire [4:0] _4279;
    wire _4281;
    wire _4276;
    wire _4278;
    wire _4282;
    wire _4285;
    wire [7:0] _4286;
    wire [7:0] _4287;
    wire [7:0] _132;
    reg [7:0] _4229;
    wire _4295;
    wire _4296;
    wire [4:0] _4291;
    wire _4293;
    wire _4288;
    wire _4290;
    wire _4294;
    wire _4297;
    wire [7:0] _4298;
    wire [7:0] _4299;
    wire [7:0] _133;
    reg [7:0] _4226;
    wire [15:0] _4230;
    wire [15:0] _4338;
    wire [15:0] _4339;
    wire [15:0] _4340;
    wire _4342;
    wire _4313;
    wire _4314;
    wire _4316;
    wire _4317;
    wire _4318;
    wire _4319;
    wire _4321;
    wire _134;
    reg g_crc_bad;
    wire _4315;
    wire _4332;
    wire [5:0] _4330;
    wire _4331;
    wire _4333;
    wire _4334;
    wire _4335;
    wire _4336;
    wire _4337;
    wire _4325;
    wire _4323;
    wire _4322;
    wire _4324;
    wire _4326;
    wire _135;
    reg g_resid_chk;
    wire _4343;
    wire _4345;
    wire _4347;
    wire _136;
    reg _780;
    wire _4351;
    wire _4349;
    wire _4352;
    wire _4354;
    wire _4356;
    wire _137;
    reg _772;
    wire [15:0] _4371;
    wire [15:0] _4379;
    wire _4381;
    wire _4358;
    wire _4382;
    wire _4384;
    wire _4385;
    wire _4386;
    wire _4387;
    wire _4389;
    wire _4391;
    wire _138;
    reg _769;
    wire _4399;
    wire _4400;
    wire [4:0] _4395;
    wire _4397;
    wire _4392;
    wire _4394;
    wire _4398;
    wire _4401;
    wire [7:0] _4402;
    wire [7:0] _4403;
    wire [7:0] _139;
    reg [7:0] _4377;
    wire _4411;
    wire _4412;
    wire [4:0] _4407;
    wire _4409;
    wire _4404;
    wire _4406;
    wire _4410;
    wire _4413;
    wire [7:0] _4414;
    wire [7:0] _4415;
    wire [7:0] _140;
    reg [7:0] _4374;
    wire [15:0] _4378;
    wire _4423;
    wire _4424;
    wire [4:0] _4419;
    wire _4421;
    wire _4416;
    wire _4418;
    wire _4422;
    wire _4425;
    wire [7:0] _4426;
    wire [7:0] _4427;
    wire [7:0] _141;
    reg [7:0] _4369;
    wire _4435;
    wire _4436;
    wire [4:0] _4431;
    wire _4433;
    wire _4428;
    wire _4430;
    wire _4434;
    wire _4437;
    wire [7:0] _4438;
    wire [7:0] _4439;
    wire [7:0] _142;
    reg [7:0] _4366;
    wire [15:0] _4370;
    wire [15:0] _4478;
    wire [15:0] _4479;
    wire [15:0] _4480;
    wire _4482;
    wire _4453;
    wire _4454;
    wire _4456;
    wire _4457;
    wire _4458;
    wire _4459;
    wire _4461;
    wire _143;
    reg g_crc_bad_0;
    wire _4455;
    wire _4472;
    wire _4471;
    wire _4473;
    wire _4474;
    wire _4475;
    wire _4476;
    wire _4477;
    wire _4465;
    wire _4463;
    wire _4462;
    wire _4464;
    wire _4466;
    wire _144;
    reg g_resid_chk_0;
    wire _4483;
    wire _4485;
    wire _4487;
    wire _145;
    reg _766;
    wire _4489;
    wire [7:0] _4490;
    wire [7:0] _4491;
    wire [7:0] _146;
    reg [7:0] _756;
    wire [6:0] _757;
    wire [6:0] _753;
    wire _758;
    wire _751;
    wire _749;
    wire _747;
    wire _745;
    wire _743;
    wire _741;
    wire _739;
    wire _738;
    wire _740;
    wire _742;
    wire _744;
    wire _746;
    wire _748;
    wire _750;
    wire f_flag6;
    wire [5:0] _736;
    wire [5:0] _4510;
    wire [5:0] _4508;
    wire [5:0] _4511;
    wire _2803;
    wire _2804;
    wire _4493;
    wire _4106;
    wire _4107;
    wire _4494;
    wire _4497;
    wire _147;
    reg _2801;
    wire _2805;
    wire _2791;
    wire _4504;
    wire _4500;
    wire _4498;
    wire _4499;
    wire _4501;
    wire _4505;
    wire f_rx_push;
    wire _2792;
    wire _4506;
    wire [5:0] _4512;
    reg [5:0] _4515;
    wire [5:0] _149;
    wire _737;
    wire _733;
    wire [6:0] _4741;
    wire [7:0] _4742;
    wire _4739;
    wire _4738;
    wire _4737;
    wire _4736;
    wire _4735;
    wire _4734;
    wire _4733;
    wire _4732;
    wire [7:0] _4740;
    wire [7:0] _4731;
    reg [7:0] _4743;
    wire [7:0] _4744;
    wire [7:0] _150;
    reg [7:0] _728;
    wire _729;
    wire [7:0] _4755;
    wire [7:0] _4754;
    wire [7:0] _4753;
    wire [1:0] _4750;
    wire [1:0] _4748;
    wire [1:0] _4747;
    wire [1:0] _4746;
    wire [1:0] _4745;
    reg [1:0] _4749;
    wire [1:0] _4751;
    reg [7:0] _4756;
    wire [7:0] _4757;
    wire [7:0] _151;
    reg [7:0] _723;
    wire _725;
    wire f_tx_head_mark;
    wire [5:0] _6614;
    wire [5:0] _6612;
    wire [5:0] _6615;
    wire _3561;
    wire _4533;
    wire _4530;
    wire _4763;
    wire _152;
    reg _3996;
    wire _4531;
    wire _3556;
    wire _3557;
    wire _2232;
    wire [2:0] _2226;
    wire _2221;
    wire g_tx_bit;
    wire _2222;
    wire _2223;
    wire _2224;
    wire [2:0] _2227;
    wire _2229;
    wire _2230;
    wire _2191;
    wire _2231;
    wire _2233;
    reg _2236;
    wire _2184;
    wire [5:0] _2171;
    wire _2176;
    wire _2177;
    wire [9:0] _2167;
    wire _2169;
    wire _2170;
    wire _2178;
    wire _6596;
    wire _6597;
    wire _6598;
    wire [1:0] _6601;
    wire _6589;
    wire _6590;
    wire _6591;
    wire _6592;
    wire [1:0] _6594;
    wire [2:0] _6575;
    wire [2:0] _6572;
    wire _6568;
    wire _6566;
    wire _6567;
    wire _6569;
    wire [2:0] _6573;
    wire _6564;
    wire [2:0] _6576;
    wire _6577;
    wire [2:0] _6558;
    wire _6554;
    wire _6552;
    wire _6553;
    wire _6555;
    wire [2:0] _6559;
    wire _6550;
    wire [2:0] _6561;
    wire _6562;
    wire _6578;
    wire _6579;
    wire _6580;
    wire _6546;
    wire _6544;
    wire _6547;
    wire [15:0] _6539;
    wire _6540;
    wire _6537;
    wire _6541;
    wire _6535;
    wire _6536;
    wire _6542;
    wire _6548;
    wire _6581;
    wire [1:0] _6583;
    wire [1:0] _6585;
    wire [1:0] _6531;
    wire _6525;
    wire [1:0] _6527;
    wire [1:0] _6529;
    wire [1:0] _6532;
    wire _4795;
    wire _4796;
    wire _153;
    reg _4766;
    wire _4808;
    wire _4806;
    wire _4807;
    reg _4809;
    wire _4810;
    wire _4811;
    wire _4803;
    wire _4800;
    wire _4797;
    wire _4798;
    wire _4801;
    wire _4802;
    wire _4804;
    wire _4812;
    wire _4814;
    wire _4816;
    wire _4818;
    wire _4820;
    wire _154;
    reg f_lane0_out;
    wire _3829;
    wire _3830;
    wire _2105;
    wire _2102;
    wire [13:0] _2093;
    wire [15:0] _2094;
    wire [14:0] _2090;
    wire [15:0] _2091;
    wire [15:0] _2095;
    wire [14:0] _2087;
    wire [15:0] _2088;
    wire _2085;
    wire [15:0] _2096;
    reg [15:0] _2099;
    wire _2100;
    wire _2084;
    wire _2101;
    wire _2103;
    wire _2106;
    wire _2129;
    wire _3825;
    wire _3826;
    wire _3822;
    wire _3820;
    wire _6499;
    wire _6500;
    wire _6501;
    wire [1:0] _6504;
    wire _6492;
    wire _6493;
    wire _6494;
    wire _6495;
    wire [1:0] _6497;
    wire [2:0] _6478;
    wire [2:0] _6475;
    wire _6471;
    wire _6469;
    wire _6470;
    wire _6472;
    wire [2:0] _6476;
    wire _6467;
    wire [2:0] _6479;
    wire _6480;
    wire [2:0] _6461;
    wire _6457;
    wire _6455;
    wire _6456;
    wire _6458;
    wire [2:0] _6462;
    wire _6453;
    wire [2:0] _6464;
    wire _6465;
    wire _6481;
    wire _6482;
    wire _6483;
    wire _6449;
    wire _6447;
    wire _6450;
    wire [15:0] _6442;
    wire _6443;
    wire _6440;
    wire _6444;
    wire _6438;
    wire _6439;
    wire _6445;
    wire _6451;
    wire _6484;
    wire [1:0] _6486;
    wire [1:0] _6488;
    wire [1:0] _6434;
    wire _6428;
    wire [1:0] _6430;
    wire [1:0] _6432;
    wire [1:0] _6435;
    wire _4852;
    wire _4853;
    wire _155;
    reg _4823;
    wire _4865;
    wire _4863;
    wire _4864;
    reg _4866;
    wire _4867;
    wire _4868;
    wire _4860;
    wire _4857;
    wire _4854;
    wire _4855;
    wire _4858;
    wire _4859;
    wire _4861;
    wire _4869;
    wire _4871;
    wire _4873;
    wire _4875;
    wire _4877;
    wire _156;
    reg f_lane1_out;
    wire _3886;
    wire _3887;
    wire _3882;
    wire _3883;
    wire _3879;
    wire _3877;
    wire _3875;
    wire _3876;
    wire _3878;
    wire _3880;
    wire _3884;
    wire _3885;
    wire _3888;
    wire [1:0] _6437;
    wire _1734;
    wire _1731;
    wire [13:0] _1722;
    wire [15:0] _1723;
    wire [14:0] _1719;
    wire [15:0] _1720;
    wire [15:0] _1724;
    wire [14:0] _1716;
    wire [15:0] _1717;
    wire _1714;
    wire [15:0] _1725;
    reg [15:0] _1728;
    wire _1729;
    wire _1713;
    wire _1730;
    wire _1705;
    wire [17:0] _1682;
    wire [18:0] _1678;
    wire [18:0] _1676;
    reg [18:0] _1679;
    wire _1680;
    wire _1681;
    wire [18:0] _1683;
    wire [17:0] _1674;
    wire _1672;
    wire _1673;
    wire [18:0] _1675;
    wire _1684;
    wire [17:0] _1669;
    wire _1664;
    wire _1663;
    wire _1665;
    wire [16:0] _1659;
    wire _1652;
    wire [1:0] _1653;
    wire [3:0] _1654;
    wire [7:0] _1655;
    wire [15:0] _1656;
    wire [16:0] _1657;
    wire [16:0] _1650;
    wire [16:0] _1658;
    wire _1643;
    wire _6376;
    wire _6373;
    wire _6374;
    wire _6375;
    wire _1708;
    wire _1709;
    wire [15:0] _1649;
    wire [15:0] _6359;
    wire [15:0] _6360;
    wire [15:0] _6361;
    wire [15:0] _6363;
    wire [15:0] _6365;
    wire _4924;
    wire [16:0] _4916;
    reg [16:0] _4919;
    wire [16:0] _4911;
    wire [16:0] _4910;
    wire [16:0] _4912;
    reg [16:0] _4915;
    wire _4888;
    wire _4889;
    wire [4:0] _4884;
    wire _4886;
    wire _4881;
    wire _4883;
    wire _4887;
    wire _4890;
    wire [7:0] _4891;
    wire [7:0] _4892;
    wire [7:0] _157;
    reg [7:0] _4880;
    wire [8:0] _4928;
    wire [7:0] _4930;
    wire [7:0] _4931;
    wire [7:0] _4932;
    wire [7:0] _4934;
    wire [7:0] _158;
    reg [7:0] _4901;
    wire [8:0] _4927;
    wire [8:0] _4929;
    wire _4935;
    wire _4936;
    wire _4937;
    wire _4939;
    wire _159;
    reg g_extra;
    wire [16:0] _4920;
    wire [16:0] _4906;
    wire _4921;
    wire _4904;
    wire _4903;
    wire _4905;
    wire _4922;
    wire _4925;
    wire _4902;
    wire _4926;
    wire [15:0] _6367;
    wire _4897;
    wire _6344;
    wire _6337;
    wire _3778;
    wire _3771;
    wire [2:0] _1770;
    wire [2:0] _6314;
    wire [2:0] _6315;
    wire [2:0] _6310;
    wire _6306;
    wire _6304;
    wire _6305;
    wire _6307;
    wire [2:0] _6311;
    wire _6302;
    wire [2:0] _6316;
    wire [2:0] _6317;
    wire [2:0] _6296;
    wire [2:0] _6297;
    wire [2:0] _6292;
    wire _6288;
    wire _6286;
    wire _6287;
    wire _6289;
    wire [2:0] _6293;
    wire _6284;
    wire [2:0] _6298;
    wire [7:0] _4959;
    wire [7:0] _4960;
    wire [7:0] _160;
    reg [7:0] g_lim;
    wire [15:0] _1792;
    wire _4968;
    wire _4969;
    wire [4:0] _4964;
    wire _4966;
    wire _4961;
    wire _4963;
    wire _4967;
    wire _4970;
    wire [7:0] _4971;
    wire [7:0] _4972;
    wire [7:0] _161;
    reg [7:0] _1786;
    wire _4980;
    wire _4981;
    wire [4:0] _4976;
    wire _4978;
    wire _4973;
    wire _4975;
    wire _4979;
    wire _4982;
    wire [7:0] _4983;
    wire [7:0] _4984;
    wire [7:0] _162;
    reg [7:0] _1783;
    wire [15:0] _1787;
    wire [14:0] _4222;
    wire [15:0] _4223;
    wire [15:0] _4985;
    wire [15:0] _4986;
    wire [15:0] _4987;
    wire [15:0] _4989;
    wire [15:0] _163;
    reg [15:0] g_sr;
    wire [3:0] _4951;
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
    wire [7:0] _164;
    reg [7:0] _4949;
    wire [3:0] _4950;
    wire _4952;
    wire [3:0] _4953;
    wire [7:0] _4955;
    wire [7:0] _4945;
    wire [7:0] _4956;
    wire [15:0] _4957;
    wire _4958;
    wire _5027;
    wire [5:0] _5009;
    wire _5014;
    wire [9:0] _5005;
    wire _5007;
    wire _5003;
    wire _5002;
    wire _5004;
    wire _5008;
    wire _5015;
    wire _5017;
    wire _5018;
    wire _5019;
    wire _5020;
    wire _5021;
    wire _5023;
    wire _5025;
    wire _165;
    reg g_len_cap;
    wire _5028;
    wire _5030;
    wire _166;
    reg g_len_known;
    wire [15:0] _1793;
    wire [15:0] _6276;
    wire [15:0] _6277;
    wire [15:0] _6278;
    wire _6251;
    wire _4848;
    wire _4847;
    wire _4846;
    wire _4845;
    wire _4844;
    wire _4843;
    wire _4842;
    wire _4838;
    wire _4837;
    wire _4836;
    wire _4835;
    wire _4834;
    wire _4833;
    wire _4832;
    wire [7:0] _5034;
    wire [7:0] _167;
    reg [7:0] _5033;
    wire [7:0] _168;
    wire _4725;
    wire _4726;
    wire [8:0] _4723;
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
    wire _4545;
    wire _4546;
    reg [8:0] _4547;
    wire [4:0] _5036;
    wire [4:0] _5037;
    wire [4:0] _169;
    reg [4:0] _4537;
    wire _4539;
    wire _4540;
    wire [7:0] _5045;
    wire [7:0] _5043;
    wire [7:0] _5046;
    wire [7:0] _170;
    reg [7:0] _5042;
    wire [7:0] _5173;
    wire [7:0] _5115;
    wire [7:0] _5113;
    wire [7:0] _5116;
    wire [7:0] _171;
    reg [7:0] _5051;
    wire _5104;
    wire [7:0] _5106;
    wire _5102;
    wire [7:0] _5103;
    wire [7:0] _5107;
    wire [1:0] _5097;
    wire [7:0] _5099;
    wire [1:0] _5095;
    wire [7:0] _5096;
    wire [7:0] _5100;
    wire [2:0] _5090;
    wire [7:0] _5092;
    wire [2:0] _5088;
    wire [7:0] _5089;
    wire [7:0] _5093;
    wire [3:0] _5083;
    wire [7:0] _5085;
    wire [3:0] _5081;
    wire [7:0] _5082;
    wire [7:0] _5086;
    wire [4:0] _5076;
    wire [7:0] _5078;
    wire [4:0] _5074;
    wire [7:0] _5075;
    wire [7:0] _5079;
    wire [5:0] _5069;
    wire [7:0] _5071;
    wire [5:0] _5067;
    wire [7:0] _5068;
    wire [7:0] _5072;
    wire [6:0] _5062;
    wire [7:0] _5064;
    wire [6:0] _5060;
    wire [7:0] _5061;
    wire [7:0] _5065;
    wire _5120;
    wire _5122;
    wire _5118;
    wire _5124;
    wire _5125;
    wire _172;
    reg f_rx_msb;
    wire [7:0] _5058;
    wire [3:0] _5053;
    wire [2:0] _5054;
    reg [7:0] _5108;
    wire [6:0] _5137;
    wire [7:0] _5138;
    wire [6:0] _5135;
    wire _5133;
    wire _5132;
    wire _5131;
    wire _5130;
    wire _5129;
    wire _5128;
    wire _5127;
    wire _5126;
    reg _5134;
    wire [7:0] _5136;
    reg [7:0] _5139;
    wire [7:0] _5140;
    wire [7:0] _173;
    reg [7:0] f_rx_sr;
    wire [7:0] _5109;
    reg [7:0] f_eng_d;
    wire _5114;
    wire _5165;
    wire _5047;
    wire _5048;
    wire _5163;
    wire [3:0] _5158;
    wire _5155;
    wire _5156;
    wire [3:0] _5159;
    wire [3:0] _5151;
    wire _5148;
    wire _5149;
    wire [3:0] _5152;
    wire _5144;
    wire [3:0] _5146;
    wire _5142;
    wire [3:0] _5153;
    wire _5141;
    wire [3:0] _5160;
    wire [3:0] _5161;
    wire [3:0] _174;
    reg [3:0] f_rx_n;
    wire _3660;
    wire _3661;
    wire [2:0] _3651;
    wire [2:0] _3650;
    wire [2:0] _3649;
    wire [2:0] _3648;
    reg [2:0] _3652;
    wire _3653;
    wire _3647;
    wire f_partial;
    wire _3655;
    wire _3662;
    wire [1:0] _3640;
    wire [1:0] _3639;
    wire [1:0] _3638;
    wire [1:0] _3637;
    reg [1:0] _3641;
    wire [1:0] f_a_rx_op;
    wire _3645;
    wire _3646;
    wire _3663;
    reg f_eng_push;
    wire _3672;
    wire _3669;
    wire _3670;
    wire _3668;
    wire _3671;
    wire _3673;
    wire _5166;
    wire _175;
    reg _3636;
    wire [7:0] _5172;
    wire _5044;
    wire _5170;
    wire _3595;
    wire _3596;
    wire _3597;
    wire _5038;
    wire _5039;
    wire _5168;
    wire _5171;
    wire _176;
    reg _3594;
    wire _3600;
    wire _3599;
    wire _3601;
    wire [7:0] _5174;
    wire [7:0] _5175;
    wire [7:0] _177;
    wire [7:0] _178;
    wire [8:0] _4526;
    wire [7:0] _5176;
    wire [7:0] _179;
    reg [7:0] _4524;
    wire _5177;
    wire _4759;
    wire _4760;
    wire _5178;
    wire _180;
    reg _4521;
    wire [8:0] _4525;
    wire [8:0] _4527;
    reg [8:0] _4541;
    wire [4:0] _5994;
    wire _5991;
    wire _3780;
    wire _3781;
    wire _3782;
    wire _3783;
    wire _3764;
    wire _3765;
    wire _3766;
    wire _3762;
    wire _3755;
    wire [2:0] _2141;
    wire [2:0] _5598;
    wire [2:0] _5599;
    wire [2:0] _5594;
    wire _5590;
    wire _5588;
    wire _5589;
    wire _5591;
    wire [2:0] _5595;
    wire _5586;
    wire [2:0] _5600;
    wire [2:0] _5601;
    wire [2:0] _5580;
    wire [2:0] _5581;
    wire [2:0] _5576;
    wire _5572;
    wire _5570;
    wire _5571;
    wire _5573;
    wire [2:0] _5577;
    wire _5568;
    wire [2:0] _5582;
    wire [7:0] _5198;
    wire [7:0] _5199;
    wire [7:0] _181;
    reg [7:0] g_lim_0;
    wire [15:0] _2163;
    wire _5207;
    wire _5208;
    wire [4:0] _5203;
    wire _5205;
    wire _5200;
    wire _5202;
    wire _5206;
    wire _5209;
    wire [7:0] _5210;
    wire [7:0] _5211;
    wire [7:0] _182;
    reg [7:0] _2157;
    wire _5219;
    wire _5220;
    wire [4:0] _5215;
    wire _5217;
    wire _5212;
    wire _5214;
    wire _5218;
    wire _5221;
    wire [7:0] _5222;
    wire [7:0] _5223;
    wire [7:0] _183;
    reg [7:0] _2154;
    wire [15:0] _2158;
    wire [14:0] _4362;
    wire [15:0] _4363;
    wire [15:0] _5224;
    wire [15:0] _5225;
    wire [15:0] _5226;
    wire [15:0] _5228;
    wire [15:0] _184;
    reg [15:0] g_sr_0;
    wire [3:0] _5190;
    wire _5236;
    wire _5237;
    wire [4:0] _5232;
    wire _5234;
    wire _5229;
    wire _5231;
    wire _5235;
    wire _5238;
    wire [7:0] _5239;
    wire [7:0] _5240;
    wire [7:0] _185;
    reg [7:0] _5188;
    wire [3:0] _5189;
    wire _5191;
    wire [3:0] _5192;
    wire [7:0] _5194;
    wire [5:0] _2175;
    wire [7:0] _5184;
    wire [7:0] _5195;
    wire [15:0] _5196;
    wire _5197;
    wire _5266;
    wire [5:0] _5248;
    wire _5253;
    wire [9:0] _5244;
    wire _5246;
    wire _5242;
    wire _5241;
    wire _5243;
    wire _5247;
    wire _5254;
    wire _5256;
    wire _5257;
    wire _5258;
    wire _5259;
    wire _5260;
    wire _5262;
    wire _5264;
    wire _186;
    reg g_len_cap_0;
    wire _5267;
    wire _5269;
    wire _187;
    reg g_len_known_0;
    wire [15:0] _2164;
    wire [15:0] _5560;
    wire [15:0] _5561;
    wire [15:0] _5562;
    wire _5535;
    wire _4791;
    wire _4790;
    wire _4789;
    wire _4788;
    wire _4787;
    wire _4786;
    wire _4785;
    wire _4781;
    wire _4780;
    wire _4779;
    wire _4778;
    wire _4777;
    wire _4776;
    wire _4775;
    wire [7:0] _2788;
    wire [7:0] _2787;
    wire [7:0] _2786;
    wire [7:0] _2785;
    wire [7:0] _2784;
    wire [7:0] _2783;
    wire [7:0] _2782;
    wire [7:0] _2781;
    wire [7:0] _2780;
    wire [7:0] _2779;
    wire [7:0] _2778;
    wire [7:0] _2777;
    wire [7:0] _2776;
    wire [7:0] _2775;
    wire [7:0] _2774;
    wire [7:0] _2773;
    reg [11:0] _2289;
    wire [11:0] _2452;
    wire [11:0] _5270;
    wire [11:0] _5271;
    wire [11:0] _188;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2453;
    wire [11:0] _2449;
    wire [11:0] _5272;
    wire [11:0] _5273;
    wire [11:0] _189;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2450;
    wire [11:0] _5274;
    wire [11:0] _190;
    reg [11:0] _2288;
    wire [11:0] _2451;
    wire [11:0] _2454;
    wire [11:0] _2455;
    wire [3:0] _5275;
    wire [3:0] _191;
    reg [3:0] _2772;
    reg [7:0] _2789;
    wire [7:0] _5279;
    wire [7:0] _192;
    reg [7:0] _5278;
    wire [7:0] _193;
    wire _4768;
    wire _4769;
    wire [7:0] _4770;
    wire _194;
    wire _3760;
    wire _3758;
    wire _3759;
    wire _3761;
    wire [7:0] _4772;
    wire [6:0] _5286;
    wire [7:0] _5287;
    wire [6:0] _5284;
    wire [7:0] _5285;
    wire [7:0] _5288;
    wire [7:0] _5289;
    wire [7:0] _5290;
    wire [7:0] _5291;
    wire [7:0] _5292;
    wire [7:0] _5280;
    wire [7:0] _5281;
    wire [7:0] _5282;
    wire [7:0] _5283;
    wire [7:0] _5293;
    wire [7:0] _195;
    reg [7:0] g_byte;
    wire [7:0] _4773;
    wire _4774;
    wire [7:0] _4782;
    wire _4767;
    wire [7:0] _4783;
    wire _4784;
    wire [2:0] _5301;
    wire [2:0] _5302;
    wire [2:0] _5303;
    wire [2:0] _5304;
    wire [2:0] _5305;
    wire [2:0] _5295;
    wire [2:0] _5296;
    wire [2:0] _5297;
    wire [2:0] _5298;
    wire [2:0] _5299;
    wire [2:0] _5306;
    wire [2:0] _5308;
    wire [2:0] _196;
    reg [2:0] g_bitpos;
    reg _4792;
    wire _4451;
    wire _5319;
    wire _5320;
    wire [4:0] _5315;
    wire _5317;
    wire _5312;
    wire _5314;
    wire _5318;
    wire _5321;
    wire [7:0] _5322;
    wire [7:0] _5323;
    wire [7:0] _197;
    reg [7:0] _5311;
    wire _5334;
    wire _5335;
    wire [4:0] _5330;
    wire _5332;
    wire _5327;
    wire _5329;
    wire _5333;
    wire _5336;
    wire [7:0] _5337;
    wire [7:0] _5338;
    wire [7:0] _198;
    reg [7:0] _5326;
    wire _5349;
    wire _5350;
    wire [4:0] _5345;
    wire _5347;
    wire _5342;
    wire _5344;
    wire _5348;
    wire _5351;
    wire [7:0] _5352;
    wire [7:0] _5353;
    wire [7:0] _199;
    reg [7:0] _5341;
    wire _5364;
    wire _5365;
    wire [4:0] _5360;
    wire _5362;
    wire _5357;
    wire _5359;
    wire _5363;
    wire _5366;
    wire [7:0] _5367;
    wire [7:0] _5368;
    wire [7:0] _200;
    reg [7:0] _5356;
    wire [31:0] _5529;
    wire [30:0] _5522;
    wire [31:0] _5524;
    wire _5515;
    wire _5516;
    wire [31:0] _5518;
    wire [30:0] _5512;
    wire [31:0] _5514;
    wire [31:0] _5519;
    wire _5376;
    wire _5377;
    wire [4:0] _5372;
    wire _5374;
    wire _5369;
    wire _5371;
    wire _5375;
    wire _5378;
    wire [7:0] _5379;
    wire [7:0] _5380;
    wire [7:0] _201;
    reg [7:0] _5251;
    wire [5:0] _5252;
    wire [5:0] _5508;
    wire _5509;
    wire _5510;
    wire [9:0] _5503;
    wire _5505;
    wire _5506;
    wire _5388;
    wire _5389;
    wire [4:0] _5384;
    wire _5386;
    wire _5381;
    wire _5383;
    wire _5387;
    wire _5390;
    wire [7:0] _5391;
    wire [7:0] _5392;
    wire [7:0] _202;
    reg [7:0] _2174;
    wire _4357;
    wire _5502;
    wire _5507;
    wire _5511;
    wire [31:0] _5520;
    wire [31:0] _5521;
    wire _5403;
    wire _5404;
    wire [4:0] _5399;
    wire _5401;
    wire _5396;
    wire _5398;
    wire _5402;
    wire _5405;
    wire [7:0] _5406;
    wire [7:0] _5407;
    wire [7:0] _203;
    reg [7:0] _5395;
    wire [5:0] _5422;
    wire [5:0] _5417;
    wire [5:0] _5418;
    wire [5:0] _5419;
    wire [5:0] _5420;
    wire [5:0] _5411;
    wire [5:0] _5412;
    wire [5:0] _5413;
    wire [5:0] _5414;
    wire [5:0] _5415;
    wire [5:0] _5421;
    wire [5:0] _5423;
    wire [5:0] _5425;
    wire [5:0] _204;
    reg [5:0] g_left;
    wire _2217;
    wire _2218;
    wire _4444;
    wire _4443;
    wire _4445;
    wire _4446;
    wire [31:0] _5525;
    wire _2144;
    wire [31:0] _5526;
    wire [31:0] _5527;
    wire _5436;
    wire _5437;
    wire [4:0] _5432;
    wire _5434;
    wire _5429;
    wire _5431;
    wire _5435;
    wire _5438;
    wire [7:0] _5439;
    wire [7:0] _5440;
    wire [7:0] _205;
    reg [7:0] _5428;
    wire _5451;
    wire _5452;
    wire [4:0] _5447;
    wire _5449;
    wire _5444;
    wire _5446;
    wire _5450;
    wire _5453;
    wire [7:0] _5454;
    wire [7:0] _5455;
    wire [7:0] _206;
    reg [7:0] _5443;
    wire _5466;
    wire _5467;
    wire [4:0] _5462;
    wire _5464;
    wire _5459;
    wire _5461;
    wire _5465;
    wire _5468;
    wire [7:0] _5469;
    wire [7:0] _5470;
    wire [7:0] _207;
    reg [7:0] _5458;
    wire _5481;
    wire _5482;
    wire [4:0] _5477;
    wire _5479;
    wire _5474;
    wire _5476;
    wire _5480;
    wire _5483;
    wire [7:0] _5484;
    wire [7:0] _5485;
    wire [7:0] _208;
    reg [7:0] _5473;
    wire [31:0] _5495;
    wire _5492;
    wire _5493;
    wire [31:0] _5496;
    wire [30:0] _5489;
    wire [31:0] _5491;
    wire [31:0] _5497;
    wire [30:0] _5486;
    wire [31:0] _5488;
    wire [31:0] _5498;
    wire [31:0] _5499;
    wire [31:0] _5500;
    wire [31:0] _5501;
    wire [31:0] _5528;
    wire [31:0] _5530;
    wire [31:0] _5532;
    wire [31:0] _209;
    reg [31:0] g_crc;
    wire _4450;
    wire _4452;
    wire _4793;
    wire _4794;
    wire _5533;
    wire _5534;
    wire _5536;
    wire _5538;
    wire _210;
    reg g_last;
    wire _3861;
    wire _3858;
    wire _3862;
    wire _5540;
    wire _5541;
    wire _5542;
    wire _5544;
    wire _211;
    reg g_prev;
    wire _3855;
    wire _5545;
    wire _5546;
    wire _212;
    reg _3851;
    wire _3847;
    wire _5548;
    wire _5550;
    wire _5552;
    wire _213;
    reg _3845;
    wire _3841;
    wire _3842;
    wire _3846;
    wire _3848;
    wire _3852;
    wire _3840;
    wire _3856;
    wire _3863;
    wire _3864;
    wire _3865;
    wire [15:0] _5563;
    wire [15:0] _5554;
    wire [15:0] _5555;
    wire [15:0] _5556;
    wire [15:0] _5557;
    wire [15:0] _5558;
    wire [15:0] _5564;
    wire [15:0] _5566;
    wire [15:0] _214;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2212;
    wire _2219;
    wire [2:0] _5583;
    wire [2:0] _5584;
    wire [2:0] _5602;
    wire [2:0] _5604;
    wire [2:0] _215;
    reg [2:0] g_run;
    wire _2142;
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
    wire [7:0] _216;
    reg [7:0] _2133;
    wire [1:0] _2134;
    wire _2136;
    wire _2137;
    wire _2143;
    wire _3752;
    wire _3753;
    wire _3756;
    wire _2126;
    wire _2127;
    reg _2123;
    wire _2124;
    wire _2116;
    wire _2115;
    wire _2114;
    wire _2113;
    wire _2112;
    wire _2111;
    wire _2110;
    wire _2109;
    wire [2:0] _2108;
    reg _2117;
    reg _2120;
    wire _2125;
    wire _2107;
    wire _2128;
    wire _2207;
    wire _2204;
    wire _2076;
    wire [17:0] _2053;
    wire [18:0] _2047;
    reg [18:0] _2050;
    wire _2051;
    wire _2052;
    wire [18:0] _2054;
    wire [17:0] _2045;
    wire _2043;
    wire _2044;
    wire [18:0] _2046;
    wire _2055;
    wire [17:0] _2040;
    wire _2035;
    wire _2034;
    wire _2036;
    wire [16:0] _2030;
    wire _2023;
    wire [1:0] _2024;
    wire [3:0] _2025;
    wire [7:0] _2026;
    wire [15:0] _2027;
    wire [16:0] _2028;
    wire [16:0] _2021;
    wire [16:0] _2029;
    wire _2014;
    wire _5697;
    wire _5694;
    wire _5695;
    wire _5696;
    wire _2079;
    wire _2080;
    wire [15:0] _2020;
    wire [15:0] _5680;
    wire [15:0] _5681;
    wire [15:0] _5682;
    wire [15:0] _5684;
    wire [15:0] _5686;
    wire _5663;
    wire [16:0] _5655;
    reg [16:0] _5658;
    wire [16:0] _5649;
    wire [16:0] _5651;
    reg [16:0] _5654;
    wire _5627;
    wire _5628;
    wire [4:0] _5623;
    wire _5625;
    wire _5620;
    wire _5622;
    wire _5626;
    wire _5629;
    wire [7:0] _5630;
    wire [7:0] _5631;
    wire [7:0] _217;
    reg [7:0] _5619;
    wire [8:0] _5667;
    wire [7:0] _5669;
    wire [7:0] _5670;
    wire [7:0] _5671;
    wire [7:0] _5673;
    wire [7:0] _218;
    reg [7:0] _5640;
    wire [8:0] _5666;
    wire [8:0] _5668;
    wire _5674;
    wire _5675;
    wire _5676;
    wire _5678;
    wire _219;
    reg g_extra_0;
    wire [16:0] _5659;
    wire [16:0] _5645;
    wire _5660;
    wire _2082;
    wire _2083;
    wire _5643;
    wire _5642;
    wire _5644;
    wire _5661;
    wire _5664;
    wire _5641;
    wire _5665;
    wire [15:0] _5688;
    wire _5636;
    wire _5633;
    wire _5632;
    wire _5634;
    wire _5635;
    wire _5637;
    wire [15:0] _5689;
    wire [15:0] _5691;
    wire [15:0] _220;
    reg [15:0] g_ph;
    wire _2078;
    wire _2008;
    wire _2007;
    wire _2006;
    wire _2005;
    wire _2004;
    wire _2003;
    wire _2002;
    wire _2001;
    reg _2009;
    reg _2012;
    wire _2013;
    wire _2032;
    wire _2033;
    wire _2081;
    wire [17:0] _2072;
    wire _2070;
    wire _2071;
    wire [18:0] _2073;
    wire [17:0] _2068;
    wire [14:0] _2059;
    wire [15:0] _2060;
    reg [15:0] _2063;
    wire [18:0] _2065;
    wire _2066;
    wire _2067;
    wire [18:0] _2069;
    wire _2074;
    wire _5692;
    wire _5693;
    wire _5698;
    wire _5700;
    wire _221;
    reg g_hoff;
    wire _2015;
    wire [16:0] _2031;
    wire [18:0] _2037;
    wire _2038;
    wire _2039;
    wire [18:0] _2041;
    wire [17:0] _1996;
    wire [18:0] _1989;
    wire _5708;
    wire _5709;
    wire [4:0] _5704;
    wire _5706;
    wire _5701;
    wire _5703;
    wire _5707;
    wire _5710;
    wire [7:0] _5711;
    wire [7:0] _5712;
    wire [7:0] _222;
    reg [7:0] _1980;
    wire _5720;
    wire _5721;
    wire [4:0] _5716;
    wire _5718;
    wire _5713;
    wire _5715;
    wire _5719;
    wire _5722;
    wire [7:0] _5723;
    wire [7:0] _5724;
    wire [7:0] _223;
    reg [7:0] _1977;
    wire [15:0] _1981;
    wire [14:0] _1982;
    wire [15:0] _1983;
    wire [18:0] _1984;
    wire [16:0] _1985;
    wire [18:0] _1987;
    wire [18:0] _1990;
    reg [18:0] _1993;
    wire _1994;
    wire _1995;
    wire [18:0] _1997;
    wire _2042;
    wire _2056;
    wire _763;
    wire _1971;
    wire _1970;
    wire _1972;
    wire _2057;
    wire _2075;
    wire _2077;
    wire _2203;
    wire _2205;
    wire _2208;
    wire [1:0] _1964;
    wire _1966;
    wire _1967;
    wire _1968;
    wire _1960;
    reg _1957;
    wire _1950;
    wire _1949;
    wire _1948;
    wire _1947;
    wire _1946;
    wire _1945;
    wire _1944;
    wire _1943;
    wire _5732;
    wire _5733;
    wire [4:0] _5728;
    wire _5730;
    wire _5725;
    wire _5727;
    wire _5731;
    wire _5734;
    wire [7:0] _5735;
    wire [7:0] _5736;
    wire [7:0] _224;
    reg [7:0] _1941;
    wire [2:0] _1942;
    reg _1951;
    reg _1954;
    wire _1958;
    wire _1959;
    wire _1961;
    wire _1969;
    wire _2209;
    wire _1938;
    wire _2210;
    wire _2201;
    wire _5975;
    wire _2399;
    wire _5807;
    wire _5808;
    wire _5804;
    wire _5805;
    wire _5809;
    wire _5811;
    wire _1548;
    wire [11:0] _5762;
    wire [11:0] _5763;
    wire [11:0] _5764;
    wire [11:0] _5765;
    wire [11:0] _5751;
    wire [11:0] _5752;
    wire [11:0] _5766;
    wire [11:0] _225;
    reg [11:0] _5746;
    wire [11:0] _5770;
    wire [11:0] _5771;
    wire [7:0] _5747;
    wire [15:0] _5748;
    wire [11:0] _5749;
    wire [11:0] _5767;
    wire [11:0] _5768;
    wire [11:0] _5769;
    wire [11:0] _5772;
    wire [11:0] _226;
    reg [11:0] _1535;
    wire [12:0] _1536;
    wire _1542;
    wire _1543;
    wire _5778;
    wire _5779;
    wire _5774;
    wire _5776;
    wire _5780;
    wire _227;
    reg _1532;
    wire _5784;
    wire _228;
    reg _5783;
    wire _5785;
    wire _5786;
    wire _229;
    reg _2766;
    wire _5787;
    wire _230;
    wire _1544;
    wire _1545;
    wire _1546;
    wire _5791;
    wire _5792;
    wire _5789;
    wire _5793;
    wire _231;
    reg _5759;
    wire _5760;
    wire _5755;
    wire _5753;
    wire _5756;
    wire _5761;
    wire _5800;
    wire _5801;
    wire _1521;
    wire _1522;
    wire _5796;
    wire _5742;
    wire _5738;
    wire _5739;
    wire _5740;
    wire _5743;
    wire _5798;
    wire _5802;
    wire _232;
    reg _1529;
    wire _1547;
    wire _1549;
    wire _5813;
    wire _5815;
    wire _233;
    reg _2436;
    wire _2431;
    wire _2432;
    wire _2428;
    wire _2429;
    wire _2430;
    wire _2433;
    wire f_pkt_gh;
    wire _5955;
    wire _5953;
    wire _5947;
    wire _2423;
    wire _2424;
    wire _1920;
    wire _1921;
    wire [12:0] _1915;
    wire _5823;
    wire _5824;
    wire [4:0] _5819;
    wire _5821;
    wire _5816;
    wire _5818;
    wire _5822;
    wire _5825;
    wire [7:0] _5826;
    wire [7:0] _5827;
    wire [7:0] _234;
    reg [7:0] _1911;
    wire _5835;
    wire _5836;
    wire [4:0] _5831;
    wire _5833;
    wire _5828;
    wire _5830;
    wire _5834;
    wire _5837;
    wire [7:0] _5838;
    wire [7:0] _5839;
    wire [7:0] _235;
    reg [7:0] _1908;
    wire [15:0] _1912;
    wire [11:0] _1913;
    wire [12:0] _1914;
    wire [12:0] f_pkt_addr1;
    wire _1917;
    wire _1918;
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
    wire [7:0] _236;
    reg [7:0] _1902;
    wire [15:0] _1903;
    wire [11:0] _1904;
    wire [11:0] _5865;
    wire [11:0] _5862;
    wire _5860;
    wire [11:0] _5863;
    wire _1893;
    wire f_pkt_wr1;
    wire _5853;
    wire _5855;
    wire _5857;
    wire _237;
    reg f_pkt_wv1;
    wire _1872;
    wire _1895;
    wire _1867;
    wire _1861;
    wire [2:0] _1855;
    wire _1850;
    wire g_tx_bit_0;
    wire _1851;
    wire _1852;
    wire _1853;
    wire [2:0] _1856;
    wire _1858;
    wire _1859;
    wire _1820;
    wire _1860;
    wire _1862;
    reg _1865;
    wire _1813;
    wire g_rx_push;
    reg _1817;
    wire _1866;
    wire f_pkt_push1;
    wire _1896;
    wire f_pkt_acc1;
    wire [11:0] _5866;
    wire [11:0] _5868;
    wire [11:0] _238;
    reg [11:0] _1899;
    wire _1905;
    wire _1919;
    wire _1922;
    wire _5875;
    wire _5877;
    wire _5879;
    wire _239;
    reg _2419;
    wire _2420;
    wire _2415;
    wire _5881;
    wire _5883;
    wire _240;
    reg _2408;
    wire _2404;
    wire _2405;
    wire _2409;
    wire _2411;
    wire _2416;
    wire _2421;
    wire f_pkt_tx_req1;
    wire _2425;
    wire _2272;
    wire _2273;
    wire [12:0] _2267;
    wire _5891;
    wire _5892;
    wire [4:0] _5887;
    wire _5889;
    wire _5884;
    wire _5886;
    wire _5890;
    wire _5893;
    wire [7:0] _5894;
    wire [7:0] _5895;
    wire [7:0] _241;
    reg [7:0] _2263;
    wire _5903;
    wire _5904;
    wire [4:0] _5899;
    wire _5901;
    wire _5896;
    wire _5898;
    wire _5902;
    wire _5905;
    wire [7:0] _5906;
    wire [7:0] _5907;
    wire [7:0] _242;
    reg [7:0] _2260;
    wire [15:0] _2264;
    wire [11:0] _2265;
    wire [12:0] _2266;
    wire [12:0] f_pkt_addr0;
    wire _2269;
    wire _2270;
    wire _5915;
    wire _5916;
    wire [4:0] _5911;
    wire _5913;
    wire _5908;
    wire _5910;
    wire _5914;
    wire _5917;
    wire [7:0] _5918;
    wire [7:0] _5919;
    wire [7:0] _243;
    reg [7:0] _2254;
    wire [15:0] _2255;
    wire [11:0] _2256;
    wire [11:0] _5927;
    wire [11:0] _5924;
    wire _5922;
    wire [11:0] _5925;
    wire [11:0] _5928;
    wire [11:0] _5930;
    wire [11:0] _244;
    reg [11:0] _2251;
    wire _2257;
    wire _2271;
    wire _2274;
    wire _2394;
    wire _2389;
    wire _2384;
    wire _5938;
    wire _5940;
    wire _245;
    reg _2382;
    wire _2378;
    wire _2379;
    wire _2383;
    wire _2385;
    wire _2390;
    wire _2395;
    wire f_pkt_tx_req0;
    wire _2401;
    wire _2402;
    wire _2403;
    wire f_pkt_g1;
    wire [1:0] _5943;
    wire [1:0] _5945;
    wire [1:0] _246;
    reg [1:0] _1891;
    wire _2245;
    wire _1887;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2243;
    wire _2247;
    wire _2238;
    wire f_pkt_push0;
    wire _2248;
    wire f_pkt_acc0;
    wire _5949;
    wire _5951;
    wire _247;
    reg f_pkt_wv0;
    wire _2397;
    wire _2398;
    wire _5952;
    wire _5954;
    wire _5956;
    wire _5958;
    wire _248;
    reg _1875;
    wire _2376;
    wire _1877;
    wire f_fetch_rd;
    wire _1879;
    wire _1886;
    wire _2375;
    wire _2377;
    wire f_pkt_g0;
    wire _5959;
    wire _5961;
    wire _5963;
    wire _249;
    reg _2393;
    wire _5968;
    wire _5964;
    wire _5965;
    wire _5966;
    wire _5970;
    wire _5921;
    wire _5972;
    wire _5934;
    wire _5932;
    wire _5935;
    wire _5936;
    wire _5974;
    wire _250;
    reg _2388;
    wire _5976;
    wire _251;
    wire _2196;
    wire _5984;
    wire _5985;
    wire [4:0] _5980;
    wire _5982;
    wire _5977;
    wire _5979;
    wire _5983;
    wire _5986;
    wire [7:0] _5987;
    wire [7:0] _5988;
    wire [7:0] _252;
    reg [7:0] _2194;
    wire _2195;
    wire _2197;
    wire _1963;
    wire _2198;
    wire _2199;
    wire _2200;
    wire _2202;
    wire _2211;
    wire _3757;
    wire _3763;
    wire _3767;
    wire _3784;
    wire _3749;
    wire _3747;
    wire _3750;
    wire _5989;
    wire _5990;
    wire _253;
    wire _5992;
    wire [4:0] _5995;
    wire [4:0] _254;
    reg [4:0] _4518;
    reg [8:0] _4728;
    wire [7:0] _4729;
    wire _4825;
    wire _4826;
    wire [7:0] _4827;
    wire _255;
    wire _3776;
    wire _3774;
    wire _3775;
    wire _3777;
    wire [7:0] _4829;
    wire [6:0] _6002;
    wire [7:0] _6003;
    wire [6:0] _6000;
    wire [7:0] _6001;
    wire [7:0] _6004;
    wire [7:0] _6005;
    wire [7:0] _6006;
    wire [7:0] _6007;
    wire [7:0] _6008;
    wire [7:0] _5996;
    wire [7:0] _5997;
    wire [7:0] _5998;
    wire [7:0] _5999;
    wire [7:0] _6009;
    wire [7:0] _256;
    reg [7:0] g_byte_0;
    wire [7:0] _4830;
    wire _4831;
    wire [7:0] _4839;
    wire _4824;
    wire [7:0] _4840;
    wire _4841;
    wire [2:0] _6017;
    wire [5:0] _1804;
    wire [5:0] _1800;
    wire _1805;
    wire _1806;
    wire [9:0] _1796;
    wire _1798;
    wire _1799;
    wire _1807;
    wire _1808;
    wire [2:0] _6018;
    wire [2:0] _6019;
    wire [2:0] _6020;
    wire [2:0] _6021;
    wire [2:0] _6011;
    wire [2:0] _6012;
    wire [2:0] _6013;
    wire [2:0] _6014;
    wire [2:0] _6015;
    wire [2:0] _6022;
    wire [2:0] _6024;
    wire [2:0] _257;
    reg [2:0] g_bitpos_0;
    reg _4849;
    wire _4311;
    wire _6035;
    wire _6036;
    wire [4:0] _6031;
    wire _6033;
    wire _6028;
    wire _6030;
    wire _6034;
    wire _6037;
    wire [7:0] _6038;
    wire [7:0] _6039;
    wire [7:0] _258;
    reg [7:0] _6027;
    wire _6050;
    wire _6051;
    wire [4:0] _6046;
    wire _6048;
    wire _6043;
    wire _6045;
    wire _6049;
    wire _6052;
    wire [7:0] _6053;
    wire [7:0] _6054;
    wire [7:0] _259;
    reg [7:0] _6042;
    wire _6065;
    wire _6066;
    wire [4:0] _6061;
    wire _6063;
    wire _6058;
    wire _6060;
    wire _6064;
    wire _6067;
    wire [7:0] _6068;
    wire [7:0] _6069;
    wire [7:0] _260;
    reg [7:0] _6057;
    wire _6080;
    wire _6081;
    wire [4:0] _6076;
    wire _6078;
    wire _6073;
    wire _6075;
    wire _6079;
    wire _6082;
    wire [7:0] _6083;
    wire [7:0] _6084;
    wire [7:0] _261;
    reg [7:0] _6072;
    wire [31:0] _6245;
    wire [30:0] _6238;
    wire [31:0] _6240;
    wire _6231;
    wire _6232;
    wire [31:0] _6234;
    wire [30:0] _6228;
    wire [31:0] _6230;
    wire [31:0] _6235;
    wire _6092;
    wire _6093;
    wire [4:0] _6088;
    wire _6090;
    wire _6085;
    wire _6087;
    wire _6091;
    wire _6094;
    wire [7:0] _6095;
    wire [7:0] _6096;
    wire [7:0] _262;
    reg [7:0] _5012;
    wire [5:0] _5013;
    wire [5:0] _6224;
    wire _6225;
    wire _6226;
    wire [9:0] _6219;
    wire _6221;
    wire _6222;
    wire _6104;
    wire _6105;
    wire [4:0] _6100;
    wire _6102;
    wire _6097;
    wire _6099;
    wire _6103;
    wire _6106;
    wire [7:0] _6107;
    wire [7:0] _6108;
    wire [7:0] _263;
    reg [7:0] _1803;
    wire _4217;
    wire _6218;
    wire _6223;
    wire _6227;
    wire [31:0] _6236;
    wire _1774;
    wire _1795;
    wire [31:0] _6237;
    wire _6119;
    wire _6120;
    wire [4:0] _6115;
    wire _6117;
    wire _6112;
    wire _6114;
    wire _6118;
    wire _6121;
    wire [7:0] _6122;
    wire [7:0] _6123;
    wire [7:0] _264;
    reg [7:0] _6111;
    wire [5:0] _6138;
    wire [5:0] _6133;
    wire [5:0] _6134;
    wire [5:0] _6135;
    wire [5:0] _6136;
    wire [5:0] _6127;
    wire [5:0] _6128;
    wire [5:0] _6129;
    wire [5:0] _6130;
    wire [5:0] _6131;
    wire [5:0] _6137;
    wire [5:0] _6139;
    wire [5:0] _6141;
    wire [5:0] _265;
    reg [5:0] g_left_0;
    wire _1846;
    wire _1847;
    wire _4304;
    wire _4303;
    wire _4305;
    wire _4306;
    wire [31:0] _6241;
    wire _1773;
    wire [31:0] _6242;
    wire [31:0] _6243;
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
    wire [7:0] _266;
    reg [7:0] _6144;
    wire _6167;
    wire _6168;
    wire [4:0] _6163;
    wire _6165;
    wire _6160;
    wire _6162;
    wire _6166;
    wire _6169;
    wire [7:0] _6170;
    wire [7:0] _6171;
    wire [7:0] _267;
    reg [7:0] _6159;
    wire _6182;
    wire _6183;
    wire [4:0] _6178;
    wire _6180;
    wire _6175;
    wire _6177;
    wire _6181;
    wire _6184;
    wire [7:0] _6185;
    wire [7:0] _6186;
    wire [7:0] _268;
    reg [7:0] _6174;
    wire _6197;
    wire _6198;
    wire [4:0] _6193;
    wire _6195;
    wire _6190;
    wire _6192;
    wire _6196;
    wire _6199;
    wire [7:0] _6200;
    wire [7:0] _6201;
    wire [7:0] _269;
    reg [7:0] _6189;
    wire [31:0] _6211;
    wire _6208;
    wire _6209;
    wire [31:0] _6212;
    wire [30:0] _6205;
    wire [31:0] _6207;
    wire [31:0] _6213;
    wire [30:0] _6202;
    wire [31:0] _6204;
    wire [31:0] _6214;
    wire [31:0] _6215;
    wire [31:0] _6216;
    wire [31:0] _6217;
    wire [31:0] _6244;
    wire [31:0] _6246;
    wire [31:0] _6248;
    wire [31:0] _270;
    reg [31:0] g_crc_0;
    wire _4310;
    wire _4312;
    wire _4850;
    wire _4851;
    wire _6249;
    wire _6250;
    wire _6252;
    wire _6254;
    wire _271;
    reg g_last_0;
    wire _3918;
    wire _3915;
    wire _3919;
    wire _6256;
    wire _6257;
    wire _6258;
    wire _6260;
    wire _272;
    reg g_prev_0;
    wire _3912;
    wire _6261;
    wire _6262;
    wire _273;
    reg _3908;
    wire _3904;
    wire _6264;
    wire _6266;
    wire _6268;
    wire _274;
    reg _3902;
    wire _3898;
    wire _3899;
    wire _3903;
    wire _3905;
    wire _3909;
    wire _3897;
    wire _3913;
    wire _3920;
    wire _3921;
    wire _3922;
    wire [15:0] _6279;
    wire [15:0] _6270;
    wire [15:0] _6271;
    wire [15:0] _6272;
    wire [15:0] _6273;
    wire [15:0] _6274;
    wire [15:0] _6280;
    wire [15:0] _6282;
    wire [15:0] _275;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1841;
    wire _1848;
    wire [2:0] _6299;
    wire [2:0] _6300;
    wire [2:0] _6318;
    wire [2:0] _6320;
    wire [2:0] _276;
    reg [2:0] g_run_0;
    wire _1771;
    wire _6328;
    wire _6329;
    wire [4:0] _6324;
    wire _6326;
    wire _6321;
    wire _6323;
    wire _6327;
    wire _6330;
    wire [7:0] _6331;
    wire [7:0] _6332;
    wire [7:0] _277;
    reg [7:0] _1762;
    wire [1:0] _1763;
    wire _1765;
    wire _1766;
    wire _1772;
    wire _3768;
    wire _3769;
    wire _3772;
    wire _1755;
    wire _1756;
    reg _1752;
    wire _1753;
    wire _1745;
    wire _1744;
    wire _1743;
    wire _1742;
    wire _1741;
    wire _1740;
    wire _1739;
    wire _1738;
    wire [2:0] _1737;
    reg _1746;
    reg _1749;
    wire _1754;
    wire _1736;
    wire _1757;
    wire _1836;
    wire _1711;
    wire _1712;
    wire _1833;
    wire _1832;
    wire _1834;
    wire _1837;
    wire _1838;
    wire _1839;
    wire _1830;
    wire _1829;
    wire _1831;
    wire _1840;
    wire _3773;
    wire _3779;
    wire _6333;
    wire _6334;
    wire _6335;
    wire _6339;
    wire _5859;
    wire _6341;
    wire _5872;
    wire _5870;
    wire _5873;
    wire _5874;
    wire _6343;
    wire _278;
    reg _2414;
    wire _6345;
    wire _279;
    wire _1825;
    wire _6353;
    wire _6354;
    wire [4:0] _6349;
    wire _6351;
    wire _6346;
    wire _6348;
    wire _6352;
    wire _6355;
    wire [7:0] _6356;
    wire [7:0] _6357;
    wire [7:0] _280;
    reg [7:0] _1823;
    wire _1824;
    wire _1826;
    wire _1827;
    wire _1828;
    wire _4894;
    wire _4893;
    wire _4895;
    wire _4896;
    wire _4898;
    wire [15:0] _6368;
    wire [15:0] _6370;
    wire [15:0] _281;
    reg [15:0] g_ph_0;
    wire _1707;
    wire _1637;
    wire _1636;
    wire _1635;
    wire _1634;
    wire _1633;
    wire _1632;
    wire _1631;
    wire [7:0] _283;
    reg [7:0] _1629;
    wire _1630;
    reg _1638;
    reg _1641;
    wire _1642;
    wire _1661;
    wire _1662;
    wire _1710;
    wire [17:0] _1701;
    wire _1699;
    wire _1700;
    wire [18:0] _1702;
    wire [17:0] _1697;
    wire [14:0] _1688;
    wire [15:0] _1689;
    reg [15:0] _1692;
    wire [18:0] _1694;
    wire _1695;
    wire _1696;
    wire [18:0] _1698;
    wire _1703;
    wire _6371;
    wire _6372;
    wire _6377;
    wire _6379;
    wire _284;
    reg g_hoff_0;
    wire _1644;
    wire [16:0] _1660;
    wire [18:0] _1666;
    wire _1667;
    wire _1668;
    wire [18:0] _1670;
    wire [17:0] _1622;
    wire [18:0] _1615;
    wire _6387;
    wire _6388;
    wire [4:0] _6383;
    wire _6385;
    wire _6380;
    wire _6382;
    wire _6386;
    wire _6389;
    wire [7:0] _6390;
    wire [7:0] _6391;
    wire [7:0] _285;
    reg [7:0] _1606;
    wire _6399;
    wire _6400;
    wire [4:0] _6395;
    wire _6397;
    wire _6392;
    wire _6394;
    wire _6398;
    wire _6401;
    wire [7:0] _6402;
    wire [7:0] _6403;
    wire [7:0] _286;
    reg [7:0] _1603;
    wire [15:0] _1607;
    wire [14:0] _1608;
    wire [15:0] _1609;
    wire [18:0] _1610;
    wire [16:0] _1611;
    wire [18:0] _1613;
    wire [18:0] _1616;
    reg [18:0] _1619;
    wire _1620;
    wire _1621;
    wire [18:0] _1623;
    wire _1671;
    wire _1685;
    wire _777;
    wire _1597;
    wire _1596;
    wire _1598;
    wire _1686;
    wire _1704;
    wire _1706;
    wire _1732;
    wire [1:0] _1590;
    wire _1592;
    wire _1593;
    wire _1594;
    wire _1586;
    reg _1583;
    wire _1576;
    wire _1575;
    wire _1574;
    wire _1573;
    wire _1572;
    wire _1571;
    wire _1570;
    wire _1569;
    wire _6411;
    wire _6412;
    wire [4:0] _6407;
    wire _6409;
    wire _6404;
    wire _6406;
    wire _6410;
    wire _6413;
    wire [7:0] _6414;
    wire [7:0] _6415;
    wire [7:0] _287;
    reg [7:0] _1567;
    wire [2:0] _1568;
    reg _1577;
    reg _1580;
    wire _1584;
    wire _1585;
    wire _1587;
    wire _1595;
    wire _1735;
    wire _1564;
    wire _1758;
    wire _6423;
    wire _6424;
    wire [4:0] _6419;
    wire _6421;
    wire _6416;
    wire _6418;
    wire _6422;
    wire _6425;
    wire [7:0] _6426;
    wire [7:0] _6427;
    wire [7:0] _288;
    reg [7:0] _1561;
    wire _1562;
    wire _1558;
    wire _1563;
    wire _1759;
    wire [1:0] _6489;
    wire _1819;
    wire [1:0] _6491;
    wire _6125;
    wire [1:0] _6498;
    wire _3874;
    wire [1:0] _6505;
    wire _3607;
    wire _3608;
    wire [1:0] _6507;
    wire [1:0] _289;
    reg [1:0] g_mode;
    wire _1589;
    wire _2410;
    wire [1:0] _6508;
    wire [1:0] _290;
    wire _6516;
    wire _6517;
    wire [4:0] _6512;
    wire _6514;
    wire _6509;
    wire _6511;
    wire _6515;
    wire _6518;
    wire [7:0] _6519;
    wire _4031;
    wire _4032;
    wire [7:0] _6520;
    wire [7:0] _291;
    reg [7:0] _1935;
    wire _1936;
    wire _3818;
    wire _3819;
    wire _3821;
    wire _3823;
    wire _3827;
    wire _3828;
    wire _3831;
    wire [1:0] _6534;
    wire [1:0] _6586;
    wire _2190;
    wire [1:0] _6588;
    wire _5409;
    wire [1:0] _6595;
    wire _3817;
    wire [1:0] _6602;
    wire [2:0] _2528;
    wire [2:0] _2527;
    wire [2:0] _2526;
    wire [2:0] _2525;
    reg [2:0] _2529;
    wire _2521;
    wire _2520;
    wire _2519;
    wire _2518;
    reg _2522;
    wire _6521;
    wire _6522;
    wire [2:0] _6524;
    wire [2:0] _292;
    wire _3565;
    wire _3566;
    wire [1:0] _6604;
    wire [1:0] _293;
    reg [1:0] g_mode_0;
    wire _1932;
    wire _1937;
    wire _2130;
    wire _2145;
    wire _2166;
    wire _2179;
    wire g_rx_push_0;
    reg _2188;
    wire _2237;
    wire _3558;
    wire _4502;
    wire [5:0] _6607;
    wire _6606;
    wire [5:0] _6608;
    wire [5:0] _6609;
    wire [5:0] _294;
    reg [5:0] _1360;
    wire _3559;
    wire _4503;
    wire _295;
    wire _4532;
    wire _4534;
    wire _6610;
    wire [5:0] _6616;
    reg [5:0] _6619;
    wire [5:0] _296;
    wire f_tx_empty;
    wire _6626;
    wire _6628;
    wire _6623;
    wire [1:0] _3744;
    wire [111:0] _863;
    wire [1:0] _3742;
    wire [111:0] _857;
    wire [1:0] _3741;
    wire [1:0] _3740;
    wire [1:0] _3739;
    reg [1:0] _3743;
    wire [1:0] f_a_tx_op;
    wire _6621;
    wire _6624;
    wire _6625;
    wire _6629;
    wire _297;
    reg f_tx_last;
    wire _971;
    wire _970;
    wire _972;
    wire _973;
    wire _974;
    wire [3:0] _968;
    reg _975;
    wire _976;
    wire [15:0] _963;
    wire _965;
    wire [15:0] _954;
    wire [16:0] _955;
    wire [16:0] _956;
    reg [16:0] _959;
    wire _960;
    wire _961;
    wire [15:0] _950;
    wire _952;
    wire [16:0] _943;
    wire [15:0] _901;
    wire [16:0] _902;
    wire [16:0] _944;
    reg [16:0] _947;
    wire [16:0] _899;
    wire _948;
    wire _949;
    wire _953;
    wire _962;
    wire [15:0] _6650;
    wire [15:0] _6644;
    wire _6640;
    wire _6641;
    wire _6642;
    wire [15:0] _6645;
    wire _6637;
    wire _6638;
    wire [15:0] _6651;
    wire [15:0] _6653;
    wire [15:0] _298;
    reg [15:0] _417;
    wire _1204;
    wire [2:0] _1206;
    wire _1201;
    wire [2:0] _1203;
    wire _1207;
    wire [2:0] _1208;
    wire _1196;
    wire [2:0] _1198;
    wire _1193;
    wire [2:0] _1195;
    wire _1199;
    wire [2:0] _1200;
    wire _1209;
    wire [2:0] _1210;
    wire _1186;
    wire [2:0] _1188;
    wire _1183;
    wire [2:0] _1185;
    wire _1189;
    wire [2:0] _1190;
    wire _1178;
    wire [2:0] _1180;
    wire [111:0] _1173;
    wire [7:0] _1174;
    wire _1175;
    wire [2:0] _1177;
    wire _1181;
    wire [2:0] _1182;
    wire _1191;
    wire [2:0] _1192;
    wire _1211;
    wire [2:0] _1212;
    reg [2:0] f_adjage3;
    wire _1077;
    wire [2:0] _1079;
    wire _1074;
    wire [2:0] _1076;
    wire _1080;
    wire [2:0] _1081;
    wire _1069;
    wire [2:0] _1071;
    wire _1066;
    wire [2:0] _1068;
    wire _1072;
    wire [2:0] _1073;
    wire _1082;
    wire [2:0] _1083;
    wire _1059;
    wire [2:0] _1061;
    wire _1056;
    wire [2:0] _1058;
    wire _1062;
    wire [2:0] _1063;
    wire _1051;
    wire [2:0] _1053;
    wire [111:0] _1043;
    wire [7:0] _1047;
    wire _1048;
    wire [2:0] _1050;
    wire _1054;
    wire [2:0] _1055;
    wire _1064;
    wire [2:0] _1065;
    wire _1084;
    wire [2:0] _1085;
    reg [2:0] f_adjage2;
    wire _934;
    wire [2:0] _936;
    wire _931;
    wire [2:0] _933;
    wire _937;
    wire [2:0] _938;
    wire _926;
    wire [2:0] _928;
    wire _923;
    wire [2:0] _925;
    wire _929;
    wire [2:0] _930;
    wire _939;
    wire [2:0] _940;
    wire _916;
    wire [2:0] _918;
    wire _913;
    wire [2:0] _915;
    wire _919;
    wire [2:0] _920;
    wire _908;
    wire [2:0] _910;
    wire [111:0] _900;
    wire [7:0] _904;
    wire _905;
    wire [2:0] _907;
    wire _911;
    wire [2:0] _912;
    wire _921;
    wire [2:0] _922;
    wire _941;
    wire [2:0] _942;
    reg [2:0] f_adjage1;
    wire [2:0] _676;
    wire [2:0] _673;
    wire _6655;
    wire [2:0] _6657;
    wire _6654;
    wire [2:0] _6658;
    wire [2:0] _299;
    reg [2:0] f_tage0;
    wire _668;
    wire _669;
    wire _663;
    wire _670;
    wire _671;
    wire [2:0] _674;
    wire _660;
    wire _661;
    wire _659;
    wire _662;
    wire [2:0] _677;
    wire _656;
    wire _657;
    wire [2:0] _678;
    wire _654;
    wire [2:0] _679;
    wire [2:0] _650;
    wire [2:0] _647;
    wire _6660;
    wire [2:0] _6662;
    wire _6659;
    wire [2:0] _6663;
    wire [2:0] _300;
    reg [2:0] f_tage1;
    wire _642;
    wire _643;
    wire _637;
    wire _644;
    wire _645;
    wire [2:0] _648;
    wire _634;
    wire _635;
    wire _633;
    wire _636;
    wire [2:0] _651;
    wire _630;
    wire _631;
    wire [2:0] _652;
    wire _628;
    wire [2:0] _653;
    wire _680;
    wire [2:0] _681;
    wire [2:0] _622;
    wire [2:0] _619;
    wire _6665;
    wire [2:0] _6667;
    wire _6664;
    wire [2:0] _6668;
    wire [2:0] _301;
    reg [2:0] f_tage2;
    wire _614;
    wire _615;
    wire _609;
    wire _616;
    wire _617;
    wire [2:0] _620;
    wire _606;
    wire _607;
    wire _605;
    wire _608;
    wire [2:0] _623;
    wire _602;
    wire _603;
    wire [2:0] _624;
    wire _600;
    wire [2:0] _625;
    wire [2:0] _596;
    wire [2:0] _593;
    wire _6670;
    wire [2:0] _6672;
    wire _6669;
    wire [2:0] _6673;
    wire [2:0] _302;
    reg [2:0] f_tage3;
    wire _588;
    wire _589;
    wire _583;
    wire _590;
    wire _591;
    wire [2:0] _594;
    wire _580;
    wire _581;
    wire _579;
    wire _582;
    wire [2:0] _597;
    wire _576;
    wire _577;
    wire [2:0] _598;
    wire _574;
    wire [2:0] _599;
    wire _626;
    wire [2:0] _627;
    wire _682;
    wire [2:0] _683;
    wire [2:0] _566;
    wire [2:0] _563;
    wire _6675;
    wire [2:0] _6677;
    wire _6674;
    wire [2:0] _6678;
    wire [2:0] _303;
    reg [2:0] f_tage4;
    wire _558;
    wire _559;
    wire _553;
    wire _560;
    wire _561;
    wire [2:0] _564;
    wire _550;
    wire _551;
    wire _549;
    wire _552;
    wire [2:0] _567;
    wire _546;
    wire _547;
    wire [2:0] _568;
    wire _544;
    wire [2:0] _569;
    wire [2:0] _540;
    wire [2:0] _537;
    wire _6680;
    wire [2:0] _6682;
    wire _6679;
    wire [2:0] _6683;
    wire [2:0] _304;
    reg [2:0] f_tage5;
    wire _532;
    wire _533;
    wire _527;
    wire _534;
    wire _535;
    wire [2:0] _538;
    wire _524;
    wire _525;
    wire _523;
    wire _526;
    wire [2:0] _541;
    wire _520;
    wire _521;
    wire [2:0] _542;
    wire _518;
    wire [2:0] _543;
    wire _570;
    wire [2:0] _571;
    wire [2:0] _512;
    wire [2:0] _509;
    wire _6685;
    wire [2:0] _6687;
    wire _6684;
    wire [2:0] _6688;
    wire [2:0] _305;
    reg [2:0] f_tage6;
    wire _504;
    wire _505;
    wire _499;
    wire _506;
    wire _507;
    wire [2:0] _510;
    wire _496;
    wire _497;
    wire _495;
    wire _498;
    wire [2:0] _513;
    wire _492;
    wire _493;
    wire [2:0] _514;
    wire _490;
    wire [2:0] _515;
    wire [2:0] _486;
    wire [2:0] _483;
    wire _6690;
    wire [2:0] _6692;
    wire _6689;
    wire [2:0] _6693;
    wire [2:0] _306;
    reg [2:0] f_tage7;
    wire _464;
    wire _465;
    wire _459;
    wire _466;
    wire _481;
    wire [2:0] _484;
    wire _456;
    wire _457;
    wire _455;
    wire _458;
    wire [2:0] _487;
    wire _452;
    wire _453;
    wire [2:0] _488;
    wire _6696;
    wire [127:0] _6697;
    wire _6694;
    wire [127:0] _6698;
    wire [127:0] _307;
    reg [127:0] _374;
    wire _441;
    wire _442;
    wire [127:0] _443;
    wire _6701;
    wire [127:0] _6702;
    wire _6699;
    wire [127:0] _6703;
    wire [127:0] _308;
    reg [127:0] _371;
    wire _437;
    wire _438;
    wire [127:0] _439;
    wire _6706;
    wire [127:0] _6707;
    wire _6704;
    wire [127:0] _6708;
    wire [127:0] _309;
    reg [127:0] _368;
    wire _433;
    wire _434;
    wire [127:0] _435;
    wire _429;
    wire _430;
    wire [127:0] _431;
    wire [511:0] _444;
    wire [111:0] _445;
    wire [7:0] _449;
    wire _450;
    wire [2:0] _489;
    wire _516;
    wire [2:0] _517;
    wire _572;
    wire [2:0] _573;
    wire _684;
    wire [2:0] _685;
    reg [2:0] f_adjage0;
    reg [2:0] _6647;
    wire [2:0] _6649;
    wire [15:0] _6723;
    wire [15:0] _6720;
    wire _6716;
    wire _6717;
    wire [8:0] _478;
    wire _479;
    wire [5:0] _476;
    wire [5:0] _475;
    wire _477;
    wire [8:0] _6709;
    wire [8:0] _6710;
    wire [8:0] _6712;
    wire [8:0] _310;
    reg [8:0] _471;
    wire [2:0] _472;
    wire _474;
    wire [1:0] _468;
    reg f_tick;
    wire _6718;
    wire [15:0] _6721;
    wire _6713;
    wire _6714;
    wire [15:0] _6724;
    wire [15:0] _6726;
    wire [15:0] _311;
    reg [15:0] _414;
    wire [1:0] _895;
    reg [15:0] _896;
    wire _898;
    wire _966;
    reg [7:0] _399;
    wire [7:0] f_chg_now;
    wire _6728;
    wire [7:0] _6730;
    wire _6727;
    wire [7:0] _6731;
    wire [7:0] _6733;
    wire [7:0] _312;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _889;
    wire _891;
    wire _892;
    wire [7:0] f_chgmask1;
    wire _888;
    wire _893;
    wire [7:0] _882;
    wire [7:0] _880;
    wire [7:0] _314;
    reg [7:0] _380;
    reg [7:0] _383;
    wire [7:0] _881;
    wire [7:0] _883;
    wire _885;
    wire [111:0] _851;
    wire f_valid1;
    wire _886;
    wire _894;
    wire _967;
    wire _977;
    wire _1016;
    wire _1017;
    wire _1021;
    wire f_fire1;
    wire [1:0] _1170;
    wire [1:0] f_winner;
    reg [2:0] _6634;
    wire [2:0] f_a_rst;
    wire _6734;
    wire _2489;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6735;
    wire [15:0] _6745;
    wire [15:0] _6747;
    wire [15:0] _315;
    reg [15:0] f_clk0;
    wire [1:0] _2700;
    reg [15:0] _2701;
    wire [15:0] _2699;
    wire _2702;
    wire [63:0] _467;
    wire _2697;
    wire _2695;
    wire _2696;
    wire _2698;
    wire _2703;
    wire _2708;
    wire _2730;
    wire f_viol_now;
    wire [2:0] _6753;
    wire [2:0] _6756;
    wire _6749;
    wire [2:0] _6757;
    wire _6748;
    wire [2:0] _6760;
    wire [2:0] _6762;
    wire [2:0] _316;
    reg [2:0] f_beat;
    wire _6765;
    wire [127:0] _6766;
    wire _6763;
    wire [127:0] _6767;
    wire [127:0] _317;
    reg [127:0] _365;
    wire [511:0] _375;
    wire [111:0] _376;
    wire f_valid0;
    wire _390;
    wire _407;
    wire _710;
    wire _789;
    wire _836;
    wire f_in_eval;
    wire _837;
    wire _846;
    wire f_fire0;
    wire _1256;
    wire _1257;
    wire _1357;
    wire [1:0] _7031;
    wire _7016;
    wire [1:0] _7018;
    wire _7014;
    wire [1:0] _7032;
    wire _7013;
    wire [1:0] _7035;
    wire _6770;
    wire _6769;
    wire _6771;
    wire _6772;
    wire _318;
    reg _2487;
    wire [1:0] _7037;
    wire [5:0] _6775;
    wire _6774;
    wire [5:0] _6776;
    wire [5:0] _6777;
    wire [5:0] _319;
    reg [5:0] _2480;
    wire [6:0] _2481;
    wire _2482;
    wire [5:0] _6780;
    wire _6779;
    wire [5:0] _6781;
    wire [5:0] _6782;
    wire [5:0] _320;
    reg [5:0] _2475;
    wire gnd;
    wire [6:0] _2476;
    wire _2477;
    wire _2483;
    wire [7:0] _6789;
    wire [7:0] _6790;
    wire [7:0] _321;
    reg [7:0] _6785;
    wire [7:0] _6797;
    wire [7:0] _6798;
    wire [7:0] _322;
    reg [7:0] _6793;
    wire [7:0] _6805;
    wire [7:0] _6806;
    wire [7:0] _323;
    reg [7:0] _6801;
    wire [7:0] _6813;
    wire [7:0] _6814;
    wire [7:0] _324;
    reg [7:0] _6809;
    wire [31:0] _7002;
    wire [31:0] _7000;
    wire [31:0] _6929;
    wire [30:0] _6927;
    wire [31:0] _6928;
    wire [31:0] _6930;
    wire [30:0] _6924;
    wire [31:0] _6925;
    wire [30:0] _6917;
    wire [31:0] _6918;
    wire [31:0] _6920;
    wire [30:0] _6914;
    wire [31:0] _6915;
    wire [30:0] _6907;
    wire [31:0] _6908;
    wire [31:0] _6910;
    wire [30:0] _6904;
    wire [31:0] _6905;
    wire [30:0] _6897;
    wire [31:0] _6898;
    wire [31:0] _6900;
    wire [30:0] _6894;
    wire [31:0] _6895;
    wire [30:0] _6887;
    wire [31:0] _6888;
    wire [31:0] _6890;
    wire [30:0] _6884;
    wire [31:0] _6885;
    wire [30:0] _6877;
    wire [31:0] _6878;
    wire [31:0] _6880;
    wire [30:0] _6874;
    wire [31:0] _6875;
    wire [30:0] _6867;
    wire [31:0] _6868;
    wire [31:0] _6870;
    wire [30:0] _6864;
    wire [31:0] _6865;
    wire [30:0] _6857;
    wire [31:0] _6858;
    wire [31:0] _6860;
    wire [30:0] _6854;
    wire [31:0] _6855;
    wire [7:0] _6848;
    wire [7:0] _6847;
    wire [7:0] _6846;
    wire [7:0] _6845;
    wire [7:0] _6844;
    wire [7:0] _6843;
    wire [7:0] _6842;
    wire [7:0] _6841;
    wire [7:0] _6840;
    wire [7:0] _6839;
    wire [7:0] _6838;
    wire [7:0] _6837;
    wire [7:0] _6836;
    wire [7:0] _6835;
    wire [7:0] _6834;
    wire [127:0] _326;
    wire [7:0] _6833;
    wire [12:0] _6830;
    wire [12:0] _6831;
    wire [3:0] _6832;
    reg [7:0] _6849;
    wire [31:0] _6850;
    wire _6827;
    wire _6828;
    wire [31:0] _6932;
    wire [31:0] _6825;
    wire [31:0] _6933;
    wire [31:0] _327;
    reg [31:0] _6823;
    wire [31:0] _6851;
    wire _6852;
    wire [31:0] _6861;
    wire _6862;
    wire [31:0] _6871;
    wire _6872;
    wire [31:0] _6881;
    wire _6882;
    wire [31:0] _6891;
    wire _6892;
    wire [31:0] _6901;
    wire _6902;
    wire [31:0] _6911;
    wire _6912;
    wire [31:0] _6921;
    wire _6922;
    wire [31:0] _6931;
    wire [31:0] _7001;
    wire f_sw_match;
    wire _7004;
    wire _7006;
    wire _1884;
    wire _1883;
    wire f_store_we;
    wire _6994;
    wire _6995;
    wire _6997;
    wire _6999;
    wire [6:0] _1538;
    wire _6946;
    wire [6:0] _6940;
    wire [6:0] _6941;
    wire [6:0] _6942;
    wire [6:0] _328;
    reg [6:0] _6936;
    wire _6944;
    wire _6947;
    wire [6:0] _6949;
    wire [6:0] _6950;
    wire [6:0] _329;
    reg [6:0] _1539;
    wire [12:0] _1541;
    wire [12:0] _6954;
    wire [12:0] _6952;
    wire [12:0] _6955;
    wire [12:0] _330;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6990;
    wire [3:0] _6937;
    wire _6939;
    wire _6958;
    wire _6959;
    wire _331;
    reg _3957;
    wire f_spec_we;
    wire [3:0] _6786;
    wire _6788;
    wire _6962;
    wire [3:0] _6794;
    wire _6796;
    wire _6964;
    wire [3:0] _6802;
    wire _6804;
    wire _6966;
    wire [3:0] _6810;
    wire _6812;
    wire _6968;
    wire _3799;
    wire _3796;
    wire _3797;
    wire _3794;
    wire _3795;
    wire _3798;
    wire _3800;
    wire _6969;
    wire _332;
    reg _6984;
    wire [3:0] _2443;
    wire _2445;
    wire _6972;
    wire _1512;
    wire _1513;
    wire _6973;
    wire _333;
    reg _1882;
    wire _6981;
    wire _6985;
    wire _6986;
    wire _6987;
    wire _6992;
    wire _6819;
    wire _6976;
    wire _6975;
    wire _6977;
    wire _6978;
    wire _334;
    reg _6817;
    wire _6818;
    wire _6820;
    wire _6980;
    wire _6993;
    wire _335;
    reg f_sweeping;
    wire _7007;
    wire _336;
    reg f_image_valid;
    wire _7010;
    wire [3:0] _3713;
    wire _7009;
    wire _7011;
    wire _3709;
    wire _3710;
    wire _3706;
    wire _3707;
    wire _3704;
    wire _1409;
    wire _1404;
    wire _1410;
    wire _3705;
    wire _3708;
    wire _3711;
    wire _7012;
    wire _337;
    reg _2468;
    wire _2472;
    wire _2484;
    wire [1:0] _7039;
    wire [1:0] _338;
    reg [1:0] _360;
    wire _1477;
    wire _2690;
    wire _339;
    wire [7:0] _7103;
    wire [3:0] _7100;
    reg [7:0] _7121;
    wire _7099;
    wire [7:0] _7138;
    wire [12:0] _7058;
    wire [15:0] _7060;
    wire [15:0] _7057;
    wire [2:0] _7052;
    wire _7054;
    wire _7051;
    wire _7055;
    wire [15:0] _7061;
    wire [7:0] _7047;
    wire [15:0] _7048;
    wire [7:0] _7044;
    wire [15:0] _7045;
    wire _7043;
    wire [15:0] _7046;
    wire _7041;
    wire [15:0] _7049;
    wire [15:0] _7062;
    wire [15:0] _7063;
    wire [15:0] _340;
    reg [15:0] _1497;
    wire _7098;
    wire [7:0] _7155;
    wire [2:0] _1411;
    reg [7:0] _7179;
    wire _342;
    reg _1423;
    reg _1426;
    wire [6:0] _7064;
    wire [6:0] _7065;
    wire [6:0] _343;
    reg [6:0] _1420;
    wire [7:0] _1427;
    wire _7071;
    wire [7:0] _7072;
    wire [7:0] _7073;
    wire [7:0] _7075;
    wire [7:0] _344;
    reg [7:0] _1407;
    wire _1408;
    wire [1:0] _7080;
    wire _7077;
    wire _7078;
    wire [1:0] _7081;
    wire _1397;
    wire _1398;
    wire [1:0] _7082;
    wire [1:0] _7084;
    wire [1:0] _345;
    reg [1:0] _1401;
    wire _1403;
    wire _7096;
    wire [7:0] _7180;
    wire [6:0] _7093;
    wire [7:0] _7095;
    wire [2:0] _7086;
    wire _1391;
    wire _1387;
    wire _1392;
    wire [2:0] _7087;
    wire [2:0] _7089;
    wire [2:0] _346;
    reg [2:0] _1395;
    wire _3940;
    wire [7:0] _7181;
    reg _1390;
    wire _348;
    reg _1383;
    reg _1386;
    wire _3933;
    wire _3934;
    wire _3935;
    wire [7:0] _7182;
    wire _7068;
    reg _7067;
    wire _7069;
    wire [7:0] _7186;
    wire [7:0] _349;
    reg [7:0] _7092;
    wire _7187;
    wire vdd;
    wire _351;
    wire _353;
    wire _355;
    reg _1377;
    reg _1379;
    wire _1380;
    wire _7188;
    assign _1467 = _61[11:0];
    assign _1464 = _1457 < _1454;
    assign _1465 = _1439 & _1464;
    assign _1466 = _1465 ? _1454 : _1457;
    assign _1468 = _1466 < _1467;
    assign _1469 = _1468 ? _1467 : _1466;
    assign _1470 = _1450 ? _1466 : _1469;
    assign _1456 = 12'b000000000000;
    assign _1249 = 12'b111111111111;
    assign _1246 = _1244[11:0];
    assign _1243 = 13'b0000000000000;
    assign _1240 = 10'b0000000000;
    assign _1241 = { _1240,
                     _1237 };
    assign _1242 = _1233 - _1241;
    assign _1236 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1216 <= f_adjage0;
        1:
            _1216 <= f_adjage1;
        2:
            _1216 <= f_adjage2;
        default:
            _1216 <= f_adjage3;
        endcase
    end
    assign _1 = _1216;
    always @(posedge _353) begin
        if (_351)
            _1237 <= _1236;
        else
            _1237 <= _1;
    end
    assign _1238 = { _1240,
                     _1237 };
    assign _1223 = 13'b1111111111111;
    assign _1222 = _1220[12:0];
    assign _1217 = 16'b0001111111111111;
    assign _1221 = _1217 < _1220;
    assign _1224 = _1221 ? _1223 : _1222;
    assign _2 = _1224;
    always @(posedge _353) begin
        if (_351)
            _1233 <= _1243;
        else
            _1233 <= _2;
    end
    assign _1239 = _1233 < _1238;
    assign _1244 = _1239 ? _1243 : _1242;
    assign _1230 = 13'b0111111111111;
    assign _1245 = _1230 < _1244;
    assign _1248 = _1245 ? _1249 : _1246;
    assign _1228 = 1'b0;
    assign _1225 = 16'b1111111111111111;
    assign _1226 = _1220 == _1225;
    assign _3 = _1226;
    always @(posedge _353) begin
        if (_351)
            _1229 <= _1228;
        else
            _1229 <= _3;
    end
    assign _1250 = _1229 ? _1249 : _1248;
    assign _4 = _1250;
    always @(posedge _353) begin
        if (_351)
            _1457 <= _1456;
        else
            _1457 <= _4;
    end
    assign _1253 = _1220[11:0];
    always @* begin
        case (f_winner)
        0:
            _1219 <= _408;
        1:
            _1219 <= _895;
        2:
            _1219 <= _1038;
        default:
            _1219 <= _1218;
        endcase
    end
    always @* begin
        case (_1219)
        0:
            _1220 <= f_clk0;
        1:
            _1220 <= _414;
        2:
            _1220 <= _417;
        default:
            _1220 <= _417;
        endcase
    end
    assign _1251 = 16'b0000111111111111;
    assign _1252 = _1251 < _1220;
    assign _1255 = _1252 ? _1249 : _1253;
    assign _5 = _1255;
    always @(posedge _353) begin
        if (_351)
            _1454 <= _1456;
        else
            _1454 <= _5;
    end
    assign _1458 = _1454 < _1457;
    assign _1459 = _1439 & _1458;
    assign _1460 = _1459 ? _1454 : _1457;
    assign _1451 = _61[23:12];
    assign _1461 = _1451 < _1460;
    assign _1462 = _1461 ? _1451 : _1460;
    assign _1449 = 8'b00000000;
    assign _1450 = _1434 == _1449;
    assign _1463 = _1450 ? _1460 : _1462;
    assign _1447 = 8'b11111111;
    assign _1446 = _1444[7:0];
    assign _1441 = 2'b10;
    assign _1440 = 2'b01;
    assign _1374 = _1370 == _1373;
    assign _1366 = _1362 & _1365;
    assign _1375 = _1366 & _1374;
    assign _6 = _1375;
    always @(posedge _353) begin
        if (_351)
            _1439 <= _1228;
        else
            _1439 <= _6;
    end
    assign _1442 = _1439 ? _1441 : _1440;
    assign _1436 = 7'b0000000;
    assign _1443 = { _1436,
                     _1442 };
    assign _1434 = _61[31:24];
    assign _1435 = { gnd,
                     _1434 };
    assign _1444 = _1435 + _1443;
    assign _1445 = _1444[8:8];
    assign _1448 = _1445 ? _1447 : _1446;
    assign _1471 = { _1448,
                     _1463,
                     _1470 };
    assign _1416 = 32'b00000000000000000000000000000000;
    assign _1428 = _1417[31:8];
    assign _1429 = { _1427,
                     _1428 };
    assign _1430 = _1414 ? _1429 : _1417;
    assign _7 = _1430;
    always @(posedge _353) begin
        if (_351)
            _1417 <= _1416;
        else
            _1417 <= _7;
    end
    assign _1472 = _1433 ? _1471 : _1417;
    assign _1488 = _1433 | f_host_cov_we;
    assign _1486 = ~ f_sweeping;
    assign _1481 = ~ _1365;
    assign _1479 = ~ _1433;
    assign _1478 = _1475 & _1477;
    assign _1480 = _1478 & _1479;
    assign _1482 = _1480 & _1481;
    assign f_host_cov_we = _1482 & _1486;
    assign _1490 = ~ f_host_cov_we;
    assign _1489 = ~ _1433;
    assign _1491 = _1489 & _1490;
    assign _11 = _1373;
    always @(posedge _353) begin
        if (_351)
            _1509 <= _1449;
        else
            _1509 <= _11;
    end
    assign _1501 = _1497[9:2];
    assign _1502 = _1500 ? _1501 : _1494;
    assign _1503 = _1414 ? _1502 : _1494;
    assign _12 = _1503;
    always @(posedge _353) begin
        if (_351)
            _1494 <= _1449;
        else
            _1494 <= _12;
    end
    assign _1504 = _1497[9:2];
    assign _1505 = _1475 ? _1494 : _1504;
    assign _1506 = _1365 ? _1373 : _1505;
    assign _1510 = _1433 ? _1509 : _1506;
    assign _1515 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1517 = _1516[127:8];
    assign _1518 = { _1427,
                     _1517 };
    assign _1519 = _1513 ? _1518 : _1516;
    assign _14 = _1519;
    always @(posedge _353) begin
        if (_351)
            _1516 <= _1515;
        else
            _1516 <= _14;
    end
    assign _2369 = _326[7:0];
    assign _2367 = 4'b0000;
    assign _2366 = _2289[3:0];
    assign _2368 = _2366 == _2367;
    assign _2370 = _2368 ? _2294 : _2369;
    assign _2364 = _326[15:8];
    assign _2362 = 4'b0001;
    assign _2361 = _2289[3:0];
    assign _2363 = _2361 == _2362;
    assign _2365 = _2363 ? _2294 : _2364;
    assign _2359 = _326[23:16];
    assign _2357 = 4'b0010;
    assign _2356 = _2289[3:0];
    assign _2358 = _2356 == _2357;
    assign _2360 = _2358 ? _2294 : _2359;
    assign _2354 = _326[31:24];
    assign _2352 = 4'b0011;
    assign _2351 = _2289[3:0];
    assign _2353 = _2351 == _2352;
    assign _2355 = _2353 ? _2294 : _2354;
    assign _2349 = _326[39:32];
    assign _2347 = 4'b0100;
    assign _2346 = _2289[3:0];
    assign _2348 = _2346 == _2347;
    assign _2350 = _2348 ? _2294 : _2349;
    assign _2344 = _326[47:40];
    assign _2342 = 4'b0101;
    assign _2341 = _2289[3:0];
    assign _2343 = _2341 == _2342;
    assign _2345 = _2343 ? _2294 : _2344;
    assign _2339 = _326[55:48];
    assign _2337 = 4'b0110;
    assign _2336 = _2289[3:0];
    assign _2338 = _2336 == _2337;
    assign _2340 = _2338 ? _2294 : _2339;
    assign _2334 = _326[63:56];
    assign _2332 = 4'b0111;
    assign _2331 = _2289[3:0];
    assign _2333 = _2331 == _2332;
    assign _2335 = _2333 ? _2294 : _2334;
    assign _2329 = _326[71:64];
    assign _2327 = 4'b1000;
    assign _2326 = _2289[3:0];
    assign _2328 = _2326 == _2327;
    assign _2330 = _2328 ? _2294 : _2329;
    assign _2324 = _326[79:72];
    assign _2322 = 4'b1001;
    assign _2321 = _2289[3:0];
    assign _2323 = _2321 == _2322;
    assign _2325 = _2323 ? _2294 : _2324;
    assign _2319 = _326[87:80];
    assign _2317 = 4'b1010;
    assign _2316 = _2289[3:0];
    assign _2318 = _2316 == _2317;
    assign _2320 = _2318 ? _2294 : _2319;
    assign _2314 = _326[95:88];
    assign _2312 = 4'b1011;
    assign _2311 = _2289[3:0];
    assign _2313 = _2311 == _2312;
    assign _2315 = _2313 ? _2294 : _2314;
    assign _2309 = _326[103:96];
    assign _2307 = 4'b1100;
    assign _2306 = _2289[3:0];
    assign _2308 = _2306 == _2307;
    assign _2310 = _2308 ? _2294 : _2309;
    assign _2304 = _326[111:104];
    assign _2302 = 4'b1101;
    assign _2301 = _2289[3:0];
    assign _2303 = _2301 == _2302;
    assign _2305 = _2303 ? _2294 : _2304;
    assign _2299 = _326[119:112];
    assign _2297 = 4'b1110;
    assign _2296 = _2289[3:0];
    assign _2298 = _2296 == _2297;
    assign _2300 = _2298 ? _2294 : _2299;
    assign _1526 = _1522 ? _1427 : _1525;
    assign _15 = _1526;
    always @(posedge _353) begin
        if (_351)
            _1525 <= _1449;
        else
            _1525 <= _15;
    end
    assign _1553 = _1549 ? _1525 : _1552;
    assign _16 = _1553;
    always @(posedge _353) begin
        if (_351)
            _1552 <= _1449;
        else
            _1552 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _1927 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _1927;
    always @(posedge _353) begin
        if (_351)
            f_pkt_wd1 <= _1449;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2279 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2279;
    always @(posedge _353) begin
        if (_351)
            f_pkt_wd0 <= _1449;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_1891)
        0:
            _2294 <= f_pkt_wd0;
        1:
            _2294 <= f_pkt_wd1;
        2:
            _2294 <= _1552;
        default:
            _2294 <= _1552;
        endcase
    end
    assign _2293 = _326[127:120];
    assign _2291 = 4'b1111;
    assign _2290 = _2289[3:0];
    assign _2292 = _2290 == _2291;
    assign _2295 = _2292 ? _2294 : _2293;
    assign _2371 = { _2295,
                     _2300,
                     _2305,
                     _2310,
                     _2315,
                     _2320,
                     _2325,
                     _2330,
                     _2335,
                     _2340,
                     _2345,
                     _2350,
                     _2355,
                     _2360,
                     _2365,
                     _2370 };
    assign _2372 = f_store_we ? _1516 : _2371;
    assign _2373 = f_store_we | f_rmw_go;
    assign _2427 = f_pkt_g0 | f_pkt_g1;
    assign _2438 = _2427 | f_pkt_gh;
    assign _2374 = f_fetch_rd | f_sweeping;
    assign _2439 = _2374 | _2438;
    assign _2463 = f_beat[1:0];
    assign _2464 = { _1369,
                     _2463 };
    assign _2461 = f_sw_cnt[11:4];
    assign _2446 = _1497[11:4];
    assign _2447 = _2445 ? _2446 : _2442;
    assign _2448 = _1513 ? _2447 : _2442;
    assign _24 = _2448;
    always @(posedge _353) begin
        if (_351)
            _2442 <= _1449;
        else
            _2442 <= _24;
    end
    assign _2456 = _2455[11:4];
    assign _2457 = f_store_we ? _2442 : _2456;
    assign _2462 = f_sweeping ? _2461 : _2457;
    assign _2465 = f_fetch_rd ? _2464 : _2462;
    assign _2649 = _2558 & _2648;
    assign _2650 = ~ _2649;
    assign _2513 = _467[23:16];
    assign _2511 = _863[86:79];
    assign _2510 = _857[86:79];
    assign _2509 = _851[86:79];
    assign _2508 = _376[86:79];
    always @* begin
        case (f_winner)
        0:
            _2512 <= _2508;
        1:
            _2512 <= _2509;
        2:
            _2512 <= _2510;
        default:
            _2512 <= _2511;
        endcase
    end
    assign _2514 = f_entry_now ? _2513 : _2512;
    assign _2515 = _2514 & _2505;
    assign _2506 = ~ _2505;
    assign _2507 = f_poe & _2506;
    assign _2516 = _2507 | _2515;
    assign _2550 = _2516 | _2549;
    assign _2551 = _2495 ? _2550 : f_poe;
    assign _2553 = _2487 ? _1449 : _2551;
    assign _2555 = _2484 ? _1449 : _2553;
    assign _26 = _2555;
    always @(posedge _353) begin
        if (_351)
            f_poe <= _1449;
        else
            f_poe <= _26;
    end
    assign _2651 = f_poe & _2650;
    assign _2676 = ~ _2558;
    assign _2646 = f_lane1_out & _2640;
    assign _2645 = ~ f_lane1_out;
    assign _2643 = ~ f_lane0_out;
    assign _2644 = _2643 & _2640;
    assign _2642 = f_lane0_out & _2640;
    assign _2641 = ~ f_lane0_out;
    assign _2640 = f_pout[0:0];
    assign _2639 = _2568[2:0];
    always @* begin
        case (_2639)
        0:
            _2647 <= _2640;
        1:
            _2647 <= f_lane0_out;
        2:
            _2647 <= _2641;
        3:
            _2647 <= _2642;
        4:
            _2647 <= _2644;
        5:
            _2647 <= f_lane1_out;
        6:
            _2647 <= _2645;
        default:
            _2647 <= _2646;
        endcase
    end
    assign _2637 = f_lane1_out & _2631;
    assign _2636 = ~ f_lane1_out;
    assign _2634 = ~ f_lane0_out;
    assign _2635 = _2634 & _2631;
    assign _2633 = f_lane0_out & _2631;
    assign _2632 = ~ f_lane0_out;
    assign _2631 = f_pout[1:1];
    assign _2630 = _2568[5:3];
    always @* begin
        case (_2630)
        0:
            _2638 <= _2631;
        1:
            _2638 <= f_lane0_out;
        2:
            _2638 <= _2632;
        3:
            _2638 <= _2633;
        4:
            _2638 <= _2635;
        5:
            _2638 <= f_lane1_out;
        6:
            _2638 <= _2636;
        default:
            _2638 <= _2637;
        endcase
    end
    assign _2628 = f_lane1_out & _2622;
    assign _2627 = ~ f_lane1_out;
    assign _2625 = ~ f_lane0_out;
    assign _2626 = _2625 & _2622;
    assign _2624 = f_lane0_out & _2622;
    assign _2623 = ~ f_lane0_out;
    assign _2622 = f_pout[2:2];
    assign _2621 = _2568[8:6];
    always @* begin
        case (_2621)
        0:
            _2629 <= _2622;
        1:
            _2629 <= f_lane0_out;
        2:
            _2629 <= _2623;
        3:
            _2629 <= _2624;
        4:
            _2629 <= _2626;
        5:
            _2629 <= f_lane1_out;
        6:
            _2629 <= _2627;
        default:
            _2629 <= _2628;
        endcase
    end
    assign _2619 = f_lane1_out & _2613;
    assign _2618 = ~ f_lane1_out;
    assign _2616 = ~ f_lane0_out;
    assign _2617 = _2616 & _2613;
    assign _2615 = f_lane0_out & _2613;
    assign _2614 = ~ f_lane0_out;
    assign _2613 = f_pout[3:3];
    assign _2612 = _2568[11:9];
    always @* begin
        case (_2612)
        0:
            _2620 <= _2613;
        1:
            _2620 <= f_lane0_out;
        2:
            _2620 <= _2614;
        3:
            _2620 <= _2615;
        4:
            _2620 <= _2617;
        5:
            _2620 <= f_lane1_out;
        6:
            _2620 <= _2618;
        default:
            _2620 <= _2619;
        endcase
    end
    assign _2610 = f_lane1_out & _2604;
    assign _2609 = ~ f_lane1_out;
    assign _2607 = ~ f_lane0_out;
    assign _2608 = _2607 & _2604;
    assign _2606 = f_lane0_out & _2604;
    assign _2605 = ~ f_lane0_out;
    assign _2604 = f_pout[4:4];
    assign _2603 = _2568[14:12];
    always @* begin
        case (_2603)
        0:
            _2611 <= _2604;
        1:
            _2611 <= f_lane0_out;
        2:
            _2611 <= _2605;
        3:
            _2611 <= _2606;
        4:
            _2611 <= _2608;
        5:
            _2611 <= f_lane1_out;
        6:
            _2611 <= _2609;
        default:
            _2611 <= _2610;
        endcase
    end
    assign _2601 = f_lane1_out & _2595;
    assign _2600 = ~ f_lane1_out;
    assign _2598 = ~ f_lane0_out;
    assign _2599 = _2598 & _2595;
    assign _2597 = f_lane0_out & _2595;
    assign _2596 = ~ f_lane0_out;
    assign _2595 = f_pout[5:5];
    assign _2594 = _2568[17:15];
    always @* begin
        case (_2594)
        0:
            _2602 <= _2595;
        1:
            _2602 <= f_lane0_out;
        2:
            _2602 <= _2596;
        3:
            _2602 <= _2597;
        4:
            _2602 <= _2599;
        5:
            _2602 <= f_lane1_out;
        6:
            _2602 <= _2600;
        default:
            _2602 <= _2601;
        endcase
    end
    assign _2592 = f_lane1_out & _2586;
    assign _2591 = ~ f_lane1_out;
    assign _2589 = ~ f_lane0_out;
    assign _2590 = _2589 & _2586;
    assign _2588 = f_lane0_out & _2586;
    assign _2587 = ~ f_lane0_out;
    assign _2586 = f_pout[6:6];
    assign _2585 = _2568[20:18];
    always @* begin
        case (_2585)
        0:
            _2593 <= _2586;
        1:
            _2593 <= f_lane0_out;
        2:
            _2593 <= _2587;
        3:
            _2593 <= _2588;
        4:
            _2593 <= _2590;
        5:
            _2593 <= f_lane1_out;
        6:
            _2593 <= _2591;
        default:
            _2593 <= _2592;
        endcase
    end
    assign _2583 = f_lane1_out & _2573;
    assign _2582 = ~ f_lane1_out;
    assign _2578 = ~ f_lane0_out;
    assign _2579 = _2578 & _2573;
    assign _2577 = f_lane0_out & _2573;
    assign _2576 = ~ f_lane0_out;
    assign _2668 = { _2666,
                     _2665 };
    assign _2665 = _728[0:0];
    assign _2666 = { _2665,
                     _2665 };
    assign _2667 = { _2666,
                     _2666 };
    assign _2669 = { _2667,
                     _2668 };
    assign _2670 = { _2669,
                     _2665 };
    assign _2671 = _2670 & _2549;
    assign _2547 = _2543 & _2541;
    assign _2546 = _2543 & _2539;
    assign _2545 = _2543 & _2536;
    assign _2543 = ~ _2530;
    assign _2544 = _2543 & _2533;
    assign _2541 = _2538 & _2535;
    assign _2542 = _2530 & _2541;
    assign _2538 = ~ _2531;
    assign _2539 = _2538 & _2532;
    assign _2540 = _2530 & _2539;
    assign _2535 = ~ _2532;
    assign _2536 = _2531 & _2535;
    assign _2537 = _2530 & _2536;
    assign _2532 = _2529[0:0];
    assign _2531 = _2529[1:1];
    assign _2533 = _2531 & _2532;
    assign _2530 = _2529[2:2];
    assign _2534 = _2530 & _2533;
    assign _2548 = { _2534,
                     _2537,
                     _2540,
                     _2542,
                     _2544,
                     _2545,
                     _2546,
                     _2547 };
    assign _2517 = ~ f_entry_now;
    assign _2523 = _2517 & _2522;
    assign _2549 = _2523 ? _2548 : _1449;
    assign _2663 = ~ _2549;
    assign _2659 = _467[15:8];
    assign _2657 = _863[78:71];
    assign _2656 = _857[78:71];
    assign _2655 = _851[78:71];
    assign _2654 = _376[78:71];
    always @* begin
        case (f_winner)
        0:
            _2658 <= _2654;
        1:
            _2658 <= _2655;
        2:
            _2658 <= _2656;
        default:
            _2658 <= _2657;
        endcase
    end
    assign _2660 = f_entry_now ? _2659 : _2658;
    assign _2661 = _2660 & _2505;
    assign _2504 = _467[7:0];
    assign _2502 = _863[70:63];
    assign _2501 = _857[70:63];
    assign _2500 = _851[70:63];
    assign _2499 = _376[70:63];
    always @* begin
        case (f_winner)
        0:
            _2503 <= _2499;
        1:
            _2503 <= _2500;
        2:
            _2503 <= _2501;
        default:
            _2503 <= _2502;
        endcase
    end
    assign _2505 = f_entry_now ? _2504 : _2503;
    assign _2652 = ~ _2505;
    assign _2653 = f_pout & _2652;
    assign _2662 = _2653 | _2661;
    assign _2664 = _2662 & _2663;
    assign _2672 = _2664 | _2671;
    assign _2492 = 2'b00;
    assign _2493 = _792 == _2492;
    assign _2494 = _2493 | _794;
    assign _2495 = f_act_en & _2494;
    assign _2673 = _2495 ? _2672 : f_pout;
    assign _2675 = _2484 ? _1449 : _2673;
    assign _28 = _2675;
    always @(posedge _353) begin
        if (_351)
            f_pout <= _1449;
        else
            f_pout <= _28;
    end
    assign _2573 = f_pout[7:7];
    assign _2568 = { _2561,
                     _2564,
                     _2567 };
    assign _2569 = _2568[23:21];
    always @* begin
        case (_2569)
        0:
            _2584 <= _2573;
        1:
            _2584 <= f_lane0_out;
        2:
            _2584 <= _2576;
        3:
            _2584 <= _2577;
        4:
            _2584 <= _2579;
        5:
            _2584 <= f_lane1_out;
        6:
            _2584 <= _2582;
        default:
            _2584 <= _2583;
        endcase
    end
    assign _2648 = { _2584,
                     _2593,
                     _2602,
                     _2611,
                     _2620,
                     _2629,
                     _2638,
                     _2647 };
    assign _2677 = _2648 & _2676;
    always @(posedge _353) begin
        if (_351)
            _2721 <= _2492;
        else
            _2721 <= _2718;
    end
    assign _2728 = { _2721,
                     _2724,
                     _2727 };
    always @(posedge _353) begin
        if (_351)
            _2687 <= _1228;
        else
            _2687 <= _1357;
    end
    assign _2694 = { _2687,
                     _2689,
                     _2690,
                     _2693 };
    always @(posedge _353) begin
        if (_351)
            _2683 <= _2492;
        else
            _2683 <= f_winner;
    end
    assign _2680 = _1369[5:4];
    assign _2684 = { _2680,
                     _2683 };
    assign _2679 = _1369[3:0];
    assign _2678 = _1360[5:4];
    always @* begin
        case (_2678)
        0:
            _2729 <= _2679;
        1:
            _2729 <= _2684;
        2:
            _2729 <= _2694;
        default:
            _2729 <= _2728;
        endcase
    end
    always @(posedge _353) begin
        if (_351)
            _2734 <= _1228;
        else
            _2734 <= f_viol_now;
    end
    assign _7184 = ~ _109;
    assign _7183 = ~ _110;
    assign _7185 = { _339,
                     _121,
                     _119,
                     _111,
                     _7183,
                     _7184,
                     _108,
                     _107 };
    assign _2790 = _2766 ? _2789 : _2769;
    assign _34 = _2790;
    always @(posedge _353) begin
        if (_351)
            _2769 <= _1449;
        else
            _2769 <= _34;
    end
    assign _35 = _2769;
    assign _7178 = _5759 ? _1449 : _35;
    assign _3000 = 5'b11111;
    assign _3001 = _2795 == _3000;
    assign _3002 = _2792 & _3001;
    always @(posedge _353) begin
        if (_351)
            _3003 <= _1449;
        else
            if (_3002)
                _3003 <= _177;
    end
    assign _2994 = 5'b11110;
    assign _2995 = _2795 == _2994;
    assign _2996 = _2792 & _2995;
    always @(posedge _353) begin
        if (_351)
            _2997 <= _1449;
        else
            if (_2996)
                _2997 <= _177;
    end
    assign _2988 = 5'b11101;
    assign _2989 = _2795 == _2988;
    assign _2990 = _2792 & _2989;
    always @(posedge _353) begin
        if (_351)
            _2991 <= _1449;
        else
            if (_2990)
                _2991 <= _177;
    end
    assign _2982 = 5'b11100;
    assign _2983 = _2795 == _2982;
    assign _2984 = _2792 & _2983;
    always @(posedge _353) begin
        if (_351)
            _2985 <= _1449;
        else
            if (_2984)
                _2985 <= _177;
    end
    assign _2976 = 5'b11011;
    assign _2977 = _2795 == _2976;
    assign _2978 = _2792 & _2977;
    always @(posedge _353) begin
        if (_351)
            _2979 <= _1449;
        else
            if (_2978)
                _2979 <= _177;
    end
    assign _2970 = 5'b11010;
    assign _2971 = _2795 == _2970;
    assign _2972 = _2792 & _2971;
    always @(posedge _353) begin
        if (_351)
            _2973 <= _1449;
        else
            if (_2972)
                _2973 <= _177;
    end
    assign _2964 = 5'b11001;
    assign _2965 = _2795 == _2964;
    assign _2966 = _2792 & _2965;
    always @(posedge _353) begin
        if (_351)
            _2967 <= _1449;
        else
            if (_2966)
                _2967 <= _177;
    end
    assign _2958 = 5'b11000;
    assign _2959 = _2795 == _2958;
    assign _2960 = _2792 & _2959;
    always @(posedge _353) begin
        if (_351)
            _2961 <= _1449;
        else
            if (_2960)
                _2961 <= _177;
    end
    assign _2952 = 5'b10111;
    assign _2953 = _2795 == _2952;
    assign _2954 = _2792 & _2953;
    always @(posedge _353) begin
        if (_351)
            _2955 <= _1449;
        else
            if (_2954)
                _2955 <= _177;
    end
    assign _2946 = 5'b10110;
    assign _2947 = _2795 == _2946;
    assign _2948 = _2792 & _2947;
    always @(posedge _353) begin
        if (_351)
            _2949 <= _1449;
        else
            if (_2948)
                _2949 <= _177;
    end
    assign _2940 = 5'b10101;
    assign _2941 = _2795 == _2940;
    assign _2942 = _2792 & _2941;
    always @(posedge _353) begin
        if (_351)
            _2943 <= _1449;
        else
            if (_2942)
                _2943 <= _177;
    end
    assign _2934 = 5'b10100;
    assign _2935 = _2795 == _2934;
    assign _2936 = _2792 & _2935;
    always @(posedge _353) begin
        if (_351)
            _2937 <= _1449;
        else
            if (_2936)
                _2937 <= _177;
    end
    assign _2928 = 5'b10011;
    assign _2929 = _2795 == _2928;
    assign _2930 = _2792 & _2929;
    always @(posedge _353) begin
        if (_351)
            _2931 <= _1449;
        else
            if (_2930)
                _2931 <= _177;
    end
    assign _2922 = 5'b10010;
    assign _2923 = _2795 == _2922;
    assign _2924 = _2792 & _2923;
    always @(posedge _353) begin
        if (_351)
            _2925 <= _1449;
        else
            if (_2924)
                _2925 <= _177;
    end
    assign _2916 = 5'b10001;
    assign _2917 = _2795 == _2916;
    assign _2918 = _2792 & _2917;
    always @(posedge _353) begin
        if (_351)
            _2919 <= _1449;
        else
            if (_2918)
                _2919 <= _177;
    end
    assign _2910 = 5'b10000;
    assign _2911 = _2795 == _2910;
    assign _2912 = _2792 & _2911;
    always @(posedge _353) begin
        if (_351)
            _2913 <= _1449;
        else
            if (_2912)
                _2913 <= _177;
    end
    assign _2904 = 5'b01111;
    assign _2905 = _2795 == _2904;
    assign _2906 = _2792 & _2905;
    always @(posedge _353) begin
        if (_351)
            _2907 <= _1449;
        else
            if (_2906)
                _2907 <= _177;
    end
    assign _2898 = 5'b01110;
    assign _2899 = _2795 == _2898;
    assign _2900 = _2792 & _2899;
    always @(posedge _353) begin
        if (_351)
            _2901 <= _1449;
        else
            if (_2900)
                _2901 <= _177;
    end
    assign _2892 = 5'b01101;
    assign _2893 = _2795 == _2892;
    assign _2894 = _2792 & _2893;
    always @(posedge _353) begin
        if (_351)
            _2895 <= _1449;
        else
            if (_2894)
                _2895 <= _177;
    end
    assign _2886 = 5'b01100;
    assign _2887 = _2795 == _2886;
    assign _2888 = _2792 & _2887;
    always @(posedge _353) begin
        if (_351)
            _2889 <= _1449;
        else
            if (_2888)
                _2889 <= _177;
    end
    assign _2880 = 5'b01011;
    assign _2881 = _2795 == _2880;
    assign _2882 = _2792 & _2881;
    always @(posedge _353) begin
        if (_351)
            _2883 <= _1449;
        else
            if (_2882)
                _2883 <= _177;
    end
    assign _2874 = 5'b01010;
    assign _2875 = _2795 == _2874;
    assign _2876 = _2792 & _2875;
    always @(posedge _353) begin
        if (_351)
            _2877 <= _1449;
        else
            if (_2876)
                _2877 <= _177;
    end
    assign _2868 = 5'b01001;
    assign _2869 = _2795 == _2868;
    assign _2870 = _2792 & _2869;
    always @(posedge _353) begin
        if (_351)
            _2871 <= _1449;
        else
            if (_2870)
                _2871 <= _177;
    end
    assign _2862 = 5'b01000;
    assign _2863 = _2795 == _2862;
    assign _2864 = _2792 & _2863;
    always @(posedge _353) begin
        if (_351)
            _2865 <= _1449;
        else
            if (_2864)
                _2865 <= _177;
    end
    assign _2856 = 5'b00111;
    assign _2857 = _2795 == _2856;
    assign _2858 = _2792 & _2857;
    always @(posedge _353) begin
        if (_351)
            _2859 <= _1449;
        else
            if (_2858)
                _2859 <= _177;
    end
    assign _2850 = 5'b00110;
    assign _2851 = _2795 == _2850;
    assign _2852 = _2792 & _2851;
    always @(posedge _353) begin
        if (_351)
            _2853 <= _1449;
        else
            if (_2852)
                _2853 <= _177;
    end
    assign _2844 = 5'b00101;
    assign _2845 = _2795 == _2844;
    assign _2846 = _2792 & _2845;
    always @(posedge _353) begin
        if (_351)
            _2847 <= _1449;
        else
            if (_2846)
                _2847 <= _177;
    end
    assign _2838 = 5'b00100;
    assign _2839 = _2795 == _2838;
    assign _2840 = _2792 & _2839;
    always @(posedge _353) begin
        if (_351)
            _2841 <= _1449;
        else
            if (_2840)
                _2841 <= _177;
    end
    assign _2832 = 5'b00011;
    assign _2833 = _2795 == _2832;
    assign _2834 = _2792 & _2833;
    always @(posedge _353) begin
        if (_351)
            _2835 <= _1449;
        else
            if (_2834)
                _2835 <= _177;
    end
    assign _2826 = 5'b00010;
    assign _2827 = _2795 == _2826;
    assign _2828 = _2792 & _2827;
    always @(posedge _353) begin
        if (_351)
            _2829 <= _1449;
        else
            if (_2828)
                _2829 <= _177;
    end
    assign _2820 = 5'b00001;
    assign _2821 = _2795 == _2820;
    assign _2822 = _2792 & _2821;
    always @(posedge _353) begin
        if (_351)
            _2823 <= _1449;
        else
            if (_2822)
                _2823 <= _177;
    end
    assign _2814 = 5'b00000;
    assign _2797 = _2795 + _2820;
    assign _2798 = _2792 ? _2797 : _2795;
    assign _36 = _2798;
    always @(posedge _353) begin
        if (_351)
            _2795 <= _2814;
        else
            _2795 <= _36;
    end
    assign _2815 = _2795 == _2814;
    assign _2816 = _2792 & _2815;
    always @(posedge _353) begin
        if (_351)
            _2817 <= _1449;
        else
            if (_2816)
                _2817 <= _177;
    end
    assign _2810 = _2808 + _2820;
    assign _2811 = _2805 ? _2810 : _2808;
    assign _37 = _2811;
    always @(posedge _353) begin
        if (_351)
            _2808 <= _2814;
        else
            _2808 <= _37;
    end
    always @* begin
        case (_2808)
        0:
            _3004 <= _2817;
        1:
            _3004 <= _2823;
        2:
            _3004 <= _2829;
        3:
            _3004 <= _2835;
        4:
            _3004 <= _2841;
        5:
            _3004 <= _2847;
        6:
            _3004 <= _2853;
        7:
            _3004 <= _2859;
        8:
            _3004 <= _2865;
        9:
            _3004 <= _2871;
        10:
            _3004 <= _2877;
        11:
            _3004 <= _2883;
        12:
            _3004 <= _2889;
        13:
            _3004 <= _2895;
        14:
            _3004 <= _2901;
        15:
            _3004 <= _2907;
        16:
            _3004 <= _2913;
        17:
            _3004 <= _2919;
        18:
            _3004 <= _2925;
        19:
            _3004 <= _2931;
        20:
            _3004 <= _2937;
        21:
            _3004 <= _2943;
        22:
            _3004 <= _2949;
        23:
            _3004 <= _2955;
        24:
            _3004 <= _2961;
        25:
            _3004 <= _2967;
        26:
            _3004 <= _2973;
        27:
            _3004 <= _2979;
        28:
            _3004 <= _2985;
        29:
            _3004 <= _2991;
        30:
            _3004 <= _2997;
        default:
            _3004 <= _3003;
        endcase
    end
    assign _38 = _3004;
    assign _7175 = _110 ? _1449 : _38;
    assign _7169 = _59[47:40];
    assign _7168 = _59[39:32];
    assign _7167 = _59[31:24];
    assign _7166 = _59[23:16];
    assign _7165 = _59[15:8];
    assign _3543 = 3'b111;
    assign _3544 = _3011 == _3543;
    assign _3545 = _3008 & _3544;
    assign _3542 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _353) begin
        if (_351)
            _3546 <= _3542;
        else
            if (_3545)
                _3546 <= _57;
    end
    assign _3537 = 3'b110;
    assign _3538 = _3011 == _3537;
    assign _3539 = _3008 & _3538;
    always @(posedge _353) begin
        if (_351)
            _3540 <= _3542;
        else
            if (_3539)
                _3540 <= _57;
    end
    assign _3531 = 3'b101;
    assign _3532 = _3011 == _3531;
    assign _3533 = _3008 & _3532;
    always @(posedge _353) begin
        if (_351)
            _3534 <= _3542;
        else
            if (_3533)
                _3534 <= _57;
    end
    assign _3525 = 3'b100;
    assign _3526 = _3011 == _3525;
    assign _3527 = _3008 & _3526;
    always @(posedge _353) begin
        if (_351)
            _3528 <= _3542;
        else
            if (_3527)
                _3528 <= _57;
    end
    assign _3519 = 3'b011;
    assign _3520 = _3011 == _3519;
    assign _3521 = _3008 & _3520;
    always @(posedge _353) begin
        if (_351)
            _3522 <= _3542;
        else
            if (_3521)
                _3522 <= _57;
    end
    assign _3513 = 3'b010;
    assign _3514 = _3011 == _3513;
    assign _3515 = _3008 & _3514;
    always @(posedge _353) begin
        if (_351)
            _3516 <= _3542;
        else
            if (_3515)
                _3516 <= _57;
    end
    assign _3507 = 3'b001;
    assign _3508 = _3011 == _3507;
    assign _3509 = _3008 & _3508;
    always @(posedge _353) begin
        if (_351)
            _3510 <= _3542;
        else
            if (_3509)
                _3510 <= _57;
    end
    assign _3013 = _3011 + _3507;
    assign _3014 = _3008 ? _3013 : _3011;
    assign _39 = _3014;
    always @(posedge _353) begin
        if (_351)
            _3011 <= _1236;
        else
            _3011 <= _39;
    end
    assign _3502 = _3011 == _1236;
    assign _3503 = _3008 & _3502;
    assign _2716 = { _2708,
                     f_unexp_now };
    assign _2718 = f_amb_now ? _2492 : _2716;
    assign _3482 = _3373 - _3478;
    assign _3022 = 29'b11111111111111111111111111111;
    assign _3021 = 29'b00000000000000000000000000000;
    assign _3024 = 29'b00000000000000000000000000001;
    assign _3025 = ts_hi_m1 + _3024;
    assign _3018 = ts_reg[2:0];
    assign _3020 = _3018 == _3543;
    assign _3026 = _3020 ? _3025 : ts_hi_m1;
    assign _40 = _3026;
    always @(posedge _353) begin
        if (_351)
            ts_hi_m1 <= _3022;
        else
            ts_hi_m1 <= _40;
    end
    assign _3480 = ts_reg[31:3];
    assign _3044 = _3031 + _3507;
    assign _3040 = _3031 == _3543;
    assign _3041 = ~ _3040;
    assign _3038 = _840[0:0];
    assign _3042 = _3038 & _3041;
    assign _3045 = _3042 ? _3044 : _3031;
    assign _3035 = _840[0:0];
    assign _3036 = ~ _3035;
    assign _3033 = f_changed[0:0];
    assign _3032 = f_chg_now[0:0];
    assign _3034 = _3032 & _3033;
    assign _3037 = _3034 & _3036;
    assign _3047 = _3037 ? _3507 : _3045;
    assign _3028 = _360 == _1440;
    assign _3048 = _3028 ? _3047 : _3031;
    assign _41 = _3048;
    always @(posedge _353) begin
        if (_351)
            _3031 <= _1236;
        else
            _3031 <= _41;
    end
    assign _3471 = _840[0:0];
    assign _3473 = _3471 ? _3031 : _1236;
    assign _3065 = _3052 + _3507;
    assign _3061 = _3052 == _3543;
    assign _3062 = ~ _3061;
    assign _3059 = _840[1:1];
    assign _3063 = _3059 & _3062;
    assign _3066 = _3063 ? _3065 : _3052;
    assign _3056 = _840[1:1];
    assign _3057 = ~ _3056;
    assign _3054 = f_changed[1:1];
    assign _3053 = f_chg_now[1:1];
    assign _3055 = _3053 & _3054;
    assign _3058 = _3055 & _3057;
    assign _3068 = _3058 ? _3507 : _3066;
    assign _3049 = _360 == _1440;
    assign _3069 = _3049 ? _3068 : _3052;
    assign _42 = _3069;
    always @(posedge _353) begin
        if (_351)
            _3052 <= _1236;
        else
            _3052 <= _42;
    end
    assign _3468 = _840[1:1];
    assign _3470 = _3468 ? _3052 : _1236;
    assign _3474 = _3430 ? _3473 : _3470;
    assign _3086 = _3073 + _3507;
    assign _3082 = _3073 == _3543;
    assign _3083 = ~ _3082;
    assign _3080 = _840[2:2];
    assign _3084 = _3080 & _3083;
    assign _3087 = _3084 ? _3086 : _3073;
    assign _3077 = _840[2:2];
    assign _3078 = ~ _3077;
    assign _3075 = f_changed[2:2];
    assign _3074 = f_chg_now[2:2];
    assign _3076 = _3074 & _3075;
    assign _3079 = _3076 & _3078;
    assign _3089 = _3079 ? _3507 : _3087;
    assign _3070 = _360 == _1440;
    assign _3090 = _3070 ? _3089 : _3073;
    assign _43 = _3090;
    always @(posedge _353) begin
        if (_351)
            _3073 <= _1236;
        else
            _3073 <= _43;
    end
    assign _3464 = _840[2:2];
    assign _3466 = _3464 ? _3073 : _1236;
    assign _3107 = _3094 + _3507;
    assign _3103 = _3094 == _3543;
    assign _3104 = ~ _3103;
    assign _3101 = _840[3:3];
    assign _3105 = _3101 & _3104;
    assign _3108 = _3105 ? _3107 : _3094;
    assign _3098 = _840[3:3];
    assign _3099 = ~ _3098;
    assign _3096 = f_changed[3:3];
    assign _3095 = f_chg_now[3:3];
    assign _3097 = _3095 & _3096;
    assign _3100 = _3097 & _3099;
    assign _3110 = _3100 ? _3507 : _3108;
    assign _3091 = _360 == _1440;
    assign _3111 = _3091 ? _3110 : _3094;
    assign _44 = _3111;
    always @(posedge _353) begin
        if (_351)
            _3094 <= _1236;
        else
            _3094 <= _44;
    end
    assign _3461 = _840[3:3];
    assign _3463 = _3461 ? _3094 : _1236;
    assign _3467 = _3433 ? _3466 : _3463;
    assign _3475 = _3432 ? _3474 : _3467;
    assign _3128 = _3115 + _3507;
    assign _3124 = _3115 == _3543;
    assign _3125 = ~ _3124;
    assign _3122 = _840[4:4];
    assign _3126 = _3122 & _3125;
    assign _3129 = _3126 ? _3128 : _3115;
    assign _3119 = _840[4:4];
    assign _3120 = ~ _3119;
    assign _3117 = f_changed[4:4];
    assign _3116 = f_chg_now[4:4];
    assign _3118 = _3116 & _3117;
    assign _3121 = _3118 & _3120;
    assign _3131 = _3121 ? _3507 : _3129;
    assign _3112 = _360 == _1440;
    assign _3132 = _3112 ? _3131 : _3115;
    assign _45 = _3132;
    always @(posedge _353) begin
        if (_351)
            _3115 <= _1236;
        else
            _3115 <= _45;
    end
    assign _3456 = _840[4:4];
    assign _3458 = _3456 ? _3115 : _1236;
    assign _3149 = _3136 + _3507;
    assign _3145 = _3136 == _3543;
    assign _3146 = ~ _3145;
    assign _3143 = _840[5:5];
    assign _3147 = _3143 & _3146;
    assign _3150 = _3147 ? _3149 : _3136;
    assign _3140 = _840[5:5];
    assign _3141 = ~ _3140;
    assign _3138 = f_changed[5:5];
    assign _3137 = f_chg_now[5:5];
    assign _3139 = _3137 & _3138;
    assign _3142 = _3139 & _3141;
    assign _3152 = _3142 ? _3507 : _3150;
    assign _3133 = _360 == _1440;
    assign _3153 = _3133 ? _3152 : _3136;
    assign _46 = _3153;
    always @(posedge _353) begin
        if (_351)
            _3136 <= _1236;
        else
            _3136 <= _46;
    end
    assign _3453 = _840[5:5];
    assign _3455 = _3453 ? _3136 : _1236;
    assign _3459 = _3437 ? _3458 : _3455;
    assign _3170 = _3157 + _3507;
    assign _3166 = _3157 == _3543;
    assign _3167 = ~ _3166;
    assign _3164 = _840[6:6];
    assign _3168 = _3164 & _3167;
    assign _3171 = _3168 ? _3170 : _3157;
    assign _3161 = _840[6:6];
    assign _3162 = ~ _3161;
    assign _3159 = f_changed[6:6];
    assign _3158 = f_chg_now[6:6];
    assign _3160 = _3158 & _3159;
    assign _3163 = _3160 & _3162;
    assign _3173 = _3163 ? _3507 : _3171;
    assign _3154 = _360 == _1440;
    assign _3174 = _3154 ? _3173 : _3157;
    assign _47 = _3174;
    always @(posedge _353) begin
        if (_351)
            _3157 <= _1236;
        else
            _3157 <= _47;
    end
    assign _3449 = _840[6:6];
    assign _3451 = _3449 ? _3157 : _1236;
    assign _3191 = _3178 + _3507;
    assign _3187 = _3178 == _3543;
    assign _3188 = ~ _3187;
    assign _3185 = _840[7:7];
    assign _3189 = _3185 & _3188;
    assign _3192 = _3189 ? _3191 : _3178;
    assign _3182 = _840[7:7];
    assign _3183 = ~ _3182;
    assign _3180 = f_changed[7:7];
    assign _3179 = f_chg_now[7:7];
    assign _3181 = _3179 & _3180;
    assign _3184 = _3181 & _3183;
    assign _3194 = _3184 ? _3507 : _3192;
    assign _3175 = _360 == _1440;
    assign _3195 = _3175 ? _3194 : _3178;
    assign _48 = _3195;
    always @(posedge _353) begin
        if (_351)
            _3178 <= _1236;
        else
            _3178 <= _48;
    end
    assign _3446 = _840[7:7];
    assign _3448 = _3446 ? _3178 : _1236;
    assign _3452 = _3440 ? _3451 : _3448;
    assign _3460 = _3439 ? _3459 : _3452;
    assign _3476 = _3436 ? _3475 : _3460;
    assign _3441 = _869[7:7];
    assign _3440 = _869[6:6];
    assign _3442 = _3440 | _3441;
    assign _3438 = _869[5:5];
    assign _3437 = _869[4:4];
    assign _3439 = _3437 | _3438;
    assign _3443 = _3439 | _3442;
    assign _3434 = _869[3:3];
    assign _3433 = _869[2:2];
    assign _3435 = _3433 | _3434;
    assign _3431 = _869[1:1];
    assign _3430 = _869[0:0];
    assign _3432 = _3430 | _3431;
    assign _3436 = _3432 | _3435;
    assign _3444 = _3436 | _3443;
    assign _3477 = _3444 ? _3476 : _1236;
    assign _3214 = _3201 + _3507;
    assign _3210 = _3201 == _3543;
    assign _3211 = ~ _3210;
    assign _3208 = f_changed[0:0];
    assign _3212 = _3208 & _3211;
    assign _3215 = _3212 ? _3214 : _3201;
    assign _3205 = f_changed[0:0];
    assign _3206 = ~ _3205;
    assign _3204 = f_chg_now[0:0];
    assign _3207 = _3204 & _3206;
    assign _3217 = _3207 ? _3507 : _3215;
    assign _3198 = _360 == _1441;
    assign _3203 = _3198 ? _1236 : _3201;
    assign _3196 = _360 == _1440;
    assign _3218 = _3196 ? _3217 : _3203;
    assign _49 = _3218;
    always @(posedge _353) begin
        if (_351)
            _3201 <= _1236;
        else
            _3201 <= _49;
    end
    assign _3419 = f_watch[0:0];
    assign _3418 = f_changed[0:0];
    assign _3420 = _3418 & _3419;
    assign _3422 = _3420 ? _3201 : _1236;
    assign _3236 = _3223 + _3507;
    assign _3232 = _3223 == _3543;
    assign _3233 = ~ _3232;
    assign _3230 = f_changed[1:1];
    assign _3234 = _3230 & _3233;
    assign _3237 = _3234 ? _3236 : _3223;
    assign _3227 = f_changed[1:1];
    assign _3228 = ~ _3227;
    assign _3226 = f_chg_now[1:1];
    assign _3229 = _3226 & _3228;
    assign _3239 = _3229 ? _3507 : _3237;
    assign _3220 = _360 == _1441;
    assign _3225 = _3220 ? _1236 : _3223;
    assign _3219 = _360 == _1440;
    assign _3240 = _3219 ? _3239 : _3225;
    assign _50 = _3240;
    always @(posedge _353) begin
        if (_351)
            _3223 <= _1236;
        else
            _3223 <= _50;
    end
    assign _3414 = f_watch[1:1];
    assign _3413 = f_changed[1:1];
    assign _3415 = _3413 & _3414;
    assign _3417 = _3415 ? _3223 : _1236;
    assign _3423 = _3417 < _3422;
    assign _3424 = _3423 ? _3422 : _3417;
    assign _3258 = _3245 + _3507;
    assign _3254 = _3245 == _3543;
    assign _3255 = ~ _3254;
    assign _3252 = f_changed[2:2];
    assign _3256 = _3252 & _3255;
    assign _3259 = _3256 ? _3258 : _3245;
    assign _3249 = f_changed[2:2];
    assign _3250 = ~ _3249;
    assign _3248 = f_chg_now[2:2];
    assign _3251 = _3248 & _3250;
    assign _3261 = _3251 ? _3507 : _3259;
    assign _3242 = _360 == _1441;
    assign _3247 = _3242 ? _1236 : _3245;
    assign _3241 = _360 == _1440;
    assign _3262 = _3241 ? _3261 : _3247;
    assign _51 = _3262;
    always @(posedge _353) begin
        if (_351)
            _3245 <= _1236;
        else
            _3245 <= _51;
    end
    assign _3407 = f_watch[2:2];
    assign _3406 = f_changed[2:2];
    assign _3408 = _3406 & _3407;
    assign _3410 = _3408 ? _3245 : _1236;
    assign _3280 = _3267 + _3507;
    assign _3276 = _3267 == _3543;
    assign _3277 = ~ _3276;
    assign _3274 = f_changed[3:3];
    assign _3278 = _3274 & _3277;
    assign _3281 = _3278 ? _3280 : _3267;
    assign _3271 = f_changed[3:3];
    assign _3272 = ~ _3271;
    assign _3270 = f_chg_now[3:3];
    assign _3273 = _3270 & _3272;
    assign _3283 = _3273 ? _3507 : _3281;
    assign _3264 = _360 == _1441;
    assign _3269 = _3264 ? _1236 : _3267;
    assign _3263 = _360 == _1440;
    assign _3284 = _3263 ? _3283 : _3269;
    assign _52 = _3284;
    always @(posedge _353) begin
        if (_351)
            _3267 <= _1236;
        else
            _3267 <= _52;
    end
    assign _3402 = f_watch[3:3];
    assign _3401 = f_changed[3:3];
    assign _3403 = _3401 & _3402;
    assign _3405 = _3403 ? _3267 : _1236;
    assign _3411 = _3405 < _3410;
    assign _3412 = _3411 ? _3410 : _3405;
    assign _3425 = _3412 < _3424;
    assign _3426 = _3425 ? _3424 : _3412;
    assign _3302 = _3289 + _3507;
    assign _3298 = _3289 == _3543;
    assign _3299 = ~ _3298;
    assign _3296 = f_changed[4:4];
    assign _3300 = _3296 & _3299;
    assign _3303 = _3300 ? _3302 : _3289;
    assign _3293 = f_changed[4:4];
    assign _3294 = ~ _3293;
    assign _3292 = f_chg_now[4:4];
    assign _3295 = _3292 & _3294;
    assign _3305 = _3295 ? _3507 : _3303;
    assign _3286 = _360 == _1441;
    assign _3291 = _3286 ? _1236 : _3289;
    assign _3285 = _360 == _1440;
    assign _3306 = _3285 ? _3305 : _3291;
    assign _53 = _3306;
    always @(posedge _353) begin
        if (_351)
            _3289 <= _1236;
        else
            _3289 <= _53;
    end
    assign _3393 = f_watch[4:4];
    assign _3392 = f_changed[4:4];
    assign _3394 = _3392 & _3393;
    assign _3396 = _3394 ? _3289 : _1236;
    assign _3324 = _3311 + _3507;
    assign _3320 = _3311 == _3543;
    assign _3321 = ~ _3320;
    assign _3318 = f_changed[5:5];
    assign _3322 = _3318 & _3321;
    assign _3325 = _3322 ? _3324 : _3311;
    assign _3315 = f_changed[5:5];
    assign _3316 = ~ _3315;
    assign _3314 = f_chg_now[5:5];
    assign _3317 = _3314 & _3316;
    assign _3327 = _3317 ? _3507 : _3325;
    assign _3308 = _360 == _1441;
    assign _3313 = _3308 ? _1236 : _3311;
    assign _3307 = _360 == _1440;
    assign _3328 = _3307 ? _3327 : _3313;
    assign _54 = _3328;
    always @(posedge _353) begin
        if (_351)
            _3311 <= _1236;
        else
            _3311 <= _54;
    end
    assign _3388 = f_watch[5:5];
    assign _3387 = f_changed[5:5];
    assign _3389 = _3387 & _3388;
    assign _3391 = _3389 ? _3311 : _1236;
    assign _3397 = _3391 < _3396;
    assign _3398 = _3397 ? _3396 : _3391;
    assign _3346 = _3333 + _3507;
    assign _3342 = _3333 == _3543;
    assign _3343 = ~ _3342;
    assign _3340 = f_changed[6:6];
    assign _3344 = _3340 & _3343;
    assign _3347 = _3344 ? _3346 : _3333;
    assign _3337 = f_changed[6:6];
    assign _3338 = ~ _3337;
    assign _3336 = f_chg_now[6:6];
    assign _3339 = _3336 & _3338;
    assign _3349 = _3339 ? _3507 : _3347;
    assign _3330 = _360 == _1441;
    assign _3335 = _3330 ? _1236 : _3333;
    assign _3329 = _360 == _1440;
    assign _3350 = _3329 ? _3349 : _3335;
    assign _55 = _3350;
    always @(posedge _353) begin
        if (_351)
            _3333 <= _1236;
        else
            _3333 <= _55;
    end
    assign _3381 = f_watch[6:6];
    assign _3380 = f_changed[6:6];
    assign _3382 = _3380 & _3381;
    assign _3384 = _3382 ? _3333 : _1236;
    assign _3368 = _3355 + _3507;
    assign _3364 = _3355 == _3543;
    assign _3365 = ~ _3364;
    assign _3362 = f_changed[7:7];
    assign _3366 = _3362 & _3365;
    assign _3369 = _3366 ? _3368 : _3355;
    assign _3359 = f_changed[7:7];
    assign _3360 = ~ _3359;
    assign _3358 = f_chg_now[7:7];
    assign _3361 = _3358 & _3360;
    assign _3371 = _3361 ? _3507 : _3369;
    assign _3352 = _360 == _1441;
    assign _3357 = _3352 ? _1236 : _3355;
    assign _3351 = _360 == _1440;
    assign _3372 = _3351 ? _3371 : _3357;
    assign _56 = _3372;
    always @(posedge _353) begin
        if (_351)
            _3355 <= _1236;
        else
            _3355 <= _56;
    end
    assign _3376 = f_watch[7:7];
    assign _3375 = f_changed[7:7];
    assign _3377 = _3375 & _3376;
    assign _3379 = _3377 ? _3355 : _1236;
    assign _3385 = _3379 < _3384;
    assign _3386 = _3385 ? _3384 : _3379;
    assign _3399 = _3386 < _3398;
    assign _3400 = _3399 ? _3398 : _3386;
    assign _3427 = _3400 < _3426;
    assign _3428 = _3427 ? _3426 : _3400;
    assign _3429 = f_unexp_now ? _3428 : _1236;
    assign _3478 = f_amb_now ? _3477 : _3429;
    assign _3373 = ts_reg[2:0];
    assign _3479 = _3373 < _3478;
    assign _3481 = _3479 ? ts_hi_m1 : _3480;
    assign _3483 = { _3481,
                     _3482 };
    assign _3484 = { _3483,
                     _1369,
                     _2718,
                     _383 };
    always @(posedge _353) begin
        if (_351)
            _3487 <= _3542;
        else
            _3487 <= _3484;
    end
    assign _57 = _3487;
    always @(posedge _353) begin
        if (_351)
            _3504 <= _3542;
        else
            if (_3503)
                _3504 <= _57;
    end
    assign _3497 = _3495 + _3507;
    assign _3498 = _3492 ? _3497 : _3495;
    assign _58 = _3498;
    always @(posedge _353) begin
        if (_351)
            _3495 <= _1236;
        else
            _3495 <= _58;
    end
    always @* begin
        case (_3495)
        0:
            _3547 <= _3504;
        1:
            _3547 <= _3510;
        2:
            _3547 <= _3516;
        3:
            _3547 <= _3522;
        4:
            _3547 <= _3528;
        5:
            _3547 <= _3534;
        6:
            _3547 <= _3540;
        default:
            _3547 <= _3546;
        endcase
    end
    assign _59 = _3547;
    assign _7164 = _59[7:0];
    assign _7163 = _1497[2:0];
    always @* begin
        case (_7163)
        0:
            _7170 <= _7164;
        1:
            _7170 <= _7165;
        2:
            _7170 <= _7166;
        3:
            _7170 <= _7167;
        4:
            _7170 <= _7168;
        default:
            _7170 <= _7169;
        endcase
    end
    assign _7172 = _109 ? _1449 : _7170;
    assign _7161 = _62[31:24];
    assign _7160 = _62[23:16];
    assign _7159 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3548 = ~ f_sweeping;
    assign _3549 = _1477 & _3548;
    assign _3551 = _3549 ? _61 : _1416;
    assign _62 = _3551;
    assign _7158 = _62[7:0];
    assign _7157 = _1497[1:0];
    always @* begin
        case (_7157)
        0:
            _7162 <= _7158;
        1:
            _7162 <= _7159;
        2:
            _7162 <= _7160;
        default:
            _7162 <= _7161;
        endcase
    end
    assign _7151 = _63[23:20];
    assign _7152 = { _2367,
                     _7151 };
    assign _7149 = _63[19:12];
    assign _7147 = _63[11:8];
    assign _7148 = { _2367,
                     _7147 };
    assign _3552 = { _1899,
                     _2251 };
    assign _63 = _3552;
    assign _7145 = _63[7:0];
    assign _7144 = _70[39:32];
    assign _7143 = _70[31:24];
    assign _7142 = _70[23:16];
    assign _7141 = _70[15:8];
    assign _3587 = 8'b00000001;
    assign _3588 = _3582 + _3587;
    assign _3584 = _3582 == _1447;
    assign _3585 = ~ _3584;
    assign _3576 = ~ g_rx_push_0;
    assign _3573 = _2227 == _1236;
    assign _3574 = ~ _3573;
    assign _3570 = _1932 | _763;
    assign _3567 = ~ _2190;
    assign _3568 = _3566 & _3567;
    assign _3569 = _3568 & _1936;
    assign _3571 = _3569 & _3570;
    assign _3575 = _3571 & _3574;
    assign _3577 = _3575 & _3576;
    assign _3563 = _3558 & _3562;
    assign _3578 = _3563 | _3577;
    assign _3579 = _3578 | _102;
    assign _3586 = _3579 & _3585;
    assign _3589 = _3586 ? _3588 : _3582;
    assign _3591 = _3555 ? _1449 : _3589;
    assign _64 = _3591;
    always @(posedge _353) begin
        if (_351)
            _3582 <= _1449;
        else
            _3582 <= _64;
    end
    assign _3630 = _3624 + _3587;
    assign _3626 = _3624 == _1447;
    assign _3627 = ~ _3626;
    assign _3618 = ~ g_rx_push;
    assign _3615 = _1856 == _1236;
    assign _3616 = ~ _3615;
    assign _3612 = _1558 | _777;
    assign _3609 = ~ _1819;
    assign _3610 = _3608 & _3609;
    assign _3611 = _3610 & _1562;
    assign _3613 = _3611 & _3612;
    assign _3617 = _3613 & _3616;
    assign _3619 = _3617 & _3618;
    assign _3562 = _3559 ? _3561 : _737;
    assign _3604 = _3601 & _3562;
    assign _3605 = _3603 | _3604;
    assign _3620 = _3605 | _3619;
    assign _3621 = _3620 | _101;
    assign _3628 = _3621 & _3627;
    assign _3631 = _3628 ? _3630 : _3624;
    assign _3633 = _3555 ? _1449 : _3631;
    assign _65 = _3633;
    always @(posedge _353) begin
        if (_351)
            _3624 <= _1449;
        else
            _3624 <= _65;
    end
    assign _3686 = _3680 + _3587;
    assign _3682 = _3680 == _1447;
    assign _3683 = ~ _3682;
    assign _3676 = _3673 & _737;
    assign _3677 = _3675 | _3676;
    assign _3684 = _3677 & _3683;
    assign _3687 = _3684 ? _3686 : _3680;
    assign _3689 = _3555 ? _1449 : _3687;
    assign _66 = _3689;
    always @(posedge _353) begin
        if (_351)
            _3680 <= _1449;
        else
            _3680 <= _66;
    end
    assign _3699 = _3693 + _3587;
    assign _3695 = _3693 == _1447;
    assign _3696 = ~ _3695;
    assign _3697 = _3690 & _3696;
    assign _3700 = _3697 ? _3699 : _3693;
    assign _3702 = _3555 ? _1449 : _3700;
    assign _67 = _3702;
    always @(posedge _353) begin
        if (_351)
            _3693 <= _1449;
        else
            _3693 <= _67;
    end
    assign _3731 = _3725 + _3587;
    assign _3727 = _3725 == _1447;
    assign _3728 = ~ _3727;
    assign _3729 = _3722 & _3728;
    assign _3732 = _3729 ? _3731 : _3725;
    assign _3716 = _1427[5:5];
    assign _3715 = _3713 == _2367;
    assign _3717 = _3715 ? _3716 : _1228;
    assign _3718 = _3711 ? _3717 : _1228;
    assign _68 = _3718;
    always @(posedge _353) begin
        if (_351)
            _3555 <= _1228;
        else
            _3555 <= _68;
    end
    assign _3734 = _3555 ? _1449 : _3732;
    assign _69 = _3734;
    always @(posedge _353) begin
        if (_351)
            _3725 <= _1449;
        else
            _3725 <= _69;
    end
    assign _3735 = { _3725,
                     _3693,
                     _3680,
                     _3624,
                     _3582 };
    assign _70 = _3735;
    assign _7140 = _70[7:0];
    assign _7139 = _1497[3:0];
    always @* begin
        case (_7139)
        0:
            _7154 <= _7140;
        1:
            _7154 <= _7141;
        2:
            _7154 <= _7142;
        3:
            _7154 <= _7143;
        4:
            _7154 <= _7144;
        5:
            _7154 <= _7145;
        6:
            _7154 <= _7148;
        7:
            _7154 <= _7149;
        8:
            _7154 <= _7152;
        default:
            _7154 <= _1449;
        endcase
    end
    assign _71 = _1539;
    assign _7135 = { gnd,
                     _71 };
    assign _7134 = { _1236,
                     _2749 };
    assign _7131 = _2737[4:0];
    assign _7129 = _2737[5:5];
    assign _7132 = { _7129,
                     _2492,
                     _7131 };
    assign _7128 = 8'b01000000;
    assign _7127 = 8'b00100000;
    assign _7126 = 8'b00100100;
    assign _7125 = 8'b00000010;
    assign _3789 = 1'b1;
    assign _3751 = f_act_en & _3750;
    assign _3785 = _3751 & _3784;
    assign _3790 = _3785 ? _3789 : _3788;
    assign _3792 = _3738 ? _1228 : _3790;
    assign _72 = _3792;
    always @(posedge _353) begin
        if (_351)
            _3788 <= _1228;
        else
            _3788 <= _72;
    end
    assign _73 = _3788;
    assign _74 = f_sweeping;
    assign _75 = f_image_valid;
    assign _7124 = { _75,
                     _74,
                     _73,
                     _2814 };
    assign _3801 = _1497[3:0];
    assign _3803 = _3801 == _2357;
    assign _3804 = _3803 ? _1427 : _2561;
    assign _3805 = _3800 ? _3804 : _2561;
    assign _76 = _3805;
    always @(posedge _353) begin
        if (_351)
            _2561 <= _1449;
        else
            _2561 <= _76;
    end
    assign _3806 = _1497[3:0];
    assign _3808 = _3806 == _2362;
    assign _3809 = _3808 ? _1427 : _2564;
    assign _3810 = _3800 ? _3809 : _2564;
    assign _77 = _3810;
    always @(posedge _353) begin
        if (_351)
            _2564 <= _1449;
        else
            _2564 <= _77;
    end
    assign _3811 = _1497[3:0];
    assign _3813 = _3811 == _2367;
    assign _3814 = _3813 ? _1427 : _2567;
    assign _3815 = _3800 ? _3814 : _2567;
    assign _78 = _3815;
    always @(posedge _353) begin
        if (_351)
            _2567 <= _1449;
        else
            _2567 <= _78;
    end
    assign _7122 = _1497[3:0];
    always @* begin
        case (_7122)
        0:
            _7137 <= _2567;
        1:
            _7137 <= _2564;
        2:
            _7137 <= _2561;
        3:
            _7137 <= _7124;
        4:
            _7137 <= _7125;
        5:
            _7137 <= _7126;
        6:
            _7137 <= _7127;
        7:
            _7137 <= _7128;
        8:
            _7137 <= _6785;
        9:
            _7137 <= _6793;
        10:
            _7137 <= _6801;
        11:
            _7137 <= _6809;
        12:
            _7137 <= _7132;
        13:
            _7137 <= _7134;
        14:
            _7137 <= _7135;
        default:
            _7137 <= _1449;
        endcase
    end
    assign _7118 = _81[15:8];
    assign _3867 = _3865 ? _3507 : _3838;
    assign _3837 = f_lane0_out ? _3525 : _3513;
    assign _3838 = _3831 ? _3837 : _3834;
    assign _3868 = _2130 ? _3867 : _3838;
    assign _3870 = _3817 ? _1236 : _3868;
    assign _3872 = _3566 ? _1236 : _3870;
    assign _79 = _3872;
    always @(posedge _353) begin
        if (_351)
            _3834 <= _1236;
        else
            _3834 <= _79;
    end
    assign _3931 = { _763,
                     _766,
                     _769,
                     _772,
                     gnd,
                     _3834 };
    assign _3924 = _3922 ? _3507 : _3895;
    assign _3894 = f_lane1_out ? _3525 : _3513;
    assign _3895 = _3888 ? _3894 : _3891;
    assign _3925 = _1759 ? _3924 : _3895;
    assign _3927 = _3874 ? _1236 : _3925;
    assign _3929 = _3608 ? _1236 : _3927;
    assign _80 = _3929;
    always @(posedge _353) begin
        if (_351)
            _3891 <= _1236;
        else
            _3891 <= _80;
    end
    assign _3930 = { _777,
                     _780,
                     _783,
                     _786,
                     gnd,
                     _3891 };
    assign _3932 = { _3930,
                     _3931 };
    assign _81 = _3932;
    assign _7117 = _81[7:0];
    assign _7116 = _3938[23:16];
    assign _7115 = _3938[15:8];
    assign _3937 = 24'b000000000000000000000000;
    assign _3949 = _84[31:8];
    assign _3945 = _1497[3:0];
    assign _3947 = _3945 == _2327;
    assign _3943 = _1411 == _1236;
    assign _3941 = _1403 & _1408;
    assign _3944 = _3941 & _3943;
    assign _3948 = _3944 & _3947;
    assign _3950 = _3948 ? _3949 : _3938;
    assign _3951 = _3940 ? _3950 : _3938;
    assign _3952 = _3935 ? _3951 : _3938;
    assign _82 = _3952;
    always @(posedge _353) begin
        if (_351)
            _3938 <= _3937;
        else
            _3938 <= _82;
    end
    assign _7114 = _3938[7:0];
    assign _3953 = 32'b00000000000000000000000000000001;
    assign _3954 = ts_reg + _3953;
    assign _83 = _3954;
    always @(posedge _353) begin
        if (_351)
            ts_reg <= _1416;
        else
            ts_reg <= _83;
    end
    assign _84 = ts_reg;
    assign _7113 = _84[7:0];
    assign _85 = _1369;
    assign _7112 = { _2492,
                     _85 };
    assign _4027 = _4023 ? _4015 : _4026;
    assign _4029 = _3738 ? _1236 : _4027;
    assign _86 = _4029;
    always @(posedge _353) begin
        if (_351)
            _4026 <= _1236;
        else
            _4026 <= _86;
    end
    assign _87 = _4026;
    assign _4022 = ~ _4021;
    assign _4012 = _3960 ? _3507 : _3513;
    assign _4009 = _3984 ? _3519 : _3525;
    assign _4013 = _3976 ? _4012 : _4009;
    assign _4005 = _3993 ? _3531 : _3537;
    assign _4006 = _3998 ? _4005 : _3543;
    assign _4014 = _3989 ? _4013 : _4006;
    assign _3997 = _3996 & _3559;
    assign _3990 = _1882 | _1475;
    assign _3991 = _3990 | _3968;
    assign _3992 = _3991 | _1529;
    assign _3993 = f_sweeping & _3992;
    assign _3998 = _3993 | _3997;
    assign _3999 = _3998 | _1545;
    assign _3985 = f_image_valid & _2483;
    assign _3986 = ~ _3985;
    assign _3987 = _2468 & _3986;
    assign _3982 = _3979[1:1];
    assign _3983 = _3982 & _2410;
    assign _4037 = _1497[5:5];
    assign _4039 = _4037 == _1228;
    assign _4041 = _4039 ? _1440 : _2492;
    assign _4034 = _1497[5:5];
    assign _4036 = _4034 == _3789;
    assign _4043 = _4036 ? _1441 : _4041;
    assign _4044 = _4032 ? _4043 : _2492;
    assign _88 = _4044;
    always @(posedge _353) begin
        if (_351)
            _3979 <= _2492;
        else
            _3979 <= _88;
    end
    assign _3980 = _3979[0:0];
    assign _3981 = _3980 & _2384;
    assign _3984 = _3981 | _3983;
    assign _3988 = _3984 | _3987;
    assign _89 = _1365;
    always @(posedge _353) begin
        if (_351)
            _1433 <= _1228;
        else
            _1433 <= _89;
    end
    assign _3973 = _1365 | _1433;
    assign _3972 = _1475 & _1477;
    assign _3974 = _3972 & _3973;
    assign _3970 = ~ _1477;
    assign _3967 = _1411 == _3513;
    assign _3962 = _1395 == _1236;
    assign _3963 = _3935 & _3962;
    assign _3964 = _3963 & _1403;
    assign _3965 = _3964 & _1408;
    assign _3968 = _3965 & _3967;
    assign _1499 = 2'b11;
    assign _1498 = _1497[1:0];
    assign _1500 = _1498 == _1499;
    assign _4047 = _1500 ? _3789 : _1228;
    assign _1413 = _1411 == _3513;
    assign _1414 = _1410 & _1413;
    assign _4048 = _1414 ? _4047 : _1228;
    assign _90 = _4048;
    always @(posedge _353) begin
        if (_351)
            _1475 <= _1228;
        else
            _1475 <= _90;
    end
    assign _3969 = _1475 | _3968;
    assign _3971 = _3969 & _3970;
    assign _3975 = _3971 | _3974;
    assign _3959 = ~ _1477;
    assign _3958 = _1882 | _3957;
    assign _3960 = _3958 & _3959;
    assign _3976 = _3960 | _3975;
    assign _3989 = _3976 | _3988;
    assign _4000 = _3989 | _3999;
    assign _4015 = _4000 ? _4014 : _1236;
    assign _4017 = _4015 == _1236;
    assign _4018 = ~ _4017;
    assign _4023 = _4018 & _4022;
    assign _4055 = _4023 ? _3789 : _4021;
    assign _4051 = _1427[3:3];
    assign _4050 = _3713 == _2367;
    assign _4052 = _4050 ? _4051 : _1228;
    assign _4053 = _3711 ? _4052 : _1228;
    assign _91 = _4053;
    always @(posedge _353) begin
        if (_351)
            _3738 <= _1228;
        else
            _3738 <= _91;
    end
    assign _4057 = _3738 ? _1228 : _4055;
    assign _92 = _4057;
    always @(posedge _353) begin
        if (_351)
            _4021 <= _1228;
        else
            _4021 <= _92;
    end
    assign _93 = _4021;
    assign _94 = f_tx_empty;
    assign _95 = _1370;
    always @(posedge _353) begin
        if (_351)
            _1373 <= _1449;
        else
            _1373 <= _95;
    end
    assign _1370 = { _1369,
                     f_winner };
    assign _3720 = _1370 == _1373;
    assign _3721 = ~ _3720;
    assign _4058 = ~ _1365;
    assign _4059 = _1362 & _4058;
    assign _96 = _4059;
    always @(posedge _353) begin
        if (_351)
            _1365 <= _1228;
        else
            _1365 <= _96;
    end
    assign _1361 = _1360[2:2];
    assign _1362 = _1357 & _1361;
    assign _3719 = _1362 & _1365;
    assign _3722 = _3719 & _3721;
    assign _4061 = _3722 ? _3789 : _2727;
    assign _4063 = _2484 ? _1228 : _4061;
    assign _97 = _4063;
    always @(posedge _353) begin
        if (_351)
            _2727 <= _1228;
        else
            _2727 <= _97;
    end
    assign _98 = _2727;
    assign _3690 = _115 & _3006;
    assign _4068 = _3690 ? _3789 : _4066;
    assign _4070 = _2484 ? _1228 : _4068;
    assign _99 = _4070;
    always @(posedge _353) begin
        if (_351)
            _4066 <= _1228;
        else
            _4066 <= _99;
    end
    assign _100 = _4066;
    assign _4071 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4071;
    assign _101 = f_pkt_drop1;
    assign _4073 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4073;
    assign _102 = f_pkt_drop0;
    assign _4080 = _102 | _101;
    assign _4078 = _295 & _3561;
    assign _3674 = ~ _3673;
    assign _3667 = _3636 & f_eng_push;
    assign _3675 = _3667 & _3674;
    assign _3602 = ~ _3601;
    assign _3598 = _3594 & _3597;
    assign _3603 = _3598 & _3602;
    assign _4075 = _3603 | _3675;
    assign _103 = _4075;
    assign _4076 = f_rx_push & _737;
    assign _4077 = _4076 | _103;
    assign _4079 = _4077 | _4078;
    assign _4081 = _4079 | _4080;
    assign _4083 = _4081 ? _3789 : _2724;
    assign _4085 = _2484 ? _1228 : _4083;
    assign _104 = _4085;
    always @(posedge _353) begin
        if (_351)
            _2724 <= _1228;
        else
            _2724 <= _104;
    end
    assign _105 = _2724;
    assign _7110 = { _105,
                     _100,
                     _98,
                     _94,
                     _93,
                     _87 };
    assign _4087 = _3713 == _2347;
    assign _4088 = _4087 ? _1427 : _2558;
    assign _4089 = _3711 ? _4088 : _2558;
    assign _106 = _4089;
    always @(posedge _353) begin
        if (_351)
            _2558 <= _1449;
        else
            _2558 <= _106;
    end
    assign _7109 = { _2492,
                     _2480 };
    assign _7107 = { _2492,
                     _2475 };
    assign _7105 = { _2492,
                     _1360 };
    assign _107 = f_in_fetch;
    assign _108 = _3561;
    assign _109 = _2756;
    assign _7102 = ~ _109;
    assign _110 = _2803;
    assign _7101 = ~ _110;
    assign _2688 = _467[60:60];
    assign _2689 = f_in_eval & _2688;
    assign _111 = _2689;
    assign _4098 = _467[61:61];
    assign _4099 = f_entry_now & _4098;
    assign _4101 = _4099 ? _3789 : _2762;
    assign _4092 = _1427[2:2];
    assign _4091 = _3713 == _2367;
    assign _4093 = _4091 ? _4092 : _1228;
    assign _4094 = _3711 ? _4093 : _1228;
    assign _112 = _4094;
    always @(posedge _353) begin
        if (_351)
            _4097 <= _1228;
        else
            _4097 <= _112;
    end
    assign _4103 = _4097 ? _1228 : _4101;
    assign _4105 = _2484 ? _1228 : _4103;
    assign _113 = _4105;
    always @(posedge _353) begin
        if (_351)
            _2762 <= _1228;
        else
            _2762 <= _113;
    end
    assign _4125 = _116 + _2362;
    assign _4123 = _116 - _2362;
    assign _4126 = _3008 ? _4125 : _4123;
    assign _3491 = ~ _2756;
    assign _4111 = _1497[2:0];
    assign _4113 = _4111 == _3531;
    assign _4109 = _1411 == _3519;
    assign _4110 = _4107 & _4109;
    assign _4114 = _4110 & _4113;
    assign _4117 = _4114 ? _3789 : _1228;
    assign _114 = _4117;
    always @(posedge _353) begin
        if (_351)
            _3490 <= _1228;
        else
            _3490 <= _114;
    end
    assign _3492 = _3490 & _3491;
    assign _3006 = _116 == _2327;
    assign _3007 = ~ _3006;
    always @(posedge _353) begin
        if (_351)
            _4120 <= _1228;
        else
            _4120 <= f_viol_now;
    end
    assign _115 = _4120;
    assign _3008 = _115 & _3007;
    assign _4121 = _3008 ^ _3492;
    assign _4127 = _4121 ? _4126 : _116;
    always @(posedge _353) begin
        if (_351)
            _4130 <= _2367;
        else
            _4130 <= _4127;
    end
    assign _116 = _4130;
    assign _2756 = _116 == _2367;
    assign _2757 = ~ _2756;
    assign _4134 = _1427[4:0];
    assign _4131 = _1497[3:0];
    assign _4133 = _4131 == _2302;
    assign _4135 = _4133 ? _4134 : _2749;
    assign _4136 = _3800 ? _4135 : _2749;
    assign _117 = _4136;
    always @(posedge _353) begin
        if (_351)
            _2749 <= _2814;
        else
            _2749 <= _117;
    end
    assign _2750 = { gnd,
                     _2749 };
    assign _2751 = _2750 < _296;
    assign _2752 = ~ _2751;
    assign _2746 = _2737[5:5];
    assign _2753 = _2746 & _2752;
    assign _2736 = 6'b000000;
    assign _4141 = _1427[4:0];
    assign _4140 = _1427[7:7];
    assign _4142 = { _4140,
                     _4141 };
    assign _4137 = _1497[3:0];
    assign _4139 = _4137 == _2307;
    assign _4143 = _4139 ? _4142 : _2737;
    assign _4144 = _3800 ? _4143 : _2737;
    assign _118 = _4144;
    always @(posedge _353) begin
        if (_351)
            _2737 <= _2736;
        else
            _2737 <= _118;
    end
    assign _2738 = _2737[4:0];
    assign _2740 = _2738 == _2814;
    assign _2742 = _2740 ? _2820 : _2738;
    assign _2743 = { gnd,
                     _2742 };
    assign _2744 = _149 < _2743;
    assign _2745 = ~ _2744;
    assign _2754 = _2745 | _2753;
    assign _2758 = _2754 | _2757;
    assign _2759 = _2758 | _2693;
    assign _2763 = _2759 | _2762;
    assign _119 = _2763;
    assign _4149 = f_policy == _1499;
    assign _4151 = _4149 ? _3789 : _2693;
    assign _4147 = f_policy == _2492;
    assign _4153 = _4147 ? _3789 : _4151;
    assign _4154 = f_viol_now ? _4153 : _2693;
    assign _4155 = _1357 ? _2693 : _4154;
    assign _4145 = _360 == _1441;
    assign _4156 = _4145 ? _4155 : _2693;
    assign _4158 = _2484 ? _1228 : _4156;
    assign _120 = _4158;
    always @(posedge _353) begin
        if (_351)
            _2693 <= _1228;
        else
            _2693 <= _120;
    end
    assign _121 = _2693;
    assign _7034 = f_entry_now ? _1441 : _360;
    assign _7030 = _4174 ? _1440 : _360;
    assign _7021 = f_policy == _1499;
    assign _7023 = _7021 ? _2492 : _360;
    assign _7020 = f_policy == _1441;
    assign _7025 = _7020 ? _1440 : _7023;
    assign _7019 = f_policy == _2492;
    assign _7027 = _7019 ? _2492 : _7025;
    assign _7028 = f_viol_now ? _7027 : _360;
    assign _1352 = f_chgmask3 & f_multi_eff;
    assign _1354 = _1352 == _1449;
    assign _1345 = _1300 == _1225;
    assign _1340 = 16'b0000000000000000;
    assign _1341 = _1300 == _1340;
    assign _1342 = _1341 & _1322;
    assign _1339 = _1276 == _1296;
    assign _1343 = _1339 | _1342;
    assign _1346 = _1275 ? _1345 : _1343;
    assign _1336 = _821[3:0];
    assign _1338 = _1336 == _2367;
    assign _1347 = _1338 | _1346;
    assign _1334 = _1300 == _1225;
    assign _1330 = _1300 == _1340;
    assign _1331 = _1330 & _1322;
    assign _1328 = _1276 == _1296;
    assign _1332 = _1328 | _1331;
    assign _1335 = _1275 ? _1334 : _1332;
    assign _1326 = _1287 == _1225;
    assign _1321 = { _1243,
                     f_adjage3 };
    assign _1322 = _1273 < _1321;
    assign _1319 = _1287 == _1340;
    assign _1323 = _1319 & _1322;
    assign _1317 = _1276 == _1284;
    assign _1324 = _1317 | _1323;
    assign _1327 = _1275 ? _1326 : _1324;
    assign _1316 = _863[104:103];
    always @* begin
        case (_1316)
        0:
            _1348 <= vdd;
        1:
            _1348 <= _1327;
        2:
            _1348 <= _1335;
        default:
            _1348 <= _1347;
        endcase
    end
    assign _1315 = ~ _794;
    assign _1349 = _1315 | _1348;
    assign _1308 = _863[62:62];
    assign _1307 = _1305 == _2367;
    assign _1309 = _1307 & _1308;
    assign _1310 = _1309 & f_tx_last;
    assign _1311 = ~ _1310;
    assign _1305 = _863[61:58];
    always @* begin
        case (_1305)
        0:
            _1312 <= _1311;
        1:
            _1312 <= _725;
        2:
            _1312 <= _729;
        3:
            _1312 <= _733;
        4:
            _1312 <= f_tx_empty;
        5:
            _1312 <= _737;
        6:
            _1312 <= f_flag6;
        7:
            _1312 <= _758;
        8:
            _1312 <= _763;
        9:
            _1312 <= _766;
        10:
            _1312 <= _769;
        11:
            _1312 <= _772;
        12:
            _1312 <= _777;
        13:
            _1312 <= _780;
        14:
            _1312 <= _783;
        default:
            _1312 <= _786;
        endcase
    end
    assign _1313 = _1312 ^ _1308;
    assign _1300 = _863[57:42];
    assign _1302 = _1300 == _1225;
    assign _1295 = 17'b00000000000000000;
    assign _1291 = _1173[57:42];
    assign _1292 = { gnd,
                     _1291 };
    assign _1293 = _1292 + _1280;
    always @(posedge _353) begin
        if (_351)
            _1296 <= _1295;
        else
            _1296 <= _1293;
    end
    assign _1297 = _1296 < _1276;
    assign _1298 = ~ _1297;
    assign _1287 = _863[41:26];
    assign _1289 = _1287 == _1340;
    assign _1279 = 14'b00000000000000;
    assign _1280 = { _1279,
                     _1212 };
    assign _1277 = _1173[41:26];
    assign _1278 = { gnd,
                     _1277 };
    assign _1281 = _1278 + _1280;
    always @(posedge _353) begin
        if (_351)
            _1284 <= _1295;
        else
            _1284 <= _1281;
    end
    assign _1276 = { gnd,
                     _1273 };
    assign _1285 = _1276 < _1284;
    assign _1286 = ~ _1285;
    assign _1290 = _1286 | _1289;
    assign _1299 = _1290 & _1298;
    assign _1218 = _863[25:24];
    always @* begin
        case (_1218)
        0:
            _1273 <= f_clk0;
        1:
            _1273 <= _414;
        2:
            _1273 <= _417;
        default:
            _1273 <= _417;
        endcase
    end
    assign _1275 = _1273 == _1225;
    assign _1303 = _1275 ? _1302 : _1299;
    assign _1267 = f_changed_all & f_chgmask3;
    assign _1269 = _1267 == _1449;
    assign _1270 = ~ _1269;
    assign _1266 = f_chgmask3 == _1449;
    assign _1271 = _1266 | _1270;
    assign _1260 = _863[7:0];
    assign _1258 = _863[15:8];
    assign _1259 = _383 ^ _1258;
    assign _1261 = _1259 & _1260;
    assign _1263 = _1261 == _1449;
    assign _1264 = f_valid3 & _1263;
    assign _1272 = _1264 & _1271;
    assign _1304 = _1272 & _1303;
    assign _1314 = _1304 & _1313;
    assign _1350 = _1314 & _1349;
    assign _1351 = f_in_eval & _1350;
    assign _1355 = _1351 & _1354;
    assign f_fire3 = _1355 & _878;
    assign _843 = f_chgmask0 & f_multi_eff;
    assign _845 = _843 == _1449;
    assign _831 = _706 == _1225;
    assign _827 = _706 == _1340;
    assign _828 = _827 & _805;
    assign _825 = _422 == _702;
    assign _829 = _825 | _828;
    assign _832 = _420 ? _831 : _829;
    assign _822 = _821[3:0];
    assign _824 = _822 == _2367;
    assign _833 = _824 | _832;
    assign _817 = _706 == _1225;
    assign _813 = _706 == _1340;
    assign _814 = _813 & _805;
    assign _811 = _422 == _702;
    assign _815 = _811 | _814;
    assign _818 = _420 ? _817 : _815;
    assign _809 = _693 == _1225;
    assign _804 = { _1243,
                    f_adjage0 };
    assign _805 = _418 < _804;
    assign _799 = _693 == _1340;
    assign _806 = _799 & _805;
    assign _797 = _422 == _690;
    assign _807 = _797 | _806;
    assign _810 = _420 ? _809 : _807;
    assign _796 = _376[104:103];
    always @* begin
        case (_796)
        0:
            _834 <= vdd;
        1:
            _834 <= _810;
        2:
            _834 <= _818;
        default:
            _834 <= _833;
        endcase
    end
    assign _795 = ~ _794;
    assign _835 = _795 | _834;
    assign _714 = _376[62:62];
    assign _713 = _711 == _2367;
    assign _715 = _713 & _714;
    assign _719 = _715 & f_tx_last;
    assign _720 = ~ _719;
    assign _711 = _376[61:58];
    always @* begin
        case (_711)
        0:
            _787 <= _720;
        1:
            _787 <= _725;
        2:
            _787 <= _729;
        3:
            _787 <= _733;
        4:
            _787 <= f_tx_empty;
        5:
            _787 <= _737;
        6:
            _787 <= f_flag6;
        7:
            _787 <= _758;
        8:
            _787 <= _763;
        9:
            _787 <= _766;
        10:
            _787 <= _769;
        11:
            _787 <= _772;
        12:
            _787 <= _777;
        13:
            _787 <= _780;
        14:
            _787 <= _783;
        default:
            _787 <= _786;
        endcase
    end
    assign _788 = _787 ^ _714;
    assign _706 = _376[57:42];
    assign _708 = _706 == _1225;
    assign _697 = _445[57:42];
    assign _698 = { gnd,
                    _697 };
    assign _699 = _698 + _686;
    always @(posedge _353) begin
        if (_351)
            _702 <= _1295;
        else
            _702 <= _699;
    end
    assign _703 = _702 < _422;
    assign _704 = ~ _703;
    assign _693 = _376[41:26];
    assign _695 = _693 == _1340;
    assign _686 = { _1279,
                    _685 };
    assign _446 = _445[41:26];
    assign _447 = { gnd,
                    _446 };
    assign _687 = _447 + _686;
    always @(posedge _353) begin
        if (_351)
            _690 <= _1295;
        else
            _690 <= _687;
    end
    assign _422 = { gnd,
                    _418 };
    assign _691 = _422 < _690;
    assign _692 = ~ _691;
    assign _696 = _692 | _695;
    assign _705 = _696 & _704;
    assign _408 = _376[25:24];
    always @* begin
        case (_408)
        0:
            _418 <= f_clk0;
        1:
            _418 <= _414;
        2:
            _418 <= _417;
        default:
            _418 <= _417;
        endcase
    end
    assign _420 = _418 == _1225;
    assign _709 = _420 ? _708 : _705;
    assign _402 = f_changed_all & f_chgmask0;
    assign _404 = _402 == _1449;
    assign _405 = ~ _404;
    assign _393 = f_chgmask0 == _1449;
    assign _406 = _393 | _405;
    assign _386 = _376[7:0];
    assign _384 = _376[15:8];
    assign _385 = _383 ^ _384;
    assign _387 = _385 & _386;
    assign _389 = _387 == _1449;
    assign _6759 = f_beat + _3507;
    assign _4175 = _4174 ? _4172 : _1369;
    assign _4162 = _2484 ? _2480 : _4161;
    assign _122 = _4162;
    always @(posedge _353) begin
        if (_351)
            _4161 <= _2736;
        else
            _4161 <= _122;
    end
    assign _4165 = f_policy == _1441;
    assign _4166 = _4165 ? _4161 : _1369;
    assign _4167 = f_viol_now ? _4166 : _1369;
    assign _4176 = _1357 ? _4175 : _4167;
    assign _4163 = _360 == _1441;
    assign _4177 = _4163 ? _4176 : _1369;
    assign _4178 = _2484 ? _2475 : _4177;
    assign _123 = _4178;
    always @(posedge _353) begin
        if (_351)
            _1369 <= _2736;
        else
            _1369 <= _123;
    end
    assign _4171 = _863[110:105];
    assign _4170 = _857[110:105];
    assign _4169 = _851[110:105];
    assign _4168 = _376[110:105];
    always @* begin
        case (f_winner)
        0:
            _4172 <= _4168;
        1:
            _4172 <= _4169;
        2:
            _4172 <= _4170;
        default:
            _4172 <= _4171;
        endcase
    end
    assign _4173 = _4172 == _1369;
    assign _4174 = ~ _4173;
    assign _6755 = _4174 ? _1236 : f_beat;
    assign _6750 = f_policy == _1441;
    assign _6752 = _6750 ? _1236 : f_beat;
    assign _2711 = f_changed_all & f_watch;
    assign _2713 = _2711 == _1449;
    assign _2714 = ~ _2713;
    assign _2709 = ~ _1357;
    assign _2710 = f_in_eval & _2709;
    assign f_unexp_now = _2710 & _2714;
    assign _4182 = ~ f_amb_now;
    assign _4183 = _2708 & _4182;
    assign _4185 = _4183 ? _3789 : _4181;
    assign _4186 = _1357 ? _4181 : _4185;
    assign _4181 = f_act_en ? _1228 : _2706;
    assign _4179 = _360 == _1441;
    assign _4187 = _4179 ? _4186 : _4181;
    assign _124 = _4187;
    always @(posedge _353) begin
        if (_351)
            _2706 <= _1228;
        else
            _2706 <= _124;
    end
    assign _2707 = ~ _2706;
    assign _6744 = { _1243,
                     _6649 };
    assign _6740 = 16'b0000000000000001;
    assign _6741 = f_clk0 + _6740;
    assign _6737 = f_clk0 == _1225;
    assign _6738 = ~ _6737;
    assign _6739 = f_tick & _6738;
    assign _6742 = _6739 ? _6741 : f_clk0;
    assign _6635 = _467[26:24];
    assign _6633 = _863[93:91];
    assign _6632 = _857[93:91];
    assign _6631 = _851[93:91];
    assign _6630 = _376[93:91];
    assign _1161 = f_chgmask2 & f_multi_eff;
    assign _1163 = _1161 == _1449;
    assign _1154 = _1106 == _1225;
    assign _1150 = _1106 == _1340;
    assign _1151 = _1150 & _1131;
    assign _1148 = _1042 == _1102;
    assign _1152 = _1148 | _1151;
    assign _1155 = _1041 ? _1154 : _1152;
    assign _1145 = _821[3:0];
    assign _1147 = _1145 == _2367;
    assign _1156 = _1147 | _1155;
    assign _1143 = _1106 == _1225;
    assign _1139 = _1106 == _1340;
    assign _1140 = _1139 & _1131;
    assign _1137 = _1042 == _1102;
    assign _1141 = _1137 | _1140;
    assign _1144 = _1041 ? _1143 : _1141;
    assign _1135 = _1093 == _1225;
    assign _1130 = { _1243,
                     f_adjage2 };
    assign _1131 = _1039 < _1130;
    assign _1125 = _1093 == _1340;
    assign _1132 = _1125 & _1131;
    assign _1123 = _1042 == _1090;
    assign _1133 = _1123 | _1132;
    assign _1136 = _1041 ? _1135 : _1133;
    assign _1122 = _857[104:103];
    always @* begin
        case (_1122)
        0:
            _1157 <= vdd;
        1:
            _1157 <= _1136;
        2:
            _1157 <= _1144;
        default:
            _1157 <= _1156;
        endcase
    end
    assign _1121 = ~ _794;
    assign _1158 = _1121 | _1157;
    assign _1114 = _857[62:62];
    assign _1113 = _1111 == _2367;
    assign _1115 = _1113 & _1114;
    assign _1116 = _1115 & f_tx_last;
    assign _1117 = ~ _1116;
    assign _1111 = _857[61:58];
    always @* begin
        case (_1111)
        0:
            _1118 <= _1117;
        1:
            _1118 <= _725;
        2:
            _1118 <= _729;
        3:
            _1118 <= _733;
        4:
            _1118 <= f_tx_empty;
        5:
            _1118 <= _737;
        6:
            _1118 <= f_flag6;
        7:
            _1118 <= _758;
        8:
            _1118 <= _763;
        9:
            _1118 <= _766;
        10:
            _1118 <= _769;
        11:
            _1118 <= _772;
        12:
            _1118 <= _777;
        13:
            _1118 <= _780;
        14:
            _1118 <= _783;
        default:
            _1118 <= _786;
        endcase
    end
    assign _1119 = _1118 ^ _1114;
    assign _1106 = _857[57:42];
    assign _1108 = _1106 == _1225;
    assign _1097 = _1043[57:42];
    assign _1098 = { gnd,
                     _1097 };
    assign _1099 = _1098 + _1086;
    always @(posedge _353) begin
        if (_351)
            _1102 <= _1295;
        else
            _1102 <= _1099;
    end
    assign _1103 = _1102 < _1042;
    assign _1104 = ~ _1103;
    assign _1093 = _857[41:26];
    assign _1095 = _1093 == _1340;
    assign _1086 = { _1279,
                     _1085 };
    assign _1044 = _1043[41:26];
    assign _1045 = { gnd,
                     _1044 };
    assign _1087 = _1045 + _1086;
    always @(posedge _353) begin
        if (_351)
            _1090 <= _1295;
        else
            _1090 <= _1087;
    end
    assign _1042 = { gnd,
                     _1039 };
    assign _1091 = _1042 < _1090;
    assign _1092 = ~ _1091;
    assign _1096 = _1092 | _1095;
    assign _1105 = _1096 & _1104;
    assign _1038 = _857[25:24];
    always @* begin
        case (_1038)
        0:
            _1039 <= f_clk0;
        1:
            _1039 <= _414;
        2:
            _1039 <= _417;
        default:
            _1039 <= _417;
        endcase
    end
    assign _1041 = _1039 == _1225;
    assign _1109 = _1041 ? _1108 : _1105;
    assign _1032 = f_changed_all & f_chgmask2;
    assign _1034 = _1032 == _1449;
    assign _1035 = ~ _1034;
    assign _1031 = f_chgmask2 == _1449;
    assign _1036 = _1031 | _1035;
    assign _1025 = _857[7:0];
    assign _1023 = _857[15:8];
    assign _1024 = _383 ^ _1023;
    assign _1026 = _1024 & _1025;
    assign _1028 = _1026 == _1449;
    assign _1029 = f_valid2 & _1028;
    assign _1037 = _1029 & _1036;
    assign _1110 = _1037 & _1109;
    assign _1120 = _1110 & _1119;
    assign _1159 = _1120 & _1158;
    assign _1160 = f_in_eval & _1159;
    assign _1164 = _1160 & _1163;
    assign f_fire2 = _1164 & _878;
    assign _1168 = f_fire2 ? _1441 : _1499;
    assign f_policy = _467[59:58];
    assign _877 = f_policy == _1440;
    assign f_chgmask3 = _863[23:16];
    assign f_valid3 = _863[111:111];
    assign _867 = f_valid3 ? f_chgmask3 : _1449;
    assign f_chgmask2 = _857[23:16];
    assign f_valid2 = _857[111:111];
    assign _861 = f_valid2 ? f_chgmask2 : _1449;
    assign _855 = f_valid1 ? f_chgmask1 : _1449;
    assign f_chgmask0 = _376[23:16];
    assign _849 = f_valid0 ? f_chgmask0 : _1449;
    assign f_watch = _467[57:50];
    assign _850 = f_watch | _849;
    assign _856 = _850 | _855;
    assign _862 = _856 | _861;
    assign f_relevant = _862 | _867;
    assign _869 = f_multi_eff & f_relevant;
    assign _871 = _869 == _1449;
    assign _872 = ~ _871;
    assign f_amb_now = f_in_eval & _872;
    assign _874 = ~ f_amb_now;
    assign _878 = _874 | _877;
    assign _841 = f_changed & f_chg_now;
    assign _4192 = f_changed & f_chg_now;
    assign _4193 = _840 | _4192;
    assign _4189 = _360 == _1441;
    assign _4191 = _4189 ? _1449 : _840;
    assign _4188 = _360 == _1440;
    assign _4194 = _4188 ? _4193 : _4191;
    assign _4196 = _2484 ? _1449 : _4194;
    assign _125 = _4196;
    always @(posedge _353) begin
        if (_351)
            _840 <= _1449;
        else
            _840 <= _125;
    end
    assign f_multi_eff = _840 | _841;
    assign _1018 = f_chgmask1 & f_multi_eff;
    assign _1020 = _1018 == _1449;
    assign _1011 = _963 == _1225;
    assign _1007 = _963 == _1340;
    assign _1008 = _1007 & _988;
    assign _1005 = _899 == _959;
    assign _1009 = _1005 | _1008;
    assign _1012 = _898 ? _1011 : _1009;
    assign _820 = 16'b1010110011100001;
    assign _4201 = _821[10:10];
    assign _4200 = _821[12:12];
    assign _4202 = _4200 ^ _4201;
    assign _4199 = _821[13:13];
    assign _4203 = _4199 ^ _4202;
    assign _4198 = _821[15:15];
    assign _4204 = _4198 ^ _4203;
    assign _4197 = _821[14:0];
    assign _4205 = { _4197,
                     _4204 };
    assign _126 = _4205;
    always @(posedge _353) begin
        if (_351)
            _821 <= _820;
        else
            _821 <= _126;
    end
    assign _1002 = _821[3:0];
    assign _1004 = _1002 == _2367;
    assign _1013 = _1004 | _1012;
    assign _1000 = _963 == _1225;
    assign _996 = _963 == _1340;
    assign _997 = _996 & _988;
    assign _994 = _899 == _959;
    assign _998 = _994 | _997;
    assign _1001 = _898 ? _1000 : _998;
    assign _992 = _950 == _1225;
    assign _987 = { _1243,
                    f_adjage1 };
    assign _988 = _896 < _987;
    assign _982 = _950 == _1340;
    assign _989 = _982 & _988;
    assign _980 = _899 == _947;
    assign _990 = _980 | _989;
    assign _993 = _898 ? _992 : _990;
    assign _979 = _851[104:103];
    always @* begin
        case (_979)
        0:
            _1014 <= vdd;
        1:
            _1014 <= _993;
        2:
            _1014 <= _1001;
        default:
            _1014 <= _1013;
        endcase
    end
    assign _4206 = _1360[1:0];
    assign _4207 = _2484 ? _4206 : _792;
    assign _127 = _4207;
    always @(posedge _353) begin
        if (_351)
            _792 <= _2492;
        else
            _792 <= _127;
    end
    assign _794 = _792 == _1441;
    assign _978 = ~ _794;
    assign _1015 = _978 | _1014;
    assign _4211 = _3922 ? _3789 : _4209;
    assign _4209 = _3888 ? _3789 : _786;
    assign _4212 = _1759 ? _4211 : _4209;
    assign _4214 = _3874 ? _1228 : _4212;
    assign _4216 = _3608 ? _1228 : _4214;
    assign _128 = _4216;
    always @(posedge _353) begin
        if (_351)
            _786 <= _1228;
        else
            _786 <= _128;
    end
    assign _4231 = _4223 ^ _4230;
    assign _4239 = _4231 & _4238;
    assign _4241 = _4239 == _1340;
    assign _4218 = ~ _4217;
    assign _4242 = _4218 & _4241;
    assign _4244 = _4242 ? _3789 : _783;
    assign _4245 = _1773 ? _4244 : _783;
    assign _4246 = _3922 ? _783 : _4245;
    assign _4247 = _1759 ? _4246 : _783;
    assign _4249 = _3874 ? _1228 : _4247;
    assign _4251 = _3608 ? _1228 : _4249;
    assign _129 = _4251;
    always @(posedge _353) begin
        if (_351)
            _783 <= _1228;
        else
            _783 <= _129;
    end
    assign _4259 = _290[1:1];
    assign _4260 = ~ _4259;
    assign _4255 = _1497[4:0];
    assign _4257 = _4255 == _2922;
    assign _4252 = _1497[5:5];
    assign _4254 = _4252 == _3789;
    assign _4258 = _4254 & _4257;
    assign _4261 = _4258 & _4260;
    assign _4262 = _4261 ? _1427 : _4237;
    assign _4263 = _4032 ? _4262 : _4237;
    assign _130 = _4263;
    always @(posedge _353) begin
        if (_351)
            _4237 <= _1449;
        else
            _4237 <= _130;
    end
    assign _4271 = _290[1:1];
    assign _4272 = ~ _4271;
    assign _4267 = _1497[4:0];
    assign _4269 = _4267 == _2928;
    assign _4264 = _1497[5:5];
    assign _4266 = _4264 == _3789;
    assign _4270 = _4266 & _4269;
    assign _4273 = _4270 & _4272;
    assign _4274 = _4273 ? _1427 : _4234;
    assign _4275 = _4032 ? _4274 : _4234;
    assign _131 = _4275;
    always @(posedge _353) begin
        if (_351)
            _4234 <= _1449;
        else
            _4234 <= _131;
    end
    assign _4238 = { _4234,
                     _4237 };
    assign _4283 = _290[1:1];
    assign _4284 = ~ _4283;
    assign _4279 = _1497[4:0];
    assign _4281 = _4279 == _2910;
    assign _4276 = _1497[5:5];
    assign _4278 = _4276 == _3789;
    assign _4282 = _4278 & _4281;
    assign _4285 = _4282 & _4284;
    assign _4286 = _4285 ? _1427 : _4229;
    assign _4287 = _4032 ? _4286 : _4229;
    assign _132 = _4287;
    always @(posedge _353) begin
        if (_351)
            _4229 <= _1449;
        else
            _4229 <= _132;
    end
    assign _4295 = _290[1:1];
    assign _4296 = ~ _4295;
    assign _4291 = _1497[4:0];
    assign _4293 = _4291 == _2916;
    assign _4288 = _1497[5:5];
    assign _4290 = _4288 == _3789;
    assign _4294 = _4290 & _4293;
    assign _4297 = _4294 & _4296;
    assign _4298 = _4297 ? _1427 : _4226;
    assign _4299 = _4032 ? _4298 : _4226;
    assign _133 = _4299;
    always @(posedge _353) begin
        if (_351)
            _4226 <= _1449;
        else
            _4226 <= _133;
    end
    assign _4230 = { _4226,
                     _4229 };
    assign _4338 = g_crc_0[31:16];
    assign _4339 = _4338 ^ _4230;
    assign _4340 = _4339 & _4238;
    assign _4342 = _4340 == _1340;
    assign _4313 = _3913 == _4312;
    assign _4314 = ~ _4313;
    assign _4316 = _4306 ? _4315 : g_crc_bad;
    assign _4317 = _1773 ? _4316 : g_crc_bad;
    assign _4318 = _3922 ? g_crc_bad : _4317;
    assign _4319 = _1759 ? _4318 : g_crc_bad;
    assign _4321 = _3874 ? _1228 : _4319;
    assign _134 = _4321;
    always @(posedge _353) begin
        if (_351)
            g_crc_bad <= _1228;
        else
            g_crc_bad <= _134;
    end
    assign _4315 = g_crc_bad | _4314;
    assign _4332 = ~ _4315;
    assign _4330 = 6'b000001;
    assign _4331 = g_left_0 == _4330;
    assign _4333 = _4331 ? _4332 : _780;
    assign _4334 = _4306 ? _4333 : _780;
    assign _4335 = _1773 ? _4334 : _780;
    assign _4336 = _3922 ? _780 : _4335;
    assign _4337 = _1759 ? _4336 : _780;
    assign _4325 = ~ _3608;
    assign _4323 = ~ _3874;
    assign _4322 = g_rx_push & _4217;
    assign _4324 = _4322 & _4323;
    assign _4326 = _4324 & _4325;
    assign _135 = _4326;
    always @(posedge _353) begin
        if (_351)
            g_resid_chk <= _1228;
        else
            g_resid_chk <= _135;
    end
    assign _4343 = g_resid_chk ? _4342 : _4337;
    assign _4345 = _3874 ? _1228 : _4343;
    assign _4347 = _3608 ? _1228 : _4345;
    assign _136 = _4347;
    always @(posedge _353) begin
        if (_351)
            _780 <= _1228;
        else
            _780 <= _136;
    end
    assign _4351 = _3865 ? _3789 : _4349;
    assign _4349 = _3831 ? _3789 : _772;
    assign _4352 = _2130 ? _4351 : _4349;
    assign _4354 = _3817 ? _1228 : _4352;
    assign _4356 = _3566 ? _1228 : _4354;
    assign _137 = _4356;
    always @(posedge _353) begin
        if (_351)
            _772 <= _1228;
        else
            _772 <= _137;
    end
    assign _4371 = _4363 ^ _4370;
    assign _4379 = _4371 & _4378;
    assign _4381 = _4379 == _1340;
    assign _4358 = ~ _4357;
    assign _4382 = _4358 & _4381;
    assign _4384 = _4382 ? _3789 : _769;
    assign _4385 = _2144 ? _4384 : _769;
    assign _4386 = _3865 ? _769 : _4385;
    assign _4387 = _2130 ? _4386 : _769;
    assign _4389 = _3817 ? _1228 : _4387;
    assign _4391 = _3566 ? _1228 : _4389;
    assign _138 = _4391;
    always @(posedge _353) begin
        if (_351)
            _769 <= _1228;
        else
            _769 <= _138;
    end
    assign _4399 = _290[0:0];
    assign _4400 = ~ _4399;
    assign _4395 = _1497[4:0];
    assign _4397 = _4395 == _2922;
    assign _4392 = _1497[5:5];
    assign _4394 = _4392 == _1228;
    assign _4398 = _4394 & _4397;
    assign _4401 = _4398 & _4400;
    assign _4402 = _4401 ? _1427 : _4377;
    assign _4403 = _4032 ? _4402 : _4377;
    assign _139 = _4403;
    always @(posedge _353) begin
        if (_351)
            _4377 <= _1449;
        else
            _4377 <= _139;
    end
    assign _4411 = _290[0:0];
    assign _4412 = ~ _4411;
    assign _4407 = _1497[4:0];
    assign _4409 = _4407 == _2928;
    assign _4404 = _1497[5:5];
    assign _4406 = _4404 == _1228;
    assign _4410 = _4406 & _4409;
    assign _4413 = _4410 & _4412;
    assign _4414 = _4413 ? _1427 : _4374;
    assign _4415 = _4032 ? _4414 : _4374;
    assign _140 = _4415;
    always @(posedge _353) begin
        if (_351)
            _4374 <= _1449;
        else
            _4374 <= _140;
    end
    assign _4378 = { _4374,
                     _4377 };
    assign _4423 = _290[0:0];
    assign _4424 = ~ _4423;
    assign _4419 = _1497[4:0];
    assign _4421 = _4419 == _2910;
    assign _4416 = _1497[5:5];
    assign _4418 = _4416 == _1228;
    assign _4422 = _4418 & _4421;
    assign _4425 = _4422 & _4424;
    assign _4426 = _4425 ? _1427 : _4369;
    assign _4427 = _4032 ? _4426 : _4369;
    assign _141 = _4427;
    always @(posedge _353) begin
        if (_351)
            _4369 <= _1449;
        else
            _4369 <= _141;
    end
    assign _4435 = _290[0:0];
    assign _4436 = ~ _4435;
    assign _4431 = _1497[4:0];
    assign _4433 = _4431 == _2916;
    assign _4428 = _1497[5:5];
    assign _4430 = _4428 == _1228;
    assign _4434 = _4430 & _4433;
    assign _4437 = _4434 & _4436;
    assign _4438 = _4437 ? _1427 : _4366;
    assign _4439 = _4032 ? _4438 : _4366;
    assign _142 = _4439;
    always @(posedge _353) begin
        if (_351)
            _4366 <= _1449;
        else
            _4366 <= _142;
    end
    assign _4370 = { _4366,
                     _4369 };
    assign _4478 = g_crc[31:16];
    assign _4479 = _4478 ^ _4370;
    assign _4480 = _4479 & _4378;
    assign _4482 = _4480 == _1340;
    assign _4453 = _3856 == _4452;
    assign _4454 = ~ _4453;
    assign _4456 = _4446 ? _4455 : g_crc_bad_0;
    assign _4457 = _2144 ? _4456 : g_crc_bad_0;
    assign _4458 = _3865 ? g_crc_bad_0 : _4457;
    assign _4459 = _2130 ? _4458 : g_crc_bad_0;
    assign _4461 = _3817 ? _1228 : _4459;
    assign _143 = _4461;
    always @(posedge _353) begin
        if (_351)
            g_crc_bad_0 <= _1228;
        else
            g_crc_bad_0 <= _143;
    end
    assign _4455 = g_crc_bad_0 | _4454;
    assign _4472 = ~ _4455;
    assign _4471 = g_left == _4330;
    assign _4473 = _4471 ? _4472 : _766;
    assign _4474 = _4446 ? _4473 : _766;
    assign _4475 = _2144 ? _4474 : _766;
    assign _4476 = _3865 ? _766 : _4475;
    assign _4477 = _2130 ? _4476 : _766;
    assign _4465 = ~ _3566;
    assign _4463 = ~ _3817;
    assign _4462 = g_rx_push_0 & _4357;
    assign _4464 = _4462 & _4463;
    assign _4466 = _4464 & _4465;
    assign _144 = _4466;
    always @(posedge _353) begin
        if (_351)
            g_resid_chk_0 <= _1228;
        else
            g_resid_chk_0 <= _144;
    end
    assign _4483 = g_resid_chk_0 ? _4482 : _4477;
    assign _4485 = _3817 ? _1228 : _4483;
    assign _4487 = _3566 ? _1228 : _4485;
    assign _145 = _4487;
    always @(posedge _353) begin
        if (_351)
            _766 <= _1228;
        else
            _766 <= _145;
    end
    assign _4489 = _3713 == _2342;
    assign _4490 = _4489 ? _1427 : _756;
    assign _4491 = _3711 ? _4490 : _756;
    assign _146 = _4491;
    always @(posedge _353) begin
        if (_351)
            _756 <= _1449;
        else
            _756 <= _146;
    end
    assign _757 = _756[6:0];
    assign _753 = f_rx_sr[7:1];
    assign _758 = _753 == _757;
    assign _751 = f_rx_sr[7:7];
    assign _749 = f_rx_sr[6:6];
    assign _747 = f_rx_sr[5:5];
    assign _745 = f_rx_sr[4:4];
    assign _743 = f_rx_sr[3:3];
    assign _741 = f_rx_sr[2:2];
    assign _739 = f_rx_sr[1:1];
    assign _738 = f_rx_sr[0:0];
    assign _740 = _738 ^ _739;
    assign _742 = _740 ^ _741;
    assign _744 = _742 ^ _743;
    assign _746 = _744 ^ _745;
    assign _748 = _746 ^ _747;
    assign _750 = _748 ^ _749;
    assign f_flag6 = _750 ^ _751;
    assign _736 = 6'b100000;
    assign _4510 = _149 + _4330;
    assign _4508 = _149 - _4330;
    assign _4511 = _2792 ? _4510 : _4508;
    assign _2803 = _149 == _2736;
    assign _2804 = ~ _2803;
    assign _4493 = _1411 == _3531;
    assign _4106 = _1398 & _1403;
    assign _4107 = _4106 & _1408;
    assign _4494 = _4107 & _4493;
    assign _4497 = _4494 ? _3789 : _1228;
    assign _147 = _4497;
    always @(posedge _353) begin
        if (_351)
            _2801 <= _1228;
        else
            _2801 <= _147;
    end
    assign _2805 = _2801 & _2804;
    assign _2791 = ~ _737;
    assign _4504 = ~ _4503;
    assign _4500 = _3636 | f_eng_push;
    assign _4498 = _3594 | _3597;
    assign _4499 = _3558 | _4498;
    assign _4501 = _4499 | _4500;
    assign _4505 = _4501 & _4504;
    assign f_rx_push = _4505;
    assign _2792 = f_rx_push & _2791;
    assign _4506 = _2792 ^ _2805;
    assign _4512 = _4506 ? _4511 : _149;
    always @(posedge _353) begin
        if (_351)
            _4515 <= _2736;
        else
            _4515 <= _4512;
    end
    assign _149 = _4515;
    assign _737 = _149 == _736;
    assign _733 = f_rx_sr[0:0];
    assign _4741 = _728[7:1];
    assign _4742 = { vdd,
                     _4741 };
    assign _4739 = _4731[7:7];
    assign _4738 = _4731[6:6];
    assign _4737 = _4731[5:5];
    assign _4736 = _4731[4:4];
    assign _4735 = _4731[3:3];
    assign _4734 = _4731[2:2];
    assign _4733 = _4731[1:1];
    assign _4732 = _4731[0:0];
    assign _4740 = { _4732,
                     _4733,
                     _4734,
                     _4735,
                     _4736,
                     _4737,
                     _4738,
                     _4739 };
    assign _4731 = f_tx_empty ? _1447 : _4729;
    always @* begin
        case (f_a_tx_op)
        0:
            _4743 <= _728;
        1:
            _4743 <= _4731;
        2:
            _4743 <= _4740;
        default:
            _4743 <= _4742;
        endcase
    end
    assign _4744 = f_act_en ? _4743 : _728;
    assign _150 = _4744;
    always @(posedge _353) begin
        if (_351)
            _728 <= _1449;
        else
            _728 <= _150;
    end
    assign _729 = _728[0:0];
    assign _4755 = 8'b00001000;
    assign _4754 = 8'b00000111;
    assign _4753 = _723 - _3587;
    assign _4750 = _467[30:29];
    assign _4748 = _863[99:98];
    assign _4747 = _857[99:98];
    assign _4746 = _851[99:98];
    assign _4745 = _376[99:98];
    always @* begin
        case (f_winner)
        0:
            _4749 <= _4745;
        1:
            _4749 <= _4746;
        2:
            _4749 <= _4747;
        default:
            _4749 <= _4748;
        endcase
    end
    assign _4751 = f_entry_now ? _4750 : _4749;
    always @* begin
        case (_4751)
        0:
            _4756 <= _723;
        1:
            _4756 <= _4753;
        2:
            _4756 <= _4754;
        default:
            _4756 <= _4755;
        endcase
    end
    assign _4757 = f_act_en ? _4756 : _723;
    assign _151 = _4757;
    always @(posedge _353) begin
        if (_351)
            _723 <= _1449;
        else
            _723 <= _151;
    end
    assign _725 = _723 == _1449;
    assign f_tx_head_mark = _4728[8:8];
    assign _6614 = _296 + _4330;
    assign _6612 = _296 - _4330;
    assign _6615 = _4534 ? _6614 : _6612;
    assign _3561 = _296 == _736;
    assign _4533 = ~ _3561;
    assign _4530 = ~ _3559;
    assign _4763 = _4760 ? _3789 : _1228;
    assign _152 = _4763;
    always @(posedge _353) begin
        if (_351)
            _3996 <= _1228;
        else
            _3996 <= _152;
    end
    assign _4531 = _3996 & _4530;
    assign _3556 = _2195 & _1936;
    assign _3557 = ~ _3556;
    assign _2232 = ~ g_rx_push_0;
    assign _2226 = g_bitpos + _3507;
    assign _2221 = ~ _2143;
    assign g_tx_bit = _2211 & _2219;
    assign _2222 = g_tx_bit & _2221;
    assign _2223 = _2222 & g_data_left;
    assign _2224 = _2179 | _2223;
    assign _2227 = _2224 ? _2226 : g_bitpos;
    assign _2229 = _2227 == _1236;
    assign _2230 = ~ _2229;
    assign _2191 = _2190 & _1936;
    assign _2231 = _2191 & _2230;
    assign _2233 = _2231 & _2232;
    always @(posedge _353) begin
        if (_351)
            _2236 <= _1228;
        else
            _2236 <= _2233;
    end
    assign _2184 = g_bitpos == _3543;
    assign _2171 = g_cnt[5:0];
    assign _2176 = _2171 < _2175;
    assign _2177 = ~ _2176;
    assign _2167 = g_cnt[15:6];
    assign _2169 = _2167 == _1240;
    assign _2170 = ~ _2169;
    assign _2178 = _2170 | _2177;
    assign _6596 = ~ _1938;
    assign _6597 = _1936 & _6596;
    assign _6598 = _6597 | _2197;
    assign _6601 = _6598 ? _1440 : _1441;
    assign _6589 = ~ _2219;
    assign _6590 = _2211 & _6589;
    assign _6591 = _763 | _6590;
    assign _6592 = _6591 | _6581;
    assign _6594 = _6592 ? _1441 : _6588;
    assign _6575 = g_run + _3507;
    assign _6572 = g_run + _3507;
    assign _6568 = vdd == g_last;
    assign _6566 = g_run == _1236;
    assign _6567 = ~ _6566;
    assign _6569 = _6567 & _6568;
    assign _6573 = _6569 ? _6572 : _3507;
    assign _6564 = _2134 == _1441;
    assign _6576 = _6564 ? _6575 : _6573;
    assign _6577 = _6576 == _2141;
    assign _6558 = g_run + _3507;
    assign _6554 = gnd == g_last;
    assign _6552 = g_run == _1236;
    assign _6553 = ~ _6552;
    assign _6555 = _6553 & _6554;
    assign _6559 = _6555 ? _6558 : _3507;
    assign _6550 = _2134 == _1441;
    assign _6561 = _6550 ? _1236 : _6559;
    assign _6562 = _6561 == _2141;
    assign _6578 = _3856 ? _6577 : _6562;
    assign _6579 = _2137 & _6578;
    assign _6580 = ~ _6579;
    assign _6546 = g_left == _4330;
    assign _6544 = g_left == _2736;
    assign _6547 = _4446 ? _6546 : _6544;
    assign _6539 = g_cnt + _6740;
    assign _6540 = _6539 == _2164;
    assign _6537 = g_cnt == _2164;
    assign _6541 = _2166 ? _6540 : _6537;
    assign _6535 = ~ _3865;
    assign _6536 = _2130 & _6535;
    assign _6542 = _6536 & _6541;
    assign _6548 = _6542 & _6547;
    assign _6581 = _6548 & _6580;
    assign _6583 = _6581 ? _1499 : _6534;
    assign _6585 = _3865 ? _2492 : _6583;
    assign _6531 = _2219 ? _6529 : _1499;
    assign _6525 = _1963 & _1961;
    assign _6527 = _6525 ? _1441 : g_mode_0;
    assign _6529 = _2199 ? _1441 : _6527;
    assign _6532 = _2211 ? _6531 : _6529;
    assign _4795 = _2219 ? _4794 : _4766;
    assign _4796 = _2211 ? _4795 : _4766;
    assign _153 = _4796;
    always @(posedge _353) begin
        if (_351)
            _4766 <= _1228;
        else
            _4766 <= _153;
    end
    assign _4808 = ~ _4794;
    assign _4806 = ~ f_lane0_out;
    assign _4807 = _4794 ? f_lane0_out : _4806;
    always @* begin
        case (_1964)
        0:
            _4809 <= _4794;
        1:
            _4809 <= _4807;
        2:
            _4809 <= _4808;
        default:
            _4809 <= _4794;
        endcase
    end
    assign _4810 = _2219 ? _4809 : _3789;
    assign _4811 = _2211 ? _4810 : f_lane0_out;
    assign _4803 = ~ _2210;
    assign _4800 = _1964 == _1441;
    assign _4797 = ~ _1936;
    assign _4798 = _1932 & _4797;
    assign _4801 = _4798 & _4800;
    assign _4802 = _4801 & _2129;
    assign _4804 = _4802 & _4803;
    assign _4812 = _4804 ? _4766 : _4811;
    assign _4814 = _3831 ? _3789 : _4812;
    assign _4816 = _2190 ? _3789 : _4814;
    assign _4818 = _3817 ? _3789 : _4816;
    assign _4820 = _3566 ? _3789 : _4818;
    assign _154 = _4820;
    always @(posedge _353) begin
        if (_351)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _154;
    end
    assign _3829 = _1954 == f_lane0_out;
    assign _3830 = ~ _3829;
    assign _2105 = _2099 == _1340;
    assign _2102 = _2020 == _2099;
    assign _2093 = _1981[15:2];
    assign _2094 = { _2492,
                     _2093 };
    assign _2090 = _1981[15:1];
    assign _2091 = { _1228,
                     _2090 };
    assign _2095 = _2091 + _2094;
    assign _2087 = _1981[15:1];
    assign _2088 = { _1228,
                     _2087 };
    assign _2085 = _1936 & _1966;
    assign _2096 = _2085 ? _2095 : _2088;
    always @(posedge _353) begin
        if (_351)
            _2099 <= _1340;
        else
            _2099 <= _2096;
    end
    assign _2100 = g_ph == _2099;
    assign _2084 = ~ _2083;
    assign _2101 = _2084 & _2100;
    assign _2103 = _2077 ? _2102 : _2101;
    assign _2106 = _1969 ? _2105 : _2103;
    assign _2129 = _1938 ? _2128 : _2106;
    assign _3825 = _1964 == _1441;
    assign _3826 = ~ _3825;
    assign _3822 = ~ _1938;
    assign _3820 = _1935[6:6];
    assign _6499 = ~ _1564;
    assign _6500 = _1562 & _6499;
    assign _6501 = _6500 | _1826;
    assign _6504 = _6501 ? _1440 : _1441;
    assign _6492 = ~ _1848;
    assign _6493 = _1840 & _6492;
    assign _6494 = _777 | _6493;
    assign _6495 = _6494 | _6484;
    assign _6497 = _6495 ? _1441 : _6491;
    assign _6478 = g_run_0 + _3507;
    assign _6475 = g_run_0 + _3507;
    assign _6471 = vdd == g_last_0;
    assign _6469 = g_run_0 == _1236;
    assign _6470 = ~ _6469;
    assign _6472 = _6470 & _6471;
    assign _6476 = _6472 ? _6475 : _3507;
    assign _6467 = _1763 == _1441;
    assign _6479 = _6467 ? _6478 : _6476;
    assign _6480 = _6479 == _1770;
    assign _6461 = g_run_0 + _3507;
    assign _6457 = gnd == g_last_0;
    assign _6455 = g_run_0 == _1236;
    assign _6456 = ~ _6455;
    assign _6458 = _6456 & _6457;
    assign _6462 = _6458 ? _6461 : _3507;
    assign _6453 = _1763 == _1441;
    assign _6464 = _6453 ? _1236 : _6462;
    assign _6465 = _6464 == _1770;
    assign _6481 = _3913 ? _6480 : _6465;
    assign _6482 = _1766 & _6481;
    assign _6483 = ~ _6482;
    assign _6449 = g_left_0 == _4330;
    assign _6447 = g_left_0 == _2736;
    assign _6450 = _4306 ? _6449 : _6447;
    assign _6442 = g_cnt_0 + _6740;
    assign _6443 = _6442 == _1793;
    assign _6440 = g_cnt_0 == _1793;
    assign _6444 = _1795 ? _6443 : _6440;
    assign _6438 = ~ _3922;
    assign _6439 = _1759 & _6438;
    assign _6445 = _6439 & _6444;
    assign _6451 = _6445 & _6450;
    assign _6484 = _6451 & _6483;
    assign _6486 = _6484 ? _1499 : _6437;
    assign _6488 = _3922 ? _2492 : _6486;
    assign _6434 = _1848 ? _6432 : _1499;
    assign _6428 = _1589 & _1587;
    assign _6430 = _6428 ? _1441 : g_mode;
    assign _6432 = _1828 ? _1441 : _6430;
    assign _6435 = _1840 ? _6434 : _6432;
    assign _4852 = _1848 ? _4851 : _4823;
    assign _4853 = _1840 ? _4852 : _4823;
    assign _155 = _4853;
    always @(posedge _353) begin
        if (_351)
            _4823 <= _1228;
        else
            _4823 <= _155;
    end
    assign _4865 = ~ _4851;
    assign _4863 = ~ f_lane1_out;
    assign _4864 = _4851 ? f_lane1_out : _4863;
    always @* begin
        case (_1590)
        0:
            _4866 <= _4851;
        1:
            _4866 <= _4864;
        2:
            _4866 <= _4865;
        default:
            _4866 <= _4851;
        endcase
    end
    assign _4867 = _1848 ? _4866 : _3789;
    assign _4868 = _1840 ? _4867 : f_lane1_out;
    assign _4860 = ~ _1839;
    assign _4857 = _1590 == _1441;
    assign _4854 = ~ _1562;
    assign _4855 = _1558 & _4854;
    assign _4858 = _4855 & _4857;
    assign _4859 = _4858 & _1758;
    assign _4861 = _4859 & _4860;
    assign _4869 = _4861 ? _4823 : _4868;
    assign _4871 = _3888 ? _3789 : _4869;
    assign _4873 = _1819 ? _3789 : _4871;
    assign _4875 = _3874 ? _3789 : _4873;
    assign _4877 = _3608 ? _3789 : _4875;
    assign _156 = _4877;
    always @(posedge _353) begin
        if (_351)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _156;
    end
    assign _3886 = _1580 == f_lane1_out;
    assign _3887 = ~ _3886;
    assign _3882 = _1590 == _1441;
    assign _3883 = ~ _3882;
    assign _3879 = ~ _1564;
    assign _3877 = _1561[6:6];
    assign _3875 = ~ _1562;
    assign _3876 = _1558 & _3875;
    assign _3878 = _3876 & _3877;
    assign _3880 = _3878 & _3879;
    assign _3884 = _3880 & _3883;
    assign _3885 = _3884 & _1758;
    assign _3888 = _3885 & _3887;
    assign _6437 = _3888 ? _2492 : _6435;
    assign _1734 = _1728 == _1340;
    assign _1731 = _1649 == _1728;
    assign _1722 = _1607[15:2];
    assign _1723 = { _2492,
                     _1722 };
    assign _1719 = _1607[15:1];
    assign _1720 = { _1228,
                     _1719 };
    assign _1724 = _1720 + _1723;
    assign _1716 = _1607[15:1];
    assign _1717 = { _1228,
                     _1716 };
    assign _1714 = _1562 & _1592;
    assign _1725 = _1714 ? _1724 : _1717;
    always @(posedge _353) begin
        if (_351)
            _1728 <= _1340;
        else
            _1728 <= _1725;
    end
    assign _1729 = g_ph_0 == _1728;
    assign _1713 = ~ _1712;
    assign _1730 = _1713 & _1729;
    assign _1705 = ~ g_hoff_0;
    assign _1682 = _1679[17:0];
    assign _1678 = 19'b0000000000000000000;
    assign _1676 = _1613 + _1615;
    always @(posedge _353) begin
        if (_351)
            _1679 <= _1678;
        else
            _1679 <= _1676;
    end
    assign _1680 = _1679[18:18];
    assign _1681 = ~ _1680;
    assign _1683 = { _1681,
                     _1682 };
    assign _1674 = _1666[17:0];
    assign _1672 = _1666[18:18];
    assign _1673 = ~ _1672;
    assign _1675 = { _1673,
                     _1674 };
    assign _1684 = _1675 < _1683;
    assign _1669 = _1666[17:0];
    assign _1664 = ~ _1644;
    assign _1663 = ~ _1662;
    assign _1665 = _1663 & _1664;
    assign _1659 = { gnd,
                     g_ph_0 };
    assign _1652 = g_ph_0 == _1340;
    assign _1653 = { _1652,
                     _1652 };
    assign _1654 = { _1653,
                     _1653 };
    assign _1655 = { _1654,
                     _1654 };
    assign _1656 = { _1655,
                     _1655 };
    assign _1657 = { _1656,
                     _1652 };
    assign _1650 = { gnd,
                     _1649 };
    assign _1658 = _1650 | _1657;
    assign _1643 = ~ _1642;
    assign _6376 = ~ g_hoff_0;
    assign _6373 = _1589 & _1587;
    assign _6374 = _6373 & _1592;
    assign _6375 = _6374 ? _1642 : g_hoff_0;
    assign _1708 = _1692 < g_ph_0;
    assign _1709 = ~ _1708;
    assign _1649 = g_ph_0 - _6740;
    assign _6359 = g_ph_0 + _6740;
    assign _6360 = _1712 ? _6359 : g_ph_0;
    assign _6361 = _1706 ? _1649 : _6360;
    assign _6363 = _1595 ? _1340 : _6361;
    assign _6365 = _6363 + _6740;
    assign _4924 = _4920 == _1295;
    assign _4916 = { gnd,
                     _1607 };
    always @(posedge _353) begin
        if (_351)
            _4919 <= _1295;
        else
            _4919 <= _4916;
    end
    assign _4911 = 17'b00000000000000001;
    assign _4910 = { gnd,
                     _1607 };
    assign _4912 = _4910 - _4911;
    always @(posedge _353) begin
        if (_351)
            _4915 <= _1295;
        else
            _4915 <= _4912;
    end
    assign _4888 = _290[1:1];
    assign _4889 = ~ _4888;
    assign _4884 = _1497[4:0];
    assign _4886 = _4884 == _2826;
    assign _4881 = _1497[5:5];
    assign _4883 = _4881 == _3789;
    assign _4887 = _4883 & _4886;
    assign _4890 = _4887 & _4889;
    assign _4891 = _4890 ? _1427 : _4880;
    assign _4892 = _4032 ? _4891 : _4880;
    assign _157 = _4892;
    always @(posedge _353) begin
        if (_351)
            _4880 <= _1449;
        else
            _4880 <= _157;
    end
    assign _4928 = { gnd,
                     _4880 };
    assign _4930 = _4929[7:0];
    assign _4931 = _4926 ? _4930 : _4901;
    assign _4932 = _4898 ? _4931 : _4901;
    assign _4934 = _3874 ? _1449 : _4932;
    assign _158 = _4934;
    always @(posedge _353) begin
        if (_351)
            _4901 <= _1449;
        else
            _4901 <= _158;
    end
    assign _4927 = { gnd,
                     _4901 };
    assign _4929 = _4927 + _4928;
    assign _4935 = _4929[8:8];
    assign _4936 = _4926 ? _4935 : g_extra;
    assign _4937 = _4898 ? _4936 : g_extra;
    assign _4939 = _3874 ? _1228 : _4937;
    assign _159 = _4939;
    always @(posedge _353) begin
        if (_351)
            g_extra <= _1228;
        else
            g_extra <= _159;
    end
    assign _4920 = g_extra ? _4919 : _4915;
    assign _4906 = { gnd,
                     g_ph_0 };
    assign _4921 = _4906 == _4920;
    assign _4904 = ~ _1712;
    assign _4903 = ~ _1706;
    assign _4905 = _4903 & _4904;
    assign _4922 = _4905 & _4921;
    assign _4925 = _1595 ? _4924 : _4922;
    assign _4902 = ~ _1564;
    assign _4926 = _4902 & _4925;
    assign _6367 = _4926 ? _1340 : _6365;
    assign _4897 = ~ _1564;
    assign _6344 = ~ _1922;
    assign _6337 = _2419 ? _3789 : _2414;
    assign _3778 = ~ _3777;
    assign _3771 = g_bitpos_0 == _1236;
    assign _1770 = _1762[4:2];
    assign _6314 = g_run_0 + _3507;
    assign _6315 = _3913 ? _6314 : _1236;
    assign _6310 = g_run_0 + _3507;
    assign _6306 = _3913 == g_last_0;
    assign _6304 = g_run_0 == _1236;
    assign _6305 = ~ _6304;
    assign _6307 = _6305 & _6306;
    assign _6311 = _6307 ? _6310 : _3507;
    assign _6302 = _1763 == _1441;
    assign _6316 = _6302 ? _6315 : _6311;
    assign _6317 = _3922 ? _6300 : _6316;
    assign _6296 = g_run_0 + _3507;
    assign _6297 = _4851 ? _6296 : _1236;
    assign _6292 = g_run_0 + _3507;
    assign _6288 = _4851 == g_last_0;
    assign _6286 = g_run_0 == _1236;
    assign _6287 = ~ _6286;
    assign _6289 = _6287 & _6288;
    assign _6293 = _6289 ? _6292 : _3507;
    assign _6284 = _1763 == _1441;
    assign _6298 = _6284 ? _6297 : _6293;
    assign _4959 = _4958 ? _4956 : g_lim;
    assign _4960 = g_len_cap ? _4959 : g_lim;
    assign _160 = _4960;
    always @(posedge _353) begin
        if (_351)
            g_lim <= _1449;
        else
            g_lim <= _160;
    end
    assign _1792 = { _1449,
                     g_lim };
    assign _4968 = _290[1:1];
    assign _4969 = ~ _4968;
    assign _4964 = _1497[4:0];
    assign _4966 = _4964 == _2934;
    assign _4961 = _1497[5:5];
    assign _4963 = _4961 == _3789;
    assign _4967 = _4963 & _4966;
    assign _4970 = _4967 & _4969;
    assign _4971 = _4970 ? _1427 : _1786;
    assign _4972 = _4032 ? _4971 : _1786;
    assign _161 = _4972;
    always @(posedge _353) begin
        if (_351)
            _1786 <= _1449;
        else
            _1786 <= _161;
    end
    assign _4980 = _290[1:1];
    assign _4981 = ~ _4980;
    assign _4976 = _1497[4:0];
    assign _4978 = _4976 == _2940;
    assign _4973 = _1497[5:5];
    assign _4975 = _4973 == _3789;
    assign _4979 = _4975 & _4978;
    assign _4982 = _4979 & _4981;
    assign _4983 = _4982 ? _1427 : _1783;
    assign _4984 = _4032 ? _4983 : _1783;
    assign _162 = _4984;
    always @(posedge _353) begin
        if (_351)
            _1783 <= _1449;
        else
            _1783 <= _162;
    end
    assign _1787 = { _1783,
                     _1786 };
    assign _4222 = g_sr[14:0];
    assign _4223 = { _4222,
                     _3913 };
    assign _4985 = _1773 ? _4223 : g_sr;
    assign _4986 = _3922 ? g_sr : _4985;
    assign _4987 = _1759 ? _4986 : g_sr;
    assign _4989 = _3874 ? _1340 : _4987;
    assign _163 = _4989;
    always @(posedge _353) begin
        if (_351)
            g_sr <= _1340;
        else
            g_sr <= _163;
    end
    assign _4951 = g_sr[3:0];
    assign _4997 = _290[1:1];
    assign _4998 = ~ _4997;
    assign _4993 = _1497[4:0];
    assign _4995 = _4993 == _2952;
    assign _4990 = _1497[5:5];
    assign _4992 = _4990 == _3789;
    assign _4996 = _4992 & _4995;
    assign _4999 = _4996 & _4998;
    assign _5000 = _4999 ? _1427 : _4949;
    assign _5001 = _4032 ? _5000 : _4949;
    assign _164 = _5001;
    always @(posedge _353) begin
        if (_351)
            _4949 <= _1449;
        else
            _4949 <= _164;
    end
    assign _4950 = _4949[3:0];
    assign _4952 = _4950 < _4951;
    assign _4953 = _4952 ? _4950 : _4951;
    assign _4955 = { _1228,
                     _4953,
                     _1236 };
    assign _4945 = { _2492,
                     _1804 };
    assign _4956 = _4945 + _4955;
    assign _4957 = { _1449,
                     _4956 };
    assign _4958 = _4957 < _1787;
    assign _5027 = _4958 ? _3789 : g_len_known;
    assign _5009 = g_cnt_0[5:0];
    assign _5014 = _5009 == _5013;
    assign _5005 = g_cnt_0[15:6];
    assign _5007 = _5005 == _1240;
    assign _5003 = ~ _4217;
    assign _5002 = _1803[7:7];
    assign _5004 = _5002 & _5003;
    assign _5008 = _5004 & _5007;
    assign _5015 = _5008 & _5014;
    assign _5017 = _5015 ? _3789 : g_len_cap;
    assign _5018 = _1795 ? _5017 : g_len_cap;
    assign _5019 = _1773 ? _5018 : g_len_cap;
    assign _5020 = _3922 ? g_len_cap : _5019;
    assign _5021 = _1759 ? _5020 : g_len_cap;
    assign _5023 = g_len_cap ? _1228 : _5021;
    assign _5025 = _3874 ? _1228 : _5023;
    assign _165 = _5025;
    always @(posedge _353) begin
        if (_351)
            g_len_cap <= _1228;
        else
            g_len_cap <= _165;
    end
    assign _5028 = g_len_cap ? _5027 : g_len_known;
    assign _5030 = _3874 ? _1228 : _5028;
    assign _166 = _5030;
    always @(posedge _353) begin
        if (_351)
            g_len_known <= _1228;
        else
            g_len_known <= _166;
    end
    assign _1793 = g_len_known ? _1792 : _1787;
    assign _6276 = g_cnt_0 + _6740;
    assign _6277 = _1795 ? _6276 : _6274;
    assign _6278 = _1773 ? _6277 : _6274;
    assign _6251 = _3922 ? _6250 : _3913;
    assign _4848 = _4840[7:7];
    assign _4847 = _4840[6:6];
    assign _4846 = _4840[5:5];
    assign _4845 = _4840[4:4];
    assign _4844 = _4840[3:3];
    assign _4843 = _4840[2:2];
    assign _4842 = _4840[1:1];
    assign _4838 = _4830[7:7];
    assign _4837 = _4830[6:6];
    assign _4836 = _4830[5:5];
    assign _4835 = _4830[4:4];
    assign _4834 = _4830[3:3];
    assign _4833 = _4830[2:2];
    assign _4832 = _4830[1:1];
    assign _5034 = _2419 ? _2789 : _5033;
    assign _167 = _5034;
    always @(posedge _353) begin
        if (_351)
            _5033 <= _1449;
        else
            _5033 <= _167;
    end
    assign _168 = _5033;
    assign _4725 = _4537 == _3000;
    assign _4726 = _4534 & _4725;
    assign _4723 = 9'b000000000;
    always @(posedge _353) begin
        if (_351)
            _4727 <= _4723;
        else
            if (_4726)
                _4727 <= _4527;
    end
    assign _4719 = _4537 == _2994;
    assign _4720 = _4534 & _4719;
    always @(posedge _353) begin
        if (_351)
            _4721 <= _4723;
        else
            if (_4720)
                _4721 <= _4527;
    end
    assign _4713 = _4537 == _2988;
    assign _4714 = _4534 & _4713;
    always @(posedge _353) begin
        if (_351)
            _4715 <= _4723;
        else
            if (_4714)
                _4715 <= _4527;
    end
    assign _4707 = _4537 == _2982;
    assign _4708 = _4534 & _4707;
    always @(posedge _353) begin
        if (_351)
            _4709 <= _4723;
        else
            if (_4708)
                _4709 <= _4527;
    end
    assign _4701 = _4537 == _2976;
    assign _4702 = _4534 & _4701;
    always @(posedge _353) begin
        if (_351)
            _4703 <= _4723;
        else
            if (_4702)
                _4703 <= _4527;
    end
    assign _4695 = _4537 == _2970;
    assign _4696 = _4534 & _4695;
    always @(posedge _353) begin
        if (_351)
            _4697 <= _4723;
        else
            if (_4696)
                _4697 <= _4527;
    end
    assign _4689 = _4537 == _2964;
    assign _4690 = _4534 & _4689;
    always @(posedge _353) begin
        if (_351)
            _4691 <= _4723;
        else
            if (_4690)
                _4691 <= _4527;
    end
    assign _4683 = _4537 == _2958;
    assign _4684 = _4534 & _4683;
    always @(posedge _353) begin
        if (_351)
            _4685 <= _4723;
        else
            if (_4684)
                _4685 <= _4527;
    end
    assign _4677 = _4537 == _2952;
    assign _4678 = _4534 & _4677;
    always @(posedge _353) begin
        if (_351)
            _4679 <= _4723;
        else
            if (_4678)
                _4679 <= _4527;
    end
    assign _4671 = _4537 == _2946;
    assign _4672 = _4534 & _4671;
    always @(posedge _353) begin
        if (_351)
            _4673 <= _4723;
        else
            if (_4672)
                _4673 <= _4527;
    end
    assign _4665 = _4537 == _2940;
    assign _4666 = _4534 & _4665;
    always @(posedge _353) begin
        if (_351)
            _4667 <= _4723;
        else
            if (_4666)
                _4667 <= _4527;
    end
    assign _4659 = _4537 == _2934;
    assign _4660 = _4534 & _4659;
    always @(posedge _353) begin
        if (_351)
            _4661 <= _4723;
        else
            if (_4660)
                _4661 <= _4527;
    end
    assign _4653 = _4537 == _2928;
    assign _4654 = _4534 & _4653;
    always @(posedge _353) begin
        if (_351)
            _4655 <= _4723;
        else
            if (_4654)
                _4655 <= _4527;
    end
    assign _4647 = _4537 == _2922;
    assign _4648 = _4534 & _4647;
    always @(posedge _353) begin
        if (_351)
            _4649 <= _4723;
        else
            if (_4648)
                _4649 <= _4527;
    end
    assign _4641 = _4537 == _2916;
    assign _4642 = _4534 & _4641;
    always @(posedge _353) begin
        if (_351)
            _4643 <= _4723;
        else
            if (_4642)
                _4643 <= _4527;
    end
    assign _4635 = _4537 == _2910;
    assign _4636 = _4534 & _4635;
    always @(posedge _353) begin
        if (_351)
            _4637 <= _4723;
        else
            if (_4636)
                _4637 <= _4527;
    end
    assign _4629 = _4537 == _2904;
    assign _4630 = _4534 & _4629;
    always @(posedge _353) begin
        if (_351)
            _4631 <= _4723;
        else
            if (_4630)
                _4631 <= _4527;
    end
    assign _4623 = _4537 == _2898;
    assign _4624 = _4534 & _4623;
    always @(posedge _353) begin
        if (_351)
            _4625 <= _4723;
        else
            if (_4624)
                _4625 <= _4527;
    end
    assign _4617 = _4537 == _2892;
    assign _4618 = _4534 & _4617;
    always @(posedge _353) begin
        if (_351)
            _4619 <= _4723;
        else
            if (_4618)
                _4619 <= _4527;
    end
    assign _4611 = _4537 == _2886;
    assign _4612 = _4534 & _4611;
    always @(posedge _353) begin
        if (_351)
            _4613 <= _4723;
        else
            if (_4612)
                _4613 <= _4527;
    end
    assign _4605 = _4537 == _2880;
    assign _4606 = _4534 & _4605;
    always @(posedge _353) begin
        if (_351)
            _4607 <= _4723;
        else
            if (_4606)
                _4607 <= _4527;
    end
    assign _4599 = _4537 == _2874;
    assign _4600 = _4534 & _4599;
    always @(posedge _353) begin
        if (_351)
            _4601 <= _4723;
        else
            if (_4600)
                _4601 <= _4527;
    end
    assign _4593 = _4537 == _2868;
    assign _4594 = _4534 & _4593;
    always @(posedge _353) begin
        if (_351)
            _4595 <= _4723;
        else
            if (_4594)
                _4595 <= _4527;
    end
    assign _4587 = _4537 == _2862;
    assign _4588 = _4534 & _4587;
    always @(posedge _353) begin
        if (_351)
            _4589 <= _4723;
        else
            if (_4588)
                _4589 <= _4527;
    end
    assign _4581 = _4537 == _2856;
    assign _4582 = _4534 & _4581;
    always @(posedge _353) begin
        if (_351)
            _4583 <= _4723;
        else
            if (_4582)
                _4583 <= _4527;
    end
    assign _4575 = _4537 == _2850;
    assign _4576 = _4534 & _4575;
    always @(posedge _353) begin
        if (_351)
            _4577 <= _4723;
        else
            if (_4576)
                _4577 <= _4527;
    end
    assign _4569 = _4537 == _2844;
    assign _4570 = _4534 & _4569;
    always @(posedge _353) begin
        if (_351)
            _4571 <= _4723;
        else
            if (_4570)
                _4571 <= _4527;
    end
    assign _4563 = _4537 == _2838;
    assign _4564 = _4534 & _4563;
    always @(posedge _353) begin
        if (_351)
            _4565 <= _4723;
        else
            if (_4564)
                _4565 <= _4527;
    end
    assign _4557 = _4537 == _2832;
    assign _4558 = _4534 & _4557;
    always @(posedge _353) begin
        if (_351)
            _4559 <= _4723;
        else
            if (_4558)
                _4559 <= _4527;
    end
    assign _4551 = _4537 == _2826;
    assign _4552 = _4534 & _4551;
    always @(posedge _353) begin
        if (_351)
            _4553 <= _4723;
        else
            if (_4552)
                _4553 <= _4527;
    end
    assign _4545 = _4537 == _2820;
    assign _4546 = _4534 & _4545;
    always @(posedge _353) begin
        if (_351)
            _4547 <= _4723;
        else
            if (_4546)
                _4547 <= _4527;
    end
    assign _5036 = _4537 + _2820;
    assign _5037 = _4534 ? _5036 : _4537;
    assign _169 = _5037;
    always @(posedge _353) begin
        if (_351)
            _4537 <= _2814;
        else
            _4537 <= _169;
    end
    assign _4539 = _4537 == _2814;
    assign _4540 = _4534 & _4539;
    assign _5045 = _5044 ? g_byte_0 : _5042;
    assign _5043 = _5039 ? g_byte_0 : _5042;
    assign _5046 = _3601 ? _5045 : _5043;
    assign _170 = _5046;
    always @(posedge _353) begin
        if (_351)
            _5042 <= _1449;
        else
            _5042 <= _170;
    end
    assign _5173 = _3594 ? _5042 : g_byte_0;
    assign _5115 = _5114 ? f_eng_d : _5051;
    assign _5113 = _5048 ? f_eng_d : _5051;
    assign _5116 = _3673 ? _5115 : _5113;
    assign _171 = _5116;
    always @(posedge _353) begin
        if (_351)
            _5051 <= _1449;
        else
            _5051 <= _171;
    end
    assign _5104 = f_rx_sr[0:0];
    assign _5106 = { _5104,
                     _1436 };
    assign _5102 = f_rx_sr[7:7];
    assign _5103 = { _1436,
                     _5102 };
    assign _5107 = f_rx_msb ? _5106 : _5103;
    assign _5097 = f_rx_sr[1:0];
    assign _5099 = { _5097,
                     _2736 };
    assign _5095 = f_rx_sr[7:6];
    assign _5096 = { _2736,
                     _5095 };
    assign _5100 = f_rx_msb ? _5099 : _5096;
    assign _5090 = f_rx_sr[2:0];
    assign _5092 = { _5090,
                     _2814 };
    assign _5088 = f_rx_sr[7:5];
    assign _5089 = { _2814,
                     _5088 };
    assign _5093 = f_rx_msb ? _5092 : _5089;
    assign _5083 = f_rx_sr[3:0];
    assign _5085 = { _5083,
                     _2367 };
    assign _5081 = f_rx_sr[7:4];
    assign _5082 = { _2367,
                     _5081 };
    assign _5086 = f_rx_msb ? _5085 : _5082;
    assign _5076 = f_rx_sr[4:0];
    assign _5078 = { _5076,
                     _1236 };
    assign _5074 = f_rx_sr[7:3];
    assign _5075 = { _1236,
                     _5074 };
    assign _5079 = f_rx_msb ? _5078 : _5075;
    assign _5069 = f_rx_sr[5:0];
    assign _5071 = { _5069,
                     _2492 };
    assign _5067 = f_rx_sr[7:2];
    assign _5068 = { _2492,
                     _5067 };
    assign _5072 = f_rx_msb ? _5071 : _5068;
    assign _5062 = f_rx_sr[6:0];
    assign _5064 = { _5062,
                     _1228 };
    assign _5060 = f_rx_sr[7:1];
    assign _5061 = { _1228,
                     _5060 };
    assign _5065 = f_rx_msb ? _5064 : _5061;
    assign _5120 = f_a_rx_op == _1441;
    assign _5122 = _5120 ? _3789 : f_rx_msb;
    assign _5118 = f_a_rx_op == _1440;
    assign _5124 = _5118 ? _1228 : _5122;
    assign _5125 = f_act_en ? _5124 : f_rx_msb;
    assign _172 = _5125;
    always @(posedge _353) begin
        if (_351)
            f_rx_msb <= _1228;
        else
            f_rx_msb <= _172;
    end
    assign _5058 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5053 = _2327 - f_rx_n;
    assign _5054 = _5053[2:0];
    always @* begin
        case (_5054)
        0:
            _5108 <= _5058;
        1:
            _5108 <= _5065;
        2:
            _5108 <= _5072;
        3:
            _5108 <= _5079;
        4:
            _5108 <= _5086;
        5:
            _5108 <= _5093;
        6:
            _5108 <= _5100;
        default:
            _5108 <= _5107;
        endcase
    end
    assign _5137 = f_rx_sr[6:0];
    assign _5138 = { _5137,
                     _5134 };
    assign _5135 = f_rx_sr[7:1];
    assign _5133 = _383[7:7];
    assign _5132 = _383[6:6];
    assign _5131 = _383[5:5];
    assign _5130 = _383[4:4];
    assign _5129 = _383[3:3];
    assign _5128 = _383[2:2];
    assign _5127 = _383[1:1];
    assign _5126 = _383[0:0];
    always @* begin
        case (_3652)
        0:
            _5134 <= _5126;
        1:
            _5134 <= _5127;
        2:
            _5134 <= _5128;
        3:
            _5134 <= _5129;
        4:
            _5134 <= _5130;
        5:
            _5134 <= _5131;
        6:
            _5134 <= _5132;
        default:
            _5134 <= _5133;
        endcase
    end
    assign _5136 = { _5134,
                     _5135 };
    always @* begin
        case (f_a_rx_op)
        0:
            _5139 <= f_rx_sr;
        1:
            _5139 <= _5136;
        2:
            _5139 <= _5138;
        default:
            _5139 <= f_rx_sr;
        endcase
    end
    assign _5140 = f_act_en ? _5139 : f_rx_sr;
    assign _173 = _5140;
    always @(posedge _353) begin
        if (_351)
            f_rx_sr <= _1449;
        else
            f_rx_sr <= _173;
    end
    assign _5109 = f_partial ? _5108 : f_rx_sr;
    always @(posedge _353) begin
        if (_351)
            f_eng_d <= _1449;
        else
            f_eng_d <= _5109;
    end
    assign _5114 = _3636 & f_eng_push;
    assign _5165 = _5114 ? _3636 : _1228;
    assign _5047 = ~ _3636;
    assign _5048 = _5047 & f_eng_push;
    assign _5163 = _5048 ? _3789 : _3636;
    assign _5158 = f_rx_n + _2362;
    assign _5155 = f_rx_n == _2327;
    assign _5156 = ~ _5155;
    assign _5159 = _5156 ? _5158 : f_rx_n;
    assign _5151 = f_rx_n + _2362;
    assign _5148 = f_rx_n == _2327;
    assign _5149 = ~ _5148;
    assign _5152 = _5149 ? _5151 : f_rx_n;
    assign _5144 = f_a_rx_op == _1499;
    assign _5146 = _5144 ? _2367 : f_rx_n;
    assign _5142 = f_a_rx_op == _1441;
    assign _5153 = _5142 ? _5152 : _5146;
    assign _5141 = f_a_rx_op == _1440;
    assign _5160 = _5141 ? _5159 : _5153;
    assign _5161 = f_act_en ? _5160 : f_rx_n;
    assign _174 = _5161;
    always @(posedge _353) begin
        if (_351)
            f_rx_n <= _2367;
        else
            f_rx_n <= _174;
    end
    assign _3660 = f_rx_n == _2367;
    assign _3661 = ~ _3660;
    assign _3651 = _863[102:100];
    assign _3650 = _857[102:100];
    assign _3649 = _851[102:100];
    assign _3648 = _376[102:100];
    always @* begin
        case (f_winner)
        0:
            _3652 <= _3648;
        1:
            _3652 <= _3649;
        2:
            _3652 <= _3650;
        default:
            _3652 <= _3651;
        endcase
    end
    assign _3653 = _3652[0:0];
    assign _3647 = ~ f_entry_now;
    assign f_partial = _3647 & _3653;
    assign _3655 = ~ f_partial;
    assign _3662 = _3655 | _3661;
    assign _3640 = _863[97:96];
    assign _3639 = _857[97:96];
    assign _3638 = _851[97:96];
    assign _3637 = _376[97:96];
    always @* begin
        case (f_winner)
        0:
            _3641 <= _3637;
        1:
            _3641 <= _3638;
        2:
            _3641 <= _3639;
        default:
            _3641 <= _3640;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2492 : _3641;
    assign _3645 = f_a_rx_op == _1499;
    assign _3646 = f_act_en & _3645;
    assign _3663 = _3646 & _3662;
    always @(posedge _353) begin
        if (_351)
            f_eng_push <= _1228;
        else
            f_eng_push <= _3663;
    end
    assign _3672 = _3636 | f_eng_push;
    assign _3669 = _3594 | _3597;
    assign _3670 = ~ _3669;
    assign _3668 = ~ _3558;
    assign _3671 = _3668 & _3670;
    assign _3673 = _3671 & _3672;
    assign _5166 = _3673 ? _5165 : _5163;
    assign _175 = _5166;
    always @(posedge _353) begin
        if (_351)
            _3636 <= _1228;
        else
            _3636 <= _175;
    end
    assign _5172 = _3636 ? _5051 : f_eng_d;
    assign _5044 = _3594 & _3597;
    assign _5170 = _5044 ? _3594 : _1228;
    assign _3595 = _1824 & _1562;
    assign _3596 = ~ _3595;
    assign _3597 = _1866 & _3596;
    assign _5038 = ~ _3594;
    assign _5039 = _5038 & _3597;
    assign _5168 = _5039 ? _3789 : _3594;
    assign _5171 = _3601 ? _5170 : _5168;
    assign _176 = _5171;
    always @(posedge _353) begin
        if (_351)
            _3594 <= _1228;
        else
            _3594 <= _176;
    end
    assign _3600 = _3594 | _3597;
    assign _3599 = ~ _3558;
    assign _3601 = _3599 & _3600;
    assign _5174 = _3601 ? _5173 : _5172;
    assign _5175 = _3558 ? g_byte : _5174;
    assign _177 = _5175;
    assign _178 = _177;
    assign _4526 = { gnd,
                     _178 };
    assign _5176 = _4760 ? _1427 : _4524;
    assign _179 = _5176;
    always @(posedge _353) begin
        if (_351)
            _4524 <= _1449;
        else
            _4524 <= _179;
    end
    assign _5177 = _1497[15:15];
    assign _4759 = _1411 == _3525;
    assign _4760 = _1410 & _4759;
    assign _5178 = _4760 ? _5177 : _4521;
    assign _180 = _5178;
    always @(posedge _353) begin
        if (_351)
            _4521 <= _1228;
        else
            _4521 <= _180;
    end
    assign _4525 = { _4521,
                     _4524 };
    assign _4527 = _295 ? _4526 : _4525;
    always @(posedge _353) begin
        if (_351)
            _4541 <= _4723;
        else
            if (_4540)
                _4541 <= _4527;
    end
    assign _5994 = _4518 + _2820;
    assign _5991 = ~ f_tx_empty;
    assign _3780 = ~ _1562;
    assign _3781 = _1824 & _3780;
    assign _3782 = ~ _3781;
    assign _3783 = _3779 & _3782;
    assign _3764 = ~ _1936;
    assign _3765 = _2195 & _3764;
    assign _3766 = ~ _3765;
    assign _3762 = ~ _3761;
    assign _3755 = g_bitpos == _1236;
    assign _2141 = _2133[4:2];
    assign _5598 = g_run + _3507;
    assign _5599 = _3856 ? _5598 : _1236;
    assign _5594 = g_run + _3507;
    assign _5590 = _3856 == g_last;
    assign _5588 = g_run == _1236;
    assign _5589 = ~ _5588;
    assign _5591 = _5589 & _5590;
    assign _5595 = _5591 ? _5594 : _3507;
    assign _5586 = _2134 == _1441;
    assign _5600 = _5586 ? _5599 : _5595;
    assign _5601 = _3865 ? _5584 : _5600;
    assign _5580 = g_run + _3507;
    assign _5581 = _4794 ? _5580 : _1236;
    assign _5576 = g_run + _3507;
    assign _5572 = _4794 == g_last;
    assign _5570 = g_run == _1236;
    assign _5571 = ~ _5570;
    assign _5573 = _5571 & _5572;
    assign _5577 = _5573 ? _5576 : _3507;
    assign _5568 = _2134 == _1441;
    assign _5582 = _5568 ? _5581 : _5577;
    assign _5198 = _5197 ? _5195 : g_lim_0;
    assign _5199 = g_len_cap_0 ? _5198 : g_lim_0;
    assign _181 = _5199;
    always @(posedge _353) begin
        if (_351)
            g_lim_0 <= _1449;
        else
            g_lim_0 <= _181;
    end
    assign _2163 = { _1449,
                     g_lim_0 };
    assign _5207 = _290[0:0];
    assign _5208 = ~ _5207;
    assign _5203 = _1497[4:0];
    assign _5205 = _5203 == _2934;
    assign _5200 = _1497[5:5];
    assign _5202 = _5200 == _1228;
    assign _5206 = _5202 & _5205;
    assign _5209 = _5206 & _5208;
    assign _5210 = _5209 ? _1427 : _2157;
    assign _5211 = _4032 ? _5210 : _2157;
    assign _182 = _5211;
    always @(posedge _353) begin
        if (_351)
            _2157 <= _1449;
        else
            _2157 <= _182;
    end
    assign _5219 = _290[0:0];
    assign _5220 = ~ _5219;
    assign _5215 = _1497[4:0];
    assign _5217 = _5215 == _2940;
    assign _5212 = _1497[5:5];
    assign _5214 = _5212 == _1228;
    assign _5218 = _5214 & _5217;
    assign _5221 = _5218 & _5220;
    assign _5222 = _5221 ? _1427 : _2154;
    assign _5223 = _4032 ? _5222 : _2154;
    assign _183 = _5223;
    always @(posedge _353) begin
        if (_351)
            _2154 <= _1449;
        else
            _2154 <= _183;
    end
    assign _2158 = { _2154,
                     _2157 };
    assign _4362 = g_sr_0[14:0];
    assign _4363 = { _4362,
                     _3856 };
    assign _5224 = _2144 ? _4363 : g_sr_0;
    assign _5225 = _3865 ? g_sr_0 : _5224;
    assign _5226 = _2130 ? _5225 : g_sr_0;
    assign _5228 = _3817 ? _1340 : _5226;
    assign _184 = _5228;
    always @(posedge _353) begin
        if (_351)
            g_sr_0 <= _1340;
        else
            g_sr_0 <= _184;
    end
    assign _5190 = g_sr_0[3:0];
    assign _5236 = _290[0:0];
    assign _5237 = ~ _5236;
    assign _5232 = _1497[4:0];
    assign _5234 = _5232 == _2952;
    assign _5229 = _1497[5:5];
    assign _5231 = _5229 == _1228;
    assign _5235 = _5231 & _5234;
    assign _5238 = _5235 & _5237;
    assign _5239 = _5238 ? _1427 : _5188;
    assign _5240 = _4032 ? _5239 : _5188;
    assign _185 = _5240;
    always @(posedge _353) begin
        if (_351)
            _5188 <= _1449;
        else
            _5188 <= _185;
    end
    assign _5189 = _5188[3:0];
    assign _5191 = _5189 < _5190;
    assign _5192 = _5191 ? _5189 : _5190;
    assign _5194 = { _1228,
                     _5192,
                     _1236 };
    assign _2175 = _2174[5:0];
    assign _5184 = { _2492,
                     _2175 };
    assign _5195 = _5184 + _5194;
    assign _5196 = { _1449,
                     _5195 };
    assign _5197 = _5196 < _2158;
    assign _5266 = _5197 ? _3789 : g_len_known_0;
    assign _5248 = g_cnt[5:0];
    assign _5253 = _5248 == _5252;
    assign _5244 = g_cnt[15:6];
    assign _5246 = _5244 == _1240;
    assign _5242 = ~ _4357;
    assign _5241 = _2174[7:7];
    assign _5243 = _5241 & _5242;
    assign _5247 = _5243 & _5246;
    assign _5254 = _5247 & _5253;
    assign _5256 = _5254 ? _3789 : g_len_cap_0;
    assign _5257 = _2166 ? _5256 : g_len_cap_0;
    assign _5258 = _2144 ? _5257 : g_len_cap_0;
    assign _5259 = _3865 ? g_len_cap_0 : _5258;
    assign _5260 = _2130 ? _5259 : g_len_cap_0;
    assign _5262 = g_len_cap_0 ? _1228 : _5260;
    assign _5264 = _3817 ? _1228 : _5262;
    assign _186 = _5264;
    always @(posedge _353) begin
        if (_351)
            g_len_cap_0 <= _1228;
        else
            g_len_cap_0 <= _186;
    end
    assign _5267 = g_len_cap_0 ? _5266 : g_len_known_0;
    assign _5269 = _3817 ? _1228 : _5267;
    assign _187 = _5269;
    always @(posedge _353) begin
        if (_351)
            g_len_known_0 <= _1228;
        else
            g_len_known_0 <= _187;
    end
    assign _2164 = g_len_known_0 ? _2163 : _2158;
    assign _5560 = g_cnt + _6740;
    assign _5561 = _2166 ? _5560 : _5558;
    assign _5562 = _2144 ? _5561 : _5558;
    assign _5535 = _3865 ? _5534 : _3856;
    assign _4791 = _4783[7:7];
    assign _4790 = _4783[6:6];
    assign _4789 = _4783[5:5];
    assign _4788 = _4783[4:4];
    assign _4787 = _4783[3:3];
    assign _4786 = _4783[2:2];
    assign _4785 = _4783[1:1];
    assign _4781 = _4773[7:7];
    assign _4780 = _4773[6:6];
    assign _4779 = _4773[5:5];
    assign _4778 = _4773[4:4];
    assign _4777 = _4773[3:3];
    assign _4776 = _4773[2:2];
    assign _4775 = _4773[1:1];
    assign _2788 = _326[127:120];
    assign _2787 = _326[119:112];
    assign _2786 = _326[111:104];
    assign _2785 = _326[103:96];
    assign _2784 = _326[95:88];
    assign _2783 = _326[87:80];
    assign _2782 = _326[79:72];
    assign _2781 = _326[71:64];
    assign _2780 = _326[63:56];
    assign _2779 = _326[55:48];
    assign _2778 = _326[47:40];
    assign _2777 = _326[39:32];
    assign _2776 = _326[31:24];
    assign _2775 = _326[23:16];
    assign _2774 = _326[15:8];
    assign _2773 = _326[7:0];
    always @* begin
        case (_1891)
        0:
            _2289 <= f_pkt_wa0;
        1:
            _2289 <= f_pkt_wa1;
        2:
            _2289 <= _2288;
        default:
            _2289 <= _2288;
        endcase
    end
    assign _2452 = f_pkt_addr0[11:0];
    assign _5270 = f_pkt_addr0[11:0];
    assign _5271 = f_pkt_acc0 ? _5270 : f_pkt_wa0;
    assign _188 = _5271;
    always @(posedge _353) begin
        if (_351)
            f_pkt_wa0 <= _1456;
        else
            f_pkt_wa0 <= _188;
    end
    assign _2453 = f_pkt_tx_req0 ? _2452 : f_pkt_wa0;
    assign _2449 = f_pkt_addr1[11:0];
    assign _5272 = f_pkt_addr1[11:0];
    assign _5273 = f_pkt_acc1 ? _5272 : f_pkt_wa1;
    assign _189 = _5273;
    always @(posedge _353) begin
        if (_351)
            f_pkt_wa1 <= _1456;
        else
            f_pkt_wa1 <= _189;
    end
    assign _2450 = f_pkt_tx_req1 ? _2449 : f_pkt_wa1;
    assign _5274 = _1549 ? _1535 : _2288;
    assign _190 = _5274;
    always @(posedge _353) begin
        if (_351)
            _2288 <= _1456;
        else
            _2288 <= _190;
    end
    assign _2451 = f_pkt_g1 ? _2450 : _2288;
    assign _2454 = f_pkt_g0 ? _2453 : _2451;
    assign _2455 = f_rmw_go ? _2289 : _2454;
    assign _5275 = _2455[3:0];
    assign _191 = _5275;
    always @(posedge _353) begin
        if (_351)
            _2772 <= _2367;
        else
            _2772 <= _191;
    end
    always @* begin
        case (_2772)
        0:
            _2789 <= _2773;
        1:
            _2789 <= _2774;
        2:
            _2789 <= _2775;
        3:
            _2789 <= _2776;
        4:
            _2789 <= _2777;
        5:
            _2789 <= _2778;
        6:
            _2789 <= _2779;
        7:
            _2789 <= _2780;
        8:
            _2789 <= _2781;
        9:
            _2789 <= _2782;
        10:
            _2789 <= _2783;
        11:
            _2789 <= _2784;
        12:
            _2789 <= _2785;
        13:
            _2789 <= _2786;
        14:
            _2789 <= _2787;
        default:
            _2789 <= _2788;
        endcase
    end
    assign _5279 = _2393 ? _2789 : _5278;
    assign _192 = _5279;
    always @(posedge _353) begin
        if (_351)
            _5278 <= _1449;
        else
            _5278 <= _192;
    end
    assign _193 = _5278;
    assign _4768 = ~ _1936;
    assign _4769 = _2195 & _4768;
    assign _4770 = _4769 ? _193 : _4729;
    assign _194 = _2388;
    assign _3760 = ~ _194;
    assign _3758 = ~ _1936;
    assign _3759 = _2195 & _3758;
    assign _3761 = _3759 ? _3760 : f_tx_empty;
    assign _4772 = _3761 ? _1447 : _4770;
    assign _5286 = g_byte[7:1];
    assign _5287 = { _3856,
                     _5286 };
    assign _5284 = g_byte[6:0];
    assign _5285 = { _5284,
                     _3856 };
    assign _5288 = _4767 ? _5287 : _5285;
    assign _5289 = _2179 ? _5288 : _5283;
    assign _5290 = _2166 ? _5289 : _5283;
    assign _5291 = _2144 ? _5290 : _5283;
    assign _5292 = _3865 ? _5283 : _5291;
    assign _5280 = g_data_left ? _4773 : g_byte;
    assign _5281 = _2143 ? g_byte : _5280;
    assign _5282 = _2219 ? _5281 : g_byte;
    assign _5283 = _2211 ? _5282 : g_byte;
    assign _5293 = _2130 ? _5292 : _5283;
    assign _195 = _5293;
    always @(posedge _353) begin
        if (_351)
            g_byte <= _1449;
        else
            g_byte <= _195;
    end
    assign _4773 = _3756 ? _4772 : g_byte;
    assign _4774 = _4773[0:0];
    assign _4782 = { _4774,
                     _4775,
                     _4776,
                     _4777,
                     _4778,
                     _4779,
                     _4780,
                     _4781 };
    assign _4767 = _1935[5:5];
    assign _4783 = _4767 ? _4773 : _4782;
    assign _4784 = _4783[0:0];
    assign _5301 = g_bitpos + _3507;
    assign _5302 = _2179 ? _5301 : _5299;
    assign _5303 = _2166 ? _5302 : _5299;
    assign _5304 = _2144 ? _5303 : _5299;
    assign _5305 = _3865 ? _5299 : _5304;
    assign _5295 = g_bitpos + _3507;
    assign _5296 = g_data_left ? _5295 : g_bitpos;
    assign _5297 = _2143 ? g_bitpos : _5296;
    assign _5298 = _2219 ? _5297 : g_bitpos;
    assign _5299 = _2211 ? _5298 : g_bitpos;
    assign _5306 = _2130 ? _5305 : _5299;
    assign _5308 = _3817 ? _1236 : _5306;
    assign _196 = _5308;
    always @(posedge _353) begin
        if (_351)
            g_bitpos <= _1236;
        else
            g_bitpos <= _196;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4792 <= _4784;
        1:
            _4792 <= _4785;
        2:
            _4792 <= _4786;
        3:
            _4792 <= _4787;
        4:
            _4792 <= _4788;
        5:
            _4792 <= _4789;
        6:
            _4792 <= _4790;
        default:
            _4792 <= _4791;
        endcase
    end
    assign _4451 = _1935[7:7];
    assign _5319 = _290[0:0];
    assign _5320 = ~ _5319;
    assign _5315 = _1497[4:0];
    assign _5317 = _5315 == _2886;
    assign _5312 = _1497[5:5];
    assign _5314 = _5312 == _1228;
    assign _5318 = _5314 & _5317;
    assign _5321 = _5318 & _5320;
    assign _5322 = _5321 ? _1427 : _5311;
    assign _5323 = _4032 ? _5322 : _5311;
    assign _197 = _5323;
    always @(posedge _353) begin
        if (_351)
            _5311 <= _1449;
        else
            _5311 <= _197;
    end
    assign _5334 = _290[0:0];
    assign _5335 = ~ _5334;
    assign _5330 = _1497[4:0];
    assign _5332 = _5330 == _2892;
    assign _5327 = _1497[5:5];
    assign _5329 = _5327 == _1228;
    assign _5333 = _5329 & _5332;
    assign _5336 = _5333 & _5335;
    assign _5337 = _5336 ? _1427 : _5326;
    assign _5338 = _4032 ? _5337 : _5326;
    assign _198 = _5338;
    always @(posedge _353) begin
        if (_351)
            _5326 <= _1449;
        else
            _5326 <= _198;
    end
    assign _5349 = _290[0:0];
    assign _5350 = ~ _5349;
    assign _5345 = _1497[4:0];
    assign _5347 = _5345 == _2898;
    assign _5342 = _1497[5:5];
    assign _5344 = _5342 == _1228;
    assign _5348 = _5344 & _5347;
    assign _5351 = _5348 & _5350;
    assign _5352 = _5351 ? _1427 : _5341;
    assign _5353 = _4032 ? _5352 : _5341;
    assign _199 = _5353;
    always @(posedge _353) begin
        if (_351)
            _5341 <= _1449;
        else
            _5341 <= _199;
    end
    assign _5364 = _290[0:0];
    assign _5365 = ~ _5364;
    assign _5360 = _1497[4:0];
    assign _5362 = _5360 == _2904;
    assign _5357 = _1497[5:5];
    assign _5359 = _5357 == _1228;
    assign _5363 = _5359 & _5362;
    assign _5366 = _5363 & _5365;
    assign _5367 = _5366 ? _1427 : _5356;
    assign _5368 = _4032 ? _5367 : _5356;
    assign _200 = _5368;
    always @(posedge _353) begin
        if (_351)
            _5356 <= _1449;
        else
            _5356 <= _200;
    end
    assign _5529 = { _5356,
                     _5341,
                     _5326,
                     _5311 };
    assign _5522 = g_crc[30:0];
    assign _5524 = { _5522,
                     _1228 };
    assign _5515 = g_crc[31:31];
    assign _5516 = _3856 ^ _5515;
    assign _5518 = _5516 ? _5495 : _1416;
    assign _5512 = g_crc[30:0];
    assign _5514 = { _5512,
                     _1228 };
    assign _5519 = _5514 ^ _5518;
    assign _5376 = _290[0:0];
    assign _5377 = ~ _5376;
    assign _5372 = _1497[4:0];
    assign _5374 = _5372 == _2946;
    assign _5369 = _1497[5:5];
    assign _5371 = _5369 == _1228;
    assign _5375 = _5371 & _5374;
    assign _5378 = _5375 & _5377;
    assign _5379 = _5378 ? _1427 : _5251;
    assign _5380 = _4032 ? _5379 : _5251;
    assign _201 = _5380;
    always @(posedge _353) begin
        if (_351)
            _5251 <= _1449;
        else
            _5251 <= _201;
    end
    assign _5252 = _5251[5:0];
    assign _5508 = g_cnt[5:0];
    assign _5509 = _5508 < _5252;
    assign _5510 = ~ _5509;
    assign _5503 = g_cnt[15:6];
    assign _5505 = _5503 == _1240;
    assign _5506 = ~ _5505;
    assign _5388 = _290[0:0];
    assign _5389 = ~ _5388;
    assign _5384 = _1497[4:0];
    assign _5386 = _5384 == _2856;
    assign _5381 = _1497[5:5];
    assign _5383 = _5381 == _1228;
    assign _5387 = _5383 & _5386;
    assign _5390 = _5387 & _5389;
    assign _5391 = _5390 ? _1427 : _2174;
    assign _5392 = _4032 ? _5391 : _2174;
    assign _202 = _5392;
    always @(posedge _353) begin
        if (_351)
            _2174 <= _1449;
        else
            _2174 <= _202;
    end
    assign _4357 = _2174[6:6];
    assign _5502 = ~ _4357;
    assign _5507 = _5502 | _5506;
    assign _5511 = _5507 | _5510;
    assign _5520 = _5511 ? _5519 : _5501;
    assign _5521 = _2166 ? _5520 : _5501;
    assign _5403 = _290[0:0];
    assign _5404 = ~ _5403;
    assign _5399 = _1497[4:0];
    assign _5401 = _5399 == _2850;
    assign _5396 = _1497[5:5];
    assign _5398 = _5396 == _1228;
    assign _5402 = _5398 & _5401;
    assign _5405 = _5402 & _5404;
    assign _5406 = _5405 ? _1427 : _5395;
    assign _5407 = _4032 ? _5406 : _5395;
    assign _203 = _5407;
    always @(posedge _353) begin
        if (_351)
            _5395 <= _1449;
        else
            _5395 <= _203;
    end
    assign _5422 = _5395[5:0];
    assign _5417 = g_left - _4330;
    assign _5418 = _4446 ? _5417 : _5415;
    assign _5419 = _2144 ? _5418 : _5415;
    assign _5420 = _3865 ? _5415 : _5419;
    assign _5411 = g_left - _4330;
    assign _5412 = g_data_left ? g_left : _5411;
    assign _5413 = _2143 ? g_left : _5412;
    assign _5414 = _2219 ? _5413 : g_left;
    assign _5415 = _2211 ? _5414 : g_left;
    assign _5421 = _2130 ? _5420 : _5415;
    assign _5423 = _5409 ? _5422 : _5421;
    assign _5425 = _3817 ? _2736 : _5423;
    assign _204 = _5425;
    always @(posedge _353) begin
        if (_351)
            g_left <= _2736;
        else
            g_left <= _204;
    end
    assign _2217 = g_left == _2736;
    assign _2218 = ~ _2217;
    assign _4444 = ~ g_data_left;
    assign _4443 = _2130 & _2144;
    assign _4445 = _4443 & _4444;
    assign _4446 = _4445 & _2218;
    assign _5525 = _4446 ? _5524 : _5521;
    assign _2144 = ~ _2143;
    assign _5526 = _2144 ? _5525 : _5501;
    assign _5527 = _3865 ? _5501 : _5526;
    assign _5436 = _290[0:0];
    assign _5437 = ~ _5436;
    assign _5432 = _1497[4:0];
    assign _5434 = _5432 == _2862;
    assign _5429 = _1497[5:5];
    assign _5431 = _5429 == _1228;
    assign _5435 = _5431 & _5434;
    assign _5438 = _5435 & _5437;
    assign _5439 = _5438 ? _1427 : _5428;
    assign _5440 = _4032 ? _5439 : _5428;
    assign _205 = _5440;
    always @(posedge _353) begin
        if (_351)
            _5428 <= _1449;
        else
            _5428 <= _205;
    end
    assign _5451 = _290[0:0];
    assign _5452 = ~ _5451;
    assign _5447 = _1497[4:0];
    assign _5449 = _5447 == _2868;
    assign _5444 = _1497[5:5];
    assign _5446 = _5444 == _1228;
    assign _5450 = _5446 & _5449;
    assign _5453 = _5450 & _5452;
    assign _5454 = _5453 ? _1427 : _5443;
    assign _5455 = _4032 ? _5454 : _5443;
    assign _206 = _5455;
    always @(posedge _353) begin
        if (_351)
            _5443 <= _1449;
        else
            _5443 <= _206;
    end
    assign _5466 = _290[0:0];
    assign _5467 = ~ _5466;
    assign _5462 = _1497[4:0];
    assign _5464 = _5462 == _2874;
    assign _5459 = _1497[5:5];
    assign _5461 = _5459 == _1228;
    assign _5465 = _5461 & _5464;
    assign _5468 = _5465 & _5467;
    assign _5469 = _5468 ? _1427 : _5458;
    assign _5470 = _4032 ? _5469 : _5458;
    assign _207 = _5470;
    always @(posedge _353) begin
        if (_351)
            _5458 <= _1449;
        else
            _5458 <= _207;
    end
    assign _5481 = _290[0:0];
    assign _5482 = ~ _5481;
    assign _5477 = _1497[4:0];
    assign _5479 = _5477 == _2880;
    assign _5474 = _1497[5:5];
    assign _5476 = _5474 == _1228;
    assign _5480 = _5476 & _5479;
    assign _5483 = _5480 & _5482;
    assign _5484 = _5483 ? _1427 : _5473;
    assign _5485 = _4032 ? _5484 : _5473;
    assign _208 = _5485;
    always @(posedge _353) begin
        if (_351)
            _5473 <= _1449;
        else
            _5473 <= _208;
    end
    assign _5495 = { _5473,
                     _5458,
                     _5443,
                     _5428 };
    assign _5492 = g_crc[31:31];
    assign _5493 = _4794 ^ _5492;
    assign _5496 = _5493 ? _5495 : _1416;
    assign _5489 = g_crc[30:0];
    assign _5491 = { _5489,
                     _1228 };
    assign _5497 = _5491 ^ _5496;
    assign _5486 = g_crc[30:0];
    assign _5488 = { _5486,
                     _1228 };
    assign _5498 = g_data_left ? _5497 : _5488;
    assign _5499 = _2143 ? g_crc : _5498;
    assign _5500 = _2219 ? _5499 : g_crc;
    assign _5501 = _2211 ? _5500 : g_crc;
    assign _5528 = _2130 ? _5527 : _5501;
    assign _5530 = _3817 ? _5529 : _5528;
    assign _5532 = _3566 ? _1416 : _5530;
    assign _209 = _5532;
    always @(posedge _353) begin
        if (_351)
            g_crc <= _1416;
        else
            g_crc <= _209;
    end
    assign _4450 = g_crc[31:31];
    assign _4452 = _4450 ^ _4451;
    assign _4793 = g_data_left ? _4792 : _4452;
    assign _4794 = _2143 ? _3862 : _4793;
    assign _5533 = _2219 ? _4794 : g_last;
    assign _5534 = _2211 ? _5533 : g_last;
    assign _5536 = _2130 ? _5535 : _5534;
    assign _5538 = _3817 ? _3789 : _5536;
    assign _210 = _5538;
    always @(posedge _353) begin
        if (_351)
            g_last <= vdd;
        else
            g_last <= _210;
    end
    assign _3861 = ~ g_last;
    assign _3858 = _2134 == _1440;
    assign _3862 = _3858 ? _3861 : gnd;
    assign _5540 = _1964 == _1440;
    assign _5541 = _5540 ? _1954 : g_prev;
    assign _5542 = _2130 ? _5541 : g_prev;
    assign _5544 = _3817 ? _3789 : _5542;
    assign _211 = _5544;
    always @(posedge _353) begin
        if (_351)
            g_prev <= vdd;
        else
            g_prev <= _211;
    end
    assign _3855 = _1954 == g_prev;
    assign _5545 = _2057 ? _1954 : _3851;
    assign _5546 = _2130 ? _3851 : _5545;
    assign _212 = _5546;
    always @(posedge _353) begin
        if (_351)
            _3851 <= _1228;
        else
            _3851 <= _212;
    end
    assign _3847 = ~ _2057;
    assign _5548 = _2057 ? _3789 : _3845;
    assign _5550 = _2130 ? _1228 : _5548;
    assign _5552 = _3817 ? _1228 : _5550;
    assign _213 = _5552;
    always @(posedge _353) begin
        if (_351)
            _3845 <= _1228;
        else
            _3845 <= _213;
    end
    assign _3841 = ~ _1938;
    assign _3842 = _1966 & _3841;
    assign _3846 = _3842 & _3845;
    assign _3848 = _3846 & _3847;
    assign _3852 = _3848 ? _3851 : _1954;
    assign _3840 = _1964 == _1440;
    assign _3856 = _3840 ? _3855 : _3852;
    assign _3863 = _3856 == _3862;
    assign _3864 = ~ _3863;
    assign _3865 = _2143 & _3864;
    assign _5563 = _3865 ? _5558 : _5562;
    assign _5554 = g_cnt + _6740;
    assign _5555 = g_data_left ? _5554 : g_cnt;
    assign _5556 = _2143 ? g_cnt : _5555;
    assign _5557 = _2219 ? _5556 : g_cnt;
    assign _5558 = _2211 ? _5557 : g_cnt;
    assign _5564 = _2130 ? _5563 : _5558;
    assign _5566 = _3817 ? _1340 : _5564;
    assign _214 = _5566;
    always @(posedge _353) begin
        if (_351)
            g_cnt <= _1340;
        else
            g_cnt <= _214;
    end
    assign g_data_left = g_cnt < _2164;
    assign _2212 = _2143 | g_data_left;
    assign _2219 = _2212 | _2218;
    assign _5583 = _2219 ? _5582 : g_run;
    assign _5584 = _2211 ? _5583 : g_run;
    assign _5602 = _2130 ? _5601 : _5584;
    assign _5604 = _3817 ? _1236 : _5602;
    assign _215 = _5604;
    always @(posedge _353) begin
        if (_351)
            g_run <= _1236;
        else
            g_run <= _215;
    end
    assign _2142 = g_run == _2141;
    assign _5612 = _290[0:0];
    assign _5613 = ~ _5612;
    assign _5608 = _1497[4:0];
    assign _5610 = _5608 == _2844;
    assign _5605 = _1497[5:5];
    assign _5607 = _5605 == _1228;
    assign _5611 = _5607 & _5610;
    assign _5614 = _5611 & _5613;
    assign _5615 = _5614 ? _1427 : _2133;
    assign _5616 = _4032 ? _5615 : _2133;
    assign _216 = _5616;
    always @(posedge _353) begin
        if (_351)
            _2133 <= _1449;
        else
            _2133 <= _216;
    end
    assign _2134 = _2133[1:0];
    assign _2136 = _2134 == _2492;
    assign _2137 = ~ _2136;
    assign _2143 = _2137 & _2142;
    assign _3752 = ~ _2143;
    assign _3753 = _3752 & g_data_left;
    assign _3756 = _3753 & _3755;
    assign _2126 = ~ _2120;
    assign _2127 = _2123 & _2126;
    always @(posedge _353) begin
        if (_351)
            _2123 <= _1228;
        else
            _2123 <= _2120;
    end
    assign _2124 = ~ _2123;
    assign _2116 = _380[7:7];
    assign _2115 = _380[6:6];
    assign _2114 = _380[5:5];
    assign _2113 = _380[4:4];
    assign _2112 = _380[3:3];
    assign _2111 = _380[2:2];
    assign _2110 = _380[1:1];
    assign _2109 = _380[0:0];
    assign _2108 = _1941[2:0];
    always @* begin
        case (_2108)
        0:
            _2117 <= _2109;
        1:
            _2117 <= _2110;
        2:
            _2117 <= _2111;
        3:
            _2117 <= _2112;
        4:
            _2117 <= _2113;
        5:
            _2117 <= _2114;
        6:
            _2117 <= _2115;
        default:
            _2117 <= _2116;
        endcase
    end
    always @(posedge _353) begin
        if (_351)
            _2120 <= _1228;
        else
            _2120 <= _2117;
    end
    assign _2125 = _2120 & _2124;
    assign _2107 = _1935[2:2];
    assign _2128 = _2107 ? _2127 : _2125;
    assign _2207 = g_ph == _1340;
    assign _2204 = ~ _2083;
    assign _2076 = ~ g_hoff;
    assign _2053 = _2050[17:0];
    assign _2047 = _1987 + _1989;
    always @(posedge _353) begin
        if (_351)
            _2050 <= _1678;
        else
            _2050 <= _2047;
    end
    assign _2051 = _2050[18:18];
    assign _2052 = ~ _2051;
    assign _2054 = { _2052,
                     _2053 };
    assign _2045 = _2037[17:0];
    assign _2043 = _2037[18:18];
    assign _2044 = ~ _2043;
    assign _2046 = { _2044,
                     _2045 };
    assign _2055 = _2046 < _2054;
    assign _2040 = _2037[17:0];
    assign _2035 = ~ _2015;
    assign _2034 = ~ _2033;
    assign _2036 = _2034 & _2035;
    assign _2030 = { gnd,
                     g_ph };
    assign _2023 = g_ph == _1340;
    assign _2024 = { _2023,
                     _2023 };
    assign _2025 = { _2024,
                     _2024 };
    assign _2026 = { _2025,
                     _2025 };
    assign _2027 = { _2026,
                     _2026 };
    assign _2028 = { _2027,
                     _2023 };
    assign _2021 = { gnd,
                     _2020 };
    assign _2029 = _2021 | _2028;
    assign _2014 = ~ _2013;
    assign _5697 = ~ g_hoff;
    assign _5694 = _1963 & _1961;
    assign _5695 = _5694 & _1966;
    assign _5696 = _5695 ? _2013 : g_hoff;
    assign _2079 = _2063 < g_ph;
    assign _2080 = ~ _2079;
    assign _2020 = g_ph - _6740;
    assign _5680 = g_ph + _6740;
    assign _5681 = _2083 ? _5680 : g_ph;
    assign _5682 = _2077 ? _2020 : _5681;
    assign _5684 = _1969 ? _1340 : _5682;
    assign _5686 = _5684 + _6740;
    assign _5663 = _5659 == _1295;
    assign _5655 = { gnd,
                     _1981 };
    always @(posedge _353) begin
        if (_351)
            _5658 <= _1295;
        else
            _5658 <= _5655;
    end
    assign _5649 = { gnd,
                     _1981 };
    assign _5651 = _5649 - _4911;
    always @(posedge _353) begin
        if (_351)
            _5654 <= _1295;
        else
            _5654 <= _5651;
    end
    assign _5627 = _290[0:0];
    assign _5628 = ~ _5627;
    assign _5623 = _1497[4:0];
    assign _5625 = _5623 == _2826;
    assign _5620 = _1497[5:5];
    assign _5622 = _5620 == _1228;
    assign _5626 = _5622 & _5625;
    assign _5629 = _5626 & _5628;
    assign _5630 = _5629 ? _1427 : _5619;
    assign _5631 = _4032 ? _5630 : _5619;
    assign _217 = _5631;
    always @(posedge _353) begin
        if (_351)
            _5619 <= _1449;
        else
            _5619 <= _217;
    end
    assign _5667 = { gnd,
                     _5619 };
    assign _5669 = _5668[7:0];
    assign _5670 = _5665 ? _5669 : _5640;
    assign _5671 = _5637 ? _5670 : _5640;
    assign _5673 = _3817 ? _1449 : _5671;
    assign _218 = _5673;
    always @(posedge _353) begin
        if (_351)
            _5640 <= _1449;
        else
            _5640 <= _218;
    end
    assign _5666 = { gnd,
                     _5640 };
    assign _5668 = _5666 + _5667;
    assign _5674 = _5668[8:8];
    assign _5675 = _5665 ? _5674 : g_extra_0;
    assign _5676 = _5637 ? _5675 : g_extra_0;
    assign _5678 = _3817 ? _1228 : _5676;
    assign _219 = _5678;
    always @(posedge _353) begin
        if (_351)
            g_extra_0 <= _1228;
        else
            g_extra_0 <= _219;
    end
    assign _5659 = g_extra_0 ? _5658 : _5654;
    assign _5645 = { gnd,
                     g_ph };
    assign _5660 = _5645 == _5659;
    assign _2082 = _2057 & _2081;
    assign _2083 = _2082 & g_hoff;
    assign _5643 = ~ _2083;
    assign _5642 = ~ _2077;
    assign _5644 = _5642 & _5643;
    assign _5661 = _5644 & _5660;
    assign _5664 = _1969 ? _5663 : _5661;
    assign _5641 = ~ _1938;
    assign _5665 = _5641 & _5664;
    assign _5688 = _5665 ? _1340 : _5686;
    assign _5636 = ~ _1938;
    assign _5633 = _1963 & _1961;
    assign _5632 = _1932 | _763;
    assign _5634 = _5632 | _5633;
    assign _5635 = _5634 | _2199;
    assign _5637 = _5635 & _5636;
    assign _5689 = _5637 ? _5688 : g_ph;
    assign _5691 = _3817 ? _1340 : _5689;
    assign _220 = _5691;
    always @(posedge _353) begin
        if (_351)
            g_ph <= _1340;
        else
            g_ph <= _220;
    end
    assign _2078 = g_ph < _2063;
    assign _2008 = _1629[7:7];
    assign _2007 = _1629[6:6];
    assign _2006 = _1629[5:5];
    assign _2005 = _1629[4:4];
    assign _2004 = _1629[3:3];
    assign _2003 = _1629[2:2];
    assign _2002 = _1629[1:1];
    assign _2001 = _1629[0:0];
    always @* begin
        case (_1942)
        0:
            _2009 <= _2001;
        1:
            _2009 <= _2002;
        2:
            _2009 <= _2003;
        3:
            _2009 <= _2004;
        4:
            _2009 <= _2005;
        5:
            _2009 <= _2006;
        6:
            _2009 <= _2007;
        default:
            _2009 <= _2008;
        endcase
    end
    always @(posedge _353) begin
        if (_351)
            _2012 <= _1228;
        else
            _2012 <= _2009;
    end
    assign _2013 = _2012 == _1954;
    assign _2032 = ~ g_hoff;
    assign _2033 = _2032 & _2013;
    assign _2081 = _2033 ? _2080 : _2078;
    assign _2072 = _2037[17:0];
    assign _2070 = _2037[18:18];
    assign _2071 = ~ _2070;
    assign _2073 = { _2071,
                     _2072 };
    assign _2068 = _2065[17:0];
    assign _2059 = _1981[15:1];
    assign _2060 = { _1228,
                     _2059 };
    always @(posedge _353) begin
        if (_351)
            _2063 <= _1340;
        else
            _2063 <= _2060;
    end
    assign _2065 = { gnd,
                     _2063,
                     _1440 };
    assign _2066 = _2065[18:18];
    assign _2067 = ~ _2066;
    assign _2069 = { _2067,
                     _2068 };
    assign _2074 = _2069 < _2073;
    assign _5692 = _2074 | _2081;
    assign _5693 = _2057 & _5692;
    assign _5698 = _5693 ? _5697 : _5696;
    assign _5700 = _3817 ? _1228 : _5698;
    assign _221 = _5700;
    always @(posedge _353) begin
        if (_351)
            g_hoff <= _1228;
        else
            g_hoff <= _221;
    end
    assign _2015 = g_hoff & _2014;
    assign _2031 = _2015 ? _2030 : _2029;
    assign _2037 = { _2031,
                     _2036,
                     vdd };
    assign _2038 = _2037[18:18];
    assign _2039 = ~ _2038;
    assign _2041 = { _2039,
                     _2040 };
    assign _1996 = _1993[17:0];
    assign _1989 = { _1236,
                     _1981 };
    assign _5708 = _290[0:0];
    assign _5709 = ~ _5708;
    assign _5704 = _1497[4:0];
    assign _5706 = _5704 == _2814;
    assign _5701 = _1497[5:5];
    assign _5703 = _5701 == _1228;
    assign _5707 = _5703 & _5706;
    assign _5710 = _5707 & _5709;
    assign _5711 = _5710 ? _1427 : _1980;
    assign _5712 = _4032 ? _5711 : _1980;
    assign _222 = _5712;
    always @(posedge _353) begin
        if (_351)
            _1980 <= _1449;
        else
            _1980 <= _222;
    end
    assign _5720 = _290[0:0];
    assign _5721 = ~ _5720;
    assign _5716 = _1497[4:0];
    assign _5718 = _5716 == _2820;
    assign _5713 = _1497[5:5];
    assign _5715 = _5713 == _1228;
    assign _5719 = _5715 & _5718;
    assign _5722 = _5719 & _5721;
    assign _5723 = _5722 ? _1427 : _1977;
    assign _5724 = _4032 ? _5723 : _1977;
    assign _223 = _5724;
    always @(posedge _353) begin
        if (_351)
            _1977 <= _1449;
        else
            _1977 <= _223;
    end
    assign _1981 = { _1977,
                     _1980 };
    assign _1982 = _1981[15:1];
    assign _1983 = { _1228,
                     _1982 };
    assign _1984 = { _1236,
                     _1983 };
    assign _1985 = _1984[16:0];
    assign _1987 = { _1985,
                     _2492 };
    assign _1990 = _1987 - _1989;
    always @(posedge _353) begin
        if (_351)
            _1993 <= _1678;
        else
            _1993 <= _1990;
    end
    assign _1994 = _1993[18:18];
    assign _1995 = ~ _1994;
    assign _1997 = { _1995,
                     _1996 };
    assign _2042 = _1997 < _2041;
    assign _2056 = _2042 & _2055;
    assign _763 = g_mode_0 == _1499;
    assign _1971 = _1932 | _763;
    assign _1970 = _1961 & _1966;
    assign _1972 = _1970 & _1971;
    assign _2057 = _1972 & _2056;
    assign _2075 = _2057 & _2074;
    assign _2077 = _2075 & _2076;
    assign _2203 = ~ _2077;
    assign _2205 = _2203 & _2204;
    assign _2208 = _2205 & _2207;
    assign _1964 = _1935[4:3];
    assign _1966 = _1964 == _1441;
    assign _1967 = ~ _1966;
    assign _1968 = _1963 | _1967;
    assign _1960 = ~ _1938;
    always @(posedge _353) begin
        if (_351)
            _1957 <= _1228;
        else
            _1957 <= _1954;
    end
    assign _1950 = _380[7:7];
    assign _1949 = _380[6:6];
    assign _1948 = _380[5:5];
    assign _1947 = _380[4:4];
    assign _1946 = _380[3:3];
    assign _1945 = _380[2:2];
    assign _1944 = _380[1:1];
    assign _1943 = _380[0:0];
    assign _5732 = _290[0:0];
    assign _5733 = ~ _5732;
    assign _5728 = _1497[4:0];
    assign _5730 = _5728 == _2838;
    assign _5725 = _1497[5:5];
    assign _5727 = _5725 == _1228;
    assign _5731 = _5727 & _5730;
    assign _5734 = _5731 & _5733;
    assign _5735 = _5734 ? _1427 : _1941;
    assign _5736 = _4032 ? _5735 : _1941;
    assign _224 = _5736;
    always @(posedge _353) begin
        if (_351)
            _1941 <= _1449;
        else
            _1941 <= _224;
    end
    assign _1942 = _1941[5:3];
    always @* begin
        case (_1942)
        0:
            _1951 <= _1943;
        1:
            _1951 <= _1944;
        2:
            _1951 <= _1945;
        3:
            _1951 <= _1946;
        4:
            _1951 <= _1947;
        5:
            _1951 <= _1948;
        6:
            _1951 <= _1949;
        default:
            _1951 <= _1950;
        endcase
    end
    always @(posedge _353) begin
        if (_351)
            _1954 <= _1228;
        else
            _1954 <= _1951;
    end
    assign _1958 = _1954 ^ _1957;
    assign _1959 = _1936 & _1958;
    assign _1961 = _1959 & _1960;
    assign _1969 = _1961 & _1968;
    assign _2209 = _1969 ? vdd : _2208;
    assign _1938 = _1935[1:1];
    assign _2210 = _1938 ? _2128 : _2209;
    assign _2201 = ~ _1936;
    assign _5975 = ~ _2274;
    assign _2399 = f_pkt_tx_req0 | _2398;
    assign _5807 = _1891 == _1441;
    assign _5808 = f_rmw_go & _5807;
    assign _5804 = ~ _5783;
    assign _5805 = f_pkt_gh & _5804;
    assign _5809 = _5805 | _5808;
    assign _5811 = _5809 ? _1228 : _2436;
    assign _1548 = ~ f_sweeping;
    assign _5762 = 12'b000000000001;
    assign _5763 = _5746 + _5762;
    assign _5764 = _5761 ? _5763 : _5752;
    assign _5765 = _3940 ? _5764 : _5752;
    assign _5751 = _5749 + _5762;
    assign _5752 = _5743 ? _5751 : _5746;
    assign _5766 = _3935 ? _5765 : _5752;
    assign _225 = _5766;
    always @(posedge _353) begin
        if (_351)
            _5746 <= _1456;
        else
            _5746 <= _225;
    end
    assign _5770 = _5761 ? _5746 : _5769;
    assign _5771 = _3940 ? _5770 : _5769;
    assign _5747 = _1497[15:8];
    assign _5748 = { _5747,
                     _1427 };
    assign _5749 = _5748[11:0];
    assign _5767 = _1497[11:0];
    assign _5768 = _1522 ? _5767 : _1535;
    assign _5769 = _5743 ? _5749 : _5768;
    assign _5772 = _3935 ? _5771 : _5769;
    assign _226 = _5772;
    always @(posedge _353) begin
        if (_351)
            _1535 <= _1456;
        else
            _1535 <= _226;
    end
    assign _1536 = { gnd,
                     _1535 };
    assign _1542 = _1536 < _1541;
    assign _1543 = _1532 & _1542;
    assign _5778 = _5761 ? _1228 : _5776;
    assign _5779 = _3940 ? _5778 : _5776;
    assign _5774 = _1522 ? _3789 : _1532;
    assign _5776 = _5743 ? _1228 : _5774;
    assign _5780 = _3935 ? _5779 : _5776;
    assign _227 = _5780;
    always @(posedge _353) begin
        if (_351)
            _1532 <= _1228;
        else
            _1532 <= _227;
    end
    assign _5784 = _1549 ? _1532 : _5783;
    assign _228 = _5784;
    always @(posedge _353) begin
        if (_351)
            _5783 <= _1228;
        else
            _5783 <= _228;
    end
    assign _5785 = ~ _5783;
    assign _5786 = f_pkt_gh & _5785;
    assign _229 = _5786;
    always @(posedge _353) begin
        if (_351)
            _2766 <= _1228;
        else
            _2766 <= _229;
    end
    assign _5787 = _2436 | _2766;
    assign _230 = _5787;
    assign _1544 = _230 | _1543;
    assign _1545 = _1529 & _1544;
    assign _1546 = ~ _1545;
    assign _5791 = _1403 ? _1228 : _5789;
    assign _5792 = _3940 ? _5791 : _5789;
    assign _5789 = _5743 ? _3789 : _5759;
    assign _5793 = _3935 ? _5792 : _5789;
    assign _231 = _5793;
    always @(posedge _353) begin
        if (_351)
            _5759 <= _1228;
        else
            _5759 <= _231;
    end
    assign _5760 = ~ _5759;
    assign _5755 = _1411 == _3543;
    assign _5753 = _1403 & _1408;
    assign _5756 = _5753 & _5755;
    assign _5761 = _5756 & _5760;
    assign _5800 = _5761 ? _3789 : _5798;
    assign _5801 = _3940 ? _5800 : _5798;
    assign _1521 = _1411 == _3543;
    assign _1522 = _1410 & _1521;
    assign _5796 = _1522 ? _3789 : _1228;
    assign _5742 = _1411 == _3543;
    assign _5738 = _1401 == _1441;
    assign _5739 = _1398 & _5738;
    assign _5740 = _5739 & _1408;
    assign _5743 = _5740 & _5742;
    assign _5798 = _5743 ? _3789 : _5796;
    assign _5802 = _3935 ? _5801 : _5798;
    assign _232 = _5802;
    always @(posedge _353) begin
        if (_351)
            _1529 <= _1228;
        else
            _1529 <= _232;
    end
    assign _1547 = _1529 & _1546;
    assign _1549 = _1547 & _1548;
    assign _5813 = _1549 ? _3789 : _5811;
    assign _5815 = f_spec_we ? _1228 : _5813;
    assign _233 = _5815;
    always @(posedge _353) begin
        if (_351)
            _2436 <= _1228;
        else
            _2436 <= _233;
    end
    assign _2431 = f_pkt_tx_req1 | _2424;
    assign _2432 = ~ _2431;
    assign _2428 = f_pkt_tx_req0 | _2398;
    assign _2429 = ~ _2428;
    assign _2430 = _2377 & _2429;
    assign _2433 = _2430 & _2432;
    assign f_pkt_gh = _2433 & _2436;
    assign _5955 = f_pkt_gh & _5783;
    assign _5953 = f_pkt_g1 & _2424;
    assign _5947 = f_pkt_wr0 ? _1228 : f_pkt_wv0;
    assign _2423 = _1824 & _1562;
    assign _2424 = _2423 & f_pkt_wv1;
    assign _1920 = f_pkt_addr1 < _1541;
    assign _1921 = ~ _1920;
    assign _1915 = { gnd,
                     _1899 };
    assign _5823 = _290[1:1];
    assign _5824 = ~ _5823;
    assign _5819 = _1497[4:0];
    assign _5821 = _5819 == _2958;
    assign _5816 = _1497[5:5];
    assign _5818 = _5816 == _3789;
    assign _5822 = _5818 & _5821;
    assign _5825 = _5822 & _5824;
    assign _5826 = _5825 ? _1427 : _1911;
    assign _5827 = _4032 ? _5826 : _1911;
    assign _234 = _5827;
    always @(posedge _353) begin
        if (_351)
            _1911 <= _1449;
        else
            _1911 <= _234;
    end
    assign _5835 = _290[1:1];
    assign _5836 = ~ _5835;
    assign _5831 = _1497[4:0];
    assign _5833 = _5831 == _2964;
    assign _5828 = _1497[5:5];
    assign _5830 = _5828 == _3789;
    assign _5834 = _5830 & _5833;
    assign _5837 = _5834 & _5836;
    assign _5838 = _5837 ? _1427 : _1908;
    assign _5839 = _4032 ? _5838 : _1908;
    assign _235 = _5839;
    always @(posedge _353) begin
        if (_351)
            _1908 <= _1449;
        else
            _1908 <= _235;
    end
    assign _1912 = { _1908,
                     _1911 };
    assign _1913 = _1912[11:0];
    assign _1914 = { gnd,
                     _1913 };
    assign f_pkt_addr1 = _1914 + _1915;
    assign _1917 = f_pkt_addr1[12:12];
    assign _1918 = ~ _1917;
    assign _5847 = _290[1:1];
    assign _5848 = ~ _5847;
    assign _5843 = _1497[4:0];
    assign _5845 = _5843 == _2970;
    assign _5840 = _1497[5:5];
    assign _5842 = _5840 == _3789;
    assign _5846 = _5842 & _5845;
    assign _5849 = _5846 & _5848;
    assign _5850 = _5849 ? _1427 : _1902;
    assign _5851 = _4032 ? _5850 : _1902;
    assign _236 = _5851;
    always @(posedge _353) begin
        if (_351)
            _1902 <= _1449;
        else
            _1902 <= _236;
    end
    assign _1903 = { _1823,
                     _1902 };
    assign _1904 = _1903[11:0];
    assign _5865 = _1899 + _5762;
    assign _5862 = _1899 + _5762;
    assign _5860 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5863 = _5860 ? _5862 : _1899;
    assign _1893 = _1891 == _1440;
    assign f_pkt_wr1 = f_rmw_go & _1893;
    assign _5853 = f_pkt_wr1 ? _1228 : f_pkt_wv1;
    assign _5855 = f_pkt_acc1 ? _3789 : _5853;
    assign _5857 = f_spec_we ? _1228 : _5855;
    assign _237 = _5857;
    always @(posedge _353) begin
        if (_351)
            f_pkt_wv1 <= _1228;
        else
            f_pkt_wv1 <= _237;
    end
    assign _1872 = ~ f_pkt_wv1;
    assign _1895 = _1872 | f_pkt_wr1;
    assign _1867 = _1824 & _1562;
    assign _1861 = ~ g_rx_push;
    assign _1855 = g_bitpos_0 + _3507;
    assign _1850 = ~ _1772;
    assign g_tx_bit_0 = _1840 & _1848;
    assign _1851 = g_tx_bit_0 & _1850;
    assign _1852 = _1851 & g_data_left_0;
    assign _1853 = _1808 | _1852;
    assign _1856 = _1853 ? _1855 : g_bitpos_0;
    assign _1858 = _1856 == _1236;
    assign _1859 = ~ _1858;
    assign _1820 = _1819 & _1562;
    assign _1860 = _1820 & _1859;
    assign _1862 = _1860 & _1861;
    always @(posedge _353) begin
        if (_351)
            _1865 <= _1228;
        else
            _1865 <= _1862;
    end
    assign _1813 = g_bitpos_0 == _3543;
    assign g_rx_push = _1808 & _1813;
    always @(posedge _353) begin
        if (_351)
            _1817 <= _1228;
        else
            _1817 <= g_rx_push;
    end
    assign _1866 = _1817 | _1865;
    assign f_pkt_push1 = _1866 & _1867;
    assign _1896 = f_pkt_push1 & _1895;
    assign f_pkt_acc1 = _1896 & _1922;
    assign _5866 = f_pkt_acc1 ? _5865 : _5863;
    assign _5868 = _5859 ? _1456 : _5866;
    assign _238 = _5868;
    always @(posedge _353) begin
        if (_351)
            _1899 <= _1456;
        else
            _1899 <= _238;
    end
    assign _1905 = _1899 < _1904;
    assign _1919 = _1905 & _1918;
    assign _1922 = _1919 & _1921;
    assign _5875 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5877 = _5859 ? _1228 : _5875;
    assign _5879 = _5874 ? _1228 : _5877;
    assign _239 = _5879;
    always @(posedge _353) begin
        if (_351)
            _2419 <= _1228;
        else
            _2419 <= _239;
    end
    assign _2420 = ~ _2419;
    assign _2415 = ~ _2414;
    assign _5881 = _5859 ? _3789 : _2408;
    assign _5883 = _5874 ? _1228 : _5881;
    assign _240 = _5883;
    always @(posedge _353) begin
        if (_351)
            _2408 <= _1228;
        else
            _2408 <= _240;
    end
    assign _2404 = ~ _1562;
    assign _2405 = _1824 & _2404;
    assign _2409 = _2405 & _2408;
    assign _2411 = _2409 & _2410;
    assign _2416 = _2411 & _2415;
    assign _2421 = _2416 & _2420;
    assign f_pkt_tx_req1 = _2421 & _1922;
    assign _2425 = f_pkt_tx_req1 | _2424;
    assign _2272 = f_pkt_addr0 < _1541;
    assign _2273 = ~ _2272;
    assign _2267 = { gnd,
                     _2251 };
    assign _5891 = _290[0:0];
    assign _5892 = ~ _5891;
    assign _5887 = _1497[4:0];
    assign _5889 = _5887 == _2958;
    assign _5884 = _1497[5:5];
    assign _5886 = _5884 == _1228;
    assign _5890 = _5886 & _5889;
    assign _5893 = _5890 & _5892;
    assign _5894 = _5893 ? _1427 : _2263;
    assign _5895 = _4032 ? _5894 : _2263;
    assign _241 = _5895;
    always @(posedge _353) begin
        if (_351)
            _2263 <= _1449;
        else
            _2263 <= _241;
    end
    assign _5903 = _290[0:0];
    assign _5904 = ~ _5903;
    assign _5899 = _1497[4:0];
    assign _5901 = _5899 == _2964;
    assign _5896 = _1497[5:5];
    assign _5898 = _5896 == _1228;
    assign _5902 = _5898 & _5901;
    assign _5905 = _5902 & _5904;
    assign _5906 = _5905 ? _1427 : _2260;
    assign _5907 = _4032 ? _5906 : _2260;
    assign _242 = _5907;
    always @(posedge _353) begin
        if (_351)
            _2260 <= _1449;
        else
            _2260 <= _242;
    end
    assign _2264 = { _2260,
                     _2263 };
    assign _2265 = _2264[11:0];
    assign _2266 = { gnd,
                     _2265 };
    assign f_pkt_addr0 = _2266 + _2267;
    assign _2269 = f_pkt_addr0[12:12];
    assign _2270 = ~ _2269;
    assign _5915 = _290[0:0];
    assign _5916 = ~ _5915;
    assign _5911 = _1497[4:0];
    assign _5913 = _5911 == _2970;
    assign _5908 = _1497[5:5];
    assign _5910 = _5908 == _1228;
    assign _5914 = _5910 & _5913;
    assign _5917 = _5914 & _5916;
    assign _5918 = _5917 ? _1427 : _2254;
    assign _5919 = _4032 ? _5918 : _2254;
    assign _243 = _5919;
    always @(posedge _353) begin
        if (_351)
            _2254 <= _1449;
        else
            _2254 <= _243;
    end
    assign _2255 = { _2194,
                     _2254 };
    assign _2256 = _2255[11:0];
    assign _5927 = _2251 + _5762;
    assign _5924 = _2251 + _5762;
    assign _5922 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5925 = _5922 ? _5924 : _2251;
    assign _5928 = f_pkt_acc0 ? _5927 : _5925;
    assign _5930 = _5921 ? _1456 : _5928;
    assign _244 = _5930;
    always @(posedge _353) begin
        if (_351)
            _2251 <= _1456;
        else
            _2251 <= _244;
    end
    assign _2257 = _2251 < _2256;
    assign _2271 = _2257 & _2270;
    assign _2274 = _2271 & _2273;
    assign _2394 = ~ _2393;
    assign _2389 = ~ _2388;
    assign _2384 = _1963 | _1932;
    assign _5938 = _5921 ? _3789 : _2382;
    assign _5940 = _5936 ? _1228 : _5938;
    assign _245 = _5940;
    always @(posedge _353) begin
        if (_351)
            _2382 <= _1228;
        else
            _2382 <= _245;
    end
    assign _2378 = ~ _1936;
    assign _2379 = _2195 & _2378;
    assign _2383 = _2379 & _2382;
    assign _2385 = _2383 & _2384;
    assign _2390 = _2385 & _2389;
    assign _2395 = _2390 & _2394;
    assign f_pkt_tx_req0 = _2395 & _2274;
    assign _2401 = f_pkt_tx_req0 | _2398;
    assign _2402 = ~ _2401;
    assign _2403 = _2377 & _2402;
    assign f_pkt_g1 = _2403 & _2425;
    assign _5943 = f_pkt_g1 ? _1440 : _1441;
    assign _5945 = f_pkt_g0 ? _2492 : _5943;
    assign _246 = _5945;
    always @(posedge _353) begin
        if (_351)
            _1891 <= _2492;
        else
            _1891 <= _246;
    end
    assign _2245 = _1891 == _2492;
    assign _1887 = ~ _1886;
    assign f_rmw_go = _1875 & _1887;
    assign f_pkt_wr0 = f_rmw_go & _2245;
    assign _2243 = ~ f_pkt_wv0;
    assign _2247 = _2243 | f_pkt_wr0;
    assign _2238 = _2195 & _1936;
    assign f_pkt_push0 = _2237 & _2238;
    assign _2248 = f_pkt_push0 & _2247;
    assign f_pkt_acc0 = _2248 & _2274;
    assign _5949 = f_pkt_acc0 ? _3789 : _5947;
    assign _5951 = f_spec_we ? _1228 : _5949;
    assign _247 = _5951;
    always @(posedge _353) begin
        if (_351)
            f_pkt_wv0 <= _1228;
        else
            f_pkt_wv0 <= _247;
    end
    assign _2397 = _2195 & _1936;
    assign _2398 = _2397 & f_pkt_wv0;
    assign _5952 = f_pkt_g0 & _2398;
    assign _5954 = _5952 | _5953;
    assign _5956 = _5954 | _5955;
    assign _5958 = f_spec_we ? _1228 : _5956;
    assign _248 = _5958;
    always @(posedge _353) begin
        if (_351)
            _1875 <= _1228;
        else
            _1875 <= _248;
    end
    assign _2376 = ~ _1875;
    assign _1877 = f_beat < _3525;
    assign f_fetch_rd = f_in_fetch & _1877;
    assign _1879 = f_fetch_rd | f_sweeping;
    assign _1886 = _1879 | f_store_we;
    assign _2375 = ~ _1886;
    assign _2377 = _2375 & _2376;
    assign f_pkt_g0 = _2377 & _2399;
    assign _5959 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5961 = _5921 ? _1228 : _5959;
    assign _5963 = _5936 ? _1228 : _5961;
    assign _249 = _5963;
    always @(posedge _353) begin
        if (_351)
            _2393 <= _1228;
        else
            _2393 <= _249;
    end
    assign _5968 = _2393 ? _3789 : _2388;
    assign _5964 = ~ _1936;
    assign _5965 = _2195 & _5964;
    assign _5966 = _5965 & _3763;
    assign _5970 = _5966 ? _1228 : _5968;
    assign _5921 = _292 == _3507;
    assign _5972 = _5921 ? _1228 : _5970;
    assign _5934 = _292 == _3525;
    assign _5932 = _292 == _3513;
    assign _5935 = _5932 | _5934;
    assign _5936 = _5935 | _2487;
    assign _5974 = _5936 ? _1228 : _5972;
    assign _250 = _5974;
    always @(posedge _353) begin
        if (_351)
            _2388 <= _1228;
        else
            _2388 <= _250;
    end
    assign _5976 = _2388 | _5975;
    assign _251 = _5976;
    assign _2196 = ~ _1936;
    assign _5984 = _290[0:0];
    assign _5985 = ~ _5984;
    assign _5980 = _1497[4:0];
    assign _5982 = _5980 == _2976;
    assign _5977 = _1497[5:5];
    assign _5979 = _5977 == _1228;
    assign _5983 = _5979 & _5982;
    assign _5986 = _5983 & _5985;
    assign _5987 = _5986 ? _1427 : _2194;
    assign _5988 = _4032 ? _5987 : _2194;
    assign _252 = _5988;
    always @(posedge _353) begin
        if (_351)
            _2194 <= _1449;
        else
            _2194 <= _252;
    end
    assign _2195 = _2194[7:7];
    assign _2197 = _2195 & _2196;
    assign _1963 = g_mode_0 == _1440;
    assign _2198 = _1963 & _2197;
    assign _2199 = _2198 & _251;
    assign _2200 = _1932 | _2199;
    assign _2202 = _2200 & _2201;
    assign _2211 = _2202 & _2210;
    assign _3757 = _2211 & _3756;
    assign _3763 = _3757 & _3762;
    assign _3767 = _3763 & _3766;
    assign _3784 = _3767 | _3783;
    assign _3749 = f_a_tx_op == _1441;
    assign _3747 = f_a_tx_op == _1440;
    assign _3750 = _3747 | _3749;
    assign _5989 = f_act_en & _3750;
    assign _5990 = _5989 | _3784;
    assign _253 = _5990;
    assign _5992 = _253 & _5991;
    assign _5995 = _5992 ? _5994 : _4518;
    assign _254 = _5995;
    always @(posedge _353) begin
        if (_351)
            _4518 <= _2814;
        else
            _4518 <= _254;
    end
    always @* begin
        case (_4518)
        0:
            _4728 <= _4541;
        1:
            _4728 <= _4547;
        2:
            _4728 <= _4553;
        3:
            _4728 <= _4559;
        4:
            _4728 <= _4565;
        5:
            _4728 <= _4571;
        6:
            _4728 <= _4577;
        7:
            _4728 <= _4583;
        8:
            _4728 <= _4589;
        9:
            _4728 <= _4595;
        10:
            _4728 <= _4601;
        11:
            _4728 <= _4607;
        12:
            _4728 <= _4613;
        13:
            _4728 <= _4619;
        14:
            _4728 <= _4625;
        15:
            _4728 <= _4631;
        16:
            _4728 <= _4637;
        17:
            _4728 <= _4643;
        18:
            _4728 <= _4649;
        19:
            _4728 <= _4655;
        20:
            _4728 <= _4661;
        21:
            _4728 <= _4667;
        22:
            _4728 <= _4673;
        23:
            _4728 <= _4679;
        24:
            _4728 <= _4685;
        25:
            _4728 <= _4691;
        26:
            _4728 <= _4697;
        27:
            _4728 <= _4703;
        28:
            _4728 <= _4709;
        29:
            _4728 <= _4715;
        30:
            _4728 <= _4721;
        default:
            _4728 <= _4727;
        endcase
    end
    assign _4729 = _4728[7:0];
    assign _4825 = ~ _1562;
    assign _4826 = _1824 & _4825;
    assign _4827 = _4826 ? _168 : _4729;
    assign _255 = _2414;
    assign _3776 = ~ _255;
    assign _3774 = ~ _1562;
    assign _3775 = _1824 & _3774;
    assign _3777 = _3775 ? _3776 : f_tx_empty;
    assign _4829 = _3777 ? _1447 : _4827;
    assign _6002 = g_byte_0[7:1];
    assign _6003 = { _3913,
                     _6002 };
    assign _6000 = g_byte_0[6:0];
    assign _6001 = { _6000,
                     _3913 };
    assign _6004 = _4824 ? _6003 : _6001;
    assign _6005 = _1808 ? _6004 : _5999;
    assign _6006 = _1795 ? _6005 : _5999;
    assign _6007 = _1773 ? _6006 : _5999;
    assign _6008 = _3922 ? _5999 : _6007;
    assign _5996 = g_data_left_0 ? _4830 : g_byte_0;
    assign _5997 = _1772 ? g_byte_0 : _5996;
    assign _5998 = _1848 ? _5997 : g_byte_0;
    assign _5999 = _1840 ? _5998 : g_byte_0;
    assign _6009 = _1759 ? _6008 : _5999;
    assign _256 = _6009;
    always @(posedge _353) begin
        if (_351)
            g_byte_0 <= _1449;
        else
            g_byte_0 <= _256;
    end
    assign _4830 = _3772 ? _4829 : g_byte_0;
    assign _4831 = _4830[0:0];
    assign _4839 = { _4831,
                     _4832,
                     _4833,
                     _4834,
                     _4835,
                     _4836,
                     _4837,
                     _4838 };
    assign _4824 = _1561[5:5];
    assign _4840 = _4824 ? _4830 : _4839;
    assign _4841 = _4840[0:0];
    assign _6017 = g_bitpos_0 + _3507;
    assign _1804 = _1803[5:0];
    assign _1800 = g_cnt_0[5:0];
    assign _1805 = _1800 < _1804;
    assign _1806 = ~ _1805;
    assign _1796 = g_cnt_0[15:6];
    assign _1798 = _1796 == _1240;
    assign _1799 = ~ _1798;
    assign _1807 = _1799 | _1806;
    assign _1808 = _1795 & _1807;
    assign _6018 = _1808 ? _6017 : _6015;
    assign _6019 = _1795 ? _6018 : _6015;
    assign _6020 = _1773 ? _6019 : _6015;
    assign _6021 = _3922 ? _6015 : _6020;
    assign _6011 = g_bitpos_0 + _3507;
    assign _6012 = g_data_left_0 ? _6011 : g_bitpos_0;
    assign _6013 = _1772 ? g_bitpos_0 : _6012;
    assign _6014 = _1848 ? _6013 : g_bitpos_0;
    assign _6015 = _1840 ? _6014 : g_bitpos_0;
    assign _6022 = _1759 ? _6021 : _6015;
    assign _6024 = _3874 ? _1236 : _6022;
    assign _257 = _6024;
    always @(posedge _353) begin
        if (_351)
            g_bitpos_0 <= _1236;
        else
            g_bitpos_0 <= _257;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4849 <= _4841;
        1:
            _4849 <= _4842;
        2:
            _4849 <= _4843;
        3:
            _4849 <= _4844;
        4:
            _4849 <= _4845;
        5:
            _4849 <= _4846;
        6:
            _4849 <= _4847;
        default:
            _4849 <= _4848;
        endcase
    end
    assign _4311 = _1561[7:7];
    assign _6035 = _290[1:1];
    assign _6036 = ~ _6035;
    assign _6031 = _1497[4:0];
    assign _6033 = _6031 == _2886;
    assign _6028 = _1497[5:5];
    assign _6030 = _6028 == _3789;
    assign _6034 = _6030 & _6033;
    assign _6037 = _6034 & _6036;
    assign _6038 = _6037 ? _1427 : _6027;
    assign _6039 = _4032 ? _6038 : _6027;
    assign _258 = _6039;
    always @(posedge _353) begin
        if (_351)
            _6027 <= _1449;
        else
            _6027 <= _258;
    end
    assign _6050 = _290[1:1];
    assign _6051 = ~ _6050;
    assign _6046 = _1497[4:0];
    assign _6048 = _6046 == _2892;
    assign _6043 = _1497[5:5];
    assign _6045 = _6043 == _3789;
    assign _6049 = _6045 & _6048;
    assign _6052 = _6049 & _6051;
    assign _6053 = _6052 ? _1427 : _6042;
    assign _6054 = _4032 ? _6053 : _6042;
    assign _259 = _6054;
    always @(posedge _353) begin
        if (_351)
            _6042 <= _1449;
        else
            _6042 <= _259;
    end
    assign _6065 = _290[1:1];
    assign _6066 = ~ _6065;
    assign _6061 = _1497[4:0];
    assign _6063 = _6061 == _2898;
    assign _6058 = _1497[5:5];
    assign _6060 = _6058 == _3789;
    assign _6064 = _6060 & _6063;
    assign _6067 = _6064 & _6066;
    assign _6068 = _6067 ? _1427 : _6057;
    assign _6069 = _4032 ? _6068 : _6057;
    assign _260 = _6069;
    always @(posedge _353) begin
        if (_351)
            _6057 <= _1449;
        else
            _6057 <= _260;
    end
    assign _6080 = _290[1:1];
    assign _6081 = ~ _6080;
    assign _6076 = _1497[4:0];
    assign _6078 = _6076 == _2904;
    assign _6073 = _1497[5:5];
    assign _6075 = _6073 == _3789;
    assign _6079 = _6075 & _6078;
    assign _6082 = _6079 & _6081;
    assign _6083 = _6082 ? _1427 : _6072;
    assign _6084 = _4032 ? _6083 : _6072;
    assign _261 = _6084;
    always @(posedge _353) begin
        if (_351)
            _6072 <= _1449;
        else
            _6072 <= _261;
    end
    assign _6245 = { _6072,
                     _6057,
                     _6042,
                     _6027 };
    assign _6238 = g_crc_0[30:0];
    assign _6240 = { _6238,
                     _1228 };
    assign _6231 = g_crc_0[31:31];
    assign _6232 = _3913 ^ _6231;
    assign _6234 = _6232 ? _6211 : _1416;
    assign _6228 = g_crc_0[30:0];
    assign _6230 = { _6228,
                     _1228 };
    assign _6235 = _6230 ^ _6234;
    assign _6092 = _290[1:1];
    assign _6093 = ~ _6092;
    assign _6088 = _1497[4:0];
    assign _6090 = _6088 == _2946;
    assign _6085 = _1497[5:5];
    assign _6087 = _6085 == _3789;
    assign _6091 = _6087 & _6090;
    assign _6094 = _6091 & _6093;
    assign _6095 = _6094 ? _1427 : _5012;
    assign _6096 = _4032 ? _6095 : _5012;
    assign _262 = _6096;
    always @(posedge _353) begin
        if (_351)
            _5012 <= _1449;
        else
            _5012 <= _262;
    end
    assign _5013 = _5012[5:0];
    assign _6224 = g_cnt_0[5:0];
    assign _6225 = _6224 < _5013;
    assign _6226 = ~ _6225;
    assign _6219 = g_cnt_0[15:6];
    assign _6221 = _6219 == _1240;
    assign _6222 = ~ _6221;
    assign _6104 = _290[1:1];
    assign _6105 = ~ _6104;
    assign _6100 = _1497[4:0];
    assign _6102 = _6100 == _2856;
    assign _6097 = _1497[5:5];
    assign _6099 = _6097 == _3789;
    assign _6103 = _6099 & _6102;
    assign _6106 = _6103 & _6105;
    assign _6107 = _6106 ? _1427 : _1803;
    assign _6108 = _4032 ? _6107 : _1803;
    assign _263 = _6108;
    always @(posedge _353) begin
        if (_351)
            _1803 <= _1449;
        else
            _1803 <= _263;
    end
    assign _4217 = _1803[6:6];
    assign _6218 = ~ _4217;
    assign _6223 = _6218 | _6222;
    assign _6227 = _6223 | _6226;
    assign _6236 = _6227 ? _6235 : _6217;
    assign _1774 = _1759 & _1773;
    assign _1795 = _1774 & g_data_left_0;
    assign _6237 = _1795 ? _6236 : _6217;
    assign _6119 = _290[1:1];
    assign _6120 = ~ _6119;
    assign _6115 = _1497[4:0];
    assign _6117 = _6115 == _2850;
    assign _6112 = _1497[5:5];
    assign _6114 = _6112 == _3789;
    assign _6118 = _6114 & _6117;
    assign _6121 = _6118 & _6120;
    assign _6122 = _6121 ? _1427 : _6111;
    assign _6123 = _4032 ? _6122 : _6111;
    assign _264 = _6123;
    always @(posedge _353) begin
        if (_351)
            _6111 <= _1449;
        else
            _6111 <= _264;
    end
    assign _6138 = _6111[5:0];
    assign _6133 = g_left_0 - _4330;
    assign _6134 = _4306 ? _6133 : _6131;
    assign _6135 = _1773 ? _6134 : _6131;
    assign _6136 = _3922 ? _6131 : _6135;
    assign _6127 = g_left_0 - _4330;
    assign _6128 = g_data_left_0 ? g_left_0 : _6127;
    assign _6129 = _1772 ? g_left_0 : _6128;
    assign _6130 = _1848 ? _6129 : g_left_0;
    assign _6131 = _1840 ? _6130 : g_left_0;
    assign _6137 = _1759 ? _6136 : _6131;
    assign _6139 = _6125 ? _6138 : _6137;
    assign _6141 = _3874 ? _2736 : _6139;
    assign _265 = _6141;
    always @(posedge _353) begin
        if (_351)
            g_left_0 <= _2736;
        else
            g_left_0 <= _265;
    end
    assign _1846 = g_left_0 == _2736;
    assign _1847 = ~ _1846;
    assign _4304 = ~ g_data_left_0;
    assign _4303 = _1759 & _1773;
    assign _4305 = _4303 & _4304;
    assign _4306 = _4305 & _1847;
    assign _6241 = _4306 ? _6240 : _6237;
    assign _1773 = ~ _1772;
    assign _6242 = _1773 ? _6241 : _6217;
    assign _6243 = _3922 ? _6217 : _6242;
    assign _6152 = _290[1:1];
    assign _6153 = ~ _6152;
    assign _6148 = _1497[4:0];
    assign _6150 = _6148 == _2862;
    assign _6145 = _1497[5:5];
    assign _6147 = _6145 == _3789;
    assign _6151 = _6147 & _6150;
    assign _6154 = _6151 & _6153;
    assign _6155 = _6154 ? _1427 : _6144;
    assign _6156 = _4032 ? _6155 : _6144;
    assign _266 = _6156;
    always @(posedge _353) begin
        if (_351)
            _6144 <= _1449;
        else
            _6144 <= _266;
    end
    assign _6167 = _290[1:1];
    assign _6168 = ~ _6167;
    assign _6163 = _1497[4:0];
    assign _6165 = _6163 == _2868;
    assign _6160 = _1497[5:5];
    assign _6162 = _6160 == _3789;
    assign _6166 = _6162 & _6165;
    assign _6169 = _6166 & _6168;
    assign _6170 = _6169 ? _1427 : _6159;
    assign _6171 = _4032 ? _6170 : _6159;
    assign _267 = _6171;
    always @(posedge _353) begin
        if (_351)
            _6159 <= _1449;
        else
            _6159 <= _267;
    end
    assign _6182 = _290[1:1];
    assign _6183 = ~ _6182;
    assign _6178 = _1497[4:0];
    assign _6180 = _6178 == _2874;
    assign _6175 = _1497[5:5];
    assign _6177 = _6175 == _3789;
    assign _6181 = _6177 & _6180;
    assign _6184 = _6181 & _6183;
    assign _6185 = _6184 ? _1427 : _6174;
    assign _6186 = _4032 ? _6185 : _6174;
    assign _268 = _6186;
    always @(posedge _353) begin
        if (_351)
            _6174 <= _1449;
        else
            _6174 <= _268;
    end
    assign _6197 = _290[1:1];
    assign _6198 = ~ _6197;
    assign _6193 = _1497[4:0];
    assign _6195 = _6193 == _2880;
    assign _6190 = _1497[5:5];
    assign _6192 = _6190 == _3789;
    assign _6196 = _6192 & _6195;
    assign _6199 = _6196 & _6198;
    assign _6200 = _6199 ? _1427 : _6189;
    assign _6201 = _4032 ? _6200 : _6189;
    assign _269 = _6201;
    always @(posedge _353) begin
        if (_351)
            _6189 <= _1449;
        else
            _6189 <= _269;
    end
    assign _6211 = { _6189,
                     _6174,
                     _6159,
                     _6144 };
    assign _6208 = g_crc_0[31:31];
    assign _6209 = _4851 ^ _6208;
    assign _6212 = _6209 ? _6211 : _1416;
    assign _6205 = g_crc_0[30:0];
    assign _6207 = { _6205,
                     _1228 };
    assign _6213 = _6207 ^ _6212;
    assign _6202 = g_crc_0[30:0];
    assign _6204 = { _6202,
                     _1228 };
    assign _6214 = g_data_left_0 ? _6213 : _6204;
    assign _6215 = _1772 ? g_crc_0 : _6214;
    assign _6216 = _1848 ? _6215 : g_crc_0;
    assign _6217 = _1840 ? _6216 : g_crc_0;
    assign _6244 = _1759 ? _6243 : _6217;
    assign _6246 = _3874 ? _6245 : _6244;
    assign _6248 = _3608 ? _1416 : _6246;
    assign _270 = _6248;
    always @(posedge _353) begin
        if (_351)
            g_crc_0 <= _1416;
        else
            g_crc_0 <= _270;
    end
    assign _4310 = g_crc_0[31:31];
    assign _4312 = _4310 ^ _4311;
    assign _4850 = g_data_left_0 ? _4849 : _4312;
    assign _4851 = _1772 ? _3919 : _4850;
    assign _6249 = _1848 ? _4851 : g_last_0;
    assign _6250 = _1840 ? _6249 : g_last_0;
    assign _6252 = _1759 ? _6251 : _6250;
    assign _6254 = _3874 ? _3789 : _6252;
    assign _271 = _6254;
    always @(posedge _353) begin
        if (_351)
            g_last_0 <= vdd;
        else
            g_last_0 <= _271;
    end
    assign _3918 = ~ g_last_0;
    assign _3915 = _1763 == _1440;
    assign _3919 = _3915 ? _3918 : gnd;
    assign _6256 = _1590 == _1440;
    assign _6257 = _6256 ? _1580 : g_prev_0;
    assign _6258 = _1759 ? _6257 : g_prev_0;
    assign _6260 = _3874 ? _3789 : _6258;
    assign _272 = _6260;
    always @(posedge _353) begin
        if (_351)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _272;
    end
    assign _3912 = _1580 == g_prev_0;
    assign _6261 = _1686 ? _1580 : _3908;
    assign _6262 = _1759 ? _3908 : _6261;
    assign _273 = _6262;
    always @(posedge _353) begin
        if (_351)
            _3908 <= _1228;
        else
            _3908 <= _273;
    end
    assign _3904 = ~ _1686;
    assign _6264 = _1686 ? _3789 : _3902;
    assign _6266 = _1759 ? _1228 : _6264;
    assign _6268 = _3874 ? _1228 : _6266;
    assign _274 = _6268;
    always @(posedge _353) begin
        if (_351)
            _3902 <= _1228;
        else
            _3902 <= _274;
    end
    assign _3898 = ~ _1564;
    assign _3899 = _1592 & _3898;
    assign _3903 = _3899 & _3902;
    assign _3905 = _3903 & _3904;
    assign _3909 = _3905 ? _3908 : _1580;
    assign _3897 = _1590 == _1440;
    assign _3913 = _3897 ? _3912 : _3909;
    assign _3920 = _3913 == _3919;
    assign _3921 = ~ _3920;
    assign _3922 = _1772 & _3921;
    assign _6279 = _3922 ? _6274 : _6278;
    assign _6270 = g_cnt_0 + _6740;
    assign _6271 = g_data_left_0 ? _6270 : g_cnt_0;
    assign _6272 = _1772 ? g_cnt_0 : _6271;
    assign _6273 = _1848 ? _6272 : g_cnt_0;
    assign _6274 = _1840 ? _6273 : g_cnt_0;
    assign _6280 = _1759 ? _6279 : _6274;
    assign _6282 = _3874 ? _1340 : _6280;
    assign _275 = _6282;
    always @(posedge _353) begin
        if (_351)
            g_cnt_0 <= _1340;
        else
            g_cnt_0 <= _275;
    end
    assign g_data_left_0 = g_cnt_0 < _1793;
    assign _1841 = _1772 | g_data_left_0;
    assign _1848 = _1841 | _1847;
    assign _6299 = _1848 ? _6298 : g_run_0;
    assign _6300 = _1840 ? _6299 : g_run_0;
    assign _6318 = _1759 ? _6317 : _6300;
    assign _6320 = _3874 ? _1236 : _6318;
    assign _276 = _6320;
    always @(posedge _353) begin
        if (_351)
            g_run_0 <= _1236;
        else
            g_run_0 <= _276;
    end
    assign _1771 = g_run_0 == _1770;
    assign _6328 = _290[1:1];
    assign _6329 = ~ _6328;
    assign _6324 = _1497[4:0];
    assign _6326 = _6324 == _2844;
    assign _6321 = _1497[5:5];
    assign _6323 = _6321 == _3789;
    assign _6327 = _6323 & _6326;
    assign _6330 = _6327 & _6329;
    assign _6331 = _6330 ? _1427 : _1762;
    assign _6332 = _4032 ? _6331 : _1762;
    assign _277 = _6332;
    always @(posedge _353) begin
        if (_351)
            _1762 <= _1449;
        else
            _1762 <= _277;
    end
    assign _1763 = _1762[1:0];
    assign _1765 = _1763 == _2492;
    assign _1766 = ~ _1765;
    assign _1772 = _1766 & _1771;
    assign _3768 = ~ _1772;
    assign _3769 = _3768 & g_data_left_0;
    assign _3772 = _3769 & _3771;
    assign _1755 = ~ _1749;
    assign _1756 = _1752 & _1755;
    always @(posedge _353) begin
        if (_351)
            _1752 <= _1228;
        else
            _1752 <= _1749;
    end
    assign _1753 = ~ _1752;
    assign _1745 = _380[7:7];
    assign _1744 = _380[6:6];
    assign _1743 = _380[5:5];
    assign _1742 = _380[4:4];
    assign _1741 = _380[3:3];
    assign _1740 = _380[2:2];
    assign _1739 = _380[1:1];
    assign _1738 = _380[0:0];
    assign _1737 = _1567[2:0];
    always @* begin
        case (_1737)
        0:
            _1746 <= _1738;
        1:
            _1746 <= _1739;
        2:
            _1746 <= _1740;
        3:
            _1746 <= _1741;
        4:
            _1746 <= _1742;
        5:
            _1746 <= _1743;
        6:
            _1746 <= _1744;
        default:
            _1746 <= _1745;
        endcase
    end
    always @(posedge _353) begin
        if (_351)
            _1749 <= _1228;
        else
            _1749 <= _1746;
    end
    assign _1754 = _1749 & _1753;
    assign _1736 = _1561[2:2];
    assign _1757 = _1736 ? _1756 : _1754;
    assign _1836 = g_ph_0 == _1340;
    assign _1711 = _1686 & _1710;
    assign _1712 = _1711 & g_hoff_0;
    assign _1833 = ~ _1712;
    assign _1832 = ~ _1706;
    assign _1834 = _1832 & _1833;
    assign _1837 = _1834 & _1836;
    assign _1838 = _1595 ? vdd : _1837;
    assign _1839 = _1564 ? _1757 : _1838;
    assign _1830 = ~ _1562;
    assign _1829 = _1558 | _1828;
    assign _1831 = _1829 & _1830;
    assign _1840 = _1831 & _1839;
    assign _3773 = _1840 & _3772;
    assign _3779 = _3773 & _3778;
    assign _6333 = ~ _1562;
    assign _6334 = _1824 & _6333;
    assign _6335 = _6334 & _3779;
    assign _6339 = _6335 ? _1228 : _6337;
    assign _5859 = _292 == _3531;
    assign _6341 = _5859 ? _1228 : _6339;
    assign _5872 = _292 == _3525;
    assign _5870 = _292 == _3537;
    assign _5873 = _5870 | _5872;
    assign _5874 = _5873 | _2487;
    assign _6343 = _5874 ? _1228 : _6341;
    assign _278 = _6343;
    always @(posedge _353) begin
        if (_351)
            _2414 <= _1228;
        else
            _2414 <= _278;
    end
    assign _6345 = _2414 | _6344;
    assign _279 = _6345;
    assign _1825 = ~ _1562;
    assign _6353 = _290[1:1];
    assign _6354 = ~ _6353;
    assign _6349 = _1497[4:0];
    assign _6351 = _6349 == _2976;
    assign _6346 = _1497[5:5];
    assign _6348 = _6346 == _3789;
    assign _6352 = _6348 & _6351;
    assign _6355 = _6352 & _6354;
    assign _6356 = _6355 ? _1427 : _1823;
    assign _6357 = _4032 ? _6356 : _1823;
    assign _280 = _6357;
    always @(posedge _353) begin
        if (_351)
            _1823 <= _1449;
        else
            _1823 <= _280;
    end
    assign _1824 = _1823[7:7];
    assign _1826 = _1824 & _1825;
    assign _1827 = _1589 & _1826;
    assign _1828 = _1827 & _279;
    assign _4894 = _1589 & _1587;
    assign _4893 = _1558 | _777;
    assign _4895 = _4893 | _4894;
    assign _4896 = _4895 | _1828;
    assign _4898 = _4896 & _4897;
    assign _6368 = _4898 ? _6367 : g_ph_0;
    assign _6370 = _3874 ? _1340 : _6368;
    assign _281 = _6370;
    always @(posedge _353) begin
        if (_351)
            g_ph_0 <= _1340;
        else
            g_ph_0 <= _281;
    end
    assign _1707 = g_ph_0 < _1692;
    assign _1637 = _1629[7:7];
    assign _1636 = _1629[6:6];
    assign _1635 = _1629[5:5];
    assign _1634 = _1629[4:4];
    assign _1633 = _1629[3:3];
    assign _1632 = _1629[2:2];
    assign _1631 = _1629[1:1];
    assign _283 = pins_hn;
    always @(posedge _353) begin
        if (_351)
            _1629 <= _1449;
        else
            _1629 <= _283;
    end
    assign _1630 = _1629[0:0];
    always @* begin
        case (_1568)
        0:
            _1638 <= _1630;
        1:
            _1638 <= _1631;
        2:
            _1638 <= _1632;
        3:
            _1638 <= _1633;
        4:
            _1638 <= _1634;
        5:
            _1638 <= _1635;
        6:
            _1638 <= _1636;
        default:
            _1638 <= _1637;
        endcase
    end
    always @(posedge _353) begin
        if (_351)
            _1641 <= _1228;
        else
            _1641 <= _1638;
    end
    assign _1642 = _1641 == _1580;
    assign _1661 = ~ g_hoff_0;
    assign _1662 = _1661 & _1642;
    assign _1710 = _1662 ? _1709 : _1707;
    assign _1701 = _1666[17:0];
    assign _1699 = _1666[18:18];
    assign _1700 = ~ _1699;
    assign _1702 = { _1700,
                     _1701 };
    assign _1697 = _1694[17:0];
    assign _1688 = _1607[15:1];
    assign _1689 = { _1228,
                     _1688 };
    always @(posedge _353) begin
        if (_351)
            _1692 <= _1340;
        else
            _1692 <= _1689;
    end
    assign _1694 = { gnd,
                     _1692,
                     _1440 };
    assign _1695 = _1694[18:18];
    assign _1696 = ~ _1695;
    assign _1698 = { _1696,
                     _1697 };
    assign _1703 = _1698 < _1702;
    assign _6371 = _1703 | _1710;
    assign _6372 = _1686 & _6371;
    assign _6377 = _6372 ? _6376 : _6375;
    assign _6379 = _3874 ? _1228 : _6377;
    assign _284 = _6379;
    always @(posedge _353) begin
        if (_351)
            g_hoff_0 <= _1228;
        else
            g_hoff_0 <= _284;
    end
    assign _1644 = g_hoff_0 & _1643;
    assign _1660 = _1644 ? _1659 : _1658;
    assign _1666 = { _1660,
                     _1665,
                     vdd };
    assign _1667 = _1666[18:18];
    assign _1668 = ~ _1667;
    assign _1670 = { _1668,
                     _1669 };
    assign _1622 = _1619[17:0];
    assign _1615 = { _1236,
                     _1607 };
    assign _6387 = _290[1:1];
    assign _6388 = ~ _6387;
    assign _6383 = _1497[4:0];
    assign _6385 = _6383 == _2814;
    assign _6380 = _1497[5:5];
    assign _6382 = _6380 == _3789;
    assign _6386 = _6382 & _6385;
    assign _6389 = _6386 & _6388;
    assign _6390 = _6389 ? _1427 : _1606;
    assign _6391 = _4032 ? _6390 : _1606;
    assign _285 = _6391;
    always @(posedge _353) begin
        if (_351)
            _1606 <= _1449;
        else
            _1606 <= _285;
    end
    assign _6399 = _290[1:1];
    assign _6400 = ~ _6399;
    assign _6395 = _1497[4:0];
    assign _6397 = _6395 == _2820;
    assign _6392 = _1497[5:5];
    assign _6394 = _6392 == _3789;
    assign _6398 = _6394 & _6397;
    assign _6401 = _6398 & _6400;
    assign _6402 = _6401 ? _1427 : _1603;
    assign _6403 = _4032 ? _6402 : _1603;
    assign _286 = _6403;
    always @(posedge _353) begin
        if (_351)
            _1603 <= _1449;
        else
            _1603 <= _286;
    end
    assign _1607 = { _1603,
                     _1606 };
    assign _1608 = _1607[15:1];
    assign _1609 = { _1228,
                     _1608 };
    assign _1610 = { _1236,
                     _1609 };
    assign _1611 = _1610[16:0];
    assign _1613 = { _1611,
                     _2492 };
    assign _1616 = _1613 - _1615;
    always @(posedge _353) begin
        if (_351)
            _1619 <= _1678;
        else
            _1619 <= _1616;
    end
    assign _1620 = _1619[18:18];
    assign _1621 = ~ _1620;
    assign _1623 = { _1621,
                     _1622 };
    assign _1671 = _1623 < _1670;
    assign _1685 = _1671 & _1684;
    assign _777 = g_mode == _1499;
    assign _1597 = _1558 | _777;
    assign _1596 = _1587 & _1592;
    assign _1598 = _1596 & _1597;
    assign _1686 = _1598 & _1685;
    assign _1704 = _1686 & _1703;
    assign _1706 = _1704 & _1705;
    assign _1732 = _1706 ? _1731 : _1730;
    assign _1590 = _1561[4:3];
    assign _1592 = _1590 == _1441;
    assign _1593 = ~ _1592;
    assign _1594 = _1589 | _1593;
    assign _1586 = ~ _1564;
    always @(posedge _353) begin
        if (_351)
            _1583 <= _1228;
        else
            _1583 <= _1580;
    end
    assign _1576 = _380[7:7];
    assign _1575 = _380[6:6];
    assign _1574 = _380[5:5];
    assign _1573 = _380[4:4];
    assign _1572 = _380[3:3];
    assign _1571 = _380[2:2];
    assign _1570 = _380[1:1];
    assign _1569 = _380[0:0];
    assign _6411 = _290[1:1];
    assign _6412 = ~ _6411;
    assign _6407 = _1497[4:0];
    assign _6409 = _6407 == _2838;
    assign _6404 = _1497[5:5];
    assign _6406 = _6404 == _3789;
    assign _6410 = _6406 & _6409;
    assign _6413 = _6410 & _6412;
    assign _6414 = _6413 ? _1427 : _1567;
    assign _6415 = _4032 ? _6414 : _1567;
    assign _287 = _6415;
    always @(posedge _353) begin
        if (_351)
            _1567 <= _1449;
        else
            _1567 <= _287;
    end
    assign _1568 = _1567[5:3];
    always @* begin
        case (_1568)
        0:
            _1577 <= _1569;
        1:
            _1577 <= _1570;
        2:
            _1577 <= _1571;
        3:
            _1577 <= _1572;
        4:
            _1577 <= _1573;
        5:
            _1577 <= _1574;
        6:
            _1577 <= _1575;
        default:
            _1577 <= _1576;
        endcase
    end
    always @(posedge _353) begin
        if (_351)
            _1580 <= _1228;
        else
            _1580 <= _1577;
    end
    assign _1584 = _1580 ^ _1583;
    assign _1585 = _1562 & _1584;
    assign _1587 = _1585 & _1586;
    assign _1595 = _1587 & _1594;
    assign _1735 = _1595 ? _1734 : _1732;
    assign _1564 = _1561[1:1];
    assign _1758 = _1564 ? _1757 : _1735;
    assign _6423 = _290[1:1];
    assign _6424 = ~ _6423;
    assign _6419 = _1497[4:0];
    assign _6421 = _6419 == _2832;
    assign _6416 = _1497[5:5];
    assign _6418 = _6416 == _3789;
    assign _6422 = _6418 & _6421;
    assign _6425 = _6422 & _6424;
    assign _6426 = _6425 ? _1427 : _1561;
    assign _6427 = _4032 ? _6426 : _1561;
    assign _288 = _6427;
    always @(posedge _353) begin
        if (_351)
            _1561 <= _1449;
        else
            _1561 <= _288;
    end
    assign _1562 = _1561[0:0];
    assign _1558 = g_mode == _1441;
    assign _1563 = _1558 & _1562;
    assign _1759 = _1563 & _1758;
    assign _6489 = _1759 ? _6488 : _6437;
    assign _1819 = _292 == _3537;
    assign _6491 = _1819 ? _2492 : _6489;
    assign _6125 = _292 == _3543;
    assign _6498 = _6125 ? _6497 : _6491;
    assign _3874 = _292 == _3531;
    assign _6505 = _3874 ? _6504 : _6498;
    assign _3607 = _292 == _3525;
    assign _3608 = _3607 | _2487;
    assign _6507 = _3608 ? _2492 : _6505;
    assign _289 = _6507;
    always @(posedge _353) begin
        if (_351)
            g_mode <= _2492;
        else
            g_mode <= _289;
    end
    assign _1589 = g_mode == _1440;
    assign _2410 = _1589 | _1558;
    assign _6508 = { _2410,
                     _2384 };
    assign _290 = _6508;
    assign _6516 = _290[0:0];
    assign _6517 = ~ _6516;
    assign _6512 = _1497[4:0];
    assign _6514 = _6512 == _2832;
    assign _6509 = _1497[5:5];
    assign _6511 = _6509 == _1228;
    assign _6515 = _6511 & _6514;
    assign _6518 = _6515 & _6517;
    assign _6519 = _6518 ? _1427 : _1935;
    assign _4031 = _1411 == _3537;
    assign _4032 = _1410 & _4031;
    assign _6520 = _4032 ? _6519 : _1935;
    assign _291 = _6520;
    always @(posedge _353) begin
        if (_351)
            _1935 <= _1449;
        else
            _1935 <= _291;
    end
    assign _1936 = _1935[0:0];
    assign _3818 = ~ _1936;
    assign _3819 = _1932 & _3818;
    assign _3821 = _3819 & _3820;
    assign _3823 = _3821 & _3822;
    assign _3827 = _3823 & _3826;
    assign _3828 = _3827 & _2129;
    assign _3831 = _3828 & _3830;
    assign _6534 = _3831 ? _2492 : _6532;
    assign _6586 = _2130 ? _6585 : _6534;
    assign _2190 = _292 == _3513;
    assign _6588 = _2190 ? _2492 : _6586;
    assign _5409 = _292 == _3519;
    assign _6595 = _5409 ? _6594 : _6588;
    assign _3817 = _292 == _3507;
    assign _6602 = _3817 ? _6601 : _6595;
    assign _2528 = _863[90:88];
    assign _2527 = _857[90:88];
    assign _2526 = _851[90:88];
    assign _2525 = _376[90:88];
    always @* begin
        case (f_winner)
        0:
            _2529 <= _2525;
        1:
            _2529 <= _2526;
        2:
            _2529 <= _2527;
        default:
            _2529 <= _2528;
        endcase
    end
    assign _2521 = _863[87:87];
    assign _2520 = _857[87:87];
    assign _2519 = _851[87:87];
    assign _2518 = _376[87:87];
    always @* begin
        case (f_winner)
        0:
            _2522 <= _2518;
        1:
            _2522 <= _2519;
        2:
            _2522 <= _2520;
        default:
            _2522 <= _2521;
        endcase
    end
    assign _6521 = ~ _2522;
    assign _6522 = _1357 & _6521;
    assign _6524 = _6522 ? _2529 : _1236;
    assign _292 = _6524;
    assign _3565 = _292 == _3525;
    assign _3566 = _3565 | _2487;
    assign _6604 = _3566 ? _2492 : _6602;
    assign _293 = _6604;
    always @(posedge _353) begin
        if (_351)
            g_mode_0 <= _2492;
        else
            g_mode_0 <= _293;
    end
    assign _1932 = g_mode_0 == _1441;
    assign _1937 = _1932 & _1936;
    assign _2130 = _1937 & _2129;
    assign _2145 = _2130 & _2144;
    assign _2166 = _2145 & g_data_left;
    assign _2179 = _2166 & _2178;
    assign g_rx_push_0 = _2179 & _2184;
    always @(posedge _353) begin
        if (_351)
            _2188 <= _1228;
        else
            _2188 <= g_rx_push_0;
    end
    assign _2237 = _2188 | _2236;
    assign _3558 = _2237 & _3557;
    assign _4502 = _3558 | _3601;
    assign _6607 = _1427[5:0];
    assign _6606 = _3713 == _2362;
    assign _6608 = _6606 ? _6607 : _1360;
    assign _6609 = _3711 ? _6608 : _1360;
    assign _294 = _6609;
    always @(posedge _353) begin
        if (_351)
            _1360 <= _2736;
        else
            _1360 <= _294;
    end
    assign _3559 = _1360[3:3];
    assign _4503 = _3559 & _4502;
    assign _295 = _4503;
    assign _4532 = _295 | _4531;
    assign _4534 = _4532 & _4533;
    assign _6610 = _4534 ^ _5992;
    assign _6616 = _6610 ? _6615 : _296;
    always @(posedge _353) begin
        if (_351)
            _6619 <= _2736;
        else
            _6619 <= _6616;
    end
    assign _296 = _6619;
    assign f_tx_empty = _296 == _2736;
    assign _6626 = ~ f_tx_empty;
    assign _6628 = _6626 & f_tx_head_mark;
    assign _6623 = f_a_tx_op == _1441;
    assign _3744 = _467[28:27];
    assign _863 = _375[511:400];
    assign _3742 = _863[95:94];
    assign _857 = _375[399:288];
    assign _3741 = _857[95:94];
    assign _3740 = _851[95:94];
    assign _3739 = _376[95:94];
    always @* begin
        case (f_winner)
        0:
            _3743 <= _3739;
        1:
            _3743 <= _3740;
        2:
            _3743 <= _3741;
        default:
            _3743 <= _3742;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3744 : _3743;
    assign _6621 = f_a_tx_op == _1440;
    assign _6624 = _6621 | _6623;
    assign _6625 = f_act_en & _6624;
    assign _6629 = _6625 ? _6628 : f_tx_last;
    assign _297 = _6629;
    always @(posedge _353) begin
        if (_351)
            f_tx_last <= _1228;
        else
            f_tx_last <= _297;
    end
    assign _971 = _851[62:62];
    assign _970 = _968 == _2367;
    assign _972 = _970 & _971;
    assign _973 = _972 & f_tx_last;
    assign _974 = ~ _973;
    assign _968 = _851[61:58];
    always @* begin
        case (_968)
        0:
            _975 <= _974;
        1:
            _975 <= _725;
        2:
            _975 <= _729;
        3:
            _975 <= _733;
        4:
            _975 <= f_tx_empty;
        5:
            _975 <= _737;
        6:
            _975 <= f_flag6;
        7:
            _975 <= _758;
        8:
            _975 <= _763;
        9:
            _975 <= _766;
        10:
            _975 <= _769;
        11:
            _975 <= _772;
        12:
            _975 <= _777;
        13:
            _975 <= _780;
        14:
            _975 <= _783;
        default:
            _975 <= _786;
        endcase
    end
    assign _976 = _975 ^ _971;
    assign _963 = _851[57:42];
    assign _965 = _963 == _1225;
    assign _954 = _900[57:42];
    assign _955 = { gnd,
                    _954 };
    assign _956 = _955 + _943;
    always @(posedge _353) begin
        if (_351)
            _959 <= _1295;
        else
            _959 <= _956;
    end
    assign _960 = _959 < _899;
    assign _961 = ~ _960;
    assign _950 = _851[41:26];
    assign _952 = _950 == _1340;
    assign _943 = { _1279,
                    _942 };
    assign _901 = _900[41:26];
    assign _902 = { gnd,
                    _901 };
    assign _944 = _902 + _943;
    always @(posedge _353) begin
        if (_351)
            _947 <= _1295;
        else
            _947 <= _944;
    end
    assign _899 = { gnd,
                    _896 };
    assign _948 = _899 < _947;
    assign _949 = ~ _948;
    assign _953 = _949 | _952;
    assign _962 = _953 & _961;
    assign _6650 = { _1243,
                     _6649 };
    assign _6644 = _417 + _6740;
    assign _6640 = _417 == _1225;
    assign _6641 = ~ _6640;
    assign _6642 = f_tick & _6641;
    assign _6645 = _6642 ? _6644 : _417;
    assign _6637 = f_a_rst[2:2];
    assign _6638 = f_act_en & _6637;
    assign _6651 = _6638 ? _6650 : _6645;
    assign _6653 = _2484 ? _1340 : _6651;
    assign _298 = _6653;
    always @(posedge _353) begin
        if (_351)
            _417 <= _1340;
        else
            _417 <= _298;
    end
    assign _1204 = _1174[0:0];
    assign _1206 = _1204 ? _678 : _1236;
    assign _1201 = _1174[1:1];
    assign _1203 = _1201 ? _652 : _1236;
    assign _1207 = _1203 < _1206;
    assign _1208 = _1207 ? _1206 : _1203;
    assign _1196 = _1174[2:2];
    assign _1198 = _1196 ? _624 : _1236;
    assign _1193 = _1174[3:3];
    assign _1195 = _1193 ? _598 : _1236;
    assign _1199 = _1195 < _1198;
    assign _1200 = _1199 ? _1198 : _1195;
    assign _1209 = _1200 < _1208;
    assign _1210 = _1209 ? _1208 : _1200;
    assign _1186 = _1174[4:4];
    assign _1188 = _1186 ? _568 : _1236;
    assign _1183 = _1174[5:5];
    assign _1185 = _1183 ? _542 : _1236;
    assign _1189 = _1185 < _1188;
    assign _1190 = _1189 ? _1188 : _1185;
    assign _1178 = _1174[6:6];
    assign _1180 = _1178 ? _514 : _1236;
    assign _1173 = _444[511:400];
    assign _1174 = _1173[23:16];
    assign _1175 = _1174[7:7];
    assign _1177 = _1175 ? _488 : _1236;
    assign _1181 = _1177 < _1180;
    assign _1182 = _1181 ? _1180 : _1177;
    assign _1191 = _1182 < _1190;
    assign _1192 = _1191 ? _1190 : _1182;
    assign _1211 = _1192 < _1210;
    assign _1212 = _1211 ? _1210 : _1192;
    always @(posedge _353) begin
        if (_351)
            f_adjage3 <= _1236;
        else
            f_adjage3 <= _1212;
    end
    assign _1077 = _1047[0:0];
    assign _1079 = _1077 ? _678 : _1236;
    assign _1074 = _1047[1:1];
    assign _1076 = _1074 ? _652 : _1236;
    assign _1080 = _1076 < _1079;
    assign _1081 = _1080 ? _1079 : _1076;
    assign _1069 = _1047[2:2];
    assign _1071 = _1069 ? _624 : _1236;
    assign _1066 = _1047[3:3];
    assign _1068 = _1066 ? _598 : _1236;
    assign _1072 = _1068 < _1071;
    assign _1073 = _1072 ? _1071 : _1068;
    assign _1082 = _1073 < _1081;
    assign _1083 = _1082 ? _1081 : _1073;
    assign _1059 = _1047[4:4];
    assign _1061 = _1059 ? _568 : _1236;
    assign _1056 = _1047[5:5];
    assign _1058 = _1056 ? _542 : _1236;
    assign _1062 = _1058 < _1061;
    assign _1063 = _1062 ? _1061 : _1058;
    assign _1051 = _1047[6:6];
    assign _1053 = _1051 ? _514 : _1236;
    assign _1043 = _444[399:288];
    assign _1047 = _1043[23:16];
    assign _1048 = _1047[7:7];
    assign _1050 = _1048 ? _488 : _1236;
    assign _1054 = _1050 < _1053;
    assign _1055 = _1054 ? _1053 : _1050;
    assign _1064 = _1055 < _1063;
    assign _1065 = _1064 ? _1063 : _1055;
    assign _1084 = _1065 < _1083;
    assign _1085 = _1084 ? _1083 : _1065;
    always @(posedge _353) begin
        if (_351)
            f_adjage2 <= _1236;
        else
            f_adjage2 <= _1085;
    end
    assign _934 = _904[0:0];
    assign _936 = _934 ? _678 : _1236;
    assign _931 = _904[1:1];
    assign _933 = _931 ? _652 : _1236;
    assign _937 = _933 < _936;
    assign _938 = _937 ? _936 : _933;
    assign _926 = _904[2:2];
    assign _928 = _926 ? _624 : _1236;
    assign _923 = _904[3:3];
    assign _925 = _923 ? _598 : _1236;
    assign _929 = _925 < _928;
    assign _930 = _929 ? _928 : _925;
    assign _939 = _930 < _938;
    assign _940 = _939 ? _938 : _930;
    assign _916 = _904[4:4];
    assign _918 = _916 ? _568 : _1236;
    assign _913 = _904[5:5];
    assign _915 = _913 ? _542 : _1236;
    assign _919 = _915 < _918;
    assign _920 = _919 ? _918 : _915;
    assign _908 = _904[6:6];
    assign _910 = _908 ? _514 : _1236;
    assign _900 = _444[287:176];
    assign _904 = _900[23:16];
    assign _905 = _904[7:7];
    assign _907 = _905 ? _488 : _1236;
    assign _911 = _907 < _910;
    assign _912 = _911 ? _910 : _907;
    assign _921 = _912 < _920;
    assign _922 = _921 ? _920 : _912;
    assign _941 = _922 < _940;
    assign _942 = _941 ? _940 : _922;
    always @(posedge _353) begin
        if (_351)
            f_adjage1 <= _1236;
        else
            f_adjage1 <= _942;
    end
    assign _676 = { _2492,
                    f_tick };
    assign _673 = f_tage0 + _3507;
    assign _6655 = _360 == _1441;
    assign _6657 = _6655 ? _1236 : f_tage0;
    assign _6654 = _360 == _1440;
    assign _6658 = _6654 ? _677 : _6657;
    assign _299 = _6658;
    always @(posedge _353) begin
        if (_351)
            f_tage0 <= _1236;
        else
            f_tage0 <= _299;
    end
    assign _668 = f_tage0 == _3543;
    assign _669 = ~ _668;
    assign _663 = f_changed[0:0];
    assign _670 = _663 & _669;
    assign _671 = _670 & f_tick;
    assign _674 = _671 ? _673 : f_tage0;
    assign _660 = f_changed[0:0];
    assign _661 = ~ _660;
    assign _659 = f_chg_now[0:0];
    assign _662 = _659 & _661;
    assign _677 = _662 ? _676 : _674;
    assign _656 = f_changed_all[0:0];
    assign _657 = f_in_fetch & _656;
    assign _678 = _657 ? _677 : _1236;
    assign _654 = _449[0:0];
    assign _679 = _654 ? _678 : _1236;
    assign _650 = { _2492,
                    f_tick };
    assign _647 = f_tage1 + _3507;
    assign _6660 = _360 == _1441;
    assign _6662 = _6660 ? _1236 : f_tage1;
    assign _6659 = _360 == _1440;
    assign _6663 = _6659 ? _651 : _6662;
    assign _300 = _6663;
    always @(posedge _353) begin
        if (_351)
            f_tage1 <= _1236;
        else
            f_tage1 <= _300;
    end
    assign _642 = f_tage1 == _3543;
    assign _643 = ~ _642;
    assign _637 = f_changed[1:1];
    assign _644 = _637 & _643;
    assign _645 = _644 & f_tick;
    assign _648 = _645 ? _647 : f_tage1;
    assign _634 = f_changed[1:1];
    assign _635 = ~ _634;
    assign _633 = f_chg_now[1:1];
    assign _636 = _633 & _635;
    assign _651 = _636 ? _650 : _648;
    assign _630 = f_changed_all[1:1];
    assign _631 = f_in_fetch & _630;
    assign _652 = _631 ? _651 : _1236;
    assign _628 = _449[1:1];
    assign _653 = _628 ? _652 : _1236;
    assign _680 = _653 < _679;
    assign _681 = _680 ? _679 : _653;
    assign _622 = { _2492,
                    f_tick };
    assign _619 = f_tage2 + _3507;
    assign _6665 = _360 == _1441;
    assign _6667 = _6665 ? _1236 : f_tage2;
    assign _6664 = _360 == _1440;
    assign _6668 = _6664 ? _623 : _6667;
    assign _301 = _6668;
    always @(posedge _353) begin
        if (_351)
            f_tage2 <= _1236;
        else
            f_tage2 <= _301;
    end
    assign _614 = f_tage2 == _3543;
    assign _615 = ~ _614;
    assign _609 = f_changed[2:2];
    assign _616 = _609 & _615;
    assign _617 = _616 & f_tick;
    assign _620 = _617 ? _619 : f_tage2;
    assign _606 = f_changed[2:2];
    assign _607 = ~ _606;
    assign _605 = f_chg_now[2:2];
    assign _608 = _605 & _607;
    assign _623 = _608 ? _622 : _620;
    assign _602 = f_changed_all[2:2];
    assign _603 = f_in_fetch & _602;
    assign _624 = _603 ? _623 : _1236;
    assign _600 = _449[2:2];
    assign _625 = _600 ? _624 : _1236;
    assign _596 = { _2492,
                    f_tick };
    assign _593 = f_tage3 + _3507;
    assign _6670 = _360 == _1441;
    assign _6672 = _6670 ? _1236 : f_tage3;
    assign _6669 = _360 == _1440;
    assign _6673 = _6669 ? _597 : _6672;
    assign _302 = _6673;
    always @(posedge _353) begin
        if (_351)
            f_tage3 <= _1236;
        else
            f_tage3 <= _302;
    end
    assign _588 = f_tage3 == _3543;
    assign _589 = ~ _588;
    assign _583 = f_changed[3:3];
    assign _590 = _583 & _589;
    assign _591 = _590 & f_tick;
    assign _594 = _591 ? _593 : f_tage3;
    assign _580 = f_changed[3:3];
    assign _581 = ~ _580;
    assign _579 = f_chg_now[3:3];
    assign _582 = _579 & _581;
    assign _597 = _582 ? _596 : _594;
    assign _576 = f_changed_all[3:3];
    assign _577 = f_in_fetch & _576;
    assign _598 = _577 ? _597 : _1236;
    assign _574 = _449[3:3];
    assign _599 = _574 ? _598 : _1236;
    assign _626 = _599 < _625;
    assign _627 = _626 ? _625 : _599;
    assign _682 = _627 < _681;
    assign _683 = _682 ? _681 : _627;
    assign _566 = { _2492,
                    f_tick };
    assign _563 = f_tage4 + _3507;
    assign _6675 = _360 == _1441;
    assign _6677 = _6675 ? _1236 : f_tage4;
    assign _6674 = _360 == _1440;
    assign _6678 = _6674 ? _567 : _6677;
    assign _303 = _6678;
    always @(posedge _353) begin
        if (_351)
            f_tage4 <= _1236;
        else
            f_tage4 <= _303;
    end
    assign _558 = f_tage4 == _3543;
    assign _559 = ~ _558;
    assign _553 = f_changed[4:4];
    assign _560 = _553 & _559;
    assign _561 = _560 & f_tick;
    assign _564 = _561 ? _563 : f_tage4;
    assign _550 = f_changed[4:4];
    assign _551 = ~ _550;
    assign _549 = f_chg_now[4:4];
    assign _552 = _549 & _551;
    assign _567 = _552 ? _566 : _564;
    assign _546 = f_changed_all[4:4];
    assign _547 = f_in_fetch & _546;
    assign _568 = _547 ? _567 : _1236;
    assign _544 = _449[4:4];
    assign _569 = _544 ? _568 : _1236;
    assign _540 = { _2492,
                    f_tick };
    assign _537 = f_tage5 + _3507;
    assign _6680 = _360 == _1441;
    assign _6682 = _6680 ? _1236 : f_tage5;
    assign _6679 = _360 == _1440;
    assign _6683 = _6679 ? _541 : _6682;
    assign _304 = _6683;
    always @(posedge _353) begin
        if (_351)
            f_tage5 <= _1236;
        else
            f_tage5 <= _304;
    end
    assign _532 = f_tage5 == _3543;
    assign _533 = ~ _532;
    assign _527 = f_changed[5:5];
    assign _534 = _527 & _533;
    assign _535 = _534 & f_tick;
    assign _538 = _535 ? _537 : f_tage5;
    assign _524 = f_changed[5:5];
    assign _525 = ~ _524;
    assign _523 = f_chg_now[5:5];
    assign _526 = _523 & _525;
    assign _541 = _526 ? _540 : _538;
    assign _520 = f_changed_all[5:5];
    assign _521 = f_in_fetch & _520;
    assign _542 = _521 ? _541 : _1236;
    assign _518 = _449[5:5];
    assign _543 = _518 ? _542 : _1236;
    assign _570 = _543 < _569;
    assign _571 = _570 ? _569 : _543;
    assign _512 = { _2492,
                    f_tick };
    assign _509 = f_tage6 + _3507;
    assign _6685 = _360 == _1441;
    assign _6687 = _6685 ? _1236 : f_tage6;
    assign _6684 = _360 == _1440;
    assign _6688 = _6684 ? _513 : _6687;
    assign _305 = _6688;
    always @(posedge _353) begin
        if (_351)
            f_tage6 <= _1236;
        else
            f_tage6 <= _305;
    end
    assign _504 = f_tage6 == _3543;
    assign _505 = ~ _504;
    assign _499 = f_changed[6:6];
    assign _506 = _499 & _505;
    assign _507 = _506 & f_tick;
    assign _510 = _507 ? _509 : f_tage6;
    assign _496 = f_changed[6:6];
    assign _497 = ~ _496;
    assign _495 = f_chg_now[6:6];
    assign _498 = _495 & _497;
    assign _513 = _498 ? _512 : _510;
    assign _492 = f_changed_all[6:6];
    assign _493 = f_in_fetch & _492;
    assign _514 = _493 ? _513 : _1236;
    assign _490 = _449[6:6];
    assign _515 = _490 ? _514 : _1236;
    assign _486 = { _2492,
                    f_tick };
    assign _483 = f_tage7 + _3507;
    assign _6690 = _360 == _1441;
    assign _6692 = _6690 ? _1236 : f_tage7;
    assign _6689 = _360 == _1440;
    assign _6693 = _6689 ? _487 : _6692;
    assign _306 = _6693;
    always @(posedge _353) begin
        if (_351)
            f_tage7 <= _1236;
        else
            f_tage7 <= _306;
    end
    assign _464 = f_tage7 == _3543;
    assign _465 = ~ _464;
    assign _459 = f_changed[7:7];
    assign _466 = _459 & _465;
    assign _481 = _466 & f_tick;
    assign _484 = _481 ? _483 : f_tage7;
    assign _456 = f_changed[7:7];
    assign _457 = ~ _456;
    assign _455 = f_chg_now[7:7];
    assign _458 = _455 & _457;
    assign _487 = _458 ? _486 : _484;
    assign _452 = f_changed_all[7:7];
    assign _453 = f_in_fetch & _452;
    assign _488 = _453 ? _487 : _1236;
    assign _6696 = f_beat == _3507;
    assign _6697 = _6696 ? _326 : _374;
    assign _6694 = _360 == _1440;
    assign _6698 = _6694 ? _6697 : _374;
    assign _307 = _6698;
    always @(posedge _353) begin
        if (_351)
            _374 <= _1515;
        else
            _374 <= _307;
    end
    assign _441 = f_beat == _3507;
    assign _442 = f_in_fetch & _441;
    assign _443 = _442 ? _326 : _374;
    assign _6701 = f_beat == _3513;
    assign _6702 = _6701 ? _326 : _371;
    assign _6699 = _360 == _1440;
    assign _6703 = _6699 ? _6702 : _371;
    assign _308 = _6703;
    always @(posedge _353) begin
        if (_351)
            _371 <= _1515;
        else
            _371 <= _308;
    end
    assign _437 = f_beat == _3513;
    assign _438 = f_in_fetch & _437;
    assign _439 = _438 ? _326 : _371;
    assign _6706 = f_beat == _3519;
    assign _6707 = _6706 ? _326 : _368;
    assign _6704 = _360 == _1440;
    assign _6708 = _6704 ? _6707 : _368;
    assign _309 = _6708;
    always @(posedge _353) begin
        if (_351)
            _368 <= _1515;
        else
            _368 <= _309;
    end
    assign _433 = f_beat == _3519;
    assign _434 = f_in_fetch & _433;
    assign _435 = _434 ? _326 : _368;
    assign _429 = f_beat == _3525;
    assign _430 = f_in_fetch & _429;
    assign _431 = _430 ? _326 : _365;
    assign _444 = { _431,
                    _435,
                    _439,
                    _443 };
    assign _445 = _444[175:64];
    assign _449 = _445[23:16];
    assign _450 = _449[7:7];
    assign _489 = _450 ? _488 : _1236;
    assign _516 = _489 < _515;
    assign _517 = _516 ? _515 : _489;
    assign _572 = _517 < _571;
    assign _573 = _572 ? _571 : _517;
    assign _684 = _573 < _683;
    assign _685 = _684 ? _683 : _573;
    always @(posedge _353) begin
        if (_351)
            f_adjage0 <= _1236;
        else
            f_adjage0 <= _685;
    end
    always @* begin
        case (f_winner)
        0:
            _6647 <= f_adjage0;
        1:
            _6647 <= f_adjage1;
        2:
            _6647 <= f_adjage2;
        default:
            _6647 <= f_adjage3;
        endcase
    end
    assign _6649 = f_entry_now ? _1236 : _6647;
    assign _6723 = { _1243,
                     _6649 };
    assign _6720 = _414 + _6740;
    assign _6716 = _414 == _1225;
    assign _6717 = ~ _6716;
    assign _478 = 9'b111111111;
    assign _479 = _471 == _478;
    assign _476 = 6'b111111;
    assign _475 = _471[5:0];
    assign _477 = _475 == _476;
    assign _6709 = 9'b000000001;
    assign _6710 = _471 + _6709;
    assign _6712 = _2484 ? _4723 : _6710;
    assign _310 = _6712;
    always @(posedge _353) begin
        if (_351)
            _471 <= _4723;
        else
            _471 <= _310;
    end
    assign _472 = _471[2:0];
    assign _474 = _472 == _3543;
    assign _468 = _467[63:62];
    always @* begin
        case (_468)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _474;
        2:
            f_tick <= _477;
        default:
            f_tick <= _479;
        endcase
    end
    assign _6718 = f_tick & _6717;
    assign _6721 = _6718 ? _6720 : _414;
    assign _6713 = f_a_rst[1:1];
    assign _6714 = f_act_en & _6713;
    assign _6724 = _6714 ? _6723 : _6721;
    assign _6726 = _2484 ? _1340 : _6724;
    assign _311 = _6726;
    always @(posedge _353) begin
        if (_351)
            _414 <= _1340;
        else
            _414 <= _311;
    end
    assign _895 = _851[25:24];
    always @* begin
        case (_895)
        0:
            _896 <= f_clk0;
        1:
            _896 <= _414;
        2:
            _896 <= _417;
        default:
            _896 <= _417;
        endcase
    end
    assign _898 = _896 == _1225;
    assign _966 = _898 ? _965 : _962;
    always @(posedge _353) begin
        if (_351)
            _399 <= _1449;
        else
            _399 <= _383;
    end
    assign f_chg_now = _383 ^ _399;
    assign _6728 = _360 == _1441;
    assign _6730 = _6728 ? _1449 : f_changed;
    assign _6727 = _360 == _1440;
    assign _6731 = _6727 ? f_changed_all : _6730;
    assign _6733 = _2484 ? _1449 : _6731;
    assign _312 = _6733;
    always @(posedge _353) begin
        if (_351)
            f_changed <= _1449;
        else
            f_changed <= _312;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _889 = f_changed_all & f_chgmask1;
    assign _891 = _889 == _1449;
    assign _892 = ~ _891;
    assign f_chgmask1 = _851[23:16];
    assign _888 = f_chgmask1 == _1449;
    assign _893 = _888 | _892;
    assign _882 = _851[7:0];
    assign _880 = _851[15:8];
    assign _314 = pins_in;
    always @(posedge _353) begin
        if (_351)
            _380 <= _1449;
        else
            _380 <= _314;
    end
    always @(posedge _353) begin
        if (_351)
            _383 <= _1449;
        else
            _383 <= _380;
    end
    assign _881 = _383 ^ _880;
    assign _883 = _881 & _882;
    assign _885 = _883 == _1449;
    assign _851 = _375[287:176];
    assign f_valid1 = _851[111:111];
    assign _886 = f_valid1 & _885;
    assign _894 = _886 & _893;
    assign _967 = _894 & _966;
    assign _977 = _967 & _976;
    assign _1016 = _977 & _1015;
    assign _1017 = f_in_eval & _1016;
    assign _1021 = _1017 & _1020;
    assign f_fire1 = _1021 & _878;
    assign _1170 = f_fire1 ? _1440 : _1168;
    assign f_winner = f_fire0 ? _2492 : _1170;
    always @* begin
        case (f_winner)
        0:
            _6634 <= _6630;
        1:
            _6634 <= _6631;
        2:
            _6634 <= _6632;
        default:
            _6634 <= _6633;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6635 : _6634;
    assign _6734 = f_a_rst[0:0];
    assign _2489 = f_beat == _3525;
    assign f_in_fetch = _360 == _1440;
    assign f_entry_now = f_in_fetch & _2489;
    assign f_act_en = f_entry_now | _1357;
    assign _6735 = f_act_en & _6734;
    assign _6745 = _6735 ? _6744 : _6742;
    assign _6747 = _2484 ? _1340 : _6745;
    assign _315 = _6747;
    always @(posedge _353) begin
        if (_351)
            f_clk0 <= _1340;
        else
            f_clk0 <= _315;
    end
    assign _2700 = _467[33:32];
    always @* begin
        case (_2700)
        0:
            _2701 <= f_clk0;
        1:
            _2701 <= _414;
        2:
            _2701 <= _417;
        default:
            _2701 <= _417;
        endcase
    end
    assign _2699 = _467[49:34];
    assign _2702 = _2699 < _2701;
    assign _467 = _375[63:0];
    assign _2697 = _467[31:31];
    assign _2695 = ~ _1357;
    assign _2696 = f_in_eval & _2695;
    assign _2698 = _2696 & _2697;
    assign _2703 = _2698 & _2702;
    assign _2708 = _2703 & _2707;
    assign _2730 = _2708 | f_unexp_now;
    assign f_viol_now = _2730 | f_amb_now;
    assign _6753 = f_viol_now ? _6752 : f_beat;
    assign _6756 = _1357 ? _6755 : _6753;
    assign _6749 = _360 == _1441;
    assign _6757 = _6749 ? _6756 : f_beat;
    assign _6748 = _360 == _1440;
    assign _6760 = _6748 ? _6759 : _6757;
    assign _6762 = _2484 ? _1236 : _6760;
    assign _316 = _6762;
    always @(posedge _353) begin
        if (_351)
            f_beat <= _1236;
        else
            f_beat <= _316;
    end
    assign _6765 = f_beat == _3525;
    assign _6766 = _6765 ? _326 : _365;
    assign _6763 = _360 == _1440;
    assign _6767 = _6763 ? _6766 : _365;
    assign _317 = _6767;
    always @(posedge _353) begin
        if (_351)
            _365 <= _1515;
        else
            _365 <= _317;
    end
    assign _375 = { _365,
                    _368,
                    _371,
                    _374 };
    assign _376 = _375[175:64];
    assign f_valid0 = _376[111:111];
    assign _390 = f_valid0 & _389;
    assign _407 = _390 & _406;
    assign _710 = _407 & _709;
    assign _789 = _710 & _788;
    assign _836 = _789 & _835;
    assign f_in_eval = _360 == _1441;
    assign _837 = f_in_eval & _836;
    assign _846 = _837 & _845;
    assign f_fire0 = _846 & _878;
    assign _1256 = f_fire0 | f_fire1;
    assign _1257 = _1256 | f_fire2;
    assign _1357 = _1257 | f_fire3;
    assign _7031 = _1357 ? _7030 : _7028;
    assign _7016 = _360 == _1499;
    assign _7018 = _7016 ? _2492 : _360;
    assign _7014 = _360 == _1441;
    assign _7032 = _7014 ? _7031 : _7018;
    assign _7013 = _360 == _1440;
    assign _7035 = _7013 ? _7034 : _7032;
    assign _6770 = _1427[1:1];
    assign _6769 = _3713 == _2367;
    assign _6771 = _6769 ? _6770 : _1228;
    assign _6772 = _3711 ? _6771 : _1228;
    assign _318 = _6772;
    always @(posedge _353) begin
        if (_351)
            _2487 <= _1228;
        else
            _2487 <= _318;
    end
    assign _7037 = _2487 ? _2492 : _7035;
    assign _6775 = _1427[5:0];
    assign _6774 = _3713 == _2352;
    assign _6776 = _6774 ? _6775 : _2480;
    assign _6777 = _3711 ? _6776 : _2480;
    assign _319 = _6777;
    always @(posedge _353) begin
        if (_351)
            _2480 <= _2736;
        else
            _2480 <= _319;
    end
    assign _2481 = { gnd,
                     _2480 };
    assign _2482 = _2481 < _1539;
    assign _6780 = _1427[5:0];
    assign _6779 = _3713 == _2357;
    assign _6781 = _6779 ? _6780 : _2475;
    assign _6782 = _3711 ? _6781 : _2475;
    assign _320 = _6782;
    always @(posedge _353) begin
        if (_351)
            _2475 <= _2736;
        else
            _2475 <= _320;
    end
    assign gnd = 1'b0;
    assign _2476 = { gnd,
                     _2475 };
    assign _2477 = _2476 < _1539;
    assign _2483 = _2477 & _2482;
    assign _6789 = _6788 ? _1427 : _6785;
    assign _6790 = _3800 ? _6789 : _6785;
    assign _321 = _6790;
    always @(posedge _353) begin
        if (_351)
            _6785 <= _1449;
        else
            _6785 <= _321;
    end
    assign _6797 = _6796 ? _1427 : _6793;
    assign _6798 = _3800 ? _6797 : _6793;
    assign _322 = _6798;
    always @(posedge _353) begin
        if (_351)
            _6793 <= _1449;
        else
            _6793 <= _322;
    end
    assign _6805 = _6804 ? _1427 : _6801;
    assign _6806 = _3800 ? _6805 : _6801;
    assign _323 = _6806;
    always @(posedge _353) begin
        if (_351)
            _6801 <= _1449;
        else
            _6801 <= _323;
    end
    assign _6813 = _6812 ? _1427 : _6809;
    assign _6814 = _3800 ? _6813 : _6809;
    assign _324 = _6814;
    always @(posedge _353) begin
        if (_351)
            _6809 <= _1449;
        else
            _6809 <= _324;
    end
    assign _7002 = { _6809,
                     _6801,
                     _6793,
                     _6785 };
    assign _7000 = 32'b11111111111111111111111111111111;
    assign _6929 = 32'b11101101101110001000001100100000;
    assign _6927 = _6921[31:1];
    assign _6928 = { _1228,
                     _6927 };
    assign _6930 = _6928 ^ _6929;
    assign _6924 = _6921[31:1];
    assign _6925 = { _1228,
                     _6924 };
    assign _6917 = _6911[31:1];
    assign _6918 = { _1228,
                     _6917 };
    assign _6920 = _6918 ^ _6929;
    assign _6914 = _6911[31:1];
    assign _6915 = { _1228,
                     _6914 };
    assign _6907 = _6901[31:1];
    assign _6908 = { _1228,
                     _6907 };
    assign _6910 = _6908 ^ _6929;
    assign _6904 = _6901[31:1];
    assign _6905 = { _1228,
                     _6904 };
    assign _6897 = _6891[31:1];
    assign _6898 = { _1228,
                     _6897 };
    assign _6900 = _6898 ^ _6929;
    assign _6894 = _6891[31:1];
    assign _6895 = { _1228,
                     _6894 };
    assign _6887 = _6881[31:1];
    assign _6888 = { _1228,
                     _6887 };
    assign _6890 = _6888 ^ _6929;
    assign _6884 = _6881[31:1];
    assign _6885 = { _1228,
                     _6884 };
    assign _6877 = _6871[31:1];
    assign _6878 = { _1228,
                     _6877 };
    assign _6880 = _6878 ^ _6929;
    assign _6874 = _6871[31:1];
    assign _6875 = { _1228,
                     _6874 };
    assign _6867 = _6861[31:1];
    assign _6868 = { _1228,
                     _6867 };
    assign _6870 = _6868 ^ _6929;
    assign _6864 = _6861[31:1];
    assign _6865 = { _1228,
                     _6864 };
    assign _6857 = _6851[31:1];
    assign _6858 = { _1228,
                     _6857 };
    assign _6860 = _6858 ^ _6929;
    assign _6854 = _6851[31:1];
    assign _6855 = { _1228,
                     _6854 };
    assign _6848 = _326[127:120];
    assign _6847 = _326[119:112];
    assign _6846 = _326[111:104];
    assign _6845 = _326[103:96];
    assign _6844 = _326[95:88];
    assign _6843 = _326[87:80];
    assign _6842 = _326[79:72];
    assign _6841 = _326[71:64];
    assign _6840 = _326[63:56];
    assign _6839 = _326[55:48];
    assign _6838 = _326[47:40];
    assign _6837 = _326[39:32];
    assign _6836 = _326[31:24];
    assign _6835 = _326[23:16];
    assign _6834 = _326[15:8];
    assign _326 = ram_rec_rdata;
    assign _6833 = _326[7:0];
    assign _6830 = 13'b0000000000001;
    assign _6831 = f_sw_cnt - _6830;
    assign _6832 = _6831[3:0];
    always @* begin
        case (_6832)
        0:
            _6849 <= _6833;
        1:
            _6849 <= _6834;
        2:
            _6849 <= _6835;
        3:
            _6849 <= _6836;
        4:
            _6849 <= _6837;
        5:
            _6849 <= _6838;
        6:
            _6849 <= _6839;
        7:
            _6849 <= _6840;
        8:
            _6849 <= _6841;
        9:
            _6849 <= _6842;
        10:
            _6849 <= _6843;
        11:
            _6849 <= _6844;
        12:
            _6849 <= _6845;
        13:
            _6849 <= _6846;
        14:
            _6849 <= _6847;
        default:
            _6849 <= _6848;
        endcase
    end
    assign _6850 = { _3937,
                     _6849 };
    assign _6827 = f_sw_cnt == _1243;
    assign _6828 = ~ _6827;
    assign _6932 = _6828 ? _6931 : _6825;
    assign _6825 = _6820 ? _7000 : _6823;
    assign _6933 = f_sweeping ? _6932 : _6825;
    assign _327 = _6933;
    always @(posedge _353) begin
        if (_351)
            _6823 <= _7000;
        else
            _6823 <= _327;
    end
    assign _6851 = _6823 ^ _6850;
    assign _6852 = _6851[0:0];
    assign _6861 = _6852 ? _6860 : _6855;
    assign _6862 = _6861[0:0];
    assign _6871 = _6862 ? _6870 : _6865;
    assign _6872 = _6871[0:0];
    assign _6881 = _6872 ? _6880 : _6875;
    assign _6882 = _6881[0:0];
    assign _6891 = _6882 ? _6890 : _6885;
    assign _6892 = _6891[0:0];
    assign _6901 = _6892 ? _6900 : _6895;
    assign _6902 = _6901[0:0];
    assign _6911 = _6902 ? _6910 : _6905;
    assign _6912 = _6911[0:0];
    assign _6921 = _6912 ? _6920 : _6915;
    assign _6922 = _6921[0:0];
    assign _6931 = _6922 ? _6930 : _6925;
    assign _7001 = _6931 ^ _7000;
    assign f_sw_match = _7001 == _7002;
    assign _7004 = f_sw_last ? f_sw_match : _6999;
    assign _7006 = _6987 ? _1228 : _7004;
    assign _1884 = ~ f_sweeping;
    assign _1883 = _1882 & _1477;
    assign f_store_we = _1883 & _1884;
    assign _6994 = f_store_we | _6984;
    assign _6995 = _6994 | f_spec_we;
    assign _6997 = _6995 ? _1228 : f_image_valid;
    assign _6999 = _6820 ? _1228 : _6997;
    assign _1538 = 7'b1000000;
    assign _6946 = _1538 < _6936;
    assign _6940 = _1427[6:0];
    assign _6941 = _6939 ? _6940 : _6936;
    assign _6942 = _3800 ? _6941 : _6936;
    assign _328 = _6942;
    always @(posedge _353) begin
        if (_351)
            _6936 <= _1436;
        else
            _6936 <= _328;
    end
    assign _6944 = _6936 == _1436;
    assign _6947 = _6944 | _6946;
    assign _6949 = _6947 ? _1538 : _6936;
    assign _6950 = f_spec_we ? _6949 : _1539;
    assign _329 = _6950;
    always @(posedge _353) begin
        if (_351)
            _1539 <= _1538;
        else
            _1539 <= _329;
    end
    assign _1541 = { _1539,
                     _2736 };
    assign _6954 = f_sw_cnt + _6830;
    assign _6952 = _6820 ? _1243 : f_sw_cnt;
    assign _6955 = f_sweeping ? _6954 : _6952;
    assign _330 = _6955;
    always @(posedge _353) begin
        if (_351)
            f_sw_cnt <= _1243;
        else
            f_sw_cnt <= _330;
    end
    assign f_sw_last = f_sw_cnt == _1541;
    assign _6990 = f_sw_last ? _1228 : _6980;
    assign _6937 = _1497[3:0];
    assign _6939 = _6937 == _2297;
    assign _6958 = _6939 ? _3789 : _1228;
    assign _6959 = _3800 ? _6958 : _1228;
    assign _331 = _6959;
    always @(posedge _353) begin
        if (_351)
            _3957 <= _1228;
        else
            _3957 <= _331;
    end
    assign f_spec_we = _3957 & _1477;
    assign _6786 = _1497[3:0];
    assign _6788 = _6786 == _2327;
    assign _6962 = _6788 ? _3789 : _1228;
    assign _6794 = _1497[3:0];
    assign _6796 = _6794 == _2322;
    assign _6964 = _6796 ? _3789 : _6962;
    assign _6802 = _1497[3:0];
    assign _6804 = _6802 == _2317;
    assign _6966 = _6804 ? _3789 : _6964;
    assign _6810 = _1497[3:0];
    assign _6812 = _6810 == _2312;
    assign _6968 = _6812 ? _3789 : _6966;
    assign _3799 = _1497[4:4];
    assign _3796 = _1497[5:5];
    assign _3797 = ~ _3796;
    assign _3794 = _1411 == _1236;
    assign _3795 = _1410 & _3794;
    assign _3798 = _3795 & _3797;
    assign _3800 = _3798 & _3799;
    assign _6969 = _3800 ? _6968 : _1228;
    assign _332 = _6969;
    always @(posedge _353) begin
        if (_351)
            _6984 <= _1228;
        else
            _6984 <= _332;
    end
    assign _2443 = _1497[3:0];
    assign _2445 = _2443 == _2291;
    assign _6972 = _2445 ? _3789 : _1228;
    assign _1512 = _1411 == _3507;
    assign _1513 = _1410 & _1512;
    assign _6973 = _1513 ? _6972 : _1228;
    assign _333 = _6973;
    always @(posedge _353) begin
        if (_351)
            _1882 <= _1228;
        else
            _1882 <= _333;
    end
    assign _6981 = _2468 | _1882;
    assign _6985 = _6981 | _6984;
    assign _6986 = _6985 | f_spec_we;
    assign _6987 = f_sweeping & _6986;
    assign _6992 = _6987 ? _1228 : _6990;
    assign _6819 = ~ f_sweeping;
    assign _6976 = _1427[4:4];
    assign _6975 = _3713 == _2367;
    assign _6977 = _6975 ? _6976 : _1228;
    assign _6978 = _3711 ? _6977 : _1228;
    assign _334 = _6978;
    always @(posedge _353) begin
        if (_351)
            _6817 <= _1228;
        else
            _6817 <= _334;
    end
    assign _6818 = _6817 & _1477;
    assign _6820 = _6818 & _6819;
    assign _6980 = _6820 ? _3789 : f_sweeping;
    assign _6993 = f_sweeping ? _6992 : _6980;
    assign _335 = _6993;
    always @(posedge _353) begin
        if (_351)
            f_sweeping <= _1228;
        else
            f_sweeping <= _335;
    end
    assign _7007 = f_sweeping ? _7006 : _6999;
    assign _336 = _7007;
    always @(posedge _353) begin
        if (_351)
            f_image_valid <= _1228;
        else
            f_image_valid <= _336;
    end
    assign _7010 = _1427[0:0];
    assign _3713 = _1497[3:0];
    assign _7009 = _3713 == _2367;
    assign _7011 = _7009 ? _7010 : _1228;
    assign _3709 = _1497[4:4];
    assign _3710 = ~ _3709;
    assign _3706 = _1497[5:5];
    assign _3707 = ~ _3706;
    assign _3704 = _1411 == _1236;
    assign _1409 = ~ _1408;
    assign _1404 = _1398 & _1403;
    assign _1410 = _1404 & _1409;
    assign _3705 = _1410 & _3704;
    assign _3708 = _3705 & _3707;
    assign _3711 = _3708 & _3710;
    assign _7012 = _3711 ? _7011 : _1228;
    assign _337 = _7012;
    always @(posedge _353) begin
        if (_351)
            _2468 <= _1228;
        else
            _2468 <= _337;
    end
    assign _2472 = _2468 & f_image_valid;
    assign _2484 = _2472 & _2483;
    assign _7039 = _2484 ? _1440 : _7037;
    assign _338 = _7039;
    always @(posedge _353) begin
        if (_351)
            _360 <= _2492;
        else
            _360 <= _338;
    end
    assign _1477 = _360 == _2492;
    assign _2690 = ~ _1477;
    assign _339 = _2690;
    assign _7103 = { _339,
                     _121,
                     _119,
                     _111,
                     _7101,
                     _7102,
                     _108,
                     _107 };
    assign _7100 = _1497[3:0];
    always @* begin
        case (_7100)
        0:
            _7121 <= _7103;
        1:
            _7121 <= _7105;
        2:
            _7121 <= _7107;
        3:
            _7121 <= _7109;
        4:
            _7121 <= _2558;
        5:
            _7121 <= _756;
        6:
            _7121 <= _7110;
        7:
            _7121 <= _7112;
        8:
            _7121 <= _7113;
        9:
            _7121 <= _7114;
        10:
            _7121 <= _7115;
        11:
            _7121 <= _7116;
        12:
            _7121 <= _7117;
        13:
            _7121 <= _7118;
        14:
            _7121 <= _1449;
        default:
            _7121 <= _1449;
        endcase
    end
    assign _7099 = _1497[4:4];
    assign _7138 = _7099 ? _7137 : _7121;
    assign _7058 = _1497[15:3];
    assign _7060 = { _7058,
                     _1236 };
    assign _7057 = _1497 + _6740;
    assign _7052 = _1497[2:0];
    assign _7054 = _7052 == _3531;
    assign _7051 = _1411 == _3519;
    assign _7055 = _7051 & _7054;
    assign _7061 = _7055 ? _7060 : _7057;
    assign _7047 = _1497[15:8];
    assign _7048 = { _7047,
                     _1427 };
    assign _7044 = _1497[7:0];
    assign _7045 = { _1427,
                     _7044 };
    assign _7043 = _1401 == _1440;
    assign _7046 = _7043 ? _7045 : _1497;
    assign _7041 = _1401 == _1441;
    assign _7049 = _7041 ? _7048 : _7046;
    assign _7062 = _1403 ? _7061 : _7049;
    assign _7063 = _1398 ? _7062 : _1497;
    assign _340 = _7063;
    always @(posedge _353) begin
        if (_351)
            _1497 <= _1340;
        else
            _1497 <= _340;
    end
    assign _7098 = _1497[5:5];
    assign _7155 = _7098 ? _7154 : _7138;
    assign _1411 = _1407[2:0];
    always @* begin
        case (_1411)
        0:
            _7179 <= _7155;
        1:
            _7179 <= _1449;
        2:
            _7179 <= _7162;
        3:
            _7179 <= _7172;
        4:
            _7179 <= _1449;
        5:
            _7179 <= _7175;
        6:
            _7179 <= _1449;
        default:
            _7179 <= _7178;
        endcase
    end
    assign _342 = mosi;
    always @(posedge _353) begin
        if (_351)
            _1423 <= _1228;
        else
            _1423 <= _342;
    end
    always @(posedge _353) begin
        if (_351)
            _1426 <= _1228;
        else
            _1426 <= _1423;
    end
    assign _7064 = _1427[6:0];
    assign _7065 = _1392 ? _7064 : _1420;
    assign _343 = _7065;
    always @(posedge _353) begin
        if (_351)
            _1420 <= _1436;
        else
            _1420 <= _343;
    end
    assign _1427 = { _1420,
                     _1426 };
    assign _7071 = _1401 == _2492;
    assign _7072 = _7071 ? _1427 : _1407;
    assign _7073 = _1398 ? _7072 : _1407;
    assign _7075 = _7069 ? _1449 : _7073;
    assign _344 = _7075;
    always @(posedge _353) begin
        if (_351)
            _1407 <= _1449;
        else
            _1407 <= _344;
    end
    assign _1408 = _1407[7:7];
    assign _7080 = _1401 + _1440;
    assign _7077 = _1401 == _1499;
    assign _7078 = ~ _7077;
    assign _7081 = _7078 ? _7080 : _1401;
    assign _1397 = _1395 == _3543;
    assign _1398 = _1392 & _1397;
    assign _7082 = _1398 ? _7081 : _1401;
    assign _7084 = _7069 ? _2492 : _7082;
    assign _345 = _7084;
    always @(posedge _353) begin
        if (_351)
            _1401 <= _2492;
        else
            _1401 <= _345;
    end
    assign _1403 = _1401 == _1499;
    assign _7096 = _1403 & _1408;
    assign _7180 = _7096 ? _7179 : _1449;
    assign _7093 = _7092[6:0];
    assign _7095 = { _7093,
                     _1228 };
    assign _7086 = _1395 + _3507;
    assign _1391 = ~ _1390;
    assign _1387 = _1380 & _1386;
    assign _1392 = _1387 & _1391;
    assign _7087 = _1392 ? _7086 : _1395;
    assign _7089 = _7069 ? _1236 : _7087;
    assign _346 = _7089;
    always @(posedge _353) begin
        if (_351)
            _1395 <= _1236;
        else
            _1395 <= _346;
    end
    assign _3940 = _1395 == _1236;
    assign _7181 = _3940 ? _7180 : _7095;
    always @(posedge _353) begin
        if (_351)
            _1390 <= _1228;
        else
            _1390 <= _1386;
    end
    assign _348 = sck;
    always @(posedge _353) begin
        if (_351)
            _1383 <= _1228;
        else
            _1383 <= _348;
    end
    always @(posedge _353) begin
        if (_351)
            _1386 <= _1228;
        else
            _1386 <= _1383;
    end
    assign _3933 = ~ _1386;
    assign _3934 = _1380 & _3933;
    assign _3935 = _3934 & _1390;
    assign _7182 = _3935 ? _7181 : _7092;
    assign _7068 = ~ _1379;
    always @(posedge _353) begin
        if (_351)
            _7067 <= vdd;
        else
            _7067 <= _1379;
    end
    assign _7069 = _7067 & _7068;
    assign _7186 = _7069 ? _7185 : _7182;
    assign _349 = _7186;
    always @(posedge _353) begin
        if (_351)
            _7092 <= _1449;
        else
            _7092 <= _349;
    end
    assign _7187 = _7092[7:7];
    assign vdd = 1'b1;
    assign _351 = clear;
    assign _353 = clock;
    assign _355 = cs_n;
    always @(posedge _353) begin
        if (_351)
            _1377 <= vdd;
        else
            _1377 <= _355;
    end
    always @(posedge _353) begin
        if (_351)
            _1379 <= vdd;
        else
            _1379 <= _1377;
    end
    assign _1380 = ~ _1379;
    assign _7188 = _1380 & _7187;
    assign miso = _7188;
    assign irq = _2763;
    assign viol = _2734;
    assign entry = f_in_fetch;
    assign dbg = _2729;
    assign pins_out = _2677;
    assign pins_oe = _2651;
    assign ram_rec_addr = _2465;
    assign ram_rec_re = _2439;
    assign ram_rec_we = _2373;
    assign ram_rec_wdata = _2372;
    assign ram_cov_addr = _1510;
    assign ram_cov_re = _1491;
    assign ram_cov_we = _1488;
    assign ram_cov_wdata = _1472;

endmodule
