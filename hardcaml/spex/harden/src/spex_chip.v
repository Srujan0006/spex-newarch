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

    wire [11:0] _1377;
    wire _1374;
    wire _1375;
    wire [11:0] _1376;
    wire _1378;
    wire [11:0] _1379;
    wire [11:0] _1380;
    wire [11:0] _1366;
    wire [11:0] _1164;
    wire [11:0] _1161;
    wire [12:0] _1158;
    wire [9:0] _1155;
    wire [12:0] _1156;
    wire [12:0] _1157;
    wire [2:0] _1151;
    reg [2:0] _1131;
    wire [2:0] _1;
    reg [2:0] _1152;
    wire [12:0] _1153;
    wire [12:0] _1138;
    wire [12:0] _1137;
    wire [15:0] _1132;
    wire _1136;
    wire [12:0] _1139;
    wire [12:0] _2;
    reg [12:0] _1148;
    wire _1154;
    wire [12:0] _1159;
    wire [12:0] _1145;
    wire _1160;
    wire [11:0] _1163;
    wire _1143;
    wire [15:0] _1140;
    wire _1141;
    wire _3;
    reg _1144;
    wire [11:0] _1165;
    wire [11:0] _4;
    reg [11:0] _1367;
    wire [11:0] _1168;
    reg [1:0] _1134;
    reg [15:0] _1135;
    wire [15:0] _1166;
    wire _1167;
    wire [11:0] _1170;
    wire [11:0] _5;
    reg [11:0] _1364;
    wire _1368;
    wire _1369;
    wire [11:0] _1370;
    wire [11:0] _1361;
    wire _1371;
    wire [11:0] _1372;
    wire [7:0] _1359;
    wire _1360;
    wire [11:0] _1373;
    wire [7:0] _1357;
    wire [7:0] _1356;
    wire [1:0] _1351;
    wire [1:0] _1350;
    wire _1284;
    wire _1276;
    wire _1285;
    wire _6;
    reg _1349;
    wire [1:0] _1352;
    wire [6:0] _1346;
    wire [8:0] _1353;
    wire [7:0] _1344;
    wire [8:0] _1345;
    wire [8:0] _1354;
    wire _1355;
    wire [7:0] _1358;
    wire [31:0] _1381;
    wire [31:0] _1326;
    wire [23:0] _1338;
    wire [31:0] _1339;
    wire [31:0] _1340;
    wire [31:0] _7;
    reg [31:0] _1327;
    wire [31:0] _1382;
    wire _1398;
    wire _1396;
    wire _1391;
    wire _1389;
    wire _1388;
    wire _1390;
    wire _1392;
    wire f_host_cov_we;
    wire _1400;
    wire _1399;
    wire _1401;
    wire [7:0] _11;
    reg [7:0] _1419;
    wire [7:0] _1411;
    wire [7:0] _1412;
    wire [7:0] _1413;
    wire [7:0] _12;
    reg [7:0] _1404;
    wire [7:0] _1414;
    wire [7:0] _1415;
    wire [7:0] _1416;
    wire [7:0] _1420;
    wire [127:0] _1425;
    wire [119:0] _1427;
    wire [127:0] _1428;
    wire [127:0] _1429;
    wire [127:0] _14;
    reg [127:0] _1426;
    wire [7:0] _2323;
    wire [3:0] _2321;
    wire [3:0] _2320;
    wire _2322;
    wire [7:0] _2324;
    wire [7:0] _2318;
    wire [3:0] _2316;
    wire [3:0] _2315;
    wire _2317;
    wire [7:0] _2319;
    wire [7:0] _2313;
    wire [3:0] _2311;
    wire [3:0] _2310;
    wire _2312;
    wire [7:0] _2314;
    wire [7:0] _2308;
    wire [3:0] _2306;
    wire [3:0] _2305;
    wire _2307;
    wire [7:0] _2309;
    wire [7:0] _2303;
    wire [3:0] _2301;
    wire [3:0] _2300;
    wire _2302;
    wire [7:0] _2304;
    wire [7:0] _2298;
    wire [3:0] _2296;
    wire [3:0] _2295;
    wire _2297;
    wire [7:0] _2299;
    wire [7:0] _2293;
    wire [3:0] _2291;
    wire [3:0] _2290;
    wire _2292;
    wire [7:0] _2294;
    wire [7:0] _2288;
    wire [3:0] _2286;
    wire [3:0] _2285;
    wire _2287;
    wire [7:0] _2289;
    wire [7:0] _2283;
    wire [3:0] _2281;
    wire [3:0] _2280;
    wire _2282;
    wire [7:0] _2284;
    wire [7:0] _2278;
    wire [3:0] _2276;
    wire [3:0] _2275;
    wire _2277;
    wire [7:0] _2279;
    wire [7:0] _2273;
    wire [3:0] _2271;
    wire [3:0] _2270;
    wire _2272;
    wire [7:0] _2274;
    wire [7:0] _2268;
    wire [3:0] _2266;
    wire [3:0] _2265;
    wire _2267;
    wire [7:0] _2269;
    wire [7:0] _2263;
    wire [3:0] _2261;
    wire [3:0] _2260;
    wire _2262;
    wire [7:0] _2264;
    wire [7:0] _2258;
    wire [3:0] _2256;
    wire [3:0] _2255;
    wire _2257;
    wire [7:0] _2259;
    wire [7:0] _2253;
    wire [3:0] _2251;
    wire [3:0] _2250;
    wire _2252;
    wire [7:0] _2254;
    wire [7:0] _1436;
    wire [7:0] _15;
    reg [7:0] _1435;
    wire [7:0] _1463;
    wire [7:0] _16;
    reg [7:0] _1462;
    wire [7:0] _1859;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2233;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2248;
    wire [7:0] _2247;
    wire [3:0] _2245;
    wire [3:0] _2244;
    wire _2246;
    wire [7:0] _2249;
    wire [127:0] _2325;
    wire [127:0] _2326;
    wire _2327;
    wire _2381;
    wire _2392;
    wire _2328;
    wire _2393;
    wire [1:0] _2417;
    wire [7:0] _2418;
    wire [7:0] _2415;
    wire [7:0] _2400;
    wire [7:0] _2401;
    wire [7:0] _2402;
    wire [7:0] _22;
    reg [7:0] _2396;
    wire [7:0] _2410;
    wire [7:0] _2411;
    wire [7:0] _2416;
    wire [7:0] _2419;
    wire [7:0] _2603;
    wire [7:0] _2604;
    wire [7:0] _2467;
    wire [7:0] _2465;
    wire [7:0] _2464;
    wire [7:0] _2463;
    wire [7:0] _2462;
    reg [7:0] _2466;
    wire [7:0] _2468;
    wire [7:0] _2469;
    wire [7:0] _2460;
    wire [7:0] _2461;
    wire [7:0] _2470;
    wire [7:0] _2504;
    wire [7:0] _2505;
    wire [7:0] _2507;
    wire [7:0] _2509;
    wire [7:0] _24;
    reg [7:0] f_poe;
    wire [7:0] _2605;
    wire [7:0] _2630;
    wire _2600;
    wire _2599;
    wire _2597;
    wire _2598;
    wire _2596;
    wire _2595;
    wire _2594;
    wire [2:0] _2593;
    reg _2601;
    wire _2591;
    wire _2590;
    wire _2588;
    wire _2589;
    wire _2587;
    wire _2586;
    wire _2585;
    wire [2:0] _2584;
    reg _2592;
    wire _2582;
    wire _2581;
    wire _2579;
    wire _2580;
    wire _2578;
    wire _2577;
    wire _2576;
    wire [2:0] _2575;
    reg _2583;
    wire _2573;
    wire _2572;
    wire _2570;
    wire _2571;
    wire _2569;
    wire _2568;
    wire _2567;
    wire [2:0] _2566;
    reg _2574;
    wire _2564;
    wire _2563;
    wire _2561;
    wire _2562;
    wire _2560;
    wire _2559;
    wire _2558;
    wire [2:0] _2557;
    reg _2565;
    wire _2555;
    wire _2554;
    wire _2552;
    wire _2553;
    wire _2551;
    wire _2550;
    wire _2549;
    wire [2:0] _2548;
    reg _2556;
    wire _2546;
    wire _2545;
    wire _2543;
    wire _2544;
    wire _2542;
    wire _2541;
    wire _2540;
    wire [2:0] _2539;
    reg _2547;
    wire _2537;
    wire _2536;
    wire _2532;
    wire _2533;
    wire _2531;
    wire _2530;
    wire [2:0] _2622;
    wire _2619;
    wire [1:0] _2620;
    wire [3:0] _2621;
    wire [6:0] _2623;
    wire [7:0] _2624;
    wire [7:0] _2625;
    wire _2501;
    wire _2500;
    wire _2499;
    wire _2497;
    wire _2498;
    wire _2495;
    wire _2496;
    wire _2492;
    wire _2493;
    wire _2494;
    wire _2489;
    wire _2490;
    wire _2491;
    wire _2486;
    wire _2485;
    wire _2487;
    wire _2484;
    wire _2488;
    wire [7:0] _2502;
    wire _2471;
    wire _2477;
    wire [7:0] _2503;
    wire [7:0] _2617;
    wire [7:0] _2613;
    wire [7:0] _2611;
    wire [7:0] _2610;
    wire [7:0] _2609;
    wire [7:0] _2608;
    reg [7:0] _2612;
    wire [7:0] _2614;
    wire [7:0] _2615;
    wire [7:0] _2458;
    wire [7:0] _2456;
    wire [7:0] _2455;
    wire [7:0] _2454;
    wire [7:0] _2453;
    reg [7:0] _2457;
    wire [7:0] _2459;
    wire [7:0] _2606;
    wire [7:0] _2607;
    wire [7:0] _2616;
    wire [7:0] _2618;
    wire [7:0] _2626;
    wire [1:0] _2446;
    wire _2447;
    wire _2448;
    wire _2449;
    wire [7:0] _2627;
    wire [7:0] _2629;
    wire [7:0] _26;
    reg [7:0] f_pout;
    wire _2527;
    wire [23:0] _2522;
    wire [2:0] _2523;
    reg _2538;
    wire [7:0] _2602;
    wire [7:0] _2631;
    reg [1:0] _2675;
    wire [3:0] _2682;
    reg _2641;
    wire [3:0] _2648;
    reg [1:0] _2637;
    wire [1:0] _2634;
    wire [3:0] _2638;
    wire [3:0] _2633;
    wire [1:0] _2632;
    reg [3:0] _2683;
    reg _2688;
    wire _6912;
    wire _6911;
    wire [7:0] _6913;
    wire [7:0] _2744;
    wire [7:0] _32;
    reg [7:0] _2723;
    wire [7:0] _33;
    wire [7:0] _6906;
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
    wire _2907;
    wire _2908;
    reg [7:0] _2909;
    wire [4:0] _2900;
    wire _2901;
    wire _2902;
    reg [7:0] _2903;
    wire [4:0] _2894;
    wire _2895;
    wire _2896;
    reg [7:0] _2897;
    wire [4:0] _2888;
    wire _2889;
    wire _2890;
    reg [7:0] _2891;
    wire [4:0] _2882;
    wire _2883;
    wire _2884;
    reg [7:0] _2885;
    wire [4:0] _2876;
    wire _2877;
    wire _2878;
    reg [7:0] _2879;
    wire [4:0] _2870;
    wire _2871;
    wire _2872;
    reg [7:0] _2873;
    wire [4:0] _2864;
    wire _2865;
    wire _2866;
    reg [7:0] _2867;
    wire [4:0] _2858;
    wire _2859;
    wire _2860;
    reg [7:0] _2861;
    wire [4:0] _2852;
    wire _2853;
    wire _2854;
    reg [7:0] _2855;
    wire [4:0] _2846;
    wire _2847;
    wire _2848;
    reg [7:0] _2849;
    wire [4:0] _2840;
    wire _2841;
    wire _2842;
    reg [7:0] _2843;
    wire [4:0] _2834;
    wire _2835;
    wire _2836;
    reg [7:0] _2837;
    wire [4:0] _2828;
    wire _2829;
    wire _2830;
    reg [7:0] _2831;
    wire [4:0] _2822;
    wire _2823;
    wire _2824;
    reg [7:0] _2825;
    wire [4:0] _2816;
    wire _2817;
    wire _2818;
    reg [7:0] _2819;
    wire [4:0] _2810;
    wire _2811;
    wire _2812;
    reg [7:0] _2813;
    wire [4:0] _2804;
    wire _2805;
    wire _2806;
    reg [7:0] _2807;
    wire [4:0] _2798;
    wire _2799;
    wire _2800;
    reg [7:0] _2801;
    wire [4:0] _2792;
    wire _2793;
    wire _2794;
    reg [7:0] _2795;
    wire [4:0] _2786;
    wire _2787;
    wire _2788;
    reg [7:0] _2789;
    wire [4:0] _2780;
    wire _2781;
    wire _2782;
    reg [7:0] _2783;
    wire [4:0] _2774;
    wire _2775;
    wire _2776;
    reg [7:0] _2777;
    wire [4:0] _2768;
    wire [4:0] _2751;
    wire [4:0] _2752;
    wire [4:0] _34;
    reg [4:0] _2749;
    wire _2769;
    wire _2770;
    reg [7:0] _2771;
    wire [4:0] _2764;
    wire [4:0] _2765;
    wire [4:0] _35;
    reg [4:0] _2762;
    reg [7:0] _2958;
    wire [7:0] _36;
    wire [7:0] _6903;
    wire [7:0] _6897;
    wire [7:0] _6896;
    wire [7:0] _6895;
    wire [7:0] _6894;
    wire [7:0] _6893;
    wire [2:0] _3320;
    wire _3321;
    wire _3322;
    wire [47:0] _3319;
    reg [47:0] _3323;
    wire [2:0] _3314;
    wire _3315;
    wire _3316;
    reg [47:0] _3317;
    wire [2:0] _3308;
    wire _3309;
    wire _3310;
    reg [47:0] _3311;
    wire [2:0] _3302;
    wire _3303;
    wire _3304;
    reg [47:0] _3305;
    wire [2:0] _3296;
    wire _3297;
    wire _3298;
    reg [47:0] _3299;
    wire [2:0] _3290;
    wire _3291;
    wire _3292;
    reg [47:0] _3293;
    wire [2:0] _3284;
    wire _3285;
    wire _3286;
    reg [47:0] _3287;
    wire [2:0] _2967;
    wire [2:0] _2968;
    wire [2:0] _37;
    reg [2:0] _2965;
    wire _3279;
    wire _3280;
    wire [1:0] _2670;
    wire [1:0] _2672;
    wire [2:0] _3259;
    wire [28:0] _2976;
    wire [28:0] _2975;
    wire [28:0] _2978;
    wire [28:0] _2979;
    wire [2:0] _2972;
    wire _2974;
    wire [28:0] _2980;
    wire [28:0] _38;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3257;
    wire [2:0] _2998;
    wire _2994;
    wire _2995;
    wire _2992;
    wire _2996;
    wire [2:0] _2999;
    wire _2989;
    wire _2990;
    wire _2987;
    wire _2986;
    wire _2988;
    wire _2991;
    wire [2:0] _3001;
    wire _2982;
    wire [2:0] _3002;
    wire [2:0] _39;
    reg [2:0] _2985;
    wire _3248;
    wire [2:0] _3250;
    wire [2:0] _3019;
    wire _3015;
    wire _3016;
    wire _3013;
    wire _3017;
    wire [2:0] _3020;
    wire _3010;
    wire _3011;
    wire _3008;
    wire _3007;
    wire _3009;
    wire _3012;
    wire [2:0] _3022;
    wire _3003;
    wire [2:0] _3023;
    wire [2:0] _40;
    reg [2:0] _3006;
    wire _3245;
    wire [2:0] _3247;
    wire [2:0] _3251;
    wire [2:0] _3040;
    wire _3036;
    wire _3037;
    wire _3034;
    wire _3038;
    wire [2:0] _3041;
    wire _3031;
    wire _3032;
    wire _3029;
    wire _3028;
    wire _3030;
    wire _3033;
    wire [2:0] _3043;
    wire _3024;
    wire [2:0] _3044;
    wire [2:0] _41;
    reg [2:0] _3027;
    wire _3241;
    wire [2:0] _3243;
    wire [2:0] _3061;
    wire _3057;
    wire _3058;
    wire _3055;
    wire _3059;
    wire [2:0] _3062;
    wire _3052;
    wire _3053;
    wire _3050;
    wire _3049;
    wire _3051;
    wire _3054;
    wire [2:0] _3064;
    wire _3045;
    wire [2:0] _3065;
    wire [2:0] _42;
    reg [2:0] _3048;
    wire _3238;
    wire [2:0] _3240;
    wire [2:0] _3244;
    wire [2:0] _3252;
    wire [2:0] _3082;
    wire _3078;
    wire _3079;
    wire _3076;
    wire _3080;
    wire [2:0] _3083;
    wire _3073;
    wire _3074;
    wire _3071;
    wire _3070;
    wire _3072;
    wire _3075;
    wire [2:0] _3085;
    wire _3066;
    wire [2:0] _3086;
    wire [2:0] _43;
    reg [2:0] _3069;
    wire _3233;
    wire [2:0] _3235;
    wire [2:0] _3103;
    wire _3099;
    wire _3100;
    wire _3097;
    wire _3101;
    wire [2:0] _3104;
    wire _3094;
    wire _3095;
    wire _3092;
    wire _3091;
    wire _3093;
    wire _3096;
    wire [2:0] _3106;
    wire _3087;
    wire [2:0] _3107;
    wire [2:0] _44;
    reg [2:0] _3090;
    wire _3230;
    wire [2:0] _3232;
    wire [2:0] _3236;
    wire [2:0] _3124;
    wire _3120;
    wire _3121;
    wire _3118;
    wire _3122;
    wire [2:0] _3125;
    wire _3115;
    wire _3116;
    wire _3113;
    wire _3112;
    wire _3114;
    wire _3117;
    wire [2:0] _3127;
    wire _3108;
    wire [2:0] _3128;
    wire [2:0] _45;
    reg [2:0] _3111;
    wire _3226;
    wire [2:0] _3228;
    wire [2:0] _3145;
    wire _3141;
    wire _3142;
    wire _3139;
    wire _3143;
    wire [2:0] _3146;
    wire _3136;
    wire _3137;
    wire _3134;
    wire _3133;
    wire _3135;
    wire _3138;
    wire [2:0] _3148;
    wire _3129;
    wire [2:0] _3149;
    wire [2:0] _46;
    reg [2:0] _3132;
    wire _3223;
    wire [2:0] _3225;
    wire [2:0] _3229;
    wire [2:0] _3237;
    wire [2:0] _3253;
    wire _3218;
    wire _3217;
    wire _3219;
    wire _3215;
    wire _3214;
    wire _3216;
    wire _3220;
    wire _3211;
    wire _3210;
    wire _3212;
    wire _3208;
    wire _3207;
    wire _3209;
    wire _3213;
    wire _3221;
    wire [2:0] _3254;
    wire _3196;
    wire _3195;
    wire _3197;
    wire [2:0] _3199;
    wire _3191;
    wire _3190;
    wire _3192;
    wire [2:0] _3194;
    wire _3200;
    wire [2:0] _3201;
    wire _3184;
    wire _3183;
    wire _3185;
    wire [2:0] _3187;
    wire _3179;
    wire _3178;
    wire _3180;
    wire [2:0] _3182;
    wire _3188;
    wire [2:0] _3189;
    wire _3202;
    wire [2:0] _3203;
    wire _3170;
    wire _3169;
    wire _3171;
    wire [2:0] _3173;
    wire _3165;
    wire _3164;
    wire _3166;
    wire [2:0] _3168;
    wire _3174;
    wire [2:0] _3175;
    wire _3158;
    wire _3157;
    wire _3159;
    wire [2:0] _3161;
    wire _3153;
    wire _3152;
    wire _3154;
    wire [2:0] _3156;
    wire _3162;
    wire [2:0] _3163;
    wire _3176;
    wire [2:0] _3177;
    wire _3204;
    wire [2:0] _3205;
    wire [2:0] _3206;
    wire [2:0] _3255;
    wire [2:0] _3150;
    wire _3256;
    wire [28:0] _3258;
    wire [31:0] _3260;
    wire [47:0] _3261;
    reg [47:0] _3264;
    wire [47:0] _47;
    reg [47:0] _3281;
    wire [2:0] _3274;
    wire [2:0] _3275;
    wire [2:0] _48;
    reg [2:0] _3272;
    reg [47:0] _3324;
    wire [47:0] _49;
    wire [7:0] _6892;
    wire [2:0] _6891;
    reg [7:0] _6898;
    wire [7:0] _6900;
    wire [7:0] _6889;
    wire [7:0] _6888;
    wire [7:0] _6887;
    wire [31:0] _51;
    wire _3325;
    wire _3326;
    wire [31:0] _3328;
    wire [31:0] _52;
    wire [7:0] _6886;
    wire [1:0] _6885;
    reg [7:0] _6890;
    wire [3:0] _6879;
    wire [7:0] _6880;
    wire [7:0] _6877;
    wire [3:0] _6875;
    wire [7:0] _6876;
    wire [23:0] _3329;
    wire [23:0] _53;
    wire [7:0] _6873;
    wire [7:0] _6872;
    wire [7:0] _6871;
    wire [7:0] _6870;
    wire [7:0] _6869;
    wire [7:0] _3364;
    wire [7:0] _3365;
    wire _3361;
    wire _3362;
    wire _3353;
    wire _3350;
    wire _3351;
    wire _3347;
    wire _3344;
    wire _3345;
    wire _3346;
    wire _3348;
    wire _3352;
    wire _3354;
    wire _3340;
    wire _3355;
    wire _3356;
    wire _3363;
    wire [7:0] _3366;
    wire [7:0] _3368;
    wire [7:0] _54;
    reg [7:0] _3359;
    wire [7:0] _3407;
    wire _3403;
    wire _3404;
    wire _3395;
    wire _3392;
    wire _3393;
    wire _3389;
    wire _3386;
    wire _3387;
    wire _3388;
    wire _3390;
    wire _3394;
    wire _3396;
    wire _3339;
    wire _3381;
    wire _3382;
    wire _3397;
    wire _3398;
    wire _3405;
    wire [7:0] _3408;
    wire [7:0] _3410;
    wire [7:0] _55;
    reg [7:0] _3401;
    wire [7:0] _3446;
    wire _3442;
    wire _3443;
    wire _3436;
    wire _3437;
    wire _3444;
    wire [7:0] _3447;
    wire [7:0] _3449;
    wire [7:0] _56;
    reg [7:0] _3440;
    wire [7:0] _3459;
    wire _3455;
    wire _3456;
    wire _3457;
    wire [7:0] _3460;
    wire [7:0] _3462;
    wire [7:0] _57;
    reg [7:0] _3453;
    wire [7:0] _3491;
    wire _3487;
    wire _3488;
    wire _3489;
    wire [7:0] _3492;
    wire _3476;
    wire _3475;
    wire _3477;
    wire _3478;
    wire _58;
    reg _3332;
    wire [7:0] _3494;
    wire [7:0] _59;
    reg [7:0] _3485;
    wire [39:0] _3495;
    wire [39:0] _60;
    wire [7:0] _6868;
    wire [3:0] _6867;
    reg [7:0] _6882;
    wire [6:0] _61;
    wire [7:0] _6863;
    wire [7:0] _6862;
    wire [4:0] _6859;
    wire _6857;
    wire [7:0] _6860;
    wire [7:0] _6856;
    wire [7:0] _6855;
    wire [7:0] _6854;
    wire [7:0] _6853;
    wire _3549;
    wire _3511;
    wire _3545;
    wire _3550;
    wire _3552;
    wire _62;
    reg _3548;
    wire _63;
    wire _64;
    wire _65;
    wire [7:0] _6852;
    wire [3:0] _3561;
    wire _3563;
    wire [7:0] _3564;
    wire [7:0] _3565;
    wire [7:0] _66;
    reg [7:0] _2515;
    wire [3:0] _3566;
    wire _3568;
    wire [7:0] _3569;
    wire [7:0] _3570;
    wire [7:0] _67;
    reg [7:0] _2518;
    wire [3:0] _3571;
    wire _3573;
    wire [7:0] _3574;
    wire [7:0] _3575;
    wire [7:0] _68;
    reg [7:0] _2521;
    wire [3:0] _6850;
    reg [7:0] _6865;
    wire [7:0] _6846;
    wire [2:0] _3609;
    wire [2:0] _3597;
    wire [2:0] _3598;
    wire [2:0] _3610;
    wire [2:0] _3612;
    wire [2:0] _3614;
    wire [2:0] _69;
    reg [2:0] _3594;
    wire [7:0] _3655;
    wire [2:0] _3648;
    wire [2:0] _3636;
    wire [2:0] _3637;
    wire [2:0] _3649;
    wire [2:0] _3651;
    wire [2:0] _3653;
    wire [2:0] _70;
    reg [2:0] _3633;
    wire [7:0] _3654;
    wire [15:0] _3656;
    wire [15:0] _71;
    wire [7:0] _6845;
    wire [7:0] _6844;
    wire [7:0] _6843;
    wire [23:0] _3661;
    wire [23:0] _3673;
    wire [3:0] _3669;
    wire _3671;
    wire _3667;
    wire _3665;
    wire _3668;
    wire _3672;
    wire [23:0] _3674;
    wire [23:0] _3675;
    wire [23:0] _3676;
    wire [23:0] _72;
    reg [23:0] _3662;
    wire [7:0] _6842;
    wire [31:0] _3677;
    wire [31:0] _3678;
    wire [31:0] _73;
    reg [31:0] ts_reg;
    wire [31:0] _74;
    wire [7:0] _6841;
    wire [5:0] _75;
    wire [7:0] _6840;
    wire [2:0] _3751;
    wire [2:0] _3753;
    wire [2:0] _76;
    reg [2:0] _3750;
    wire [2:0] _77;
    wire _3746;
    wire [2:0] _3736;
    wire [2:0] _3733;
    wire [2:0] _3737;
    wire [2:0] _3729;
    wire [2:0] _3730;
    wire [2:0] _3738;
    wire _3721;
    wire _3714;
    wire _3715;
    wire _3716;
    wire _3717;
    wire _3722;
    wire _3723;
    wire _3709;
    wire _3710;
    wire _3711;
    wire _3706;
    wire _3707;
    wire _3761;
    wire _3763;
    wire [1:0] _3765;
    wire _3758;
    wire _3760;
    wire [1:0] _3767;
    wire [1:0] _3768;
    wire [1:0] _78;
    reg [1:0] _3703;
    wire _3704;
    wire _3705;
    wire _3708;
    wire _3712;
    wire _79;
    reg _1343;
    wire _3697;
    wire _3696;
    wire _3698;
    wire _3694;
    wire _3691;
    wire _3686;
    wire _3687;
    wire _3688;
    wire _3689;
    wire _3692;
    wire [1:0] _1409;
    wire [1:0] _1408;
    wire _1410;
    wire _3771;
    wire _1323;
    wire _1324;
    wire _3772;
    wire _80;
    reg _1385;
    wire _3693;
    wire _3695;
    wire _3699;
    wire _3683;
    wire _3682;
    wire _3684;
    wire _3700;
    wire _3713;
    wire _3724;
    wire [2:0] _3739;
    wire _3741;
    wire _3742;
    wire _3747;
    wire _3779;
    wire _3775;
    wire _3774;
    wire _3776;
    wire _3777;
    wire _81;
    reg _3498;
    wire _3781;
    wire _82;
    reg _3745;
    wire _83;
    wire _84;
    wire [7:0] _85;
    reg [7:0] _1283;
    wire [7:0] _1280;
    wire _3480;
    wire _3481;
    wire _3782;
    wire _3783;
    wire _86;
    reg _1275;
    wire _1271;
    wire _1272;
    wire _3479;
    wire _3482;
    wire _3785;
    wire _3787;
    wire _87;
    reg _2681;
    wire _88;
    wire _3450;
    wire _3792;
    wire _3794;
    wire _89;
    reg _3790;
    wire _90;
    wire _3795;
    wire f_pkt_drop1;
    wire _91;
    wire _3797;
    wire f_pkt_drop0;
    wire _92;
    wire _3804;
    wire _3802;
    wire _3434;
    wire _3427;
    wire _3435;
    wire _3379;
    wire _3375;
    wire _3380;
    wire _3799;
    wire _93;
    wire _3800;
    wire _3801;
    wire _3803;
    wire _3805;
    wire _3807;
    wire _3809;
    wire _94;
    reg _2678;
    wire _95;
    wire [7:0] _6838;
    wire _3811;
    wire [7:0] _3812;
    wire [7:0] _3813;
    wire [7:0] _96;
    reg [7:0] _2512;
    wire [7:0] _6837;
    wire [7:0] _6835;
    wire [7:0] _6833;
    wire _97;
    wire _98;
    wire _99;
    wire _6830;
    wire _100;
    wire _6829;
    wire _2642;
    wire _2643;
    wire _101;
    wire _3822;
    wire _3823;
    wire _3825;
    wire _3816;
    wire _3815;
    wire _3817;
    wire _3818;
    wire _102;
    reg _3821;
    wire _3827;
    wire _3829;
    wire _103;
    reg _2716;
    wire [3:0] _3849;
    wire [3:0] _3847;
    wire [3:0] _3850;
    wire _3268;
    wire [2:0] _3835;
    wire _3837;
    wire _3833;
    wire _3834;
    wire _3838;
    wire _3841;
    wire _104;
    reg _3267;
    wire _3269;
    wire _2960;
    wire _2961;
    reg _3844;
    wire _105;
    wire _2962;
    wire _3845;
    wire [3:0] _3851;
    reg [3:0] _3854;
    wire [3:0] _106;
    wire _2710;
    wire _2711;
    wire [4:0] _3858;
    wire [3:0] _3855;
    wire _3857;
    wire [4:0] _3859;
    wire [4:0] _3860;
    wire [4:0] _107;
    reg [4:0] _2703;
    wire [5:0] _2704;
    wire _2705;
    wire _2706;
    wire _2700;
    wire _2707;
    wire [5:0] _2690;
    wire [4:0] _3865;
    wire _3864;
    wire [5:0] _3866;
    wire [3:0] _3861;
    wire _3863;
    wire [5:0] _3867;
    wire [5:0] _3868;
    wire [5:0] _108;
    reg [5:0] _2691;
    wire [4:0] _2692;
    wire _2694;
    wire [4:0] _2696;
    wire [5:0] _2697;
    wire _2698;
    wire _2699;
    wire _2708;
    wire _2712;
    wire _2713;
    wire _2717;
    wire _109;
    wire _3874;
    wire _3876;
    wire _3872;
    wire _3878;
    wire _3879;
    wire _3880;
    wire _3870;
    wire _3881;
    wire _3883;
    wire _110;
    reg _2647;
    wire _111;
    wire [1:0] _6762;
    wire [1:0] _6758;
    wire _6749;
    wire [1:0] _6751;
    wire _6748;
    wire [1:0] _6753;
    wire _6747;
    wire [1:0] _6755;
    wire [1:0] _6756;
    wire [7:0] _1262;
    wire _1264;
    wire _1255;
    wire [15:0] _1250;
    wire _1251;
    wire _1252;
    wire _1249;
    wire _1253;
    wire _1256;
    wire [3:0] _1246;
    wire _1248;
    wire _1257;
    wire _1244;
    wire _1240;
    wire _1241;
    wire _1238;
    wire _1242;
    wire _1245;
    wire _1236;
    reg [2:0] _1130;
    wire [15:0] _1231;
    wire _1232;
    wire _1229;
    wire _1233;
    wire _1227;
    wire _1234;
    wire _1237;
    wire [1:0] _1226;
    reg _1258;
    wire _1225;
    wire _1259;
    wire _1222;
    wire [3:0] _1220;
    reg _1221;
    wire _1223;
    wire [15:0] _1215;
    wire _1217;
    wire [16:0] _1210;
    wire [15:0] _1206;
    wire [16:0] _1207;
    wire [16:0] _1208;
    reg [16:0] _1211;
    wire _1212;
    wire _1213;
    wire [15:0] _1202;
    wire _1204;
    wire _1119;
    wire [2:0] _1121;
    wire _1116;
    wire [2:0] _1118;
    wire _1122;
    wire [2:0] _1123;
    wire _1111;
    wire [2:0] _1113;
    wire _1108;
    wire [2:0] _1110;
    wire _1114;
    wire [2:0] _1115;
    wire _1124;
    wire [2:0] _1125;
    wire _1101;
    wire [2:0] _1103;
    wire _1098;
    wire [2:0] _1100;
    wire _1104;
    wire [2:0] _1105;
    wire _1093;
    wire [2:0] _1095;
    wire [7:0] _1089;
    wire _1090;
    wire [2:0] _1092;
    wire _1096;
    wire [2:0] _1097;
    wire _1106;
    wire [2:0] _1107;
    wire _1126;
    wire [2:0] _1127;
    wire [13:0] _1194;
    wire [16:0] _1195;
    wire [111:0] _1088;
    wire [15:0] _1192;
    wire [16:0] _1193;
    wire [16:0] _1196;
    reg [16:0] _1199;
    wire [16:0] _1191;
    wire _1200;
    wire _1201;
    wire _1205;
    wire _1214;
    wire [1:0] _1133;
    reg [15:0] _1188;
    wire _1190;
    wire _1218;
    wire [7:0] _1182;
    wire _1184;
    wire _1185;
    wire _1181;
    wire _1186;
    wire [7:0] _1175;
    wire [7:0] _1173;
    wire [7:0] _1174;
    wire [7:0] _1176;
    wire _1178;
    wire _1179;
    wire _1187;
    wire _1219;
    wire _1224;
    wire _1260;
    wire _1261;
    wire _1265;
    wire f_fire3;
    wire [7:0] _767;
    wire _769;
    wire _755;
    wire _751;
    wire _752;
    wire _749;
    wire _753;
    wire _756;
    wire [3:0] _746;
    wire _748;
    wire _757;
    wire _741;
    wire _737;
    wire _738;
    wire _735;
    wire _739;
    wire _742;
    wire _733;
    reg [2:0] _727;
    wire [15:0] _728;
    wire _729;
    wire _723;
    wire _730;
    wire _721;
    wire _731;
    wire _734;
    wire [1:0] _720;
    reg _758;
    wire _719;
    wire _759;
    wire _711;
    wire [3:0] _643;
    reg _710;
    wire _712;
    wire [15:0] _638;
    wire _640;
    wire [15:0] _629;
    wire [16:0] _630;
    wire [16:0] _631;
    reg [16:0] _634;
    wire _635;
    wire _636;
    wire [15:0] _625;
    wire _627;
    wire _591;
    wire [2:0] _611;
    wire _570;
    wire [2:0] _590;
    wire _612;
    wire [2:0] _613;
    wire _547;
    wire [2:0] _567;
    wire _526;
    wire [2:0] _546;
    wire _568;
    wire [2:0] _569;
    wire _614;
    wire [2:0] _615;
    wire _501;
    wire [2:0] _521;
    wire _480;
    wire [2:0] _500;
    wire _522;
    wire [2:0] _523;
    wire _457;
    wire [2:0] _477;
    wire [7:0] _435;
    wire _436;
    wire [2:0] _456;
    wire _478;
    wire [2:0] _479;
    wire _524;
    wire [2:0] _525;
    wire _616;
    wire [2:0] _617;
    wire [16:0] _618;
    wire [111:0] _431;
    wire [15:0] _432;
    wire [16:0] _433;
    wire [16:0] _619;
    reg [16:0] _622;
    wire [16:0] _408;
    wire _623;
    wire _624;
    wire _628;
    wire _637;
    wire [1:0] _394;
    reg [15:0] _404;
    wire _406;
    wire _641;
    wire [7:0] _388;
    wire _390;
    wire _391;
    wire _379;
    wire _392;
    wire [7:0] _372;
    wire [7:0] _370;
    wire [7:0] _371;
    wire [7:0] _373;
    wire _375;
    wire [2:0] _6487;
    wire [5:0] _3900;
    wire [5:0] _3887;
    wire [5:0] _112;
    reg [5:0] _3886;
    wire _3890;
    wire [5:0] _3891;
    wire [5:0] _3892;
    wire [5:0] _3901;
    wire _3888;
    wire [5:0] _3902;
    wire [5:0] _3903;
    wire [5:0] _113;
    reg [5:0] _1279;
    wire [5:0] _3896;
    wire [5:0] _3895;
    wire [5:0] _3894;
    wire [5:0] _3893;
    reg [5:0] _3897;
    wire _3898;
    wire _3899;
    wire [2:0] _6483;
    wire _6478;
    wire [2:0] _6480;
    wire [7:0] _2665;
    wire _2667;
    wire _2668;
    wire _2663;
    wire _2664;
    wire f_unexp_now;
    wire _3907;
    wire _3908;
    wire _3910;
    wire _3911;
    wire _3906;
    wire _3904;
    wire _3912;
    wire _114;
    reg _2660;
    wire _2661;
    wire [15:0] _6469;
    wire [15:0] _6470;
    wire _6466;
    wire _6467;
    wire _6468;
    wire [15:0] _6471;
    wire [2:0] _6411;
    wire [2:0] _6409;
    wire [2:0] _6408;
    wire [2:0] _6407;
    wire [2:0] _6406;
    wire [7:0] _1076;
    wire _1078;
    wire _1069;
    wire _1065;
    wire _1066;
    wire _1063;
    wire _1067;
    wire _1070;
    wire [3:0] _1060;
    wire _1062;
    wire _1071;
    wire _1058;
    wire _1054;
    wire _1055;
    wire _1052;
    wire _1056;
    wire _1059;
    wire _1050;
    reg [2:0] _1044;
    wire [15:0] _1045;
    wire _1046;
    wire _1040;
    wire _1047;
    wire _1038;
    wire _1048;
    wire _1051;
    wire [1:0] _1037;
    reg _1072;
    wire _1036;
    wire _1073;
    wire _1033;
    wire [3:0] _1031;
    reg _1032;
    wire _1034;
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
    wire [7:0] _967;
    wire _968;
    wire [2:0] _970;
    wire _974;
    wire [2:0] _975;
    wire _984;
    wire [2:0] _985;
    wire _1004;
    wire [2:0] _1005;
    wire [16:0] _1006;
    wire [111:0] _963;
    wire [15:0] _964;
    wire [16:0] _965;
    wire [16:0] _1007;
    reg [16:0] _1010;
    wire [16:0] _962;
    wire _1011;
    wire _1012;
    wire _1016;
    wire _1025;
    wire [1:0] _958;
    reg [15:0] _959;
    wire _961;
    wire _1029;
    wire [7:0] _952;
    wire _954;
    wire _955;
    wire _951;
    wire _956;
    wire [7:0] _945;
    wire [7:0] _943;
    wire [7:0] _944;
    wire [7:0] _946;
    wire _948;
    wire _949;
    wire _957;
    wire _1030;
    wire _1035;
    wire _1074;
    wire _1075;
    wire _1079;
    wire f_fire2;
    wire [1:0] _1083;
    wire [1:0] f_policy;
    wire _802;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _792;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _786;
    wire [7:0] _780;
    wire [7:0] f_chgmask0;
    wire [7:0] _774;
    wire [7:0] f_watch;
    wire [7:0] _775;
    wire [7:0] _781;
    wire [7:0] _787;
    wire [7:0] f_relevant;
    wire [7:0] _794;
    wire _796;
    wire _797;
    wire f_amb_now;
    wire _799;
    wire _803;
    wire [7:0] _765;
    wire [7:0] _3917;
    wire [7:0] _3918;
    wire _3914;
    wire [7:0] _3916;
    wire _3913;
    wire [7:0] _3919;
    wire [7:0] _3921;
    wire [7:0] _115;
    reg [7:0] _764;
    wire [7:0] f_multi_eff;
    wire [7:0] _938;
    wire _940;
    wire _931;
    wire _927;
    wire _928;
    wire _925;
    wire _929;
    wire _932;
    wire [15:0] _744;
    wire _3926;
    wire _3925;
    wire _3927;
    wire _3924;
    wire _3928;
    wire _3923;
    wire _3929;
    wire [14:0] _3922;
    wire [15:0] _3930;
    wire [15:0] _116;
    reg [15:0] _745;
    wire [3:0] _922;
    wire _924;
    wire _933;
    wire _920;
    wire _916;
    wire _917;
    wire _914;
    wire _918;
    wire _921;
    wire _912;
    reg [2:0] _906;
    wire [15:0] _907;
    wire _908;
    wire _902;
    wire _909;
    wire _900;
    wire _910;
    wire _913;
    wire [1:0] _899;
    reg _934;
    wire [1:0] _3931;
    wire [1:0] _3932;
    wire [1:0] _117;
    reg [1:0] _716;
    wire _718;
    wire _898;
    wire _935;
    wire _895;
    wire _3936;
    wire _3934;
    wire _3937;
    wire _3939;
    wire _3941;
    wire _118;
    reg _709;
    wire [15:0] _3956;
    wire [15:0] _3964;
    wire _3966;
    wire _3943;
    wire _3967;
    wire _3969;
    wire _3970;
    wire _3971;
    wire _3972;
    wire _3974;
    wire _3976;
    wire _119;
    reg _706;
    wire _3984;
    wire _3985;
    wire [4:0] _3980;
    wire _3982;
    wire _3977;
    wire _3979;
    wire _3983;
    wire _3986;
    wire [7:0] _3987;
    wire [7:0] _3988;
    wire [7:0] _120;
    reg [7:0] _3962;
    wire _3996;
    wire _3997;
    wire [4:0] _3992;
    wire _3994;
    wire _3989;
    wire _3991;
    wire _3995;
    wire _3998;
    wire [7:0] _3999;
    wire [7:0] _4000;
    wire [7:0] _121;
    reg [7:0] _3959;
    wire [15:0] _3963;
    wire _4008;
    wire _4009;
    wire [4:0] _4004;
    wire _4006;
    wire _4001;
    wire _4003;
    wire _4007;
    wire _4010;
    wire [7:0] _4011;
    wire [7:0] _4012;
    wire [7:0] _122;
    reg [7:0] _3954;
    wire _4020;
    wire _4021;
    wire [4:0] _4016;
    wire _4018;
    wire _4013;
    wire _4015;
    wire _4019;
    wire _4022;
    wire [7:0] _4023;
    wire [7:0] _4024;
    wire [7:0] _123;
    reg [7:0] _3951;
    wire [15:0] _3955;
    wire [15:0] _4063;
    wire [15:0] _4064;
    wire [15:0] _4065;
    wire _4067;
    wire _4038;
    wire _4039;
    wire _4041;
    wire _4042;
    wire _4043;
    wire _4044;
    wire _4046;
    wire _124;
    reg g_crc_bad;
    wire _4040;
    wire _4057;
    wire [5:0] _4055;
    wire _4056;
    wire _4058;
    wire _4059;
    wire _4060;
    wire _4061;
    wire _4062;
    wire _4050;
    wire _4048;
    wire _4047;
    wire _4049;
    wire _4051;
    wire _125;
    reg g_resid_chk;
    wire _4068;
    wire _4070;
    wire _4072;
    wire _126;
    reg _703;
    wire _4076;
    wire _4074;
    wire _4077;
    wire _4079;
    wire _4081;
    wire _127;
    reg _695;
    wire [15:0] _4096;
    wire [15:0] _4104;
    wire _4106;
    wire _4083;
    wire _4107;
    wire _4109;
    wire _4110;
    wire _4111;
    wire _4112;
    wire _4114;
    wire _4116;
    wire _128;
    reg _692;
    wire _4124;
    wire _4125;
    wire [4:0] _4120;
    wire _4122;
    wire _4117;
    wire _4119;
    wire _4123;
    wire _4126;
    wire [7:0] _4127;
    wire [7:0] _4128;
    wire [7:0] _129;
    reg [7:0] _4102;
    wire _4136;
    wire _4137;
    wire [4:0] _4132;
    wire _4134;
    wire _4129;
    wire _4131;
    wire _4135;
    wire _4138;
    wire [7:0] _4139;
    wire [7:0] _4140;
    wire [7:0] _130;
    reg [7:0] _4099;
    wire [15:0] _4103;
    wire _4148;
    wire _4149;
    wire [4:0] _4144;
    wire _4146;
    wire _4141;
    wire _4143;
    wire _4147;
    wire _4150;
    wire [7:0] _4151;
    wire [7:0] _4152;
    wire [7:0] _131;
    reg [7:0] _4094;
    wire _4160;
    wire _4161;
    wire [4:0] _4156;
    wire _4158;
    wire _4153;
    wire _4155;
    wire _4159;
    wire _4162;
    wire [7:0] _4163;
    wire [7:0] _4164;
    wire [7:0] _132;
    reg [7:0] _4091;
    wire [15:0] _4095;
    wire [15:0] _4203;
    wire [15:0] _4204;
    wire [15:0] _4205;
    wire _4207;
    wire _4178;
    wire _4179;
    wire _4181;
    wire _4182;
    wire _4183;
    wire _4184;
    wire _4186;
    wire _133;
    reg g_crc_bad_0;
    wire _4180;
    wire _4197;
    wire _4196;
    wire _4198;
    wire _4199;
    wire _4200;
    wire _4201;
    wire _4202;
    wire _4190;
    wire _4188;
    wire _4187;
    wire _4189;
    wire _4191;
    wire _134;
    reg g_resid_chk_0;
    wire _4208;
    wire _4210;
    wire _4212;
    wire _135;
    reg _689;
    wire _4214;
    wire [7:0] _4215;
    wire [7:0] _4216;
    wire [7:0] _136;
    reg [7:0] _679;
    wire [6:0] _680;
    wire [6:0] _676;
    wire _681;
    wire _674;
    wire _672;
    wire _670;
    wire _668;
    wire _666;
    wire _664;
    wire _662;
    wire _661;
    wire _663;
    wire _665;
    wire _667;
    wire _669;
    wire _671;
    wire _673;
    wire f_flag6;
    wire [5:0] _659;
    wire [5:0] _4235;
    wire [5:0] _4233;
    wire [5:0] _4236;
    wire _2757;
    wire _2758;
    wire _4218;
    wire _3830;
    wire _3831;
    wire _4219;
    wire _4222;
    wire _137;
    reg _2755;
    wire _2759;
    wire _2745;
    wire _4229;
    wire _4225;
    wire _4223;
    wire _4224;
    wire _4226;
    wire _4230;
    wire f_rx_push;
    wire _2746;
    wire _4231;
    wire [5:0] _4237;
    reg [5:0] _4240;
    wire [5:0] _139;
    wire _660;
    wire _656;
    wire [6:0] _6222;
    wire [7:0] _6223;
    wire _6220;
    wire _6219;
    wire _6218;
    wire _6217;
    wire _6216;
    wire _6215;
    wire _6214;
    wire _6213;
    wire [7:0] _6221;
    wire [5:0] _6205;
    wire [5:0] _6203;
    wire [5:0] _6206;
    wire _3338;
    wire _4264;
    wire _4261;
    wire _4246;
    wire _140;
    reg _3720;
    wire _4262;
    wire _3333;
    wire _3334;
    wire _2158;
    wire [2:0] _2152;
    wire _2147;
    wire g_tx_bit;
    wire _2148;
    wire _2149;
    wire _2150;
    wire [2:0] _2153;
    wire _2155;
    wire _2156;
    wire _2117;
    wire _2157;
    wire _2159;
    reg _2162;
    wire _2113;
    wire [5:0] _2100;
    wire _2105;
    wire _2106;
    wire [9:0] _2096;
    wire _2098;
    wire _2099;
    wire _2107;
    wire _6187;
    wire _6188;
    wire _6189;
    wire [1:0] _6192;
    wire _6180;
    wire _6181;
    wire _6182;
    wire _6183;
    wire [1:0] _6185;
    wire [2:0] _6166;
    wire [2:0] _6163;
    wire _6159;
    wire _6157;
    wire _6158;
    wire _6160;
    wire [2:0] _6164;
    wire _6155;
    wire [2:0] _6167;
    wire _6168;
    wire [2:0] _6149;
    wire _6145;
    wire _6143;
    wire _6144;
    wire _6146;
    wire [2:0] _6150;
    wire _6141;
    wire [2:0] _6152;
    wire _6153;
    wire _6169;
    wire _6170;
    wire _6171;
    wire _6137;
    wire _6135;
    wire _6138;
    wire [15:0] _6130;
    wire _6131;
    wire _6128;
    wire _6132;
    wire _6126;
    wire _6127;
    wire _6133;
    wire _6139;
    wire _6172;
    wire [1:0] _6174;
    wire [1:0] _6176;
    wire [1:0] _6122;
    wire _6116;
    wire [1:0] _6118;
    wire [1:0] _6120;
    wire [1:0] _6123;
    wire _4485;
    wire _4486;
    wire _141;
    reg _4249;
    wire _4498;
    wire _4496;
    wire _4497;
    reg _4499;
    wire _4500;
    wire _4501;
    wire _4493;
    wire _4490;
    wire _4487;
    wire _4488;
    wire _4491;
    wire _4492;
    wire _4494;
    wire _4502;
    wire _4504;
    wire _4506;
    wire _4508;
    wire _4510;
    wire _142;
    reg f_lane0_out;
    wire _3589;
    wire _3590;
    wire _2034;
    wire _2031;
    wire [13:0] _2022;
    wire [15:0] _2023;
    wire [14:0] _2019;
    wire [15:0] _2020;
    wire [15:0] _2024;
    wire [14:0] _2016;
    wire [15:0] _2017;
    wire _2014;
    wire [15:0] _2025;
    reg [15:0] _2028;
    wire _2029;
    wire _2013;
    wire _2030;
    wire _2032;
    wire _2035;
    wire _2058;
    wire _3585;
    wire _3586;
    wire _3582;
    wire _3580;
    wire _6090;
    wire _6091;
    wire _6092;
    wire [1:0] _6095;
    wire _6083;
    wire _6084;
    wire _6085;
    wire _6086;
    wire [1:0] _6088;
    wire [2:0] _6069;
    wire [2:0] _6066;
    wire _6062;
    wire _6060;
    wire _6061;
    wire _6063;
    wire [2:0] _6067;
    wire _6058;
    wire [2:0] _6070;
    wire _6071;
    wire [2:0] _6052;
    wire _6048;
    wire _6046;
    wire _6047;
    wire _6049;
    wire [2:0] _6053;
    wire _6044;
    wire [2:0] _6055;
    wire _6056;
    wire _6072;
    wire _6073;
    wire _6074;
    wire _6040;
    wire _6038;
    wire _6041;
    wire [15:0] _6033;
    wire _6034;
    wire _6031;
    wire _6035;
    wire _6029;
    wire _6030;
    wire _6036;
    wire _6042;
    wire _6075;
    wire [1:0] _6077;
    wire [1:0] _6079;
    wire [1:0] _6025;
    wire _6019;
    wire [1:0] _6021;
    wire [1:0] _6023;
    wire [1:0] _6026;
    wire _4541;
    wire _4542;
    wire _143;
    reg _4513;
    wire _4554;
    wire _4552;
    wire _4553;
    reg _4555;
    wire _4556;
    wire _4557;
    wire _4549;
    wire _4546;
    wire _4543;
    wire _4544;
    wire _4547;
    wire _4548;
    wire _4550;
    wire _4558;
    wire _4560;
    wire _4562;
    wire _4564;
    wire _4566;
    wire _144;
    reg f_lane1_out;
    wire _3628;
    wire _3629;
    wire _3624;
    wire _3625;
    wire _3621;
    wire _3619;
    wire _3617;
    wire _3618;
    wire _3620;
    wire _3622;
    wire _3626;
    wire _3627;
    wire _3630;
    wire [1:0] _6028;
    wire _1641;
    wire _1638;
    wire [13:0] _1629;
    wire [15:0] _1630;
    wire [14:0] _1626;
    wire [15:0] _1627;
    wire [15:0] _1631;
    wire [14:0] _1623;
    wire [15:0] _1624;
    wire _1621;
    wire [15:0] _1632;
    reg [15:0] _1635;
    wire _1636;
    wire _1620;
    wire _1637;
    wire _1612;
    wire [17:0] _1589;
    wire [18:0] _1585;
    wire [18:0] _1583;
    reg [18:0] _1586;
    wire _1587;
    wire _1588;
    wire [18:0] _1590;
    wire [17:0] _1581;
    wire _1579;
    wire _1580;
    wire [18:0] _1582;
    wire _1591;
    wire [17:0] _1576;
    wire _1571;
    wire _1570;
    wire _1572;
    wire [16:0] _1566;
    wire _1559;
    wire [1:0] _1560;
    wire [3:0] _1561;
    wire [7:0] _1562;
    wire [15:0] _1563;
    wire [16:0] _1564;
    wire [16:0] _1557;
    wire [16:0] _1565;
    wire _1550;
    wire _5967;
    wire _5964;
    wire _5965;
    wire _5966;
    wire _1615;
    wire _1616;
    wire [15:0] _1556;
    wire [15:0] _5950;
    wire [15:0] _5951;
    wire [15:0] _5952;
    wire [15:0] _5954;
    wire [15:0] _5956;
    wire _4613;
    wire [16:0] _4605;
    reg [16:0] _4608;
    wire [16:0] _4600;
    wire [16:0] _4599;
    wire [16:0] _4601;
    reg [16:0] _4604;
    wire _4577;
    wire _4578;
    wire [4:0] _4573;
    wire _4575;
    wire _4570;
    wire _4572;
    wire _4576;
    wire _4579;
    wire [7:0] _4580;
    wire [7:0] _4581;
    wire [7:0] _145;
    reg [7:0] _4569;
    wire [8:0] _4617;
    wire [7:0] _4619;
    wire [7:0] _4620;
    wire [7:0] _4621;
    wire [7:0] _4623;
    wire [7:0] _146;
    reg [7:0] _4590;
    wire [8:0] _4616;
    wire [8:0] _4618;
    wire _4624;
    wire _4625;
    wire _4626;
    wire _4628;
    wire _147;
    reg g_extra;
    wire [16:0] _4609;
    wire [16:0] _4595;
    wire _4610;
    wire _4593;
    wire _4592;
    wire _4594;
    wire _4611;
    wire _4614;
    wire _4591;
    wire _4615;
    wire [15:0] _5958;
    wire _4586;
    wire _5935;
    wire _5928;
    wire _3538;
    wire _3531;
    wire [2:0] _1677;
    wire [2:0] _5905;
    wire [2:0] _5906;
    wire [2:0] _5901;
    wire _5897;
    wire _5895;
    wire _5896;
    wire _5898;
    wire [2:0] _5902;
    wire _5893;
    wire [2:0] _5907;
    wire [2:0] _5908;
    wire [2:0] _5887;
    wire [2:0] _5888;
    wire [2:0] _5883;
    wire _5879;
    wire _5877;
    wire _5878;
    wire _5880;
    wire [2:0] _5884;
    wire _5875;
    wire [2:0] _5889;
    wire [7:0] _4648;
    wire [7:0] _4649;
    wire [7:0] _148;
    reg [7:0] g_lim;
    wire [15:0] _1699;
    wire _4657;
    wire _4658;
    wire [4:0] _4653;
    wire _4655;
    wire _4650;
    wire _4652;
    wire _4656;
    wire _4659;
    wire [7:0] _4660;
    wire [7:0] _4661;
    wire [7:0] _149;
    reg [7:0] _1693;
    wire _4669;
    wire _4670;
    wire [4:0] _4665;
    wire _4667;
    wire _4662;
    wire _4664;
    wire _4668;
    wire _4671;
    wire [7:0] _4672;
    wire [7:0] _4673;
    wire [7:0] _150;
    reg [7:0] _1690;
    wire [15:0] _1694;
    wire [14:0] _3947;
    wire [15:0] _3948;
    wire [15:0] _4674;
    wire [15:0] _4675;
    wire [15:0] _4676;
    wire [15:0] _4678;
    wire [15:0] _151;
    reg [15:0] g_sr;
    wire [3:0] _4640;
    wire _4686;
    wire _4687;
    wire [4:0] _4682;
    wire _4684;
    wire _4679;
    wire _4681;
    wire _4685;
    wire _4688;
    wire [7:0] _4689;
    wire [7:0] _4690;
    wire [7:0] _152;
    reg [7:0] _4638;
    wire [3:0] _4639;
    wire _4641;
    wire [3:0] _4642;
    wire [7:0] _4644;
    wire [7:0] _4634;
    wire [7:0] _4645;
    wire [15:0] _4646;
    wire _4647;
    wire _4716;
    wire [5:0] _4698;
    wire _4703;
    wire [9:0] _4694;
    wire _4696;
    wire _4692;
    wire _4691;
    wire _4693;
    wire _4697;
    wire _4704;
    wire _4706;
    wire _4707;
    wire _4708;
    wire _4709;
    wire _4710;
    wire _4712;
    wire _4714;
    wire _153;
    reg g_len_cap;
    wire _4717;
    wire _4719;
    wire _154;
    reg g_len_known;
    wire [15:0] _1700;
    wire [15:0] _5867;
    wire [15:0] _5868;
    wire [15:0] _5869;
    wire _5842;
    wire _4537;
    wire _4536;
    wire _4535;
    wire _4534;
    wire _4533;
    wire _4532;
    wire _4531;
    wire _4527;
    wire _4526;
    wire _4525;
    wire _4524;
    wire _4523;
    wire _4522;
    wire _4521;
    wire [7:0] _4723;
    wire [7:0] _155;
    reg [7:0] _4722;
    wire [7:0] _156;
    wire _4456;
    wire _4457;
    reg [7:0] _4458;
    wire _4450;
    wire _4451;
    reg [7:0] _4452;
    wire _4444;
    wire _4445;
    reg [7:0] _4446;
    wire _4438;
    wire _4439;
    reg [7:0] _4440;
    wire _4432;
    wire _4433;
    reg [7:0] _4434;
    wire _4426;
    wire _4427;
    reg [7:0] _4428;
    wire _4420;
    wire _4421;
    reg [7:0] _4422;
    wire _4414;
    wire _4415;
    reg [7:0] _4416;
    wire _4408;
    wire _4409;
    reg [7:0] _4410;
    wire _4402;
    wire _4403;
    reg [7:0] _4404;
    wire _4396;
    wire _4397;
    reg [7:0] _4398;
    wire _4390;
    wire _4391;
    reg [7:0] _4392;
    wire _4384;
    wire _4385;
    reg [7:0] _4386;
    wire _4378;
    wire _4379;
    reg [7:0] _4380;
    wire _4372;
    wire _4373;
    reg [7:0] _4374;
    wire _4366;
    wire _4367;
    reg [7:0] _4368;
    wire _4360;
    wire _4361;
    reg [7:0] _4362;
    wire _4354;
    wire _4355;
    reg [7:0] _4356;
    wire _4348;
    wire _4349;
    reg [7:0] _4350;
    wire _4342;
    wire _4343;
    reg [7:0] _4344;
    wire _4336;
    wire _4337;
    reg [7:0] _4338;
    wire _4330;
    wire _4331;
    reg [7:0] _4332;
    wire _4324;
    wire _4325;
    reg [7:0] _4326;
    wire _4318;
    wire _4319;
    reg [7:0] _4320;
    wire _4312;
    wire _4313;
    reg [7:0] _4314;
    wire _4306;
    wire _4307;
    reg [7:0] _4308;
    wire _4300;
    wire _4301;
    reg [7:0] _4302;
    wire _4294;
    wire _4295;
    reg [7:0] _4296;
    wire _4288;
    wire _4289;
    reg [7:0] _4290;
    wire _4282;
    wire _4283;
    reg [7:0] _4284;
    wire _4276;
    wire _4277;
    reg [7:0] _4278;
    wire [4:0] _4725;
    wire [4:0] _4726;
    wire [4:0] _157;
    reg [4:0] _4268;
    wire _4270;
    wire _4271;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4734;
    wire [7:0] _4732;
    wire [7:0] _4735;
    wire [7:0] _158;
    reg [7:0] _4731;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4776;
    wire [7:0] _4743;
    wire [7:0] _4741;
    wire [7:0] _4744;
    wire [7:0] _159;
    reg [7:0] _4740;
    wire [6:0] _4761;
    wire [7:0] _4762;
    wire [6:0] _4759;
    wire _4757;
    wire _4756;
    wire _4755;
    wire _4754;
    wire _4753;
    wire _4752;
    wire _4751;
    wire _4750;
    wire [2:0] _4748;
    wire [2:0] _4747;
    wire [2:0] _4746;
    wire [2:0] _4745;
    reg [2:0] _4749;
    reg _4758;
    wire [7:0] _4760;
    reg [7:0] _4763;
    wire [7:0] _4764;
    wire [7:0] _160;
    reg [7:0] f_rx_sr;
    wire _4742;
    wire _4768;
    wire _4736;
    wire _4737;
    wire _4766;
    wire [1:0] _3417;
    wire [1:0] _3416;
    wire [1:0] _3415;
    wire [1:0] _3414;
    reg [1:0] _3418;
    wire [1:0] _3420;
    wire _3422;
    wire _3423;
    reg f_eng_push;
    wire _3432;
    wire _3429;
    wire _3430;
    wire _3428;
    wire _3431;
    wire _3433;
    wire _4769;
    wire _161;
    reg _3413;
    wire [7:0] _4775;
    wire _4733;
    wire _4773;
    wire _3372;
    wire _3373;
    wire _3374;
    wire _4727;
    wire _4728;
    wire _4771;
    wire _4774;
    wire _162;
    reg _3371;
    wire _3377;
    wire _3376;
    wire _3378;
    wire [7:0] _4777;
    wire [7:0] _4778;
    wire [7:0] _163;
    wire [7:0] _164;
    wire _4242;
    wire _4243;
    wire [7:0] _4779;
    wire [7:0] _165;
    reg [7:0] _4257;
    wire [7:0] _4258;
    reg [7:0] _4272;
    wire [4:0] _5590;
    wire _5587;
    wire _3540;
    wire _3541;
    wire _3542;
    wire _3543;
    wire _3524;
    wire _3525;
    wire _3526;
    wire _3522;
    wire _3515;
    wire [2:0] _2070;
    wire [2:0] _5194;
    wire [2:0] _5195;
    wire [2:0] _5190;
    wire _5186;
    wire _5184;
    wire _5185;
    wire _5187;
    wire [2:0] _5191;
    wire _5182;
    wire [2:0] _5196;
    wire [2:0] _5197;
    wire [2:0] _5176;
    wire [2:0] _5177;
    wire [2:0] _5172;
    wire _5168;
    wire _5166;
    wire _5167;
    wire _5169;
    wire [2:0] _5173;
    wire _5164;
    wire [2:0] _5178;
    wire [7:0] _4799;
    wire [7:0] _4800;
    wire [7:0] _166;
    reg [7:0] g_lim_0;
    wire [15:0] _2092;
    wire _4808;
    wire _4809;
    wire [4:0] _4804;
    wire _4806;
    wire _4801;
    wire _4803;
    wire _4807;
    wire _4810;
    wire [7:0] _4811;
    wire [7:0] _4812;
    wire [7:0] _167;
    reg [7:0] _2086;
    wire _4820;
    wire _4821;
    wire [4:0] _4816;
    wire _4818;
    wire _4813;
    wire _4815;
    wire _4819;
    wire _4822;
    wire [7:0] _4823;
    wire [7:0] _4824;
    wire [7:0] _168;
    reg [7:0] _2083;
    wire [15:0] _2087;
    wire [14:0] _4087;
    wire [15:0] _4088;
    wire [15:0] _4825;
    wire [15:0] _4826;
    wire [15:0] _4827;
    wire [15:0] _4829;
    wire [15:0] _169;
    reg [15:0] g_sr_0;
    wire [3:0] _4791;
    wire _4837;
    wire _4838;
    wire [4:0] _4833;
    wire _4835;
    wire _4830;
    wire _4832;
    wire _4836;
    wire _4839;
    wire [7:0] _4840;
    wire [7:0] _4841;
    wire [7:0] _170;
    reg [7:0] _4789;
    wire [3:0] _4790;
    wire _4792;
    wire [3:0] _4793;
    wire [7:0] _4795;
    wire [5:0] _2104;
    wire [7:0] _4785;
    wire [7:0] _4796;
    wire [15:0] _4797;
    wire _4798;
    wire _4867;
    wire [5:0] _4849;
    wire _4854;
    wire [9:0] _4845;
    wire _4847;
    wire _4843;
    wire _4842;
    wire _4844;
    wire _4848;
    wire _4855;
    wire _4857;
    wire _4858;
    wire _4859;
    wire _4860;
    wire _4861;
    wire _4863;
    wire _4865;
    wire _171;
    reg g_len_cap_0;
    wire _4868;
    wire _4870;
    wire _172;
    reg g_len_known_0;
    wire [15:0] _2093;
    wire [15:0] _5156;
    wire [15:0] _5157;
    wire [15:0] _5158;
    wire _5131;
    wire _4481;
    wire _4480;
    wire _4479;
    wire _4478;
    wire _4477;
    wire _4476;
    wire _4475;
    wire _4471;
    wire _4470;
    wire _4469;
    wire _4468;
    wire _4467;
    wire _4466;
    wire _4465;
    wire [7:0] _2742;
    wire [7:0] _2741;
    wire [7:0] _2740;
    wire [7:0] _2739;
    wire [7:0] _2738;
    wire [7:0] _2737;
    wire [7:0] _2736;
    wire [7:0] _2735;
    wire [7:0] _2734;
    wire [7:0] _2733;
    wire [7:0] _2732;
    wire [7:0] _2731;
    wire [7:0] _2730;
    wire [7:0] _2729;
    wire [7:0] _2728;
    wire [7:0] _2727;
    reg [11:0] _2243;
    wire [11:0] _2406;
    wire [11:0] _4871;
    wire [11:0] _4872;
    wire [11:0] _173;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2407;
    wire [11:0] _2403;
    wire [11:0] _4873;
    wire [11:0] _4874;
    wire [11:0] _174;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2404;
    wire [11:0] _4875;
    wire [11:0] _175;
    reg [11:0] _2242;
    wire [11:0] _2405;
    wire [11:0] _2408;
    wire [11:0] _2409;
    wire [3:0] _4876;
    wire [3:0] _176;
    reg [3:0] _2726;
    reg [7:0] _2743;
    wire [7:0] _4880;
    wire [7:0] _177;
    reg [7:0] _4879;
    wire [7:0] _178;
    wire _4250;
    wire _4251;
    wire [7:0] _4460;
    wire _179;
    wire _3520;
    wire _3518;
    wire _3519;
    wire _3521;
    wire [7:0] _4462;
    wire [6:0] _2229;
    wire [7:0] _2230;
    wire [6:0] _2209;
    wire [7:0] _2228;
    wire [7:0] _2231;
    wire [7:0] _4885;
    wire [7:0] _4886;
    wire [7:0] _4887;
    wire [7:0] _4888;
    wire [7:0] _4881;
    wire [7:0] _4882;
    wire [7:0] _4883;
    wire [7:0] _4884;
    wire [7:0] _4889;
    wire [7:0] _180;
    reg [7:0] g_byte;
    wire [7:0] _4463;
    wire _4464;
    wire [7:0] _4472;
    wire _2208;
    wire [7:0] _4473;
    wire _4474;
    wire [2:0] _4897;
    wire [2:0] _4898;
    wire [2:0] _4899;
    wire [2:0] _4900;
    wire [2:0] _4901;
    wire [2:0] _4891;
    wire [2:0] _4892;
    wire [2:0] _4893;
    wire [2:0] _4894;
    wire [2:0] _4895;
    wire [2:0] _4902;
    wire [2:0] _4904;
    wire [2:0] _181;
    reg [2:0] g_bitpos;
    reg _4482;
    wire _4176;
    wire _4915;
    wire _4916;
    wire [4:0] _4911;
    wire _4913;
    wire _4908;
    wire _4910;
    wire _4914;
    wire _4917;
    wire [7:0] _4918;
    wire [7:0] _4919;
    wire [7:0] _182;
    reg [7:0] _4907;
    wire _4930;
    wire _4931;
    wire [4:0] _4926;
    wire _4928;
    wire _4923;
    wire _4925;
    wire _4929;
    wire _4932;
    wire [7:0] _4933;
    wire [7:0] _4934;
    wire [7:0] _183;
    reg [7:0] _4922;
    wire _4945;
    wire _4946;
    wire [4:0] _4941;
    wire _4943;
    wire _4938;
    wire _4940;
    wire _4944;
    wire _4947;
    wire [7:0] _4948;
    wire [7:0] _4949;
    wire [7:0] _184;
    reg [7:0] _4937;
    wire _4960;
    wire _4961;
    wire [4:0] _4956;
    wire _4958;
    wire _4953;
    wire _4955;
    wire _4959;
    wire _4962;
    wire [7:0] _4963;
    wire [7:0] _4964;
    wire [7:0] _185;
    reg [7:0] _4952;
    wire [31:0] _5125;
    wire [30:0] _5118;
    wire [31:0] _5120;
    wire _5111;
    wire _5112;
    wire [31:0] _5114;
    wire [30:0] _5108;
    wire [31:0] _5110;
    wire [31:0] _5115;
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
    wire [7:0] _186;
    reg [7:0] _4852;
    wire [5:0] _4853;
    wire [5:0] _5104;
    wire _5105;
    wire _5106;
    wire [9:0] _5099;
    wire _5101;
    wire _5102;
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
    wire [7:0] _187;
    reg [7:0] _2103;
    wire _4082;
    wire _5098;
    wire _5103;
    wire _5107;
    wire [31:0] _5116;
    wire [31:0] _5117;
    wire _4999;
    wire _5000;
    wire [4:0] _4995;
    wire _4997;
    wire _4992;
    wire _4994;
    wire _4998;
    wire _5001;
    wire [7:0] _5002;
    wire [7:0] _5003;
    wire [7:0] _188;
    reg [7:0] _4991;
    wire [5:0] _5018;
    wire [5:0] _5013;
    wire [5:0] _5014;
    wire [5:0] _5015;
    wire [5:0] _5016;
    wire [5:0] _5007;
    wire [5:0] _5008;
    wire [5:0] _5009;
    wire [5:0] _5010;
    wire [5:0] _5011;
    wire [5:0] _5017;
    wire [5:0] _5019;
    wire [5:0] _5021;
    wire [5:0] _189;
    reg [5:0] g_left;
    wire _2143;
    wire _2144;
    wire _4169;
    wire _4168;
    wire _4170;
    wire _4171;
    wire [31:0] _5121;
    wire _2073;
    wire [31:0] _5122;
    wire [31:0] _5123;
    wire _5032;
    wire _5033;
    wire [4:0] _5028;
    wire _5030;
    wire _5025;
    wire _5027;
    wire _5031;
    wire _5034;
    wire [7:0] _5035;
    wire [7:0] _5036;
    wire [7:0] _190;
    reg [7:0] _5024;
    wire _5047;
    wire _5048;
    wire [4:0] _5043;
    wire _5045;
    wire _5040;
    wire _5042;
    wire _5046;
    wire _5049;
    wire [7:0] _5050;
    wire [7:0] _5051;
    wire [7:0] _191;
    reg [7:0] _5039;
    wire _5062;
    wire _5063;
    wire [4:0] _5058;
    wire _5060;
    wire _5055;
    wire _5057;
    wire _5061;
    wire _5064;
    wire [7:0] _5065;
    wire [7:0] _5066;
    wire [7:0] _192;
    reg [7:0] _5054;
    wire _5077;
    wire _5078;
    wire [4:0] _5073;
    wire _5075;
    wire _5070;
    wire _5072;
    wire _5076;
    wire _5079;
    wire [7:0] _5080;
    wire [7:0] _5081;
    wire [7:0] _193;
    reg [7:0] _5069;
    wire [31:0] _5091;
    wire _5088;
    wire _5089;
    wire [31:0] _5092;
    wire [30:0] _5085;
    wire [31:0] _5087;
    wire [31:0] _5093;
    wire [30:0] _5082;
    wire [31:0] _5084;
    wire [31:0] _5094;
    wire [31:0] _5095;
    wire [31:0] _5096;
    wire [31:0] _5097;
    wire [31:0] _5124;
    wire [31:0] _5126;
    wire [31:0] _5128;
    wire [31:0] _194;
    reg [31:0] g_crc;
    wire _4175;
    wire _4177;
    wire _4483;
    wire _4484;
    wire _5129;
    wire _5130;
    wire _5132;
    wire _5134;
    wire _195;
    reg g_last;
    wire _3603;
    wire _3600;
    wire _3604;
    wire _5136;
    wire _5137;
    wire _5138;
    wire _5140;
    wire _196;
    reg g_prev;
    wire _2226;
    wire _5141;
    wire _5142;
    wire _197;
    reg _2222;
    wire _2218;
    wire _5144;
    wire _5146;
    wire _5148;
    wire _198;
    reg _2216;
    wire _2212;
    wire _2213;
    wire _2217;
    wire _2219;
    wire _2223;
    wire _2211;
    wire _2227;
    wire _3605;
    wire _3606;
    wire _3607;
    wire [15:0] _5159;
    wire [15:0] _5150;
    wire [15:0] _5151;
    wire [15:0] _5152;
    wire [15:0] _5153;
    wire [15:0] _5154;
    wire [15:0] _5160;
    wire [15:0] _5162;
    wire [15:0] _199;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2138;
    wire _2145;
    wire [2:0] _5179;
    wire [2:0] _5180;
    wire [2:0] _5198;
    wire [2:0] _5200;
    wire [2:0] _200;
    reg [2:0] g_run;
    wire _2071;
    wire _5208;
    wire _5209;
    wire [4:0] _5204;
    wire _5206;
    wire _5201;
    wire _5203;
    wire _5207;
    wire _5210;
    wire [7:0] _5211;
    wire [7:0] _5212;
    wire [7:0] _201;
    reg [7:0] _2062;
    wire [1:0] _2063;
    wire _2065;
    wire _2066;
    wire _2072;
    wire _3512;
    wire _3513;
    wire _3516;
    wire _2055;
    wire _2056;
    reg _2052;
    wire _2053;
    wire _2045;
    wire _2044;
    wire _2043;
    wire _2042;
    wire _2041;
    wire _2040;
    wire _2039;
    wire _2038;
    wire [2:0] _2037;
    reg _2046;
    reg _2049;
    wire _2054;
    wire _2036;
    wire _2057;
    wire _2133;
    wire _2130;
    wire _2005;
    wire [17:0] _1982;
    wire [18:0] _1976;
    reg [18:0] _1979;
    wire _1980;
    wire _1981;
    wire [18:0] _1983;
    wire [17:0] _1974;
    wire _1972;
    wire _1973;
    wire [18:0] _1975;
    wire _1984;
    wire [17:0] _1969;
    wire _1964;
    wire _1963;
    wire _1965;
    wire [16:0] _1959;
    wire _1952;
    wire [1:0] _1953;
    wire [3:0] _1954;
    wire [7:0] _1955;
    wire [15:0] _1956;
    wire [16:0] _1957;
    wire [16:0] _1950;
    wire [16:0] _1958;
    wire _1943;
    wire _5293;
    wire _5290;
    wire _5291;
    wire _5292;
    wire _2008;
    wire _2009;
    wire [15:0] _1949;
    wire [15:0] _5276;
    wire [15:0] _5277;
    wire [15:0] _5278;
    wire [15:0] _5280;
    wire [15:0] _5282;
    wire _5259;
    wire [16:0] _5251;
    reg [16:0] _5254;
    wire [16:0] _5245;
    wire [16:0] _5247;
    reg [16:0] _5250;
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
    wire [7:0] _202;
    reg [7:0] _5215;
    wire [8:0] _5263;
    wire [7:0] _5265;
    wire [7:0] _5266;
    wire [7:0] _5267;
    wire [7:0] _5269;
    wire [7:0] _203;
    reg [7:0] _5236;
    wire [8:0] _5262;
    wire [8:0] _5264;
    wire _5270;
    wire _5271;
    wire _5272;
    wire _5274;
    wire _204;
    reg g_extra_0;
    wire [16:0] _5255;
    wire [16:0] _5241;
    wire _5256;
    wire _2011;
    wire _2012;
    wire _5239;
    wire _5238;
    wire _5240;
    wire _5257;
    wire _5260;
    wire _5237;
    wire _5261;
    wire [15:0] _5284;
    wire _5232;
    wire _5229;
    wire _5228;
    wire _5230;
    wire _5231;
    wire _5233;
    wire [15:0] _5285;
    wire [15:0] _5287;
    wire [15:0] _205;
    reg [15:0] g_ph;
    wire _2007;
    wire _1937;
    wire _1936;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _1932;
    wire _1931;
    wire _1930;
    reg _1938;
    reg _1941;
    wire _1942;
    wire _1961;
    wire _1962;
    wire _2010;
    wire [17:0] _2001;
    wire _1999;
    wire _2000;
    wire [18:0] _2002;
    wire [17:0] _1997;
    wire [14:0] _1988;
    wire [15:0] _1989;
    reg [15:0] _1992;
    wire [18:0] _1994;
    wire _1995;
    wire _1996;
    wire [18:0] _1998;
    wire _2003;
    wire _5288;
    wire _5289;
    wire _5294;
    wire _5296;
    wire _206;
    reg g_hoff;
    wire _1944;
    wire [16:0] _1960;
    wire [18:0] _1966;
    wire _1967;
    wire _1968;
    wire [18:0] _1970;
    wire [17:0] _1925;
    wire [18:0] _1918;
    wire _5304;
    wire _5305;
    wire [4:0] _5300;
    wire _5302;
    wire _5297;
    wire _5299;
    wire _5303;
    wire _5306;
    wire [7:0] _5307;
    wire [7:0] _5308;
    wire [7:0] _207;
    reg [7:0] _1909;
    wire _5316;
    wire _5317;
    wire [4:0] _5312;
    wire _5314;
    wire _5309;
    wire _5311;
    wire _5315;
    wire _5318;
    wire [7:0] _5319;
    wire [7:0] _5320;
    wire [7:0] _208;
    reg [7:0] _1906;
    wire [15:0] _1910;
    wire [14:0] _1911;
    wire [15:0] _1912;
    wire [18:0] _1913;
    wire [16:0] _1914;
    wire [18:0] _1916;
    wire [18:0] _1919;
    reg [18:0] _1922;
    wire _1923;
    wire _1924;
    wire [18:0] _1926;
    wire _1971;
    wire _1985;
    wire _686;
    wire _1900;
    wire _1899;
    wire _1901;
    wire _1986;
    wire _2004;
    wire _2006;
    wire _2129;
    wire _2131;
    wire _2134;
    wire [1:0] _1893;
    wire _1895;
    wire _1896;
    wire _1897;
    wire _1889;
    reg _1886;
    wire _1879;
    wire _1878;
    wire _1877;
    wire _1876;
    wire _1875;
    wire _1874;
    wire _1873;
    wire _1872;
    wire _5328;
    wire _5329;
    wire [4:0] _5324;
    wire _5326;
    wire _5321;
    wire _5323;
    wire _5327;
    wire _5330;
    wire [7:0] _5331;
    wire [7:0] _5332;
    wire [7:0] _209;
    reg [7:0] _1870;
    wire [2:0] _1871;
    reg _1880;
    reg _1883;
    wire _1887;
    wire _1888;
    wire _1890;
    wire _1898;
    wire _2135;
    wire _1867;
    wire _2136;
    wire _2127;
    wire _5571;
    wire _2353;
    wire _5403;
    wire _5404;
    wire _5400;
    wire _5401;
    wire _5405;
    wire _5407;
    wire _1458;
    wire [11:0] _5358;
    wire [11:0] _5359;
    wire [11:0] _5360;
    wire [11:0] _5361;
    wire [11:0] _5347;
    wire [11:0] _5348;
    wire [11:0] _5362;
    wire [11:0] _210;
    reg [11:0] _5342;
    wire [11:0] _5366;
    wire [11:0] _5367;
    wire [7:0] _5343;
    wire [15:0] _5344;
    wire [11:0] _5345;
    wire [11:0] _5363;
    wire [11:0] _5364;
    wire [11:0] _5365;
    wire [11:0] _5368;
    wire [11:0] _211;
    reg [11:0] _1445;
    wire [12:0] _1446;
    wire _1452;
    wire _1453;
    wire _5374;
    wire _5375;
    wire _5370;
    wire _5372;
    wire _5376;
    wire _212;
    reg _1442;
    wire _5380;
    wire _213;
    reg _5379;
    wire _5381;
    wire _5382;
    wire _214;
    reg _2720;
    wire _5383;
    wire _215;
    wire _1454;
    wire _1455;
    wire _1456;
    wire _5387;
    wire _5388;
    wire _5385;
    wire _5389;
    wire _216;
    reg _5355;
    wire _5356;
    wire _5351;
    wire _5349;
    wire _5352;
    wire _5357;
    wire _5396;
    wire _5397;
    wire _1431;
    wire _1432;
    wire _5392;
    wire _5338;
    wire _5334;
    wire _5335;
    wire _5336;
    wire _5339;
    wire _5394;
    wire _5398;
    wire _217;
    reg _1439;
    wire _1457;
    wire _1459;
    wire _5409;
    wire _5411;
    wire _218;
    reg _2390;
    wire _2385;
    wire _2386;
    wire _2382;
    wire _2383;
    wire _2384;
    wire _2387;
    wire f_pkt_gh;
    wire _5551;
    wire _5549;
    wire _5543;
    wire _2377;
    wire _2378;
    wire _1824;
    wire _1825;
    wire [12:0] _1819;
    wire _5419;
    wire _5420;
    wire [4:0] _5415;
    wire _5417;
    wire _5412;
    wire _5414;
    wire _5418;
    wire _5421;
    wire [7:0] _5422;
    wire [7:0] _5423;
    wire [7:0] _219;
    reg [7:0] _1815;
    wire _5431;
    wire _5432;
    wire [4:0] _5427;
    wire _5429;
    wire _5424;
    wire _5426;
    wire _5430;
    wire _5433;
    wire [7:0] _5434;
    wire [7:0] _5435;
    wire [7:0] _220;
    reg [7:0] _1812;
    wire [15:0] _1816;
    wire [11:0] _1817;
    wire [12:0] _1818;
    wire [12:0] f_pkt_addr1;
    wire _1821;
    wire _1822;
    wire _5443;
    wire _5444;
    wire [4:0] _5439;
    wire _5441;
    wire _5436;
    wire _5438;
    wire _5442;
    wire _5445;
    wire [7:0] _5446;
    wire [7:0] _5447;
    wire [7:0] _221;
    reg [7:0] _1806;
    wire [15:0] _1807;
    wire [11:0] _1808;
    wire [11:0] _5461;
    wire [11:0] _5458;
    wire _5456;
    wire [11:0] _5459;
    wire _1797;
    wire f_pkt_wr1;
    wire _5449;
    wire _5451;
    wire _5453;
    wire _222;
    reg f_pkt_wv1;
    wire _1776;
    wire _1799;
    wire _1771;
    wire _1765;
    wire [2:0] _1759;
    wire _1754;
    wire g_tx_bit_0;
    wire _1755;
    wire _1756;
    wire _1757;
    wire [2:0] _1760;
    wire _1762;
    wire _1763;
    wire _1724;
    wire _1764;
    wire _1766;
    reg _1769;
    wire _1720;
    wire _1721;
    wire _1770;
    wire f_pkt_push1;
    wire _1800;
    wire f_pkt_acc1;
    wire [11:0] _5462;
    wire [11:0] _5464;
    wire [11:0] _223;
    reg [11:0] _1803;
    wire _1809;
    wire _1823;
    wire _1826;
    wire _5471;
    wire _5473;
    wire _5475;
    wire _224;
    reg _2373;
    wire _2374;
    wire _2369;
    wire _5477;
    wire _5479;
    wire _225;
    reg _2362;
    wire _2358;
    wire _2359;
    wire _2363;
    wire _2365;
    wire _2370;
    wire _2375;
    wire f_pkt_tx_req1;
    wire _2379;
    wire _2198;
    wire _2199;
    wire [12:0] _2193;
    wire _5487;
    wire _5488;
    wire [4:0] _5483;
    wire _5485;
    wire _5480;
    wire _5482;
    wire _5486;
    wire _5489;
    wire [7:0] _5490;
    wire [7:0] _5491;
    wire [7:0] _226;
    reg [7:0] _2189;
    wire _5499;
    wire _5500;
    wire [4:0] _5495;
    wire _5497;
    wire _5492;
    wire _5494;
    wire _5498;
    wire _5501;
    wire [7:0] _5502;
    wire [7:0] _5503;
    wire [7:0] _227;
    reg [7:0] _2186;
    wire [15:0] _2190;
    wire [11:0] _2191;
    wire [12:0] _2192;
    wire [12:0] f_pkt_addr0;
    wire _2195;
    wire _2196;
    wire _5511;
    wire _5512;
    wire [4:0] _5507;
    wire _5509;
    wire _5504;
    wire _5506;
    wire _5510;
    wire _5513;
    wire [7:0] _5514;
    wire [7:0] _5515;
    wire [7:0] _228;
    reg [7:0] _2180;
    wire [15:0] _2181;
    wire [11:0] _2182;
    wire [11:0] _5523;
    wire [11:0] _5520;
    wire _5518;
    wire [11:0] _5521;
    wire [11:0] _5524;
    wire [11:0] _5526;
    wire [11:0] _229;
    reg [11:0] _2177;
    wire _2183;
    wire _2197;
    wire _2200;
    wire _2348;
    wire _2343;
    wire _2338;
    wire _5534;
    wire _5536;
    wire _230;
    reg _2336;
    wire _2332;
    wire _2333;
    wire _2337;
    wire _2339;
    wire _2344;
    wire _2349;
    wire f_pkt_tx_req0;
    wire _2355;
    wire _2356;
    wire _2357;
    wire f_pkt_g1;
    wire [1:0] _5539;
    wire [1:0] _5541;
    wire [1:0] _231;
    reg [1:0] _1795;
    wire _2171;
    wire _1791;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2169;
    wire _2173;
    wire _2164;
    wire f_pkt_push0;
    wire _2174;
    wire f_pkt_acc0;
    wire _5545;
    wire _5547;
    wire _232;
    reg f_pkt_wv0;
    wire _2351;
    wire _2352;
    wire _5548;
    wire _5550;
    wire _5552;
    wire _5554;
    wire _233;
    reg _1779;
    wire _2330;
    wire _1781;
    wire f_fetch_rd;
    wire _1783;
    wire _1790;
    wire _2329;
    wire _2331;
    wire f_pkt_g0;
    wire _5555;
    wire _5557;
    wire _5559;
    wire _234;
    reg _2347;
    wire _5564;
    wire _5560;
    wire _5561;
    wire _5562;
    wire _5566;
    wire _5517;
    wire _5568;
    wire _5530;
    wire _5528;
    wire _5531;
    wire _5532;
    wire _5570;
    wire _235;
    reg _2342;
    wire _5572;
    wire _236;
    wire _2122;
    wire _5580;
    wire _5581;
    wire [4:0] _5576;
    wire _5578;
    wire _5573;
    wire _5575;
    wire _5579;
    wire _5582;
    wire [7:0] _5583;
    wire [7:0] _5584;
    wire [7:0] _237;
    reg [7:0] _2120;
    wire _2121;
    wire _2123;
    wire _1892;
    wire _2124;
    wire _2125;
    wire _2126;
    wire _2128;
    wire _2137;
    wire _3517;
    wire _3523;
    wire _3527;
    wire _3544;
    wire _3509;
    wire _3507;
    wire _3510;
    wire _5585;
    wire _5586;
    wire _238;
    wire _5588;
    wire [4:0] _5591;
    wire [4:0] _239;
    reg [4:0] _4254;
    reg [7:0] _4459;
    wire _4514;
    wire _4515;
    wire [7:0] _4516;
    wire _240;
    wire _3536;
    wire _3534;
    wire _3535;
    wire _3537;
    wire [7:0] _4518;
    wire [6:0] _1855;
    wire [7:0] _1856;
    wire [6:0] _1835;
    wire [7:0] _1854;
    wire [7:0] _1857;
    wire [7:0] _5596;
    wire [7:0] _5597;
    wire [7:0] _5598;
    wire [7:0] _5599;
    wire [7:0] _5592;
    wire [7:0] _5593;
    wire [7:0] _5594;
    wire [7:0] _5595;
    wire [7:0] _5600;
    wire [7:0] _241;
    reg [7:0] g_byte_0;
    wire [7:0] _4519;
    wire _4520;
    wire [7:0] _4528;
    wire _1834;
    wire [7:0] _4529;
    wire _4530;
    wire [2:0] _5608;
    wire [5:0] _1711;
    wire [5:0] _1707;
    wire _1712;
    wire _1713;
    wire [9:0] _1703;
    wire _1705;
    wire _1706;
    wire _1714;
    wire _1715;
    wire [2:0] _5609;
    wire [2:0] _5610;
    wire [2:0] _5611;
    wire [2:0] _5612;
    wire [2:0] _5602;
    wire [2:0] _5603;
    wire [2:0] _5604;
    wire [2:0] _5605;
    wire [2:0] _5606;
    wire [2:0] _5613;
    wire [2:0] _5615;
    wire [2:0] _242;
    reg [2:0] g_bitpos_0;
    reg _4538;
    wire _4036;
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
    wire [7:0] _243;
    reg [7:0] _5618;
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
    wire [7:0] _244;
    reg [7:0] _5633;
    wire _5656;
    wire _5657;
    wire [4:0] _5652;
    wire _5654;
    wire _5649;
    wire _5651;
    wire _5655;
    wire _5658;
    wire [7:0] _5659;
    wire [7:0] _5660;
    wire [7:0] _245;
    reg [7:0] _5648;
    wire _5671;
    wire _5672;
    wire [4:0] _5667;
    wire _5669;
    wire _5664;
    wire _5666;
    wire _5670;
    wire _5673;
    wire [7:0] _5674;
    wire [7:0] _5675;
    wire [7:0] _246;
    reg [7:0] _5663;
    wire [31:0] _5836;
    wire [30:0] _5829;
    wire [31:0] _5831;
    wire _5822;
    wire _5823;
    wire [31:0] _5825;
    wire [30:0] _5819;
    wire [31:0] _5821;
    wire [31:0] _5826;
    wire _5683;
    wire _5684;
    wire [4:0] _5679;
    wire _5681;
    wire _5676;
    wire _5678;
    wire _5682;
    wire _5685;
    wire [7:0] _5686;
    wire [7:0] _5687;
    wire [7:0] _247;
    reg [7:0] _4701;
    wire [5:0] _4702;
    wire [5:0] _5815;
    wire _5816;
    wire _5817;
    wire [9:0] _5810;
    wire _5812;
    wire _5813;
    wire _5695;
    wire _5696;
    wire [4:0] _5691;
    wire _5693;
    wire _5688;
    wire _5690;
    wire _5694;
    wire _5697;
    wire [7:0] _5698;
    wire [7:0] _5699;
    wire [7:0] _248;
    reg [7:0] _1710;
    wire _3942;
    wire _5809;
    wire _5814;
    wire _5818;
    wire [31:0] _5827;
    wire _1681;
    wire _1702;
    wire [31:0] _5828;
    wire _5710;
    wire _5711;
    wire [4:0] _5706;
    wire _5708;
    wire _5703;
    wire _5705;
    wire _5709;
    wire _5712;
    wire [7:0] _5713;
    wire [7:0] _5714;
    wire [7:0] _249;
    reg [7:0] _5702;
    wire [5:0] _5729;
    wire [5:0] _5724;
    wire [5:0] _5725;
    wire [5:0] _5726;
    wire [5:0] _5727;
    wire [5:0] _5718;
    wire [5:0] _5719;
    wire [5:0] _5720;
    wire [5:0] _5721;
    wire [5:0] _5722;
    wire [5:0] _5728;
    wire [5:0] _5730;
    wire [5:0] _5732;
    wire [5:0] _250;
    reg [5:0] g_left_0;
    wire _1750;
    wire _1751;
    wire _4029;
    wire _4028;
    wire _4030;
    wire _4031;
    wire [31:0] _5832;
    wire _1680;
    wire [31:0] _5833;
    wire [31:0] _5834;
    wire _5743;
    wire _5744;
    wire [4:0] _5739;
    wire _5741;
    wire _5736;
    wire _5738;
    wire _5742;
    wire _5745;
    wire [7:0] _5746;
    wire [7:0] _5747;
    wire [7:0] _251;
    reg [7:0] _5735;
    wire _5758;
    wire _5759;
    wire [4:0] _5754;
    wire _5756;
    wire _5751;
    wire _5753;
    wire _5757;
    wire _5760;
    wire [7:0] _5761;
    wire [7:0] _5762;
    wire [7:0] _252;
    reg [7:0] _5750;
    wire _5773;
    wire _5774;
    wire [4:0] _5769;
    wire _5771;
    wire _5766;
    wire _5768;
    wire _5772;
    wire _5775;
    wire [7:0] _5776;
    wire [7:0] _5777;
    wire [7:0] _253;
    reg [7:0] _5765;
    wire _5788;
    wire _5789;
    wire [4:0] _5784;
    wire _5786;
    wire _5781;
    wire _5783;
    wire _5787;
    wire _5790;
    wire [7:0] _5791;
    wire [7:0] _5792;
    wire [7:0] _254;
    reg [7:0] _5780;
    wire [31:0] _5802;
    wire _5799;
    wire _5800;
    wire [31:0] _5803;
    wire [30:0] _5796;
    wire [31:0] _5798;
    wire [31:0] _5804;
    wire [30:0] _5793;
    wire [31:0] _5795;
    wire [31:0] _5805;
    wire [31:0] _5806;
    wire [31:0] _5807;
    wire [31:0] _5808;
    wire [31:0] _5835;
    wire [31:0] _5837;
    wire [31:0] _5839;
    wire [31:0] _255;
    reg [31:0] g_crc_0;
    wire _4035;
    wire _4037;
    wire _4539;
    wire _4540;
    wire _5840;
    wire _5841;
    wire _5843;
    wire _5845;
    wire _256;
    reg g_last_0;
    wire _3642;
    wire _3639;
    wire _3643;
    wire _5847;
    wire _5848;
    wire _5849;
    wire _5851;
    wire _257;
    reg g_prev_0;
    wire _1852;
    wire _5852;
    wire _5853;
    wire _258;
    reg _1848;
    wire _1844;
    wire _5855;
    wire _5857;
    wire _5859;
    wire _259;
    reg _1842;
    wire _1838;
    wire _1839;
    wire _1843;
    wire _1845;
    wire _1849;
    wire _1837;
    wire _1853;
    wire _3644;
    wire _3645;
    wire _3646;
    wire [15:0] _5870;
    wire [15:0] _5861;
    wire [15:0] _5862;
    wire [15:0] _5863;
    wire [15:0] _5864;
    wire [15:0] _5865;
    wire [15:0] _5871;
    wire [15:0] _5873;
    wire [15:0] _260;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1745;
    wire _1752;
    wire [2:0] _5890;
    wire [2:0] _5891;
    wire [2:0] _5909;
    wire [2:0] _5911;
    wire [2:0] _261;
    reg [2:0] g_run_0;
    wire _1678;
    wire _5919;
    wire _5920;
    wire [4:0] _5915;
    wire _5917;
    wire _5912;
    wire _5914;
    wire _5918;
    wire _5921;
    wire [7:0] _5922;
    wire [7:0] _5923;
    wire [7:0] _262;
    reg [7:0] _1669;
    wire [1:0] _1670;
    wire _1672;
    wire _1673;
    wire _1679;
    wire _3528;
    wire _3529;
    wire _3532;
    wire _1662;
    wire _1663;
    reg _1659;
    wire _1660;
    wire _1652;
    wire _1651;
    wire _1650;
    wire _1649;
    wire _1648;
    wire _1647;
    wire _1646;
    wire _1645;
    wire [2:0] _1644;
    reg _1653;
    reg _1656;
    wire _1661;
    wire _1643;
    wire _1664;
    wire _1740;
    wire _1618;
    wire _1619;
    wire _1737;
    wire _1736;
    wire _1738;
    wire _1741;
    wire _1742;
    wire _1743;
    wire _1734;
    wire _1733;
    wire _1735;
    wire _1744;
    wire _3533;
    wire _3539;
    wire _5924;
    wire _5925;
    wire _5926;
    wire _5930;
    wire _5455;
    wire _5932;
    wire _5468;
    wire _5466;
    wire _5469;
    wire _5470;
    wire _5934;
    wire _263;
    reg _2368;
    wire _5936;
    wire _264;
    wire _1729;
    wire _5944;
    wire _5945;
    wire [4:0] _5940;
    wire _5942;
    wire _5937;
    wire _5939;
    wire _5943;
    wire _5946;
    wire [7:0] _5947;
    wire [7:0] _5948;
    wire [7:0] _265;
    reg [7:0] _1727;
    wire _1728;
    wire _1730;
    wire _1731;
    wire _1732;
    wire _4583;
    wire _4582;
    wire _4584;
    wire _4585;
    wire _4587;
    wire [15:0] _5959;
    wire [15:0] _5961;
    wire [15:0] _266;
    reg [15:0] g_ph_0;
    wire _1614;
    wire _1544;
    wire _1543;
    wire _1542;
    wire _1541;
    wire _1540;
    wire _1539;
    wire _1538;
    wire [7:0] _268;
    reg [7:0] _1536;
    wire _1537;
    reg _1545;
    reg _1548;
    wire _1549;
    wire _1568;
    wire _1569;
    wire _1617;
    wire [17:0] _1608;
    wire _1606;
    wire _1607;
    wire [18:0] _1609;
    wire [17:0] _1604;
    wire [14:0] _1595;
    wire [15:0] _1596;
    reg [15:0] _1599;
    wire [18:0] _1601;
    wire _1602;
    wire _1603;
    wire [18:0] _1605;
    wire _1610;
    wire _5962;
    wire _5963;
    wire _5968;
    wire _5970;
    wire _269;
    reg g_hoff_0;
    wire _1551;
    wire [16:0] _1567;
    wire [18:0] _1573;
    wire _1574;
    wire _1575;
    wire [18:0] _1577;
    wire [17:0] _1529;
    wire [18:0] _1522;
    wire _5978;
    wire _5979;
    wire [4:0] _5974;
    wire _5976;
    wire _5971;
    wire _5973;
    wire _5977;
    wire _5980;
    wire [7:0] _5981;
    wire [7:0] _5982;
    wire [7:0] _270;
    reg [7:0] _1513;
    wire _5990;
    wire _5991;
    wire [4:0] _5986;
    wire _5988;
    wire _5983;
    wire _5985;
    wire _5989;
    wire _5992;
    wire [7:0] _5993;
    wire [7:0] _5994;
    wire [7:0] _271;
    reg [7:0] _1510;
    wire [15:0] _1514;
    wire [14:0] _1515;
    wire [15:0] _1516;
    wire [18:0] _1517;
    wire [16:0] _1518;
    wire [18:0] _1520;
    wire [18:0] _1523;
    reg [18:0] _1526;
    wire _1527;
    wire _1528;
    wire [18:0] _1530;
    wire _1578;
    wire _1592;
    wire _700;
    wire _1504;
    wire _1503;
    wire _1505;
    wire _1593;
    wire _1611;
    wire _1613;
    wire _1639;
    wire [1:0] _1497;
    wire _1499;
    wire _1500;
    wire _1501;
    wire _1493;
    reg _1490;
    wire _1483;
    wire _1482;
    wire _1481;
    wire _1480;
    wire _1479;
    wire _1478;
    wire _1477;
    wire _1476;
    wire _6002;
    wire _6003;
    wire [4:0] _5998;
    wire _6000;
    wire _5995;
    wire _5997;
    wire _6001;
    wire _6004;
    wire [7:0] _6005;
    wire [7:0] _6006;
    wire [7:0] _272;
    reg [7:0] _1474;
    wire [2:0] _1475;
    reg _1484;
    reg _1487;
    wire _1491;
    wire _1492;
    wire _1494;
    wire _1502;
    wire _1642;
    wire _1471;
    wire _1665;
    wire _6014;
    wire _6015;
    wire [4:0] _6010;
    wire _6012;
    wire _6007;
    wire _6009;
    wire _6013;
    wire _6016;
    wire [7:0] _6017;
    wire [7:0] _6018;
    wire [7:0] _273;
    reg [7:0] _1468;
    wire _1469;
    wire _1465;
    wire _1470;
    wire _1666;
    wire [1:0] _6080;
    wire _1723;
    wire [1:0] _6082;
    wire _5716;
    wire [1:0] _6089;
    wire _3616;
    wire [1:0] _6096;
    wire _3384;
    wire _3385;
    wire [1:0] _6098;
    wire [1:0] _274;
    reg [1:0] g_mode;
    wire _1496;
    wire _2364;
    wire [1:0] _6099;
    wire [1:0] _275;
    wire _6107;
    wire _6108;
    wire [4:0] _6103;
    wire _6105;
    wire _6100;
    wire _6102;
    wire _6106;
    wire _6109;
    wire [7:0] _6110;
    wire _3755;
    wire _3756;
    wire [7:0] _6111;
    wire [7:0] _276;
    reg [7:0] _1864;
    wire _1865;
    wire _3578;
    wire _3579;
    wire _3581;
    wire _3583;
    wire _3587;
    wire _3588;
    wire _3591;
    wire [1:0] _6125;
    wire [1:0] _6177;
    wire _2116;
    wire [1:0] _6179;
    wire _5005;
    wire [1:0] _6186;
    wire _3577;
    wire [1:0] _6193;
    wire [2:0] _2482;
    wire [2:0] _2481;
    wire [2:0] _2480;
    wire [2:0] _2479;
    reg [2:0] _2483;
    wire _2475;
    wire _2474;
    wire _2473;
    wire _2472;
    reg _2476;
    wire _6112;
    wire _6113;
    wire [2:0] _6115;
    wire [2:0] _277;
    wire _3342;
    wire _3343;
    wire [1:0] _6195;
    wire [1:0] _278;
    reg [1:0] g_mode_0;
    wire _1861;
    wire _1866;
    wire _2059;
    wire _2074;
    wire _2095;
    wire _2108;
    wire _2114;
    wire _2163;
    wire _3335;
    wire _4227;
    wire [5:0] _6198;
    wire _6197;
    wire [5:0] _6199;
    wire [5:0] _6200;
    wire [5:0] _279;
    reg [5:0] _1270;
    wire _3336;
    wire _4228;
    wire _280;
    wire _4263;
    wire _4265;
    wire _6201;
    wire [5:0] _6207;
    reg [5:0] _6210;
    wire [5:0] _281;
    wire _658;
    wire [7:0] _6212;
    wire [1:0] _3504;
    wire [1:0] _3502;
    wire [1:0] _3501;
    wire [1:0] _3500;
    wire [1:0] _3499;
    reg [1:0] _3503;
    wire [1:0] _3505;
    reg [7:0] _6224;
    wire [7:0] _6225;
    wire [7:0] _282;
    reg [7:0] _651;
    wire _652;
    wire [7:0] _6236;
    wire [7:0] _6235;
    wire [7:0] _6234;
    wire [1:0] _6231;
    wire [111:0] _788;
    wire [1:0] _6229;
    wire [111:0] _782;
    wire [1:0] _6228;
    wire [1:0] _6227;
    wire [1:0] _6226;
    reg [1:0] _6230;
    wire [1:0] _6232;
    reg [7:0] _6237;
    wire [7:0] _6238;
    wire [7:0] _283;
    reg [7:0] _646;
    wire _648;
    wire [3:0] _893;
    reg _894;
    wire _896;
    wire [15:0] _888;
    wire _890;
    wire [15:0] _879;
    wire [16:0] _880;
    wire [16:0] _881;
    reg [16:0] _884;
    wire _885;
    wire _886;
    wire [15:0] _875;
    wire _877;
    wire [2:0] _606;
    wire [2:0] _6253;
    wire _6249;
    wire _6250;
    wire _6247;
    wire _6251;
    wire [2:0] _6254;
    wire _6244;
    wire _6245;
    wire _6243;
    wire _6246;
    wire [2:0] _6256;
    wire _6240;
    wire [2:0] _6242;
    wire _6239;
    wire [2:0] _6257;
    wire [2:0] _284;
    reg [2:0] _602;
    wire _604;
    wire [2:0] _607;
    wire _597;
    wire _598;
    wire _596;
    wire _599;
    wire [2:0] _609;
    wire _593;
    wire _594;
    wire [2:0] _610;
    wire _859;
    wire [2:0] _861;
    wire [2:0] _585;
    wire [2:0] _6272;
    wire _6268;
    wire _6269;
    wire _6266;
    wire _6270;
    wire [2:0] _6273;
    wire _6263;
    wire _6264;
    wire _6262;
    wire _6265;
    wire [2:0] _6275;
    wire _6259;
    wire [2:0] _6261;
    wire _6258;
    wire [2:0] _6276;
    wire [2:0] _285;
    reg [2:0] _581;
    wire _583;
    wire [2:0] _586;
    wire _576;
    wire _577;
    wire _575;
    wire _578;
    wire [2:0] _588;
    wire _572;
    wire _573;
    wire [2:0] _589;
    wire _856;
    wire [2:0] _858;
    wire _862;
    wire [2:0] _863;
    wire [2:0] _562;
    wire [2:0] _6291;
    wire _6287;
    wire _6288;
    wire _6285;
    wire _6289;
    wire [2:0] _6292;
    wire _6282;
    wire _6283;
    wire _6281;
    wire _6284;
    wire [2:0] _6294;
    wire _6278;
    wire [2:0] _6280;
    wire _6277;
    wire [2:0] _6295;
    wire [2:0] _286;
    reg [2:0] _558;
    wire _560;
    wire [2:0] _563;
    wire _553;
    wire _554;
    wire _552;
    wire _555;
    wire [2:0] _565;
    wire _549;
    wire _550;
    wire [2:0] _566;
    wire _851;
    wire [2:0] _853;
    wire [2:0] _541;
    wire [2:0] _6310;
    wire _6306;
    wire _6307;
    wire _6304;
    wire _6308;
    wire [2:0] _6311;
    wire _6301;
    wire _6302;
    wire _6300;
    wire _6303;
    wire [2:0] _6313;
    wire _6297;
    wire [2:0] _6299;
    wire _6296;
    wire [2:0] _6314;
    wire [2:0] _287;
    reg [2:0] _537;
    wire _539;
    wire [2:0] _542;
    wire _532;
    wire _533;
    wire _531;
    wire _534;
    wire [2:0] _544;
    wire _528;
    wire _529;
    wire [2:0] _545;
    wire _848;
    wire [2:0] _850;
    wire _854;
    wire [2:0] _855;
    wire _864;
    wire [2:0] _865;
    wire [2:0] _516;
    wire [2:0] _6329;
    wire _6325;
    wire _6326;
    wire _6323;
    wire _6327;
    wire [2:0] _6330;
    wire _6320;
    wire _6321;
    wire _6319;
    wire _6322;
    wire [2:0] _6332;
    wire _6316;
    wire [2:0] _6318;
    wire _6315;
    wire [2:0] _6333;
    wire [2:0] _288;
    reg [2:0] _512;
    wire _514;
    wire [2:0] _517;
    wire _507;
    wire _508;
    wire _506;
    wire _509;
    wire [2:0] _519;
    wire _503;
    wire _504;
    wire [2:0] _520;
    wire _841;
    wire [2:0] _843;
    wire [2:0] _495;
    wire [2:0] _6348;
    wire _6344;
    wire _6345;
    wire _6342;
    wire _6346;
    wire [2:0] _6349;
    wire _6339;
    wire _6340;
    wire _6338;
    wire _6341;
    wire [2:0] _6351;
    wire _6335;
    wire [2:0] _6337;
    wire _6334;
    wire [2:0] _6352;
    wire [2:0] _289;
    reg [2:0] _491;
    wire _493;
    wire [2:0] _496;
    wire _486;
    wire _487;
    wire _485;
    wire _488;
    wire [2:0] _498;
    wire _482;
    wire _483;
    wire [2:0] _499;
    wire _838;
    wire [2:0] _840;
    wire _844;
    wire [2:0] _845;
    wire [2:0] _472;
    wire [2:0] _6367;
    wire _6363;
    wire _6364;
    wire _6361;
    wire _6365;
    wire [2:0] _6368;
    wire _6358;
    wire _6359;
    wire _6357;
    wire _6360;
    wire [2:0] _6370;
    wire _6354;
    wire [2:0] _6356;
    wire _6353;
    wire [2:0] _6371;
    wire [2:0] _290;
    reg [2:0] _468;
    wire _470;
    wire [2:0] _473;
    wire _463;
    wire _464;
    wire _462;
    wire _465;
    wire [2:0] _475;
    wire _459;
    wire _460;
    wire [2:0] _476;
    wire _833;
    wire [2:0] _835;
    wire [2:0] _451;
    wire [2:0] _6386;
    wire _6382;
    wire _6383;
    wire _6380;
    wire _6384;
    wire [2:0] _6387;
    wire _6377;
    wire _6378;
    wire _6376;
    wire _6379;
    wire [2:0] _6389;
    wire _6373;
    wire [2:0] _6375;
    wire _6372;
    wire [2:0] _6390;
    wire [2:0] _291;
    reg [2:0] _447;
    wire _449;
    wire [2:0] _452;
    wire _442;
    wire _443;
    wire _441;
    wire _444;
    wire [2:0] _454;
    wire _438;
    wire _439;
    wire [2:0] _455;
    wire [7:0] _829;
    wire _830;
    wire [2:0] _832;
    wire _836;
    wire [2:0] _837;
    wire _846;
    wire [2:0] _847;
    wire _866;
    wire [2:0] _867;
    wire [16:0] _868;
    wire _6393;
    wire [127:0] _6394;
    wire _6391;
    wire [127:0] _6395;
    wire [127:0] _292;
    reg [127:0] _360;
    wire _427;
    wire _428;
    wire [127:0] _429;
    wire _6398;
    wire [127:0] _6399;
    wire _6396;
    wire [127:0] _6400;
    wire [127:0] _293;
    reg [127:0] _357;
    wire _423;
    wire _424;
    wire [127:0] _425;
    wire _6403;
    wire [127:0] _6404;
    wire _6401;
    wire [127:0] _6405;
    wire [127:0] _294;
    reg [127:0] _354;
    wire _419;
    wire _420;
    wire [127:0] _421;
    wire _415;
    wire _416;
    wire [127:0] _417;
    wire [511:0] _430;
    wire [111:0] _825;
    wire [15:0] _826;
    wire [16:0] _827;
    wire [16:0] _869;
    reg [16:0] _872;
    wire [16:0] _824;
    wire _873;
    wire _874;
    wire _878;
    wire _887;
    wire [15:0] _6433;
    wire _6429;
    wire _6430;
    wire _6431;
    wire [15:0] _6434;
    wire _6413;
    wire _6414;
    wire [15:0] _6436;
    wire [15:0] _6438;
    wire [15:0] _295;
    reg [15:0] _403;
    wire [15:0] _6450;
    wire _6446;
    wire _6447;
    wire [8:0] _6425;
    wire _6426;
    wire [5:0] _6423;
    wire [5:0] _6422;
    wire _6424;
    wire [8:0] _6417;
    wire [8:0] _6439;
    wire [8:0] _6440;
    wire [8:0] _6442;
    wire [8:0] _296;
    reg [8:0] _6418;
    wire [2:0] _6419;
    wire _6421;
    wire [1:0] _6415;
    reg _6427;
    wire _6448;
    wire [15:0] _6451;
    wire _6443;
    wire _6444;
    wire [15:0] _6453;
    wire [15:0] _6455;
    wire [15:0] _297;
    reg [15:0] _400;
    wire [1:0] _820;
    reg [15:0] _821;
    wire _823;
    wire _891;
    reg [7:0] _385;
    wire [7:0] f_chg_now;
    wire _6457;
    wire [7:0] _6459;
    wire _6456;
    wire [7:0] _6460;
    wire [7:0] _6462;
    wire [7:0] _298;
    reg [7:0] _382;
    wire [7:0] f_changed_all;
    wire [7:0] _814;
    wire _816;
    wire _817;
    wire [7:0] f_chgmask1;
    wire _813;
    wire _818;
    wire [7:0] _807;
    wire [7:0] _805;
    wire [7:0] _300;
    reg [7:0] _366;
    reg [7:0] _369;
    wire [7:0] _806;
    wire [7:0] _808;
    wire _810;
    wire [111:0] _776;
    wire f_valid1;
    wire _811;
    wire _819;
    wire _892;
    wire _897;
    wire _936;
    wire _937;
    wire _941;
    wire f_fire1;
    wire [1:0] _1085;
    wire [1:0] f_winner;
    reg [2:0] _6410;
    wire [2:0] _6412;
    wire _6463;
    wire _2443;
    wire f_in_fetch;
    wire _2444;
    wire _2445;
    wire _6464;
    wire [15:0] _6473;
    wire [15:0] _6475;
    wire [15:0] _301;
    reg [15:0] _397;
    wire [1:0] _2654;
    reg [15:0] _2655;
    wire [15:0] _2653;
    wire _2656;
    wire [63:0] _771;
    wire _2651;
    wire _2649;
    wire _2650;
    wire _2652;
    wire _2657;
    wire _2662;
    wire _2684;
    wire f_viol_now;
    wire [2:0] _6481;
    wire [2:0] _6484;
    wire _6477;
    wire [2:0] _6485;
    wire _6476;
    wire [2:0] _6488;
    wire [2:0] _6490;
    wire [2:0] _302;
    reg [2:0] f_beat;
    wire _6493;
    wire [127:0] _6494;
    wire _6491;
    wire [127:0] _6495;
    wire [127:0] _303;
    reg [127:0] _351;
    wire [511:0] _361;
    wire [111:0] _362;
    wire f_valid0;
    wire _376;
    wire _393;
    wire _642;
    wire _713;
    wire _760;
    wire f_in_eval;
    wire _761;
    wire _770;
    wire f_fire0;
    wire _1171;
    wire _1172;
    wire _1267;
    wire [1:0] _6759;
    wire _6744;
    wire [1:0] _6746;
    wire _6742;
    wire [1:0] _6760;
    wire _6741;
    wire [1:0] _6763;
    wire _6498;
    wire _6497;
    wire _6499;
    wire _6500;
    wire _304;
    reg _2441;
    wire [1:0] _6765;
    wire [5:0] _6503;
    wire _6502;
    wire [5:0] _6504;
    wire [5:0] _6505;
    wire [5:0] _305;
    reg [5:0] _2434;
    wire [6:0] _2435;
    wire _2436;
    wire [5:0] _6508;
    wire _6507;
    wire [5:0] _6509;
    wire [5:0] _6510;
    wire [5:0] _306;
    reg [5:0] _2429;
    wire gnd;
    wire [6:0] _2430;
    wire _2431;
    wire _2437;
    wire [7:0] _6517;
    wire [7:0] _6518;
    wire [7:0] _307;
    reg [7:0] _6513;
    wire [7:0] _6525;
    wire [7:0] _6526;
    wire [7:0] _308;
    reg [7:0] _6521;
    wire [7:0] _6533;
    wire [7:0] _6534;
    wire [7:0] _309;
    reg [7:0] _6529;
    wire [7:0] _6541;
    wire [7:0] _6542;
    wire [7:0] _310;
    reg [7:0] _6537;
    wire [31:0] _6730;
    wire [31:0] _6728;
    wire [31:0] _6657;
    wire [30:0] _6655;
    wire [31:0] _6656;
    wire [31:0] _6658;
    wire [30:0] _6652;
    wire [31:0] _6653;
    wire [30:0] _6645;
    wire [31:0] _6646;
    wire [31:0] _6648;
    wire [30:0] _6642;
    wire [31:0] _6643;
    wire [30:0] _6635;
    wire [31:0] _6636;
    wire [31:0] _6638;
    wire [30:0] _6632;
    wire [31:0] _6633;
    wire [30:0] _6625;
    wire [31:0] _6626;
    wire [31:0] _6628;
    wire [30:0] _6622;
    wire [31:0] _6623;
    wire [30:0] _6615;
    wire [31:0] _6616;
    wire [31:0] _6618;
    wire [30:0] _6612;
    wire [31:0] _6613;
    wire [30:0] _6605;
    wire [31:0] _6606;
    wire [31:0] _6608;
    wire [30:0] _6602;
    wire [31:0] _6603;
    wire [30:0] _6595;
    wire [31:0] _6596;
    wire [31:0] _6598;
    wire [30:0] _6592;
    wire [31:0] _6593;
    wire [30:0] _6585;
    wire [31:0] _6586;
    wire [31:0] _6588;
    wire [30:0] _6582;
    wire [31:0] _6583;
    wire [7:0] _6576;
    wire [7:0] _6575;
    wire [7:0] _6574;
    wire [7:0] _6573;
    wire [7:0] _6572;
    wire [7:0] _6571;
    wire [7:0] _6570;
    wire [7:0] _6569;
    wire [7:0] _6568;
    wire [7:0] _6567;
    wire [7:0] _6566;
    wire [7:0] _6565;
    wire [7:0] _6564;
    wire [7:0] _6563;
    wire [7:0] _6562;
    wire [127:0] _312;
    wire [7:0] _6561;
    wire [12:0] _6558;
    wire [12:0] _6559;
    wire [3:0] _6560;
    reg [7:0] _6577;
    wire [31:0] _6578;
    wire _6555;
    wire _6556;
    wire [31:0] _6660;
    wire [31:0] _6553;
    wire [31:0] _6661;
    wire [31:0] _313;
    reg [31:0] _6551;
    wire [31:0] _6579;
    wire _6580;
    wire [31:0] _6589;
    wire _6590;
    wire [31:0] _6599;
    wire _6600;
    wire [31:0] _6609;
    wire _6610;
    wire [31:0] _6619;
    wire _6620;
    wire [31:0] _6629;
    wire _6630;
    wire [31:0] _6639;
    wire _6640;
    wire [31:0] _6649;
    wire _6650;
    wire [31:0] _6659;
    wire [31:0] _6729;
    wire f_sw_match;
    wire _6732;
    wire _6734;
    wire _1788;
    wire _1787;
    wire f_store_we;
    wire _6722;
    wire _6723;
    wire _6725;
    wire _6727;
    wire [6:0] _1448;
    wire _6674;
    wire [6:0] _6668;
    wire [6:0] _6669;
    wire [6:0] _6670;
    wire [6:0] _314;
    reg [6:0] _6664;
    wire _6672;
    wire _6675;
    wire [6:0] _6677;
    wire [6:0] _6678;
    wire [6:0] _315;
    reg [6:0] _1449;
    wire [12:0] _1451;
    wire [12:0] _6682;
    wire [12:0] _6680;
    wire [12:0] _6683;
    wire [12:0] _316;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6718;
    wire [3:0] _6665;
    wire _6667;
    wire _6686;
    wire _6687;
    wire _317;
    reg _3681;
    wire f_spec_we;
    wire [3:0] _6514;
    wire _6516;
    wire _6690;
    wire [3:0] _6522;
    wire _6524;
    wire _6692;
    wire [3:0] _6530;
    wire _6532;
    wire _6694;
    wire [3:0] _6538;
    wire _6540;
    wire _6696;
    wire _3559;
    wire _3556;
    wire _3557;
    wire _3554;
    wire _3555;
    wire _3558;
    wire _3560;
    wire _6697;
    wire _318;
    reg _6712;
    wire [3:0] _2397;
    wire _2399;
    wire _6700;
    wire _1422;
    wire _1423;
    wire _6701;
    wire _319;
    reg _1786;
    wire _6709;
    wire _6713;
    wire _6714;
    wire _6715;
    wire _6720;
    wire _6547;
    wire _6704;
    wire _6703;
    wire _6705;
    wire _6706;
    wire _320;
    reg _6545;
    wire _6546;
    wire _6548;
    wire _6708;
    wire _6721;
    wire _321;
    reg f_sweeping;
    wire _6735;
    wire _322;
    reg f_image_valid;
    wire _6738;
    wire [3:0] _3473;
    wire _6737;
    wire _6739;
    wire _3469;
    wire _3470;
    wire _3466;
    wire _3467;
    wire _3464;
    wire _1319;
    wire _1314;
    wire _1320;
    wire _3465;
    wire _3468;
    wire _3471;
    wire _6740;
    wire _323;
    reg _2422;
    wire _2426;
    wire _2438;
    wire [1:0] _6767;
    wire [1:0] _324;
    reg [1:0] _346;
    wire _1387;
    wire _2644;
    wire _325;
    wire [7:0] _6831;
    wire [3:0] _6828;
    reg [7:0] _6849;
    wire _6827;
    wire [7:0] _6866;
    wire [12:0] _6786;
    wire [15:0] _6788;
    wire [15:0] _6785;
    wire [2:0] _6780;
    wire _6782;
    wire _6779;
    wire _6783;
    wire [15:0] _6789;
    wire [7:0] _6775;
    wire [15:0] _6776;
    wire [7:0] _6772;
    wire [15:0] _6773;
    wire _6771;
    wire [15:0] _6774;
    wire _6769;
    wire [15:0] _6777;
    wire [15:0] _6790;
    wire [15:0] _6791;
    wire [15:0] _326;
    reg [15:0] _1407;
    wire _6826;
    wire [7:0] _6883;
    wire [2:0] _1321;
    reg [7:0] _6907;
    wire _328;
    reg _1333;
    reg _1336;
    wire [6:0] _6792;
    wire [6:0] _6793;
    wire [6:0] _329;
    reg [6:0] _1330;
    wire [7:0] _1337;
    wire _6799;
    wire [7:0] _6800;
    wire [7:0] _6801;
    wire [7:0] _6803;
    wire [7:0] _330;
    reg [7:0] _1317;
    wire _1318;
    wire [1:0] _6808;
    wire _6805;
    wire _6806;
    wire [1:0] _6809;
    wire _1307;
    wire _1308;
    wire [1:0] _6810;
    wire [1:0] _6812;
    wire [1:0] _331;
    reg [1:0] _1311;
    wire _1313;
    wire _6824;
    wire [7:0] _6908;
    wire [6:0] _6821;
    wire [7:0] _6823;
    wire [2:0] _6814;
    wire _1301;
    wire _1297;
    wire _1302;
    wire [2:0] _6815;
    wire [2:0] _6817;
    wire [2:0] _332;
    reg [2:0] _1305;
    wire _3664;
    wire [7:0] _6909;
    reg _1300;
    wire _334;
    reg _1293;
    reg _1296;
    wire _3657;
    wire _3658;
    wire _3659;
    wire [7:0] _6910;
    wire _6796;
    reg _6795;
    wire _6797;
    wire [7:0] _6914;
    wire [7:0] _335;
    reg [7:0] _6820;
    wire _6915;
    wire vdd;
    wire _337;
    wire _339;
    wire _341;
    reg _1287;
    reg _1289;
    wire _1290;
    wire _6916;
    assign _1377 = _51[11:0];
    assign _1374 = _1367 < _1364;
    assign _1375 = _1349 & _1374;
    assign _1376 = _1375 ? _1364 : _1367;
    assign _1378 = _1376 < _1377;
    assign _1379 = _1378 ? _1377 : _1376;
    assign _1380 = _1360 ? _1376 : _1379;
    assign _1366 = 12'b000000000000;
    assign _1164 = 12'b111111111111;
    assign _1161 = _1159[11:0];
    assign _1158 = 13'b0000000000000;
    assign _1155 = 10'b0000000000;
    assign _1156 = { _1155,
                     _1152 };
    assign _1157 = _1148 - _1156;
    assign _1151 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1131 <= _727;
        1:
            _1131 <= _906;
        2:
            _1131 <= _1044;
        default:
            _1131 <= _1130;
        endcase
    end
    assign _1 = _1131;
    always @(posedge _339) begin
        if (_337)
            _1152 <= _1151;
        else
            _1152 <= _1;
    end
    assign _1153 = { _1155,
                     _1152 };
    assign _1138 = 13'b1111111111111;
    assign _1137 = _1135[12:0];
    assign _1132 = 16'b0001111111111111;
    assign _1136 = _1132 < _1135;
    assign _1139 = _1136 ? _1138 : _1137;
    assign _2 = _1139;
    always @(posedge _339) begin
        if (_337)
            _1148 <= _1158;
        else
            _1148 <= _2;
    end
    assign _1154 = _1148 < _1153;
    assign _1159 = _1154 ? _1158 : _1157;
    assign _1145 = 13'b0111111111111;
    assign _1160 = _1145 < _1159;
    assign _1163 = _1160 ? _1164 : _1161;
    assign _1143 = 1'b0;
    assign _1140 = 16'b1111111111111111;
    assign _1141 = _1135 == _1140;
    assign _3 = _1141;
    always @(posedge _339) begin
        if (_337)
            _1144 <= _1143;
        else
            _1144 <= _3;
    end
    assign _1165 = _1144 ? _1164 : _1163;
    assign _4 = _1165;
    always @(posedge _339) begin
        if (_337)
            _1367 <= _1366;
        else
            _1367 <= _4;
    end
    assign _1168 = _1135[11:0];
    always @* begin
        case (f_winner)
        0:
            _1134 <= _394;
        1:
            _1134 <= _820;
        2:
            _1134 <= _958;
        default:
            _1134 <= _1133;
        endcase
    end
    always @* begin
        case (_1134)
        0:
            _1135 <= _397;
        1:
            _1135 <= _400;
        2:
            _1135 <= _403;
        default:
            _1135 <= _403;
        endcase
    end
    assign _1166 = 16'b0000111111111111;
    assign _1167 = _1166 < _1135;
    assign _1170 = _1167 ? _1164 : _1168;
    assign _5 = _1170;
    always @(posedge _339) begin
        if (_337)
            _1364 <= _1366;
        else
            _1364 <= _5;
    end
    assign _1368 = _1364 < _1367;
    assign _1369 = _1349 & _1368;
    assign _1370 = _1369 ? _1364 : _1367;
    assign _1361 = _51[23:12];
    assign _1371 = _1361 < _1370;
    assign _1372 = _1371 ? _1361 : _1370;
    assign _1359 = 8'b00000000;
    assign _1360 = _1344 == _1359;
    assign _1373 = _1360 ? _1370 : _1372;
    assign _1357 = 8'b11111111;
    assign _1356 = _1354[7:0];
    assign _1351 = 2'b10;
    assign _1350 = 2'b01;
    assign _1284 = _1280 == _1283;
    assign _1276 = _1272 & _1275;
    assign _1285 = _1276 & _1284;
    assign _6 = _1285;
    always @(posedge _339) begin
        if (_337)
            _1349 <= _1143;
        else
            _1349 <= _6;
    end
    assign _1352 = _1349 ? _1351 : _1350;
    assign _1346 = 7'b0000000;
    assign _1353 = { _1346,
                     _1352 };
    assign _1344 = _51[31:24];
    assign _1345 = { gnd,
                     _1344 };
    assign _1354 = _1345 + _1353;
    assign _1355 = _1354[8:8];
    assign _1358 = _1355 ? _1357 : _1356;
    assign _1381 = { _1358,
                     _1373,
                     _1380 };
    assign _1326 = 32'b00000000000000000000000000000000;
    assign _1338 = _1327[31:8];
    assign _1339 = { _1337,
                     _1338 };
    assign _1340 = _1324 ? _1339 : _1327;
    assign _7 = _1340;
    always @(posedge _339) begin
        if (_337)
            _1327 <= _1326;
        else
            _1327 <= _7;
    end
    assign _1382 = _1343 ? _1381 : _1327;
    assign _1398 = _1343 | f_host_cov_we;
    assign _1396 = ~ f_sweeping;
    assign _1391 = ~ _1275;
    assign _1389 = ~ _1343;
    assign _1388 = _1385 & _1387;
    assign _1390 = _1388 & _1389;
    assign _1392 = _1390 & _1391;
    assign f_host_cov_we = _1392 & _1396;
    assign _1400 = ~ f_host_cov_we;
    assign _1399 = ~ _1343;
    assign _1401 = _1399 & _1400;
    assign _11 = _1283;
    always @(posedge _339) begin
        if (_337)
            _1419 <= _1359;
        else
            _1419 <= _11;
    end
    assign _1411 = _1407[9:2];
    assign _1412 = _1410 ? _1411 : _1404;
    assign _1413 = _1324 ? _1412 : _1404;
    assign _12 = _1413;
    always @(posedge _339) begin
        if (_337)
            _1404 <= _1359;
        else
            _1404 <= _12;
    end
    assign _1414 = _1407[9:2];
    assign _1415 = _1385 ? _1404 : _1414;
    assign _1416 = _1275 ? _1283 : _1415;
    assign _1420 = _1343 ? _1419 : _1416;
    assign _1425 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1427 = _1426[127:8];
    assign _1428 = { _1337,
                     _1427 };
    assign _1429 = _1423 ? _1428 : _1426;
    assign _14 = _1429;
    always @(posedge _339) begin
        if (_337)
            _1426 <= _1425;
        else
            _1426 <= _14;
    end
    assign _2323 = _312[7:0];
    assign _2321 = 4'b0000;
    assign _2320 = _2243[3:0];
    assign _2322 = _2320 == _2321;
    assign _2324 = _2322 ? _2248 : _2323;
    assign _2318 = _312[15:8];
    assign _2316 = 4'b0001;
    assign _2315 = _2243[3:0];
    assign _2317 = _2315 == _2316;
    assign _2319 = _2317 ? _2248 : _2318;
    assign _2313 = _312[23:16];
    assign _2311 = 4'b0010;
    assign _2310 = _2243[3:0];
    assign _2312 = _2310 == _2311;
    assign _2314 = _2312 ? _2248 : _2313;
    assign _2308 = _312[31:24];
    assign _2306 = 4'b0011;
    assign _2305 = _2243[3:0];
    assign _2307 = _2305 == _2306;
    assign _2309 = _2307 ? _2248 : _2308;
    assign _2303 = _312[39:32];
    assign _2301 = 4'b0100;
    assign _2300 = _2243[3:0];
    assign _2302 = _2300 == _2301;
    assign _2304 = _2302 ? _2248 : _2303;
    assign _2298 = _312[47:40];
    assign _2296 = 4'b0101;
    assign _2295 = _2243[3:0];
    assign _2297 = _2295 == _2296;
    assign _2299 = _2297 ? _2248 : _2298;
    assign _2293 = _312[55:48];
    assign _2291 = 4'b0110;
    assign _2290 = _2243[3:0];
    assign _2292 = _2290 == _2291;
    assign _2294 = _2292 ? _2248 : _2293;
    assign _2288 = _312[63:56];
    assign _2286 = 4'b0111;
    assign _2285 = _2243[3:0];
    assign _2287 = _2285 == _2286;
    assign _2289 = _2287 ? _2248 : _2288;
    assign _2283 = _312[71:64];
    assign _2281 = 4'b1000;
    assign _2280 = _2243[3:0];
    assign _2282 = _2280 == _2281;
    assign _2284 = _2282 ? _2248 : _2283;
    assign _2278 = _312[79:72];
    assign _2276 = 4'b1001;
    assign _2275 = _2243[3:0];
    assign _2277 = _2275 == _2276;
    assign _2279 = _2277 ? _2248 : _2278;
    assign _2273 = _312[87:80];
    assign _2271 = 4'b1010;
    assign _2270 = _2243[3:0];
    assign _2272 = _2270 == _2271;
    assign _2274 = _2272 ? _2248 : _2273;
    assign _2268 = _312[95:88];
    assign _2266 = 4'b1011;
    assign _2265 = _2243[3:0];
    assign _2267 = _2265 == _2266;
    assign _2269 = _2267 ? _2248 : _2268;
    assign _2263 = _312[103:96];
    assign _2261 = 4'b1100;
    assign _2260 = _2243[3:0];
    assign _2262 = _2260 == _2261;
    assign _2264 = _2262 ? _2248 : _2263;
    assign _2258 = _312[111:104];
    assign _2256 = 4'b1101;
    assign _2255 = _2243[3:0];
    assign _2257 = _2255 == _2256;
    assign _2259 = _2257 ? _2248 : _2258;
    assign _2253 = _312[119:112];
    assign _2251 = 4'b1110;
    assign _2250 = _2243[3:0];
    assign _2252 = _2250 == _2251;
    assign _2254 = _2252 ? _2248 : _2253;
    assign _1436 = _1432 ? _1337 : _1435;
    assign _15 = _1436;
    always @(posedge _339) begin
        if (_337)
            _1435 <= _1359;
        else
            _1435 <= _15;
    end
    assign _1463 = _1459 ? _1435 : _1462;
    assign _16 = _1463;
    always @(posedge _339) begin
        if (_337)
            _1462 <= _1359;
        else
            _1462 <= _16;
    end
    assign _1859 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1859;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wd1 <= _1359;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2233 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2233;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wd0 <= _1359;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1795)
        0:
            _2248 <= f_pkt_wd0;
        1:
            _2248 <= f_pkt_wd1;
        2:
            _2248 <= _1462;
        default:
            _2248 <= _1462;
        endcase
    end
    assign _2247 = _312[127:120];
    assign _2245 = 4'b1111;
    assign _2244 = _2243[3:0];
    assign _2246 = _2244 == _2245;
    assign _2249 = _2246 ? _2248 : _2247;
    assign _2325 = { _2249,
                     _2254,
                     _2259,
                     _2264,
                     _2269,
                     _2274,
                     _2279,
                     _2284,
                     _2289,
                     _2294,
                     _2299,
                     _2304,
                     _2309,
                     _2314,
                     _2319,
                     _2324 };
    assign _2326 = f_store_we ? _1426 : _2325;
    assign _2327 = f_store_we | f_rmw_go;
    assign _2381 = f_pkt_g0 | f_pkt_g1;
    assign _2392 = _2381 | f_pkt_gh;
    assign _2328 = f_fetch_rd | f_sweeping;
    assign _2393 = _2328 | _2392;
    assign _2417 = f_beat[1:0];
    assign _2418 = { _1279,
                     _2417 };
    assign _2415 = f_sw_cnt[11:4];
    assign _2400 = _1407[11:4];
    assign _2401 = _2399 ? _2400 : _2396;
    assign _2402 = _1423 ? _2401 : _2396;
    assign _22 = _2402;
    always @(posedge _339) begin
        if (_337)
            _2396 <= _1359;
        else
            _2396 <= _22;
    end
    assign _2410 = _2409[11:4];
    assign _2411 = f_store_we ? _2396 : _2410;
    assign _2416 = f_sweeping ? _2415 : _2411;
    assign _2419 = f_fetch_rd ? _2418 : _2416;
    assign _2603 = _2512 & _2602;
    assign _2604 = ~ _2603;
    assign _2467 = _771[23:16];
    assign _2465 = _788[86:79];
    assign _2464 = _782[86:79];
    assign _2463 = _776[86:79];
    assign _2462 = _362[86:79];
    always @* begin
        case (f_winner)
        0:
            _2466 <= _2462;
        1:
            _2466 <= _2463;
        2:
            _2466 <= _2464;
        default:
            _2466 <= _2465;
        endcase
    end
    assign _2468 = _2444 ? _2467 : _2466;
    assign _2469 = _2468 & _2459;
    assign _2460 = ~ _2459;
    assign _2461 = f_poe & _2460;
    assign _2470 = _2461 | _2469;
    assign _2504 = _2470 | _2503;
    assign _2505 = _2449 ? _2504 : f_poe;
    assign _2507 = _2441 ? _1359 : _2505;
    assign _2509 = _2438 ? _1359 : _2507;
    assign _24 = _2509;
    always @(posedge _339) begin
        if (_337)
            f_poe <= _1359;
        else
            f_poe <= _24;
    end
    assign _2605 = f_poe & _2604;
    assign _2630 = ~ _2512;
    assign _2600 = f_lane1_out & _2594;
    assign _2599 = ~ f_lane1_out;
    assign _2597 = ~ f_lane0_out;
    assign _2598 = _2597 & _2594;
    assign _2596 = f_lane0_out & _2594;
    assign _2595 = ~ f_lane0_out;
    assign _2594 = f_pout[0:0];
    assign _2593 = _2522[2:0];
    always @* begin
        case (_2593)
        0:
            _2601 <= _2594;
        1:
            _2601 <= f_lane0_out;
        2:
            _2601 <= _2595;
        3:
            _2601 <= _2596;
        4:
            _2601 <= _2598;
        5:
            _2601 <= f_lane1_out;
        6:
            _2601 <= _2599;
        default:
            _2601 <= _2600;
        endcase
    end
    assign _2591 = f_lane1_out & _2585;
    assign _2590 = ~ f_lane1_out;
    assign _2588 = ~ f_lane0_out;
    assign _2589 = _2588 & _2585;
    assign _2587 = f_lane0_out & _2585;
    assign _2586 = ~ f_lane0_out;
    assign _2585 = f_pout[1:1];
    assign _2584 = _2522[5:3];
    always @* begin
        case (_2584)
        0:
            _2592 <= _2585;
        1:
            _2592 <= f_lane0_out;
        2:
            _2592 <= _2586;
        3:
            _2592 <= _2587;
        4:
            _2592 <= _2589;
        5:
            _2592 <= f_lane1_out;
        6:
            _2592 <= _2590;
        default:
            _2592 <= _2591;
        endcase
    end
    assign _2582 = f_lane1_out & _2576;
    assign _2581 = ~ f_lane1_out;
    assign _2579 = ~ f_lane0_out;
    assign _2580 = _2579 & _2576;
    assign _2578 = f_lane0_out & _2576;
    assign _2577 = ~ f_lane0_out;
    assign _2576 = f_pout[2:2];
    assign _2575 = _2522[8:6];
    always @* begin
        case (_2575)
        0:
            _2583 <= _2576;
        1:
            _2583 <= f_lane0_out;
        2:
            _2583 <= _2577;
        3:
            _2583 <= _2578;
        4:
            _2583 <= _2580;
        5:
            _2583 <= f_lane1_out;
        6:
            _2583 <= _2581;
        default:
            _2583 <= _2582;
        endcase
    end
    assign _2573 = f_lane1_out & _2567;
    assign _2572 = ~ f_lane1_out;
    assign _2570 = ~ f_lane0_out;
    assign _2571 = _2570 & _2567;
    assign _2569 = f_lane0_out & _2567;
    assign _2568 = ~ f_lane0_out;
    assign _2567 = f_pout[3:3];
    assign _2566 = _2522[11:9];
    always @* begin
        case (_2566)
        0:
            _2574 <= _2567;
        1:
            _2574 <= f_lane0_out;
        2:
            _2574 <= _2568;
        3:
            _2574 <= _2569;
        4:
            _2574 <= _2571;
        5:
            _2574 <= f_lane1_out;
        6:
            _2574 <= _2572;
        default:
            _2574 <= _2573;
        endcase
    end
    assign _2564 = f_lane1_out & _2558;
    assign _2563 = ~ f_lane1_out;
    assign _2561 = ~ f_lane0_out;
    assign _2562 = _2561 & _2558;
    assign _2560 = f_lane0_out & _2558;
    assign _2559 = ~ f_lane0_out;
    assign _2558 = f_pout[4:4];
    assign _2557 = _2522[14:12];
    always @* begin
        case (_2557)
        0:
            _2565 <= _2558;
        1:
            _2565 <= f_lane0_out;
        2:
            _2565 <= _2559;
        3:
            _2565 <= _2560;
        4:
            _2565 <= _2562;
        5:
            _2565 <= f_lane1_out;
        6:
            _2565 <= _2563;
        default:
            _2565 <= _2564;
        endcase
    end
    assign _2555 = f_lane1_out & _2549;
    assign _2554 = ~ f_lane1_out;
    assign _2552 = ~ f_lane0_out;
    assign _2553 = _2552 & _2549;
    assign _2551 = f_lane0_out & _2549;
    assign _2550 = ~ f_lane0_out;
    assign _2549 = f_pout[5:5];
    assign _2548 = _2522[17:15];
    always @* begin
        case (_2548)
        0:
            _2556 <= _2549;
        1:
            _2556 <= f_lane0_out;
        2:
            _2556 <= _2550;
        3:
            _2556 <= _2551;
        4:
            _2556 <= _2553;
        5:
            _2556 <= f_lane1_out;
        6:
            _2556 <= _2554;
        default:
            _2556 <= _2555;
        endcase
    end
    assign _2546 = f_lane1_out & _2540;
    assign _2545 = ~ f_lane1_out;
    assign _2543 = ~ f_lane0_out;
    assign _2544 = _2543 & _2540;
    assign _2542 = f_lane0_out & _2540;
    assign _2541 = ~ f_lane0_out;
    assign _2540 = f_pout[6:6];
    assign _2539 = _2522[20:18];
    always @* begin
        case (_2539)
        0:
            _2547 <= _2540;
        1:
            _2547 <= f_lane0_out;
        2:
            _2547 <= _2541;
        3:
            _2547 <= _2542;
        4:
            _2547 <= _2544;
        5:
            _2547 <= f_lane1_out;
        6:
            _2547 <= _2545;
        default:
            _2547 <= _2546;
        endcase
    end
    assign _2537 = f_lane1_out & _2527;
    assign _2536 = ~ f_lane1_out;
    assign _2532 = ~ f_lane0_out;
    assign _2533 = _2532 & _2527;
    assign _2531 = f_lane0_out & _2527;
    assign _2530 = ~ f_lane0_out;
    assign _2622 = { _2620,
                     _2619 };
    assign _2619 = _651[0:0];
    assign _2620 = { _2619,
                     _2619 };
    assign _2621 = { _2620,
                     _2620 };
    assign _2623 = { _2621,
                     _2622 };
    assign _2624 = { _2623,
                     _2619 };
    assign _2625 = _2624 & _2503;
    assign _2501 = _2497 & _2495;
    assign _2500 = _2497 & _2493;
    assign _2499 = _2497 & _2490;
    assign _2497 = ~ _2484;
    assign _2498 = _2497 & _2487;
    assign _2495 = _2492 & _2489;
    assign _2496 = _2484 & _2495;
    assign _2492 = ~ _2485;
    assign _2493 = _2492 & _2486;
    assign _2494 = _2484 & _2493;
    assign _2489 = ~ _2486;
    assign _2490 = _2485 & _2489;
    assign _2491 = _2484 & _2490;
    assign _2486 = _2483[0:0];
    assign _2485 = _2483[1:1];
    assign _2487 = _2485 & _2486;
    assign _2484 = _2483[2:2];
    assign _2488 = _2484 & _2487;
    assign _2502 = { _2488,
                     _2491,
                     _2494,
                     _2496,
                     _2498,
                     _2499,
                     _2500,
                     _2501 };
    assign _2471 = ~ _2444;
    assign _2477 = _2471 & _2476;
    assign _2503 = _2477 ? _2502 : _1359;
    assign _2617 = ~ _2503;
    assign _2613 = _771[15:8];
    assign _2611 = _788[78:71];
    assign _2610 = _782[78:71];
    assign _2609 = _776[78:71];
    assign _2608 = _362[78:71];
    always @* begin
        case (f_winner)
        0:
            _2612 <= _2608;
        1:
            _2612 <= _2609;
        2:
            _2612 <= _2610;
        default:
            _2612 <= _2611;
        endcase
    end
    assign _2614 = _2444 ? _2613 : _2612;
    assign _2615 = _2614 & _2459;
    assign _2458 = _771[7:0];
    assign _2456 = _788[70:63];
    assign _2455 = _782[70:63];
    assign _2454 = _776[70:63];
    assign _2453 = _362[70:63];
    always @* begin
        case (f_winner)
        0:
            _2457 <= _2453;
        1:
            _2457 <= _2454;
        2:
            _2457 <= _2455;
        default:
            _2457 <= _2456;
        endcase
    end
    assign _2459 = _2444 ? _2458 : _2457;
    assign _2606 = ~ _2459;
    assign _2607 = f_pout & _2606;
    assign _2616 = _2607 | _2615;
    assign _2618 = _2616 & _2617;
    assign _2626 = _2618 | _2625;
    assign _2446 = 2'b00;
    assign _2447 = _716 == _2446;
    assign _2448 = _2447 | _718;
    assign _2449 = _2445 & _2448;
    assign _2627 = _2449 ? _2626 : f_pout;
    assign _2629 = _2438 ? _1359 : _2627;
    assign _26 = _2629;
    always @(posedge _339) begin
        if (_337)
            f_pout <= _1359;
        else
            f_pout <= _26;
    end
    assign _2527 = f_pout[7:7];
    assign _2522 = { _2515,
                     _2518,
                     _2521 };
    assign _2523 = _2522[23:21];
    always @* begin
        case (_2523)
        0:
            _2538 <= _2527;
        1:
            _2538 <= f_lane0_out;
        2:
            _2538 <= _2530;
        3:
            _2538 <= _2531;
        4:
            _2538 <= _2533;
        5:
            _2538 <= f_lane1_out;
        6:
            _2538 <= _2536;
        default:
            _2538 <= _2537;
        endcase
    end
    assign _2602 = { _2538,
                     _2547,
                     _2556,
                     _2565,
                     _2574,
                     _2583,
                     _2592,
                     _2601 };
    assign _2631 = _2602 & _2630;
    always @(posedge _339) begin
        if (_337)
            _2675 <= _2446;
        else
            _2675 <= _2672;
    end
    assign _2682 = { _2675,
                     _2678,
                     _2681 };
    always @(posedge _339) begin
        if (_337)
            _2641 <= _1143;
        else
            _2641 <= _1267;
    end
    assign _2648 = { _2641,
                     _2643,
                     _2644,
                     _2647 };
    always @(posedge _339) begin
        if (_337)
            _2637 <= _2446;
        else
            _2637 <= f_winner;
    end
    assign _2634 = _1279[5:4];
    assign _2638 = { _2634,
                     _2637 };
    assign _2633 = _1279[3:0];
    assign _2632 = _1270[5:4];
    always @* begin
        case (_2632)
        0:
            _2683 <= _2633;
        1:
            _2683 <= _2638;
        2:
            _2683 <= _2648;
        default:
            _2683 <= _2682;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _2688 <= _1143;
        else
            _2688 <= f_viol_now;
    end
    assign _6912 = ~ _99;
    assign _6911 = ~ _100;
    assign _6913 = { _325,
                     _111,
                     _109,
                     _101,
                     _6911,
                     _6912,
                     _98,
                     _97 };
    assign _2744 = _2720 ? _2743 : _2723;
    assign _32 = _2744;
    always @(posedge _339) begin
        if (_337)
            _2723 <= _1359;
        else
            _2723 <= _32;
    end
    assign _33 = _2723;
    assign _6906 = _5355 ? _1359 : _33;
    assign _2954 = 5'b11111;
    assign _2955 = _2749 == _2954;
    assign _2956 = _2746 & _2955;
    always @(posedge _339) begin
        if (_337)
            _2957 <= _1359;
        else
            if (_2956)
                _2957 <= _163;
    end
    assign _2948 = 5'b11110;
    assign _2949 = _2749 == _2948;
    assign _2950 = _2746 & _2949;
    always @(posedge _339) begin
        if (_337)
            _2951 <= _1359;
        else
            if (_2950)
                _2951 <= _163;
    end
    assign _2942 = 5'b11101;
    assign _2943 = _2749 == _2942;
    assign _2944 = _2746 & _2943;
    always @(posedge _339) begin
        if (_337)
            _2945 <= _1359;
        else
            if (_2944)
                _2945 <= _163;
    end
    assign _2936 = 5'b11100;
    assign _2937 = _2749 == _2936;
    assign _2938 = _2746 & _2937;
    always @(posedge _339) begin
        if (_337)
            _2939 <= _1359;
        else
            if (_2938)
                _2939 <= _163;
    end
    assign _2930 = 5'b11011;
    assign _2931 = _2749 == _2930;
    assign _2932 = _2746 & _2931;
    always @(posedge _339) begin
        if (_337)
            _2933 <= _1359;
        else
            if (_2932)
                _2933 <= _163;
    end
    assign _2924 = 5'b11010;
    assign _2925 = _2749 == _2924;
    assign _2926 = _2746 & _2925;
    always @(posedge _339) begin
        if (_337)
            _2927 <= _1359;
        else
            if (_2926)
                _2927 <= _163;
    end
    assign _2918 = 5'b11001;
    assign _2919 = _2749 == _2918;
    assign _2920 = _2746 & _2919;
    always @(posedge _339) begin
        if (_337)
            _2921 <= _1359;
        else
            if (_2920)
                _2921 <= _163;
    end
    assign _2912 = 5'b11000;
    assign _2913 = _2749 == _2912;
    assign _2914 = _2746 & _2913;
    always @(posedge _339) begin
        if (_337)
            _2915 <= _1359;
        else
            if (_2914)
                _2915 <= _163;
    end
    assign _2906 = 5'b10111;
    assign _2907 = _2749 == _2906;
    assign _2908 = _2746 & _2907;
    always @(posedge _339) begin
        if (_337)
            _2909 <= _1359;
        else
            if (_2908)
                _2909 <= _163;
    end
    assign _2900 = 5'b10110;
    assign _2901 = _2749 == _2900;
    assign _2902 = _2746 & _2901;
    always @(posedge _339) begin
        if (_337)
            _2903 <= _1359;
        else
            if (_2902)
                _2903 <= _163;
    end
    assign _2894 = 5'b10101;
    assign _2895 = _2749 == _2894;
    assign _2896 = _2746 & _2895;
    always @(posedge _339) begin
        if (_337)
            _2897 <= _1359;
        else
            if (_2896)
                _2897 <= _163;
    end
    assign _2888 = 5'b10100;
    assign _2889 = _2749 == _2888;
    assign _2890 = _2746 & _2889;
    always @(posedge _339) begin
        if (_337)
            _2891 <= _1359;
        else
            if (_2890)
                _2891 <= _163;
    end
    assign _2882 = 5'b10011;
    assign _2883 = _2749 == _2882;
    assign _2884 = _2746 & _2883;
    always @(posedge _339) begin
        if (_337)
            _2885 <= _1359;
        else
            if (_2884)
                _2885 <= _163;
    end
    assign _2876 = 5'b10010;
    assign _2877 = _2749 == _2876;
    assign _2878 = _2746 & _2877;
    always @(posedge _339) begin
        if (_337)
            _2879 <= _1359;
        else
            if (_2878)
                _2879 <= _163;
    end
    assign _2870 = 5'b10001;
    assign _2871 = _2749 == _2870;
    assign _2872 = _2746 & _2871;
    always @(posedge _339) begin
        if (_337)
            _2873 <= _1359;
        else
            if (_2872)
                _2873 <= _163;
    end
    assign _2864 = 5'b10000;
    assign _2865 = _2749 == _2864;
    assign _2866 = _2746 & _2865;
    always @(posedge _339) begin
        if (_337)
            _2867 <= _1359;
        else
            if (_2866)
                _2867 <= _163;
    end
    assign _2858 = 5'b01111;
    assign _2859 = _2749 == _2858;
    assign _2860 = _2746 & _2859;
    always @(posedge _339) begin
        if (_337)
            _2861 <= _1359;
        else
            if (_2860)
                _2861 <= _163;
    end
    assign _2852 = 5'b01110;
    assign _2853 = _2749 == _2852;
    assign _2854 = _2746 & _2853;
    always @(posedge _339) begin
        if (_337)
            _2855 <= _1359;
        else
            if (_2854)
                _2855 <= _163;
    end
    assign _2846 = 5'b01101;
    assign _2847 = _2749 == _2846;
    assign _2848 = _2746 & _2847;
    always @(posedge _339) begin
        if (_337)
            _2849 <= _1359;
        else
            if (_2848)
                _2849 <= _163;
    end
    assign _2840 = 5'b01100;
    assign _2841 = _2749 == _2840;
    assign _2842 = _2746 & _2841;
    always @(posedge _339) begin
        if (_337)
            _2843 <= _1359;
        else
            if (_2842)
                _2843 <= _163;
    end
    assign _2834 = 5'b01011;
    assign _2835 = _2749 == _2834;
    assign _2836 = _2746 & _2835;
    always @(posedge _339) begin
        if (_337)
            _2837 <= _1359;
        else
            if (_2836)
                _2837 <= _163;
    end
    assign _2828 = 5'b01010;
    assign _2829 = _2749 == _2828;
    assign _2830 = _2746 & _2829;
    always @(posedge _339) begin
        if (_337)
            _2831 <= _1359;
        else
            if (_2830)
                _2831 <= _163;
    end
    assign _2822 = 5'b01001;
    assign _2823 = _2749 == _2822;
    assign _2824 = _2746 & _2823;
    always @(posedge _339) begin
        if (_337)
            _2825 <= _1359;
        else
            if (_2824)
                _2825 <= _163;
    end
    assign _2816 = 5'b01000;
    assign _2817 = _2749 == _2816;
    assign _2818 = _2746 & _2817;
    always @(posedge _339) begin
        if (_337)
            _2819 <= _1359;
        else
            if (_2818)
                _2819 <= _163;
    end
    assign _2810 = 5'b00111;
    assign _2811 = _2749 == _2810;
    assign _2812 = _2746 & _2811;
    always @(posedge _339) begin
        if (_337)
            _2813 <= _1359;
        else
            if (_2812)
                _2813 <= _163;
    end
    assign _2804 = 5'b00110;
    assign _2805 = _2749 == _2804;
    assign _2806 = _2746 & _2805;
    always @(posedge _339) begin
        if (_337)
            _2807 <= _1359;
        else
            if (_2806)
                _2807 <= _163;
    end
    assign _2798 = 5'b00101;
    assign _2799 = _2749 == _2798;
    assign _2800 = _2746 & _2799;
    always @(posedge _339) begin
        if (_337)
            _2801 <= _1359;
        else
            if (_2800)
                _2801 <= _163;
    end
    assign _2792 = 5'b00100;
    assign _2793 = _2749 == _2792;
    assign _2794 = _2746 & _2793;
    always @(posedge _339) begin
        if (_337)
            _2795 <= _1359;
        else
            if (_2794)
                _2795 <= _163;
    end
    assign _2786 = 5'b00011;
    assign _2787 = _2749 == _2786;
    assign _2788 = _2746 & _2787;
    always @(posedge _339) begin
        if (_337)
            _2789 <= _1359;
        else
            if (_2788)
                _2789 <= _163;
    end
    assign _2780 = 5'b00010;
    assign _2781 = _2749 == _2780;
    assign _2782 = _2746 & _2781;
    always @(posedge _339) begin
        if (_337)
            _2783 <= _1359;
        else
            if (_2782)
                _2783 <= _163;
    end
    assign _2774 = 5'b00001;
    assign _2775 = _2749 == _2774;
    assign _2776 = _2746 & _2775;
    always @(posedge _339) begin
        if (_337)
            _2777 <= _1359;
        else
            if (_2776)
                _2777 <= _163;
    end
    assign _2768 = 5'b00000;
    assign _2751 = _2749 + _2774;
    assign _2752 = _2746 ? _2751 : _2749;
    assign _34 = _2752;
    always @(posedge _339) begin
        if (_337)
            _2749 <= _2768;
        else
            _2749 <= _34;
    end
    assign _2769 = _2749 == _2768;
    assign _2770 = _2746 & _2769;
    always @(posedge _339) begin
        if (_337)
            _2771 <= _1359;
        else
            if (_2770)
                _2771 <= _163;
    end
    assign _2764 = _2762 + _2774;
    assign _2765 = _2759 ? _2764 : _2762;
    assign _35 = _2765;
    always @(posedge _339) begin
        if (_337)
            _2762 <= _2768;
        else
            _2762 <= _35;
    end
    always @* begin
        case (_2762)
        0:
            _2958 <= _2771;
        1:
            _2958 <= _2777;
        2:
            _2958 <= _2783;
        3:
            _2958 <= _2789;
        4:
            _2958 <= _2795;
        5:
            _2958 <= _2801;
        6:
            _2958 <= _2807;
        7:
            _2958 <= _2813;
        8:
            _2958 <= _2819;
        9:
            _2958 <= _2825;
        10:
            _2958 <= _2831;
        11:
            _2958 <= _2837;
        12:
            _2958 <= _2843;
        13:
            _2958 <= _2849;
        14:
            _2958 <= _2855;
        15:
            _2958 <= _2861;
        16:
            _2958 <= _2867;
        17:
            _2958 <= _2873;
        18:
            _2958 <= _2879;
        19:
            _2958 <= _2885;
        20:
            _2958 <= _2891;
        21:
            _2958 <= _2897;
        22:
            _2958 <= _2903;
        23:
            _2958 <= _2909;
        24:
            _2958 <= _2915;
        25:
            _2958 <= _2921;
        26:
            _2958 <= _2927;
        27:
            _2958 <= _2933;
        28:
            _2958 <= _2939;
        29:
            _2958 <= _2945;
        30:
            _2958 <= _2951;
        default:
            _2958 <= _2957;
        endcase
    end
    assign _36 = _2958;
    assign _6903 = _100 ? _1359 : _36;
    assign _6897 = _49[47:40];
    assign _6896 = _49[39:32];
    assign _6895 = _49[31:24];
    assign _6894 = _49[23:16];
    assign _6893 = _49[15:8];
    assign _3320 = 3'b111;
    assign _3321 = _2965 == _3320;
    assign _3322 = _2962 & _3321;
    assign _3319 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _339) begin
        if (_337)
            _3323 <= _3319;
        else
            if (_3322)
                _3323 <= _47;
    end
    assign _3314 = 3'b110;
    assign _3315 = _2965 == _3314;
    assign _3316 = _2962 & _3315;
    always @(posedge _339) begin
        if (_337)
            _3317 <= _3319;
        else
            if (_3316)
                _3317 <= _47;
    end
    assign _3308 = 3'b101;
    assign _3309 = _2965 == _3308;
    assign _3310 = _2962 & _3309;
    always @(posedge _339) begin
        if (_337)
            _3311 <= _3319;
        else
            if (_3310)
                _3311 <= _47;
    end
    assign _3302 = 3'b100;
    assign _3303 = _2965 == _3302;
    assign _3304 = _2962 & _3303;
    always @(posedge _339) begin
        if (_337)
            _3305 <= _3319;
        else
            if (_3304)
                _3305 <= _47;
    end
    assign _3296 = 3'b011;
    assign _3297 = _2965 == _3296;
    assign _3298 = _2962 & _3297;
    always @(posedge _339) begin
        if (_337)
            _3299 <= _3319;
        else
            if (_3298)
                _3299 <= _47;
    end
    assign _3290 = 3'b010;
    assign _3291 = _2965 == _3290;
    assign _3292 = _2962 & _3291;
    always @(posedge _339) begin
        if (_337)
            _3293 <= _3319;
        else
            if (_3292)
                _3293 <= _47;
    end
    assign _3284 = 3'b001;
    assign _3285 = _2965 == _3284;
    assign _3286 = _2962 & _3285;
    always @(posedge _339) begin
        if (_337)
            _3287 <= _3319;
        else
            if (_3286)
                _3287 <= _47;
    end
    assign _2967 = _2965 + _3284;
    assign _2968 = _2962 ? _2967 : _2965;
    assign _37 = _2968;
    always @(posedge _339) begin
        if (_337)
            _2965 <= _1151;
        else
            _2965 <= _37;
    end
    assign _3279 = _2965 == _1151;
    assign _3280 = _2962 & _3279;
    assign _2670 = { _2662,
                     f_unexp_now };
    assign _2672 = f_amb_now ? _2446 : _2670;
    assign _3259 = _3150 - _3255;
    assign _2976 = 29'b11111111111111111111111111111;
    assign _2975 = 29'b00000000000000000000000000000;
    assign _2978 = 29'b00000000000000000000000000001;
    assign _2979 = ts_hi_m1 + _2978;
    assign _2972 = ts_reg[2:0];
    assign _2974 = _2972 == _3320;
    assign _2980 = _2974 ? _2979 : ts_hi_m1;
    assign _38 = _2980;
    always @(posedge _339) begin
        if (_337)
            ts_hi_m1 <= _2976;
        else
            ts_hi_m1 <= _38;
    end
    assign _3257 = ts_reg[31:3];
    assign _2998 = _2985 + _3284;
    assign _2994 = _2985 == _3320;
    assign _2995 = ~ _2994;
    assign _2992 = _764[0:0];
    assign _2996 = _2992 & _2995;
    assign _2999 = _2996 ? _2998 : _2985;
    assign _2989 = _764[0:0];
    assign _2990 = ~ _2989;
    assign _2987 = _382[0:0];
    assign _2986 = f_chg_now[0:0];
    assign _2988 = _2986 & _2987;
    assign _2991 = _2988 & _2990;
    assign _3001 = _2991 ? _3284 : _2999;
    assign _2982 = _346 == _1350;
    assign _3002 = _2982 ? _3001 : _2985;
    assign _39 = _3002;
    always @(posedge _339) begin
        if (_337)
            _2985 <= _1151;
        else
            _2985 <= _39;
    end
    assign _3248 = _764[0:0];
    assign _3250 = _3248 ? _2985 : _1151;
    assign _3019 = _3006 + _3284;
    assign _3015 = _3006 == _3320;
    assign _3016 = ~ _3015;
    assign _3013 = _764[1:1];
    assign _3017 = _3013 & _3016;
    assign _3020 = _3017 ? _3019 : _3006;
    assign _3010 = _764[1:1];
    assign _3011 = ~ _3010;
    assign _3008 = _382[1:1];
    assign _3007 = f_chg_now[1:1];
    assign _3009 = _3007 & _3008;
    assign _3012 = _3009 & _3011;
    assign _3022 = _3012 ? _3284 : _3020;
    assign _3003 = _346 == _1350;
    assign _3023 = _3003 ? _3022 : _3006;
    assign _40 = _3023;
    always @(posedge _339) begin
        if (_337)
            _3006 <= _1151;
        else
            _3006 <= _40;
    end
    assign _3245 = _764[1:1];
    assign _3247 = _3245 ? _3006 : _1151;
    assign _3251 = _3207 ? _3250 : _3247;
    assign _3040 = _3027 + _3284;
    assign _3036 = _3027 == _3320;
    assign _3037 = ~ _3036;
    assign _3034 = _764[2:2];
    assign _3038 = _3034 & _3037;
    assign _3041 = _3038 ? _3040 : _3027;
    assign _3031 = _764[2:2];
    assign _3032 = ~ _3031;
    assign _3029 = _382[2:2];
    assign _3028 = f_chg_now[2:2];
    assign _3030 = _3028 & _3029;
    assign _3033 = _3030 & _3032;
    assign _3043 = _3033 ? _3284 : _3041;
    assign _3024 = _346 == _1350;
    assign _3044 = _3024 ? _3043 : _3027;
    assign _41 = _3044;
    always @(posedge _339) begin
        if (_337)
            _3027 <= _1151;
        else
            _3027 <= _41;
    end
    assign _3241 = _764[2:2];
    assign _3243 = _3241 ? _3027 : _1151;
    assign _3061 = _3048 + _3284;
    assign _3057 = _3048 == _3320;
    assign _3058 = ~ _3057;
    assign _3055 = _764[3:3];
    assign _3059 = _3055 & _3058;
    assign _3062 = _3059 ? _3061 : _3048;
    assign _3052 = _764[3:3];
    assign _3053 = ~ _3052;
    assign _3050 = _382[3:3];
    assign _3049 = f_chg_now[3:3];
    assign _3051 = _3049 & _3050;
    assign _3054 = _3051 & _3053;
    assign _3064 = _3054 ? _3284 : _3062;
    assign _3045 = _346 == _1350;
    assign _3065 = _3045 ? _3064 : _3048;
    assign _42 = _3065;
    always @(posedge _339) begin
        if (_337)
            _3048 <= _1151;
        else
            _3048 <= _42;
    end
    assign _3238 = _764[3:3];
    assign _3240 = _3238 ? _3048 : _1151;
    assign _3244 = _3210 ? _3243 : _3240;
    assign _3252 = _3209 ? _3251 : _3244;
    assign _3082 = _3069 + _3284;
    assign _3078 = _3069 == _3320;
    assign _3079 = ~ _3078;
    assign _3076 = _764[4:4];
    assign _3080 = _3076 & _3079;
    assign _3083 = _3080 ? _3082 : _3069;
    assign _3073 = _764[4:4];
    assign _3074 = ~ _3073;
    assign _3071 = _382[4:4];
    assign _3070 = f_chg_now[4:4];
    assign _3072 = _3070 & _3071;
    assign _3075 = _3072 & _3074;
    assign _3085 = _3075 ? _3284 : _3083;
    assign _3066 = _346 == _1350;
    assign _3086 = _3066 ? _3085 : _3069;
    assign _43 = _3086;
    always @(posedge _339) begin
        if (_337)
            _3069 <= _1151;
        else
            _3069 <= _43;
    end
    assign _3233 = _764[4:4];
    assign _3235 = _3233 ? _3069 : _1151;
    assign _3103 = _3090 + _3284;
    assign _3099 = _3090 == _3320;
    assign _3100 = ~ _3099;
    assign _3097 = _764[5:5];
    assign _3101 = _3097 & _3100;
    assign _3104 = _3101 ? _3103 : _3090;
    assign _3094 = _764[5:5];
    assign _3095 = ~ _3094;
    assign _3092 = _382[5:5];
    assign _3091 = f_chg_now[5:5];
    assign _3093 = _3091 & _3092;
    assign _3096 = _3093 & _3095;
    assign _3106 = _3096 ? _3284 : _3104;
    assign _3087 = _346 == _1350;
    assign _3107 = _3087 ? _3106 : _3090;
    assign _44 = _3107;
    always @(posedge _339) begin
        if (_337)
            _3090 <= _1151;
        else
            _3090 <= _44;
    end
    assign _3230 = _764[5:5];
    assign _3232 = _3230 ? _3090 : _1151;
    assign _3236 = _3214 ? _3235 : _3232;
    assign _3124 = _3111 + _3284;
    assign _3120 = _3111 == _3320;
    assign _3121 = ~ _3120;
    assign _3118 = _764[6:6];
    assign _3122 = _3118 & _3121;
    assign _3125 = _3122 ? _3124 : _3111;
    assign _3115 = _764[6:6];
    assign _3116 = ~ _3115;
    assign _3113 = _382[6:6];
    assign _3112 = f_chg_now[6:6];
    assign _3114 = _3112 & _3113;
    assign _3117 = _3114 & _3116;
    assign _3127 = _3117 ? _3284 : _3125;
    assign _3108 = _346 == _1350;
    assign _3128 = _3108 ? _3127 : _3111;
    assign _45 = _3128;
    always @(posedge _339) begin
        if (_337)
            _3111 <= _1151;
        else
            _3111 <= _45;
    end
    assign _3226 = _764[6:6];
    assign _3228 = _3226 ? _3111 : _1151;
    assign _3145 = _3132 + _3284;
    assign _3141 = _3132 == _3320;
    assign _3142 = ~ _3141;
    assign _3139 = _764[7:7];
    assign _3143 = _3139 & _3142;
    assign _3146 = _3143 ? _3145 : _3132;
    assign _3136 = _764[7:7];
    assign _3137 = ~ _3136;
    assign _3134 = _382[7:7];
    assign _3133 = f_chg_now[7:7];
    assign _3135 = _3133 & _3134;
    assign _3138 = _3135 & _3137;
    assign _3148 = _3138 ? _3284 : _3146;
    assign _3129 = _346 == _1350;
    assign _3149 = _3129 ? _3148 : _3132;
    assign _46 = _3149;
    always @(posedge _339) begin
        if (_337)
            _3132 <= _1151;
        else
            _3132 <= _46;
    end
    assign _3223 = _764[7:7];
    assign _3225 = _3223 ? _3132 : _1151;
    assign _3229 = _3217 ? _3228 : _3225;
    assign _3237 = _3216 ? _3236 : _3229;
    assign _3253 = _3213 ? _3252 : _3237;
    assign _3218 = _794[7:7];
    assign _3217 = _794[6:6];
    assign _3219 = _3217 | _3218;
    assign _3215 = _794[5:5];
    assign _3214 = _794[4:4];
    assign _3216 = _3214 | _3215;
    assign _3220 = _3216 | _3219;
    assign _3211 = _794[3:3];
    assign _3210 = _794[2:2];
    assign _3212 = _3210 | _3211;
    assign _3208 = _794[1:1];
    assign _3207 = _794[0:0];
    assign _3209 = _3207 | _3208;
    assign _3213 = _3209 | _3212;
    assign _3221 = _3213 | _3220;
    assign _3254 = _3221 ? _3253 : _1151;
    assign _3196 = f_watch[0:0];
    assign _3195 = _382[0:0];
    assign _3197 = _3195 & _3196;
    assign _3199 = _3197 ? _602 : _1151;
    assign _3191 = f_watch[1:1];
    assign _3190 = _382[1:1];
    assign _3192 = _3190 & _3191;
    assign _3194 = _3192 ? _581 : _1151;
    assign _3200 = _3194 < _3199;
    assign _3201 = _3200 ? _3199 : _3194;
    assign _3184 = f_watch[2:2];
    assign _3183 = _382[2:2];
    assign _3185 = _3183 & _3184;
    assign _3187 = _3185 ? _558 : _1151;
    assign _3179 = f_watch[3:3];
    assign _3178 = _382[3:3];
    assign _3180 = _3178 & _3179;
    assign _3182 = _3180 ? _537 : _1151;
    assign _3188 = _3182 < _3187;
    assign _3189 = _3188 ? _3187 : _3182;
    assign _3202 = _3189 < _3201;
    assign _3203 = _3202 ? _3201 : _3189;
    assign _3170 = f_watch[4:4];
    assign _3169 = _382[4:4];
    assign _3171 = _3169 & _3170;
    assign _3173 = _3171 ? _512 : _1151;
    assign _3165 = f_watch[5:5];
    assign _3164 = _382[5:5];
    assign _3166 = _3164 & _3165;
    assign _3168 = _3166 ? _491 : _1151;
    assign _3174 = _3168 < _3173;
    assign _3175 = _3174 ? _3173 : _3168;
    assign _3158 = f_watch[6:6];
    assign _3157 = _382[6:6];
    assign _3159 = _3157 & _3158;
    assign _3161 = _3159 ? _468 : _1151;
    assign _3153 = f_watch[7:7];
    assign _3152 = _382[7:7];
    assign _3154 = _3152 & _3153;
    assign _3156 = _3154 ? _447 : _1151;
    assign _3162 = _3156 < _3161;
    assign _3163 = _3162 ? _3161 : _3156;
    assign _3176 = _3163 < _3175;
    assign _3177 = _3176 ? _3175 : _3163;
    assign _3204 = _3177 < _3203;
    assign _3205 = _3204 ? _3203 : _3177;
    assign _3206 = f_unexp_now ? _3205 : _1151;
    assign _3255 = f_amb_now ? _3254 : _3206;
    assign _3150 = ts_reg[2:0];
    assign _3256 = _3150 < _3255;
    assign _3258 = _3256 ? ts_hi_m1 : _3257;
    assign _3260 = { _3258,
                     _3259 };
    assign _3261 = { _3260,
                     _1279,
                     _2672,
                     _369 };
    always @(posedge _339) begin
        if (_337)
            _3264 <= _3319;
        else
            _3264 <= _3261;
    end
    assign _47 = _3264;
    always @(posedge _339) begin
        if (_337)
            _3281 <= _3319;
        else
            if (_3280)
                _3281 <= _47;
    end
    assign _3274 = _3272 + _3284;
    assign _3275 = _3269 ? _3274 : _3272;
    assign _48 = _3275;
    always @(posedge _339) begin
        if (_337)
            _3272 <= _1151;
        else
            _3272 <= _48;
    end
    always @* begin
        case (_3272)
        0:
            _3324 <= _3281;
        1:
            _3324 <= _3287;
        2:
            _3324 <= _3293;
        3:
            _3324 <= _3299;
        4:
            _3324 <= _3305;
        5:
            _3324 <= _3311;
        6:
            _3324 <= _3317;
        default:
            _3324 <= _3323;
        endcase
    end
    assign _49 = _3324;
    assign _6892 = _49[7:0];
    assign _6891 = _1407[2:0];
    always @* begin
        case (_6891)
        0:
            _6898 <= _6892;
        1:
            _6898 <= _6893;
        2:
            _6898 <= _6894;
        3:
            _6898 <= _6895;
        4:
            _6898 <= _6896;
        default:
            _6898 <= _6897;
        endcase
    end
    assign _6900 = _99 ? _1359 : _6898;
    assign _6889 = _52[31:24];
    assign _6888 = _52[23:16];
    assign _6887 = _52[15:8];
    assign _51 = ram_cov_rdata;
    assign _3325 = ~ f_sweeping;
    assign _3326 = _1387 & _3325;
    assign _3328 = _3326 ? _51 : _1326;
    assign _52 = _3328;
    assign _6886 = _52[7:0];
    assign _6885 = _1407[1:0];
    always @* begin
        case (_6885)
        0:
            _6890 <= _6886;
        1:
            _6890 <= _6887;
        2:
            _6890 <= _6888;
        default:
            _6890 <= _6889;
        endcase
    end
    assign _6879 = _53[23:20];
    assign _6880 = { _2321,
                     _6879 };
    assign _6877 = _53[19:12];
    assign _6875 = _53[11:8];
    assign _6876 = { _2321,
                     _6875 };
    assign _3329 = { _1803,
                     _2177 };
    assign _53 = _3329;
    assign _6873 = _53[7:0];
    assign _6872 = _60[39:32];
    assign _6871 = _60[31:24];
    assign _6870 = _60[23:16];
    assign _6869 = _60[15:8];
    assign _3364 = 8'b00000001;
    assign _3365 = _3359 + _3364;
    assign _3361 = _3359 == _1357;
    assign _3362 = ~ _3361;
    assign _3353 = ~ _2114;
    assign _3350 = _2153 == _1151;
    assign _3351 = ~ _3350;
    assign _3347 = _1861 | _686;
    assign _3344 = ~ _2116;
    assign _3345 = _3343 & _3344;
    assign _3346 = _3345 & _1865;
    assign _3348 = _3346 & _3347;
    assign _3352 = _3348 & _3351;
    assign _3354 = _3352 & _3353;
    assign _3340 = _3335 & _3339;
    assign _3355 = _3340 | _3354;
    assign _3356 = _3355 | _92;
    assign _3363 = _3356 & _3362;
    assign _3366 = _3363 ? _3365 : _3359;
    assign _3368 = _3332 ? _1359 : _3366;
    assign _54 = _3368;
    always @(posedge _339) begin
        if (_337)
            _3359 <= _1359;
        else
            _3359 <= _54;
    end
    assign _3407 = _3401 + _3364;
    assign _3403 = _3401 == _1357;
    assign _3404 = ~ _3403;
    assign _3395 = ~ _1721;
    assign _3392 = _1760 == _1151;
    assign _3393 = ~ _3392;
    assign _3389 = _1465 | _700;
    assign _3386 = ~ _1723;
    assign _3387 = _3385 & _3386;
    assign _3388 = _3387 & _1469;
    assign _3390 = _3388 & _3389;
    assign _3394 = _3390 & _3393;
    assign _3396 = _3394 & _3395;
    assign _3339 = _3336 ? _3338 : _660;
    assign _3381 = _3378 & _3339;
    assign _3382 = _3380 | _3381;
    assign _3397 = _3382 | _3396;
    assign _3398 = _3397 | _91;
    assign _3405 = _3398 & _3404;
    assign _3408 = _3405 ? _3407 : _3401;
    assign _3410 = _3332 ? _1359 : _3408;
    assign _55 = _3410;
    always @(posedge _339) begin
        if (_337)
            _3401 <= _1359;
        else
            _3401 <= _55;
    end
    assign _3446 = _3440 + _3364;
    assign _3442 = _3440 == _1357;
    assign _3443 = ~ _3442;
    assign _3436 = _3433 & _660;
    assign _3437 = _3435 | _3436;
    assign _3444 = _3437 & _3443;
    assign _3447 = _3444 ? _3446 : _3440;
    assign _3449 = _3332 ? _1359 : _3447;
    assign _56 = _3449;
    always @(posedge _339) begin
        if (_337)
            _3440 <= _1359;
        else
            _3440 <= _56;
    end
    assign _3459 = _3453 + _3364;
    assign _3455 = _3453 == _1357;
    assign _3456 = ~ _3455;
    assign _3457 = _3450 & _3456;
    assign _3460 = _3457 ? _3459 : _3453;
    assign _3462 = _3332 ? _1359 : _3460;
    assign _57 = _3462;
    always @(posedge _339) begin
        if (_337)
            _3453 <= _1359;
        else
            _3453 <= _57;
    end
    assign _3491 = _3485 + _3364;
    assign _3487 = _3485 == _1357;
    assign _3488 = ~ _3487;
    assign _3489 = _3482 & _3488;
    assign _3492 = _3489 ? _3491 : _3485;
    assign _3476 = _1337[5:5];
    assign _3475 = _3473 == _2321;
    assign _3477 = _3475 ? _3476 : _1143;
    assign _3478 = _3471 ? _3477 : _1143;
    assign _58 = _3478;
    always @(posedge _339) begin
        if (_337)
            _3332 <= _1143;
        else
            _3332 <= _58;
    end
    assign _3494 = _3332 ? _1359 : _3492;
    assign _59 = _3494;
    always @(posedge _339) begin
        if (_337)
            _3485 <= _1359;
        else
            _3485 <= _59;
    end
    assign _3495 = { _3485,
                     _3453,
                     _3440,
                     _3401,
                     _3359 };
    assign _60 = _3495;
    assign _6868 = _60[7:0];
    assign _6867 = _1407[3:0];
    always @* begin
        case (_6867)
        0:
            _6882 <= _6868;
        1:
            _6882 <= _6869;
        2:
            _6882 <= _6870;
        3:
            _6882 <= _6871;
        4:
            _6882 <= _6872;
        5:
            _6882 <= _6873;
        6:
            _6882 <= _6876;
        7:
            _6882 <= _6877;
        8:
            _6882 <= _6880;
        default:
            _6882 <= _1359;
        endcase
    end
    assign _61 = _1449;
    assign _6863 = { gnd,
                     _61 };
    assign _6862 = { _1151,
                     _2703 };
    assign _6859 = _2691[4:0];
    assign _6857 = _2691[5:5];
    assign _6860 = { _6857,
                     _2446,
                     _6859 };
    assign _6856 = 8'b01000000;
    assign _6855 = 8'b00100000;
    assign _6854 = 8'b00100100;
    assign _6853 = 8'b00000010;
    assign _3549 = 1'b1;
    assign _3511 = _2445 & _3510;
    assign _3545 = _3511 & _3544;
    assign _3550 = _3545 ? _3549 : _3548;
    assign _3552 = _3498 ? _1143 : _3550;
    assign _62 = _3552;
    always @(posedge _339) begin
        if (_337)
            _3548 <= _1143;
        else
            _3548 <= _62;
    end
    assign _63 = _3548;
    assign _64 = f_sweeping;
    assign _65 = f_image_valid;
    assign _6852 = { _65,
                     _64,
                     _63,
                     _2768 };
    assign _3561 = _1407[3:0];
    assign _3563 = _3561 == _2311;
    assign _3564 = _3563 ? _1337 : _2515;
    assign _3565 = _3560 ? _3564 : _2515;
    assign _66 = _3565;
    always @(posedge _339) begin
        if (_337)
            _2515 <= _1359;
        else
            _2515 <= _66;
    end
    assign _3566 = _1407[3:0];
    assign _3568 = _3566 == _2316;
    assign _3569 = _3568 ? _1337 : _2518;
    assign _3570 = _3560 ? _3569 : _2518;
    assign _67 = _3570;
    always @(posedge _339) begin
        if (_337)
            _2518 <= _1359;
        else
            _2518 <= _67;
    end
    assign _3571 = _1407[3:0];
    assign _3573 = _3571 == _2321;
    assign _3574 = _3573 ? _1337 : _2521;
    assign _3575 = _3560 ? _3574 : _2521;
    assign _68 = _3575;
    always @(posedge _339) begin
        if (_337)
            _2521 <= _1359;
        else
            _2521 <= _68;
    end
    assign _6850 = _1407[3:0];
    always @* begin
        case (_6850)
        0:
            _6865 <= _2521;
        1:
            _6865 <= _2518;
        2:
            _6865 <= _2515;
        3:
            _6865 <= _6852;
        4:
            _6865 <= _6853;
        5:
            _6865 <= _6854;
        6:
            _6865 <= _6855;
        7:
            _6865 <= _6856;
        8:
            _6865 <= _6513;
        9:
            _6865 <= _6521;
        10:
            _6865 <= _6529;
        11:
            _6865 <= _6537;
        12:
            _6865 <= _6860;
        13:
            _6865 <= _6862;
        14:
            _6865 <= _6863;
        default:
            _6865 <= _1359;
        endcase
    end
    assign _6846 = _71[15:8];
    assign _3609 = _3607 ? _3284 : _3598;
    assign _3597 = f_lane0_out ? _3302 : _3290;
    assign _3598 = _3591 ? _3597 : _3594;
    assign _3610 = _2059 ? _3609 : _3598;
    assign _3612 = _3577 ? _1151 : _3610;
    assign _3614 = _3343 ? _1151 : _3612;
    assign _69 = _3614;
    always @(posedge _339) begin
        if (_337)
            _3594 <= _1151;
        else
            _3594 <= _69;
    end
    assign _3655 = { _686,
                     _689,
                     _692,
                     _695,
                     gnd,
                     _3594 };
    assign _3648 = _3646 ? _3284 : _3637;
    assign _3636 = f_lane1_out ? _3302 : _3290;
    assign _3637 = _3630 ? _3636 : _3633;
    assign _3649 = _1666 ? _3648 : _3637;
    assign _3651 = _3616 ? _1151 : _3649;
    assign _3653 = _3385 ? _1151 : _3651;
    assign _70 = _3653;
    always @(posedge _339) begin
        if (_337)
            _3633 <= _1151;
        else
            _3633 <= _70;
    end
    assign _3654 = { _700,
                     _703,
                     _706,
                     _709,
                     gnd,
                     _3633 };
    assign _3656 = { _3654,
                     _3655 };
    assign _71 = _3656;
    assign _6845 = _71[7:0];
    assign _6844 = _3662[23:16];
    assign _6843 = _3662[15:8];
    assign _3661 = 24'b000000000000000000000000;
    assign _3673 = _74[31:8];
    assign _3669 = _1407[3:0];
    assign _3671 = _3669 == _2281;
    assign _3667 = _1321 == _1151;
    assign _3665 = _1313 & _1318;
    assign _3668 = _3665 & _3667;
    assign _3672 = _3668 & _3671;
    assign _3674 = _3672 ? _3673 : _3662;
    assign _3675 = _3664 ? _3674 : _3662;
    assign _3676 = _3659 ? _3675 : _3662;
    assign _72 = _3676;
    always @(posedge _339) begin
        if (_337)
            _3662 <= _3661;
        else
            _3662 <= _72;
    end
    assign _6842 = _3662[7:0];
    assign _3677 = 32'b00000000000000000000000000000001;
    assign _3678 = ts_reg + _3677;
    assign _73 = _3678;
    always @(posedge _339) begin
        if (_337)
            ts_reg <= _1326;
        else
            ts_reg <= _73;
    end
    assign _74 = ts_reg;
    assign _6841 = _74[7:0];
    assign _75 = _1279;
    assign _6840 = { _2446,
                     _75 };
    assign _3751 = _3747 ? _3739 : _3750;
    assign _3753 = _3498 ? _1151 : _3751;
    assign _76 = _3753;
    always @(posedge _339) begin
        if (_337)
            _3750 <= _1151;
        else
            _3750 <= _76;
    end
    assign _77 = _3750;
    assign _3746 = ~ _3745;
    assign _3736 = _3684 ? _3284 : _3290;
    assign _3733 = _3708 ? _3296 : _3302;
    assign _3737 = _3700 ? _3736 : _3733;
    assign _3729 = _3717 ? _3308 : _3314;
    assign _3730 = _3722 ? _3729 : _3320;
    assign _3738 = _3713 ? _3737 : _3730;
    assign _3721 = _3720 & _3336;
    assign _3714 = _1786 | _1385;
    assign _3715 = _3714 | _3692;
    assign _3716 = _3715 | _1439;
    assign _3717 = f_sweeping & _3716;
    assign _3722 = _3717 | _3721;
    assign _3723 = _3722 | _1455;
    assign _3709 = f_image_valid & _2437;
    assign _3710 = ~ _3709;
    assign _3711 = _2422 & _3710;
    assign _3706 = _3703[1:1];
    assign _3707 = _3706 & _2364;
    assign _3761 = _1407[5:5];
    assign _3763 = _3761 == _1143;
    assign _3765 = _3763 ? _1350 : _2446;
    assign _3758 = _1407[5:5];
    assign _3760 = _3758 == _3549;
    assign _3767 = _3760 ? _1351 : _3765;
    assign _3768 = _3756 ? _3767 : _2446;
    assign _78 = _3768;
    always @(posedge _339) begin
        if (_337)
            _3703 <= _2446;
        else
            _3703 <= _78;
    end
    assign _3704 = _3703[0:0];
    assign _3705 = _3704 & _2338;
    assign _3708 = _3705 | _3707;
    assign _3712 = _3708 | _3711;
    assign _79 = _1275;
    always @(posedge _339) begin
        if (_337)
            _1343 <= _1143;
        else
            _1343 <= _79;
    end
    assign _3697 = _1275 | _1343;
    assign _3696 = _1385 & _1387;
    assign _3698 = _3696 & _3697;
    assign _3694 = ~ _1387;
    assign _3691 = _1321 == _3290;
    assign _3686 = _1305 == _1151;
    assign _3687 = _3659 & _3686;
    assign _3688 = _3687 & _1313;
    assign _3689 = _3688 & _1318;
    assign _3692 = _3689 & _3691;
    assign _1409 = 2'b11;
    assign _1408 = _1407[1:0];
    assign _1410 = _1408 == _1409;
    assign _3771 = _1410 ? _3549 : _1143;
    assign _1323 = _1321 == _3290;
    assign _1324 = _1320 & _1323;
    assign _3772 = _1324 ? _3771 : _1143;
    assign _80 = _3772;
    always @(posedge _339) begin
        if (_337)
            _1385 <= _1143;
        else
            _1385 <= _80;
    end
    assign _3693 = _1385 | _3692;
    assign _3695 = _3693 & _3694;
    assign _3699 = _3695 | _3698;
    assign _3683 = ~ _1387;
    assign _3682 = _1786 | _3681;
    assign _3684 = _3682 & _3683;
    assign _3700 = _3684 | _3699;
    assign _3713 = _3700 | _3712;
    assign _3724 = _3713 | _3723;
    assign _3739 = _3724 ? _3738 : _1151;
    assign _3741 = _3739 == _1151;
    assign _3742 = ~ _3741;
    assign _3747 = _3742 & _3746;
    assign _3779 = _3747 ? _3549 : _3745;
    assign _3775 = _1337[3:3];
    assign _3774 = _3473 == _2321;
    assign _3776 = _3774 ? _3775 : _1143;
    assign _3777 = _3471 ? _3776 : _1143;
    assign _81 = _3777;
    always @(posedge _339) begin
        if (_337)
            _3498 <= _1143;
        else
            _3498 <= _81;
    end
    assign _3781 = _3498 ? _1143 : _3779;
    assign _82 = _3781;
    always @(posedge _339) begin
        if (_337)
            _3745 <= _1143;
        else
            _3745 <= _82;
    end
    assign _83 = _3745;
    assign _84 = _658;
    assign _85 = _1280;
    always @(posedge _339) begin
        if (_337)
            _1283 <= _1359;
        else
            _1283 <= _85;
    end
    assign _1280 = { _1279,
                     f_winner };
    assign _3480 = _1280 == _1283;
    assign _3481 = ~ _3480;
    assign _3782 = ~ _1275;
    assign _3783 = _1272 & _3782;
    assign _86 = _3783;
    always @(posedge _339) begin
        if (_337)
            _1275 <= _1143;
        else
            _1275 <= _86;
    end
    assign _1271 = _1270[2:2];
    assign _1272 = _1267 & _1271;
    assign _3479 = _1272 & _1275;
    assign _3482 = _3479 & _3481;
    assign _3785 = _3482 ? _3549 : _2681;
    assign _3787 = _2438 ? _1143 : _3785;
    assign _87 = _3787;
    always @(posedge _339) begin
        if (_337)
            _2681 <= _1143;
        else
            _2681 <= _87;
    end
    assign _88 = _2681;
    assign _3450 = _105 & _2960;
    assign _3792 = _3450 ? _3549 : _3790;
    assign _3794 = _2438 ? _1143 : _3792;
    assign _89 = _3794;
    always @(posedge _339) begin
        if (_337)
            _3790 <= _1143;
        else
            _3790 <= _89;
    end
    assign _90 = _3790;
    assign _3795 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3795;
    assign _91 = f_pkt_drop1;
    assign _3797 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3797;
    assign _92 = f_pkt_drop0;
    assign _3804 = _92 | _91;
    assign _3802 = _280 & _3338;
    assign _3434 = ~ _3433;
    assign _3427 = _3413 & f_eng_push;
    assign _3435 = _3427 & _3434;
    assign _3379 = ~ _3378;
    assign _3375 = _3371 & _3374;
    assign _3380 = _3375 & _3379;
    assign _3799 = _3380 | _3435;
    assign _93 = _3799;
    assign _3800 = f_rx_push & _660;
    assign _3801 = _3800 | _93;
    assign _3803 = _3801 | _3802;
    assign _3805 = _3803 | _3804;
    assign _3807 = _3805 ? _3549 : _2678;
    assign _3809 = _2438 ? _1143 : _3807;
    assign _94 = _3809;
    always @(posedge _339) begin
        if (_337)
            _2678 <= _1143;
        else
            _2678 <= _94;
    end
    assign _95 = _2678;
    assign _6838 = { _95,
                     _90,
                     _88,
                     _84,
                     _83,
                     _77 };
    assign _3811 = _3473 == _2301;
    assign _3812 = _3811 ? _1337 : _2512;
    assign _3813 = _3471 ? _3812 : _2512;
    assign _96 = _3813;
    always @(posedge _339) begin
        if (_337)
            _2512 <= _1359;
        else
            _2512 <= _96;
    end
    assign _6837 = { _2446,
                     _2434 };
    assign _6835 = { _2446,
                     _2429 };
    assign _6833 = { _2446,
                     _1270 };
    assign _97 = f_in_fetch;
    assign _98 = _3338;
    assign _99 = _2710;
    assign _6830 = ~ _99;
    assign _100 = _2757;
    assign _6829 = ~ _100;
    assign _2642 = _771[60:60];
    assign _2643 = f_in_eval & _2642;
    assign _101 = _2643;
    assign _3822 = _771[61:61];
    assign _3823 = _2444 & _3822;
    assign _3825 = _3823 ? _3549 : _2716;
    assign _3816 = _1337[2:2];
    assign _3815 = _3473 == _2321;
    assign _3817 = _3815 ? _3816 : _1143;
    assign _3818 = _3471 ? _3817 : _1143;
    assign _102 = _3818;
    always @(posedge _339) begin
        if (_337)
            _3821 <= _1143;
        else
            _3821 <= _102;
    end
    assign _3827 = _3821 ? _1143 : _3825;
    assign _3829 = _2438 ? _1143 : _3827;
    assign _103 = _3829;
    always @(posedge _339) begin
        if (_337)
            _2716 <= _1143;
        else
            _2716 <= _103;
    end
    assign _3849 = _106 + _2316;
    assign _3847 = _106 - _2316;
    assign _3850 = _2962 ? _3849 : _3847;
    assign _3268 = ~ _2710;
    assign _3835 = _1407[2:0];
    assign _3837 = _3835 == _3308;
    assign _3833 = _1321 == _3296;
    assign _3834 = _3831 & _3833;
    assign _3838 = _3834 & _3837;
    assign _3841 = _3838 ? _3549 : _1143;
    assign _104 = _3841;
    always @(posedge _339) begin
        if (_337)
            _3267 <= _1143;
        else
            _3267 <= _104;
    end
    assign _3269 = _3267 & _3268;
    assign _2960 = _106 == _2281;
    assign _2961 = ~ _2960;
    always @(posedge _339) begin
        if (_337)
            _3844 <= _1143;
        else
            _3844 <= f_viol_now;
    end
    assign _105 = _3844;
    assign _2962 = _105 & _2961;
    assign _3845 = _2962 ^ _3269;
    assign _3851 = _3845 ? _3850 : _106;
    always @(posedge _339) begin
        if (_337)
            _3854 <= _2321;
        else
            _3854 <= _3851;
    end
    assign _106 = _3854;
    assign _2710 = _106 == _2321;
    assign _2711 = ~ _2710;
    assign _3858 = _1337[4:0];
    assign _3855 = _1407[3:0];
    assign _3857 = _3855 == _2256;
    assign _3859 = _3857 ? _3858 : _2703;
    assign _3860 = _3560 ? _3859 : _2703;
    assign _107 = _3860;
    always @(posedge _339) begin
        if (_337)
            _2703 <= _2768;
        else
            _2703 <= _107;
    end
    assign _2704 = { gnd,
                     _2703 };
    assign _2705 = _2704 < _281;
    assign _2706 = ~ _2705;
    assign _2700 = _2691[5:5];
    assign _2707 = _2700 & _2706;
    assign _2690 = 6'b000000;
    assign _3865 = _1337[4:0];
    assign _3864 = _1337[7:7];
    assign _3866 = { _3864,
                     _3865 };
    assign _3861 = _1407[3:0];
    assign _3863 = _3861 == _2261;
    assign _3867 = _3863 ? _3866 : _2691;
    assign _3868 = _3560 ? _3867 : _2691;
    assign _108 = _3868;
    always @(posedge _339) begin
        if (_337)
            _2691 <= _2690;
        else
            _2691 <= _108;
    end
    assign _2692 = _2691[4:0];
    assign _2694 = _2692 == _2768;
    assign _2696 = _2694 ? _2774 : _2692;
    assign _2697 = { gnd,
                     _2696 };
    assign _2698 = _139 < _2697;
    assign _2699 = ~ _2698;
    assign _2708 = _2699 | _2707;
    assign _2712 = _2708 | _2711;
    assign _2713 = _2712 | _2647;
    assign _2717 = _2713 | _2716;
    assign _109 = _2717;
    assign _3874 = f_policy == _1409;
    assign _3876 = _3874 ? _3549 : _2647;
    assign _3872 = f_policy == _2446;
    assign _3878 = _3872 ? _3549 : _3876;
    assign _3879 = f_viol_now ? _3878 : _2647;
    assign _3880 = _1267 ? _2647 : _3879;
    assign _3870 = _346 == _1351;
    assign _3881 = _3870 ? _3880 : _2647;
    assign _3883 = _2438 ? _1143 : _3881;
    assign _110 = _3883;
    always @(posedge _339) begin
        if (_337)
            _2647 <= _1143;
        else
            _2647 <= _110;
    end
    assign _111 = _2647;
    assign _6762 = _2444 ? _1351 : _346;
    assign _6758 = _3899 ? _1350 : _346;
    assign _6749 = f_policy == _1409;
    assign _6751 = _6749 ? _2446 : _346;
    assign _6748 = f_policy == _1351;
    assign _6753 = _6748 ? _1350 : _6751;
    assign _6747 = f_policy == _2446;
    assign _6755 = _6747 ? _2446 : _6753;
    assign _6756 = f_viol_now ? _6755 : _346;
    assign _1262 = f_chgmask3 & f_multi_eff;
    assign _1264 = _1262 == _1359;
    assign _1255 = _1215 == _1140;
    assign _1250 = 16'b0000000000000000;
    assign _1251 = _1215 == _1250;
    assign _1252 = _1251 & _1232;
    assign _1249 = _1191 == _1211;
    assign _1253 = _1249 | _1252;
    assign _1256 = _1190 ? _1255 : _1253;
    assign _1246 = _745[3:0];
    assign _1248 = _1246 == _2321;
    assign _1257 = _1248 | _1256;
    assign _1244 = _1215 == _1140;
    assign _1240 = _1215 == _1250;
    assign _1241 = _1240 & _1232;
    assign _1238 = _1191 == _1211;
    assign _1242 = _1238 | _1241;
    assign _1245 = _1190 ? _1244 : _1242;
    assign _1236 = _1202 == _1140;
    always @(posedge _339) begin
        if (_337)
            _1130 <= _1151;
        else
            _1130 <= _1127;
    end
    assign _1231 = { _1158,
                     _1130 };
    assign _1232 = _1188 < _1231;
    assign _1229 = _1202 == _1250;
    assign _1233 = _1229 & _1232;
    assign _1227 = _1191 == _1199;
    assign _1234 = _1227 | _1233;
    assign _1237 = _1190 ? _1236 : _1234;
    assign _1226 = _788[104:103];
    always @* begin
        case (_1226)
        0:
            _1258 <= vdd;
        1:
            _1258 <= _1237;
        2:
            _1258 <= _1245;
        default:
            _1258 <= _1257;
        endcase
    end
    assign _1225 = ~ _718;
    assign _1259 = _1225 | _1258;
    assign _1222 = _788[62:62];
    assign _1220 = _788[61:58];
    always @* begin
        case (_1220)
        0:
            _1221 <= vdd;
        1:
            _1221 <= _648;
        2:
            _1221 <= _652;
        3:
            _1221 <= _656;
        4:
            _1221 <= _658;
        5:
            _1221 <= _660;
        6:
            _1221 <= f_flag6;
        7:
            _1221 <= _681;
        8:
            _1221 <= _686;
        9:
            _1221 <= _689;
        10:
            _1221 <= _692;
        11:
            _1221 <= _695;
        12:
            _1221 <= _700;
        13:
            _1221 <= _703;
        14:
            _1221 <= _706;
        default:
            _1221 <= _709;
        endcase
    end
    assign _1223 = _1221 ^ _1222;
    assign _1215 = _788[57:42];
    assign _1217 = _1215 == _1140;
    assign _1210 = 17'b00000000000000000;
    assign _1206 = _1088[57:42];
    assign _1207 = { gnd,
                     _1206 };
    assign _1208 = _1207 + _1195;
    always @(posedge _339) begin
        if (_337)
            _1211 <= _1210;
        else
            _1211 <= _1208;
    end
    assign _1212 = _1211 < _1191;
    assign _1213 = ~ _1212;
    assign _1202 = _788[41:26];
    assign _1204 = _1202 == _1250;
    assign _1119 = _1089[0:0];
    assign _1121 = _1119 ? _610 : _1151;
    assign _1116 = _1089[1:1];
    assign _1118 = _1116 ? _589 : _1151;
    assign _1122 = _1118 < _1121;
    assign _1123 = _1122 ? _1121 : _1118;
    assign _1111 = _1089[2:2];
    assign _1113 = _1111 ? _566 : _1151;
    assign _1108 = _1089[3:3];
    assign _1110 = _1108 ? _545 : _1151;
    assign _1114 = _1110 < _1113;
    assign _1115 = _1114 ? _1113 : _1110;
    assign _1124 = _1115 < _1123;
    assign _1125 = _1124 ? _1123 : _1115;
    assign _1101 = _1089[4:4];
    assign _1103 = _1101 ? _520 : _1151;
    assign _1098 = _1089[5:5];
    assign _1100 = _1098 ? _499 : _1151;
    assign _1104 = _1100 < _1103;
    assign _1105 = _1104 ? _1103 : _1100;
    assign _1093 = _1089[6:6];
    assign _1095 = _1093 ? _476 : _1151;
    assign _1089 = _1088[23:16];
    assign _1090 = _1089[7:7];
    assign _1092 = _1090 ? _455 : _1151;
    assign _1096 = _1092 < _1095;
    assign _1097 = _1096 ? _1095 : _1092;
    assign _1106 = _1097 < _1105;
    assign _1107 = _1106 ? _1105 : _1097;
    assign _1126 = _1107 < _1125;
    assign _1127 = _1126 ? _1125 : _1107;
    assign _1194 = 14'b00000000000000;
    assign _1195 = { _1194,
                     _1127 };
    assign _1088 = _430[511:400];
    assign _1192 = _1088[41:26];
    assign _1193 = { gnd,
                     _1192 };
    assign _1196 = _1193 + _1195;
    always @(posedge _339) begin
        if (_337)
            _1199 <= _1210;
        else
            _1199 <= _1196;
    end
    assign _1191 = { gnd,
                     _1188 };
    assign _1200 = _1191 < _1199;
    assign _1201 = ~ _1200;
    assign _1205 = _1201 | _1204;
    assign _1214 = _1205 & _1213;
    assign _1133 = _788[25:24];
    always @* begin
        case (_1133)
        0:
            _1188 <= _397;
        1:
            _1188 <= _400;
        2:
            _1188 <= _403;
        default:
            _1188 <= _403;
        endcase
    end
    assign _1190 = _1188 == _1140;
    assign _1218 = _1190 ? _1217 : _1214;
    assign _1182 = f_changed_all & f_chgmask3;
    assign _1184 = _1182 == _1359;
    assign _1185 = ~ _1184;
    assign _1181 = f_chgmask3 == _1359;
    assign _1186 = _1181 | _1185;
    assign _1175 = _788[7:0];
    assign _1173 = _788[15:8];
    assign _1174 = _369 ^ _1173;
    assign _1176 = _1174 & _1175;
    assign _1178 = _1176 == _1359;
    assign _1179 = f_valid3 & _1178;
    assign _1187 = _1179 & _1186;
    assign _1219 = _1187 & _1218;
    assign _1224 = _1219 & _1223;
    assign _1260 = _1224 & _1259;
    assign _1261 = f_in_eval & _1260;
    assign _1265 = _1261 & _1264;
    assign f_fire3 = _1265 & _803;
    assign _767 = f_chgmask0 & f_multi_eff;
    assign _769 = _767 == _1359;
    assign _755 = _638 == _1140;
    assign _751 = _638 == _1250;
    assign _752 = _751 & _729;
    assign _749 = _408 == _634;
    assign _753 = _749 | _752;
    assign _756 = _406 ? _755 : _753;
    assign _746 = _745[3:0];
    assign _748 = _746 == _2321;
    assign _757 = _748 | _756;
    assign _741 = _638 == _1140;
    assign _737 = _638 == _1250;
    assign _738 = _737 & _729;
    assign _735 = _408 == _634;
    assign _739 = _735 | _738;
    assign _742 = _406 ? _741 : _739;
    assign _733 = _625 == _1140;
    always @(posedge _339) begin
        if (_337)
            _727 <= _1151;
        else
            _727 <= _617;
    end
    assign _728 = { _1158,
                    _727 };
    assign _729 = _404 < _728;
    assign _723 = _625 == _1250;
    assign _730 = _723 & _729;
    assign _721 = _408 == _622;
    assign _731 = _721 | _730;
    assign _734 = _406 ? _733 : _731;
    assign _720 = _362[104:103];
    always @* begin
        case (_720)
        0:
            _758 <= vdd;
        1:
            _758 <= _734;
        2:
            _758 <= _742;
        default:
            _758 <= _757;
        endcase
    end
    assign _719 = ~ _718;
    assign _759 = _719 | _758;
    assign _711 = _362[62:62];
    assign _643 = _362[61:58];
    always @* begin
        case (_643)
        0:
            _710 <= vdd;
        1:
            _710 <= _648;
        2:
            _710 <= _652;
        3:
            _710 <= _656;
        4:
            _710 <= _658;
        5:
            _710 <= _660;
        6:
            _710 <= f_flag6;
        7:
            _710 <= _681;
        8:
            _710 <= _686;
        9:
            _710 <= _689;
        10:
            _710 <= _692;
        11:
            _710 <= _695;
        12:
            _710 <= _700;
        13:
            _710 <= _703;
        14:
            _710 <= _706;
        default:
            _710 <= _709;
        endcase
    end
    assign _712 = _710 ^ _711;
    assign _638 = _362[57:42];
    assign _640 = _638 == _1140;
    assign _629 = _431[57:42];
    assign _630 = { gnd,
                    _629 };
    assign _631 = _630 + _618;
    always @(posedge _339) begin
        if (_337)
            _634 <= _1210;
        else
            _634 <= _631;
    end
    assign _635 = _634 < _408;
    assign _636 = ~ _635;
    assign _625 = _362[41:26];
    assign _627 = _625 == _1250;
    assign _591 = _435[0:0];
    assign _611 = _591 ? _610 : _1151;
    assign _570 = _435[1:1];
    assign _590 = _570 ? _589 : _1151;
    assign _612 = _590 < _611;
    assign _613 = _612 ? _611 : _590;
    assign _547 = _435[2:2];
    assign _567 = _547 ? _566 : _1151;
    assign _526 = _435[3:3];
    assign _546 = _526 ? _545 : _1151;
    assign _568 = _546 < _567;
    assign _569 = _568 ? _567 : _546;
    assign _614 = _569 < _613;
    assign _615 = _614 ? _613 : _569;
    assign _501 = _435[4:4];
    assign _521 = _501 ? _520 : _1151;
    assign _480 = _435[5:5];
    assign _500 = _480 ? _499 : _1151;
    assign _522 = _500 < _521;
    assign _523 = _522 ? _521 : _500;
    assign _457 = _435[6:6];
    assign _477 = _457 ? _476 : _1151;
    assign _435 = _431[23:16];
    assign _436 = _435[7:7];
    assign _456 = _436 ? _455 : _1151;
    assign _478 = _456 < _477;
    assign _479 = _478 ? _477 : _456;
    assign _524 = _479 < _523;
    assign _525 = _524 ? _523 : _479;
    assign _616 = _525 < _615;
    assign _617 = _616 ? _615 : _525;
    assign _618 = { _1194,
                    _617 };
    assign _431 = _430[175:64];
    assign _432 = _431[41:26];
    assign _433 = { gnd,
                    _432 };
    assign _619 = _433 + _618;
    always @(posedge _339) begin
        if (_337)
            _622 <= _1210;
        else
            _622 <= _619;
    end
    assign _408 = { gnd,
                    _404 };
    assign _623 = _408 < _622;
    assign _624 = ~ _623;
    assign _628 = _624 | _627;
    assign _637 = _628 & _636;
    assign _394 = _362[25:24];
    always @* begin
        case (_394)
        0:
            _404 <= _397;
        1:
            _404 <= _400;
        2:
            _404 <= _403;
        default:
            _404 <= _403;
        endcase
    end
    assign _406 = _404 == _1140;
    assign _641 = _406 ? _640 : _637;
    assign _388 = f_changed_all & f_chgmask0;
    assign _390 = _388 == _1359;
    assign _391 = ~ _390;
    assign _379 = f_chgmask0 == _1359;
    assign _392 = _379 | _391;
    assign _372 = _362[7:0];
    assign _370 = _362[15:8];
    assign _371 = _369 ^ _370;
    assign _373 = _371 & _372;
    assign _375 = _373 == _1359;
    assign _6487 = f_beat + _3284;
    assign _3900 = _3899 ? _3897 : _1279;
    assign _3887 = _2438 ? _2434 : _3886;
    assign _112 = _3887;
    always @(posedge _339) begin
        if (_337)
            _3886 <= _2690;
        else
            _3886 <= _112;
    end
    assign _3890 = f_policy == _1351;
    assign _3891 = _3890 ? _3886 : _1279;
    assign _3892 = f_viol_now ? _3891 : _1279;
    assign _3901 = _1267 ? _3900 : _3892;
    assign _3888 = _346 == _1351;
    assign _3902 = _3888 ? _3901 : _1279;
    assign _3903 = _2438 ? _2429 : _3902;
    assign _113 = _3903;
    always @(posedge _339) begin
        if (_337)
            _1279 <= _2690;
        else
            _1279 <= _113;
    end
    assign _3896 = _788[110:105];
    assign _3895 = _782[110:105];
    assign _3894 = _776[110:105];
    assign _3893 = _362[110:105];
    always @* begin
        case (f_winner)
        0:
            _3897 <= _3893;
        1:
            _3897 <= _3894;
        2:
            _3897 <= _3895;
        default:
            _3897 <= _3896;
        endcase
    end
    assign _3898 = _3897 == _1279;
    assign _3899 = ~ _3898;
    assign _6483 = _3899 ? _1151 : f_beat;
    assign _6478 = f_policy == _1351;
    assign _6480 = _6478 ? _1151 : f_beat;
    assign _2665 = f_changed_all & f_watch;
    assign _2667 = _2665 == _1359;
    assign _2668 = ~ _2667;
    assign _2663 = ~ _1267;
    assign _2664 = f_in_eval & _2663;
    assign f_unexp_now = _2664 & _2668;
    assign _3907 = ~ f_amb_now;
    assign _3908 = _2662 & _3907;
    assign _3910 = _3908 ? _3549 : _3906;
    assign _3911 = _1267 ? _3906 : _3910;
    assign _3906 = _2445 ? _1143 : _2660;
    assign _3904 = _346 == _1351;
    assign _3912 = _3904 ? _3911 : _3906;
    assign _114 = _3912;
    always @(posedge _339) begin
        if (_337)
            _2660 <= _1143;
        else
            _2660 <= _114;
    end
    assign _2661 = ~ _2660;
    assign _6469 = 16'b0000000000000001;
    assign _6470 = _397 + _6469;
    assign _6466 = _397 == _1140;
    assign _6467 = ~ _6466;
    assign _6468 = _6427 & _6467;
    assign _6471 = _6468 ? _6470 : _397;
    assign _6411 = _771[26:24];
    assign _6409 = _788[93:91];
    assign _6408 = _782[93:91];
    assign _6407 = _776[93:91];
    assign _6406 = _362[93:91];
    assign _1076 = f_chgmask2 & f_multi_eff;
    assign _1078 = _1076 == _1359;
    assign _1069 = _1026 == _1140;
    assign _1065 = _1026 == _1250;
    assign _1066 = _1065 & _1046;
    assign _1063 = _962 == _1022;
    assign _1067 = _1063 | _1066;
    assign _1070 = _961 ? _1069 : _1067;
    assign _1060 = _745[3:0];
    assign _1062 = _1060 == _2321;
    assign _1071 = _1062 | _1070;
    assign _1058 = _1026 == _1140;
    assign _1054 = _1026 == _1250;
    assign _1055 = _1054 & _1046;
    assign _1052 = _962 == _1022;
    assign _1056 = _1052 | _1055;
    assign _1059 = _961 ? _1058 : _1056;
    assign _1050 = _1013 == _1140;
    always @(posedge _339) begin
        if (_337)
            _1044 <= _1151;
        else
            _1044 <= _1005;
    end
    assign _1045 = { _1158,
                     _1044 };
    assign _1046 = _959 < _1045;
    assign _1040 = _1013 == _1250;
    assign _1047 = _1040 & _1046;
    assign _1038 = _962 == _1010;
    assign _1048 = _1038 | _1047;
    assign _1051 = _961 ? _1050 : _1048;
    assign _1037 = _782[104:103];
    always @* begin
        case (_1037)
        0:
            _1072 <= vdd;
        1:
            _1072 <= _1051;
        2:
            _1072 <= _1059;
        default:
            _1072 <= _1071;
        endcase
    end
    assign _1036 = ~ _718;
    assign _1073 = _1036 | _1072;
    assign _1033 = _782[62:62];
    assign _1031 = _782[61:58];
    always @* begin
        case (_1031)
        0:
            _1032 <= vdd;
        1:
            _1032 <= _648;
        2:
            _1032 <= _652;
        3:
            _1032 <= _656;
        4:
            _1032 <= _658;
        5:
            _1032 <= _660;
        6:
            _1032 <= f_flag6;
        7:
            _1032 <= _681;
        8:
            _1032 <= _686;
        9:
            _1032 <= _689;
        10:
            _1032 <= _692;
        11:
            _1032 <= _695;
        12:
            _1032 <= _700;
        13:
            _1032 <= _703;
        14:
            _1032 <= _706;
        default:
            _1032 <= _709;
        endcase
    end
    assign _1034 = _1032 ^ _1033;
    assign _1026 = _782[57:42];
    assign _1028 = _1026 == _1140;
    assign _1017 = _963[57:42];
    assign _1018 = { gnd,
                     _1017 };
    assign _1019 = _1018 + _1006;
    always @(posedge _339) begin
        if (_337)
            _1022 <= _1210;
        else
            _1022 <= _1019;
    end
    assign _1023 = _1022 < _962;
    assign _1024 = ~ _1023;
    assign _1013 = _782[41:26];
    assign _1015 = _1013 == _1250;
    assign _997 = _967[0:0];
    assign _999 = _997 ? _610 : _1151;
    assign _994 = _967[1:1];
    assign _996 = _994 ? _589 : _1151;
    assign _1000 = _996 < _999;
    assign _1001 = _1000 ? _999 : _996;
    assign _989 = _967[2:2];
    assign _991 = _989 ? _566 : _1151;
    assign _986 = _967[3:3];
    assign _988 = _986 ? _545 : _1151;
    assign _992 = _988 < _991;
    assign _993 = _992 ? _991 : _988;
    assign _1002 = _993 < _1001;
    assign _1003 = _1002 ? _1001 : _993;
    assign _979 = _967[4:4];
    assign _981 = _979 ? _520 : _1151;
    assign _976 = _967[5:5];
    assign _978 = _976 ? _499 : _1151;
    assign _982 = _978 < _981;
    assign _983 = _982 ? _981 : _978;
    assign _971 = _967[6:6];
    assign _973 = _971 ? _476 : _1151;
    assign _967 = _963[23:16];
    assign _968 = _967[7:7];
    assign _970 = _968 ? _455 : _1151;
    assign _974 = _970 < _973;
    assign _975 = _974 ? _973 : _970;
    assign _984 = _975 < _983;
    assign _985 = _984 ? _983 : _975;
    assign _1004 = _985 < _1003;
    assign _1005 = _1004 ? _1003 : _985;
    assign _1006 = { _1194,
                     _1005 };
    assign _963 = _430[399:288];
    assign _964 = _963[41:26];
    assign _965 = { gnd,
                    _964 };
    assign _1007 = _965 + _1006;
    always @(posedge _339) begin
        if (_337)
            _1010 <= _1210;
        else
            _1010 <= _1007;
    end
    assign _962 = { gnd,
                    _959 };
    assign _1011 = _962 < _1010;
    assign _1012 = ~ _1011;
    assign _1016 = _1012 | _1015;
    assign _1025 = _1016 & _1024;
    assign _958 = _782[25:24];
    always @* begin
        case (_958)
        0:
            _959 <= _397;
        1:
            _959 <= _400;
        2:
            _959 <= _403;
        default:
            _959 <= _403;
        endcase
    end
    assign _961 = _959 == _1140;
    assign _1029 = _961 ? _1028 : _1025;
    assign _952 = f_changed_all & f_chgmask2;
    assign _954 = _952 == _1359;
    assign _955 = ~ _954;
    assign _951 = f_chgmask2 == _1359;
    assign _956 = _951 | _955;
    assign _945 = _782[7:0];
    assign _943 = _782[15:8];
    assign _944 = _369 ^ _943;
    assign _946 = _944 & _945;
    assign _948 = _946 == _1359;
    assign _949 = f_valid2 & _948;
    assign _957 = _949 & _956;
    assign _1030 = _957 & _1029;
    assign _1035 = _1030 & _1034;
    assign _1074 = _1035 & _1073;
    assign _1075 = f_in_eval & _1074;
    assign _1079 = _1075 & _1078;
    assign f_fire2 = _1079 & _803;
    assign _1083 = f_fire2 ? _1351 : _1409;
    assign f_policy = _771[59:58];
    assign _802 = f_policy == _1350;
    assign f_chgmask3 = _788[23:16];
    assign f_valid3 = _788[111:111];
    assign _792 = f_valid3 ? f_chgmask3 : _1359;
    assign f_chgmask2 = _782[23:16];
    assign f_valid2 = _782[111:111];
    assign _786 = f_valid2 ? f_chgmask2 : _1359;
    assign _780 = f_valid1 ? f_chgmask1 : _1359;
    assign f_chgmask0 = _362[23:16];
    assign _774 = f_valid0 ? f_chgmask0 : _1359;
    assign f_watch = _771[57:50];
    assign _775 = f_watch | _774;
    assign _781 = _775 | _780;
    assign _787 = _781 | _786;
    assign f_relevant = _787 | _792;
    assign _794 = f_multi_eff & f_relevant;
    assign _796 = _794 == _1359;
    assign _797 = ~ _796;
    assign f_amb_now = f_in_eval & _797;
    assign _799 = ~ f_amb_now;
    assign _803 = _799 | _802;
    assign _765 = _382 & f_chg_now;
    assign _3917 = _382 & f_chg_now;
    assign _3918 = _764 | _3917;
    assign _3914 = _346 == _1351;
    assign _3916 = _3914 ? _1359 : _764;
    assign _3913 = _346 == _1350;
    assign _3919 = _3913 ? _3918 : _3916;
    assign _3921 = _2438 ? _1359 : _3919;
    assign _115 = _3921;
    always @(posedge _339) begin
        if (_337)
            _764 <= _1359;
        else
            _764 <= _115;
    end
    assign f_multi_eff = _764 | _765;
    assign _938 = f_chgmask1 & f_multi_eff;
    assign _940 = _938 == _1359;
    assign _931 = _888 == _1140;
    assign _927 = _888 == _1250;
    assign _928 = _927 & _908;
    assign _925 = _824 == _884;
    assign _929 = _925 | _928;
    assign _932 = _823 ? _931 : _929;
    assign _744 = 16'b1010110011100001;
    assign _3926 = _745[10:10];
    assign _3925 = _745[12:12];
    assign _3927 = _3925 ^ _3926;
    assign _3924 = _745[13:13];
    assign _3928 = _3924 ^ _3927;
    assign _3923 = _745[15:15];
    assign _3929 = _3923 ^ _3928;
    assign _3922 = _745[14:0];
    assign _3930 = { _3922,
                     _3929 };
    assign _116 = _3930;
    always @(posedge _339) begin
        if (_337)
            _745 <= _744;
        else
            _745 <= _116;
    end
    assign _922 = _745[3:0];
    assign _924 = _922 == _2321;
    assign _933 = _924 | _932;
    assign _920 = _888 == _1140;
    assign _916 = _888 == _1250;
    assign _917 = _916 & _908;
    assign _914 = _824 == _884;
    assign _918 = _914 | _917;
    assign _921 = _823 ? _920 : _918;
    assign _912 = _875 == _1140;
    always @(posedge _339) begin
        if (_337)
            _906 <= _1151;
        else
            _906 <= _867;
    end
    assign _907 = { _1158,
                    _906 };
    assign _908 = _821 < _907;
    assign _902 = _875 == _1250;
    assign _909 = _902 & _908;
    assign _900 = _824 == _872;
    assign _910 = _900 | _909;
    assign _913 = _823 ? _912 : _910;
    assign _899 = _776[104:103];
    always @* begin
        case (_899)
        0:
            _934 <= vdd;
        1:
            _934 <= _913;
        2:
            _934 <= _921;
        default:
            _934 <= _933;
        endcase
    end
    assign _3931 = _1270[1:0];
    assign _3932 = _2438 ? _3931 : _716;
    assign _117 = _3932;
    always @(posedge _339) begin
        if (_337)
            _716 <= _2446;
        else
            _716 <= _117;
    end
    assign _718 = _716 == _1351;
    assign _898 = ~ _718;
    assign _935 = _898 | _934;
    assign _895 = _776[62:62];
    assign _3936 = _3646 ? _3549 : _3934;
    assign _3934 = _3630 ? _3549 : _709;
    assign _3937 = _1666 ? _3936 : _3934;
    assign _3939 = _3616 ? _1143 : _3937;
    assign _3941 = _3385 ? _1143 : _3939;
    assign _118 = _3941;
    always @(posedge _339) begin
        if (_337)
            _709 <= _1143;
        else
            _709 <= _118;
    end
    assign _3956 = _3948 ^ _3955;
    assign _3964 = _3956 & _3963;
    assign _3966 = _3964 == _1250;
    assign _3943 = ~ _3942;
    assign _3967 = _3943 & _3966;
    assign _3969 = _3967 ? _3549 : _706;
    assign _3970 = _1680 ? _3969 : _706;
    assign _3971 = _3646 ? _706 : _3970;
    assign _3972 = _1666 ? _3971 : _706;
    assign _3974 = _3616 ? _1143 : _3972;
    assign _3976 = _3385 ? _1143 : _3974;
    assign _119 = _3976;
    always @(posedge _339) begin
        if (_337)
            _706 <= _1143;
        else
            _706 <= _119;
    end
    assign _3984 = _275[1:1];
    assign _3985 = ~ _3984;
    assign _3980 = _1407[4:0];
    assign _3982 = _3980 == _2876;
    assign _3977 = _1407[5:5];
    assign _3979 = _3977 == _3549;
    assign _3983 = _3979 & _3982;
    assign _3986 = _3983 & _3985;
    assign _3987 = _3986 ? _1337 : _3962;
    assign _3988 = _3756 ? _3987 : _3962;
    assign _120 = _3988;
    always @(posedge _339) begin
        if (_337)
            _3962 <= _1359;
        else
            _3962 <= _120;
    end
    assign _3996 = _275[1:1];
    assign _3997 = ~ _3996;
    assign _3992 = _1407[4:0];
    assign _3994 = _3992 == _2882;
    assign _3989 = _1407[5:5];
    assign _3991 = _3989 == _3549;
    assign _3995 = _3991 & _3994;
    assign _3998 = _3995 & _3997;
    assign _3999 = _3998 ? _1337 : _3959;
    assign _4000 = _3756 ? _3999 : _3959;
    assign _121 = _4000;
    always @(posedge _339) begin
        if (_337)
            _3959 <= _1359;
        else
            _3959 <= _121;
    end
    assign _3963 = { _3959,
                     _3962 };
    assign _4008 = _275[1:1];
    assign _4009 = ~ _4008;
    assign _4004 = _1407[4:0];
    assign _4006 = _4004 == _2864;
    assign _4001 = _1407[5:5];
    assign _4003 = _4001 == _3549;
    assign _4007 = _4003 & _4006;
    assign _4010 = _4007 & _4009;
    assign _4011 = _4010 ? _1337 : _3954;
    assign _4012 = _3756 ? _4011 : _3954;
    assign _122 = _4012;
    always @(posedge _339) begin
        if (_337)
            _3954 <= _1359;
        else
            _3954 <= _122;
    end
    assign _4020 = _275[1:1];
    assign _4021 = ~ _4020;
    assign _4016 = _1407[4:0];
    assign _4018 = _4016 == _2870;
    assign _4013 = _1407[5:5];
    assign _4015 = _4013 == _3549;
    assign _4019 = _4015 & _4018;
    assign _4022 = _4019 & _4021;
    assign _4023 = _4022 ? _1337 : _3951;
    assign _4024 = _3756 ? _4023 : _3951;
    assign _123 = _4024;
    always @(posedge _339) begin
        if (_337)
            _3951 <= _1359;
        else
            _3951 <= _123;
    end
    assign _3955 = { _3951,
                     _3954 };
    assign _4063 = g_crc_0[31:16];
    assign _4064 = _4063 ^ _3955;
    assign _4065 = _4064 & _3963;
    assign _4067 = _4065 == _1250;
    assign _4038 = _1853 == _4037;
    assign _4039 = ~ _4038;
    assign _4041 = _4031 ? _4040 : g_crc_bad;
    assign _4042 = _1680 ? _4041 : g_crc_bad;
    assign _4043 = _3646 ? g_crc_bad : _4042;
    assign _4044 = _1666 ? _4043 : g_crc_bad;
    assign _4046 = _3616 ? _1143 : _4044;
    assign _124 = _4046;
    always @(posedge _339) begin
        if (_337)
            g_crc_bad <= _1143;
        else
            g_crc_bad <= _124;
    end
    assign _4040 = g_crc_bad | _4039;
    assign _4057 = ~ _4040;
    assign _4055 = 6'b000001;
    assign _4056 = g_left_0 == _4055;
    assign _4058 = _4056 ? _4057 : _703;
    assign _4059 = _4031 ? _4058 : _703;
    assign _4060 = _1680 ? _4059 : _703;
    assign _4061 = _3646 ? _703 : _4060;
    assign _4062 = _1666 ? _4061 : _703;
    assign _4050 = ~ _3385;
    assign _4048 = ~ _3616;
    assign _4047 = _1721 & _3942;
    assign _4049 = _4047 & _4048;
    assign _4051 = _4049 & _4050;
    assign _125 = _4051;
    always @(posedge _339) begin
        if (_337)
            g_resid_chk <= _1143;
        else
            g_resid_chk <= _125;
    end
    assign _4068 = g_resid_chk ? _4067 : _4062;
    assign _4070 = _3616 ? _1143 : _4068;
    assign _4072 = _3385 ? _1143 : _4070;
    assign _126 = _4072;
    always @(posedge _339) begin
        if (_337)
            _703 <= _1143;
        else
            _703 <= _126;
    end
    assign _4076 = _3607 ? _3549 : _4074;
    assign _4074 = _3591 ? _3549 : _695;
    assign _4077 = _2059 ? _4076 : _4074;
    assign _4079 = _3577 ? _1143 : _4077;
    assign _4081 = _3343 ? _1143 : _4079;
    assign _127 = _4081;
    always @(posedge _339) begin
        if (_337)
            _695 <= _1143;
        else
            _695 <= _127;
    end
    assign _4096 = _4088 ^ _4095;
    assign _4104 = _4096 & _4103;
    assign _4106 = _4104 == _1250;
    assign _4083 = ~ _4082;
    assign _4107 = _4083 & _4106;
    assign _4109 = _4107 ? _3549 : _692;
    assign _4110 = _2073 ? _4109 : _692;
    assign _4111 = _3607 ? _692 : _4110;
    assign _4112 = _2059 ? _4111 : _692;
    assign _4114 = _3577 ? _1143 : _4112;
    assign _4116 = _3343 ? _1143 : _4114;
    assign _128 = _4116;
    always @(posedge _339) begin
        if (_337)
            _692 <= _1143;
        else
            _692 <= _128;
    end
    assign _4124 = _275[0:0];
    assign _4125 = ~ _4124;
    assign _4120 = _1407[4:0];
    assign _4122 = _4120 == _2876;
    assign _4117 = _1407[5:5];
    assign _4119 = _4117 == _1143;
    assign _4123 = _4119 & _4122;
    assign _4126 = _4123 & _4125;
    assign _4127 = _4126 ? _1337 : _4102;
    assign _4128 = _3756 ? _4127 : _4102;
    assign _129 = _4128;
    always @(posedge _339) begin
        if (_337)
            _4102 <= _1359;
        else
            _4102 <= _129;
    end
    assign _4136 = _275[0:0];
    assign _4137 = ~ _4136;
    assign _4132 = _1407[4:0];
    assign _4134 = _4132 == _2882;
    assign _4129 = _1407[5:5];
    assign _4131 = _4129 == _1143;
    assign _4135 = _4131 & _4134;
    assign _4138 = _4135 & _4137;
    assign _4139 = _4138 ? _1337 : _4099;
    assign _4140 = _3756 ? _4139 : _4099;
    assign _130 = _4140;
    always @(posedge _339) begin
        if (_337)
            _4099 <= _1359;
        else
            _4099 <= _130;
    end
    assign _4103 = { _4099,
                     _4102 };
    assign _4148 = _275[0:0];
    assign _4149 = ~ _4148;
    assign _4144 = _1407[4:0];
    assign _4146 = _4144 == _2864;
    assign _4141 = _1407[5:5];
    assign _4143 = _4141 == _1143;
    assign _4147 = _4143 & _4146;
    assign _4150 = _4147 & _4149;
    assign _4151 = _4150 ? _1337 : _4094;
    assign _4152 = _3756 ? _4151 : _4094;
    assign _131 = _4152;
    always @(posedge _339) begin
        if (_337)
            _4094 <= _1359;
        else
            _4094 <= _131;
    end
    assign _4160 = _275[0:0];
    assign _4161 = ~ _4160;
    assign _4156 = _1407[4:0];
    assign _4158 = _4156 == _2870;
    assign _4153 = _1407[5:5];
    assign _4155 = _4153 == _1143;
    assign _4159 = _4155 & _4158;
    assign _4162 = _4159 & _4161;
    assign _4163 = _4162 ? _1337 : _4091;
    assign _4164 = _3756 ? _4163 : _4091;
    assign _132 = _4164;
    always @(posedge _339) begin
        if (_337)
            _4091 <= _1359;
        else
            _4091 <= _132;
    end
    assign _4095 = { _4091,
                     _4094 };
    assign _4203 = g_crc[31:16];
    assign _4204 = _4203 ^ _4095;
    assign _4205 = _4204 & _4103;
    assign _4207 = _4205 == _1250;
    assign _4178 = _2227 == _4177;
    assign _4179 = ~ _4178;
    assign _4181 = _4171 ? _4180 : g_crc_bad_0;
    assign _4182 = _2073 ? _4181 : g_crc_bad_0;
    assign _4183 = _3607 ? g_crc_bad_0 : _4182;
    assign _4184 = _2059 ? _4183 : g_crc_bad_0;
    assign _4186 = _3577 ? _1143 : _4184;
    assign _133 = _4186;
    always @(posedge _339) begin
        if (_337)
            g_crc_bad_0 <= _1143;
        else
            g_crc_bad_0 <= _133;
    end
    assign _4180 = g_crc_bad_0 | _4179;
    assign _4197 = ~ _4180;
    assign _4196 = g_left == _4055;
    assign _4198 = _4196 ? _4197 : _689;
    assign _4199 = _4171 ? _4198 : _689;
    assign _4200 = _2073 ? _4199 : _689;
    assign _4201 = _3607 ? _689 : _4200;
    assign _4202 = _2059 ? _4201 : _689;
    assign _4190 = ~ _3343;
    assign _4188 = ~ _3577;
    assign _4187 = _2114 & _4082;
    assign _4189 = _4187 & _4188;
    assign _4191 = _4189 & _4190;
    assign _134 = _4191;
    always @(posedge _339) begin
        if (_337)
            g_resid_chk_0 <= _1143;
        else
            g_resid_chk_0 <= _134;
    end
    assign _4208 = g_resid_chk_0 ? _4207 : _4202;
    assign _4210 = _3577 ? _1143 : _4208;
    assign _4212 = _3343 ? _1143 : _4210;
    assign _135 = _4212;
    always @(posedge _339) begin
        if (_337)
            _689 <= _1143;
        else
            _689 <= _135;
    end
    assign _4214 = _3473 == _2296;
    assign _4215 = _4214 ? _1337 : _679;
    assign _4216 = _3471 ? _4215 : _679;
    assign _136 = _4216;
    always @(posedge _339) begin
        if (_337)
            _679 <= _1359;
        else
            _679 <= _136;
    end
    assign _680 = _679[6:0];
    assign _676 = f_rx_sr[7:1];
    assign _681 = _676 == _680;
    assign _674 = f_rx_sr[7:7];
    assign _672 = f_rx_sr[6:6];
    assign _670 = f_rx_sr[5:5];
    assign _668 = f_rx_sr[4:4];
    assign _666 = f_rx_sr[3:3];
    assign _664 = f_rx_sr[2:2];
    assign _662 = f_rx_sr[1:1];
    assign _661 = f_rx_sr[0:0];
    assign _663 = _661 ^ _662;
    assign _665 = _663 ^ _664;
    assign _667 = _665 ^ _666;
    assign _669 = _667 ^ _668;
    assign _671 = _669 ^ _670;
    assign _673 = _671 ^ _672;
    assign f_flag6 = _673 ^ _674;
    assign _659 = 6'b100000;
    assign _4235 = _139 + _4055;
    assign _4233 = _139 - _4055;
    assign _4236 = _2746 ? _4235 : _4233;
    assign _2757 = _139 == _2690;
    assign _2758 = ~ _2757;
    assign _4218 = _1321 == _3308;
    assign _3830 = _1308 & _1313;
    assign _3831 = _3830 & _1318;
    assign _4219 = _3831 & _4218;
    assign _4222 = _4219 ? _3549 : _1143;
    assign _137 = _4222;
    always @(posedge _339) begin
        if (_337)
            _2755 <= _1143;
        else
            _2755 <= _137;
    end
    assign _2759 = _2755 & _2758;
    assign _2745 = ~ _660;
    assign _4229 = ~ _4228;
    assign _4225 = _3413 | f_eng_push;
    assign _4223 = _3371 | _3374;
    assign _4224 = _3335 | _4223;
    assign _4226 = _4224 | _4225;
    assign _4230 = _4226 & _4229;
    assign f_rx_push = _4230;
    assign _2746 = f_rx_push & _2745;
    assign _4231 = _2746 ^ _2759;
    assign _4237 = _4231 ? _4236 : _139;
    always @(posedge _339) begin
        if (_337)
            _4240 <= _2690;
        else
            _4240 <= _4237;
    end
    assign _139 = _4240;
    assign _660 = _139 == _659;
    assign _656 = f_rx_sr[0:0];
    assign _6222 = _651[7:1];
    assign _6223 = { vdd,
                     _6222 };
    assign _6220 = _6212[7:7];
    assign _6219 = _6212[6:6];
    assign _6218 = _6212[5:5];
    assign _6217 = _6212[4:4];
    assign _6216 = _6212[3:3];
    assign _6215 = _6212[2:2];
    assign _6214 = _6212[1:1];
    assign _6213 = _6212[0:0];
    assign _6221 = { _6213,
                     _6214,
                     _6215,
                     _6216,
                     _6217,
                     _6218,
                     _6219,
                     _6220 };
    assign _6205 = _281 + _4055;
    assign _6203 = _281 - _4055;
    assign _6206 = _4265 ? _6205 : _6203;
    assign _3338 = _281 == _659;
    assign _4264 = ~ _3338;
    assign _4261 = ~ _3336;
    assign _4246 = _4243 ? _3549 : _1143;
    assign _140 = _4246;
    always @(posedge _339) begin
        if (_337)
            _3720 <= _1143;
        else
            _3720 <= _140;
    end
    assign _4262 = _3720 & _4261;
    assign _3333 = _2121 & _1865;
    assign _3334 = ~ _3333;
    assign _2158 = ~ _2114;
    assign _2152 = g_bitpos + _3284;
    assign _2147 = ~ _2072;
    assign g_tx_bit = _2137 & _2145;
    assign _2148 = g_tx_bit & _2147;
    assign _2149 = _2148 & g_data_left;
    assign _2150 = _2108 | _2149;
    assign _2153 = _2150 ? _2152 : g_bitpos;
    assign _2155 = _2153 == _1151;
    assign _2156 = ~ _2155;
    assign _2117 = _2116 & _1865;
    assign _2157 = _2117 & _2156;
    assign _2159 = _2157 & _2158;
    always @(posedge _339) begin
        if (_337)
            _2162 <= _1143;
        else
            _2162 <= _2159;
    end
    assign _2113 = g_bitpos == _3320;
    assign _2100 = g_cnt[5:0];
    assign _2105 = _2100 < _2104;
    assign _2106 = ~ _2105;
    assign _2096 = g_cnt[15:6];
    assign _2098 = _2096 == _1155;
    assign _2099 = ~ _2098;
    assign _2107 = _2099 | _2106;
    assign _6187 = ~ _1867;
    assign _6188 = _1865 & _6187;
    assign _6189 = _6188 | _2123;
    assign _6192 = _6189 ? _1350 : _1351;
    assign _6180 = ~ _2145;
    assign _6181 = _2137 & _6180;
    assign _6182 = _686 | _6181;
    assign _6183 = _6182 | _6172;
    assign _6185 = _6183 ? _1351 : _6179;
    assign _6166 = g_run + _3284;
    assign _6163 = g_run + _3284;
    assign _6159 = vdd == g_last;
    assign _6157 = g_run == _1151;
    assign _6158 = ~ _6157;
    assign _6160 = _6158 & _6159;
    assign _6164 = _6160 ? _6163 : _3284;
    assign _6155 = _2063 == _1351;
    assign _6167 = _6155 ? _6166 : _6164;
    assign _6168 = _6167 == _2070;
    assign _6149 = g_run + _3284;
    assign _6145 = gnd == g_last;
    assign _6143 = g_run == _1151;
    assign _6144 = ~ _6143;
    assign _6146 = _6144 & _6145;
    assign _6150 = _6146 ? _6149 : _3284;
    assign _6141 = _2063 == _1351;
    assign _6152 = _6141 ? _1151 : _6150;
    assign _6153 = _6152 == _2070;
    assign _6169 = _2227 ? _6168 : _6153;
    assign _6170 = _2066 & _6169;
    assign _6171 = ~ _6170;
    assign _6137 = g_left == _4055;
    assign _6135 = g_left == _2690;
    assign _6138 = _4171 ? _6137 : _6135;
    assign _6130 = g_cnt + _6469;
    assign _6131 = _6130 == _2093;
    assign _6128 = g_cnt == _2093;
    assign _6132 = _2095 ? _6131 : _6128;
    assign _6126 = ~ _3607;
    assign _6127 = _2059 & _6126;
    assign _6133 = _6127 & _6132;
    assign _6139 = _6133 & _6138;
    assign _6172 = _6139 & _6171;
    assign _6174 = _6172 ? _1409 : _6125;
    assign _6176 = _3607 ? _2446 : _6174;
    assign _6122 = _2145 ? _6120 : _1409;
    assign _6116 = _1892 & _1890;
    assign _6118 = _6116 ? _1351 : g_mode_0;
    assign _6120 = _2125 ? _1351 : _6118;
    assign _6123 = _2137 ? _6122 : _6120;
    assign _4485 = _2145 ? _4484 : _4249;
    assign _4486 = _2137 ? _4485 : _4249;
    assign _141 = _4486;
    always @(posedge _339) begin
        if (_337)
            _4249 <= _1143;
        else
            _4249 <= _141;
    end
    assign _4498 = ~ _4484;
    assign _4496 = ~ f_lane0_out;
    assign _4497 = _4484 ? f_lane0_out : _4496;
    always @* begin
        case (_1893)
        0:
            _4499 <= _4484;
        1:
            _4499 <= _4497;
        2:
            _4499 <= _4498;
        default:
            _4499 <= _4484;
        endcase
    end
    assign _4500 = _2145 ? _4499 : _3549;
    assign _4501 = _2137 ? _4500 : f_lane0_out;
    assign _4493 = ~ _2136;
    assign _4490 = _1893 == _1351;
    assign _4487 = ~ _1865;
    assign _4488 = _1861 & _4487;
    assign _4491 = _4488 & _4490;
    assign _4492 = _4491 & _2058;
    assign _4494 = _4492 & _4493;
    assign _4502 = _4494 ? _4249 : _4501;
    assign _4504 = _3591 ? _3549 : _4502;
    assign _4506 = _2116 ? _3549 : _4504;
    assign _4508 = _3577 ? _3549 : _4506;
    assign _4510 = _3343 ? _3549 : _4508;
    assign _142 = _4510;
    always @(posedge _339) begin
        if (_337)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _142;
    end
    assign _3589 = _1883 == f_lane0_out;
    assign _3590 = ~ _3589;
    assign _2034 = _2028 == _1250;
    assign _2031 = _1949 == _2028;
    assign _2022 = _1910[15:2];
    assign _2023 = { _2446,
                     _2022 };
    assign _2019 = _1910[15:1];
    assign _2020 = { _1143,
                     _2019 };
    assign _2024 = _2020 + _2023;
    assign _2016 = _1910[15:1];
    assign _2017 = { _1143,
                     _2016 };
    assign _2014 = _1865 & _1895;
    assign _2025 = _2014 ? _2024 : _2017;
    always @(posedge _339) begin
        if (_337)
            _2028 <= _1250;
        else
            _2028 <= _2025;
    end
    assign _2029 = g_ph == _2028;
    assign _2013 = ~ _2012;
    assign _2030 = _2013 & _2029;
    assign _2032 = _2006 ? _2031 : _2030;
    assign _2035 = _1898 ? _2034 : _2032;
    assign _2058 = _1867 ? _2057 : _2035;
    assign _3585 = _1893 == _1351;
    assign _3586 = ~ _3585;
    assign _3582 = ~ _1867;
    assign _3580 = _1864[6:6];
    assign _6090 = ~ _1471;
    assign _6091 = _1469 & _6090;
    assign _6092 = _6091 | _1730;
    assign _6095 = _6092 ? _1350 : _1351;
    assign _6083 = ~ _1752;
    assign _6084 = _1744 & _6083;
    assign _6085 = _700 | _6084;
    assign _6086 = _6085 | _6075;
    assign _6088 = _6086 ? _1351 : _6082;
    assign _6069 = g_run_0 + _3284;
    assign _6066 = g_run_0 + _3284;
    assign _6062 = vdd == g_last_0;
    assign _6060 = g_run_0 == _1151;
    assign _6061 = ~ _6060;
    assign _6063 = _6061 & _6062;
    assign _6067 = _6063 ? _6066 : _3284;
    assign _6058 = _1670 == _1351;
    assign _6070 = _6058 ? _6069 : _6067;
    assign _6071 = _6070 == _1677;
    assign _6052 = g_run_0 + _3284;
    assign _6048 = gnd == g_last_0;
    assign _6046 = g_run_0 == _1151;
    assign _6047 = ~ _6046;
    assign _6049 = _6047 & _6048;
    assign _6053 = _6049 ? _6052 : _3284;
    assign _6044 = _1670 == _1351;
    assign _6055 = _6044 ? _1151 : _6053;
    assign _6056 = _6055 == _1677;
    assign _6072 = _1853 ? _6071 : _6056;
    assign _6073 = _1673 & _6072;
    assign _6074 = ~ _6073;
    assign _6040 = g_left_0 == _4055;
    assign _6038 = g_left_0 == _2690;
    assign _6041 = _4031 ? _6040 : _6038;
    assign _6033 = g_cnt_0 + _6469;
    assign _6034 = _6033 == _1700;
    assign _6031 = g_cnt_0 == _1700;
    assign _6035 = _1702 ? _6034 : _6031;
    assign _6029 = ~ _3646;
    assign _6030 = _1666 & _6029;
    assign _6036 = _6030 & _6035;
    assign _6042 = _6036 & _6041;
    assign _6075 = _6042 & _6074;
    assign _6077 = _6075 ? _1409 : _6028;
    assign _6079 = _3646 ? _2446 : _6077;
    assign _6025 = _1752 ? _6023 : _1409;
    assign _6019 = _1496 & _1494;
    assign _6021 = _6019 ? _1351 : g_mode;
    assign _6023 = _1732 ? _1351 : _6021;
    assign _6026 = _1744 ? _6025 : _6023;
    assign _4541 = _1752 ? _4540 : _4513;
    assign _4542 = _1744 ? _4541 : _4513;
    assign _143 = _4542;
    always @(posedge _339) begin
        if (_337)
            _4513 <= _1143;
        else
            _4513 <= _143;
    end
    assign _4554 = ~ _4540;
    assign _4552 = ~ f_lane1_out;
    assign _4553 = _4540 ? f_lane1_out : _4552;
    always @* begin
        case (_1497)
        0:
            _4555 <= _4540;
        1:
            _4555 <= _4553;
        2:
            _4555 <= _4554;
        default:
            _4555 <= _4540;
        endcase
    end
    assign _4556 = _1752 ? _4555 : _3549;
    assign _4557 = _1744 ? _4556 : f_lane1_out;
    assign _4549 = ~ _1743;
    assign _4546 = _1497 == _1351;
    assign _4543 = ~ _1469;
    assign _4544 = _1465 & _4543;
    assign _4547 = _4544 & _4546;
    assign _4548 = _4547 & _1665;
    assign _4550 = _4548 & _4549;
    assign _4558 = _4550 ? _4513 : _4557;
    assign _4560 = _3630 ? _3549 : _4558;
    assign _4562 = _1723 ? _3549 : _4560;
    assign _4564 = _3616 ? _3549 : _4562;
    assign _4566 = _3385 ? _3549 : _4564;
    assign _144 = _4566;
    always @(posedge _339) begin
        if (_337)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _144;
    end
    assign _3628 = _1487 == f_lane1_out;
    assign _3629 = ~ _3628;
    assign _3624 = _1497 == _1351;
    assign _3625 = ~ _3624;
    assign _3621 = ~ _1471;
    assign _3619 = _1468[6:6];
    assign _3617 = ~ _1469;
    assign _3618 = _1465 & _3617;
    assign _3620 = _3618 & _3619;
    assign _3622 = _3620 & _3621;
    assign _3626 = _3622 & _3625;
    assign _3627 = _3626 & _1665;
    assign _3630 = _3627 & _3629;
    assign _6028 = _3630 ? _2446 : _6026;
    assign _1641 = _1635 == _1250;
    assign _1638 = _1556 == _1635;
    assign _1629 = _1514[15:2];
    assign _1630 = { _2446,
                     _1629 };
    assign _1626 = _1514[15:1];
    assign _1627 = { _1143,
                     _1626 };
    assign _1631 = _1627 + _1630;
    assign _1623 = _1514[15:1];
    assign _1624 = { _1143,
                     _1623 };
    assign _1621 = _1469 & _1499;
    assign _1632 = _1621 ? _1631 : _1624;
    always @(posedge _339) begin
        if (_337)
            _1635 <= _1250;
        else
            _1635 <= _1632;
    end
    assign _1636 = g_ph_0 == _1635;
    assign _1620 = ~ _1619;
    assign _1637 = _1620 & _1636;
    assign _1612 = ~ g_hoff_0;
    assign _1589 = _1586[17:0];
    assign _1585 = 19'b0000000000000000000;
    assign _1583 = _1520 + _1522;
    always @(posedge _339) begin
        if (_337)
            _1586 <= _1585;
        else
            _1586 <= _1583;
    end
    assign _1587 = _1586[18:18];
    assign _1588 = ~ _1587;
    assign _1590 = { _1588,
                     _1589 };
    assign _1581 = _1573[17:0];
    assign _1579 = _1573[18:18];
    assign _1580 = ~ _1579;
    assign _1582 = { _1580,
                     _1581 };
    assign _1591 = _1582 < _1590;
    assign _1576 = _1573[17:0];
    assign _1571 = ~ _1551;
    assign _1570 = ~ _1569;
    assign _1572 = _1570 & _1571;
    assign _1566 = { gnd,
                     g_ph_0 };
    assign _1559 = g_ph_0 == _1250;
    assign _1560 = { _1559,
                     _1559 };
    assign _1561 = { _1560,
                     _1560 };
    assign _1562 = { _1561,
                     _1561 };
    assign _1563 = { _1562,
                     _1562 };
    assign _1564 = { _1563,
                     _1559 };
    assign _1557 = { gnd,
                     _1556 };
    assign _1565 = _1557 | _1564;
    assign _1550 = ~ _1549;
    assign _5967 = ~ g_hoff_0;
    assign _5964 = _1496 & _1494;
    assign _5965 = _5964 & _1499;
    assign _5966 = _5965 ? _1549 : g_hoff_0;
    assign _1615 = _1599 < g_ph_0;
    assign _1616 = ~ _1615;
    assign _1556 = g_ph_0 - _6469;
    assign _5950 = g_ph_0 + _6469;
    assign _5951 = _1619 ? _5950 : g_ph_0;
    assign _5952 = _1613 ? _1556 : _5951;
    assign _5954 = _1502 ? _1250 : _5952;
    assign _5956 = _5954 + _6469;
    assign _4613 = _4609 == _1210;
    assign _4605 = { gnd,
                     _1514 };
    always @(posedge _339) begin
        if (_337)
            _4608 <= _1210;
        else
            _4608 <= _4605;
    end
    assign _4600 = 17'b00000000000000001;
    assign _4599 = { gnd,
                     _1514 };
    assign _4601 = _4599 - _4600;
    always @(posedge _339) begin
        if (_337)
            _4604 <= _1210;
        else
            _4604 <= _4601;
    end
    assign _4577 = _275[1:1];
    assign _4578 = ~ _4577;
    assign _4573 = _1407[4:0];
    assign _4575 = _4573 == _2780;
    assign _4570 = _1407[5:5];
    assign _4572 = _4570 == _3549;
    assign _4576 = _4572 & _4575;
    assign _4579 = _4576 & _4578;
    assign _4580 = _4579 ? _1337 : _4569;
    assign _4581 = _3756 ? _4580 : _4569;
    assign _145 = _4581;
    always @(posedge _339) begin
        if (_337)
            _4569 <= _1359;
        else
            _4569 <= _145;
    end
    assign _4617 = { gnd,
                     _4569 };
    assign _4619 = _4618[7:0];
    assign _4620 = _4615 ? _4619 : _4590;
    assign _4621 = _4587 ? _4620 : _4590;
    assign _4623 = _3616 ? _1359 : _4621;
    assign _146 = _4623;
    always @(posedge _339) begin
        if (_337)
            _4590 <= _1359;
        else
            _4590 <= _146;
    end
    assign _4616 = { gnd,
                     _4590 };
    assign _4618 = _4616 + _4617;
    assign _4624 = _4618[8:8];
    assign _4625 = _4615 ? _4624 : g_extra;
    assign _4626 = _4587 ? _4625 : g_extra;
    assign _4628 = _3616 ? _1143 : _4626;
    assign _147 = _4628;
    always @(posedge _339) begin
        if (_337)
            g_extra <= _1143;
        else
            g_extra <= _147;
    end
    assign _4609 = g_extra ? _4608 : _4604;
    assign _4595 = { gnd,
                     g_ph_0 };
    assign _4610 = _4595 == _4609;
    assign _4593 = ~ _1619;
    assign _4592 = ~ _1613;
    assign _4594 = _4592 & _4593;
    assign _4611 = _4594 & _4610;
    assign _4614 = _1502 ? _4613 : _4611;
    assign _4591 = ~ _1471;
    assign _4615 = _4591 & _4614;
    assign _5958 = _4615 ? _1250 : _5956;
    assign _4586 = ~ _1471;
    assign _5935 = ~ _1826;
    assign _5928 = _2373 ? _3549 : _2368;
    assign _3538 = ~ _3537;
    assign _3531 = g_bitpos_0 == _1151;
    assign _1677 = _1669[4:2];
    assign _5905 = g_run_0 + _3284;
    assign _5906 = _1853 ? _5905 : _1151;
    assign _5901 = g_run_0 + _3284;
    assign _5897 = _1853 == g_last_0;
    assign _5895 = g_run_0 == _1151;
    assign _5896 = ~ _5895;
    assign _5898 = _5896 & _5897;
    assign _5902 = _5898 ? _5901 : _3284;
    assign _5893 = _1670 == _1351;
    assign _5907 = _5893 ? _5906 : _5902;
    assign _5908 = _3646 ? _5891 : _5907;
    assign _5887 = g_run_0 + _3284;
    assign _5888 = _4540 ? _5887 : _1151;
    assign _5883 = g_run_0 + _3284;
    assign _5879 = _4540 == g_last_0;
    assign _5877 = g_run_0 == _1151;
    assign _5878 = ~ _5877;
    assign _5880 = _5878 & _5879;
    assign _5884 = _5880 ? _5883 : _3284;
    assign _5875 = _1670 == _1351;
    assign _5889 = _5875 ? _5888 : _5884;
    assign _4648 = _4647 ? _4645 : g_lim;
    assign _4649 = g_len_cap ? _4648 : g_lim;
    assign _148 = _4649;
    always @(posedge _339) begin
        if (_337)
            g_lim <= _1359;
        else
            g_lim <= _148;
    end
    assign _1699 = { _1359,
                     g_lim };
    assign _4657 = _275[1:1];
    assign _4658 = ~ _4657;
    assign _4653 = _1407[4:0];
    assign _4655 = _4653 == _2888;
    assign _4650 = _1407[5:5];
    assign _4652 = _4650 == _3549;
    assign _4656 = _4652 & _4655;
    assign _4659 = _4656 & _4658;
    assign _4660 = _4659 ? _1337 : _1693;
    assign _4661 = _3756 ? _4660 : _1693;
    assign _149 = _4661;
    always @(posedge _339) begin
        if (_337)
            _1693 <= _1359;
        else
            _1693 <= _149;
    end
    assign _4669 = _275[1:1];
    assign _4670 = ~ _4669;
    assign _4665 = _1407[4:0];
    assign _4667 = _4665 == _2894;
    assign _4662 = _1407[5:5];
    assign _4664 = _4662 == _3549;
    assign _4668 = _4664 & _4667;
    assign _4671 = _4668 & _4670;
    assign _4672 = _4671 ? _1337 : _1690;
    assign _4673 = _3756 ? _4672 : _1690;
    assign _150 = _4673;
    always @(posedge _339) begin
        if (_337)
            _1690 <= _1359;
        else
            _1690 <= _150;
    end
    assign _1694 = { _1690,
                     _1693 };
    assign _3947 = g_sr[14:0];
    assign _3948 = { _3947,
                     _1853 };
    assign _4674 = _1680 ? _3948 : g_sr;
    assign _4675 = _3646 ? g_sr : _4674;
    assign _4676 = _1666 ? _4675 : g_sr;
    assign _4678 = _3616 ? _1250 : _4676;
    assign _151 = _4678;
    always @(posedge _339) begin
        if (_337)
            g_sr <= _1250;
        else
            g_sr <= _151;
    end
    assign _4640 = g_sr[3:0];
    assign _4686 = _275[1:1];
    assign _4687 = ~ _4686;
    assign _4682 = _1407[4:0];
    assign _4684 = _4682 == _2906;
    assign _4679 = _1407[5:5];
    assign _4681 = _4679 == _3549;
    assign _4685 = _4681 & _4684;
    assign _4688 = _4685 & _4687;
    assign _4689 = _4688 ? _1337 : _4638;
    assign _4690 = _3756 ? _4689 : _4638;
    assign _152 = _4690;
    always @(posedge _339) begin
        if (_337)
            _4638 <= _1359;
        else
            _4638 <= _152;
    end
    assign _4639 = _4638[3:0];
    assign _4641 = _4639 < _4640;
    assign _4642 = _4641 ? _4639 : _4640;
    assign _4644 = { _1143,
                     _4642,
                     _1151 };
    assign _4634 = { _2446,
                     _1711 };
    assign _4645 = _4634 + _4644;
    assign _4646 = { _1359,
                     _4645 };
    assign _4647 = _4646 < _1694;
    assign _4716 = _4647 ? _3549 : g_len_known;
    assign _4698 = g_cnt_0[5:0];
    assign _4703 = _4698 == _4702;
    assign _4694 = g_cnt_0[15:6];
    assign _4696 = _4694 == _1155;
    assign _4692 = ~ _3942;
    assign _4691 = _1710[7:7];
    assign _4693 = _4691 & _4692;
    assign _4697 = _4693 & _4696;
    assign _4704 = _4697 & _4703;
    assign _4706 = _4704 ? _3549 : g_len_cap;
    assign _4707 = _1702 ? _4706 : g_len_cap;
    assign _4708 = _1680 ? _4707 : g_len_cap;
    assign _4709 = _3646 ? g_len_cap : _4708;
    assign _4710 = _1666 ? _4709 : g_len_cap;
    assign _4712 = g_len_cap ? _1143 : _4710;
    assign _4714 = _3616 ? _1143 : _4712;
    assign _153 = _4714;
    always @(posedge _339) begin
        if (_337)
            g_len_cap <= _1143;
        else
            g_len_cap <= _153;
    end
    assign _4717 = g_len_cap ? _4716 : g_len_known;
    assign _4719 = _3616 ? _1143 : _4717;
    assign _154 = _4719;
    always @(posedge _339) begin
        if (_337)
            g_len_known <= _1143;
        else
            g_len_known <= _154;
    end
    assign _1700 = g_len_known ? _1699 : _1694;
    assign _5867 = g_cnt_0 + _6469;
    assign _5868 = _1702 ? _5867 : _5865;
    assign _5869 = _1680 ? _5868 : _5865;
    assign _5842 = _3646 ? _5841 : _1853;
    assign _4537 = _4529[7:7];
    assign _4536 = _4529[6:6];
    assign _4535 = _4529[5:5];
    assign _4534 = _4529[4:4];
    assign _4533 = _4529[3:3];
    assign _4532 = _4529[2:2];
    assign _4531 = _4529[1:1];
    assign _4527 = _4519[7:7];
    assign _4526 = _4519[6:6];
    assign _4525 = _4519[5:5];
    assign _4524 = _4519[4:4];
    assign _4523 = _4519[3:3];
    assign _4522 = _4519[2:2];
    assign _4521 = _4519[1:1];
    assign _4723 = _2373 ? _2743 : _4722;
    assign _155 = _4723;
    always @(posedge _339) begin
        if (_337)
            _4722 <= _1359;
        else
            _4722 <= _155;
    end
    assign _156 = _4722;
    assign _4456 = _4268 == _2954;
    assign _4457 = _4265 & _4456;
    always @(posedge _339) begin
        if (_337)
            _4458 <= _1359;
        else
            if (_4457)
                _4458 <= _4258;
    end
    assign _4450 = _4268 == _2948;
    assign _4451 = _4265 & _4450;
    always @(posedge _339) begin
        if (_337)
            _4452 <= _1359;
        else
            if (_4451)
                _4452 <= _4258;
    end
    assign _4444 = _4268 == _2942;
    assign _4445 = _4265 & _4444;
    always @(posedge _339) begin
        if (_337)
            _4446 <= _1359;
        else
            if (_4445)
                _4446 <= _4258;
    end
    assign _4438 = _4268 == _2936;
    assign _4439 = _4265 & _4438;
    always @(posedge _339) begin
        if (_337)
            _4440 <= _1359;
        else
            if (_4439)
                _4440 <= _4258;
    end
    assign _4432 = _4268 == _2930;
    assign _4433 = _4265 & _4432;
    always @(posedge _339) begin
        if (_337)
            _4434 <= _1359;
        else
            if (_4433)
                _4434 <= _4258;
    end
    assign _4426 = _4268 == _2924;
    assign _4427 = _4265 & _4426;
    always @(posedge _339) begin
        if (_337)
            _4428 <= _1359;
        else
            if (_4427)
                _4428 <= _4258;
    end
    assign _4420 = _4268 == _2918;
    assign _4421 = _4265 & _4420;
    always @(posedge _339) begin
        if (_337)
            _4422 <= _1359;
        else
            if (_4421)
                _4422 <= _4258;
    end
    assign _4414 = _4268 == _2912;
    assign _4415 = _4265 & _4414;
    always @(posedge _339) begin
        if (_337)
            _4416 <= _1359;
        else
            if (_4415)
                _4416 <= _4258;
    end
    assign _4408 = _4268 == _2906;
    assign _4409 = _4265 & _4408;
    always @(posedge _339) begin
        if (_337)
            _4410 <= _1359;
        else
            if (_4409)
                _4410 <= _4258;
    end
    assign _4402 = _4268 == _2900;
    assign _4403 = _4265 & _4402;
    always @(posedge _339) begin
        if (_337)
            _4404 <= _1359;
        else
            if (_4403)
                _4404 <= _4258;
    end
    assign _4396 = _4268 == _2894;
    assign _4397 = _4265 & _4396;
    always @(posedge _339) begin
        if (_337)
            _4398 <= _1359;
        else
            if (_4397)
                _4398 <= _4258;
    end
    assign _4390 = _4268 == _2888;
    assign _4391 = _4265 & _4390;
    always @(posedge _339) begin
        if (_337)
            _4392 <= _1359;
        else
            if (_4391)
                _4392 <= _4258;
    end
    assign _4384 = _4268 == _2882;
    assign _4385 = _4265 & _4384;
    always @(posedge _339) begin
        if (_337)
            _4386 <= _1359;
        else
            if (_4385)
                _4386 <= _4258;
    end
    assign _4378 = _4268 == _2876;
    assign _4379 = _4265 & _4378;
    always @(posedge _339) begin
        if (_337)
            _4380 <= _1359;
        else
            if (_4379)
                _4380 <= _4258;
    end
    assign _4372 = _4268 == _2870;
    assign _4373 = _4265 & _4372;
    always @(posedge _339) begin
        if (_337)
            _4374 <= _1359;
        else
            if (_4373)
                _4374 <= _4258;
    end
    assign _4366 = _4268 == _2864;
    assign _4367 = _4265 & _4366;
    always @(posedge _339) begin
        if (_337)
            _4368 <= _1359;
        else
            if (_4367)
                _4368 <= _4258;
    end
    assign _4360 = _4268 == _2858;
    assign _4361 = _4265 & _4360;
    always @(posedge _339) begin
        if (_337)
            _4362 <= _1359;
        else
            if (_4361)
                _4362 <= _4258;
    end
    assign _4354 = _4268 == _2852;
    assign _4355 = _4265 & _4354;
    always @(posedge _339) begin
        if (_337)
            _4356 <= _1359;
        else
            if (_4355)
                _4356 <= _4258;
    end
    assign _4348 = _4268 == _2846;
    assign _4349 = _4265 & _4348;
    always @(posedge _339) begin
        if (_337)
            _4350 <= _1359;
        else
            if (_4349)
                _4350 <= _4258;
    end
    assign _4342 = _4268 == _2840;
    assign _4343 = _4265 & _4342;
    always @(posedge _339) begin
        if (_337)
            _4344 <= _1359;
        else
            if (_4343)
                _4344 <= _4258;
    end
    assign _4336 = _4268 == _2834;
    assign _4337 = _4265 & _4336;
    always @(posedge _339) begin
        if (_337)
            _4338 <= _1359;
        else
            if (_4337)
                _4338 <= _4258;
    end
    assign _4330 = _4268 == _2828;
    assign _4331 = _4265 & _4330;
    always @(posedge _339) begin
        if (_337)
            _4332 <= _1359;
        else
            if (_4331)
                _4332 <= _4258;
    end
    assign _4324 = _4268 == _2822;
    assign _4325 = _4265 & _4324;
    always @(posedge _339) begin
        if (_337)
            _4326 <= _1359;
        else
            if (_4325)
                _4326 <= _4258;
    end
    assign _4318 = _4268 == _2816;
    assign _4319 = _4265 & _4318;
    always @(posedge _339) begin
        if (_337)
            _4320 <= _1359;
        else
            if (_4319)
                _4320 <= _4258;
    end
    assign _4312 = _4268 == _2810;
    assign _4313 = _4265 & _4312;
    always @(posedge _339) begin
        if (_337)
            _4314 <= _1359;
        else
            if (_4313)
                _4314 <= _4258;
    end
    assign _4306 = _4268 == _2804;
    assign _4307 = _4265 & _4306;
    always @(posedge _339) begin
        if (_337)
            _4308 <= _1359;
        else
            if (_4307)
                _4308 <= _4258;
    end
    assign _4300 = _4268 == _2798;
    assign _4301 = _4265 & _4300;
    always @(posedge _339) begin
        if (_337)
            _4302 <= _1359;
        else
            if (_4301)
                _4302 <= _4258;
    end
    assign _4294 = _4268 == _2792;
    assign _4295 = _4265 & _4294;
    always @(posedge _339) begin
        if (_337)
            _4296 <= _1359;
        else
            if (_4295)
                _4296 <= _4258;
    end
    assign _4288 = _4268 == _2786;
    assign _4289 = _4265 & _4288;
    always @(posedge _339) begin
        if (_337)
            _4290 <= _1359;
        else
            if (_4289)
                _4290 <= _4258;
    end
    assign _4282 = _4268 == _2780;
    assign _4283 = _4265 & _4282;
    always @(posedge _339) begin
        if (_337)
            _4284 <= _1359;
        else
            if (_4283)
                _4284 <= _4258;
    end
    assign _4276 = _4268 == _2774;
    assign _4277 = _4265 & _4276;
    always @(posedge _339) begin
        if (_337)
            _4278 <= _1359;
        else
            if (_4277)
                _4278 <= _4258;
    end
    assign _4725 = _4268 + _2774;
    assign _4726 = _4265 ? _4725 : _4268;
    assign _157 = _4726;
    always @(posedge _339) begin
        if (_337)
            _4268 <= _2768;
        else
            _4268 <= _157;
    end
    assign _4270 = _4268 == _2768;
    assign _4271 = _4265 & _4270;
    assign f_pkt_pd0 = _2114 ? _2231 : g_byte;
    assign _4734 = _4733 ? f_pkt_pd1 : _4731;
    assign _4732 = _4728 ? f_pkt_pd1 : _4731;
    assign _4735 = _3378 ? _4734 : _4732;
    assign _158 = _4735;
    always @(posedge _339) begin
        if (_337)
            _4731 <= _1359;
        else
            _4731 <= _158;
    end
    assign f_pkt_pd1 = _1721 ? _1857 : g_byte_0;
    assign _4776 = _3371 ? _4731 : f_pkt_pd1;
    assign _4743 = _4742 ? f_rx_sr : _4740;
    assign _4741 = _4737 ? f_rx_sr : _4740;
    assign _4744 = _3433 ? _4743 : _4741;
    assign _159 = _4744;
    always @(posedge _339) begin
        if (_337)
            _4740 <= _1359;
        else
            _4740 <= _159;
    end
    assign _4761 = f_rx_sr[6:0];
    assign _4762 = { _4761,
                     _4758 };
    assign _4759 = f_rx_sr[7:1];
    assign _4757 = _369[7:7];
    assign _4756 = _369[6:6];
    assign _4755 = _369[5:5];
    assign _4754 = _369[4:4];
    assign _4753 = _369[3:3];
    assign _4752 = _369[2:2];
    assign _4751 = _369[1:1];
    assign _4750 = _369[0:0];
    assign _4748 = _788[102:100];
    assign _4747 = _782[102:100];
    assign _4746 = _776[102:100];
    assign _4745 = _362[102:100];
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
    always @* begin
        case (_4749)
        0:
            _4758 <= _4750;
        1:
            _4758 <= _4751;
        2:
            _4758 <= _4752;
        3:
            _4758 <= _4753;
        4:
            _4758 <= _4754;
        5:
            _4758 <= _4755;
        6:
            _4758 <= _4756;
        default:
            _4758 <= _4757;
        endcase
    end
    assign _4760 = { _4758,
                     _4759 };
    always @* begin
        case (_3420)
        0:
            _4763 <= f_rx_sr;
        1:
            _4763 <= _4760;
        2:
            _4763 <= _4762;
        default:
            _4763 <= f_rx_sr;
        endcase
    end
    assign _4764 = _2445 ? _4763 : f_rx_sr;
    assign _160 = _4764;
    always @(posedge _339) begin
        if (_337)
            f_rx_sr <= _1359;
        else
            f_rx_sr <= _160;
    end
    assign _4742 = _3413 & f_eng_push;
    assign _4768 = _4742 ? _3413 : _1143;
    assign _4736 = ~ _3413;
    assign _4737 = _4736 & f_eng_push;
    assign _4766 = _4737 ? _3549 : _3413;
    assign _3417 = _788[97:96];
    assign _3416 = _782[97:96];
    assign _3415 = _776[97:96];
    assign _3414 = _362[97:96];
    always @* begin
        case (f_winner)
        0:
            _3418 <= _3414;
        1:
            _3418 <= _3415;
        2:
            _3418 <= _3416;
        default:
            _3418 <= _3417;
        endcase
    end
    assign _3420 = _2444 ? _2446 : _3418;
    assign _3422 = _3420 == _1409;
    assign _3423 = _2445 & _3422;
    always @(posedge _339) begin
        if (_337)
            f_eng_push <= _1143;
        else
            f_eng_push <= _3423;
    end
    assign _3432 = _3413 | f_eng_push;
    assign _3429 = _3371 | _3374;
    assign _3430 = ~ _3429;
    assign _3428 = ~ _3335;
    assign _3431 = _3428 & _3430;
    assign _3433 = _3431 & _3432;
    assign _4769 = _3433 ? _4768 : _4766;
    assign _161 = _4769;
    always @(posedge _339) begin
        if (_337)
            _3413 <= _1143;
        else
            _3413 <= _161;
    end
    assign _4775 = _3413 ? _4740 : f_rx_sr;
    assign _4733 = _3371 & _3374;
    assign _4773 = _4733 ? _3371 : _1143;
    assign _3372 = _1728 & _1469;
    assign _3373 = ~ _3372;
    assign _3374 = _1770 & _3373;
    assign _4727 = ~ _3371;
    assign _4728 = _4727 & _3374;
    assign _4771 = _4728 ? _3549 : _3371;
    assign _4774 = _3378 ? _4773 : _4771;
    assign _162 = _4774;
    always @(posedge _339) begin
        if (_337)
            _3371 <= _1143;
        else
            _3371 <= _162;
    end
    assign _3377 = _3371 | _3374;
    assign _3376 = ~ _3335;
    assign _3378 = _3376 & _3377;
    assign _4777 = _3378 ? _4776 : _4775;
    assign _4778 = _3335 ? f_pkt_pd0 : _4777;
    assign _163 = _4778;
    assign _164 = _163;
    assign _4242 = _1321 == _3302;
    assign _4243 = _1320 & _4242;
    assign _4779 = _4243 ? _1337 : _4257;
    assign _165 = _4779;
    always @(posedge _339) begin
        if (_337)
            _4257 <= _1359;
        else
            _4257 <= _165;
    end
    assign _4258 = _280 ? _164 : _4257;
    always @(posedge _339) begin
        if (_337)
            _4272 <= _1359;
        else
            if (_4271)
                _4272 <= _4258;
    end
    assign _5590 = _4254 + _2774;
    assign _5587 = ~ _658;
    assign _3540 = ~ _1469;
    assign _3541 = _1728 & _3540;
    assign _3542 = ~ _3541;
    assign _3543 = _3539 & _3542;
    assign _3524 = ~ _1865;
    assign _3525 = _2121 & _3524;
    assign _3526 = ~ _3525;
    assign _3522 = ~ _3521;
    assign _3515 = g_bitpos == _1151;
    assign _2070 = _2062[4:2];
    assign _5194 = g_run + _3284;
    assign _5195 = _2227 ? _5194 : _1151;
    assign _5190 = g_run + _3284;
    assign _5186 = _2227 == g_last;
    assign _5184 = g_run == _1151;
    assign _5185 = ~ _5184;
    assign _5187 = _5185 & _5186;
    assign _5191 = _5187 ? _5190 : _3284;
    assign _5182 = _2063 == _1351;
    assign _5196 = _5182 ? _5195 : _5191;
    assign _5197 = _3607 ? _5180 : _5196;
    assign _5176 = g_run + _3284;
    assign _5177 = _4484 ? _5176 : _1151;
    assign _5172 = g_run + _3284;
    assign _5168 = _4484 == g_last;
    assign _5166 = g_run == _1151;
    assign _5167 = ~ _5166;
    assign _5169 = _5167 & _5168;
    assign _5173 = _5169 ? _5172 : _3284;
    assign _5164 = _2063 == _1351;
    assign _5178 = _5164 ? _5177 : _5173;
    assign _4799 = _4798 ? _4796 : g_lim_0;
    assign _4800 = g_len_cap_0 ? _4799 : g_lim_0;
    assign _166 = _4800;
    always @(posedge _339) begin
        if (_337)
            g_lim_0 <= _1359;
        else
            g_lim_0 <= _166;
    end
    assign _2092 = { _1359,
                     g_lim_0 };
    assign _4808 = _275[0:0];
    assign _4809 = ~ _4808;
    assign _4804 = _1407[4:0];
    assign _4806 = _4804 == _2888;
    assign _4801 = _1407[5:5];
    assign _4803 = _4801 == _1143;
    assign _4807 = _4803 & _4806;
    assign _4810 = _4807 & _4809;
    assign _4811 = _4810 ? _1337 : _2086;
    assign _4812 = _3756 ? _4811 : _2086;
    assign _167 = _4812;
    always @(posedge _339) begin
        if (_337)
            _2086 <= _1359;
        else
            _2086 <= _167;
    end
    assign _4820 = _275[0:0];
    assign _4821 = ~ _4820;
    assign _4816 = _1407[4:0];
    assign _4818 = _4816 == _2894;
    assign _4813 = _1407[5:5];
    assign _4815 = _4813 == _1143;
    assign _4819 = _4815 & _4818;
    assign _4822 = _4819 & _4821;
    assign _4823 = _4822 ? _1337 : _2083;
    assign _4824 = _3756 ? _4823 : _2083;
    assign _168 = _4824;
    always @(posedge _339) begin
        if (_337)
            _2083 <= _1359;
        else
            _2083 <= _168;
    end
    assign _2087 = { _2083,
                     _2086 };
    assign _4087 = g_sr_0[14:0];
    assign _4088 = { _4087,
                     _2227 };
    assign _4825 = _2073 ? _4088 : g_sr_0;
    assign _4826 = _3607 ? g_sr_0 : _4825;
    assign _4827 = _2059 ? _4826 : g_sr_0;
    assign _4829 = _3577 ? _1250 : _4827;
    assign _169 = _4829;
    always @(posedge _339) begin
        if (_337)
            g_sr_0 <= _1250;
        else
            g_sr_0 <= _169;
    end
    assign _4791 = g_sr_0[3:0];
    assign _4837 = _275[0:0];
    assign _4838 = ~ _4837;
    assign _4833 = _1407[4:0];
    assign _4835 = _4833 == _2906;
    assign _4830 = _1407[5:5];
    assign _4832 = _4830 == _1143;
    assign _4836 = _4832 & _4835;
    assign _4839 = _4836 & _4838;
    assign _4840 = _4839 ? _1337 : _4789;
    assign _4841 = _3756 ? _4840 : _4789;
    assign _170 = _4841;
    always @(posedge _339) begin
        if (_337)
            _4789 <= _1359;
        else
            _4789 <= _170;
    end
    assign _4790 = _4789[3:0];
    assign _4792 = _4790 < _4791;
    assign _4793 = _4792 ? _4790 : _4791;
    assign _4795 = { _1143,
                     _4793,
                     _1151 };
    assign _2104 = _2103[5:0];
    assign _4785 = { _2446,
                     _2104 };
    assign _4796 = _4785 + _4795;
    assign _4797 = { _1359,
                     _4796 };
    assign _4798 = _4797 < _2087;
    assign _4867 = _4798 ? _3549 : g_len_known_0;
    assign _4849 = g_cnt[5:0];
    assign _4854 = _4849 == _4853;
    assign _4845 = g_cnt[15:6];
    assign _4847 = _4845 == _1155;
    assign _4843 = ~ _4082;
    assign _4842 = _2103[7:7];
    assign _4844 = _4842 & _4843;
    assign _4848 = _4844 & _4847;
    assign _4855 = _4848 & _4854;
    assign _4857 = _4855 ? _3549 : g_len_cap_0;
    assign _4858 = _2095 ? _4857 : g_len_cap_0;
    assign _4859 = _2073 ? _4858 : g_len_cap_0;
    assign _4860 = _3607 ? g_len_cap_0 : _4859;
    assign _4861 = _2059 ? _4860 : g_len_cap_0;
    assign _4863 = g_len_cap_0 ? _1143 : _4861;
    assign _4865 = _3577 ? _1143 : _4863;
    assign _171 = _4865;
    always @(posedge _339) begin
        if (_337)
            g_len_cap_0 <= _1143;
        else
            g_len_cap_0 <= _171;
    end
    assign _4868 = g_len_cap_0 ? _4867 : g_len_known_0;
    assign _4870 = _3577 ? _1143 : _4868;
    assign _172 = _4870;
    always @(posedge _339) begin
        if (_337)
            g_len_known_0 <= _1143;
        else
            g_len_known_0 <= _172;
    end
    assign _2093 = g_len_known_0 ? _2092 : _2087;
    assign _5156 = g_cnt + _6469;
    assign _5157 = _2095 ? _5156 : _5154;
    assign _5158 = _2073 ? _5157 : _5154;
    assign _5131 = _3607 ? _5130 : _2227;
    assign _4481 = _4473[7:7];
    assign _4480 = _4473[6:6];
    assign _4479 = _4473[5:5];
    assign _4478 = _4473[4:4];
    assign _4477 = _4473[3:3];
    assign _4476 = _4473[2:2];
    assign _4475 = _4473[1:1];
    assign _4471 = _4463[7:7];
    assign _4470 = _4463[6:6];
    assign _4469 = _4463[5:5];
    assign _4468 = _4463[4:4];
    assign _4467 = _4463[3:3];
    assign _4466 = _4463[2:2];
    assign _4465 = _4463[1:1];
    assign _2742 = _312[127:120];
    assign _2741 = _312[119:112];
    assign _2740 = _312[111:104];
    assign _2739 = _312[103:96];
    assign _2738 = _312[95:88];
    assign _2737 = _312[87:80];
    assign _2736 = _312[79:72];
    assign _2735 = _312[71:64];
    assign _2734 = _312[63:56];
    assign _2733 = _312[55:48];
    assign _2732 = _312[47:40];
    assign _2731 = _312[39:32];
    assign _2730 = _312[31:24];
    assign _2729 = _312[23:16];
    assign _2728 = _312[15:8];
    assign _2727 = _312[7:0];
    always @* begin
        case (_1795)
        0:
            _2243 <= f_pkt_wa0;
        1:
            _2243 <= f_pkt_wa1;
        2:
            _2243 <= _2242;
        default:
            _2243 <= _2242;
        endcase
    end
    assign _2406 = f_pkt_addr0[11:0];
    assign _4871 = f_pkt_addr0[11:0];
    assign _4872 = f_pkt_acc0 ? _4871 : f_pkt_wa0;
    assign _173 = _4872;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wa0 <= _1366;
        else
            f_pkt_wa0 <= _173;
    end
    assign _2407 = f_pkt_tx_req0 ? _2406 : f_pkt_wa0;
    assign _2403 = f_pkt_addr1[11:0];
    assign _4873 = f_pkt_addr1[11:0];
    assign _4874 = f_pkt_acc1 ? _4873 : f_pkt_wa1;
    assign _174 = _4874;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wa1 <= _1366;
        else
            f_pkt_wa1 <= _174;
    end
    assign _2404 = f_pkt_tx_req1 ? _2403 : f_pkt_wa1;
    assign _4875 = _1459 ? _1445 : _2242;
    assign _175 = _4875;
    always @(posedge _339) begin
        if (_337)
            _2242 <= _1366;
        else
            _2242 <= _175;
    end
    assign _2405 = f_pkt_g1 ? _2404 : _2242;
    assign _2408 = f_pkt_g0 ? _2407 : _2405;
    assign _2409 = f_rmw_go ? _2243 : _2408;
    assign _4876 = _2409[3:0];
    assign _176 = _4876;
    always @(posedge _339) begin
        if (_337)
            _2726 <= _2321;
        else
            _2726 <= _176;
    end
    always @* begin
        case (_2726)
        0:
            _2743 <= _2727;
        1:
            _2743 <= _2728;
        2:
            _2743 <= _2729;
        3:
            _2743 <= _2730;
        4:
            _2743 <= _2731;
        5:
            _2743 <= _2732;
        6:
            _2743 <= _2733;
        7:
            _2743 <= _2734;
        8:
            _2743 <= _2735;
        9:
            _2743 <= _2736;
        10:
            _2743 <= _2737;
        11:
            _2743 <= _2738;
        12:
            _2743 <= _2739;
        13:
            _2743 <= _2740;
        14:
            _2743 <= _2741;
        default:
            _2743 <= _2742;
        endcase
    end
    assign _4880 = _2347 ? _2743 : _4879;
    assign _177 = _4880;
    always @(posedge _339) begin
        if (_337)
            _4879 <= _1359;
        else
            _4879 <= _177;
    end
    assign _178 = _4879;
    assign _4250 = ~ _1865;
    assign _4251 = _2121 & _4250;
    assign _4460 = _4251 ? _178 : _4459;
    assign _179 = _2342;
    assign _3520 = ~ _179;
    assign _3518 = ~ _1865;
    assign _3519 = _2121 & _3518;
    assign _3521 = _3519 ? _3520 : _658;
    assign _4462 = _3521 ? _1357 : _4460;
    assign _2229 = g_byte[7:1];
    assign _2230 = { _2227,
                     _2229 };
    assign _2209 = g_byte[6:0];
    assign _2228 = { _2209,
                     _2227 };
    assign _2231 = _2208 ? _2230 : _2228;
    assign _4885 = _2108 ? _2231 : _4884;
    assign _4886 = _2095 ? _4885 : _4884;
    assign _4887 = _2073 ? _4886 : _4884;
    assign _4888 = _3607 ? _4884 : _4887;
    assign _4881 = g_data_left ? _4463 : g_byte;
    assign _4882 = _2072 ? g_byte : _4881;
    assign _4883 = _2145 ? _4882 : g_byte;
    assign _4884 = _2137 ? _4883 : g_byte;
    assign _4889 = _2059 ? _4888 : _4884;
    assign _180 = _4889;
    always @(posedge _339) begin
        if (_337)
            g_byte <= _1359;
        else
            g_byte <= _180;
    end
    assign _4463 = _3516 ? _4462 : g_byte;
    assign _4464 = _4463[0:0];
    assign _4472 = { _4464,
                     _4465,
                     _4466,
                     _4467,
                     _4468,
                     _4469,
                     _4470,
                     _4471 };
    assign _2208 = _1864[5:5];
    assign _4473 = _2208 ? _4463 : _4472;
    assign _4474 = _4473[0:0];
    assign _4897 = g_bitpos + _3284;
    assign _4898 = _2108 ? _4897 : _4895;
    assign _4899 = _2095 ? _4898 : _4895;
    assign _4900 = _2073 ? _4899 : _4895;
    assign _4901 = _3607 ? _4895 : _4900;
    assign _4891 = g_bitpos + _3284;
    assign _4892 = g_data_left ? _4891 : g_bitpos;
    assign _4893 = _2072 ? g_bitpos : _4892;
    assign _4894 = _2145 ? _4893 : g_bitpos;
    assign _4895 = _2137 ? _4894 : g_bitpos;
    assign _4902 = _2059 ? _4901 : _4895;
    assign _4904 = _3577 ? _1151 : _4902;
    assign _181 = _4904;
    always @(posedge _339) begin
        if (_337)
            g_bitpos <= _1151;
        else
            g_bitpos <= _181;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4482 <= _4474;
        1:
            _4482 <= _4475;
        2:
            _4482 <= _4476;
        3:
            _4482 <= _4477;
        4:
            _4482 <= _4478;
        5:
            _4482 <= _4479;
        6:
            _4482 <= _4480;
        default:
            _4482 <= _4481;
        endcase
    end
    assign _4176 = _1864[7:7];
    assign _4915 = _275[0:0];
    assign _4916 = ~ _4915;
    assign _4911 = _1407[4:0];
    assign _4913 = _4911 == _2840;
    assign _4908 = _1407[5:5];
    assign _4910 = _4908 == _1143;
    assign _4914 = _4910 & _4913;
    assign _4917 = _4914 & _4916;
    assign _4918 = _4917 ? _1337 : _4907;
    assign _4919 = _3756 ? _4918 : _4907;
    assign _182 = _4919;
    always @(posedge _339) begin
        if (_337)
            _4907 <= _1359;
        else
            _4907 <= _182;
    end
    assign _4930 = _275[0:0];
    assign _4931 = ~ _4930;
    assign _4926 = _1407[4:0];
    assign _4928 = _4926 == _2846;
    assign _4923 = _1407[5:5];
    assign _4925 = _4923 == _1143;
    assign _4929 = _4925 & _4928;
    assign _4932 = _4929 & _4931;
    assign _4933 = _4932 ? _1337 : _4922;
    assign _4934 = _3756 ? _4933 : _4922;
    assign _183 = _4934;
    always @(posedge _339) begin
        if (_337)
            _4922 <= _1359;
        else
            _4922 <= _183;
    end
    assign _4945 = _275[0:0];
    assign _4946 = ~ _4945;
    assign _4941 = _1407[4:0];
    assign _4943 = _4941 == _2852;
    assign _4938 = _1407[5:5];
    assign _4940 = _4938 == _1143;
    assign _4944 = _4940 & _4943;
    assign _4947 = _4944 & _4946;
    assign _4948 = _4947 ? _1337 : _4937;
    assign _4949 = _3756 ? _4948 : _4937;
    assign _184 = _4949;
    always @(posedge _339) begin
        if (_337)
            _4937 <= _1359;
        else
            _4937 <= _184;
    end
    assign _4960 = _275[0:0];
    assign _4961 = ~ _4960;
    assign _4956 = _1407[4:0];
    assign _4958 = _4956 == _2858;
    assign _4953 = _1407[5:5];
    assign _4955 = _4953 == _1143;
    assign _4959 = _4955 & _4958;
    assign _4962 = _4959 & _4961;
    assign _4963 = _4962 ? _1337 : _4952;
    assign _4964 = _3756 ? _4963 : _4952;
    assign _185 = _4964;
    always @(posedge _339) begin
        if (_337)
            _4952 <= _1359;
        else
            _4952 <= _185;
    end
    assign _5125 = { _4952,
                     _4937,
                     _4922,
                     _4907 };
    assign _5118 = g_crc[30:0];
    assign _5120 = { _5118,
                     _1143 };
    assign _5111 = g_crc[31:31];
    assign _5112 = _2227 ^ _5111;
    assign _5114 = _5112 ? _5091 : _1326;
    assign _5108 = g_crc[30:0];
    assign _5110 = { _5108,
                     _1143 };
    assign _5115 = _5110 ^ _5114;
    assign _4972 = _275[0:0];
    assign _4973 = ~ _4972;
    assign _4968 = _1407[4:0];
    assign _4970 = _4968 == _2900;
    assign _4965 = _1407[5:5];
    assign _4967 = _4965 == _1143;
    assign _4971 = _4967 & _4970;
    assign _4974 = _4971 & _4973;
    assign _4975 = _4974 ? _1337 : _4852;
    assign _4976 = _3756 ? _4975 : _4852;
    assign _186 = _4976;
    always @(posedge _339) begin
        if (_337)
            _4852 <= _1359;
        else
            _4852 <= _186;
    end
    assign _4853 = _4852[5:0];
    assign _5104 = g_cnt[5:0];
    assign _5105 = _5104 < _4853;
    assign _5106 = ~ _5105;
    assign _5099 = g_cnt[15:6];
    assign _5101 = _5099 == _1155;
    assign _5102 = ~ _5101;
    assign _4984 = _275[0:0];
    assign _4985 = ~ _4984;
    assign _4980 = _1407[4:0];
    assign _4982 = _4980 == _2810;
    assign _4977 = _1407[5:5];
    assign _4979 = _4977 == _1143;
    assign _4983 = _4979 & _4982;
    assign _4986 = _4983 & _4985;
    assign _4987 = _4986 ? _1337 : _2103;
    assign _4988 = _3756 ? _4987 : _2103;
    assign _187 = _4988;
    always @(posedge _339) begin
        if (_337)
            _2103 <= _1359;
        else
            _2103 <= _187;
    end
    assign _4082 = _2103[6:6];
    assign _5098 = ~ _4082;
    assign _5103 = _5098 | _5102;
    assign _5107 = _5103 | _5106;
    assign _5116 = _5107 ? _5115 : _5097;
    assign _5117 = _2095 ? _5116 : _5097;
    assign _4999 = _275[0:0];
    assign _5000 = ~ _4999;
    assign _4995 = _1407[4:0];
    assign _4997 = _4995 == _2804;
    assign _4992 = _1407[5:5];
    assign _4994 = _4992 == _1143;
    assign _4998 = _4994 & _4997;
    assign _5001 = _4998 & _5000;
    assign _5002 = _5001 ? _1337 : _4991;
    assign _5003 = _3756 ? _5002 : _4991;
    assign _188 = _5003;
    always @(posedge _339) begin
        if (_337)
            _4991 <= _1359;
        else
            _4991 <= _188;
    end
    assign _5018 = _4991[5:0];
    assign _5013 = g_left - _4055;
    assign _5014 = _4171 ? _5013 : _5011;
    assign _5015 = _2073 ? _5014 : _5011;
    assign _5016 = _3607 ? _5011 : _5015;
    assign _5007 = g_left - _4055;
    assign _5008 = g_data_left ? g_left : _5007;
    assign _5009 = _2072 ? g_left : _5008;
    assign _5010 = _2145 ? _5009 : g_left;
    assign _5011 = _2137 ? _5010 : g_left;
    assign _5017 = _2059 ? _5016 : _5011;
    assign _5019 = _5005 ? _5018 : _5017;
    assign _5021 = _3577 ? _2690 : _5019;
    assign _189 = _5021;
    always @(posedge _339) begin
        if (_337)
            g_left <= _2690;
        else
            g_left <= _189;
    end
    assign _2143 = g_left == _2690;
    assign _2144 = ~ _2143;
    assign _4169 = ~ g_data_left;
    assign _4168 = _2059 & _2073;
    assign _4170 = _4168 & _4169;
    assign _4171 = _4170 & _2144;
    assign _5121 = _4171 ? _5120 : _5117;
    assign _2073 = ~ _2072;
    assign _5122 = _2073 ? _5121 : _5097;
    assign _5123 = _3607 ? _5097 : _5122;
    assign _5032 = _275[0:0];
    assign _5033 = ~ _5032;
    assign _5028 = _1407[4:0];
    assign _5030 = _5028 == _2816;
    assign _5025 = _1407[5:5];
    assign _5027 = _5025 == _1143;
    assign _5031 = _5027 & _5030;
    assign _5034 = _5031 & _5033;
    assign _5035 = _5034 ? _1337 : _5024;
    assign _5036 = _3756 ? _5035 : _5024;
    assign _190 = _5036;
    always @(posedge _339) begin
        if (_337)
            _5024 <= _1359;
        else
            _5024 <= _190;
    end
    assign _5047 = _275[0:0];
    assign _5048 = ~ _5047;
    assign _5043 = _1407[4:0];
    assign _5045 = _5043 == _2822;
    assign _5040 = _1407[5:5];
    assign _5042 = _5040 == _1143;
    assign _5046 = _5042 & _5045;
    assign _5049 = _5046 & _5048;
    assign _5050 = _5049 ? _1337 : _5039;
    assign _5051 = _3756 ? _5050 : _5039;
    assign _191 = _5051;
    always @(posedge _339) begin
        if (_337)
            _5039 <= _1359;
        else
            _5039 <= _191;
    end
    assign _5062 = _275[0:0];
    assign _5063 = ~ _5062;
    assign _5058 = _1407[4:0];
    assign _5060 = _5058 == _2828;
    assign _5055 = _1407[5:5];
    assign _5057 = _5055 == _1143;
    assign _5061 = _5057 & _5060;
    assign _5064 = _5061 & _5063;
    assign _5065 = _5064 ? _1337 : _5054;
    assign _5066 = _3756 ? _5065 : _5054;
    assign _192 = _5066;
    always @(posedge _339) begin
        if (_337)
            _5054 <= _1359;
        else
            _5054 <= _192;
    end
    assign _5077 = _275[0:0];
    assign _5078 = ~ _5077;
    assign _5073 = _1407[4:0];
    assign _5075 = _5073 == _2834;
    assign _5070 = _1407[5:5];
    assign _5072 = _5070 == _1143;
    assign _5076 = _5072 & _5075;
    assign _5079 = _5076 & _5078;
    assign _5080 = _5079 ? _1337 : _5069;
    assign _5081 = _3756 ? _5080 : _5069;
    assign _193 = _5081;
    always @(posedge _339) begin
        if (_337)
            _5069 <= _1359;
        else
            _5069 <= _193;
    end
    assign _5091 = { _5069,
                     _5054,
                     _5039,
                     _5024 };
    assign _5088 = g_crc[31:31];
    assign _5089 = _4484 ^ _5088;
    assign _5092 = _5089 ? _5091 : _1326;
    assign _5085 = g_crc[30:0];
    assign _5087 = { _5085,
                     _1143 };
    assign _5093 = _5087 ^ _5092;
    assign _5082 = g_crc[30:0];
    assign _5084 = { _5082,
                     _1143 };
    assign _5094 = g_data_left ? _5093 : _5084;
    assign _5095 = _2072 ? g_crc : _5094;
    assign _5096 = _2145 ? _5095 : g_crc;
    assign _5097 = _2137 ? _5096 : g_crc;
    assign _5124 = _2059 ? _5123 : _5097;
    assign _5126 = _3577 ? _5125 : _5124;
    assign _5128 = _3343 ? _1326 : _5126;
    assign _194 = _5128;
    always @(posedge _339) begin
        if (_337)
            g_crc <= _1326;
        else
            g_crc <= _194;
    end
    assign _4175 = g_crc[31:31];
    assign _4177 = _4175 ^ _4176;
    assign _4483 = g_data_left ? _4482 : _4177;
    assign _4484 = _2072 ? _3604 : _4483;
    assign _5129 = _2145 ? _4484 : g_last;
    assign _5130 = _2137 ? _5129 : g_last;
    assign _5132 = _2059 ? _5131 : _5130;
    assign _5134 = _3577 ? _3549 : _5132;
    assign _195 = _5134;
    always @(posedge _339) begin
        if (_337)
            g_last <= vdd;
        else
            g_last <= _195;
    end
    assign _3603 = ~ g_last;
    assign _3600 = _2063 == _1350;
    assign _3604 = _3600 ? _3603 : gnd;
    assign _5136 = _1893 == _1350;
    assign _5137 = _5136 ? _1883 : g_prev;
    assign _5138 = _2059 ? _5137 : g_prev;
    assign _5140 = _3577 ? _3549 : _5138;
    assign _196 = _5140;
    always @(posedge _339) begin
        if (_337)
            g_prev <= vdd;
        else
            g_prev <= _196;
    end
    assign _2226 = _1883 == g_prev;
    assign _5141 = _1986 ? _1883 : _2222;
    assign _5142 = _2059 ? _2222 : _5141;
    assign _197 = _5142;
    always @(posedge _339) begin
        if (_337)
            _2222 <= _1143;
        else
            _2222 <= _197;
    end
    assign _2218 = ~ _1986;
    assign _5144 = _1986 ? _3549 : _2216;
    assign _5146 = _2059 ? _1143 : _5144;
    assign _5148 = _3577 ? _1143 : _5146;
    assign _198 = _5148;
    always @(posedge _339) begin
        if (_337)
            _2216 <= _1143;
        else
            _2216 <= _198;
    end
    assign _2212 = ~ _1867;
    assign _2213 = _1895 & _2212;
    assign _2217 = _2213 & _2216;
    assign _2219 = _2217 & _2218;
    assign _2223 = _2219 ? _2222 : _1883;
    assign _2211 = _1893 == _1350;
    assign _2227 = _2211 ? _2226 : _2223;
    assign _3605 = _2227 == _3604;
    assign _3606 = ~ _3605;
    assign _3607 = _2072 & _3606;
    assign _5159 = _3607 ? _5154 : _5158;
    assign _5150 = g_cnt + _6469;
    assign _5151 = g_data_left ? _5150 : g_cnt;
    assign _5152 = _2072 ? g_cnt : _5151;
    assign _5153 = _2145 ? _5152 : g_cnt;
    assign _5154 = _2137 ? _5153 : g_cnt;
    assign _5160 = _2059 ? _5159 : _5154;
    assign _5162 = _3577 ? _1250 : _5160;
    assign _199 = _5162;
    always @(posedge _339) begin
        if (_337)
            g_cnt <= _1250;
        else
            g_cnt <= _199;
    end
    assign g_data_left = g_cnt < _2093;
    assign _2138 = _2072 | g_data_left;
    assign _2145 = _2138 | _2144;
    assign _5179 = _2145 ? _5178 : g_run;
    assign _5180 = _2137 ? _5179 : g_run;
    assign _5198 = _2059 ? _5197 : _5180;
    assign _5200 = _3577 ? _1151 : _5198;
    assign _200 = _5200;
    always @(posedge _339) begin
        if (_337)
            g_run <= _1151;
        else
            g_run <= _200;
    end
    assign _2071 = g_run == _2070;
    assign _5208 = _275[0:0];
    assign _5209 = ~ _5208;
    assign _5204 = _1407[4:0];
    assign _5206 = _5204 == _2798;
    assign _5201 = _1407[5:5];
    assign _5203 = _5201 == _1143;
    assign _5207 = _5203 & _5206;
    assign _5210 = _5207 & _5209;
    assign _5211 = _5210 ? _1337 : _2062;
    assign _5212 = _3756 ? _5211 : _2062;
    assign _201 = _5212;
    always @(posedge _339) begin
        if (_337)
            _2062 <= _1359;
        else
            _2062 <= _201;
    end
    assign _2063 = _2062[1:0];
    assign _2065 = _2063 == _2446;
    assign _2066 = ~ _2065;
    assign _2072 = _2066 & _2071;
    assign _3512 = ~ _2072;
    assign _3513 = _3512 & g_data_left;
    assign _3516 = _3513 & _3515;
    assign _2055 = ~ _2049;
    assign _2056 = _2052 & _2055;
    always @(posedge _339) begin
        if (_337)
            _2052 <= _1143;
        else
            _2052 <= _2049;
    end
    assign _2053 = ~ _2052;
    assign _2045 = _366[7:7];
    assign _2044 = _366[6:6];
    assign _2043 = _366[5:5];
    assign _2042 = _366[4:4];
    assign _2041 = _366[3:3];
    assign _2040 = _366[2:2];
    assign _2039 = _366[1:1];
    assign _2038 = _366[0:0];
    assign _2037 = _1870[2:0];
    always @* begin
        case (_2037)
        0:
            _2046 <= _2038;
        1:
            _2046 <= _2039;
        2:
            _2046 <= _2040;
        3:
            _2046 <= _2041;
        4:
            _2046 <= _2042;
        5:
            _2046 <= _2043;
        6:
            _2046 <= _2044;
        default:
            _2046 <= _2045;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _2049 <= _1143;
        else
            _2049 <= _2046;
    end
    assign _2054 = _2049 & _2053;
    assign _2036 = _1864[2:2];
    assign _2057 = _2036 ? _2056 : _2054;
    assign _2133 = g_ph == _1250;
    assign _2130 = ~ _2012;
    assign _2005 = ~ g_hoff;
    assign _1982 = _1979[17:0];
    assign _1976 = _1916 + _1918;
    always @(posedge _339) begin
        if (_337)
            _1979 <= _1585;
        else
            _1979 <= _1976;
    end
    assign _1980 = _1979[18:18];
    assign _1981 = ~ _1980;
    assign _1983 = { _1981,
                     _1982 };
    assign _1974 = _1966[17:0];
    assign _1972 = _1966[18:18];
    assign _1973 = ~ _1972;
    assign _1975 = { _1973,
                     _1974 };
    assign _1984 = _1975 < _1983;
    assign _1969 = _1966[17:0];
    assign _1964 = ~ _1944;
    assign _1963 = ~ _1962;
    assign _1965 = _1963 & _1964;
    assign _1959 = { gnd,
                     g_ph };
    assign _1952 = g_ph == _1250;
    assign _1953 = { _1952,
                     _1952 };
    assign _1954 = { _1953,
                     _1953 };
    assign _1955 = { _1954,
                     _1954 };
    assign _1956 = { _1955,
                     _1955 };
    assign _1957 = { _1956,
                     _1952 };
    assign _1950 = { gnd,
                     _1949 };
    assign _1958 = _1950 | _1957;
    assign _1943 = ~ _1942;
    assign _5293 = ~ g_hoff;
    assign _5290 = _1892 & _1890;
    assign _5291 = _5290 & _1895;
    assign _5292 = _5291 ? _1942 : g_hoff;
    assign _2008 = _1992 < g_ph;
    assign _2009 = ~ _2008;
    assign _1949 = g_ph - _6469;
    assign _5276 = g_ph + _6469;
    assign _5277 = _2012 ? _5276 : g_ph;
    assign _5278 = _2006 ? _1949 : _5277;
    assign _5280 = _1898 ? _1250 : _5278;
    assign _5282 = _5280 + _6469;
    assign _5259 = _5255 == _1210;
    assign _5251 = { gnd,
                     _1910 };
    always @(posedge _339) begin
        if (_337)
            _5254 <= _1210;
        else
            _5254 <= _5251;
    end
    assign _5245 = { gnd,
                     _1910 };
    assign _5247 = _5245 - _4600;
    always @(posedge _339) begin
        if (_337)
            _5250 <= _1210;
        else
            _5250 <= _5247;
    end
    assign _5223 = _275[0:0];
    assign _5224 = ~ _5223;
    assign _5219 = _1407[4:0];
    assign _5221 = _5219 == _2780;
    assign _5216 = _1407[5:5];
    assign _5218 = _5216 == _1143;
    assign _5222 = _5218 & _5221;
    assign _5225 = _5222 & _5224;
    assign _5226 = _5225 ? _1337 : _5215;
    assign _5227 = _3756 ? _5226 : _5215;
    assign _202 = _5227;
    always @(posedge _339) begin
        if (_337)
            _5215 <= _1359;
        else
            _5215 <= _202;
    end
    assign _5263 = { gnd,
                     _5215 };
    assign _5265 = _5264[7:0];
    assign _5266 = _5261 ? _5265 : _5236;
    assign _5267 = _5233 ? _5266 : _5236;
    assign _5269 = _3577 ? _1359 : _5267;
    assign _203 = _5269;
    always @(posedge _339) begin
        if (_337)
            _5236 <= _1359;
        else
            _5236 <= _203;
    end
    assign _5262 = { gnd,
                     _5236 };
    assign _5264 = _5262 + _5263;
    assign _5270 = _5264[8:8];
    assign _5271 = _5261 ? _5270 : g_extra_0;
    assign _5272 = _5233 ? _5271 : g_extra_0;
    assign _5274 = _3577 ? _1143 : _5272;
    assign _204 = _5274;
    always @(posedge _339) begin
        if (_337)
            g_extra_0 <= _1143;
        else
            g_extra_0 <= _204;
    end
    assign _5255 = g_extra_0 ? _5254 : _5250;
    assign _5241 = { gnd,
                     g_ph };
    assign _5256 = _5241 == _5255;
    assign _2011 = _1986 & _2010;
    assign _2012 = _2011 & g_hoff;
    assign _5239 = ~ _2012;
    assign _5238 = ~ _2006;
    assign _5240 = _5238 & _5239;
    assign _5257 = _5240 & _5256;
    assign _5260 = _1898 ? _5259 : _5257;
    assign _5237 = ~ _1867;
    assign _5261 = _5237 & _5260;
    assign _5284 = _5261 ? _1250 : _5282;
    assign _5232 = ~ _1867;
    assign _5229 = _1892 & _1890;
    assign _5228 = _1861 | _686;
    assign _5230 = _5228 | _5229;
    assign _5231 = _5230 | _2125;
    assign _5233 = _5231 & _5232;
    assign _5285 = _5233 ? _5284 : g_ph;
    assign _5287 = _3577 ? _1250 : _5285;
    assign _205 = _5287;
    always @(posedge _339) begin
        if (_337)
            g_ph <= _1250;
        else
            g_ph <= _205;
    end
    assign _2007 = g_ph < _1992;
    assign _1937 = _1536[7:7];
    assign _1936 = _1536[6:6];
    assign _1935 = _1536[5:5];
    assign _1934 = _1536[4:4];
    assign _1933 = _1536[3:3];
    assign _1932 = _1536[2:2];
    assign _1931 = _1536[1:1];
    assign _1930 = _1536[0:0];
    always @* begin
        case (_1871)
        0:
            _1938 <= _1930;
        1:
            _1938 <= _1931;
        2:
            _1938 <= _1932;
        3:
            _1938 <= _1933;
        4:
            _1938 <= _1934;
        5:
            _1938 <= _1935;
        6:
            _1938 <= _1936;
        default:
            _1938 <= _1937;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1941 <= _1143;
        else
            _1941 <= _1938;
    end
    assign _1942 = _1941 == _1883;
    assign _1961 = ~ g_hoff;
    assign _1962 = _1961 & _1942;
    assign _2010 = _1962 ? _2009 : _2007;
    assign _2001 = _1966[17:0];
    assign _1999 = _1966[18:18];
    assign _2000 = ~ _1999;
    assign _2002 = { _2000,
                     _2001 };
    assign _1997 = _1994[17:0];
    assign _1988 = _1910[15:1];
    assign _1989 = { _1143,
                     _1988 };
    always @(posedge _339) begin
        if (_337)
            _1992 <= _1250;
        else
            _1992 <= _1989;
    end
    assign _1994 = { gnd,
                     _1992,
                     _1350 };
    assign _1995 = _1994[18:18];
    assign _1996 = ~ _1995;
    assign _1998 = { _1996,
                     _1997 };
    assign _2003 = _1998 < _2002;
    assign _5288 = _2003 | _2010;
    assign _5289 = _1986 & _5288;
    assign _5294 = _5289 ? _5293 : _5292;
    assign _5296 = _3577 ? _1143 : _5294;
    assign _206 = _5296;
    always @(posedge _339) begin
        if (_337)
            g_hoff <= _1143;
        else
            g_hoff <= _206;
    end
    assign _1944 = g_hoff & _1943;
    assign _1960 = _1944 ? _1959 : _1958;
    assign _1966 = { _1960,
                     _1965,
                     vdd };
    assign _1967 = _1966[18:18];
    assign _1968 = ~ _1967;
    assign _1970 = { _1968,
                     _1969 };
    assign _1925 = _1922[17:0];
    assign _1918 = { _1151,
                     _1910 };
    assign _5304 = _275[0:0];
    assign _5305 = ~ _5304;
    assign _5300 = _1407[4:0];
    assign _5302 = _5300 == _2768;
    assign _5297 = _1407[5:5];
    assign _5299 = _5297 == _1143;
    assign _5303 = _5299 & _5302;
    assign _5306 = _5303 & _5305;
    assign _5307 = _5306 ? _1337 : _1909;
    assign _5308 = _3756 ? _5307 : _1909;
    assign _207 = _5308;
    always @(posedge _339) begin
        if (_337)
            _1909 <= _1359;
        else
            _1909 <= _207;
    end
    assign _5316 = _275[0:0];
    assign _5317 = ~ _5316;
    assign _5312 = _1407[4:0];
    assign _5314 = _5312 == _2774;
    assign _5309 = _1407[5:5];
    assign _5311 = _5309 == _1143;
    assign _5315 = _5311 & _5314;
    assign _5318 = _5315 & _5317;
    assign _5319 = _5318 ? _1337 : _1906;
    assign _5320 = _3756 ? _5319 : _1906;
    assign _208 = _5320;
    always @(posedge _339) begin
        if (_337)
            _1906 <= _1359;
        else
            _1906 <= _208;
    end
    assign _1910 = { _1906,
                     _1909 };
    assign _1911 = _1910[15:1];
    assign _1912 = { _1143,
                     _1911 };
    assign _1913 = { _1151,
                     _1912 };
    assign _1914 = _1913[16:0];
    assign _1916 = { _1914,
                     _2446 };
    assign _1919 = _1916 - _1918;
    always @(posedge _339) begin
        if (_337)
            _1922 <= _1585;
        else
            _1922 <= _1919;
    end
    assign _1923 = _1922[18:18];
    assign _1924 = ~ _1923;
    assign _1926 = { _1924,
                     _1925 };
    assign _1971 = _1926 < _1970;
    assign _1985 = _1971 & _1984;
    assign _686 = g_mode_0 == _1409;
    assign _1900 = _1861 | _686;
    assign _1899 = _1890 & _1895;
    assign _1901 = _1899 & _1900;
    assign _1986 = _1901 & _1985;
    assign _2004 = _1986 & _2003;
    assign _2006 = _2004 & _2005;
    assign _2129 = ~ _2006;
    assign _2131 = _2129 & _2130;
    assign _2134 = _2131 & _2133;
    assign _1893 = _1864[4:3];
    assign _1895 = _1893 == _1351;
    assign _1896 = ~ _1895;
    assign _1897 = _1892 | _1896;
    assign _1889 = ~ _1867;
    always @(posedge _339) begin
        if (_337)
            _1886 <= _1143;
        else
            _1886 <= _1883;
    end
    assign _1879 = _366[7:7];
    assign _1878 = _366[6:6];
    assign _1877 = _366[5:5];
    assign _1876 = _366[4:4];
    assign _1875 = _366[3:3];
    assign _1874 = _366[2:2];
    assign _1873 = _366[1:1];
    assign _1872 = _366[0:0];
    assign _5328 = _275[0:0];
    assign _5329 = ~ _5328;
    assign _5324 = _1407[4:0];
    assign _5326 = _5324 == _2792;
    assign _5321 = _1407[5:5];
    assign _5323 = _5321 == _1143;
    assign _5327 = _5323 & _5326;
    assign _5330 = _5327 & _5329;
    assign _5331 = _5330 ? _1337 : _1870;
    assign _5332 = _3756 ? _5331 : _1870;
    assign _209 = _5332;
    always @(posedge _339) begin
        if (_337)
            _1870 <= _1359;
        else
            _1870 <= _209;
    end
    assign _1871 = _1870[5:3];
    always @* begin
        case (_1871)
        0:
            _1880 <= _1872;
        1:
            _1880 <= _1873;
        2:
            _1880 <= _1874;
        3:
            _1880 <= _1875;
        4:
            _1880 <= _1876;
        5:
            _1880 <= _1877;
        6:
            _1880 <= _1878;
        default:
            _1880 <= _1879;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1883 <= _1143;
        else
            _1883 <= _1880;
    end
    assign _1887 = _1883 ^ _1886;
    assign _1888 = _1865 & _1887;
    assign _1890 = _1888 & _1889;
    assign _1898 = _1890 & _1897;
    assign _2135 = _1898 ? vdd : _2134;
    assign _1867 = _1864[1:1];
    assign _2136 = _1867 ? _2057 : _2135;
    assign _2127 = ~ _1865;
    assign _5571 = ~ _2200;
    assign _2353 = f_pkt_tx_req0 | _2352;
    assign _5403 = _1795 == _1351;
    assign _5404 = f_rmw_go & _5403;
    assign _5400 = ~ _5379;
    assign _5401 = f_pkt_gh & _5400;
    assign _5405 = _5401 | _5404;
    assign _5407 = _5405 ? _1143 : _2390;
    assign _1458 = ~ f_sweeping;
    assign _5358 = 12'b000000000001;
    assign _5359 = _5342 + _5358;
    assign _5360 = _5357 ? _5359 : _5348;
    assign _5361 = _3664 ? _5360 : _5348;
    assign _5347 = _5345 + _5358;
    assign _5348 = _5339 ? _5347 : _5342;
    assign _5362 = _3659 ? _5361 : _5348;
    assign _210 = _5362;
    always @(posedge _339) begin
        if (_337)
            _5342 <= _1366;
        else
            _5342 <= _210;
    end
    assign _5366 = _5357 ? _5342 : _5365;
    assign _5367 = _3664 ? _5366 : _5365;
    assign _5343 = _1407[15:8];
    assign _5344 = { _5343,
                     _1337 };
    assign _5345 = _5344[11:0];
    assign _5363 = _1407[11:0];
    assign _5364 = _1432 ? _5363 : _1445;
    assign _5365 = _5339 ? _5345 : _5364;
    assign _5368 = _3659 ? _5367 : _5365;
    assign _211 = _5368;
    always @(posedge _339) begin
        if (_337)
            _1445 <= _1366;
        else
            _1445 <= _211;
    end
    assign _1446 = { gnd,
                     _1445 };
    assign _1452 = _1446 < _1451;
    assign _1453 = _1442 & _1452;
    assign _5374 = _5357 ? _1143 : _5372;
    assign _5375 = _3664 ? _5374 : _5372;
    assign _5370 = _1432 ? _3549 : _1442;
    assign _5372 = _5339 ? _1143 : _5370;
    assign _5376 = _3659 ? _5375 : _5372;
    assign _212 = _5376;
    always @(posedge _339) begin
        if (_337)
            _1442 <= _1143;
        else
            _1442 <= _212;
    end
    assign _5380 = _1459 ? _1442 : _5379;
    assign _213 = _5380;
    always @(posedge _339) begin
        if (_337)
            _5379 <= _1143;
        else
            _5379 <= _213;
    end
    assign _5381 = ~ _5379;
    assign _5382 = f_pkt_gh & _5381;
    assign _214 = _5382;
    always @(posedge _339) begin
        if (_337)
            _2720 <= _1143;
        else
            _2720 <= _214;
    end
    assign _5383 = _2390 | _2720;
    assign _215 = _5383;
    assign _1454 = _215 | _1453;
    assign _1455 = _1439 & _1454;
    assign _1456 = ~ _1455;
    assign _5387 = _1313 ? _1143 : _5385;
    assign _5388 = _3664 ? _5387 : _5385;
    assign _5385 = _5339 ? _3549 : _5355;
    assign _5389 = _3659 ? _5388 : _5385;
    assign _216 = _5389;
    always @(posedge _339) begin
        if (_337)
            _5355 <= _1143;
        else
            _5355 <= _216;
    end
    assign _5356 = ~ _5355;
    assign _5351 = _1321 == _3320;
    assign _5349 = _1313 & _1318;
    assign _5352 = _5349 & _5351;
    assign _5357 = _5352 & _5356;
    assign _5396 = _5357 ? _3549 : _5394;
    assign _5397 = _3664 ? _5396 : _5394;
    assign _1431 = _1321 == _3320;
    assign _1432 = _1320 & _1431;
    assign _5392 = _1432 ? _3549 : _1143;
    assign _5338 = _1321 == _3320;
    assign _5334 = _1311 == _1351;
    assign _5335 = _1308 & _5334;
    assign _5336 = _5335 & _1318;
    assign _5339 = _5336 & _5338;
    assign _5394 = _5339 ? _3549 : _5392;
    assign _5398 = _3659 ? _5397 : _5394;
    assign _217 = _5398;
    always @(posedge _339) begin
        if (_337)
            _1439 <= _1143;
        else
            _1439 <= _217;
    end
    assign _1457 = _1439 & _1456;
    assign _1459 = _1457 & _1458;
    assign _5409 = _1459 ? _3549 : _5407;
    assign _5411 = f_spec_we ? _1143 : _5409;
    assign _218 = _5411;
    always @(posedge _339) begin
        if (_337)
            _2390 <= _1143;
        else
            _2390 <= _218;
    end
    assign _2385 = f_pkt_tx_req1 | _2378;
    assign _2386 = ~ _2385;
    assign _2382 = f_pkt_tx_req0 | _2352;
    assign _2383 = ~ _2382;
    assign _2384 = _2331 & _2383;
    assign _2387 = _2384 & _2386;
    assign f_pkt_gh = _2387 & _2390;
    assign _5551 = f_pkt_gh & _5379;
    assign _5549 = f_pkt_g1 & _2378;
    assign _5543 = f_pkt_wr0 ? _1143 : f_pkt_wv0;
    assign _2377 = _1728 & _1469;
    assign _2378 = _2377 & f_pkt_wv1;
    assign _1824 = f_pkt_addr1 < _1451;
    assign _1825 = ~ _1824;
    assign _1819 = { gnd,
                     _1803 };
    assign _5419 = _275[1:1];
    assign _5420 = ~ _5419;
    assign _5415 = _1407[4:0];
    assign _5417 = _5415 == _2912;
    assign _5412 = _1407[5:5];
    assign _5414 = _5412 == _3549;
    assign _5418 = _5414 & _5417;
    assign _5421 = _5418 & _5420;
    assign _5422 = _5421 ? _1337 : _1815;
    assign _5423 = _3756 ? _5422 : _1815;
    assign _219 = _5423;
    always @(posedge _339) begin
        if (_337)
            _1815 <= _1359;
        else
            _1815 <= _219;
    end
    assign _5431 = _275[1:1];
    assign _5432 = ~ _5431;
    assign _5427 = _1407[4:0];
    assign _5429 = _5427 == _2918;
    assign _5424 = _1407[5:5];
    assign _5426 = _5424 == _3549;
    assign _5430 = _5426 & _5429;
    assign _5433 = _5430 & _5432;
    assign _5434 = _5433 ? _1337 : _1812;
    assign _5435 = _3756 ? _5434 : _1812;
    assign _220 = _5435;
    always @(posedge _339) begin
        if (_337)
            _1812 <= _1359;
        else
            _1812 <= _220;
    end
    assign _1816 = { _1812,
                     _1815 };
    assign _1817 = _1816[11:0];
    assign _1818 = { gnd,
                     _1817 };
    assign f_pkt_addr1 = _1818 + _1819;
    assign _1821 = f_pkt_addr1[12:12];
    assign _1822 = ~ _1821;
    assign _5443 = _275[1:1];
    assign _5444 = ~ _5443;
    assign _5439 = _1407[4:0];
    assign _5441 = _5439 == _2924;
    assign _5436 = _1407[5:5];
    assign _5438 = _5436 == _3549;
    assign _5442 = _5438 & _5441;
    assign _5445 = _5442 & _5444;
    assign _5446 = _5445 ? _1337 : _1806;
    assign _5447 = _3756 ? _5446 : _1806;
    assign _221 = _5447;
    always @(posedge _339) begin
        if (_337)
            _1806 <= _1359;
        else
            _1806 <= _221;
    end
    assign _1807 = { _1727,
                     _1806 };
    assign _1808 = _1807[11:0];
    assign _5461 = _1803 + _5358;
    assign _5458 = _1803 + _5358;
    assign _5456 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5459 = _5456 ? _5458 : _1803;
    assign _1797 = _1795 == _1350;
    assign f_pkt_wr1 = f_rmw_go & _1797;
    assign _5449 = f_pkt_wr1 ? _1143 : f_pkt_wv1;
    assign _5451 = f_pkt_acc1 ? _3549 : _5449;
    assign _5453 = f_spec_we ? _1143 : _5451;
    assign _222 = _5453;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wv1 <= _1143;
        else
            f_pkt_wv1 <= _222;
    end
    assign _1776 = ~ f_pkt_wv1;
    assign _1799 = _1776 | f_pkt_wr1;
    assign _1771 = _1728 & _1469;
    assign _1765 = ~ _1721;
    assign _1759 = g_bitpos_0 + _3284;
    assign _1754 = ~ _1679;
    assign g_tx_bit_0 = _1744 & _1752;
    assign _1755 = g_tx_bit_0 & _1754;
    assign _1756 = _1755 & g_data_left_0;
    assign _1757 = _1715 | _1756;
    assign _1760 = _1757 ? _1759 : g_bitpos_0;
    assign _1762 = _1760 == _1151;
    assign _1763 = ~ _1762;
    assign _1724 = _1723 & _1469;
    assign _1764 = _1724 & _1763;
    assign _1766 = _1764 & _1765;
    always @(posedge _339) begin
        if (_337)
            _1769 <= _1143;
        else
            _1769 <= _1766;
    end
    assign _1720 = g_bitpos_0 == _3320;
    assign _1721 = _1715 & _1720;
    assign _1770 = _1721 | _1769;
    assign f_pkt_push1 = _1770 & _1771;
    assign _1800 = f_pkt_push1 & _1799;
    assign f_pkt_acc1 = _1800 & _1826;
    assign _5462 = f_pkt_acc1 ? _5461 : _5459;
    assign _5464 = _5455 ? _1366 : _5462;
    assign _223 = _5464;
    always @(posedge _339) begin
        if (_337)
            _1803 <= _1366;
        else
            _1803 <= _223;
    end
    assign _1809 = _1803 < _1808;
    assign _1823 = _1809 & _1822;
    assign _1826 = _1823 & _1825;
    assign _5471 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5473 = _5455 ? _1143 : _5471;
    assign _5475 = _5470 ? _1143 : _5473;
    assign _224 = _5475;
    always @(posedge _339) begin
        if (_337)
            _2373 <= _1143;
        else
            _2373 <= _224;
    end
    assign _2374 = ~ _2373;
    assign _2369 = ~ _2368;
    assign _5477 = _5455 ? _3549 : _2362;
    assign _5479 = _5470 ? _1143 : _5477;
    assign _225 = _5479;
    always @(posedge _339) begin
        if (_337)
            _2362 <= _1143;
        else
            _2362 <= _225;
    end
    assign _2358 = ~ _1469;
    assign _2359 = _1728 & _2358;
    assign _2363 = _2359 & _2362;
    assign _2365 = _2363 & _2364;
    assign _2370 = _2365 & _2369;
    assign _2375 = _2370 & _2374;
    assign f_pkt_tx_req1 = _2375 & _1826;
    assign _2379 = f_pkt_tx_req1 | _2378;
    assign _2198 = f_pkt_addr0 < _1451;
    assign _2199 = ~ _2198;
    assign _2193 = { gnd,
                     _2177 };
    assign _5487 = _275[0:0];
    assign _5488 = ~ _5487;
    assign _5483 = _1407[4:0];
    assign _5485 = _5483 == _2912;
    assign _5480 = _1407[5:5];
    assign _5482 = _5480 == _1143;
    assign _5486 = _5482 & _5485;
    assign _5489 = _5486 & _5488;
    assign _5490 = _5489 ? _1337 : _2189;
    assign _5491 = _3756 ? _5490 : _2189;
    assign _226 = _5491;
    always @(posedge _339) begin
        if (_337)
            _2189 <= _1359;
        else
            _2189 <= _226;
    end
    assign _5499 = _275[0:0];
    assign _5500 = ~ _5499;
    assign _5495 = _1407[4:0];
    assign _5497 = _5495 == _2918;
    assign _5492 = _1407[5:5];
    assign _5494 = _5492 == _1143;
    assign _5498 = _5494 & _5497;
    assign _5501 = _5498 & _5500;
    assign _5502 = _5501 ? _1337 : _2186;
    assign _5503 = _3756 ? _5502 : _2186;
    assign _227 = _5503;
    always @(posedge _339) begin
        if (_337)
            _2186 <= _1359;
        else
            _2186 <= _227;
    end
    assign _2190 = { _2186,
                     _2189 };
    assign _2191 = _2190[11:0];
    assign _2192 = { gnd,
                     _2191 };
    assign f_pkt_addr0 = _2192 + _2193;
    assign _2195 = f_pkt_addr0[12:12];
    assign _2196 = ~ _2195;
    assign _5511 = _275[0:0];
    assign _5512 = ~ _5511;
    assign _5507 = _1407[4:0];
    assign _5509 = _5507 == _2924;
    assign _5504 = _1407[5:5];
    assign _5506 = _5504 == _1143;
    assign _5510 = _5506 & _5509;
    assign _5513 = _5510 & _5512;
    assign _5514 = _5513 ? _1337 : _2180;
    assign _5515 = _3756 ? _5514 : _2180;
    assign _228 = _5515;
    always @(posedge _339) begin
        if (_337)
            _2180 <= _1359;
        else
            _2180 <= _228;
    end
    assign _2181 = { _2120,
                     _2180 };
    assign _2182 = _2181[11:0];
    assign _5523 = _2177 + _5358;
    assign _5520 = _2177 + _5358;
    assign _5518 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5521 = _5518 ? _5520 : _2177;
    assign _5524 = f_pkt_acc0 ? _5523 : _5521;
    assign _5526 = _5517 ? _1366 : _5524;
    assign _229 = _5526;
    always @(posedge _339) begin
        if (_337)
            _2177 <= _1366;
        else
            _2177 <= _229;
    end
    assign _2183 = _2177 < _2182;
    assign _2197 = _2183 & _2196;
    assign _2200 = _2197 & _2199;
    assign _2348 = ~ _2347;
    assign _2343 = ~ _2342;
    assign _2338 = _1892 | _1861;
    assign _5534 = _5517 ? _3549 : _2336;
    assign _5536 = _5532 ? _1143 : _5534;
    assign _230 = _5536;
    always @(posedge _339) begin
        if (_337)
            _2336 <= _1143;
        else
            _2336 <= _230;
    end
    assign _2332 = ~ _1865;
    assign _2333 = _2121 & _2332;
    assign _2337 = _2333 & _2336;
    assign _2339 = _2337 & _2338;
    assign _2344 = _2339 & _2343;
    assign _2349 = _2344 & _2348;
    assign f_pkt_tx_req0 = _2349 & _2200;
    assign _2355 = f_pkt_tx_req0 | _2352;
    assign _2356 = ~ _2355;
    assign _2357 = _2331 & _2356;
    assign f_pkt_g1 = _2357 & _2379;
    assign _5539 = f_pkt_g1 ? _1350 : _1351;
    assign _5541 = f_pkt_g0 ? _2446 : _5539;
    assign _231 = _5541;
    always @(posedge _339) begin
        if (_337)
            _1795 <= _2446;
        else
            _1795 <= _231;
    end
    assign _2171 = _1795 == _2446;
    assign _1791 = ~ _1790;
    assign f_rmw_go = _1779 & _1791;
    assign f_pkt_wr0 = f_rmw_go & _2171;
    assign _2169 = ~ f_pkt_wv0;
    assign _2173 = _2169 | f_pkt_wr0;
    assign _2164 = _2121 & _1865;
    assign f_pkt_push0 = _2163 & _2164;
    assign _2174 = f_pkt_push0 & _2173;
    assign f_pkt_acc0 = _2174 & _2200;
    assign _5545 = f_pkt_acc0 ? _3549 : _5543;
    assign _5547 = f_spec_we ? _1143 : _5545;
    assign _232 = _5547;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wv0 <= _1143;
        else
            f_pkt_wv0 <= _232;
    end
    assign _2351 = _2121 & _1865;
    assign _2352 = _2351 & f_pkt_wv0;
    assign _5548 = f_pkt_g0 & _2352;
    assign _5550 = _5548 | _5549;
    assign _5552 = _5550 | _5551;
    assign _5554 = f_spec_we ? _1143 : _5552;
    assign _233 = _5554;
    always @(posedge _339) begin
        if (_337)
            _1779 <= _1143;
        else
            _1779 <= _233;
    end
    assign _2330 = ~ _1779;
    assign _1781 = f_beat < _3302;
    assign f_fetch_rd = f_in_fetch & _1781;
    assign _1783 = f_fetch_rd | f_sweeping;
    assign _1790 = _1783 | f_store_we;
    assign _2329 = ~ _1790;
    assign _2331 = _2329 & _2330;
    assign f_pkt_g0 = _2331 & _2353;
    assign _5555 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5557 = _5517 ? _1143 : _5555;
    assign _5559 = _5532 ? _1143 : _5557;
    assign _234 = _5559;
    always @(posedge _339) begin
        if (_337)
            _2347 <= _1143;
        else
            _2347 <= _234;
    end
    assign _5564 = _2347 ? _3549 : _2342;
    assign _5560 = ~ _1865;
    assign _5561 = _2121 & _5560;
    assign _5562 = _5561 & _3523;
    assign _5566 = _5562 ? _1143 : _5564;
    assign _5517 = _277 == _3284;
    assign _5568 = _5517 ? _1143 : _5566;
    assign _5530 = _277 == _3302;
    assign _5528 = _277 == _3290;
    assign _5531 = _5528 | _5530;
    assign _5532 = _5531 | _2441;
    assign _5570 = _5532 ? _1143 : _5568;
    assign _235 = _5570;
    always @(posedge _339) begin
        if (_337)
            _2342 <= _1143;
        else
            _2342 <= _235;
    end
    assign _5572 = _2342 | _5571;
    assign _236 = _5572;
    assign _2122 = ~ _1865;
    assign _5580 = _275[0:0];
    assign _5581 = ~ _5580;
    assign _5576 = _1407[4:0];
    assign _5578 = _5576 == _2930;
    assign _5573 = _1407[5:5];
    assign _5575 = _5573 == _1143;
    assign _5579 = _5575 & _5578;
    assign _5582 = _5579 & _5581;
    assign _5583 = _5582 ? _1337 : _2120;
    assign _5584 = _3756 ? _5583 : _2120;
    assign _237 = _5584;
    always @(posedge _339) begin
        if (_337)
            _2120 <= _1359;
        else
            _2120 <= _237;
    end
    assign _2121 = _2120[7:7];
    assign _2123 = _2121 & _2122;
    assign _1892 = g_mode_0 == _1350;
    assign _2124 = _1892 & _2123;
    assign _2125 = _2124 & _236;
    assign _2126 = _1861 | _2125;
    assign _2128 = _2126 & _2127;
    assign _2137 = _2128 & _2136;
    assign _3517 = _2137 & _3516;
    assign _3523 = _3517 & _3522;
    assign _3527 = _3523 & _3526;
    assign _3544 = _3527 | _3543;
    assign _3509 = _3505 == _1351;
    assign _3507 = _3505 == _1350;
    assign _3510 = _3507 | _3509;
    assign _5585 = _2445 & _3510;
    assign _5586 = _5585 | _3544;
    assign _238 = _5586;
    assign _5588 = _238 & _5587;
    assign _5591 = _5588 ? _5590 : _4254;
    assign _239 = _5591;
    always @(posedge _339) begin
        if (_337)
            _4254 <= _2768;
        else
            _4254 <= _239;
    end
    always @* begin
        case (_4254)
        0:
            _4459 <= _4272;
        1:
            _4459 <= _4278;
        2:
            _4459 <= _4284;
        3:
            _4459 <= _4290;
        4:
            _4459 <= _4296;
        5:
            _4459 <= _4302;
        6:
            _4459 <= _4308;
        7:
            _4459 <= _4314;
        8:
            _4459 <= _4320;
        9:
            _4459 <= _4326;
        10:
            _4459 <= _4332;
        11:
            _4459 <= _4338;
        12:
            _4459 <= _4344;
        13:
            _4459 <= _4350;
        14:
            _4459 <= _4356;
        15:
            _4459 <= _4362;
        16:
            _4459 <= _4368;
        17:
            _4459 <= _4374;
        18:
            _4459 <= _4380;
        19:
            _4459 <= _4386;
        20:
            _4459 <= _4392;
        21:
            _4459 <= _4398;
        22:
            _4459 <= _4404;
        23:
            _4459 <= _4410;
        24:
            _4459 <= _4416;
        25:
            _4459 <= _4422;
        26:
            _4459 <= _4428;
        27:
            _4459 <= _4434;
        28:
            _4459 <= _4440;
        29:
            _4459 <= _4446;
        30:
            _4459 <= _4452;
        default:
            _4459 <= _4458;
        endcase
    end
    assign _4514 = ~ _1469;
    assign _4515 = _1728 & _4514;
    assign _4516 = _4515 ? _156 : _4459;
    assign _240 = _2368;
    assign _3536 = ~ _240;
    assign _3534 = ~ _1469;
    assign _3535 = _1728 & _3534;
    assign _3537 = _3535 ? _3536 : _658;
    assign _4518 = _3537 ? _1357 : _4516;
    assign _1855 = g_byte_0[7:1];
    assign _1856 = { _1853,
                     _1855 };
    assign _1835 = g_byte_0[6:0];
    assign _1854 = { _1835,
                     _1853 };
    assign _1857 = _1834 ? _1856 : _1854;
    assign _5596 = _1715 ? _1857 : _5595;
    assign _5597 = _1702 ? _5596 : _5595;
    assign _5598 = _1680 ? _5597 : _5595;
    assign _5599 = _3646 ? _5595 : _5598;
    assign _5592 = g_data_left_0 ? _4519 : g_byte_0;
    assign _5593 = _1679 ? g_byte_0 : _5592;
    assign _5594 = _1752 ? _5593 : g_byte_0;
    assign _5595 = _1744 ? _5594 : g_byte_0;
    assign _5600 = _1666 ? _5599 : _5595;
    assign _241 = _5600;
    always @(posedge _339) begin
        if (_337)
            g_byte_0 <= _1359;
        else
            g_byte_0 <= _241;
    end
    assign _4519 = _3532 ? _4518 : g_byte_0;
    assign _4520 = _4519[0:0];
    assign _4528 = { _4520,
                     _4521,
                     _4522,
                     _4523,
                     _4524,
                     _4525,
                     _4526,
                     _4527 };
    assign _1834 = _1468[5:5];
    assign _4529 = _1834 ? _4519 : _4528;
    assign _4530 = _4529[0:0];
    assign _5608 = g_bitpos_0 + _3284;
    assign _1711 = _1710[5:0];
    assign _1707 = g_cnt_0[5:0];
    assign _1712 = _1707 < _1711;
    assign _1713 = ~ _1712;
    assign _1703 = g_cnt_0[15:6];
    assign _1705 = _1703 == _1155;
    assign _1706 = ~ _1705;
    assign _1714 = _1706 | _1713;
    assign _1715 = _1702 & _1714;
    assign _5609 = _1715 ? _5608 : _5606;
    assign _5610 = _1702 ? _5609 : _5606;
    assign _5611 = _1680 ? _5610 : _5606;
    assign _5612 = _3646 ? _5606 : _5611;
    assign _5602 = g_bitpos_0 + _3284;
    assign _5603 = g_data_left_0 ? _5602 : g_bitpos_0;
    assign _5604 = _1679 ? g_bitpos_0 : _5603;
    assign _5605 = _1752 ? _5604 : g_bitpos_0;
    assign _5606 = _1744 ? _5605 : g_bitpos_0;
    assign _5613 = _1666 ? _5612 : _5606;
    assign _5615 = _3616 ? _1151 : _5613;
    assign _242 = _5615;
    always @(posedge _339) begin
        if (_337)
            g_bitpos_0 <= _1151;
        else
            g_bitpos_0 <= _242;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4538 <= _4530;
        1:
            _4538 <= _4531;
        2:
            _4538 <= _4532;
        3:
            _4538 <= _4533;
        4:
            _4538 <= _4534;
        5:
            _4538 <= _4535;
        6:
            _4538 <= _4536;
        default:
            _4538 <= _4537;
        endcase
    end
    assign _4036 = _1468[7:7];
    assign _5626 = _275[1:1];
    assign _5627 = ~ _5626;
    assign _5622 = _1407[4:0];
    assign _5624 = _5622 == _2840;
    assign _5619 = _1407[5:5];
    assign _5621 = _5619 == _3549;
    assign _5625 = _5621 & _5624;
    assign _5628 = _5625 & _5627;
    assign _5629 = _5628 ? _1337 : _5618;
    assign _5630 = _3756 ? _5629 : _5618;
    assign _243 = _5630;
    always @(posedge _339) begin
        if (_337)
            _5618 <= _1359;
        else
            _5618 <= _243;
    end
    assign _5641 = _275[1:1];
    assign _5642 = ~ _5641;
    assign _5637 = _1407[4:0];
    assign _5639 = _5637 == _2846;
    assign _5634 = _1407[5:5];
    assign _5636 = _5634 == _3549;
    assign _5640 = _5636 & _5639;
    assign _5643 = _5640 & _5642;
    assign _5644 = _5643 ? _1337 : _5633;
    assign _5645 = _3756 ? _5644 : _5633;
    assign _244 = _5645;
    always @(posedge _339) begin
        if (_337)
            _5633 <= _1359;
        else
            _5633 <= _244;
    end
    assign _5656 = _275[1:1];
    assign _5657 = ~ _5656;
    assign _5652 = _1407[4:0];
    assign _5654 = _5652 == _2852;
    assign _5649 = _1407[5:5];
    assign _5651 = _5649 == _3549;
    assign _5655 = _5651 & _5654;
    assign _5658 = _5655 & _5657;
    assign _5659 = _5658 ? _1337 : _5648;
    assign _5660 = _3756 ? _5659 : _5648;
    assign _245 = _5660;
    always @(posedge _339) begin
        if (_337)
            _5648 <= _1359;
        else
            _5648 <= _245;
    end
    assign _5671 = _275[1:1];
    assign _5672 = ~ _5671;
    assign _5667 = _1407[4:0];
    assign _5669 = _5667 == _2858;
    assign _5664 = _1407[5:5];
    assign _5666 = _5664 == _3549;
    assign _5670 = _5666 & _5669;
    assign _5673 = _5670 & _5672;
    assign _5674 = _5673 ? _1337 : _5663;
    assign _5675 = _3756 ? _5674 : _5663;
    assign _246 = _5675;
    always @(posedge _339) begin
        if (_337)
            _5663 <= _1359;
        else
            _5663 <= _246;
    end
    assign _5836 = { _5663,
                     _5648,
                     _5633,
                     _5618 };
    assign _5829 = g_crc_0[30:0];
    assign _5831 = { _5829,
                     _1143 };
    assign _5822 = g_crc_0[31:31];
    assign _5823 = _1853 ^ _5822;
    assign _5825 = _5823 ? _5802 : _1326;
    assign _5819 = g_crc_0[30:0];
    assign _5821 = { _5819,
                     _1143 };
    assign _5826 = _5821 ^ _5825;
    assign _5683 = _275[1:1];
    assign _5684 = ~ _5683;
    assign _5679 = _1407[4:0];
    assign _5681 = _5679 == _2900;
    assign _5676 = _1407[5:5];
    assign _5678 = _5676 == _3549;
    assign _5682 = _5678 & _5681;
    assign _5685 = _5682 & _5684;
    assign _5686 = _5685 ? _1337 : _4701;
    assign _5687 = _3756 ? _5686 : _4701;
    assign _247 = _5687;
    always @(posedge _339) begin
        if (_337)
            _4701 <= _1359;
        else
            _4701 <= _247;
    end
    assign _4702 = _4701[5:0];
    assign _5815 = g_cnt_0[5:0];
    assign _5816 = _5815 < _4702;
    assign _5817 = ~ _5816;
    assign _5810 = g_cnt_0[15:6];
    assign _5812 = _5810 == _1155;
    assign _5813 = ~ _5812;
    assign _5695 = _275[1:1];
    assign _5696 = ~ _5695;
    assign _5691 = _1407[4:0];
    assign _5693 = _5691 == _2810;
    assign _5688 = _1407[5:5];
    assign _5690 = _5688 == _3549;
    assign _5694 = _5690 & _5693;
    assign _5697 = _5694 & _5696;
    assign _5698 = _5697 ? _1337 : _1710;
    assign _5699 = _3756 ? _5698 : _1710;
    assign _248 = _5699;
    always @(posedge _339) begin
        if (_337)
            _1710 <= _1359;
        else
            _1710 <= _248;
    end
    assign _3942 = _1710[6:6];
    assign _5809 = ~ _3942;
    assign _5814 = _5809 | _5813;
    assign _5818 = _5814 | _5817;
    assign _5827 = _5818 ? _5826 : _5808;
    assign _1681 = _1666 & _1680;
    assign _1702 = _1681 & g_data_left_0;
    assign _5828 = _1702 ? _5827 : _5808;
    assign _5710 = _275[1:1];
    assign _5711 = ~ _5710;
    assign _5706 = _1407[4:0];
    assign _5708 = _5706 == _2804;
    assign _5703 = _1407[5:5];
    assign _5705 = _5703 == _3549;
    assign _5709 = _5705 & _5708;
    assign _5712 = _5709 & _5711;
    assign _5713 = _5712 ? _1337 : _5702;
    assign _5714 = _3756 ? _5713 : _5702;
    assign _249 = _5714;
    always @(posedge _339) begin
        if (_337)
            _5702 <= _1359;
        else
            _5702 <= _249;
    end
    assign _5729 = _5702[5:0];
    assign _5724 = g_left_0 - _4055;
    assign _5725 = _4031 ? _5724 : _5722;
    assign _5726 = _1680 ? _5725 : _5722;
    assign _5727 = _3646 ? _5722 : _5726;
    assign _5718 = g_left_0 - _4055;
    assign _5719 = g_data_left_0 ? g_left_0 : _5718;
    assign _5720 = _1679 ? g_left_0 : _5719;
    assign _5721 = _1752 ? _5720 : g_left_0;
    assign _5722 = _1744 ? _5721 : g_left_0;
    assign _5728 = _1666 ? _5727 : _5722;
    assign _5730 = _5716 ? _5729 : _5728;
    assign _5732 = _3616 ? _2690 : _5730;
    assign _250 = _5732;
    always @(posedge _339) begin
        if (_337)
            g_left_0 <= _2690;
        else
            g_left_0 <= _250;
    end
    assign _1750 = g_left_0 == _2690;
    assign _1751 = ~ _1750;
    assign _4029 = ~ g_data_left_0;
    assign _4028 = _1666 & _1680;
    assign _4030 = _4028 & _4029;
    assign _4031 = _4030 & _1751;
    assign _5832 = _4031 ? _5831 : _5828;
    assign _1680 = ~ _1679;
    assign _5833 = _1680 ? _5832 : _5808;
    assign _5834 = _3646 ? _5808 : _5833;
    assign _5743 = _275[1:1];
    assign _5744 = ~ _5743;
    assign _5739 = _1407[4:0];
    assign _5741 = _5739 == _2816;
    assign _5736 = _1407[5:5];
    assign _5738 = _5736 == _3549;
    assign _5742 = _5738 & _5741;
    assign _5745 = _5742 & _5744;
    assign _5746 = _5745 ? _1337 : _5735;
    assign _5747 = _3756 ? _5746 : _5735;
    assign _251 = _5747;
    always @(posedge _339) begin
        if (_337)
            _5735 <= _1359;
        else
            _5735 <= _251;
    end
    assign _5758 = _275[1:1];
    assign _5759 = ~ _5758;
    assign _5754 = _1407[4:0];
    assign _5756 = _5754 == _2822;
    assign _5751 = _1407[5:5];
    assign _5753 = _5751 == _3549;
    assign _5757 = _5753 & _5756;
    assign _5760 = _5757 & _5759;
    assign _5761 = _5760 ? _1337 : _5750;
    assign _5762 = _3756 ? _5761 : _5750;
    assign _252 = _5762;
    always @(posedge _339) begin
        if (_337)
            _5750 <= _1359;
        else
            _5750 <= _252;
    end
    assign _5773 = _275[1:1];
    assign _5774 = ~ _5773;
    assign _5769 = _1407[4:0];
    assign _5771 = _5769 == _2828;
    assign _5766 = _1407[5:5];
    assign _5768 = _5766 == _3549;
    assign _5772 = _5768 & _5771;
    assign _5775 = _5772 & _5774;
    assign _5776 = _5775 ? _1337 : _5765;
    assign _5777 = _3756 ? _5776 : _5765;
    assign _253 = _5777;
    always @(posedge _339) begin
        if (_337)
            _5765 <= _1359;
        else
            _5765 <= _253;
    end
    assign _5788 = _275[1:1];
    assign _5789 = ~ _5788;
    assign _5784 = _1407[4:0];
    assign _5786 = _5784 == _2834;
    assign _5781 = _1407[5:5];
    assign _5783 = _5781 == _3549;
    assign _5787 = _5783 & _5786;
    assign _5790 = _5787 & _5789;
    assign _5791 = _5790 ? _1337 : _5780;
    assign _5792 = _3756 ? _5791 : _5780;
    assign _254 = _5792;
    always @(posedge _339) begin
        if (_337)
            _5780 <= _1359;
        else
            _5780 <= _254;
    end
    assign _5802 = { _5780,
                     _5765,
                     _5750,
                     _5735 };
    assign _5799 = g_crc_0[31:31];
    assign _5800 = _4540 ^ _5799;
    assign _5803 = _5800 ? _5802 : _1326;
    assign _5796 = g_crc_0[30:0];
    assign _5798 = { _5796,
                     _1143 };
    assign _5804 = _5798 ^ _5803;
    assign _5793 = g_crc_0[30:0];
    assign _5795 = { _5793,
                     _1143 };
    assign _5805 = g_data_left_0 ? _5804 : _5795;
    assign _5806 = _1679 ? g_crc_0 : _5805;
    assign _5807 = _1752 ? _5806 : g_crc_0;
    assign _5808 = _1744 ? _5807 : g_crc_0;
    assign _5835 = _1666 ? _5834 : _5808;
    assign _5837 = _3616 ? _5836 : _5835;
    assign _5839 = _3385 ? _1326 : _5837;
    assign _255 = _5839;
    always @(posedge _339) begin
        if (_337)
            g_crc_0 <= _1326;
        else
            g_crc_0 <= _255;
    end
    assign _4035 = g_crc_0[31:31];
    assign _4037 = _4035 ^ _4036;
    assign _4539 = g_data_left_0 ? _4538 : _4037;
    assign _4540 = _1679 ? _3643 : _4539;
    assign _5840 = _1752 ? _4540 : g_last_0;
    assign _5841 = _1744 ? _5840 : g_last_0;
    assign _5843 = _1666 ? _5842 : _5841;
    assign _5845 = _3616 ? _3549 : _5843;
    assign _256 = _5845;
    always @(posedge _339) begin
        if (_337)
            g_last_0 <= vdd;
        else
            g_last_0 <= _256;
    end
    assign _3642 = ~ g_last_0;
    assign _3639 = _1670 == _1350;
    assign _3643 = _3639 ? _3642 : gnd;
    assign _5847 = _1497 == _1350;
    assign _5848 = _5847 ? _1487 : g_prev_0;
    assign _5849 = _1666 ? _5848 : g_prev_0;
    assign _5851 = _3616 ? _3549 : _5849;
    assign _257 = _5851;
    always @(posedge _339) begin
        if (_337)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _257;
    end
    assign _1852 = _1487 == g_prev_0;
    assign _5852 = _1593 ? _1487 : _1848;
    assign _5853 = _1666 ? _1848 : _5852;
    assign _258 = _5853;
    always @(posedge _339) begin
        if (_337)
            _1848 <= _1143;
        else
            _1848 <= _258;
    end
    assign _1844 = ~ _1593;
    assign _5855 = _1593 ? _3549 : _1842;
    assign _5857 = _1666 ? _1143 : _5855;
    assign _5859 = _3616 ? _1143 : _5857;
    assign _259 = _5859;
    always @(posedge _339) begin
        if (_337)
            _1842 <= _1143;
        else
            _1842 <= _259;
    end
    assign _1838 = ~ _1471;
    assign _1839 = _1499 & _1838;
    assign _1843 = _1839 & _1842;
    assign _1845 = _1843 & _1844;
    assign _1849 = _1845 ? _1848 : _1487;
    assign _1837 = _1497 == _1350;
    assign _1853 = _1837 ? _1852 : _1849;
    assign _3644 = _1853 == _3643;
    assign _3645 = ~ _3644;
    assign _3646 = _1679 & _3645;
    assign _5870 = _3646 ? _5865 : _5869;
    assign _5861 = g_cnt_0 + _6469;
    assign _5862 = g_data_left_0 ? _5861 : g_cnt_0;
    assign _5863 = _1679 ? g_cnt_0 : _5862;
    assign _5864 = _1752 ? _5863 : g_cnt_0;
    assign _5865 = _1744 ? _5864 : g_cnt_0;
    assign _5871 = _1666 ? _5870 : _5865;
    assign _5873 = _3616 ? _1250 : _5871;
    assign _260 = _5873;
    always @(posedge _339) begin
        if (_337)
            g_cnt_0 <= _1250;
        else
            g_cnt_0 <= _260;
    end
    assign g_data_left_0 = g_cnt_0 < _1700;
    assign _1745 = _1679 | g_data_left_0;
    assign _1752 = _1745 | _1751;
    assign _5890 = _1752 ? _5889 : g_run_0;
    assign _5891 = _1744 ? _5890 : g_run_0;
    assign _5909 = _1666 ? _5908 : _5891;
    assign _5911 = _3616 ? _1151 : _5909;
    assign _261 = _5911;
    always @(posedge _339) begin
        if (_337)
            g_run_0 <= _1151;
        else
            g_run_0 <= _261;
    end
    assign _1678 = g_run_0 == _1677;
    assign _5919 = _275[1:1];
    assign _5920 = ~ _5919;
    assign _5915 = _1407[4:0];
    assign _5917 = _5915 == _2798;
    assign _5912 = _1407[5:5];
    assign _5914 = _5912 == _3549;
    assign _5918 = _5914 & _5917;
    assign _5921 = _5918 & _5920;
    assign _5922 = _5921 ? _1337 : _1669;
    assign _5923 = _3756 ? _5922 : _1669;
    assign _262 = _5923;
    always @(posedge _339) begin
        if (_337)
            _1669 <= _1359;
        else
            _1669 <= _262;
    end
    assign _1670 = _1669[1:0];
    assign _1672 = _1670 == _2446;
    assign _1673 = ~ _1672;
    assign _1679 = _1673 & _1678;
    assign _3528 = ~ _1679;
    assign _3529 = _3528 & g_data_left_0;
    assign _3532 = _3529 & _3531;
    assign _1662 = ~ _1656;
    assign _1663 = _1659 & _1662;
    always @(posedge _339) begin
        if (_337)
            _1659 <= _1143;
        else
            _1659 <= _1656;
    end
    assign _1660 = ~ _1659;
    assign _1652 = _366[7:7];
    assign _1651 = _366[6:6];
    assign _1650 = _366[5:5];
    assign _1649 = _366[4:4];
    assign _1648 = _366[3:3];
    assign _1647 = _366[2:2];
    assign _1646 = _366[1:1];
    assign _1645 = _366[0:0];
    assign _1644 = _1474[2:0];
    always @* begin
        case (_1644)
        0:
            _1653 <= _1645;
        1:
            _1653 <= _1646;
        2:
            _1653 <= _1647;
        3:
            _1653 <= _1648;
        4:
            _1653 <= _1649;
        5:
            _1653 <= _1650;
        6:
            _1653 <= _1651;
        default:
            _1653 <= _1652;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1656 <= _1143;
        else
            _1656 <= _1653;
    end
    assign _1661 = _1656 & _1660;
    assign _1643 = _1468[2:2];
    assign _1664 = _1643 ? _1663 : _1661;
    assign _1740 = g_ph_0 == _1250;
    assign _1618 = _1593 & _1617;
    assign _1619 = _1618 & g_hoff_0;
    assign _1737 = ~ _1619;
    assign _1736 = ~ _1613;
    assign _1738 = _1736 & _1737;
    assign _1741 = _1738 & _1740;
    assign _1742 = _1502 ? vdd : _1741;
    assign _1743 = _1471 ? _1664 : _1742;
    assign _1734 = ~ _1469;
    assign _1733 = _1465 | _1732;
    assign _1735 = _1733 & _1734;
    assign _1744 = _1735 & _1743;
    assign _3533 = _1744 & _3532;
    assign _3539 = _3533 & _3538;
    assign _5924 = ~ _1469;
    assign _5925 = _1728 & _5924;
    assign _5926 = _5925 & _3539;
    assign _5930 = _5926 ? _1143 : _5928;
    assign _5455 = _277 == _3308;
    assign _5932 = _5455 ? _1143 : _5930;
    assign _5468 = _277 == _3302;
    assign _5466 = _277 == _3314;
    assign _5469 = _5466 | _5468;
    assign _5470 = _5469 | _2441;
    assign _5934 = _5470 ? _1143 : _5932;
    assign _263 = _5934;
    always @(posedge _339) begin
        if (_337)
            _2368 <= _1143;
        else
            _2368 <= _263;
    end
    assign _5936 = _2368 | _5935;
    assign _264 = _5936;
    assign _1729 = ~ _1469;
    assign _5944 = _275[1:1];
    assign _5945 = ~ _5944;
    assign _5940 = _1407[4:0];
    assign _5942 = _5940 == _2930;
    assign _5937 = _1407[5:5];
    assign _5939 = _5937 == _3549;
    assign _5943 = _5939 & _5942;
    assign _5946 = _5943 & _5945;
    assign _5947 = _5946 ? _1337 : _1727;
    assign _5948 = _3756 ? _5947 : _1727;
    assign _265 = _5948;
    always @(posedge _339) begin
        if (_337)
            _1727 <= _1359;
        else
            _1727 <= _265;
    end
    assign _1728 = _1727[7:7];
    assign _1730 = _1728 & _1729;
    assign _1731 = _1496 & _1730;
    assign _1732 = _1731 & _264;
    assign _4583 = _1496 & _1494;
    assign _4582 = _1465 | _700;
    assign _4584 = _4582 | _4583;
    assign _4585 = _4584 | _1732;
    assign _4587 = _4585 & _4586;
    assign _5959 = _4587 ? _5958 : g_ph_0;
    assign _5961 = _3616 ? _1250 : _5959;
    assign _266 = _5961;
    always @(posedge _339) begin
        if (_337)
            g_ph_0 <= _1250;
        else
            g_ph_0 <= _266;
    end
    assign _1614 = g_ph_0 < _1599;
    assign _1544 = _1536[7:7];
    assign _1543 = _1536[6:6];
    assign _1542 = _1536[5:5];
    assign _1541 = _1536[4:4];
    assign _1540 = _1536[3:3];
    assign _1539 = _1536[2:2];
    assign _1538 = _1536[1:1];
    assign _268 = pins_hn;
    always @(posedge _339) begin
        if (_337)
            _1536 <= _1359;
        else
            _1536 <= _268;
    end
    assign _1537 = _1536[0:0];
    always @* begin
        case (_1475)
        0:
            _1545 <= _1537;
        1:
            _1545 <= _1538;
        2:
            _1545 <= _1539;
        3:
            _1545 <= _1540;
        4:
            _1545 <= _1541;
        5:
            _1545 <= _1542;
        6:
            _1545 <= _1543;
        default:
            _1545 <= _1544;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1548 <= _1143;
        else
            _1548 <= _1545;
    end
    assign _1549 = _1548 == _1487;
    assign _1568 = ~ g_hoff_0;
    assign _1569 = _1568 & _1549;
    assign _1617 = _1569 ? _1616 : _1614;
    assign _1608 = _1573[17:0];
    assign _1606 = _1573[18:18];
    assign _1607 = ~ _1606;
    assign _1609 = { _1607,
                     _1608 };
    assign _1604 = _1601[17:0];
    assign _1595 = _1514[15:1];
    assign _1596 = { _1143,
                     _1595 };
    always @(posedge _339) begin
        if (_337)
            _1599 <= _1250;
        else
            _1599 <= _1596;
    end
    assign _1601 = { gnd,
                     _1599,
                     _1350 };
    assign _1602 = _1601[18:18];
    assign _1603 = ~ _1602;
    assign _1605 = { _1603,
                     _1604 };
    assign _1610 = _1605 < _1609;
    assign _5962 = _1610 | _1617;
    assign _5963 = _1593 & _5962;
    assign _5968 = _5963 ? _5967 : _5966;
    assign _5970 = _3616 ? _1143 : _5968;
    assign _269 = _5970;
    always @(posedge _339) begin
        if (_337)
            g_hoff_0 <= _1143;
        else
            g_hoff_0 <= _269;
    end
    assign _1551 = g_hoff_0 & _1550;
    assign _1567 = _1551 ? _1566 : _1565;
    assign _1573 = { _1567,
                     _1572,
                     vdd };
    assign _1574 = _1573[18:18];
    assign _1575 = ~ _1574;
    assign _1577 = { _1575,
                     _1576 };
    assign _1529 = _1526[17:0];
    assign _1522 = { _1151,
                     _1514 };
    assign _5978 = _275[1:1];
    assign _5979 = ~ _5978;
    assign _5974 = _1407[4:0];
    assign _5976 = _5974 == _2768;
    assign _5971 = _1407[5:5];
    assign _5973 = _5971 == _3549;
    assign _5977 = _5973 & _5976;
    assign _5980 = _5977 & _5979;
    assign _5981 = _5980 ? _1337 : _1513;
    assign _5982 = _3756 ? _5981 : _1513;
    assign _270 = _5982;
    always @(posedge _339) begin
        if (_337)
            _1513 <= _1359;
        else
            _1513 <= _270;
    end
    assign _5990 = _275[1:1];
    assign _5991 = ~ _5990;
    assign _5986 = _1407[4:0];
    assign _5988 = _5986 == _2774;
    assign _5983 = _1407[5:5];
    assign _5985 = _5983 == _3549;
    assign _5989 = _5985 & _5988;
    assign _5992 = _5989 & _5991;
    assign _5993 = _5992 ? _1337 : _1510;
    assign _5994 = _3756 ? _5993 : _1510;
    assign _271 = _5994;
    always @(posedge _339) begin
        if (_337)
            _1510 <= _1359;
        else
            _1510 <= _271;
    end
    assign _1514 = { _1510,
                     _1513 };
    assign _1515 = _1514[15:1];
    assign _1516 = { _1143,
                     _1515 };
    assign _1517 = { _1151,
                     _1516 };
    assign _1518 = _1517[16:0];
    assign _1520 = { _1518,
                     _2446 };
    assign _1523 = _1520 - _1522;
    always @(posedge _339) begin
        if (_337)
            _1526 <= _1585;
        else
            _1526 <= _1523;
    end
    assign _1527 = _1526[18:18];
    assign _1528 = ~ _1527;
    assign _1530 = { _1528,
                     _1529 };
    assign _1578 = _1530 < _1577;
    assign _1592 = _1578 & _1591;
    assign _700 = g_mode == _1409;
    assign _1504 = _1465 | _700;
    assign _1503 = _1494 & _1499;
    assign _1505 = _1503 & _1504;
    assign _1593 = _1505 & _1592;
    assign _1611 = _1593 & _1610;
    assign _1613 = _1611 & _1612;
    assign _1639 = _1613 ? _1638 : _1637;
    assign _1497 = _1468[4:3];
    assign _1499 = _1497 == _1351;
    assign _1500 = ~ _1499;
    assign _1501 = _1496 | _1500;
    assign _1493 = ~ _1471;
    always @(posedge _339) begin
        if (_337)
            _1490 <= _1143;
        else
            _1490 <= _1487;
    end
    assign _1483 = _366[7:7];
    assign _1482 = _366[6:6];
    assign _1481 = _366[5:5];
    assign _1480 = _366[4:4];
    assign _1479 = _366[3:3];
    assign _1478 = _366[2:2];
    assign _1477 = _366[1:1];
    assign _1476 = _366[0:0];
    assign _6002 = _275[1:1];
    assign _6003 = ~ _6002;
    assign _5998 = _1407[4:0];
    assign _6000 = _5998 == _2792;
    assign _5995 = _1407[5:5];
    assign _5997 = _5995 == _3549;
    assign _6001 = _5997 & _6000;
    assign _6004 = _6001 & _6003;
    assign _6005 = _6004 ? _1337 : _1474;
    assign _6006 = _3756 ? _6005 : _1474;
    assign _272 = _6006;
    always @(posedge _339) begin
        if (_337)
            _1474 <= _1359;
        else
            _1474 <= _272;
    end
    assign _1475 = _1474[5:3];
    always @* begin
        case (_1475)
        0:
            _1484 <= _1476;
        1:
            _1484 <= _1477;
        2:
            _1484 <= _1478;
        3:
            _1484 <= _1479;
        4:
            _1484 <= _1480;
        5:
            _1484 <= _1481;
        6:
            _1484 <= _1482;
        default:
            _1484 <= _1483;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1487 <= _1143;
        else
            _1487 <= _1484;
    end
    assign _1491 = _1487 ^ _1490;
    assign _1492 = _1469 & _1491;
    assign _1494 = _1492 & _1493;
    assign _1502 = _1494 & _1501;
    assign _1642 = _1502 ? _1641 : _1639;
    assign _1471 = _1468[1:1];
    assign _1665 = _1471 ? _1664 : _1642;
    assign _6014 = _275[1:1];
    assign _6015 = ~ _6014;
    assign _6010 = _1407[4:0];
    assign _6012 = _6010 == _2786;
    assign _6007 = _1407[5:5];
    assign _6009 = _6007 == _3549;
    assign _6013 = _6009 & _6012;
    assign _6016 = _6013 & _6015;
    assign _6017 = _6016 ? _1337 : _1468;
    assign _6018 = _3756 ? _6017 : _1468;
    assign _273 = _6018;
    always @(posedge _339) begin
        if (_337)
            _1468 <= _1359;
        else
            _1468 <= _273;
    end
    assign _1469 = _1468[0:0];
    assign _1465 = g_mode == _1351;
    assign _1470 = _1465 & _1469;
    assign _1666 = _1470 & _1665;
    assign _6080 = _1666 ? _6079 : _6028;
    assign _1723 = _277 == _3314;
    assign _6082 = _1723 ? _2446 : _6080;
    assign _5716 = _277 == _3320;
    assign _6089 = _5716 ? _6088 : _6082;
    assign _3616 = _277 == _3308;
    assign _6096 = _3616 ? _6095 : _6089;
    assign _3384 = _277 == _3302;
    assign _3385 = _3384 | _2441;
    assign _6098 = _3385 ? _2446 : _6096;
    assign _274 = _6098;
    always @(posedge _339) begin
        if (_337)
            g_mode <= _2446;
        else
            g_mode <= _274;
    end
    assign _1496 = g_mode == _1350;
    assign _2364 = _1496 | _1465;
    assign _6099 = { _2364,
                     _2338 };
    assign _275 = _6099;
    assign _6107 = _275[0:0];
    assign _6108 = ~ _6107;
    assign _6103 = _1407[4:0];
    assign _6105 = _6103 == _2786;
    assign _6100 = _1407[5:5];
    assign _6102 = _6100 == _1143;
    assign _6106 = _6102 & _6105;
    assign _6109 = _6106 & _6108;
    assign _6110 = _6109 ? _1337 : _1864;
    assign _3755 = _1321 == _3314;
    assign _3756 = _1320 & _3755;
    assign _6111 = _3756 ? _6110 : _1864;
    assign _276 = _6111;
    always @(posedge _339) begin
        if (_337)
            _1864 <= _1359;
        else
            _1864 <= _276;
    end
    assign _1865 = _1864[0:0];
    assign _3578 = ~ _1865;
    assign _3579 = _1861 & _3578;
    assign _3581 = _3579 & _3580;
    assign _3583 = _3581 & _3582;
    assign _3587 = _3583 & _3586;
    assign _3588 = _3587 & _2058;
    assign _3591 = _3588 & _3590;
    assign _6125 = _3591 ? _2446 : _6123;
    assign _6177 = _2059 ? _6176 : _6125;
    assign _2116 = _277 == _3290;
    assign _6179 = _2116 ? _2446 : _6177;
    assign _5005 = _277 == _3296;
    assign _6186 = _5005 ? _6185 : _6179;
    assign _3577 = _277 == _3284;
    assign _6193 = _3577 ? _6192 : _6186;
    assign _2482 = _788[90:88];
    assign _2481 = _782[90:88];
    assign _2480 = _776[90:88];
    assign _2479 = _362[90:88];
    always @* begin
        case (f_winner)
        0:
            _2483 <= _2479;
        1:
            _2483 <= _2480;
        2:
            _2483 <= _2481;
        default:
            _2483 <= _2482;
        endcase
    end
    assign _2475 = _788[87:87];
    assign _2474 = _782[87:87];
    assign _2473 = _776[87:87];
    assign _2472 = _362[87:87];
    always @* begin
        case (f_winner)
        0:
            _2476 <= _2472;
        1:
            _2476 <= _2473;
        2:
            _2476 <= _2474;
        default:
            _2476 <= _2475;
        endcase
    end
    assign _6112 = ~ _2476;
    assign _6113 = _1267 & _6112;
    assign _6115 = _6113 ? _2483 : _1151;
    assign _277 = _6115;
    assign _3342 = _277 == _3302;
    assign _3343 = _3342 | _2441;
    assign _6195 = _3343 ? _2446 : _6193;
    assign _278 = _6195;
    always @(posedge _339) begin
        if (_337)
            g_mode_0 <= _2446;
        else
            g_mode_0 <= _278;
    end
    assign _1861 = g_mode_0 == _1351;
    assign _1866 = _1861 & _1865;
    assign _2059 = _1866 & _2058;
    assign _2074 = _2059 & _2073;
    assign _2095 = _2074 & g_data_left;
    assign _2108 = _2095 & _2107;
    assign _2114 = _2108 & _2113;
    assign _2163 = _2114 | _2162;
    assign _3335 = _2163 & _3334;
    assign _4227 = _3335 | _3378;
    assign _6198 = _1337[5:0];
    assign _6197 = _3473 == _2316;
    assign _6199 = _6197 ? _6198 : _1270;
    assign _6200 = _3471 ? _6199 : _1270;
    assign _279 = _6200;
    always @(posedge _339) begin
        if (_337)
            _1270 <= _2690;
        else
            _1270 <= _279;
    end
    assign _3336 = _1270[3:3];
    assign _4228 = _3336 & _4227;
    assign _280 = _4228;
    assign _4263 = _280 | _4262;
    assign _4265 = _4263 & _4264;
    assign _6201 = _4265 ^ _5588;
    assign _6207 = _6201 ? _6206 : _281;
    always @(posedge _339) begin
        if (_337)
            _6210 <= _2690;
        else
            _6210 <= _6207;
    end
    assign _281 = _6210;
    assign _658 = _281 == _2690;
    assign _6212 = _658 ? _1357 : _4459;
    assign _3504 = _771[28:27];
    assign _3502 = _788[95:94];
    assign _3501 = _782[95:94];
    assign _3500 = _776[95:94];
    assign _3499 = _362[95:94];
    always @* begin
        case (f_winner)
        0:
            _3503 <= _3499;
        1:
            _3503 <= _3500;
        2:
            _3503 <= _3501;
        default:
            _3503 <= _3502;
        endcase
    end
    assign _3505 = _2444 ? _3504 : _3503;
    always @* begin
        case (_3505)
        0:
            _6224 <= _651;
        1:
            _6224 <= _6212;
        2:
            _6224 <= _6221;
        default:
            _6224 <= _6223;
        endcase
    end
    assign _6225 = _2445 ? _6224 : _651;
    assign _282 = _6225;
    always @(posedge _339) begin
        if (_337)
            _651 <= _1359;
        else
            _651 <= _282;
    end
    assign _652 = _651[0:0];
    assign _6236 = 8'b00001000;
    assign _6235 = 8'b00000111;
    assign _6234 = _646 - _3364;
    assign _6231 = _771[30:29];
    assign _788 = _361[511:400];
    assign _6229 = _788[99:98];
    assign _782 = _361[399:288];
    assign _6228 = _782[99:98];
    assign _6227 = _776[99:98];
    assign _6226 = _362[99:98];
    always @* begin
        case (f_winner)
        0:
            _6230 <= _6226;
        1:
            _6230 <= _6227;
        2:
            _6230 <= _6228;
        default:
            _6230 <= _6229;
        endcase
    end
    assign _6232 = _2444 ? _6231 : _6230;
    always @* begin
        case (_6232)
        0:
            _6237 <= _646;
        1:
            _6237 <= _6234;
        2:
            _6237 <= _6235;
        default:
            _6237 <= _6236;
        endcase
    end
    assign _6238 = _2445 ? _6237 : _646;
    assign _283 = _6238;
    always @(posedge _339) begin
        if (_337)
            _646 <= _1359;
        else
            _646 <= _283;
    end
    assign _648 = _646 == _1359;
    assign _893 = _776[61:58];
    always @* begin
        case (_893)
        0:
            _894 <= vdd;
        1:
            _894 <= _648;
        2:
            _894 <= _652;
        3:
            _894 <= _656;
        4:
            _894 <= _658;
        5:
            _894 <= _660;
        6:
            _894 <= f_flag6;
        7:
            _894 <= _681;
        8:
            _894 <= _686;
        9:
            _894 <= _689;
        10:
            _894 <= _692;
        11:
            _894 <= _695;
        12:
            _894 <= _700;
        13:
            _894 <= _703;
        14:
            _894 <= _706;
        default:
            _894 <= _709;
        endcase
    end
    assign _896 = _894 ^ _895;
    assign _888 = _776[57:42];
    assign _890 = _888 == _1140;
    assign _879 = _825[57:42];
    assign _880 = { gnd,
                    _879 };
    assign _881 = _880 + _868;
    always @(posedge _339) begin
        if (_337)
            _884 <= _1210;
        else
            _884 <= _881;
    end
    assign _885 = _884 < _824;
    assign _886 = ~ _885;
    assign _875 = _776[41:26];
    assign _877 = _875 == _1250;
    assign _606 = _602 + _3284;
    assign _6253 = _602 + _3284;
    assign _6249 = _602 == _3320;
    assign _6250 = ~ _6249;
    assign _6247 = _382[0:0];
    assign _6251 = _6247 & _6250;
    assign _6254 = _6251 ? _6253 : _602;
    assign _6244 = _382[0:0];
    assign _6245 = ~ _6244;
    assign _6243 = f_chg_now[0:0];
    assign _6246 = _6243 & _6245;
    assign _6256 = _6246 ? _3284 : _6254;
    assign _6240 = _346 == _1351;
    assign _6242 = _6240 ? _1151 : _602;
    assign _6239 = _346 == _1350;
    assign _6257 = _6239 ? _6256 : _6242;
    assign _284 = _6257;
    always @(posedge _339) begin
        if (_337)
            _602 <= _1151;
        else
            _602 <= _284;
    end
    assign _604 = _602 == _3320;
    assign _607 = _604 ? _602 : _606;
    assign _597 = _382[0:0];
    assign _598 = ~ _597;
    assign _596 = f_chg_now[0:0];
    assign _599 = _596 & _598;
    assign _609 = _599 ? _3284 : _607;
    assign _593 = f_changed_all[0:0];
    assign _594 = f_in_fetch & _593;
    assign _610 = _594 ? _609 : _1151;
    assign _859 = _829[0:0];
    assign _861 = _859 ? _610 : _1151;
    assign _585 = _581 + _3284;
    assign _6272 = _581 + _3284;
    assign _6268 = _581 == _3320;
    assign _6269 = ~ _6268;
    assign _6266 = _382[1:1];
    assign _6270 = _6266 & _6269;
    assign _6273 = _6270 ? _6272 : _581;
    assign _6263 = _382[1:1];
    assign _6264 = ~ _6263;
    assign _6262 = f_chg_now[1:1];
    assign _6265 = _6262 & _6264;
    assign _6275 = _6265 ? _3284 : _6273;
    assign _6259 = _346 == _1351;
    assign _6261 = _6259 ? _1151 : _581;
    assign _6258 = _346 == _1350;
    assign _6276 = _6258 ? _6275 : _6261;
    assign _285 = _6276;
    always @(posedge _339) begin
        if (_337)
            _581 <= _1151;
        else
            _581 <= _285;
    end
    assign _583 = _581 == _3320;
    assign _586 = _583 ? _581 : _585;
    assign _576 = _382[1:1];
    assign _577 = ~ _576;
    assign _575 = f_chg_now[1:1];
    assign _578 = _575 & _577;
    assign _588 = _578 ? _3284 : _586;
    assign _572 = f_changed_all[1:1];
    assign _573 = f_in_fetch & _572;
    assign _589 = _573 ? _588 : _1151;
    assign _856 = _829[1:1];
    assign _858 = _856 ? _589 : _1151;
    assign _862 = _858 < _861;
    assign _863 = _862 ? _861 : _858;
    assign _562 = _558 + _3284;
    assign _6291 = _558 + _3284;
    assign _6287 = _558 == _3320;
    assign _6288 = ~ _6287;
    assign _6285 = _382[2:2];
    assign _6289 = _6285 & _6288;
    assign _6292 = _6289 ? _6291 : _558;
    assign _6282 = _382[2:2];
    assign _6283 = ~ _6282;
    assign _6281 = f_chg_now[2:2];
    assign _6284 = _6281 & _6283;
    assign _6294 = _6284 ? _3284 : _6292;
    assign _6278 = _346 == _1351;
    assign _6280 = _6278 ? _1151 : _558;
    assign _6277 = _346 == _1350;
    assign _6295 = _6277 ? _6294 : _6280;
    assign _286 = _6295;
    always @(posedge _339) begin
        if (_337)
            _558 <= _1151;
        else
            _558 <= _286;
    end
    assign _560 = _558 == _3320;
    assign _563 = _560 ? _558 : _562;
    assign _553 = _382[2:2];
    assign _554 = ~ _553;
    assign _552 = f_chg_now[2:2];
    assign _555 = _552 & _554;
    assign _565 = _555 ? _3284 : _563;
    assign _549 = f_changed_all[2:2];
    assign _550 = f_in_fetch & _549;
    assign _566 = _550 ? _565 : _1151;
    assign _851 = _829[2:2];
    assign _853 = _851 ? _566 : _1151;
    assign _541 = _537 + _3284;
    assign _6310 = _537 + _3284;
    assign _6306 = _537 == _3320;
    assign _6307 = ~ _6306;
    assign _6304 = _382[3:3];
    assign _6308 = _6304 & _6307;
    assign _6311 = _6308 ? _6310 : _537;
    assign _6301 = _382[3:3];
    assign _6302 = ~ _6301;
    assign _6300 = f_chg_now[3:3];
    assign _6303 = _6300 & _6302;
    assign _6313 = _6303 ? _3284 : _6311;
    assign _6297 = _346 == _1351;
    assign _6299 = _6297 ? _1151 : _537;
    assign _6296 = _346 == _1350;
    assign _6314 = _6296 ? _6313 : _6299;
    assign _287 = _6314;
    always @(posedge _339) begin
        if (_337)
            _537 <= _1151;
        else
            _537 <= _287;
    end
    assign _539 = _537 == _3320;
    assign _542 = _539 ? _537 : _541;
    assign _532 = _382[3:3];
    assign _533 = ~ _532;
    assign _531 = f_chg_now[3:3];
    assign _534 = _531 & _533;
    assign _544 = _534 ? _3284 : _542;
    assign _528 = f_changed_all[3:3];
    assign _529 = f_in_fetch & _528;
    assign _545 = _529 ? _544 : _1151;
    assign _848 = _829[3:3];
    assign _850 = _848 ? _545 : _1151;
    assign _854 = _850 < _853;
    assign _855 = _854 ? _853 : _850;
    assign _864 = _855 < _863;
    assign _865 = _864 ? _863 : _855;
    assign _516 = _512 + _3284;
    assign _6329 = _512 + _3284;
    assign _6325 = _512 == _3320;
    assign _6326 = ~ _6325;
    assign _6323 = _382[4:4];
    assign _6327 = _6323 & _6326;
    assign _6330 = _6327 ? _6329 : _512;
    assign _6320 = _382[4:4];
    assign _6321 = ~ _6320;
    assign _6319 = f_chg_now[4:4];
    assign _6322 = _6319 & _6321;
    assign _6332 = _6322 ? _3284 : _6330;
    assign _6316 = _346 == _1351;
    assign _6318 = _6316 ? _1151 : _512;
    assign _6315 = _346 == _1350;
    assign _6333 = _6315 ? _6332 : _6318;
    assign _288 = _6333;
    always @(posedge _339) begin
        if (_337)
            _512 <= _1151;
        else
            _512 <= _288;
    end
    assign _514 = _512 == _3320;
    assign _517 = _514 ? _512 : _516;
    assign _507 = _382[4:4];
    assign _508 = ~ _507;
    assign _506 = f_chg_now[4:4];
    assign _509 = _506 & _508;
    assign _519 = _509 ? _3284 : _517;
    assign _503 = f_changed_all[4:4];
    assign _504 = f_in_fetch & _503;
    assign _520 = _504 ? _519 : _1151;
    assign _841 = _829[4:4];
    assign _843 = _841 ? _520 : _1151;
    assign _495 = _491 + _3284;
    assign _6348 = _491 + _3284;
    assign _6344 = _491 == _3320;
    assign _6345 = ~ _6344;
    assign _6342 = _382[5:5];
    assign _6346 = _6342 & _6345;
    assign _6349 = _6346 ? _6348 : _491;
    assign _6339 = _382[5:5];
    assign _6340 = ~ _6339;
    assign _6338 = f_chg_now[5:5];
    assign _6341 = _6338 & _6340;
    assign _6351 = _6341 ? _3284 : _6349;
    assign _6335 = _346 == _1351;
    assign _6337 = _6335 ? _1151 : _491;
    assign _6334 = _346 == _1350;
    assign _6352 = _6334 ? _6351 : _6337;
    assign _289 = _6352;
    always @(posedge _339) begin
        if (_337)
            _491 <= _1151;
        else
            _491 <= _289;
    end
    assign _493 = _491 == _3320;
    assign _496 = _493 ? _491 : _495;
    assign _486 = _382[5:5];
    assign _487 = ~ _486;
    assign _485 = f_chg_now[5:5];
    assign _488 = _485 & _487;
    assign _498 = _488 ? _3284 : _496;
    assign _482 = f_changed_all[5:5];
    assign _483 = f_in_fetch & _482;
    assign _499 = _483 ? _498 : _1151;
    assign _838 = _829[5:5];
    assign _840 = _838 ? _499 : _1151;
    assign _844 = _840 < _843;
    assign _845 = _844 ? _843 : _840;
    assign _472 = _468 + _3284;
    assign _6367 = _468 + _3284;
    assign _6363 = _468 == _3320;
    assign _6364 = ~ _6363;
    assign _6361 = _382[6:6];
    assign _6365 = _6361 & _6364;
    assign _6368 = _6365 ? _6367 : _468;
    assign _6358 = _382[6:6];
    assign _6359 = ~ _6358;
    assign _6357 = f_chg_now[6:6];
    assign _6360 = _6357 & _6359;
    assign _6370 = _6360 ? _3284 : _6368;
    assign _6354 = _346 == _1351;
    assign _6356 = _6354 ? _1151 : _468;
    assign _6353 = _346 == _1350;
    assign _6371 = _6353 ? _6370 : _6356;
    assign _290 = _6371;
    always @(posedge _339) begin
        if (_337)
            _468 <= _1151;
        else
            _468 <= _290;
    end
    assign _470 = _468 == _3320;
    assign _473 = _470 ? _468 : _472;
    assign _463 = _382[6:6];
    assign _464 = ~ _463;
    assign _462 = f_chg_now[6:6];
    assign _465 = _462 & _464;
    assign _475 = _465 ? _3284 : _473;
    assign _459 = f_changed_all[6:6];
    assign _460 = f_in_fetch & _459;
    assign _476 = _460 ? _475 : _1151;
    assign _833 = _829[6:6];
    assign _835 = _833 ? _476 : _1151;
    assign _451 = _447 + _3284;
    assign _6386 = _447 + _3284;
    assign _6382 = _447 == _3320;
    assign _6383 = ~ _6382;
    assign _6380 = _382[7:7];
    assign _6384 = _6380 & _6383;
    assign _6387 = _6384 ? _6386 : _447;
    assign _6377 = _382[7:7];
    assign _6378 = ~ _6377;
    assign _6376 = f_chg_now[7:7];
    assign _6379 = _6376 & _6378;
    assign _6389 = _6379 ? _3284 : _6387;
    assign _6373 = _346 == _1351;
    assign _6375 = _6373 ? _1151 : _447;
    assign _6372 = _346 == _1350;
    assign _6390 = _6372 ? _6389 : _6375;
    assign _291 = _6390;
    always @(posedge _339) begin
        if (_337)
            _447 <= _1151;
        else
            _447 <= _291;
    end
    assign _449 = _447 == _3320;
    assign _452 = _449 ? _447 : _451;
    assign _442 = _382[7:7];
    assign _443 = ~ _442;
    assign _441 = f_chg_now[7:7];
    assign _444 = _441 & _443;
    assign _454 = _444 ? _3284 : _452;
    assign _438 = f_changed_all[7:7];
    assign _439 = f_in_fetch & _438;
    assign _455 = _439 ? _454 : _1151;
    assign _829 = _825[23:16];
    assign _830 = _829[7:7];
    assign _832 = _830 ? _455 : _1151;
    assign _836 = _832 < _835;
    assign _837 = _836 ? _835 : _832;
    assign _846 = _837 < _845;
    assign _847 = _846 ? _845 : _837;
    assign _866 = _847 < _865;
    assign _867 = _866 ? _865 : _847;
    assign _868 = { _1194,
                    _867 };
    assign _6393 = f_beat == _3284;
    assign _6394 = _6393 ? _312 : _360;
    assign _6391 = _346 == _1350;
    assign _6395 = _6391 ? _6394 : _360;
    assign _292 = _6395;
    always @(posedge _339) begin
        if (_337)
            _360 <= _1425;
        else
            _360 <= _292;
    end
    assign _427 = f_beat == _3284;
    assign _428 = f_in_fetch & _427;
    assign _429 = _428 ? _312 : _360;
    assign _6398 = f_beat == _3290;
    assign _6399 = _6398 ? _312 : _357;
    assign _6396 = _346 == _1350;
    assign _6400 = _6396 ? _6399 : _357;
    assign _293 = _6400;
    always @(posedge _339) begin
        if (_337)
            _357 <= _1425;
        else
            _357 <= _293;
    end
    assign _423 = f_beat == _3290;
    assign _424 = f_in_fetch & _423;
    assign _425 = _424 ? _312 : _357;
    assign _6403 = f_beat == _3296;
    assign _6404 = _6403 ? _312 : _354;
    assign _6401 = _346 == _1350;
    assign _6405 = _6401 ? _6404 : _354;
    assign _294 = _6405;
    always @(posedge _339) begin
        if (_337)
            _354 <= _1425;
        else
            _354 <= _294;
    end
    assign _419 = f_beat == _3296;
    assign _420 = f_in_fetch & _419;
    assign _421 = _420 ? _312 : _354;
    assign _415 = f_beat == _3302;
    assign _416 = f_in_fetch & _415;
    assign _417 = _416 ? _312 : _351;
    assign _430 = { _417,
                    _421,
                    _425,
                    _429 };
    assign _825 = _430[287:176];
    assign _826 = _825[41:26];
    assign _827 = { gnd,
                    _826 };
    assign _869 = _827 + _868;
    always @(posedge _339) begin
        if (_337)
            _872 <= _1210;
        else
            _872 <= _869;
    end
    assign _824 = { gnd,
                    _821 };
    assign _873 = _824 < _872;
    assign _874 = ~ _873;
    assign _878 = _874 | _877;
    assign _887 = _878 & _886;
    assign _6433 = _403 + _6469;
    assign _6429 = _403 == _1140;
    assign _6430 = ~ _6429;
    assign _6431 = _6427 & _6430;
    assign _6434 = _6431 ? _6433 : _403;
    assign _6413 = _6412[2:2];
    assign _6414 = _2445 & _6413;
    assign _6436 = _6414 ? _1250 : _6434;
    assign _6438 = _2438 ? _1250 : _6436;
    assign _295 = _6438;
    always @(posedge _339) begin
        if (_337)
            _403 <= _1250;
        else
            _403 <= _295;
    end
    assign _6450 = _400 + _6469;
    assign _6446 = _400 == _1140;
    assign _6447 = ~ _6446;
    assign _6425 = 9'b111111111;
    assign _6426 = _6418 == _6425;
    assign _6423 = 6'b111111;
    assign _6422 = _6418[5:0];
    assign _6424 = _6422 == _6423;
    assign _6417 = 9'b000000000;
    assign _6439 = 9'b000000001;
    assign _6440 = _6418 + _6439;
    assign _6442 = _2438 ? _6417 : _6440;
    assign _296 = _6442;
    always @(posedge _339) begin
        if (_337)
            _6418 <= _6417;
        else
            _6418 <= _296;
    end
    assign _6419 = _6418[2:0];
    assign _6421 = _6419 == _3320;
    assign _6415 = _771[63:62];
    always @* begin
        case (_6415)
        0:
            _6427 <= vdd;
        1:
            _6427 <= _6421;
        2:
            _6427 <= _6424;
        default:
            _6427 <= _6426;
        endcase
    end
    assign _6448 = _6427 & _6447;
    assign _6451 = _6448 ? _6450 : _400;
    assign _6443 = _6412[1:1];
    assign _6444 = _2445 & _6443;
    assign _6453 = _6444 ? _1250 : _6451;
    assign _6455 = _2438 ? _1250 : _6453;
    assign _297 = _6455;
    always @(posedge _339) begin
        if (_337)
            _400 <= _1250;
        else
            _400 <= _297;
    end
    assign _820 = _776[25:24];
    always @* begin
        case (_820)
        0:
            _821 <= _397;
        1:
            _821 <= _400;
        2:
            _821 <= _403;
        default:
            _821 <= _403;
        endcase
    end
    assign _823 = _821 == _1140;
    assign _891 = _823 ? _890 : _887;
    always @(posedge _339) begin
        if (_337)
            _385 <= _1359;
        else
            _385 <= _369;
    end
    assign f_chg_now = _369 ^ _385;
    assign _6457 = _346 == _1351;
    assign _6459 = _6457 ? _1359 : _382;
    assign _6456 = _346 == _1350;
    assign _6460 = _6456 ? f_changed_all : _6459;
    assign _6462 = _2438 ? _1359 : _6460;
    assign _298 = _6462;
    always @(posedge _339) begin
        if (_337)
            _382 <= _1359;
        else
            _382 <= _298;
    end
    assign f_changed_all = _382 | f_chg_now;
    assign _814 = f_changed_all & f_chgmask1;
    assign _816 = _814 == _1359;
    assign _817 = ~ _816;
    assign f_chgmask1 = _776[23:16];
    assign _813 = f_chgmask1 == _1359;
    assign _818 = _813 | _817;
    assign _807 = _776[7:0];
    assign _805 = _776[15:8];
    assign _300 = pins_in;
    always @(posedge _339) begin
        if (_337)
            _366 <= _1359;
        else
            _366 <= _300;
    end
    always @(posedge _339) begin
        if (_337)
            _369 <= _1359;
        else
            _369 <= _366;
    end
    assign _806 = _369 ^ _805;
    assign _808 = _806 & _807;
    assign _810 = _808 == _1359;
    assign _776 = _361[287:176];
    assign f_valid1 = _776[111:111];
    assign _811 = f_valid1 & _810;
    assign _819 = _811 & _818;
    assign _892 = _819 & _891;
    assign _897 = _892 & _896;
    assign _936 = _897 & _935;
    assign _937 = f_in_eval & _936;
    assign _941 = _937 & _940;
    assign f_fire1 = _941 & _803;
    assign _1085 = f_fire1 ? _1350 : _1083;
    assign f_winner = f_fire0 ? _2446 : _1085;
    always @* begin
        case (f_winner)
        0:
            _6410 <= _6406;
        1:
            _6410 <= _6407;
        2:
            _6410 <= _6408;
        default:
            _6410 <= _6409;
        endcase
    end
    assign _6412 = _2444 ? _6411 : _6410;
    assign _6463 = _6412[0:0];
    assign _2443 = f_beat == _3302;
    assign f_in_fetch = _346 == _1350;
    assign _2444 = f_in_fetch & _2443;
    assign _2445 = _2444 | _1267;
    assign _6464 = _2445 & _6463;
    assign _6473 = _6464 ? _1250 : _6471;
    assign _6475 = _2438 ? _1250 : _6473;
    assign _301 = _6475;
    always @(posedge _339) begin
        if (_337)
            _397 <= _1250;
        else
            _397 <= _301;
    end
    assign _2654 = _771[33:32];
    always @* begin
        case (_2654)
        0:
            _2655 <= _397;
        1:
            _2655 <= _400;
        2:
            _2655 <= _403;
        default:
            _2655 <= _403;
        endcase
    end
    assign _2653 = _771[49:34];
    assign _2656 = _2653 < _2655;
    assign _771 = _361[63:0];
    assign _2651 = _771[31:31];
    assign _2649 = ~ _1267;
    assign _2650 = f_in_eval & _2649;
    assign _2652 = _2650 & _2651;
    assign _2657 = _2652 & _2656;
    assign _2662 = _2657 & _2661;
    assign _2684 = _2662 | f_unexp_now;
    assign f_viol_now = _2684 | f_amb_now;
    assign _6481 = f_viol_now ? _6480 : f_beat;
    assign _6484 = _1267 ? _6483 : _6481;
    assign _6477 = _346 == _1351;
    assign _6485 = _6477 ? _6484 : f_beat;
    assign _6476 = _346 == _1350;
    assign _6488 = _6476 ? _6487 : _6485;
    assign _6490 = _2438 ? _1151 : _6488;
    assign _302 = _6490;
    always @(posedge _339) begin
        if (_337)
            f_beat <= _1151;
        else
            f_beat <= _302;
    end
    assign _6493 = f_beat == _3302;
    assign _6494 = _6493 ? _312 : _351;
    assign _6491 = _346 == _1350;
    assign _6495 = _6491 ? _6494 : _351;
    assign _303 = _6495;
    always @(posedge _339) begin
        if (_337)
            _351 <= _1425;
        else
            _351 <= _303;
    end
    assign _361 = { _351,
                    _354,
                    _357,
                    _360 };
    assign _362 = _361[175:64];
    assign f_valid0 = _362[111:111];
    assign _376 = f_valid0 & _375;
    assign _393 = _376 & _392;
    assign _642 = _393 & _641;
    assign _713 = _642 & _712;
    assign _760 = _713 & _759;
    assign f_in_eval = _346 == _1351;
    assign _761 = f_in_eval & _760;
    assign _770 = _761 & _769;
    assign f_fire0 = _770 & _803;
    assign _1171 = f_fire0 | f_fire1;
    assign _1172 = _1171 | f_fire2;
    assign _1267 = _1172 | f_fire3;
    assign _6759 = _1267 ? _6758 : _6756;
    assign _6744 = _346 == _1409;
    assign _6746 = _6744 ? _2446 : _346;
    assign _6742 = _346 == _1351;
    assign _6760 = _6742 ? _6759 : _6746;
    assign _6741 = _346 == _1350;
    assign _6763 = _6741 ? _6762 : _6760;
    assign _6498 = _1337[1:1];
    assign _6497 = _3473 == _2321;
    assign _6499 = _6497 ? _6498 : _1143;
    assign _6500 = _3471 ? _6499 : _1143;
    assign _304 = _6500;
    always @(posedge _339) begin
        if (_337)
            _2441 <= _1143;
        else
            _2441 <= _304;
    end
    assign _6765 = _2441 ? _2446 : _6763;
    assign _6503 = _1337[5:0];
    assign _6502 = _3473 == _2306;
    assign _6504 = _6502 ? _6503 : _2434;
    assign _6505 = _3471 ? _6504 : _2434;
    assign _305 = _6505;
    always @(posedge _339) begin
        if (_337)
            _2434 <= _2690;
        else
            _2434 <= _305;
    end
    assign _2435 = { gnd,
                     _2434 };
    assign _2436 = _2435 < _1449;
    assign _6508 = _1337[5:0];
    assign _6507 = _3473 == _2311;
    assign _6509 = _6507 ? _6508 : _2429;
    assign _6510 = _3471 ? _6509 : _2429;
    assign _306 = _6510;
    always @(posedge _339) begin
        if (_337)
            _2429 <= _2690;
        else
            _2429 <= _306;
    end
    assign gnd = 1'b0;
    assign _2430 = { gnd,
                     _2429 };
    assign _2431 = _2430 < _1449;
    assign _2437 = _2431 & _2436;
    assign _6517 = _6516 ? _1337 : _6513;
    assign _6518 = _3560 ? _6517 : _6513;
    assign _307 = _6518;
    always @(posedge _339) begin
        if (_337)
            _6513 <= _1359;
        else
            _6513 <= _307;
    end
    assign _6525 = _6524 ? _1337 : _6521;
    assign _6526 = _3560 ? _6525 : _6521;
    assign _308 = _6526;
    always @(posedge _339) begin
        if (_337)
            _6521 <= _1359;
        else
            _6521 <= _308;
    end
    assign _6533 = _6532 ? _1337 : _6529;
    assign _6534 = _3560 ? _6533 : _6529;
    assign _309 = _6534;
    always @(posedge _339) begin
        if (_337)
            _6529 <= _1359;
        else
            _6529 <= _309;
    end
    assign _6541 = _6540 ? _1337 : _6537;
    assign _6542 = _3560 ? _6541 : _6537;
    assign _310 = _6542;
    always @(posedge _339) begin
        if (_337)
            _6537 <= _1359;
        else
            _6537 <= _310;
    end
    assign _6730 = { _6537,
                     _6529,
                     _6521,
                     _6513 };
    assign _6728 = 32'b11111111111111111111111111111111;
    assign _6657 = 32'b11101101101110001000001100100000;
    assign _6655 = _6649[31:1];
    assign _6656 = { _1143,
                     _6655 };
    assign _6658 = _6656 ^ _6657;
    assign _6652 = _6649[31:1];
    assign _6653 = { _1143,
                     _6652 };
    assign _6645 = _6639[31:1];
    assign _6646 = { _1143,
                     _6645 };
    assign _6648 = _6646 ^ _6657;
    assign _6642 = _6639[31:1];
    assign _6643 = { _1143,
                     _6642 };
    assign _6635 = _6629[31:1];
    assign _6636 = { _1143,
                     _6635 };
    assign _6638 = _6636 ^ _6657;
    assign _6632 = _6629[31:1];
    assign _6633 = { _1143,
                     _6632 };
    assign _6625 = _6619[31:1];
    assign _6626 = { _1143,
                     _6625 };
    assign _6628 = _6626 ^ _6657;
    assign _6622 = _6619[31:1];
    assign _6623 = { _1143,
                     _6622 };
    assign _6615 = _6609[31:1];
    assign _6616 = { _1143,
                     _6615 };
    assign _6618 = _6616 ^ _6657;
    assign _6612 = _6609[31:1];
    assign _6613 = { _1143,
                     _6612 };
    assign _6605 = _6599[31:1];
    assign _6606 = { _1143,
                     _6605 };
    assign _6608 = _6606 ^ _6657;
    assign _6602 = _6599[31:1];
    assign _6603 = { _1143,
                     _6602 };
    assign _6595 = _6589[31:1];
    assign _6596 = { _1143,
                     _6595 };
    assign _6598 = _6596 ^ _6657;
    assign _6592 = _6589[31:1];
    assign _6593 = { _1143,
                     _6592 };
    assign _6585 = _6579[31:1];
    assign _6586 = { _1143,
                     _6585 };
    assign _6588 = _6586 ^ _6657;
    assign _6582 = _6579[31:1];
    assign _6583 = { _1143,
                     _6582 };
    assign _6576 = _312[127:120];
    assign _6575 = _312[119:112];
    assign _6574 = _312[111:104];
    assign _6573 = _312[103:96];
    assign _6572 = _312[95:88];
    assign _6571 = _312[87:80];
    assign _6570 = _312[79:72];
    assign _6569 = _312[71:64];
    assign _6568 = _312[63:56];
    assign _6567 = _312[55:48];
    assign _6566 = _312[47:40];
    assign _6565 = _312[39:32];
    assign _6564 = _312[31:24];
    assign _6563 = _312[23:16];
    assign _6562 = _312[15:8];
    assign _312 = ram_rec_rdata;
    assign _6561 = _312[7:0];
    assign _6558 = 13'b0000000000001;
    assign _6559 = f_sw_cnt - _6558;
    assign _6560 = _6559[3:0];
    always @* begin
        case (_6560)
        0:
            _6577 <= _6561;
        1:
            _6577 <= _6562;
        2:
            _6577 <= _6563;
        3:
            _6577 <= _6564;
        4:
            _6577 <= _6565;
        5:
            _6577 <= _6566;
        6:
            _6577 <= _6567;
        7:
            _6577 <= _6568;
        8:
            _6577 <= _6569;
        9:
            _6577 <= _6570;
        10:
            _6577 <= _6571;
        11:
            _6577 <= _6572;
        12:
            _6577 <= _6573;
        13:
            _6577 <= _6574;
        14:
            _6577 <= _6575;
        default:
            _6577 <= _6576;
        endcase
    end
    assign _6578 = { _3661,
                     _6577 };
    assign _6555 = f_sw_cnt == _1158;
    assign _6556 = ~ _6555;
    assign _6660 = _6556 ? _6659 : _6553;
    assign _6553 = _6548 ? _6728 : _6551;
    assign _6661 = f_sweeping ? _6660 : _6553;
    assign _313 = _6661;
    always @(posedge _339) begin
        if (_337)
            _6551 <= _6728;
        else
            _6551 <= _313;
    end
    assign _6579 = _6551 ^ _6578;
    assign _6580 = _6579[0:0];
    assign _6589 = _6580 ? _6588 : _6583;
    assign _6590 = _6589[0:0];
    assign _6599 = _6590 ? _6598 : _6593;
    assign _6600 = _6599[0:0];
    assign _6609 = _6600 ? _6608 : _6603;
    assign _6610 = _6609[0:0];
    assign _6619 = _6610 ? _6618 : _6613;
    assign _6620 = _6619[0:0];
    assign _6629 = _6620 ? _6628 : _6623;
    assign _6630 = _6629[0:0];
    assign _6639 = _6630 ? _6638 : _6633;
    assign _6640 = _6639[0:0];
    assign _6649 = _6640 ? _6648 : _6643;
    assign _6650 = _6649[0:0];
    assign _6659 = _6650 ? _6658 : _6653;
    assign _6729 = _6659 ^ _6728;
    assign f_sw_match = _6729 == _6730;
    assign _6732 = f_sw_last ? f_sw_match : _6727;
    assign _6734 = _6715 ? _1143 : _6732;
    assign _1788 = ~ f_sweeping;
    assign _1787 = _1786 & _1387;
    assign f_store_we = _1787 & _1788;
    assign _6722 = f_store_we | _6712;
    assign _6723 = _6722 | f_spec_we;
    assign _6725 = _6723 ? _1143 : f_image_valid;
    assign _6727 = _6548 ? _1143 : _6725;
    assign _1448 = 7'b1000000;
    assign _6674 = _1448 < _6664;
    assign _6668 = _1337[6:0];
    assign _6669 = _6667 ? _6668 : _6664;
    assign _6670 = _3560 ? _6669 : _6664;
    assign _314 = _6670;
    always @(posedge _339) begin
        if (_337)
            _6664 <= _1346;
        else
            _6664 <= _314;
    end
    assign _6672 = _6664 == _1346;
    assign _6675 = _6672 | _6674;
    assign _6677 = _6675 ? _1448 : _6664;
    assign _6678 = f_spec_we ? _6677 : _1449;
    assign _315 = _6678;
    always @(posedge _339) begin
        if (_337)
            _1449 <= _1448;
        else
            _1449 <= _315;
    end
    assign _1451 = { _1449,
                     _2690 };
    assign _6682 = f_sw_cnt + _6558;
    assign _6680 = _6548 ? _1158 : f_sw_cnt;
    assign _6683 = f_sweeping ? _6682 : _6680;
    assign _316 = _6683;
    always @(posedge _339) begin
        if (_337)
            f_sw_cnt <= _1158;
        else
            f_sw_cnt <= _316;
    end
    assign f_sw_last = f_sw_cnt == _1451;
    assign _6718 = f_sw_last ? _1143 : _6708;
    assign _6665 = _1407[3:0];
    assign _6667 = _6665 == _2251;
    assign _6686 = _6667 ? _3549 : _1143;
    assign _6687 = _3560 ? _6686 : _1143;
    assign _317 = _6687;
    always @(posedge _339) begin
        if (_337)
            _3681 <= _1143;
        else
            _3681 <= _317;
    end
    assign f_spec_we = _3681 & _1387;
    assign _6514 = _1407[3:0];
    assign _6516 = _6514 == _2281;
    assign _6690 = _6516 ? _3549 : _1143;
    assign _6522 = _1407[3:0];
    assign _6524 = _6522 == _2276;
    assign _6692 = _6524 ? _3549 : _6690;
    assign _6530 = _1407[3:0];
    assign _6532 = _6530 == _2271;
    assign _6694 = _6532 ? _3549 : _6692;
    assign _6538 = _1407[3:0];
    assign _6540 = _6538 == _2266;
    assign _6696 = _6540 ? _3549 : _6694;
    assign _3559 = _1407[4:4];
    assign _3556 = _1407[5:5];
    assign _3557 = ~ _3556;
    assign _3554 = _1321 == _1151;
    assign _3555 = _1320 & _3554;
    assign _3558 = _3555 & _3557;
    assign _3560 = _3558 & _3559;
    assign _6697 = _3560 ? _6696 : _1143;
    assign _318 = _6697;
    always @(posedge _339) begin
        if (_337)
            _6712 <= _1143;
        else
            _6712 <= _318;
    end
    assign _2397 = _1407[3:0];
    assign _2399 = _2397 == _2245;
    assign _6700 = _2399 ? _3549 : _1143;
    assign _1422 = _1321 == _3284;
    assign _1423 = _1320 & _1422;
    assign _6701 = _1423 ? _6700 : _1143;
    assign _319 = _6701;
    always @(posedge _339) begin
        if (_337)
            _1786 <= _1143;
        else
            _1786 <= _319;
    end
    assign _6709 = _2422 | _1786;
    assign _6713 = _6709 | _6712;
    assign _6714 = _6713 | f_spec_we;
    assign _6715 = f_sweeping & _6714;
    assign _6720 = _6715 ? _1143 : _6718;
    assign _6547 = ~ f_sweeping;
    assign _6704 = _1337[4:4];
    assign _6703 = _3473 == _2321;
    assign _6705 = _6703 ? _6704 : _1143;
    assign _6706 = _3471 ? _6705 : _1143;
    assign _320 = _6706;
    always @(posedge _339) begin
        if (_337)
            _6545 <= _1143;
        else
            _6545 <= _320;
    end
    assign _6546 = _6545 & _1387;
    assign _6548 = _6546 & _6547;
    assign _6708 = _6548 ? _3549 : f_sweeping;
    assign _6721 = f_sweeping ? _6720 : _6708;
    assign _321 = _6721;
    always @(posedge _339) begin
        if (_337)
            f_sweeping <= _1143;
        else
            f_sweeping <= _321;
    end
    assign _6735 = f_sweeping ? _6734 : _6727;
    assign _322 = _6735;
    always @(posedge _339) begin
        if (_337)
            f_image_valid <= _1143;
        else
            f_image_valid <= _322;
    end
    assign _6738 = _1337[0:0];
    assign _3473 = _1407[3:0];
    assign _6737 = _3473 == _2321;
    assign _6739 = _6737 ? _6738 : _1143;
    assign _3469 = _1407[4:4];
    assign _3470 = ~ _3469;
    assign _3466 = _1407[5:5];
    assign _3467 = ~ _3466;
    assign _3464 = _1321 == _1151;
    assign _1319 = ~ _1318;
    assign _1314 = _1308 & _1313;
    assign _1320 = _1314 & _1319;
    assign _3465 = _1320 & _3464;
    assign _3468 = _3465 & _3467;
    assign _3471 = _3468 & _3470;
    assign _6740 = _3471 ? _6739 : _1143;
    assign _323 = _6740;
    always @(posedge _339) begin
        if (_337)
            _2422 <= _1143;
        else
            _2422 <= _323;
    end
    assign _2426 = _2422 & f_image_valid;
    assign _2438 = _2426 & _2437;
    assign _6767 = _2438 ? _1350 : _6765;
    assign _324 = _6767;
    always @(posedge _339) begin
        if (_337)
            _346 <= _2446;
        else
            _346 <= _324;
    end
    assign _1387 = _346 == _2446;
    assign _2644 = ~ _1387;
    assign _325 = _2644;
    assign _6831 = { _325,
                     _111,
                     _109,
                     _101,
                     _6829,
                     _6830,
                     _98,
                     _97 };
    assign _6828 = _1407[3:0];
    always @* begin
        case (_6828)
        0:
            _6849 <= _6831;
        1:
            _6849 <= _6833;
        2:
            _6849 <= _6835;
        3:
            _6849 <= _6837;
        4:
            _6849 <= _2512;
        5:
            _6849 <= _679;
        6:
            _6849 <= _6838;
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
            _6849 <= _1359;
        default:
            _6849 <= _1359;
        endcase
    end
    assign _6827 = _1407[4:4];
    assign _6866 = _6827 ? _6865 : _6849;
    assign _6786 = _1407[15:3];
    assign _6788 = { _6786,
                     _1151 };
    assign _6785 = _1407 + _6469;
    assign _6780 = _1407[2:0];
    assign _6782 = _6780 == _3308;
    assign _6779 = _1321 == _3296;
    assign _6783 = _6779 & _6782;
    assign _6789 = _6783 ? _6788 : _6785;
    assign _6775 = _1407[15:8];
    assign _6776 = { _6775,
                     _1337 };
    assign _6772 = _1407[7:0];
    assign _6773 = { _1337,
                     _6772 };
    assign _6771 = _1311 == _1350;
    assign _6774 = _6771 ? _6773 : _1407;
    assign _6769 = _1311 == _1351;
    assign _6777 = _6769 ? _6776 : _6774;
    assign _6790 = _1313 ? _6789 : _6777;
    assign _6791 = _1308 ? _6790 : _1407;
    assign _326 = _6791;
    always @(posedge _339) begin
        if (_337)
            _1407 <= _1250;
        else
            _1407 <= _326;
    end
    assign _6826 = _1407[5:5];
    assign _6883 = _6826 ? _6882 : _6866;
    assign _1321 = _1317[2:0];
    always @* begin
        case (_1321)
        0:
            _6907 <= _6883;
        1:
            _6907 <= _1359;
        2:
            _6907 <= _6890;
        3:
            _6907 <= _6900;
        4:
            _6907 <= _1359;
        5:
            _6907 <= _6903;
        6:
            _6907 <= _1359;
        default:
            _6907 <= _6906;
        endcase
    end
    assign _328 = mosi;
    always @(posedge _339) begin
        if (_337)
            _1333 <= _1143;
        else
            _1333 <= _328;
    end
    always @(posedge _339) begin
        if (_337)
            _1336 <= _1143;
        else
            _1336 <= _1333;
    end
    assign _6792 = _1337[6:0];
    assign _6793 = _1302 ? _6792 : _1330;
    assign _329 = _6793;
    always @(posedge _339) begin
        if (_337)
            _1330 <= _1346;
        else
            _1330 <= _329;
    end
    assign _1337 = { _1330,
                     _1336 };
    assign _6799 = _1311 == _2446;
    assign _6800 = _6799 ? _1337 : _1317;
    assign _6801 = _1308 ? _6800 : _1317;
    assign _6803 = _6797 ? _1359 : _6801;
    assign _330 = _6803;
    always @(posedge _339) begin
        if (_337)
            _1317 <= _1359;
        else
            _1317 <= _330;
    end
    assign _1318 = _1317[7:7];
    assign _6808 = _1311 + _1350;
    assign _6805 = _1311 == _1409;
    assign _6806 = ~ _6805;
    assign _6809 = _6806 ? _6808 : _1311;
    assign _1307 = _1305 == _3320;
    assign _1308 = _1302 & _1307;
    assign _6810 = _1308 ? _6809 : _1311;
    assign _6812 = _6797 ? _2446 : _6810;
    assign _331 = _6812;
    always @(posedge _339) begin
        if (_337)
            _1311 <= _2446;
        else
            _1311 <= _331;
    end
    assign _1313 = _1311 == _1409;
    assign _6824 = _1313 & _1318;
    assign _6908 = _6824 ? _6907 : _1359;
    assign _6821 = _6820[6:0];
    assign _6823 = { _6821,
                     _1143 };
    assign _6814 = _1305 + _3284;
    assign _1301 = ~ _1300;
    assign _1297 = _1290 & _1296;
    assign _1302 = _1297 & _1301;
    assign _6815 = _1302 ? _6814 : _1305;
    assign _6817 = _6797 ? _1151 : _6815;
    assign _332 = _6817;
    always @(posedge _339) begin
        if (_337)
            _1305 <= _1151;
        else
            _1305 <= _332;
    end
    assign _3664 = _1305 == _1151;
    assign _6909 = _3664 ? _6908 : _6823;
    always @(posedge _339) begin
        if (_337)
            _1300 <= _1143;
        else
            _1300 <= _1296;
    end
    assign _334 = sck;
    always @(posedge _339) begin
        if (_337)
            _1293 <= _1143;
        else
            _1293 <= _334;
    end
    always @(posedge _339) begin
        if (_337)
            _1296 <= _1143;
        else
            _1296 <= _1293;
    end
    assign _3657 = ~ _1296;
    assign _3658 = _1290 & _3657;
    assign _3659 = _3658 & _1300;
    assign _6910 = _3659 ? _6909 : _6820;
    assign _6796 = ~ _1289;
    always @(posedge _339) begin
        if (_337)
            _6795 <= vdd;
        else
            _6795 <= _1289;
    end
    assign _6797 = _6795 & _6796;
    assign _6914 = _6797 ? _6913 : _6910;
    assign _335 = _6914;
    always @(posedge _339) begin
        if (_337)
            _6820 <= _1359;
        else
            _6820 <= _335;
    end
    assign _6915 = _6820[7:7];
    assign vdd = 1'b1;
    assign _337 = clear;
    assign _339 = clock;
    assign _341 = cs_n;
    always @(posedge _339) begin
        if (_337)
            _1287 <= vdd;
        else
            _1287 <= _341;
    end
    always @(posedge _339) begin
        if (_337)
            _1289 <= vdd;
        else
            _1289 <= _1287;
    end
    assign _1290 = ~ _1289;
    assign _6916 = _1290 & _6915;
    assign miso = _6916;
    assign irq = _2717;
    assign viol = _2688;
    assign entry = f_in_fetch;
    assign dbg = _2683;
    assign pins_out = _2631;
    assign pins_oe = _2605;
    assign ram_rec_addr = _2419;
    assign ram_rec_re = _2393;
    assign ram_rec_we = _2327;
    assign ram_rec_wdata = _2326;
    assign ram_cov_addr = _1420;
    assign ram_cov_re = _1401;
    assign ram_cov_we = _1398;
    assign ram_cov_wdata = _1382;

endmodule
