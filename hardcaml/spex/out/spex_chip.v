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
    wire [7:0] _2457;
    wire [3:0] _2455;
    wire [3:0] _2454;
    wire _2456;
    wire [7:0] _2458;
    wire [7:0] _2452;
    wire [3:0] _2450;
    wire [3:0] _2449;
    wire _2451;
    wire [7:0] _2453;
    wire [7:0] _2447;
    wire [3:0] _2445;
    wire [3:0] _2444;
    wire _2446;
    wire [7:0] _2448;
    wire [7:0] _2442;
    wire [3:0] _2440;
    wire [3:0] _2439;
    wire _2441;
    wire [7:0] _2443;
    wire [7:0] _2437;
    wire [3:0] _2435;
    wire [3:0] _2434;
    wire _2436;
    wire [7:0] _2438;
    wire [7:0] _2432;
    wire [3:0] _2430;
    wire [3:0] _2429;
    wire _2431;
    wire [7:0] _2433;
    wire [7:0] _2427;
    wire [3:0] _2425;
    wire [3:0] _2424;
    wire _2426;
    wire [7:0] _2428;
    wire [7:0] _2422;
    wire [3:0] _2420;
    wire [3:0] _2419;
    wire _2421;
    wire [7:0] _2423;
    wire [7:0] _2417;
    wire [3:0] _2415;
    wire [3:0] _2414;
    wire _2416;
    wire [7:0] _2418;
    wire [7:0] _2412;
    wire [3:0] _2410;
    wire [3:0] _2409;
    wire _2411;
    wire [7:0] _2413;
    wire [7:0] _2407;
    wire [3:0] _2405;
    wire [3:0] _2404;
    wire _2406;
    wire [7:0] _2408;
    wire [7:0] _2402;
    wire [3:0] _2400;
    wire [3:0] _2399;
    wire _2401;
    wire [7:0] _2403;
    wire [7:0] _2397;
    wire [3:0] _2395;
    wire [3:0] _2394;
    wire _2396;
    wire [7:0] _2398;
    wire [7:0] _2392;
    wire [3:0] _2390;
    wire [3:0] _2389;
    wire _2391;
    wire [7:0] _2393;
    wire [7:0] _2387;
    wire [3:0] _2385;
    wire [3:0] _2384;
    wire _2386;
    wire [7:0] _2388;
    wire [7:0] _1422;
    wire [7:0] _15;
    reg [7:0] _1421;
    wire [7:0] _1449;
    wire [7:0] _16;
    reg [7:0] _1448;
    wire [7:0] _1919;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2367;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2382;
    wire [7:0] _2381;
    wire [3:0] _2379;
    wire [3:0] _2378;
    wire _2380;
    wire [7:0] _2383;
    wire [127:0] _2459;
    wire [127:0] _2460;
    wire _2461;
    wire _2515;
    wire _2526;
    wire _2462;
    wire _2527;
    wire [1:0] _2551;
    wire [7:0] _2552;
    wire [7:0] _2549;
    wire [7:0] _2534;
    wire [7:0] _2535;
    wire [7:0] _2536;
    wire [7:0] _22;
    reg [7:0] _2530;
    wire [7:0] _2544;
    wire [7:0] _2545;
    wire [7:0] _2550;
    wire [7:0] _2553;
    wire [7:0] _2737;
    wire [7:0] _2738;
    wire [7:0] _2601;
    wire [7:0] _2599;
    wire [7:0] _2598;
    wire [7:0] _2597;
    wire [7:0] _2596;
    reg [7:0] _2600;
    wire [7:0] _2602;
    wire [7:0] _2603;
    wire [7:0] _2594;
    wire [7:0] _2595;
    wire [7:0] _2604;
    wire [7:0] _2638;
    wire [7:0] _2639;
    wire [7:0] _2641;
    wire [7:0] _2643;
    wire [7:0] _24;
    reg [7:0] f_poe;
    wire [7:0] _2739;
    wire [7:0] _2764;
    wire _2734;
    wire _2733;
    wire _2731;
    wire _2732;
    wire _2730;
    wire _2729;
    wire _2728;
    wire [2:0] _2727;
    reg _2735;
    wire _2725;
    wire _2724;
    wire _2722;
    wire _2723;
    wire _2721;
    wire _2720;
    wire _2719;
    wire [2:0] _2718;
    reg _2726;
    wire _2716;
    wire _2715;
    wire _2713;
    wire _2714;
    wire _2712;
    wire _2711;
    wire _2710;
    wire [2:0] _2709;
    reg _2717;
    wire _2707;
    wire _2706;
    wire _2704;
    wire _2705;
    wire _2703;
    wire _2702;
    wire _2701;
    wire [2:0] _2700;
    reg _2708;
    wire _2698;
    wire _2697;
    wire _2695;
    wire _2696;
    wire _2694;
    wire _2693;
    wire _2692;
    wire [2:0] _2691;
    reg _2699;
    wire _2689;
    wire _2688;
    wire _2686;
    wire _2687;
    wire _2685;
    wire _2684;
    wire _2683;
    wire [2:0] _2682;
    reg _2690;
    wire _2680;
    wire _2679;
    wire _2677;
    wire _2678;
    wire _2676;
    wire _2675;
    wire _2674;
    wire [2:0] _2673;
    reg _2681;
    wire _2671;
    wire _2670;
    wire _2666;
    wire _2667;
    wire _2665;
    wire _2664;
    wire [2:0] _2756;
    wire _2753;
    wire [1:0] _2754;
    wire [3:0] _2755;
    wire [6:0] _2757;
    wire [7:0] _2758;
    wire [7:0] _2759;
    wire _2635;
    wire _2634;
    wire _2633;
    wire _2631;
    wire _2632;
    wire _2629;
    wire _2630;
    wire _2626;
    wire _2627;
    wire _2628;
    wire _2623;
    wire _2624;
    wire _2625;
    wire _2620;
    wire _2619;
    wire _2621;
    wire _2618;
    wire _2622;
    wire [7:0] _2636;
    wire _2605;
    wire _2611;
    wire [7:0] _2637;
    wire [7:0] _2751;
    wire [7:0] _2747;
    wire [7:0] _2745;
    wire [7:0] _2744;
    wire [7:0] _2743;
    wire [7:0] _2742;
    reg [7:0] _2746;
    wire [7:0] _2748;
    wire [7:0] _2749;
    wire [7:0] _2592;
    wire [7:0] _2590;
    wire [7:0] _2589;
    wire [7:0] _2588;
    wire [7:0] _2587;
    reg [7:0] _2591;
    wire [7:0] _2593;
    wire [7:0] _2740;
    wire [7:0] _2741;
    wire [7:0] _2750;
    wire [7:0] _2752;
    wire [7:0] _2760;
    wire [1:0] _2580;
    wire _2581;
    wire _2582;
    wire _2583;
    wire [7:0] _2761;
    wire [7:0] _2763;
    wire [7:0] _26;
    reg [7:0] f_pout;
    wire _2661;
    wire [23:0] _2656;
    wire [2:0] _2657;
    reg _2672;
    wire [7:0] _2736;
    wire [7:0] _2765;
    reg [1:0] _2809;
    wire [3:0] _2816;
    reg _2775;
    wire [3:0] _2782;
    reg [1:0] _2771;
    wire [1:0] _2768;
    wire [3:0] _2772;
    wire [3:0] _2767;
    wire [1:0] _2766;
    reg [3:0] _2817;
    reg _2822;
    wire _7050;
    wire _7049;
    wire [7:0] _7051;
    wire [7:0] _2878;
    wire [7:0] _32;
    reg [7:0] _2857;
    wire [7:0] _33;
    wire [7:0] _7044;
    wire [4:0] _3088;
    wire _3089;
    wire _3090;
    reg [7:0] _3091;
    wire [4:0] _3082;
    wire _3083;
    wire _3084;
    reg [7:0] _3085;
    wire [4:0] _3076;
    wire _3077;
    wire _3078;
    reg [7:0] _3079;
    wire [4:0] _3070;
    wire _3071;
    wire _3072;
    reg [7:0] _3073;
    wire [4:0] _3064;
    wire _3065;
    wire _3066;
    reg [7:0] _3067;
    wire [4:0] _3058;
    wire _3059;
    wire _3060;
    reg [7:0] _3061;
    wire [4:0] _3052;
    wire _3053;
    wire _3054;
    reg [7:0] _3055;
    wire [4:0] _3046;
    wire _3047;
    wire _3048;
    reg [7:0] _3049;
    wire [4:0] _3040;
    wire _3041;
    wire _3042;
    reg [7:0] _3043;
    wire [4:0] _3034;
    wire _3035;
    wire _3036;
    reg [7:0] _3037;
    wire [4:0] _3028;
    wire _3029;
    wire _3030;
    reg [7:0] _3031;
    wire [4:0] _3022;
    wire _3023;
    wire _3024;
    reg [7:0] _3025;
    wire [4:0] _3016;
    wire _3017;
    wire _3018;
    reg [7:0] _3019;
    wire [4:0] _3010;
    wire _3011;
    wire _3012;
    reg [7:0] _3013;
    wire [4:0] _3004;
    wire _3005;
    wire _3006;
    reg [7:0] _3007;
    wire [4:0] _2998;
    wire _2999;
    wire _3000;
    reg [7:0] _3001;
    wire [4:0] _2992;
    wire _2993;
    wire _2994;
    reg [7:0] _2995;
    wire [4:0] _2986;
    wire _2987;
    wire _2988;
    reg [7:0] _2989;
    wire [4:0] _2980;
    wire _2981;
    wire _2982;
    reg [7:0] _2983;
    wire [4:0] _2974;
    wire _2975;
    wire _2976;
    reg [7:0] _2977;
    wire [4:0] _2968;
    wire _2969;
    wire _2970;
    reg [7:0] _2971;
    wire [4:0] _2962;
    wire _2963;
    wire _2964;
    reg [7:0] _2965;
    wire [4:0] _2956;
    wire _2957;
    wire _2958;
    reg [7:0] _2959;
    wire [4:0] _2950;
    wire _2951;
    wire _2952;
    reg [7:0] _2953;
    wire [4:0] _2944;
    wire _2945;
    wire _2946;
    reg [7:0] _2947;
    wire [4:0] _2938;
    wire _2939;
    wire _2940;
    reg [7:0] _2941;
    wire [4:0] _2932;
    wire _2933;
    wire _2934;
    reg [7:0] _2935;
    wire [4:0] _2926;
    wire _2927;
    wire _2928;
    reg [7:0] _2929;
    wire [4:0] _2920;
    wire _2921;
    wire _2922;
    reg [7:0] _2923;
    wire [4:0] _2914;
    wire _2915;
    wire _2916;
    reg [7:0] _2917;
    wire [4:0] _2908;
    wire _2909;
    wire _2910;
    reg [7:0] _2911;
    wire [4:0] _2902;
    wire [4:0] _2885;
    wire [4:0] _2886;
    wire [4:0] _34;
    reg [4:0] _2883;
    wire _2903;
    wire _2904;
    reg [7:0] _2905;
    wire [4:0] _2898;
    wire [4:0] _2899;
    wire [4:0] _35;
    reg [4:0] _2896;
    reg [7:0] _3092;
    wire [7:0] _36;
    wire [7:0] _7041;
    wire [7:0] _7035;
    wire [7:0] _7034;
    wire [7:0] _7033;
    wire [7:0] _7032;
    wire [7:0] _7031;
    wire [2:0] _3454;
    wire _3455;
    wire _3456;
    wire [47:0] _3453;
    reg [47:0] _3457;
    wire [2:0] _3448;
    wire _3449;
    wire _3450;
    reg [47:0] _3451;
    wire [2:0] _3442;
    wire _3443;
    wire _3444;
    reg [47:0] _3445;
    wire [2:0] _3436;
    wire _3437;
    wire _3438;
    reg [47:0] _3439;
    wire [2:0] _3430;
    wire _3431;
    wire _3432;
    reg [47:0] _3433;
    wire [2:0] _3424;
    wire _3425;
    wire _3426;
    reg [47:0] _3427;
    wire [2:0] _3418;
    wire _3419;
    wire _3420;
    reg [47:0] _3421;
    wire [2:0] _3101;
    wire [2:0] _3102;
    wire [2:0] _37;
    reg [2:0] _3099;
    wire _3413;
    wire _3414;
    wire [1:0] _2804;
    wire [1:0] _2806;
    wire [2:0] _3393;
    wire [28:0] _3110;
    wire [28:0] _3109;
    wire [28:0] _3112;
    wire [28:0] _3113;
    wire [2:0] _3106;
    wire _3108;
    wire [28:0] _3114;
    wire [28:0] _38;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3391;
    wire [2:0] _3132;
    wire _3128;
    wire _3129;
    wire _3126;
    wire _3130;
    wire [2:0] _3133;
    wire _3123;
    wire _3124;
    wire _3121;
    wire _3120;
    wire _3122;
    wire _3125;
    wire [2:0] _3135;
    wire _3116;
    wire [2:0] _3136;
    wire [2:0] _39;
    reg [2:0] _3119;
    wire _3382;
    wire [2:0] _3384;
    wire [2:0] _3153;
    wire _3149;
    wire _3150;
    wire _3147;
    wire _3151;
    wire [2:0] _3154;
    wire _3144;
    wire _3145;
    wire _3142;
    wire _3141;
    wire _3143;
    wire _3146;
    wire [2:0] _3156;
    wire _3137;
    wire [2:0] _3157;
    wire [2:0] _40;
    reg [2:0] _3140;
    wire _3379;
    wire [2:0] _3381;
    wire [2:0] _3385;
    wire [2:0] _3174;
    wire _3170;
    wire _3171;
    wire _3168;
    wire _3172;
    wire [2:0] _3175;
    wire _3165;
    wire _3166;
    wire _3163;
    wire _3162;
    wire _3164;
    wire _3167;
    wire [2:0] _3177;
    wire _3158;
    wire [2:0] _3178;
    wire [2:0] _41;
    reg [2:0] _3161;
    wire _3375;
    wire [2:0] _3377;
    wire [2:0] _3195;
    wire _3191;
    wire _3192;
    wire _3189;
    wire _3193;
    wire [2:0] _3196;
    wire _3186;
    wire _3187;
    wire _3184;
    wire _3183;
    wire _3185;
    wire _3188;
    wire [2:0] _3198;
    wire _3179;
    wire [2:0] _3199;
    wire [2:0] _42;
    reg [2:0] _3182;
    wire _3372;
    wire [2:0] _3374;
    wire [2:0] _3378;
    wire [2:0] _3386;
    wire [2:0] _3216;
    wire _3212;
    wire _3213;
    wire _3210;
    wire _3214;
    wire [2:0] _3217;
    wire _3207;
    wire _3208;
    wire _3205;
    wire _3204;
    wire _3206;
    wire _3209;
    wire [2:0] _3219;
    wire _3200;
    wire [2:0] _3220;
    wire [2:0] _43;
    reg [2:0] _3203;
    wire _3367;
    wire [2:0] _3369;
    wire [2:0] _3237;
    wire _3233;
    wire _3234;
    wire _3231;
    wire _3235;
    wire [2:0] _3238;
    wire _3228;
    wire _3229;
    wire _3226;
    wire _3225;
    wire _3227;
    wire _3230;
    wire [2:0] _3240;
    wire _3221;
    wire [2:0] _3241;
    wire [2:0] _44;
    reg [2:0] _3224;
    wire _3364;
    wire [2:0] _3366;
    wire [2:0] _3370;
    wire [2:0] _3258;
    wire _3254;
    wire _3255;
    wire _3252;
    wire _3256;
    wire [2:0] _3259;
    wire _3249;
    wire _3250;
    wire _3247;
    wire _3246;
    wire _3248;
    wire _3251;
    wire [2:0] _3261;
    wire _3242;
    wire [2:0] _3262;
    wire [2:0] _45;
    reg [2:0] _3245;
    wire _3360;
    wire [2:0] _3362;
    wire [2:0] _3279;
    wire _3275;
    wire _3276;
    wire _3273;
    wire _3277;
    wire [2:0] _3280;
    wire _3270;
    wire _3271;
    wire _3268;
    wire _3267;
    wire _3269;
    wire _3272;
    wire [2:0] _3282;
    wire _3263;
    wire [2:0] _3283;
    wire [2:0] _46;
    reg [2:0] _3266;
    wire _3357;
    wire [2:0] _3359;
    wire [2:0] _3363;
    wire [2:0] _3371;
    wire [2:0] _3387;
    wire _3352;
    wire _3351;
    wire _3353;
    wire _3349;
    wire _3348;
    wire _3350;
    wire _3354;
    wire _3345;
    wire _3344;
    wire _3346;
    wire _3342;
    wire _3341;
    wire _3343;
    wire _3347;
    wire _3355;
    wire [2:0] _3388;
    wire _3330;
    wire _3329;
    wire _3331;
    wire [2:0] _3333;
    wire _3325;
    wire _3324;
    wire _3326;
    wire [2:0] _3328;
    wire _3334;
    wire [2:0] _3335;
    wire _3318;
    wire _3317;
    wire _3319;
    wire [2:0] _3321;
    wire _3313;
    wire _3312;
    wire _3314;
    wire [2:0] _3316;
    wire _3322;
    wire [2:0] _3323;
    wire _3336;
    wire [2:0] _3337;
    wire _3304;
    wire _3303;
    wire _3305;
    wire [2:0] _3307;
    wire _3299;
    wire _3298;
    wire _3300;
    wire [2:0] _3302;
    wire _3308;
    wire [2:0] _3309;
    wire _3292;
    wire _3291;
    wire _3293;
    wire [2:0] _3295;
    wire _3287;
    wire _3286;
    wire _3288;
    wire [2:0] _3290;
    wire _3296;
    wire [2:0] _3297;
    wire _3310;
    wire [2:0] _3311;
    wire _3338;
    wire [2:0] _3339;
    wire [2:0] _3340;
    wire [2:0] _3389;
    wire [2:0] _3284;
    wire _3390;
    wire [28:0] _3392;
    wire [31:0] _3394;
    wire [47:0] _3395;
    reg [47:0] _3398;
    wire [47:0] _47;
    reg [47:0] _3415;
    wire [2:0] _3408;
    wire [2:0] _3409;
    wire [2:0] _48;
    reg [2:0] _3406;
    reg [47:0] _3458;
    wire [47:0] _49;
    wire [7:0] _7030;
    wire [2:0] _7029;
    reg [7:0] _7036;
    wire [7:0] _7038;
    wire [7:0] _7027;
    wire [7:0] _7026;
    wire [7:0] _7025;
    wire [31:0] _51;
    wire _3459;
    wire _3460;
    wire [31:0] _3462;
    wire [31:0] _52;
    wire [7:0] _7024;
    wire [1:0] _7023;
    reg [7:0] _7028;
    wire [3:0] _7017;
    wire [7:0] _7018;
    wire [7:0] _7015;
    wire [3:0] _7013;
    wire [7:0] _7014;
    wire [23:0] _3463;
    wire [23:0] _53;
    wire [7:0] _7011;
    wire [7:0] _7010;
    wire [7:0] _7009;
    wire [7:0] _7008;
    wire [7:0] _7007;
    wire [7:0] _3498;
    wire [7:0] _3499;
    wire _3495;
    wire _3496;
    wire _3487;
    wire _3484;
    wire _3485;
    wire _3481;
    wire _3478;
    wire _3479;
    wire _3480;
    wire _3482;
    wire _3486;
    wire _3488;
    wire _3474;
    wire _3489;
    wire _3490;
    wire _3497;
    wire [7:0] _3500;
    wire [7:0] _3502;
    wire [7:0] _54;
    reg [7:0] _3493;
    wire [7:0] _3541;
    wire _3537;
    wire _3538;
    wire _3529;
    wire _3526;
    wire _3527;
    wire _3523;
    wire _3520;
    wire _3521;
    wire _3522;
    wire _3524;
    wire _3528;
    wire _3530;
    wire _3473;
    wire _3515;
    wire _3516;
    wire _3531;
    wire _3532;
    wire _3539;
    wire [7:0] _3542;
    wire [7:0] _3544;
    wire [7:0] _55;
    reg [7:0] _3535;
    wire [7:0] _3580;
    wire _3576;
    wire _3577;
    wire _3570;
    wire _3571;
    wire _3578;
    wire [7:0] _3581;
    wire [7:0] _3583;
    wire [7:0] _56;
    reg [7:0] _3574;
    wire [7:0] _3593;
    wire _3589;
    wire _3590;
    wire _3591;
    wire [7:0] _3594;
    wire [7:0] _3596;
    wire [7:0] _57;
    reg [7:0] _3587;
    wire [7:0] _3625;
    wire _3621;
    wire _3622;
    wire _3623;
    wire [7:0] _3626;
    wire _3610;
    wire _3609;
    wire _3611;
    wire _3612;
    wire _58;
    reg _3466;
    wire [7:0] _3628;
    wire [7:0] _59;
    reg [7:0] _3619;
    wire [39:0] _3629;
    wire [39:0] _60;
    wire [7:0] _7006;
    wire [3:0] _7005;
    reg [7:0] _7020;
    wire [6:0] _61;
    wire [7:0] _7001;
    wire [7:0] _7000;
    wire [4:0] _6997;
    wire _6995;
    wire [7:0] _6998;
    wire [7:0] _6994;
    wire [7:0] _6993;
    wire [7:0] _6992;
    wire [7:0] _6991;
    wire _3683;
    wire _3645;
    wire _3679;
    wire _3684;
    wire _3686;
    wire _62;
    reg _3682;
    wire _63;
    wire _64;
    wire _65;
    wire [7:0] _6990;
    wire [3:0] _3695;
    wire _3697;
    wire [7:0] _3698;
    wire [7:0] _3699;
    wire [7:0] _66;
    reg [7:0] _2649;
    wire [3:0] _3700;
    wire _3702;
    wire [7:0] _3703;
    wire [7:0] _3704;
    wire [7:0] _67;
    reg [7:0] _2652;
    wire [3:0] _3705;
    wire _3707;
    wire [7:0] _3708;
    wire [7:0] _3709;
    wire [7:0] _68;
    reg [7:0] _2655;
    wire [3:0] _6988;
    reg [7:0] _7003;
    wire [7:0] _6984;
    wire [2:0] _3743;
    wire [2:0] _3731;
    wire [2:0] _3732;
    wire [2:0] _3744;
    wire [2:0] _3746;
    wire [2:0] _3748;
    wire [2:0] _69;
    reg [2:0] _3728;
    wire [7:0] _3789;
    wire [2:0] _3782;
    wire [2:0] _3770;
    wire [2:0] _3771;
    wire [2:0] _3783;
    wire [2:0] _3785;
    wire [2:0] _3787;
    wire [2:0] _70;
    reg [2:0] _3767;
    wire [7:0] _3788;
    wire [15:0] _3790;
    wire [15:0] _71;
    wire [7:0] _6983;
    wire [7:0] _6982;
    wire [7:0] _6981;
    wire [23:0] _3795;
    wire [23:0] _3807;
    wire [3:0] _3803;
    wire _3805;
    wire _3801;
    wire _3799;
    wire _3802;
    wire _3806;
    wire [23:0] _3808;
    wire [23:0] _3809;
    wire [23:0] _3810;
    wire [23:0] _72;
    reg [23:0] _3796;
    wire [7:0] _6980;
    wire [31:0] _3811;
    wire [31:0] _3812;
    wire [31:0] _73;
    reg [31:0] ts_reg;
    wire [31:0] _74;
    wire [7:0] _6979;
    wire [5:0] _75;
    wire [7:0] _6978;
    wire [2:0] _3885;
    wire [2:0] _3887;
    wire [2:0] _76;
    reg [2:0] _3884;
    wire [2:0] _77;
    wire _3880;
    wire [2:0] _3870;
    wire [2:0] _3867;
    wire [2:0] _3871;
    wire [2:0] _3863;
    wire [2:0] _3864;
    wire [2:0] _3872;
    wire _3855;
    wire _3848;
    wire _3849;
    wire _3850;
    wire _3851;
    wire _3856;
    wire _3857;
    wire _3843;
    wire _3844;
    wire _3845;
    wire _3840;
    wire _3841;
    wire _3895;
    wire _3897;
    wire [1:0] _3899;
    wire _3892;
    wire _3894;
    wire [1:0] _3901;
    wire [1:0] _3902;
    wire [1:0] _78;
    reg [1:0] _3837;
    wire _3838;
    wire _3839;
    wire _3842;
    wire _3846;
    wire _79;
    reg _1329;
    wire _3831;
    wire _3830;
    wire _3832;
    wire _3828;
    wire _3825;
    wire _3820;
    wire _3821;
    wire _3822;
    wire _3823;
    wire _3826;
    wire [1:0] _1395;
    wire [1:0] _1394;
    wire _1396;
    wire _3905;
    wire _1309;
    wire _1310;
    wire _3906;
    wire _80;
    reg _1371;
    wire _3827;
    wire _3829;
    wire _3833;
    wire _3817;
    wire _3816;
    wire _3818;
    wire _3834;
    wire _3847;
    wire _3858;
    wire [2:0] _3873;
    wire _3875;
    wire _3876;
    wire _3881;
    wire _3913;
    wire _3909;
    wire _3908;
    wire _3910;
    wire _3911;
    wire _81;
    reg _3632;
    wire _3915;
    wire _82;
    reg _3879;
    wire _83;
    wire _84;
    wire [7:0] _85;
    reg [7:0] _1269;
    wire [7:0] _1266;
    wire _3614;
    wire _3615;
    wire _3916;
    wire _3917;
    wire _86;
    reg _1261;
    wire _1257;
    wire _1258;
    wire _3613;
    wire _3616;
    wire _3919;
    wire _3921;
    wire _87;
    reg _2815;
    wire _88;
    wire _3584;
    wire _3926;
    wire _3928;
    wire _89;
    reg _3924;
    wire _90;
    wire _3929;
    wire f_pkt_drop1;
    wire _91;
    wire _3931;
    wire f_pkt_drop0;
    wire _92;
    wire _3938;
    wire _3936;
    wire _3568;
    wire _3561;
    wire _3569;
    wire _3513;
    wire _3509;
    wire _3514;
    wire _3933;
    wire _93;
    wire _3934;
    wire _3935;
    wire _3937;
    wire _3939;
    wire _3941;
    wire _3943;
    wire _94;
    reg _2812;
    wire _95;
    wire [7:0] _6976;
    wire _3945;
    wire [7:0] _3946;
    wire [7:0] _3947;
    wire [7:0] _96;
    reg [7:0] _2646;
    wire [7:0] _6975;
    wire [7:0] _6973;
    wire [7:0] _6971;
    wire _97;
    wire _98;
    wire _99;
    wire _6968;
    wire _100;
    wire _6967;
    wire _2776;
    wire _2777;
    wire _101;
    wire _3956;
    wire _3957;
    wire _3959;
    wire _3950;
    wire _3949;
    wire _3951;
    wire _3952;
    wire _102;
    reg _3955;
    wire _3961;
    wire _3963;
    wire _103;
    reg _2850;
    wire [3:0] _3983;
    wire [3:0] _3981;
    wire [3:0] _3984;
    wire _3402;
    wire [2:0] _3969;
    wire _3971;
    wire _3967;
    wire _3968;
    wire _3972;
    wire _3975;
    wire _104;
    reg _3401;
    wire _3403;
    wire _3094;
    wire _3095;
    reg _3978;
    wire _105;
    wire _3096;
    wire _3979;
    wire [3:0] _3985;
    reg [3:0] _3988;
    wire [3:0] _106;
    wire _2844;
    wire _2845;
    wire [4:0] _3992;
    wire [3:0] _3989;
    wire _3991;
    wire [4:0] _3993;
    wire [4:0] _3994;
    wire [4:0] _107;
    reg [4:0] _2837;
    wire [5:0] _2838;
    wire _2839;
    wire _2840;
    wire _2834;
    wire _2841;
    wire [5:0] _2824;
    wire [4:0] _3999;
    wire _3998;
    wire [5:0] _4000;
    wire [3:0] _3995;
    wire _3997;
    wire [5:0] _4001;
    wire [5:0] _4002;
    wire [5:0] _108;
    reg [5:0] _2825;
    wire [4:0] _2826;
    wire _2828;
    wire [4:0] _2830;
    wire [5:0] _2831;
    wire _2832;
    wire _2833;
    wire _2842;
    wire _2846;
    wire _2847;
    wire _2851;
    wire _109;
    wire _4008;
    wire _4010;
    wire _4006;
    wire _4012;
    wire _4013;
    wire _4014;
    wire _4004;
    wire _4015;
    wire _4017;
    wire _110;
    reg _2781;
    wire _111;
    wire [1:0] _6900;
    wire [1:0] _6896;
    wire _6887;
    wire [1:0] _6889;
    wire _6886;
    wire [1:0] _6891;
    wire _6885;
    wire [1:0] _6893;
    wire [1:0] _6894;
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
    wire [2:0] _6625;
    wire [5:0] _4034;
    wire [5:0] _4021;
    wire [5:0] _112;
    reg [5:0] _4020;
    wire _4024;
    wire [5:0] _4025;
    wire [5:0] _4026;
    wire [5:0] _4035;
    wire _4022;
    wire [5:0] _4036;
    wire [5:0] _4037;
    wire [5:0] _113;
    reg [5:0] _1265;
    wire [5:0] _4030;
    wire [5:0] _4029;
    wire [5:0] _4028;
    wire [5:0] _4027;
    reg [5:0] _4031;
    wire _4032;
    wire _4033;
    wire [2:0] _6621;
    wire _6616;
    wire [2:0] _6618;
    wire [7:0] _2799;
    wire _2801;
    wire _2802;
    wire _2797;
    wire _2798;
    wire f_unexp_now;
    wire _4041;
    wire _4042;
    wire _4044;
    wire _4045;
    wire _4040;
    wire _4038;
    wire _4046;
    wire _114;
    reg _2794;
    wire _2795;
    wire [15:0] _6607;
    wire [15:0] _6608;
    wire _6604;
    wire _6605;
    wire _6606;
    wire [15:0] _6609;
    wire [2:0] _6549;
    wire [2:0] _6547;
    wire [2:0] _6546;
    wire [2:0] _6545;
    wire [2:0] _6544;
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
    wire [7:0] _4051;
    wire [7:0] _4052;
    wire _4048;
    wire [7:0] _4050;
    wire _4047;
    wire [7:0] _4053;
    wire [7:0] _4055;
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
    wire [1:0] _4056;
    wire [1:0] _4057;
    wire [1:0] _116;
    reg [1:0] _705;
    wire _707;
    wire _884;
    wire _921;
    wire _881;
    wire _4061;
    wire _4059;
    wire _4062;
    wire _4064;
    wire _4066;
    wire _117;
    reg _698;
    wire [15:0] _4081;
    wire [15:0] _4089;
    wire _4091;
    wire _4068;
    wire _4092;
    wire _4094;
    wire _4095;
    wire _4096;
    wire _4097;
    wire _4099;
    wire _4101;
    wire _118;
    reg _695;
    wire _4109;
    wire _4110;
    wire [4:0] _4105;
    wire _4107;
    wire _4102;
    wire _4104;
    wire _4108;
    wire _4111;
    wire [7:0] _4112;
    wire [7:0] _4113;
    wire [7:0] _119;
    reg [7:0] _4087;
    wire _4121;
    wire _4122;
    wire [4:0] _4117;
    wire _4119;
    wire _4114;
    wire _4116;
    wire _4120;
    wire _4123;
    wire [7:0] _4124;
    wire [7:0] _4125;
    wire [7:0] _120;
    reg [7:0] _4084;
    wire [15:0] _4088;
    wire _4133;
    wire _4134;
    wire [4:0] _4129;
    wire _4131;
    wire _4126;
    wire _4128;
    wire _4132;
    wire _4135;
    wire [7:0] _4136;
    wire [7:0] _4137;
    wire [7:0] _121;
    reg [7:0] _4079;
    wire _4145;
    wire _4146;
    wire [4:0] _4141;
    wire _4143;
    wire _4138;
    wire _4140;
    wire _4144;
    wire _4147;
    wire [7:0] _4148;
    wire [7:0] _4149;
    wire [7:0] _122;
    reg [7:0] _4076;
    wire [15:0] _4080;
    wire [15:0] _4188;
    wire [15:0] _4189;
    wire [15:0] _4190;
    wire _4192;
    wire _4163;
    wire _4164;
    wire _4166;
    wire _4167;
    wire _4168;
    wire _4169;
    wire _4171;
    wire _123;
    reg g_crc_bad;
    wire _4165;
    wire _4182;
    wire [5:0] _4180;
    wire _4181;
    wire _4183;
    wire _4184;
    wire _4185;
    wire _4186;
    wire _4187;
    wire _4175;
    wire _4173;
    wire _4172;
    wire _4174;
    wire _4176;
    wire _124;
    reg g_resid_chk;
    wire _4193;
    wire _4195;
    wire _4197;
    wire _125;
    reg _692;
    wire _4201;
    wire _4199;
    wire _4202;
    wire _4204;
    wire _4206;
    wire _126;
    reg _684;
    wire [15:0] _4221;
    wire [15:0] _4229;
    wire _4231;
    wire _4208;
    wire _4232;
    wire _4234;
    wire _4235;
    wire _4236;
    wire _4237;
    wire _4239;
    wire _4241;
    wire _127;
    reg _681;
    wire _4249;
    wire _4250;
    wire [4:0] _4245;
    wire _4247;
    wire _4242;
    wire _4244;
    wire _4248;
    wire _4251;
    wire [7:0] _4252;
    wire [7:0] _4253;
    wire [7:0] _128;
    reg [7:0] _4227;
    wire _4261;
    wire _4262;
    wire [4:0] _4257;
    wire _4259;
    wire _4254;
    wire _4256;
    wire _4260;
    wire _4263;
    wire [7:0] _4264;
    wire [7:0] _4265;
    wire [7:0] _129;
    reg [7:0] _4224;
    wire [15:0] _4228;
    wire _4273;
    wire _4274;
    wire [4:0] _4269;
    wire _4271;
    wire _4266;
    wire _4268;
    wire _4272;
    wire _4275;
    wire [7:0] _4276;
    wire [7:0] _4277;
    wire [7:0] _130;
    reg [7:0] _4219;
    wire _4285;
    wire _4286;
    wire [4:0] _4281;
    wire _4283;
    wire _4278;
    wire _4280;
    wire _4284;
    wire _4287;
    wire [7:0] _4288;
    wire [7:0] _4289;
    wire [7:0] _131;
    reg [7:0] _4216;
    wire [15:0] _4220;
    wire [15:0] _4328;
    wire [15:0] _4329;
    wire [15:0] _4330;
    wire _4332;
    wire _4303;
    wire _4304;
    wire _4306;
    wire _4307;
    wire _4308;
    wire _4309;
    wire _4311;
    wire _132;
    reg g_crc_bad_0;
    wire _4305;
    wire _4322;
    wire _4321;
    wire _4323;
    wire _4324;
    wire _4325;
    wire _4326;
    wire _4327;
    wire _4315;
    wire _4313;
    wire _4312;
    wire _4314;
    wire _4316;
    wire _133;
    reg g_resid_chk_0;
    wire _4333;
    wire _4335;
    wire _4337;
    wire _134;
    reg _678;
    wire _4339;
    wire [7:0] _4340;
    wire [7:0] _4341;
    wire [7:0] _135;
    reg [7:0] _668;
    wire [6:0] _669;
    wire [6:0] _665;
    wire _670;
    wire [15:0] _662;
    wire _4346;
    wire _4345;
    wire _4347;
    wire _4344;
    wire _4348;
    wire _4343;
    wire _4349;
    wire [14:0] _4342;
    wire [15:0] _4350;
    wire [15:0] _136;
    reg [15:0] _663;
    wire _664;
    wire [5:0] _659;
    wire [5:0] _4369;
    wire [5:0] _4367;
    wire [5:0] _4370;
    wire _2891;
    wire _2892;
    wire _4352;
    wire _3964;
    wire _3965;
    wire _4353;
    wire _4356;
    wire _137;
    reg _2889;
    wire _2893;
    wire _2879;
    wire _4363;
    wire _4359;
    wire _4357;
    wire _4358;
    wire _4360;
    wire _4364;
    wire f_rx_push;
    wire _2880;
    wire _4365;
    wire [5:0] _4371;
    reg [5:0] _4374;
    wire [5:0] _139;
    wire _660;
    wire _656;
    wire [6:0] _6360;
    wire [7:0] _6361;
    wire _6358;
    wire _6357;
    wire _6356;
    wire _6355;
    wire _6354;
    wire _6353;
    wire _6352;
    wire _6351;
    wire [7:0] _6359;
    wire [5:0] _6343;
    wire [5:0] _6341;
    wire [5:0] _6344;
    wire _3472;
    wire _4398;
    wire _4395;
    wire _4380;
    wire _140;
    reg _3854;
    wire _4396;
    wire _3467;
    wire _3468;
    wire _2292;
    wire [2:0] _2286;
    wire _2281;
    wire g_tx_bit;
    wire _2282;
    wire _2283;
    wire _2284;
    wire [2:0] _2287;
    wire _2289;
    wire _2290;
    wire _2251;
    wire _2291;
    wire _2293;
    reg _2296;
    wire _2247;
    wire [5:0] _2234;
    wire _2239;
    wire _2240;
    wire [9:0] _2230;
    wire _2232;
    wire _2233;
    wire _2241;
    wire _6325;
    wire _6326;
    wire _6327;
    wire [1:0] _6330;
    wire _6318;
    wire _6319;
    wire _6320;
    wire _6321;
    wire [1:0] _6323;
    wire [2:0] _6304;
    wire [2:0] _6301;
    wire _6297;
    wire _6295;
    wire _6296;
    wire _6298;
    wire [2:0] _6302;
    wire _6293;
    wire [2:0] _6305;
    wire _6306;
    wire [2:0] _6287;
    wire _6283;
    wire _6281;
    wire _6282;
    wire _6284;
    wire [2:0] _6288;
    wire _6279;
    wire [2:0] _6290;
    wire _6291;
    wire _6307;
    wire _6308;
    wire _6309;
    wire _6275;
    wire _6273;
    wire _6276;
    wire [15:0] _6268;
    wire _6269;
    wire _6266;
    wire _6270;
    wire _6264;
    wire _6265;
    wire _6271;
    wire _6277;
    wire _6310;
    wire [1:0] _6312;
    wire [1:0] _6314;
    wire [1:0] _6260;
    wire _6254;
    wire [1:0] _6256;
    wire [1:0] _6258;
    wire [1:0] _6261;
    wire _4619;
    wire _4620;
    wire _141;
    reg _4383;
    wire _4632;
    wire _4630;
    wire _4631;
    reg _4633;
    wire _4634;
    wire _4635;
    wire _4627;
    wire _4624;
    wire _4621;
    wire _4622;
    wire _4625;
    wire _4626;
    wire _4628;
    wire _4636;
    wire _4638;
    wire _4640;
    wire _4642;
    wire _4644;
    wire _142;
    reg f_lane0_out;
    wire _3723;
    wire _3724;
    wire _2168;
    wire [13:0] _2156;
    wire [15:0] _2157;
    wire [14:0] _2153;
    wire [15:0] _2154;
    wire [15:0] _2158;
    wire [14:0] _2150;
    wire [15:0] _2151;
    wire _2148;
    wire [15:0] _2159;
    wire [15:0] _2161;
    reg [15:0] _2164;
    wire _2165;
    wire [13:0] _2139;
    wire [15:0] _2140;
    wire [14:0] _2136;
    wire [15:0] _2137;
    wire [15:0] _2141;
    wire [14:0] _2133;
    wire [15:0] _2134;
    wire _2131;
    wire [15:0] _2142;
    reg [15:0] _2145;
    wire _2146;
    wire _2130;
    wire _2147;
    wire _2166;
    wire _2169;
    wire _2192;
    wire _3719;
    wire _3720;
    wire _3716;
    wire _3714;
    wire _6228;
    wire _6229;
    wire _6230;
    wire [1:0] _6233;
    wire _6221;
    wire _6222;
    wire _6223;
    wire _6224;
    wire [1:0] _6226;
    wire [2:0] _6207;
    wire [2:0] _6204;
    wire _6200;
    wire _6198;
    wire _6199;
    wire _6201;
    wire [2:0] _6205;
    wire _6196;
    wire [2:0] _6208;
    wire _6209;
    wire [2:0] _6190;
    wire _6186;
    wire _6184;
    wire _6185;
    wire _6187;
    wire [2:0] _6191;
    wire _6182;
    wire [2:0] _6193;
    wire _6194;
    wire _6210;
    wire _6211;
    wire _6212;
    wire _6178;
    wire _6176;
    wire _6179;
    wire [15:0] _6171;
    wire _6172;
    wire _6169;
    wire _6173;
    wire _6167;
    wire _6168;
    wire _6174;
    wire _6180;
    wire _6213;
    wire [1:0] _6215;
    wire [1:0] _6217;
    wire [1:0] _6163;
    wire _6157;
    wire [1:0] _6159;
    wire [1:0] _6161;
    wire [1:0] _6164;
    wire _4675;
    wire _4676;
    wire _143;
    reg _4647;
    wire _4688;
    wire _4686;
    wire _4687;
    reg _4689;
    wire _4690;
    wire _4691;
    wire _4683;
    wire _4680;
    wire _4677;
    wire _4678;
    wire _4681;
    wire _4682;
    wire _4684;
    wire _4692;
    wire _4694;
    wire _4696;
    wire _4698;
    wire _4700;
    wire _144;
    reg f_lane1_out;
    wire _3762;
    wire _3763;
    wire _3758;
    wire _3759;
    wire _3755;
    wire _3753;
    wire _3751;
    wire _3752;
    wire _3754;
    wire _3756;
    wire _3760;
    wire _3761;
    wire _3764;
    wire [1:0] _6166;
    wire _1701;
    wire [13:0] _1689;
    wire [15:0] _1690;
    wire [14:0] _1686;
    wire [15:0] _1687;
    wire [15:0] _1691;
    wire [14:0] _1683;
    wire [15:0] _1684;
    wire _1681;
    wire [15:0] _1692;
    wire [15:0] _1694;
    reg [15:0] _1697;
    wire _1698;
    wire [13:0] _1672;
    wire [15:0] _1673;
    wire [14:0] _1669;
    wire [15:0] _1670;
    wire [15:0] _1674;
    wire [14:0] _1666;
    wire [15:0] _1667;
    wire _1664;
    wire [15:0] _1675;
    reg [15:0] _1678;
    wire _1679;
    wire _1663;
    wire _1680;
    wire _1655;
    wire [19:0] _1623;
    wire [19:0] _1621;
    wire [19:0] _1620;
    wire [19:0] _1622;
    wire [19:0] _1624;
    wire [17:0] _1625;
    wire [19:0] _1626;
    wire [15:0] _1627;
    reg [15:0] _1630;
    wire _1631;
    wire _1632;
    wire [19:0] _1608;
    wire [14:0] _1601;
    wire [15:0] _1602;
    wire [19:0] _1603;
    wire [17:0] _1604;
    wire [19:0] _1606;
    wire [19:0] _1609;
    wire [19:0] _1611;
    wire [17:0] _1612;
    wire [19:0] _1613;
    wire [15:0] _1614;
    reg [15:0] _1617;
    wire _1618;
    wire _1633;
    wire [19:0] _1583;
    wire [19:0] _1585;
    wire [19:0] _1587;
    wire [17:0] _1588;
    wire [19:0] _1589;
    wire [15:0] _1590;
    reg [15:0] _1593;
    wire _1594;
    wire _1595;
    wire [19:0] _1571;
    wire [14:0] _1564;
    wire [15:0] _1565;
    wire [19:0] _1566;
    wire [17:0] _1567;
    wire [19:0] _1569;
    wire [19:0] _1572;
    wire [19:0] _1574;
    wire [17:0] _1575;
    wire [19:0] _1576;
    wire [15:0] _1577;
    reg [15:0] _1580;
    wire _1581;
    wire _1596;
    wire [19:0] _1548;
    wire [19:0] _1547;
    wire [19:0] _1549;
    wire [19:0] _1551;
    wire [17:0] _1552;
    wire [19:0] _1553;
    wire [15:0] _1554;
    reg [15:0] _1557;
    wire _1558;
    wire _1559;
    wire [19:0] _1532;
    wire [14:0] _1525;
    wire [15:0] _1526;
    wire [19:0] _1527;
    wire [17:0] _1528;
    wire [19:0] _1530;
    wire [19:0] _1533;
    wire [19:0] _1535;
    wire [17:0] _1536;
    wire [19:0] _1537;
    wire [15:0] _1538;
    reg [15:0] _1541;
    wire _1545;
    wire _1560;
    wire _1513;
    wire _1514;
    wire _1597;
    wire _6129;
    wire _1506;
    wire _1505;
    wire _1504;
    wire _1503;
    wire _1502;
    wire _1501;
    wire _1500;
    wire _1499;
    reg _1507;
    reg _1510;
    wire _1511;
    wire _6126;
    wire _6127;
    wire _6128;
    wire [15:0] _1646;
    wire [14:0] _1644;
    wire [15:0] _1645;
    wire [15:0] _1647;
    reg [15:0] _1650;
    wire _1651;
    wire _1652;
    wire [15:0] _6089;
    wire [15:0] _6086;
    wire [15:0] _6087;
    wire [15:0] _6090;
    wire [15:0] _6092;
    wire [15:0] _6094;
    wire _4747;
    wire [16:0] _4739;
    reg [16:0] _4742;
    wire [16:0] _4734;
    wire [16:0] _4733;
    wire [16:0] _4735;
    reg [16:0] _4738;
    wire _4711;
    wire _4712;
    wire [4:0] _4707;
    wire _4709;
    wire _4704;
    wire _4706;
    wire _4710;
    wire _4713;
    wire [7:0] _4714;
    wire [7:0] _4715;
    wire [7:0] _145;
    reg [7:0] _4703;
    wire [8:0] _4751;
    wire [7:0] _4753;
    wire [7:0] _4754;
    wire [7:0] _4755;
    wire [7:0] _4757;
    wire [7:0] _146;
    reg [7:0] _4724;
    wire [8:0] _4750;
    wire [8:0] _4752;
    wire _4758;
    wire _4759;
    wire _4760;
    wire _4762;
    wire _147;
    reg g_extra;
    wire [16:0] _4743;
    wire [16:0] _4729;
    wire _4744;
    wire _4727;
    wire _4726;
    wire _4728;
    wire _4745;
    wire _4748;
    wire _4725;
    wire _4749;
    wire [15:0] _6096;
    wire _4720;
    wire _6071;
    wire _6064;
    wire _3672;
    wire _3665;
    wire [2:0] _1737;
    wire [2:0] _6041;
    wire [2:0] _6042;
    wire [2:0] _6037;
    wire _6033;
    wire _6031;
    wire _6032;
    wire _6034;
    wire [2:0] _6038;
    wire _6029;
    wire [2:0] _6043;
    wire [2:0] _6044;
    wire [2:0] _6023;
    wire [2:0] _6024;
    wire [2:0] _6019;
    wire _6015;
    wire _6013;
    wire _6014;
    wire _6016;
    wire [2:0] _6020;
    wire _6011;
    wire [2:0] _6025;
    wire [7:0] _4782;
    wire [7:0] _4783;
    wire [7:0] _148;
    reg [7:0] g_lim;
    wire [15:0] _1759;
    wire _4791;
    wire _4792;
    wire [4:0] _4787;
    wire _4789;
    wire _4784;
    wire _4786;
    wire _4790;
    wire _4793;
    wire [7:0] _4794;
    wire [7:0] _4795;
    wire [7:0] _149;
    reg [7:0] _1753;
    wire _4803;
    wire _4804;
    wire [4:0] _4799;
    wire _4801;
    wire _4796;
    wire _4798;
    wire _4802;
    wire _4805;
    wire [7:0] _4806;
    wire [7:0] _4807;
    wire [7:0] _150;
    reg [7:0] _1750;
    wire [15:0] _1754;
    wire [14:0] _4072;
    wire [15:0] _4073;
    wire [15:0] _4808;
    wire [15:0] _4809;
    wire [15:0] _4810;
    wire [15:0] _4812;
    wire [15:0] _151;
    reg [15:0] g_sr;
    wire [3:0] _4774;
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
    wire [7:0] _152;
    reg [7:0] _4772;
    wire [3:0] _4773;
    wire _4775;
    wire [3:0] _4776;
    wire [7:0] _4778;
    wire [7:0] _4768;
    wire [7:0] _4779;
    wire [15:0] _4780;
    wire _4781;
    wire _4850;
    wire [5:0] _4832;
    wire _4837;
    wire [9:0] _4828;
    wire _4830;
    wire _4826;
    wire _4825;
    wire _4827;
    wire _4831;
    wire _4838;
    wire _4840;
    wire _4841;
    wire _4842;
    wire _4843;
    wire _4844;
    wire _4846;
    wire _4848;
    wire _153;
    reg g_len_cap;
    wire _4851;
    wire _4853;
    wire _154;
    reg g_len_known;
    wire [15:0] _1760;
    wire [15:0] _6003;
    wire [15:0] _6004;
    wire [15:0] _6005;
    wire _5978;
    wire _4671;
    wire _4670;
    wire _4669;
    wire _4668;
    wire _4667;
    wire _4666;
    wire _4665;
    wire _4661;
    wire _4660;
    wire _4659;
    wire _4658;
    wire _4657;
    wire _4656;
    wire _4655;
    wire [7:0] _4857;
    wire [7:0] _155;
    reg [7:0] _4856;
    wire [7:0] _156;
    wire _4590;
    wire _4591;
    reg [7:0] _4592;
    wire _4584;
    wire _4585;
    reg [7:0] _4586;
    wire _4578;
    wire _4579;
    reg [7:0] _4580;
    wire _4572;
    wire _4573;
    reg [7:0] _4574;
    wire _4566;
    wire _4567;
    reg [7:0] _4568;
    wire _4560;
    wire _4561;
    reg [7:0] _4562;
    wire _4554;
    wire _4555;
    reg [7:0] _4556;
    wire _4548;
    wire _4549;
    reg [7:0] _4550;
    wire _4542;
    wire _4543;
    reg [7:0] _4544;
    wire _4536;
    wire _4537;
    reg [7:0] _4538;
    wire _4530;
    wire _4531;
    reg [7:0] _4532;
    wire _4524;
    wire _4525;
    reg [7:0] _4526;
    wire _4518;
    wire _4519;
    reg [7:0] _4520;
    wire _4512;
    wire _4513;
    reg [7:0] _4514;
    wire _4506;
    wire _4507;
    reg [7:0] _4508;
    wire _4500;
    wire _4501;
    reg [7:0] _4502;
    wire _4494;
    wire _4495;
    reg [7:0] _4496;
    wire _4488;
    wire _4489;
    reg [7:0] _4490;
    wire _4482;
    wire _4483;
    reg [7:0] _4484;
    wire _4476;
    wire _4477;
    reg [7:0] _4478;
    wire _4470;
    wire _4471;
    reg [7:0] _4472;
    wire _4464;
    wire _4465;
    reg [7:0] _4466;
    wire _4458;
    wire _4459;
    reg [7:0] _4460;
    wire _4452;
    wire _4453;
    reg [7:0] _4454;
    wire _4446;
    wire _4447;
    reg [7:0] _4448;
    wire _4440;
    wire _4441;
    reg [7:0] _4442;
    wire _4434;
    wire _4435;
    reg [7:0] _4436;
    wire _4428;
    wire _4429;
    reg [7:0] _4430;
    wire _4422;
    wire _4423;
    reg [7:0] _4424;
    wire _4416;
    wire _4417;
    reg [7:0] _4418;
    wire _4410;
    wire _4411;
    reg [7:0] _4412;
    wire [4:0] _4859;
    wire [4:0] _4860;
    wire [4:0] _157;
    reg [4:0] _4402;
    wire _4404;
    wire _4405;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4868;
    wire [7:0] _4866;
    wire [7:0] _4869;
    wire [7:0] _158;
    reg [7:0] _4865;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4910;
    wire [7:0] _4877;
    wire [7:0] _4875;
    wire [7:0] _4878;
    wire [7:0] _159;
    reg [7:0] _4874;
    wire [6:0] _4895;
    wire [7:0] _4896;
    wire [6:0] _4893;
    wire _4891;
    wire _4890;
    wire _4889;
    wire _4888;
    wire _4887;
    wire _4886;
    wire _4885;
    wire _4884;
    wire [2:0] _4882;
    wire [2:0] _4881;
    wire [2:0] _4880;
    wire [2:0] _4879;
    reg [2:0] _4883;
    reg _4892;
    wire [7:0] _4894;
    reg [7:0] _4897;
    wire [7:0] _4898;
    wire [7:0] _160;
    reg [7:0] _655;
    wire _4876;
    wire _4902;
    wire _4870;
    wire _4871;
    wire _4900;
    wire [1:0] _3551;
    wire [1:0] _3550;
    wire [1:0] _3549;
    wire [1:0] _3548;
    reg [1:0] _3552;
    wire [1:0] _3554;
    wire _3556;
    wire _3557;
    reg f_eng_push;
    wire _3566;
    wire _3563;
    wire _3564;
    wire _3562;
    wire _3565;
    wire _3567;
    wire _4903;
    wire _161;
    reg _3547;
    wire [7:0] _4909;
    wire _4867;
    wire _4907;
    wire _3506;
    wire _3507;
    wire _3508;
    wire _4861;
    wire _4862;
    wire _4905;
    wire _4908;
    wire _162;
    reg _3505;
    wire _3511;
    wire _3510;
    wire _3512;
    wire [7:0] _4911;
    wire [7:0] _4912;
    wire [7:0] _163;
    wire [7:0] _164;
    wire _4376;
    wire _4377;
    wire [7:0] _4913;
    wire [7:0] _165;
    reg [7:0] _4391;
    wire [7:0] _4392;
    reg [7:0] _4406;
    wire [4:0] _5726;
    wire _5723;
    wire _3674;
    wire _3675;
    wire _3676;
    wire _3677;
    wire _3658;
    wire _3659;
    wire _3660;
    wire _3656;
    wire _3649;
    wire [2:0] _2204;
    wire [2:0] _5328;
    wire [2:0] _5329;
    wire [2:0] _5324;
    wire _5320;
    wire _5318;
    wire _5319;
    wire _5321;
    wire [2:0] _5325;
    wire _5316;
    wire [2:0] _5330;
    wire [2:0] _5331;
    wire [2:0] _5310;
    wire [2:0] _5311;
    wire [2:0] _5306;
    wire _5302;
    wire _5300;
    wire _5301;
    wire _5303;
    wire [2:0] _5307;
    wire _5298;
    wire [2:0] _5312;
    wire [7:0] _4933;
    wire [7:0] _4934;
    wire [7:0] _166;
    reg [7:0] g_lim_0;
    wire [15:0] _2226;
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
    wire [7:0] _167;
    reg [7:0] _2220;
    wire _4954;
    wire _4955;
    wire [4:0] _4950;
    wire _4952;
    wire _4947;
    wire _4949;
    wire _4953;
    wire _4956;
    wire [7:0] _4957;
    wire [7:0] _4958;
    wire [7:0] _168;
    reg [7:0] _2217;
    wire [15:0] _2221;
    wire [14:0] _4212;
    wire [15:0] _4213;
    wire [15:0] _4959;
    wire [15:0] _4960;
    wire [15:0] _4961;
    wire [15:0] _4963;
    wire [15:0] _169;
    reg [15:0] g_sr_0;
    wire [3:0] _4925;
    wire _4971;
    wire _4972;
    wire [4:0] _4967;
    wire _4969;
    wire _4964;
    wire _4966;
    wire _4970;
    wire _4973;
    wire [7:0] _4974;
    wire [7:0] _4975;
    wire [7:0] _170;
    reg [7:0] _4923;
    wire [3:0] _4924;
    wire _4926;
    wire [3:0] _4927;
    wire [7:0] _4929;
    wire [5:0] _2238;
    wire [7:0] _4919;
    wire [7:0] _4930;
    wire [15:0] _4931;
    wire _4932;
    wire _5001;
    wire [5:0] _4983;
    wire _4988;
    wire [9:0] _4979;
    wire _4981;
    wire _4977;
    wire _4976;
    wire _4978;
    wire _4982;
    wire _4989;
    wire _4991;
    wire _4992;
    wire _4993;
    wire _4994;
    wire _4995;
    wire _4997;
    wire _4999;
    wire _171;
    reg g_len_cap_0;
    wire _5002;
    wire _5004;
    wire _172;
    reg g_len_known_0;
    wire [15:0] _2227;
    wire [15:0] _5290;
    wire [15:0] _5291;
    wire [15:0] _5292;
    wire _5265;
    wire _4615;
    wire _4614;
    wire _4613;
    wire _4612;
    wire _4611;
    wire _4610;
    wire _4609;
    wire _4605;
    wire _4604;
    wire _4603;
    wire _4602;
    wire _4601;
    wire _4600;
    wire _4599;
    wire [7:0] _2876;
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
    reg [11:0] _2377;
    wire [11:0] _2540;
    wire [11:0] _5005;
    wire [11:0] _5006;
    wire [11:0] _173;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2541;
    wire [11:0] _2537;
    wire [11:0] _5007;
    wire [11:0] _5008;
    wire [11:0] _174;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2538;
    wire [11:0] _5009;
    wire [11:0] _175;
    reg [11:0] _2376;
    wire [11:0] _2539;
    wire [11:0] _2542;
    wire [11:0] _2543;
    wire [3:0] _5010;
    wire [3:0] _176;
    reg [3:0] _2860;
    reg [7:0] _2877;
    wire [7:0] _5014;
    wire [7:0] _177;
    reg [7:0] _5013;
    wire [7:0] _178;
    wire _4384;
    wire _4385;
    wire [7:0] _4594;
    wire _179;
    wire _3654;
    wire _3652;
    wire _3653;
    wire _3655;
    wire [7:0] _4596;
    wire [6:0] _2363;
    wire [7:0] _2364;
    wire [6:0] _2343;
    wire [7:0] _2362;
    wire [7:0] _2365;
    wire [7:0] _5019;
    wire [7:0] _5020;
    wire [7:0] _5021;
    wire [7:0] _5022;
    wire [7:0] _5015;
    wire [7:0] _5016;
    wire [7:0] _5017;
    wire [7:0] _5018;
    wire [7:0] _5023;
    wire [7:0] _180;
    reg [7:0] g_byte;
    wire [7:0] _4597;
    wire _4598;
    wire [7:0] _4606;
    wire _2342;
    wire [7:0] _4607;
    wire _4608;
    wire [2:0] _5031;
    wire [2:0] _5032;
    wire [2:0] _5033;
    wire [2:0] _5034;
    wire [2:0] _5035;
    wire [2:0] _5025;
    wire [2:0] _5026;
    wire [2:0] _5027;
    wire [2:0] _5028;
    wire [2:0] _5029;
    wire [2:0] _5036;
    wire [2:0] _5038;
    wire [2:0] _181;
    reg [2:0] g_bitpos;
    reg _4616;
    wire _4301;
    wire _5049;
    wire _5050;
    wire [4:0] _5045;
    wire _5047;
    wire _5042;
    wire _5044;
    wire _5048;
    wire _5051;
    wire [7:0] _5052;
    wire [7:0] _5053;
    wire [7:0] _182;
    reg [7:0] _5041;
    wire _5064;
    wire _5065;
    wire [4:0] _5060;
    wire _5062;
    wire _5057;
    wire _5059;
    wire _5063;
    wire _5066;
    wire [7:0] _5067;
    wire [7:0] _5068;
    wire [7:0] _183;
    reg [7:0] _5056;
    wire _5079;
    wire _5080;
    wire [4:0] _5075;
    wire _5077;
    wire _5072;
    wire _5074;
    wire _5078;
    wire _5081;
    wire [7:0] _5082;
    wire [7:0] _5083;
    wire [7:0] _184;
    reg [7:0] _5071;
    wire _5094;
    wire _5095;
    wire [4:0] _5090;
    wire _5092;
    wire _5087;
    wire _5089;
    wire _5093;
    wire _5096;
    wire [7:0] _5097;
    wire [7:0] _5098;
    wire [7:0] _185;
    reg [7:0] _5086;
    wire [31:0] _5259;
    wire [30:0] _5252;
    wire [31:0] _5254;
    wire _5245;
    wire _5246;
    wire [31:0] _5248;
    wire [30:0] _5242;
    wire [31:0] _5244;
    wire [31:0] _5249;
    wire _5106;
    wire _5107;
    wire [4:0] _5102;
    wire _5104;
    wire _5099;
    wire _5101;
    wire _5105;
    wire _5108;
    wire [7:0] _5109;
    wire [7:0] _5110;
    wire [7:0] _186;
    reg [7:0] _4986;
    wire [5:0] _4987;
    wire [5:0] _5238;
    wire _5239;
    wire _5240;
    wire [9:0] _5233;
    wire _5235;
    wire _5236;
    wire _5118;
    wire _5119;
    wire [4:0] _5114;
    wire _5116;
    wire _5111;
    wire _5113;
    wire _5117;
    wire _5120;
    wire [7:0] _5121;
    wire [7:0] _5122;
    wire [7:0] _187;
    reg [7:0] _2237;
    wire _4207;
    wire _5232;
    wire _5237;
    wire _5241;
    wire [31:0] _5250;
    wire [31:0] _5251;
    wire _5133;
    wire _5134;
    wire [4:0] _5129;
    wire _5131;
    wire _5126;
    wire _5128;
    wire _5132;
    wire _5135;
    wire [7:0] _5136;
    wire [7:0] _5137;
    wire [7:0] _188;
    reg [7:0] _5125;
    wire [5:0] _5152;
    wire [5:0] _5147;
    wire [5:0] _5148;
    wire [5:0] _5149;
    wire [5:0] _5150;
    wire [5:0] _5141;
    wire [5:0] _5142;
    wire [5:0] _5143;
    wire [5:0] _5144;
    wire [5:0] _5145;
    wire [5:0] _5151;
    wire [5:0] _5153;
    wire [5:0] _5155;
    wire [5:0] _189;
    reg [5:0] g_left;
    wire _2277;
    wire _2278;
    wire _4294;
    wire _4293;
    wire _4295;
    wire _4296;
    wire [31:0] _5255;
    wire _2207;
    wire [31:0] _5256;
    wire [31:0] _5257;
    wire _5166;
    wire _5167;
    wire [4:0] _5162;
    wire _5164;
    wire _5159;
    wire _5161;
    wire _5165;
    wire _5168;
    wire [7:0] _5169;
    wire [7:0] _5170;
    wire [7:0] _190;
    reg [7:0] _5158;
    wire _5181;
    wire _5182;
    wire [4:0] _5177;
    wire _5179;
    wire _5174;
    wire _5176;
    wire _5180;
    wire _5183;
    wire [7:0] _5184;
    wire [7:0] _5185;
    wire [7:0] _191;
    reg [7:0] _5173;
    wire _5196;
    wire _5197;
    wire [4:0] _5192;
    wire _5194;
    wire _5189;
    wire _5191;
    wire _5195;
    wire _5198;
    wire [7:0] _5199;
    wire [7:0] _5200;
    wire [7:0] _192;
    reg [7:0] _5188;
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
    wire [7:0] _193;
    reg [7:0] _5203;
    wire [31:0] _5225;
    wire _5222;
    wire _5223;
    wire [31:0] _5226;
    wire [30:0] _5219;
    wire [31:0] _5221;
    wire [31:0] _5227;
    wire [30:0] _5216;
    wire [31:0] _5218;
    wire [31:0] _5228;
    wire [31:0] _5229;
    wire [31:0] _5230;
    wire [31:0] _5231;
    wire [31:0] _5258;
    wire [31:0] _5260;
    wire [31:0] _5262;
    wire [31:0] _194;
    reg [31:0] g_crc;
    wire _4300;
    wire _4302;
    wire _4617;
    wire _4618;
    wire _5263;
    wire _5264;
    wire _5266;
    wire _5268;
    wire _195;
    reg g_last;
    wire _3737;
    wire _3734;
    wire _3738;
    wire _5270;
    wire _5271;
    wire _5272;
    wire _5274;
    wire _196;
    reg g_prev;
    wire _2360;
    wire _5275;
    wire _5276;
    wire _197;
    reg _2356;
    wire _2352;
    wire _5278;
    wire _5280;
    wire _5282;
    wire _198;
    reg _2350;
    wire _2346;
    wire _2347;
    wire _2351;
    wire _2353;
    wire _2357;
    wire _2345;
    wire _2361;
    wire _3739;
    wire _3740;
    wire _3741;
    wire [15:0] _5293;
    wire [15:0] _5284;
    wire [15:0] _5285;
    wire [15:0] _5286;
    wire [15:0] _5287;
    wire [15:0] _5288;
    wire [15:0] _5294;
    wire [15:0] _5296;
    wire [15:0] _199;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2272;
    wire _2279;
    wire [2:0] _5313;
    wire [2:0] _5314;
    wire [2:0] _5332;
    wire [2:0] _5334;
    wire [2:0] _200;
    reg [2:0] g_run;
    wire _2205;
    wire _5342;
    wire _5343;
    wire [4:0] _5338;
    wire _5340;
    wire _5335;
    wire _5337;
    wire _5341;
    wire _5344;
    wire [7:0] _5345;
    wire [7:0] _5346;
    wire [7:0] _201;
    reg [7:0] _2196;
    wire [1:0] _2197;
    wire _2199;
    wire _2200;
    wire _2206;
    wire _3646;
    wire _3647;
    wire _3650;
    wire _2189;
    wire _2190;
    reg _2186;
    wire _2187;
    wire _2179;
    wire _2178;
    wire _2177;
    wire _2176;
    wire _2175;
    wire _2174;
    wire _2173;
    wire _2172;
    wire [2:0] _2171;
    reg _2180;
    reg _2183;
    wire _2188;
    wire _2170;
    wire _2191;
    wire _2267;
    wire _2264;
    wire _2122;
    wire [19:0] _2087;
    wire [19:0] _2089;
    wire [19:0] _2091;
    wire [17:0] _2092;
    wire [19:0] _2093;
    wire [15:0] _2094;
    reg [15:0] _2097;
    wire _2098;
    wire _2099;
    wire [19:0] _2075;
    wire [14:0] _2068;
    wire [15:0] _2069;
    wire [19:0] _2070;
    wire [17:0] _2071;
    wire [19:0] _2073;
    wire [19:0] _2076;
    wire [19:0] _2078;
    wire [17:0] _2079;
    wire [19:0] _2080;
    wire [15:0] _2081;
    reg [15:0] _2084;
    wire _2085;
    wire _2100;
    wire [19:0] _2050;
    wire [19:0] _2052;
    wire [19:0] _2054;
    wire [17:0] _2055;
    wire [19:0] _2056;
    wire [15:0] _2057;
    reg [15:0] _2060;
    wire _2061;
    wire _2062;
    wire [19:0] _2038;
    wire [14:0] _2031;
    wire [15:0] _2032;
    wire [19:0] _2033;
    wire [17:0] _2034;
    wire [19:0] _2036;
    wire [19:0] _2039;
    wire [19:0] _2041;
    wire [17:0] _2042;
    wire [19:0] _2043;
    wire [15:0] _2044;
    reg [15:0] _2047;
    wire _2048;
    wire _2063;
    wire [19:0] _2014;
    wire [19:0] _2016;
    wire [19:0] _2018;
    wire [17:0] _2019;
    wire [19:0] _2020;
    wire [15:0] _2021;
    reg [15:0] _2024;
    wire _2025;
    wire _2026;
    wire [19:0] _1999;
    wire [14:0] _1992;
    wire [15:0] _1993;
    wire [19:0] _1994;
    wire [17:0] _1995;
    wire [19:0] _1997;
    wire [19:0] _2000;
    wire [19:0] _2002;
    wire [17:0] _2003;
    wire [19:0] _2004;
    wire [15:0] _2005;
    reg [15:0] _2008;
    wire _2012;
    wire _2027;
    wire _1980;
    wire _1981;
    wire _2064;
    wire _5453;
    wire _1973;
    wire _1972;
    wire _1971;
    wire _1970;
    wire _1969;
    wire _1968;
    wire _1967;
    wire [7:0] _203;
    reg [7:0] _1498;
    wire _1966;
    reg _1974;
    reg _1977;
    wire _1978;
    wire _5450;
    wire _5451;
    wire _5452;
    wire [14:0] _2111;
    wire [15:0] _2112;
    wire [15:0] _2114;
    reg [15:0] _2117;
    wire _2118;
    wire _2119;
    wire [15:0] _5413;
    wire [15:0] _5410;
    wire [15:0] _5411;
    wire [15:0] _5414;
    wire [15:0] _5416;
    wire [15:0] _5418;
    wire _5393;
    wire [16:0] _5385;
    reg [16:0] _5388;
    wire [16:0] _5379;
    wire [16:0] _5381;
    reg [16:0] _5384;
    wire _5357;
    wire _5358;
    wire [4:0] _5353;
    wire _5355;
    wire _5350;
    wire _5352;
    wire _5356;
    wire _5359;
    wire [7:0] _5360;
    wire [7:0] _5361;
    wire [7:0] _204;
    reg [7:0] _5349;
    wire [8:0] _5397;
    wire [7:0] _5399;
    wire [7:0] _5400;
    wire [7:0] _5401;
    wire [7:0] _5403;
    wire [7:0] _205;
    reg [7:0] _5370;
    wire [8:0] _5396;
    wire [8:0] _5398;
    wire _5404;
    wire _5405;
    wire _5406;
    wire _5408;
    wire _206;
    reg g_extra_0;
    wire [16:0] _5389;
    wire [16:0] _5375;
    wire _5390;
    wire _2125;
    wire _2126;
    wire _2124;
    wire _2127;
    wire _2128;
    wire _2129;
    wire _5373;
    wire _5372;
    wire _5374;
    wire _5391;
    wire _5394;
    wire _5371;
    wire _5395;
    wire [15:0] _5420;
    wire _5366;
    wire _5363;
    wire _5362;
    wire _5364;
    wire _5365;
    wire _5367;
    wire [15:0] _5421;
    wire [15:0] _5423;
    wire [15:0] _207;
    reg [15:0] g_ph;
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
    wire [7:0] _208;
    reg [7:0] _1990;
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
    wire [7:0] _209;
    reg [7:0] _1987;
    wire [15:0] _1991;
    wire [14:0] _2104;
    wire [15:0] _2105;
    reg [15:0] _2108;
    wire _2109;
    wire _2120;
    wire _5448;
    wire _5449;
    wire _5454;
    wire _5456;
    wire _210;
    reg g_hoff;
    wire _1965;
    wire _1979;
    wire _2101;
    wire _675;
    wire _1960;
    wire _1959;
    wire _1961;
    wire _2102;
    wire _2121;
    wire _2123;
    wire _2263;
    wire _2265;
    wire _2268;
    wire [1:0] _1953;
    wire _1955;
    wire _1956;
    wire _1957;
    wire _1949;
    reg _1946;
    wire _1939;
    wire _1938;
    wire _1937;
    wire _1936;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _1932;
    wire _5464;
    wire _5465;
    wire [4:0] _5460;
    wire _5462;
    wire _5457;
    wire _5459;
    wire _5463;
    wire _5466;
    wire [7:0] _5467;
    wire [7:0] _5468;
    wire [7:0] _211;
    reg [7:0] _1930;
    wire [2:0] _1931;
    reg _1940;
    reg _1943;
    wire _1947;
    wire _1948;
    wire _1950;
    wire _1958;
    wire _2269;
    wire _1927;
    wire _2270;
    wire _2261;
    wire _5707;
    wire _2487;
    wire _5539;
    wire _5540;
    wire _5536;
    wire _5537;
    wire _5541;
    wire _5543;
    wire _1444;
    wire [11:0] _5494;
    wire [11:0] _5495;
    wire [11:0] _5496;
    wire [11:0] _5497;
    wire [11:0] _5483;
    wire [11:0] _5484;
    wire [11:0] _5498;
    wire [11:0] _212;
    reg [11:0] _5478;
    wire [11:0] _5502;
    wire [11:0] _5503;
    wire [7:0] _5479;
    wire [15:0] _5480;
    wire [11:0] _5481;
    wire [11:0] _5499;
    wire [11:0] _5500;
    wire [11:0] _5501;
    wire [11:0] _5504;
    wire [11:0] _213;
    reg [11:0] _1431;
    wire [12:0] _1432;
    wire _1438;
    wire _1439;
    wire _5510;
    wire _5511;
    wire _5506;
    wire _5508;
    wire _5512;
    wire _214;
    reg _1428;
    wire _5516;
    wire _215;
    reg _5515;
    wire _5517;
    wire _5518;
    wire _216;
    reg _2854;
    wire _5519;
    wire _217;
    wire _1440;
    wire _1441;
    wire _1442;
    wire _5523;
    wire _5524;
    wire _5521;
    wire _5525;
    wire _218;
    reg _5491;
    wire _5492;
    wire _5487;
    wire _5485;
    wire _5488;
    wire _5493;
    wire _5532;
    wire _5533;
    wire _1417;
    wire _1418;
    wire _5528;
    wire _5474;
    wire _5470;
    wire _5471;
    wire _5472;
    wire _5475;
    wire _5530;
    wire _5534;
    wire _219;
    reg _1425;
    wire _1443;
    wire _1445;
    wire _5545;
    wire _5547;
    wire _220;
    reg _2524;
    wire _2519;
    wire _2520;
    wire _2516;
    wire _2517;
    wire _2518;
    wire _2521;
    wire f_pkt_gh;
    wire _5687;
    wire _5685;
    wire _5679;
    wire _2511;
    wire _2512;
    wire _1884;
    wire _1885;
    wire [12:0] _1879;
    wire _5555;
    wire _5556;
    wire [4:0] _5551;
    wire _5553;
    wire _5548;
    wire _5550;
    wire _5554;
    wire _5557;
    wire [7:0] _5558;
    wire [7:0] _5559;
    wire [7:0] _221;
    reg [7:0] _1875;
    wire _5567;
    wire _5568;
    wire [4:0] _5563;
    wire _5565;
    wire _5560;
    wire _5562;
    wire _5566;
    wire _5569;
    wire [7:0] _5570;
    wire [7:0] _5571;
    wire [7:0] _222;
    reg [7:0] _1872;
    wire [15:0] _1876;
    wire [11:0] _1877;
    wire [12:0] _1878;
    wire [12:0] f_pkt_addr1;
    wire _1881;
    wire _1882;
    wire _5579;
    wire _5580;
    wire [4:0] _5575;
    wire _5577;
    wire _5572;
    wire _5574;
    wire _5578;
    wire _5581;
    wire [7:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _223;
    reg [7:0] _1866;
    wire [15:0] _1867;
    wire [11:0] _1868;
    wire [11:0] _5597;
    wire [11:0] _5594;
    wire _5592;
    wire [11:0] _5595;
    wire _1857;
    wire f_pkt_wr1;
    wire _5585;
    wire _5587;
    wire _5589;
    wire _224;
    reg f_pkt_wv1;
    wire _1836;
    wire _1859;
    wire _1831;
    wire _1825;
    wire [2:0] _1819;
    wire _1814;
    wire g_tx_bit_0;
    wire _1815;
    wire _1816;
    wire _1817;
    wire [2:0] _1820;
    wire _1822;
    wire _1823;
    wire _1784;
    wire _1824;
    wire _1826;
    reg _1829;
    wire _1780;
    wire _1781;
    wire _1830;
    wire f_pkt_push1;
    wire _1860;
    wire f_pkt_acc1;
    wire [11:0] _5598;
    wire [11:0] _5600;
    wire [11:0] _225;
    reg [11:0] _1863;
    wire _1869;
    wire _1883;
    wire _1886;
    wire _5607;
    wire _5609;
    wire _5611;
    wire _226;
    reg _2507;
    wire _2508;
    wire _2503;
    wire _5613;
    wire _5615;
    wire _227;
    reg _2496;
    wire _2492;
    wire _2493;
    wire _2497;
    wire _2499;
    wire _2504;
    wire _2509;
    wire f_pkt_tx_req1;
    wire _2513;
    wire _2332;
    wire _2333;
    wire [12:0] _2327;
    wire _5623;
    wire _5624;
    wire [4:0] _5619;
    wire _5621;
    wire _5616;
    wire _5618;
    wire _5622;
    wire _5625;
    wire [7:0] _5626;
    wire [7:0] _5627;
    wire [7:0] _228;
    reg [7:0] _2323;
    wire _5635;
    wire _5636;
    wire [4:0] _5631;
    wire _5633;
    wire _5628;
    wire _5630;
    wire _5634;
    wire _5637;
    wire [7:0] _5638;
    wire [7:0] _5639;
    wire [7:0] _229;
    reg [7:0] _2320;
    wire [15:0] _2324;
    wire [11:0] _2325;
    wire [12:0] _2326;
    wire [12:0] f_pkt_addr0;
    wire _2329;
    wire _2330;
    wire _5647;
    wire _5648;
    wire [4:0] _5643;
    wire _5645;
    wire _5640;
    wire _5642;
    wire _5646;
    wire _5649;
    wire [7:0] _5650;
    wire [7:0] _5651;
    wire [7:0] _230;
    reg [7:0] _2314;
    wire [15:0] _2315;
    wire [11:0] _2316;
    wire [11:0] _5659;
    wire [11:0] _5656;
    wire _5654;
    wire [11:0] _5657;
    wire [11:0] _5660;
    wire [11:0] _5662;
    wire [11:0] _231;
    reg [11:0] _2311;
    wire _2317;
    wire _2331;
    wire _2334;
    wire _2482;
    wire _2477;
    wire _2472;
    wire _5670;
    wire _5672;
    wire _232;
    reg _2470;
    wire _2466;
    wire _2467;
    wire _2471;
    wire _2473;
    wire _2478;
    wire _2483;
    wire f_pkt_tx_req0;
    wire _2489;
    wire _2490;
    wire _2491;
    wire f_pkt_g1;
    wire [1:0] _5675;
    wire [1:0] _5677;
    wire [1:0] _233;
    reg [1:0] _1855;
    wire _2305;
    wire _1851;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2303;
    wire _2307;
    wire _2298;
    wire f_pkt_push0;
    wire _2308;
    wire f_pkt_acc0;
    wire _5681;
    wire _5683;
    wire _234;
    reg f_pkt_wv0;
    wire _2485;
    wire _2486;
    wire _5684;
    wire _5686;
    wire _5688;
    wire _5690;
    wire _235;
    reg _1839;
    wire _2464;
    wire _1841;
    wire f_fetch_rd;
    wire _1843;
    wire _1850;
    wire _2463;
    wire _2465;
    wire f_pkt_g0;
    wire _5691;
    wire _5693;
    wire _5695;
    wire _236;
    reg _2481;
    wire _5700;
    wire _5696;
    wire _5697;
    wire _5698;
    wire _5702;
    wire _5653;
    wire _5704;
    wire _5666;
    wire _5664;
    wire _5667;
    wire _5668;
    wire _5706;
    wire _237;
    reg _2476;
    wire _5708;
    wire _238;
    wire _2256;
    wire _5716;
    wire _5717;
    wire [4:0] _5712;
    wire _5714;
    wire _5709;
    wire _5711;
    wire _5715;
    wire _5718;
    wire [7:0] _5719;
    wire [7:0] _5720;
    wire [7:0] _239;
    reg [7:0] _2254;
    wire _2255;
    wire _2257;
    wire _1952;
    wire _2258;
    wire _2259;
    wire _2260;
    wire _2262;
    wire _2271;
    wire _3651;
    wire _3657;
    wire _3661;
    wire _3678;
    wire _3643;
    wire _3641;
    wire _3644;
    wire _5721;
    wire _5722;
    wire _240;
    wire _5724;
    wire [4:0] _5727;
    wire [4:0] _241;
    reg [4:0] _4388;
    reg [7:0] _4593;
    wire _4648;
    wire _4649;
    wire [7:0] _4650;
    wire _242;
    wire _3670;
    wire _3668;
    wire _3669;
    wire _3671;
    wire [7:0] _4652;
    wire [6:0] _1915;
    wire [7:0] _1916;
    wire [6:0] _1895;
    wire [7:0] _1914;
    wire [7:0] _1917;
    wire [7:0] _5732;
    wire [7:0] _5733;
    wire [7:0] _5734;
    wire [7:0] _5735;
    wire [7:0] _5728;
    wire [7:0] _5729;
    wire [7:0] _5730;
    wire [7:0] _5731;
    wire [7:0] _5736;
    wire [7:0] _243;
    reg [7:0] g_byte_0;
    wire [7:0] _4653;
    wire _4654;
    wire [7:0] _4662;
    wire _1894;
    wire [7:0] _4663;
    wire _4664;
    wire [2:0] _5744;
    wire [5:0] _1771;
    wire [5:0] _1767;
    wire _1772;
    wire _1773;
    wire [9:0] _1763;
    wire _1765;
    wire _1766;
    wire _1774;
    wire _1775;
    wire [2:0] _5745;
    wire [2:0] _5746;
    wire [2:0] _5747;
    wire [2:0] _5748;
    wire [2:0] _5738;
    wire [2:0] _5739;
    wire [2:0] _5740;
    wire [2:0] _5741;
    wire [2:0] _5742;
    wire [2:0] _5749;
    wire [2:0] _5751;
    wire [2:0] _244;
    reg [2:0] g_bitpos_0;
    reg _4672;
    wire _4161;
    wire _5762;
    wire _5763;
    wire [4:0] _5758;
    wire _5760;
    wire _5755;
    wire _5757;
    wire _5761;
    wire _5764;
    wire [7:0] _5765;
    wire [7:0] _5766;
    wire [7:0] _245;
    reg [7:0] _5754;
    wire _5777;
    wire _5778;
    wire [4:0] _5773;
    wire _5775;
    wire _5770;
    wire _5772;
    wire _5776;
    wire _5779;
    wire [7:0] _5780;
    wire [7:0] _5781;
    wire [7:0] _246;
    reg [7:0] _5769;
    wire _5792;
    wire _5793;
    wire [4:0] _5788;
    wire _5790;
    wire _5785;
    wire _5787;
    wire _5791;
    wire _5794;
    wire [7:0] _5795;
    wire [7:0] _5796;
    wire [7:0] _247;
    reg [7:0] _5784;
    wire _5807;
    wire _5808;
    wire [4:0] _5803;
    wire _5805;
    wire _5800;
    wire _5802;
    wire _5806;
    wire _5809;
    wire [7:0] _5810;
    wire [7:0] _5811;
    wire [7:0] _248;
    reg [7:0] _5799;
    wire [31:0] _5972;
    wire [30:0] _5965;
    wire [31:0] _5967;
    wire _5958;
    wire _5959;
    wire [31:0] _5961;
    wire [30:0] _5955;
    wire [31:0] _5957;
    wire [31:0] _5962;
    wire _5819;
    wire _5820;
    wire [4:0] _5815;
    wire _5817;
    wire _5812;
    wire _5814;
    wire _5818;
    wire _5821;
    wire [7:0] _5822;
    wire [7:0] _5823;
    wire [7:0] _249;
    reg [7:0] _4835;
    wire [5:0] _4836;
    wire [5:0] _5951;
    wire _5952;
    wire _5953;
    wire [9:0] _5946;
    wire _5948;
    wire _5949;
    wire _5831;
    wire _5832;
    wire [4:0] _5827;
    wire _5829;
    wire _5824;
    wire _5826;
    wire _5830;
    wire _5833;
    wire [7:0] _5834;
    wire [7:0] _5835;
    wire [7:0] _250;
    reg [7:0] _1770;
    wire _4067;
    wire _5945;
    wire _5950;
    wire _5954;
    wire [31:0] _5963;
    wire _1741;
    wire _1762;
    wire [31:0] _5964;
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
    wire [7:0] _251;
    reg [7:0] _5838;
    wire [5:0] _5865;
    wire [5:0] _5860;
    wire [5:0] _5861;
    wire [5:0] _5862;
    wire [5:0] _5863;
    wire [5:0] _5854;
    wire [5:0] _5855;
    wire [5:0] _5856;
    wire [5:0] _5857;
    wire [5:0] _5858;
    wire [5:0] _5864;
    wire [5:0] _5866;
    wire [5:0] _5868;
    wire [5:0] _252;
    reg [5:0] g_left_0;
    wire _1810;
    wire _1811;
    wire _4154;
    wire _4153;
    wire _4155;
    wire _4156;
    wire [31:0] _5968;
    wire _1740;
    wire [31:0] _5969;
    wire [31:0] _5970;
    wire _5879;
    wire _5880;
    wire [4:0] _5875;
    wire _5877;
    wire _5872;
    wire _5874;
    wire _5878;
    wire _5881;
    wire [7:0] _5882;
    wire [7:0] _5883;
    wire [7:0] _253;
    reg [7:0] _5871;
    wire _5894;
    wire _5895;
    wire [4:0] _5890;
    wire _5892;
    wire _5887;
    wire _5889;
    wire _5893;
    wire _5896;
    wire [7:0] _5897;
    wire [7:0] _5898;
    wire [7:0] _254;
    reg [7:0] _5886;
    wire _5909;
    wire _5910;
    wire [4:0] _5905;
    wire _5907;
    wire _5902;
    wire _5904;
    wire _5908;
    wire _5911;
    wire [7:0] _5912;
    wire [7:0] _5913;
    wire [7:0] _255;
    reg [7:0] _5901;
    wire _5924;
    wire _5925;
    wire [4:0] _5920;
    wire _5922;
    wire _5917;
    wire _5919;
    wire _5923;
    wire _5926;
    wire [7:0] _5927;
    wire [7:0] _5928;
    wire [7:0] _256;
    reg [7:0] _5916;
    wire [31:0] _5938;
    wire _5935;
    wire _5936;
    wire [31:0] _5939;
    wire [30:0] _5932;
    wire [31:0] _5934;
    wire [31:0] _5940;
    wire [30:0] _5929;
    wire [31:0] _5931;
    wire [31:0] _5941;
    wire [31:0] _5942;
    wire [31:0] _5943;
    wire [31:0] _5944;
    wire [31:0] _5971;
    wire [31:0] _5973;
    wire [31:0] _5975;
    wire [31:0] _257;
    reg [31:0] g_crc_0;
    wire _4160;
    wire _4162;
    wire _4673;
    wire _4674;
    wire _5976;
    wire _5977;
    wire _5979;
    wire _5981;
    wire _258;
    reg g_last_0;
    wire _3776;
    wire _3773;
    wire _3777;
    wire _5983;
    wire _5984;
    wire _5985;
    wire _5987;
    wire _259;
    reg g_prev_0;
    wire _1912;
    wire _5988;
    wire _5989;
    wire _260;
    reg _1908;
    wire _1904;
    wire _5991;
    wire _5993;
    wire _5995;
    wire _261;
    reg _1902;
    wire _1898;
    wire _1899;
    wire _1903;
    wire _1905;
    wire _1909;
    wire _1897;
    wire _1913;
    wire _3778;
    wire _3779;
    wire _3780;
    wire [15:0] _6006;
    wire [15:0] _5997;
    wire [15:0] _5998;
    wire [15:0] _5999;
    wire [15:0] _6000;
    wire [15:0] _6001;
    wire [15:0] _6007;
    wire [15:0] _6009;
    wire [15:0] _262;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1805;
    wire _1812;
    wire [2:0] _6026;
    wire [2:0] _6027;
    wire [2:0] _6045;
    wire [2:0] _6047;
    wire [2:0] _263;
    reg [2:0] g_run_0;
    wire _1738;
    wire _6055;
    wire _6056;
    wire [4:0] _6051;
    wire _6053;
    wire _6048;
    wire _6050;
    wire _6054;
    wire _6057;
    wire [7:0] _6058;
    wire [7:0] _6059;
    wire [7:0] _264;
    reg [7:0] _1729;
    wire [1:0] _1730;
    wire _1732;
    wire _1733;
    wire _1739;
    wire _3662;
    wire _3663;
    wire _3666;
    wire _1722;
    wire _1723;
    reg _1719;
    wire _1720;
    wire _1712;
    wire _1711;
    wire _1710;
    wire _1709;
    wire _1708;
    wire _1707;
    wire _1706;
    wire _1705;
    wire [2:0] _1704;
    reg _1713;
    reg _1716;
    wire _1721;
    wire _1703;
    wire _1724;
    wire _1800;
    wire _1658;
    wire _1659;
    wire _1657;
    wire _1660;
    wire _1661;
    wire _1662;
    wire _1797;
    wire _1796;
    wire _1798;
    wire _1801;
    wire _1802;
    wire _1803;
    wire _1794;
    wire _1793;
    wire _1795;
    wire _1804;
    wire _3667;
    wire _3673;
    wire _6060;
    wire _6061;
    wire _6062;
    wire _6066;
    wire _5591;
    wire _6068;
    wire _5604;
    wire _5602;
    wire _5605;
    wire _5606;
    wire _6070;
    wire _265;
    reg _2502;
    wire _6072;
    wire _266;
    wire _1789;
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
    wire [7:0] _267;
    reg [7:0] _1787;
    wire _1788;
    wire _1790;
    wire _1791;
    wire _1792;
    wire _4717;
    wire _4716;
    wire _4718;
    wire _4719;
    wire _4721;
    wire [15:0] _6097;
    wire [15:0] _6099;
    wire [15:0] _268;
    reg [15:0] g_ph_0;
    wire _6107;
    wire _6108;
    wire [4:0] _6103;
    wire _6105;
    wire _6100;
    wire _6102;
    wire _6106;
    wire _6109;
    wire [7:0] _6110;
    wire [7:0] _6111;
    wire [7:0] _269;
    reg [7:0] _1523;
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
    wire [7:0] _270;
    reg [7:0] _1520;
    wire [15:0] _1524;
    wire [14:0] _1637;
    wire [15:0] _1638;
    reg [15:0] _1641;
    wire _1642;
    wire _1653;
    wire _6124;
    wire _6125;
    wire _6130;
    wire _6132;
    wire _271;
    reg g_hoff_0;
    wire _1495;
    wire _1512;
    wire _1634;
    wire _689;
    wire _1490;
    wire _1489;
    wire _1491;
    wire _1635;
    wire _1654;
    wire _1656;
    wire _1699;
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
    wire _6140;
    wire _6141;
    wire [4:0] _6136;
    wire _6138;
    wire _6133;
    wire _6135;
    wire _6139;
    wire _6142;
    wire [7:0] _6143;
    wire [7:0] _6144;
    wire [7:0] _272;
    reg [7:0] _1460;
    wire [2:0] _1461;
    reg _1470;
    reg _1473;
    wire _1477;
    wire _1478;
    wire _1480;
    wire _1488;
    wire _1702;
    wire _1457;
    wire _1725;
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
    wire [7:0] _273;
    reg [7:0] _1454;
    wire _1455;
    wire _1451;
    wire _1456;
    wire _1726;
    wire [1:0] _6218;
    wire _1783;
    wire [1:0] _6220;
    wire _5852;
    wire [1:0] _6227;
    wire _3750;
    wire [1:0] _6234;
    wire _3518;
    wire _3519;
    wire [1:0] _6236;
    wire [1:0] _274;
    reg [1:0] g_mode;
    wire _1482;
    wire _2498;
    wire [1:0] _6237;
    wire [1:0] _275;
    wire _6245;
    wire _6246;
    wire [4:0] _6241;
    wire _6243;
    wire _6238;
    wire _6240;
    wire _6244;
    wire _6247;
    wire [7:0] _6248;
    wire _3889;
    wire _3890;
    wire [7:0] _6249;
    wire [7:0] _276;
    reg [7:0] _1924;
    wire _1925;
    wire _3712;
    wire _3713;
    wire _3715;
    wire _3717;
    wire _3721;
    wire _3722;
    wire _3725;
    wire [1:0] _6263;
    wire [1:0] _6315;
    wire _2250;
    wire [1:0] _6317;
    wire _5139;
    wire [1:0] _6324;
    wire _3711;
    wire [1:0] _6331;
    wire [2:0] _2616;
    wire [2:0] _2615;
    wire [2:0] _2614;
    wire [2:0] _2613;
    reg [2:0] _2617;
    wire _2609;
    wire _2608;
    wire _2607;
    wire _2606;
    reg _2610;
    wire _6250;
    wire _6251;
    wire [2:0] _6253;
    wire [2:0] _277;
    wire _3476;
    wire _3477;
    wire [1:0] _6333;
    wire [1:0] _278;
    reg [1:0] g_mode_0;
    wire _1921;
    wire _1926;
    wire _2193;
    wire _2208;
    wire _2229;
    wire _2242;
    wire _2248;
    wire _2297;
    wire _3469;
    wire _4361;
    wire [5:0] _6336;
    wire _6335;
    wire [5:0] _6337;
    wire [5:0] _6338;
    wire [5:0] _279;
    reg [5:0] _1256;
    wire _3470;
    wire _4362;
    wire _280;
    wire _4397;
    wire _4399;
    wire _6339;
    wire [5:0] _6345;
    reg [5:0] _6348;
    wire [5:0] _281;
    wire _658;
    wire [7:0] _6350;
    wire [1:0] _3638;
    wire [1:0] _3636;
    wire [1:0] _3635;
    wire [1:0] _3634;
    wire [1:0] _3633;
    reg [1:0] _3637;
    wire [1:0] _3639;
    reg [7:0] _6362;
    wire [7:0] _6363;
    wire [7:0] _282;
    reg [7:0] _651;
    wire _652;
    wire [7:0] _6374;
    wire [7:0] _6373;
    wire [7:0] _6372;
    wire [1:0] _6369;
    wire [111:0] _774;
    wire [1:0] _6367;
    wire [111:0] _768;
    wire [1:0] _6366;
    wire [1:0] _6365;
    wire [1:0] _6364;
    reg [1:0] _6368;
    wire [1:0] _6370;
    reg [7:0] _6375;
    wire [7:0] _6376;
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
    wire [2:0] _6391;
    wire _6387;
    wire _6388;
    wire _6385;
    wire _6389;
    wire [2:0] _6392;
    wire _6382;
    wire _6383;
    wire _6381;
    wire _6384;
    wire [2:0] _6394;
    wire _6378;
    wire [2:0] _6380;
    wire _6377;
    wire [2:0] _6395;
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
    wire [2:0] _6410;
    wire _6406;
    wire _6407;
    wire _6404;
    wire _6408;
    wire [2:0] _6411;
    wire _6401;
    wire _6402;
    wire _6400;
    wire _6403;
    wire [2:0] _6413;
    wire _6397;
    wire [2:0] _6399;
    wire _6396;
    wire [2:0] _6414;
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
    wire [2:0] _6429;
    wire _6425;
    wire _6426;
    wire _6423;
    wire _6427;
    wire [2:0] _6430;
    wire _6420;
    wire _6421;
    wire _6419;
    wire _6422;
    wire [2:0] _6432;
    wire _6416;
    wire [2:0] _6418;
    wire _6415;
    wire [2:0] _6433;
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
    wire [2:0] _6448;
    wire _6444;
    wire _6445;
    wire _6442;
    wire _6446;
    wire [2:0] _6449;
    wire _6439;
    wire _6440;
    wire _6438;
    wire _6441;
    wire [2:0] _6451;
    wire _6435;
    wire [2:0] _6437;
    wire _6434;
    wire [2:0] _6452;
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
    wire [2:0] _6467;
    wire _6463;
    wire _6464;
    wire _6461;
    wire _6465;
    wire [2:0] _6468;
    wire _6458;
    wire _6459;
    wire _6457;
    wire _6460;
    wire [2:0] _6470;
    wire _6454;
    wire [2:0] _6456;
    wire _6453;
    wire [2:0] _6471;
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
    wire [2:0] _6486;
    wire _6482;
    wire _6483;
    wire _6480;
    wire _6484;
    wire [2:0] _6487;
    wire _6477;
    wire _6478;
    wire _6476;
    wire _6479;
    wire [2:0] _6489;
    wire _6473;
    wire [2:0] _6475;
    wire _6472;
    wire [2:0] _6490;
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
    wire [2:0] _6505;
    wire _6501;
    wire _6502;
    wire _6499;
    wire _6503;
    wire [2:0] _6506;
    wire _6496;
    wire _6497;
    wire _6495;
    wire _6498;
    wire [2:0] _6508;
    wire _6492;
    wire [2:0] _6494;
    wire _6491;
    wire [2:0] _6509;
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
    wire [2:0] _6524;
    wire _6520;
    wire _6521;
    wire _6518;
    wire _6522;
    wire [2:0] _6525;
    wire _6515;
    wire _6516;
    wire _6514;
    wire _6517;
    wire [2:0] _6527;
    wire _6511;
    wire [2:0] _6513;
    wire _6510;
    wire [2:0] _6528;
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
    wire _6531;
    wire [127:0] _6532;
    wire _6529;
    wire [127:0] _6533;
    wire [127:0] _292;
    reg [127:0] _360;
    wire _427;
    wire _428;
    wire [127:0] _429;
    wire _6536;
    wire [127:0] _6537;
    wire _6534;
    wire [127:0] _6538;
    wire [127:0] _293;
    reg [127:0] _357;
    wire _423;
    wire _424;
    wire [127:0] _425;
    wire _6541;
    wire [127:0] _6542;
    wire _6539;
    wire [127:0] _6543;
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
    wire [15:0] _6571;
    wire _6567;
    wire _6568;
    wire _6569;
    wire [15:0] _6572;
    wire _6551;
    wire _6552;
    wire [15:0] _6574;
    wire [15:0] _6576;
    wire [15:0] _295;
    reg [15:0] _403;
    wire [15:0] _6588;
    wire _6584;
    wire _6585;
    wire [8:0] _6563;
    wire _6564;
    wire [5:0] _6561;
    wire [5:0] _6560;
    wire _6562;
    wire [8:0] _6555;
    wire [8:0] _6577;
    wire [8:0] _6578;
    wire [8:0] _6580;
    wire [8:0] _296;
    reg [8:0] _6556;
    wire [2:0] _6557;
    wire _6559;
    wire [1:0] _6553;
    reg _6565;
    wire _6586;
    wire [15:0] _6589;
    wire _6581;
    wire _6582;
    wire [15:0] _6591;
    wire [15:0] _6593;
    wire [15:0] _297;
    reg [15:0] _400;
    wire [1:0] _806;
    reg [15:0] _807;
    wire _809;
    wire _877;
    reg [7:0] _385;
    wire [7:0] f_chg_now;
    wire _6595;
    wire [7:0] _6597;
    wire _6594;
    wire [7:0] _6598;
    wire [7:0] _6600;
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
    reg [2:0] _6548;
    wire [2:0] _6550;
    wire _6601;
    wire _2577;
    wire f_in_fetch;
    wire _2578;
    wire _2579;
    wire _6602;
    wire [15:0] _6611;
    wire [15:0] _6613;
    wire [15:0] _301;
    reg [15:0] _397;
    wire [1:0] _2788;
    reg [15:0] _2789;
    wire [15:0] _2787;
    wire _2790;
    wire [63:0] _757;
    wire _2785;
    wire _2783;
    wire _2784;
    wire _2786;
    wire _2791;
    wire _2796;
    wire _2818;
    wire f_viol_now;
    wire [2:0] _6619;
    wire [2:0] _6622;
    wire _6615;
    wire [2:0] _6623;
    wire _6614;
    wire [2:0] _6626;
    wire [2:0] _6628;
    wire [2:0] _302;
    reg [2:0] f_beat;
    wire _6631;
    wire [127:0] _6632;
    wire _6629;
    wire [127:0] _6633;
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
    wire [1:0] _6897;
    wire _6882;
    wire [1:0] _6884;
    wire _6880;
    wire [1:0] _6898;
    wire _6879;
    wire [1:0] _6901;
    wire _6636;
    wire _6635;
    wire _6637;
    wire _6638;
    wire _304;
    reg _2575;
    wire [1:0] _6903;
    wire [5:0] _6641;
    wire _6640;
    wire [5:0] _6642;
    wire [5:0] _6643;
    wire [5:0] _305;
    reg [5:0] _2568;
    wire [6:0] _2569;
    wire _2570;
    wire [5:0] _6646;
    wire _6645;
    wire [5:0] _6647;
    wire [5:0] _6648;
    wire [5:0] _306;
    reg [5:0] _2563;
    wire gnd;
    wire [6:0] _2564;
    wire _2565;
    wire _2571;
    wire [7:0] _6655;
    wire [7:0] _6656;
    wire [7:0] _307;
    reg [7:0] _6651;
    wire [7:0] _6663;
    wire [7:0] _6664;
    wire [7:0] _308;
    reg [7:0] _6659;
    wire [7:0] _6671;
    wire [7:0] _6672;
    wire [7:0] _309;
    reg [7:0] _6667;
    wire [7:0] _6679;
    wire [7:0] _6680;
    wire [7:0] _310;
    reg [7:0] _6675;
    wire [31:0] _6868;
    wire [31:0] _6866;
    wire [31:0] _6795;
    wire [30:0] _6793;
    wire [31:0] _6794;
    wire [31:0] _6796;
    wire [30:0] _6790;
    wire [31:0] _6791;
    wire [30:0] _6783;
    wire [31:0] _6784;
    wire [31:0] _6786;
    wire [30:0] _6780;
    wire [31:0] _6781;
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
    wire [7:0] _6714;
    wire [7:0] _6713;
    wire [7:0] _6712;
    wire [7:0] _6711;
    wire [7:0] _6710;
    wire [7:0] _6709;
    wire [7:0] _6708;
    wire [7:0] _6707;
    wire [7:0] _6706;
    wire [7:0] _6705;
    wire [7:0] _6704;
    wire [7:0] _6703;
    wire [7:0] _6702;
    wire [7:0] _6701;
    wire [7:0] _6700;
    wire [127:0] _312;
    wire [7:0] _6699;
    wire [12:0] _6696;
    wire [12:0] _6697;
    wire [3:0] _6698;
    reg [7:0] _6715;
    wire [31:0] _6716;
    wire _6693;
    wire _6694;
    wire [31:0] _6798;
    wire [31:0] _6691;
    wire [31:0] _6799;
    wire [31:0] _313;
    reg [31:0] _6689;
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
    wire _6778;
    wire [31:0] _6787;
    wire _6788;
    wire [31:0] _6797;
    wire [31:0] _6867;
    wire f_sw_match;
    wire _6870;
    wire _6872;
    wire _1848;
    wire _1847;
    wire f_store_we;
    wire _6860;
    wire _6861;
    wire _6863;
    wire _6865;
    wire [6:0] _1434;
    wire _6812;
    wire [6:0] _6806;
    wire [6:0] _6807;
    wire [6:0] _6808;
    wire [6:0] _314;
    reg [6:0] _6802;
    wire _6810;
    wire _6813;
    wire [6:0] _6815;
    wire [6:0] _6816;
    wire [6:0] _315;
    reg [6:0] _1435;
    wire [12:0] _1437;
    wire [12:0] _6820;
    wire [12:0] _6818;
    wire [12:0] _6821;
    wire [12:0] _316;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6856;
    wire [3:0] _6803;
    wire _6805;
    wire _6824;
    wire _6825;
    wire _317;
    reg _3815;
    wire f_spec_we;
    wire [3:0] _6652;
    wire _6654;
    wire _6828;
    wire [3:0] _6660;
    wire _6662;
    wire _6830;
    wire [3:0] _6668;
    wire _6670;
    wire _6832;
    wire [3:0] _6676;
    wire _6678;
    wire _6834;
    wire _3693;
    wire _3690;
    wire _3691;
    wire _3688;
    wire _3689;
    wire _3692;
    wire _3694;
    wire _6835;
    wire _318;
    reg _6850;
    wire [3:0] _2531;
    wire _2533;
    wire _6838;
    wire _1408;
    wire _1409;
    wire _6839;
    wire _319;
    reg _1846;
    wire _6847;
    wire _6851;
    wire _6852;
    wire _6853;
    wire _6858;
    wire _6685;
    wire _6842;
    wire _6841;
    wire _6843;
    wire _6844;
    wire _320;
    reg _6683;
    wire _6684;
    wire _6686;
    wire _6846;
    wire _6859;
    wire _321;
    reg f_sweeping;
    wire _6873;
    wire _322;
    reg f_image_valid;
    wire _6876;
    wire [3:0] _3607;
    wire _6875;
    wire _6877;
    wire _3603;
    wire _3604;
    wire _3600;
    wire _3601;
    wire _3598;
    wire _1305;
    wire _1300;
    wire _1306;
    wire _3599;
    wire _3602;
    wire _3605;
    wire _6878;
    wire _323;
    reg _2556;
    wire _2560;
    wire _2572;
    wire [1:0] _6905;
    wire [1:0] _324;
    reg [1:0] _346;
    wire _1373;
    wire _2778;
    wire _325;
    wire [7:0] _6969;
    wire [3:0] _6966;
    reg [7:0] _6987;
    wire _6965;
    wire [7:0] _7004;
    wire [12:0] _6924;
    wire [15:0] _6926;
    wire [15:0] _6923;
    wire [2:0] _6918;
    wire _6920;
    wire _6917;
    wire _6921;
    wire [15:0] _6927;
    wire [7:0] _6913;
    wire [15:0] _6914;
    wire [7:0] _6910;
    wire [15:0] _6911;
    wire _6909;
    wire [15:0] _6912;
    wire _6907;
    wire [15:0] _6915;
    wire [15:0] _6928;
    wire [15:0] _6929;
    wire [15:0] _326;
    reg [15:0] _1393;
    wire _6964;
    wire [7:0] _7021;
    wire [2:0] _1307;
    reg [7:0] _7045;
    wire _328;
    reg _1319;
    reg _1322;
    wire [6:0] _6930;
    wire [6:0] _6931;
    wire [6:0] _329;
    reg [6:0] _1316;
    wire [7:0] _1323;
    wire _6937;
    wire [7:0] _6938;
    wire [7:0] _6939;
    wire [7:0] _6941;
    wire [7:0] _330;
    reg [7:0] _1303;
    wire _1304;
    wire [1:0] _6946;
    wire _6943;
    wire _6944;
    wire [1:0] _6947;
    wire _1293;
    wire _1294;
    wire [1:0] _6948;
    wire [1:0] _6950;
    wire [1:0] _331;
    reg [1:0] _1297;
    wire _1299;
    wire _6962;
    wire [7:0] _7046;
    wire [6:0] _6959;
    wire [7:0] _6961;
    wire [2:0] _6952;
    wire _1287;
    wire _1283;
    wire _1288;
    wire [2:0] _6953;
    wire [2:0] _6955;
    wire [2:0] _332;
    reg [2:0] _1291;
    wire _3798;
    wire [7:0] _7047;
    reg _1286;
    wire _334;
    reg _1279;
    reg _1282;
    wire _3791;
    wire _3792;
    wire _3793;
    wire [7:0] _7048;
    wire _6934;
    reg _6933;
    wire _6935;
    wire [7:0] _7052;
    wire [7:0] _335;
    reg [7:0] _6958;
    wire _7053;
    wire vdd;
    wire _337;
    wire _339;
    wire _341;
    reg _1273;
    reg _1275;
    wire _1276;
    wire _7054;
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
    assign _2457 = _312[7:0];
    assign _2455 = 4'b0000;
    assign _2454 = _2377[3:0];
    assign _2456 = _2454 == _2455;
    assign _2458 = _2456 ? _2382 : _2457;
    assign _2452 = _312[15:8];
    assign _2450 = 4'b0001;
    assign _2449 = _2377[3:0];
    assign _2451 = _2449 == _2450;
    assign _2453 = _2451 ? _2382 : _2452;
    assign _2447 = _312[23:16];
    assign _2445 = 4'b0010;
    assign _2444 = _2377[3:0];
    assign _2446 = _2444 == _2445;
    assign _2448 = _2446 ? _2382 : _2447;
    assign _2442 = _312[31:24];
    assign _2440 = 4'b0011;
    assign _2439 = _2377[3:0];
    assign _2441 = _2439 == _2440;
    assign _2443 = _2441 ? _2382 : _2442;
    assign _2437 = _312[39:32];
    assign _2435 = 4'b0100;
    assign _2434 = _2377[3:0];
    assign _2436 = _2434 == _2435;
    assign _2438 = _2436 ? _2382 : _2437;
    assign _2432 = _312[47:40];
    assign _2430 = 4'b0101;
    assign _2429 = _2377[3:0];
    assign _2431 = _2429 == _2430;
    assign _2433 = _2431 ? _2382 : _2432;
    assign _2427 = _312[55:48];
    assign _2425 = 4'b0110;
    assign _2424 = _2377[3:0];
    assign _2426 = _2424 == _2425;
    assign _2428 = _2426 ? _2382 : _2427;
    assign _2422 = _312[63:56];
    assign _2420 = 4'b0111;
    assign _2419 = _2377[3:0];
    assign _2421 = _2419 == _2420;
    assign _2423 = _2421 ? _2382 : _2422;
    assign _2417 = _312[71:64];
    assign _2415 = 4'b1000;
    assign _2414 = _2377[3:0];
    assign _2416 = _2414 == _2415;
    assign _2418 = _2416 ? _2382 : _2417;
    assign _2412 = _312[79:72];
    assign _2410 = 4'b1001;
    assign _2409 = _2377[3:0];
    assign _2411 = _2409 == _2410;
    assign _2413 = _2411 ? _2382 : _2412;
    assign _2407 = _312[87:80];
    assign _2405 = 4'b1010;
    assign _2404 = _2377[3:0];
    assign _2406 = _2404 == _2405;
    assign _2408 = _2406 ? _2382 : _2407;
    assign _2402 = _312[95:88];
    assign _2400 = 4'b1011;
    assign _2399 = _2377[3:0];
    assign _2401 = _2399 == _2400;
    assign _2403 = _2401 ? _2382 : _2402;
    assign _2397 = _312[103:96];
    assign _2395 = 4'b1100;
    assign _2394 = _2377[3:0];
    assign _2396 = _2394 == _2395;
    assign _2398 = _2396 ? _2382 : _2397;
    assign _2392 = _312[111:104];
    assign _2390 = 4'b1101;
    assign _2389 = _2377[3:0];
    assign _2391 = _2389 == _2390;
    assign _2393 = _2391 ? _2382 : _2392;
    assign _2387 = _312[119:112];
    assign _2385 = 4'b1110;
    assign _2384 = _2377[3:0];
    assign _2386 = _2384 == _2385;
    assign _2388 = _2386 ? _2382 : _2387;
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
    assign _1919 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1919;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wd1 <= _1345;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2367 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2367;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wd0 <= _1345;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1855)
        0:
            _2382 <= f_pkt_wd0;
        1:
            _2382 <= f_pkt_wd1;
        2:
            _2382 <= _1448;
        default:
            _2382 <= _1448;
        endcase
    end
    assign _2381 = _312[127:120];
    assign _2379 = 4'b1111;
    assign _2378 = _2377[3:0];
    assign _2380 = _2378 == _2379;
    assign _2383 = _2380 ? _2382 : _2381;
    assign _2459 = { _2383,
                     _2388,
                     _2393,
                     _2398,
                     _2403,
                     _2408,
                     _2413,
                     _2418,
                     _2423,
                     _2428,
                     _2433,
                     _2438,
                     _2443,
                     _2448,
                     _2453,
                     _2458 };
    assign _2460 = f_store_we ? _1412 : _2459;
    assign _2461 = f_store_we | f_rmw_go;
    assign _2515 = f_pkt_g0 | f_pkt_g1;
    assign _2526 = _2515 | f_pkt_gh;
    assign _2462 = f_fetch_rd | f_sweeping;
    assign _2527 = _2462 | _2526;
    assign _2551 = f_beat[1:0];
    assign _2552 = { _1265,
                     _2551 };
    assign _2549 = f_sw_cnt[11:4];
    assign _2534 = _1393[11:4];
    assign _2535 = _2533 ? _2534 : _2530;
    assign _2536 = _1409 ? _2535 : _2530;
    assign _22 = _2536;
    always @(posedge _339) begin
        if (_337)
            _2530 <= _1345;
        else
            _2530 <= _22;
    end
    assign _2544 = _2543[11:4];
    assign _2545 = f_store_we ? _2530 : _2544;
    assign _2550 = f_sweeping ? _2549 : _2545;
    assign _2553 = f_fetch_rd ? _2552 : _2550;
    assign _2737 = _2646 & _2736;
    assign _2738 = ~ _2737;
    assign _2601 = _757[23:16];
    assign _2599 = _774[86:79];
    assign _2598 = _768[86:79];
    assign _2597 = _762[86:79];
    assign _2596 = _362[86:79];
    always @* begin
        case (f_winner)
        0:
            _2600 <= _2596;
        1:
            _2600 <= _2597;
        2:
            _2600 <= _2598;
        default:
            _2600 <= _2599;
        endcase
    end
    assign _2602 = _2578 ? _2601 : _2600;
    assign _2603 = _2602 & _2593;
    assign _2594 = ~ _2593;
    assign _2595 = f_poe & _2594;
    assign _2604 = _2595 | _2603;
    assign _2638 = _2604 | _2637;
    assign _2639 = _2583 ? _2638 : f_poe;
    assign _2641 = _2575 ? _1345 : _2639;
    assign _2643 = _2572 ? _1345 : _2641;
    assign _24 = _2643;
    always @(posedge _339) begin
        if (_337)
            f_poe <= _1345;
        else
            f_poe <= _24;
    end
    assign _2739 = f_poe & _2738;
    assign _2764 = ~ _2646;
    assign _2734 = f_lane1_out & _2728;
    assign _2733 = ~ f_lane1_out;
    assign _2731 = ~ f_lane0_out;
    assign _2732 = _2731 & _2728;
    assign _2730 = f_lane0_out & _2728;
    assign _2729 = ~ f_lane0_out;
    assign _2728 = f_pout[0:0];
    assign _2727 = _2656[2:0];
    always @* begin
        case (_2727)
        0:
            _2735 <= _2728;
        1:
            _2735 <= f_lane0_out;
        2:
            _2735 <= _2729;
        3:
            _2735 <= _2730;
        4:
            _2735 <= _2732;
        5:
            _2735 <= f_lane1_out;
        6:
            _2735 <= _2733;
        default:
            _2735 <= _2734;
        endcase
    end
    assign _2725 = f_lane1_out & _2719;
    assign _2724 = ~ f_lane1_out;
    assign _2722 = ~ f_lane0_out;
    assign _2723 = _2722 & _2719;
    assign _2721 = f_lane0_out & _2719;
    assign _2720 = ~ f_lane0_out;
    assign _2719 = f_pout[1:1];
    assign _2718 = _2656[5:3];
    always @* begin
        case (_2718)
        0:
            _2726 <= _2719;
        1:
            _2726 <= f_lane0_out;
        2:
            _2726 <= _2720;
        3:
            _2726 <= _2721;
        4:
            _2726 <= _2723;
        5:
            _2726 <= f_lane1_out;
        6:
            _2726 <= _2724;
        default:
            _2726 <= _2725;
        endcase
    end
    assign _2716 = f_lane1_out & _2710;
    assign _2715 = ~ f_lane1_out;
    assign _2713 = ~ f_lane0_out;
    assign _2714 = _2713 & _2710;
    assign _2712 = f_lane0_out & _2710;
    assign _2711 = ~ f_lane0_out;
    assign _2710 = f_pout[2:2];
    assign _2709 = _2656[8:6];
    always @* begin
        case (_2709)
        0:
            _2717 <= _2710;
        1:
            _2717 <= f_lane0_out;
        2:
            _2717 <= _2711;
        3:
            _2717 <= _2712;
        4:
            _2717 <= _2714;
        5:
            _2717 <= f_lane1_out;
        6:
            _2717 <= _2715;
        default:
            _2717 <= _2716;
        endcase
    end
    assign _2707 = f_lane1_out & _2701;
    assign _2706 = ~ f_lane1_out;
    assign _2704 = ~ f_lane0_out;
    assign _2705 = _2704 & _2701;
    assign _2703 = f_lane0_out & _2701;
    assign _2702 = ~ f_lane0_out;
    assign _2701 = f_pout[3:3];
    assign _2700 = _2656[11:9];
    always @* begin
        case (_2700)
        0:
            _2708 <= _2701;
        1:
            _2708 <= f_lane0_out;
        2:
            _2708 <= _2702;
        3:
            _2708 <= _2703;
        4:
            _2708 <= _2705;
        5:
            _2708 <= f_lane1_out;
        6:
            _2708 <= _2706;
        default:
            _2708 <= _2707;
        endcase
    end
    assign _2698 = f_lane1_out & _2692;
    assign _2697 = ~ f_lane1_out;
    assign _2695 = ~ f_lane0_out;
    assign _2696 = _2695 & _2692;
    assign _2694 = f_lane0_out & _2692;
    assign _2693 = ~ f_lane0_out;
    assign _2692 = f_pout[4:4];
    assign _2691 = _2656[14:12];
    always @* begin
        case (_2691)
        0:
            _2699 <= _2692;
        1:
            _2699 <= f_lane0_out;
        2:
            _2699 <= _2693;
        3:
            _2699 <= _2694;
        4:
            _2699 <= _2696;
        5:
            _2699 <= f_lane1_out;
        6:
            _2699 <= _2697;
        default:
            _2699 <= _2698;
        endcase
    end
    assign _2689 = f_lane1_out & _2683;
    assign _2688 = ~ f_lane1_out;
    assign _2686 = ~ f_lane0_out;
    assign _2687 = _2686 & _2683;
    assign _2685 = f_lane0_out & _2683;
    assign _2684 = ~ f_lane0_out;
    assign _2683 = f_pout[5:5];
    assign _2682 = _2656[17:15];
    always @* begin
        case (_2682)
        0:
            _2690 <= _2683;
        1:
            _2690 <= f_lane0_out;
        2:
            _2690 <= _2684;
        3:
            _2690 <= _2685;
        4:
            _2690 <= _2687;
        5:
            _2690 <= f_lane1_out;
        6:
            _2690 <= _2688;
        default:
            _2690 <= _2689;
        endcase
    end
    assign _2680 = f_lane1_out & _2674;
    assign _2679 = ~ f_lane1_out;
    assign _2677 = ~ f_lane0_out;
    assign _2678 = _2677 & _2674;
    assign _2676 = f_lane0_out & _2674;
    assign _2675 = ~ f_lane0_out;
    assign _2674 = f_pout[6:6];
    assign _2673 = _2656[20:18];
    always @* begin
        case (_2673)
        0:
            _2681 <= _2674;
        1:
            _2681 <= f_lane0_out;
        2:
            _2681 <= _2675;
        3:
            _2681 <= _2676;
        4:
            _2681 <= _2678;
        5:
            _2681 <= f_lane1_out;
        6:
            _2681 <= _2679;
        default:
            _2681 <= _2680;
        endcase
    end
    assign _2671 = f_lane1_out & _2661;
    assign _2670 = ~ f_lane1_out;
    assign _2666 = ~ f_lane0_out;
    assign _2667 = _2666 & _2661;
    assign _2665 = f_lane0_out & _2661;
    assign _2664 = ~ f_lane0_out;
    assign _2756 = { _2754,
                     _2753 };
    assign _2753 = _651[0:0];
    assign _2754 = { _2753,
                     _2753 };
    assign _2755 = { _2754,
                     _2754 };
    assign _2757 = { _2755,
                     _2756 };
    assign _2758 = { _2757,
                     _2753 };
    assign _2759 = _2758 & _2637;
    assign _2635 = _2631 & _2629;
    assign _2634 = _2631 & _2627;
    assign _2633 = _2631 & _2624;
    assign _2631 = ~ _2618;
    assign _2632 = _2631 & _2621;
    assign _2629 = _2626 & _2623;
    assign _2630 = _2618 & _2629;
    assign _2626 = ~ _2619;
    assign _2627 = _2626 & _2620;
    assign _2628 = _2618 & _2627;
    assign _2623 = ~ _2620;
    assign _2624 = _2619 & _2623;
    assign _2625 = _2618 & _2624;
    assign _2620 = _2617[0:0];
    assign _2619 = _2617[1:1];
    assign _2621 = _2619 & _2620;
    assign _2618 = _2617[2:2];
    assign _2622 = _2618 & _2621;
    assign _2636 = { _2622,
                     _2625,
                     _2628,
                     _2630,
                     _2632,
                     _2633,
                     _2634,
                     _2635 };
    assign _2605 = ~ _2578;
    assign _2611 = _2605 & _2610;
    assign _2637 = _2611 ? _2636 : _1345;
    assign _2751 = ~ _2637;
    assign _2747 = _757[15:8];
    assign _2745 = _774[78:71];
    assign _2744 = _768[78:71];
    assign _2743 = _762[78:71];
    assign _2742 = _362[78:71];
    always @* begin
        case (f_winner)
        0:
            _2746 <= _2742;
        1:
            _2746 <= _2743;
        2:
            _2746 <= _2744;
        default:
            _2746 <= _2745;
        endcase
    end
    assign _2748 = _2578 ? _2747 : _2746;
    assign _2749 = _2748 & _2593;
    assign _2592 = _757[7:0];
    assign _2590 = _774[70:63];
    assign _2589 = _768[70:63];
    assign _2588 = _762[70:63];
    assign _2587 = _362[70:63];
    always @* begin
        case (f_winner)
        0:
            _2591 <= _2587;
        1:
            _2591 <= _2588;
        2:
            _2591 <= _2589;
        default:
            _2591 <= _2590;
        endcase
    end
    assign _2593 = _2578 ? _2592 : _2591;
    assign _2740 = ~ _2593;
    assign _2741 = f_pout & _2740;
    assign _2750 = _2741 | _2749;
    assign _2752 = _2750 & _2751;
    assign _2760 = _2752 | _2759;
    assign _2580 = 2'b00;
    assign _2581 = _705 == _2580;
    assign _2582 = _2581 | _707;
    assign _2583 = _2579 & _2582;
    assign _2761 = _2583 ? _2760 : f_pout;
    assign _2763 = _2572 ? _1345 : _2761;
    assign _26 = _2763;
    always @(posedge _339) begin
        if (_337)
            f_pout <= _1345;
        else
            f_pout <= _26;
    end
    assign _2661 = f_pout[7:7];
    assign _2656 = { _2649,
                     _2652,
                     _2655 };
    assign _2657 = _2656[23:21];
    always @* begin
        case (_2657)
        0:
            _2672 <= _2661;
        1:
            _2672 <= f_lane0_out;
        2:
            _2672 <= _2664;
        3:
            _2672 <= _2665;
        4:
            _2672 <= _2667;
        5:
            _2672 <= f_lane1_out;
        6:
            _2672 <= _2670;
        default:
            _2672 <= _2671;
        endcase
    end
    assign _2736 = { _2672,
                     _2681,
                     _2690,
                     _2699,
                     _2708,
                     _2717,
                     _2726,
                     _2735 };
    assign _2765 = _2736 & _2764;
    always @(posedge _339) begin
        if (_337)
            _2809 <= _2580;
        else
            _2809 <= _2806;
    end
    assign _2816 = { _2809,
                     _2812,
                     _2815 };
    always @(posedge _339) begin
        if (_337)
            _2775 <= _1129;
        else
            _2775 <= _1253;
    end
    assign _2782 = { _2775,
                     _2777,
                     _2778,
                     _2781 };
    always @(posedge _339) begin
        if (_337)
            _2771 <= _2580;
        else
            _2771 <= f_winner;
    end
    assign _2768 = _1265[5:4];
    assign _2772 = { _2768,
                     _2771 };
    assign _2767 = _1265[3:0];
    assign _2766 = _1256[5:4];
    always @* begin
        case (_2766)
        0:
            _2817 <= _2767;
        1:
            _2817 <= _2772;
        2:
            _2817 <= _2782;
        default:
            _2817 <= _2816;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _2822 <= _1129;
        else
            _2822 <= f_viol_now;
    end
    assign _7050 = ~ _99;
    assign _7049 = ~ _100;
    assign _7051 = { _325,
                     _111,
                     _109,
                     _101,
                     _7049,
                     _7050,
                     _98,
                     _97 };
    assign _2878 = _2854 ? _2877 : _2857;
    assign _32 = _2878;
    always @(posedge _339) begin
        if (_337)
            _2857 <= _1345;
        else
            _2857 <= _32;
    end
    assign _33 = _2857;
    assign _7044 = _5491 ? _1345 : _33;
    assign _3088 = 5'b11111;
    assign _3089 = _2883 == _3088;
    assign _3090 = _2880 & _3089;
    always @(posedge _339) begin
        if (_337)
            _3091 <= _1345;
        else
            if (_3090)
                _3091 <= _163;
    end
    assign _3082 = 5'b11110;
    assign _3083 = _2883 == _3082;
    assign _3084 = _2880 & _3083;
    always @(posedge _339) begin
        if (_337)
            _3085 <= _1345;
        else
            if (_3084)
                _3085 <= _163;
    end
    assign _3076 = 5'b11101;
    assign _3077 = _2883 == _3076;
    assign _3078 = _2880 & _3077;
    always @(posedge _339) begin
        if (_337)
            _3079 <= _1345;
        else
            if (_3078)
                _3079 <= _163;
    end
    assign _3070 = 5'b11100;
    assign _3071 = _2883 == _3070;
    assign _3072 = _2880 & _3071;
    always @(posedge _339) begin
        if (_337)
            _3073 <= _1345;
        else
            if (_3072)
                _3073 <= _163;
    end
    assign _3064 = 5'b11011;
    assign _3065 = _2883 == _3064;
    assign _3066 = _2880 & _3065;
    always @(posedge _339) begin
        if (_337)
            _3067 <= _1345;
        else
            if (_3066)
                _3067 <= _163;
    end
    assign _3058 = 5'b11010;
    assign _3059 = _2883 == _3058;
    assign _3060 = _2880 & _3059;
    always @(posedge _339) begin
        if (_337)
            _3061 <= _1345;
        else
            if (_3060)
                _3061 <= _163;
    end
    assign _3052 = 5'b11001;
    assign _3053 = _2883 == _3052;
    assign _3054 = _2880 & _3053;
    always @(posedge _339) begin
        if (_337)
            _3055 <= _1345;
        else
            if (_3054)
                _3055 <= _163;
    end
    assign _3046 = 5'b11000;
    assign _3047 = _2883 == _3046;
    assign _3048 = _2880 & _3047;
    always @(posedge _339) begin
        if (_337)
            _3049 <= _1345;
        else
            if (_3048)
                _3049 <= _163;
    end
    assign _3040 = 5'b10111;
    assign _3041 = _2883 == _3040;
    assign _3042 = _2880 & _3041;
    always @(posedge _339) begin
        if (_337)
            _3043 <= _1345;
        else
            if (_3042)
                _3043 <= _163;
    end
    assign _3034 = 5'b10110;
    assign _3035 = _2883 == _3034;
    assign _3036 = _2880 & _3035;
    always @(posedge _339) begin
        if (_337)
            _3037 <= _1345;
        else
            if (_3036)
                _3037 <= _163;
    end
    assign _3028 = 5'b10101;
    assign _3029 = _2883 == _3028;
    assign _3030 = _2880 & _3029;
    always @(posedge _339) begin
        if (_337)
            _3031 <= _1345;
        else
            if (_3030)
                _3031 <= _163;
    end
    assign _3022 = 5'b10100;
    assign _3023 = _2883 == _3022;
    assign _3024 = _2880 & _3023;
    always @(posedge _339) begin
        if (_337)
            _3025 <= _1345;
        else
            if (_3024)
                _3025 <= _163;
    end
    assign _3016 = 5'b10011;
    assign _3017 = _2883 == _3016;
    assign _3018 = _2880 & _3017;
    always @(posedge _339) begin
        if (_337)
            _3019 <= _1345;
        else
            if (_3018)
                _3019 <= _163;
    end
    assign _3010 = 5'b10010;
    assign _3011 = _2883 == _3010;
    assign _3012 = _2880 & _3011;
    always @(posedge _339) begin
        if (_337)
            _3013 <= _1345;
        else
            if (_3012)
                _3013 <= _163;
    end
    assign _3004 = 5'b10001;
    assign _3005 = _2883 == _3004;
    assign _3006 = _2880 & _3005;
    always @(posedge _339) begin
        if (_337)
            _3007 <= _1345;
        else
            if (_3006)
                _3007 <= _163;
    end
    assign _2998 = 5'b10000;
    assign _2999 = _2883 == _2998;
    assign _3000 = _2880 & _2999;
    always @(posedge _339) begin
        if (_337)
            _3001 <= _1345;
        else
            if (_3000)
                _3001 <= _163;
    end
    assign _2992 = 5'b01111;
    assign _2993 = _2883 == _2992;
    assign _2994 = _2880 & _2993;
    always @(posedge _339) begin
        if (_337)
            _2995 <= _1345;
        else
            if (_2994)
                _2995 <= _163;
    end
    assign _2986 = 5'b01110;
    assign _2987 = _2883 == _2986;
    assign _2988 = _2880 & _2987;
    always @(posedge _339) begin
        if (_337)
            _2989 <= _1345;
        else
            if (_2988)
                _2989 <= _163;
    end
    assign _2980 = 5'b01101;
    assign _2981 = _2883 == _2980;
    assign _2982 = _2880 & _2981;
    always @(posedge _339) begin
        if (_337)
            _2983 <= _1345;
        else
            if (_2982)
                _2983 <= _163;
    end
    assign _2974 = 5'b01100;
    assign _2975 = _2883 == _2974;
    assign _2976 = _2880 & _2975;
    always @(posedge _339) begin
        if (_337)
            _2977 <= _1345;
        else
            if (_2976)
                _2977 <= _163;
    end
    assign _2968 = 5'b01011;
    assign _2969 = _2883 == _2968;
    assign _2970 = _2880 & _2969;
    always @(posedge _339) begin
        if (_337)
            _2971 <= _1345;
        else
            if (_2970)
                _2971 <= _163;
    end
    assign _2962 = 5'b01010;
    assign _2963 = _2883 == _2962;
    assign _2964 = _2880 & _2963;
    always @(posedge _339) begin
        if (_337)
            _2965 <= _1345;
        else
            if (_2964)
                _2965 <= _163;
    end
    assign _2956 = 5'b01001;
    assign _2957 = _2883 == _2956;
    assign _2958 = _2880 & _2957;
    always @(posedge _339) begin
        if (_337)
            _2959 <= _1345;
        else
            if (_2958)
                _2959 <= _163;
    end
    assign _2950 = 5'b01000;
    assign _2951 = _2883 == _2950;
    assign _2952 = _2880 & _2951;
    always @(posedge _339) begin
        if (_337)
            _2953 <= _1345;
        else
            if (_2952)
                _2953 <= _163;
    end
    assign _2944 = 5'b00111;
    assign _2945 = _2883 == _2944;
    assign _2946 = _2880 & _2945;
    always @(posedge _339) begin
        if (_337)
            _2947 <= _1345;
        else
            if (_2946)
                _2947 <= _163;
    end
    assign _2938 = 5'b00110;
    assign _2939 = _2883 == _2938;
    assign _2940 = _2880 & _2939;
    always @(posedge _339) begin
        if (_337)
            _2941 <= _1345;
        else
            if (_2940)
                _2941 <= _163;
    end
    assign _2932 = 5'b00101;
    assign _2933 = _2883 == _2932;
    assign _2934 = _2880 & _2933;
    always @(posedge _339) begin
        if (_337)
            _2935 <= _1345;
        else
            if (_2934)
                _2935 <= _163;
    end
    assign _2926 = 5'b00100;
    assign _2927 = _2883 == _2926;
    assign _2928 = _2880 & _2927;
    always @(posedge _339) begin
        if (_337)
            _2929 <= _1345;
        else
            if (_2928)
                _2929 <= _163;
    end
    assign _2920 = 5'b00011;
    assign _2921 = _2883 == _2920;
    assign _2922 = _2880 & _2921;
    always @(posedge _339) begin
        if (_337)
            _2923 <= _1345;
        else
            if (_2922)
                _2923 <= _163;
    end
    assign _2914 = 5'b00010;
    assign _2915 = _2883 == _2914;
    assign _2916 = _2880 & _2915;
    always @(posedge _339) begin
        if (_337)
            _2917 <= _1345;
        else
            if (_2916)
                _2917 <= _163;
    end
    assign _2908 = 5'b00001;
    assign _2909 = _2883 == _2908;
    assign _2910 = _2880 & _2909;
    always @(posedge _339) begin
        if (_337)
            _2911 <= _1345;
        else
            if (_2910)
                _2911 <= _163;
    end
    assign _2902 = 5'b00000;
    assign _2885 = _2883 + _2908;
    assign _2886 = _2880 ? _2885 : _2883;
    assign _34 = _2886;
    always @(posedge _339) begin
        if (_337)
            _2883 <= _2902;
        else
            _2883 <= _34;
    end
    assign _2903 = _2883 == _2902;
    assign _2904 = _2880 & _2903;
    always @(posedge _339) begin
        if (_337)
            _2905 <= _1345;
        else
            if (_2904)
                _2905 <= _163;
    end
    assign _2898 = _2896 + _2908;
    assign _2899 = _2893 ? _2898 : _2896;
    assign _35 = _2899;
    always @(posedge _339) begin
        if (_337)
            _2896 <= _2902;
        else
            _2896 <= _35;
    end
    always @* begin
        case (_2896)
        0:
            _3092 <= _2905;
        1:
            _3092 <= _2911;
        2:
            _3092 <= _2917;
        3:
            _3092 <= _2923;
        4:
            _3092 <= _2929;
        5:
            _3092 <= _2935;
        6:
            _3092 <= _2941;
        7:
            _3092 <= _2947;
        8:
            _3092 <= _2953;
        9:
            _3092 <= _2959;
        10:
            _3092 <= _2965;
        11:
            _3092 <= _2971;
        12:
            _3092 <= _2977;
        13:
            _3092 <= _2983;
        14:
            _3092 <= _2989;
        15:
            _3092 <= _2995;
        16:
            _3092 <= _3001;
        17:
            _3092 <= _3007;
        18:
            _3092 <= _3013;
        19:
            _3092 <= _3019;
        20:
            _3092 <= _3025;
        21:
            _3092 <= _3031;
        22:
            _3092 <= _3037;
        23:
            _3092 <= _3043;
        24:
            _3092 <= _3049;
        25:
            _3092 <= _3055;
        26:
            _3092 <= _3061;
        27:
            _3092 <= _3067;
        28:
            _3092 <= _3073;
        29:
            _3092 <= _3079;
        30:
            _3092 <= _3085;
        default:
            _3092 <= _3091;
        endcase
    end
    assign _36 = _3092;
    assign _7041 = _100 ? _1345 : _36;
    assign _7035 = _49[47:40];
    assign _7034 = _49[39:32];
    assign _7033 = _49[31:24];
    assign _7032 = _49[23:16];
    assign _7031 = _49[15:8];
    assign _3454 = 3'b111;
    assign _3455 = _3099 == _3454;
    assign _3456 = _3096 & _3455;
    assign _3453 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _339) begin
        if (_337)
            _3457 <= _3453;
        else
            if (_3456)
                _3457 <= _47;
    end
    assign _3448 = 3'b110;
    assign _3449 = _3099 == _3448;
    assign _3450 = _3096 & _3449;
    always @(posedge _339) begin
        if (_337)
            _3451 <= _3453;
        else
            if (_3450)
                _3451 <= _47;
    end
    assign _3442 = 3'b101;
    assign _3443 = _3099 == _3442;
    assign _3444 = _3096 & _3443;
    always @(posedge _339) begin
        if (_337)
            _3445 <= _3453;
        else
            if (_3444)
                _3445 <= _47;
    end
    assign _3436 = 3'b100;
    assign _3437 = _3099 == _3436;
    assign _3438 = _3096 & _3437;
    always @(posedge _339) begin
        if (_337)
            _3439 <= _3453;
        else
            if (_3438)
                _3439 <= _47;
    end
    assign _3430 = 3'b011;
    assign _3431 = _3099 == _3430;
    assign _3432 = _3096 & _3431;
    always @(posedge _339) begin
        if (_337)
            _3433 <= _3453;
        else
            if (_3432)
                _3433 <= _47;
    end
    assign _3424 = 3'b010;
    assign _3425 = _3099 == _3424;
    assign _3426 = _3096 & _3425;
    always @(posedge _339) begin
        if (_337)
            _3427 <= _3453;
        else
            if (_3426)
                _3427 <= _47;
    end
    assign _3418 = 3'b001;
    assign _3419 = _3099 == _3418;
    assign _3420 = _3096 & _3419;
    always @(posedge _339) begin
        if (_337)
            _3421 <= _3453;
        else
            if (_3420)
                _3421 <= _47;
    end
    assign _3101 = _3099 + _3418;
    assign _3102 = _3096 ? _3101 : _3099;
    assign _37 = _3102;
    always @(posedge _339) begin
        if (_337)
            _3099 <= _1137;
        else
            _3099 <= _37;
    end
    assign _3413 = _3099 == _1137;
    assign _3414 = _3096 & _3413;
    assign _2804 = { _2796,
                     f_unexp_now };
    assign _2806 = f_amb_now ? _2580 : _2804;
    assign _3393 = _3284 - _3389;
    assign _3110 = 29'b11111111111111111111111111111;
    assign _3109 = 29'b00000000000000000000000000000;
    assign _3112 = 29'b00000000000000000000000000001;
    assign _3113 = ts_hi_m1 + _3112;
    assign _3106 = ts_reg[2:0];
    assign _3108 = _3106 == _3454;
    assign _3114 = _3108 ? _3113 : ts_hi_m1;
    assign _38 = _3114;
    always @(posedge _339) begin
        if (_337)
            ts_hi_m1 <= _3110;
        else
            ts_hi_m1 <= _38;
    end
    assign _3391 = ts_reg[31:3];
    assign _3132 = _3119 + _3418;
    assign _3128 = _3119 == _3454;
    assign _3129 = ~ _3128;
    assign _3126 = _750[0:0];
    assign _3130 = _3126 & _3129;
    assign _3133 = _3130 ? _3132 : _3119;
    assign _3123 = _750[0:0];
    assign _3124 = ~ _3123;
    assign _3121 = _382[0:0];
    assign _3120 = f_chg_now[0:0];
    assign _3122 = _3120 & _3121;
    assign _3125 = _3122 & _3124;
    assign _3135 = _3125 ? _3418 : _3133;
    assign _3116 = _346 == _1336;
    assign _3136 = _3116 ? _3135 : _3119;
    assign _39 = _3136;
    always @(posedge _339) begin
        if (_337)
            _3119 <= _1137;
        else
            _3119 <= _39;
    end
    assign _3382 = _750[0:0];
    assign _3384 = _3382 ? _3119 : _1137;
    assign _3153 = _3140 + _3418;
    assign _3149 = _3140 == _3454;
    assign _3150 = ~ _3149;
    assign _3147 = _750[1:1];
    assign _3151 = _3147 & _3150;
    assign _3154 = _3151 ? _3153 : _3140;
    assign _3144 = _750[1:1];
    assign _3145 = ~ _3144;
    assign _3142 = _382[1:1];
    assign _3141 = f_chg_now[1:1];
    assign _3143 = _3141 & _3142;
    assign _3146 = _3143 & _3145;
    assign _3156 = _3146 ? _3418 : _3154;
    assign _3137 = _346 == _1336;
    assign _3157 = _3137 ? _3156 : _3140;
    assign _40 = _3157;
    always @(posedge _339) begin
        if (_337)
            _3140 <= _1137;
        else
            _3140 <= _40;
    end
    assign _3379 = _750[1:1];
    assign _3381 = _3379 ? _3140 : _1137;
    assign _3385 = _3341 ? _3384 : _3381;
    assign _3174 = _3161 + _3418;
    assign _3170 = _3161 == _3454;
    assign _3171 = ~ _3170;
    assign _3168 = _750[2:2];
    assign _3172 = _3168 & _3171;
    assign _3175 = _3172 ? _3174 : _3161;
    assign _3165 = _750[2:2];
    assign _3166 = ~ _3165;
    assign _3163 = _382[2:2];
    assign _3162 = f_chg_now[2:2];
    assign _3164 = _3162 & _3163;
    assign _3167 = _3164 & _3166;
    assign _3177 = _3167 ? _3418 : _3175;
    assign _3158 = _346 == _1336;
    assign _3178 = _3158 ? _3177 : _3161;
    assign _41 = _3178;
    always @(posedge _339) begin
        if (_337)
            _3161 <= _1137;
        else
            _3161 <= _41;
    end
    assign _3375 = _750[2:2];
    assign _3377 = _3375 ? _3161 : _1137;
    assign _3195 = _3182 + _3418;
    assign _3191 = _3182 == _3454;
    assign _3192 = ~ _3191;
    assign _3189 = _750[3:3];
    assign _3193 = _3189 & _3192;
    assign _3196 = _3193 ? _3195 : _3182;
    assign _3186 = _750[3:3];
    assign _3187 = ~ _3186;
    assign _3184 = _382[3:3];
    assign _3183 = f_chg_now[3:3];
    assign _3185 = _3183 & _3184;
    assign _3188 = _3185 & _3187;
    assign _3198 = _3188 ? _3418 : _3196;
    assign _3179 = _346 == _1336;
    assign _3199 = _3179 ? _3198 : _3182;
    assign _42 = _3199;
    always @(posedge _339) begin
        if (_337)
            _3182 <= _1137;
        else
            _3182 <= _42;
    end
    assign _3372 = _750[3:3];
    assign _3374 = _3372 ? _3182 : _1137;
    assign _3378 = _3344 ? _3377 : _3374;
    assign _3386 = _3343 ? _3385 : _3378;
    assign _3216 = _3203 + _3418;
    assign _3212 = _3203 == _3454;
    assign _3213 = ~ _3212;
    assign _3210 = _750[4:4];
    assign _3214 = _3210 & _3213;
    assign _3217 = _3214 ? _3216 : _3203;
    assign _3207 = _750[4:4];
    assign _3208 = ~ _3207;
    assign _3205 = _382[4:4];
    assign _3204 = f_chg_now[4:4];
    assign _3206 = _3204 & _3205;
    assign _3209 = _3206 & _3208;
    assign _3219 = _3209 ? _3418 : _3217;
    assign _3200 = _346 == _1336;
    assign _3220 = _3200 ? _3219 : _3203;
    assign _43 = _3220;
    always @(posedge _339) begin
        if (_337)
            _3203 <= _1137;
        else
            _3203 <= _43;
    end
    assign _3367 = _750[4:4];
    assign _3369 = _3367 ? _3203 : _1137;
    assign _3237 = _3224 + _3418;
    assign _3233 = _3224 == _3454;
    assign _3234 = ~ _3233;
    assign _3231 = _750[5:5];
    assign _3235 = _3231 & _3234;
    assign _3238 = _3235 ? _3237 : _3224;
    assign _3228 = _750[5:5];
    assign _3229 = ~ _3228;
    assign _3226 = _382[5:5];
    assign _3225 = f_chg_now[5:5];
    assign _3227 = _3225 & _3226;
    assign _3230 = _3227 & _3229;
    assign _3240 = _3230 ? _3418 : _3238;
    assign _3221 = _346 == _1336;
    assign _3241 = _3221 ? _3240 : _3224;
    assign _44 = _3241;
    always @(posedge _339) begin
        if (_337)
            _3224 <= _1137;
        else
            _3224 <= _44;
    end
    assign _3364 = _750[5:5];
    assign _3366 = _3364 ? _3224 : _1137;
    assign _3370 = _3348 ? _3369 : _3366;
    assign _3258 = _3245 + _3418;
    assign _3254 = _3245 == _3454;
    assign _3255 = ~ _3254;
    assign _3252 = _750[6:6];
    assign _3256 = _3252 & _3255;
    assign _3259 = _3256 ? _3258 : _3245;
    assign _3249 = _750[6:6];
    assign _3250 = ~ _3249;
    assign _3247 = _382[6:6];
    assign _3246 = f_chg_now[6:6];
    assign _3248 = _3246 & _3247;
    assign _3251 = _3248 & _3250;
    assign _3261 = _3251 ? _3418 : _3259;
    assign _3242 = _346 == _1336;
    assign _3262 = _3242 ? _3261 : _3245;
    assign _45 = _3262;
    always @(posedge _339) begin
        if (_337)
            _3245 <= _1137;
        else
            _3245 <= _45;
    end
    assign _3360 = _750[6:6];
    assign _3362 = _3360 ? _3245 : _1137;
    assign _3279 = _3266 + _3418;
    assign _3275 = _3266 == _3454;
    assign _3276 = ~ _3275;
    assign _3273 = _750[7:7];
    assign _3277 = _3273 & _3276;
    assign _3280 = _3277 ? _3279 : _3266;
    assign _3270 = _750[7:7];
    assign _3271 = ~ _3270;
    assign _3268 = _382[7:7];
    assign _3267 = f_chg_now[7:7];
    assign _3269 = _3267 & _3268;
    assign _3272 = _3269 & _3271;
    assign _3282 = _3272 ? _3418 : _3280;
    assign _3263 = _346 == _1336;
    assign _3283 = _3263 ? _3282 : _3266;
    assign _46 = _3283;
    always @(posedge _339) begin
        if (_337)
            _3266 <= _1137;
        else
            _3266 <= _46;
    end
    assign _3357 = _750[7:7];
    assign _3359 = _3357 ? _3266 : _1137;
    assign _3363 = _3351 ? _3362 : _3359;
    assign _3371 = _3350 ? _3370 : _3363;
    assign _3387 = _3347 ? _3386 : _3371;
    assign _3352 = _780[7:7];
    assign _3351 = _780[6:6];
    assign _3353 = _3351 | _3352;
    assign _3349 = _780[5:5];
    assign _3348 = _780[4:4];
    assign _3350 = _3348 | _3349;
    assign _3354 = _3350 | _3353;
    assign _3345 = _780[3:3];
    assign _3344 = _780[2:2];
    assign _3346 = _3344 | _3345;
    assign _3342 = _780[1:1];
    assign _3341 = _780[0:0];
    assign _3343 = _3341 | _3342;
    assign _3347 = _3343 | _3346;
    assign _3355 = _3347 | _3354;
    assign _3388 = _3355 ? _3387 : _1137;
    assign _3330 = f_watch[0:0];
    assign _3329 = _382[0:0];
    assign _3331 = _3329 & _3330;
    assign _3333 = _3331 ? _602 : _1137;
    assign _3325 = f_watch[1:1];
    assign _3324 = _382[1:1];
    assign _3326 = _3324 & _3325;
    assign _3328 = _3326 ? _581 : _1137;
    assign _3334 = _3328 < _3333;
    assign _3335 = _3334 ? _3333 : _3328;
    assign _3318 = f_watch[2:2];
    assign _3317 = _382[2:2];
    assign _3319 = _3317 & _3318;
    assign _3321 = _3319 ? _558 : _1137;
    assign _3313 = f_watch[3:3];
    assign _3312 = _382[3:3];
    assign _3314 = _3312 & _3313;
    assign _3316 = _3314 ? _537 : _1137;
    assign _3322 = _3316 < _3321;
    assign _3323 = _3322 ? _3321 : _3316;
    assign _3336 = _3323 < _3335;
    assign _3337 = _3336 ? _3335 : _3323;
    assign _3304 = f_watch[4:4];
    assign _3303 = _382[4:4];
    assign _3305 = _3303 & _3304;
    assign _3307 = _3305 ? _512 : _1137;
    assign _3299 = f_watch[5:5];
    assign _3298 = _382[5:5];
    assign _3300 = _3298 & _3299;
    assign _3302 = _3300 ? _491 : _1137;
    assign _3308 = _3302 < _3307;
    assign _3309 = _3308 ? _3307 : _3302;
    assign _3292 = f_watch[6:6];
    assign _3291 = _382[6:6];
    assign _3293 = _3291 & _3292;
    assign _3295 = _3293 ? _468 : _1137;
    assign _3287 = f_watch[7:7];
    assign _3286 = _382[7:7];
    assign _3288 = _3286 & _3287;
    assign _3290 = _3288 ? _447 : _1137;
    assign _3296 = _3290 < _3295;
    assign _3297 = _3296 ? _3295 : _3290;
    assign _3310 = _3297 < _3309;
    assign _3311 = _3310 ? _3309 : _3297;
    assign _3338 = _3311 < _3337;
    assign _3339 = _3338 ? _3337 : _3311;
    assign _3340 = f_unexp_now ? _3339 : _1137;
    assign _3389 = f_amb_now ? _3388 : _3340;
    assign _3284 = ts_reg[2:0];
    assign _3390 = _3284 < _3389;
    assign _3392 = _3390 ? ts_hi_m1 : _3391;
    assign _3394 = { _3392,
                     _3393 };
    assign _3395 = { _3394,
                     _1265,
                     _2806,
                     _369 };
    always @(posedge _339) begin
        if (_337)
            _3398 <= _3453;
        else
            _3398 <= _3395;
    end
    assign _47 = _3398;
    always @(posedge _339) begin
        if (_337)
            _3415 <= _3453;
        else
            if (_3414)
                _3415 <= _47;
    end
    assign _3408 = _3406 + _3418;
    assign _3409 = _3403 ? _3408 : _3406;
    assign _48 = _3409;
    always @(posedge _339) begin
        if (_337)
            _3406 <= _1137;
        else
            _3406 <= _48;
    end
    always @* begin
        case (_3406)
        0:
            _3458 <= _3415;
        1:
            _3458 <= _3421;
        2:
            _3458 <= _3427;
        3:
            _3458 <= _3433;
        4:
            _3458 <= _3439;
        5:
            _3458 <= _3445;
        6:
            _3458 <= _3451;
        default:
            _3458 <= _3457;
        endcase
    end
    assign _49 = _3458;
    assign _7030 = _49[7:0];
    assign _7029 = _1393[2:0];
    always @* begin
        case (_7029)
        0:
            _7036 <= _7030;
        1:
            _7036 <= _7031;
        2:
            _7036 <= _7032;
        3:
            _7036 <= _7033;
        4:
            _7036 <= _7034;
        default:
            _7036 <= _7035;
        endcase
    end
    assign _7038 = _99 ? _1345 : _7036;
    assign _7027 = _52[31:24];
    assign _7026 = _52[23:16];
    assign _7025 = _52[15:8];
    assign _51 = ram_cov_rdata;
    assign _3459 = ~ f_sweeping;
    assign _3460 = _1373 & _3459;
    assign _3462 = _3460 ? _51 : _1312;
    assign _52 = _3462;
    assign _7024 = _52[7:0];
    assign _7023 = _1393[1:0];
    always @* begin
        case (_7023)
        0:
            _7028 <= _7024;
        1:
            _7028 <= _7025;
        2:
            _7028 <= _7026;
        default:
            _7028 <= _7027;
        endcase
    end
    assign _7017 = _53[23:20];
    assign _7018 = { _2455,
                     _7017 };
    assign _7015 = _53[19:12];
    assign _7013 = _53[11:8];
    assign _7014 = { _2455,
                     _7013 };
    assign _3463 = { _1863,
                     _2311 };
    assign _53 = _3463;
    assign _7011 = _53[7:0];
    assign _7010 = _60[39:32];
    assign _7009 = _60[31:24];
    assign _7008 = _60[23:16];
    assign _7007 = _60[15:8];
    assign _3498 = 8'b00000001;
    assign _3499 = _3493 + _3498;
    assign _3495 = _3493 == _1343;
    assign _3496 = ~ _3495;
    assign _3487 = ~ _2248;
    assign _3484 = _2287 == _1137;
    assign _3485 = ~ _3484;
    assign _3481 = _1921 | _675;
    assign _3478 = ~ _2250;
    assign _3479 = _3477 & _3478;
    assign _3480 = _3479 & _1925;
    assign _3482 = _3480 & _3481;
    assign _3486 = _3482 & _3485;
    assign _3488 = _3486 & _3487;
    assign _3474 = _3469 & _3473;
    assign _3489 = _3474 | _3488;
    assign _3490 = _3489 | _92;
    assign _3497 = _3490 & _3496;
    assign _3500 = _3497 ? _3499 : _3493;
    assign _3502 = _3466 ? _1345 : _3500;
    assign _54 = _3502;
    always @(posedge _339) begin
        if (_337)
            _3493 <= _1345;
        else
            _3493 <= _54;
    end
    assign _3541 = _3535 + _3498;
    assign _3537 = _3535 == _1343;
    assign _3538 = ~ _3537;
    assign _3529 = ~ _1781;
    assign _3526 = _1820 == _1137;
    assign _3527 = ~ _3526;
    assign _3523 = _1451 | _689;
    assign _3520 = ~ _1783;
    assign _3521 = _3519 & _3520;
    assign _3522 = _3521 & _1455;
    assign _3524 = _3522 & _3523;
    assign _3528 = _3524 & _3527;
    assign _3530 = _3528 & _3529;
    assign _3473 = _3470 ? _3472 : _660;
    assign _3515 = _3512 & _3473;
    assign _3516 = _3514 | _3515;
    assign _3531 = _3516 | _3530;
    assign _3532 = _3531 | _91;
    assign _3539 = _3532 & _3538;
    assign _3542 = _3539 ? _3541 : _3535;
    assign _3544 = _3466 ? _1345 : _3542;
    assign _55 = _3544;
    always @(posedge _339) begin
        if (_337)
            _3535 <= _1345;
        else
            _3535 <= _55;
    end
    assign _3580 = _3574 + _3498;
    assign _3576 = _3574 == _1343;
    assign _3577 = ~ _3576;
    assign _3570 = _3567 & _660;
    assign _3571 = _3569 | _3570;
    assign _3578 = _3571 & _3577;
    assign _3581 = _3578 ? _3580 : _3574;
    assign _3583 = _3466 ? _1345 : _3581;
    assign _56 = _3583;
    always @(posedge _339) begin
        if (_337)
            _3574 <= _1345;
        else
            _3574 <= _56;
    end
    assign _3593 = _3587 + _3498;
    assign _3589 = _3587 == _1343;
    assign _3590 = ~ _3589;
    assign _3591 = _3584 & _3590;
    assign _3594 = _3591 ? _3593 : _3587;
    assign _3596 = _3466 ? _1345 : _3594;
    assign _57 = _3596;
    always @(posedge _339) begin
        if (_337)
            _3587 <= _1345;
        else
            _3587 <= _57;
    end
    assign _3625 = _3619 + _3498;
    assign _3621 = _3619 == _1343;
    assign _3622 = ~ _3621;
    assign _3623 = _3616 & _3622;
    assign _3626 = _3623 ? _3625 : _3619;
    assign _3610 = _1323[5:5];
    assign _3609 = _3607 == _2455;
    assign _3611 = _3609 ? _3610 : _1129;
    assign _3612 = _3605 ? _3611 : _1129;
    assign _58 = _3612;
    always @(posedge _339) begin
        if (_337)
            _3466 <= _1129;
        else
            _3466 <= _58;
    end
    assign _3628 = _3466 ? _1345 : _3626;
    assign _59 = _3628;
    always @(posedge _339) begin
        if (_337)
            _3619 <= _1345;
        else
            _3619 <= _59;
    end
    assign _3629 = { _3619,
                     _3587,
                     _3574,
                     _3535,
                     _3493 };
    assign _60 = _3629;
    assign _7006 = _60[7:0];
    assign _7005 = _1393[3:0];
    always @* begin
        case (_7005)
        0:
            _7020 <= _7006;
        1:
            _7020 <= _7007;
        2:
            _7020 <= _7008;
        3:
            _7020 <= _7009;
        4:
            _7020 <= _7010;
        5:
            _7020 <= _7011;
        6:
            _7020 <= _7014;
        7:
            _7020 <= _7015;
        8:
            _7020 <= _7018;
        default:
            _7020 <= _1345;
        endcase
    end
    assign _61 = _1435;
    assign _7001 = { gnd,
                     _61 };
    assign _7000 = { _1137,
                     _2837 };
    assign _6997 = _2825[4:0];
    assign _6995 = _2825[5:5];
    assign _6998 = { _6995,
                     _2580,
                     _6997 };
    assign _6994 = 8'b01000000;
    assign _6993 = 8'b00100000;
    assign _6992 = 8'b00100100;
    assign _6991 = 8'b00000010;
    assign _3683 = 1'b1;
    assign _3645 = _2579 & _3644;
    assign _3679 = _3645 & _3678;
    assign _3684 = _3679 ? _3683 : _3682;
    assign _3686 = _3632 ? _1129 : _3684;
    assign _62 = _3686;
    always @(posedge _339) begin
        if (_337)
            _3682 <= _1129;
        else
            _3682 <= _62;
    end
    assign _63 = _3682;
    assign _64 = f_sweeping;
    assign _65 = f_image_valid;
    assign _6990 = { _65,
                     _64,
                     _63,
                     _2902 };
    assign _3695 = _1393[3:0];
    assign _3697 = _3695 == _2445;
    assign _3698 = _3697 ? _1323 : _2649;
    assign _3699 = _3694 ? _3698 : _2649;
    assign _66 = _3699;
    always @(posedge _339) begin
        if (_337)
            _2649 <= _1345;
        else
            _2649 <= _66;
    end
    assign _3700 = _1393[3:0];
    assign _3702 = _3700 == _2450;
    assign _3703 = _3702 ? _1323 : _2652;
    assign _3704 = _3694 ? _3703 : _2652;
    assign _67 = _3704;
    always @(posedge _339) begin
        if (_337)
            _2652 <= _1345;
        else
            _2652 <= _67;
    end
    assign _3705 = _1393[3:0];
    assign _3707 = _3705 == _2455;
    assign _3708 = _3707 ? _1323 : _2655;
    assign _3709 = _3694 ? _3708 : _2655;
    assign _68 = _3709;
    always @(posedge _339) begin
        if (_337)
            _2655 <= _1345;
        else
            _2655 <= _68;
    end
    assign _6988 = _1393[3:0];
    always @* begin
        case (_6988)
        0:
            _7003 <= _2655;
        1:
            _7003 <= _2652;
        2:
            _7003 <= _2649;
        3:
            _7003 <= _6990;
        4:
            _7003 <= _6991;
        5:
            _7003 <= _6992;
        6:
            _7003 <= _6993;
        7:
            _7003 <= _6994;
        8:
            _7003 <= _6651;
        9:
            _7003 <= _6659;
        10:
            _7003 <= _6667;
        11:
            _7003 <= _6675;
        12:
            _7003 <= _6998;
        13:
            _7003 <= _7000;
        14:
            _7003 <= _7001;
        default:
            _7003 <= _1345;
        endcase
    end
    assign _6984 = _71[15:8];
    assign _3743 = _3741 ? _3418 : _3732;
    assign _3731 = f_lane0_out ? _3436 : _3424;
    assign _3732 = _3725 ? _3731 : _3728;
    assign _3744 = _2193 ? _3743 : _3732;
    assign _3746 = _3711 ? _1137 : _3744;
    assign _3748 = _3477 ? _1137 : _3746;
    assign _69 = _3748;
    always @(posedge _339) begin
        if (_337)
            _3728 <= _1137;
        else
            _3728 <= _69;
    end
    assign _3789 = { _675,
                     _678,
                     _681,
                     _684,
                     gnd,
                     _3728 };
    assign _3782 = _3780 ? _3418 : _3771;
    assign _3770 = f_lane1_out ? _3436 : _3424;
    assign _3771 = _3764 ? _3770 : _3767;
    assign _3783 = _1726 ? _3782 : _3771;
    assign _3785 = _3750 ? _1137 : _3783;
    assign _3787 = _3519 ? _1137 : _3785;
    assign _70 = _3787;
    always @(posedge _339) begin
        if (_337)
            _3767 <= _1137;
        else
            _3767 <= _70;
    end
    assign _3788 = { _689,
                     _692,
                     _695,
                     _698,
                     gnd,
                     _3767 };
    assign _3790 = { _3788,
                     _3789 };
    assign _71 = _3790;
    assign _6983 = _71[7:0];
    assign _6982 = _3796[23:16];
    assign _6981 = _3796[15:8];
    assign _3795 = 24'b000000000000000000000000;
    assign _3807 = _74[31:8];
    assign _3803 = _1393[3:0];
    assign _3805 = _3803 == _2415;
    assign _3801 = _1307 == _1137;
    assign _3799 = _1299 & _1304;
    assign _3802 = _3799 & _3801;
    assign _3806 = _3802 & _3805;
    assign _3808 = _3806 ? _3807 : _3796;
    assign _3809 = _3798 ? _3808 : _3796;
    assign _3810 = _3793 ? _3809 : _3796;
    assign _72 = _3810;
    always @(posedge _339) begin
        if (_337)
            _3796 <= _3795;
        else
            _3796 <= _72;
    end
    assign _6980 = _3796[7:0];
    assign _3811 = 32'b00000000000000000000000000000001;
    assign _3812 = ts_reg + _3811;
    assign _73 = _3812;
    always @(posedge _339) begin
        if (_337)
            ts_reg <= _1312;
        else
            ts_reg <= _73;
    end
    assign _74 = ts_reg;
    assign _6979 = _74[7:0];
    assign _75 = _1265;
    assign _6978 = { _2580,
                     _75 };
    assign _3885 = _3881 ? _3873 : _3884;
    assign _3887 = _3632 ? _1137 : _3885;
    assign _76 = _3887;
    always @(posedge _339) begin
        if (_337)
            _3884 <= _1137;
        else
            _3884 <= _76;
    end
    assign _77 = _3884;
    assign _3880 = ~ _3879;
    assign _3870 = _3818 ? _3418 : _3424;
    assign _3867 = _3842 ? _3430 : _3436;
    assign _3871 = _3834 ? _3870 : _3867;
    assign _3863 = _3851 ? _3442 : _3448;
    assign _3864 = _3856 ? _3863 : _3454;
    assign _3872 = _3847 ? _3871 : _3864;
    assign _3855 = _3854 & _3470;
    assign _3848 = _1846 | _1371;
    assign _3849 = _3848 | _3826;
    assign _3850 = _3849 | _1425;
    assign _3851 = f_sweeping & _3850;
    assign _3856 = _3851 | _3855;
    assign _3857 = _3856 | _1441;
    assign _3843 = f_image_valid & _2571;
    assign _3844 = ~ _3843;
    assign _3845 = _2556 & _3844;
    assign _3840 = _3837[1:1];
    assign _3841 = _3840 & _2498;
    assign _3895 = _1393[5:5];
    assign _3897 = _3895 == _1129;
    assign _3899 = _3897 ? _1336 : _2580;
    assign _3892 = _1393[5:5];
    assign _3894 = _3892 == _3683;
    assign _3901 = _3894 ? _1337 : _3899;
    assign _3902 = _3890 ? _3901 : _2580;
    assign _78 = _3902;
    always @(posedge _339) begin
        if (_337)
            _3837 <= _2580;
        else
            _3837 <= _78;
    end
    assign _3838 = _3837[0:0];
    assign _3839 = _3838 & _2472;
    assign _3842 = _3839 | _3841;
    assign _3846 = _3842 | _3845;
    assign _79 = _1261;
    always @(posedge _339) begin
        if (_337)
            _1329 <= _1129;
        else
            _1329 <= _79;
    end
    assign _3831 = _1261 | _1329;
    assign _3830 = _1371 & _1373;
    assign _3832 = _3830 & _3831;
    assign _3828 = ~ _1373;
    assign _3825 = _1307 == _3424;
    assign _3820 = _1291 == _1137;
    assign _3821 = _3793 & _3820;
    assign _3822 = _3821 & _1299;
    assign _3823 = _3822 & _1304;
    assign _3826 = _3823 & _3825;
    assign _1395 = 2'b11;
    assign _1394 = _1393[1:0];
    assign _1396 = _1394 == _1395;
    assign _3905 = _1396 ? _3683 : _1129;
    assign _1309 = _1307 == _3424;
    assign _1310 = _1306 & _1309;
    assign _3906 = _1310 ? _3905 : _1129;
    assign _80 = _3906;
    always @(posedge _339) begin
        if (_337)
            _1371 <= _1129;
        else
            _1371 <= _80;
    end
    assign _3827 = _1371 | _3826;
    assign _3829 = _3827 & _3828;
    assign _3833 = _3829 | _3832;
    assign _3817 = ~ _1373;
    assign _3816 = _1846 | _3815;
    assign _3818 = _3816 & _3817;
    assign _3834 = _3818 | _3833;
    assign _3847 = _3834 | _3846;
    assign _3858 = _3847 | _3857;
    assign _3873 = _3858 ? _3872 : _1137;
    assign _3875 = _3873 == _1137;
    assign _3876 = ~ _3875;
    assign _3881 = _3876 & _3880;
    assign _3913 = _3881 ? _3683 : _3879;
    assign _3909 = _1323[3:3];
    assign _3908 = _3607 == _2455;
    assign _3910 = _3908 ? _3909 : _1129;
    assign _3911 = _3605 ? _3910 : _1129;
    assign _81 = _3911;
    always @(posedge _339) begin
        if (_337)
            _3632 <= _1129;
        else
            _3632 <= _81;
    end
    assign _3915 = _3632 ? _1129 : _3913;
    assign _82 = _3915;
    always @(posedge _339) begin
        if (_337)
            _3879 <= _1129;
        else
            _3879 <= _82;
    end
    assign _83 = _3879;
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
    assign _3614 = _1266 == _1269;
    assign _3615 = ~ _3614;
    assign _3916 = ~ _1261;
    assign _3917 = _1258 & _3916;
    assign _86 = _3917;
    always @(posedge _339) begin
        if (_337)
            _1261 <= _1129;
        else
            _1261 <= _86;
    end
    assign _1257 = _1256[2:2];
    assign _1258 = _1253 & _1257;
    assign _3613 = _1258 & _1261;
    assign _3616 = _3613 & _3615;
    assign _3919 = _3616 ? _3683 : _2815;
    assign _3921 = _2572 ? _1129 : _3919;
    assign _87 = _3921;
    always @(posedge _339) begin
        if (_337)
            _2815 <= _1129;
        else
            _2815 <= _87;
    end
    assign _88 = _2815;
    assign _3584 = _105 & _3094;
    assign _3926 = _3584 ? _3683 : _3924;
    assign _3928 = _2572 ? _1129 : _3926;
    assign _89 = _3928;
    always @(posedge _339) begin
        if (_337)
            _3924 <= _1129;
        else
            _3924 <= _89;
    end
    assign _90 = _3924;
    assign _3929 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3929;
    assign _91 = f_pkt_drop1;
    assign _3931 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3931;
    assign _92 = f_pkt_drop0;
    assign _3938 = _92 | _91;
    assign _3936 = _280 & _3472;
    assign _3568 = ~ _3567;
    assign _3561 = _3547 & f_eng_push;
    assign _3569 = _3561 & _3568;
    assign _3513 = ~ _3512;
    assign _3509 = _3505 & _3508;
    assign _3514 = _3509 & _3513;
    assign _3933 = _3514 | _3569;
    assign _93 = _3933;
    assign _3934 = f_rx_push & _660;
    assign _3935 = _3934 | _93;
    assign _3937 = _3935 | _3936;
    assign _3939 = _3937 | _3938;
    assign _3941 = _3939 ? _3683 : _2812;
    assign _3943 = _2572 ? _1129 : _3941;
    assign _94 = _3943;
    always @(posedge _339) begin
        if (_337)
            _2812 <= _1129;
        else
            _2812 <= _94;
    end
    assign _95 = _2812;
    assign _6976 = { _95,
                     _90,
                     _88,
                     _84,
                     _83,
                     _77 };
    assign _3945 = _3607 == _2435;
    assign _3946 = _3945 ? _1323 : _2646;
    assign _3947 = _3605 ? _3946 : _2646;
    assign _96 = _3947;
    always @(posedge _339) begin
        if (_337)
            _2646 <= _1345;
        else
            _2646 <= _96;
    end
    assign _6975 = { _2580,
                     _2568 };
    assign _6973 = { _2580,
                     _2563 };
    assign _6971 = { _2580,
                     _1256 };
    assign _97 = f_in_fetch;
    assign _98 = _3472;
    assign _99 = _2844;
    assign _6968 = ~ _99;
    assign _100 = _2891;
    assign _6967 = ~ _100;
    assign _2776 = _757[60:60];
    assign _2777 = f_in_eval & _2776;
    assign _101 = _2777;
    assign _3956 = _757[61:61];
    assign _3957 = _2578 & _3956;
    assign _3959 = _3957 ? _3683 : _2850;
    assign _3950 = _1323[2:2];
    assign _3949 = _3607 == _2455;
    assign _3951 = _3949 ? _3950 : _1129;
    assign _3952 = _3605 ? _3951 : _1129;
    assign _102 = _3952;
    always @(posedge _339) begin
        if (_337)
            _3955 <= _1129;
        else
            _3955 <= _102;
    end
    assign _3961 = _3955 ? _1129 : _3959;
    assign _3963 = _2572 ? _1129 : _3961;
    assign _103 = _3963;
    always @(posedge _339) begin
        if (_337)
            _2850 <= _1129;
        else
            _2850 <= _103;
    end
    assign _3983 = _106 + _2450;
    assign _3981 = _106 - _2450;
    assign _3984 = _3096 ? _3983 : _3981;
    assign _3402 = ~ _2844;
    assign _3969 = _1393[2:0];
    assign _3971 = _3969 == _3442;
    assign _3967 = _1307 == _3430;
    assign _3968 = _3965 & _3967;
    assign _3972 = _3968 & _3971;
    assign _3975 = _3972 ? _3683 : _1129;
    assign _104 = _3975;
    always @(posedge _339) begin
        if (_337)
            _3401 <= _1129;
        else
            _3401 <= _104;
    end
    assign _3403 = _3401 & _3402;
    assign _3094 = _106 == _2415;
    assign _3095 = ~ _3094;
    always @(posedge _339) begin
        if (_337)
            _3978 <= _1129;
        else
            _3978 <= f_viol_now;
    end
    assign _105 = _3978;
    assign _3096 = _105 & _3095;
    assign _3979 = _3096 ^ _3403;
    assign _3985 = _3979 ? _3984 : _106;
    always @(posedge _339) begin
        if (_337)
            _3988 <= _2455;
        else
            _3988 <= _3985;
    end
    assign _106 = _3988;
    assign _2844 = _106 == _2455;
    assign _2845 = ~ _2844;
    assign _3992 = _1323[4:0];
    assign _3989 = _1393[3:0];
    assign _3991 = _3989 == _2390;
    assign _3993 = _3991 ? _3992 : _2837;
    assign _3994 = _3694 ? _3993 : _2837;
    assign _107 = _3994;
    always @(posedge _339) begin
        if (_337)
            _2837 <= _2902;
        else
            _2837 <= _107;
    end
    assign _2838 = { gnd,
                     _2837 };
    assign _2839 = _2838 < _281;
    assign _2840 = ~ _2839;
    assign _2834 = _2825[5:5];
    assign _2841 = _2834 & _2840;
    assign _2824 = 6'b000000;
    assign _3999 = _1323[4:0];
    assign _3998 = _1323[7:7];
    assign _4000 = { _3998,
                     _3999 };
    assign _3995 = _1393[3:0];
    assign _3997 = _3995 == _2395;
    assign _4001 = _3997 ? _4000 : _2825;
    assign _4002 = _3694 ? _4001 : _2825;
    assign _108 = _4002;
    always @(posedge _339) begin
        if (_337)
            _2825 <= _2824;
        else
            _2825 <= _108;
    end
    assign _2826 = _2825[4:0];
    assign _2828 = _2826 == _2902;
    assign _2830 = _2828 ? _2908 : _2826;
    assign _2831 = { gnd,
                     _2830 };
    assign _2832 = _139 < _2831;
    assign _2833 = ~ _2832;
    assign _2842 = _2833 | _2841;
    assign _2846 = _2842 | _2845;
    assign _2847 = _2846 | _2781;
    assign _2851 = _2847 | _2850;
    assign _109 = _2851;
    assign _4008 = f_policy == _1395;
    assign _4010 = _4008 ? _3683 : _2781;
    assign _4006 = f_policy == _2580;
    assign _4012 = _4006 ? _3683 : _4010;
    assign _4013 = f_viol_now ? _4012 : _2781;
    assign _4014 = _1253 ? _2781 : _4013;
    assign _4004 = _346 == _1337;
    assign _4015 = _4004 ? _4014 : _2781;
    assign _4017 = _2572 ? _1129 : _4015;
    assign _110 = _4017;
    always @(posedge _339) begin
        if (_337)
            _2781 <= _1129;
        else
            _2781 <= _110;
    end
    assign _111 = _2781;
    assign _6900 = _2578 ? _1337 : _346;
    assign _6896 = _4033 ? _1336 : _346;
    assign _6887 = f_policy == _1395;
    assign _6889 = _6887 ? _2580 : _346;
    assign _6886 = f_policy == _1337;
    assign _6891 = _6886 ? _1336 : _6889;
    assign _6885 = f_policy == _2580;
    assign _6893 = _6885 ? _2580 : _6891;
    assign _6894 = f_viol_now ? _6893 : _346;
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
    assign _1234 = _1232 == _2455;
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
    assign _734 = _732 == _2455;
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
    assign _6625 = f_beat + _3418;
    assign _4034 = _4033 ? _4031 : _1265;
    assign _4021 = _2572 ? _2568 : _4020;
    assign _112 = _4021;
    always @(posedge _339) begin
        if (_337)
            _4020 <= _2824;
        else
            _4020 <= _112;
    end
    assign _4024 = f_policy == _1337;
    assign _4025 = _4024 ? _4020 : _1265;
    assign _4026 = f_viol_now ? _4025 : _1265;
    assign _4035 = _1253 ? _4034 : _4026;
    assign _4022 = _346 == _1337;
    assign _4036 = _4022 ? _4035 : _1265;
    assign _4037 = _2572 ? _2563 : _4036;
    assign _113 = _4037;
    always @(posedge _339) begin
        if (_337)
            _1265 <= _2824;
        else
            _1265 <= _113;
    end
    assign _4030 = _774[110:105];
    assign _4029 = _768[110:105];
    assign _4028 = _762[110:105];
    assign _4027 = _362[110:105];
    always @* begin
        case (f_winner)
        0:
            _4031 <= _4027;
        1:
            _4031 <= _4028;
        2:
            _4031 <= _4029;
        default:
            _4031 <= _4030;
        endcase
    end
    assign _4032 = _4031 == _1265;
    assign _4033 = ~ _4032;
    assign _6621 = _4033 ? _1137 : f_beat;
    assign _6616 = f_policy == _1337;
    assign _6618 = _6616 ? _1137 : f_beat;
    assign _2799 = f_changed_all & f_watch;
    assign _2801 = _2799 == _1345;
    assign _2802 = ~ _2801;
    assign _2797 = ~ _1253;
    assign _2798 = f_in_eval & _2797;
    assign f_unexp_now = _2798 & _2802;
    assign _4041 = ~ f_amb_now;
    assign _4042 = _2796 & _4041;
    assign _4044 = _4042 ? _3683 : _4040;
    assign _4045 = _1253 ? _4040 : _4044;
    assign _4040 = _2579 ? _1129 : _2794;
    assign _4038 = _346 == _1337;
    assign _4046 = _4038 ? _4045 : _4040;
    assign _114 = _4046;
    always @(posedge _339) begin
        if (_337)
            _2794 <= _1129;
        else
            _2794 <= _114;
    end
    assign _2795 = ~ _2794;
    assign _6607 = 16'b0000000000000001;
    assign _6608 = _397 + _6607;
    assign _6604 = _397 == _1126;
    assign _6605 = ~ _6604;
    assign _6606 = _6565 & _6605;
    assign _6609 = _6606 ? _6608 : _397;
    assign _6549 = _757[26:24];
    assign _6547 = _774[93:91];
    assign _6546 = _768[93:91];
    assign _6545 = _762[93:91];
    assign _6544 = _362[93:91];
    assign _1062 = f_chgmask2 & f_multi_eff;
    assign _1064 = _1062 == _1345;
    assign _1055 = _1012 == _1126;
    assign _1051 = _1012 == _1236;
    assign _1052 = _1051 & _1032;
    assign _1049 = _948 == _1008;
    assign _1053 = _1049 | _1052;
    assign _1056 = _947 ? _1055 : _1053;
    assign _1046 = _663[3:0];
    assign _1048 = _1046 == _2455;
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
    assign _4051 = _382 & f_chg_now;
    assign _4052 = _750 | _4051;
    assign _4048 = _346 == _1337;
    assign _4050 = _4048 ? _1345 : _750;
    assign _4047 = _346 == _1336;
    assign _4053 = _4047 ? _4052 : _4050;
    assign _4055 = _2572 ? _1345 : _4053;
    assign _115 = _4055;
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
    assign _910 = _908 == _2455;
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
    assign _4056 = _1256[1:0];
    assign _4057 = _2572 ? _4056 : _705;
    assign _116 = _4057;
    always @(posedge _339) begin
        if (_337)
            _705 <= _2580;
        else
            _705 <= _116;
    end
    assign _707 = _705 == _1337;
    assign _884 = ~ _707;
    assign _921 = _884 | _920;
    assign _881 = _762[62:62];
    assign _4061 = _3780 ? _3683 : _4059;
    assign _4059 = _3764 ? _3683 : _698;
    assign _4062 = _1726 ? _4061 : _4059;
    assign _4064 = _3750 ? _1129 : _4062;
    assign _4066 = _3519 ? _1129 : _4064;
    assign _117 = _4066;
    always @(posedge _339) begin
        if (_337)
            _698 <= _1129;
        else
            _698 <= _117;
    end
    assign _4081 = _4073 ^ _4080;
    assign _4089 = _4081 & _4088;
    assign _4091 = _4089 == _1236;
    assign _4068 = ~ _4067;
    assign _4092 = _4068 & _4091;
    assign _4094 = _4092 ? _3683 : _695;
    assign _4095 = _1740 ? _4094 : _695;
    assign _4096 = _3780 ? _695 : _4095;
    assign _4097 = _1726 ? _4096 : _695;
    assign _4099 = _3750 ? _1129 : _4097;
    assign _4101 = _3519 ? _1129 : _4099;
    assign _118 = _4101;
    always @(posedge _339) begin
        if (_337)
            _695 <= _1129;
        else
            _695 <= _118;
    end
    assign _4109 = _275[1:1];
    assign _4110 = ~ _4109;
    assign _4105 = _1393[4:0];
    assign _4107 = _4105 == _3010;
    assign _4102 = _1393[5:5];
    assign _4104 = _4102 == _3683;
    assign _4108 = _4104 & _4107;
    assign _4111 = _4108 & _4110;
    assign _4112 = _4111 ? _1323 : _4087;
    assign _4113 = _3890 ? _4112 : _4087;
    assign _119 = _4113;
    always @(posedge _339) begin
        if (_337)
            _4087 <= _1345;
        else
            _4087 <= _119;
    end
    assign _4121 = _275[1:1];
    assign _4122 = ~ _4121;
    assign _4117 = _1393[4:0];
    assign _4119 = _4117 == _3016;
    assign _4114 = _1393[5:5];
    assign _4116 = _4114 == _3683;
    assign _4120 = _4116 & _4119;
    assign _4123 = _4120 & _4122;
    assign _4124 = _4123 ? _1323 : _4084;
    assign _4125 = _3890 ? _4124 : _4084;
    assign _120 = _4125;
    always @(posedge _339) begin
        if (_337)
            _4084 <= _1345;
        else
            _4084 <= _120;
    end
    assign _4088 = { _4084,
                     _4087 };
    assign _4133 = _275[1:1];
    assign _4134 = ~ _4133;
    assign _4129 = _1393[4:0];
    assign _4131 = _4129 == _2998;
    assign _4126 = _1393[5:5];
    assign _4128 = _4126 == _3683;
    assign _4132 = _4128 & _4131;
    assign _4135 = _4132 & _4134;
    assign _4136 = _4135 ? _1323 : _4079;
    assign _4137 = _3890 ? _4136 : _4079;
    assign _121 = _4137;
    always @(posedge _339) begin
        if (_337)
            _4079 <= _1345;
        else
            _4079 <= _121;
    end
    assign _4145 = _275[1:1];
    assign _4146 = ~ _4145;
    assign _4141 = _1393[4:0];
    assign _4143 = _4141 == _3004;
    assign _4138 = _1393[5:5];
    assign _4140 = _4138 == _3683;
    assign _4144 = _4140 & _4143;
    assign _4147 = _4144 & _4146;
    assign _4148 = _4147 ? _1323 : _4076;
    assign _4149 = _3890 ? _4148 : _4076;
    assign _122 = _4149;
    always @(posedge _339) begin
        if (_337)
            _4076 <= _1345;
        else
            _4076 <= _122;
    end
    assign _4080 = { _4076,
                     _4079 };
    assign _4188 = g_crc_0[31:16];
    assign _4189 = _4188 ^ _4080;
    assign _4190 = _4189 & _4088;
    assign _4192 = _4190 == _1236;
    assign _4163 = _1913 == _4162;
    assign _4164 = ~ _4163;
    assign _4166 = _4156 ? _4165 : g_crc_bad;
    assign _4167 = _1740 ? _4166 : g_crc_bad;
    assign _4168 = _3780 ? g_crc_bad : _4167;
    assign _4169 = _1726 ? _4168 : g_crc_bad;
    assign _4171 = _3750 ? _1129 : _4169;
    assign _123 = _4171;
    always @(posedge _339) begin
        if (_337)
            g_crc_bad <= _1129;
        else
            g_crc_bad <= _123;
    end
    assign _4165 = g_crc_bad | _4164;
    assign _4182 = ~ _4165;
    assign _4180 = 6'b000001;
    assign _4181 = g_left_0 == _4180;
    assign _4183 = _4181 ? _4182 : _692;
    assign _4184 = _4156 ? _4183 : _692;
    assign _4185 = _1740 ? _4184 : _692;
    assign _4186 = _3780 ? _692 : _4185;
    assign _4187 = _1726 ? _4186 : _692;
    assign _4175 = ~ _3519;
    assign _4173 = ~ _3750;
    assign _4172 = _1781 & _4067;
    assign _4174 = _4172 & _4173;
    assign _4176 = _4174 & _4175;
    assign _124 = _4176;
    always @(posedge _339) begin
        if (_337)
            g_resid_chk <= _1129;
        else
            g_resid_chk <= _124;
    end
    assign _4193 = g_resid_chk ? _4192 : _4187;
    assign _4195 = _3750 ? _1129 : _4193;
    assign _4197 = _3519 ? _1129 : _4195;
    assign _125 = _4197;
    always @(posedge _339) begin
        if (_337)
            _692 <= _1129;
        else
            _692 <= _125;
    end
    assign _4201 = _3741 ? _3683 : _4199;
    assign _4199 = _3725 ? _3683 : _684;
    assign _4202 = _2193 ? _4201 : _4199;
    assign _4204 = _3711 ? _1129 : _4202;
    assign _4206 = _3477 ? _1129 : _4204;
    assign _126 = _4206;
    always @(posedge _339) begin
        if (_337)
            _684 <= _1129;
        else
            _684 <= _126;
    end
    assign _4221 = _4213 ^ _4220;
    assign _4229 = _4221 & _4228;
    assign _4231 = _4229 == _1236;
    assign _4208 = ~ _4207;
    assign _4232 = _4208 & _4231;
    assign _4234 = _4232 ? _3683 : _681;
    assign _4235 = _2207 ? _4234 : _681;
    assign _4236 = _3741 ? _681 : _4235;
    assign _4237 = _2193 ? _4236 : _681;
    assign _4239 = _3711 ? _1129 : _4237;
    assign _4241 = _3477 ? _1129 : _4239;
    assign _127 = _4241;
    always @(posedge _339) begin
        if (_337)
            _681 <= _1129;
        else
            _681 <= _127;
    end
    assign _4249 = _275[0:0];
    assign _4250 = ~ _4249;
    assign _4245 = _1393[4:0];
    assign _4247 = _4245 == _3010;
    assign _4242 = _1393[5:5];
    assign _4244 = _4242 == _1129;
    assign _4248 = _4244 & _4247;
    assign _4251 = _4248 & _4250;
    assign _4252 = _4251 ? _1323 : _4227;
    assign _4253 = _3890 ? _4252 : _4227;
    assign _128 = _4253;
    always @(posedge _339) begin
        if (_337)
            _4227 <= _1345;
        else
            _4227 <= _128;
    end
    assign _4261 = _275[0:0];
    assign _4262 = ~ _4261;
    assign _4257 = _1393[4:0];
    assign _4259 = _4257 == _3016;
    assign _4254 = _1393[5:5];
    assign _4256 = _4254 == _1129;
    assign _4260 = _4256 & _4259;
    assign _4263 = _4260 & _4262;
    assign _4264 = _4263 ? _1323 : _4224;
    assign _4265 = _3890 ? _4264 : _4224;
    assign _129 = _4265;
    always @(posedge _339) begin
        if (_337)
            _4224 <= _1345;
        else
            _4224 <= _129;
    end
    assign _4228 = { _4224,
                     _4227 };
    assign _4273 = _275[0:0];
    assign _4274 = ~ _4273;
    assign _4269 = _1393[4:0];
    assign _4271 = _4269 == _2998;
    assign _4266 = _1393[5:5];
    assign _4268 = _4266 == _1129;
    assign _4272 = _4268 & _4271;
    assign _4275 = _4272 & _4274;
    assign _4276 = _4275 ? _1323 : _4219;
    assign _4277 = _3890 ? _4276 : _4219;
    assign _130 = _4277;
    always @(posedge _339) begin
        if (_337)
            _4219 <= _1345;
        else
            _4219 <= _130;
    end
    assign _4285 = _275[0:0];
    assign _4286 = ~ _4285;
    assign _4281 = _1393[4:0];
    assign _4283 = _4281 == _3004;
    assign _4278 = _1393[5:5];
    assign _4280 = _4278 == _1129;
    assign _4284 = _4280 & _4283;
    assign _4287 = _4284 & _4286;
    assign _4288 = _4287 ? _1323 : _4216;
    assign _4289 = _3890 ? _4288 : _4216;
    assign _131 = _4289;
    always @(posedge _339) begin
        if (_337)
            _4216 <= _1345;
        else
            _4216 <= _131;
    end
    assign _4220 = { _4216,
                     _4219 };
    assign _4328 = g_crc[31:16];
    assign _4329 = _4328 ^ _4220;
    assign _4330 = _4329 & _4228;
    assign _4332 = _4330 == _1236;
    assign _4303 = _2361 == _4302;
    assign _4304 = ~ _4303;
    assign _4306 = _4296 ? _4305 : g_crc_bad_0;
    assign _4307 = _2207 ? _4306 : g_crc_bad_0;
    assign _4308 = _3741 ? g_crc_bad_0 : _4307;
    assign _4309 = _2193 ? _4308 : g_crc_bad_0;
    assign _4311 = _3711 ? _1129 : _4309;
    assign _132 = _4311;
    always @(posedge _339) begin
        if (_337)
            g_crc_bad_0 <= _1129;
        else
            g_crc_bad_0 <= _132;
    end
    assign _4305 = g_crc_bad_0 | _4304;
    assign _4322 = ~ _4305;
    assign _4321 = g_left == _4180;
    assign _4323 = _4321 ? _4322 : _678;
    assign _4324 = _4296 ? _4323 : _678;
    assign _4325 = _2207 ? _4324 : _678;
    assign _4326 = _3741 ? _678 : _4325;
    assign _4327 = _2193 ? _4326 : _678;
    assign _4315 = ~ _3477;
    assign _4313 = ~ _3711;
    assign _4312 = _2248 & _4207;
    assign _4314 = _4312 & _4313;
    assign _4316 = _4314 & _4315;
    assign _133 = _4316;
    always @(posedge _339) begin
        if (_337)
            g_resid_chk_0 <= _1129;
        else
            g_resid_chk_0 <= _133;
    end
    assign _4333 = g_resid_chk_0 ? _4332 : _4327;
    assign _4335 = _3711 ? _1129 : _4333;
    assign _4337 = _3477 ? _1129 : _4335;
    assign _134 = _4337;
    always @(posedge _339) begin
        if (_337)
            _678 <= _1129;
        else
            _678 <= _134;
    end
    assign _4339 = _3607 == _2430;
    assign _4340 = _4339 ? _1323 : _668;
    assign _4341 = _3605 ? _4340 : _668;
    assign _135 = _4341;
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
    assign _4346 = _663[10:10];
    assign _4345 = _663[12:12];
    assign _4347 = _4345 ^ _4346;
    assign _4344 = _663[13:13];
    assign _4348 = _4344 ^ _4347;
    assign _4343 = _663[15:15];
    assign _4349 = _4343 ^ _4348;
    assign _4342 = _663[14:0];
    assign _4350 = { _4342,
                     _4349 };
    assign _136 = _4350;
    always @(posedge _339) begin
        if (_337)
            _663 <= _662;
        else
            _663 <= _136;
    end
    assign _664 = _663[0:0];
    assign _659 = 6'b100000;
    assign _4369 = _139 + _4180;
    assign _4367 = _139 - _4180;
    assign _4370 = _2880 ? _4369 : _4367;
    assign _2891 = _139 == _2824;
    assign _2892 = ~ _2891;
    assign _4352 = _1307 == _3442;
    assign _3964 = _1294 & _1299;
    assign _3965 = _3964 & _1304;
    assign _4353 = _3965 & _4352;
    assign _4356 = _4353 ? _3683 : _1129;
    assign _137 = _4356;
    always @(posedge _339) begin
        if (_337)
            _2889 <= _1129;
        else
            _2889 <= _137;
    end
    assign _2893 = _2889 & _2892;
    assign _2879 = ~ _660;
    assign _4363 = ~ _4362;
    assign _4359 = _3547 | f_eng_push;
    assign _4357 = _3505 | _3508;
    assign _4358 = _3469 | _4357;
    assign _4360 = _4358 | _4359;
    assign _4364 = _4360 & _4363;
    assign f_rx_push = _4364;
    assign _2880 = f_rx_push & _2879;
    assign _4365 = _2880 ^ _2893;
    assign _4371 = _4365 ? _4370 : _139;
    always @(posedge _339) begin
        if (_337)
            _4374 <= _2824;
        else
            _4374 <= _4371;
    end
    assign _139 = _4374;
    assign _660 = _139 == _659;
    assign _656 = _655[0:0];
    assign _6360 = _651[7:1];
    assign _6361 = { vdd,
                     _6360 };
    assign _6358 = _6350[7:7];
    assign _6357 = _6350[6:6];
    assign _6356 = _6350[5:5];
    assign _6355 = _6350[4:4];
    assign _6354 = _6350[3:3];
    assign _6353 = _6350[2:2];
    assign _6352 = _6350[1:1];
    assign _6351 = _6350[0:0];
    assign _6359 = { _6351,
                     _6352,
                     _6353,
                     _6354,
                     _6355,
                     _6356,
                     _6357,
                     _6358 };
    assign _6343 = _281 + _4180;
    assign _6341 = _281 - _4180;
    assign _6344 = _4399 ? _6343 : _6341;
    assign _3472 = _281 == _659;
    assign _4398 = ~ _3472;
    assign _4395 = ~ _3470;
    assign _4380 = _4377 ? _3683 : _1129;
    assign _140 = _4380;
    always @(posedge _339) begin
        if (_337)
            _3854 <= _1129;
        else
            _3854 <= _140;
    end
    assign _4396 = _3854 & _4395;
    assign _3467 = _2255 & _1925;
    assign _3468 = ~ _3467;
    assign _2292 = ~ _2248;
    assign _2286 = g_bitpos + _3418;
    assign _2281 = ~ _2206;
    assign g_tx_bit = _2271 & _2279;
    assign _2282 = g_tx_bit & _2281;
    assign _2283 = _2282 & g_data_left;
    assign _2284 = _2242 | _2283;
    assign _2287 = _2284 ? _2286 : g_bitpos;
    assign _2289 = _2287 == _1137;
    assign _2290 = ~ _2289;
    assign _2251 = _2250 & _1925;
    assign _2291 = _2251 & _2290;
    assign _2293 = _2291 & _2292;
    always @(posedge _339) begin
        if (_337)
            _2296 <= _1129;
        else
            _2296 <= _2293;
    end
    assign _2247 = g_bitpos == _3454;
    assign _2234 = g_cnt[5:0];
    assign _2239 = _2234 < _2238;
    assign _2240 = ~ _2239;
    assign _2230 = g_cnt[15:6];
    assign _2232 = _2230 == _1141;
    assign _2233 = ~ _2232;
    assign _2241 = _2233 | _2240;
    assign _6325 = ~ _1927;
    assign _6326 = _1925 & _6325;
    assign _6327 = _6326 | _2257;
    assign _6330 = _6327 ? _1336 : _1337;
    assign _6318 = ~ _2279;
    assign _6319 = _2271 & _6318;
    assign _6320 = _675 | _6319;
    assign _6321 = _6320 | _6310;
    assign _6323 = _6321 ? _1337 : _6317;
    assign _6304 = g_run + _3418;
    assign _6301 = g_run + _3418;
    assign _6297 = vdd == g_last;
    assign _6295 = g_run == _1137;
    assign _6296 = ~ _6295;
    assign _6298 = _6296 & _6297;
    assign _6302 = _6298 ? _6301 : _3418;
    assign _6293 = _2197 == _1337;
    assign _6305 = _6293 ? _6304 : _6302;
    assign _6306 = _6305 == _2204;
    assign _6287 = g_run + _3418;
    assign _6283 = gnd == g_last;
    assign _6281 = g_run == _1137;
    assign _6282 = ~ _6281;
    assign _6284 = _6282 & _6283;
    assign _6288 = _6284 ? _6287 : _3418;
    assign _6279 = _2197 == _1337;
    assign _6290 = _6279 ? _1137 : _6288;
    assign _6291 = _6290 == _2204;
    assign _6307 = _2361 ? _6306 : _6291;
    assign _6308 = _2200 & _6307;
    assign _6309 = ~ _6308;
    assign _6275 = g_left == _4180;
    assign _6273 = g_left == _2824;
    assign _6276 = _4296 ? _6275 : _6273;
    assign _6268 = g_cnt + _6607;
    assign _6269 = _6268 == _2227;
    assign _6266 = g_cnt == _2227;
    assign _6270 = _2229 ? _6269 : _6266;
    assign _6264 = ~ _3741;
    assign _6265 = _2193 & _6264;
    assign _6271 = _6265 & _6270;
    assign _6277 = _6271 & _6276;
    assign _6310 = _6277 & _6309;
    assign _6312 = _6310 ? _1395 : _6263;
    assign _6314 = _3741 ? _2580 : _6312;
    assign _6260 = _2279 ? _6258 : _1395;
    assign _6254 = _1952 & _1950;
    assign _6256 = _6254 ? _1337 : g_mode_0;
    assign _6258 = _2259 ? _1337 : _6256;
    assign _6261 = _2271 ? _6260 : _6258;
    assign _4619 = _2279 ? _4618 : _4383;
    assign _4620 = _2271 ? _4619 : _4383;
    assign _141 = _4620;
    always @(posedge _339) begin
        if (_337)
            _4383 <= _1129;
        else
            _4383 <= _141;
    end
    assign _4632 = ~ _4618;
    assign _4630 = ~ f_lane0_out;
    assign _4631 = _4618 ? f_lane0_out : _4630;
    always @* begin
        case (_1953)
        0:
            _4633 <= _4618;
        1:
            _4633 <= _4631;
        2:
            _4633 <= _4632;
        default:
            _4633 <= _4618;
        endcase
    end
    assign _4634 = _2279 ? _4633 : _3683;
    assign _4635 = _2271 ? _4634 : f_lane0_out;
    assign _4627 = ~ _2270;
    assign _4624 = _1953 == _1337;
    assign _4621 = ~ _1925;
    assign _4622 = _1921 & _4621;
    assign _4625 = _4622 & _4624;
    assign _4626 = _4625 & _2192;
    assign _4628 = _4626 & _4627;
    assign _4636 = _4628 ? _4383 : _4635;
    assign _4638 = _3725 ? _3683 : _4636;
    assign _4640 = _2250 ? _3683 : _4638;
    assign _4642 = _3711 ? _3683 : _4640;
    assign _4644 = _3477 ? _3683 : _4642;
    assign _142 = _4644;
    always @(posedge _339) begin
        if (_337)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _142;
    end
    assign _3723 = _1943 == f_lane0_out;
    assign _3724 = ~ _3723;
    assign _2168 = _2145 == _1236;
    assign _2156 = _1991[15:2];
    assign _2157 = { _2580,
                     _2156 };
    assign _2153 = _1991[15:1];
    assign _2154 = { _1129,
                     _2153 };
    assign _2158 = _2154 + _2157;
    assign _2150 = _1991[15:1];
    assign _2151 = { _1129,
                     _2150 };
    assign _2148 = _1925 & _1955;
    assign _2159 = _2148 ? _2158 : _2151;
    assign _2161 = _2159 + _6607;
    always @(posedge _339) begin
        if (_337)
            _2164 <= _1236;
        else
            _2164 <= _2161;
    end
    assign _2165 = g_ph == _2164;
    assign _2139 = _1991[15:2];
    assign _2140 = { _2580,
                     _2139 };
    assign _2136 = _1991[15:1];
    assign _2137 = { _1129,
                     _2136 };
    assign _2141 = _2137 + _2140;
    assign _2133 = _1991[15:1];
    assign _2134 = { _1129,
                     _2133 };
    assign _2131 = _1925 & _1955;
    assign _2142 = _2131 ? _2141 : _2134;
    always @(posedge _339) begin
        if (_337)
            _2145 <= _1236;
        else
            _2145 <= _2142;
    end
    assign _2146 = g_ph == _2145;
    assign _2130 = ~ _2129;
    assign _2147 = _2130 & _2146;
    assign _2166 = _2123 ? _2165 : _2147;
    assign _2169 = _1958 ? _2168 : _2166;
    assign _2192 = _1927 ? _2191 : _2169;
    assign _3719 = _1953 == _1337;
    assign _3720 = ~ _3719;
    assign _3716 = ~ _1927;
    assign _3714 = _1924[6:6];
    assign _6228 = ~ _1457;
    assign _6229 = _1455 & _6228;
    assign _6230 = _6229 | _1790;
    assign _6233 = _6230 ? _1336 : _1337;
    assign _6221 = ~ _1812;
    assign _6222 = _1804 & _6221;
    assign _6223 = _689 | _6222;
    assign _6224 = _6223 | _6213;
    assign _6226 = _6224 ? _1337 : _6220;
    assign _6207 = g_run_0 + _3418;
    assign _6204 = g_run_0 + _3418;
    assign _6200 = vdd == g_last_0;
    assign _6198 = g_run_0 == _1137;
    assign _6199 = ~ _6198;
    assign _6201 = _6199 & _6200;
    assign _6205 = _6201 ? _6204 : _3418;
    assign _6196 = _1730 == _1337;
    assign _6208 = _6196 ? _6207 : _6205;
    assign _6209 = _6208 == _1737;
    assign _6190 = g_run_0 + _3418;
    assign _6186 = gnd == g_last_0;
    assign _6184 = g_run_0 == _1137;
    assign _6185 = ~ _6184;
    assign _6187 = _6185 & _6186;
    assign _6191 = _6187 ? _6190 : _3418;
    assign _6182 = _1730 == _1337;
    assign _6193 = _6182 ? _1137 : _6191;
    assign _6194 = _6193 == _1737;
    assign _6210 = _1913 ? _6209 : _6194;
    assign _6211 = _1733 & _6210;
    assign _6212 = ~ _6211;
    assign _6178 = g_left_0 == _4180;
    assign _6176 = g_left_0 == _2824;
    assign _6179 = _4156 ? _6178 : _6176;
    assign _6171 = g_cnt_0 + _6607;
    assign _6172 = _6171 == _1760;
    assign _6169 = g_cnt_0 == _1760;
    assign _6173 = _1762 ? _6172 : _6169;
    assign _6167 = ~ _3780;
    assign _6168 = _1726 & _6167;
    assign _6174 = _6168 & _6173;
    assign _6180 = _6174 & _6179;
    assign _6213 = _6180 & _6212;
    assign _6215 = _6213 ? _1395 : _6166;
    assign _6217 = _3780 ? _2580 : _6215;
    assign _6163 = _1812 ? _6161 : _1395;
    assign _6157 = _1482 & _1480;
    assign _6159 = _6157 ? _1337 : g_mode;
    assign _6161 = _1792 ? _1337 : _6159;
    assign _6164 = _1804 ? _6163 : _6161;
    assign _4675 = _1812 ? _4674 : _4647;
    assign _4676 = _1804 ? _4675 : _4647;
    assign _143 = _4676;
    always @(posedge _339) begin
        if (_337)
            _4647 <= _1129;
        else
            _4647 <= _143;
    end
    assign _4688 = ~ _4674;
    assign _4686 = ~ f_lane1_out;
    assign _4687 = _4674 ? f_lane1_out : _4686;
    always @* begin
        case (_1483)
        0:
            _4689 <= _4674;
        1:
            _4689 <= _4687;
        2:
            _4689 <= _4688;
        default:
            _4689 <= _4674;
        endcase
    end
    assign _4690 = _1812 ? _4689 : _3683;
    assign _4691 = _1804 ? _4690 : f_lane1_out;
    assign _4683 = ~ _1803;
    assign _4680 = _1483 == _1337;
    assign _4677 = ~ _1455;
    assign _4678 = _1451 & _4677;
    assign _4681 = _4678 & _4680;
    assign _4682 = _4681 & _1725;
    assign _4684 = _4682 & _4683;
    assign _4692 = _4684 ? _4647 : _4691;
    assign _4694 = _3764 ? _3683 : _4692;
    assign _4696 = _1783 ? _3683 : _4694;
    assign _4698 = _3750 ? _3683 : _4696;
    assign _4700 = _3519 ? _3683 : _4698;
    assign _144 = _4700;
    always @(posedge _339) begin
        if (_337)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _144;
    end
    assign _3762 = _1473 == f_lane1_out;
    assign _3763 = ~ _3762;
    assign _3758 = _1483 == _1337;
    assign _3759 = ~ _3758;
    assign _3755 = ~ _1457;
    assign _3753 = _1454[6:6];
    assign _3751 = ~ _1455;
    assign _3752 = _1451 & _3751;
    assign _3754 = _3752 & _3753;
    assign _3756 = _3754 & _3755;
    assign _3760 = _3756 & _3759;
    assign _3761 = _3760 & _1725;
    assign _3764 = _3761 & _3763;
    assign _6166 = _3764 ? _2580 : _6164;
    assign _1701 = _1678 == _1236;
    assign _1689 = _1524[15:2];
    assign _1690 = { _2580,
                     _1689 };
    assign _1686 = _1524[15:1];
    assign _1687 = { _1129,
                     _1686 };
    assign _1691 = _1687 + _1690;
    assign _1683 = _1524[15:1];
    assign _1684 = { _1129,
                     _1683 };
    assign _1681 = _1455 & _1485;
    assign _1692 = _1681 ? _1691 : _1684;
    assign _1694 = _1692 + _6607;
    always @(posedge _339) begin
        if (_337)
            _1697 <= _1236;
        else
            _1697 <= _1694;
    end
    assign _1698 = g_ph_0 == _1697;
    assign _1672 = _1524[15:2];
    assign _1673 = { _2580,
                     _1672 };
    assign _1669 = _1524[15:1];
    assign _1670 = { _1129,
                     _1669 };
    assign _1674 = _1670 + _1673;
    assign _1666 = _1524[15:1];
    assign _1667 = { _1129,
                     _1666 };
    assign _1664 = _1455 & _1485;
    assign _1675 = _1664 ? _1674 : _1667;
    always @(posedge _339) begin
        if (_337)
            _1678 <= _1236;
        else
            _1678 <= _1675;
    end
    assign _1679 = g_ph_0 == _1678;
    assign _1663 = ~ _1662;
    assign _1680 = _1663 & _1679;
    assign _1655 = ~ g_hoff_0;
    assign _1623 = 20'b00000000000000000001;
    assign _1621 = 20'b11111111111111111101;
    assign _1620 = _1606 + _1608;
    assign _1622 = _1620 - _1621;
    assign _1624 = _1622 - _1623;
    assign _1625 = _1624[19:2];
    assign _1626 = { _2580,
                     _1625 };
    assign _1627 = _1626[15:0];
    always @(posedge _339) begin
        if (_337)
            _1630 <= _1236;
        else
            _1630 <= _1627;
    end
    assign _1631 = _1630 < g_ph_0;
    assign _1632 = ~ _1631;
    assign _1608 = { _2455,
                     _1524 };
    assign _1601 = _1524[15:1];
    assign _1602 = { _1129,
                     _1601 };
    assign _1603 = { _2455,
                     _1602 };
    assign _1604 = _1603[17:0];
    assign _1606 = { _1604,
                     _2580 };
    assign _1609 = _1606 - _1608;
    assign _1611 = _1609 - _1621;
    assign _1612 = _1611[19:2];
    assign _1613 = { _2580,
                     _1612 };
    assign _1614 = _1613[15:0];
    always @(posedge _339) begin
        if (_337)
            _1617 <= _1236;
        else
            _1617 <= _1614;
    end
    assign _1618 = _1617 < g_ph_0;
    assign _1633 = _1618 & _1632;
    assign _1583 = _1569 + _1571;
    assign _1585 = _1583 - _1623;
    assign _1587 = _1585 - _1623;
    assign _1588 = _1587[19:2];
    assign _1589 = { _2580,
                     _1588 };
    assign _1590 = _1589[15:0];
    always @(posedge _339) begin
        if (_337)
            _1593 <= _1236;
        else
            _1593 <= _1590;
    end
    assign _1594 = _1593 < g_ph_0;
    assign _1595 = ~ _1594;
    assign _1571 = { _2455,
                     _1524 };
    assign _1564 = _1524[15:1];
    assign _1565 = { _1129,
                     _1564 };
    assign _1566 = { _2455,
                     _1565 };
    assign _1567 = _1566[17:0];
    assign _1569 = { _1567,
                     _2580 };
    assign _1572 = _1569 - _1571;
    assign _1574 = _1572 - _1623;
    assign _1575 = _1574[19:2];
    assign _1576 = { _2580,
                     _1575 };
    assign _1577 = _1576[15:0];
    always @(posedge _339) begin
        if (_337)
            _1580 <= _1236;
        else
            _1580 <= _1577;
    end
    assign _1581 = _1580 < g_ph_0;
    assign _1596 = _1581 & _1595;
    assign _1548 = 20'b11111111111111111111;
    assign _1547 = _1530 + _1532;
    assign _1549 = _1547 - _1548;
    assign _1551 = _1549 - _1623;
    assign _1552 = _1551[19:2];
    assign _1553 = { _2580,
                     _1552 };
    assign _1554 = _1553[15:0];
    always @(posedge _339) begin
        if (_337)
            _1557 <= _1236;
        else
            _1557 <= _1554;
    end
    assign _1558 = _1557 < g_ph_0;
    assign _1559 = ~ _1558;
    assign _1532 = { _2455,
                     _1524 };
    assign _1525 = _1524[15:1];
    assign _1526 = { _1129,
                     _1525 };
    assign _1527 = { _2455,
                     _1526 };
    assign _1528 = _1527[17:0];
    assign _1530 = { _1528,
                     _2580 };
    assign _1533 = _1530 - _1532;
    assign _1535 = _1533 - _1548;
    assign _1536 = _1535[19:2];
    assign _1537 = { _2580,
                     _1536 };
    assign _1538 = _1537[15:0];
    always @(posedge _339) begin
        if (_337)
            _1541 <= _1236;
        else
            _1541 <= _1538;
    end
    assign _1545 = _1541 < g_ph_0;
    assign _1560 = _1545 & _1559;
    assign _1513 = ~ _1511;
    assign _1514 = g_hoff_0 & _1513;
    assign _1597 = _1514 ? _1596 : _1560;
    assign _6129 = ~ g_hoff_0;
    assign _1506 = _1498[7:7];
    assign _1505 = _1498[6:6];
    assign _1504 = _1498[5:5];
    assign _1503 = _1498[4:4];
    assign _1502 = _1498[3:3];
    assign _1501 = _1498[2:2];
    assign _1500 = _1498[1:1];
    assign _1499 = _1498[0:0];
    always @* begin
        case (_1461)
        0:
            _1507 <= _1499;
        1:
            _1507 <= _1500;
        2:
            _1507 <= _1501;
        3:
            _1507 <= _1502;
        4:
            _1507 <= _1503;
        5:
            _1507 <= _1504;
        6:
            _1507 <= _1505;
        default:
            _1507 <= _1506;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1510 <= _1129;
        else
            _1510 <= _1507;
    end
    assign _1511 = _1510 == _1473;
    assign _6126 = _1482 & _1480;
    assign _6127 = _6126 & _1485;
    assign _6128 = _6127 ? _1511 : g_hoff_0;
    assign _1646 = 16'b0000000000000010;
    assign _1644 = _1524[15:1];
    assign _1645 = { _1129,
                     _1644 };
    assign _1647 = _1645 + _1646;
    always @(posedge _339) begin
        if (_337)
            _1650 <= _1236;
        else
            _1650 <= _1647;
    end
    assign _1651 = g_ph_0 < _1650;
    assign _1652 = ~ _1651;
    assign _6089 = g_ph_0 - _6607;
    assign _6086 = g_ph_0 + _6607;
    assign _6087 = _1662 ? _6086 : g_ph_0;
    assign _6090 = _1656 ? _6089 : _6087;
    assign _6092 = _1488 ? _1236 : _6090;
    assign _6094 = _6092 + _6607;
    assign _4747 = _4743 == _1196;
    assign _4739 = { gnd,
                     _1524 };
    always @(posedge _339) begin
        if (_337)
            _4742 <= _1196;
        else
            _4742 <= _4739;
    end
    assign _4734 = 17'b00000000000000001;
    assign _4733 = { gnd,
                     _1524 };
    assign _4735 = _4733 - _4734;
    always @(posedge _339) begin
        if (_337)
            _4738 <= _1196;
        else
            _4738 <= _4735;
    end
    assign _4711 = _275[1:1];
    assign _4712 = ~ _4711;
    assign _4707 = _1393[4:0];
    assign _4709 = _4707 == _2914;
    assign _4704 = _1393[5:5];
    assign _4706 = _4704 == _3683;
    assign _4710 = _4706 & _4709;
    assign _4713 = _4710 & _4712;
    assign _4714 = _4713 ? _1323 : _4703;
    assign _4715 = _3890 ? _4714 : _4703;
    assign _145 = _4715;
    always @(posedge _339) begin
        if (_337)
            _4703 <= _1345;
        else
            _4703 <= _145;
    end
    assign _4751 = { gnd,
                     _4703 };
    assign _4753 = _4752[7:0];
    assign _4754 = _4749 ? _4753 : _4724;
    assign _4755 = _4721 ? _4754 : _4724;
    assign _4757 = _3750 ? _1345 : _4755;
    assign _146 = _4757;
    always @(posedge _339) begin
        if (_337)
            _4724 <= _1345;
        else
            _4724 <= _146;
    end
    assign _4750 = { gnd,
                     _4724 };
    assign _4752 = _4750 + _4751;
    assign _4758 = _4752[8:8];
    assign _4759 = _4749 ? _4758 : g_extra;
    assign _4760 = _4721 ? _4759 : g_extra;
    assign _4762 = _3750 ? _1129 : _4760;
    assign _147 = _4762;
    always @(posedge _339) begin
        if (_337)
            g_extra <= _1129;
        else
            g_extra <= _147;
    end
    assign _4743 = g_extra ? _4742 : _4738;
    assign _4729 = { gnd,
                     g_ph_0 };
    assign _4744 = _4729 == _4743;
    assign _4727 = ~ _1662;
    assign _4726 = ~ _1656;
    assign _4728 = _4726 & _4727;
    assign _4745 = _4728 & _4744;
    assign _4748 = _1488 ? _4747 : _4745;
    assign _4725 = ~ _1457;
    assign _4749 = _4725 & _4748;
    assign _6096 = _4749 ? _1236 : _6094;
    assign _4720 = ~ _1457;
    assign _6071 = ~ _1886;
    assign _6064 = _2507 ? _3683 : _2502;
    assign _3672 = ~ _3671;
    assign _3665 = g_bitpos_0 == _1137;
    assign _1737 = _1729[4:2];
    assign _6041 = g_run_0 + _3418;
    assign _6042 = _1913 ? _6041 : _1137;
    assign _6037 = g_run_0 + _3418;
    assign _6033 = _1913 == g_last_0;
    assign _6031 = g_run_0 == _1137;
    assign _6032 = ~ _6031;
    assign _6034 = _6032 & _6033;
    assign _6038 = _6034 ? _6037 : _3418;
    assign _6029 = _1730 == _1337;
    assign _6043 = _6029 ? _6042 : _6038;
    assign _6044 = _3780 ? _6027 : _6043;
    assign _6023 = g_run_0 + _3418;
    assign _6024 = _4674 ? _6023 : _1137;
    assign _6019 = g_run_0 + _3418;
    assign _6015 = _4674 == g_last_0;
    assign _6013 = g_run_0 == _1137;
    assign _6014 = ~ _6013;
    assign _6016 = _6014 & _6015;
    assign _6020 = _6016 ? _6019 : _3418;
    assign _6011 = _1730 == _1337;
    assign _6025 = _6011 ? _6024 : _6020;
    assign _4782 = _4781 ? _4779 : g_lim;
    assign _4783 = g_len_cap ? _4782 : g_lim;
    assign _148 = _4783;
    always @(posedge _339) begin
        if (_337)
            g_lim <= _1345;
        else
            g_lim <= _148;
    end
    assign _1759 = { _1345,
                     g_lim };
    assign _4791 = _275[1:1];
    assign _4792 = ~ _4791;
    assign _4787 = _1393[4:0];
    assign _4789 = _4787 == _3022;
    assign _4784 = _1393[5:5];
    assign _4786 = _4784 == _3683;
    assign _4790 = _4786 & _4789;
    assign _4793 = _4790 & _4792;
    assign _4794 = _4793 ? _1323 : _1753;
    assign _4795 = _3890 ? _4794 : _1753;
    assign _149 = _4795;
    always @(posedge _339) begin
        if (_337)
            _1753 <= _1345;
        else
            _1753 <= _149;
    end
    assign _4803 = _275[1:1];
    assign _4804 = ~ _4803;
    assign _4799 = _1393[4:0];
    assign _4801 = _4799 == _3028;
    assign _4796 = _1393[5:5];
    assign _4798 = _4796 == _3683;
    assign _4802 = _4798 & _4801;
    assign _4805 = _4802 & _4804;
    assign _4806 = _4805 ? _1323 : _1750;
    assign _4807 = _3890 ? _4806 : _1750;
    assign _150 = _4807;
    always @(posedge _339) begin
        if (_337)
            _1750 <= _1345;
        else
            _1750 <= _150;
    end
    assign _1754 = { _1750,
                     _1753 };
    assign _4072 = g_sr[14:0];
    assign _4073 = { _4072,
                     _1913 };
    assign _4808 = _1740 ? _4073 : g_sr;
    assign _4809 = _3780 ? g_sr : _4808;
    assign _4810 = _1726 ? _4809 : g_sr;
    assign _4812 = _3750 ? _1236 : _4810;
    assign _151 = _4812;
    always @(posedge _339) begin
        if (_337)
            g_sr <= _1236;
        else
            g_sr <= _151;
    end
    assign _4774 = g_sr[3:0];
    assign _4820 = _275[1:1];
    assign _4821 = ~ _4820;
    assign _4816 = _1393[4:0];
    assign _4818 = _4816 == _3040;
    assign _4813 = _1393[5:5];
    assign _4815 = _4813 == _3683;
    assign _4819 = _4815 & _4818;
    assign _4822 = _4819 & _4821;
    assign _4823 = _4822 ? _1323 : _4772;
    assign _4824 = _3890 ? _4823 : _4772;
    assign _152 = _4824;
    always @(posedge _339) begin
        if (_337)
            _4772 <= _1345;
        else
            _4772 <= _152;
    end
    assign _4773 = _4772[3:0];
    assign _4775 = _4773 < _4774;
    assign _4776 = _4775 ? _4773 : _4774;
    assign _4778 = { _1129,
                     _4776,
                     _1137 };
    assign _4768 = { _2580,
                     _1771 };
    assign _4779 = _4768 + _4778;
    assign _4780 = { _1345,
                     _4779 };
    assign _4781 = _4780 < _1754;
    assign _4850 = _4781 ? _3683 : g_len_known;
    assign _4832 = g_cnt_0[5:0];
    assign _4837 = _4832 == _4836;
    assign _4828 = g_cnt_0[15:6];
    assign _4830 = _4828 == _1141;
    assign _4826 = ~ _4067;
    assign _4825 = _1770[7:7];
    assign _4827 = _4825 & _4826;
    assign _4831 = _4827 & _4830;
    assign _4838 = _4831 & _4837;
    assign _4840 = _4838 ? _3683 : g_len_cap;
    assign _4841 = _1762 ? _4840 : g_len_cap;
    assign _4842 = _1740 ? _4841 : g_len_cap;
    assign _4843 = _3780 ? g_len_cap : _4842;
    assign _4844 = _1726 ? _4843 : g_len_cap;
    assign _4846 = g_len_cap ? _1129 : _4844;
    assign _4848 = _3750 ? _1129 : _4846;
    assign _153 = _4848;
    always @(posedge _339) begin
        if (_337)
            g_len_cap <= _1129;
        else
            g_len_cap <= _153;
    end
    assign _4851 = g_len_cap ? _4850 : g_len_known;
    assign _4853 = _3750 ? _1129 : _4851;
    assign _154 = _4853;
    always @(posedge _339) begin
        if (_337)
            g_len_known <= _1129;
        else
            g_len_known <= _154;
    end
    assign _1760 = g_len_known ? _1759 : _1754;
    assign _6003 = g_cnt_0 + _6607;
    assign _6004 = _1762 ? _6003 : _6001;
    assign _6005 = _1740 ? _6004 : _6001;
    assign _5978 = _3780 ? _5977 : _1913;
    assign _4671 = _4663[7:7];
    assign _4670 = _4663[6:6];
    assign _4669 = _4663[5:5];
    assign _4668 = _4663[4:4];
    assign _4667 = _4663[3:3];
    assign _4666 = _4663[2:2];
    assign _4665 = _4663[1:1];
    assign _4661 = _4653[7:7];
    assign _4660 = _4653[6:6];
    assign _4659 = _4653[5:5];
    assign _4658 = _4653[4:4];
    assign _4657 = _4653[3:3];
    assign _4656 = _4653[2:2];
    assign _4655 = _4653[1:1];
    assign _4857 = _2507 ? _2877 : _4856;
    assign _155 = _4857;
    always @(posedge _339) begin
        if (_337)
            _4856 <= _1345;
        else
            _4856 <= _155;
    end
    assign _156 = _4856;
    assign _4590 = _4402 == _3088;
    assign _4591 = _4399 & _4590;
    always @(posedge _339) begin
        if (_337)
            _4592 <= _1345;
        else
            if (_4591)
                _4592 <= _4392;
    end
    assign _4584 = _4402 == _3082;
    assign _4585 = _4399 & _4584;
    always @(posedge _339) begin
        if (_337)
            _4586 <= _1345;
        else
            if (_4585)
                _4586 <= _4392;
    end
    assign _4578 = _4402 == _3076;
    assign _4579 = _4399 & _4578;
    always @(posedge _339) begin
        if (_337)
            _4580 <= _1345;
        else
            if (_4579)
                _4580 <= _4392;
    end
    assign _4572 = _4402 == _3070;
    assign _4573 = _4399 & _4572;
    always @(posedge _339) begin
        if (_337)
            _4574 <= _1345;
        else
            if (_4573)
                _4574 <= _4392;
    end
    assign _4566 = _4402 == _3064;
    assign _4567 = _4399 & _4566;
    always @(posedge _339) begin
        if (_337)
            _4568 <= _1345;
        else
            if (_4567)
                _4568 <= _4392;
    end
    assign _4560 = _4402 == _3058;
    assign _4561 = _4399 & _4560;
    always @(posedge _339) begin
        if (_337)
            _4562 <= _1345;
        else
            if (_4561)
                _4562 <= _4392;
    end
    assign _4554 = _4402 == _3052;
    assign _4555 = _4399 & _4554;
    always @(posedge _339) begin
        if (_337)
            _4556 <= _1345;
        else
            if (_4555)
                _4556 <= _4392;
    end
    assign _4548 = _4402 == _3046;
    assign _4549 = _4399 & _4548;
    always @(posedge _339) begin
        if (_337)
            _4550 <= _1345;
        else
            if (_4549)
                _4550 <= _4392;
    end
    assign _4542 = _4402 == _3040;
    assign _4543 = _4399 & _4542;
    always @(posedge _339) begin
        if (_337)
            _4544 <= _1345;
        else
            if (_4543)
                _4544 <= _4392;
    end
    assign _4536 = _4402 == _3034;
    assign _4537 = _4399 & _4536;
    always @(posedge _339) begin
        if (_337)
            _4538 <= _1345;
        else
            if (_4537)
                _4538 <= _4392;
    end
    assign _4530 = _4402 == _3028;
    assign _4531 = _4399 & _4530;
    always @(posedge _339) begin
        if (_337)
            _4532 <= _1345;
        else
            if (_4531)
                _4532 <= _4392;
    end
    assign _4524 = _4402 == _3022;
    assign _4525 = _4399 & _4524;
    always @(posedge _339) begin
        if (_337)
            _4526 <= _1345;
        else
            if (_4525)
                _4526 <= _4392;
    end
    assign _4518 = _4402 == _3016;
    assign _4519 = _4399 & _4518;
    always @(posedge _339) begin
        if (_337)
            _4520 <= _1345;
        else
            if (_4519)
                _4520 <= _4392;
    end
    assign _4512 = _4402 == _3010;
    assign _4513 = _4399 & _4512;
    always @(posedge _339) begin
        if (_337)
            _4514 <= _1345;
        else
            if (_4513)
                _4514 <= _4392;
    end
    assign _4506 = _4402 == _3004;
    assign _4507 = _4399 & _4506;
    always @(posedge _339) begin
        if (_337)
            _4508 <= _1345;
        else
            if (_4507)
                _4508 <= _4392;
    end
    assign _4500 = _4402 == _2998;
    assign _4501 = _4399 & _4500;
    always @(posedge _339) begin
        if (_337)
            _4502 <= _1345;
        else
            if (_4501)
                _4502 <= _4392;
    end
    assign _4494 = _4402 == _2992;
    assign _4495 = _4399 & _4494;
    always @(posedge _339) begin
        if (_337)
            _4496 <= _1345;
        else
            if (_4495)
                _4496 <= _4392;
    end
    assign _4488 = _4402 == _2986;
    assign _4489 = _4399 & _4488;
    always @(posedge _339) begin
        if (_337)
            _4490 <= _1345;
        else
            if (_4489)
                _4490 <= _4392;
    end
    assign _4482 = _4402 == _2980;
    assign _4483 = _4399 & _4482;
    always @(posedge _339) begin
        if (_337)
            _4484 <= _1345;
        else
            if (_4483)
                _4484 <= _4392;
    end
    assign _4476 = _4402 == _2974;
    assign _4477 = _4399 & _4476;
    always @(posedge _339) begin
        if (_337)
            _4478 <= _1345;
        else
            if (_4477)
                _4478 <= _4392;
    end
    assign _4470 = _4402 == _2968;
    assign _4471 = _4399 & _4470;
    always @(posedge _339) begin
        if (_337)
            _4472 <= _1345;
        else
            if (_4471)
                _4472 <= _4392;
    end
    assign _4464 = _4402 == _2962;
    assign _4465 = _4399 & _4464;
    always @(posedge _339) begin
        if (_337)
            _4466 <= _1345;
        else
            if (_4465)
                _4466 <= _4392;
    end
    assign _4458 = _4402 == _2956;
    assign _4459 = _4399 & _4458;
    always @(posedge _339) begin
        if (_337)
            _4460 <= _1345;
        else
            if (_4459)
                _4460 <= _4392;
    end
    assign _4452 = _4402 == _2950;
    assign _4453 = _4399 & _4452;
    always @(posedge _339) begin
        if (_337)
            _4454 <= _1345;
        else
            if (_4453)
                _4454 <= _4392;
    end
    assign _4446 = _4402 == _2944;
    assign _4447 = _4399 & _4446;
    always @(posedge _339) begin
        if (_337)
            _4448 <= _1345;
        else
            if (_4447)
                _4448 <= _4392;
    end
    assign _4440 = _4402 == _2938;
    assign _4441 = _4399 & _4440;
    always @(posedge _339) begin
        if (_337)
            _4442 <= _1345;
        else
            if (_4441)
                _4442 <= _4392;
    end
    assign _4434 = _4402 == _2932;
    assign _4435 = _4399 & _4434;
    always @(posedge _339) begin
        if (_337)
            _4436 <= _1345;
        else
            if (_4435)
                _4436 <= _4392;
    end
    assign _4428 = _4402 == _2926;
    assign _4429 = _4399 & _4428;
    always @(posedge _339) begin
        if (_337)
            _4430 <= _1345;
        else
            if (_4429)
                _4430 <= _4392;
    end
    assign _4422 = _4402 == _2920;
    assign _4423 = _4399 & _4422;
    always @(posedge _339) begin
        if (_337)
            _4424 <= _1345;
        else
            if (_4423)
                _4424 <= _4392;
    end
    assign _4416 = _4402 == _2914;
    assign _4417 = _4399 & _4416;
    always @(posedge _339) begin
        if (_337)
            _4418 <= _1345;
        else
            if (_4417)
                _4418 <= _4392;
    end
    assign _4410 = _4402 == _2908;
    assign _4411 = _4399 & _4410;
    always @(posedge _339) begin
        if (_337)
            _4412 <= _1345;
        else
            if (_4411)
                _4412 <= _4392;
    end
    assign _4859 = _4402 + _2908;
    assign _4860 = _4399 ? _4859 : _4402;
    assign _157 = _4860;
    always @(posedge _339) begin
        if (_337)
            _4402 <= _2902;
        else
            _4402 <= _157;
    end
    assign _4404 = _4402 == _2902;
    assign _4405 = _4399 & _4404;
    assign f_pkt_pd0 = _2248 ? _2365 : g_byte;
    assign _4868 = _4867 ? f_pkt_pd1 : _4865;
    assign _4866 = _4862 ? f_pkt_pd1 : _4865;
    assign _4869 = _3512 ? _4868 : _4866;
    assign _158 = _4869;
    always @(posedge _339) begin
        if (_337)
            _4865 <= _1345;
        else
            _4865 <= _158;
    end
    assign f_pkt_pd1 = _1781 ? _1917 : g_byte_0;
    assign _4910 = _3505 ? _4865 : f_pkt_pd1;
    assign _4877 = _4876 ? _655 : _4874;
    assign _4875 = _4871 ? _655 : _4874;
    assign _4878 = _3567 ? _4877 : _4875;
    assign _159 = _4878;
    always @(posedge _339) begin
        if (_337)
            _4874 <= _1345;
        else
            _4874 <= _159;
    end
    assign _4895 = _655[6:0];
    assign _4896 = { _4895,
                     _4892 };
    assign _4893 = _655[7:1];
    assign _4891 = _369[7:7];
    assign _4890 = _369[6:6];
    assign _4889 = _369[5:5];
    assign _4888 = _369[4:4];
    assign _4887 = _369[3:3];
    assign _4886 = _369[2:2];
    assign _4885 = _369[1:1];
    assign _4884 = _369[0:0];
    assign _4882 = _774[102:100];
    assign _4881 = _768[102:100];
    assign _4880 = _762[102:100];
    assign _4879 = _362[102:100];
    always @* begin
        case (f_winner)
        0:
            _4883 <= _4879;
        1:
            _4883 <= _4880;
        2:
            _4883 <= _4881;
        default:
            _4883 <= _4882;
        endcase
    end
    always @* begin
        case (_4883)
        0:
            _4892 <= _4884;
        1:
            _4892 <= _4885;
        2:
            _4892 <= _4886;
        3:
            _4892 <= _4887;
        4:
            _4892 <= _4888;
        5:
            _4892 <= _4889;
        6:
            _4892 <= _4890;
        default:
            _4892 <= _4891;
        endcase
    end
    assign _4894 = { _4892,
                     _4893 };
    always @* begin
        case (_3554)
        0:
            _4897 <= _655;
        1:
            _4897 <= _4894;
        2:
            _4897 <= _4896;
        default:
            _4897 <= _655;
        endcase
    end
    assign _4898 = _2579 ? _4897 : _655;
    assign _160 = _4898;
    always @(posedge _339) begin
        if (_337)
            _655 <= _1345;
        else
            _655 <= _160;
    end
    assign _4876 = _3547 & f_eng_push;
    assign _4902 = _4876 ? _3547 : _1129;
    assign _4870 = ~ _3547;
    assign _4871 = _4870 & f_eng_push;
    assign _4900 = _4871 ? _3683 : _3547;
    assign _3551 = _774[97:96];
    assign _3550 = _768[97:96];
    assign _3549 = _762[97:96];
    assign _3548 = _362[97:96];
    always @* begin
        case (f_winner)
        0:
            _3552 <= _3548;
        1:
            _3552 <= _3549;
        2:
            _3552 <= _3550;
        default:
            _3552 <= _3551;
        endcase
    end
    assign _3554 = _2578 ? _2580 : _3552;
    assign _3556 = _3554 == _1395;
    assign _3557 = _2579 & _3556;
    always @(posedge _339) begin
        if (_337)
            f_eng_push <= _1129;
        else
            f_eng_push <= _3557;
    end
    assign _3566 = _3547 | f_eng_push;
    assign _3563 = _3505 | _3508;
    assign _3564 = ~ _3563;
    assign _3562 = ~ _3469;
    assign _3565 = _3562 & _3564;
    assign _3567 = _3565 & _3566;
    assign _4903 = _3567 ? _4902 : _4900;
    assign _161 = _4903;
    always @(posedge _339) begin
        if (_337)
            _3547 <= _1129;
        else
            _3547 <= _161;
    end
    assign _4909 = _3547 ? _4874 : _655;
    assign _4867 = _3505 & _3508;
    assign _4907 = _4867 ? _3505 : _1129;
    assign _3506 = _1788 & _1455;
    assign _3507 = ~ _3506;
    assign _3508 = _1830 & _3507;
    assign _4861 = ~ _3505;
    assign _4862 = _4861 & _3508;
    assign _4905 = _4862 ? _3683 : _3505;
    assign _4908 = _3512 ? _4907 : _4905;
    assign _162 = _4908;
    always @(posedge _339) begin
        if (_337)
            _3505 <= _1129;
        else
            _3505 <= _162;
    end
    assign _3511 = _3505 | _3508;
    assign _3510 = ~ _3469;
    assign _3512 = _3510 & _3511;
    assign _4911 = _3512 ? _4910 : _4909;
    assign _4912 = _3469 ? f_pkt_pd0 : _4911;
    assign _163 = _4912;
    assign _164 = _163;
    assign _4376 = _1307 == _3436;
    assign _4377 = _1306 & _4376;
    assign _4913 = _4377 ? _1323 : _4391;
    assign _165 = _4913;
    always @(posedge _339) begin
        if (_337)
            _4391 <= _1345;
        else
            _4391 <= _165;
    end
    assign _4392 = _280 ? _164 : _4391;
    always @(posedge _339) begin
        if (_337)
            _4406 <= _1345;
        else
            if (_4405)
                _4406 <= _4392;
    end
    assign _5726 = _4388 + _2908;
    assign _5723 = ~ _658;
    assign _3674 = ~ _1455;
    assign _3675 = _1788 & _3674;
    assign _3676 = ~ _3675;
    assign _3677 = _3673 & _3676;
    assign _3658 = ~ _1925;
    assign _3659 = _2255 & _3658;
    assign _3660 = ~ _3659;
    assign _3656 = ~ _3655;
    assign _3649 = g_bitpos == _1137;
    assign _2204 = _2196[4:2];
    assign _5328 = g_run + _3418;
    assign _5329 = _2361 ? _5328 : _1137;
    assign _5324 = g_run + _3418;
    assign _5320 = _2361 == g_last;
    assign _5318 = g_run == _1137;
    assign _5319 = ~ _5318;
    assign _5321 = _5319 & _5320;
    assign _5325 = _5321 ? _5324 : _3418;
    assign _5316 = _2197 == _1337;
    assign _5330 = _5316 ? _5329 : _5325;
    assign _5331 = _3741 ? _5314 : _5330;
    assign _5310 = g_run + _3418;
    assign _5311 = _4618 ? _5310 : _1137;
    assign _5306 = g_run + _3418;
    assign _5302 = _4618 == g_last;
    assign _5300 = g_run == _1137;
    assign _5301 = ~ _5300;
    assign _5303 = _5301 & _5302;
    assign _5307 = _5303 ? _5306 : _3418;
    assign _5298 = _2197 == _1337;
    assign _5312 = _5298 ? _5311 : _5307;
    assign _4933 = _4932 ? _4930 : g_lim_0;
    assign _4934 = g_len_cap_0 ? _4933 : g_lim_0;
    assign _166 = _4934;
    always @(posedge _339) begin
        if (_337)
            g_lim_0 <= _1345;
        else
            g_lim_0 <= _166;
    end
    assign _2226 = { _1345,
                     g_lim_0 };
    assign _4942 = _275[0:0];
    assign _4943 = ~ _4942;
    assign _4938 = _1393[4:0];
    assign _4940 = _4938 == _3022;
    assign _4935 = _1393[5:5];
    assign _4937 = _4935 == _1129;
    assign _4941 = _4937 & _4940;
    assign _4944 = _4941 & _4943;
    assign _4945 = _4944 ? _1323 : _2220;
    assign _4946 = _3890 ? _4945 : _2220;
    assign _167 = _4946;
    always @(posedge _339) begin
        if (_337)
            _2220 <= _1345;
        else
            _2220 <= _167;
    end
    assign _4954 = _275[0:0];
    assign _4955 = ~ _4954;
    assign _4950 = _1393[4:0];
    assign _4952 = _4950 == _3028;
    assign _4947 = _1393[5:5];
    assign _4949 = _4947 == _1129;
    assign _4953 = _4949 & _4952;
    assign _4956 = _4953 & _4955;
    assign _4957 = _4956 ? _1323 : _2217;
    assign _4958 = _3890 ? _4957 : _2217;
    assign _168 = _4958;
    always @(posedge _339) begin
        if (_337)
            _2217 <= _1345;
        else
            _2217 <= _168;
    end
    assign _2221 = { _2217,
                     _2220 };
    assign _4212 = g_sr_0[14:0];
    assign _4213 = { _4212,
                     _2361 };
    assign _4959 = _2207 ? _4213 : g_sr_0;
    assign _4960 = _3741 ? g_sr_0 : _4959;
    assign _4961 = _2193 ? _4960 : g_sr_0;
    assign _4963 = _3711 ? _1236 : _4961;
    assign _169 = _4963;
    always @(posedge _339) begin
        if (_337)
            g_sr_0 <= _1236;
        else
            g_sr_0 <= _169;
    end
    assign _4925 = g_sr_0[3:0];
    assign _4971 = _275[0:0];
    assign _4972 = ~ _4971;
    assign _4967 = _1393[4:0];
    assign _4969 = _4967 == _3040;
    assign _4964 = _1393[5:5];
    assign _4966 = _4964 == _1129;
    assign _4970 = _4966 & _4969;
    assign _4973 = _4970 & _4972;
    assign _4974 = _4973 ? _1323 : _4923;
    assign _4975 = _3890 ? _4974 : _4923;
    assign _170 = _4975;
    always @(posedge _339) begin
        if (_337)
            _4923 <= _1345;
        else
            _4923 <= _170;
    end
    assign _4924 = _4923[3:0];
    assign _4926 = _4924 < _4925;
    assign _4927 = _4926 ? _4924 : _4925;
    assign _4929 = { _1129,
                     _4927,
                     _1137 };
    assign _2238 = _2237[5:0];
    assign _4919 = { _2580,
                     _2238 };
    assign _4930 = _4919 + _4929;
    assign _4931 = { _1345,
                     _4930 };
    assign _4932 = _4931 < _2221;
    assign _5001 = _4932 ? _3683 : g_len_known_0;
    assign _4983 = g_cnt[5:0];
    assign _4988 = _4983 == _4987;
    assign _4979 = g_cnt[15:6];
    assign _4981 = _4979 == _1141;
    assign _4977 = ~ _4207;
    assign _4976 = _2237[7:7];
    assign _4978 = _4976 & _4977;
    assign _4982 = _4978 & _4981;
    assign _4989 = _4982 & _4988;
    assign _4991 = _4989 ? _3683 : g_len_cap_0;
    assign _4992 = _2229 ? _4991 : g_len_cap_0;
    assign _4993 = _2207 ? _4992 : g_len_cap_0;
    assign _4994 = _3741 ? g_len_cap_0 : _4993;
    assign _4995 = _2193 ? _4994 : g_len_cap_0;
    assign _4997 = g_len_cap_0 ? _1129 : _4995;
    assign _4999 = _3711 ? _1129 : _4997;
    assign _171 = _4999;
    always @(posedge _339) begin
        if (_337)
            g_len_cap_0 <= _1129;
        else
            g_len_cap_0 <= _171;
    end
    assign _5002 = g_len_cap_0 ? _5001 : g_len_known_0;
    assign _5004 = _3711 ? _1129 : _5002;
    assign _172 = _5004;
    always @(posedge _339) begin
        if (_337)
            g_len_known_0 <= _1129;
        else
            g_len_known_0 <= _172;
    end
    assign _2227 = g_len_known_0 ? _2226 : _2221;
    assign _5290 = g_cnt + _6607;
    assign _5291 = _2229 ? _5290 : _5288;
    assign _5292 = _2207 ? _5291 : _5288;
    assign _5265 = _3741 ? _5264 : _2361;
    assign _4615 = _4607[7:7];
    assign _4614 = _4607[6:6];
    assign _4613 = _4607[5:5];
    assign _4612 = _4607[4:4];
    assign _4611 = _4607[3:3];
    assign _4610 = _4607[2:2];
    assign _4609 = _4607[1:1];
    assign _4605 = _4597[7:7];
    assign _4604 = _4597[6:6];
    assign _4603 = _4597[5:5];
    assign _4602 = _4597[4:4];
    assign _4601 = _4597[3:3];
    assign _4600 = _4597[2:2];
    assign _4599 = _4597[1:1];
    assign _2876 = _312[127:120];
    assign _2875 = _312[119:112];
    assign _2874 = _312[111:104];
    assign _2873 = _312[103:96];
    assign _2872 = _312[95:88];
    assign _2871 = _312[87:80];
    assign _2870 = _312[79:72];
    assign _2869 = _312[71:64];
    assign _2868 = _312[63:56];
    assign _2867 = _312[55:48];
    assign _2866 = _312[47:40];
    assign _2865 = _312[39:32];
    assign _2864 = _312[31:24];
    assign _2863 = _312[23:16];
    assign _2862 = _312[15:8];
    assign _2861 = _312[7:0];
    always @* begin
        case (_1855)
        0:
            _2377 <= f_pkt_wa0;
        1:
            _2377 <= f_pkt_wa1;
        2:
            _2377 <= _2376;
        default:
            _2377 <= _2376;
        endcase
    end
    assign _2540 = f_pkt_addr0[11:0];
    assign _5005 = f_pkt_addr0[11:0];
    assign _5006 = f_pkt_acc0 ? _5005 : f_pkt_wa0;
    assign _173 = _5006;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wa0 <= _1352;
        else
            f_pkt_wa0 <= _173;
    end
    assign _2541 = f_pkt_tx_req0 ? _2540 : f_pkt_wa0;
    assign _2537 = f_pkt_addr1[11:0];
    assign _5007 = f_pkt_addr1[11:0];
    assign _5008 = f_pkt_acc1 ? _5007 : f_pkt_wa1;
    assign _174 = _5008;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wa1 <= _1352;
        else
            f_pkt_wa1 <= _174;
    end
    assign _2538 = f_pkt_tx_req1 ? _2537 : f_pkt_wa1;
    assign _5009 = _1445 ? _1431 : _2376;
    assign _175 = _5009;
    always @(posedge _339) begin
        if (_337)
            _2376 <= _1352;
        else
            _2376 <= _175;
    end
    assign _2539 = f_pkt_g1 ? _2538 : _2376;
    assign _2542 = f_pkt_g0 ? _2541 : _2539;
    assign _2543 = f_rmw_go ? _2377 : _2542;
    assign _5010 = _2543[3:0];
    assign _176 = _5010;
    always @(posedge _339) begin
        if (_337)
            _2860 <= _2455;
        else
            _2860 <= _176;
    end
    always @* begin
        case (_2860)
        0:
            _2877 <= _2861;
        1:
            _2877 <= _2862;
        2:
            _2877 <= _2863;
        3:
            _2877 <= _2864;
        4:
            _2877 <= _2865;
        5:
            _2877 <= _2866;
        6:
            _2877 <= _2867;
        7:
            _2877 <= _2868;
        8:
            _2877 <= _2869;
        9:
            _2877 <= _2870;
        10:
            _2877 <= _2871;
        11:
            _2877 <= _2872;
        12:
            _2877 <= _2873;
        13:
            _2877 <= _2874;
        14:
            _2877 <= _2875;
        default:
            _2877 <= _2876;
        endcase
    end
    assign _5014 = _2481 ? _2877 : _5013;
    assign _177 = _5014;
    always @(posedge _339) begin
        if (_337)
            _5013 <= _1345;
        else
            _5013 <= _177;
    end
    assign _178 = _5013;
    assign _4384 = ~ _1925;
    assign _4385 = _2255 & _4384;
    assign _4594 = _4385 ? _178 : _4593;
    assign _179 = _2476;
    assign _3654 = ~ _179;
    assign _3652 = ~ _1925;
    assign _3653 = _2255 & _3652;
    assign _3655 = _3653 ? _3654 : _658;
    assign _4596 = _3655 ? _1343 : _4594;
    assign _2363 = g_byte[7:1];
    assign _2364 = { _2361,
                     _2363 };
    assign _2343 = g_byte[6:0];
    assign _2362 = { _2343,
                     _2361 };
    assign _2365 = _2342 ? _2364 : _2362;
    assign _5019 = _2242 ? _2365 : _5018;
    assign _5020 = _2229 ? _5019 : _5018;
    assign _5021 = _2207 ? _5020 : _5018;
    assign _5022 = _3741 ? _5018 : _5021;
    assign _5015 = g_data_left ? _4597 : g_byte;
    assign _5016 = _2206 ? g_byte : _5015;
    assign _5017 = _2279 ? _5016 : g_byte;
    assign _5018 = _2271 ? _5017 : g_byte;
    assign _5023 = _2193 ? _5022 : _5018;
    assign _180 = _5023;
    always @(posedge _339) begin
        if (_337)
            g_byte <= _1345;
        else
            g_byte <= _180;
    end
    assign _4597 = _3650 ? _4596 : g_byte;
    assign _4598 = _4597[0:0];
    assign _4606 = { _4598,
                     _4599,
                     _4600,
                     _4601,
                     _4602,
                     _4603,
                     _4604,
                     _4605 };
    assign _2342 = _1924[5:5];
    assign _4607 = _2342 ? _4597 : _4606;
    assign _4608 = _4607[0:0];
    assign _5031 = g_bitpos + _3418;
    assign _5032 = _2242 ? _5031 : _5029;
    assign _5033 = _2229 ? _5032 : _5029;
    assign _5034 = _2207 ? _5033 : _5029;
    assign _5035 = _3741 ? _5029 : _5034;
    assign _5025 = g_bitpos + _3418;
    assign _5026 = g_data_left ? _5025 : g_bitpos;
    assign _5027 = _2206 ? g_bitpos : _5026;
    assign _5028 = _2279 ? _5027 : g_bitpos;
    assign _5029 = _2271 ? _5028 : g_bitpos;
    assign _5036 = _2193 ? _5035 : _5029;
    assign _5038 = _3711 ? _1137 : _5036;
    assign _181 = _5038;
    always @(posedge _339) begin
        if (_337)
            g_bitpos <= _1137;
        else
            g_bitpos <= _181;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4616 <= _4608;
        1:
            _4616 <= _4609;
        2:
            _4616 <= _4610;
        3:
            _4616 <= _4611;
        4:
            _4616 <= _4612;
        5:
            _4616 <= _4613;
        6:
            _4616 <= _4614;
        default:
            _4616 <= _4615;
        endcase
    end
    assign _4301 = _1924[7:7];
    assign _5049 = _275[0:0];
    assign _5050 = ~ _5049;
    assign _5045 = _1393[4:0];
    assign _5047 = _5045 == _2974;
    assign _5042 = _1393[5:5];
    assign _5044 = _5042 == _1129;
    assign _5048 = _5044 & _5047;
    assign _5051 = _5048 & _5050;
    assign _5052 = _5051 ? _1323 : _5041;
    assign _5053 = _3890 ? _5052 : _5041;
    assign _182 = _5053;
    always @(posedge _339) begin
        if (_337)
            _5041 <= _1345;
        else
            _5041 <= _182;
    end
    assign _5064 = _275[0:0];
    assign _5065 = ~ _5064;
    assign _5060 = _1393[4:0];
    assign _5062 = _5060 == _2980;
    assign _5057 = _1393[5:5];
    assign _5059 = _5057 == _1129;
    assign _5063 = _5059 & _5062;
    assign _5066 = _5063 & _5065;
    assign _5067 = _5066 ? _1323 : _5056;
    assign _5068 = _3890 ? _5067 : _5056;
    assign _183 = _5068;
    always @(posedge _339) begin
        if (_337)
            _5056 <= _1345;
        else
            _5056 <= _183;
    end
    assign _5079 = _275[0:0];
    assign _5080 = ~ _5079;
    assign _5075 = _1393[4:0];
    assign _5077 = _5075 == _2986;
    assign _5072 = _1393[5:5];
    assign _5074 = _5072 == _1129;
    assign _5078 = _5074 & _5077;
    assign _5081 = _5078 & _5080;
    assign _5082 = _5081 ? _1323 : _5071;
    assign _5083 = _3890 ? _5082 : _5071;
    assign _184 = _5083;
    always @(posedge _339) begin
        if (_337)
            _5071 <= _1345;
        else
            _5071 <= _184;
    end
    assign _5094 = _275[0:0];
    assign _5095 = ~ _5094;
    assign _5090 = _1393[4:0];
    assign _5092 = _5090 == _2992;
    assign _5087 = _1393[5:5];
    assign _5089 = _5087 == _1129;
    assign _5093 = _5089 & _5092;
    assign _5096 = _5093 & _5095;
    assign _5097 = _5096 ? _1323 : _5086;
    assign _5098 = _3890 ? _5097 : _5086;
    assign _185 = _5098;
    always @(posedge _339) begin
        if (_337)
            _5086 <= _1345;
        else
            _5086 <= _185;
    end
    assign _5259 = { _5086,
                     _5071,
                     _5056,
                     _5041 };
    assign _5252 = g_crc[30:0];
    assign _5254 = { _5252,
                     _1129 };
    assign _5245 = g_crc[31:31];
    assign _5246 = _2361 ^ _5245;
    assign _5248 = _5246 ? _5225 : _1312;
    assign _5242 = g_crc[30:0];
    assign _5244 = { _5242,
                     _1129 };
    assign _5249 = _5244 ^ _5248;
    assign _5106 = _275[0:0];
    assign _5107 = ~ _5106;
    assign _5102 = _1393[4:0];
    assign _5104 = _5102 == _3034;
    assign _5099 = _1393[5:5];
    assign _5101 = _5099 == _1129;
    assign _5105 = _5101 & _5104;
    assign _5108 = _5105 & _5107;
    assign _5109 = _5108 ? _1323 : _4986;
    assign _5110 = _3890 ? _5109 : _4986;
    assign _186 = _5110;
    always @(posedge _339) begin
        if (_337)
            _4986 <= _1345;
        else
            _4986 <= _186;
    end
    assign _4987 = _4986[5:0];
    assign _5238 = g_cnt[5:0];
    assign _5239 = _5238 < _4987;
    assign _5240 = ~ _5239;
    assign _5233 = g_cnt[15:6];
    assign _5235 = _5233 == _1141;
    assign _5236 = ~ _5235;
    assign _5118 = _275[0:0];
    assign _5119 = ~ _5118;
    assign _5114 = _1393[4:0];
    assign _5116 = _5114 == _2944;
    assign _5111 = _1393[5:5];
    assign _5113 = _5111 == _1129;
    assign _5117 = _5113 & _5116;
    assign _5120 = _5117 & _5119;
    assign _5121 = _5120 ? _1323 : _2237;
    assign _5122 = _3890 ? _5121 : _2237;
    assign _187 = _5122;
    always @(posedge _339) begin
        if (_337)
            _2237 <= _1345;
        else
            _2237 <= _187;
    end
    assign _4207 = _2237[6:6];
    assign _5232 = ~ _4207;
    assign _5237 = _5232 | _5236;
    assign _5241 = _5237 | _5240;
    assign _5250 = _5241 ? _5249 : _5231;
    assign _5251 = _2229 ? _5250 : _5231;
    assign _5133 = _275[0:0];
    assign _5134 = ~ _5133;
    assign _5129 = _1393[4:0];
    assign _5131 = _5129 == _2938;
    assign _5126 = _1393[5:5];
    assign _5128 = _5126 == _1129;
    assign _5132 = _5128 & _5131;
    assign _5135 = _5132 & _5134;
    assign _5136 = _5135 ? _1323 : _5125;
    assign _5137 = _3890 ? _5136 : _5125;
    assign _188 = _5137;
    always @(posedge _339) begin
        if (_337)
            _5125 <= _1345;
        else
            _5125 <= _188;
    end
    assign _5152 = _5125[5:0];
    assign _5147 = g_left - _4180;
    assign _5148 = _4296 ? _5147 : _5145;
    assign _5149 = _2207 ? _5148 : _5145;
    assign _5150 = _3741 ? _5145 : _5149;
    assign _5141 = g_left - _4180;
    assign _5142 = g_data_left ? g_left : _5141;
    assign _5143 = _2206 ? g_left : _5142;
    assign _5144 = _2279 ? _5143 : g_left;
    assign _5145 = _2271 ? _5144 : g_left;
    assign _5151 = _2193 ? _5150 : _5145;
    assign _5153 = _5139 ? _5152 : _5151;
    assign _5155 = _3711 ? _2824 : _5153;
    assign _189 = _5155;
    always @(posedge _339) begin
        if (_337)
            g_left <= _2824;
        else
            g_left <= _189;
    end
    assign _2277 = g_left == _2824;
    assign _2278 = ~ _2277;
    assign _4294 = ~ g_data_left;
    assign _4293 = _2193 & _2207;
    assign _4295 = _4293 & _4294;
    assign _4296 = _4295 & _2278;
    assign _5255 = _4296 ? _5254 : _5251;
    assign _2207 = ~ _2206;
    assign _5256 = _2207 ? _5255 : _5231;
    assign _5257 = _3741 ? _5231 : _5256;
    assign _5166 = _275[0:0];
    assign _5167 = ~ _5166;
    assign _5162 = _1393[4:0];
    assign _5164 = _5162 == _2950;
    assign _5159 = _1393[5:5];
    assign _5161 = _5159 == _1129;
    assign _5165 = _5161 & _5164;
    assign _5168 = _5165 & _5167;
    assign _5169 = _5168 ? _1323 : _5158;
    assign _5170 = _3890 ? _5169 : _5158;
    assign _190 = _5170;
    always @(posedge _339) begin
        if (_337)
            _5158 <= _1345;
        else
            _5158 <= _190;
    end
    assign _5181 = _275[0:0];
    assign _5182 = ~ _5181;
    assign _5177 = _1393[4:0];
    assign _5179 = _5177 == _2956;
    assign _5174 = _1393[5:5];
    assign _5176 = _5174 == _1129;
    assign _5180 = _5176 & _5179;
    assign _5183 = _5180 & _5182;
    assign _5184 = _5183 ? _1323 : _5173;
    assign _5185 = _3890 ? _5184 : _5173;
    assign _191 = _5185;
    always @(posedge _339) begin
        if (_337)
            _5173 <= _1345;
        else
            _5173 <= _191;
    end
    assign _5196 = _275[0:0];
    assign _5197 = ~ _5196;
    assign _5192 = _1393[4:0];
    assign _5194 = _5192 == _2962;
    assign _5189 = _1393[5:5];
    assign _5191 = _5189 == _1129;
    assign _5195 = _5191 & _5194;
    assign _5198 = _5195 & _5197;
    assign _5199 = _5198 ? _1323 : _5188;
    assign _5200 = _3890 ? _5199 : _5188;
    assign _192 = _5200;
    always @(posedge _339) begin
        if (_337)
            _5188 <= _1345;
        else
            _5188 <= _192;
    end
    assign _5211 = _275[0:0];
    assign _5212 = ~ _5211;
    assign _5207 = _1393[4:0];
    assign _5209 = _5207 == _2968;
    assign _5204 = _1393[5:5];
    assign _5206 = _5204 == _1129;
    assign _5210 = _5206 & _5209;
    assign _5213 = _5210 & _5212;
    assign _5214 = _5213 ? _1323 : _5203;
    assign _5215 = _3890 ? _5214 : _5203;
    assign _193 = _5215;
    always @(posedge _339) begin
        if (_337)
            _5203 <= _1345;
        else
            _5203 <= _193;
    end
    assign _5225 = { _5203,
                     _5188,
                     _5173,
                     _5158 };
    assign _5222 = g_crc[31:31];
    assign _5223 = _4618 ^ _5222;
    assign _5226 = _5223 ? _5225 : _1312;
    assign _5219 = g_crc[30:0];
    assign _5221 = { _5219,
                     _1129 };
    assign _5227 = _5221 ^ _5226;
    assign _5216 = g_crc[30:0];
    assign _5218 = { _5216,
                     _1129 };
    assign _5228 = g_data_left ? _5227 : _5218;
    assign _5229 = _2206 ? g_crc : _5228;
    assign _5230 = _2279 ? _5229 : g_crc;
    assign _5231 = _2271 ? _5230 : g_crc;
    assign _5258 = _2193 ? _5257 : _5231;
    assign _5260 = _3711 ? _5259 : _5258;
    assign _5262 = _3477 ? _1312 : _5260;
    assign _194 = _5262;
    always @(posedge _339) begin
        if (_337)
            g_crc <= _1312;
        else
            g_crc <= _194;
    end
    assign _4300 = g_crc[31:31];
    assign _4302 = _4300 ^ _4301;
    assign _4617 = g_data_left ? _4616 : _4302;
    assign _4618 = _2206 ? _3738 : _4617;
    assign _5263 = _2279 ? _4618 : g_last;
    assign _5264 = _2271 ? _5263 : g_last;
    assign _5266 = _2193 ? _5265 : _5264;
    assign _5268 = _3711 ? _3683 : _5266;
    assign _195 = _5268;
    always @(posedge _339) begin
        if (_337)
            g_last <= vdd;
        else
            g_last <= _195;
    end
    assign _3737 = ~ g_last;
    assign _3734 = _2197 == _1336;
    assign _3738 = _3734 ? _3737 : gnd;
    assign _5270 = _1953 == _1336;
    assign _5271 = _5270 ? _1943 : g_prev;
    assign _5272 = _2193 ? _5271 : g_prev;
    assign _5274 = _3711 ? _3683 : _5272;
    assign _196 = _5274;
    always @(posedge _339) begin
        if (_337)
            g_prev <= vdd;
        else
            g_prev <= _196;
    end
    assign _2360 = _1943 == g_prev;
    assign _5275 = _2102 ? _1943 : _2356;
    assign _5276 = _2193 ? _2356 : _5275;
    assign _197 = _5276;
    always @(posedge _339) begin
        if (_337)
            _2356 <= _1129;
        else
            _2356 <= _197;
    end
    assign _2352 = ~ _2102;
    assign _5278 = _2102 ? _3683 : _2350;
    assign _5280 = _2193 ? _1129 : _5278;
    assign _5282 = _3711 ? _1129 : _5280;
    assign _198 = _5282;
    always @(posedge _339) begin
        if (_337)
            _2350 <= _1129;
        else
            _2350 <= _198;
    end
    assign _2346 = ~ _1927;
    assign _2347 = _1955 & _2346;
    assign _2351 = _2347 & _2350;
    assign _2353 = _2351 & _2352;
    assign _2357 = _2353 ? _2356 : _1943;
    assign _2345 = _1953 == _1336;
    assign _2361 = _2345 ? _2360 : _2357;
    assign _3739 = _2361 == _3738;
    assign _3740 = ~ _3739;
    assign _3741 = _2206 & _3740;
    assign _5293 = _3741 ? _5288 : _5292;
    assign _5284 = g_cnt + _6607;
    assign _5285 = g_data_left ? _5284 : g_cnt;
    assign _5286 = _2206 ? g_cnt : _5285;
    assign _5287 = _2279 ? _5286 : g_cnt;
    assign _5288 = _2271 ? _5287 : g_cnt;
    assign _5294 = _2193 ? _5293 : _5288;
    assign _5296 = _3711 ? _1236 : _5294;
    assign _199 = _5296;
    always @(posedge _339) begin
        if (_337)
            g_cnt <= _1236;
        else
            g_cnt <= _199;
    end
    assign g_data_left = g_cnt < _2227;
    assign _2272 = _2206 | g_data_left;
    assign _2279 = _2272 | _2278;
    assign _5313 = _2279 ? _5312 : g_run;
    assign _5314 = _2271 ? _5313 : g_run;
    assign _5332 = _2193 ? _5331 : _5314;
    assign _5334 = _3711 ? _1137 : _5332;
    assign _200 = _5334;
    always @(posedge _339) begin
        if (_337)
            g_run <= _1137;
        else
            g_run <= _200;
    end
    assign _2205 = g_run == _2204;
    assign _5342 = _275[0:0];
    assign _5343 = ~ _5342;
    assign _5338 = _1393[4:0];
    assign _5340 = _5338 == _2932;
    assign _5335 = _1393[5:5];
    assign _5337 = _5335 == _1129;
    assign _5341 = _5337 & _5340;
    assign _5344 = _5341 & _5343;
    assign _5345 = _5344 ? _1323 : _2196;
    assign _5346 = _3890 ? _5345 : _2196;
    assign _201 = _5346;
    always @(posedge _339) begin
        if (_337)
            _2196 <= _1345;
        else
            _2196 <= _201;
    end
    assign _2197 = _2196[1:0];
    assign _2199 = _2197 == _2580;
    assign _2200 = ~ _2199;
    assign _2206 = _2200 & _2205;
    assign _3646 = ~ _2206;
    assign _3647 = _3646 & g_data_left;
    assign _3650 = _3647 & _3649;
    assign _2189 = ~ _2183;
    assign _2190 = _2186 & _2189;
    always @(posedge _339) begin
        if (_337)
            _2186 <= _1129;
        else
            _2186 <= _2183;
    end
    assign _2187 = ~ _2186;
    assign _2179 = _366[7:7];
    assign _2178 = _366[6:6];
    assign _2177 = _366[5:5];
    assign _2176 = _366[4:4];
    assign _2175 = _366[3:3];
    assign _2174 = _366[2:2];
    assign _2173 = _366[1:1];
    assign _2172 = _366[0:0];
    assign _2171 = _1930[2:0];
    always @* begin
        case (_2171)
        0:
            _2180 <= _2172;
        1:
            _2180 <= _2173;
        2:
            _2180 <= _2174;
        3:
            _2180 <= _2175;
        4:
            _2180 <= _2176;
        5:
            _2180 <= _2177;
        6:
            _2180 <= _2178;
        default:
            _2180 <= _2179;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _2183 <= _1129;
        else
            _2183 <= _2180;
    end
    assign _2188 = _2183 & _2187;
    assign _2170 = _1924[2:2];
    assign _2191 = _2170 ? _2190 : _2188;
    assign _2267 = g_ph == _1236;
    assign _2264 = ~ _2129;
    assign _2122 = ~ g_hoff;
    assign _2087 = _2073 + _2075;
    assign _2089 = _2087 - _1621;
    assign _2091 = _2089 - _1623;
    assign _2092 = _2091[19:2];
    assign _2093 = { _2580,
                     _2092 };
    assign _2094 = _2093[15:0];
    always @(posedge _339) begin
        if (_337)
            _2097 <= _1236;
        else
            _2097 <= _2094;
    end
    assign _2098 = _2097 < g_ph;
    assign _2099 = ~ _2098;
    assign _2075 = { _2455,
                     _1991 };
    assign _2068 = _1991[15:1];
    assign _2069 = { _1129,
                     _2068 };
    assign _2070 = { _2455,
                     _2069 };
    assign _2071 = _2070[17:0];
    assign _2073 = { _2071,
                     _2580 };
    assign _2076 = _2073 - _2075;
    assign _2078 = _2076 - _1621;
    assign _2079 = _2078[19:2];
    assign _2080 = { _2580,
                     _2079 };
    assign _2081 = _2080[15:0];
    always @(posedge _339) begin
        if (_337)
            _2084 <= _1236;
        else
            _2084 <= _2081;
    end
    assign _2085 = _2084 < g_ph;
    assign _2100 = _2085 & _2099;
    assign _2050 = _2036 + _2038;
    assign _2052 = _2050 - _1623;
    assign _2054 = _2052 - _1623;
    assign _2055 = _2054[19:2];
    assign _2056 = { _2580,
                     _2055 };
    assign _2057 = _2056[15:0];
    always @(posedge _339) begin
        if (_337)
            _2060 <= _1236;
        else
            _2060 <= _2057;
    end
    assign _2061 = _2060 < g_ph;
    assign _2062 = ~ _2061;
    assign _2038 = { _2455,
                     _1991 };
    assign _2031 = _1991[15:1];
    assign _2032 = { _1129,
                     _2031 };
    assign _2033 = { _2455,
                     _2032 };
    assign _2034 = _2033[17:0];
    assign _2036 = { _2034,
                     _2580 };
    assign _2039 = _2036 - _2038;
    assign _2041 = _2039 - _1623;
    assign _2042 = _2041[19:2];
    assign _2043 = { _2580,
                     _2042 };
    assign _2044 = _2043[15:0];
    always @(posedge _339) begin
        if (_337)
            _2047 <= _1236;
        else
            _2047 <= _2044;
    end
    assign _2048 = _2047 < g_ph;
    assign _2063 = _2048 & _2062;
    assign _2014 = _1997 + _1999;
    assign _2016 = _2014 - _1548;
    assign _2018 = _2016 - _1623;
    assign _2019 = _2018[19:2];
    assign _2020 = { _2580,
                     _2019 };
    assign _2021 = _2020[15:0];
    always @(posedge _339) begin
        if (_337)
            _2024 <= _1236;
        else
            _2024 <= _2021;
    end
    assign _2025 = _2024 < g_ph;
    assign _2026 = ~ _2025;
    assign _1999 = { _2455,
                     _1991 };
    assign _1992 = _1991[15:1];
    assign _1993 = { _1129,
                     _1992 };
    assign _1994 = { _2455,
                     _1993 };
    assign _1995 = _1994[17:0];
    assign _1997 = { _1995,
                     _2580 };
    assign _2000 = _1997 - _1999;
    assign _2002 = _2000 - _1548;
    assign _2003 = _2002[19:2];
    assign _2004 = { _2580,
                     _2003 };
    assign _2005 = _2004[15:0];
    always @(posedge _339) begin
        if (_337)
            _2008 <= _1236;
        else
            _2008 <= _2005;
    end
    assign _2012 = _2008 < g_ph;
    assign _2027 = _2012 & _2026;
    assign _1980 = ~ _1978;
    assign _1981 = g_hoff & _1980;
    assign _2064 = _1981 ? _2063 : _2027;
    assign _5453 = ~ g_hoff;
    assign _1973 = _1498[7:7];
    assign _1972 = _1498[6:6];
    assign _1971 = _1498[5:5];
    assign _1970 = _1498[4:4];
    assign _1969 = _1498[3:3];
    assign _1968 = _1498[2:2];
    assign _1967 = _1498[1:1];
    assign _203 = pins_hn;
    always @(posedge _339) begin
        if (_337)
            _1498 <= _1345;
        else
            _1498 <= _203;
    end
    assign _1966 = _1498[0:0];
    always @* begin
        case (_1931)
        0:
            _1974 <= _1966;
        1:
            _1974 <= _1967;
        2:
            _1974 <= _1968;
        3:
            _1974 <= _1969;
        4:
            _1974 <= _1970;
        5:
            _1974 <= _1971;
        6:
            _1974 <= _1972;
        default:
            _1974 <= _1973;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1977 <= _1129;
        else
            _1977 <= _1974;
    end
    assign _1978 = _1977 == _1943;
    assign _5450 = _1952 & _1950;
    assign _5451 = _5450 & _1955;
    assign _5452 = _5451 ? _1978 : g_hoff;
    assign _2111 = _1991[15:1];
    assign _2112 = { _1129,
                     _2111 };
    assign _2114 = _2112 + _1646;
    always @(posedge _339) begin
        if (_337)
            _2117 <= _1236;
        else
            _2117 <= _2114;
    end
    assign _2118 = g_ph < _2117;
    assign _2119 = ~ _2118;
    assign _5413 = g_ph - _6607;
    assign _5410 = g_ph + _6607;
    assign _5411 = _2129 ? _5410 : g_ph;
    assign _5414 = _2123 ? _5413 : _5411;
    assign _5416 = _1958 ? _1236 : _5414;
    assign _5418 = _5416 + _6607;
    assign _5393 = _5389 == _1196;
    assign _5385 = { gnd,
                     _1991 };
    always @(posedge _339) begin
        if (_337)
            _5388 <= _1196;
        else
            _5388 <= _5385;
    end
    assign _5379 = { gnd,
                     _1991 };
    assign _5381 = _5379 - _4734;
    always @(posedge _339) begin
        if (_337)
            _5384 <= _1196;
        else
            _5384 <= _5381;
    end
    assign _5357 = _275[0:0];
    assign _5358 = ~ _5357;
    assign _5353 = _1393[4:0];
    assign _5355 = _5353 == _2914;
    assign _5350 = _1393[5:5];
    assign _5352 = _5350 == _1129;
    assign _5356 = _5352 & _5355;
    assign _5359 = _5356 & _5358;
    assign _5360 = _5359 ? _1323 : _5349;
    assign _5361 = _3890 ? _5360 : _5349;
    assign _204 = _5361;
    always @(posedge _339) begin
        if (_337)
            _5349 <= _1345;
        else
            _5349 <= _204;
    end
    assign _5397 = { gnd,
                     _5349 };
    assign _5399 = _5398[7:0];
    assign _5400 = _5395 ? _5399 : _5370;
    assign _5401 = _5367 ? _5400 : _5370;
    assign _5403 = _3711 ? _1345 : _5401;
    assign _205 = _5403;
    always @(posedge _339) begin
        if (_337)
            _5370 <= _1345;
        else
            _5370 <= _205;
    end
    assign _5396 = { gnd,
                     _5370 };
    assign _5398 = _5396 + _5397;
    assign _5404 = _5398[8:8];
    assign _5405 = _5395 ? _5404 : g_extra_0;
    assign _5406 = _5367 ? _5405 : g_extra_0;
    assign _5408 = _3711 ? _1129 : _5406;
    assign _206 = _5408;
    always @(posedge _339) begin
        if (_337)
            g_extra_0 <= _1129;
        else
            g_extra_0 <= _206;
    end
    assign _5389 = g_extra_0 ? _5388 : _5384;
    assign _5375 = { gnd,
                     g_ph };
    assign _5390 = _5375 == _5389;
    assign _2125 = _2108 < g_ph;
    assign _2126 = ~ _2125;
    assign _2124 = g_ph < _2108;
    assign _2127 = _1979 ? _2126 : _2124;
    assign _2128 = _2102 & _2127;
    assign _2129 = _2128 & g_hoff;
    assign _5373 = ~ _2129;
    assign _5372 = ~ _2123;
    assign _5374 = _5372 & _5373;
    assign _5391 = _5374 & _5390;
    assign _5394 = _1958 ? _5393 : _5391;
    assign _5371 = ~ _1927;
    assign _5395 = _5371 & _5394;
    assign _5420 = _5395 ? _1236 : _5418;
    assign _5366 = ~ _1927;
    assign _5363 = _1952 & _1950;
    assign _5362 = _1921 | _675;
    assign _5364 = _5362 | _5363;
    assign _5365 = _5364 | _2259;
    assign _5367 = _5365 & _5366;
    assign _5421 = _5367 ? _5420 : g_ph;
    assign _5423 = _3711 ? _1236 : _5421;
    assign _207 = _5423;
    always @(posedge _339) begin
        if (_337)
            g_ph <= _1236;
        else
            g_ph <= _207;
    end
    assign _5431 = _275[0:0];
    assign _5432 = ~ _5431;
    assign _5427 = _1393[4:0];
    assign _5429 = _5427 == _2902;
    assign _5424 = _1393[5:5];
    assign _5426 = _5424 == _1129;
    assign _5430 = _5426 & _5429;
    assign _5433 = _5430 & _5432;
    assign _5434 = _5433 ? _1323 : _1990;
    assign _5435 = _3890 ? _5434 : _1990;
    assign _208 = _5435;
    always @(posedge _339) begin
        if (_337)
            _1990 <= _1345;
        else
            _1990 <= _208;
    end
    assign _5443 = _275[0:0];
    assign _5444 = ~ _5443;
    assign _5439 = _1393[4:0];
    assign _5441 = _5439 == _2908;
    assign _5436 = _1393[5:5];
    assign _5438 = _5436 == _1129;
    assign _5442 = _5438 & _5441;
    assign _5445 = _5442 & _5444;
    assign _5446 = _5445 ? _1323 : _1987;
    assign _5447 = _3890 ? _5446 : _1987;
    assign _209 = _5447;
    always @(posedge _339) begin
        if (_337)
            _1987 <= _1345;
        else
            _1987 <= _209;
    end
    assign _1991 = { _1987,
                     _1990 };
    assign _2104 = _1991[15:1];
    assign _2105 = { _1129,
                     _2104 };
    always @(posedge _339) begin
        if (_337)
            _2108 <= _1236;
        else
            _2108 <= _2105;
    end
    assign _2109 = _2108 < g_ph;
    assign _2120 = _1979 ? _2119 : _2109;
    assign _5448 = _2120 | _2127;
    assign _5449 = _2102 & _5448;
    assign _5454 = _5449 ? _5453 : _5452;
    assign _5456 = _3711 ? _1129 : _5454;
    assign _210 = _5456;
    always @(posedge _339) begin
        if (_337)
            g_hoff <= _1129;
        else
            g_hoff <= _210;
    end
    assign _1965 = ~ g_hoff;
    assign _1979 = _1965 & _1978;
    assign _2101 = _1979 ? _2100 : _2064;
    assign _675 = g_mode_0 == _1395;
    assign _1960 = _1921 | _675;
    assign _1959 = _1950 & _1955;
    assign _1961 = _1959 & _1960;
    assign _2102 = _1961 & _2101;
    assign _2121 = _2102 & _2120;
    assign _2123 = _2121 & _2122;
    assign _2263 = ~ _2123;
    assign _2265 = _2263 & _2264;
    assign _2268 = _2265 & _2267;
    assign _1953 = _1924[4:3];
    assign _1955 = _1953 == _1337;
    assign _1956 = ~ _1955;
    assign _1957 = _1952 | _1956;
    assign _1949 = ~ _1927;
    always @(posedge _339) begin
        if (_337)
            _1946 <= _1129;
        else
            _1946 <= _1943;
    end
    assign _1939 = _366[7:7];
    assign _1938 = _366[6:6];
    assign _1937 = _366[5:5];
    assign _1936 = _366[4:4];
    assign _1935 = _366[3:3];
    assign _1934 = _366[2:2];
    assign _1933 = _366[1:1];
    assign _1932 = _366[0:0];
    assign _5464 = _275[0:0];
    assign _5465 = ~ _5464;
    assign _5460 = _1393[4:0];
    assign _5462 = _5460 == _2926;
    assign _5457 = _1393[5:5];
    assign _5459 = _5457 == _1129;
    assign _5463 = _5459 & _5462;
    assign _5466 = _5463 & _5465;
    assign _5467 = _5466 ? _1323 : _1930;
    assign _5468 = _3890 ? _5467 : _1930;
    assign _211 = _5468;
    always @(posedge _339) begin
        if (_337)
            _1930 <= _1345;
        else
            _1930 <= _211;
    end
    assign _1931 = _1930[5:3];
    always @* begin
        case (_1931)
        0:
            _1940 <= _1932;
        1:
            _1940 <= _1933;
        2:
            _1940 <= _1934;
        3:
            _1940 <= _1935;
        4:
            _1940 <= _1936;
        5:
            _1940 <= _1937;
        6:
            _1940 <= _1938;
        default:
            _1940 <= _1939;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1943 <= _1129;
        else
            _1943 <= _1940;
    end
    assign _1947 = _1943 ^ _1946;
    assign _1948 = _1925 & _1947;
    assign _1950 = _1948 & _1949;
    assign _1958 = _1950 & _1957;
    assign _2269 = _1958 ? vdd : _2268;
    assign _1927 = _1924[1:1];
    assign _2270 = _1927 ? _2191 : _2269;
    assign _2261 = ~ _1925;
    assign _5707 = ~ _2334;
    assign _2487 = f_pkt_tx_req0 | _2486;
    assign _5539 = _1855 == _1337;
    assign _5540 = f_rmw_go & _5539;
    assign _5536 = ~ _5515;
    assign _5537 = f_pkt_gh & _5536;
    assign _5541 = _5537 | _5540;
    assign _5543 = _5541 ? _1129 : _2524;
    assign _1444 = ~ f_sweeping;
    assign _5494 = 12'b000000000001;
    assign _5495 = _5478 + _5494;
    assign _5496 = _5493 ? _5495 : _5484;
    assign _5497 = _3798 ? _5496 : _5484;
    assign _5483 = _5481 + _5494;
    assign _5484 = _5475 ? _5483 : _5478;
    assign _5498 = _3793 ? _5497 : _5484;
    assign _212 = _5498;
    always @(posedge _339) begin
        if (_337)
            _5478 <= _1352;
        else
            _5478 <= _212;
    end
    assign _5502 = _5493 ? _5478 : _5501;
    assign _5503 = _3798 ? _5502 : _5501;
    assign _5479 = _1393[15:8];
    assign _5480 = { _5479,
                     _1323 };
    assign _5481 = _5480[11:0];
    assign _5499 = _1393[11:0];
    assign _5500 = _1418 ? _5499 : _1431;
    assign _5501 = _5475 ? _5481 : _5500;
    assign _5504 = _3793 ? _5503 : _5501;
    assign _213 = _5504;
    always @(posedge _339) begin
        if (_337)
            _1431 <= _1352;
        else
            _1431 <= _213;
    end
    assign _1432 = { gnd,
                     _1431 };
    assign _1438 = _1432 < _1437;
    assign _1439 = _1428 & _1438;
    assign _5510 = _5493 ? _1129 : _5508;
    assign _5511 = _3798 ? _5510 : _5508;
    assign _5506 = _1418 ? _3683 : _1428;
    assign _5508 = _5475 ? _1129 : _5506;
    assign _5512 = _3793 ? _5511 : _5508;
    assign _214 = _5512;
    always @(posedge _339) begin
        if (_337)
            _1428 <= _1129;
        else
            _1428 <= _214;
    end
    assign _5516 = _1445 ? _1428 : _5515;
    assign _215 = _5516;
    always @(posedge _339) begin
        if (_337)
            _5515 <= _1129;
        else
            _5515 <= _215;
    end
    assign _5517 = ~ _5515;
    assign _5518 = f_pkt_gh & _5517;
    assign _216 = _5518;
    always @(posedge _339) begin
        if (_337)
            _2854 <= _1129;
        else
            _2854 <= _216;
    end
    assign _5519 = _2524 | _2854;
    assign _217 = _5519;
    assign _1440 = _217 | _1439;
    assign _1441 = _1425 & _1440;
    assign _1442 = ~ _1441;
    assign _5523 = _1299 ? _1129 : _5521;
    assign _5524 = _3798 ? _5523 : _5521;
    assign _5521 = _5475 ? _3683 : _5491;
    assign _5525 = _3793 ? _5524 : _5521;
    assign _218 = _5525;
    always @(posedge _339) begin
        if (_337)
            _5491 <= _1129;
        else
            _5491 <= _218;
    end
    assign _5492 = ~ _5491;
    assign _5487 = _1307 == _3454;
    assign _5485 = _1299 & _1304;
    assign _5488 = _5485 & _5487;
    assign _5493 = _5488 & _5492;
    assign _5532 = _5493 ? _3683 : _5530;
    assign _5533 = _3798 ? _5532 : _5530;
    assign _1417 = _1307 == _3454;
    assign _1418 = _1306 & _1417;
    assign _5528 = _1418 ? _3683 : _1129;
    assign _5474 = _1307 == _3454;
    assign _5470 = _1297 == _1337;
    assign _5471 = _1294 & _5470;
    assign _5472 = _5471 & _1304;
    assign _5475 = _5472 & _5474;
    assign _5530 = _5475 ? _3683 : _5528;
    assign _5534 = _3793 ? _5533 : _5530;
    assign _219 = _5534;
    always @(posedge _339) begin
        if (_337)
            _1425 <= _1129;
        else
            _1425 <= _219;
    end
    assign _1443 = _1425 & _1442;
    assign _1445 = _1443 & _1444;
    assign _5545 = _1445 ? _3683 : _5543;
    assign _5547 = f_spec_we ? _1129 : _5545;
    assign _220 = _5547;
    always @(posedge _339) begin
        if (_337)
            _2524 <= _1129;
        else
            _2524 <= _220;
    end
    assign _2519 = f_pkt_tx_req1 | _2512;
    assign _2520 = ~ _2519;
    assign _2516 = f_pkt_tx_req0 | _2486;
    assign _2517 = ~ _2516;
    assign _2518 = _2465 & _2517;
    assign _2521 = _2518 & _2520;
    assign f_pkt_gh = _2521 & _2524;
    assign _5687 = f_pkt_gh & _5515;
    assign _5685 = f_pkt_g1 & _2512;
    assign _5679 = f_pkt_wr0 ? _1129 : f_pkt_wv0;
    assign _2511 = _1788 & _1455;
    assign _2512 = _2511 & f_pkt_wv1;
    assign _1884 = f_pkt_addr1 < _1437;
    assign _1885 = ~ _1884;
    assign _1879 = { gnd,
                     _1863 };
    assign _5555 = _275[1:1];
    assign _5556 = ~ _5555;
    assign _5551 = _1393[4:0];
    assign _5553 = _5551 == _3046;
    assign _5548 = _1393[5:5];
    assign _5550 = _5548 == _3683;
    assign _5554 = _5550 & _5553;
    assign _5557 = _5554 & _5556;
    assign _5558 = _5557 ? _1323 : _1875;
    assign _5559 = _3890 ? _5558 : _1875;
    assign _221 = _5559;
    always @(posedge _339) begin
        if (_337)
            _1875 <= _1345;
        else
            _1875 <= _221;
    end
    assign _5567 = _275[1:1];
    assign _5568 = ~ _5567;
    assign _5563 = _1393[4:0];
    assign _5565 = _5563 == _3052;
    assign _5560 = _1393[5:5];
    assign _5562 = _5560 == _3683;
    assign _5566 = _5562 & _5565;
    assign _5569 = _5566 & _5568;
    assign _5570 = _5569 ? _1323 : _1872;
    assign _5571 = _3890 ? _5570 : _1872;
    assign _222 = _5571;
    always @(posedge _339) begin
        if (_337)
            _1872 <= _1345;
        else
            _1872 <= _222;
    end
    assign _1876 = { _1872,
                     _1875 };
    assign _1877 = _1876[11:0];
    assign _1878 = { gnd,
                     _1877 };
    assign f_pkt_addr1 = _1878 + _1879;
    assign _1881 = f_pkt_addr1[12:12];
    assign _1882 = ~ _1881;
    assign _5579 = _275[1:1];
    assign _5580 = ~ _5579;
    assign _5575 = _1393[4:0];
    assign _5577 = _5575 == _3058;
    assign _5572 = _1393[5:5];
    assign _5574 = _5572 == _3683;
    assign _5578 = _5574 & _5577;
    assign _5581 = _5578 & _5580;
    assign _5582 = _5581 ? _1323 : _1866;
    assign _5583 = _3890 ? _5582 : _1866;
    assign _223 = _5583;
    always @(posedge _339) begin
        if (_337)
            _1866 <= _1345;
        else
            _1866 <= _223;
    end
    assign _1867 = { _1787,
                     _1866 };
    assign _1868 = _1867[11:0];
    assign _5597 = _1863 + _5494;
    assign _5594 = _1863 + _5494;
    assign _5592 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5595 = _5592 ? _5594 : _1863;
    assign _1857 = _1855 == _1336;
    assign f_pkt_wr1 = f_rmw_go & _1857;
    assign _5585 = f_pkt_wr1 ? _1129 : f_pkt_wv1;
    assign _5587 = f_pkt_acc1 ? _3683 : _5585;
    assign _5589 = f_spec_we ? _1129 : _5587;
    assign _224 = _5589;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wv1 <= _1129;
        else
            f_pkt_wv1 <= _224;
    end
    assign _1836 = ~ f_pkt_wv1;
    assign _1859 = _1836 | f_pkt_wr1;
    assign _1831 = _1788 & _1455;
    assign _1825 = ~ _1781;
    assign _1819 = g_bitpos_0 + _3418;
    assign _1814 = ~ _1739;
    assign g_tx_bit_0 = _1804 & _1812;
    assign _1815 = g_tx_bit_0 & _1814;
    assign _1816 = _1815 & g_data_left_0;
    assign _1817 = _1775 | _1816;
    assign _1820 = _1817 ? _1819 : g_bitpos_0;
    assign _1822 = _1820 == _1137;
    assign _1823 = ~ _1822;
    assign _1784 = _1783 & _1455;
    assign _1824 = _1784 & _1823;
    assign _1826 = _1824 & _1825;
    always @(posedge _339) begin
        if (_337)
            _1829 <= _1129;
        else
            _1829 <= _1826;
    end
    assign _1780 = g_bitpos_0 == _3454;
    assign _1781 = _1775 & _1780;
    assign _1830 = _1781 | _1829;
    assign f_pkt_push1 = _1830 & _1831;
    assign _1860 = f_pkt_push1 & _1859;
    assign f_pkt_acc1 = _1860 & _1886;
    assign _5598 = f_pkt_acc1 ? _5597 : _5595;
    assign _5600 = _5591 ? _1352 : _5598;
    assign _225 = _5600;
    always @(posedge _339) begin
        if (_337)
            _1863 <= _1352;
        else
            _1863 <= _225;
    end
    assign _1869 = _1863 < _1868;
    assign _1883 = _1869 & _1882;
    assign _1886 = _1883 & _1885;
    assign _5607 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5609 = _5591 ? _1129 : _5607;
    assign _5611 = _5606 ? _1129 : _5609;
    assign _226 = _5611;
    always @(posedge _339) begin
        if (_337)
            _2507 <= _1129;
        else
            _2507 <= _226;
    end
    assign _2508 = ~ _2507;
    assign _2503 = ~ _2502;
    assign _5613 = _5591 ? _3683 : _2496;
    assign _5615 = _5606 ? _1129 : _5613;
    assign _227 = _5615;
    always @(posedge _339) begin
        if (_337)
            _2496 <= _1129;
        else
            _2496 <= _227;
    end
    assign _2492 = ~ _1455;
    assign _2493 = _1788 & _2492;
    assign _2497 = _2493 & _2496;
    assign _2499 = _2497 & _2498;
    assign _2504 = _2499 & _2503;
    assign _2509 = _2504 & _2508;
    assign f_pkt_tx_req1 = _2509 & _1886;
    assign _2513 = f_pkt_tx_req1 | _2512;
    assign _2332 = f_pkt_addr0 < _1437;
    assign _2333 = ~ _2332;
    assign _2327 = { gnd,
                     _2311 };
    assign _5623 = _275[0:0];
    assign _5624 = ~ _5623;
    assign _5619 = _1393[4:0];
    assign _5621 = _5619 == _3046;
    assign _5616 = _1393[5:5];
    assign _5618 = _5616 == _1129;
    assign _5622 = _5618 & _5621;
    assign _5625 = _5622 & _5624;
    assign _5626 = _5625 ? _1323 : _2323;
    assign _5627 = _3890 ? _5626 : _2323;
    assign _228 = _5627;
    always @(posedge _339) begin
        if (_337)
            _2323 <= _1345;
        else
            _2323 <= _228;
    end
    assign _5635 = _275[0:0];
    assign _5636 = ~ _5635;
    assign _5631 = _1393[4:0];
    assign _5633 = _5631 == _3052;
    assign _5628 = _1393[5:5];
    assign _5630 = _5628 == _1129;
    assign _5634 = _5630 & _5633;
    assign _5637 = _5634 & _5636;
    assign _5638 = _5637 ? _1323 : _2320;
    assign _5639 = _3890 ? _5638 : _2320;
    assign _229 = _5639;
    always @(posedge _339) begin
        if (_337)
            _2320 <= _1345;
        else
            _2320 <= _229;
    end
    assign _2324 = { _2320,
                     _2323 };
    assign _2325 = _2324[11:0];
    assign _2326 = { gnd,
                     _2325 };
    assign f_pkt_addr0 = _2326 + _2327;
    assign _2329 = f_pkt_addr0[12:12];
    assign _2330 = ~ _2329;
    assign _5647 = _275[0:0];
    assign _5648 = ~ _5647;
    assign _5643 = _1393[4:0];
    assign _5645 = _5643 == _3058;
    assign _5640 = _1393[5:5];
    assign _5642 = _5640 == _1129;
    assign _5646 = _5642 & _5645;
    assign _5649 = _5646 & _5648;
    assign _5650 = _5649 ? _1323 : _2314;
    assign _5651 = _3890 ? _5650 : _2314;
    assign _230 = _5651;
    always @(posedge _339) begin
        if (_337)
            _2314 <= _1345;
        else
            _2314 <= _230;
    end
    assign _2315 = { _2254,
                     _2314 };
    assign _2316 = _2315[11:0];
    assign _5659 = _2311 + _5494;
    assign _5656 = _2311 + _5494;
    assign _5654 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5657 = _5654 ? _5656 : _2311;
    assign _5660 = f_pkt_acc0 ? _5659 : _5657;
    assign _5662 = _5653 ? _1352 : _5660;
    assign _231 = _5662;
    always @(posedge _339) begin
        if (_337)
            _2311 <= _1352;
        else
            _2311 <= _231;
    end
    assign _2317 = _2311 < _2316;
    assign _2331 = _2317 & _2330;
    assign _2334 = _2331 & _2333;
    assign _2482 = ~ _2481;
    assign _2477 = ~ _2476;
    assign _2472 = _1952 | _1921;
    assign _5670 = _5653 ? _3683 : _2470;
    assign _5672 = _5668 ? _1129 : _5670;
    assign _232 = _5672;
    always @(posedge _339) begin
        if (_337)
            _2470 <= _1129;
        else
            _2470 <= _232;
    end
    assign _2466 = ~ _1925;
    assign _2467 = _2255 & _2466;
    assign _2471 = _2467 & _2470;
    assign _2473 = _2471 & _2472;
    assign _2478 = _2473 & _2477;
    assign _2483 = _2478 & _2482;
    assign f_pkt_tx_req0 = _2483 & _2334;
    assign _2489 = f_pkt_tx_req0 | _2486;
    assign _2490 = ~ _2489;
    assign _2491 = _2465 & _2490;
    assign f_pkt_g1 = _2491 & _2513;
    assign _5675 = f_pkt_g1 ? _1336 : _1337;
    assign _5677 = f_pkt_g0 ? _2580 : _5675;
    assign _233 = _5677;
    always @(posedge _339) begin
        if (_337)
            _1855 <= _2580;
        else
            _1855 <= _233;
    end
    assign _2305 = _1855 == _2580;
    assign _1851 = ~ _1850;
    assign f_rmw_go = _1839 & _1851;
    assign f_pkt_wr0 = f_rmw_go & _2305;
    assign _2303 = ~ f_pkt_wv0;
    assign _2307 = _2303 | f_pkt_wr0;
    assign _2298 = _2255 & _1925;
    assign f_pkt_push0 = _2297 & _2298;
    assign _2308 = f_pkt_push0 & _2307;
    assign f_pkt_acc0 = _2308 & _2334;
    assign _5681 = f_pkt_acc0 ? _3683 : _5679;
    assign _5683 = f_spec_we ? _1129 : _5681;
    assign _234 = _5683;
    always @(posedge _339) begin
        if (_337)
            f_pkt_wv0 <= _1129;
        else
            f_pkt_wv0 <= _234;
    end
    assign _2485 = _2255 & _1925;
    assign _2486 = _2485 & f_pkt_wv0;
    assign _5684 = f_pkt_g0 & _2486;
    assign _5686 = _5684 | _5685;
    assign _5688 = _5686 | _5687;
    assign _5690 = f_spec_we ? _1129 : _5688;
    assign _235 = _5690;
    always @(posedge _339) begin
        if (_337)
            _1839 <= _1129;
        else
            _1839 <= _235;
    end
    assign _2464 = ~ _1839;
    assign _1841 = f_beat < _3436;
    assign f_fetch_rd = f_in_fetch & _1841;
    assign _1843 = f_fetch_rd | f_sweeping;
    assign _1850 = _1843 | f_store_we;
    assign _2463 = ~ _1850;
    assign _2465 = _2463 & _2464;
    assign f_pkt_g0 = _2465 & _2487;
    assign _5691 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5693 = _5653 ? _1129 : _5691;
    assign _5695 = _5668 ? _1129 : _5693;
    assign _236 = _5695;
    always @(posedge _339) begin
        if (_337)
            _2481 <= _1129;
        else
            _2481 <= _236;
    end
    assign _5700 = _2481 ? _3683 : _2476;
    assign _5696 = ~ _1925;
    assign _5697 = _2255 & _5696;
    assign _5698 = _5697 & _3657;
    assign _5702 = _5698 ? _1129 : _5700;
    assign _5653 = _277 == _3418;
    assign _5704 = _5653 ? _1129 : _5702;
    assign _5666 = _277 == _3436;
    assign _5664 = _277 == _3424;
    assign _5667 = _5664 | _5666;
    assign _5668 = _5667 | _2575;
    assign _5706 = _5668 ? _1129 : _5704;
    assign _237 = _5706;
    always @(posedge _339) begin
        if (_337)
            _2476 <= _1129;
        else
            _2476 <= _237;
    end
    assign _5708 = _2476 | _5707;
    assign _238 = _5708;
    assign _2256 = ~ _1925;
    assign _5716 = _275[0:0];
    assign _5717 = ~ _5716;
    assign _5712 = _1393[4:0];
    assign _5714 = _5712 == _3064;
    assign _5709 = _1393[5:5];
    assign _5711 = _5709 == _1129;
    assign _5715 = _5711 & _5714;
    assign _5718 = _5715 & _5717;
    assign _5719 = _5718 ? _1323 : _2254;
    assign _5720 = _3890 ? _5719 : _2254;
    assign _239 = _5720;
    always @(posedge _339) begin
        if (_337)
            _2254 <= _1345;
        else
            _2254 <= _239;
    end
    assign _2255 = _2254[7:7];
    assign _2257 = _2255 & _2256;
    assign _1952 = g_mode_0 == _1336;
    assign _2258 = _1952 & _2257;
    assign _2259 = _2258 & _238;
    assign _2260 = _1921 | _2259;
    assign _2262 = _2260 & _2261;
    assign _2271 = _2262 & _2270;
    assign _3651 = _2271 & _3650;
    assign _3657 = _3651 & _3656;
    assign _3661 = _3657 & _3660;
    assign _3678 = _3661 | _3677;
    assign _3643 = _3639 == _1337;
    assign _3641 = _3639 == _1336;
    assign _3644 = _3641 | _3643;
    assign _5721 = _2579 & _3644;
    assign _5722 = _5721 | _3678;
    assign _240 = _5722;
    assign _5724 = _240 & _5723;
    assign _5727 = _5724 ? _5726 : _4388;
    assign _241 = _5727;
    always @(posedge _339) begin
        if (_337)
            _4388 <= _2902;
        else
            _4388 <= _241;
    end
    always @* begin
        case (_4388)
        0:
            _4593 <= _4406;
        1:
            _4593 <= _4412;
        2:
            _4593 <= _4418;
        3:
            _4593 <= _4424;
        4:
            _4593 <= _4430;
        5:
            _4593 <= _4436;
        6:
            _4593 <= _4442;
        7:
            _4593 <= _4448;
        8:
            _4593 <= _4454;
        9:
            _4593 <= _4460;
        10:
            _4593 <= _4466;
        11:
            _4593 <= _4472;
        12:
            _4593 <= _4478;
        13:
            _4593 <= _4484;
        14:
            _4593 <= _4490;
        15:
            _4593 <= _4496;
        16:
            _4593 <= _4502;
        17:
            _4593 <= _4508;
        18:
            _4593 <= _4514;
        19:
            _4593 <= _4520;
        20:
            _4593 <= _4526;
        21:
            _4593 <= _4532;
        22:
            _4593 <= _4538;
        23:
            _4593 <= _4544;
        24:
            _4593 <= _4550;
        25:
            _4593 <= _4556;
        26:
            _4593 <= _4562;
        27:
            _4593 <= _4568;
        28:
            _4593 <= _4574;
        29:
            _4593 <= _4580;
        30:
            _4593 <= _4586;
        default:
            _4593 <= _4592;
        endcase
    end
    assign _4648 = ~ _1455;
    assign _4649 = _1788 & _4648;
    assign _4650 = _4649 ? _156 : _4593;
    assign _242 = _2502;
    assign _3670 = ~ _242;
    assign _3668 = ~ _1455;
    assign _3669 = _1788 & _3668;
    assign _3671 = _3669 ? _3670 : _658;
    assign _4652 = _3671 ? _1343 : _4650;
    assign _1915 = g_byte_0[7:1];
    assign _1916 = { _1913,
                     _1915 };
    assign _1895 = g_byte_0[6:0];
    assign _1914 = { _1895,
                     _1913 };
    assign _1917 = _1894 ? _1916 : _1914;
    assign _5732 = _1775 ? _1917 : _5731;
    assign _5733 = _1762 ? _5732 : _5731;
    assign _5734 = _1740 ? _5733 : _5731;
    assign _5735 = _3780 ? _5731 : _5734;
    assign _5728 = g_data_left_0 ? _4653 : g_byte_0;
    assign _5729 = _1739 ? g_byte_0 : _5728;
    assign _5730 = _1812 ? _5729 : g_byte_0;
    assign _5731 = _1804 ? _5730 : g_byte_0;
    assign _5736 = _1726 ? _5735 : _5731;
    assign _243 = _5736;
    always @(posedge _339) begin
        if (_337)
            g_byte_0 <= _1345;
        else
            g_byte_0 <= _243;
    end
    assign _4653 = _3666 ? _4652 : g_byte_0;
    assign _4654 = _4653[0:0];
    assign _4662 = { _4654,
                     _4655,
                     _4656,
                     _4657,
                     _4658,
                     _4659,
                     _4660,
                     _4661 };
    assign _1894 = _1454[5:5];
    assign _4663 = _1894 ? _4653 : _4662;
    assign _4664 = _4663[0:0];
    assign _5744 = g_bitpos_0 + _3418;
    assign _1771 = _1770[5:0];
    assign _1767 = g_cnt_0[5:0];
    assign _1772 = _1767 < _1771;
    assign _1773 = ~ _1772;
    assign _1763 = g_cnt_0[15:6];
    assign _1765 = _1763 == _1141;
    assign _1766 = ~ _1765;
    assign _1774 = _1766 | _1773;
    assign _1775 = _1762 & _1774;
    assign _5745 = _1775 ? _5744 : _5742;
    assign _5746 = _1762 ? _5745 : _5742;
    assign _5747 = _1740 ? _5746 : _5742;
    assign _5748 = _3780 ? _5742 : _5747;
    assign _5738 = g_bitpos_0 + _3418;
    assign _5739 = g_data_left_0 ? _5738 : g_bitpos_0;
    assign _5740 = _1739 ? g_bitpos_0 : _5739;
    assign _5741 = _1812 ? _5740 : g_bitpos_0;
    assign _5742 = _1804 ? _5741 : g_bitpos_0;
    assign _5749 = _1726 ? _5748 : _5742;
    assign _5751 = _3750 ? _1137 : _5749;
    assign _244 = _5751;
    always @(posedge _339) begin
        if (_337)
            g_bitpos_0 <= _1137;
        else
            g_bitpos_0 <= _244;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4672 <= _4664;
        1:
            _4672 <= _4665;
        2:
            _4672 <= _4666;
        3:
            _4672 <= _4667;
        4:
            _4672 <= _4668;
        5:
            _4672 <= _4669;
        6:
            _4672 <= _4670;
        default:
            _4672 <= _4671;
        endcase
    end
    assign _4161 = _1454[7:7];
    assign _5762 = _275[1:1];
    assign _5763 = ~ _5762;
    assign _5758 = _1393[4:0];
    assign _5760 = _5758 == _2974;
    assign _5755 = _1393[5:5];
    assign _5757 = _5755 == _3683;
    assign _5761 = _5757 & _5760;
    assign _5764 = _5761 & _5763;
    assign _5765 = _5764 ? _1323 : _5754;
    assign _5766 = _3890 ? _5765 : _5754;
    assign _245 = _5766;
    always @(posedge _339) begin
        if (_337)
            _5754 <= _1345;
        else
            _5754 <= _245;
    end
    assign _5777 = _275[1:1];
    assign _5778 = ~ _5777;
    assign _5773 = _1393[4:0];
    assign _5775 = _5773 == _2980;
    assign _5770 = _1393[5:5];
    assign _5772 = _5770 == _3683;
    assign _5776 = _5772 & _5775;
    assign _5779 = _5776 & _5778;
    assign _5780 = _5779 ? _1323 : _5769;
    assign _5781 = _3890 ? _5780 : _5769;
    assign _246 = _5781;
    always @(posedge _339) begin
        if (_337)
            _5769 <= _1345;
        else
            _5769 <= _246;
    end
    assign _5792 = _275[1:1];
    assign _5793 = ~ _5792;
    assign _5788 = _1393[4:0];
    assign _5790 = _5788 == _2986;
    assign _5785 = _1393[5:5];
    assign _5787 = _5785 == _3683;
    assign _5791 = _5787 & _5790;
    assign _5794 = _5791 & _5793;
    assign _5795 = _5794 ? _1323 : _5784;
    assign _5796 = _3890 ? _5795 : _5784;
    assign _247 = _5796;
    always @(posedge _339) begin
        if (_337)
            _5784 <= _1345;
        else
            _5784 <= _247;
    end
    assign _5807 = _275[1:1];
    assign _5808 = ~ _5807;
    assign _5803 = _1393[4:0];
    assign _5805 = _5803 == _2992;
    assign _5800 = _1393[5:5];
    assign _5802 = _5800 == _3683;
    assign _5806 = _5802 & _5805;
    assign _5809 = _5806 & _5808;
    assign _5810 = _5809 ? _1323 : _5799;
    assign _5811 = _3890 ? _5810 : _5799;
    assign _248 = _5811;
    always @(posedge _339) begin
        if (_337)
            _5799 <= _1345;
        else
            _5799 <= _248;
    end
    assign _5972 = { _5799,
                     _5784,
                     _5769,
                     _5754 };
    assign _5965 = g_crc_0[30:0];
    assign _5967 = { _5965,
                     _1129 };
    assign _5958 = g_crc_0[31:31];
    assign _5959 = _1913 ^ _5958;
    assign _5961 = _5959 ? _5938 : _1312;
    assign _5955 = g_crc_0[30:0];
    assign _5957 = { _5955,
                     _1129 };
    assign _5962 = _5957 ^ _5961;
    assign _5819 = _275[1:1];
    assign _5820 = ~ _5819;
    assign _5815 = _1393[4:0];
    assign _5817 = _5815 == _3034;
    assign _5812 = _1393[5:5];
    assign _5814 = _5812 == _3683;
    assign _5818 = _5814 & _5817;
    assign _5821 = _5818 & _5820;
    assign _5822 = _5821 ? _1323 : _4835;
    assign _5823 = _3890 ? _5822 : _4835;
    assign _249 = _5823;
    always @(posedge _339) begin
        if (_337)
            _4835 <= _1345;
        else
            _4835 <= _249;
    end
    assign _4836 = _4835[5:0];
    assign _5951 = g_cnt_0[5:0];
    assign _5952 = _5951 < _4836;
    assign _5953 = ~ _5952;
    assign _5946 = g_cnt_0[15:6];
    assign _5948 = _5946 == _1141;
    assign _5949 = ~ _5948;
    assign _5831 = _275[1:1];
    assign _5832 = ~ _5831;
    assign _5827 = _1393[4:0];
    assign _5829 = _5827 == _2944;
    assign _5824 = _1393[5:5];
    assign _5826 = _5824 == _3683;
    assign _5830 = _5826 & _5829;
    assign _5833 = _5830 & _5832;
    assign _5834 = _5833 ? _1323 : _1770;
    assign _5835 = _3890 ? _5834 : _1770;
    assign _250 = _5835;
    always @(posedge _339) begin
        if (_337)
            _1770 <= _1345;
        else
            _1770 <= _250;
    end
    assign _4067 = _1770[6:6];
    assign _5945 = ~ _4067;
    assign _5950 = _5945 | _5949;
    assign _5954 = _5950 | _5953;
    assign _5963 = _5954 ? _5962 : _5944;
    assign _1741 = _1726 & _1740;
    assign _1762 = _1741 & g_data_left_0;
    assign _5964 = _1762 ? _5963 : _5944;
    assign _5846 = _275[1:1];
    assign _5847 = ~ _5846;
    assign _5842 = _1393[4:0];
    assign _5844 = _5842 == _2938;
    assign _5839 = _1393[5:5];
    assign _5841 = _5839 == _3683;
    assign _5845 = _5841 & _5844;
    assign _5848 = _5845 & _5847;
    assign _5849 = _5848 ? _1323 : _5838;
    assign _5850 = _3890 ? _5849 : _5838;
    assign _251 = _5850;
    always @(posedge _339) begin
        if (_337)
            _5838 <= _1345;
        else
            _5838 <= _251;
    end
    assign _5865 = _5838[5:0];
    assign _5860 = g_left_0 - _4180;
    assign _5861 = _4156 ? _5860 : _5858;
    assign _5862 = _1740 ? _5861 : _5858;
    assign _5863 = _3780 ? _5858 : _5862;
    assign _5854 = g_left_0 - _4180;
    assign _5855 = g_data_left_0 ? g_left_0 : _5854;
    assign _5856 = _1739 ? g_left_0 : _5855;
    assign _5857 = _1812 ? _5856 : g_left_0;
    assign _5858 = _1804 ? _5857 : g_left_0;
    assign _5864 = _1726 ? _5863 : _5858;
    assign _5866 = _5852 ? _5865 : _5864;
    assign _5868 = _3750 ? _2824 : _5866;
    assign _252 = _5868;
    always @(posedge _339) begin
        if (_337)
            g_left_0 <= _2824;
        else
            g_left_0 <= _252;
    end
    assign _1810 = g_left_0 == _2824;
    assign _1811 = ~ _1810;
    assign _4154 = ~ g_data_left_0;
    assign _4153 = _1726 & _1740;
    assign _4155 = _4153 & _4154;
    assign _4156 = _4155 & _1811;
    assign _5968 = _4156 ? _5967 : _5964;
    assign _1740 = ~ _1739;
    assign _5969 = _1740 ? _5968 : _5944;
    assign _5970 = _3780 ? _5944 : _5969;
    assign _5879 = _275[1:1];
    assign _5880 = ~ _5879;
    assign _5875 = _1393[4:0];
    assign _5877 = _5875 == _2950;
    assign _5872 = _1393[5:5];
    assign _5874 = _5872 == _3683;
    assign _5878 = _5874 & _5877;
    assign _5881 = _5878 & _5880;
    assign _5882 = _5881 ? _1323 : _5871;
    assign _5883 = _3890 ? _5882 : _5871;
    assign _253 = _5883;
    always @(posedge _339) begin
        if (_337)
            _5871 <= _1345;
        else
            _5871 <= _253;
    end
    assign _5894 = _275[1:1];
    assign _5895 = ~ _5894;
    assign _5890 = _1393[4:0];
    assign _5892 = _5890 == _2956;
    assign _5887 = _1393[5:5];
    assign _5889 = _5887 == _3683;
    assign _5893 = _5889 & _5892;
    assign _5896 = _5893 & _5895;
    assign _5897 = _5896 ? _1323 : _5886;
    assign _5898 = _3890 ? _5897 : _5886;
    assign _254 = _5898;
    always @(posedge _339) begin
        if (_337)
            _5886 <= _1345;
        else
            _5886 <= _254;
    end
    assign _5909 = _275[1:1];
    assign _5910 = ~ _5909;
    assign _5905 = _1393[4:0];
    assign _5907 = _5905 == _2962;
    assign _5902 = _1393[5:5];
    assign _5904 = _5902 == _3683;
    assign _5908 = _5904 & _5907;
    assign _5911 = _5908 & _5910;
    assign _5912 = _5911 ? _1323 : _5901;
    assign _5913 = _3890 ? _5912 : _5901;
    assign _255 = _5913;
    always @(posedge _339) begin
        if (_337)
            _5901 <= _1345;
        else
            _5901 <= _255;
    end
    assign _5924 = _275[1:1];
    assign _5925 = ~ _5924;
    assign _5920 = _1393[4:0];
    assign _5922 = _5920 == _2968;
    assign _5917 = _1393[5:5];
    assign _5919 = _5917 == _3683;
    assign _5923 = _5919 & _5922;
    assign _5926 = _5923 & _5925;
    assign _5927 = _5926 ? _1323 : _5916;
    assign _5928 = _3890 ? _5927 : _5916;
    assign _256 = _5928;
    always @(posedge _339) begin
        if (_337)
            _5916 <= _1345;
        else
            _5916 <= _256;
    end
    assign _5938 = { _5916,
                     _5901,
                     _5886,
                     _5871 };
    assign _5935 = g_crc_0[31:31];
    assign _5936 = _4674 ^ _5935;
    assign _5939 = _5936 ? _5938 : _1312;
    assign _5932 = g_crc_0[30:0];
    assign _5934 = { _5932,
                     _1129 };
    assign _5940 = _5934 ^ _5939;
    assign _5929 = g_crc_0[30:0];
    assign _5931 = { _5929,
                     _1129 };
    assign _5941 = g_data_left_0 ? _5940 : _5931;
    assign _5942 = _1739 ? g_crc_0 : _5941;
    assign _5943 = _1812 ? _5942 : g_crc_0;
    assign _5944 = _1804 ? _5943 : g_crc_0;
    assign _5971 = _1726 ? _5970 : _5944;
    assign _5973 = _3750 ? _5972 : _5971;
    assign _5975 = _3519 ? _1312 : _5973;
    assign _257 = _5975;
    always @(posedge _339) begin
        if (_337)
            g_crc_0 <= _1312;
        else
            g_crc_0 <= _257;
    end
    assign _4160 = g_crc_0[31:31];
    assign _4162 = _4160 ^ _4161;
    assign _4673 = g_data_left_0 ? _4672 : _4162;
    assign _4674 = _1739 ? _3777 : _4673;
    assign _5976 = _1812 ? _4674 : g_last_0;
    assign _5977 = _1804 ? _5976 : g_last_0;
    assign _5979 = _1726 ? _5978 : _5977;
    assign _5981 = _3750 ? _3683 : _5979;
    assign _258 = _5981;
    always @(posedge _339) begin
        if (_337)
            g_last_0 <= vdd;
        else
            g_last_0 <= _258;
    end
    assign _3776 = ~ g_last_0;
    assign _3773 = _1730 == _1336;
    assign _3777 = _3773 ? _3776 : gnd;
    assign _5983 = _1483 == _1336;
    assign _5984 = _5983 ? _1473 : g_prev_0;
    assign _5985 = _1726 ? _5984 : g_prev_0;
    assign _5987 = _3750 ? _3683 : _5985;
    assign _259 = _5987;
    always @(posedge _339) begin
        if (_337)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _259;
    end
    assign _1912 = _1473 == g_prev_0;
    assign _5988 = _1635 ? _1473 : _1908;
    assign _5989 = _1726 ? _1908 : _5988;
    assign _260 = _5989;
    always @(posedge _339) begin
        if (_337)
            _1908 <= _1129;
        else
            _1908 <= _260;
    end
    assign _1904 = ~ _1635;
    assign _5991 = _1635 ? _3683 : _1902;
    assign _5993 = _1726 ? _1129 : _5991;
    assign _5995 = _3750 ? _1129 : _5993;
    assign _261 = _5995;
    always @(posedge _339) begin
        if (_337)
            _1902 <= _1129;
        else
            _1902 <= _261;
    end
    assign _1898 = ~ _1457;
    assign _1899 = _1485 & _1898;
    assign _1903 = _1899 & _1902;
    assign _1905 = _1903 & _1904;
    assign _1909 = _1905 ? _1908 : _1473;
    assign _1897 = _1483 == _1336;
    assign _1913 = _1897 ? _1912 : _1909;
    assign _3778 = _1913 == _3777;
    assign _3779 = ~ _3778;
    assign _3780 = _1739 & _3779;
    assign _6006 = _3780 ? _6001 : _6005;
    assign _5997 = g_cnt_0 + _6607;
    assign _5998 = g_data_left_0 ? _5997 : g_cnt_0;
    assign _5999 = _1739 ? g_cnt_0 : _5998;
    assign _6000 = _1812 ? _5999 : g_cnt_0;
    assign _6001 = _1804 ? _6000 : g_cnt_0;
    assign _6007 = _1726 ? _6006 : _6001;
    assign _6009 = _3750 ? _1236 : _6007;
    assign _262 = _6009;
    always @(posedge _339) begin
        if (_337)
            g_cnt_0 <= _1236;
        else
            g_cnt_0 <= _262;
    end
    assign g_data_left_0 = g_cnt_0 < _1760;
    assign _1805 = _1739 | g_data_left_0;
    assign _1812 = _1805 | _1811;
    assign _6026 = _1812 ? _6025 : g_run_0;
    assign _6027 = _1804 ? _6026 : g_run_0;
    assign _6045 = _1726 ? _6044 : _6027;
    assign _6047 = _3750 ? _1137 : _6045;
    assign _263 = _6047;
    always @(posedge _339) begin
        if (_337)
            g_run_0 <= _1137;
        else
            g_run_0 <= _263;
    end
    assign _1738 = g_run_0 == _1737;
    assign _6055 = _275[1:1];
    assign _6056 = ~ _6055;
    assign _6051 = _1393[4:0];
    assign _6053 = _6051 == _2932;
    assign _6048 = _1393[5:5];
    assign _6050 = _6048 == _3683;
    assign _6054 = _6050 & _6053;
    assign _6057 = _6054 & _6056;
    assign _6058 = _6057 ? _1323 : _1729;
    assign _6059 = _3890 ? _6058 : _1729;
    assign _264 = _6059;
    always @(posedge _339) begin
        if (_337)
            _1729 <= _1345;
        else
            _1729 <= _264;
    end
    assign _1730 = _1729[1:0];
    assign _1732 = _1730 == _2580;
    assign _1733 = ~ _1732;
    assign _1739 = _1733 & _1738;
    assign _3662 = ~ _1739;
    assign _3663 = _3662 & g_data_left_0;
    assign _3666 = _3663 & _3665;
    assign _1722 = ~ _1716;
    assign _1723 = _1719 & _1722;
    always @(posedge _339) begin
        if (_337)
            _1719 <= _1129;
        else
            _1719 <= _1716;
    end
    assign _1720 = ~ _1719;
    assign _1712 = _366[7:7];
    assign _1711 = _366[6:6];
    assign _1710 = _366[5:5];
    assign _1709 = _366[4:4];
    assign _1708 = _366[3:3];
    assign _1707 = _366[2:2];
    assign _1706 = _366[1:1];
    assign _1705 = _366[0:0];
    assign _1704 = _1460[2:0];
    always @* begin
        case (_1704)
        0:
            _1713 <= _1705;
        1:
            _1713 <= _1706;
        2:
            _1713 <= _1707;
        3:
            _1713 <= _1708;
        4:
            _1713 <= _1709;
        5:
            _1713 <= _1710;
        6:
            _1713 <= _1711;
        default:
            _1713 <= _1712;
        endcase
    end
    always @(posedge _339) begin
        if (_337)
            _1716 <= _1129;
        else
            _1716 <= _1713;
    end
    assign _1721 = _1716 & _1720;
    assign _1703 = _1454[2:2];
    assign _1724 = _1703 ? _1723 : _1721;
    assign _1800 = g_ph_0 == _1236;
    assign _1658 = _1641 < g_ph_0;
    assign _1659 = ~ _1658;
    assign _1657 = g_ph_0 < _1641;
    assign _1660 = _1512 ? _1659 : _1657;
    assign _1661 = _1635 & _1660;
    assign _1662 = _1661 & g_hoff_0;
    assign _1797 = ~ _1662;
    assign _1796 = ~ _1656;
    assign _1798 = _1796 & _1797;
    assign _1801 = _1798 & _1800;
    assign _1802 = _1488 ? vdd : _1801;
    assign _1803 = _1457 ? _1724 : _1802;
    assign _1794 = ~ _1455;
    assign _1793 = _1451 | _1792;
    assign _1795 = _1793 & _1794;
    assign _1804 = _1795 & _1803;
    assign _3667 = _1804 & _3666;
    assign _3673 = _3667 & _3672;
    assign _6060 = ~ _1455;
    assign _6061 = _1788 & _6060;
    assign _6062 = _6061 & _3673;
    assign _6066 = _6062 ? _1129 : _6064;
    assign _5591 = _277 == _3442;
    assign _6068 = _5591 ? _1129 : _6066;
    assign _5604 = _277 == _3436;
    assign _5602 = _277 == _3448;
    assign _5605 = _5602 | _5604;
    assign _5606 = _5605 | _2575;
    assign _6070 = _5606 ? _1129 : _6068;
    assign _265 = _6070;
    always @(posedge _339) begin
        if (_337)
            _2502 <= _1129;
        else
            _2502 <= _265;
    end
    assign _6072 = _2502 | _6071;
    assign _266 = _6072;
    assign _1789 = ~ _1455;
    assign _6080 = _275[1:1];
    assign _6081 = ~ _6080;
    assign _6076 = _1393[4:0];
    assign _6078 = _6076 == _3064;
    assign _6073 = _1393[5:5];
    assign _6075 = _6073 == _3683;
    assign _6079 = _6075 & _6078;
    assign _6082 = _6079 & _6081;
    assign _6083 = _6082 ? _1323 : _1787;
    assign _6084 = _3890 ? _6083 : _1787;
    assign _267 = _6084;
    always @(posedge _339) begin
        if (_337)
            _1787 <= _1345;
        else
            _1787 <= _267;
    end
    assign _1788 = _1787[7:7];
    assign _1790 = _1788 & _1789;
    assign _1791 = _1482 & _1790;
    assign _1792 = _1791 & _266;
    assign _4717 = _1482 & _1480;
    assign _4716 = _1451 | _689;
    assign _4718 = _4716 | _4717;
    assign _4719 = _4718 | _1792;
    assign _4721 = _4719 & _4720;
    assign _6097 = _4721 ? _6096 : g_ph_0;
    assign _6099 = _3750 ? _1236 : _6097;
    assign _268 = _6099;
    always @(posedge _339) begin
        if (_337)
            g_ph_0 <= _1236;
        else
            g_ph_0 <= _268;
    end
    assign _6107 = _275[1:1];
    assign _6108 = ~ _6107;
    assign _6103 = _1393[4:0];
    assign _6105 = _6103 == _2902;
    assign _6100 = _1393[5:5];
    assign _6102 = _6100 == _3683;
    assign _6106 = _6102 & _6105;
    assign _6109 = _6106 & _6108;
    assign _6110 = _6109 ? _1323 : _1523;
    assign _6111 = _3890 ? _6110 : _1523;
    assign _269 = _6111;
    always @(posedge _339) begin
        if (_337)
            _1523 <= _1345;
        else
            _1523 <= _269;
    end
    assign _6119 = _275[1:1];
    assign _6120 = ~ _6119;
    assign _6115 = _1393[4:0];
    assign _6117 = _6115 == _2908;
    assign _6112 = _1393[5:5];
    assign _6114 = _6112 == _3683;
    assign _6118 = _6114 & _6117;
    assign _6121 = _6118 & _6120;
    assign _6122 = _6121 ? _1323 : _1520;
    assign _6123 = _3890 ? _6122 : _1520;
    assign _270 = _6123;
    always @(posedge _339) begin
        if (_337)
            _1520 <= _1345;
        else
            _1520 <= _270;
    end
    assign _1524 = { _1520,
                     _1523 };
    assign _1637 = _1524[15:1];
    assign _1638 = { _1129,
                     _1637 };
    always @(posedge _339) begin
        if (_337)
            _1641 <= _1236;
        else
            _1641 <= _1638;
    end
    assign _1642 = _1641 < g_ph_0;
    assign _1653 = _1512 ? _1652 : _1642;
    assign _6124 = _1653 | _1660;
    assign _6125 = _1635 & _6124;
    assign _6130 = _6125 ? _6129 : _6128;
    assign _6132 = _3750 ? _1129 : _6130;
    assign _271 = _6132;
    always @(posedge _339) begin
        if (_337)
            g_hoff_0 <= _1129;
        else
            g_hoff_0 <= _271;
    end
    assign _1495 = ~ g_hoff_0;
    assign _1512 = _1495 & _1511;
    assign _1634 = _1512 ? _1633 : _1597;
    assign _689 = g_mode == _1395;
    assign _1490 = _1451 | _689;
    assign _1489 = _1480 & _1485;
    assign _1491 = _1489 & _1490;
    assign _1635 = _1491 & _1634;
    assign _1654 = _1635 & _1653;
    assign _1656 = _1654 & _1655;
    assign _1699 = _1656 ? _1698 : _1680;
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
    assign _6140 = _275[1:1];
    assign _6141 = ~ _6140;
    assign _6136 = _1393[4:0];
    assign _6138 = _6136 == _2926;
    assign _6133 = _1393[5:5];
    assign _6135 = _6133 == _3683;
    assign _6139 = _6135 & _6138;
    assign _6142 = _6139 & _6141;
    assign _6143 = _6142 ? _1323 : _1460;
    assign _6144 = _3890 ? _6143 : _1460;
    assign _272 = _6144;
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
    assign _1702 = _1488 ? _1701 : _1699;
    assign _1457 = _1454[1:1];
    assign _1725 = _1457 ? _1724 : _1702;
    assign _6152 = _275[1:1];
    assign _6153 = ~ _6152;
    assign _6148 = _1393[4:0];
    assign _6150 = _6148 == _2920;
    assign _6145 = _1393[5:5];
    assign _6147 = _6145 == _3683;
    assign _6151 = _6147 & _6150;
    assign _6154 = _6151 & _6153;
    assign _6155 = _6154 ? _1323 : _1454;
    assign _6156 = _3890 ? _6155 : _1454;
    assign _273 = _6156;
    always @(posedge _339) begin
        if (_337)
            _1454 <= _1345;
        else
            _1454 <= _273;
    end
    assign _1455 = _1454[0:0];
    assign _1451 = g_mode == _1337;
    assign _1456 = _1451 & _1455;
    assign _1726 = _1456 & _1725;
    assign _6218 = _1726 ? _6217 : _6166;
    assign _1783 = _277 == _3448;
    assign _6220 = _1783 ? _2580 : _6218;
    assign _5852 = _277 == _3454;
    assign _6227 = _5852 ? _6226 : _6220;
    assign _3750 = _277 == _3442;
    assign _6234 = _3750 ? _6233 : _6227;
    assign _3518 = _277 == _3436;
    assign _3519 = _3518 | _2575;
    assign _6236 = _3519 ? _2580 : _6234;
    assign _274 = _6236;
    always @(posedge _339) begin
        if (_337)
            g_mode <= _2580;
        else
            g_mode <= _274;
    end
    assign _1482 = g_mode == _1336;
    assign _2498 = _1482 | _1451;
    assign _6237 = { _2498,
                     _2472 };
    assign _275 = _6237;
    assign _6245 = _275[0:0];
    assign _6246 = ~ _6245;
    assign _6241 = _1393[4:0];
    assign _6243 = _6241 == _2920;
    assign _6238 = _1393[5:5];
    assign _6240 = _6238 == _1129;
    assign _6244 = _6240 & _6243;
    assign _6247 = _6244 & _6246;
    assign _6248 = _6247 ? _1323 : _1924;
    assign _3889 = _1307 == _3448;
    assign _3890 = _1306 & _3889;
    assign _6249 = _3890 ? _6248 : _1924;
    assign _276 = _6249;
    always @(posedge _339) begin
        if (_337)
            _1924 <= _1345;
        else
            _1924 <= _276;
    end
    assign _1925 = _1924[0:0];
    assign _3712 = ~ _1925;
    assign _3713 = _1921 & _3712;
    assign _3715 = _3713 & _3714;
    assign _3717 = _3715 & _3716;
    assign _3721 = _3717 & _3720;
    assign _3722 = _3721 & _2192;
    assign _3725 = _3722 & _3724;
    assign _6263 = _3725 ? _2580 : _6261;
    assign _6315 = _2193 ? _6314 : _6263;
    assign _2250 = _277 == _3424;
    assign _6317 = _2250 ? _2580 : _6315;
    assign _5139 = _277 == _3430;
    assign _6324 = _5139 ? _6323 : _6317;
    assign _3711 = _277 == _3418;
    assign _6331 = _3711 ? _6330 : _6324;
    assign _2616 = _774[90:88];
    assign _2615 = _768[90:88];
    assign _2614 = _762[90:88];
    assign _2613 = _362[90:88];
    always @* begin
        case (f_winner)
        0:
            _2617 <= _2613;
        1:
            _2617 <= _2614;
        2:
            _2617 <= _2615;
        default:
            _2617 <= _2616;
        endcase
    end
    assign _2609 = _774[87:87];
    assign _2608 = _768[87:87];
    assign _2607 = _762[87:87];
    assign _2606 = _362[87:87];
    always @* begin
        case (f_winner)
        0:
            _2610 <= _2606;
        1:
            _2610 <= _2607;
        2:
            _2610 <= _2608;
        default:
            _2610 <= _2609;
        endcase
    end
    assign _6250 = ~ _2610;
    assign _6251 = _1253 & _6250;
    assign _6253 = _6251 ? _2617 : _1137;
    assign _277 = _6253;
    assign _3476 = _277 == _3436;
    assign _3477 = _3476 | _2575;
    assign _6333 = _3477 ? _2580 : _6331;
    assign _278 = _6333;
    always @(posedge _339) begin
        if (_337)
            g_mode_0 <= _2580;
        else
            g_mode_0 <= _278;
    end
    assign _1921 = g_mode_0 == _1337;
    assign _1926 = _1921 & _1925;
    assign _2193 = _1926 & _2192;
    assign _2208 = _2193 & _2207;
    assign _2229 = _2208 & g_data_left;
    assign _2242 = _2229 & _2241;
    assign _2248 = _2242 & _2247;
    assign _2297 = _2248 | _2296;
    assign _3469 = _2297 & _3468;
    assign _4361 = _3469 | _3512;
    assign _6336 = _1323[5:0];
    assign _6335 = _3607 == _2450;
    assign _6337 = _6335 ? _6336 : _1256;
    assign _6338 = _3605 ? _6337 : _1256;
    assign _279 = _6338;
    always @(posedge _339) begin
        if (_337)
            _1256 <= _2824;
        else
            _1256 <= _279;
    end
    assign _3470 = _1256[3:3];
    assign _4362 = _3470 & _4361;
    assign _280 = _4362;
    assign _4397 = _280 | _4396;
    assign _4399 = _4397 & _4398;
    assign _6339 = _4399 ^ _5724;
    assign _6345 = _6339 ? _6344 : _281;
    always @(posedge _339) begin
        if (_337)
            _6348 <= _2824;
        else
            _6348 <= _6345;
    end
    assign _281 = _6348;
    assign _658 = _281 == _2824;
    assign _6350 = _658 ? _1343 : _4593;
    assign _3638 = _757[28:27];
    assign _3636 = _774[95:94];
    assign _3635 = _768[95:94];
    assign _3634 = _762[95:94];
    assign _3633 = _362[95:94];
    always @* begin
        case (f_winner)
        0:
            _3637 <= _3633;
        1:
            _3637 <= _3634;
        2:
            _3637 <= _3635;
        default:
            _3637 <= _3636;
        endcase
    end
    assign _3639 = _2578 ? _3638 : _3637;
    always @* begin
        case (_3639)
        0:
            _6362 <= _651;
        1:
            _6362 <= _6350;
        2:
            _6362 <= _6359;
        default:
            _6362 <= _6361;
        endcase
    end
    assign _6363 = _2579 ? _6362 : _651;
    assign _282 = _6363;
    always @(posedge _339) begin
        if (_337)
            _651 <= _1345;
        else
            _651 <= _282;
    end
    assign _652 = _651[0:0];
    assign _6374 = 8'b00001000;
    assign _6373 = 8'b00000111;
    assign _6372 = _646 - _3498;
    assign _6369 = _757[30:29];
    assign _774 = _361[511:400];
    assign _6367 = _774[99:98];
    assign _768 = _361[399:288];
    assign _6366 = _768[99:98];
    assign _6365 = _762[99:98];
    assign _6364 = _362[99:98];
    always @* begin
        case (f_winner)
        0:
            _6368 <= _6364;
        1:
            _6368 <= _6365;
        2:
            _6368 <= _6366;
        default:
            _6368 <= _6367;
        endcase
    end
    assign _6370 = _2578 ? _6369 : _6368;
    always @* begin
        case (_6370)
        0:
            _6375 <= _646;
        1:
            _6375 <= _6372;
        2:
            _6375 <= _6373;
        default:
            _6375 <= _6374;
        endcase
    end
    assign _6376 = _2579 ? _6375 : _646;
    assign _283 = _6376;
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
    assign _606 = _602 + _3418;
    assign _6391 = _602 + _3418;
    assign _6387 = _602 == _3454;
    assign _6388 = ~ _6387;
    assign _6385 = _382[0:0];
    assign _6389 = _6385 & _6388;
    assign _6392 = _6389 ? _6391 : _602;
    assign _6382 = _382[0:0];
    assign _6383 = ~ _6382;
    assign _6381 = f_chg_now[0:0];
    assign _6384 = _6381 & _6383;
    assign _6394 = _6384 ? _3418 : _6392;
    assign _6378 = _346 == _1337;
    assign _6380 = _6378 ? _1137 : _602;
    assign _6377 = _346 == _1336;
    assign _6395 = _6377 ? _6394 : _6380;
    assign _284 = _6395;
    always @(posedge _339) begin
        if (_337)
            _602 <= _1137;
        else
            _602 <= _284;
    end
    assign _604 = _602 == _3454;
    assign _607 = _604 ? _602 : _606;
    assign _597 = _382[0:0];
    assign _598 = ~ _597;
    assign _596 = f_chg_now[0:0];
    assign _599 = _596 & _598;
    assign _609 = _599 ? _3418 : _607;
    assign _593 = f_changed_all[0:0];
    assign _594 = f_in_fetch & _593;
    assign _610 = _594 ? _609 : _1137;
    assign _845 = _815[0:0];
    assign _847 = _845 ? _610 : _1137;
    assign _585 = _581 + _3418;
    assign _6410 = _581 + _3418;
    assign _6406 = _581 == _3454;
    assign _6407 = ~ _6406;
    assign _6404 = _382[1:1];
    assign _6408 = _6404 & _6407;
    assign _6411 = _6408 ? _6410 : _581;
    assign _6401 = _382[1:1];
    assign _6402 = ~ _6401;
    assign _6400 = f_chg_now[1:1];
    assign _6403 = _6400 & _6402;
    assign _6413 = _6403 ? _3418 : _6411;
    assign _6397 = _346 == _1337;
    assign _6399 = _6397 ? _1137 : _581;
    assign _6396 = _346 == _1336;
    assign _6414 = _6396 ? _6413 : _6399;
    assign _285 = _6414;
    always @(posedge _339) begin
        if (_337)
            _581 <= _1137;
        else
            _581 <= _285;
    end
    assign _583 = _581 == _3454;
    assign _586 = _583 ? _581 : _585;
    assign _576 = _382[1:1];
    assign _577 = ~ _576;
    assign _575 = f_chg_now[1:1];
    assign _578 = _575 & _577;
    assign _588 = _578 ? _3418 : _586;
    assign _572 = f_changed_all[1:1];
    assign _573 = f_in_fetch & _572;
    assign _589 = _573 ? _588 : _1137;
    assign _842 = _815[1:1];
    assign _844 = _842 ? _589 : _1137;
    assign _848 = _844 < _847;
    assign _849 = _848 ? _847 : _844;
    assign _562 = _558 + _3418;
    assign _6429 = _558 + _3418;
    assign _6425 = _558 == _3454;
    assign _6426 = ~ _6425;
    assign _6423 = _382[2:2];
    assign _6427 = _6423 & _6426;
    assign _6430 = _6427 ? _6429 : _558;
    assign _6420 = _382[2:2];
    assign _6421 = ~ _6420;
    assign _6419 = f_chg_now[2:2];
    assign _6422 = _6419 & _6421;
    assign _6432 = _6422 ? _3418 : _6430;
    assign _6416 = _346 == _1337;
    assign _6418 = _6416 ? _1137 : _558;
    assign _6415 = _346 == _1336;
    assign _6433 = _6415 ? _6432 : _6418;
    assign _286 = _6433;
    always @(posedge _339) begin
        if (_337)
            _558 <= _1137;
        else
            _558 <= _286;
    end
    assign _560 = _558 == _3454;
    assign _563 = _560 ? _558 : _562;
    assign _553 = _382[2:2];
    assign _554 = ~ _553;
    assign _552 = f_chg_now[2:2];
    assign _555 = _552 & _554;
    assign _565 = _555 ? _3418 : _563;
    assign _549 = f_changed_all[2:2];
    assign _550 = f_in_fetch & _549;
    assign _566 = _550 ? _565 : _1137;
    assign _837 = _815[2:2];
    assign _839 = _837 ? _566 : _1137;
    assign _541 = _537 + _3418;
    assign _6448 = _537 + _3418;
    assign _6444 = _537 == _3454;
    assign _6445 = ~ _6444;
    assign _6442 = _382[3:3];
    assign _6446 = _6442 & _6445;
    assign _6449 = _6446 ? _6448 : _537;
    assign _6439 = _382[3:3];
    assign _6440 = ~ _6439;
    assign _6438 = f_chg_now[3:3];
    assign _6441 = _6438 & _6440;
    assign _6451 = _6441 ? _3418 : _6449;
    assign _6435 = _346 == _1337;
    assign _6437 = _6435 ? _1137 : _537;
    assign _6434 = _346 == _1336;
    assign _6452 = _6434 ? _6451 : _6437;
    assign _287 = _6452;
    always @(posedge _339) begin
        if (_337)
            _537 <= _1137;
        else
            _537 <= _287;
    end
    assign _539 = _537 == _3454;
    assign _542 = _539 ? _537 : _541;
    assign _532 = _382[3:3];
    assign _533 = ~ _532;
    assign _531 = f_chg_now[3:3];
    assign _534 = _531 & _533;
    assign _544 = _534 ? _3418 : _542;
    assign _528 = f_changed_all[3:3];
    assign _529 = f_in_fetch & _528;
    assign _545 = _529 ? _544 : _1137;
    assign _834 = _815[3:3];
    assign _836 = _834 ? _545 : _1137;
    assign _840 = _836 < _839;
    assign _841 = _840 ? _839 : _836;
    assign _850 = _841 < _849;
    assign _851 = _850 ? _849 : _841;
    assign _516 = _512 + _3418;
    assign _6467 = _512 + _3418;
    assign _6463 = _512 == _3454;
    assign _6464 = ~ _6463;
    assign _6461 = _382[4:4];
    assign _6465 = _6461 & _6464;
    assign _6468 = _6465 ? _6467 : _512;
    assign _6458 = _382[4:4];
    assign _6459 = ~ _6458;
    assign _6457 = f_chg_now[4:4];
    assign _6460 = _6457 & _6459;
    assign _6470 = _6460 ? _3418 : _6468;
    assign _6454 = _346 == _1337;
    assign _6456 = _6454 ? _1137 : _512;
    assign _6453 = _346 == _1336;
    assign _6471 = _6453 ? _6470 : _6456;
    assign _288 = _6471;
    always @(posedge _339) begin
        if (_337)
            _512 <= _1137;
        else
            _512 <= _288;
    end
    assign _514 = _512 == _3454;
    assign _517 = _514 ? _512 : _516;
    assign _507 = _382[4:4];
    assign _508 = ~ _507;
    assign _506 = f_chg_now[4:4];
    assign _509 = _506 & _508;
    assign _519 = _509 ? _3418 : _517;
    assign _503 = f_changed_all[4:4];
    assign _504 = f_in_fetch & _503;
    assign _520 = _504 ? _519 : _1137;
    assign _827 = _815[4:4];
    assign _829 = _827 ? _520 : _1137;
    assign _495 = _491 + _3418;
    assign _6486 = _491 + _3418;
    assign _6482 = _491 == _3454;
    assign _6483 = ~ _6482;
    assign _6480 = _382[5:5];
    assign _6484 = _6480 & _6483;
    assign _6487 = _6484 ? _6486 : _491;
    assign _6477 = _382[5:5];
    assign _6478 = ~ _6477;
    assign _6476 = f_chg_now[5:5];
    assign _6479 = _6476 & _6478;
    assign _6489 = _6479 ? _3418 : _6487;
    assign _6473 = _346 == _1337;
    assign _6475 = _6473 ? _1137 : _491;
    assign _6472 = _346 == _1336;
    assign _6490 = _6472 ? _6489 : _6475;
    assign _289 = _6490;
    always @(posedge _339) begin
        if (_337)
            _491 <= _1137;
        else
            _491 <= _289;
    end
    assign _493 = _491 == _3454;
    assign _496 = _493 ? _491 : _495;
    assign _486 = _382[5:5];
    assign _487 = ~ _486;
    assign _485 = f_chg_now[5:5];
    assign _488 = _485 & _487;
    assign _498 = _488 ? _3418 : _496;
    assign _482 = f_changed_all[5:5];
    assign _483 = f_in_fetch & _482;
    assign _499 = _483 ? _498 : _1137;
    assign _824 = _815[5:5];
    assign _826 = _824 ? _499 : _1137;
    assign _830 = _826 < _829;
    assign _831 = _830 ? _829 : _826;
    assign _472 = _468 + _3418;
    assign _6505 = _468 + _3418;
    assign _6501 = _468 == _3454;
    assign _6502 = ~ _6501;
    assign _6499 = _382[6:6];
    assign _6503 = _6499 & _6502;
    assign _6506 = _6503 ? _6505 : _468;
    assign _6496 = _382[6:6];
    assign _6497 = ~ _6496;
    assign _6495 = f_chg_now[6:6];
    assign _6498 = _6495 & _6497;
    assign _6508 = _6498 ? _3418 : _6506;
    assign _6492 = _346 == _1337;
    assign _6494 = _6492 ? _1137 : _468;
    assign _6491 = _346 == _1336;
    assign _6509 = _6491 ? _6508 : _6494;
    assign _290 = _6509;
    always @(posedge _339) begin
        if (_337)
            _468 <= _1137;
        else
            _468 <= _290;
    end
    assign _470 = _468 == _3454;
    assign _473 = _470 ? _468 : _472;
    assign _463 = _382[6:6];
    assign _464 = ~ _463;
    assign _462 = f_chg_now[6:6];
    assign _465 = _462 & _464;
    assign _475 = _465 ? _3418 : _473;
    assign _459 = f_changed_all[6:6];
    assign _460 = f_in_fetch & _459;
    assign _476 = _460 ? _475 : _1137;
    assign _819 = _815[6:6];
    assign _821 = _819 ? _476 : _1137;
    assign _451 = _447 + _3418;
    assign _6524 = _447 + _3418;
    assign _6520 = _447 == _3454;
    assign _6521 = ~ _6520;
    assign _6518 = _382[7:7];
    assign _6522 = _6518 & _6521;
    assign _6525 = _6522 ? _6524 : _447;
    assign _6515 = _382[7:7];
    assign _6516 = ~ _6515;
    assign _6514 = f_chg_now[7:7];
    assign _6517 = _6514 & _6516;
    assign _6527 = _6517 ? _3418 : _6525;
    assign _6511 = _346 == _1337;
    assign _6513 = _6511 ? _1137 : _447;
    assign _6510 = _346 == _1336;
    assign _6528 = _6510 ? _6527 : _6513;
    assign _291 = _6528;
    always @(posedge _339) begin
        if (_337)
            _447 <= _1137;
        else
            _447 <= _291;
    end
    assign _449 = _447 == _3454;
    assign _452 = _449 ? _447 : _451;
    assign _442 = _382[7:7];
    assign _443 = ~ _442;
    assign _441 = f_chg_now[7:7];
    assign _444 = _441 & _443;
    assign _454 = _444 ? _3418 : _452;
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
    assign _6531 = f_beat == _3418;
    assign _6532 = _6531 ? _312 : _360;
    assign _6529 = _346 == _1336;
    assign _6533 = _6529 ? _6532 : _360;
    assign _292 = _6533;
    always @(posedge _339) begin
        if (_337)
            _360 <= _1411;
        else
            _360 <= _292;
    end
    assign _427 = f_beat == _3418;
    assign _428 = f_in_fetch & _427;
    assign _429 = _428 ? _312 : _360;
    assign _6536 = f_beat == _3424;
    assign _6537 = _6536 ? _312 : _357;
    assign _6534 = _346 == _1336;
    assign _6538 = _6534 ? _6537 : _357;
    assign _293 = _6538;
    always @(posedge _339) begin
        if (_337)
            _357 <= _1411;
        else
            _357 <= _293;
    end
    assign _423 = f_beat == _3424;
    assign _424 = f_in_fetch & _423;
    assign _425 = _424 ? _312 : _357;
    assign _6541 = f_beat == _3430;
    assign _6542 = _6541 ? _312 : _354;
    assign _6539 = _346 == _1336;
    assign _6543 = _6539 ? _6542 : _354;
    assign _294 = _6543;
    always @(posedge _339) begin
        if (_337)
            _354 <= _1411;
        else
            _354 <= _294;
    end
    assign _419 = f_beat == _3430;
    assign _420 = f_in_fetch & _419;
    assign _421 = _420 ? _312 : _354;
    assign _415 = f_beat == _3436;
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
    assign _6571 = _403 + _6607;
    assign _6567 = _403 == _1126;
    assign _6568 = ~ _6567;
    assign _6569 = _6565 & _6568;
    assign _6572 = _6569 ? _6571 : _403;
    assign _6551 = _6550[2:2];
    assign _6552 = _2579 & _6551;
    assign _6574 = _6552 ? _1236 : _6572;
    assign _6576 = _2572 ? _1236 : _6574;
    assign _295 = _6576;
    always @(posedge _339) begin
        if (_337)
            _403 <= _1236;
        else
            _403 <= _295;
    end
    assign _6588 = _400 + _6607;
    assign _6584 = _400 == _1126;
    assign _6585 = ~ _6584;
    assign _6563 = 9'b111111111;
    assign _6564 = _6556 == _6563;
    assign _6561 = 6'b111111;
    assign _6560 = _6556[5:0];
    assign _6562 = _6560 == _6561;
    assign _6555 = 9'b000000000;
    assign _6577 = 9'b000000001;
    assign _6578 = _6556 + _6577;
    assign _6580 = _2572 ? _6555 : _6578;
    assign _296 = _6580;
    always @(posedge _339) begin
        if (_337)
            _6556 <= _6555;
        else
            _6556 <= _296;
    end
    assign _6557 = _6556[2:0];
    assign _6559 = _6557 == _3454;
    assign _6553 = _757[63:62];
    always @* begin
        case (_6553)
        0:
            _6565 <= vdd;
        1:
            _6565 <= _6559;
        2:
            _6565 <= _6562;
        default:
            _6565 <= _6564;
        endcase
    end
    assign _6586 = _6565 & _6585;
    assign _6589 = _6586 ? _6588 : _400;
    assign _6581 = _6550[1:1];
    assign _6582 = _2579 & _6581;
    assign _6591 = _6582 ? _1236 : _6589;
    assign _6593 = _2572 ? _1236 : _6591;
    assign _297 = _6593;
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
    assign _6595 = _346 == _1337;
    assign _6597 = _6595 ? _1345 : _382;
    assign _6594 = _346 == _1336;
    assign _6598 = _6594 ? f_changed_all : _6597;
    assign _6600 = _2572 ? _1345 : _6598;
    assign _298 = _6600;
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
    assign f_winner = f_fire0 ? _2580 : _1071;
    always @* begin
        case (f_winner)
        0:
            _6548 <= _6544;
        1:
            _6548 <= _6545;
        2:
            _6548 <= _6546;
        default:
            _6548 <= _6547;
        endcase
    end
    assign _6550 = _2578 ? _6549 : _6548;
    assign _6601 = _6550[0:0];
    assign _2577 = f_beat == _3436;
    assign f_in_fetch = _346 == _1336;
    assign _2578 = f_in_fetch & _2577;
    assign _2579 = _2578 | _1253;
    assign _6602 = _2579 & _6601;
    assign _6611 = _6602 ? _1236 : _6609;
    assign _6613 = _2572 ? _1236 : _6611;
    assign _301 = _6613;
    always @(posedge _339) begin
        if (_337)
            _397 <= _1236;
        else
            _397 <= _301;
    end
    assign _2788 = _757[33:32];
    always @* begin
        case (_2788)
        0:
            _2789 <= _397;
        1:
            _2789 <= _400;
        2:
            _2789 <= _403;
        default:
            _2789 <= _403;
        endcase
    end
    assign _2787 = _757[49:34];
    assign _2790 = _2787 < _2789;
    assign _757 = _361[63:0];
    assign _2785 = _757[31:31];
    assign _2783 = ~ _1253;
    assign _2784 = f_in_eval & _2783;
    assign _2786 = _2784 & _2785;
    assign _2791 = _2786 & _2790;
    assign _2796 = _2791 & _2795;
    assign _2818 = _2796 | f_unexp_now;
    assign f_viol_now = _2818 | f_amb_now;
    assign _6619 = f_viol_now ? _6618 : f_beat;
    assign _6622 = _1253 ? _6621 : _6619;
    assign _6615 = _346 == _1337;
    assign _6623 = _6615 ? _6622 : f_beat;
    assign _6614 = _346 == _1336;
    assign _6626 = _6614 ? _6625 : _6623;
    assign _6628 = _2572 ? _1137 : _6626;
    assign _302 = _6628;
    always @(posedge _339) begin
        if (_337)
            f_beat <= _1137;
        else
            f_beat <= _302;
    end
    assign _6631 = f_beat == _3436;
    assign _6632 = _6631 ? _312 : _351;
    assign _6629 = _346 == _1336;
    assign _6633 = _6629 ? _6632 : _351;
    assign _303 = _6633;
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
    assign _6897 = _1253 ? _6896 : _6894;
    assign _6882 = _346 == _1395;
    assign _6884 = _6882 ? _2580 : _346;
    assign _6880 = _346 == _1337;
    assign _6898 = _6880 ? _6897 : _6884;
    assign _6879 = _346 == _1336;
    assign _6901 = _6879 ? _6900 : _6898;
    assign _6636 = _1323[1:1];
    assign _6635 = _3607 == _2455;
    assign _6637 = _6635 ? _6636 : _1129;
    assign _6638 = _3605 ? _6637 : _1129;
    assign _304 = _6638;
    always @(posedge _339) begin
        if (_337)
            _2575 <= _1129;
        else
            _2575 <= _304;
    end
    assign _6903 = _2575 ? _2580 : _6901;
    assign _6641 = _1323[5:0];
    assign _6640 = _3607 == _2440;
    assign _6642 = _6640 ? _6641 : _2568;
    assign _6643 = _3605 ? _6642 : _2568;
    assign _305 = _6643;
    always @(posedge _339) begin
        if (_337)
            _2568 <= _2824;
        else
            _2568 <= _305;
    end
    assign _2569 = { gnd,
                     _2568 };
    assign _2570 = _2569 < _1435;
    assign _6646 = _1323[5:0];
    assign _6645 = _3607 == _2445;
    assign _6647 = _6645 ? _6646 : _2563;
    assign _6648 = _3605 ? _6647 : _2563;
    assign _306 = _6648;
    always @(posedge _339) begin
        if (_337)
            _2563 <= _2824;
        else
            _2563 <= _306;
    end
    assign gnd = 1'b0;
    assign _2564 = { gnd,
                     _2563 };
    assign _2565 = _2564 < _1435;
    assign _2571 = _2565 & _2570;
    assign _6655 = _6654 ? _1323 : _6651;
    assign _6656 = _3694 ? _6655 : _6651;
    assign _307 = _6656;
    always @(posedge _339) begin
        if (_337)
            _6651 <= _1345;
        else
            _6651 <= _307;
    end
    assign _6663 = _6662 ? _1323 : _6659;
    assign _6664 = _3694 ? _6663 : _6659;
    assign _308 = _6664;
    always @(posedge _339) begin
        if (_337)
            _6659 <= _1345;
        else
            _6659 <= _308;
    end
    assign _6671 = _6670 ? _1323 : _6667;
    assign _6672 = _3694 ? _6671 : _6667;
    assign _309 = _6672;
    always @(posedge _339) begin
        if (_337)
            _6667 <= _1345;
        else
            _6667 <= _309;
    end
    assign _6679 = _6678 ? _1323 : _6675;
    assign _6680 = _3694 ? _6679 : _6675;
    assign _310 = _6680;
    always @(posedge _339) begin
        if (_337)
            _6675 <= _1345;
        else
            _6675 <= _310;
    end
    assign _6868 = { _6675,
                     _6667,
                     _6659,
                     _6651 };
    assign _6866 = 32'b11111111111111111111111111111111;
    assign _6795 = 32'b11101101101110001000001100100000;
    assign _6793 = _6787[31:1];
    assign _6794 = { _1129,
                     _6793 };
    assign _6796 = _6794 ^ _6795;
    assign _6790 = _6787[31:1];
    assign _6791 = { _1129,
                     _6790 };
    assign _6783 = _6777[31:1];
    assign _6784 = { _1129,
                     _6783 };
    assign _6786 = _6784 ^ _6795;
    assign _6780 = _6777[31:1];
    assign _6781 = { _1129,
                     _6780 };
    assign _6773 = _6767[31:1];
    assign _6774 = { _1129,
                     _6773 };
    assign _6776 = _6774 ^ _6795;
    assign _6770 = _6767[31:1];
    assign _6771 = { _1129,
                     _6770 };
    assign _6763 = _6757[31:1];
    assign _6764 = { _1129,
                     _6763 };
    assign _6766 = _6764 ^ _6795;
    assign _6760 = _6757[31:1];
    assign _6761 = { _1129,
                     _6760 };
    assign _6753 = _6747[31:1];
    assign _6754 = { _1129,
                     _6753 };
    assign _6756 = _6754 ^ _6795;
    assign _6750 = _6747[31:1];
    assign _6751 = { _1129,
                     _6750 };
    assign _6743 = _6737[31:1];
    assign _6744 = { _1129,
                     _6743 };
    assign _6746 = _6744 ^ _6795;
    assign _6740 = _6737[31:1];
    assign _6741 = { _1129,
                     _6740 };
    assign _6733 = _6727[31:1];
    assign _6734 = { _1129,
                     _6733 };
    assign _6736 = _6734 ^ _6795;
    assign _6730 = _6727[31:1];
    assign _6731 = { _1129,
                     _6730 };
    assign _6723 = _6717[31:1];
    assign _6724 = { _1129,
                     _6723 };
    assign _6726 = _6724 ^ _6795;
    assign _6720 = _6717[31:1];
    assign _6721 = { _1129,
                     _6720 };
    assign _6714 = _312[127:120];
    assign _6713 = _312[119:112];
    assign _6712 = _312[111:104];
    assign _6711 = _312[103:96];
    assign _6710 = _312[95:88];
    assign _6709 = _312[87:80];
    assign _6708 = _312[79:72];
    assign _6707 = _312[71:64];
    assign _6706 = _312[63:56];
    assign _6705 = _312[55:48];
    assign _6704 = _312[47:40];
    assign _6703 = _312[39:32];
    assign _6702 = _312[31:24];
    assign _6701 = _312[23:16];
    assign _6700 = _312[15:8];
    assign _312 = ram_rec_rdata;
    assign _6699 = _312[7:0];
    assign _6696 = 13'b0000000000001;
    assign _6697 = f_sw_cnt - _6696;
    assign _6698 = _6697[3:0];
    always @* begin
        case (_6698)
        0:
            _6715 <= _6699;
        1:
            _6715 <= _6700;
        2:
            _6715 <= _6701;
        3:
            _6715 <= _6702;
        4:
            _6715 <= _6703;
        5:
            _6715 <= _6704;
        6:
            _6715 <= _6705;
        7:
            _6715 <= _6706;
        8:
            _6715 <= _6707;
        9:
            _6715 <= _6708;
        10:
            _6715 <= _6709;
        11:
            _6715 <= _6710;
        12:
            _6715 <= _6711;
        13:
            _6715 <= _6712;
        14:
            _6715 <= _6713;
        default:
            _6715 <= _6714;
        endcase
    end
    assign _6716 = { _3795,
                     _6715 };
    assign _6693 = f_sw_cnt == _1144;
    assign _6694 = ~ _6693;
    assign _6798 = _6694 ? _6797 : _6691;
    assign _6691 = _6686 ? _6866 : _6689;
    assign _6799 = f_sweeping ? _6798 : _6691;
    assign _313 = _6799;
    always @(posedge _339) begin
        if (_337)
            _6689 <= _6866;
        else
            _6689 <= _313;
    end
    assign _6717 = _6689 ^ _6716;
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
    assign _6778 = _6777[0:0];
    assign _6787 = _6778 ? _6786 : _6781;
    assign _6788 = _6787[0:0];
    assign _6797 = _6788 ? _6796 : _6791;
    assign _6867 = _6797 ^ _6866;
    assign f_sw_match = _6867 == _6868;
    assign _6870 = f_sw_last ? f_sw_match : _6865;
    assign _6872 = _6853 ? _1129 : _6870;
    assign _1848 = ~ f_sweeping;
    assign _1847 = _1846 & _1373;
    assign f_store_we = _1847 & _1848;
    assign _6860 = f_store_we | _6850;
    assign _6861 = _6860 | f_spec_we;
    assign _6863 = _6861 ? _1129 : f_image_valid;
    assign _6865 = _6686 ? _1129 : _6863;
    assign _1434 = 7'b1000000;
    assign _6812 = _1434 < _6802;
    assign _6806 = _1323[6:0];
    assign _6807 = _6805 ? _6806 : _6802;
    assign _6808 = _3694 ? _6807 : _6802;
    assign _314 = _6808;
    always @(posedge _339) begin
        if (_337)
            _6802 <= _1332;
        else
            _6802 <= _314;
    end
    assign _6810 = _6802 == _1332;
    assign _6813 = _6810 | _6812;
    assign _6815 = _6813 ? _1434 : _6802;
    assign _6816 = f_spec_we ? _6815 : _1435;
    assign _315 = _6816;
    always @(posedge _339) begin
        if (_337)
            _1435 <= _1434;
        else
            _1435 <= _315;
    end
    assign _1437 = { _1435,
                     _2824 };
    assign _6820 = f_sw_cnt + _6696;
    assign _6818 = _6686 ? _1144 : f_sw_cnt;
    assign _6821 = f_sweeping ? _6820 : _6818;
    assign _316 = _6821;
    always @(posedge _339) begin
        if (_337)
            f_sw_cnt <= _1144;
        else
            f_sw_cnt <= _316;
    end
    assign f_sw_last = f_sw_cnt == _1437;
    assign _6856 = f_sw_last ? _1129 : _6846;
    assign _6803 = _1393[3:0];
    assign _6805 = _6803 == _2385;
    assign _6824 = _6805 ? _3683 : _1129;
    assign _6825 = _3694 ? _6824 : _1129;
    assign _317 = _6825;
    always @(posedge _339) begin
        if (_337)
            _3815 <= _1129;
        else
            _3815 <= _317;
    end
    assign f_spec_we = _3815 & _1373;
    assign _6652 = _1393[3:0];
    assign _6654 = _6652 == _2415;
    assign _6828 = _6654 ? _3683 : _1129;
    assign _6660 = _1393[3:0];
    assign _6662 = _6660 == _2410;
    assign _6830 = _6662 ? _3683 : _6828;
    assign _6668 = _1393[3:0];
    assign _6670 = _6668 == _2405;
    assign _6832 = _6670 ? _3683 : _6830;
    assign _6676 = _1393[3:0];
    assign _6678 = _6676 == _2400;
    assign _6834 = _6678 ? _3683 : _6832;
    assign _3693 = _1393[4:4];
    assign _3690 = _1393[5:5];
    assign _3691 = ~ _3690;
    assign _3688 = _1307 == _1137;
    assign _3689 = _1306 & _3688;
    assign _3692 = _3689 & _3691;
    assign _3694 = _3692 & _3693;
    assign _6835 = _3694 ? _6834 : _1129;
    assign _318 = _6835;
    always @(posedge _339) begin
        if (_337)
            _6850 <= _1129;
        else
            _6850 <= _318;
    end
    assign _2531 = _1393[3:0];
    assign _2533 = _2531 == _2379;
    assign _6838 = _2533 ? _3683 : _1129;
    assign _1408 = _1307 == _3418;
    assign _1409 = _1306 & _1408;
    assign _6839 = _1409 ? _6838 : _1129;
    assign _319 = _6839;
    always @(posedge _339) begin
        if (_337)
            _1846 <= _1129;
        else
            _1846 <= _319;
    end
    assign _6847 = _2556 | _1846;
    assign _6851 = _6847 | _6850;
    assign _6852 = _6851 | f_spec_we;
    assign _6853 = f_sweeping & _6852;
    assign _6858 = _6853 ? _1129 : _6856;
    assign _6685 = ~ f_sweeping;
    assign _6842 = _1323[4:4];
    assign _6841 = _3607 == _2455;
    assign _6843 = _6841 ? _6842 : _1129;
    assign _6844 = _3605 ? _6843 : _1129;
    assign _320 = _6844;
    always @(posedge _339) begin
        if (_337)
            _6683 <= _1129;
        else
            _6683 <= _320;
    end
    assign _6684 = _6683 & _1373;
    assign _6686 = _6684 & _6685;
    assign _6846 = _6686 ? _3683 : f_sweeping;
    assign _6859 = f_sweeping ? _6858 : _6846;
    assign _321 = _6859;
    always @(posedge _339) begin
        if (_337)
            f_sweeping <= _1129;
        else
            f_sweeping <= _321;
    end
    assign _6873 = f_sweeping ? _6872 : _6865;
    assign _322 = _6873;
    always @(posedge _339) begin
        if (_337)
            f_image_valid <= _1129;
        else
            f_image_valid <= _322;
    end
    assign _6876 = _1323[0:0];
    assign _3607 = _1393[3:0];
    assign _6875 = _3607 == _2455;
    assign _6877 = _6875 ? _6876 : _1129;
    assign _3603 = _1393[4:4];
    assign _3604 = ~ _3603;
    assign _3600 = _1393[5:5];
    assign _3601 = ~ _3600;
    assign _3598 = _1307 == _1137;
    assign _1305 = ~ _1304;
    assign _1300 = _1294 & _1299;
    assign _1306 = _1300 & _1305;
    assign _3599 = _1306 & _3598;
    assign _3602 = _3599 & _3601;
    assign _3605 = _3602 & _3604;
    assign _6878 = _3605 ? _6877 : _1129;
    assign _323 = _6878;
    always @(posedge _339) begin
        if (_337)
            _2556 <= _1129;
        else
            _2556 <= _323;
    end
    assign _2560 = _2556 & f_image_valid;
    assign _2572 = _2560 & _2571;
    assign _6905 = _2572 ? _1336 : _6903;
    assign _324 = _6905;
    always @(posedge _339) begin
        if (_337)
            _346 <= _2580;
        else
            _346 <= _324;
    end
    assign _1373 = _346 == _2580;
    assign _2778 = ~ _1373;
    assign _325 = _2778;
    assign _6969 = { _325,
                     _111,
                     _109,
                     _101,
                     _6967,
                     _6968,
                     _98,
                     _97 };
    assign _6966 = _1393[3:0];
    always @* begin
        case (_6966)
        0:
            _6987 <= _6969;
        1:
            _6987 <= _6971;
        2:
            _6987 <= _6973;
        3:
            _6987 <= _6975;
        4:
            _6987 <= _2646;
        5:
            _6987 <= _668;
        6:
            _6987 <= _6976;
        7:
            _6987 <= _6978;
        8:
            _6987 <= _6979;
        9:
            _6987 <= _6980;
        10:
            _6987 <= _6981;
        11:
            _6987 <= _6982;
        12:
            _6987 <= _6983;
        13:
            _6987 <= _6984;
        14:
            _6987 <= _1345;
        default:
            _6987 <= _1345;
        endcase
    end
    assign _6965 = _1393[4:4];
    assign _7004 = _6965 ? _7003 : _6987;
    assign _6924 = _1393[15:3];
    assign _6926 = { _6924,
                     _1137 };
    assign _6923 = _1393 + _6607;
    assign _6918 = _1393[2:0];
    assign _6920 = _6918 == _3442;
    assign _6917 = _1307 == _3430;
    assign _6921 = _6917 & _6920;
    assign _6927 = _6921 ? _6926 : _6923;
    assign _6913 = _1393[15:8];
    assign _6914 = { _6913,
                     _1323 };
    assign _6910 = _1393[7:0];
    assign _6911 = { _1323,
                     _6910 };
    assign _6909 = _1297 == _1336;
    assign _6912 = _6909 ? _6911 : _1393;
    assign _6907 = _1297 == _1337;
    assign _6915 = _6907 ? _6914 : _6912;
    assign _6928 = _1299 ? _6927 : _6915;
    assign _6929 = _1294 ? _6928 : _1393;
    assign _326 = _6929;
    always @(posedge _339) begin
        if (_337)
            _1393 <= _1236;
        else
            _1393 <= _326;
    end
    assign _6964 = _1393[5:5];
    assign _7021 = _6964 ? _7020 : _7004;
    assign _1307 = _1303[2:0];
    always @* begin
        case (_1307)
        0:
            _7045 <= _7021;
        1:
            _7045 <= _1345;
        2:
            _7045 <= _7028;
        3:
            _7045 <= _7038;
        4:
            _7045 <= _1345;
        5:
            _7045 <= _7041;
        6:
            _7045 <= _1345;
        default:
            _7045 <= _7044;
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
    assign _6930 = _1323[6:0];
    assign _6931 = _1288 ? _6930 : _1316;
    assign _329 = _6931;
    always @(posedge _339) begin
        if (_337)
            _1316 <= _1332;
        else
            _1316 <= _329;
    end
    assign _1323 = { _1316,
                     _1322 };
    assign _6937 = _1297 == _2580;
    assign _6938 = _6937 ? _1323 : _1303;
    assign _6939 = _1294 ? _6938 : _1303;
    assign _6941 = _6935 ? _1345 : _6939;
    assign _330 = _6941;
    always @(posedge _339) begin
        if (_337)
            _1303 <= _1345;
        else
            _1303 <= _330;
    end
    assign _1304 = _1303[7:7];
    assign _6946 = _1297 + _1336;
    assign _6943 = _1297 == _1395;
    assign _6944 = ~ _6943;
    assign _6947 = _6944 ? _6946 : _1297;
    assign _1293 = _1291 == _3454;
    assign _1294 = _1288 & _1293;
    assign _6948 = _1294 ? _6947 : _1297;
    assign _6950 = _6935 ? _2580 : _6948;
    assign _331 = _6950;
    always @(posedge _339) begin
        if (_337)
            _1297 <= _2580;
        else
            _1297 <= _331;
    end
    assign _1299 = _1297 == _1395;
    assign _6962 = _1299 & _1304;
    assign _7046 = _6962 ? _7045 : _1345;
    assign _6959 = _6958[6:0];
    assign _6961 = { _6959,
                     _1129 };
    assign _6952 = _1291 + _3418;
    assign _1287 = ~ _1286;
    assign _1283 = _1276 & _1282;
    assign _1288 = _1283 & _1287;
    assign _6953 = _1288 ? _6952 : _1291;
    assign _6955 = _6935 ? _1137 : _6953;
    assign _332 = _6955;
    always @(posedge _339) begin
        if (_337)
            _1291 <= _1137;
        else
            _1291 <= _332;
    end
    assign _3798 = _1291 == _1137;
    assign _7047 = _3798 ? _7046 : _6961;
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
    assign _3791 = ~ _1282;
    assign _3792 = _1276 & _3791;
    assign _3793 = _3792 & _1286;
    assign _7048 = _3793 ? _7047 : _6958;
    assign _6934 = ~ _1275;
    always @(posedge _339) begin
        if (_337)
            _6933 <= vdd;
        else
            _6933 <= _1275;
    end
    assign _6935 = _6933 & _6934;
    assign _7052 = _6935 ? _7051 : _7048;
    assign _335 = _7052;
    always @(posedge _339) begin
        if (_337)
            _6958 <= _1345;
        else
            _6958 <= _335;
    end
    assign _7053 = _6958[7:7];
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
    assign _7054 = _1276 & _7053;
    assign miso = _7054;
    assign irq = _2851;
    assign viol = _2822;
    assign entry = f_in_fetch;
    assign dbg = _2817;
    assign pins_out = _2765;
    assign pins_oe = _2739;
    assign ram_rec_addr = _2553;
    assign ram_rec_re = _2527;
    assign ram_rec_we = _2461;
    assign ram_rec_wdata = _2460;
    assign ram_cov_addr = _1406;
    assign ram_cov_re = _1387;
    assign ram_cov_we = _1384;
    assign ram_cov_wdata = _1368;

endmodule
