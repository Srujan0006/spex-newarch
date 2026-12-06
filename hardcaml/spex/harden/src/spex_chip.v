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

    wire [11:0] _1440;
    wire _1437;
    wire _1438;
    wire [11:0] _1439;
    wire _1441;
    wire [11:0] _1442;
    wire [11:0] _1443;
    wire [11:0] _1429;
    wire [11:0] _1227;
    wire [11:0] _1224;
    wire [12:0] _1221;
    wire [9:0] _1218;
    wire [12:0] _1219;
    wire [12:0] _1220;
    wire [2:0] _1214;
    reg [2:0] _1194;
    wire [2:0] _1;
    reg [2:0] _1215;
    wire [12:0] _1216;
    wire [12:0] _1201;
    wire [12:0] _1200;
    wire [15:0] _1195;
    wire _1199;
    wire [12:0] _1202;
    wire [12:0] _2;
    reg [12:0] _1211;
    wire _1217;
    wire [12:0] _1222;
    wire [12:0] _1208;
    wire _1223;
    wire [11:0] _1226;
    wire _1206;
    wire [15:0] _1203;
    wire _1204;
    wire _3;
    reg _1207;
    wire [11:0] _1228;
    wire [11:0] _4;
    reg [11:0] _1430;
    wire [11:0] _1231;
    reg [1:0] _1197;
    reg [15:0] _1198;
    wire [15:0] _1229;
    wire _1230;
    wire [11:0] _1233;
    wire [11:0] _5;
    reg [11:0] _1427;
    wire _1431;
    wire _1432;
    wire [11:0] _1433;
    wire [11:0] _1424;
    wire _1434;
    wire [11:0] _1435;
    wire [7:0] _1422;
    wire _1423;
    wire [11:0] _1436;
    wire [7:0] _1420;
    wire [7:0] _1419;
    wire [1:0] _1414;
    wire [1:0] _1413;
    wire _1347;
    wire _1339;
    wire _1348;
    wire _6;
    reg _1412;
    wire [1:0] _1415;
    wire [6:0] _1409;
    wire [8:0] _1416;
    wire [7:0] _1407;
    wire [8:0] _1408;
    wire [8:0] _1417;
    wire _1418;
    wire [7:0] _1421;
    wire [31:0] _1444;
    wire [31:0] _1389;
    wire [23:0] _1401;
    wire [31:0] _1402;
    wire [31:0] _1403;
    wire [31:0] _7;
    reg [31:0] _1390;
    wire [31:0] _1445;
    wire _1461;
    wire _1459;
    wire _1454;
    wire _1452;
    wire _1451;
    wire _1453;
    wire _1455;
    wire f_host_cov_we;
    wire _1463;
    wire _1462;
    wire _1464;
    wire [7:0] _11;
    reg [7:0] _1482;
    wire [7:0] _1474;
    wire [7:0] _1475;
    wire [7:0] _1476;
    wire [7:0] _12;
    reg [7:0] _1467;
    wire [7:0] _1477;
    wire [7:0] _1478;
    wire [7:0] _1479;
    wire [7:0] _1483;
    wire [127:0] _1488;
    wire [119:0] _1490;
    wire [127:0] _1491;
    wire [127:0] _1492;
    wire [127:0] _14;
    reg [127:0] _1489;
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
    wire [7:0] _2336;
    wire [3:0] _2334;
    wire [3:0] _2333;
    wire _2335;
    wire [7:0] _2337;
    wire [7:0] _2331;
    wire [3:0] _2329;
    wire [3:0] _2328;
    wire _2330;
    wire [7:0] _2332;
    wire [7:0] _2326;
    wire [3:0] _2324;
    wire [3:0] _2323;
    wire _2325;
    wire [7:0] _2327;
    wire [7:0] _2321;
    wire [3:0] _2319;
    wire [3:0] _2318;
    wire _2320;
    wire [7:0] _2322;
    wire [7:0] _2316;
    wire [3:0] _2314;
    wire [3:0] _2313;
    wire _2315;
    wire [7:0] _2317;
    wire [7:0] _1499;
    wire [7:0] _15;
    reg [7:0] _1498;
    wire [7:0] _1526;
    wire [7:0] _16;
    reg [7:0] _1525;
    wire [7:0] _1922;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2296;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2311;
    wire [7:0] _2310;
    wire [3:0] _2308;
    wire [3:0] _2307;
    wire _2309;
    wire [7:0] _2312;
    wire [127:0] _2388;
    wire [127:0] _2389;
    wire _2390;
    wire _2444;
    wire _2455;
    wire _2391;
    wire _2456;
    wire [1:0] _2480;
    wire [7:0] _2481;
    wire [7:0] _2478;
    wire [7:0] _2463;
    wire [7:0] _2464;
    wire [7:0] _2465;
    wire [7:0] _22;
    reg [7:0] _2459;
    wire [7:0] _2473;
    wire [7:0] _2474;
    wire [7:0] _2479;
    wire [7:0] _2482;
    wire [7:0] _2666;
    wire [7:0] _2667;
    wire [7:0] _2530;
    wire [7:0] _2528;
    wire [7:0] _2527;
    wire [7:0] _2526;
    wire [7:0] _2525;
    reg [7:0] _2529;
    wire [7:0] _2531;
    wire [7:0] _2532;
    wire [7:0] _2523;
    wire [7:0] _2524;
    wire [7:0] _2533;
    wire [7:0] _2567;
    wire [7:0] _2568;
    wire [7:0] _2570;
    wire [7:0] _2572;
    wire [7:0] _24;
    reg [7:0] f_poe;
    wire [7:0] _2668;
    wire [7:0] _2693;
    wire _2663;
    wire _2662;
    wire _2660;
    wire _2661;
    wire _2659;
    wire _2658;
    wire _2657;
    wire [2:0] _2656;
    reg _2664;
    wire _2654;
    wire _2653;
    wire _2651;
    wire _2652;
    wire _2650;
    wire _2649;
    wire _2648;
    wire [2:0] _2647;
    reg _2655;
    wire _2645;
    wire _2644;
    wire _2642;
    wire _2643;
    wire _2641;
    wire _2640;
    wire _2639;
    wire [2:0] _2638;
    reg _2646;
    wire _2636;
    wire _2635;
    wire _2633;
    wire _2634;
    wire _2632;
    wire _2631;
    wire _2630;
    wire [2:0] _2629;
    reg _2637;
    wire _2627;
    wire _2626;
    wire _2624;
    wire _2625;
    wire _2623;
    wire _2622;
    wire _2621;
    wire [2:0] _2620;
    reg _2628;
    wire _2618;
    wire _2617;
    wire _2615;
    wire _2616;
    wire _2614;
    wire _2613;
    wire _2612;
    wire [2:0] _2611;
    reg _2619;
    wire _2609;
    wire _2608;
    wire _2606;
    wire _2607;
    wire _2605;
    wire _2604;
    wire _2603;
    wire [2:0] _2602;
    reg _2610;
    wire _2600;
    wire _2599;
    wire _2595;
    wire _2596;
    wire _2594;
    wire _2593;
    wire [2:0] _2685;
    wire _2682;
    wire [1:0] _2683;
    wire [3:0] _2684;
    wire [6:0] _2686;
    wire [7:0] _2687;
    wire [7:0] _2688;
    wire _2564;
    wire _2563;
    wire _2562;
    wire _2560;
    wire _2561;
    wire _2558;
    wire _2559;
    wire _2555;
    wire _2556;
    wire _2557;
    wire _2552;
    wire _2553;
    wire _2554;
    wire _2549;
    wire _2548;
    wire _2550;
    wire _2547;
    wire _2551;
    wire [7:0] _2565;
    wire _2534;
    wire _2540;
    wire [7:0] _2566;
    wire [7:0] _2680;
    wire [7:0] _2676;
    wire [7:0] _2674;
    wire [7:0] _2673;
    wire [7:0] _2672;
    wire [7:0] _2671;
    reg [7:0] _2675;
    wire [7:0] _2677;
    wire [7:0] _2678;
    wire [7:0] _2521;
    wire [7:0] _2519;
    wire [7:0] _2518;
    wire [7:0] _2517;
    wire [7:0] _2516;
    reg [7:0] _2520;
    wire [7:0] _2522;
    wire [7:0] _2669;
    wire [7:0] _2670;
    wire [7:0] _2679;
    wire [7:0] _2681;
    wire [7:0] _2689;
    wire [1:0] _2509;
    wire _2510;
    wire _2511;
    wire _2512;
    wire [7:0] _2690;
    wire [7:0] _2692;
    wire [7:0] _26;
    reg [7:0] f_pout;
    wire _2590;
    wire [23:0] _2585;
    wire [2:0] _2586;
    reg _2601;
    wire [7:0] _2665;
    wire [7:0] _2694;
    reg [1:0] _2738;
    wire [3:0] _2745;
    reg _2704;
    wire [3:0] _2711;
    reg [1:0] _2700;
    wire [1:0] _2697;
    wire [3:0] _2701;
    wire [3:0] _2696;
    wire [1:0] _2695;
    reg [3:0] _2746;
    reg _2751;
    wire _7135;
    wire _7134;
    wire [7:0] _7136;
    wire [7:0] _2807;
    wire [7:0] _32;
    reg [7:0] _2786;
    wire [7:0] _33;
    wire [7:0] _7129;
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
    wire _2970;
    wire _2971;
    reg [7:0] _2972;
    wire [4:0] _2963;
    wire _2964;
    wire _2965;
    reg [7:0] _2966;
    wire [4:0] _2957;
    wire _2958;
    wire _2959;
    reg [7:0] _2960;
    wire [4:0] _2951;
    wire _2952;
    wire _2953;
    reg [7:0] _2954;
    wire [4:0] _2945;
    wire _2946;
    wire _2947;
    reg [7:0] _2948;
    wire [4:0] _2939;
    wire _2940;
    wire _2941;
    reg [7:0] _2942;
    wire [4:0] _2933;
    wire _2934;
    wire _2935;
    reg [7:0] _2936;
    wire [4:0] _2927;
    wire _2928;
    wire _2929;
    reg [7:0] _2930;
    wire [4:0] _2921;
    wire _2922;
    wire _2923;
    reg [7:0] _2924;
    wire [4:0] _2915;
    wire _2916;
    wire _2917;
    reg [7:0] _2918;
    wire [4:0] _2909;
    wire _2910;
    wire _2911;
    reg [7:0] _2912;
    wire [4:0] _2903;
    wire _2904;
    wire _2905;
    reg [7:0] _2906;
    wire [4:0] _2897;
    wire _2898;
    wire _2899;
    reg [7:0] _2900;
    wire [4:0] _2891;
    wire _2892;
    wire _2893;
    reg [7:0] _2894;
    wire [4:0] _2885;
    wire _2886;
    wire _2887;
    reg [7:0] _2888;
    wire [4:0] _2879;
    wire _2880;
    wire _2881;
    reg [7:0] _2882;
    wire [4:0] _2873;
    wire _2874;
    wire _2875;
    reg [7:0] _2876;
    wire [4:0] _2867;
    wire _2868;
    wire _2869;
    reg [7:0] _2870;
    wire [4:0] _2861;
    wire _2862;
    wire _2863;
    reg [7:0] _2864;
    wire [4:0] _2855;
    wire _2856;
    wire _2857;
    reg [7:0] _2858;
    wire [4:0] _2849;
    wire _2850;
    wire _2851;
    reg [7:0] _2852;
    wire [4:0] _2843;
    wire _2844;
    wire _2845;
    reg [7:0] _2846;
    wire [4:0] _2837;
    wire _2838;
    wire _2839;
    reg [7:0] _2840;
    wire [4:0] _2831;
    wire [4:0] _2814;
    wire [4:0] _2815;
    wire [4:0] _34;
    reg [4:0] _2812;
    wire _2832;
    wire _2833;
    reg [7:0] _2834;
    wire [4:0] _2827;
    wire [4:0] _2828;
    wire [4:0] _35;
    reg [4:0] _2825;
    reg [7:0] _3021;
    wire [7:0] _36;
    wire [7:0] _7126;
    wire [7:0] _7120;
    wire [7:0] _7119;
    wire [7:0] _7118;
    wire [7:0] _7117;
    wire [7:0] _7116;
    wire [2:0] _3560;
    wire _3561;
    wire _3562;
    wire [47:0] _3559;
    reg [47:0] _3563;
    wire [2:0] _3554;
    wire _3555;
    wire _3556;
    reg [47:0] _3557;
    wire [2:0] _3548;
    wire _3549;
    wire _3550;
    reg [47:0] _3551;
    wire [2:0] _3542;
    wire _3543;
    wire _3544;
    reg [47:0] _3545;
    wire [2:0] _3536;
    wire _3537;
    wire _3538;
    reg [47:0] _3539;
    wire [2:0] _3530;
    wire _3531;
    wire _3532;
    reg [47:0] _3533;
    wire [2:0] _3524;
    wire _3525;
    wire _3526;
    reg [47:0] _3527;
    wire [2:0] _3030;
    wire [2:0] _3031;
    wire [2:0] _37;
    reg [2:0] _3028;
    wire _3519;
    wire _3520;
    wire [1:0] _2733;
    wire [1:0] _2735;
    wire [2:0] _3499;
    wire [28:0] _3039;
    wire [28:0] _3038;
    wire [28:0] _3041;
    wire [28:0] _3042;
    wire [2:0] _3035;
    wire _3037;
    wire [28:0] _3043;
    wire [28:0] _38;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3497;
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
    wire [2:0] _39;
    reg [2:0] _3048;
    wire _3488;
    wire [2:0] _3490;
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
    wire [2:0] _40;
    reg [2:0] _3069;
    wire _3485;
    wire [2:0] _3487;
    wire [2:0] _3491;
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
    wire [2:0] _41;
    reg [2:0] _3090;
    wire _3481;
    wire [2:0] _3483;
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
    wire [2:0] _42;
    reg [2:0] _3111;
    wire _3478;
    wire [2:0] _3480;
    wire [2:0] _3484;
    wire [2:0] _3492;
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
    wire [2:0] _43;
    reg [2:0] _3132;
    wire _3473;
    wire [2:0] _3475;
    wire [2:0] _3166;
    wire _3162;
    wire _3163;
    wire _3160;
    wire _3164;
    wire [2:0] _3167;
    wire _3157;
    wire _3158;
    wire _3155;
    wire _3154;
    wire _3156;
    wire _3159;
    wire [2:0] _3169;
    wire _3150;
    wire [2:0] _3170;
    wire [2:0] _44;
    reg [2:0] _3153;
    wire _3470;
    wire [2:0] _3472;
    wire [2:0] _3476;
    wire [2:0] _3187;
    wire _3183;
    wire _3184;
    wire _3181;
    wire _3185;
    wire [2:0] _3188;
    wire _3178;
    wire _3179;
    wire _3176;
    wire _3175;
    wire _3177;
    wire _3180;
    wire [2:0] _3190;
    wire _3171;
    wire [2:0] _3191;
    wire [2:0] _45;
    reg [2:0] _3174;
    wire _3466;
    wire [2:0] _3468;
    wire [2:0] _3208;
    wire _3204;
    wire _3205;
    wire _3202;
    wire _3206;
    wire [2:0] _3209;
    wire _3199;
    wire _3200;
    wire _3197;
    wire _3196;
    wire _3198;
    wire _3201;
    wire [2:0] _3211;
    wire _3192;
    wire [2:0] _3212;
    wire [2:0] _46;
    reg [2:0] _3195;
    wire _3463;
    wire [2:0] _3465;
    wire [2:0] _3469;
    wire [2:0] _3477;
    wire [2:0] _3493;
    wire _3458;
    wire _3457;
    wire _3459;
    wire _3455;
    wire _3454;
    wire _3456;
    wire _3460;
    wire _3451;
    wire _3450;
    wire _3452;
    wire _3448;
    wire _3447;
    wire _3449;
    wire _3453;
    wire _3461;
    wire [2:0] _3494;
    wire [2:0] _3231;
    wire _3227;
    wire _3228;
    wire _3225;
    wire _3229;
    wire [2:0] _3232;
    wire _3222;
    wire _3223;
    wire _3221;
    wire _3224;
    wire [2:0] _3234;
    wire _3215;
    wire [2:0] _3220;
    wire _3213;
    wire [2:0] _3235;
    wire [2:0] _47;
    reg [2:0] _3218;
    wire _3436;
    wire _3435;
    wire _3437;
    wire [2:0] _3439;
    wire [2:0] _3253;
    wire _3249;
    wire _3250;
    wire _3247;
    wire _3251;
    wire [2:0] _3254;
    wire _3244;
    wire _3245;
    wire _3243;
    wire _3246;
    wire [2:0] _3256;
    wire _3237;
    wire [2:0] _3242;
    wire _3236;
    wire [2:0] _3257;
    wire [2:0] _48;
    reg [2:0] _3240;
    wire _3431;
    wire _3430;
    wire _3432;
    wire [2:0] _3434;
    wire _3440;
    wire [2:0] _3441;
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
    wire _3258;
    wire [2:0] _3279;
    wire [2:0] _49;
    reg [2:0] _3262;
    wire _3424;
    wire _3423;
    wire _3425;
    wire [2:0] _3427;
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
    wire _3419;
    wire _3418;
    wire _3420;
    wire [2:0] _3422;
    wire _3428;
    wire [2:0] _3429;
    wire _3442;
    wire [2:0] _3443;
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
    wire _3410;
    wire _3409;
    wire _3411;
    wire [2:0] _3413;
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
    wire _3405;
    wire _3404;
    wire _3406;
    wire [2:0] _3408;
    wire _3414;
    wire [2:0] _3415;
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
    wire _3398;
    wire _3397;
    wire _3399;
    wire [2:0] _3401;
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
    wire _3393;
    wire _3392;
    wire _3394;
    wire [2:0] _3396;
    wire _3402;
    wire [2:0] _3403;
    wire _3416;
    wire [2:0] _3417;
    wire _3444;
    wire [2:0] _3445;
    wire [2:0] _3446;
    wire [2:0] _3495;
    wire [2:0] _3390;
    wire _3496;
    wire [28:0] _3498;
    wire [31:0] _3500;
    wire [47:0] _3501;
    reg [47:0] _3504;
    wire [47:0] _55;
    reg [47:0] _3521;
    wire [2:0] _3514;
    wire [2:0] _3515;
    wire [2:0] _56;
    reg [2:0] _3512;
    reg [47:0] _3564;
    wire [47:0] _57;
    wire [7:0] _7115;
    wire [2:0] _7114;
    reg [7:0] _7121;
    wire [7:0] _7123;
    wire [7:0] _7112;
    wire [7:0] _7111;
    wire [7:0] _7110;
    wire [31:0] _59;
    wire _3565;
    wire _3566;
    wire [31:0] _3568;
    wire [31:0] _60;
    wire [7:0] _7109;
    wire [1:0] _7108;
    reg [7:0] _7113;
    wire [3:0] _7102;
    wire [7:0] _7103;
    wire [7:0] _7100;
    wire [3:0] _7098;
    wire [7:0] _7099;
    wire [23:0] _3569;
    wire [23:0] _61;
    wire [7:0] _7096;
    wire [7:0] _7095;
    wire [7:0] _7094;
    wire [7:0] _7093;
    wire [7:0] _7092;
    wire [7:0] _3604;
    wire [7:0] _3605;
    wire _3601;
    wire _3602;
    wire _3593;
    wire _3590;
    wire _3591;
    wire _3587;
    wire _3584;
    wire _3585;
    wire _3586;
    wire _3588;
    wire _3592;
    wire _3594;
    wire _3580;
    wire _3595;
    wire _3596;
    wire _3603;
    wire [7:0] _3606;
    wire [7:0] _3608;
    wire [7:0] _62;
    reg [7:0] _3599;
    wire [7:0] _3647;
    wire _3643;
    wire _3644;
    wire _3635;
    wire _3632;
    wire _3633;
    wire _3629;
    wire _3626;
    wire _3627;
    wire _3628;
    wire _3630;
    wire _3634;
    wire _3636;
    wire _3579;
    wire _3621;
    wire _3622;
    wire _3637;
    wire _3638;
    wire _3645;
    wire [7:0] _3648;
    wire [7:0] _3650;
    wire [7:0] _63;
    reg [7:0] _3641;
    wire [7:0] _3703;
    wire _3699;
    wire _3700;
    wire _3693;
    wire _3694;
    wire _3701;
    wire [7:0] _3704;
    wire [7:0] _3706;
    wire [7:0] _64;
    reg [7:0] _3697;
    wire [7:0] _3716;
    wire _3712;
    wire _3713;
    wire _3714;
    wire [7:0] _3717;
    wire [7:0] _3719;
    wire [7:0] _65;
    reg [7:0] _3710;
    wire [7:0] _3748;
    wire _3744;
    wire _3745;
    wire _3746;
    wire [7:0] _3749;
    wire _3733;
    wire _3732;
    wire _3734;
    wire _3735;
    wire _66;
    reg _3572;
    wire [7:0] _3751;
    wire [7:0] _67;
    reg [7:0] _3742;
    wire [39:0] _3752;
    wire [39:0] _68;
    wire [7:0] _7091;
    wire [3:0] _7090;
    reg [7:0] _7105;
    wire [6:0] _69;
    wire [7:0] _7086;
    wire [7:0] _7085;
    wire [4:0] _7082;
    wire _7080;
    wire [7:0] _7083;
    wire [7:0] _7079;
    wire [7:0] _7078;
    wire [7:0] _7077;
    wire [7:0] _7076;
    wire _3806;
    wire _3768;
    wire _3802;
    wire _3807;
    wire _3809;
    wire _70;
    reg _3805;
    wire _71;
    wire _72;
    wire _73;
    wire [7:0] _7075;
    wire [3:0] _3818;
    wire _3820;
    wire [7:0] _3821;
    wire [7:0] _3822;
    wire [7:0] _74;
    reg [7:0] _2578;
    wire [3:0] _3823;
    wire _3825;
    wire [7:0] _3826;
    wire [7:0] _3827;
    wire [7:0] _75;
    reg [7:0] _2581;
    wire [3:0] _3828;
    wire _3830;
    wire [7:0] _3831;
    wire [7:0] _3832;
    wire [7:0] _76;
    reg [7:0] _2584;
    wire [3:0] _7073;
    reg [7:0] _7088;
    wire [7:0] _7069;
    wire [2:0] _3866;
    wire [2:0] _3854;
    wire [2:0] _3855;
    wire [2:0] _3867;
    wire [2:0] _3869;
    wire [2:0] _3871;
    wire [2:0] _77;
    reg [2:0] _3851;
    wire [7:0] _3912;
    wire [2:0] _3905;
    wire [2:0] _3893;
    wire [2:0] _3894;
    wire [2:0] _3906;
    wire [2:0] _3908;
    wire [2:0] _3910;
    wire [2:0] _78;
    reg [2:0] _3890;
    wire [7:0] _3911;
    wire [15:0] _3913;
    wire [15:0] _79;
    wire [7:0] _7068;
    wire [7:0] _7067;
    wire [7:0] _7066;
    wire [23:0] _3918;
    wire [23:0] _3930;
    wire [3:0] _3926;
    wire _3928;
    wire _3924;
    wire _3922;
    wire _3925;
    wire _3929;
    wire [23:0] _3931;
    wire [23:0] _3932;
    wire [23:0] _3933;
    wire [23:0] _80;
    reg [23:0] _3919;
    wire [7:0] _7065;
    wire [31:0] _3934;
    wire [31:0] _3935;
    wire [31:0] _81;
    reg [31:0] ts_reg;
    wire [31:0] _82;
    wire [7:0] _7064;
    wire [5:0] _83;
    wire [7:0] _7063;
    wire [2:0] _4008;
    wire [2:0] _4010;
    wire [2:0] _84;
    reg [2:0] _4007;
    wire [2:0] _85;
    wire _4003;
    wire [2:0] _3993;
    wire [2:0] _3990;
    wire [2:0] _3994;
    wire [2:0] _3986;
    wire [2:0] _3987;
    wire [2:0] _3995;
    wire _3978;
    wire _3971;
    wire _3972;
    wire _3973;
    wire _3974;
    wire _3979;
    wire _3980;
    wire _3966;
    wire _3967;
    wire _3968;
    wire _3963;
    wire _3964;
    wire _4018;
    wire _4020;
    wire [1:0] _4022;
    wire _4015;
    wire _4017;
    wire [1:0] _4024;
    wire [1:0] _4025;
    wire [1:0] _86;
    reg [1:0] _3960;
    wire _3961;
    wire _3962;
    wire _3965;
    wire _3969;
    wire _87;
    reg _1406;
    wire _3954;
    wire _3953;
    wire _3955;
    wire _3951;
    wire _3948;
    wire _3943;
    wire _3944;
    wire _3945;
    wire _3946;
    wire _3949;
    wire [1:0] _1472;
    wire [1:0] _1471;
    wire _1473;
    wire _4028;
    wire _1386;
    wire _1387;
    wire _4029;
    wire _88;
    reg _1448;
    wire _3950;
    wire _3952;
    wire _3956;
    wire _3940;
    wire _3939;
    wire _3941;
    wire _3957;
    wire _3970;
    wire _3981;
    wire [2:0] _3996;
    wire _3998;
    wire _3999;
    wire _4004;
    wire _4036;
    wire _4032;
    wire _4031;
    wire _4033;
    wire _4034;
    wire _89;
    reg _3755;
    wire _4038;
    wire _90;
    reg _4002;
    wire _91;
    wire _92;
    wire [7:0] _93;
    reg [7:0] _1346;
    wire [7:0] _1343;
    wire _3737;
    wire _3738;
    wire _4039;
    wire _4040;
    wire _94;
    reg _1338;
    wire _1334;
    wire _1335;
    wire _3736;
    wire _3739;
    wire _4042;
    wire _4044;
    wire _95;
    reg _2744;
    wire _96;
    wire _3707;
    wire _4049;
    wire _4051;
    wire _97;
    reg _4047;
    wire _98;
    wire _4052;
    wire f_pkt_drop1;
    wire _99;
    wire _4054;
    wire f_pkt_drop0;
    wire _100;
    wire _4061;
    wire _4059;
    wire _3691;
    wire _3684;
    wire _3692;
    wire _3619;
    wire _3615;
    wire _3620;
    wire _4056;
    wire _101;
    wire _4057;
    wire _4058;
    wire _4060;
    wire _4062;
    wire _4064;
    wire _4066;
    wire _102;
    reg _2741;
    wire _103;
    wire [7:0] _7061;
    wire _4068;
    wire [7:0] _4069;
    wire [7:0] _4070;
    wire [7:0] _104;
    reg [7:0] _2575;
    wire [7:0] _7060;
    wire [7:0] _7058;
    wire [7:0] _7056;
    wire _105;
    wire _106;
    wire _107;
    wire _7053;
    wire _108;
    wire _7052;
    wire _2705;
    wire _2706;
    wire _109;
    wire _4079;
    wire _4080;
    wire _4082;
    wire _4073;
    wire _4072;
    wire _4074;
    wire _4075;
    wire _110;
    reg _4078;
    wire _4084;
    wire _4086;
    wire _111;
    reg _2779;
    wire [3:0] _4106;
    wire [3:0] _4104;
    wire [3:0] _4107;
    wire _3508;
    wire [2:0] _4092;
    wire _4094;
    wire _4090;
    wire _4091;
    wire _4095;
    wire _4098;
    wire _112;
    reg _3507;
    wire _3509;
    wire _3023;
    wire _3024;
    reg _4101;
    wire _113;
    wire _3025;
    wire _4102;
    wire [3:0] _4108;
    reg [3:0] _4111;
    wire [3:0] _114;
    wire _2773;
    wire _2774;
    wire [4:0] _4115;
    wire [3:0] _4112;
    wire _4114;
    wire [4:0] _4116;
    wire [4:0] _4117;
    wire [4:0] _115;
    reg [4:0] _2766;
    wire [5:0] _2767;
    wire _2768;
    wire _2769;
    wire _2763;
    wire _2770;
    wire [5:0] _2753;
    wire [4:0] _4122;
    wire _4121;
    wire [5:0] _4123;
    wire [3:0] _4118;
    wire _4120;
    wire [5:0] _4124;
    wire [5:0] _4125;
    wire [5:0] _116;
    reg [5:0] _2754;
    wire [4:0] _2755;
    wire _2757;
    wire [4:0] _2759;
    wire [5:0] _2760;
    wire _2761;
    wire _2762;
    wire _2771;
    wire _2775;
    wire _2776;
    wire _2780;
    wire _117;
    wire _4130;
    wire _4132;
    wire _4128;
    wire _4134;
    wire _4135;
    wire _4136;
    wire _4126;
    wire _4137;
    wire _4139;
    wire _118;
    reg _2710;
    wire _119;
    wire [1:0] _6985;
    wire [1:0] _6981;
    wire _6972;
    wire [1:0] _6974;
    wire _6971;
    wire [1:0] _6976;
    wire _6970;
    wire [1:0] _6978;
    wire [1:0] _6979;
    wire [7:0] _1325;
    wire _1327;
    wire _1318;
    wire [15:0] _1313;
    wire _1314;
    wire _1315;
    wire _1312;
    wire _1316;
    wire _1319;
    wire [3:0] _1309;
    wire _1311;
    wire _1320;
    wire _1307;
    wire _1303;
    wire _1304;
    wire _1301;
    wire _1305;
    wire _1308;
    wire _1299;
    wire [15:0] _1294;
    wire _1295;
    wire _1292;
    wire _1296;
    wire _1290;
    wire _1297;
    wire _1300;
    wire [1:0] _1289;
    reg _1321;
    wire _1288;
    wire _1322;
    wire _1285;
    wire [3:0] _1283;
    reg _1284;
    wire _1286;
    wire [15:0] _1278;
    wire _1280;
    wire [16:0] _1273;
    wire [15:0] _1269;
    wire [16:0] _1270;
    wire [16:0] _1271;
    reg [16:0] _1274;
    wire _1275;
    wire _1276;
    wire [15:0] _1265;
    wire _1267;
    wire [13:0] _1257;
    wire [16:0] _1258;
    wire [15:0] _1255;
    wire [16:0] _1256;
    wire [16:0] _1259;
    reg [16:0] _1262;
    wire [16:0] _1254;
    wire _1263;
    wire _1264;
    wire _1268;
    wire _1277;
    wire [1:0] _1196;
    reg [15:0] _1251;
    wire _1253;
    wire _1281;
    wire [7:0] _1245;
    wire _1247;
    wire _1248;
    wire _1244;
    wire _1249;
    wire [7:0] _1238;
    wire [7:0] _1236;
    wire [7:0] _1237;
    wire [7:0] _1239;
    wire _1241;
    wire _1242;
    wire _1250;
    wire _1282;
    wire _1287;
    wire _1323;
    wire _1324;
    wire _1328;
    wire f_fire3;
    wire [7:0] _831;
    wire _833;
    wire _819;
    wire _815;
    wire _816;
    wire _813;
    wire _817;
    wire _820;
    wire [3:0] _810;
    wire _812;
    wire _821;
    wire _805;
    wire _801;
    wire _802;
    wire _799;
    wire _803;
    wire _806;
    wire _797;
    wire [15:0] _792;
    wire _793;
    wire _787;
    wire _794;
    wire _785;
    wire _795;
    wire _798;
    wire [1:0] _784;
    reg _822;
    wire _783;
    wire _823;
    wire _775;
    wire [3:0] _707;
    reg _774;
    wire _776;
    wire [15:0] _702;
    wire _704;
    wire [15:0] _693;
    wire [16:0] _694;
    wire [16:0] _695;
    reg [16:0] _698;
    wire _699;
    wire _700;
    wire [15:0] _689;
    wire _691;
    wire [16:0] _682;
    wire [15:0] _442;
    wire [16:0] _443;
    wire [16:0] _683;
    reg [16:0] _686;
    wire [16:0] _418;
    wire _687;
    wire _688;
    wire _692;
    wire _701;
    wire [1:0] _404;
    reg [15:0] _414;
    wire _416;
    wire _705;
    wire [7:0] _398;
    wire _400;
    wire _401;
    wire _389;
    wire _402;
    wire [7:0] _382;
    wire [7:0] _380;
    wire [7:0] _381;
    wire [7:0] _383;
    wire _385;
    wire [2:0] _6710;
    wire [5:0] _4156;
    wire [5:0] _4143;
    wire [5:0] _120;
    reg [5:0] _4142;
    wire _4146;
    wire [5:0] _4147;
    wire [5:0] _4148;
    wire [5:0] _4157;
    wire _4144;
    wire [5:0] _4158;
    wire [5:0] _4159;
    wire [5:0] _121;
    reg [5:0] _1342;
    wire [5:0] _4152;
    wire [5:0] _4151;
    wire [5:0] _4150;
    wire [5:0] _4149;
    reg [5:0] _4153;
    wire _4154;
    wire _4155;
    wire [2:0] _6706;
    wire _6701;
    wire [2:0] _6703;
    wire [7:0] _2728;
    wire _2730;
    wire _2731;
    wire _2726;
    wire _2727;
    wire f_unexp_now;
    wire _4163;
    wire _4164;
    wire _4166;
    wire _4167;
    wire _4162;
    wire _4160;
    wire _4168;
    wire _122;
    reg _2723;
    wire _2724;
    wire [15:0] _6695;
    wire [15:0] _6691;
    wire [15:0] _6692;
    wire _6688;
    wire _6689;
    wire _6690;
    wire [15:0] _6693;
    wire [2:0] _6586;
    wire [2:0] _6584;
    wire [2:0] _6583;
    wire [2:0] _6582;
    wire [2:0] _6581;
    wire [7:0] _1139;
    wire _1141;
    wire _1132;
    wire _1128;
    wire _1129;
    wire _1126;
    wire _1130;
    wire _1133;
    wire [3:0] _1123;
    wire _1125;
    wire _1134;
    wire _1121;
    wire _1117;
    wire _1118;
    wire _1115;
    wire _1119;
    wire _1122;
    wire _1113;
    wire [15:0] _1108;
    wire _1109;
    wire _1103;
    wire _1110;
    wire _1101;
    wire _1111;
    wire _1114;
    wire [1:0] _1100;
    reg _1135;
    wire _1099;
    wire _1136;
    wire _1096;
    wire [3:0] _1094;
    reg _1095;
    wire _1097;
    wire [15:0] _1089;
    wire _1091;
    wire [15:0] _1080;
    wire [16:0] _1081;
    wire [16:0] _1082;
    reg [16:0] _1085;
    wire _1086;
    wire _1087;
    wire [15:0] _1076;
    wire _1078;
    wire [16:0] _1069;
    wire [15:0] _1027;
    wire [16:0] _1028;
    wire [16:0] _1070;
    reg [16:0] _1073;
    wire [16:0] _1025;
    wire _1074;
    wire _1075;
    wire _1079;
    wire _1088;
    wire [1:0] _1021;
    reg [15:0] _1022;
    wire _1024;
    wire _1092;
    wire [7:0] _1015;
    wire _1017;
    wire _1018;
    wire _1014;
    wire _1019;
    wire [7:0] _1008;
    wire [7:0] _1006;
    wire [7:0] _1007;
    wire [7:0] _1009;
    wire _1011;
    wire _1012;
    wire _1020;
    wire _1093;
    wire _1098;
    wire _1137;
    wire _1138;
    wire _1142;
    wire f_fire2;
    wire [1:0] _1146;
    wire [1:0] f_policy;
    wire _865;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _855;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _849;
    wire [7:0] _843;
    wire [7:0] f_chgmask0;
    wire [7:0] _837;
    wire [7:0] f_watch;
    wire [7:0] _838;
    wire [7:0] _844;
    wire [7:0] _850;
    wire [7:0] f_relevant;
    wire [7:0] _857;
    wire _859;
    wire _860;
    wire f_amb_now;
    wire _862;
    wire _866;
    wire [7:0] _829;
    wire [7:0] _4173;
    wire [7:0] _4174;
    wire _4170;
    wire [7:0] _4172;
    wire _4169;
    wire [7:0] _4175;
    wire [7:0] _4177;
    wire [7:0] _123;
    reg [7:0] _828;
    wire [7:0] f_multi_eff;
    wire [7:0] _1001;
    wire _1003;
    wire _994;
    wire _990;
    wire _991;
    wire _988;
    wire _992;
    wire _995;
    wire [15:0] _808;
    wire _4182;
    wire _4181;
    wire _4183;
    wire _4180;
    wire _4184;
    wire _4179;
    wire _4185;
    wire [14:0] _4178;
    wire [15:0] _4186;
    wire [15:0] _124;
    reg [15:0] _809;
    wire [3:0] _985;
    wire _987;
    wire _996;
    wire _983;
    wire _979;
    wire _980;
    wire _977;
    wire _981;
    wire _984;
    wire _975;
    wire [15:0] _970;
    wire _971;
    wire _965;
    wire _972;
    wire _963;
    wire _973;
    wire _976;
    wire [1:0] _962;
    reg _997;
    wire [1:0] _4187;
    wire [1:0] _4188;
    wire [1:0] _125;
    reg [1:0] _780;
    wire _782;
    wire _961;
    wire _998;
    wire _958;
    wire _4192;
    wire _4190;
    wire _4193;
    wire _4195;
    wire _4197;
    wire _126;
    reg _773;
    wire [15:0] _4212;
    wire [15:0] _4220;
    wire _4222;
    wire _4199;
    wire _4223;
    wire _4225;
    wire _4226;
    wire _4227;
    wire _4228;
    wire _4230;
    wire _4232;
    wire _127;
    reg _770;
    wire _4240;
    wire _4241;
    wire [4:0] _4236;
    wire _4238;
    wire _4233;
    wire _4235;
    wire _4239;
    wire _4242;
    wire [7:0] _4243;
    wire [7:0] _4244;
    wire [7:0] _128;
    reg [7:0] _4218;
    wire _4252;
    wire _4253;
    wire [4:0] _4248;
    wire _4250;
    wire _4245;
    wire _4247;
    wire _4251;
    wire _4254;
    wire [7:0] _4255;
    wire [7:0] _4256;
    wire [7:0] _129;
    reg [7:0] _4215;
    wire [15:0] _4219;
    wire _4264;
    wire _4265;
    wire [4:0] _4260;
    wire _4262;
    wire _4257;
    wire _4259;
    wire _4263;
    wire _4266;
    wire [7:0] _4267;
    wire [7:0] _4268;
    wire [7:0] _130;
    reg [7:0] _4210;
    wire _4276;
    wire _4277;
    wire [4:0] _4272;
    wire _4274;
    wire _4269;
    wire _4271;
    wire _4275;
    wire _4278;
    wire [7:0] _4279;
    wire [7:0] _4280;
    wire [7:0] _131;
    reg [7:0] _4207;
    wire [15:0] _4211;
    wire [15:0] _4319;
    wire [15:0] _4320;
    wire [15:0] _4321;
    wire _4323;
    wire _4294;
    wire _4295;
    wire _4297;
    wire _4298;
    wire _4299;
    wire _4300;
    wire _4302;
    wire _132;
    reg g_crc_bad;
    wire _4296;
    wire _4313;
    wire [5:0] _4311;
    wire _4312;
    wire _4314;
    wire _4315;
    wire _4316;
    wire _4317;
    wire _4318;
    wire _4306;
    wire _4304;
    wire _4303;
    wire _4305;
    wire _4307;
    wire _133;
    reg g_resid_chk;
    wire _4324;
    wire _4326;
    wire _4328;
    wire _134;
    reg _767;
    wire _4332;
    wire _4330;
    wire _4333;
    wire _4335;
    wire _4337;
    wire _135;
    reg _759;
    wire [15:0] _4352;
    wire [15:0] _4360;
    wire _4362;
    wire _4339;
    wire _4363;
    wire _4365;
    wire _4366;
    wire _4367;
    wire _4368;
    wire _4370;
    wire _4372;
    wire _136;
    reg _756;
    wire _4380;
    wire _4381;
    wire [4:0] _4376;
    wire _4378;
    wire _4373;
    wire _4375;
    wire _4379;
    wire _4382;
    wire [7:0] _4383;
    wire [7:0] _4384;
    wire [7:0] _137;
    reg [7:0] _4358;
    wire _4392;
    wire _4393;
    wire [4:0] _4388;
    wire _4390;
    wire _4385;
    wire _4387;
    wire _4391;
    wire _4394;
    wire [7:0] _4395;
    wire [7:0] _4396;
    wire [7:0] _138;
    reg [7:0] _4355;
    wire [15:0] _4359;
    wire _4404;
    wire _4405;
    wire [4:0] _4400;
    wire _4402;
    wire _4397;
    wire _4399;
    wire _4403;
    wire _4406;
    wire [7:0] _4407;
    wire [7:0] _4408;
    wire [7:0] _139;
    reg [7:0] _4350;
    wire _4416;
    wire _4417;
    wire [4:0] _4412;
    wire _4414;
    wire _4409;
    wire _4411;
    wire _4415;
    wire _4418;
    wire [7:0] _4419;
    wire [7:0] _4420;
    wire [7:0] _140;
    reg [7:0] _4347;
    wire [15:0] _4351;
    wire [15:0] _4459;
    wire [15:0] _4460;
    wire [15:0] _4461;
    wire _4463;
    wire _4434;
    wire _4435;
    wire _4437;
    wire _4438;
    wire _4439;
    wire _4440;
    wire _4442;
    wire _141;
    reg g_crc_bad_0;
    wire _4436;
    wire _4453;
    wire _4452;
    wire _4454;
    wire _4455;
    wire _4456;
    wire _4457;
    wire _4458;
    wire _4446;
    wire _4444;
    wire _4443;
    wire _4445;
    wire _4447;
    wire _142;
    reg g_resid_chk_0;
    wire _4464;
    wire _4466;
    wire _4468;
    wire _143;
    reg _753;
    wire _4470;
    wire [7:0] _4471;
    wire [7:0] _4472;
    wire [7:0] _144;
    reg [7:0] _743;
    wire [6:0] _744;
    wire [6:0] _740;
    wire _745;
    wire _738;
    wire _736;
    wire _734;
    wire _732;
    wire _730;
    wire _728;
    wire _726;
    wire _725;
    wire _727;
    wire _729;
    wire _731;
    wire _733;
    wire _735;
    wire _737;
    wire f_flag6;
    wire [5:0] _723;
    wire [5:0] _4491;
    wire [5:0] _4489;
    wire [5:0] _4492;
    wire _2820;
    wire _2821;
    wire _4474;
    wire _4087;
    wire _4088;
    wire _4475;
    wire _4478;
    wire _145;
    reg _2818;
    wire _2822;
    wire _2808;
    wire _4485;
    wire _4481;
    wire _4479;
    wire _4480;
    wire _4482;
    wire _4486;
    wire f_rx_push;
    wire _2809;
    wire _4487;
    wire [5:0] _4493;
    reg [5:0] _4496;
    wire [5:0] _147;
    wire _724;
    wire _720;
    wire [6:0] _6564;
    wire [7:0] _6565;
    wire _6562;
    wire _6561;
    wire _6560;
    wire _6559;
    wire _6558;
    wire _6557;
    wire _6556;
    wire _6555;
    wire [7:0] _6563;
    wire [5:0] _6547;
    wire [5:0] _6545;
    wire [5:0] _6548;
    wire _3578;
    wire _4520;
    wire _4517;
    wire _4502;
    wire _148;
    reg _3977;
    wire _4518;
    wire _3573;
    wire _3574;
    wire _2221;
    wire [2:0] _2215;
    wire _2210;
    wire g_tx_bit;
    wire _2211;
    wire _2212;
    wire _2213;
    wire [2:0] _2216;
    wire _2218;
    wire _2219;
    wire _2180;
    wire _2220;
    wire _2222;
    reg _2225;
    wire _2176;
    wire [5:0] _2163;
    wire _2168;
    wire _2169;
    wire [9:0] _2159;
    wire _2161;
    wire _2162;
    wire _2170;
    wire _6529;
    wire _6530;
    wire _6531;
    wire [1:0] _6534;
    wire _6522;
    wire _6523;
    wire _6524;
    wire _6525;
    wire [1:0] _6527;
    wire [2:0] _6508;
    wire [2:0] _6505;
    wire _6501;
    wire _6499;
    wire _6500;
    wire _6502;
    wire [2:0] _6506;
    wire _6497;
    wire [2:0] _6509;
    wire _6510;
    wire [2:0] _6491;
    wire _6487;
    wire _6485;
    wire _6486;
    wire _6488;
    wire [2:0] _6492;
    wire _6483;
    wire [2:0] _6494;
    wire _6495;
    wire _6511;
    wire _6512;
    wire _6513;
    wire _6479;
    wire _6477;
    wire _6480;
    wire [15:0] _6472;
    wire _6473;
    wire _6470;
    wire _6474;
    wire _6468;
    wire _6469;
    wire _6475;
    wire _6481;
    wire _6514;
    wire [1:0] _6516;
    wire [1:0] _6518;
    wire [1:0] _6464;
    wire _6458;
    wire [1:0] _6460;
    wire [1:0] _6462;
    wire [1:0] _6465;
    wire _4741;
    wire _4742;
    wire _149;
    reg _4505;
    wire _4754;
    wire _4752;
    wire _4753;
    reg _4755;
    wire _4756;
    wire _4757;
    wire _4749;
    wire _4746;
    wire _4743;
    wire _4744;
    wire _4747;
    wire _4748;
    wire _4750;
    wire _4758;
    wire _4760;
    wire _4762;
    wire _4764;
    wire _4766;
    wire _150;
    reg f_lane0_out;
    wire _3846;
    wire _3847;
    wire _2097;
    wire _2094;
    wire [13:0] _2085;
    wire [15:0] _2086;
    wire [14:0] _2082;
    wire [15:0] _2083;
    wire [15:0] _2087;
    wire [14:0] _2079;
    wire [15:0] _2080;
    wire _2077;
    wire [15:0] _2088;
    reg [15:0] _2091;
    wire _2092;
    wire _2076;
    wire _2093;
    wire _2095;
    wire _2098;
    wire _2121;
    wire _3842;
    wire _3843;
    wire _3839;
    wire _3837;
    wire _6432;
    wire _6433;
    wire _6434;
    wire [1:0] _6437;
    wire _6425;
    wire _6426;
    wire _6427;
    wire _6428;
    wire [1:0] _6430;
    wire [2:0] _6411;
    wire [2:0] _6408;
    wire _6404;
    wire _6402;
    wire _6403;
    wire _6405;
    wire [2:0] _6409;
    wire _6400;
    wire [2:0] _6412;
    wire _6413;
    wire [2:0] _6394;
    wire _6390;
    wire _6388;
    wire _6389;
    wire _6391;
    wire [2:0] _6395;
    wire _6386;
    wire [2:0] _6397;
    wire _6398;
    wire _6414;
    wire _6415;
    wire _6416;
    wire _6382;
    wire _6380;
    wire _6383;
    wire [15:0] _6375;
    wire _6376;
    wire _6373;
    wire _6377;
    wire _6371;
    wire _6372;
    wire _6378;
    wire _6384;
    wire _6417;
    wire [1:0] _6419;
    wire [1:0] _6421;
    wire [1:0] _6367;
    wire _6361;
    wire [1:0] _6363;
    wire [1:0] _6365;
    wire [1:0] _6368;
    wire _4797;
    wire _4798;
    wire _151;
    reg _4769;
    wire _4810;
    wire _4808;
    wire _4809;
    reg _4811;
    wire _4812;
    wire _4813;
    wire _4805;
    wire _4802;
    wire _4799;
    wire _4800;
    wire _4803;
    wire _4804;
    wire _4806;
    wire _4814;
    wire _4816;
    wire _4818;
    wire _4820;
    wire _4822;
    wire _152;
    reg f_lane1_out;
    wire _3885;
    wire _3886;
    wire _3881;
    wire _3882;
    wire _3878;
    wire _3876;
    wire _3874;
    wire _3875;
    wire _3877;
    wire _3879;
    wire _3883;
    wire _3884;
    wire _3887;
    wire [1:0] _6370;
    wire _1704;
    wire _1701;
    wire [13:0] _1692;
    wire [15:0] _1693;
    wire [14:0] _1689;
    wire [15:0] _1690;
    wire [15:0] _1694;
    wire [14:0] _1686;
    wire [15:0] _1687;
    wire _1684;
    wire [15:0] _1695;
    reg [15:0] _1698;
    wire _1699;
    wire _1683;
    wire _1700;
    wire _1675;
    wire [17:0] _1652;
    wire [18:0] _1648;
    wire [18:0] _1646;
    reg [18:0] _1649;
    wire _1650;
    wire _1651;
    wire [18:0] _1653;
    wire [17:0] _1644;
    wire _1642;
    wire _1643;
    wire [18:0] _1645;
    wire _1654;
    wire [17:0] _1639;
    wire _1634;
    wire _1633;
    wire _1635;
    wire [16:0] _1629;
    wire _1622;
    wire [1:0] _1623;
    wire [3:0] _1624;
    wire [7:0] _1625;
    wire [15:0] _1626;
    wire [16:0] _1627;
    wire [16:0] _1620;
    wire [16:0] _1628;
    wire _1613;
    wire _6309;
    wire _6306;
    wire _6307;
    wire _6308;
    wire _1678;
    wire _1679;
    wire [15:0] _1619;
    wire [15:0] _6292;
    wire [15:0] _6293;
    wire [15:0] _6294;
    wire [15:0] _6296;
    wire [15:0] _6298;
    wire _4869;
    wire [16:0] _4861;
    reg [16:0] _4864;
    wire [16:0] _4856;
    wire [16:0] _4855;
    wire [16:0] _4857;
    reg [16:0] _4860;
    wire _4833;
    wire _4834;
    wire [4:0] _4829;
    wire _4831;
    wire _4826;
    wire _4828;
    wire _4832;
    wire _4835;
    wire [7:0] _4836;
    wire [7:0] _4837;
    wire [7:0] _153;
    reg [7:0] _4825;
    wire [8:0] _4873;
    wire [7:0] _4875;
    wire [7:0] _4876;
    wire [7:0] _4877;
    wire [7:0] _4879;
    wire [7:0] _154;
    reg [7:0] _4846;
    wire [8:0] _4872;
    wire [8:0] _4874;
    wire _4880;
    wire _4881;
    wire _4882;
    wire _4884;
    wire _155;
    reg g_extra;
    wire [16:0] _4865;
    wire [16:0] _4851;
    wire _4866;
    wire _4849;
    wire _4848;
    wire _4850;
    wire _4867;
    wire _4870;
    wire _4847;
    wire _4871;
    wire [15:0] _6300;
    wire _4842;
    wire _6277;
    wire _6270;
    wire _3795;
    wire _3788;
    wire [2:0] _1740;
    wire [2:0] _6247;
    wire [2:0] _6248;
    wire [2:0] _6243;
    wire _6239;
    wire _6237;
    wire _6238;
    wire _6240;
    wire [2:0] _6244;
    wire _6235;
    wire [2:0] _6249;
    wire [2:0] _6250;
    wire [2:0] _6229;
    wire [2:0] _6230;
    wire [2:0] _6225;
    wire _6221;
    wire _6219;
    wire _6220;
    wire _6222;
    wire [2:0] _6226;
    wire _6217;
    wire [2:0] _6231;
    wire [7:0] _4904;
    wire [7:0] _4905;
    wire [7:0] _156;
    reg [7:0] g_lim;
    wire [15:0] _1762;
    wire _4913;
    wire _4914;
    wire [4:0] _4909;
    wire _4911;
    wire _4906;
    wire _4908;
    wire _4912;
    wire _4915;
    wire [7:0] _4916;
    wire [7:0] _4917;
    wire [7:0] _157;
    reg [7:0] _1756;
    wire _4925;
    wire _4926;
    wire [4:0] _4921;
    wire _4923;
    wire _4918;
    wire _4920;
    wire _4924;
    wire _4927;
    wire [7:0] _4928;
    wire [7:0] _4929;
    wire [7:0] _158;
    reg [7:0] _1753;
    wire [15:0] _1757;
    wire [14:0] _4203;
    wire [15:0] _4204;
    wire [15:0] _4930;
    wire [15:0] _4931;
    wire [15:0] _4932;
    wire [15:0] _4934;
    wire [15:0] _159;
    reg [15:0] g_sr;
    wire [3:0] _4896;
    wire _4942;
    wire _4943;
    wire [4:0] _4938;
    wire _4940;
    wire _4935;
    wire _4937;
    wire _4941;
    wire _4944;
    wire [7:0] _4945;
    wire [7:0] _4946;
    wire [7:0] _160;
    reg [7:0] _4894;
    wire [3:0] _4895;
    wire _4897;
    wire [3:0] _4898;
    wire [7:0] _4900;
    wire [7:0] _4890;
    wire [7:0] _4901;
    wire [15:0] _4902;
    wire _4903;
    wire _4972;
    wire [5:0] _4954;
    wire _4959;
    wire [9:0] _4950;
    wire _4952;
    wire _4948;
    wire _4947;
    wire _4949;
    wire _4953;
    wire _4960;
    wire _4962;
    wire _4963;
    wire _4964;
    wire _4965;
    wire _4966;
    wire _4968;
    wire _4970;
    wire _161;
    reg g_len_cap;
    wire _4973;
    wire _4975;
    wire _162;
    reg g_len_known;
    wire [15:0] _1763;
    wire [15:0] _6209;
    wire [15:0] _6210;
    wire [15:0] _6211;
    wire _6184;
    wire _4793;
    wire _4792;
    wire _4791;
    wire _4790;
    wire _4789;
    wire _4788;
    wire _4787;
    wire _4783;
    wire _4782;
    wire _4781;
    wire _4780;
    wire _4779;
    wire _4778;
    wire _4777;
    wire [7:0] _4979;
    wire [7:0] _163;
    reg [7:0] _4978;
    wire [7:0] _164;
    wire _4712;
    wire _4713;
    reg [7:0] _4714;
    wire _4706;
    wire _4707;
    reg [7:0] _4708;
    wire _4700;
    wire _4701;
    reg [7:0] _4702;
    wire _4694;
    wire _4695;
    reg [7:0] _4696;
    wire _4688;
    wire _4689;
    reg [7:0] _4690;
    wire _4682;
    wire _4683;
    reg [7:0] _4684;
    wire _4676;
    wire _4677;
    reg [7:0] _4678;
    wire _4670;
    wire _4671;
    reg [7:0] _4672;
    wire _4664;
    wire _4665;
    reg [7:0] _4666;
    wire _4658;
    wire _4659;
    reg [7:0] _4660;
    wire _4652;
    wire _4653;
    reg [7:0] _4654;
    wire _4646;
    wire _4647;
    reg [7:0] _4648;
    wire _4640;
    wire _4641;
    reg [7:0] _4642;
    wire _4634;
    wire _4635;
    reg [7:0] _4636;
    wire _4628;
    wire _4629;
    reg [7:0] _4630;
    wire _4622;
    wire _4623;
    reg [7:0] _4624;
    wire _4616;
    wire _4617;
    reg [7:0] _4618;
    wire _4610;
    wire _4611;
    reg [7:0] _4612;
    wire _4604;
    wire _4605;
    reg [7:0] _4606;
    wire _4598;
    wire _4599;
    reg [7:0] _4600;
    wire _4592;
    wire _4593;
    reg [7:0] _4594;
    wire _4586;
    wire _4587;
    reg [7:0] _4588;
    wire _4580;
    wire _4581;
    reg [7:0] _4582;
    wire _4574;
    wire _4575;
    reg [7:0] _4576;
    wire _4568;
    wire _4569;
    reg [7:0] _4570;
    wire _4562;
    wire _4563;
    reg [7:0] _4564;
    wire _4556;
    wire _4557;
    reg [7:0] _4558;
    wire _4550;
    wire _4551;
    reg [7:0] _4552;
    wire _4544;
    wire _4545;
    reg [7:0] _4546;
    wire _4538;
    wire _4539;
    reg [7:0] _4540;
    wire _4532;
    wire _4533;
    reg [7:0] _4534;
    wire [4:0] _4981;
    wire [4:0] _4982;
    wire [4:0] _165;
    reg [4:0] _4524;
    wire _4526;
    wire _4527;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4990;
    wire [7:0] _4988;
    wire [7:0] _4991;
    wire [7:0] _166;
    reg [7:0] _4987;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5118;
    wire [7:0] _5060;
    wire [7:0] _5058;
    wire [7:0] _5061;
    wire [7:0] _167;
    reg [7:0] _4996;
    wire _5049;
    wire [7:0] _5051;
    wire _5047;
    wire [7:0] _5048;
    wire [7:0] _5052;
    wire [1:0] _5042;
    wire [7:0] _5044;
    wire [1:0] _5040;
    wire [7:0] _5041;
    wire [7:0] _5045;
    wire [2:0] _5035;
    wire [7:0] _5037;
    wire [2:0] _5033;
    wire [7:0] _5034;
    wire [7:0] _5038;
    wire [3:0] _5028;
    wire [7:0] _5030;
    wire [3:0] _5026;
    wire [7:0] _5027;
    wire [7:0] _5031;
    wire [4:0] _5021;
    wire [7:0] _5023;
    wire [4:0] _5019;
    wire [7:0] _5020;
    wire [7:0] _5024;
    wire [5:0] _5014;
    wire [7:0] _5016;
    wire [5:0] _5012;
    wire [7:0] _5013;
    wire [7:0] _5017;
    wire [6:0] _5007;
    wire [7:0] _5009;
    wire [6:0] _5005;
    wire [7:0] _5006;
    wire [7:0] _5010;
    wire _5065;
    wire _5067;
    wire _5063;
    wire _5069;
    wire _5070;
    wire _168;
    reg f_rx_msb;
    wire [7:0] _5003;
    wire [3:0] _4998;
    wire [2:0] _4999;
    reg [7:0] _5053;
    wire [6:0] _5082;
    wire [7:0] _5083;
    wire [6:0] _5080;
    wire _5078;
    wire _5077;
    wire _5076;
    wire _5075;
    wire _5074;
    wire _5073;
    wire _5072;
    wire _5071;
    reg _5079;
    wire [7:0] _5081;
    reg [7:0] _5084;
    wire [7:0] _5085;
    wire [7:0] _169;
    reg [7:0] f_rx_sr;
    wire [7:0] _5054;
    reg [7:0] f_eng_d;
    wire _5059;
    wire _5110;
    wire _4992;
    wire _4993;
    wire _5108;
    wire [3:0] _5103;
    wire _5100;
    wire _5101;
    wire [3:0] _5104;
    wire [3:0] _5096;
    wire _5093;
    wire _5094;
    wire [3:0] _5097;
    wire _5089;
    wire [3:0] _5091;
    wire _5087;
    wire [3:0] _5098;
    wire _5086;
    wire [3:0] _5105;
    wire [3:0] _5106;
    wire [3:0] _170;
    reg [3:0] f_rx_n;
    wire _3677;
    wire _3678;
    wire [2:0] _3668;
    wire [2:0] _3667;
    wire [2:0] _3666;
    wire [2:0] _3665;
    reg [2:0] _3669;
    wire _3670;
    wire _3664;
    wire f_partial;
    wire _3672;
    wire _3679;
    wire [1:0] _3657;
    wire [1:0] _3656;
    wire [1:0] _3655;
    wire [1:0] _3654;
    reg [1:0] _3658;
    wire [1:0] f_a_rx_op;
    wire _3662;
    wire _3663;
    wire _3680;
    reg f_eng_push;
    wire _3689;
    wire _3686;
    wire _3687;
    wire _3685;
    wire _3688;
    wire _3690;
    wire _5111;
    wire _171;
    reg _3653;
    wire [7:0] _5117;
    wire _4989;
    wire _5115;
    wire _3612;
    wire _3613;
    wire _3614;
    wire _4983;
    wire _4984;
    wire _5113;
    wire _5116;
    wire _172;
    reg _3611;
    wire _3617;
    wire _3616;
    wire _3618;
    wire [7:0] _5119;
    wire [7:0] _5120;
    wire [7:0] _173;
    wire [7:0] _174;
    wire _4498;
    wire _4499;
    wire [7:0] _5121;
    wire [7:0] _175;
    reg [7:0] _4513;
    wire [7:0] _4514;
    reg [7:0] _4528;
    wire [4:0] _5932;
    wire _5929;
    wire _3797;
    wire _3798;
    wire _3799;
    wire _3800;
    wire _3781;
    wire _3782;
    wire _3783;
    wire _3779;
    wire _3772;
    wire [2:0] _2133;
    wire [2:0] _5536;
    wire [2:0] _5537;
    wire [2:0] _5532;
    wire _5528;
    wire _5526;
    wire _5527;
    wire _5529;
    wire [2:0] _5533;
    wire _5524;
    wire [2:0] _5538;
    wire [2:0] _5539;
    wire [2:0] _5518;
    wire [2:0] _5519;
    wire [2:0] _5514;
    wire _5510;
    wire _5508;
    wire _5509;
    wire _5511;
    wire [2:0] _5515;
    wire _5506;
    wire [2:0] _5520;
    wire [7:0] _5141;
    wire [7:0] _5142;
    wire [7:0] _176;
    reg [7:0] g_lim_0;
    wire [15:0] _2155;
    wire _5150;
    wire _5151;
    wire [4:0] _5146;
    wire _5148;
    wire _5143;
    wire _5145;
    wire _5149;
    wire _5152;
    wire [7:0] _5153;
    wire [7:0] _5154;
    wire [7:0] _177;
    reg [7:0] _2149;
    wire _5162;
    wire _5163;
    wire [4:0] _5158;
    wire _5160;
    wire _5155;
    wire _5157;
    wire _5161;
    wire _5164;
    wire [7:0] _5165;
    wire [7:0] _5166;
    wire [7:0] _178;
    reg [7:0] _2146;
    wire [15:0] _2150;
    wire [14:0] _4343;
    wire [15:0] _4344;
    wire [15:0] _5167;
    wire [15:0] _5168;
    wire [15:0] _5169;
    wire [15:0] _5171;
    wire [15:0] _179;
    reg [15:0] g_sr_0;
    wire [3:0] _5133;
    wire _5179;
    wire _5180;
    wire [4:0] _5175;
    wire _5177;
    wire _5172;
    wire _5174;
    wire _5178;
    wire _5181;
    wire [7:0] _5182;
    wire [7:0] _5183;
    wire [7:0] _180;
    reg [7:0] _5131;
    wire [3:0] _5132;
    wire _5134;
    wire [3:0] _5135;
    wire [7:0] _5137;
    wire [5:0] _2167;
    wire [7:0] _5127;
    wire [7:0] _5138;
    wire [15:0] _5139;
    wire _5140;
    wire _5209;
    wire [5:0] _5191;
    wire _5196;
    wire [9:0] _5187;
    wire _5189;
    wire _5185;
    wire _5184;
    wire _5186;
    wire _5190;
    wire _5197;
    wire _5199;
    wire _5200;
    wire _5201;
    wire _5202;
    wire _5203;
    wire _5205;
    wire _5207;
    wire _181;
    reg g_len_cap_0;
    wire _5210;
    wire _5212;
    wire _182;
    reg g_len_known_0;
    wire [15:0] _2156;
    wire [15:0] _5498;
    wire [15:0] _5499;
    wire [15:0] _5500;
    wire _5473;
    wire _4737;
    wire _4736;
    wire _4735;
    wire _4734;
    wire _4733;
    wire _4732;
    wire _4731;
    wire _4727;
    wire _4726;
    wire _4725;
    wire _4724;
    wire _4723;
    wire _4722;
    wire _4721;
    wire [7:0] _2805;
    wire [7:0] _2804;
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
    reg [11:0] _2306;
    wire [11:0] _2469;
    wire [11:0] _5213;
    wire [11:0] _5214;
    wire [11:0] _183;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2470;
    wire [11:0] _2466;
    wire [11:0] _5215;
    wire [11:0] _5216;
    wire [11:0] _184;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2467;
    wire [11:0] _5217;
    wire [11:0] _185;
    reg [11:0] _2305;
    wire [11:0] _2468;
    wire [11:0] _2471;
    wire [11:0] _2472;
    wire [3:0] _5218;
    wire [3:0] _186;
    reg [3:0] _2789;
    reg [7:0] _2806;
    wire [7:0] _5222;
    wire [7:0] _187;
    reg [7:0] _5221;
    wire [7:0] _188;
    wire _4506;
    wire _4507;
    wire [7:0] _4716;
    wire _189;
    wire _3777;
    wire _3775;
    wire _3776;
    wire _3778;
    wire [7:0] _4718;
    wire [6:0] _2292;
    wire [7:0] _2293;
    wire [6:0] _2272;
    wire [7:0] _2291;
    wire [7:0] _2294;
    wire [7:0] _5227;
    wire [7:0] _5228;
    wire [7:0] _5229;
    wire [7:0] _5230;
    wire [7:0] _5223;
    wire [7:0] _5224;
    wire [7:0] _5225;
    wire [7:0] _5226;
    wire [7:0] _5231;
    wire [7:0] _190;
    reg [7:0] g_byte;
    wire [7:0] _4719;
    wire _4720;
    wire [7:0] _4728;
    wire _2271;
    wire [7:0] _4729;
    wire _4730;
    wire [2:0] _5239;
    wire [2:0] _5240;
    wire [2:0] _5241;
    wire [2:0] _5242;
    wire [2:0] _5243;
    wire [2:0] _5233;
    wire [2:0] _5234;
    wire [2:0] _5235;
    wire [2:0] _5236;
    wire [2:0] _5237;
    wire [2:0] _5244;
    wire [2:0] _5246;
    wire [2:0] _191;
    reg [2:0] g_bitpos;
    reg _4738;
    wire _4432;
    wire _5257;
    wire _5258;
    wire [4:0] _5253;
    wire _5255;
    wire _5250;
    wire _5252;
    wire _5256;
    wire _5259;
    wire [7:0] _5260;
    wire [7:0] _5261;
    wire [7:0] _192;
    reg [7:0] _5249;
    wire _5272;
    wire _5273;
    wire [4:0] _5268;
    wire _5270;
    wire _5265;
    wire _5267;
    wire _5271;
    wire _5274;
    wire [7:0] _5275;
    wire [7:0] _5276;
    wire [7:0] _193;
    reg [7:0] _5264;
    wire _5287;
    wire _5288;
    wire [4:0] _5283;
    wire _5285;
    wire _5280;
    wire _5282;
    wire _5286;
    wire _5289;
    wire [7:0] _5290;
    wire [7:0] _5291;
    wire [7:0] _194;
    reg [7:0] _5279;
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
    wire [7:0] _195;
    reg [7:0] _5294;
    wire [31:0] _5467;
    wire [30:0] _5460;
    wire [31:0] _5462;
    wire _5453;
    wire _5454;
    wire [31:0] _5456;
    wire [30:0] _5450;
    wire [31:0] _5452;
    wire [31:0] _5457;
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
    wire [7:0] _196;
    reg [7:0] _5194;
    wire [5:0] _5195;
    wire [5:0] _5446;
    wire _5447;
    wire _5448;
    wire [9:0] _5441;
    wire _5443;
    wire _5444;
    wire _5326;
    wire _5327;
    wire [4:0] _5322;
    wire _5324;
    wire _5319;
    wire _5321;
    wire _5325;
    wire _5328;
    wire [7:0] _5329;
    wire [7:0] _5330;
    wire [7:0] _197;
    reg [7:0] _2166;
    wire _4338;
    wire _5440;
    wire _5445;
    wire _5449;
    wire [31:0] _5458;
    wire [31:0] _5459;
    wire _5341;
    wire _5342;
    wire [4:0] _5337;
    wire _5339;
    wire _5334;
    wire _5336;
    wire _5340;
    wire _5343;
    wire [7:0] _5344;
    wire [7:0] _5345;
    wire [7:0] _198;
    reg [7:0] _5333;
    wire [5:0] _5360;
    wire [5:0] _5355;
    wire [5:0] _5356;
    wire [5:0] _5357;
    wire [5:0] _5358;
    wire [5:0] _5349;
    wire [5:0] _5350;
    wire [5:0] _5351;
    wire [5:0] _5352;
    wire [5:0] _5353;
    wire [5:0] _5359;
    wire [5:0] _5361;
    wire [5:0] _5363;
    wire [5:0] _199;
    reg [5:0] g_left;
    wire _2206;
    wire _2207;
    wire _4425;
    wire _4424;
    wire _4426;
    wire _4427;
    wire [31:0] _5463;
    wire _2136;
    wire [31:0] _5464;
    wire [31:0] _5465;
    wire _5374;
    wire _5375;
    wire [4:0] _5370;
    wire _5372;
    wire _5367;
    wire _5369;
    wire _5373;
    wire _5376;
    wire [7:0] _5377;
    wire [7:0] _5378;
    wire [7:0] _200;
    reg [7:0] _5366;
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
    wire [7:0] _201;
    reg [7:0] _5381;
    wire _5404;
    wire _5405;
    wire [4:0] _5400;
    wire _5402;
    wire _5397;
    wire _5399;
    wire _5403;
    wire _5406;
    wire [7:0] _5407;
    wire [7:0] _5408;
    wire [7:0] _202;
    reg [7:0] _5396;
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
    wire [7:0] _203;
    reg [7:0] _5411;
    wire [31:0] _5433;
    wire _5430;
    wire _5431;
    wire [31:0] _5434;
    wire [30:0] _5427;
    wire [31:0] _5429;
    wire [31:0] _5435;
    wire [30:0] _5424;
    wire [31:0] _5426;
    wire [31:0] _5436;
    wire [31:0] _5437;
    wire [31:0] _5438;
    wire [31:0] _5439;
    wire [31:0] _5466;
    wire [31:0] _5468;
    wire [31:0] _5470;
    wire [31:0] _204;
    reg [31:0] g_crc;
    wire _4431;
    wire _4433;
    wire _4739;
    wire _4740;
    wire _5471;
    wire _5472;
    wire _5474;
    wire _5476;
    wire _205;
    reg g_last;
    wire _3860;
    wire _3857;
    wire _3861;
    wire _5478;
    wire _5479;
    wire _5480;
    wire _5482;
    wire _206;
    reg g_prev;
    wire _2289;
    wire _5483;
    wire _5484;
    wire _207;
    reg _2285;
    wire _2281;
    wire _5486;
    wire _5488;
    wire _5490;
    wire _208;
    reg _2279;
    wire _2275;
    wire _2276;
    wire _2280;
    wire _2282;
    wire _2286;
    wire _2274;
    wire _2290;
    wire _3862;
    wire _3863;
    wire _3864;
    wire [15:0] _5501;
    wire [15:0] _5492;
    wire [15:0] _5493;
    wire [15:0] _5494;
    wire [15:0] _5495;
    wire [15:0] _5496;
    wire [15:0] _5502;
    wire [15:0] _5504;
    wire [15:0] _209;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2201;
    wire _2208;
    wire [2:0] _5521;
    wire [2:0] _5522;
    wire [2:0] _5540;
    wire [2:0] _5542;
    wire [2:0] _210;
    reg [2:0] g_run;
    wire _2134;
    wire _5550;
    wire _5551;
    wire [4:0] _5546;
    wire _5548;
    wire _5543;
    wire _5545;
    wire _5549;
    wire _5552;
    wire [7:0] _5553;
    wire [7:0] _5554;
    wire [7:0] _211;
    reg [7:0] _2125;
    wire [1:0] _2126;
    wire _2128;
    wire _2129;
    wire _2135;
    wire _3769;
    wire _3770;
    wire _3773;
    wire _2118;
    wire _2119;
    reg _2115;
    wire _2116;
    wire _2108;
    wire _2107;
    wire _2106;
    wire _2105;
    wire _2104;
    wire _2103;
    wire _2102;
    wire _2101;
    wire [2:0] _2100;
    reg _2109;
    reg _2112;
    wire _2117;
    wire _2099;
    wire _2120;
    wire _2196;
    wire _2193;
    wire _2068;
    wire [17:0] _2045;
    wire [18:0] _2039;
    reg [18:0] _2042;
    wire _2043;
    wire _2044;
    wire [18:0] _2046;
    wire [17:0] _2037;
    wire _2035;
    wire _2036;
    wire [18:0] _2038;
    wire _2047;
    wire [17:0] _2032;
    wire _2027;
    wire _2026;
    wire _2028;
    wire [16:0] _2022;
    wire _2015;
    wire [1:0] _2016;
    wire [3:0] _2017;
    wire [7:0] _2018;
    wire [15:0] _2019;
    wire [16:0] _2020;
    wire [16:0] _2013;
    wire [16:0] _2021;
    wire _2006;
    wire _5635;
    wire _5632;
    wire _5633;
    wire _5634;
    wire _2071;
    wire _2072;
    wire [15:0] _2012;
    wire [15:0] _5618;
    wire [15:0] _5619;
    wire [15:0] _5620;
    wire [15:0] _5622;
    wire [15:0] _5624;
    wire _5601;
    wire [16:0] _5593;
    reg [16:0] _5596;
    wire [16:0] _5587;
    wire [16:0] _5589;
    reg [16:0] _5592;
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
    wire [7:0] _212;
    reg [7:0] _5557;
    wire [8:0] _5605;
    wire [7:0] _5607;
    wire [7:0] _5608;
    wire [7:0] _5609;
    wire [7:0] _5611;
    wire [7:0] _213;
    reg [7:0] _5578;
    wire [8:0] _5604;
    wire [8:0] _5606;
    wire _5612;
    wire _5613;
    wire _5614;
    wire _5616;
    wire _214;
    reg g_extra_0;
    wire [16:0] _5597;
    wire [16:0] _5583;
    wire _5598;
    wire _2074;
    wire _2075;
    wire _5581;
    wire _5580;
    wire _5582;
    wire _5599;
    wire _5602;
    wire _5579;
    wire _5603;
    wire [15:0] _5626;
    wire _5574;
    wire _5571;
    wire _5570;
    wire _5572;
    wire _5573;
    wire _5575;
    wire [15:0] _5627;
    wire [15:0] _5629;
    wire [15:0] _215;
    reg [15:0] g_ph;
    wire _2070;
    wire _2000;
    wire _1999;
    wire _1998;
    wire _1997;
    wire _1996;
    wire _1995;
    wire _1994;
    wire _1993;
    reg _2001;
    reg _2004;
    wire _2005;
    wire _2024;
    wire _2025;
    wire _2073;
    wire [17:0] _2064;
    wire _2062;
    wire _2063;
    wire [18:0] _2065;
    wire [17:0] _2060;
    wire [14:0] _2051;
    wire [15:0] _2052;
    reg [15:0] _2055;
    wire [18:0] _2057;
    wire _2058;
    wire _2059;
    wire [18:0] _2061;
    wire _2066;
    wire _5630;
    wire _5631;
    wire _5636;
    wire _5638;
    wire _216;
    reg g_hoff;
    wire _2007;
    wire [16:0] _2023;
    wire [18:0] _2029;
    wire _2030;
    wire _2031;
    wire [18:0] _2033;
    wire [17:0] _1988;
    wire [18:0] _1981;
    wire _5646;
    wire _5647;
    wire [4:0] _5642;
    wire _5644;
    wire _5639;
    wire _5641;
    wire _5645;
    wire _5648;
    wire [7:0] _5649;
    wire [7:0] _5650;
    wire [7:0] _217;
    reg [7:0] _1972;
    wire _5658;
    wire _5659;
    wire [4:0] _5654;
    wire _5656;
    wire _5651;
    wire _5653;
    wire _5657;
    wire _5660;
    wire [7:0] _5661;
    wire [7:0] _5662;
    wire [7:0] _218;
    reg [7:0] _1969;
    wire [15:0] _1973;
    wire [14:0] _1974;
    wire [15:0] _1975;
    wire [18:0] _1976;
    wire [16:0] _1977;
    wire [18:0] _1979;
    wire [18:0] _1982;
    reg [18:0] _1985;
    wire _1986;
    wire _1987;
    wire [18:0] _1989;
    wire _2034;
    wire _2048;
    wire _750;
    wire _1963;
    wire _1962;
    wire _1964;
    wire _2049;
    wire _2067;
    wire _2069;
    wire _2192;
    wire _2194;
    wire _2197;
    wire [1:0] _1956;
    wire _1958;
    wire _1959;
    wire _1960;
    wire _1952;
    reg _1949;
    wire _1942;
    wire _1941;
    wire _1940;
    wire _1939;
    wire _1938;
    wire _1937;
    wire _1936;
    wire _1935;
    wire _5670;
    wire _5671;
    wire [4:0] _5666;
    wire _5668;
    wire _5663;
    wire _5665;
    wire _5669;
    wire _5672;
    wire [7:0] _5673;
    wire [7:0] _5674;
    wire [7:0] _219;
    reg [7:0] _1933;
    wire [2:0] _1934;
    reg _1943;
    reg _1946;
    wire _1950;
    wire _1951;
    wire _1953;
    wire _1961;
    wire _2198;
    wire _1930;
    wire _2199;
    wire _2190;
    wire _5913;
    wire _2416;
    wire _5745;
    wire _5746;
    wire _5742;
    wire _5743;
    wire _5747;
    wire _5749;
    wire _1521;
    wire [11:0] _5700;
    wire [11:0] _5701;
    wire [11:0] _5702;
    wire [11:0] _5703;
    wire [11:0] _5689;
    wire [11:0] _5690;
    wire [11:0] _5704;
    wire [11:0] _220;
    reg [11:0] _5684;
    wire [11:0] _5708;
    wire [11:0] _5709;
    wire [7:0] _5685;
    wire [15:0] _5686;
    wire [11:0] _5687;
    wire [11:0] _5705;
    wire [11:0] _5706;
    wire [11:0] _5707;
    wire [11:0] _5710;
    wire [11:0] _221;
    reg [11:0] _1508;
    wire [12:0] _1509;
    wire _1515;
    wire _1516;
    wire _5716;
    wire _5717;
    wire _5712;
    wire _5714;
    wire _5718;
    wire _222;
    reg _1505;
    wire _5722;
    wire _223;
    reg _5721;
    wire _5723;
    wire _5724;
    wire _224;
    reg _2783;
    wire _5725;
    wire _225;
    wire _1517;
    wire _1518;
    wire _1519;
    wire _5729;
    wire _5730;
    wire _5727;
    wire _5731;
    wire _226;
    reg _5697;
    wire _5698;
    wire _5693;
    wire _5691;
    wire _5694;
    wire _5699;
    wire _5738;
    wire _5739;
    wire _1494;
    wire _1495;
    wire _5734;
    wire _5680;
    wire _5676;
    wire _5677;
    wire _5678;
    wire _5681;
    wire _5736;
    wire _5740;
    wire _227;
    reg _1502;
    wire _1520;
    wire _1522;
    wire _5751;
    wire _5753;
    wire _228;
    reg _2453;
    wire _2448;
    wire _2449;
    wire _2445;
    wire _2446;
    wire _2447;
    wire _2450;
    wire f_pkt_gh;
    wire _5893;
    wire _5891;
    wire _5885;
    wire _2440;
    wire _2441;
    wire _1887;
    wire _1888;
    wire [12:0] _1882;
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
    wire [7:0] _229;
    reg [7:0] _1878;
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
    wire [7:0] _230;
    reg [7:0] _1875;
    wire [15:0] _1879;
    wire [11:0] _1880;
    wire [12:0] _1881;
    wire [12:0] f_pkt_addr1;
    wire _1884;
    wire _1885;
    wire _5785;
    wire _5786;
    wire [4:0] _5781;
    wire _5783;
    wire _5778;
    wire _5780;
    wire _5784;
    wire _5787;
    wire [7:0] _5788;
    wire [7:0] _5789;
    wire [7:0] _231;
    reg [7:0] _1869;
    wire [15:0] _1870;
    wire [11:0] _1871;
    wire [11:0] _5803;
    wire [11:0] _5800;
    wire _5798;
    wire [11:0] _5801;
    wire _1860;
    wire f_pkt_wr1;
    wire _5791;
    wire _5793;
    wire _5795;
    wire _232;
    reg f_pkt_wv1;
    wire _1839;
    wire _1862;
    wire _1834;
    wire _1828;
    wire [2:0] _1822;
    wire _1817;
    wire g_tx_bit_0;
    wire _1818;
    wire _1819;
    wire _1820;
    wire [2:0] _1823;
    wire _1825;
    wire _1826;
    wire _1787;
    wire _1827;
    wire _1829;
    reg _1832;
    wire _1783;
    wire _1784;
    wire _1833;
    wire f_pkt_push1;
    wire _1863;
    wire f_pkt_acc1;
    wire [11:0] _5804;
    wire [11:0] _5806;
    wire [11:0] _233;
    reg [11:0] _1866;
    wire _1872;
    wire _1886;
    wire _1889;
    wire _5813;
    wire _5815;
    wire _5817;
    wire _234;
    reg _2436;
    wire _2437;
    wire _2432;
    wire _5819;
    wire _5821;
    wire _235;
    reg _2425;
    wire _2421;
    wire _2422;
    wire _2426;
    wire _2428;
    wire _2433;
    wire _2438;
    wire f_pkt_tx_req1;
    wire _2442;
    wire _2261;
    wire _2262;
    wire [12:0] _2256;
    wire _5829;
    wire _5830;
    wire [4:0] _5825;
    wire _5827;
    wire _5822;
    wire _5824;
    wire _5828;
    wire _5831;
    wire [7:0] _5832;
    wire [7:0] _5833;
    wire [7:0] _236;
    reg [7:0] _2252;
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
    wire [7:0] _237;
    reg [7:0] _2249;
    wire [15:0] _2253;
    wire [11:0] _2254;
    wire [12:0] _2255;
    wire [12:0] f_pkt_addr0;
    wire _2258;
    wire _2259;
    wire _5853;
    wire _5854;
    wire [4:0] _5849;
    wire _5851;
    wire _5846;
    wire _5848;
    wire _5852;
    wire _5855;
    wire [7:0] _5856;
    wire [7:0] _5857;
    wire [7:0] _238;
    reg [7:0] _2243;
    wire [15:0] _2244;
    wire [11:0] _2245;
    wire [11:0] _5865;
    wire [11:0] _5862;
    wire _5860;
    wire [11:0] _5863;
    wire [11:0] _5866;
    wire [11:0] _5868;
    wire [11:0] _239;
    reg [11:0] _2240;
    wire _2246;
    wire _2260;
    wire _2263;
    wire _2411;
    wire _2406;
    wire _2401;
    wire _5876;
    wire _5878;
    wire _240;
    reg _2399;
    wire _2395;
    wire _2396;
    wire _2400;
    wire _2402;
    wire _2407;
    wire _2412;
    wire f_pkt_tx_req0;
    wire _2418;
    wire _2419;
    wire _2420;
    wire f_pkt_g1;
    wire [1:0] _5881;
    wire [1:0] _5883;
    wire [1:0] _241;
    reg [1:0] _1858;
    wire _2234;
    wire _1854;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2232;
    wire _2236;
    wire _2227;
    wire f_pkt_push0;
    wire _2237;
    wire f_pkt_acc0;
    wire _5887;
    wire _5889;
    wire _242;
    reg f_pkt_wv0;
    wire _2414;
    wire _2415;
    wire _5890;
    wire _5892;
    wire _5894;
    wire _5896;
    wire _243;
    reg _1842;
    wire _2393;
    wire _1844;
    wire f_fetch_rd;
    wire _1846;
    wire _1853;
    wire _2392;
    wire _2394;
    wire f_pkt_g0;
    wire _5897;
    wire _5899;
    wire _5901;
    wire _244;
    reg _2410;
    wire _5906;
    wire _5902;
    wire _5903;
    wire _5904;
    wire _5908;
    wire _5859;
    wire _5910;
    wire _5872;
    wire _5870;
    wire _5873;
    wire _5874;
    wire _5912;
    wire _245;
    reg _2405;
    wire _5914;
    wire _246;
    wire _2185;
    wire _5922;
    wire _5923;
    wire [4:0] _5918;
    wire _5920;
    wire _5915;
    wire _5917;
    wire _5921;
    wire _5924;
    wire [7:0] _5925;
    wire [7:0] _5926;
    wire [7:0] _247;
    reg [7:0] _2183;
    wire _2184;
    wire _2186;
    wire _1955;
    wire _2187;
    wire _2188;
    wire _2189;
    wire _2191;
    wire _2200;
    wire _3774;
    wire _3780;
    wire _3784;
    wire _3801;
    wire _3766;
    wire _3764;
    wire _3767;
    wire _5927;
    wire _5928;
    wire _248;
    wire _5930;
    wire [4:0] _5933;
    wire [4:0] _249;
    reg [4:0] _4510;
    reg [7:0] _4715;
    wire _4770;
    wire _4771;
    wire [7:0] _4772;
    wire _250;
    wire _3793;
    wire _3791;
    wire _3792;
    wire _3794;
    wire [7:0] _4774;
    wire [6:0] _1918;
    wire [7:0] _1919;
    wire [6:0] _1898;
    wire [7:0] _1917;
    wire [7:0] _1920;
    wire [7:0] _5938;
    wire [7:0] _5939;
    wire [7:0] _5940;
    wire [7:0] _5941;
    wire [7:0] _5934;
    wire [7:0] _5935;
    wire [7:0] _5936;
    wire [7:0] _5937;
    wire [7:0] _5942;
    wire [7:0] _251;
    reg [7:0] g_byte_0;
    wire [7:0] _4775;
    wire _4776;
    wire [7:0] _4784;
    wire _1897;
    wire [7:0] _4785;
    wire _4786;
    wire [2:0] _5950;
    wire [5:0] _1774;
    wire [5:0] _1770;
    wire _1775;
    wire _1776;
    wire [9:0] _1766;
    wire _1768;
    wire _1769;
    wire _1777;
    wire _1778;
    wire [2:0] _5951;
    wire [2:0] _5952;
    wire [2:0] _5953;
    wire [2:0] _5954;
    wire [2:0] _5944;
    wire [2:0] _5945;
    wire [2:0] _5946;
    wire [2:0] _5947;
    wire [2:0] _5948;
    wire [2:0] _5955;
    wire [2:0] _5957;
    wire [2:0] _252;
    reg [2:0] g_bitpos_0;
    reg _4794;
    wire _4292;
    wire _5968;
    wire _5969;
    wire [4:0] _5964;
    wire _5966;
    wire _5961;
    wire _5963;
    wire _5967;
    wire _5970;
    wire [7:0] _5971;
    wire [7:0] _5972;
    wire [7:0] _253;
    reg [7:0] _5960;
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
    wire [7:0] _254;
    reg [7:0] _5975;
    wire _5998;
    wire _5999;
    wire [4:0] _5994;
    wire _5996;
    wire _5991;
    wire _5993;
    wire _5997;
    wire _6000;
    wire [7:0] _6001;
    wire [7:0] _6002;
    wire [7:0] _255;
    reg [7:0] _5990;
    wire _6013;
    wire _6014;
    wire [4:0] _6009;
    wire _6011;
    wire _6006;
    wire _6008;
    wire _6012;
    wire _6015;
    wire [7:0] _6016;
    wire [7:0] _6017;
    wire [7:0] _256;
    reg [7:0] _6005;
    wire [31:0] _6178;
    wire [30:0] _6171;
    wire [31:0] _6173;
    wire _6164;
    wire _6165;
    wire [31:0] _6167;
    wire [30:0] _6161;
    wire [31:0] _6163;
    wire [31:0] _6168;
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
    wire [7:0] _257;
    reg [7:0] _4957;
    wire [5:0] _4958;
    wire [5:0] _6157;
    wire _6158;
    wire _6159;
    wire [9:0] _6152;
    wire _6154;
    wire _6155;
    wire _6037;
    wire _6038;
    wire [4:0] _6033;
    wire _6035;
    wire _6030;
    wire _6032;
    wire _6036;
    wire _6039;
    wire [7:0] _6040;
    wire [7:0] _6041;
    wire [7:0] _258;
    reg [7:0] _1773;
    wire _4198;
    wire _6151;
    wire _6156;
    wire _6160;
    wire [31:0] _6169;
    wire _1744;
    wire _1765;
    wire [31:0] _6170;
    wire _6052;
    wire _6053;
    wire [4:0] _6048;
    wire _6050;
    wire _6045;
    wire _6047;
    wire _6051;
    wire _6054;
    wire [7:0] _6055;
    wire [7:0] _6056;
    wire [7:0] _259;
    reg [7:0] _6044;
    wire [5:0] _6071;
    wire [5:0] _6066;
    wire [5:0] _6067;
    wire [5:0] _6068;
    wire [5:0] _6069;
    wire [5:0] _6060;
    wire [5:0] _6061;
    wire [5:0] _6062;
    wire [5:0] _6063;
    wire [5:0] _6064;
    wire [5:0] _6070;
    wire [5:0] _6072;
    wire [5:0] _6074;
    wire [5:0] _260;
    reg [5:0] g_left_0;
    wire _1813;
    wire _1814;
    wire _4285;
    wire _4284;
    wire _4286;
    wire _4287;
    wire [31:0] _6174;
    wire _1743;
    wire [31:0] _6175;
    wire [31:0] _6176;
    wire _6085;
    wire _6086;
    wire [4:0] _6081;
    wire _6083;
    wire _6078;
    wire _6080;
    wire _6084;
    wire _6087;
    wire [7:0] _6088;
    wire [7:0] _6089;
    wire [7:0] _261;
    reg [7:0] _6077;
    wire _6100;
    wire _6101;
    wire [4:0] _6096;
    wire _6098;
    wire _6093;
    wire _6095;
    wire _6099;
    wire _6102;
    wire [7:0] _6103;
    wire [7:0] _6104;
    wire [7:0] _262;
    reg [7:0] _6092;
    wire _6115;
    wire _6116;
    wire [4:0] _6111;
    wire _6113;
    wire _6108;
    wire _6110;
    wire _6114;
    wire _6117;
    wire [7:0] _6118;
    wire [7:0] _6119;
    wire [7:0] _263;
    reg [7:0] _6107;
    wire _6130;
    wire _6131;
    wire [4:0] _6126;
    wire _6128;
    wire _6123;
    wire _6125;
    wire _6129;
    wire _6132;
    wire [7:0] _6133;
    wire [7:0] _6134;
    wire [7:0] _264;
    reg [7:0] _6122;
    wire [31:0] _6144;
    wire _6141;
    wire _6142;
    wire [31:0] _6145;
    wire [30:0] _6138;
    wire [31:0] _6140;
    wire [31:0] _6146;
    wire [30:0] _6135;
    wire [31:0] _6137;
    wire [31:0] _6147;
    wire [31:0] _6148;
    wire [31:0] _6149;
    wire [31:0] _6150;
    wire [31:0] _6177;
    wire [31:0] _6179;
    wire [31:0] _6181;
    wire [31:0] _265;
    reg [31:0] g_crc_0;
    wire _4291;
    wire _4293;
    wire _4795;
    wire _4796;
    wire _6182;
    wire _6183;
    wire _6185;
    wire _6187;
    wire _266;
    reg g_last_0;
    wire _3899;
    wire _3896;
    wire _3900;
    wire _6189;
    wire _6190;
    wire _6191;
    wire _6193;
    wire _267;
    reg g_prev_0;
    wire _1915;
    wire _6194;
    wire _6195;
    wire _268;
    reg _1911;
    wire _1907;
    wire _6197;
    wire _6199;
    wire _6201;
    wire _269;
    reg _1905;
    wire _1901;
    wire _1902;
    wire _1906;
    wire _1908;
    wire _1912;
    wire _1900;
    wire _1916;
    wire _3901;
    wire _3902;
    wire _3903;
    wire [15:0] _6212;
    wire [15:0] _6203;
    wire [15:0] _6204;
    wire [15:0] _6205;
    wire [15:0] _6206;
    wire [15:0] _6207;
    wire [15:0] _6213;
    wire [15:0] _6215;
    wire [15:0] _270;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1808;
    wire _1815;
    wire [2:0] _6232;
    wire [2:0] _6233;
    wire [2:0] _6251;
    wire [2:0] _6253;
    wire [2:0] _271;
    reg [2:0] g_run_0;
    wire _1741;
    wire _6261;
    wire _6262;
    wire [4:0] _6257;
    wire _6259;
    wire _6254;
    wire _6256;
    wire _6260;
    wire _6263;
    wire [7:0] _6264;
    wire [7:0] _6265;
    wire [7:0] _272;
    reg [7:0] _1732;
    wire [1:0] _1733;
    wire _1735;
    wire _1736;
    wire _1742;
    wire _3785;
    wire _3786;
    wire _3789;
    wire _1725;
    wire _1726;
    reg _1722;
    wire _1723;
    wire _1715;
    wire _1714;
    wire _1713;
    wire _1712;
    wire _1711;
    wire _1710;
    wire _1709;
    wire _1708;
    wire [2:0] _1707;
    reg _1716;
    reg _1719;
    wire _1724;
    wire _1706;
    wire _1727;
    wire _1803;
    wire _1681;
    wire _1682;
    wire _1800;
    wire _1799;
    wire _1801;
    wire _1804;
    wire _1805;
    wire _1806;
    wire _1797;
    wire _1796;
    wire _1798;
    wire _1807;
    wire _3790;
    wire _3796;
    wire _6266;
    wire _6267;
    wire _6268;
    wire _6272;
    wire _5797;
    wire _6274;
    wire _5810;
    wire _5808;
    wire _5811;
    wire _5812;
    wire _6276;
    wire _273;
    reg _2431;
    wire _6278;
    wire _274;
    wire _1792;
    wire _6286;
    wire _6287;
    wire [4:0] _6282;
    wire _6284;
    wire _6279;
    wire _6281;
    wire _6285;
    wire _6288;
    wire [7:0] _6289;
    wire [7:0] _6290;
    wire [7:0] _275;
    reg [7:0] _1790;
    wire _1791;
    wire _1793;
    wire _1794;
    wire _1795;
    wire _4839;
    wire _4838;
    wire _4840;
    wire _4841;
    wire _4843;
    wire [15:0] _6301;
    wire [15:0] _6303;
    wire [15:0] _276;
    reg [15:0] g_ph_0;
    wire _1677;
    wire _1607;
    wire _1606;
    wire _1605;
    wire _1604;
    wire _1603;
    wire _1602;
    wire _1601;
    wire [7:0] _278;
    reg [7:0] _1599;
    wire _1600;
    reg _1608;
    reg _1611;
    wire _1612;
    wire _1631;
    wire _1632;
    wire _1680;
    wire [17:0] _1671;
    wire _1669;
    wire _1670;
    wire [18:0] _1672;
    wire [17:0] _1667;
    wire [14:0] _1658;
    wire [15:0] _1659;
    reg [15:0] _1662;
    wire [18:0] _1664;
    wire _1665;
    wire _1666;
    wire [18:0] _1668;
    wire _1673;
    wire _6304;
    wire _6305;
    wire _6310;
    wire _6312;
    wire _279;
    reg g_hoff_0;
    wire _1614;
    wire [16:0] _1630;
    wire [18:0] _1636;
    wire _1637;
    wire _1638;
    wire [18:0] _1640;
    wire [17:0] _1592;
    wire [18:0] _1585;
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
    wire [7:0] _280;
    reg [7:0] _1576;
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
    wire [7:0] _281;
    reg [7:0] _1573;
    wire [15:0] _1577;
    wire [14:0] _1578;
    wire [15:0] _1579;
    wire [18:0] _1580;
    wire [16:0] _1581;
    wire [18:0] _1583;
    wire [18:0] _1586;
    reg [18:0] _1589;
    wire _1590;
    wire _1591;
    wire [18:0] _1593;
    wire _1641;
    wire _1655;
    wire _764;
    wire _1567;
    wire _1566;
    wire _1568;
    wire _1656;
    wire _1674;
    wire _1676;
    wire _1702;
    wire [1:0] _1560;
    wire _1562;
    wire _1563;
    wire _1564;
    wire _1556;
    reg _1553;
    wire _1546;
    wire _1545;
    wire _1544;
    wire _1543;
    wire _1542;
    wire _1541;
    wire _1540;
    wire _1539;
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
    wire [7:0] _282;
    reg [7:0] _1537;
    wire [2:0] _1538;
    reg _1547;
    reg _1550;
    wire _1554;
    wire _1555;
    wire _1557;
    wire _1565;
    wire _1705;
    wire _1534;
    wire _1728;
    wire _6356;
    wire _6357;
    wire [4:0] _6352;
    wire _6354;
    wire _6349;
    wire _6351;
    wire _6355;
    wire _6358;
    wire [7:0] _6359;
    wire [7:0] _6360;
    wire [7:0] _283;
    reg [7:0] _1531;
    wire _1532;
    wire _1528;
    wire _1533;
    wire _1729;
    wire [1:0] _6422;
    wire _1786;
    wire [1:0] _6424;
    wire _6058;
    wire [1:0] _6431;
    wire _3873;
    wire [1:0] _6438;
    wire _3624;
    wire _3625;
    wire [1:0] _6440;
    wire [1:0] _284;
    reg [1:0] g_mode;
    wire _1559;
    wire _2427;
    wire [1:0] _6441;
    wire [1:0] _285;
    wire _6449;
    wire _6450;
    wire [4:0] _6445;
    wire _6447;
    wire _6442;
    wire _6444;
    wire _6448;
    wire _6451;
    wire [7:0] _6452;
    wire _4012;
    wire _4013;
    wire [7:0] _6453;
    wire [7:0] _286;
    reg [7:0] _1927;
    wire _1928;
    wire _3835;
    wire _3836;
    wire _3838;
    wire _3840;
    wire _3844;
    wire _3845;
    wire _3848;
    wire [1:0] _6467;
    wire [1:0] _6519;
    wire _2179;
    wire [1:0] _6521;
    wire _5347;
    wire [1:0] _6528;
    wire _3834;
    wire [1:0] _6535;
    wire [2:0] _2545;
    wire [2:0] _2544;
    wire [2:0] _2543;
    wire [2:0] _2542;
    reg [2:0] _2546;
    wire _2538;
    wire _2537;
    wire _2536;
    wire _2535;
    reg _2539;
    wire _6454;
    wire _6455;
    wire [2:0] _6457;
    wire [2:0] _287;
    wire _3582;
    wire _3583;
    wire [1:0] _6537;
    wire [1:0] _288;
    reg [1:0] g_mode_0;
    wire _1924;
    wire _1929;
    wire _2122;
    wire _2137;
    wire _2158;
    wire _2171;
    wire _2177;
    wire _2226;
    wire _3575;
    wire _4483;
    wire [5:0] _6540;
    wire _6539;
    wire [5:0] _6541;
    wire [5:0] _6542;
    wire [5:0] _289;
    reg [5:0] _1333;
    wire _3576;
    wire _4484;
    wire _290;
    wire _4519;
    wire _4521;
    wire _6543;
    wire [5:0] _6549;
    reg [5:0] _6552;
    wire [5:0] _291;
    wire _722;
    wire [7:0] _6554;
    wire [1:0] _3761;
    wire [1:0] _3759;
    wire [1:0] _3758;
    wire [1:0] _3757;
    wire [1:0] _3756;
    reg [1:0] _3760;
    wire [1:0] _3762;
    reg [7:0] _6566;
    wire [7:0] _6567;
    wire [7:0] _292;
    reg [7:0] _715;
    wire _716;
    wire [7:0] _6578;
    wire [7:0] _6577;
    wire [7:0] _6576;
    wire [1:0] _6573;
    wire [111:0] _851;
    wire [1:0] _6571;
    wire [111:0] _845;
    wire [1:0] _6570;
    wire [1:0] _6569;
    wire [1:0] _6568;
    reg [1:0] _6572;
    wire [1:0] _6574;
    reg [7:0] _6579;
    wire [7:0] _6580;
    wire [7:0] _293;
    reg [7:0] _710;
    wire _712;
    wire [3:0] _956;
    reg _957;
    wire _959;
    wire [15:0] _951;
    wire _953;
    wire [15:0] _942;
    wire [16:0] _943;
    wire [16:0] _944;
    reg [16:0] _947;
    wire _948;
    wire _949;
    wire [15:0] _938;
    wire _940;
    wire [16:0] _931;
    wire [15:0] _889;
    wire [16:0] _890;
    wire [16:0] _932;
    reg [16:0] _935;
    wire [16:0] _887;
    wire _936;
    wire _937;
    wire _941;
    wire _950;
    wire [15:0] _6601;
    wire [15:0] _6595;
    wire _6591;
    wire _6592;
    wire _6593;
    wire [15:0] _6596;
    wire _6588;
    wire _6589;
    wire [15:0] _6602;
    wire [15:0] _6604;
    wire [15:0] _294;
    reg [15:0] _413;
    wire _1182;
    wire [2:0] _1184;
    wire _1179;
    wire [2:0] _1181;
    wire _1185;
    wire [2:0] _1186;
    wire _1174;
    wire [2:0] _1176;
    wire _1171;
    wire [2:0] _1173;
    wire _1177;
    wire [2:0] _1178;
    wire _1187;
    wire [2:0] _1188;
    wire _1164;
    wire [2:0] _1166;
    wire _1161;
    wire [2:0] _1163;
    wire _1167;
    wire [2:0] _1168;
    wire _1156;
    wire [2:0] _1158;
    wire [111:0] _1151;
    wire [7:0] _1152;
    wire _1153;
    wire [2:0] _1155;
    wire _1159;
    wire [2:0] _1160;
    wire _1169;
    wire [2:0] _1170;
    wire _1189;
    wire [2:0] _1190;
    reg [2:0] f_adjage3;
    wire _1060;
    wire [2:0] _1062;
    wire _1057;
    wire [2:0] _1059;
    wire _1063;
    wire [2:0] _1064;
    wire _1052;
    wire [2:0] _1054;
    wire _1049;
    wire [2:0] _1051;
    wire _1055;
    wire [2:0] _1056;
    wire _1065;
    wire [2:0] _1066;
    wire _1042;
    wire [2:0] _1044;
    wire _1039;
    wire [2:0] _1041;
    wire _1045;
    wire [2:0] _1046;
    wire _1034;
    wire [2:0] _1036;
    wire [111:0] _1026;
    wire [7:0] _1030;
    wire _1031;
    wire [2:0] _1033;
    wire _1037;
    wire [2:0] _1038;
    wire _1047;
    wire [2:0] _1048;
    wire _1067;
    wire [2:0] _1068;
    reg [2:0] f_adjage2;
    wire _922;
    wire [2:0] _924;
    wire _919;
    wire [2:0] _921;
    wire _925;
    wire [2:0] _926;
    wire _914;
    wire [2:0] _916;
    wire _911;
    wire [2:0] _913;
    wire _917;
    wire [2:0] _918;
    wire _927;
    wire [2:0] _928;
    wire _904;
    wire [2:0] _906;
    wire _901;
    wire [2:0] _903;
    wire _907;
    wire [2:0] _908;
    wire _896;
    wire [2:0] _898;
    wire [111:0] _888;
    wire [7:0] _892;
    wire _893;
    wire [2:0] _895;
    wire _899;
    wire [2:0] _900;
    wire _909;
    wire [2:0] _910;
    wire _929;
    wire [2:0] _930;
    reg [2:0] f_adjage1;
    wire [2:0] _672;
    wire [2:0] _669;
    wire _6606;
    wire [2:0] _6608;
    wire _6605;
    wire [2:0] _6609;
    wire [2:0] _295;
    reg [2:0] f_tage0;
    wire _664;
    wire _665;
    wire _659;
    wire _666;
    wire _667;
    wire [2:0] _670;
    wire _656;
    wire _657;
    wire _655;
    wire _658;
    wire [2:0] _673;
    wire _652;
    wire _653;
    wire [2:0] _674;
    wire _650;
    wire [2:0] _675;
    wire [2:0] _646;
    wire [2:0] _643;
    wire _6611;
    wire [2:0] _6613;
    wire _6610;
    wire [2:0] _6614;
    wire [2:0] _296;
    reg [2:0] f_tage1;
    wire _638;
    wire _639;
    wire _633;
    wire _640;
    wire _641;
    wire [2:0] _644;
    wire _630;
    wire _631;
    wire _629;
    wire _632;
    wire [2:0] _647;
    wire _626;
    wire _627;
    wire [2:0] _648;
    wire _624;
    wire [2:0] _649;
    wire _676;
    wire [2:0] _677;
    wire [2:0] _618;
    wire [2:0] _615;
    wire _6616;
    wire [2:0] _6618;
    wire _6615;
    wire [2:0] _6619;
    wire [2:0] _297;
    reg [2:0] f_tage2;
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
    wire _6621;
    wire [2:0] _6623;
    wire _6620;
    wire [2:0] _6624;
    wire [2:0] _298;
    reg [2:0] f_tage3;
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
    wire _678;
    wire [2:0] _679;
    wire [2:0] _562;
    wire [2:0] _559;
    wire _6626;
    wire [2:0] _6628;
    wire _6625;
    wire [2:0] _6629;
    wire [2:0] _299;
    reg [2:0] f_tage4;
    wire _554;
    wire _555;
    wire _549;
    wire _556;
    wire _557;
    wire [2:0] _560;
    wire _546;
    wire _547;
    wire _545;
    wire _548;
    wire [2:0] _563;
    wire _542;
    wire _543;
    wire [2:0] _564;
    wire _540;
    wire [2:0] _565;
    wire [2:0] _536;
    wire [2:0] _533;
    wire _6631;
    wire [2:0] _6633;
    wire _6630;
    wire [2:0] _6634;
    wire [2:0] _300;
    reg [2:0] f_tage5;
    wire _528;
    wire _529;
    wire _523;
    wire _530;
    wire _531;
    wire [2:0] _534;
    wire _520;
    wire _521;
    wire _519;
    wire _522;
    wire [2:0] _537;
    wire _516;
    wire _517;
    wire [2:0] _538;
    wire _514;
    wire [2:0] _539;
    wire _566;
    wire [2:0] _567;
    wire [2:0] _508;
    wire [2:0] _505;
    wire _6636;
    wire [2:0] _6638;
    wire _6635;
    wire [2:0] _6639;
    wire [2:0] _301;
    reg [2:0] f_tage6;
    wire _500;
    wire _501;
    wire _495;
    wire _502;
    wire _503;
    wire [2:0] _506;
    wire _492;
    wire _493;
    wire _491;
    wire _494;
    wire [2:0] _509;
    wire _488;
    wire _489;
    wire [2:0] _510;
    wire _486;
    wire [2:0] _511;
    wire [2:0] _482;
    wire [2:0] _479;
    wire _6641;
    wire [2:0] _6643;
    wire _6640;
    wire [2:0] _6644;
    wire [2:0] _302;
    reg [2:0] f_tage7;
    wire _460;
    wire _461;
    wire _455;
    wire _462;
    wire _477;
    wire [2:0] _480;
    wire _452;
    wire _453;
    wire _451;
    wire _454;
    wire [2:0] _483;
    wire _448;
    wire _449;
    wire [2:0] _484;
    wire _6647;
    wire [127:0] _6648;
    wire _6645;
    wire [127:0] _6649;
    wire [127:0] _303;
    reg [127:0] _370;
    wire _437;
    wire _438;
    wire [127:0] _439;
    wire _6652;
    wire [127:0] _6653;
    wire _6650;
    wire [127:0] _6654;
    wire [127:0] _304;
    reg [127:0] _367;
    wire _433;
    wire _434;
    wire [127:0] _435;
    wire _6657;
    wire [127:0] _6658;
    wire _6655;
    wire [127:0] _6659;
    wire [127:0] _305;
    reg [127:0] _364;
    wire _429;
    wire _430;
    wire [127:0] _431;
    wire _425;
    wire _426;
    wire [127:0] _427;
    wire [511:0] _440;
    wire [111:0] _441;
    wire [7:0] _445;
    wire _446;
    wire [2:0] _485;
    wire _512;
    wire [2:0] _513;
    wire _568;
    wire [2:0] _569;
    wire _680;
    wire [2:0] _681;
    reg [2:0] f_adjage0;
    reg [2:0] _6598;
    wire [2:0] _6600;
    wire [15:0] _6674;
    wire [15:0] _6671;
    wire _6667;
    wire _6668;
    wire [8:0] _474;
    wire _475;
    wire [5:0] _472;
    wire [5:0] _471;
    wire _473;
    wire [8:0] _466;
    wire [8:0] _6660;
    wire [8:0] _6661;
    wire [8:0] _6663;
    wire [8:0] _306;
    reg [8:0] _467;
    wire [2:0] _468;
    wire _470;
    wire [1:0] _464;
    reg f_tick;
    wire _6669;
    wire [15:0] _6672;
    wire _6664;
    wire _6665;
    wire [15:0] _6675;
    wire [15:0] _6677;
    wire [15:0] _307;
    reg [15:0] _410;
    wire [1:0] _883;
    reg [15:0] _884;
    wire _886;
    wire _954;
    reg [7:0] _395;
    wire [7:0] f_chg_now;
    wire _6679;
    wire [7:0] _6681;
    wire _6678;
    wire [7:0] _6682;
    wire [7:0] _6684;
    wire [7:0] _308;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _877;
    wire _879;
    wire _880;
    wire [7:0] f_chgmask1;
    wire _876;
    wire _881;
    wire [7:0] _870;
    wire [7:0] _868;
    wire [7:0] _310;
    reg [7:0] _376;
    reg [7:0] _379;
    wire [7:0] _869;
    wire [7:0] _871;
    wire _873;
    wire [111:0] _839;
    wire f_valid1;
    wire _874;
    wire _882;
    wire _955;
    wire _960;
    wire _999;
    wire _1000;
    wire _1004;
    wire f_fire1;
    wire [1:0] _1148;
    wire [1:0] f_winner;
    reg [2:0] _6585;
    wire [2:0] f_a_rst;
    wire _6685;
    wire _2506;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6686;
    wire [15:0] _6696;
    wire [15:0] _6698;
    wire [15:0] _311;
    reg [15:0] f_clk0;
    wire [1:0] _2717;
    reg [15:0] _2718;
    wire [15:0] _2716;
    wire _2719;
    wire [63:0] _463;
    wire _2714;
    wire _2712;
    wire _2713;
    wire _2715;
    wire _2720;
    wire _2725;
    wire _2747;
    wire f_viol_now;
    wire [2:0] _6704;
    wire [2:0] _6707;
    wire _6700;
    wire [2:0] _6708;
    wire _6699;
    wire [2:0] _6711;
    wire [2:0] _6713;
    wire [2:0] _312;
    reg [2:0] f_beat;
    wire _6716;
    wire [127:0] _6717;
    wire _6714;
    wire [127:0] _6718;
    wire [127:0] _313;
    reg [127:0] _361;
    wire [511:0] _371;
    wire [111:0] _372;
    wire f_valid0;
    wire _386;
    wire _403;
    wire _706;
    wire _777;
    wire _824;
    wire f_in_eval;
    wire _825;
    wire _834;
    wire f_fire0;
    wire _1234;
    wire _1235;
    wire _1330;
    wire [1:0] _6982;
    wire _6967;
    wire [1:0] _6969;
    wire _6965;
    wire [1:0] _6983;
    wire _6964;
    wire [1:0] _6986;
    wire _6721;
    wire _6720;
    wire _6722;
    wire _6723;
    wire _314;
    reg _2504;
    wire [1:0] _6988;
    wire [5:0] _6726;
    wire _6725;
    wire [5:0] _6727;
    wire [5:0] _6728;
    wire [5:0] _315;
    reg [5:0] _2497;
    wire [6:0] _2498;
    wire _2499;
    wire [5:0] _6731;
    wire _6730;
    wire [5:0] _6732;
    wire [5:0] _6733;
    wire [5:0] _316;
    reg [5:0] _2492;
    wire gnd;
    wire [6:0] _2493;
    wire _2494;
    wire _2500;
    wire [7:0] _6740;
    wire [7:0] _6741;
    wire [7:0] _317;
    reg [7:0] _6736;
    wire [7:0] _6748;
    wire [7:0] _6749;
    wire [7:0] _318;
    reg [7:0] _6744;
    wire [7:0] _6756;
    wire [7:0] _6757;
    wire [7:0] _319;
    reg [7:0] _6752;
    wire [7:0] _6764;
    wire [7:0] _6765;
    wire [7:0] _320;
    reg [7:0] _6760;
    wire [31:0] _6953;
    wire [31:0] _6951;
    wire [31:0] _6880;
    wire [30:0] _6878;
    wire [31:0] _6879;
    wire [31:0] _6881;
    wire [30:0] _6875;
    wire [31:0] _6876;
    wire [30:0] _6868;
    wire [31:0] _6869;
    wire [31:0] _6871;
    wire [30:0] _6865;
    wire [31:0] _6866;
    wire [30:0] _6858;
    wire [31:0] _6859;
    wire [31:0] _6861;
    wire [30:0] _6855;
    wire [31:0] _6856;
    wire [30:0] _6848;
    wire [31:0] _6849;
    wire [31:0] _6851;
    wire [30:0] _6845;
    wire [31:0] _6846;
    wire [30:0] _6838;
    wire [31:0] _6839;
    wire [31:0] _6841;
    wire [30:0] _6835;
    wire [31:0] _6836;
    wire [30:0] _6828;
    wire [31:0] _6829;
    wire [31:0] _6831;
    wire [30:0] _6825;
    wire [31:0] _6826;
    wire [30:0] _6818;
    wire [31:0] _6819;
    wire [31:0] _6821;
    wire [30:0] _6815;
    wire [31:0] _6816;
    wire [30:0] _6808;
    wire [31:0] _6809;
    wire [31:0] _6811;
    wire [30:0] _6805;
    wire [31:0] _6806;
    wire [7:0] _6799;
    wire [7:0] _6798;
    wire [7:0] _6797;
    wire [7:0] _6796;
    wire [7:0] _6795;
    wire [7:0] _6794;
    wire [7:0] _6793;
    wire [7:0] _6792;
    wire [7:0] _6791;
    wire [7:0] _6790;
    wire [7:0] _6789;
    wire [7:0] _6788;
    wire [7:0] _6787;
    wire [7:0] _6786;
    wire [7:0] _6785;
    wire [127:0] _322;
    wire [7:0] _6784;
    wire [12:0] _6781;
    wire [12:0] _6782;
    wire [3:0] _6783;
    reg [7:0] _6800;
    wire [31:0] _6801;
    wire _6778;
    wire _6779;
    wire [31:0] _6883;
    wire [31:0] _6776;
    wire [31:0] _6884;
    wire [31:0] _323;
    reg [31:0] _6774;
    wire [31:0] _6802;
    wire _6803;
    wire [31:0] _6812;
    wire _6813;
    wire [31:0] _6822;
    wire _6823;
    wire [31:0] _6832;
    wire _6833;
    wire [31:0] _6842;
    wire _6843;
    wire [31:0] _6852;
    wire _6853;
    wire [31:0] _6862;
    wire _6863;
    wire [31:0] _6872;
    wire _6873;
    wire [31:0] _6882;
    wire [31:0] _6952;
    wire f_sw_match;
    wire _6955;
    wire _6957;
    wire _1851;
    wire _1850;
    wire f_store_we;
    wire _6945;
    wire _6946;
    wire _6948;
    wire _6950;
    wire [6:0] _1511;
    wire _6897;
    wire [6:0] _6891;
    wire [6:0] _6892;
    wire [6:0] _6893;
    wire [6:0] _324;
    reg [6:0] _6887;
    wire _6895;
    wire _6898;
    wire [6:0] _6900;
    wire [6:0] _6901;
    wire [6:0] _325;
    reg [6:0] _1512;
    wire [12:0] _1514;
    wire [12:0] _6905;
    wire [12:0] _6903;
    wire [12:0] _6906;
    wire [12:0] _326;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6941;
    wire [3:0] _6888;
    wire _6890;
    wire _6909;
    wire _6910;
    wire _327;
    reg _3938;
    wire f_spec_we;
    wire [3:0] _6737;
    wire _6739;
    wire _6913;
    wire [3:0] _6745;
    wire _6747;
    wire _6915;
    wire [3:0] _6753;
    wire _6755;
    wire _6917;
    wire [3:0] _6761;
    wire _6763;
    wire _6919;
    wire _3816;
    wire _3813;
    wire _3814;
    wire _3811;
    wire _3812;
    wire _3815;
    wire _3817;
    wire _6920;
    wire _328;
    reg _6935;
    wire [3:0] _2460;
    wire _2462;
    wire _6923;
    wire _1485;
    wire _1486;
    wire _6924;
    wire _329;
    reg _1849;
    wire _6932;
    wire _6936;
    wire _6937;
    wire _6938;
    wire _6943;
    wire _6770;
    wire _6927;
    wire _6926;
    wire _6928;
    wire _6929;
    wire _330;
    reg _6768;
    wire _6769;
    wire _6771;
    wire _6931;
    wire _6944;
    wire _331;
    reg f_sweeping;
    wire _6958;
    wire _332;
    reg f_image_valid;
    wire _6961;
    wire [3:0] _3730;
    wire _6960;
    wire _6962;
    wire _3726;
    wire _3727;
    wire _3723;
    wire _3724;
    wire _3721;
    wire _1382;
    wire _1377;
    wire _1383;
    wire _3722;
    wire _3725;
    wire _3728;
    wire _6963;
    wire _333;
    reg _2485;
    wire _2489;
    wire _2501;
    wire [1:0] _6990;
    wire [1:0] _334;
    reg [1:0] _356;
    wire _1450;
    wire _2707;
    wire _335;
    wire [7:0] _7054;
    wire [3:0] _7051;
    reg [7:0] _7072;
    wire _7050;
    wire [7:0] _7089;
    wire [12:0] _7009;
    wire [15:0] _7011;
    wire [15:0] _7008;
    wire [2:0] _7003;
    wire _7005;
    wire _7002;
    wire _7006;
    wire [15:0] _7012;
    wire [7:0] _6998;
    wire [15:0] _6999;
    wire [7:0] _6995;
    wire [15:0] _6996;
    wire _6994;
    wire [15:0] _6997;
    wire _6992;
    wire [15:0] _7000;
    wire [15:0] _7013;
    wire [15:0] _7014;
    wire [15:0] _336;
    reg [15:0] _1470;
    wire _7049;
    wire [7:0] _7106;
    wire [2:0] _1384;
    reg [7:0] _7130;
    wire _338;
    reg _1396;
    reg _1399;
    wire [6:0] _7015;
    wire [6:0] _7016;
    wire [6:0] _339;
    reg [6:0] _1393;
    wire [7:0] _1400;
    wire _7022;
    wire [7:0] _7023;
    wire [7:0] _7024;
    wire [7:0] _7026;
    wire [7:0] _340;
    reg [7:0] _1380;
    wire _1381;
    wire [1:0] _7031;
    wire _7028;
    wire _7029;
    wire [1:0] _7032;
    wire _1370;
    wire _1371;
    wire [1:0] _7033;
    wire [1:0] _7035;
    wire [1:0] _341;
    reg [1:0] _1374;
    wire _1376;
    wire _7047;
    wire [7:0] _7131;
    wire [6:0] _7044;
    wire [7:0] _7046;
    wire [2:0] _7037;
    wire _1364;
    wire _1360;
    wire _1365;
    wire [2:0] _7038;
    wire [2:0] _7040;
    wire [2:0] _342;
    reg [2:0] _1368;
    wire _3921;
    wire [7:0] _7132;
    reg _1363;
    wire _344;
    reg _1356;
    reg _1359;
    wire _3914;
    wire _3915;
    wire _3916;
    wire [7:0] _7133;
    wire _7019;
    reg _7018;
    wire _7020;
    wire [7:0] _7137;
    wire [7:0] _345;
    reg [7:0] _7043;
    wire _7138;
    wire vdd;
    wire _347;
    wire _349;
    wire _351;
    reg _1350;
    reg _1352;
    wire _1353;
    wire _7139;
    assign _1440 = _59[11:0];
    assign _1437 = _1430 < _1427;
    assign _1438 = _1412 & _1437;
    assign _1439 = _1438 ? _1427 : _1430;
    assign _1441 = _1439 < _1440;
    assign _1442 = _1441 ? _1440 : _1439;
    assign _1443 = _1423 ? _1439 : _1442;
    assign _1429 = 12'b000000000000;
    assign _1227 = 12'b111111111111;
    assign _1224 = _1222[11:0];
    assign _1221 = 13'b0000000000000;
    assign _1218 = 10'b0000000000;
    assign _1219 = { _1218,
                     _1215 };
    assign _1220 = _1211 - _1219;
    assign _1214 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1194 <= f_adjage0;
        1:
            _1194 <= f_adjage1;
        2:
            _1194 <= f_adjage2;
        default:
            _1194 <= f_adjage3;
        endcase
    end
    assign _1 = _1194;
    always @(posedge _349) begin
        if (_347)
            _1215 <= _1214;
        else
            _1215 <= _1;
    end
    assign _1216 = { _1218,
                     _1215 };
    assign _1201 = 13'b1111111111111;
    assign _1200 = _1198[12:0];
    assign _1195 = 16'b0001111111111111;
    assign _1199 = _1195 < _1198;
    assign _1202 = _1199 ? _1201 : _1200;
    assign _2 = _1202;
    always @(posedge _349) begin
        if (_347)
            _1211 <= _1221;
        else
            _1211 <= _2;
    end
    assign _1217 = _1211 < _1216;
    assign _1222 = _1217 ? _1221 : _1220;
    assign _1208 = 13'b0111111111111;
    assign _1223 = _1208 < _1222;
    assign _1226 = _1223 ? _1227 : _1224;
    assign _1206 = 1'b0;
    assign _1203 = 16'b1111111111111111;
    assign _1204 = _1198 == _1203;
    assign _3 = _1204;
    always @(posedge _349) begin
        if (_347)
            _1207 <= _1206;
        else
            _1207 <= _3;
    end
    assign _1228 = _1207 ? _1227 : _1226;
    assign _4 = _1228;
    always @(posedge _349) begin
        if (_347)
            _1430 <= _1429;
        else
            _1430 <= _4;
    end
    assign _1231 = _1198[11:0];
    always @* begin
        case (f_winner)
        0:
            _1197 <= _404;
        1:
            _1197 <= _883;
        2:
            _1197 <= _1021;
        default:
            _1197 <= _1196;
        endcase
    end
    always @* begin
        case (_1197)
        0:
            _1198 <= f_clk0;
        1:
            _1198 <= _410;
        2:
            _1198 <= _413;
        default:
            _1198 <= _413;
        endcase
    end
    assign _1229 = 16'b0000111111111111;
    assign _1230 = _1229 < _1198;
    assign _1233 = _1230 ? _1227 : _1231;
    assign _5 = _1233;
    always @(posedge _349) begin
        if (_347)
            _1427 <= _1429;
        else
            _1427 <= _5;
    end
    assign _1431 = _1427 < _1430;
    assign _1432 = _1412 & _1431;
    assign _1433 = _1432 ? _1427 : _1430;
    assign _1424 = _59[23:12];
    assign _1434 = _1424 < _1433;
    assign _1435 = _1434 ? _1424 : _1433;
    assign _1422 = 8'b00000000;
    assign _1423 = _1407 == _1422;
    assign _1436 = _1423 ? _1433 : _1435;
    assign _1420 = 8'b11111111;
    assign _1419 = _1417[7:0];
    assign _1414 = 2'b10;
    assign _1413 = 2'b01;
    assign _1347 = _1343 == _1346;
    assign _1339 = _1335 & _1338;
    assign _1348 = _1339 & _1347;
    assign _6 = _1348;
    always @(posedge _349) begin
        if (_347)
            _1412 <= _1206;
        else
            _1412 <= _6;
    end
    assign _1415 = _1412 ? _1414 : _1413;
    assign _1409 = 7'b0000000;
    assign _1416 = { _1409,
                     _1415 };
    assign _1407 = _59[31:24];
    assign _1408 = { gnd,
                     _1407 };
    assign _1417 = _1408 + _1416;
    assign _1418 = _1417[8:8];
    assign _1421 = _1418 ? _1420 : _1419;
    assign _1444 = { _1421,
                     _1436,
                     _1443 };
    assign _1389 = 32'b00000000000000000000000000000000;
    assign _1401 = _1390[31:8];
    assign _1402 = { _1400,
                     _1401 };
    assign _1403 = _1387 ? _1402 : _1390;
    assign _7 = _1403;
    always @(posedge _349) begin
        if (_347)
            _1390 <= _1389;
        else
            _1390 <= _7;
    end
    assign _1445 = _1406 ? _1444 : _1390;
    assign _1461 = _1406 | f_host_cov_we;
    assign _1459 = ~ f_sweeping;
    assign _1454 = ~ _1338;
    assign _1452 = ~ _1406;
    assign _1451 = _1448 & _1450;
    assign _1453 = _1451 & _1452;
    assign _1455 = _1453 & _1454;
    assign f_host_cov_we = _1455 & _1459;
    assign _1463 = ~ f_host_cov_we;
    assign _1462 = ~ _1406;
    assign _1464 = _1462 & _1463;
    assign _11 = _1346;
    always @(posedge _349) begin
        if (_347)
            _1482 <= _1422;
        else
            _1482 <= _11;
    end
    assign _1474 = _1470[9:2];
    assign _1475 = _1473 ? _1474 : _1467;
    assign _1476 = _1387 ? _1475 : _1467;
    assign _12 = _1476;
    always @(posedge _349) begin
        if (_347)
            _1467 <= _1422;
        else
            _1467 <= _12;
    end
    assign _1477 = _1470[9:2];
    assign _1478 = _1448 ? _1467 : _1477;
    assign _1479 = _1338 ? _1346 : _1478;
    assign _1483 = _1406 ? _1482 : _1479;
    assign _1488 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1490 = _1489[127:8];
    assign _1491 = { _1400,
                     _1490 };
    assign _1492 = _1486 ? _1491 : _1489;
    assign _14 = _1492;
    always @(posedge _349) begin
        if (_347)
            _1489 <= _1488;
        else
            _1489 <= _14;
    end
    assign _2386 = _322[7:0];
    assign _2384 = 4'b0000;
    assign _2383 = _2306[3:0];
    assign _2385 = _2383 == _2384;
    assign _2387 = _2385 ? _2311 : _2386;
    assign _2381 = _322[15:8];
    assign _2379 = 4'b0001;
    assign _2378 = _2306[3:0];
    assign _2380 = _2378 == _2379;
    assign _2382 = _2380 ? _2311 : _2381;
    assign _2376 = _322[23:16];
    assign _2374 = 4'b0010;
    assign _2373 = _2306[3:0];
    assign _2375 = _2373 == _2374;
    assign _2377 = _2375 ? _2311 : _2376;
    assign _2371 = _322[31:24];
    assign _2369 = 4'b0011;
    assign _2368 = _2306[3:0];
    assign _2370 = _2368 == _2369;
    assign _2372 = _2370 ? _2311 : _2371;
    assign _2366 = _322[39:32];
    assign _2364 = 4'b0100;
    assign _2363 = _2306[3:0];
    assign _2365 = _2363 == _2364;
    assign _2367 = _2365 ? _2311 : _2366;
    assign _2361 = _322[47:40];
    assign _2359 = 4'b0101;
    assign _2358 = _2306[3:0];
    assign _2360 = _2358 == _2359;
    assign _2362 = _2360 ? _2311 : _2361;
    assign _2356 = _322[55:48];
    assign _2354 = 4'b0110;
    assign _2353 = _2306[3:0];
    assign _2355 = _2353 == _2354;
    assign _2357 = _2355 ? _2311 : _2356;
    assign _2351 = _322[63:56];
    assign _2349 = 4'b0111;
    assign _2348 = _2306[3:0];
    assign _2350 = _2348 == _2349;
    assign _2352 = _2350 ? _2311 : _2351;
    assign _2346 = _322[71:64];
    assign _2344 = 4'b1000;
    assign _2343 = _2306[3:0];
    assign _2345 = _2343 == _2344;
    assign _2347 = _2345 ? _2311 : _2346;
    assign _2341 = _322[79:72];
    assign _2339 = 4'b1001;
    assign _2338 = _2306[3:0];
    assign _2340 = _2338 == _2339;
    assign _2342 = _2340 ? _2311 : _2341;
    assign _2336 = _322[87:80];
    assign _2334 = 4'b1010;
    assign _2333 = _2306[3:0];
    assign _2335 = _2333 == _2334;
    assign _2337 = _2335 ? _2311 : _2336;
    assign _2331 = _322[95:88];
    assign _2329 = 4'b1011;
    assign _2328 = _2306[3:0];
    assign _2330 = _2328 == _2329;
    assign _2332 = _2330 ? _2311 : _2331;
    assign _2326 = _322[103:96];
    assign _2324 = 4'b1100;
    assign _2323 = _2306[3:0];
    assign _2325 = _2323 == _2324;
    assign _2327 = _2325 ? _2311 : _2326;
    assign _2321 = _322[111:104];
    assign _2319 = 4'b1101;
    assign _2318 = _2306[3:0];
    assign _2320 = _2318 == _2319;
    assign _2322 = _2320 ? _2311 : _2321;
    assign _2316 = _322[119:112];
    assign _2314 = 4'b1110;
    assign _2313 = _2306[3:0];
    assign _2315 = _2313 == _2314;
    assign _2317 = _2315 ? _2311 : _2316;
    assign _1499 = _1495 ? _1400 : _1498;
    assign _15 = _1499;
    always @(posedge _349) begin
        if (_347)
            _1498 <= _1422;
        else
            _1498 <= _15;
    end
    assign _1526 = _1522 ? _1498 : _1525;
    assign _16 = _1526;
    always @(posedge _349) begin
        if (_347)
            _1525 <= _1422;
        else
            _1525 <= _16;
    end
    assign _1922 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1922;
    always @(posedge _349) begin
        if (_347)
            f_pkt_wd1 <= _1422;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2296 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2296;
    always @(posedge _349) begin
        if (_347)
            f_pkt_wd0 <= _1422;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1858)
        0:
            _2311 <= f_pkt_wd0;
        1:
            _2311 <= f_pkt_wd1;
        2:
            _2311 <= _1525;
        default:
            _2311 <= _1525;
        endcase
    end
    assign _2310 = _322[127:120];
    assign _2308 = 4'b1111;
    assign _2307 = _2306[3:0];
    assign _2309 = _2307 == _2308;
    assign _2312 = _2309 ? _2311 : _2310;
    assign _2388 = { _2312,
                     _2317,
                     _2322,
                     _2327,
                     _2332,
                     _2337,
                     _2342,
                     _2347,
                     _2352,
                     _2357,
                     _2362,
                     _2367,
                     _2372,
                     _2377,
                     _2382,
                     _2387 };
    assign _2389 = f_store_we ? _1489 : _2388;
    assign _2390 = f_store_we | f_rmw_go;
    assign _2444 = f_pkt_g0 | f_pkt_g1;
    assign _2455 = _2444 | f_pkt_gh;
    assign _2391 = f_fetch_rd | f_sweeping;
    assign _2456 = _2391 | _2455;
    assign _2480 = f_beat[1:0];
    assign _2481 = { _1342,
                     _2480 };
    assign _2478 = f_sw_cnt[11:4];
    assign _2463 = _1470[11:4];
    assign _2464 = _2462 ? _2463 : _2459;
    assign _2465 = _1486 ? _2464 : _2459;
    assign _22 = _2465;
    always @(posedge _349) begin
        if (_347)
            _2459 <= _1422;
        else
            _2459 <= _22;
    end
    assign _2473 = _2472[11:4];
    assign _2474 = f_store_we ? _2459 : _2473;
    assign _2479 = f_sweeping ? _2478 : _2474;
    assign _2482 = f_fetch_rd ? _2481 : _2479;
    assign _2666 = _2575 & _2665;
    assign _2667 = ~ _2666;
    assign _2530 = _463[23:16];
    assign _2528 = _851[86:79];
    assign _2527 = _845[86:79];
    assign _2526 = _839[86:79];
    assign _2525 = _372[86:79];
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
    assign _2531 = f_entry_now ? _2530 : _2529;
    assign _2532 = _2531 & _2522;
    assign _2523 = ~ _2522;
    assign _2524 = f_poe & _2523;
    assign _2533 = _2524 | _2532;
    assign _2567 = _2533 | _2566;
    assign _2568 = _2512 ? _2567 : f_poe;
    assign _2570 = _2504 ? _1422 : _2568;
    assign _2572 = _2501 ? _1422 : _2570;
    assign _24 = _2572;
    always @(posedge _349) begin
        if (_347)
            f_poe <= _1422;
        else
            f_poe <= _24;
    end
    assign _2668 = f_poe & _2667;
    assign _2693 = ~ _2575;
    assign _2663 = f_lane1_out & _2657;
    assign _2662 = ~ f_lane1_out;
    assign _2660 = ~ f_lane0_out;
    assign _2661 = _2660 & _2657;
    assign _2659 = f_lane0_out & _2657;
    assign _2658 = ~ f_lane0_out;
    assign _2657 = f_pout[0:0];
    assign _2656 = _2585[2:0];
    always @* begin
        case (_2656)
        0:
            _2664 <= _2657;
        1:
            _2664 <= f_lane0_out;
        2:
            _2664 <= _2658;
        3:
            _2664 <= _2659;
        4:
            _2664 <= _2661;
        5:
            _2664 <= f_lane1_out;
        6:
            _2664 <= _2662;
        default:
            _2664 <= _2663;
        endcase
    end
    assign _2654 = f_lane1_out & _2648;
    assign _2653 = ~ f_lane1_out;
    assign _2651 = ~ f_lane0_out;
    assign _2652 = _2651 & _2648;
    assign _2650 = f_lane0_out & _2648;
    assign _2649 = ~ f_lane0_out;
    assign _2648 = f_pout[1:1];
    assign _2647 = _2585[5:3];
    always @* begin
        case (_2647)
        0:
            _2655 <= _2648;
        1:
            _2655 <= f_lane0_out;
        2:
            _2655 <= _2649;
        3:
            _2655 <= _2650;
        4:
            _2655 <= _2652;
        5:
            _2655 <= f_lane1_out;
        6:
            _2655 <= _2653;
        default:
            _2655 <= _2654;
        endcase
    end
    assign _2645 = f_lane1_out & _2639;
    assign _2644 = ~ f_lane1_out;
    assign _2642 = ~ f_lane0_out;
    assign _2643 = _2642 & _2639;
    assign _2641 = f_lane0_out & _2639;
    assign _2640 = ~ f_lane0_out;
    assign _2639 = f_pout[2:2];
    assign _2638 = _2585[8:6];
    always @* begin
        case (_2638)
        0:
            _2646 <= _2639;
        1:
            _2646 <= f_lane0_out;
        2:
            _2646 <= _2640;
        3:
            _2646 <= _2641;
        4:
            _2646 <= _2643;
        5:
            _2646 <= f_lane1_out;
        6:
            _2646 <= _2644;
        default:
            _2646 <= _2645;
        endcase
    end
    assign _2636 = f_lane1_out & _2630;
    assign _2635 = ~ f_lane1_out;
    assign _2633 = ~ f_lane0_out;
    assign _2634 = _2633 & _2630;
    assign _2632 = f_lane0_out & _2630;
    assign _2631 = ~ f_lane0_out;
    assign _2630 = f_pout[3:3];
    assign _2629 = _2585[11:9];
    always @* begin
        case (_2629)
        0:
            _2637 <= _2630;
        1:
            _2637 <= f_lane0_out;
        2:
            _2637 <= _2631;
        3:
            _2637 <= _2632;
        4:
            _2637 <= _2634;
        5:
            _2637 <= f_lane1_out;
        6:
            _2637 <= _2635;
        default:
            _2637 <= _2636;
        endcase
    end
    assign _2627 = f_lane1_out & _2621;
    assign _2626 = ~ f_lane1_out;
    assign _2624 = ~ f_lane0_out;
    assign _2625 = _2624 & _2621;
    assign _2623 = f_lane0_out & _2621;
    assign _2622 = ~ f_lane0_out;
    assign _2621 = f_pout[4:4];
    assign _2620 = _2585[14:12];
    always @* begin
        case (_2620)
        0:
            _2628 <= _2621;
        1:
            _2628 <= f_lane0_out;
        2:
            _2628 <= _2622;
        3:
            _2628 <= _2623;
        4:
            _2628 <= _2625;
        5:
            _2628 <= f_lane1_out;
        6:
            _2628 <= _2626;
        default:
            _2628 <= _2627;
        endcase
    end
    assign _2618 = f_lane1_out & _2612;
    assign _2617 = ~ f_lane1_out;
    assign _2615 = ~ f_lane0_out;
    assign _2616 = _2615 & _2612;
    assign _2614 = f_lane0_out & _2612;
    assign _2613 = ~ f_lane0_out;
    assign _2612 = f_pout[5:5];
    assign _2611 = _2585[17:15];
    always @* begin
        case (_2611)
        0:
            _2619 <= _2612;
        1:
            _2619 <= f_lane0_out;
        2:
            _2619 <= _2613;
        3:
            _2619 <= _2614;
        4:
            _2619 <= _2616;
        5:
            _2619 <= f_lane1_out;
        6:
            _2619 <= _2617;
        default:
            _2619 <= _2618;
        endcase
    end
    assign _2609 = f_lane1_out & _2603;
    assign _2608 = ~ f_lane1_out;
    assign _2606 = ~ f_lane0_out;
    assign _2607 = _2606 & _2603;
    assign _2605 = f_lane0_out & _2603;
    assign _2604 = ~ f_lane0_out;
    assign _2603 = f_pout[6:6];
    assign _2602 = _2585[20:18];
    always @* begin
        case (_2602)
        0:
            _2610 <= _2603;
        1:
            _2610 <= f_lane0_out;
        2:
            _2610 <= _2604;
        3:
            _2610 <= _2605;
        4:
            _2610 <= _2607;
        5:
            _2610 <= f_lane1_out;
        6:
            _2610 <= _2608;
        default:
            _2610 <= _2609;
        endcase
    end
    assign _2600 = f_lane1_out & _2590;
    assign _2599 = ~ f_lane1_out;
    assign _2595 = ~ f_lane0_out;
    assign _2596 = _2595 & _2590;
    assign _2594 = f_lane0_out & _2590;
    assign _2593 = ~ f_lane0_out;
    assign _2685 = { _2683,
                     _2682 };
    assign _2682 = _715[0:0];
    assign _2683 = { _2682,
                     _2682 };
    assign _2684 = { _2683,
                     _2683 };
    assign _2686 = { _2684,
                     _2685 };
    assign _2687 = { _2686,
                     _2682 };
    assign _2688 = _2687 & _2566;
    assign _2564 = _2560 & _2558;
    assign _2563 = _2560 & _2556;
    assign _2562 = _2560 & _2553;
    assign _2560 = ~ _2547;
    assign _2561 = _2560 & _2550;
    assign _2558 = _2555 & _2552;
    assign _2559 = _2547 & _2558;
    assign _2555 = ~ _2548;
    assign _2556 = _2555 & _2549;
    assign _2557 = _2547 & _2556;
    assign _2552 = ~ _2549;
    assign _2553 = _2548 & _2552;
    assign _2554 = _2547 & _2553;
    assign _2549 = _2546[0:0];
    assign _2548 = _2546[1:1];
    assign _2550 = _2548 & _2549;
    assign _2547 = _2546[2:2];
    assign _2551 = _2547 & _2550;
    assign _2565 = { _2551,
                     _2554,
                     _2557,
                     _2559,
                     _2561,
                     _2562,
                     _2563,
                     _2564 };
    assign _2534 = ~ f_entry_now;
    assign _2540 = _2534 & _2539;
    assign _2566 = _2540 ? _2565 : _1422;
    assign _2680 = ~ _2566;
    assign _2676 = _463[15:8];
    assign _2674 = _851[78:71];
    assign _2673 = _845[78:71];
    assign _2672 = _839[78:71];
    assign _2671 = _372[78:71];
    always @* begin
        case (f_winner)
        0:
            _2675 <= _2671;
        1:
            _2675 <= _2672;
        2:
            _2675 <= _2673;
        default:
            _2675 <= _2674;
        endcase
    end
    assign _2677 = f_entry_now ? _2676 : _2675;
    assign _2678 = _2677 & _2522;
    assign _2521 = _463[7:0];
    assign _2519 = _851[70:63];
    assign _2518 = _845[70:63];
    assign _2517 = _839[70:63];
    assign _2516 = _372[70:63];
    always @* begin
        case (f_winner)
        0:
            _2520 <= _2516;
        1:
            _2520 <= _2517;
        2:
            _2520 <= _2518;
        default:
            _2520 <= _2519;
        endcase
    end
    assign _2522 = f_entry_now ? _2521 : _2520;
    assign _2669 = ~ _2522;
    assign _2670 = f_pout & _2669;
    assign _2679 = _2670 | _2678;
    assign _2681 = _2679 & _2680;
    assign _2689 = _2681 | _2688;
    assign _2509 = 2'b00;
    assign _2510 = _780 == _2509;
    assign _2511 = _2510 | _782;
    assign _2512 = f_act_en & _2511;
    assign _2690 = _2512 ? _2689 : f_pout;
    assign _2692 = _2501 ? _1422 : _2690;
    assign _26 = _2692;
    always @(posedge _349) begin
        if (_347)
            f_pout <= _1422;
        else
            f_pout <= _26;
    end
    assign _2590 = f_pout[7:7];
    assign _2585 = { _2578,
                     _2581,
                     _2584 };
    assign _2586 = _2585[23:21];
    always @* begin
        case (_2586)
        0:
            _2601 <= _2590;
        1:
            _2601 <= f_lane0_out;
        2:
            _2601 <= _2593;
        3:
            _2601 <= _2594;
        4:
            _2601 <= _2596;
        5:
            _2601 <= f_lane1_out;
        6:
            _2601 <= _2599;
        default:
            _2601 <= _2600;
        endcase
    end
    assign _2665 = { _2601,
                     _2610,
                     _2619,
                     _2628,
                     _2637,
                     _2646,
                     _2655,
                     _2664 };
    assign _2694 = _2665 & _2693;
    always @(posedge _349) begin
        if (_347)
            _2738 <= _2509;
        else
            _2738 <= _2735;
    end
    assign _2745 = { _2738,
                     _2741,
                     _2744 };
    always @(posedge _349) begin
        if (_347)
            _2704 <= _1206;
        else
            _2704 <= _1330;
    end
    assign _2711 = { _2704,
                     _2706,
                     _2707,
                     _2710 };
    always @(posedge _349) begin
        if (_347)
            _2700 <= _2509;
        else
            _2700 <= f_winner;
    end
    assign _2697 = _1342[5:4];
    assign _2701 = { _2697,
                     _2700 };
    assign _2696 = _1342[3:0];
    assign _2695 = _1333[5:4];
    always @* begin
        case (_2695)
        0:
            _2746 <= _2696;
        1:
            _2746 <= _2701;
        2:
            _2746 <= _2711;
        default:
            _2746 <= _2745;
        endcase
    end
    always @(posedge _349) begin
        if (_347)
            _2751 <= _1206;
        else
            _2751 <= f_viol_now;
    end
    assign _7135 = ~ _107;
    assign _7134 = ~ _108;
    assign _7136 = { _335,
                     _119,
                     _117,
                     _109,
                     _7134,
                     _7135,
                     _106,
                     _105 };
    assign _2807 = _2783 ? _2806 : _2786;
    assign _32 = _2807;
    always @(posedge _349) begin
        if (_347)
            _2786 <= _1422;
        else
            _2786 <= _32;
    end
    assign _33 = _2786;
    assign _7129 = _5697 ? _1422 : _33;
    assign _3017 = 5'b11111;
    assign _3018 = _2812 == _3017;
    assign _3019 = _2809 & _3018;
    always @(posedge _349) begin
        if (_347)
            _3020 <= _1422;
        else
            if (_3019)
                _3020 <= _173;
    end
    assign _3011 = 5'b11110;
    assign _3012 = _2812 == _3011;
    assign _3013 = _2809 & _3012;
    always @(posedge _349) begin
        if (_347)
            _3014 <= _1422;
        else
            if (_3013)
                _3014 <= _173;
    end
    assign _3005 = 5'b11101;
    assign _3006 = _2812 == _3005;
    assign _3007 = _2809 & _3006;
    always @(posedge _349) begin
        if (_347)
            _3008 <= _1422;
        else
            if (_3007)
                _3008 <= _173;
    end
    assign _2999 = 5'b11100;
    assign _3000 = _2812 == _2999;
    assign _3001 = _2809 & _3000;
    always @(posedge _349) begin
        if (_347)
            _3002 <= _1422;
        else
            if (_3001)
                _3002 <= _173;
    end
    assign _2993 = 5'b11011;
    assign _2994 = _2812 == _2993;
    assign _2995 = _2809 & _2994;
    always @(posedge _349) begin
        if (_347)
            _2996 <= _1422;
        else
            if (_2995)
                _2996 <= _173;
    end
    assign _2987 = 5'b11010;
    assign _2988 = _2812 == _2987;
    assign _2989 = _2809 & _2988;
    always @(posedge _349) begin
        if (_347)
            _2990 <= _1422;
        else
            if (_2989)
                _2990 <= _173;
    end
    assign _2981 = 5'b11001;
    assign _2982 = _2812 == _2981;
    assign _2983 = _2809 & _2982;
    always @(posedge _349) begin
        if (_347)
            _2984 <= _1422;
        else
            if (_2983)
                _2984 <= _173;
    end
    assign _2975 = 5'b11000;
    assign _2976 = _2812 == _2975;
    assign _2977 = _2809 & _2976;
    always @(posedge _349) begin
        if (_347)
            _2978 <= _1422;
        else
            if (_2977)
                _2978 <= _173;
    end
    assign _2969 = 5'b10111;
    assign _2970 = _2812 == _2969;
    assign _2971 = _2809 & _2970;
    always @(posedge _349) begin
        if (_347)
            _2972 <= _1422;
        else
            if (_2971)
                _2972 <= _173;
    end
    assign _2963 = 5'b10110;
    assign _2964 = _2812 == _2963;
    assign _2965 = _2809 & _2964;
    always @(posedge _349) begin
        if (_347)
            _2966 <= _1422;
        else
            if (_2965)
                _2966 <= _173;
    end
    assign _2957 = 5'b10101;
    assign _2958 = _2812 == _2957;
    assign _2959 = _2809 & _2958;
    always @(posedge _349) begin
        if (_347)
            _2960 <= _1422;
        else
            if (_2959)
                _2960 <= _173;
    end
    assign _2951 = 5'b10100;
    assign _2952 = _2812 == _2951;
    assign _2953 = _2809 & _2952;
    always @(posedge _349) begin
        if (_347)
            _2954 <= _1422;
        else
            if (_2953)
                _2954 <= _173;
    end
    assign _2945 = 5'b10011;
    assign _2946 = _2812 == _2945;
    assign _2947 = _2809 & _2946;
    always @(posedge _349) begin
        if (_347)
            _2948 <= _1422;
        else
            if (_2947)
                _2948 <= _173;
    end
    assign _2939 = 5'b10010;
    assign _2940 = _2812 == _2939;
    assign _2941 = _2809 & _2940;
    always @(posedge _349) begin
        if (_347)
            _2942 <= _1422;
        else
            if (_2941)
                _2942 <= _173;
    end
    assign _2933 = 5'b10001;
    assign _2934 = _2812 == _2933;
    assign _2935 = _2809 & _2934;
    always @(posedge _349) begin
        if (_347)
            _2936 <= _1422;
        else
            if (_2935)
                _2936 <= _173;
    end
    assign _2927 = 5'b10000;
    assign _2928 = _2812 == _2927;
    assign _2929 = _2809 & _2928;
    always @(posedge _349) begin
        if (_347)
            _2930 <= _1422;
        else
            if (_2929)
                _2930 <= _173;
    end
    assign _2921 = 5'b01111;
    assign _2922 = _2812 == _2921;
    assign _2923 = _2809 & _2922;
    always @(posedge _349) begin
        if (_347)
            _2924 <= _1422;
        else
            if (_2923)
                _2924 <= _173;
    end
    assign _2915 = 5'b01110;
    assign _2916 = _2812 == _2915;
    assign _2917 = _2809 & _2916;
    always @(posedge _349) begin
        if (_347)
            _2918 <= _1422;
        else
            if (_2917)
                _2918 <= _173;
    end
    assign _2909 = 5'b01101;
    assign _2910 = _2812 == _2909;
    assign _2911 = _2809 & _2910;
    always @(posedge _349) begin
        if (_347)
            _2912 <= _1422;
        else
            if (_2911)
                _2912 <= _173;
    end
    assign _2903 = 5'b01100;
    assign _2904 = _2812 == _2903;
    assign _2905 = _2809 & _2904;
    always @(posedge _349) begin
        if (_347)
            _2906 <= _1422;
        else
            if (_2905)
                _2906 <= _173;
    end
    assign _2897 = 5'b01011;
    assign _2898 = _2812 == _2897;
    assign _2899 = _2809 & _2898;
    always @(posedge _349) begin
        if (_347)
            _2900 <= _1422;
        else
            if (_2899)
                _2900 <= _173;
    end
    assign _2891 = 5'b01010;
    assign _2892 = _2812 == _2891;
    assign _2893 = _2809 & _2892;
    always @(posedge _349) begin
        if (_347)
            _2894 <= _1422;
        else
            if (_2893)
                _2894 <= _173;
    end
    assign _2885 = 5'b01001;
    assign _2886 = _2812 == _2885;
    assign _2887 = _2809 & _2886;
    always @(posedge _349) begin
        if (_347)
            _2888 <= _1422;
        else
            if (_2887)
                _2888 <= _173;
    end
    assign _2879 = 5'b01000;
    assign _2880 = _2812 == _2879;
    assign _2881 = _2809 & _2880;
    always @(posedge _349) begin
        if (_347)
            _2882 <= _1422;
        else
            if (_2881)
                _2882 <= _173;
    end
    assign _2873 = 5'b00111;
    assign _2874 = _2812 == _2873;
    assign _2875 = _2809 & _2874;
    always @(posedge _349) begin
        if (_347)
            _2876 <= _1422;
        else
            if (_2875)
                _2876 <= _173;
    end
    assign _2867 = 5'b00110;
    assign _2868 = _2812 == _2867;
    assign _2869 = _2809 & _2868;
    always @(posedge _349) begin
        if (_347)
            _2870 <= _1422;
        else
            if (_2869)
                _2870 <= _173;
    end
    assign _2861 = 5'b00101;
    assign _2862 = _2812 == _2861;
    assign _2863 = _2809 & _2862;
    always @(posedge _349) begin
        if (_347)
            _2864 <= _1422;
        else
            if (_2863)
                _2864 <= _173;
    end
    assign _2855 = 5'b00100;
    assign _2856 = _2812 == _2855;
    assign _2857 = _2809 & _2856;
    always @(posedge _349) begin
        if (_347)
            _2858 <= _1422;
        else
            if (_2857)
                _2858 <= _173;
    end
    assign _2849 = 5'b00011;
    assign _2850 = _2812 == _2849;
    assign _2851 = _2809 & _2850;
    always @(posedge _349) begin
        if (_347)
            _2852 <= _1422;
        else
            if (_2851)
                _2852 <= _173;
    end
    assign _2843 = 5'b00010;
    assign _2844 = _2812 == _2843;
    assign _2845 = _2809 & _2844;
    always @(posedge _349) begin
        if (_347)
            _2846 <= _1422;
        else
            if (_2845)
                _2846 <= _173;
    end
    assign _2837 = 5'b00001;
    assign _2838 = _2812 == _2837;
    assign _2839 = _2809 & _2838;
    always @(posedge _349) begin
        if (_347)
            _2840 <= _1422;
        else
            if (_2839)
                _2840 <= _173;
    end
    assign _2831 = 5'b00000;
    assign _2814 = _2812 + _2837;
    assign _2815 = _2809 ? _2814 : _2812;
    assign _34 = _2815;
    always @(posedge _349) begin
        if (_347)
            _2812 <= _2831;
        else
            _2812 <= _34;
    end
    assign _2832 = _2812 == _2831;
    assign _2833 = _2809 & _2832;
    always @(posedge _349) begin
        if (_347)
            _2834 <= _1422;
        else
            if (_2833)
                _2834 <= _173;
    end
    assign _2827 = _2825 + _2837;
    assign _2828 = _2822 ? _2827 : _2825;
    assign _35 = _2828;
    always @(posedge _349) begin
        if (_347)
            _2825 <= _2831;
        else
            _2825 <= _35;
    end
    always @* begin
        case (_2825)
        0:
            _3021 <= _2834;
        1:
            _3021 <= _2840;
        2:
            _3021 <= _2846;
        3:
            _3021 <= _2852;
        4:
            _3021 <= _2858;
        5:
            _3021 <= _2864;
        6:
            _3021 <= _2870;
        7:
            _3021 <= _2876;
        8:
            _3021 <= _2882;
        9:
            _3021 <= _2888;
        10:
            _3021 <= _2894;
        11:
            _3021 <= _2900;
        12:
            _3021 <= _2906;
        13:
            _3021 <= _2912;
        14:
            _3021 <= _2918;
        15:
            _3021 <= _2924;
        16:
            _3021 <= _2930;
        17:
            _3021 <= _2936;
        18:
            _3021 <= _2942;
        19:
            _3021 <= _2948;
        20:
            _3021 <= _2954;
        21:
            _3021 <= _2960;
        22:
            _3021 <= _2966;
        23:
            _3021 <= _2972;
        24:
            _3021 <= _2978;
        25:
            _3021 <= _2984;
        26:
            _3021 <= _2990;
        27:
            _3021 <= _2996;
        28:
            _3021 <= _3002;
        29:
            _3021 <= _3008;
        30:
            _3021 <= _3014;
        default:
            _3021 <= _3020;
        endcase
    end
    assign _36 = _3021;
    assign _7126 = _108 ? _1422 : _36;
    assign _7120 = _57[47:40];
    assign _7119 = _57[39:32];
    assign _7118 = _57[31:24];
    assign _7117 = _57[23:16];
    assign _7116 = _57[15:8];
    assign _3560 = 3'b111;
    assign _3561 = _3028 == _3560;
    assign _3562 = _3025 & _3561;
    assign _3559 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _349) begin
        if (_347)
            _3563 <= _3559;
        else
            if (_3562)
                _3563 <= _55;
    end
    assign _3554 = 3'b110;
    assign _3555 = _3028 == _3554;
    assign _3556 = _3025 & _3555;
    always @(posedge _349) begin
        if (_347)
            _3557 <= _3559;
        else
            if (_3556)
                _3557 <= _55;
    end
    assign _3548 = 3'b101;
    assign _3549 = _3028 == _3548;
    assign _3550 = _3025 & _3549;
    always @(posedge _349) begin
        if (_347)
            _3551 <= _3559;
        else
            if (_3550)
                _3551 <= _55;
    end
    assign _3542 = 3'b100;
    assign _3543 = _3028 == _3542;
    assign _3544 = _3025 & _3543;
    always @(posedge _349) begin
        if (_347)
            _3545 <= _3559;
        else
            if (_3544)
                _3545 <= _55;
    end
    assign _3536 = 3'b011;
    assign _3537 = _3028 == _3536;
    assign _3538 = _3025 & _3537;
    always @(posedge _349) begin
        if (_347)
            _3539 <= _3559;
        else
            if (_3538)
                _3539 <= _55;
    end
    assign _3530 = 3'b010;
    assign _3531 = _3028 == _3530;
    assign _3532 = _3025 & _3531;
    always @(posedge _349) begin
        if (_347)
            _3533 <= _3559;
        else
            if (_3532)
                _3533 <= _55;
    end
    assign _3524 = 3'b001;
    assign _3525 = _3028 == _3524;
    assign _3526 = _3025 & _3525;
    always @(posedge _349) begin
        if (_347)
            _3527 <= _3559;
        else
            if (_3526)
                _3527 <= _55;
    end
    assign _3030 = _3028 + _3524;
    assign _3031 = _3025 ? _3030 : _3028;
    assign _37 = _3031;
    always @(posedge _349) begin
        if (_347)
            _3028 <= _1214;
        else
            _3028 <= _37;
    end
    assign _3519 = _3028 == _1214;
    assign _3520 = _3025 & _3519;
    assign _2733 = { _2725,
                     f_unexp_now };
    assign _2735 = f_amb_now ? _2509 : _2733;
    assign _3499 = _3390 - _3495;
    assign _3039 = 29'b11111111111111111111111111111;
    assign _3038 = 29'b00000000000000000000000000000;
    assign _3041 = 29'b00000000000000000000000000001;
    assign _3042 = ts_hi_m1 + _3041;
    assign _3035 = ts_reg[2:0];
    assign _3037 = _3035 == _3560;
    assign _3043 = _3037 ? _3042 : ts_hi_m1;
    assign _38 = _3043;
    always @(posedge _349) begin
        if (_347)
            ts_hi_m1 <= _3039;
        else
            ts_hi_m1 <= _38;
    end
    assign _3497 = ts_reg[31:3];
    assign _3061 = _3048 + _3524;
    assign _3057 = _3048 == _3560;
    assign _3058 = ~ _3057;
    assign _3055 = _828[0:0];
    assign _3059 = _3055 & _3058;
    assign _3062 = _3059 ? _3061 : _3048;
    assign _3052 = _828[0:0];
    assign _3053 = ~ _3052;
    assign _3050 = f_changed[0:0];
    assign _3049 = f_chg_now[0:0];
    assign _3051 = _3049 & _3050;
    assign _3054 = _3051 & _3053;
    assign _3064 = _3054 ? _3524 : _3062;
    assign _3045 = _356 == _1413;
    assign _3065 = _3045 ? _3064 : _3048;
    assign _39 = _3065;
    always @(posedge _349) begin
        if (_347)
            _3048 <= _1214;
        else
            _3048 <= _39;
    end
    assign _3488 = _828[0:0];
    assign _3490 = _3488 ? _3048 : _1214;
    assign _3082 = _3069 + _3524;
    assign _3078 = _3069 == _3560;
    assign _3079 = ~ _3078;
    assign _3076 = _828[1:1];
    assign _3080 = _3076 & _3079;
    assign _3083 = _3080 ? _3082 : _3069;
    assign _3073 = _828[1:1];
    assign _3074 = ~ _3073;
    assign _3071 = f_changed[1:1];
    assign _3070 = f_chg_now[1:1];
    assign _3072 = _3070 & _3071;
    assign _3075 = _3072 & _3074;
    assign _3085 = _3075 ? _3524 : _3083;
    assign _3066 = _356 == _1413;
    assign _3086 = _3066 ? _3085 : _3069;
    assign _40 = _3086;
    always @(posedge _349) begin
        if (_347)
            _3069 <= _1214;
        else
            _3069 <= _40;
    end
    assign _3485 = _828[1:1];
    assign _3487 = _3485 ? _3069 : _1214;
    assign _3491 = _3447 ? _3490 : _3487;
    assign _3103 = _3090 + _3524;
    assign _3099 = _3090 == _3560;
    assign _3100 = ~ _3099;
    assign _3097 = _828[2:2];
    assign _3101 = _3097 & _3100;
    assign _3104 = _3101 ? _3103 : _3090;
    assign _3094 = _828[2:2];
    assign _3095 = ~ _3094;
    assign _3092 = f_changed[2:2];
    assign _3091 = f_chg_now[2:2];
    assign _3093 = _3091 & _3092;
    assign _3096 = _3093 & _3095;
    assign _3106 = _3096 ? _3524 : _3104;
    assign _3087 = _356 == _1413;
    assign _3107 = _3087 ? _3106 : _3090;
    assign _41 = _3107;
    always @(posedge _349) begin
        if (_347)
            _3090 <= _1214;
        else
            _3090 <= _41;
    end
    assign _3481 = _828[2:2];
    assign _3483 = _3481 ? _3090 : _1214;
    assign _3124 = _3111 + _3524;
    assign _3120 = _3111 == _3560;
    assign _3121 = ~ _3120;
    assign _3118 = _828[3:3];
    assign _3122 = _3118 & _3121;
    assign _3125 = _3122 ? _3124 : _3111;
    assign _3115 = _828[3:3];
    assign _3116 = ~ _3115;
    assign _3113 = f_changed[3:3];
    assign _3112 = f_chg_now[3:3];
    assign _3114 = _3112 & _3113;
    assign _3117 = _3114 & _3116;
    assign _3127 = _3117 ? _3524 : _3125;
    assign _3108 = _356 == _1413;
    assign _3128 = _3108 ? _3127 : _3111;
    assign _42 = _3128;
    always @(posedge _349) begin
        if (_347)
            _3111 <= _1214;
        else
            _3111 <= _42;
    end
    assign _3478 = _828[3:3];
    assign _3480 = _3478 ? _3111 : _1214;
    assign _3484 = _3450 ? _3483 : _3480;
    assign _3492 = _3449 ? _3491 : _3484;
    assign _3145 = _3132 + _3524;
    assign _3141 = _3132 == _3560;
    assign _3142 = ~ _3141;
    assign _3139 = _828[4:4];
    assign _3143 = _3139 & _3142;
    assign _3146 = _3143 ? _3145 : _3132;
    assign _3136 = _828[4:4];
    assign _3137 = ~ _3136;
    assign _3134 = f_changed[4:4];
    assign _3133 = f_chg_now[4:4];
    assign _3135 = _3133 & _3134;
    assign _3138 = _3135 & _3137;
    assign _3148 = _3138 ? _3524 : _3146;
    assign _3129 = _356 == _1413;
    assign _3149 = _3129 ? _3148 : _3132;
    assign _43 = _3149;
    always @(posedge _349) begin
        if (_347)
            _3132 <= _1214;
        else
            _3132 <= _43;
    end
    assign _3473 = _828[4:4];
    assign _3475 = _3473 ? _3132 : _1214;
    assign _3166 = _3153 + _3524;
    assign _3162 = _3153 == _3560;
    assign _3163 = ~ _3162;
    assign _3160 = _828[5:5];
    assign _3164 = _3160 & _3163;
    assign _3167 = _3164 ? _3166 : _3153;
    assign _3157 = _828[5:5];
    assign _3158 = ~ _3157;
    assign _3155 = f_changed[5:5];
    assign _3154 = f_chg_now[5:5];
    assign _3156 = _3154 & _3155;
    assign _3159 = _3156 & _3158;
    assign _3169 = _3159 ? _3524 : _3167;
    assign _3150 = _356 == _1413;
    assign _3170 = _3150 ? _3169 : _3153;
    assign _44 = _3170;
    always @(posedge _349) begin
        if (_347)
            _3153 <= _1214;
        else
            _3153 <= _44;
    end
    assign _3470 = _828[5:5];
    assign _3472 = _3470 ? _3153 : _1214;
    assign _3476 = _3454 ? _3475 : _3472;
    assign _3187 = _3174 + _3524;
    assign _3183 = _3174 == _3560;
    assign _3184 = ~ _3183;
    assign _3181 = _828[6:6];
    assign _3185 = _3181 & _3184;
    assign _3188 = _3185 ? _3187 : _3174;
    assign _3178 = _828[6:6];
    assign _3179 = ~ _3178;
    assign _3176 = f_changed[6:6];
    assign _3175 = f_chg_now[6:6];
    assign _3177 = _3175 & _3176;
    assign _3180 = _3177 & _3179;
    assign _3190 = _3180 ? _3524 : _3188;
    assign _3171 = _356 == _1413;
    assign _3191 = _3171 ? _3190 : _3174;
    assign _45 = _3191;
    always @(posedge _349) begin
        if (_347)
            _3174 <= _1214;
        else
            _3174 <= _45;
    end
    assign _3466 = _828[6:6];
    assign _3468 = _3466 ? _3174 : _1214;
    assign _3208 = _3195 + _3524;
    assign _3204 = _3195 == _3560;
    assign _3205 = ~ _3204;
    assign _3202 = _828[7:7];
    assign _3206 = _3202 & _3205;
    assign _3209 = _3206 ? _3208 : _3195;
    assign _3199 = _828[7:7];
    assign _3200 = ~ _3199;
    assign _3197 = f_changed[7:7];
    assign _3196 = f_chg_now[7:7];
    assign _3198 = _3196 & _3197;
    assign _3201 = _3198 & _3200;
    assign _3211 = _3201 ? _3524 : _3209;
    assign _3192 = _356 == _1413;
    assign _3212 = _3192 ? _3211 : _3195;
    assign _46 = _3212;
    always @(posedge _349) begin
        if (_347)
            _3195 <= _1214;
        else
            _3195 <= _46;
    end
    assign _3463 = _828[7:7];
    assign _3465 = _3463 ? _3195 : _1214;
    assign _3469 = _3457 ? _3468 : _3465;
    assign _3477 = _3456 ? _3476 : _3469;
    assign _3493 = _3453 ? _3492 : _3477;
    assign _3458 = _857[7:7];
    assign _3457 = _857[6:6];
    assign _3459 = _3457 | _3458;
    assign _3455 = _857[5:5];
    assign _3454 = _857[4:4];
    assign _3456 = _3454 | _3455;
    assign _3460 = _3456 | _3459;
    assign _3451 = _857[3:3];
    assign _3450 = _857[2:2];
    assign _3452 = _3450 | _3451;
    assign _3448 = _857[1:1];
    assign _3447 = _857[0:0];
    assign _3449 = _3447 | _3448;
    assign _3453 = _3449 | _3452;
    assign _3461 = _3453 | _3460;
    assign _3494 = _3461 ? _3493 : _1214;
    assign _3231 = _3218 + _3524;
    assign _3227 = _3218 == _3560;
    assign _3228 = ~ _3227;
    assign _3225 = f_changed[0:0];
    assign _3229 = _3225 & _3228;
    assign _3232 = _3229 ? _3231 : _3218;
    assign _3222 = f_changed[0:0];
    assign _3223 = ~ _3222;
    assign _3221 = f_chg_now[0:0];
    assign _3224 = _3221 & _3223;
    assign _3234 = _3224 ? _3524 : _3232;
    assign _3215 = _356 == _1414;
    assign _3220 = _3215 ? _1214 : _3218;
    assign _3213 = _356 == _1413;
    assign _3235 = _3213 ? _3234 : _3220;
    assign _47 = _3235;
    always @(posedge _349) begin
        if (_347)
            _3218 <= _1214;
        else
            _3218 <= _47;
    end
    assign _3436 = f_watch[0:0];
    assign _3435 = f_changed[0:0];
    assign _3437 = _3435 & _3436;
    assign _3439 = _3437 ? _3218 : _1214;
    assign _3253 = _3240 + _3524;
    assign _3249 = _3240 == _3560;
    assign _3250 = ~ _3249;
    assign _3247 = f_changed[1:1];
    assign _3251 = _3247 & _3250;
    assign _3254 = _3251 ? _3253 : _3240;
    assign _3244 = f_changed[1:1];
    assign _3245 = ~ _3244;
    assign _3243 = f_chg_now[1:1];
    assign _3246 = _3243 & _3245;
    assign _3256 = _3246 ? _3524 : _3254;
    assign _3237 = _356 == _1414;
    assign _3242 = _3237 ? _1214 : _3240;
    assign _3236 = _356 == _1413;
    assign _3257 = _3236 ? _3256 : _3242;
    assign _48 = _3257;
    always @(posedge _349) begin
        if (_347)
            _3240 <= _1214;
        else
            _3240 <= _48;
    end
    assign _3431 = f_watch[1:1];
    assign _3430 = f_changed[1:1];
    assign _3432 = _3430 & _3431;
    assign _3434 = _3432 ? _3240 : _1214;
    assign _3440 = _3434 < _3439;
    assign _3441 = _3440 ? _3439 : _3434;
    assign _3275 = _3262 + _3524;
    assign _3271 = _3262 == _3560;
    assign _3272 = ~ _3271;
    assign _3269 = f_changed[2:2];
    assign _3273 = _3269 & _3272;
    assign _3276 = _3273 ? _3275 : _3262;
    assign _3266 = f_changed[2:2];
    assign _3267 = ~ _3266;
    assign _3265 = f_chg_now[2:2];
    assign _3268 = _3265 & _3267;
    assign _3278 = _3268 ? _3524 : _3276;
    assign _3259 = _356 == _1414;
    assign _3264 = _3259 ? _1214 : _3262;
    assign _3258 = _356 == _1413;
    assign _3279 = _3258 ? _3278 : _3264;
    assign _49 = _3279;
    always @(posedge _349) begin
        if (_347)
            _3262 <= _1214;
        else
            _3262 <= _49;
    end
    assign _3424 = f_watch[2:2];
    assign _3423 = f_changed[2:2];
    assign _3425 = _3423 & _3424;
    assign _3427 = _3425 ? _3262 : _1214;
    assign _3297 = _3284 + _3524;
    assign _3293 = _3284 == _3560;
    assign _3294 = ~ _3293;
    assign _3291 = f_changed[3:3];
    assign _3295 = _3291 & _3294;
    assign _3298 = _3295 ? _3297 : _3284;
    assign _3288 = f_changed[3:3];
    assign _3289 = ~ _3288;
    assign _3287 = f_chg_now[3:3];
    assign _3290 = _3287 & _3289;
    assign _3300 = _3290 ? _3524 : _3298;
    assign _3281 = _356 == _1414;
    assign _3286 = _3281 ? _1214 : _3284;
    assign _3280 = _356 == _1413;
    assign _3301 = _3280 ? _3300 : _3286;
    assign _50 = _3301;
    always @(posedge _349) begin
        if (_347)
            _3284 <= _1214;
        else
            _3284 <= _50;
    end
    assign _3419 = f_watch[3:3];
    assign _3418 = f_changed[3:3];
    assign _3420 = _3418 & _3419;
    assign _3422 = _3420 ? _3284 : _1214;
    assign _3428 = _3422 < _3427;
    assign _3429 = _3428 ? _3427 : _3422;
    assign _3442 = _3429 < _3441;
    assign _3443 = _3442 ? _3441 : _3429;
    assign _3319 = _3306 + _3524;
    assign _3315 = _3306 == _3560;
    assign _3316 = ~ _3315;
    assign _3313 = f_changed[4:4];
    assign _3317 = _3313 & _3316;
    assign _3320 = _3317 ? _3319 : _3306;
    assign _3310 = f_changed[4:4];
    assign _3311 = ~ _3310;
    assign _3309 = f_chg_now[4:4];
    assign _3312 = _3309 & _3311;
    assign _3322 = _3312 ? _3524 : _3320;
    assign _3303 = _356 == _1414;
    assign _3308 = _3303 ? _1214 : _3306;
    assign _3302 = _356 == _1413;
    assign _3323 = _3302 ? _3322 : _3308;
    assign _51 = _3323;
    always @(posedge _349) begin
        if (_347)
            _3306 <= _1214;
        else
            _3306 <= _51;
    end
    assign _3410 = f_watch[4:4];
    assign _3409 = f_changed[4:4];
    assign _3411 = _3409 & _3410;
    assign _3413 = _3411 ? _3306 : _1214;
    assign _3341 = _3328 + _3524;
    assign _3337 = _3328 == _3560;
    assign _3338 = ~ _3337;
    assign _3335 = f_changed[5:5];
    assign _3339 = _3335 & _3338;
    assign _3342 = _3339 ? _3341 : _3328;
    assign _3332 = f_changed[5:5];
    assign _3333 = ~ _3332;
    assign _3331 = f_chg_now[5:5];
    assign _3334 = _3331 & _3333;
    assign _3344 = _3334 ? _3524 : _3342;
    assign _3325 = _356 == _1414;
    assign _3330 = _3325 ? _1214 : _3328;
    assign _3324 = _356 == _1413;
    assign _3345 = _3324 ? _3344 : _3330;
    assign _52 = _3345;
    always @(posedge _349) begin
        if (_347)
            _3328 <= _1214;
        else
            _3328 <= _52;
    end
    assign _3405 = f_watch[5:5];
    assign _3404 = f_changed[5:5];
    assign _3406 = _3404 & _3405;
    assign _3408 = _3406 ? _3328 : _1214;
    assign _3414 = _3408 < _3413;
    assign _3415 = _3414 ? _3413 : _3408;
    assign _3363 = _3350 + _3524;
    assign _3359 = _3350 == _3560;
    assign _3360 = ~ _3359;
    assign _3357 = f_changed[6:6];
    assign _3361 = _3357 & _3360;
    assign _3364 = _3361 ? _3363 : _3350;
    assign _3354 = f_changed[6:6];
    assign _3355 = ~ _3354;
    assign _3353 = f_chg_now[6:6];
    assign _3356 = _3353 & _3355;
    assign _3366 = _3356 ? _3524 : _3364;
    assign _3347 = _356 == _1414;
    assign _3352 = _3347 ? _1214 : _3350;
    assign _3346 = _356 == _1413;
    assign _3367 = _3346 ? _3366 : _3352;
    assign _53 = _3367;
    always @(posedge _349) begin
        if (_347)
            _3350 <= _1214;
        else
            _3350 <= _53;
    end
    assign _3398 = f_watch[6:6];
    assign _3397 = f_changed[6:6];
    assign _3399 = _3397 & _3398;
    assign _3401 = _3399 ? _3350 : _1214;
    assign _3385 = _3372 + _3524;
    assign _3381 = _3372 == _3560;
    assign _3382 = ~ _3381;
    assign _3379 = f_changed[7:7];
    assign _3383 = _3379 & _3382;
    assign _3386 = _3383 ? _3385 : _3372;
    assign _3376 = f_changed[7:7];
    assign _3377 = ~ _3376;
    assign _3375 = f_chg_now[7:7];
    assign _3378 = _3375 & _3377;
    assign _3388 = _3378 ? _3524 : _3386;
    assign _3369 = _356 == _1414;
    assign _3374 = _3369 ? _1214 : _3372;
    assign _3368 = _356 == _1413;
    assign _3389 = _3368 ? _3388 : _3374;
    assign _54 = _3389;
    always @(posedge _349) begin
        if (_347)
            _3372 <= _1214;
        else
            _3372 <= _54;
    end
    assign _3393 = f_watch[7:7];
    assign _3392 = f_changed[7:7];
    assign _3394 = _3392 & _3393;
    assign _3396 = _3394 ? _3372 : _1214;
    assign _3402 = _3396 < _3401;
    assign _3403 = _3402 ? _3401 : _3396;
    assign _3416 = _3403 < _3415;
    assign _3417 = _3416 ? _3415 : _3403;
    assign _3444 = _3417 < _3443;
    assign _3445 = _3444 ? _3443 : _3417;
    assign _3446 = f_unexp_now ? _3445 : _1214;
    assign _3495 = f_amb_now ? _3494 : _3446;
    assign _3390 = ts_reg[2:0];
    assign _3496 = _3390 < _3495;
    assign _3498 = _3496 ? ts_hi_m1 : _3497;
    assign _3500 = { _3498,
                     _3499 };
    assign _3501 = { _3500,
                     _1342,
                     _2735,
                     _379 };
    always @(posedge _349) begin
        if (_347)
            _3504 <= _3559;
        else
            _3504 <= _3501;
    end
    assign _55 = _3504;
    always @(posedge _349) begin
        if (_347)
            _3521 <= _3559;
        else
            if (_3520)
                _3521 <= _55;
    end
    assign _3514 = _3512 + _3524;
    assign _3515 = _3509 ? _3514 : _3512;
    assign _56 = _3515;
    always @(posedge _349) begin
        if (_347)
            _3512 <= _1214;
        else
            _3512 <= _56;
    end
    always @* begin
        case (_3512)
        0:
            _3564 <= _3521;
        1:
            _3564 <= _3527;
        2:
            _3564 <= _3533;
        3:
            _3564 <= _3539;
        4:
            _3564 <= _3545;
        5:
            _3564 <= _3551;
        6:
            _3564 <= _3557;
        default:
            _3564 <= _3563;
        endcase
    end
    assign _57 = _3564;
    assign _7115 = _57[7:0];
    assign _7114 = _1470[2:0];
    always @* begin
        case (_7114)
        0:
            _7121 <= _7115;
        1:
            _7121 <= _7116;
        2:
            _7121 <= _7117;
        3:
            _7121 <= _7118;
        4:
            _7121 <= _7119;
        default:
            _7121 <= _7120;
        endcase
    end
    assign _7123 = _107 ? _1422 : _7121;
    assign _7112 = _60[31:24];
    assign _7111 = _60[23:16];
    assign _7110 = _60[15:8];
    assign _59 = ram_cov_rdata;
    assign _3565 = ~ f_sweeping;
    assign _3566 = _1450 & _3565;
    assign _3568 = _3566 ? _59 : _1389;
    assign _60 = _3568;
    assign _7109 = _60[7:0];
    assign _7108 = _1470[1:0];
    always @* begin
        case (_7108)
        0:
            _7113 <= _7109;
        1:
            _7113 <= _7110;
        2:
            _7113 <= _7111;
        default:
            _7113 <= _7112;
        endcase
    end
    assign _7102 = _61[23:20];
    assign _7103 = { _2384,
                     _7102 };
    assign _7100 = _61[19:12];
    assign _7098 = _61[11:8];
    assign _7099 = { _2384,
                     _7098 };
    assign _3569 = { _1866,
                     _2240 };
    assign _61 = _3569;
    assign _7096 = _61[7:0];
    assign _7095 = _68[39:32];
    assign _7094 = _68[31:24];
    assign _7093 = _68[23:16];
    assign _7092 = _68[15:8];
    assign _3604 = 8'b00000001;
    assign _3605 = _3599 + _3604;
    assign _3601 = _3599 == _1420;
    assign _3602 = ~ _3601;
    assign _3593 = ~ _2177;
    assign _3590 = _2216 == _1214;
    assign _3591 = ~ _3590;
    assign _3587 = _1924 | _750;
    assign _3584 = ~ _2179;
    assign _3585 = _3583 & _3584;
    assign _3586 = _3585 & _1928;
    assign _3588 = _3586 & _3587;
    assign _3592 = _3588 & _3591;
    assign _3594 = _3592 & _3593;
    assign _3580 = _3575 & _3579;
    assign _3595 = _3580 | _3594;
    assign _3596 = _3595 | _100;
    assign _3603 = _3596 & _3602;
    assign _3606 = _3603 ? _3605 : _3599;
    assign _3608 = _3572 ? _1422 : _3606;
    assign _62 = _3608;
    always @(posedge _349) begin
        if (_347)
            _3599 <= _1422;
        else
            _3599 <= _62;
    end
    assign _3647 = _3641 + _3604;
    assign _3643 = _3641 == _1420;
    assign _3644 = ~ _3643;
    assign _3635 = ~ _1784;
    assign _3632 = _1823 == _1214;
    assign _3633 = ~ _3632;
    assign _3629 = _1528 | _764;
    assign _3626 = ~ _1786;
    assign _3627 = _3625 & _3626;
    assign _3628 = _3627 & _1532;
    assign _3630 = _3628 & _3629;
    assign _3634 = _3630 & _3633;
    assign _3636 = _3634 & _3635;
    assign _3579 = _3576 ? _3578 : _724;
    assign _3621 = _3618 & _3579;
    assign _3622 = _3620 | _3621;
    assign _3637 = _3622 | _3636;
    assign _3638 = _3637 | _99;
    assign _3645 = _3638 & _3644;
    assign _3648 = _3645 ? _3647 : _3641;
    assign _3650 = _3572 ? _1422 : _3648;
    assign _63 = _3650;
    always @(posedge _349) begin
        if (_347)
            _3641 <= _1422;
        else
            _3641 <= _63;
    end
    assign _3703 = _3697 + _3604;
    assign _3699 = _3697 == _1420;
    assign _3700 = ~ _3699;
    assign _3693 = _3690 & _724;
    assign _3694 = _3692 | _3693;
    assign _3701 = _3694 & _3700;
    assign _3704 = _3701 ? _3703 : _3697;
    assign _3706 = _3572 ? _1422 : _3704;
    assign _64 = _3706;
    always @(posedge _349) begin
        if (_347)
            _3697 <= _1422;
        else
            _3697 <= _64;
    end
    assign _3716 = _3710 + _3604;
    assign _3712 = _3710 == _1420;
    assign _3713 = ~ _3712;
    assign _3714 = _3707 & _3713;
    assign _3717 = _3714 ? _3716 : _3710;
    assign _3719 = _3572 ? _1422 : _3717;
    assign _65 = _3719;
    always @(posedge _349) begin
        if (_347)
            _3710 <= _1422;
        else
            _3710 <= _65;
    end
    assign _3748 = _3742 + _3604;
    assign _3744 = _3742 == _1420;
    assign _3745 = ~ _3744;
    assign _3746 = _3739 & _3745;
    assign _3749 = _3746 ? _3748 : _3742;
    assign _3733 = _1400[5:5];
    assign _3732 = _3730 == _2384;
    assign _3734 = _3732 ? _3733 : _1206;
    assign _3735 = _3728 ? _3734 : _1206;
    assign _66 = _3735;
    always @(posedge _349) begin
        if (_347)
            _3572 <= _1206;
        else
            _3572 <= _66;
    end
    assign _3751 = _3572 ? _1422 : _3749;
    assign _67 = _3751;
    always @(posedge _349) begin
        if (_347)
            _3742 <= _1422;
        else
            _3742 <= _67;
    end
    assign _3752 = { _3742,
                     _3710,
                     _3697,
                     _3641,
                     _3599 };
    assign _68 = _3752;
    assign _7091 = _68[7:0];
    assign _7090 = _1470[3:0];
    always @* begin
        case (_7090)
        0:
            _7105 <= _7091;
        1:
            _7105 <= _7092;
        2:
            _7105 <= _7093;
        3:
            _7105 <= _7094;
        4:
            _7105 <= _7095;
        5:
            _7105 <= _7096;
        6:
            _7105 <= _7099;
        7:
            _7105 <= _7100;
        8:
            _7105 <= _7103;
        default:
            _7105 <= _1422;
        endcase
    end
    assign _69 = _1512;
    assign _7086 = { gnd,
                     _69 };
    assign _7085 = { _1214,
                     _2766 };
    assign _7082 = _2754[4:0];
    assign _7080 = _2754[5:5];
    assign _7083 = { _7080,
                     _2509,
                     _7082 };
    assign _7079 = 8'b01000000;
    assign _7078 = 8'b00100000;
    assign _7077 = 8'b00100100;
    assign _7076 = 8'b00000010;
    assign _3806 = 1'b1;
    assign _3768 = f_act_en & _3767;
    assign _3802 = _3768 & _3801;
    assign _3807 = _3802 ? _3806 : _3805;
    assign _3809 = _3755 ? _1206 : _3807;
    assign _70 = _3809;
    always @(posedge _349) begin
        if (_347)
            _3805 <= _1206;
        else
            _3805 <= _70;
    end
    assign _71 = _3805;
    assign _72 = f_sweeping;
    assign _73 = f_image_valid;
    assign _7075 = { _73,
                     _72,
                     _71,
                     _2831 };
    assign _3818 = _1470[3:0];
    assign _3820 = _3818 == _2374;
    assign _3821 = _3820 ? _1400 : _2578;
    assign _3822 = _3817 ? _3821 : _2578;
    assign _74 = _3822;
    always @(posedge _349) begin
        if (_347)
            _2578 <= _1422;
        else
            _2578 <= _74;
    end
    assign _3823 = _1470[3:0];
    assign _3825 = _3823 == _2379;
    assign _3826 = _3825 ? _1400 : _2581;
    assign _3827 = _3817 ? _3826 : _2581;
    assign _75 = _3827;
    always @(posedge _349) begin
        if (_347)
            _2581 <= _1422;
        else
            _2581 <= _75;
    end
    assign _3828 = _1470[3:0];
    assign _3830 = _3828 == _2384;
    assign _3831 = _3830 ? _1400 : _2584;
    assign _3832 = _3817 ? _3831 : _2584;
    assign _76 = _3832;
    always @(posedge _349) begin
        if (_347)
            _2584 <= _1422;
        else
            _2584 <= _76;
    end
    assign _7073 = _1470[3:0];
    always @* begin
        case (_7073)
        0:
            _7088 <= _2584;
        1:
            _7088 <= _2581;
        2:
            _7088 <= _2578;
        3:
            _7088 <= _7075;
        4:
            _7088 <= _7076;
        5:
            _7088 <= _7077;
        6:
            _7088 <= _7078;
        7:
            _7088 <= _7079;
        8:
            _7088 <= _6736;
        9:
            _7088 <= _6744;
        10:
            _7088 <= _6752;
        11:
            _7088 <= _6760;
        12:
            _7088 <= _7083;
        13:
            _7088 <= _7085;
        14:
            _7088 <= _7086;
        default:
            _7088 <= _1422;
        endcase
    end
    assign _7069 = _79[15:8];
    assign _3866 = _3864 ? _3524 : _3855;
    assign _3854 = f_lane0_out ? _3542 : _3530;
    assign _3855 = _3848 ? _3854 : _3851;
    assign _3867 = _2122 ? _3866 : _3855;
    assign _3869 = _3834 ? _1214 : _3867;
    assign _3871 = _3583 ? _1214 : _3869;
    assign _77 = _3871;
    always @(posedge _349) begin
        if (_347)
            _3851 <= _1214;
        else
            _3851 <= _77;
    end
    assign _3912 = { _750,
                     _753,
                     _756,
                     _759,
                     gnd,
                     _3851 };
    assign _3905 = _3903 ? _3524 : _3894;
    assign _3893 = f_lane1_out ? _3542 : _3530;
    assign _3894 = _3887 ? _3893 : _3890;
    assign _3906 = _1729 ? _3905 : _3894;
    assign _3908 = _3873 ? _1214 : _3906;
    assign _3910 = _3625 ? _1214 : _3908;
    assign _78 = _3910;
    always @(posedge _349) begin
        if (_347)
            _3890 <= _1214;
        else
            _3890 <= _78;
    end
    assign _3911 = { _764,
                     _767,
                     _770,
                     _773,
                     gnd,
                     _3890 };
    assign _3913 = { _3911,
                     _3912 };
    assign _79 = _3913;
    assign _7068 = _79[7:0];
    assign _7067 = _3919[23:16];
    assign _7066 = _3919[15:8];
    assign _3918 = 24'b000000000000000000000000;
    assign _3930 = _82[31:8];
    assign _3926 = _1470[3:0];
    assign _3928 = _3926 == _2344;
    assign _3924 = _1384 == _1214;
    assign _3922 = _1376 & _1381;
    assign _3925 = _3922 & _3924;
    assign _3929 = _3925 & _3928;
    assign _3931 = _3929 ? _3930 : _3919;
    assign _3932 = _3921 ? _3931 : _3919;
    assign _3933 = _3916 ? _3932 : _3919;
    assign _80 = _3933;
    always @(posedge _349) begin
        if (_347)
            _3919 <= _3918;
        else
            _3919 <= _80;
    end
    assign _7065 = _3919[7:0];
    assign _3934 = 32'b00000000000000000000000000000001;
    assign _3935 = ts_reg + _3934;
    assign _81 = _3935;
    always @(posedge _349) begin
        if (_347)
            ts_reg <= _1389;
        else
            ts_reg <= _81;
    end
    assign _82 = ts_reg;
    assign _7064 = _82[7:0];
    assign _83 = _1342;
    assign _7063 = { _2509,
                     _83 };
    assign _4008 = _4004 ? _3996 : _4007;
    assign _4010 = _3755 ? _1214 : _4008;
    assign _84 = _4010;
    always @(posedge _349) begin
        if (_347)
            _4007 <= _1214;
        else
            _4007 <= _84;
    end
    assign _85 = _4007;
    assign _4003 = ~ _4002;
    assign _3993 = _3941 ? _3524 : _3530;
    assign _3990 = _3965 ? _3536 : _3542;
    assign _3994 = _3957 ? _3993 : _3990;
    assign _3986 = _3974 ? _3548 : _3554;
    assign _3987 = _3979 ? _3986 : _3560;
    assign _3995 = _3970 ? _3994 : _3987;
    assign _3978 = _3977 & _3576;
    assign _3971 = _1849 | _1448;
    assign _3972 = _3971 | _3949;
    assign _3973 = _3972 | _1502;
    assign _3974 = f_sweeping & _3973;
    assign _3979 = _3974 | _3978;
    assign _3980 = _3979 | _1518;
    assign _3966 = f_image_valid & _2500;
    assign _3967 = ~ _3966;
    assign _3968 = _2485 & _3967;
    assign _3963 = _3960[1:1];
    assign _3964 = _3963 & _2427;
    assign _4018 = _1470[5:5];
    assign _4020 = _4018 == _1206;
    assign _4022 = _4020 ? _1413 : _2509;
    assign _4015 = _1470[5:5];
    assign _4017 = _4015 == _3806;
    assign _4024 = _4017 ? _1414 : _4022;
    assign _4025 = _4013 ? _4024 : _2509;
    assign _86 = _4025;
    always @(posedge _349) begin
        if (_347)
            _3960 <= _2509;
        else
            _3960 <= _86;
    end
    assign _3961 = _3960[0:0];
    assign _3962 = _3961 & _2401;
    assign _3965 = _3962 | _3964;
    assign _3969 = _3965 | _3968;
    assign _87 = _1338;
    always @(posedge _349) begin
        if (_347)
            _1406 <= _1206;
        else
            _1406 <= _87;
    end
    assign _3954 = _1338 | _1406;
    assign _3953 = _1448 & _1450;
    assign _3955 = _3953 & _3954;
    assign _3951 = ~ _1450;
    assign _3948 = _1384 == _3530;
    assign _3943 = _1368 == _1214;
    assign _3944 = _3916 & _3943;
    assign _3945 = _3944 & _1376;
    assign _3946 = _3945 & _1381;
    assign _3949 = _3946 & _3948;
    assign _1472 = 2'b11;
    assign _1471 = _1470[1:0];
    assign _1473 = _1471 == _1472;
    assign _4028 = _1473 ? _3806 : _1206;
    assign _1386 = _1384 == _3530;
    assign _1387 = _1383 & _1386;
    assign _4029 = _1387 ? _4028 : _1206;
    assign _88 = _4029;
    always @(posedge _349) begin
        if (_347)
            _1448 <= _1206;
        else
            _1448 <= _88;
    end
    assign _3950 = _1448 | _3949;
    assign _3952 = _3950 & _3951;
    assign _3956 = _3952 | _3955;
    assign _3940 = ~ _1450;
    assign _3939 = _1849 | _3938;
    assign _3941 = _3939 & _3940;
    assign _3957 = _3941 | _3956;
    assign _3970 = _3957 | _3969;
    assign _3981 = _3970 | _3980;
    assign _3996 = _3981 ? _3995 : _1214;
    assign _3998 = _3996 == _1214;
    assign _3999 = ~ _3998;
    assign _4004 = _3999 & _4003;
    assign _4036 = _4004 ? _3806 : _4002;
    assign _4032 = _1400[3:3];
    assign _4031 = _3730 == _2384;
    assign _4033 = _4031 ? _4032 : _1206;
    assign _4034 = _3728 ? _4033 : _1206;
    assign _89 = _4034;
    always @(posedge _349) begin
        if (_347)
            _3755 <= _1206;
        else
            _3755 <= _89;
    end
    assign _4038 = _3755 ? _1206 : _4036;
    assign _90 = _4038;
    always @(posedge _349) begin
        if (_347)
            _4002 <= _1206;
        else
            _4002 <= _90;
    end
    assign _91 = _4002;
    assign _92 = _722;
    assign _93 = _1343;
    always @(posedge _349) begin
        if (_347)
            _1346 <= _1422;
        else
            _1346 <= _93;
    end
    assign _1343 = { _1342,
                     f_winner };
    assign _3737 = _1343 == _1346;
    assign _3738 = ~ _3737;
    assign _4039 = ~ _1338;
    assign _4040 = _1335 & _4039;
    assign _94 = _4040;
    always @(posedge _349) begin
        if (_347)
            _1338 <= _1206;
        else
            _1338 <= _94;
    end
    assign _1334 = _1333[2:2];
    assign _1335 = _1330 & _1334;
    assign _3736 = _1335 & _1338;
    assign _3739 = _3736 & _3738;
    assign _4042 = _3739 ? _3806 : _2744;
    assign _4044 = _2501 ? _1206 : _4042;
    assign _95 = _4044;
    always @(posedge _349) begin
        if (_347)
            _2744 <= _1206;
        else
            _2744 <= _95;
    end
    assign _96 = _2744;
    assign _3707 = _113 & _3023;
    assign _4049 = _3707 ? _3806 : _4047;
    assign _4051 = _2501 ? _1206 : _4049;
    assign _97 = _4051;
    always @(posedge _349) begin
        if (_347)
            _4047 <= _1206;
        else
            _4047 <= _97;
    end
    assign _98 = _4047;
    assign _4052 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4052;
    assign _99 = f_pkt_drop1;
    assign _4054 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4054;
    assign _100 = f_pkt_drop0;
    assign _4061 = _100 | _99;
    assign _4059 = _290 & _3578;
    assign _3691 = ~ _3690;
    assign _3684 = _3653 & f_eng_push;
    assign _3692 = _3684 & _3691;
    assign _3619 = ~ _3618;
    assign _3615 = _3611 & _3614;
    assign _3620 = _3615 & _3619;
    assign _4056 = _3620 | _3692;
    assign _101 = _4056;
    assign _4057 = f_rx_push & _724;
    assign _4058 = _4057 | _101;
    assign _4060 = _4058 | _4059;
    assign _4062 = _4060 | _4061;
    assign _4064 = _4062 ? _3806 : _2741;
    assign _4066 = _2501 ? _1206 : _4064;
    assign _102 = _4066;
    always @(posedge _349) begin
        if (_347)
            _2741 <= _1206;
        else
            _2741 <= _102;
    end
    assign _103 = _2741;
    assign _7061 = { _103,
                     _98,
                     _96,
                     _92,
                     _91,
                     _85 };
    assign _4068 = _3730 == _2364;
    assign _4069 = _4068 ? _1400 : _2575;
    assign _4070 = _3728 ? _4069 : _2575;
    assign _104 = _4070;
    always @(posedge _349) begin
        if (_347)
            _2575 <= _1422;
        else
            _2575 <= _104;
    end
    assign _7060 = { _2509,
                     _2497 };
    assign _7058 = { _2509,
                     _2492 };
    assign _7056 = { _2509,
                     _1333 };
    assign _105 = f_in_fetch;
    assign _106 = _3578;
    assign _107 = _2773;
    assign _7053 = ~ _107;
    assign _108 = _2820;
    assign _7052 = ~ _108;
    assign _2705 = _463[60:60];
    assign _2706 = f_in_eval & _2705;
    assign _109 = _2706;
    assign _4079 = _463[61:61];
    assign _4080 = f_entry_now & _4079;
    assign _4082 = _4080 ? _3806 : _2779;
    assign _4073 = _1400[2:2];
    assign _4072 = _3730 == _2384;
    assign _4074 = _4072 ? _4073 : _1206;
    assign _4075 = _3728 ? _4074 : _1206;
    assign _110 = _4075;
    always @(posedge _349) begin
        if (_347)
            _4078 <= _1206;
        else
            _4078 <= _110;
    end
    assign _4084 = _4078 ? _1206 : _4082;
    assign _4086 = _2501 ? _1206 : _4084;
    assign _111 = _4086;
    always @(posedge _349) begin
        if (_347)
            _2779 <= _1206;
        else
            _2779 <= _111;
    end
    assign _4106 = _114 + _2379;
    assign _4104 = _114 - _2379;
    assign _4107 = _3025 ? _4106 : _4104;
    assign _3508 = ~ _2773;
    assign _4092 = _1470[2:0];
    assign _4094 = _4092 == _3548;
    assign _4090 = _1384 == _3536;
    assign _4091 = _4088 & _4090;
    assign _4095 = _4091 & _4094;
    assign _4098 = _4095 ? _3806 : _1206;
    assign _112 = _4098;
    always @(posedge _349) begin
        if (_347)
            _3507 <= _1206;
        else
            _3507 <= _112;
    end
    assign _3509 = _3507 & _3508;
    assign _3023 = _114 == _2344;
    assign _3024 = ~ _3023;
    always @(posedge _349) begin
        if (_347)
            _4101 <= _1206;
        else
            _4101 <= f_viol_now;
    end
    assign _113 = _4101;
    assign _3025 = _113 & _3024;
    assign _4102 = _3025 ^ _3509;
    assign _4108 = _4102 ? _4107 : _114;
    always @(posedge _349) begin
        if (_347)
            _4111 <= _2384;
        else
            _4111 <= _4108;
    end
    assign _114 = _4111;
    assign _2773 = _114 == _2384;
    assign _2774 = ~ _2773;
    assign _4115 = _1400[4:0];
    assign _4112 = _1470[3:0];
    assign _4114 = _4112 == _2319;
    assign _4116 = _4114 ? _4115 : _2766;
    assign _4117 = _3817 ? _4116 : _2766;
    assign _115 = _4117;
    always @(posedge _349) begin
        if (_347)
            _2766 <= _2831;
        else
            _2766 <= _115;
    end
    assign _2767 = { gnd,
                     _2766 };
    assign _2768 = _2767 < _291;
    assign _2769 = ~ _2768;
    assign _2763 = _2754[5:5];
    assign _2770 = _2763 & _2769;
    assign _2753 = 6'b000000;
    assign _4122 = _1400[4:0];
    assign _4121 = _1400[7:7];
    assign _4123 = { _4121,
                     _4122 };
    assign _4118 = _1470[3:0];
    assign _4120 = _4118 == _2324;
    assign _4124 = _4120 ? _4123 : _2754;
    assign _4125 = _3817 ? _4124 : _2754;
    assign _116 = _4125;
    always @(posedge _349) begin
        if (_347)
            _2754 <= _2753;
        else
            _2754 <= _116;
    end
    assign _2755 = _2754[4:0];
    assign _2757 = _2755 == _2831;
    assign _2759 = _2757 ? _2837 : _2755;
    assign _2760 = { gnd,
                     _2759 };
    assign _2761 = _147 < _2760;
    assign _2762 = ~ _2761;
    assign _2771 = _2762 | _2770;
    assign _2775 = _2771 | _2774;
    assign _2776 = _2775 | _2710;
    assign _2780 = _2776 | _2779;
    assign _117 = _2780;
    assign _4130 = f_policy == _1472;
    assign _4132 = _4130 ? _3806 : _2710;
    assign _4128 = f_policy == _2509;
    assign _4134 = _4128 ? _3806 : _4132;
    assign _4135 = f_viol_now ? _4134 : _2710;
    assign _4136 = _1330 ? _2710 : _4135;
    assign _4126 = _356 == _1414;
    assign _4137 = _4126 ? _4136 : _2710;
    assign _4139 = _2501 ? _1206 : _4137;
    assign _118 = _4139;
    always @(posedge _349) begin
        if (_347)
            _2710 <= _1206;
        else
            _2710 <= _118;
    end
    assign _119 = _2710;
    assign _6985 = f_entry_now ? _1414 : _356;
    assign _6981 = _4155 ? _1413 : _356;
    assign _6972 = f_policy == _1472;
    assign _6974 = _6972 ? _2509 : _356;
    assign _6971 = f_policy == _1414;
    assign _6976 = _6971 ? _1413 : _6974;
    assign _6970 = f_policy == _2509;
    assign _6978 = _6970 ? _2509 : _6976;
    assign _6979 = f_viol_now ? _6978 : _356;
    assign _1325 = f_chgmask3 & f_multi_eff;
    assign _1327 = _1325 == _1422;
    assign _1318 = _1278 == _1203;
    assign _1313 = 16'b0000000000000000;
    assign _1314 = _1278 == _1313;
    assign _1315 = _1314 & _1295;
    assign _1312 = _1254 == _1274;
    assign _1316 = _1312 | _1315;
    assign _1319 = _1253 ? _1318 : _1316;
    assign _1309 = _809[3:0];
    assign _1311 = _1309 == _2384;
    assign _1320 = _1311 | _1319;
    assign _1307 = _1278 == _1203;
    assign _1303 = _1278 == _1313;
    assign _1304 = _1303 & _1295;
    assign _1301 = _1254 == _1274;
    assign _1305 = _1301 | _1304;
    assign _1308 = _1253 ? _1307 : _1305;
    assign _1299 = _1265 == _1203;
    assign _1294 = { _1221,
                     f_adjage3 };
    assign _1295 = _1251 < _1294;
    assign _1292 = _1265 == _1313;
    assign _1296 = _1292 & _1295;
    assign _1290 = _1254 == _1262;
    assign _1297 = _1290 | _1296;
    assign _1300 = _1253 ? _1299 : _1297;
    assign _1289 = _851[104:103];
    always @* begin
        case (_1289)
        0:
            _1321 <= vdd;
        1:
            _1321 <= _1300;
        2:
            _1321 <= _1308;
        default:
            _1321 <= _1320;
        endcase
    end
    assign _1288 = ~ _782;
    assign _1322 = _1288 | _1321;
    assign _1285 = _851[62:62];
    assign _1283 = _851[61:58];
    always @* begin
        case (_1283)
        0:
            _1284 <= vdd;
        1:
            _1284 <= _712;
        2:
            _1284 <= _716;
        3:
            _1284 <= _720;
        4:
            _1284 <= _722;
        5:
            _1284 <= _724;
        6:
            _1284 <= f_flag6;
        7:
            _1284 <= _745;
        8:
            _1284 <= _750;
        9:
            _1284 <= _753;
        10:
            _1284 <= _756;
        11:
            _1284 <= _759;
        12:
            _1284 <= _764;
        13:
            _1284 <= _767;
        14:
            _1284 <= _770;
        default:
            _1284 <= _773;
        endcase
    end
    assign _1286 = _1284 ^ _1285;
    assign _1278 = _851[57:42];
    assign _1280 = _1278 == _1203;
    assign _1273 = 17'b00000000000000000;
    assign _1269 = _1151[57:42];
    assign _1270 = { gnd,
                     _1269 };
    assign _1271 = _1270 + _1258;
    always @(posedge _349) begin
        if (_347)
            _1274 <= _1273;
        else
            _1274 <= _1271;
    end
    assign _1275 = _1274 < _1254;
    assign _1276 = ~ _1275;
    assign _1265 = _851[41:26];
    assign _1267 = _1265 == _1313;
    assign _1257 = 14'b00000000000000;
    assign _1258 = { _1257,
                     _1190 };
    assign _1255 = _1151[41:26];
    assign _1256 = { gnd,
                     _1255 };
    assign _1259 = _1256 + _1258;
    always @(posedge _349) begin
        if (_347)
            _1262 <= _1273;
        else
            _1262 <= _1259;
    end
    assign _1254 = { gnd,
                     _1251 };
    assign _1263 = _1254 < _1262;
    assign _1264 = ~ _1263;
    assign _1268 = _1264 | _1267;
    assign _1277 = _1268 & _1276;
    assign _1196 = _851[25:24];
    always @* begin
        case (_1196)
        0:
            _1251 <= f_clk0;
        1:
            _1251 <= _410;
        2:
            _1251 <= _413;
        default:
            _1251 <= _413;
        endcase
    end
    assign _1253 = _1251 == _1203;
    assign _1281 = _1253 ? _1280 : _1277;
    assign _1245 = f_changed_all & f_chgmask3;
    assign _1247 = _1245 == _1422;
    assign _1248 = ~ _1247;
    assign _1244 = f_chgmask3 == _1422;
    assign _1249 = _1244 | _1248;
    assign _1238 = _851[7:0];
    assign _1236 = _851[15:8];
    assign _1237 = _379 ^ _1236;
    assign _1239 = _1237 & _1238;
    assign _1241 = _1239 == _1422;
    assign _1242 = f_valid3 & _1241;
    assign _1250 = _1242 & _1249;
    assign _1282 = _1250 & _1281;
    assign _1287 = _1282 & _1286;
    assign _1323 = _1287 & _1322;
    assign _1324 = f_in_eval & _1323;
    assign _1328 = _1324 & _1327;
    assign f_fire3 = _1328 & _866;
    assign _831 = f_chgmask0 & f_multi_eff;
    assign _833 = _831 == _1422;
    assign _819 = _702 == _1203;
    assign _815 = _702 == _1313;
    assign _816 = _815 & _793;
    assign _813 = _418 == _698;
    assign _817 = _813 | _816;
    assign _820 = _416 ? _819 : _817;
    assign _810 = _809[3:0];
    assign _812 = _810 == _2384;
    assign _821 = _812 | _820;
    assign _805 = _702 == _1203;
    assign _801 = _702 == _1313;
    assign _802 = _801 & _793;
    assign _799 = _418 == _698;
    assign _803 = _799 | _802;
    assign _806 = _416 ? _805 : _803;
    assign _797 = _689 == _1203;
    assign _792 = { _1221,
                    f_adjage0 };
    assign _793 = _414 < _792;
    assign _787 = _689 == _1313;
    assign _794 = _787 & _793;
    assign _785 = _418 == _686;
    assign _795 = _785 | _794;
    assign _798 = _416 ? _797 : _795;
    assign _784 = _372[104:103];
    always @* begin
        case (_784)
        0:
            _822 <= vdd;
        1:
            _822 <= _798;
        2:
            _822 <= _806;
        default:
            _822 <= _821;
        endcase
    end
    assign _783 = ~ _782;
    assign _823 = _783 | _822;
    assign _775 = _372[62:62];
    assign _707 = _372[61:58];
    always @* begin
        case (_707)
        0:
            _774 <= vdd;
        1:
            _774 <= _712;
        2:
            _774 <= _716;
        3:
            _774 <= _720;
        4:
            _774 <= _722;
        5:
            _774 <= _724;
        6:
            _774 <= f_flag6;
        7:
            _774 <= _745;
        8:
            _774 <= _750;
        9:
            _774 <= _753;
        10:
            _774 <= _756;
        11:
            _774 <= _759;
        12:
            _774 <= _764;
        13:
            _774 <= _767;
        14:
            _774 <= _770;
        default:
            _774 <= _773;
        endcase
    end
    assign _776 = _774 ^ _775;
    assign _702 = _372[57:42];
    assign _704 = _702 == _1203;
    assign _693 = _441[57:42];
    assign _694 = { gnd,
                    _693 };
    assign _695 = _694 + _682;
    always @(posedge _349) begin
        if (_347)
            _698 <= _1273;
        else
            _698 <= _695;
    end
    assign _699 = _698 < _418;
    assign _700 = ~ _699;
    assign _689 = _372[41:26];
    assign _691 = _689 == _1313;
    assign _682 = { _1257,
                    _681 };
    assign _442 = _441[41:26];
    assign _443 = { gnd,
                    _442 };
    assign _683 = _443 + _682;
    always @(posedge _349) begin
        if (_347)
            _686 <= _1273;
        else
            _686 <= _683;
    end
    assign _418 = { gnd,
                    _414 };
    assign _687 = _418 < _686;
    assign _688 = ~ _687;
    assign _692 = _688 | _691;
    assign _701 = _692 & _700;
    assign _404 = _372[25:24];
    always @* begin
        case (_404)
        0:
            _414 <= f_clk0;
        1:
            _414 <= _410;
        2:
            _414 <= _413;
        default:
            _414 <= _413;
        endcase
    end
    assign _416 = _414 == _1203;
    assign _705 = _416 ? _704 : _701;
    assign _398 = f_changed_all & f_chgmask0;
    assign _400 = _398 == _1422;
    assign _401 = ~ _400;
    assign _389 = f_chgmask0 == _1422;
    assign _402 = _389 | _401;
    assign _382 = _372[7:0];
    assign _380 = _372[15:8];
    assign _381 = _379 ^ _380;
    assign _383 = _381 & _382;
    assign _385 = _383 == _1422;
    assign _6710 = f_beat + _3524;
    assign _4156 = _4155 ? _4153 : _1342;
    assign _4143 = _2501 ? _2497 : _4142;
    assign _120 = _4143;
    always @(posedge _349) begin
        if (_347)
            _4142 <= _2753;
        else
            _4142 <= _120;
    end
    assign _4146 = f_policy == _1414;
    assign _4147 = _4146 ? _4142 : _1342;
    assign _4148 = f_viol_now ? _4147 : _1342;
    assign _4157 = _1330 ? _4156 : _4148;
    assign _4144 = _356 == _1414;
    assign _4158 = _4144 ? _4157 : _1342;
    assign _4159 = _2501 ? _2492 : _4158;
    assign _121 = _4159;
    always @(posedge _349) begin
        if (_347)
            _1342 <= _2753;
        else
            _1342 <= _121;
    end
    assign _4152 = _851[110:105];
    assign _4151 = _845[110:105];
    assign _4150 = _839[110:105];
    assign _4149 = _372[110:105];
    always @* begin
        case (f_winner)
        0:
            _4153 <= _4149;
        1:
            _4153 <= _4150;
        2:
            _4153 <= _4151;
        default:
            _4153 <= _4152;
        endcase
    end
    assign _4154 = _4153 == _1342;
    assign _4155 = ~ _4154;
    assign _6706 = _4155 ? _1214 : f_beat;
    assign _6701 = f_policy == _1414;
    assign _6703 = _6701 ? _1214 : f_beat;
    assign _2728 = f_changed_all & f_watch;
    assign _2730 = _2728 == _1422;
    assign _2731 = ~ _2730;
    assign _2726 = ~ _1330;
    assign _2727 = f_in_eval & _2726;
    assign f_unexp_now = _2727 & _2731;
    assign _4163 = ~ f_amb_now;
    assign _4164 = _2725 & _4163;
    assign _4166 = _4164 ? _3806 : _4162;
    assign _4167 = _1330 ? _4162 : _4166;
    assign _4162 = f_act_en ? _1206 : _2723;
    assign _4160 = _356 == _1414;
    assign _4168 = _4160 ? _4167 : _4162;
    assign _122 = _4168;
    always @(posedge _349) begin
        if (_347)
            _2723 <= _1206;
        else
            _2723 <= _122;
    end
    assign _2724 = ~ _2723;
    assign _6695 = { _1221,
                     _6600 };
    assign _6691 = 16'b0000000000000001;
    assign _6692 = f_clk0 + _6691;
    assign _6688 = f_clk0 == _1203;
    assign _6689 = ~ _6688;
    assign _6690 = f_tick & _6689;
    assign _6693 = _6690 ? _6692 : f_clk0;
    assign _6586 = _463[26:24];
    assign _6584 = _851[93:91];
    assign _6583 = _845[93:91];
    assign _6582 = _839[93:91];
    assign _6581 = _372[93:91];
    assign _1139 = f_chgmask2 & f_multi_eff;
    assign _1141 = _1139 == _1422;
    assign _1132 = _1089 == _1203;
    assign _1128 = _1089 == _1313;
    assign _1129 = _1128 & _1109;
    assign _1126 = _1025 == _1085;
    assign _1130 = _1126 | _1129;
    assign _1133 = _1024 ? _1132 : _1130;
    assign _1123 = _809[3:0];
    assign _1125 = _1123 == _2384;
    assign _1134 = _1125 | _1133;
    assign _1121 = _1089 == _1203;
    assign _1117 = _1089 == _1313;
    assign _1118 = _1117 & _1109;
    assign _1115 = _1025 == _1085;
    assign _1119 = _1115 | _1118;
    assign _1122 = _1024 ? _1121 : _1119;
    assign _1113 = _1076 == _1203;
    assign _1108 = { _1221,
                     f_adjage2 };
    assign _1109 = _1022 < _1108;
    assign _1103 = _1076 == _1313;
    assign _1110 = _1103 & _1109;
    assign _1101 = _1025 == _1073;
    assign _1111 = _1101 | _1110;
    assign _1114 = _1024 ? _1113 : _1111;
    assign _1100 = _845[104:103];
    always @* begin
        case (_1100)
        0:
            _1135 <= vdd;
        1:
            _1135 <= _1114;
        2:
            _1135 <= _1122;
        default:
            _1135 <= _1134;
        endcase
    end
    assign _1099 = ~ _782;
    assign _1136 = _1099 | _1135;
    assign _1096 = _845[62:62];
    assign _1094 = _845[61:58];
    always @* begin
        case (_1094)
        0:
            _1095 <= vdd;
        1:
            _1095 <= _712;
        2:
            _1095 <= _716;
        3:
            _1095 <= _720;
        4:
            _1095 <= _722;
        5:
            _1095 <= _724;
        6:
            _1095 <= f_flag6;
        7:
            _1095 <= _745;
        8:
            _1095 <= _750;
        9:
            _1095 <= _753;
        10:
            _1095 <= _756;
        11:
            _1095 <= _759;
        12:
            _1095 <= _764;
        13:
            _1095 <= _767;
        14:
            _1095 <= _770;
        default:
            _1095 <= _773;
        endcase
    end
    assign _1097 = _1095 ^ _1096;
    assign _1089 = _845[57:42];
    assign _1091 = _1089 == _1203;
    assign _1080 = _1026[57:42];
    assign _1081 = { gnd,
                     _1080 };
    assign _1082 = _1081 + _1069;
    always @(posedge _349) begin
        if (_347)
            _1085 <= _1273;
        else
            _1085 <= _1082;
    end
    assign _1086 = _1085 < _1025;
    assign _1087 = ~ _1086;
    assign _1076 = _845[41:26];
    assign _1078 = _1076 == _1313;
    assign _1069 = { _1257,
                     _1068 };
    assign _1027 = _1026[41:26];
    assign _1028 = { gnd,
                     _1027 };
    assign _1070 = _1028 + _1069;
    always @(posedge _349) begin
        if (_347)
            _1073 <= _1273;
        else
            _1073 <= _1070;
    end
    assign _1025 = { gnd,
                     _1022 };
    assign _1074 = _1025 < _1073;
    assign _1075 = ~ _1074;
    assign _1079 = _1075 | _1078;
    assign _1088 = _1079 & _1087;
    assign _1021 = _845[25:24];
    always @* begin
        case (_1021)
        0:
            _1022 <= f_clk0;
        1:
            _1022 <= _410;
        2:
            _1022 <= _413;
        default:
            _1022 <= _413;
        endcase
    end
    assign _1024 = _1022 == _1203;
    assign _1092 = _1024 ? _1091 : _1088;
    assign _1015 = f_changed_all & f_chgmask2;
    assign _1017 = _1015 == _1422;
    assign _1018 = ~ _1017;
    assign _1014 = f_chgmask2 == _1422;
    assign _1019 = _1014 | _1018;
    assign _1008 = _845[7:0];
    assign _1006 = _845[15:8];
    assign _1007 = _379 ^ _1006;
    assign _1009 = _1007 & _1008;
    assign _1011 = _1009 == _1422;
    assign _1012 = f_valid2 & _1011;
    assign _1020 = _1012 & _1019;
    assign _1093 = _1020 & _1092;
    assign _1098 = _1093 & _1097;
    assign _1137 = _1098 & _1136;
    assign _1138 = f_in_eval & _1137;
    assign _1142 = _1138 & _1141;
    assign f_fire2 = _1142 & _866;
    assign _1146 = f_fire2 ? _1414 : _1472;
    assign f_policy = _463[59:58];
    assign _865 = f_policy == _1413;
    assign f_chgmask3 = _851[23:16];
    assign f_valid3 = _851[111:111];
    assign _855 = f_valid3 ? f_chgmask3 : _1422;
    assign f_chgmask2 = _845[23:16];
    assign f_valid2 = _845[111:111];
    assign _849 = f_valid2 ? f_chgmask2 : _1422;
    assign _843 = f_valid1 ? f_chgmask1 : _1422;
    assign f_chgmask0 = _372[23:16];
    assign _837 = f_valid0 ? f_chgmask0 : _1422;
    assign f_watch = _463[57:50];
    assign _838 = f_watch | _837;
    assign _844 = _838 | _843;
    assign _850 = _844 | _849;
    assign f_relevant = _850 | _855;
    assign _857 = f_multi_eff & f_relevant;
    assign _859 = _857 == _1422;
    assign _860 = ~ _859;
    assign f_amb_now = f_in_eval & _860;
    assign _862 = ~ f_amb_now;
    assign _866 = _862 | _865;
    assign _829 = f_changed & f_chg_now;
    assign _4173 = f_changed & f_chg_now;
    assign _4174 = _828 | _4173;
    assign _4170 = _356 == _1414;
    assign _4172 = _4170 ? _1422 : _828;
    assign _4169 = _356 == _1413;
    assign _4175 = _4169 ? _4174 : _4172;
    assign _4177 = _2501 ? _1422 : _4175;
    assign _123 = _4177;
    always @(posedge _349) begin
        if (_347)
            _828 <= _1422;
        else
            _828 <= _123;
    end
    assign f_multi_eff = _828 | _829;
    assign _1001 = f_chgmask1 & f_multi_eff;
    assign _1003 = _1001 == _1422;
    assign _994 = _951 == _1203;
    assign _990 = _951 == _1313;
    assign _991 = _990 & _971;
    assign _988 = _887 == _947;
    assign _992 = _988 | _991;
    assign _995 = _886 ? _994 : _992;
    assign _808 = 16'b1010110011100001;
    assign _4182 = _809[10:10];
    assign _4181 = _809[12:12];
    assign _4183 = _4181 ^ _4182;
    assign _4180 = _809[13:13];
    assign _4184 = _4180 ^ _4183;
    assign _4179 = _809[15:15];
    assign _4185 = _4179 ^ _4184;
    assign _4178 = _809[14:0];
    assign _4186 = { _4178,
                     _4185 };
    assign _124 = _4186;
    always @(posedge _349) begin
        if (_347)
            _809 <= _808;
        else
            _809 <= _124;
    end
    assign _985 = _809[3:0];
    assign _987 = _985 == _2384;
    assign _996 = _987 | _995;
    assign _983 = _951 == _1203;
    assign _979 = _951 == _1313;
    assign _980 = _979 & _971;
    assign _977 = _887 == _947;
    assign _981 = _977 | _980;
    assign _984 = _886 ? _983 : _981;
    assign _975 = _938 == _1203;
    assign _970 = { _1221,
                    f_adjage1 };
    assign _971 = _884 < _970;
    assign _965 = _938 == _1313;
    assign _972 = _965 & _971;
    assign _963 = _887 == _935;
    assign _973 = _963 | _972;
    assign _976 = _886 ? _975 : _973;
    assign _962 = _839[104:103];
    always @* begin
        case (_962)
        0:
            _997 <= vdd;
        1:
            _997 <= _976;
        2:
            _997 <= _984;
        default:
            _997 <= _996;
        endcase
    end
    assign _4187 = _1333[1:0];
    assign _4188 = _2501 ? _4187 : _780;
    assign _125 = _4188;
    always @(posedge _349) begin
        if (_347)
            _780 <= _2509;
        else
            _780 <= _125;
    end
    assign _782 = _780 == _1414;
    assign _961 = ~ _782;
    assign _998 = _961 | _997;
    assign _958 = _839[62:62];
    assign _4192 = _3903 ? _3806 : _4190;
    assign _4190 = _3887 ? _3806 : _773;
    assign _4193 = _1729 ? _4192 : _4190;
    assign _4195 = _3873 ? _1206 : _4193;
    assign _4197 = _3625 ? _1206 : _4195;
    assign _126 = _4197;
    always @(posedge _349) begin
        if (_347)
            _773 <= _1206;
        else
            _773 <= _126;
    end
    assign _4212 = _4204 ^ _4211;
    assign _4220 = _4212 & _4219;
    assign _4222 = _4220 == _1313;
    assign _4199 = ~ _4198;
    assign _4223 = _4199 & _4222;
    assign _4225 = _4223 ? _3806 : _770;
    assign _4226 = _1743 ? _4225 : _770;
    assign _4227 = _3903 ? _770 : _4226;
    assign _4228 = _1729 ? _4227 : _770;
    assign _4230 = _3873 ? _1206 : _4228;
    assign _4232 = _3625 ? _1206 : _4230;
    assign _127 = _4232;
    always @(posedge _349) begin
        if (_347)
            _770 <= _1206;
        else
            _770 <= _127;
    end
    assign _4240 = _285[1:1];
    assign _4241 = ~ _4240;
    assign _4236 = _1470[4:0];
    assign _4238 = _4236 == _2939;
    assign _4233 = _1470[5:5];
    assign _4235 = _4233 == _3806;
    assign _4239 = _4235 & _4238;
    assign _4242 = _4239 & _4241;
    assign _4243 = _4242 ? _1400 : _4218;
    assign _4244 = _4013 ? _4243 : _4218;
    assign _128 = _4244;
    always @(posedge _349) begin
        if (_347)
            _4218 <= _1422;
        else
            _4218 <= _128;
    end
    assign _4252 = _285[1:1];
    assign _4253 = ~ _4252;
    assign _4248 = _1470[4:0];
    assign _4250 = _4248 == _2945;
    assign _4245 = _1470[5:5];
    assign _4247 = _4245 == _3806;
    assign _4251 = _4247 & _4250;
    assign _4254 = _4251 & _4253;
    assign _4255 = _4254 ? _1400 : _4215;
    assign _4256 = _4013 ? _4255 : _4215;
    assign _129 = _4256;
    always @(posedge _349) begin
        if (_347)
            _4215 <= _1422;
        else
            _4215 <= _129;
    end
    assign _4219 = { _4215,
                     _4218 };
    assign _4264 = _285[1:1];
    assign _4265 = ~ _4264;
    assign _4260 = _1470[4:0];
    assign _4262 = _4260 == _2927;
    assign _4257 = _1470[5:5];
    assign _4259 = _4257 == _3806;
    assign _4263 = _4259 & _4262;
    assign _4266 = _4263 & _4265;
    assign _4267 = _4266 ? _1400 : _4210;
    assign _4268 = _4013 ? _4267 : _4210;
    assign _130 = _4268;
    always @(posedge _349) begin
        if (_347)
            _4210 <= _1422;
        else
            _4210 <= _130;
    end
    assign _4276 = _285[1:1];
    assign _4277 = ~ _4276;
    assign _4272 = _1470[4:0];
    assign _4274 = _4272 == _2933;
    assign _4269 = _1470[5:5];
    assign _4271 = _4269 == _3806;
    assign _4275 = _4271 & _4274;
    assign _4278 = _4275 & _4277;
    assign _4279 = _4278 ? _1400 : _4207;
    assign _4280 = _4013 ? _4279 : _4207;
    assign _131 = _4280;
    always @(posedge _349) begin
        if (_347)
            _4207 <= _1422;
        else
            _4207 <= _131;
    end
    assign _4211 = { _4207,
                     _4210 };
    assign _4319 = g_crc_0[31:16];
    assign _4320 = _4319 ^ _4211;
    assign _4321 = _4320 & _4219;
    assign _4323 = _4321 == _1313;
    assign _4294 = _1916 == _4293;
    assign _4295 = ~ _4294;
    assign _4297 = _4287 ? _4296 : g_crc_bad;
    assign _4298 = _1743 ? _4297 : g_crc_bad;
    assign _4299 = _3903 ? g_crc_bad : _4298;
    assign _4300 = _1729 ? _4299 : g_crc_bad;
    assign _4302 = _3873 ? _1206 : _4300;
    assign _132 = _4302;
    always @(posedge _349) begin
        if (_347)
            g_crc_bad <= _1206;
        else
            g_crc_bad <= _132;
    end
    assign _4296 = g_crc_bad | _4295;
    assign _4313 = ~ _4296;
    assign _4311 = 6'b000001;
    assign _4312 = g_left_0 == _4311;
    assign _4314 = _4312 ? _4313 : _767;
    assign _4315 = _4287 ? _4314 : _767;
    assign _4316 = _1743 ? _4315 : _767;
    assign _4317 = _3903 ? _767 : _4316;
    assign _4318 = _1729 ? _4317 : _767;
    assign _4306 = ~ _3625;
    assign _4304 = ~ _3873;
    assign _4303 = _1784 & _4198;
    assign _4305 = _4303 & _4304;
    assign _4307 = _4305 & _4306;
    assign _133 = _4307;
    always @(posedge _349) begin
        if (_347)
            g_resid_chk <= _1206;
        else
            g_resid_chk <= _133;
    end
    assign _4324 = g_resid_chk ? _4323 : _4318;
    assign _4326 = _3873 ? _1206 : _4324;
    assign _4328 = _3625 ? _1206 : _4326;
    assign _134 = _4328;
    always @(posedge _349) begin
        if (_347)
            _767 <= _1206;
        else
            _767 <= _134;
    end
    assign _4332 = _3864 ? _3806 : _4330;
    assign _4330 = _3848 ? _3806 : _759;
    assign _4333 = _2122 ? _4332 : _4330;
    assign _4335 = _3834 ? _1206 : _4333;
    assign _4337 = _3583 ? _1206 : _4335;
    assign _135 = _4337;
    always @(posedge _349) begin
        if (_347)
            _759 <= _1206;
        else
            _759 <= _135;
    end
    assign _4352 = _4344 ^ _4351;
    assign _4360 = _4352 & _4359;
    assign _4362 = _4360 == _1313;
    assign _4339 = ~ _4338;
    assign _4363 = _4339 & _4362;
    assign _4365 = _4363 ? _3806 : _756;
    assign _4366 = _2136 ? _4365 : _756;
    assign _4367 = _3864 ? _756 : _4366;
    assign _4368 = _2122 ? _4367 : _756;
    assign _4370 = _3834 ? _1206 : _4368;
    assign _4372 = _3583 ? _1206 : _4370;
    assign _136 = _4372;
    always @(posedge _349) begin
        if (_347)
            _756 <= _1206;
        else
            _756 <= _136;
    end
    assign _4380 = _285[0:0];
    assign _4381 = ~ _4380;
    assign _4376 = _1470[4:0];
    assign _4378 = _4376 == _2939;
    assign _4373 = _1470[5:5];
    assign _4375 = _4373 == _1206;
    assign _4379 = _4375 & _4378;
    assign _4382 = _4379 & _4381;
    assign _4383 = _4382 ? _1400 : _4358;
    assign _4384 = _4013 ? _4383 : _4358;
    assign _137 = _4384;
    always @(posedge _349) begin
        if (_347)
            _4358 <= _1422;
        else
            _4358 <= _137;
    end
    assign _4392 = _285[0:0];
    assign _4393 = ~ _4392;
    assign _4388 = _1470[4:0];
    assign _4390 = _4388 == _2945;
    assign _4385 = _1470[5:5];
    assign _4387 = _4385 == _1206;
    assign _4391 = _4387 & _4390;
    assign _4394 = _4391 & _4393;
    assign _4395 = _4394 ? _1400 : _4355;
    assign _4396 = _4013 ? _4395 : _4355;
    assign _138 = _4396;
    always @(posedge _349) begin
        if (_347)
            _4355 <= _1422;
        else
            _4355 <= _138;
    end
    assign _4359 = { _4355,
                     _4358 };
    assign _4404 = _285[0:0];
    assign _4405 = ~ _4404;
    assign _4400 = _1470[4:0];
    assign _4402 = _4400 == _2927;
    assign _4397 = _1470[5:5];
    assign _4399 = _4397 == _1206;
    assign _4403 = _4399 & _4402;
    assign _4406 = _4403 & _4405;
    assign _4407 = _4406 ? _1400 : _4350;
    assign _4408 = _4013 ? _4407 : _4350;
    assign _139 = _4408;
    always @(posedge _349) begin
        if (_347)
            _4350 <= _1422;
        else
            _4350 <= _139;
    end
    assign _4416 = _285[0:0];
    assign _4417 = ~ _4416;
    assign _4412 = _1470[4:0];
    assign _4414 = _4412 == _2933;
    assign _4409 = _1470[5:5];
    assign _4411 = _4409 == _1206;
    assign _4415 = _4411 & _4414;
    assign _4418 = _4415 & _4417;
    assign _4419 = _4418 ? _1400 : _4347;
    assign _4420 = _4013 ? _4419 : _4347;
    assign _140 = _4420;
    always @(posedge _349) begin
        if (_347)
            _4347 <= _1422;
        else
            _4347 <= _140;
    end
    assign _4351 = { _4347,
                     _4350 };
    assign _4459 = g_crc[31:16];
    assign _4460 = _4459 ^ _4351;
    assign _4461 = _4460 & _4359;
    assign _4463 = _4461 == _1313;
    assign _4434 = _2290 == _4433;
    assign _4435 = ~ _4434;
    assign _4437 = _4427 ? _4436 : g_crc_bad_0;
    assign _4438 = _2136 ? _4437 : g_crc_bad_0;
    assign _4439 = _3864 ? g_crc_bad_0 : _4438;
    assign _4440 = _2122 ? _4439 : g_crc_bad_0;
    assign _4442 = _3834 ? _1206 : _4440;
    assign _141 = _4442;
    always @(posedge _349) begin
        if (_347)
            g_crc_bad_0 <= _1206;
        else
            g_crc_bad_0 <= _141;
    end
    assign _4436 = g_crc_bad_0 | _4435;
    assign _4453 = ~ _4436;
    assign _4452 = g_left == _4311;
    assign _4454 = _4452 ? _4453 : _753;
    assign _4455 = _4427 ? _4454 : _753;
    assign _4456 = _2136 ? _4455 : _753;
    assign _4457 = _3864 ? _753 : _4456;
    assign _4458 = _2122 ? _4457 : _753;
    assign _4446 = ~ _3583;
    assign _4444 = ~ _3834;
    assign _4443 = _2177 & _4338;
    assign _4445 = _4443 & _4444;
    assign _4447 = _4445 & _4446;
    assign _142 = _4447;
    always @(posedge _349) begin
        if (_347)
            g_resid_chk_0 <= _1206;
        else
            g_resid_chk_0 <= _142;
    end
    assign _4464 = g_resid_chk_0 ? _4463 : _4458;
    assign _4466 = _3834 ? _1206 : _4464;
    assign _4468 = _3583 ? _1206 : _4466;
    assign _143 = _4468;
    always @(posedge _349) begin
        if (_347)
            _753 <= _1206;
        else
            _753 <= _143;
    end
    assign _4470 = _3730 == _2359;
    assign _4471 = _4470 ? _1400 : _743;
    assign _4472 = _3728 ? _4471 : _743;
    assign _144 = _4472;
    always @(posedge _349) begin
        if (_347)
            _743 <= _1422;
        else
            _743 <= _144;
    end
    assign _744 = _743[6:0];
    assign _740 = f_rx_sr[7:1];
    assign _745 = _740 == _744;
    assign _738 = f_rx_sr[7:7];
    assign _736 = f_rx_sr[6:6];
    assign _734 = f_rx_sr[5:5];
    assign _732 = f_rx_sr[4:4];
    assign _730 = f_rx_sr[3:3];
    assign _728 = f_rx_sr[2:2];
    assign _726 = f_rx_sr[1:1];
    assign _725 = f_rx_sr[0:0];
    assign _727 = _725 ^ _726;
    assign _729 = _727 ^ _728;
    assign _731 = _729 ^ _730;
    assign _733 = _731 ^ _732;
    assign _735 = _733 ^ _734;
    assign _737 = _735 ^ _736;
    assign f_flag6 = _737 ^ _738;
    assign _723 = 6'b100000;
    assign _4491 = _147 + _4311;
    assign _4489 = _147 - _4311;
    assign _4492 = _2809 ? _4491 : _4489;
    assign _2820 = _147 == _2753;
    assign _2821 = ~ _2820;
    assign _4474 = _1384 == _3548;
    assign _4087 = _1371 & _1376;
    assign _4088 = _4087 & _1381;
    assign _4475 = _4088 & _4474;
    assign _4478 = _4475 ? _3806 : _1206;
    assign _145 = _4478;
    always @(posedge _349) begin
        if (_347)
            _2818 <= _1206;
        else
            _2818 <= _145;
    end
    assign _2822 = _2818 & _2821;
    assign _2808 = ~ _724;
    assign _4485 = ~ _4484;
    assign _4481 = _3653 | f_eng_push;
    assign _4479 = _3611 | _3614;
    assign _4480 = _3575 | _4479;
    assign _4482 = _4480 | _4481;
    assign _4486 = _4482 & _4485;
    assign f_rx_push = _4486;
    assign _2809 = f_rx_push & _2808;
    assign _4487 = _2809 ^ _2822;
    assign _4493 = _4487 ? _4492 : _147;
    always @(posedge _349) begin
        if (_347)
            _4496 <= _2753;
        else
            _4496 <= _4493;
    end
    assign _147 = _4496;
    assign _724 = _147 == _723;
    assign _720 = f_rx_sr[0:0];
    assign _6564 = _715[7:1];
    assign _6565 = { vdd,
                     _6564 };
    assign _6562 = _6554[7:7];
    assign _6561 = _6554[6:6];
    assign _6560 = _6554[5:5];
    assign _6559 = _6554[4:4];
    assign _6558 = _6554[3:3];
    assign _6557 = _6554[2:2];
    assign _6556 = _6554[1:1];
    assign _6555 = _6554[0:0];
    assign _6563 = { _6555,
                     _6556,
                     _6557,
                     _6558,
                     _6559,
                     _6560,
                     _6561,
                     _6562 };
    assign _6547 = _291 + _4311;
    assign _6545 = _291 - _4311;
    assign _6548 = _4521 ? _6547 : _6545;
    assign _3578 = _291 == _723;
    assign _4520 = ~ _3578;
    assign _4517 = ~ _3576;
    assign _4502 = _4499 ? _3806 : _1206;
    assign _148 = _4502;
    always @(posedge _349) begin
        if (_347)
            _3977 <= _1206;
        else
            _3977 <= _148;
    end
    assign _4518 = _3977 & _4517;
    assign _3573 = _2184 & _1928;
    assign _3574 = ~ _3573;
    assign _2221 = ~ _2177;
    assign _2215 = g_bitpos + _3524;
    assign _2210 = ~ _2135;
    assign g_tx_bit = _2200 & _2208;
    assign _2211 = g_tx_bit & _2210;
    assign _2212 = _2211 & g_data_left;
    assign _2213 = _2171 | _2212;
    assign _2216 = _2213 ? _2215 : g_bitpos;
    assign _2218 = _2216 == _1214;
    assign _2219 = ~ _2218;
    assign _2180 = _2179 & _1928;
    assign _2220 = _2180 & _2219;
    assign _2222 = _2220 & _2221;
    always @(posedge _349) begin
        if (_347)
            _2225 <= _1206;
        else
            _2225 <= _2222;
    end
    assign _2176 = g_bitpos == _3560;
    assign _2163 = g_cnt[5:0];
    assign _2168 = _2163 < _2167;
    assign _2169 = ~ _2168;
    assign _2159 = g_cnt[15:6];
    assign _2161 = _2159 == _1218;
    assign _2162 = ~ _2161;
    assign _2170 = _2162 | _2169;
    assign _6529 = ~ _1930;
    assign _6530 = _1928 & _6529;
    assign _6531 = _6530 | _2186;
    assign _6534 = _6531 ? _1413 : _1414;
    assign _6522 = ~ _2208;
    assign _6523 = _2200 & _6522;
    assign _6524 = _750 | _6523;
    assign _6525 = _6524 | _6514;
    assign _6527 = _6525 ? _1414 : _6521;
    assign _6508 = g_run + _3524;
    assign _6505 = g_run + _3524;
    assign _6501 = vdd == g_last;
    assign _6499 = g_run == _1214;
    assign _6500 = ~ _6499;
    assign _6502 = _6500 & _6501;
    assign _6506 = _6502 ? _6505 : _3524;
    assign _6497 = _2126 == _1414;
    assign _6509 = _6497 ? _6508 : _6506;
    assign _6510 = _6509 == _2133;
    assign _6491 = g_run + _3524;
    assign _6487 = gnd == g_last;
    assign _6485 = g_run == _1214;
    assign _6486 = ~ _6485;
    assign _6488 = _6486 & _6487;
    assign _6492 = _6488 ? _6491 : _3524;
    assign _6483 = _2126 == _1414;
    assign _6494 = _6483 ? _1214 : _6492;
    assign _6495 = _6494 == _2133;
    assign _6511 = _2290 ? _6510 : _6495;
    assign _6512 = _2129 & _6511;
    assign _6513 = ~ _6512;
    assign _6479 = g_left == _4311;
    assign _6477 = g_left == _2753;
    assign _6480 = _4427 ? _6479 : _6477;
    assign _6472 = g_cnt + _6691;
    assign _6473 = _6472 == _2156;
    assign _6470 = g_cnt == _2156;
    assign _6474 = _2158 ? _6473 : _6470;
    assign _6468 = ~ _3864;
    assign _6469 = _2122 & _6468;
    assign _6475 = _6469 & _6474;
    assign _6481 = _6475 & _6480;
    assign _6514 = _6481 & _6513;
    assign _6516 = _6514 ? _1472 : _6467;
    assign _6518 = _3864 ? _2509 : _6516;
    assign _6464 = _2208 ? _6462 : _1472;
    assign _6458 = _1955 & _1953;
    assign _6460 = _6458 ? _1414 : g_mode_0;
    assign _6462 = _2188 ? _1414 : _6460;
    assign _6465 = _2200 ? _6464 : _6462;
    assign _4741 = _2208 ? _4740 : _4505;
    assign _4742 = _2200 ? _4741 : _4505;
    assign _149 = _4742;
    always @(posedge _349) begin
        if (_347)
            _4505 <= _1206;
        else
            _4505 <= _149;
    end
    assign _4754 = ~ _4740;
    assign _4752 = ~ f_lane0_out;
    assign _4753 = _4740 ? f_lane0_out : _4752;
    always @* begin
        case (_1956)
        0:
            _4755 <= _4740;
        1:
            _4755 <= _4753;
        2:
            _4755 <= _4754;
        default:
            _4755 <= _4740;
        endcase
    end
    assign _4756 = _2208 ? _4755 : _3806;
    assign _4757 = _2200 ? _4756 : f_lane0_out;
    assign _4749 = ~ _2199;
    assign _4746 = _1956 == _1414;
    assign _4743 = ~ _1928;
    assign _4744 = _1924 & _4743;
    assign _4747 = _4744 & _4746;
    assign _4748 = _4747 & _2121;
    assign _4750 = _4748 & _4749;
    assign _4758 = _4750 ? _4505 : _4757;
    assign _4760 = _3848 ? _3806 : _4758;
    assign _4762 = _2179 ? _3806 : _4760;
    assign _4764 = _3834 ? _3806 : _4762;
    assign _4766 = _3583 ? _3806 : _4764;
    assign _150 = _4766;
    always @(posedge _349) begin
        if (_347)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _150;
    end
    assign _3846 = _1946 == f_lane0_out;
    assign _3847 = ~ _3846;
    assign _2097 = _2091 == _1313;
    assign _2094 = _2012 == _2091;
    assign _2085 = _1973[15:2];
    assign _2086 = { _2509,
                     _2085 };
    assign _2082 = _1973[15:1];
    assign _2083 = { _1206,
                     _2082 };
    assign _2087 = _2083 + _2086;
    assign _2079 = _1973[15:1];
    assign _2080 = { _1206,
                     _2079 };
    assign _2077 = _1928 & _1958;
    assign _2088 = _2077 ? _2087 : _2080;
    always @(posedge _349) begin
        if (_347)
            _2091 <= _1313;
        else
            _2091 <= _2088;
    end
    assign _2092 = g_ph == _2091;
    assign _2076 = ~ _2075;
    assign _2093 = _2076 & _2092;
    assign _2095 = _2069 ? _2094 : _2093;
    assign _2098 = _1961 ? _2097 : _2095;
    assign _2121 = _1930 ? _2120 : _2098;
    assign _3842 = _1956 == _1414;
    assign _3843 = ~ _3842;
    assign _3839 = ~ _1930;
    assign _3837 = _1927[6:6];
    assign _6432 = ~ _1534;
    assign _6433 = _1532 & _6432;
    assign _6434 = _6433 | _1793;
    assign _6437 = _6434 ? _1413 : _1414;
    assign _6425 = ~ _1815;
    assign _6426 = _1807 & _6425;
    assign _6427 = _764 | _6426;
    assign _6428 = _6427 | _6417;
    assign _6430 = _6428 ? _1414 : _6424;
    assign _6411 = g_run_0 + _3524;
    assign _6408 = g_run_0 + _3524;
    assign _6404 = vdd == g_last_0;
    assign _6402 = g_run_0 == _1214;
    assign _6403 = ~ _6402;
    assign _6405 = _6403 & _6404;
    assign _6409 = _6405 ? _6408 : _3524;
    assign _6400 = _1733 == _1414;
    assign _6412 = _6400 ? _6411 : _6409;
    assign _6413 = _6412 == _1740;
    assign _6394 = g_run_0 + _3524;
    assign _6390 = gnd == g_last_0;
    assign _6388 = g_run_0 == _1214;
    assign _6389 = ~ _6388;
    assign _6391 = _6389 & _6390;
    assign _6395 = _6391 ? _6394 : _3524;
    assign _6386 = _1733 == _1414;
    assign _6397 = _6386 ? _1214 : _6395;
    assign _6398 = _6397 == _1740;
    assign _6414 = _1916 ? _6413 : _6398;
    assign _6415 = _1736 & _6414;
    assign _6416 = ~ _6415;
    assign _6382 = g_left_0 == _4311;
    assign _6380 = g_left_0 == _2753;
    assign _6383 = _4287 ? _6382 : _6380;
    assign _6375 = g_cnt_0 + _6691;
    assign _6376 = _6375 == _1763;
    assign _6373 = g_cnt_0 == _1763;
    assign _6377 = _1765 ? _6376 : _6373;
    assign _6371 = ~ _3903;
    assign _6372 = _1729 & _6371;
    assign _6378 = _6372 & _6377;
    assign _6384 = _6378 & _6383;
    assign _6417 = _6384 & _6416;
    assign _6419 = _6417 ? _1472 : _6370;
    assign _6421 = _3903 ? _2509 : _6419;
    assign _6367 = _1815 ? _6365 : _1472;
    assign _6361 = _1559 & _1557;
    assign _6363 = _6361 ? _1414 : g_mode;
    assign _6365 = _1795 ? _1414 : _6363;
    assign _6368 = _1807 ? _6367 : _6365;
    assign _4797 = _1815 ? _4796 : _4769;
    assign _4798 = _1807 ? _4797 : _4769;
    assign _151 = _4798;
    always @(posedge _349) begin
        if (_347)
            _4769 <= _1206;
        else
            _4769 <= _151;
    end
    assign _4810 = ~ _4796;
    assign _4808 = ~ f_lane1_out;
    assign _4809 = _4796 ? f_lane1_out : _4808;
    always @* begin
        case (_1560)
        0:
            _4811 <= _4796;
        1:
            _4811 <= _4809;
        2:
            _4811 <= _4810;
        default:
            _4811 <= _4796;
        endcase
    end
    assign _4812 = _1815 ? _4811 : _3806;
    assign _4813 = _1807 ? _4812 : f_lane1_out;
    assign _4805 = ~ _1806;
    assign _4802 = _1560 == _1414;
    assign _4799 = ~ _1532;
    assign _4800 = _1528 & _4799;
    assign _4803 = _4800 & _4802;
    assign _4804 = _4803 & _1728;
    assign _4806 = _4804 & _4805;
    assign _4814 = _4806 ? _4769 : _4813;
    assign _4816 = _3887 ? _3806 : _4814;
    assign _4818 = _1786 ? _3806 : _4816;
    assign _4820 = _3873 ? _3806 : _4818;
    assign _4822 = _3625 ? _3806 : _4820;
    assign _152 = _4822;
    always @(posedge _349) begin
        if (_347)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _152;
    end
    assign _3885 = _1550 == f_lane1_out;
    assign _3886 = ~ _3885;
    assign _3881 = _1560 == _1414;
    assign _3882 = ~ _3881;
    assign _3878 = ~ _1534;
    assign _3876 = _1531[6:6];
    assign _3874 = ~ _1532;
    assign _3875 = _1528 & _3874;
    assign _3877 = _3875 & _3876;
    assign _3879 = _3877 & _3878;
    assign _3883 = _3879 & _3882;
    assign _3884 = _3883 & _1728;
    assign _3887 = _3884 & _3886;
    assign _6370 = _3887 ? _2509 : _6368;
    assign _1704 = _1698 == _1313;
    assign _1701 = _1619 == _1698;
    assign _1692 = _1577[15:2];
    assign _1693 = { _2509,
                     _1692 };
    assign _1689 = _1577[15:1];
    assign _1690 = { _1206,
                     _1689 };
    assign _1694 = _1690 + _1693;
    assign _1686 = _1577[15:1];
    assign _1687 = { _1206,
                     _1686 };
    assign _1684 = _1532 & _1562;
    assign _1695 = _1684 ? _1694 : _1687;
    always @(posedge _349) begin
        if (_347)
            _1698 <= _1313;
        else
            _1698 <= _1695;
    end
    assign _1699 = g_ph_0 == _1698;
    assign _1683 = ~ _1682;
    assign _1700 = _1683 & _1699;
    assign _1675 = ~ g_hoff_0;
    assign _1652 = _1649[17:0];
    assign _1648 = 19'b0000000000000000000;
    assign _1646 = _1583 + _1585;
    always @(posedge _349) begin
        if (_347)
            _1649 <= _1648;
        else
            _1649 <= _1646;
    end
    assign _1650 = _1649[18:18];
    assign _1651 = ~ _1650;
    assign _1653 = { _1651,
                     _1652 };
    assign _1644 = _1636[17:0];
    assign _1642 = _1636[18:18];
    assign _1643 = ~ _1642;
    assign _1645 = { _1643,
                     _1644 };
    assign _1654 = _1645 < _1653;
    assign _1639 = _1636[17:0];
    assign _1634 = ~ _1614;
    assign _1633 = ~ _1632;
    assign _1635 = _1633 & _1634;
    assign _1629 = { gnd,
                     g_ph_0 };
    assign _1622 = g_ph_0 == _1313;
    assign _1623 = { _1622,
                     _1622 };
    assign _1624 = { _1623,
                     _1623 };
    assign _1625 = { _1624,
                     _1624 };
    assign _1626 = { _1625,
                     _1625 };
    assign _1627 = { _1626,
                     _1622 };
    assign _1620 = { gnd,
                     _1619 };
    assign _1628 = _1620 | _1627;
    assign _1613 = ~ _1612;
    assign _6309 = ~ g_hoff_0;
    assign _6306 = _1559 & _1557;
    assign _6307 = _6306 & _1562;
    assign _6308 = _6307 ? _1612 : g_hoff_0;
    assign _1678 = _1662 < g_ph_0;
    assign _1679 = ~ _1678;
    assign _1619 = g_ph_0 - _6691;
    assign _6292 = g_ph_0 + _6691;
    assign _6293 = _1682 ? _6292 : g_ph_0;
    assign _6294 = _1676 ? _1619 : _6293;
    assign _6296 = _1565 ? _1313 : _6294;
    assign _6298 = _6296 + _6691;
    assign _4869 = _4865 == _1273;
    assign _4861 = { gnd,
                     _1577 };
    always @(posedge _349) begin
        if (_347)
            _4864 <= _1273;
        else
            _4864 <= _4861;
    end
    assign _4856 = 17'b00000000000000001;
    assign _4855 = { gnd,
                     _1577 };
    assign _4857 = _4855 - _4856;
    always @(posedge _349) begin
        if (_347)
            _4860 <= _1273;
        else
            _4860 <= _4857;
    end
    assign _4833 = _285[1:1];
    assign _4834 = ~ _4833;
    assign _4829 = _1470[4:0];
    assign _4831 = _4829 == _2843;
    assign _4826 = _1470[5:5];
    assign _4828 = _4826 == _3806;
    assign _4832 = _4828 & _4831;
    assign _4835 = _4832 & _4834;
    assign _4836 = _4835 ? _1400 : _4825;
    assign _4837 = _4013 ? _4836 : _4825;
    assign _153 = _4837;
    always @(posedge _349) begin
        if (_347)
            _4825 <= _1422;
        else
            _4825 <= _153;
    end
    assign _4873 = { gnd,
                     _4825 };
    assign _4875 = _4874[7:0];
    assign _4876 = _4871 ? _4875 : _4846;
    assign _4877 = _4843 ? _4876 : _4846;
    assign _4879 = _3873 ? _1422 : _4877;
    assign _154 = _4879;
    always @(posedge _349) begin
        if (_347)
            _4846 <= _1422;
        else
            _4846 <= _154;
    end
    assign _4872 = { gnd,
                     _4846 };
    assign _4874 = _4872 + _4873;
    assign _4880 = _4874[8:8];
    assign _4881 = _4871 ? _4880 : g_extra;
    assign _4882 = _4843 ? _4881 : g_extra;
    assign _4884 = _3873 ? _1206 : _4882;
    assign _155 = _4884;
    always @(posedge _349) begin
        if (_347)
            g_extra <= _1206;
        else
            g_extra <= _155;
    end
    assign _4865 = g_extra ? _4864 : _4860;
    assign _4851 = { gnd,
                     g_ph_0 };
    assign _4866 = _4851 == _4865;
    assign _4849 = ~ _1682;
    assign _4848 = ~ _1676;
    assign _4850 = _4848 & _4849;
    assign _4867 = _4850 & _4866;
    assign _4870 = _1565 ? _4869 : _4867;
    assign _4847 = ~ _1534;
    assign _4871 = _4847 & _4870;
    assign _6300 = _4871 ? _1313 : _6298;
    assign _4842 = ~ _1534;
    assign _6277 = ~ _1889;
    assign _6270 = _2436 ? _3806 : _2431;
    assign _3795 = ~ _3794;
    assign _3788 = g_bitpos_0 == _1214;
    assign _1740 = _1732[4:2];
    assign _6247 = g_run_0 + _3524;
    assign _6248 = _1916 ? _6247 : _1214;
    assign _6243 = g_run_0 + _3524;
    assign _6239 = _1916 == g_last_0;
    assign _6237 = g_run_0 == _1214;
    assign _6238 = ~ _6237;
    assign _6240 = _6238 & _6239;
    assign _6244 = _6240 ? _6243 : _3524;
    assign _6235 = _1733 == _1414;
    assign _6249 = _6235 ? _6248 : _6244;
    assign _6250 = _3903 ? _6233 : _6249;
    assign _6229 = g_run_0 + _3524;
    assign _6230 = _4796 ? _6229 : _1214;
    assign _6225 = g_run_0 + _3524;
    assign _6221 = _4796 == g_last_0;
    assign _6219 = g_run_0 == _1214;
    assign _6220 = ~ _6219;
    assign _6222 = _6220 & _6221;
    assign _6226 = _6222 ? _6225 : _3524;
    assign _6217 = _1733 == _1414;
    assign _6231 = _6217 ? _6230 : _6226;
    assign _4904 = _4903 ? _4901 : g_lim;
    assign _4905 = g_len_cap ? _4904 : g_lim;
    assign _156 = _4905;
    always @(posedge _349) begin
        if (_347)
            g_lim <= _1422;
        else
            g_lim <= _156;
    end
    assign _1762 = { _1422,
                     g_lim };
    assign _4913 = _285[1:1];
    assign _4914 = ~ _4913;
    assign _4909 = _1470[4:0];
    assign _4911 = _4909 == _2951;
    assign _4906 = _1470[5:5];
    assign _4908 = _4906 == _3806;
    assign _4912 = _4908 & _4911;
    assign _4915 = _4912 & _4914;
    assign _4916 = _4915 ? _1400 : _1756;
    assign _4917 = _4013 ? _4916 : _1756;
    assign _157 = _4917;
    always @(posedge _349) begin
        if (_347)
            _1756 <= _1422;
        else
            _1756 <= _157;
    end
    assign _4925 = _285[1:1];
    assign _4926 = ~ _4925;
    assign _4921 = _1470[4:0];
    assign _4923 = _4921 == _2957;
    assign _4918 = _1470[5:5];
    assign _4920 = _4918 == _3806;
    assign _4924 = _4920 & _4923;
    assign _4927 = _4924 & _4926;
    assign _4928 = _4927 ? _1400 : _1753;
    assign _4929 = _4013 ? _4928 : _1753;
    assign _158 = _4929;
    always @(posedge _349) begin
        if (_347)
            _1753 <= _1422;
        else
            _1753 <= _158;
    end
    assign _1757 = { _1753,
                     _1756 };
    assign _4203 = g_sr[14:0];
    assign _4204 = { _4203,
                     _1916 };
    assign _4930 = _1743 ? _4204 : g_sr;
    assign _4931 = _3903 ? g_sr : _4930;
    assign _4932 = _1729 ? _4931 : g_sr;
    assign _4934 = _3873 ? _1313 : _4932;
    assign _159 = _4934;
    always @(posedge _349) begin
        if (_347)
            g_sr <= _1313;
        else
            g_sr <= _159;
    end
    assign _4896 = g_sr[3:0];
    assign _4942 = _285[1:1];
    assign _4943 = ~ _4942;
    assign _4938 = _1470[4:0];
    assign _4940 = _4938 == _2969;
    assign _4935 = _1470[5:5];
    assign _4937 = _4935 == _3806;
    assign _4941 = _4937 & _4940;
    assign _4944 = _4941 & _4943;
    assign _4945 = _4944 ? _1400 : _4894;
    assign _4946 = _4013 ? _4945 : _4894;
    assign _160 = _4946;
    always @(posedge _349) begin
        if (_347)
            _4894 <= _1422;
        else
            _4894 <= _160;
    end
    assign _4895 = _4894[3:0];
    assign _4897 = _4895 < _4896;
    assign _4898 = _4897 ? _4895 : _4896;
    assign _4900 = { _1206,
                     _4898,
                     _1214 };
    assign _4890 = { _2509,
                     _1774 };
    assign _4901 = _4890 + _4900;
    assign _4902 = { _1422,
                     _4901 };
    assign _4903 = _4902 < _1757;
    assign _4972 = _4903 ? _3806 : g_len_known;
    assign _4954 = g_cnt_0[5:0];
    assign _4959 = _4954 == _4958;
    assign _4950 = g_cnt_0[15:6];
    assign _4952 = _4950 == _1218;
    assign _4948 = ~ _4198;
    assign _4947 = _1773[7:7];
    assign _4949 = _4947 & _4948;
    assign _4953 = _4949 & _4952;
    assign _4960 = _4953 & _4959;
    assign _4962 = _4960 ? _3806 : g_len_cap;
    assign _4963 = _1765 ? _4962 : g_len_cap;
    assign _4964 = _1743 ? _4963 : g_len_cap;
    assign _4965 = _3903 ? g_len_cap : _4964;
    assign _4966 = _1729 ? _4965 : g_len_cap;
    assign _4968 = g_len_cap ? _1206 : _4966;
    assign _4970 = _3873 ? _1206 : _4968;
    assign _161 = _4970;
    always @(posedge _349) begin
        if (_347)
            g_len_cap <= _1206;
        else
            g_len_cap <= _161;
    end
    assign _4973 = g_len_cap ? _4972 : g_len_known;
    assign _4975 = _3873 ? _1206 : _4973;
    assign _162 = _4975;
    always @(posedge _349) begin
        if (_347)
            g_len_known <= _1206;
        else
            g_len_known <= _162;
    end
    assign _1763 = g_len_known ? _1762 : _1757;
    assign _6209 = g_cnt_0 + _6691;
    assign _6210 = _1765 ? _6209 : _6207;
    assign _6211 = _1743 ? _6210 : _6207;
    assign _6184 = _3903 ? _6183 : _1916;
    assign _4793 = _4785[7:7];
    assign _4792 = _4785[6:6];
    assign _4791 = _4785[5:5];
    assign _4790 = _4785[4:4];
    assign _4789 = _4785[3:3];
    assign _4788 = _4785[2:2];
    assign _4787 = _4785[1:1];
    assign _4783 = _4775[7:7];
    assign _4782 = _4775[6:6];
    assign _4781 = _4775[5:5];
    assign _4780 = _4775[4:4];
    assign _4779 = _4775[3:3];
    assign _4778 = _4775[2:2];
    assign _4777 = _4775[1:1];
    assign _4979 = _2436 ? _2806 : _4978;
    assign _163 = _4979;
    always @(posedge _349) begin
        if (_347)
            _4978 <= _1422;
        else
            _4978 <= _163;
    end
    assign _164 = _4978;
    assign _4712 = _4524 == _3017;
    assign _4713 = _4521 & _4712;
    always @(posedge _349) begin
        if (_347)
            _4714 <= _1422;
        else
            if (_4713)
                _4714 <= _4514;
    end
    assign _4706 = _4524 == _3011;
    assign _4707 = _4521 & _4706;
    always @(posedge _349) begin
        if (_347)
            _4708 <= _1422;
        else
            if (_4707)
                _4708 <= _4514;
    end
    assign _4700 = _4524 == _3005;
    assign _4701 = _4521 & _4700;
    always @(posedge _349) begin
        if (_347)
            _4702 <= _1422;
        else
            if (_4701)
                _4702 <= _4514;
    end
    assign _4694 = _4524 == _2999;
    assign _4695 = _4521 & _4694;
    always @(posedge _349) begin
        if (_347)
            _4696 <= _1422;
        else
            if (_4695)
                _4696 <= _4514;
    end
    assign _4688 = _4524 == _2993;
    assign _4689 = _4521 & _4688;
    always @(posedge _349) begin
        if (_347)
            _4690 <= _1422;
        else
            if (_4689)
                _4690 <= _4514;
    end
    assign _4682 = _4524 == _2987;
    assign _4683 = _4521 & _4682;
    always @(posedge _349) begin
        if (_347)
            _4684 <= _1422;
        else
            if (_4683)
                _4684 <= _4514;
    end
    assign _4676 = _4524 == _2981;
    assign _4677 = _4521 & _4676;
    always @(posedge _349) begin
        if (_347)
            _4678 <= _1422;
        else
            if (_4677)
                _4678 <= _4514;
    end
    assign _4670 = _4524 == _2975;
    assign _4671 = _4521 & _4670;
    always @(posedge _349) begin
        if (_347)
            _4672 <= _1422;
        else
            if (_4671)
                _4672 <= _4514;
    end
    assign _4664 = _4524 == _2969;
    assign _4665 = _4521 & _4664;
    always @(posedge _349) begin
        if (_347)
            _4666 <= _1422;
        else
            if (_4665)
                _4666 <= _4514;
    end
    assign _4658 = _4524 == _2963;
    assign _4659 = _4521 & _4658;
    always @(posedge _349) begin
        if (_347)
            _4660 <= _1422;
        else
            if (_4659)
                _4660 <= _4514;
    end
    assign _4652 = _4524 == _2957;
    assign _4653 = _4521 & _4652;
    always @(posedge _349) begin
        if (_347)
            _4654 <= _1422;
        else
            if (_4653)
                _4654 <= _4514;
    end
    assign _4646 = _4524 == _2951;
    assign _4647 = _4521 & _4646;
    always @(posedge _349) begin
        if (_347)
            _4648 <= _1422;
        else
            if (_4647)
                _4648 <= _4514;
    end
    assign _4640 = _4524 == _2945;
    assign _4641 = _4521 & _4640;
    always @(posedge _349) begin
        if (_347)
            _4642 <= _1422;
        else
            if (_4641)
                _4642 <= _4514;
    end
    assign _4634 = _4524 == _2939;
    assign _4635 = _4521 & _4634;
    always @(posedge _349) begin
        if (_347)
            _4636 <= _1422;
        else
            if (_4635)
                _4636 <= _4514;
    end
    assign _4628 = _4524 == _2933;
    assign _4629 = _4521 & _4628;
    always @(posedge _349) begin
        if (_347)
            _4630 <= _1422;
        else
            if (_4629)
                _4630 <= _4514;
    end
    assign _4622 = _4524 == _2927;
    assign _4623 = _4521 & _4622;
    always @(posedge _349) begin
        if (_347)
            _4624 <= _1422;
        else
            if (_4623)
                _4624 <= _4514;
    end
    assign _4616 = _4524 == _2921;
    assign _4617 = _4521 & _4616;
    always @(posedge _349) begin
        if (_347)
            _4618 <= _1422;
        else
            if (_4617)
                _4618 <= _4514;
    end
    assign _4610 = _4524 == _2915;
    assign _4611 = _4521 & _4610;
    always @(posedge _349) begin
        if (_347)
            _4612 <= _1422;
        else
            if (_4611)
                _4612 <= _4514;
    end
    assign _4604 = _4524 == _2909;
    assign _4605 = _4521 & _4604;
    always @(posedge _349) begin
        if (_347)
            _4606 <= _1422;
        else
            if (_4605)
                _4606 <= _4514;
    end
    assign _4598 = _4524 == _2903;
    assign _4599 = _4521 & _4598;
    always @(posedge _349) begin
        if (_347)
            _4600 <= _1422;
        else
            if (_4599)
                _4600 <= _4514;
    end
    assign _4592 = _4524 == _2897;
    assign _4593 = _4521 & _4592;
    always @(posedge _349) begin
        if (_347)
            _4594 <= _1422;
        else
            if (_4593)
                _4594 <= _4514;
    end
    assign _4586 = _4524 == _2891;
    assign _4587 = _4521 & _4586;
    always @(posedge _349) begin
        if (_347)
            _4588 <= _1422;
        else
            if (_4587)
                _4588 <= _4514;
    end
    assign _4580 = _4524 == _2885;
    assign _4581 = _4521 & _4580;
    always @(posedge _349) begin
        if (_347)
            _4582 <= _1422;
        else
            if (_4581)
                _4582 <= _4514;
    end
    assign _4574 = _4524 == _2879;
    assign _4575 = _4521 & _4574;
    always @(posedge _349) begin
        if (_347)
            _4576 <= _1422;
        else
            if (_4575)
                _4576 <= _4514;
    end
    assign _4568 = _4524 == _2873;
    assign _4569 = _4521 & _4568;
    always @(posedge _349) begin
        if (_347)
            _4570 <= _1422;
        else
            if (_4569)
                _4570 <= _4514;
    end
    assign _4562 = _4524 == _2867;
    assign _4563 = _4521 & _4562;
    always @(posedge _349) begin
        if (_347)
            _4564 <= _1422;
        else
            if (_4563)
                _4564 <= _4514;
    end
    assign _4556 = _4524 == _2861;
    assign _4557 = _4521 & _4556;
    always @(posedge _349) begin
        if (_347)
            _4558 <= _1422;
        else
            if (_4557)
                _4558 <= _4514;
    end
    assign _4550 = _4524 == _2855;
    assign _4551 = _4521 & _4550;
    always @(posedge _349) begin
        if (_347)
            _4552 <= _1422;
        else
            if (_4551)
                _4552 <= _4514;
    end
    assign _4544 = _4524 == _2849;
    assign _4545 = _4521 & _4544;
    always @(posedge _349) begin
        if (_347)
            _4546 <= _1422;
        else
            if (_4545)
                _4546 <= _4514;
    end
    assign _4538 = _4524 == _2843;
    assign _4539 = _4521 & _4538;
    always @(posedge _349) begin
        if (_347)
            _4540 <= _1422;
        else
            if (_4539)
                _4540 <= _4514;
    end
    assign _4532 = _4524 == _2837;
    assign _4533 = _4521 & _4532;
    always @(posedge _349) begin
        if (_347)
            _4534 <= _1422;
        else
            if (_4533)
                _4534 <= _4514;
    end
    assign _4981 = _4524 + _2837;
    assign _4982 = _4521 ? _4981 : _4524;
    assign _165 = _4982;
    always @(posedge _349) begin
        if (_347)
            _4524 <= _2831;
        else
            _4524 <= _165;
    end
    assign _4526 = _4524 == _2831;
    assign _4527 = _4521 & _4526;
    assign f_pkt_pd0 = _2177 ? _2294 : g_byte;
    assign _4990 = _4989 ? f_pkt_pd1 : _4987;
    assign _4988 = _4984 ? f_pkt_pd1 : _4987;
    assign _4991 = _3618 ? _4990 : _4988;
    assign _166 = _4991;
    always @(posedge _349) begin
        if (_347)
            _4987 <= _1422;
        else
            _4987 <= _166;
    end
    assign f_pkt_pd1 = _1784 ? _1920 : g_byte_0;
    assign _5118 = _3611 ? _4987 : f_pkt_pd1;
    assign _5060 = _5059 ? f_eng_d : _4996;
    assign _5058 = _4993 ? f_eng_d : _4996;
    assign _5061 = _3690 ? _5060 : _5058;
    assign _167 = _5061;
    always @(posedge _349) begin
        if (_347)
            _4996 <= _1422;
        else
            _4996 <= _167;
    end
    assign _5049 = f_rx_sr[0:0];
    assign _5051 = { _5049,
                     _1409 };
    assign _5047 = f_rx_sr[7:7];
    assign _5048 = { _1409,
                     _5047 };
    assign _5052 = f_rx_msb ? _5051 : _5048;
    assign _5042 = f_rx_sr[1:0];
    assign _5044 = { _5042,
                     _2753 };
    assign _5040 = f_rx_sr[7:6];
    assign _5041 = { _2753,
                     _5040 };
    assign _5045 = f_rx_msb ? _5044 : _5041;
    assign _5035 = f_rx_sr[2:0];
    assign _5037 = { _5035,
                     _2831 };
    assign _5033 = f_rx_sr[7:5];
    assign _5034 = { _2831,
                     _5033 };
    assign _5038 = f_rx_msb ? _5037 : _5034;
    assign _5028 = f_rx_sr[3:0];
    assign _5030 = { _5028,
                     _2384 };
    assign _5026 = f_rx_sr[7:4];
    assign _5027 = { _2384,
                     _5026 };
    assign _5031 = f_rx_msb ? _5030 : _5027;
    assign _5021 = f_rx_sr[4:0];
    assign _5023 = { _5021,
                     _1214 };
    assign _5019 = f_rx_sr[7:3];
    assign _5020 = { _1214,
                     _5019 };
    assign _5024 = f_rx_msb ? _5023 : _5020;
    assign _5014 = f_rx_sr[5:0];
    assign _5016 = { _5014,
                     _2509 };
    assign _5012 = f_rx_sr[7:2];
    assign _5013 = { _2509,
                     _5012 };
    assign _5017 = f_rx_msb ? _5016 : _5013;
    assign _5007 = f_rx_sr[6:0];
    assign _5009 = { _5007,
                     _1206 };
    assign _5005 = f_rx_sr[7:1];
    assign _5006 = { _1206,
                     _5005 };
    assign _5010 = f_rx_msb ? _5009 : _5006;
    assign _5065 = f_a_rx_op == _1414;
    assign _5067 = _5065 ? _3806 : f_rx_msb;
    assign _5063 = f_a_rx_op == _1413;
    assign _5069 = _5063 ? _1206 : _5067;
    assign _5070 = f_act_en ? _5069 : f_rx_msb;
    assign _168 = _5070;
    always @(posedge _349) begin
        if (_347)
            f_rx_msb <= _1206;
        else
            f_rx_msb <= _168;
    end
    assign _5003 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4998 = _2344 - f_rx_n;
    assign _4999 = _4998[2:0];
    always @* begin
        case (_4999)
        0:
            _5053 <= _5003;
        1:
            _5053 <= _5010;
        2:
            _5053 <= _5017;
        3:
            _5053 <= _5024;
        4:
            _5053 <= _5031;
        5:
            _5053 <= _5038;
        6:
            _5053 <= _5045;
        default:
            _5053 <= _5052;
        endcase
    end
    assign _5082 = f_rx_sr[6:0];
    assign _5083 = { _5082,
                     _5079 };
    assign _5080 = f_rx_sr[7:1];
    assign _5078 = _379[7:7];
    assign _5077 = _379[6:6];
    assign _5076 = _379[5:5];
    assign _5075 = _379[4:4];
    assign _5074 = _379[3:3];
    assign _5073 = _379[2:2];
    assign _5072 = _379[1:1];
    assign _5071 = _379[0:0];
    always @* begin
        case (_3669)
        0:
            _5079 <= _5071;
        1:
            _5079 <= _5072;
        2:
            _5079 <= _5073;
        3:
            _5079 <= _5074;
        4:
            _5079 <= _5075;
        5:
            _5079 <= _5076;
        6:
            _5079 <= _5077;
        default:
            _5079 <= _5078;
        endcase
    end
    assign _5081 = { _5079,
                     _5080 };
    always @* begin
        case (f_a_rx_op)
        0:
            _5084 <= f_rx_sr;
        1:
            _5084 <= _5081;
        2:
            _5084 <= _5083;
        default:
            _5084 <= f_rx_sr;
        endcase
    end
    assign _5085 = f_act_en ? _5084 : f_rx_sr;
    assign _169 = _5085;
    always @(posedge _349) begin
        if (_347)
            f_rx_sr <= _1422;
        else
            f_rx_sr <= _169;
    end
    assign _5054 = f_partial ? _5053 : f_rx_sr;
    always @(posedge _349) begin
        if (_347)
            f_eng_d <= _1422;
        else
            f_eng_d <= _5054;
    end
    assign _5059 = _3653 & f_eng_push;
    assign _5110 = _5059 ? _3653 : _1206;
    assign _4992 = ~ _3653;
    assign _4993 = _4992 & f_eng_push;
    assign _5108 = _4993 ? _3806 : _3653;
    assign _5103 = f_rx_n + _2379;
    assign _5100 = f_rx_n == _2344;
    assign _5101 = ~ _5100;
    assign _5104 = _5101 ? _5103 : f_rx_n;
    assign _5096 = f_rx_n + _2379;
    assign _5093 = f_rx_n == _2344;
    assign _5094 = ~ _5093;
    assign _5097 = _5094 ? _5096 : f_rx_n;
    assign _5089 = f_a_rx_op == _1472;
    assign _5091 = _5089 ? _2384 : f_rx_n;
    assign _5087 = f_a_rx_op == _1414;
    assign _5098 = _5087 ? _5097 : _5091;
    assign _5086 = f_a_rx_op == _1413;
    assign _5105 = _5086 ? _5104 : _5098;
    assign _5106 = f_act_en ? _5105 : f_rx_n;
    assign _170 = _5106;
    always @(posedge _349) begin
        if (_347)
            f_rx_n <= _2384;
        else
            f_rx_n <= _170;
    end
    assign _3677 = f_rx_n == _2384;
    assign _3678 = ~ _3677;
    assign _3668 = _851[102:100];
    assign _3667 = _845[102:100];
    assign _3666 = _839[102:100];
    assign _3665 = _372[102:100];
    always @* begin
        case (f_winner)
        0:
            _3669 <= _3665;
        1:
            _3669 <= _3666;
        2:
            _3669 <= _3667;
        default:
            _3669 <= _3668;
        endcase
    end
    assign _3670 = _3669[0:0];
    assign _3664 = ~ f_entry_now;
    assign f_partial = _3664 & _3670;
    assign _3672 = ~ f_partial;
    assign _3679 = _3672 | _3678;
    assign _3657 = _851[97:96];
    assign _3656 = _845[97:96];
    assign _3655 = _839[97:96];
    assign _3654 = _372[97:96];
    always @* begin
        case (f_winner)
        0:
            _3658 <= _3654;
        1:
            _3658 <= _3655;
        2:
            _3658 <= _3656;
        default:
            _3658 <= _3657;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2509 : _3658;
    assign _3662 = f_a_rx_op == _1472;
    assign _3663 = f_act_en & _3662;
    assign _3680 = _3663 & _3679;
    always @(posedge _349) begin
        if (_347)
            f_eng_push <= _1206;
        else
            f_eng_push <= _3680;
    end
    assign _3689 = _3653 | f_eng_push;
    assign _3686 = _3611 | _3614;
    assign _3687 = ~ _3686;
    assign _3685 = ~ _3575;
    assign _3688 = _3685 & _3687;
    assign _3690 = _3688 & _3689;
    assign _5111 = _3690 ? _5110 : _5108;
    assign _171 = _5111;
    always @(posedge _349) begin
        if (_347)
            _3653 <= _1206;
        else
            _3653 <= _171;
    end
    assign _5117 = _3653 ? _4996 : f_eng_d;
    assign _4989 = _3611 & _3614;
    assign _5115 = _4989 ? _3611 : _1206;
    assign _3612 = _1791 & _1532;
    assign _3613 = ~ _3612;
    assign _3614 = _1833 & _3613;
    assign _4983 = ~ _3611;
    assign _4984 = _4983 & _3614;
    assign _5113 = _4984 ? _3806 : _3611;
    assign _5116 = _3618 ? _5115 : _5113;
    assign _172 = _5116;
    always @(posedge _349) begin
        if (_347)
            _3611 <= _1206;
        else
            _3611 <= _172;
    end
    assign _3617 = _3611 | _3614;
    assign _3616 = ~ _3575;
    assign _3618 = _3616 & _3617;
    assign _5119 = _3618 ? _5118 : _5117;
    assign _5120 = _3575 ? f_pkt_pd0 : _5119;
    assign _173 = _5120;
    assign _174 = _173;
    assign _4498 = _1384 == _3542;
    assign _4499 = _1383 & _4498;
    assign _5121 = _4499 ? _1400 : _4513;
    assign _175 = _5121;
    always @(posedge _349) begin
        if (_347)
            _4513 <= _1422;
        else
            _4513 <= _175;
    end
    assign _4514 = _290 ? _174 : _4513;
    always @(posedge _349) begin
        if (_347)
            _4528 <= _1422;
        else
            if (_4527)
                _4528 <= _4514;
    end
    assign _5932 = _4510 + _2837;
    assign _5929 = ~ _722;
    assign _3797 = ~ _1532;
    assign _3798 = _1791 & _3797;
    assign _3799 = ~ _3798;
    assign _3800 = _3796 & _3799;
    assign _3781 = ~ _1928;
    assign _3782 = _2184 & _3781;
    assign _3783 = ~ _3782;
    assign _3779 = ~ _3778;
    assign _3772 = g_bitpos == _1214;
    assign _2133 = _2125[4:2];
    assign _5536 = g_run + _3524;
    assign _5537 = _2290 ? _5536 : _1214;
    assign _5532 = g_run + _3524;
    assign _5528 = _2290 == g_last;
    assign _5526 = g_run == _1214;
    assign _5527 = ~ _5526;
    assign _5529 = _5527 & _5528;
    assign _5533 = _5529 ? _5532 : _3524;
    assign _5524 = _2126 == _1414;
    assign _5538 = _5524 ? _5537 : _5533;
    assign _5539 = _3864 ? _5522 : _5538;
    assign _5518 = g_run + _3524;
    assign _5519 = _4740 ? _5518 : _1214;
    assign _5514 = g_run + _3524;
    assign _5510 = _4740 == g_last;
    assign _5508 = g_run == _1214;
    assign _5509 = ~ _5508;
    assign _5511 = _5509 & _5510;
    assign _5515 = _5511 ? _5514 : _3524;
    assign _5506 = _2126 == _1414;
    assign _5520 = _5506 ? _5519 : _5515;
    assign _5141 = _5140 ? _5138 : g_lim_0;
    assign _5142 = g_len_cap_0 ? _5141 : g_lim_0;
    assign _176 = _5142;
    always @(posedge _349) begin
        if (_347)
            g_lim_0 <= _1422;
        else
            g_lim_0 <= _176;
    end
    assign _2155 = { _1422,
                     g_lim_0 };
    assign _5150 = _285[0:0];
    assign _5151 = ~ _5150;
    assign _5146 = _1470[4:0];
    assign _5148 = _5146 == _2951;
    assign _5143 = _1470[5:5];
    assign _5145 = _5143 == _1206;
    assign _5149 = _5145 & _5148;
    assign _5152 = _5149 & _5151;
    assign _5153 = _5152 ? _1400 : _2149;
    assign _5154 = _4013 ? _5153 : _2149;
    assign _177 = _5154;
    always @(posedge _349) begin
        if (_347)
            _2149 <= _1422;
        else
            _2149 <= _177;
    end
    assign _5162 = _285[0:0];
    assign _5163 = ~ _5162;
    assign _5158 = _1470[4:0];
    assign _5160 = _5158 == _2957;
    assign _5155 = _1470[5:5];
    assign _5157 = _5155 == _1206;
    assign _5161 = _5157 & _5160;
    assign _5164 = _5161 & _5163;
    assign _5165 = _5164 ? _1400 : _2146;
    assign _5166 = _4013 ? _5165 : _2146;
    assign _178 = _5166;
    always @(posedge _349) begin
        if (_347)
            _2146 <= _1422;
        else
            _2146 <= _178;
    end
    assign _2150 = { _2146,
                     _2149 };
    assign _4343 = g_sr_0[14:0];
    assign _4344 = { _4343,
                     _2290 };
    assign _5167 = _2136 ? _4344 : g_sr_0;
    assign _5168 = _3864 ? g_sr_0 : _5167;
    assign _5169 = _2122 ? _5168 : g_sr_0;
    assign _5171 = _3834 ? _1313 : _5169;
    assign _179 = _5171;
    always @(posedge _349) begin
        if (_347)
            g_sr_0 <= _1313;
        else
            g_sr_0 <= _179;
    end
    assign _5133 = g_sr_0[3:0];
    assign _5179 = _285[0:0];
    assign _5180 = ~ _5179;
    assign _5175 = _1470[4:0];
    assign _5177 = _5175 == _2969;
    assign _5172 = _1470[5:5];
    assign _5174 = _5172 == _1206;
    assign _5178 = _5174 & _5177;
    assign _5181 = _5178 & _5180;
    assign _5182 = _5181 ? _1400 : _5131;
    assign _5183 = _4013 ? _5182 : _5131;
    assign _180 = _5183;
    always @(posedge _349) begin
        if (_347)
            _5131 <= _1422;
        else
            _5131 <= _180;
    end
    assign _5132 = _5131[3:0];
    assign _5134 = _5132 < _5133;
    assign _5135 = _5134 ? _5132 : _5133;
    assign _5137 = { _1206,
                     _5135,
                     _1214 };
    assign _2167 = _2166[5:0];
    assign _5127 = { _2509,
                     _2167 };
    assign _5138 = _5127 + _5137;
    assign _5139 = { _1422,
                     _5138 };
    assign _5140 = _5139 < _2150;
    assign _5209 = _5140 ? _3806 : g_len_known_0;
    assign _5191 = g_cnt[5:0];
    assign _5196 = _5191 == _5195;
    assign _5187 = g_cnt[15:6];
    assign _5189 = _5187 == _1218;
    assign _5185 = ~ _4338;
    assign _5184 = _2166[7:7];
    assign _5186 = _5184 & _5185;
    assign _5190 = _5186 & _5189;
    assign _5197 = _5190 & _5196;
    assign _5199 = _5197 ? _3806 : g_len_cap_0;
    assign _5200 = _2158 ? _5199 : g_len_cap_0;
    assign _5201 = _2136 ? _5200 : g_len_cap_0;
    assign _5202 = _3864 ? g_len_cap_0 : _5201;
    assign _5203 = _2122 ? _5202 : g_len_cap_0;
    assign _5205 = g_len_cap_0 ? _1206 : _5203;
    assign _5207 = _3834 ? _1206 : _5205;
    assign _181 = _5207;
    always @(posedge _349) begin
        if (_347)
            g_len_cap_0 <= _1206;
        else
            g_len_cap_0 <= _181;
    end
    assign _5210 = g_len_cap_0 ? _5209 : g_len_known_0;
    assign _5212 = _3834 ? _1206 : _5210;
    assign _182 = _5212;
    always @(posedge _349) begin
        if (_347)
            g_len_known_0 <= _1206;
        else
            g_len_known_0 <= _182;
    end
    assign _2156 = g_len_known_0 ? _2155 : _2150;
    assign _5498 = g_cnt + _6691;
    assign _5499 = _2158 ? _5498 : _5496;
    assign _5500 = _2136 ? _5499 : _5496;
    assign _5473 = _3864 ? _5472 : _2290;
    assign _4737 = _4729[7:7];
    assign _4736 = _4729[6:6];
    assign _4735 = _4729[5:5];
    assign _4734 = _4729[4:4];
    assign _4733 = _4729[3:3];
    assign _4732 = _4729[2:2];
    assign _4731 = _4729[1:1];
    assign _4727 = _4719[7:7];
    assign _4726 = _4719[6:6];
    assign _4725 = _4719[5:5];
    assign _4724 = _4719[4:4];
    assign _4723 = _4719[3:3];
    assign _4722 = _4719[2:2];
    assign _4721 = _4719[1:1];
    assign _2805 = _322[127:120];
    assign _2804 = _322[119:112];
    assign _2803 = _322[111:104];
    assign _2802 = _322[103:96];
    assign _2801 = _322[95:88];
    assign _2800 = _322[87:80];
    assign _2799 = _322[79:72];
    assign _2798 = _322[71:64];
    assign _2797 = _322[63:56];
    assign _2796 = _322[55:48];
    assign _2795 = _322[47:40];
    assign _2794 = _322[39:32];
    assign _2793 = _322[31:24];
    assign _2792 = _322[23:16];
    assign _2791 = _322[15:8];
    assign _2790 = _322[7:0];
    always @* begin
        case (_1858)
        0:
            _2306 <= f_pkt_wa0;
        1:
            _2306 <= f_pkt_wa1;
        2:
            _2306 <= _2305;
        default:
            _2306 <= _2305;
        endcase
    end
    assign _2469 = f_pkt_addr0[11:0];
    assign _5213 = f_pkt_addr0[11:0];
    assign _5214 = f_pkt_acc0 ? _5213 : f_pkt_wa0;
    assign _183 = _5214;
    always @(posedge _349) begin
        if (_347)
            f_pkt_wa0 <= _1429;
        else
            f_pkt_wa0 <= _183;
    end
    assign _2470 = f_pkt_tx_req0 ? _2469 : f_pkt_wa0;
    assign _2466 = f_pkt_addr1[11:0];
    assign _5215 = f_pkt_addr1[11:0];
    assign _5216 = f_pkt_acc1 ? _5215 : f_pkt_wa1;
    assign _184 = _5216;
    always @(posedge _349) begin
        if (_347)
            f_pkt_wa1 <= _1429;
        else
            f_pkt_wa1 <= _184;
    end
    assign _2467 = f_pkt_tx_req1 ? _2466 : f_pkt_wa1;
    assign _5217 = _1522 ? _1508 : _2305;
    assign _185 = _5217;
    always @(posedge _349) begin
        if (_347)
            _2305 <= _1429;
        else
            _2305 <= _185;
    end
    assign _2468 = f_pkt_g1 ? _2467 : _2305;
    assign _2471 = f_pkt_g0 ? _2470 : _2468;
    assign _2472 = f_rmw_go ? _2306 : _2471;
    assign _5218 = _2472[3:0];
    assign _186 = _5218;
    always @(posedge _349) begin
        if (_347)
            _2789 <= _2384;
        else
            _2789 <= _186;
    end
    always @* begin
        case (_2789)
        0:
            _2806 <= _2790;
        1:
            _2806 <= _2791;
        2:
            _2806 <= _2792;
        3:
            _2806 <= _2793;
        4:
            _2806 <= _2794;
        5:
            _2806 <= _2795;
        6:
            _2806 <= _2796;
        7:
            _2806 <= _2797;
        8:
            _2806 <= _2798;
        9:
            _2806 <= _2799;
        10:
            _2806 <= _2800;
        11:
            _2806 <= _2801;
        12:
            _2806 <= _2802;
        13:
            _2806 <= _2803;
        14:
            _2806 <= _2804;
        default:
            _2806 <= _2805;
        endcase
    end
    assign _5222 = _2410 ? _2806 : _5221;
    assign _187 = _5222;
    always @(posedge _349) begin
        if (_347)
            _5221 <= _1422;
        else
            _5221 <= _187;
    end
    assign _188 = _5221;
    assign _4506 = ~ _1928;
    assign _4507 = _2184 & _4506;
    assign _4716 = _4507 ? _188 : _4715;
    assign _189 = _2405;
    assign _3777 = ~ _189;
    assign _3775 = ~ _1928;
    assign _3776 = _2184 & _3775;
    assign _3778 = _3776 ? _3777 : _722;
    assign _4718 = _3778 ? _1420 : _4716;
    assign _2292 = g_byte[7:1];
    assign _2293 = { _2290,
                     _2292 };
    assign _2272 = g_byte[6:0];
    assign _2291 = { _2272,
                     _2290 };
    assign _2294 = _2271 ? _2293 : _2291;
    assign _5227 = _2171 ? _2294 : _5226;
    assign _5228 = _2158 ? _5227 : _5226;
    assign _5229 = _2136 ? _5228 : _5226;
    assign _5230 = _3864 ? _5226 : _5229;
    assign _5223 = g_data_left ? _4719 : g_byte;
    assign _5224 = _2135 ? g_byte : _5223;
    assign _5225 = _2208 ? _5224 : g_byte;
    assign _5226 = _2200 ? _5225 : g_byte;
    assign _5231 = _2122 ? _5230 : _5226;
    assign _190 = _5231;
    always @(posedge _349) begin
        if (_347)
            g_byte <= _1422;
        else
            g_byte <= _190;
    end
    assign _4719 = _3773 ? _4718 : g_byte;
    assign _4720 = _4719[0:0];
    assign _4728 = { _4720,
                     _4721,
                     _4722,
                     _4723,
                     _4724,
                     _4725,
                     _4726,
                     _4727 };
    assign _2271 = _1927[5:5];
    assign _4729 = _2271 ? _4719 : _4728;
    assign _4730 = _4729[0:0];
    assign _5239 = g_bitpos + _3524;
    assign _5240 = _2171 ? _5239 : _5237;
    assign _5241 = _2158 ? _5240 : _5237;
    assign _5242 = _2136 ? _5241 : _5237;
    assign _5243 = _3864 ? _5237 : _5242;
    assign _5233 = g_bitpos + _3524;
    assign _5234 = g_data_left ? _5233 : g_bitpos;
    assign _5235 = _2135 ? g_bitpos : _5234;
    assign _5236 = _2208 ? _5235 : g_bitpos;
    assign _5237 = _2200 ? _5236 : g_bitpos;
    assign _5244 = _2122 ? _5243 : _5237;
    assign _5246 = _3834 ? _1214 : _5244;
    assign _191 = _5246;
    always @(posedge _349) begin
        if (_347)
            g_bitpos <= _1214;
        else
            g_bitpos <= _191;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4738 <= _4730;
        1:
            _4738 <= _4731;
        2:
            _4738 <= _4732;
        3:
            _4738 <= _4733;
        4:
            _4738 <= _4734;
        5:
            _4738 <= _4735;
        6:
            _4738 <= _4736;
        default:
            _4738 <= _4737;
        endcase
    end
    assign _4432 = _1927[7:7];
    assign _5257 = _285[0:0];
    assign _5258 = ~ _5257;
    assign _5253 = _1470[4:0];
    assign _5255 = _5253 == _2903;
    assign _5250 = _1470[5:5];
    assign _5252 = _5250 == _1206;
    assign _5256 = _5252 & _5255;
    assign _5259 = _5256 & _5258;
    assign _5260 = _5259 ? _1400 : _5249;
    assign _5261 = _4013 ? _5260 : _5249;
    assign _192 = _5261;
    always @(posedge _349) begin
        if (_347)
            _5249 <= _1422;
        else
            _5249 <= _192;
    end
    assign _5272 = _285[0:0];
    assign _5273 = ~ _5272;
    assign _5268 = _1470[4:0];
    assign _5270 = _5268 == _2909;
    assign _5265 = _1470[5:5];
    assign _5267 = _5265 == _1206;
    assign _5271 = _5267 & _5270;
    assign _5274 = _5271 & _5273;
    assign _5275 = _5274 ? _1400 : _5264;
    assign _5276 = _4013 ? _5275 : _5264;
    assign _193 = _5276;
    always @(posedge _349) begin
        if (_347)
            _5264 <= _1422;
        else
            _5264 <= _193;
    end
    assign _5287 = _285[0:0];
    assign _5288 = ~ _5287;
    assign _5283 = _1470[4:0];
    assign _5285 = _5283 == _2915;
    assign _5280 = _1470[5:5];
    assign _5282 = _5280 == _1206;
    assign _5286 = _5282 & _5285;
    assign _5289 = _5286 & _5288;
    assign _5290 = _5289 ? _1400 : _5279;
    assign _5291 = _4013 ? _5290 : _5279;
    assign _194 = _5291;
    always @(posedge _349) begin
        if (_347)
            _5279 <= _1422;
        else
            _5279 <= _194;
    end
    assign _5302 = _285[0:0];
    assign _5303 = ~ _5302;
    assign _5298 = _1470[4:0];
    assign _5300 = _5298 == _2921;
    assign _5295 = _1470[5:5];
    assign _5297 = _5295 == _1206;
    assign _5301 = _5297 & _5300;
    assign _5304 = _5301 & _5303;
    assign _5305 = _5304 ? _1400 : _5294;
    assign _5306 = _4013 ? _5305 : _5294;
    assign _195 = _5306;
    always @(posedge _349) begin
        if (_347)
            _5294 <= _1422;
        else
            _5294 <= _195;
    end
    assign _5467 = { _5294,
                     _5279,
                     _5264,
                     _5249 };
    assign _5460 = g_crc[30:0];
    assign _5462 = { _5460,
                     _1206 };
    assign _5453 = g_crc[31:31];
    assign _5454 = _2290 ^ _5453;
    assign _5456 = _5454 ? _5433 : _1389;
    assign _5450 = g_crc[30:0];
    assign _5452 = { _5450,
                     _1206 };
    assign _5457 = _5452 ^ _5456;
    assign _5314 = _285[0:0];
    assign _5315 = ~ _5314;
    assign _5310 = _1470[4:0];
    assign _5312 = _5310 == _2963;
    assign _5307 = _1470[5:5];
    assign _5309 = _5307 == _1206;
    assign _5313 = _5309 & _5312;
    assign _5316 = _5313 & _5315;
    assign _5317 = _5316 ? _1400 : _5194;
    assign _5318 = _4013 ? _5317 : _5194;
    assign _196 = _5318;
    always @(posedge _349) begin
        if (_347)
            _5194 <= _1422;
        else
            _5194 <= _196;
    end
    assign _5195 = _5194[5:0];
    assign _5446 = g_cnt[5:0];
    assign _5447 = _5446 < _5195;
    assign _5448 = ~ _5447;
    assign _5441 = g_cnt[15:6];
    assign _5443 = _5441 == _1218;
    assign _5444 = ~ _5443;
    assign _5326 = _285[0:0];
    assign _5327 = ~ _5326;
    assign _5322 = _1470[4:0];
    assign _5324 = _5322 == _2873;
    assign _5319 = _1470[5:5];
    assign _5321 = _5319 == _1206;
    assign _5325 = _5321 & _5324;
    assign _5328 = _5325 & _5327;
    assign _5329 = _5328 ? _1400 : _2166;
    assign _5330 = _4013 ? _5329 : _2166;
    assign _197 = _5330;
    always @(posedge _349) begin
        if (_347)
            _2166 <= _1422;
        else
            _2166 <= _197;
    end
    assign _4338 = _2166[6:6];
    assign _5440 = ~ _4338;
    assign _5445 = _5440 | _5444;
    assign _5449 = _5445 | _5448;
    assign _5458 = _5449 ? _5457 : _5439;
    assign _5459 = _2158 ? _5458 : _5439;
    assign _5341 = _285[0:0];
    assign _5342 = ~ _5341;
    assign _5337 = _1470[4:0];
    assign _5339 = _5337 == _2867;
    assign _5334 = _1470[5:5];
    assign _5336 = _5334 == _1206;
    assign _5340 = _5336 & _5339;
    assign _5343 = _5340 & _5342;
    assign _5344 = _5343 ? _1400 : _5333;
    assign _5345 = _4013 ? _5344 : _5333;
    assign _198 = _5345;
    always @(posedge _349) begin
        if (_347)
            _5333 <= _1422;
        else
            _5333 <= _198;
    end
    assign _5360 = _5333[5:0];
    assign _5355 = g_left - _4311;
    assign _5356 = _4427 ? _5355 : _5353;
    assign _5357 = _2136 ? _5356 : _5353;
    assign _5358 = _3864 ? _5353 : _5357;
    assign _5349 = g_left - _4311;
    assign _5350 = g_data_left ? g_left : _5349;
    assign _5351 = _2135 ? g_left : _5350;
    assign _5352 = _2208 ? _5351 : g_left;
    assign _5353 = _2200 ? _5352 : g_left;
    assign _5359 = _2122 ? _5358 : _5353;
    assign _5361 = _5347 ? _5360 : _5359;
    assign _5363 = _3834 ? _2753 : _5361;
    assign _199 = _5363;
    always @(posedge _349) begin
        if (_347)
            g_left <= _2753;
        else
            g_left <= _199;
    end
    assign _2206 = g_left == _2753;
    assign _2207 = ~ _2206;
    assign _4425 = ~ g_data_left;
    assign _4424 = _2122 & _2136;
    assign _4426 = _4424 & _4425;
    assign _4427 = _4426 & _2207;
    assign _5463 = _4427 ? _5462 : _5459;
    assign _2136 = ~ _2135;
    assign _5464 = _2136 ? _5463 : _5439;
    assign _5465 = _3864 ? _5439 : _5464;
    assign _5374 = _285[0:0];
    assign _5375 = ~ _5374;
    assign _5370 = _1470[4:0];
    assign _5372 = _5370 == _2879;
    assign _5367 = _1470[5:5];
    assign _5369 = _5367 == _1206;
    assign _5373 = _5369 & _5372;
    assign _5376 = _5373 & _5375;
    assign _5377 = _5376 ? _1400 : _5366;
    assign _5378 = _4013 ? _5377 : _5366;
    assign _200 = _5378;
    always @(posedge _349) begin
        if (_347)
            _5366 <= _1422;
        else
            _5366 <= _200;
    end
    assign _5389 = _285[0:0];
    assign _5390 = ~ _5389;
    assign _5385 = _1470[4:0];
    assign _5387 = _5385 == _2885;
    assign _5382 = _1470[5:5];
    assign _5384 = _5382 == _1206;
    assign _5388 = _5384 & _5387;
    assign _5391 = _5388 & _5390;
    assign _5392 = _5391 ? _1400 : _5381;
    assign _5393 = _4013 ? _5392 : _5381;
    assign _201 = _5393;
    always @(posedge _349) begin
        if (_347)
            _5381 <= _1422;
        else
            _5381 <= _201;
    end
    assign _5404 = _285[0:0];
    assign _5405 = ~ _5404;
    assign _5400 = _1470[4:0];
    assign _5402 = _5400 == _2891;
    assign _5397 = _1470[5:5];
    assign _5399 = _5397 == _1206;
    assign _5403 = _5399 & _5402;
    assign _5406 = _5403 & _5405;
    assign _5407 = _5406 ? _1400 : _5396;
    assign _5408 = _4013 ? _5407 : _5396;
    assign _202 = _5408;
    always @(posedge _349) begin
        if (_347)
            _5396 <= _1422;
        else
            _5396 <= _202;
    end
    assign _5419 = _285[0:0];
    assign _5420 = ~ _5419;
    assign _5415 = _1470[4:0];
    assign _5417 = _5415 == _2897;
    assign _5412 = _1470[5:5];
    assign _5414 = _5412 == _1206;
    assign _5418 = _5414 & _5417;
    assign _5421 = _5418 & _5420;
    assign _5422 = _5421 ? _1400 : _5411;
    assign _5423 = _4013 ? _5422 : _5411;
    assign _203 = _5423;
    always @(posedge _349) begin
        if (_347)
            _5411 <= _1422;
        else
            _5411 <= _203;
    end
    assign _5433 = { _5411,
                     _5396,
                     _5381,
                     _5366 };
    assign _5430 = g_crc[31:31];
    assign _5431 = _4740 ^ _5430;
    assign _5434 = _5431 ? _5433 : _1389;
    assign _5427 = g_crc[30:0];
    assign _5429 = { _5427,
                     _1206 };
    assign _5435 = _5429 ^ _5434;
    assign _5424 = g_crc[30:0];
    assign _5426 = { _5424,
                     _1206 };
    assign _5436 = g_data_left ? _5435 : _5426;
    assign _5437 = _2135 ? g_crc : _5436;
    assign _5438 = _2208 ? _5437 : g_crc;
    assign _5439 = _2200 ? _5438 : g_crc;
    assign _5466 = _2122 ? _5465 : _5439;
    assign _5468 = _3834 ? _5467 : _5466;
    assign _5470 = _3583 ? _1389 : _5468;
    assign _204 = _5470;
    always @(posedge _349) begin
        if (_347)
            g_crc <= _1389;
        else
            g_crc <= _204;
    end
    assign _4431 = g_crc[31:31];
    assign _4433 = _4431 ^ _4432;
    assign _4739 = g_data_left ? _4738 : _4433;
    assign _4740 = _2135 ? _3861 : _4739;
    assign _5471 = _2208 ? _4740 : g_last;
    assign _5472 = _2200 ? _5471 : g_last;
    assign _5474 = _2122 ? _5473 : _5472;
    assign _5476 = _3834 ? _3806 : _5474;
    assign _205 = _5476;
    always @(posedge _349) begin
        if (_347)
            g_last <= vdd;
        else
            g_last <= _205;
    end
    assign _3860 = ~ g_last;
    assign _3857 = _2126 == _1413;
    assign _3861 = _3857 ? _3860 : gnd;
    assign _5478 = _1956 == _1413;
    assign _5479 = _5478 ? _1946 : g_prev;
    assign _5480 = _2122 ? _5479 : g_prev;
    assign _5482 = _3834 ? _3806 : _5480;
    assign _206 = _5482;
    always @(posedge _349) begin
        if (_347)
            g_prev <= vdd;
        else
            g_prev <= _206;
    end
    assign _2289 = _1946 == g_prev;
    assign _5483 = _2049 ? _1946 : _2285;
    assign _5484 = _2122 ? _2285 : _5483;
    assign _207 = _5484;
    always @(posedge _349) begin
        if (_347)
            _2285 <= _1206;
        else
            _2285 <= _207;
    end
    assign _2281 = ~ _2049;
    assign _5486 = _2049 ? _3806 : _2279;
    assign _5488 = _2122 ? _1206 : _5486;
    assign _5490 = _3834 ? _1206 : _5488;
    assign _208 = _5490;
    always @(posedge _349) begin
        if (_347)
            _2279 <= _1206;
        else
            _2279 <= _208;
    end
    assign _2275 = ~ _1930;
    assign _2276 = _1958 & _2275;
    assign _2280 = _2276 & _2279;
    assign _2282 = _2280 & _2281;
    assign _2286 = _2282 ? _2285 : _1946;
    assign _2274 = _1956 == _1413;
    assign _2290 = _2274 ? _2289 : _2286;
    assign _3862 = _2290 == _3861;
    assign _3863 = ~ _3862;
    assign _3864 = _2135 & _3863;
    assign _5501 = _3864 ? _5496 : _5500;
    assign _5492 = g_cnt + _6691;
    assign _5493 = g_data_left ? _5492 : g_cnt;
    assign _5494 = _2135 ? g_cnt : _5493;
    assign _5495 = _2208 ? _5494 : g_cnt;
    assign _5496 = _2200 ? _5495 : g_cnt;
    assign _5502 = _2122 ? _5501 : _5496;
    assign _5504 = _3834 ? _1313 : _5502;
    assign _209 = _5504;
    always @(posedge _349) begin
        if (_347)
            g_cnt <= _1313;
        else
            g_cnt <= _209;
    end
    assign g_data_left = g_cnt < _2156;
    assign _2201 = _2135 | g_data_left;
    assign _2208 = _2201 | _2207;
    assign _5521 = _2208 ? _5520 : g_run;
    assign _5522 = _2200 ? _5521 : g_run;
    assign _5540 = _2122 ? _5539 : _5522;
    assign _5542 = _3834 ? _1214 : _5540;
    assign _210 = _5542;
    always @(posedge _349) begin
        if (_347)
            g_run <= _1214;
        else
            g_run <= _210;
    end
    assign _2134 = g_run == _2133;
    assign _5550 = _285[0:0];
    assign _5551 = ~ _5550;
    assign _5546 = _1470[4:0];
    assign _5548 = _5546 == _2861;
    assign _5543 = _1470[5:5];
    assign _5545 = _5543 == _1206;
    assign _5549 = _5545 & _5548;
    assign _5552 = _5549 & _5551;
    assign _5553 = _5552 ? _1400 : _2125;
    assign _5554 = _4013 ? _5553 : _2125;
    assign _211 = _5554;
    always @(posedge _349) begin
        if (_347)
            _2125 <= _1422;
        else
            _2125 <= _211;
    end
    assign _2126 = _2125[1:0];
    assign _2128 = _2126 == _2509;
    assign _2129 = ~ _2128;
    assign _2135 = _2129 & _2134;
    assign _3769 = ~ _2135;
    assign _3770 = _3769 & g_data_left;
    assign _3773 = _3770 & _3772;
    assign _2118 = ~ _2112;
    assign _2119 = _2115 & _2118;
    always @(posedge _349) begin
        if (_347)
            _2115 <= _1206;
        else
            _2115 <= _2112;
    end
    assign _2116 = ~ _2115;
    assign _2108 = _376[7:7];
    assign _2107 = _376[6:6];
    assign _2106 = _376[5:5];
    assign _2105 = _376[4:4];
    assign _2104 = _376[3:3];
    assign _2103 = _376[2:2];
    assign _2102 = _376[1:1];
    assign _2101 = _376[0:0];
    assign _2100 = _1933[2:0];
    always @* begin
        case (_2100)
        0:
            _2109 <= _2101;
        1:
            _2109 <= _2102;
        2:
            _2109 <= _2103;
        3:
            _2109 <= _2104;
        4:
            _2109 <= _2105;
        5:
            _2109 <= _2106;
        6:
            _2109 <= _2107;
        default:
            _2109 <= _2108;
        endcase
    end
    always @(posedge _349) begin
        if (_347)
            _2112 <= _1206;
        else
            _2112 <= _2109;
    end
    assign _2117 = _2112 & _2116;
    assign _2099 = _1927[2:2];
    assign _2120 = _2099 ? _2119 : _2117;
    assign _2196 = g_ph == _1313;
    assign _2193 = ~ _2075;
    assign _2068 = ~ g_hoff;
    assign _2045 = _2042[17:0];
    assign _2039 = _1979 + _1981;
    always @(posedge _349) begin
        if (_347)
            _2042 <= _1648;
        else
            _2042 <= _2039;
    end
    assign _2043 = _2042[18:18];
    assign _2044 = ~ _2043;
    assign _2046 = { _2044,
                     _2045 };
    assign _2037 = _2029[17:0];
    assign _2035 = _2029[18:18];
    assign _2036 = ~ _2035;
    assign _2038 = { _2036,
                     _2037 };
    assign _2047 = _2038 < _2046;
    assign _2032 = _2029[17:0];
    assign _2027 = ~ _2007;
    assign _2026 = ~ _2025;
    assign _2028 = _2026 & _2027;
    assign _2022 = { gnd,
                     g_ph };
    assign _2015 = g_ph == _1313;
    assign _2016 = { _2015,
                     _2015 };
    assign _2017 = { _2016,
                     _2016 };
    assign _2018 = { _2017,
                     _2017 };
    assign _2019 = { _2018,
                     _2018 };
    assign _2020 = { _2019,
                     _2015 };
    assign _2013 = { gnd,
                     _2012 };
    assign _2021 = _2013 | _2020;
    assign _2006 = ~ _2005;
    assign _5635 = ~ g_hoff;
    assign _5632 = _1955 & _1953;
    assign _5633 = _5632 & _1958;
    assign _5634 = _5633 ? _2005 : g_hoff;
    assign _2071 = _2055 < g_ph;
    assign _2072 = ~ _2071;
    assign _2012 = g_ph - _6691;
    assign _5618 = g_ph + _6691;
    assign _5619 = _2075 ? _5618 : g_ph;
    assign _5620 = _2069 ? _2012 : _5619;
    assign _5622 = _1961 ? _1313 : _5620;
    assign _5624 = _5622 + _6691;
    assign _5601 = _5597 == _1273;
    assign _5593 = { gnd,
                     _1973 };
    always @(posedge _349) begin
        if (_347)
            _5596 <= _1273;
        else
            _5596 <= _5593;
    end
    assign _5587 = { gnd,
                     _1973 };
    assign _5589 = _5587 - _4856;
    always @(posedge _349) begin
        if (_347)
            _5592 <= _1273;
        else
            _5592 <= _5589;
    end
    assign _5565 = _285[0:0];
    assign _5566 = ~ _5565;
    assign _5561 = _1470[4:0];
    assign _5563 = _5561 == _2843;
    assign _5558 = _1470[5:5];
    assign _5560 = _5558 == _1206;
    assign _5564 = _5560 & _5563;
    assign _5567 = _5564 & _5566;
    assign _5568 = _5567 ? _1400 : _5557;
    assign _5569 = _4013 ? _5568 : _5557;
    assign _212 = _5569;
    always @(posedge _349) begin
        if (_347)
            _5557 <= _1422;
        else
            _5557 <= _212;
    end
    assign _5605 = { gnd,
                     _5557 };
    assign _5607 = _5606[7:0];
    assign _5608 = _5603 ? _5607 : _5578;
    assign _5609 = _5575 ? _5608 : _5578;
    assign _5611 = _3834 ? _1422 : _5609;
    assign _213 = _5611;
    always @(posedge _349) begin
        if (_347)
            _5578 <= _1422;
        else
            _5578 <= _213;
    end
    assign _5604 = { gnd,
                     _5578 };
    assign _5606 = _5604 + _5605;
    assign _5612 = _5606[8:8];
    assign _5613 = _5603 ? _5612 : g_extra_0;
    assign _5614 = _5575 ? _5613 : g_extra_0;
    assign _5616 = _3834 ? _1206 : _5614;
    assign _214 = _5616;
    always @(posedge _349) begin
        if (_347)
            g_extra_0 <= _1206;
        else
            g_extra_0 <= _214;
    end
    assign _5597 = g_extra_0 ? _5596 : _5592;
    assign _5583 = { gnd,
                     g_ph };
    assign _5598 = _5583 == _5597;
    assign _2074 = _2049 & _2073;
    assign _2075 = _2074 & g_hoff;
    assign _5581 = ~ _2075;
    assign _5580 = ~ _2069;
    assign _5582 = _5580 & _5581;
    assign _5599 = _5582 & _5598;
    assign _5602 = _1961 ? _5601 : _5599;
    assign _5579 = ~ _1930;
    assign _5603 = _5579 & _5602;
    assign _5626 = _5603 ? _1313 : _5624;
    assign _5574 = ~ _1930;
    assign _5571 = _1955 & _1953;
    assign _5570 = _1924 | _750;
    assign _5572 = _5570 | _5571;
    assign _5573 = _5572 | _2188;
    assign _5575 = _5573 & _5574;
    assign _5627 = _5575 ? _5626 : g_ph;
    assign _5629 = _3834 ? _1313 : _5627;
    assign _215 = _5629;
    always @(posedge _349) begin
        if (_347)
            g_ph <= _1313;
        else
            g_ph <= _215;
    end
    assign _2070 = g_ph < _2055;
    assign _2000 = _1599[7:7];
    assign _1999 = _1599[6:6];
    assign _1998 = _1599[5:5];
    assign _1997 = _1599[4:4];
    assign _1996 = _1599[3:3];
    assign _1995 = _1599[2:2];
    assign _1994 = _1599[1:1];
    assign _1993 = _1599[0:0];
    always @* begin
        case (_1934)
        0:
            _2001 <= _1993;
        1:
            _2001 <= _1994;
        2:
            _2001 <= _1995;
        3:
            _2001 <= _1996;
        4:
            _2001 <= _1997;
        5:
            _2001 <= _1998;
        6:
            _2001 <= _1999;
        default:
            _2001 <= _2000;
        endcase
    end
    always @(posedge _349) begin
        if (_347)
            _2004 <= _1206;
        else
            _2004 <= _2001;
    end
    assign _2005 = _2004 == _1946;
    assign _2024 = ~ g_hoff;
    assign _2025 = _2024 & _2005;
    assign _2073 = _2025 ? _2072 : _2070;
    assign _2064 = _2029[17:0];
    assign _2062 = _2029[18:18];
    assign _2063 = ~ _2062;
    assign _2065 = { _2063,
                     _2064 };
    assign _2060 = _2057[17:0];
    assign _2051 = _1973[15:1];
    assign _2052 = { _1206,
                     _2051 };
    always @(posedge _349) begin
        if (_347)
            _2055 <= _1313;
        else
            _2055 <= _2052;
    end
    assign _2057 = { gnd,
                     _2055,
                     _1413 };
    assign _2058 = _2057[18:18];
    assign _2059 = ~ _2058;
    assign _2061 = { _2059,
                     _2060 };
    assign _2066 = _2061 < _2065;
    assign _5630 = _2066 | _2073;
    assign _5631 = _2049 & _5630;
    assign _5636 = _5631 ? _5635 : _5634;
    assign _5638 = _3834 ? _1206 : _5636;
    assign _216 = _5638;
    always @(posedge _349) begin
        if (_347)
            g_hoff <= _1206;
        else
            g_hoff <= _216;
    end
    assign _2007 = g_hoff & _2006;
    assign _2023 = _2007 ? _2022 : _2021;
    assign _2029 = { _2023,
                     _2028,
                     vdd };
    assign _2030 = _2029[18:18];
    assign _2031 = ~ _2030;
    assign _2033 = { _2031,
                     _2032 };
    assign _1988 = _1985[17:0];
    assign _1981 = { _1214,
                     _1973 };
    assign _5646 = _285[0:0];
    assign _5647 = ~ _5646;
    assign _5642 = _1470[4:0];
    assign _5644 = _5642 == _2831;
    assign _5639 = _1470[5:5];
    assign _5641 = _5639 == _1206;
    assign _5645 = _5641 & _5644;
    assign _5648 = _5645 & _5647;
    assign _5649 = _5648 ? _1400 : _1972;
    assign _5650 = _4013 ? _5649 : _1972;
    assign _217 = _5650;
    always @(posedge _349) begin
        if (_347)
            _1972 <= _1422;
        else
            _1972 <= _217;
    end
    assign _5658 = _285[0:0];
    assign _5659 = ~ _5658;
    assign _5654 = _1470[4:0];
    assign _5656 = _5654 == _2837;
    assign _5651 = _1470[5:5];
    assign _5653 = _5651 == _1206;
    assign _5657 = _5653 & _5656;
    assign _5660 = _5657 & _5659;
    assign _5661 = _5660 ? _1400 : _1969;
    assign _5662 = _4013 ? _5661 : _1969;
    assign _218 = _5662;
    always @(posedge _349) begin
        if (_347)
            _1969 <= _1422;
        else
            _1969 <= _218;
    end
    assign _1973 = { _1969,
                     _1972 };
    assign _1974 = _1973[15:1];
    assign _1975 = { _1206,
                     _1974 };
    assign _1976 = { _1214,
                     _1975 };
    assign _1977 = _1976[16:0];
    assign _1979 = { _1977,
                     _2509 };
    assign _1982 = _1979 - _1981;
    always @(posedge _349) begin
        if (_347)
            _1985 <= _1648;
        else
            _1985 <= _1982;
    end
    assign _1986 = _1985[18:18];
    assign _1987 = ~ _1986;
    assign _1989 = { _1987,
                     _1988 };
    assign _2034 = _1989 < _2033;
    assign _2048 = _2034 & _2047;
    assign _750 = g_mode_0 == _1472;
    assign _1963 = _1924 | _750;
    assign _1962 = _1953 & _1958;
    assign _1964 = _1962 & _1963;
    assign _2049 = _1964 & _2048;
    assign _2067 = _2049 & _2066;
    assign _2069 = _2067 & _2068;
    assign _2192 = ~ _2069;
    assign _2194 = _2192 & _2193;
    assign _2197 = _2194 & _2196;
    assign _1956 = _1927[4:3];
    assign _1958 = _1956 == _1414;
    assign _1959 = ~ _1958;
    assign _1960 = _1955 | _1959;
    assign _1952 = ~ _1930;
    always @(posedge _349) begin
        if (_347)
            _1949 <= _1206;
        else
            _1949 <= _1946;
    end
    assign _1942 = _376[7:7];
    assign _1941 = _376[6:6];
    assign _1940 = _376[5:5];
    assign _1939 = _376[4:4];
    assign _1938 = _376[3:3];
    assign _1937 = _376[2:2];
    assign _1936 = _376[1:1];
    assign _1935 = _376[0:0];
    assign _5670 = _285[0:0];
    assign _5671 = ~ _5670;
    assign _5666 = _1470[4:0];
    assign _5668 = _5666 == _2855;
    assign _5663 = _1470[5:5];
    assign _5665 = _5663 == _1206;
    assign _5669 = _5665 & _5668;
    assign _5672 = _5669 & _5671;
    assign _5673 = _5672 ? _1400 : _1933;
    assign _5674 = _4013 ? _5673 : _1933;
    assign _219 = _5674;
    always @(posedge _349) begin
        if (_347)
            _1933 <= _1422;
        else
            _1933 <= _219;
    end
    assign _1934 = _1933[5:3];
    always @* begin
        case (_1934)
        0:
            _1943 <= _1935;
        1:
            _1943 <= _1936;
        2:
            _1943 <= _1937;
        3:
            _1943 <= _1938;
        4:
            _1943 <= _1939;
        5:
            _1943 <= _1940;
        6:
            _1943 <= _1941;
        default:
            _1943 <= _1942;
        endcase
    end
    always @(posedge _349) begin
        if (_347)
            _1946 <= _1206;
        else
            _1946 <= _1943;
    end
    assign _1950 = _1946 ^ _1949;
    assign _1951 = _1928 & _1950;
    assign _1953 = _1951 & _1952;
    assign _1961 = _1953 & _1960;
    assign _2198 = _1961 ? vdd : _2197;
    assign _1930 = _1927[1:1];
    assign _2199 = _1930 ? _2120 : _2198;
    assign _2190 = ~ _1928;
    assign _5913 = ~ _2263;
    assign _2416 = f_pkt_tx_req0 | _2415;
    assign _5745 = _1858 == _1414;
    assign _5746 = f_rmw_go & _5745;
    assign _5742 = ~ _5721;
    assign _5743 = f_pkt_gh & _5742;
    assign _5747 = _5743 | _5746;
    assign _5749 = _5747 ? _1206 : _2453;
    assign _1521 = ~ f_sweeping;
    assign _5700 = 12'b000000000001;
    assign _5701 = _5684 + _5700;
    assign _5702 = _5699 ? _5701 : _5690;
    assign _5703 = _3921 ? _5702 : _5690;
    assign _5689 = _5687 + _5700;
    assign _5690 = _5681 ? _5689 : _5684;
    assign _5704 = _3916 ? _5703 : _5690;
    assign _220 = _5704;
    always @(posedge _349) begin
        if (_347)
            _5684 <= _1429;
        else
            _5684 <= _220;
    end
    assign _5708 = _5699 ? _5684 : _5707;
    assign _5709 = _3921 ? _5708 : _5707;
    assign _5685 = _1470[15:8];
    assign _5686 = { _5685,
                     _1400 };
    assign _5687 = _5686[11:0];
    assign _5705 = _1470[11:0];
    assign _5706 = _1495 ? _5705 : _1508;
    assign _5707 = _5681 ? _5687 : _5706;
    assign _5710 = _3916 ? _5709 : _5707;
    assign _221 = _5710;
    always @(posedge _349) begin
        if (_347)
            _1508 <= _1429;
        else
            _1508 <= _221;
    end
    assign _1509 = { gnd,
                     _1508 };
    assign _1515 = _1509 < _1514;
    assign _1516 = _1505 & _1515;
    assign _5716 = _5699 ? _1206 : _5714;
    assign _5717 = _3921 ? _5716 : _5714;
    assign _5712 = _1495 ? _3806 : _1505;
    assign _5714 = _5681 ? _1206 : _5712;
    assign _5718 = _3916 ? _5717 : _5714;
    assign _222 = _5718;
    always @(posedge _349) begin
        if (_347)
            _1505 <= _1206;
        else
            _1505 <= _222;
    end
    assign _5722 = _1522 ? _1505 : _5721;
    assign _223 = _5722;
    always @(posedge _349) begin
        if (_347)
            _5721 <= _1206;
        else
            _5721 <= _223;
    end
    assign _5723 = ~ _5721;
    assign _5724 = f_pkt_gh & _5723;
    assign _224 = _5724;
    always @(posedge _349) begin
        if (_347)
            _2783 <= _1206;
        else
            _2783 <= _224;
    end
    assign _5725 = _2453 | _2783;
    assign _225 = _5725;
    assign _1517 = _225 | _1516;
    assign _1518 = _1502 & _1517;
    assign _1519 = ~ _1518;
    assign _5729 = _1376 ? _1206 : _5727;
    assign _5730 = _3921 ? _5729 : _5727;
    assign _5727 = _5681 ? _3806 : _5697;
    assign _5731 = _3916 ? _5730 : _5727;
    assign _226 = _5731;
    always @(posedge _349) begin
        if (_347)
            _5697 <= _1206;
        else
            _5697 <= _226;
    end
    assign _5698 = ~ _5697;
    assign _5693 = _1384 == _3560;
    assign _5691 = _1376 & _1381;
    assign _5694 = _5691 & _5693;
    assign _5699 = _5694 & _5698;
    assign _5738 = _5699 ? _3806 : _5736;
    assign _5739 = _3921 ? _5738 : _5736;
    assign _1494 = _1384 == _3560;
    assign _1495 = _1383 & _1494;
    assign _5734 = _1495 ? _3806 : _1206;
    assign _5680 = _1384 == _3560;
    assign _5676 = _1374 == _1414;
    assign _5677 = _1371 & _5676;
    assign _5678 = _5677 & _1381;
    assign _5681 = _5678 & _5680;
    assign _5736 = _5681 ? _3806 : _5734;
    assign _5740 = _3916 ? _5739 : _5736;
    assign _227 = _5740;
    always @(posedge _349) begin
        if (_347)
            _1502 <= _1206;
        else
            _1502 <= _227;
    end
    assign _1520 = _1502 & _1519;
    assign _1522 = _1520 & _1521;
    assign _5751 = _1522 ? _3806 : _5749;
    assign _5753 = f_spec_we ? _1206 : _5751;
    assign _228 = _5753;
    always @(posedge _349) begin
        if (_347)
            _2453 <= _1206;
        else
            _2453 <= _228;
    end
    assign _2448 = f_pkt_tx_req1 | _2441;
    assign _2449 = ~ _2448;
    assign _2445 = f_pkt_tx_req0 | _2415;
    assign _2446 = ~ _2445;
    assign _2447 = _2394 & _2446;
    assign _2450 = _2447 & _2449;
    assign f_pkt_gh = _2450 & _2453;
    assign _5893 = f_pkt_gh & _5721;
    assign _5891 = f_pkt_g1 & _2441;
    assign _5885 = f_pkt_wr0 ? _1206 : f_pkt_wv0;
    assign _2440 = _1791 & _1532;
    assign _2441 = _2440 & f_pkt_wv1;
    assign _1887 = f_pkt_addr1 < _1514;
    assign _1888 = ~ _1887;
    assign _1882 = { gnd,
                     _1866 };
    assign _5761 = _285[1:1];
    assign _5762 = ~ _5761;
    assign _5757 = _1470[4:0];
    assign _5759 = _5757 == _2975;
    assign _5754 = _1470[5:5];
    assign _5756 = _5754 == _3806;
    assign _5760 = _5756 & _5759;
    assign _5763 = _5760 & _5762;
    assign _5764 = _5763 ? _1400 : _1878;
    assign _5765 = _4013 ? _5764 : _1878;
    assign _229 = _5765;
    always @(posedge _349) begin
        if (_347)
            _1878 <= _1422;
        else
            _1878 <= _229;
    end
    assign _5773 = _285[1:1];
    assign _5774 = ~ _5773;
    assign _5769 = _1470[4:0];
    assign _5771 = _5769 == _2981;
    assign _5766 = _1470[5:5];
    assign _5768 = _5766 == _3806;
    assign _5772 = _5768 & _5771;
    assign _5775 = _5772 & _5774;
    assign _5776 = _5775 ? _1400 : _1875;
    assign _5777 = _4013 ? _5776 : _1875;
    assign _230 = _5777;
    always @(posedge _349) begin
        if (_347)
            _1875 <= _1422;
        else
            _1875 <= _230;
    end
    assign _1879 = { _1875,
                     _1878 };
    assign _1880 = _1879[11:0];
    assign _1881 = { gnd,
                     _1880 };
    assign f_pkt_addr1 = _1881 + _1882;
    assign _1884 = f_pkt_addr1[12:12];
    assign _1885 = ~ _1884;
    assign _5785 = _285[1:1];
    assign _5786 = ~ _5785;
    assign _5781 = _1470[4:0];
    assign _5783 = _5781 == _2987;
    assign _5778 = _1470[5:5];
    assign _5780 = _5778 == _3806;
    assign _5784 = _5780 & _5783;
    assign _5787 = _5784 & _5786;
    assign _5788 = _5787 ? _1400 : _1869;
    assign _5789 = _4013 ? _5788 : _1869;
    assign _231 = _5789;
    always @(posedge _349) begin
        if (_347)
            _1869 <= _1422;
        else
            _1869 <= _231;
    end
    assign _1870 = { _1790,
                     _1869 };
    assign _1871 = _1870[11:0];
    assign _5803 = _1866 + _5700;
    assign _5800 = _1866 + _5700;
    assign _5798 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5801 = _5798 ? _5800 : _1866;
    assign _1860 = _1858 == _1413;
    assign f_pkt_wr1 = f_rmw_go & _1860;
    assign _5791 = f_pkt_wr1 ? _1206 : f_pkt_wv1;
    assign _5793 = f_pkt_acc1 ? _3806 : _5791;
    assign _5795 = f_spec_we ? _1206 : _5793;
    assign _232 = _5795;
    always @(posedge _349) begin
        if (_347)
            f_pkt_wv1 <= _1206;
        else
            f_pkt_wv1 <= _232;
    end
    assign _1839 = ~ f_pkt_wv1;
    assign _1862 = _1839 | f_pkt_wr1;
    assign _1834 = _1791 & _1532;
    assign _1828 = ~ _1784;
    assign _1822 = g_bitpos_0 + _3524;
    assign _1817 = ~ _1742;
    assign g_tx_bit_0 = _1807 & _1815;
    assign _1818 = g_tx_bit_0 & _1817;
    assign _1819 = _1818 & g_data_left_0;
    assign _1820 = _1778 | _1819;
    assign _1823 = _1820 ? _1822 : g_bitpos_0;
    assign _1825 = _1823 == _1214;
    assign _1826 = ~ _1825;
    assign _1787 = _1786 & _1532;
    assign _1827 = _1787 & _1826;
    assign _1829 = _1827 & _1828;
    always @(posedge _349) begin
        if (_347)
            _1832 <= _1206;
        else
            _1832 <= _1829;
    end
    assign _1783 = g_bitpos_0 == _3560;
    assign _1784 = _1778 & _1783;
    assign _1833 = _1784 | _1832;
    assign f_pkt_push1 = _1833 & _1834;
    assign _1863 = f_pkt_push1 & _1862;
    assign f_pkt_acc1 = _1863 & _1889;
    assign _5804 = f_pkt_acc1 ? _5803 : _5801;
    assign _5806 = _5797 ? _1429 : _5804;
    assign _233 = _5806;
    always @(posedge _349) begin
        if (_347)
            _1866 <= _1429;
        else
            _1866 <= _233;
    end
    assign _1872 = _1866 < _1871;
    assign _1886 = _1872 & _1885;
    assign _1889 = _1886 & _1888;
    assign _5813 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5815 = _5797 ? _1206 : _5813;
    assign _5817 = _5812 ? _1206 : _5815;
    assign _234 = _5817;
    always @(posedge _349) begin
        if (_347)
            _2436 <= _1206;
        else
            _2436 <= _234;
    end
    assign _2437 = ~ _2436;
    assign _2432 = ~ _2431;
    assign _5819 = _5797 ? _3806 : _2425;
    assign _5821 = _5812 ? _1206 : _5819;
    assign _235 = _5821;
    always @(posedge _349) begin
        if (_347)
            _2425 <= _1206;
        else
            _2425 <= _235;
    end
    assign _2421 = ~ _1532;
    assign _2422 = _1791 & _2421;
    assign _2426 = _2422 & _2425;
    assign _2428 = _2426 & _2427;
    assign _2433 = _2428 & _2432;
    assign _2438 = _2433 & _2437;
    assign f_pkt_tx_req1 = _2438 & _1889;
    assign _2442 = f_pkt_tx_req1 | _2441;
    assign _2261 = f_pkt_addr0 < _1514;
    assign _2262 = ~ _2261;
    assign _2256 = { gnd,
                     _2240 };
    assign _5829 = _285[0:0];
    assign _5830 = ~ _5829;
    assign _5825 = _1470[4:0];
    assign _5827 = _5825 == _2975;
    assign _5822 = _1470[5:5];
    assign _5824 = _5822 == _1206;
    assign _5828 = _5824 & _5827;
    assign _5831 = _5828 & _5830;
    assign _5832 = _5831 ? _1400 : _2252;
    assign _5833 = _4013 ? _5832 : _2252;
    assign _236 = _5833;
    always @(posedge _349) begin
        if (_347)
            _2252 <= _1422;
        else
            _2252 <= _236;
    end
    assign _5841 = _285[0:0];
    assign _5842 = ~ _5841;
    assign _5837 = _1470[4:0];
    assign _5839 = _5837 == _2981;
    assign _5834 = _1470[5:5];
    assign _5836 = _5834 == _1206;
    assign _5840 = _5836 & _5839;
    assign _5843 = _5840 & _5842;
    assign _5844 = _5843 ? _1400 : _2249;
    assign _5845 = _4013 ? _5844 : _2249;
    assign _237 = _5845;
    always @(posedge _349) begin
        if (_347)
            _2249 <= _1422;
        else
            _2249 <= _237;
    end
    assign _2253 = { _2249,
                     _2252 };
    assign _2254 = _2253[11:0];
    assign _2255 = { gnd,
                     _2254 };
    assign f_pkt_addr0 = _2255 + _2256;
    assign _2258 = f_pkt_addr0[12:12];
    assign _2259 = ~ _2258;
    assign _5853 = _285[0:0];
    assign _5854 = ~ _5853;
    assign _5849 = _1470[4:0];
    assign _5851 = _5849 == _2987;
    assign _5846 = _1470[5:5];
    assign _5848 = _5846 == _1206;
    assign _5852 = _5848 & _5851;
    assign _5855 = _5852 & _5854;
    assign _5856 = _5855 ? _1400 : _2243;
    assign _5857 = _4013 ? _5856 : _2243;
    assign _238 = _5857;
    always @(posedge _349) begin
        if (_347)
            _2243 <= _1422;
        else
            _2243 <= _238;
    end
    assign _2244 = { _2183,
                     _2243 };
    assign _2245 = _2244[11:0];
    assign _5865 = _2240 + _5700;
    assign _5862 = _2240 + _5700;
    assign _5860 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5863 = _5860 ? _5862 : _2240;
    assign _5866 = f_pkt_acc0 ? _5865 : _5863;
    assign _5868 = _5859 ? _1429 : _5866;
    assign _239 = _5868;
    always @(posedge _349) begin
        if (_347)
            _2240 <= _1429;
        else
            _2240 <= _239;
    end
    assign _2246 = _2240 < _2245;
    assign _2260 = _2246 & _2259;
    assign _2263 = _2260 & _2262;
    assign _2411 = ~ _2410;
    assign _2406 = ~ _2405;
    assign _2401 = _1955 | _1924;
    assign _5876 = _5859 ? _3806 : _2399;
    assign _5878 = _5874 ? _1206 : _5876;
    assign _240 = _5878;
    always @(posedge _349) begin
        if (_347)
            _2399 <= _1206;
        else
            _2399 <= _240;
    end
    assign _2395 = ~ _1928;
    assign _2396 = _2184 & _2395;
    assign _2400 = _2396 & _2399;
    assign _2402 = _2400 & _2401;
    assign _2407 = _2402 & _2406;
    assign _2412 = _2407 & _2411;
    assign f_pkt_tx_req0 = _2412 & _2263;
    assign _2418 = f_pkt_tx_req0 | _2415;
    assign _2419 = ~ _2418;
    assign _2420 = _2394 & _2419;
    assign f_pkt_g1 = _2420 & _2442;
    assign _5881 = f_pkt_g1 ? _1413 : _1414;
    assign _5883 = f_pkt_g0 ? _2509 : _5881;
    assign _241 = _5883;
    always @(posedge _349) begin
        if (_347)
            _1858 <= _2509;
        else
            _1858 <= _241;
    end
    assign _2234 = _1858 == _2509;
    assign _1854 = ~ _1853;
    assign f_rmw_go = _1842 & _1854;
    assign f_pkt_wr0 = f_rmw_go & _2234;
    assign _2232 = ~ f_pkt_wv0;
    assign _2236 = _2232 | f_pkt_wr0;
    assign _2227 = _2184 & _1928;
    assign f_pkt_push0 = _2226 & _2227;
    assign _2237 = f_pkt_push0 & _2236;
    assign f_pkt_acc0 = _2237 & _2263;
    assign _5887 = f_pkt_acc0 ? _3806 : _5885;
    assign _5889 = f_spec_we ? _1206 : _5887;
    assign _242 = _5889;
    always @(posedge _349) begin
        if (_347)
            f_pkt_wv0 <= _1206;
        else
            f_pkt_wv0 <= _242;
    end
    assign _2414 = _2184 & _1928;
    assign _2415 = _2414 & f_pkt_wv0;
    assign _5890 = f_pkt_g0 & _2415;
    assign _5892 = _5890 | _5891;
    assign _5894 = _5892 | _5893;
    assign _5896 = f_spec_we ? _1206 : _5894;
    assign _243 = _5896;
    always @(posedge _349) begin
        if (_347)
            _1842 <= _1206;
        else
            _1842 <= _243;
    end
    assign _2393 = ~ _1842;
    assign _1844 = f_beat < _3542;
    assign f_fetch_rd = f_in_fetch & _1844;
    assign _1846 = f_fetch_rd | f_sweeping;
    assign _1853 = _1846 | f_store_we;
    assign _2392 = ~ _1853;
    assign _2394 = _2392 & _2393;
    assign f_pkt_g0 = _2394 & _2416;
    assign _5897 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5899 = _5859 ? _1206 : _5897;
    assign _5901 = _5874 ? _1206 : _5899;
    assign _244 = _5901;
    always @(posedge _349) begin
        if (_347)
            _2410 <= _1206;
        else
            _2410 <= _244;
    end
    assign _5906 = _2410 ? _3806 : _2405;
    assign _5902 = ~ _1928;
    assign _5903 = _2184 & _5902;
    assign _5904 = _5903 & _3780;
    assign _5908 = _5904 ? _1206 : _5906;
    assign _5859 = _287 == _3524;
    assign _5910 = _5859 ? _1206 : _5908;
    assign _5872 = _287 == _3542;
    assign _5870 = _287 == _3530;
    assign _5873 = _5870 | _5872;
    assign _5874 = _5873 | _2504;
    assign _5912 = _5874 ? _1206 : _5910;
    assign _245 = _5912;
    always @(posedge _349) begin
        if (_347)
            _2405 <= _1206;
        else
            _2405 <= _245;
    end
    assign _5914 = _2405 | _5913;
    assign _246 = _5914;
    assign _2185 = ~ _1928;
    assign _5922 = _285[0:0];
    assign _5923 = ~ _5922;
    assign _5918 = _1470[4:0];
    assign _5920 = _5918 == _2993;
    assign _5915 = _1470[5:5];
    assign _5917 = _5915 == _1206;
    assign _5921 = _5917 & _5920;
    assign _5924 = _5921 & _5923;
    assign _5925 = _5924 ? _1400 : _2183;
    assign _5926 = _4013 ? _5925 : _2183;
    assign _247 = _5926;
    always @(posedge _349) begin
        if (_347)
            _2183 <= _1422;
        else
            _2183 <= _247;
    end
    assign _2184 = _2183[7:7];
    assign _2186 = _2184 & _2185;
    assign _1955 = g_mode_0 == _1413;
    assign _2187 = _1955 & _2186;
    assign _2188 = _2187 & _246;
    assign _2189 = _1924 | _2188;
    assign _2191 = _2189 & _2190;
    assign _2200 = _2191 & _2199;
    assign _3774 = _2200 & _3773;
    assign _3780 = _3774 & _3779;
    assign _3784 = _3780 & _3783;
    assign _3801 = _3784 | _3800;
    assign _3766 = _3762 == _1414;
    assign _3764 = _3762 == _1413;
    assign _3767 = _3764 | _3766;
    assign _5927 = f_act_en & _3767;
    assign _5928 = _5927 | _3801;
    assign _248 = _5928;
    assign _5930 = _248 & _5929;
    assign _5933 = _5930 ? _5932 : _4510;
    assign _249 = _5933;
    always @(posedge _349) begin
        if (_347)
            _4510 <= _2831;
        else
            _4510 <= _249;
    end
    always @* begin
        case (_4510)
        0:
            _4715 <= _4528;
        1:
            _4715 <= _4534;
        2:
            _4715 <= _4540;
        3:
            _4715 <= _4546;
        4:
            _4715 <= _4552;
        5:
            _4715 <= _4558;
        6:
            _4715 <= _4564;
        7:
            _4715 <= _4570;
        8:
            _4715 <= _4576;
        9:
            _4715 <= _4582;
        10:
            _4715 <= _4588;
        11:
            _4715 <= _4594;
        12:
            _4715 <= _4600;
        13:
            _4715 <= _4606;
        14:
            _4715 <= _4612;
        15:
            _4715 <= _4618;
        16:
            _4715 <= _4624;
        17:
            _4715 <= _4630;
        18:
            _4715 <= _4636;
        19:
            _4715 <= _4642;
        20:
            _4715 <= _4648;
        21:
            _4715 <= _4654;
        22:
            _4715 <= _4660;
        23:
            _4715 <= _4666;
        24:
            _4715 <= _4672;
        25:
            _4715 <= _4678;
        26:
            _4715 <= _4684;
        27:
            _4715 <= _4690;
        28:
            _4715 <= _4696;
        29:
            _4715 <= _4702;
        30:
            _4715 <= _4708;
        default:
            _4715 <= _4714;
        endcase
    end
    assign _4770 = ~ _1532;
    assign _4771 = _1791 & _4770;
    assign _4772 = _4771 ? _164 : _4715;
    assign _250 = _2431;
    assign _3793 = ~ _250;
    assign _3791 = ~ _1532;
    assign _3792 = _1791 & _3791;
    assign _3794 = _3792 ? _3793 : _722;
    assign _4774 = _3794 ? _1420 : _4772;
    assign _1918 = g_byte_0[7:1];
    assign _1919 = { _1916,
                     _1918 };
    assign _1898 = g_byte_0[6:0];
    assign _1917 = { _1898,
                     _1916 };
    assign _1920 = _1897 ? _1919 : _1917;
    assign _5938 = _1778 ? _1920 : _5937;
    assign _5939 = _1765 ? _5938 : _5937;
    assign _5940 = _1743 ? _5939 : _5937;
    assign _5941 = _3903 ? _5937 : _5940;
    assign _5934 = g_data_left_0 ? _4775 : g_byte_0;
    assign _5935 = _1742 ? g_byte_0 : _5934;
    assign _5936 = _1815 ? _5935 : g_byte_0;
    assign _5937 = _1807 ? _5936 : g_byte_0;
    assign _5942 = _1729 ? _5941 : _5937;
    assign _251 = _5942;
    always @(posedge _349) begin
        if (_347)
            g_byte_0 <= _1422;
        else
            g_byte_0 <= _251;
    end
    assign _4775 = _3789 ? _4774 : g_byte_0;
    assign _4776 = _4775[0:0];
    assign _4784 = { _4776,
                     _4777,
                     _4778,
                     _4779,
                     _4780,
                     _4781,
                     _4782,
                     _4783 };
    assign _1897 = _1531[5:5];
    assign _4785 = _1897 ? _4775 : _4784;
    assign _4786 = _4785[0:0];
    assign _5950 = g_bitpos_0 + _3524;
    assign _1774 = _1773[5:0];
    assign _1770 = g_cnt_0[5:0];
    assign _1775 = _1770 < _1774;
    assign _1776 = ~ _1775;
    assign _1766 = g_cnt_0[15:6];
    assign _1768 = _1766 == _1218;
    assign _1769 = ~ _1768;
    assign _1777 = _1769 | _1776;
    assign _1778 = _1765 & _1777;
    assign _5951 = _1778 ? _5950 : _5948;
    assign _5952 = _1765 ? _5951 : _5948;
    assign _5953 = _1743 ? _5952 : _5948;
    assign _5954 = _3903 ? _5948 : _5953;
    assign _5944 = g_bitpos_0 + _3524;
    assign _5945 = g_data_left_0 ? _5944 : g_bitpos_0;
    assign _5946 = _1742 ? g_bitpos_0 : _5945;
    assign _5947 = _1815 ? _5946 : g_bitpos_0;
    assign _5948 = _1807 ? _5947 : g_bitpos_0;
    assign _5955 = _1729 ? _5954 : _5948;
    assign _5957 = _3873 ? _1214 : _5955;
    assign _252 = _5957;
    always @(posedge _349) begin
        if (_347)
            g_bitpos_0 <= _1214;
        else
            g_bitpos_0 <= _252;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4794 <= _4786;
        1:
            _4794 <= _4787;
        2:
            _4794 <= _4788;
        3:
            _4794 <= _4789;
        4:
            _4794 <= _4790;
        5:
            _4794 <= _4791;
        6:
            _4794 <= _4792;
        default:
            _4794 <= _4793;
        endcase
    end
    assign _4292 = _1531[7:7];
    assign _5968 = _285[1:1];
    assign _5969 = ~ _5968;
    assign _5964 = _1470[4:0];
    assign _5966 = _5964 == _2903;
    assign _5961 = _1470[5:5];
    assign _5963 = _5961 == _3806;
    assign _5967 = _5963 & _5966;
    assign _5970 = _5967 & _5969;
    assign _5971 = _5970 ? _1400 : _5960;
    assign _5972 = _4013 ? _5971 : _5960;
    assign _253 = _5972;
    always @(posedge _349) begin
        if (_347)
            _5960 <= _1422;
        else
            _5960 <= _253;
    end
    assign _5983 = _285[1:1];
    assign _5984 = ~ _5983;
    assign _5979 = _1470[4:0];
    assign _5981 = _5979 == _2909;
    assign _5976 = _1470[5:5];
    assign _5978 = _5976 == _3806;
    assign _5982 = _5978 & _5981;
    assign _5985 = _5982 & _5984;
    assign _5986 = _5985 ? _1400 : _5975;
    assign _5987 = _4013 ? _5986 : _5975;
    assign _254 = _5987;
    always @(posedge _349) begin
        if (_347)
            _5975 <= _1422;
        else
            _5975 <= _254;
    end
    assign _5998 = _285[1:1];
    assign _5999 = ~ _5998;
    assign _5994 = _1470[4:0];
    assign _5996 = _5994 == _2915;
    assign _5991 = _1470[5:5];
    assign _5993 = _5991 == _3806;
    assign _5997 = _5993 & _5996;
    assign _6000 = _5997 & _5999;
    assign _6001 = _6000 ? _1400 : _5990;
    assign _6002 = _4013 ? _6001 : _5990;
    assign _255 = _6002;
    always @(posedge _349) begin
        if (_347)
            _5990 <= _1422;
        else
            _5990 <= _255;
    end
    assign _6013 = _285[1:1];
    assign _6014 = ~ _6013;
    assign _6009 = _1470[4:0];
    assign _6011 = _6009 == _2921;
    assign _6006 = _1470[5:5];
    assign _6008 = _6006 == _3806;
    assign _6012 = _6008 & _6011;
    assign _6015 = _6012 & _6014;
    assign _6016 = _6015 ? _1400 : _6005;
    assign _6017 = _4013 ? _6016 : _6005;
    assign _256 = _6017;
    always @(posedge _349) begin
        if (_347)
            _6005 <= _1422;
        else
            _6005 <= _256;
    end
    assign _6178 = { _6005,
                     _5990,
                     _5975,
                     _5960 };
    assign _6171 = g_crc_0[30:0];
    assign _6173 = { _6171,
                     _1206 };
    assign _6164 = g_crc_0[31:31];
    assign _6165 = _1916 ^ _6164;
    assign _6167 = _6165 ? _6144 : _1389;
    assign _6161 = g_crc_0[30:0];
    assign _6163 = { _6161,
                     _1206 };
    assign _6168 = _6163 ^ _6167;
    assign _6025 = _285[1:1];
    assign _6026 = ~ _6025;
    assign _6021 = _1470[4:0];
    assign _6023 = _6021 == _2963;
    assign _6018 = _1470[5:5];
    assign _6020 = _6018 == _3806;
    assign _6024 = _6020 & _6023;
    assign _6027 = _6024 & _6026;
    assign _6028 = _6027 ? _1400 : _4957;
    assign _6029 = _4013 ? _6028 : _4957;
    assign _257 = _6029;
    always @(posedge _349) begin
        if (_347)
            _4957 <= _1422;
        else
            _4957 <= _257;
    end
    assign _4958 = _4957[5:0];
    assign _6157 = g_cnt_0[5:0];
    assign _6158 = _6157 < _4958;
    assign _6159 = ~ _6158;
    assign _6152 = g_cnt_0[15:6];
    assign _6154 = _6152 == _1218;
    assign _6155 = ~ _6154;
    assign _6037 = _285[1:1];
    assign _6038 = ~ _6037;
    assign _6033 = _1470[4:0];
    assign _6035 = _6033 == _2873;
    assign _6030 = _1470[5:5];
    assign _6032 = _6030 == _3806;
    assign _6036 = _6032 & _6035;
    assign _6039 = _6036 & _6038;
    assign _6040 = _6039 ? _1400 : _1773;
    assign _6041 = _4013 ? _6040 : _1773;
    assign _258 = _6041;
    always @(posedge _349) begin
        if (_347)
            _1773 <= _1422;
        else
            _1773 <= _258;
    end
    assign _4198 = _1773[6:6];
    assign _6151 = ~ _4198;
    assign _6156 = _6151 | _6155;
    assign _6160 = _6156 | _6159;
    assign _6169 = _6160 ? _6168 : _6150;
    assign _1744 = _1729 & _1743;
    assign _1765 = _1744 & g_data_left_0;
    assign _6170 = _1765 ? _6169 : _6150;
    assign _6052 = _285[1:1];
    assign _6053 = ~ _6052;
    assign _6048 = _1470[4:0];
    assign _6050 = _6048 == _2867;
    assign _6045 = _1470[5:5];
    assign _6047 = _6045 == _3806;
    assign _6051 = _6047 & _6050;
    assign _6054 = _6051 & _6053;
    assign _6055 = _6054 ? _1400 : _6044;
    assign _6056 = _4013 ? _6055 : _6044;
    assign _259 = _6056;
    always @(posedge _349) begin
        if (_347)
            _6044 <= _1422;
        else
            _6044 <= _259;
    end
    assign _6071 = _6044[5:0];
    assign _6066 = g_left_0 - _4311;
    assign _6067 = _4287 ? _6066 : _6064;
    assign _6068 = _1743 ? _6067 : _6064;
    assign _6069 = _3903 ? _6064 : _6068;
    assign _6060 = g_left_0 - _4311;
    assign _6061 = g_data_left_0 ? g_left_0 : _6060;
    assign _6062 = _1742 ? g_left_0 : _6061;
    assign _6063 = _1815 ? _6062 : g_left_0;
    assign _6064 = _1807 ? _6063 : g_left_0;
    assign _6070 = _1729 ? _6069 : _6064;
    assign _6072 = _6058 ? _6071 : _6070;
    assign _6074 = _3873 ? _2753 : _6072;
    assign _260 = _6074;
    always @(posedge _349) begin
        if (_347)
            g_left_0 <= _2753;
        else
            g_left_0 <= _260;
    end
    assign _1813 = g_left_0 == _2753;
    assign _1814 = ~ _1813;
    assign _4285 = ~ g_data_left_0;
    assign _4284 = _1729 & _1743;
    assign _4286 = _4284 & _4285;
    assign _4287 = _4286 & _1814;
    assign _6174 = _4287 ? _6173 : _6170;
    assign _1743 = ~ _1742;
    assign _6175 = _1743 ? _6174 : _6150;
    assign _6176 = _3903 ? _6150 : _6175;
    assign _6085 = _285[1:1];
    assign _6086 = ~ _6085;
    assign _6081 = _1470[4:0];
    assign _6083 = _6081 == _2879;
    assign _6078 = _1470[5:5];
    assign _6080 = _6078 == _3806;
    assign _6084 = _6080 & _6083;
    assign _6087 = _6084 & _6086;
    assign _6088 = _6087 ? _1400 : _6077;
    assign _6089 = _4013 ? _6088 : _6077;
    assign _261 = _6089;
    always @(posedge _349) begin
        if (_347)
            _6077 <= _1422;
        else
            _6077 <= _261;
    end
    assign _6100 = _285[1:1];
    assign _6101 = ~ _6100;
    assign _6096 = _1470[4:0];
    assign _6098 = _6096 == _2885;
    assign _6093 = _1470[5:5];
    assign _6095 = _6093 == _3806;
    assign _6099 = _6095 & _6098;
    assign _6102 = _6099 & _6101;
    assign _6103 = _6102 ? _1400 : _6092;
    assign _6104 = _4013 ? _6103 : _6092;
    assign _262 = _6104;
    always @(posedge _349) begin
        if (_347)
            _6092 <= _1422;
        else
            _6092 <= _262;
    end
    assign _6115 = _285[1:1];
    assign _6116 = ~ _6115;
    assign _6111 = _1470[4:0];
    assign _6113 = _6111 == _2891;
    assign _6108 = _1470[5:5];
    assign _6110 = _6108 == _3806;
    assign _6114 = _6110 & _6113;
    assign _6117 = _6114 & _6116;
    assign _6118 = _6117 ? _1400 : _6107;
    assign _6119 = _4013 ? _6118 : _6107;
    assign _263 = _6119;
    always @(posedge _349) begin
        if (_347)
            _6107 <= _1422;
        else
            _6107 <= _263;
    end
    assign _6130 = _285[1:1];
    assign _6131 = ~ _6130;
    assign _6126 = _1470[4:0];
    assign _6128 = _6126 == _2897;
    assign _6123 = _1470[5:5];
    assign _6125 = _6123 == _3806;
    assign _6129 = _6125 & _6128;
    assign _6132 = _6129 & _6131;
    assign _6133 = _6132 ? _1400 : _6122;
    assign _6134 = _4013 ? _6133 : _6122;
    assign _264 = _6134;
    always @(posedge _349) begin
        if (_347)
            _6122 <= _1422;
        else
            _6122 <= _264;
    end
    assign _6144 = { _6122,
                     _6107,
                     _6092,
                     _6077 };
    assign _6141 = g_crc_0[31:31];
    assign _6142 = _4796 ^ _6141;
    assign _6145 = _6142 ? _6144 : _1389;
    assign _6138 = g_crc_0[30:0];
    assign _6140 = { _6138,
                     _1206 };
    assign _6146 = _6140 ^ _6145;
    assign _6135 = g_crc_0[30:0];
    assign _6137 = { _6135,
                     _1206 };
    assign _6147 = g_data_left_0 ? _6146 : _6137;
    assign _6148 = _1742 ? g_crc_0 : _6147;
    assign _6149 = _1815 ? _6148 : g_crc_0;
    assign _6150 = _1807 ? _6149 : g_crc_0;
    assign _6177 = _1729 ? _6176 : _6150;
    assign _6179 = _3873 ? _6178 : _6177;
    assign _6181 = _3625 ? _1389 : _6179;
    assign _265 = _6181;
    always @(posedge _349) begin
        if (_347)
            g_crc_0 <= _1389;
        else
            g_crc_0 <= _265;
    end
    assign _4291 = g_crc_0[31:31];
    assign _4293 = _4291 ^ _4292;
    assign _4795 = g_data_left_0 ? _4794 : _4293;
    assign _4796 = _1742 ? _3900 : _4795;
    assign _6182 = _1815 ? _4796 : g_last_0;
    assign _6183 = _1807 ? _6182 : g_last_0;
    assign _6185 = _1729 ? _6184 : _6183;
    assign _6187 = _3873 ? _3806 : _6185;
    assign _266 = _6187;
    always @(posedge _349) begin
        if (_347)
            g_last_0 <= vdd;
        else
            g_last_0 <= _266;
    end
    assign _3899 = ~ g_last_0;
    assign _3896 = _1733 == _1413;
    assign _3900 = _3896 ? _3899 : gnd;
    assign _6189 = _1560 == _1413;
    assign _6190 = _6189 ? _1550 : g_prev_0;
    assign _6191 = _1729 ? _6190 : g_prev_0;
    assign _6193 = _3873 ? _3806 : _6191;
    assign _267 = _6193;
    always @(posedge _349) begin
        if (_347)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _267;
    end
    assign _1915 = _1550 == g_prev_0;
    assign _6194 = _1656 ? _1550 : _1911;
    assign _6195 = _1729 ? _1911 : _6194;
    assign _268 = _6195;
    always @(posedge _349) begin
        if (_347)
            _1911 <= _1206;
        else
            _1911 <= _268;
    end
    assign _1907 = ~ _1656;
    assign _6197 = _1656 ? _3806 : _1905;
    assign _6199 = _1729 ? _1206 : _6197;
    assign _6201 = _3873 ? _1206 : _6199;
    assign _269 = _6201;
    always @(posedge _349) begin
        if (_347)
            _1905 <= _1206;
        else
            _1905 <= _269;
    end
    assign _1901 = ~ _1534;
    assign _1902 = _1562 & _1901;
    assign _1906 = _1902 & _1905;
    assign _1908 = _1906 & _1907;
    assign _1912 = _1908 ? _1911 : _1550;
    assign _1900 = _1560 == _1413;
    assign _1916 = _1900 ? _1915 : _1912;
    assign _3901 = _1916 == _3900;
    assign _3902 = ~ _3901;
    assign _3903 = _1742 & _3902;
    assign _6212 = _3903 ? _6207 : _6211;
    assign _6203 = g_cnt_0 + _6691;
    assign _6204 = g_data_left_0 ? _6203 : g_cnt_0;
    assign _6205 = _1742 ? g_cnt_0 : _6204;
    assign _6206 = _1815 ? _6205 : g_cnt_0;
    assign _6207 = _1807 ? _6206 : g_cnt_0;
    assign _6213 = _1729 ? _6212 : _6207;
    assign _6215 = _3873 ? _1313 : _6213;
    assign _270 = _6215;
    always @(posedge _349) begin
        if (_347)
            g_cnt_0 <= _1313;
        else
            g_cnt_0 <= _270;
    end
    assign g_data_left_0 = g_cnt_0 < _1763;
    assign _1808 = _1742 | g_data_left_0;
    assign _1815 = _1808 | _1814;
    assign _6232 = _1815 ? _6231 : g_run_0;
    assign _6233 = _1807 ? _6232 : g_run_0;
    assign _6251 = _1729 ? _6250 : _6233;
    assign _6253 = _3873 ? _1214 : _6251;
    assign _271 = _6253;
    always @(posedge _349) begin
        if (_347)
            g_run_0 <= _1214;
        else
            g_run_0 <= _271;
    end
    assign _1741 = g_run_0 == _1740;
    assign _6261 = _285[1:1];
    assign _6262 = ~ _6261;
    assign _6257 = _1470[4:0];
    assign _6259 = _6257 == _2861;
    assign _6254 = _1470[5:5];
    assign _6256 = _6254 == _3806;
    assign _6260 = _6256 & _6259;
    assign _6263 = _6260 & _6262;
    assign _6264 = _6263 ? _1400 : _1732;
    assign _6265 = _4013 ? _6264 : _1732;
    assign _272 = _6265;
    always @(posedge _349) begin
        if (_347)
            _1732 <= _1422;
        else
            _1732 <= _272;
    end
    assign _1733 = _1732[1:0];
    assign _1735 = _1733 == _2509;
    assign _1736 = ~ _1735;
    assign _1742 = _1736 & _1741;
    assign _3785 = ~ _1742;
    assign _3786 = _3785 & g_data_left_0;
    assign _3789 = _3786 & _3788;
    assign _1725 = ~ _1719;
    assign _1726 = _1722 & _1725;
    always @(posedge _349) begin
        if (_347)
            _1722 <= _1206;
        else
            _1722 <= _1719;
    end
    assign _1723 = ~ _1722;
    assign _1715 = _376[7:7];
    assign _1714 = _376[6:6];
    assign _1713 = _376[5:5];
    assign _1712 = _376[4:4];
    assign _1711 = _376[3:3];
    assign _1710 = _376[2:2];
    assign _1709 = _376[1:1];
    assign _1708 = _376[0:0];
    assign _1707 = _1537[2:0];
    always @* begin
        case (_1707)
        0:
            _1716 <= _1708;
        1:
            _1716 <= _1709;
        2:
            _1716 <= _1710;
        3:
            _1716 <= _1711;
        4:
            _1716 <= _1712;
        5:
            _1716 <= _1713;
        6:
            _1716 <= _1714;
        default:
            _1716 <= _1715;
        endcase
    end
    always @(posedge _349) begin
        if (_347)
            _1719 <= _1206;
        else
            _1719 <= _1716;
    end
    assign _1724 = _1719 & _1723;
    assign _1706 = _1531[2:2];
    assign _1727 = _1706 ? _1726 : _1724;
    assign _1803 = g_ph_0 == _1313;
    assign _1681 = _1656 & _1680;
    assign _1682 = _1681 & g_hoff_0;
    assign _1800 = ~ _1682;
    assign _1799 = ~ _1676;
    assign _1801 = _1799 & _1800;
    assign _1804 = _1801 & _1803;
    assign _1805 = _1565 ? vdd : _1804;
    assign _1806 = _1534 ? _1727 : _1805;
    assign _1797 = ~ _1532;
    assign _1796 = _1528 | _1795;
    assign _1798 = _1796 & _1797;
    assign _1807 = _1798 & _1806;
    assign _3790 = _1807 & _3789;
    assign _3796 = _3790 & _3795;
    assign _6266 = ~ _1532;
    assign _6267 = _1791 & _6266;
    assign _6268 = _6267 & _3796;
    assign _6272 = _6268 ? _1206 : _6270;
    assign _5797 = _287 == _3548;
    assign _6274 = _5797 ? _1206 : _6272;
    assign _5810 = _287 == _3542;
    assign _5808 = _287 == _3554;
    assign _5811 = _5808 | _5810;
    assign _5812 = _5811 | _2504;
    assign _6276 = _5812 ? _1206 : _6274;
    assign _273 = _6276;
    always @(posedge _349) begin
        if (_347)
            _2431 <= _1206;
        else
            _2431 <= _273;
    end
    assign _6278 = _2431 | _6277;
    assign _274 = _6278;
    assign _1792 = ~ _1532;
    assign _6286 = _285[1:1];
    assign _6287 = ~ _6286;
    assign _6282 = _1470[4:0];
    assign _6284 = _6282 == _2993;
    assign _6279 = _1470[5:5];
    assign _6281 = _6279 == _3806;
    assign _6285 = _6281 & _6284;
    assign _6288 = _6285 & _6287;
    assign _6289 = _6288 ? _1400 : _1790;
    assign _6290 = _4013 ? _6289 : _1790;
    assign _275 = _6290;
    always @(posedge _349) begin
        if (_347)
            _1790 <= _1422;
        else
            _1790 <= _275;
    end
    assign _1791 = _1790[7:7];
    assign _1793 = _1791 & _1792;
    assign _1794 = _1559 & _1793;
    assign _1795 = _1794 & _274;
    assign _4839 = _1559 & _1557;
    assign _4838 = _1528 | _764;
    assign _4840 = _4838 | _4839;
    assign _4841 = _4840 | _1795;
    assign _4843 = _4841 & _4842;
    assign _6301 = _4843 ? _6300 : g_ph_0;
    assign _6303 = _3873 ? _1313 : _6301;
    assign _276 = _6303;
    always @(posedge _349) begin
        if (_347)
            g_ph_0 <= _1313;
        else
            g_ph_0 <= _276;
    end
    assign _1677 = g_ph_0 < _1662;
    assign _1607 = _1599[7:7];
    assign _1606 = _1599[6:6];
    assign _1605 = _1599[5:5];
    assign _1604 = _1599[4:4];
    assign _1603 = _1599[3:3];
    assign _1602 = _1599[2:2];
    assign _1601 = _1599[1:1];
    assign _278 = pins_hn;
    always @(posedge _349) begin
        if (_347)
            _1599 <= _1422;
        else
            _1599 <= _278;
    end
    assign _1600 = _1599[0:0];
    always @* begin
        case (_1538)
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
    always @(posedge _349) begin
        if (_347)
            _1611 <= _1206;
        else
            _1611 <= _1608;
    end
    assign _1612 = _1611 == _1550;
    assign _1631 = ~ g_hoff_0;
    assign _1632 = _1631 & _1612;
    assign _1680 = _1632 ? _1679 : _1677;
    assign _1671 = _1636[17:0];
    assign _1669 = _1636[18:18];
    assign _1670 = ~ _1669;
    assign _1672 = { _1670,
                     _1671 };
    assign _1667 = _1664[17:0];
    assign _1658 = _1577[15:1];
    assign _1659 = { _1206,
                     _1658 };
    always @(posedge _349) begin
        if (_347)
            _1662 <= _1313;
        else
            _1662 <= _1659;
    end
    assign _1664 = { gnd,
                     _1662,
                     _1413 };
    assign _1665 = _1664[18:18];
    assign _1666 = ~ _1665;
    assign _1668 = { _1666,
                     _1667 };
    assign _1673 = _1668 < _1672;
    assign _6304 = _1673 | _1680;
    assign _6305 = _1656 & _6304;
    assign _6310 = _6305 ? _6309 : _6308;
    assign _6312 = _3873 ? _1206 : _6310;
    assign _279 = _6312;
    always @(posedge _349) begin
        if (_347)
            g_hoff_0 <= _1206;
        else
            g_hoff_0 <= _279;
    end
    assign _1614 = g_hoff_0 & _1613;
    assign _1630 = _1614 ? _1629 : _1628;
    assign _1636 = { _1630,
                     _1635,
                     vdd };
    assign _1637 = _1636[18:18];
    assign _1638 = ~ _1637;
    assign _1640 = { _1638,
                     _1639 };
    assign _1592 = _1589[17:0];
    assign _1585 = { _1214,
                     _1577 };
    assign _6320 = _285[1:1];
    assign _6321 = ~ _6320;
    assign _6316 = _1470[4:0];
    assign _6318 = _6316 == _2831;
    assign _6313 = _1470[5:5];
    assign _6315 = _6313 == _3806;
    assign _6319 = _6315 & _6318;
    assign _6322 = _6319 & _6321;
    assign _6323 = _6322 ? _1400 : _1576;
    assign _6324 = _4013 ? _6323 : _1576;
    assign _280 = _6324;
    always @(posedge _349) begin
        if (_347)
            _1576 <= _1422;
        else
            _1576 <= _280;
    end
    assign _6332 = _285[1:1];
    assign _6333 = ~ _6332;
    assign _6328 = _1470[4:0];
    assign _6330 = _6328 == _2837;
    assign _6325 = _1470[5:5];
    assign _6327 = _6325 == _3806;
    assign _6331 = _6327 & _6330;
    assign _6334 = _6331 & _6333;
    assign _6335 = _6334 ? _1400 : _1573;
    assign _6336 = _4013 ? _6335 : _1573;
    assign _281 = _6336;
    always @(posedge _349) begin
        if (_347)
            _1573 <= _1422;
        else
            _1573 <= _281;
    end
    assign _1577 = { _1573,
                     _1576 };
    assign _1578 = _1577[15:1];
    assign _1579 = { _1206,
                     _1578 };
    assign _1580 = { _1214,
                     _1579 };
    assign _1581 = _1580[16:0];
    assign _1583 = { _1581,
                     _2509 };
    assign _1586 = _1583 - _1585;
    always @(posedge _349) begin
        if (_347)
            _1589 <= _1648;
        else
            _1589 <= _1586;
    end
    assign _1590 = _1589[18:18];
    assign _1591 = ~ _1590;
    assign _1593 = { _1591,
                     _1592 };
    assign _1641 = _1593 < _1640;
    assign _1655 = _1641 & _1654;
    assign _764 = g_mode == _1472;
    assign _1567 = _1528 | _764;
    assign _1566 = _1557 & _1562;
    assign _1568 = _1566 & _1567;
    assign _1656 = _1568 & _1655;
    assign _1674 = _1656 & _1673;
    assign _1676 = _1674 & _1675;
    assign _1702 = _1676 ? _1701 : _1700;
    assign _1560 = _1531[4:3];
    assign _1562 = _1560 == _1414;
    assign _1563 = ~ _1562;
    assign _1564 = _1559 | _1563;
    assign _1556 = ~ _1534;
    always @(posedge _349) begin
        if (_347)
            _1553 <= _1206;
        else
            _1553 <= _1550;
    end
    assign _1546 = _376[7:7];
    assign _1545 = _376[6:6];
    assign _1544 = _376[5:5];
    assign _1543 = _376[4:4];
    assign _1542 = _376[3:3];
    assign _1541 = _376[2:2];
    assign _1540 = _376[1:1];
    assign _1539 = _376[0:0];
    assign _6344 = _285[1:1];
    assign _6345 = ~ _6344;
    assign _6340 = _1470[4:0];
    assign _6342 = _6340 == _2855;
    assign _6337 = _1470[5:5];
    assign _6339 = _6337 == _3806;
    assign _6343 = _6339 & _6342;
    assign _6346 = _6343 & _6345;
    assign _6347 = _6346 ? _1400 : _1537;
    assign _6348 = _4013 ? _6347 : _1537;
    assign _282 = _6348;
    always @(posedge _349) begin
        if (_347)
            _1537 <= _1422;
        else
            _1537 <= _282;
    end
    assign _1538 = _1537[5:3];
    always @* begin
        case (_1538)
        0:
            _1547 <= _1539;
        1:
            _1547 <= _1540;
        2:
            _1547 <= _1541;
        3:
            _1547 <= _1542;
        4:
            _1547 <= _1543;
        5:
            _1547 <= _1544;
        6:
            _1547 <= _1545;
        default:
            _1547 <= _1546;
        endcase
    end
    always @(posedge _349) begin
        if (_347)
            _1550 <= _1206;
        else
            _1550 <= _1547;
    end
    assign _1554 = _1550 ^ _1553;
    assign _1555 = _1532 & _1554;
    assign _1557 = _1555 & _1556;
    assign _1565 = _1557 & _1564;
    assign _1705 = _1565 ? _1704 : _1702;
    assign _1534 = _1531[1:1];
    assign _1728 = _1534 ? _1727 : _1705;
    assign _6356 = _285[1:1];
    assign _6357 = ~ _6356;
    assign _6352 = _1470[4:0];
    assign _6354 = _6352 == _2849;
    assign _6349 = _1470[5:5];
    assign _6351 = _6349 == _3806;
    assign _6355 = _6351 & _6354;
    assign _6358 = _6355 & _6357;
    assign _6359 = _6358 ? _1400 : _1531;
    assign _6360 = _4013 ? _6359 : _1531;
    assign _283 = _6360;
    always @(posedge _349) begin
        if (_347)
            _1531 <= _1422;
        else
            _1531 <= _283;
    end
    assign _1532 = _1531[0:0];
    assign _1528 = g_mode == _1414;
    assign _1533 = _1528 & _1532;
    assign _1729 = _1533 & _1728;
    assign _6422 = _1729 ? _6421 : _6370;
    assign _1786 = _287 == _3554;
    assign _6424 = _1786 ? _2509 : _6422;
    assign _6058 = _287 == _3560;
    assign _6431 = _6058 ? _6430 : _6424;
    assign _3873 = _287 == _3548;
    assign _6438 = _3873 ? _6437 : _6431;
    assign _3624 = _287 == _3542;
    assign _3625 = _3624 | _2504;
    assign _6440 = _3625 ? _2509 : _6438;
    assign _284 = _6440;
    always @(posedge _349) begin
        if (_347)
            g_mode <= _2509;
        else
            g_mode <= _284;
    end
    assign _1559 = g_mode == _1413;
    assign _2427 = _1559 | _1528;
    assign _6441 = { _2427,
                     _2401 };
    assign _285 = _6441;
    assign _6449 = _285[0:0];
    assign _6450 = ~ _6449;
    assign _6445 = _1470[4:0];
    assign _6447 = _6445 == _2849;
    assign _6442 = _1470[5:5];
    assign _6444 = _6442 == _1206;
    assign _6448 = _6444 & _6447;
    assign _6451 = _6448 & _6450;
    assign _6452 = _6451 ? _1400 : _1927;
    assign _4012 = _1384 == _3554;
    assign _4013 = _1383 & _4012;
    assign _6453 = _4013 ? _6452 : _1927;
    assign _286 = _6453;
    always @(posedge _349) begin
        if (_347)
            _1927 <= _1422;
        else
            _1927 <= _286;
    end
    assign _1928 = _1927[0:0];
    assign _3835 = ~ _1928;
    assign _3836 = _1924 & _3835;
    assign _3838 = _3836 & _3837;
    assign _3840 = _3838 & _3839;
    assign _3844 = _3840 & _3843;
    assign _3845 = _3844 & _2121;
    assign _3848 = _3845 & _3847;
    assign _6467 = _3848 ? _2509 : _6465;
    assign _6519 = _2122 ? _6518 : _6467;
    assign _2179 = _287 == _3530;
    assign _6521 = _2179 ? _2509 : _6519;
    assign _5347 = _287 == _3536;
    assign _6528 = _5347 ? _6527 : _6521;
    assign _3834 = _287 == _3524;
    assign _6535 = _3834 ? _6534 : _6528;
    assign _2545 = _851[90:88];
    assign _2544 = _845[90:88];
    assign _2543 = _839[90:88];
    assign _2542 = _372[90:88];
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
    assign _2538 = _851[87:87];
    assign _2537 = _845[87:87];
    assign _2536 = _839[87:87];
    assign _2535 = _372[87:87];
    always @* begin
        case (f_winner)
        0:
            _2539 <= _2535;
        1:
            _2539 <= _2536;
        2:
            _2539 <= _2537;
        default:
            _2539 <= _2538;
        endcase
    end
    assign _6454 = ~ _2539;
    assign _6455 = _1330 & _6454;
    assign _6457 = _6455 ? _2546 : _1214;
    assign _287 = _6457;
    assign _3582 = _287 == _3542;
    assign _3583 = _3582 | _2504;
    assign _6537 = _3583 ? _2509 : _6535;
    assign _288 = _6537;
    always @(posedge _349) begin
        if (_347)
            g_mode_0 <= _2509;
        else
            g_mode_0 <= _288;
    end
    assign _1924 = g_mode_0 == _1414;
    assign _1929 = _1924 & _1928;
    assign _2122 = _1929 & _2121;
    assign _2137 = _2122 & _2136;
    assign _2158 = _2137 & g_data_left;
    assign _2171 = _2158 & _2170;
    assign _2177 = _2171 & _2176;
    assign _2226 = _2177 | _2225;
    assign _3575 = _2226 & _3574;
    assign _4483 = _3575 | _3618;
    assign _6540 = _1400[5:0];
    assign _6539 = _3730 == _2379;
    assign _6541 = _6539 ? _6540 : _1333;
    assign _6542 = _3728 ? _6541 : _1333;
    assign _289 = _6542;
    always @(posedge _349) begin
        if (_347)
            _1333 <= _2753;
        else
            _1333 <= _289;
    end
    assign _3576 = _1333[3:3];
    assign _4484 = _3576 & _4483;
    assign _290 = _4484;
    assign _4519 = _290 | _4518;
    assign _4521 = _4519 & _4520;
    assign _6543 = _4521 ^ _5930;
    assign _6549 = _6543 ? _6548 : _291;
    always @(posedge _349) begin
        if (_347)
            _6552 <= _2753;
        else
            _6552 <= _6549;
    end
    assign _291 = _6552;
    assign _722 = _291 == _2753;
    assign _6554 = _722 ? _1420 : _4715;
    assign _3761 = _463[28:27];
    assign _3759 = _851[95:94];
    assign _3758 = _845[95:94];
    assign _3757 = _839[95:94];
    assign _3756 = _372[95:94];
    always @* begin
        case (f_winner)
        0:
            _3760 <= _3756;
        1:
            _3760 <= _3757;
        2:
            _3760 <= _3758;
        default:
            _3760 <= _3759;
        endcase
    end
    assign _3762 = f_entry_now ? _3761 : _3760;
    always @* begin
        case (_3762)
        0:
            _6566 <= _715;
        1:
            _6566 <= _6554;
        2:
            _6566 <= _6563;
        default:
            _6566 <= _6565;
        endcase
    end
    assign _6567 = f_act_en ? _6566 : _715;
    assign _292 = _6567;
    always @(posedge _349) begin
        if (_347)
            _715 <= _1422;
        else
            _715 <= _292;
    end
    assign _716 = _715[0:0];
    assign _6578 = 8'b00001000;
    assign _6577 = 8'b00000111;
    assign _6576 = _710 - _3604;
    assign _6573 = _463[30:29];
    assign _851 = _371[511:400];
    assign _6571 = _851[99:98];
    assign _845 = _371[399:288];
    assign _6570 = _845[99:98];
    assign _6569 = _839[99:98];
    assign _6568 = _372[99:98];
    always @* begin
        case (f_winner)
        0:
            _6572 <= _6568;
        1:
            _6572 <= _6569;
        2:
            _6572 <= _6570;
        default:
            _6572 <= _6571;
        endcase
    end
    assign _6574 = f_entry_now ? _6573 : _6572;
    always @* begin
        case (_6574)
        0:
            _6579 <= _710;
        1:
            _6579 <= _6576;
        2:
            _6579 <= _6577;
        default:
            _6579 <= _6578;
        endcase
    end
    assign _6580 = f_act_en ? _6579 : _710;
    assign _293 = _6580;
    always @(posedge _349) begin
        if (_347)
            _710 <= _1422;
        else
            _710 <= _293;
    end
    assign _712 = _710 == _1422;
    assign _956 = _839[61:58];
    always @* begin
        case (_956)
        0:
            _957 <= vdd;
        1:
            _957 <= _712;
        2:
            _957 <= _716;
        3:
            _957 <= _720;
        4:
            _957 <= _722;
        5:
            _957 <= _724;
        6:
            _957 <= f_flag6;
        7:
            _957 <= _745;
        8:
            _957 <= _750;
        9:
            _957 <= _753;
        10:
            _957 <= _756;
        11:
            _957 <= _759;
        12:
            _957 <= _764;
        13:
            _957 <= _767;
        14:
            _957 <= _770;
        default:
            _957 <= _773;
        endcase
    end
    assign _959 = _957 ^ _958;
    assign _951 = _839[57:42];
    assign _953 = _951 == _1203;
    assign _942 = _888[57:42];
    assign _943 = { gnd,
                    _942 };
    assign _944 = _943 + _931;
    always @(posedge _349) begin
        if (_347)
            _947 <= _1273;
        else
            _947 <= _944;
    end
    assign _948 = _947 < _887;
    assign _949 = ~ _948;
    assign _938 = _839[41:26];
    assign _940 = _938 == _1313;
    assign _931 = { _1257,
                    _930 };
    assign _889 = _888[41:26];
    assign _890 = { gnd,
                    _889 };
    assign _932 = _890 + _931;
    always @(posedge _349) begin
        if (_347)
            _935 <= _1273;
        else
            _935 <= _932;
    end
    assign _887 = { gnd,
                    _884 };
    assign _936 = _887 < _935;
    assign _937 = ~ _936;
    assign _941 = _937 | _940;
    assign _950 = _941 & _949;
    assign _6601 = { _1221,
                     _6600 };
    assign _6595 = _413 + _6691;
    assign _6591 = _413 == _1203;
    assign _6592 = ~ _6591;
    assign _6593 = f_tick & _6592;
    assign _6596 = _6593 ? _6595 : _413;
    assign _6588 = f_a_rst[2:2];
    assign _6589 = f_act_en & _6588;
    assign _6602 = _6589 ? _6601 : _6596;
    assign _6604 = _2501 ? _1313 : _6602;
    assign _294 = _6604;
    always @(posedge _349) begin
        if (_347)
            _413 <= _1313;
        else
            _413 <= _294;
    end
    assign _1182 = _1152[0:0];
    assign _1184 = _1182 ? _674 : _1214;
    assign _1179 = _1152[1:1];
    assign _1181 = _1179 ? _648 : _1214;
    assign _1185 = _1181 < _1184;
    assign _1186 = _1185 ? _1184 : _1181;
    assign _1174 = _1152[2:2];
    assign _1176 = _1174 ? _620 : _1214;
    assign _1171 = _1152[3:3];
    assign _1173 = _1171 ? _594 : _1214;
    assign _1177 = _1173 < _1176;
    assign _1178 = _1177 ? _1176 : _1173;
    assign _1187 = _1178 < _1186;
    assign _1188 = _1187 ? _1186 : _1178;
    assign _1164 = _1152[4:4];
    assign _1166 = _1164 ? _564 : _1214;
    assign _1161 = _1152[5:5];
    assign _1163 = _1161 ? _538 : _1214;
    assign _1167 = _1163 < _1166;
    assign _1168 = _1167 ? _1166 : _1163;
    assign _1156 = _1152[6:6];
    assign _1158 = _1156 ? _510 : _1214;
    assign _1151 = _440[511:400];
    assign _1152 = _1151[23:16];
    assign _1153 = _1152[7:7];
    assign _1155 = _1153 ? _484 : _1214;
    assign _1159 = _1155 < _1158;
    assign _1160 = _1159 ? _1158 : _1155;
    assign _1169 = _1160 < _1168;
    assign _1170 = _1169 ? _1168 : _1160;
    assign _1189 = _1170 < _1188;
    assign _1190 = _1189 ? _1188 : _1170;
    always @(posedge _349) begin
        if (_347)
            f_adjage3 <= _1214;
        else
            f_adjage3 <= _1190;
    end
    assign _1060 = _1030[0:0];
    assign _1062 = _1060 ? _674 : _1214;
    assign _1057 = _1030[1:1];
    assign _1059 = _1057 ? _648 : _1214;
    assign _1063 = _1059 < _1062;
    assign _1064 = _1063 ? _1062 : _1059;
    assign _1052 = _1030[2:2];
    assign _1054 = _1052 ? _620 : _1214;
    assign _1049 = _1030[3:3];
    assign _1051 = _1049 ? _594 : _1214;
    assign _1055 = _1051 < _1054;
    assign _1056 = _1055 ? _1054 : _1051;
    assign _1065 = _1056 < _1064;
    assign _1066 = _1065 ? _1064 : _1056;
    assign _1042 = _1030[4:4];
    assign _1044 = _1042 ? _564 : _1214;
    assign _1039 = _1030[5:5];
    assign _1041 = _1039 ? _538 : _1214;
    assign _1045 = _1041 < _1044;
    assign _1046 = _1045 ? _1044 : _1041;
    assign _1034 = _1030[6:6];
    assign _1036 = _1034 ? _510 : _1214;
    assign _1026 = _440[399:288];
    assign _1030 = _1026[23:16];
    assign _1031 = _1030[7:7];
    assign _1033 = _1031 ? _484 : _1214;
    assign _1037 = _1033 < _1036;
    assign _1038 = _1037 ? _1036 : _1033;
    assign _1047 = _1038 < _1046;
    assign _1048 = _1047 ? _1046 : _1038;
    assign _1067 = _1048 < _1066;
    assign _1068 = _1067 ? _1066 : _1048;
    always @(posedge _349) begin
        if (_347)
            f_adjage2 <= _1214;
        else
            f_adjage2 <= _1068;
    end
    assign _922 = _892[0:0];
    assign _924 = _922 ? _674 : _1214;
    assign _919 = _892[1:1];
    assign _921 = _919 ? _648 : _1214;
    assign _925 = _921 < _924;
    assign _926 = _925 ? _924 : _921;
    assign _914 = _892[2:2];
    assign _916 = _914 ? _620 : _1214;
    assign _911 = _892[3:3];
    assign _913 = _911 ? _594 : _1214;
    assign _917 = _913 < _916;
    assign _918 = _917 ? _916 : _913;
    assign _927 = _918 < _926;
    assign _928 = _927 ? _926 : _918;
    assign _904 = _892[4:4];
    assign _906 = _904 ? _564 : _1214;
    assign _901 = _892[5:5];
    assign _903 = _901 ? _538 : _1214;
    assign _907 = _903 < _906;
    assign _908 = _907 ? _906 : _903;
    assign _896 = _892[6:6];
    assign _898 = _896 ? _510 : _1214;
    assign _888 = _440[287:176];
    assign _892 = _888[23:16];
    assign _893 = _892[7:7];
    assign _895 = _893 ? _484 : _1214;
    assign _899 = _895 < _898;
    assign _900 = _899 ? _898 : _895;
    assign _909 = _900 < _908;
    assign _910 = _909 ? _908 : _900;
    assign _929 = _910 < _928;
    assign _930 = _929 ? _928 : _910;
    always @(posedge _349) begin
        if (_347)
            f_adjage1 <= _1214;
        else
            f_adjage1 <= _930;
    end
    assign _672 = { _2509,
                    f_tick };
    assign _669 = f_tage0 + _3524;
    assign _6606 = _356 == _1414;
    assign _6608 = _6606 ? _1214 : f_tage0;
    assign _6605 = _356 == _1413;
    assign _6609 = _6605 ? _673 : _6608;
    assign _295 = _6609;
    always @(posedge _349) begin
        if (_347)
            f_tage0 <= _1214;
        else
            f_tage0 <= _295;
    end
    assign _664 = f_tage0 == _3560;
    assign _665 = ~ _664;
    assign _659 = f_changed[0:0];
    assign _666 = _659 & _665;
    assign _667 = _666 & f_tick;
    assign _670 = _667 ? _669 : f_tage0;
    assign _656 = f_changed[0:0];
    assign _657 = ~ _656;
    assign _655 = f_chg_now[0:0];
    assign _658 = _655 & _657;
    assign _673 = _658 ? _672 : _670;
    assign _652 = f_changed_all[0:0];
    assign _653 = f_in_fetch & _652;
    assign _674 = _653 ? _673 : _1214;
    assign _650 = _445[0:0];
    assign _675 = _650 ? _674 : _1214;
    assign _646 = { _2509,
                    f_tick };
    assign _643 = f_tage1 + _3524;
    assign _6611 = _356 == _1414;
    assign _6613 = _6611 ? _1214 : f_tage1;
    assign _6610 = _356 == _1413;
    assign _6614 = _6610 ? _647 : _6613;
    assign _296 = _6614;
    always @(posedge _349) begin
        if (_347)
            f_tage1 <= _1214;
        else
            f_tage1 <= _296;
    end
    assign _638 = f_tage1 == _3560;
    assign _639 = ~ _638;
    assign _633 = f_changed[1:1];
    assign _640 = _633 & _639;
    assign _641 = _640 & f_tick;
    assign _644 = _641 ? _643 : f_tage1;
    assign _630 = f_changed[1:1];
    assign _631 = ~ _630;
    assign _629 = f_chg_now[1:1];
    assign _632 = _629 & _631;
    assign _647 = _632 ? _646 : _644;
    assign _626 = f_changed_all[1:1];
    assign _627 = f_in_fetch & _626;
    assign _648 = _627 ? _647 : _1214;
    assign _624 = _445[1:1];
    assign _649 = _624 ? _648 : _1214;
    assign _676 = _649 < _675;
    assign _677 = _676 ? _675 : _649;
    assign _618 = { _2509,
                    f_tick };
    assign _615 = f_tage2 + _3524;
    assign _6616 = _356 == _1414;
    assign _6618 = _6616 ? _1214 : f_tage2;
    assign _6615 = _356 == _1413;
    assign _6619 = _6615 ? _619 : _6618;
    assign _297 = _6619;
    always @(posedge _349) begin
        if (_347)
            f_tage2 <= _1214;
        else
            f_tage2 <= _297;
    end
    assign _610 = f_tage2 == _3560;
    assign _611 = ~ _610;
    assign _605 = f_changed[2:2];
    assign _612 = _605 & _611;
    assign _613 = _612 & f_tick;
    assign _616 = _613 ? _615 : f_tage2;
    assign _602 = f_changed[2:2];
    assign _603 = ~ _602;
    assign _601 = f_chg_now[2:2];
    assign _604 = _601 & _603;
    assign _619 = _604 ? _618 : _616;
    assign _598 = f_changed_all[2:2];
    assign _599 = f_in_fetch & _598;
    assign _620 = _599 ? _619 : _1214;
    assign _596 = _445[2:2];
    assign _621 = _596 ? _620 : _1214;
    assign _592 = { _2509,
                    f_tick };
    assign _589 = f_tage3 + _3524;
    assign _6621 = _356 == _1414;
    assign _6623 = _6621 ? _1214 : f_tage3;
    assign _6620 = _356 == _1413;
    assign _6624 = _6620 ? _593 : _6623;
    assign _298 = _6624;
    always @(posedge _349) begin
        if (_347)
            f_tage3 <= _1214;
        else
            f_tage3 <= _298;
    end
    assign _584 = f_tage3 == _3560;
    assign _585 = ~ _584;
    assign _579 = f_changed[3:3];
    assign _586 = _579 & _585;
    assign _587 = _586 & f_tick;
    assign _590 = _587 ? _589 : f_tage3;
    assign _576 = f_changed[3:3];
    assign _577 = ~ _576;
    assign _575 = f_chg_now[3:3];
    assign _578 = _575 & _577;
    assign _593 = _578 ? _592 : _590;
    assign _572 = f_changed_all[3:3];
    assign _573 = f_in_fetch & _572;
    assign _594 = _573 ? _593 : _1214;
    assign _570 = _445[3:3];
    assign _595 = _570 ? _594 : _1214;
    assign _622 = _595 < _621;
    assign _623 = _622 ? _621 : _595;
    assign _678 = _623 < _677;
    assign _679 = _678 ? _677 : _623;
    assign _562 = { _2509,
                    f_tick };
    assign _559 = f_tage4 + _3524;
    assign _6626 = _356 == _1414;
    assign _6628 = _6626 ? _1214 : f_tage4;
    assign _6625 = _356 == _1413;
    assign _6629 = _6625 ? _563 : _6628;
    assign _299 = _6629;
    always @(posedge _349) begin
        if (_347)
            f_tage4 <= _1214;
        else
            f_tage4 <= _299;
    end
    assign _554 = f_tage4 == _3560;
    assign _555 = ~ _554;
    assign _549 = f_changed[4:4];
    assign _556 = _549 & _555;
    assign _557 = _556 & f_tick;
    assign _560 = _557 ? _559 : f_tage4;
    assign _546 = f_changed[4:4];
    assign _547 = ~ _546;
    assign _545 = f_chg_now[4:4];
    assign _548 = _545 & _547;
    assign _563 = _548 ? _562 : _560;
    assign _542 = f_changed_all[4:4];
    assign _543 = f_in_fetch & _542;
    assign _564 = _543 ? _563 : _1214;
    assign _540 = _445[4:4];
    assign _565 = _540 ? _564 : _1214;
    assign _536 = { _2509,
                    f_tick };
    assign _533 = f_tage5 + _3524;
    assign _6631 = _356 == _1414;
    assign _6633 = _6631 ? _1214 : f_tage5;
    assign _6630 = _356 == _1413;
    assign _6634 = _6630 ? _537 : _6633;
    assign _300 = _6634;
    always @(posedge _349) begin
        if (_347)
            f_tage5 <= _1214;
        else
            f_tage5 <= _300;
    end
    assign _528 = f_tage5 == _3560;
    assign _529 = ~ _528;
    assign _523 = f_changed[5:5];
    assign _530 = _523 & _529;
    assign _531 = _530 & f_tick;
    assign _534 = _531 ? _533 : f_tage5;
    assign _520 = f_changed[5:5];
    assign _521 = ~ _520;
    assign _519 = f_chg_now[5:5];
    assign _522 = _519 & _521;
    assign _537 = _522 ? _536 : _534;
    assign _516 = f_changed_all[5:5];
    assign _517 = f_in_fetch & _516;
    assign _538 = _517 ? _537 : _1214;
    assign _514 = _445[5:5];
    assign _539 = _514 ? _538 : _1214;
    assign _566 = _539 < _565;
    assign _567 = _566 ? _565 : _539;
    assign _508 = { _2509,
                    f_tick };
    assign _505 = f_tage6 + _3524;
    assign _6636 = _356 == _1414;
    assign _6638 = _6636 ? _1214 : f_tage6;
    assign _6635 = _356 == _1413;
    assign _6639 = _6635 ? _509 : _6638;
    assign _301 = _6639;
    always @(posedge _349) begin
        if (_347)
            f_tage6 <= _1214;
        else
            f_tage6 <= _301;
    end
    assign _500 = f_tage6 == _3560;
    assign _501 = ~ _500;
    assign _495 = f_changed[6:6];
    assign _502 = _495 & _501;
    assign _503 = _502 & f_tick;
    assign _506 = _503 ? _505 : f_tage6;
    assign _492 = f_changed[6:6];
    assign _493 = ~ _492;
    assign _491 = f_chg_now[6:6];
    assign _494 = _491 & _493;
    assign _509 = _494 ? _508 : _506;
    assign _488 = f_changed_all[6:6];
    assign _489 = f_in_fetch & _488;
    assign _510 = _489 ? _509 : _1214;
    assign _486 = _445[6:6];
    assign _511 = _486 ? _510 : _1214;
    assign _482 = { _2509,
                    f_tick };
    assign _479 = f_tage7 + _3524;
    assign _6641 = _356 == _1414;
    assign _6643 = _6641 ? _1214 : f_tage7;
    assign _6640 = _356 == _1413;
    assign _6644 = _6640 ? _483 : _6643;
    assign _302 = _6644;
    always @(posedge _349) begin
        if (_347)
            f_tage7 <= _1214;
        else
            f_tage7 <= _302;
    end
    assign _460 = f_tage7 == _3560;
    assign _461 = ~ _460;
    assign _455 = f_changed[7:7];
    assign _462 = _455 & _461;
    assign _477 = _462 & f_tick;
    assign _480 = _477 ? _479 : f_tage7;
    assign _452 = f_changed[7:7];
    assign _453 = ~ _452;
    assign _451 = f_chg_now[7:7];
    assign _454 = _451 & _453;
    assign _483 = _454 ? _482 : _480;
    assign _448 = f_changed_all[7:7];
    assign _449 = f_in_fetch & _448;
    assign _484 = _449 ? _483 : _1214;
    assign _6647 = f_beat == _3524;
    assign _6648 = _6647 ? _322 : _370;
    assign _6645 = _356 == _1413;
    assign _6649 = _6645 ? _6648 : _370;
    assign _303 = _6649;
    always @(posedge _349) begin
        if (_347)
            _370 <= _1488;
        else
            _370 <= _303;
    end
    assign _437 = f_beat == _3524;
    assign _438 = f_in_fetch & _437;
    assign _439 = _438 ? _322 : _370;
    assign _6652 = f_beat == _3530;
    assign _6653 = _6652 ? _322 : _367;
    assign _6650 = _356 == _1413;
    assign _6654 = _6650 ? _6653 : _367;
    assign _304 = _6654;
    always @(posedge _349) begin
        if (_347)
            _367 <= _1488;
        else
            _367 <= _304;
    end
    assign _433 = f_beat == _3530;
    assign _434 = f_in_fetch & _433;
    assign _435 = _434 ? _322 : _367;
    assign _6657 = f_beat == _3536;
    assign _6658 = _6657 ? _322 : _364;
    assign _6655 = _356 == _1413;
    assign _6659 = _6655 ? _6658 : _364;
    assign _305 = _6659;
    always @(posedge _349) begin
        if (_347)
            _364 <= _1488;
        else
            _364 <= _305;
    end
    assign _429 = f_beat == _3536;
    assign _430 = f_in_fetch & _429;
    assign _431 = _430 ? _322 : _364;
    assign _425 = f_beat == _3542;
    assign _426 = f_in_fetch & _425;
    assign _427 = _426 ? _322 : _361;
    assign _440 = { _427,
                    _431,
                    _435,
                    _439 };
    assign _441 = _440[175:64];
    assign _445 = _441[23:16];
    assign _446 = _445[7:7];
    assign _485 = _446 ? _484 : _1214;
    assign _512 = _485 < _511;
    assign _513 = _512 ? _511 : _485;
    assign _568 = _513 < _567;
    assign _569 = _568 ? _567 : _513;
    assign _680 = _569 < _679;
    assign _681 = _680 ? _679 : _569;
    always @(posedge _349) begin
        if (_347)
            f_adjage0 <= _1214;
        else
            f_adjage0 <= _681;
    end
    always @* begin
        case (f_winner)
        0:
            _6598 <= f_adjage0;
        1:
            _6598 <= f_adjage1;
        2:
            _6598 <= f_adjage2;
        default:
            _6598 <= f_adjage3;
        endcase
    end
    assign _6600 = f_entry_now ? _1214 : _6598;
    assign _6674 = { _1221,
                     _6600 };
    assign _6671 = _410 + _6691;
    assign _6667 = _410 == _1203;
    assign _6668 = ~ _6667;
    assign _474 = 9'b111111111;
    assign _475 = _467 == _474;
    assign _472 = 6'b111111;
    assign _471 = _467[5:0];
    assign _473 = _471 == _472;
    assign _466 = 9'b000000000;
    assign _6660 = 9'b000000001;
    assign _6661 = _467 + _6660;
    assign _6663 = _2501 ? _466 : _6661;
    assign _306 = _6663;
    always @(posedge _349) begin
        if (_347)
            _467 <= _466;
        else
            _467 <= _306;
    end
    assign _468 = _467[2:0];
    assign _470 = _468 == _3560;
    assign _464 = _463[63:62];
    always @* begin
        case (_464)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _470;
        2:
            f_tick <= _473;
        default:
            f_tick <= _475;
        endcase
    end
    assign _6669 = f_tick & _6668;
    assign _6672 = _6669 ? _6671 : _410;
    assign _6664 = f_a_rst[1:1];
    assign _6665 = f_act_en & _6664;
    assign _6675 = _6665 ? _6674 : _6672;
    assign _6677 = _2501 ? _1313 : _6675;
    assign _307 = _6677;
    always @(posedge _349) begin
        if (_347)
            _410 <= _1313;
        else
            _410 <= _307;
    end
    assign _883 = _839[25:24];
    always @* begin
        case (_883)
        0:
            _884 <= f_clk0;
        1:
            _884 <= _410;
        2:
            _884 <= _413;
        default:
            _884 <= _413;
        endcase
    end
    assign _886 = _884 == _1203;
    assign _954 = _886 ? _953 : _950;
    always @(posedge _349) begin
        if (_347)
            _395 <= _1422;
        else
            _395 <= _379;
    end
    assign f_chg_now = _379 ^ _395;
    assign _6679 = _356 == _1414;
    assign _6681 = _6679 ? _1422 : f_changed;
    assign _6678 = _356 == _1413;
    assign _6682 = _6678 ? f_changed_all : _6681;
    assign _6684 = _2501 ? _1422 : _6682;
    assign _308 = _6684;
    always @(posedge _349) begin
        if (_347)
            f_changed <= _1422;
        else
            f_changed <= _308;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _877 = f_changed_all & f_chgmask1;
    assign _879 = _877 == _1422;
    assign _880 = ~ _879;
    assign f_chgmask1 = _839[23:16];
    assign _876 = f_chgmask1 == _1422;
    assign _881 = _876 | _880;
    assign _870 = _839[7:0];
    assign _868 = _839[15:8];
    assign _310 = pins_in;
    always @(posedge _349) begin
        if (_347)
            _376 <= _1422;
        else
            _376 <= _310;
    end
    always @(posedge _349) begin
        if (_347)
            _379 <= _1422;
        else
            _379 <= _376;
    end
    assign _869 = _379 ^ _868;
    assign _871 = _869 & _870;
    assign _873 = _871 == _1422;
    assign _839 = _371[287:176];
    assign f_valid1 = _839[111:111];
    assign _874 = f_valid1 & _873;
    assign _882 = _874 & _881;
    assign _955 = _882 & _954;
    assign _960 = _955 & _959;
    assign _999 = _960 & _998;
    assign _1000 = f_in_eval & _999;
    assign _1004 = _1000 & _1003;
    assign f_fire1 = _1004 & _866;
    assign _1148 = f_fire1 ? _1413 : _1146;
    assign f_winner = f_fire0 ? _2509 : _1148;
    always @* begin
        case (f_winner)
        0:
            _6585 <= _6581;
        1:
            _6585 <= _6582;
        2:
            _6585 <= _6583;
        default:
            _6585 <= _6584;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6586 : _6585;
    assign _6685 = f_a_rst[0:0];
    assign _2506 = f_beat == _3542;
    assign f_in_fetch = _356 == _1413;
    assign f_entry_now = f_in_fetch & _2506;
    assign f_act_en = f_entry_now | _1330;
    assign _6686 = f_act_en & _6685;
    assign _6696 = _6686 ? _6695 : _6693;
    assign _6698 = _2501 ? _1313 : _6696;
    assign _311 = _6698;
    always @(posedge _349) begin
        if (_347)
            f_clk0 <= _1313;
        else
            f_clk0 <= _311;
    end
    assign _2717 = _463[33:32];
    always @* begin
        case (_2717)
        0:
            _2718 <= f_clk0;
        1:
            _2718 <= _410;
        2:
            _2718 <= _413;
        default:
            _2718 <= _413;
        endcase
    end
    assign _2716 = _463[49:34];
    assign _2719 = _2716 < _2718;
    assign _463 = _371[63:0];
    assign _2714 = _463[31:31];
    assign _2712 = ~ _1330;
    assign _2713 = f_in_eval & _2712;
    assign _2715 = _2713 & _2714;
    assign _2720 = _2715 & _2719;
    assign _2725 = _2720 & _2724;
    assign _2747 = _2725 | f_unexp_now;
    assign f_viol_now = _2747 | f_amb_now;
    assign _6704 = f_viol_now ? _6703 : f_beat;
    assign _6707 = _1330 ? _6706 : _6704;
    assign _6700 = _356 == _1414;
    assign _6708 = _6700 ? _6707 : f_beat;
    assign _6699 = _356 == _1413;
    assign _6711 = _6699 ? _6710 : _6708;
    assign _6713 = _2501 ? _1214 : _6711;
    assign _312 = _6713;
    always @(posedge _349) begin
        if (_347)
            f_beat <= _1214;
        else
            f_beat <= _312;
    end
    assign _6716 = f_beat == _3542;
    assign _6717 = _6716 ? _322 : _361;
    assign _6714 = _356 == _1413;
    assign _6718 = _6714 ? _6717 : _361;
    assign _313 = _6718;
    always @(posedge _349) begin
        if (_347)
            _361 <= _1488;
        else
            _361 <= _313;
    end
    assign _371 = { _361,
                    _364,
                    _367,
                    _370 };
    assign _372 = _371[175:64];
    assign f_valid0 = _372[111:111];
    assign _386 = f_valid0 & _385;
    assign _403 = _386 & _402;
    assign _706 = _403 & _705;
    assign _777 = _706 & _776;
    assign _824 = _777 & _823;
    assign f_in_eval = _356 == _1414;
    assign _825 = f_in_eval & _824;
    assign _834 = _825 & _833;
    assign f_fire0 = _834 & _866;
    assign _1234 = f_fire0 | f_fire1;
    assign _1235 = _1234 | f_fire2;
    assign _1330 = _1235 | f_fire3;
    assign _6982 = _1330 ? _6981 : _6979;
    assign _6967 = _356 == _1472;
    assign _6969 = _6967 ? _2509 : _356;
    assign _6965 = _356 == _1414;
    assign _6983 = _6965 ? _6982 : _6969;
    assign _6964 = _356 == _1413;
    assign _6986 = _6964 ? _6985 : _6983;
    assign _6721 = _1400[1:1];
    assign _6720 = _3730 == _2384;
    assign _6722 = _6720 ? _6721 : _1206;
    assign _6723 = _3728 ? _6722 : _1206;
    assign _314 = _6723;
    always @(posedge _349) begin
        if (_347)
            _2504 <= _1206;
        else
            _2504 <= _314;
    end
    assign _6988 = _2504 ? _2509 : _6986;
    assign _6726 = _1400[5:0];
    assign _6725 = _3730 == _2369;
    assign _6727 = _6725 ? _6726 : _2497;
    assign _6728 = _3728 ? _6727 : _2497;
    assign _315 = _6728;
    always @(posedge _349) begin
        if (_347)
            _2497 <= _2753;
        else
            _2497 <= _315;
    end
    assign _2498 = { gnd,
                     _2497 };
    assign _2499 = _2498 < _1512;
    assign _6731 = _1400[5:0];
    assign _6730 = _3730 == _2374;
    assign _6732 = _6730 ? _6731 : _2492;
    assign _6733 = _3728 ? _6732 : _2492;
    assign _316 = _6733;
    always @(posedge _349) begin
        if (_347)
            _2492 <= _2753;
        else
            _2492 <= _316;
    end
    assign gnd = 1'b0;
    assign _2493 = { gnd,
                     _2492 };
    assign _2494 = _2493 < _1512;
    assign _2500 = _2494 & _2499;
    assign _6740 = _6739 ? _1400 : _6736;
    assign _6741 = _3817 ? _6740 : _6736;
    assign _317 = _6741;
    always @(posedge _349) begin
        if (_347)
            _6736 <= _1422;
        else
            _6736 <= _317;
    end
    assign _6748 = _6747 ? _1400 : _6744;
    assign _6749 = _3817 ? _6748 : _6744;
    assign _318 = _6749;
    always @(posedge _349) begin
        if (_347)
            _6744 <= _1422;
        else
            _6744 <= _318;
    end
    assign _6756 = _6755 ? _1400 : _6752;
    assign _6757 = _3817 ? _6756 : _6752;
    assign _319 = _6757;
    always @(posedge _349) begin
        if (_347)
            _6752 <= _1422;
        else
            _6752 <= _319;
    end
    assign _6764 = _6763 ? _1400 : _6760;
    assign _6765 = _3817 ? _6764 : _6760;
    assign _320 = _6765;
    always @(posedge _349) begin
        if (_347)
            _6760 <= _1422;
        else
            _6760 <= _320;
    end
    assign _6953 = { _6760,
                     _6752,
                     _6744,
                     _6736 };
    assign _6951 = 32'b11111111111111111111111111111111;
    assign _6880 = 32'b11101101101110001000001100100000;
    assign _6878 = _6872[31:1];
    assign _6879 = { _1206,
                     _6878 };
    assign _6881 = _6879 ^ _6880;
    assign _6875 = _6872[31:1];
    assign _6876 = { _1206,
                     _6875 };
    assign _6868 = _6862[31:1];
    assign _6869 = { _1206,
                     _6868 };
    assign _6871 = _6869 ^ _6880;
    assign _6865 = _6862[31:1];
    assign _6866 = { _1206,
                     _6865 };
    assign _6858 = _6852[31:1];
    assign _6859 = { _1206,
                     _6858 };
    assign _6861 = _6859 ^ _6880;
    assign _6855 = _6852[31:1];
    assign _6856 = { _1206,
                     _6855 };
    assign _6848 = _6842[31:1];
    assign _6849 = { _1206,
                     _6848 };
    assign _6851 = _6849 ^ _6880;
    assign _6845 = _6842[31:1];
    assign _6846 = { _1206,
                     _6845 };
    assign _6838 = _6832[31:1];
    assign _6839 = { _1206,
                     _6838 };
    assign _6841 = _6839 ^ _6880;
    assign _6835 = _6832[31:1];
    assign _6836 = { _1206,
                     _6835 };
    assign _6828 = _6822[31:1];
    assign _6829 = { _1206,
                     _6828 };
    assign _6831 = _6829 ^ _6880;
    assign _6825 = _6822[31:1];
    assign _6826 = { _1206,
                     _6825 };
    assign _6818 = _6812[31:1];
    assign _6819 = { _1206,
                     _6818 };
    assign _6821 = _6819 ^ _6880;
    assign _6815 = _6812[31:1];
    assign _6816 = { _1206,
                     _6815 };
    assign _6808 = _6802[31:1];
    assign _6809 = { _1206,
                     _6808 };
    assign _6811 = _6809 ^ _6880;
    assign _6805 = _6802[31:1];
    assign _6806 = { _1206,
                     _6805 };
    assign _6799 = _322[127:120];
    assign _6798 = _322[119:112];
    assign _6797 = _322[111:104];
    assign _6796 = _322[103:96];
    assign _6795 = _322[95:88];
    assign _6794 = _322[87:80];
    assign _6793 = _322[79:72];
    assign _6792 = _322[71:64];
    assign _6791 = _322[63:56];
    assign _6790 = _322[55:48];
    assign _6789 = _322[47:40];
    assign _6788 = _322[39:32];
    assign _6787 = _322[31:24];
    assign _6786 = _322[23:16];
    assign _6785 = _322[15:8];
    assign _322 = ram_rec_rdata;
    assign _6784 = _322[7:0];
    assign _6781 = 13'b0000000000001;
    assign _6782 = f_sw_cnt - _6781;
    assign _6783 = _6782[3:0];
    always @* begin
        case (_6783)
        0:
            _6800 <= _6784;
        1:
            _6800 <= _6785;
        2:
            _6800 <= _6786;
        3:
            _6800 <= _6787;
        4:
            _6800 <= _6788;
        5:
            _6800 <= _6789;
        6:
            _6800 <= _6790;
        7:
            _6800 <= _6791;
        8:
            _6800 <= _6792;
        9:
            _6800 <= _6793;
        10:
            _6800 <= _6794;
        11:
            _6800 <= _6795;
        12:
            _6800 <= _6796;
        13:
            _6800 <= _6797;
        14:
            _6800 <= _6798;
        default:
            _6800 <= _6799;
        endcase
    end
    assign _6801 = { _3918,
                     _6800 };
    assign _6778 = f_sw_cnt == _1221;
    assign _6779 = ~ _6778;
    assign _6883 = _6779 ? _6882 : _6776;
    assign _6776 = _6771 ? _6951 : _6774;
    assign _6884 = f_sweeping ? _6883 : _6776;
    assign _323 = _6884;
    always @(posedge _349) begin
        if (_347)
            _6774 <= _6951;
        else
            _6774 <= _323;
    end
    assign _6802 = _6774 ^ _6801;
    assign _6803 = _6802[0:0];
    assign _6812 = _6803 ? _6811 : _6806;
    assign _6813 = _6812[0:0];
    assign _6822 = _6813 ? _6821 : _6816;
    assign _6823 = _6822[0:0];
    assign _6832 = _6823 ? _6831 : _6826;
    assign _6833 = _6832[0:0];
    assign _6842 = _6833 ? _6841 : _6836;
    assign _6843 = _6842[0:0];
    assign _6852 = _6843 ? _6851 : _6846;
    assign _6853 = _6852[0:0];
    assign _6862 = _6853 ? _6861 : _6856;
    assign _6863 = _6862[0:0];
    assign _6872 = _6863 ? _6871 : _6866;
    assign _6873 = _6872[0:0];
    assign _6882 = _6873 ? _6881 : _6876;
    assign _6952 = _6882 ^ _6951;
    assign f_sw_match = _6952 == _6953;
    assign _6955 = f_sw_last ? f_sw_match : _6950;
    assign _6957 = _6938 ? _1206 : _6955;
    assign _1851 = ~ f_sweeping;
    assign _1850 = _1849 & _1450;
    assign f_store_we = _1850 & _1851;
    assign _6945 = f_store_we | _6935;
    assign _6946 = _6945 | f_spec_we;
    assign _6948 = _6946 ? _1206 : f_image_valid;
    assign _6950 = _6771 ? _1206 : _6948;
    assign _1511 = 7'b1000000;
    assign _6897 = _1511 < _6887;
    assign _6891 = _1400[6:0];
    assign _6892 = _6890 ? _6891 : _6887;
    assign _6893 = _3817 ? _6892 : _6887;
    assign _324 = _6893;
    always @(posedge _349) begin
        if (_347)
            _6887 <= _1409;
        else
            _6887 <= _324;
    end
    assign _6895 = _6887 == _1409;
    assign _6898 = _6895 | _6897;
    assign _6900 = _6898 ? _1511 : _6887;
    assign _6901 = f_spec_we ? _6900 : _1512;
    assign _325 = _6901;
    always @(posedge _349) begin
        if (_347)
            _1512 <= _1511;
        else
            _1512 <= _325;
    end
    assign _1514 = { _1512,
                     _2753 };
    assign _6905 = f_sw_cnt + _6781;
    assign _6903 = _6771 ? _1221 : f_sw_cnt;
    assign _6906 = f_sweeping ? _6905 : _6903;
    assign _326 = _6906;
    always @(posedge _349) begin
        if (_347)
            f_sw_cnt <= _1221;
        else
            f_sw_cnt <= _326;
    end
    assign f_sw_last = f_sw_cnt == _1514;
    assign _6941 = f_sw_last ? _1206 : _6931;
    assign _6888 = _1470[3:0];
    assign _6890 = _6888 == _2314;
    assign _6909 = _6890 ? _3806 : _1206;
    assign _6910 = _3817 ? _6909 : _1206;
    assign _327 = _6910;
    always @(posedge _349) begin
        if (_347)
            _3938 <= _1206;
        else
            _3938 <= _327;
    end
    assign f_spec_we = _3938 & _1450;
    assign _6737 = _1470[3:0];
    assign _6739 = _6737 == _2344;
    assign _6913 = _6739 ? _3806 : _1206;
    assign _6745 = _1470[3:0];
    assign _6747 = _6745 == _2339;
    assign _6915 = _6747 ? _3806 : _6913;
    assign _6753 = _1470[3:0];
    assign _6755 = _6753 == _2334;
    assign _6917 = _6755 ? _3806 : _6915;
    assign _6761 = _1470[3:0];
    assign _6763 = _6761 == _2329;
    assign _6919 = _6763 ? _3806 : _6917;
    assign _3816 = _1470[4:4];
    assign _3813 = _1470[5:5];
    assign _3814 = ~ _3813;
    assign _3811 = _1384 == _1214;
    assign _3812 = _1383 & _3811;
    assign _3815 = _3812 & _3814;
    assign _3817 = _3815 & _3816;
    assign _6920 = _3817 ? _6919 : _1206;
    assign _328 = _6920;
    always @(posedge _349) begin
        if (_347)
            _6935 <= _1206;
        else
            _6935 <= _328;
    end
    assign _2460 = _1470[3:0];
    assign _2462 = _2460 == _2308;
    assign _6923 = _2462 ? _3806 : _1206;
    assign _1485 = _1384 == _3524;
    assign _1486 = _1383 & _1485;
    assign _6924 = _1486 ? _6923 : _1206;
    assign _329 = _6924;
    always @(posedge _349) begin
        if (_347)
            _1849 <= _1206;
        else
            _1849 <= _329;
    end
    assign _6932 = _2485 | _1849;
    assign _6936 = _6932 | _6935;
    assign _6937 = _6936 | f_spec_we;
    assign _6938 = f_sweeping & _6937;
    assign _6943 = _6938 ? _1206 : _6941;
    assign _6770 = ~ f_sweeping;
    assign _6927 = _1400[4:4];
    assign _6926 = _3730 == _2384;
    assign _6928 = _6926 ? _6927 : _1206;
    assign _6929 = _3728 ? _6928 : _1206;
    assign _330 = _6929;
    always @(posedge _349) begin
        if (_347)
            _6768 <= _1206;
        else
            _6768 <= _330;
    end
    assign _6769 = _6768 & _1450;
    assign _6771 = _6769 & _6770;
    assign _6931 = _6771 ? _3806 : f_sweeping;
    assign _6944 = f_sweeping ? _6943 : _6931;
    assign _331 = _6944;
    always @(posedge _349) begin
        if (_347)
            f_sweeping <= _1206;
        else
            f_sweeping <= _331;
    end
    assign _6958 = f_sweeping ? _6957 : _6950;
    assign _332 = _6958;
    always @(posedge _349) begin
        if (_347)
            f_image_valid <= _1206;
        else
            f_image_valid <= _332;
    end
    assign _6961 = _1400[0:0];
    assign _3730 = _1470[3:0];
    assign _6960 = _3730 == _2384;
    assign _6962 = _6960 ? _6961 : _1206;
    assign _3726 = _1470[4:4];
    assign _3727 = ~ _3726;
    assign _3723 = _1470[5:5];
    assign _3724 = ~ _3723;
    assign _3721 = _1384 == _1214;
    assign _1382 = ~ _1381;
    assign _1377 = _1371 & _1376;
    assign _1383 = _1377 & _1382;
    assign _3722 = _1383 & _3721;
    assign _3725 = _3722 & _3724;
    assign _3728 = _3725 & _3727;
    assign _6963 = _3728 ? _6962 : _1206;
    assign _333 = _6963;
    always @(posedge _349) begin
        if (_347)
            _2485 <= _1206;
        else
            _2485 <= _333;
    end
    assign _2489 = _2485 & f_image_valid;
    assign _2501 = _2489 & _2500;
    assign _6990 = _2501 ? _1413 : _6988;
    assign _334 = _6990;
    always @(posedge _349) begin
        if (_347)
            _356 <= _2509;
        else
            _356 <= _334;
    end
    assign _1450 = _356 == _2509;
    assign _2707 = ~ _1450;
    assign _335 = _2707;
    assign _7054 = { _335,
                     _119,
                     _117,
                     _109,
                     _7052,
                     _7053,
                     _106,
                     _105 };
    assign _7051 = _1470[3:0];
    always @* begin
        case (_7051)
        0:
            _7072 <= _7054;
        1:
            _7072 <= _7056;
        2:
            _7072 <= _7058;
        3:
            _7072 <= _7060;
        4:
            _7072 <= _2575;
        5:
            _7072 <= _743;
        6:
            _7072 <= _7061;
        7:
            _7072 <= _7063;
        8:
            _7072 <= _7064;
        9:
            _7072 <= _7065;
        10:
            _7072 <= _7066;
        11:
            _7072 <= _7067;
        12:
            _7072 <= _7068;
        13:
            _7072 <= _7069;
        14:
            _7072 <= _1422;
        default:
            _7072 <= _1422;
        endcase
    end
    assign _7050 = _1470[4:4];
    assign _7089 = _7050 ? _7088 : _7072;
    assign _7009 = _1470[15:3];
    assign _7011 = { _7009,
                     _1214 };
    assign _7008 = _1470 + _6691;
    assign _7003 = _1470[2:0];
    assign _7005 = _7003 == _3548;
    assign _7002 = _1384 == _3536;
    assign _7006 = _7002 & _7005;
    assign _7012 = _7006 ? _7011 : _7008;
    assign _6998 = _1470[15:8];
    assign _6999 = { _6998,
                     _1400 };
    assign _6995 = _1470[7:0];
    assign _6996 = { _1400,
                     _6995 };
    assign _6994 = _1374 == _1413;
    assign _6997 = _6994 ? _6996 : _1470;
    assign _6992 = _1374 == _1414;
    assign _7000 = _6992 ? _6999 : _6997;
    assign _7013 = _1376 ? _7012 : _7000;
    assign _7014 = _1371 ? _7013 : _1470;
    assign _336 = _7014;
    always @(posedge _349) begin
        if (_347)
            _1470 <= _1313;
        else
            _1470 <= _336;
    end
    assign _7049 = _1470[5:5];
    assign _7106 = _7049 ? _7105 : _7089;
    assign _1384 = _1380[2:0];
    always @* begin
        case (_1384)
        0:
            _7130 <= _7106;
        1:
            _7130 <= _1422;
        2:
            _7130 <= _7113;
        3:
            _7130 <= _7123;
        4:
            _7130 <= _1422;
        5:
            _7130 <= _7126;
        6:
            _7130 <= _1422;
        default:
            _7130 <= _7129;
        endcase
    end
    assign _338 = mosi;
    always @(posedge _349) begin
        if (_347)
            _1396 <= _1206;
        else
            _1396 <= _338;
    end
    always @(posedge _349) begin
        if (_347)
            _1399 <= _1206;
        else
            _1399 <= _1396;
    end
    assign _7015 = _1400[6:0];
    assign _7016 = _1365 ? _7015 : _1393;
    assign _339 = _7016;
    always @(posedge _349) begin
        if (_347)
            _1393 <= _1409;
        else
            _1393 <= _339;
    end
    assign _1400 = { _1393,
                     _1399 };
    assign _7022 = _1374 == _2509;
    assign _7023 = _7022 ? _1400 : _1380;
    assign _7024 = _1371 ? _7023 : _1380;
    assign _7026 = _7020 ? _1422 : _7024;
    assign _340 = _7026;
    always @(posedge _349) begin
        if (_347)
            _1380 <= _1422;
        else
            _1380 <= _340;
    end
    assign _1381 = _1380[7:7];
    assign _7031 = _1374 + _1413;
    assign _7028 = _1374 == _1472;
    assign _7029 = ~ _7028;
    assign _7032 = _7029 ? _7031 : _1374;
    assign _1370 = _1368 == _3560;
    assign _1371 = _1365 & _1370;
    assign _7033 = _1371 ? _7032 : _1374;
    assign _7035 = _7020 ? _2509 : _7033;
    assign _341 = _7035;
    always @(posedge _349) begin
        if (_347)
            _1374 <= _2509;
        else
            _1374 <= _341;
    end
    assign _1376 = _1374 == _1472;
    assign _7047 = _1376 & _1381;
    assign _7131 = _7047 ? _7130 : _1422;
    assign _7044 = _7043[6:0];
    assign _7046 = { _7044,
                     _1206 };
    assign _7037 = _1368 + _3524;
    assign _1364 = ~ _1363;
    assign _1360 = _1353 & _1359;
    assign _1365 = _1360 & _1364;
    assign _7038 = _1365 ? _7037 : _1368;
    assign _7040 = _7020 ? _1214 : _7038;
    assign _342 = _7040;
    always @(posedge _349) begin
        if (_347)
            _1368 <= _1214;
        else
            _1368 <= _342;
    end
    assign _3921 = _1368 == _1214;
    assign _7132 = _3921 ? _7131 : _7046;
    always @(posedge _349) begin
        if (_347)
            _1363 <= _1206;
        else
            _1363 <= _1359;
    end
    assign _344 = sck;
    always @(posedge _349) begin
        if (_347)
            _1356 <= _1206;
        else
            _1356 <= _344;
    end
    always @(posedge _349) begin
        if (_347)
            _1359 <= _1206;
        else
            _1359 <= _1356;
    end
    assign _3914 = ~ _1359;
    assign _3915 = _1353 & _3914;
    assign _3916 = _3915 & _1363;
    assign _7133 = _3916 ? _7132 : _7043;
    assign _7019 = ~ _1352;
    always @(posedge _349) begin
        if (_347)
            _7018 <= vdd;
        else
            _7018 <= _1352;
    end
    assign _7020 = _7018 & _7019;
    assign _7137 = _7020 ? _7136 : _7133;
    assign _345 = _7137;
    always @(posedge _349) begin
        if (_347)
            _7043 <= _1422;
        else
            _7043 <= _345;
    end
    assign _7138 = _7043[7:7];
    assign vdd = 1'b1;
    assign _347 = clear;
    assign _349 = clock;
    assign _351 = cs_n;
    always @(posedge _349) begin
        if (_347)
            _1350 <= vdd;
        else
            _1350 <= _351;
    end
    always @(posedge _349) begin
        if (_347)
            _1352 <= vdd;
        else
            _1352 <= _1350;
    end
    assign _1353 = ~ _1352;
    assign _7139 = _1353 & _7138;
    assign miso = _7139;
    assign irq = _2780;
    assign viol = _2751;
    assign entry = f_in_fetch;
    assign dbg = _2746;
    assign pins_out = _2694;
    assign pins_oe = _2668;
    assign ram_rec_addr = _2482;
    assign ram_rec_re = _2456;
    assign ram_rec_we = _2390;
    assign ram_rec_wdata = _2389;
    assign ram_cov_addr = _1483;
    assign ram_cov_re = _1464;
    assign ram_cov_we = _1461;
    assign ram_cov_wdata = _1445;

endmodule
