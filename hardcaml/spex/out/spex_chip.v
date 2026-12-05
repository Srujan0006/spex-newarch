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

    wire [11:0] _1363;
    wire _1360;
    wire _1361;
    wire [11:0] _1362;
    wire _1364;
    wire [11:0] _1365;
    wire [11:0] _1366;
    wire [11:0] _1352;
    wire [11:0] _1150;
    wire [11:0] _1147;
    wire [12:0] _1144;
    wire [9:0] _1141;
    wire [12:0] _1142;
    wire [12:0] _1143;
    wire [2:0] _1137;
    reg [2:0] _1117;
    wire [2:0] _1;
    reg [2:0] _1138;
    wire [12:0] _1139;
    wire [12:0] _1124;
    wire [12:0] _1123;
    wire [15:0] _1118;
    wire _1122;
    wire [12:0] _1125;
    wire [12:0] _2;
    reg [12:0] _1134;
    wire _1140;
    wire [12:0] _1145;
    wire [12:0] _1131;
    wire _1146;
    wire [11:0] _1149;
    wire _1129;
    wire [15:0] _1126;
    wire _1127;
    wire _3;
    reg _1130;
    wire [11:0] _1151;
    wire [11:0] _4;
    reg [11:0] _1353;
    wire [11:0] _1154;
    reg [1:0] _1120;
    reg [15:0] _1121;
    wire [15:0] _1152;
    wire _1153;
    wire [11:0] _1156;
    wire [11:0] _5;
    reg [11:0] _1350;
    wire _1354;
    wire _1355;
    wire [11:0] _1356;
    wire [11:0] _1347;
    wire _1357;
    wire [11:0] _1358;
    wire [7:0] _1345;
    wire _1346;
    wire [11:0] _1359;
    wire [7:0] _1343;
    wire [7:0] _1342;
    wire [1:0] _1337;
    wire [1:0] _1336;
    wire _1270;
    wire _1262;
    wire _1271;
    wire _6;
    reg _1335;
    wire [1:0] _1338;
    wire [6:0] _1332;
    wire [8:0] _1339;
    wire [7:0] _1330;
    wire [8:0] _1331;
    wire [8:0] _1340;
    wire _1341;
    wire [7:0] _1344;
    wire [31:0] _1367;
    wire [31:0] _1312;
    wire [23:0] _1324;
    wire [31:0] _1325;
    wire [31:0] _1326;
    wire [31:0] _7;
    reg [31:0] _1313;
    wire [31:0] _1368;
    wire _1384;
    wire _1382;
    wire _1377;
    wire _1375;
    wire _1374;
    wire _1376;
    wire _1378;
    wire f_host_cov_we;
    wire _1386;
    wire _1385;
    wire _1387;
    wire [7:0] _11;
    reg [7:0] _1405;
    wire [7:0] _1397;
    wire [7:0] _1398;
    wire [7:0] _1399;
    wire [7:0] _12;
    reg [7:0] _1390;
    wire [7:0] _1400;
    wire [7:0] _1401;
    wire [7:0] _1402;
    wire [7:0] _1406;
    wire [127:0] _1411;
    wire [119:0] _1413;
    wire [127:0] _1414;
    wire [127:0] _1415;
    wire [127:0] _14;
    reg [127:0] _1412;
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
    wire [7:0] _2294;
    wire [3:0] _2292;
    wire [3:0] _2291;
    wire _2293;
    wire [7:0] _2295;
    wire [7:0] _2289;
    wire [3:0] _2287;
    wire [3:0] _2286;
    wire _2288;
    wire [7:0] _2290;
    wire [7:0] _2284;
    wire [3:0] _2282;
    wire [3:0] _2281;
    wire _2283;
    wire [7:0] _2285;
    wire [7:0] _2279;
    wire [3:0] _2277;
    wire [3:0] _2276;
    wire _2278;
    wire [7:0] _2280;
    wire [7:0] _2274;
    wire [3:0] _2272;
    wire [3:0] _2271;
    wire _2273;
    wire [7:0] _2275;
    wire [7:0] _2269;
    wire [3:0] _2267;
    wire [3:0] _2266;
    wire _2268;
    wire [7:0] _2270;
    wire [7:0] _2264;
    wire [3:0] _2262;
    wire [3:0] _2261;
    wire _2263;
    wire [7:0] _2265;
    wire [7:0] _2259;
    wire [3:0] _2257;
    wire [3:0] _2256;
    wire _2258;
    wire [7:0] _2260;
    wire [7:0] _2254;
    wire [3:0] _2252;
    wire [3:0] _2251;
    wire _2253;
    wire [7:0] _2255;
    wire [7:0] _2249;
    wire [3:0] _2247;
    wire [3:0] _2246;
    wire _2248;
    wire [7:0] _2250;
    wire [7:0] _2244;
    wire [3:0] _2242;
    wire [3:0] _2241;
    wire _2243;
    wire [7:0] _2245;
    wire [7:0] _2239;
    wire [3:0] _2237;
    wire [3:0] _2236;
    wire _2238;
    wire [7:0] _2240;
    wire [7:0] _1422;
    wire [7:0] _15;
    reg [7:0] _1421;
    wire [7:0] _1449;
    wire [7:0] _16;
    reg [7:0] _1448;
    wire [7:0] _1845;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2219;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2234;
    wire [7:0] _2233;
    wire [3:0] _2231;
    wire [3:0] _2230;
    wire _2232;
    wire [7:0] _2235;
    wire [127:0] _2311;
    wire [127:0] _2312;
    wire _2313;
    wire _2367;
    wire _2378;
    wire _2314;
    wire _2379;
    wire [1:0] _2403;
    wire [7:0] _2404;
    wire [7:0] _2401;
    wire [7:0] _2386;
    wire [7:0] _2387;
    wire [7:0] _2388;
    wire [7:0] _22;
    reg [7:0] _2382;
    wire [7:0] _2396;
    wire [7:0] _2397;
    wire [7:0] _2402;
    wire [7:0] _2405;
    wire [7:0] _2589;
    wire [7:0] _2590;
    wire [7:0] _2453;
    wire [7:0] _2451;
    wire [7:0] _2450;
    wire [7:0] _2449;
    wire [7:0] _2448;
    reg [7:0] _2452;
    wire [7:0] _2454;
    wire [7:0] _2455;
    wire [7:0] _2446;
    wire [7:0] _2447;
    wire [7:0] _2456;
    wire [7:0] _2490;
    wire [7:0] _2491;
    wire [7:0] _2493;
    wire [7:0] _2495;
    wire [7:0] _24;
    reg [7:0] f_poe;
    wire [7:0] _2591;
    wire [7:0] _2616;
    wire _2586;
    wire _2585;
    wire _2583;
    wire _2584;
    wire _2582;
    wire _2581;
    wire _2580;
    wire [2:0] _2579;
    reg _2587;
    wire _2577;
    wire _2576;
    wire _2574;
    wire _2575;
    wire _2573;
    wire _2572;
    wire _2571;
    wire [2:0] _2570;
    reg _2578;
    wire _2568;
    wire _2567;
    wire _2565;
    wire _2566;
    wire _2564;
    wire _2563;
    wire _2562;
    wire [2:0] _2561;
    reg _2569;
    wire _2559;
    wire _2558;
    wire _2556;
    wire _2557;
    wire _2555;
    wire _2554;
    wire _2553;
    wire [2:0] _2552;
    reg _2560;
    wire _2550;
    wire _2549;
    wire _2547;
    wire _2548;
    wire _2546;
    wire _2545;
    wire _2544;
    wire [2:0] _2543;
    reg _2551;
    wire _2541;
    wire _2540;
    wire _2538;
    wire _2539;
    wire _2537;
    wire _2536;
    wire _2535;
    wire [2:0] _2534;
    reg _2542;
    wire _2532;
    wire _2531;
    wire _2529;
    wire _2530;
    wire _2528;
    wire _2527;
    wire _2526;
    wire [2:0] _2525;
    reg _2533;
    wire _2523;
    wire _2522;
    wire _2518;
    wire _2519;
    wire _2517;
    wire _2516;
    wire [2:0] _2608;
    wire _2605;
    wire [1:0] _2606;
    wire [3:0] _2607;
    wire [6:0] _2609;
    wire [7:0] _2610;
    wire [7:0] _2611;
    wire _2487;
    wire _2486;
    wire _2485;
    wire _2483;
    wire _2484;
    wire _2481;
    wire _2482;
    wire _2478;
    wire _2479;
    wire _2480;
    wire _2475;
    wire _2476;
    wire _2477;
    wire _2472;
    wire _2471;
    wire _2473;
    wire _2470;
    wire _2474;
    wire [7:0] _2488;
    wire _2457;
    wire _2463;
    wire [7:0] _2489;
    wire [7:0] _2603;
    wire [7:0] _2599;
    wire [7:0] _2597;
    wire [7:0] _2596;
    wire [7:0] _2595;
    wire [7:0] _2594;
    reg [7:0] _2598;
    wire [7:0] _2600;
    wire [7:0] _2601;
    wire [7:0] _2444;
    wire [7:0] _2442;
    wire [7:0] _2441;
    wire [7:0] _2440;
    wire [7:0] _2439;
    reg [7:0] _2443;
    wire [7:0] _2445;
    wire [7:0] _2592;
    wire [7:0] _2593;
    wire [7:0] _2602;
    wire [7:0] _2604;
    wire [7:0] _2612;
    wire [1:0] _2432;
    wire _2433;
    wire _2434;
    wire _2435;
    wire [7:0] _2613;
    wire [7:0] _2615;
    wire [7:0] _26;
    reg [7:0] f_pout;
    wire _2513;
    wire [23:0] _2508;
    wire [2:0] _2509;
    reg _2524;
    wire [7:0] _2588;
    wire [7:0] _2617;
    reg [1:0] _2661;
    wire [3:0] _2668;
    reg _2627;
    wire [3:0] _2634;
    reg [1:0] _2623;
    wire [1:0] _2620;
    wire [3:0] _2624;
    wire [3:0] _2619;
    wire [1:0] _2618;
    reg [3:0] _2669;
    reg _2674;
    wire _6898;
    wire _6897;
    wire [7:0] _6899;
    wire [7:0] _2730;
    wire [7:0] _32;
    reg [7:0] _2709;
    wire [7:0] _33;
    wire [7:0] _6892;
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
    wire _2815;
    wire _2816;
    reg [7:0] _2817;
    wire [4:0] _2808;
    wire _2809;
    wire _2810;
    reg [7:0] _2811;
    wire [4:0] _2802;
    wire _2803;
    wire _2804;
    reg [7:0] _2805;
    wire [4:0] _2796;
    wire _2797;
    wire _2798;
    reg [7:0] _2799;
    wire [4:0] _2790;
    wire _2791;
    wire _2792;
    reg [7:0] _2793;
    wire [4:0] _2784;
    wire _2785;
    wire _2786;
    reg [7:0] _2787;
    wire [4:0] _2778;
    wire _2779;
    wire _2780;
    reg [7:0] _2781;
    wire [4:0] _2772;
    wire _2773;
    wire _2774;
    reg [7:0] _2775;
    wire [4:0] _2766;
    wire _2767;
    wire _2768;
    reg [7:0] _2769;
    wire [4:0] _2760;
    wire _2761;
    wire _2762;
    reg [7:0] _2763;
    wire [4:0] _2754;
    wire [4:0] _2737;
    wire [4:0] _2738;
    wire [4:0] _34;
    reg [4:0] _2735;
    wire _2755;
    wire _2756;
    reg [7:0] _2757;
    wire [4:0] _2750;
    wire [4:0] _2751;
    wire [4:0] _35;
    reg [4:0] _2748;
    reg [7:0] _2944;
    wire [7:0] _36;
    wire [7:0] _6889;
    wire [7:0] _6883;
    wire [7:0] _6882;
    wire [7:0] _6881;
    wire [7:0] _6880;
    wire [7:0] _6879;
    wire [2:0] _3306;
    wire _3307;
    wire _3308;
    wire [47:0] _3305;
    reg [47:0] _3309;
    wire [2:0] _3300;
    wire _3301;
    wire _3302;
    reg [47:0] _3303;
    wire [2:0] _3294;
    wire _3295;
    wire _3296;
    reg [47:0] _3297;
    wire [2:0] _3288;
    wire _3289;
    wire _3290;
    reg [47:0] _3291;
    wire [2:0] _3282;
    wire _3283;
    wire _3284;
    reg [47:0] _3285;
    wire [2:0] _3276;
    wire _3277;
    wire _3278;
    reg [47:0] _3279;
    wire [2:0] _3270;
    wire _3271;
    wire _3272;
    reg [47:0] _3273;
    wire [2:0] _2953;
    wire [2:0] _2954;
    wire [2:0] _37;
    reg [2:0] _2951;
    wire _3265;
    wire _3266;
    wire [1:0] _2656;
    wire [1:0] _2658;
    wire [2:0] _3245;
    wire [28:0] _2962;
    wire [28:0] _2961;
    wire [28:0] _2964;
    wire [28:0] _2965;
    wire [2:0] _2958;
    wire _2960;
    wire [28:0] _2966;
    wire [28:0] _38;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3243;
    wire [2:0] _2984;
    wire _2980;
    wire _2981;
    wire _2978;
    wire _2982;
    wire [2:0] _2985;
    wire _2975;
    wire _2976;
    wire _2973;
    wire _2972;
    wire _2974;
    wire _2977;
    wire [2:0] _2987;
    wire _2968;
    wire [2:0] _2988;
    wire [2:0] _39;
    reg [2:0] _2971;
    wire _3234;
    wire [2:0] _3236;
    wire [2:0] _3005;
    wire _3001;
    wire _3002;
    wire _2999;
    wire _3003;
    wire [2:0] _3006;
    wire _2996;
    wire _2997;
    wire _2994;
    wire _2993;
    wire _2995;
    wire _2998;
    wire [2:0] _3008;
    wire _2989;
    wire [2:0] _3009;
    wire [2:0] _40;
    reg [2:0] _2992;
    wire _3231;
    wire [2:0] _3233;
    wire [2:0] _3237;
    wire [2:0] _3026;
    wire _3022;
    wire _3023;
    wire _3020;
    wire _3024;
    wire [2:0] _3027;
    wire _3017;
    wire _3018;
    wire _3015;
    wire _3014;
    wire _3016;
    wire _3019;
    wire [2:0] _3029;
    wire _3010;
    wire [2:0] _3030;
    wire [2:0] _41;
    reg [2:0] _3013;
    wire _3227;
    wire [2:0] _3229;
    wire [2:0] _3047;
    wire _3043;
    wire _3044;
    wire _3041;
    wire _3045;
    wire [2:0] _3048;
    wire _3038;
    wire _3039;
    wire _3036;
    wire _3035;
    wire _3037;
    wire _3040;
    wire [2:0] _3050;
    wire _3031;
    wire [2:0] _3051;
    wire [2:0] _42;
    reg [2:0] _3034;
    wire _3224;
    wire [2:0] _3226;
    wire [2:0] _3230;
    wire [2:0] _3238;
    wire [2:0] _3068;
    wire _3064;
    wire _3065;
    wire _3062;
    wire _3066;
    wire [2:0] _3069;
    wire _3059;
    wire _3060;
    wire _3057;
    wire _3056;
    wire _3058;
    wire _3061;
    wire [2:0] _3071;
    wire _3052;
    wire [2:0] _3072;
    wire [2:0] _43;
    reg [2:0] _3055;
    wire _3219;
    wire [2:0] _3221;
    wire [2:0] _3089;
    wire _3085;
    wire _3086;
    wire _3083;
    wire _3087;
    wire [2:0] _3090;
    wire _3080;
    wire _3081;
    wire _3078;
    wire _3077;
    wire _3079;
    wire _3082;
    wire [2:0] _3092;
    wire _3073;
    wire [2:0] _3093;
    wire [2:0] _44;
    reg [2:0] _3076;
    wire _3216;
    wire [2:0] _3218;
    wire [2:0] _3222;
    wire [2:0] _3110;
    wire _3106;
    wire _3107;
    wire _3104;
    wire _3108;
    wire [2:0] _3111;
    wire _3101;
    wire _3102;
    wire _3099;
    wire _3098;
    wire _3100;
    wire _3103;
    wire [2:0] _3113;
    wire _3094;
    wire [2:0] _3114;
    wire [2:0] _45;
    reg [2:0] _3097;
    wire _3212;
    wire [2:0] _3214;
    wire [2:0] _3131;
    wire _3127;
    wire _3128;
    wire _3125;
    wire _3129;
    wire [2:0] _3132;
    wire _3122;
    wire _3123;
    wire _3120;
    wire _3119;
    wire _3121;
    wire _3124;
    wire [2:0] _3134;
    wire _3115;
    wire [2:0] _3135;
    wire [2:0] _46;
    reg [2:0] _3118;
    wire _3209;
    wire [2:0] _3211;
    wire [2:0] _3215;
    wire [2:0] _3223;
    wire [2:0] _3239;
    wire _3204;
    wire _3203;
    wire _3205;
    wire _3201;
    wire _3200;
    wire _3202;
    wire _3206;
    wire _3197;
    wire _3196;
    wire _3198;
    wire _3194;
    wire _3193;
    wire _3195;
    wire _3199;
    wire _3207;
    wire [2:0] _3240;
    wire _3182;
    wire _3181;
    wire _3183;
    wire [2:0] _3185;
    wire _3177;
    wire _3176;
    wire _3178;
    wire [2:0] _3180;
    wire _3186;
    wire [2:0] _3187;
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
    wire _3188;
    wire [2:0] _3189;
    wire _3156;
    wire _3155;
    wire _3157;
    wire [2:0] _3159;
    wire _3151;
    wire _3150;
    wire _3152;
    wire [2:0] _3154;
    wire _3160;
    wire [2:0] _3161;
    wire _3144;
    wire _3143;
    wire _3145;
    wire [2:0] _3147;
    wire _3139;
    wire _3138;
    wire _3140;
    wire [2:0] _3142;
    wire _3148;
    wire [2:0] _3149;
    wire _3162;
    wire [2:0] _3163;
    wire _3190;
    wire [2:0] _3191;
    wire [2:0] _3192;
    wire [2:0] _3241;
    wire [2:0] _3136;
    wire _3242;
    wire [28:0] _3244;
    wire [31:0] _3246;
    wire [47:0] _3247;
    reg [47:0] _3250;
    wire [47:0] _47;
    reg [47:0] _3267;
    wire [2:0] _3260;
    wire [2:0] _3261;
    wire [2:0] _48;
    reg [2:0] _3258;
    reg [47:0] _3310;
    wire [47:0] _49;
    wire [7:0] _6878;
    wire [2:0] _6877;
    reg [7:0] _6884;
    wire [7:0] _6886;
    wire [7:0] _6875;
    wire [7:0] _6874;
    wire [7:0] _6873;
    wire [31:0] _51;
    wire _3311;
    wire _3312;
    wire [31:0] _3314;
    wire [31:0] _52;
    wire [7:0] _6872;
    wire [1:0] _6871;
    reg [7:0] _6876;
    wire [3:0] _6865;
    wire [7:0] _6866;
    wire [7:0] _6863;
    wire [3:0] _6861;
    wire [7:0] _6862;
    wire [23:0] _3315;
    wire [23:0] _53;
    wire [7:0] _6859;
    wire [7:0] _6858;
    wire [7:0] _6857;
    wire [7:0] _6856;
    wire [7:0] _6855;
    wire [7:0] _3350;
    wire [7:0] _3351;
    wire _3347;
    wire _3348;
    wire _3339;
    wire _3336;
    wire _3337;
    wire _3333;
    wire _3330;
    wire _3331;
    wire _3332;
    wire _3334;
    wire _3338;
    wire _3340;
    wire _3326;
    wire _3341;
    wire _3342;
    wire _3349;
    wire [7:0] _3352;
    wire [7:0] _3354;
    wire [7:0] _54;
    reg [7:0] _3345;
    wire [7:0] _3393;
    wire _3389;
    wire _3390;
    wire _3381;
    wire _3378;
    wire _3379;
    wire _3375;
    wire _3372;
    wire _3373;
    wire _3374;
    wire _3376;
    wire _3380;
    wire _3382;
    wire _3325;
    wire _3367;
    wire _3368;
    wire _3383;
    wire _3384;
    wire _3391;
    wire [7:0] _3394;
    wire [7:0] _3396;
    wire [7:0] _55;
    reg [7:0] _3387;
    wire [7:0] _3432;
    wire _3428;
    wire _3429;
    wire _3422;
    wire _3423;
    wire _3430;
    wire [7:0] _3433;
    wire [7:0] _3435;
    wire [7:0] _56;
    reg [7:0] _3426;
    wire [7:0] _3445;
    wire _3441;
    wire _3442;
    wire _3443;
    wire [7:0] _3446;
    wire [7:0] _3448;
    wire [7:0] _57;
    reg [7:0] _3439;
    wire [7:0] _3477;
    wire _3473;
    wire _3474;
    wire _3475;
    wire [7:0] _3478;
    wire _3462;
    wire _3461;
    wire _3463;
    wire _3464;
    wire _58;
    reg _3318;
    wire [7:0] _3480;
    wire [7:0] _59;
    reg [7:0] _3471;
    wire [39:0] _3481;
    wire [39:0] _60;
    wire [7:0] _6854;
    wire [3:0] _6853;
    reg [7:0] _6868;
    wire [6:0] _61;
    wire [7:0] _6849;
    wire [7:0] _6848;
    wire [4:0] _6845;
    wire _6843;
    wire [7:0] _6846;
    wire [7:0] _6842;
    wire [7:0] _6841;
    wire [7:0] _6840;
    wire [7:0] _6839;
    wire _3535;
    wire _3497;
    wire _3531;
    wire _3536;
    wire _3538;
    wire _62;
    reg _3534;
    wire _63;
    wire _64;
    wire _65;
    wire [7:0] _6838;
    wire [3:0] _3547;
    wire _3549;
    wire [7:0] _3550;
    wire [7:0] _3551;
    wire [7:0] _66;
    reg [7:0] _2501;
    wire [3:0] _3552;
    wire _3554;
    wire [7:0] _3555;
    wire [7:0] _3556;
    wire [7:0] _67;
    reg [7:0] _2504;
    wire [3:0] _3557;
    wire _3559;
    wire [7:0] _3560;
    wire [7:0] _3561;
    wire [7:0] _68;
    reg [7:0] _2507;
    wire [3:0] _6836;
    reg [7:0] _6851;
    wire [7:0] _6832;
    wire [2:0] _3595;
    wire [2:0] _3583;
    wire [2:0] _3584;
    wire [2:0] _3596;
    wire [2:0] _3598;
    wire [2:0] _3600;
    wire [2:0] _69;
    reg [2:0] _3580;
    wire [7:0] _3641;
    wire [2:0] _3634;
    wire [2:0] _3622;
    wire [2:0] _3623;
    wire [2:0] _3635;
    wire [2:0] _3637;
    wire [2:0] _3639;
    wire [2:0] _70;
    reg [2:0] _3619;
    wire [7:0] _3640;
    wire [15:0] _3642;
    wire [15:0] _71;
    wire [7:0] _6831;
    wire [7:0] _6830;
    wire [7:0] _6829;
    wire [23:0] _3647;
    wire [23:0] _3659;
    wire [3:0] _3655;
    wire _3657;
    wire _3653;
    wire _3651;
    wire _3654;
    wire _3658;
    wire [23:0] _3660;
    wire [23:0] _3661;
    wire [23:0] _3662;
    wire [23:0] _72;
    reg [23:0] _3648;
    wire [7:0] _6828;
    wire [31:0] _3663;
    wire [31:0] _3664;
    wire [31:0] _73;
    reg [31:0] ts_reg;
    wire [31:0] _74;
    wire [7:0] _6827;
    wire [5:0] _75;
    wire [7:0] _6826;
    wire [2:0] _3737;
    wire [2:0] _3739;
    wire [2:0] _76;
    reg [2:0] _3736;
    wire [2:0] _77;
    wire _3732;
    wire [2:0] _3722;
    wire [2:0] _3719;
    wire [2:0] _3723;
    wire [2:0] _3715;
    wire [2:0] _3716;
    wire [2:0] _3724;
    wire _3707;
    wire _3700;
    wire _3701;
    wire _3702;
    wire _3703;
    wire _3708;
    wire _3709;
    wire _3695;
    wire _3696;
    wire _3697;
    wire _3692;
    wire _3693;
    wire _3747;
    wire _3749;
    wire [1:0] _3751;
    wire _3744;
    wire _3746;
    wire [1:0] _3753;
    wire [1:0] _3754;
    wire [1:0] _78;
    reg [1:0] _3689;
    wire _3690;
    wire _3691;
    wire _3694;
    wire _3698;
    wire _79;
    reg _1329;
    wire _3683;
    wire _3682;
    wire _3684;
    wire _3680;
    wire _3677;
    wire _3672;
    wire _3673;
    wire _3674;
    wire _3675;
    wire _3678;
    wire [1:0] _1395;
    wire [1:0] _1394;
    wire _1396;
    wire _3757;
    wire _1309;
    wire _1310;
    wire _3758;
    wire _80;
    reg _1371;
    wire _3679;
    wire _3681;
    wire _3685;
    wire _3669;
    wire _3668;
    wire _3670;
    wire _3686;
    wire _3699;
    wire _3710;
    wire [2:0] _3725;
    wire _3727;
    wire _3728;
    wire _3733;
    wire _3765;
    wire _3761;
    wire _3760;
    wire _3762;
    wire _3763;
    wire _81;
    reg _3484;
    wire _3767;
    wire _82;
    reg _3731;
    wire _83;
    wire _84;
    wire [7:0] _85;
    reg [7:0] _1269;
    wire [7:0] _1266;
    wire _3466;
    wire _3467;
    wire _3768;
    wire _3769;
    wire _86;
    reg _1261;
    wire _1257;
    wire _1258;
    wire _3465;
    wire _3468;
    wire _3771;
    wire _3773;
    wire _87;
    reg _2667;
    wire _88;
    wire _3436;
    wire _3778;
    wire _3780;
    wire _89;
    reg _3776;
    wire _90;
    wire _3781;
    wire f_pkt_drop1;
    wire _91;
    wire _3783;
    wire f_pkt_drop0;
    wire _92;
    wire _3790;
    wire _3788;
    wire _3420;
    wire _3413;
    wire _3421;
    wire _3365;
    wire _3361;
    wire _3366;
    wire _3785;
    wire _93;
    wire _3786;
    wire _3787;
    wire _3789;
    wire _3791;
    wire _3793;
    wire _3795;
    wire _94;
    reg _2664;
    wire _95;
    wire [7:0] _6824;
    wire _3797;
    wire [7:0] _3798;
    wire [7:0] _3799;
    wire [7:0] _96;
    reg [7:0] _2498;
    wire [7:0] _6823;
    wire [7:0] _6821;
    wire [7:0] _6819;
    wire _97;
    wire _98;
    wire _99;
    wire _6816;
    wire _100;
    wire _6815;
    wire _2628;
    wire _2629;
    wire _101;
    wire _3808;
    wire _3809;
    wire _3811;
    wire _3802;
    wire _3801;
    wire _3803;
    wire _3804;
    wire _102;
    reg _3807;
    wire _3813;
    wire _3815;
    wire _103;
    reg _2702;
    wire [3:0] _3835;
    wire [3:0] _3833;
    wire [3:0] _3836;
    wire _3254;
    wire [2:0] _3821;
    wire _3823;
    wire _3819;
    wire _3820;
    wire _3824;
    wire _3827;
    wire _104;
    reg _3253;
    wire _3255;
    wire _2946;
    wire _2947;
    reg _3830;
    wire _105;
    wire _2948;
    wire _3831;
    wire [3:0] _3837;
    reg [3:0] _3840;
    wire [3:0] _106;
    wire _2696;
    wire _2697;
    wire [4:0] _3844;
    wire [3:0] _3841;
    wire _3843;
    wire [4:0] _3845;
    wire [4:0] _3846;
    wire [4:0] _107;
    reg [4:0] _2689;
    wire [5:0] _2690;
    wire _2691;
    wire _2692;
    wire _2686;
    wire _2693;
    wire [5:0] _2676;
    wire [4:0] _3851;
    wire _3850;
    wire [5:0] _3852;
    wire [3:0] _3847;
    wire _3849;
    wire [5:0] _3853;
    wire [5:0] _3854;
    wire [5:0] _108;
    reg [5:0] _2677;
    wire [4:0] _2678;
    wire _2680;
    wire [4:0] _2682;
    wire [5:0] _2683;
    wire _2684;
    wire _2685;
    wire _2694;
    wire _2698;
    wire _2699;
    wire _2703;
    wire _109;
    wire _3860;
    wire _3862;
    wire _3858;
    wire _3864;
    wire _3865;
    wire _3866;
    wire _3856;
    wire _3867;
    wire _3869;
    wire _110;
    reg _2633;
    wire _111;
    wire [1:0] _6748;
    wire [1:0] _6744;
    wire _6735;
    wire [1:0] _6737;
    wire _6734;
    wire [1:0] _6739;
    wire _6733;
    wire [1:0] _6741;
    wire [1:0] _6742;
    wire [7:0] _1248;
    wire _1250;
    wire _1241;
    wire [15:0] _1236;
    wire _1237;
    wire _1238;
    wire _1235;
    wire _1239;
    wire _1242;
    wire [3:0] _1232;
    wire _1234;
    wire _1243;
    wire _1230;
    wire _1226;
    wire _1227;
    wire _1224;
    wire _1228;
    wire _1231;
    wire _1222;
    reg [2:0] _1116;
    wire [15:0] _1217;
    wire _1218;
    wire _1215;
    wire _1219;
    wire _1213;
    wire _1220;
    wire _1223;
    wire [1:0] _1212;
    reg _1244;
    wire _1211;
    wire _1245;
    wire _1208;
    wire [3:0] _1206;
    reg _1207;
    wire _1209;
    wire [15:0] _1201;
    wire _1203;
    wire [16:0] _1196;
    wire [15:0] _1192;
    wire [16:0] _1193;
    wire [16:0] _1194;
    reg [16:0] _1197;
    wire _1198;
    wire _1199;
    wire [15:0] _1188;
    wire _1190;
    wire _1105;
    wire [2:0] _1107;
    wire _1102;
    wire [2:0] _1104;
    wire _1108;
    wire [2:0] _1109;
    wire _1097;
    wire [2:0] _1099;
    wire _1094;
    wire [2:0] _1096;
    wire _1100;
    wire [2:0] _1101;
    wire _1110;
    wire [2:0] _1111;
    wire _1087;
    wire [2:0] _1089;
    wire _1084;
    wire [2:0] _1086;
    wire _1090;
    wire [2:0] _1091;
    wire _1079;
    wire [2:0] _1081;
    wire [7:0] _1075;
    wire _1076;
    wire [2:0] _1078;
    wire _1082;
    wire [2:0] _1083;
    wire _1092;
    wire [2:0] _1093;
    wire _1112;
    wire [2:0] _1113;
    wire [13:0] _1180;
    wire [16:0] _1181;
    wire [111:0] _1074;
    wire [15:0] _1178;
    wire [16:0] _1179;
    wire [16:0] _1182;
    reg [16:0] _1185;
    wire [16:0] _1177;
    wire _1186;
    wire _1187;
    wire _1191;
    wire _1200;
    wire [1:0] _1119;
    reg [15:0] _1174;
    wire _1176;
    wire _1204;
    wire [7:0] _1168;
    wire _1170;
    wire _1171;
    wire _1167;
    wire _1172;
    wire [7:0] _1161;
    wire [7:0] _1159;
    wire [7:0] _1160;
    wire [7:0] _1162;
    wire _1164;
    wire _1165;
    wire _1173;
    wire _1205;
    wire _1210;
    wire _1246;
    wire _1247;
    wire _1251;
    wire f_fire3;
    wire [7:0] _753;
    wire _755;
    wire _741;
    wire _737;
    wire _738;
    wire _735;
    wire _739;
    wire _742;
    wire [3:0] _732;
    wire _734;
    wire _743;
    wire _730;
    wire _726;
    wire _727;
    wire _724;
    wire _728;
    wire _731;
    wire _722;
    reg [2:0] _716;
    wire [15:0] _717;
    wire _718;
    wire _712;
    wire _719;
    wire _710;
    wire _720;
    wire _723;
    wire [1:0] _709;
    reg _744;
    wire _708;
    wire _745;
    wire _700;
    wire [3:0] _643;
    reg _699;
    wire _701;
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
    wire [2:0] _6473;
    wire [5:0] _3886;
    wire [5:0] _3873;
    wire [5:0] _112;
    reg [5:0] _3872;
    wire _3876;
    wire [5:0] _3877;
    wire [5:0] _3878;
    wire [5:0] _3887;
    wire _3874;
    wire [5:0] _3888;
    wire [5:0] _3889;
    wire [5:0] _113;
    reg [5:0] _1265;
    wire [5:0] _3882;
    wire [5:0] _3881;
    wire [5:0] _3880;
    wire [5:0] _3879;
    reg [5:0] _3883;
    wire _3884;
    wire _3885;
    wire [2:0] _6469;
    wire _6464;
    wire [2:0] _6466;
    wire [7:0] _2651;
    wire _2653;
    wire _2654;
    wire _2649;
    wire _2650;
    wire f_unexp_now;
    wire _3893;
    wire _3894;
    wire _3896;
    wire _3897;
    wire _3892;
    wire _3890;
    wire _3898;
    wire _114;
    reg _2646;
    wire _2647;
    wire [15:0] _6455;
    wire [15:0] _6456;
    wire _6452;
    wire _6453;
    wire _6454;
    wire [15:0] _6457;
    wire [2:0] _6397;
    wire [2:0] _6395;
    wire [2:0] _6394;
    wire [2:0] _6393;
    wire [2:0] _6392;
    wire [7:0] _1062;
    wire _1064;
    wire _1055;
    wire _1051;
    wire _1052;
    wire _1049;
    wire _1053;
    wire _1056;
    wire [3:0] _1046;
    wire _1048;
    wire _1057;
    wire _1044;
    wire _1040;
    wire _1041;
    wire _1038;
    wire _1042;
    wire _1045;
    wire _1036;
    reg [2:0] _1030;
    wire [15:0] _1031;
    wire _1032;
    wire _1026;
    wire _1033;
    wire _1024;
    wire _1034;
    wire _1037;
    wire [1:0] _1023;
    reg _1058;
    wire _1022;
    wire _1059;
    wire _1019;
    wire [3:0] _1017;
    reg _1018;
    wire _1020;
    wire [15:0] _1012;
    wire _1014;
    wire [15:0] _1003;
    wire [16:0] _1004;
    wire [16:0] _1005;
    reg [16:0] _1008;
    wire _1009;
    wire _1010;
    wire [15:0] _999;
    wire _1001;
    wire _983;
    wire [2:0] _985;
    wire _980;
    wire [2:0] _982;
    wire _986;
    wire [2:0] _987;
    wire _975;
    wire [2:0] _977;
    wire _972;
    wire [2:0] _974;
    wire _978;
    wire [2:0] _979;
    wire _988;
    wire [2:0] _989;
    wire _965;
    wire [2:0] _967;
    wire _962;
    wire [2:0] _964;
    wire _968;
    wire [2:0] _969;
    wire _957;
    wire [2:0] _959;
    wire [7:0] _953;
    wire _954;
    wire [2:0] _956;
    wire _960;
    wire [2:0] _961;
    wire _970;
    wire [2:0] _971;
    wire _990;
    wire [2:0] _991;
    wire [16:0] _992;
    wire [111:0] _949;
    wire [15:0] _950;
    wire [16:0] _951;
    wire [16:0] _993;
    reg [16:0] _996;
    wire [16:0] _948;
    wire _997;
    wire _998;
    wire _1002;
    wire _1011;
    wire [1:0] _944;
    reg [15:0] _945;
    wire _947;
    wire _1015;
    wire [7:0] _938;
    wire _940;
    wire _941;
    wire _937;
    wire _942;
    wire [7:0] _931;
    wire [7:0] _929;
    wire [7:0] _930;
    wire [7:0] _932;
    wire _934;
    wire _935;
    wire _943;
    wire _1016;
    wire _1021;
    wire _1060;
    wire _1061;
    wire _1065;
    wire f_fire2;
    wire [1:0] _1069;
    wire [1:0] f_policy;
    wire _788;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _778;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _772;
    wire [7:0] _766;
    wire [7:0] f_chgmask0;
    wire [7:0] _760;
    wire [7:0] f_watch;
    wire [7:0] _761;
    wire [7:0] _767;
    wire [7:0] _773;
    wire [7:0] f_relevant;
    wire [7:0] _780;
    wire _782;
    wire _783;
    wire f_amb_now;
    wire _785;
    wire _789;
    wire [7:0] _751;
    wire [7:0] _3903;
    wire [7:0] _3904;
    wire _3900;
    wire [7:0] _3902;
    wire _3899;
    wire [7:0] _3905;
    wire [7:0] _3907;
    wire [7:0] _115;
    reg [7:0] _750;
    wire [7:0] f_multi_eff;
    wire [7:0] _924;
    wire _926;
    wire _917;
    wire _913;
    wire _914;
    wire _911;
    wire _915;
    wire _918;
    wire [3:0] _908;
    wire _910;
    wire _919;
    wire _906;
    wire _902;
    wire _903;
    wire _900;
    wire _904;
    wire _907;
    wire _898;
    reg [2:0] _892;
    wire [15:0] _893;
    wire _894;
    wire _888;
    wire _895;
    wire _886;
    wire _896;
    wire _899;
    wire [1:0] _885;
    reg _920;
    wire [1:0] _3908;
    wire [1:0] _3909;
    wire [1:0] _116;
    reg [1:0] _705;
    wire _707;
    wire _884;
    wire _921;
    wire _881;
    wire _3913;
    wire _3911;
    wire _3914;
    wire _3916;
    wire _3918;
    wire _117;
    reg _698;
    wire [15:0] _3933;
    wire [15:0] _3941;
    wire _3943;
    wire _3920;
    wire _3944;
    wire _3946;
    wire _3947;
    wire _3948;
    wire _3949;
    wire _3951;
    wire _3953;
    wire _118;
    reg _695;
    wire _3961;
    wire _3962;
    wire [4:0] _3957;
    wire _3959;
    wire _3954;
    wire _3956;
    wire _3960;
    wire _3963;
    wire [7:0] _3964;
    wire [7:0] _3965;
    wire [7:0] _119;
    reg [7:0] _3939;
    wire _3973;
    wire _3974;
    wire [4:0] _3969;
    wire _3971;
    wire _3966;
    wire _3968;
    wire _3972;
    wire _3975;
    wire [7:0] _3976;
    wire [7:0] _3977;
    wire [7:0] _120;
    reg [7:0] _3936;
    wire [15:0] _3940;
    wire _3985;
    wire _3986;
    wire [4:0] _3981;
    wire _3983;
    wire _3978;
    wire _3980;
    wire _3984;
    wire _3987;
    wire [7:0] _3988;
    wire [7:0] _3989;
    wire [7:0] _121;
    reg [7:0] _3931;
    wire _3997;
    wire _3998;
    wire [4:0] _3993;
    wire _3995;
    wire _3990;
    wire _3992;
    wire _3996;
    wire _3999;
    wire [7:0] _4000;
    wire [7:0] _4001;
    wire [7:0] _122;
    reg [7:0] _3928;
    wire [15:0] _3932;
    wire [15:0] _4040;
    wire [15:0] _4041;
    wire [15:0] _4042;
    wire _4044;
    wire _4015;
    wire _4016;
    wire _4018;
    wire _4019;
    wire _4020;
    wire _4021;
    wire _4023;
    wire _123;
    reg g_crc_bad;
    wire _4017;
    wire _4034;
    wire [5:0] _4032;
    wire _4033;
    wire _4035;
    wire _4036;
    wire _4037;
    wire _4038;
    wire _4039;
    wire _4027;
    wire _4025;
    wire _4024;
    wire _4026;
    wire _4028;
    wire _124;
    reg g_resid_chk;
    wire _4045;
    wire _4047;
    wire _4049;
    wire _125;
    reg _692;
    wire _4053;
    wire _4051;
    wire _4054;
    wire _4056;
    wire _4058;
    wire _126;
    reg _684;
    wire [15:0] _4073;
    wire [15:0] _4081;
    wire _4083;
    wire _4060;
    wire _4084;
    wire _4086;
    wire _4087;
    wire _4088;
    wire _4089;
    wire _4091;
    wire _4093;
    wire _127;
    reg _681;
    wire _4101;
    wire _4102;
    wire [4:0] _4097;
    wire _4099;
    wire _4094;
    wire _4096;
    wire _4100;
    wire _4103;
    wire [7:0] _4104;
    wire [7:0] _4105;
    wire [7:0] _128;
    reg [7:0] _4079;
    wire _4113;
    wire _4114;
    wire [4:0] _4109;
    wire _4111;
    wire _4106;
    wire _4108;
    wire _4112;
    wire _4115;
    wire [7:0] _4116;
    wire [7:0] _4117;
    wire [7:0] _129;
    reg [7:0] _4076;
    wire [15:0] _4080;
    wire _4125;
    wire _4126;
    wire [4:0] _4121;
    wire _4123;
    wire _4118;
    wire _4120;
    wire _4124;
    wire _4127;
    wire [7:0] _4128;
    wire [7:0] _4129;
    wire [7:0] _130;
    reg [7:0] _4071;
    wire _4137;
    wire _4138;
    wire [4:0] _4133;
    wire _4135;
    wire _4130;
    wire _4132;
    wire _4136;
    wire _4139;
    wire [7:0] _4140;
    wire [7:0] _4141;
    wire [7:0] _131;
    reg [7:0] _4068;
    wire [15:0] _4072;
    wire [15:0] _4180;
    wire [15:0] _4181;
    wire [15:0] _4182;
    wire _4184;
    wire _4155;
    wire _4156;
    wire _4158;
    wire _4159;
    wire _4160;
    wire _4161;
    wire _4163;
    wire _132;
    reg g_crc_bad_0;
    wire _4157;
    wire _4174;
    wire _4173;
    wire _4175;
    wire _4176;
    wire _4177;
    wire _4178;
    wire _4179;
    wire _4167;
    wire _4165;
    wire _4164;
    wire _4166;
    wire _4168;
    wire _133;
    reg g_resid_chk_0;
    wire _4185;
    wire _4187;
    wire _4189;
    wire _134;
    reg _678;
    wire _4191;
    wire [7:0] _4192;
    wire [7:0] _4193;
    wire [7:0] _135;
    reg [7:0] _668;
    wire [6:0] _669;
    wire [6:0] _665;
    wire _670;
    wire [15:0] _662;
    wire _4198;
    wire _4197;
    wire _4199;
    wire _4196;
    wire _4200;
    wire _4195;
    wire _4201;
    wire [14:0] _4194;
    wire [15:0] _4202;
    wire [15:0] _136;
    reg [15:0] _663;
    wire _664;
    wire [5:0] _659;
    wire [5:0] _4221;
    wire [5:0] _4219;
    wire [5:0] _4222;
    wire _2743;
    wire _2744;
    wire _4204;
    wire _3816;
    wire _3817;
    wire _4205;
    wire _4208;
    wire _137;
    reg _2741;
    wire _2745;
    wire _2731;
    wire _4215;
    wire _4211;
    wire _4209;
    wire _4210;
    wire _4212;
    wire _4216;
    wire f_rx_push;
    wire _2732;
    wire _4217;
    wire [5:0] _4223;
    reg [5:0] _4226;
    wire [5:0] _139;
    wire _660;
    wire _656;
    wire [6:0] _6208;
    wire [7:0] _6209;
    wire _6206;
    wire _6205;
    wire _6204;
    wire _6203;
    wire _6202;
    wire _6201;
    wire _6200;
    wire _6199;
    wire [7:0] _6207;
    wire [5:0] _6191;
    wire [5:0] _6189;
    wire [5:0] _6192;
    wire _3324;
    wire _4250;
    wire _4247;
    wire _4232;
    wire _140;
    reg _3706;
    wire _4248;
    wire _3319;
    wire _3320;
    wire _2144;
    wire [2:0] _2138;
    wire _2133;
    wire g_tx_bit;
    wire _2134;
    wire _2135;
    wire _2136;
    wire [2:0] _2139;
    wire _2141;
    wire _2142;
    wire _2103;
    wire _2143;
    wire _2145;
    reg _2148;
    wire _2099;
    wire [5:0] _2086;
    wire _2091;
    wire _2092;
    wire [9:0] _2082;
    wire _2084;
    wire _2085;
    wire _2093;
    wire _6173;
    wire _6174;
    wire _6175;
    wire [1:0] _6178;
    wire _6166;
    wire _6167;
    wire _6168;
    wire _6169;
    wire [1:0] _6171;
    wire [2:0] _6152;
    wire [2:0] _6149;
    wire _6145;
    wire _6143;
    wire _6144;
    wire _6146;
    wire [2:0] _6150;
    wire _6141;
    wire [2:0] _6153;
    wire _6154;
    wire [2:0] _6135;
    wire _6131;
    wire _6129;
    wire _6130;
    wire _6132;
    wire [2:0] _6136;
    wire _6127;
    wire [2:0] _6138;
    wire _6139;
    wire _6155;
    wire _6156;
    wire _6157;
    wire _6123;
    wire _6121;
    wire _6124;
    wire [15:0] _6116;
    wire _6117;
    wire _6114;
    wire _6118;
    wire _6112;
    wire _6113;
    wire _6119;
    wire _6125;
    wire _6158;
    wire [1:0] _6160;
    wire [1:0] _6162;
    wire [1:0] _6108;
    wire _6102;
    wire [1:0] _6104;
    wire [1:0] _6106;
    wire [1:0] _6109;
    wire _4471;
    wire _4472;
    wire _141;
    reg _4235;
    wire _4484;
    wire _4482;
    wire _4483;
    reg _4485;
    wire _4486;
    wire _4487;
    wire _4479;
    wire _4476;
    wire _4473;
    wire _4474;
    wire _4477;
    wire _4478;
    wire _4480;
    wire _4488;
    wire _4490;
    wire _4492;
    wire _4494;
    wire _4496;
    wire _142;
    reg f_lane0_out;
    wire _3575;
    wire _3576;
    wire _2020;
    wire _2017;
    wire [13:0] _2008;
    wire [15:0] _2009;
    wire [14:0] _2005;
    wire [15:0] _2006;
    wire [15:0] _2010;
    wire [14:0] _2002;
    wire [15:0] _2003;
    wire _2000;
    wire [15:0] _2011;
    reg [15:0] _2014;
    wire _2015;
    wire _1999;
    wire _2016;
    wire _2018;
    wire _2021;
    wire _2044;
    wire _3571;
    wire _3572;
    wire _3568;
    wire _3566;
    wire _6076;
    wire _6077;
    wire _6078;
    wire [1:0] _6081;
    wire _6069;
    wire _6070;
    wire _6071;
    wire _6072;
    wire [1:0] _6074;
    wire [2:0] _6055;
    wire [2:0] _6052;
    wire _6048;
    wire _6046;
    wire _6047;
    wire _6049;
    wire [2:0] _6053;
    wire _6044;
    wire [2:0] _6056;
    wire _6057;
    wire [2:0] _6038;
    wire _6034;
    wire _6032;
    wire _6033;
    wire _6035;
    wire [2:0] _6039;
    wire _6030;
    wire [2:0] _6041;
    wire _6042;
    wire _6058;
    wire _6059;
    wire _6060;
    wire _6026;
    wire _6024;
    wire _6027;
    wire [15:0] _6019;
    wire _6020;
    wire _6017;
    wire _6021;
    wire _6015;
    wire _6016;
    wire _6022;
    wire _6028;
    wire _6061;
    wire [1:0] _6063;
    wire [1:0] _6065;
    wire [1:0] _6011;
    wire _6005;
    wire [1:0] _6007;
    wire [1:0] _6009;
    wire [1:0] _6012;
    wire _4527;
    wire _4528;
    wire _143;
    reg _4499;
    wire _4540;
    wire _4538;
    wire _4539;
    reg _4541;
    wire _4542;
    wire _4543;
    wire _4535;
    wire _4532;
    wire _4529;
    wire _4530;
    wire _4533;
    wire _4534;
    wire _4536;
    wire _4544;
    wire _4546;
    wire _4548;
    wire _4550;
    wire _4552;
    wire _144;
    reg f_lane1_out;
    wire _3614;
    wire _3615;
    wire _3610;
    wire _3611;
    wire _3607;
    wire _3605;
    wire _3603;
    wire _3604;
    wire _3606;
    wire _3608;
    wire _3612;
    wire _3613;
    wire _3616;
    wire [1:0] _6014;
    wire _1627;
    wire _1624;
    wire [13:0] _1615;
    wire [15:0] _1616;
    wire [14:0] _1612;
    wire [15:0] _1613;
    wire [15:0] _1617;
    wire [14:0] _1609;
    wire [15:0] _1610;
    wire _1607;
    wire [15:0] _1618;
    reg [15:0] _1621;
    wire _1622;
    wire _1606;
    wire _1623;
    wire _1598;
    wire [17:0] _1575;
    wire [18:0] _1571;
    wire [18:0] _1569;
    reg [18:0] _1572;
    wire _1573;
    wire _1574;
    wire [18:0] _1576;
    wire [17:0] _1567;
    wire _1565;
    wire _1566;
    wire [18:0] _1568;
    wire _1577;
    wire [17:0] _1562;
    wire _1557;
    wire _1556;
    wire _1558;
    wire [16:0] _1552;
    wire _1545;
    wire [1:0] _1546;
    wire [3:0] _1547;
    wire [7:0] _1548;
    wire [15:0] _1549;
    wire [16:0] _1550;
    wire [16:0] _1543;
    wire [16:0] _1551;
    wire _1536;
    wire _5953;
    wire _5950;
    wire _5951;
    wire _5952;
    wire _1601;
    wire _1602;
    wire [15:0] _1542;
    wire [15:0] _5936;
    wire [15:0] _5937;
    wire [15:0] _5938;
    wire [15:0] _5940;
    wire [15:0] _5942;
    wire _4599;
    wire [16:0] _4591;
    reg [16:0] _4594;
    wire [16:0] _4586;
    wire [16:0] _4585;
    wire [16:0] _4587;
    reg [16:0] _4590;
    wire _4563;
    wire _4564;
    wire [4:0] _4559;
    wire _4561;
    wire _4556;
    wire _4558;
    wire _4562;
    wire _4565;
    wire [7:0] _4566;
    wire [7:0] _4567;
    wire [7:0] _145;
    reg [7:0] _4555;
    wire [8:0] _4603;
    wire [7:0] _4605;
    wire [7:0] _4606;
    wire [7:0] _4607;
    wire [7:0] _4609;
    wire [7:0] _146;
    reg [7:0] _4576;
    wire [8:0] _4602;
    wire [8:0] _4604;
    wire _4610;
    wire _4611;
    wire _4612;
    wire _4614;
    wire _147;
    reg g_extra;
    wire [16:0] _4595;
    wire [16:0] _4581;
    wire _4596;
    wire _4579;
    wire _4578;
    wire _4580;
    wire _4597;
    wire _4600;
    wire _4577;
    wire _4601;
    wire [15:0] _5944;
    wire _4572;
    wire _5921;
    wire _5914;
    wire _3524;
    wire _3517;
    wire [2:0] _1663;
    wire [2:0] _5891;
    wire [2:0] _5892;
    wire [2:0] _5887;
    wire _5883;
    wire _5881;
    wire _5882;
    wire _5884;
    wire [2:0] _5888;
    wire _5879;
    wire [2:0] _5893;
    wire [2:0] _5894;
    wire [2:0] _5873;
    wire [2:0] _5874;
    wire [2:0] _5869;
    wire _5865;
    wire _5863;
    wire _5864;
    wire _5866;
    wire [2:0] _5870;
    wire _5861;
    wire [2:0] _5875;
    wire [7:0] _4634;
    wire [7:0] _4635;
    wire [7:0] _148;
    reg [7:0] g_lim;
    wire [15:0] _1685;
    wire _4643;
    wire _4644;
    wire [4:0] _4639;
    wire _4641;
    wire _4636;
    wire _4638;
    wire _4642;
    wire _4645;
    wire [7:0] _4646;
    wire [7:0] _4647;
    wire [7:0] _149;
    reg [7:0] _1679;
    wire _4655;
    wire _4656;
    wire [4:0] _4651;
    wire _4653;
    wire _4648;
    wire _4650;
    wire _4654;
    wire _4657;
    wire [7:0] _4658;
    wire [7:0] _4659;
    wire [7:0] _150;
    reg [7:0] _1676;
    wire [15:0] _1680;
    wire [14:0] _3924;
    wire [15:0] _3925;
    wire [15:0] _4660;
    wire [15:0] _4661;
    wire [15:0] _4662;
    wire [15:0] _4664;
    wire [15:0] _151;
    reg [15:0] g_sr;
    wire [3:0] _4626;
    wire _4672;
    wire _4673;
    wire [4:0] _4668;
    wire _4670;
    wire _4665;
    wire _4667;
    wire _4671;
    wire _4674;
    wire [7:0] _4675;
    wire [7:0] _4676;
    wire [7:0] _152;
    reg [7:0] _4624;
    wire [3:0] _4625;
    wire _4627;
    wire [3:0] _4628;
    wire [7:0] _4630;
    wire [7:0] _4620;
    wire [7:0] _4631;
    wire [15:0] _4632;
    wire _4633;
    wire _4702;
    wire [5:0] _4684;
    wire _4689;
    wire [9:0] _4680;
    wire _4682;
    wire _4678;
    wire _4677;
    wire _4679;
    wire _4683;
    wire _4690;
    wire _4692;
    wire _4693;
    wire _4694;
    wire _4695;
    wire _4696;
    wire _4698;
    wire _4700;
    wire _153;
    reg g_len_cap;
    wire _4703;
    wire _4705;
    wire _154;
    reg g_len_known;
    wire [15:0] _1686;
    wire [15:0] _5853;
    wire [15:0] _5854;
    wire [15:0] _5855;
    wire _5828;
    wire _4523;
    wire _4522;
    wire _4521;
    wire _4520;
    wire _4519;
    wire _4518;
    wire _4517;
    wire _4513;
    wire _4512;
    wire _4511;
    wire _4510;
    wire _4509;
    wire _4508;
    wire _4507;
    wire [7:0] _4709;
    wire [7:0] _155;
    reg [7:0] _4708;
    wire [7:0] _156;
    wire _4442;
    wire _4443;
    reg [7:0] _4444;
    wire _4436;
    wire _4437;
    reg [7:0] _4438;
    wire _4430;
    wire _4431;
    reg [7:0] _4432;
    wire _4424;
    wire _4425;
    reg [7:0] _4426;
    wire _4418;
    wire _4419;
    reg [7:0] _4420;
    wire _4412;
    wire _4413;
    reg [7:0] _4414;
    wire _4406;
    wire _4407;
    reg [7:0] _4408;
    wire _4400;
    wire _4401;
    reg [7:0] _4402;
    wire _4394;
    wire _4395;
    reg [7:0] _4396;
    wire _4388;
    wire _4389;
    reg [7:0] _4390;
    wire _4382;
    wire _4383;
    reg [7:0] _4384;
    wire _4376;
    wire _4377;
    reg [7:0] _4378;
    wire _4370;
    wire _4371;
    reg [7:0] _4372;
    wire _4364;
    wire _4365;
    reg [7:0] _4366;
    wire _4358;
    wire _4359;
    reg [7:0] _4360;
    wire _4352;
    wire _4353;
    reg [7:0] _4354;
    wire _4346;
    wire _4347;
    reg [7:0] _4348;
    wire _4340;
    wire _4341;
    reg [7:0] _4342;
    wire _4334;
    wire _4335;
    reg [7:0] _4336;
    wire _4328;
    wire _4329;
    reg [7:0] _4330;
    wire _4322;
    wire _4323;
    reg [7:0] _4324;
    wire _4316;
    wire _4317;
    reg [7:0] _4318;
    wire _4310;
    wire _4311;
    reg [7:0] _4312;
    wire _4304;
    wire _4305;
    reg [7:0] _4306;
    wire _4298;
    wire _4299;
    reg [7:0] _4300;
    wire _4292;
    wire _4293;
    reg [7:0] _4294;
    wire _4286;
    wire _4287;
    reg [7:0] _4288;
    wire _4280;
    wire _4281;
    reg [7:0] _4282;
    wire _4274;
    wire _4275;
    reg [7:0] _4276;
    wire _4268;
    wire _4269;
    reg [7:0] _4270;
    wire _4262;
    wire _4263;
    reg [7:0] _4264;
    wire [4:0] _4711;
    wire [4:0] _4712;
    wire [4:0] _157;
    reg [4:0] _4254;
    wire _4256;
    wire _4257;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4720;
    wire [7:0] _4718;
    wire [7:0] _4721;
    wire [7:0] _158;
    reg [7:0] _4717;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4762;
    wire [7:0] _4729;
    wire [7:0] _4727;
    wire [7:0] _4730;
    wire [7:0] _159;
    reg [7:0] _4726;
    wire [6:0] _4747;
    wire [7:0] _4748;
    wire [6:0] _4745;
    wire _4743;
    wire _4742;
    wire _4741;
    wire _4740;
    wire _4739;
    wire _4738;
    wire _4737;
    wire _4736;
    wire [2:0] _4734;
    wire [2:0] _4733;
    wire [2:0] _4732;
    wire [2:0] _4731;
    reg [2:0] _4735;
    reg _4744;
    wire [7:0] _4746;
    reg [7:0] _4749;
    wire [7:0] _4750;
    wire [7:0] _160;
    reg [7:0] _655;
    wire _4728;
    wire _4754;
    wire _4722;
    wire _4723;
    wire _4752;
    wire [1:0] _3403;
    wire [1:0] _3402;
    wire [1:0] _3401;
    wire [1:0] _3400;
    reg [1:0] _3404;
    wire [1:0] _3406;
    wire _3408;
    wire _3409;
    reg f_eng_push;
    wire _3418;
    wire _3415;
    wire _3416;
    wire _3414;
    wire _3417;
    wire _3419;
    wire _4755;
    wire _161;
    reg _3399;
    wire [7:0] _4761;
    wire _4719;
    wire _4759;
    wire _3358;
    wire _3359;
    wire _3360;
    wire _4713;
    wire _4714;
    wire _4757;
    wire _4760;
    wire _162;
    reg _3357;
    wire _3363;
    wire _3362;
    wire _3364;
    wire [7:0] _4763;
    wire [7:0] _4764;
    wire [7:0] _163;
    wire [7:0] _164;
    wire _4228;
    wire _4229;
    wire [7:0] _4765;
    wire [7:0] _165;
    reg [7:0] _4243;
    wire [7:0] _4244;
    reg [7:0] _4258;
    wire [4:0] _5576;
    wire _5573;
    wire _3526;
    wire _3527;
    wire _3528;
    wire _3529;
    wire _3510;
    wire _3511;
    wire _3512;
    wire _3508;
    wire _3501;
    wire [2:0] _2056;
    wire [2:0] _5180;
    wire [2:0] _5181;
    wire [2:0] _5176;
    wire _5172;
    wire _5170;
    wire _5171;
    wire _5173;
    wire [2:0] _5177;
    wire _5168;
    wire [2:0] _5182;
    wire [2:0] _5183;
    wire [2:0] _5162;
    wire [2:0] _5163;
    wire [2:0] _5158;
    wire _5154;
    wire _5152;
    wire _5153;
    wire _5155;
    wire [2:0] _5159;
    wire _5150;
    wire [2:0] _5164;
    wire [7:0] _4785;
    wire [7:0] _4786;
    wire [7:0] _166;
    reg [7:0] g_lim_0;
    wire [15:0] _2078;
    wire _4794;
    wire _4795;
    wire [4:0] _4790;
    wire _4792;
    wire _4787;
    wire _4789;
    wire _4793;
    wire _4796;
    wire [7:0] _4797;
    wire [7:0] _4798;
    wire [7:0] _167;
    reg [7:0] _2072;
    wire _4806;
    wire _4807;
    wire [4:0] _4802;
    wire _4804;
    wire _4799;
    wire _4801;
    wire _4805;
    wire _4808;
    wire [7:0] _4809;
    wire [7:0] _4810;
    wire [7:0] _168;
    reg [7:0] _2069;
    wire [15:0] _2073;
    wire [14:0] _4064;
    wire [15:0] _4065;
    wire [15:0] _4811;
    wire [15:0] _4812;
    wire [15:0] _4813;
    wire [15:0] _4815;
    wire [15:0] _169;
    reg [15:0] g_sr_0;
    wire [3:0] _4777;
    wire _4823;
    wire _4824;
    wire [4:0] _4819;
    wire _4821;
    wire _4816;
    wire _4818;
    wire _4822;
    wire _4825;
    wire [7:0] _4826;
    wire [7:0] _4827;
    wire [7:0] _170;
    reg [7:0] _4775;
    wire [3:0] _4776;
    wire _4778;
    wire [3:0] _4779;
    wire [7:0] _4781;
    wire [5:0] _2090;
    wire [7:0] _4771;
    wire [7:0] _4782;
    wire [15:0] _4783;
    wire _4784;
    wire _4853;
    wire [5:0] _4835;
    wire _4840;
    wire [9:0] _4831;
    wire _4833;
    wire _4829;
    wire _4828;
    wire _4830;
    wire _4834;
    wire _4841;
    wire _4843;
    wire _4844;
    wire _4845;
    wire _4846;
    wire _4847;
    wire _4849;
    wire _4851;
    wire _171;
    reg g_len_cap_0;
    wire _4854;
    wire _4856;
    wire _172;
    reg g_len_known_0;
    wire [15:0] _2079;
    wire [15:0] _5142;
    wire [15:0] _5143;
    wire [15:0] _5144;
    wire _5117;
    wire _4467;
    wire _4466;
    wire _4465;
    wire _4464;
    wire _4463;
    wire _4462;
    wire _4461;
    wire _4457;
    wire _4456;
    wire _4455;
    wire _4454;
    wire _4453;
    wire _4452;
    wire _4451;
    wire [7:0] _2728;
    wire [7:0] _2727;
    wire [7:0] _2726;
    wire [7:0] _2725;
    wire [7:0] _2724;
    wire [7:0] _2723;
    wire [7:0] _2722;
    wire [7:0] _2721;
    wire [7:0] _2720;
    wire [7:0] _2719;
    wire [7:0] _2718;
    wire [7:0] _2717;
    wire [7:0] _2716;
    wire [7:0] _2715;
    wire [7:0] _2714;
    wire [7:0] _2713;
    reg [11:0] _2229;
    wire [11:0] _2392;
    wire [11:0] _4857;
    wire [11:0] _4858;
    wire [11:0] _173;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2393;
    wire [11:0] _2389;
    wire [11:0] _4859;
    wire [11:0] _4860;
    wire [11:0] _174;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2390;
    wire [11:0] _4861;
    wire [11:0] _175;
    reg [11:0] _2228;
    wire [11:0] _2391;
    wire [11:0] _2394;
    wire [11:0] _2395;
    wire [3:0] _4862;
    wire [3:0] _176;
    reg [3:0] _2712;
    reg [7:0] _2729;
    wire [7:0] _4866;
    wire [7:0] _177;
    reg [7:0] _4865;
    wire [7:0] _178;
    wire _4236;
    wire _4237;
    wire [7:0] _4446;
    wire _179;
    wire _3506;
    wire _3504;
    wire _3505;
    wire _3507;
    wire [7:0] _4448;
    wire [6:0] _2215;
    wire [7:0] _2216;
    wire [6:0] _2195;
    wire [7:0] _2214;
    wire [7:0] _2217;
    wire [7:0] _4871;
    wire [7:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _4874;
    wire [7:0] _4867;
    wire [7:0] _4868;
    wire [7:0] _4869;
    wire [7:0] _4870;
    wire [7:0] _4875;
    wire [7:0] _180;
    reg [7:0] g_byte;
    wire [7:0] _4449;
    wire _4450;
    wire [7:0] _4458;
    wire _2194;
    wire [7:0] _4459;
    wire _4460;
    wire [2:0] _4883;
    wire [2:0] _4884;
    wire [2:0] _4885;
    wire [2:0] _4886;
    wire [2:0] _4887;
    wire [2:0] _4877;
    wire [2:0] _4878;
    wire [2:0] _4879;
    wire [2:0] _4880;
    wire [2:0] _4881;
    wire [2:0] _4888;
    wire [2:0] _4890;
    wire [2:0] _181;
    reg [2:0] g_bitpos;
    reg _4468;
    wire _4153;
    wire _4901;
    wire _4902;
    wire [4:0] _4897;
    wire _4899;
    wire _4894;
    wire _4896;
    wire _4900;
    wire _4903;
    wire [7:0] _4904;
    wire [7:0] _4905;
    wire [7:0] _182;
    reg [7:0] _4893;
    wire _4916;
    wire _4917;
    wire [4:0] _4912;
    wire _4914;
    wire _4909;
    wire _4911;
    wire _4915;
    wire _4918;
    wire [7:0] _4919;
    wire [7:0] _4920;
    wire [7:0] _183;
    reg [7:0] _4908;
    wire _4931;
    wire _4932;
    wire [4:0] _4927;
    wire _4929;
    wire _4924;
    wire _4926;
    wire _4930;
    wire _4933;
    wire [7:0] _4934;
    wire [7:0] _4935;
    wire [7:0] _184;
    reg [7:0] _4923;
    wire _4946;
    wire _4947;
    wire [4:0] _4942;
    wire _4944;
    wire _4939;
    wire _4941;
    wire _4945;
    wire _4948;
    wire [7:0] _4949;
    wire [7:0] _4950;
    wire [7:0] _185;
    reg [7:0] _4938;
    wire [31:0] _5111;
    wire [30:0] _5104;
    wire [31:0] _5106;
    wire _5097;
    wire _5098;
    wire [31:0] _5100;
    wire [30:0] _5094;
    wire [31:0] _5096;
    wire [31:0] _5101;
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
    wire [7:0] _186;
    reg [7:0] _4838;
    wire [5:0] _4839;
    wire [5:0] _5090;
    wire _5091;
    wire _5092;
    wire [9:0] _5085;
    wire _5087;
    wire _5088;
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
    wire [7:0] _187;
    reg [7:0] _2089;
    wire _4059;
    wire _5084;
    wire _5089;
    wire _5093;
    wire [31:0] _5102;
    wire [31:0] _5103;
    wire _4985;
    wire _4986;
    wire [4:0] _4981;
    wire _4983;
    wire _4978;
    wire _4980;
    wire _4984;
    wire _4987;
    wire [7:0] _4988;
    wire [7:0] _4989;
    wire [7:0] _188;
    reg [7:0] _4977;
    wire [5:0] _5004;
    wire [5:0] _4999;
    wire [5:0] _5000;
    wire [5:0] _5001;
    wire [5:0] _5002;
    wire [5:0] _4993;
    wire [5:0] _4994;
    wire [5:0] _4995;
    wire [5:0] _4996;
    wire [5:0] _4997;
    wire [5:0] _5003;
    wire [5:0] _5005;
    wire [5:0] _5007;
    wire [5:0] _189;
    reg [5:0] g_left;
    wire _2129;
    wire _2130;
    wire _4146;
    wire _4145;
    wire _4147;
    wire _4148;
    wire [31:0] _5107;
    wire _2059;
    wire [31:0] _5108;
    wire [31:0] _5109;
    wire _5018;
    wire _5019;
    wire [4:0] _5014;
    wire _5016;
    wire _5011;
    wire _5013;
    wire _5017;
    wire _5020;
    wire [7:0] _5021;
    wire [7:0] _5022;
    wire [7:0] _190;
    reg [7:0] _5010;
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
    wire [7:0] _191;
    reg [7:0] _5025;
    wire _5048;
    wire _5049;
    wire [4:0] _5044;
    wire _5046;
    wire _5041;
    wire _5043;
    wire _5047;
    wire _5050;
    wire [7:0] _5051;
    wire [7:0] _5052;
    wire [7:0] _192;
    reg [7:0] _5040;
    wire _5063;
    wire _5064;
    wire [4:0] _5059;
    wire _5061;
    wire _5056;
    wire _5058;
    wire _5062;
    wire _5065;
    wire [7:0] _5066;
    wire [7:0] _5067;
    wire [7:0] _193;
    reg [7:0] _5055;
    wire [31:0] _5077;
    wire _5074;
    wire _5075;
    wire [31:0] _5078;
    wire [30:0] _5071;
    wire [31:0] _5073;
    wire [31:0] _5079;
    wire [30:0] _5068;
    wire [31:0] _5070;
    wire [31:0] _5080;
    wire [31:0] _5081;
    wire [31:0] _5082;
    wire [31:0] _5083;
    wire [31:0] _5110;
    wire [31:0] _5112;
    wire [31:0] _5114;
    wire [31:0] _194;
    reg [31:0] g_crc;
    wire _4152;
    wire _4154;
    wire _4469;
    wire _4470;
    wire _5115;
    wire _5116;
    wire _5118;
    wire _5120;
    wire _195;
    reg g_last;
    wire _3589;
    wire _3586;
    wire _3590;
    wire _5122;
    wire _5123;
    wire _5124;
    wire _5126;
    wire _196;
    reg g_prev;
    wire _2212;
    wire _5127;
    wire _5128;
    wire _197;
    reg _2208;
    wire _2204;
    wire _5130;
    wire _5132;
    wire _5134;
    wire _198;
    reg _2202;
    wire _2198;
    wire _2199;
    wire _2203;
    wire _2205;
    wire _2209;
    wire _2197;
    wire _2213;
    wire _3591;
    wire _3592;
    wire _3593;
    wire [15:0] _5145;
    wire [15:0] _5136;
    wire [15:0] _5137;
    wire [15:0] _5138;
    wire [15:0] _5139;
    wire [15:0] _5140;
    wire [15:0] _5146;
    wire [15:0] _5148;
    wire [15:0] _199;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2124;
    wire _2131;
    wire [2:0] _5165;
    wire [2:0] _5166;
    wire [2:0] _5184;
    wire [2:0] _5186;
    wire [2:0] _200;
    reg [2:0] g_run;
    wire _2057;
    wire _5194;
    wire _5195;
    wire [4:0] _5190;
    wire _5192;
    wire _5187;
    wire _5189;
    wire _5193;
    wire _5196;
    wire [7:0] _5197;
    wire [7:0] _5198;
    wire [7:0] _201;
    reg [7:0] _2048;
    wire [1:0] _2049;
    wire _2051;
    wire _2052;
    wire _2058;
    wire _3498;
    wire _3499;
    wire _3502;
    wire _2041;
    wire _2042;
    reg _2038;
    wire _2039;
    wire _2031;
    wire _2030;
    wire _2029;
    wire _2028;
    wire _2027;
    wire _2026;
    wire _2025;
    wire _2024;
    wire [2:0] _2023;
    reg _2032;
    reg _2035;
    wire _2040;
    wire _2022;
    wire _2043;
    wire _2119;
    wire _2116;
    wire _1991;
    wire [17:0] _1968;
    wire [18:0] _1962;
    reg [18:0] _1965;
    wire _1966;
    wire _1967;
    wire [18:0] _1969;
    wire [17:0] _1960;
    wire _1958;
    wire _1959;
    wire [18:0] _1961;
    wire _1970;
    wire [17:0] _1955;
    wire _1950;
    wire _1949;
    wire _1951;
    wire [16:0] _1945;
    wire _1938;
    wire [1:0] _1939;
    wire [3:0] _1940;
    wire [7:0] _1941;
    wire [15:0] _1942;
    wire [16:0] _1943;
    wire [16:0] _1936;
    wire [16:0] _1944;
    wire _1929;
    wire _5279;
    wire _5276;
    wire _5277;
    wire _5278;
    wire _1994;
    wire _1995;
    wire [15:0] _1935;
    wire [15:0] _5262;
    wire [15:0] _5263;
    wire [15:0] _5264;
    wire [15:0] _5266;
    wire [15:0] _5268;
    wire _5245;
    wire [16:0] _5237;
    reg [16:0] _5240;
    wire [16:0] _5231;
    wire [16:0] _5233;
    reg [16:0] _5236;
    wire _5209;
    wire _5210;
    wire [4:0] _5205;
    wire _5207;
    wire _5202;
    wire _5204;
    wire _5208;
    wire _5211;
    wire [7:0] _5212;
    wire [7:0] _5213;
    wire [7:0] _202;
    reg [7:0] _5201;
    wire [8:0] _5249;
    wire [7:0] _5251;
    wire [7:0] _5252;
    wire [7:0] _5253;
    wire [7:0] _5255;
    wire [7:0] _203;
    reg [7:0] _5222;
    wire [8:0] _5248;
    wire [8:0] _5250;
    wire _5256;
    wire _5257;
    wire _5258;
    wire _5260;
    wire _204;
    reg g_extra_0;
    wire [16:0] _5241;
    wire [16:0] _5227;
    wire _5242;
    wire _1997;
    wire _1998;
    wire _5225;
    wire _5224;
    wire _5226;
    wire _5243;
    wire _5246;
    wire _5223;
    wire _5247;
    wire [15:0] _5270;
    wire _5218;
    wire _5215;
    wire _5214;
    wire _5216;
    wire _5217;
    wire _5219;
    wire [15:0] _5271;
    wire [15:0] _5273;
    wire [15:0] _205;
    reg [15:0] g_ph;
    wire _1993;
    wire _1923;
    wire _1922;
    wire _1921;
    wire _1920;
    wire _1919;
    wire _1918;
    wire _1917;
    wire _1916;
    reg _1924;
    reg _1927;
    wire _1928;
    wire _1947;
    wire _1948;
    wire _1996;
    wire [17:0] _1987;
    wire _1985;
    wire _1986;
    wire [18:0] _1988;
    wire [17:0] _1983;
    wire [14:0] _1974;
    wire [15:0] _1975;
    reg [15:0] _1978;
    wire [18:0] _1980;
    wire _1981;
    wire _1982;
    wire [18:0] _1984;
    wire _1989;
    wire _5274;
    wire _5275;
    wire _5280;
    wire _5282;
    wire _206;
    reg g_hoff;
    wire _1930;
    wire [16:0] _1946;
    wire [18:0] _1952;
    wire _1953;
    wire _1954;
    wire [18:0] _1956;
    wire [17:0] _1911;
    wire [18:0] _1904;
    wire _5290;
    wire _5291;
    wire [4:0] _5286;
    wire _5288;
    wire _5283;
    wire _5285;
    wire _5289;
    wire _5292;
    wire [7:0] _5293;
    wire [7:0] _5294;
    wire [7:0] _207;
    reg [7:0] _1895;
    wire _5302;
    wire _5303;
    wire [4:0] _5298;
    wire _5300;
    wire _5295;
    wire _5297;
    wire _5301;
    wire _5304;
    wire [7:0] _5305;
    wire [7:0] _5306;
    wire [7:0] _208;
    reg [7:0] _1892;
    wire [15:0] _1896;
    wire [14:0] _1897;
    wire [15:0] _1898;
    wire [18:0] _1899;
    wire [16:0] _1900;
    wire [18:0] _1902;
    wire [18:0] _1905;
    reg [18:0] _1908;
    wire _1909;
    wire _1910;
    wire [18:0] _1912;
    wire _1957;
    wire _1971;
    wire _675;
    wire _1886;
    wire _1885;
    wire _1887;
    wire _1972;
    wire _1990;
    wire _1992;
    wire _2115;
    wire _2117;
    wire _2120;
    wire [1:0] _1879;
    wire _1881;
    wire _1882;
    wire _1883;
    wire _1875;
    reg _1872;
    wire _1865;
    wire _1864;
    wire _1863;
    wire _1862;
    wire _1861;
    wire _1860;
    wire _1859;
    wire _1858;
    wire _5314;
    wire _5315;
    wire [4:0] _5310;
    wire _5312;
    wire _5307;
    wire _5309;
    wire _5313;
    wire _5316;
    wire [7:0] _5317;
    wire [7:0] _5318;
    wire [7:0] _209;
    reg [7:0] _1856;
    wire [2:0] _1857;
    reg _1866;
    reg _1869;
    wire _1873;
    wire _1874;
    wire _1876;
    wire _1884;
    wire _2121;
    wire _1853;
    wire _2122;
    wire _2113;
    wire _5557;
    wire _2339;
    wire _5389;
    wire _5390;
    wire _5386;
    wire _5387;
    wire _5391;
    wire _5393;
    wire _1444;
    wire [11:0] _5344;
    wire [11:0] _5345;
    wire [11:0] _5346;
    wire [11:0] _5347;
    wire [11:0] _5333;
    wire [11:0] _5334;
    wire [11:0] _5348;
    wire [11:0] _210;
    reg [11:0] _5328;
    wire [11:0] _5352;
    wire [11:0] _5353;
    wire [7:0] _5329;
    wire [15:0] _5330;
    wire [11:0] _5331;
    wire [11:0] _5349;
    wire [11:0] _5350;
    wire [11:0] _5351;
    wire [11:0] _5354;
    wire [11:0] _211;
    reg [11:0] _1431;
    wire [12:0] _1432;
    wire _1438;
    wire _1439;
    wire _5360;
    wire _5361;
    wire _5356;
    wire _5358;
    wire _5362;
    wire _212;
    reg _1428;
    wire _5366;
    wire _213;
    reg _5365;
    wire _5367;
    wire _5368;
    wire _214;
    reg _2706;
    wire _5369;
    wire _215;
    wire _1440;
    wire _1441;
    wire _1442;
    wire _5373;
    wire _5374;
    wire _5371;
    wire _5375;
    wire _216;
    reg _5341;
    wire _5342;
    wire _5337;
    wire _5335;
    wire _5338;
    wire _5343;
    wire _5382;
    wire _5383;
    wire _1417;
    wire _1418;
    wire _5378;
    wire _5324;
    wire _5320;
    wire _5321;
    wire _5322;
    wire _5325;
    wire _5380;
    wire _5384;
    wire _217;
    reg _1425;
    wire _1443;
    wire _1445;
    wire _5395;
    wire _5397;
    wire _218;
    reg _2376;
    wire _2371;
    wire _2372;
    wire _2368;
    wire _2369;
    wire _2370;
    wire _2373;
    wire f_pkt_gh;
    wire _5537;
    wire _5535;
    wire _5529;
    wire _2363;
    wire _2364;
    wire _1810;
    wire _1811;
    wire [12:0] _1805;
    wire _5405;
    wire _5406;
    wire [4:0] _5401;
    wire _5403;
    wire _5398;
    wire _5400;
    wire _5404;
    wire _5407;
    wire [7:0] _5408;
    wire [7:0] _5409;
    wire [7:0] _219;
    reg [7:0] _1801;
    wire _5417;
    wire _5418;
    wire [4:0] _5413;
    wire _5415;
    wire _5410;
    wire _5412;
    wire _5416;
    wire _5419;
    wire [7:0] _5420;
    wire [7:0] _5421;
    wire [7:0] _220;
    reg [7:0] _1798;
    wire [15:0] _1802;
    wire [11:0] _1803;
    wire [12:0] _1804;
    wire [12:0] f_pkt_addr1;
    wire _1807;
    wire _1808;
    wire _5429;
    wire _5430;
    wire [4:0] _5425;
    wire _5427;
    wire _5422;
    wire _5424;
    wire _5428;
    wire _5431;
    wire [7:0] _5432;
    wire [7:0] _5433;
    wire [7:0] _221;
    reg [7:0] _1792;
    wire [15:0] _1793;
    wire [11:0] _1794;
    wire [11:0] _5447;
    wire [11:0] _5444;
    wire _5442;
    wire [11:0] _5445;
    wire _1783;
    wire f_pkt_wr1;
    wire _5435;
    wire _5437;
    wire _5439;
    wire _222;
    reg f_pkt_wv1;
    wire _1762;
    wire _1785;
    wire _1757;
    wire _1751;
    wire [2:0] _1745;
    wire _1740;
    wire g_tx_bit_0;
    wire _1741;
    wire _1742;
    wire _1743;
    wire [2:0] _1746;
    wire _1748;
    wire _1749;
    wire _1710;
    wire _1750;
    wire _1752;
    reg _1755;
    wire _1706;
    wire _1707;
    wire _1756;
    wire f_pkt_push1;
    wire _1786;
    wire f_pkt_acc1;
    wire [11:0] _5448;
    wire [11:0] _5450;
    wire [11:0] _223;
    reg [11:0] _1789;
    wire _1795;
    wire _1809;
    wire _1812;
    wire _5457;
    wire _5459;
    wire _5461;
    wire _224;
    reg _2359;
    wire _2360;
    wire _2355;
    wire _5463;
    wire _5465;
    wire _225;
    reg _2348;
    wire _2344;
    wire _2345;
    wire _2349;
    wire _2351;
    wire _2356;
    wire _2361;
    wire f_pkt_tx_req1;
    wire _2365;
    wire _2184;
    wire _2185;
    wire [12:0] _2179;
    wire _5473;
    wire _5474;
    wire [4:0] _5469;
    wire _5471;
    wire _5466;
    wire _5468;
    wire _5472;
    wire _5475;
    wire [7:0] _5476;
    wire [7:0] _5477;
    wire [7:0] _226;
    reg [7:0] _2175;
    wire _5485;
    wire _5486;
    wire [4:0] _5481;
    wire _5483;
    wire _5478;
    wire _5480;
    wire _5484;
    wire _5487;
    wire [7:0] _5488;
    wire [7:0] _5489;
    wire [7:0] _227;
    reg [7:0] _2172;
    wire [15:0] _2176;
    wire [11:0] _2177;
    wire [12:0] _2178;
    wire [12:0] f_pkt_addr0;
    wire _2181;
    wire _2182;
    wire _5497;
    wire _5498;
    wire [4:0] _5493;
    wire _5495;
    wire _5490;
    wire _5492;
    wire _5496;
    wire _5499;
    wire [7:0] _5500;
    wire [7:0] _5501;
    wire [7:0] _228;
    reg [7:0] _2166;
    wire [15:0] _2167;
    wire [11:0] _2168;
    wire [11:0] _5509;
    wire [11:0] _5506;
    wire _5504;
    wire [11:0] _5507;
    wire [11:0] _5510;
    wire [11:0] _5512;
    wire [11:0] _229;
    reg [11:0] _2163;
    wire _2169;
    wire _2183;
    wire _2186;
    wire _2334;
    wire _2329;
    wire _2324;
    wire _5520;
    wire _5522;
    wire _230;
    reg _2322;
    wire _2318;
    wire _2319;
    wire _2323;
    wire _2325;
    wire _2330;
    wire _2335;
    wire f_pkt_tx_req0;
    wire _2341;
    wire _2342;
    wire _2343;
    wire f_pkt_g1;
    wire [1:0] _5525;
    wire [1:0] _5527;
    wire [1:0] _231;
    reg [1:0] _1781;
    wire _2157;
    wire _1777;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2155;
    wire _2159;
    wire _2150;
    wire f_pkt_push0;
    wire _2160;
    wire f_pkt_acc0;
    wire _5531;
    wire _5533;
    wire _232;
    reg f_pkt_wv0;
    wire _2337;
    wire _2338;
    wire _5534;
    wire _5536;
    wire _5538;
    wire _5540;
    wire _233;
    reg _1765;
    wire _2316;
    wire _1767;
    wire f_fetch_rd;
    wire _1769;
    wire _1776;
    wire _2315;
    wire _2317;
    wire f_pkt_g0;
    wire _5541;
    wire _5543;
    wire _5545;
    wire _234;
    reg _2333;
    wire _5550;
    wire _5546;
    wire _5547;
    wire _5548;
    wire _5552;
    wire _5503;
    wire _5554;
    wire _5516;
    wire _5514;
    wire _5517;
    wire _5518;
    wire _5556;
    wire _235;
    reg _2328;
    wire _5558;
    wire _236;
    wire _2108;
    wire _5566;
    wire _5567;
    wire [4:0] _5562;
    wire _5564;
    wire _5559;
    wire _5561;
    wire _5565;
    wire _5568;
    wire [7:0] _5569;
    wire [7:0] _5570;
    wire [7:0] _237;
    reg [7:0] _2106;
    wire _2107;
    wire _2109;
    wire _1878;
    wire _2110;
    wire _2111;
    wire _2112;
    wire _2114;
    wire _2123;
    wire _3503;
    wire _3509;
    wire _3513;
    wire _3530;
    wire _3495;
    wire _3493;
    wire _3496;
    wire _5571;
    wire _5572;
    wire _238;
    wire _5574;
    wire [4:0] _5577;
    wire [4:0] _239;
    reg [4:0] _4240;
    reg [7:0] _4445;
    wire _4500;
    wire _4501;
    wire [7:0] _4502;
    wire _240;
    wire _3522;
    wire _3520;
    wire _3521;
    wire _3523;
    wire [7:0] _4504;
    wire [6:0] _1841;
    wire [7:0] _1842;
    wire [6:0] _1821;
    wire [7:0] _1840;
    wire [7:0] _1843;
    wire [7:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _5584;
    wire [7:0] _5585;
    wire [7:0] _5578;
    wire [7:0] _5579;
    wire [7:0] _5580;
    wire [7:0] _5581;
    wire [7:0] _5586;
    wire [7:0] _241;
    reg [7:0] g_byte_0;
    wire [7:0] _4505;
    wire _4506;
    wire [7:0] _4514;
    wire _1820;
    wire [7:0] _4515;
    wire _4516;
    wire [2:0] _5594;
    wire [5:0] _1697;
    wire [5:0] _1693;
    wire _1698;
    wire _1699;
    wire [9:0] _1689;
    wire _1691;
    wire _1692;
    wire _1700;
    wire _1701;
    wire [2:0] _5595;
    wire [2:0] _5596;
    wire [2:0] _5597;
    wire [2:0] _5598;
    wire [2:0] _5588;
    wire [2:0] _5589;
    wire [2:0] _5590;
    wire [2:0] _5591;
    wire [2:0] _5592;
    wire [2:0] _5599;
    wire [2:0] _5601;
    wire [2:0] _242;
    reg [2:0] g_bitpos_0;
    reg _4524;
    wire _4013;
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
    wire [7:0] _243;
    reg [7:0] _5604;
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
    wire [7:0] _244;
    reg [7:0] _5619;
    wire _5642;
    wire _5643;
    wire [4:0] _5638;
    wire _5640;
    wire _5635;
    wire _5637;
    wire _5641;
    wire _5644;
    wire [7:0] _5645;
    wire [7:0] _5646;
    wire [7:0] _245;
    reg [7:0] _5634;
    wire _5657;
    wire _5658;
    wire [4:0] _5653;
    wire _5655;
    wire _5650;
    wire _5652;
    wire _5656;
    wire _5659;
    wire [7:0] _5660;
    wire [7:0] _5661;
    wire [7:0] _246;
    reg [7:0] _5649;
    wire [31:0] _5822;
    wire [30:0] _5815;
    wire [31:0] _5817;
    wire _5808;
    wire _5809;
    wire [31:0] _5811;
    wire [30:0] _5805;
    wire [31:0] _5807;
    wire [31:0] _5812;
    wire _5669;
    wire _5670;
    wire [4:0] _5665;
    wire _5667;
    wire _5662;
    wire _5664;
    wire _5668;
    wire _5671;
    wire [7:0] _5672;
    wire [7:0] _5673;
    wire [7:0] _247;
    reg [7:0] _4687;
    wire [5:0] _4688;
    wire [5:0] _5801;
    wire _5802;
    wire _5803;
    wire [9:0] _5796;
    wire _5798;
    wire _5799;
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
    wire [7:0] _248;
    reg [7:0] _1696;
    wire _3919;
    wire _5795;
    wire _5800;
    wire _5804;
    wire [31:0] _5813;
    wire _1667;
    wire _1688;
    wire [31:0] _5814;
    wire _5696;
    wire _5697;
    wire [4:0] _5692;
    wire _5694;
    wire _5689;
    wire _5691;
    wire _5695;
    wire _5698;
    wire [7:0] _5699;
    wire [7:0] _5700;
    wire [7:0] _249;
    reg [7:0] _5688;
    wire [5:0] _5715;
    wire [5:0] _5710;
    wire [5:0] _5711;
    wire [5:0] _5712;
    wire [5:0] _5713;
    wire [5:0] _5704;
    wire [5:0] _5705;
    wire [5:0] _5706;
    wire [5:0] _5707;
    wire [5:0] _5708;
    wire [5:0] _5714;
    wire [5:0] _5716;
    wire [5:0] _5718;
    wire [5:0] _250;
    reg [5:0] g_left_0;
    wire _1736;
    wire _1737;
    wire _4006;
    wire _4005;
    wire _4007;
    wire _4008;
    wire [31:0] _5818;
    wire _1666;
    wire [31:0] _5819;
    wire [31:0] _5820;
    wire _5729;
    wire _5730;
    wire [4:0] _5725;
    wire _5727;
    wire _5722;
    wire _5724;
    wire _5728;
    wire _5731;
    wire [7:0] _5732;
    wire [7:0] _5733;
    wire [7:0] _251;
    reg [7:0] _5721;
    wire _5744;
    wire _5745;
    wire [4:0] _5740;
    wire _5742;
    wire _5737;
    wire _5739;
    wire _5743;
    wire _5746;
    wire [7:0] _5747;
    wire [7:0] _5748;
    wire [7:0] _252;
    reg [7:0] _5736;
    wire _5759;
    wire _5760;
    wire [4:0] _5755;
    wire _5757;
    wire _5752;
    wire _5754;
    wire _5758;
    wire _5761;
    wire [7:0] _5762;
    wire [7:0] _5763;
    wire [7:0] _253;
    reg [7:0] _5751;
    wire _5774;
    wire _5775;
    wire [4:0] _5770;
    wire _5772;
    wire _5767;
    wire _5769;
    wire _5773;
    wire _5776;
    wire [7:0] _5777;
    wire [7:0] _5778;
    wire [7:0] _254;
    reg [7:0] _5766;
    wire [31:0] _5788;
    wire _5785;
    wire _5786;
    wire [31:0] _5789;
    wire [30:0] _5782;
    wire [31:0] _5784;
    wire [31:0] _5790;
    wire [30:0] _5779;
    wire [31:0] _5781;
    wire [31:0] _5791;
    wire [31:0] _5792;
    wire [31:0] _5793;
    wire [31:0] _5794;
    wire [31:0] _5821;
    wire [31:0] _5823;
    wire [31:0] _5825;
    wire [31:0] _255;
    reg [31:0] g_crc_0;
    wire _4012;
    wire _4014;
    wire _4525;
    wire _4526;
    wire _5826;
    wire _5827;
    wire _5829;
    wire _5831;
    wire _256;
    reg g_last_0;
    wire _3628;
    wire _3625;
    wire _3629;
    wire _5833;
    wire _5834;
    wire _5835;
    wire _5837;
    wire _257;
    reg g_prev_0;
    wire _1838;
    wire _5838;
    wire _5839;
    wire _258;
    reg _1834;
    wire _1830;
    wire _5841;
    wire _5843;
    wire _5845;
    wire _259;
    reg _1828;
    wire _1824;
    wire _1825;
    wire _1829;
    wire _1831;
    wire _1835;
    wire _1823;
    wire _1839;
    wire _3630;
    wire _3631;
    wire _3632;
    wire [15:0] _5856;
    wire [15:0] _5847;
    wire [15:0] _5848;
    wire [15:0] _5849;
    wire [15:0] _5850;
    wire [15:0] _5851;
    wire [15:0] _5857;
    wire [15:0] _5859;
    wire [15:0] _260;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1731;
    wire _1738;
    wire [2:0] _5876;
    wire [2:0] _5877;
    wire [2:0] _5895;
    wire [2:0] _5897;
    wire [2:0] _261;
    reg [2:0] g_run_0;
    wire _1664;
    wire _5905;
    wire _5906;
    wire [4:0] _5901;
    wire _5903;
    wire _5898;
    wire _5900;
    wire _5904;
    wire _5907;
    wire [7:0] _5908;
    wire [7:0] _5909;
    wire [7:0] _262;
    reg [7:0] _1655;
    wire [1:0] _1656;
    wire _1658;
    wire _1659;
    wire _1665;
    wire _3514;
    wire _3515;
    wire _3518;
    wire _1648;
    wire _1649;
    reg _1645;
    wire _1646;
    wire _1638;
    wire _1637;
    wire _1636;
    wire _1635;
    wire _1634;
    wire _1633;
    wire _1632;
    wire _1631;
    wire [2:0] _1630;
    reg _1639;
    reg _1642;
    wire _1647;
    wire _1629;
    wire _1650;
    wire _1726;
    wire _1604;
    wire _1605;
    wire _1723;
    wire _1722;
    wire _1724;
    wire _1727;
    wire _1728;
    wire _1729;
    wire _1720;
    wire _1719;
    wire _1721;
    wire _1730;
    wire _3519;
    wire _3525;
    wire _5910;
    wire _5911;
    wire _5912;
    wire _5916;
    wire _5441;
    wire _5918;
    wire _5454;
    wire _5452;
    wire _5455;
    wire _5456;
    wire _5920;
    wire _263;
    reg _2354;
    wire _5922;
    wire _264;
    wire _1715;
    wire _5930;
    wire _5931;
    wire [4:0] _5926;
    wire _5928;
    wire _5923;
    wire _5925;
    wire _5929;
    wire _5932;
    wire [7:0] _5933;
    wire [7:0] _5934;
    wire [7:0] _265;
    reg [7:0] _1713;
    wire _1714;
    wire _1716;
    wire _1717;
    wire _1718;
    wire _4569;
    wire _4568;
    wire _4570;
    wire _4571;
    wire _4573;
    wire [15:0] _5945;
    wire [15:0] _5947;
    wire [15:0] _266;
    reg [15:0] g_ph_0;
    wire _1600;
    wire _1530;
    wire _1529;
    wire _1528;
    wire _1527;
    wire _1526;
    wire _1525;
    wire _1524;
    wire [7:0] _268;
    reg [7:0] _1522;
    wire _1523;
    reg _1531;
    reg _1534;
    wire _1535;
    wire _1554;
    wire _1555;
    wire _1603;
    wire [17:0] _1594;
    wire _1592;
    wire _1593;
    wire [18:0] _1595;
    wire [17:0] _1590;
    wire [14:0] _1581;
    wire [15:0] _1582;
    reg [15:0] _1585;
    wire [18:0] _1587;
    wire _1588;
    wire _1589;
    wire [18:0] _1591;
    wire _1596;
    wire _5948;
    wire _5949;
    wire _5954;
    wire _5956;
    wire _269;
    reg g_hoff_0;
    wire _1537;
    wire [16:0] _1553;
    wire [18:0] _1559;
    wire _1560;
    wire _1561;
    wire [18:0] _1563;
    wire [17:0] _1515;
    wire [18:0] _1508;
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
    wire [7:0] _270;
    reg [7:0] _1499;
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
    wire [7:0] _271;
    reg [7:0] _1496;
    wire [15:0] _1500;
    wire [14:0] _1501;
    wire [15:0] _1502;
    wire [18:0] _1503;
    wire [16:0] _1504;
    wire [18:0] _1506;
    wire [18:0] _1509;
    reg [18:0] _1512;
    wire _1513;
    wire _1514;
    wire [18:0] _1516;
    wire _1564;
    wire _1578;
    wire _689;
    wire _1490;
    wire _1489;
    wire _1491;
    wire _1579;
    wire _1597;
    wire _1599;
    wire _1625;
    wire [1:0] _1483;
    wire _1485;
    wire _1486;
    wire _1487;
    wire _1479;
    reg _1476;
    wire _1469;
    wire _1468;
    wire _1467;
    wire _1466;
    wire _1465;
    wire _1464;
    wire _1463;
    wire _1462;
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
    wire [7:0] _272;
    reg [7:0] _1460;
    wire [2:0] _1461;
    reg _1470;
    reg _1473;
    wire _1477;
    wire _1478;
    wire _1480;
    wire _1488;
    wire _1628;
    wire _1457;
    wire _1651;
    wire _6000;
    wire _6001;
    wire [4:0] _5996;
    wire _5998;
    wire _5993;
    wire _5995;
    wire _5999;
    wire _6002;
    wire [7:0] _6003;
    wire [7:0] _6004;
    wire [7:0] _273;
    reg [7:0] _1454;
    wire _1455;
    wire _1451;
    wire _1456;
    wire _1652;
    wire [1:0] _6066;
    wire _1709;
    wire [1:0] _6068;
    wire _5702;
    wire [1:0] _6075;
    wire _3602;
    wire [1:0] _6082;
    wire _3370;
    wire _3371;
    wire [1:0] _6084;
    wire [1:0] _274;
    reg [1:0] g_mode;
    wire _1482;
    wire _2350;
    wire [1:0] _6085;
    wire [1:0] _275;
    wire _6093;
    wire _6094;
    wire [4:0] _6089;
    wire _6091;
    wire _6086;
    wire _6088;
    wire _6092;
    wire _6095;
    wire [7:0] _6096;
    wire _3741;
    wire _3742;
    wire [7:0] _6097;
    wire [7:0] _276;
    reg [7:0] _1850;
    wire _1851;
    wire _3564;
    wire _3565;
    wire _3567;
    wire _3569;
    wire _3573;
    wire _3574;
    wire _3577;
    wire [1:0] _6111;
    wire [1:0] _6163;
    wire _2102;
    wire [1:0] _6165;
    wire _4991;
    wire [1:0] _6172;
    wire _3563;
    wire [1:0] _6179;
    wire [2:0] _2468;
    wire [2:0] _2467;
    wire [2:0] _2466;
    wire [2:0] _2465;
    reg [2:0] _2469;
    wire _2461;
    wire _2460;
    wire _2459;
    wire _2458;
    reg _2462;
    wire _6098;
    wire _6099;
    wire [2:0] _6101;
    wire [2:0] _277;
    wire _3328;
    wire _3329;
    wire [1:0] _6181;
    wire [1:0] _278;
    reg [1:0] g_mode_0;
    wire _1847;
    wire _1852;
    wire _2045;
    wire _2060;
    wire _2081;
    wire _2094;
    wire _2100;
    wire _2149;
    wire _3321;
    wire _4213;
    wire [5:0] _6184;
    wire _6183;
    wire [5:0] _6185;
    wire [5:0] _6186;
    wire [5:0] _279;
    reg [5:0] _1256;
    wire _3322;
    wire _4214;
    wire _280;
    wire _4249;
    wire _4251;
    wire _6187;
    wire [5:0] _6193;
    reg [5:0] _6196;
    wire [5:0] _281;
    wire _658;
    wire [7:0] _6198;
    wire [1:0] _3490;
    wire [1:0] _3488;
    wire [1:0] _3487;
    wire [1:0] _3486;
    wire [1:0] _3485;
    reg [1:0] _3489;
    wire [1:0] _3491;
    reg [7:0] _6210;
    wire [7:0] _6211;
    wire [7:0] _282;
    reg [7:0] _651;
    wire _652;
    wire [7:0] _6222;
    wire [7:0] _6221;
    wire [7:0] _6220;
    wire [1:0] _6217;
    wire [111:0] _774;
    wire [1:0] _6215;
    wire [111:0] _768;
    wire [1:0] _6214;
    wire [1:0] _6213;
    wire [1:0] _6212;
    reg [1:0] _6216;
    wire [1:0] _6218;
    reg [7:0] _6223;
    wire [7:0] _6224;
    wire [7:0] _283;
    reg [7:0] _646;
    wire _648;
    wire [3:0] _879;
    reg _880;
    wire _882;
    wire [15:0] _874;
    wire _876;
    wire [15:0] _865;
    wire [16:0] _866;
    wire [16:0] _867;
    reg [16:0] _870;
    wire _871;
    wire _872;
    wire [15:0] _861;
    wire _863;
    wire [2:0] _606;
    wire [2:0] _6239;
    wire _6235;
    wire _6236;
    wire _6233;
    wire _6237;
    wire [2:0] _6240;
    wire _6230;
    wire _6231;
    wire _6229;
    wire _6232;
    wire [2:0] _6242;
    wire _6226;
    wire [2:0] _6228;
    wire _6225;
    wire [2:0] _6243;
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
    wire _845;
    wire [2:0] _847;
    wire [2:0] _585;
    wire [2:0] _6258;
    wire _6254;
    wire _6255;
    wire _6252;
    wire _6256;
    wire [2:0] _6259;
    wire _6249;
    wire _6250;
    wire _6248;
    wire _6251;
    wire [2:0] _6261;
    wire _6245;
    wire [2:0] _6247;
    wire _6244;
    wire [2:0] _6262;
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
    wire _842;
    wire [2:0] _844;
    wire _848;
    wire [2:0] _849;
    wire [2:0] _562;
    wire [2:0] _6277;
    wire _6273;
    wire _6274;
    wire _6271;
    wire _6275;
    wire [2:0] _6278;
    wire _6268;
    wire _6269;
    wire _6267;
    wire _6270;
    wire [2:0] _6280;
    wire _6264;
    wire [2:0] _6266;
    wire _6263;
    wire [2:0] _6281;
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
    wire _837;
    wire [2:0] _839;
    wire [2:0] _541;
    wire [2:0] _6296;
    wire _6292;
    wire _6293;
    wire _6290;
    wire _6294;
    wire [2:0] _6297;
    wire _6287;
    wire _6288;
    wire _6286;
    wire _6289;
    wire [2:0] _6299;
    wire _6283;
    wire [2:0] _6285;
    wire _6282;
    wire [2:0] _6300;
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
    wire _834;
    wire [2:0] _836;
    wire _840;
    wire [2:0] _841;
    wire _850;
    wire [2:0] _851;
    wire [2:0] _516;
    wire [2:0] _6315;
    wire _6311;
    wire _6312;
    wire _6309;
    wire _6313;
    wire [2:0] _6316;
    wire _6306;
    wire _6307;
    wire _6305;
    wire _6308;
    wire [2:0] _6318;
    wire _6302;
    wire [2:0] _6304;
    wire _6301;
    wire [2:0] _6319;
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
    wire _827;
    wire [2:0] _829;
    wire [2:0] _495;
    wire [2:0] _6334;
    wire _6330;
    wire _6331;
    wire _6328;
    wire _6332;
    wire [2:0] _6335;
    wire _6325;
    wire _6326;
    wire _6324;
    wire _6327;
    wire [2:0] _6337;
    wire _6321;
    wire [2:0] _6323;
    wire _6320;
    wire [2:0] _6338;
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
    wire _824;
    wire [2:0] _826;
    wire _830;
    wire [2:0] _831;
    wire [2:0] _472;
    wire [2:0] _6353;
    wire _6349;
    wire _6350;
    wire _6347;
    wire _6351;
    wire [2:0] _6354;
    wire _6344;
    wire _6345;
    wire _6343;
    wire _6346;
    wire [2:0] _6356;
    wire _6340;
    wire [2:0] _6342;
    wire _6339;
    wire [2:0] _6357;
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
    wire _819;
    wire [2:0] _821;
    wire [2:0] _451;
    wire [2:0] _6372;
    wire _6368;
    wire _6369;
    wire _6366;
    wire _6370;
    wire [2:0] _6373;
    wire _6363;
    wire _6364;
    wire _6362;
    wire _6365;
    wire [2:0] _6375;
    wire _6359;
    wire [2:0] _6361;
    wire _6358;
    wire [2:0] _6376;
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
    wire [7:0] _815;
    wire _816;
    wire [2:0] _818;
    wire _822;
    wire [2:0] _823;
    wire _832;
    wire [2:0] _833;
    wire _852;
    wire [2:0] _853;
    wire [16:0] _854;
    wire _6379;
    wire [127:0] _6380;
    wire _6377;
    wire [127:0] _6381;
    wire [127:0] _292;
    reg [127:0] _360;
    wire _427;
    wire _428;
    wire [127:0] _429;
    wire _6384;
    wire [127:0] _6385;
    wire _6382;
    wire [127:0] _6386;
    wire [127:0] _293;
    reg [127:0] _357;
    wire _423;
    wire _424;
    wire [127:0] _425;
    wire _6389;
    wire [127:0] _6390;
    wire _6387;
    wire [127:0] _6391;
    wire [127:0] _294;
    reg [127:0] _354;
    wire _419;
    wire _420;
    wire [127:0] _421;
    wire _415;
    wire _416;
    wire [127:0] _417;
    wire [511:0] _430;
    wire [111:0] _811;
    wire [15:0] _812;
    wire [16:0] _813;
    wire [16:0] _855;
    reg [16:0] _858;
    wire [16:0] _810;
    wire _859;
    wire _860;
    wire _864;
    wire _873;
    wire [15:0] _6419;
    wire _6415;
    wire _6416;
    wire _6417;
    wire [15:0] _6420;
    wire _6399;
    wire _6400;
    wire [15:0] _6422;
    wire [15:0] _6424;
    wire [15:0] _295;
    reg [15:0] _403;
    wire [15:0] _6436;
    wire _6432;
    wire _6433;
    wire [8:0] _6411;
    wire _6412;
    wire [5:0] _6409;
    wire [5:0] _6408;
    wire _6410;
    wire [8:0] _6403;
    wire [8:0] _6425;
    wire [8:0] _6426;
    wire [8:0] _6428;
    wire [8:0] _296;
    reg [8:0] _6404;
    wire [2:0] _6405;
    wire _6407;
    wire [1:0] _6401;
    reg _6413;
    wire _6434;
    wire [15:0] _6437;
    wire _6429;
    wire _6430;
    wire [15:0] _6439;
    wire [15:0] _6441;
    wire [15:0] _297;
    reg [15:0] _400;
    wire [1:0] _806;
    reg [15:0] _807;
    wire _809;
    wire _877;
    reg [7:0] _385;
    wire [7:0] f_chg_now;
    wire _6443;
    wire [7:0] _6445;
    wire _6442;
    wire [7:0] _6446;
    wire [7:0] _6448;
    wire [7:0] _298;
    reg [7:0] _382;
    wire [7:0] f_changed_all;
    wire [7:0] _800;
    wire _802;
    wire _803;
    wire [7:0] f_chgmask1;
    wire _799;
    wire _804;
    wire [7:0] _793;
    wire [7:0] _791;
    wire [7:0] _300;
    reg [7:0] _366;
    reg [7:0] _369;
    wire [7:0] _792;
    wire [7:0] _794;
    wire _796;
    wire [111:0] _762;
    wire f_valid1;
    wire _797;
    wire _805;
    wire _878;
    wire _883;
    wire _922;
    wire _923;
    wire _927;
    wire f_fire1;
    wire [1:0] _1071;
    wire [1:0] f_winner;
    reg [2:0] _6396;
    wire [2:0] _6398;
    wire _6449;
    wire _2429;
    wire f_in_fetch;
    wire _2430;
    wire _2431;
    wire _6450;
    wire [15:0] _6459;
    wire [15:0] _6461;
    wire [15:0] _301;
    reg [15:0] _397;
    wire [1:0] _2640;
    reg [15:0] _2641;
    wire [15:0] _2639;
    wire _2642;
    wire [63:0] _757;
    wire _2637;
    wire _2635;
    wire _2636;
    wire _2638;
    wire _2643;
    wire _2648;
    wire _2670;
    wire f_viol_now;
    wire [2:0] _6467;
    wire [2:0] _6470;
    wire _6463;
    wire [2:0] _6471;
    wire _6462;
    wire [2:0] _6474;
    wire [2:0] _6476;
    wire [2:0] _302;
    reg [2:0] f_beat;
    wire _6479;
    wire [127:0] _6480;
    wire _6477;
    wire [127:0] _6481;
    wire [127:0] _303;
    reg [127:0] _351;
    wire [511:0] _361;
    wire [111:0] _362;
    wire f_valid0;
    wire _376;
    wire _393;
    wire _642;
    wire _702;
    wire _746;
    wire f_in_eval;
    wire _747;
    wire _756;
    wire f_fire0;
    wire _1157;
    wire _1158;
    wire _1253;
    wire [1:0] _6745;
    wire _6730;
    wire [1:0] _6732;
    wire _6728;
    wire [1:0] _6746;
    wire _6727;
    wire [1:0] _6749;
    wire _6484;
    wire _6483;
    wire _6485;
    wire _6486;
    wire _304;
    reg _2427;
    wire [1:0] _6751;
    wire [5:0] _6489;
    wire _6488;
    wire [5:0] _6490;
    wire [5:0] _6491;
    wire [5:0] _305;
    reg [5:0] _2420;
    wire [6:0] _2421;
    wire _2422;
    wire [5:0] _6494;
    wire _6493;
    wire [5:0] _6495;
    wire [5:0] _6496;
    wire [5:0] _306;
    reg [5:0] _2415;
    wire gnd;
    wire [6:0] _2416;
    wire _2417;
    wire _2423;
    wire [7:0] _6503;
    wire [7:0] _6504;
    wire [7:0] _307;
    reg [7:0] _6499;
    wire [7:0] _6511;
    wire [7:0] _6512;
    wire [7:0] _308;
    reg [7:0] _6507;
    wire [7:0] _6519;
    wire [7:0] _6520;
    wire [7:0] _309;
    reg [7:0] _6515;
    wire [7:0] _6527;
    wire [7:0] _6528;
    wire [7:0] _310;
    reg [7:0] _6523;
    wire [31:0] _6716;
    wire [31:0] _6714;
    wire [31:0] _6643;
    wire [30:0] _6641;
    wire [31:0] _6642;
    wire [31:0] _6644;
    wire [30:0] _6638;
    wire [31:0] _6639;
    wire [30:0] _6631;
    wire [31:0] _6632;
    wire [31:0] _6634;
    wire [30:0] _6628;
    wire [31:0] _6629;
    wire [30:0] _6621;
    wire [31:0] _6622;
    wire [31:0] _6624;
    wire [30:0] _6618;
    wire [31:0] _6619;
    wire [30:0] _6611;
    wire [31:0] _6612;
    wire [31:0] _6614;
    wire [30:0] _6608;
    wire [31:0] _6609;
    wire [30:0] _6601;
    wire [31:0] _6602;
    wire [31:0] _6604;
    wire [30:0] _6598;
    wire [31:0] _6599;
    wire [30:0] _6591;
    wire [31:0] _6592;
    wire [31:0] _6594;
    wire [30:0] _6588;
    wire [31:0] _6589;
    wire [30:0] _6581;
    wire [31:0] _6582;
    wire [31:0] _6584;
    wire [30:0] _6578;
    wire [31:0] _6579;
    wire [30:0] _6571;
    wire [31:0] _6572;
    wire [31:0] _6574;
    wire [30:0] _6568;
    wire [31:0] _6569;
    wire [7:0] _6562;
    wire [7:0] _6561;
    wire [7:0] _6560;
    wire [7:0] _6559;
    wire [7:0] _6558;
    wire [7:0] _6557;
    wire [7:0] _6556;
    wire [7:0] _6555;
    wire [7:0] _6554;
    wire [7:0] _6553;
    wire [7:0] _6552;
    wire [7:0] _6551;
    wire [7:0] _6550;
    wire [7:0] _6549;
    wire [7:0] _6548;
    wire [127:0] _312;
    wire [7:0] _6547;
    wire [12:0] _6544;
    wire [12:0] _6545;
    wire [3:0] _6546;
    reg [7:0] _6563;
    wire [31:0] _6564;
    wire _6541;
    wire _6542;
    wire [31:0] _6646;
    wire [31:0] _6539;
    wire [31:0] _6647;
    wire [31:0] _313;
    reg [31:0] _6537;
    wire [31:0] _6565;
    wire _6566;
    wire [31:0] _6575;
    wire _6576;
    wire [31:0] _6585;
    wire _6586;
    wire [31:0] _6595;
    wire _6596;
    wire [31:0] _6605;
    wire _6606;
    wire [31:0] _6615;
    wire _6616;
    wire [31:0] _6625;
    wire _6626;
    wire [31:0] _6635;
    wire _6636;
    wire [31:0] _6645;
    wire [31:0] _6715;
    wire f_sw_match;
    wire _6718;
    wire _6720;
    wire _1774;
    wire _1773;
    wire f_store_we;
    wire _6708;
    wire _6709;
    wire _6711;
    wire _6713;
    wire [6:0] _1434;
    wire _6660;
    wire [6:0] _6654;
    wire [6:0] _6655;
    wire [6:0] _6656;
    wire [6:0] _314;
    reg [6:0] _6650;
    wire _6658;
    wire _6661;
    wire [6:0] _6663;
    wire [6:0] _6664;
    wire [6:0] _315;
    reg [6:0] _1435;
    wire [12:0] _1437;
    wire [12:0] _6668;
    wire [12:0] _6666;
    wire [12:0] _6669;
    wire [12:0] _316;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6704;
    wire [3:0] _6651;
    wire _6653;
    wire _6672;
    wire _6673;
    wire _317;
    reg _3667;
    wire f_spec_we;
    wire [3:0] _6500;
    wire _6502;
    wire _6676;
    wire [3:0] _6508;
    wire _6510;
    wire _6678;
    wire [3:0] _6516;
    wire _6518;
    wire _6680;
    wire [3:0] _6524;
    wire _6526;
    wire _6682;
    wire _3545;
    wire _3542;
    wire _3543;
    wire _3540;
    wire _3541;
    wire _3544;
    wire _3546;
    wire _6683;
    wire _318;
    reg _6698;
    wire [3:0] _2383;
    wire _2385;
    wire _6686;
    wire _1408;
    wire _1409;
    wire _6687;
    wire _319;
    reg _1772;
    wire _6695;
    wire _6699;
    wire _6700;
    wire _6701;
    wire _6706;
    wire _6533;
    wire _6690;
    wire _6689;
    wire _6691;
    wire _6692;
    wire _320;
    reg _6531;
    wire _6532;
    wire _6534;
    wire _6694;
    wire _6707;
    wire _321;
    reg f_sweeping;
    wire _6721;
    wire _322;
    reg f_image_valid;
    wire _6724;
    wire [3:0] _3459;
    wire _6723;
    wire _6725;
    wire _3455;
    wire _3456;
    wire _3452;
    wire _3453;
    wire _3450;
    wire _1305;
    wire _1300;
    wire _1306;
    wire _3451;
    wire _3454;
    wire _3457;
    wire _6726;
    wire _323;
    reg _2408;
    wire _2412;
    wire _2424;
    wire [1:0] _6753;
    wire [1:0] _324;
    reg [1:0] _346;
    wire _1373;
    wire _2630;
    wire _325;
    wire [7:0] _6817;
    wire [3:0] _6814;
    reg [7:0] _6835;
    wire _6813;
    wire [7:0] _6852;
    wire [12:0] _6772;
    wire [15:0] _6774;
    wire [15:0] _6771;
    wire [2:0] _6766;
    wire _6768;
    wire _6765;
    wire _6769;
    wire [15:0] _6775;
    wire [7:0] _6761;
    wire [15:0] _6762;
    wire [7:0] _6758;
    wire [15:0] _6759;
    wire _6757;
    wire [15:0] _6760;
    wire _6755;
    wire [15:0] _6763;
    wire [15:0] _6776;
    wire [15:0] _6777;
    wire [15:0] _326;
    reg [15:0] _1393;
    wire _6812;
    wire [7:0] _6869;
    wire [2:0] _1307;
    reg [7:0] _6893;
    wire _328;
    reg _1319;
    reg _1322;
    wire [6:0] _6778;
    wire [6:0] _6779;
    wire [6:0] _329;
    reg [6:0] _1316;
    wire [7:0] _1323;
    wire _6785;
    wire [7:0] _6786;
    wire [7:0] _6787;
    wire [7:0] _6789;
    wire [7:0] _330;
    reg [7:0] _1303;
    wire _1304;
    wire [1:0] _6794;
    wire _6791;
    wire _6792;
    wire [1:0] _6795;
    wire _1293;
    wire _1294;
    wire [1:0] _6796;
    wire [1:0] _6798;
    wire [1:0] _331;
    reg [1:0] _1297;
    wire _1299;
    wire _6810;
    wire [7:0] _6894;
    wire [6:0] _6807;
    wire [7:0] _6809;
    wire [2:0] _6800;
    wire _1287;
    wire _1283;
    wire _1288;
    wire [2:0] _6801;
    wire [2:0] _6803;
    wire [2:0] _332;
    reg [2:0] _1291;
    wire _3650;
    wire [7:0] _6895;
    reg _1286;
    wire _334;
    reg _1279;
    reg _1282;
    wire _3643;
    wire _3644;
    wire _3645;
    wire [7:0] _6896;
    wire _6782;
    reg _6781;
    wire _6783;
    wire [7:0] _6900;
    wire [7:0] _335;
    reg [7:0] _6806;
    wire _6901;
    wire vdd;
    wire _337;
    wire _339;
    wire _341;
    reg _1273;
    reg _1275;
    wire _1276;
    wire _6902;
    assign _1363 = _51[11:0];
    assign _1360 = _1353 < _1350;
    assign _1361 = _1335 & _1360;
    assign _1362 = _1361 ? _1350 : _1353;
    assign _1364 = _1362 < _1363;
    assign _1365 = _1364 ? _1363 : _1362;
    assign _1366 = _1346 ? _1362 : _1365;
    assign _1352 = 12'b000000000000;
    assign _1150 = 12'b111111111111;
    assign _1147 = _1145[11:0];
    assign _1144 = 13'b0000000000000;
    assign _1141 = 10'b0000000000;
    assign _1142 = { _1141,
                     _1138 };
    assign _1143 = _1134 - _1142;
    assign _1137 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1117 <= _716;
        1:
            _1117 <= _892;
        2:
            _1117 <= _1030;
        default:
            _1117 <= _1116;
        endcase
    end
    assign _1 = _1117;
    always @(posedge _339) begin
        if (_337)
            _1138 <= _1137;
        else
            _1138 <= _1;
    end
    assign _1139 = { _1141,
                     _1138 };
    assign _1124 = 13'b1111111111111;
    assign _1123 = _1121[12:0];
    assign _1118 = 16'b0001111111111111;
    assign _1122 = _1118 < _1121;
    assign _1125 = _1122 ? _1124 : _1123;
    assign _2 = _1125;
    always @(posedge _339) begin
        if (_337)
            _1134 <= _1144;
        else
            _1134 <= _2;
    end
    assign _1140 = _1134 < _1139;
    assign _1145 = _1140 ? _1144 : _1143;
    assign _1131 = 13'b0111111111111;
    assign _1146 = _1131 < _1145;
    assign _1149 = _1146 ? _1150 : _1147;
    assign _1129 = 1'b0;
    assign _1126 = 16'b1111111111111111;
    assign _1127 = _1121 == _1126;
    assign _3 = _1127;
    always @(posedge _339) begin
        if (_337)
            _1130 <= _1129;
        else
            _1130 <= _3;
    end
    assign _1151 = _1130 ? _1150 : _1149;
    assign _4 = _1151;
    always @(posedge _339) begin
        if (_337)
            _1353 <= _1352;
        else
            _1353 <= _4;
    end
    assign _1154 = _1121[11:0];
    always @* begin
        case (f_winner)
        0:
            _1120 <= _394;
        1:
            _1120 <= _806;
        2:
            _1120 <= _944;
        default:
            _1120 <= _1119;
        endcase
    end
    always @* begin
        case (_1120)
        0:
            _1121 <= _397;
        1:
            _1121 <= _400;
        2:
            _1121 <= _403;
        default:
            _1121 <= _403;
        endcase
    end
    assign _1152 = 16'b0000111111111111;
    assign _1153 = _1152 < _1121;
    assign _1156 = _1153 ? _1150 : _1154;
    assign _5 = _1156;
    always @(posedge _339) begin
        if (_337)
            _1350 <= _1352;
        else
            _1350 <= _5;
    end
    assign _1354 = _1350 < _1353;
    assign _1355 = _1335 & _1354;
    assign _1356 = _1355 ? _1350 : _1353;
    assign _1347 = _51[23:12];
    assign _1357 = _1347 < _1356;
    assign _1358 = _1357 ? _1347 : _1356;
    assign _1345 = 8'b00000000;
    assign _1346 = _1330 == _1345;
    assign _1359 = _1346 ? _1356 : _1358;
    assign _1343 = 8'b11111111;
    assign _1342 = _1340[7:0];
    assign _1337 = 2'b10;
    assign _1336 = 2'b01;
    assign _1270 = _1266 == _1269;
    assign _1262 = _1258 & _1261;
    assign _1271 = _1262 & _1270;
    assign _6 = _1271;
    always @(posedge _339) begin
        if (_337)
            _1335 <= _1129;
        else
            _1335 <= _6;
    end
    assign _1338 = _1335 ? _1337 : _1336;
    assign _1332 = 7'b0000000;
    assign _1339 = { _1332,
                     _1338 };
    assign _1330 = _51[31:24];
    assign _1331 = { gnd,
                     _1330 };
    assign _1340 = _1331 + _1339;
    assign _1341 = _1340[8:8];
    assign _1344 = _1341 ? _1343 : _1342;
    assign _1367 = { _1344,
                     _1359,
                     _1366 };
    assign _1312 = 32'b00000000000000000000000000000000;
    assign _1324 = _1313[31:8];
    assign _1325 = { _1323,
                     _1324 };
    assign _1326 = _1310 ? _1325 : _1313;
    assign _7 = _1326;
    always @(posedge _339) begin
        if (_337)
            _1313 <= _1312;
        else
            _1313 <= _7;
    end
    assign _1368 = _1329 ? _1367 : _1313;
    assign _1384 = _1329 | f_host_cov_we;
    assign _1382 = ~ f_sweeping;
    assign _1377 = ~ _1261;
    assign _1375 = ~ _1329;
    assign _1374 = _1371 & _1373;
    assign _1376 = _1374 & _1375;
    assign _1378 = _1376 & _1377;
    assign f_host_cov_we = _1378 & _1382;
    assign _1386 = ~ f_host_cov_we;
    assign _1385 = ~ _1329;
    assign _1387 = _1385 & _1386;
    assign _11 = _1269;
    always @(posedge _339) begin
        if (_337)
            _1405 <= _1345;
        else
            _1405 <= _11;
    end
    assign _1397 = _1393[9:2];
    assign _1398 = _1396 ? _1397 : _1390;
    assign _1399 = _1310 ? _1398 : _1390;
    assign _12 = _1399;
    always @(posedge _339) begin
        if (_337)
            _1390 <= _1345;
        else
            _1390 <= _12;
    end
    assign _1400 = _1393[9:2];
    assign _1401 = _1371 ? _1390 : _1400;
    assign _1402 = _1261 ? _1269 : _1401;
    assign _1406 = _1329 ? _1405 : _1402;
    assign _1411 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1413 = _1412[127:8];
    assign _1414 = { _1323,
                     _1413 };
    assign _1415 = _1409 ? _1414 : _1412;
    assign _14 = _1415;
    always @(posedge _339) begin
        if (_337)
            _1412 <= _1411;
        else
            _1412 <= _14;
    end
    assign _2309 = _312[7:0];
    assign _2307 = 4'b0000;
    assign _2306 = _2229[3:0];
    assign _2308 = _2306 == _2307;
    assign _2310 = _2308 ? _2234 : _2309;
    assign _2304 = _312[15:8];
    assign _2302 = 4'b0001;
    assign _2301 = _2229[3:0];
    assign _2303 = _2301 == _2302;
    assign _2305 = _2303 ? _2234 : _2304;
    assign _2299 = _312[23:16];
    assign _2297 = 4'b0010;
    assign _2296 = _2229[3:0];
    assign _2298 = _2296 == _2297;
    assign _2300 = _2298 ? _2234 : _2299;
    assign _2294 = _312[31:24];
    assign _2292 = 4'b0011;
    assign _2291 = _2229[3:0];
    assign _2293 = _2291 == _2292;
    assign _2295 = _2293 ? _2234 : _2294;
    assign _2289 = _312[39:32];
    assign _2287 = 4'b0100;
    assign _2286 = _2229[3:0];
    assign _2288 = _2286 == _2287;
    assign _2290 = _2288 ? _2234 : _2289;
    assign _2284 = _312[47:40];
    assign _2282 = 4'b0101;
    assign _2281 = _2229[3:0];
    assign _2283 = _2281 == _2282;
    assign _2285 = _2283 ? _2234 : _2284;
    assign _2279 = _312[55:48];
    assign _2277 = 4'b0110;
    assign _2276 = _2229[3:0];
    assign _2278 = _2276 == _2277;
    assign _2280 = _2278 ? _2234 : _2279;
    assign _2274 = _312[63:56];
    assign _2272 = 4'b0111;
    assign _2271 = _2229[3:0];
    assign _2273 = _2271 == _2272;
    assign _2275 = _2273 ? _2234 : _2274;
    assign _2269 = _312[71:64];
    assign _2267 = 4'b1000;
    assign _2266 = _2229[3:0];
    assign _2268 = _2266 == _2267;
    assign _2270 = _2268 ? _2234 : _2269;
    assign _2264 = _312[79:72];
    assign _2262 = 4'b1001;
    assign _2261 = _2229[3:0];
    assign _2263 = _2261 == _2262;
    assign _2265 = _2263 ? _2234 : _2264;
    assign _2259 = _312[87:80];
    assign _2257 = 4'b1010;
    assign _2256 = _2229[3:0];
    assign _2258 = _2256 == _2257;
    assign _2260 = _2258 ? _2234 : _2259;
    assign _2254 = _312[95:88];
    assign _2252 = 4'b1011;
    assign _2251 = _2229[3:0];
    assign _2253 = _2251 == _2252;
    assign _2255 = _2253 ? _2234 : _2254;
    assign _2249 = _312[103:96];
    assign _2247 = 4'b1100;
    assign _2246 = _2229[3:0];
    assign _2248 = _2246 == _2247;
    assign _2250 = _2248 ? _2234 : _2249;
    assign _2244 = _312[111:104];
    assign _2242 = 4'b1101;
    assign _2241 = _2229[3:0];
    assign _2243 = _2241 == _2242;
    assign _2245 = _2243 ? _2234 : _2244;
    assign _2239 = _312[119:112];
    assign _2237 = 4'b1110;
    assign _2236 = _2229[3:0];
    assign _2238 = _2236 == _2237;
    assign _2240 = _2238 ? _2234 : _2239;
    assign _1422 = _1418 ? _1323 : _1421;
    assign _15 = _1422;
    always @(posedge _339) begin
        if (_337)
            _1421 <= _1345;
        else
            _1421 <= _15;
    end
    assign _1449 = _1445 ? _1421 : _1448;
    assign _16 = _1449;
    always @(posedge _339) begin
        if (_337)
            _1448 <= _1345;
        else
            _1448 <= _16;
    end
    assign _1845 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1845;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wd1 <= _1345;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2219 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2219;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wd0 <= _1345;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1781)
        0:
            _2234 <= f_pkt_wd0;
        1:
            _2234 <= f_pkt_wd1;
        2:
            _2234 <= _1448;
        default:
            _2234 <= _1448;
        endcase
    end
    assign _2233 = _312[127:120];
    assign _2231 = 4'b1111;
    assign _2230 = _2229[3:0];
    assign _2232 = _2230 == _2231;
    assign _2235 = _2232 ? _2234 : _2233;
    assign _2311 = { _2235,
                     _2240,
                     _2245,
                     _2250,
                     _2255,
                     _2260,
                     _2265,
                     _2270,
                     _2275,
                     _2280,
                     _2285,
                     _2290,
                     _2295,
                     _2300,
                     _2305,
                     _2310 };
    assign _2312 = f_store_we ? _1412 : _2311;
    assign _2313 = f_store_we | f_rmw_go;
    assign _2367 = f_pkt_g0 | f_pkt_g1;
    assign _2378 = _2367 | f_pkt_gh;
    assign _2314 = f_fetch_rd | f_sweeping;
    assign _2379 = _2314 | _2378;
    assign _2403 = f_beat[1:0];
    assign _2404 = { _1265,
                     _2403 };
    assign _2401 = f_sw_cnt[11:4];
    assign _2386 = _1393[11:4];
    assign _2387 = _2385 ? _2386 : _2382;
    assign _2388 = _1409 ? _2387 : _2382;
    assign _22 = _2388;
    always @(posedge _339) begin
        if (_337)
            _2382 <= _1345;
        else
            _2382 <= _22;
    end
    assign _2396 = _2395[11:4];
    assign _2397 = f_store_we ? _2382 : _2396;
    assign _2402 = f_sweeping ? _2401 : _2397;
    assign _2405 = f_fetch_rd ? _2404 : _2402;
    assign _2589 = _2498 & _2588;
    assign _2590 = ~ _2589;
    assign _2453 = _757[23:16];
    assign _2451 = _774[86:79];
    assign _2450 = _768[86:79];
    assign _2449 = _762[86:79];
    assign _2448 = _362[86:79];
    always @* begin
        case (f_winner)
        0:
            _2452 <= _2448;
        1:
            _2452 <= _2449;
        2:
            _2452 <= _2450;
        default:
            _2452 <= _2451;
        endcase
    end
    assign _2454 = _2430 ? _2453 : _2452;
    assign _2455 = _2454 & _2445;
    assign _2446 = ~ _2445;
    assign _2447 = f_poe & _2446;
    assign _2456 = _2447 | _2455;
    assign _2490 = _2456 | _2489;
    assign _2491 = _2435 ? _2490 : f_poe;
    assign _2493 = _2427 ? _1345 : _2491;
    assign _2495 = _2424 ? _1345 : _2493;
    assign _24 = _2495;
    always @(posedge _339) begin
        if (_337)
            f_poe <= _1345;
        else
            f_poe <= _24;
    end
    assign _2591 = f_poe & _2590;
    assign _2616 = ~ _2498;
    assign _2586 = f_lane1_out & _2580;
    assign _2585 = ~ f_lane1_out;
    assign _2583 = ~ f_lane0_out;
    assign _2584 = _2583 & _2580;
    assign _2582 = f_lane0_out & _2580;
    assign _2581 = ~ f_lane0_out;
    assign _2580 = f_pout[0:0];
    assign _2579 = _2508[2:0];
    always @* begin
        case (_2579)
        0:
            _2587 <= _2580;
        1:
            _2587 <= f_lane0_out;
        2:
            _2587 <= _2581;
        3:
            _2587 <= _2582;
        4:
            _2587 <= _2584;
        5:
            _2587 <= f_lane1_out;
        6:
            _2587 <= _2585;
        default:
            _2587 <= _2586;
        endcase
    end
    assign _2577 = f_lane1_out & _2571;
    assign _2576 = ~ f_lane1_out;
    assign _2574 = ~ f_lane0_out;
    assign _2575 = _2574 & _2571;
    assign _2573 = f_lane0_out & _2571;
    assign _2572 = ~ f_lane0_out;
    assign _2571 = f_pout[1:1];
    assign _2570 = _2508[5:3];
    always @* begin
        case (_2570)
        0:
            _2578 <= _2571;
        1:
            _2578 <= f_lane0_out;
        2:
            _2578 <= _2572;
        3:
            _2578 <= _2573;
        4:
            _2578 <= _2575;
        5:
            _2578 <= f_lane1_out;
        6:
            _2578 <= _2576;
        default:
            _2578 <= _2577;
        endcase
    end
    assign _2568 = f_lane1_out & _2562;
    assign _2567 = ~ f_lane1_out;
    assign _2565 = ~ f_lane0_out;
    assign _2566 = _2565 & _2562;
    assign _2564 = f_lane0_out & _2562;
    assign _2563 = ~ f_lane0_out;
    assign _2562 = f_pout[2:2];
    assign _2561 = _2508[8:6];
    always @* begin
        case (_2561)
        0:
            _2569 <= _2562;
        1:
            _2569 <= f_lane0_out;
        2:
            _2569 <= _2563;
        3:
            _2569 <= _2564;
        4:
            _2569 <= _2566;
        5:
            _2569 <= f_lane1_out;
        6:
            _2569 <= _2567;
        default:
            _2569 <= _2568;
        endcase
    end
    assign _2559 = f_lane1_out & _2553;
    assign _2558 = ~ f_lane1_out;
    assign _2556 = ~ f_lane0_out;
    assign _2557 = _2556 & _2553;
    assign _2555 = f_lane0_out & _2553;
    assign _2554 = ~ f_lane0_out;
    assign _2553 = f_pout[3:3];
    assign _2552 = _2508[11:9];
    always @* begin
        case (_2552)
        0:
            _2560 <= _2553;
        1:
            _2560 <= f_lane0_out;
        2:
            _2560 <= _2554;
        3:
            _2560 <= _2555;
        4:
            _2560 <= _2557;
        5:
            _2560 <= f_lane1_out;
        6:
            _2560 <= _2558;
        default:
            _2560 <= _2559;
        endcase
    end
    assign _2550 = f_lane1_out & _2544;
    assign _2549 = ~ f_lane1_out;
    assign _2547 = ~ f_lane0_out;
    assign _2548 = _2547 & _2544;
    assign _2546 = f_lane0_out & _2544;
    assign _2545 = ~ f_lane0_out;
    assign _2544 = f_pout[4:4];
    assign _2543 = _2508[14:12];
    always @* begin
        case (_2543)
        0:
            _2551 <= _2544;
        1:
            _2551 <= f_lane0_out;
        2:
            _2551 <= _2545;
        3:
            _2551 <= _2546;
        4:
            _2551 <= _2548;
        5:
            _2551 <= f_lane1_out;
        6:
            _2551 <= _2549;
        default:
            _2551 <= _2550;
        endcase
    end
    assign _2541 = f_lane1_out & _2535;
    assign _2540 = ~ f_lane1_out;
    assign _2538 = ~ f_lane0_out;
    assign _2539 = _2538 & _2535;
    assign _2537 = f_lane0_out & _2535;
    assign _2536 = ~ f_lane0_out;
    assign _2535 = f_pout[5:5];
    assign _2534 = _2508[17:15];
    always @* begin
        case (_2534)
        0:
            _2542 <= _2535;
        1:
            _2542 <= f_lane0_out;
        2:
            _2542 <= _2536;
        3:
            _2542 <= _2537;
        4:
            _2542 <= _2539;
        5:
            _2542 <= f_lane1_out;
        6:
            _2542 <= _2540;
        default:
            _2542 <= _2541;
        endcase
    end
    assign _2532 = f_lane1_out & _2526;
    assign _2531 = ~ f_lane1_out;
    assign _2529 = ~ f_lane0_out;
    assign _2530 = _2529 & _2526;
    assign _2528 = f_lane0_out & _2526;
    assign _2527 = ~ f_lane0_out;
    assign _2526 = f_pout[6:6];
    assign _2525 = _2508[20:18];
    always @* begin
        case (_2525)
        0:
            _2533 <= _2526;
        1:
            _2533 <= f_lane0_out;
        2:
            _2533 <= _2527;
        3:
            _2533 <= _2528;
        4:
            _2533 <= _2530;
        5:
            _2533 <= f_lane1_out;
        6:
            _2533 <= _2531;
        default:
            _2533 <= _2532;
        endcase
    end
    assign _2523 = f_lane1_out & _2513;
    assign _2522 = ~ f_lane1_out;
    assign _2518 = ~ f_lane0_out;
    assign _2519 = _2518 & _2513;
    assign _2517 = f_lane0_out & _2513;
    assign _2516 = ~ f_lane0_out;
    assign _2608 = { _2606,
                     _2605 };
    assign _2605 = _651[0:0];
    assign _2606 = { _2605,
                     _2605 };
    assign _2607 = { _2606,
                     _2606 };
    assign _2609 = { _2607,
                     _2608 };
    assign _2610 = { _2609,
                     _2605 };
    assign _2611 = _2610 & _2489;
    assign _2487 = _2483 & _2481;
    assign _2486 = _2483 & _2479;
    assign _2485 = _2483 & _2476;
    assign _2483 = ~ _2470;
    assign _2484 = _2483 & _2473;
    assign _2481 = _2478 & _2475;
    assign _2482 = _2470 & _2481;
    assign _2478 = ~ _2471;
    assign _2479 = _2478 & _2472;
    assign _2480 = _2470 & _2479;
    assign _2475 = ~ _2472;
    assign _2476 = _2471 & _2475;
    assign _2477 = _2470 & _2476;
    assign _2472 = _2469[0:0];
    assign _2471 = _2469[1:1];
    assign _2473 = _2471 & _2472;
    assign _2470 = _2469[2:2];
    assign _2474 = _2470 & _2473;
    assign _2488 = { _2474,
                     _2477,
                     _2480,
                     _2482,
                     _2484,
                     _2485,
                     _2486,
                     _2487 };
    assign _2457 = ~ _2430;
    assign _2463 = _2457 & _2462;
    assign _2489 = _2463 ? _2488 : _1345;
    assign _2603 = ~ _2489;
    assign _2599 = _757[15:8];
    assign _2597 = _774[78:71];
    assign _2596 = _768[78:71];
    assign _2595 = _762[78:71];
    assign _2594 = _362[78:71];
    always @* begin
        case (f_winner)
        0:
            _2598 <= _2594;
        1:
            _2598 <= _2595;
        2:
            _2598 <= _2596;
        default:
            _2598 <= _2597;
        endcase
    end
    assign _2600 = _2430 ? _2599 : _2598;
    assign _2601 = _2600 & _2445;
    assign _2444 = _757[7:0];
    assign _2442 = _774[70:63];
    assign _2441 = _768[70:63];
    assign _2440 = _762[70:63];
    assign _2439 = _362[70:63];
    always @* begin
        case (f_winner)
        0:
            _2443 <= _2439;
        1:
            _2443 <= _2440;
        2:
            _2443 <= _2441;
        default:
            _2443 <= _2442;
        endcase
    end
    assign _2445 = _2430 ? _2444 : _2443;
    assign _2592 = ~ _2445;
    assign _2593 = f_pout & _2592;
    assign _2602 = _2593 | _2601;
    assign _2604 = _2602 & _2603;
    assign _2612 = _2604 | _2611;
    assign _2432 = 2'b00;
    assign _2433 = _705 == _2432;
    assign _2434 = _2433 | _707;
    assign _2435 = _2431 & _2434;
    assign _2613 = _2435 ? _2612 : f_pout;
    assign _2615 = _2424 ? _1345 : _2613;
    assign _26 = _2615;
    always @(posedge _339) begin
        if (_337)
            f_pout <= _1345;
        else
            f_pout <= _26;
    end
    assign _2513 = f_pout[7:7];
    assign _2508 = { _2501,
                     _2504,
                     _2507 };
    assign _2509 = _2508[23:21];
    always @* begin
        case (_2509)
        0:
            _2524 <= _2513;
        1:
            _2524 <= f_lane0_out;
        2:
            _2524 <= _2516;
        3:
            _2524 <= _2517;
        4:
            _2524 <= _2519;
        5:
            _2524 <= f_lane1_out;
        6:
            _2524 <= _2522;
        default:
            _2524 <= _2523;
        endcase
    end
    assign _2588 = { _2524,
                     _2533,
                     _2542,
                     _2551,
                     _2560,
                     _2569,
                     _2578,
                     _2587 };
    assign _2617 = _2588 & _2616;
    always @(posedge _339) begin
        if (_337)
            _2661 <= _2432;
        else
            _2661 <= _2658;
    end
    assign _2668 = { _2661,
                     _2664,
                     _2667 };
    always @(posedge _339) begin
        if (_337)
            _2627 <= _1129;
        else
            _2627 <= _1253;
    end
    assign _2634 = { _2627,
                     _2629,
                     _2630,
                     _2633 };
    always @(posedge _339) begin
        if (_337)
            _2623 <= _2432;
        else
            _2623 <= f_winner;
    end
    assign _2620 = _1265[5:4];
    assign _2624 = { _2620,
                     _2623 };
    assign _2619 = _1265[3:0];
    assign _2618 = _1256[5:4];
    always @* begin
        case (_2618)
        0:
            _2669 <= _2619;
        1:
            _2669 <= _2624;
        2:
            _2669 <= _2634;
        default:
            _2669 <= _2668;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _2674 <= _1129;
        else
            _2674 <= f_viol_now;
    end
    assign _6898 = ~ _99;
    assign _6897 = ~ _100;
    assign _6899 = { _325,
                     _111,
                     _109,
                     _101,
                     _6897,
                     _6898,
                     _98,
                     _97 };
    assign _2730 = _2706 ? _2729 : _2709;
    assign _32 = _2730;
    always @(posedge _339) begin
        if (_337)
            _2709 <= _1345;
        else
            _2709 <= _32;
    end
    assign _33 = _2709;
    assign _6892 = _5341 ? _1345 : _33;
    assign _2940 = 5'b11111;
    assign _2941 = _2735 == _2940;
    assign _2942 = _2732 & _2941;
    always @(posedge _339) begin
        if (_337)
            _2943 <= _1345;
        else
            if (_2942)
                _2943 <= _163;
    end
    assign _2934 = 5'b11110;
    assign _2935 = _2735 == _2934;
    assign _2936 = _2732 & _2935;
    always @(posedge _339) begin
        if (_337)
            _2937 <= _1345;
        else
            if (_2936)
                _2937 <= _163;
    end
    assign _2928 = 5'b11101;
    assign _2929 = _2735 == _2928;
    assign _2930 = _2732 & _2929;
    always @(posedge _339) begin
        if (_337)
            _2931 <= _1345;
        else
            if (_2930)
                _2931 <= _163;
    end
    assign _2922 = 5'b11100;
    assign _2923 = _2735 == _2922;
    assign _2924 = _2732 & _2923;
    always @(posedge _339) begin
        if (_337)
            _2925 <= _1345;
        else
            if (_2924)
                _2925 <= _163;
    end
    assign _2916 = 5'b11011;
    assign _2917 = _2735 == _2916;
    assign _2918 = _2732 & _2917;
    always @(posedge _339) begin
        if (_337)
            _2919 <= _1345;
        else
            if (_2918)
                _2919 <= _163;
    end
    assign _2910 = 5'b11010;
    assign _2911 = _2735 == _2910;
    assign _2912 = _2732 & _2911;
    always @(posedge _339) begin
        if (_337)
            _2913 <= _1345;
        else
            if (_2912)
                _2913 <= _163;
    end
    assign _2904 = 5'b11001;
    assign _2905 = _2735 == _2904;
    assign _2906 = _2732 & _2905;
    always @(posedge _339) begin
        if (_337)
            _2907 <= _1345;
        else
            if (_2906)
                _2907 <= _163;
    end
    assign _2898 = 5'b11000;
    assign _2899 = _2735 == _2898;
    assign _2900 = _2732 & _2899;
    always @(posedge _339) begin
        if (_337)
            _2901 <= _1345;
        else
            if (_2900)
                _2901 <= _163;
    end
    assign _2892 = 5'b10111;
    assign _2893 = _2735 == _2892;
    assign _2894 = _2732 & _2893;
    always @(posedge _339) begin
        if (_337)
            _2895 <= _1345;
        else
            if (_2894)
                _2895 <= _163;
    end
    assign _2886 = 5'b10110;
    assign _2887 = _2735 == _2886;
    assign _2888 = _2732 & _2887;
    always @(posedge _339) begin
        if (_337)
            _2889 <= _1345;
        else
            if (_2888)
                _2889 <= _163;
    end
    assign _2880 = 5'b10101;
    assign _2881 = _2735 == _2880;
    assign _2882 = _2732 & _2881;
    always @(posedge _339) begin
        if (_337)
            _2883 <= _1345;
        else
            if (_2882)
                _2883 <= _163;
    end
    assign _2874 = 5'b10100;
    assign _2875 = _2735 == _2874;
    assign _2876 = _2732 & _2875;
    always @(posedge _339) begin
        if (_337)
            _2877 <= _1345;
        else
            if (_2876)
                _2877 <= _163;
    end
    assign _2868 = 5'b10011;
    assign _2869 = _2735 == _2868;
    assign _2870 = _2732 & _2869;
    always @(posedge _339) begin
        if (_337)
            _2871 <= _1345;
        else
            if (_2870)
                _2871 <= _163;
    end
    assign _2862 = 5'b10010;
    assign _2863 = _2735 == _2862;
    assign _2864 = _2732 & _2863;
    always @(posedge _339) begin
        if (_337)
            _2865 <= _1345;
        else
            if (_2864)
                _2865 <= _163;
    end
    assign _2856 = 5'b10001;
    assign _2857 = _2735 == _2856;
    assign _2858 = _2732 & _2857;
    always @(posedge _339) begin
        if (_337)
            _2859 <= _1345;
        else
            if (_2858)
                _2859 <= _163;
    end
    assign _2850 = 5'b10000;
    assign _2851 = _2735 == _2850;
    assign _2852 = _2732 & _2851;
    always @(posedge _339) begin
        if (_337)
            _2853 <= _1345;
        else
            if (_2852)
                _2853 <= _163;
    end
    assign _2844 = 5'b01111;
    assign _2845 = _2735 == _2844;
    assign _2846 = _2732 & _2845;
    always @(posedge _339) begin
        if (_337)
            _2847 <= _1345;
        else
            if (_2846)
                _2847 <= _163;
    end
    assign _2838 = 5'b01110;
    assign _2839 = _2735 == _2838;
    assign _2840 = _2732 & _2839;
    always @(posedge _339) begin
        if (_337)
            _2841 <= _1345;
        else
            if (_2840)
                _2841 <= _163;
    end
    assign _2832 = 5'b01101;
    assign _2833 = _2735 == _2832;
    assign _2834 = _2732 & _2833;
    always @(posedge _339) begin
        if (_337)
            _2835 <= _1345;
        else
            if (_2834)
                _2835 <= _163;
    end
    assign _2826 = 5'b01100;
    assign _2827 = _2735 == _2826;
    assign _2828 = _2732 & _2827;
    always @(posedge _339) begin
        if (_337)
            _2829 <= _1345;
        else
            if (_2828)
                _2829 <= _163;
    end
    assign _2820 = 5'b01011;
    assign _2821 = _2735 == _2820;
    assign _2822 = _2732 & _2821;
    always @(posedge _339) begin
        if (_337)
            _2823 <= _1345;
        else
            if (_2822)
                _2823 <= _163;
    end
    assign _2814 = 5'b01010;
    assign _2815 = _2735 == _2814;
    assign _2816 = _2732 & _2815;
    always @(posedge _339) begin
        if (_337)
            _2817 <= _1345;
        else
            if (_2816)
                _2817 <= _163;
    end
    assign _2808 = 5'b01001;
    assign _2809 = _2735 == _2808;
    assign _2810 = _2732 & _2809;
    always @(posedge _339) begin
        if (_337)
            _2811 <= _1345;
        else
            if (_2810)
                _2811 <= _163;
    end
    assign _2802 = 5'b01000;
    assign _2803 = _2735 == _2802;
    assign _2804 = _2732 & _2803;
    always @(posedge _339) begin
        if (_337)
            _2805 <= _1345;
        else
            if (_2804)
                _2805 <= _163;
    end
    assign _2796 = 5'b00111;
    assign _2797 = _2735 == _2796;
    assign _2798 = _2732 & _2797;
    always @(posedge _339) begin
        if (_337)
            _2799 <= _1345;
        else
            if (_2798)
                _2799 <= _163;
    end
    assign _2790 = 5'b00110;
    assign _2791 = _2735 == _2790;
    assign _2792 = _2732 & _2791;
    always @(posedge _339) begin
        if (_337)
            _2793 <= _1345;
        else
            if (_2792)
                _2793 <= _163;
    end
    assign _2784 = 5'b00101;
    assign _2785 = _2735 == _2784;
    assign _2786 = _2732 & _2785;
    always @(posedge _339) begin
        if (_337)
            _2787 <= _1345;
        else
            if (_2786)
                _2787 <= _163;
    end
    assign _2778 = 5'b00100;
    assign _2779 = _2735 == _2778;
    assign _2780 = _2732 & _2779;
    always @(posedge _339) begin
        if (_337)
            _2781 <= _1345;
        else
            if (_2780)
                _2781 <= _163;
    end
    assign _2772 = 5'b00011;
    assign _2773 = _2735 == _2772;
    assign _2774 = _2732 & _2773;
    always @(posedge _339) begin
        if (_337)
            _2775 <= _1345;
        else
            if (_2774)
                _2775 <= _163;
    end
    assign _2766 = 5'b00010;
    assign _2767 = _2735 == _2766;
    assign _2768 = _2732 & _2767;
    always @(posedge _339) begin
        if (_337)
            _2769 <= _1345;
        else
            if (_2768)
                _2769 <= _163;
    end
    assign _2760 = 5'b00001;
    assign _2761 = _2735 == _2760;
    assign _2762 = _2732 & _2761;
    always @(posedge _339) begin
        if (_337)
            _2763 <= _1345;
        else
            if (_2762)
                _2763 <= _163;
    end
    assign _2754 = 5'b00000;
    assign _2737 = _2735 + _2760;
    assign _2738 = _2732 ? _2737 : _2735;
    assign _34 = _2738;
    always @(posedge _339) begin
        if (_337)
            _2735 <= _2754;
        else
            _2735 <= _34;
    end
    assign _2755 = _2735 == _2754;
    assign _2756 = _2732 & _2755;
    always @(posedge _339) begin
        if (_337)
            _2757 <= _1345;
        else
            if (_2756)
                _2757 <= _163;
    end
    assign _2750 = _2748 + _2760;
    assign _2751 = _2745 ? _2750 : _2748;
    assign _35 = _2751;
    always @(posedge _339) begin
        if (_337)
            _2748 <= _2754;
        else
            _2748 <= _35;
    end
    always @* begin
        case (_2748)
        0:
            _2944 <= _2757;
        1:
            _2944 <= _2763;
        2:
            _2944 <= _2769;
        3:
            _2944 <= _2775;
        4:
            _2944 <= _2781;
        5:
            _2944 <= _2787;
        6:
            _2944 <= _2793;
        7:
            _2944 <= _2799;
        8:
            _2944 <= _2805;
        9:
            _2944 <= _2811;
        10:
            _2944 <= _2817;
        11:
            _2944 <= _2823;
        12:
            _2944 <= _2829;
        13:
            _2944 <= _2835;
        14:
            _2944 <= _2841;
        15:
            _2944 <= _2847;
        16:
            _2944 <= _2853;
        17:
            _2944 <= _2859;
        18:
            _2944 <= _2865;
        19:
            _2944 <= _2871;
        20:
            _2944 <= _2877;
        21:
            _2944 <= _2883;
        22:
            _2944 <= _2889;
        23:
            _2944 <= _2895;
        24:
            _2944 <= _2901;
        25:
            _2944 <= _2907;
        26:
            _2944 <= _2913;
        27:
            _2944 <= _2919;
        28:
            _2944 <= _2925;
        29:
            _2944 <= _2931;
        30:
            _2944 <= _2937;
        default:
            _2944 <= _2943;
        endcase
    end
    assign _36 = _2944;
    assign _6889 = _100 ? _1345 : _36;
    assign _6883 = _49[47:40];
    assign _6882 = _49[39:32];
    assign _6881 = _49[31:24];
    assign _6880 = _49[23:16];
    assign _6879 = _49[15:8];
    assign _3306 = 3'b111;
    assign _3307 = _2951 == _3306;
    assign _3308 = _2948 & _3307;
    assign _3305 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _339) begin
        if (_337)
            _3309 <= _3305;
        else
            if (_3308)
                _3309 <= _47;
    end
    assign _3300 = 3'b110;
    assign _3301 = _2951 == _3300;
    assign _3302 = _2948 & _3301;
    always @(posedge _339) begin
        if (_337)
            _3303 <= _3305;
        else
            if (_3302)
                _3303 <= _47;
    end
    assign _3294 = 3'b101;
    assign _3295 = _2951 == _3294;
    assign _3296 = _2948 & _3295;
    always @(posedge _339) begin
        if (_337)
            _3297 <= _3305;
        else
            if (_3296)
                _3297 <= _47;
    end
    assign _3288 = 3'b100;
    assign _3289 = _2951 == _3288;
    assign _3290 = _2948 & _3289;
    always @(posedge _339) begin
        if (_337)
            _3291 <= _3305;
        else
            if (_3290)
                _3291 <= _47;
    end
    assign _3282 = 3'b011;
    assign _3283 = _2951 == _3282;
    assign _3284 = _2948 & _3283;
    always @(posedge _339) begin
        if (_337)
            _3285 <= _3305;
        else
            if (_3284)
                _3285 <= _47;
    end
    assign _3276 = 3'b010;
    assign _3277 = _2951 == _3276;
    assign _3278 = _2948 & _3277;
    always @(posedge _339) begin
        if (_337)
            _3279 <= _3305;
        else
            if (_3278)
                _3279 <= _47;
    end
    assign _3270 = 3'b001;
    assign _3271 = _2951 == _3270;
    assign _3272 = _2948 & _3271;
    always @(posedge _339) begin
        if (_337)
            _3273 <= _3305;
        else
            if (_3272)
                _3273 <= _47;
    end
    assign _2953 = _2951 + _3270;
    assign _2954 = _2948 ? _2953 : _2951;
    assign _37 = _2954;
    always @(posedge _339) begin
        if (_337)
            _2951 <= _1137;
        else
            _2951 <= _37;
    end
    assign _3265 = _2951 == _1137;
    assign _3266 = _2948 & _3265;
    assign _2656 = { _2648,
                     f_unexp_now };
    assign _2658 = f_amb_now ? _2432 : _2656;
    assign _3245 = _3136 - _3241;
    assign _2962 = 29'b11111111111111111111111111111;
    assign _2961 = 29'b00000000000000000000000000000;
    assign _2964 = 29'b00000000000000000000000000001;
    assign _2965 = ts_hi_m1 + _2964;
    assign _2958 = ts_reg[2:0];
    assign _2960 = _2958 == _3306;
    assign _2966 = _2960 ? _2965 : ts_hi_m1;
    assign _38 = _2966;
    always @(posedge _339) begin
        if (_337)
            ts_hi_m1 <= _2962;
        else
            ts_hi_m1 <= _38;
    end
    assign _3243 = ts_reg[31:3];
    assign _2984 = _2971 + _3270;
    assign _2980 = _2971 == _3306;
    assign _2981 = ~ _2980;
    assign _2978 = _750[0:0];
    assign _2982 = _2978 & _2981;
    assign _2985 = _2982 ? _2984 : _2971;
    assign _2975 = _750[0:0];
    assign _2976 = ~ _2975;
    assign _2973 = _382[0:0];
    assign _2972 = f_chg_now[0:0];
    assign _2974 = _2972 & _2973;
    assign _2977 = _2974 & _2976;
    assign _2987 = _2977 ? _3270 : _2985;
    assign _2968 = _346 == _1336;
    assign _2988 = _2968 ? _2987 : _2971;
    assign _39 = _2988;
    always @(posedge _339) begin
        if (_337)
            _2971 <= _1137;
        else
            _2971 <= _39;
    end
    assign _3234 = _750[0:0];
    assign _3236 = _3234 ? _2971 : _1137;
    assign _3005 = _2992 + _3270;
    assign _3001 = _2992 == _3306;
    assign _3002 = ~ _3001;
    assign _2999 = _750[1:1];
    assign _3003 = _2999 & _3002;
    assign _3006 = _3003 ? _3005 : _2992;
    assign _2996 = _750[1:1];
    assign _2997 = ~ _2996;
    assign _2994 = _382[1:1];
    assign _2993 = f_chg_now[1:1];
    assign _2995 = _2993 & _2994;
    assign _2998 = _2995 & _2997;
    assign _3008 = _2998 ? _3270 : _3006;
    assign _2989 = _346 == _1336;
    assign _3009 = _2989 ? _3008 : _2992;
    assign _40 = _3009;
    always @(posedge _339) begin
        if (_337)
            _2992 <= _1137;
        else
            _2992 <= _40;
    end
    assign _3231 = _750[1:1];
    assign _3233 = _3231 ? _2992 : _1137;
    assign _3237 = _3193 ? _3236 : _3233;
    assign _3026 = _3013 + _3270;
    assign _3022 = _3013 == _3306;
    assign _3023 = ~ _3022;
    assign _3020 = _750[2:2];
    assign _3024 = _3020 & _3023;
    assign _3027 = _3024 ? _3026 : _3013;
    assign _3017 = _750[2:2];
    assign _3018 = ~ _3017;
    assign _3015 = _382[2:2];
    assign _3014 = f_chg_now[2:2];
    assign _3016 = _3014 & _3015;
    assign _3019 = _3016 & _3018;
    assign _3029 = _3019 ? _3270 : _3027;
    assign _3010 = _346 == _1336;
    assign _3030 = _3010 ? _3029 : _3013;
    assign _41 = _3030;
    always @(posedge _339) begin
        if (_337)
            _3013 <= _1137;
        else
            _3013 <= _41;
    end
    assign _3227 = _750[2:2];
    assign _3229 = _3227 ? _3013 : _1137;
    assign _3047 = _3034 + _3270;
    assign _3043 = _3034 == _3306;
    assign _3044 = ~ _3043;
    assign _3041 = _750[3:3];
    assign _3045 = _3041 & _3044;
    assign _3048 = _3045 ? _3047 : _3034;
    assign _3038 = _750[3:3];
    assign _3039 = ~ _3038;
    assign _3036 = _382[3:3];
    assign _3035 = f_chg_now[3:3];
    assign _3037 = _3035 & _3036;
    assign _3040 = _3037 & _3039;
    assign _3050 = _3040 ? _3270 : _3048;
    assign _3031 = _346 == _1336;
    assign _3051 = _3031 ? _3050 : _3034;
    assign _42 = _3051;
    always @(posedge _339) begin
        if (_337)
            _3034 <= _1137;
        else
            _3034 <= _42;
    end
    assign _3224 = _750[3:3];
    assign _3226 = _3224 ? _3034 : _1137;
    assign _3230 = _3196 ? _3229 : _3226;
    assign _3238 = _3195 ? _3237 : _3230;
    assign _3068 = _3055 + _3270;
    assign _3064 = _3055 == _3306;
    assign _3065 = ~ _3064;
    assign _3062 = _750[4:4];
    assign _3066 = _3062 & _3065;
    assign _3069 = _3066 ? _3068 : _3055;
    assign _3059 = _750[4:4];
    assign _3060 = ~ _3059;
    assign _3057 = _382[4:4];
    assign _3056 = f_chg_now[4:4];
    assign _3058 = _3056 & _3057;
    assign _3061 = _3058 & _3060;
    assign _3071 = _3061 ? _3270 : _3069;
    assign _3052 = _346 == _1336;
    assign _3072 = _3052 ? _3071 : _3055;
    assign _43 = _3072;
    always @(posedge _339) begin
        if (_337)
            _3055 <= _1137;
        else
            _3055 <= _43;
    end
    assign _3219 = _750[4:4];
    assign _3221 = _3219 ? _3055 : _1137;
    assign _3089 = _3076 + _3270;
    assign _3085 = _3076 == _3306;
    assign _3086 = ~ _3085;
    assign _3083 = _750[5:5];
    assign _3087 = _3083 & _3086;
    assign _3090 = _3087 ? _3089 : _3076;
    assign _3080 = _750[5:5];
    assign _3081 = ~ _3080;
    assign _3078 = _382[5:5];
    assign _3077 = f_chg_now[5:5];
    assign _3079 = _3077 & _3078;
    assign _3082 = _3079 & _3081;
    assign _3092 = _3082 ? _3270 : _3090;
    assign _3073 = _346 == _1336;
    assign _3093 = _3073 ? _3092 : _3076;
    assign _44 = _3093;
    always @(posedge _339) begin
        if (_337)
            _3076 <= _1137;
        else
            _3076 <= _44;
    end
    assign _3216 = _750[5:5];
    assign _3218 = _3216 ? _3076 : _1137;
    assign _3222 = _3200 ? _3221 : _3218;
    assign _3110 = _3097 + _3270;
    assign _3106 = _3097 == _3306;
    assign _3107 = ~ _3106;
    assign _3104 = _750[6:6];
    assign _3108 = _3104 & _3107;
    assign _3111 = _3108 ? _3110 : _3097;
    assign _3101 = _750[6:6];
    assign _3102 = ~ _3101;
    assign _3099 = _382[6:6];
    assign _3098 = f_chg_now[6:6];
    assign _3100 = _3098 & _3099;
    assign _3103 = _3100 & _3102;
    assign _3113 = _3103 ? _3270 : _3111;
    assign _3094 = _346 == _1336;
    assign _3114 = _3094 ? _3113 : _3097;
    assign _45 = _3114;
    always @(posedge _339) begin
        if (_337)
            _3097 <= _1137;
        else
            _3097 <= _45;
    end
    assign _3212 = _750[6:6];
    assign _3214 = _3212 ? _3097 : _1137;
    assign _3131 = _3118 + _3270;
    assign _3127 = _3118 == _3306;
    assign _3128 = ~ _3127;
    assign _3125 = _750[7:7];
    assign _3129 = _3125 & _3128;
    assign _3132 = _3129 ? _3131 : _3118;
    assign _3122 = _750[7:7];
    assign _3123 = ~ _3122;
    assign _3120 = _382[7:7];
    assign _3119 = f_chg_now[7:7];
    assign _3121 = _3119 & _3120;
    assign _3124 = _3121 & _3123;
    assign _3134 = _3124 ? _3270 : _3132;
    assign _3115 = _346 == _1336;
    assign _3135 = _3115 ? _3134 : _3118;
    assign _46 = _3135;
    always @(posedge _339) begin
        if (_337)
            _3118 <= _1137;
        else
            _3118 <= _46;
    end
    assign _3209 = _750[7:7];
    assign _3211 = _3209 ? _3118 : _1137;
    assign _3215 = _3203 ? _3214 : _3211;
    assign _3223 = _3202 ? _3222 : _3215;
    assign _3239 = _3199 ? _3238 : _3223;
    assign _3204 = _780[7:7];
    assign _3203 = _780[6:6];
    assign _3205 = _3203 | _3204;
    assign _3201 = _780[5:5];
    assign _3200 = _780[4:4];
    assign _3202 = _3200 | _3201;
    assign _3206 = _3202 | _3205;
    assign _3197 = _780[3:3];
    assign _3196 = _780[2:2];
    assign _3198 = _3196 | _3197;
    assign _3194 = _780[1:1];
    assign _3193 = _780[0:0];
    assign _3195 = _3193 | _3194;
    assign _3199 = _3195 | _3198;
    assign _3207 = _3199 | _3206;
    assign _3240 = _3207 ? _3239 : _1137;
    assign _3182 = f_watch[0:0];
    assign _3181 = _382[0:0];
    assign _3183 = _3181 & _3182;
    assign _3185 = _3183 ? _602 : _1137;
    assign _3177 = f_watch[1:1];
    assign _3176 = _382[1:1];
    assign _3178 = _3176 & _3177;
    assign _3180 = _3178 ? _581 : _1137;
    assign _3186 = _3180 < _3185;
    assign _3187 = _3186 ? _3185 : _3180;
    assign _3170 = f_watch[2:2];
    assign _3169 = _382[2:2];
    assign _3171 = _3169 & _3170;
    assign _3173 = _3171 ? _558 : _1137;
    assign _3165 = f_watch[3:3];
    assign _3164 = _382[3:3];
    assign _3166 = _3164 & _3165;
    assign _3168 = _3166 ? _537 : _1137;
    assign _3174 = _3168 < _3173;
    assign _3175 = _3174 ? _3173 : _3168;
    assign _3188 = _3175 < _3187;
    assign _3189 = _3188 ? _3187 : _3175;
    assign _3156 = f_watch[4:4];
    assign _3155 = _382[4:4];
    assign _3157 = _3155 & _3156;
    assign _3159 = _3157 ? _512 : _1137;
    assign _3151 = f_watch[5:5];
    assign _3150 = _382[5:5];
    assign _3152 = _3150 & _3151;
    assign _3154 = _3152 ? _491 : _1137;
    assign _3160 = _3154 < _3159;
    assign _3161 = _3160 ? _3159 : _3154;
    assign _3144 = f_watch[6:6];
    assign _3143 = _382[6:6];
    assign _3145 = _3143 & _3144;
    assign _3147 = _3145 ? _468 : _1137;
    assign _3139 = f_watch[7:7];
    assign _3138 = _382[7:7];
    assign _3140 = _3138 & _3139;
    assign _3142 = _3140 ? _447 : _1137;
    assign _3148 = _3142 < _3147;
    assign _3149 = _3148 ? _3147 : _3142;
    assign _3162 = _3149 < _3161;
    assign _3163 = _3162 ? _3161 : _3149;
    assign _3190 = _3163 < _3189;
    assign _3191 = _3190 ? _3189 : _3163;
    assign _3192 = f_unexp_now ? _3191 : _1137;
    assign _3241 = f_amb_now ? _3240 : _3192;
    assign _3136 = ts_reg[2:0];
    assign _3242 = _3136 < _3241;
    assign _3244 = _3242 ? ts_hi_m1 : _3243;
    assign _3246 = { _3244,
                     _3245 };
    assign _3247 = { _3246,
                     _1265,
                     _2658,
                     _369 };
    always @(posedge _339) begin
        if (_337)
            _3250 <= _3305;
        else
            _3250 <= _3247;
    end
    assign _47 = _3250;
    always @(posedge _339) begin
        if (_337)
            _3267 <= _3305;
        else
            if (_3266)
                _3267 <= _47;
    end
    assign _3260 = _3258 + _3270;
    assign _3261 = _3255 ? _3260 : _3258;
    assign _48 = _3261;
    always @(posedge _339) begin
        if (_337)
            _3258 <= _1137;
        else
            _3258 <= _48;
    end
    always @* begin
        case (_3258)
        0:
            _3310 <= _3267;
        1:
            _3310 <= _3273;
        2:
            _3310 <= _3279;
        3:
            _3310 <= _3285;
        4:
            _3310 <= _3291;
        5:
            _3310 <= _3297;
        6:
            _3310 <= _3303;
        default:
            _3310 <= _3309;
        endcase
    end
    assign _49 = _3310;
    assign _6878 = _49[7:0];
    assign _6877 = _1393[2:0];
    always @* begin
        case (_6877)
        0:
            _6884 <= _6878;
        1:
            _6884 <= _6879;
        2:
            _6884 <= _6880;
        3:
            _6884 <= _6881;
        4:
            _6884 <= _6882;
        default:
            _6884 <= _6883;
        endcase
    end
    assign _6886 = _99 ? _1345 : _6884;
    assign _6875 = _52[31:24];
    assign _6874 = _52[23:16];
    assign _6873 = _52[15:8];
    assign _51 = ram_cov_rdata;
    assign _3311 = ~ f_sweeping;
    assign _3312 = _1373 & _3311;
    assign _3314 = _3312 ? _51 : _1312;
    assign _52 = _3314;
    assign _6872 = _52[7:0];
    assign _6871 = _1393[1:0];
    always @* begin
        case (_6871)
        0:
            _6876 <= _6872;
        1:
            _6876 <= _6873;
        2:
            _6876 <= _6874;
        default:
            _6876 <= _6875;
        endcase
    end
    assign _6865 = _53[23:20];
    assign _6866 = { _2307,
                     _6865 };
    assign _6863 = _53[19:12];
    assign _6861 = _53[11:8];
    assign _6862 = { _2307,
                     _6861 };
    assign _3315 = { _1789,
                     _2163 };
    assign _53 = _3315;
    assign _6859 = _53[7:0];
    assign _6858 = _60[39:32];
    assign _6857 = _60[31:24];
    assign _6856 = _60[23:16];
    assign _6855 = _60[15:8];
    assign _3350 = 8'b00000001;
    assign _3351 = _3345 + _3350;
    assign _3347 = _3345 == _1343;
    assign _3348 = ~ _3347;
    assign _3339 = ~ _2100;
    assign _3336 = _2139 == _1137;
    assign _3337 = ~ _3336;
    assign _3333 = _1847 | _675;
    assign _3330 = ~ _2102;
    assign _3331 = _3329 & _3330;
    assign _3332 = _3331 & _1851;
    assign _3334 = _3332 & _3333;
    assign _3338 = _3334 & _3337;
    assign _3340 = _3338 & _3339;
    assign _3326 = _3321 & _3325;
    assign _3341 = _3326 | _3340;
    assign _3342 = _3341 | _92;
    assign _3349 = _3342 & _3348;
    assign _3352 = _3349 ? _3351 : _3345;
    assign _3354 = _3318 ? _1345 : _3352;
    assign _54 = _3354;
    always @(posedge _339) begin
        if (_337)
            _3345 <= _1345;
        else
            _3345 <= _54;
    end
    assign _3393 = _3387 + _3350;
    assign _3389 = _3387 == _1343;
    assign _3390 = ~ _3389;
    assign _3381 = ~ _1707;
    assign _3378 = _1746 == _1137;
    assign _3379 = ~ _3378;
    assign _3375 = _1451 | _689;
    assign _3372 = ~ _1709;
    assign _3373 = _3371 & _3372;
    assign _3374 = _3373 & _1455;
    assign _3376 = _3374 & _3375;
    assign _3380 = _3376 & _3379;
    assign _3382 = _3380 & _3381;
    assign _3325 = _3322 ? _3324 : _660;
    assign _3367 = _3364 & _3325;
    assign _3368 = _3366 | _3367;
    assign _3383 = _3368 | _3382;
    assign _3384 = _3383 | _91;
    assign _3391 = _3384 & _3390;
    assign _3394 = _3391 ? _3393 : _3387;
    assign _3396 = _3318 ? _1345 : _3394;
    assign _55 = _3396;
    always @(posedge _339) begin
        if (_337)
            _3387 <= _1345;
        else
            _3387 <= _55;
    end
    assign _3432 = _3426 + _3350;
    assign _3428 = _3426 == _1343;
    assign _3429 = ~ _3428;
    assign _3422 = _3419 & _660;
    assign _3423 = _3421 | _3422;
    assign _3430 = _3423 & _3429;
    assign _3433 = _3430 ? _3432 : _3426;
    assign _3435 = _3318 ? _1345 : _3433;
    assign _56 = _3435;
    always @(posedge _339) begin
        if (_337)
            _3426 <= _1345;
        else
            _3426 <= _56;
    end
    assign _3445 = _3439 + _3350;
    assign _3441 = _3439 == _1343;
    assign _3442 = ~ _3441;
    assign _3443 = _3436 & _3442;
    assign _3446 = _3443 ? _3445 : _3439;
    assign _3448 = _3318 ? _1345 : _3446;
    assign _57 = _3448;
    always @(posedge _339) begin
        if (_337)
            _3439 <= _1345;
        else
            _3439 <= _57;
    end
    assign _3477 = _3471 + _3350;
    assign _3473 = _3471 == _1343;
    assign _3474 = ~ _3473;
    assign _3475 = _3468 & _3474;
    assign _3478 = _3475 ? _3477 : _3471;
    assign _3462 = _1323[5:5];
    assign _3461 = _3459 == _2307;
    assign _3463 = _3461 ? _3462 : _1129;
    assign _3464 = _3457 ? _3463 : _1129;
    assign _58 = _3464;
    always @(posedge _339) begin
        if (_337)
            _3318 <= _1129;
        else
            _3318 <= _58;
    end
    assign _3480 = _3318 ? _1345 : _3478;
    assign _59 = _3480;
    always @(posedge _339) begin
        if (_337)
            _3471 <= _1345;
        else
            _3471 <= _59;
    end
    assign _3481 = { _3471,
                     _3439,
                     _3426,
                     _3387,
                     _3345 };
    assign _60 = _3481;
    assign _6854 = _60[7:0];
    assign _6853 = _1393[3:0];
    always @* begin
        case (_6853)
        0:
            _6868 <= _6854;
        1:
            _6868 <= _6855;
        2:
            _6868 <= _6856;
        3:
            _6868 <= _6857;
        4:
            _6868 <= _6858;
        5:
            _6868 <= _6859;
        6:
            _6868 <= _6862;
        7:
            _6868 <= _6863;
        8:
            _6868 <= _6866;
        default:
            _6868 <= _1345;
        endcase
    end
    assign _61 = _1435;
    assign _6849 = { gnd,
                     _61 };
    assign _6848 = { _1137,
                     _2689 };
    assign _6845 = _2677[4:0];
    assign _6843 = _2677[5:5];
    assign _6846 = { _6843,
                     _2432,
                     _6845 };
    assign _6842 = 8'b01000000;
    assign _6841 = 8'b00100000;
    assign _6840 = 8'b00100100;
    assign _6839 = 8'b00000010;
    assign _3535 = 1'b1;
    assign _3497 = _2431 & _3496;
    assign _3531 = _3497 & _3530;
    assign _3536 = _3531 ? _3535 : _3534;
    assign _3538 = _3484 ? _1129 : _3536;
    assign _62 = _3538;
    always @(posedge _339) begin
        if (_337)
            _3534 <= _1129;
        else
            _3534 <= _62;
    end
    assign _63 = _3534;
    assign _64 = f_sweeping;
    assign _65 = f_image_valid;
    assign _6838 = { _65,
                     _64,
                     _63,
                     _2754 };
    assign _3547 = _1393[3:0];
    assign _3549 = _3547 == _2297;
    assign _3550 = _3549 ? _1323 : _2501;
    assign _3551 = _3546 ? _3550 : _2501;
    assign _66 = _3551;
    always @(posedge _339) begin
        if (_337)
            _2501 <= _1345;
        else
            _2501 <= _66;
    end
    assign _3552 = _1393[3:0];
    assign _3554 = _3552 == _2302;
    assign _3555 = _3554 ? _1323 : _2504;
    assign _3556 = _3546 ? _3555 : _2504;
    assign _67 = _3556;
    always @(posedge _339) begin
        if (_337)
            _2504 <= _1345;
        else
            _2504 <= _67;
    end
    assign _3557 = _1393[3:0];
    assign _3559 = _3557 == _2307;
    assign _3560 = _3559 ? _1323 : _2507;
    assign _3561 = _3546 ? _3560 : _2507;
    assign _68 = _3561;
    always @(posedge _339) begin
        if (_337)
            _2507 <= _1345;
        else
            _2507 <= _68;
    end
    assign _6836 = _1393[3:0];
    always @* begin
        case (_6836)
        0:
            _6851 <= _2507;
        1:
            _6851 <= _2504;
        2:
            _6851 <= _2501;
        3:
            _6851 <= _6838;
        4:
            _6851 <= _6839;
        5:
            _6851 <= _6840;
        6:
            _6851 <= _6841;
        7:
            _6851 <= _6842;
        8:
            _6851 <= _6499;
        9:
            _6851 <= _6507;
        10:
            _6851 <= _6515;
        11:
            _6851 <= _6523;
        12:
            _6851 <= _6846;
        13:
            _6851 <= _6848;
        14:
            _6851 <= _6849;
        default:
            _6851 <= _1345;
        endcase
    end
    assign _6832 = _71[15:8];
    assign _3595 = _3593 ? _3270 : _3584;
    assign _3583 = f_lane0_out ? _3288 : _3276;
    assign _3584 = _3577 ? _3583 : _3580;
    assign _3596 = _2045 ? _3595 : _3584;
    assign _3598 = _3563 ? _1137 : _3596;
    assign _3600 = _3329 ? _1137 : _3598;
    assign _69 = _3600;
    always @(posedge _339) begin
        if (_337)
            _3580 <= _1137;
        else
            _3580 <= _69;
    end
    assign _3641 = { _675,
                     _678,
                     _681,
                     _684,
                     gnd,
                     _3580 };
    assign _3634 = _3632 ? _3270 : _3623;
    assign _3622 = f_lane1_out ? _3288 : _3276;
    assign _3623 = _3616 ? _3622 : _3619;
    assign _3635 = _1652 ? _3634 : _3623;
    assign _3637 = _3602 ? _1137 : _3635;
    assign _3639 = _3371 ? _1137 : _3637;
    assign _70 = _3639;
    always @(posedge _339) begin
        if (_337)
            _3619 <= _1137;
        else
            _3619 <= _70;
    end
    assign _3640 = { _689,
                     _692,
                     _695,
                     _698,
                     gnd,
                     _3619 };
    assign _3642 = { _3640,
                     _3641 };
    assign _71 = _3642;
    assign _6831 = _71[7:0];
    assign _6830 = _3648[23:16];
    assign _6829 = _3648[15:8];
    assign _3647 = 24'b000000000000000000000000;
    assign _3659 = _74[31:8];
    assign _3655 = _1393[3:0];
    assign _3657 = _3655 == _2267;
    assign _3653 = _1307 == _1137;
    assign _3651 = _1299 & _1304;
    assign _3654 = _3651 & _3653;
    assign _3658 = _3654 & _3657;
    assign _3660 = _3658 ? _3659 : _3648;
    assign _3661 = _3650 ? _3660 : _3648;
    assign _3662 = _3645 ? _3661 : _3648;
    assign _72 = _3662;
    always @(posedge _339) begin
        if (_337)
            _3648 <= _3647;
        else
            _3648 <= _72;
    end
    assign _6828 = _3648[7:0];
    assign _3663 = 32'b00000000000000000000000000000001;
    assign _3664 = ts_reg + _3663;
    assign _73 = _3664;
    always @(posedge _339) begin
        if (_337)
            ts_reg <= _1312;
        else
            ts_reg <= _73;
    end
    assign _74 = ts_reg;
    assign _6827 = _74[7:0];
    assign _75 = _1265;
    assign _6826 = { _2432,
                     _75 };
    assign _3737 = _3733 ? _3725 : _3736;
    assign _3739 = _3484 ? _1137 : _3737;
    assign _76 = _3739;
    always @(posedge _339) begin
        if (_337)
            _3736 <= _1137;
        else
            _3736 <= _76;
    end
    assign _77 = _3736;
    assign _3732 = ~ _3731;
    assign _3722 = _3670 ? _3270 : _3276;
    assign _3719 = _3694 ? _3282 : _3288;
    assign _3723 = _3686 ? _3722 : _3719;
    assign _3715 = _3703 ? _3294 : _3300;
    assign _3716 = _3708 ? _3715 : _3306;
    assign _3724 = _3699 ? _3723 : _3716;
    assign _3707 = _3706 & _3322;
    assign _3700 = _1772 | _1371;
    assign _3701 = _3700 | _3678;
    assign _3702 = _3701 | _1425;
    assign _3703 = f_sweeping & _3702;
    assign _3708 = _3703 | _3707;
    assign _3709 = _3708 | _1441;
    assign _3695 = f_image_valid & _2423;
    assign _3696 = ~ _3695;
    assign _3697 = _2408 & _3696;
    assign _3692 = _3689[1:1];
    assign _3693 = _3692 & _2350;
    assign _3747 = _1393[5:5];
    assign _3749 = _3747 == _1129;
    assign _3751 = _3749 ? _1336 : _2432;
    assign _3744 = _1393[5:5];
    assign _3746 = _3744 == _3535;
    assign _3753 = _3746 ? _1337 : _3751;
    assign _3754 = _3742 ? _3753 : _2432;
    assign _78 = _3754;
    always @(posedge _339) begin
        if (_337)
            _3689 <= _2432;
        else
            _3689 <= _78;
    end
    assign _3690 = _3689[0:0];
    assign _3691 = _3690 & _2324;
    assign _3694 = _3691 | _3693;
    assign _3698 = _3694 | _3697;
    assign _79 = _1261;
    always @(posedge _339) begin
        if (_337)
            _1329 <= _1129;
        else
            _1329 <= _79;
    end
    assign _3683 = _1261 | _1329;
    assign _3682 = _1371 & _1373;
    assign _3684 = _3682 & _3683;
    assign _3680 = ~ _1373;
    assign _3677 = _1307 == _3276;
    assign _3672 = _1291 == _1137;
    assign _3673 = _3645 & _3672;
    assign _3674 = _3673 & _1299;
    assign _3675 = _3674 & _1304;
    assign _3678 = _3675 & _3677;
    assign _1395 = 2'b11;
    assign _1394 = _1393[1:0];
    assign _1396 = _1394 == _1395;
    assign _3757 = _1396 ? _3535 : _1129;
    assign _1309 = _1307 == _3276;
    assign _1310 = _1306 & _1309;
    assign _3758 = _1310 ? _3757 : _1129;
    assign _80 = _3758;
    always @(posedge _339) begin
        if (_337)
            _1371 <= _1129;
        else
            _1371 <= _80;
    end
    assign _3679 = _1371 | _3678;
    assign _3681 = _3679 & _3680;
    assign _3685 = _3681 | _3684;
    assign _3669 = ~ _1373;
    assign _3668 = _1772 | _3667;
    assign _3670 = _3668 & _3669;
    assign _3686 = _3670 | _3685;
    assign _3699 = _3686 | _3698;
    assign _3710 = _3699 | _3709;
    assign _3725 = _3710 ? _3724 : _1137;
    assign _3727 = _3725 == _1137;
    assign _3728 = ~ _3727;
    assign _3733 = _3728 & _3732;
    assign _3765 = _3733 ? _3535 : _3731;
    assign _3761 = _1323[3:3];
    assign _3760 = _3459 == _2307;
    assign _3762 = _3760 ? _3761 : _1129;
    assign _3763 = _3457 ? _3762 : _1129;
    assign _81 = _3763;
    always @(posedge _339) begin
        if (_337)
            _3484 <= _1129;
        else
            _3484 <= _81;
    end
    assign _3767 = _3484 ? _1129 : _3765;
    assign _82 = _3767;
    always @(posedge _339) begin
        if (_337)
            _3731 <= _1129;
        else
            _3731 <= _82;
    end
    assign _83 = _3731;
    assign _84 = _658;
    assign _85 = _1266;
    always @(posedge _339) begin
        if (_337)
            _1269 <= _1345;
        else
            _1269 <= _85;
    end
    assign _1266 = { _1265,
                     f_winner };
    assign _3466 = _1266 == _1269;
    assign _3467 = ~ _3466;
    assign _3768 = ~ _1261;
    assign _3769 = _1258 & _3768;
    assign _86 = _3769;
    always @(posedge _339) begin
        if (_337)
            _1261 <= _1129;
        else
            _1261 <= _86;
    end
    assign _1257 = _1256[2:2];
    assign _1258 = _1253 & _1257;
    assign _3465 = _1258 & _1261;
    assign _3468 = _3465 & _3467;
    assign _3771 = _3468 ? _3535 : _2667;
    assign _3773 = _2424 ? _1129 : _3771;
    assign _87 = _3773;
    always @(posedge _339) begin
        if (_337)
            _2667 <= _1129;
        else
            _2667 <= _87;
    end
    assign _88 = _2667;
    assign _3436 = _105 & _2946;
    assign _3778 = _3436 ? _3535 : _3776;
    assign _3780 = _2424 ? _1129 : _3778;
    assign _89 = _3780;
    always @(posedge _339) begin
        if (_337)
            _3776 <= _1129;
        else
            _3776 <= _89;
    end
    assign _90 = _3776;
    assign _3781 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3781;
    assign _91 = f_pkt_drop1;
    assign _3783 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3783;
    assign _92 = f_pkt_drop0;
    assign _3790 = _92 | _91;
    assign _3788 = _280 & _3324;
    assign _3420 = ~ _3419;
    assign _3413 = _3399 & f_eng_push;
    assign _3421 = _3413 & _3420;
    assign _3365 = ~ _3364;
    assign _3361 = _3357 & _3360;
    assign _3366 = _3361 & _3365;
    assign _3785 = _3366 | _3421;
    assign _93 = _3785;
    assign _3786 = f_rx_push & _660;
    assign _3787 = _3786 | _93;
    assign _3789 = _3787 | _3788;
    assign _3791 = _3789 | _3790;
    assign _3793 = _3791 ? _3535 : _2664;
    assign _3795 = _2424 ? _1129 : _3793;
    assign _94 = _3795;
    always @(posedge _339) begin
        if (_337)
            _2664 <= _1129;
        else
            _2664 <= _94;
    end
    assign _95 = _2664;
    assign _6824 = { _95,
                     _90,
                     _88,
                     _84,
                     _83,
                     _77 };
    assign _3797 = _3459 == _2287;
    assign _3798 = _3797 ? _1323 : _2498;
    assign _3799 = _3457 ? _3798 : _2498;
    assign _96 = _3799;
    always @(posedge _339) begin
        if (_337)
            _2498 <= _1345;
        else
            _2498 <= _96;
    end
    assign _6823 = { _2432,
                     _2420 };
    assign _6821 = { _2432,
                     _2415 };
    assign _6819 = { _2432,
                     _1256 };
    assign _97 = f_in_fetch;
    assign _98 = _3324;
    assign _99 = _2696;
    assign _6816 = ~ _99;
    assign _100 = _2743;
    assign _6815 = ~ _100;
    assign _2628 = _757[60:60];
    assign _2629 = f_in_eval & _2628;
    assign _101 = _2629;
    assign _3808 = _757[61:61];
    assign _3809 = _2430 & _3808;
    assign _3811 = _3809 ? _3535 : _2702;
    assign _3802 = _1323[2:2];
    assign _3801 = _3459 == _2307;
    assign _3803 = _3801 ? _3802 : _1129;
    assign _3804 = _3457 ? _3803 : _1129;
    assign _102 = _3804;
    always @(posedge _339) begin
        if (_337)
            _3807 <= _1129;
        else
            _3807 <= _102;
    end
    assign _3813 = _3807 ? _1129 : _3811;
    assign _3815 = _2424 ? _1129 : _3813;
    assign _103 = _3815;
    always @(posedge _339) begin
        if (_337)
            _2702 <= _1129;
        else
            _2702 <= _103;
    end
    assign _3835 = _106 + _2302;
    assign _3833 = _106 - _2302;
    assign _3836 = _2948 ? _3835 : _3833;
    assign _3254 = ~ _2696;
    assign _3821 = _1393[2:0];
    assign _3823 = _3821 == _3294;
    assign _3819 = _1307 == _3282;
    assign _3820 = _3817 & _3819;
    assign _3824 = _3820 & _3823;
    assign _3827 = _3824 ? _3535 : _1129;
    assign _104 = _3827;
    always @(posedge _339) begin
        if (_337)
            _3253 <= _1129;
        else
            _3253 <= _104;
    end
    assign _3255 = _3253 & _3254;
    assign _2946 = _106 == _2267;
    assign _2947 = ~ _2946;
    always @(posedge _339) begin
        if (_337)
            _3830 <= _1129;
        else
            _3830 <= f_viol_now;
    end
    assign _105 = _3830;
    assign _2948 = _105 & _2947;
    assign _3831 = _2948 ^ _3255;
    assign _3837 = _3831 ? _3836 : _106;
    always @(posedge _339) begin
        if (_337)
            _3840 <= _2307;
        else
            _3840 <= _3837;
    end
    assign _106 = _3840;
    assign _2696 = _106 == _2307;
    assign _2697 = ~ _2696;
    assign _3844 = _1323[4:0];
    assign _3841 = _1393[3:0];
    assign _3843 = _3841 == _2242;
    assign _3845 = _3843 ? _3844 : _2689;
    assign _3846 = _3546 ? _3845 : _2689;
    assign _107 = _3846;
    always @(posedge _339) begin
        if (_337)
            _2689 <= _2754;
        else
            _2689 <= _107;
    end
    assign _2690 = { gnd,
                     _2689 };
    assign _2691 = _2690 < _281;
    assign _2692 = ~ _2691;
    assign _2686 = _2677[5:5];
    assign _2693 = _2686 & _2692;
    assign _2676 = 6'b000000;
    assign _3851 = _1323[4:0];
    assign _3850 = _1323[7:7];
    assign _3852 = { _3850,
                     _3851 };
    assign _3847 = _1393[3:0];
    assign _3849 = _3847 == _2247;
    assign _3853 = _3849 ? _3852 : _2677;
    assign _3854 = _3546 ? _3853 : _2677;
    assign _108 = _3854;
    always @(posedge _339) begin
        if (_337)
            _2677 <= _2676;
        else
            _2677 <= _108;
    end
    assign _2678 = _2677[4:0];
    assign _2680 = _2678 == _2754;
    assign _2682 = _2680 ? _2760 : _2678;
    assign _2683 = { gnd,
                     _2682 };
    assign _2684 = _139 < _2683;
    assign _2685 = ~ _2684;
    assign _2694 = _2685 | _2693;
    assign _2698 = _2694 | _2697;
    assign _2699 = _2698 | _2633;
    assign _2703 = _2699 | _2702;
    assign _109 = _2703;
    assign _3860 = f_policy == _1395;
    assign _3862 = _3860 ? _3535 : _2633;
    assign _3858 = f_policy == _2432;
    assign _3864 = _3858 ? _3535 : _3862;
    assign _3865 = f_viol_now ? _3864 : _2633;
    assign _3866 = _1253 ? _2633 : _3865;
    assign _3856 = _346 == _1337;
    assign _3867 = _3856 ? _3866 : _2633;
    assign _3869 = _2424 ? _1129 : _3867;
    assign _110 = _3869;
    always @(posedge _339) begin
        if (_337)
            _2633 <= _1129;
        else
            _2633 <= _110;
    end
    assign _111 = _2633;
    assign _6748 = _2430 ? _1337 : _346;
    assign _6744 = _3885 ? _1336 : _346;
    assign _6735 = f_policy == _1395;
    assign _6737 = _6735 ? _2432 : _346;
    assign _6734 = f_policy == _1337;
    assign _6739 = _6734 ? _1336 : _6737;
    assign _6733 = f_policy == _2432;
    assign _6741 = _6733 ? _2432 : _6739;
    assign _6742 = f_viol_now ? _6741 : _346;
    assign _1248 = f_chgmask3 & f_multi_eff;
    assign _1250 = _1248 == _1345;
    assign _1241 = _1201 == _1126;
    assign _1236 = 16'b0000000000000000;
    assign _1237 = _1201 == _1236;
    assign _1238 = _1237 & _1218;
    assign _1235 = _1177 == _1197;
    assign _1239 = _1235 | _1238;
    assign _1242 = _1176 ? _1241 : _1239;
    assign _1232 = _663[3:0];
    assign _1234 = _1232 == _2307;
    assign _1243 = _1234 | _1242;
    assign _1230 = _1201 == _1126;
    assign _1226 = _1201 == _1236;
    assign _1227 = _1226 & _1218;
    assign _1224 = _1177 == _1197;
    assign _1228 = _1224 | _1227;
    assign _1231 = _1176 ? _1230 : _1228;
    assign _1222 = _1188 == _1126;
    always @(posedge _339) begin
        if (_337)
            _1116 <= _1137;
        else
            _1116 <= _1113;
    end
    assign _1217 = { _1144,
                     _1116 };
    assign _1218 = _1174 < _1217;
    assign _1215 = _1188 == _1236;
    assign _1219 = _1215 & _1218;
    assign _1213 = _1177 == _1185;
    assign _1220 = _1213 | _1219;
    assign _1223 = _1176 ? _1222 : _1220;
    assign _1212 = _774[104:103];
    always @* begin
        case (_1212)
        0:
            _1244 <= vdd;
        1:
            _1244 <= _1223;
        2:
            _1244 <= _1231;
        default:
            _1244 <= _1243;
        endcase
    end
    assign _1211 = ~ _707;
    assign _1245 = _1211 | _1244;
    assign _1208 = _774[62:62];
    assign _1206 = _774[61:58];
    always @* begin
        case (_1206)
        0:
            _1207 <= vdd;
        1:
            _1207 <= _648;
        2:
            _1207 <= _652;
        3:
            _1207 <= _656;
        4:
            _1207 <= _658;
        5:
            _1207 <= _660;
        6:
            _1207 <= _664;
        7:
            _1207 <= _670;
        8:
            _1207 <= _675;
        9:
            _1207 <= _678;
        10:
            _1207 <= _681;
        11:
            _1207 <= _684;
        12:
            _1207 <= _689;
        13:
            _1207 <= _692;
        14:
            _1207 <= _695;
        default:
            _1207 <= _698;
        endcase
    end
    assign _1209 = _1207 ^ _1208;
    assign _1201 = _774[57:42];
    assign _1203 = _1201 == _1126;
    assign _1196 = 17'b00000000000000000;
    assign _1192 = _1074[57:42];
    assign _1193 = { gnd,
                     _1192 };
    assign _1194 = _1193 + _1181;
    always @(posedge _339) begin
        if (_337)
            _1197 <= _1196;
        else
            _1197 <= _1194;
    end
    assign _1198 = _1197 < _1177;
    assign _1199 = ~ _1198;
    assign _1188 = _774[41:26];
    assign _1190 = _1188 == _1236;
    assign _1105 = _1075[0:0];
    assign _1107 = _1105 ? _610 : _1137;
    assign _1102 = _1075[1:1];
    assign _1104 = _1102 ? _589 : _1137;
    assign _1108 = _1104 < _1107;
    assign _1109 = _1108 ? _1107 : _1104;
    assign _1097 = _1075[2:2];
    assign _1099 = _1097 ? _566 : _1137;
    assign _1094 = _1075[3:3];
    assign _1096 = _1094 ? _545 : _1137;
    assign _1100 = _1096 < _1099;
    assign _1101 = _1100 ? _1099 : _1096;
    assign _1110 = _1101 < _1109;
    assign _1111 = _1110 ? _1109 : _1101;
    assign _1087 = _1075[4:4];
    assign _1089 = _1087 ? _520 : _1137;
    assign _1084 = _1075[5:5];
    assign _1086 = _1084 ? _499 : _1137;
    assign _1090 = _1086 < _1089;
    assign _1091 = _1090 ? _1089 : _1086;
    assign _1079 = _1075[6:6];
    assign _1081 = _1079 ? _476 : _1137;
    assign _1075 = _1074[23:16];
    assign _1076 = _1075[7:7];
    assign _1078 = _1076 ? _455 : _1137;
    assign _1082 = _1078 < _1081;
    assign _1083 = _1082 ? _1081 : _1078;
    assign _1092 = _1083 < _1091;
    assign _1093 = _1092 ? _1091 : _1083;
    assign _1112 = _1093 < _1111;
    assign _1113 = _1112 ? _1111 : _1093;
    assign _1180 = 14'b00000000000000;
    assign _1181 = { _1180,
                     _1113 };
    assign _1074 = _430[511:400];
    assign _1178 = _1074[41:26];
    assign _1179 = { gnd,
                     _1178 };
    assign _1182 = _1179 + _1181;
    always @(posedge _339) begin
        if (_337)
            _1185 <= _1196;
        else
            _1185 <= _1182;
    end
    assign _1177 = { gnd,
                     _1174 };
    assign _1186 = _1177 < _1185;
    assign _1187 = ~ _1186;
    assign _1191 = _1187 | _1190;
    assign _1200 = _1191 & _1199;
    assign _1119 = _774[25:24];
    always @* begin
        case (_1119)
        0:
            _1174 <= _397;
        1:
            _1174 <= _400;
        2:
            _1174 <= _403;
        default:
            _1174 <= _403;
        endcase
    end
    assign _1176 = _1174 == _1126;
    assign _1204 = _1176 ? _1203 : _1200;
    assign _1168 = f_changed_all & f_chgmask3;
    assign _1170 = _1168 == _1345;
    assign _1171 = ~ _1170;
    assign _1167 = f_chgmask3 == _1345;
    assign _1172 = _1167 | _1171;
    assign _1161 = _774[7:0];
    assign _1159 = _774[15:8];
    assign _1160 = _369 ^ _1159;
    assign _1162 = _1160 & _1161;
    assign _1164 = _1162 == _1345;
    assign _1165 = f_valid3 & _1164;
    assign _1173 = _1165 & _1172;
    assign _1205 = _1173 & _1204;
    assign _1210 = _1205 & _1209;
    assign _1246 = _1210 & _1245;
    assign _1247 = f_in_eval & _1246;
    assign _1251 = _1247 & _1250;
    assign f_fire3 = _1251 & _789;
    assign _753 = f_chgmask0 & f_multi_eff;
    assign _755 = _753 == _1345;
    assign _741 = _638 == _1126;
    assign _737 = _638 == _1236;
    assign _738 = _737 & _718;
    assign _735 = _408 == _634;
    assign _739 = _735 | _738;
    assign _742 = _406 ? _741 : _739;
    assign _732 = _663[3:0];
    assign _734 = _732 == _2307;
    assign _743 = _734 | _742;
    assign _730 = _638 == _1126;
    assign _726 = _638 == _1236;
    assign _727 = _726 & _718;
    assign _724 = _408 == _634;
    assign _728 = _724 | _727;
    assign _731 = _406 ? _730 : _728;
    assign _722 = _625 == _1126;
    always @(posedge _339) begin
        if (_337)
            _716 <= _1137;
        else
            _716 <= _617;
    end
    assign _717 = { _1144,
                    _716 };
    assign _718 = _404 < _717;
    assign _712 = _625 == _1236;
    assign _719 = _712 & _718;
    assign _710 = _408 == _622;
    assign _720 = _710 | _719;
    assign _723 = _406 ? _722 : _720;
    assign _709 = _362[104:103];
    always @* begin
        case (_709)
        0:
            _744 <= vdd;
        1:
            _744 <= _723;
        2:
            _744 <= _731;
        default:
            _744 <= _743;
        endcase
    end
    assign _708 = ~ _707;
    assign _745 = _708 | _744;
    assign _700 = _362[62:62];
    assign _643 = _362[61:58];
    always @* begin
        case (_643)
        0:
            _699 <= vdd;
        1:
            _699 <= _648;
        2:
            _699 <= _652;
        3:
            _699 <= _656;
        4:
            _699 <= _658;
        5:
            _699 <= _660;
        6:
            _699 <= _664;
        7:
            _699 <= _670;
        8:
            _699 <= _675;
        9:
            _699 <= _678;
        10:
            _699 <= _681;
        11:
            _699 <= _684;
        12:
            _699 <= _689;
        13:
            _699 <= _692;
        14:
            _699 <= _695;
        default:
            _699 <= _698;
        endcase
    end
    assign _701 = _699 ^ _700;
    assign _638 = _362[57:42];
    assign _640 = _638 == _1126;
    assign _629 = _431[57:42];
    assign _630 = { gnd,
                    _629 };
    assign _631 = _630 + _618;
    always @(posedge _339) begin
        if (_337)
            _634 <= _1196;
        else
            _634 <= _631;
    end
    assign _635 = _634 < _408;
    assign _636 = ~ _635;
    assign _625 = _362[41:26];
    assign _627 = _625 == _1236;
    assign _591 = _435[0:0];
    assign _611 = _591 ? _610 : _1137;
    assign _570 = _435[1:1];
    assign _590 = _570 ? _589 : _1137;
    assign _612 = _590 < _611;
    assign _613 = _612 ? _611 : _590;
    assign _547 = _435[2:2];
    assign _567 = _547 ? _566 : _1137;
    assign _526 = _435[3:3];
    assign _546 = _526 ? _545 : _1137;
    assign _568 = _546 < _567;
    assign _569 = _568 ? _567 : _546;
    assign _614 = _569 < _613;
    assign _615 = _614 ? _613 : _569;
    assign _501 = _435[4:4];
    assign _521 = _501 ? _520 : _1137;
    assign _480 = _435[5:5];
    assign _500 = _480 ? _499 : _1137;
    assign _522 = _500 < _521;
    assign _523 = _522 ? _521 : _500;
    assign _457 = _435[6:6];
    assign _477 = _457 ? _476 : _1137;
    assign _435 = _431[23:16];
    assign _436 = _435[7:7];
    assign _456 = _436 ? _455 : _1137;
    assign _478 = _456 < _477;
    assign _479 = _478 ? _477 : _456;
    assign _524 = _479 < _523;
    assign _525 = _524 ? _523 : _479;
    assign _616 = _525 < _615;
    assign _617 = _616 ? _615 : _525;
    assign _618 = { _1180,
                    _617 };
    assign _431 = _430[175:64];
    assign _432 = _431[41:26];
    assign _433 = { gnd,
                    _432 };
    assign _619 = _433 + _618;
    always @(posedge _339) begin
        if (_337)
            _622 <= _1196;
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
    assign _406 = _404 == _1126;
    assign _641 = _406 ? _640 : _637;
    assign _388 = f_changed_all & f_chgmask0;
    assign _390 = _388 == _1345;
    assign _391 = ~ _390;
    assign _379 = f_chgmask0 == _1345;
    assign _392 = _379 | _391;
    assign _372 = _362[7:0];
    assign _370 = _362[15:8];
    assign _371 = _369 ^ _370;
    assign _373 = _371 & _372;
    assign _375 = _373 == _1345;
    assign _6473 = f_beat + _3270;
    assign _3886 = _3885 ? _3883 : _1265;
    assign _3873 = _2424 ? _2420 : _3872;
    assign _112 = _3873;
    always @(posedge _339) begin
        if (_337)
            _3872 <= _2676;
        else
            _3872 <= _112;
    end
    assign _3876 = f_policy == _1337;
    assign _3877 = _3876 ? _3872 : _1265;
    assign _3878 = f_viol_now ? _3877 : _1265;
    assign _3887 = _1253 ? _3886 : _3878;
    assign _3874 = _346 == _1337;
    assign _3888 = _3874 ? _3887 : _1265;
    assign _3889 = _2424 ? _2415 : _3888;
    assign _113 = _3889;
    always @(posedge _339) begin
        if (_337)
            _1265 <= _2676;
        else
            _1265 <= _113;
    end
    assign _3882 = _774[110:105];
    assign _3881 = _768[110:105];
    assign _3880 = _762[110:105];
    assign _3879 = _362[110:105];
    always @* begin
        case (f_winner)
        0:
            _3883 <= _3879;
        1:
            _3883 <= _3880;
        2:
            _3883 <= _3881;
        default:
            _3883 <= _3882;
        endcase
    end
    assign _3884 = _3883 == _1265;
    assign _3885 = ~ _3884;
    assign _6469 = _3885 ? _1137 : f_beat;
    assign _6464 = f_policy == _1337;
    assign _6466 = _6464 ? _1137 : f_beat;
    assign _2651 = f_changed_all & f_watch;
    assign _2653 = _2651 == _1345;
    assign _2654 = ~ _2653;
    assign _2649 = ~ _1253;
    assign _2650 = f_in_eval & _2649;
    assign f_unexp_now = _2650 & _2654;
    assign _3893 = ~ f_amb_now;
    assign _3894 = _2648 & _3893;
    assign _3896 = _3894 ? _3535 : _3892;
    assign _3897 = _1253 ? _3892 : _3896;
    assign _3892 = _2431 ? _1129 : _2646;
    assign _3890 = _346 == _1337;
    assign _3898 = _3890 ? _3897 : _3892;
    assign _114 = _3898;
    always @(posedge _339) begin
        if (_337)
            _2646 <= _1129;
        else
            _2646 <= _114;
    end
    assign _2647 = ~ _2646;
    assign _6455 = 16'b0000000000000001;
    assign _6456 = _397 + _6455;
    assign _6452 = _397 == _1126;
    assign _6453 = ~ _6452;
    assign _6454 = _6413 & _6453;
    assign _6457 = _6454 ? _6456 : _397;
    assign _6397 = _757[26:24];
    assign _6395 = _774[93:91];
    assign _6394 = _768[93:91];
    assign _6393 = _762[93:91];
    assign _6392 = _362[93:91];
    assign _1062 = f_chgmask2 & f_multi_eff;
    assign _1064 = _1062 == _1345;
    assign _1055 = _1012 == _1126;
    assign _1051 = _1012 == _1236;
    assign _1052 = _1051 & _1032;
    assign _1049 = _948 == _1008;
    assign _1053 = _1049 | _1052;
    assign _1056 = _947 ? _1055 : _1053;
    assign _1046 = _663[3:0];
    assign _1048 = _1046 == _2307;
    assign _1057 = _1048 | _1056;
    assign _1044 = _1012 == _1126;
    assign _1040 = _1012 == _1236;
    assign _1041 = _1040 & _1032;
    assign _1038 = _948 == _1008;
    assign _1042 = _1038 | _1041;
    assign _1045 = _947 ? _1044 : _1042;
    assign _1036 = _999 == _1126;
    always @(posedge _339) begin
        if (_337)
            _1030 <= _1137;
        else
            _1030 <= _991;
    end
    assign _1031 = { _1144,
                     _1030 };
    assign _1032 = _945 < _1031;
    assign _1026 = _999 == _1236;
    assign _1033 = _1026 & _1032;
    assign _1024 = _948 == _996;
    assign _1034 = _1024 | _1033;
    assign _1037 = _947 ? _1036 : _1034;
    assign _1023 = _768[104:103];
    always @* begin
        case (_1023)
        0:
            _1058 <= vdd;
        1:
            _1058 <= _1037;
        2:
            _1058 <= _1045;
        default:
            _1058 <= _1057;
        endcase
    end
    assign _1022 = ~ _707;
    assign _1059 = _1022 | _1058;
    assign _1019 = _768[62:62];
    assign _1017 = _768[61:58];
    always @* begin
        case (_1017)
        0:
            _1018 <= vdd;
        1:
            _1018 <= _648;
        2:
            _1018 <= _652;
        3:
            _1018 <= _656;
        4:
            _1018 <= _658;
        5:
            _1018 <= _660;
        6:
            _1018 <= _664;
        7:
            _1018 <= _670;
        8:
            _1018 <= _675;
        9:
            _1018 <= _678;
        10:
            _1018 <= _681;
        11:
            _1018 <= _684;
        12:
            _1018 <= _689;
        13:
            _1018 <= _692;
        14:
            _1018 <= _695;
        default:
            _1018 <= _698;
        endcase
    end
    assign _1020 = _1018 ^ _1019;
    assign _1012 = _768[57:42];
    assign _1014 = _1012 == _1126;
    assign _1003 = _949[57:42];
    assign _1004 = { gnd,
                     _1003 };
    assign _1005 = _1004 + _992;
    always @(posedge _339) begin
        if (_337)
            _1008 <= _1196;
        else
            _1008 <= _1005;
    end
    assign _1009 = _1008 < _948;
    assign _1010 = ~ _1009;
    assign _999 = _768[41:26];
    assign _1001 = _999 == _1236;
    assign _983 = _953[0:0];
    assign _985 = _983 ? _610 : _1137;
    assign _980 = _953[1:1];
    assign _982 = _980 ? _589 : _1137;
    assign _986 = _982 < _985;
    assign _987 = _986 ? _985 : _982;
    assign _975 = _953[2:2];
    assign _977 = _975 ? _566 : _1137;
    assign _972 = _953[3:3];
    assign _974 = _972 ? _545 : _1137;
    assign _978 = _974 < _977;
    assign _979 = _978 ? _977 : _974;
    assign _988 = _979 < _987;
    assign _989 = _988 ? _987 : _979;
    assign _965 = _953[4:4];
    assign _967 = _965 ? _520 : _1137;
    assign _962 = _953[5:5];
    assign _964 = _962 ? _499 : _1137;
    assign _968 = _964 < _967;
    assign _969 = _968 ? _967 : _964;
    assign _957 = _953[6:6];
    assign _959 = _957 ? _476 : _1137;
    assign _953 = _949[23:16];
    assign _954 = _953[7:7];
    assign _956 = _954 ? _455 : _1137;
    assign _960 = _956 < _959;
    assign _961 = _960 ? _959 : _956;
    assign _970 = _961 < _969;
    assign _971 = _970 ? _969 : _961;
    assign _990 = _971 < _989;
    assign _991 = _990 ? _989 : _971;
    assign _992 = { _1180,
                    _991 };
    assign _949 = _430[399:288];
    assign _950 = _949[41:26];
    assign _951 = { gnd,
                    _950 };
    assign _993 = _951 + _992;
    always @(posedge _339) begin
        if (_337)
            _996 <= _1196;
        else
            _996 <= _993;
    end
    assign _948 = { gnd,
                    _945 };
    assign _997 = _948 < _996;
    assign _998 = ~ _997;
    assign _1002 = _998 | _1001;
    assign _1011 = _1002 & _1010;
    assign _944 = _768[25:24];
    always @* begin
        case (_944)
        0:
            _945 <= _397;
        1:
            _945 <= _400;
        2:
            _945 <= _403;
        default:
            _945 <= _403;
        endcase
    end
    assign _947 = _945 == _1126;
    assign _1015 = _947 ? _1014 : _1011;
    assign _938 = f_changed_all & f_chgmask2;
    assign _940 = _938 == _1345;
    assign _941 = ~ _940;
    assign _937 = f_chgmask2 == _1345;
    assign _942 = _937 | _941;
    assign _931 = _768[7:0];
    assign _929 = _768[15:8];
    assign _930 = _369 ^ _929;
    assign _932 = _930 & _931;
    assign _934 = _932 == _1345;
    assign _935 = f_valid2 & _934;
    assign _943 = _935 & _942;
    assign _1016 = _943 & _1015;
    assign _1021 = _1016 & _1020;
    assign _1060 = _1021 & _1059;
    assign _1061 = f_in_eval & _1060;
    assign _1065 = _1061 & _1064;
    assign f_fire2 = _1065 & _789;
    assign _1069 = f_fire2 ? _1337 : _1395;
    assign f_policy = _757[59:58];
    assign _788 = f_policy == _1336;
    assign f_chgmask3 = _774[23:16];
    assign f_valid3 = _774[111:111];
    assign _778 = f_valid3 ? f_chgmask3 : _1345;
    assign f_chgmask2 = _768[23:16];
    assign f_valid2 = _768[111:111];
    assign _772 = f_valid2 ? f_chgmask2 : _1345;
    assign _766 = f_valid1 ? f_chgmask1 : _1345;
    assign f_chgmask0 = _362[23:16];
    assign _760 = f_valid0 ? f_chgmask0 : _1345;
    assign f_watch = _757[57:50];
    assign _761 = f_watch | _760;
    assign _767 = _761 | _766;
    assign _773 = _767 | _772;
    assign f_relevant = _773 | _778;
    assign _780 = f_multi_eff & f_relevant;
    assign _782 = _780 == _1345;
    assign _783 = ~ _782;
    assign f_amb_now = f_in_eval & _783;
    assign _785 = ~ f_amb_now;
    assign _789 = _785 | _788;
    assign _751 = _382 & f_chg_now;
    assign _3903 = _382 & f_chg_now;
    assign _3904 = _750 | _3903;
    assign _3900 = _346 == _1337;
    assign _3902 = _3900 ? _1345 : _750;
    assign _3899 = _346 == _1336;
    assign _3905 = _3899 ? _3904 : _3902;
    assign _3907 = _2424 ? _1345 : _3905;
    assign _115 = _3907;
    always @(posedge _339) begin
        if (_337)
            _750 <= _1345;
        else
            _750 <= _115;
    end
    assign f_multi_eff = _750 | _751;
    assign _924 = f_chgmask1 & f_multi_eff;
    assign _926 = _924 == _1345;
    assign _917 = _874 == _1126;
    assign _913 = _874 == _1236;
    assign _914 = _913 & _894;
    assign _911 = _810 == _870;
    assign _915 = _911 | _914;
    assign _918 = _809 ? _917 : _915;
    assign _908 = _663[3:0];
    assign _910 = _908 == _2307;
    assign _919 = _910 | _918;
    assign _906 = _874 == _1126;
    assign _902 = _874 == _1236;
    assign _903 = _902 & _894;
    assign _900 = _810 == _870;
    assign _904 = _900 | _903;
    assign _907 = _809 ? _906 : _904;
    assign _898 = _861 == _1126;
    always @(posedge _339) begin
        if (_337)
            _892 <= _1137;
        else
            _892 <= _853;
    end
    assign _893 = { _1144,
                    _892 };
    assign _894 = _807 < _893;
    assign _888 = _861 == _1236;
    assign _895 = _888 & _894;
    assign _886 = _810 == _858;
    assign _896 = _886 | _895;
    assign _899 = _809 ? _898 : _896;
    assign _885 = _762[104:103];
    always @* begin
        case (_885)
        0:
            _920 <= vdd;
        1:
            _920 <= _899;
        2:
            _920 <= _907;
        default:
            _920 <= _919;
        endcase
    end
    assign _3908 = _1256[1:0];
    assign _3909 = _2424 ? _3908 : _705;
    assign _116 = _3909;
    always @(posedge _339) begin
        if (_337)
            _705 <= _2432;
        else
            _705 <= _116;
    end
    assign _707 = _705 == _1337;
    assign _884 = ~ _707;
    assign _921 = _884 | _920;
    assign _881 = _762[62:62];
    assign _3913 = _3632 ? _3535 : _3911;
    assign _3911 = _3616 ? _3535 : _698;
    assign _3914 = _1652 ? _3913 : _3911;
    assign _3916 = _3602 ? _1129 : _3914;
    assign _3918 = _3371 ? _1129 : _3916;
    assign _117 = _3918;
    always @(posedge _339) begin
        if (_337)
            _698 <= _1129;
        else
            _698 <= _117;
    end
    assign _3933 = _3925 ^ _3932;
    assign _3941 = _3933 & _3940;
    assign _3943 = _3941 == _1236;
    assign _3920 = ~ _3919;
    assign _3944 = _3920 & _3943;
    assign _3946 = _3944 ? _3535 : _695;
    assign _3947 = _1666 ? _3946 : _695;
    assign _3948 = _3632 ? _695 : _3947;
    assign _3949 = _1652 ? _3948 : _695;
    assign _3951 = _3602 ? _1129 : _3949;
    assign _3953 = _3371 ? _1129 : _3951;
    assign _118 = _3953;
    always @(posedge _339) begin
        if (_337)
            _695 <= _1129;
        else
            _695 <= _118;
    end
    assign _3961 = _275[1:1];
    assign _3962 = ~ _3961;
    assign _3957 = _1393[4:0];
    assign _3959 = _3957 == _2862;
    assign _3954 = _1393[5:5];
    assign _3956 = _3954 == _3535;
    assign _3960 = _3956 & _3959;
    assign _3963 = _3960 & _3962;
    assign _3964 = _3963 ? _1323 : _3939;
    assign _3965 = _3742 ? _3964 : _3939;
    assign _119 = _3965;
    always @(posedge _339) begin
        if (_337)
            _3939 <= _1345;
        else
            _3939 <= _119;
    end
    assign _3973 = _275[1:1];
    assign _3974 = ~ _3973;
    assign _3969 = _1393[4:0];
    assign _3971 = _3969 == _2868;
    assign _3966 = _1393[5:5];
    assign _3968 = _3966 == _3535;
    assign _3972 = _3968 & _3971;
    assign _3975 = _3972 & _3974;
    assign _3976 = _3975 ? _1323 : _3936;
    assign _3977 = _3742 ? _3976 : _3936;
    assign _120 = _3977;
    always @(posedge _339) begin
        if (_337)
            _3936 <= _1345;
        else
            _3936 <= _120;
    end
    assign _3940 = { _3936,
                     _3939 };
    assign _3985 = _275[1:1];
    assign _3986 = ~ _3985;
    assign _3981 = _1393[4:0];
    assign _3983 = _3981 == _2850;
    assign _3978 = _1393[5:5];
    assign _3980 = _3978 == _3535;
    assign _3984 = _3980 & _3983;
    assign _3987 = _3984 & _3986;
    assign _3988 = _3987 ? _1323 : _3931;
    assign _3989 = _3742 ? _3988 : _3931;
    assign _121 = _3989;
    always @(posedge _339) begin
        if (_337)
            _3931 <= _1345;
        else
            _3931 <= _121;
    end
    assign _3997 = _275[1:1];
    assign _3998 = ~ _3997;
    assign _3993 = _1393[4:0];
    assign _3995 = _3993 == _2856;
    assign _3990 = _1393[5:5];
    assign _3992 = _3990 == _3535;
    assign _3996 = _3992 & _3995;
    assign _3999 = _3996 & _3998;
    assign _4000 = _3999 ? _1323 : _3928;
    assign _4001 = _3742 ? _4000 : _3928;
    assign _122 = _4001;
    always @(posedge _339) begin
        if (_337)
            _3928 <= _1345;
        else
            _3928 <= _122;
    end
    assign _3932 = { _3928,
                     _3931 };
    assign _4040 = g_crc_0[31:16];
    assign _4041 = _4040 ^ _3932;
    assign _4042 = _4041 & _3940;
    assign _4044 = _4042 == _1236;
    assign _4015 = _1839 == _4014;
    assign _4016 = ~ _4015;
    assign _4018 = _4008 ? _4017 : g_crc_bad;
    assign _4019 = _1666 ? _4018 : g_crc_bad;
    assign _4020 = _3632 ? g_crc_bad : _4019;
    assign _4021 = _1652 ? _4020 : g_crc_bad;
    assign _4023 = _3602 ? _1129 : _4021;
    assign _123 = _4023;
    always @(posedge _339) begin
        if (_337)
            g_crc_bad <= _1129;
        else
            g_crc_bad <= _123;
    end
    assign _4017 = g_crc_bad | _4016;
    assign _4034 = ~ _4017;
    assign _4032 = 6'b000001;
    assign _4033 = g_left_0 == _4032;
    assign _4035 = _4033 ? _4034 : _692;
    assign _4036 = _4008 ? _4035 : _692;
    assign _4037 = _1666 ? _4036 : _692;
    assign _4038 = _3632 ? _692 : _4037;
    assign _4039 = _1652 ? _4038 : _692;
    assign _4027 = ~ _3371;
    assign _4025 = ~ _3602;
    assign _4024 = _1707 & _3919;
    assign _4026 = _4024 & _4025;
    assign _4028 = _4026 & _4027;
    assign _124 = _4028;
    always @(posedge _339) begin
        if (_337)
            g_resid_chk <= _1129;
        else
            g_resid_chk <= _124;
    end
    assign _4045 = g_resid_chk ? _4044 : _4039;
    assign _4047 = _3602 ? _1129 : _4045;
    assign _4049 = _3371 ? _1129 : _4047;
    assign _125 = _4049;
    always @(posedge _339) begin
        if (_337)
            _692 <= _1129;
        else
            _692 <= _125;
    end
    assign _4053 = _3593 ? _3535 : _4051;
    assign _4051 = _3577 ? _3535 : _684;
    assign _4054 = _2045 ? _4053 : _4051;
    assign _4056 = _3563 ? _1129 : _4054;
    assign _4058 = _3329 ? _1129 : _4056;
    assign _126 = _4058;
    always @(posedge _339) begin
        if (_337)
            _684 <= _1129;
        else
            _684 <= _126;
    end
    assign _4073 = _4065 ^ _4072;
    assign _4081 = _4073 & _4080;
    assign _4083 = _4081 == _1236;
    assign _4060 = ~ _4059;
    assign _4084 = _4060 & _4083;
    assign _4086 = _4084 ? _3535 : _681;
    assign _4087 = _2059 ? _4086 : _681;
    assign _4088 = _3593 ? _681 : _4087;
    assign _4089 = _2045 ? _4088 : _681;
    assign _4091 = _3563 ? _1129 : _4089;
    assign _4093 = _3329 ? _1129 : _4091;
    assign _127 = _4093;
    always @(posedge _339) begin
        if (_337)
            _681 <= _1129;
        else
            _681 <= _127;
    end
    assign _4101 = _275[0:0];
    assign _4102 = ~ _4101;
    assign _4097 = _1393[4:0];
    assign _4099 = _4097 == _2862;
    assign _4094 = _1393[5:5];
    assign _4096 = _4094 == _1129;
    assign _4100 = _4096 & _4099;
    assign _4103 = _4100 & _4102;
    assign _4104 = _4103 ? _1323 : _4079;
    assign _4105 = _3742 ? _4104 : _4079;
    assign _128 = _4105;
    always @(posedge _339) begin
        if (_337)
            _4079 <= _1345;
        else
            _4079 <= _128;
    end
    assign _4113 = _275[0:0];
    assign _4114 = ~ _4113;
    assign _4109 = _1393[4:0];
    assign _4111 = _4109 == _2868;
    assign _4106 = _1393[5:5];
    assign _4108 = _4106 == _1129;
    assign _4112 = _4108 & _4111;
    assign _4115 = _4112 & _4114;
    assign _4116 = _4115 ? _1323 : _4076;
    assign _4117 = _3742 ? _4116 : _4076;
    assign _129 = _4117;
    always @(posedge _339) begin
        if (_337)
            _4076 <= _1345;
        else
            _4076 <= _129;
    end
    assign _4080 = { _4076,
                     _4079 };
    assign _4125 = _275[0:0];
    assign _4126 = ~ _4125;
    assign _4121 = _1393[4:0];
    assign _4123 = _4121 == _2850;
    assign _4118 = _1393[5:5];
    assign _4120 = _4118 == _1129;
    assign _4124 = _4120 & _4123;
    assign _4127 = _4124 & _4126;
    assign _4128 = _4127 ? _1323 : _4071;
    assign _4129 = _3742 ? _4128 : _4071;
    assign _130 = _4129;
    always @(posedge _339) begin
        if (_337)
            _4071 <= _1345;
        else
            _4071 <= _130;
    end
    assign _4137 = _275[0:0];
    assign _4138 = ~ _4137;
    assign _4133 = _1393[4:0];
    assign _4135 = _4133 == _2856;
    assign _4130 = _1393[5:5];
    assign _4132 = _4130 == _1129;
    assign _4136 = _4132 & _4135;
    assign _4139 = _4136 & _4138;
    assign _4140 = _4139 ? _1323 : _4068;
    assign _4141 = _3742 ? _4140 : _4068;
    assign _131 = _4141;
    always @(posedge _339) begin
        if (_337)
            _4068 <= _1345;
        else
            _4068 <= _131;
    end
    assign _4072 = { _4068,
                     _4071 };
    assign _4180 = g_crc[31:16];
    assign _4181 = _4180 ^ _4072;
    assign _4182 = _4181 & _4080;
    assign _4184 = _4182 == _1236;
    assign _4155 = _2213 == _4154;
    assign _4156 = ~ _4155;
    assign _4158 = _4148 ? _4157 : g_crc_bad_0;
    assign _4159 = _2059 ? _4158 : g_crc_bad_0;
    assign _4160 = _3593 ? g_crc_bad_0 : _4159;
    assign _4161 = _2045 ? _4160 : g_crc_bad_0;
    assign _4163 = _3563 ? _1129 : _4161;
    assign _132 = _4163;
    always @(posedge _339) begin
        if (_337)
            g_crc_bad_0 <= _1129;
        else
            g_crc_bad_0 <= _132;
    end
    assign _4157 = g_crc_bad_0 | _4156;
    assign _4174 = ~ _4157;
    assign _4173 = g_left == _4032;
    assign _4175 = _4173 ? _4174 : _678;
    assign _4176 = _4148 ? _4175 : _678;
    assign _4177 = _2059 ? _4176 : _678;
    assign _4178 = _3593 ? _678 : _4177;
    assign _4179 = _2045 ? _4178 : _678;
    assign _4167 = ~ _3329;
    assign _4165 = ~ _3563;
    assign _4164 = _2100 & _4059;
    assign _4166 = _4164 & _4165;
    assign _4168 = _4166 & _4167;
    assign _133 = _4168;
    always @(posedge _339) begin
        if (_337)
            g_resid_chk_0 <= _1129;
        else
            g_resid_chk_0 <= _133;
    end
    assign _4185 = g_resid_chk_0 ? _4184 : _4179;
    assign _4187 = _3563 ? _1129 : _4185;
    assign _4189 = _3329 ? _1129 : _4187;
    assign _134 = _4189;
    always @(posedge _339) begin
        if (_337)
            _678 <= _1129;
        else
            _678 <= _134;
    end
    assign _4191 = _3459 == _2282;
    assign _4192 = _4191 ? _1323 : _668;
    assign _4193 = _3457 ? _4192 : _668;
    assign _135 = _4193;
    always @(posedge _339) begin
        if (_337)
            _668 <= _1345;
        else
            _668 <= _135;
    end
    assign _669 = _668[6:0];
    assign _665 = _655[7:1];
    assign _670 = _665 == _669;
    assign _662 = 16'b1010110011100001;
    assign _4198 = _663[10:10];
    assign _4197 = _663[12:12];
    assign _4199 = _4197 ^ _4198;
    assign _4196 = _663[13:13];
    assign _4200 = _4196 ^ _4199;
    assign _4195 = _663[15:15];
    assign _4201 = _4195 ^ _4200;
    assign _4194 = _663[14:0];
    assign _4202 = { _4194,
                     _4201 };
    assign _136 = _4202;
    always @(posedge _339) begin
        if (_337)
            _663 <= _662;
        else
            _663 <= _136;
    end
    assign _664 = _663[0:0];
    assign _659 = 6'b100000;
    assign _4221 = _139 + _4032;
    assign _4219 = _139 - _4032;
    assign _4222 = _2732 ? _4221 : _4219;
    assign _2743 = _139 == _2676;
    assign _2744 = ~ _2743;
    assign _4204 = _1307 == _3294;
    assign _3816 = _1294 & _1299;
    assign _3817 = _3816 & _1304;
    assign _4205 = _3817 & _4204;
    assign _4208 = _4205 ? _3535 : _1129;
    assign _137 = _4208;
    always @(posedge _339) begin
        if (_337)
            _2741 <= _1129;
        else
            _2741 <= _137;
    end
    assign _2745 = _2741 & _2744;
    assign _2731 = ~ _660;
    assign _4215 = ~ _4214;
    assign _4211 = _3399 | f_eng_push;
    assign _4209 = _3357 | _3360;
    assign _4210 = _3321 | _4209;
    assign _4212 = _4210 | _4211;
    assign _4216 = _4212 & _4215;
    assign f_rx_push = _4216;
    assign _2732 = f_rx_push & _2731;
    assign _4217 = _2732 ^ _2745;
    assign _4223 = _4217 ? _4222 : _139;
    always @(posedge _339) begin
        if (_337)
            _4226 <= _2676;
        else
            _4226 <= _4223;
    end
    assign _139 = _4226;
    assign _660 = _139 == _659;
    assign _656 = _655[0:0];
    assign _6208 = _651[7:1];
    assign _6209 = { vdd,
                     _6208 };
    assign _6206 = _6198[7:7];
    assign _6205 = _6198[6:6];
    assign _6204 = _6198[5:5];
    assign _6203 = _6198[4:4];
    assign _6202 = _6198[3:3];
    assign _6201 = _6198[2:2];
    assign _6200 = _6198[1:1];
    assign _6199 = _6198[0:0];
    assign _6207 = { _6199,
                     _6200,
                     _6201,
                     _6202,
                     _6203,
                     _6204,
                     _6205,
                     _6206 };
    assign _6191 = _281 + _4032;
    assign _6189 = _281 - _4032;
    assign _6192 = _4251 ? _6191 : _6189;
    assign _3324 = _281 == _659;
    assign _4250 = ~ _3324;
    assign _4247 = ~ _3322;
    assign _4232 = _4229 ? _3535 : _1129;
    assign _140 = _4232;
    always @(posedge _339) begin
        if (_337)
            _3706 <= _1129;
        else
            _3706 <= _140;
    end
    assign _4248 = _3706 & _4247;
    assign _3319 = _2107 & _1851;
    assign _3320 = ~ _3319;
    assign _2144 = ~ _2100;
    assign _2138 = g_bitpos + _3270;
    assign _2133 = ~ _2058;
    assign g_tx_bit = _2123 & _2131;
    assign _2134 = g_tx_bit & _2133;
    assign _2135 = _2134 & g_data_left;
    assign _2136 = _2094 | _2135;
    assign _2139 = _2136 ? _2138 : g_bitpos;
    assign _2141 = _2139 == _1137;
    assign _2142 = ~ _2141;
    assign _2103 = _2102 & _1851;
    assign _2143 = _2103 & _2142;
    assign _2145 = _2143 & _2144;
    always @(posedge _339) begin
        if (_337)
            _2148 <= _1129;
        else
            _2148 <= _2145;
    end
    assign _2099 = g_bitpos == _3306;
    assign _2086 = g_cnt[5:0];
    assign _2091 = _2086 < _2090;
    assign _2092 = ~ _2091;
    assign _2082 = g_cnt[15:6];
    assign _2084 = _2082 == _1141;
    assign _2085 = ~ _2084;
    assign _2093 = _2085 | _2092;
    assign _6173 = ~ _1853;
    assign _6174 = _1851 & _6173;
    assign _6175 = _6174 | _2109;
    assign _6178 = _6175 ? _1336 : _1337;
    assign _6166 = ~ _2131;
    assign _6167 = _2123 & _6166;
    assign _6168 = _675 | _6167;
    assign _6169 = _6168 | _6158;
    assign _6171 = _6169 ? _1337 : _6165;
    assign _6152 = g_run + _3270;
    assign _6149 = g_run + _3270;
    assign _6145 = vdd == g_last;
    assign _6143 = g_run == _1137;
    assign _6144 = ~ _6143;
    assign _6146 = _6144 & _6145;
    assign _6150 = _6146 ? _6149 : _3270;
    assign _6141 = _2049 == _1337;
    assign _6153 = _6141 ? _6152 : _6150;
    assign _6154 = _6153 == _2056;
    assign _6135 = g_run + _3270;
    assign _6131 = gnd == g_last;
    assign _6129 = g_run == _1137;
    assign _6130 = ~ _6129;
    assign _6132 = _6130 & _6131;
    assign _6136 = _6132 ? _6135 : _3270;
    assign _6127 = _2049 == _1337;
    assign _6138 = _6127 ? _1137 : _6136;
    assign _6139 = _6138 == _2056;
    assign _6155 = _2213 ? _6154 : _6139;
    assign _6156 = _2052 & _6155;
    assign _6157 = ~ _6156;
    assign _6123 = g_left == _4032;
    assign _6121 = g_left == _2676;
    assign _6124 = _4148 ? _6123 : _6121;
    assign _6116 = g_cnt + _6455;
    assign _6117 = _6116 == _2079;
    assign _6114 = g_cnt == _2079;
    assign _6118 = _2081 ? _6117 : _6114;
    assign _6112 = ~ _3593;
    assign _6113 = _2045 & _6112;
    assign _6119 = _6113 & _6118;
    assign _6125 = _6119 & _6124;
    assign _6158 = _6125 & _6157;
    assign _6160 = _6158 ? _1395 : _6111;
    assign _6162 = _3593 ? _2432 : _6160;
    assign _6108 = _2131 ? _6106 : _1395;
    assign _6102 = _1878 & _1876;
    assign _6104 = _6102 ? _1337 : g_mode_0;
    assign _6106 = _2111 ? _1337 : _6104;
    assign _6109 = _2123 ? _6108 : _6106;
    assign _4471 = _2131 ? _4470 : _4235;
    assign _4472 = _2123 ? _4471 : _4235;
    assign _141 = _4472;
    always @(posedge _339) begin
        if (_337)
            _4235 <= _1129;
        else
            _4235 <= _141;
    end
    assign _4484 = ~ _4470;
    assign _4482 = ~ f_lane0_out;
    assign _4483 = _4470 ? f_lane0_out : _4482;
    always @* begin
        case (_1879)
        0:
            _4485 <= _4470;
        1:
            _4485 <= _4483;
        2:
            _4485 <= _4484;
        default:
            _4485 <= _4470;
        endcase
    end
    assign _4486 = _2131 ? _4485 : _3535;
    assign _4487 = _2123 ? _4486 : f_lane0_out;
    assign _4479 = ~ _2122;
    assign _4476 = _1879 == _1337;
    assign _4473 = ~ _1851;
    assign _4474 = _1847 & _4473;
    assign _4477 = _4474 & _4476;
    assign _4478 = _4477 & _2044;
    assign _4480 = _4478 & _4479;
    assign _4488 = _4480 ? _4235 : _4487;
    assign _4490 = _3577 ? _3535 : _4488;
    assign _4492 = _2102 ? _3535 : _4490;
    assign _4494 = _3563 ? _3535 : _4492;
    assign _4496 = _3329 ? _3535 : _4494;
    assign _142 = _4496;
    always @(posedge _339) begin
        if (_337)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _142;
    end
    assign _3575 = _1869 == f_lane0_out;
    assign _3576 = ~ _3575;
    assign _2020 = _2014 == _1236;
    assign _2017 = _1935 == _2014;
    assign _2008 = _1896[15:2];
    assign _2009 = { _2432,
                     _2008 };
    assign _2005 = _1896[15:1];
    assign _2006 = { _1129,
                     _2005 };
    assign _2010 = _2006 + _2009;
    assign _2002 = _1896[15:1];
    assign _2003 = { _1129,
                     _2002 };
    assign _2000 = _1851 & _1881;
    assign _2011 = _2000 ? _2010 : _2003;
    always @(posedge _339) begin
        if (_337)
            _2014 <= _1236;
        else
            _2014 <= _2011;
    end
    assign _2015 = g_ph == _2014;
    assign _1999 = ~ _1998;
    assign _2016 = _1999 & _2015;
    assign _2018 = _1992 ? _2017 : _2016;
    assign _2021 = _1884 ? _2020 : _2018;
    assign _2044 = _1853 ? _2043 : _2021;
    assign _3571 = _1879 == _1337;
    assign _3572 = ~ _3571;
    assign _3568 = ~ _1853;
    assign _3566 = _1850[6:6];
    assign _6076 = ~ _1457;
    assign _6077 = _1455 & _6076;
    assign _6078 = _6077 | _1716;
    assign _6081 = _6078 ? _1336 : _1337;
    assign _6069 = ~ _1738;
    assign _6070 = _1730 & _6069;
    assign _6071 = _689 | _6070;
    assign _6072 = _6071 | _6061;
    assign _6074 = _6072 ? _1337 : _6068;
    assign _6055 = g_run_0 + _3270;
    assign _6052 = g_run_0 + _3270;
    assign _6048 = vdd == g_last_0;
    assign _6046 = g_run_0 == _1137;
    assign _6047 = ~ _6046;
    assign _6049 = _6047 & _6048;
    assign _6053 = _6049 ? _6052 : _3270;
    assign _6044 = _1656 == _1337;
    assign _6056 = _6044 ? _6055 : _6053;
    assign _6057 = _6056 == _1663;
    assign _6038 = g_run_0 + _3270;
    assign _6034 = gnd == g_last_0;
    assign _6032 = g_run_0 == _1137;
    assign _6033 = ~ _6032;
    assign _6035 = _6033 & _6034;
    assign _6039 = _6035 ? _6038 : _3270;
    assign _6030 = _1656 == _1337;
    assign _6041 = _6030 ? _1137 : _6039;
    assign _6042 = _6041 == _1663;
    assign _6058 = _1839 ? _6057 : _6042;
    assign _6059 = _1659 & _6058;
    assign _6060 = ~ _6059;
    assign _6026 = g_left_0 == _4032;
    assign _6024 = g_left_0 == _2676;
    assign _6027 = _4008 ? _6026 : _6024;
    assign _6019 = g_cnt_0 + _6455;
    assign _6020 = _6019 == _1686;
    assign _6017 = g_cnt_0 == _1686;
    assign _6021 = _1688 ? _6020 : _6017;
    assign _6015 = ~ _3632;
    assign _6016 = _1652 & _6015;
    assign _6022 = _6016 & _6021;
    assign _6028 = _6022 & _6027;
    assign _6061 = _6028 & _6060;
    assign _6063 = _6061 ? _1395 : _6014;
    assign _6065 = _3632 ? _2432 : _6063;
    assign _6011 = _1738 ? _6009 : _1395;
    assign _6005 = _1482 & _1480;
    assign _6007 = _6005 ? _1337 : g_mode;
    assign _6009 = _1718 ? _1337 : _6007;
    assign _6012 = _1730 ? _6011 : _6009;
    assign _4527 = _1738 ? _4526 : _4499;
    assign _4528 = _1730 ? _4527 : _4499;
    assign _143 = _4528;
    always @(posedge _339) begin
        if (_337)
            _4499 <= _1129;
        else
            _4499 <= _143;
    end
    assign _4540 = ~ _4526;
    assign _4538 = ~ f_lane1_out;
    assign _4539 = _4526 ? f_lane1_out : _4538;
    always @* begin
        case (_1483)
        0:
            _4541 <= _4526;
        1:
            _4541 <= _4539;
        2:
            _4541 <= _4540;
        default:
            _4541 <= _4526;
        endcase
    end
    assign _4542 = _1738 ? _4541 : _3535;
    assign _4543 = _1730 ? _4542 : f_lane1_out;
    assign _4535 = ~ _1729;
    assign _4532 = _1483 == _1337;
    assign _4529 = ~ _1455;
    assign _4530 = _1451 & _4529;
    assign _4533 = _4530 & _4532;
    assign _4534 = _4533 & _1651;
    assign _4536 = _4534 & _4535;
    assign _4544 = _4536 ? _4499 : _4543;
    assign _4546 = _3616 ? _3535 : _4544;
    assign _4548 = _1709 ? _3535 : _4546;
    assign _4550 = _3602 ? _3535 : _4548;
    assign _4552 = _3371 ? _3535 : _4550;
    assign _144 = _4552;
    always @(posedge _339) begin
        if (_337)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _144;
    end
    assign _3614 = _1473 == f_lane1_out;
    assign _3615 = ~ _3614;
    assign _3610 = _1483 == _1337;
    assign _3611 = ~ _3610;
    assign _3607 = ~ _1457;
    assign _3605 = _1454[6:6];
    assign _3603 = ~ _1455;
    assign _3604 = _1451 & _3603;
    assign _3606 = _3604 & _3605;
    assign _3608 = _3606 & _3607;
    assign _3612 = _3608 & _3611;
    assign _3613 = _3612 & _1651;
    assign _3616 = _3613 & _3615;
    assign _6014 = _3616 ? _2432 : _6012;
    assign _1627 = _1621 == _1236;
    assign _1624 = _1542 == _1621;
    assign _1615 = _1500[15:2];
    assign _1616 = { _2432,
                     _1615 };
    assign _1612 = _1500[15:1];
    assign _1613 = { _1129,
                     _1612 };
    assign _1617 = _1613 + _1616;
    assign _1609 = _1500[15:1];
    assign _1610 = { _1129,
                     _1609 };
    assign _1607 = _1455 & _1485;
    assign _1618 = _1607 ? _1617 : _1610;
    always @(posedge _339) begin
        if (_337)
            _1621 <= _1236;
        else
            _1621 <= _1618;
    end
    assign _1622 = g_ph_0 == _1621;
    assign _1606 = ~ _1605;
    assign _1623 = _1606 & _1622;
    assign _1598 = ~ g_hoff_0;
    assign _1575 = _1572[17:0];
    assign _1571 = 19'b0000000000000000000;
    assign _1569 = _1506 + _1508;
    always @(posedge _339) begin
        if (_337)
            _1572 <= _1571;
        else
            _1572 <= _1569;
    end
    assign _1573 = _1572[18:18];
    assign _1574 = ~ _1573;
    assign _1576 = { _1574,
                     _1575 };
    assign _1567 = _1559[17:0];
    assign _1565 = _1559[18:18];
    assign _1566 = ~ _1565;
    assign _1568 = { _1566,
                     _1567 };
    assign _1577 = _1568 < _1576;
    assign _1562 = _1559[17:0];
    assign _1557 = ~ _1537;
    assign _1556 = ~ _1555;
    assign _1558 = _1556 & _1557;
    assign _1552 = { gnd,
                     g_ph_0 };
    assign _1545 = g_ph_0 == _1236;
    assign _1546 = { _1545,
                     _1545 };
    assign _1547 = { _1546,
                     _1546 };
    assign _1548 = { _1547,
                     _1547 };
    assign _1549 = { _1548,
                     _1548 };
    assign _1550 = { _1549,
                     _1545 };
    assign _1543 = { gnd,
                     _1542 };
    assign _1551 = _1543 | _1550;
    assign _1536 = ~ _1535;
    assign _5953 = ~ g_hoff_0;
    assign _5950 = _1482 & _1480;
    assign _5951 = _5950 & _1485;
    assign _5952 = _5951 ? _1535 : g_hoff_0;
    assign _1601 = _1585 < g_ph_0;
    assign _1602 = ~ _1601;
    assign _1542 = g_ph_0 - _6455;
    assign _5936 = g_ph_0 + _6455;
    assign _5937 = _1605 ? _5936 : g_ph_0;
    assign _5938 = _1599 ? _1542 : _5937;
    assign _5940 = _1488 ? _1236 : _5938;
    assign _5942 = _5940 + _6455;
    assign _4599 = _4595 == _1196;
    assign _4591 = { gnd,
                     _1500 };
    always @(posedge _339) begin
        if (_337)
            _4594 <= _1196;
        else
            _4594 <= _4591;
    end
    assign _4586 = 17'b00000000000000001;
    assign _4585 = { gnd,
                     _1500 };
    assign _4587 = _4585 - _4586;
    always @(posedge _339) begin
        if (_337)
            _4590 <= _1196;
        else
            _4590 <= _4587;
    end
    assign _4563 = _275[1:1];
    assign _4564 = ~ _4563;
    assign _4559 = _1393[4:0];
    assign _4561 = _4559 == _2766;
    assign _4556 = _1393[5:5];
    assign _4558 = _4556 == _3535;
    assign _4562 = _4558 & _4561;
    assign _4565 = _4562 & _4564;
    assign _4566 = _4565 ? _1323 : _4555;
    assign _4567 = _3742 ? _4566 : _4555;
    assign _145 = _4567;
    always @(posedge _339) begin
        if (_337)
            _4555 <= _1345;
        else
            _4555 <= _145;
    end
    assign _4603 = { gnd,
                     _4555 };
    assign _4605 = _4604[7:0];
    assign _4606 = _4601 ? _4605 : _4576;
    assign _4607 = _4573 ? _4606 : _4576;
    assign _4609 = _3602 ? _1345 : _4607;
    assign _146 = _4609;
    always @(posedge _339) begin
        if (_337)
            _4576 <= _1345;
        else
            _4576 <= _146;
    end
    assign _4602 = { gnd,
                     _4576 };
    assign _4604 = _4602 + _4603;
    assign _4610 = _4604[8:8];
    assign _4611 = _4601 ? _4610 : g_extra;
    assign _4612 = _4573 ? _4611 : g_extra;
    assign _4614 = _3602 ? _1129 : _4612;
    assign _147 = _4614;
    always @(posedge _339) begin
        if (_337)
            g_extra <= _1129;
        else
            g_extra <= _147;
    end
    assign _4595 = g_extra ? _4594 : _4590;
    assign _4581 = { gnd,
                     g_ph_0 };
    assign _4596 = _4581 == _4595;
    assign _4579 = ~ _1605;
    assign _4578 = ~ _1599;
    assign _4580 = _4578 & _4579;
    assign _4597 = _4580 & _4596;
    assign _4600 = _1488 ? _4599 : _4597;
    assign _4577 = ~ _1457;
    assign _4601 = _4577 & _4600;
    assign _5944 = _4601 ? _1236 : _5942;
    assign _4572 = ~ _1457;
    assign _5921 = ~ _1812;
    assign _5914 = _2359 ? _3535 : _2354;
    assign _3524 = ~ _3523;
    assign _3517 = g_bitpos_0 == _1137;
    assign _1663 = _1655[4:2];
    assign _5891 = g_run_0 + _3270;
    assign _5892 = _1839 ? _5891 : _1137;
    assign _5887 = g_run_0 + _3270;
    assign _5883 = _1839 == g_last_0;
    assign _5881 = g_run_0 == _1137;
    assign _5882 = ~ _5881;
    assign _5884 = _5882 & _5883;
    assign _5888 = _5884 ? _5887 : _3270;
    assign _5879 = _1656 == _1337;
    assign _5893 = _5879 ? _5892 : _5888;
    assign _5894 = _3632 ? _5877 : _5893;
    assign _5873 = g_run_0 + _3270;
    assign _5874 = _4526 ? _5873 : _1137;
    assign _5869 = g_run_0 + _3270;
    assign _5865 = _4526 == g_last_0;
    assign _5863 = g_run_0 == _1137;
    assign _5864 = ~ _5863;
    assign _5866 = _5864 & _5865;
    assign _5870 = _5866 ? _5869 : _3270;
    assign _5861 = _1656 == _1337;
    assign _5875 = _5861 ? _5874 : _5870;
    assign _4634 = _4633 ? _4631 : g_lim;
    assign _4635 = g_len_cap ? _4634 : g_lim;
    assign _148 = _4635;
    always @(posedge _339) begin
        if (_337)
            g_lim <= _1345;
        else
            g_lim <= _148;
    end
    assign _1685 = { _1345,
                     g_lim };
    assign _4643 = _275[1:1];
    assign _4644 = ~ _4643;
    assign _4639 = _1393[4:0];
    assign _4641 = _4639 == _2874;
    assign _4636 = _1393[5:5];
    assign _4638 = _4636 == _3535;
    assign _4642 = _4638 & _4641;
    assign _4645 = _4642 & _4644;
    assign _4646 = _4645 ? _1323 : _1679;
    assign _4647 = _3742 ? _4646 : _1679;
    assign _149 = _4647;
    always @(posedge _339) begin
        if (_337)
            _1679 <= _1345;
        else
            _1679 <= _149;
    end
    assign _4655 = _275[1:1];
    assign _4656 = ~ _4655;
    assign _4651 = _1393[4:0];
    assign _4653 = _4651 == _2880;
    assign _4648 = _1393[5:5];
    assign _4650 = _4648 == _3535;
    assign _4654 = _4650 & _4653;
    assign _4657 = _4654 & _4656;
    assign _4658 = _4657 ? _1323 : _1676;
    assign _4659 = _3742 ? _4658 : _1676;
    assign _150 = _4659;
    always @(posedge _339) begin
        if (_337)
            _1676 <= _1345;
        else
            _1676 <= _150;
    end
    assign _1680 = { _1676,
                     _1679 };
    assign _3924 = g_sr[14:0];
    assign _3925 = { _3924,
                     _1839 };
    assign _4660 = _1666 ? _3925 : g_sr;
    assign _4661 = _3632 ? g_sr : _4660;
    assign _4662 = _1652 ? _4661 : g_sr;
    assign _4664 = _3602 ? _1236 : _4662;
    assign _151 = _4664;
    always @(posedge _339) begin
        if (_337)
            g_sr <= _1236;
        else
            g_sr <= _151;
    end
    assign _4626 = g_sr[3:0];
    assign _4672 = _275[1:1];
    assign _4673 = ~ _4672;
    assign _4668 = _1393[4:0];
    assign _4670 = _4668 == _2892;
    assign _4665 = _1393[5:5];
    assign _4667 = _4665 == _3535;
    assign _4671 = _4667 & _4670;
    assign _4674 = _4671 & _4673;
    assign _4675 = _4674 ? _1323 : _4624;
    assign _4676 = _3742 ? _4675 : _4624;
    assign _152 = _4676;
    always @(posedge _339) begin
        if (_337)
            _4624 <= _1345;
        else
            _4624 <= _152;
    end
    assign _4625 = _4624[3:0];
    assign _4627 = _4625 < _4626;
    assign _4628 = _4627 ? _4625 : _4626;
    assign _4630 = { _1129,
                     _4628,
                     _1137 };
    assign _4620 = { _2432,
                     _1697 };
    assign _4631 = _4620 + _4630;
    assign _4632 = { _1345,
                     _4631 };
    assign _4633 = _4632 < _1680;
    assign _4702 = _4633 ? _3535 : g_len_known;
    assign _4684 = g_cnt_0[5:0];
    assign _4689 = _4684 == _4688;
    assign _4680 = g_cnt_0[15:6];
    assign _4682 = _4680 == _1141;
    assign _4678 = ~ _3919;
    assign _4677 = _1696[7:7];
    assign _4679 = _4677 & _4678;
    assign _4683 = _4679 & _4682;
    assign _4690 = _4683 & _4689;
    assign _4692 = _4690 ? _3535 : g_len_cap;
    assign _4693 = _1688 ? _4692 : g_len_cap;
    assign _4694 = _1666 ? _4693 : g_len_cap;
    assign _4695 = _3632 ? g_len_cap : _4694;
    assign _4696 = _1652 ? _4695 : g_len_cap;
    assign _4698 = g_len_cap ? _1129 : _4696;
    assign _4700 = _3602 ? _1129 : _4698;
    assign _153 = _4700;
    always @(posedge _339) begin
        if (_337)
            g_len_cap <= _1129;
        else
            g_len_cap <= _153;
    end
    assign _4703 = g_len_cap ? _4702 : g_len_known;
    assign _4705 = _3602 ? _1129 : _4703;
    assign _154 = _4705;
    always @(posedge _339) begin
        if (_337)
            g_len_known <= _1129;
        else
            g_len_known <= _154;
    end
    assign _1686 = g_len_known ? _1685 : _1680;
    assign _5853 = g_cnt_0 + _6455;
    assign _5854 = _1688 ? _5853 : _5851;
    assign _5855 = _1666 ? _5854 : _5851;
    assign _5828 = _3632 ? _5827 : _1839;
    assign _4523 = _4515[7:7];
    assign _4522 = _4515[6:6];
    assign _4521 = _4515[5:5];
    assign _4520 = _4515[4:4];
    assign _4519 = _4515[3:3];
    assign _4518 = _4515[2:2];
    assign _4517 = _4515[1:1];
    assign _4513 = _4505[7:7];
    assign _4512 = _4505[6:6];
    assign _4511 = _4505[5:5];
    assign _4510 = _4505[4:4];
    assign _4509 = _4505[3:3];
    assign _4508 = _4505[2:2];
    assign _4507 = _4505[1:1];
    assign _4709 = _2359 ? _2729 : _4708;
    assign _155 = _4709;
    always @(posedge _339) begin
        if (_337)
            _4708 <= _1345;
        else
            _4708 <= _155;
    end
    assign _156 = _4708;
    assign _4442 = _4254 == _2940;
    assign _4443 = _4251 & _4442;
    always @(posedge _339) begin
        if (_337)
            _4444 <= _1345;
        else
            if (_4443)
                _4444 <= _4244;
    end
    assign _4436 = _4254 == _2934;
    assign _4437 = _4251 & _4436;
    always @(posedge _339) begin
        if (_337)
            _4438 <= _1345;
        else
            if (_4437)
                _4438 <= _4244;
    end
    assign _4430 = _4254 == _2928;
    assign _4431 = _4251 & _4430;
    always @(posedge _339) begin
        if (_337)
            _4432 <= _1345;
        else
            if (_4431)
                _4432 <= _4244;
    end
    assign _4424 = _4254 == _2922;
    assign _4425 = _4251 & _4424;
    always @(posedge _339) begin
        if (_337)
            _4426 <= _1345;
        else
            if (_4425)
                _4426 <= _4244;
    end
    assign _4418 = _4254 == _2916;
    assign _4419 = _4251 & _4418;
    always @(posedge _339) begin
        if (_337)
            _4420 <= _1345;
        else
            if (_4419)
                _4420 <= _4244;
    end
    assign _4412 = _4254 == _2910;
    assign _4413 = _4251 & _4412;
    always @(posedge _339) begin
        if (_337)
            _4414 <= _1345;
        else
            if (_4413)
                _4414 <= _4244;
    end
    assign _4406 = _4254 == _2904;
    assign _4407 = _4251 & _4406;
    always @(posedge _339) begin
        if (_337)
            _4408 <= _1345;
        else
            if (_4407)
                _4408 <= _4244;
    end
    assign _4400 = _4254 == _2898;
    assign _4401 = _4251 & _4400;
    always @(posedge _339) begin
        if (_337)
            _4402 <= _1345;
        else
            if (_4401)
                _4402 <= _4244;
    end
    assign _4394 = _4254 == _2892;
    assign _4395 = _4251 & _4394;
    always @(posedge _339) begin
        if (_337)
            _4396 <= _1345;
        else
            if (_4395)
                _4396 <= _4244;
    end
    assign _4388 = _4254 == _2886;
    assign _4389 = _4251 & _4388;
    always @(posedge _339) begin
        if (_337)
            _4390 <= _1345;
        else
            if (_4389)
                _4390 <= _4244;
    end
    assign _4382 = _4254 == _2880;
    assign _4383 = _4251 & _4382;
    always @(posedge _339) begin
        if (_337)
            _4384 <= _1345;
        else
            if (_4383)
                _4384 <= _4244;
    end
    assign _4376 = _4254 == _2874;
    assign _4377 = _4251 & _4376;
    always @(posedge _339) begin
        if (_337)
            _4378 <= _1345;
        else
            if (_4377)
                _4378 <= _4244;
    end
    assign _4370 = _4254 == _2868;
    assign _4371 = _4251 & _4370;
    always @(posedge _339) begin
        if (_337)
            _4372 <= _1345;
        else
            if (_4371)
                _4372 <= _4244;
    end
    assign _4364 = _4254 == _2862;
    assign _4365 = _4251 & _4364;
    always @(posedge _339) begin
        if (_337)
            _4366 <= _1345;
        else
            if (_4365)
                _4366 <= _4244;
    end
    assign _4358 = _4254 == _2856;
    assign _4359 = _4251 & _4358;
    always @(posedge _339) begin
        if (_337)
            _4360 <= _1345;
        else
            if (_4359)
                _4360 <= _4244;
    end
    assign _4352 = _4254 == _2850;
    assign _4353 = _4251 & _4352;
    always @(posedge _339) begin
        if (_337)
            _4354 <= _1345;
        else
            if (_4353)
                _4354 <= _4244;
    end
    assign _4346 = _4254 == _2844;
    assign _4347 = _4251 & _4346;
    always @(posedge _339) begin
        if (_337)
            _4348 <= _1345;
        else
            if (_4347)
                _4348 <= _4244;
    end
    assign _4340 = _4254 == _2838;
    assign _4341 = _4251 & _4340;
    always @(posedge _339) begin
        if (_337)
            _4342 <= _1345;
        else
            if (_4341)
                _4342 <= _4244;
    end
    assign _4334 = _4254 == _2832;
    assign _4335 = _4251 & _4334;
    always @(posedge _339) begin
        if (_337)
            _4336 <= _1345;
        else
            if (_4335)
                _4336 <= _4244;
    end
    assign _4328 = _4254 == _2826;
    assign _4329 = _4251 & _4328;
    always @(posedge _339) begin
        if (_337)
            _4330 <= _1345;
        else
            if (_4329)
                _4330 <= _4244;
    end
    assign _4322 = _4254 == _2820;
    assign _4323 = _4251 & _4322;
    always @(posedge _339) begin
        if (_337)
            _4324 <= _1345;
        else
            if (_4323)
                _4324 <= _4244;
    end
    assign _4316 = _4254 == _2814;
    assign _4317 = _4251 & _4316;
    always @(posedge _339) begin
        if (_337)
            _4318 <= _1345;
        else
            if (_4317)
                _4318 <= _4244;
    end
    assign _4310 = _4254 == _2808;
    assign _4311 = _4251 & _4310;
    always @(posedge _339) begin
        if (_337)
            _4312 <= _1345;
        else
            if (_4311)
                _4312 <= _4244;
    end
    assign _4304 = _4254 == _2802;
    assign _4305 = _4251 & _4304;
    always @(posedge _339) begin
        if (_337)
            _4306 <= _1345;
        else
            if (_4305)
                _4306 <= _4244;
    end
    assign _4298 = _4254 == _2796;
    assign _4299 = _4251 & _4298;
    always @(posedge _339) begin
        if (_337)
            _4300 <= _1345;
        else
            if (_4299)
                _4300 <= _4244;
    end
    assign _4292 = _4254 == _2790;
    assign _4293 = _4251 & _4292;
    always @(posedge _339) begin
        if (_337)
            _4294 <= _1345;
        else
            if (_4293)
                _4294 <= _4244;
    end
    assign _4286 = _4254 == _2784;
    assign _4287 = _4251 & _4286;
    always @(posedge _339) begin
        if (_337)
            _4288 <= _1345;
        else
            if (_4287)
                _4288 <= _4244;
    end
    assign _4280 = _4254 == _2778;
    assign _4281 = _4251 & _4280;
    always @(posedge _339) begin
        if (_337)
            _4282 <= _1345;
        else
            if (_4281)
                _4282 <= _4244;
    end
    assign _4274 = _4254 == _2772;
    assign _4275 = _4251 & _4274;
    always @(posedge _339) begin
        if (_337)
            _4276 <= _1345;
        else
            if (_4275)
                _4276 <= _4244;
    end
    assign _4268 = _4254 == _2766;
    assign _4269 = _4251 & _4268;
    always @(posedge _339) begin
        if (_337)
            _4270 <= _1345;
        else
            if (_4269)
                _4270 <= _4244;
    end
    assign _4262 = _4254 == _2760;
    assign _4263 = _4251 & _4262;
    always @(posedge _339) begin
        if (_337)
            _4264 <= _1345;
        else
            if (_4263)
                _4264 <= _4244;
    end
    assign _4711 = _4254 + _2760;
    assign _4712 = _4251 ? _4711 : _4254;
    assign _157 = _4712;
    always @(posedge _339) begin
        if (_337)
            _4254 <= _2754;
        else
            _4254 <= _157;
    end
    assign _4256 = _4254 == _2754;
    assign _4257 = _4251 & _4256;
    assign f_pkt_pd0 = _2100 ? _2217 : g_byte;
    assign _4720 = _4719 ? f_pkt_pd1 : _4717;
    assign _4718 = _4714 ? f_pkt_pd1 : _4717;
    assign _4721 = _3364 ? _4720 : _4718;
    assign _158 = _4721;
    always @(posedge _339) begin
        if (_337)
            _4717 <= _1345;
        else
            _4717 <= _158;
    end
    assign f_pkt_pd1 = _1707 ? _1843 : g_byte_0;
    assign _4762 = _3357 ? _4717 : f_pkt_pd1;
    assign _4729 = _4728 ? _655 : _4726;
    assign _4727 = _4723 ? _655 : _4726;
    assign _4730 = _3419 ? _4729 : _4727;
    assign _159 = _4730;
    always @(posedge _339) begin
        if (_337)
            _4726 <= _1345;
        else
            _4726 <= _159;
    end
    assign _4747 = _655[6:0];
    assign _4748 = { _4747,
                     _4744 };
    assign _4745 = _655[7:1];
    assign _4743 = _369[7:7];
    assign _4742 = _369[6:6];
    assign _4741 = _369[5:5];
    assign _4740 = _369[4:4];
    assign _4739 = _369[3:3];
    assign _4738 = _369[2:2];
    assign _4737 = _369[1:1];
    assign _4736 = _369[0:0];
    assign _4734 = _774[102:100];
    assign _4733 = _768[102:100];
    assign _4732 = _762[102:100];
    assign _4731 = _362[102:100];
    always @* begin
        case (f_winner)
        0:
            _4735 <= _4731;
        1:
            _4735 <= _4732;
        2:
            _4735 <= _4733;
        default:
            _4735 <= _4734;
        endcase
    end
    always @* begin
        case (_4735)
        0:
            _4744 <= _4736;
        1:
            _4744 <= _4737;
        2:
            _4744 <= _4738;
        3:
            _4744 <= _4739;
        4:
            _4744 <= _4740;
        5:
            _4744 <= _4741;
        6:
            _4744 <= _4742;
        default:
            _4744 <= _4743;
        endcase
    end
    assign _4746 = { _4744,
                     _4745 };
    always @* begin
        case (_3406)
        0:
            _4749 <= _655;
        1:
            _4749 <= _4746;
        2:
            _4749 <= _4748;
        default:
            _4749 <= _655;
        endcase
    end
    assign _4750 = _2431 ? _4749 : _655;
    assign _160 = _4750;
    always @(posedge _339) begin
        if (_337)
            _655 <= _1345;
        else
            _655 <= _160;
    end
    assign _4728 = _3399 & f_eng_push;
    assign _4754 = _4728 ? _3399 : _1129;
    assign _4722 = ~ _3399;
    assign _4723 = _4722 & f_eng_push;
    assign _4752 = _4723 ? _3535 : _3399;
    assign _3403 = _774[97:96];
    assign _3402 = _768[97:96];
    assign _3401 = _762[97:96];
    assign _3400 = _362[97:96];
    always @* begin
        case (f_winner)
        0:
            _3404 <= _3400;
        1:
            _3404 <= _3401;
        2:
            _3404 <= _3402;
        default:
            _3404 <= _3403;
        endcase
    end
    assign _3406 = _2430 ? _2432 : _3404;
    assign _3408 = _3406 == _1395;
    assign _3409 = _2431 & _3408;
    always @(posedge _339) begin
        if (_337)
            f_eng_push <= _1129;
        else
            f_eng_push <= _3409;
    end
    assign _3418 = _3399 | f_eng_push;
    assign _3415 = _3357 | _3360;
    assign _3416 = ~ _3415;
    assign _3414 = ~ _3321;
    assign _3417 = _3414 & _3416;
    assign _3419 = _3417 & _3418;
    assign _4755 = _3419 ? _4754 : _4752;
    assign _161 = _4755;
    always @(posedge _339) begin
        if (_337)
            _3399 <= _1129;
        else
            _3399 <= _161;
    end
    assign _4761 = _3399 ? _4726 : _655;
    assign _4719 = _3357 & _3360;
    assign _4759 = _4719 ? _3357 : _1129;
    assign _3358 = _1714 & _1455;
    assign _3359 = ~ _3358;
    assign _3360 = _1756 & _3359;
    assign _4713 = ~ _3357;
    assign _4714 = _4713 & _3360;
    assign _4757 = _4714 ? _3535 : _3357;
    assign _4760 = _3364 ? _4759 : _4757;
    assign _162 = _4760;
    always @(posedge _339) begin
        if (_337)
            _3357 <= _1129;
        else
            _3357 <= _162;
    end
    assign _3363 = _3357 | _3360;
    assign _3362 = ~ _3321;
    assign _3364 = _3362 & _3363;
    assign _4763 = _3364 ? _4762 : _4761;
    assign _4764 = _3321 ? f_pkt_pd0 : _4763;
    assign _163 = _4764;
    assign _164 = _163;
    assign _4228 = _1307 == _3288;
    assign _4229 = _1306 & _4228;
    assign _4765 = _4229 ? _1323 : _4243;
    assign _165 = _4765;
    always @(posedge _339) begin
        if (_337)
            _4243 <= _1345;
        else
            _4243 <= _165;
    end
    assign _4244 = _280 ? _164 : _4243;
    always @(posedge _339) begin
        if (_337)
            _4258 <= _1345;
        else
            if (_4257)
                _4258 <= _4244;
    end
    assign _5576 = _4240 + _2760;
    assign _5573 = ~ _658;
    assign _3526 = ~ _1455;
    assign _3527 = _1714 & _3526;
    assign _3528 = ~ _3527;
    assign _3529 = _3525 & _3528;
    assign _3510 = ~ _1851;
    assign _3511 = _2107 & _3510;
    assign _3512 = ~ _3511;
    assign _3508 = ~ _3507;
    assign _3501 = g_bitpos == _1137;
    assign _2056 = _2048[4:2];
    assign _5180 = g_run + _3270;
    assign _5181 = _2213 ? _5180 : _1137;
    assign _5176 = g_run + _3270;
    assign _5172 = _2213 == g_last;
    assign _5170 = g_run == _1137;
    assign _5171 = ~ _5170;
    assign _5173 = _5171 & _5172;
    assign _5177 = _5173 ? _5176 : _3270;
    assign _5168 = _2049 == _1337;
    assign _5182 = _5168 ? _5181 : _5177;
    assign _5183 = _3593 ? _5166 : _5182;
    assign _5162 = g_run + _3270;
    assign _5163 = _4470 ? _5162 : _1137;
    assign _5158 = g_run + _3270;
    assign _5154 = _4470 == g_last;
    assign _5152 = g_run == _1137;
    assign _5153 = ~ _5152;
    assign _5155 = _5153 & _5154;
    assign _5159 = _5155 ? _5158 : _3270;
    assign _5150 = _2049 == _1337;
    assign _5164 = _5150 ? _5163 : _5159;
    assign _4785 = _4784 ? _4782 : g_lim_0;
    assign _4786 = g_len_cap_0 ? _4785 : g_lim_0;
    assign _166 = _4786;
    always @(posedge _339) begin
        if (_337)
            g_lim_0 <= _1345;
        else
            g_lim_0 <= _166;
    end
    assign _2078 = { _1345,
                     g_lim_0 };
    assign _4794 = _275[0:0];
    assign _4795 = ~ _4794;
    assign _4790 = _1393[4:0];
    assign _4792 = _4790 == _2874;
    assign _4787 = _1393[5:5];
    assign _4789 = _4787 == _1129;
    assign _4793 = _4789 & _4792;
    assign _4796 = _4793 & _4795;
    assign _4797 = _4796 ? _1323 : _2072;
    assign _4798 = _3742 ? _4797 : _2072;
    assign _167 = _4798;
    always @(posedge _339) begin
        if (_337)
            _2072 <= _1345;
        else
            _2072 <= _167;
    end
    assign _4806 = _275[0:0];
    assign _4807 = ~ _4806;
    assign _4802 = _1393[4:0];
    assign _4804 = _4802 == _2880;
    assign _4799 = _1393[5:5];
    assign _4801 = _4799 == _1129;
    assign _4805 = _4801 & _4804;
    assign _4808 = _4805 & _4807;
    assign _4809 = _4808 ? _1323 : _2069;
    assign _4810 = _3742 ? _4809 : _2069;
    assign _168 = _4810;
    always @(posedge _339) begin
        if (_337)
            _2069 <= _1345;
        else
            _2069 <= _168;
    end
    assign _2073 = { _2069,
                     _2072 };
    assign _4064 = g_sr_0[14:0];
    assign _4065 = { _4064,
                     _2213 };
    assign _4811 = _2059 ? _4065 : g_sr_0;
    assign _4812 = _3593 ? g_sr_0 : _4811;
    assign _4813 = _2045 ? _4812 : g_sr_0;
    assign _4815 = _3563 ? _1236 : _4813;
    assign _169 = _4815;
    always @(posedge _339) begin
        if (_337)
            g_sr_0 <= _1236;
        else
            g_sr_0 <= _169;
    end
    assign _4777 = g_sr_0[3:0];
    assign _4823 = _275[0:0];
    assign _4824 = ~ _4823;
    assign _4819 = _1393[4:0];
    assign _4821 = _4819 == _2892;
    assign _4816 = _1393[5:5];
    assign _4818 = _4816 == _1129;
    assign _4822 = _4818 & _4821;
    assign _4825 = _4822 & _4824;
    assign _4826 = _4825 ? _1323 : _4775;
    assign _4827 = _3742 ? _4826 : _4775;
    assign _170 = _4827;
    always @(posedge _339) begin
        if (_337)
            _4775 <= _1345;
        else
            _4775 <= _170;
    end
    assign _4776 = _4775[3:0];
    assign _4778 = _4776 < _4777;
    assign _4779 = _4778 ? _4776 : _4777;
    assign _4781 = { _1129,
                     _4779,
                     _1137 };
    assign _2090 = _2089[5:0];
    assign _4771 = { _2432,
                     _2090 };
    assign _4782 = _4771 + _4781;
    assign _4783 = { _1345,
                     _4782 };
    assign _4784 = _4783 < _2073;
    assign _4853 = _4784 ? _3535 : g_len_known_0;
    assign _4835 = g_cnt[5:0];
    assign _4840 = _4835 == _4839;
    assign _4831 = g_cnt[15:6];
    assign _4833 = _4831 == _1141;
    assign _4829 = ~ _4059;
    assign _4828 = _2089[7:7];
    assign _4830 = _4828 & _4829;
    assign _4834 = _4830 & _4833;
    assign _4841 = _4834 & _4840;
    assign _4843 = _4841 ? _3535 : g_len_cap_0;
    assign _4844 = _2081 ? _4843 : g_len_cap_0;
    assign _4845 = _2059 ? _4844 : g_len_cap_0;
    assign _4846 = _3593 ? g_len_cap_0 : _4845;
    assign _4847 = _2045 ? _4846 : g_len_cap_0;
    assign _4849 = g_len_cap_0 ? _1129 : _4847;
    assign _4851 = _3563 ? _1129 : _4849;
    assign _171 = _4851;
    always @(posedge _339) begin
        if (_337)
            g_len_cap_0 <= _1129;
        else
            g_len_cap_0 <= _171;
    end
    assign _4854 = g_len_cap_0 ? _4853 : g_len_known_0;
    assign _4856 = _3563 ? _1129 : _4854;
    assign _172 = _4856;
    always @(posedge _339) begin
        if (_337)
            g_len_known_0 <= _1129;
        else
            g_len_known_0 <= _172;
    end
    assign _2079 = g_len_known_0 ? _2078 : _2073;
    assign _5142 = g_cnt + _6455;
    assign _5143 = _2081 ? _5142 : _5140;
    assign _5144 = _2059 ? _5143 : _5140;
    assign _5117 = _3593 ? _5116 : _2213;
    assign _4467 = _4459[7:7];
    assign _4466 = _4459[6:6];
    assign _4465 = _4459[5:5];
    assign _4464 = _4459[4:4];
    assign _4463 = _4459[3:3];
    assign _4462 = _4459[2:2];
    assign _4461 = _4459[1:1];
    assign _4457 = _4449[7:7];
    assign _4456 = _4449[6:6];
    assign _4455 = _4449[5:5];
    assign _4454 = _4449[4:4];
    assign _4453 = _4449[3:3];
    assign _4452 = _4449[2:2];
    assign _4451 = _4449[1:1];
    assign _2728 = _312[127:120];
    assign _2727 = _312[119:112];
    assign _2726 = _312[111:104];
    assign _2725 = _312[103:96];
    assign _2724 = _312[95:88];
    assign _2723 = _312[87:80];
    assign _2722 = _312[79:72];
    assign _2721 = _312[71:64];
    assign _2720 = _312[63:56];
    assign _2719 = _312[55:48];
    assign _2718 = _312[47:40];
    assign _2717 = _312[39:32];
    assign _2716 = _312[31:24];
    assign _2715 = _312[23:16];
    assign _2714 = _312[15:8];
    assign _2713 = _312[7:0];
    always @* begin
        case (_1781)
        0:
            _2229 <= f_pkt_wa0;
        1:
            _2229 <= f_pkt_wa1;
        2:
            _2229 <= _2228;
        default:
            _2229 <= _2228;
        endcase
    end
    assign _2392 = f_pkt_addr0[11:0];
    assign _4857 = f_pkt_addr0[11:0];
    assign _4858 = f_pkt_acc0 ? _4857 : f_pkt_wa0;
    assign _173 = _4858;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wa0 <= _1352;
        else
            f_pkt_wa0 <= _173;
    end
    assign _2393 = f_pkt_tx_req0 ? _2392 : f_pkt_wa0;
    assign _2389 = f_pkt_addr1[11:0];
    assign _4859 = f_pkt_addr1[11:0];
    assign _4860 = f_pkt_acc1 ? _4859 : f_pkt_wa1;
    assign _174 = _4860;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wa1 <= _1352;
        else
            f_pkt_wa1 <= _174;
    end
    assign _2390 = f_pkt_tx_req1 ? _2389 : f_pkt_wa1;
    assign _4861 = _1445 ? _1431 : _2228;
    assign _175 = _4861;
    always @(posedge _339) begin
        if (_337)
            _2228 <= _1352;
        else
            _2228 <= _175;
    end
    assign _2391 = f_pkt_g1 ? _2390 : _2228;
    assign _2394 = f_pkt_g0 ? _2393 : _2391;
    assign _2395 = f_rmw_go ? _2229 : _2394;
    assign _4862 = _2395[3:0];
    assign _176 = _4862;
    always @(posedge _339) begin
        if (_337)
            _2712 <= _2307;
        else
            _2712 <= _176;
    end
    always @* begin
        case (_2712)
        0:
            _2729 <= _2713;
        1:
            _2729 <= _2714;
        2:
            _2729 <= _2715;
        3:
            _2729 <= _2716;
        4:
            _2729 <= _2717;
        5:
            _2729 <= _2718;
        6:
            _2729 <= _2719;
        7:
            _2729 <= _2720;
        8:
            _2729 <= _2721;
        9:
            _2729 <= _2722;
        10:
            _2729 <= _2723;
        11:
            _2729 <= _2724;
        12:
            _2729 <= _2725;
        13:
            _2729 <= _2726;
        14:
            _2729 <= _2727;
        default:
            _2729 <= _2728;
        endcase
    end
    assign _4866 = _2333 ? _2729 : _4865;
    assign _177 = _4866;
    always @(posedge _339) begin
        if (_337)
            _4865 <= _1345;
        else
            _4865 <= _177;
    end
    assign _178 = _4865;
    assign _4236 = ~ _1851;
    assign _4237 = _2107 & _4236;
    assign _4446 = _4237 ? _178 : _4445;
    assign _179 = _2328;
    assign _3506 = ~ _179;
    assign _3504 = ~ _1851;
    assign _3505 = _2107 & _3504;
    assign _3507 = _3505 ? _3506 : _658;
    assign _4448 = _3507 ? _1343 : _4446;
    assign _2215 = g_byte[7:1];
    assign _2216 = { _2213,
                     _2215 };
    assign _2195 = g_byte[6:0];
    assign _2214 = { _2195,
                     _2213 };
    assign _2217 = _2194 ? _2216 : _2214;
    assign _4871 = _2094 ? _2217 : _4870;
    assign _4872 = _2081 ? _4871 : _4870;
    assign _4873 = _2059 ? _4872 : _4870;
    assign _4874 = _3593 ? _4870 : _4873;
    assign _4867 = g_data_left ? _4449 : g_byte;
    assign _4868 = _2058 ? g_byte : _4867;
    assign _4869 = _2131 ? _4868 : g_byte;
    assign _4870 = _2123 ? _4869 : g_byte;
    assign _4875 = _2045 ? _4874 : _4870;
    assign _180 = _4875;
    always @(posedge _339) begin
        if (_337)
            g_byte <= _1345;
        else
            g_byte <= _180;
    end
    assign _4449 = _3502 ? _4448 : g_byte;
    assign _4450 = _4449[0:0];
    assign _4458 = { _4450,
                     _4451,
                     _4452,
                     _4453,
                     _4454,
                     _4455,
                     _4456,
                     _4457 };
    assign _2194 = _1850[5:5];
    assign _4459 = _2194 ? _4449 : _4458;
    assign _4460 = _4459[0:0];
    assign _4883 = g_bitpos + _3270;
    assign _4884 = _2094 ? _4883 : _4881;
    assign _4885 = _2081 ? _4884 : _4881;
    assign _4886 = _2059 ? _4885 : _4881;
    assign _4887 = _3593 ? _4881 : _4886;
    assign _4877 = g_bitpos + _3270;
    assign _4878 = g_data_left ? _4877 : g_bitpos;
    assign _4879 = _2058 ? g_bitpos : _4878;
    assign _4880 = _2131 ? _4879 : g_bitpos;
    assign _4881 = _2123 ? _4880 : g_bitpos;
    assign _4888 = _2045 ? _4887 : _4881;
    assign _4890 = _3563 ? _1137 : _4888;
    assign _181 = _4890;
    always @(posedge _339) begin
        if (_337)
            g_bitpos <= _1137;
        else
            g_bitpos <= _181;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4468 <= _4460;
        1:
            _4468 <= _4461;
        2:
            _4468 <= _4462;
        3:
            _4468 <= _4463;
        4:
            _4468 <= _4464;
        5:
            _4468 <= _4465;
        6:
            _4468 <= _4466;
        default:
            _4468 <= _4467;
        endcase
    end
    assign _4153 = _1850[7:7];
    assign _4901 = _275[0:0];
    assign _4902 = ~ _4901;
    assign _4897 = _1393[4:0];
    assign _4899 = _4897 == _2826;
    assign _4894 = _1393[5:5];
    assign _4896 = _4894 == _1129;
    assign _4900 = _4896 & _4899;
    assign _4903 = _4900 & _4902;
    assign _4904 = _4903 ? _1323 : _4893;
    assign _4905 = _3742 ? _4904 : _4893;
    assign _182 = _4905;
    always @(posedge _339) begin
        if (_337)
            _4893 <= _1345;
        else
            _4893 <= _182;
    end
    assign _4916 = _275[0:0];
    assign _4917 = ~ _4916;
    assign _4912 = _1393[4:0];
    assign _4914 = _4912 == _2832;
    assign _4909 = _1393[5:5];
    assign _4911 = _4909 == _1129;
    assign _4915 = _4911 & _4914;
    assign _4918 = _4915 & _4917;
    assign _4919 = _4918 ? _1323 : _4908;
    assign _4920 = _3742 ? _4919 : _4908;
    assign _183 = _4920;
    always @(posedge _339) begin
        if (_337)
            _4908 <= _1345;
        else
            _4908 <= _183;
    end
    assign _4931 = _275[0:0];
    assign _4932 = ~ _4931;
    assign _4927 = _1393[4:0];
    assign _4929 = _4927 == _2838;
    assign _4924 = _1393[5:5];
    assign _4926 = _4924 == _1129;
    assign _4930 = _4926 & _4929;
    assign _4933 = _4930 & _4932;
    assign _4934 = _4933 ? _1323 : _4923;
    assign _4935 = _3742 ? _4934 : _4923;
    assign _184 = _4935;
    always @(posedge _339) begin
        if (_337)
            _4923 <= _1345;
        else
            _4923 <= _184;
    end
    assign _4946 = _275[0:0];
    assign _4947 = ~ _4946;
    assign _4942 = _1393[4:0];
    assign _4944 = _4942 == _2844;
    assign _4939 = _1393[5:5];
    assign _4941 = _4939 == _1129;
    assign _4945 = _4941 & _4944;
    assign _4948 = _4945 & _4947;
    assign _4949 = _4948 ? _1323 : _4938;
    assign _4950 = _3742 ? _4949 : _4938;
    assign _185 = _4950;
    always @(posedge _339) begin
        if (_337)
            _4938 <= _1345;
        else
            _4938 <= _185;
    end
    assign _5111 = { _4938,
                     _4923,
                     _4908,
                     _4893 };
    assign _5104 = g_crc[30:0];
    assign _5106 = { _5104,
                     _1129 };
    assign _5097 = g_crc[31:31];
    assign _5098 = _2213 ^ _5097;
    assign _5100 = _5098 ? _5077 : _1312;
    assign _5094 = g_crc[30:0];
    assign _5096 = { _5094,
                     _1129 };
    assign _5101 = _5096 ^ _5100;
    assign _4958 = _275[0:0];
    assign _4959 = ~ _4958;
    assign _4954 = _1393[4:0];
    assign _4956 = _4954 == _2886;
    assign _4951 = _1393[5:5];
    assign _4953 = _4951 == _1129;
    assign _4957 = _4953 & _4956;
    assign _4960 = _4957 & _4959;
    assign _4961 = _4960 ? _1323 : _4838;
    assign _4962 = _3742 ? _4961 : _4838;
    assign _186 = _4962;
    always @(posedge _339) begin
        if (_337)
            _4838 <= _1345;
        else
            _4838 <= _186;
    end
    assign _4839 = _4838[5:0];
    assign _5090 = g_cnt[5:0];
    assign _5091 = _5090 < _4839;
    assign _5092 = ~ _5091;
    assign _5085 = g_cnt[15:6];
    assign _5087 = _5085 == _1141;
    assign _5088 = ~ _5087;
    assign _4970 = _275[0:0];
    assign _4971 = ~ _4970;
    assign _4966 = _1393[4:0];
    assign _4968 = _4966 == _2796;
    assign _4963 = _1393[5:5];
    assign _4965 = _4963 == _1129;
    assign _4969 = _4965 & _4968;
    assign _4972 = _4969 & _4971;
    assign _4973 = _4972 ? _1323 : _2089;
    assign _4974 = _3742 ? _4973 : _2089;
    assign _187 = _4974;
    always @(posedge _339) begin
        if (_337)
            _2089 <= _1345;
        else
            _2089 <= _187;
    end
    assign _4059 = _2089[6:6];
    assign _5084 = ~ _4059;
    assign _5089 = _5084 | _5088;
    assign _5093 = _5089 | _5092;
    assign _5102 = _5093 ? _5101 : _5083;
    assign _5103 = _2081 ? _5102 : _5083;
    assign _4985 = _275[0:0];
    assign _4986 = ~ _4985;
    assign _4981 = _1393[4:0];
    assign _4983 = _4981 == _2790;
    assign _4978 = _1393[5:5];
    assign _4980 = _4978 == _1129;
    assign _4984 = _4980 & _4983;
    assign _4987 = _4984 & _4986;
    assign _4988 = _4987 ? _1323 : _4977;
    assign _4989 = _3742 ? _4988 : _4977;
    assign _188 = _4989;
    always @(posedge _339) begin
        if (_337)
            _4977 <= _1345;
        else
            _4977 <= _188;
    end
    assign _5004 = _4977[5:0];
    assign _4999 = g_left - _4032;
    assign _5000 = _4148 ? _4999 : _4997;
    assign _5001 = _2059 ? _5000 : _4997;
    assign _5002 = _3593 ? _4997 : _5001;
    assign _4993 = g_left - _4032;
    assign _4994 = g_data_left ? g_left : _4993;
    assign _4995 = _2058 ? g_left : _4994;
    assign _4996 = _2131 ? _4995 : g_left;
    assign _4997 = _2123 ? _4996 : g_left;
    assign _5003 = _2045 ? _5002 : _4997;
    assign _5005 = _4991 ? _5004 : _5003;
    assign _5007 = _3563 ? _2676 : _5005;
    assign _189 = _5007;
    always @(posedge _339) begin
        if (_337)
            g_left <= _2676;
        else
            g_left <= _189;
    end
    assign _2129 = g_left == _2676;
    assign _2130 = ~ _2129;
    assign _4146 = ~ g_data_left;
    assign _4145 = _2045 & _2059;
    assign _4147 = _4145 & _4146;
    assign _4148 = _4147 & _2130;
    assign _5107 = _4148 ? _5106 : _5103;
    assign _2059 = ~ _2058;
    assign _5108 = _2059 ? _5107 : _5083;
    assign _5109 = _3593 ? _5083 : _5108;
    assign _5018 = _275[0:0];
    assign _5019 = ~ _5018;
    assign _5014 = _1393[4:0];
    assign _5016 = _5014 == _2802;
    assign _5011 = _1393[5:5];
    assign _5013 = _5011 == _1129;
    assign _5017 = _5013 & _5016;
    assign _5020 = _5017 & _5019;
    assign _5021 = _5020 ? _1323 : _5010;
    assign _5022 = _3742 ? _5021 : _5010;
    assign _190 = _5022;
    always @(posedge _339) begin
        if (_337)
            _5010 <= _1345;
        else
            _5010 <= _190;
    end
    assign _5033 = _275[0:0];
    assign _5034 = ~ _5033;
    assign _5029 = _1393[4:0];
    assign _5031 = _5029 == _2808;
    assign _5026 = _1393[5:5];
    assign _5028 = _5026 == _1129;
    assign _5032 = _5028 & _5031;
    assign _5035 = _5032 & _5034;
    assign _5036 = _5035 ? _1323 : _5025;
    assign _5037 = _3742 ? _5036 : _5025;
    assign _191 = _5037;
    always @(posedge _339) begin
        if (_337)
            _5025 <= _1345;
        else
            _5025 <= _191;
    end
    assign _5048 = _275[0:0];
    assign _5049 = ~ _5048;
    assign _5044 = _1393[4:0];
    assign _5046 = _5044 == _2814;
    assign _5041 = _1393[5:5];
    assign _5043 = _5041 == _1129;
    assign _5047 = _5043 & _5046;
    assign _5050 = _5047 & _5049;
    assign _5051 = _5050 ? _1323 : _5040;
    assign _5052 = _3742 ? _5051 : _5040;
    assign _192 = _5052;
    always @(posedge _339) begin
        if (_337)
            _5040 <= _1345;
        else
            _5040 <= _192;
    end
    assign _5063 = _275[0:0];
    assign _5064 = ~ _5063;
    assign _5059 = _1393[4:0];
    assign _5061 = _5059 == _2820;
    assign _5056 = _1393[5:5];
    assign _5058 = _5056 == _1129;
    assign _5062 = _5058 & _5061;
    assign _5065 = _5062 & _5064;
    assign _5066 = _5065 ? _1323 : _5055;
    assign _5067 = _3742 ? _5066 : _5055;
    assign _193 = _5067;
    always @(posedge _339) begin
        if (_337)
            _5055 <= _1345;
        else
            _5055 <= _193;
    end
    assign _5077 = { _5055,
                     _5040,
                     _5025,
                     _5010 };
    assign _5074 = g_crc[31:31];
    assign _5075 = _4470 ^ _5074;
    assign _5078 = _5075 ? _5077 : _1312;
    assign _5071 = g_crc[30:0];
    assign _5073 = { _5071,
                     _1129 };
    assign _5079 = _5073 ^ _5078;
    assign _5068 = g_crc[30:0];
    assign _5070 = { _5068,
                     _1129 };
    assign _5080 = g_data_left ? _5079 : _5070;
    assign _5081 = _2058 ? g_crc : _5080;
    assign _5082 = _2131 ? _5081 : g_crc;
    assign _5083 = _2123 ? _5082 : g_crc;
    assign _5110 = _2045 ? _5109 : _5083;
    assign _5112 = _3563 ? _5111 : _5110;
    assign _5114 = _3329 ? _1312 : _5112;
    assign _194 = _5114;
    always @(posedge _339) begin
        if (_337)
            g_crc <= _1312;
        else
            g_crc <= _194;
    end
    assign _4152 = g_crc[31:31];
    assign _4154 = _4152 ^ _4153;
    assign _4469 = g_data_left ? _4468 : _4154;
    assign _4470 = _2058 ? _3590 : _4469;
    assign _5115 = _2131 ? _4470 : g_last;
    assign _5116 = _2123 ? _5115 : g_last;
    assign _5118 = _2045 ? _5117 : _5116;
    assign _5120 = _3563 ? _3535 : _5118;
    assign _195 = _5120;
    always @(posedge _339) begin
        if (_337)
            g_last <= vdd;
        else
            g_last <= _195;
    end
    assign _3589 = ~ g_last;
    assign _3586 = _2049 == _1336;
    assign _3590 = _3586 ? _3589 : gnd;
    assign _5122 = _1879 == _1336;
    assign _5123 = _5122 ? _1869 : g_prev;
    assign _5124 = _2045 ? _5123 : g_prev;
    assign _5126 = _3563 ? _3535 : _5124;
    assign _196 = _5126;
    always @(posedge _339) begin
        if (_337)
            g_prev <= vdd;
        else
            g_prev <= _196;
    end
    assign _2212 = _1869 == g_prev;
    assign _5127 = _1972 ? _1869 : _2208;
    assign _5128 = _2045 ? _2208 : _5127;
    assign _197 = _5128;
    always @(posedge _339) begin
        if (_337)
            _2208 <= _1129;
        else
            _2208 <= _197;
    end
    assign _2204 = ~ _1972;
    assign _5130 = _1972 ? _3535 : _2202;
    assign _5132 = _2045 ? _1129 : _5130;
    assign _5134 = _3563 ? _1129 : _5132;
    assign _198 = _5134;
    always @(posedge _339) begin
        if (_337)
            _2202 <= _1129;
        else
            _2202 <= _198;
    end
    assign _2198 = ~ _1853;
    assign _2199 = _1881 & _2198;
    assign _2203 = _2199 & _2202;
    assign _2205 = _2203 & _2204;
    assign _2209 = _2205 ? _2208 : _1869;
    assign _2197 = _1879 == _1336;
    assign _2213 = _2197 ? _2212 : _2209;
    assign _3591 = _2213 == _3590;
    assign _3592 = ~ _3591;
    assign _3593 = _2058 & _3592;
    assign _5145 = _3593 ? _5140 : _5144;
    assign _5136 = g_cnt + _6455;
    assign _5137 = g_data_left ? _5136 : g_cnt;
    assign _5138 = _2058 ? g_cnt : _5137;
    assign _5139 = _2131 ? _5138 : g_cnt;
    assign _5140 = _2123 ? _5139 : g_cnt;
    assign _5146 = _2045 ? _5145 : _5140;
    assign _5148 = _3563 ? _1236 : _5146;
    assign _199 = _5148;
    always @(posedge _339) begin
        if (_337)
            g_cnt <= _1236;
        else
            g_cnt <= _199;
    end
    assign g_data_left = g_cnt < _2079;
    assign _2124 = _2058 | g_data_left;
    assign _2131 = _2124 | _2130;
    assign _5165 = _2131 ? _5164 : g_run;
    assign _5166 = _2123 ? _5165 : g_run;
    assign _5184 = _2045 ? _5183 : _5166;
    assign _5186 = _3563 ? _1137 : _5184;
    assign _200 = _5186;
    always @(posedge _339) begin
        if (_337)
            g_run <= _1137;
        else
            g_run <= _200;
    end
    assign _2057 = g_run == _2056;
    assign _5194 = _275[0:0];
    assign _5195 = ~ _5194;
    assign _5190 = _1393[4:0];
    assign _5192 = _5190 == _2784;
    assign _5187 = _1393[5:5];
    assign _5189 = _5187 == _1129;
    assign _5193 = _5189 & _5192;
    assign _5196 = _5193 & _5195;
    assign _5197 = _5196 ? _1323 : _2048;
    assign _5198 = _3742 ? _5197 : _2048;
    assign _201 = _5198;
    always @(posedge _339) begin
        if (_337)
            _2048 <= _1345;
        else
            _2048 <= _201;
    end
    assign _2049 = _2048[1:0];
    assign _2051 = _2049 == _2432;
    assign _2052 = ~ _2051;
    assign _2058 = _2052 & _2057;
    assign _3498 = ~ _2058;
    assign _3499 = _3498 & g_data_left;
    assign _3502 = _3499 & _3501;
    assign _2041 = ~ _2035;
    assign _2042 = _2038 & _2041;
    always @(posedge _339) begin
        if (_337)
            _2038 <= _1129;
        else
            _2038 <= _2035;
    end
    assign _2039 = ~ _2038;
    assign _2031 = _366[7:7];
    assign _2030 = _366[6:6];
    assign _2029 = _366[5:5];
    assign _2028 = _366[4:4];
    assign _2027 = _366[3:3];
    assign _2026 = _366[2:2];
    assign _2025 = _366[1:1];
    assign _2024 = _366[0:0];
    assign _2023 = _1856[2:0];
    always @* begin
        case (_2023)
        0:
            _2032 <= _2024;
        1:
            _2032 <= _2025;
        2:
            _2032 <= _2026;
        3:
            _2032 <= _2027;
        4:
            _2032 <= _2028;
        5:
            _2032 <= _2029;
        6:
            _2032 <= _2030;
        default:
            _2032 <= _2031;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _2035 <= _1129;
        else
            _2035 <= _2032;
    end
    assign _2040 = _2035 & _2039;
    assign _2022 = _1850[2:2];
    assign _2043 = _2022 ? _2042 : _2040;
    assign _2119 = g_ph == _1236;
    assign _2116 = ~ _1998;
    assign _1991 = ~ g_hoff;
    assign _1968 = _1965[17:0];
    assign _1962 = _1902 + _1904;
    always @(posedge _339) begin
        if (_337)
            _1965 <= _1571;
        else
            _1965 <= _1962;
    end
    assign _1966 = _1965[18:18];
    assign _1967 = ~ _1966;
    assign _1969 = { _1967,
                     _1968 };
    assign _1960 = _1952[17:0];
    assign _1958 = _1952[18:18];
    assign _1959 = ~ _1958;
    assign _1961 = { _1959,
                     _1960 };
    assign _1970 = _1961 < _1969;
    assign _1955 = _1952[17:0];
    assign _1950 = ~ _1930;
    assign _1949 = ~ _1948;
    assign _1951 = _1949 & _1950;
    assign _1945 = { gnd,
                     g_ph };
    assign _1938 = g_ph == _1236;
    assign _1939 = { _1938,
                     _1938 };
    assign _1940 = { _1939,
                     _1939 };
    assign _1941 = { _1940,
                     _1940 };
    assign _1942 = { _1941,
                     _1941 };
    assign _1943 = { _1942,
                     _1938 };
    assign _1936 = { gnd,
                     _1935 };
    assign _1944 = _1936 | _1943;
    assign _1929 = ~ _1928;
    assign _5279 = ~ g_hoff;
    assign _5276 = _1878 & _1876;
    assign _5277 = _5276 & _1881;
    assign _5278 = _5277 ? _1928 : g_hoff;
    assign _1994 = _1978 < g_ph;
    assign _1995 = ~ _1994;
    assign _1935 = g_ph - _6455;
    assign _5262 = g_ph + _6455;
    assign _5263 = _1998 ? _5262 : g_ph;
    assign _5264 = _1992 ? _1935 : _5263;
    assign _5266 = _1884 ? _1236 : _5264;
    assign _5268 = _5266 + _6455;
    assign _5245 = _5241 == _1196;
    assign _5237 = { gnd,
                     _1896 };
    always @(posedge _339) begin
        if (_337)
            _5240 <= _1196;
        else
            _5240 <= _5237;
    end
    assign _5231 = { gnd,
                     _1896 };
    assign _5233 = _5231 - _4586;
    always @(posedge _339) begin
        if (_337)
            _5236 <= _1196;
        else
            _5236 <= _5233;
    end
    assign _5209 = _275[0:0];
    assign _5210 = ~ _5209;
    assign _5205 = _1393[4:0];
    assign _5207 = _5205 == _2766;
    assign _5202 = _1393[5:5];
    assign _5204 = _5202 == _1129;
    assign _5208 = _5204 & _5207;
    assign _5211 = _5208 & _5210;
    assign _5212 = _5211 ? _1323 : _5201;
    assign _5213 = _3742 ? _5212 : _5201;
    assign _202 = _5213;
    always @(posedge _339) begin
        if (_337)
            _5201 <= _1345;
        else
            _5201 <= _202;
    end
    assign _5249 = { gnd,
                     _5201 };
    assign _5251 = _5250[7:0];
    assign _5252 = _5247 ? _5251 : _5222;
    assign _5253 = _5219 ? _5252 : _5222;
    assign _5255 = _3563 ? _1345 : _5253;
    assign _203 = _5255;
    always @(posedge _339) begin
        if (_337)
            _5222 <= _1345;
        else
            _5222 <= _203;
    end
    assign _5248 = { gnd,
                     _5222 };
    assign _5250 = _5248 + _5249;
    assign _5256 = _5250[8:8];
    assign _5257 = _5247 ? _5256 : g_extra_0;
    assign _5258 = _5219 ? _5257 : g_extra_0;
    assign _5260 = _3563 ? _1129 : _5258;
    assign _204 = _5260;
    always @(posedge _339) begin
        if (_337)
            g_extra_0 <= _1129;
        else
            g_extra_0 <= _204;
    end
    assign _5241 = g_extra_0 ? _5240 : _5236;
    assign _5227 = { gnd,
                     g_ph };
    assign _5242 = _5227 == _5241;
    assign _1997 = _1972 & _1996;
    assign _1998 = _1997 & g_hoff;
    assign _5225 = ~ _1998;
    assign _5224 = ~ _1992;
    assign _5226 = _5224 & _5225;
    assign _5243 = _5226 & _5242;
    assign _5246 = _1884 ? _5245 : _5243;
    assign _5223 = ~ _1853;
    assign _5247 = _5223 & _5246;
    assign _5270 = _5247 ? _1236 : _5268;
    assign _5218 = ~ _1853;
    assign _5215 = _1878 & _1876;
    assign _5214 = _1847 | _675;
    assign _5216 = _5214 | _5215;
    assign _5217 = _5216 | _2111;
    assign _5219 = _5217 & _5218;
    assign _5271 = _5219 ? _5270 : g_ph;
    assign _5273 = _3563 ? _1236 : _5271;
    assign _205 = _5273;
    always @(posedge _339) begin
        if (_337)
            g_ph <= _1236;
        else
            g_ph <= _205;
    end
    assign _1993 = g_ph < _1978;
    assign _1923 = _1522[7:7];
    assign _1922 = _1522[6:6];
    assign _1921 = _1522[5:5];
    assign _1920 = _1522[4:4];
    assign _1919 = _1522[3:3];
    assign _1918 = _1522[2:2];
    assign _1917 = _1522[1:1];
    assign _1916 = _1522[0:0];
    always @* begin
        case (_1857)
        0:
            _1924 <= _1916;
        1:
            _1924 <= _1917;
        2:
            _1924 <= _1918;
        3:
            _1924 <= _1919;
        4:
            _1924 <= _1920;
        5:
            _1924 <= _1921;
        6:
            _1924 <= _1922;
        default:
            _1924 <= _1923;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1927 <= _1129;
        else
            _1927 <= _1924;
    end
    assign _1928 = _1927 == _1869;
    assign _1947 = ~ g_hoff;
    assign _1948 = _1947 & _1928;
    assign _1996 = _1948 ? _1995 : _1993;
    assign _1987 = _1952[17:0];
    assign _1985 = _1952[18:18];
    assign _1986 = ~ _1985;
    assign _1988 = { _1986,
                     _1987 };
    assign _1983 = _1980[17:0];
    assign _1974 = _1896[15:1];
    assign _1975 = { _1129,
                     _1974 };
    always @(posedge _339) begin
        if (_337)
            _1978 <= _1236;
        else
            _1978 <= _1975;
    end
    assign _1980 = { gnd,
                     _1978,
                     _1336 };
    assign _1981 = _1980[18:18];
    assign _1982 = ~ _1981;
    assign _1984 = { _1982,
                     _1983 };
    assign _1989 = _1984 < _1988;
    assign _5274 = _1989 | _1996;
    assign _5275 = _1972 & _5274;
    assign _5280 = _5275 ? _5279 : _5278;
    assign _5282 = _3563 ? _1129 : _5280;
    assign _206 = _5282;
    always @(posedge _339) begin
        if (_337)
            g_hoff <= _1129;
        else
            g_hoff <= _206;
    end
    assign _1930 = g_hoff & _1929;
    assign _1946 = _1930 ? _1945 : _1944;
    assign _1952 = { _1946,
                     _1951,
                     vdd };
    assign _1953 = _1952[18:18];
    assign _1954 = ~ _1953;
    assign _1956 = { _1954,
                     _1955 };
    assign _1911 = _1908[17:0];
    assign _1904 = { _1137,
                     _1896 };
    assign _5290 = _275[0:0];
    assign _5291 = ~ _5290;
    assign _5286 = _1393[4:0];
    assign _5288 = _5286 == _2754;
    assign _5283 = _1393[5:5];
    assign _5285 = _5283 == _1129;
    assign _5289 = _5285 & _5288;
    assign _5292 = _5289 & _5291;
    assign _5293 = _5292 ? _1323 : _1895;
    assign _5294 = _3742 ? _5293 : _1895;
    assign _207 = _5294;
    always @(posedge _339) begin
        if (_337)
            _1895 <= _1345;
        else
            _1895 <= _207;
    end
    assign _5302 = _275[0:0];
    assign _5303 = ~ _5302;
    assign _5298 = _1393[4:0];
    assign _5300 = _5298 == _2760;
    assign _5295 = _1393[5:5];
    assign _5297 = _5295 == _1129;
    assign _5301 = _5297 & _5300;
    assign _5304 = _5301 & _5303;
    assign _5305 = _5304 ? _1323 : _1892;
    assign _5306 = _3742 ? _5305 : _1892;
    assign _208 = _5306;
    always @(posedge _339) begin
        if (_337)
            _1892 <= _1345;
        else
            _1892 <= _208;
    end
    assign _1896 = { _1892,
                     _1895 };
    assign _1897 = _1896[15:1];
    assign _1898 = { _1129,
                     _1897 };
    assign _1899 = { _1137,
                     _1898 };
    assign _1900 = _1899[16:0];
    assign _1902 = { _1900,
                     _2432 };
    assign _1905 = _1902 - _1904;
    always @(posedge _339) begin
        if (_337)
            _1908 <= _1571;
        else
            _1908 <= _1905;
    end
    assign _1909 = _1908[18:18];
    assign _1910 = ~ _1909;
    assign _1912 = { _1910,
                     _1911 };
    assign _1957 = _1912 < _1956;
    assign _1971 = _1957 & _1970;
    assign _675 = g_mode_0 == _1395;
    assign _1886 = _1847 | _675;
    assign _1885 = _1876 & _1881;
    assign _1887 = _1885 & _1886;
    assign _1972 = _1887 & _1971;
    assign _1990 = _1972 & _1989;
    assign _1992 = _1990 & _1991;
    assign _2115 = ~ _1992;
    assign _2117 = _2115 & _2116;
    assign _2120 = _2117 & _2119;
    assign _1879 = _1850[4:3];
    assign _1881 = _1879 == _1337;
    assign _1882 = ~ _1881;
    assign _1883 = _1878 | _1882;
    assign _1875 = ~ _1853;
    always @(posedge _339) begin
        if (_337)
            _1872 <= _1129;
        else
            _1872 <= _1869;
    end
    assign _1865 = _366[7:7];
    assign _1864 = _366[6:6];
    assign _1863 = _366[5:5];
    assign _1862 = _366[4:4];
    assign _1861 = _366[3:3];
    assign _1860 = _366[2:2];
    assign _1859 = _366[1:1];
    assign _1858 = _366[0:0];
    assign _5314 = _275[0:0];
    assign _5315 = ~ _5314;
    assign _5310 = _1393[4:0];
    assign _5312 = _5310 == _2778;
    assign _5307 = _1393[5:5];
    assign _5309 = _5307 == _1129;
    assign _5313 = _5309 & _5312;
    assign _5316 = _5313 & _5315;
    assign _5317 = _5316 ? _1323 : _1856;
    assign _5318 = _3742 ? _5317 : _1856;
    assign _209 = _5318;
    always @(posedge _339) begin
        if (_337)
            _1856 <= _1345;
        else
            _1856 <= _209;
    end
    assign _1857 = _1856[5:3];
    always @* begin
        case (_1857)
        0:
            _1866 <= _1858;
        1:
            _1866 <= _1859;
        2:
            _1866 <= _1860;
        3:
            _1866 <= _1861;
        4:
            _1866 <= _1862;
        5:
            _1866 <= _1863;
        6:
            _1866 <= _1864;
        default:
            _1866 <= _1865;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1869 <= _1129;
        else
            _1869 <= _1866;
    end
    assign _1873 = _1869 ^ _1872;
    assign _1874 = _1851 & _1873;
    assign _1876 = _1874 & _1875;
    assign _1884 = _1876 & _1883;
    assign _2121 = _1884 ? vdd : _2120;
    assign _1853 = _1850[1:1];
    assign _2122 = _1853 ? _2043 : _2121;
    assign _2113 = ~ _1851;
    assign _5557 = ~ _2186;
    assign _2339 = f_pkt_tx_req0 | _2338;
    assign _5389 = _1781 == _1337;
    assign _5390 = f_rmw_go & _5389;
    assign _5386 = ~ _5365;
    assign _5387 = f_pkt_gh & _5386;
    assign _5391 = _5387 | _5390;
    assign _5393 = _5391 ? _1129 : _2376;
    assign _1444 = ~ f_sweeping;
    assign _5344 = 12'b000000000001;
    assign _5345 = _5328 + _5344;
    assign _5346 = _5343 ? _5345 : _5334;
    assign _5347 = _3650 ? _5346 : _5334;
    assign _5333 = _5331 + _5344;
    assign _5334 = _5325 ? _5333 : _5328;
    assign _5348 = _3645 ? _5347 : _5334;
    assign _210 = _5348;
    always @(posedge _339) begin
        if (_337)
            _5328 <= _1352;
        else
            _5328 <= _210;
    end
    assign _5352 = _5343 ? _5328 : _5351;
    assign _5353 = _3650 ? _5352 : _5351;
    assign _5329 = _1393[15:8];
    assign _5330 = { _5329,
                     _1323 };
    assign _5331 = _5330[11:0];
    assign _5349 = _1393[11:0];
    assign _5350 = _1418 ? _5349 : _1431;
    assign _5351 = _5325 ? _5331 : _5350;
    assign _5354 = _3645 ? _5353 : _5351;
    assign _211 = _5354;
    always @(posedge _339) begin
        if (_337)
            _1431 <= _1352;
        else
            _1431 <= _211;
    end
    assign _1432 = { gnd,
                     _1431 };
    assign _1438 = _1432 < _1437;
    assign _1439 = _1428 & _1438;
    assign _5360 = _5343 ? _1129 : _5358;
    assign _5361 = _3650 ? _5360 : _5358;
    assign _5356 = _1418 ? _3535 : _1428;
    assign _5358 = _5325 ? _1129 : _5356;
    assign _5362 = _3645 ? _5361 : _5358;
    assign _212 = _5362;
    always @(posedge _339) begin
        if (_337)
            _1428 <= _1129;
        else
            _1428 <= _212;
    end
    assign _5366 = _1445 ? _1428 : _5365;
    assign _213 = _5366;
    always @(posedge _339) begin
        if (_337)
            _5365 <= _1129;
        else
            _5365 <= _213;
    end
    assign _5367 = ~ _5365;
    assign _5368 = f_pkt_gh & _5367;
    assign _214 = _5368;
    always @(posedge _339) begin
        if (_337)
            _2706 <= _1129;
        else
            _2706 <= _214;
    end
    assign _5369 = _2376 | _2706;
    assign _215 = _5369;
    assign _1440 = _215 | _1439;
    assign _1441 = _1425 & _1440;
    assign _1442 = ~ _1441;
    assign _5373 = _1299 ? _1129 : _5371;
    assign _5374 = _3650 ? _5373 : _5371;
    assign _5371 = _5325 ? _3535 : _5341;
    assign _5375 = _3645 ? _5374 : _5371;
    assign _216 = _5375;
    always @(posedge _339) begin
        if (_337)
            _5341 <= _1129;
        else
            _5341 <= _216;
    end
    assign _5342 = ~ _5341;
    assign _5337 = _1307 == _3306;
    assign _5335 = _1299 & _1304;
    assign _5338 = _5335 & _5337;
    assign _5343 = _5338 & _5342;
    assign _5382 = _5343 ? _3535 : _5380;
    assign _5383 = _3650 ? _5382 : _5380;
    assign _1417 = _1307 == _3306;
    assign _1418 = _1306 & _1417;
    assign _5378 = _1418 ? _3535 : _1129;
    assign _5324 = _1307 == _3306;
    assign _5320 = _1297 == _1337;
    assign _5321 = _1294 & _5320;
    assign _5322 = _5321 & _1304;
    assign _5325 = _5322 & _5324;
    assign _5380 = _5325 ? _3535 : _5378;
    assign _5384 = _3645 ? _5383 : _5380;
    assign _217 = _5384;
    always @(posedge _339) begin
        if (_337)
            _1425 <= _1129;
        else
            _1425 <= _217;
    end
    assign _1443 = _1425 & _1442;
    assign _1445 = _1443 & _1444;
    assign _5395 = _1445 ? _3535 : _5393;
    assign _5397 = f_spec_we ? _1129 : _5395;
    assign _218 = _5397;
    always @(posedge _339) begin
        if (_337)
            _2376 <= _1129;
        else
            _2376 <= _218;
    end
    assign _2371 = f_pkt_tx_req1 | _2364;
    assign _2372 = ~ _2371;
    assign _2368 = f_pkt_tx_req0 | _2338;
    assign _2369 = ~ _2368;
    assign _2370 = _2317 & _2369;
    assign _2373 = _2370 & _2372;
    assign f_pkt_gh = _2373 & _2376;
    assign _5537 = f_pkt_gh & _5365;
    assign _5535 = f_pkt_g1 & _2364;
    assign _5529 = f_pkt_wr0 ? _1129 : f_pkt_wv0;
    assign _2363 = _1714 & _1455;
    assign _2364 = _2363 & f_pkt_wv1;
    assign _1810 = f_pkt_addr1 < _1437;
    assign _1811 = ~ _1810;
    assign _1805 = { gnd,
                     _1789 };
    assign _5405 = _275[1:1];
    assign _5406 = ~ _5405;
    assign _5401 = _1393[4:0];
    assign _5403 = _5401 == _2898;
    assign _5398 = _1393[5:5];
    assign _5400 = _5398 == _3535;
    assign _5404 = _5400 & _5403;
    assign _5407 = _5404 & _5406;
    assign _5408 = _5407 ? _1323 : _1801;
    assign _5409 = _3742 ? _5408 : _1801;
    assign _219 = _5409;
    always @(posedge _339) begin
        if (_337)
            _1801 <= _1345;
        else
            _1801 <= _219;
    end
    assign _5417 = _275[1:1];
    assign _5418 = ~ _5417;
    assign _5413 = _1393[4:0];
    assign _5415 = _5413 == _2904;
    assign _5410 = _1393[5:5];
    assign _5412 = _5410 == _3535;
    assign _5416 = _5412 & _5415;
    assign _5419 = _5416 & _5418;
    assign _5420 = _5419 ? _1323 : _1798;
    assign _5421 = _3742 ? _5420 : _1798;
    assign _220 = _5421;
    always @(posedge _339) begin
        if (_337)
            _1798 <= _1345;
        else
            _1798 <= _220;
    end
    assign _1802 = { _1798,
                     _1801 };
    assign _1803 = _1802[11:0];
    assign _1804 = { gnd,
                     _1803 };
    assign f_pkt_addr1 = _1804 + _1805;
    assign _1807 = f_pkt_addr1[12:12];
    assign _1808 = ~ _1807;
    assign _5429 = _275[1:1];
    assign _5430 = ~ _5429;
    assign _5425 = _1393[4:0];
    assign _5427 = _5425 == _2910;
    assign _5422 = _1393[5:5];
    assign _5424 = _5422 == _3535;
    assign _5428 = _5424 & _5427;
    assign _5431 = _5428 & _5430;
    assign _5432 = _5431 ? _1323 : _1792;
    assign _5433 = _3742 ? _5432 : _1792;
    assign _221 = _5433;
    always @(posedge _339) begin
        if (_337)
            _1792 <= _1345;
        else
            _1792 <= _221;
    end
    assign _1793 = { _1713,
                     _1792 };
    assign _1794 = _1793[11:0];
    assign _5447 = _1789 + _5344;
    assign _5444 = _1789 + _5344;
    assign _5442 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5445 = _5442 ? _5444 : _1789;
    assign _1783 = _1781 == _1336;
    assign f_pkt_wr1 = f_rmw_go & _1783;
    assign _5435 = f_pkt_wr1 ? _1129 : f_pkt_wv1;
    assign _5437 = f_pkt_acc1 ? _3535 : _5435;
    assign _5439 = f_spec_we ? _1129 : _5437;
    assign _222 = _5439;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wv1 <= _1129;
        else
            f_pkt_wv1 <= _222;
    end
    assign _1762 = ~ f_pkt_wv1;
    assign _1785 = _1762 | f_pkt_wr1;
    assign _1757 = _1714 & _1455;
    assign _1751 = ~ _1707;
    assign _1745 = g_bitpos_0 + _3270;
    assign _1740 = ~ _1665;
    assign g_tx_bit_0 = _1730 & _1738;
    assign _1741 = g_tx_bit_0 & _1740;
    assign _1742 = _1741 & g_data_left_0;
    assign _1743 = _1701 | _1742;
    assign _1746 = _1743 ? _1745 : g_bitpos_0;
    assign _1748 = _1746 == _1137;
    assign _1749 = ~ _1748;
    assign _1710 = _1709 & _1455;
    assign _1750 = _1710 & _1749;
    assign _1752 = _1750 & _1751;
    always @(posedge _339) begin
        if (_337)
            _1755 <= _1129;
        else
            _1755 <= _1752;
    end
    assign _1706 = g_bitpos_0 == _3306;
    assign _1707 = _1701 & _1706;
    assign _1756 = _1707 | _1755;
    assign f_pkt_push1 = _1756 & _1757;
    assign _1786 = f_pkt_push1 & _1785;
    assign f_pkt_acc1 = _1786 & _1812;
    assign _5448 = f_pkt_acc1 ? _5447 : _5445;
    assign _5450 = _5441 ? _1352 : _5448;
    assign _223 = _5450;
    always @(posedge _339) begin
        if (_337)
            _1789 <= _1352;
        else
            _1789 <= _223;
    end
    assign _1795 = _1789 < _1794;
    assign _1809 = _1795 & _1808;
    assign _1812 = _1809 & _1811;
    assign _5457 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5459 = _5441 ? _1129 : _5457;
    assign _5461 = _5456 ? _1129 : _5459;
    assign _224 = _5461;
    always @(posedge _339) begin
        if (_337)
            _2359 <= _1129;
        else
            _2359 <= _224;
    end
    assign _2360 = ~ _2359;
    assign _2355 = ~ _2354;
    assign _5463 = _5441 ? _3535 : _2348;
    assign _5465 = _5456 ? _1129 : _5463;
    assign _225 = _5465;
    always @(posedge _339) begin
        if (_337)
            _2348 <= _1129;
        else
            _2348 <= _225;
    end
    assign _2344 = ~ _1455;
    assign _2345 = _1714 & _2344;
    assign _2349 = _2345 & _2348;
    assign _2351 = _2349 & _2350;
    assign _2356 = _2351 & _2355;
    assign _2361 = _2356 & _2360;
    assign f_pkt_tx_req1 = _2361 & _1812;
    assign _2365 = f_pkt_tx_req1 | _2364;
    assign _2184 = f_pkt_addr0 < _1437;
    assign _2185 = ~ _2184;
    assign _2179 = { gnd,
                     _2163 };
    assign _5473 = _275[0:0];
    assign _5474 = ~ _5473;
    assign _5469 = _1393[4:0];
    assign _5471 = _5469 == _2898;
    assign _5466 = _1393[5:5];
    assign _5468 = _5466 == _1129;
    assign _5472 = _5468 & _5471;
    assign _5475 = _5472 & _5474;
    assign _5476 = _5475 ? _1323 : _2175;
    assign _5477 = _3742 ? _5476 : _2175;
    assign _226 = _5477;
    always @(posedge _339) begin
        if (_337)
            _2175 <= _1345;
        else
            _2175 <= _226;
    end
    assign _5485 = _275[0:0];
    assign _5486 = ~ _5485;
    assign _5481 = _1393[4:0];
    assign _5483 = _5481 == _2904;
    assign _5478 = _1393[5:5];
    assign _5480 = _5478 == _1129;
    assign _5484 = _5480 & _5483;
    assign _5487 = _5484 & _5486;
    assign _5488 = _5487 ? _1323 : _2172;
    assign _5489 = _3742 ? _5488 : _2172;
    assign _227 = _5489;
    always @(posedge _339) begin
        if (_337)
            _2172 <= _1345;
        else
            _2172 <= _227;
    end
    assign _2176 = { _2172,
                     _2175 };
    assign _2177 = _2176[11:0];
    assign _2178 = { gnd,
                     _2177 };
    assign f_pkt_addr0 = _2178 + _2179;
    assign _2181 = f_pkt_addr0[12:12];
    assign _2182 = ~ _2181;
    assign _5497 = _275[0:0];
    assign _5498 = ~ _5497;
    assign _5493 = _1393[4:0];
    assign _5495 = _5493 == _2910;
    assign _5490 = _1393[5:5];
    assign _5492 = _5490 == _1129;
    assign _5496 = _5492 & _5495;
    assign _5499 = _5496 & _5498;
    assign _5500 = _5499 ? _1323 : _2166;
    assign _5501 = _3742 ? _5500 : _2166;
    assign _228 = _5501;
    always @(posedge _339) begin
        if (_337)
            _2166 <= _1345;
        else
            _2166 <= _228;
    end
    assign _2167 = { _2106,
                     _2166 };
    assign _2168 = _2167[11:0];
    assign _5509 = _2163 + _5344;
    assign _5506 = _2163 + _5344;
    assign _5504 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5507 = _5504 ? _5506 : _2163;
    assign _5510 = f_pkt_acc0 ? _5509 : _5507;
    assign _5512 = _5503 ? _1352 : _5510;
    assign _229 = _5512;
    always @(posedge _339) begin
        if (_337)
            _2163 <= _1352;
        else
            _2163 <= _229;
    end
    assign _2169 = _2163 < _2168;
    assign _2183 = _2169 & _2182;
    assign _2186 = _2183 & _2185;
    assign _2334 = ~ _2333;
    assign _2329 = ~ _2328;
    assign _2324 = _1878 | _1847;
    assign _5520 = _5503 ? _3535 : _2322;
    assign _5522 = _5518 ? _1129 : _5520;
    assign _230 = _5522;
    always @(posedge _339) begin
        if (_337)
            _2322 <= _1129;
        else
            _2322 <= _230;
    end
    assign _2318 = ~ _1851;
    assign _2319 = _2107 & _2318;
    assign _2323 = _2319 & _2322;
    assign _2325 = _2323 & _2324;
    assign _2330 = _2325 & _2329;
    assign _2335 = _2330 & _2334;
    assign f_pkt_tx_req0 = _2335 & _2186;
    assign _2341 = f_pkt_tx_req0 | _2338;
    assign _2342 = ~ _2341;
    assign _2343 = _2317 & _2342;
    assign f_pkt_g1 = _2343 & _2365;
    assign _5525 = f_pkt_g1 ? _1336 : _1337;
    assign _5527 = f_pkt_g0 ? _2432 : _5525;
    assign _231 = _5527;
    always @(posedge _339) begin
        if (_337)
            _1781 <= _2432;
        else
            _1781 <= _231;
    end
    assign _2157 = _1781 == _2432;
    assign _1777 = ~ _1776;
    assign f_rmw_go = _1765 & _1777;
    assign f_pkt_wr0 = f_rmw_go & _2157;
    assign _2155 = ~ f_pkt_wv0;
    assign _2159 = _2155 | f_pkt_wr0;
    assign _2150 = _2107 & _1851;
    assign f_pkt_push0 = _2149 & _2150;
    assign _2160 = f_pkt_push0 & _2159;
    assign f_pkt_acc0 = _2160 & _2186;
    assign _5531 = f_pkt_acc0 ? _3535 : _5529;
    assign _5533 = f_spec_we ? _1129 : _5531;
    assign _232 = _5533;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wv0 <= _1129;
        else
            f_pkt_wv0 <= _232;
    end
    assign _2337 = _2107 & _1851;
    assign _2338 = _2337 & f_pkt_wv0;
    assign _5534 = f_pkt_g0 & _2338;
    assign _5536 = _5534 | _5535;
    assign _5538 = _5536 | _5537;
    assign _5540 = f_spec_we ? _1129 : _5538;
    assign _233 = _5540;
    always @(posedge _339) begin
        if (_337)
            _1765 <= _1129;
        else
            _1765 <= _233;
    end
    assign _2316 = ~ _1765;
    assign _1767 = f_beat < _3288;
    assign f_fetch_rd = f_in_fetch & _1767;
    assign _1769 = f_fetch_rd | f_sweeping;
    assign _1776 = _1769 | f_store_we;
    assign _2315 = ~ _1776;
    assign _2317 = _2315 & _2316;
    assign f_pkt_g0 = _2317 & _2339;
    assign _5541 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5543 = _5503 ? _1129 : _5541;
    assign _5545 = _5518 ? _1129 : _5543;
    assign _234 = _5545;
    always @(posedge _339) begin
        if (_337)
            _2333 <= _1129;
        else
            _2333 <= _234;
    end
    assign _5550 = _2333 ? _3535 : _2328;
    assign _5546 = ~ _1851;
    assign _5547 = _2107 & _5546;
    assign _5548 = _5547 & _3509;
    assign _5552 = _5548 ? _1129 : _5550;
    assign _5503 = _277 == _3270;
    assign _5554 = _5503 ? _1129 : _5552;
    assign _5516 = _277 == _3288;
    assign _5514 = _277 == _3276;
    assign _5517 = _5514 | _5516;
    assign _5518 = _5517 | _2427;
    assign _5556 = _5518 ? _1129 : _5554;
    assign _235 = _5556;
    always @(posedge _339) begin
        if (_337)
            _2328 <= _1129;
        else
            _2328 <= _235;
    end
    assign _5558 = _2328 | _5557;
    assign _236 = _5558;
    assign _2108 = ~ _1851;
    assign _5566 = _275[0:0];
    assign _5567 = ~ _5566;
    assign _5562 = _1393[4:0];
    assign _5564 = _5562 == _2916;
    assign _5559 = _1393[5:5];
    assign _5561 = _5559 == _1129;
    assign _5565 = _5561 & _5564;
    assign _5568 = _5565 & _5567;
    assign _5569 = _5568 ? _1323 : _2106;
    assign _5570 = _3742 ? _5569 : _2106;
    assign _237 = _5570;
    always @(posedge _339) begin
        if (_337)
            _2106 <= _1345;
        else
            _2106 <= _237;
    end
    assign _2107 = _2106[7:7];
    assign _2109 = _2107 & _2108;
    assign _1878 = g_mode_0 == _1336;
    assign _2110 = _1878 & _2109;
    assign _2111 = _2110 & _236;
    assign _2112 = _1847 | _2111;
    assign _2114 = _2112 & _2113;
    assign _2123 = _2114 & _2122;
    assign _3503 = _2123 & _3502;
    assign _3509 = _3503 & _3508;
    assign _3513 = _3509 & _3512;
    assign _3530 = _3513 | _3529;
    assign _3495 = _3491 == _1337;
    assign _3493 = _3491 == _1336;
    assign _3496 = _3493 | _3495;
    assign _5571 = _2431 & _3496;
    assign _5572 = _5571 | _3530;
    assign _238 = _5572;
    assign _5574 = _238 & _5573;
    assign _5577 = _5574 ? _5576 : _4240;
    assign _239 = _5577;
    always @(posedge _339) begin
        if (_337)
            _4240 <= _2754;
        else
            _4240 <= _239;
    end
    always @* begin
        case (_4240)
        0:
            _4445 <= _4258;
        1:
            _4445 <= _4264;
        2:
            _4445 <= _4270;
        3:
            _4445 <= _4276;
        4:
            _4445 <= _4282;
        5:
            _4445 <= _4288;
        6:
            _4445 <= _4294;
        7:
            _4445 <= _4300;
        8:
            _4445 <= _4306;
        9:
            _4445 <= _4312;
        10:
            _4445 <= _4318;
        11:
            _4445 <= _4324;
        12:
            _4445 <= _4330;
        13:
            _4445 <= _4336;
        14:
            _4445 <= _4342;
        15:
            _4445 <= _4348;
        16:
            _4445 <= _4354;
        17:
            _4445 <= _4360;
        18:
            _4445 <= _4366;
        19:
            _4445 <= _4372;
        20:
            _4445 <= _4378;
        21:
            _4445 <= _4384;
        22:
            _4445 <= _4390;
        23:
            _4445 <= _4396;
        24:
            _4445 <= _4402;
        25:
            _4445 <= _4408;
        26:
            _4445 <= _4414;
        27:
            _4445 <= _4420;
        28:
            _4445 <= _4426;
        29:
            _4445 <= _4432;
        30:
            _4445 <= _4438;
        default:
            _4445 <= _4444;
        endcase
    end
    assign _4500 = ~ _1455;
    assign _4501 = _1714 & _4500;
    assign _4502 = _4501 ? _156 : _4445;
    assign _240 = _2354;
    assign _3522 = ~ _240;
    assign _3520 = ~ _1455;
    assign _3521 = _1714 & _3520;
    assign _3523 = _3521 ? _3522 : _658;
    assign _4504 = _3523 ? _1343 : _4502;
    assign _1841 = g_byte_0[7:1];
    assign _1842 = { _1839,
                     _1841 };
    assign _1821 = g_byte_0[6:0];
    assign _1840 = { _1821,
                     _1839 };
    assign _1843 = _1820 ? _1842 : _1840;
    assign _5582 = _1701 ? _1843 : _5581;
    assign _5583 = _1688 ? _5582 : _5581;
    assign _5584 = _1666 ? _5583 : _5581;
    assign _5585 = _3632 ? _5581 : _5584;
    assign _5578 = g_data_left_0 ? _4505 : g_byte_0;
    assign _5579 = _1665 ? g_byte_0 : _5578;
    assign _5580 = _1738 ? _5579 : g_byte_0;
    assign _5581 = _1730 ? _5580 : g_byte_0;
    assign _5586 = _1652 ? _5585 : _5581;
    assign _241 = _5586;
    always @(posedge _339) begin
        if (_337)
            g_byte_0 <= _1345;
        else
            g_byte_0 <= _241;
    end
    assign _4505 = _3518 ? _4504 : g_byte_0;
    assign _4506 = _4505[0:0];
    assign _4514 = { _4506,
                     _4507,
                     _4508,
                     _4509,
                     _4510,
                     _4511,
                     _4512,
                     _4513 };
    assign _1820 = _1454[5:5];
    assign _4515 = _1820 ? _4505 : _4514;
    assign _4516 = _4515[0:0];
    assign _5594 = g_bitpos_0 + _3270;
    assign _1697 = _1696[5:0];
    assign _1693 = g_cnt_0[5:0];
    assign _1698 = _1693 < _1697;
    assign _1699 = ~ _1698;
    assign _1689 = g_cnt_0[15:6];
    assign _1691 = _1689 == _1141;
    assign _1692 = ~ _1691;
    assign _1700 = _1692 | _1699;
    assign _1701 = _1688 & _1700;
    assign _5595 = _1701 ? _5594 : _5592;
    assign _5596 = _1688 ? _5595 : _5592;
    assign _5597 = _1666 ? _5596 : _5592;
    assign _5598 = _3632 ? _5592 : _5597;
    assign _5588 = g_bitpos_0 + _3270;
    assign _5589 = g_data_left_0 ? _5588 : g_bitpos_0;
    assign _5590 = _1665 ? g_bitpos_0 : _5589;
    assign _5591 = _1738 ? _5590 : g_bitpos_0;
    assign _5592 = _1730 ? _5591 : g_bitpos_0;
    assign _5599 = _1652 ? _5598 : _5592;
    assign _5601 = _3602 ? _1137 : _5599;
    assign _242 = _5601;
    always @(posedge _339) begin
        if (_337)
            g_bitpos_0 <= _1137;
        else
            g_bitpos_0 <= _242;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4524 <= _4516;
        1:
            _4524 <= _4517;
        2:
            _4524 <= _4518;
        3:
            _4524 <= _4519;
        4:
            _4524 <= _4520;
        5:
            _4524 <= _4521;
        6:
            _4524 <= _4522;
        default:
            _4524 <= _4523;
        endcase
    end
    assign _4013 = _1454[7:7];
    assign _5612 = _275[1:1];
    assign _5613 = ~ _5612;
    assign _5608 = _1393[4:0];
    assign _5610 = _5608 == _2826;
    assign _5605 = _1393[5:5];
    assign _5607 = _5605 == _3535;
    assign _5611 = _5607 & _5610;
    assign _5614 = _5611 & _5613;
    assign _5615 = _5614 ? _1323 : _5604;
    assign _5616 = _3742 ? _5615 : _5604;
    assign _243 = _5616;
    always @(posedge _339) begin
        if (_337)
            _5604 <= _1345;
        else
            _5604 <= _243;
    end
    assign _5627 = _275[1:1];
    assign _5628 = ~ _5627;
    assign _5623 = _1393[4:0];
    assign _5625 = _5623 == _2832;
    assign _5620 = _1393[5:5];
    assign _5622 = _5620 == _3535;
    assign _5626 = _5622 & _5625;
    assign _5629 = _5626 & _5628;
    assign _5630 = _5629 ? _1323 : _5619;
    assign _5631 = _3742 ? _5630 : _5619;
    assign _244 = _5631;
    always @(posedge _339) begin
        if (_337)
            _5619 <= _1345;
        else
            _5619 <= _244;
    end
    assign _5642 = _275[1:1];
    assign _5643 = ~ _5642;
    assign _5638 = _1393[4:0];
    assign _5640 = _5638 == _2838;
    assign _5635 = _1393[5:5];
    assign _5637 = _5635 == _3535;
    assign _5641 = _5637 & _5640;
    assign _5644 = _5641 & _5643;
    assign _5645 = _5644 ? _1323 : _5634;
    assign _5646 = _3742 ? _5645 : _5634;
    assign _245 = _5646;
    always @(posedge _339) begin
        if (_337)
            _5634 <= _1345;
        else
            _5634 <= _245;
    end
    assign _5657 = _275[1:1];
    assign _5658 = ~ _5657;
    assign _5653 = _1393[4:0];
    assign _5655 = _5653 == _2844;
    assign _5650 = _1393[5:5];
    assign _5652 = _5650 == _3535;
    assign _5656 = _5652 & _5655;
    assign _5659 = _5656 & _5658;
    assign _5660 = _5659 ? _1323 : _5649;
    assign _5661 = _3742 ? _5660 : _5649;
    assign _246 = _5661;
    always @(posedge _339) begin
        if (_337)
            _5649 <= _1345;
        else
            _5649 <= _246;
    end
    assign _5822 = { _5649,
                     _5634,
                     _5619,
                     _5604 };
    assign _5815 = g_crc_0[30:0];
    assign _5817 = { _5815,
                     _1129 };
    assign _5808 = g_crc_0[31:31];
    assign _5809 = _1839 ^ _5808;
    assign _5811 = _5809 ? _5788 : _1312;
    assign _5805 = g_crc_0[30:0];
    assign _5807 = { _5805,
                     _1129 };
    assign _5812 = _5807 ^ _5811;
    assign _5669 = _275[1:1];
    assign _5670 = ~ _5669;
    assign _5665 = _1393[4:0];
    assign _5667 = _5665 == _2886;
    assign _5662 = _1393[5:5];
    assign _5664 = _5662 == _3535;
    assign _5668 = _5664 & _5667;
    assign _5671 = _5668 & _5670;
    assign _5672 = _5671 ? _1323 : _4687;
    assign _5673 = _3742 ? _5672 : _4687;
    assign _247 = _5673;
    always @(posedge _339) begin
        if (_337)
            _4687 <= _1345;
        else
            _4687 <= _247;
    end
    assign _4688 = _4687[5:0];
    assign _5801 = g_cnt_0[5:0];
    assign _5802 = _5801 < _4688;
    assign _5803 = ~ _5802;
    assign _5796 = g_cnt_0[15:6];
    assign _5798 = _5796 == _1141;
    assign _5799 = ~ _5798;
    assign _5681 = _275[1:1];
    assign _5682 = ~ _5681;
    assign _5677 = _1393[4:0];
    assign _5679 = _5677 == _2796;
    assign _5674 = _1393[5:5];
    assign _5676 = _5674 == _3535;
    assign _5680 = _5676 & _5679;
    assign _5683 = _5680 & _5682;
    assign _5684 = _5683 ? _1323 : _1696;
    assign _5685 = _3742 ? _5684 : _1696;
    assign _248 = _5685;
    always @(posedge _339) begin
        if (_337)
            _1696 <= _1345;
        else
            _1696 <= _248;
    end
    assign _3919 = _1696[6:6];
    assign _5795 = ~ _3919;
    assign _5800 = _5795 | _5799;
    assign _5804 = _5800 | _5803;
    assign _5813 = _5804 ? _5812 : _5794;
    assign _1667 = _1652 & _1666;
    assign _1688 = _1667 & g_data_left_0;
    assign _5814 = _1688 ? _5813 : _5794;
    assign _5696 = _275[1:1];
    assign _5697 = ~ _5696;
    assign _5692 = _1393[4:0];
    assign _5694 = _5692 == _2790;
    assign _5689 = _1393[5:5];
    assign _5691 = _5689 == _3535;
    assign _5695 = _5691 & _5694;
    assign _5698 = _5695 & _5697;
    assign _5699 = _5698 ? _1323 : _5688;
    assign _5700 = _3742 ? _5699 : _5688;
    assign _249 = _5700;
    always @(posedge _339) begin
        if (_337)
            _5688 <= _1345;
        else
            _5688 <= _249;
    end
    assign _5715 = _5688[5:0];
    assign _5710 = g_left_0 - _4032;
    assign _5711 = _4008 ? _5710 : _5708;
    assign _5712 = _1666 ? _5711 : _5708;
    assign _5713 = _3632 ? _5708 : _5712;
    assign _5704 = g_left_0 - _4032;
    assign _5705 = g_data_left_0 ? g_left_0 : _5704;
    assign _5706 = _1665 ? g_left_0 : _5705;
    assign _5707 = _1738 ? _5706 : g_left_0;
    assign _5708 = _1730 ? _5707 : g_left_0;
    assign _5714 = _1652 ? _5713 : _5708;
    assign _5716 = _5702 ? _5715 : _5714;
    assign _5718 = _3602 ? _2676 : _5716;
    assign _250 = _5718;
    always @(posedge _339) begin
        if (_337)
            g_left_0 <= _2676;
        else
            g_left_0 <= _250;
    end
    assign _1736 = g_left_0 == _2676;
    assign _1737 = ~ _1736;
    assign _4006 = ~ g_data_left_0;
    assign _4005 = _1652 & _1666;
    assign _4007 = _4005 & _4006;
    assign _4008 = _4007 & _1737;
    assign _5818 = _4008 ? _5817 : _5814;
    assign _1666 = ~ _1665;
    assign _5819 = _1666 ? _5818 : _5794;
    assign _5820 = _3632 ? _5794 : _5819;
    assign _5729 = _275[1:1];
    assign _5730 = ~ _5729;
    assign _5725 = _1393[4:0];
    assign _5727 = _5725 == _2802;
    assign _5722 = _1393[5:5];
    assign _5724 = _5722 == _3535;
    assign _5728 = _5724 & _5727;
    assign _5731 = _5728 & _5730;
    assign _5732 = _5731 ? _1323 : _5721;
    assign _5733 = _3742 ? _5732 : _5721;
    assign _251 = _5733;
    always @(posedge _339) begin
        if (_337)
            _5721 <= _1345;
        else
            _5721 <= _251;
    end
    assign _5744 = _275[1:1];
    assign _5745 = ~ _5744;
    assign _5740 = _1393[4:0];
    assign _5742 = _5740 == _2808;
    assign _5737 = _1393[5:5];
    assign _5739 = _5737 == _3535;
    assign _5743 = _5739 & _5742;
    assign _5746 = _5743 & _5745;
    assign _5747 = _5746 ? _1323 : _5736;
    assign _5748 = _3742 ? _5747 : _5736;
    assign _252 = _5748;
    always @(posedge _339) begin
        if (_337)
            _5736 <= _1345;
        else
            _5736 <= _252;
    end
    assign _5759 = _275[1:1];
    assign _5760 = ~ _5759;
    assign _5755 = _1393[4:0];
    assign _5757 = _5755 == _2814;
    assign _5752 = _1393[5:5];
    assign _5754 = _5752 == _3535;
    assign _5758 = _5754 & _5757;
    assign _5761 = _5758 & _5760;
    assign _5762 = _5761 ? _1323 : _5751;
    assign _5763 = _3742 ? _5762 : _5751;
    assign _253 = _5763;
    always @(posedge _339) begin
        if (_337)
            _5751 <= _1345;
        else
            _5751 <= _253;
    end
    assign _5774 = _275[1:1];
    assign _5775 = ~ _5774;
    assign _5770 = _1393[4:0];
    assign _5772 = _5770 == _2820;
    assign _5767 = _1393[5:5];
    assign _5769 = _5767 == _3535;
    assign _5773 = _5769 & _5772;
    assign _5776 = _5773 & _5775;
    assign _5777 = _5776 ? _1323 : _5766;
    assign _5778 = _3742 ? _5777 : _5766;
    assign _254 = _5778;
    always @(posedge _339) begin
        if (_337)
            _5766 <= _1345;
        else
            _5766 <= _254;
    end
    assign _5788 = { _5766,
                     _5751,
                     _5736,
                     _5721 };
    assign _5785 = g_crc_0[31:31];
    assign _5786 = _4526 ^ _5785;
    assign _5789 = _5786 ? _5788 : _1312;
    assign _5782 = g_crc_0[30:0];
    assign _5784 = { _5782,
                     _1129 };
    assign _5790 = _5784 ^ _5789;
    assign _5779 = g_crc_0[30:0];
    assign _5781 = { _5779,
                     _1129 };
    assign _5791 = g_data_left_0 ? _5790 : _5781;
    assign _5792 = _1665 ? g_crc_0 : _5791;
    assign _5793 = _1738 ? _5792 : g_crc_0;
    assign _5794 = _1730 ? _5793 : g_crc_0;
    assign _5821 = _1652 ? _5820 : _5794;
    assign _5823 = _3602 ? _5822 : _5821;
    assign _5825 = _3371 ? _1312 : _5823;
    assign _255 = _5825;
    always @(posedge _339) begin
        if (_337)
            g_crc_0 <= _1312;
        else
            g_crc_0 <= _255;
    end
    assign _4012 = g_crc_0[31:31];
    assign _4014 = _4012 ^ _4013;
    assign _4525 = g_data_left_0 ? _4524 : _4014;
    assign _4526 = _1665 ? _3629 : _4525;
    assign _5826 = _1738 ? _4526 : g_last_0;
    assign _5827 = _1730 ? _5826 : g_last_0;
    assign _5829 = _1652 ? _5828 : _5827;
    assign _5831 = _3602 ? _3535 : _5829;
    assign _256 = _5831;
    always @(posedge _339) begin
        if (_337)
            g_last_0 <= vdd;
        else
            g_last_0 <= _256;
    end
    assign _3628 = ~ g_last_0;
    assign _3625 = _1656 == _1336;
    assign _3629 = _3625 ? _3628 : gnd;
    assign _5833 = _1483 == _1336;
    assign _5834 = _5833 ? _1473 : g_prev_0;
    assign _5835 = _1652 ? _5834 : g_prev_0;
    assign _5837 = _3602 ? _3535 : _5835;
    assign _257 = _5837;
    always @(posedge _339) begin
        if (_337)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _257;
    end
    assign _1838 = _1473 == g_prev_0;
    assign _5838 = _1579 ? _1473 : _1834;
    assign _5839 = _1652 ? _1834 : _5838;
    assign _258 = _5839;
    always @(posedge _339) begin
        if (_337)
            _1834 <= _1129;
        else
            _1834 <= _258;
    end
    assign _1830 = ~ _1579;
    assign _5841 = _1579 ? _3535 : _1828;
    assign _5843 = _1652 ? _1129 : _5841;
    assign _5845 = _3602 ? _1129 : _5843;
    assign _259 = _5845;
    always @(posedge _339) begin
        if (_337)
            _1828 <= _1129;
        else
            _1828 <= _259;
    end
    assign _1824 = ~ _1457;
    assign _1825 = _1485 & _1824;
    assign _1829 = _1825 & _1828;
    assign _1831 = _1829 & _1830;
    assign _1835 = _1831 ? _1834 : _1473;
    assign _1823 = _1483 == _1336;
    assign _1839 = _1823 ? _1838 : _1835;
    assign _3630 = _1839 == _3629;
    assign _3631 = ~ _3630;
    assign _3632 = _1665 & _3631;
    assign _5856 = _3632 ? _5851 : _5855;
    assign _5847 = g_cnt_0 + _6455;
    assign _5848 = g_data_left_0 ? _5847 : g_cnt_0;
    assign _5849 = _1665 ? g_cnt_0 : _5848;
    assign _5850 = _1738 ? _5849 : g_cnt_0;
    assign _5851 = _1730 ? _5850 : g_cnt_0;
    assign _5857 = _1652 ? _5856 : _5851;
    assign _5859 = _3602 ? _1236 : _5857;
    assign _260 = _5859;
    always @(posedge _339) begin
        if (_337)
            g_cnt_0 <= _1236;
        else
            g_cnt_0 <= _260;
    end
    assign g_data_left_0 = g_cnt_0 < _1686;
    assign _1731 = _1665 | g_data_left_0;
    assign _1738 = _1731 | _1737;
    assign _5876 = _1738 ? _5875 : g_run_0;
    assign _5877 = _1730 ? _5876 : g_run_0;
    assign _5895 = _1652 ? _5894 : _5877;
    assign _5897 = _3602 ? _1137 : _5895;
    assign _261 = _5897;
    always @(posedge _339) begin
        if (_337)
            g_run_0 <= _1137;
        else
            g_run_0 <= _261;
    end
    assign _1664 = g_run_0 == _1663;
    assign _5905 = _275[1:1];
    assign _5906 = ~ _5905;
    assign _5901 = _1393[4:0];
    assign _5903 = _5901 == _2784;
    assign _5898 = _1393[5:5];
    assign _5900 = _5898 == _3535;
    assign _5904 = _5900 & _5903;
    assign _5907 = _5904 & _5906;
    assign _5908 = _5907 ? _1323 : _1655;
    assign _5909 = _3742 ? _5908 : _1655;
    assign _262 = _5909;
    always @(posedge _339) begin
        if (_337)
            _1655 <= _1345;
        else
            _1655 <= _262;
    end
    assign _1656 = _1655[1:0];
    assign _1658 = _1656 == _2432;
    assign _1659 = ~ _1658;
    assign _1665 = _1659 & _1664;
    assign _3514 = ~ _1665;
    assign _3515 = _3514 & g_data_left_0;
    assign _3518 = _3515 & _3517;
    assign _1648 = ~ _1642;
    assign _1649 = _1645 & _1648;
    always @(posedge _339) begin
        if (_337)
            _1645 <= _1129;
        else
            _1645 <= _1642;
    end
    assign _1646 = ~ _1645;
    assign _1638 = _366[7:7];
    assign _1637 = _366[6:6];
    assign _1636 = _366[5:5];
    assign _1635 = _366[4:4];
    assign _1634 = _366[3:3];
    assign _1633 = _366[2:2];
    assign _1632 = _366[1:1];
    assign _1631 = _366[0:0];
    assign _1630 = _1460[2:0];
    always @* begin
        case (_1630)
        0:
            _1639 <= _1631;
        1:
            _1639 <= _1632;
        2:
            _1639 <= _1633;
        3:
            _1639 <= _1634;
        4:
            _1639 <= _1635;
        5:
            _1639 <= _1636;
        6:
            _1639 <= _1637;
        default:
            _1639 <= _1638;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1642 <= _1129;
        else
            _1642 <= _1639;
    end
    assign _1647 = _1642 & _1646;
    assign _1629 = _1454[2:2];
    assign _1650 = _1629 ? _1649 : _1647;
    assign _1726 = g_ph_0 == _1236;
    assign _1604 = _1579 & _1603;
    assign _1605 = _1604 & g_hoff_0;
    assign _1723 = ~ _1605;
    assign _1722 = ~ _1599;
    assign _1724 = _1722 & _1723;
    assign _1727 = _1724 & _1726;
    assign _1728 = _1488 ? vdd : _1727;
    assign _1729 = _1457 ? _1650 : _1728;
    assign _1720 = ~ _1455;
    assign _1719 = _1451 | _1718;
    assign _1721 = _1719 & _1720;
    assign _1730 = _1721 & _1729;
    assign _3519 = _1730 & _3518;
    assign _3525 = _3519 & _3524;
    assign _5910 = ~ _1455;
    assign _5911 = _1714 & _5910;
    assign _5912 = _5911 & _3525;
    assign _5916 = _5912 ? _1129 : _5914;
    assign _5441 = _277 == _3294;
    assign _5918 = _5441 ? _1129 : _5916;
    assign _5454 = _277 == _3288;
    assign _5452 = _277 == _3300;
    assign _5455 = _5452 | _5454;
    assign _5456 = _5455 | _2427;
    assign _5920 = _5456 ? _1129 : _5918;
    assign _263 = _5920;
    always @(posedge _339) begin
        if (_337)
            _2354 <= _1129;
        else
            _2354 <= _263;
    end
    assign _5922 = _2354 | _5921;
    assign _264 = _5922;
    assign _1715 = ~ _1455;
    assign _5930 = _275[1:1];
    assign _5931 = ~ _5930;
    assign _5926 = _1393[4:0];
    assign _5928 = _5926 == _2916;
    assign _5923 = _1393[5:5];
    assign _5925 = _5923 == _3535;
    assign _5929 = _5925 & _5928;
    assign _5932 = _5929 & _5931;
    assign _5933 = _5932 ? _1323 : _1713;
    assign _5934 = _3742 ? _5933 : _1713;
    assign _265 = _5934;
    always @(posedge _339) begin
        if (_337)
            _1713 <= _1345;
        else
            _1713 <= _265;
    end
    assign _1714 = _1713[7:7];
    assign _1716 = _1714 & _1715;
    assign _1717 = _1482 & _1716;
    assign _1718 = _1717 & _264;
    assign _4569 = _1482 & _1480;
    assign _4568 = _1451 | _689;
    assign _4570 = _4568 | _4569;
    assign _4571 = _4570 | _1718;
    assign _4573 = _4571 & _4572;
    assign _5945 = _4573 ? _5944 : g_ph_0;
    assign _5947 = _3602 ? _1236 : _5945;
    assign _266 = _5947;
    always @(posedge _339) begin
        if (_337)
            g_ph_0 <= _1236;
        else
            g_ph_0 <= _266;
    end
    assign _1600 = g_ph_0 < _1585;
    assign _1530 = _1522[7:7];
    assign _1529 = _1522[6:6];
    assign _1528 = _1522[5:5];
    assign _1527 = _1522[4:4];
    assign _1526 = _1522[3:3];
    assign _1525 = _1522[2:2];
    assign _1524 = _1522[1:1];
    assign _268 = pins_hn;
    always @(posedge _339) begin
        if (_337)
            _1522 <= _1345;
        else
            _1522 <= _268;
    end
    assign _1523 = _1522[0:0];
    always @* begin
        case (_1461)
        0:
            _1531 <= _1523;
        1:
            _1531 <= _1524;
        2:
            _1531 <= _1525;
        3:
            _1531 <= _1526;
        4:
            _1531 <= _1527;
        5:
            _1531 <= _1528;
        6:
            _1531 <= _1529;
        default:
            _1531 <= _1530;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1534 <= _1129;
        else
            _1534 <= _1531;
    end
    assign _1535 = _1534 == _1473;
    assign _1554 = ~ g_hoff_0;
    assign _1555 = _1554 & _1535;
    assign _1603 = _1555 ? _1602 : _1600;
    assign _1594 = _1559[17:0];
    assign _1592 = _1559[18:18];
    assign _1593 = ~ _1592;
    assign _1595 = { _1593,
                     _1594 };
    assign _1590 = _1587[17:0];
    assign _1581 = _1500[15:1];
    assign _1582 = { _1129,
                     _1581 };
    always @(posedge _339) begin
        if (_337)
            _1585 <= _1236;
        else
            _1585 <= _1582;
    end
    assign _1587 = { gnd,
                     _1585,
                     _1336 };
    assign _1588 = _1587[18:18];
    assign _1589 = ~ _1588;
    assign _1591 = { _1589,
                     _1590 };
    assign _1596 = _1591 < _1595;
    assign _5948 = _1596 | _1603;
    assign _5949 = _1579 & _5948;
    assign _5954 = _5949 ? _5953 : _5952;
    assign _5956 = _3602 ? _1129 : _5954;
    assign _269 = _5956;
    always @(posedge _339) begin
        if (_337)
            g_hoff_0 <= _1129;
        else
            g_hoff_0 <= _269;
    end
    assign _1537 = g_hoff_0 & _1536;
    assign _1553 = _1537 ? _1552 : _1551;
    assign _1559 = { _1553,
                     _1558,
                     vdd };
    assign _1560 = _1559[18:18];
    assign _1561 = ~ _1560;
    assign _1563 = { _1561,
                     _1562 };
    assign _1515 = _1512[17:0];
    assign _1508 = { _1137,
                     _1500 };
    assign _5964 = _275[1:1];
    assign _5965 = ~ _5964;
    assign _5960 = _1393[4:0];
    assign _5962 = _5960 == _2754;
    assign _5957 = _1393[5:5];
    assign _5959 = _5957 == _3535;
    assign _5963 = _5959 & _5962;
    assign _5966 = _5963 & _5965;
    assign _5967 = _5966 ? _1323 : _1499;
    assign _5968 = _3742 ? _5967 : _1499;
    assign _270 = _5968;
    always @(posedge _339) begin
        if (_337)
            _1499 <= _1345;
        else
            _1499 <= _270;
    end
    assign _5976 = _275[1:1];
    assign _5977 = ~ _5976;
    assign _5972 = _1393[4:0];
    assign _5974 = _5972 == _2760;
    assign _5969 = _1393[5:5];
    assign _5971 = _5969 == _3535;
    assign _5975 = _5971 & _5974;
    assign _5978 = _5975 & _5977;
    assign _5979 = _5978 ? _1323 : _1496;
    assign _5980 = _3742 ? _5979 : _1496;
    assign _271 = _5980;
    always @(posedge _339) begin
        if (_337)
            _1496 <= _1345;
        else
            _1496 <= _271;
    end
    assign _1500 = { _1496,
                     _1499 };
    assign _1501 = _1500[15:1];
    assign _1502 = { _1129,
                     _1501 };
    assign _1503 = { _1137,
                     _1502 };
    assign _1504 = _1503[16:0];
    assign _1506 = { _1504,
                     _2432 };
    assign _1509 = _1506 - _1508;
    always @(posedge _339) begin
        if (_337)
            _1512 <= _1571;
        else
            _1512 <= _1509;
    end
    assign _1513 = _1512[18:18];
    assign _1514 = ~ _1513;
    assign _1516 = { _1514,
                     _1515 };
    assign _1564 = _1516 < _1563;
    assign _1578 = _1564 & _1577;
    assign _689 = g_mode == _1395;
    assign _1490 = _1451 | _689;
    assign _1489 = _1480 & _1485;
    assign _1491 = _1489 & _1490;
    assign _1579 = _1491 & _1578;
    assign _1597 = _1579 & _1596;
    assign _1599 = _1597 & _1598;
    assign _1625 = _1599 ? _1624 : _1623;
    assign _1483 = _1454[4:3];
    assign _1485 = _1483 == _1337;
    assign _1486 = ~ _1485;
    assign _1487 = _1482 | _1486;
    assign _1479 = ~ _1457;
    always @(posedge _339) begin
        if (_337)
            _1476 <= _1129;
        else
            _1476 <= _1473;
    end
    assign _1469 = _366[7:7];
    assign _1468 = _366[6:6];
    assign _1467 = _366[5:5];
    assign _1466 = _366[4:4];
    assign _1465 = _366[3:3];
    assign _1464 = _366[2:2];
    assign _1463 = _366[1:1];
    assign _1462 = _366[0:0];
    assign _5988 = _275[1:1];
    assign _5989 = ~ _5988;
    assign _5984 = _1393[4:0];
    assign _5986 = _5984 == _2778;
    assign _5981 = _1393[5:5];
    assign _5983 = _5981 == _3535;
    assign _5987 = _5983 & _5986;
    assign _5990 = _5987 & _5989;
    assign _5991 = _5990 ? _1323 : _1460;
    assign _5992 = _3742 ? _5991 : _1460;
    assign _272 = _5992;
    always @(posedge _339) begin
        if (_337)
            _1460 <= _1345;
        else
            _1460 <= _272;
    end
    assign _1461 = _1460[5:3];
    always @* begin
        case (_1461)
        0:
            _1470 <= _1462;
        1:
            _1470 <= _1463;
        2:
            _1470 <= _1464;
        3:
            _1470 <= _1465;
        4:
            _1470 <= _1466;
        5:
            _1470 <= _1467;
        6:
            _1470 <= _1468;
        default:
            _1470 <= _1469;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1473 <= _1129;
        else
            _1473 <= _1470;
    end
    assign _1477 = _1473 ^ _1476;
    assign _1478 = _1455 & _1477;
    assign _1480 = _1478 & _1479;
    assign _1488 = _1480 & _1487;
    assign _1628 = _1488 ? _1627 : _1625;
    assign _1457 = _1454[1:1];
    assign _1651 = _1457 ? _1650 : _1628;
    assign _6000 = _275[1:1];
    assign _6001 = ~ _6000;
    assign _5996 = _1393[4:0];
    assign _5998 = _5996 == _2772;
    assign _5993 = _1393[5:5];
    assign _5995 = _5993 == _3535;
    assign _5999 = _5995 & _5998;
    assign _6002 = _5999 & _6001;
    assign _6003 = _6002 ? _1323 : _1454;
    assign _6004 = _3742 ? _6003 : _1454;
    assign _273 = _6004;
    always @(posedge _339) begin
        if (_337)
            _1454 <= _1345;
        else
            _1454 <= _273;
    end
    assign _1455 = _1454[0:0];
    assign _1451 = g_mode == _1337;
    assign _1456 = _1451 & _1455;
    assign _1652 = _1456 & _1651;
    assign _6066 = _1652 ? _6065 : _6014;
    assign _1709 = _277 == _3300;
    assign _6068 = _1709 ? _2432 : _6066;
    assign _5702 = _277 == _3306;
    assign _6075 = _5702 ? _6074 : _6068;
    assign _3602 = _277 == _3294;
    assign _6082 = _3602 ? _6081 : _6075;
    assign _3370 = _277 == _3288;
    assign _3371 = _3370 | _2427;
    assign _6084 = _3371 ? _2432 : _6082;
    assign _274 = _6084;
    always @(posedge _339) begin
        if (_337)
            g_mode <= _2432;
        else
            g_mode <= _274;
    end
    assign _1482 = g_mode == _1336;
    assign _2350 = _1482 | _1451;
    assign _6085 = { _2350,
                     _2324 };
    assign _275 = _6085;
    assign _6093 = _275[0:0];
    assign _6094 = ~ _6093;
    assign _6089 = _1393[4:0];
    assign _6091 = _6089 == _2772;
    assign _6086 = _1393[5:5];
    assign _6088 = _6086 == _1129;
    assign _6092 = _6088 & _6091;
    assign _6095 = _6092 & _6094;
    assign _6096 = _6095 ? _1323 : _1850;
    assign _3741 = _1307 == _3300;
    assign _3742 = _1306 & _3741;
    assign _6097 = _3742 ? _6096 : _1850;
    assign _276 = _6097;
    always @(posedge _339) begin
        if (_337)
            _1850 <= _1345;
        else
            _1850 <= _276;
    end
    assign _1851 = _1850[0:0];
    assign _3564 = ~ _1851;
    assign _3565 = _1847 & _3564;
    assign _3567 = _3565 & _3566;
    assign _3569 = _3567 & _3568;
    assign _3573 = _3569 & _3572;
    assign _3574 = _3573 & _2044;
    assign _3577 = _3574 & _3576;
    assign _6111 = _3577 ? _2432 : _6109;
    assign _6163 = _2045 ? _6162 : _6111;
    assign _2102 = _277 == _3276;
    assign _6165 = _2102 ? _2432 : _6163;
    assign _4991 = _277 == _3282;
    assign _6172 = _4991 ? _6171 : _6165;
    assign _3563 = _277 == _3270;
    assign _6179 = _3563 ? _6178 : _6172;
    assign _2468 = _774[90:88];
    assign _2467 = _768[90:88];
    assign _2466 = _762[90:88];
    assign _2465 = _362[90:88];
    always @* begin
        case (f_winner)
        0:
            _2469 <= _2465;
        1:
            _2469 <= _2466;
        2:
            _2469 <= _2467;
        default:
            _2469 <= _2468;
        endcase
    end
    assign _2461 = _774[87:87];
    assign _2460 = _768[87:87];
    assign _2459 = _762[87:87];
    assign _2458 = _362[87:87];
    always @* begin
        case (f_winner)
        0:
            _2462 <= _2458;
        1:
            _2462 <= _2459;
        2:
            _2462 <= _2460;
        default:
            _2462 <= _2461;
        endcase
    end
    assign _6098 = ~ _2462;
    assign _6099 = _1253 & _6098;
    assign _6101 = _6099 ? _2469 : _1137;
    assign _277 = _6101;
    assign _3328 = _277 == _3288;
    assign _3329 = _3328 | _2427;
    assign _6181 = _3329 ? _2432 : _6179;
    assign _278 = _6181;
    always @(posedge _339) begin
        if (_337)
            g_mode_0 <= _2432;
        else
            g_mode_0 <= _278;
    end
    assign _1847 = g_mode_0 == _1337;
    assign _1852 = _1847 & _1851;
    assign _2045 = _1852 & _2044;
    assign _2060 = _2045 & _2059;
    assign _2081 = _2060 & g_data_left;
    assign _2094 = _2081 & _2093;
    assign _2100 = _2094 & _2099;
    assign _2149 = _2100 | _2148;
    assign _3321 = _2149 & _3320;
    assign _4213 = _3321 | _3364;
    assign _6184 = _1323[5:0];
    assign _6183 = _3459 == _2302;
    assign _6185 = _6183 ? _6184 : _1256;
    assign _6186 = _3457 ? _6185 : _1256;
    assign _279 = _6186;
    always @(posedge _339) begin
        if (_337)
            _1256 <= _2676;
        else
            _1256 <= _279;
    end
    assign _3322 = _1256[3:3];
    assign _4214 = _3322 & _4213;
    assign _280 = _4214;
    assign _4249 = _280 | _4248;
    assign _4251 = _4249 & _4250;
    assign _6187 = _4251 ^ _5574;
    assign _6193 = _6187 ? _6192 : _281;
    always @(posedge _339) begin
        if (_337)
            _6196 <= _2676;
        else
            _6196 <= _6193;
    end
    assign _281 = _6196;
    assign _658 = _281 == _2676;
    assign _6198 = _658 ? _1343 : _4445;
    assign _3490 = _757[28:27];
    assign _3488 = _774[95:94];
    assign _3487 = _768[95:94];
    assign _3486 = _762[95:94];
    assign _3485 = _362[95:94];
    always @* begin
        case (f_winner)
        0:
            _3489 <= _3485;
        1:
            _3489 <= _3486;
        2:
            _3489 <= _3487;
        default:
            _3489 <= _3488;
        endcase
    end
    assign _3491 = _2430 ? _3490 : _3489;
    always @* begin
        case (_3491)
        0:
            _6210 <= _651;
        1:
            _6210 <= _6198;
        2:
            _6210 <= _6207;
        default:
            _6210 <= _6209;
        endcase
    end
    assign _6211 = _2431 ? _6210 : _651;
    assign _282 = _6211;
    always @(posedge _339) begin
        if (_337)
            _651 <= _1345;
        else
            _651 <= _282;
    end
    assign _652 = _651[0:0];
    assign _6222 = 8'b00001000;
    assign _6221 = 8'b00000111;
    assign _6220 = _646 - _3350;
    assign _6217 = _757[30:29];
    assign _774 = _361[511:400];
    assign _6215 = _774[99:98];
    assign _768 = _361[399:288];
    assign _6214 = _768[99:98];
    assign _6213 = _762[99:98];
    assign _6212 = _362[99:98];
    always @* begin
        case (f_winner)
        0:
            _6216 <= _6212;
        1:
            _6216 <= _6213;
        2:
            _6216 <= _6214;
        default:
            _6216 <= _6215;
        endcase
    end
    assign _6218 = _2430 ? _6217 : _6216;
    always @* begin
        case (_6218)
        0:
            _6223 <= _646;
        1:
            _6223 <= _6220;
        2:
            _6223 <= _6221;
        default:
            _6223 <= _6222;
        endcase
    end
    assign _6224 = _2431 ? _6223 : _646;
    assign _283 = _6224;
    always @(posedge _339) begin
        if (_337)
            _646 <= _1345;
        else
            _646 <= _283;
    end
    assign _648 = _646 == _1345;
    assign _879 = _762[61:58];
    always @* begin
        case (_879)
        0:
            _880 <= vdd;
        1:
            _880 <= _648;
        2:
            _880 <= _652;
        3:
            _880 <= _656;
        4:
            _880 <= _658;
        5:
            _880 <= _660;
        6:
            _880 <= _664;
        7:
            _880 <= _670;
        8:
            _880 <= _675;
        9:
            _880 <= _678;
        10:
            _880 <= _681;
        11:
            _880 <= _684;
        12:
            _880 <= _689;
        13:
            _880 <= _692;
        14:
            _880 <= _695;
        default:
            _880 <= _698;
        endcase
    end
    assign _882 = _880 ^ _881;
    assign _874 = _762[57:42];
    assign _876 = _874 == _1126;
    assign _865 = _811[57:42];
    assign _866 = { gnd,
                    _865 };
    assign _867 = _866 + _854;
    always @(posedge _339) begin
        if (_337)
            _870 <= _1196;
        else
            _870 <= _867;
    end
    assign _871 = _870 < _810;
    assign _872 = ~ _871;
    assign _861 = _762[41:26];
    assign _863 = _861 == _1236;
    assign _606 = _602 + _3270;
    assign _6239 = _602 + _3270;
    assign _6235 = _602 == _3306;
    assign _6236 = ~ _6235;
    assign _6233 = _382[0:0];
    assign _6237 = _6233 & _6236;
    assign _6240 = _6237 ? _6239 : _602;
    assign _6230 = _382[0:0];
    assign _6231 = ~ _6230;
    assign _6229 = f_chg_now[0:0];
    assign _6232 = _6229 & _6231;
    assign _6242 = _6232 ? _3270 : _6240;
    assign _6226 = _346 == _1337;
    assign _6228 = _6226 ? _1137 : _602;
    assign _6225 = _346 == _1336;
    assign _6243 = _6225 ? _6242 : _6228;
    assign _284 = _6243;
    always @(posedge _339) begin
        if (_337)
            _602 <= _1137;
        else
            _602 <= _284;
    end
    assign _604 = _602 == _3306;
    assign _607 = _604 ? _602 : _606;
    assign _597 = _382[0:0];
    assign _598 = ~ _597;
    assign _596 = f_chg_now[0:0];
    assign _599 = _596 & _598;
    assign _609 = _599 ? _3270 : _607;
    assign _593 = f_changed_all[0:0];
    assign _594 = f_in_fetch & _593;
    assign _610 = _594 ? _609 : _1137;
    assign _845 = _815[0:0];
    assign _847 = _845 ? _610 : _1137;
    assign _585 = _581 + _3270;
    assign _6258 = _581 + _3270;
    assign _6254 = _581 == _3306;
    assign _6255 = ~ _6254;
    assign _6252 = _382[1:1];
    assign _6256 = _6252 & _6255;
    assign _6259 = _6256 ? _6258 : _581;
    assign _6249 = _382[1:1];
    assign _6250 = ~ _6249;
    assign _6248 = f_chg_now[1:1];
    assign _6251 = _6248 & _6250;
    assign _6261 = _6251 ? _3270 : _6259;
    assign _6245 = _346 == _1337;
    assign _6247 = _6245 ? _1137 : _581;
    assign _6244 = _346 == _1336;
    assign _6262 = _6244 ? _6261 : _6247;
    assign _285 = _6262;
    always @(posedge _339) begin
        if (_337)
            _581 <= _1137;
        else
            _581 <= _285;
    end
    assign _583 = _581 == _3306;
    assign _586 = _583 ? _581 : _585;
    assign _576 = _382[1:1];
    assign _577 = ~ _576;
    assign _575 = f_chg_now[1:1];
    assign _578 = _575 & _577;
    assign _588 = _578 ? _3270 : _586;
    assign _572 = f_changed_all[1:1];
    assign _573 = f_in_fetch & _572;
    assign _589 = _573 ? _588 : _1137;
    assign _842 = _815[1:1];
    assign _844 = _842 ? _589 : _1137;
    assign _848 = _844 < _847;
    assign _849 = _848 ? _847 : _844;
    assign _562 = _558 + _3270;
    assign _6277 = _558 + _3270;
    assign _6273 = _558 == _3306;
    assign _6274 = ~ _6273;
    assign _6271 = _382[2:2];
    assign _6275 = _6271 & _6274;
    assign _6278 = _6275 ? _6277 : _558;
    assign _6268 = _382[2:2];
    assign _6269 = ~ _6268;
    assign _6267 = f_chg_now[2:2];
    assign _6270 = _6267 & _6269;
    assign _6280 = _6270 ? _3270 : _6278;
    assign _6264 = _346 == _1337;
    assign _6266 = _6264 ? _1137 : _558;
    assign _6263 = _346 == _1336;
    assign _6281 = _6263 ? _6280 : _6266;
    assign _286 = _6281;
    always @(posedge _339) begin
        if (_337)
            _558 <= _1137;
        else
            _558 <= _286;
    end
    assign _560 = _558 == _3306;
    assign _563 = _560 ? _558 : _562;
    assign _553 = _382[2:2];
    assign _554 = ~ _553;
    assign _552 = f_chg_now[2:2];
    assign _555 = _552 & _554;
    assign _565 = _555 ? _3270 : _563;
    assign _549 = f_changed_all[2:2];
    assign _550 = f_in_fetch & _549;
    assign _566 = _550 ? _565 : _1137;
    assign _837 = _815[2:2];
    assign _839 = _837 ? _566 : _1137;
    assign _541 = _537 + _3270;
    assign _6296 = _537 + _3270;
    assign _6292 = _537 == _3306;
    assign _6293 = ~ _6292;
    assign _6290 = _382[3:3];
    assign _6294 = _6290 & _6293;
    assign _6297 = _6294 ? _6296 : _537;
    assign _6287 = _382[3:3];
    assign _6288 = ~ _6287;
    assign _6286 = f_chg_now[3:3];
    assign _6289 = _6286 & _6288;
    assign _6299 = _6289 ? _3270 : _6297;
    assign _6283 = _346 == _1337;
    assign _6285 = _6283 ? _1137 : _537;
    assign _6282 = _346 == _1336;
    assign _6300 = _6282 ? _6299 : _6285;
    assign _287 = _6300;
    always @(posedge _339) begin
        if (_337)
            _537 <= _1137;
        else
            _537 <= _287;
    end
    assign _539 = _537 == _3306;
    assign _542 = _539 ? _537 : _541;
    assign _532 = _382[3:3];
    assign _533 = ~ _532;
    assign _531 = f_chg_now[3:3];
    assign _534 = _531 & _533;
    assign _544 = _534 ? _3270 : _542;
    assign _528 = f_changed_all[3:3];
    assign _529 = f_in_fetch & _528;
    assign _545 = _529 ? _544 : _1137;
    assign _834 = _815[3:3];
    assign _836 = _834 ? _545 : _1137;
    assign _840 = _836 < _839;
    assign _841 = _840 ? _839 : _836;
    assign _850 = _841 < _849;
    assign _851 = _850 ? _849 : _841;
    assign _516 = _512 + _3270;
    assign _6315 = _512 + _3270;
    assign _6311 = _512 == _3306;
    assign _6312 = ~ _6311;
    assign _6309 = _382[4:4];
    assign _6313 = _6309 & _6312;
    assign _6316 = _6313 ? _6315 : _512;
    assign _6306 = _382[4:4];
    assign _6307 = ~ _6306;
    assign _6305 = f_chg_now[4:4];
    assign _6308 = _6305 & _6307;
    assign _6318 = _6308 ? _3270 : _6316;
    assign _6302 = _346 == _1337;
    assign _6304 = _6302 ? _1137 : _512;
    assign _6301 = _346 == _1336;
    assign _6319 = _6301 ? _6318 : _6304;
    assign _288 = _6319;
    always @(posedge _339) begin
        if (_337)
            _512 <= _1137;
        else
            _512 <= _288;
    end
    assign _514 = _512 == _3306;
    assign _517 = _514 ? _512 : _516;
    assign _507 = _382[4:4];
    assign _508 = ~ _507;
    assign _506 = f_chg_now[4:4];
    assign _509 = _506 & _508;
    assign _519 = _509 ? _3270 : _517;
    assign _503 = f_changed_all[4:4];
    assign _504 = f_in_fetch & _503;
    assign _520 = _504 ? _519 : _1137;
    assign _827 = _815[4:4];
    assign _829 = _827 ? _520 : _1137;
    assign _495 = _491 + _3270;
    assign _6334 = _491 + _3270;
    assign _6330 = _491 == _3306;
    assign _6331 = ~ _6330;
    assign _6328 = _382[5:5];
    assign _6332 = _6328 & _6331;
    assign _6335 = _6332 ? _6334 : _491;
    assign _6325 = _382[5:5];
    assign _6326 = ~ _6325;
    assign _6324 = f_chg_now[5:5];
    assign _6327 = _6324 & _6326;
    assign _6337 = _6327 ? _3270 : _6335;
    assign _6321 = _346 == _1337;
    assign _6323 = _6321 ? _1137 : _491;
    assign _6320 = _346 == _1336;
    assign _6338 = _6320 ? _6337 : _6323;
    assign _289 = _6338;
    always @(posedge _339) begin
        if (_337)
            _491 <= _1137;
        else
            _491 <= _289;
    end
    assign _493 = _491 == _3306;
    assign _496 = _493 ? _491 : _495;
    assign _486 = _382[5:5];
    assign _487 = ~ _486;
    assign _485 = f_chg_now[5:5];
    assign _488 = _485 & _487;
    assign _498 = _488 ? _3270 : _496;
    assign _482 = f_changed_all[5:5];
    assign _483 = f_in_fetch & _482;
    assign _499 = _483 ? _498 : _1137;
    assign _824 = _815[5:5];
    assign _826 = _824 ? _499 : _1137;
    assign _830 = _826 < _829;
    assign _831 = _830 ? _829 : _826;
    assign _472 = _468 + _3270;
    assign _6353 = _468 + _3270;
    assign _6349 = _468 == _3306;
    assign _6350 = ~ _6349;
    assign _6347 = _382[6:6];
    assign _6351 = _6347 & _6350;
    assign _6354 = _6351 ? _6353 : _468;
    assign _6344 = _382[6:6];
    assign _6345 = ~ _6344;
    assign _6343 = f_chg_now[6:6];
    assign _6346 = _6343 & _6345;
    assign _6356 = _6346 ? _3270 : _6354;
    assign _6340 = _346 == _1337;
    assign _6342 = _6340 ? _1137 : _468;
    assign _6339 = _346 == _1336;
    assign _6357 = _6339 ? _6356 : _6342;
    assign _290 = _6357;
    always @(posedge _339) begin
        if (_337)
            _468 <= _1137;
        else
            _468 <= _290;
    end
    assign _470 = _468 == _3306;
    assign _473 = _470 ? _468 : _472;
    assign _463 = _382[6:6];
    assign _464 = ~ _463;
    assign _462 = f_chg_now[6:6];
    assign _465 = _462 & _464;
    assign _475 = _465 ? _3270 : _473;
    assign _459 = f_changed_all[6:6];
    assign _460 = f_in_fetch & _459;
    assign _476 = _460 ? _475 : _1137;
    assign _819 = _815[6:6];
    assign _821 = _819 ? _476 : _1137;
    assign _451 = _447 + _3270;
    assign _6372 = _447 + _3270;
    assign _6368 = _447 == _3306;
    assign _6369 = ~ _6368;
    assign _6366 = _382[7:7];
    assign _6370 = _6366 & _6369;
    assign _6373 = _6370 ? _6372 : _447;
    assign _6363 = _382[7:7];
    assign _6364 = ~ _6363;
    assign _6362 = f_chg_now[7:7];
    assign _6365 = _6362 & _6364;
    assign _6375 = _6365 ? _3270 : _6373;
    assign _6359 = _346 == _1337;
    assign _6361 = _6359 ? _1137 : _447;
    assign _6358 = _346 == _1336;
    assign _6376 = _6358 ? _6375 : _6361;
    assign _291 = _6376;
    always @(posedge _339) begin
        if (_337)
            _447 <= _1137;
        else
            _447 <= _291;
    end
    assign _449 = _447 == _3306;
    assign _452 = _449 ? _447 : _451;
    assign _442 = _382[7:7];
    assign _443 = ~ _442;
    assign _441 = f_chg_now[7:7];
    assign _444 = _441 & _443;
    assign _454 = _444 ? _3270 : _452;
    assign _438 = f_changed_all[7:7];
    assign _439 = f_in_fetch & _438;
    assign _455 = _439 ? _454 : _1137;
    assign _815 = _811[23:16];
    assign _816 = _815[7:7];
    assign _818 = _816 ? _455 : _1137;
    assign _822 = _818 < _821;
    assign _823 = _822 ? _821 : _818;
    assign _832 = _823 < _831;
    assign _833 = _832 ? _831 : _823;
    assign _852 = _833 < _851;
    assign _853 = _852 ? _851 : _833;
    assign _854 = { _1180,
                    _853 };
    assign _6379 = f_beat == _3270;
    assign _6380 = _6379 ? _312 : _360;
    assign _6377 = _346 == _1336;
    assign _6381 = _6377 ? _6380 : _360;
    assign _292 = _6381;
    always @(posedge _339) begin
        if (_337)
            _360 <= _1411;
        else
            _360 <= _292;
    end
    assign _427 = f_beat == _3270;
    assign _428 = f_in_fetch & _427;
    assign _429 = _428 ? _312 : _360;
    assign _6384 = f_beat == _3276;
    assign _6385 = _6384 ? _312 : _357;
    assign _6382 = _346 == _1336;
    assign _6386 = _6382 ? _6385 : _357;
    assign _293 = _6386;
    always @(posedge _339) begin
        if (_337)
            _357 <= _1411;
        else
            _357 <= _293;
    end
    assign _423 = f_beat == _3276;
    assign _424 = f_in_fetch & _423;
    assign _425 = _424 ? _312 : _357;
    assign _6389 = f_beat == _3282;
    assign _6390 = _6389 ? _312 : _354;
    assign _6387 = _346 == _1336;
    assign _6391 = _6387 ? _6390 : _354;
    assign _294 = _6391;
    always @(posedge _339) begin
        if (_337)
            _354 <= _1411;
        else
            _354 <= _294;
    end
    assign _419 = f_beat == _3282;
    assign _420 = f_in_fetch & _419;
    assign _421 = _420 ? _312 : _354;
    assign _415 = f_beat == _3288;
    assign _416 = f_in_fetch & _415;
    assign _417 = _416 ? _312 : _351;
    assign _430 = { _417,
                    _421,
                    _425,
                    _429 };
    assign _811 = _430[287:176];
    assign _812 = _811[41:26];
    assign _813 = { gnd,
                    _812 };
    assign _855 = _813 + _854;
    always @(posedge _339) begin
        if (_337)
            _858 <= _1196;
        else
            _858 <= _855;
    end
    assign _810 = { gnd,
                    _807 };
    assign _859 = _810 < _858;
    assign _860 = ~ _859;
    assign _864 = _860 | _863;
    assign _873 = _864 & _872;
    assign _6419 = _403 + _6455;
    assign _6415 = _403 == _1126;
    assign _6416 = ~ _6415;
    assign _6417 = _6413 & _6416;
    assign _6420 = _6417 ? _6419 : _403;
    assign _6399 = _6398[2:2];
    assign _6400 = _2431 & _6399;
    assign _6422 = _6400 ? _1236 : _6420;
    assign _6424 = _2424 ? _1236 : _6422;
    assign _295 = _6424;
    always @(posedge _339) begin
        if (_337)
            _403 <= _1236;
        else
            _403 <= _295;
    end
    assign _6436 = _400 + _6455;
    assign _6432 = _400 == _1126;
    assign _6433 = ~ _6432;
    assign _6411 = 9'b111111111;
    assign _6412 = _6404 == _6411;
    assign _6409 = 6'b111111;
    assign _6408 = _6404[5:0];
    assign _6410 = _6408 == _6409;
    assign _6403 = 9'b000000000;
    assign _6425 = 9'b000000001;
    assign _6426 = _6404 + _6425;
    assign _6428 = _2424 ? _6403 : _6426;
    assign _296 = _6428;
    always @(posedge _339) begin
        if (_337)
            _6404 <= _6403;
        else
            _6404 <= _296;
    end
    assign _6405 = _6404[2:0];
    assign _6407 = _6405 == _3306;
    assign _6401 = _757[63:62];
    always @* begin
        case (_6401)
        0:
            _6413 <= vdd;
        1:
            _6413 <= _6407;
        2:
            _6413 <= _6410;
        default:
            _6413 <= _6412;
        endcase
    end
    assign _6434 = _6413 & _6433;
    assign _6437 = _6434 ? _6436 : _400;
    assign _6429 = _6398[1:1];
    assign _6430 = _2431 & _6429;
    assign _6439 = _6430 ? _1236 : _6437;
    assign _6441 = _2424 ? _1236 : _6439;
    assign _297 = _6441;
    always @(posedge _339) begin
        if (_337)
            _400 <= _1236;
        else
            _400 <= _297;
    end
    assign _806 = _762[25:24];
    always @* begin
        case (_806)
        0:
            _807 <= _397;
        1:
            _807 <= _400;
        2:
            _807 <= _403;
        default:
            _807 <= _403;
        endcase
    end
    assign _809 = _807 == _1126;
    assign _877 = _809 ? _876 : _873;
    always @(posedge _339) begin
        if (_337)
            _385 <= _1345;
        else
            _385 <= _369;
    end
    assign f_chg_now = _369 ^ _385;
    assign _6443 = _346 == _1337;
    assign _6445 = _6443 ? _1345 : _382;
    assign _6442 = _346 == _1336;
    assign _6446 = _6442 ? f_changed_all : _6445;
    assign _6448 = _2424 ? _1345 : _6446;
    assign _298 = _6448;
    always @(posedge _339) begin
        if (_337)
            _382 <= _1345;
        else
            _382 <= _298;
    end
    assign f_changed_all = _382 | f_chg_now;
    assign _800 = f_changed_all & f_chgmask1;
    assign _802 = _800 == _1345;
    assign _803 = ~ _802;
    assign f_chgmask1 = _762[23:16];
    assign _799 = f_chgmask1 == _1345;
    assign _804 = _799 | _803;
    assign _793 = _762[7:0];
    assign _791 = _762[15:8];
    assign _300 = pins_in;
    always @(posedge _339) begin
        if (_337)
            _366 <= _1345;
        else
            _366 <= _300;
    end
    always @(posedge _339) begin
        if (_337)
            _369 <= _1345;
        else
            _369 <= _366;
    end
    assign _792 = _369 ^ _791;
    assign _794 = _792 & _793;
    assign _796 = _794 == _1345;
    assign _762 = _361[287:176];
    assign f_valid1 = _762[111:111];
    assign _797 = f_valid1 & _796;
    assign _805 = _797 & _804;
    assign _878 = _805 & _877;
    assign _883 = _878 & _882;
    assign _922 = _883 & _921;
    assign _923 = f_in_eval & _922;
    assign _927 = _923 & _926;
    assign f_fire1 = _927 & _789;
    assign _1071 = f_fire1 ? _1336 : _1069;
    assign f_winner = f_fire0 ? _2432 : _1071;
    always @* begin
        case (f_winner)
        0:
            _6396 <= _6392;
        1:
            _6396 <= _6393;
        2:
            _6396 <= _6394;
        default:
            _6396 <= _6395;
        endcase
    end
    assign _6398 = _2430 ? _6397 : _6396;
    assign _6449 = _6398[0:0];
    assign _2429 = f_beat == _3288;
    assign f_in_fetch = _346 == _1336;
    assign _2430 = f_in_fetch & _2429;
    assign _2431 = _2430 | _1253;
    assign _6450 = _2431 & _6449;
    assign _6459 = _6450 ? _1236 : _6457;
    assign _6461 = _2424 ? _1236 : _6459;
    assign _301 = _6461;
    always @(posedge _339) begin
        if (_337)
            _397 <= _1236;
        else
            _397 <= _301;
    end
    assign _2640 = _757[33:32];
    always @* begin
        case (_2640)
        0:
            _2641 <= _397;
        1:
            _2641 <= _400;
        2:
            _2641 <= _403;
        default:
            _2641 <= _403;
        endcase
    end
    assign _2639 = _757[49:34];
    assign _2642 = _2639 < _2641;
    assign _757 = _361[63:0];
    assign _2637 = _757[31:31];
    assign _2635 = ~ _1253;
    assign _2636 = f_in_eval & _2635;
    assign _2638 = _2636 & _2637;
    assign _2643 = _2638 & _2642;
    assign _2648 = _2643 & _2647;
    assign _2670 = _2648 | f_unexp_now;
    assign f_viol_now = _2670 | f_amb_now;
    assign _6467 = f_viol_now ? _6466 : f_beat;
    assign _6470 = _1253 ? _6469 : _6467;
    assign _6463 = _346 == _1337;
    assign _6471 = _6463 ? _6470 : f_beat;
    assign _6462 = _346 == _1336;
    assign _6474 = _6462 ? _6473 : _6471;
    assign _6476 = _2424 ? _1137 : _6474;
    assign _302 = _6476;
    always @(posedge _339) begin
        if (_337)
            f_beat <= _1137;
        else
            f_beat <= _302;
    end
    assign _6479 = f_beat == _3288;
    assign _6480 = _6479 ? _312 : _351;
    assign _6477 = _346 == _1336;
    assign _6481 = _6477 ? _6480 : _351;
    assign _303 = _6481;
    always @(posedge _339) begin
        if (_337)
            _351 <= _1411;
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
    assign _702 = _642 & _701;
    assign _746 = _702 & _745;
    assign f_in_eval = _346 == _1337;
    assign _747 = f_in_eval & _746;
    assign _756 = _747 & _755;
    assign f_fire0 = _756 & _789;
    assign _1157 = f_fire0 | f_fire1;
    assign _1158 = _1157 | f_fire2;
    assign _1253 = _1158 | f_fire3;
    assign _6745 = _1253 ? _6744 : _6742;
    assign _6730 = _346 == _1395;
    assign _6732 = _6730 ? _2432 : _346;
    assign _6728 = _346 == _1337;
    assign _6746 = _6728 ? _6745 : _6732;
    assign _6727 = _346 == _1336;
    assign _6749 = _6727 ? _6748 : _6746;
    assign _6484 = _1323[1:1];
    assign _6483 = _3459 == _2307;
    assign _6485 = _6483 ? _6484 : _1129;
    assign _6486 = _3457 ? _6485 : _1129;
    assign _304 = _6486;
    always @(posedge _339) begin
        if (_337)
            _2427 <= _1129;
        else
            _2427 <= _304;
    end
    assign _6751 = _2427 ? _2432 : _6749;
    assign _6489 = _1323[5:0];
    assign _6488 = _3459 == _2292;
    assign _6490 = _6488 ? _6489 : _2420;
    assign _6491 = _3457 ? _6490 : _2420;
    assign _305 = _6491;
    always @(posedge _339) begin
        if (_337)
            _2420 <= _2676;
        else
            _2420 <= _305;
    end
    assign _2421 = { gnd,
                     _2420 };
    assign _2422 = _2421 < _1435;
    assign _6494 = _1323[5:0];
    assign _6493 = _3459 == _2297;
    assign _6495 = _6493 ? _6494 : _2415;
    assign _6496 = _3457 ? _6495 : _2415;
    assign _306 = _6496;
    always @(posedge _339) begin
        if (_337)
            _2415 <= _2676;
        else
            _2415 <= _306;
    end
    assign gnd = 1'b0;
    assign _2416 = { gnd,
                     _2415 };
    assign _2417 = _2416 < _1435;
    assign _2423 = _2417 & _2422;
    assign _6503 = _6502 ? _1323 : _6499;
    assign _6504 = _3546 ? _6503 : _6499;
    assign _307 = _6504;
    always @(posedge _339) begin
        if (_337)
            _6499 <= _1345;
        else
            _6499 <= _307;
    end
    assign _6511 = _6510 ? _1323 : _6507;
    assign _6512 = _3546 ? _6511 : _6507;
    assign _308 = _6512;
    always @(posedge _339) begin
        if (_337)
            _6507 <= _1345;
        else
            _6507 <= _308;
    end
    assign _6519 = _6518 ? _1323 : _6515;
    assign _6520 = _3546 ? _6519 : _6515;
    assign _309 = _6520;
    always @(posedge _339) begin
        if (_337)
            _6515 <= _1345;
        else
            _6515 <= _309;
    end
    assign _6527 = _6526 ? _1323 : _6523;
    assign _6528 = _3546 ? _6527 : _6523;
    assign _310 = _6528;
    always @(posedge _339) begin
        if (_337)
            _6523 <= _1345;
        else
            _6523 <= _310;
    end
    assign _6716 = { _6523,
                     _6515,
                     _6507,
                     _6499 };
    assign _6714 = 32'b11111111111111111111111111111111;
    assign _6643 = 32'b11101101101110001000001100100000;
    assign _6641 = _6635[31:1];
    assign _6642 = { _1129,
                     _6641 };
    assign _6644 = _6642 ^ _6643;
    assign _6638 = _6635[31:1];
    assign _6639 = { _1129,
                     _6638 };
    assign _6631 = _6625[31:1];
    assign _6632 = { _1129,
                     _6631 };
    assign _6634 = _6632 ^ _6643;
    assign _6628 = _6625[31:1];
    assign _6629 = { _1129,
                     _6628 };
    assign _6621 = _6615[31:1];
    assign _6622 = { _1129,
                     _6621 };
    assign _6624 = _6622 ^ _6643;
    assign _6618 = _6615[31:1];
    assign _6619 = { _1129,
                     _6618 };
    assign _6611 = _6605[31:1];
    assign _6612 = { _1129,
                     _6611 };
    assign _6614 = _6612 ^ _6643;
    assign _6608 = _6605[31:1];
    assign _6609 = { _1129,
                     _6608 };
    assign _6601 = _6595[31:1];
    assign _6602 = { _1129,
                     _6601 };
    assign _6604 = _6602 ^ _6643;
    assign _6598 = _6595[31:1];
    assign _6599 = { _1129,
                     _6598 };
    assign _6591 = _6585[31:1];
    assign _6592 = { _1129,
                     _6591 };
    assign _6594 = _6592 ^ _6643;
    assign _6588 = _6585[31:1];
    assign _6589 = { _1129,
                     _6588 };
    assign _6581 = _6575[31:1];
    assign _6582 = { _1129,
                     _6581 };
    assign _6584 = _6582 ^ _6643;
    assign _6578 = _6575[31:1];
    assign _6579 = { _1129,
                     _6578 };
    assign _6571 = _6565[31:1];
    assign _6572 = { _1129,
                     _6571 };
    assign _6574 = _6572 ^ _6643;
    assign _6568 = _6565[31:1];
    assign _6569 = { _1129,
                     _6568 };
    assign _6562 = _312[127:120];
    assign _6561 = _312[119:112];
    assign _6560 = _312[111:104];
    assign _6559 = _312[103:96];
    assign _6558 = _312[95:88];
    assign _6557 = _312[87:80];
    assign _6556 = _312[79:72];
    assign _6555 = _312[71:64];
    assign _6554 = _312[63:56];
    assign _6553 = _312[55:48];
    assign _6552 = _312[47:40];
    assign _6551 = _312[39:32];
    assign _6550 = _312[31:24];
    assign _6549 = _312[23:16];
    assign _6548 = _312[15:8];
    assign _312 = ram_rec_rdata;
    assign _6547 = _312[7:0];
    assign _6544 = 13'b0000000000001;
    assign _6545 = f_sw_cnt - _6544;
    assign _6546 = _6545[3:0];
    always @* begin
        case (_6546)
        0:
            _6563 <= _6547;
        1:
            _6563 <= _6548;
        2:
            _6563 <= _6549;
        3:
            _6563 <= _6550;
        4:
            _6563 <= _6551;
        5:
            _6563 <= _6552;
        6:
            _6563 <= _6553;
        7:
            _6563 <= _6554;
        8:
            _6563 <= _6555;
        9:
            _6563 <= _6556;
        10:
            _6563 <= _6557;
        11:
            _6563 <= _6558;
        12:
            _6563 <= _6559;
        13:
            _6563 <= _6560;
        14:
            _6563 <= _6561;
        default:
            _6563 <= _6562;
        endcase
    end
    assign _6564 = { _3647,
                     _6563 };
    assign _6541 = f_sw_cnt == _1144;
    assign _6542 = ~ _6541;
    assign _6646 = _6542 ? _6645 : _6539;
    assign _6539 = _6534 ? _6714 : _6537;
    assign _6647 = f_sweeping ? _6646 : _6539;
    assign _313 = _6647;
    always @(posedge _339) begin
        if (_337)
            _6537 <= _6714;
        else
            _6537 <= _313;
    end
    assign _6565 = _6537 ^ _6564;
    assign _6566 = _6565[0:0];
    assign _6575 = _6566 ? _6574 : _6569;
    assign _6576 = _6575[0:0];
    assign _6585 = _6576 ? _6584 : _6579;
    assign _6586 = _6585[0:0];
    assign _6595 = _6586 ? _6594 : _6589;
    assign _6596 = _6595[0:0];
    assign _6605 = _6596 ? _6604 : _6599;
    assign _6606 = _6605[0:0];
    assign _6615 = _6606 ? _6614 : _6609;
    assign _6616 = _6615[0:0];
    assign _6625 = _6616 ? _6624 : _6619;
    assign _6626 = _6625[0:0];
    assign _6635 = _6626 ? _6634 : _6629;
    assign _6636 = _6635[0:0];
    assign _6645 = _6636 ? _6644 : _6639;
    assign _6715 = _6645 ^ _6714;
    assign f_sw_match = _6715 == _6716;
    assign _6718 = f_sw_last ? f_sw_match : _6713;
    assign _6720 = _6701 ? _1129 : _6718;
    assign _1774 = ~ f_sweeping;
    assign _1773 = _1772 & _1373;
    assign f_store_we = _1773 & _1774;
    assign _6708 = f_store_we | _6698;
    assign _6709 = _6708 | f_spec_we;
    assign _6711 = _6709 ? _1129 : f_image_valid;
    assign _6713 = _6534 ? _1129 : _6711;
    assign _1434 = 7'b1000000;
    assign _6660 = _1434 < _6650;
    assign _6654 = _1323[6:0];
    assign _6655 = _6653 ? _6654 : _6650;
    assign _6656 = _3546 ? _6655 : _6650;
    assign _314 = _6656;
    always @(posedge _339) begin
        if (_337)
            _6650 <= _1332;
        else
            _6650 <= _314;
    end
    assign _6658 = _6650 == _1332;
    assign _6661 = _6658 | _6660;
    assign _6663 = _6661 ? _1434 : _6650;
    assign _6664 = f_spec_we ? _6663 : _1435;
    assign _315 = _6664;
    always @(posedge _339) begin
        if (_337)
            _1435 <= _1434;
        else
            _1435 <= _315;
    end
    assign _1437 = { _1435,
                     _2676 };
    assign _6668 = f_sw_cnt + _6544;
    assign _6666 = _6534 ? _1144 : f_sw_cnt;
    assign _6669 = f_sweeping ? _6668 : _6666;
    assign _316 = _6669;
    always @(posedge _339) begin
        if (_337)
            f_sw_cnt <= _1144;
        else
            f_sw_cnt <= _316;
    end
    assign f_sw_last = f_sw_cnt == _1437;
    assign _6704 = f_sw_last ? _1129 : _6694;
    assign _6651 = _1393[3:0];
    assign _6653 = _6651 == _2237;
    assign _6672 = _6653 ? _3535 : _1129;
    assign _6673 = _3546 ? _6672 : _1129;
    assign _317 = _6673;
    always @(posedge _339) begin
        if (_337)
            _3667 <= _1129;
        else
            _3667 <= _317;
    end
    assign f_spec_we = _3667 & _1373;
    assign _6500 = _1393[3:0];
    assign _6502 = _6500 == _2267;
    assign _6676 = _6502 ? _3535 : _1129;
    assign _6508 = _1393[3:0];
    assign _6510 = _6508 == _2262;
    assign _6678 = _6510 ? _3535 : _6676;
    assign _6516 = _1393[3:0];
    assign _6518 = _6516 == _2257;
    assign _6680 = _6518 ? _3535 : _6678;
    assign _6524 = _1393[3:0];
    assign _6526 = _6524 == _2252;
    assign _6682 = _6526 ? _3535 : _6680;
    assign _3545 = _1393[4:4];
    assign _3542 = _1393[5:5];
    assign _3543 = ~ _3542;
    assign _3540 = _1307 == _1137;
    assign _3541 = _1306 & _3540;
    assign _3544 = _3541 & _3543;
    assign _3546 = _3544 & _3545;
    assign _6683 = _3546 ? _6682 : _1129;
    assign _318 = _6683;
    always @(posedge _339) begin
        if (_337)
            _6698 <= _1129;
        else
            _6698 <= _318;
    end
    assign _2383 = _1393[3:0];
    assign _2385 = _2383 == _2231;
    assign _6686 = _2385 ? _3535 : _1129;
    assign _1408 = _1307 == _3270;
    assign _1409 = _1306 & _1408;
    assign _6687 = _1409 ? _6686 : _1129;
    assign _319 = _6687;
    always @(posedge _339) begin
        if (_337)
            _1772 <= _1129;
        else
            _1772 <= _319;
    end
    assign _6695 = _2408 | _1772;
    assign _6699 = _6695 | _6698;
    assign _6700 = _6699 | f_spec_we;
    assign _6701 = f_sweeping & _6700;
    assign _6706 = _6701 ? _1129 : _6704;
    assign _6533 = ~ f_sweeping;
    assign _6690 = _1323[4:4];
    assign _6689 = _3459 == _2307;
    assign _6691 = _6689 ? _6690 : _1129;
    assign _6692 = _3457 ? _6691 : _1129;
    assign _320 = _6692;
    always @(posedge _339) begin
        if (_337)
            _6531 <= _1129;
        else
            _6531 <= _320;
    end
    assign _6532 = _6531 & _1373;
    assign _6534 = _6532 & _6533;
    assign _6694 = _6534 ? _3535 : f_sweeping;
    assign _6707 = f_sweeping ? _6706 : _6694;
    assign _321 = _6707;
    always @(posedge _339) begin
        if (_337)
            f_sweeping <= _1129;
        else
            f_sweeping <= _321;
    end
    assign _6721 = f_sweeping ? _6720 : _6713;
    assign _322 = _6721;
    always @(posedge _339) begin
        if (_337)
            f_image_valid <= _1129;
        else
            f_image_valid <= _322;
    end
    assign _6724 = _1323[0:0];
    assign _3459 = _1393[3:0];
    assign _6723 = _3459 == _2307;
    assign _6725 = _6723 ? _6724 : _1129;
    assign _3455 = _1393[4:4];
    assign _3456 = ~ _3455;
    assign _3452 = _1393[5:5];
    assign _3453 = ~ _3452;
    assign _3450 = _1307 == _1137;
    assign _1305 = ~ _1304;
    assign _1300 = _1294 & _1299;
    assign _1306 = _1300 & _1305;
    assign _3451 = _1306 & _3450;
    assign _3454 = _3451 & _3453;
    assign _3457 = _3454 & _3456;
    assign _6726 = _3457 ? _6725 : _1129;
    assign _323 = _6726;
    always @(posedge _339) begin
        if (_337)
            _2408 <= _1129;
        else
            _2408 <= _323;
    end
    assign _2412 = _2408 & f_image_valid;
    assign _2424 = _2412 & _2423;
    assign _6753 = _2424 ? _1336 : _6751;
    assign _324 = _6753;
    always @(posedge _339) begin
        if (_337)
            _346 <= _2432;
        else
            _346 <= _324;
    end
    assign _1373 = _346 == _2432;
    assign _2630 = ~ _1373;
    assign _325 = _2630;
    assign _6817 = { _325,
                     _111,
                     _109,
                     _101,
                     _6815,
                     _6816,
                     _98,
                     _97 };
    assign _6814 = _1393[3:0];
    always @* begin
        case (_6814)
        0:
            _6835 <= _6817;
        1:
            _6835 <= _6819;
        2:
            _6835 <= _6821;
        3:
            _6835 <= _6823;
        4:
            _6835 <= _2498;
        5:
            _6835 <= _668;
        6:
            _6835 <= _6824;
        7:
            _6835 <= _6826;
        8:
            _6835 <= _6827;
        9:
            _6835 <= _6828;
        10:
            _6835 <= _6829;
        11:
            _6835 <= _6830;
        12:
            _6835 <= _6831;
        13:
            _6835 <= _6832;
        14:
            _6835 <= _1345;
        default:
            _6835 <= _1345;
        endcase
    end
    assign _6813 = _1393[4:4];
    assign _6852 = _6813 ? _6851 : _6835;
    assign _6772 = _1393[15:3];
    assign _6774 = { _6772,
                     _1137 };
    assign _6771 = _1393 + _6455;
    assign _6766 = _1393[2:0];
    assign _6768 = _6766 == _3294;
    assign _6765 = _1307 == _3282;
    assign _6769 = _6765 & _6768;
    assign _6775 = _6769 ? _6774 : _6771;
    assign _6761 = _1393[15:8];
    assign _6762 = { _6761,
                     _1323 };
    assign _6758 = _1393[7:0];
    assign _6759 = { _1323,
                     _6758 };
    assign _6757 = _1297 == _1336;
    assign _6760 = _6757 ? _6759 : _1393;
    assign _6755 = _1297 == _1337;
    assign _6763 = _6755 ? _6762 : _6760;
    assign _6776 = _1299 ? _6775 : _6763;
    assign _6777 = _1294 ? _6776 : _1393;
    assign _326 = _6777;
    always @(posedge _339) begin
        if (_337)
            _1393 <= _1236;
        else
            _1393 <= _326;
    end
    assign _6812 = _1393[5:5];
    assign _6869 = _6812 ? _6868 : _6852;
    assign _1307 = _1303[2:0];
    always @* begin
        case (_1307)
        0:
            _6893 <= _6869;
        1:
            _6893 <= _1345;
        2:
            _6893 <= _6876;
        3:
            _6893 <= _6886;
        4:
            _6893 <= _1345;
        5:
            _6893 <= _6889;
        6:
            _6893 <= _1345;
        default:
            _6893 <= _6892;
        endcase
    end
    assign _328 = mosi;
    always @(posedge _339) begin
        if (_337)
            _1319 <= _1129;
        else
            _1319 <= _328;
    end
    always @(posedge _339) begin
        if (_337)
            _1322 <= _1129;
        else
            _1322 <= _1319;
    end
    assign _6778 = _1323[6:0];
    assign _6779 = _1288 ? _6778 : _1316;
    assign _329 = _6779;
    always @(posedge _339) begin
        if (_337)
            _1316 <= _1332;
        else
            _1316 <= _329;
    end
    assign _1323 = { _1316,
                     _1322 };
    assign _6785 = _1297 == _2432;
    assign _6786 = _6785 ? _1323 : _1303;
    assign _6787 = _1294 ? _6786 : _1303;
    assign _6789 = _6783 ? _1345 : _6787;
    assign _330 = _6789;
    always @(posedge _339) begin
        if (_337)
            _1303 <= _1345;
        else
            _1303 <= _330;
    end
    assign _1304 = _1303[7:7];
    assign _6794 = _1297 + _1336;
    assign _6791 = _1297 == _1395;
    assign _6792 = ~ _6791;
    assign _6795 = _6792 ? _6794 : _1297;
    assign _1293 = _1291 == _3306;
    assign _1294 = _1288 & _1293;
    assign _6796 = _1294 ? _6795 : _1297;
    assign _6798 = _6783 ? _2432 : _6796;
    assign _331 = _6798;
    always @(posedge _339) begin
        if (_337)
            _1297 <= _2432;
        else
            _1297 <= _331;
    end
    assign _1299 = _1297 == _1395;
    assign _6810 = _1299 & _1304;
    assign _6894 = _6810 ? _6893 : _1345;
    assign _6807 = _6806[6:0];
    assign _6809 = { _6807,
                     _1129 };
    assign _6800 = _1291 + _3270;
    assign _1287 = ~ _1286;
    assign _1283 = _1276 & _1282;
    assign _1288 = _1283 & _1287;
    assign _6801 = _1288 ? _6800 : _1291;
    assign _6803 = _6783 ? _1137 : _6801;
    assign _332 = _6803;
    always @(posedge _339) begin
        if (_337)
            _1291 <= _1137;
        else
            _1291 <= _332;
    end
    assign _3650 = _1291 == _1137;
    assign _6895 = _3650 ? _6894 : _6809;
    always @(posedge _339) begin
        if (_337)
            _1286 <= _1129;
        else
            _1286 <= _1282;
    end
    assign _334 = sck;
    always @(posedge _339) begin
        if (_337)
            _1279 <= _1129;
        else
            _1279 <= _334;
    end
    always @(posedge _339) begin
        if (_337)
            _1282 <= _1129;
        else
            _1282 <= _1279;
    end
    assign _3643 = ~ _1282;
    assign _3644 = _1276 & _3643;
    assign _3645 = _3644 & _1286;
    assign _6896 = _3645 ? _6895 : _6806;
    assign _6782 = ~ _1275;
    always @(posedge _339) begin
        if (_337)
            _6781 <= vdd;
        else
            _6781 <= _1275;
    end
    assign _6783 = _6781 & _6782;
    assign _6900 = _6783 ? _6899 : _6896;
    assign _335 = _6900;
    always @(posedge _339) begin
        if (_337)
            _6806 <= _1345;
        else
            _6806 <= _335;
    end
    assign _6901 = _6806[7:7];
    assign vdd = 1'b1;
    assign _337 = clear;
    assign _339 = clock;
    assign _341 = cs_n;
    always @(posedge _339) begin
        if (_337)
            _1273 <= vdd;
        else
            _1273 <= _341;
    end
    always @(posedge _339) begin
        if (_337)
            _1275 <= vdd;
        else
            _1275 <= _1273;
    end
    assign _1276 = ~ _1275;
    assign _6902 = _1276 & _6901;
    assign miso = _6902;
    assign irq = _2703;
    assign viol = _2674;
    assign entry = f_in_fetch;
    assign dbg = _2669;
    assign pins_out = _2617;
    assign pins_oe = _2591;
    assign ram_rec_addr = _2405;
    assign ram_rec_re = _2379;
    assign ram_rec_we = _2313;
    assign ram_rec_wdata = _2312;
    assign ram_cov_addr = _1406;
    assign ram_cov_re = _1387;
    assign ram_cov_we = _1384;
    assign ram_cov_wdata = _1368;

endmodule
