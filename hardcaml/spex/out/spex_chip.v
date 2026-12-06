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

    wire [11:0] _1438;
    wire _1435;
    wire _1436;
    wire [11:0] _1437;
    wire _1439;
    wire [11:0] _1440;
    wire [11:0] _1441;
    wire [11:0] _1427;
    wire [11:0] _1225;
    wire [11:0] _1222;
    wire [12:0] _1219;
    wire [9:0] _1216;
    wire [12:0] _1217;
    wire [12:0] _1218;
    wire [2:0] _1212;
    reg [2:0] _1192;
    wire [2:0] _1;
    reg [2:0] _1213;
    wire [12:0] _1214;
    wire [12:0] _1199;
    wire [12:0] _1198;
    wire [15:0] _1193;
    wire _1197;
    wire [12:0] _1200;
    wire [12:0] _2;
    reg [12:0] _1209;
    wire _1215;
    wire [12:0] _1220;
    wire [12:0] _1206;
    wire _1221;
    wire [11:0] _1224;
    wire _1204;
    wire [15:0] _1201;
    wire _1202;
    wire _3;
    reg _1205;
    wire [11:0] _1226;
    wire [11:0] _4;
    reg [11:0] _1428;
    wire [11:0] _1229;
    reg [1:0] _1195;
    reg [15:0] _1196;
    wire [15:0] _1227;
    wire _1228;
    wire [11:0] _1231;
    wire [11:0] _5;
    reg [11:0] _1425;
    wire _1429;
    wire _1430;
    wire [11:0] _1431;
    wire [11:0] _1422;
    wire _1432;
    wire [11:0] _1433;
    wire [7:0] _1420;
    wire _1421;
    wire [11:0] _1434;
    wire [7:0] _1418;
    wire [7:0] _1417;
    wire [1:0] _1412;
    wire [1:0] _1411;
    wire _1345;
    wire _1337;
    wire _1346;
    wire _6;
    reg _1410;
    wire [1:0] _1413;
    wire [6:0] _1407;
    wire [8:0] _1414;
    wire [7:0] _1405;
    wire [8:0] _1406;
    wire [8:0] _1415;
    wire _1416;
    wire [7:0] _1419;
    wire [31:0] _1442;
    wire [31:0] _1387;
    wire [23:0] _1399;
    wire [31:0] _1400;
    wire [31:0] _1401;
    wire [31:0] _7;
    reg [31:0] _1388;
    wire [31:0] _1443;
    wire _1459;
    wire _1457;
    wire _1452;
    wire _1450;
    wire _1449;
    wire _1451;
    wire _1453;
    wire f_host_cov_we;
    wire _1461;
    wire _1460;
    wire _1462;
    wire [7:0] _11;
    reg [7:0] _1480;
    wire [7:0] _1472;
    wire [7:0] _1473;
    wire [7:0] _1474;
    wire [7:0] _12;
    reg [7:0] _1465;
    wire [7:0] _1475;
    wire [7:0] _1476;
    wire [7:0] _1477;
    wire [7:0] _1481;
    wire [127:0] _1486;
    wire [119:0] _1488;
    wire [127:0] _1489;
    wire [127:0] _1490;
    wire [127:0] _14;
    reg [127:0] _1487;
    wire [7:0] _2384;
    wire [3:0] _2382;
    wire [3:0] _2381;
    wire _2383;
    wire [7:0] _2385;
    wire [7:0] _2379;
    wire [3:0] _2377;
    wire [3:0] _2376;
    wire _2378;
    wire [7:0] _2380;
    wire [7:0] _2374;
    wire [3:0] _2372;
    wire [3:0] _2371;
    wire _2373;
    wire [7:0] _2375;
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
    wire [7:0] _1497;
    wire [7:0] _15;
    reg [7:0] _1496;
    wire [7:0] _1524;
    wire [7:0] _16;
    reg [7:0] _1523;
    wire [7:0] _1920;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2294;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2309;
    wire [7:0] _2308;
    wire [3:0] _2306;
    wire [3:0] _2305;
    wire _2307;
    wire [7:0] _2310;
    wire [127:0] _2386;
    wire [127:0] _2387;
    wire _2388;
    wire _2442;
    wire _2453;
    wire _2389;
    wire _2454;
    wire [1:0] _2478;
    wire [7:0] _2479;
    wire [7:0] _2476;
    wire [7:0] _2461;
    wire [7:0] _2462;
    wire [7:0] _2463;
    wire [7:0] _22;
    reg [7:0] _2457;
    wire [7:0] _2471;
    wire [7:0] _2472;
    wire [7:0] _2477;
    wire [7:0] _2480;
    wire [7:0] _2664;
    wire [7:0] _2665;
    wire [7:0] _2528;
    wire [7:0] _2526;
    wire [7:0] _2525;
    wire [7:0] _2524;
    wire [7:0] _2523;
    reg [7:0] _2527;
    wire [7:0] _2529;
    wire [7:0] _2530;
    wire [7:0] _2521;
    wire [7:0] _2522;
    wire [7:0] _2531;
    wire [7:0] _2565;
    wire [7:0] _2566;
    wire [7:0] _2568;
    wire [7:0] _2570;
    wire [7:0] _24;
    reg [7:0] f_poe;
    wire [7:0] _2666;
    wire [7:0] _2691;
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
    wire _2622;
    wire _2623;
    wire _2621;
    wire _2620;
    wire _2619;
    wire [2:0] _2618;
    reg _2626;
    wire _2616;
    wire _2615;
    wire _2613;
    wire _2614;
    wire _2612;
    wire _2611;
    wire _2610;
    wire [2:0] _2609;
    reg _2617;
    wire _2607;
    wire _2606;
    wire _2604;
    wire _2605;
    wire _2603;
    wire _2602;
    wire _2601;
    wire [2:0] _2600;
    reg _2608;
    wire _2598;
    wire _2597;
    wire _2593;
    wire _2594;
    wire _2592;
    wire _2591;
    wire [2:0] _2683;
    wire _2680;
    wire [1:0] _2681;
    wire [3:0] _2682;
    wire [6:0] _2684;
    wire [7:0] _2685;
    wire [7:0] _2686;
    wire _2562;
    wire _2561;
    wire _2560;
    wire _2558;
    wire _2559;
    wire _2556;
    wire _2557;
    wire _2553;
    wire _2554;
    wire _2555;
    wire _2550;
    wire _2551;
    wire _2552;
    wire _2547;
    wire _2546;
    wire _2548;
    wire _2545;
    wire _2549;
    wire [7:0] _2563;
    wire _2532;
    wire _2538;
    wire [7:0] _2564;
    wire [7:0] _2678;
    wire [7:0] _2674;
    wire [7:0] _2672;
    wire [7:0] _2671;
    wire [7:0] _2670;
    wire [7:0] _2669;
    reg [7:0] _2673;
    wire [7:0] _2675;
    wire [7:0] _2676;
    wire [7:0] _2519;
    wire [7:0] _2517;
    wire [7:0] _2516;
    wire [7:0] _2515;
    wire [7:0] _2514;
    reg [7:0] _2518;
    wire [7:0] _2520;
    wire [7:0] _2667;
    wire [7:0] _2668;
    wire [7:0] _2677;
    wire [7:0] _2679;
    wire [7:0] _2687;
    wire [1:0] _2507;
    wire _2508;
    wire _2509;
    wire _2510;
    wire [7:0] _2688;
    wire [7:0] _2690;
    wire [7:0] _26;
    reg [7:0] f_pout;
    wire _2588;
    wire [23:0] _2583;
    wire [2:0] _2584;
    reg _2599;
    wire [7:0] _2663;
    wire [7:0] _2692;
    reg [1:0] _2736;
    wire [3:0] _2743;
    reg _2702;
    wire [3:0] _2709;
    reg [1:0] _2698;
    wire [1:0] _2695;
    wire [3:0] _2699;
    wire [3:0] _2694;
    wire [1:0] _2693;
    reg [3:0] _2744;
    reg _2749;
    wire _7030;
    wire _7029;
    wire [7:0] _7031;
    wire [7:0] _2805;
    wire [7:0] _32;
    reg [7:0] _2784;
    wire [7:0] _33;
    wire [7:0] _7024;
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
    wire _2968;
    wire _2969;
    reg [7:0] _2970;
    wire [4:0] _2961;
    wire _2962;
    wire _2963;
    reg [7:0] _2964;
    wire [4:0] _2955;
    wire _2956;
    wire _2957;
    reg [7:0] _2958;
    wire [4:0] _2949;
    wire _2950;
    wire _2951;
    reg [7:0] _2952;
    wire [4:0] _2943;
    wire _2944;
    wire _2945;
    reg [7:0] _2946;
    wire [4:0] _2937;
    wire _2938;
    wire _2939;
    reg [7:0] _2940;
    wire [4:0] _2931;
    wire _2932;
    wire _2933;
    reg [7:0] _2934;
    wire [4:0] _2925;
    wire _2926;
    wire _2927;
    reg [7:0] _2928;
    wire [4:0] _2919;
    wire _2920;
    wire _2921;
    reg [7:0] _2922;
    wire [4:0] _2913;
    wire _2914;
    wire _2915;
    reg [7:0] _2916;
    wire [4:0] _2907;
    wire _2908;
    wire _2909;
    reg [7:0] _2910;
    wire [4:0] _2901;
    wire _2902;
    wire _2903;
    reg [7:0] _2904;
    wire [4:0] _2895;
    wire _2896;
    wire _2897;
    reg [7:0] _2898;
    wire [4:0] _2889;
    wire _2890;
    wire _2891;
    reg [7:0] _2892;
    wire [4:0] _2883;
    wire _2884;
    wire _2885;
    reg [7:0] _2886;
    wire [4:0] _2877;
    wire _2878;
    wire _2879;
    reg [7:0] _2880;
    wire [4:0] _2871;
    wire _2872;
    wire _2873;
    reg [7:0] _2874;
    wire [4:0] _2865;
    wire _2866;
    wire _2867;
    reg [7:0] _2868;
    wire [4:0] _2859;
    wire _2860;
    wire _2861;
    reg [7:0] _2862;
    wire [4:0] _2853;
    wire _2854;
    wire _2855;
    reg [7:0] _2856;
    wire [4:0] _2847;
    wire _2848;
    wire _2849;
    reg [7:0] _2850;
    wire [4:0] _2841;
    wire _2842;
    wire _2843;
    reg [7:0] _2844;
    wire [4:0] _2835;
    wire _2836;
    wire _2837;
    reg [7:0] _2838;
    wire [4:0] _2829;
    wire [4:0] _2812;
    wire [4:0] _2813;
    wire [4:0] _34;
    reg [4:0] _2810;
    wire _2830;
    wire _2831;
    reg [7:0] _2832;
    wire [4:0] _2825;
    wire [4:0] _2826;
    wire [4:0] _35;
    reg [4:0] _2823;
    reg [7:0] _3019;
    wire [7:0] _36;
    wire [7:0] _7021;
    wire [7:0] _7015;
    wire [7:0] _7014;
    wire [7:0] _7013;
    wire [7:0] _7012;
    wire [7:0] _7011;
    wire [2:0] _3558;
    wire _3559;
    wire _3560;
    wire [47:0] _3557;
    reg [47:0] _3561;
    wire [2:0] _3552;
    wire _3553;
    wire _3554;
    reg [47:0] _3555;
    wire [2:0] _3546;
    wire _3547;
    wire _3548;
    reg [47:0] _3549;
    wire [2:0] _3540;
    wire _3541;
    wire _3542;
    reg [47:0] _3543;
    wire [2:0] _3534;
    wire _3535;
    wire _3536;
    reg [47:0] _3537;
    wire [2:0] _3528;
    wire _3529;
    wire _3530;
    reg [47:0] _3531;
    wire [2:0] _3522;
    wire _3523;
    wire _3524;
    reg [47:0] _3525;
    wire [2:0] _3028;
    wire [2:0] _3029;
    wire [2:0] _37;
    reg [2:0] _3026;
    wire _3517;
    wire _3518;
    wire [1:0] _2731;
    wire [1:0] _2733;
    wire [2:0] _3497;
    wire [28:0] _3037;
    wire [28:0] _3036;
    wire [28:0] _3039;
    wire [28:0] _3040;
    wire [2:0] _3033;
    wire _3035;
    wire [28:0] _3041;
    wire [28:0] _38;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3495;
    wire [2:0] _3059;
    wire _3055;
    wire _3056;
    wire _3053;
    wire _3057;
    wire [2:0] _3060;
    wire _3050;
    wire _3051;
    wire _3048;
    wire _3047;
    wire _3049;
    wire _3052;
    wire [2:0] _3062;
    wire _3043;
    wire [2:0] _3063;
    wire [2:0] _39;
    reg [2:0] _3046;
    wire _3486;
    wire [2:0] _3488;
    wire [2:0] _3080;
    wire _3076;
    wire _3077;
    wire _3074;
    wire _3078;
    wire [2:0] _3081;
    wire _3071;
    wire _3072;
    wire _3069;
    wire _3068;
    wire _3070;
    wire _3073;
    wire [2:0] _3083;
    wire _3064;
    wire [2:0] _3084;
    wire [2:0] _40;
    reg [2:0] _3067;
    wire _3483;
    wire [2:0] _3485;
    wire [2:0] _3489;
    wire [2:0] _3101;
    wire _3097;
    wire _3098;
    wire _3095;
    wire _3099;
    wire [2:0] _3102;
    wire _3092;
    wire _3093;
    wire _3090;
    wire _3089;
    wire _3091;
    wire _3094;
    wire [2:0] _3104;
    wire _3085;
    wire [2:0] _3105;
    wire [2:0] _41;
    reg [2:0] _3088;
    wire _3479;
    wire [2:0] _3481;
    wire [2:0] _3122;
    wire _3118;
    wire _3119;
    wire _3116;
    wire _3120;
    wire [2:0] _3123;
    wire _3113;
    wire _3114;
    wire _3111;
    wire _3110;
    wire _3112;
    wire _3115;
    wire [2:0] _3125;
    wire _3106;
    wire [2:0] _3126;
    wire [2:0] _42;
    reg [2:0] _3109;
    wire _3476;
    wire [2:0] _3478;
    wire [2:0] _3482;
    wire [2:0] _3490;
    wire [2:0] _3143;
    wire _3139;
    wire _3140;
    wire _3137;
    wire _3141;
    wire [2:0] _3144;
    wire _3134;
    wire _3135;
    wire _3132;
    wire _3131;
    wire _3133;
    wire _3136;
    wire [2:0] _3146;
    wire _3127;
    wire [2:0] _3147;
    wire [2:0] _43;
    reg [2:0] _3130;
    wire _3471;
    wire [2:0] _3473;
    wire [2:0] _3164;
    wire _3160;
    wire _3161;
    wire _3158;
    wire _3162;
    wire [2:0] _3165;
    wire _3155;
    wire _3156;
    wire _3153;
    wire _3152;
    wire _3154;
    wire _3157;
    wire [2:0] _3167;
    wire _3148;
    wire [2:0] _3168;
    wire [2:0] _44;
    reg [2:0] _3151;
    wire _3468;
    wire [2:0] _3470;
    wire [2:0] _3474;
    wire [2:0] _3185;
    wire _3181;
    wire _3182;
    wire _3179;
    wire _3183;
    wire [2:0] _3186;
    wire _3176;
    wire _3177;
    wire _3174;
    wire _3173;
    wire _3175;
    wire _3178;
    wire [2:0] _3188;
    wire _3169;
    wire [2:0] _3189;
    wire [2:0] _45;
    reg [2:0] _3172;
    wire _3464;
    wire [2:0] _3466;
    wire [2:0] _3206;
    wire _3202;
    wire _3203;
    wire _3200;
    wire _3204;
    wire [2:0] _3207;
    wire _3197;
    wire _3198;
    wire _3195;
    wire _3194;
    wire _3196;
    wire _3199;
    wire [2:0] _3209;
    wire _3190;
    wire [2:0] _3210;
    wire [2:0] _46;
    reg [2:0] _3193;
    wire _3461;
    wire [2:0] _3463;
    wire [2:0] _3467;
    wire [2:0] _3475;
    wire [2:0] _3491;
    wire _3456;
    wire _3455;
    wire _3457;
    wire _3453;
    wire _3452;
    wire _3454;
    wire _3458;
    wire _3449;
    wire _3448;
    wire _3450;
    wire _3446;
    wire _3445;
    wire _3447;
    wire _3451;
    wire _3459;
    wire [2:0] _3492;
    wire [2:0] _3229;
    wire _3225;
    wire _3226;
    wire _3223;
    wire _3227;
    wire [2:0] _3230;
    wire _3220;
    wire _3221;
    wire _3219;
    wire _3222;
    wire [2:0] _3232;
    wire _3213;
    wire [2:0] _3218;
    wire _3211;
    wire [2:0] _3233;
    wire [2:0] _47;
    reg [2:0] _3216;
    wire _3434;
    wire _3433;
    wire _3435;
    wire [2:0] _3437;
    wire [2:0] _3251;
    wire _3247;
    wire _3248;
    wire _3245;
    wire _3249;
    wire [2:0] _3252;
    wire _3242;
    wire _3243;
    wire _3241;
    wire _3244;
    wire [2:0] _3254;
    wire _3235;
    wire [2:0] _3240;
    wire _3234;
    wire [2:0] _3255;
    wire [2:0] _48;
    reg [2:0] _3238;
    wire _3429;
    wire _3428;
    wire _3430;
    wire [2:0] _3432;
    wire _3438;
    wire [2:0] _3439;
    wire [2:0] _3273;
    wire _3269;
    wire _3270;
    wire _3267;
    wire _3271;
    wire [2:0] _3274;
    wire _3264;
    wire _3265;
    wire _3263;
    wire _3266;
    wire [2:0] _3276;
    wire _3257;
    wire [2:0] _3262;
    wire _3256;
    wire [2:0] _3277;
    wire [2:0] _49;
    reg [2:0] _3260;
    wire _3422;
    wire _3421;
    wire _3423;
    wire [2:0] _3425;
    wire [2:0] _3295;
    wire _3291;
    wire _3292;
    wire _3289;
    wire _3293;
    wire [2:0] _3296;
    wire _3286;
    wire _3287;
    wire _3285;
    wire _3288;
    wire [2:0] _3298;
    wire _3279;
    wire [2:0] _3284;
    wire _3278;
    wire [2:0] _3299;
    wire [2:0] _50;
    reg [2:0] _3282;
    wire _3417;
    wire _3416;
    wire _3418;
    wire [2:0] _3420;
    wire _3426;
    wire [2:0] _3427;
    wire _3440;
    wire [2:0] _3441;
    wire [2:0] _3317;
    wire _3313;
    wire _3314;
    wire _3311;
    wire _3315;
    wire [2:0] _3318;
    wire _3308;
    wire _3309;
    wire _3307;
    wire _3310;
    wire [2:0] _3320;
    wire _3301;
    wire [2:0] _3306;
    wire _3300;
    wire [2:0] _3321;
    wire [2:0] _51;
    reg [2:0] _3304;
    wire _3408;
    wire _3407;
    wire _3409;
    wire [2:0] _3411;
    wire [2:0] _3339;
    wire _3335;
    wire _3336;
    wire _3333;
    wire _3337;
    wire [2:0] _3340;
    wire _3330;
    wire _3331;
    wire _3329;
    wire _3332;
    wire [2:0] _3342;
    wire _3323;
    wire [2:0] _3328;
    wire _3322;
    wire [2:0] _3343;
    wire [2:0] _52;
    reg [2:0] _3326;
    wire _3403;
    wire _3402;
    wire _3404;
    wire [2:0] _3406;
    wire _3412;
    wire [2:0] _3413;
    wire [2:0] _3361;
    wire _3357;
    wire _3358;
    wire _3355;
    wire _3359;
    wire [2:0] _3362;
    wire _3352;
    wire _3353;
    wire _3351;
    wire _3354;
    wire [2:0] _3364;
    wire _3345;
    wire [2:0] _3350;
    wire _3344;
    wire [2:0] _3365;
    wire [2:0] _53;
    reg [2:0] _3348;
    wire _3396;
    wire _3395;
    wire _3397;
    wire [2:0] _3399;
    wire [2:0] _3383;
    wire _3379;
    wire _3380;
    wire _3377;
    wire _3381;
    wire [2:0] _3384;
    wire _3374;
    wire _3375;
    wire _3373;
    wire _3376;
    wire [2:0] _3386;
    wire _3367;
    wire [2:0] _3372;
    wire _3366;
    wire [2:0] _3387;
    wire [2:0] _54;
    reg [2:0] _3370;
    wire _3391;
    wire _3390;
    wire _3392;
    wire [2:0] _3394;
    wire _3400;
    wire [2:0] _3401;
    wire _3414;
    wire [2:0] _3415;
    wire _3442;
    wire [2:0] _3443;
    wire [2:0] _3444;
    wire [2:0] _3493;
    wire [2:0] _3388;
    wire _3494;
    wire [28:0] _3496;
    wire [31:0] _3498;
    wire [47:0] _3499;
    reg [47:0] _3502;
    wire [47:0] _55;
    reg [47:0] _3519;
    wire [2:0] _3512;
    wire [2:0] _3513;
    wire [2:0] _56;
    reg [2:0] _3510;
    reg [47:0] _3562;
    wire [47:0] _57;
    wire [7:0] _7010;
    wire [2:0] _7009;
    reg [7:0] _7016;
    wire [7:0] _7018;
    wire [7:0] _7007;
    wire [7:0] _7006;
    wire [7:0] _7005;
    wire [31:0] _59;
    wire _3563;
    wire _3564;
    wire [31:0] _3566;
    wire [31:0] _60;
    wire [7:0] _7004;
    wire [1:0] _7003;
    reg [7:0] _7008;
    wire [3:0] _6997;
    wire [7:0] _6998;
    wire [7:0] _6995;
    wire [3:0] _6993;
    wire [7:0] _6994;
    wire [23:0] _3567;
    wire [23:0] _61;
    wire [7:0] _6991;
    wire [7:0] _6990;
    wire [7:0] _6989;
    wire [7:0] _6988;
    wire [7:0] _6987;
    wire [7:0] _3602;
    wire [7:0] _3603;
    wire _3599;
    wire _3600;
    wire _3591;
    wire _3588;
    wire _3589;
    wire _3585;
    wire _3582;
    wire _3583;
    wire _3584;
    wire _3586;
    wire _3590;
    wire _3592;
    wire _3578;
    wire _3593;
    wire _3594;
    wire _3601;
    wire [7:0] _3604;
    wire [7:0] _3606;
    wire [7:0] _62;
    reg [7:0] _3597;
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
    wire _3577;
    wire _3619;
    wire _3620;
    wire _3635;
    wire _3636;
    wire _3643;
    wire [7:0] _3646;
    wire [7:0] _3648;
    wire [7:0] _63;
    reg [7:0] _3639;
    wire [7:0] _3684;
    wire _3680;
    wire _3681;
    wire _3674;
    wire _3675;
    wire _3682;
    wire [7:0] _3685;
    wire [7:0] _3687;
    wire [7:0] _64;
    reg [7:0] _3678;
    wire [7:0] _3697;
    wire _3693;
    wire _3694;
    wire _3695;
    wire [7:0] _3698;
    wire [7:0] _3700;
    wire [7:0] _65;
    reg [7:0] _3691;
    wire [7:0] _3729;
    wire _3725;
    wire _3726;
    wire _3727;
    wire [7:0] _3730;
    wire _3714;
    wire _3713;
    wire _3715;
    wire _3716;
    wire _66;
    reg _3570;
    wire [7:0] _3732;
    wire [7:0] _67;
    reg [7:0] _3723;
    wire [39:0] _3733;
    wire [39:0] _68;
    wire [7:0] _6986;
    wire [3:0] _6985;
    reg [7:0] _7000;
    wire [6:0] _69;
    wire [7:0] _6981;
    wire [7:0] _6980;
    wire [4:0] _6977;
    wire _6975;
    wire [7:0] _6978;
    wire [7:0] _6974;
    wire [7:0] _6973;
    wire [7:0] _6972;
    wire [7:0] _6971;
    wire _3787;
    wire _3749;
    wire _3783;
    wire _3788;
    wire _3790;
    wire _70;
    reg _3786;
    wire _71;
    wire _72;
    wire _73;
    wire [7:0] _6970;
    wire [3:0] _3799;
    wire _3801;
    wire [7:0] _3802;
    wire [7:0] _3803;
    wire [7:0] _74;
    reg [7:0] _2576;
    wire [3:0] _3804;
    wire _3806;
    wire [7:0] _3807;
    wire [7:0] _3808;
    wire [7:0] _75;
    reg [7:0] _2579;
    wire [3:0] _3809;
    wire _3811;
    wire [7:0] _3812;
    wire [7:0] _3813;
    wire [7:0] _76;
    reg [7:0] _2582;
    wire [3:0] _6968;
    reg [7:0] _6983;
    wire [7:0] _6964;
    wire [2:0] _3847;
    wire [2:0] _3835;
    wire [2:0] _3836;
    wire [2:0] _3848;
    wire [2:0] _3850;
    wire [2:0] _3852;
    wire [2:0] _77;
    reg [2:0] _3832;
    wire [7:0] _3893;
    wire [2:0] _3886;
    wire [2:0] _3874;
    wire [2:0] _3875;
    wire [2:0] _3887;
    wire [2:0] _3889;
    wire [2:0] _3891;
    wire [2:0] _78;
    reg [2:0] _3871;
    wire [7:0] _3892;
    wire [15:0] _3894;
    wire [15:0] _79;
    wire [7:0] _6963;
    wire [7:0] _6962;
    wire [7:0] _6961;
    wire [23:0] _3899;
    wire [23:0] _3911;
    wire [3:0] _3907;
    wire _3909;
    wire _3905;
    wire _3903;
    wire _3906;
    wire _3910;
    wire [23:0] _3912;
    wire [23:0] _3913;
    wire [23:0] _3914;
    wire [23:0] _80;
    reg [23:0] _3900;
    wire [7:0] _6960;
    wire [31:0] _3915;
    wire [31:0] _3916;
    wire [31:0] _81;
    reg [31:0] ts_reg;
    wire [31:0] _82;
    wire [7:0] _6959;
    wire [5:0] _83;
    wire [7:0] _6958;
    wire [2:0] _3989;
    wire [2:0] _3991;
    wire [2:0] _84;
    reg [2:0] _3988;
    wire [2:0] _85;
    wire _3984;
    wire [2:0] _3974;
    wire [2:0] _3971;
    wire [2:0] _3975;
    wire [2:0] _3967;
    wire [2:0] _3968;
    wire [2:0] _3976;
    wire _3959;
    wire _3952;
    wire _3953;
    wire _3954;
    wire _3955;
    wire _3960;
    wire _3961;
    wire _3947;
    wire _3948;
    wire _3949;
    wire _3944;
    wire _3945;
    wire _3999;
    wire _4001;
    wire [1:0] _4003;
    wire _3996;
    wire _3998;
    wire [1:0] _4005;
    wire [1:0] _4006;
    wire [1:0] _86;
    reg [1:0] _3941;
    wire _3942;
    wire _3943;
    wire _3946;
    wire _3950;
    wire _87;
    reg _1404;
    wire _3935;
    wire _3934;
    wire _3936;
    wire _3932;
    wire _3929;
    wire _3924;
    wire _3925;
    wire _3926;
    wire _3927;
    wire _3930;
    wire [1:0] _1470;
    wire [1:0] _1469;
    wire _1471;
    wire _4009;
    wire _1384;
    wire _1385;
    wire _4010;
    wire _88;
    reg _1446;
    wire _3931;
    wire _3933;
    wire _3937;
    wire _3921;
    wire _3920;
    wire _3922;
    wire _3938;
    wire _3951;
    wire _3962;
    wire [2:0] _3977;
    wire _3979;
    wire _3980;
    wire _3985;
    wire _4017;
    wire _4013;
    wire _4012;
    wire _4014;
    wire _4015;
    wire _89;
    reg _3736;
    wire _4019;
    wire _90;
    reg _3983;
    wire _91;
    wire _92;
    wire [7:0] _93;
    reg [7:0] _1344;
    wire [7:0] _1341;
    wire _3718;
    wire _3719;
    wire _4020;
    wire _4021;
    wire _94;
    reg _1336;
    wire _1332;
    wire _1333;
    wire _3717;
    wire _3720;
    wire _4023;
    wire _4025;
    wire _95;
    reg _2742;
    wire _96;
    wire _3688;
    wire _4030;
    wire _4032;
    wire _97;
    reg _4028;
    wire _98;
    wire _4033;
    wire f_pkt_drop1;
    wire _99;
    wire _4035;
    wire f_pkt_drop0;
    wire _100;
    wire _4042;
    wire _4040;
    wire _3672;
    wire _3665;
    wire _3673;
    wire _3617;
    wire _3613;
    wire _3618;
    wire _4037;
    wire _101;
    wire _4038;
    wire _4039;
    wire _4041;
    wire _4043;
    wire _4045;
    wire _4047;
    wire _102;
    reg _2739;
    wire _103;
    wire [7:0] _6956;
    wire _4049;
    wire [7:0] _4050;
    wire [7:0] _4051;
    wire [7:0] _104;
    reg [7:0] _2573;
    wire [7:0] _6955;
    wire [7:0] _6953;
    wire [7:0] _6951;
    wire _105;
    wire _106;
    wire _107;
    wire _6948;
    wire _108;
    wire _6947;
    wire _2703;
    wire _2704;
    wire _109;
    wire _4060;
    wire _4061;
    wire _4063;
    wire _4054;
    wire _4053;
    wire _4055;
    wire _4056;
    wire _110;
    reg _4059;
    wire _4065;
    wire _4067;
    wire _111;
    reg _2777;
    wire [3:0] _4087;
    wire [3:0] _4085;
    wire [3:0] _4088;
    wire _3506;
    wire [2:0] _4073;
    wire _4075;
    wire _4071;
    wire _4072;
    wire _4076;
    wire _4079;
    wire _112;
    reg _3505;
    wire _3507;
    wire _3021;
    wire _3022;
    reg _4082;
    wire _113;
    wire _3023;
    wire _4083;
    wire [3:0] _4089;
    reg [3:0] _4092;
    wire [3:0] _114;
    wire _2771;
    wire _2772;
    wire [4:0] _4096;
    wire [3:0] _4093;
    wire _4095;
    wire [4:0] _4097;
    wire [4:0] _4098;
    wire [4:0] _115;
    reg [4:0] _2764;
    wire [5:0] _2765;
    wire _2766;
    wire _2767;
    wire _2761;
    wire _2768;
    wire [5:0] _2751;
    wire [4:0] _4103;
    wire _4102;
    wire [5:0] _4104;
    wire [3:0] _4099;
    wire _4101;
    wire [5:0] _4105;
    wire [5:0] _4106;
    wire [5:0] _116;
    reg [5:0] _2752;
    wire [4:0] _2753;
    wire _2755;
    wire [4:0] _2757;
    wire [5:0] _2758;
    wire _2759;
    wire _2760;
    wire _2769;
    wire _2773;
    wire _2774;
    wire _2778;
    wire _117;
    wire _4111;
    wire _4113;
    wire _4109;
    wire _4115;
    wire _4116;
    wire _4117;
    wire _4107;
    wire _4118;
    wire _4120;
    wire _118;
    reg _2708;
    wire _119;
    wire [1:0] _6880;
    wire [1:0] _6876;
    wire _6867;
    wire [1:0] _6869;
    wire _6866;
    wire [1:0] _6871;
    wire _6865;
    wire [1:0] _6873;
    wire [1:0] _6874;
    wire [7:0] _1323;
    wire _1325;
    wire _1316;
    wire [15:0] _1311;
    wire _1312;
    wire _1313;
    wire _1310;
    wire _1314;
    wire _1317;
    wire [3:0] _1307;
    wire _1309;
    wire _1318;
    wire _1305;
    wire _1301;
    wire _1302;
    wire _1299;
    wire _1303;
    wire _1306;
    wire _1297;
    wire [15:0] _1292;
    wire _1293;
    wire _1290;
    wire _1294;
    wire _1288;
    wire _1295;
    wire _1298;
    wire [1:0] _1287;
    reg _1319;
    wire _1286;
    wire _1320;
    wire _1283;
    wire [3:0] _1281;
    reg _1282;
    wire _1284;
    wire [15:0] _1276;
    wire _1278;
    wire [16:0] _1271;
    wire [15:0] _1267;
    wire [16:0] _1268;
    wire [16:0] _1269;
    reg [16:0] _1272;
    wire _1273;
    wire _1274;
    wire [15:0] _1263;
    wire _1265;
    wire [13:0] _1255;
    wire [16:0] _1256;
    wire [15:0] _1253;
    wire [16:0] _1254;
    wire [16:0] _1257;
    reg [16:0] _1260;
    wire [16:0] _1252;
    wire _1261;
    wire _1262;
    wire _1266;
    wire _1275;
    wire [1:0] _1194;
    reg [15:0] _1249;
    wire _1251;
    wire _1279;
    wire [7:0] _1243;
    wire _1245;
    wire _1246;
    wire _1242;
    wire _1247;
    wire [7:0] _1236;
    wire [7:0] _1234;
    wire [7:0] _1235;
    wire [7:0] _1237;
    wire _1239;
    wire _1240;
    wire _1248;
    wire _1280;
    wire _1285;
    wire _1321;
    wire _1322;
    wire _1326;
    wire f_fire3;
    wire [7:0] _829;
    wire _831;
    wire _817;
    wire _813;
    wire _814;
    wire _811;
    wire _815;
    wire _818;
    wire [3:0] _808;
    wire _810;
    wire _819;
    wire _803;
    wire _799;
    wire _800;
    wire _797;
    wire _801;
    wire _804;
    wire _795;
    wire [15:0] _790;
    wire _791;
    wire _785;
    wire _792;
    wire _783;
    wire _793;
    wire _796;
    wire [1:0] _782;
    reg _820;
    wire _781;
    wire _821;
    wire _773;
    wire [3:0] _705;
    reg _772;
    wire _774;
    wire [15:0] _700;
    wire _702;
    wire [15:0] _691;
    wire [16:0] _692;
    wire [16:0] _693;
    reg [16:0] _696;
    wire _697;
    wire _698;
    wire [15:0] _687;
    wire _689;
    wire [16:0] _680;
    wire [15:0] _440;
    wire [16:0] _441;
    wire [16:0] _681;
    reg [16:0] _684;
    wire [16:0] _416;
    wire _685;
    wire _686;
    wire _690;
    wire _699;
    wire [1:0] _402;
    reg [15:0] _412;
    wire _414;
    wire _703;
    wire [7:0] _396;
    wire _398;
    wire _399;
    wire _387;
    wire _400;
    wire [7:0] _380;
    wire [7:0] _378;
    wire [7:0] _379;
    wire [7:0] _381;
    wire _383;
    wire [2:0] _6605;
    wire [5:0] _4137;
    wire [5:0] _4124;
    wire [5:0] _120;
    reg [5:0] _4123;
    wire _4127;
    wire [5:0] _4128;
    wire [5:0] _4129;
    wire [5:0] _4138;
    wire _4125;
    wire [5:0] _4139;
    wire [5:0] _4140;
    wire [5:0] _121;
    reg [5:0] _1340;
    wire [5:0] _4133;
    wire [5:0] _4132;
    wire [5:0] _4131;
    wire [5:0] _4130;
    reg [5:0] _4134;
    wire _4135;
    wire _4136;
    wire [2:0] _6601;
    wire _6596;
    wire [2:0] _6598;
    wire [7:0] _2726;
    wire _2728;
    wire _2729;
    wire _2724;
    wire _2725;
    wire f_unexp_now;
    wire _4144;
    wire _4145;
    wire _4147;
    wire _4148;
    wire _4143;
    wire _4141;
    wire _4149;
    wire _122;
    reg _2721;
    wire _2722;
    wire [15:0] _6590;
    wire [15:0] _6586;
    wire [15:0] _6587;
    wire _6583;
    wire _6584;
    wire _6585;
    wire [15:0] _6588;
    wire [2:0] _6481;
    wire [2:0] _6479;
    wire [2:0] _6478;
    wire [2:0] _6477;
    wire [2:0] _6476;
    wire [7:0] _1137;
    wire _1139;
    wire _1130;
    wire _1126;
    wire _1127;
    wire _1124;
    wire _1128;
    wire _1131;
    wire [3:0] _1121;
    wire _1123;
    wire _1132;
    wire _1119;
    wire _1115;
    wire _1116;
    wire _1113;
    wire _1117;
    wire _1120;
    wire _1111;
    wire [15:0] _1106;
    wire _1107;
    wire _1101;
    wire _1108;
    wire _1099;
    wire _1109;
    wire _1112;
    wire [1:0] _1098;
    reg _1133;
    wire _1097;
    wire _1134;
    wire _1094;
    wire [3:0] _1092;
    reg _1093;
    wire _1095;
    wire [15:0] _1087;
    wire _1089;
    wire [15:0] _1078;
    wire [16:0] _1079;
    wire [16:0] _1080;
    reg [16:0] _1083;
    wire _1084;
    wire _1085;
    wire [15:0] _1074;
    wire _1076;
    wire [16:0] _1067;
    wire [15:0] _1025;
    wire [16:0] _1026;
    wire [16:0] _1068;
    reg [16:0] _1071;
    wire [16:0] _1023;
    wire _1072;
    wire _1073;
    wire _1077;
    wire _1086;
    wire [1:0] _1019;
    reg [15:0] _1020;
    wire _1022;
    wire _1090;
    wire [7:0] _1013;
    wire _1015;
    wire _1016;
    wire _1012;
    wire _1017;
    wire [7:0] _1006;
    wire [7:0] _1004;
    wire [7:0] _1005;
    wire [7:0] _1007;
    wire _1009;
    wire _1010;
    wire _1018;
    wire _1091;
    wire _1096;
    wire _1135;
    wire _1136;
    wire _1140;
    wire f_fire2;
    wire [1:0] _1144;
    wire [1:0] f_policy;
    wire _863;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _853;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _847;
    wire [7:0] _841;
    wire [7:0] f_chgmask0;
    wire [7:0] _835;
    wire [7:0] f_watch;
    wire [7:0] _836;
    wire [7:0] _842;
    wire [7:0] _848;
    wire [7:0] f_relevant;
    wire [7:0] _855;
    wire _857;
    wire _858;
    wire f_amb_now;
    wire _860;
    wire _864;
    wire [7:0] _827;
    wire [7:0] _4154;
    wire [7:0] _4155;
    wire _4151;
    wire [7:0] _4153;
    wire _4150;
    wire [7:0] _4156;
    wire [7:0] _4158;
    wire [7:0] _123;
    reg [7:0] _826;
    wire [7:0] f_multi_eff;
    wire [7:0] _999;
    wire _1001;
    wire _992;
    wire _988;
    wire _989;
    wire _986;
    wire _990;
    wire _993;
    wire [15:0] _806;
    wire _4163;
    wire _4162;
    wire _4164;
    wire _4161;
    wire _4165;
    wire _4160;
    wire _4166;
    wire [14:0] _4159;
    wire [15:0] _4167;
    wire [15:0] _124;
    reg [15:0] _807;
    wire [3:0] _983;
    wire _985;
    wire _994;
    wire _981;
    wire _977;
    wire _978;
    wire _975;
    wire _979;
    wire _982;
    wire _973;
    wire [15:0] _968;
    wire _969;
    wire _963;
    wire _970;
    wire _961;
    wire _971;
    wire _974;
    wire [1:0] _960;
    reg _995;
    wire [1:0] _4168;
    wire [1:0] _4169;
    wire [1:0] _125;
    reg [1:0] _778;
    wire _780;
    wire _959;
    wire _996;
    wire _956;
    wire _4173;
    wire _4171;
    wire _4174;
    wire _4176;
    wire _4178;
    wire _126;
    reg _771;
    wire [15:0] _4193;
    wire [15:0] _4201;
    wire _4203;
    wire _4180;
    wire _4204;
    wire _4206;
    wire _4207;
    wire _4208;
    wire _4209;
    wire _4211;
    wire _4213;
    wire _127;
    reg _768;
    wire _4221;
    wire _4222;
    wire [4:0] _4217;
    wire _4219;
    wire _4214;
    wire _4216;
    wire _4220;
    wire _4223;
    wire [7:0] _4224;
    wire [7:0] _4225;
    wire [7:0] _128;
    reg [7:0] _4199;
    wire _4233;
    wire _4234;
    wire [4:0] _4229;
    wire _4231;
    wire _4226;
    wire _4228;
    wire _4232;
    wire _4235;
    wire [7:0] _4236;
    wire [7:0] _4237;
    wire [7:0] _129;
    reg [7:0] _4196;
    wire [15:0] _4200;
    wire _4245;
    wire _4246;
    wire [4:0] _4241;
    wire _4243;
    wire _4238;
    wire _4240;
    wire _4244;
    wire _4247;
    wire [7:0] _4248;
    wire [7:0] _4249;
    wire [7:0] _130;
    reg [7:0] _4191;
    wire _4257;
    wire _4258;
    wire [4:0] _4253;
    wire _4255;
    wire _4250;
    wire _4252;
    wire _4256;
    wire _4259;
    wire [7:0] _4260;
    wire [7:0] _4261;
    wire [7:0] _131;
    reg [7:0] _4188;
    wire [15:0] _4192;
    wire [15:0] _4300;
    wire [15:0] _4301;
    wire [15:0] _4302;
    wire _4304;
    wire _4275;
    wire _4276;
    wire _4278;
    wire _4279;
    wire _4280;
    wire _4281;
    wire _4283;
    wire _132;
    reg g_crc_bad;
    wire _4277;
    wire _4294;
    wire [5:0] _4292;
    wire _4293;
    wire _4295;
    wire _4296;
    wire _4297;
    wire _4298;
    wire _4299;
    wire _4287;
    wire _4285;
    wire _4284;
    wire _4286;
    wire _4288;
    wire _133;
    reg g_resid_chk;
    wire _4305;
    wire _4307;
    wire _4309;
    wire _134;
    reg _765;
    wire _4313;
    wire _4311;
    wire _4314;
    wire _4316;
    wire _4318;
    wire _135;
    reg _757;
    wire [15:0] _4333;
    wire [15:0] _4341;
    wire _4343;
    wire _4320;
    wire _4344;
    wire _4346;
    wire _4347;
    wire _4348;
    wire _4349;
    wire _4351;
    wire _4353;
    wire _136;
    reg _754;
    wire _4361;
    wire _4362;
    wire [4:0] _4357;
    wire _4359;
    wire _4354;
    wire _4356;
    wire _4360;
    wire _4363;
    wire [7:0] _4364;
    wire [7:0] _4365;
    wire [7:0] _137;
    reg [7:0] _4339;
    wire _4373;
    wire _4374;
    wire [4:0] _4369;
    wire _4371;
    wire _4366;
    wire _4368;
    wire _4372;
    wire _4375;
    wire [7:0] _4376;
    wire [7:0] _4377;
    wire [7:0] _138;
    reg [7:0] _4336;
    wire [15:0] _4340;
    wire _4385;
    wire _4386;
    wire [4:0] _4381;
    wire _4383;
    wire _4378;
    wire _4380;
    wire _4384;
    wire _4387;
    wire [7:0] _4388;
    wire [7:0] _4389;
    wire [7:0] _139;
    reg [7:0] _4331;
    wire _4397;
    wire _4398;
    wire [4:0] _4393;
    wire _4395;
    wire _4390;
    wire _4392;
    wire _4396;
    wire _4399;
    wire [7:0] _4400;
    wire [7:0] _4401;
    wire [7:0] _140;
    reg [7:0] _4328;
    wire [15:0] _4332;
    wire [15:0] _4440;
    wire [15:0] _4441;
    wire [15:0] _4442;
    wire _4444;
    wire _4415;
    wire _4416;
    wire _4418;
    wire _4419;
    wire _4420;
    wire _4421;
    wire _4423;
    wire _141;
    reg g_crc_bad_0;
    wire _4417;
    wire _4434;
    wire _4433;
    wire _4435;
    wire _4436;
    wire _4437;
    wire _4438;
    wire _4439;
    wire _4427;
    wire _4425;
    wire _4424;
    wire _4426;
    wire _4428;
    wire _142;
    reg g_resid_chk_0;
    wire _4445;
    wire _4447;
    wire _4449;
    wire _143;
    reg _751;
    wire _4451;
    wire [7:0] _4452;
    wire [7:0] _4453;
    wire [7:0] _144;
    reg [7:0] _741;
    wire [6:0] _742;
    wire [6:0] _738;
    wire _743;
    wire _736;
    wire _734;
    wire _732;
    wire _730;
    wire _728;
    wire _726;
    wire _724;
    wire _723;
    wire _725;
    wire _727;
    wire _729;
    wire _731;
    wire _733;
    wire _735;
    wire f_flag6;
    wire [5:0] _721;
    wire [5:0] _4472;
    wire [5:0] _4470;
    wire [5:0] _4473;
    wire _2818;
    wire _2819;
    wire _4455;
    wire _4068;
    wire _4069;
    wire _4456;
    wire _4459;
    wire _145;
    reg _2816;
    wire _2820;
    wire _2806;
    wire _4466;
    wire _4462;
    wire _4460;
    wire _4461;
    wire _4463;
    wire _4467;
    wire f_rx_push;
    wire _2807;
    wire _4468;
    wire [5:0] _4474;
    reg [5:0] _4477;
    wire [5:0] _147;
    wire _722;
    wire _718;
    wire [6:0] _6459;
    wire [7:0] _6460;
    wire _6457;
    wire _6456;
    wire _6455;
    wire _6454;
    wire _6453;
    wire _6452;
    wire _6451;
    wire _6450;
    wire [7:0] _6458;
    wire [5:0] _6442;
    wire [5:0] _6440;
    wire [5:0] _6443;
    wire _3576;
    wire _4501;
    wire _4498;
    wire _4483;
    wire _148;
    reg _3958;
    wire _4499;
    wire _3571;
    wire _3572;
    wire _2219;
    wire [2:0] _2213;
    wire _2208;
    wire g_tx_bit;
    wire _2209;
    wire _2210;
    wire _2211;
    wire [2:0] _2214;
    wire _2216;
    wire _2217;
    wire _2178;
    wire _2218;
    wire _2220;
    reg _2223;
    wire _2174;
    wire [5:0] _2161;
    wire _2166;
    wire _2167;
    wire [9:0] _2157;
    wire _2159;
    wire _2160;
    wire _2168;
    wire _6424;
    wire _6425;
    wire _6426;
    wire [1:0] _6429;
    wire _6417;
    wire _6418;
    wire _6419;
    wire _6420;
    wire [1:0] _6422;
    wire [2:0] _6403;
    wire [2:0] _6400;
    wire _6396;
    wire _6394;
    wire _6395;
    wire _6397;
    wire [2:0] _6401;
    wire _6392;
    wire [2:0] _6404;
    wire _6405;
    wire [2:0] _6386;
    wire _6382;
    wire _6380;
    wire _6381;
    wire _6383;
    wire [2:0] _6387;
    wire _6378;
    wire [2:0] _6389;
    wire _6390;
    wire _6406;
    wire _6407;
    wire _6408;
    wire _6374;
    wire _6372;
    wire _6375;
    wire [15:0] _6367;
    wire _6368;
    wire _6365;
    wire _6369;
    wire _6363;
    wire _6364;
    wire _6370;
    wire _6376;
    wire _6409;
    wire [1:0] _6411;
    wire [1:0] _6413;
    wire [1:0] _6359;
    wire _6353;
    wire [1:0] _6355;
    wire [1:0] _6357;
    wire [1:0] _6360;
    wire _4722;
    wire _4723;
    wire _149;
    reg _4486;
    wire _4735;
    wire _4733;
    wire _4734;
    reg _4736;
    wire _4737;
    wire _4738;
    wire _4730;
    wire _4727;
    wire _4724;
    wire _4725;
    wire _4728;
    wire _4729;
    wire _4731;
    wire _4739;
    wire _4741;
    wire _4743;
    wire _4745;
    wire _4747;
    wire _150;
    reg f_lane0_out;
    wire _3827;
    wire _3828;
    wire _2095;
    wire _2092;
    wire [13:0] _2083;
    wire [15:0] _2084;
    wire [14:0] _2080;
    wire [15:0] _2081;
    wire [15:0] _2085;
    wire [14:0] _2077;
    wire [15:0] _2078;
    wire _2075;
    wire [15:0] _2086;
    reg [15:0] _2089;
    wire _2090;
    wire _2074;
    wire _2091;
    wire _2093;
    wire _2096;
    wire _2119;
    wire _3823;
    wire _3824;
    wire _3820;
    wire _3818;
    wire _6327;
    wire _6328;
    wire _6329;
    wire [1:0] _6332;
    wire _6320;
    wire _6321;
    wire _6322;
    wire _6323;
    wire [1:0] _6325;
    wire [2:0] _6306;
    wire [2:0] _6303;
    wire _6299;
    wire _6297;
    wire _6298;
    wire _6300;
    wire [2:0] _6304;
    wire _6295;
    wire [2:0] _6307;
    wire _6308;
    wire [2:0] _6289;
    wire _6285;
    wire _6283;
    wire _6284;
    wire _6286;
    wire [2:0] _6290;
    wire _6281;
    wire [2:0] _6292;
    wire _6293;
    wire _6309;
    wire _6310;
    wire _6311;
    wire _6277;
    wire _6275;
    wire _6278;
    wire [15:0] _6270;
    wire _6271;
    wire _6268;
    wire _6272;
    wire _6266;
    wire _6267;
    wire _6273;
    wire _6279;
    wire _6312;
    wire [1:0] _6314;
    wire [1:0] _6316;
    wire [1:0] _6262;
    wire _6256;
    wire [1:0] _6258;
    wire [1:0] _6260;
    wire [1:0] _6263;
    wire _4778;
    wire _4779;
    wire _151;
    reg _4750;
    wire _4791;
    wire _4789;
    wire _4790;
    reg _4792;
    wire _4793;
    wire _4794;
    wire _4786;
    wire _4783;
    wire _4780;
    wire _4781;
    wire _4784;
    wire _4785;
    wire _4787;
    wire _4795;
    wire _4797;
    wire _4799;
    wire _4801;
    wire _4803;
    wire _152;
    reg f_lane1_out;
    wire _3866;
    wire _3867;
    wire _3862;
    wire _3863;
    wire _3859;
    wire _3857;
    wire _3855;
    wire _3856;
    wire _3858;
    wire _3860;
    wire _3864;
    wire _3865;
    wire _3868;
    wire [1:0] _6265;
    wire _1702;
    wire _1699;
    wire [13:0] _1690;
    wire [15:0] _1691;
    wire [14:0] _1687;
    wire [15:0] _1688;
    wire [15:0] _1692;
    wire [14:0] _1684;
    wire [15:0] _1685;
    wire _1682;
    wire [15:0] _1693;
    reg [15:0] _1696;
    wire _1697;
    wire _1681;
    wire _1698;
    wire _1673;
    wire [17:0] _1650;
    wire [18:0] _1646;
    wire [18:0] _1644;
    reg [18:0] _1647;
    wire _1648;
    wire _1649;
    wire [18:0] _1651;
    wire [17:0] _1642;
    wire _1640;
    wire _1641;
    wire [18:0] _1643;
    wire _1652;
    wire [17:0] _1637;
    wire _1632;
    wire _1631;
    wire _1633;
    wire [16:0] _1627;
    wire _1620;
    wire [1:0] _1621;
    wire [3:0] _1622;
    wire [7:0] _1623;
    wire [15:0] _1624;
    wire [16:0] _1625;
    wire [16:0] _1618;
    wire [16:0] _1626;
    wire _1611;
    wire _6204;
    wire _6201;
    wire _6202;
    wire _6203;
    wire _1676;
    wire _1677;
    wire [15:0] _1617;
    wire [15:0] _6187;
    wire [15:0] _6188;
    wire [15:0] _6189;
    wire [15:0] _6191;
    wire [15:0] _6193;
    wire _4850;
    wire [16:0] _4842;
    reg [16:0] _4845;
    wire [16:0] _4837;
    wire [16:0] _4836;
    wire [16:0] _4838;
    reg [16:0] _4841;
    wire _4814;
    wire _4815;
    wire [4:0] _4810;
    wire _4812;
    wire _4807;
    wire _4809;
    wire _4813;
    wire _4816;
    wire [7:0] _4817;
    wire [7:0] _4818;
    wire [7:0] _153;
    reg [7:0] _4806;
    wire [8:0] _4854;
    wire [7:0] _4856;
    wire [7:0] _4857;
    wire [7:0] _4858;
    wire [7:0] _4860;
    wire [7:0] _154;
    reg [7:0] _4827;
    wire [8:0] _4853;
    wire [8:0] _4855;
    wire _4861;
    wire _4862;
    wire _4863;
    wire _4865;
    wire _155;
    reg g_extra;
    wire [16:0] _4846;
    wire [16:0] _4832;
    wire _4847;
    wire _4830;
    wire _4829;
    wire _4831;
    wire _4848;
    wire _4851;
    wire _4828;
    wire _4852;
    wire [15:0] _6195;
    wire _4823;
    wire _6172;
    wire _6165;
    wire _3776;
    wire _3769;
    wire [2:0] _1738;
    wire [2:0] _6142;
    wire [2:0] _6143;
    wire [2:0] _6138;
    wire _6134;
    wire _6132;
    wire _6133;
    wire _6135;
    wire [2:0] _6139;
    wire _6130;
    wire [2:0] _6144;
    wire [2:0] _6145;
    wire [2:0] _6124;
    wire [2:0] _6125;
    wire [2:0] _6120;
    wire _6116;
    wire _6114;
    wire _6115;
    wire _6117;
    wire [2:0] _6121;
    wire _6112;
    wire [2:0] _6126;
    wire [7:0] _4885;
    wire [7:0] _4886;
    wire [7:0] _156;
    reg [7:0] g_lim;
    wire [15:0] _1760;
    wire _4894;
    wire _4895;
    wire [4:0] _4890;
    wire _4892;
    wire _4887;
    wire _4889;
    wire _4893;
    wire _4896;
    wire [7:0] _4897;
    wire [7:0] _4898;
    wire [7:0] _157;
    reg [7:0] _1754;
    wire _4906;
    wire _4907;
    wire [4:0] _4902;
    wire _4904;
    wire _4899;
    wire _4901;
    wire _4905;
    wire _4908;
    wire [7:0] _4909;
    wire [7:0] _4910;
    wire [7:0] _158;
    reg [7:0] _1751;
    wire [15:0] _1755;
    wire [14:0] _4184;
    wire [15:0] _4185;
    wire [15:0] _4911;
    wire [15:0] _4912;
    wire [15:0] _4913;
    wire [15:0] _4915;
    wire [15:0] _159;
    reg [15:0] g_sr;
    wire [3:0] _4877;
    wire _4923;
    wire _4924;
    wire [4:0] _4919;
    wire _4921;
    wire _4916;
    wire _4918;
    wire _4922;
    wire _4925;
    wire [7:0] _4926;
    wire [7:0] _4927;
    wire [7:0] _160;
    reg [7:0] _4875;
    wire [3:0] _4876;
    wire _4878;
    wire [3:0] _4879;
    wire [7:0] _4881;
    wire [7:0] _4871;
    wire [7:0] _4882;
    wire [15:0] _4883;
    wire _4884;
    wire _4953;
    wire [5:0] _4935;
    wire _4940;
    wire [9:0] _4931;
    wire _4933;
    wire _4929;
    wire _4928;
    wire _4930;
    wire _4934;
    wire _4941;
    wire _4943;
    wire _4944;
    wire _4945;
    wire _4946;
    wire _4947;
    wire _4949;
    wire _4951;
    wire _161;
    reg g_len_cap;
    wire _4954;
    wire _4956;
    wire _162;
    reg g_len_known;
    wire [15:0] _1761;
    wire [15:0] _6104;
    wire [15:0] _6105;
    wire [15:0] _6106;
    wire _6079;
    wire _4774;
    wire _4773;
    wire _4772;
    wire _4771;
    wire _4770;
    wire _4769;
    wire _4768;
    wire _4764;
    wire _4763;
    wire _4762;
    wire _4761;
    wire _4760;
    wire _4759;
    wire _4758;
    wire [7:0] _4960;
    wire [7:0] _163;
    reg [7:0] _4959;
    wire [7:0] _164;
    wire _4693;
    wire _4694;
    reg [7:0] _4695;
    wire _4687;
    wire _4688;
    reg [7:0] _4689;
    wire _4681;
    wire _4682;
    reg [7:0] _4683;
    wire _4675;
    wire _4676;
    reg [7:0] _4677;
    wire _4669;
    wire _4670;
    reg [7:0] _4671;
    wire _4663;
    wire _4664;
    reg [7:0] _4665;
    wire _4657;
    wire _4658;
    reg [7:0] _4659;
    wire _4651;
    wire _4652;
    reg [7:0] _4653;
    wire _4645;
    wire _4646;
    reg [7:0] _4647;
    wire _4639;
    wire _4640;
    reg [7:0] _4641;
    wire _4633;
    wire _4634;
    reg [7:0] _4635;
    wire _4627;
    wire _4628;
    reg [7:0] _4629;
    wire _4621;
    wire _4622;
    reg [7:0] _4623;
    wire _4615;
    wire _4616;
    reg [7:0] _4617;
    wire _4609;
    wire _4610;
    reg [7:0] _4611;
    wire _4603;
    wire _4604;
    reg [7:0] _4605;
    wire _4597;
    wire _4598;
    reg [7:0] _4599;
    wire _4591;
    wire _4592;
    reg [7:0] _4593;
    wire _4585;
    wire _4586;
    reg [7:0] _4587;
    wire _4579;
    wire _4580;
    reg [7:0] _4581;
    wire _4573;
    wire _4574;
    reg [7:0] _4575;
    wire _4567;
    wire _4568;
    reg [7:0] _4569;
    wire _4561;
    wire _4562;
    reg [7:0] _4563;
    wire _4555;
    wire _4556;
    reg [7:0] _4557;
    wire _4549;
    wire _4550;
    reg [7:0] _4551;
    wire _4543;
    wire _4544;
    reg [7:0] _4545;
    wire _4537;
    wire _4538;
    reg [7:0] _4539;
    wire _4531;
    wire _4532;
    reg [7:0] _4533;
    wire _4525;
    wire _4526;
    reg [7:0] _4527;
    wire _4519;
    wire _4520;
    reg [7:0] _4521;
    wire _4513;
    wire _4514;
    reg [7:0] _4515;
    wire [4:0] _4962;
    wire [4:0] _4963;
    wire [4:0] _165;
    reg [4:0] _4505;
    wire _4507;
    wire _4508;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4971;
    wire [7:0] _4969;
    wire [7:0] _4972;
    wire [7:0] _166;
    reg [7:0] _4968;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5013;
    wire [7:0] _4980;
    wire [7:0] _4978;
    wire [7:0] _4981;
    wire [7:0] _167;
    reg [7:0] _4977;
    wire [6:0] _4998;
    wire [7:0] _4999;
    wire [6:0] _4996;
    wire _4994;
    wire _4993;
    wire _4992;
    wire _4991;
    wire _4990;
    wire _4989;
    wire _4988;
    wire _4987;
    wire [2:0] _4985;
    wire [2:0] _4984;
    wire [2:0] _4983;
    wire [2:0] _4982;
    reg [2:0] _4986;
    reg _4995;
    wire [7:0] _4997;
    reg [7:0] _5000;
    wire [7:0] _5001;
    wire [7:0] _168;
    reg [7:0] f_rx_sr;
    wire _4979;
    wire _5005;
    wire _4973;
    wire _4974;
    wire _5003;
    wire [1:0] _3655;
    wire [1:0] _3654;
    wire [1:0] _3653;
    wire [1:0] _3652;
    reg [1:0] _3656;
    wire [1:0] _3658;
    wire _3660;
    wire _3661;
    reg f_eng_push;
    wire _3670;
    wire _3667;
    wire _3668;
    wire _3666;
    wire _3669;
    wire _3671;
    wire _5006;
    wire _169;
    reg _3651;
    wire [7:0] _5012;
    wire _4970;
    wire _5010;
    wire _3610;
    wire _3611;
    wire _3612;
    wire _4964;
    wire _4965;
    wire _5008;
    wire _5011;
    wire _170;
    reg _3609;
    wire _3615;
    wire _3614;
    wire _3616;
    wire [7:0] _5014;
    wire [7:0] _5015;
    wire [7:0] _171;
    wire [7:0] _172;
    wire _4479;
    wire _4480;
    wire [7:0] _5016;
    wire [7:0] _173;
    reg [7:0] _4494;
    wire [7:0] _4495;
    reg [7:0] _4509;
    wire [4:0] _5827;
    wire _5824;
    wire _3778;
    wire _3779;
    wire _3780;
    wire _3781;
    wire _3762;
    wire _3763;
    wire _3764;
    wire _3760;
    wire _3753;
    wire [2:0] _2131;
    wire [2:0] _5431;
    wire [2:0] _5432;
    wire [2:0] _5427;
    wire _5423;
    wire _5421;
    wire _5422;
    wire _5424;
    wire [2:0] _5428;
    wire _5419;
    wire [2:0] _5433;
    wire [2:0] _5434;
    wire [2:0] _5413;
    wire [2:0] _5414;
    wire [2:0] _5409;
    wire _5405;
    wire _5403;
    wire _5404;
    wire _5406;
    wire [2:0] _5410;
    wire _5401;
    wire [2:0] _5415;
    wire [7:0] _5036;
    wire [7:0] _5037;
    wire [7:0] _174;
    reg [7:0] g_lim_0;
    wire [15:0] _2153;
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
    wire [7:0] _175;
    reg [7:0] _2147;
    wire _5057;
    wire _5058;
    wire [4:0] _5053;
    wire _5055;
    wire _5050;
    wire _5052;
    wire _5056;
    wire _5059;
    wire [7:0] _5060;
    wire [7:0] _5061;
    wire [7:0] _176;
    reg [7:0] _2144;
    wire [15:0] _2148;
    wire [14:0] _4324;
    wire [15:0] _4325;
    wire [15:0] _5062;
    wire [15:0] _5063;
    wire [15:0] _5064;
    wire [15:0] _5066;
    wire [15:0] _177;
    reg [15:0] g_sr_0;
    wire [3:0] _5028;
    wire _5074;
    wire _5075;
    wire [4:0] _5070;
    wire _5072;
    wire _5067;
    wire _5069;
    wire _5073;
    wire _5076;
    wire [7:0] _5077;
    wire [7:0] _5078;
    wire [7:0] _178;
    reg [7:0] _5026;
    wire [3:0] _5027;
    wire _5029;
    wire [3:0] _5030;
    wire [7:0] _5032;
    wire [5:0] _2165;
    wire [7:0] _5022;
    wire [7:0] _5033;
    wire [15:0] _5034;
    wire _5035;
    wire _5104;
    wire [5:0] _5086;
    wire _5091;
    wire [9:0] _5082;
    wire _5084;
    wire _5080;
    wire _5079;
    wire _5081;
    wire _5085;
    wire _5092;
    wire _5094;
    wire _5095;
    wire _5096;
    wire _5097;
    wire _5098;
    wire _5100;
    wire _5102;
    wire _179;
    reg g_len_cap_0;
    wire _5105;
    wire _5107;
    wire _180;
    reg g_len_known_0;
    wire [15:0] _2154;
    wire [15:0] _5393;
    wire [15:0] _5394;
    wire [15:0] _5395;
    wire _5368;
    wire _4718;
    wire _4717;
    wire _4716;
    wire _4715;
    wire _4714;
    wire _4713;
    wire _4712;
    wire _4708;
    wire _4707;
    wire _4706;
    wire _4705;
    wire _4704;
    wire _4703;
    wire _4702;
    wire [7:0] _2803;
    wire [7:0] _2802;
    wire [7:0] _2801;
    wire [7:0] _2800;
    wire [7:0] _2799;
    wire [7:0] _2798;
    wire [7:0] _2797;
    wire [7:0] _2796;
    wire [7:0] _2795;
    wire [7:0] _2794;
    wire [7:0] _2793;
    wire [7:0] _2792;
    wire [7:0] _2791;
    wire [7:0] _2790;
    wire [7:0] _2789;
    wire [7:0] _2788;
    reg [11:0] _2304;
    wire [11:0] _2467;
    wire [11:0] _5108;
    wire [11:0] _5109;
    wire [11:0] _181;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2468;
    wire [11:0] _2464;
    wire [11:0] _5110;
    wire [11:0] _5111;
    wire [11:0] _182;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2465;
    wire [11:0] _5112;
    wire [11:0] _183;
    reg [11:0] _2303;
    wire [11:0] _2466;
    wire [11:0] _2469;
    wire [11:0] _2470;
    wire [3:0] _5113;
    wire [3:0] _184;
    reg [3:0] _2787;
    reg [7:0] _2804;
    wire [7:0] _5117;
    wire [7:0] _185;
    reg [7:0] _5116;
    wire [7:0] _186;
    wire _4487;
    wire _4488;
    wire [7:0] _4697;
    wire _187;
    wire _3758;
    wire _3756;
    wire _3757;
    wire _3759;
    wire [7:0] _4699;
    wire [6:0] _2290;
    wire [7:0] _2291;
    wire [6:0] _2270;
    wire [7:0] _2289;
    wire [7:0] _2292;
    wire [7:0] _5122;
    wire [7:0] _5123;
    wire [7:0] _5124;
    wire [7:0] _5125;
    wire [7:0] _5118;
    wire [7:0] _5119;
    wire [7:0] _5120;
    wire [7:0] _5121;
    wire [7:0] _5126;
    wire [7:0] _188;
    reg [7:0] g_byte;
    wire [7:0] _4700;
    wire _4701;
    wire [7:0] _4709;
    wire _2269;
    wire [7:0] _4710;
    wire _4711;
    wire [2:0] _5134;
    wire [2:0] _5135;
    wire [2:0] _5136;
    wire [2:0] _5137;
    wire [2:0] _5138;
    wire [2:0] _5128;
    wire [2:0] _5129;
    wire [2:0] _5130;
    wire [2:0] _5131;
    wire [2:0] _5132;
    wire [2:0] _5139;
    wire [2:0] _5141;
    wire [2:0] _189;
    reg [2:0] g_bitpos;
    reg _4719;
    wire _4413;
    wire _5152;
    wire _5153;
    wire [4:0] _5148;
    wire _5150;
    wire _5145;
    wire _5147;
    wire _5151;
    wire _5154;
    wire [7:0] _5155;
    wire [7:0] _5156;
    wire [7:0] _190;
    reg [7:0] _5144;
    wire _5167;
    wire _5168;
    wire [4:0] _5163;
    wire _5165;
    wire _5160;
    wire _5162;
    wire _5166;
    wire _5169;
    wire [7:0] _5170;
    wire [7:0] _5171;
    wire [7:0] _191;
    reg [7:0] _5159;
    wire _5182;
    wire _5183;
    wire [4:0] _5178;
    wire _5180;
    wire _5175;
    wire _5177;
    wire _5181;
    wire _5184;
    wire [7:0] _5185;
    wire [7:0] _5186;
    wire [7:0] _192;
    reg [7:0] _5174;
    wire _5197;
    wire _5198;
    wire [4:0] _5193;
    wire _5195;
    wire _5190;
    wire _5192;
    wire _5196;
    wire _5199;
    wire [7:0] _5200;
    wire [7:0] _5201;
    wire [7:0] _193;
    reg [7:0] _5189;
    wire [31:0] _5362;
    wire [30:0] _5355;
    wire [31:0] _5357;
    wire _5348;
    wire _5349;
    wire [31:0] _5351;
    wire [30:0] _5345;
    wire [31:0] _5347;
    wire [31:0] _5352;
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
    wire [7:0] _194;
    reg [7:0] _5089;
    wire [5:0] _5090;
    wire [5:0] _5341;
    wire _5342;
    wire _5343;
    wire [9:0] _5336;
    wire _5338;
    wire _5339;
    wire _5221;
    wire _5222;
    wire [4:0] _5217;
    wire _5219;
    wire _5214;
    wire _5216;
    wire _5220;
    wire _5223;
    wire [7:0] _5224;
    wire [7:0] _5225;
    wire [7:0] _195;
    reg [7:0] _2164;
    wire _4319;
    wire _5335;
    wire _5340;
    wire _5344;
    wire [31:0] _5353;
    wire [31:0] _5354;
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
    wire [7:0] _196;
    reg [7:0] _5228;
    wire [5:0] _5255;
    wire [5:0] _5250;
    wire [5:0] _5251;
    wire [5:0] _5252;
    wire [5:0] _5253;
    wire [5:0] _5244;
    wire [5:0] _5245;
    wire [5:0] _5246;
    wire [5:0] _5247;
    wire [5:0] _5248;
    wire [5:0] _5254;
    wire [5:0] _5256;
    wire [5:0] _5258;
    wire [5:0] _197;
    reg [5:0] g_left;
    wire _2204;
    wire _2205;
    wire _4406;
    wire _4405;
    wire _4407;
    wire _4408;
    wire [31:0] _5358;
    wire _2134;
    wire [31:0] _5359;
    wire [31:0] _5360;
    wire _5269;
    wire _5270;
    wire [4:0] _5265;
    wire _5267;
    wire _5262;
    wire _5264;
    wire _5268;
    wire _5271;
    wire [7:0] _5272;
    wire [7:0] _5273;
    wire [7:0] _198;
    reg [7:0] _5261;
    wire _5284;
    wire _5285;
    wire [4:0] _5280;
    wire _5282;
    wire _5277;
    wire _5279;
    wire _5283;
    wire _5286;
    wire [7:0] _5287;
    wire [7:0] _5288;
    wire [7:0] _199;
    reg [7:0] _5276;
    wire _5299;
    wire _5300;
    wire [4:0] _5295;
    wire _5297;
    wire _5292;
    wire _5294;
    wire _5298;
    wire _5301;
    wire [7:0] _5302;
    wire [7:0] _5303;
    wire [7:0] _200;
    reg [7:0] _5291;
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
    wire [7:0] _201;
    reg [7:0] _5306;
    wire [31:0] _5328;
    wire _5325;
    wire _5326;
    wire [31:0] _5329;
    wire [30:0] _5322;
    wire [31:0] _5324;
    wire [31:0] _5330;
    wire [30:0] _5319;
    wire [31:0] _5321;
    wire [31:0] _5331;
    wire [31:0] _5332;
    wire [31:0] _5333;
    wire [31:0] _5334;
    wire [31:0] _5361;
    wire [31:0] _5363;
    wire [31:0] _5365;
    wire [31:0] _202;
    reg [31:0] g_crc;
    wire _4412;
    wire _4414;
    wire _4720;
    wire _4721;
    wire _5366;
    wire _5367;
    wire _5369;
    wire _5371;
    wire _203;
    reg g_last;
    wire _3841;
    wire _3838;
    wire _3842;
    wire _5373;
    wire _5374;
    wire _5375;
    wire _5377;
    wire _204;
    reg g_prev;
    wire _2287;
    wire _5378;
    wire _5379;
    wire _205;
    reg _2283;
    wire _2279;
    wire _5381;
    wire _5383;
    wire _5385;
    wire _206;
    reg _2277;
    wire _2273;
    wire _2274;
    wire _2278;
    wire _2280;
    wire _2284;
    wire _2272;
    wire _2288;
    wire _3843;
    wire _3844;
    wire _3845;
    wire [15:0] _5396;
    wire [15:0] _5387;
    wire [15:0] _5388;
    wire [15:0] _5389;
    wire [15:0] _5390;
    wire [15:0] _5391;
    wire [15:0] _5397;
    wire [15:0] _5399;
    wire [15:0] _207;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2199;
    wire _2206;
    wire [2:0] _5416;
    wire [2:0] _5417;
    wire [2:0] _5435;
    wire [2:0] _5437;
    wire [2:0] _208;
    reg [2:0] g_run;
    wire _2132;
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
    wire [7:0] _209;
    reg [7:0] _2123;
    wire [1:0] _2124;
    wire _2126;
    wire _2127;
    wire _2133;
    wire _3750;
    wire _3751;
    wire _3754;
    wire _2116;
    wire _2117;
    reg _2113;
    wire _2114;
    wire _2106;
    wire _2105;
    wire _2104;
    wire _2103;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire [2:0] _2098;
    reg _2107;
    reg _2110;
    wire _2115;
    wire _2097;
    wire _2118;
    wire _2194;
    wire _2191;
    wire _2066;
    wire [17:0] _2043;
    wire [18:0] _2037;
    reg [18:0] _2040;
    wire _2041;
    wire _2042;
    wire [18:0] _2044;
    wire [17:0] _2035;
    wire _2033;
    wire _2034;
    wire [18:0] _2036;
    wire _2045;
    wire [17:0] _2030;
    wire _2025;
    wire _2024;
    wire _2026;
    wire [16:0] _2020;
    wire _2013;
    wire [1:0] _2014;
    wire [3:0] _2015;
    wire [7:0] _2016;
    wire [15:0] _2017;
    wire [16:0] _2018;
    wire [16:0] _2011;
    wire [16:0] _2019;
    wire _2004;
    wire _5530;
    wire _5527;
    wire _5528;
    wire _5529;
    wire _2069;
    wire _2070;
    wire [15:0] _2010;
    wire [15:0] _5513;
    wire [15:0] _5514;
    wire [15:0] _5515;
    wire [15:0] _5517;
    wire [15:0] _5519;
    wire _5496;
    wire [16:0] _5488;
    reg [16:0] _5491;
    wire [16:0] _5482;
    wire [16:0] _5484;
    reg [16:0] _5487;
    wire _5460;
    wire _5461;
    wire [4:0] _5456;
    wire _5458;
    wire _5453;
    wire _5455;
    wire _5459;
    wire _5462;
    wire [7:0] _5463;
    wire [7:0] _5464;
    wire [7:0] _210;
    reg [7:0] _5452;
    wire [8:0] _5500;
    wire [7:0] _5502;
    wire [7:0] _5503;
    wire [7:0] _5504;
    wire [7:0] _5506;
    wire [7:0] _211;
    reg [7:0] _5473;
    wire [8:0] _5499;
    wire [8:0] _5501;
    wire _5507;
    wire _5508;
    wire _5509;
    wire _5511;
    wire _212;
    reg g_extra_0;
    wire [16:0] _5492;
    wire [16:0] _5478;
    wire _5493;
    wire _2072;
    wire _2073;
    wire _5476;
    wire _5475;
    wire _5477;
    wire _5494;
    wire _5497;
    wire _5474;
    wire _5498;
    wire [15:0] _5521;
    wire _5469;
    wire _5466;
    wire _5465;
    wire _5467;
    wire _5468;
    wire _5470;
    wire [15:0] _5522;
    wire [15:0] _5524;
    wire [15:0] _213;
    reg [15:0] g_ph;
    wire _2068;
    wire _1998;
    wire _1997;
    wire _1996;
    wire _1995;
    wire _1994;
    wire _1993;
    wire _1992;
    wire _1991;
    reg _1999;
    reg _2002;
    wire _2003;
    wire _2022;
    wire _2023;
    wire _2071;
    wire [17:0] _2062;
    wire _2060;
    wire _2061;
    wire [18:0] _2063;
    wire [17:0] _2058;
    wire [14:0] _2049;
    wire [15:0] _2050;
    reg [15:0] _2053;
    wire [18:0] _2055;
    wire _2056;
    wire _2057;
    wire [18:0] _2059;
    wire _2064;
    wire _5525;
    wire _5526;
    wire _5531;
    wire _5533;
    wire _214;
    reg g_hoff;
    wire _2005;
    wire [16:0] _2021;
    wire [18:0] _2027;
    wire _2028;
    wire _2029;
    wire [18:0] _2031;
    wire [17:0] _1986;
    wire [18:0] _1979;
    wire _5541;
    wire _5542;
    wire [4:0] _5537;
    wire _5539;
    wire _5534;
    wire _5536;
    wire _5540;
    wire _5543;
    wire [7:0] _5544;
    wire [7:0] _5545;
    wire [7:0] _215;
    reg [7:0] _1970;
    wire _5553;
    wire _5554;
    wire [4:0] _5549;
    wire _5551;
    wire _5546;
    wire _5548;
    wire _5552;
    wire _5555;
    wire [7:0] _5556;
    wire [7:0] _5557;
    wire [7:0] _216;
    reg [7:0] _1967;
    wire [15:0] _1971;
    wire [14:0] _1972;
    wire [15:0] _1973;
    wire [18:0] _1974;
    wire [16:0] _1975;
    wire [18:0] _1977;
    wire [18:0] _1980;
    reg [18:0] _1983;
    wire _1984;
    wire _1985;
    wire [18:0] _1987;
    wire _2032;
    wire _2046;
    wire _748;
    wire _1961;
    wire _1960;
    wire _1962;
    wire _2047;
    wire _2065;
    wire _2067;
    wire _2190;
    wire _2192;
    wire _2195;
    wire [1:0] _1954;
    wire _1956;
    wire _1957;
    wire _1958;
    wire _1950;
    reg _1947;
    wire _1940;
    wire _1939;
    wire _1938;
    wire _1937;
    wire _1936;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _5565;
    wire _5566;
    wire [4:0] _5561;
    wire _5563;
    wire _5558;
    wire _5560;
    wire _5564;
    wire _5567;
    wire [7:0] _5568;
    wire [7:0] _5569;
    wire [7:0] _217;
    reg [7:0] _1931;
    wire [2:0] _1932;
    reg _1941;
    reg _1944;
    wire _1948;
    wire _1949;
    wire _1951;
    wire _1959;
    wire _2196;
    wire _1928;
    wire _2197;
    wire _2188;
    wire _5808;
    wire _2414;
    wire _5640;
    wire _5641;
    wire _5637;
    wire _5638;
    wire _5642;
    wire _5644;
    wire _1519;
    wire [11:0] _5595;
    wire [11:0] _5596;
    wire [11:0] _5597;
    wire [11:0] _5598;
    wire [11:0] _5584;
    wire [11:0] _5585;
    wire [11:0] _5599;
    wire [11:0] _218;
    reg [11:0] _5579;
    wire [11:0] _5603;
    wire [11:0] _5604;
    wire [7:0] _5580;
    wire [15:0] _5581;
    wire [11:0] _5582;
    wire [11:0] _5600;
    wire [11:0] _5601;
    wire [11:0] _5602;
    wire [11:0] _5605;
    wire [11:0] _219;
    reg [11:0] _1506;
    wire [12:0] _1507;
    wire _1513;
    wire _1514;
    wire _5611;
    wire _5612;
    wire _5607;
    wire _5609;
    wire _5613;
    wire _220;
    reg _1503;
    wire _5617;
    wire _221;
    reg _5616;
    wire _5618;
    wire _5619;
    wire _222;
    reg _2781;
    wire _5620;
    wire _223;
    wire _1515;
    wire _1516;
    wire _1517;
    wire _5624;
    wire _5625;
    wire _5622;
    wire _5626;
    wire _224;
    reg _5592;
    wire _5593;
    wire _5588;
    wire _5586;
    wire _5589;
    wire _5594;
    wire _5633;
    wire _5634;
    wire _1492;
    wire _1493;
    wire _5629;
    wire _5575;
    wire _5571;
    wire _5572;
    wire _5573;
    wire _5576;
    wire _5631;
    wire _5635;
    wire _225;
    reg _1500;
    wire _1518;
    wire _1520;
    wire _5646;
    wire _5648;
    wire _226;
    reg _2451;
    wire _2446;
    wire _2447;
    wire _2443;
    wire _2444;
    wire _2445;
    wire _2448;
    wire f_pkt_gh;
    wire _5788;
    wire _5786;
    wire _5780;
    wire _2438;
    wire _2439;
    wire _1885;
    wire _1886;
    wire [12:0] _1880;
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
    wire [7:0] _227;
    reg [7:0] _1876;
    wire _5668;
    wire _5669;
    wire [4:0] _5664;
    wire _5666;
    wire _5661;
    wire _5663;
    wire _5667;
    wire _5670;
    wire [7:0] _5671;
    wire [7:0] _5672;
    wire [7:0] _228;
    reg [7:0] _1873;
    wire [15:0] _1877;
    wire [11:0] _1878;
    wire [12:0] _1879;
    wire [12:0] f_pkt_addr1;
    wire _1882;
    wire _1883;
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
    wire [7:0] _229;
    reg [7:0] _1867;
    wire [15:0] _1868;
    wire [11:0] _1869;
    wire [11:0] _5698;
    wire [11:0] _5695;
    wire _5693;
    wire [11:0] _5696;
    wire _1858;
    wire f_pkt_wr1;
    wire _5686;
    wire _5688;
    wire _5690;
    wire _230;
    reg f_pkt_wv1;
    wire _1837;
    wire _1860;
    wire _1832;
    wire _1826;
    wire [2:0] _1820;
    wire _1815;
    wire g_tx_bit_0;
    wire _1816;
    wire _1817;
    wire _1818;
    wire [2:0] _1821;
    wire _1823;
    wire _1824;
    wire _1785;
    wire _1825;
    wire _1827;
    reg _1830;
    wire _1781;
    wire _1782;
    wire _1831;
    wire f_pkt_push1;
    wire _1861;
    wire f_pkt_acc1;
    wire [11:0] _5699;
    wire [11:0] _5701;
    wire [11:0] _231;
    reg [11:0] _1864;
    wire _1870;
    wire _1884;
    wire _1887;
    wire _5708;
    wire _5710;
    wire _5712;
    wire _232;
    reg _2434;
    wire _2435;
    wire _2430;
    wire _5714;
    wire _5716;
    wire _233;
    reg _2423;
    wire _2419;
    wire _2420;
    wire _2424;
    wire _2426;
    wire _2431;
    wire _2436;
    wire f_pkt_tx_req1;
    wire _2440;
    wire _2259;
    wire _2260;
    wire [12:0] _2254;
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
    wire [7:0] _234;
    reg [7:0] _2250;
    wire _5736;
    wire _5737;
    wire [4:0] _5732;
    wire _5734;
    wire _5729;
    wire _5731;
    wire _5735;
    wire _5738;
    wire [7:0] _5739;
    wire [7:0] _5740;
    wire [7:0] _235;
    reg [7:0] _2247;
    wire [15:0] _2251;
    wire [11:0] _2252;
    wire [12:0] _2253;
    wire [12:0] f_pkt_addr0;
    wire _2256;
    wire _2257;
    wire _5748;
    wire _5749;
    wire [4:0] _5744;
    wire _5746;
    wire _5741;
    wire _5743;
    wire _5747;
    wire _5750;
    wire [7:0] _5751;
    wire [7:0] _5752;
    wire [7:0] _236;
    reg [7:0] _2241;
    wire [15:0] _2242;
    wire [11:0] _2243;
    wire [11:0] _5760;
    wire [11:0] _5757;
    wire _5755;
    wire [11:0] _5758;
    wire [11:0] _5761;
    wire [11:0] _5763;
    wire [11:0] _237;
    reg [11:0] _2238;
    wire _2244;
    wire _2258;
    wire _2261;
    wire _2409;
    wire _2404;
    wire _2399;
    wire _5771;
    wire _5773;
    wire _238;
    reg _2397;
    wire _2393;
    wire _2394;
    wire _2398;
    wire _2400;
    wire _2405;
    wire _2410;
    wire f_pkt_tx_req0;
    wire _2416;
    wire _2417;
    wire _2418;
    wire f_pkt_g1;
    wire [1:0] _5776;
    wire [1:0] _5778;
    wire [1:0] _239;
    reg [1:0] _1856;
    wire _2232;
    wire _1852;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2230;
    wire _2234;
    wire _2225;
    wire f_pkt_push0;
    wire _2235;
    wire f_pkt_acc0;
    wire _5782;
    wire _5784;
    wire _240;
    reg f_pkt_wv0;
    wire _2412;
    wire _2413;
    wire _5785;
    wire _5787;
    wire _5789;
    wire _5791;
    wire _241;
    reg _1840;
    wire _2391;
    wire _1842;
    wire f_fetch_rd;
    wire _1844;
    wire _1851;
    wire _2390;
    wire _2392;
    wire f_pkt_g0;
    wire _5792;
    wire _5794;
    wire _5796;
    wire _242;
    reg _2408;
    wire _5801;
    wire _5797;
    wire _5798;
    wire _5799;
    wire _5803;
    wire _5754;
    wire _5805;
    wire _5767;
    wire _5765;
    wire _5768;
    wire _5769;
    wire _5807;
    wire _243;
    reg _2403;
    wire _5809;
    wire _244;
    wire _2183;
    wire _5817;
    wire _5818;
    wire [4:0] _5813;
    wire _5815;
    wire _5810;
    wire _5812;
    wire _5816;
    wire _5819;
    wire [7:0] _5820;
    wire [7:0] _5821;
    wire [7:0] _245;
    reg [7:0] _2181;
    wire _2182;
    wire _2184;
    wire _1953;
    wire _2185;
    wire _2186;
    wire _2187;
    wire _2189;
    wire _2198;
    wire _3755;
    wire _3761;
    wire _3765;
    wire _3782;
    wire _3747;
    wire _3745;
    wire _3748;
    wire _5822;
    wire _5823;
    wire _246;
    wire _5825;
    wire [4:0] _5828;
    wire [4:0] _247;
    reg [4:0] _4491;
    reg [7:0] _4696;
    wire _4751;
    wire _4752;
    wire [7:0] _4753;
    wire _248;
    wire _3774;
    wire _3772;
    wire _3773;
    wire _3775;
    wire [7:0] _4755;
    wire [6:0] _1916;
    wire [7:0] _1917;
    wire [6:0] _1896;
    wire [7:0] _1915;
    wire [7:0] _1918;
    wire [7:0] _5833;
    wire [7:0] _5834;
    wire [7:0] _5835;
    wire [7:0] _5836;
    wire [7:0] _5829;
    wire [7:0] _5830;
    wire [7:0] _5831;
    wire [7:0] _5832;
    wire [7:0] _5837;
    wire [7:0] _249;
    reg [7:0] g_byte_0;
    wire [7:0] _4756;
    wire _4757;
    wire [7:0] _4765;
    wire _1895;
    wire [7:0] _4766;
    wire _4767;
    wire [2:0] _5845;
    wire [5:0] _1772;
    wire [5:0] _1768;
    wire _1773;
    wire _1774;
    wire [9:0] _1764;
    wire _1766;
    wire _1767;
    wire _1775;
    wire _1776;
    wire [2:0] _5846;
    wire [2:0] _5847;
    wire [2:0] _5848;
    wire [2:0] _5849;
    wire [2:0] _5839;
    wire [2:0] _5840;
    wire [2:0] _5841;
    wire [2:0] _5842;
    wire [2:0] _5843;
    wire [2:0] _5850;
    wire [2:0] _5852;
    wire [2:0] _250;
    reg [2:0] g_bitpos_0;
    reg _4775;
    wire _4273;
    wire _5863;
    wire _5864;
    wire [4:0] _5859;
    wire _5861;
    wire _5856;
    wire _5858;
    wire _5862;
    wire _5865;
    wire [7:0] _5866;
    wire [7:0] _5867;
    wire [7:0] _251;
    reg [7:0] _5855;
    wire _5878;
    wire _5879;
    wire [4:0] _5874;
    wire _5876;
    wire _5871;
    wire _5873;
    wire _5877;
    wire _5880;
    wire [7:0] _5881;
    wire [7:0] _5882;
    wire [7:0] _252;
    reg [7:0] _5870;
    wire _5893;
    wire _5894;
    wire [4:0] _5889;
    wire _5891;
    wire _5886;
    wire _5888;
    wire _5892;
    wire _5895;
    wire [7:0] _5896;
    wire [7:0] _5897;
    wire [7:0] _253;
    reg [7:0] _5885;
    wire _5908;
    wire _5909;
    wire [4:0] _5904;
    wire _5906;
    wire _5901;
    wire _5903;
    wire _5907;
    wire _5910;
    wire [7:0] _5911;
    wire [7:0] _5912;
    wire [7:0] _254;
    reg [7:0] _5900;
    wire [31:0] _6073;
    wire [30:0] _6066;
    wire [31:0] _6068;
    wire _6059;
    wire _6060;
    wire [31:0] _6062;
    wire [30:0] _6056;
    wire [31:0] _6058;
    wire [31:0] _6063;
    wire _5920;
    wire _5921;
    wire [4:0] _5916;
    wire _5918;
    wire _5913;
    wire _5915;
    wire _5919;
    wire _5922;
    wire [7:0] _5923;
    wire [7:0] _5924;
    wire [7:0] _255;
    reg [7:0] _4938;
    wire [5:0] _4939;
    wire [5:0] _6052;
    wire _6053;
    wire _6054;
    wire [9:0] _6047;
    wire _6049;
    wire _6050;
    wire _5932;
    wire _5933;
    wire [4:0] _5928;
    wire _5930;
    wire _5925;
    wire _5927;
    wire _5931;
    wire _5934;
    wire [7:0] _5935;
    wire [7:0] _5936;
    wire [7:0] _256;
    reg [7:0] _1771;
    wire _4179;
    wire _6046;
    wire _6051;
    wire _6055;
    wire [31:0] _6064;
    wire _1742;
    wire _1763;
    wire [31:0] _6065;
    wire _5947;
    wire _5948;
    wire [4:0] _5943;
    wire _5945;
    wire _5940;
    wire _5942;
    wire _5946;
    wire _5949;
    wire [7:0] _5950;
    wire [7:0] _5951;
    wire [7:0] _257;
    reg [7:0] _5939;
    wire [5:0] _5966;
    wire [5:0] _5961;
    wire [5:0] _5962;
    wire [5:0] _5963;
    wire [5:0] _5964;
    wire [5:0] _5955;
    wire [5:0] _5956;
    wire [5:0] _5957;
    wire [5:0] _5958;
    wire [5:0] _5959;
    wire [5:0] _5965;
    wire [5:0] _5967;
    wire [5:0] _5969;
    wire [5:0] _258;
    reg [5:0] g_left_0;
    wire _1811;
    wire _1812;
    wire _4266;
    wire _4265;
    wire _4267;
    wire _4268;
    wire [31:0] _6069;
    wire _1741;
    wire [31:0] _6070;
    wire [31:0] _6071;
    wire _5980;
    wire _5981;
    wire [4:0] _5976;
    wire _5978;
    wire _5973;
    wire _5975;
    wire _5979;
    wire _5982;
    wire [7:0] _5983;
    wire [7:0] _5984;
    wire [7:0] _259;
    reg [7:0] _5972;
    wire _5995;
    wire _5996;
    wire [4:0] _5991;
    wire _5993;
    wire _5988;
    wire _5990;
    wire _5994;
    wire _5997;
    wire [7:0] _5998;
    wire [7:0] _5999;
    wire [7:0] _260;
    reg [7:0] _5987;
    wire _6010;
    wire _6011;
    wire [4:0] _6006;
    wire _6008;
    wire _6003;
    wire _6005;
    wire _6009;
    wire _6012;
    wire [7:0] _6013;
    wire [7:0] _6014;
    wire [7:0] _261;
    reg [7:0] _6002;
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
    wire [7:0] _262;
    reg [7:0] _6017;
    wire [31:0] _6039;
    wire _6036;
    wire _6037;
    wire [31:0] _6040;
    wire [30:0] _6033;
    wire [31:0] _6035;
    wire [31:0] _6041;
    wire [30:0] _6030;
    wire [31:0] _6032;
    wire [31:0] _6042;
    wire [31:0] _6043;
    wire [31:0] _6044;
    wire [31:0] _6045;
    wire [31:0] _6072;
    wire [31:0] _6074;
    wire [31:0] _6076;
    wire [31:0] _263;
    reg [31:0] g_crc_0;
    wire _4272;
    wire _4274;
    wire _4776;
    wire _4777;
    wire _6077;
    wire _6078;
    wire _6080;
    wire _6082;
    wire _264;
    reg g_last_0;
    wire _3880;
    wire _3877;
    wire _3881;
    wire _6084;
    wire _6085;
    wire _6086;
    wire _6088;
    wire _265;
    reg g_prev_0;
    wire _1913;
    wire _6089;
    wire _6090;
    wire _266;
    reg _1909;
    wire _1905;
    wire _6092;
    wire _6094;
    wire _6096;
    wire _267;
    reg _1903;
    wire _1899;
    wire _1900;
    wire _1904;
    wire _1906;
    wire _1910;
    wire _1898;
    wire _1914;
    wire _3882;
    wire _3883;
    wire _3884;
    wire [15:0] _6107;
    wire [15:0] _6098;
    wire [15:0] _6099;
    wire [15:0] _6100;
    wire [15:0] _6101;
    wire [15:0] _6102;
    wire [15:0] _6108;
    wire [15:0] _6110;
    wire [15:0] _268;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1806;
    wire _1813;
    wire [2:0] _6127;
    wire [2:0] _6128;
    wire [2:0] _6146;
    wire [2:0] _6148;
    wire [2:0] _269;
    reg [2:0] g_run_0;
    wire _1739;
    wire _6156;
    wire _6157;
    wire [4:0] _6152;
    wire _6154;
    wire _6149;
    wire _6151;
    wire _6155;
    wire _6158;
    wire [7:0] _6159;
    wire [7:0] _6160;
    wire [7:0] _270;
    reg [7:0] _1730;
    wire [1:0] _1731;
    wire _1733;
    wire _1734;
    wire _1740;
    wire _3766;
    wire _3767;
    wire _3770;
    wire _1723;
    wire _1724;
    reg _1720;
    wire _1721;
    wire _1713;
    wire _1712;
    wire _1711;
    wire _1710;
    wire _1709;
    wire _1708;
    wire _1707;
    wire _1706;
    wire [2:0] _1705;
    reg _1714;
    reg _1717;
    wire _1722;
    wire _1704;
    wire _1725;
    wire _1801;
    wire _1679;
    wire _1680;
    wire _1798;
    wire _1797;
    wire _1799;
    wire _1802;
    wire _1803;
    wire _1804;
    wire _1795;
    wire _1794;
    wire _1796;
    wire _1805;
    wire _3771;
    wire _3777;
    wire _6161;
    wire _6162;
    wire _6163;
    wire _6167;
    wire _5692;
    wire _6169;
    wire _5705;
    wire _5703;
    wire _5706;
    wire _5707;
    wire _6171;
    wire _271;
    reg _2429;
    wire _6173;
    wire _272;
    wire _1790;
    wire _6181;
    wire _6182;
    wire [4:0] _6177;
    wire _6179;
    wire _6174;
    wire _6176;
    wire _6180;
    wire _6183;
    wire [7:0] _6184;
    wire [7:0] _6185;
    wire [7:0] _273;
    reg [7:0] _1788;
    wire _1789;
    wire _1791;
    wire _1792;
    wire _1793;
    wire _4820;
    wire _4819;
    wire _4821;
    wire _4822;
    wire _4824;
    wire [15:0] _6196;
    wire [15:0] _6198;
    wire [15:0] _274;
    reg [15:0] g_ph_0;
    wire _1675;
    wire _1605;
    wire _1604;
    wire _1603;
    wire _1602;
    wire _1601;
    wire _1600;
    wire _1599;
    wire [7:0] _276;
    reg [7:0] _1597;
    wire _1598;
    reg _1606;
    reg _1609;
    wire _1610;
    wire _1629;
    wire _1630;
    wire _1678;
    wire [17:0] _1669;
    wire _1667;
    wire _1668;
    wire [18:0] _1670;
    wire [17:0] _1665;
    wire [14:0] _1656;
    wire [15:0] _1657;
    reg [15:0] _1660;
    wire [18:0] _1662;
    wire _1663;
    wire _1664;
    wire [18:0] _1666;
    wire _1671;
    wire _6199;
    wire _6200;
    wire _6205;
    wire _6207;
    wire _277;
    reg g_hoff_0;
    wire _1612;
    wire [16:0] _1628;
    wire [18:0] _1634;
    wire _1635;
    wire _1636;
    wire [18:0] _1638;
    wire [17:0] _1590;
    wire [18:0] _1583;
    wire _6215;
    wire _6216;
    wire [4:0] _6211;
    wire _6213;
    wire _6208;
    wire _6210;
    wire _6214;
    wire _6217;
    wire [7:0] _6218;
    wire [7:0] _6219;
    wire [7:0] _278;
    reg [7:0] _1574;
    wire _6227;
    wire _6228;
    wire [4:0] _6223;
    wire _6225;
    wire _6220;
    wire _6222;
    wire _6226;
    wire _6229;
    wire [7:0] _6230;
    wire [7:0] _6231;
    wire [7:0] _279;
    reg [7:0] _1571;
    wire [15:0] _1575;
    wire [14:0] _1576;
    wire [15:0] _1577;
    wire [18:0] _1578;
    wire [16:0] _1579;
    wire [18:0] _1581;
    wire [18:0] _1584;
    reg [18:0] _1587;
    wire _1588;
    wire _1589;
    wire [18:0] _1591;
    wire _1639;
    wire _1653;
    wire _762;
    wire _1565;
    wire _1564;
    wire _1566;
    wire _1654;
    wire _1672;
    wire _1674;
    wire _1700;
    wire [1:0] _1558;
    wire _1560;
    wire _1561;
    wire _1562;
    wire _1554;
    reg _1551;
    wire _1544;
    wire _1543;
    wire _1542;
    wire _1541;
    wire _1540;
    wire _1539;
    wire _1538;
    wire _1537;
    wire _6239;
    wire _6240;
    wire [4:0] _6235;
    wire _6237;
    wire _6232;
    wire _6234;
    wire _6238;
    wire _6241;
    wire [7:0] _6242;
    wire [7:0] _6243;
    wire [7:0] _280;
    reg [7:0] _1535;
    wire [2:0] _1536;
    reg _1545;
    reg _1548;
    wire _1552;
    wire _1553;
    wire _1555;
    wire _1563;
    wire _1703;
    wire _1532;
    wire _1726;
    wire _6251;
    wire _6252;
    wire [4:0] _6247;
    wire _6249;
    wire _6244;
    wire _6246;
    wire _6250;
    wire _6253;
    wire [7:0] _6254;
    wire [7:0] _6255;
    wire [7:0] _281;
    reg [7:0] _1529;
    wire _1530;
    wire _1526;
    wire _1531;
    wire _1727;
    wire [1:0] _6317;
    wire _1784;
    wire [1:0] _6319;
    wire _5953;
    wire [1:0] _6326;
    wire _3854;
    wire [1:0] _6333;
    wire _3622;
    wire _3623;
    wire [1:0] _6335;
    wire [1:0] _282;
    reg [1:0] g_mode;
    wire _1557;
    wire _2425;
    wire [1:0] _6336;
    wire [1:0] _283;
    wire _6344;
    wire _6345;
    wire [4:0] _6340;
    wire _6342;
    wire _6337;
    wire _6339;
    wire _6343;
    wire _6346;
    wire [7:0] _6347;
    wire _3993;
    wire _3994;
    wire [7:0] _6348;
    wire [7:0] _284;
    reg [7:0] _1925;
    wire _1926;
    wire _3816;
    wire _3817;
    wire _3819;
    wire _3821;
    wire _3825;
    wire _3826;
    wire _3829;
    wire [1:0] _6362;
    wire [1:0] _6414;
    wire _2177;
    wire [1:0] _6416;
    wire _5242;
    wire [1:0] _6423;
    wire _3815;
    wire [1:0] _6430;
    wire [2:0] _2543;
    wire [2:0] _2542;
    wire [2:0] _2541;
    wire [2:0] _2540;
    reg [2:0] _2544;
    wire _2536;
    wire _2535;
    wire _2534;
    wire _2533;
    reg _2537;
    wire _6349;
    wire _6350;
    wire [2:0] _6352;
    wire [2:0] _285;
    wire _3580;
    wire _3581;
    wire [1:0] _6432;
    wire [1:0] _286;
    reg [1:0] g_mode_0;
    wire _1922;
    wire _1927;
    wire _2120;
    wire _2135;
    wire _2156;
    wire _2169;
    wire _2175;
    wire _2224;
    wire _3573;
    wire _4464;
    wire [5:0] _6435;
    wire _6434;
    wire [5:0] _6436;
    wire [5:0] _6437;
    wire [5:0] _287;
    reg [5:0] _1331;
    wire _3574;
    wire _4465;
    wire _288;
    wire _4500;
    wire _4502;
    wire _6438;
    wire [5:0] _6444;
    reg [5:0] _6447;
    wire [5:0] _289;
    wire _720;
    wire [7:0] _6449;
    wire [1:0] _3742;
    wire [1:0] _3740;
    wire [1:0] _3739;
    wire [1:0] _3738;
    wire [1:0] _3737;
    reg [1:0] _3741;
    wire [1:0] _3743;
    reg [7:0] _6461;
    wire [7:0] _6462;
    wire [7:0] _290;
    reg [7:0] _713;
    wire _714;
    wire [7:0] _6473;
    wire [7:0] _6472;
    wire [7:0] _6471;
    wire [1:0] _6468;
    wire [111:0] _849;
    wire [1:0] _6466;
    wire [111:0] _843;
    wire [1:0] _6465;
    wire [1:0] _6464;
    wire [1:0] _6463;
    reg [1:0] _6467;
    wire [1:0] _6469;
    reg [7:0] _6474;
    wire [7:0] _6475;
    wire [7:0] _291;
    reg [7:0] _708;
    wire _710;
    wire [3:0] _954;
    reg _955;
    wire _957;
    wire [15:0] _949;
    wire _951;
    wire [15:0] _940;
    wire [16:0] _941;
    wire [16:0] _942;
    reg [16:0] _945;
    wire _946;
    wire _947;
    wire [15:0] _936;
    wire _938;
    wire [16:0] _929;
    wire [15:0] _887;
    wire [16:0] _888;
    wire [16:0] _930;
    reg [16:0] _933;
    wire [16:0] _885;
    wire _934;
    wire _935;
    wire _939;
    wire _948;
    wire [15:0] _6496;
    wire [15:0] _6490;
    wire _6486;
    wire _6487;
    wire _6488;
    wire [15:0] _6491;
    wire _6483;
    wire _6484;
    wire [15:0] _6497;
    wire [15:0] _6499;
    wire [15:0] _292;
    reg [15:0] _411;
    wire _1180;
    wire [2:0] _1182;
    wire _1177;
    wire [2:0] _1179;
    wire _1183;
    wire [2:0] _1184;
    wire _1172;
    wire [2:0] _1174;
    wire _1169;
    wire [2:0] _1171;
    wire _1175;
    wire [2:0] _1176;
    wire _1185;
    wire [2:0] _1186;
    wire _1162;
    wire [2:0] _1164;
    wire _1159;
    wire [2:0] _1161;
    wire _1165;
    wire [2:0] _1166;
    wire _1154;
    wire [2:0] _1156;
    wire [111:0] _1149;
    wire [7:0] _1150;
    wire _1151;
    wire [2:0] _1153;
    wire _1157;
    wire [2:0] _1158;
    wire _1167;
    wire [2:0] _1168;
    wire _1187;
    wire [2:0] _1188;
    reg [2:0] _1191;
    wire _1058;
    wire [2:0] _1060;
    wire _1055;
    wire [2:0] _1057;
    wire _1061;
    wire [2:0] _1062;
    wire _1050;
    wire [2:0] _1052;
    wire _1047;
    wire [2:0] _1049;
    wire _1053;
    wire [2:0] _1054;
    wire _1063;
    wire [2:0] _1064;
    wire _1040;
    wire [2:0] _1042;
    wire _1037;
    wire [2:0] _1039;
    wire _1043;
    wire [2:0] _1044;
    wire _1032;
    wire [2:0] _1034;
    wire [111:0] _1024;
    wire [7:0] _1028;
    wire _1029;
    wire [2:0] _1031;
    wire _1035;
    wire [2:0] _1036;
    wire _1045;
    wire [2:0] _1046;
    wire _1065;
    wire [2:0] _1066;
    reg [2:0] _1105;
    wire _920;
    wire [2:0] _922;
    wire _917;
    wire [2:0] _919;
    wire _923;
    wire [2:0] _924;
    wire _912;
    wire [2:0] _914;
    wire _909;
    wire [2:0] _911;
    wire _915;
    wire [2:0] _916;
    wire _925;
    wire [2:0] _926;
    wire _902;
    wire [2:0] _904;
    wire _899;
    wire [2:0] _901;
    wire _905;
    wire [2:0] _906;
    wire _894;
    wire [2:0] _896;
    wire [111:0] _886;
    wire [7:0] _890;
    wire _891;
    wire [2:0] _893;
    wire _897;
    wire [2:0] _898;
    wire _907;
    wire [2:0] _908;
    wire _927;
    wire [2:0] _928;
    reg [2:0] _967;
    wire [2:0] _670;
    wire [2:0] _667;
    wire _6501;
    wire [2:0] _6503;
    wire _6500;
    wire [2:0] _6504;
    wire [2:0] _293;
    reg [2:0] f_tage0;
    wire _662;
    wire _663;
    wire _657;
    wire _664;
    wire _665;
    wire [2:0] _668;
    wire _654;
    wire _655;
    wire _653;
    wire _656;
    wire [2:0] _671;
    wire _650;
    wire _651;
    wire [2:0] _672;
    wire _648;
    wire [2:0] _673;
    wire [2:0] _644;
    wire [2:0] _641;
    wire _6506;
    wire [2:0] _6508;
    wire _6505;
    wire [2:0] _6509;
    wire [2:0] _294;
    reg [2:0] f_tage1;
    wire _636;
    wire _637;
    wire _631;
    wire _638;
    wire _639;
    wire [2:0] _642;
    wire _628;
    wire _629;
    wire _627;
    wire _630;
    wire [2:0] _645;
    wire _624;
    wire _625;
    wire [2:0] _646;
    wire _622;
    wire [2:0] _647;
    wire _674;
    wire [2:0] _675;
    wire [2:0] _616;
    wire [2:0] _613;
    wire _6511;
    wire [2:0] _6513;
    wire _6510;
    wire [2:0] _6514;
    wire [2:0] _295;
    reg [2:0] f_tage2;
    wire _608;
    wire _609;
    wire _603;
    wire _610;
    wire _611;
    wire [2:0] _614;
    wire _600;
    wire _601;
    wire _599;
    wire _602;
    wire [2:0] _617;
    wire _596;
    wire _597;
    wire [2:0] _618;
    wire _594;
    wire [2:0] _619;
    wire [2:0] _590;
    wire [2:0] _587;
    wire _6516;
    wire [2:0] _6518;
    wire _6515;
    wire [2:0] _6519;
    wire [2:0] _296;
    reg [2:0] f_tage3;
    wire _582;
    wire _583;
    wire _577;
    wire _584;
    wire _585;
    wire [2:0] _588;
    wire _574;
    wire _575;
    wire _573;
    wire _576;
    wire [2:0] _591;
    wire _570;
    wire _571;
    wire [2:0] _592;
    wire _568;
    wire [2:0] _593;
    wire _620;
    wire [2:0] _621;
    wire _676;
    wire [2:0] _677;
    wire [2:0] _560;
    wire [2:0] _557;
    wire _6521;
    wire [2:0] _6523;
    wire _6520;
    wire [2:0] _6524;
    wire [2:0] _297;
    reg [2:0] f_tage4;
    wire _552;
    wire _553;
    wire _547;
    wire _554;
    wire _555;
    wire [2:0] _558;
    wire _544;
    wire _545;
    wire _543;
    wire _546;
    wire [2:0] _561;
    wire _540;
    wire _541;
    wire [2:0] _562;
    wire _538;
    wire [2:0] _563;
    wire [2:0] _534;
    wire [2:0] _531;
    wire _6526;
    wire [2:0] _6528;
    wire _6525;
    wire [2:0] _6529;
    wire [2:0] _298;
    reg [2:0] f_tage5;
    wire _526;
    wire _527;
    wire _521;
    wire _528;
    wire _529;
    wire [2:0] _532;
    wire _518;
    wire _519;
    wire _517;
    wire _520;
    wire [2:0] _535;
    wire _514;
    wire _515;
    wire [2:0] _536;
    wire _512;
    wire [2:0] _537;
    wire _564;
    wire [2:0] _565;
    wire [2:0] _506;
    wire [2:0] _503;
    wire _6531;
    wire [2:0] _6533;
    wire _6530;
    wire [2:0] _6534;
    wire [2:0] _299;
    reg [2:0] f_tage6;
    wire _498;
    wire _499;
    wire _493;
    wire _500;
    wire _501;
    wire [2:0] _504;
    wire _490;
    wire _491;
    wire _489;
    wire _492;
    wire [2:0] _507;
    wire _486;
    wire _487;
    wire [2:0] _508;
    wire _484;
    wire [2:0] _509;
    wire [2:0] _480;
    wire [2:0] _477;
    wire _6536;
    wire [2:0] _6538;
    wire _6535;
    wire [2:0] _6539;
    wire [2:0] _300;
    reg [2:0] f_tage7;
    wire _458;
    wire _459;
    wire _453;
    wire _460;
    wire _475;
    wire [2:0] _478;
    wire _450;
    wire _451;
    wire _449;
    wire _452;
    wire [2:0] _481;
    wire _446;
    wire _447;
    wire [2:0] _482;
    wire _6542;
    wire [127:0] _6543;
    wire _6540;
    wire [127:0] _6544;
    wire [127:0] _301;
    reg [127:0] _368;
    wire _435;
    wire _436;
    wire [127:0] _437;
    wire _6547;
    wire [127:0] _6548;
    wire _6545;
    wire [127:0] _6549;
    wire [127:0] _302;
    reg [127:0] _365;
    wire _431;
    wire _432;
    wire [127:0] _433;
    wire _6552;
    wire [127:0] _6553;
    wire _6550;
    wire [127:0] _6554;
    wire [127:0] _303;
    reg [127:0] _362;
    wire _427;
    wire _428;
    wire [127:0] _429;
    wire _423;
    wire _424;
    wire [127:0] _425;
    wire [511:0] _438;
    wire [111:0] _439;
    wire [7:0] _443;
    wire _444;
    wire [2:0] _483;
    wire _510;
    wire [2:0] _511;
    wire _566;
    wire [2:0] _567;
    wire _678;
    wire [2:0] _679;
    reg [2:0] _789;
    reg [2:0] _6493;
    wire [2:0] _6495;
    wire [15:0] _6569;
    wire [15:0] _6566;
    wire _6562;
    wire _6563;
    wire [8:0] _472;
    wire _473;
    wire [5:0] _470;
    wire [5:0] _469;
    wire _471;
    wire [8:0] _464;
    wire [8:0] _6555;
    wire [8:0] _6556;
    wire [8:0] _6558;
    wire [8:0] _304;
    reg [8:0] _465;
    wire [2:0] _466;
    wire _468;
    wire [1:0] _462;
    reg f_tick;
    wire _6564;
    wire [15:0] _6567;
    wire _6559;
    wire _6560;
    wire [15:0] _6570;
    wire [15:0] _6572;
    wire [15:0] _305;
    reg [15:0] _408;
    wire [1:0] _881;
    reg [15:0] _882;
    wire _884;
    wire _952;
    reg [7:0] _393;
    wire [7:0] f_chg_now;
    wire _6574;
    wire [7:0] _6576;
    wire _6573;
    wire [7:0] _6577;
    wire [7:0] _6579;
    wire [7:0] _306;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _875;
    wire _877;
    wire _878;
    wire [7:0] f_chgmask1;
    wire _874;
    wire _879;
    wire [7:0] _868;
    wire [7:0] _866;
    wire [7:0] _308;
    reg [7:0] _374;
    reg [7:0] _377;
    wire [7:0] _867;
    wire [7:0] _869;
    wire _871;
    wire [111:0] _837;
    wire f_valid1;
    wire _872;
    wire _880;
    wire _953;
    wire _958;
    wire _997;
    wire _998;
    wire _1002;
    wire f_fire1;
    wire [1:0] _1146;
    wire [1:0] f_winner;
    reg [2:0] _6480;
    wire [2:0] f_a_rst;
    wire _6580;
    wire _2504;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6581;
    wire [15:0] _6591;
    wire [15:0] _6593;
    wire [15:0] _309;
    reg [15:0] f_clk0;
    wire [1:0] _2715;
    reg [15:0] _2716;
    wire [15:0] _2714;
    wire _2717;
    wire [63:0] _461;
    wire _2712;
    wire _2710;
    wire _2711;
    wire _2713;
    wire _2718;
    wire _2723;
    wire _2745;
    wire f_viol_now;
    wire [2:0] _6599;
    wire [2:0] _6602;
    wire _6595;
    wire [2:0] _6603;
    wire _6594;
    wire [2:0] _6606;
    wire [2:0] _6608;
    wire [2:0] _310;
    reg [2:0] f_beat;
    wire _6611;
    wire [127:0] _6612;
    wire _6609;
    wire [127:0] _6613;
    wire [127:0] _311;
    reg [127:0] _359;
    wire [511:0] _369;
    wire [111:0] _370;
    wire f_valid0;
    wire _384;
    wire _401;
    wire _704;
    wire _775;
    wire _822;
    wire f_in_eval;
    wire _823;
    wire _832;
    wire f_fire0;
    wire _1232;
    wire _1233;
    wire _1328;
    wire [1:0] _6877;
    wire _6862;
    wire [1:0] _6864;
    wire _6860;
    wire [1:0] _6878;
    wire _6859;
    wire [1:0] _6881;
    wire _6616;
    wire _6615;
    wire _6617;
    wire _6618;
    wire _312;
    reg _2502;
    wire [1:0] _6883;
    wire [5:0] _6621;
    wire _6620;
    wire [5:0] _6622;
    wire [5:0] _6623;
    wire [5:0] _313;
    reg [5:0] _2495;
    wire [6:0] _2496;
    wire _2497;
    wire [5:0] _6626;
    wire _6625;
    wire [5:0] _6627;
    wire [5:0] _6628;
    wire [5:0] _314;
    reg [5:0] _2490;
    wire gnd;
    wire [6:0] _2491;
    wire _2492;
    wire _2498;
    wire [7:0] _6635;
    wire [7:0] _6636;
    wire [7:0] _315;
    reg [7:0] _6631;
    wire [7:0] _6643;
    wire [7:0] _6644;
    wire [7:0] _316;
    reg [7:0] _6639;
    wire [7:0] _6651;
    wire [7:0] _6652;
    wire [7:0] _317;
    reg [7:0] _6647;
    wire [7:0] _6659;
    wire [7:0] _6660;
    wire [7:0] _318;
    reg [7:0] _6655;
    wire [31:0] _6848;
    wire [31:0] _6846;
    wire [31:0] _6775;
    wire [30:0] _6773;
    wire [31:0] _6774;
    wire [31:0] _6776;
    wire [30:0] _6770;
    wire [31:0] _6771;
    wire [30:0] _6763;
    wire [31:0] _6764;
    wire [31:0] _6766;
    wire [30:0] _6760;
    wire [31:0] _6761;
    wire [30:0] _6753;
    wire [31:0] _6754;
    wire [31:0] _6756;
    wire [30:0] _6750;
    wire [31:0] _6751;
    wire [30:0] _6743;
    wire [31:0] _6744;
    wire [31:0] _6746;
    wire [30:0] _6740;
    wire [31:0] _6741;
    wire [30:0] _6733;
    wire [31:0] _6734;
    wire [31:0] _6736;
    wire [30:0] _6730;
    wire [31:0] _6731;
    wire [30:0] _6723;
    wire [31:0] _6724;
    wire [31:0] _6726;
    wire [30:0] _6720;
    wire [31:0] _6721;
    wire [30:0] _6713;
    wire [31:0] _6714;
    wire [31:0] _6716;
    wire [30:0] _6710;
    wire [31:0] _6711;
    wire [30:0] _6703;
    wire [31:0] _6704;
    wire [31:0] _6706;
    wire [30:0] _6700;
    wire [31:0] _6701;
    wire [7:0] _6694;
    wire [7:0] _6693;
    wire [7:0] _6692;
    wire [7:0] _6691;
    wire [7:0] _6690;
    wire [7:0] _6689;
    wire [7:0] _6688;
    wire [7:0] _6687;
    wire [7:0] _6686;
    wire [7:0] _6685;
    wire [7:0] _6684;
    wire [7:0] _6683;
    wire [7:0] _6682;
    wire [7:0] _6681;
    wire [7:0] _6680;
    wire [127:0] _320;
    wire [7:0] _6679;
    wire [12:0] _6676;
    wire [12:0] _6677;
    wire [3:0] _6678;
    reg [7:0] _6695;
    wire [31:0] _6696;
    wire _6673;
    wire _6674;
    wire [31:0] _6778;
    wire [31:0] _6671;
    wire [31:0] _6779;
    wire [31:0] _321;
    reg [31:0] _6669;
    wire [31:0] _6697;
    wire _6698;
    wire [31:0] _6707;
    wire _6708;
    wire [31:0] _6717;
    wire _6718;
    wire [31:0] _6727;
    wire _6728;
    wire [31:0] _6737;
    wire _6738;
    wire [31:0] _6747;
    wire _6748;
    wire [31:0] _6757;
    wire _6758;
    wire [31:0] _6767;
    wire _6768;
    wire [31:0] _6777;
    wire [31:0] _6847;
    wire f_sw_match;
    wire _6850;
    wire _6852;
    wire _1849;
    wire _1848;
    wire f_store_we;
    wire _6840;
    wire _6841;
    wire _6843;
    wire _6845;
    wire [6:0] _1509;
    wire _6792;
    wire [6:0] _6786;
    wire [6:0] _6787;
    wire [6:0] _6788;
    wire [6:0] _322;
    reg [6:0] _6782;
    wire _6790;
    wire _6793;
    wire [6:0] _6795;
    wire [6:0] _6796;
    wire [6:0] _323;
    reg [6:0] _1510;
    wire [12:0] _1512;
    wire [12:0] _6800;
    wire [12:0] _6798;
    wire [12:0] _6801;
    wire [12:0] _324;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6836;
    wire [3:0] _6783;
    wire _6785;
    wire _6804;
    wire _6805;
    wire _325;
    reg _3919;
    wire f_spec_we;
    wire [3:0] _6632;
    wire _6634;
    wire _6808;
    wire [3:0] _6640;
    wire _6642;
    wire _6810;
    wire [3:0] _6648;
    wire _6650;
    wire _6812;
    wire [3:0] _6656;
    wire _6658;
    wire _6814;
    wire _3797;
    wire _3794;
    wire _3795;
    wire _3792;
    wire _3793;
    wire _3796;
    wire _3798;
    wire _6815;
    wire _326;
    reg _6830;
    wire [3:0] _2458;
    wire _2460;
    wire _6818;
    wire _1483;
    wire _1484;
    wire _6819;
    wire _327;
    reg _1847;
    wire _6827;
    wire _6831;
    wire _6832;
    wire _6833;
    wire _6838;
    wire _6665;
    wire _6822;
    wire _6821;
    wire _6823;
    wire _6824;
    wire _328;
    reg _6663;
    wire _6664;
    wire _6666;
    wire _6826;
    wire _6839;
    wire _329;
    reg f_sweeping;
    wire _6853;
    wire _330;
    reg f_image_valid;
    wire _6856;
    wire [3:0] _3711;
    wire _6855;
    wire _6857;
    wire _3707;
    wire _3708;
    wire _3704;
    wire _3705;
    wire _3702;
    wire _1380;
    wire _1375;
    wire _1381;
    wire _3703;
    wire _3706;
    wire _3709;
    wire _6858;
    wire _331;
    reg _2483;
    wire _2487;
    wire _2499;
    wire [1:0] _6885;
    wire [1:0] _332;
    reg [1:0] _354;
    wire _1448;
    wire _2705;
    wire _333;
    wire [7:0] _6949;
    wire [3:0] _6946;
    reg [7:0] _6967;
    wire _6945;
    wire [7:0] _6984;
    wire [12:0] _6904;
    wire [15:0] _6906;
    wire [15:0] _6903;
    wire [2:0] _6898;
    wire _6900;
    wire _6897;
    wire _6901;
    wire [15:0] _6907;
    wire [7:0] _6893;
    wire [15:0] _6894;
    wire [7:0] _6890;
    wire [15:0] _6891;
    wire _6889;
    wire [15:0] _6892;
    wire _6887;
    wire [15:0] _6895;
    wire [15:0] _6908;
    wire [15:0] _6909;
    wire [15:0] _334;
    reg [15:0] _1468;
    wire _6944;
    wire [7:0] _7001;
    wire [2:0] _1382;
    reg [7:0] _7025;
    wire _336;
    reg _1394;
    reg _1397;
    wire [6:0] _6910;
    wire [6:0] _6911;
    wire [6:0] _337;
    reg [6:0] _1391;
    wire [7:0] _1398;
    wire _6917;
    wire [7:0] _6918;
    wire [7:0] _6919;
    wire [7:0] _6921;
    wire [7:0] _338;
    reg [7:0] _1378;
    wire _1379;
    wire [1:0] _6926;
    wire _6923;
    wire _6924;
    wire [1:0] _6927;
    wire _1368;
    wire _1369;
    wire [1:0] _6928;
    wire [1:0] _6930;
    wire [1:0] _339;
    reg [1:0] _1372;
    wire _1374;
    wire _6942;
    wire [7:0] _7026;
    wire [6:0] _6939;
    wire [7:0] _6941;
    wire [2:0] _6932;
    wire _1362;
    wire _1358;
    wire _1363;
    wire [2:0] _6933;
    wire [2:0] _6935;
    wire [2:0] _340;
    reg [2:0] _1366;
    wire _3902;
    wire [7:0] _7027;
    reg _1361;
    wire _342;
    reg _1354;
    reg _1357;
    wire _3895;
    wire _3896;
    wire _3897;
    wire [7:0] _7028;
    wire _6914;
    reg _6913;
    wire _6915;
    wire [7:0] _7032;
    wire [7:0] _343;
    reg [7:0] _6938;
    wire _7033;
    wire vdd;
    wire _345;
    wire _347;
    wire _349;
    reg _1348;
    reg _1350;
    wire _1351;
    wire _7034;
    assign _1438 = _59[11:0];
    assign _1435 = _1428 < _1425;
    assign _1436 = _1410 & _1435;
    assign _1437 = _1436 ? _1425 : _1428;
    assign _1439 = _1437 < _1438;
    assign _1440 = _1439 ? _1438 : _1437;
    assign _1441 = _1421 ? _1437 : _1440;
    assign _1427 = 12'b000000000000;
    assign _1225 = 12'b111111111111;
    assign _1222 = _1220[11:0];
    assign _1219 = 13'b0000000000000;
    assign _1216 = 10'b0000000000;
    assign _1217 = { _1216,
                     _1213 };
    assign _1218 = _1209 - _1217;
    assign _1212 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1192 <= _789;
        1:
            _1192 <= _967;
        2:
            _1192 <= _1105;
        default:
            _1192 <= _1191;
        endcase
    end
    assign _1 = _1192;
    always @(posedge _347) begin
        if (_345)
            _1213 <= _1212;
        else
            _1213 <= _1;
    end
    assign _1214 = { _1216,
                     _1213 };
    assign _1199 = 13'b1111111111111;
    assign _1198 = _1196[12:0];
    assign _1193 = 16'b0001111111111111;
    assign _1197 = _1193 < _1196;
    assign _1200 = _1197 ? _1199 : _1198;
    assign _2 = _1200;
    always @(posedge _347) begin
        if (_345)
            _1209 <= _1219;
        else
            _1209 <= _2;
    end
    assign _1215 = _1209 < _1214;
    assign _1220 = _1215 ? _1219 : _1218;
    assign _1206 = 13'b0111111111111;
    assign _1221 = _1206 < _1220;
    assign _1224 = _1221 ? _1225 : _1222;
    assign _1204 = 1'b0;
    assign _1201 = 16'b1111111111111111;
    assign _1202 = _1196 == _1201;
    assign _3 = _1202;
    always @(posedge _347) begin
        if (_345)
            _1205 <= _1204;
        else
            _1205 <= _3;
    end
    assign _1226 = _1205 ? _1225 : _1224;
    assign _4 = _1226;
    always @(posedge _347) begin
        if (_345)
            _1428 <= _1427;
        else
            _1428 <= _4;
    end
    assign _1229 = _1196[11:0];
    always @* begin
        case (f_winner)
        0:
            _1195 <= _402;
        1:
            _1195 <= _881;
        2:
            _1195 <= _1019;
        default:
            _1195 <= _1194;
        endcase
    end
    always @* begin
        case (_1195)
        0:
            _1196 <= f_clk0;
        1:
            _1196 <= _408;
        2:
            _1196 <= _411;
        default:
            _1196 <= _411;
        endcase
    end
    assign _1227 = 16'b0000111111111111;
    assign _1228 = _1227 < _1196;
    assign _1231 = _1228 ? _1225 : _1229;
    assign _5 = _1231;
    always @(posedge _347) begin
        if (_345)
            _1425 <= _1427;
        else
            _1425 <= _5;
    end
    assign _1429 = _1425 < _1428;
    assign _1430 = _1410 & _1429;
    assign _1431 = _1430 ? _1425 : _1428;
    assign _1422 = _59[23:12];
    assign _1432 = _1422 < _1431;
    assign _1433 = _1432 ? _1422 : _1431;
    assign _1420 = 8'b00000000;
    assign _1421 = _1405 == _1420;
    assign _1434 = _1421 ? _1431 : _1433;
    assign _1418 = 8'b11111111;
    assign _1417 = _1415[7:0];
    assign _1412 = 2'b10;
    assign _1411 = 2'b01;
    assign _1345 = _1341 == _1344;
    assign _1337 = _1333 & _1336;
    assign _1346 = _1337 & _1345;
    assign _6 = _1346;
    always @(posedge _347) begin
        if (_345)
            _1410 <= _1204;
        else
            _1410 <= _6;
    end
    assign _1413 = _1410 ? _1412 : _1411;
    assign _1407 = 7'b0000000;
    assign _1414 = { _1407,
                     _1413 };
    assign _1405 = _59[31:24];
    assign _1406 = { gnd,
                     _1405 };
    assign _1415 = _1406 + _1414;
    assign _1416 = _1415[8:8];
    assign _1419 = _1416 ? _1418 : _1417;
    assign _1442 = { _1419,
                     _1434,
                     _1441 };
    assign _1387 = 32'b00000000000000000000000000000000;
    assign _1399 = _1388[31:8];
    assign _1400 = { _1398,
                     _1399 };
    assign _1401 = _1385 ? _1400 : _1388;
    assign _7 = _1401;
    always @(posedge _347) begin
        if (_345)
            _1388 <= _1387;
        else
            _1388 <= _7;
    end
    assign _1443 = _1404 ? _1442 : _1388;
    assign _1459 = _1404 | f_host_cov_we;
    assign _1457 = ~ f_sweeping;
    assign _1452 = ~ _1336;
    assign _1450 = ~ _1404;
    assign _1449 = _1446 & _1448;
    assign _1451 = _1449 & _1450;
    assign _1453 = _1451 & _1452;
    assign f_host_cov_we = _1453 & _1457;
    assign _1461 = ~ f_host_cov_we;
    assign _1460 = ~ _1404;
    assign _1462 = _1460 & _1461;
    assign _11 = _1344;
    always @(posedge _347) begin
        if (_345)
            _1480 <= _1420;
        else
            _1480 <= _11;
    end
    assign _1472 = _1468[9:2];
    assign _1473 = _1471 ? _1472 : _1465;
    assign _1474 = _1385 ? _1473 : _1465;
    assign _12 = _1474;
    always @(posedge _347) begin
        if (_345)
            _1465 <= _1420;
        else
            _1465 <= _12;
    end
    assign _1475 = _1468[9:2];
    assign _1476 = _1446 ? _1465 : _1475;
    assign _1477 = _1336 ? _1344 : _1476;
    assign _1481 = _1404 ? _1480 : _1477;
    assign _1486 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1488 = _1487[127:8];
    assign _1489 = { _1398,
                     _1488 };
    assign _1490 = _1484 ? _1489 : _1487;
    assign _14 = _1490;
    always @(posedge _347) begin
        if (_345)
            _1487 <= _1486;
        else
            _1487 <= _14;
    end
    assign _2384 = _320[7:0];
    assign _2382 = 4'b0000;
    assign _2381 = _2304[3:0];
    assign _2383 = _2381 == _2382;
    assign _2385 = _2383 ? _2309 : _2384;
    assign _2379 = _320[15:8];
    assign _2377 = 4'b0001;
    assign _2376 = _2304[3:0];
    assign _2378 = _2376 == _2377;
    assign _2380 = _2378 ? _2309 : _2379;
    assign _2374 = _320[23:16];
    assign _2372 = 4'b0010;
    assign _2371 = _2304[3:0];
    assign _2373 = _2371 == _2372;
    assign _2375 = _2373 ? _2309 : _2374;
    assign _2369 = _320[31:24];
    assign _2367 = 4'b0011;
    assign _2366 = _2304[3:0];
    assign _2368 = _2366 == _2367;
    assign _2370 = _2368 ? _2309 : _2369;
    assign _2364 = _320[39:32];
    assign _2362 = 4'b0100;
    assign _2361 = _2304[3:0];
    assign _2363 = _2361 == _2362;
    assign _2365 = _2363 ? _2309 : _2364;
    assign _2359 = _320[47:40];
    assign _2357 = 4'b0101;
    assign _2356 = _2304[3:0];
    assign _2358 = _2356 == _2357;
    assign _2360 = _2358 ? _2309 : _2359;
    assign _2354 = _320[55:48];
    assign _2352 = 4'b0110;
    assign _2351 = _2304[3:0];
    assign _2353 = _2351 == _2352;
    assign _2355 = _2353 ? _2309 : _2354;
    assign _2349 = _320[63:56];
    assign _2347 = 4'b0111;
    assign _2346 = _2304[3:0];
    assign _2348 = _2346 == _2347;
    assign _2350 = _2348 ? _2309 : _2349;
    assign _2344 = _320[71:64];
    assign _2342 = 4'b1000;
    assign _2341 = _2304[3:0];
    assign _2343 = _2341 == _2342;
    assign _2345 = _2343 ? _2309 : _2344;
    assign _2339 = _320[79:72];
    assign _2337 = 4'b1001;
    assign _2336 = _2304[3:0];
    assign _2338 = _2336 == _2337;
    assign _2340 = _2338 ? _2309 : _2339;
    assign _2334 = _320[87:80];
    assign _2332 = 4'b1010;
    assign _2331 = _2304[3:0];
    assign _2333 = _2331 == _2332;
    assign _2335 = _2333 ? _2309 : _2334;
    assign _2329 = _320[95:88];
    assign _2327 = 4'b1011;
    assign _2326 = _2304[3:0];
    assign _2328 = _2326 == _2327;
    assign _2330 = _2328 ? _2309 : _2329;
    assign _2324 = _320[103:96];
    assign _2322 = 4'b1100;
    assign _2321 = _2304[3:0];
    assign _2323 = _2321 == _2322;
    assign _2325 = _2323 ? _2309 : _2324;
    assign _2319 = _320[111:104];
    assign _2317 = 4'b1101;
    assign _2316 = _2304[3:0];
    assign _2318 = _2316 == _2317;
    assign _2320 = _2318 ? _2309 : _2319;
    assign _2314 = _320[119:112];
    assign _2312 = 4'b1110;
    assign _2311 = _2304[3:0];
    assign _2313 = _2311 == _2312;
    assign _2315 = _2313 ? _2309 : _2314;
    assign _1497 = _1493 ? _1398 : _1496;
    assign _15 = _1497;
    always @(posedge _347) begin
        if (_345)
            _1496 <= _1420;
        else
            _1496 <= _15;
    end
    assign _1524 = _1520 ? _1496 : _1523;
    assign _16 = _1524;
    always @(posedge _347) begin
        if (_345)
            _1523 <= _1420;
        else
            _1523 <= _16;
    end
    assign _1920 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1920;
    always @(posedge _347) begin
        if (_345)
            f_pkt_wd1 <= _1420;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2294 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2294;
    always @(posedge _347) begin
        if (_345)
            f_pkt_wd0 <= _1420;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1856)
        0:
            _2309 <= f_pkt_wd0;
        1:
            _2309 <= f_pkt_wd1;
        2:
            _2309 <= _1523;
        default:
            _2309 <= _1523;
        endcase
    end
    assign _2308 = _320[127:120];
    assign _2306 = 4'b1111;
    assign _2305 = _2304[3:0];
    assign _2307 = _2305 == _2306;
    assign _2310 = _2307 ? _2309 : _2308;
    assign _2386 = { _2310,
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
                     _2370,
                     _2375,
                     _2380,
                     _2385 };
    assign _2387 = f_store_we ? _1487 : _2386;
    assign _2388 = f_store_we | f_rmw_go;
    assign _2442 = f_pkt_g0 | f_pkt_g1;
    assign _2453 = _2442 | f_pkt_gh;
    assign _2389 = f_fetch_rd | f_sweeping;
    assign _2454 = _2389 | _2453;
    assign _2478 = f_beat[1:0];
    assign _2479 = { _1340,
                     _2478 };
    assign _2476 = f_sw_cnt[11:4];
    assign _2461 = _1468[11:4];
    assign _2462 = _2460 ? _2461 : _2457;
    assign _2463 = _1484 ? _2462 : _2457;
    assign _22 = _2463;
    always @(posedge _347) begin
        if (_345)
            _2457 <= _1420;
        else
            _2457 <= _22;
    end
    assign _2471 = _2470[11:4];
    assign _2472 = f_store_we ? _2457 : _2471;
    assign _2477 = f_sweeping ? _2476 : _2472;
    assign _2480 = f_fetch_rd ? _2479 : _2477;
    assign _2664 = _2573 & _2663;
    assign _2665 = ~ _2664;
    assign _2528 = _461[23:16];
    assign _2526 = _849[86:79];
    assign _2525 = _843[86:79];
    assign _2524 = _837[86:79];
    assign _2523 = _370[86:79];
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
    assign _2529 = f_entry_now ? _2528 : _2527;
    assign _2530 = _2529 & _2520;
    assign _2521 = ~ _2520;
    assign _2522 = f_poe & _2521;
    assign _2531 = _2522 | _2530;
    assign _2565 = _2531 | _2564;
    assign _2566 = _2510 ? _2565 : f_poe;
    assign _2568 = _2502 ? _1420 : _2566;
    assign _2570 = _2499 ? _1420 : _2568;
    assign _24 = _2570;
    always @(posedge _347) begin
        if (_345)
            f_poe <= _1420;
        else
            f_poe <= _24;
    end
    assign _2666 = f_poe & _2665;
    assign _2691 = ~ _2573;
    assign _2661 = f_lane1_out & _2655;
    assign _2660 = ~ f_lane1_out;
    assign _2658 = ~ f_lane0_out;
    assign _2659 = _2658 & _2655;
    assign _2657 = f_lane0_out & _2655;
    assign _2656 = ~ f_lane0_out;
    assign _2655 = f_pout[0:0];
    assign _2654 = _2583[2:0];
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
    assign _2646 = f_pout[1:1];
    assign _2645 = _2583[5:3];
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
    assign _2637 = f_pout[2:2];
    assign _2636 = _2583[8:6];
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
    assign _2628 = f_pout[3:3];
    assign _2627 = _2583[11:9];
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
    assign _2625 = f_lane1_out & _2619;
    assign _2624 = ~ f_lane1_out;
    assign _2622 = ~ f_lane0_out;
    assign _2623 = _2622 & _2619;
    assign _2621 = f_lane0_out & _2619;
    assign _2620 = ~ f_lane0_out;
    assign _2619 = f_pout[4:4];
    assign _2618 = _2583[14:12];
    always @* begin
        case (_2618)
        0:
            _2626 <= _2619;
        1:
            _2626 <= f_lane0_out;
        2:
            _2626 <= _2620;
        3:
            _2626 <= _2621;
        4:
            _2626 <= _2623;
        5:
            _2626 <= f_lane1_out;
        6:
            _2626 <= _2624;
        default:
            _2626 <= _2625;
        endcase
    end
    assign _2616 = f_lane1_out & _2610;
    assign _2615 = ~ f_lane1_out;
    assign _2613 = ~ f_lane0_out;
    assign _2614 = _2613 & _2610;
    assign _2612 = f_lane0_out & _2610;
    assign _2611 = ~ f_lane0_out;
    assign _2610 = f_pout[5:5];
    assign _2609 = _2583[17:15];
    always @* begin
        case (_2609)
        0:
            _2617 <= _2610;
        1:
            _2617 <= f_lane0_out;
        2:
            _2617 <= _2611;
        3:
            _2617 <= _2612;
        4:
            _2617 <= _2614;
        5:
            _2617 <= f_lane1_out;
        6:
            _2617 <= _2615;
        default:
            _2617 <= _2616;
        endcase
    end
    assign _2607 = f_lane1_out & _2601;
    assign _2606 = ~ f_lane1_out;
    assign _2604 = ~ f_lane0_out;
    assign _2605 = _2604 & _2601;
    assign _2603 = f_lane0_out & _2601;
    assign _2602 = ~ f_lane0_out;
    assign _2601 = f_pout[6:6];
    assign _2600 = _2583[20:18];
    always @* begin
        case (_2600)
        0:
            _2608 <= _2601;
        1:
            _2608 <= f_lane0_out;
        2:
            _2608 <= _2602;
        3:
            _2608 <= _2603;
        4:
            _2608 <= _2605;
        5:
            _2608 <= f_lane1_out;
        6:
            _2608 <= _2606;
        default:
            _2608 <= _2607;
        endcase
    end
    assign _2598 = f_lane1_out & _2588;
    assign _2597 = ~ f_lane1_out;
    assign _2593 = ~ f_lane0_out;
    assign _2594 = _2593 & _2588;
    assign _2592 = f_lane0_out & _2588;
    assign _2591 = ~ f_lane0_out;
    assign _2683 = { _2681,
                     _2680 };
    assign _2680 = _713[0:0];
    assign _2681 = { _2680,
                     _2680 };
    assign _2682 = { _2681,
                     _2681 };
    assign _2684 = { _2682,
                     _2683 };
    assign _2685 = { _2684,
                     _2680 };
    assign _2686 = _2685 & _2564;
    assign _2562 = _2558 & _2556;
    assign _2561 = _2558 & _2554;
    assign _2560 = _2558 & _2551;
    assign _2558 = ~ _2545;
    assign _2559 = _2558 & _2548;
    assign _2556 = _2553 & _2550;
    assign _2557 = _2545 & _2556;
    assign _2553 = ~ _2546;
    assign _2554 = _2553 & _2547;
    assign _2555 = _2545 & _2554;
    assign _2550 = ~ _2547;
    assign _2551 = _2546 & _2550;
    assign _2552 = _2545 & _2551;
    assign _2547 = _2544[0:0];
    assign _2546 = _2544[1:1];
    assign _2548 = _2546 & _2547;
    assign _2545 = _2544[2:2];
    assign _2549 = _2545 & _2548;
    assign _2563 = { _2549,
                     _2552,
                     _2555,
                     _2557,
                     _2559,
                     _2560,
                     _2561,
                     _2562 };
    assign _2532 = ~ f_entry_now;
    assign _2538 = _2532 & _2537;
    assign _2564 = _2538 ? _2563 : _1420;
    assign _2678 = ~ _2564;
    assign _2674 = _461[15:8];
    assign _2672 = _849[78:71];
    assign _2671 = _843[78:71];
    assign _2670 = _837[78:71];
    assign _2669 = _370[78:71];
    always @* begin
        case (f_winner)
        0:
            _2673 <= _2669;
        1:
            _2673 <= _2670;
        2:
            _2673 <= _2671;
        default:
            _2673 <= _2672;
        endcase
    end
    assign _2675 = f_entry_now ? _2674 : _2673;
    assign _2676 = _2675 & _2520;
    assign _2519 = _461[7:0];
    assign _2517 = _849[70:63];
    assign _2516 = _843[70:63];
    assign _2515 = _837[70:63];
    assign _2514 = _370[70:63];
    always @* begin
        case (f_winner)
        0:
            _2518 <= _2514;
        1:
            _2518 <= _2515;
        2:
            _2518 <= _2516;
        default:
            _2518 <= _2517;
        endcase
    end
    assign _2520 = f_entry_now ? _2519 : _2518;
    assign _2667 = ~ _2520;
    assign _2668 = f_pout & _2667;
    assign _2677 = _2668 | _2676;
    assign _2679 = _2677 & _2678;
    assign _2687 = _2679 | _2686;
    assign _2507 = 2'b00;
    assign _2508 = _778 == _2507;
    assign _2509 = _2508 | _780;
    assign _2510 = f_act_en & _2509;
    assign _2688 = _2510 ? _2687 : f_pout;
    assign _2690 = _2499 ? _1420 : _2688;
    assign _26 = _2690;
    always @(posedge _347) begin
        if (_345)
            f_pout <= _1420;
        else
            f_pout <= _26;
    end
    assign _2588 = f_pout[7:7];
    assign _2583 = { _2576,
                     _2579,
                     _2582 };
    assign _2584 = _2583[23:21];
    always @* begin
        case (_2584)
        0:
            _2599 <= _2588;
        1:
            _2599 <= f_lane0_out;
        2:
            _2599 <= _2591;
        3:
            _2599 <= _2592;
        4:
            _2599 <= _2594;
        5:
            _2599 <= f_lane1_out;
        6:
            _2599 <= _2597;
        default:
            _2599 <= _2598;
        endcase
    end
    assign _2663 = { _2599,
                     _2608,
                     _2617,
                     _2626,
                     _2635,
                     _2644,
                     _2653,
                     _2662 };
    assign _2692 = _2663 & _2691;
    always @(posedge _347) begin
        if (_345)
            _2736 <= _2507;
        else
            _2736 <= _2733;
    end
    assign _2743 = { _2736,
                     _2739,
                     _2742 };
    always @(posedge _347) begin
        if (_345)
            _2702 <= _1204;
        else
            _2702 <= _1328;
    end
    assign _2709 = { _2702,
                     _2704,
                     _2705,
                     _2708 };
    always @(posedge _347) begin
        if (_345)
            _2698 <= _2507;
        else
            _2698 <= f_winner;
    end
    assign _2695 = _1340[5:4];
    assign _2699 = { _2695,
                     _2698 };
    assign _2694 = _1340[3:0];
    assign _2693 = _1331[5:4];
    always @* begin
        case (_2693)
        0:
            _2744 <= _2694;
        1:
            _2744 <= _2699;
        2:
            _2744 <= _2709;
        default:
            _2744 <= _2743;
        endcase
    end
    always @(posedge _347) begin
        if (_345)
            _2749 <= _1204;
        else
            _2749 <= f_viol_now;
    end
    assign _7030 = ~ _107;
    assign _7029 = ~ _108;
    assign _7031 = { _333,
                     _119,
                     _117,
                     _109,
                     _7029,
                     _7030,
                     _106,
                     _105 };
    assign _2805 = _2781 ? _2804 : _2784;
    assign _32 = _2805;
    always @(posedge _347) begin
        if (_345)
            _2784 <= _1420;
        else
            _2784 <= _32;
    end
    assign _33 = _2784;
    assign _7024 = _5592 ? _1420 : _33;
    assign _3015 = 5'b11111;
    assign _3016 = _2810 == _3015;
    assign _3017 = _2807 & _3016;
    always @(posedge _347) begin
        if (_345)
            _3018 <= _1420;
        else
            if (_3017)
                _3018 <= _171;
    end
    assign _3009 = 5'b11110;
    assign _3010 = _2810 == _3009;
    assign _3011 = _2807 & _3010;
    always @(posedge _347) begin
        if (_345)
            _3012 <= _1420;
        else
            if (_3011)
                _3012 <= _171;
    end
    assign _3003 = 5'b11101;
    assign _3004 = _2810 == _3003;
    assign _3005 = _2807 & _3004;
    always @(posedge _347) begin
        if (_345)
            _3006 <= _1420;
        else
            if (_3005)
                _3006 <= _171;
    end
    assign _2997 = 5'b11100;
    assign _2998 = _2810 == _2997;
    assign _2999 = _2807 & _2998;
    always @(posedge _347) begin
        if (_345)
            _3000 <= _1420;
        else
            if (_2999)
                _3000 <= _171;
    end
    assign _2991 = 5'b11011;
    assign _2992 = _2810 == _2991;
    assign _2993 = _2807 & _2992;
    always @(posedge _347) begin
        if (_345)
            _2994 <= _1420;
        else
            if (_2993)
                _2994 <= _171;
    end
    assign _2985 = 5'b11010;
    assign _2986 = _2810 == _2985;
    assign _2987 = _2807 & _2986;
    always @(posedge _347) begin
        if (_345)
            _2988 <= _1420;
        else
            if (_2987)
                _2988 <= _171;
    end
    assign _2979 = 5'b11001;
    assign _2980 = _2810 == _2979;
    assign _2981 = _2807 & _2980;
    always @(posedge _347) begin
        if (_345)
            _2982 <= _1420;
        else
            if (_2981)
                _2982 <= _171;
    end
    assign _2973 = 5'b11000;
    assign _2974 = _2810 == _2973;
    assign _2975 = _2807 & _2974;
    always @(posedge _347) begin
        if (_345)
            _2976 <= _1420;
        else
            if (_2975)
                _2976 <= _171;
    end
    assign _2967 = 5'b10111;
    assign _2968 = _2810 == _2967;
    assign _2969 = _2807 & _2968;
    always @(posedge _347) begin
        if (_345)
            _2970 <= _1420;
        else
            if (_2969)
                _2970 <= _171;
    end
    assign _2961 = 5'b10110;
    assign _2962 = _2810 == _2961;
    assign _2963 = _2807 & _2962;
    always @(posedge _347) begin
        if (_345)
            _2964 <= _1420;
        else
            if (_2963)
                _2964 <= _171;
    end
    assign _2955 = 5'b10101;
    assign _2956 = _2810 == _2955;
    assign _2957 = _2807 & _2956;
    always @(posedge _347) begin
        if (_345)
            _2958 <= _1420;
        else
            if (_2957)
                _2958 <= _171;
    end
    assign _2949 = 5'b10100;
    assign _2950 = _2810 == _2949;
    assign _2951 = _2807 & _2950;
    always @(posedge _347) begin
        if (_345)
            _2952 <= _1420;
        else
            if (_2951)
                _2952 <= _171;
    end
    assign _2943 = 5'b10011;
    assign _2944 = _2810 == _2943;
    assign _2945 = _2807 & _2944;
    always @(posedge _347) begin
        if (_345)
            _2946 <= _1420;
        else
            if (_2945)
                _2946 <= _171;
    end
    assign _2937 = 5'b10010;
    assign _2938 = _2810 == _2937;
    assign _2939 = _2807 & _2938;
    always @(posedge _347) begin
        if (_345)
            _2940 <= _1420;
        else
            if (_2939)
                _2940 <= _171;
    end
    assign _2931 = 5'b10001;
    assign _2932 = _2810 == _2931;
    assign _2933 = _2807 & _2932;
    always @(posedge _347) begin
        if (_345)
            _2934 <= _1420;
        else
            if (_2933)
                _2934 <= _171;
    end
    assign _2925 = 5'b10000;
    assign _2926 = _2810 == _2925;
    assign _2927 = _2807 & _2926;
    always @(posedge _347) begin
        if (_345)
            _2928 <= _1420;
        else
            if (_2927)
                _2928 <= _171;
    end
    assign _2919 = 5'b01111;
    assign _2920 = _2810 == _2919;
    assign _2921 = _2807 & _2920;
    always @(posedge _347) begin
        if (_345)
            _2922 <= _1420;
        else
            if (_2921)
                _2922 <= _171;
    end
    assign _2913 = 5'b01110;
    assign _2914 = _2810 == _2913;
    assign _2915 = _2807 & _2914;
    always @(posedge _347) begin
        if (_345)
            _2916 <= _1420;
        else
            if (_2915)
                _2916 <= _171;
    end
    assign _2907 = 5'b01101;
    assign _2908 = _2810 == _2907;
    assign _2909 = _2807 & _2908;
    always @(posedge _347) begin
        if (_345)
            _2910 <= _1420;
        else
            if (_2909)
                _2910 <= _171;
    end
    assign _2901 = 5'b01100;
    assign _2902 = _2810 == _2901;
    assign _2903 = _2807 & _2902;
    always @(posedge _347) begin
        if (_345)
            _2904 <= _1420;
        else
            if (_2903)
                _2904 <= _171;
    end
    assign _2895 = 5'b01011;
    assign _2896 = _2810 == _2895;
    assign _2897 = _2807 & _2896;
    always @(posedge _347) begin
        if (_345)
            _2898 <= _1420;
        else
            if (_2897)
                _2898 <= _171;
    end
    assign _2889 = 5'b01010;
    assign _2890 = _2810 == _2889;
    assign _2891 = _2807 & _2890;
    always @(posedge _347) begin
        if (_345)
            _2892 <= _1420;
        else
            if (_2891)
                _2892 <= _171;
    end
    assign _2883 = 5'b01001;
    assign _2884 = _2810 == _2883;
    assign _2885 = _2807 & _2884;
    always @(posedge _347) begin
        if (_345)
            _2886 <= _1420;
        else
            if (_2885)
                _2886 <= _171;
    end
    assign _2877 = 5'b01000;
    assign _2878 = _2810 == _2877;
    assign _2879 = _2807 & _2878;
    always @(posedge _347) begin
        if (_345)
            _2880 <= _1420;
        else
            if (_2879)
                _2880 <= _171;
    end
    assign _2871 = 5'b00111;
    assign _2872 = _2810 == _2871;
    assign _2873 = _2807 & _2872;
    always @(posedge _347) begin
        if (_345)
            _2874 <= _1420;
        else
            if (_2873)
                _2874 <= _171;
    end
    assign _2865 = 5'b00110;
    assign _2866 = _2810 == _2865;
    assign _2867 = _2807 & _2866;
    always @(posedge _347) begin
        if (_345)
            _2868 <= _1420;
        else
            if (_2867)
                _2868 <= _171;
    end
    assign _2859 = 5'b00101;
    assign _2860 = _2810 == _2859;
    assign _2861 = _2807 & _2860;
    always @(posedge _347) begin
        if (_345)
            _2862 <= _1420;
        else
            if (_2861)
                _2862 <= _171;
    end
    assign _2853 = 5'b00100;
    assign _2854 = _2810 == _2853;
    assign _2855 = _2807 & _2854;
    always @(posedge _347) begin
        if (_345)
            _2856 <= _1420;
        else
            if (_2855)
                _2856 <= _171;
    end
    assign _2847 = 5'b00011;
    assign _2848 = _2810 == _2847;
    assign _2849 = _2807 & _2848;
    always @(posedge _347) begin
        if (_345)
            _2850 <= _1420;
        else
            if (_2849)
                _2850 <= _171;
    end
    assign _2841 = 5'b00010;
    assign _2842 = _2810 == _2841;
    assign _2843 = _2807 & _2842;
    always @(posedge _347) begin
        if (_345)
            _2844 <= _1420;
        else
            if (_2843)
                _2844 <= _171;
    end
    assign _2835 = 5'b00001;
    assign _2836 = _2810 == _2835;
    assign _2837 = _2807 & _2836;
    always @(posedge _347) begin
        if (_345)
            _2838 <= _1420;
        else
            if (_2837)
                _2838 <= _171;
    end
    assign _2829 = 5'b00000;
    assign _2812 = _2810 + _2835;
    assign _2813 = _2807 ? _2812 : _2810;
    assign _34 = _2813;
    always @(posedge _347) begin
        if (_345)
            _2810 <= _2829;
        else
            _2810 <= _34;
    end
    assign _2830 = _2810 == _2829;
    assign _2831 = _2807 & _2830;
    always @(posedge _347) begin
        if (_345)
            _2832 <= _1420;
        else
            if (_2831)
                _2832 <= _171;
    end
    assign _2825 = _2823 + _2835;
    assign _2826 = _2820 ? _2825 : _2823;
    assign _35 = _2826;
    always @(posedge _347) begin
        if (_345)
            _2823 <= _2829;
        else
            _2823 <= _35;
    end
    always @* begin
        case (_2823)
        0:
            _3019 <= _2832;
        1:
            _3019 <= _2838;
        2:
            _3019 <= _2844;
        3:
            _3019 <= _2850;
        4:
            _3019 <= _2856;
        5:
            _3019 <= _2862;
        6:
            _3019 <= _2868;
        7:
            _3019 <= _2874;
        8:
            _3019 <= _2880;
        9:
            _3019 <= _2886;
        10:
            _3019 <= _2892;
        11:
            _3019 <= _2898;
        12:
            _3019 <= _2904;
        13:
            _3019 <= _2910;
        14:
            _3019 <= _2916;
        15:
            _3019 <= _2922;
        16:
            _3019 <= _2928;
        17:
            _3019 <= _2934;
        18:
            _3019 <= _2940;
        19:
            _3019 <= _2946;
        20:
            _3019 <= _2952;
        21:
            _3019 <= _2958;
        22:
            _3019 <= _2964;
        23:
            _3019 <= _2970;
        24:
            _3019 <= _2976;
        25:
            _3019 <= _2982;
        26:
            _3019 <= _2988;
        27:
            _3019 <= _2994;
        28:
            _3019 <= _3000;
        29:
            _3019 <= _3006;
        30:
            _3019 <= _3012;
        default:
            _3019 <= _3018;
        endcase
    end
    assign _36 = _3019;
    assign _7021 = _108 ? _1420 : _36;
    assign _7015 = _57[47:40];
    assign _7014 = _57[39:32];
    assign _7013 = _57[31:24];
    assign _7012 = _57[23:16];
    assign _7011 = _57[15:8];
    assign _3558 = 3'b111;
    assign _3559 = _3026 == _3558;
    assign _3560 = _3023 & _3559;
    assign _3557 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _347) begin
        if (_345)
            _3561 <= _3557;
        else
            if (_3560)
                _3561 <= _55;
    end
    assign _3552 = 3'b110;
    assign _3553 = _3026 == _3552;
    assign _3554 = _3023 & _3553;
    always @(posedge _347) begin
        if (_345)
            _3555 <= _3557;
        else
            if (_3554)
                _3555 <= _55;
    end
    assign _3546 = 3'b101;
    assign _3547 = _3026 == _3546;
    assign _3548 = _3023 & _3547;
    always @(posedge _347) begin
        if (_345)
            _3549 <= _3557;
        else
            if (_3548)
                _3549 <= _55;
    end
    assign _3540 = 3'b100;
    assign _3541 = _3026 == _3540;
    assign _3542 = _3023 & _3541;
    always @(posedge _347) begin
        if (_345)
            _3543 <= _3557;
        else
            if (_3542)
                _3543 <= _55;
    end
    assign _3534 = 3'b011;
    assign _3535 = _3026 == _3534;
    assign _3536 = _3023 & _3535;
    always @(posedge _347) begin
        if (_345)
            _3537 <= _3557;
        else
            if (_3536)
                _3537 <= _55;
    end
    assign _3528 = 3'b010;
    assign _3529 = _3026 == _3528;
    assign _3530 = _3023 & _3529;
    always @(posedge _347) begin
        if (_345)
            _3531 <= _3557;
        else
            if (_3530)
                _3531 <= _55;
    end
    assign _3522 = 3'b001;
    assign _3523 = _3026 == _3522;
    assign _3524 = _3023 & _3523;
    always @(posedge _347) begin
        if (_345)
            _3525 <= _3557;
        else
            if (_3524)
                _3525 <= _55;
    end
    assign _3028 = _3026 + _3522;
    assign _3029 = _3023 ? _3028 : _3026;
    assign _37 = _3029;
    always @(posedge _347) begin
        if (_345)
            _3026 <= _1212;
        else
            _3026 <= _37;
    end
    assign _3517 = _3026 == _1212;
    assign _3518 = _3023 & _3517;
    assign _2731 = { _2723,
                     f_unexp_now };
    assign _2733 = f_amb_now ? _2507 : _2731;
    assign _3497 = _3388 - _3493;
    assign _3037 = 29'b11111111111111111111111111111;
    assign _3036 = 29'b00000000000000000000000000000;
    assign _3039 = 29'b00000000000000000000000000001;
    assign _3040 = ts_hi_m1 + _3039;
    assign _3033 = ts_reg[2:0];
    assign _3035 = _3033 == _3558;
    assign _3041 = _3035 ? _3040 : ts_hi_m1;
    assign _38 = _3041;
    always @(posedge _347) begin
        if (_345)
            ts_hi_m1 <= _3037;
        else
            ts_hi_m1 <= _38;
    end
    assign _3495 = ts_reg[31:3];
    assign _3059 = _3046 + _3522;
    assign _3055 = _3046 == _3558;
    assign _3056 = ~ _3055;
    assign _3053 = _826[0:0];
    assign _3057 = _3053 & _3056;
    assign _3060 = _3057 ? _3059 : _3046;
    assign _3050 = _826[0:0];
    assign _3051 = ~ _3050;
    assign _3048 = f_changed[0:0];
    assign _3047 = f_chg_now[0:0];
    assign _3049 = _3047 & _3048;
    assign _3052 = _3049 & _3051;
    assign _3062 = _3052 ? _3522 : _3060;
    assign _3043 = _354 == _1411;
    assign _3063 = _3043 ? _3062 : _3046;
    assign _39 = _3063;
    always @(posedge _347) begin
        if (_345)
            _3046 <= _1212;
        else
            _3046 <= _39;
    end
    assign _3486 = _826[0:0];
    assign _3488 = _3486 ? _3046 : _1212;
    assign _3080 = _3067 + _3522;
    assign _3076 = _3067 == _3558;
    assign _3077 = ~ _3076;
    assign _3074 = _826[1:1];
    assign _3078 = _3074 & _3077;
    assign _3081 = _3078 ? _3080 : _3067;
    assign _3071 = _826[1:1];
    assign _3072 = ~ _3071;
    assign _3069 = f_changed[1:1];
    assign _3068 = f_chg_now[1:1];
    assign _3070 = _3068 & _3069;
    assign _3073 = _3070 & _3072;
    assign _3083 = _3073 ? _3522 : _3081;
    assign _3064 = _354 == _1411;
    assign _3084 = _3064 ? _3083 : _3067;
    assign _40 = _3084;
    always @(posedge _347) begin
        if (_345)
            _3067 <= _1212;
        else
            _3067 <= _40;
    end
    assign _3483 = _826[1:1];
    assign _3485 = _3483 ? _3067 : _1212;
    assign _3489 = _3445 ? _3488 : _3485;
    assign _3101 = _3088 + _3522;
    assign _3097 = _3088 == _3558;
    assign _3098 = ~ _3097;
    assign _3095 = _826[2:2];
    assign _3099 = _3095 & _3098;
    assign _3102 = _3099 ? _3101 : _3088;
    assign _3092 = _826[2:2];
    assign _3093 = ~ _3092;
    assign _3090 = f_changed[2:2];
    assign _3089 = f_chg_now[2:2];
    assign _3091 = _3089 & _3090;
    assign _3094 = _3091 & _3093;
    assign _3104 = _3094 ? _3522 : _3102;
    assign _3085 = _354 == _1411;
    assign _3105 = _3085 ? _3104 : _3088;
    assign _41 = _3105;
    always @(posedge _347) begin
        if (_345)
            _3088 <= _1212;
        else
            _3088 <= _41;
    end
    assign _3479 = _826[2:2];
    assign _3481 = _3479 ? _3088 : _1212;
    assign _3122 = _3109 + _3522;
    assign _3118 = _3109 == _3558;
    assign _3119 = ~ _3118;
    assign _3116 = _826[3:3];
    assign _3120 = _3116 & _3119;
    assign _3123 = _3120 ? _3122 : _3109;
    assign _3113 = _826[3:3];
    assign _3114 = ~ _3113;
    assign _3111 = f_changed[3:3];
    assign _3110 = f_chg_now[3:3];
    assign _3112 = _3110 & _3111;
    assign _3115 = _3112 & _3114;
    assign _3125 = _3115 ? _3522 : _3123;
    assign _3106 = _354 == _1411;
    assign _3126 = _3106 ? _3125 : _3109;
    assign _42 = _3126;
    always @(posedge _347) begin
        if (_345)
            _3109 <= _1212;
        else
            _3109 <= _42;
    end
    assign _3476 = _826[3:3];
    assign _3478 = _3476 ? _3109 : _1212;
    assign _3482 = _3448 ? _3481 : _3478;
    assign _3490 = _3447 ? _3489 : _3482;
    assign _3143 = _3130 + _3522;
    assign _3139 = _3130 == _3558;
    assign _3140 = ~ _3139;
    assign _3137 = _826[4:4];
    assign _3141 = _3137 & _3140;
    assign _3144 = _3141 ? _3143 : _3130;
    assign _3134 = _826[4:4];
    assign _3135 = ~ _3134;
    assign _3132 = f_changed[4:4];
    assign _3131 = f_chg_now[4:4];
    assign _3133 = _3131 & _3132;
    assign _3136 = _3133 & _3135;
    assign _3146 = _3136 ? _3522 : _3144;
    assign _3127 = _354 == _1411;
    assign _3147 = _3127 ? _3146 : _3130;
    assign _43 = _3147;
    always @(posedge _347) begin
        if (_345)
            _3130 <= _1212;
        else
            _3130 <= _43;
    end
    assign _3471 = _826[4:4];
    assign _3473 = _3471 ? _3130 : _1212;
    assign _3164 = _3151 + _3522;
    assign _3160 = _3151 == _3558;
    assign _3161 = ~ _3160;
    assign _3158 = _826[5:5];
    assign _3162 = _3158 & _3161;
    assign _3165 = _3162 ? _3164 : _3151;
    assign _3155 = _826[5:5];
    assign _3156 = ~ _3155;
    assign _3153 = f_changed[5:5];
    assign _3152 = f_chg_now[5:5];
    assign _3154 = _3152 & _3153;
    assign _3157 = _3154 & _3156;
    assign _3167 = _3157 ? _3522 : _3165;
    assign _3148 = _354 == _1411;
    assign _3168 = _3148 ? _3167 : _3151;
    assign _44 = _3168;
    always @(posedge _347) begin
        if (_345)
            _3151 <= _1212;
        else
            _3151 <= _44;
    end
    assign _3468 = _826[5:5];
    assign _3470 = _3468 ? _3151 : _1212;
    assign _3474 = _3452 ? _3473 : _3470;
    assign _3185 = _3172 + _3522;
    assign _3181 = _3172 == _3558;
    assign _3182 = ~ _3181;
    assign _3179 = _826[6:6];
    assign _3183 = _3179 & _3182;
    assign _3186 = _3183 ? _3185 : _3172;
    assign _3176 = _826[6:6];
    assign _3177 = ~ _3176;
    assign _3174 = f_changed[6:6];
    assign _3173 = f_chg_now[6:6];
    assign _3175 = _3173 & _3174;
    assign _3178 = _3175 & _3177;
    assign _3188 = _3178 ? _3522 : _3186;
    assign _3169 = _354 == _1411;
    assign _3189 = _3169 ? _3188 : _3172;
    assign _45 = _3189;
    always @(posedge _347) begin
        if (_345)
            _3172 <= _1212;
        else
            _3172 <= _45;
    end
    assign _3464 = _826[6:6];
    assign _3466 = _3464 ? _3172 : _1212;
    assign _3206 = _3193 + _3522;
    assign _3202 = _3193 == _3558;
    assign _3203 = ~ _3202;
    assign _3200 = _826[7:7];
    assign _3204 = _3200 & _3203;
    assign _3207 = _3204 ? _3206 : _3193;
    assign _3197 = _826[7:7];
    assign _3198 = ~ _3197;
    assign _3195 = f_changed[7:7];
    assign _3194 = f_chg_now[7:7];
    assign _3196 = _3194 & _3195;
    assign _3199 = _3196 & _3198;
    assign _3209 = _3199 ? _3522 : _3207;
    assign _3190 = _354 == _1411;
    assign _3210 = _3190 ? _3209 : _3193;
    assign _46 = _3210;
    always @(posedge _347) begin
        if (_345)
            _3193 <= _1212;
        else
            _3193 <= _46;
    end
    assign _3461 = _826[7:7];
    assign _3463 = _3461 ? _3193 : _1212;
    assign _3467 = _3455 ? _3466 : _3463;
    assign _3475 = _3454 ? _3474 : _3467;
    assign _3491 = _3451 ? _3490 : _3475;
    assign _3456 = _855[7:7];
    assign _3455 = _855[6:6];
    assign _3457 = _3455 | _3456;
    assign _3453 = _855[5:5];
    assign _3452 = _855[4:4];
    assign _3454 = _3452 | _3453;
    assign _3458 = _3454 | _3457;
    assign _3449 = _855[3:3];
    assign _3448 = _855[2:2];
    assign _3450 = _3448 | _3449;
    assign _3446 = _855[1:1];
    assign _3445 = _855[0:0];
    assign _3447 = _3445 | _3446;
    assign _3451 = _3447 | _3450;
    assign _3459 = _3451 | _3458;
    assign _3492 = _3459 ? _3491 : _1212;
    assign _3229 = _3216 + _3522;
    assign _3225 = _3216 == _3558;
    assign _3226 = ~ _3225;
    assign _3223 = f_changed[0:0];
    assign _3227 = _3223 & _3226;
    assign _3230 = _3227 ? _3229 : _3216;
    assign _3220 = f_changed[0:0];
    assign _3221 = ~ _3220;
    assign _3219 = f_chg_now[0:0];
    assign _3222 = _3219 & _3221;
    assign _3232 = _3222 ? _3522 : _3230;
    assign _3213 = _354 == _1412;
    assign _3218 = _3213 ? _1212 : _3216;
    assign _3211 = _354 == _1411;
    assign _3233 = _3211 ? _3232 : _3218;
    assign _47 = _3233;
    always @(posedge _347) begin
        if (_345)
            _3216 <= _1212;
        else
            _3216 <= _47;
    end
    assign _3434 = f_watch[0:0];
    assign _3433 = f_changed[0:0];
    assign _3435 = _3433 & _3434;
    assign _3437 = _3435 ? _3216 : _1212;
    assign _3251 = _3238 + _3522;
    assign _3247 = _3238 == _3558;
    assign _3248 = ~ _3247;
    assign _3245 = f_changed[1:1];
    assign _3249 = _3245 & _3248;
    assign _3252 = _3249 ? _3251 : _3238;
    assign _3242 = f_changed[1:1];
    assign _3243 = ~ _3242;
    assign _3241 = f_chg_now[1:1];
    assign _3244 = _3241 & _3243;
    assign _3254 = _3244 ? _3522 : _3252;
    assign _3235 = _354 == _1412;
    assign _3240 = _3235 ? _1212 : _3238;
    assign _3234 = _354 == _1411;
    assign _3255 = _3234 ? _3254 : _3240;
    assign _48 = _3255;
    always @(posedge _347) begin
        if (_345)
            _3238 <= _1212;
        else
            _3238 <= _48;
    end
    assign _3429 = f_watch[1:1];
    assign _3428 = f_changed[1:1];
    assign _3430 = _3428 & _3429;
    assign _3432 = _3430 ? _3238 : _1212;
    assign _3438 = _3432 < _3437;
    assign _3439 = _3438 ? _3437 : _3432;
    assign _3273 = _3260 + _3522;
    assign _3269 = _3260 == _3558;
    assign _3270 = ~ _3269;
    assign _3267 = f_changed[2:2];
    assign _3271 = _3267 & _3270;
    assign _3274 = _3271 ? _3273 : _3260;
    assign _3264 = f_changed[2:2];
    assign _3265 = ~ _3264;
    assign _3263 = f_chg_now[2:2];
    assign _3266 = _3263 & _3265;
    assign _3276 = _3266 ? _3522 : _3274;
    assign _3257 = _354 == _1412;
    assign _3262 = _3257 ? _1212 : _3260;
    assign _3256 = _354 == _1411;
    assign _3277 = _3256 ? _3276 : _3262;
    assign _49 = _3277;
    always @(posedge _347) begin
        if (_345)
            _3260 <= _1212;
        else
            _3260 <= _49;
    end
    assign _3422 = f_watch[2:2];
    assign _3421 = f_changed[2:2];
    assign _3423 = _3421 & _3422;
    assign _3425 = _3423 ? _3260 : _1212;
    assign _3295 = _3282 + _3522;
    assign _3291 = _3282 == _3558;
    assign _3292 = ~ _3291;
    assign _3289 = f_changed[3:3];
    assign _3293 = _3289 & _3292;
    assign _3296 = _3293 ? _3295 : _3282;
    assign _3286 = f_changed[3:3];
    assign _3287 = ~ _3286;
    assign _3285 = f_chg_now[3:3];
    assign _3288 = _3285 & _3287;
    assign _3298 = _3288 ? _3522 : _3296;
    assign _3279 = _354 == _1412;
    assign _3284 = _3279 ? _1212 : _3282;
    assign _3278 = _354 == _1411;
    assign _3299 = _3278 ? _3298 : _3284;
    assign _50 = _3299;
    always @(posedge _347) begin
        if (_345)
            _3282 <= _1212;
        else
            _3282 <= _50;
    end
    assign _3417 = f_watch[3:3];
    assign _3416 = f_changed[3:3];
    assign _3418 = _3416 & _3417;
    assign _3420 = _3418 ? _3282 : _1212;
    assign _3426 = _3420 < _3425;
    assign _3427 = _3426 ? _3425 : _3420;
    assign _3440 = _3427 < _3439;
    assign _3441 = _3440 ? _3439 : _3427;
    assign _3317 = _3304 + _3522;
    assign _3313 = _3304 == _3558;
    assign _3314 = ~ _3313;
    assign _3311 = f_changed[4:4];
    assign _3315 = _3311 & _3314;
    assign _3318 = _3315 ? _3317 : _3304;
    assign _3308 = f_changed[4:4];
    assign _3309 = ~ _3308;
    assign _3307 = f_chg_now[4:4];
    assign _3310 = _3307 & _3309;
    assign _3320 = _3310 ? _3522 : _3318;
    assign _3301 = _354 == _1412;
    assign _3306 = _3301 ? _1212 : _3304;
    assign _3300 = _354 == _1411;
    assign _3321 = _3300 ? _3320 : _3306;
    assign _51 = _3321;
    always @(posedge _347) begin
        if (_345)
            _3304 <= _1212;
        else
            _3304 <= _51;
    end
    assign _3408 = f_watch[4:4];
    assign _3407 = f_changed[4:4];
    assign _3409 = _3407 & _3408;
    assign _3411 = _3409 ? _3304 : _1212;
    assign _3339 = _3326 + _3522;
    assign _3335 = _3326 == _3558;
    assign _3336 = ~ _3335;
    assign _3333 = f_changed[5:5];
    assign _3337 = _3333 & _3336;
    assign _3340 = _3337 ? _3339 : _3326;
    assign _3330 = f_changed[5:5];
    assign _3331 = ~ _3330;
    assign _3329 = f_chg_now[5:5];
    assign _3332 = _3329 & _3331;
    assign _3342 = _3332 ? _3522 : _3340;
    assign _3323 = _354 == _1412;
    assign _3328 = _3323 ? _1212 : _3326;
    assign _3322 = _354 == _1411;
    assign _3343 = _3322 ? _3342 : _3328;
    assign _52 = _3343;
    always @(posedge _347) begin
        if (_345)
            _3326 <= _1212;
        else
            _3326 <= _52;
    end
    assign _3403 = f_watch[5:5];
    assign _3402 = f_changed[5:5];
    assign _3404 = _3402 & _3403;
    assign _3406 = _3404 ? _3326 : _1212;
    assign _3412 = _3406 < _3411;
    assign _3413 = _3412 ? _3411 : _3406;
    assign _3361 = _3348 + _3522;
    assign _3357 = _3348 == _3558;
    assign _3358 = ~ _3357;
    assign _3355 = f_changed[6:6];
    assign _3359 = _3355 & _3358;
    assign _3362 = _3359 ? _3361 : _3348;
    assign _3352 = f_changed[6:6];
    assign _3353 = ~ _3352;
    assign _3351 = f_chg_now[6:6];
    assign _3354 = _3351 & _3353;
    assign _3364 = _3354 ? _3522 : _3362;
    assign _3345 = _354 == _1412;
    assign _3350 = _3345 ? _1212 : _3348;
    assign _3344 = _354 == _1411;
    assign _3365 = _3344 ? _3364 : _3350;
    assign _53 = _3365;
    always @(posedge _347) begin
        if (_345)
            _3348 <= _1212;
        else
            _3348 <= _53;
    end
    assign _3396 = f_watch[6:6];
    assign _3395 = f_changed[6:6];
    assign _3397 = _3395 & _3396;
    assign _3399 = _3397 ? _3348 : _1212;
    assign _3383 = _3370 + _3522;
    assign _3379 = _3370 == _3558;
    assign _3380 = ~ _3379;
    assign _3377 = f_changed[7:7];
    assign _3381 = _3377 & _3380;
    assign _3384 = _3381 ? _3383 : _3370;
    assign _3374 = f_changed[7:7];
    assign _3375 = ~ _3374;
    assign _3373 = f_chg_now[7:7];
    assign _3376 = _3373 & _3375;
    assign _3386 = _3376 ? _3522 : _3384;
    assign _3367 = _354 == _1412;
    assign _3372 = _3367 ? _1212 : _3370;
    assign _3366 = _354 == _1411;
    assign _3387 = _3366 ? _3386 : _3372;
    assign _54 = _3387;
    always @(posedge _347) begin
        if (_345)
            _3370 <= _1212;
        else
            _3370 <= _54;
    end
    assign _3391 = f_watch[7:7];
    assign _3390 = f_changed[7:7];
    assign _3392 = _3390 & _3391;
    assign _3394 = _3392 ? _3370 : _1212;
    assign _3400 = _3394 < _3399;
    assign _3401 = _3400 ? _3399 : _3394;
    assign _3414 = _3401 < _3413;
    assign _3415 = _3414 ? _3413 : _3401;
    assign _3442 = _3415 < _3441;
    assign _3443 = _3442 ? _3441 : _3415;
    assign _3444 = f_unexp_now ? _3443 : _1212;
    assign _3493 = f_amb_now ? _3492 : _3444;
    assign _3388 = ts_reg[2:0];
    assign _3494 = _3388 < _3493;
    assign _3496 = _3494 ? ts_hi_m1 : _3495;
    assign _3498 = { _3496,
                     _3497 };
    assign _3499 = { _3498,
                     _1340,
                     _2733,
                     _377 };
    always @(posedge _347) begin
        if (_345)
            _3502 <= _3557;
        else
            _3502 <= _3499;
    end
    assign _55 = _3502;
    always @(posedge _347) begin
        if (_345)
            _3519 <= _3557;
        else
            if (_3518)
                _3519 <= _55;
    end
    assign _3512 = _3510 + _3522;
    assign _3513 = _3507 ? _3512 : _3510;
    assign _56 = _3513;
    always @(posedge _347) begin
        if (_345)
            _3510 <= _1212;
        else
            _3510 <= _56;
    end
    always @* begin
        case (_3510)
        0:
            _3562 <= _3519;
        1:
            _3562 <= _3525;
        2:
            _3562 <= _3531;
        3:
            _3562 <= _3537;
        4:
            _3562 <= _3543;
        5:
            _3562 <= _3549;
        6:
            _3562 <= _3555;
        default:
            _3562 <= _3561;
        endcase
    end
    assign _57 = _3562;
    assign _7010 = _57[7:0];
    assign _7009 = _1468[2:0];
    always @* begin
        case (_7009)
        0:
            _7016 <= _7010;
        1:
            _7016 <= _7011;
        2:
            _7016 <= _7012;
        3:
            _7016 <= _7013;
        4:
            _7016 <= _7014;
        default:
            _7016 <= _7015;
        endcase
    end
    assign _7018 = _107 ? _1420 : _7016;
    assign _7007 = _60[31:24];
    assign _7006 = _60[23:16];
    assign _7005 = _60[15:8];
    assign _59 = ram_cov_rdata;
    assign _3563 = ~ f_sweeping;
    assign _3564 = _1448 & _3563;
    assign _3566 = _3564 ? _59 : _1387;
    assign _60 = _3566;
    assign _7004 = _60[7:0];
    assign _7003 = _1468[1:0];
    always @* begin
        case (_7003)
        0:
            _7008 <= _7004;
        1:
            _7008 <= _7005;
        2:
            _7008 <= _7006;
        default:
            _7008 <= _7007;
        endcase
    end
    assign _6997 = _61[23:20];
    assign _6998 = { _2382,
                     _6997 };
    assign _6995 = _61[19:12];
    assign _6993 = _61[11:8];
    assign _6994 = { _2382,
                     _6993 };
    assign _3567 = { _1864,
                     _2238 };
    assign _61 = _3567;
    assign _6991 = _61[7:0];
    assign _6990 = _68[39:32];
    assign _6989 = _68[31:24];
    assign _6988 = _68[23:16];
    assign _6987 = _68[15:8];
    assign _3602 = 8'b00000001;
    assign _3603 = _3597 + _3602;
    assign _3599 = _3597 == _1418;
    assign _3600 = ~ _3599;
    assign _3591 = ~ _2175;
    assign _3588 = _2214 == _1212;
    assign _3589 = ~ _3588;
    assign _3585 = _1922 | _748;
    assign _3582 = ~ _2177;
    assign _3583 = _3581 & _3582;
    assign _3584 = _3583 & _1926;
    assign _3586 = _3584 & _3585;
    assign _3590 = _3586 & _3589;
    assign _3592 = _3590 & _3591;
    assign _3578 = _3573 & _3577;
    assign _3593 = _3578 | _3592;
    assign _3594 = _3593 | _100;
    assign _3601 = _3594 & _3600;
    assign _3604 = _3601 ? _3603 : _3597;
    assign _3606 = _3570 ? _1420 : _3604;
    assign _62 = _3606;
    always @(posedge _347) begin
        if (_345)
            _3597 <= _1420;
        else
            _3597 <= _62;
    end
    assign _3645 = _3639 + _3602;
    assign _3641 = _3639 == _1418;
    assign _3642 = ~ _3641;
    assign _3633 = ~ _1782;
    assign _3630 = _1821 == _1212;
    assign _3631 = ~ _3630;
    assign _3627 = _1526 | _762;
    assign _3624 = ~ _1784;
    assign _3625 = _3623 & _3624;
    assign _3626 = _3625 & _1530;
    assign _3628 = _3626 & _3627;
    assign _3632 = _3628 & _3631;
    assign _3634 = _3632 & _3633;
    assign _3577 = _3574 ? _3576 : _722;
    assign _3619 = _3616 & _3577;
    assign _3620 = _3618 | _3619;
    assign _3635 = _3620 | _3634;
    assign _3636 = _3635 | _99;
    assign _3643 = _3636 & _3642;
    assign _3646 = _3643 ? _3645 : _3639;
    assign _3648 = _3570 ? _1420 : _3646;
    assign _63 = _3648;
    always @(posedge _347) begin
        if (_345)
            _3639 <= _1420;
        else
            _3639 <= _63;
    end
    assign _3684 = _3678 + _3602;
    assign _3680 = _3678 == _1418;
    assign _3681 = ~ _3680;
    assign _3674 = _3671 & _722;
    assign _3675 = _3673 | _3674;
    assign _3682 = _3675 & _3681;
    assign _3685 = _3682 ? _3684 : _3678;
    assign _3687 = _3570 ? _1420 : _3685;
    assign _64 = _3687;
    always @(posedge _347) begin
        if (_345)
            _3678 <= _1420;
        else
            _3678 <= _64;
    end
    assign _3697 = _3691 + _3602;
    assign _3693 = _3691 == _1418;
    assign _3694 = ~ _3693;
    assign _3695 = _3688 & _3694;
    assign _3698 = _3695 ? _3697 : _3691;
    assign _3700 = _3570 ? _1420 : _3698;
    assign _65 = _3700;
    always @(posedge _347) begin
        if (_345)
            _3691 <= _1420;
        else
            _3691 <= _65;
    end
    assign _3729 = _3723 + _3602;
    assign _3725 = _3723 == _1418;
    assign _3726 = ~ _3725;
    assign _3727 = _3720 & _3726;
    assign _3730 = _3727 ? _3729 : _3723;
    assign _3714 = _1398[5:5];
    assign _3713 = _3711 == _2382;
    assign _3715 = _3713 ? _3714 : _1204;
    assign _3716 = _3709 ? _3715 : _1204;
    assign _66 = _3716;
    always @(posedge _347) begin
        if (_345)
            _3570 <= _1204;
        else
            _3570 <= _66;
    end
    assign _3732 = _3570 ? _1420 : _3730;
    assign _67 = _3732;
    always @(posedge _347) begin
        if (_345)
            _3723 <= _1420;
        else
            _3723 <= _67;
    end
    assign _3733 = { _3723,
                     _3691,
                     _3678,
                     _3639,
                     _3597 };
    assign _68 = _3733;
    assign _6986 = _68[7:0];
    assign _6985 = _1468[3:0];
    always @* begin
        case (_6985)
        0:
            _7000 <= _6986;
        1:
            _7000 <= _6987;
        2:
            _7000 <= _6988;
        3:
            _7000 <= _6989;
        4:
            _7000 <= _6990;
        5:
            _7000 <= _6991;
        6:
            _7000 <= _6994;
        7:
            _7000 <= _6995;
        8:
            _7000 <= _6998;
        default:
            _7000 <= _1420;
        endcase
    end
    assign _69 = _1510;
    assign _6981 = { gnd,
                     _69 };
    assign _6980 = { _1212,
                     _2764 };
    assign _6977 = _2752[4:0];
    assign _6975 = _2752[5:5];
    assign _6978 = { _6975,
                     _2507,
                     _6977 };
    assign _6974 = 8'b01000000;
    assign _6973 = 8'b00100000;
    assign _6972 = 8'b00100100;
    assign _6971 = 8'b00000010;
    assign _3787 = 1'b1;
    assign _3749 = f_act_en & _3748;
    assign _3783 = _3749 & _3782;
    assign _3788 = _3783 ? _3787 : _3786;
    assign _3790 = _3736 ? _1204 : _3788;
    assign _70 = _3790;
    always @(posedge _347) begin
        if (_345)
            _3786 <= _1204;
        else
            _3786 <= _70;
    end
    assign _71 = _3786;
    assign _72 = f_sweeping;
    assign _73 = f_image_valid;
    assign _6970 = { _73,
                     _72,
                     _71,
                     _2829 };
    assign _3799 = _1468[3:0];
    assign _3801 = _3799 == _2372;
    assign _3802 = _3801 ? _1398 : _2576;
    assign _3803 = _3798 ? _3802 : _2576;
    assign _74 = _3803;
    always @(posedge _347) begin
        if (_345)
            _2576 <= _1420;
        else
            _2576 <= _74;
    end
    assign _3804 = _1468[3:0];
    assign _3806 = _3804 == _2377;
    assign _3807 = _3806 ? _1398 : _2579;
    assign _3808 = _3798 ? _3807 : _2579;
    assign _75 = _3808;
    always @(posedge _347) begin
        if (_345)
            _2579 <= _1420;
        else
            _2579 <= _75;
    end
    assign _3809 = _1468[3:0];
    assign _3811 = _3809 == _2382;
    assign _3812 = _3811 ? _1398 : _2582;
    assign _3813 = _3798 ? _3812 : _2582;
    assign _76 = _3813;
    always @(posedge _347) begin
        if (_345)
            _2582 <= _1420;
        else
            _2582 <= _76;
    end
    assign _6968 = _1468[3:0];
    always @* begin
        case (_6968)
        0:
            _6983 <= _2582;
        1:
            _6983 <= _2579;
        2:
            _6983 <= _2576;
        3:
            _6983 <= _6970;
        4:
            _6983 <= _6971;
        5:
            _6983 <= _6972;
        6:
            _6983 <= _6973;
        7:
            _6983 <= _6974;
        8:
            _6983 <= _6631;
        9:
            _6983 <= _6639;
        10:
            _6983 <= _6647;
        11:
            _6983 <= _6655;
        12:
            _6983 <= _6978;
        13:
            _6983 <= _6980;
        14:
            _6983 <= _6981;
        default:
            _6983 <= _1420;
        endcase
    end
    assign _6964 = _79[15:8];
    assign _3847 = _3845 ? _3522 : _3836;
    assign _3835 = f_lane0_out ? _3540 : _3528;
    assign _3836 = _3829 ? _3835 : _3832;
    assign _3848 = _2120 ? _3847 : _3836;
    assign _3850 = _3815 ? _1212 : _3848;
    assign _3852 = _3581 ? _1212 : _3850;
    assign _77 = _3852;
    always @(posedge _347) begin
        if (_345)
            _3832 <= _1212;
        else
            _3832 <= _77;
    end
    assign _3893 = { _748,
                     _751,
                     _754,
                     _757,
                     gnd,
                     _3832 };
    assign _3886 = _3884 ? _3522 : _3875;
    assign _3874 = f_lane1_out ? _3540 : _3528;
    assign _3875 = _3868 ? _3874 : _3871;
    assign _3887 = _1727 ? _3886 : _3875;
    assign _3889 = _3854 ? _1212 : _3887;
    assign _3891 = _3623 ? _1212 : _3889;
    assign _78 = _3891;
    always @(posedge _347) begin
        if (_345)
            _3871 <= _1212;
        else
            _3871 <= _78;
    end
    assign _3892 = { _762,
                     _765,
                     _768,
                     _771,
                     gnd,
                     _3871 };
    assign _3894 = { _3892,
                     _3893 };
    assign _79 = _3894;
    assign _6963 = _79[7:0];
    assign _6962 = _3900[23:16];
    assign _6961 = _3900[15:8];
    assign _3899 = 24'b000000000000000000000000;
    assign _3911 = _82[31:8];
    assign _3907 = _1468[3:0];
    assign _3909 = _3907 == _2342;
    assign _3905 = _1382 == _1212;
    assign _3903 = _1374 & _1379;
    assign _3906 = _3903 & _3905;
    assign _3910 = _3906 & _3909;
    assign _3912 = _3910 ? _3911 : _3900;
    assign _3913 = _3902 ? _3912 : _3900;
    assign _3914 = _3897 ? _3913 : _3900;
    assign _80 = _3914;
    always @(posedge _347) begin
        if (_345)
            _3900 <= _3899;
        else
            _3900 <= _80;
    end
    assign _6960 = _3900[7:0];
    assign _3915 = 32'b00000000000000000000000000000001;
    assign _3916 = ts_reg + _3915;
    assign _81 = _3916;
    always @(posedge _347) begin
        if (_345)
            ts_reg <= _1387;
        else
            ts_reg <= _81;
    end
    assign _82 = ts_reg;
    assign _6959 = _82[7:0];
    assign _83 = _1340;
    assign _6958 = { _2507,
                     _83 };
    assign _3989 = _3985 ? _3977 : _3988;
    assign _3991 = _3736 ? _1212 : _3989;
    assign _84 = _3991;
    always @(posedge _347) begin
        if (_345)
            _3988 <= _1212;
        else
            _3988 <= _84;
    end
    assign _85 = _3988;
    assign _3984 = ~ _3983;
    assign _3974 = _3922 ? _3522 : _3528;
    assign _3971 = _3946 ? _3534 : _3540;
    assign _3975 = _3938 ? _3974 : _3971;
    assign _3967 = _3955 ? _3546 : _3552;
    assign _3968 = _3960 ? _3967 : _3558;
    assign _3976 = _3951 ? _3975 : _3968;
    assign _3959 = _3958 & _3574;
    assign _3952 = _1847 | _1446;
    assign _3953 = _3952 | _3930;
    assign _3954 = _3953 | _1500;
    assign _3955 = f_sweeping & _3954;
    assign _3960 = _3955 | _3959;
    assign _3961 = _3960 | _1516;
    assign _3947 = f_image_valid & _2498;
    assign _3948 = ~ _3947;
    assign _3949 = _2483 & _3948;
    assign _3944 = _3941[1:1];
    assign _3945 = _3944 & _2425;
    assign _3999 = _1468[5:5];
    assign _4001 = _3999 == _1204;
    assign _4003 = _4001 ? _1411 : _2507;
    assign _3996 = _1468[5:5];
    assign _3998 = _3996 == _3787;
    assign _4005 = _3998 ? _1412 : _4003;
    assign _4006 = _3994 ? _4005 : _2507;
    assign _86 = _4006;
    always @(posedge _347) begin
        if (_345)
            _3941 <= _2507;
        else
            _3941 <= _86;
    end
    assign _3942 = _3941[0:0];
    assign _3943 = _3942 & _2399;
    assign _3946 = _3943 | _3945;
    assign _3950 = _3946 | _3949;
    assign _87 = _1336;
    always @(posedge _347) begin
        if (_345)
            _1404 <= _1204;
        else
            _1404 <= _87;
    end
    assign _3935 = _1336 | _1404;
    assign _3934 = _1446 & _1448;
    assign _3936 = _3934 & _3935;
    assign _3932 = ~ _1448;
    assign _3929 = _1382 == _3528;
    assign _3924 = _1366 == _1212;
    assign _3925 = _3897 & _3924;
    assign _3926 = _3925 & _1374;
    assign _3927 = _3926 & _1379;
    assign _3930 = _3927 & _3929;
    assign _1470 = 2'b11;
    assign _1469 = _1468[1:0];
    assign _1471 = _1469 == _1470;
    assign _4009 = _1471 ? _3787 : _1204;
    assign _1384 = _1382 == _3528;
    assign _1385 = _1381 & _1384;
    assign _4010 = _1385 ? _4009 : _1204;
    assign _88 = _4010;
    always @(posedge _347) begin
        if (_345)
            _1446 <= _1204;
        else
            _1446 <= _88;
    end
    assign _3931 = _1446 | _3930;
    assign _3933 = _3931 & _3932;
    assign _3937 = _3933 | _3936;
    assign _3921 = ~ _1448;
    assign _3920 = _1847 | _3919;
    assign _3922 = _3920 & _3921;
    assign _3938 = _3922 | _3937;
    assign _3951 = _3938 | _3950;
    assign _3962 = _3951 | _3961;
    assign _3977 = _3962 ? _3976 : _1212;
    assign _3979 = _3977 == _1212;
    assign _3980 = ~ _3979;
    assign _3985 = _3980 & _3984;
    assign _4017 = _3985 ? _3787 : _3983;
    assign _4013 = _1398[3:3];
    assign _4012 = _3711 == _2382;
    assign _4014 = _4012 ? _4013 : _1204;
    assign _4015 = _3709 ? _4014 : _1204;
    assign _89 = _4015;
    always @(posedge _347) begin
        if (_345)
            _3736 <= _1204;
        else
            _3736 <= _89;
    end
    assign _4019 = _3736 ? _1204 : _4017;
    assign _90 = _4019;
    always @(posedge _347) begin
        if (_345)
            _3983 <= _1204;
        else
            _3983 <= _90;
    end
    assign _91 = _3983;
    assign _92 = _720;
    assign _93 = _1341;
    always @(posedge _347) begin
        if (_345)
            _1344 <= _1420;
        else
            _1344 <= _93;
    end
    assign _1341 = { _1340,
                     f_winner };
    assign _3718 = _1341 == _1344;
    assign _3719 = ~ _3718;
    assign _4020 = ~ _1336;
    assign _4021 = _1333 & _4020;
    assign _94 = _4021;
    always @(posedge _347) begin
        if (_345)
            _1336 <= _1204;
        else
            _1336 <= _94;
    end
    assign _1332 = _1331[2:2];
    assign _1333 = _1328 & _1332;
    assign _3717 = _1333 & _1336;
    assign _3720 = _3717 & _3719;
    assign _4023 = _3720 ? _3787 : _2742;
    assign _4025 = _2499 ? _1204 : _4023;
    assign _95 = _4025;
    always @(posedge _347) begin
        if (_345)
            _2742 <= _1204;
        else
            _2742 <= _95;
    end
    assign _96 = _2742;
    assign _3688 = _113 & _3021;
    assign _4030 = _3688 ? _3787 : _4028;
    assign _4032 = _2499 ? _1204 : _4030;
    assign _97 = _4032;
    always @(posedge _347) begin
        if (_345)
            _4028 <= _1204;
        else
            _4028 <= _97;
    end
    assign _98 = _4028;
    assign _4033 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4033;
    assign _99 = f_pkt_drop1;
    assign _4035 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4035;
    assign _100 = f_pkt_drop0;
    assign _4042 = _100 | _99;
    assign _4040 = _288 & _3576;
    assign _3672 = ~ _3671;
    assign _3665 = _3651 & f_eng_push;
    assign _3673 = _3665 & _3672;
    assign _3617 = ~ _3616;
    assign _3613 = _3609 & _3612;
    assign _3618 = _3613 & _3617;
    assign _4037 = _3618 | _3673;
    assign _101 = _4037;
    assign _4038 = f_rx_push & _722;
    assign _4039 = _4038 | _101;
    assign _4041 = _4039 | _4040;
    assign _4043 = _4041 | _4042;
    assign _4045 = _4043 ? _3787 : _2739;
    assign _4047 = _2499 ? _1204 : _4045;
    assign _102 = _4047;
    always @(posedge _347) begin
        if (_345)
            _2739 <= _1204;
        else
            _2739 <= _102;
    end
    assign _103 = _2739;
    assign _6956 = { _103,
                     _98,
                     _96,
                     _92,
                     _91,
                     _85 };
    assign _4049 = _3711 == _2362;
    assign _4050 = _4049 ? _1398 : _2573;
    assign _4051 = _3709 ? _4050 : _2573;
    assign _104 = _4051;
    always @(posedge _347) begin
        if (_345)
            _2573 <= _1420;
        else
            _2573 <= _104;
    end
    assign _6955 = { _2507,
                     _2495 };
    assign _6953 = { _2507,
                     _2490 };
    assign _6951 = { _2507,
                     _1331 };
    assign _105 = f_in_fetch;
    assign _106 = _3576;
    assign _107 = _2771;
    assign _6948 = ~ _107;
    assign _108 = _2818;
    assign _6947 = ~ _108;
    assign _2703 = _461[60:60];
    assign _2704 = f_in_eval & _2703;
    assign _109 = _2704;
    assign _4060 = _461[61:61];
    assign _4061 = f_entry_now & _4060;
    assign _4063 = _4061 ? _3787 : _2777;
    assign _4054 = _1398[2:2];
    assign _4053 = _3711 == _2382;
    assign _4055 = _4053 ? _4054 : _1204;
    assign _4056 = _3709 ? _4055 : _1204;
    assign _110 = _4056;
    always @(posedge _347) begin
        if (_345)
            _4059 <= _1204;
        else
            _4059 <= _110;
    end
    assign _4065 = _4059 ? _1204 : _4063;
    assign _4067 = _2499 ? _1204 : _4065;
    assign _111 = _4067;
    always @(posedge _347) begin
        if (_345)
            _2777 <= _1204;
        else
            _2777 <= _111;
    end
    assign _4087 = _114 + _2377;
    assign _4085 = _114 - _2377;
    assign _4088 = _3023 ? _4087 : _4085;
    assign _3506 = ~ _2771;
    assign _4073 = _1468[2:0];
    assign _4075 = _4073 == _3546;
    assign _4071 = _1382 == _3534;
    assign _4072 = _4069 & _4071;
    assign _4076 = _4072 & _4075;
    assign _4079 = _4076 ? _3787 : _1204;
    assign _112 = _4079;
    always @(posedge _347) begin
        if (_345)
            _3505 <= _1204;
        else
            _3505 <= _112;
    end
    assign _3507 = _3505 & _3506;
    assign _3021 = _114 == _2342;
    assign _3022 = ~ _3021;
    always @(posedge _347) begin
        if (_345)
            _4082 <= _1204;
        else
            _4082 <= f_viol_now;
    end
    assign _113 = _4082;
    assign _3023 = _113 & _3022;
    assign _4083 = _3023 ^ _3507;
    assign _4089 = _4083 ? _4088 : _114;
    always @(posedge _347) begin
        if (_345)
            _4092 <= _2382;
        else
            _4092 <= _4089;
    end
    assign _114 = _4092;
    assign _2771 = _114 == _2382;
    assign _2772 = ~ _2771;
    assign _4096 = _1398[4:0];
    assign _4093 = _1468[3:0];
    assign _4095 = _4093 == _2317;
    assign _4097 = _4095 ? _4096 : _2764;
    assign _4098 = _3798 ? _4097 : _2764;
    assign _115 = _4098;
    always @(posedge _347) begin
        if (_345)
            _2764 <= _2829;
        else
            _2764 <= _115;
    end
    assign _2765 = { gnd,
                     _2764 };
    assign _2766 = _2765 < _289;
    assign _2767 = ~ _2766;
    assign _2761 = _2752[5:5];
    assign _2768 = _2761 & _2767;
    assign _2751 = 6'b000000;
    assign _4103 = _1398[4:0];
    assign _4102 = _1398[7:7];
    assign _4104 = { _4102,
                     _4103 };
    assign _4099 = _1468[3:0];
    assign _4101 = _4099 == _2322;
    assign _4105 = _4101 ? _4104 : _2752;
    assign _4106 = _3798 ? _4105 : _2752;
    assign _116 = _4106;
    always @(posedge _347) begin
        if (_345)
            _2752 <= _2751;
        else
            _2752 <= _116;
    end
    assign _2753 = _2752[4:0];
    assign _2755 = _2753 == _2829;
    assign _2757 = _2755 ? _2835 : _2753;
    assign _2758 = { gnd,
                     _2757 };
    assign _2759 = _147 < _2758;
    assign _2760 = ~ _2759;
    assign _2769 = _2760 | _2768;
    assign _2773 = _2769 | _2772;
    assign _2774 = _2773 | _2708;
    assign _2778 = _2774 | _2777;
    assign _117 = _2778;
    assign _4111 = f_policy == _1470;
    assign _4113 = _4111 ? _3787 : _2708;
    assign _4109 = f_policy == _2507;
    assign _4115 = _4109 ? _3787 : _4113;
    assign _4116 = f_viol_now ? _4115 : _2708;
    assign _4117 = _1328 ? _2708 : _4116;
    assign _4107 = _354 == _1412;
    assign _4118 = _4107 ? _4117 : _2708;
    assign _4120 = _2499 ? _1204 : _4118;
    assign _118 = _4120;
    always @(posedge _347) begin
        if (_345)
            _2708 <= _1204;
        else
            _2708 <= _118;
    end
    assign _119 = _2708;
    assign _6880 = f_entry_now ? _1412 : _354;
    assign _6876 = _4136 ? _1411 : _354;
    assign _6867 = f_policy == _1470;
    assign _6869 = _6867 ? _2507 : _354;
    assign _6866 = f_policy == _1412;
    assign _6871 = _6866 ? _1411 : _6869;
    assign _6865 = f_policy == _2507;
    assign _6873 = _6865 ? _2507 : _6871;
    assign _6874 = f_viol_now ? _6873 : _354;
    assign _1323 = f_chgmask3 & f_multi_eff;
    assign _1325 = _1323 == _1420;
    assign _1316 = _1276 == _1201;
    assign _1311 = 16'b0000000000000000;
    assign _1312 = _1276 == _1311;
    assign _1313 = _1312 & _1293;
    assign _1310 = _1252 == _1272;
    assign _1314 = _1310 | _1313;
    assign _1317 = _1251 ? _1316 : _1314;
    assign _1307 = _807[3:0];
    assign _1309 = _1307 == _2382;
    assign _1318 = _1309 | _1317;
    assign _1305 = _1276 == _1201;
    assign _1301 = _1276 == _1311;
    assign _1302 = _1301 & _1293;
    assign _1299 = _1252 == _1272;
    assign _1303 = _1299 | _1302;
    assign _1306 = _1251 ? _1305 : _1303;
    assign _1297 = _1263 == _1201;
    assign _1292 = { _1219,
                     _1191 };
    assign _1293 = _1249 < _1292;
    assign _1290 = _1263 == _1311;
    assign _1294 = _1290 & _1293;
    assign _1288 = _1252 == _1260;
    assign _1295 = _1288 | _1294;
    assign _1298 = _1251 ? _1297 : _1295;
    assign _1287 = _849[104:103];
    always @* begin
        case (_1287)
        0:
            _1319 <= vdd;
        1:
            _1319 <= _1298;
        2:
            _1319 <= _1306;
        default:
            _1319 <= _1318;
        endcase
    end
    assign _1286 = ~ _780;
    assign _1320 = _1286 | _1319;
    assign _1283 = _849[62:62];
    assign _1281 = _849[61:58];
    always @* begin
        case (_1281)
        0:
            _1282 <= vdd;
        1:
            _1282 <= _710;
        2:
            _1282 <= _714;
        3:
            _1282 <= _718;
        4:
            _1282 <= _720;
        5:
            _1282 <= _722;
        6:
            _1282 <= f_flag6;
        7:
            _1282 <= _743;
        8:
            _1282 <= _748;
        9:
            _1282 <= _751;
        10:
            _1282 <= _754;
        11:
            _1282 <= _757;
        12:
            _1282 <= _762;
        13:
            _1282 <= _765;
        14:
            _1282 <= _768;
        default:
            _1282 <= _771;
        endcase
    end
    assign _1284 = _1282 ^ _1283;
    assign _1276 = _849[57:42];
    assign _1278 = _1276 == _1201;
    assign _1271 = 17'b00000000000000000;
    assign _1267 = _1149[57:42];
    assign _1268 = { gnd,
                     _1267 };
    assign _1269 = _1268 + _1256;
    always @(posedge _347) begin
        if (_345)
            _1272 <= _1271;
        else
            _1272 <= _1269;
    end
    assign _1273 = _1272 < _1252;
    assign _1274 = ~ _1273;
    assign _1263 = _849[41:26];
    assign _1265 = _1263 == _1311;
    assign _1255 = 14'b00000000000000;
    assign _1256 = { _1255,
                     _1188 };
    assign _1253 = _1149[41:26];
    assign _1254 = { gnd,
                     _1253 };
    assign _1257 = _1254 + _1256;
    always @(posedge _347) begin
        if (_345)
            _1260 <= _1271;
        else
            _1260 <= _1257;
    end
    assign _1252 = { gnd,
                     _1249 };
    assign _1261 = _1252 < _1260;
    assign _1262 = ~ _1261;
    assign _1266 = _1262 | _1265;
    assign _1275 = _1266 & _1274;
    assign _1194 = _849[25:24];
    always @* begin
        case (_1194)
        0:
            _1249 <= f_clk0;
        1:
            _1249 <= _408;
        2:
            _1249 <= _411;
        default:
            _1249 <= _411;
        endcase
    end
    assign _1251 = _1249 == _1201;
    assign _1279 = _1251 ? _1278 : _1275;
    assign _1243 = f_changed_all & f_chgmask3;
    assign _1245 = _1243 == _1420;
    assign _1246 = ~ _1245;
    assign _1242 = f_chgmask3 == _1420;
    assign _1247 = _1242 | _1246;
    assign _1236 = _849[7:0];
    assign _1234 = _849[15:8];
    assign _1235 = _377 ^ _1234;
    assign _1237 = _1235 & _1236;
    assign _1239 = _1237 == _1420;
    assign _1240 = f_valid3 & _1239;
    assign _1248 = _1240 & _1247;
    assign _1280 = _1248 & _1279;
    assign _1285 = _1280 & _1284;
    assign _1321 = _1285 & _1320;
    assign _1322 = f_in_eval & _1321;
    assign _1326 = _1322 & _1325;
    assign f_fire3 = _1326 & _864;
    assign _829 = f_chgmask0 & f_multi_eff;
    assign _831 = _829 == _1420;
    assign _817 = _700 == _1201;
    assign _813 = _700 == _1311;
    assign _814 = _813 & _791;
    assign _811 = _416 == _696;
    assign _815 = _811 | _814;
    assign _818 = _414 ? _817 : _815;
    assign _808 = _807[3:0];
    assign _810 = _808 == _2382;
    assign _819 = _810 | _818;
    assign _803 = _700 == _1201;
    assign _799 = _700 == _1311;
    assign _800 = _799 & _791;
    assign _797 = _416 == _696;
    assign _801 = _797 | _800;
    assign _804 = _414 ? _803 : _801;
    assign _795 = _687 == _1201;
    assign _790 = { _1219,
                    _789 };
    assign _791 = _412 < _790;
    assign _785 = _687 == _1311;
    assign _792 = _785 & _791;
    assign _783 = _416 == _684;
    assign _793 = _783 | _792;
    assign _796 = _414 ? _795 : _793;
    assign _782 = _370[104:103];
    always @* begin
        case (_782)
        0:
            _820 <= vdd;
        1:
            _820 <= _796;
        2:
            _820 <= _804;
        default:
            _820 <= _819;
        endcase
    end
    assign _781 = ~ _780;
    assign _821 = _781 | _820;
    assign _773 = _370[62:62];
    assign _705 = _370[61:58];
    always @* begin
        case (_705)
        0:
            _772 <= vdd;
        1:
            _772 <= _710;
        2:
            _772 <= _714;
        3:
            _772 <= _718;
        4:
            _772 <= _720;
        5:
            _772 <= _722;
        6:
            _772 <= f_flag6;
        7:
            _772 <= _743;
        8:
            _772 <= _748;
        9:
            _772 <= _751;
        10:
            _772 <= _754;
        11:
            _772 <= _757;
        12:
            _772 <= _762;
        13:
            _772 <= _765;
        14:
            _772 <= _768;
        default:
            _772 <= _771;
        endcase
    end
    assign _774 = _772 ^ _773;
    assign _700 = _370[57:42];
    assign _702 = _700 == _1201;
    assign _691 = _439[57:42];
    assign _692 = { gnd,
                    _691 };
    assign _693 = _692 + _680;
    always @(posedge _347) begin
        if (_345)
            _696 <= _1271;
        else
            _696 <= _693;
    end
    assign _697 = _696 < _416;
    assign _698 = ~ _697;
    assign _687 = _370[41:26];
    assign _689 = _687 == _1311;
    assign _680 = { _1255,
                    _679 };
    assign _440 = _439[41:26];
    assign _441 = { gnd,
                    _440 };
    assign _681 = _441 + _680;
    always @(posedge _347) begin
        if (_345)
            _684 <= _1271;
        else
            _684 <= _681;
    end
    assign _416 = { gnd,
                    _412 };
    assign _685 = _416 < _684;
    assign _686 = ~ _685;
    assign _690 = _686 | _689;
    assign _699 = _690 & _698;
    assign _402 = _370[25:24];
    always @* begin
        case (_402)
        0:
            _412 <= f_clk0;
        1:
            _412 <= _408;
        2:
            _412 <= _411;
        default:
            _412 <= _411;
        endcase
    end
    assign _414 = _412 == _1201;
    assign _703 = _414 ? _702 : _699;
    assign _396 = f_changed_all & f_chgmask0;
    assign _398 = _396 == _1420;
    assign _399 = ~ _398;
    assign _387 = f_chgmask0 == _1420;
    assign _400 = _387 | _399;
    assign _380 = _370[7:0];
    assign _378 = _370[15:8];
    assign _379 = _377 ^ _378;
    assign _381 = _379 & _380;
    assign _383 = _381 == _1420;
    assign _6605 = f_beat + _3522;
    assign _4137 = _4136 ? _4134 : _1340;
    assign _4124 = _2499 ? _2495 : _4123;
    assign _120 = _4124;
    always @(posedge _347) begin
        if (_345)
            _4123 <= _2751;
        else
            _4123 <= _120;
    end
    assign _4127 = f_policy == _1412;
    assign _4128 = _4127 ? _4123 : _1340;
    assign _4129 = f_viol_now ? _4128 : _1340;
    assign _4138 = _1328 ? _4137 : _4129;
    assign _4125 = _354 == _1412;
    assign _4139 = _4125 ? _4138 : _1340;
    assign _4140 = _2499 ? _2490 : _4139;
    assign _121 = _4140;
    always @(posedge _347) begin
        if (_345)
            _1340 <= _2751;
        else
            _1340 <= _121;
    end
    assign _4133 = _849[110:105];
    assign _4132 = _843[110:105];
    assign _4131 = _837[110:105];
    assign _4130 = _370[110:105];
    always @* begin
        case (f_winner)
        0:
            _4134 <= _4130;
        1:
            _4134 <= _4131;
        2:
            _4134 <= _4132;
        default:
            _4134 <= _4133;
        endcase
    end
    assign _4135 = _4134 == _1340;
    assign _4136 = ~ _4135;
    assign _6601 = _4136 ? _1212 : f_beat;
    assign _6596 = f_policy == _1412;
    assign _6598 = _6596 ? _1212 : f_beat;
    assign _2726 = f_changed_all & f_watch;
    assign _2728 = _2726 == _1420;
    assign _2729 = ~ _2728;
    assign _2724 = ~ _1328;
    assign _2725 = f_in_eval & _2724;
    assign f_unexp_now = _2725 & _2729;
    assign _4144 = ~ f_amb_now;
    assign _4145 = _2723 & _4144;
    assign _4147 = _4145 ? _3787 : _4143;
    assign _4148 = _1328 ? _4143 : _4147;
    assign _4143 = f_act_en ? _1204 : _2721;
    assign _4141 = _354 == _1412;
    assign _4149 = _4141 ? _4148 : _4143;
    assign _122 = _4149;
    always @(posedge _347) begin
        if (_345)
            _2721 <= _1204;
        else
            _2721 <= _122;
    end
    assign _2722 = ~ _2721;
    assign _6590 = { _1219,
                     _6495 };
    assign _6586 = 16'b0000000000000001;
    assign _6587 = f_clk0 + _6586;
    assign _6583 = f_clk0 == _1201;
    assign _6584 = ~ _6583;
    assign _6585 = f_tick & _6584;
    assign _6588 = _6585 ? _6587 : f_clk0;
    assign _6481 = _461[26:24];
    assign _6479 = _849[93:91];
    assign _6478 = _843[93:91];
    assign _6477 = _837[93:91];
    assign _6476 = _370[93:91];
    assign _1137 = f_chgmask2 & f_multi_eff;
    assign _1139 = _1137 == _1420;
    assign _1130 = _1087 == _1201;
    assign _1126 = _1087 == _1311;
    assign _1127 = _1126 & _1107;
    assign _1124 = _1023 == _1083;
    assign _1128 = _1124 | _1127;
    assign _1131 = _1022 ? _1130 : _1128;
    assign _1121 = _807[3:0];
    assign _1123 = _1121 == _2382;
    assign _1132 = _1123 | _1131;
    assign _1119 = _1087 == _1201;
    assign _1115 = _1087 == _1311;
    assign _1116 = _1115 & _1107;
    assign _1113 = _1023 == _1083;
    assign _1117 = _1113 | _1116;
    assign _1120 = _1022 ? _1119 : _1117;
    assign _1111 = _1074 == _1201;
    assign _1106 = { _1219,
                     _1105 };
    assign _1107 = _1020 < _1106;
    assign _1101 = _1074 == _1311;
    assign _1108 = _1101 & _1107;
    assign _1099 = _1023 == _1071;
    assign _1109 = _1099 | _1108;
    assign _1112 = _1022 ? _1111 : _1109;
    assign _1098 = _843[104:103];
    always @* begin
        case (_1098)
        0:
            _1133 <= vdd;
        1:
            _1133 <= _1112;
        2:
            _1133 <= _1120;
        default:
            _1133 <= _1132;
        endcase
    end
    assign _1097 = ~ _780;
    assign _1134 = _1097 | _1133;
    assign _1094 = _843[62:62];
    assign _1092 = _843[61:58];
    always @* begin
        case (_1092)
        0:
            _1093 <= vdd;
        1:
            _1093 <= _710;
        2:
            _1093 <= _714;
        3:
            _1093 <= _718;
        4:
            _1093 <= _720;
        5:
            _1093 <= _722;
        6:
            _1093 <= f_flag6;
        7:
            _1093 <= _743;
        8:
            _1093 <= _748;
        9:
            _1093 <= _751;
        10:
            _1093 <= _754;
        11:
            _1093 <= _757;
        12:
            _1093 <= _762;
        13:
            _1093 <= _765;
        14:
            _1093 <= _768;
        default:
            _1093 <= _771;
        endcase
    end
    assign _1095 = _1093 ^ _1094;
    assign _1087 = _843[57:42];
    assign _1089 = _1087 == _1201;
    assign _1078 = _1024[57:42];
    assign _1079 = { gnd,
                     _1078 };
    assign _1080 = _1079 + _1067;
    always @(posedge _347) begin
        if (_345)
            _1083 <= _1271;
        else
            _1083 <= _1080;
    end
    assign _1084 = _1083 < _1023;
    assign _1085 = ~ _1084;
    assign _1074 = _843[41:26];
    assign _1076 = _1074 == _1311;
    assign _1067 = { _1255,
                     _1066 };
    assign _1025 = _1024[41:26];
    assign _1026 = { gnd,
                     _1025 };
    assign _1068 = _1026 + _1067;
    always @(posedge _347) begin
        if (_345)
            _1071 <= _1271;
        else
            _1071 <= _1068;
    end
    assign _1023 = { gnd,
                     _1020 };
    assign _1072 = _1023 < _1071;
    assign _1073 = ~ _1072;
    assign _1077 = _1073 | _1076;
    assign _1086 = _1077 & _1085;
    assign _1019 = _843[25:24];
    always @* begin
        case (_1019)
        0:
            _1020 <= f_clk0;
        1:
            _1020 <= _408;
        2:
            _1020 <= _411;
        default:
            _1020 <= _411;
        endcase
    end
    assign _1022 = _1020 == _1201;
    assign _1090 = _1022 ? _1089 : _1086;
    assign _1013 = f_changed_all & f_chgmask2;
    assign _1015 = _1013 == _1420;
    assign _1016 = ~ _1015;
    assign _1012 = f_chgmask2 == _1420;
    assign _1017 = _1012 | _1016;
    assign _1006 = _843[7:0];
    assign _1004 = _843[15:8];
    assign _1005 = _377 ^ _1004;
    assign _1007 = _1005 & _1006;
    assign _1009 = _1007 == _1420;
    assign _1010 = f_valid2 & _1009;
    assign _1018 = _1010 & _1017;
    assign _1091 = _1018 & _1090;
    assign _1096 = _1091 & _1095;
    assign _1135 = _1096 & _1134;
    assign _1136 = f_in_eval & _1135;
    assign _1140 = _1136 & _1139;
    assign f_fire2 = _1140 & _864;
    assign _1144 = f_fire2 ? _1412 : _1470;
    assign f_policy = _461[59:58];
    assign _863 = f_policy == _1411;
    assign f_chgmask3 = _849[23:16];
    assign f_valid3 = _849[111:111];
    assign _853 = f_valid3 ? f_chgmask3 : _1420;
    assign f_chgmask2 = _843[23:16];
    assign f_valid2 = _843[111:111];
    assign _847 = f_valid2 ? f_chgmask2 : _1420;
    assign _841 = f_valid1 ? f_chgmask1 : _1420;
    assign f_chgmask0 = _370[23:16];
    assign _835 = f_valid0 ? f_chgmask0 : _1420;
    assign f_watch = _461[57:50];
    assign _836 = f_watch | _835;
    assign _842 = _836 | _841;
    assign _848 = _842 | _847;
    assign f_relevant = _848 | _853;
    assign _855 = f_multi_eff & f_relevant;
    assign _857 = _855 == _1420;
    assign _858 = ~ _857;
    assign f_amb_now = f_in_eval & _858;
    assign _860 = ~ f_amb_now;
    assign _864 = _860 | _863;
    assign _827 = f_changed & f_chg_now;
    assign _4154 = f_changed & f_chg_now;
    assign _4155 = _826 | _4154;
    assign _4151 = _354 == _1412;
    assign _4153 = _4151 ? _1420 : _826;
    assign _4150 = _354 == _1411;
    assign _4156 = _4150 ? _4155 : _4153;
    assign _4158 = _2499 ? _1420 : _4156;
    assign _123 = _4158;
    always @(posedge _347) begin
        if (_345)
            _826 <= _1420;
        else
            _826 <= _123;
    end
    assign f_multi_eff = _826 | _827;
    assign _999 = f_chgmask1 & f_multi_eff;
    assign _1001 = _999 == _1420;
    assign _992 = _949 == _1201;
    assign _988 = _949 == _1311;
    assign _989 = _988 & _969;
    assign _986 = _885 == _945;
    assign _990 = _986 | _989;
    assign _993 = _884 ? _992 : _990;
    assign _806 = 16'b1010110011100001;
    assign _4163 = _807[10:10];
    assign _4162 = _807[12:12];
    assign _4164 = _4162 ^ _4163;
    assign _4161 = _807[13:13];
    assign _4165 = _4161 ^ _4164;
    assign _4160 = _807[15:15];
    assign _4166 = _4160 ^ _4165;
    assign _4159 = _807[14:0];
    assign _4167 = { _4159,
                     _4166 };
    assign _124 = _4167;
    always @(posedge _347) begin
        if (_345)
            _807 <= _806;
        else
            _807 <= _124;
    end
    assign _983 = _807[3:0];
    assign _985 = _983 == _2382;
    assign _994 = _985 | _993;
    assign _981 = _949 == _1201;
    assign _977 = _949 == _1311;
    assign _978 = _977 & _969;
    assign _975 = _885 == _945;
    assign _979 = _975 | _978;
    assign _982 = _884 ? _981 : _979;
    assign _973 = _936 == _1201;
    assign _968 = { _1219,
                    _967 };
    assign _969 = _882 < _968;
    assign _963 = _936 == _1311;
    assign _970 = _963 & _969;
    assign _961 = _885 == _933;
    assign _971 = _961 | _970;
    assign _974 = _884 ? _973 : _971;
    assign _960 = _837[104:103];
    always @* begin
        case (_960)
        0:
            _995 <= vdd;
        1:
            _995 <= _974;
        2:
            _995 <= _982;
        default:
            _995 <= _994;
        endcase
    end
    assign _4168 = _1331[1:0];
    assign _4169 = _2499 ? _4168 : _778;
    assign _125 = _4169;
    always @(posedge _347) begin
        if (_345)
            _778 <= _2507;
        else
            _778 <= _125;
    end
    assign _780 = _778 == _1412;
    assign _959 = ~ _780;
    assign _996 = _959 | _995;
    assign _956 = _837[62:62];
    assign _4173 = _3884 ? _3787 : _4171;
    assign _4171 = _3868 ? _3787 : _771;
    assign _4174 = _1727 ? _4173 : _4171;
    assign _4176 = _3854 ? _1204 : _4174;
    assign _4178 = _3623 ? _1204 : _4176;
    assign _126 = _4178;
    always @(posedge _347) begin
        if (_345)
            _771 <= _1204;
        else
            _771 <= _126;
    end
    assign _4193 = _4185 ^ _4192;
    assign _4201 = _4193 & _4200;
    assign _4203 = _4201 == _1311;
    assign _4180 = ~ _4179;
    assign _4204 = _4180 & _4203;
    assign _4206 = _4204 ? _3787 : _768;
    assign _4207 = _1741 ? _4206 : _768;
    assign _4208 = _3884 ? _768 : _4207;
    assign _4209 = _1727 ? _4208 : _768;
    assign _4211 = _3854 ? _1204 : _4209;
    assign _4213 = _3623 ? _1204 : _4211;
    assign _127 = _4213;
    always @(posedge _347) begin
        if (_345)
            _768 <= _1204;
        else
            _768 <= _127;
    end
    assign _4221 = _283[1:1];
    assign _4222 = ~ _4221;
    assign _4217 = _1468[4:0];
    assign _4219 = _4217 == _2937;
    assign _4214 = _1468[5:5];
    assign _4216 = _4214 == _3787;
    assign _4220 = _4216 & _4219;
    assign _4223 = _4220 & _4222;
    assign _4224 = _4223 ? _1398 : _4199;
    assign _4225 = _3994 ? _4224 : _4199;
    assign _128 = _4225;
    always @(posedge _347) begin
        if (_345)
            _4199 <= _1420;
        else
            _4199 <= _128;
    end
    assign _4233 = _283[1:1];
    assign _4234 = ~ _4233;
    assign _4229 = _1468[4:0];
    assign _4231 = _4229 == _2943;
    assign _4226 = _1468[5:5];
    assign _4228 = _4226 == _3787;
    assign _4232 = _4228 & _4231;
    assign _4235 = _4232 & _4234;
    assign _4236 = _4235 ? _1398 : _4196;
    assign _4237 = _3994 ? _4236 : _4196;
    assign _129 = _4237;
    always @(posedge _347) begin
        if (_345)
            _4196 <= _1420;
        else
            _4196 <= _129;
    end
    assign _4200 = { _4196,
                     _4199 };
    assign _4245 = _283[1:1];
    assign _4246 = ~ _4245;
    assign _4241 = _1468[4:0];
    assign _4243 = _4241 == _2925;
    assign _4238 = _1468[5:5];
    assign _4240 = _4238 == _3787;
    assign _4244 = _4240 & _4243;
    assign _4247 = _4244 & _4246;
    assign _4248 = _4247 ? _1398 : _4191;
    assign _4249 = _3994 ? _4248 : _4191;
    assign _130 = _4249;
    always @(posedge _347) begin
        if (_345)
            _4191 <= _1420;
        else
            _4191 <= _130;
    end
    assign _4257 = _283[1:1];
    assign _4258 = ~ _4257;
    assign _4253 = _1468[4:0];
    assign _4255 = _4253 == _2931;
    assign _4250 = _1468[5:5];
    assign _4252 = _4250 == _3787;
    assign _4256 = _4252 & _4255;
    assign _4259 = _4256 & _4258;
    assign _4260 = _4259 ? _1398 : _4188;
    assign _4261 = _3994 ? _4260 : _4188;
    assign _131 = _4261;
    always @(posedge _347) begin
        if (_345)
            _4188 <= _1420;
        else
            _4188 <= _131;
    end
    assign _4192 = { _4188,
                     _4191 };
    assign _4300 = g_crc_0[31:16];
    assign _4301 = _4300 ^ _4192;
    assign _4302 = _4301 & _4200;
    assign _4304 = _4302 == _1311;
    assign _4275 = _1914 == _4274;
    assign _4276 = ~ _4275;
    assign _4278 = _4268 ? _4277 : g_crc_bad;
    assign _4279 = _1741 ? _4278 : g_crc_bad;
    assign _4280 = _3884 ? g_crc_bad : _4279;
    assign _4281 = _1727 ? _4280 : g_crc_bad;
    assign _4283 = _3854 ? _1204 : _4281;
    assign _132 = _4283;
    always @(posedge _347) begin
        if (_345)
            g_crc_bad <= _1204;
        else
            g_crc_bad <= _132;
    end
    assign _4277 = g_crc_bad | _4276;
    assign _4294 = ~ _4277;
    assign _4292 = 6'b000001;
    assign _4293 = g_left_0 == _4292;
    assign _4295 = _4293 ? _4294 : _765;
    assign _4296 = _4268 ? _4295 : _765;
    assign _4297 = _1741 ? _4296 : _765;
    assign _4298 = _3884 ? _765 : _4297;
    assign _4299 = _1727 ? _4298 : _765;
    assign _4287 = ~ _3623;
    assign _4285 = ~ _3854;
    assign _4284 = _1782 & _4179;
    assign _4286 = _4284 & _4285;
    assign _4288 = _4286 & _4287;
    assign _133 = _4288;
    always @(posedge _347) begin
        if (_345)
            g_resid_chk <= _1204;
        else
            g_resid_chk <= _133;
    end
    assign _4305 = g_resid_chk ? _4304 : _4299;
    assign _4307 = _3854 ? _1204 : _4305;
    assign _4309 = _3623 ? _1204 : _4307;
    assign _134 = _4309;
    always @(posedge _347) begin
        if (_345)
            _765 <= _1204;
        else
            _765 <= _134;
    end
    assign _4313 = _3845 ? _3787 : _4311;
    assign _4311 = _3829 ? _3787 : _757;
    assign _4314 = _2120 ? _4313 : _4311;
    assign _4316 = _3815 ? _1204 : _4314;
    assign _4318 = _3581 ? _1204 : _4316;
    assign _135 = _4318;
    always @(posedge _347) begin
        if (_345)
            _757 <= _1204;
        else
            _757 <= _135;
    end
    assign _4333 = _4325 ^ _4332;
    assign _4341 = _4333 & _4340;
    assign _4343 = _4341 == _1311;
    assign _4320 = ~ _4319;
    assign _4344 = _4320 & _4343;
    assign _4346 = _4344 ? _3787 : _754;
    assign _4347 = _2134 ? _4346 : _754;
    assign _4348 = _3845 ? _754 : _4347;
    assign _4349 = _2120 ? _4348 : _754;
    assign _4351 = _3815 ? _1204 : _4349;
    assign _4353 = _3581 ? _1204 : _4351;
    assign _136 = _4353;
    always @(posedge _347) begin
        if (_345)
            _754 <= _1204;
        else
            _754 <= _136;
    end
    assign _4361 = _283[0:0];
    assign _4362 = ~ _4361;
    assign _4357 = _1468[4:0];
    assign _4359 = _4357 == _2937;
    assign _4354 = _1468[5:5];
    assign _4356 = _4354 == _1204;
    assign _4360 = _4356 & _4359;
    assign _4363 = _4360 & _4362;
    assign _4364 = _4363 ? _1398 : _4339;
    assign _4365 = _3994 ? _4364 : _4339;
    assign _137 = _4365;
    always @(posedge _347) begin
        if (_345)
            _4339 <= _1420;
        else
            _4339 <= _137;
    end
    assign _4373 = _283[0:0];
    assign _4374 = ~ _4373;
    assign _4369 = _1468[4:0];
    assign _4371 = _4369 == _2943;
    assign _4366 = _1468[5:5];
    assign _4368 = _4366 == _1204;
    assign _4372 = _4368 & _4371;
    assign _4375 = _4372 & _4374;
    assign _4376 = _4375 ? _1398 : _4336;
    assign _4377 = _3994 ? _4376 : _4336;
    assign _138 = _4377;
    always @(posedge _347) begin
        if (_345)
            _4336 <= _1420;
        else
            _4336 <= _138;
    end
    assign _4340 = { _4336,
                     _4339 };
    assign _4385 = _283[0:0];
    assign _4386 = ~ _4385;
    assign _4381 = _1468[4:0];
    assign _4383 = _4381 == _2925;
    assign _4378 = _1468[5:5];
    assign _4380 = _4378 == _1204;
    assign _4384 = _4380 & _4383;
    assign _4387 = _4384 & _4386;
    assign _4388 = _4387 ? _1398 : _4331;
    assign _4389 = _3994 ? _4388 : _4331;
    assign _139 = _4389;
    always @(posedge _347) begin
        if (_345)
            _4331 <= _1420;
        else
            _4331 <= _139;
    end
    assign _4397 = _283[0:0];
    assign _4398 = ~ _4397;
    assign _4393 = _1468[4:0];
    assign _4395 = _4393 == _2931;
    assign _4390 = _1468[5:5];
    assign _4392 = _4390 == _1204;
    assign _4396 = _4392 & _4395;
    assign _4399 = _4396 & _4398;
    assign _4400 = _4399 ? _1398 : _4328;
    assign _4401 = _3994 ? _4400 : _4328;
    assign _140 = _4401;
    always @(posedge _347) begin
        if (_345)
            _4328 <= _1420;
        else
            _4328 <= _140;
    end
    assign _4332 = { _4328,
                     _4331 };
    assign _4440 = g_crc[31:16];
    assign _4441 = _4440 ^ _4332;
    assign _4442 = _4441 & _4340;
    assign _4444 = _4442 == _1311;
    assign _4415 = _2288 == _4414;
    assign _4416 = ~ _4415;
    assign _4418 = _4408 ? _4417 : g_crc_bad_0;
    assign _4419 = _2134 ? _4418 : g_crc_bad_0;
    assign _4420 = _3845 ? g_crc_bad_0 : _4419;
    assign _4421 = _2120 ? _4420 : g_crc_bad_0;
    assign _4423 = _3815 ? _1204 : _4421;
    assign _141 = _4423;
    always @(posedge _347) begin
        if (_345)
            g_crc_bad_0 <= _1204;
        else
            g_crc_bad_0 <= _141;
    end
    assign _4417 = g_crc_bad_0 | _4416;
    assign _4434 = ~ _4417;
    assign _4433 = g_left == _4292;
    assign _4435 = _4433 ? _4434 : _751;
    assign _4436 = _4408 ? _4435 : _751;
    assign _4437 = _2134 ? _4436 : _751;
    assign _4438 = _3845 ? _751 : _4437;
    assign _4439 = _2120 ? _4438 : _751;
    assign _4427 = ~ _3581;
    assign _4425 = ~ _3815;
    assign _4424 = _2175 & _4319;
    assign _4426 = _4424 & _4425;
    assign _4428 = _4426 & _4427;
    assign _142 = _4428;
    always @(posedge _347) begin
        if (_345)
            g_resid_chk_0 <= _1204;
        else
            g_resid_chk_0 <= _142;
    end
    assign _4445 = g_resid_chk_0 ? _4444 : _4439;
    assign _4447 = _3815 ? _1204 : _4445;
    assign _4449 = _3581 ? _1204 : _4447;
    assign _143 = _4449;
    always @(posedge _347) begin
        if (_345)
            _751 <= _1204;
        else
            _751 <= _143;
    end
    assign _4451 = _3711 == _2357;
    assign _4452 = _4451 ? _1398 : _741;
    assign _4453 = _3709 ? _4452 : _741;
    assign _144 = _4453;
    always @(posedge _347) begin
        if (_345)
            _741 <= _1420;
        else
            _741 <= _144;
    end
    assign _742 = _741[6:0];
    assign _738 = f_rx_sr[7:1];
    assign _743 = _738 == _742;
    assign _736 = f_rx_sr[7:7];
    assign _734 = f_rx_sr[6:6];
    assign _732 = f_rx_sr[5:5];
    assign _730 = f_rx_sr[4:4];
    assign _728 = f_rx_sr[3:3];
    assign _726 = f_rx_sr[2:2];
    assign _724 = f_rx_sr[1:1];
    assign _723 = f_rx_sr[0:0];
    assign _725 = _723 ^ _724;
    assign _727 = _725 ^ _726;
    assign _729 = _727 ^ _728;
    assign _731 = _729 ^ _730;
    assign _733 = _731 ^ _732;
    assign _735 = _733 ^ _734;
    assign f_flag6 = _735 ^ _736;
    assign _721 = 6'b100000;
    assign _4472 = _147 + _4292;
    assign _4470 = _147 - _4292;
    assign _4473 = _2807 ? _4472 : _4470;
    assign _2818 = _147 == _2751;
    assign _2819 = ~ _2818;
    assign _4455 = _1382 == _3546;
    assign _4068 = _1369 & _1374;
    assign _4069 = _4068 & _1379;
    assign _4456 = _4069 & _4455;
    assign _4459 = _4456 ? _3787 : _1204;
    assign _145 = _4459;
    always @(posedge _347) begin
        if (_345)
            _2816 <= _1204;
        else
            _2816 <= _145;
    end
    assign _2820 = _2816 & _2819;
    assign _2806 = ~ _722;
    assign _4466 = ~ _4465;
    assign _4462 = _3651 | f_eng_push;
    assign _4460 = _3609 | _3612;
    assign _4461 = _3573 | _4460;
    assign _4463 = _4461 | _4462;
    assign _4467 = _4463 & _4466;
    assign f_rx_push = _4467;
    assign _2807 = f_rx_push & _2806;
    assign _4468 = _2807 ^ _2820;
    assign _4474 = _4468 ? _4473 : _147;
    always @(posedge _347) begin
        if (_345)
            _4477 <= _2751;
        else
            _4477 <= _4474;
    end
    assign _147 = _4477;
    assign _722 = _147 == _721;
    assign _718 = f_rx_sr[0:0];
    assign _6459 = _713[7:1];
    assign _6460 = { vdd,
                     _6459 };
    assign _6457 = _6449[7:7];
    assign _6456 = _6449[6:6];
    assign _6455 = _6449[5:5];
    assign _6454 = _6449[4:4];
    assign _6453 = _6449[3:3];
    assign _6452 = _6449[2:2];
    assign _6451 = _6449[1:1];
    assign _6450 = _6449[0:0];
    assign _6458 = { _6450,
                     _6451,
                     _6452,
                     _6453,
                     _6454,
                     _6455,
                     _6456,
                     _6457 };
    assign _6442 = _289 + _4292;
    assign _6440 = _289 - _4292;
    assign _6443 = _4502 ? _6442 : _6440;
    assign _3576 = _289 == _721;
    assign _4501 = ~ _3576;
    assign _4498 = ~ _3574;
    assign _4483 = _4480 ? _3787 : _1204;
    assign _148 = _4483;
    always @(posedge _347) begin
        if (_345)
            _3958 <= _1204;
        else
            _3958 <= _148;
    end
    assign _4499 = _3958 & _4498;
    assign _3571 = _2182 & _1926;
    assign _3572 = ~ _3571;
    assign _2219 = ~ _2175;
    assign _2213 = g_bitpos + _3522;
    assign _2208 = ~ _2133;
    assign g_tx_bit = _2198 & _2206;
    assign _2209 = g_tx_bit & _2208;
    assign _2210 = _2209 & g_data_left;
    assign _2211 = _2169 | _2210;
    assign _2214 = _2211 ? _2213 : g_bitpos;
    assign _2216 = _2214 == _1212;
    assign _2217 = ~ _2216;
    assign _2178 = _2177 & _1926;
    assign _2218 = _2178 & _2217;
    assign _2220 = _2218 & _2219;
    always @(posedge _347) begin
        if (_345)
            _2223 <= _1204;
        else
            _2223 <= _2220;
    end
    assign _2174 = g_bitpos == _3558;
    assign _2161 = g_cnt[5:0];
    assign _2166 = _2161 < _2165;
    assign _2167 = ~ _2166;
    assign _2157 = g_cnt[15:6];
    assign _2159 = _2157 == _1216;
    assign _2160 = ~ _2159;
    assign _2168 = _2160 | _2167;
    assign _6424 = ~ _1928;
    assign _6425 = _1926 & _6424;
    assign _6426 = _6425 | _2184;
    assign _6429 = _6426 ? _1411 : _1412;
    assign _6417 = ~ _2206;
    assign _6418 = _2198 & _6417;
    assign _6419 = _748 | _6418;
    assign _6420 = _6419 | _6409;
    assign _6422 = _6420 ? _1412 : _6416;
    assign _6403 = g_run + _3522;
    assign _6400 = g_run + _3522;
    assign _6396 = vdd == g_last;
    assign _6394 = g_run == _1212;
    assign _6395 = ~ _6394;
    assign _6397 = _6395 & _6396;
    assign _6401 = _6397 ? _6400 : _3522;
    assign _6392 = _2124 == _1412;
    assign _6404 = _6392 ? _6403 : _6401;
    assign _6405 = _6404 == _2131;
    assign _6386 = g_run + _3522;
    assign _6382 = gnd == g_last;
    assign _6380 = g_run == _1212;
    assign _6381 = ~ _6380;
    assign _6383 = _6381 & _6382;
    assign _6387 = _6383 ? _6386 : _3522;
    assign _6378 = _2124 == _1412;
    assign _6389 = _6378 ? _1212 : _6387;
    assign _6390 = _6389 == _2131;
    assign _6406 = _2288 ? _6405 : _6390;
    assign _6407 = _2127 & _6406;
    assign _6408 = ~ _6407;
    assign _6374 = g_left == _4292;
    assign _6372 = g_left == _2751;
    assign _6375 = _4408 ? _6374 : _6372;
    assign _6367 = g_cnt + _6586;
    assign _6368 = _6367 == _2154;
    assign _6365 = g_cnt == _2154;
    assign _6369 = _2156 ? _6368 : _6365;
    assign _6363 = ~ _3845;
    assign _6364 = _2120 & _6363;
    assign _6370 = _6364 & _6369;
    assign _6376 = _6370 & _6375;
    assign _6409 = _6376 & _6408;
    assign _6411 = _6409 ? _1470 : _6362;
    assign _6413 = _3845 ? _2507 : _6411;
    assign _6359 = _2206 ? _6357 : _1470;
    assign _6353 = _1953 & _1951;
    assign _6355 = _6353 ? _1412 : g_mode_0;
    assign _6357 = _2186 ? _1412 : _6355;
    assign _6360 = _2198 ? _6359 : _6357;
    assign _4722 = _2206 ? _4721 : _4486;
    assign _4723 = _2198 ? _4722 : _4486;
    assign _149 = _4723;
    always @(posedge _347) begin
        if (_345)
            _4486 <= _1204;
        else
            _4486 <= _149;
    end
    assign _4735 = ~ _4721;
    assign _4733 = ~ f_lane0_out;
    assign _4734 = _4721 ? f_lane0_out : _4733;
    always @* begin
        case (_1954)
        0:
            _4736 <= _4721;
        1:
            _4736 <= _4734;
        2:
            _4736 <= _4735;
        default:
            _4736 <= _4721;
        endcase
    end
    assign _4737 = _2206 ? _4736 : _3787;
    assign _4738 = _2198 ? _4737 : f_lane0_out;
    assign _4730 = ~ _2197;
    assign _4727 = _1954 == _1412;
    assign _4724 = ~ _1926;
    assign _4725 = _1922 & _4724;
    assign _4728 = _4725 & _4727;
    assign _4729 = _4728 & _2119;
    assign _4731 = _4729 & _4730;
    assign _4739 = _4731 ? _4486 : _4738;
    assign _4741 = _3829 ? _3787 : _4739;
    assign _4743 = _2177 ? _3787 : _4741;
    assign _4745 = _3815 ? _3787 : _4743;
    assign _4747 = _3581 ? _3787 : _4745;
    assign _150 = _4747;
    always @(posedge _347) begin
        if (_345)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _150;
    end
    assign _3827 = _1944 == f_lane0_out;
    assign _3828 = ~ _3827;
    assign _2095 = _2089 == _1311;
    assign _2092 = _2010 == _2089;
    assign _2083 = _1971[15:2];
    assign _2084 = { _2507,
                     _2083 };
    assign _2080 = _1971[15:1];
    assign _2081 = { _1204,
                     _2080 };
    assign _2085 = _2081 + _2084;
    assign _2077 = _1971[15:1];
    assign _2078 = { _1204,
                     _2077 };
    assign _2075 = _1926 & _1956;
    assign _2086 = _2075 ? _2085 : _2078;
    always @(posedge _347) begin
        if (_345)
            _2089 <= _1311;
        else
            _2089 <= _2086;
    end
    assign _2090 = g_ph == _2089;
    assign _2074 = ~ _2073;
    assign _2091 = _2074 & _2090;
    assign _2093 = _2067 ? _2092 : _2091;
    assign _2096 = _1959 ? _2095 : _2093;
    assign _2119 = _1928 ? _2118 : _2096;
    assign _3823 = _1954 == _1412;
    assign _3824 = ~ _3823;
    assign _3820 = ~ _1928;
    assign _3818 = _1925[6:6];
    assign _6327 = ~ _1532;
    assign _6328 = _1530 & _6327;
    assign _6329 = _6328 | _1791;
    assign _6332 = _6329 ? _1411 : _1412;
    assign _6320 = ~ _1813;
    assign _6321 = _1805 & _6320;
    assign _6322 = _762 | _6321;
    assign _6323 = _6322 | _6312;
    assign _6325 = _6323 ? _1412 : _6319;
    assign _6306 = g_run_0 + _3522;
    assign _6303 = g_run_0 + _3522;
    assign _6299 = vdd == g_last_0;
    assign _6297 = g_run_0 == _1212;
    assign _6298 = ~ _6297;
    assign _6300 = _6298 & _6299;
    assign _6304 = _6300 ? _6303 : _3522;
    assign _6295 = _1731 == _1412;
    assign _6307 = _6295 ? _6306 : _6304;
    assign _6308 = _6307 == _1738;
    assign _6289 = g_run_0 + _3522;
    assign _6285 = gnd == g_last_0;
    assign _6283 = g_run_0 == _1212;
    assign _6284 = ~ _6283;
    assign _6286 = _6284 & _6285;
    assign _6290 = _6286 ? _6289 : _3522;
    assign _6281 = _1731 == _1412;
    assign _6292 = _6281 ? _1212 : _6290;
    assign _6293 = _6292 == _1738;
    assign _6309 = _1914 ? _6308 : _6293;
    assign _6310 = _1734 & _6309;
    assign _6311 = ~ _6310;
    assign _6277 = g_left_0 == _4292;
    assign _6275 = g_left_0 == _2751;
    assign _6278 = _4268 ? _6277 : _6275;
    assign _6270 = g_cnt_0 + _6586;
    assign _6271 = _6270 == _1761;
    assign _6268 = g_cnt_0 == _1761;
    assign _6272 = _1763 ? _6271 : _6268;
    assign _6266 = ~ _3884;
    assign _6267 = _1727 & _6266;
    assign _6273 = _6267 & _6272;
    assign _6279 = _6273 & _6278;
    assign _6312 = _6279 & _6311;
    assign _6314 = _6312 ? _1470 : _6265;
    assign _6316 = _3884 ? _2507 : _6314;
    assign _6262 = _1813 ? _6260 : _1470;
    assign _6256 = _1557 & _1555;
    assign _6258 = _6256 ? _1412 : g_mode;
    assign _6260 = _1793 ? _1412 : _6258;
    assign _6263 = _1805 ? _6262 : _6260;
    assign _4778 = _1813 ? _4777 : _4750;
    assign _4779 = _1805 ? _4778 : _4750;
    assign _151 = _4779;
    always @(posedge _347) begin
        if (_345)
            _4750 <= _1204;
        else
            _4750 <= _151;
    end
    assign _4791 = ~ _4777;
    assign _4789 = ~ f_lane1_out;
    assign _4790 = _4777 ? f_lane1_out : _4789;
    always @* begin
        case (_1558)
        0:
            _4792 <= _4777;
        1:
            _4792 <= _4790;
        2:
            _4792 <= _4791;
        default:
            _4792 <= _4777;
        endcase
    end
    assign _4793 = _1813 ? _4792 : _3787;
    assign _4794 = _1805 ? _4793 : f_lane1_out;
    assign _4786 = ~ _1804;
    assign _4783 = _1558 == _1412;
    assign _4780 = ~ _1530;
    assign _4781 = _1526 & _4780;
    assign _4784 = _4781 & _4783;
    assign _4785 = _4784 & _1726;
    assign _4787 = _4785 & _4786;
    assign _4795 = _4787 ? _4750 : _4794;
    assign _4797 = _3868 ? _3787 : _4795;
    assign _4799 = _1784 ? _3787 : _4797;
    assign _4801 = _3854 ? _3787 : _4799;
    assign _4803 = _3623 ? _3787 : _4801;
    assign _152 = _4803;
    always @(posedge _347) begin
        if (_345)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _152;
    end
    assign _3866 = _1548 == f_lane1_out;
    assign _3867 = ~ _3866;
    assign _3862 = _1558 == _1412;
    assign _3863 = ~ _3862;
    assign _3859 = ~ _1532;
    assign _3857 = _1529[6:6];
    assign _3855 = ~ _1530;
    assign _3856 = _1526 & _3855;
    assign _3858 = _3856 & _3857;
    assign _3860 = _3858 & _3859;
    assign _3864 = _3860 & _3863;
    assign _3865 = _3864 & _1726;
    assign _3868 = _3865 & _3867;
    assign _6265 = _3868 ? _2507 : _6263;
    assign _1702 = _1696 == _1311;
    assign _1699 = _1617 == _1696;
    assign _1690 = _1575[15:2];
    assign _1691 = { _2507,
                     _1690 };
    assign _1687 = _1575[15:1];
    assign _1688 = { _1204,
                     _1687 };
    assign _1692 = _1688 + _1691;
    assign _1684 = _1575[15:1];
    assign _1685 = { _1204,
                     _1684 };
    assign _1682 = _1530 & _1560;
    assign _1693 = _1682 ? _1692 : _1685;
    always @(posedge _347) begin
        if (_345)
            _1696 <= _1311;
        else
            _1696 <= _1693;
    end
    assign _1697 = g_ph_0 == _1696;
    assign _1681 = ~ _1680;
    assign _1698 = _1681 & _1697;
    assign _1673 = ~ g_hoff_0;
    assign _1650 = _1647[17:0];
    assign _1646 = 19'b0000000000000000000;
    assign _1644 = _1581 + _1583;
    always @(posedge _347) begin
        if (_345)
            _1647 <= _1646;
        else
            _1647 <= _1644;
    end
    assign _1648 = _1647[18:18];
    assign _1649 = ~ _1648;
    assign _1651 = { _1649,
                     _1650 };
    assign _1642 = _1634[17:0];
    assign _1640 = _1634[18:18];
    assign _1641 = ~ _1640;
    assign _1643 = { _1641,
                     _1642 };
    assign _1652 = _1643 < _1651;
    assign _1637 = _1634[17:0];
    assign _1632 = ~ _1612;
    assign _1631 = ~ _1630;
    assign _1633 = _1631 & _1632;
    assign _1627 = { gnd,
                     g_ph_0 };
    assign _1620 = g_ph_0 == _1311;
    assign _1621 = { _1620,
                     _1620 };
    assign _1622 = { _1621,
                     _1621 };
    assign _1623 = { _1622,
                     _1622 };
    assign _1624 = { _1623,
                     _1623 };
    assign _1625 = { _1624,
                     _1620 };
    assign _1618 = { gnd,
                     _1617 };
    assign _1626 = _1618 | _1625;
    assign _1611 = ~ _1610;
    assign _6204 = ~ g_hoff_0;
    assign _6201 = _1557 & _1555;
    assign _6202 = _6201 & _1560;
    assign _6203 = _6202 ? _1610 : g_hoff_0;
    assign _1676 = _1660 < g_ph_0;
    assign _1677 = ~ _1676;
    assign _1617 = g_ph_0 - _6586;
    assign _6187 = g_ph_0 + _6586;
    assign _6188 = _1680 ? _6187 : g_ph_0;
    assign _6189 = _1674 ? _1617 : _6188;
    assign _6191 = _1563 ? _1311 : _6189;
    assign _6193 = _6191 + _6586;
    assign _4850 = _4846 == _1271;
    assign _4842 = { gnd,
                     _1575 };
    always @(posedge _347) begin
        if (_345)
            _4845 <= _1271;
        else
            _4845 <= _4842;
    end
    assign _4837 = 17'b00000000000000001;
    assign _4836 = { gnd,
                     _1575 };
    assign _4838 = _4836 - _4837;
    always @(posedge _347) begin
        if (_345)
            _4841 <= _1271;
        else
            _4841 <= _4838;
    end
    assign _4814 = _283[1:1];
    assign _4815 = ~ _4814;
    assign _4810 = _1468[4:0];
    assign _4812 = _4810 == _2841;
    assign _4807 = _1468[5:5];
    assign _4809 = _4807 == _3787;
    assign _4813 = _4809 & _4812;
    assign _4816 = _4813 & _4815;
    assign _4817 = _4816 ? _1398 : _4806;
    assign _4818 = _3994 ? _4817 : _4806;
    assign _153 = _4818;
    always @(posedge _347) begin
        if (_345)
            _4806 <= _1420;
        else
            _4806 <= _153;
    end
    assign _4854 = { gnd,
                     _4806 };
    assign _4856 = _4855[7:0];
    assign _4857 = _4852 ? _4856 : _4827;
    assign _4858 = _4824 ? _4857 : _4827;
    assign _4860 = _3854 ? _1420 : _4858;
    assign _154 = _4860;
    always @(posedge _347) begin
        if (_345)
            _4827 <= _1420;
        else
            _4827 <= _154;
    end
    assign _4853 = { gnd,
                     _4827 };
    assign _4855 = _4853 + _4854;
    assign _4861 = _4855[8:8];
    assign _4862 = _4852 ? _4861 : g_extra;
    assign _4863 = _4824 ? _4862 : g_extra;
    assign _4865 = _3854 ? _1204 : _4863;
    assign _155 = _4865;
    always @(posedge _347) begin
        if (_345)
            g_extra <= _1204;
        else
            g_extra <= _155;
    end
    assign _4846 = g_extra ? _4845 : _4841;
    assign _4832 = { gnd,
                     g_ph_0 };
    assign _4847 = _4832 == _4846;
    assign _4830 = ~ _1680;
    assign _4829 = ~ _1674;
    assign _4831 = _4829 & _4830;
    assign _4848 = _4831 & _4847;
    assign _4851 = _1563 ? _4850 : _4848;
    assign _4828 = ~ _1532;
    assign _4852 = _4828 & _4851;
    assign _6195 = _4852 ? _1311 : _6193;
    assign _4823 = ~ _1532;
    assign _6172 = ~ _1887;
    assign _6165 = _2434 ? _3787 : _2429;
    assign _3776 = ~ _3775;
    assign _3769 = g_bitpos_0 == _1212;
    assign _1738 = _1730[4:2];
    assign _6142 = g_run_0 + _3522;
    assign _6143 = _1914 ? _6142 : _1212;
    assign _6138 = g_run_0 + _3522;
    assign _6134 = _1914 == g_last_0;
    assign _6132 = g_run_0 == _1212;
    assign _6133 = ~ _6132;
    assign _6135 = _6133 & _6134;
    assign _6139 = _6135 ? _6138 : _3522;
    assign _6130 = _1731 == _1412;
    assign _6144 = _6130 ? _6143 : _6139;
    assign _6145 = _3884 ? _6128 : _6144;
    assign _6124 = g_run_0 + _3522;
    assign _6125 = _4777 ? _6124 : _1212;
    assign _6120 = g_run_0 + _3522;
    assign _6116 = _4777 == g_last_0;
    assign _6114 = g_run_0 == _1212;
    assign _6115 = ~ _6114;
    assign _6117 = _6115 & _6116;
    assign _6121 = _6117 ? _6120 : _3522;
    assign _6112 = _1731 == _1412;
    assign _6126 = _6112 ? _6125 : _6121;
    assign _4885 = _4884 ? _4882 : g_lim;
    assign _4886 = g_len_cap ? _4885 : g_lim;
    assign _156 = _4886;
    always @(posedge _347) begin
        if (_345)
            g_lim <= _1420;
        else
            g_lim <= _156;
    end
    assign _1760 = { _1420,
                     g_lim };
    assign _4894 = _283[1:1];
    assign _4895 = ~ _4894;
    assign _4890 = _1468[4:0];
    assign _4892 = _4890 == _2949;
    assign _4887 = _1468[5:5];
    assign _4889 = _4887 == _3787;
    assign _4893 = _4889 & _4892;
    assign _4896 = _4893 & _4895;
    assign _4897 = _4896 ? _1398 : _1754;
    assign _4898 = _3994 ? _4897 : _1754;
    assign _157 = _4898;
    always @(posedge _347) begin
        if (_345)
            _1754 <= _1420;
        else
            _1754 <= _157;
    end
    assign _4906 = _283[1:1];
    assign _4907 = ~ _4906;
    assign _4902 = _1468[4:0];
    assign _4904 = _4902 == _2955;
    assign _4899 = _1468[5:5];
    assign _4901 = _4899 == _3787;
    assign _4905 = _4901 & _4904;
    assign _4908 = _4905 & _4907;
    assign _4909 = _4908 ? _1398 : _1751;
    assign _4910 = _3994 ? _4909 : _1751;
    assign _158 = _4910;
    always @(posedge _347) begin
        if (_345)
            _1751 <= _1420;
        else
            _1751 <= _158;
    end
    assign _1755 = { _1751,
                     _1754 };
    assign _4184 = g_sr[14:0];
    assign _4185 = { _4184,
                     _1914 };
    assign _4911 = _1741 ? _4185 : g_sr;
    assign _4912 = _3884 ? g_sr : _4911;
    assign _4913 = _1727 ? _4912 : g_sr;
    assign _4915 = _3854 ? _1311 : _4913;
    assign _159 = _4915;
    always @(posedge _347) begin
        if (_345)
            g_sr <= _1311;
        else
            g_sr <= _159;
    end
    assign _4877 = g_sr[3:0];
    assign _4923 = _283[1:1];
    assign _4924 = ~ _4923;
    assign _4919 = _1468[4:0];
    assign _4921 = _4919 == _2967;
    assign _4916 = _1468[5:5];
    assign _4918 = _4916 == _3787;
    assign _4922 = _4918 & _4921;
    assign _4925 = _4922 & _4924;
    assign _4926 = _4925 ? _1398 : _4875;
    assign _4927 = _3994 ? _4926 : _4875;
    assign _160 = _4927;
    always @(posedge _347) begin
        if (_345)
            _4875 <= _1420;
        else
            _4875 <= _160;
    end
    assign _4876 = _4875[3:0];
    assign _4878 = _4876 < _4877;
    assign _4879 = _4878 ? _4876 : _4877;
    assign _4881 = { _1204,
                     _4879,
                     _1212 };
    assign _4871 = { _2507,
                     _1772 };
    assign _4882 = _4871 + _4881;
    assign _4883 = { _1420,
                     _4882 };
    assign _4884 = _4883 < _1755;
    assign _4953 = _4884 ? _3787 : g_len_known;
    assign _4935 = g_cnt_0[5:0];
    assign _4940 = _4935 == _4939;
    assign _4931 = g_cnt_0[15:6];
    assign _4933 = _4931 == _1216;
    assign _4929 = ~ _4179;
    assign _4928 = _1771[7:7];
    assign _4930 = _4928 & _4929;
    assign _4934 = _4930 & _4933;
    assign _4941 = _4934 & _4940;
    assign _4943 = _4941 ? _3787 : g_len_cap;
    assign _4944 = _1763 ? _4943 : g_len_cap;
    assign _4945 = _1741 ? _4944 : g_len_cap;
    assign _4946 = _3884 ? g_len_cap : _4945;
    assign _4947 = _1727 ? _4946 : g_len_cap;
    assign _4949 = g_len_cap ? _1204 : _4947;
    assign _4951 = _3854 ? _1204 : _4949;
    assign _161 = _4951;
    always @(posedge _347) begin
        if (_345)
            g_len_cap <= _1204;
        else
            g_len_cap <= _161;
    end
    assign _4954 = g_len_cap ? _4953 : g_len_known;
    assign _4956 = _3854 ? _1204 : _4954;
    assign _162 = _4956;
    always @(posedge _347) begin
        if (_345)
            g_len_known <= _1204;
        else
            g_len_known <= _162;
    end
    assign _1761 = g_len_known ? _1760 : _1755;
    assign _6104 = g_cnt_0 + _6586;
    assign _6105 = _1763 ? _6104 : _6102;
    assign _6106 = _1741 ? _6105 : _6102;
    assign _6079 = _3884 ? _6078 : _1914;
    assign _4774 = _4766[7:7];
    assign _4773 = _4766[6:6];
    assign _4772 = _4766[5:5];
    assign _4771 = _4766[4:4];
    assign _4770 = _4766[3:3];
    assign _4769 = _4766[2:2];
    assign _4768 = _4766[1:1];
    assign _4764 = _4756[7:7];
    assign _4763 = _4756[6:6];
    assign _4762 = _4756[5:5];
    assign _4761 = _4756[4:4];
    assign _4760 = _4756[3:3];
    assign _4759 = _4756[2:2];
    assign _4758 = _4756[1:1];
    assign _4960 = _2434 ? _2804 : _4959;
    assign _163 = _4960;
    always @(posedge _347) begin
        if (_345)
            _4959 <= _1420;
        else
            _4959 <= _163;
    end
    assign _164 = _4959;
    assign _4693 = _4505 == _3015;
    assign _4694 = _4502 & _4693;
    always @(posedge _347) begin
        if (_345)
            _4695 <= _1420;
        else
            if (_4694)
                _4695 <= _4495;
    end
    assign _4687 = _4505 == _3009;
    assign _4688 = _4502 & _4687;
    always @(posedge _347) begin
        if (_345)
            _4689 <= _1420;
        else
            if (_4688)
                _4689 <= _4495;
    end
    assign _4681 = _4505 == _3003;
    assign _4682 = _4502 & _4681;
    always @(posedge _347) begin
        if (_345)
            _4683 <= _1420;
        else
            if (_4682)
                _4683 <= _4495;
    end
    assign _4675 = _4505 == _2997;
    assign _4676 = _4502 & _4675;
    always @(posedge _347) begin
        if (_345)
            _4677 <= _1420;
        else
            if (_4676)
                _4677 <= _4495;
    end
    assign _4669 = _4505 == _2991;
    assign _4670 = _4502 & _4669;
    always @(posedge _347) begin
        if (_345)
            _4671 <= _1420;
        else
            if (_4670)
                _4671 <= _4495;
    end
    assign _4663 = _4505 == _2985;
    assign _4664 = _4502 & _4663;
    always @(posedge _347) begin
        if (_345)
            _4665 <= _1420;
        else
            if (_4664)
                _4665 <= _4495;
    end
    assign _4657 = _4505 == _2979;
    assign _4658 = _4502 & _4657;
    always @(posedge _347) begin
        if (_345)
            _4659 <= _1420;
        else
            if (_4658)
                _4659 <= _4495;
    end
    assign _4651 = _4505 == _2973;
    assign _4652 = _4502 & _4651;
    always @(posedge _347) begin
        if (_345)
            _4653 <= _1420;
        else
            if (_4652)
                _4653 <= _4495;
    end
    assign _4645 = _4505 == _2967;
    assign _4646 = _4502 & _4645;
    always @(posedge _347) begin
        if (_345)
            _4647 <= _1420;
        else
            if (_4646)
                _4647 <= _4495;
    end
    assign _4639 = _4505 == _2961;
    assign _4640 = _4502 & _4639;
    always @(posedge _347) begin
        if (_345)
            _4641 <= _1420;
        else
            if (_4640)
                _4641 <= _4495;
    end
    assign _4633 = _4505 == _2955;
    assign _4634 = _4502 & _4633;
    always @(posedge _347) begin
        if (_345)
            _4635 <= _1420;
        else
            if (_4634)
                _4635 <= _4495;
    end
    assign _4627 = _4505 == _2949;
    assign _4628 = _4502 & _4627;
    always @(posedge _347) begin
        if (_345)
            _4629 <= _1420;
        else
            if (_4628)
                _4629 <= _4495;
    end
    assign _4621 = _4505 == _2943;
    assign _4622 = _4502 & _4621;
    always @(posedge _347) begin
        if (_345)
            _4623 <= _1420;
        else
            if (_4622)
                _4623 <= _4495;
    end
    assign _4615 = _4505 == _2937;
    assign _4616 = _4502 & _4615;
    always @(posedge _347) begin
        if (_345)
            _4617 <= _1420;
        else
            if (_4616)
                _4617 <= _4495;
    end
    assign _4609 = _4505 == _2931;
    assign _4610 = _4502 & _4609;
    always @(posedge _347) begin
        if (_345)
            _4611 <= _1420;
        else
            if (_4610)
                _4611 <= _4495;
    end
    assign _4603 = _4505 == _2925;
    assign _4604 = _4502 & _4603;
    always @(posedge _347) begin
        if (_345)
            _4605 <= _1420;
        else
            if (_4604)
                _4605 <= _4495;
    end
    assign _4597 = _4505 == _2919;
    assign _4598 = _4502 & _4597;
    always @(posedge _347) begin
        if (_345)
            _4599 <= _1420;
        else
            if (_4598)
                _4599 <= _4495;
    end
    assign _4591 = _4505 == _2913;
    assign _4592 = _4502 & _4591;
    always @(posedge _347) begin
        if (_345)
            _4593 <= _1420;
        else
            if (_4592)
                _4593 <= _4495;
    end
    assign _4585 = _4505 == _2907;
    assign _4586 = _4502 & _4585;
    always @(posedge _347) begin
        if (_345)
            _4587 <= _1420;
        else
            if (_4586)
                _4587 <= _4495;
    end
    assign _4579 = _4505 == _2901;
    assign _4580 = _4502 & _4579;
    always @(posedge _347) begin
        if (_345)
            _4581 <= _1420;
        else
            if (_4580)
                _4581 <= _4495;
    end
    assign _4573 = _4505 == _2895;
    assign _4574 = _4502 & _4573;
    always @(posedge _347) begin
        if (_345)
            _4575 <= _1420;
        else
            if (_4574)
                _4575 <= _4495;
    end
    assign _4567 = _4505 == _2889;
    assign _4568 = _4502 & _4567;
    always @(posedge _347) begin
        if (_345)
            _4569 <= _1420;
        else
            if (_4568)
                _4569 <= _4495;
    end
    assign _4561 = _4505 == _2883;
    assign _4562 = _4502 & _4561;
    always @(posedge _347) begin
        if (_345)
            _4563 <= _1420;
        else
            if (_4562)
                _4563 <= _4495;
    end
    assign _4555 = _4505 == _2877;
    assign _4556 = _4502 & _4555;
    always @(posedge _347) begin
        if (_345)
            _4557 <= _1420;
        else
            if (_4556)
                _4557 <= _4495;
    end
    assign _4549 = _4505 == _2871;
    assign _4550 = _4502 & _4549;
    always @(posedge _347) begin
        if (_345)
            _4551 <= _1420;
        else
            if (_4550)
                _4551 <= _4495;
    end
    assign _4543 = _4505 == _2865;
    assign _4544 = _4502 & _4543;
    always @(posedge _347) begin
        if (_345)
            _4545 <= _1420;
        else
            if (_4544)
                _4545 <= _4495;
    end
    assign _4537 = _4505 == _2859;
    assign _4538 = _4502 & _4537;
    always @(posedge _347) begin
        if (_345)
            _4539 <= _1420;
        else
            if (_4538)
                _4539 <= _4495;
    end
    assign _4531 = _4505 == _2853;
    assign _4532 = _4502 & _4531;
    always @(posedge _347) begin
        if (_345)
            _4533 <= _1420;
        else
            if (_4532)
                _4533 <= _4495;
    end
    assign _4525 = _4505 == _2847;
    assign _4526 = _4502 & _4525;
    always @(posedge _347) begin
        if (_345)
            _4527 <= _1420;
        else
            if (_4526)
                _4527 <= _4495;
    end
    assign _4519 = _4505 == _2841;
    assign _4520 = _4502 & _4519;
    always @(posedge _347) begin
        if (_345)
            _4521 <= _1420;
        else
            if (_4520)
                _4521 <= _4495;
    end
    assign _4513 = _4505 == _2835;
    assign _4514 = _4502 & _4513;
    always @(posedge _347) begin
        if (_345)
            _4515 <= _1420;
        else
            if (_4514)
                _4515 <= _4495;
    end
    assign _4962 = _4505 + _2835;
    assign _4963 = _4502 ? _4962 : _4505;
    assign _165 = _4963;
    always @(posedge _347) begin
        if (_345)
            _4505 <= _2829;
        else
            _4505 <= _165;
    end
    assign _4507 = _4505 == _2829;
    assign _4508 = _4502 & _4507;
    assign f_pkt_pd0 = _2175 ? _2292 : g_byte;
    assign _4971 = _4970 ? f_pkt_pd1 : _4968;
    assign _4969 = _4965 ? f_pkt_pd1 : _4968;
    assign _4972 = _3616 ? _4971 : _4969;
    assign _166 = _4972;
    always @(posedge _347) begin
        if (_345)
            _4968 <= _1420;
        else
            _4968 <= _166;
    end
    assign f_pkt_pd1 = _1782 ? _1918 : g_byte_0;
    assign _5013 = _3609 ? _4968 : f_pkt_pd1;
    assign _4980 = _4979 ? f_rx_sr : _4977;
    assign _4978 = _4974 ? f_rx_sr : _4977;
    assign _4981 = _3671 ? _4980 : _4978;
    assign _167 = _4981;
    always @(posedge _347) begin
        if (_345)
            _4977 <= _1420;
        else
            _4977 <= _167;
    end
    assign _4998 = f_rx_sr[6:0];
    assign _4999 = { _4998,
                     _4995 };
    assign _4996 = f_rx_sr[7:1];
    assign _4994 = _377[7:7];
    assign _4993 = _377[6:6];
    assign _4992 = _377[5:5];
    assign _4991 = _377[4:4];
    assign _4990 = _377[3:3];
    assign _4989 = _377[2:2];
    assign _4988 = _377[1:1];
    assign _4987 = _377[0:0];
    assign _4985 = _849[102:100];
    assign _4984 = _843[102:100];
    assign _4983 = _837[102:100];
    assign _4982 = _370[102:100];
    always @* begin
        case (f_winner)
        0:
            _4986 <= _4982;
        1:
            _4986 <= _4983;
        2:
            _4986 <= _4984;
        default:
            _4986 <= _4985;
        endcase
    end
    always @* begin
        case (_4986)
        0:
            _4995 <= _4987;
        1:
            _4995 <= _4988;
        2:
            _4995 <= _4989;
        3:
            _4995 <= _4990;
        4:
            _4995 <= _4991;
        5:
            _4995 <= _4992;
        6:
            _4995 <= _4993;
        default:
            _4995 <= _4994;
        endcase
    end
    assign _4997 = { _4995,
                     _4996 };
    always @* begin
        case (_3658)
        0:
            _5000 <= f_rx_sr;
        1:
            _5000 <= _4997;
        2:
            _5000 <= _4999;
        default:
            _5000 <= f_rx_sr;
        endcase
    end
    assign _5001 = f_act_en ? _5000 : f_rx_sr;
    assign _168 = _5001;
    always @(posedge _347) begin
        if (_345)
            f_rx_sr <= _1420;
        else
            f_rx_sr <= _168;
    end
    assign _4979 = _3651 & f_eng_push;
    assign _5005 = _4979 ? _3651 : _1204;
    assign _4973 = ~ _3651;
    assign _4974 = _4973 & f_eng_push;
    assign _5003 = _4974 ? _3787 : _3651;
    assign _3655 = _849[97:96];
    assign _3654 = _843[97:96];
    assign _3653 = _837[97:96];
    assign _3652 = _370[97:96];
    always @* begin
        case (f_winner)
        0:
            _3656 <= _3652;
        1:
            _3656 <= _3653;
        2:
            _3656 <= _3654;
        default:
            _3656 <= _3655;
        endcase
    end
    assign _3658 = f_entry_now ? _2507 : _3656;
    assign _3660 = _3658 == _1470;
    assign _3661 = f_act_en & _3660;
    always @(posedge _347) begin
        if (_345)
            f_eng_push <= _1204;
        else
            f_eng_push <= _3661;
    end
    assign _3670 = _3651 | f_eng_push;
    assign _3667 = _3609 | _3612;
    assign _3668 = ~ _3667;
    assign _3666 = ~ _3573;
    assign _3669 = _3666 & _3668;
    assign _3671 = _3669 & _3670;
    assign _5006 = _3671 ? _5005 : _5003;
    assign _169 = _5006;
    always @(posedge _347) begin
        if (_345)
            _3651 <= _1204;
        else
            _3651 <= _169;
    end
    assign _5012 = _3651 ? _4977 : f_rx_sr;
    assign _4970 = _3609 & _3612;
    assign _5010 = _4970 ? _3609 : _1204;
    assign _3610 = _1789 & _1530;
    assign _3611 = ~ _3610;
    assign _3612 = _1831 & _3611;
    assign _4964 = ~ _3609;
    assign _4965 = _4964 & _3612;
    assign _5008 = _4965 ? _3787 : _3609;
    assign _5011 = _3616 ? _5010 : _5008;
    assign _170 = _5011;
    always @(posedge _347) begin
        if (_345)
            _3609 <= _1204;
        else
            _3609 <= _170;
    end
    assign _3615 = _3609 | _3612;
    assign _3614 = ~ _3573;
    assign _3616 = _3614 & _3615;
    assign _5014 = _3616 ? _5013 : _5012;
    assign _5015 = _3573 ? f_pkt_pd0 : _5014;
    assign _171 = _5015;
    assign _172 = _171;
    assign _4479 = _1382 == _3540;
    assign _4480 = _1381 & _4479;
    assign _5016 = _4480 ? _1398 : _4494;
    assign _173 = _5016;
    always @(posedge _347) begin
        if (_345)
            _4494 <= _1420;
        else
            _4494 <= _173;
    end
    assign _4495 = _288 ? _172 : _4494;
    always @(posedge _347) begin
        if (_345)
            _4509 <= _1420;
        else
            if (_4508)
                _4509 <= _4495;
    end
    assign _5827 = _4491 + _2835;
    assign _5824 = ~ _720;
    assign _3778 = ~ _1530;
    assign _3779 = _1789 & _3778;
    assign _3780 = ~ _3779;
    assign _3781 = _3777 & _3780;
    assign _3762 = ~ _1926;
    assign _3763 = _2182 & _3762;
    assign _3764 = ~ _3763;
    assign _3760 = ~ _3759;
    assign _3753 = g_bitpos == _1212;
    assign _2131 = _2123[4:2];
    assign _5431 = g_run + _3522;
    assign _5432 = _2288 ? _5431 : _1212;
    assign _5427 = g_run + _3522;
    assign _5423 = _2288 == g_last;
    assign _5421 = g_run == _1212;
    assign _5422 = ~ _5421;
    assign _5424 = _5422 & _5423;
    assign _5428 = _5424 ? _5427 : _3522;
    assign _5419 = _2124 == _1412;
    assign _5433 = _5419 ? _5432 : _5428;
    assign _5434 = _3845 ? _5417 : _5433;
    assign _5413 = g_run + _3522;
    assign _5414 = _4721 ? _5413 : _1212;
    assign _5409 = g_run + _3522;
    assign _5405 = _4721 == g_last;
    assign _5403 = g_run == _1212;
    assign _5404 = ~ _5403;
    assign _5406 = _5404 & _5405;
    assign _5410 = _5406 ? _5409 : _3522;
    assign _5401 = _2124 == _1412;
    assign _5415 = _5401 ? _5414 : _5410;
    assign _5036 = _5035 ? _5033 : g_lim_0;
    assign _5037 = g_len_cap_0 ? _5036 : g_lim_0;
    assign _174 = _5037;
    always @(posedge _347) begin
        if (_345)
            g_lim_0 <= _1420;
        else
            g_lim_0 <= _174;
    end
    assign _2153 = { _1420,
                     g_lim_0 };
    assign _5045 = _283[0:0];
    assign _5046 = ~ _5045;
    assign _5041 = _1468[4:0];
    assign _5043 = _5041 == _2949;
    assign _5038 = _1468[5:5];
    assign _5040 = _5038 == _1204;
    assign _5044 = _5040 & _5043;
    assign _5047 = _5044 & _5046;
    assign _5048 = _5047 ? _1398 : _2147;
    assign _5049 = _3994 ? _5048 : _2147;
    assign _175 = _5049;
    always @(posedge _347) begin
        if (_345)
            _2147 <= _1420;
        else
            _2147 <= _175;
    end
    assign _5057 = _283[0:0];
    assign _5058 = ~ _5057;
    assign _5053 = _1468[4:0];
    assign _5055 = _5053 == _2955;
    assign _5050 = _1468[5:5];
    assign _5052 = _5050 == _1204;
    assign _5056 = _5052 & _5055;
    assign _5059 = _5056 & _5058;
    assign _5060 = _5059 ? _1398 : _2144;
    assign _5061 = _3994 ? _5060 : _2144;
    assign _176 = _5061;
    always @(posedge _347) begin
        if (_345)
            _2144 <= _1420;
        else
            _2144 <= _176;
    end
    assign _2148 = { _2144,
                     _2147 };
    assign _4324 = g_sr_0[14:0];
    assign _4325 = { _4324,
                     _2288 };
    assign _5062 = _2134 ? _4325 : g_sr_0;
    assign _5063 = _3845 ? g_sr_0 : _5062;
    assign _5064 = _2120 ? _5063 : g_sr_0;
    assign _5066 = _3815 ? _1311 : _5064;
    assign _177 = _5066;
    always @(posedge _347) begin
        if (_345)
            g_sr_0 <= _1311;
        else
            g_sr_0 <= _177;
    end
    assign _5028 = g_sr_0[3:0];
    assign _5074 = _283[0:0];
    assign _5075 = ~ _5074;
    assign _5070 = _1468[4:0];
    assign _5072 = _5070 == _2967;
    assign _5067 = _1468[5:5];
    assign _5069 = _5067 == _1204;
    assign _5073 = _5069 & _5072;
    assign _5076 = _5073 & _5075;
    assign _5077 = _5076 ? _1398 : _5026;
    assign _5078 = _3994 ? _5077 : _5026;
    assign _178 = _5078;
    always @(posedge _347) begin
        if (_345)
            _5026 <= _1420;
        else
            _5026 <= _178;
    end
    assign _5027 = _5026[3:0];
    assign _5029 = _5027 < _5028;
    assign _5030 = _5029 ? _5027 : _5028;
    assign _5032 = { _1204,
                     _5030,
                     _1212 };
    assign _2165 = _2164[5:0];
    assign _5022 = { _2507,
                     _2165 };
    assign _5033 = _5022 + _5032;
    assign _5034 = { _1420,
                     _5033 };
    assign _5035 = _5034 < _2148;
    assign _5104 = _5035 ? _3787 : g_len_known_0;
    assign _5086 = g_cnt[5:0];
    assign _5091 = _5086 == _5090;
    assign _5082 = g_cnt[15:6];
    assign _5084 = _5082 == _1216;
    assign _5080 = ~ _4319;
    assign _5079 = _2164[7:7];
    assign _5081 = _5079 & _5080;
    assign _5085 = _5081 & _5084;
    assign _5092 = _5085 & _5091;
    assign _5094 = _5092 ? _3787 : g_len_cap_0;
    assign _5095 = _2156 ? _5094 : g_len_cap_0;
    assign _5096 = _2134 ? _5095 : g_len_cap_0;
    assign _5097 = _3845 ? g_len_cap_0 : _5096;
    assign _5098 = _2120 ? _5097 : g_len_cap_0;
    assign _5100 = g_len_cap_0 ? _1204 : _5098;
    assign _5102 = _3815 ? _1204 : _5100;
    assign _179 = _5102;
    always @(posedge _347) begin
        if (_345)
            g_len_cap_0 <= _1204;
        else
            g_len_cap_0 <= _179;
    end
    assign _5105 = g_len_cap_0 ? _5104 : g_len_known_0;
    assign _5107 = _3815 ? _1204 : _5105;
    assign _180 = _5107;
    always @(posedge _347) begin
        if (_345)
            g_len_known_0 <= _1204;
        else
            g_len_known_0 <= _180;
    end
    assign _2154 = g_len_known_0 ? _2153 : _2148;
    assign _5393 = g_cnt + _6586;
    assign _5394 = _2156 ? _5393 : _5391;
    assign _5395 = _2134 ? _5394 : _5391;
    assign _5368 = _3845 ? _5367 : _2288;
    assign _4718 = _4710[7:7];
    assign _4717 = _4710[6:6];
    assign _4716 = _4710[5:5];
    assign _4715 = _4710[4:4];
    assign _4714 = _4710[3:3];
    assign _4713 = _4710[2:2];
    assign _4712 = _4710[1:1];
    assign _4708 = _4700[7:7];
    assign _4707 = _4700[6:6];
    assign _4706 = _4700[5:5];
    assign _4705 = _4700[4:4];
    assign _4704 = _4700[3:3];
    assign _4703 = _4700[2:2];
    assign _4702 = _4700[1:1];
    assign _2803 = _320[127:120];
    assign _2802 = _320[119:112];
    assign _2801 = _320[111:104];
    assign _2800 = _320[103:96];
    assign _2799 = _320[95:88];
    assign _2798 = _320[87:80];
    assign _2797 = _320[79:72];
    assign _2796 = _320[71:64];
    assign _2795 = _320[63:56];
    assign _2794 = _320[55:48];
    assign _2793 = _320[47:40];
    assign _2792 = _320[39:32];
    assign _2791 = _320[31:24];
    assign _2790 = _320[23:16];
    assign _2789 = _320[15:8];
    assign _2788 = _320[7:0];
    always @* begin
        case (_1856)
        0:
            _2304 <= f_pkt_wa0;
        1:
            _2304 <= f_pkt_wa1;
        2:
            _2304 <= _2303;
        default:
            _2304 <= _2303;
        endcase
    end
    assign _2467 = f_pkt_addr0[11:0];
    assign _5108 = f_pkt_addr0[11:0];
    assign _5109 = f_pkt_acc0 ? _5108 : f_pkt_wa0;
    assign _181 = _5109;
    always @(posedge _347) begin
        if (_345)
            f_pkt_wa0 <= _1427;
        else
            f_pkt_wa0 <= _181;
    end
    assign _2468 = f_pkt_tx_req0 ? _2467 : f_pkt_wa0;
    assign _2464 = f_pkt_addr1[11:0];
    assign _5110 = f_pkt_addr1[11:0];
    assign _5111 = f_pkt_acc1 ? _5110 : f_pkt_wa1;
    assign _182 = _5111;
    always @(posedge _347) begin
        if (_345)
            f_pkt_wa1 <= _1427;
        else
            f_pkt_wa1 <= _182;
    end
    assign _2465 = f_pkt_tx_req1 ? _2464 : f_pkt_wa1;
    assign _5112 = _1520 ? _1506 : _2303;
    assign _183 = _5112;
    always @(posedge _347) begin
        if (_345)
            _2303 <= _1427;
        else
            _2303 <= _183;
    end
    assign _2466 = f_pkt_g1 ? _2465 : _2303;
    assign _2469 = f_pkt_g0 ? _2468 : _2466;
    assign _2470 = f_rmw_go ? _2304 : _2469;
    assign _5113 = _2470[3:0];
    assign _184 = _5113;
    always @(posedge _347) begin
        if (_345)
            _2787 <= _2382;
        else
            _2787 <= _184;
    end
    always @* begin
        case (_2787)
        0:
            _2804 <= _2788;
        1:
            _2804 <= _2789;
        2:
            _2804 <= _2790;
        3:
            _2804 <= _2791;
        4:
            _2804 <= _2792;
        5:
            _2804 <= _2793;
        6:
            _2804 <= _2794;
        7:
            _2804 <= _2795;
        8:
            _2804 <= _2796;
        9:
            _2804 <= _2797;
        10:
            _2804 <= _2798;
        11:
            _2804 <= _2799;
        12:
            _2804 <= _2800;
        13:
            _2804 <= _2801;
        14:
            _2804 <= _2802;
        default:
            _2804 <= _2803;
        endcase
    end
    assign _5117 = _2408 ? _2804 : _5116;
    assign _185 = _5117;
    always @(posedge _347) begin
        if (_345)
            _5116 <= _1420;
        else
            _5116 <= _185;
    end
    assign _186 = _5116;
    assign _4487 = ~ _1926;
    assign _4488 = _2182 & _4487;
    assign _4697 = _4488 ? _186 : _4696;
    assign _187 = _2403;
    assign _3758 = ~ _187;
    assign _3756 = ~ _1926;
    assign _3757 = _2182 & _3756;
    assign _3759 = _3757 ? _3758 : _720;
    assign _4699 = _3759 ? _1418 : _4697;
    assign _2290 = g_byte[7:1];
    assign _2291 = { _2288,
                     _2290 };
    assign _2270 = g_byte[6:0];
    assign _2289 = { _2270,
                     _2288 };
    assign _2292 = _2269 ? _2291 : _2289;
    assign _5122 = _2169 ? _2292 : _5121;
    assign _5123 = _2156 ? _5122 : _5121;
    assign _5124 = _2134 ? _5123 : _5121;
    assign _5125 = _3845 ? _5121 : _5124;
    assign _5118 = g_data_left ? _4700 : g_byte;
    assign _5119 = _2133 ? g_byte : _5118;
    assign _5120 = _2206 ? _5119 : g_byte;
    assign _5121 = _2198 ? _5120 : g_byte;
    assign _5126 = _2120 ? _5125 : _5121;
    assign _188 = _5126;
    always @(posedge _347) begin
        if (_345)
            g_byte <= _1420;
        else
            g_byte <= _188;
    end
    assign _4700 = _3754 ? _4699 : g_byte;
    assign _4701 = _4700[0:0];
    assign _4709 = { _4701,
                     _4702,
                     _4703,
                     _4704,
                     _4705,
                     _4706,
                     _4707,
                     _4708 };
    assign _2269 = _1925[5:5];
    assign _4710 = _2269 ? _4700 : _4709;
    assign _4711 = _4710[0:0];
    assign _5134 = g_bitpos + _3522;
    assign _5135 = _2169 ? _5134 : _5132;
    assign _5136 = _2156 ? _5135 : _5132;
    assign _5137 = _2134 ? _5136 : _5132;
    assign _5138 = _3845 ? _5132 : _5137;
    assign _5128 = g_bitpos + _3522;
    assign _5129 = g_data_left ? _5128 : g_bitpos;
    assign _5130 = _2133 ? g_bitpos : _5129;
    assign _5131 = _2206 ? _5130 : g_bitpos;
    assign _5132 = _2198 ? _5131 : g_bitpos;
    assign _5139 = _2120 ? _5138 : _5132;
    assign _5141 = _3815 ? _1212 : _5139;
    assign _189 = _5141;
    always @(posedge _347) begin
        if (_345)
            g_bitpos <= _1212;
        else
            g_bitpos <= _189;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4719 <= _4711;
        1:
            _4719 <= _4712;
        2:
            _4719 <= _4713;
        3:
            _4719 <= _4714;
        4:
            _4719 <= _4715;
        5:
            _4719 <= _4716;
        6:
            _4719 <= _4717;
        default:
            _4719 <= _4718;
        endcase
    end
    assign _4413 = _1925[7:7];
    assign _5152 = _283[0:0];
    assign _5153 = ~ _5152;
    assign _5148 = _1468[4:0];
    assign _5150 = _5148 == _2901;
    assign _5145 = _1468[5:5];
    assign _5147 = _5145 == _1204;
    assign _5151 = _5147 & _5150;
    assign _5154 = _5151 & _5153;
    assign _5155 = _5154 ? _1398 : _5144;
    assign _5156 = _3994 ? _5155 : _5144;
    assign _190 = _5156;
    always @(posedge _347) begin
        if (_345)
            _5144 <= _1420;
        else
            _5144 <= _190;
    end
    assign _5167 = _283[0:0];
    assign _5168 = ~ _5167;
    assign _5163 = _1468[4:0];
    assign _5165 = _5163 == _2907;
    assign _5160 = _1468[5:5];
    assign _5162 = _5160 == _1204;
    assign _5166 = _5162 & _5165;
    assign _5169 = _5166 & _5168;
    assign _5170 = _5169 ? _1398 : _5159;
    assign _5171 = _3994 ? _5170 : _5159;
    assign _191 = _5171;
    always @(posedge _347) begin
        if (_345)
            _5159 <= _1420;
        else
            _5159 <= _191;
    end
    assign _5182 = _283[0:0];
    assign _5183 = ~ _5182;
    assign _5178 = _1468[4:0];
    assign _5180 = _5178 == _2913;
    assign _5175 = _1468[5:5];
    assign _5177 = _5175 == _1204;
    assign _5181 = _5177 & _5180;
    assign _5184 = _5181 & _5183;
    assign _5185 = _5184 ? _1398 : _5174;
    assign _5186 = _3994 ? _5185 : _5174;
    assign _192 = _5186;
    always @(posedge _347) begin
        if (_345)
            _5174 <= _1420;
        else
            _5174 <= _192;
    end
    assign _5197 = _283[0:0];
    assign _5198 = ~ _5197;
    assign _5193 = _1468[4:0];
    assign _5195 = _5193 == _2919;
    assign _5190 = _1468[5:5];
    assign _5192 = _5190 == _1204;
    assign _5196 = _5192 & _5195;
    assign _5199 = _5196 & _5198;
    assign _5200 = _5199 ? _1398 : _5189;
    assign _5201 = _3994 ? _5200 : _5189;
    assign _193 = _5201;
    always @(posedge _347) begin
        if (_345)
            _5189 <= _1420;
        else
            _5189 <= _193;
    end
    assign _5362 = { _5189,
                     _5174,
                     _5159,
                     _5144 };
    assign _5355 = g_crc[30:0];
    assign _5357 = { _5355,
                     _1204 };
    assign _5348 = g_crc[31:31];
    assign _5349 = _2288 ^ _5348;
    assign _5351 = _5349 ? _5328 : _1387;
    assign _5345 = g_crc[30:0];
    assign _5347 = { _5345,
                     _1204 };
    assign _5352 = _5347 ^ _5351;
    assign _5209 = _283[0:0];
    assign _5210 = ~ _5209;
    assign _5205 = _1468[4:0];
    assign _5207 = _5205 == _2961;
    assign _5202 = _1468[5:5];
    assign _5204 = _5202 == _1204;
    assign _5208 = _5204 & _5207;
    assign _5211 = _5208 & _5210;
    assign _5212 = _5211 ? _1398 : _5089;
    assign _5213 = _3994 ? _5212 : _5089;
    assign _194 = _5213;
    always @(posedge _347) begin
        if (_345)
            _5089 <= _1420;
        else
            _5089 <= _194;
    end
    assign _5090 = _5089[5:0];
    assign _5341 = g_cnt[5:0];
    assign _5342 = _5341 < _5090;
    assign _5343 = ~ _5342;
    assign _5336 = g_cnt[15:6];
    assign _5338 = _5336 == _1216;
    assign _5339 = ~ _5338;
    assign _5221 = _283[0:0];
    assign _5222 = ~ _5221;
    assign _5217 = _1468[4:0];
    assign _5219 = _5217 == _2871;
    assign _5214 = _1468[5:5];
    assign _5216 = _5214 == _1204;
    assign _5220 = _5216 & _5219;
    assign _5223 = _5220 & _5222;
    assign _5224 = _5223 ? _1398 : _2164;
    assign _5225 = _3994 ? _5224 : _2164;
    assign _195 = _5225;
    always @(posedge _347) begin
        if (_345)
            _2164 <= _1420;
        else
            _2164 <= _195;
    end
    assign _4319 = _2164[6:6];
    assign _5335 = ~ _4319;
    assign _5340 = _5335 | _5339;
    assign _5344 = _5340 | _5343;
    assign _5353 = _5344 ? _5352 : _5334;
    assign _5354 = _2156 ? _5353 : _5334;
    assign _5236 = _283[0:0];
    assign _5237 = ~ _5236;
    assign _5232 = _1468[4:0];
    assign _5234 = _5232 == _2865;
    assign _5229 = _1468[5:5];
    assign _5231 = _5229 == _1204;
    assign _5235 = _5231 & _5234;
    assign _5238 = _5235 & _5237;
    assign _5239 = _5238 ? _1398 : _5228;
    assign _5240 = _3994 ? _5239 : _5228;
    assign _196 = _5240;
    always @(posedge _347) begin
        if (_345)
            _5228 <= _1420;
        else
            _5228 <= _196;
    end
    assign _5255 = _5228[5:0];
    assign _5250 = g_left - _4292;
    assign _5251 = _4408 ? _5250 : _5248;
    assign _5252 = _2134 ? _5251 : _5248;
    assign _5253 = _3845 ? _5248 : _5252;
    assign _5244 = g_left - _4292;
    assign _5245 = g_data_left ? g_left : _5244;
    assign _5246 = _2133 ? g_left : _5245;
    assign _5247 = _2206 ? _5246 : g_left;
    assign _5248 = _2198 ? _5247 : g_left;
    assign _5254 = _2120 ? _5253 : _5248;
    assign _5256 = _5242 ? _5255 : _5254;
    assign _5258 = _3815 ? _2751 : _5256;
    assign _197 = _5258;
    always @(posedge _347) begin
        if (_345)
            g_left <= _2751;
        else
            g_left <= _197;
    end
    assign _2204 = g_left == _2751;
    assign _2205 = ~ _2204;
    assign _4406 = ~ g_data_left;
    assign _4405 = _2120 & _2134;
    assign _4407 = _4405 & _4406;
    assign _4408 = _4407 & _2205;
    assign _5358 = _4408 ? _5357 : _5354;
    assign _2134 = ~ _2133;
    assign _5359 = _2134 ? _5358 : _5334;
    assign _5360 = _3845 ? _5334 : _5359;
    assign _5269 = _283[0:0];
    assign _5270 = ~ _5269;
    assign _5265 = _1468[4:0];
    assign _5267 = _5265 == _2877;
    assign _5262 = _1468[5:5];
    assign _5264 = _5262 == _1204;
    assign _5268 = _5264 & _5267;
    assign _5271 = _5268 & _5270;
    assign _5272 = _5271 ? _1398 : _5261;
    assign _5273 = _3994 ? _5272 : _5261;
    assign _198 = _5273;
    always @(posedge _347) begin
        if (_345)
            _5261 <= _1420;
        else
            _5261 <= _198;
    end
    assign _5284 = _283[0:0];
    assign _5285 = ~ _5284;
    assign _5280 = _1468[4:0];
    assign _5282 = _5280 == _2883;
    assign _5277 = _1468[5:5];
    assign _5279 = _5277 == _1204;
    assign _5283 = _5279 & _5282;
    assign _5286 = _5283 & _5285;
    assign _5287 = _5286 ? _1398 : _5276;
    assign _5288 = _3994 ? _5287 : _5276;
    assign _199 = _5288;
    always @(posedge _347) begin
        if (_345)
            _5276 <= _1420;
        else
            _5276 <= _199;
    end
    assign _5299 = _283[0:0];
    assign _5300 = ~ _5299;
    assign _5295 = _1468[4:0];
    assign _5297 = _5295 == _2889;
    assign _5292 = _1468[5:5];
    assign _5294 = _5292 == _1204;
    assign _5298 = _5294 & _5297;
    assign _5301 = _5298 & _5300;
    assign _5302 = _5301 ? _1398 : _5291;
    assign _5303 = _3994 ? _5302 : _5291;
    assign _200 = _5303;
    always @(posedge _347) begin
        if (_345)
            _5291 <= _1420;
        else
            _5291 <= _200;
    end
    assign _5314 = _283[0:0];
    assign _5315 = ~ _5314;
    assign _5310 = _1468[4:0];
    assign _5312 = _5310 == _2895;
    assign _5307 = _1468[5:5];
    assign _5309 = _5307 == _1204;
    assign _5313 = _5309 & _5312;
    assign _5316 = _5313 & _5315;
    assign _5317 = _5316 ? _1398 : _5306;
    assign _5318 = _3994 ? _5317 : _5306;
    assign _201 = _5318;
    always @(posedge _347) begin
        if (_345)
            _5306 <= _1420;
        else
            _5306 <= _201;
    end
    assign _5328 = { _5306,
                     _5291,
                     _5276,
                     _5261 };
    assign _5325 = g_crc[31:31];
    assign _5326 = _4721 ^ _5325;
    assign _5329 = _5326 ? _5328 : _1387;
    assign _5322 = g_crc[30:0];
    assign _5324 = { _5322,
                     _1204 };
    assign _5330 = _5324 ^ _5329;
    assign _5319 = g_crc[30:0];
    assign _5321 = { _5319,
                     _1204 };
    assign _5331 = g_data_left ? _5330 : _5321;
    assign _5332 = _2133 ? g_crc : _5331;
    assign _5333 = _2206 ? _5332 : g_crc;
    assign _5334 = _2198 ? _5333 : g_crc;
    assign _5361 = _2120 ? _5360 : _5334;
    assign _5363 = _3815 ? _5362 : _5361;
    assign _5365 = _3581 ? _1387 : _5363;
    assign _202 = _5365;
    always @(posedge _347) begin
        if (_345)
            g_crc <= _1387;
        else
            g_crc <= _202;
    end
    assign _4412 = g_crc[31:31];
    assign _4414 = _4412 ^ _4413;
    assign _4720 = g_data_left ? _4719 : _4414;
    assign _4721 = _2133 ? _3842 : _4720;
    assign _5366 = _2206 ? _4721 : g_last;
    assign _5367 = _2198 ? _5366 : g_last;
    assign _5369 = _2120 ? _5368 : _5367;
    assign _5371 = _3815 ? _3787 : _5369;
    assign _203 = _5371;
    always @(posedge _347) begin
        if (_345)
            g_last <= vdd;
        else
            g_last <= _203;
    end
    assign _3841 = ~ g_last;
    assign _3838 = _2124 == _1411;
    assign _3842 = _3838 ? _3841 : gnd;
    assign _5373 = _1954 == _1411;
    assign _5374 = _5373 ? _1944 : g_prev;
    assign _5375 = _2120 ? _5374 : g_prev;
    assign _5377 = _3815 ? _3787 : _5375;
    assign _204 = _5377;
    always @(posedge _347) begin
        if (_345)
            g_prev <= vdd;
        else
            g_prev <= _204;
    end
    assign _2287 = _1944 == g_prev;
    assign _5378 = _2047 ? _1944 : _2283;
    assign _5379 = _2120 ? _2283 : _5378;
    assign _205 = _5379;
    always @(posedge _347) begin
        if (_345)
            _2283 <= _1204;
        else
            _2283 <= _205;
    end
    assign _2279 = ~ _2047;
    assign _5381 = _2047 ? _3787 : _2277;
    assign _5383 = _2120 ? _1204 : _5381;
    assign _5385 = _3815 ? _1204 : _5383;
    assign _206 = _5385;
    always @(posedge _347) begin
        if (_345)
            _2277 <= _1204;
        else
            _2277 <= _206;
    end
    assign _2273 = ~ _1928;
    assign _2274 = _1956 & _2273;
    assign _2278 = _2274 & _2277;
    assign _2280 = _2278 & _2279;
    assign _2284 = _2280 ? _2283 : _1944;
    assign _2272 = _1954 == _1411;
    assign _2288 = _2272 ? _2287 : _2284;
    assign _3843 = _2288 == _3842;
    assign _3844 = ~ _3843;
    assign _3845 = _2133 & _3844;
    assign _5396 = _3845 ? _5391 : _5395;
    assign _5387 = g_cnt + _6586;
    assign _5388 = g_data_left ? _5387 : g_cnt;
    assign _5389 = _2133 ? g_cnt : _5388;
    assign _5390 = _2206 ? _5389 : g_cnt;
    assign _5391 = _2198 ? _5390 : g_cnt;
    assign _5397 = _2120 ? _5396 : _5391;
    assign _5399 = _3815 ? _1311 : _5397;
    assign _207 = _5399;
    always @(posedge _347) begin
        if (_345)
            g_cnt <= _1311;
        else
            g_cnt <= _207;
    end
    assign g_data_left = g_cnt < _2154;
    assign _2199 = _2133 | g_data_left;
    assign _2206 = _2199 | _2205;
    assign _5416 = _2206 ? _5415 : g_run;
    assign _5417 = _2198 ? _5416 : g_run;
    assign _5435 = _2120 ? _5434 : _5417;
    assign _5437 = _3815 ? _1212 : _5435;
    assign _208 = _5437;
    always @(posedge _347) begin
        if (_345)
            g_run <= _1212;
        else
            g_run <= _208;
    end
    assign _2132 = g_run == _2131;
    assign _5445 = _283[0:0];
    assign _5446 = ~ _5445;
    assign _5441 = _1468[4:0];
    assign _5443 = _5441 == _2859;
    assign _5438 = _1468[5:5];
    assign _5440 = _5438 == _1204;
    assign _5444 = _5440 & _5443;
    assign _5447 = _5444 & _5446;
    assign _5448 = _5447 ? _1398 : _2123;
    assign _5449 = _3994 ? _5448 : _2123;
    assign _209 = _5449;
    always @(posedge _347) begin
        if (_345)
            _2123 <= _1420;
        else
            _2123 <= _209;
    end
    assign _2124 = _2123[1:0];
    assign _2126 = _2124 == _2507;
    assign _2127 = ~ _2126;
    assign _2133 = _2127 & _2132;
    assign _3750 = ~ _2133;
    assign _3751 = _3750 & g_data_left;
    assign _3754 = _3751 & _3753;
    assign _2116 = ~ _2110;
    assign _2117 = _2113 & _2116;
    always @(posedge _347) begin
        if (_345)
            _2113 <= _1204;
        else
            _2113 <= _2110;
    end
    assign _2114 = ~ _2113;
    assign _2106 = _374[7:7];
    assign _2105 = _374[6:6];
    assign _2104 = _374[5:5];
    assign _2103 = _374[4:4];
    assign _2102 = _374[3:3];
    assign _2101 = _374[2:2];
    assign _2100 = _374[1:1];
    assign _2099 = _374[0:0];
    assign _2098 = _1931[2:0];
    always @* begin
        case (_2098)
        0:
            _2107 <= _2099;
        1:
            _2107 <= _2100;
        2:
            _2107 <= _2101;
        3:
            _2107 <= _2102;
        4:
            _2107 <= _2103;
        5:
            _2107 <= _2104;
        6:
            _2107 <= _2105;
        default:
            _2107 <= _2106;
        endcase
    end
    always @(posedge _347) begin
        if (_345)
            _2110 <= _1204;
        else
            _2110 <= _2107;
    end
    assign _2115 = _2110 & _2114;
    assign _2097 = _1925[2:2];
    assign _2118 = _2097 ? _2117 : _2115;
    assign _2194 = g_ph == _1311;
    assign _2191 = ~ _2073;
    assign _2066 = ~ g_hoff;
    assign _2043 = _2040[17:0];
    assign _2037 = _1977 + _1979;
    always @(posedge _347) begin
        if (_345)
            _2040 <= _1646;
        else
            _2040 <= _2037;
    end
    assign _2041 = _2040[18:18];
    assign _2042 = ~ _2041;
    assign _2044 = { _2042,
                     _2043 };
    assign _2035 = _2027[17:0];
    assign _2033 = _2027[18:18];
    assign _2034 = ~ _2033;
    assign _2036 = { _2034,
                     _2035 };
    assign _2045 = _2036 < _2044;
    assign _2030 = _2027[17:0];
    assign _2025 = ~ _2005;
    assign _2024 = ~ _2023;
    assign _2026 = _2024 & _2025;
    assign _2020 = { gnd,
                     g_ph };
    assign _2013 = g_ph == _1311;
    assign _2014 = { _2013,
                     _2013 };
    assign _2015 = { _2014,
                     _2014 };
    assign _2016 = { _2015,
                     _2015 };
    assign _2017 = { _2016,
                     _2016 };
    assign _2018 = { _2017,
                     _2013 };
    assign _2011 = { gnd,
                     _2010 };
    assign _2019 = _2011 | _2018;
    assign _2004 = ~ _2003;
    assign _5530 = ~ g_hoff;
    assign _5527 = _1953 & _1951;
    assign _5528 = _5527 & _1956;
    assign _5529 = _5528 ? _2003 : g_hoff;
    assign _2069 = _2053 < g_ph;
    assign _2070 = ~ _2069;
    assign _2010 = g_ph - _6586;
    assign _5513 = g_ph + _6586;
    assign _5514 = _2073 ? _5513 : g_ph;
    assign _5515 = _2067 ? _2010 : _5514;
    assign _5517 = _1959 ? _1311 : _5515;
    assign _5519 = _5517 + _6586;
    assign _5496 = _5492 == _1271;
    assign _5488 = { gnd,
                     _1971 };
    always @(posedge _347) begin
        if (_345)
            _5491 <= _1271;
        else
            _5491 <= _5488;
    end
    assign _5482 = { gnd,
                     _1971 };
    assign _5484 = _5482 - _4837;
    always @(posedge _347) begin
        if (_345)
            _5487 <= _1271;
        else
            _5487 <= _5484;
    end
    assign _5460 = _283[0:0];
    assign _5461 = ~ _5460;
    assign _5456 = _1468[4:0];
    assign _5458 = _5456 == _2841;
    assign _5453 = _1468[5:5];
    assign _5455 = _5453 == _1204;
    assign _5459 = _5455 & _5458;
    assign _5462 = _5459 & _5461;
    assign _5463 = _5462 ? _1398 : _5452;
    assign _5464 = _3994 ? _5463 : _5452;
    assign _210 = _5464;
    always @(posedge _347) begin
        if (_345)
            _5452 <= _1420;
        else
            _5452 <= _210;
    end
    assign _5500 = { gnd,
                     _5452 };
    assign _5502 = _5501[7:0];
    assign _5503 = _5498 ? _5502 : _5473;
    assign _5504 = _5470 ? _5503 : _5473;
    assign _5506 = _3815 ? _1420 : _5504;
    assign _211 = _5506;
    always @(posedge _347) begin
        if (_345)
            _5473 <= _1420;
        else
            _5473 <= _211;
    end
    assign _5499 = { gnd,
                     _5473 };
    assign _5501 = _5499 + _5500;
    assign _5507 = _5501[8:8];
    assign _5508 = _5498 ? _5507 : g_extra_0;
    assign _5509 = _5470 ? _5508 : g_extra_0;
    assign _5511 = _3815 ? _1204 : _5509;
    assign _212 = _5511;
    always @(posedge _347) begin
        if (_345)
            g_extra_0 <= _1204;
        else
            g_extra_0 <= _212;
    end
    assign _5492 = g_extra_0 ? _5491 : _5487;
    assign _5478 = { gnd,
                     g_ph };
    assign _5493 = _5478 == _5492;
    assign _2072 = _2047 & _2071;
    assign _2073 = _2072 & g_hoff;
    assign _5476 = ~ _2073;
    assign _5475 = ~ _2067;
    assign _5477 = _5475 & _5476;
    assign _5494 = _5477 & _5493;
    assign _5497 = _1959 ? _5496 : _5494;
    assign _5474 = ~ _1928;
    assign _5498 = _5474 & _5497;
    assign _5521 = _5498 ? _1311 : _5519;
    assign _5469 = ~ _1928;
    assign _5466 = _1953 & _1951;
    assign _5465 = _1922 | _748;
    assign _5467 = _5465 | _5466;
    assign _5468 = _5467 | _2186;
    assign _5470 = _5468 & _5469;
    assign _5522 = _5470 ? _5521 : g_ph;
    assign _5524 = _3815 ? _1311 : _5522;
    assign _213 = _5524;
    always @(posedge _347) begin
        if (_345)
            g_ph <= _1311;
        else
            g_ph <= _213;
    end
    assign _2068 = g_ph < _2053;
    assign _1998 = _1597[7:7];
    assign _1997 = _1597[6:6];
    assign _1996 = _1597[5:5];
    assign _1995 = _1597[4:4];
    assign _1994 = _1597[3:3];
    assign _1993 = _1597[2:2];
    assign _1992 = _1597[1:1];
    assign _1991 = _1597[0:0];
    always @* begin
        case (_1932)
        0:
            _1999 <= _1991;
        1:
            _1999 <= _1992;
        2:
            _1999 <= _1993;
        3:
            _1999 <= _1994;
        4:
            _1999 <= _1995;
        5:
            _1999 <= _1996;
        6:
            _1999 <= _1997;
        default:
            _1999 <= _1998;
        endcase
    end
    always @(posedge _347) begin
        if (_345)
            _2002 <= _1204;
        else
            _2002 <= _1999;
    end
    assign _2003 = _2002 == _1944;
    assign _2022 = ~ g_hoff;
    assign _2023 = _2022 & _2003;
    assign _2071 = _2023 ? _2070 : _2068;
    assign _2062 = _2027[17:0];
    assign _2060 = _2027[18:18];
    assign _2061 = ~ _2060;
    assign _2063 = { _2061,
                     _2062 };
    assign _2058 = _2055[17:0];
    assign _2049 = _1971[15:1];
    assign _2050 = { _1204,
                     _2049 };
    always @(posedge _347) begin
        if (_345)
            _2053 <= _1311;
        else
            _2053 <= _2050;
    end
    assign _2055 = { gnd,
                     _2053,
                     _1411 };
    assign _2056 = _2055[18:18];
    assign _2057 = ~ _2056;
    assign _2059 = { _2057,
                     _2058 };
    assign _2064 = _2059 < _2063;
    assign _5525 = _2064 | _2071;
    assign _5526 = _2047 & _5525;
    assign _5531 = _5526 ? _5530 : _5529;
    assign _5533 = _3815 ? _1204 : _5531;
    assign _214 = _5533;
    always @(posedge _347) begin
        if (_345)
            g_hoff <= _1204;
        else
            g_hoff <= _214;
    end
    assign _2005 = g_hoff & _2004;
    assign _2021 = _2005 ? _2020 : _2019;
    assign _2027 = { _2021,
                     _2026,
                     vdd };
    assign _2028 = _2027[18:18];
    assign _2029 = ~ _2028;
    assign _2031 = { _2029,
                     _2030 };
    assign _1986 = _1983[17:0];
    assign _1979 = { _1212,
                     _1971 };
    assign _5541 = _283[0:0];
    assign _5542 = ~ _5541;
    assign _5537 = _1468[4:0];
    assign _5539 = _5537 == _2829;
    assign _5534 = _1468[5:5];
    assign _5536 = _5534 == _1204;
    assign _5540 = _5536 & _5539;
    assign _5543 = _5540 & _5542;
    assign _5544 = _5543 ? _1398 : _1970;
    assign _5545 = _3994 ? _5544 : _1970;
    assign _215 = _5545;
    always @(posedge _347) begin
        if (_345)
            _1970 <= _1420;
        else
            _1970 <= _215;
    end
    assign _5553 = _283[0:0];
    assign _5554 = ~ _5553;
    assign _5549 = _1468[4:0];
    assign _5551 = _5549 == _2835;
    assign _5546 = _1468[5:5];
    assign _5548 = _5546 == _1204;
    assign _5552 = _5548 & _5551;
    assign _5555 = _5552 & _5554;
    assign _5556 = _5555 ? _1398 : _1967;
    assign _5557 = _3994 ? _5556 : _1967;
    assign _216 = _5557;
    always @(posedge _347) begin
        if (_345)
            _1967 <= _1420;
        else
            _1967 <= _216;
    end
    assign _1971 = { _1967,
                     _1970 };
    assign _1972 = _1971[15:1];
    assign _1973 = { _1204,
                     _1972 };
    assign _1974 = { _1212,
                     _1973 };
    assign _1975 = _1974[16:0];
    assign _1977 = { _1975,
                     _2507 };
    assign _1980 = _1977 - _1979;
    always @(posedge _347) begin
        if (_345)
            _1983 <= _1646;
        else
            _1983 <= _1980;
    end
    assign _1984 = _1983[18:18];
    assign _1985 = ~ _1984;
    assign _1987 = { _1985,
                     _1986 };
    assign _2032 = _1987 < _2031;
    assign _2046 = _2032 & _2045;
    assign _748 = g_mode_0 == _1470;
    assign _1961 = _1922 | _748;
    assign _1960 = _1951 & _1956;
    assign _1962 = _1960 & _1961;
    assign _2047 = _1962 & _2046;
    assign _2065 = _2047 & _2064;
    assign _2067 = _2065 & _2066;
    assign _2190 = ~ _2067;
    assign _2192 = _2190 & _2191;
    assign _2195 = _2192 & _2194;
    assign _1954 = _1925[4:3];
    assign _1956 = _1954 == _1412;
    assign _1957 = ~ _1956;
    assign _1958 = _1953 | _1957;
    assign _1950 = ~ _1928;
    always @(posedge _347) begin
        if (_345)
            _1947 <= _1204;
        else
            _1947 <= _1944;
    end
    assign _1940 = _374[7:7];
    assign _1939 = _374[6:6];
    assign _1938 = _374[5:5];
    assign _1937 = _374[4:4];
    assign _1936 = _374[3:3];
    assign _1935 = _374[2:2];
    assign _1934 = _374[1:1];
    assign _1933 = _374[0:0];
    assign _5565 = _283[0:0];
    assign _5566 = ~ _5565;
    assign _5561 = _1468[4:0];
    assign _5563 = _5561 == _2853;
    assign _5558 = _1468[5:5];
    assign _5560 = _5558 == _1204;
    assign _5564 = _5560 & _5563;
    assign _5567 = _5564 & _5566;
    assign _5568 = _5567 ? _1398 : _1931;
    assign _5569 = _3994 ? _5568 : _1931;
    assign _217 = _5569;
    always @(posedge _347) begin
        if (_345)
            _1931 <= _1420;
        else
            _1931 <= _217;
    end
    assign _1932 = _1931[5:3];
    always @* begin
        case (_1932)
        0:
            _1941 <= _1933;
        1:
            _1941 <= _1934;
        2:
            _1941 <= _1935;
        3:
            _1941 <= _1936;
        4:
            _1941 <= _1937;
        5:
            _1941 <= _1938;
        6:
            _1941 <= _1939;
        default:
            _1941 <= _1940;
        endcase
    end
    always @(posedge _347) begin
        if (_345)
            _1944 <= _1204;
        else
            _1944 <= _1941;
    end
    assign _1948 = _1944 ^ _1947;
    assign _1949 = _1926 & _1948;
    assign _1951 = _1949 & _1950;
    assign _1959 = _1951 & _1958;
    assign _2196 = _1959 ? vdd : _2195;
    assign _1928 = _1925[1:1];
    assign _2197 = _1928 ? _2118 : _2196;
    assign _2188 = ~ _1926;
    assign _5808 = ~ _2261;
    assign _2414 = f_pkt_tx_req0 | _2413;
    assign _5640 = _1856 == _1412;
    assign _5641 = f_rmw_go & _5640;
    assign _5637 = ~ _5616;
    assign _5638 = f_pkt_gh & _5637;
    assign _5642 = _5638 | _5641;
    assign _5644 = _5642 ? _1204 : _2451;
    assign _1519 = ~ f_sweeping;
    assign _5595 = 12'b000000000001;
    assign _5596 = _5579 + _5595;
    assign _5597 = _5594 ? _5596 : _5585;
    assign _5598 = _3902 ? _5597 : _5585;
    assign _5584 = _5582 + _5595;
    assign _5585 = _5576 ? _5584 : _5579;
    assign _5599 = _3897 ? _5598 : _5585;
    assign _218 = _5599;
    always @(posedge _347) begin
        if (_345)
            _5579 <= _1427;
        else
            _5579 <= _218;
    end
    assign _5603 = _5594 ? _5579 : _5602;
    assign _5604 = _3902 ? _5603 : _5602;
    assign _5580 = _1468[15:8];
    assign _5581 = { _5580,
                     _1398 };
    assign _5582 = _5581[11:0];
    assign _5600 = _1468[11:0];
    assign _5601 = _1493 ? _5600 : _1506;
    assign _5602 = _5576 ? _5582 : _5601;
    assign _5605 = _3897 ? _5604 : _5602;
    assign _219 = _5605;
    always @(posedge _347) begin
        if (_345)
            _1506 <= _1427;
        else
            _1506 <= _219;
    end
    assign _1507 = { gnd,
                     _1506 };
    assign _1513 = _1507 < _1512;
    assign _1514 = _1503 & _1513;
    assign _5611 = _5594 ? _1204 : _5609;
    assign _5612 = _3902 ? _5611 : _5609;
    assign _5607 = _1493 ? _3787 : _1503;
    assign _5609 = _5576 ? _1204 : _5607;
    assign _5613 = _3897 ? _5612 : _5609;
    assign _220 = _5613;
    always @(posedge _347) begin
        if (_345)
            _1503 <= _1204;
        else
            _1503 <= _220;
    end
    assign _5617 = _1520 ? _1503 : _5616;
    assign _221 = _5617;
    always @(posedge _347) begin
        if (_345)
            _5616 <= _1204;
        else
            _5616 <= _221;
    end
    assign _5618 = ~ _5616;
    assign _5619 = f_pkt_gh & _5618;
    assign _222 = _5619;
    always @(posedge _347) begin
        if (_345)
            _2781 <= _1204;
        else
            _2781 <= _222;
    end
    assign _5620 = _2451 | _2781;
    assign _223 = _5620;
    assign _1515 = _223 | _1514;
    assign _1516 = _1500 & _1515;
    assign _1517 = ~ _1516;
    assign _5624 = _1374 ? _1204 : _5622;
    assign _5625 = _3902 ? _5624 : _5622;
    assign _5622 = _5576 ? _3787 : _5592;
    assign _5626 = _3897 ? _5625 : _5622;
    assign _224 = _5626;
    always @(posedge _347) begin
        if (_345)
            _5592 <= _1204;
        else
            _5592 <= _224;
    end
    assign _5593 = ~ _5592;
    assign _5588 = _1382 == _3558;
    assign _5586 = _1374 & _1379;
    assign _5589 = _5586 & _5588;
    assign _5594 = _5589 & _5593;
    assign _5633 = _5594 ? _3787 : _5631;
    assign _5634 = _3902 ? _5633 : _5631;
    assign _1492 = _1382 == _3558;
    assign _1493 = _1381 & _1492;
    assign _5629 = _1493 ? _3787 : _1204;
    assign _5575 = _1382 == _3558;
    assign _5571 = _1372 == _1412;
    assign _5572 = _1369 & _5571;
    assign _5573 = _5572 & _1379;
    assign _5576 = _5573 & _5575;
    assign _5631 = _5576 ? _3787 : _5629;
    assign _5635 = _3897 ? _5634 : _5631;
    assign _225 = _5635;
    always @(posedge _347) begin
        if (_345)
            _1500 <= _1204;
        else
            _1500 <= _225;
    end
    assign _1518 = _1500 & _1517;
    assign _1520 = _1518 & _1519;
    assign _5646 = _1520 ? _3787 : _5644;
    assign _5648 = f_spec_we ? _1204 : _5646;
    assign _226 = _5648;
    always @(posedge _347) begin
        if (_345)
            _2451 <= _1204;
        else
            _2451 <= _226;
    end
    assign _2446 = f_pkt_tx_req1 | _2439;
    assign _2447 = ~ _2446;
    assign _2443 = f_pkt_tx_req0 | _2413;
    assign _2444 = ~ _2443;
    assign _2445 = _2392 & _2444;
    assign _2448 = _2445 & _2447;
    assign f_pkt_gh = _2448 & _2451;
    assign _5788 = f_pkt_gh & _5616;
    assign _5786 = f_pkt_g1 & _2439;
    assign _5780 = f_pkt_wr0 ? _1204 : f_pkt_wv0;
    assign _2438 = _1789 & _1530;
    assign _2439 = _2438 & f_pkt_wv1;
    assign _1885 = f_pkt_addr1 < _1512;
    assign _1886 = ~ _1885;
    assign _1880 = { gnd,
                     _1864 };
    assign _5656 = _283[1:1];
    assign _5657 = ~ _5656;
    assign _5652 = _1468[4:0];
    assign _5654 = _5652 == _2973;
    assign _5649 = _1468[5:5];
    assign _5651 = _5649 == _3787;
    assign _5655 = _5651 & _5654;
    assign _5658 = _5655 & _5657;
    assign _5659 = _5658 ? _1398 : _1876;
    assign _5660 = _3994 ? _5659 : _1876;
    assign _227 = _5660;
    always @(posedge _347) begin
        if (_345)
            _1876 <= _1420;
        else
            _1876 <= _227;
    end
    assign _5668 = _283[1:1];
    assign _5669 = ~ _5668;
    assign _5664 = _1468[4:0];
    assign _5666 = _5664 == _2979;
    assign _5661 = _1468[5:5];
    assign _5663 = _5661 == _3787;
    assign _5667 = _5663 & _5666;
    assign _5670 = _5667 & _5669;
    assign _5671 = _5670 ? _1398 : _1873;
    assign _5672 = _3994 ? _5671 : _1873;
    assign _228 = _5672;
    always @(posedge _347) begin
        if (_345)
            _1873 <= _1420;
        else
            _1873 <= _228;
    end
    assign _1877 = { _1873,
                     _1876 };
    assign _1878 = _1877[11:0];
    assign _1879 = { gnd,
                     _1878 };
    assign f_pkt_addr1 = _1879 + _1880;
    assign _1882 = f_pkt_addr1[12:12];
    assign _1883 = ~ _1882;
    assign _5680 = _283[1:1];
    assign _5681 = ~ _5680;
    assign _5676 = _1468[4:0];
    assign _5678 = _5676 == _2985;
    assign _5673 = _1468[5:5];
    assign _5675 = _5673 == _3787;
    assign _5679 = _5675 & _5678;
    assign _5682 = _5679 & _5681;
    assign _5683 = _5682 ? _1398 : _1867;
    assign _5684 = _3994 ? _5683 : _1867;
    assign _229 = _5684;
    always @(posedge _347) begin
        if (_345)
            _1867 <= _1420;
        else
            _1867 <= _229;
    end
    assign _1868 = { _1788,
                     _1867 };
    assign _1869 = _1868[11:0];
    assign _5698 = _1864 + _5595;
    assign _5695 = _1864 + _5595;
    assign _5693 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5696 = _5693 ? _5695 : _1864;
    assign _1858 = _1856 == _1411;
    assign f_pkt_wr1 = f_rmw_go & _1858;
    assign _5686 = f_pkt_wr1 ? _1204 : f_pkt_wv1;
    assign _5688 = f_pkt_acc1 ? _3787 : _5686;
    assign _5690 = f_spec_we ? _1204 : _5688;
    assign _230 = _5690;
    always @(posedge _347) begin
        if (_345)
            f_pkt_wv1 <= _1204;
        else
            f_pkt_wv1 <= _230;
    end
    assign _1837 = ~ f_pkt_wv1;
    assign _1860 = _1837 | f_pkt_wr1;
    assign _1832 = _1789 & _1530;
    assign _1826 = ~ _1782;
    assign _1820 = g_bitpos_0 + _3522;
    assign _1815 = ~ _1740;
    assign g_tx_bit_0 = _1805 & _1813;
    assign _1816 = g_tx_bit_0 & _1815;
    assign _1817 = _1816 & g_data_left_0;
    assign _1818 = _1776 | _1817;
    assign _1821 = _1818 ? _1820 : g_bitpos_0;
    assign _1823 = _1821 == _1212;
    assign _1824 = ~ _1823;
    assign _1785 = _1784 & _1530;
    assign _1825 = _1785 & _1824;
    assign _1827 = _1825 & _1826;
    always @(posedge _347) begin
        if (_345)
            _1830 <= _1204;
        else
            _1830 <= _1827;
    end
    assign _1781 = g_bitpos_0 == _3558;
    assign _1782 = _1776 & _1781;
    assign _1831 = _1782 | _1830;
    assign f_pkt_push1 = _1831 & _1832;
    assign _1861 = f_pkt_push1 & _1860;
    assign f_pkt_acc1 = _1861 & _1887;
    assign _5699 = f_pkt_acc1 ? _5698 : _5696;
    assign _5701 = _5692 ? _1427 : _5699;
    assign _231 = _5701;
    always @(posedge _347) begin
        if (_345)
            _1864 <= _1427;
        else
            _1864 <= _231;
    end
    assign _1870 = _1864 < _1869;
    assign _1884 = _1870 & _1883;
    assign _1887 = _1884 & _1886;
    assign _5708 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5710 = _5692 ? _1204 : _5708;
    assign _5712 = _5707 ? _1204 : _5710;
    assign _232 = _5712;
    always @(posedge _347) begin
        if (_345)
            _2434 <= _1204;
        else
            _2434 <= _232;
    end
    assign _2435 = ~ _2434;
    assign _2430 = ~ _2429;
    assign _5714 = _5692 ? _3787 : _2423;
    assign _5716 = _5707 ? _1204 : _5714;
    assign _233 = _5716;
    always @(posedge _347) begin
        if (_345)
            _2423 <= _1204;
        else
            _2423 <= _233;
    end
    assign _2419 = ~ _1530;
    assign _2420 = _1789 & _2419;
    assign _2424 = _2420 & _2423;
    assign _2426 = _2424 & _2425;
    assign _2431 = _2426 & _2430;
    assign _2436 = _2431 & _2435;
    assign f_pkt_tx_req1 = _2436 & _1887;
    assign _2440 = f_pkt_tx_req1 | _2439;
    assign _2259 = f_pkt_addr0 < _1512;
    assign _2260 = ~ _2259;
    assign _2254 = { gnd,
                     _2238 };
    assign _5724 = _283[0:0];
    assign _5725 = ~ _5724;
    assign _5720 = _1468[4:0];
    assign _5722 = _5720 == _2973;
    assign _5717 = _1468[5:5];
    assign _5719 = _5717 == _1204;
    assign _5723 = _5719 & _5722;
    assign _5726 = _5723 & _5725;
    assign _5727 = _5726 ? _1398 : _2250;
    assign _5728 = _3994 ? _5727 : _2250;
    assign _234 = _5728;
    always @(posedge _347) begin
        if (_345)
            _2250 <= _1420;
        else
            _2250 <= _234;
    end
    assign _5736 = _283[0:0];
    assign _5737 = ~ _5736;
    assign _5732 = _1468[4:0];
    assign _5734 = _5732 == _2979;
    assign _5729 = _1468[5:5];
    assign _5731 = _5729 == _1204;
    assign _5735 = _5731 & _5734;
    assign _5738 = _5735 & _5737;
    assign _5739 = _5738 ? _1398 : _2247;
    assign _5740 = _3994 ? _5739 : _2247;
    assign _235 = _5740;
    always @(posedge _347) begin
        if (_345)
            _2247 <= _1420;
        else
            _2247 <= _235;
    end
    assign _2251 = { _2247,
                     _2250 };
    assign _2252 = _2251[11:0];
    assign _2253 = { gnd,
                     _2252 };
    assign f_pkt_addr0 = _2253 + _2254;
    assign _2256 = f_pkt_addr0[12:12];
    assign _2257 = ~ _2256;
    assign _5748 = _283[0:0];
    assign _5749 = ~ _5748;
    assign _5744 = _1468[4:0];
    assign _5746 = _5744 == _2985;
    assign _5741 = _1468[5:5];
    assign _5743 = _5741 == _1204;
    assign _5747 = _5743 & _5746;
    assign _5750 = _5747 & _5749;
    assign _5751 = _5750 ? _1398 : _2241;
    assign _5752 = _3994 ? _5751 : _2241;
    assign _236 = _5752;
    always @(posedge _347) begin
        if (_345)
            _2241 <= _1420;
        else
            _2241 <= _236;
    end
    assign _2242 = { _2181,
                     _2241 };
    assign _2243 = _2242[11:0];
    assign _5760 = _2238 + _5595;
    assign _5757 = _2238 + _5595;
    assign _5755 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5758 = _5755 ? _5757 : _2238;
    assign _5761 = f_pkt_acc0 ? _5760 : _5758;
    assign _5763 = _5754 ? _1427 : _5761;
    assign _237 = _5763;
    always @(posedge _347) begin
        if (_345)
            _2238 <= _1427;
        else
            _2238 <= _237;
    end
    assign _2244 = _2238 < _2243;
    assign _2258 = _2244 & _2257;
    assign _2261 = _2258 & _2260;
    assign _2409 = ~ _2408;
    assign _2404 = ~ _2403;
    assign _2399 = _1953 | _1922;
    assign _5771 = _5754 ? _3787 : _2397;
    assign _5773 = _5769 ? _1204 : _5771;
    assign _238 = _5773;
    always @(posedge _347) begin
        if (_345)
            _2397 <= _1204;
        else
            _2397 <= _238;
    end
    assign _2393 = ~ _1926;
    assign _2394 = _2182 & _2393;
    assign _2398 = _2394 & _2397;
    assign _2400 = _2398 & _2399;
    assign _2405 = _2400 & _2404;
    assign _2410 = _2405 & _2409;
    assign f_pkt_tx_req0 = _2410 & _2261;
    assign _2416 = f_pkt_tx_req0 | _2413;
    assign _2417 = ~ _2416;
    assign _2418 = _2392 & _2417;
    assign f_pkt_g1 = _2418 & _2440;
    assign _5776 = f_pkt_g1 ? _1411 : _1412;
    assign _5778 = f_pkt_g0 ? _2507 : _5776;
    assign _239 = _5778;
    always @(posedge _347) begin
        if (_345)
            _1856 <= _2507;
        else
            _1856 <= _239;
    end
    assign _2232 = _1856 == _2507;
    assign _1852 = ~ _1851;
    assign f_rmw_go = _1840 & _1852;
    assign f_pkt_wr0 = f_rmw_go & _2232;
    assign _2230 = ~ f_pkt_wv0;
    assign _2234 = _2230 | f_pkt_wr0;
    assign _2225 = _2182 & _1926;
    assign f_pkt_push0 = _2224 & _2225;
    assign _2235 = f_pkt_push0 & _2234;
    assign f_pkt_acc0 = _2235 & _2261;
    assign _5782 = f_pkt_acc0 ? _3787 : _5780;
    assign _5784 = f_spec_we ? _1204 : _5782;
    assign _240 = _5784;
    always @(posedge _347) begin
        if (_345)
            f_pkt_wv0 <= _1204;
        else
            f_pkt_wv0 <= _240;
    end
    assign _2412 = _2182 & _1926;
    assign _2413 = _2412 & f_pkt_wv0;
    assign _5785 = f_pkt_g0 & _2413;
    assign _5787 = _5785 | _5786;
    assign _5789 = _5787 | _5788;
    assign _5791 = f_spec_we ? _1204 : _5789;
    assign _241 = _5791;
    always @(posedge _347) begin
        if (_345)
            _1840 <= _1204;
        else
            _1840 <= _241;
    end
    assign _2391 = ~ _1840;
    assign _1842 = f_beat < _3540;
    assign f_fetch_rd = f_in_fetch & _1842;
    assign _1844 = f_fetch_rd | f_sweeping;
    assign _1851 = _1844 | f_store_we;
    assign _2390 = ~ _1851;
    assign _2392 = _2390 & _2391;
    assign f_pkt_g0 = _2392 & _2414;
    assign _5792 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5794 = _5754 ? _1204 : _5792;
    assign _5796 = _5769 ? _1204 : _5794;
    assign _242 = _5796;
    always @(posedge _347) begin
        if (_345)
            _2408 <= _1204;
        else
            _2408 <= _242;
    end
    assign _5801 = _2408 ? _3787 : _2403;
    assign _5797 = ~ _1926;
    assign _5798 = _2182 & _5797;
    assign _5799 = _5798 & _3761;
    assign _5803 = _5799 ? _1204 : _5801;
    assign _5754 = _285 == _3522;
    assign _5805 = _5754 ? _1204 : _5803;
    assign _5767 = _285 == _3540;
    assign _5765 = _285 == _3528;
    assign _5768 = _5765 | _5767;
    assign _5769 = _5768 | _2502;
    assign _5807 = _5769 ? _1204 : _5805;
    assign _243 = _5807;
    always @(posedge _347) begin
        if (_345)
            _2403 <= _1204;
        else
            _2403 <= _243;
    end
    assign _5809 = _2403 | _5808;
    assign _244 = _5809;
    assign _2183 = ~ _1926;
    assign _5817 = _283[0:0];
    assign _5818 = ~ _5817;
    assign _5813 = _1468[4:0];
    assign _5815 = _5813 == _2991;
    assign _5810 = _1468[5:5];
    assign _5812 = _5810 == _1204;
    assign _5816 = _5812 & _5815;
    assign _5819 = _5816 & _5818;
    assign _5820 = _5819 ? _1398 : _2181;
    assign _5821 = _3994 ? _5820 : _2181;
    assign _245 = _5821;
    always @(posedge _347) begin
        if (_345)
            _2181 <= _1420;
        else
            _2181 <= _245;
    end
    assign _2182 = _2181[7:7];
    assign _2184 = _2182 & _2183;
    assign _1953 = g_mode_0 == _1411;
    assign _2185 = _1953 & _2184;
    assign _2186 = _2185 & _244;
    assign _2187 = _1922 | _2186;
    assign _2189 = _2187 & _2188;
    assign _2198 = _2189 & _2197;
    assign _3755 = _2198 & _3754;
    assign _3761 = _3755 & _3760;
    assign _3765 = _3761 & _3764;
    assign _3782 = _3765 | _3781;
    assign _3747 = _3743 == _1412;
    assign _3745 = _3743 == _1411;
    assign _3748 = _3745 | _3747;
    assign _5822 = f_act_en & _3748;
    assign _5823 = _5822 | _3782;
    assign _246 = _5823;
    assign _5825 = _246 & _5824;
    assign _5828 = _5825 ? _5827 : _4491;
    assign _247 = _5828;
    always @(posedge _347) begin
        if (_345)
            _4491 <= _2829;
        else
            _4491 <= _247;
    end
    always @* begin
        case (_4491)
        0:
            _4696 <= _4509;
        1:
            _4696 <= _4515;
        2:
            _4696 <= _4521;
        3:
            _4696 <= _4527;
        4:
            _4696 <= _4533;
        5:
            _4696 <= _4539;
        6:
            _4696 <= _4545;
        7:
            _4696 <= _4551;
        8:
            _4696 <= _4557;
        9:
            _4696 <= _4563;
        10:
            _4696 <= _4569;
        11:
            _4696 <= _4575;
        12:
            _4696 <= _4581;
        13:
            _4696 <= _4587;
        14:
            _4696 <= _4593;
        15:
            _4696 <= _4599;
        16:
            _4696 <= _4605;
        17:
            _4696 <= _4611;
        18:
            _4696 <= _4617;
        19:
            _4696 <= _4623;
        20:
            _4696 <= _4629;
        21:
            _4696 <= _4635;
        22:
            _4696 <= _4641;
        23:
            _4696 <= _4647;
        24:
            _4696 <= _4653;
        25:
            _4696 <= _4659;
        26:
            _4696 <= _4665;
        27:
            _4696 <= _4671;
        28:
            _4696 <= _4677;
        29:
            _4696 <= _4683;
        30:
            _4696 <= _4689;
        default:
            _4696 <= _4695;
        endcase
    end
    assign _4751 = ~ _1530;
    assign _4752 = _1789 & _4751;
    assign _4753 = _4752 ? _164 : _4696;
    assign _248 = _2429;
    assign _3774 = ~ _248;
    assign _3772 = ~ _1530;
    assign _3773 = _1789 & _3772;
    assign _3775 = _3773 ? _3774 : _720;
    assign _4755 = _3775 ? _1418 : _4753;
    assign _1916 = g_byte_0[7:1];
    assign _1917 = { _1914,
                     _1916 };
    assign _1896 = g_byte_0[6:0];
    assign _1915 = { _1896,
                     _1914 };
    assign _1918 = _1895 ? _1917 : _1915;
    assign _5833 = _1776 ? _1918 : _5832;
    assign _5834 = _1763 ? _5833 : _5832;
    assign _5835 = _1741 ? _5834 : _5832;
    assign _5836 = _3884 ? _5832 : _5835;
    assign _5829 = g_data_left_0 ? _4756 : g_byte_0;
    assign _5830 = _1740 ? g_byte_0 : _5829;
    assign _5831 = _1813 ? _5830 : g_byte_0;
    assign _5832 = _1805 ? _5831 : g_byte_0;
    assign _5837 = _1727 ? _5836 : _5832;
    assign _249 = _5837;
    always @(posedge _347) begin
        if (_345)
            g_byte_0 <= _1420;
        else
            g_byte_0 <= _249;
    end
    assign _4756 = _3770 ? _4755 : g_byte_0;
    assign _4757 = _4756[0:0];
    assign _4765 = { _4757,
                     _4758,
                     _4759,
                     _4760,
                     _4761,
                     _4762,
                     _4763,
                     _4764 };
    assign _1895 = _1529[5:5];
    assign _4766 = _1895 ? _4756 : _4765;
    assign _4767 = _4766[0:0];
    assign _5845 = g_bitpos_0 + _3522;
    assign _1772 = _1771[5:0];
    assign _1768 = g_cnt_0[5:0];
    assign _1773 = _1768 < _1772;
    assign _1774 = ~ _1773;
    assign _1764 = g_cnt_0[15:6];
    assign _1766 = _1764 == _1216;
    assign _1767 = ~ _1766;
    assign _1775 = _1767 | _1774;
    assign _1776 = _1763 & _1775;
    assign _5846 = _1776 ? _5845 : _5843;
    assign _5847 = _1763 ? _5846 : _5843;
    assign _5848 = _1741 ? _5847 : _5843;
    assign _5849 = _3884 ? _5843 : _5848;
    assign _5839 = g_bitpos_0 + _3522;
    assign _5840 = g_data_left_0 ? _5839 : g_bitpos_0;
    assign _5841 = _1740 ? g_bitpos_0 : _5840;
    assign _5842 = _1813 ? _5841 : g_bitpos_0;
    assign _5843 = _1805 ? _5842 : g_bitpos_0;
    assign _5850 = _1727 ? _5849 : _5843;
    assign _5852 = _3854 ? _1212 : _5850;
    assign _250 = _5852;
    always @(posedge _347) begin
        if (_345)
            g_bitpos_0 <= _1212;
        else
            g_bitpos_0 <= _250;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4775 <= _4767;
        1:
            _4775 <= _4768;
        2:
            _4775 <= _4769;
        3:
            _4775 <= _4770;
        4:
            _4775 <= _4771;
        5:
            _4775 <= _4772;
        6:
            _4775 <= _4773;
        default:
            _4775 <= _4774;
        endcase
    end
    assign _4273 = _1529[7:7];
    assign _5863 = _283[1:1];
    assign _5864 = ~ _5863;
    assign _5859 = _1468[4:0];
    assign _5861 = _5859 == _2901;
    assign _5856 = _1468[5:5];
    assign _5858 = _5856 == _3787;
    assign _5862 = _5858 & _5861;
    assign _5865 = _5862 & _5864;
    assign _5866 = _5865 ? _1398 : _5855;
    assign _5867 = _3994 ? _5866 : _5855;
    assign _251 = _5867;
    always @(posedge _347) begin
        if (_345)
            _5855 <= _1420;
        else
            _5855 <= _251;
    end
    assign _5878 = _283[1:1];
    assign _5879 = ~ _5878;
    assign _5874 = _1468[4:0];
    assign _5876 = _5874 == _2907;
    assign _5871 = _1468[5:5];
    assign _5873 = _5871 == _3787;
    assign _5877 = _5873 & _5876;
    assign _5880 = _5877 & _5879;
    assign _5881 = _5880 ? _1398 : _5870;
    assign _5882 = _3994 ? _5881 : _5870;
    assign _252 = _5882;
    always @(posedge _347) begin
        if (_345)
            _5870 <= _1420;
        else
            _5870 <= _252;
    end
    assign _5893 = _283[1:1];
    assign _5894 = ~ _5893;
    assign _5889 = _1468[4:0];
    assign _5891 = _5889 == _2913;
    assign _5886 = _1468[5:5];
    assign _5888 = _5886 == _3787;
    assign _5892 = _5888 & _5891;
    assign _5895 = _5892 & _5894;
    assign _5896 = _5895 ? _1398 : _5885;
    assign _5897 = _3994 ? _5896 : _5885;
    assign _253 = _5897;
    always @(posedge _347) begin
        if (_345)
            _5885 <= _1420;
        else
            _5885 <= _253;
    end
    assign _5908 = _283[1:1];
    assign _5909 = ~ _5908;
    assign _5904 = _1468[4:0];
    assign _5906 = _5904 == _2919;
    assign _5901 = _1468[5:5];
    assign _5903 = _5901 == _3787;
    assign _5907 = _5903 & _5906;
    assign _5910 = _5907 & _5909;
    assign _5911 = _5910 ? _1398 : _5900;
    assign _5912 = _3994 ? _5911 : _5900;
    assign _254 = _5912;
    always @(posedge _347) begin
        if (_345)
            _5900 <= _1420;
        else
            _5900 <= _254;
    end
    assign _6073 = { _5900,
                     _5885,
                     _5870,
                     _5855 };
    assign _6066 = g_crc_0[30:0];
    assign _6068 = { _6066,
                     _1204 };
    assign _6059 = g_crc_0[31:31];
    assign _6060 = _1914 ^ _6059;
    assign _6062 = _6060 ? _6039 : _1387;
    assign _6056 = g_crc_0[30:0];
    assign _6058 = { _6056,
                     _1204 };
    assign _6063 = _6058 ^ _6062;
    assign _5920 = _283[1:1];
    assign _5921 = ~ _5920;
    assign _5916 = _1468[4:0];
    assign _5918 = _5916 == _2961;
    assign _5913 = _1468[5:5];
    assign _5915 = _5913 == _3787;
    assign _5919 = _5915 & _5918;
    assign _5922 = _5919 & _5921;
    assign _5923 = _5922 ? _1398 : _4938;
    assign _5924 = _3994 ? _5923 : _4938;
    assign _255 = _5924;
    always @(posedge _347) begin
        if (_345)
            _4938 <= _1420;
        else
            _4938 <= _255;
    end
    assign _4939 = _4938[5:0];
    assign _6052 = g_cnt_0[5:0];
    assign _6053 = _6052 < _4939;
    assign _6054 = ~ _6053;
    assign _6047 = g_cnt_0[15:6];
    assign _6049 = _6047 == _1216;
    assign _6050 = ~ _6049;
    assign _5932 = _283[1:1];
    assign _5933 = ~ _5932;
    assign _5928 = _1468[4:0];
    assign _5930 = _5928 == _2871;
    assign _5925 = _1468[5:5];
    assign _5927 = _5925 == _3787;
    assign _5931 = _5927 & _5930;
    assign _5934 = _5931 & _5933;
    assign _5935 = _5934 ? _1398 : _1771;
    assign _5936 = _3994 ? _5935 : _1771;
    assign _256 = _5936;
    always @(posedge _347) begin
        if (_345)
            _1771 <= _1420;
        else
            _1771 <= _256;
    end
    assign _4179 = _1771[6:6];
    assign _6046 = ~ _4179;
    assign _6051 = _6046 | _6050;
    assign _6055 = _6051 | _6054;
    assign _6064 = _6055 ? _6063 : _6045;
    assign _1742 = _1727 & _1741;
    assign _1763 = _1742 & g_data_left_0;
    assign _6065 = _1763 ? _6064 : _6045;
    assign _5947 = _283[1:1];
    assign _5948 = ~ _5947;
    assign _5943 = _1468[4:0];
    assign _5945 = _5943 == _2865;
    assign _5940 = _1468[5:5];
    assign _5942 = _5940 == _3787;
    assign _5946 = _5942 & _5945;
    assign _5949 = _5946 & _5948;
    assign _5950 = _5949 ? _1398 : _5939;
    assign _5951 = _3994 ? _5950 : _5939;
    assign _257 = _5951;
    always @(posedge _347) begin
        if (_345)
            _5939 <= _1420;
        else
            _5939 <= _257;
    end
    assign _5966 = _5939[5:0];
    assign _5961 = g_left_0 - _4292;
    assign _5962 = _4268 ? _5961 : _5959;
    assign _5963 = _1741 ? _5962 : _5959;
    assign _5964 = _3884 ? _5959 : _5963;
    assign _5955 = g_left_0 - _4292;
    assign _5956 = g_data_left_0 ? g_left_0 : _5955;
    assign _5957 = _1740 ? g_left_0 : _5956;
    assign _5958 = _1813 ? _5957 : g_left_0;
    assign _5959 = _1805 ? _5958 : g_left_0;
    assign _5965 = _1727 ? _5964 : _5959;
    assign _5967 = _5953 ? _5966 : _5965;
    assign _5969 = _3854 ? _2751 : _5967;
    assign _258 = _5969;
    always @(posedge _347) begin
        if (_345)
            g_left_0 <= _2751;
        else
            g_left_0 <= _258;
    end
    assign _1811 = g_left_0 == _2751;
    assign _1812 = ~ _1811;
    assign _4266 = ~ g_data_left_0;
    assign _4265 = _1727 & _1741;
    assign _4267 = _4265 & _4266;
    assign _4268 = _4267 & _1812;
    assign _6069 = _4268 ? _6068 : _6065;
    assign _1741 = ~ _1740;
    assign _6070 = _1741 ? _6069 : _6045;
    assign _6071 = _3884 ? _6045 : _6070;
    assign _5980 = _283[1:1];
    assign _5981 = ~ _5980;
    assign _5976 = _1468[4:0];
    assign _5978 = _5976 == _2877;
    assign _5973 = _1468[5:5];
    assign _5975 = _5973 == _3787;
    assign _5979 = _5975 & _5978;
    assign _5982 = _5979 & _5981;
    assign _5983 = _5982 ? _1398 : _5972;
    assign _5984 = _3994 ? _5983 : _5972;
    assign _259 = _5984;
    always @(posedge _347) begin
        if (_345)
            _5972 <= _1420;
        else
            _5972 <= _259;
    end
    assign _5995 = _283[1:1];
    assign _5996 = ~ _5995;
    assign _5991 = _1468[4:0];
    assign _5993 = _5991 == _2883;
    assign _5988 = _1468[5:5];
    assign _5990 = _5988 == _3787;
    assign _5994 = _5990 & _5993;
    assign _5997 = _5994 & _5996;
    assign _5998 = _5997 ? _1398 : _5987;
    assign _5999 = _3994 ? _5998 : _5987;
    assign _260 = _5999;
    always @(posedge _347) begin
        if (_345)
            _5987 <= _1420;
        else
            _5987 <= _260;
    end
    assign _6010 = _283[1:1];
    assign _6011 = ~ _6010;
    assign _6006 = _1468[4:0];
    assign _6008 = _6006 == _2889;
    assign _6003 = _1468[5:5];
    assign _6005 = _6003 == _3787;
    assign _6009 = _6005 & _6008;
    assign _6012 = _6009 & _6011;
    assign _6013 = _6012 ? _1398 : _6002;
    assign _6014 = _3994 ? _6013 : _6002;
    assign _261 = _6014;
    always @(posedge _347) begin
        if (_345)
            _6002 <= _1420;
        else
            _6002 <= _261;
    end
    assign _6025 = _283[1:1];
    assign _6026 = ~ _6025;
    assign _6021 = _1468[4:0];
    assign _6023 = _6021 == _2895;
    assign _6018 = _1468[5:5];
    assign _6020 = _6018 == _3787;
    assign _6024 = _6020 & _6023;
    assign _6027 = _6024 & _6026;
    assign _6028 = _6027 ? _1398 : _6017;
    assign _6029 = _3994 ? _6028 : _6017;
    assign _262 = _6029;
    always @(posedge _347) begin
        if (_345)
            _6017 <= _1420;
        else
            _6017 <= _262;
    end
    assign _6039 = { _6017,
                     _6002,
                     _5987,
                     _5972 };
    assign _6036 = g_crc_0[31:31];
    assign _6037 = _4777 ^ _6036;
    assign _6040 = _6037 ? _6039 : _1387;
    assign _6033 = g_crc_0[30:0];
    assign _6035 = { _6033,
                     _1204 };
    assign _6041 = _6035 ^ _6040;
    assign _6030 = g_crc_0[30:0];
    assign _6032 = { _6030,
                     _1204 };
    assign _6042 = g_data_left_0 ? _6041 : _6032;
    assign _6043 = _1740 ? g_crc_0 : _6042;
    assign _6044 = _1813 ? _6043 : g_crc_0;
    assign _6045 = _1805 ? _6044 : g_crc_0;
    assign _6072 = _1727 ? _6071 : _6045;
    assign _6074 = _3854 ? _6073 : _6072;
    assign _6076 = _3623 ? _1387 : _6074;
    assign _263 = _6076;
    always @(posedge _347) begin
        if (_345)
            g_crc_0 <= _1387;
        else
            g_crc_0 <= _263;
    end
    assign _4272 = g_crc_0[31:31];
    assign _4274 = _4272 ^ _4273;
    assign _4776 = g_data_left_0 ? _4775 : _4274;
    assign _4777 = _1740 ? _3881 : _4776;
    assign _6077 = _1813 ? _4777 : g_last_0;
    assign _6078 = _1805 ? _6077 : g_last_0;
    assign _6080 = _1727 ? _6079 : _6078;
    assign _6082 = _3854 ? _3787 : _6080;
    assign _264 = _6082;
    always @(posedge _347) begin
        if (_345)
            g_last_0 <= vdd;
        else
            g_last_0 <= _264;
    end
    assign _3880 = ~ g_last_0;
    assign _3877 = _1731 == _1411;
    assign _3881 = _3877 ? _3880 : gnd;
    assign _6084 = _1558 == _1411;
    assign _6085 = _6084 ? _1548 : g_prev_0;
    assign _6086 = _1727 ? _6085 : g_prev_0;
    assign _6088 = _3854 ? _3787 : _6086;
    assign _265 = _6088;
    always @(posedge _347) begin
        if (_345)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _265;
    end
    assign _1913 = _1548 == g_prev_0;
    assign _6089 = _1654 ? _1548 : _1909;
    assign _6090 = _1727 ? _1909 : _6089;
    assign _266 = _6090;
    always @(posedge _347) begin
        if (_345)
            _1909 <= _1204;
        else
            _1909 <= _266;
    end
    assign _1905 = ~ _1654;
    assign _6092 = _1654 ? _3787 : _1903;
    assign _6094 = _1727 ? _1204 : _6092;
    assign _6096 = _3854 ? _1204 : _6094;
    assign _267 = _6096;
    always @(posedge _347) begin
        if (_345)
            _1903 <= _1204;
        else
            _1903 <= _267;
    end
    assign _1899 = ~ _1532;
    assign _1900 = _1560 & _1899;
    assign _1904 = _1900 & _1903;
    assign _1906 = _1904 & _1905;
    assign _1910 = _1906 ? _1909 : _1548;
    assign _1898 = _1558 == _1411;
    assign _1914 = _1898 ? _1913 : _1910;
    assign _3882 = _1914 == _3881;
    assign _3883 = ~ _3882;
    assign _3884 = _1740 & _3883;
    assign _6107 = _3884 ? _6102 : _6106;
    assign _6098 = g_cnt_0 + _6586;
    assign _6099 = g_data_left_0 ? _6098 : g_cnt_0;
    assign _6100 = _1740 ? g_cnt_0 : _6099;
    assign _6101 = _1813 ? _6100 : g_cnt_0;
    assign _6102 = _1805 ? _6101 : g_cnt_0;
    assign _6108 = _1727 ? _6107 : _6102;
    assign _6110 = _3854 ? _1311 : _6108;
    assign _268 = _6110;
    always @(posedge _347) begin
        if (_345)
            g_cnt_0 <= _1311;
        else
            g_cnt_0 <= _268;
    end
    assign g_data_left_0 = g_cnt_0 < _1761;
    assign _1806 = _1740 | g_data_left_0;
    assign _1813 = _1806 | _1812;
    assign _6127 = _1813 ? _6126 : g_run_0;
    assign _6128 = _1805 ? _6127 : g_run_0;
    assign _6146 = _1727 ? _6145 : _6128;
    assign _6148 = _3854 ? _1212 : _6146;
    assign _269 = _6148;
    always @(posedge _347) begin
        if (_345)
            g_run_0 <= _1212;
        else
            g_run_0 <= _269;
    end
    assign _1739 = g_run_0 == _1738;
    assign _6156 = _283[1:1];
    assign _6157 = ~ _6156;
    assign _6152 = _1468[4:0];
    assign _6154 = _6152 == _2859;
    assign _6149 = _1468[5:5];
    assign _6151 = _6149 == _3787;
    assign _6155 = _6151 & _6154;
    assign _6158 = _6155 & _6157;
    assign _6159 = _6158 ? _1398 : _1730;
    assign _6160 = _3994 ? _6159 : _1730;
    assign _270 = _6160;
    always @(posedge _347) begin
        if (_345)
            _1730 <= _1420;
        else
            _1730 <= _270;
    end
    assign _1731 = _1730[1:0];
    assign _1733 = _1731 == _2507;
    assign _1734 = ~ _1733;
    assign _1740 = _1734 & _1739;
    assign _3766 = ~ _1740;
    assign _3767 = _3766 & g_data_left_0;
    assign _3770 = _3767 & _3769;
    assign _1723 = ~ _1717;
    assign _1724 = _1720 & _1723;
    always @(posedge _347) begin
        if (_345)
            _1720 <= _1204;
        else
            _1720 <= _1717;
    end
    assign _1721 = ~ _1720;
    assign _1713 = _374[7:7];
    assign _1712 = _374[6:6];
    assign _1711 = _374[5:5];
    assign _1710 = _374[4:4];
    assign _1709 = _374[3:3];
    assign _1708 = _374[2:2];
    assign _1707 = _374[1:1];
    assign _1706 = _374[0:0];
    assign _1705 = _1535[2:0];
    always @* begin
        case (_1705)
        0:
            _1714 <= _1706;
        1:
            _1714 <= _1707;
        2:
            _1714 <= _1708;
        3:
            _1714 <= _1709;
        4:
            _1714 <= _1710;
        5:
            _1714 <= _1711;
        6:
            _1714 <= _1712;
        default:
            _1714 <= _1713;
        endcase
    end
    always @(posedge _347) begin
        if (_345)
            _1717 <= _1204;
        else
            _1717 <= _1714;
    end
    assign _1722 = _1717 & _1721;
    assign _1704 = _1529[2:2];
    assign _1725 = _1704 ? _1724 : _1722;
    assign _1801 = g_ph_0 == _1311;
    assign _1679 = _1654 & _1678;
    assign _1680 = _1679 & g_hoff_0;
    assign _1798 = ~ _1680;
    assign _1797 = ~ _1674;
    assign _1799 = _1797 & _1798;
    assign _1802 = _1799 & _1801;
    assign _1803 = _1563 ? vdd : _1802;
    assign _1804 = _1532 ? _1725 : _1803;
    assign _1795 = ~ _1530;
    assign _1794 = _1526 | _1793;
    assign _1796 = _1794 & _1795;
    assign _1805 = _1796 & _1804;
    assign _3771 = _1805 & _3770;
    assign _3777 = _3771 & _3776;
    assign _6161 = ~ _1530;
    assign _6162 = _1789 & _6161;
    assign _6163 = _6162 & _3777;
    assign _6167 = _6163 ? _1204 : _6165;
    assign _5692 = _285 == _3546;
    assign _6169 = _5692 ? _1204 : _6167;
    assign _5705 = _285 == _3540;
    assign _5703 = _285 == _3552;
    assign _5706 = _5703 | _5705;
    assign _5707 = _5706 | _2502;
    assign _6171 = _5707 ? _1204 : _6169;
    assign _271 = _6171;
    always @(posedge _347) begin
        if (_345)
            _2429 <= _1204;
        else
            _2429 <= _271;
    end
    assign _6173 = _2429 | _6172;
    assign _272 = _6173;
    assign _1790 = ~ _1530;
    assign _6181 = _283[1:1];
    assign _6182 = ~ _6181;
    assign _6177 = _1468[4:0];
    assign _6179 = _6177 == _2991;
    assign _6174 = _1468[5:5];
    assign _6176 = _6174 == _3787;
    assign _6180 = _6176 & _6179;
    assign _6183 = _6180 & _6182;
    assign _6184 = _6183 ? _1398 : _1788;
    assign _6185 = _3994 ? _6184 : _1788;
    assign _273 = _6185;
    always @(posedge _347) begin
        if (_345)
            _1788 <= _1420;
        else
            _1788 <= _273;
    end
    assign _1789 = _1788[7:7];
    assign _1791 = _1789 & _1790;
    assign _1792 = _1557 & _1791;
    assign _1793 = _1792 & _272;
    assign _4820 = _1557 & _1555;
    assign _4819 = _1526 | _762;
    assign _4821 = _4819 | _4820;
    assign _4822 = _4821 | _1793;
    assign _4824 = _4822 & _4823;
    assign _6196 = _4824 ? _6195 : g_ph_0;
    assign _6198 = _3854 ? _1311 : _6196;
    assign _274 = _6198;
    always @(posedge _347) begin
        if (_345)
            g_ph_0 <= _1311;
        else
            g_ph_0 <= _274;
    end
    assign _1675 = g_ph_0 < _1660;
    assign _1605 = _1597[7:7];
    assign _1604 = _1597[6:6];
    assign _1603 = _1597[5:5];
    assign _1602 = _1597[4:4];
    assign _1601 = _1597[3:3];
    assign _1600 = _1597[2:2];
    assign _1599 = _1597[1:1];
    assign _276 = pins_hn;
    always @(posedge _347) begin
        if (_345)
            _1597 <= _1420;
        else
            _1597 <= _276;
    end
    assign _1598 = _1597[0:0];
    always @* begin
        case (_1536)
        0:
            _1606 <= _1598;
        1:
            _1606 <= _1599;
        2:
            _1606 <= _1600;
        3:
            _1606 <= _1601;
        4:
            _1606 <= _1602;
        5:
            _1606 <= _1603;
        6:
            _1606 <= _1604;
        default:
            _1606 <= _1605;
        endcase
    end
    always @(posedge _347) begin
        if (_345)
            _1609 <= _1204;
        else
            _1609 <= _1606;
    end
    assign _1610 = _1609 == _1548;
    assign _1629 = ~ g_hoff_0;
    assign _1630 = _1629 & _1610;
    assign _1678 = _1630 ? _1677 : _1675;
    assign _1669 = _1634[17:0];
    assign _1667 = _1634[18:18];
    assign _1668 = ~ _1667;
    assign _1670 = { _1668,
                     _1669 };
    assign _1665 = _1662[17:0];
    assign _1656 = _1575[15:1];
    assign _1657 = { _1204,
                     _1656 };
    always @(posedge _347) begin
        if (_345)
            _1660 <= _1311;
        else
            _1660 <= _1657;
    end
    assign _1662 = { gnd,
                     _1660,
                     _1411 };
    assign _1663 = _1662[18:18];
    assign _1664 = ~ _1663;
    assign _1666 = { _1664,
                     _1665 };
    assign _1671 = _1666 < _1670;
    assign _6199 = _1671 | _1678;
    assign _6200 = _1654 & _6199;
    assign _6205 = _6200 ? _6204 : _6203;
    assign _6207 = _3854 ? _1204 : _6205;
    assign _277 = _6207;
    always @(posedge _347) begin
        if (_345)
            g_hoff_0 <= _1204;
        else
            g_hoff_0 <= _277;
    end
    assign _1612 = g_hoff_0 & _1611;
    assign _1628 = _1612 ? _1627 : _1626;
    assign _1634 = { _1628,
                     _1633,
                     vdd };
    assign _1635 = _1634[18:18];
    assign _1636 = ~ _1635;
    assign _1638 = { _1636,
                     _1637 };
    assign _1590 = _1587[17:0];
    assign _1583 = { _1212,
                     _1575 };
    assign _6215 = _283[1:1];
    assign _6216 = ~ _6215;
    assign _6211 = _1468[4:0];
    assign _6213 = _6211 == _2829;
    assign _6208 = _1468[5:5];
    assign _6210 = _6208 == _3787;
    assign _6214 = _6210 & _6213;
    assign _6217 = _6214 & _6216;
    assign _6218 = _6217 ? _1398 : _1574;
    assign _6219 = _3994 ? _6218 : _1574;
    assign _278 = _6219;
    always @(posedge _347) begin
        if (_345)
            _1574 <= _1420;
        else
            _1574 <= _278;
    end
    assign _6227 = _283[1:1];
    assign _6228 = ~ _6227;
    assign _6223 = _1468[4:0];
    assign _6225 = _6223 == _2835;
    assign _6220 = _1468[5:5];
    assign _6222 = _6220 == _3787;
    assign _6226 = _6222 & _6225;
    assign _6229 = _6226 & _6228;
    assign _6230 = _6229 ? _1398 : _1571;
    assign _6231 = _3994 ? _6230 : _1571;
    assign _279 = _6231;
    always @(posedge _347) begin
        if (_345)
            _1571 <= _1420;
        else
            _1571 <= _279;
    end
    assign _1575 = { _1571,
                     _1574 };
    assign _1576 = _1575[15:1];
    assign _1577 = { _1204,
                     _1576 };
    assign _1578 = { _1212,
                     _1577 };
    assign _1579 = _1578[16:0];
    assign _1581 = { _1579,
                     _2507 };
    assign _1584 = _1581 - _1583;
    always @(posedge _347) begin
        if (_345)
            _1587 <= _1646;
        else
            _1587 <= _1584;
    end
    assign _1588 = _1587[18:18];
    assign _1589 = ~ _1588;
    assign _1591 = { _1589,
                     _1590 };
    assign _1639 = _1591 < _1638;
    assign _1653 = _1639 & _1652;
    assign _762 = g_mode == _1470;
    assign _1565 = _1526 | _762;
    assign _1564 = _1555 & _1560;
    assign _1566 = _1564 & _1565;
    assign _1654 = _1566 & _1653;
    assign _1672 = _1654 & _1671;
    assign _1674 = _1672 & _1673;
    assign _1700 = _1674 ? _1699 : _1698;
    assign _1558 = _1529[4:3];
    assign _1560 = _1558 == _1412;
    assign _1561 = ~ _1560;
    assign _1562 = _1557 | _1561;
    assign _1554 = ~ _1532;
    always @(posedge _347) begin
        if (_345)
            _1551 <= _1204;
        else
            _1551 <= _1548;
    end
    assign _1544 = _374[7:7];
    assign _1543 = _374[6:6];
    assign _1542 = _374[5:5];
    assign _1541 = _374[4:4];
    assign _1540 = _374[3:3];
    assign _1539 = _374[2:2];
    assign _1538 = _374[1:1];
    assign _1537 = _374[0:0];
    assign _6239 = _283[1:1];
    assign _6240 = ~ _6239;
    assign _6235 = _1468[4:0];
    assign _6237 = _6235 == _2853;
    assign _6232 = _1468[5:5];
    assign _6234 = _6232 == _3787;
    assign _6238 = _6234 & _6237;
    assign _6241 = _6238 & _6240;
    assign _6242 = _6241 ? _1398 : _1535;
    assign _6243 = _3994 ? _6242 : _1535;
    assign _280 = _6243;
    always @(posedge _347) begin
        if (_345)
            _1535 <= _1420;
        else
            _1535 <= _280;
    end
    assign _1536 = _1535[5:3];
    always @* begin
        case (_1536)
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
    always @(posedge _347) begin
        if (_345)
            _1548 <= _1204;
        else
            _1548 <= _1545;
    end
    assign _1552 = _1548 ^ _1551;
    assign _1553 = _1530 & _1552;
    assign _1555 = _1553 & _1554;
    assign _1563 = _1555 & _1562;
    assign _1703 = _1563 ? _1702 : _1700;
    assign _1532 = _1529[1:1];
    assign _1726 = _1532 ? _1725 : _1703;
    assign _6251 = _283[1:1];
    assign _6252 = ~ _6251;
    assign _6247 = _1468[4:0];
    assign _6249 = _6247 == _2847;
    assign _6244 = _1468[5:5];
    assign _6246 = _6244 == _3787;
    assign _6250 = _6246 & _6249;
    assign _6253 = _6250 & _6252;
    assign _6254 = _6253 ? _1398 : _1529;
    assign _6255 = _3994 ? _6254 : _1529;
    assign _281 = _6255;
    always @(posedge _347) begin
        if (_345)
            _1529 <= _1420;
        else
            _1529 <= _281;
    end
    assign _1530 = _1529[0:0];
    assign _1526 = g_mode == _1412;
    assign _1531 = _1526 & _1530;
    assign _1727 = _1531 & _1726;
    assign _6317 = _1727 ? _6316 : _6265;
    assign _1784 = _285 == _3552;
    assign _6319 = _1784 ? _2507 : _6317;
    assign _5953 = _285 == _3558;
    assign _6326 = _5953 ? _6325 : _6319;
    assign _3854 = _285 == _3546;
    assign _6333 = _3854 ? _6332 : _6326;
    assign _3622 = _285 == _3540;
    assign _3623 = _3622 | _2502;
    assign _6335 = _3623 ? _2507 : _6333;
    assign _282 = _6335;
    always @(posedge _347) begin
        if (_345)
            g_mode <= _2507;
        else
            g_mode <= _282;
    end
    assign _1557 = g_mode == _1411;
    assign _2425 = _1557 | _1526;
    assign _6336 = { _2425,
                     _2399 };
    assign _283 = _6336;
    assign _6344 = _283[0:0];
    assign _6345 = ~ _6344;
    assign _6340 = _1468[4:0];
    assign _6342 = _6340 == _2847;
    assign _6337 = _1468[5:5];
    assign _6339 = _6337 == _1204;
    assign _6343 = _6339 & _6342;
    assign _6346 = _6343 & _6345;
    assign _6347 = _6346 ? _1398 : _1925;
    assign _3993 = _1382 == _3552;
    assign _3994 = _1381 & _3993;
    assign _6348 = _3994 ? _6347 : _1925;
    assign _284 = _6348;
    always @(posedge _347) begin
        if (_345)
            _1925 <= _1420;
        else
            _1925 <= _284;
    end
    assign _1926 = _1925[0:0];
    assign _3816 = ~ _1926;
    assign _3817 = _1922 & _3816;
    assign _3819 = _3817 & _3818;
    assign _3821 = _3819 & _3820;
    assign _3825 = _3821 & _3824;
    assign _3826 = _3825 & _2119;
    assign _3829 = _3826 & _3828;
    assign _6362 = _3829 ? _2507 : _6360;
    assign _6414 = _2120 ? _6413 : _6362;
    assign _2177 = _285 == _3528;
    assign _6416 = _2177 ? _2507 : _6414;
    assign _5242 = _285 == _3534;
    assign _6423 = _5242 ? _6422 : _6416;
    assign _3815 = _285 == _3522;
    assign _6430 = _3815 ? _6429 : _6423;
    assign _2543 = _849[90:88];
    assign _2542 = _843[90:88];
    assign _2541 = _837[90:88];
    assign _2540 = _370[90:88];
    always @* begin
        case (f_winner)
        0:
            _2544 <= _2540;
        1:
            _2544 <= _2541;
        2:
            _2544 <= _2542;
        default:
            _2544 <= _2543;
        endcase
    end
    assign _2536 = _849[87:87];
    assign _2535 = _843[87:87];
    assign _2534 = _837[87:87];
    assign _2533 = _370[87:87];
    always @* begin
        case (f_winner)
        0:
            _2537 <= _2533;
        1:
            _2537 <= _2534;
        2:
            _2537 <= _2535;
        default:
            _2537 <= _2536;
        endcase
    end
    assign _6349 = ~ _2537;
    assign _6350 = _1328 & _6349;
    assign _6352 = _6350 ? _2544 : _1212;
    assign _285 = _6352;
    assign _3580 = _285 == _3540;
    assign _3581 = _3580 | _2502;
    assign _6432 = _3581 ? _2507 : _6430;
    assign _286 = _6432;
    always @(posedge _347) begin
        if (_345)
            g_mode_0 <= _2507;
        else
            g_mode_0 <= _286;
    end
    assign _1922 = g_mode_0 == _1412;
    assign _1927 = _1922 & _1926;
    assign _2120 = _1927 & _2119;
    assign _2135 = _2120 & _2134;
    assign _2156 = _2135 & g_data_left;
    assign _2169 = _2156 & _2168;
    assign _2175 = _2169 & _2174;
    assign _2224 = _2175 | _2223;
    assign _3573 = _2224 & _3572;
    assign _4464 = _3573 | _3616;
    assign _6435 = _1398[5:0];
    assign _6434 = _3711 == _2377;
    assign _6436 = _6434 ? _6435 : _1331;
    assign _6437 = _3709 ? _6436 : _1331;
    assign _287 = _6437;
    always @(posedge _347) begin
        if (_345)
            _1331 <= _2751;
        else
            _1331 <= _287;
    end
    assign _3574 = _1331[3:3];
    assign _4465 = _3574 & _4464;
    assign _288 = _4465;
    assign _4500 = _288 | _4499;
    assign _4502 = _4500 & _4501;
    assign _6438 = _4502 ^ _5825;
    assign _6444 = _6438 ? _6443 : _289;
    always @(posedge _347) begin
        if (_345)
            _6447 <= _2751;
        else
            _6447 <= _6444;
    end
    assign _289 = _6447;
    assign _720 = _289 == _2751;
    assign _6449 = _720 ? _1418 : _4696;
    assign _3742 = _461[28:27];
    assign _3740 = _849[95:94];
    assign _3739 = _843[95:94];
    assign _3738 = _837[95:94];
    assign _3737 = _370[95:94];
    always @* begin
        case (f_winner)
        0:
            _3741 <= _3737;
        1:
            _3741 <= _3738;
        2:
            _3741 <= _3739;
        default:
            _3741 <= _3740;
        endcase
    end
    assign _3743 = f_entry_now ? _3742 : _3741;
    always @* begin
        case (_3743)
        0:
            _6461 <= _713;
        1:
            _6461 <= _6449;
        2:
            _6461 <= _6458;
        default:
            _6461 <= _6460;
        endcase
    end
    assign _6462 = f_act_en ? _6461 : _713;
    assign _290 = _6462;
    always @(posedge _347) begin
        if (_345)
            _713 <= _1420;
        else
            _713 <= _290;
    end
    assign _714 = _713[0:0];
    assign _6473 = 8'b00001000;
    assign _6472 = 8'b00000111;
    assign _6471 = _708 - _3602;
    assign _6468 = _461[30:29];
    assign _849 = _369[511:400];
    assign _6466 = _849[99:98];
    assign _843 = _369[399:288];
    assign _6465 = _843[99:98];
    assign _6464 = _837[99:98];
    assign _6463 = _370[99:98];
    always @* begin
        case (f_winner)
        0:
            _6467 <= _6463;
        1:
            _6467 <= _6464;
        2:
            _6467 <= _6465;
        default:
            _6467 <= _6466;
        endcase
    end
    assign _6469 = f_entry_now ? _6468 : _6467;
    always @* begin
        case (_6469)
        0:
            _6474 <= _708;
        1:
            _6474 <= _6471;
        2:
            _6474 <= _6472;
        default:
            _6474 <= _6473;
        endcase
    end
    assign _6475 = f_act_en ? _6474 : _708;
    assign _291 = _6475;
    always @(posedge _347) begin
        if (_345)
            _708 <= _1420;
        else
            _708 <= _291;
    end
    assign _710 = _708 == _1420;
    assign _954 = _837[61:58];
    always @* begin
        case (_954)
        0:
            _955 <= vdd;
        1:
            _955 <= _710;
        2:
            _955 <= _714;
        3:
            _955 <= _718;
        4:
            _955 <= _720;
        5:
            _955 <= _722;
        6:
            _955 <= f_flag6;
        7:
            _955 <= _743;
        8:
            _955 <= _748;
        9:
            _955 <= _751;
        10:
            _955 <= _754;
        11:
            _955 <= _757;
        12:
            _955 <= _762;
        13:
            _955 <= _765;
        14:
            _955 <= _768;
        default:
            _955 <= _771;
        endcase
    end
    assign _957 = _955 ^ _956;
    assign _949 = _837[57:42];
    assign _951 = _949 == _1201;
    assign _940 = _886[57:42];
    assign _941 = { gnd,
                    _940 };
    assign _942 = _941 + _929;
    always @(posedge _347) begin
        if (_345)
            _945 <= _1271;
        else
            _945 <= _942;
    end
    assign _946 = _945 < _885;
    assign _947 = ~ _946;
    assign _936 = _837[41:26];
    assign _938 = _936 == _1311;
    assign _929 = { _1255,
                    _928 };
    assign _887 = _886[41:26];
    assign _888 = { gnd,
                    _887 };
    assign _930 = _888 + _929;
    always @(posedge _347) begin
        if (_345)
            _933 <= _1271;
        else
            _933 <= _930;
    end
    assign _885 = { gnd,
                    _882 };
    assign _934 = _885 < _933;
    assign _935 = ~ _934;
    assign _939 = _935 | _938;
    assign _948 = _939 & _947;
    assign _6496 = { _1219,
                     _6495 };
    assign _6490 = _411 + _6586;
    assign _6486 = _411 == _1201;
    assign _6487 = ~ _6486;
    assign _6488 = f_tick & _6487;
    assign _6491 = _6488 ? _6490 : _411;
    assign _6483 = f_a_rst[2:2];
    assign _6484 = f_act_en & _6483;
    assign _6497 = _6484 ? _6496 : _6491;
    assign _6499 = _2499 ? _1311 : _6497;
    assign _292 = _6499;
    always @(posedge _347) begin
        if (_345)
            _411 <= _1311;
        else
            _411 <= _292;
    end
    assign _1180 = _1150[0:0];
    assign _1182 = _1180 ? _672 : _1212;
    assign _1177 = _1150[1:1];
    assign _1179 = _1177 ? _646 : _1212;
    assign _1183 = _1179 < _1182;
    assign _1184 = _1183 ? _1182 : _1179;
    assign _1172 = _1150[2:2];
    assign _1174 = _1172 ? _618 : _1212;
    assign _1169 = _1150[3:3];
    assign _1171 = _1169 ? _592 : _1212;
    assign _1175 = _1171 < _1174;
    assign _1176 = _1175 ? _1174 : _1171;
    assign _1185 = _1176 < _1184;
    assign _1186 = _1185 ? _1184 : _1176;
    assign _1162 = _1150[4:4];
    assign _1164 = _1162 ? _562 : _1212;
    assign _1159 = _1150[5:5];
    assign _1161 = _1159 ? _536 : _1212;
    assign _1165 = _1161 < _1164;
    assign _1166 = _1165 ? _1164 : _1161;
    assign _1154 = _1150[6:6];
    assign _1156 = _1154 ? _508 : _1212;
    assign _1149 = _438[511:400];
    assign _1150 = _1149[23:16];
    assign _1151 = _1150[7:7];
    assign _1153 = _1151 ? _482 : _1212;
    assign _1157 = _1153 < _1156;
    assign _1158 = _1157 ? _1156 : _1153;
    assign _1167 = _1158 < _1166;
    assign _1168 = _1167 ? _1166 : _1158;
    assign _1187 = _1168 < _1186;
    assign _1188 = _1187 ? _1186 : _1168;
    always @(posedge _347) begin
        if (_345)
            _1191 <= _1212;
        else
            _1191 <= _1188;
    end
    assign _1058 = _1028[0:0];
    assign _1060 = _1058 ? _672 : _1212;
    assign _1055 = _1028[1:1];
    assign _1057 = _1055 ? _646 : _1212;
    assign _1061 = _1057 < _1060;
    assign _1062 = _1061 ? _1060 : _1057;
    assign _1050 = _1028[2:2];
    assign _1052 = _1050 ? _618 : _1212;
    assign _1047 = _1028[3:3];
    assign _1049 = _1047 ? _592 : _1212;
    assign _1053 = _1049 < _1052;
    assign _1054 = _1053 ? _1052 : _1049;
    assign _1063 = _1054 < _1062;
    assign _1064 = _1063 ? _1062 : _1054;
    assign _1040 = _1028[4:4];
    assign _1042 = _1040 ? _562 : _1212;
    assign _1037 = _1028[5:5];
    assign _1039 = _1037 ? _536 : _1212;
    assign _1043 = _1039 < _1042;
    assign _1044 = _1043 ? _1042 : _1039;
    assign _1032 = _1028[6:6];
    assign _1034 = _1032 ? _508 : _1212;
    assign _1024 = _438[399:288];
    assign _1028 = _1024[23:16];
    assign _1029 = _1028[7:7];
    assign _1031 = _1029 ? _482 : _1212;
    assign _1035 = _1031 < _1034;
    assign _1036 = _1035 ? _1034 : _1031;
    assign _1045 = _1036 < _1044;
    assign _1046 = _1045 ? _1044 : _1036;
    assign _1065 = _1046 < _1064;
    assign _1066 = _1065 ? _1064 : _1046;
    always @(posedge _347) begin
        if (_345)
            _1105 <= _1212;
        else
            _1105 <= _1066;
    end
    assign _920 = _890[0:0];
    assign _922 = _920 ? _672 : _1212;
    assign _917 = _890[1:1];
    assign _919 = _917 ? _646 : _1212;
    assign _923 = _919 < _922;
    assign _924 = _923 ? _922 : _919;
    assign _912 = _890[2:2];
    assign _914 = _912 ? _618 : _1212;
    assign _909 = _890[3:3];
    assign _911 = _909 ? _592 : _1212;
    assign _915 = _911 < _914;
    assign _916 = _915 ? _914 : _911;
    assign _925 = _916 < _924;
    assign _926 = _925 ? _924 : _916;
    assign _902 = _890[4:4];
    assign _904 = _902 ? _562 : _1212;
    assign _899 = _890[5:5];
    assign _901 = _899 ? _536 : _1212;
    assign _905 = _901 < _904;
    assign _906 = _905 ? _904 : _901;
    assign _894 = _890[6:6];
    assign _896 = _894 ? _508 : _1212;
    assign _886 = _438[287:176];
    assign _890 = _886[23:16];
    assign _891 = _890[7:7];
    assign _893 = _891 ? _482 : _1212;
    assign _897 = _893 < _896;
    assign _898 = _897 ? _896 : _893;
    assign _907 = _898 < _906;
    assign _908 = _907 ? _906 : _898;
    assign _927 = _908 < _926;
    assign _928 = _927 ? _926 : _908;
    always @(posedge _347) begin
        if (_345)
            _967 <= _1212;
        else
            _967 <= _928;
    end
    assign _670 = { _2507,
                    f_tick };
    assign _667 = f_tage0 + _3522;
    assign _6501 = _354 == _1412;
    assign _6503 = _6501 ? _1212 : f_tage0;
    assign _6500 = _354 == _1411;
    assign _6504 = _6500 ? _671 : _6503;
    assign _293 = _6504;
    always @(posedge _347) begin
        if (_345)
            f_tage0 <= _1212;
        else
            f_tage0 <= _293;
    end
    assign _662 = f_tage0 == _3558;
    assign _663 = ~ _662;
    assign _657 = f_changed[0:0];
    assign _664 = _657 & _663;
    assign _665 = _664 & f_tick;
    assign _668 = _665 ? _667 : f_tage0;
    assign _654 = f_changed[0:0];
    assign _655 = ~ _654;
    assign _653 = f_chg_now[0:0];
    assign _656 = _653 & _655;
    assign _671 = _656 ? _670 : _668;
    assign _650 = f_changed_all[0:0];
    assign _651 = f_in_fetch & _650;
    assign _672 = _651 ? _671 : _1212;
    assign _648 = _443[0:0];
    assign _673 = _648 ? _672 : _1212;
    assign _644 = { _2507,
                    f_tick };
    assign _641 = f_tage1 + _3522;
    assign _6506 = _354 == _1412;
    assign _6508 = _6506 ? _1212 : f_tage1;
    assign _6505 = _354 == _1411;
    assign _6509 = _6505 ? _645 : _6508;
    assign _294 = _6509;
    always @(posedge _347) begin
        if (_345)
            f_tage1 <= _1212;
        else
            f_tage1 <= _294;
    end
    assign _636 = f_tage1 == _3558;
    assign _637 = ~ _636;
    assign _631 = f_changed[1:1];
    assign _638 = _631 & _637;
    assign _639 = _638 & f_tick;
    assign _642 = _639 ? _641 : f_tage1;
    assign _628 = f_changed[1:1];
    assign _629 = ~ _628;
    assign _627 = f_chg_now[1:1];
    assign _630 = _627 & _629;
    assign _645 = _630 ? _644 : _642;
    assign _624 = f_changed_all[1:1];
    assign _625 = f_in_fetch & _624;
    assign _646 = _625 ? _645 : _1212;
    assign _622 = _443[1:1];
    assign _647 = _622 ? _646 : _1212;
    assign _674 = _647 < _673;
    assign _675 = _674 ? _673 : _647;
    assign _616 = { _2507,
                    f_tick };
    assign _613 = f_tage2 + _3522;
    assign _6511 = _354 == _1412;
    assign _6513 = _6511 ? _1212 : f_tage2;
    assign _6510 = _354 == _1411;
    assign _6514 = _6510 ? _617 : _6513;
    assign _295 = _6514;
    always @(posedge _347) begin
        if (_345)
            f_tage2 <= _1212;
        else
            f_tage2 <= _295;
    end
    assign _608 = f_tage2 == _3558;
    assign _609 = ~ _608;
    assign _603 = f_changed[2:2];
    assign _610 = _603 & _609;
    assign _611 = _610 & f_tick;
    assign _614 = _611 ? _613 : f_tage2;
    assign _600 = f_changed[2:2];
    assign _601 = ~ _600;
    assign _599 = f_chg_now[2:2];
    assign _602 = _599 & _601;
    assign _617 = _602 ? _616 : _614;
    assign _596 = f_changed_all[2:2];
    assign _597 = f_in_fetch & _596;
    assign _618 = _597 ? _617 : _1212;
    assign _594 = _443[2:2];
    assign _619 = _594 ? _618 : _1212;
    assign _590 = { _2507,
                    f_tick };
    assign _587 = f_tage3 + _3522;
    assign _6516 = _354 == _1412;
    assign _6518 = _6516 ? _1212 : f_tage3;
    assign _6515 = _354 == _1411;
    assign _6519 = _6515 ? _591 : _6518;
    assign _296 = _6519;
    always @(posedge _347) begin
        if (_345)
            f_tage3 <= _1212;
        else
            f_tage3 <= _296;
    end
    assign _582 = f_tage3 == _3558;
    assign _583 = ~ _582;
    assign _577 = f_changed[3:3];
    assign _584 = _577 & _583;
    assign _585 = _584 & f_tick;
    assign _588 = _585 ? _587 : f_tage3;
    assign _574 = f_changed[3:3];
    assign _575 = ~ _574;
    assign _573 = f_chg_now[3:3];
    assign _576 = _573 & _575;
    assign _591 = _576 ? _590 : _588;
    assign _570 = f_changed_all[3:3];
    assign _571 = f_in_fetch & _570;
    assign _592 = _571 ? _591 : _1212;
    assign _568 = _443[3:3];
    assign _593 = _568 ? _592 : _1212;
    assign _620 = _593 < _619;
    assign _621 = _620 ? _619 : _593;
    assign _676 = _621 < _675;
    assign _677 = _676 ? _675 : _621;
    assign _560 = { _2507,
                    f_tick };
    assign _557 = f_tage4 + _3522;
    assign _6521 = _354 == _1412;
    assign _6523 = _6521 ? _1212 : f_tage4;
    assign _6520 = _354 == _1411;
    assign _6524 = _6520 ? _561 : _6523;
    assign _297 = _6524;
    always @(posedge _347) begin
        if (_345)
            f_tage4 <= _1212;
        else
            f_tage4 <= _297;
    end
    assign _552 = f_tage4 == _3558;
    assign _553 = ~ _552;
    assign _547 = f_changed[4:4];
    assign _554 = _547 & _553;
    assign _555 = _554 & f_tick;
    assign _558 = _555 ? _557 : f_tage4;
    assign _544 = f_changed[4:4];
    assign _545 = ~ _544;
    assign _543 = f_chg_now[4:4];
    assign _546 = _543 & _545;
    assign _561 = _546 ? _560 : _558;
    assign _540 = f_changed_all[4:4];
    assign _541 = f_in_fetch & _540;
    assign _562 = _541 ? _561 : _1212;
    assign _538 = _443[4:4];
    assign _563 = _538 ? _562 : _1212;
    assign _534 = { _2507,
                    f_tick };
    assign _531 = f_tage5 + _3522;
    assign _6526 = _354 == _1412;
    assign _6528 = _6526 ? _1212 : f_tage5;
    assign _6525 = _354 == _1411;
    assign _6529 = _6525 ? _535 : _6528;
    assign _298 = _6529;
    always @(posedge _347) begin
        if (_345)
            f_tage5 <= _1212;
        else
            f_tage5 <= _298;
    end
    assign _526 = f_tage5 == _3558;
    assign _527 = ~ _526;
    assign _521 = f_changed[5:5];
    assign _528 = _521 & _527;
    assign _529 = _528 & f_tick;
    assign _532 = _529 ? _531 : f_tage5;
    assign _518 = f_changed[5:5];
    assign _519 = ~ _518;
    assign _517 = f_chg_now[5:5];
    assign _520 = _517 & _519;
    assign _535 = _520 ? _534 : _532;
    assign _514 = f_changed_all[5:5];
    assign _515 = f_in_fetch & _514;
    assign _536 = _515 ? _535 : _1212;
    assign _512 = _443[5:5];
    assign _537 = _512 ? _536 : _1212;
    assign _564 = _537 < _563;
    assign _565 = _564 ? _563 : _537;
    assign _506 = { _2507,
                    f_tick };
    assign _503 = f_tage6 + _3522;
    assign _6531 = _354 == _1412;
    assign _6533 = _6531 ? _1212 : f_tage6;
    assign _6530 = _354 == _1411;
    assign _6534 = _6530 ? _507 : _6533;
    assign _299 = _6534;
    always @(posedge _347) begin
        if (_345)
            f_tage6 <= _1212;
        else
            f_tage6 <= _299;
    end
    assign _498 = f_tage6 == _3558;
    assign _499 = ~ _498;
    assign _493 = f_changed[6:6];
    assign _500 = _493 & _499;
    assign _501 = _500 & f_tick;
    assign _504 = _501 ? _503 : f_tage6;
    assign _490 = f_changed[6:6];
    assign _491 = ~ _490;
    assign _489 = f_chg_now[6:6];
    assign _492 = _489 & _491;
    assign _507 = _492 ? _506 : _504;
    assign _486 = f_changed_all[6:6];
    assign _487 = f_in_fetch & _486;
    assign _508 = _487 ? _507 : _1212;
    assign _484 = _443[6:6];
    assign _509 = _484 ? _508 : _1212;
    assign _480 = { _2507,
                    f_tick };
    assign _477 = f_tage7 + _3522;
    assign _6536 = _354 == _1412;
    assign _6538 = _6536 ? _1212 : f_tage7;
    assign _6535 = _354 == _1411;
    assign _6539 = _6535 ? _481 : _6538;
    assign _300 = _6539;
    always @(posedge _347) begin
        if (_345)
            f_tage7 <= _1212;
        else
            f_tage7 <= _300;
    end
    assign _458 = f_tage7 == _3558;
    assign _459 = ~ _458;
    assign _453 = f_changed[7:7];
    assign _460 = _453 & _459;
    assign _475 = _460 & f_tick;
    assign _478 = _475 ? _477 : f_tage7;
    assign _450 = f_changed[7:7];
    assign _451 = ~ _450;
    assign _449 = f_chg_now[7:7];
    assign _452 = _449 & _451;
    assign _481 = _452 ? _480 : _478;
    assign _446 = f_changed_all[7:7];
    assign _447 = f_in_fetch & _446;
    assign _482 = _447 ? _481 : _1212;
    assign _6542 = f_beat == _3522;
    assign _6543 = _6542 ? _320 : _368;
    assign _6540 = _354 == _1411;
    assign _6544 = _6540 ? _6543 : _368;
    assign _301 = _6544;
    always @(posedge _347) begin
        if (_345)
            _368 <= _1486;
        else
            _368 <= _301;
    end
    assign _435 = f_beat == _3522;
    assign _436 = f_in_fetch & _435;
    assign _437 = _436 ? _320 : _368;
    assign _6547 = f_beat == _3528;
    assign _6548 = _6547 ? _320 : _365;
    assign _6545 = _354 == _1411;
    assign _6549 = _6545 ? _6548 : _365;
    assign _302 = _6549;
    always @(posedge _347) begin
        if (_345)
            _365 <= _1486;
        else
            _365 <= _302;
    end
    assign _431 = f_beat == _3528;
    assign _432 = f_in_fetch & _431;
    assign _433 = _432 ? _320 : _365;
    assign _6552 = f_beat == _3534;
    assign _6553 = _6552 ? _320 : _362;
    assign _6550 = _354 == _1411;
    assign _6554 = _6550 ? _6553 : _362;
    assign _303 = _6554;
    always @(posedge _347) begin
        if (_345)
            _362 <= _1486;
        else
            _362 <= _303;
    end
    assign _427 = f_beat == _3534;
    assign _428 = f_in_fetch & _427;
    assign _429 = _428 ? _320 : _362;
    assign _423 = f_beat == _3540;
    assign _424 = f_in_fetch & _423;
    assign _425 = _424 ? _320 : _359;
    assign _438 = { _425,
                    _429,
                    _433,
                    _437 };
    assign _439 = _438[175:64];
    assign _443 = _439[23:16];
    assign _444 = _443[7:7];
    assign _483 = _444 ? _482 : _1212;
    assign _510 = _483 < _509;
    assign _511 = _510 ? _509 : _483;
    assign _566 = _511 < _565;
    assign _567 = _566 ? _565 : _511;
    assign _678 = _567 < _677;
    assign _679 = _678 ? _677 : _567;
    always @(posedge _347) begin
        if (_345)
            _789 <= _1212;
        else
            _789 <= _679;
    end
    always @* begin
        case (f_winner)
        0:
            _6493 <= _789;
        1:
            _6493 <= _967;
        2:
            _6493 <= _1105;
        default:
            _6493 <= _1191;
        endcase
    end
    assign _6495 = f_entry_now ? _1212 : _6493;
    assign _6569 = { _1219,
                     _6495 };
    assign _6566 = _408 + _6586;
    assign _6562 = _408 == _1201;
    assign _6563 = ~ _6562;
    assign _472 = 9'b111111111;
    assign _473 = _465 == _472;
    assign _470 = 6'b111111;
    assign _469 = _465[5:0];
    assign _471 = _469 == _470;
    assign _464 = 9'b000000000;
    assign _6555 = 9'b000000001;
    assign _6556 = _465 + _6555;
    assign _6558 = _2499 ? _464 : _6556;
    assign _304 = _6558;
    always @(posedge _347) begin
        if (_345)
            _465 <= _464;
        else
            _465 <= _304;
    end
    assign _466 = _465[2:0];
    assign _468 = _466 == _3558;
    assign _462 = _461[63:62];
    always @* begin
        case (_462)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _468;
        2:
            f_tick <= _471;
        default:
            f_tick <= _473;
        endcase
    end
    assign _6564 = f_tick & _6563;
    assign _6567 = _6564 ? _6566 : _408;
    assign _6559 = f_a_rst[1:1];
    assign _6560 = f_act_en & _6559;
    assign _6570 = _6560 ? _6569 : _6567;
    assign _6572 = _2499 ? _1311 : _6570;
    assign _305 = _6572;
    always @(posedge _347) begin
        if (_345)
            _408 <= _1311;
        else
            _408 <= _305;
    end
    assign _881 = _837[25:24];
    always @* begin
        case (_881)
        0:
            _882 <= f_clk0;
        1:
            _882 <= _408;
        2:
            _882 <= _411;
        default:
            _882 <= _411;
        endcase
    end
    assign _884 = _882 == _1201;
    assign _952 = _884 ? _951 : _948;
    always @(posedge _347) begin
        if (_345)
            _393 <= _1420;
        else
            _393 <= _377;
    end
    assign f_chg_now = _377 ^ _393;
    assign _6574 = _354 == _1412;
    assign _6576 = _6574 ? _1420 : f_changed;
    assign _6573 = _354 == _1411;
    assign _6577 = _6573 ? f_changed_all : _6576;
    assign _6579 = _2499 ? _1420 : _6577;
    assign _306 = _6579;
    always @(posedge _347) begin
        if (_345)
            f_changed <= _1420;
        else
            f_changed <= _306;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _875 = f_changed_all & f_chgmask1;
    assign _877 = _875 == _1420;
    assign _878 = ~ _877;
    assign f_chgmask1 = _837[23:16];
    assign _874 = f_chgmask1 == _1420;
    assign _879 = _874 | _878;
    assign _868 = _837[7:0];
    assign _866 = _837[15:8];
    assign _308 = pins_in;
    always @(posedge _347) begin
        if (_345)
            _374 <= _1420;
        else
            _374 <= _308;
    end
    always @(posedge _347) begin
        if (_345)
            _377 <= _1420;
        else
            _377 <= _374;
    end
    assign _867 = _377 ^ _866;
    assign _869 = _867 & _868;
    assign _871 = _869 == _1420;
    assign _837 = _369[287:176];
    assign f_valid1 = _837[111:111];
    assign _872 = f_valid1 & _871;
    assign _880 = _872 & _879;
    assign _953 = _880 & _952;
    assign _958 = _953 & _957;
    assign _997 = _958 & _996;
    assign _998 = f_in_eval & _997;
    assign _1002 = _998 & _1001;
    assign f_fire1 = _1002 & _864;
    assign _1146 = f_fire1 ? _1411 : _1144;
    assign f_winner = f_fire0 ? _2507 : _1146;
    always @* begin
        case (f_winner)
        0:
            _6480 <= _6476;
        1:
            _6480 <= _6477;
        2:
            _6480 <= _6478;
        default:
            _6480 <= _6479;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6481 : _6480;
    assign _6580 = f_a_rst[0:0];
    assign _2504 = f_beat == _3540;
    assign f_in_fetch = _354 == _1411;
    assign f_entry_now = f_in_fetch & _2504;
    assign f_act_en = f_entry_now | _1328;
    assign _6581 = f_act_en & _6580;
    assign _6591 = _6581 ? _6590 : _6588;
    assign _6593 = _2499 ? _1311 : _6591;
    assign _309 = _6593;
    always @(posedge _347) begin
        if (_345)
            f_clk0 <= _1311;
        else
            f_clk0 <= _309;
    end
    assign _2715 = _461[33:32];
    always @* begin
        case (_2715)
        0:
            _2716 <= f_clk0;
        1:
            _2716 <= _408;
        2:
            _2716 <= _411;
        default:
            _2716 <= _411;
        endcase
    end
    assign _2714 = _461[49:34];
    assign _2717 = _2714 < _2716;
    assign _461 = _369[63:0];
    assign _2712 = _461[31:31];
    assign _2710 = ~ _1328;
    assign _2711 = f_in_eval & _2710;
    assign _2713 = _2711 & _2712;
    assign _2718 = _2713 & _2717;
    assign _2723 = _2718 & _2722;
    assign _2745 = _2723 | f_unexp_now;
    assign f_viol_now = _2745 | f_amb_now;
    assign _6599 = f_viol_now ? _6598 : f_beat;
    assign _6602 = _1328 ? _6601 : _6599;
    assign _6595 = _354 == _1412;
    assign _6603 = _6595 ? _6602 : f_beat;
    assign _6594 = _354 == _1411;
    assign _6606 = _6594 ? _6605 : _6603;
    assign _6608 = _2499 ? _1212 : _6606;
    assign _310 = _6608;
    always @(posedge _347) begin
        if (_345)
            f_beat <= _1212;
        else
            f_beat <= _310;
    end
    assign _6611 = f_beat == _3540;
    assign _6612 = _6611 ? _320 : _359;
    assign _6609 = _354 == _1411;
    assign _6613 = _6609 ? _6612 : _359;
    assign _311 = _6613;
    always @(posedge _347) begin
        if (_345)
            _359 <= _1486;
        else
            _359 <= _311;
    end
    assign _369 = { _359,
                    _362,
                    _365,
                    _368 };
    assign _370 = _369[175:64];
    assign f_valid0 = _370[111:111];
    assign _384 = f_valid0 & _383;
    assign _401 = _384 & _400;
    assign _704 = _401 & _703;
    assign _775 = _704 & _774;
    assign _822 = _775 & _821;
    assign f_in_eval = _354 == _1412;
    assign _823 = f_in_eval & _822;
    assign _832 = _823 & _831;
    assign f_fire0 = _832 & _864;
    assign _1232 = f_fire0 | f_fire1;
    assign _1233 = _1232 | f_fire2;
    assign _1328 = _1233 | f_fire3;
    assign _6877 = _1328 ? _6876 : _6874;
    assign _6862 = _354 == _1470;
    assign _6864 = _6862 ? _2507 : _354;
    assign _6860 = _354 == _1412;
    assign _6878 = _6860 ? _6877 : _6864;
    assign _6859 = _354 == _1411;
    assign _6881 = _6859 ? _6880 : _6878;
    assign _6616 = _1398[1:1];
    assign _6615 = _3711 == _2382;
    assign _6617 = _6615 ? _6616 : _1204;
    assign _6618 = _3709 ? _6617 : _1204;
    assign _312 = _6618;
    always @(posedge _347) begin
        if (_345)
            _2502 <= _1204;
        else
            _2502 <= _312;
    end
    assign _6883 = _2502 ? _2507 : _6881;
    assign _6621 = _1398[5:0];
    assign _6620 = _3711 == _2367;
    assign _6622 = _6620 ? _6621 : _2495;
    assign _6623 = _3709 ? _6622 : _2495;
    assign _313 = _6623;
    always @(posedge _347) begin
        if (_345)
            _2495 <= _2751;
        else
            _2495 <= _313;
    end
    assign _2496 = { gnd,
                     _2495 };
    assign _2497 = _2496 < _1510;
    assign _6626 = _1398[5:0];
    assign _6625 = _3711 == _2372;
    assign _6627 = _6625 ? _6626 : _2490;
    assign _6628 = _3709 ? _6627 : _2490;
    assign _314 = _6628;
    always @(posedge _347) begin
        if (_345)
            _2490 <= _2751;
        else
            _2490 <= _314;
    end
    assign gnd = 1'b0;
    assign _2491 = { gnd,
                     _2490 };
    assign _2492 = _2491 < _1510;
    assign _2498 = _2492 & _2497;
    assign _6635 = _6634 ? _1398 : _6631;
    assign _6636 = _3798 ? _6635 : _6631;
    assign _315 = _6636;
    always @(posedge _347) begin
        if (_345)
            _6631 <= _1420;
        else
            _6631 <= _315;
    end
    assign _6643 = _6642 ? _1398 : _6639;
    assign _6644 = _3798 ? _6643 : _6639;
    assign _316 = _6644;
    always @(posedge _347) begin
        if (_345)
            _6639 <= _1420;
        else
            _6639 <= _316;
    end
    assign _6651 = _6650 ? _1398 : _6647;
    assign _6652 = _3798 ? _6651 : _6647;
    assign _317 = _6652;
    always @(posedge _347) begin
        if (_345)
            _6647 <= _1420;
        else
            _6647 <= _317;
    end
    assign _6659 = _6658 ? _1398 : _6655;
    assign _6660 = _3798 ? _6659 : _6655;
    assign _318 = _6660;
    always @(posedge _347) begin
        if (_345)
            _6655 <= _1420;
        else
            _6655 <= _318;
    end
    assign _6848 = { _6655,
                     _6647,
                     _6639,
                     _6631 };
    assign _6846 = 32'b11111111111111111111111111111111;
    assign _6775 = 32'b11101101101110001000001100100000;
    assign _6773 = _6767[31:1];
    assign _6774 = { _1204,
                     _6773 };
    assign _6776 = _6774 ^ _6775;
    assign _6770 = _6767[31:1];
    assign _6771 = { _1204,
                     _6770 };
    assign _6763 = _6757[31:1];
    assign _6764 = { _1204,
                     _6763 };
    assign _6766 = _6764 ^ _6775;
    assign _6760 = _6757[31:1];
    assign _6761 = { _1204,
                     _6760 };
    assign _6753 = _6747[31:1];
    assign _6754 = { _1204,
                     _6753 };
    assign _6756 = _6754 ^ _6775;
    assign _6750 = _6747[31:1];
    assign _6751 = { _1204,
                     _6750 };
    assign _6743 = _6737[31:1];
    assign _6744 = { _1204,
                     _6743 };
    assign _6746 = _6744 ^ _6775;
    assign _6740 = _6737[31:1];
    assign _6741 = { _1204,
                     _6740 };
    assign _6733 = _6727[31:1];
    assign _6734 = { _1204,
                     _6733 };
    assign _6736 = _6734 ^ _6775;
    assign _6730 = _6727[31:1];
    assign _6731 = { _1204,
                     _6730 };
    assign _6723 = _6717[31:1];
    assign _6724 = { _1204,
                     _6723 };
    assign _6726 = _6724 ^ _6775;
    assign _6720 = _6717[31:1];
    assign _6721 = { _1204,
                     _6720 };
    assign _6713 = _6707[31:1];
    assign _6714 = { _1204,
                     _6713 };
    assign _6716 = _6714 ^ _6775;
    assign _6710 = _6707[31:1];
    assign _6711 = { _1204,
                     _6710 };
    assign _6703 = _6697[31:1];
    assign _6704 = { _1204,
                     _6703 };
    assign _6706 = _6704 ^ _6775;
    assign _6700 = _6697[31:1];
    assign _6701 = { _1204,
                     _6700 };
    assign _6694 = _320[127:120];
    assign _6693 = _320[119:112];
    assign _6692 = _320[111:104];
    assign _6691 = _320[103:96];
    assign _6690 = _320[95:88];
    assign _6689 = _320[87:80];
    assign _6688 = _320[79:72];
    assign _6687 = _320[71:64];
    assign _6686 = _320[63:56];
    assign _6685 = _320[55:48];
    assign _6684 = _320[47:40];
    assign _6683 = _320[39:32];
    assign _6682 = _320[31:24];
    assign _6681 = _320[23:16];
    assign _6680 = _320[15:8];
    assign _320 = ram_rec_rdata;
    assign _6679 = _320[7:0];
    assign _6676 = 13'b0000000000001;
    assign _6677 = f_sw_cnt - _6676;
    assign _6678 = _6677[3:0];
    always @* begin
        case (_6678)
        0:
            _6695 <= _6679;
        1:
            _6695 <= _6680;
        2:
            _6695 <= _6681;
        3:
            _6695 <= _6682;
        4:
            _6695 <= _6683;
        5:
            _6695 <= _6684;
        6:
            _6695 <= _6685;
        7:
            _6695 <= _6686;
        8:
            _6695 <= _6687;
        9:
            _6695 <= _6688;
        10:
            _6695 <= _6689;
        11:
            _6695 <= _6690;
        12:
            _6695 <= _6691;
        13:
            _6695 <= _6692;
        14:
            _6695 <= _6693;
        default:
            _6695 <= _6694;
        endcase
    end
    assign _6696 = { _3899,
                     _6695 };
    assign _6673 = f_sw_cnt == _1219;
    assign _6674 = ~ _6673;
    assign _6778 = _6674 ? _6777 : _6671;
    assign _6671 = _6666 ? _6846 : _6669;
    assign _6779 = f_sweeping ? _6778 : _6671;
    assign _321 = _6779;
    always @(posedge _347) begin
        if (_345)
            _6669 <= _6846;
        else
            _6669 <= _321;
    end
    assign _6697 = _6669 ^ _6696;
    assign _6698 = _6697[0:0];
    assign _6707 = _6698 ? _6706 : _6701;
    assign _6708 = _6707[0:0];
    assign _6717 = _6708 ? _6716 : _6711;
    assign _6718 = _6717[0:0];
    assign _6727 = _6718 ? _6726 : _6721;
    assign _6728 = _6727[0:0];
    assign _6737 = _6728 ? _6736 : _6731;
    assign _6738 = _6737[0:0];
    assign _6747 = _6738 ? _6746 : _6741;
    assign _6748 = _6747[0:0];
    assign _6757 = _6748 ? _6756 : _6751;
    assign _6758 = _6757[0:0];
    assign _6767 = _6758 ? _6766 : _6761;
    assign _6768 = _6767[0:0];
    assign _6777 = _6768 ? _6776 : _6771;
    assign _6847 = _6777 ^ _6846;
    assign f_sw_match = _6847 == _6848;
    assign _6850 = f_sw_last ? f_sw_match : _6845;
    assign _6852 = _6833 ? _1204 : _6850;
    assign _1849 = ~ f_sweeping;
    assign _1848 = _1847 & _1448;
    assign f_store_we = _1848 & _1849;
    assign _6840 = f_store_we | _6830;
    assign _6841 = _6840 | f_spec_we;
    assign _6843 = _6841 ? _1204 : f_image_valid;
    assign _6845 = _6666 ? _1204 : _6843;
    assign _1509 = 7'b1000000;
    assign _6792 = _1509 < _6782;
    assign _6786 = _1398[6:0];
    assign _6787 = _6785 ? _6786 : _6782;
    assign _6788 = _3798 ? _6787 : _6782;
    assign _322 = _6788;
    always @(posedge _347) begin
        if (_345)
            _6782 <= _1407;
        else
            _6782 <= _322;
    end
    assign _6790 = _6782 == _1407;
    assign _6793 = _6790 | _6792;
    assign _6795 = _6793 ? _1509 : _6782;
    assign _6796 = f_spec_we ? _6795 : _1510;
    assign _323 = _6796;
    always @(posedge _347) begin
        if (_345)
            _1510 <= _1509;
        else
            _1510 <= _323;
    end
    assign _1512 = { _1510,
                     _2751 };
    assign _6800 = f_sw_cnt + _6676;
    assign _6798 = _6666 ? _1219 : f_sw_cnt;
    assign _6801 = f_sweeping ? _6800 : _6798;
    assign _324 = _6801;
    always @(posedge _347) begin
        if (_345)
            f_sw_cnt <= _1219;
        else
            f_sw_cnt <= _324;
    end
    assign f_sw_last = f_sw_cnt == _1512;
    assign _6836 = f_sw_last ? _1204 : _6826;
    assign _6783 = _1468[3:0];
    assign _6785 = _6783 == _2312;
    assign _6804 = _6785 ? _3787 : _1204;
    assign _6805 = _3798 ? _6804 : _1204;
    assign _325 = _6805;
    always @(posedge _347) begin
        if (_345)
            _3919 <= _1204;
        else
            _3919 <= _325;
    end
    assign f_spec_we = _3919 & _1448;
    assign _6632 = _1468[3:0];
    assign _6634 = _6632 == _2342;
    assign _6808 = _6634 ? _3787 : _1204;
    assign _6640 = _1468[3:0];
    assign _6642 = _6640 == _2337;
    assign _6810 = _6642 ? _3787 : _6808;
    assign _6648 = _1468[3:0];
    assign _6650 = _6648 == _2332;
    assign _6812 = _6650 ? _3787 : _6810;
    assign _6656 = _1468[3:0];
    assign _6658 = _6656 == _2327;
    assign _6814 = _6658 ? _3787 : _6812;
    assign _3797 = _1468[4:4];
    assign _3794 = _1468[5:5];
    assign _3795 = ~ _3794;
    assign _3792 = _1382 == _1212;
    assign _3793 = _1381 & _3792;
    assign _3796 = _3793 & _3795;
    assign _3798 = _3796 & _3797;
    assign _6815 = _3798 ? _6814 : _1204;
    assign _326 = _6815;
    always @(posedge _347) begin
        if (_345)
            _6830 <= _1204;
        else
            _6830 <= _326;
    end
    assign _2458 = _1468[3:0];
    assign _2460 = _2458 == _2306;
    assign _6818 = _2460 ? _3787 : _1204;
    assign _1483 = _1382 == _3522;
    assign _1484 = _1381 & _1483;
    assign _6819 = _1484 ? _6818 : _1204;
    assign _327 = _6819;
    always @(posedge _347) begin
        if (_345)
            _1847 <= _1204;
        else
            _1847 <= _327;
    end
    assign _6827 = _2483 | _1847;
    assign _6831 = _6827 | _6830;
    assign _6832 = _6831 | f_spec_we;
    assign _6833 = f_sweeping & _6832;
    assign _6838 = _6833 ? _1204 : _6836;
    assign _6665 = ~ f_sweeping;
    assign _6822 = _1398[4:4];
    assign _6821 = _3711 == _2382;
    assign _6823 = _6821 ? _6822 : _1204;
    assign _6824 = _3709 ? _6823 : _1204;
    assign _328 = _6824;
    always @(posedge _347) begin
        if (_345)
            _6663 <= _1204;
        else
            _6663 <= _328;
    end
    assign _6664 = _6663 & _1448;
    assign _6666 = _6664 & _6665;
    assign _6826 = _6666 ? _3787 : f_sweeping;
    assign _6839 = f_sweeping ? _6838 : _6826;
    assign _329 = _6839;
    always @(posedge _347) begin
        if (_345)
            f_sweeping <= _1204;
        else
            f_sweeping <= _329;
    end
    assign _6853 = f_sweeping ? _6852 : _6845;
    assign _330 = _6853;
    always @(posedge _347) begin
        if (_345)
            f_image_valid <= _1204;
        else
            f_image_valid <= _330;
    end
    assign _6856 = _1398[0:0];
    assign _3711 = _1468[3:0];
    assign _6855 = _3711 == _2382;
    assign _6857 = _6855 ? _6856 : _1204;
    assign _3707 = _1468[4:4];
    assign _3708 = ~ _3707;
    assign _3704 = _1468[5:5];
    assign _3705 = ~ _3704;
    assign _3702 = _1382 == _1212;
    assign _1380 = ~ _1379;
    assign _1375 = _1369 & _1374;
    assign _1381 = _1375 & _1380;
    assign _3703 = _1381 & _3702;
    assign _3706 = _3703 & _3705;
    assign _3709 = _3706 & _3708;
    assign _6858 = _3709 ? _6857 : _1204;
    assign _331 = _6858;
    always @(posedge _347) begin
        if (_345)
            _2483 <= _1204;
        else
            _2483 <= _331;
    end
    assign _2487 = _2483 & f_image_valid;
    assign _2499 = _2487 & _2498;
    assign _6885 = _2499 ? _1411 : _6883;
    assign _332 = _6885;
    always @(posedge _347) begin
        if (_345)
            _354 <= _2507;
        else
            _354 <= _332;
    end
    assign _1448 = _354 == _2507;
    assign _2705 = ~ _1448;
    assign _333 = _2705;
    assign _6949 = { _333,
                     _119,
                     _117,
                     _109,
                     _6947,
                     _6948,
                     _106,
                     _105 };
    assign _6946 = _1468[3:0];
    always @* begin
        case (_6946)
        0:
            _6967 <= _6949;
        1:
            _6967 <= _6951;
        2:
            _6967 <= _6953;
        3:
            _6967 <= _6955;
        4:
            _6967 <= _2573;
        5:
            _6967 <= _741;
        6:
            _6967 <= _6956;
        7:
            _6967 <= _6958;
        8:
            _6967 <= _6959;
        9:
            _6967 <= _6960;
        10:
            _6967 <= _6961;
        11:
            _6967 <= _6962;
        12:
            _6967 <= _6963;
        13:
            _6967 <= _6964;
        14:
            _6967 <= _1420;
        default:
            _6967 <= _1420;
        endcase
    end
    assign _6945 = _1468[4:4];
    assign _6984 = _6945 ? _6983 : _6967;
    assign _6904 = _1468[15:3];
    assign _6906 = { _6904,
                     _1212 };
    assign _6903 = _1468 + _6586;
    assign _6898 = _1468[2:0];
    assign _6900 = _6898 == _3546;
    assign _6897 = _1382 == _3534;
    assign _6901 = _6897 & _6900;
    assign _6907 = _6901 ? _6906 : _6903;
    assign _6893 = _1468[15:8];
    assign _6894 = { _6893,
                     _1398 };
    assign _6890 = _1468[7:0];
    assign _6891 = { _1398,
                     _6890 };
    assign _6889 = _1372 == _1411;
    assign _6892 = _6889 ? _6891 : _1468;
    assign _6887 = _1372 == _1412;
    assign _6895 = _6887 ? _6894 : _6892;
    assign _6908 = _1374 ? _6907 : _6895;
    assign _6909 = _1369 ? _6908 : _1468;
    assign _334 = _6909;
    always @(posedge _347) begin
        if (_345)
            _1468 <= _1311;
        else
            _1468 <= _334;
    end
    assign _6944 = _1468[5:5];
    assign _7001 = _6944 ? _7000 : _6984;
    assign _1382 = _1378[2:0];
    always @* begin
        case (_1382)
        0:
            _7025 <= _7001;
        1:
            _7025 <= _1420;
        2:
            _7025 <= _7008;
        3:
            _7025 <= _7018;
        4:
            _7025 <= _1420;
        5:
            _7025 <= _7021;
        6:
            _7025 <= _1420;
        default:
            _7025 <= _7024;
        endcase
    end
    assign _336 = mosi;
    always @(posedge _347) begin
        if (_345)
            _1394 <= _1204;
        else
            _1394 <= _336;
    end
    always @(posedge _347) begin
        if (_345)
            _1397 <= _1204;
        else
            _1397 <= _1394;
    end
    assign _6910 = _1398[6:0];
    assign _6911 = _1363 ? _6910 : _1391;
    assign _337 = _6911;
    always @(posedge _347) begin
        if (_345)
            _1391 <= _1407;
        else
            _1391 <= _337;
    end
    assign _1398 = { _1391,
                     _1397 };
    assign _6917 = _1372 == _2507;
    assign _6918 = _6917 ? _1398 : _1378;
    assign _6919 = _1369 ? _6918 : _1378;
    assign _6921 = _6915 ? _1420 : _6919;
    assign _338 = _6921;
    always @(posedge _347) begin
        if (_345)
            _1378 <= _1420;
        else
            _1378 <= _338;
    end
    assign _1379 = _1378[7:7];
    assign _6926 = _1372 + _1411;
    assign _6923 = _1372 == _1470;
    assign _6924 = ~ _6923;
    assign _6927 = _6924 ? _6926 : _1372;
    assign _1368 = _1366 == _3558;
    assign _1369 = _1363 & _1368;
    assign _6928 = _1369 ? _6927 : _1372;
    assign _6930 = _6915 ? _2507 : _6928;
    assign _339 = _6930;
    always @(posedge _347) begin
        if (_345)
            _1372 <= _2507;
        else
            _1372 <= _339;
    end
    assign _1374 = _1372 == _1470;
    assign _6942 = _1374 & _1379;
    assign _7026 = _6942 ? _7025 : _1420;
    assign _6939 = _6938[6:0];
    assign _6941 = { _6939,
                     _1204 };
    assign _6932 = _1366 + _3522;
    assign _1362 = ~ _1361;
    assign _1358 = _1351 & _1357;
    assign _1363 = _1358 & _1362;
    assign _6933 = _1363 ? _6932 : _1366;
    assign _6935 = _6915 ? _1212 : _6933;
    assign _340 = _6935;
    always @(posedge _347) begin
        if (_345)
            _1366 <= _1212;
        else
            _1366 <= _340;
    end
    assign _3902 = _1366 == _1212;
    assign _7027 = _3902 ? _7026 : _6941;
    always @(posedge _347) begin
        if (_345)
            _1361 <= _1204;
        else
            _1361 <= _1357;
    end
    assign _342 = sck;
    always @(posedge _347) begin
        if (_345)
            _1354 <= _1204;
        else
            _1354 <= _342;
    end
    always @(posedge _347) begin
        if (_345)
            _1357 <= _1204;
        else
            _1357 <= _1354;
    end
    assign _3895 = ~ _1357;
    assign _3896 = _1351 & _3895;
    assign _3897 = _3896 & _1361;
    assign _7028 = _3897 ? _7027 : _6938;
    assign _6914 = ~ _1350;
    always @(posedge _347) begin
        if (_345)
            _6913 <= vdd;
        else
            _6913 <= _1350;
    end
    assign _6915 = _6913 & _6914;
    assign _7032 = _6915 ? _7031 : _7028;
    assign _343 = _7032;
    always @(posedge _347) begin
        if (_345)
            _6938 <= _1420;
        else
            _6938 <= _343;
    end
    assign _7033 = _6938[7:7];
    assign vdd = 1'b1;
    assign _345 = clear;
    assign _347 = clock;
    assign _349 = cs_n;
    always @(posedge _347) begin
        if (_345)
            _1348 <= vdd;
        else
            _1348 <= _349;
    end
    always @(posedge _347) begin
        if (_345)
            _1350 <= vdd;
        else
            _1350 <= _1348;
    end
    assign _1351 = ~ _1350;
    assign _7034 = _1351 & _7033;
    assign miso = _7034;
    assign irq = _2778;
    assign viol = _2749;
    assign entry = f_in_fetch;
    assign dbg = _2744;
    assign pins_out = _2692;
    assign pins_oe = _2666;
    assign ram_rec_addr = _2480;
    assign ram_rec_re = _2454;
    assign ram_rec_we = _2388;
    assign ram_rec_wdata = _2387;
    assign ram_cov_addr = _1481;
    assign ram_cov_re = _1462;
    assign ram_cov_we = _1459;
    assign ram_cov_wdata = _1443;

endmodule
