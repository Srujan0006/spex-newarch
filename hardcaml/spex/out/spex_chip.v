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

    wire [11:0] _1498;
    wire _1495;
    wire _1496;
    wire [11:0] _1497;
    wire _1499;
    wire [11:0] _1500;
    wire [11:0] _1501;
    wire [11:0] _1487;
    wire [11:0] _1280;
    wire [11:0] _1277;
    wire [12:0] _1274;
    wire [9:0] _1271;
    wire [12:0] _1272;
    wire [12:0] _1273;
    wire [2:0] _1267;
    reg [2:0] _1247;
    wire [2:0] _1;
    reg [2:0] _1268;
    wire [12:0] _1269;
    wire [12:0] _1254;
    wire [12:0] _1253;
    wire [15:0] _1248;
    wire _1252;
    wire [12:0] _1255;
    wire [12:0] _2;
    reg [12:0] _1264;
    wire _1270;
    wire [12:0] _1275;
    wire [12:0] _1261;
    wire _1276;
    wire [11:0] _1279;
    wire _1259;
    wire [15:0] _1256;
    wire _1257;
    wire _3;
    reg _1260;
    wire [11:0] _1281;
    wire [11:0] _4;
    reg [11:0] _1488;
    wire [11:0] _1284;
    reg [1:0] _1250;
    reg [15:0] _1251;
    wire [15:0] _1282;
    wire _1283;
    wire [11:0] _1286;
    wire [11:0] _5;
    reg [11:0] _1485;
    wire _1489;
    wire _1490;
    wire [11:0] _1491;
    wire [11:0] _1482;
    wire _1492;
    wire [11:0] _1493;
    wire [7:0] _1480;
    wire _1481;
    wire [11:0] _1494;
    wire [7:0] _1478;
    wire [7:0] _1477;
    wire [1:0] _1472;
    wire [1:0] _1471;
    wire _1405;
    wire _1397;
    wire _1406;
    wire _6;
    reg _1470;
    wire [1:0] _1473;
    wire [6:0] _1467;
    wire [8:0] _1474;
    wire [7:0] _1465;
    wire [8:0] _1466;
    wire [8:0] _1475;
    wire _1476;
    wire [7:0] _1479;
    wire [31:0] _1502;
    wire [31:0] _1447;
    wire [23:0] _1459;
    wire [31:0] _1460;
    wire [31:0] _1461;
    wire [31:0] _7;
    reg [31:0] _1448;
    wire [31:0] _1503;
    wire _1519;
    wire _1517;
    wire _1512;
    wire _1510;
    wire _1509;
    wire _1511;
    wire _1513;
    wire f_host_cov_we;
    wire _1521;
    wire _1520;
    wire _1522;
    wire [7:0] _11;
    reg [7:0] _1540;
    wire [7:0] _1532;
    wire [7:0] _1533;
    wire [7:0] _1534;
    wire [7:0] _12;
    reg [7:0] _1525;
    wire [7:0] _1535;
    wire [7:0] _1536;
    wire [7:0] _1537;
    wire [7:0] _1541;
    wire [127:0] _1546;
    wire [119:0] _1548;
    wire [127:0] _1549;
    wire [127:0] _1550;
    wire [127:0] _14;
    reg [127:0] _1547;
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
    wire [7:0] _2380;
    wire [3:0] _2378;
    wire [3:0] _2377;
    wire _2379;
    wire [7:0] _2381;
    wire [7:0] _2375;
    wire [3:0] _2373;
    wire [3:0] _2372;
    wire _2374;
    wire [7:0] _2376;
    wire [7:0] _2370;
    wire [3:0] _2368;
    wire [3:0] _2367;
    wire _2369;
    wire [7:0] _2371;
    wire [7:0] _2365;
    wire [3:0] _2363;
    wire [3:0] _2362;
    wire _2364;
    wire [7:0] _2366;
    wire [7:0] _2360;
    wire [3:0] _2358;
    wire [3:0] _2357;
    wire _2359;
    wire [7:0] _2361;
    wire [7:0] _2355;
    wire [3:0] _2353;
    wire [3:0] _2352;
    wire _2354;
    wire [7:0] _2356;
    wire [7:0] _2350;
    wire [3:0] _2348;
    wire [3:0] _2347;
    wire _2349;
    wire [7:0] _2351;
    wire [7:0] _2345;
    wire [3:0] _2343;
    wire [3:0] _2342;
    wire _2344;
    wire [7:0] _2346;
    wire [7:0] _2340;
    wire [3:0] _2338;
    wire [3:0] _2337;
    wire _2339;
    wire [7:0] _2341;
    wire [7:0] _2335;
    wire [3:0] _2333;
    wire [3:0] _2332;
    wire _2334;
    wire [7:0] _2336;
    wire [7:0] _2330;
    wire [3:0] _2328;
    wire [3:0] _2327;
    wire _2329;
    wire [7:0] _2331;
    wire [7:0] _1557;
    wire [7:0] _15;
    reg [7:0] _1556;
    wire [7:0] _1584;
    wire [7:0] _16;
    reg [7:0] _1583;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1958;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2310;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2325;
    wire [7:0] _2324;
    wire [3:0] _2322;
    wire [3:0] _2321;
    wire _2323;
    wire [7:0] _2326;
    wire [127:0] _2402;
    wire [127:0] _2403;
    wire _2404;
    wire _2458;
    wire _2469;
    wire _2405;
    wire _2470;
    wire [1:0] _2494;
    wire [7:0] _2495;
    wire [7:0] _2492;
    wire [7:0] _2477;
    wire [7:0] _2478;
    wire [7:0] _2479;
    wire [7:0] _24;
    reg [7:0] _2473;
    wire [7:0] _2487;
    wire [7:0] _2488;
    wire [7:0] _2493;
    wire [7:0] _2496;
    wire [7:0] _2696;
    wire [7:0] _2697;
    wire [7:0] _2544;
    wire [7:0] _2542;
    wire [7:0] _2541;
    wire [7:0] _2540;
    wire [7:0] _2539;
    reg [7:0] _2543;
    wire [7:0] _2545;
    wire [7:0] _2546;
    wire [7:0] _2537;
    wire [7:0] _2538;
    wire [7:0] _2547;
    wire [7:0] _2597;
    wire [7:0] _2598;
    wire [7:0] _2600;
    wire [7:0] _2602;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2698;
    wire [7:0] _2732;
    wire _2693;
    wire _2692;
    wire _2690;
    wire _2691;
    wire _2689;
    wire _2688;
    wire _2687;
    wire [2:0] _2686;
    reg _2694;
    wire _2684;
    wire _2683;
    wire _2681;
    wire _2682;
    wire _2680;
    wire _2679;
    wire _2678;
    wire [2:0] _2677;
    reg _2685;
    wire _2675;
    wire _2674;
    wire _2672;
    wire _2673;
    wire _2671;
    wire _2670;
    wire _2669;
    wire [2:0] _2668;
    reg _2676;
    wire _2666;
    wire _2665;
    wire _2663;
    wire _2664;
    wire _2662;
    wire _2661;
    wire _2660;
    wire [2:0] _2659;
    reg _2667;
    wire _2657;
    wire _2656;
    wire _2654;
    wire _2655;
    wire _2653;
    wire _2652;
    wire _2651;
    wire [2:0] _2650;
    reg _2658;
    wire _2648;
    wire _2647;
    wire _2645;
    wire _2646;
    wire _2644;
    wire _2643;
    wire _2642;
    wire [2:0] _2641;
    reg _2649;
    wire _2639;
    wire _2638;
    wire _2636;
    wire _2637;
    wire _2635;
    wire _2634;
    wire _2633;
    wire [2:0] _2632;
    reg _2640;
    wire _2630;
    wire _2629;
    wire _2625;
    wire _2626;
    wire _2624;
    wire _2623;
    wire [3:0] _2723;
    wire [7:0] _2725;
    wire [1:0] _2720;
    wire [5:0] _2719;
    wire [7:0] _2721;
    wire [6:0] _2715;
    wire [7:0] _2717;
    wire _2714;
    wire [7:0] _2718;
    wire _2713;
    wire [7:0] _2722;
    wire _2712;
    wire [7:0] _2726;
    wire [7:0] _2727;
    wire [3:0] _2592;
    wire [7:0] _2594;
    wire [5:0] _2588;
    wire [7:0] _2590;
    wire [6:0] _2584;
    wire [7:0] _2586;
    wire [7:0] _2581;
    wire [7:0] _2580;
    wire [7:0] _2579;
    reg [7:0] _2583;
    wire _2563;
    wire [7:0] _2587;
    wire _2562;
    wire [7:0] _2591;
    wire _2561;
    wire [7:0] _2595;
    wire _2548;
    wire f_a_tx_en;
    wire [7:0] _2596;
    wire [7:0] _2710;
    wire [7:0] _2706;
    wire [7:0] _2704;
    wire [7:0] _2703;
    wire [7:0] _2702;
    wire [7:0] _2701;
    reg [7:0] _2705;
    wire [7:0] _2707;
    wire [7:0] _2708;
    wire [7:0] _2535;
    wire [7:0] _2533;
    wire [7:0] _2532;
    wire [7:0] _2531;
    wire [7:0] _2530;
    reg [7:0] _2534;
    wire [7:0] f_a_mask;
    wire [7:0] _2699;
    wire [7:0] _2700;
    wire [7:0] _2709;
    wire [7:0] _2711;
    wire [7:0] _2728;
    wire _2524;
    wire f_drive;
    wire _2526;
    wire [7:0] _2729;
    wire [7:0] _2731;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2620;
    wire [23:0] _2615;
    wire [2:0] _2616;
    reg _2631;
    wire [7:0] _2695;
    wire [7:0] _2733;
    reg [1:0] _2777;
    wire [3:0] _2784;
    reg _2743;
    wire [3:0] _2750;
    reg [1:0] _2739;
    wire [1:0] _2736;
    wire [3:0] _2740;
    wire [3:0] _2735;
    wire [1:0] _2734;
    reg [3:0] _2785;
    reg _2790;
    wire _7628;
    wire _7627;
    wire [7:0] _7629;
    wire [7:0] _2846;
    wire [7:0] _34;
    reg [7:0] _2825;
    wire [7:0] _35;
    wire [7:0] _7622;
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
    wire _3026;
    wire _3027;
    reg [7:0] _3028;
    wire [4:0] _3019;
    wire _3020;
    wire _3021;
    reg [7:0] _3022;
    wire [4:0] _3013;
    wire _3014;
    wire _3015;
    reg [7:0] _3016;
    wire [4:0] _3007;
    wire _3008;
    wire _3009;
    reg [7:0] _3010;
    wire [4:0] _3001;
    wire _3002;
    wire _3003;
    reg [7:0] _3004;
    wire [4:0] _2995;
    wire _2996;
    wire _2997;
    reg [7:0] _2998;
    wire [4:0] _2989;
    wire _2990;
    wire _2991;
    reg [7:0] _2992;
    wire [4:0] _2983;
    wire _2984;
    wire _2985;
    reg [7:0] _2986;
    wire [4:0] _2977;
    wire _2978;
    wire _2979;
    reg [7:0] _2980;
    wire [4:0] _2971;
    wire _2972;
    wire _2973;
    reg [7:0] _2974;
    wire [4:0] _2965;
    wire _2966;
    wire _2967;
    reg [7:0] _2968;
    wire [4:0] _2959;
    wire _2960;
    wire _2961;
    reg [7:0] _2962;
    wire [4:0] _2953;
    wire _2954;
    wire _2955;
    reg [7:0] _2956;
    wire [4:0] _2947;
    wire _2948;
    wire _2949;
    reg [7:0] _2950;
    wire [4:0] _2941;
    wire _2942;
    wire _2943;
    reg [7:0] _2944;
    wire [4:0] _2935;
    wire _2936;
    wire _2937;
    reg [7:0] _2938;
    wire [4:0] _2929;
    wire _2930;
    wire _2931;
    reg [7:0] _2932;
    wire [4:0] _2923;
    wire _2924;
    wire _2925;
    reg [7:0] _2926;
    wire [4:0] _2917;
    wire _2918;
    wire _2919;
    reg [7:0] _2920;
    wire [4:0] _2911;
    wire _2912;
    wire _2913;
    reg [7:0] _2914;
    wire [4:0] _2905;
    wire _2906;
    wire _2907;
    reg [7:0] _2908;
    wire [4:0] _2899;
    wire _2900;
    wire _2901;
    reg [7:0] _2902;
    wire [4:0] _2893;
    wire _2894;
    wire _2895;
    reg [7:0] _2896;
    wire [4:0] _2887;
    wire _2888;
    wire _2889;
    reg [7:0] _2890;
    wire [4:0] _2881;
    wire _2882;
    wire _2883;
    reg [7:0] _2884;
    wire [4:0] _2875;
    wire [4:0] _2857;
    wire [4:0] _2858;
    wire [4:0] _2852;
    wire [4:0] _2853;
    wire [4:0] _2859;
    reg [4:0] _2862;
    wire [4:0] _36;
    wire _2876;
    wire _2877;
    reg [7:0] _2878;
    wire [4:0] _2871;
    wire [4:0] _2872;
    wire [4:0] _37;
    reg [4:0] _2856;
    reg [7:0] _3065;
    wire [7:0] _38;
    wire [7:0] _7619;
    wire [7:0] _7613;
    wire [7:0] _7612;
    wire [7:0] _7611;
    wire [7:0] _7610;
    wire [7:0] _7609;
    wire [2:0] _3604;
    wire _3605;
    wire _3606;
    wire [47:0] _3603;
    reg [47:0] _3607;
    wire [2:0] _3598;
    wire _3599;
    wire _3600;
    reg [47:0] _3601;
    wire [2:0] _3592;
    wire _3593;
    wire _3594;
    reg [47:0] _3595;
    wire [2:0] _3586;
    wire _3587;
    wire _3588;
    reg [47:0] _3589;
    wire [2:0] _3580;
    wire _3581;
    wire _3582;
    reg [47:0] _3583;
    wire [2:0] _3574;
    wire _3575;
    wire _3576;
    reg [47:0] _3577;
    wire [2:0] _3568;
    wire _3569;
    wire _3570;
    reg [47:0] _3571;
    wire [2:0] _3074;
    wire [2:0] _3075;
    wire [2:0] _39;
    reg [2:0] _3072;
    wire _3563;
    wire _3564;
    wire [1:0] _2772;
    wire [1:0] _2774;
    wire [2:0] _3543;
    wire [28:0] _3083;
    wire [28:0] _3082;
    wire [28:0] _3085;
    wire [28:0] _3086;
    wire [2:0] _3079;
    wire _3081;
    wire [28:0] _3087;
    wire [28:0] _40;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3541;
    wire [2:0] _3105;
    wire _3101;
    wire _3102;
    wire _3099;
    wire _3103;
    wire [2:0] _3106;
    wire _3096;
    wire _3097;
    wire _3094;
    wire _3093;
    wire _3095;
    wire _3098;
    wire [2:0] _3108;
    wire _3089;
    wire [2:0] _3109;
    wire [2:0] _41;
    reg [2:0] _3092;
    wire _3532;
    wire [2:0] _3534;
    wire [2:0] _3126;
    wire _3122;
    wire _3123;
    wire _3120;
    wire _3124;
    wire [2:0] _3127;
    wire _3117;
    wire _3118;
    wire _3115;
    wire _3114;
    wire _3116;
    wire _3119;
    wire [2:0] _3129;
    wire _3110;
    wire [2:0] _3130;
    wire [2:0] _42;
    reg [2:0] _3113;
    wire _3529;
    wire [2:0] _3531;
    wire [2:0] _3535;
    wire [2:0] _3147;
    wire _3143;
    wire _3144;
    wire _3141;
    wire _3145;
    wire [2:0] _3148;
    wire _3138;
    wire _3139;
    wire _3136;
    wire _3135;
    wire _3137;
    wire _3140;
    wire [2:0] _3150;
    wire _3131;
    wire [2:0] _3151;
    wire [2:0] _43;
    reg [2:0] _3134;
    wire _3525;
    wire [2:0] _3527;
    wire [2:0] _3168;
    wire _3164;
    wire _3165;
    wire _3162;
    wire _3166;
    wire [2:0] _3169;
    wire _3159;
    wire _3160;
    wire _3157;
    wire _3156;
    wire _3158;
    wire _3161;
    wire [2:0] _3171;
    wire _3152;
    wire [2:0] _3172;
    wire [2:0] _44;
    reg [2:0] _3155;
    wire _3522;
    wire [2:0] _3524;
    wire [2:0] _3528;
    wire [2:0] _3536;
    wire [2:0] _3189;
    wire _3185;
    wire _3186;
    wire _3183;
    wire _3187;
    wire [2:0] _3190;
    wire _3180;
    wire _3181;
    wire _3178;
    wire _3177;
    wire _3179;
    wire _3182;
    wire [2:0] _3192;
    wire _3173;
    wire [2:0] _3193;
    wire [2:0] _45;
    reg [2:0] _3176;
    wire _3517;
    wire [2:0] _3519;
    wire [2:0] _3210;
    wire _3206;
    wire _3207;
    wire _3204;
    wire _3208;
    wire [2:0] _3211;
    wire _3201;
    wire _3202;
    wire _3199;
    wire _3198;
    wire _3200;
    wire _3203;
    wire [2:0] _3213;
    wire _3194;
    wire [2:0] _3214;
    wire [2:0] _46;
    reg [2:0] _3197;
    wire _3514;
    wire [2:0] _3516;
    wire [2:0] _3520;
    wire [2:0] _3231;
    wire _3227;
    wire _3228;
    wire _3225;
    wire _3229;
    wire [2:0] _3232;
    wire _3222;
    wire _3223;
    wire _3220;
    wire _3219;
    wire _3221;
    wire _3224;
    wire [2:0] _3234;
    wire _3215;
    wire [2:0] _3235;
    wire [2:0] _47;
    reg [2:0] _3218;
    wire _3510;
    wire [2:0] _3512;
    wire [2:0] _3252;
    wire _3248;
    wire _3249;
    wire _3246;
    wire _3250;
    wire [2:0] _3253;
    wire _3243;
    wire _3244;
    wire _3241;
    wire _3240;
    wire _3242;
    wire _3245;
    wire [2:0] _3255;
    wire _3236;
    wire [2:0] _3256;
    wire [2:0] _48;
    reg [2:0] _3239;
    wire _3507;
    wire [2:0] _3509;
    wire [2:0] _3513;
    wire [2:0] _3521;
    wire [2:0] _3537;
    wire _3502;
    wire _3501;
    wire _3503;
    wire _3499;
    wire _3498;
    wire _3500;
    wire _3504;
    wire _3495;
    wire _3494;
    wire _3496;
    wire _3492;
    wire _3491;
    wire _3493;
    wire _3497;
    wire _3505;
    wire [2:0] _3538;
    wire [2:0] _3275;
    wire _3271;
    wire _3272;
    wire _3269;
    wire _3273;
    wire [2:0] _3276;
    wire _3266;
    wire _3267;
    wire _3265;
    wire _3268;
    wire [2:0] _3278;
    wire _3259;
    wire [2:0] _3264;
    wire _3257;
    wire [2:0] _3279;
    wire [2:0] _49;
    reg [2:0] _3262;
    wire _3480;
    wire _3479;
    wire _3481;
    wire [2:0] _3483;
    wire [2:0] _3297;
    wire _3293;
    wire _3294;
    wire _3291;
    wire _3295;
    wire [2:0] _3298;
    wire _3288;
    wire _3289;
    wire _3287;
    wire _3290;
    wire [2:0] _3300;
    wire _3281;
    wire [2:0] _3286;
    wire _3280;
    wire [2:0] _3301;
    wire [2:0] _50;
    reg [2:0] _3284;
    wire _3475;
    wire _3474;
    wire _3476;
    wire [2:0] _3478;
    wire _3484;
    wire [2:0] _3485;
    wire [2:0] _3319;
    wire _3315;
    wire _3316;
    wire _3313;
    wire _3317;
    wire [2:0] _3320;
    wire _3310;
    wire _3311;
    wire _3309;
    wire _3312;
    wire [2:0] _3322;
    wire _3303;
    wire [2:0] _3308;
    wire _3302;
    wire [2:0] _3323;
    wire [2:0] _51;
    reg [2:0] _3306;
    wire _3468;
    wire _3467;
    wire _3469;
    wire [2:0] _3471;
    wire [2:0] _3341;
    wire _3337;
    wire _3338;
    wire _3335;
    wire _3339;
    wire [2:0] _3342;
    wire _3332;
    wire _3333;
    wire _3331;
    wire _3334;
    wire [2:0] _3344;
    wire _3325;
    wire [2:0] _3330;
    wire _3324;
    wire [2:0] _3345;
    wire [2:0] _52;
    reg [2:0] _3328;
    wire _3463;
    wire _3462;
    wire _3464;
    wire [2:0] _3466;
    wire _3472;
    wire [2:0] _3473;
    wire _3486;
    wire [2:0] _3487;
    wire [2:0] _3363;
    wire _3359;
    wire _3360;
    wire _3357;
    wire _3361;
    wire [2:0] _3364;
    wire _3354;
    wire _3355;
    wire _3353;
    wire _3356;
    wire [2:0] _3366;
    wire _3347;
    wire [2:0] _3352;
    wire _3346;
    wire [2:0] _3367;
    wire [2:0] _53;
    reg [2:0] _3350;
    wire _3454;
    wire _3453;
    wire _3455;
    wire [2:0] _3457;
    wire [2:0] _3385;
    wire _3381;
    wire _3382;
    wire _3379;
    wire _3383;
    wire [2:0] _3386;
    wire _3376;
    wire _3377;
    wire _3375;
    wire _3378;
    wire [2:0] _3388;
    wire _3369;
    wire [2:0] _3374;
    wire _3368;
    wire [2:0] _3389;
    wire [2:0] _54;
    reg [2:0] _3372;
    wire _3449;
    wire _3448;
    wire _3450;
    wire [2:0] _3452;
    wire _3458;
    wire [2:0] _3459;
    wire [2:0] _3407;
    wire _3403;
    wire _3404;
    wire _3401;
    wire _3405;
    wire [2:0] _3408;
    wire _3398;
    wire _3399;
    wire _3397;
    wire _3400;
    wire [2:0] _3410;
    wire _3391;
    wire [2:0] _3396;
    wire _3390;
    wire [2:0] _3411;
    wire [2:0] _55;
    reg [2:0] _3394;
    wire _3442;
    wire _3441;
    wire _3443;
    wire [2:0] _3445;
    wire [2:0] _3429;
    wire _3425;
    wire _3426;
    wire _3423;
    wire _3427;
    wire [2:0] _3430;
    wire _3420;
    wire _3421;
    wire _3419;
    wire _3422;
    wire [2:0] _3432;
    wire _3413;
    wire [2:0] _3418;
    wire _3412;
    wire [2:0] _3433;
    wire [2:0] _56;
    reg [2:0] _3416;
    wire _3437;
    wire _3436;
    wire _3438;
    wire [2:0] _3440;
    wire _3446;
    wire [2:0] _3447;
    wire _3460;
    wire [2:0] _3461;
    wire _3488;
    wire [2:0] _3489;
    wire [2:0] _3490;
    wire [2:0] _3539;
    wire [2:0] _3434;
    wire _3540;
    wire [28:0] _3542;
    wire [31:0] _3544;
    wire [47:0] _3545;
    reg [47:0] _3548;
    wire [47:0] _57;
    reg [47:0] _3565;
    wire [2:0] _3558;
    wire [2:0] _3559;
    wire [2:0] _58;
    reg [2:0] _3556;
    reg [47:0] _3608;
    wire [47:0] _59;
    wire [7:0] _7608;
    wire [2:0] _7607;
    reg [7:0] _7614;
    wire [7:0] _7616;
    wire [7:0] _7605;
    wire [7:0] _7604;
    wire [7:0] _7603;
    wire [31:0] _61;
    wire _3609;
    wire _3610;
    wire [31:0] _3612;
    wire [31:0] _62;
    wire [7:0] _7602;
    wire [1:0] _7601;
    reg [7:0] _7606;
    wire [7:0] _7596;
    wire [7:0] _7594;
    wire [7:0] _7592;
    wire [15:0] _63;
    wire [7:0] _7591;
    wire [7:0] _64;
    wire [3:0] _7589;
    wire [7:0] _7590;
    wire [7:0] _7587;
    wire [3:0] _7585;
    wire [7:0] _7586;
    wire [23:0] _3616;
    wire [23:0] _65;
    wire [7:0] _7583;
    wire [7:0] _7582;
    wire [7:0] _7581;
    wire [7:0] _7580;
    wire [7:0] _7579;
    wire [7:0] _3652;
    wire _3648;
    wire _3649;
    wire _3640;
    wire _3637;
    wire _3638;
    wire _3634;
    wire _3631;
    wire _3632;
    wire _3633;
    wire _3635;
    wire _3639;
    wire _3641;
    wire _3627;
    wire _3642;
    wire _3643;
    wire _3650;
    wire [7:0] _3653;
    wire [7:0] _3655;
    wire [7:0] _66;
    reg [7:0] _3646;
    wire [7:0] _3694;
    wire _3690;
    wire _3691;
    wire _3682;
    wire _3679;
    wire _3680;
    wire _3676;
    wire _3673;
    wire _3674;
    wire _3675;
    wire _3677;
    wire _3681;
    wire _3683;
    wire _3626;
    wire _3668;
    wire _3669;
    wire _3684;
    wire _3685;
    wire _3692;
    wire [7:0] _3695;
    wire [7:0] _3697;
    wire [7:0] _67;
    reg [7:0] _3688;
    wire [7:0] _3740;
    wire _3736;
    wire _3737;
    wire _3730;
    wire _3731;
    wire _3738;
    wire [7:0] _3741;
    wire [7:0] _3743;
    wire [7:0] _68;
    reg [7:0] _3734;
    wire [7:0] _3753;
    wire _3749;
    wire _3750;
    wire _3751;
    wire [7:0] _3754;
    wire [7:0] _3756;
    wire [7:0] _69;
    reg [7:0] _3747;
    wire [7:0] _3785;
    wire _3781;
    wire _3782;
    wire _3783;
    wire [7:0] _3786;
    wire _3770;
    wire _3769;
    wire _3771;
    wire _3772;
    wire _70;
    reg _3619;
    wire [7:0] _3788;
    wire [7:0] _71;
    reg [7:0] _3779;
    wire [39:0] _3789;
    wire [39:0] _72;
    wire [7:0] _7578;
    wire [3:0] _7577;
    reg [7:0] _7598;
    wire [7:0] _7574;
    wire [6:0] _73;
    wire [7:0] _7572;
    wire [7:0] _7571;
    wire [4:0] _7568;
    wire _7566;
    wire [7:0] _7569;
    wire [7:0] _7565;
    wire [7:0] _7564;
    wire [7:0] _7563;
    wire [7:0] _7562;
    wire _3843;
    wire _3805;
    wire _3839;
    wire _3844;
    wire _3846;
    wire _74;
    reg _3842;
    wire _75;
    wire _76;
    wire _77;
    wire [7:0] _7561;
    wire [3:0] _3855;
    wire _3857;
    wire [7:0] _3858;
    wire [7:0] _3859;
    wire [7:0] _78;
    reg [7:0] _2608;
    wire [3:0] _3860;
    wire _3862;
    wire [7:0] _3863;
    wire [7:0] _3864;
    wire [7:0] _79;
    reg [7:0] _2611;
    wire [3:0] _3865;
    wire _3867;
    wire [7:0] _3868;
    wire [7:0] _3869;
    wire [7:0] _80;
    reg [7:0] _2614;
    wire [3:0] _7559;
    reg [7:0] _7575;
    wire [7:0] _7557;
    wire [2:0] _3921;
    wire [2:0] _3891;
    wire [2:0] _3892;
    wire [2:0] _3922;
    wire [2:0] _3924;
    wire [2:0] _3926;
    wire [2:0] _81;
    reg [2:0] _3888;
    wire [7:0] _3985;
    wire [2:0] _3978;
    wire [2:0] _3948;
    wire [2:0] _3949;
    wire [2:0] _3979;
    wire [2:0] _3981;
    wire [2:0] _3983;
    wire [2:0] _82;
    reg [2:0] _3945;
    wire [7:0] _3984;
    wire [15:0] _3986;
    wire [15:0] _83;
    wire [7:0] _7556;
    wire [7:0] _7555;
    wire [7:0] _7554;
    wire [23:0] _3991;
    wire [23:0] _4003;
    wire [3:0] _3999;
    wire _4001;
    wire _3997;
    wire _3995;
    wire _3998;
    wire _4002;
    wire [23:0] _4004;
    wire [23:0] _4005;
    wire [23:0] _4006;
    wire [23:0] _84;
    reg [23:0] _3992;
    wire [7:0] _7553;
    wire [31:0] _4007;
    wire [31:0] _4008;
    wire [31:0] _85;
    reg [31:0] ts_reg;
    wire [31:0] _86;
    wire [7:0] _7552;
    wire [5:0] _87;
    wire [7:0] _7551;
    wire [2:0] _4081;
    wire [2:0] _4083;
    wire [2:0] _88;
    reg [2:0] _4080;
    wire [2:0] _89;
    wire _4076;
    wire [2:0] _4066;
    wire [2:0] _4063;
    wire [2:0] _4067;
    wire [2:0] _4059;
    wire [2:0] _4060;
    wire [2:0] _4068;
    wire _4051;
    wire _4044;
    wire _4045;
    wire _4046;
    wire _4047;
    wire _4052;
    wire _4053;
    wire _4039;
    wire _4040;
    wire _4041;
    wire _4036;
    wire _4037;
    wire _4091;
    wire _4093;
    wire [1:0] _4095;
    wire _4088;
    wire _4090;
    wire [1:0] _4097;
    wire [1:0] _4098;
    wire [1:0] _90;
    reg [1:0] _4033;
    wire _4034;
    wire _4035;
    wire _4038;
    wire _4042;
    wire _91;
    reg _1464;
    wire _4027;
    wire _4026;
    wire _4028;
    wire _4024;
    wire _4021;
    wire _4016;
    wire _4017;
    wire _4018;
    wire _4019;
    wire _4022;
    wire [1:0] _1530;
    wire [1:0] _1529;
    wire _1531;
    wire _4101;
    wire _1444;
    wire _1445;
    wire _4102;
    wire _92;
    reg _1506;
    wire _4023;
    wire _4025;
    wire _4029;
    wire _4013;
    wire _4012;
    wire _4014;
    wire _4030;
    wire _4043;
    wire _4054;
    wire [2:0] _4069;
    wire _4071;
    wire _4072;
    wire _4077;
    wire _4109;
    wire _4105;
    wire _4104;
    wire _4106;
    wire _4107;
    wire _93;
    reg _3792;
    wire _4111;
    wire _94;
    reg _4075;
    wire _95;
    wire _96;
    wire [7:0] _97;
    reg [7:0] _1404;
    wire [7:0] _1401;
    wire _3774;
    wire _3775;
    wire _4112;
    wire _4113;
    wire _98;
    reg _1396;
    wire _1392;
    wire _1393;
    wire _3773;
    wire _3776;
    wire _4115;
    wire _4117;
    wire _99;
    reg _2783;
    wire _100;
    wire _3744;
    wire _4122;
    wire _4124;
    wire _101;
    reg _4120;
    wire _102;
    wire _4125;
    wire f_pkt_drop1;
    wire _103;
    wire _4127;
    wire f_pkt_drop0;
    wire _104;
    wire _4134;
    wire _4132;
    wire _3728;
    wire _3721;
    wire _3729;
    wire _3666;
    wire _3662;
    wire _3667;
    wire _4129;
    wire _105;
    wire _4130;
    wire _4131;
    wire _4133;
    wire _4135;
    wire _4137;
    wire _4139;
    wire _106;
    reg _2780;
    wire _107;
    wire [7:0] _7549;
    wire _4141;
    wire [7:0] _4142;
    wire [7:0] _4143;
    wire [7:0] _108;
    reg [7:0] _2605;
    wire [7:0] _7548;
    wire [7:0] _7546;
    wire _109;
    wire _110;
    wire _111;
    wire _7543;
    wire _112;
    wire _7542;
    wire _2744;
    wire _2745;
    wire _113;
    wire _4152;
    wire _4153;
    wire _4155;
    wire _4146;
    wire _4145;
    wire _4147;
    wire _4148;
    wire _114;
    reg _4151;
    wire _4157;
    wire _4159;
    wire _115;
    reg _2818;
    wire [3:0] _4176;
    wire [3:0] _4174;
    wire [3:0] _4177;
    wire _3552;
    wire [2:0] _4165;
    wire _4167;
    wire _4163;
    wire _4164;
    wire _4168;
    wire _4171;
    wire _116;
    reg _3551;
    wire _3553;
    wire _3067;
    wire _3068;
    wire _3069;
    wire _4172;
    wire [3:0] _4178;
    reg [3:0] _4181;
    wire [3:0] _117;
    wire _2812;
    wire _2813;
    wire [4:0] _4185;
    wire [3:0] _4182;
    wire _4184;
    wire [4:0] _4186;
    wire [4:0] _4187;
    wire [4:0] _118;
    reg [4:0] _2805;
    wire [5:0] _2806;
    wire _2807;
    wire _2808;
    wire _2802;
    wire _2809;
    wire [5:0] _2792;
    wire [4:0] _4192;
    wire _4191;
    wire [5:0] _4193;
    wire [3:0] _4188;
    wire _4190;
    wire [5:0] _4194;
    wire [5:0] _4195;
    wire [5:0] _119;
    reg [5:0] _2793;
    wire [4:0] _2794;
    wire _2796;
    wire [4:0] _2798;
    wire [5:0] _2799;
    wire _2800;
    wire _2801;
    wire _2810;
    wire _2814;
    wire _2815;
    wire _2819;
    wire _120;
    wire _4200;
    wire _4202;
    wire _4198;
    wire _4204;
    wire _4205;
    wire _4206;
    wire _4196;
    wire _4207;
    wire _4209;
    wire _121;
    reg _2749;
    wire _122;
    wire [1:0] _7475;
    wire [1:0] _7471;
    wire _7462;
    wire [1:0] _7464;
    wire _7461;
    wire [1:0] _7466;
    wire _7460;
    wire [1:0] _7468;
    wire [1:0] _7469;
    wire [7:0] _1383;
    wire _1385;
    wire _1376;
    wire [15:0] _1371;
    wire _1372;
    wire _1373;
    wire _1370;
    wire _1374;
    wire _1377;
    wire [3:0] _1367;
    wire _1369;
    wire _1378;
    wire _1365;
    wire _1361;
    wire _1362;
    wire _1359;
    wire _1363;
    wire _1366;
    wire _1357;
    wire [15:0] _1352;
    wire _1353;
    wire _1350;
    wire _1354;
    wire _1348;
    wire _1355;
    wire _1358;
    wire [1:0] _1347;
    reg _1379;
    wire _1346;
    wire _1380;
    wire _1339;
    wire _1338;
    wire _1340;
    wire _1341;
    wire _1342;
    wire [3:0] _1336;
    reg _1343;
    wire _1344;
    wire [15:0] _1331;
    wire _1333;
    wire [16:0] _1326;
    wire [15:0] _1322;
    wire [16:0] _1323;
    wire [16:0] _1324;
    reg [16:0] _1327;
    wire _1328;
    wire _1329;
    wire [15:0] _1318;
    wire _1320;
    wire [13:0] _1310;
    wire [16:0] _1311;
    wire [15:0] _1308;
    wire [16:0] _1309;
    wire [16:0] _1312;
    reg [16:0] _1315;
    wire [16:0] _1307;
    wire _1316;
    wire _1317;
    wire _1321;
    wire _1330;
    wire [1:0] _1249;
    reg [15:0] _1304;
    wire _1306;
    wire _1334;
    wire [7:0] _1298;
    wire _1300;
    wire _1301;
    wire _1297;
    wire _1302;
    wire [7:0] _1291;
    wire [7:0] _1289;
    wire [7:0] _1290;
    wire [7:0] _1292;
    wire _1294;
    wire _1295;
    wire _1303;
    wire _1335;
    wire _1345;
    wire _1381;
    wire _1382;
    wire _1386;
    wire f_fire3;
    wire [7:0] _874;
    wire _876;
    wire _862;
    wire _858;
    wire _859;
    wire _856;
    wire _860;
    wire _863;
    wire [3:0] _853;
    wire _855;
    wire _864;
    wire _848;
    wire _844;
    wire _845;
    wire _842;
    wire _846;
    wire _849;
    wire _840;
    wire [15:0] _835;
    wire _836;
    wire _830;
    wire _837;
    wire _828;
    wire _838;
    wire _841;
    wire [1:0] _827;
    reg _865;
    wire _826;
    wire _866;
    wire _734;
    wire _733;
    wire _735;
    wire _739;
    wire _740;
    wire [3:0] _731;
    reg _818;
    wire _819;
    wire [15:0] _726;
    wire _728;
    wire [15:0] _717;
    wire [16:0] _718;
    wire [16:0] _719;
    reg [16:0] _722;
    wire _723;
    wire _724;
    wire [15:0] _713;
    wire _715;
    wire [16:0] _706;
    wire [15:0] _466;
    wire [16:0] _467;
    wire [16:0] _707;
    reg [16:0] _710;
    wire [16:0] _442;
    wire _711;
    wire _712;
    wire _716;
    wire _725;
    wire [1:0] _428;
    reg [15:0] _438;
    wire _440;
    wire _729;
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
    wire [2:0] _7200;
    wire [5:0] _4226;
    wire [5:0] _4213;
    wire [5:0] _123;
    reg [5:0] _4212;
    wire _4216;
    wire [5:0] _4217;
    wire [5:0] _4218;
    wire [5:0] _4227;
    wire _4214;
    wire [5:0] _4228;
    wire [5:0] _4229;
    wire [5:0] _124;
    reg [5:0] _1400;
    wire [5:0] _4222;
    wire [5:0] _4221;
    wire [5:0] _4220;
    wire [5:0] _4219;
    reg [5:0] _4223;
    wire _4224;
    wire _4225;
    wire [2:0] _7196;
    wire _7191;
    wire [2:0] _7193;
    wire [7:0] _2767;
    wire _2769;
    wire _2770;
    wire _2765;
    wire _2766;
    wire f_unexp_now;
    wire _4233;
    wire _4234;
    wire _4236;
    wire _4237;
    wire _4232;
    wire _4230;
    wire _4238;
    wire _125;
    reg _2762;
    wire _2763;
    wire [15:0] _7185;
    wire [15:0] _7181;
    wire [15:0] _7182;
    wire _7178;
    wire _7179;
    wire _7180;
    wire [15:0] _7183;
    wire [2:0] _7046;
    wire [2:0] _7044;
    wire [2:0] _7043;
    wire [2:0] _7042;
    wire [2:0] _7041;
    wire [7:0] _1192;
    wire _1194;
    wire _1185;
    wire _1181;
    wire _1182;
    wire _1179;
    wire _1183;
    wire _1186;
    wire [3:0] _1176;
    wire _1178;
    wire _1187;
    wire _1174;
    wire _1170;
    wire _1171;
    wire _1168;
    wire _1172;
    wire _1175;
    wire _1166;
    wire [15:0] _1161;
    wire _1162;
    wire _1156;
    wire _1163;
    wire _1154;
    wire _1164;
    wire _1167;
    wire [1:0] _1153;
    reg _1188;
    wire _1152;
    wire _1189;
    wire _1145;
    wire _1144;
    wire _1146;
    wire _1147;
    wire _1148;
    wire [3:0] _1142;
    reg _1149;
    wire _1150;
    wire [15:0] _1137;
    wire _1139;
    wire [15:0] _1128;
    wire [16:0] _1129;
    wire [16:0] _1130;
    reg [16:0] _1133;
    wire _1134;
    wire _1135;
    wire [15:0] _1124;
    wire _1126;
    wire [16:0] _1117;
    wire [15:0] _1075;
    wire [16:0] _1076;
    wire [16:0] _1118;
    reg [16:0] _1121;
    wire [16:0] _1073;
    wire _1122;
    wire _1123;
    wire _1127;
    wire _1136;
    wire [1:0] _1069;
    reg [15:0] _1070;
    wire _1072;
    wire _1140;
    wire [7:0] _1063;
    wire _1065;
    wire _1066;
    wire _1062;
    wire _1067;
    wire [7:0] _1056;
    wire [7:0] _1054;
    wire [7:0] _1055;
    wire [7:0] _1057;
    wire _1059;
    wire _1060;
    wire _1068;
    wire _1141;
    wire _1151;
    wire _1190;
    wire _1191;
    wire _1195;
    wire f_fire2;
    wire [1:0] _1199;
    wire [1:0] f_policy;
    wire _908;
    wire f_valid3;
    wire [7:0] _898;
    wire f_valid2;
    wire [7:0] _892;
    wire [7:0] _886;
    wire [7:0] _880;
    wire [7:0] _881;
    wire [7:0] _887;
    wire [7:0] _893;
    wire [7:0] f_relevant;
    wire [7:0] _900;
    wire _902;
    wire _903;
    wire f_amb_now;
    wire _905;
    wire _909;
    wire [7:0] _872;
    wire [7:0] _4243;
    wire [7:0] _4244;
    wire _4240;
    wire [7:0] _4242;
    wire _4239;
    wire [7:0] _4245;
    wire [7:0] _4247;
    wire [7:0] _126;
    reg [7:0] _871;
    wire [7:0] f_multi_eff;
    wire [7:0] _1049;
    wire _1051;
    wire _1042;
    wire _1038;
    wire _1039;
    wire _1036;
    wire _1040;
    wire _1043;
    wire [15:0] _851;
    wire _4252;
    wire _4251;
    wire _4253;
    wire _4250;
    wire _4254;
    wire _4249;
    wire _4255;
    wire [14:0] _4248;
    wire [15:0] _4256;
    wire [15:0] _127;
    reg [15:0] _852;
    wire [3:0] _1033;
    wire _1035;
    wire _1044;
    wire _1031;
    wire _1027;
    wire _1028;
    wire _1025;
    wire _1029;
    wire _1032;
    wire _1023;
    wire [15:0] _1018;
    wire _1019;
    wire _1013;
    wire _1020;
    wire _1011;
    wire _1021;
    wire _1024;
    wire [1:0] _1010;
    reg _1045;
    wire [1:0] _4257;
    wire [1:0] _4258;
    wire [1:0] _128;
    reg [1:0] _823;
    wire _825;
    wire _1009;
    wire _1046;
    wire _4262;
    wire _4260;
    wire _4263;
    wire _4265;
    wire _4267;
    wire _129;
    reg _817;
    wire [7:0] _4771;
    wire _4772;
    wire [7:0] _4737;
    wire [7:0] _4738;
    wire [15:0] _4739;
    wire [15:0] _4733;
    wire [14:0] _4731;
    wire [15:0] _4732;
    wire [15:0] _4734;
    wire [14:0] _4728;
    wire [15:0] _4729;
    wire [14:0] _4721;
    wire [15:0] _4722;
    wire [15:0] _4724;
    wire [14:0] _4718;
    wire [15:0] _4719;
    wire [14:0] _4711;
    wire [15:0] _4712;
    wire [15:0] _4714;
    wire [14:0] _4708;
    wire [15:0] _4709;
    wire [14:0] _4701;
    wire [15:0] _4702;
    wire [15:0] _4704;
    wire [14:0] _4698;
    wire [15:0] _4699;
    wire [14:0] _4691;
    wire [15:0] _4692;
    wire [15:0] _4694;
    wire [14:0] _4688;
    wire [15:0] _4689;
    wire [14:0] _4681;
    wire [15:0] _4682;
    wire [15:0] _4684;
    wire [14:0] _4678;
    wire [15:0] _4679;
    wire [14:0] _4671;
    wire [15:0] _4672;
    wire [15:0] _4674;
    wire [14:0] _4668;
    wire [15:0] _4669;
    wire [14:0] _4661;
    wire [15:0] _4662;
    wire [15:0] _4664;
    wire [14:0] _4658;
    wire [15:0] _4659;
    wire [15:0] _4654;
    wire [15:0] _4655;
    wire _4656;
    wire [15:0] _4665;
    wire _4666;
    wire [15:0] _4675;
    wire _4676;
    wire [15:0] _4685;
    wire _4686;
    wire [15:0] _4695;
    wire _4696;
    wire [15:0] _4705;
    wire _4706;
    wire [15:0] _4715;
    wire _4716;
    wire [15:0] _4725;
    wire _4726;
    wire [15:0] _4735;
    wire [7:0] _4649;
    wire [6:0] _4646;
    wire [7:0] _4648;
    wire [7:0] _4650;
    wire [6:0] _4643;
    wire [7:0] _4645;
    wire [6:0] _4636;
    wire [7:0] _4638;
    wire [7:0] _4640;
    wire [6:0] _4633;
    wire [7:0] _4635;
    wire [6:0] _4626;
    wire [7:0] _4628;
    wire [7:0] _4630;
    wire [6:0] _4623;
    wire [7:0] _4625;
    wire [6:0] _4616;
    wire [7:0] _4618;
    wire [7:0] _4620;
    wire [6:0] _4613;
    wire [7:0] _4615;
    wire [6:0] _4606;
    wire [7:0] _4608;
    wire [7:0] _4610;
    wire [6:0] _4603;
    wire [7:0] _4605;
    wire [6:0] _4596;
    wire [7:0] _4598;
    wire [7:0] _4600;
    wire [6:0] _4593;
    wire [7:0] _4595;
    wire [6:0] _4586;
    wire [7:0] _4588;
    wire [7:0] _4590;
    wire [6:0] _4583;
    wire [7:0] _4585;
    wire [6:0] _4576;
    wire [7:0] _4578;
    wire [7:0] _4580;
    wire [6:0] _4573;
    wire [7:0] _4575;
    reg [7:0] _4569;
    wire _4289;
    wire [7:0] _4570;
    wire [7:0] _4288;
    wire [7:0] _4571;
    wire _4572;
    wire [7:0] _4581;
    wire _4582;
    wire [7:0] _4591;
    wire _4592;
    wire [7:0] _4601;
    wire _4602;
    wire [7:0] _4611;
    wire _4612;
    wire [7:0] _4621;
    wire _4622;
    wire [7:0] _4631;
    wire _4632;
    wire [7:0] _4641;
    wire _4642;
    wire [7:0] _4651;
    wire [15:0] _4652;
    wire _4282;
    wire [15:0] _4285;
    wire _4743;
    wire [15:0] _4745;
    wire [15:0] _4741;
    wire [15:0] _4746;
    wire [15:0] _130;
    reg [15:0] _3615;
    wire _4762;
    wire _4758;
    wire _4756;
    wire _4757;
    wire _4759;
    wire _4754;
    wire _4760;
    wire _4764;
    wire _4766;
    wire _131;
    reg _4280;
    wire [15:0] _4286;
    reg [15:0] _4740;
    wire _4770;
    wire _4768;
    wire _4773;
    wire _4273;
    reg _4276;
    wire _4272;
    wire _4277;
    wire _4774;
    wire [1:0] _4268;
    wire _4270;
    wire _4271;
    wire _4776;
    wire _132;
    reg _813;
    wire [15:0] _4791;
    wire [15:0] _4799;
    wire _4801;
    wire _4778;
    wire _4802;
    wire _4804;
    wire _4805;
    wire _4806;
    wire _4807;
    wire _4809;
    wire _4811;
    wire _133;
    reg _810;
    wire [2:0] _4815;
    wire [3:0] _4812;
    wire _4814;
    wire [2:0] _4816;
    wire [2:0] _4817;
    wire [2:0] _134;
    reg [2:0] _803;
    wire [1:0] _804;
    wire _806;
    wire _807;
    wire _814;
    wire _4825;
    wire _4826;
    wire [4:0] _4821;
    wire _4823;
    wire _4818;
    wire _4820;
    wire _4824;
    wire _4827;
    wire [7:0] _4828;
    wire [7:0] _4829;
    wire [7:0] _135;
    reg [7:0] _4797;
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
    wire [7:0] _136;
    reg [7:0] _4794;
    wire [15:0] _4798;
    wire _4849;
    wire _4850;
    wire [4:0] _4845;
    wire _4847;
    wire _4842;
    wire _4844;
    wire _4848;
    wire _4851;
    wire [7:0] _4852;
    wire [7:0] _4853;
    wire [7:0] _137;
    reg [7:0] _4789;
    wire _4861;
    wire _4862;
    wire [4:0] _4857;
    wire _4859;
    wire _4854;
    wire _4856;
    wire _4860;
    wire _4863;
    wire [7:0] _4864;
    wire [7:0] _4865;
    wire [7:0] _138;
    reg [7:0] _4786;
    wire [15:0] _4790;
    wire [15:0] _4904;
    wire [15:0] _4905;
    wire [15:0] _4906;
    wire _4908;
    wire _4879;
    wire _4880;
    wire _4882;
    wire _4883;
    wire _4884;
    wire _4885;
    wire _4887;
    wire _139;
    reg g_crc_bad;
    wire _4881;
    wire _4898;
    wire [5:0] _4896;
    wire _4897;
    wire _4899;
    wire _4900;
    wire _4901;
    wire _4902;
    wire _4903;
    wire _4891;
    wire _4889;
    wire _4888;
    wire _4890;
    wire _4892;
    wire _140;
    reg g_resid_chk;
    wire _4909;
    wire _4911;
    wire _4913;
    wire _141;
    reg _800;
    wire _4917;
    wire _4915;
    wire _4918;
    wire _4920;
    wire _4922;
    wire _142;
    reg _792;
    wire [15:0] _4937;
    wire [15:0] _4945;
    wire _4947;
    wire _4924;
    wire _4948;
    wire _4950;
    wire _4951;
    wire _4952;
    wire _4953;
    wire _4955;
    wire _4957;
    wire _143;
    reg _789;
    wire _4965;
    wire _4966;
    wire [4:0] _4961;
    wire _4963;
    wire _4958;
    wire _4960;
    wire _4964;
    wire _4967;
    wire [7:0] _4968;
    wire [7:0] _4969;
    wire [7:0] _144;
    reg [7:0] _4943;
    wire _4977;
    wire _4978;
    wire [4:0] _4973;
    wire _4975;
    wire _4970;
    wire _4972;
    wire _4976;
    wire _4979;
    wire [7:0] _4980;
    wire [7:0] _4981;
    wire [7:0] _145;
    reg [7:0] _4940;
    wire [15:0] _4944;
    wire _4989;
    wire _4990;
    wire [4:0] _4985;
    wire _4987;
    wire _4982;
    wire _4984;
    wire _4988;
    wire _4991;
    wire [7:0] _4992;
    wire [7:0] _4993;
    wire [7:0] _146;
    reg [7:0] _4935;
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
    wire [7:0] _147;
    reg [7:0] _4932;
    wire [15:0] _4936;
    wire [15:0] _5044;
    wire [15:0] _5045;
    wire [15:0] _5046;
    wire _5048;
    wire _5019;
    wire _5020;
    wire _5022;
    wire _5023;
    wire _5024;
    wire _5025;
    wire _5027;
    wire _148;
    reg g_crc_bad_0;
    wire _5021;
    wire _5038;
    wire _5037;
    wire _5039;
    wire _5040;
    wire _5041;
    wire _5042;
    wire _5043;
    wire _5031;
    wire _5029;
    wire _5028;
    wire _5030;
    wire _5032;
    wire _149;
    reg g_resid_chk_0;
    wire _5049;
    wire _5051;
    wire _5053;
    wire _150;
    reg _786;
    wire _5055;
    wire [7:0] _5056;
    wire [7:0] _5057;
    wire [7:0] _151;
    reg [7:0] _776;
    wire [6:0] _777;
    wire [6:0] _773;
    wire _778;
    wire _771;
    wire _769;
    wire _767;
    wire _765;
    wire _763;
    wire _761;
    wire _759;
    wire _758;
    wire _760;
    wire _762;
    wire _764;
    wire _766;
    wire _768;
    wire _770;
    wire f_flag6;
    wire [5:0] _756;
    wire [5:0] _5096;
    wire [5:0] _5094;
    wire [5:0] _5097;
    wire [5:0] _5090;
    wire [5:0] _5091;
    wire _5086;
    wire _5079;
    wire _5080;
    wire _5068;
    wire _5067;
    wire _5069;
    wire _5062;
    wire _5063;
    wire _5070;
    wire _5059;
    wire _5058;
    wire _5060;
    wire _5061;
    wire _5072;
    wire _152;
    reg _5066;
    wire _5081;
    wire _5078;
    wire _5082;
    wire _5075;
    wire _5076;
    wire _4749;
    wire _4747;
    wire _4748;
    wire _4750;
    reg _4753;
    wire _5073;
    wire _5074;
    wire _5077;
    wire _5083;
    wire _153;
    wire _5087;
    wire _5085;
    wire _5088;
    wire [5:0] _5099;
    reg [5:0] _5102;
    wire [5:0] f_rx_rc;
    wire _2867;
    wire _2868;
    wire _5104;
    wire _4160;
    wire _4161;
    wire _5105;
    wire _5108;
    wire _155;
    reg _2865;
    wire _2869;
    wire _2849;
    wire _2847;
    wire _5115;
    wire _5111;
    wire _5109;
    wire _5110;
    wire _5112;
    wire _5116;
    wire f_rx_push;
    wire _2848;
    wire _2850;
    wire _5092;
    wire [5:0] _5098;
    wire [5:0] _5117;
    reg [5:0] _5120;
    wire [5:0] f_rx_used;
    wire _757;
    wire _753;
    wire [6:0] _5140;
    wire [7:0] _5141;
    wire [3:0] _5136;
    wire [7:0] _5137;
    wire [5:0] _5133;
    wire [7:0] _5134;
    wire [6:0] _5130;
    wire [7:0] _5131;
    wire [1:0] _2577;
    wire _2570;
    wire [1:0] _2578;
    reg [7:0] _5139;
    wire [7:0] _5142;
    wire _5128;
    wire _5127;
    wire _5126;
    wire _5125;
    wire _5124;
    wire _5123;
    wire _5122;
    wire _5121;
    wire [7:0] _5129;
    wire [7:0] _4566;
    reg [7:0] _5143;
    wire [7:0] _5144;
    wire [7:0] _158;
    reg [7:0] f_tx_sr;
    wire _749;
    wire [7:0] _5146;
    wire _5149;
    wire [7:0] _5150;
    wire [7:0] _5151;
    wire [7:0] _159;
    reg [7:0] _5147;
    wire [7:0] _5170;
    wire _5156;
    wire [7:0] _5157;
    wire [7:0] _5158;
    wire [7:0] _160;
    reg [7:0] _5154;
    wire _5168;
    wire [7:0] _5171;
    wire [7:0] _5167;
    wire [1:0] _5164;
    wire [1:0] _5162;
    wire [1:0] _5161;
    wire [1:0] _5160;
    wire [1:0] _5159;
    reg [1:0] _5163;
    wire [1:0] _5165;
    reg [7:0] _5172;
    wire [7:0] _5173;
    wire [7:0] _161;
    reg [7:0] _743;
    wire _745;
    wire f_tx_head_mark;
    wire [5:0] _7025;
    wire [5:0] _7023;
    wire [5:0] _7026;
    wire _3625;
    wire _4368;
    wire _4365;
    wire _5179;
    wire _162;
    reg _4050;
    wire _4366;
    wire _3620;
    wire _3621;
    wire _2263;
    wire [2:0] _2257;
    wire _2252;
    wire g_tx_bit;
    wire _2253;
    wire _2254;
    wire _2255;
    wire [2:0] _2258;
    wire _2260;
    wire _2261;
    wire _2222;
    wire _2262;
    wire _2264;
    reg _2267;
    wire _2215;
    wire [5:0] _2202;
    wire _2207;
    wire _2208;
    wire [9:0] _2198;
    wire _2200;
    wire _2201;
    wire _2209;
    wire _7008;
    wire _7009;
    wire _7010;
    wire [1:0] _7013;
    wire _7001;
    wire _7002;
    wire _7003;
    wire _7004;
    wire [1:0] _7006;
    wire [2:0] _6987;
    wire [2:0] _6984;
    wire _6980;
    wire _6978;
    wire _6979;
    wire _6981;
    wire [2:0] _6985;
    wire _6976;
    wire [2:0] _6988;
    wire _6989;
    wire [2:0] _6970;
    wire _6966;
    wire _6964;
    wire _6965;
    wire _6967;
    wire [2:0] _6971;
    wire _6962;
    wire [2:0] _6973;
    wire _6974;
    wire _6990;
    wire _6991;
    wire _6992;
    wire _6958;
    wire _6956;
    wire _6959;
    wire [15:0] _6951;
    wire _6952;
    wire _6949;
    wire _6953;
    wire _6947;
    wire _6948;
    wire _6954;
    wire _6960;
    wire _6993;
    wire [1:0] _6995;
    wire [1:0] _6997;
    wire [1:0] _6943;
    wire _6937;
    wire [1:0] _6939;
    wire [1:0] _6941;
    wire [1:0] _6944;
    wire _5211;
    wire _5212;
    wire _163;
    reg _5182;
    wire _5224;
    wire _5222;
    wire _5223;
    reg _5225;
    wire _5226;
    wire _5227;
    wire _5219;
    wire _5216;
    wire _5213;
    wire _5214;
    wire _5217;
    wire _5218;
    wire _5220;
    wire _5228;
    wire _5230;
    wire _5232;
    wire _5234;
    wire _5236;
    wire _164;
    reg f_lane0_out;
    wire _3883;
    wire _3884;
    wire _2136;
    wire _2133;
    wire [13:0] _2124;
    wire [15:0] _2125;
    wire [14:0] _2121;
    wire [15:0] _2122;
    wire [15:0] _2126;
    wire [14:0] _2118;
    wire [15:0] _2119;
    wire _2116;
    wire [15:0] _2127;
    reg [15:0] _2130;
    wire _2131;
    wire _2115;
    wire _2132;
    wire _2134;
    wire _2137;
    wire _2160;
    wire _3879;
    wire _3880;
    wire _3876;
    wire _3874;
    wire _6911;
    wire _6912;
    wire _6913;
    wire [1:0] _6916;
    wire _6904;
    wire _6905;
    wire _6906;
    wire _6907;
    wire [1:0] _6909;
    wire [2:0] _6890;
    wire [2:0] _6887;
    wire _6883;
    wire _6881;
    wire _6882;
    wire _6884;
    wire [2:0] _6888;
    wire _6879;
    wire [2:0] _6891;
    wire _6892;
    wire [2:0] _6873;
    wire _6869;
    wire _6867;
    wire _6868;
    wire _6870;
    wire [2:0] _6874;
    wire _6865;
    wire [2:0] _6876;
    wire _6877;
    wire _6893;
    wire _6894;
    wire _6895;
    wire _6861;
    wire _6859;
    wire _6862;
    wire [15:0] _6854;
    wire _6855;
    wire _6852;
    wire _6856;
    wire _6850;
    wire _6851;
    wire _6857;
    wire _6863;
    wire _6896;
    wire [1:0] _6898;
    wire [1:0] _6900;
    wire [1:0] _6846;
    wire _6840;
    wire [1:0] _6842;
    wire [1:0] _6844;
    wire [1:0] _6847;
    wire _5268;
    wire _5269;
    wire _165;
    reg _5239;
    wire _5281;
    wire _5279;
    wire _5280;
    reg _5282;
    wire _5283;
    wire _5284;
    wire _5276;
    wire _5273;
    wire _5270;
    wire _5271;
    wire _5274;
    wire _5275;
    wire _5277;
    wire _5285;
    wire _5287;
    wire _5289;
    wire _5291;
    wire _5293;
    wire _166;
    reg f_lane1_out;
    wire _3940;
    wire _3941;
    wire _3936;
    wire _3937;
    wire _3933;
    wire _3931;
    wire _3929;
    wire _3930;
    wire _3932;
    wire _3934;
    wire _3938;
    wire _3939;
    wire _3942;
    wire [1:0] _6849;
    wire _1765;
    wire _1762;
    wire [13:0] _1753;
    wire [15:0] _1754;
    wire [14:0] _1750;
    wire [15:0] _1751;
    wire [15:0] _1755;
    wire [14:0] _1747;
    wire [15:0] _1748;
    wire _1745;
    wire [15:0] _1756;
    reg [15:0] _1759;
    wire _1760;
    wire _1744;
    wire _1761;
    wire _1736;
    wire [17:0] _1713;
    wire [18:0] _1709;
    wire [18:0] _1707;
    reg [18:0] _1710;
    wire _1711;
    wire _1712;
    wire [18:0] _1714;
    wire [17:0] _1705;
    wire _1703;
    wire _1704;
    wire [18:0] _1706;
    wire _1715;
    wire [17:0] _1700;
    wire _1695;
    wire _1694;
    wire _1696;
    wire [16:0] _1690;
    wire _1683;
    wire [1:0] _1684;
    wire [3:0] _1685;
    wire [7:0] _1686;
    wire [15:0] _1687;
    wire [16:0] _1688;
    wire [16:0] _1681;
    wire [16:0] _1689;
    wire _1674;
    wire _6788;
    wire _6785;
    wire _6786;
    wire _6787;
    wire _1739;
    wire _1740;
    wire [15:0] _1680;
    wire [15:0] _6771;
    wire [15:0] _6772;
    wire [15:0] _6773;
    wire [15:0] _6775;
    wire [15:0] _6777;
    wire _5340;
    wire [16:0] _5332;
    reg [16:0] _5335;
    wire [16:0] _5327;
    wire [16:0] _5326;
    wire [16:0] _5328;
    reg [16:0] _5331;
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
    wire [7:0] _167;
    reg [7:0] _5296;
    wire [8:0] _5344;
    wire [7:0] _5346;
    wire [7:0] _5347;
    wire [7:0] _5348;
    wire [7:0] _5350;
    wire [7:0] _168;
    reg [7:0] _5317;
    wire [8:0] _5343;
    wire [8:0] _5345;
    wire _5351;
    wire _5352;
    wire _5353;
    wire _5355;
    wire _169;
    reg g_extra;
    wire [16:0] _5336;
    wire [16:0] _5322;
    wire _5337;
    wire _5320;
    wire _5319;
    wire _5321;
    wire _5338;
    wire _5341;
    wire _5318;
    wire _5342;
    wire [15:0] _6779;
    wire _5313;
    wire _6756;
    wire _6749;
    wire _3832;
    wire _3825;
    wire [2:0] _1801;
    wire [2:0] _6726;
    wire [2:0] _6727;
    wire [2:0] _6722;
    wire _6718;
    wire _6716;
    wire _6717;
    wire _6719;
    wire [2:0] _6723;
    wire _6714;
    wire [2:0] _6728;
    wire [2:0] _6729;
    wire [2:0] _6708;
    wire [2:0] _6709;
    wire [2:0] _6704;
    wire _6700;
    wire _6698;
    wire _6699;
    wire _6701;
    wire [2:0] _6705;
    wire _6696;
    wire [2:0] _6710;
    wire [7:0] _5375;
    wire [7:0] _5376;
    wire [7:0] _170;
    reg [7:0] g_lim;
    wire [15:0] _1823;
    wire _5384;
    wire _5385;
    wire [4:0] _5380;
    wire _5382;
    wire _5377;
    wire _5379;
    wire _5383;
    wire _5386;
    wire [7:0] _5387;
    wire [7:0] _5388;
    wire [7:0] _171;
    reg [7:0] _1817;
    wire _5396;
    wire _5397;
    wire [4:0] _5392;
    wire _5394;
    wire _5389;
    wire _5391;
    wire _5395;
    wire _5398;
    wire [7:0] _5399;
    wire [7:0] _5400;
    wire [7:0] _172;
    reg [7:0] _1814;
    wire [15:0] _1818;
    wire [14:0] _4782;
    wire [15:0] _4783;
    wire [15:0] _5401;
    wire [15:0] _5402;
    wire [15:0] _5403;
    wire [15:0] _5405;
    wire [15:0] _173;
    reg [15:0] g_sr;
    wire [3:0] _5367;
    wire _5413;
    wire _5414;
    wire [4:0] _5409;
    wire _5411;
    wire _5406;
    wire _5408;
    wire _5412;
    wire _5415;
    wire [7:0] _5416;
    wire [7:0] _5417;
    wire [7:0] _174;
    reg [7:0] _5365;
    wire [3:0] _5366;
    wire _5368;
    wire [3:0] _5369;
    wire [7:0] _5371;
    wire [7:0] _5361;
    wire [7:0] _5372;
    wire [15:0] _5373;
    wire _5374;
    wire _5443;
    wire [5:0] _5425;
    wire _5430;
    wire [9:0] _5421;
    wire _5423;
    wire _5419;
    wire _5418;
    wire _5420;
    wire _5424;
    wire _5431;
    wire _5433;
    wire _5434;
    wire _5435;
    wire _5436;
    wire _5437;
    wire _5439;
    wire _5441;
    wire _175;
    reg g_len_cap;
    wire _5444;
    wire _5446;
    wire _176;
    reg g_len_known;
    wire [15:0] _1824;
    wire [15:0] _6688;
    wire [15:0] _6689;
    wire [15:0] _6690;
    wire _6663;
    wire _5264;
    wire _5263;
    wire _5262;
    wire _5261;
    wire _5260;
    wire _5259;
    wire _5258;
    wire _5254;
    wire _5253;
    wire _5252;
    wire _5251;
    wire _5250;
    wire _5249;
    wire _5248;
    wire [7:0] _5450;
    wire [7:0] _177;
    reg [7:0] _5449;
    wire [7:0] _178;
    wire _4560;
    wire _4561;
    wire [8:0] _4558;
    reg [8:0] _4562;
    wire _4554;
    wire _4555;
    reg [8:0] _4556;
    wire _4548;
    wire _4549;
    reg [8:0] _4550;
    wire _4542;
    wire _4543;
    reg [8:0] _4544;
    wire _4536;
    wire _4537;
    reg [8:0] _4538;
    wire _4530;
    wire _4531;
    reg [8:0] _4532;
    wire _4524;
    wire _4525;
    reg [8:0] _4526;
    wire _4518;
    wire _4519;
    reg [8:0] _4520;
    wire _4512;
    wire _4513;
    reg [8:0] _4514;
    wire _4506;
    wire _4507;
    reg [8:0] _4508;
    wire _4500;
    wire _4501;
    reg [8:0] _4502;
    wire _4494;
    wire _4495;
    reg [8:0] _4496;
    wire _4488;
    wire _4489;
    reg [8:0] _4490;
    wire _4482;
    wire _4483;
    reg [8:0] _4484;
    wire _4476;
    wire _4477;
    reg [8:0] _4478;
    wire _4470;
    wire _4471;
    reg [8:0] _4472;
    wire _4464;
    wire _4465;
    reg [8:0] _4466;
    wire _4458;
    wire _4459;
    reg [8:0] _4460;
    wire _4452;
    wire _4453;
    reg [8:0] _4454;
    wire _4446;
    wire _4447;
    reg [8:0] _4448;
    wire _4440;
    wire _4441;
    reg [8:0] _4442;
    wire _4434;
    wire _4435;
    reg [8:0] _4436;
    wire _4428;
    wire _4429;
    reg [8:0] _4430;
    wire _4422;
    wire _4423;
    reg [8:0] _4424;
    wire _4416;
    wire _4417;
    reg [8:0] _4418;
    wire _4410;
    wire _4411;
    reg [8:0] _4412;
    wire _4404;
    wire _4405;
    reg [8:0] _4406;
    wire _4398;
    wire _4399;
    reg [8:0] _4400;
    wire _4392;
    wire _4393;
    reg [8:0] _4394;
    wire _4386;
    wire _4387;
    reg [8:0] _4388;
    wire _4380;
    wire _4381;
    reg [8:0] _4382;
    wire [4:0] _5452;
    wire [4:0] _5453;
    wire [4:0] _179;
    reg [4:0] _4372;
    wire _4374;
    wire _4375;
    wire [7:0] _5461;
    wire [7:0] _5459;
    wire [7:0] _5462;
    wire [7:0] _180;
    reg [7:0] _5458;
    wire [7:0] _5585;
    wire [7:0] _5470;
    wire [7:0] _5468;
    wire [7:0] _5471;
    wire [7:0] _5472;
    wire [7:0] _181;
    reg [7:0] _5467;
    wire _4342;
    wire [7:0] _4344;
    wire _4340;
    wire [7:0] _4341;
    wire [7:0] _4345;
    wire [1:0] _4335;
    wire [7:0] _4337;
    wire [1:0] _4333;
    wire [7:0] _4334;
    wire [7:0] _4338;
    wire [2:0] _4328;
    wire [7:0] _4330;
    wire [2:0] _4326;
    wire [7:0] _4327;
    wire [7:0] _4331;
    wire [3:0] _4321;
    wire [7:0] _4323;
    wire [3:0] _4319;
    wire [7:0] _4320;
    wire [7:0] _4324;
    wire [4:0] _4314;
    wire [7:0] _4316;
    wire [4:0] _4312;
    wire [7:0] _4313;
    wire [7:0] _4317;
    wire [5:0] _4307;
    wire [7:0] _4309;
    wire [5:0] _4305;
    wire [7:0] _4306;
    wire [7:0] _4310;
    wire [6:0] _4300;
    wire [7:0] _4302;
    wire [6:0] _4298;
    wire [7:0] _4299;
    wire [7:0] _4303;
    wire _5476;
    wire _5478;
    wire _5474;
    wire _5480;
    wire _5481;
    wire _182;
    reg f_rx_msb;
    wire [7:0] _4296;
    wire [3:0] _4291;
    wire [2:0] _4292;
    reg [7:0] _4346;
    wire [3:0] _5528;
    wire [3:0] _5527;
    wire [7:0] _5529;
    wire [1:0] _5525;
    wire [5:0] _5524;
    wire [7:0] _5526;
    wire _5522;
    wire [6:0] _5521;
    wire [7:0] _5523;
    reg [7:0] _5530;
    wire [3:0] _5518;
    wire [3:0] _5517;
    wire [7:0] _5519;
    wire [5:0] _5515;
    wire [1:0] _5514;
    wire [7:0] _5516;
    wire [6:0] _5512;
    reg [7:0] _5509;
    wire [3:0] _5502;
    wire [7:0] _5503;
    wire [5:0] _5498;
    wire [7:0] _5499;
    wire [6:0] _5494;
    wire [7:0] _5495;
    wire _5492;
    wire [7:0] _5496;
    wire _5491;
    wire [7:0] _5500;
    wire _5490;
    wire [7:0] _5504;
    wire [7:0] _5510;
    wire _5511;
    wire [7:0] _5513;
    reg [7:0] _5520;
    reg [7:0] _5531;
    wire [7:0] _5532;
    wire [7:0] _183;
    reg [7:0] f_rx_sr;
    wire [7:0] _4347;
    reg [7:0] f_eng_d;
    wire _5469;
    wire _5575;
    wire _5463;
    wire _5464;
    wire _5573;
    wire [3:0] _5562;
    wire [1:0] _5488;
    wire [4:0] _5545;
    wire [3:0] _5541;
    wire _5543;
    wire _5538;
    wire _5539;
    wire _5536;
    wire _5534;
    wire _5535;
    wire _5537;
    wire _5540;
    wire _5544;
    wire [4:0] _5546;
    wire [4:0] _184;
    reg [4:0] _5484;
    wire [2:0] _5485;
    wire _5486;
    wire [1:0] _5489;
    reg [4:0] _5559;
    wire [4:0] _5554;
    wire [4:0] _5560;
    wire _5561;
    wire [3:0] _5564;
    wire _5550;
    wire [3:0] _5552;
    wire _5548;
    wire [3:0] _5565;
    wire _5547;
    wire [3:0] _5566;
    wire [3:0] _5567;
    wire [3:0] _185;
    reg [3:0] f_rx_n;
    wire _3714;
    wire _3715;
    wire [2:0] _2575;
    wire [2:0] _2574;
    wire [2:0] _2573;
    wire [2:0] _2572;
    reg [2:0] f_w_rx_pin;
    wire _3707;
    wire _3706;
    wire f_partial;
    wire _3709;
    wire _3716;
    wire [1:0] _2567;
    wire [1:0] _2566;
    wire [1:0] _2565;
    wire [1:0] _2564;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3704;
    wire _3705;
    wire _3717;
    reg f_eng_push;
    wire _3726;
    wire _3723;
    wire _3724;
    wire _3722;
    wire _3725;
    wire _3727;
    wire _5576;
    wire _5084;
    reg _5570;
    wire _186;
    wire _5571;
    wire _187;
    wire _5578;
    wire _188;
    reg f_eng_wait;
    wire [7:0] _5584;
    wire _5460;
    wire _5582;
    wire _3659;
    wire _3660;
    wire _3661;
    wire _5454;
    wire _5455;
    wire _5580;
    wire _5583;
    wire _189;
    reg _3658;
    wire _3664;
    wire _3663;
    wire _3665;
    wire [7:0] _5586;
    wire [7:0] _5587;
    wire [7:0] _190;
    wire [7:0] _191;
    wire [8:0] _4361;
    wire [7:0] _5588;
    wire [7:0] _192;
    reg [7:0] _4359;
    wire _5589;
    wire _5175;
    wire _5176;
    wire _5590;
    wire _193;
    reg _4356;
    wire [8:0] _4360;
    wire [8:0] _4362;
    reg [8:0] _4376;
    wire [4:0] _6406;
    wire _6403;
    wire _3834;
    wire _3835;
    wire _3836;
    wire _3837;
    wire _3818;
    wire _3819;
    wire _3820;
    wire _3816;
    wire _3809;
    wire [2:0] _2172;
    wire [2:0] _6010;
    wire [2:0] _6011;
    wire [2:0] _6006;
    wire _6002;
    wire _6000;
    wire _6001;
    wire _6003;
    wire [2:0] _6007;
    wire _5998;
    wire [2:0] _6012;
    wire [2:0] _6013;
    wire [2:0] _5992;
    wire [2:0] _5993;
    wire [2:0] _5988;
    wire _5984;
    wire _5982;
    wire _5983;
    wire _5985;
    wire [2:0] _5989;
    wire _5980;
    wire [2:0] _5994;
    wire [7:0] _5610;
    wire [7:0] _5611;
    wire [7:0] _194;
    reg [7:0] g_lim_0;
    wire [15:0] _2194;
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
    wire [7:0] _195;
    reg [7:0] _2188;
    wire _5631;
    wire _5632;
    wire [4:0] _5627;
    wire _5629;
    wire _5624;
    wire _5626;
    wire _5630;
    wire _5633;
    wire [7:0] _5634;
    wire [7:0] _5635;
    wire [7:0] _196;
    reg [7:0] _2185;
    wire [15:0] _2189;
    wire [14:0] _4928;
    wire [15:0] _4929;
    wire [15:0] _5636;
    wire [15:0] _5637;
    wire [15:0] _5638;
    wire [15:0] _5640;
    wire [15:0] _197;
    reg [15:0] g_sr_0;
    wire [3:0] _5602;
    wire _5648;
    wire _5649;
    wire [4:0] _5644;
    wire _5646;
    wire _5641;
    wire _5643;
    wire _5647;
    wire _5650;
    wire [7:0] _5651;
    wire [7:0] _5652;
    wire [7:0] _198;
    reg [7:0] _5600;
    wire [3:0] _5601;
    wire _5603;
    wire [3:0] _5604;
    wire [7:0] _5606;
    wire [5:0] _2206;
    wire [7:0] _5596;
    wire [7:0] _5607;
    wire [15:0] _5608;
    wire _5609;
    wire _5678;
    wire [5:0] _5660;
    wire _5665;
    wire [9:0] _5656;
    wire _5658;
    wire _5654;
    wire _5653;
    wire _5655;
    wire _5659;
    wire _5666;
    wire _5668;
    wire _5669;
    wire _5670;
    wire _5671;
    wire _5672;
    wire _5674;
    wire _5676;
    wire _199;
    reg g_len_cap_0;
    wire _5679;
    wire _5681;
    wire _200;
    reg g_len_known_0;
    wire [15:0] _2195;
    wire [15:0] _5972;
    wire [15:0] _5973;
    wire [15:0] _5974;
    wire _5947;
    wire _5207;
    wire _5206;
    wire _5205;
    wire _5204;
    wire _5203;
    wire _5202;
    wire _5201;
    wire _5197;
    wire _5196;
    wire _5195;
    wire _5194;
    wire _5193;
    wire _5192;
    wire _5191;
    wire [7:0] _2844;
    wire [7:0] _2843;
    wire [7:0] _2842;
    wire [7:0] _2841;
    wire [7:0] _2840;
    wire [7:0] _2839;
    wire [7:0] _2838;
    wire [7:0] _2837;
    wire [7:0] _2836;
    wire [7:0] _2835;
    wire [7:0] _2834;
    wire [7:0] _2833;
    wire [7:0] _2832;
    wire [7:0] _2831;
    wire [7:0] _2830;
    wire [7:0] _2829;
    reg [11:0] _2320;
    wire [11:0] _2483;
    wire [11:0] _5682;
    wire [11:0] _5683;
    wire [11:0] _201;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2484;
    wire [11:0] _2480;
    wire [11:0] _5684;
    wire [11:0] _5685;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2481;
    wire [11:0] _5686;
    wire [11:0] _203;
    reg [11:0] _2319;
    wire [11:0] _2482;
    wire [11:0] _2485;
    wire [11:0] _2486;
    wire [3:0] _5687;
    wire [3:0] _204;
    reg [3:0] _2828;
    reg [7:0] _2845;
    wire [7:0] _5691;
    wire [7:0] _205;
    reg [7:0] _5690;
    wire [7:0] _206;
    wire _5184;
    wire _5185;
    wire [7:0] _5186;
    wire _207;
    wire _3814;
    wire _3812;
    wire _3813;
    wire _3815;
    wire [7:0] _5188;
    wire [6:0] _5698;
    wire [7:0] _5699;
    wire [6:0] _5696;
    wire [7:0] _5697;
    wire [7:0] _5700;
    wire [7:0] _5701;
    wire [7:0] _5702;
    wire [7:0] _5703;
    wire [7:0] _5704;
    wire [7:0] _5692;
    wire [7:0] _5693;
    wire [7:0] _5694;
    wire [7:0] _5695;
    wire [7:0] _5705;
    wire [7:0] _208;
    reg [7:0] g_byte;
    wire [7:0] _5189;
    wire _5190;
    wire [7:0] _5198;
    wire _5183;
    wire [7:0] _5199;
    wire _5200;
    wire [2:0] _5713;
    wire [2:0] _5714;
    wire [2:0] _5715;
    wire [2:0] _5716;
    wire [2:0] _5717;
    wire [2:0] _5707;
    wire [2:0] _5708;
    wire [2:0] _5709;
    wire [2:0] _5710;
    wire [2:0] _5711;
    wire [2:0] _5718;
    wire [2:0] _5720;
    wire [2:0] _209;
    reg [2:0] g_bitpos;
    reg _5208;
    wire _5017;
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
    wire [7:0] _210;
    reg [7:0] _5723;
    wire _5746;
    wire _5747;
    wire [4:0] _5742;
    wire _5744;
    wire _5739;
    wire _5741;
    wire _5745;
    wire _5748;
    wire [7:0] _5749;
    wire [7:0] _5750;
    wire [7:0] _211;
    reg [7:0] _5738;
    wire _5761;
    wire _5762;
    wire [4:0] _5757;
    wire _5759;
    wire _5754;
    wire _5756;
    wire _5760;
    wire _5763;
    wire [7:0] _5764;
    wire [7:0] _5765;
    wire [7:0] _212;
    reg [7:0] _5753;
    wire _5776;
    wire _5777;
    wire [4:0] _5772;
    wire _5774;
    wire _5769;
    wire _5771;
    wire _5775;
    wire _5778;
    wire [7:0] _5779;
    wire [7:0] _5780;
    wire [7:0] _213;
    reg [7:0] _5768;
    wire [31:0] _5941;
    wire [30:0] _5934;
    wire [31:0] _5936;
    wire _5927;
    wire _5928;
    wire [31:0] _5930;
    wire [30:0] _5924;
    wire [31:0] _5926;
    wire [31:0] _5931;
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
    wire [7:0] _214;
    reg [7:0] _5663;
    wire [5:0] _5664;
    wire [5:0] _5920;
    wire _5921;
    wire _5922;
    wire [9:0] _5915;
    wire _5917;
    wire _5918;
    wire _5800;
    wire _5801;
    wire [4:0] _5796;
    wire _5798;
    wire _5793;
    wire _5795;
    wire _5799;
    wire _5802;
    wire [7:0] _5803;
    wire [7:0] _5804;
    wire [7:0] _215;
    reg [7:0] _2205;
    wire _4923;
    wire _5914;
    wire _5919;
    wire _5923;
    wire [31:0] _5932;
    wire [31:0] _5933;
    wire _5815;
    wire _5816;
    wire [4:0] _5811;
    wire _5813;
    wire _5808;
    wire _5810;
    wire _5814;
    wire _5817;
    wire [7:0] _5818;
    wire [7:0] _5819;
    wire [7:0] _216;
    reg [7:0] _5807;
    wire [5:0] _5834;
    wire [5:0] _5829;
    wire [5:0] _5830;
    wire [5:0] _5831;
    wire [5:0] _5832;
    wire [5:0] _5823;
    wire [5:0] _5824;
    wire [5:0] _5825;
    wire [5:0] _5826;
    wire [5:0] _5827;
    wire [5:0] _5833;
    wire [5:0] _5835;
    wire [5:0] _5837;
    wire [5:0] _217;
    reg [5:0] g_left;
    wire _2248;
    wire _2249;
    wire _5010;
    wire _5009;
    wire _5011;
    wire _5012;
    wire [31:0] _5937;
    wire _2175;
    wire [31:0] _5938;
    wire [31:0] _5939;
    wire _5848;
    wire _5849;
    wire [4:0] _5844;
    wire _5846;
    wire _5841;
    wire _5843;
    wire _5847;
    wire _5850;
    wire [7:0] _5851;
    wire [7:0] _5852;
    wire [7:0] _218;
    reg [7:0] _5840;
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
    wire [7:0] _219;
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
    wire [7:0] _220;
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
    wire [7:0] _221;
    reg [7:0] _5885;
    wire [31:0] _5907;
    wire _5904;
    wire _5905;
    wire [31:0] _5908;
    wire [30:0] _5901;
    wire [31:0] _5903;
    wire [31:0] _5909;
    wire [30:0] _5898;
    wire [31:0] _5900;
    wire [31:0] _5910;
    wire [31:0] _5911;
    wire [31:0] _5912;
    wire [31:0] _5913;
    wire [31:0] _5940;
    wire [31:0] _5942;
    wire [31:0] _5944;
    wire [31:0] _222;
    reg [31:0] g_crc;
    wire _5016;
    wire _5018;
    wire _5209;
    wire _5210;
    wire _5945;
    wire _5946;
    wire _5948;
    wire _5950;
    wire _223;
    reg g_last;
    wire _3915;
    wire _3912;
    wire _3916;
    wire _5952;
    wire _5953;
    wire _5954;
    wire _5956;
    wire _224;
    reg g_prev;
    wire _3909;
    wire _5957;
    wire _5958;
    wire _225;
    reg _3905;
    wire _3901;
    wire _5960;
    wire _5962;
    wire _5964;
    wire _226;
    reg _3899;
    wire _3895;
    wire _3896;
    wire _3900;
    wire _3902;
    wire _3906;
    wire _3894;
    wire _3910;
    wire _3917;
    wire _3918;
    wire _3919;
    wire [15:0] _5975;
    wire [15:0] _5966;
    wire [15:0] _5967;
    wire [15:0] _5968;
    wire [15:0] _5969;
    wire [15:0] _5970;
    wire [15:0] _5976;
    wire [15:0] _5978;
    wire [15:0] _227;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2243;
    wire _2250;
    wire [2:0] _5995;
    wire [2:0] _5996;
    wire [2:0] _6014;
    wire [2:0] _6016;
    wire [2:0] _228;
    reg [2:0] g_run;
    wire _2173;
    wire _6024;
    wire _6025;
    wire [4:0] _6020;
    wire _6022;
    wire _6017;
    wire _6019;
    wire _6023;
    wire _6026;
    wire [7:0] _6027;
    wire [7:0] _6028;
    wire [7:0] _229;
    reg [7:0] _2164;
    wire [1:0] _2165;
    wire _2167;
    wire _2168;
    wire _2174;
    wire _3806;
    wire _3807;
    wire _3810;
    wire _2157;
    wire _2158;
    reg _2154;
    wire _2155;
    wire _2147;
    wire _2146;
    wire _2145;
    wire _2144;
    wire _2143;
    wire _2142;
    wire _2141;
    wire _2140;
    wire [2:0] _2139;
    reg _2148;
    reg _2151;
    wire _2156;
    wire _2138;
    wire _2159;
    wire _2238;
    wire _2235;
    wire _2107;
    wire [17:0] _2084;
    wire [18:0] _2078;
    reg [18:0] _2081;
    wire _2082;
    wire _2083;
    wire [18:0] _2085;
    wire [17:0] _2076;
    wire _2074;
    wire _2075;
    wire [18:0] _2077;
    wire _2086;
    wire [17:0] _2071;
    wire _2066;
    wire _2065;
    wire _2067;
    wire [16:0] _2061;
    wire _2054;
    wire [1:0] _2055;
    wire [3:0] _2056;
    wire [7:0] _2057;
    wire [15:0] _2058;
    wire [16:0] _2059;
    wire [16:0] _2052;
    wire [16:0] _2060;
    wire _2045;
    wire _6109;
    wire _6106;
    wire _6107;
    wire _6108;
    wire _2110;
    wire _2111;
    wire [15:0] _2051;
    wire [15:0] _6092;
    wire [15:0] _6093;
    wire [15:0] _6094;
    wire [15:0] _6096;
    wire [15:0] _6098;
    wire _6075;
    wire [16:0] _6067;
    reg [16:0] _6070;
    wire [16:0] _6061;
    wire [16:0] _6063;
    reg [16:0] _6066;
    wire _6039;
    wire _6040;
    wire [4:0] _6035;
    wire _6037;
    wire _6032;
    wire _6034;
    wire _6038;
    wire _6041;
    wire [7:0] _6042;
    wire [7:0] _6043;
    wire [7:0] _230;
    reg [7:0] _6031;
    wire [8:0] _6079;
    wire [7:0] _6081;
    wire [7:0] _6082;
    wire [7:0] _6083;
    wire [7:0] _6085;
    wire [7:0] _231;
    reg [7:0] _6052;
    wire [8:0] _6078;
    wire [8:0] _6080;
    wire _6086;
    wire _6087;
    wire _6088;
    wire _6090;
    wire _232;
    reg g_extra_0;
    wire [16:0] _6071;
    wire [16:0] _6057;
    wire _6072;
    wire _2113;
    wire _2114;
    wire _6055;
    wire _6054;
    wire _6056;
    wire _6073;
    wire _6076;
    wire _6053;
    wire _6077;
    wire [15:0] _6100;
    wire _6048;
    wire _6045;
    wire _6044;
    wire _6046;
    wire _6047;
    wire _6049;
    wire [15:0] _6101;
    wire [15:0] _6103;
    wire [15:0] _233;
    reg [15:0] g_ph;
    wire _2109;
    wire _2039;
    wire _2038;
    wire _2037;
    wire _2036;
    wire _2035;
    wire _2034;
    wire _2033;
    wire _2032;
    reg _2040;
    reg _2043;
    wire _2044;
    wire _2063;
    wire _2064;
    wire _2112;
    wire [17:0] _2103;
    wire _2101;
    wire _2102;
    wire [18:0] _2104;
    wire [17:0] _2099;
    wire [14:0] _2090;
    wire [15:0] _2091;
    reg [15:0] _2094;
    wire [18:0] _2096;
    wire _2097;
    wire _2098;
    wire [18:0] _2100;
    wire _2105;
    wire _6104;
    wire _6105;
    wire _6110;
    wire _6112;
    wire _234;
    reg g_hoff;
    wire _2046;
    wire [16:0] _2062;
    wire [18:0] _2068;
    wire _2069;
    wire _2070;
    wire [18:0] _2072;
    wire [17:0] _2027;
    wire [18:0] _2020;
    wire _6120;
    wire _6121;
    wire [4:0] _6116;
    wire _6118;
    wire _6113;
    wire _6115;
    wire _6119;
    wire _6122;
    wire [7:0] _6123;
    wire [7:0] _6124;
    wire [7:0] _235;
    reg [7:0] _2011;
    wire _6132;
    wire _6133;
    wire [4:0] _6128;
    wire _6130;
    wire _6125;
    wire _6127;
    wire _6131;
    wire _6134;
    wire [7:0] _6135;
    wire [7:0] _6136;
    wire [7:0] _236;
    reg [7:0] _2008;
    wire [15:0] _2012;
    wire [14:0] _2013;
    wire [15:0] _2014;
    wire [18:0] _2015;
    wire [16:0] _2016;
    wire [18:0] _2018;
    wire [18:0] _2021;
    reg [18:0] _2024;
    wire _2025;
    wire _2026;
    wire [18:0] _2028;
    wire _2073;
    wire _2087;
    wire _783;
    wire _2002;
    wire _2001;
    wire _2003;
    wire _2088;
    wire _2106;
    wire _2108;
    wire _2234;
    wire _2236;
    wire _2239;
    wire [1:0] _1995;
    wire _1997;
    wire _1998;
    wire _1999;
    wire _1991;
    reg _1988;
    wire _1981;
    wire _1980;
    wire _1979;
    wire _1978;
    wire _1977;
    wire _1976;
    wire _1975;
    wire _1974;
    wire _6144;
    wire _6145;
    wire [4:0] _6140;
    wire _6142;
    wire _6137;
    wire _6139;
    wire _6143;
    wire _6146;
    wire [7:0] _6147;
    wire [7:0] _6148;
    wire [7:0] _237;
    reg [7:0] _1972;
    wire [2:0] _1973;
    reg _1982;
    reg _1985;
    wire _1989;
    wire _1990;
    wire _1992;
    wire _2000;
    wire _2240;
    wire _1969;
    wire _2241;
    wire _2232;
    wire _6387;
    wire _2430;
    wire _6219;
    wire _6220;
    wire _6216;
    wire _6217;
    wire _6221;
    wire _6223;
    wire _1579;
    wire [11:0] _6174;
    wire [11:0] _6175;
    wire [11:0] _6176;
    wire [11:0] _6177;
    wire [11:0] _6163;
    wire [11:0] _6164;
    wire [11:0] _6178;
    wire [11:0] _238;
    reg [11:0] _6158;
    wire [11:0] _6182;
    wire [11:0] _6183;
    wire [7:0] _6159;
    wire [15:0] _6160;
    wire [11:0] _6161;
    wire [11:0] _6179;
    wire [11:0] _6180;
    wire [11:0] _6181;
    wire [11:0] _6184;
    wire [11:0] _239;
    reg [11:0] _1566;
    wire [12:0] _1567;
    wire _1573;
    wire _1574;
    wire _6190;
    wire _6191;
    wire _6186;
    wire _6188;
    wire _6192;
    wire _240;
    reg _1563;
    wire _6196;
    wire _241;
    reg _6195;
    wire _6197;
    wire _6198;
    wire _242;
    reg _2822;
    wire _6199;
    wire _243;
    wire _1575;
    wire _1576;
    wire _1577;
    wire _6203;
    wire _6204;
    wire _6201;
    wire _6205;
    wire _244;
    reg _6171;
    wire _6172;
    wire _6167;
    wire _6165;
    wire _6168;
    wire _6173;
    wire _6212;
    wire _6213;
    wire _1552;
    wire _1553;
    wire _6208;
    wire _6154;
    wire _6150;
    wire _6151;
    wire _6152;
    wire _6155;
    wire _6210;
    wire _6214;
    wire _245;
    reg _1560;
    wire _1578;
    wire _1580;
    wire _6225;
    wire _6227;
    wire _246;
    reg _2467;
    wire _2462;
    wire _2463;
    wire _2459;
    wire _2460;
    wire _2461;
    wire _2464;
    wire f_pkt_gh;
    wire _6367;
    wire _6365;
    wire _6359;
    wire _2454;
    wire _2455;
    wire _1951;
    wire _1952;
    wire [12:0] _1946;
    wire _6235;
    wire _6236;
    wire [4:0] _6231;
    wire _6233;
    wire _6228;
    wire _6230;
    wire _6234;
    wire _6237;
    wire [7:0] _6238;
    wire [7:0] _6239;
    wire [7:0] _247;
    reg [7:0] _1942;
    wire _6247;
    wire _6248;
    wire [4:0] _6243;
    wire _6245;
    wire _6240;
    wire _6242;
    wire _6246;
    wire _6249;
    wire [7:0] _6250;
    wire [7:0] _6251;
    wire [7:0] _248;
    reg [7:0] _1939;
    wire [15:0] _1943;
    wire [11:0] _1944;
    wire [12:0] _1945;
    wire [12:0] f_pkt_addr1;
    wire _1948;
    wire _1949;
    wire _6259;
    wire _6260;
    wire [4:0] _6255;
    wire _6257;
    wire _6252;
    wire _6254;
    wire _6258;
    wire _6261;
    wire [7:0] _6262;
    wire [7:0] _6263;
    wire [7:0] _249;
    reg [7:0] _1933;
    wire [15:0] _1934;
    wire [11:0] _1935;
    wire [11:0] _6277;
    wire [11:0] _6274;
    wire _6272;
    wire [11:0] _6275;
    wire _1924;
    wire f_pkt_wr1;
    wire _6265;
    wire _6267;
    wire _6269;
    wire _250;
    reg f_pkt_wv1;
    wire _1903;
    wire _1926;
    wire _1898;
    wire _1892;
    wire [2:0] _1886;
    wire _1881;
    wire g_tx_bit_0;
    wire _1882;
    wire _1883;
    wire _1884;
    wire [2:0] _1887;
    wire _1889;
    wire _1890;
    wire _1851;
    wire _1891;
    wire _1893;
    reg _1896;
    wire _1844;
    wire g_rx_push;
    reg g_push_r;
    wire _1897;
    wire f_pkt_push1;
    wire _1927;
    wire f_pkt_acc1;
    wire [11:0] _6278;
    wire [11:0] _6280;
    wire [11:0] _251;
    reg [11:0] _1930;
    wire _1936;
    wire _1950;
    wire _1953;
    wire _6287;
    wire _6289;
    wire _6291;
    wire _252;
    reg _2450;
    wire _2451;
    wire _2446;
    wire _6293;
    wire _6295;
    wire _253;
    reg _2439;
    wire _2435;
    wire _2436;
    wire _2440;
    wire _2442;
    wire _2447;
    wire _2452;
    wire f_pkt_tx_req1;
    wire _2456;
    wire _2303;
    wire _2304;
    wire [12:0] _2298;
    wire _6303;
    wire _6304;
    wire [4:0] _6299;
    wire _6301;
    wire _6296;
    wire _6298;
    wire _6302;
    wire _6305;
    wire [7:0] _6306;
    wire [7:0] _6307;
    wire [7:0] _254;
    reg [7:0] _2294;
    wire _6315;
    wire _6316;
    wire [4:0] _6311;
    wire _6313;
    wire _6308;
    wire _6310;
    wire _6314;
    wire _6317;
    wire [7:0] _6318;
    wire [7:0] _6319;
    wire [7:0] _255;
    reg [7:0] _2291;
    wire [15:0] _2295;
    wire [11:0] _2296;
    wire [12:0] _2297;
    wire [12:0] f_pkt_addr0;
    wire _2300;
    wire _2301;
    wire _6327;
    wire _6328;
    wire [4:0] _6323;
    wire _6325;
    wire _6320;
    wire _6322;
    wire _6326;
    wire _6329;
    wire [7:0] _6330;
    wire [7:0] _6331;
    wire [7:0] _256;
    reg [7:0] _2285;
    wire [15:0] _2286;
    wire [11:0] _2287;
    wire [11:0] _6339;
    wire [11:0] _6336;
    wire _6334;
    wire [11:0] _6337;
    wire [11:0] _6340;
    wire [11:0] _6342;
    wire [11:0] _257;
    reg [11:0] _2282;
    wire _2288;
    wire _2302;
    wire _2305;
    wire _2425;
    wire _2420;
    wire _2415;
    wire _6350;
    wire _6352;
    wire _258;
    reg _2413;
    wire _2409;
    wire _2410;
    wire _2414;
    wire _2416;
    wire _2421;
    wire _2426;
    wire f_pkt_tx_req0;
    wire _2432;
    wire _2433;
    wire _2434;
    wire f_pkt_g1;
    wire [1:0] _6355;
    wire [1:0] _6357;
    wire [1:0] _259;
    reg [1:0] _1922;
    wire _2276;
    wire _1918;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2274;
    wire _2278;
    wire _2269;
    wire f_pkt_push0;
    wire _2279;
    wire f_pkt_acc0;
    wire _6361;
    wire _6363;
    wire _260;
    reg f_pkt_wv0;
    wire _2428;
    wire _2429;
    wire _6364;
    wire _6366;
    wire _6368;
    wire _6370;
    wire _261;
    reg _1906;
    wire _2407;
    wire _1908;
    wire f_fetch_rd;
    wire _1910;
    wire _1917;
    wire _2406;
    wire _2408;
    wire f_pkt_g0;
    wire _6371;
    wire _6373;
    wire _6375;
    wire _262;
    reg _2424;
    wire _6380;
    wire _6376;
    wire _6377;
    wire _6378;
    wire _6382;
    wire _6333;
    wire _6384;
    wire _6346;
    wire _6344;
    wire _6347;
    wire _6348;
    wire _6386;
    wire _263;
    reg _2419;
    wire _6388;
    wire _264;
    wire _2227;
    wire _6396;
    wire _6397;
    wire [4:0] _6392;
    wire _6394;
    wire _6389;
    wire _6391;
    wire _6395;
    wire _6398;
    wire [7:0] _6399;
    wire [7:0] _6400;
    wire [7:0] _265;
    reg [7:0] _2225;
    wire _2226;
    wire _2228;
    wire _1994;
    wire _2229;
    wire _2230;
    wire _2231;
    wire _2233;
    wire _2242;
    wire _3811;
    wire _3817;
    wire _3821;
    wire _3838;
    wire _3803;
    wire _3801;
    wire _3804;
    wire _6401;
    wire _6402;
    wire _266;
    wire _6404;
    wire [4:0] _6407;
    wire [4:0] _267;
    reg [4:0] _4353;
    reg [8:0] _4563;
    wire [7:0] _4564;
    wire _5241;
    wire _5242;
    wire [7:0] _5243;
    wire _268;
    wire _3830;
    wire _3828;
    wire _3829;
    wire _3831;
    wire [7:0] _5245;
    wire [6:0] _6414;
    wire [7:0] _6415;
    wire [6:0] _6412;
    wire [7:0] _6413;
    wire [7:0] _6416;
    wire [7:0] _6417;
    wire [7:0] _6418;
    wire [7:0] _6419;
    wire [7:0] _6420;
    wire [7:0] _6408;
    wire [7:0] _6409;
    wire [7:0] _6410;
    wire [7:0] _6411;
    wire [7:0] _6421;
    wire [7:0] _269;
    reg [7:0] g_byte_0;
    wire [7:0] _5246;
    wire _5247;
    wire [7:0] _5255;
    wire _5240;
    wire [7:0] _5256;
    wire _5257;
    wire [2:0] _6429;
    wire [5:0] _1835;
    wire [5:0] _1831;
    wire _1836;
    wire _1837;
    wire [9:0] _1827;
    wire _1829;
    wire _1830;
    wire _1838;
    wire _1839;
    wire [2:0] _6430;
    wire [2:0] _6431;
    wire [2:0] _6432;
    wire [2:0] _6433;
    wire [2:0] _6423;
    wire [2:0] _6424;
    wire [2:0] _6425;
    wire [2:0] _6426;
    wire [2:0] _6427;
    wire [2:0] _6434;
    wire [2:0] _6436;
    wire [2:0] _270;
    reg [2:0] g_bitpos_0;
    reg _5265;
    wire _4877;
    wire _6447;
    wire _6448;
    wire [4:0] _6443;
    wire _6445;
    wire _6440;
    wire _6442;
    wire _6446;
    wire _6449;
    wire [7:0] _6450;
    wire [7:0] _6451;
    wire [7:0] _271;
    reg [7:0] _6439;
    wire _6462;
    wire _6463;
    wire [4:0] _6458;
    wire _6460;
    wire _6455;
    wire _6457;
    wire _6461;
    wire _6464;
    wire [7:0] _6465;
    wire [7:0] _6466;
    wire [7:0] _272;
    reg [7:0] _6454;
    wire _6477;
    wire _6478;
    wire [4:0] _6473;
    wire _6475;
    wire _6470;
    wire _6472;
    wire _6476;
    wire _6479;
    wire [7:0] _6480;
    wire [7:0] _6481;
    wire [7:0] _273;
    reg [7:0] _6469;
    wire _6492;
    wire _6493;
    wire [4:0] _6488;
    wire _6490;
    wire _6485;
    wire _6487;
    wire _6491;
    wire _6494;
    wire [7:0] _6495;
    wire [7:0] _6496;
    wire [7:0] _274;
    reg [7:0] _6484;
    wire [31:0] _6657;
    wire [30:0] _6650;
    wire [31:0] _6652;
    wire _6643;
    wire _6644;
    wire [31:0] _6646;
    wire [30:0] _6640;
    wire [31:0] _6642;
    wire [31:0] _6647;
    wire _6504;
    wire _6505;
    wire [4:0] _6500;
    wire _6502;
    wire _6497;
    wire _6499;
    wire _6503;
    wire _6506;
    wire [7:0] _6507;
    wire [7:0] _6508;
    wire [7:0] _275;
    reg [7:0] _5428;
    wire [5:0] _5429;
    wire [5:0] _6636;
    wire _6637;
    wire _6638;
    wire [9:0] _6631;
    wire _6633;
    wire _6634;
    wire _6516;
    wire _6517;
    wire [4:0] _6512;
    wire _6514;
    wire _6509;
    wire _6511;
    wire _6515;
    wire _6518;
    wire [7:0] _6519;
    wire [7:0] _6520;
    wire [7:0] _276;
    reg [7:0] _1834;
    wire _4777;
    wire _6630;
    wire _6635;
    wire _6639;
    wire [31:0] _6648;
    wire _1805;
    wire _1826;
    wire [31:0] _6649;
    wire _6531;
    wire _6532;
    wire [4:0] _6527;
    wire _6529;
    wire _6524;
    wire _6526;
    wire _6530;
    wire _6533;
    wire [7:0] _6534;
    wire [7:0] _6535;
    wire [7:0] _277;
    reg [7:0] _6523;
    wire [5:0] _6550;
    wire [5:0] _6545;
    wire [5:0] _6546;
    wire [5:0] _6547;
    wire [5:0] _6548;
    wire [5:0] _6539;
    wire [5:0] _6540;
    wire [5:0] _6541;
    wire [5:0] _6542;
    wire [5:0] _6543;
    wire [5:0] _6549;
    wire [5:0] _6551;
    wire [5:0] _6553;
    wire [5:0] _278;
    reg [5:0] g_left_0;
    wire _1877;
    wire _1878;
    wire _4870;
    wire _4869;
    wire _4871;
    wire _4872;
    wire [31:0] _6653;
    wire _1804;
    wire [31:0] _6654;
    wire [31:0] _6655;
    wire _6564;
    wire _6565;
    wire [4:0] _6560;
    wire _6562;
    wire _6557;
    wire _6559;
    wire _6563;
    wire _6566;
    wire [7:0] _6567;
    wire [7:0] _6568;
    wire [7:0] _279;
    reg [7:0] _6556;
    wire _6579;
    wire _6580;
    wire [4:0] _6575;
    wire _6577;
    wire _6572;
    wire _6574;
    wire _6578;
    wire _6581;
    wire [7:0] _6582;
    wire [7:0] _6583;
    wire [7:0] _280;
    reg [7:0] _6571;
    wire _6594;
    wire _6595;
    wire [4:0] _6590;
    wire _6592;
    wire _6587;
    wire _6589;
    wire _6593;
    wire _6596;
    wire [7:0] _6597;
    wire [7:0] _6598;
    wire [7:0] _281;
    reg [7:0] _6586;
    wire _6609;
    wire _6610;
    wire [4:0] _6605;
    wire _6607;
    wire _6602;
    wire _6604;
    wire _6608;
    wire _6611;
    wire [7:0] _6612;
    wire [7:0] _6613;
    wire [7:0] _282;
    reg [7:0] _6601;
    wire [31:0] _6623;
    wire _6620;
    wire _6621;
    wire [31:0] _6624;
    wire [30:0] _6617;
    wire [31:0] _6619;
    wire [31:0] _6625;
    wire [30:0] _6614;
    wire [31:0] _6616;
    wire [31:0] _6626;
    wire [31:0] _6627;
    wire [31:0] _6628;
    wire [31:0] _6629;
    wire [31:0] _6656;
    wire [31:0] _6658;
    wire [31:0] _6660;
    wire [31:0] _283;
    reg [31:0] g_crc_0;
    wire _4876;
    wire _4878;
    wire _5266;
    wire _5267;
    wire _6661;
    wire _6662;
    wire _6664;
    wire _6666;
    wire _284;
    reg g_last_0;
    wire _3972;
    wire _3969;
    wire _3973;
    wire _6668;
    wire _6669;
    wire _6670;
    wire _6672;
    wire _285;
    reg g_prev_0;
    wire _3966;
    wire _6673;
    wire _6674;
    wire _286;
    reg _3962;
    wire _3958;
    wire _6676;
    wire _6678;
    wire _6680;
    wire _287;
    reg _3956;
    wire _3952;
    wire _3953;
    wire _3957;
    wire _3959;
    wire _3963;
    wire _3951;
    wire _3967;
    wire _3974;
    wire _3975;
    wire _3976;
    wire [15:0] _6691;
    wire [15:0] _6682;
    wire [15:0] _6683;
    wire [15:0] _6684;
    wire [15:0] _6685;
    wire [15:0] _6686;
    wire [15:0] _6692;
    wire [15:0] _6694;
    wire [15:0] _288;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1872;
    wire _1879;
    wire [2:0] _6711;
    wire [2:0] _6712;
    wire [2:0] _6730;
    wire [2:0] _6732;
    wire [2:0] _289;
    reg [2:0] g_run_0;
    wire _1802;
    wire _6740;
    wire _6741;
    wire [4:0] _6736;
    wire _6738;
    wire _6733;
    wire _6735;
    wire _6739;
    wire _6742;
    wire [7:0] _6743;
    wire [7:0] _6744;
    wire [7:0] _290;
    reg [7:0] _1793;
    wire [1:0] _1794;
    wire _1796;
    wire _1797;
    wire _1803;
    wire _3822;
    wire _3823;
    wire _3826;
    wire _1786;
    wire _1787;
    reg _1783;
    wire _1784;
    wire _1776;
    wire _1775;
    wire _1774;
    wire _1773;
    wire _1772;
    wire _1771;
    wire _1770;
    wire _1769;
    wire [2:0] _1768;
    reg _1777;
    reg _1780;
    wire _1785;
    wire _1767;
    wire _1788;
    wire _1867;
    wire _1742;
    wire _1743;
    wire _1864;
    wire _1863;
    wire _1865;
    wire _1868;
    wire _1869;
    wire _1870;
    wire _1861;
    wire _1860;
    wire _1862;
    wire _1871;
    wire _3827;
    wire _3833;
    wire _6745;
    wire _6746;
    wire _6747;
    wire _6751;
    wire _6271;
    wire _6753;
    wire _6284;
    wire _6282;
    wire _6285;
    wire _6286;
    wire _6755;
    wire _291;
    reg _2445;
    wire _6757;
    wire _292;
    wire _1856;
    wire _6765;
    wire _6766;
    wire [4:0] _6761;
    wire _6763;
    wire _6758;
    wire _6760;
    wire _6764;
    wire _6767;
    wire [7:0] _6768;
    wire [7:0] _6769;
    wire [7:0] _293;
    reg [7:0] _1854;
    wire _1855;
    wire _1857;
    wire _1858;
    wire _1859;
    wire _5310;
    wire _5309;
    wire _5311;
    wire _5312;
    wire _5314;
    wire [15:0] _6780;
    wire [15:0] _6782;
    wire [15:0] _294;
    reg [15:0] g_ph_0;
    wire _1738;
    wire _1668;
    wire _1667;
    wire _1666;
    wire _1665;
    wire _1664;
    wire _1663;
    wire _1662;
    wire [7:0] _296;
    reg [7:0] _1660;
    wire _1661;
    reg _1669;
    reg _1672;
    wire _1673;
    wire _1692;
    wire _1693;
    wire _1741;
    wire [17:0] _1732;
    wire _1730;
    wire _1731;
    wire [18:0] _1733;
    wire [17:0] _1728;
    wire [14:0] _1719;
    wire [15:0] _1720;
    reg [15:0] _1723;
    wire [18:0] _1725;
    wire _1726;
    wire _1727;
    wire [18:0] _1729;
    wire _1734;
    wire _6783;
    wire _6784;
    wire _6789;
    wire _6791;
    wire _297;
    reg g_hoff_0;
    wire _1675;
    wire [16:0] _1691;
    wire [18:0] _1697;
    wire _1698;
    wire _1699;
    wire [18:0] _1701;
    wire [17:0] _1653;
    wire [18:0] _1646;
    wire _6799;
    wire _6800;
    wire [4:0] _6795;
    wire _6797;
    wire _6792;
    wire _6794;
    wire _6798;
    wire _6801;
    wire [7:0] _6802;
    wire [7:0] _6803;
    wire [7:0] _298;
    reg [7:0] _1637;
    wire _6811;
    wire _6812;
    wire [4:0] _6807;
    wire _6809;
    wire _6804;
    wire _6806;
    wire _6810;
    wire _6813;
    wire [7:0] _6814;
    wire [7:0] _6815;
    wire [7:0] _299;
    reg [7:0] _1634;
    wire [15:0] _1638;
    wire [14:0] _1639;
    wire [15:0] _1640;
    wire [18:0] _1641;
    wire [16:0] _1642;
    wire [18:0] _1644;
    wire [18:0] _1647;
    reg [18:0] _1650;
    wire _1651;
    wire _1652;
    wire [18:0] _1654;
    wire _1702;
    wire _1716;
    wire _797;
    wire _1628;
    wire _1627;
    wire _1629;
    wire _1717;
    wire _1735;
    wire _1737;
    wire _1763;
    wire [1:0] _1621;
    wire _1623;
    wire _1624;
    wire _1625;
    wire _1617;
    reg _1614;
    wire _1607;
    wire _1606;
    wire _1605;
    wire _1604;
    wire _1603;
    wire _1602;
    wire _1601;
    wire _1600;
    wire _6823;
    wire _6824;
    wire [4:0] _6819;
    wire _6821;
    wire _6816;
    wire _6818;
    wire _6822;
    wire _6825;
    wire [7:0] _6826;
    wire [7:0] _6827;
    wire [7:0] _300;
    reg [7:0] _1598;
    wire [2:0] _1599;
    reg _1608;
    reg _1611;
    wire _1615;
    wire _1616;
    wire _1618;
    wire _1626;
    wire _1766;
    wire _1595;
    wire _1789;
    wire _6835;
    wire _6836;
    wire [4:0] _6831;
    wire _6833;
    wire _6828;
    wire _6830;
    wire _6834;
    wire _6837;
    wire [7:0] _6838;
    wire [7:0] _6839;
    wire [7:0] _301;
    reg [7:0] _1592;
    wire _1593;
    wire _1589;
    wire _1594;
    wire _1790;
    wire [1:0] _6901;
    wire _1850;
    wire [1:0] _6903;
    wire _6537;
    wire [1:0] _6910;
    wire _3928;
    wire [1:0] _6917;
    wire _3671;
    wire _3672;
    wire [1:0] _6919;
    wire [1:0] _302;
    reg [1:0] g_mode;
    wire _1620;
    wire _2441;
    wire [1:0] _6920;
    wire [1:0] _303;
    wire _6928;
    wire _6929;
    wire [4:0] _6924;
    wire _6926;
    wire _6921;
    wire _6923;
    wire _6927;
    wire _6930;
    wire [7:0] _6931;
    wire _4085;
    wire _4086;
    wire [7:0] _6932;
    wire [7:0] _304;
    reg [7:0] _1966;
    wire _1967;
    wire _3872;
    wire _3873;
    wire _3875;
    wire _3877;
    wire _3881;
    wire _3882;
    wire _3885;
    wire [1:0] _6946;
    wire [1:0] _6998;
    wire _2221;
    wire [1:0] _7000;
    wire _5821;
    wire [1:0] _7007;
    wire _3871;
    wire [1:0] _7014;
    wire [2:0] _2559;
    wire [2:0] _2558;
    wire [2:0] _2557;
    wire [2:0] _2556;
    reg [2:0] f_w_tx_pin;
    wire _2552;
    wire _2551;
    wire _2550;
    wire _2549;
    reg _2553;
    wire _6933;
    wire _6934;
    wire [2:0] _6936;
    wire [2:0] _305;
    wire _3629;
    wire _3630;
    wire [1:0] _7016;
    wire [1:0] _306;
    reg [1:0] g_mode_0;
    wire _1963;
    wire _1968;
    wire _2161;
    wire _2176;
    wire _2197;
    wire _2210;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2268;
    wire _3622;
    wire _5113;
    wire _7018;
    wire [7:0] _7019;
    wire [7:0] _7020;
    wire [7:0] _307;
    reg [7:0] _1391;
    wire _3623;
    wire _5114;
    wire _308;
    wire _4367;
    wire _4369;
    wire _7021;
    wire [5:0] _7027;
    reg [5:0] _7030;
    wire [5:0] _309;
    wire f_tx_empty;
    wire _7037;
    wire _7039;
    wire _7034;
    wire [1:0] _3798;
    wire [1:0] _3796;
    wire [1:0] _3795;
    wire [1:0] _3794;
    wire [1:0] _3793;
    reg [1:0] _3797;
    wire [1:0] f_a_tx_op;
    wire _7032;
    wire _7035;
    wire _7036;
    wire _7040;
    wire _310;
    reg f_tx_last;
    wire _1002;
    wire _1001;
    wire _1003;
    wire _1004;
    wire _1005;
    wire [3:0] _999;
    reg _1006;
    wire _1007;
    wire [15:0] _994;
    wire _996;
    wire [15:0] _985;
    wire [16:0] _986;
    wire [16:0] _987;
    reg [16:0] _990;
    wire _991;
    wire _992;
    wire [15:0] _981;
    wire _983;
    wire [16:0] _974;
    wire [15:0] _932;
    wire [16:0] _933;
    wire [16:0] _975;
    reg [16:0] _978;
    wire [16:0] _930;
    wire _979;
    wire _980;
    wire _984;
    wire _993;
    wire [15:0] _7061;
    wire [15:0] _7055;
    wire _7051;
    wire _7052;
    wire _7053;
    wire [15:0] _7056;
    wire _7048;
    wire _7049;
    wire [15:0] _7062;
    wire [15:0] _7064;
    wire [15:0] _311;
    reg [15:0] _437;
    wire _1235;
    wire [2:0] _1237;
    wire _1232;
    wire [2:0] _1234;
    wire _1238;
    wire [2:0] _1239;
    wire _1227;
    wire [2:0] _1229;
    wire _1224;
    wire [2:0] _1226;
    wire _1230;
    wire [2:0] _1231;
    wire _1240;
    wire [2:0] _1241;
    wire _1217;
    wire [2:0] _1219;
    wire _1214;
    wire [2:0] _1216;
    wire _1220;
    wire [2:0] _1221;
    wire _1209;
    wire [2:0] _1211;
    wire [111:0] _1204;
    wire [7:0] _1205;
    wire _1206;
    wire [2:0] _1208;
    wire _1212;
    wire [2:0] _1213;
    wire _1222;
    wire [2:0] _1223;
    wire _1242;
    wire [2:0] _1243;
    reg [2:0] f_adjage3;
    wire _1108;
    wire [2:0] _1110;
    wire _1105;
    wire [2:0] _1107;
    wire _1111;
    wire [2:0] _1112;
    wire _1100;
    wire [2:0] _1102;
    wire _1097;
    wire [2:0] _1099;
    wire _1103;
    wire [2:0] _1104;
    wire _1113;
    wire [2:0] _1114;
    wire _1090;
    wire [2:0] _1092;
    wire _1087;
    wire [2:0] _1089;
    wire _1093;
    wire [2:0] _1094;
    wire _1082;
    wire [2:0] _1084;
    wire [111:0] _1074;
    wire [7:0] _1078;
    wire _1079;
    wire [2:0] _1081;
    wire _1085;
    wire [2:0] _1086;
    wire _1095;
    wire [2:0] _1096;
    wire _1115;
    wire [2:0] _1116;
    reg [2:0] f_adjage2;
    wire _965;
    wire [2:0] _967;
    wire _962;
    wire [2:0] _964;
    wire _968;
    wire [2:0] _969;
    wire _957;
    wire [2:0] _959;
    wire _954;
    wire [2:0] _956;
    wire _960;
    wire [2:0] _961;
    wire _970;
    wire [2:0] _971;
    wire _947;
    wire [2:0] _949;
    wire _944;
    wire [2:0] _946;
    wire _950;
    wire [2:0] _951;
    wire _939;
    wire [2:0] _941;
    wire [111:0] _931;
    wire [7:0] _935;
    wire _936;
    wire [2:0] _938;
    wire _942;
    wire [2:0] _943;
    wire _952;
    wire [2:0] _953;
    wire _972;
    wire [2:0] _973;
    reg [2:0] f_adjage1;
    wire [2:0] _696;
    wire [2:0] _693;
    wire _7066;
    wire [2:0] _7068;
    wire _7065;
    wire [2:0] _7069;
    wire [2:0] _312;
    reg [2:0] f_tage0;
    wire _688;
    wire _689;
    wire _683;
    wire _690;
    wire _691;
    wire [2:0] _694;
    wire _680;
    wire _681;
    wire _679;
    wire _682;
    wire [2:0] _697;
    wire _676;
    wire _677;
    wire [2:0] _698;
    wire _674;
    wire [2:0] _699;
    wire [2:0] _670;
    wire [2:0] _667;
    wire _7071;
    wire [2:0] _7073;
    wire _7070;
    wire [2:0] _7074;
    wire [2:0] _313;
    reg [2:0] f_tage1;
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
    wire _700;
    wire [2:0] _701;
    wire [2:0] _642;
    wire [2:0] _639;
    wire _7076;
    wire [2:0] _7078;
    wire _7075;
    wire [2:0] _7079;
    wire [2:0] _314;
    reg [2:0] f_tage2;
    wire _634;
    wire _635;
    wire _629;
    wire _636;
    wire _637;
    wire [2:0] _640;
    wire _626;
    wire _627;
    wire _625;
    wire _628;
    wire [2:0] _643;
    wire _622;
    wire _623;
    wire [2:0] _644;
    wire _620;
    wire [2:0] _645;
    wire [2:0] _616;
    wire [2:0] _613;
    wire _7081;
    wire [2:0] _7083;
    wire _7080;
    wire [2:0] _7084;
    wire [2:0] _315;
    reg [2:0] f_tage3;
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
    wire _646;
    wire [2:0] _647;
    wire _702;
    wire [2:0] _703;
    wire [2:0] _586;
    wire [2:0] _583;
    wire _7086;
    wire [2:0] _7088;
    wire _7085;
    wire [2:0] _7089;
    wire [2:0] _316;
    reg [2:0] f_tage4;
    wire _578;
    wire _579;
    wire _573;
    wire _580;
    wire _581;
    wire [2:0] _584;
    wire _570;
    wire _571;
    wire _569;
    wire _572;
    wire [2:0] _587;
    wire _566;
    wire _567;
    wire [2:0] _588;
    wire _564;
    wire [2:0] _589;
    wire [2:0] _560;
    wire [2:0] _557;
    wire _7091;
    wire [2:0] _7093;
    wire _7090;
    wire [2:0] _7094;
    wire [2:0] _317;
    reg [2:0] f_tage5;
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
    wire _590;
    wire [2:0] _591;
    wire [2:0] _532;
    wire [2:0] _529;
    wire _7096;
    wire [2:0] _7098;
    wire _7095;
    wire [2:0] _7099;
    wire [2:0] _318;
    reg [2:0] f_tage6;
    wire _524;
    wire _525;
    wire _519;
    wire _526;
    wire _527;
    wire [2:0] _530;
    wire _516;
    wire _517;
    wire _515;
    wire _518;
    wire [2:0] _533;
    wire _512;
    wire _513;
    wire [2:0] _534;
    wire _510;
    wire [2:0] _535;
    wire [2:0] _506;
    wire [2:0] _503;
    wire _7101;
    wire [2:0] _7103;
    wire _7100;
    wire [2:0] _7104;
    wire [2:0] _319;
    reg [2:0] f_tage7;
    wire _484;
    wire _485;
    wire _479;
    wire _486;
    wire _501;
    wire [2:0] _504;
    wire _476;
    wire _477;
    wire _475;
    wire _478;
    wire [2:0] _507;
    wire _472;
    wire _473;
    wire [2:0] _508;
    wire _7107;
    wire [127:0] _7108;
    wire _7105;
    wire [127:0] _7109;
    wire [127:0] _320;
    reg [127:0] _389;
    wire _461;
    wire _462;
    wire [127:0] _463;
    wire _7112;
    wire [127:0] _7113;
    wire _7110;
    wire [127:0] _7114;
    wire [127:0] _321;
    reg [127:0] _386;
    wire _457;
    wire _458;
    wire [127:0] _459;
    wire _7117;
    wire [127:0] _7118;
    wire _7115;
    wire [127:0] _7119;
    wire [127:0] _322;
    reg [127:0] _383;
    wire _453;
    wire _454;
    wire [127:0] _455;
    wire _449;
    wire _450;
    wire [127:0] _451;
    wire [511:0] _464;
    wire [111:0] _465;
    wire [7:0] _469;
    wire _470;
    wire [2:0] _509;
    wire _536;
    wire [2:0] _537;
    wire _592;
    wire [2:0] _593;
    wire _704;
    wire [2:0] _705;
    reg [2:0] f_adjage0;
    reg [2:0] _7058;
    wire [2:0] _7060;
    wire [15:0] _7134;
    wire [15:0] _7131;
    wire _7127;
    wire _7128;
    wire [8:0] _498;
    wire _499;
    wire [5:0] _496;
    wire [5:0] _495;
    wire _497;
    wire [8:0] _7120;
    wire [8:0] _7121;
    wire [8:0] _7123;
    wire [8:0] _323;
    reg [8:0] _491;
    wire [2:0] _492;
    wire _494;
    wire [1:0] _488;
    reg f_tick;
    wire _7129;
    wire [15:0] _7132;
    wire _7124;
    wire _7125;
    wire [15:0] _7135;
    wire [15:0] _7137;
    wire [15:0] _324;
    reg [15:0] _434;
    wire [1:0] _926;
    reg [15:0] _927;
    wire _929;
    wire _997;
    wire [1:0] _417;
    wire [3:0] _418;
    wire [7:0] _419;
    wire [111:0] _894;
    wire [7:0] f_chgmask3;
    wire [111:0] _888;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7160;
    wire [7:0] _7161;
    wire [7:0] _7162;
    wire [7:0] f_watch;
    wire [7:0] _7157;
    wire [7:0] _7158;
    wire [7:0] _7163;
    wire _7153;
    wire [3:0] _7146;
    wire _7148;
    wire _7143;
    wire _7144;
    wire _7141;
    wire _7139;
    wire _7140;
    wire _7142;
    wire _7145;
    wire _7149;
    wire _7154;
    wire _325;
    reg _7152;
    wire _7155;
    wire [7:0] _7164;
    reg [7:0] _7167;
    wire [7:0] f_kept;
    wire [7:0] _420;
    reg [7:0] _414;
    wire [7:0] f_chg_now;
    wire _7169;
    wire [7:0] _7171;
    wire _7168;
    wire [7:0] _7172;
    wire [7:0] _7174;
    wire [7:0] _327;
    reg [7:0] f_changed;
    wire [7:0] _416;
    wire [7:0] f_changed_all;
    wire [7:0] _920;
    wire _922;
    wire _923;
    wire [7:0] f_chgmask1;
    wire _919;
    wire _924;
    wire [7:0] _913;
    wire [7:0] _911;
    wire [7:0] _329;
    reg [7:0] _395;
    reg [7:0] _398;
    wire [7:0] _912;
    wire [7:0] _914;
    wire _916;
    wire [111:0] _882;
    wire f_valid1;
    wire _917;
    wire _925;
    wire _998;
    wire _1008;
    wire _1047;
    wire _1048;
    wire _1052;
    wire f_fire1;
    wire [1:0] _1201;
    wire [1:0] f_winner;
    reg [2:0] _7045;
    wire [2:0] f_a_rst;
    wire _7175;
    wire _2520;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7176;
    wire [15:0] _7186;
    wire [15:0] _7188;
    wire [15:0] _330;
    reg [15:0] f_clk0;
    wire [1:0] _2756;
    reg [15:0] _2757;
    wire [15:0] _2755;
    wire _2758;
    wire [63:0] _487;
    wire _2753;
    wire _2751;
    wire _2752;
    wire _2754;
    wire _2759;
    wire _2764;
    wire _2786;
    wire f_viol_now;
    wire [2:0] _7194;
    wire [2:0] _7197;
    wire _7190;
    wire [2:0] _7198;
    wire _7189;
    wire [2:0] _7201;
    wire [2:0] _7203;
    wire [2:0] _331;
    reg [2:0] f_beat;
    wire _7206;
    wire [127:0] _7207;
    wire _7204;
    wire [127:0] _7208;
    wire [127:0] _332;
    reg [127:0] _380;
    wire [511:0] _390;
    wire [111:0] _391;
    wire f_valid0;
    wire _405;
    wire _427;
    wire _730;
    wire _820;
    wire _867;
    wire f_in_eval;
    wire _868;
    wire _877;
    wire f_fire0;
    wire _1287;
    wire _1288;
    wire _1388;
    wire [1:0] _7472;
    wire _7457;
    wire [1:0] _7459;
    wire _7455;
    wire [1:0] _7473;
    wire _7454;
    wire [1:0] _7476;
    wire _7211;
    wire _7210;
    wire _7212;
    wire _7213;
    wire _333;
    reg _2518;
    wire [1:0] _7478;
    wire [5:0] _7216;
    wire _7215;
    wire [5:0] _7217;
    wire [5:0] _7218;
    wire [5:0] _334;
    reg [5:0] _2511;
    wire [6:0] _2512;
    wire _2513;
    wire [5:0] _7221;
    wire _7220;
    wire [5:0] _7222;
    wire [5:0] _7223;
    wire [5:0] _335;
    reg [5:0] _2506;
    wire gnd;
    wire [6:0] _2507;
    wire _2508;
    wire _2514;
    wire [7:0] _7230;
    wire [7:0] _7231;
    wire [7:0] _336;
    reg [7:0] _7226;
    wire [7:0] _7238;
    wire [7:0] _7239;
    wire [7:0] _337;
    reg [7:0] _7234;
    wire [7:0] _7246;
    wire [7:0] _7247;
    wire [7:0] _338;
    reg [7:0] _7242;
    wire [7:0] _7254;
    wire [7:0] _7255;
    wire [7:0] _339;
    reg [7:0] _7250;
    wire [31:0] _7443;
    wire [31:0] _7441;
    wire [31:0] _7370;
    wire [30:0] _7368;
    wire [31:0] _7369;
    wire [31:0] _7371;
    wire [30:0] _7365;
    wire [31:0] _7366;
    wire [30:0] _7358;
    wire [31:0] _7359;
    wire [31:0] _7361;
    wire [30:0] _7355;
    wire [31:0] _7356;
    wire [30:0] _7348;
    wire [31:0] _7349;
    wire [31:0] _7351;
    wire [30:0] _7345;
    wire [31:0] _7346;
    wire [30:0] _7338;
    wire [31:0] _7339;
    wire [31:0] _7341;
    wire [30:0] _7335;
    wire [31:0] _7336;
    wire [30:0] _7328;
    wire [31:0] _7329;
    wire [31:0] _7331;
    wire [30:0] _7325;
    wire [31:0] _7326;
    wire [30:0] _7318;
    wire [31:0] _7319;
    wire [31:0] _7321;
    wire [30:0] _7315;
    wire [31:0] _7316;
    wire [30:0] _7308;
    wire [31:0] _7309;
    wire [31:0] _7311;
    wire [30:0] _7305;
    wire [31:0] _7306;
    wire [30:0] _7298;
    wire [31:0] _7299;
    wire [31:0] _7301;
    wire [30:0] _7295;
    wire [31:0] _7296;
    wire [7:0] _7289;
    wire [7:0] _7288;
    wire [7:0] _7287;
    wire [7:0] _7286;
    wire [7:0] _7285;
    wire [7:0] _7284;
    wire [7:0] _7283;
    wire [7:0] _7282;
    wire [7:0] _7281;
    wire [7:0] _7280;
    wire [7:0] _7279;
    wire [7:0] _7278;
    wire [7:0] _7277;
    wire [7:0] _7276;
    wire [7:0] _7275;
    wire [127:0] _341;
    wire [7:0] _7274;
    wire [12:0] _7271;
    wire [12:0] _7272;
    wire [3:0] _7273;
    reg [7:0] _7290;
    wire [31:0] _7291;
    wire _7268;
    wire _7269;
    wire [31:0] _7373;
    wire [31:0] _7266;
    wire [31:0] _7374;
    wire [31:0] _342;
    reg [31:0] _7264;
    wire [31:0] _7292;
    wire _7293;
    wire [31:0] _7302;
    wire _7303;
    wire [31:0] _7312;
    wire _7313;
    wire [31:0] _7322;
    wire _7323;
    wire [31:0] _7332;
    wire _7333;
    wire [31:0] _7342;
    wire _7343;
    wire [31:0] _7352;
    wire _7353;
    wire [31:0] _7362;
    wire _7363;
    wire [31:0] _7372;
    wire [31:0] _7442;
    wire f_sw_match;
    wire _7445;
    wire _7447;
    wire _1915;
    wire _1914;
    wire f_store_we;
    wire _7435;
    wire _7436;
    wire _7438;
    wire _7440;
    wire [6:0] _1569;
    wire _7387;
    wire [6:0] _7381;
    wire [6:0] _7382;
    wire [6:0] _7383;
    wire [6:0] _343;
    reg [6:0] _7377;
    wire _7385;
    wire _7388;
    wire [6:0] _7390;
    wire [6:0] _7391;
    wire [6:0] _344;
    reg [6:0] _1570;
    wire [12:0] _1572;
    wire [12:0] _7395;
    wire [12:0] _7393;
    wire [12:0] _7396;
    wire [12:0] _345;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7431;
    wire [3:0] _7378;
    wire _7380;
    wire _7399;
    wire _7400;
    wire _346;
    reg _4011;
    wire f_spec_we;
    wire [3:0] _7227;
    wire _7229;
    wire _7403;
    wire [3:0] _7235;
    wire _7237;
    wire _7405;
    wire [3:0] _7243;
    wire _7245;
    wire _7407;
    wire [3:0] _7251;
    wire _7253;
    wire _7409;
    wire _3853;
    wire _3850;
    wire _3851;
    wire _3848;
    wire _3849;
    wire _3852;
    wire _3854;
    wire _7410;
    wire _347;
    reg _7425;
    wire [3:0] _2474;
    wire _2476;
    wire _7413;
    wire _1543;
    wire _1544;
    wire _7414;
    wire _348;
    reg _1913;
    wire _7422;
    wire _7426;
    wire _7427;
    wire _7428;
    wire _7433;
    wire _7260;
    wire _7417;
    wire _7416;
    wire _7418;
    wire _7419;
    wire _349;
    reg _7258;
    wire _7259;
    wire _7261;
    wire _7421;
    wire _7434;
    wire _350;
    reg f_sweeping;
    wire _7448;
    wire _351;
    reg f_image_valid;
    wire _7451;
    wire [3:0] _3767;
    wire _7450;
    wire _7452;
    wire _3763;
    wire _3764;
    wire _3760;
    wire _3761;
    wire _3758;
    wire _1440;
    wire _1435;
    wire _1441;
    wire _3759;
    wire _3762;
    wire _3765;
    wire _7453;
    wire _352;
    reg _2499;
    wire _2503;
    wire _2515;
    wire [1:0] _7480;
    wire [1:0] _353;
    reg [1:0] _375;
    wire _1508;
    wire _2746;
    wire _354;
    wire [7:0] _7544;
    wire [3:0] _7541;
    reg [7:0] _7558;
    wire _7540;
    wire [7:0] _7576;
    wire [12:0] _7499;
    wire [15:0] _7501;
    wire [15:0] _7498;
    wire [2:0] _7493;
    wire _7495;
    wire _7492;
    wire _7496;
    wire [15:0] _7502;
    wire [7:0] _7488;
    wire [15:0] _7489;
    wire [7:0] _7485;
    wire [15:0] _7486;
    wire _7484;
    wire [15:0] _7487;
    wire _7482;
    wire [15:0] _7490;
    wire [15:0] _7503;
    wire [15:0] _7504;
    wire [15:0] _355;
    reg [15:0] _1528;
    wire _7539;
    wire [7:0] _7599;
    wire [2:0] _1442;
    reg [7:0] _7623;
    wire _357;
    reg _1454;
    reg _1457;
    wire [6:0] _7505;
    wire [6:0] _7506;
    wire [6:0] _358;
    reg [6:0] _1451;
    wire [7:0] _1458;
    wire _7512;
    wire [7:0] _7513;
    wire [7:0] _7514;
    wire [7:0] _7516;
    wire [7:0] _359;
    reg [7:0] _1438;
    wire _1439;
    wire [1:0] _7521;
    wire _7518;
    wire _7519;
    wire [1:0] _7522;
    wire _1428;
    wire _1429;
    wire [1:0] _7523;
    wire [1:0] _7525;
    wire [1:0] _360;
    reg [1:0] _1432;
    wire _1434;
    wire _7537;
    wire [7:0] _7624;
    wire [6:0] _7534;
    wire [7:0] _7536;
    wire [2:0] _7527;
    wire _1422;
    wire _1418;
    wire _1423;
    wire [2:0] _7528;
    wire [2:0] _7530;
    wire [2:0] _361;
    reg [2:0] _1426;
    wire _3994;
    wire [7:0] _7625;
    reg _1421;
    wire _363;
    reg _1414;
    reg _1417;
    wire _3987;
    wire _3988;
    wire _3989;
    wire [7:0] _7626;
    wire _7509;
    reg _7508;
    wire _7510;
    wire [7:0] _7630;
    wire [7:0] _364;
    reg [7:0] _7533;
    wire _7631;
    wire vdd;
    wire _366;
    wire _368;
    wire _370;
    reg _1408;
    reg _1410;
    wire _1411;
    wire _7632;
    assign _1498 = _61[11:0];
    assign _1495 = _1488 < _1485;
    assign _1496 = _1470 & _1495;
    assign _1497 = _1496 ? _1485 : _1488;
    assign _1499 = _1497 < _1498;
    assign _1500 = _1499 ? _1498 : _1497;
    assign _1501 = _1481 ? _1497 : _1500;
    assign _1487 = 12'b000000000000;
    assign _1280 = 12'b111111111111;
    assign _1277 = _1275[11:0];
    assign _1274 = 13'b0000000000000;
    assign _1271 = 10'b0000000000;
    assign _1272 = { _1271,
                     _1268 };
    assign _1273 = _1264 - _1272;
    assign _1267 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1247 <= f_adjage0;
        1:
            _1247 <= f_adjage1;
        2:
            _1247 <= f_adjage2;
        default:
            _1247 <= f_adjage3;
        endcase
    end
    assign _1 = _1247;
    always @(posedge _368) begin
        if (_366)
            _1268 <= _1267;
        else
            _1268 <= _1;
    end
    assign _1269 = { _1271,
                     _1268 };
    assign _1254 = 13'b1111111111111;
    assign _1253 = _1251[12:0];
    assign _1248 = 16'b0001111111111111;
    assign _1252 = _1248 < _1251;
    assign _1255 = _1252 ? _1254 : _1253;
    assign _2 = _1255;
    always @(posedge _368) begin
        if (_366)
            _1264 <= _1274;
        else
            _1264 <= _2;
    end
    assign _1270 = _1264 < _1269;
    assign _1275 = _1270 ? _1274 : _1273;
    assign _1261 = 13'b0111111111111;
    assign _1276 = _1261 < _1275;
    assign _1279 = _1276 ? _1280 : _1277;
    assign _1259 = 1'b0;
    assign _1256 = 16'b1111111111111111;
    assign _1257 = _1251 == _1256;
    assign _3 = _1257;
    always @(posedge _368) begin
        if (_366)
            _1260 <= _1259;
        else
            _1260 <= _3;
    end
    assign _1281 = _1260 ? _1280 : _1279;
    assign _4 = _1281;
    always @(posedge _368) begin
        if (_366)
            _1488 <= _1487;
        else
            _1488 <= _4;
    end
    assign _1284 = _1251[11:0];
    always @* begin
        case (f_winner)
        0:
            _1250 <= _428;
        1:
            _1250 <= _926;
        2:
            _1250 <= _1069;
        default:
            _1250 <= _1249;
        endcase
    end
    always @* begin
        case (_1250)
        0:
            _1251 <= f_clk0;
        1:
            _1251 <= _434;
        2:
            _1251 <= _437;
        default:
            _1251 <= _437;
        endcase
    end
    assign _1282 = 16'b0000111111111111;
    assign _1283 = _1282 < _1251;
    assign _1286 = _1283 ? _1280 : _1284;
    assign _5 = _1286;
    always @(posedge _368) begin
        if (_366)
            _1485 <= _1487;
        else
            _1485 <= _5;
    end
    assign _1489 = _1485 < _1488;
    assign _1490 = _1470 & _1489;
    assign _1491 = _1490 ? _1485 : _1488;
    assign _1482 = _61[23:12];
    assign _1492 = _1482 < _1491;
    assign _1493 = _1492 ? _1482 : _1491;
    assign _1480 = 8'b00000000;
    assign _1481 = _1465 == _1480;
    assign _1494 = _1481 ? _1491 : _1493;
    assign _1478 = 8'b11111111;
    assign _1477 = _1475[7:0];
    assign _1472 = 2'b10;
    assign _1471 = 2'b01;
    assign _1405 = _1401 == _1404;
    assign _1397 = _1393 & _1396;
    assign _1406 = _1397 & _1405;
    assign _6 = _1406;
    always @(posedge _368) begin
        if (_366)
            _1470 <= _1259;
        else
            _1470 <= _6;
    end
    assign _1473 = _1470 ? _1472 : _1471;
    assign _1467 = 7'b0000000;
    assign _1474 = { _1467,
                     _1473 };
    assign _1465 = _61[31:24];
    assign _1466 = { gnd,
                     _1465 };
    assign _1475 = _1466 + _1474;
    assign _1476 = _1475[8:8];
    assign _1479 = _1476 ? _1478 : _1477;
    assign _1502 = { _1479,
                     _1494,
                     _1501 };
    assign _1447 = 32'b00000000000000000000000000000000;
    assign _1459 = _1448[31:8];
    assign _1460 = { _1458,
                     _1459 };
    assign _1461 = _1445 ? _1460 : _1448;
    assign _7 = _1461;
    always @(posedge _368) begin
        if (_366)
            _1448 <= _1447;
        else
            _1448 <= _7;
    end
    assign _1503 = _1464 ? _1502 : _1448;
    assign _1519 = _1464 | f_host_cov_we;
    assign _1517 = ~ f_sweeping;
    assign _1512 = ~ _1396;
    assign _1510 = ~ _1464;
    assign _1509 = _1506 & _1508;
    assign _1511 = _1509 & _1510;
    assign _1513 = _1511 & _1512;
    assign f_host_cov_we = _1513 & _1517;
    assign _1521 = ~ f_host_cov_we;
    assign _1520 = ~ _1464;
    assign _1522 = _1520 & _1521;
    assign _11 = _1404;
    always @(posedge _368) begin
        if (_366)
            _1540 <= _1480;
        else
            _1540 <= _11;
    end
    assign _1532 = _1528[9:2];
    assign _1533 = _1531 ? _1532 : _1525;
    assign _1534 = _1445 ? _1533 : _1525;
    assign _12 = _1534;
    always @(posedge _368) begin
        if (_366)
            _1525 <= _1480;
        else
            _1525 <= _12;
    end
    assign _1535 = _1528[9:2];
    assign _1536 = _1506 ? _1525 : _1535;
    assign _1537 = _1396 ? _1404 : _1536;
    assign _1541 = _1464 ? _1540 : _1537;
    assign _1546 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1548 = _1547[127:8];
    assign _1549 = { _1458,
                     _1548 };
    assign _1550 = _1544 ? _1549 : _1547;
    assign _14 = _1550;
    always @(posedge _368) begin
        if (_366)
            _1547 <= _1546;
        else
            _1547 <= _14;
    end
    assign _2400 = _341[7:0];
    assign _2398 = 4'b0000;
    assign _2397 = _2320[3:0];
    assign _2399 = _2397 == _2398;
    assign _2401 = _2399 ? _2325 : _2400;
    assign _2395 = _341[15:8];
    assign _2393 = 4'b0001;
    assign _2392 = _2320[3:0];
    assign _2394 = _2392 == _2393;
    assign _2396 = _2394 ? _2325 : _2395;
    assign _2390 = _341[23:16];
    assign _2388 = 4'b0010;
    assign _2387 = _2320[3:0];
    assign _2389 = _2387 == _2388;
    assign _2391 = _2389 ? _2325 : _2390;
    assign _2385 = _341[31:24];
    assign _2383 = 4'b0011;
    assign _2382 = _2320[3:0];
    assign _2384 = _2382 == _2383;
    assign _2386 = _2384 ? _2325 : _2385;
    assign _2380 = _341[39:32];
    assign _2378 = 4'b0100;
    assign _2377 = _2320[3:0];
    assign _2379 = _2377 == _2378;
    assign _2381 = _2379 ? _2325 : _2380;
    assign _2375 = _341[47:40];
    assign _2373 = 4'b0101;
    assign _2372 = _2320[3:0];
    assign _2374 = _2372 == _2373;
    assign _2376 = _2374 ? _2325 : _2375;
    assign _2370 = _341[55:48];
    assign _2368 = 4'b0110;
    assign _2367 = _2320[3:0];
    assign _2369 = _2367 == _2368;
    assign _2371 = _2369 ? _2325 : _2370;
    assign _2365 = _341[63:56];
    assign _2363 = 4'b0111;
    assign _2362 = _2320[3:0];
    assign _2364 = _2362 == _2363;
    assign _2366 = _2364 ? _2325 : _2365;
    assign _2360 = _341[71:64];
    assign _2358 = 4'b1000;
    assign _2357 = _2320[3:0];
    assign _2359 = _2357 == _2358;
    assign _2361 = _2359 ? _2325 : _2360;
    assign _2355 = _341[79:72];
    assign _2353 = 4'b1001;
    assign _2352 = _2320[3:0];
    assign _2354 = _2352 == _2353;
    assign _2356 = _2354 ? _2325 : _2355;
    assign _2350 = _341[87:80];
    assign _2348 = 4'b1010;
    assign _2347 = _2320[3:0];
    assign _2349 = _2347 == _2348;
    assign _2351 = _2349 ? _2325 : _2350;
    assign _2345 = _341[95:88];
    assign _2343 = 4'b1011;
    assign _2342 = _2320[3:0];
    assign _2344 = _2342 == _2343;
    assign _2346 = _2344 ? _2325 : _2345;
    assign _2340 = _341[103:96];
    assign _2338 = 4'b1100;
    assign _2337 = _2320[3:0];
    assign _2339 = _2337 == _2338;
    assign _2341 = _2339 ? _2325 : _2340;
    assign _2335 = _341[111:104];
    assign _2333 = 4'b1101;
    assign _2332 = _2320[3:0];
    assign _2334 = _2332 == _2333;
    assign _2336 = _2334 ? _2325 : _2335;
    assign _2330 = _341[119:112];
    assign _2328 = 4'b1110;
    assign _2327 = _2320[3:0];
    assign _2329 = _2327 == _2328;
    assign _2331 = _2329 ? _2325 : _2330;
    assign _1557 = _1553 ? _1458 : _1556;
    assign _15 = _1557;
    always @(posedge _368) begin
        if (_366)
            _1556 <= _1480;
        else
            _1556 <= _15;
    end
    assign _1584 = _1580 ? _1556 : _1583;
    assign _16 = _1584;
    always @(posedge _368) begin
        if (_366)
            _1583 <= _1480;
        else
            _1583 <= _16;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _1958 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _18 = _1958;
    always @(posedge _368) begin
        if (_366)
            f_pkt_wd1 <= _1480;
        else
            f_pkt_wd1 <= _18;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2310 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _20 = _2310;
    always @(posedge _368) begin
        if (_366)
            f_pkt_wd0 <= _1480;
        else
            f_pkt_wd0 <= _20;
    end
    always @* begin
        case (_1922)
        0:
            _2325 <= f_pkt_wd0;
        1:
            _2325 <= f_pkt_wd1;
        2:
            _2325 <= _1583;
        default:
            _2325 <= _1583;
        endcase
    end
    assign _2324 = _341[127:120];
    assign _2322 = 4'b1111;
    assign _2321 = _2320[3:0];
    assign _2323 = _2321 == _2322;
    assign _2326 = _2323 ? _2325 : _2324;
    assign _2402 = { _2326,
                     _2331,
                     _2336,
                     _2341,
                     _2346,
                     _2351,
                     _2356,
                     _2361,
                     _2366,
                     _2371,
                     _2376,
                     _2381,
                     _2386,
                     _2391,
                     _2396,
                     _2401 };
    assign _2403 = f_store_we ? _1547 : _2402;
    assign _2404 = f_store_we | f_rmw_go;
    assign _2458 = f_pkt_g0 | f_pkt_g1;
    assign _2469 = _2458 | f_pkt_gh;
    assign _2405 = f_fetch_rd | f_sweeping;
    assign _2470 = _2405 | _2469;
    assign _2494 = f_beat[1:0];
    assign _2495 = { _1400,
                     _2494 };
    assign _2492 = f_sw_cnt[11:4];
    assign _2477 = _1528[11:4];
    assign _2478 = _2476 ? _2477 : _2473;
    assign _2479 = _1544 ? _2478 : _2473;
    assign _24 = _2479;
    always @(posedge _368) begin
        if (_366)
            _2473 <= _1480;
        else
            _2473 <= _24;
    end
    assign _2487 = _2486[11:4];
    assign _2488 = f_store_we ? _2473 : _2487;
    assign _2493 = f_sweeping ? _2492 : _2488;
    assign _2496 = f_fetch_rd ? _2495 : _2493;
    assign _2696 = _2605 & _2695;
    assign _2697 = ~ _2696;
    assign _2544 = _487[23:16];
    assign _2542 = _894[86:79];
    assign _2541 = _888[86:79];
    assign _2540 = _882[86:79];
    assign _2539 = _391[86:79];
    always @* begin
        case (f_winner)
        0:
            _2543 <= _2539;
        1:
            _2543 <= _2540;
        2:
            _2543 <= _2541;
        default:
            _2543 <= _2542;
        endcase
    end
    assign _2545 = f_entry_now ? _2544 : _2543;
    assign _2546 = _2545 & f_a_mask;
    assign _2537 = ~ f_a_mask;
    assign _2538 = f_poe & _2537;
    assign _2547 = _2538 | _2546;
    assign _2597 = _2547 | _2596;
    assign _2598 = _2526 ? _2597 : f_poe;
    assign _2600 = _2518 ? _1480 : _2598;
    assign _2602 = _2515 ? _1480 : _2600;
    assign _26 = _2602;
    always @(posedge _368) begin
        if (_366)
            f_poe <= _1480;
        else
            f_poe <= _26;
    end
    assign _2698 = f_poe & _2697;
    assign _2732 = ~ _2605;
    assign _2693 = f_lane1_out & _2687;
    assign _2692 = ~ f_lane1_out;
    assign _2690 = ~ f_lane0_out;
    assign _2691 = _2690 & _2687;
    assign _2689 = f_lane0_out & _2687;
    assign _2688 = ~ f_lane0_out;
    assign _2687 = f_pout[0:0];
    assign _2686 = _2615[2:0];
    always @* begin
        case (_2686)
        0:
            _2694 <= _2687;
        1:
            _2694 <= f_lane0_out;
        2:
            _2694 <= _2688;
        3:
            _2694 <= _2689;
        4:
            _2694 <= _2691;
        5:
            _2694 <= f_lane1_out;
        6:
            _2694 <= _2692;
        default:
            _2694 <= _2693;
        endcase
    end
    assign _2684 = f_lane1_out & _2678;
    assign _2683 = ~ f_lane1_out;
    assign _2681 = ~ f_lane0_out;
    assign _2682 = _2681 & _2678;
    assign _2680 = f_lane0_out & _2678;
    assign _2679 = ~ f_lane0_out;
    assign _2678 = f_pout[1:1];
    assign _2677 = _2615[5:3];
    always @* begin
        case (_2677)
        0:
            _2685 <= _2678;
        1:
            _2685 <= f_lane0_out;
        2:
            _2685 <= _2679;
        3:
            _2685 <= _2680;
        4:
            _2685 <= _2682;
        5:
            _2685 <= f_lane1_out;
        6:
            _2685 <= _2683;
        default:
            _2685 <= _2684;
        endcase
    end
    assign _2675 = f_lane1_out & _2669;
    assign _2674 = ~ f_lane1_out;
    assign _2672 = ~ f_lane0_out;
    assign _2673 = _2672 & _2669;
    assign _2671 = f_lane0_out & _2669;
    assign _2670 = ~ f_lane0_out;
    assign _2669 = f_pout[2:2];
    assign _2668 = _2615[8:6];
    always @* begin
        case (_2668)
        0:
            _2676 <= _2669;
        1:
            _2676 <= f_lane0_out;
        2:
            _2676 <= _2670;
        3:
            _2676 <= _2671;
        4:
            _2676 <= _2673;
        5:
            _2676 <= f_lane1_out;
        6:
            _2676 <= _2674;
        default:
            _2676 <= _2675;
        endcase
    end
    assign _2666 = f_lane1_out & _2660;
    assign _2665 = ~ f_lane1_out;
    assign _2663 = ~ f_lane0_out;
    assign _2664 = _2663 & _2660;
    assign _2662 = f_lane0_out & _2660;
    assign _2661 = ~ f_lane0_out;
    assign _2660 = f_pout[3:3];
    assign _2659 = _2615[11:9];
    always @* begin
        case (_2659)
        0:
            _2667 <= _2660;
        1:
            _2667 <= f_lane0_out;
        2:
            _2667 <= _2661;
        3:
            _2667 <= _2662;
        4:
            _2667 <= _2664;
        5:
            _2667 <= f_lane1_out;
        6:
            _2667 <= _2665;
        default:
            _2667 <= _2666;
        endcase
    end
    assign _2657 = f_lane1_out & _2651;
    assign _2656 = ~ f_lane1_out;
    assign _2654 = ~ f_lane0_out;
    assign _2655 = _2654 & _2651;
    assign _2653 = f_lane0_out & _2651;
    assign _2652 = ~ f_lane0_out;
    assign _2651 = f_pout[4:4];
    assign _2650 = _2615[14:12];
    always @* begin
        case (_2650)
        0:
            _2658 <= _2651;
        1:
            _2658 <= f_lane0_out;
        2:
            _2658 <= _2652;
        3:
            _2658 <= _2653;
        4:
            _2658 <= _2655;
        5:
            _2658 <= f_lane1_out;
        6:
            _2658 <= _2656;
        default:
            _2658 <= _2657;
        endcase
    end
    assign _2648 = f_lane1_out & _2642;
    assign _2647 = ~ f_lane1_out;
    assign _2645 = ~ f_lane0_out;
    assign _2646 = _2645 & _2642;
    assign _2644 = f_lane0_out & _2642;
    assign _2643 = ~ f_lane0_out;
    assign _2642 = f_pout[5:5];
    assign _2641 = _2615[17:15];
    always @* begin
        case (_2641)
        0:
            _2649 <= _2642;
        1:
            _2649 <= f_lane0_out;
        2:
            _2649 <= _2643;
        3:
            _2649 <= _2644;
        4:
            _2649 <= _2646;
        5:
            _2649 <= f_lane1_out;
        6:
            _2649 <= _2647;
        default:
            _2649 <= _2648;
        endcase
    end
    assign _2639 = f_lane1_out & _2633;
    assign _2638 = ~ f_lane1_out;
    assign _2636 = ~ f_lane0_out;
    assign _2637 = _2636 & _2633;
    assign _2635 = f_lane0_out & _2633;
    assign _2634 = ~ f_lane0_out;
    assign _2633 = f_pout[6:6];
    assign _2632 = _2615[20:18];
    always @* begin
        case (_2632)
        0:
            _2640 <= _2633;
        1:
            _2640 <= f_lane0_out;
        2:
            _2640 <= _2634;
        3:
            _2640 <= _2635;
        4:
            _2640 <= _2637;
        5:
            _2640 <= f_lane1_out;
        6:
            _2640 <= _2638;
        default:
            _2640 <= _2639;
        endcase
    end
    assign _2630 = f_lane1_out & _2620;
    assign _2629 = ~ f_lane1_out;
    assign _2625 = ~ f_lane0_out;
    assign _2626 = _2625 & _2620;
    assign _2624 = f_lane0_out & _2620;
    assign _2623 = ~ f_lane0_out;
    assign _2723 = _2722[3:0];
    assign _2725 = { _2723,
                     _2398 };
    assign _2720 = 2'b00;
    assign _2719 = _2718[5:0];
    assign _2721 = { _2719,
                     _2720 };
    assign _2715 = f_tx_sr[6:0];
    assign _2717 = { _2715,
                     _1259 };
    assign _2714 = f_w_tx_pin[0:0];
    assign _2718 = _2714 ? _2717 : f_tx_sr;
    assign _2713 = f_w_tx_pin[1:1];
    assign _2722 = _2713 ? _2721 : _2718;
    assign _2712 = f_w_tx_pin[2:2];
    assign _2726 = _2712 ? _2725 : _2722;
    assign _2727 = _2726 & _2596;
    assign _2592 = _2591[3:0];
    assign _2594 = { _2592,
                     _2398 };
    assign _2588 = _2587[5:0];
    assign _2590 = { _2588,
                     _2720 };
    assign _2584 = _2583[6:0];
    assign _2586 = { _2584,
                     _1259 };
    assign _2581 = 8'b00001111;
    assign _2580 = 8'b00000011;
    assign _2579 = 8'b00000001;
    always @* begin
        case (_2578)
        0:
            _2583 <= _2579;
        1:
            _2583 <= _2580;
        2:
            _2583 <= _2581;
        default:
            _2583 <= _1478;
        endcase
    end
    assign _2563 = f_w_tx_pin[0:0];
    assign _2587 = _2563 ? _2586 : _2583;
    assign _2562 = f_w_tx_pin[1:1];
    assign _2591 = _2562 ? _2590 : _2587;
    assign _2561 = f_w_tx_pin[2:2];
    assign _2595 = _2561 ? _2594 : _2591;
    assign _2548 = ~ f_entry_now;
    assign f_a_tx_en = _2548 & _2553;
    assign _2596 = f_a_tx_en ? _2595 : _1480;
    assign _2710 = ~ _2596;
    assign _2706 = _487[15:8];
    assign _2704 = _894[78:71];
    assign _2703 = _888[78:71];
    assign _2702 = _882[78:71];
    assign _2701 = _391[78:71];
    always @* begin
        case (f_winner)
        0:
            _2705 <= _2701;
        1:
            _2705 <= _2702;
        2:
            _2705 <= _2703;
        default:
            _2705 <= _2704;
        endcase
    end
    assign _2707 = f_entry_now ? _2706 : _2705;
    assign _2708 = _2707 & f_a_mask;
    assign _2535 = _487[7:0];
    assign _2533 = _894[70:63];
    assign _2532 = _888[70:63];
    assign _2531 = _882[70:63];
    assign _2530 = _391[70:63];
    always @* begin
        case (f_winner)
        0:
            _2534 <= _2530;
        1:
            _2534 <= _2531;
        2:
            _2534 <= _2532;
        default:
            _2534 <= _2533;
        endcase
    end
    assign f_a_mask = f_entry_now ? _2535 : _2534;
    assign _2699 = ~ f_a_mask;
    assign _2700 = f_pout & _2699;
    assign _2709 = _2700 | _2708;
    assign _2711 = _2709 & _2710;
    assign _2728 = _2711 | _2727;
    assign _2524 = _823 == _2720;
    assign f_drive = _2524 | _825;
    assign _2526 = f_act_en & f_drive;
    assign _2729 = _2526 ? _2728 : f_pout;
    assign _2731 = _2515 ? _1480 : _2729;
    assign _28 = _2731;
    always @(posedge _368) begin
        if (_366)
            f_pout <= _1480;
        else
            f_pout <= _28;
    end
    assign _2620 = f_pout[7:7];
    assign _2615 = { _2608,
                     _2611,
                     _2614 };
    assign _2616 = _2615[23:21];
    always @* begin
        case (_2616)
        0:
            _2631 <= _2620;
        1:
            _2631 <= f_lane0_out;
        2:
            _2631 <= _2623;
        3:
            _2631 <= _2624;
        4:
            _2631 <= _2626;
        5:
            _2631 <= f_lane1_out;
        6:
            _2631 <= _2629;
        default:
            _2631 <= _2630;
        endcase
    end
    assign _2695 = { _2631,
                     _2640,
                     _2649,
                     _2658,
                     _2667,
                     _2676,
                     _2685,
                     _2694 };
    assign _2733 = _2695 & _2732;
    always @(posedge _368) begin
        if (_366)
            _2777 <= _2720;
        else
            _2777 <= _2774;
    end
    assign _2784 = { _2777,
                     _2780,
                     _2783 };
    always @(posedge _368) begin
        if (_366)
            _2743 <= _1259;
        else
            _2743 <= _1388;
    end
    assign _2750 = { _2743,
                     _2745,
                     _2746,
                     _2749 };
    always @(posedge _368) begin
        if (_366)
            _2739 <= _2720;
        else
            _2739 <= f_winner;
    end
    assign _2736 = _1400[5:4];
    assign _2740 = { _2736,
                     _2739 };
    assign _2735 = _1400[3:0];
    assign _2734 = _1391[5:4];
    always @* begin
        case (_2734)
        0:
            _2785 <= _2735;
        1:
            _2785 <= _2740;
        2:
            _2785 <= _2750;
        default:
            _2785 <= _2784;
        endcase
    end
    always @(posedge _368) begin
        if (_366)
            _2790 <= _1259;
        else
            _2790 <= f_viol_now;
    end
    assign _7628 = ~ _111;
    assign _7627 = ~ _112;
    assign _7629 = { _354,
                     _122,
                     _120,
                     _113,
                     _7627,
                     _7628,
                     _110,
                     _109 };
    assign _2846 = _2822 ? _2845 : _2825;
    assign _34 = _2846;
    always @(posedge _368) begin
        if (_366)
            _2825 <= _1480;
        else
            _2825 <= _34;
    end
    assign _35 = _2825;
    assign _7622 = _6171 ? _1480 : _35;
    assign _3061 = 5'b11111;
    assign _3062 = _36 == _3061;
    assign _3063 = _2850 & _3062;
    always @(posedge _368) begin
        if (_366)
            _3064 <= _1480;
        else
            if (_3063)
                _3064 <= _190;
    end
    assign _3055 = 5'b11110;
    assign _3056 = _36 == _3055;
    assign _3057 = _2850 & _3056;
    always @(posedge _368) begin
        if (_366)
            _3058 <= _1480;
        else
            if (_3057)
                _3058 <= _190;
    end
    assign _3049 = 5'b11101;
    assign _3050 = _36 == _3049;
    assign _3051 = _2850 & _3050;
    always @(posedge _368) begin
        if (_366)
            _3052 <= _1480;
        else
            if (_3051)
                _3052 <= _190;
    end
    assign _3043 = 5'b11100;
    assign _3044 = _36 == _3043;
    assign _3045 = _2850 & _3044;
    always @(posedge _368) begin
        if (_366)
            _3046 <= _1480;
        else
            if (_3045)
                _3046 <= _190;
    end
    assign _3037 = 5'b11011;
    assign _3038 = _36 == _3037;
    assign _3039 = _2850 & _3038;
    always @(posedge _368) begin
        if (_366)
            _3040 <= _1480;
        else
            if (_3039)
                _3040 <= _190;
    end
    assign _3031 = 5'b11010;
    assign _3032 = _36 == _3031;
    assign _3033 = _2850 & _3032;
    always @(posedge _368) begin
        if (_366)
            _3034 <= _1480;
        else
            if (_3033)
                _3034 <= _190;
    end
    assign _3025 = 5'b11001;
    assign _3026 = _36 == _3025;
    assign _3027 = _2850 & _3026;
    always @(posedge _368) begin
        if (_366)
            _3028 <= _1480;
        else
            if (_3027)
                _3028 <= _190;
    end
    assign _3019 = 5'b11000;
    assign _3020 = _36 == _3019;
    assign _3021 = _2850 & _3020;
    always @(posedge _368) begin
        if (_366)
            _3022 <= _1480;
        else
            if (_3021)
                _3022 <= _190;
    end
    assign _3013 = 5'b10111;
    assign _3014 = _36 == _3013;
    assign _3015 = _2850 & _3014;
    always @(posedge _368) begin
        if (_366)
            _3016 <= _1480;
        else
            if (_3015)
                _3016 <= _190;
    end
    assign _3007 = 5'b10110;
    assign _3008 = _36 == _3007;
    assign _3009 = _2850 & _3008;
    always @(posedge _368) begin
        if (_366)
            _3010 <= _1480;
        else
            if (_3009)
                _3010 <= _190;
    end
    assign _3001 = 5'b10101;
    assign _3002 = _36 == _3001;
    assign _3003 = _2850 & _3002;
    always @(posedge _368) begin
        if (_366)
            _3004 <= _1480;
        else
            if (_3003)
                _3004 <= _190;
    end
    assign _2995 = 5'b10100;
    assign _2996 = _36 == _2995;
    assign _2997 = _2850 & _2996;
    always @(posedge _368) begin
        if (_366)
            _2998 <= _1480;
        else
            if (_2997)
                _2998 <= _190;
    end
    assign _2989 = 5'b10011;
    assign _2990 = _36 == _2989;
    assign _2991 = _2850 & _2990;
    always @(posedge _368) begin
        if (_366)
            _2992 <= _1480;
        else
            if (_2991)
                _2992 <= _190;
    end
    assign _2983 = 5'b10010;
    assign _2984 = _36 == _2983;
    assign _2985 = _2850 & _2984;
    always @(posedge _368) begin
        if (_366)
            _2986 <= _1480;
        else
            if (_2985)
                _2986 <= _190;
    end
    assign _2977 = 5'b10001;
    assign _2978 = _36 == _2977;
    assign _2979 = _2850 & _2978;
    always @(posedge _368) begin
        if (_366)
            _2980 <= _1480;
        else
            if (_2979)
                _2980 <= _190;
    end
    assign _2971 = 5'b10000;
    assign _2972 = _36 == _2971;
    assign _2973 = _2850 & _2972;
    always @(posedge _368) begin
        if (_366)
            _2974 <= _1480;
        else
            if (_2973)
                _2974 <= _190;
    end
    assign _2965 = 5'b01111;
    assign _2966 = _36 == _2965;
    assign _2967 = _2850 & _2966;
    always @(posedge _368) begin
        if (_366)
            _2968 <= _1480;
        else
            if (_2967)
                _2968 <= _190;
    end
    assign _2959 = 5'b01110;
    assign _2960 = _36 == _2959;
    assign _2961 = _2850 & _2960;
    always @(posedge _368) begin
        if (_366)
            _2962 <= _1480;
        else
            if (_2961)
                _2962 <= _190;
    end
    assign _2953 = 5'b01101;
    assign _2954 = _36 == _2953;
    assign _2955 = _2850 & _2954;
    always @(posedge _368) begin
        if (_366)
            _2956 <= _1480;
        else
            if (_2955)
                _2956 <= _190;
    end
    assign _2947 = 5'b01100;
    assign _2948 = _36 == _2947;
    assign _2949 = _2850 & _2948;
    always @(posedge _368) begin
        if (_366)
            _2950 <= _1480;
        else
            if (_2949)
                _2950 <= _190;
    end
    assign _2941 = 5'b01011;
    assign _2942 = _36 == _2941;
    assign _2943 = _2850 & _2942;
    always @(posedge _368) begin
        if (_366)
            _2944 <= _1480;
        else
            if (_2943)
                _2944 <= _190;
    end
    assign _2935 = 5'b01010;
    assign _2936 = _36 == _2935;
    assign _2937 = _2850 & _2936;
    always @(posedge _368) begin
        if (_366)
            _2938 <= _1480;
        else
            if (_2937)
                _2938 <= _190;
    end
    assign _2929 = 5'b01001;
    assign _2930 = _36 == _2929;
    assign _2931 = _2850 & _2930;
    always @(posedge _368) begin
        if (_366)
            _2932 <= _1480;
        else
            if (_2931)
                _2932 <= _190;
    end
    assign _2923 = 5'b01000;
    assign _2924 = _36 == _2923;
    assign _2925 = _2850 & _2924;
    always @(posedge _368) begin
        if (_366)
            _2926 <= _1480;
        else
            if (_2925)
                _2926 <= _190;
    end
    assign _2917 = 5'b00111;
    assign _2918 = _36 == _2917;
    assign _2919 = _2850 & _2918;
    always @(posedge _368) begin
        if (_366)
            _2920 <= _1480;
        else
            if (_2919)
                _2920 <= _190;
    end
    assign _2911 = 5'b00110;
    assign _2912 = _36 == _2911;
    assign _2913 = _2850 & _2912;
    always @(posedge _368) begin
        if (_366)
            _2914 <= _1480;
        else
            if (_2913)
                _2914 <= _190;
    end
    assign _2905 = 5'b00101;
    assign _2906 = _36 == _2905;
    assign _2907 = _2850 & _2906;
    always @(posedge _368) begin
        if (_366)
            _2908 <= _1480;
        else
            if (_2907)
                _2908 <= _190;
    end
    assign _2899 = 5'b00100;
    assign _2900 = _36 == _2899;
    assign _2901 = _2850 & _2900;
    always @(posedge _368) begin
        if (_366)
            _2902 <= _1480;
        else
            if (_2901)
                _2902 <= _190;
    end
    assign _2893 = 5'b00011;
    assign _2894 = _36 == _2893;
    assign _2895 = _2850 & _2894;
    always @(posedge _368) begin
        if (_366)
            _2896 <= _1480;
        else
            if (_2895)
                _2896 <= _190;
    end
    assign _2887 = 5'b00010;
    assign _2888 = _36 == _2887;
    assign _2889 = _2850 & _2888;
    always @(posedge _368) begin
        if (_366)
            _2890 <= _1480;
        else
            if (_2889)
                _2890 <= _190;
    end
    assign _2881 = 5'b00001;
    assign _2882 = _36 == _2881;
    assign _2883 = _2850 & _2882;
    always @(posedge _368) begin
        if (_366)
            _2884 <= _1480;
        else
            if (_2883)
                _2884 <= _190;
    end
    assign _2875 = 5'b00000;
    assign _2857 = f_rx_rc[4:0];
    assign _2858 = _2856 + _2857;
    assign _2852 = _36 + _2881;
    assign _2853 = _2850 ? _2852 : _36;
    assign _2859 = _187 ? _2858 : _2853;
    always @(posedge _368) begin
        if (_366)
            _2862 <= _2875;
        else
            _2862 <= _2859;
    end
    assign _36 = _2862;
    assign _2876 = _36 == _2875;
    assign _2877 = _2850 & _2876;
    always @(posedge _368) begin
        if (_366)
            _2878 <= _1480;
        else
            if (_2877)
                _2878 <= _190;
    end
    assign _2871 = _2856 + _2881;
    assign _2872 = _2869 ? _2871 : _2856;
    assign _37 = _2872;
    always @(posedge _368) begin
        if (_366)
            _2856 <= _2875;
        else
            _2856 <= _37;
    end
    always @* begin
        case (_2856)
        0:
            _3065 <= _2878;
        1:
            _3065 <= _2884;
        2:
            _3065 <= _2890;
        3:
            _3065 <= _2896;
        4:
            _3065 <= _2902;
        5:
            _3065 <= _2908;
        6:
            _3065 <= _2914;
        7:
            _3065 <= _2920;
        8:
            _3065 <= _2926;
        9:
            _3065 <= _2932;
        10:
            _3065 <= _2938;
        11:
            _3065 <= _2944;
        12:
            _3065 <= _2950;
        13:
            _3065 <= _2956;
        14:
            _3065 <= _2962;
        15:
            _3065 <= _2968;
        16:
            _3065 <= _2974;
        17:
            _3065 <= _2980;
        18:
            _3065 <= _2986;
        19:
            _3065 <= _2992;
        20:
            _3065 <= _2998;
        21:
            _3065 <= _3004;
        22:
            _3065 <= _3010;
        23:
            _3065 <= _3016;
        24:
            _3065 <= _3022;
        25:
            _3065 <= _3028;
        26:
            _3065 <= _3034;
        27:
            _3065 <= _3040;
        28:
            _3065 <= _3046;
        29:
            _3065 <= _3052;
        30:
            _3065 <= _3058;
        default:
            _3065 <= _3064;
        endcase
    end
    assign _38 = _3065;
    assign _7619 = _112 ? _1480 : _38;
    assign _7613 = _59[47:40];
    assign _7612 = _59[39:32];
    assign _7611 = _59[31:24];
    assign _7610 = _59[23:16];
    assign _7609 = _59[15:8];
    assign _3604 = 3'b111;
    assign _3605 = _3072 == _3604;
    assign _3606 = _3069 & _3605;
    assign _3603 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _368) begin
        if (_366)
            _3607 <= _3603;
        else
            if (_3606)
                _3607 <= _57;
    end
    assign _3598 = 3'b110;
    assign _3599 = _3072 == _3598;
    assign _3600 = _3069 & _3599;
    always @(posedge _368) begin
        if (_366)
            _3601 <= _3603;
        else
            if (_3600)
                _3601 <= _57;
    end
    assign _3592 = 3'b101;
    assign _3593 = _3072 == _3592;
    assign _3594 = _3069 & _3593;
    always @(posedge _368) begin
        if (_366)
            _3595 <= _3603;
        else
            if (_3594)
                _3595 <= _57;
    end
    assign _3586 = 3'b100;
    assign _3587 = _3072 == _3586;
    assign _3588 = _3069 & _3587;
    always @(posedge _368) begin
        if (_366)
            _3589 <= _3603;
        else
            if (_3588)
                _3589 <= _57;
    end
    assign _3580 = 3'b011;
    assign _3581 = _3072 == _3580;
    assign _3582 = _3069 & _3581;
    always @(posedge _368) begin
        if (_366)
            _3583 <= _3603;
        else
            if (_3582)
                _3583 <= _57;
    end
    assign _3574 = 3'b010;
    assign _3575 = _3072 == _3574;
    assign _3576 = _3069 & _3575;
    always @(posedge _368) begin
        if (_366)
            _3577 <= _3603;
        else
            if (_3576)
                _3577 <= _57;
    end
    assign _3568 = 3'b001;
    assign _3569 = _3072 == _3568;
    assign _3570 = _3069 & _3569;
    always @(posedge _368) begin
        if (_366)
            _3571 <= _3603;
        else
            if (_3570)
                _3571 <= _57;
    end
    assign _3074 = _3072 + _3568;
    assign _3075 = _3069 ? _3074 : _3072;
    assign _39 = _3075;
    always @(posedge _368) begin
        if (_366)
            _3072 <= _1267;
        else
            _3072 <= _39;
    end
    assign _3563 = _3072 == _1267;
    assign _3564 = _3069 & _3563;
    assign _2772 = { _2764,
                     f_unexp_now };
    assign _2774 = f_amb_now ? _2720 : _2772;
    assign _3543 = _3434 - _3539;
    assign _3083 = 29'b11111111111111111111111111111;
    assign _3082 = 29'b00000000000000000000000000000;
    assign _3085 = 29'b00000000000000000000000000001;
    assign _3086 = ts_hi_m1 + _3085;
    assign _3079 = ts_reg[2:0];
    assign _3081 = _3079 == _3604;
    assign _3087 = _3081 ? _3086 : ts_hi_m1;
    assign _40 = _3087;
    always @(posedge _368) begin
        if (_366)
            ts_hi_m1 <= _3083;
        else
            ts_hi_m1 <= _40;
    end
    assign _3541 = ts_reg[31:3];
    assign _3105 = _3092 + _3568;
    assign _3101 = _3092 == _3604;
    assign _3102 = ~ _3101;
    assign _3099 = _871[0:0];
    assign _3103 = _3099 & _3102;
    assign _3106 = _3103 ? _3105 : _3092;
    assign _3096 = _871[0:0];
    assign _3097 = ~ _3096;
    assign _3094 = f_changed[0:0];
    assign _3093 = f_chg_now[0:0];
    assign _3095 = _3093 & _3094;
    assign _3098 = _3095 & _3097;
    assign _3108 = _3098 ? _3568 : _3106;
    assign _3089 = _375 == _1471;
    assign _3109 = _3089 ? _3108 : _3092;
    assign _41 = _3109;
    always @(posedge _368) begin
        if (_366)
            _3092 <= _1267;
        else
            _3092 <= _41;
    end
    assign _3532 = _871[0:0];
    assign _3534 = _3532 ? _3092 : _1267;
    assign _3126 = _3113 + _3568;
    assign _3122 = _3113 == _3604;
    assign _3123 = ~ _3122;
    assign _3120 = _871[1:1];
    assign _3124 = _3120 & _3123;
    assign _3127 = _3124 ? _3126 : _3113;
    assign _3117 = _871[1:1];
    assign _3118 = ~ _3117;
    assign _3115 = f_changed[1:1];
    assign _3114 = f_chg_now[1:1];
    assign _3116 = _3114 & _3115;
    assign _3119 = _3116 & _3118;
    assign _3129 = _3119 ? _3568 : _3127;
    assign _3110 = _375 == _1471;
    assign _3130 = _3110 ? _3129 : _3113;
    assign _42 = _3130;
    always @(posedge _368) begin
        if (_366)
            _3113 <= _1267;
        else
            _3113 <= _42;
    end
    assign _3529 = _871[1:1];
    assign _3531 = _3529 ? _3113 : _1267;
    assign _3535 = _3491 ? _3534 : _3531;
    assign _3147 = _3134 + _3568;
    assign _3143 = _3134 == _3604;
    assign _3144 = ~ _3143;
    assign _3141 = _871[2:2];
    assign _3145 = _3141 & _3144;
    assign _3148 = _3145 ? _3147 : _3134;
    assign _3138 = _871[2:2];
    assign _3139 = ~ _3138;
    assign _3136 = f_changed[2:2];
    assign _3135 = f_chg_now[2:2];
    assign _3137 = _3135 & _3136;
    assign _3140 = _3137 & _3139;
    assign _3150 = _3140 ? _3568 : _3148;
    assign _3131 = _375 == _1471;
    assign _3151 = _3131 ? _3150 : _3134;
    assign _43 = _3151;
    always @(posedge _368) begin
        if (_366)
            _3134 <= _1267;
        else
            _3134 <= _43;
    end
    assign _3525 = _871[2:2];
    assign _3527 = _3525 ? _3134 : _1267;
    assign _3168 = _3155 + _3568;
    assign _3164 = _3155 == _3604;
    assign _3165 = ~ _3164;
    assign _3162 = _871[3:3];
    assign _3166 = _3162 & _3165;
    assign _3169 = _3166 ? _3168 : _3155;
    assign _3159 = _871[3:3];
    assign _3160 = ~ _3159;
    assign _3157 = f_changed[3:3];
    assign _3156 = f_chg_now[3:3];
    assign _3158 = _3156 & _3157;
    assign _3161 = _3158 & _3160;
    assign _3171 = _3161 ? _3568 : _3169;
    assign _3152 = _375 == _1471;
    assign _3172 = _3152 ? _3171 : _3155;
    assign _44 = _3172;
    always @(posedge _368) begin
        if (_366)
            _3155 <= _1267;
        else
            _3155 <= _44;
    end
    assign _3522 = _871[3:3];
    assign _3524 = _3522 ? _3155 : _1267;
    assign _3528 = _3494 ? _3527 : _3524;
    assign _3536 = _3493 ? _3535 : _3528;
    assign _3189 = _3176 + _3568;
    assign _3185 = _3176 == _3604;
    assign _3186 = ~ _3185;
    assign _3183 = _871[4:4];
    assign _3187 = _3183 & _3186;
    assign _3190 = _3187 ? _3189 : _3176;
    assign _3180 = _871[4:4];
    assign _3181 = ~ _3180;
    assign _3178 = f_changed[4:4];
    assign _3177 = f_chg_now[4:4];
    assign _3179 = _3177 & _3178;
    assign _3182 = _3179 & _3181;
    assign _3192 = _3182 ? _3568 : _3190;
    assign _3173 = _375 == _1471;
    assign _3193 = _3173 ? _3192 : _3176;
    assign _45 = _3193;
    always @(posedge _368) begin
        if (_366)
            _3176 <= _1267;
        else
            _3176 <= _45;
    end
    assign _3517 = _871[4:4];
    assign _3519 = _3517 ? _3176 : _1267;
    assign _3210 = _3197 + _3568;
    assign _3206 = _3197 == _3604;
    assign _3207 = ~ _3206;
    assign _3204 = _871[5:5];
    assign _3208 = _3204 & _3207;
    assign _3211 = _3208 ? _3210 : _3197;
    assign _3201 = _871[5:5];
    assign _3202 = ~ _3201;
    assign _3199 = f_changed[5:5];
    assign _3198 = f_chg_now[5:5];
    assign _3200 = _3198 & _3199;
    assign _3203 = _3200 & _3202;
    assign _3213 = _3203 ? _3568 : _3211;
    assign _3194 = _375 == _1471;
    assign _3214 = _3194 ? _3213 : _3197;
    assign _46 = _3214;
    always @(posedge _368) begin
        if (_366)
            _3197 <= _1267;
        else
            _3197 <= _46;
    end
    assign _3514 = _871[5:5];
    assign _3516 = _3514 ? _3197 : _1267;
    assign _3520 = _3498 ? _3519 : _3516;
    assign _3231 = _3218 + _3568;
    assign _3227 = _3218 == _3604;
    assign _3228 = ~ _3227;
    assign _3225 = _871[6:6];
    assign _3229 = _3225 & _3228;
    assign _3232 = _3229 ? _3231 : _3218;
    assign _3222 = _871[6:6];
    assign _3223 = ~ _3222;
    assign _3220 = f_changed[6:6];
    assign _3219 = f_chg_now[6:6];
    assign _3221 = _3219 & _3220;
    assign _3224 = _3221 & _3223;
    assign _3234 = _3224 ? _3568 : _3232;
    assign _3215 = _375 == _1471;
    assign _3235 = _3215 ? _3234 : _3218;
    assign _47 = _3235;
    always @(posedge _368) begin
        if (_366)
            _3218 <= _1267;
        else
            _3218 <= _47;
    end
    assign _3510 = _871[6:6];
    assign _3512 = _3510 ? _3218 : _1267;
    assign _3252 = _3239 + _3568;
    assign _3248 = _3239 == _3604;
    assign _3249 = ~ _3248;
    assign _3246 = _871[7:7];
    assign _3250 = _3246 & _3249;
    assign _3253 = _3250 ? _3252 : _3239;
    assign _3243 = _871[7:7];
    assign _3244 = ~ _3243;
    assign _3241 = f_changed[7:7];
    assign _3240 = f_chg_now[7:7];
    assign _3242 = _3240 & _3241;
    assign _3245 = _3242 & _3244;
    assign _3255 = _3245 ? _3568 : _3253;
    assign _3236 = _375 == _1471;
    assign _3256 = _3236 ? _3255 : _3239;
    assign _48 = _3256;
    always @(posedge _368) begin
        if (_366)
            _3239 <= _1267;
        else
            _3239 <= _48;
    end
    assign _3507 = _871[7:7];
    assign _3509 = _3507 ? _3239 : _1267;
    assign _3513 = _3501 ? _3512 : _3509;
    assign _3521 = _3500 ? _3520 : _3513;
    assign _3537 = _3497 ? _3536 : _3521;
    assign _3502 = _900[7:7];
    assign _3501 = _900[6:6];
    assign _3503 = _3501 | _3502;
    assign _3499 = _900[5:5];
    assign _3498 = _900[4:4];
    assign _3500 = _3498 | _3499;
    assign _3504 = _3500 | _3503;
    assign _3495 = _900[3:3];
    assign _3494 = _900[2:2];
    assign _3496 = _3494 | _3495;
    assign _3492 = _900[1:1];
    assign _3491 = _900[0:0];
    assign _3493 = _3491 | _3492;
    assign _3497 = _3493 | _3496;
    assign _3505 = _3497 | _3504;
    assign _3538 = _3505 ? _3537 : _1267;
    assign _3275 = _3262 + _3568;
    assign _3271 = _3262 == _3604;
    assign _3272 = ~ _3271;
    assign _3269 = f_changed[0:0];
    assign _3273 = _3269 & _3272;
    assign _3276 = _3273 ? _3275 : _3262;
    assign _3266 = f_changed[0:0];
    assign _3267 = ~ _3266;
    assign _3265 = f_chg_now[0:0];
    assign _3268 = _3265 & _3267;
    assign _3278 = _3268 ? _3568 : _3276;
    assign _3259 = _375 == _1472;
    assign _3264 = _3259 ? _1267 : _3262;
    assign _3257 = _375 == _1471;
    assign _3279 = _3257 ? _3278 : _3264;
    assign _49 = _3279;
    always @(posedge _368) begin
        if (_366)
            _3262 <= _1267;
        else
            _3262 <= _49;
    end
    assign _3480 = f_watch[0:0];
    assign _3479 = f_changed[0:0];
    assign _3481 = _3479 & _3480;
    assign _3483 = _3481 ? _3262 : _1267;
    assign _3297 = _3284 + _3568;
    assign _3293 = _3284 == _3604;
    assign _3294 = ~ _3293;
    assign _3291 = f_changed[1:1];
    assign _3295 = _3291 & _3294;
    assign _3298 = _3295 ? _3297 : _3284;
    assign _3288 = f_changed[1:1];
    assign _3289 = ~ _3288;
    assign _3287 = f_chg_now[1:1];
    assign _3290 = _3287 & _3289;
    assign _3300 = _3290 ? _3568 : _3298;
    assign _3281 = _375 == _1472;
    assign _3286 = _3281 ? _1267 : _3284;
    assign _3280 = _375 == _1471;
    assign _3301 = _3280 ? _3300 : _3286;
    assign _50 = _3301;
    always @(posedge _368) begin
        if (_366)
            _3284 <= _1267;
        else
            _3284 <= _50;
    end
    assign _3475 = f_watch[1:1];
    assign _3474 = f_changed[1:1];
    assign _3476 = _3474 & _3475;
    assign _3478 = _3476 ? _3284 : _1267;
    assign _3484 = _3478 < _3483;
    assign _3485 = _3484 ? _3483 : _3478;
    assign _3319 = _3306 + _3568;
    assign _3315 = _3306 == _3604;
    assign _3316 = ~ _3315;
    assign _3313 = f_changed[2:2];
    assign _3317 = _3313 & _3316;
    assign _3320 = _3317 ? _3319 : _3306;
    assign _3310 = f_changed[2:2];
    assign _3311 = ~ _3310;
    assign _3309 = f_chg_now[2:2];
    assign _3312 = _3309 & _3311;
    assign _3322 = _3312 ? _3568 : _3320;
    assign _3303 = _375 == _1472;
    assign _3308 = _3303 ? _1267 : _3306;
    assign _3302 = _375 == _1471;
    assign _3323 = _3302 ? _3322 : _3308;
    assign _51 = _3323;
    always @(posedge _368) begin
        if (_366)
            _3306 <= _1267;
        else
            _3306 <= _51;
    end
    assign _3468 = f_watch[2:2];
    assign _3467 = f_changed[2:2];
    assign _3469 = _3467 & _3468;
    assign _3471 = _3469 ? _3306 : _1267;
    assign _3341 = _3328 + _3568;
    assign _3337 = _3328 == _3604;
    assign _3338 = ~ _3337;
    assign _3335 = f_changed[3:3];
    assign _3339 = _3335 & _3338;
    assign _3342 = _3339 ? _3341 : _3328;
    assign _3332 = f_changed[3:3];
    assign _3333 = ~ _3332;
    assign _3331 = f_chg_now[3:3];
    assign _3334 = _3331 & _3333;
    assign _3344 = _3334 ? _3568 : _3342;
    assign _3325 = _375 == _1472;
    assign _3330 = _3325 ? _1267 : _3328;
    assign _3324 = _375 == _1471;
    assign _3345 = _3324 ? _3344 : _3330;
    assign _52 = _3345;
    always @(posedge _368) begin
        if (_366)
            _3328 <= _1267;
        else
            _3328 <= _52;
    end
    assign _3463 = f_watch[3:3];
    assign _3462 = f_changed[3:3];
    assign _3464 = _3462 & _3463;
    assign _3466 = _3464 ? _3328 : _1267;
    assign _3472 = _3466 < _3471;
    assign _3473 = _3472 ? _3471 : _3466;
    assign _3486 = _3473 < _3485;
    assign _3487 = _3486 ? _3485 : _3473;
    assign _3363 = _3350 + _3568;
    assign _3359 = _3350 == _3604;
    assign _3360 = ~ _3359;
    assign _3357 = f_changed[4:4];
    assign _3361 = _3357 & _3360;
    assign _3364 = _3361 ? _3363 : _3350;
    assign _3354 = f_changed[4:4];
    assign _3355 = ~ _3354;
    assign _3353 = f_chg_now[4:4];
    assign _3356 = _3353 & _3355;
    assign _3366 = _3356 ? _3568 : _3364;
    assign _3347 = _375 == _1472;
    assign _3352 = _3347 ? _1267 : _3350;
    assign _3346 = _375 == _1471;
    assign _3367 = _3346 ? _3366 : _3352;
    assign _53 = _3367;
    always @(posedge _368) begin
        if (_366)
            _3350 <= _1267;
        else
            _3350 <= _53;
    end
    assign _3454 = f_watch[4:4];
    assign _3453 = f_changed[4:4];
    assign _3455 = _3453 & _3454;
    assign _3457 = _3455 ? _3350 : _1267;
    assign _3385 = _3372 + _3568;
    assign _3381 = _3372 == _3604;
    assign _3382 = ~ _3381;
    assign _3379 = f_changed[5:5];
    assign _3383 = _3379 & _3382;
    assign _3386 = _3383 ? _3385 : _3372;
    assign _3376 = f_changed[5:5];
    assign _3377 = ~ _3376;
    assign _3375 = f_chg_now[5:5];
    assign _3378 = _3375 & _3377;
    assign _3388 = _3378 ? _3568 : _3386;
    assign _3369 = _375 == _1472;
    assign _3374 = _3369 ? _1267 : _3372;
    assign _3368 = _375 == _1471;
    assign _3389 = _3368 ? _3388 : _3374;
    assign _54 = _3389;
    always @(posedge _368) begin
        if (_366)
            _3372 <= _1267;
        else
            _3372 <= _54;
    end
    assign _3449 = f_watch[5:5];
    assign _3448 = f_changed[5:5];
    assign _3450 = _3448 & _3449;
    assign _3452 = _3450 ? _3372 : _1267;
    assign _3458 = _3452 < _3457;
    assign _3459 = _3458 ? _3457 : _3452;
    assign _3407 = _3394 + _3568;
    assign _3403 = _3394 == _3604;
    assign _3404 = ~ _3403;
    assign _3401 = f_changed[6:6];
    assign _3405 = _3401 & _3404;
    assign _3408 = _3405 ? _3407 : _3394;
    assign _3398 = f_changed[6:6];
    assign _3399 = ~ _3398;
    assign _3397 = f_chg_now[6:6];
    assign _3400 = _3397 & _3399;
    assign _3410 = _3400 ? _3568 : _3408;
    assign _3391 = _375 == _1472;
    assign _3396 = _3391 ? _1267 : _3394;
    assign _3390 = _375 == _1471;
    assign _3411 = _3390 ? _3410 : _3396;
    assign _55 = _3411;
    always @(posedge _368) begin
        if (_366)
            _3394 <= _1267;
        else
            _3394 <= _55;
    end
    assign _3442 = f_watch[6:6];
    assign _3441 = f_changed[6:6];
    assign _3443 = _3441 & _3442;
    assign _3445 = _3443 ? _3394 : _1267;
    assign _3429 = _3416 + _3568;
    assign _3425 = _3416 == _3604;
    assign _3426 = ~ _3425;
    assign _3423 = f_changed[7:7];
    assign _3427 = _3423 & _3426;
    assign _3430 = _3427 ? _3429 : _3416;
    assign _3420 = f_changed[7:7];
    assign _3421 = ~ _3420;
    assign _3419 = f_chg_now[7:7];
    assign _3422 = _3419 & _3421;
    assign _3432 = _3422 ? _3568 : _3430;
    assign _3413 = _375 == _1472;
    assign _3418 = _3413 ? _1267 : _3416;
    assign _3412 = _375 == _1471;
    assign _3433 = _3412 ? _3432 : _3418;
    assign _56 = _3433;
    always @(posedge _368) begin
        if (_366)
            _3416 <= _1267;
        else
            _3416 <= _56;
    end
    assign _3437 = f_watch[7:7];
    assign _3436 = f_changed[7:7];
    assign _3438 = _3436 & _3437;
    assign _3440 = _3438 ? _3416 : _1267;
    assign _3446 = _3440 < _3445;
    assign _3447 = _3446 ? _3445 : _3440;
    assign _3460 = _3447 < _3459;
    assign _3461 = _3460 ? _3459 : _3447;
    assign _3488 = _3461 < _3487;
    assign _3489 = _3488 ? _3487 : _3461;
    assign _3490 = f_unexp_now ? _3489 : _1267;
    assign _3539 = f_amb_now ? _3538 : _3490;
    assign _3434 = ts_reg[2:0];
    assign _3540 = _3434 < _3539;
    assign _3542 = _3540 ? ts_hi_m1 : _3541;
    assign _3544 = { _3542,
                     _3543 };
    assign _3545 = { _3544,
                     _1400,
                     _2774,
                     _398 };
    always @(posedge _368) begin
        if (_366)
            _3548 <= _3603;
        else
            _3548 <= _3545;
    end
    assign _57 = _3548;
    always @(posedge _368) begin
        if (_366)
            _3565 <= _3603;
        else
            if (_3564)
                _3565 <= _57;
    end
    assign _3558 = _3556 + _3568;
    assign _3559 = _3553 ? _3558 : _3556;
    assign _58 = _3559;
    always @(posedge _368) begin
        if (_366)
            _3556 <= _1267;
        else
            _3556 <= _58;
    end
    always @* begin
        case (_3556)
        0:
            _3608 <= _3565;
        1:
            _3608 <= _3571;
        2:
            _3608 <= _3577;
        3:
            _3608 <= _3583;
        4:
            _3608 <= _3589;
        5:
            _3608 <= _3595;
        6:
            _3608 <= _3601;
        default:
            _3608 <= _3607;
        endcase
    end
    assign _59 = _3608;
    assign _7608 = _59[7:0];
    assign _7607 = _1528[2:0];
    always @* begin
        case (_7607)
        0:
            _7614 <= _7608;
        1:
            _7614 <= _7609;
        2:
            _7614 <= _7610;
        3:
            _7614 <= _7611;
        4:
            _7614 <= _7612;
        default:
            _7614 <= _7613;
        endcase
    end
    assign _7616 = _111 ? _1480 : _7614;
    assign _7605 = _62[31:24];
    assign _7604 = _62[23:16];
    assign _7603 = _62[15:8];
    assign _61 = ram_cov_rdata;
    assign _3609 = ~ f_sweeping;
    assign _3610 = _1508 & _3609;
    assign _3612 = _3610 ? _61 : _1447;
    assign _62 = _3612;
    assign _7602 = _62[7:0];
    assign _7601 = _1528[1:0];
    always @* begin
        case (_7601)
        0:
            _7606 <= _7602;
        1:
            _7606 <= _7603;
        2:
            _7606 <= _7604;
        default:
            _7606 <= _7605;
        endcase
    end
    assign _7596 = { _1467,
                     _7152 };
    assign _7594 = { _1267,
                     _5484 };
    assign _7592 = _63[15:8];
    assign _63 = _3615;
    assign _7591 = _63[7:0];
    assign _64 = _743;
    assign _7589 = _65[23:20];
    assign _7590 = { _2398,
                     _7589 };
    assign _7587 = _65[19:12];
    assign _7585 = _65[11:8];
    assign _7586 = { _2398,
                     _7585 };
    assign _3616 = { _1930,
                     _2282 };
    assign _65 = _3616;
    assign _7583 = _65[7:0];
    assign _7582 = _72[39:32];
    assign _7581 = _72[31:24];
    assign _7580 = _72[23:16];
    assign _7579 = _72[15:8];
    assign _3652 = _3646 + _2579;
    assign _3648 = _3646 == _1478;
    assign _3649 = ~ _3648;
    assign _3640 = ~ g_rx_push_0;
    assign _3637 = _2258 == _1267;
    assign _3638 = ~ _3637;
    assign _3634 = _1963 | _783;
    assign _3631 = ~ _2221;
    assign _3632 = _3630 & _3631;
    assign _3633 = _3632 & _1967;
    assign _3635 = _3633 & _3634;
    assign _3639 = _3635 & _3638;
    assign _3641 = _3639 & _3640;
    assign _3627 = _3622 & _3626;
    assign _3642 = _3627 | _3641;
    assign _3643 = _3642 | _104;
    assign _3650 = _3643 & _3649;
    assign _3653 = _3650 ? _3652 : _3646;
    assign _3655 = _3619 ? _1480 : _3653;
    assign _66 = _3655;
    always @(posedge _368) begin
        if (_366)
            _3646 <= _1480;
        else
            _3646 <= _66;
    end
    assign _3694 = _3688 + _2579;
    assign _3690 = _3688 == _1478;
    assign _3691 = ~ _3690;
    assign _3682 = ~ g_rx_push;
    assign _3679 = _1887 == _1267;
    assign _3680 = ~ _3679;
    assign _3676 = _1589 | _797;
    assign _3673 = ~ _1850;
    assign _3674 = _3672 & _3673;
    assign _3675 = _3674 & _1593;
    assign _3677 = _3675 & _3676;
    assign _3681 = _3677 & _3680;
    assign _3683 = _3681 & _3682;
    assign _3626 = _3623 ? _3625 : _757;
    assign _3668 = _3665 & _3626;
    assign _3669 = _3667 | _3668;
    assign _3684 = _3669 | _3683;
    assign _3685 = _3684 | _103;
    assign _3692 = _3685 & _3691;
    assign _3695 = _3692 ? _3694 : _3688;
    assign _3697 = _3619 ? _1480 : _3695;
    assign _67 = _3697;
    always @(posedge _368) begin
        if (_366)
            _3688 <= _1480;
        else
            _3688 <= _67;
    end
    assign _3740 = _3734 + _2579;
    assign _3736 = _3734 == _1478;
    assign _3737 = ~ _3736;
    assign _3730 = _3727 & _757;
    assign _3731 = _3729 | _3730;
    assign _3738 = _3731 & _3737;
    assign _3741 = _3738 ? _3740 : _3734;
    assign _3743 = _3619 ? _1480 : _3741;
    assign _68 = _3743;
    always @(posedge _368) begin
        if (_366)
            _3734 <= _1480;
        else
            _3734 <= _68;
    end
    assign _3753 = _3747 + _2579;
    assign _3749 = _3747 == _1478;
    assign _3750 = ~ _3749;
    assign _3751 = _3744 & _3750;
    assign _3754 = _3751 ? _3753 : _3747;
    assign _3756 = _3619 ? _1480 : _3754;
    assign _69 = _3756;
    always @(posedge _368) begin
        if (_366)
            _3747 <= _1480;
        else
            _3747 <= _69;
    end
    assign _3785 = _3779 + _2579;
    assign _3781 = _3779 == _1478;
    assign _3782 = ~ _3781;
    assign _3783 = _3776 & _3782;
    assign _3786 = _3783 ? _3785 : _3779;
    assign _3770 = _1458[5:5];
    assign _3769 = _3767 == _2398;
    assign _3771 = _3769 ? _3770 : _1259;
    assign _3772 = _3765 ? _3771 : _1259;
    assign _70 = _3772;
    always @(posedge _368) begin
        if (_366)
            _3619 <= _1259;
        else
            _3619 <= _70;
    end
    assign _3788 = _3619 ? _1480 : _3786;
    assign _71 = _3788;
    always @(posedge _368) begin
        if (_366)
            _3779 <= _1480;
        else
            _3779 <= _71;
    end
    assign _3789 = { _3779,
                     _3747,
                     _3734,
                     _3688,
                     _3646 };
    assign _72 = _3789;
    assign _7578 = _72[7:0];
    assign _7577 = _1528[3:0];
    always @* begin
        case (_7577)
        0:
            _7598 <= _7578;
        1:
            _7598 <= _7579;
        2:
            _7598 <= _7580;
        3:
            _7598 <= _7581;
        4:
            _7598 <= _7582;
        5:
            _7598 <= _7583;
        6:
            _7598 <= _7586;
        7:
            _7598 <= _7587;
        8:
            _7598 <= _7590;
        9:
            _7598 <= _64;
        10:
            _7598 <= _7591;
        11:
            _7598 <= _7592;
        12:
            _7598 <= _7594;
        13:
            _7598 <= _7596;
        default:
            _7598 <= _1480;
        endcase
    end
    assign _7574 = { _2875,
                     _803 };
    assign _73 = _1570;
    assign _7572 = { gnd,
                     _73 };
    assign _7571 = { _1267,
                     _2805 };
    assign _7568 = _2793[4:0];
    assign _7566 = _2793[5:5];
    assign _7569 = { _7566,
                     _2720,
                     _7568 };
    assign _7565 = 8'b01000000;
    assign _7564 = 8'b00100000;
    assign _7563 = 8'b00100100;
    assign _7562 = 8'b00000010;
    assign _3843 = 1'b1;
    assign _3805 = f_act_en & _3804;
    assign _3839 = _3805 & _3838;
    assign _3844 = _3839 ? _3843 : _3842;
    assign _3846 = _3792 ? _1259 : _3844;
    assign _74 = _3846;
    always @(posedge _368) begin
        if (_366)
            _3842 <= _1259;
        else
            _3842 <= _74;
    end
    assign _75 = _3842;
    assign _76 = f_sweeping;
    assign _77 = f_image_valid;
    assign _7561 = { _77,
                     _76,
                     _75,
                     _2875 };
    assign _3855 = _1528[3:0];
    assign _3857 = _3855 == _2388;
    assign _3858 = _3857 ? _1458 : _2608;
    assign _3859 = _3854 ? _3858 : _2608;
    assign _78 = _3859;
    always @(posedge _368) begin
        if (_366)
            _2608 <= _1480;
        else
            _2608 <= _78;
    end
    assign _3860 = _1528[3:0];
    assign _3862 = _3860 == _2393;
    assign _3863 = _3862 ? _1458 : _2611;
    assign _3864 = _3854 ? _3863 : _2611;
    assign _79 = _3864;
    always @(posedge _368) begin
        if (_366)
            _2611 <= _1480;
        else
            _2611 <= _79;
    end
    assign _3865 = _1528[3:0];
    assign _3867 = _3865 == _2398;
    assign _3868 = _3867 ? _1458 : _2614;
    assign _3869 = _3854 ? _3868 : _2614;
    assign _80 = _3869;
    always @(posedge _368) begin
        if (_366)
            _2614 <= _1480;
        else
            _2614 <= _80;
    end
    assign _7559 = _1528[3:0];
    always @* begin
        case (_7559)
        0:
            _7575 <= _2614;
        1:
            _7575 <= _2611;
        2:
            _7575 <= _2608;
        3:
            _7575 <= _7561;
        4:
            _7575 <= _7562;
        5:
            _7575 <= _7563;
        6:
            _7575 <= _7564;
        7:
            _7575 <= _7565;
        8:
            _7575 <= _7226;
        9:
            _7575 <= _7234;
        10:
            _7575 <= _7242;
        11:
            _7575 <= _7250;
        12:
            _7575 <= _7569;
        13:
            _7575 <= _7571;
        14:
            _7575 <= _7572;
        default:
            _7575 <= _7574;
        endcase
    end
    assign _7557 = _83[15:8];
    assign _3921 = _3919 ? _3568 : _3892;
    assign _3891 = f_lane0_out ? _3586 : _3574;
    assign _3892 = _3885 ? _3891 : _3888;
    assign _3922 = _2161 ? _3921 : _3892;
    assign _3924 = _3871 ? _1267 : _3922;
    assign _3926 = _3630 ? _1267 : _3924;
    assign _81 = _3926;
    always @(posedge _368) begin
        if (_366)
            _3888 <= _1267;
        else
            _3888 <= _81;
    end
    assign _3985 = { _783,
                     _786,
                     _789,
                     _792,
                     gnd,
                     _3888 };
    assign _3978 = _3976 ? _3568 : _3949;
    assign _3948 = f_lane1_out ? _3586 : _3574;
    assign _3949 = _3942 ? _3948 : _3945;
    assign _3979 = _1790 ? _3978 : _3949;
    assign _3981 = _3928 ? _1267 : _3979;
    assign _3983 = _3672 ? _1267 : _3981;
    assign _82 = _3983;
    always @(posedge _368) begin
        if (_366)
            _3945 <= _1267;
        else
            _3945 <= _82;
    end
    assign _3984 = { _797,
                     _800,
                     _810,
                     _817,
                     gnd,
                     _3945 };
    assign _3986 = { _3984,
                     _3985 };
    assign _83 = _3986;
    assign _7556 = _83[7:0];
    assign _7555 = _3992[23:16];
    assign _7554 = _3992[15:8];
    assign _3991 = 24'b000000000000000000000000;
    assign _4003 = _86[31:8];
    assign _3999 = _1528[3:0];
    assign _4001 = _3999 == _2358;
    assign _3997 = _1442 == _1267;
    assign _3995 = _1434 & _1439;
    assign _3998 = _3995 & _3997;
    assign _4002 = _3998 & _4001;
    assign _4004 = _4002 ? _4003 : _3992;
    assign _4005 = _3994 ? _4004 : _3992;
    assign _4006 = _3989 ? _4005 : _3992;
    assign _84 = _4006;
    always @(posedge _368) begin
        if (_366)
            _3992 <= _3991;
        else
            _3992 <= _84;
    end
    assign _7553 = _3992[7:0];
    assign _4007 = 32'b00000000000000000000000000000001;
    assign _4008 = ts_reg + _4007;
    assign _85 = _4008;
    always @(posedge _368) begin
        if (_366)
            ts_reg <= _1447;
        else
            ts_reg <= _85;
    end
    assign _86 = ts_reg;
    assign _7552 = _86[7:0];
    assign _87 = _1400;
    assign _7551 = { _2720,
                     _87 };
    assign _4081 = _4077 ? _4069 : _4080;
    assign _4083 = _3792 ? _1267 : _4081;
    assign _88 = _4083;
    always @(posedge _368) begin
        if (_366)
            _4080 <= _1267;
        else
            _4080 <= _88;
    end
    assign _89 = _4080;
    assign _4076 = ~ _4075;
    assign _4066 = _4014 ? _3568 : _3574;
    assign _4063 = _4038 ? _3580 : _3586;
    assign _4067 = _4030 ? _4066 : _4063;
    assign _4059 = _4047 ? _3592 : _3598;
    assign _4060 = _4052 ? _4059 : _3604;
    assign _4068 = _4043 ? _4067 : _4060;
    assign _4051 = _4050 & _3623;
    assign _4044 = _1913 | _1506;
    assign _4045 = _4044 | _4022;
    assign _4046 = _4045 | _1560;
    assign _4047 = f_sweeping & _4046;
    assign _4052 = _4047 | _4051;
    assign _4053 = _4052 | _1576;
    assign _4039 = f_image_valid & _2514;
    assign _4040 = ~ _4039;
    assign _4041 = _2499 & _4040;
    assign _4036 = _4033[1:1];
    assign _4037 = _4036 & _2441;
    assign _4091 = _1528[5:5];
    assign _4093 = _4091 == _1259;
    assign _4095 = _4093 ? _1471 : _2720;
    assign _4088 = _1528[5:5];
    assign _4090 = _4088 == _3843;
    assign _4097 = _4090 ? _1472 : _4095;
    assign _4098 = _4086 ? _4097 : _2720;
    assign _90 = _4098;
    always @(posedge _368) begin
        if (_366)
            _4033 <= _2720;
        else
            _4033 <= _90;
    end
    assign _4034 = _4033[0:0];
    assign _4035 = _4034 & _2415;
    assign _4038 = _4035 | _4037;
    assign _4042 = _4038 | _4041;
    assign _91 = _1396;
    always @(posedge _368) begin
        if (_366)
            _1464 <= _1259;
        else
            _1464 <= _91;
    end
    assign _4027 = _1396 | _1464;
    assign _4026 = _1506 & _1508;
    assign _4028 = _4026 & _4027;
    assign _4024 = ~ _1508;
    assign _4021 = _1442 == _3574;
    assign _4016 = _1426 == _1267;
    assign _4017 = _3989 & _4016;
    assign _4018 = _4017 & _1434;
    assign _4019 = _4018 & _1439;
    assign _4022 = _4019 & _4021;
    assign _1530 = 2'b11;
    assign _1529 = _1528[1:0];
    assign _1531 = _1529 == _1530;
    assign _4101 = _1531 ? _3843 : _1259;
    assign _1444 = _1442 == _3574;
    assign _1445 = _1441 & _1444;
    assign _4102 = _1445 ? _4101 : _1259;
    assign _92 = _4102;
    always @(posedge _368) begin
        if (_366)
            _1506 <= _1259;
        else
            _1506 <= _92;
    end
    assign _4023 = _1506 | _4022;
    assign _4025 = _4023 & _4024;
    assign _4029 = _4025 | _4028;
    assign _4013 = ~ _1508;
    assign _4012 = _1913 | _4011;
    assign _4014 = _4012 & _4013;
    assign _4030 = _4014 | _4029;
    assign _4043 = _4030 | _4042;
    assign _4054 = _4043 | _4053;
    assign _4069 = _4054 ? _4068 : _1267;
    assign _4071 = _4069 == _1267;
    assign _4072 = ~ _4071;
    assign _4077 = _4072 & _4076;
    assign _4109 = _4077 ? _3843 : _4075;
    assign _4105 = _1458[3:3];
    assign _4104 = _3767 == _2398;
    assign _4106 = _4104 ? _4105 : _1259;
    assign _4107 = _3765 ? _4106 : _1259;
    assign _93 = _4107;
    always @(posedge _368) begin
        if (_366)
            _3792 <= _1259;
        else
            _3792 <= _93;
    end
    assign _4111 = _3792 ? _1259 : _4109;
    assign _94 = _4111;
    always @(posedge _368) begin
        if (_366)
            _4075 <= _1259;
        else
            _4075 <= _94;
    end
    assign _95 = _4075;
    assign _96 = f_tx_empty;
    assign _97 = _1401;
    always @(posedge _368) begin
        if (_366)
            _1404 <= _1480;
        else
            _1404 <= _97;
    end
    assign _1401 = { _1400,
                     f_winner };
    assign _3774 = _1401 == _1404;
    assign _3775 = ~ _3774;
    assign _4112 = ~ _1396;
    assign _4113 = _1393 & _4112;
    assign _98 = _4113;
    always @(posedge _368) begin
        if (_366)
            _1396 <= _1259;
        else
            _1396 <= _98;
    end
    assign _1392 = _1391[2:2];
    assign _1393 = _1388 & _1392;
    assign _3773 = _1393 & _1396;
    assign _3776 = _3773 & _3775;
    assign _4115 = _3776 ? _3843 : _2783;
    assign _4117 = _2515 ? _1259 : _4115;
    assign _99 = _4117;
    always @(posedge _368) begin
        if (_366)
            _2783 <= _1259;
        else
            _2783 <= _99;
    end
    assign _100 = _2783;
    assign _3744 = _186 & _3067;
    assign _4122 = _3744 ? _3843 : _4120;
    assign _4124 = _2515 ? _1259 : _4122;
    assign _101 = _4124;
    always @(posedge _368) begin
        if (_366)
            _4120 <= _1259;
        else
            _4120 <= _101;
    end
    assign _102 = _4120;
    assign _4125 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4125;
    assign _103 = f_pkt_drop1;
    assign _4127 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4127;
    assign _104 = f_pkt_drop0;
    assign _4134 = _104 | _103;
    assign _4132 = _308 & _3625;
    assign _3728 = ~ _3727;
    assign _3721 = f_eng_wait & f_eng_push;
    assign _3729 = _3721 & _3728;
    assign _3666 = ~ _3665;
    assign _3662 = _3658 & _3661;
    assign _3667 = _3662 & _3666;
    assign _4129 = _3667 | _3729;
    assign _105 = _4129;
    assign _4130 = f_rx_push & _757;
    assign _4131 = _4130 | _105;
    assign _4133 = _4131 | _4132;
    assign _4135 = _4133 | _4134;
    assign _4137 = _4135 ? _3843 : _2780;
    assign _4139 = _2515 ? _1259 : _4137;
    assign _106 = _4139;
    always @(posedge _368) begin
        if (_366)
            _2780 <= _1259;
        else
            _2780 <= _106;
    end
    assign _107 = _2780;
    assign _7549 = { _107,
                     _102,
                     _100,
                     _96,
                     _95,
                     _89 };
    assign _4141 = _3767 == _2378;
    assign _4142 = _4141 ? _1458 : _2605;
    assign _4143 = _3765 ? _4142 : _2605;
    assign _108 = _4143;
    always @(posedge _368) begin
        if (_366)
            _2605 <= _1480;
        else
            _2605 <= _108;
    end
    assign _7548 = { _2720,
                     _2511 };
    assign _7546 = { _2720,
                     _2506 };
    assign _109 = f_in_fetch;
    assign _110 = _3625;
    assign _111 = _2812;
    assign _7543 = ~ _111;
    assign _112 = _2867;
    assign _7542 = ~ _112;
    assign _2744 = _487[60:60];
    assign _2745 = f_in_eval & _2744;
    assign _113 = _2745;
    assign _4152 = _487[61:61];
    assign _4153 = f_entry_now & _4152;
    assign _4155 = _4153 ? _3843 : _2818;
    assign _4146 = _1458[2:2];
    assign _4145 = _3767 == _2398;
    assign _4147 = _4145 ? _4146 : _1259;
    assign _4148 = _3765 ? _4147 : _1259;
    assign _114 = _4148;
    always @(posedge _368) begin
        if (_366)
            _4151 <= _1259;
        else
            _4151 <= _114;
    end
    assign _4157 = _4151 ? _1259 : _4155;
    assign _4159 = _2515 ? _1259 : _4157;
    assign _115 = _4159;
    always @(posedge _368) begin
        if (_366)
            _2818 <= _1259;
        else
            _2818 <= _115;
    end
    assign _4176 = _117 + _2393;
    assign _4174 = _117 - _2393;
    assign _4177 = _3069 ? _4176 : _4174;
    assign _3552 = ~ _2812;
    assign _4165 = _1528[2:0];
    assign _4167 = _4165 == _3592;
    assign _4163 = _1442 == _3580;
    assign _4164 = _4161 & _4163;
    assign _4168 = _4164 & _4167;
    assign _4171 = _4168 ? _3843 : _1259;
    assign _116 = _4171;
    always @(posedge _368) begin
        if (_366)
            _3551 <= _1259;
        else
            _3551 <= _116;
    end
    assign _3553 = _3551 & _3552;
    assign _3067 = _117 == _2358;
    assign _3068 = ~ _3067;
    assign _3069 = _186 & _3068;
    assign _4172 = _3069 ^ _3553;
    assign _4178 = _4172 ? _4177 : _117;
    always @(posedge _368) begin
        if (_366)
            _4181 <= _2398;
        else
            _4181 <= _4178;
    end
    assign _117 = _4181;
    assign _2812 = _117 == _2398;
    assign _2813 = ~ _2812;
    assign _4185 = _1458[4:0];
    assign _4182 = _1528[3:0];
    assign _4184 = _4182 == _2333;
    assign _4186 = _4184 ? _4185 : _2805;
    assign _4187 = _3854 ? _4186 : _2805;
    assign _118 = _4187;
    always @(posedge _368) begin
        if (_366)
            _2805 <= _2875;
        else
            _2805 <= _118;
    end
    assign _2806 = { gnd,
                     _2805 };
    assign _2807 = _2806 < _309;
    assign _2808 = ~ _2807;
    assign _2802 = _2793[5:5];
    assign _2809 = _2802 & _2808;
    assign _2792 = 6'b000000;
    assign _4192 = _1458[4:0];
    assign _4191 = _1458[7:7];
    assign _4193 = { _4191,
                     _4192 };
    assign _4188 = _1528[3:0];
    assign _4190 = _4188 == _2338;
    assign _4194 = _4190 ? _4193 : _2793;
    assign _4195 = _3854 ? _4194 : _2793;
    assign _119 = _4195;
    always @(posedge _368) begin
        if (_366)
            _2793 <= _2792;
        else
            _2793 <= _119;
    end
    assign _2794 = _2793[4:0];
    assign _2796 = _2794 == _2875;
    assign _2798 = _2796 ? _2881 : _2794;
    assign _2799 = { gnd,
                     _2798 };
    assign _2800 = f_rx_rc < _2799;
    assign _2801 = ~ _2800;
    assign _2810 = _2801 | _2809;
    assign _2814 = _2810 | _2813;
    assign _2815 = _2814 | _2749;
    assign _2819 = _2815 | _2818;
    assign _120 = _2819;
    assign _4200 = f_policy == _1530;
    assign _4202 = _4200 ? _3843 : _2749;
    assign _4198 = f_policy == _2720;
    assign _4204 = _4198 ? _3843 : _4202;
    assign _4205 = f_viol_now ? _4204 : _2749;
    assign _4206 = _1388 ? _2749 : _4205;
    assign _4196 = _375 == _1472;
    assign _4207 = _4196 ? _4206 : _2749;
    assign _4209 = _2515 ? _1259 : _4207;
    assign _121 = _4209;
    always @(posedge _368) begin
        if (_366)
            _2749 <= _1259;
        else
            _2749 <= _121;
    end
    assign _122 = _2749;
    assign _7475 = f_entry_now ? _1472 : _375;
    assign _7471 = _4225 ? _1471 : _375;
    assign _7462 = f_policy == _1530;
    assign _7464 = _7462 ? _2720 : _375;
    assign _7461 = f_policy == _1472;
    assign _7466 = _7461 ? _1471 : _7464;
    assign _7460 = f_policy == _2720;
    assign _7468 = _7460 ? _2720 : _7466;
    assign _7469 = f_viol_now ? _7468 : _375;
    assign _1383 = f_chgmask3 & f_multi_eff;
    assign _1385 = _1383 == _1480;
    assign _1376 = _1331 == _1256;
    assign _1371 = 16'b0000000000000000;
    assign _1372 = _1331 == _1371;
    assign _1373 = _1372 & _1353;
    assign _1370 = _1307 == _1327;
    assign _1374 = _1370 | _1373;
    assign _1377 = _1306 ? _1376 : _1374;
    assign _1367 = _852[3:0];
    assign _1369 = _1367 == _2398;
    assign _1378 = _1369 | _1377;
    assign _1365 = _1331 == _1256;
    assign _1361 = _1331 == _1371;
    assign _1362 = _1361 & _1353;
    assign _1359 = _1307 == _1327;
    assign _1363 = _1359 | _1362;
    assign _1366 = _1306 ? _1365 : _1363;
    assign _1357 = _1318 == _1256;
    assign _1352 = { _1274,
                     f_adjage3 };
    assign _1353 = _1304 < _1352;
    assign _1350 = _1318 == _1371;
    assign _1354 = _1350 & _1353;
    assign _1348 = _1307 == _1315;
    assign _1355 = _1348 | _1354;
    assign _1358 = _1306 ? _1357 : _1355;
    assign _1347 = _894[104:103];
    always @* begin
        case (_1347)
        0:
            _1379 <= vdd;
        1:
            _1379 <= _1358;
        2:
            _1379 <= _1366;
        default:
            _1379 <= _1378;
        endcase
    end
    assign _1346 = ~ _825;
    assign _1380 = _1346 | _1379;
    assign _1339 = _894[62:62];
    assign _1338 = _1336 == _2398;
    assign _1340 = _1338 & _1339;
    assign _1341 = _1340 & f_tx_last;
    assign _1342 = ~ _1341;
    assign _1336 = _894[61:58];
    always @* begin
        case (_1336)
        0:
            _1343 <= _1342;
        1:
            _1343 <= _745;
        2:
            _1343 <= _749;
        3:
            _1343 <= _753;
        4:
            _1343 <= f_tx_empty;
        5:
            _1343 <= _757;
        6:
            _1343 <= f_flag6;
        7:
            _1343 <= _778;
        8:
            _1343 <= _783;
        9:
            _1343 <= _786;
        10:
            _1343 <= _789;
        11:
            _1343 <= _792;
        12:
            _1343 <= _797;
        13:
            _1343 <= _800;
        14:
            _1343 <= _814;
        default:
            _1343 <= _817;
        endcase
    end
    assign _1344 = _1343 ^ _1339;
    assign _1331 = _894[57:42];
    assign _1333 = _1331 == _1256;
    assign _1326 = 17'b00000000000000000;
    assign _1322 = _1204[57:42];
    assign _1323 = { gnd,
                     _1322 };
    assign _1324 = _1323 + _1311;
    always @(posedge _368) begin
        if (_366)
            _1327 <= _1326;
        else
            _1327 <= _1324;
    end
    assign _1328 = _1327 < _1307;
    assign _1329 = ~ _1328;
    assign _1318 = _894[41:26];
    assign _1320 = _1318 == _1371;
    assign _1310 = 14'b00000000000000;
    assign _1311 = { _1310,
                     _1243 };
    assign _1308 = _1204[41:26];
    assign _1309 = { gnd,
                     _1308 };
    assign _1312 = _1309 + _1311;
    always @(posedge _368) begin
        if (_366)
            _1315 <= _1326;
        else
            _1315 <= _1312;
    end
    assign _1307 = { gnd,
                     _1304 };
    assign _1316 = _1307 < _1315;
    assign _1317 = ~ _1316;
    assign _1321 = _1317 | _1320;
    assign _1330 = _1321 & _1329;
    assign _1249 = _894[25:24];
    always @* begin
        case (_1249)
        0:
            _1304 <= f_clk0;
        1:
            _1304 <= _434;
        2:
            _1304 <= _437;
        default:
            _1304 <= _437;
        endcase
    end
    assign _1306 = _1304 == _1256;
    assign _1334 = _1306 ? _1333 : _1330;
    assign _1298 = f_changed_all & f_chgmask3;
    assign _1300 = _1298 == _1480;
    assign _1301 = ~ _1300;
    assign _1297 = f_chgmask3 == _1480;
    assign _1302 = _1297 | _1301;
    assign _1291 = _894[7:0];
    assign _1289 = _894[15:8];
    assign _1290 = _398 ^ _1289;
    assign _1292 = _1290 & _1291;
    assign _1294 = _1292 == _1480;
    assign _1295 = f_valid3 & _1294;
    assign _1303 = _1295 & _1302;
    assign _1335 = _1303 & _1334;
    assign _1345 = _1335 & _1344;
    assign _1381 = _1345 & _1380;
    assign _1382 = f_in_eval & _1381;
    assign _1386 = _1382 & _1385;
    assign f_fire3 = _1386 & _909;
    assign _874 = f_chgmask0 & f_multi_eff;
    assign _876 = _874 == _1480;
    assign _862 = _726 == _1256;
    assign _858 = _726 == _1371;
    assign _859 = _858 & _836;
    assign _856 = _442 == _722;
    assign _860 = _856 | _859;
    assign _863 = _440 ? _862 : _860;
    assign _853 = _852[3:0];
    assign _855 = _853 == _2398;
    assign _864 = _855 | _863;
    assign _848 = _726 == _1256;
    assign _844 = _726 == _1371;
    assign _845 = _844 & _836;
    assign _842 = _442 == _722;
    assign _846 = _842 | _845;
    assign _849 = _440 ? _848 : _846;
    assign _840 = _713 == _1256;
    assign _835 = { _1274,
                    f_adjage0 };
    assign _836 = _438 < _835;
    assign _830 = _713 == _1371;
    assign _837 = _830 & _836;
    assign _828 = _442 == _710;
    assign _838 = _828 | _837;
    assign _841 = _440 ? _840 : _838;
    assign _827 = _391[104:103];
    always @* begin
        case (_827)
        0:
            _865 <= vdd;
        1:
            _865 <= _841;
        2:
            _865 <= _849;
        default:
            _865 <= _864;
        endcase
    end
    assign _826 = ~ _825;
    assign _866 = _826 | _865;
    assign _734 = _391[62:62];
    assign _733 = _731 == _2398;
    assign _735 = _733 & _734;
    assign _739 = _735 & f_tx_last;
    assign _740 = ~ _739;
    assign _731 = _391[61:58];
    always @* begin
        case (_731)
        0:
            _818 <= _740;
        1:
            _818 <= _745;
        2:
            _818 <= _749;
        3:
            _818 <= _753;
        4:
            _818 <= f_tx_empty;
        5:
            _818 <= _757;
        6:
            _818 <= f_flag6;
        7:
            _818 <= _778;
        8:
            _818 <= _783;
        9:
            _818 <= _786;
        10:
            _818 <= _789;
        11:
            _818 <= _792;
        12:
            _818 <= _797;
        13:
            _818 <= _800;
        14:
            _818 <= _814;
        default:
            _818 <= _817;
        endcase
    end
    assign _819 = _818 ^ _734;
    assign _726 = _391[57:42];
    assign _728 = _726 == _1256;
    assign _717 = _465[57:42];
    assign _718 = { gnd,
                    _717 };
    assign _719 = _718 + _706;
    always @(posedge _368) begin
        if (_366)
            _722 <= _1326;
        else
            _722 <= _719;
    end
    assign _723 = _722 < _442;
    assign _724 = ~ _723;
    assign _713 = _391[41:26];
    assign _715 = _713 == _1371;
    assign _706 = { _1310,
                    _705 };
    assign _466 = _465[41:26];
    assign _467 = { gnd,
                    _466 };
    assign _707 = _467 + _706;
    always @(posedge _368) begin
        if (_366)
            _710 <= _1326;
        else
            _710 <= _707;
    end
    assign _442 = { gnd,
                    _438 };
    assign _711 = _442 < _710;
    assign _712 = ~ _711;
    assign _716 = _712 | _715;
    assign _725 = _716 & _724;
    assign _428 = _391[25:24];
    always @* begin
        case (_428)
        0:
            _438 <= f_clk0;
        1:
            _438 <= _434;
        2:
            _438 <= _437;
        default:
            _438 <= _437;
        endcase
    end
    assign _440 = _438 == _1256;
    assign _729 = _440 ? _728 : _725;
    assign _422 = f_changed_all & f_chgmask0;
    assign _424 = _422 == _1480;
    assign _425 = ~ _424;
    assign _408 = f_chgmask0 == _1480;
    assign _426 = _408 | _425;
    assign _401 = _391[7:0];
    assign _399 = _391[15:8];
    assign _400 = _398 ^ _399;
    assign _402 = _400 & _401;
    assign _404 = _402 == _1480;
    assign _7200 = f_beat + _3568;
    assign _4226 = _4225 ? _4223 : _1400;
    assign _4213 = _2515 ? _2511 : _4212;
    assign _123 = _4213;
    always @(posedge _368) begin
        if (_366)
            _4212 <= _2792;
        else
            _4212 <= _123;
    end
    assign _4216 = f_policy == _1472;
    assign _4217 = _4216 ? _4212 : _1400;
    assign _4218 = f_viol_now ? _4217 : _1400;
    assign _4227 = _1388 ? _4226 : _4218;
    assign _4214 = _375 == _1472;
    assign _4228 = _4214 ? _4227 : _1400;
    assign _4229 = _2515 ? _2506 : _4228;
    assign _124 = _4229;
    always @(posedge _368) begin
        if (_366)
            _1400 <= _2792;
        else
            _1400 <= _124;
    end
    assign _4222 = _894[110:105];
    assign _4221 = _888[110:105];
    assign _4220 = _882[110:105];
    assign _4219 = _391[110:105];
    always @* begin
        case (f_winner)
        0:
            _4223 <= _4219;
        1:
            _4223 <= _4220;
        2:
            _4223 <= _4221;
        default:
            _4223 <= _4222;
        endcase
    end
    assign _4224 = _4223 == _1400;
    assign _4225 = ~ _4224;
    assign _7196 = _4225 ? _1267 : f_beat;
    assign _7191 = f_policy == _1472;
    assign _7193 = _7191 ? _1267 : f_beat;
    assign _2767 = f_changed_all & f_watch;
    assign _2769 = _2767 == _1480;
    assign _2770 = ~ _2769;
    assign _2765 = ~ _1388;
    assign _2766 = f_in_eval & _2765;
    assign f_unexp_now = _2766 & _2770;
    assign _4233 = ~ f_amb_now;
    assign _4234 = _2764 & _4233;
    assign _4236 = _4234 ? _3843 : _4232;
    assign _4237 = _1388 ? _4232 : _4236;
    assign _4232 = f_act_en ? _1259 : _2762;
    assign _4230 = _375 == _1472;
    assign _4238 = _4230 ? _4237 : _4232;
    assign _125 = _4238;
    always @(posedge _368) begin
        if (_366)
            _2762 <= _1259;
        else
            _2762 <= _125;
    end
    assign _2763 = ~ _2762;
    assign _7185 = { _1274,
                     _7060 };
    assign _7181 = 16'b0000000000000001;
    assign _7182 = f_clk0 + _7181;
    assign _7178 = f_clk0 == _1256;
    assign _7179 = ~ _7178;
    assign _7180 = f_tick & _7179;
    assign _7183 = _7180 ? _7182 : f_clk0;
    assign _7046 = _487[26:24];
    assign _7044 = _894[93:91];
    assign _7043 = _888[93:91];
    assign _7042 = _882[93:91];
    assign _7041 = _391[93:91];
    assign _1192 = f_chgmask2 & f_multi_eff;
    assign _1194 = _1192 == _1480;
    assign _1185 = _1137 == _1256;
    assign _1181 = _1137 == _1371;
    assign _1182 = _1181 & _1162;
    assign _1179 = _1073 == _1133;
    assign _1183 = _1179 | _1182;
    assign _1186 = _1072 ? _1185 : _1183;
    assign _1176 = _852[3:0];
    assign _1178 = _1176 == _2398;
    assign _1187 = _1178 | _1186;
    assign _1174 = _1137 == _1256;
    assign _1170 = _1137 == _1371;
    assign _1171 = _1170 & _1162;
    assign _1168 = _1073 == _1133;
    assign _1172 = _1168 | _1171;
    assign _1175 = _1072 ? _1174 : _1172;
    assign _1166 = _1124 == _1256;
    assign _1161 = { _1274,
                     f_adjage2 };
    assign _1162 = _1070 < _1161;
    assign _1156 = _1124 == _1371;
    assign _1163 = _1156 & _1162;
    assign _1154 = _1073 == _1121;
    assign _1164 = _1154 | _1163;
    assign _1167 = _1072 ? _1166 : _1164;
    assign _1153 = _888[104:103];
    always @* begin
        case (_1153)
        0:
            _1188 <= vdd;
        1:
            _1188 <= _1167;
        2:
            _1188 <= _1175;
        default:
            _1188 <= _1187;
        endcase
    end
    assign _1152 = ~ _825;
    assign _1189 = _1152 | _1188;
    assign _1145 = _888[62:62];
    assign _1144 = _1142 == _2398;
    assign _1146 = _1144 & _1145;
    assign _1147 = _1146 & f_tx_last;
    assign _1148 = ~ _1147;
    assign _1142 = _888[61:58];
    always @* begin
        case (_1142)
        0:
            _1149 <= _1148;
        1:
            _1149 <= _745;
        2:
            _1149 <= _749;
        3:
            _1149 <= _753;
        4:
            _1149 <= f_tx_empty;
        5:
            _1149 <= _757;
        6:
            _1149 <= f_flag6;
        7:
            _1149 <= _778;
        8:
            _1149 <= _783;
        9:
            _1149 <= _786;
        10:
            _1149 <= _789;
        11:
            _1149 <= _792;
        12:
            _1149 <= _797;
        13:
            _1149 <= _800;
        14:
            _1149 <= _814;
        default:
            _1149 <= _817;
        endcase
    end
    assign _1150 = _1149 ^ _1145;
    assign _1137 = _888[57:42];
    assign _1139 = _1137 == _1256;
    assign _1128 = _1074[57:42];
    assign _1129 = { gnd,
                     _1128 };
    assign _1130 = _1129 + _1117;
    always @(posedge _368) begin
        if (_366)
            _1133 <= _1326;
        else
            _1133 <= _1130;
    end
    assign _1134 = _1133 < _1073;
    assign _1135 = ~ _1134;
    assign _1124 = _888[41:26];
    assign _1126 = _1124 == _1371;
    assign _1117 = { _1310,
                     _1116 };
    assign _1075 = _1074[41:26];
    assign _1076 = { gnd,
                     _1075 };
    assign _1118 = _1076 + _1117;
    always @(posedge _368) begin
        if (_366)
            _1121 <= _1326;
        else
            _1121 <= _1118;
    end
    assign _1073 = { gnd,
                     _1070 };
    assign _1122 = _1073 < _1121;
    assign _1123 = ~ _1122;
    assign _1127 = _1123 | _1126;
    assign _1136 = _1127 & _1135;
    assign _1069 = _888[25:24];
    always @* begin
        case (_1069)
        0:
            _1070 <= f_clk0;
        1:
            _1070 <= _434;
        2:
            _1070 <= _437;
        default:
            _1070 <= _437;
        endcase
    end
    assign _1072 = _1070 == _1256;
    assign _1140 = _1072 ? _1139 : _1136;
    assign _1063 = f_changed_all & f_chgmask2;
    assign _1065 = _1063 == _1480;
    assign _1066 = ~ _1065;
    assign _1062 = f_chgmask2 == _1480;
    assign _1067 = _1062 | _1066;
    assign _1056 = _888[7:0];
    assign _1054 = _888[15:8];
    assign _1055 = _398 ^ _1054;
    assign _1057 = _1055 & _1056;
    assign _1059 = _1057 == _1480;
    assign _1060 = f_valid2 & _1059;
    assign _1068 = _1060 & _1067;
    assign _1141 = _1068 & _1140;
    assign _1151 = _1141 & _1150;
    assign _1190 = _1151 & _1189;
    assign _1191 = f_in_eval & _1190;
    assign _1195 = _1191 & _1194;
    assign f_fire2 = _1195 & _909;
    assign _1199 = f_fire2 ? _1472 : _1530;
    assign f_policy = _487[59:58];
    assign _908 = f_policy == _1471;
    assign f_valid3 = _894[111:111];
    assign _898 = f_valid3 ? f_chgmask3 : _1480;
    assign f_valid2 = _888[111:111];
    assign _892 = f_valid2 ? f_chgmask2 : _1480;
    assign _886 = f_valid1 ? f_chgmask1 : _1480;
    assign _880 = f_valid0 ? f_chgmask0 : _1480;
    assign _881 = f_watch | _880;
    assign _887 = _881 | _886;
    assign _893 = _887 | _892;
    assign f_relevant = _893 | _898;
    assign _900 = f_multi_eff & f_relevant;
    assign _902 = _900 == _1480;
    assign _903 = ~ _902;
    assign f_amb_now = f_in_eval & _903;
    assign _905 = ~ f_amb_now;
    assign _909 = _905 | _908;
    assign _872 = f_changed & f_chg_now;
    assign _4243 = f_changed & f_chg_now;
    assign _4244 = _871 | _4243;
    assign _4240 = _375 == _1472;
    assign _4242 = _4240 ? _1480 : _871;
    assign _4239 = _375 == _1471;
    assign _4245 = _4239 ? _4244 : _4242;
    assign _4247 = _2515 ? _1480 : _4245;
    assign _126 = _4247;
    always @(posedge _368) begin
        if (_366)
            _871 <= _1480;
        else
            _871 <= _126;
    end
    assign f_multi_eff = _871 | _872;
    assign _1049 = f_chgmask1 & f_multi_eff;
    assign _1051 = _1049 == _1480;
    assign _1042 = _994 == _1256;
    assign _1038 = _994 == _1371;
    assign _1039 = _1038 & _1019;
    assign _1036 = _930 == _990;
    assign _1040 = _1036 | _1039;
    assign _1043 = _929 ? _1042 : _1040;
    assign _851 = 16'b1010110011100001;
    assign _4252 = _852[10:10];
    assign _4251 = _852[12:12];
    assign _4253 = _4251 ^ _4252;
    assign _4250 = _852[13:13];
    assign _4254 = _4250 ^ _4253;
    assign _4249 = _852[15:15];
    assign _4255 = _4249 ^ _4254;
    assign _4248 = _852[14:0];
    assign _4256 = { _4248,
                     _4255 };
    assign _127 = _4256;
    always @(posedge _368) begin
        if (_366)
            _852 <= _851;
        else
            _852 <= _127;
    end
    assign _1033 = _852[3:0];
    assign _1035 = _1033 == _2398;
    assign _1044 = _1035 | _1043;
    assign _1031 = _994 == _1256;
    assign _1027 = _994 == _1371;
    assign _1028 = _1027 & _1019;
    assign _1025 = _930 == _990;
    assign _1029 = _1025 | _1028;
    assign _1032 = _929 ? _1031 : _1029;
    assign _1023 = _981 == _1256;
    assign _1018 = { _1274,
                     f_adjage1 };
    assign _1019 = _927 < _1018;
    assign _1013 = _981 == _1371;
    assign _1020 = _1013 & _1019;
    assign _1011 = _930 == _978;
    assign _1021 = _1011 | _1020;
    assign _1024 = _929 ? _1023 : _1021;
    assign _1010 = _882[104:103];
    always @* begin
        case (_1010)
        0:
            _1045 <= vdd;
        1:
            _1045 <= _1024;
        2:
            _1045 <= _1032;
        default:
            _1045 <= _1044;
        endcase
    end
    assign _4257 = _1391[1:0];
    assign _4258 = _2515 ? _4257 : _823;
    assign _128 = _4258;
    always @(posedge _368) begin
        if (_366)
            _823 <= _2720;
        else
            _823 <= _128;
    end
    assign _825 = _823 == _1472;
    assign _1009 = ~ _825;
    assign _1046 = _1009 | _1045;
    assign _4262 = _3976 ? _3843 : _4260;
    assign _4260 = _3942 ? _3843 : _817;
    assign _4263 = _1790 ? _4262 : _4260;
    assign _4265 = _3928 ? _1259 : _4263;
    assign _4267 = _3672 ? _1259 : _4265;
    assign _129 = _4267;
    always @(posedge _368) begin
        if (_366)
            _817 <= _1259;
        else
            _817 <= _129;
    end
    assign _4771 = _4286[7:0];
    assign _4772 = _4771 == _4570;
    assign _4737 = _4286[7:0];
    assign _4738 = _4737 + _4570;
    assign _4739 = { _1480,
                     _4738 };
    assign _4733 = 16'b1010000000000001;
    assign _4731 = _4725[15:1];
    assign _4732 = { _1259,
                     _4731 };
    assign _4734 = _4732 ^ _4733;
    assign _4728 = _4725[15:1];
    assign _4729 = { _1259,
                     _4728 };
    assign _4721 = _4715[15:1];
    assign _4722 = { _1259,
                     _4721 };
    assign _4724 = _4722 ^ _4733;
    assign _4718 = _4715[15:1];
    assign _4719 = { _1259,
                     _4718 };
    assign _4711 = _4705[15:1];
    assign _4712 = { _1259,
                     _4711 };
    assign _4714 = _4712 ^ _4733;
    assign _4708 = _4705[15:1];
    assign _4709 = { _1259,
                     _4708 };
    assign _4701 = _4695[15:1];
    assign _4702 = { _1259,
                     _4701 };
    assign _4704 = _4702 ^ _4733;
    assign _4698 = _4695[15:1];
    assign _4699 = { _1259,
                     _4698 };
    assign _4691 = _4685[15:1];
    assign _4692 = { _1259,
                     _4691 };
    assign _4694 = _4692 ^ _4733;
    assign _4688 = _4685[15:1];
    assign _4689 = { _1259,
                     _4688 };
    assign _4681 = _4675[15:1];
    assign _4682 = { _1259,
                     _4681 };
    assign _4684 = _4682 ^ _4733;
    assign _4678 = _4675[15:1];
    assign _4679 = { _1259,
                     _4678 };
    assign _4671 = _4665[15:1];
    assign _4672 = { _1259,
                     _4671 };
    assign _4674 = _4672 ^ _4733;
    assign _4668 = _4665[15:1];
    assign _4669 = { _1259,
                     _4668 };
    assign _4661 = _4655[15:1];
    assign _4662 = { _1259,
                     _4661 };
    assign _4664 = _4662 ^ _4733;
    assign _4658 = _4655[15:1];
    assign _4659 = { _1259,
                     _4658 };
    assign _4654 = { _1480,
                     _4570 };
    assign _4655 = _4286 ^ _4654;
    assign _4656 = _4655[0:0];
    assign _4665 = _4656 ? _4664 : _4659;
    assign _4666 = _4665[0:0];
    assign _4675 = _4666 ? _4674 : _4669;
    assign _4676 = _4675[0:0];
    assign _4685 = _4676 ? _4684 : _4679;
    assign _4686 = _4685[0:0];
    assign _4695 = _4686 ? _4694 : _4689;
    assign _4696 = _4695[0:0];
    assign _4705 = _4696 ? _4704 : _4699;
    assign _4706 = _4705[0:0];
    assign _4715 = _4706 ? _4714 : _4709;
    assign _4716 = _4715[0:0];
    assign _4725 = _4716 ? _4724 : _4719;
    assign _4726 = _4725[0:0];
    assign _4735 = _4726 ? _4734 : _4729;
    assign _4649 = 8'b00000111;
    assign _4646 = _4641[6:0];
    assign _4648 = { _4646,
                     _1259 };
    assign _4650 = _4648 ^ _4649;
    assign _4643 = _4641[6:0];
    assign _4645 = { _4643,
                     _1259 };
    assign _4636 = _4631[6:0];
    assign _4638 = { _4636,
                     _1259 };
    assign _4640 = _4638 ^ _4649;
    assign _4633 = _4631[6:0];
    assign _4635 = { _4633,
                     _1259 };
    assign _4626 = _4621[6:0];
    assign _4628 = { _4626,
                     _1259 };
    assign _4630 = _4628 ^ _4649;
    assign _4623 = _4621[6:0];
    assign _4625 = { _4623,
                     _1259 };
    assign _4616 = _4611[6:0];
    assign _4618 = { _4616,
                     _1259 };
    assign _4620 = _4618 ^ _4649;
    assign _4613 = _4611[6:0];
    assign _4615 = { _4613,
                     _1259 };
    assign _4606 = _4601[6:0];
    assign _4608 = { _4606,
                     _1259 };
    assign _4610 = _4608 ^ _4649;
    assign _4603 = _4601[6:0];
    assign _4605 = { _4603,
                     _1259 };
    assign _4596 = _4591[6:0];
    assign _4598 = { _4596,
                     _1259 };
    assign _4600 = _4598 ^ _4649;
    assign _4593 = _4591[6:0];
    assign _4595 = { _4593,
                     _1259 };
    assign _4586 = _4581[6:0];
    assign _4588 = { _4586,
                     _1259 };
    assign _4590 = _4588 ^ _4649;
    assign _4583 = _4581[6:0];
    assign _4585 = { _4583,
                     _1259 };
    assign _4576 = _4571[6:0];
    assign _4578 = { _4576,
                     _1259 };
    assign _4580 = _4578 ^ _4649;
    assign _4573 = _4571[6:0];
    assign _4575 = { _4573,
                     _1259 };
    always @(posedge _368) begin
        if (_366)
            _4569 <= _1480;
        else
            _4569 <= _4566;
    end
    assign _4289 = _803[2:2];
    assign _4570 = _4289 ? _4569 : f_eng_d;
    assign _4288 = _4286[7:0];
    assign _4571 = _4288 ^ _4570;
    assign _4572 = _4571[7:7];
    assign _4581 = _4572 ? _4580 : _4575;
    assign _4582 = _4581[7:7];
    assign _4591 = _4582 ? _4590 : _4585;
    assign _4592 = _4591[7:7];
    assign _4601 = _4592 ? _4600 : _4595;
    assign _4602 = _4601[7:7];
    assign _4611 = _4602 ? _4610 : _4605;
    assign _4612 = _4611[7:7];
    assign _4621 = _4612 ? _4620 : _4615;
    assign _4622 = _4621[7:7];
    assign _4631 = _4622 ? _4630 : _4625;
    assign _4632 = _4631[7:7];
    assign _4641 = _4632 ? _4640 : _4635;
    assign _4642 = _4641[7:7];
    assign _4651 = _4642 ? _4650 : _4645;
    assign _4652 = { _1480,
                     _4651 };
    assign _4282 = _4268 == _1472;
    assign _4285 = _4282 ? _1256 : _1371;
    assign _4743 = _4268 == _2720;
    assign _4745 = _4743 ? _1371 : _4285;
    assign _4741 = _4277 ? _4740 : _3615;
    assign _4746 = _4271 ? _4745 : _4741;
    assign _130 = _4746;
    always @(posedge _368) begin
        if (_366)
            _3615 <= _1371;
        else
            _3615 <= _130;
    end
    assign _4762 = _4277 ? _1259 : _4280;
    assign _4758 = f_w_rx_pin[2:2];
    assign _4756 = f_w_rx_op == _2720;
    assign _4757 = _1388 & _4756;
    assign _4759 = _4757 & _4758;
    assign _4754 = _4753 | _187;
    assign _4760 = _4754 | _4759;
    assign _4764 = _4760 ? _3843 : _4762;
    assign _4766 = _4271 ? _1259 : _4764;
    assign _131 = _4766;
    always @(posedge _368) begin
        if (_366)
            _4280 <= _1259;
        else
            _4280 <= _131;
    end
    assign _4286 = _4280 ? _4285 : _3615;
    always @* begin
        case (_4268)
        0:
            _4740 <= _4286;
        1:
            _4740 <= _4652;
        2:
            _4740 <= _4735;
        default:
            _4740 <= _4739;
        endcase
    end
    assign _4770 = _4740 == _1371;
    assign _4768 = _4268 == _1530;
    assign _4773 = _4768 ? _4772 : _4770;
    assign _4273 = f_act_en & _3804;
    always @(posedge _368) begin
        if (_366)
            _4276 <= _1259;
        else
            _4276 <= _4273;
    end
    assign _4272 = _803[2:2];
    assign _4277 = _4272 ? _4276 : f_eng_push;
    assign _4774 = _4277 ? _4773 : _813;
    assign _4268 = _803[1:0];
    assign _4270 = _4268 == _2720;
    assign _4271 = _2515 | _4270;
    assign _4776 = _4271 ? _1259 : _4774;
    assign _132 = _4776;
    always @(posedge _368) begin
        if (_366)
            _813 <= _1259;
        else
            _813 <= _132;
    end
    assign _4791 = _4783 ^ _4790;
    assign _4799 = _4791 & _4798;
    assign _4801 = _4799 == _1371;
    assign _4778 = ~ _4777;
    assign _4802 = _4778 & _4801;
    assign _4804 = _4802 ? _3843 : _810;
    assign _4805 = _1804 ? _4804 : _810;
    assign _4806 = _3976 ? _810 : _4805;
    assign _4807 = _1790 ? _4806 : _810;
    assign _4809 = _3928 ? _1259 : _4807;
    assign _4811 = _3672 ? _1259 : _4809;
    assign _133 = _4811;
    always @(posedge _368) begin
        if (_366)
            _810 <= _1259;
        else
            _810 <= _133;
    end
    assign _4815 = _1458[2:0];
    assign _4812 = _1528[3:0];
    assign _4814 = _4812 == _2322;
    assign _4816 = _4814 ? _4815 : _803;
    assign _4817 = _3854 ? _4816 : _803;
    assign _134 = _4817;
    always @(posedge _368) begin
        if (_366)
            _803 <= _1267;
        else
            _803 <= _134;
    end
    assign _804 = _803[1:0];
    assign _806 = _804 == _2720;
    assign _807 = ~ _806;
    assign _814 = _807 ? _813 : _810;
    assign _4825 = _303[1:1];
    assign _4826 = ~ _4825;
    assign _4821 = _1528[4:0];
    assign _4823 = _4821 == _2983;
    assign _4818 = _1528[5:5];
    assign _4820 = _4818 == _3843;
    assign _4824 = _4820 & _4823;
    assign _4827 = _4824 & _4826;
    assign _4828 = _4827 ? _1458 : _4797;
    assign _4829 = _4086 ? _4828 : _4797;
    assign _135 = _4829;
    always @(posedge _368) begin
        if (_366)
            _4797 <= _1480;
        else
            _4797 <= _135;
    end
    assign _4837 = _303[1:1];
    assign _4838 = ~ _4837;
    assign _4833 = _1528[4:0];
    assign _4835 = _4833 == _2989;
    assign _4830 = _1528[5:5];
    assign _4832 = _4830 == _3843;
    assign _4836 = _4832 & _4835;
    assign _4839 = _4836 & _4838;
    assign _4840 = _4839 ? _1458 : _4794;
    assign _4841 = _4086 ? _4840 : _4794;
    assign _136 = _4841;
    always @(posedge _368) begin
        if (_366)
            _4794 <= _1480;
        else
            _4794 <= _136;
    end
    assign _4798 = { _4794,
                     _4797 };
    assign _4849 = _303[1:1];
    assign _4850 = ~ _4849;
    assign _4845 = _1528[4:0];
    assign _4847 = _4845 == _2971;
    assign _4842 = _1528[5:5];
    assign _4844 = _4842 == _3843;
    assign _4848 = _4844 & _4847;
    assign _4851 = _4848 & _4850;
    assign _4852 = _4851 ? _1458 : _4789;
    assign _4853 = _4086 ? _4852 : _4789;
    assign _137 = _4853;
    always @(posedge _368) begin
        if (_366)
            _4789 <= _1480;
        else
            _4789 <= _137;
    end
    assign _4861 = _303[1:1];
    assign _4862 = ~ _4861;
    assign _4857 = _1528[4:0];
    assign _4859 = _4857 == _2977;
    assign _4854 = _1528[5:5];
    assign _4856 = _4854 == _3843;
    assign _4860 = _4856 & _4859;
    assign _4863 = _4860 & _4862;
    assign _4864 = _4863 ? _1458 : _4786;
    assign _4865 = _4086 ? _4864 : _4786;
    assign _138 = _4865;
    always @(posedge _368) begin
        if (_366)
            _4786 <= _1480;
        else
            _4786 <= _138;
    end
    assign _4790 = { _4786,
                     _4789 };
    assign _4904 = g_crc_0[31:16];
    assign _4905 = _4904 ^ _4790;
    assign _4906 = _4905 & _4798;
    assign _4908 = _4906 == _1371;
    assign _4879 = _3967 == _4878;
    assign _4880 = ~ _4879;
    assign _4882 = _4872 ? _4881 : g_crc_bad;
    assign _4883 = _1804 ? _4882 : g_crc_bad;
    assign _4884 = _3976 ? g_crc_bad : _4883;
    assign _4885 = _1790 ? _4884 : g_crc_bad;
    assign _4887 = _3928 ? _1259 : _4885;
    assign _139 = _4887;
    always @(posedge _368) begin
        if (_366)
            g_crc_bad <= _1259;
        else
            g_crc_bad <= _139;
    end
    assign _4881 = g_crc_bad | _4880;
    assign _4898 = ~ _4881;
    assign _4896 = 6'b000001;
    assign _4897 = g_left_0 == _4896;
    assign _4899 = _4897 ? _4898 : _800;
    assign _4900 = _4872 ? _4899 : _800;
    assign _4901 = _1804 ? _4900 : _800;
    assign _4902 = _3976 ? _800 : _4901;
    assign _4903 = _1790 ? _4902 : _800;
    assign _4891 = ~ _3672;
    assign _4889 = ~ _3928;
    assign _4888 = g_rx_push & _4777;
    assign _4890 = _4888 & _4889;
    assign _4892 = _4890 & _4891;
    assign _140 = _4892;
    always @(posedge _368) begin
        if (_366)
            g_resid_chk <= _1259;
        else
            g_resid_chk <= _140;
    end
    assign _4909 = g_resid_chk ? _4908 : _4903;
    assign _4911 = _3928 ? _1259 : _4909;
    assign _4913 = _3672 ? _1259 : _4911;
    assign _141 = _4913;
    always @(posedge _368) begin
        if (_366)
            _800 <= _1259;
        else
            _800 <= _141;
    end
    assign _4917 = _3919 ? _3843 : _4915;
    assign _4915 = _3885 ? _3843 : _792;
    assign _4918 = _2161 ? _4917 : _4915;
    assign _4920 = _3871 ? _1259 : _4918;
    assign _4922 = _3630 ? _1259 : _4920;
    assign _142 = _4922;
    always @(posedge _368) begin
        if (_366)
            _792 <= _1259;
        else
            _792 <= _142;
    end
    assign _4937 = _4929 ^ _4936;
    assign _4945 = _4937 & _4944;
    assign _4947 = _4945 == _1371;
    assign _4924 = ~ _4923;
    assign _4948 = _4924 & _4947;
    assign _4950 = _4948 ? _3843 : _789;
    assign _4951 = _2175 ? _4950 : _789;
    assign _4952 = _3919 ? _789 : _4951;
    assign _4953 = _2161 ? _4952 : _789;
    assign _4955 = _3871 ? _1259 : _4953;
    assign _4957 = _3630 ? _1259 : _4955;
    assign _143 = _4957;
    always @(posedge _368) begin
        if (_366)
            _789 <= _1259;
        else
            _789 <= _143;
    end
    assign _4965 = _303[0:0];
    assign _4966 = ~ _4965;
    assign _4961 = _1528[4:0];
    assign _4963 = _4961 == _2983;
    assign _4958 = _1528[5:5];
    assign _4960 = _4958 == _1259;
    assign _4964 = _4960 & _4963;
    assign _4967 = _4964 & _4966;
    assign _4968 = _4967 ? _1458 : _4943;
    assign _4969 = _4086 ? _4968 : _4943;
    assign _144 = _4969;
    always @(posedge _368) begin
        if (_366)
            _4943 <= _1480;
        else
            _4943 <= _144;
    end
    assign _4977 = _303[0:0];
    assign _4978 = ~ _4977;
    assign _4973 = _1528[4:0];
    assign _4975 = _4973 == _2989;
    assign _4970 = _1528[5:5];
    assign _4972 = _4970 == _1259;
    assign _4976 = _4972 & _4975;
    assign _4979 = _4976 & _4978;
    assign _4980 = _4979 ? _1458 : _4940;
    assign _4981 = _4086 ? _4980 : _4940;
    assign _145 = _4981;
    always @(posedge _368) begin
        if (_366)
            _4940 <= _1480;
        else
            _4940 <= _145;
    end
    assign _4944 = { _4940,
                     _4943 };
    assign _4989 = _303[0:0];
    assign _4990 = ~ _4989;
    assign _4985 = _1528[4:0];
    assign _4987 = _4985 == _2971;
    assign _4982 = _1528[5:5];
    assign _4984 = _4982 == _1259;
    assign _4988 = _4984 & _4987;
    assign _4991 = _4988 & _4990;
    assign _4992 = _4991 ? _1458 : _4935;
    assign _4993 = _4086 ? _4992 : _4935;
    assign _146 = _4993;
    always @(posedge _368) begin
        if (_366)
            _4935 <= _1480;
        else
            _4935 <= _146;
    end
    assign _5001 = _303[0:0];
    assign _5002 = ~ _5001;
    assign _4997 = _1528[4:0];
    assign _4999 = _4997 == _2977;
    assign _4994 = _1528[5:5];
    assign _4996 = _4994 == _1259;
    assign _5000 = _4996 & _4999;
    assign _5003 = _5000 & _5002;
    assign _5004 = _5003 ? _1458 : _4932;
    assign _5005 = _4086 ? _5004 : _4932;
    assign _147 = _5005;
    always @(posedge _368) begin
        if (_366)
            _4932 <= _1480;
        else
            _4932 <= _147;
    end
    assign _4936 = { _4932,
                     _4935 };
    assign _5044 = g_crc[31:16];
    assign _5045 = _5044 ^ _4936;
    assign _5046 = _5045 & _4944;
    assign _5048 = _5046 == _1371;
    assign _5019 = _3910 == _5018;
    assign _5020 = ~ _5019;
    assign _5022 = _5012 ? _5021 : g_crc_bad_0;
    assign _5023 = _2175 ? _5022 : g_crc_bad_0;
    assign _5024 = _3919 ? g_crc_bad_0 : _5023;
    assign _5025 = _2161 ? _5024 : g_crc_bad_0;
    assign _5027 = _3871 ? _1259 : _5025;
    assign _148 = _5027;
    always @(posedge _368) begin
        if (_366)
            g_crc_bad_0 <= _1259;
        else
            g_crc_bad_0 <= _148;
    end
    assign _5021 = g_crc_bad_0 | _5020;
    assign _5038 = ~ _5021;
    assign _5037 = g_left == _4896;
    assign _5039 = _5037 ? _5038 : _786;
    assign _5040 = _5012 ? _5039 : _786;
    assign _5041 = _2175 ? _5040 : _786;
    assign _5042 = _3919 ? _786 : _5041;
    assign _5043 = _2161 ? _5042 : _786;
    assign _5031 = ~ _3630;
    assign _5029 = ~ _3871;
    assign _5028 = g_rx_push_0 & _4923;
    assign _5030 = _5028 & _5029;
    assign _5032 = _5030 & _5031;
    assign _149 = _5032;
    always @(posedge _368) begin
        if (_366)
            g_resid_chk_0 <= _1259;
        else
            g_resid_chk_0 <= _149;
    end
    assign _5049 = g_resid_chk_0 ? _5048 : _5043;
    assign _5051 = _3871 ? _1259 : _5049;
    assign _5053 = _3630 ? _1259 : _5051;
    assign _150 = _5053;
    always @(posedge _368) begin
        if (_366)
            _786 <= _1259;
        else
            _786 <= _150;
    end
    assign _5055 = _3767 == _2373;
    assign _5056 = _5055 ? _1458 : _776;
    assign _5057 = _3765 ? _5056 : _776;
    assign _151 = _5057;
    always @(posedge _368) begin
        if (_366)
            _776 <= _1480;
        else
            _776 <= _151;
    end
    assign _777 = _776[6:0];
    assign _773 = f_rx_sr[7:1];
    assign _778 = _773 == _777;
    assign _771 = f_rx_sr[7:7];
    assign _769 = f_rx_sr[6:6];
    assign _767 = f_rx_sr[5:5];
    assign _765 = f_rx_sr[4:4];
    assign _763 = f_rx_sr[3:3];
    assign _761 = f_rx_sr[2:2];
    assign _759 = f_rx_sr[1:1];
    assign _758 = f_rx_sr[0:0];
    assign _760 = _758 ^ _759;
    assign _762 = _760 ^ _761;
    assign _764 = _762 ^ _763;
    assign _766 = _764 ^ _765;
    assign _768 = _766 ^ _767;
    assign _770 = _768 ^ _769;
    assign f_flag6 = _770 ^ _771;
    assign _756 = 6'b100000;
    assign _5096 = f_rx_used + _4896;
    assign _5094 = f_rx_used - _4896;
    assign _5097 = _2850 ? _5096 : _5094;
    assign _5090 = f_rx_rc - _4896;
    assign _5091 = _2869 ? _5090 : f_rx_rc;
    assign _5086 = ~ _187;
    assign _5079 = ~ f_eng_push;
    assign _5080 = _4753 & _5079;
    assign _5068 = _4753 & f_eng_push;
    assign _5067 = _5066 | _4753;
    assign _5069 = _3727 ? _5068 : _5067;
    assign _5062 = ~ _3727;
    assign _5063 = _5062 & _4753;
    assign _5070 = f_eng_wait ? _5069 : _5063;
    assign _5059 = ~ f_eng_push;
    assign _5058 = ~ f_eng_wait;
    assign _5060 = _5058 & _5059;
    assign _5061 = _187 | _5060;
    assign _5072 = _5061 ? _1259 : _5070;
    assign _152 = _5072;
    always @(posedge _368) begin
        if (_366)
            _5066 <= _1259;
        else
            _5066 <= _152;
    end
    assign _5081 = _5066 | _5080;
    assign _5078 = f_eng_wait & _3727;
    assign _5082 = _5078 & _5081;
    assign _5075 = ~ f_eng_push;
    assign _5076 = _5075 | _3727;
    assign _4749 = f_w_rx_pin[1:1];
    assign _4747 = ~ f_entry_now;
    assign _4748 = _3705 & _4747;
    assign _4750 = _4748 & _4749;
    always @(posedge _368) begin
        if (_366)
            _4753 <= _1259;
        else
            _4753 <= _4750;
    end
    assign _5073 = ~ f_eng_wait;
    assign _5074 = _5073 & _4753;
    assign _5077 = _5074 & _5076;
    assign _5083 = _5077 | _5082;
    assign _153 = _5083;
    assign _5087 = _153 & _5086;
    assign _5085 = ~ _5084;
    assign _5088 = _5085 | _5087;
    assign _5099 = _5088 ? _5098 : _5091;
    always @(posedge _368) begin
        if (_366)
            _5102 <= _2792;
        else
            _5102 <= _5099;
    end
    assign f_rx_rc = _5102;
    assign _2867 = f_rx_rc == _2792;
    assign _2868 = ~ _2867;
    assign _5104 = _1442 == _3592;
    assign _4160 = _1429 & _1434;
    assign _4161 = _4160 & _1439;
    assign _5105 = _4161 & _5104;
    assign _5108 = _5105 ? _3843 : _1259;
    assign _155 = _5108;
    always @(posedge _368) begin
        if (_366)
            _2865 <= _1259;
        else
            _2865 <= _155;
    end
    assign _2869 = _2865 & _2868;
    assign _2849 = ~ _187;
    assign _2847 = ~ _757;
    assign _5115 = ~ _5114;
    assign _5111 = f_eng_wait | f_eng_push;
    assign _5109 = _3658 | _3661;
    assign _5110 = _3622 | _5109;
    assign _5112 = _5110 | _5111;
    assign _5116 = _5112 & _5115;
    assign f_rx_push = _5116;
    assign _2848 = f_rx_push & _2847;
    assign _2850 = _2848 & _2849;
    assign _5092 = _2850 ^ _2869;
    assign _5098 = _5092 ? _5097 : f_rx_used;
    assign _5117 = _187 ? _5091 : _5098;
    always @(posedge _368) begin
        if (_366)
            _5120 <= _2792;
        else
            _5120 <= _5117;
    end
    assign f_rx_used = _5120;
    assign _757 = f_rx_used == _756;
    assign _753 = f_rx_sr[0:0];
    assign _5140 = f_tx_sr[7:1];
    assign _5141 = { vdd,
                     _5140 };
    assign _5136 = f_tx_sr[7:4];
    assign _5137 = { _2322,
                     _5136 };
    assign _5133 = f_tx_sr[7:2];
    assign _5134 = { _1530,
                     _5133 };
    assign _5130 = f_tx_sr[7:1];
    assign _5131 = { vdd,
                     _5130 };
    assign _2577 = f_w_rx_pin[1:0];
    assign _2570 = f_w_rx_op == _2720;
    assign _2578 = _2570 ? _2577 : _2720;
    always @* begin
        case (_2578)
        0:
            _5139 <= _5131;
        1:
            _5139 <= _5134;
        2:
            _5139 <= _5137;
        default:
            _5139 <= _1478;
        endcase
    end
    assign _5142 = f_entry_now ? _5141 : _5139;
    assign _5128 = _4566[7:7];
    assign _5127 = _4566[6:6];
    assign _5126 = _4566[5:5];
    assign _5125 = _4566[4:4];
    assign _5124 = _4566[3:3];
    assign _5123 = _4566[2:2];
    assign _5122 = _4566[1:1];
    assign _5121 = _4566[0:0];
    assign _5129 = { _5121,
                     _5122,
                     _5123,
                     _5124,
                     _5125,
                     _5126,
                     _5127,
                     _5128 };
    assign _4566 = f_tx_empty ? _1478 : _4564;
    always @* begin
        case (f_a_tx_op)
        0:
            _5143 <= f_tx_sr;
        1:
            _5143 <= _4566;
        2:
            _5143 <= _5129;
        default:
            _5143 <= _5142;
        endcase
    end
    assign _5144 = f_act_en ? _5143 : f_tx_sr;
    assign _158 = _5144;
    always @(posedge _368) begin
        if (_366)
            f_tx_sr <= _1480;
        else
            f_tx_sr <= _158;
    end
    assign _749 = f_tx_sr[0:0];
    assign _5146 = 8'b00001000;
    assign _5149 = _3767 == _2322;
    assign _5150 = _5149 ? _1458 : _5147;
    assign _5151 = _3765 ? _5150 : _5147;
    assign _159 = _5151;
    always @(posedge _368) begin
        if (_366)
            _5147 <= _5146;
        else
            _5147 <= _159;
    end
    assign _5170 = _743 + _2579;
    assign _5156 = _3767 == _2328;
    assign _5157 = _5156 ? _1458 : _5154;
    assign _5158 = _3765 ? _5157 : _5154;
    assign _160 = _5158;
    always @(posedge _368) begin
        if (_366)
            _5154 <= _4649;
        else
            _5154 <= _160;
    end
    assign _5168 = _1391[7:7];
    assign _5171 = _5168 ? _5170 : _5154;
    assign _5167 = _743 - _2579;
    assign _5164 = _487[30:29];
    assign _5162 = _894[99:98];
    assign _5161 = _888[99:98];
    assign _5160 = _882[99:98];
    assign _5159 = _391[99:98];
    always @* begin
        case (f_winner)
        0:
            _5163 <= _5159;
        1:
            _5163 <= _5160;
        2:
            _5163 <= _5161;
        default:
            _5163 <= _5162;
        endcase
    end
    assign _5165 = f_entry_now ? _5164 : _5163;
    always @* begin
        case (_5165)
        0:
            _5172 <= _743;
        1:
            _5172 <= _5167;
        2:
            _5172 <= _5171;
        default:
            _5172 <= _5147;
        endcase
    end
    assign _5173 = f_act_en ? _5172 : _743;
    assign _161 = _5173;
    always @(posedge _368) begin
        if (_366)
            _743 <= _1480;
        else
            _743 <= _161;
    end
    assign _745 = _743 == _1480;
    assign f_tx_head_mark = _4563[8:8];
    assign _7025 = _309 + _4896;
    assign _7023 = _309 - _4896;
    assign _7026 = _4369 ? _7025 : _7023;
    assign _3625 = _309 == _756;
    assign _4368 = ~ _3625;
    assign _4365 = ~ _3623;
    assign _5179 = _5176 ? _3843 : _1259;
    assign _162 = _5179;
    always @(posedge _368) begin
        if (_366)
            _4050 <= _1259;
        else
            _4050 <= _162;
    end
    assign _4366 = _4050 & _4365;
    assign _3620 = _2226 & _1967;
    assign _3621 = ~ _3620;
    assign _2263 = ~ g_rx_push_0;
    assign _2257 = g_bitpos + _3568;
    assign _2252 = ~ _2174;
    assign g_tx_bit = _2242 & _2250;
    assign _2253 = g_tx_bit & _2252;
    assign _2254 = _2253 & g_data_left;
    assign _2255 = _2210 | _2254;
    assign _2258 = _2255 ? _2257 : g_bitpos;
    assign _2260 = _2258 == _1267;
    assign _2261 = ~ _2260;
    assign _2222 = _2221 & _1967;
    assign _2262 = _2222 & _2261;
    assign _2264 = _2262 & _2263;
    always @(posedge _368) begin
        if (_366)
            _2267 <= _1259;
        else
            _2267 <= _2264;
    end
    assign _2215 = g_bitpos == _3604;
    assign _2202 = g_cnt[5:0];
    assign _2207 = _2202 < _2206;
    assign _2208 = ~ _2207;
    assign _2198 = g_cnt[15:6];
    assign _2200 = _2198 == _1271;
    assign _2201 = ~ _2200;
    assign _2209 = _2201 | _2208;
    assign _7008 = ~ _1969;
    assign _7009 = _1967 & _7008;
    assign _7010 = _7009 | _2228;
    assign _7013 = _7010 ? _1471 : _1472;
    assign _7001 = ~ _2250;
    assign _7002 = _2242 & _7001;
    assign _7003 = _783 | _7002;
    assign _7004 = _7003 | _6993;
    assign _7006 = _7004 ? _1472 : _7000;
    assign _6987 = g_run + _3568;
    assign _6984 = g_run + _3568;
    assign _6980 = vdd == g_last;
    assign _6978 = g_run == _1267;
    assign _6979 = ~ _6978;
    assign _6981 = _6979 & _6980;
    assign _6985 = _6981 ? _6984 : _3568;
    assign _6976 = _2165 == _1472;
    assign _6988 = _6976 ? _6987 : _6985;
    assign _6989 = _6988 == _2172;
    assign _6970 = g_run + _3568;
    assign _6966 = gnd == g_last;
    assign _6964 = g_run == _1267;
    assign _6965 = ~ _6964;
    assign _6967 = _6965 & _6966;
    assign _6971 = _6967 ? _6970 : _3568;
    assign _6962 = _2165 == _1472;
    assign _6973 = _6962 ? _1267 : _6971;
    assign _6974 = _6973 == _2172;
    assign _6990 = _3910 ? _6989 : _6974;
    assign _6991 = _2168 & _6990;
    assign _6992 = ~ _6991;
    assign _6958 = g_left == _4896;
    assign _6956 = g_left == _2792;
    assign _6959 = _5012 ? _6958 : _6956;
    assign _6951 = g_cnt + _7181;
    assign _6952 = _6951 == _2195;
    assign _6949 = g_cnt == _2195;
    assign _6953 = _2197 ? _6952 : _6949;
    assign _6947 = ~ _3919;
    assign _6948 = _2161 & _6947;
    assign _6954 = _6948 & _6953;
    assign _6960 = _6954 & _6959;
    assign _6993 = _6960 & _6992;
    assign _6995 = _6993 ? _1530 : _6946;
    assign _6997 = _3919 ? _2720 : _6995;
    assign _6943 = _2250 ? _6941 : _1530;
    assign _6937 = _1994 & _1992;
    assign _6939 = _6937 ? _1472 : g_mode_0;
    assign _6941 = _2230 ? _1472 : _6939;
    assign _6944 = _2242 ? _6943 : _6941;
    assign _5211 = _2250 ? _5210 : _5182;
    assign _5212 = _2242 ? _5211 : _5182;
    assign _163 = _5212;
    always @(posedge _368) begin
        if (_366)
            _5182 <= _1259;
        else
            _5182 <= _163;
    end
    assign _5224 = ~ _5210;
    assign _5222 = ~ f_lane0_out;
    assign _5223 = _5210 ? f_lane0_out : _5222;
    always @* begin
        case (_1995)
        0:
            _5225 <= _5210;
        1:
            _5225 <= _5223;
        2:
            _5225 <= _5224;
        default:
            _5225 <= _5210;
        endcase
    end
    assign _5226 = _2250 ? _5225 : _3843;
    assign _5227 = _2242 ? _5226 : f_lane0_out;
    assign _5219 = ~ _2241;
    assign _5216 = _1995 == _1472;
    assign _5213 = ~ _1967;
    assign _5214 = _1963 & _5213;
    assign _5217 = _5214 & _5216;
    assign _5218 = _5217 & _2160;
    assign _5220 = _5218 & _5219;
    assign _5228 = _5220 ? _5182 : _5227;
    assign _5230 = _3885 ? _3843 : _5228;
    assign _5232 = _2221 ? _3843 : _5230;
    assign _5234 = _3871 ? _3843 : _5232;
    assign _5236 = _3630 ? _3843 : _5234;
    assign _164 = _5236;
    always @(posedge _368) begin
        if (_366)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _164;
    end
    assign _3883 = _1985 == f_lane0_out;
    assign _3884 = ~ _3883;
    assign _2136 = _2130 == _1371;
    assign _2133 = _2051 == _2130;
    assign _2124 = _2012[15:2];
    assign _2125 = { _2720,
                     _2124 };
    assign _2121 = _2012[15:1];
    assign _2122 = { _1259,
                     _2121 };
    assign _2126 = _2122 + _2125;
    assign _2118 = _2012[15:1];
    assign _2119 = { _1259,
                     _2118 };
    assign _2116 = _1967 & _1997;
    assign _2127 = _2116 ? _2126 : _2119;
    always @(posedge _368) begin
        if (_366)
            _2130 <= _1371;
        else
            _2130 <= _2127;
    end
    assign _2131 = g_ph == _2130;
    assign _2115 = ~ _2114;
    assign _2132 = _2115 & _2131;
    assign _2134 = _2108 ? _2133 : _2132;
    assign _2137 = _2000 ? _2136 : _2134;
    assign _2160 = _1969 ? _2159 : _2137;
    assign _3879 = _1995 == _1472;
    assign _3880 = ~ _3879;
    assign _3876 = ~ _1969;
    assign _3874 = _1966[6:6];
    assign _6911 = ~ _1595;
    assign _6912 = _1593 & _6911;
    assign _6913 = _6912 | _1857;
    assign _6916 = _6913 ? _1471 : _1472;
    assign _6904 = ~ _1879;
    assign _6905 = _1871 & _6904;
    assign _6906 = _797 | _6905;
    assign _6907 = _6906 | _6896;
    assign _6909 = _6907 ? _1472 : _6903;
    assign _6890 = g_run_0 + _3568;
    assign _6887 = g_run_0 + _3568;
    assign _6883 = vdd == g_last_0;
    assign _6881 = g_run_0 == _1267;
    assign _6882 = ~ _6881;
    assign _6884 = _6882 & _6883;
    assign _6888 = _6884 ? _6887 : _3568;
    assign _6879 = _1794 == _1472;
    assign _6891 = _6879 ? _6890 : _6888;
    assign _6892 = _6891 == _1801;
    assign _6873 = g_run_0 + _3568;
    assign _6869 = gnd == g_last_0;
    assign _6867 = g_run_0 == _1267;
    assign _6868 = ~ _6867;
    assign _6870 = _6868 & _6869;
    assign _6874 = _6870 ? _6873 : _3568;
    assign _6865 = _1794 == _1472;
    assign _6876 = _6865 ? _1267 : _6874;
    assign _6877 = _6876 == _1801;
    assign _6893 = _3967 ? _6892 : _6877;
    assign _6894 = _1797 & _6893;
    assign _6895 = ~ _6894;
    assign _6861 = g_left_0 == _4896;
    assign _6859 = g_left_0 == _2792;
    assign _6862 = _4872 ? _6861 : _6859;
    assign _6854 = g_cnt_0 + _7181;
    assign _6855 = _6854 == _1824;
    assign _6852 = g_cnt_0 == _1824;
    assign _6856 = _1826 ? _6855 : _6852;
    assign _6850 = ~ _3976;
    assign _6851 = _1790 & _6850;
    assign _6857 = _6851 & _6856;
    assign _6863 = _6857 & _6862;
    assign _6896 = _6863 & _6895;
    assign _6898 = _6896 ? _1530 : _6849;
    assign _6900 = _3976 ? _2720 : _6898;
    assign _6846 = _1879 ? _6844 : _1530;
    assign _6840 = _1620 & _1618;
    assign _6842 = _6840 ? _1472 : g_mode;
    assign _6844 = _1859 ? _1472 : _6842;
    assign _6847 = _1871 ? _6846 : _6844;
    assign _5268 = _1879 ? _5267 : _5239;
    assign _5269 = _1871 ? _5268 : _5239;
    assign _165 = _5269;
    always @(posedge _368) begin
        if (_366)
            _5239 <= _1259;
        else
            _5239 <= _165;
    end
    assign _5281 = ~ _5267;
    assign _5279 = ~ f_lane1_out;
    assign _5280 = _5267 ? f_lane1_out : _5279;
    always @* begin
        case (_1621)
        0:
            _5282 <= _5267;
        1:
            _5282 <= _5280;
        2:
            _5282 <= _5281;
        default:
            _5282 <= _5267;
        endcase
    end
    assign _5283 = _1879 ? _5282 : _3843;
    assign _5284 = _1871 ? _5283 : f_lane1_out;
    assign _5276 = ~ _1870;
    assign _5273 = _1621 == _1472;
    assign _5270 = ~ _1593;
    assign _5271 = _1589 & _5270;
    assign _5274 = _5271 & _5273;
    assign _5275 = _5274 & _1789;
    assign _5277 = _5275 & _5276;
    assign _5285 = _5277 ? _5239 : _5284;
    assign _5287 = _3942 ? _3843 : _5285;
    assign _5289 = _1850 ? _3843 : _5287;
    assign _5291 = _3928 ? _3843 : _5289;
    assign _5293 = _3672 ? _3843 : _5291;
    assign _166 = _5293;
    always @(posedge _368) begin
        if (_366)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _166;
    end
    assign _3940 = _1611 == f_lane1_out;
    assign _3941 = ~ _3940;
    assign _3936 = _1621 == _1472;
    assign _3937 = ~ _3936;
    assign _3933 = ~ _1595;
    assign _3931 = _1592[6:6];
    assign _3929 = ~ _1593;
    assign _3930 = _1589 & _3929;
    assign _3932 = _3930 & _3931;
    assign _3934 = _3932 & _3933;
    assign _3938 = _3934 & _3937;
    assign _3939 = _3938 & _1789;
    assign _3942 = _3939 & _3941;
    assign _6849 = _3942 ? _2720 : _6847;
    assign _1765 = _1759 == _1371;
    assign _1762 = _1680 == _1759;
    assign _1753 = _1638[15:2];
    assign _1754 = { _2720,
                     _1753 };
    assign _1750 = _1638[15:1];
    assign _1751 = { _1259,
                     _1750 };
    assign _1755 = _1751 + _1754;
    assign _1747 = _1638[15:1];
    assign _1748 = { _1259,
                     _1747 };
    assign _1745 = _1593 & _1623;
    assign _1756 = _1745 ? _1755 : _1748;
    always @(posedge _368) begin
        if (_366)
            _1759 <= _1371;
        else
            _1759 <= _1756;
    end
    assign _1760 = g_ph_0 == _1759;
    assign _1744 = ~ _1743;
    assign _1761 = _1744 & _1760;
    assign _1736 = ~ g_hoff_0;
    assign _1713 = _1710[17:0];
    assign _1709 = 19'b0000000000000000000;
    assign _1707 = _1644 + _1646;
    always @(posedge _368) begin
        if (_366)
            _1710 <= _1709;
        else
            _1710 <= _1707;
    end
    assign _1711 = _1710[18:18];
    assign _1712 = ~ _1711;
    assign _1714 = { _1712,
                     _1713 };
    assign _1705 = _1697[17:0];
    assign _1703 = _1697[18:18];
    assign _1704 = ~ _1703;
    assign _1706 = { _1704,
                     _1705 };
    assign _1715 = _1706 < _1714;
    assign _1700 = _1697[17:0];
    assign _1695 = ~ _1675;
    assign _1694 = ~ _1693;
    assign _1696 = _1694 & _1695;
    assign _1690 = { gnd,
                     g_ph_0 };
    assign _1683 = g_ph_0 == _1371;
    assign _1684 = { _1683,
                     _1683 };
    assign _1685 = { _1684,
                     _1684 };
    assign _1686 = { _1685,
                     _1685 };
    assign _1687 = { _1686,
                     _1686 };
    assign _1688 = { _1687,
                     _1683 };
    assign _1681 = { gnd,
                     _1680 };
    assign _1689 = _1681 | _1688;
    assign _1674 = ~ _1673;
    assign _6788 = ~ g_hoff_0;
    assign _6785 = _1620 & _1618;
    assign _6786 = _6785 & _1623;
    assign _6787 = _6786 ? _1673 : g_hoff_0;
    assign _1739 = _1723 < g_ph_0;
    assign _1740 = ~ _1739;
    assign _1680 = g_ph_0 - _7181;
    assign _6771 = g_ph_0 + _7181;
    assign _6772 = _1743 ? _6771 : g_ph_0;
    assign _6773 = _1737 ? _1680 : _6772;
    assign _6775 = _1626 ? _1371 : _6773;
    assign _6777 = _6775 + _7181;
    assign _5340 = _5336 == _1326;
    assign _5332 = { gnd,
                     _1638 };
    always @(posedge _368) begin
        if (_366)
            _5335 <= _1326;
        else
            _5335 <= _5332;
    end
    assign _5327 = 17'b00000000000000001;
    assign _5326 = { gnd,
                     _1638 };
    assign _5328 = _5326 - _5327;
    always @(posedge _368) begin
        if (_366)
            _5331 <= _1326;
        else
            _5331 <= _5328;
    end
    assign _5304 = _303[1:1];
    assign _5305 = ~ _5304;
    assign _5300 = _1528[4:0];
    assign _5302 = _5300 == _2887;
    assign _5297 = _1528[5:5];
    assign _5299 = _5297 == _3843;
    assign _5303 = _5299 & _5302;
    assign _5306 = _5303 & _5305;
    assign _5307 = _5306 ? _1458 : _5296;
    assign _5308 = _4086 ? _5307 : _5296;
    assign _167 = _5308;
    always @(posedge _368) begin
        if (_366)
            _5296 <= _1480;
        else
            _5296 <= _167;
    end
    assign _5344 = { gnd,
                     _5296 };
    assign _5346 = _5345[7:0];
    assign _5347 = _5342 ? _5346 : _5317;
    assign _5348 = _5314 ? _5347 : _5317;
    assign _5350 = _3928 ? _1480 : _5348;
    assign _168 = _5350;
    always @(posedge _368) begin
        if (_366)
            _5317 <= _1480;
        else
            _5317 <= _168;
    end
    assign _5343 = { gnd,
                     _5317 };
    assign _5345 = _5343 + _5344;
    assign _5351 = _5345[8:8];
    assign _5352 = _5342 ? _5351 : g_extra;
    assign _5353 = _5314 ? _5352 : g_extra;
    assign _5355 = _3928 ? _1259 : _5353;
    assign _169 = _5355;
    always @(posedge _368) begin
        if (_366)
            g_extra <= _1259;
        else
            g_extra <= _169;
    end
    assign _5336 = g_extra ? _5335 : _5331;
    assign _5322 = { gnd,
                     g_ph_0 };
    assign _5337 = _5322 == _5336;
    assign _5320 = ~ _1743;
    assign _5319 = ~ _1737;
    assign _5321 = _5319 & _5320;
    assign _5338 = _5321 & _5337;
    assign _5341 = _1626 ? _5340 : _5338;
    assign _5318 = ~ _1595;
    assign _5342 = _5318 & _5341;
    assign _6779 = _5342 ? _1371 : _6777;
    assign _5313 = ~ _1595;
    assign _6756 = ~ _1953;
    assign _6749 = _2450 ? _3843 : _2445;
    assign _3832 = ~ _3831;
    assign _3825 = g_bitpos_0 == _1267;
    assign _1801 = _1793[4:2];
    assign _6726 = g_run_0 + _3568;
    assign _6727 = _3967 ? _6726 : _1267;
    assign _6722 = g_run_0 + _3568;
    assign _6718 = _3967 == g_last_0;
    assign _6716 = g_run_0 == _1267;
    assign _6717 = ~ _6716;
    assign _6719 = _6717 & _6718;
    assign _6723 = _6719 ? _6722 : _3568;
    assign _6714 = _1794 == _1472;
    assign _6728 = _6714 ? _6727 : _6723;
    assign _6729 = _3976 ? _6712 : _6728;
    assign _6708 = g_run_0 + _3568;
    assign _6709 = _5267 ? _6708 : _1267;
    assign _6704 = g_run_0 + _3568;
    assign _6700 = _5267 == g_last_0;
    assign _6698 = g_run_0 == _1267;
    assign _6699 = ~ _6698;
    assign _6701 = _6699 & _6700;
    assign _6705 = _6701 ? _6704 : _3568;
    assign _6696 = _1794 == _1472;
    assign _6710 = _6696 ? _6709 : _6705;
    assign _5375 = _5374 ? _5372 : g_lim;
    assign _5376 = g_len_cap ? _5375 : g_lim;
    assign _170 = _5376;
    always @(posedge _368) begin
        if (_366)
            g_lim <= _1480;
        else
            g_lim <= _170;
    end
    assign _1823 = { _1480,
                     g_lim };
    assign _5384 = _303[1:1];
    assign _5385 = ~ _5384;
    assign _5380 = _1528[4:0];
    assign _5382 = _5380 == _2995;
    assign _5377 = _1528[5:5];
    assign _5379 = _5377 == _3843;
    assign _5383 = _5379 & _5382;
    assign _5386 = _5383 & _5385;
    assign _5387 = _5386 ? _1458 : _1817;
    assign _5388 = _4086 ? _5387 : _1817;
    assign _171 = _5388;
    always @(posedge _368) begin
        if (_366)
            _1817 <= _1480;
        else
            _1817 <= _171;
    end
    assign _5396 = _303[1:1];
    assign _5397 = ~ _5396;
    assign _5392 = _1528[4:0];
    assign _5394 = _5392 == _3001;
    assign _5389 = _1528[5:5];
    assign _5391 = _5389 == _3843;
    assign _5395 = _5391 & _5394;
    assign _5398 = _5395 & _5397;
    assign _5399 = _5398 ? _1458 : _1814;
    assign _5400 = _4086 ? _5399 : _1814;
    assign _172 = _5400;
    always @(posedge _368) begin
        if (_366)
            _1814 <= _1480;
        else
            _1814 <= _172;
    end
    assign _1818 = { _1814,
                     _1817 };
    assign _4782 = g_sr[14:0];
    assign _4783 = { _4782,
                     _3967 };
    assign _5401 = _1804 ? _4783 : g_sr;
    assign _5402 = _3976 ? g_sr : _5401;
    assign _5403 = _1790 ? _5402 : g_sr;
    assign _5405 = _3928 ? _1371 : _5403;
    assign _173 = _5405;
    always @(posedge _368) begin
        if (_366)
            g_sr <= _1371;
        else
            g_sr <= _173;
    end
    assign _5367 = g_sr[3:0];
    assign _5413 = _303[1:1];
    assign _5414 = ~ _5413;
    assign _5409 = _1528[4:0];
    assign _5411 = _5409 == _3013;
    assign _5406 = _1528[5:5];
    assign _5408 = _5406 == _3843;
    assign _5412 = _5408 & _5411;
    assign _5415 = _5412 & _5414;
    assign _5416 = _5415 ? _1458 : _5365;
    assign _5417 = _4086 ? _5416 : _5365;
    assign _174 = _5417;
    always @(posedge _368) begin
        if (_366)
            _5365 <= _1480;
        else
            _5365 <= _174;
    end
    assign _5366 = _5365[3:0];
    assign _5368 = _5366 < _5367;
    assign _5369 = _5368 ? _5366 : _5367;
    assign _5371 = { _1259,
                     _5369,
                     _1267 };
    assign _5361 = { _2720,
                     _1835 };
    assign _5372 = _5361 + _5371;
    assign _5373 = { _1480,
                     _5372 };
    assign _5374 = _5373 < _1818;
    assign _5443 = _5374 ? _3843 : g_len_known;
    assign _5425 = g_cnt_0[5:0];
    assign _5430 = _5425 == _5429;
    assign _5421 = g_cnt_0[15:6];
    assign _5423 = _5421 == _1271;
    assign _5419 = ~ _4777;
    assign _5418 = _1834[7:7];
    assign _5420 = _5418 & _5419;
    assign _5424 = _5420 & _5423;
    assign _5431 = _5424 & _5430;
    assign _5433 = _5431 ? _3843 : g_len_cap;
    assign _5434 = _1826 ? _5433 : g_len_cap;
    assign _5435 = _1804 ? _5434 : g_len_cap;
    assign _5436 = _3976 ? g_len_cap : _5435;
    assign _5437 = _1790 ? _5436 : g_len_cap;
    assign _5439 = g_len_cap ? _1259 : _5437;
    assign _5441 = _3928 ? _1259 : _5439;
    assign _175 = _5441;
    always @(posedge _368) begin
        if (_366)
            g_len_cap <= _1259;
        else
            g_len_cap <= _175;
    end
    assign _5444 = g_len_cap ? _5443 : g_len_known;
    assign _5446 = _3928 ? _1259 : _5444;
    assign _176 = _5446;
    always @(posedge _368) begin
        if (_366)
            g_len_known <= _1259;
        else
            g_len_known <= _176;
    end
    assign _1824 = g_len_known ? _1823 : _1818;
    assign _6688 = g_cnt_0 + _7181;
    assign _6689 = _1826 ? _6688 : _6686;
    assign _6690 = _1804 ? _6689 : _6686;
    assign _6663 = _3976 ? _6662 : _3967;
    assign _5264 = _5256[7:7];
    assign _5263 = _5256[6:6];
    assign _5262 = _5256[5:5];
    assign _5261 = _5256[4:4];
    assign _5260 = _5256[3:3];
    assign _5259 = _5256[2:2];
    assign _5258 = _5256[1:1];
    assign _5254 = _5246[7:7];
    assign _5253 = _5246[6:6];
    assign _5252 = _5246[5:5];
    assign _5251 = _5246[4:4];
    assign _5250 = _5246[3:3];
    assign _5249 = _5246[2:2];
    assign _5248 = _5246[1:1];
    assign _5450 = _2450 ? _2845 : _5449;
    assign _177 = _5450;
    always @(posedge _368) begin
        if (_366)
            _5449 <= _1480;
        else
            _5449 <= _177;
    end
    assign _178 = _5449;
    assign _4560 = _4372 == _3061;
    assign _4561 = _4369 & _4560;
    assign _4558 = 9'b000000000;
    always @(posedge _368) begin
        if (_366)
            _4562 <= _4558;
        else
            if (_4561)
                _4562 <= _4362;
    end
    assign _4554 = _4372 == _3055;
    assign _4555 = _4369 & _4554;
    always @(posedge _368) begin
        if (_366)
            _4556 <= _4558;
        else
            if (_4555)
                _4556 <= _4362;
    end
    assign _4548 = _4372 == _3049;
    assign _4549 = _4369 & _4548;
    always @(posedge _368) begin
        if (_366)
            _4550 <= _4558;
        else
            if (_4549)
                _4550 <= _4362;
    end
    assign _4542 = _4372 == _3043;
    assign _4543 = _4369 & _4542;
    always @(posedge _368) begin
        if (_366)
            _4544 <= _4558;
        else
            if (_4543)
                _4544 <= _4362;
    end
    assign _4536 = _4372 == _3037;
    assign _4537 = _4369 & _4536;
    always @(posedge _368) begin
        if (_366)
            _4538 <= _4558;
        else
            if (_4537)
                _4538 <= _4362;
    end
    assign _4530 = _4372 == _3031;
    assign _4531 = _4369 & _4530;
    always @(posedge _368) begin
        if (_366)
            _4532 <= _4558;
        else
            if (_4531)
                _4532 <= _4362;
    end
    assign _4524 = _4372 == _3025;
    assign _4525 = _4369 & _4524;
    always @(posedge _368) begin
        if (_366)
            _4526 <= _4558;
        else
            if (_4525)
                _4526 <= _4362;
    end
    assign _4518 = _4372 == _3019;
    assign _4519 = _4369 & _4518;
    always @(posedge _368) begin
        if (_366)
            _4520 <= _4558;
        else
            if (_4519)
                _4520 <= _4362;
    end
    assign _4512 = _4372 == _3013;
    assign _4513 = _4369 & _4512;
    always @(posedge _368) begin
        if (_366)
            _4514 <= _4558;
        else
            if (_4513)
                _4514 <= _4362;
    end
    assign _4506 = _4372 == _3007;
    assign _4507 = _4369 & _4506;
    always @(posedge _368) begin
        if (_366)
            _4508 <= _4558;
        else
            if (_4507)
                _4508 <= _4362;
    end
    assign _4500 = _4372 == _3001;
    assign _4501 = _4369 & _4500;
    always @(posedge _368) begin
        if (_366)
            _4502 <= _4558;
        else
            if (_4501)
                _4502 <= _4362;
    end
    assign _4494 = _4372 == _2995;
    assign _4495 = _4369 & _4494;
    always @(posedge _368) begin
        if (_366)
            _4496 <= _4558;
        else
            if (_4495)
                _4496 <= _4362;
    end
    assign _4488 = _4372 == _2989;
    assign _4489 = _4369 & _4488;
    always @(posedge _368) begin
        if (_366)
            _4490 <= _4558;
        else
            if (_4489)
                _4490 <= _4362;
    end
    assign _4482 = _4372 == _2983;
    assign _4483 = _4369 & _4482;
    always @(posedge _368) begin
        if (_366)
            _4484 <= _4558;
        else
            if (_4483)
                _4484 <= _4362;
    end
    assign _4476 = _4372 == _2977;
    assign _4477 = _4369 & _4476;
    always @(posedge _368) begin
        if (_366)
            _4478 <= _4558;
        else
            if (_4477)
                _4478 <= _4362;
    end
    assign _4470 = _4372 == _2971;
    assign _4471 = _4369 & _4470;
    always @(posedge _368) begin
        if (_366)
            _4472 <= _4558;
        else
            if (_4471)
                _4472 <= _4362;
    end
    assign _4464 = _4372 == _2965;
    assign _4465 = _4369 & _4464;
    always @(posedge _368) begin
        if (_366)
            _4466 <= _4558;
        else
            if (_4465)
                _4466 <= _4362;
    end
    assign _4458 = _4372 == _2959;
    assign _4459 = _4369 & _4458;
    always @(posedge _368) begin
        if (_366)
            _4460 <= _4558;
        else
            if (_4459)
                _4460 <= _4362;
    end
    assign _4452 = _4372 == _2953;
    assign _4453 = _4369 & _4452;
    always @(posedge _368) begin
        if (_366)
            _4454 <= _4558;
        else
            if (_4453)
                _4454 <= _4362;
    end
    assign _4446 = _4372 == _2947;
    assign _4447 = _4369 & _4446;
    always @(posedge _368) begin
        if (_366)
            _4448 <= _4558;
        else
            if (_4447)
                _4448 <= _4362;
    end
    assign _4440 = _4372 == _2941;
    assign _4441 = _4369 & _4440;
    always @(posedge _368) begin
        if (_366)
            _4442 <= _4558;
        else
            if (_4441)
                _4442 <= _4362;
    end
    assign _4434 = _4372 == _2935;
    assign _4435 = _4369 & _4434;
    always @(posedge _368) begin
        if (_366)
            _4436 <= _4558;
        else
            if (_4435)
                _4436 <= _4362;
    end
    assign _4428 = _4372 == _2929;
    assign _4429 = _4369 & _4428;
    always @(posedge _368) begin
        if (_366)
            _4430 <= _4558;
        else
            if (_4429)
                _4430 <= _4362;
    end
    assign _4422 = _4372 == _2923;
    assign _4423 = _4369 & _4422;
    always @(posedge _368) begin
        if (_366)
            _4424 <= _4558;
        else
            if (_4423)
                _4424 <= _4362;
    end
    assign _4416 = _4372 == _2917;
    assign _4417 = _4369 & _4416;
    always @(posedge _368) begin
        if (_366)
            _4418 <= _4558;
        else
            if (_4417)
                _4418 <= _4362;
    end
    assign _4410 = _4372 == _2911;
    assign _4411 = _4369 & _4410;
    always @(posedge _368) begin
        if (_366)
            _4412 <= _4558;
        else
            if (_4411)
                _4412 <= _4362;
    end
    assign _4404 = _4372 == _2905;
    assign _4405 = _4369 & _4404;
    always @(posedge _368) begin
        if (_366)
            _4406 <= _4558;
        else
            if (_4405)
                _4406 <= _4362;
    end
    assign _4398 = _4372 == _2899;
    assign _4399 = _4369 & _4398;
    always @(posedge _368) begin
        if (_366)
            _4400 <= _4558;
        else
            if (_4399)
                _4400 <= _4362;
    end
    assign _4392 = _4372 == _2893;
    assign _4393 = _4369 & _4392;
    always @(posedge _368) begin
        if (_366)
            _4394 <= _4558;
        else
            if (_4393)
                _4394 <= _4362;
    end
    assign _4386 = _4372 == _2887;
    assign _4387 = _4369 & _4386;
    always @(posedge _368) begin
        if (_366)
            _4388 <= _4558;
        else
            if (_4387)
                _4388 <= _4362;
    end
    assign _4380 = _4372 == _2881;
    assign _4381 = _4369 & _4380;
    always @(posedge _368) begin
        if (_366)
            _4382 <= _4558;
        else
            if (_4381)
                _4382 <= _4362;
    end
    assign _5452 = _4372 + _2881;
    assign _5453 = _4369 ? _5452 : _4372;
    assign _179 = _5453;
    always @(posedge _368) begin
        if (_366)
            _4372 <= _2875;
        else
            _4372 <= _179;
    end
    assign _4374 = _4372 == _2875;
    assign _4375 = _4369 & _4374;
    assign _5461 = _5460 ? g_byte_0 : _5458;
    assign _5459 = _5455 ? g_byte_0 : _5458;
    assign _5462 = _3665 ? _5461 : _5459;
    assign _180 = _5462;
    always @(posedge _368) begin
        if (_366)
            _5458 <= _1480;
        else
            _5458 <= _180;
    end
    assign _5585 = _3658 ? _5458 : g_byte_0;
    assign _5470 = _5469 ? f_eng_d : _5467;
    assign _5468 = _5464 ? f_eng_d : _5467;
    assign _5471 = _3727 ? _5470 : _5468;
    assign _5472 = _187 ? _5467 : _5471;
    assign _181 = _5472;
    always @(posedge _368) begin
        if (_366)
            _5467 <= _1480;
        else
            _5467 <= _181;
    end
    assign _4342 = f_rx_sr[0:0];
    assign _4344 = { _4342,
                     _1467 };
    assign _4340 = f_rx_sr[7:7];
    assign _4341 = { _1467,
                     _4340 };
    assign _4345 = f_rx_msb ? _4344 : _4341;
    assign _4335 = f_rx_sr[1:0];
    assign _4337 = { _4335,
                     _2792 };
    assign _4333 = f_rx_sr[7:6];
    assign _4334 = { _2792,
                     _4333 };
    assign _4338 = f_rx_msb ? _4337 : _4334;
    assign _4328 = f_rx_sr[2:0];
    assign _4330 = { _4328,
                     _2875 };
    assign _4326 = f_rx_sr[7:5];
    assign _4327 = { _2875,
                     _4326 };
    assign _4331 = f_rx_msb ? _4330 : _4327;
    assign _4321 = f_rx_sr[3:0];
    assign _4323 = { _4321,
                     _2398 };
    assign _4319 = f_rx_sr[7:4];
    assign _4320 = { _2398,
                     _4319 };
    assign _4324 = f_rx_msb ? _4323 : _4320;
    assign _4314 = f_rx_sr[4:0];
    assign _4316 = { _4314,
                     _1267 };
    assign _4312 = f_rx_sr[7:3];
    assign _4313 = { _1267,
                     _4312 };
    assign _4317 = f_rx_msb ? _4316 : _4313;
    assign _4307 = f_rx_sr[5:0];
    assign _4309 = { _4307,
                     _2720 };
    assign _4305 = f_rx_sr[7:2];
    assign _4306 = { _2720,
                     _4305 };
    assign _4310 = f_rx_msb ? _4309 : _4306;
    assign _4300 = f_rx_sr[6:0];
    assign _4302 = { _4300,
                     _1259 };
    assign _4298 = f_rx_sr[7:1];
    assign _4299 = { _1259,
                     _4298 };
    assign _4303 = f_rx_msb ? _4302 : _4299;
    assign _5476 = f_a_rx_op == _1472;
    assign _5478 = _5476 ? _3843 : f_rx_msb;
    assign _5474 = f_a_rx_op == _1471;
    assign _5480 = _5474 ? _1259 : _5478;
    assign _5481 = f_act_en ? _5480 : f_rx_msb;
    assign _182 = _5481;
    always @(posedge _368) begin
        if (_366)
            f_rx_msb <= _1259;
        else
            f_rx_msb <= _182;
    end
    assign _4296 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4291 = _2358 - f_rx_n;
    assign _4292 = _4291[2:0];
    always @* begin
        case (_4292)
        0:
            _4346 <= _4296;
        1:
            _4346 <= _4303;
        2:
            _4346 <= _4310;
        3:
            _4346 <= _4317;
        4:
            _4346 <= _4324;
        5:
            _4346 <= _4331;
        6:
            _4346 <= _4338;
        default:
            _4346 <= _4345;
        endcase
    end
    assign _5528 = _5510[3:0];
    assign _5527 = f_rx_sr[3:0];
    assign _5529 = { _5527,
                     _5528 };
    assign _5525 = _5510[1:0];
    assign _5524 = f_rx_sr[5:0];
    assign _5526 = { _5524,
                     _5525 };
    assign _5522 = _5510[0:0];
    assign _5521 = f_rx_sr[6:0];
    assign _5523 = { _5521,
                     _5522 };
    always @* begin
        case (_5489)
        0:
            _5530 <= _5523;
        1:
            _5530 <= _5526;
        2:
            _5530 <= _5529;
        default:
            _5530 <= _5510;
        endcase
    end
    assign _5518 = f_rx_sr[7:4];
    assign _5517 = _5510[3:0];
    assign _5519 = { _5517,
                     _5518 };
    assign _5515 = f_rx_sr[7:2];
    assign _5514 = _5510[1:0];
    assign _5516 = { _5514,
                     _5515 };
    assign _5512 = f_rx_sr[7:1];
    always @* begin
        case (_5489)
        0:
            _5509 <= _2579;
        1:
            _5509 <= _2580;
        2:
            _5509 <= _2581;
        default:
            _5509 <= _1478;
        endcase
    end
    assign _5502 = _5500[7:4];
    assign _5503 = { _2398,
                     _5502 };
    assign _5498 = _5496[7:2];
    assign _5499 = { _2720,
                     _5498 };
    assign _5494 = _398[7:1];
    assign _5495 = { _1259,
                     _5494 };
    assign _5492 = f_w_rx_pin[0:0];
    assign _5496 = _5492 ? _5495 : _398;
    assign _5491 = f_w_rx_pin[1:1];
    assign _5500 = _5491 ? _5499 : _5496;
    assign _5490 = f_w_rx_pin[2:2];
    assign _5504 = _5490 ? _5503 : _5500;
    assign _5510 = _5504 & _5509;
    assign _5511 = _5510[0:0];
    assign _5513 = { _5511,
                     _5512 };
    always @* begin
        case (_5489)
        0:
            _5520 <= _5513;
        1:
            _5520 <= _5516;
        2:
            _5520 <= _5519;
        default:
            _5520 <= _5510;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5531 <= f_rx_sr;
        1:
            _5531 <= _5520;
        2:
            _5531 <= _5530;
        default:
            _5531 <= f_rx_sr;
        endcase
    end
    assign _5532 = f_act_en ? _5531 : f_rx_sr;
    assign _183 = _5532;
    always @(posedge _368) begin
        if (_366)
            f_rx_sr <= _1480;
        else
            f_rx_sr <= _183;
    end
    assign _4347 = f_partial ? _4346 : f_rx_sr;
    always @(posedge _368) begin
        if (_366)
            f_eng_d <= _1480;
        else
            f_eng_d <= _4347;
    end
    assign _5469 = f_eng_wait & f_eng_push;
    assign _5575 = _5469 ? f_eng_wait : _1259;
    assign _5463 = ~ f_eng_wait;
    assign _5464 = _5463 & f_eng_push;
    assign _5573 = _5464 ? _3843 : f_eng_wait;
    assign _5562 = _5560[3:0];
    assign _5488 = _5484[4:3];
    assign _5545 = _1458[4:0];
    assign _5541 = _1528[3:0];
    assign _5543 = _5541 == _2338;
    assign _5538 = _1528[4:4];
    assign _5539 = ~ _5538;
    assign _5536 = _1528[5:5];
    assign _5534 = _1442 == _1267;
    assign _5535 = _1441 & _5534;
    assign _5537 = _5535 & _5536;
    assign _5540 = _5537 & _5539;
    assign _5544 = _5540 & _5543;
    assign _5546 = _5544 ? _5545 : _5484;
    assign _184 = _5546;
    always @(posedge _368) begin
        if (_366)
            _5484 <= _2875;
        else
            _5484 <= _184;
    end
    assign _5485 = _5484[2:0];
    assign _5486 = f_w_rx_pin == _5485;
    assign _5489 = _5486 ? _5488 : _2720;
    always @* begin
        case (_5489)
        0:
            _5559 <= _2881;
        1:
            _5559 <= _2887;
        2:
            _5559 <= _2899;
        default:
            _5559 <= _2923;
        endcase
    end
    assign _5554 = { gnd,
                     f_rx_n };
    assign _5560 = _5554 + _5559;
    assign _5561 = _2923 < _5560;
    assign _5564 = _5561 ? _2358 : _5562;
    assign _5550 = f_a_rx_op == _1530;
    assign _5552 = _5550 ? _2398 : f_rx_n;
    assign _5548 = f_a_rx_op == _1472;
    assign _5565 = _5548 ? _5564 : _5552;
    assign _5547 = f_a_rx_op == _1471;
    assign _5566 = _5547 ? _5564 : _5565;
    assign _5567 = f_act_en ? _5566 : f_rx_n;
    assign _185 = _5567;
    always @(posedge _368) begin
        if (_366)
            f_rx_n <= _2398;
        else
            f_rx_n <= _185;
    end
    assign _3714 = f_rx_n == _2398;
    assign _3715 = ~ _3714;
    assign _2575 = _894[102:100];
    assign _2574 = _888[102:100];
    assign _2573 = _882[102:100];
    assign _2572 = _391[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2572;
        1:
            f_w_rx_pin <= _2573;
        2:
            f_w_rx_pin <= _2574;
        default:
            f_w_rx_pin <= _2575;
        endcase
    end
    assign _3707 = f_w_rx_pin[0:0];
    assign _3706 = ~ f_entry_now;
    assign f_partial = _3706 & _3707;
    assign _3709 = ~ f_partial;
    assign _3716 = _3709 | _3715;
    assign _2567 = _894[97:96];
    assign _2566 = _888[97:96];
    assign _2565 = _882[97:96];
    assign _2564 = _391[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2564;
        1:
            f_w_rx_op <= _2565;
        2:
            f_w_rx_op <= _2566;
        default:
            f_w_rx_op <= _2567;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2720 : f_w_rx_op;
    assign _3704 = f_a_rx_op == _1530;
    assign _3705 = f_act_en & _3704;
    assign _3717 = _3705 & _3716;
    always @(posedge _368) begin
        if (_366)
            f_eng_push <= _1259;
        else
            f_eng_push <= _3717;
    end
    assign _3726 = f_eng_wait | f_eng_push;
    assign _3723 = _3658 | _3661;
    assign _3724 = ~ _3723;
    assign _3722 = ~ _3622;
    assign _3725 = _3722 & _3724;
    assign _3727 = _3725 & _3726;
    assign _5576 = _3727 ? _5575 : _5573;
    assign _5084 = _1391[6:6];
    always @(posedge _368) begin
        if (_366)
            _5570 <= _1259;
        else
            _5570 <= f_viol_now;
    end
    assign _186 = _5570;
    assign _5571 = _186 & _5084;
    assign _187 = _5571;
    assign _5578 = _187 ? _1259 : _5576;
    assign _188 = _5578;
    always @(posedge _368) begin
        if (_366)
            f_eng_wait <= _1259;
        else
            f_eng_wait <= _188;
    end
    assign _5584 = f_eng_wait ? _5467 : f_eng_d;
    assign _5460 = _3658 & _3661;
    assign _5582 = _5460 ? _3658 : _1259;
    assign _3659 = _1855 & _1593;
    assign _3660 = ~ _3659;
    assign _3661 = _1897 & _3660;
    assign _5454 = ~ _3658;
    assign _5455 = _5454 & _3661;
    assign _5580 = _5455 ? _3843 : _3658;
    assign _5583 = _3665 ? _5582 : _5580;
    assign _189 = _5583;
    always @(posedge _368) begin
        if (_366)
            _3658 <= _1259;
        else
            _3658 <= _189;
    end
    assign _3664 = _3658 | _3661;
    assign _3663 = ~ _3622;
    assign _3665 = _3663 & _3664;
    assign _5586 = _3665 ? _5585 : _5584;
    assign _5587 = _3622 ? g_byte : _5586;
    assign _190 = _5587;
    assign _191 = _190;
    assign _4361 = { gnd,
                     _191 };
    assign _5588 = _5176 ? _1458 : _4359;
    assign _192 = _5588;
    always @(posedge _368) begin
        if (_366)
            _4359 <= _1480;
        else
            _4359 <= _192;
    end
    assign _5589 = _1528[15:15];
    assign _5175 = _1442 == _3586;
    assign _5176 = _1441 & _5175;
    assign _5590 = _5176 ? _5589 : _4356;
    assign _193 = _5590;
    always @(posedge _368) begin
        if (_366)
            _4356 <= _1259;
        else
            _4356 <= _193;
    end
    assign _4360 = { _4356,
                     _4359 };
    assign _4362 = _308 ? _4361 : _4360;
    always @(posedge _368) begin
        if (_366)
            _4376 <= _4558;
        else
            if (_4375)
                _4376 <= _4362;
    end
    assign _6406 = _4353 + _2881;
    assign _6403 = ~ f_tx_empty;
    assign _3834 = ~ _1593;
    assign _3835 = _1855 & _3834;
    assign _3836 = ~ _3835;
    assign _3837 = _3833 & _3836;
    assign _3818 = ~ _1967;
    assign _3819 = _2226 & _3818;
    assign _3820 = ~ _3819;
    assign _3816 = ~ _3815;
    assign _3809 = g_bitpos == _1267;
    assign _2172 = _2164[4:2];
    assign _6010 = g_run + _3568;
    assign _6011 = _3910 ? _6010 : _1267;
    assign _6006 = g_run + _3568;
    assign _6002 = _3910 == g_last;
    assign _6000 = g_run == _1267;
    assign _6001 = ~ _6000;
    assign _6003 = _6001 & _6002;
    assign _6007 = _6003 ? _6006 : _3568;
    assign _5998 = _2165 == _1472;
    assign _6012 = _5998 ? _6011 : _6007;
    assign _6013 = _3919 ? _5996 : _6012;
    assign _5992 = g_run + _3568;
    assign _5993 = _5210 ? _5992 : _1267;
    assign _5988 = g_run + _3568;
    assign _5984 = _5210 == g_last;
    assign _5982 = g_run == _1267;
    assign _5983 = ~ _5982;
    assign _5985 = _5983 & _5984;
    assign _5989 = _5985 ? _5988 : _3568;
    assign _5980 = _2165 == _1472;
    assign _5994 = _5980 ? _5993 : _5989;
    assign _5610 = _5609 ? _5607 : g_lim_0;
    assign _5611 = g_len_cap_0 ? _5610 : g_lim_0;
    assign _194 = _5611;
    always @(posedge _368) begin
        if (_366)
            g_lim_0 <= _1480;
        else
            g_lim_0 <= _194;
    end
    assign _2194 = { _1480,
                     g_lim_0 };
    assign _5619 = _303[0:0];
    assign _5620 = ~ _5619;
    assign _5615 = _1528[4:0];
    assign _5617 = _5615 == _2995;
    assign _5612 = _1528[5:5];
    assign _5614 = _5612 == _1259;
    assign _5618 = _5614 & _5617;
    assign _5621 = _5618 & _5620;
    assign _5622 = _5621 ? _1458 : _2188;
    assign _5623 = _4086 ? _5622 : _2188;
    assign _195 = _5623;
    always @(posedge _368) begin
        if (_366)
            _2188 <= _1480;
        else
            _2188 <= _195;
    end
    assign _5631 = _303[0:0];
    assign _5632 = ~ _5631;
    assign _5627 = _1528[4:0];
    assign _5629 = _5627 == _3001;
    assign _5624 = _1528[5:5];
    assign _5626 = _5624 == _1259;
    assign _5630 = _5626 & _5629;
    assign _5633 = _5630 & _5632;
    assign _5634 = _5633 ? _1458 : _2185;
    assign _5635 = _4086 ? _5634 : _2185;
    assign _196 = _5635;
    always @(posedge _368) begin
        if (_366)
            _2185 <= _1480;
        else
            _2185 <= _196;
    end
    assign _2189 = { _2185,
                     _2188 };
    assign _4928 = g_sr_0[14:0];
    assign _4929 = { _4928,
                     _3910 };
    assign _5636 = _2175 ? _4929 : g_sr_0;
    assign _5637 = _3919 ? g_sr_0 : _5636;
    assign _5638 = _2161 ? _5637 : g_sr_0;
    assign _5640 = _3871 ? _1371 : _5638;
    assign _197 = _5640;
    always @(posedge _368) begin
        if (_366)
            g_sr_0 <= _1371;
        else
            g_sr_0 <= _197;
    end
    assign _5602 = g_sr_0[3:0];
    assign _5648 = _303[0:0];
    assign _5649 = ~ _5648;
    assign _5644 = _1528[4:0];
    assign _5646 = _5644 == _3013;
    assign _5641 = _1528[5:5];
    assign _5643 = _5641 == _1259;
    assign _5647 = _5643 & _5646;
    assign _5650 = _5647 & _5649;
    assign _5651 = _5650 ? _1458 : _5600;
    assign _5652 = _4086 ? _5651 : _5600;
    assign _198 = _5652;
    always @(posedge _368) begin
        if (_366)
            _5600 <= _1480;
        else
            _5600 <= _198;
    end
    assign _5601 = _5600[3:0];
    assign _5603 = _5601 < _5602;
    assign _5604 = _5603 ? _5601 : _5602;
    assign _5606 = { _1259,
                     _5604,
                     _1267 };
    assign _2206 = _2205[5:0];
    assign _5596 = { _2720,
                     _2206 };
    assign _5607 = _5596 + _5606;
    assign _5608 = { _1480,
                     _5607 };
    assign _5609 = _5608 < _2189;
    assign _5678 = _5609 ? _3843 : g_len_known_0;
    assign _5660 = g_cnt[5:0];
    assign _5665 = _5660 == _5664;
    assign _5656 = g_cnt[15:6];
    assign _5658 = _5656 == _1271;
    assign _5654 = ~ _4923;
    assign _5653 = _2205[7:7];
    assign _5655 = _5653 & _5654;
    assign _5659 = _5655 & _5658;
    assign _5666 = _5659 & _5665;
    assign _5668 = _5666 ? _3843 : g_len_cap_0;
    assign _5669 = _2197 ? _5668 : g_len_cap_0;
    assign _5670 = _2175 ? _5669 : g_len_cap_0;
    assign _5671 = _3919 ? g_len_cap_0 : _5670;
    assign _5672 = _2161 ? _5671 : g_len_cap_0;
    assign _5674 = g_len_cap_0 ? _1259 : _5672;
    assign _5676 = _3871 ? _1259 : _5674;
    assign _199 = _5676;
    always @(posedge _368) begin
        if (_366)
            g_len_cap_0 <= _1259;
        else
            g_len_cap_0 <= _199;
    end
    assign _5679 = g_len_cap_0 ? _5678 : g_len_known_0;
    assign _5681 = _3871 ? _1259 : _5679;
    assign _200 = _5681;
    always @(posedge _368) begin
        if (_366)
            g_len_known_0 <= _1259;
        else
            g_len_known_0 <= _200;
    end
    assign _2195 = g_len_known_0 ? _2194 : _2189;
    assign _5972 = g_cnt + _7181;
    assign _5973 = _2197 ? _5972 : _5970;
    assign _5974 = _2175 ? _5973 : _5970;
    assign _5947 = _3919 ? _5946 : _3910;
    assign _5207 = _5199[7:7];
    assign _5206 = _5199[6:6];
    assign _5205 = _5199[5:5];
    assign _5204 = _5199[4:4];
    assign _5203 = _5199[3:3];
    assign _5202 = _5199[2:2];
    assign _5201 = _5199[1:1];
    assign _5197 = _5189[7:7];
    assign _5196 = _5189[6:6];
    assign _5195 = _5189[5:5];
    assign _5194 = _5189[4:4];
    assign _5193 = _5189[3:3];
    assign _5192 = _5189[2:2];
    assign _5191 = _5189[1:1];
    assign _2844 = _341[127:120];
    assign _2843 = _341[119:112];
    assign _2842 = _341[111:104];
    assign _2841 = _341[103:96];
    assign _2840 = _341[95:88];
    assign _2839 = _341[87:80];
    assign _2838 = _341[79:72];
    assign _2837 = _341[71:64];
    assign _2836 = _341[63:56];
    assign _2835 = _341[55:48];
    assign _2834 = _341[47:40];
    assign _2833 = _341[39:32];
    assign _2832 = _341[31:24];
    assign _2831 = _341[23:16];
    assign _2830 = _341[15:8];
    assign _2829 = _341[7:0];
    always @* begin
        case (_1922)
        0:
            _2320 <= f_pkt_wa0;
        1:
            _2320 <= f_pkt_wa1;
        2:
            _2320 <= _2319;
        default:
            _2320 <= _2319;
        endcase
    end
    assign _2483 = f_pkt_addr0[11:0];
    assign _5682 = f_pkt_addr0[11:0];
    assign _5683 = f_pkt_acc0 ? _5682 : f_pkt_wa0;
    assign _201 = _5683;
    always @(posedge _368) begin
        if (_366)
            f_pkt_wa0 <= _1487;
        else
            f_pkt_wa0 <= _201;
    end
    assign _2484 = f_pkt_tx_req0 ? _2483 : f_pkt_wa0;
    assign _2480 = f_pkt_addr1[11:0];
    assign _5684 = f_pkt_addr1[11:0];
    assign _5685 = f_pkt_acc1 ? _5684 : f_pkt_wa1;
    assign _202 = _5685;
    always @(posedge _368) begin
        if (_366)
            f_pkt_wa1 <= _1487;
        else
            f_pkt_wa1 <= _202;
    end
    assign _2481 = f_pkt_tx_req1 ? _2480 : f_pkt_wa1;
    assign _5686 = _1580 ? _1566 : _2319;
    assign _203 = _5686;
    always @(posedge _368) begin
        if (_366)
            _2319 <= _1487;
        else
            _2319 <= _203;
    end
    assign _2482 = f_pkt_g1 ? _2481 : _2319;
    assign _2485 = f_pkt_g0 ? _2484 : _2482;
    assign _2486 = f_rmw_go ? _2320 : _2485;
    assign _5687 = _2486[3:0];
    assign _204 = _5687;
    always @(posedge _368) begin
        if (_366)
            _2828 <= _2398;
        else
            _2828 <= _204;
    end
    always @* begin
        case (_2828)
        0:
            _2845 <= _2829;
        1:
            _2845 <= _2830;
        2:
            _2845 <= _2831;
        3:
            _2845 <= _2832;
        4:
            _2845 <= _2833;
        5:
            _2845 <= _2834;
        6:
            _2845 <= _2835;
        7:
            _2845 <= _2836;
        8:
            _2845 <= _2837;
        9:
            _2845 <= _2838;
        10:
            _2845 <= _2839;
        11:
            _2845 <= _2840;
        12:
            _2845 <= _2841;
        13:
            _2845 <= _2842;
        14:
            _2845 <= _2843;
        default:
            _2845 <= _2844;
        endcase
    end
    assign _5691 = _2424 ? _2845 : _5690;
    assign _205 = _5691;
    always @(posedge _368) begin
        if (_366)
            _5690 <= _1480;
        else
            _5690 <= _205;
    end
    assign _206 = _5690;
    assign _5184 = ~ _1967;
    assign _5185 = _2226 & _5184;
    assign _5186 = _5185 ? _206 : _4564;
    assign _207 = _2419;
    assign _3814 = ~ _207;
    assign _3812 = ~ _1967;
    assign _3813 = _2226 & _3812;
    assign _3815 = _3813 ? _3814 : f_tx_empty;
    assign _5188 = _3815 ? _1478 : _5186;
    assign _5698 = g_byte[7:1];
    assign _5699 = { _3910,
                     _5698 };
    assign _5696 = g_byte[6:0];
    assign _5697 = { _5696,
                     _3910 };
    assign _5700 = _5183 ? _5699 : _5697;
    assign _5701 = _2210 ? _5700 : _5695;
    assign _5702 = _2197 ? _5701 : _5695;
    assign _5703 = _2175 ? _5702 : _5695;
    assign _5704 = _3919 ? _5695 : _5703;
    assign _5692 = g_data_left ? _5189 : g_byte;
    assign _5693 = _2174 ? g_byte : _5692;
    assign _5694 = _2250 ? _5693 : g_byte;
    assign _5695 = _2242 ? _5694 : g_byte;
    assign _5705 = _2161 ? _5704 : _5695;
    assign _208 = _5705;
    always @(posedge _368) begin
        if (_366)
            g_byte <= _1480;
        else
            g_byte <= _208;
    end
    assign _5189 = _3810 ? _5188 : g_byte;
    assign _5190 = _5189[0:0];
    assign _5198 = { _5190,
                     _5191,
                     _5192,
                     _5193,
                     _5194,
                     _5195,
                     _5196,
                     _5197 };
    assign _5183 = _1966[5:5];
    assign _5199 = _5183 ? _5189 : _5198;
    assign _5200 = _5199[0:0];
    assign _5713 = g_bitpos + _3568;
    assign _5714 = _2210 ? _5713 : _5711;
    assign _5715 = _2197 ? _5714 : _5711;
    assign _5716 = _2175 ? _5715 : _5711;
    assign _5717 = _3919 ? _5711 : _5716;
    assign _5707 = g_bitpos + _3568;
    assign _5708 = g_data_left ? _5707 : g_bitpos;
    assign _5709 = _2174 ? g_bitpos : _5708;
    assign _5710 = _2250 ? _5709 : g_bitpos;
    assign _5711 = _2242 ? _5710 : g_bitpos;
    assign _5718 = _2161 ? _5717 : _5711;
    assign _5720 = _3871 ? _1267 : _5718;
    assign _209 = _5720;
    always @(posedge _368) begin
        if (_366)
            g_bitpos <= _1267;
        else
            g_bitpos <= _209;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5208 <= _5200;
        1:
            _5208 <= _5201;
        2:
            _5208 <= _5202;
        3:
            _5208 <= _5203;
        4:
            _5208 <= _5204;
        5:
            _5208 <= _5205;
        6:
            _5208 <= _5206;
        default:
            _5208 <= _5207;
        endcase
    end
    assign _5017 = _1966[7:7];
    assign _5731 = _303[0:0];
    assign _5732 = ~ _5731;
    assign _5727 = _1528[4:0];
    assign _5729 = _5727 == _2947;
    assign _5724 = _1528[5:5];
    assign _5726 = _5724 == _1259;
    assign _5730 = _5726 & _5729;
    assign _5733 = _5730 & _5732;
    assign _5734 = _5733 ? _1458 : _5723;
    assign _5735 = _4086 ? _5734 : _5723;
    assign _210 = _5735;
    always @(posedge _368) begin
        if (_366)
            _5723 <= _1480;
        else
            _5723 <= _210;
    end
    assign _5746 = _303[0:0];
    assign _5747 = ~ _5746;
    assign _5742 = _1528[4:0];
    assign _5744 = _5742 == _2953;
    assign _5739 = _1528[5:5];
    assign _5741 = _5739 == _1259;
    assign _5745 = _5741 & _5744;
    assign _5748 = _5745 & _5747;
    assign _5749 = _5748 ? _1458 : _5738;
    assign _5750 = _4086 ? _5749 : _5738;
    assign _211 = _5750;
    always @(posedge _368) begin
        if (_366)
            _5738 <= _1480;
        else
            _5738 <= _211;
    end
    assign _5761 = _303[0:0];
    assign _5762 = ~ _5761;
    assign _5757 = _1528[4:0];
    assign _5759 = _5757 == _2959;
    assign _5754 = _1528[5:5];
    assign _5756 = _5754 == _1259;
    assign _5760 = _5756 & _5759;
    assign _5763 = _5760 & _5762;
    assign _5764 = _5763 ? _1458 : _5753;
    assign _5765 = _4086 ? _5764 : _5753;
    assign _212 = _5765;
    always @(posedge _368) begin
        if (_366)
            _5753 <= _1480;
        else
            _5753 <= _212;
    end
    assign _5776 = _303[0:0];
    assign _5777 = ~ _5776;
    assign _5772 = _1528[4:0];
    assign _5774 = _5772 == _2965;
    assign _5769 = _1528[5:5];
    assign _5771 = _5769 == _1259;
    assign _5775 = _5771 & _5774;
    assign _5778 = _5775 & _5777;
    assign _5779 = _5778 ? _1458 : _5768;
    assign _5780 = _4086 ? _5779 : _5768;
    assign _213 = _5780;
    always @(posedge _368) begin
        if (_366)
            _5768 <= _1480;
        else
            _5768 <= _213;
    end
    assign _5941 = { _5768,
                     _5753,
                     _5738,
                     _5723 };
    assign _5934 = g_crc[30:0];
    assign _5936 = { _5934,
                     _1259 };
    assign _5927 = g_crc[31:31];
    assign _5928 = _3910 ^ _5927;
    assign _5930 = _5928 ? _5907 : _1447;
    assign _5924 = g_crc[30:0];
    assign _5926 = { _5924,
                     _1259 };
    assign _5931 = _5926 ^ _5930;
    assign _5788 = _303[0:0];
    assign _5789 = ~ _5788;
    assign _5784 = _1528[4:0];
    assign _5786 = _5784 == _3007;
    assign _5781 = _1528[5:5];
    assign _5783 = _5781 == _1259;
    assign _5787 = _5783 & _5786;
    assign _5790 = _5787 & _5789;
    assign _5791 = _5790 ? _1458 : _5663;
    assign _5792 = _4086 ? _5791 : _5663;
    assign _214 = _5792;
    always @(posedge _368) begin
        if (_366)
            _5663 <= _1480;
        else
            _5663 <= _214;
    end
    assign _5664 = _5663[5:0];
    assign _5920 = g_cnt[5:0];
    assign _5921 = _5920 < _5664;
    assign _5922 = ~ _5921;
    assign _5915 = g_cnt[15:6];
    assign _5917 = _5915 == _1271;
    assign _5918 = ~ _5917;
    assign _5800 = _303[0:0];
    assign _5801 = ~ _5800;
    assign _5796 = _1528[4:0];
    assign _5798 = _5796 == _2917;
    assign _5793 = _1528[5:5];
    assign _5795 = _5793 == _1259;
    assign _5799 = _5795 & _5798;
    assign _5802 = _5799 & _5801;
    assign _5803 = _5802 ? _1458 : _2205;
    assign _5804 = _4086 ? _5803 : _2205;
    assign _215 = _5804;
    always @(posedge _368) begin
        if (_366)
            _2205 <= _1480;
        else
            _2205 <= _215;
    end
    assign _4923 = _2205[6:6];
    assign _5914 = ~ _4923;
    assign _5919 = _5914 | _5918;
    assign _5923 = _5919 | _5922;
    assign _5932 = _5923 ? _5931 : _5913;
    assign _5933 = _2197 ? _5932 : _5913;
    assign _5815 = _303[0:0];
    assign _5816 = ~ _5815;
    assign _5811 = _1528[4:0];
    assign _5813 = _5811 == _2911;
    assign _5808 = _1528[5:5];
    assign _5810 = _5808 == _1259;
    assign _5814 = _5810 & _5813;
    assign _5817 = _5814 & _5816;
    assign _5818 = _5817 ? _1458 : _5807;
    assign _5819 = _4086 ? _5818 : _5807;
    assign _216 = _5819;
    always @(posedge _368) begin
        if (_366)
            _5807 <= _1480;
        else
            _5807 <= _216;
    end
    assign _5834 = _5807[5:0];
    assign _5829 = g_left - _4896;
    assign _5830 = _5012 ? _5829 : _5827;
    assign _5831 = _2175 ? _5830 : _5827;
    assign _5832 = _3919 ? _5827 : _5831;
    assign _5823 = g_left - _4896;
    assign _5824 = g_data_left ? g_left : _5823;
    assign _5825 = _2174 ? g_left : _5824;
    assign _5826 = _2250 ? _5825 : g_left;
    assign _5827 = _2242 ? _5826 : g_left;
    assign _5833 = _2161 ? _5832 : _5827;
    assign _5835 = _5821 ? _5834 : _5833;
    assign _5837 = _3871 ? _2792 : _5835;
    assign _217 = _5837;
    always @(posedge _368) begin
        if (_366)
            g_left <= _2792;
        else
            g_left <= _217;
    end
    assign _2248 = g_left == _2792;
    assign _2249 = ~ _2248;
    assign _5010 = ~ g_data_left;
    assign _5009 = _2161 & _2175;
    assign _5011 = _5009 & _5010;
    assign _5012 = _5011 & _2249;
    assign _5937 = _5012 ? _5936 : _5933;
    assign _2175 = ~ _2174;
    assign _5938 = _2175 ? _5937 : _5913;
    assign _5939 = _3919 ? _5913 : _5938;
    assign _5848 = _303[0:0];
    assign _5849 = ~ _5848;
    assign _5844 = _1528[4:0];
    assign _5846 = _5844 == _2923;
    assign _5841 = _1528[5:5];
    assign _5843 = _5841 == _1259;
    assign _5847 = _5843 & _5846;
    assign _5850 = _5847 & _5849;
    assign _5851 = _5850 ? _1458 : _5840;
    assign _5852 = _4086 ? _5851 : _5840;
    assign _218 = _5852;
    always @(posedge _368) begin
        if (_366)
            _5840 <= _1480;
        else
            _5840 <= _218;
    end
    assign _5863 = _303[0:0];
    assign _5864 = ~ _5863;
    assign _5859 = _1528[4:0];
    assign _5861 = _5859 == _2929;
    assign _5856 = _1528[5:5];
    assign _5858 = _5856 == _1259;
    assign _5862 = _5858 & _5861;
    assign _5865 = _5862 & _5864;
    assign _5866 = _5865 ? _1458 : _5855;
    assign _5867 = _4086 ? _5866 : _5855;
    assign _219 = _5867;
    always @(posedge _368) begin
        if (_366)
            _5855 <= _1480;
        else
            _5855 <= _219;
    end
    assign _5878 = _303[0:0];
    assign _5879 = ~ _5878;
    assign _5874 = _1528[4:0];
    assign _5876 = _5874 == _2935;
    assign _5871 = _1528[5:5];
    assign _5873 = _5871 == _1259;
    assign _5877 = _5873 & _5876;
    assign _5880 = _5877 & _5879;
    assign _5881 = _5880 ? _1458 : _5870;
    assign _5882 = _4086 ? _5881 : _5870;
    assign _220 = _5882;
    always @(posedge _368) begin
        if (_366)
            _5870 <= _1480;
        else
            _5870 <= _220;
    end
    assign _5893 = _303[0:0];
    assign _5894 = ~ _5893;
    assign _5889 = _1528[4:0];
    assign _5891 = _5889 == _2941;
    assign _5886 = _1528[5:5];
    assign _5888 = _5886 == _1259;
    assign _5892 = _5888 & _5891;
    assign _5895 = _5892 & _5894;
    assign _5896 = _5895 ? _1458 : _5885;
    assign _5897 = _4086 ? _5896 : _5885;
    assign _221 = _5897;
    always @(posedge _368) begin
        if (_366)
            _5885 <= _1480;
        else
            _5885 <= _221;
    end
    assign _5907 = { _5885,
                     _5870,
                     _5855,
                     _5840 };
    assign _5904 = g_crc[31:31];
    assign _5905 = _5210 ^ _5904;
    assign _5908 = _5905 ? _5907 : _1447;
    assign _5901 = g_crc[30:0];
    assign _5903 = { _5901,
                     _1259 };
    assign _5909 = _5903 ^ _5908;
    assign _5898 = g_crc[30:0];
    assign _5900 = { _5898,
                     _1259 };
    assign _5910 = g_data_left ? _5909 : _5900;
    assign _5911 = _2174 ? g_crc : _5910;
    assign _5912 = _2250 ? _5911 : g_crc;
    assign _5913 = _2242 ? _5912 : g_crc;
    assign _5940 = _2161 ? _5939 : _5913;
    assign _5942 = _3871 ? _5941 : _5940;
    assign _5944 = _3630 ? _1447 : _5942;
    assign _222 = _5944;
    always @(posedge _368) begin
        if (_366)
            g_crc <= _1447;
        else
            g_crc <= _222;
    end
    assign _5016 = g_crc[31:31];
    assign _5018 = _5016 ^ _5017;
    assign _5209 = g_data_left ? _5208 : _5018;
    assign _5210 = _2174 ? _3916 : _5209;
    assign _5945 = _2250 ? _5210 : g_last;
    assign _5946 = _2242 ? _5945 : g_last;
    assign _5948 = _2161 ? _5947 : _5946;
    assign _5950 = _3871 ? _3843 : _5948;
    assign _223 = _5950;
    always @(posedge _368) begin
        if (_366)
            g_last <= vdd;
        else
            g_last <= _223;
    end
    assign _3915 = ~ g_last;
    assign _3912 = _2165 == _1471;
    assign _3916 = _3912 ? _3915 : gnd;
    assign _5952 = _1995 == _1471;
    assign _5953 = _5952 ? _1985 : g_prev;
    assign _5954 = _2161 ? _5953 : g_prev;
    assign _5956 = _3871 ? _3843 : _5954;
    assign _224 = _5956;
    always @(posedge _368) begin
        if (_366)
            g_prev <= vdd;
        else
            g_prev <= _224;
    end
    assign _3909 = _1985 == g_prev;
    assign _5957 = _2088 ? _1985 : _3905;
    assign _5958 = _2161 ? _3905 : _5957;
    assign _225 = _5958;
    always @(posedge _368) begin
        if (_366)
            _3905 <= _1259;
        else
            _3905 <= _225;
    end
    assign _3901 = ~ _2088;
    assign _5960 = _2088 ? _3843 : _3899;
    assign _5962 = _2161 ? _1259 : _5960;
    assign _5964 = _3871 ? _1259 : _5962;
    assign _226 = _5964;
    always @(posedge _368) begin
        if (_366)
            _3899 <= _1259;
        else
            _3899 <= _226;
    end
    assign _3895 = ~ _1969;
    assign _3896 = _1997 & _3895;
    assign _3900 = _3896 & _3899;
    assign _3902 = _3900 & _3901;
    assign _3906 = _3902 ? _3905 : _1985;
    assign _3894 = _1995 == _1471;
    assign _3910 = _3894 ? _3909 : _3906;
    assign _3917 = _3910 == _3916;
    assign _3918 = ~ _3917;
    assign _3919 = _2174 & _3918;
    assign _5975 = _3919 ? _5970 : _5974;
    assign _5966 = g_cnt + _7181;
    assign _5967 = g_data_left ? _5966 : g_cnt;
    assign _5968 = _2174 ? g_cnt : _5967;
    assign _5969 = _2250 ? _5968 : g_cnt;
    assign _5970 = _2242 ? _5969 : g_cnt;
    assign _5976 = _2161 ? _5975 : _5970;
    assign _5978 = _3871 ? _1371 : _5976;
    assign _227 = _5978;
    always @(posedge _368) begin
        if (_366)
            g_cnt <= _1371;
        else
            g_cnt <= _227;
    end
    assign g_data_left = g_cnt < _2195;
    assign _2243 = _2174 | g_data_left;
    assign _2250 = _2243 | _2249;
    assign _5995 = _2250 ? _5994 : g_run;
    assign _5996 = _2242 ? _5995 : g_run;
    assign _6014 = _2161 ? _6013 : _5996;
    assign _6016 = _3871 ? _1267 : _6014;
    assign _228 = _6016;
    always @(posedge _368) begin
        if (_366)
            g_run <= _1267;
        else
            g_run <= _228;
    end
    assign _2173 = g_run == _2172;
    assign _6024 = _303[0:0];
    assign _6025 = ~ _6024;
    assign _6020 = _1528[4:0];
    assign _6022 = _6020 == _2905;
    assign _6017 = _1528[5:5];
    assign _6019 = _6017 == _1259;
    assign _6023 = _6019 & _6022;
    assign _6026 = _6023 & _6025;
    assign _6027 = _6026 ? _1458 : _2164;
    assign _6028 = _4086 ? _6027 : _2164;
    assign _229 = _6028;
    always @(posedge _368) begin
        if (_366)
            _2164 <= _1480;
        else
            _2164 <= _229;
    end
    assign _2165 = _2164[1:0];
    assign _2167 = _2165 == _2720;
    assign _2168 = ~ _2167;
    assign _2174 = _2168 & _2173;
    assign _3806 = ~ _2174;
    assign _3807 = _3806 & g_data_left;
    assign _3810 = _3807 & _3809;
    assign _2157 = ~ _2151;
    assign _2158 = _2154 & _2157;
    always @(posedge _368) begin
        if (_366)
            _2154 <= _1259;
        else
            _2154 <= _2151;
    end
    assign _2155 = ~ _2154;
    assign _2147 = _395[7:7];
    assign _2146 = _395[6:6];
    assign _2145 = _395[5:5];
    assign _2144 = _395[4:4];
    assign _2143 = _395[3:3];
    assign _2142 = _395[2:2];
    assign _2141 = _395[1:1];
    assign _2140 = _395[0:0];
    assign _2139 = _1972[2:0];
    always @* begin
        case (_2139)
        0:
            _2148 <= _2140;
        1:
            _2148 <= _2141;
        2:
            _2148 <= _2142;
        3:
            _2148 <= _2143;
        4:
            _2148 <= _2144;
        5:
            _2148 <= _2145;
        6:
            _2148 <= _2146;
        default:
            _2148 <= _2147;
        endcase
    end
    always @(posedge _368) begin
        if (_366)
            _2151 <= _1259;
        else
            _2151 <= _2148;
    end
    assign _2156 = _2151 & _2155;
    assign _2138 = _1966[2:2];
    assign _2159 = _2138 ? _2158 : _2156;
    assign _2238 = g_ph == _1371;
    assign _2235 = ~ _2114;
    assign _2107 = ~ g_hoff;
    assign _2084 = _2081[17:0];
    assign _2078 = _2018 + _2020;
    always @(posedge _368) begin
        if (_366)
            _2081 <= _1709;
        else
            _2081 <= _2078;
    end
    assign _2082 = _2081[18:18];
    assign _2083 = ~ _2082;
    assign _2085 = { _2083,
                     _2084 };
    assign _2076 = _2068[17:0];
    assign _2074 = _2068[18:18];
    assign _2075 = ~ _2074;
    assign _2077 = { _2075,
                     _2076 };
    assign _2086 = _2077 < _2085;
    assign _2071 = _2068[17:0];
    assign _2066 = ~ _2046;
    assign _2065 = ~ _2064;
    assign _2067 = _2065 & _2066;
    assign _2061 = { gnd,
                     g_ph };
    assign _2054 = g_ph == _1371;
    assign _2055 = { _2054,
                     _2054 };
    assign _2056 = { _2055,
                     _2055 };
    assign _2057 = { _2056,
                     _2056 };
    assign _2058 = { _2057,
                     _2057 };
    assign _2059 = { _2058,
                     _2054 };
    assign _2052 = { gnd,
                     _2051 };
    assign _2060 = _2052 | _2059;
    assign _2045 = ~ _2044;
    assign _6109 = ~ g_hoff;
    assign _6106 = _1994 & _1992;
    assign _6107 = _6106 & _1997;
    assign _6108 = _6107 ? _2044 : g_hoff;
    assign _2110 = _2094 < g_ph;
    assign _2111 = ~ _2110;
    assign _2051 = g_ph - _7181;
    assign _6092 = g_ph + _7181;
    assign _6093 = _2114 ? _6092 : g_ph;
    assign _6094 = _2108 ? _2051 : _6093;
    assign _6096 = _2000 ? _1371 : _6094;
    assign _6098 = _6096 + _7181;
    assign _6075 = _6071 == _1326;
    assign _6067 = { gnd,
                     _2012 };
    always @(posedge _368) begin
        if (_366)
            _6070 <= _1326;
        else
            _6070 <= _6067;
    end
    assign _6061 = { gnd,
                     _2012 };
    assign _6063 = _6061 - _5327;
    always @(posedge _368) begin
        if (_366)
            _6066 <= _1326;
        else
            _6066 <= _6063;
    end
    assign _6039 = _303[0:0];
    assign _6040 = ~ _6039;
    assign _6035 = _1528[4:0];
    assign _6037 = _6035 == _2887;
    assign _6032 = _1528[5:5];
    assign _6034 = _6032 == _1259;
    assign _6038 = _6034 & _6037;
    assign _6041 = _6038 & _6040;
    assign _6042 = _6041 ? _1458 : _6031;
    assign _6043 = _4086 ? _6042 : _6031;
    assign _230 = _6043;
    always @(posedge _368) begin
        if (_366)
            _6031 <= _1480;
        else
            _6031 <= _230;
    end
    assign _6079 = { gnd,
                     _6031 };
    assign _6081 = _6080[7:0];
    assign _6082 = _6077 ? _6081 : _6052;
    assign _6083 = _6049 ? _6082 : _6052;
    assign _6085 = _3871 ? _1480 : _6083;
    assign _231 = _6085;
    always @(posedge _368) begin
        if (_366)
            _6052 <= _1480;
        else
            _6052 <= _231;
    end
    assign _6078 = { gnd,
                     _6052 };
    assign _6080 = _6078 + _6079;
    assign _6086 = _6080[8:8];
    assign _6087 = _6077 ? _6086 : g_extra_0;
    assign _6088 = _6049 ? _6087 : g_extra_0;
    assign _6090 = _3871 ? _1259 : _6088;
    assign _232 = _6090;
    always @(posedge _368) begin
        if (_366)
            g_extra_0 <= _1259;
        else
            g_extra_0 <= _232;
    end
    assign _6071 = g_extra_0 ? _6070 : _6066;
    assign _6057 = { gnd,
                     g_ph };
    assign _6072 = _6057 == _6071;
    assign _2113 = _2088 & _2112;
    assign _2114 = _2113 & g_hoff;
    assign _6055 = ~ _2114;
    assign _6054 = ~ _2108;
    assign _6056 = _6054 & _6055;
    assign _6073 = _6056 & _6072;
    assign _6076 = _2000 ? _6075 : _6073;
    assign _6053 = ~ _1969;
    assign _6077 = _6053 & _6076;
    assign _6100 = _6077 ? _1371 : _6098;
    assign _6048 = ~ _1969;
    assign _6045 = _1994 & _1992;
    assign _6044 = _1963 | _783;
    assign _6046 = _6044 | _6045;
    assign _6047 = _6046 | _2230;
    assign _6049 = _6047 & _6048;
    assign _6101 = _6049 ? _6100 : g_ph;
    assign _6103 = _3871 ? _1371 : _6101;
    assign _233 = _6103;
    always @(posedge _368) begin
        if (_366)
            g_ph <= _1371;
        else
            g_ph <= _233;
    end
    assign _2109 = g_ph < _2094;
    assign _2039 = _1660[7:7];
    assign _2038 = _1660[6:6];
    assign _2037 = _1660[5:5];
    assign _2036 = _1660[4:4];
    assign _2035 = _1660[3:3];
    assign _2034 = _1660[2:2];
    assign _2033 = _1660[1:1];
    assign _2032 = _1660[0:0];
    always @* begin
        case (_1973)
        0:
            _2040 <= _2032;
        1:
            _2040 <= _2033;
        2:
            _2040 <= _2034;
        3:
            _2040 <= _2035;
        4:
            _2040 <= _2036;
        5:
            _2040 <= _2037;
        6:
            _2040 <= _2038;
        default:
            _2040 <= _2039;
        endcase
    end
    always @(posedge _368) begin
        if (_366)
            _2043 <= _1259;
        else
            _2043 <= _2040;
    end
    assign _2044 = _2043 == _1985;
    assign _2063 = ~ g_hoff;
    assign _2064 = _2063 & _2044;
    assign _2112 = _2064 ? _2111 : _2109;
    assign _2103 = _2068[17:0];
    assign _2101 = _2068[18:18];
    assign _2102 = ~ _2101;
    assign _2104 = { _2102,
                     _2103 };
    assign _2099 = _2096[17:0];
    assign _2090 = _2012[15:1];
    assign _2091 = { _1259,
                     _2090 };
    always @(posedge _368) begin
        if (_366)
            _2094 <= _1371;
        else
            _2094 <= _2091;
    end
    assign _2096 = { gnd,
                     _2094,
                     _1471 };
    assign _2097 = _2096[18:18];
    assign _2098 = ~ _2097;
    assign _2100 = { _2098,
                     _2099 };
    assign _2105 = _2100 < _2104;
    assign _6104 = _2105 | _2112;
    assign _6105 = _2088 & _6104;
    assign _6110 = _6105 ? _6109 : _6108;
    assign _6112 = _3871 ? _1259 : _6110;
    assign _234 = _6112;
    always @(posedge _368) begin
        if (_366)
            g_hoff <= _1259;
        else
            g_hoff <= _234;
    end
    assign _2046 = g_hoff & _2045;
    assign _2062 = _2046 ? _2061 : _2060;
    assign _2068 = { _2062,
                     _2067,
                     vdd };
    assign _2069 = _2068[18:18];
    assign _2070 = ~ _2069;
    assign _2072 = { _2070,
                     _2071 };
    assign _2027 = _2024[17:0];
    assign _2020 = { _1267,
                     _2012 };
    assign _6120 = _303[0:0];
    assign _6121 = ~ _6120;
    assign _6116 = _1528[4:0];
    assign _6118 = _6116 == _2875;
    assign _6113 = _1528[5:5];
    assign _6115 = _6113 == _1259;
    assign _6119 = _6115 & _6118;
    assign _6122 = _6119 & _6121;
    assign _6123 = _6122 ? _1458 : _2011;
    assign _6124 = _4086 ? _6123 : _2011;
    assign _235 = _6124;
    always @(posedge _368) begin
        if (_366)
            _2011 <= _1480;
        else
            _2011 <= _235;
    end
    assign _6132 = _303[0:0];
    assign _6133 = ~ _6132;
    assign _6128 = _1528[4:0];
    assign _6130 = _6128 == _2881;
    assign _6125 = _1528[5:5];
    assign _6127 = _6125 == _1259;
    assign _6131 = _6127 & _6130;
    assign _6134 = _6131 & _6133;
    assign _6135 = _6134 ? _1458 : _2008;
    assign _6136 = _4086 ? _6135 : _2008;
    assign _236 = _6136;
    always @(posedge _368) begin
        if (_366)
            _2008 <= _1480;
        else
            _2008 <= _236;
    end
    assign _2012 = { _2008,
                     _2011 };
    assign _2013 = _2012[15:1];
    assign _2014 = { _1259,
                     _2013 };
    assign _2015 = { _1267,
                     _2014 };
    assign _2016 = _2015[16:0];
    assign _2018 = { _2016,
                     _2720 };
    assign _2021 = _2018 - _2020;
    always @(posedge _368) begin
        if (_366)
            _2024 <= _1709;
        else
            _2024 <= _2021;
    end
    assign _2025 = _2024[18:18];
    assign _2026 = ~ _2025;
    assign _2028 = { _2026,
                     _2027 };
    assign _2073 = _2028 < _2072;
    assign _2087 = _2073 & _2086;
    assign _783 = g_mode_0 == _1530;
    assign _2002 = _1963 | _783;
    assign _2001 = _1992 & _1997;
    assign _2003 = _2001 & _2002;
    assign _2088 = _2003 & _2087;
    assign _2106 = _2088 & _2105;
    assign _2108 = _2106 & _2107;
    assign _2234 = ~ _2108;
    assign _2236 = _2234 & _2235;
    assign _2239 = _2236 & _2238;
    assign _1995 = _1966[4:3];
    assign _1997 = _1995 == _1472;
    assign _1998 = ~ _1997;
    assign _1999 = _1994 | _1998;
    assign _1991 = ~ _1969;
    always @(posedge _368) begin
        if (_366)
            _1988 <= _1259;
        else
            _1988 <= _1985;
    end
    assign _1981 = _395[7:7];
    assign _1980 = _395[6:6];
    assign _1979 = _395[5:5];
    assign _1978 = _395[4:4];
    assign _1977 = _395[3:3];
    assign _1976 = _395[2:2];
    assign _1975 = _395[1:1];
    assign _1974 = _395[0:0];
    assign _6144 = _303[0:0];
    assign _6145 = ~ _6144;
    assign _6140 = _1528[4:0];
    assign _6142 = _6140 == _2899;
    assign _6137 = _1528[5:5];
    assign _6139 = _6137 == _1259;
    assign _6143 = _6139 & _6142;
    assign _6146 = _6143 & _6145;
    assign _6147 = _6146 ? _1458 : _1972;
    assign _6148 = _4086 ? _6147 : _1972;
    assign _237 = _6148;
    always @(posedge _368) begin
        if (_366)
            _1972 <= _1480;
        else
            _1972 <= _237;
    end
    assign _1973 = _1972[5:3];
    always @* begin
        case (_1973)
        0:
            _1982 <= _1974;
        1:
            _1982 <= _1975;
        2:
            _1982 <= _1976;
        3:
            _1982 <= _1977;
        4:
            _1982 <= _1978;
        5:
            _1982 <= _1979;
        6:
            _1982 <= _1980;
        default:
            _1982 <= _1981;
        endcase
    end
    always @(posedge _368) begin
        if (_366)
            _1985 <= _1259;
        else
            _1985 <= _1982;
    end
    assign _1989 = _1985 ^ _1988;
    assign _1990 = _1967 & _1989;
    assign _1992 = _1990 & _1991;
    assign _2000 = _1992 & _1999;
    assign _2240 = _2000 ? vdd : _2239;
    assign _1969 = _1966[1:1];
    assign _2241 = _1969 ? _2159 : _2240;
    assign _2232 = ~ _1967;
    assign _6387 = ~ _2305;
    assign _2430 = f_pkt_tx_req0 | _2429;
    assign _6219 = _1922 == _1472;
    assign _6220 = f_rmw_go & _6219;
    assign _6216 = ~ _6195;
    assign _6217 = f_pkt_gh & _6216;
    assign _6221 = _6217 | _6220;
    assign _6223 = _6221 ? _1259 : _2467;
    assign _1579 = ~ f_sweeping;
    assign _6174 = 12'b000000000001;
    assign _6175 = _6158 + _6174;
    assign _6176 = _6173 ? _6175 : _6164;
    assign _6177 = _3994 ? _6176 : _6164;
    assign _6163 = _6161 + _6174;
    assign _6164 = _6155 ? _6163 : _6158;
    assign _6178 = _3989 ? _6177 : _6164;
    assign _238 = _6178;
    always @(posedge _368) begin
        if (_366)
            _6158 <= _1487;
        else
            _6158 <= _238;
    end
    assign _6182 = _6173 ? _6158 : _6181;
    assign _6183 = _3994 ? _6182 : _6181;
    assign _6159 = _1528[15:8];
    assign _6160 = { _6159,
                     _1458 };
    assign _6161 = _6160[11:0];
    assign _6179 = _1528[11:0];
    assign _6180 = _1553 ? _6179 : _1566;
    assign _6181 = _6155 ? _6161 : _6180;
    assign _6184 = _3989 ? _6183 : _6181;
    assign _239 = _6184;
    always @(posedge _368) begin
        if (_366)
            _1566 <= _1487;
        else
            _1566 <= _239;
    end
    assign _1567 = { gnd,
                     _1566 };
    assign _1573 = _1567 < _1572;
    assign _1574 = _1563 & _1573;
    assign _6190 = _6173 ? _1259 : _6188;
    assign _6191 = _3994 ? _6190 : _6188;
    assign _6186 = _1553 ? _3843 : _1563;
    assign _6188 = _6155 ? _1259 : _6186;
    assign _6192 = _3989 ? _6191 : _6188;
    assign _240 = _6192;
    always @(posedge _368) begin
        if (_366)
            _1563 <= _1259;
        else
            _1563 <= _240;
    end
    assign _6196 = _1580 ? _1563 : _6195;
    assign _241 = _6196;
    always @(posedge _368) begin
        if (_366)
            _6195 <= _1259;
        else
            _6195 <= _241;
    end
    assign _6197 = ~ _6195;
    assign _6198 = f_pkt_gh & _6197;
    assign _242 = _6198;
    always @(posedge _368) begin
        if (_366)
            _2822 <= _1259;
        else
            _2822 <= _242;
    end
    assign _6199 = _2467 | _2822;
    assign _243 = _6199;
    assign _1575 = _243 | _1574;
    assign _1576 = _1560 & _1575;
    assign _1577 = ~ _1576;
    assign _6203 = _1434 ? _1259 : _6201;
    assign _6204 = _3994 ? _6203 : _6201;
    assign _6201 = _6155 ? _3843 : _6171;
    assign _6205 = _3989 ? _6204 : _6201;
    assign _244 = _6205;
    always @(posedge _368) begin
        if (_366)
            _6171 <= _1259;
        else
            _6171 <= _244;
    end
    assign _6172 = ~ _6171;
    assign _6167 = _1442 == _3604;
    assign _6165 = _1434 & _1439;
    assign _6168 = _6165 & _6167;
    assign _6173 = _6168 & _6172;
    assign _6212 = _6173 ? _3843 : _6210;
    assign _6213 = _3994 ? _6212 : _6210;
    assign _1552 = _1442 == _3604;
    assign _1553 = _1441 & _1552;
    assign _6208 = _1553 ? _3843 : _1259;
    assign _6154 = _1442 == _3604;
    assign _6150 = _1432 == _1472;
    assign _6151 = _1429 & _6150;
    assign _6152 = _6151 & _1439;
    assign _6155 = _6152 & _6154;
    assign _6210 = _6155 ? _3843 : _6208;
    assign _6214 = _3989 ? _6213 : _6210;
    assign _245 = _6214;
    always @(posedge _368) begin
        if (_366)
            _1560 <= _1259;
        else
            _1560 <= _245;
    end
    assign _1578 = _1560 & _1577;
    assign _1580 = _1578 & _1579;
    assign _6225 = _1580 ? _3843 : _6223;
    assign _6227 = f_spec_we ? _1259 : _6225;
    assign _246 = _6227;
    always @(posedge _368) begin
        if (_366)
            _2467 <= _1259;
        else
            _2467 <= _246;
    end
    assign _2462 = f_pkt_tx_req1 | _2455;
    assign _2463 = ~ _2462;
    assign _2459 = f_pkt_tx_req0 | _2429;
    assign _2460 = ~ _2459;
    assign _2461 = _2408 & _2460;
    assign _2464 = _2461 & _2463;
    assign f_pkt_gh = _2464 & _2467;
    assign _6367 = f_pkt_gh & _6195;
    assign _6365 = f_pkt_g1 & _2455;
    assign _6359 = f_pkt_wr0 ? _1259 : f_pkt_wv0;
    assign _2454 = _1855 & _1593;
    assign _2455 = _2454 & f_pkt_wv1;
    assign _1951 = f_pkt_addr1 < _1572;
    assign _1952 = ~ _1951;
    assign _1946 = { gnd,
                     _1930 };
    assign _6235 = _303[1:1];
    assign _6236 = ~ _6235;
    assign _6231 = _1528[4:0];
    assign _6233 = _6231 == _3019;
    assign _6228 = _1528[5:5];
    assign _6230 = _6228 == _3843;
    assign _6234 = _6230 & _6233;
    assign _6237 = _6234 & _6236;
    assign _6238 = _6237 ? _1458 : _1942;
    assign _6239 = _4086 ? _6238 : _1942;
    assign _247 = _6239;
    always @(posedge _368) begin
        if (_366)
            _1942 <= _1480;
        else
            _1942 <= _247;
    end
    assign _6247 = _303[1:1];
    assign _6248 = ~ _6247;
    assign _6243 = _1528[4:0];
    assign _6245 = _6243 == _3025;
    assign _6240 = _1528[5:5];
    assign _6242 = _6240 == _3843;
    assign _6246 = _6242 & _6245;
    assign _6249 = _6246 & _6248;
    assign _6250 = _6249 ? _1458 : _1939;
    assign _6251 = _4086 ? _6250 : _1939;
    assign _248 = _6251;
    always @(posedge _368) begin
        if (_366)
            _1939 <= _1480;
        else
            _1939 <= _248;
    end
    assign _1943 = { _1939,
                     _1942 };
    assign _1944 = _1943[11:0];
    assign _1945 = { gnd,
                     _1944 };
    assign f_pkt_addr1 = _1945 + _1946;
    assign _1948 = f_pkt_addr1[12:12];
    assign _1949 = ~ _1948;
    assign _6259 = _303[1:1];
    assign _6260 = ~ _6259;
    assign _6255 = _1528[4:0];
    assign _6257 = _6255 == _3031;
    assign _6252 = _1528[5:5];
    assign _6254 = _6252 == _3843;
    assign _6258 = _6254 & _6257;
    assign _6261 = _6258 & _6260;
    assign _6262 = _6261 ? _1458 : _1933;
    assign _6263 = _4086 ? _6262 : _1933;
    assign _249 = _6263;
    always @(posedge _368) begin
        if (_366)
            _1933 <= _1480;
        else
            _1933 <= _249;
    end
    assign _1934 = { _1854,
                     _1933 };
    assign _1935 = _1934[11:0];
    assign _6277 = _1930 + _6174;
    assign _6274 = _1930 + _6174;
    assign _6272 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6275 = _6272 ? _6274 : _1930;
    assign _1924 = _1922 == _1471;
    assign f_pkt_wr1 = f_rmw_go & _1924;
    assign _6265 = f_pkt_wr1 ? _1259 : f_pkt_wv1;
    assign _6267 = f_pkt_acc1 ? _3843 : _6265;
    assign _6269 = f_spec_we ? _1259 : _6267;
    assign _250 = _6269;
    always @(posedge _368) begin
        if (_366)
            f_pkt_wv1 <= _1259;
        else
            f_pkt_wv1 <= _250;
    end
    assign _1903 = ~ f_pkt_wv1;
    assign _1926 = _1903 | f_pkt_wr1;
    assign _1898 = _1855 & _1593;
    assign _1892 = ~ g_rx_push;
    assign _1886 = g_bitpos_0 + _3568;
    assign _1881 = ~ _1803;
    assign g_tx_bit_0 = _1871 & _1879;
    assign _1882 = g_tx_bit_0 & _1881;
    assign _1883 = _1882 & g_data_left_0;
    assign _1884 = _1839 | _1883;
    assign _1887 = _1884 ? _1886 : g_bitpos_0;
    assign _1889 = _1887 == _1267;
    assign _1890 = ~ _1889;
    assign _1851 = _1850 & _1593;
    assign _1891 = _1851 & _1890;
    assign _1893 = _1891 & _1892;
    always @(posedge _368) begin
        if (_366)
            _1896 <= _1259;
        else
            _1896 <= _1893;
    end
    assign _1844 = g_bitpos_0 == _3604;
    assign g_rx_push = _1839 & _1844;
    always @(posedge _368) begin
        if (_366)
            g_push_r <= _1259;
        else
            g_push_r <= g_rx_push;
    end
    assign _1897 = g_push_r | _1896;
    assign f_pkt_push1 = _1897 & _1898;
    assign _1927 = f_pkt_push1 & _1926;
    assign f_pkt_acc1 = _1927 & _1953;
    assign _6278 = f_pkt_acc1 ? _6277 : _6275;
    assign _6280 = _6271 ? _1487 : _6278;
    assign _251 = _6280;
    always @(posedge _368) begin
        if (_366)
            _1930 <= _1487;
        else
            _1930 <= _251;
    end
    assign _1936 = _1930 < _1935;
    assign _1950 = _1936 & _1949;
    assign _1953 = _1950 & _1952;
    assign _6287 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6289 = _6271 ? _1259 : _6287;
    assign _6291 = _6286 ? _1259 : _6289;
    assign _252 = _6291;
    always @(posedge _368) begin
        if (_366)
            _2450 <= _1259;
        else
            _2450 <= _252;
    end
    assign _2451 = ~ _2450;
    assign _2446 = ~ _2445;
    assign _6293 = _6271 ? _3843 : _2439;
    assign _6295 = _6286 ? _1259 : _6293;
    assign _253 = _6295;
    always @(posedge _368) begin
        if (_366)
            _2439 <= _1259;
        else
            _2439 <= _253;
    end
    assign _2435 = ~ _1593;
    assign _2436 = _1855 & _2435;
    assign _2440 = _2436 & _2439;
    assign _2442 = _2440 & _2441;
    assign _2447 = _2442 & _2446;
    assign _2452 = _2447 & _2451;
    assign f_pkt_tx_req1 = _2452 & _1953;
    assign _2456 = f_pkt_tx_req1 | _2455;
    assign _2303 = f_pkt_addr0 < _1572;
    assign _2304 = ~ _2303;
    assign _2298 = { gnd,
                     _2282 };
    assign _6303 = _303[0:0];
    assign _6304 = ~ _6303;
    assign _6299 = _1528[4:0];
    assign _6301 = _6299 == _3019;
    assign _6296 = _1528[5:5];
    assign _6298 = _6296 == _1259;
    assign _6302 = _6298 & _6301;
    assign _6305 = _6302 & _6304;
    assign _6306 = _6305 ? _1458 : _2294;
    assign _6307 = _4086 ? _6306 : _2294;
    assign _254 = _6307;
    always @(posedge _368) begin
        if (_366)
            _2294 <= _1480;
        else
            _2294 <= _254;
    end
    assign _6315 = _303[0:0];
    assign _6316 = ~ _6315;
    assign _6311 = _1528[4:0];
    assign _6313 = _6311 == _3025;
    assign _6308 = _1528[5:5];
    assign _6310 = _6308 == _1259;
    assign _6314 = _6310 & _6313;
    assign _6317 = _6314 & _6316;
    assign _6318 = _6317 ? _1458 : _2291;
    assign _6319 = _4086 ? _6318 : _2291;
    assign _255 = _6319;
    always @(posedge _368) begin
        if (_366)
            _2291 <= _1480;
        else
            _2291 <= _255;
    end
    assign _2295 = { _2291,
                     _2294 };
    assign _2296 = _2295[11:0];
    assign _2297 = { gnd,
                     _2296 };
    assign f_pkt_addr0 = _2297 + _2298;
    assign _2300 = f_pkt_addr0[12:12];
    assign _2301 = ~ _2300;
    assign _6327 = _303[0:0];
    assign _6328 = ~ _6327;
    assign _6323 = _1528[4:0];
    assign _6325 = _6323 == _3031;
    assign _6320 = _1528[5:5];
    assign _6322 = _6320 == _1259;
    assign _6326 = _6322 & _6325;
    assign _6329 = _6326 & _6328;
    assign _6330 = _6329 ? _1458 : _2285;
    assign _6331 = _4086 ? _6330 : _2285;
    assign _256 = _6331;
    always @(posedge _368) begin
        if (_366)
            _2285 <= _1480;
        else
            _2285 <= _256;
    end
    assign _2286 = { _2225,
                     _2285 };
    assign _2287 = _2286[11:0];
    assign _6339 = _2282 + _6174;
    assign _6336 = _2282 + _6174;
    assign _6334 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6337 = _6334 ? _6336 : _2282;
    assign _6340 = f_pkt_acc0 ? _6339 : _6337;
    assign _6342 = _6333 ? _1487 : _6340;
    assign _257 = _6342;
    always @(posedge _368) begin
        if (_366)
            _2282 <= _1487;
        else
            _2282 <= _257;
    end
    assign _2288 = _2282 < _2287;
    assign _2302 = _2288 & _2301;
    assign _2305 = _2302 & _2304;
    assign _2425 = ~ _2424;
    assign _2420 = ~ _2419;
    assign _2415 = _1994 | _1963;
    assign _6350 = _6333 ? _3843 : _2413;
    assign _6352 = _6348 ? _1259 : _6350;
    assign _258 = _6352;
    always @(posedge _368) begin
        if (_366)
            _2413 <= _1259;
        else
            _2413 <= _258;
    end
    assign _2409 = ~ _1967;
    assign _2410 = _2226 & _2409;
    assign _2414 = _2410 & _2413;
    assign _2416 = _2414 & _2415;
    assign _2421 = _2416 & _2420;
    assign _2426 = _2421 & _2425;
    assign f_pkt_tx_req0 = _2426 & _2305;
    assign _2432 = f_pkt_tx_req0 | _2429;
    assign _2433 = ~ _2432;
    assign _2434 = _2408 & _2433;
    assign f_pkt_g1 = _2434 & _2456;
    assign _6355 = f_pkt_g1 ? _1471 : _1472;
    assign _6357 = f_pkt_g0 ? _2720 : _6355;
    assign _259 = _6357;
    always @(posedge _368) begin
        if (_366)
            _1922 <= _2720;
        else
            _1922 <= _259;
    end
    assign _2276 = _1922 == _2720;
    assign _1918 = ~ _1917;
    assign f_rmw_go = _1906 & _1918;
    assign f_pkt_wr0 = f_rmw_go & _2276;
    assign _2274 = ~ f_pkt_wv0;
    assign _2278 = _2274 | f_pkt_wr0;
    assign _2269 = _2226 & _1967;
    assign f_pkt_push0 = _2268 & _2269;
    assign _2279 = f_pkt_push0 & _2278;
    assign f_pkt_acc0 = _2279 & _2305;
    assign _6361 = f_pkt_acc0 ? _3843 : _6359;
    assign _6363 = f_spec_we ? _1259 : _6361;
    assign _260 = _6363;
    always @(posedge _368) begin
        if (_366)
            f_pkt_wv0 <= _1259;
        else
            f_pkt_wv0 <= _260;
    end
    assign _2428 = _2226 & _1967;
    assign _2429 = _2428 & f_pkt_wv0;
    assign _6364 = f_pkt_g0 & _2429;
    assign _6366 = _6364 | _6365;
    assign _6368 = _6366 | _6367;
    assign _6370 = f_spec_we ? _1259 : _6368;
    assign _261 = _6370;
    always @(posedge _368) begin
        if (_366)
            _1906 <= _1259;
        else
            _1906 <= _261;
    end
    assign _2407 = ~ _1906;
    assign _1908 = f_beat < _3586;
    assign f_fetch_rd = f_in_fetch & _1908;
    assign _1910 = f_fetch_rd | f_sweeping;
    assign _1917 = _1910 | f_store_we;
    assign _2406 = ~ _1917;
    assign _2408 = _2406 & _2407;
    assign f_pkt_g0 = _2408 & _2430;
    assign _6371 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6373 = _6333 ? _1259 : _6371;
    assign _6375 = _6348 ? _1259 : _6373;
    assign _262 = _6375;
    always @(posedge _368) begin
        if (_366)
            _2424 <= _1259;
        else
            _2424 <= _262;
    end
    assign _6380 = _2424 ? _3843 : _2419;
    assign _6376 = ~ _1967;
    assign _6377 = _2226 & _6376;
    assign _6378 = _6377 & _3817;
    assign _6382 = _6378 ? _1259 : _6380;
    assign _6333 = _305 == _3568;
    assign _6384 = _6333 ? _1259 : _6382;
    assign _6346 = _305 == _3586;
    assign _6344 = _305 == _3574;
    assign _6347 = _6344 | _6346;
    assign _6348 = _6347 | _2518;
    assign _6386 = _6348 ? _1259 : _6384;
    assign _263 = _6386;
    always @(posedge _368) begin
        if (_366)
            _2419 <= _1259;
        else
            _2419 <= _263;
    end
    assign _6388 = _2419 | _6387;
    assign _264 = _6388;
    assign _2227 = ~ _1967;
    assign _6396 = _303[0:0];
    assign _6397 = ~ _6396;
    assign _6392 = _1528[4:0];
    assign _6394 = _6392 == _3037;
    assign _6389 = _1528[5:5];
    assign _6391 = _6389 == _1259;
    assign _6395 = _6391 & _6394;
    assign _6398 = _6395 & _6397;
    assign _6399 = _6398 ? _1458 : _2225;
    assign _6400 = _4086 ? _6399 : _2225;
    assign _265 = _6400;
    always @(posedge _368) begin
        if (_366)
            _2225 <= _1480;
        else
            _2225 <= _265;
    end
    assign _2226 = _2225[7:7];
    assign _2228 = _2226 & _2227;
    assign _1994 = g_mode_0 == _1471;
    assign _2229 = _1994 & _2228;
    assign _2230 = _2229 & _264;
    assign _2231 = _1963 | _2230;
    assign _2233 = _2231 & _2232;
    assign _2242 = _2233 & _2241;
    assign _3811 = _2242 & _3810;
    assign _3817 = _3811 & _3816;
    assign _3821 = _3817 & _3820;
    assign _3838 = _3821 | _3837;
    assign _3803 = f_a_tx_op == _1472;
    assign _3801 = f_a_tx_op == _1471;
    assign _3804 = _3801 | _3803;
    assign _6401 = f_act_en & _3804;
    assign _6402 = _6401 | _3838;
    assign _266 = _6402;
    assign _6404 = _266 & _6403;
    assign _6407 = _6404 ? _6406 : _4353;
    assign _267 = _6407;
    always @(posedge _368) begin
        if (_366)
            _4353 <= _2875;
        else
            _4353 <= _267;
    end
    always @* begin
        case (_4353)
        0:
            _4563 <= _4376;
        1:
            _4563 <= _4382;
        2:
            _4563 <= _4388;
        3:
            _4563 <= _4394;
        4:
            _4563 <= _4400;
        5:
            _4563 <= _4406;
        6:
            _4563 <= _4412;
        7:
            _4563 <= _4418;
        8:
            _4563 <= _4424;
        9:
            _4563 <= _4430;
        10:
            _4563 <= _4436;
        11:
            _4563 <= _4442;
        12:
            _4563 <= _4448;
        13:
            _4563 <= _4454;
        14:
            _4563 <= _4460;
        15:
            _4563 <= _4466;
        16:
            _4563 <= _4472;
        17:
            _4563 <= _4478;
        18:
            _4563 <= _4484;
        19:
            _4563 <= _4490;
        20:
            _4563 <= _4496;
        21:
            _4563 <= _4502;
        22:
            _4563 <= _4508;
        23:
            _4563 <= _4514;
        24:
            _4563 <= _4520;
        25:
            _4563 <= _4526;
        26:
            _4563 <= _4532;
        27:
            _4563 <= _4538;
        28:
            _4563 <= _4544;
        29:
            _4563 <= _4550;
        30:
            _4563 <= _4556;
        default:
            _4563 <= _4562;
        endcase
    end
    assign _4564 = _4563[7:0];
    assign _5241 = ~ _1593;
    assign _5242 = _1855 & _5241;
    assign _5243 = _5242 ? _178 : _4564;
    assign _268 = _2445;
    assign _3830 = ~ _268;
    assign _3828 = ~ _1593;
    assign _3829 = _1855 & _3828;
    assign _3831 = _3829 ? _3830 : f_tx_empty;
    assign _5245 = _3831 ? _1478 : _5243;
    assign _6414 = g_byte_0[7:1];
    assign _6415 = { _3967,
                     _6414 };
    assign _6412 = g_byte_0[6:0];
    assign _6413 = { _6412,
                     _3967 };
    assign _6416 = _5240 ? _6415 : _6413;
    assign _6417 = _1839 ? _6416 : _6411;
    assign _6418 = _1826 ? _6417 : _6411;
    assign _6419 = _1804 ? _6418 : _6411;
    assign _6420 = _3976 ? _6411 : _6419;
    assign _6408 = g_data_left_0 ? _5246 : g_byte_0;
    assign _6409 = _1803 ? g_byte_0 : _6408;
    assign _6410 = _1879 ? _6409 : g_byte_0;
    assign _6411 = _1871 ? _6410 : g_byte_0;
    assign _6421 = _1790 ? _6420 : _6411;
    assign _269 = _6421;
    always @(posedge _368) begin
        if (_366)
            g_byte_0 <= _1480;
        else
            g_byte_0 <= _269;
    end
    assign _5246 = _3826 ? _5245 : g_byte_0;
    assign _5247 = _5246[0:0];
    assign _5255 = { _5247,
                     _5248,
                     _5249,
                     _5250,
                     _5251,
                     _5252,
                     _5253,
                     _5254 };
    assign _5240 = _1592[5:5];
    assign _5256 = _5240 ? _5246 : _5255;
    assign _5257 = _5256[0:0];
    assign _6429 = g_bitpos_0 + _3568;
    assign _1835 = _1834[5:0];
    assign _1831 = g_cnt_0[5:0];
    assign _1836 = _1831 < _1835;
    assign _1837 = ~ _1836;
    assign _1827 = g_cnt_0[15:6];
    assign _1829 = _1827 == _1271;
    assign _1830 = ~ _1829;
    assign _1838 = _1830 | _1837;
    assign _1839 = _1826 & _1838;
    assign _6430 = _1839 ? _6429 : _6427;
    assign _6431 = _1826 ? _6430 : _6427;
    assign _6432 = _1804 ? _6431 : _6427;
    assign _6433 = _3976 ? _6427 : _6432;
    assign _6423 = g_bitpos_0 + _3568;
    assign _6424 = g_data_left_0 ? _6423 : g_bitpos_0;
    assign _6425 = _1803 ? g_bitpos_0 : _6424;
    assign _6426 = _1879 ? _6425 : g_bitpos_0;
    assign _6427 = _1871 ? _6426 : g_bitpos_0;
    assign _6434 = _1790 ? _6433 : _6427;
    assign _6436 = _3928 ? _1267 : _6434;
    assign _270 = _6436;
    always @(posedge _368) begin
        if (_366)
            g_bitpos_0 <= _1267;
        else
            g_bitpos_0 <= _270;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5265 <= _5257;
        1:
            _5265 <= _5258;
        2:
            _5265 <= _5259;
        3:
            _5265 <= _5260;
        4:
            _5265 <= _5261;
        5:
            _5265 <= _5262;
        6:
            _5265 <= _5263;
        default:
            _5265 <= _5264;
        endcase
    end
    assign _4877 = _1592[7:7];
    assign _6447 = _303[1:1];
    assign _6448 = ~ _6447;
    assign _6443 = _1528[4:0];
    assign _6445 = _6443 == _2947;
    assign _6440 = _1528[5:5];
    assign _6442 = _6440 == _3843;
    assign _6446 = _6442 & _6445;
    assign _6449 = _6446 & _6448;
    assign _6450 = _6449 ? _1458 : _6439;
    assign _6451 = _4086 ? _6450 : _6439;
    assign _271 = _6451;
    always @(posedge _368) begin
        if (_366)
            _6439 <= _1480;
        else
            _6439 <= _271;
    end
    assign _6462 = _303[1:1];
    assign _6463 = ~ _6462;
    assign _6458 = _1528[4:0];
    assign _6460 = _6458 == _2953;
    assign _6455 = _1528[5:5];
    assign _6457 = _6455 == _3843;
    assign _6461 = _6457 & _6460;
    assign _6464 = _6461 & _6463;
    assign _6465 = _6464 ? _1458 : _6454;
    assign _6466 = _4086 ? _6465 : _6454;
    assign _272 = _6466;
    always @(posedge _368) begin
        if (_366)
            _6454 <= _1480;
        else
            _6454 <= _272;
    end
    assign _6477 = _303[1:1];
    assign _6478 = ~ _6477;
    assign _6473 = _1528[4:0];
    assign _6475 = _6473 == _2959;
    assign _6470 = _1528[5:5];
    assign _6472 = _6470 == _3843;
    assign _6476 = _6472 & _6475;
    assign _6479 = _6476 & _6478;
    assign _6480 = _6479 ? _1458 : _6469;
    assign _6481 = _4086 ? _6480 : _6469;
    assign _273 = _6481;
    always @(posedge _368) begin
        if (_366)
            _6469 <= _1480;
        else
            _6469 <= _273;
    end
    assign _6492 = _303[1:1];
    assign _6493 = ~ _6492;
    assign _6488 = _1528[4:0];
    assign _6490 = _6488 == _2965;
    assign _6485 = _1528[5:5];
    assign _6487 = _6485 == _3843;
    assign _6491 = _6487 & _6490;
    assign _6494 = _6491 & _6493;
    assign _6495 = _6494 ? _1458 : _6484;
    assign _6496 = _4086 ? _6495 : _6484;
    assign _274 = _6496;
    always @(posedge _368) begin
        if (_366)
            _6484 <= _1480;
        else
            _6484 <= _274;
    end
    assign _6657 = { _6484,
                     _6469,
                     _6454,
                     _6439 };
    assign _6650 = g_crc_0[30:0];
    assign _6652 = { _6650,
                     _1259 };
    assign _6643 = g_crc_0[31:31];
    assign _6644 = _3967 ^ _6643;
    assign _6646 = _6644 ? _6623 : _1447;
    assign _6640 = g_crc_0[30:0];
    assign _6642 = { _6640,
                     _1259 };
    assign _6647 = _6642 ^ _6646;
    assign _6504 = _303[1:1];
    assign _6505 = ~ _6504;
    assign _6500 = _1528[4:0];
    assign _6502 = _6500 == _3007;
    assign _6497 = _1528[5:5];
    assign _6499 = _6497 == _3843;
    assign _6503 = _6499 & _6502;
    assign _6506 = _6503 & _6505;
    assign _6507 = _6506 ? _1458 : _5428;
    assign _6508 = _4086 ? _6507 : _5428;
    assign _275 = _6508;
    always @(posedge _368) begin
        if (_366)
            _5428 <= _1480;
        else
            _5428 <= _275;
    end
    assign _5429 = _5428[5:0];
    assign _6636 = g_cnt_0[5:0];
    assign _6637 = _6636 < _5429;
    assign _6638 = ~ _6637;
    assign _6631 = g_cnt_0[15:6];
    assign _6633 = _6631 == _1271;
    assign _6634 = ~ _6633;
    assign _6516 = _303[1:1];
    assign _6517 = ~ _6516;
    assign _6512 = _1528[4:0];
    assign _6514 = _6512 == _2917;
    assign _6509 = _1528[5:5];
    assign _6511 = _6509 == _3843;
    assign _6515 = _6511 & _6514;
    assign _6518 = _6515 & _6517;
    assign _6519 = _6518 ? _1458 : _1834;
    assign _6520 = _4086 ? _6519 : _1834;
    assign _276 = _6520;
    always @(posedge _368) begin
        if (_366)
            _1834 <= _1480;
        else
            _1834 <= _276;
    end
    assign _4777 = _1834[6:6];
    assign _6630 = ~ _4777;
    assign _6635 = _6630 | _6634;
    assign _6639 = _6635 | _6638;
    assign _6648 = _6639 ? _6647 : _6629;
    assign _1805 = _1790 & _1804;
    assign _1826 = _1805 & g_data_left_0;
    assign _6649 = _1826 ? _6648 : _6629;
    assign _6531 = _303[1:1];
    assign _6532 = ~ _6531;
    assign _6527 = _1528[4:0];
    assign _6529 = _6527 == _2911;
    assign _6524 = _1528[5:5];
    assign _6526 = _6524 == _3843;
    assign _6530 = _6526 & _6529;
    assign _6533 = _6530 & _6532;
    assign _6534 = _6533 ? _1458 : _6523;
    assign _6535 = _4086 ? _6534 : _6523;
    assign _277 = _6535;
    always @(posedge _368) begin
        if (_366)
            _6523 <= _1480;
        else
            _6523 <= _277;
    end
    assign _6550 = _6523[5:0];
    assign _6545 = g_left_0 - _4896;
    assign _6546 = _4872 ? _6545 : _6543;
    assign _6547 = _1804 ? _6546 : _6543;
    assign _6548 = _3976 ? _6543 : _6547;
    assign _6539 = g_left_0 - _4896;
    assign _6540 = g_data_left_0 ? g_left_0 : _6539;
    assign _6541 = _1803 ? g_left_0 : _6540;
    assign _6542 = _1879 ? _6541 : g_left_0;
    assign _6543 = _1871 ? _6542 : g_left_0;
    assign _6549 = _1790 ? _6548 : _6543;
    assign _6551 = _6537 ? _6550 : _6549;
    assign _6553 = _3928 ? _2792 : _6551;
    assign _278 = _6553;
    always @(posedge _368) begin
        if (_366)
            g_left_0 <= _2792;
        else
            g_left_0 <= _278;
    end
    assign _1877 = g_left_0 == _2792;
    assign _1878 = ~ _1877;
    assign _4870 = ~ g_data_left_0;
    assign _4869 = _1790 & _1804;
    assign _4871 = _4869 & _4870;
    assign _4872 = _4871 & _1878;
    assign _6653 = _4872 ? _6652 : _6649;
    assign _1804 = ~ _1803;
    assign _6654 = _1804 ? _6653 : _6629;
    assign _6655 = _3976 ? _6629 : _6654;
    assign _6564 = _303[1:1];
    assign _6565 = ~ _6564;
    assign _6560 = _1528[4:0];
    assign _6562 = _6560 == _2923;
    assign _6557 = _1528[5:5];
    assign _6559 = _6557 == _3843;
    assign _6563 = _6559 & _6562;
    assign _6566 = _6563 & _6565;
    assign _6567 = _6566 ? _1458 : _6556;
    assign _6568 = _4086 ? _6567 : _6556;
    assign _279 = _6568;
    always @(posedge _368) begin
        if (_366)
            _6556 <= _1480;
        else
            _6556 <= _279;
    end
    assign _6579 = _303[1:1];
    assign _6580 = ~ _6579;
    assign _6575 = _1528[4:0];
    assign _6577 = _6575 == _2929;
    assign _6572 = _1528[5:5];
    assign _6574 = _6572 == _3843;
    assign _6578 = _6574 & _6577;
    assign _6581 = _6578 & _6580;
    assign _6582 = _6581 ? _1458 : _6571;
    assign _6583 = _4086 ? _6582 : _6571;
    assign _280 = _6583;
    always @(posedge _368) begin
        if (_366)
            _6571 <= _1480;
        else
            _6571 <= _280;
    end
    assign _6594 = _303[1:1];
    assign _6595 = ~ _6594;
    assign _6590 = _1528[4:0];
    assign _6592 = _6590 == _2935;
    assign _6587 = _1528[5:5];
    assign _6589 = _6587 == _3843;
    assign _6593 = _6589 & _6592;
    assign _6596 = _6593 & _6595;
    assign _6597 = _6596 ? _1458 : _6586;
    assign _6598 = _4086 ? _6597 : _6586;
    assign _281 = _6598;
    always @(posedge _368) begin
        if (_366)
            _6586 <= _1480;
        else
            _6586 <= _281;
    end
    assign _6609 = _303[1:1];
    assign _6610 = ~ _6609;
    assign _6605 = _1528[4:0];
    assign _6607 = _6605 == _2941;
    assign _6602 = _1528[5:5];
    assign _6604 = _6602 == _3843;
    assign _6608 = _6604 & _6607;
    assign _6611 = _6608 & _6610;
    assign _6612 = _6611 ? _1458 : _6601;
    assign _6613 = _4086 ? _6612 : _6601;
    assign _282 = _6613;
    always @(posedge _368) begin
        if (_366)
            _6601 <= _1480;
        else
            _6601 <= _282;
    end
    assign _6623 = { _6601,
                     _6586,
                     _6571,
                     _6556 };
    assign _6620 = g_crc_0[31:31];
    assign _6621 = _5267 ^ _6620;
    assign _6624 = _6621 ? _6623 : _1447;
    assign _6617 = g_crc_0[30:0];
    assign _6619 = { _6617,
                     _1259 };
    assign _6625 = _6619 ^ _6624;
    assign _6614 = g_crc_0[30:0];
    assign _6616 = { _6614,
                     _1259 };
    assign _6626 = g_data_left_0 ? _6625 : _6616;
    assign _6627 = _1803 ? g_crc_0 : _6626;
    assign _6628 = _1879 ? _6627 : g_crc_0;
    assign _6629 = _1871 ? _6628 : g_crc_0;
    assign _6656 = _1790 ? _6655 : _6629;
    assign _6658 = _3928 ? _6657 : _6656;
    assign _6660 = _3672 ? _1447 : _6658;
    assign _283 = _6660;
    always @(posedge _368) begin
        if (_366)
            g_crc_0 <= _1447;
        else
            g_crc_0 <= _283;
    end
    assign _4876 = g_crc_0[31:31];
    assign _4878 = _4876 ^ _4877;
    assign _5266 = g_data_left_0 ? _5265 : _4878;
    assign _5267 = _1803 ? _3973 : _5266;
    assign _6661 = _1879 ? _5267 : g_last_0;
    assign _6662 = _1871 ? _6661 : g_last_0;
    assign _6664 = _1790 ? _6663 : _6662;
    assign _6666 = _3928 ? _3843 : _6664;
    assign _284 = _6666;
    always @(posedge _368) begin
        if (_366)
            g_last_0 <= vdd;
        else
            g_last_0 <= _284;
    end
    assign _3972 = ~ g_last_0;
    assign _3969 = _1794 == _1471;
    assign _3973 = _3969 ? _3972 : gnd;
    assign _6668 = _1621 == _1471;
    assign _6669 = _6668 ? _1611 : g_prev_0;
    assign _6670 = _1790 ? _6669 : g_prev_0;
    assign _6672 = _3928 ? _3843 : _6670;
    assign _285 = _6672;
    always @(posedge _368) begin
        if (_366)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _285;
    end
    assign _3966 = _1611 == g_prev_0;
    assign _6673 = _1717 ? _1611 : _3962;
    assign _6674 = _1790 ? _3962 : _6673;
    assign _286 = _6674;
    always @(posedge _368) begin
        if (_366)
            _3962 <= _1259;
        else
            _3962 <= _286;
    end
    assign _3958 = ~ _1717;
    assign _6676 = _1717 ? _3843 : _3956;
    assign _6678 = _1790 ? _1259 : _6676;
    assign _6680 = _3928 ? _1259 : _6678;
    assign _287 = _6680;
    always @(posedge _368) begin
        if (_366)
            _3956 <= _1259;
        else
            _3956 <= _287;
    end
    assign _3952 = ~ _1595;
    assign _3953 = _1623 & _3952;
    assign _3957 = _3953 & _3956;
    assign _3959 = _3957 & _3958;
    assign _3963 = _3959 ? _3962 : _1611;
    assign _3951 = _1621 == _1471;
    assign _3967 = _3951 ? _3966 : _3963;
    assign _3974 = _3967 == _3973;
    assign _3975 = ~ _3974;
    assign _3976 = _1803 & _3975;
    assign _6691 = _3976 ? _6686 : _6690;
    assign _6682 = g_cnt_0 + _7181;
    assign _6683 = g_data_left_0 ? _6682 : g_cnt_0;
    assign _6684 = _1803 ? g_cnt_0 : _6683;
    assign _6685 = _1879 ? _6684 : g_cnt_0;
    assign _6686 = _1871 ? _6685 : g_cnt_0;
    assign _6692 = _1790 ? _6691 : _6686;
    assign _6694 = _3928 ? _1371 : _6692;
    assign _288 = _6694;
    always @(posedge _368) begin
        if (_366)
            g_cnt_0 <= _1371;
        else
            g_cnt_0 <= _288;
    end
    assign g_data_left_0 = g_cnt_0 < _1824;
    assign _1872 = _1803 | g_data_left_0;
    assign _1879 = _1872 | _1878;
    assign _6711 = _1879 ? _6710 : g_run_0;
    assign _6712 = _1871 ? _6711 : g_run_0;
    assign _6730 = _1790 ? _6729 : _6712;
    assign _6732 = _3928 ? _1267 : _6730;
    assign _289 = _6732;
    always @(posedge _368) begin
        if (_366)
            g_run_0 <= _1267;
        else
            g_run_0 <= _289;
    end
    assign _1802 = g_run_0 == _1801;
    assign _6740 = _303[1:1];
    assign _6741 = ~ _6740;
    assign _6736 = _1528[4:0];
    assign _6738 = _6736 == _2905;
    assign _6733 = _1528[5:5];
    assign _6735 = _6733 == _3843;
    assign _6739 = _6735 & _6738;
    assign _6742 = _6739 & _6741;
    assign _6743 = _6742 ? _1458 : _1793;
    assign _6744 = _4086 ? _6743 : _1793;
    assign _290 = _6744;
    always @(posedge _368) begin
        if (_366)
            _1793 <= _1480;
        else
            _1793 <= _290;
    end
    assign _1794 = _1793[1:0];
    assign _1796 = _1794 == _2720;
    assign _1797 = ~ _1796;
    assign _1803 = _1797 & _1802;
    assign _3822 = ~ _1803;
    assign _3823 = _3822 & g_data_left_0;
    assign _3826 = _3823 & _3825;
    assign _1786 = ~ _1780;
    assign _1787 = _1783 & _1786;
    always @(posedge _368) begin
        if (_366)
            _1783 <= _1259;
        else
            _1783 <= _1780;
    end
    assign _1784 = ~ _1783;
    assign _1776 = _395[7:7];
    assign _1775 = _395[6:6];
    assign _1774 = _395[5:5];
    assign _1773 = _395[4:4];
    assign _1772 = _395[3:3];
    assign _1771 = _395[2:2];
    assign _1770 = _395[1:1];
    assign _1769 = _395[0:0];
    assign _1768 = _1598[2:0];
    always @* begin
        case (_1768)
        0:
            _1777 <= _1769;
        1:
            _1777 <= _1770;
        2:
            _1777 <= _1771;
        3:
            _1777 <= _1772;
        4:
            _1777 <= _1773;
        5:
            _1777 <= _1774;
        6:
            _1777 <= _1775;
        default:
            _1777 <= _1776;
        endcase
    end
    always @(posedge _368) begin
        if (_366)
            _1780 <= _1259;
        else
            _1780 <= _1777;
    end
    assign _1785 = _1780 & _1784;
    assign _1767 = _1592[2:2];
    assign _1788 = _1767 ? _1787 : _1785;
    assign _1867 = g_ph_0 == _1371;
    assign _1742 = _1717 & _1741;
    assign _1743 = _1742 & g_hoff_0;
    assign _1864 = ~ _1743;
    assign _1863 = ~ _1737;
    assign _1865 = _1863 & _1864;
    assign _1868 = _1865 & _1867;
    assign _1869 = _1626 ? vdd : _1868;
    assign _1870 = _1595 ? _1788 : _1869;
    assign _1861 = ~ _1593;
    assign _1860 = _1589 | _1859;
    assign _1862 = _1860 & _1861;
    assign _1871 = _1862 & _1870;
    assign _3827 = _1871 & _3826;
    assign _3833 = _3827 & _3832;
    assign _6745 = ~ _1593;
    assign _6746 = _1855 & _6745;
    assign _6747 = _6746 & _3833;
    assign _6751 = _6747 ? _1259 : _6749;
    assign _6271 = _305 == _3592;
    assign _6753 = _6271 ? _1259 : _6751;
    assign _6284 = _305 == _3586;
    assign _6282 = _305 == _3598;
    assign _6285 = _6282 | _6284;
    assign _6286 = _6285 | _2518;
    assign _6755 = _6286 ? _1259 : _6753;
    assign _291 = _6755;
    always @(posedge _368) begin
        if (_366)
            _2445 <= _1259;
        else
            _2445 <= _291;
    end
    assign _6757 = _2445 | _6756;
    assign _292 = _6757;
    assign _1856 = ~ _1593;
    assign _6765 = _303[1:1];
    assign _6766 = ~ _6765;
    assign _6761 = _1528[4:0];
    assign _6763 = _6761 == _3037;
    assign _6758 = _1528[5:5];
    assign _6760 = _6758 == _3843;
    assign _6764 = _6760 & _6763;
    assign _6767 = _6764 & _6766;
    assign _6768 = _6767 ? _1458 : _1854;
    assign _6769 = _4086 ? _6768 : _1854;
    assign _293 = _6769;
    always @(posedge _368) begin
        if (_366)
            _1854 <= _1480;
        else
            _1854 <= _293;
    end
    assign _1855 = _1854[7:7];
    assign _1857 = _1855 & _1856;
    assign _1858 = _1620 & _1857;
    assign _1859 = _1858 & _292;
    assign _5310 = _1620 & _1618;
    assign _5309 = _1589 | _797;
    assign _5311 = _5309 | _5310;
    assign _5312 = _5311 | _1859;
    assign _5314 = _5312 & _5313;
    assign _6780 = _5314 ? _6779 : g_ph_0;
    assign _6782 = _3928 ? _1371 : _6780;
    assign _294 = _6782;
    always @(posedge _368) begin
        if (_366)
            g_ph_0 <= _1371;
        else
            g_ph_0 <= _294;
    end
    assign _1738 = g_ph_0 < _1723;
    assign _1668 = _1660[7:7];
    assign _1667 = _1660[6:6];
    assign _1666 = _1660[5:5];
    assign _1665 = _1660[4:4];
    assign _1664 = _1660[3:3];
    assign _1663 = _1660[2:2];
    assign _1662 = _1660[1:1];
    assign _296 = pins_hn;
    always @(posedge _368) begin
        if (_366)
            _1660 <= _1480;
        else
            _1660 <= _296;
    end
    assign _1661 = _1660[0:0];
    always @* begin
        case (_1599)
        0:
            _1669 <= _1661;
        1:
            _1669 <= _1662;
        2:
            _1669 <= _1663;
        3:
            _1669 <= _1664;
        4:
            _1669 <= _1665;
        5:
            _1669 <= _1666;
        6:
            _1669 <= _1667;
        default:
            _1669 <= _1668;
        endcase
    end
    always @(posedge _368) begin
        if (_366)
            _1672 <= _1259;
        else
            _1672 <= _1669;
    end
    assign _1673 = _1672 == _1611;
    assign _1692 = ~ g_hoff_0;
    assign _1693 = _1692 & _1673;
    assign _1741 = _1693 ? _1740 : _1738;
    assign _1732 = _1697[17:0];
    assign _1730 = _1697[18:18];
    assign _1731 = ~ _1730;
    assign _1733 = { _1731,
                     _1732 };
    assign _1728 = _1725[17:0];
    assign _1719 = _1638[15:1];
    assign _1720 = { _1259,
                     _1719 };
    always @(posedge _368) begin
        if (_366)
            _1723 <= _1371;
        else
            _1723 <= _1720;
    end
    assign _1725 = { gnd,
                     _1723,
                     _1471 };
    assign _1726 = _1725[18:18];
    assign _1727 = ~ _1726;
    assign _1729 = { _1727,
                     _1728 };
    assign _1734 = _1729 < _1733;
    assign _6783 = _1734 | _1741;
    assign _6784 = _1717 & _6783;
    assign _6789 = _6784 ? _6788 : _6787;
    assign _6791 = _3928 ? _1259 : _6789;
    assign _297 = _6791;
    always @(posedge _368) begin
        if (_366)
            g_hoff_0 <= _1259;
        else
            g_hoff_0 <= _297;
    end
    assign _1675 = g_hoff_0 & _1674;
    assign _1691 = _1675 ? _1690 : _1689;
    assign _1697 = { _1691,
                     _1696,
                     vdd };
    assign _1698 = _1697[18:18];
    assign _1699 = ~ _1698;
    assign _1701 = { _1699,
                     _1700 };
    assign _1653 = _1650[17:0];
    assign _1646 = { _1267,
                     _1638 };
    assign _6799 = _303[1:1];
    assign _6800 = ~ _6799;
    assign _6795 = _1528[4:0];
    assign _6797 = _6795 == _2875;
    assign _6792 = _1528[5:5];
    assign _6794 = _6792 == _3843;
    assign _6798 = _6794 & _6797;
    assign _6801 = _6798 & _6800;
    assign _6802 = _6801 ? _1458 : _1637;
    assign _6803 = _4086 ? _6802 : _1637;
    assign _298 = _6803;
    always @(posedge _368) begin
        if (_366)
            _1637 <= _1480;
        else
            _1637 <= _298;
    end
    assign _6811 = _303[1:1];
    assign _6812 = ~ _6811;
    assign _6807 = _1528[4:0];
    assign _6809 = _6807 == _2881;
    assign _6804 = _1528[5:5];
    assign _6806 = _6804 == _3843;
    assign _6810 = _6806 & _6809;
    assign _6813 = _6810 & _6812;
    assign _6814 = _6813 ? _1458 : _1634;
    assign _6815 = _4086 ? _6814 : _1634;
    assign _299 = _6815;
    always @(posedge _368) begin
        if (_366)
            _1634 <= _1480;
        else
            _1634 <= _299;
    end
    assign _1638 = { _1634,
                     _1637 };
    assign _1639 = _1638[15:1];
    assign _1640 = { _1259,
                     _1639 };
    assign _1641 = { _1267,
                     _1640 };
    assign _1642 = _1641[16:0];
    assign _1644 = { _1642,
                     _2720 };
    assign _1647 = _1644 - _1646;
    always @(posedge _368) begin
        if (_366)
            _1650 <= _1709;
        else
            _1650 <= _1647;
    end
    assign _1651 = _1650[18:18];
    assign _1652 = ~ _1651;
    assign _1654 = { _1652,
                     _1653 };
    assign _1702 = _1654 < _1701;
    assign _1716 = _1702 & _1715;
    assign _797 = g_mode == _1530;
    assign _1628 = _1589 | _797;
    assign _1627 = _1618 & _1623;
    assign _1629 = _1627 & _1628;
    assign _1717 = _1629 & _1716;
    assign _1735 = _1717 & _1734;
    assign _1737 = _1735 & _1736;
    assign _1763 = _1737 ? _1762 : _1761;
    assign _1621 = _1592[4:3];
    assign _1623 = _1621 == _1472;
    assign _1624 = ~ _1623;
    assign _1625 = _1620 | _1624;
    assign _1617 = ~ _1595;
    always @(posedge _368) begin
        if (_366)
            _1614 <= _1259;
        else
            _1614 <= _1611;
    end
    assign _1607 = _395[7:7];
    assign _1606 = _395[6:6];
    assign _1605 = _395[5:5];
    assign _1604 = _395[4:4];
    assign _1603 = _395[3:3];
    assign _1602 = _395[2:2];
    assign _1601 = _395[1:1];
    assign _1600 = _395[0:0];
    assign _6823 = _303[1:1];
    assign _6824 = ~ _6823;
    assign _6819 = _1528[4:0];
    assign _6821 = _6819 == _2899;
    assign _6816 = _1528[5:5];
    assign _6818 = _6816 == _3843;
    assign _6822 = _6818 & _6821;
    assign _6825 = _6822 & _6824;
    assign _6826 = _6825 ? _1458 : _1598;
    assign _6827 = _4086 ? _6826 : _1598;
    assign _300 = _6827;
    always @(posedge _368) begin
        if (_366)
            _1598 <= _1480;
        else
            _1598 <= _300;
    end
    assign _1599 = _1598[5:3];
    always @* begin
        case (_1599)
        0:
            _1608 <= _1600;
        1:
            _1608 <= _1601;
        2:
            _1608 <= _1602;
        3:
            _1608 <= _1603;
        4:
            _1608 <= _1604;
        5:
            _1608 <= _1605;
        6:
            _1608 <= _1606;
        default:
            _1608 <= _1607;
        endcase
    end
    always @(posedge _368) begin
        if (_366)
            _1611 <= _1259;
        else
            _1611 <= _1608;
    end
    assign _1615 = _1611 ^ _1614;
    assign _1616 = _1593 & _1615;
    assign _1618 = _1616 & _1617;
    assign _1626 = _1618 & _1625;
    assign _1766 = _1626 ? _1765 : _1763;
    assign _1595 = _1592[1:1];
    assign _1789 = _1595 ? _1788 : _1766;
    assign _6835 = _303[1:1];
    assign _6836 = ~ _6835;
    assign _6831 = _1528[4:0];
    assign _6833 = _6831 == _2893;
    assign _6828 = _1528[5:5];
    assign _6830 = _6828 == _3843;
    assign _6834 = _6830 & _6833;
    assign _6837 = _6834 & _6836;
    assign _6838 = _6837 ? _1458 : _1592;
    assign _6839 = _4086 ? _6838 : _1592;
    assign _301 = _6839;
    always @(posedge _368) begin
        if (_366)
            _1592 <= _1480;
        else
            _1592 <= _301;
    end
    assign _1593 = _1592[0:0];
    assign _1589 = g_mode == _1472;
    assign _1594 = _1589 & _1593;
    assign _1790 = _1594 & _1789;
    assign _6901 = _1790 ? _6900 : _6849;
    assign _1850 = _305 == _3598;
    assign _6903 = _1850 ? _2720 : _6901;
    assign _6537 = _305 == _3604;
    assign _6910 = _6537 ? _6909 : _6903;
    assign _3928 = _305 == _3592;
    assign _6917 = _3928 ? _6916 : _6910;
    assign _3671 = _305 == _3586;
    assign _3672 = _3671 | _2518;
    assign _6919 = _3672 ? _2720 : _6917;
    assign _302 = _6919;
    always @(posedge _368) begin
        if (_366)
            g_mode <= _2720;
        else
            g_mode <= _302;
    end
    assign _1620 = g_mode == _1471;
    assign _2441 = _1620 | _1589;
    assign _6920 = { _2441,
                     _2415 };
    assign _303 = _6920;
    assign _6928 = _303[0:0];
    assign _6929 = ~ _6928;
    assign _6924 = _1528[4:0];
    assign _6926 = _6924 == _2893;
    assign _6921 = _1528[5:5];
    assign _6923 = _6921 == _1259;
    assign _6927 = _6923 & _6926;
    assign _6930 = _6927 & _6929;
    assign _6931 = _6930 ? _1458 : _1966;
    assign _4085 = _1442 == _3598;
    assign _4086 = _1441 & _4085;
    assign _6932 = _4086 ? _6931 : _1966;
    assign _304 = _6932;
    always @(posedge _368) begin
        if (_366)
            _1966 <= _1480;
        else
            _1966 <= _304;
    end
    assign _1967 = _1966[0:0];
    assign _3872 = ~ _1967;
    assign _3873 = _1963 & _3872;
    assign _3875 = _3873 & _3874;
    assign _3877 = _3875 & _3876;
    assign _3881 = _3877 & _3880;
    assign _3882 = _3881 & _2160;
    assign _3885 = _3882 & _3884;
    assign _6946 = _3885 ? _2720 : _6944;
    assign _6998 = _2161 ? _6997 : _6946;
    assign _2221 = _305 == _3574;
    assign _7000 = _2221 ? _2720 : _6998;
    assign _5821 = _305 == _3580;
    assign _7007 = _5821 ? _7006 : _7000;
    assign _3871 = _305 == _3568;
    assign _7014 = _3871 ? _7013 : _7007;
    assign _2559 = _894[90:88];
    assign _2558 = _888[90:88];
    assign _2557 = _882[90:88];
    assign _2556 = _391[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _2556;
        1:
            f_w_tx_pin <= _2557;
        2:
            f_w_tx_pin <= _2558;
        default:
            f_w_tx_pin <= _2559;
        endcase
    end
    assign _2552 = _894[87:87];
    assign _2551 = _888[87:87];
    assign _2550 = _882[87:87];
    assign _2549 = _391[87:87];
    always @* begin
        case (f_winner)
        0:
            _2553 <= _2549;
        1:
            _2553 <= _2550;
        2:
            _2553 <= _2551;
        default:
            _2553 <= _2552;
        endcase
    end
    assign _6933 = ~ _2553;
    assign _6934 = _1388 & _6933;
    assign _6936 = _6934 ? f_w_tx_pin : _1267;
    assign _305 = _6936;
    assign _3629 = _305 == _3586;
    assign _3630 = _3629 | _2518;
    assign _7016 = _3630 ? _2720 : _7014;
    assign _306 = _7016;
    always @(posedge _368) begin
        if (_366)
            g_mode_0 <= _2720;
        else
            g_mode_0 <= _306;
    end
    assign _1963 = g_mode_0 == _1472;
    assign _1968 = _1963 & _1967;
    assign _2161 = _1968 & _2160;
    assign _2176 = _2161 & _2175;
    assign _2197 = _2176 & g_data_left;
    assign _2210 = _2197 & _2209;
    assign g_rx_push_0 = _2210 & _2215;
    always @(posedge _368) begin
        if (_366)
            g_push_r_0 <= _1259;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2268 = g_push_r_0 | _2267;
    assign _3622 = _2268 & _3621;
    assign _5113 = _3622 | _3665;
    assign _7018 = _3767 == _2393;
    assign _7019 = _7018 ? _1458 : _1391;
    assign _7020 = _3765 ? _7019 : _1391;
    assign _307 = _7020;
    always @(posedge _368) begin
        if (_366)
            _1391 <= _1480;
        else
            _1391 <= _307;
    end
    assign _3623 = _1391[3:3];
    assign _5114 = _3623 & _5113;
    assign _308 = _5114;
    assign _4367 = _308 | _4366;
    assign _4369 = _4367 & _4368;
    assign _7021 = _4369 ^ _6404;
    assign _7027 = _7021 ? _7026 : _309;
    always @(posedge _368) begin
        if (_366)
            _7030 <= _2792;
        else
            _7030 <= _7027;
    end
    assign _309 = _7030;
    assign f_tx_empty = _309 == _2792;
    assign _7037 = ~ f_tx_empty;
    assign _7039 = _7037 & f_tx_head_mark;
    assign _7034 = f_a_tx_op == _1472;
    assign _3798 = _487[28:27];
    assign _3796 = _894[95:94];
    assign _3795 = _888[95:94];
    assign _3794 = _882[95:94];
    assign _3793 = _391[95:94];
    always @* begin
        case (f_winner)
        0:
            _3797 <= _3793;
        1:
            _3797 <= _3794;
        2:
            _3797 <= _3795;
        default:
            _3797 <= _3796;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3798 : _3797;
    assign _7032 = f_a_tx_op == _1471;
    assign _7035 = _7032 | _7034;
    assign _7036 = f_act_en & _7035;
    assign _7040 = _7036 ? _7039 : f_tx_last;
    assign _310 = _7040;
    always @(posedge _368) begin
        if (_366)
            f_tx_last <= _1259;
        else
            f_tx_last <= _310;
    end
    assign _1002 = _882[62:62];
    assign _1001 = _999 == _2398;
    assign _1003 = _1001 & _1002;
    assign _1004 = _1003 & f_tx_last;
    assign _1005 = ~ _1004;
    assign _999 = _882[61:58];
    always @* begin
        case (_999)
        0:
            _1006 <= _1005;
        1:
            _1006 <= _745;
        2:
            _1006 <= _749;
        3:
            _1006 <= _753;
        4:
            _1006 <= f_tx_empty;
        5:
            _1006 <= _757;
        6:
            _1006 <= f_flag6;
        7:
            _1006 <= _778;
        8:
            _1006 <= _783;
        9:
            _1006 <= _786;
        10:
            _1006 <= _789;
        11:
            _1006 <= _792;
        12:
            _1006 <= _797;
        13:
            _1006 <= _800;
        14:
            _1006 <= _814;
        default:
            _1006 <= _817;
        endcase
    end
    assign _1007 = _1006 ^ _1002;
    assign _994 = _882[57:42];
    assign _996 = _994 == _1256;
    assign _985 = _931[57:42];
    assign _986 = { gnd,
                    _985 };
    assign _987 = _986 + _974;
    always @(posedge _368) begin
        if (_366)
            _990 <= _1326;
        else
            _990 <= _987;
    end
    assign _991 = _990 < _930;
    assign _992 = ~ _991;
    assign _981 = _882[41:26];
    assign _983 = _981 == _1371;
    assign _974 = { _1310,
                    _973 };
    assign _932 = _931[41:26];
    assign _933 = { gnd,
                    _932 };
    assign _975 = _933 + _974;
    always @(posedge _368) begin
        if (_366)
            _978 <= _1326;
        else
            _978 <= _975;
    end
    assign _930 = { gnd,
                    _927 };
    assign _979 = _930 < _978;
    assign _980 = ~ _979;
    assign _984 = _980 | _983;
    assign _993 = _984 & _992;
    assign _7061 = { _1274,
                     _7060 };
    assign _7055 = _437 + _7181;
    assign _7051 = _437 == _1256;
    assign _7052 = ~ _7051;
    assign _7053 = f_tick & _7052;
    assign _7056 = _7053 ? _7055 : _437;
    assign _7048 = f_a_rst[2:2];
    assign _7049 = f_act_en & _7048;
    assign _7062 = _7049 ? _7061 : _7056;
    assign _7064 = _2515 ? _1371 : _7062;
    assign _311 = _7064;
    always @(posedge _368) begin
        if (_366)
            _437 <= _1371;
        else
            _437 <= _311;
    end
    assign _1235 = _1205[0:0];
    assign _1237 = _1235 ? _698 : _1267;
    assign _1232 = _1205[1:1];
    assign _1234 = _1232 ? _672 : _1267;
    assign _1238 = _1234 < _1237;
    assign _1239 = _1238 ? _1237 : _1234;
    assign _1227 = _1205[2:2];
    assign _1229 = _1227 ? _644 : _1267;
    assign _1224 = _1205[3:3];
    assign _1226 = _1224 ? _618 : _1267;
    assign _1230 = _1226 < _1229;
    assign _1231 = _1230 ? _1229 : _1226;
    assign _1240 = _1231 < _1239;
    assign _1241 = _1240 ? _1239 : _1231;
    assign _1217 = _1205[4:4];
    assign _1219 = _1217 ? _588 : _1267;
    assign _1214 = _1205[5:5];
    assign _1216 = _1214 ? _562 : _1267;
    assign _1220 = _1216 < _1219;
    assign _1221 = _1220 ? _1219 : _1216;
    assign _1209 = _1205[6:6];
    assign _1211 = _1209 ? _534 : _1267;
    assign _1204 = _464[511:400];
    assign _1205 = _1204[23:16];
    assign _1206 = _1205[7:7];
    assign _1208 = _1206 ? _508 : _1267;
    assign _1212 = _1208 < _1211;
    assign _1213 = _1212 ? _1211 : _1208;
    assign _1222 = _1213 < _1221;
    assign _1223 = _1222 ? _1221 : _1213;
    assign _1242 = _1223 < _1241;
    assign _1243 = _1242 ? _1241 : _1223;
    always @(posedge _368) begin
        if (_366)
            f_adjage3 <= _1267;
        else
            f_adjage3 <= _1243;
    end
    assign _1108 = _1078[0:0];
    assign _1110 = _1108 ? _698 : _1267;
    assign _1105 = _1078[1:1];
    assign _1107 = _1105 ? _672 : _1267;
    assign _1111 = _1107 < _1110;
    assign _1112 = _1111 ? _1110 : _1107;
    assign _1100 = _1078[2:2];
    assign _1102 = _1100 ? _644 : _1267;
    assign _1097 = _1078[3:3];
    assign _1099 = _1097 ? _618 : _1267;
    assign _1103 = _1099 < _1102;
    assign _1104 = _1103 ? _1102 : _1099;
    assign _1113 = _1104 < _1112;
    assign _1114 = _1113 ? _1112 : _1104;
    assign _1090 = _1078[4:4];
    assign _1092 = _1090 ? _588 : _1267;
    assign _1087 = _1078[5:5];
    assign _1089 = _1087 ? _562 : _1267;
    assign _1093 = _1089 < _1092;
    assign _1094 = _1093 ? _1092 : _1089;
    assign _1082 = _1078[6:6];
    assign _1084 = _1082 ? _534 : _1267;
    assign _1074 = _464[399:288];
    assign _1078 = _1074[23:16];
    assign _1079 = _1078[7:7];
    assign _1081 = _1079 ? _508 : _1267;
    assign _1085 = _1081 < _1084;
    assign _1086 = _1085 ? _1084 : _1081;
    assign _1095 = _1086 < _1094;
    assign _1096 = _1095 ? _1094 : _1086;
    assign _1115 = _1096 < _1114;
    assign _1116 = _1115 ? _1114 : _1096;
    always @(posedge _368) begin
        if (_366)
            f_adjage2 <= _1267;
        else
            f_adjage2 <= _1116;
    end
    assign _965 = _935[0:0];
    assign _967 = _965 ? _698 : _1267;
    assign _962 = _935[1:1];
    assign _964 = _962 ? _672 : _1267;
    assign _968 = _964 < _967;
    assign _969 = _968 ? _967 : _964;
    assign _957 = _935[2:2];
    assign _959 = _957 ? _644 : _1267;
    assign _954 = _935[3:3];
    assign _956 = _954 ? _618 : _1267;
    assign _960 = _956 < _959;
    assign _961 = _960 ? _959 : _956;
    assign _970 = _961 < _969;
    assign _971 = _970 ? _969 : _961;
    assign _947 = _935[4:4];
    assign _949 = _947 ? _588 : _1267;
    assign _944 = _935[5:5];
    assign _946 = _944 ? _562 : _1267;
    assign _950 = _946 < _949;
    assign _951 = _950 ? _949 : _946;
    assign _939 = _935[6:6];
    assign _941 = _939 ? _534 : _1267;
    assign _931 = _464[287:176];
    assign _935 = _931[23:16];
    assign _936 = _935[7:7];
    assign _938 = _936 ? _508 : _1267;
    assign _942 = _938 < _941;
    assign _943 = _942 ? _941 : _938;
    assign _952 = _943 < _951;
    assign _953 = _952 ? _951 : _943;
    assign _972 = _953 < _971;
    assign _973 = _972 ? _971 : _953;
    always @(posedge _368) begin
        if (_366)
            f_adjage1 <= _1267;
        else
            f_adjage1 <= _973;
    end
    assign _696 = { _2720,
                    f_tick };
    assign _693 = f_tage0 + _3568;
    assign _7066 = _375 == _1472;
    assign _7068 = _7066 ? _1267 : f_tage0;
    assign _7065 = _375 == _1471;
    assign _7069 = _7065 ? _697 : _7068;
    assign _312 = _7069;
    always @(posedge _368) begin
        if (_366)
            f_tage0 <= _1267;
        else
            f_tage0 <= _312;
    end
    assign _688 = f_tage0 == _3604;
    assign _689 = ~ _688;
    assign _683 = f_changed[0:0];
    assign _690 = _683 & _689;
    assign _691 = _690 & f_tick;
    assign _694 = _691 ? _693 : f_tage0;
    assign _680 = f_changed[0:0];
    assign _681 = ~ _680;
    assign _679 = f_chg_now[0:0];
    assign _682 = _679 & _681;
    assign _697 = _682 ? _696 : _694;
    assign _676 = f_changed_all[0:0];
    assign _677 = f_in_fetch & _676;
    assign _698 = _677 ? _697 : _1267;
    assign _674 = _469[0:0];
    assign _699 = _674 ? _698 : _1267;
    assign _670 = { _2720,
                    f_tick };
    assign _667 = f_tage1 + _3568;
    assign _7071 = _375 == _1472;
    assign _7073 = _7071 ? _1267 : f_tage1;
    assign _7070 = _375 == _1471;
    assign _7074 = _7070 ? _671 : _7073;
    assign _313 = _7074;
    always @(posedge _368) begin
        if (_366)
            f_tage1 <= _1267;
        else
            f_tage1 <= _313;
    end
    assign _662 = f_tage1 == _3604;
    assign _663 = ~ _662;
    assign _657 = f_changed[1:1];
    assign _664 = _657 & _663;
    assign _665 = _664 & f_tick;
    assign _668 = _665 ? _667 : f_tage1;
    assign _654 = f_changed[1:1];
    assign _655 = ~ _654;
    assign _653 = f_chg_now[1:1];
    assign _656 = _653 & _655;
    assign _671 = _656 ? _670 : _668;
    assign _650 = f_changed_all[1:1];
    assign _651 = f_in_fetch & _650;
    assign _672 = _651 ? _671 : _1267;
    assign _648 = _469[1:1];
    assign _673 = _648 ? _672 : _1267;
    assign _700 = _673 < _699;
    assign _701 = _700 ? _699 : _673;
    assign _642 = { _2720,
                    f_tick };
    assign _639 = f_tage2 + _3568;
    assign _7076 = _375 == _1472;
    assign _7078 = _7076 ? _1267 : f_tage2;
    assign _7075 = _375 == _1471;
    assign _7079 = _7075 ? _643 : _7078;
    assign _314 = _7079;
    always @(posedge _368) begin
        if (_366)
            f_tage2 <= _1267;
        else
            f_tage2 <= _314;
    end
    assign _634 = f_tage2 == _3604;
    assign _635 = ~ _634;
    assign _629 = f_changed[2:2];
    assign _636 = _629 & _635;
    assign _637 = _636 & f_tick;
    assign _640 = _637 ? _639 : f_tage2;
    assign _626 = f_changed[2:2];
    assign _627 = ~ _626;
    assign _625 = f_chg_now[2:2];
    assign _628 = _625 & _627;
    assign _643 = _628 ? _642 : _640;
    assign _622 = f_changed_all[2:2];
    assign _623 = f_in_fetch & _622;
    assign _644 = _623 ? _643 : _1267;
    assign _620 = _469[2:2];
    assign _645 = _620 ? _644 : _1267;
    assign _616 = { _2720,
                    f_tick };
    assign _613 = f_tage3 + _3568;
    assign _7081 = _375 == _1472;
    assign _7083 = _7081 ? _1267 : f_tage3;
    assign _7080 = _375 == _1471;
    assign _7084 = _7080 ? _617 : _7083;
    assign _315 = _7084;
    always @(posedge _368) begin
        if (_366)
            f_tage3 <= _1267;
        else
            f_tage3 <= _315;
    end
    assign _608 = f_tage3 == _3604;
    assign _609 = ~ _608;
    assign _603 = f_changed[3:3];
    assign _610 = _603 & _609;
    assign _611 = _610 & f_tick;
    assign _614 = _611 ? _613 : f_tage3;
    assign _600 = f_changed[3:3];
    assign _601 = ~ _600;
    assign _599 = f_chg_now[3:3];
    assign _602 = _599 & _601;
    assign _617 = _602 ? _616 : _614;
    assign _596 = f_changed_all[3:3];
    assign _597 = f_in_fetch & _596;
    assign _618 = _597 ? _617 : _1267;
    assign _594 = _469[3:3];
    assign _619 = _594 ? _618 : _1267;
    assign _646 = _619 < _645;
    assign _647 = _646 ? _645 : _619;
    assign _702 = _647 < _701;
    assign _703 = _702 ? _701 : _647;
    assign _586 = { _2720,
                    f_tick };
    assign _583 = f_tage4 + _3568;
    assign _7086 = _375 == _1472;
    assign _7088 = _7086 ? _1267 : f_tage4;
    assign _7085 = _375 == _1471;
    assign _7089 = _7085 ? _587 : _7088;
    assign _316 = _7089;
    always @(posedge _368) begin
        if (_366)
            f_tage4 <= _1267;
        else
            f_tage4 <= _316;
    end
    assign _578 = f_tage4 == _3604;
    assign _579 = ~ _578;
    assign _573 = f_changed[4:4];
    assign _580 = _573 & _579;
    assign _581 = _580 & f_tick;
    assign _584 = _581 ? _583 : f_tage4;
    assign _570 = f_changed[4:4];
    assign _571 = ~ _570;
    assign _569 = f_chg_now[4:4];
    assign _572 = _569 & _571;
    assign _587 = _572 ? _586 : _584;
    assign _566 = f_changed_all[4:4];
    assign _567 = f_in_fetch & _566;
    assign _588 = _567 ? _587 : _1267;
    assign _564 = _469[4:4];
    assign _589 = _564 ? _588 : _1267;
    assign _560 = { _2720,
                    f_tick };
    assign _557 = f_tage5 + _3568;
    assign _7091 = _375 == _1472;
    assign _7093 = _7091 ? _1267 : f_tage5;
    assign _7090 = _375 == _1471;
    assign _7094 = _7090 ? _561 : _7093;
    assign _317 = _7094;
    always @(posedge _368) begin
        if (_366)
            f_tage5 <= _1267;
        else
            f_tage5 <= _317;
    end
    assign _552 = f_tage5 == _3604;
    assign _553 = ~ _552;
    assign _547 = f_changed[5:5];
    assign _554 = _547 & _553;
    assign _555 = _554 & f_tick;
    assign _558 = _555 ? _557 : f_tage5;
    assign _544 = f_changed[5:5];
    assign _545 = ~ _544;
    assign _543 = f_chg_now[5:5];
    assign _546 = _543 & _545;
    assign _561 = _546 ? _560 : _558;
    assign _540 = f_changed_all[5:5];
    assign _541 = f_in_fetch & _540;
    assign _562 = _541 ? _561 : _1267;
    assign _538 = _469[5:5];
    assign _563 = _538 ? _562 : _1267;
    assign _590 = _563 < _589;
    assign _591 = _590 ? _589 : _563;
    assign _532 = { _2720,
                    f_tick };
    assign _529 = f_tage6 + _3568;
    assign _7096 = _375 == _1472;
    assign _7098 = _7096 ? _1267 : f_tage6;
    assign _7095 = _375 == _1471;
    assign _7099 = _7095 ? _533 : _7098;
    assign _318 = _7099;
    always @(posedge _368) begin
        if (_366)
            f_tage6 <= _1267;
        else
            f_tage6 <= _318;
    end
    assign _524 = f_tage6 == _3604;
    assign _525 = ~ _524;
    assign _519 = f_changed[6:6];
    assign _526 = _519 & _525;
    assign _527 = _526 & f_tick;
    assign _530 = _527 ? _529 : f_tage6;
    assign _516 = f_changed[6:6];
    assign _517 = ~ _516;
    assign _515 = f_chg_now[6:6];
    assign _518 = _515 & _517;
    assign _533 = _518 ? _532 : _530;
    assign _512 = f_changed_all[6:6];
    assign _513 = f_in_fetch & _512;
    assign _534 = _513 ? _533 : _1267;
    assign _510 = _469[6:6];
    assign _535 = _510 ? _534 : _1267;
    assign _506 = { _2720,
                    f_tick };
    assign _503 = f_tage7 + _3568;
    assign _7101 = _375 == _1472;
    assign _7103 = _7101 ? _1267 : f_tage7;
    assign _7100 = _375 == _1471;
    assign _7104 = _7100 ? _507 : _7103;
    assign _319 = _7104;
    always @(posedge _368) begin
        if (_366)
            f_tage7 <= _1267;
        else
            f_tage7 <= _319;
    end
    assign _484 = f_tage7 == _3604;
    assign _485 = ~ _484;
    assign _479 = f_changed[7:7];
    assign _486 = _479 & _485;
    assign _501 = _486 & f_tick;
    assign _504 = _501 ? _503 : f_tage7;
    assign _476 = f_changed[7:7];
    assign _477 = ~ _476;
    assign _475 = f_chg_now[7:7];
    assign _478 = _475 & _477;
    assign _507 = _478 ? _506 : _504;
    assign _472 = f_changed_all[7:7];
    assign _473 = f_in_fetch & _472;
    assign _508 = _473 ? _507 : _1267;
    assign _7107 = f_beat == _3568;
    assign _7108 = _7107 ? _341 : _389;
    assign _7105 = _375 == _1471;
    assign _7109 = _7105 ? _7108 : _389;
    assign _320 = _7109;
    always @(posedge _368) begin
        if (_366)
            _389 <= _1546;
        else
            _389 <= _320;
    end
    assign _461 = f_beat == _3568;
    assign _462 = f_in_fetch & _461;
    assign _463 = _462 ? _341 : _389;
    assign _7112 = f_beat == _3574;
    assign _7113 = _7112 ? _341 : _386;
    assign _7110 = _375 == _1471;
    assign _7114 = _7110 ? _7113 : _386;
    assign _321 = _7114;
    always @(posedge _368) begin
        if (_366)
            _386 <= _1546;
        else
            _386 <= _321;
    end
    assign _457 = f_beat == _3574;
    assign _458 = f_in_fetch & _457;
    assign _459 = _458 ? _341 : _386;
    assign _7117 = f_beat == _3580;
    assign _7118 = _7117 ? _341 : _383;
    assign _7115 = _375 == _1471;
    assign _7119 = _7115 ? _7118 : _383;
    assign _322 = _7119;
    always @(posedge _368) begin
        if (_366)
            _383 <= _1546;
        else
            _383 <= _322;
    end
    assign _453 = f_beat == _3580;
    assign _454 = f_in_fetch & _453;
    assign _455 = _454 ? _341 : _383;
    assign _449 = f_beat == _3586;
    assign _450 = f_in_fetch & _449;
    assign _451 = _450 ? _341 : _380;
    assign _464 = { _451,
                    _455,
                    _459,
                    _463 };
    assign _465 = _464[175:64];
    assign _469 = _465[23:16];
    assign _470 = _469[7:7];
    assign _509 = _470 ? _508 : _1267;
    assign _536 = _509 < _535;
    assign _537 = _536 ? _535 : _509;
    assign _592 = _537 < _591;
    assign _593 = _592 ? _591 : _537;
    assign _704 = _593 < _703;
    assign _705 = _704 ? _703 : _593;
    always @(posedge _368) begin
        if (_366)
            f_adjage0 <= _1267;
        else
            f_adjage0 <= _705;
    end
    always @* begin
        case (f_winner)
        0:
            _7058 <= f_adjage0;
        1:
            _7058 <= f_adjage1;
        2:
            _7058 <= f_adjage2;
        default:
            _7058 <= f_adjage3;
        endcase
    end
    assign _7060 = f_entry_now ? _1267 : _7058;
    assign _7134 = { _1274,
                     _7060 };
    assign _7131 = _434 + _7181;
    assign _7127 = _434 == _1256;
    assign _7128 = ~ _7127;
    assign _498 = 9'b111111111;
    assign _499 = _491 == _498;
    assign _496 = 6'b111111;
    assign _495 = _491[5:0];
    assign _497 = _495 == _496;
    assign _7120 = 9'b000000001;
    assign _7121 = _491 + _7120;
    assign _7123 = _2515 ? _4558 : _7121;
    assign _323 = _7123;
    always @(posedge _368) begin
        if (_366)
            _491 <= _4558;
        else
            _491 <= _323;
    end
    assign _492 = _491[2:0];
    assign _494 = _492 == _3604;
    assign _488 = _487[63:62];
    always @* begin
        case (_488)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _494;
        2:
            f_tick <= _497;
        default:
            f_tick <= _499;
        endcase
    end
    assign _7129 = f_tick & _7128;
    assign _7132 = _7129 ? _7131 : _434;
    assign _7124 = f_a_rst[1:1];
    assign _7125 = f_act_en & _7124;
    assign _7135 = _7125 ? _7134 : _7132;
    assign _7137 = _2515 ? _1371 : _7135;
    assign _324 = _7137;
    always @(posedge _368) begin
        if (_366)
            _434 <= _1371;
        else
            _434 <= _324;
    end
    assign _926 = _882[25:24];
    always @* begin
        case (_926)
        0:
            _927 <= f_clk0;
        1:
            _927 <= _434;
        2:
            _927 <= _437;
        default:
            _927 <= _437;
        endcase
    end
    assign _929 = _927 == _1256;
    assign _997 = _929 ? _996 : _993;
    assign _417 = { f_in_eval,
                    f_in_eval };
    assign _418 = { _417,
                    _417 };
    assign _419 = { _418,
                    _418 };
    assign _894 = _390[511:400];
    assign f_chgmask3 = _894[23:16];
    assign _888 = _390[399:288];
    assign f_chgmask2 = _888[23:16];
    assign f_chgmask0 = _391[23:16];
    always @* begin
        case (f_winner)
        0:
            _7160 <= f_chgmask0;
        1:
            _7160 <= f_chgmask1;
        2:
            _7160 <= f_chgmask2;
        default:
            _7160 <= f_chgmask3;
        endcase
    end
    assign _7161 = _1388 ? _7160 : _1480;
    assign _7162 = ~ _7161;
    assign f_watch = _487[57:50];
    assign _7157 = ~ f_watch;
    assign _7158 = f_changed_all & _7157;
    assign _7163 = _7158 & _7162;
    assign _7153 = _1458[0:0];
    assign _7146 = _1528[3:0];
    assign _7148 = _7146 == _2333;
    assign _7143 = _1528[4:4];
    assign _7144 = ~ _7143;
    assign _7141 = _1528[5:5];
    assign _7139 = _1442 == _1267;
    assign _7140 = _1441 & _7139;
    assign _7142 = _7140 & _7141;
    assign _7145 = _7142 & _7144;
    assign _7149 = _7145 & _7148;
    assign _7154 = _7149 ? _7153 : _7152;
    assign _325 = _7154;
    always @(posedge _368) begin
        if (_366)
            _7152 <= _1259;
        else
            _7152 <= _325;
    end
    assign _7155 = f_in_eval & _7152;
    assign _7164 = _7155 ? _7163 : _1480;
    always @(posedge _368) begin
        if (_366)
            _7167 <= _1480;
        else
            _7167 <= _7164;
    end
    assign f_kept = _7167;
    assign _420 = f_kept & _419;
    always @(posedge _368) begin
        if (_366)
            _414 <= _1480;
        else
            _414 <= _398;
    end
    assign f_chg_now = _398 ^ _414;
    assign _7169 = _375 == _1472;
    assign _7171 = _7169 ? _1480 : f_changed;
    assign _7168 = _375 == _1471;
    assign _7172 = _7168 ? f_changed_all : _7171;
    assign _7174 = _2515 ? _1480 : _7172;
    assign _327 = _7174;
    always @(posedge _368) begin
        if (_366)
            f_changed <= _1480;
        else
            f_changed <= _327;
    end
    assign _416 = f_changed | f_chg_now;
    assign f_changed_all = _416 | _420;
    assign _920 = f_changed_all & f_chgmask1;
    assign _922 = _920 == _1480;
    assign _923 = ~ _922;
    assign f_chgmask1 = _882[23:16];
    assign _919 = f_chgmask1 == _1480;
    assign _924 = _919 | _923;
    assign _913 = _882[7:0];
    assign _911 = _882[15:8];
    assign _329 = pins_in;
    always @(posedge _368) begin
        if (_366)
            _395 <= _1480;
        else
            _395 <= _329;
    end
    always @(posedge _368) begin
        if (_366)
            _398 <= _1480;
        else
            _398 <= _395;
    end
    assign _912 = _398 ^ _911;
    assign _914 = _912 & _913;
    assign _916 = _914 == _1480;
    assign _882 = _390[287:176];
    assign f_valid1 = _882[111:111];
    assign _917 = f_valid1 & _916;
    assign _925 = _917 & _924;
    assign _998 = _925 & _997;
    assign _1008 = _998 & _1007;
    assign _1047 = _1008 & _1046;
    assign _1048 = f_in_eval & _1047;
    assign _1052 = _1048 & _1051;
    assign f_fire1 = _1052 & _909;
    assign _1201 = f_fire1 ? _1471 : _1199;
    assign f_winner = f_fire0 ? _2720 : _1201;
    always @* begin
        case (f_winner)
        0:
            _7045 <= _7041;
        1:
            _7045 <= _7042;
        2:
            _7045 <= _7043;
        default:
            _7045 <= _7044;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7046 : _7045;
    assign _7175 = f_a_rst[0:0];
    assign _2520 = f_beat == _3586;
    assign f_in_fetch = _375 == _1471;
    assign f_entry_now = f_in_fetch & _2520;
    assign f_act_en = f_entry_now | _1388;
    assign _7176 = f_act_en & _7175;
    assign _7186 = _7176 ? _7185 : _7183;
    assign _7188 = _2515 ? _1371 : _7186;
    assign _330 = _7188;
    always @(posedge _368) begin
        if (_366)
            f_clk0 <= _1371;
        else
            f_clk0 <= _330;
    end
    assign _2756 = _487[33:32];
    always @* begin
        case (_2756)
        0:
            _2757 <= f_clk0;
        1:
            _2757 <= _434;
        2:
            _2757 <= _437;
        default:
            _2757 <= _437;
        endcase
    end
    assign _2755 = _487[49:34];
    assign _2758 = _2755 < _2757;
    assign _487 = _390[63:0];
    assign _2753 = _487[31:31];
    assign _2751 = ~ _1388;
    assign _2752 = f_in_eval & _2751;
    assign _2754 = _2752 & _2753;
    assign _2759 = _2754 & _2758;
    assign _2764 = _2759 & _2763;
    assign _2786 = _2764 | f_unexp_now;
    assign f_viol_now = _2786 | f_amb_now;
    assign _7194 = f_viol_now ? _7193 : f_beat;
    assign _7197 = _1388 ? _7196 : _7194;
    assign _7190 = _375 == _1472;
    assign _7198 = _7190 ? _7197 : f_beat;
    assign _7189 = _375 == _1471;
    assign _7201 = _7189 ? _7200 : _7198;
    assign _7203 = _2515 ? _1267 : _7201;
    assign _331 = _7203;
    always @(posedge _368) begin
        if (_366)
            f_beat <= _1267;
        else
            f_beat <= _331;
    end
    assign _7206 = f_beat == _3586;
    assign _7207 = _7206 ? _341 : _380;
    assign _7204 = _375 == _1471;
    assign _7208 = _7204 ? _7207 : _380;
    assign _332 = _7208;
    always @(posedge _368) begin
        if (_366)
            _380 <= _1546;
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
    assign _730 = _427 & _729;
    assign _820 = _730 & _819;
    assign _867 = _820 & _866;
    assign f_in_eval = _375 == _1472;
    assign _868 = f_in_eval & _867;
    assign _877 = _868 & _876;
    assign f_fire0 = _877 & _909;
    assign _1287 = f_fire0 | f_fire1;
    assign _1288 = _1287 | f_fire2;
    assign _1388 = _1288 | f_fire3;
    assign _7472 = _1388 ? _7471 : _7469;
    assign _7457 = _375 == _1530;
    assign _7459 = _7457 ? _2720 : _375;
    assign _7455 = _375 == _1472;
    assign _7473 = _7455 ? _7472 : _7459;
    assign _7454 = _375 == _1471;
    assign _7476 = _7454 ? _7475 : _7473;
    assign _7211 = _1458[1:1];
    assign _7210 = _3767 == _2398;
    assign _7212 = _7210 ? _7211 : _1259;
    assign _7213 = _3765 ? _7212 : _1259;
    assign _333 = _7213;
    always @(posedge _368) begin
        if (_366)
            _2518 <= _1259;
        else
            _2518 <= _333;
    end
    assign _7478 = _2518 ? _2720 : _7476;
    assign _7216 = _1458[5:0];
    assign _7215 = _3767 == _2383;
    assign _7217 = _7215 ? _7216 : _2511;
    assign _7218 = _3765 ? _7217 : _2511;
    assign _334 = _7218;
    always @(posedge _368) begin
        if (_366)
            _2511 <= _2792;
        else
            _2511 <= _334;
    end
    assign _2512 = { gnd,
                     _2511 };
    assign _2513 = _2512 < _1570;
    assign _7221 = _1458[5:0];
    assign _7220 = _3767 == _2388;
    assign _7222 = _7220 ? _7221 : _2506;
    assign _7223 = _3765 ? _7222 : _2506;
    assign _335 = _7223;
    always @(posedge _368) begin
        if (_366)
            _2506 <= _2792;
        else
            _2506 <= _335;
    end
    assign gnd = 1'b0;
    assign _2507 = { gnd,
                     _2506 };
    assign _2508 = _2507 < _1570;
    assign _2514 = _2508 & _2513;
    assign _7230 = _7229 ? _1458 : _7226;
    assign _7231 = _3854 ? _7230 : _7226;
    assign _336 = _7231;
    always @(posedge _368) begin
        if (_366)
            _7226 <= _1480;
        else
            _7226 <= _336;
    end
    assign _7238 = _7237 ? _1458 : _7234;
    assign _7239 = _3854 ? _7238 : _7234;
    assign _337 = _7239;
    always @(posedge _368) begin
        if (_366)
            _7234 <= _1480;
        else
            _7234 <= _337;
    end
    assign _7246 = _7245 ? _1458 : _7242;
    assign _7247 = _3854 ? _7246 : _7242;
    assign _338 = _7247;
    always @(posedge _368) begin
        if (_366)
            _7242 <= _1480;
        else
            _7242 <= _338;
    end
    assign _7254 = _7253 ? _1458 : _7250;
    assign _7255 = _3854 ? _7254 : _7250;
    assign _339 = _7255;
    always @(posedge _368) begin
        if (_366)
            _7250 <= _1480;
        else
            _7250 <= _339;
    end
    assign _7443 = { _7250,
                     _7242,
                     _7234,
                     _7226 };
    assign _7441 = 32'b11111111111111111111111111111111;
    assign _7370 = 32'b11101101101110001000001100100000;
    assign _7368 = _7362[31:1];
    assign _7369 = { _1259,
                     _7368 };
    assign _7371 = _7369 ^ _7370;
    assign _7365 = _7362[31:1];
    assign _7366 = { _1259,
                     _7365 };
    assign _7358 = _7352[31:1];
    assign _7359 = { _1259,
                     _7358 };
    assign _7361 = _7359 ^ _7370;
    assign _7355 = _7352[31:1];
    assign _7356 = { _1259,
                     _7355 };
    assign _7348 = _7342[31:1];
    assign _7349 = { _1259,
                     _7348 };
    assign _7351 = _7349 ^ _7370;
    assign _7345 = _7342[31:1];
    assign _7346 = { _1259,
                     _7345 };
    assign _7338 = _7332[31:1];
    assign _7339 = { _1259,
                     _7338 };
    assign _7341 = _7339 ^ _7370;
    assign _7335 = _7332[31:1];
    assign _7336 = { _1259,
                     _7335 };
    assign _7328 = _7322[31:1];
    assign _7329 = { _1259,
                     _7328 };
    assign _7331 = _7329 ^ _7370;
    assign _7325 = _7322[31:1];
    assign _7326 = { _1259,
                     _7325 };
    assign _7318 = _7312[31:1];
    assign _7319 = { _1259,
                     _7318 };
    assign _7321 = _7319 ^ _7370;
    assign _7315 = _7312[31:1];
    assign _7316 = { _1259,
                     _7315 };
    assign _7308 = _7302[31:1];
    assign _7309 = { _1259,
                     _7308 };
    assign _7311 = _7309 ^ _7370;
    assign _7305 = _7302[31:1];
    assign _7306 = { _1259,
                     _7305 };
    assign _7298 = _7292[31:1];
    assign _7299 = { _1259,
                     _7298 };
    assign _7301 = _7299 ^ _7370;
    assign _7295 = _7292[31:1];
    assign _7296 = { _1259,
                     _7295 };
    assign _7289 = _341[127:120];
    assign _7288 = _341[119:112];
    assign _7287 = _341[111:104];
    assign _7286 = _341[103:96];
    assign _7285 = _341[95:88];
    assign _7284 = _341[87:80];
    assign _7283 = _341[79:72];
    assign _7282 = _341[71:64];
    assign _7281 = _341[63:56];
    assign _7280 = _341[55:48];
    assign _7279 = _341[47:40];
    assign _7278 = _341[39:32];
    assign _7277 = _341[31:24];
    assign _7276 = _341[23:16];
    assign _7275 = _341[15:8];
    assign _341 = ram_rec_rdata;
    assign _7274 = _341[7:0];
    assign _7271 = 13'b0000000000001;
    assign _7272 = f_sw_cnt - _7271;
    assign _7273 = _7272[3:0];
    always @* begin
        case (_7273)
        0:
            _7290 <= _7274;
        1:
            _7290 <= _7275;
        2:
            _7290 <= _7276;
        3:
            _7290 <= _7277;
        4:
            _7290 <= _7278;
        5:
            _7290 <= _7279;
        6:
            _7290 <= _7280;
        7:
            _7290 <= _7281;
        8:
            _7290 <= _7282;
        9:
            _7290 <= _7283;
        10:
            _7290 <= _7284;
        11:
            _7290 <= _7285;
        12:
            _7290 <= _7286;
        13:
            _7290 <= _7287;
        14:
            _7290 <= _7288;
        default:
            _7290 <= _7289;
        endcase
    end
    assign _7291 = { _3991,
                     _7290 };
    assign _7268 = f_sw_cnt == _1274;
    assign _7269 = ~ _7268;
    assign _7373 = _7269 ? _7372 : _7266;
    assign _7266 = _7261 ? _7441 : _7264;
    assign _7374 = f_sweeping ? _7373 : _7266;
    assign _342 = _7374;
    always @(posedge _368) begin
        if (_366)
            _7264 <= _7441;
        else
            _7264 <= _342;
    end
    assign _7292 = _7264 ^ _7291;
    assign _7293 = _7292[0:0];
    assign _7302 = _7293 ? _7301 : _7296;
    assign _7303 = _7302[0:0];
    assign _7312 = _7303 ? _7311 : _7306;
    assign _7313 = _7312[0:0];
    assign _7322 = _7313 ? _7321 : _7316;
    assign _7323 = _7322[0:0];
    assign _7332 = _7323 ? _7331 : _7326;
    assign _7333 = _7332[0:0];
    assign _7342 = _7333 ? _7341 : _7336;
    assign _7343 = _7342[0:0];
    assign _7352 = _7343 ? _7351 : _7346;
    assign _7353 = _7352[0:0];
    assign _7362 = _7353 ? _7361 : _7356;
    assign _7363 = _7362[0:0];
    assign _7372 = _7363 ? _7371 : _7366;
    assign _7442 = _7372 ^ _7441;
    assign f_sw_match = _7442 == _7443;
    assign _7445 = f_sw_last ? f_sw_match : _7440;
    assign _7447 = _7428 ? _1259 : _7445;
    assign _1915 = ~ f_sweeping;
    assign _1914 = _1913 & _1508;
    assign f_store_we = _1914 & _1915;
    assign _7435 = f_store_we | _7425;
    assign _7436 = _7435 | f_spec_we;
    assign _7438 = _7436 ? _1259 : f_image_valid;
    assign _7440 = _7261 ? _1259 : _7438;
    assign _1569 = 7'b1000000;
    assign _7387 = _1569 < _7377;
    assign _7381 = _1458[6:0];
    assign _7382 = _7380 ? _7381 : _7377;
    assign _7383 = _3854 ? _7382 : _7377;
    assign _343 = _7383;
    always @(posedge _368) begin
        if (_366)
            _7377 <= _1467;
        else
            _7377 <= _343;
    end
    assign _7385 = _7377 == _1467;
    assign _7388 = _7385 | _7387;
    assign _7390 = _7388 ? _1569 : _7377;
    assign _7391 = f_spec_we ? _7390 : _1570;
    assign _344 = _7391;
    always @(posedge _368) begin
        if (_366)
            _1570 <= _1569;
        else
            _1570 <= _344;
    end
    assign _1572 = { _1570,
                     _2792 };
    assign _7395 = f_sw_cnt + _7271;
    assign _7393 = _7261 ? _1274 : f_sw_cnt;
    assign _7396 = f_sweeping ? _7395 : _7393;
    assign _345 = _7396;
    always @(posedge _368) begin
        if (_366)
            f_sw_cnt <= _1274;
        else
            f_sw_cnt <= _345;
    end
    assign f_sw_last = f_sw_cnt == _1572;
    assign _7431 = f_sw_last ? _1259 : _7421;
    assign _7378 = _1528[3:0];
    assign _7380 = _7378 == _2328;
    assign _7399 = _7380 ? _3843 : _1259;
    assign _7400 = _3854 ? _7399 : _1259;
    assign _346 = _7400;
    always @(posedge _368) begin
        if (_366)
            _4011 <= _1259;
        else
            _4011 <= _346;
    end
    assign f_spec_we = _4011 & _1508;
    assign _7227 = _1528[3:0];
    assign _7229 = _7227 == _2358;
    assign _7403 = _7229 ? _3843 : _1259;
    assign _7235 = _1528[3:0];
    assign _7237 = _7235 == _2353;
    assign _7405 = _7237 ? _3843 : _7403;
    assign _7243 = _1528[3:0];
    assign _7245 = _7243 == _2348;
    assign _7407 = _7245 ? _3843 : _7405;
    assign _7251 = _1528[3:0];
    assign _7253 = _7251 == _2343;
    assign _7409 = _7253 ? _3843 : _7407;
    assign _3853 = _1528[4:4];
    assign _3850 = _1528[5:5];
    assign _3851 = ~ _3850;
    assign _3848 = _1442 == _1267;
    assign _3849 = _1441 & _3848;
    assign _3852 = _3849 & _3851;
    assign _3854 = _3852 & _3853;
    assign _7410 = _3854 ? _7409 : _1259;
    assign _347 = _7410;
    always @(posedge _368) begin
        if (_366)
            _7425 <= _1259;
        else
            _7425 <= _347;
    end
    assign _2474 = _1528[3:0];
    assign _2476 = _2474 == _2322;
    assign _7413 = _2476 ? _3843 : _1259;
    assign _1543 = _1442 == _3568;
    assign _1544 = _1441 & _1543;
    assign _7414 = _1544 ? _7413 : _1259;
    assign _348 = _7414;
    always @(posedge _368) begin
        if (_366)
            _1913 <= _1259;
        else
            _1913 <= _348;
    end
    assign _7422 = _2499 | _1913;
    assign _7426 = _7422 | _7425;
    assign _7427 = _7426 | f_spec_we;
    assign _7428 = f_sweeping & _7427;
    assign _7433 = _7428 ? _1259 : _7431;
    assign _7260 = ~ f_sweeping;
    assign _7417 = _1458[4:4];
    assign _7416 = _3767 == _2398;
    assign _7418 = _7416 ? _7417 : _1259;
    assign _7419 = _3765 ? _7418 : _1259;
    assign _349 = _7419;
    always @(posedge _368) begin
        if (_366)
            _7258 <= _1259;
        else
            _7258 <= _349;
    end
    assign _7259 = _7258 & _1508;
    assign _7261 = _7259 & _7260;
    assign _7421 = _7261 ? _3843 : f_sweeping;
    assign _7434 = f_sweeping ? _7433 : _7421;
    assign _350 = _7434;
    always @(posedge _368) begin
        if (_366)
            f_sweeping <= _1259;
        else
            f_sweeping <= _350;
    end
    assign _7448 = f_sweeping ? _7447 : _7440;
    assign _351 = _7448;
    always @(posedge _368) begin
        if (_366)
            f_image_valid <= _1259;
        else
            f_image_valid <= _351;
    end
    assign _7451 = _1458[0:0];
    assign _3767 = _1528[3:0];
    assign _7450 = _3767 == _2398;
    assign _7452 = _7450 ? _7451 : _1259;
    assign _3763 = _1528[4:4];
    assign _3764 = ~ _3763;
    assign _3760 = _1528[5:5];
    assign _3761 = ~ _3760;
    assign _3758 = _1442 == _1267;
    assign _1440 = ~ _1439;
    assign _1435 = _1429 & _1434;
    assign _1441 = _1435 & _1440;
    assign _3759 = _1441 & _3758;
    assign _3762 = _3759 & _3761;
    assign _3765 = _3762 & _3764;
    assign _7453 = _3765 ? _7452 : _1259;
    assign _352 = _7453;
    always @(posedge _368) begin
        if (_366)
            _2499 <= _1259;
        else
            _2499 <= _352;
    end
    assign _2503 = _2499 & f_image_valid;
    assign _2515 = _2503 & _2514;
    assign _7480 = _2515 ? _1471 : _7478;
    assign _353 = _7480;
    always @(posedge _368) begin
        if (_366)
            _375 <= _2720;
        else
            _375 <= _353;
    end
    assign _1508 = _375 == _2720;
    assign _2746 = ~ _1508;
    assign _354 = _2746;
    assign _7544 = { _354,
                     _122,
                     _120,
                     _113,
                     _7542,
                     _7543,
                     _110,
                     _109 };
    assign _7541 = _1528[3:0];
    always @* begin
        case (_7541)
        0:
            _7558 <= _7544;
        1:
            _7558 <= _1391;
        2:
            _7558 <= _7546;
        3:
            _7558 <= _7548;
        4:
            _7558 <= _2605;
        5:
            _7558 <= _776;
        6:
            _7558 <= _7549;
        7:
            _7558 <= _7551;
        8:
            _7558 <= _7552;
        9:
            _7558 <= _7553;
        10:
            _7558 <= _7554;
        11:
            _7558 <= _7555;
        12:
            _7558 <= _7556;
        13:
            _7558 <= _7557;
        14:
            _7558 <= _5154;
        default:
            _7558 <= _5147;
        endcase
    end
    assign _7540 = _1528[4:4];
    assign _7576 = _7540 ? _7575 : _7558;
    assign _7499 = _1528[15:3];
    assign _7501 = { _7499,
                     _1267 };
    assign _7498 = _1528 + _7181;
    assign _7493 = _1528[2:0];
    assign _7495 = _7493 == _3592;
    assign _7492 = _1442 == _3580;
    assign _7496 = _7492 & _7495;
    assign _7502 = _7496 ? _7501 : _7498;
    assign _7488 = _1528[15:8];
    assign _7489 = { _7488,
                     _1458 };
    assign _7485 = _1528[7:0];
    assign _7486 = { _1458,
                     _7485 };
    assign _7484 = _1432 == _1471;
    assign _7487 = _7484 ? _7486 : _1528;
    assign _7482 = _1432 == _1472;
    assign _7490 = _7482 ? _7489 : _7487;
    assign _7503 = _1434 ? _7502 : _7490;
    assign _7504 = _1429 ? _7503 : _1528;
    assign _355 = _7504;
    always @(posedge _368) begin
        if (_366)
            _1528 <= _1371;
        else
            _1528 <= _355;
    end
    assign _7539 = _1528[5:5];
    assign _7599 = _7539 ? _7598 : _7576;
    assign _1442 = _1438[2:0];
    always @* begin
        case (_1442)
        0:
            _7623 <= _7599;
        1:
            _7623 <= _1480;
        2:
            _7623 <= _7606;
        3:
            _7623 <= _7616;
        4:
            _7623 <= _1480;
        5:
            _7623 <= _7619;
        6:
            _7623 <= _1480;
        default:
            _7623 <= _7622;
        endcase
    end
    assign _357 = mosi;
    always @(posedge _368) begin
        if (_366)
            _1454 <= _1259;
        else
            _1454 <= _357;
    end
    always @(posedge _368) begin
        if (_366)
            _1457 <= _1259;
        else
            _1457 <= _1454;
    end
    assign _7505 = _1458[6:0];
    assign _7506 = _1423 ? _7505 : _1451;
    assign _358 = _7506;
    always @(posedge _368) begin
        if (_366)
            _1451 <= _1467;
        else
            _1451 <= _358;
    end
    assign _1458 = { _1451,
                     _1457 };
    assign _7512 = _1432 == _2720;
    assign _7513 = _7512 ? _1458 : _1438;
    assign _7514 = _1429 ? _7513 : _1438;
    assign _7516 = _7510 ? _1480 : _7514;
    assign _359 = _7516;
    always @(posedge _368) begin
        if (_366)
            _1438 <= _1480;
        else
            _1438 <= _359;
    end
    assign _1439 = _1438[7:7];
    assign _7521 = _1432 + _1471;
    assign _7518 = _1432 == _1530;
    assign _7519 = ~ _7518;
    assign _7522 = _7519 ? _7521 : _1432;
    assign _1428 = _1426 == _3604;
    assign _1429 = _1423 & _1428;
    assign _7523 = _1429 ? _7522 : _1432;
    assign _7525 = _7510 ? _2720 : _7523;
    assign _360 = _7525;
    always @(posedge _368) begin
        if (_366)
            _1432 <= _2720;
        else
            _1432 <= _360;
    end
    assign _1434 = _1432 == _1530;
    assign _7537 = _1434 & _1439;
    assign _7624 = _7537 ? _7623 : _1480;
    assign _7534 = _7533[6:0];
    assign _7536 = { _7534,
                     _1259 };
    assign _7527 = _1426 + _3568;
    assign _1422 = ~ _1421;
    assign _1418 = _1411 & _1417;
    assign _1423 = _1418 & _1422;
    assign _7528 = _1423 ? _7527 : _1426;
    assign _7530 = _7510 ? _1267 : _7528;
    assign _361 = _7530;
    always @(posedge _368) begin
        if (_366)
            _1426 <= _1267;
        else
            _1426 <= _361;
    end
    assign _3994 = _1426 == _1267;
    assign _7625 = _3994 ? _7624 : _7536;
    always @(posedge _368) begin
        if (_366)
            _1421 <= _1259;
        else
            _1421 <= _1417;
    end
    assign _363 = sck;
    always @(posedge _368) begin
        if (_366)
            _1414 <= _1259;
        else
            _1414 <= _363;
    end
    always @(posedge _368) begin
        if (_366)
            _1417 <= _1259;
        else
            _1417 <= _1414;
    end
    assign _3987 = ~ _1417;
    assign _3988 = _1411 & _3987;
    assign _3989 = _3988 & _1421;
    assign _7626 = _3989 ? _7625 : _7533;
    assign _7509 = ~ _1410;
    always @(posedge _368) begin
        if (_366)
            _7508 <= vdd;
        else
            _7508 <= _1410;
    end
    assign _7510 = _7508 & _7509;
    assign _7630 = _7510 ? _7629 : _7626;
    assign _364 = _7630;
    always @(posedge _368) begin
        if (_366)
            _7533 <= _1480;
        else
            _7533 <= _364;
    end
    assign _7631 = _7533[7:7];
    assign vdd = 1'b1;
    assign _366 = clear;
    assign _368 = clock;
    assign _370 = cs_n;
    always @(posedge _368) begin
        if (_366)
            _1408 <= vdd;
        else
            _1408 <= _370;
    end
    always @(posedge _368) begin
        if (_366)
            _1410 <= vdd;
        else
            _1410 <= _1408;
    end
    assign _1411 = ~ _1410;
    assign _7632 = _1411 & _7631;
    assign miso = _7632;
    assign irq = _2819;
    assign viol = _2790;
    assign entry = f_in_fetch;
    assign dbg = _2785;
    assign pins_out = _2733;
    assign pins_oe = _2698;
    assign ram_rec_addr = _2496;
    assign ram_rec_re = _2470;
    assign ram_rec_we = _2404;
    assign ram_rec_wdata = _2403;
    assign ram_cov_addr = _1541;
    assign ram_cov_re = _1522;
    assign ram_cov_we = _1519;
    assign ram_cov_wdata = _1503;

endmodule
